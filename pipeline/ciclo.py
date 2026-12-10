#!/usr/bin/env python3
"""El pipeline completo por artículo, con el bucle de corrección, contraste AEAT, control de segundo
modelo en cierre y trazabilidad (schema_version + hashes SHA-256):

  1 extraer (+ reparación por el validador determinista y disparadores léxicos)
  2 tests ciegos (otro encargo, sin ver la ficha)
  3 adjudicar cada discrepancia + contrastar con el Manual práctico de la AEAT (N-a-M). El árbitro es
    un modelo de familia distinta a la del extractor (`PIPELINE_MODELO_ARBITRO`, por defecto uno que
    no es DeepSeek ni Mistral); sin árbitro, la discrepancia va a revisión rápida humana en vez de
    que se ratifique a sí misma la familia que extrajo
  4 tras como mucho 2 rondas, triar dudas → `Criterios`, contrastar AEAT y, si el bloque pasó por
    segunda ronda del árbitro o genera un `Criterio` sin fuente verificable de la AEAT, pasarlo por
    un segundo modelo distinto a DeepSeek (`MODELO_SECUNDARIO`) o marcarlo como prioridad alta. Si ese
    segundo modelo objeta algo grave, se hace UNA ronda de corrección guiada por esas objeciones
    (re-extracción + `triar` + `contrastar` + nuevo control) antes de fijar `prioridad_alta`.

  python3 pipeline/ciclo.py balears [art ...]      (sin artículos: todos los de NORMAS[...]["articulos"])
"""
from __future__ import annotations

import copy
import json
import os
import re
import sys
from concurrent.futures import ThreadPoolExecutor

from aeat import cruce_aeat
from ciegos import ciegos_articulo
from comun import (
    CORTE_VIGENCIA_2025,
    MODELO,
    MODELO_SECUNDARIO,
    RAIZ,
    ficheros_fichas,
    json_de,
    precepto,
    preguntar,
    sha256_fichero,
    sha256_texto,
)
from contraste import contrastar, secciones_aeat_detalladas
from contraste import observaciones as observaciones_guia
from criterios import triar
from extraer import extraer
from modelo import SCHEMA_VERSION
from normas import NORMAS
from validar import detectar_disparadores_lexicos, detectar_vigencia_2025, validar_articulo

# ------------------------------------------------------------------ modelo árbitro
# El extractor y el revisor son modelos de familias distintas a propósito; el árbitro de sus
# desacuerdos no puede ser ninguno de los dos: el que extrajo la ficha se ratificaría a sí mismo
# (sesgo de autopreferencia). Por eso el árbitro por defecto es de una tercera familia y, si no hay
# ninguna disponible, las discrepancias se marcan para revisión rápida humana en vez de arbitrarse
# con el extractor.
def familia_de(modelo: str) -> str:
    """Familia de un modelo por su prefijo (`deepseek-v4-1-flash-1017` → «deepseek»)."""
    return (modelo or "").strip().split("-")[0].lower()


FAMILIA_EXTRACTOR = familia_de(MODELO)
FAMILIA_REVISOR = familia_de(MODELO_SECUNDARIO)
FAMILIAS_YA_EN_JUEGO = tuple(dict.fromkeys((FAMILIA_EXTRACTOR, FAMILIA_REVISOR)))
# Modelos que el entorno de este repositorio puede llamar con `vibe` y que no son ni DeepSeek ni
# Mistral (catálogo de `vibe`: Z.ai GLM). El primero de la lista arbitra. Para elegir otro:
# `PIPELINE_MODELO_ARBITRO=<modelo>`; para fijar los disponibles sin tocar el código:
# `PIPELINE_MODELOS_DISPONIBLES=a,b`; para no arbitrar: `PIPELINE_MODELO_ARBITRO=none`.
ARBITROS_DISPONIBLES = ("zai-glm-5-3", "zai-glm-5-3-flash")

_AVISADOS_ARBITRO: set[str] = set()


def modelos_disponibles() -> list[str]:
    """Los modelos que este entorno puede llamar: `PIPELINE_MODELOS_DISPONIBLES` si está puesto, y si
    no la lista del repo (`ARBITROS_DISPONIBLES`)."""
    env = [m.strip() for m in os.environ.get("PIPELINE_MODELOS_DISPONIBLES", "").split(",")]
    return [m for m in env if m] or list(ARBITROS_DISPONIBLES)


def modelo_arbitro() -> str | None:
    """El modelo que arbitra las discrepancias entre el extractor y el revisor, o `None` si no hay
    ninguno de una familia distinta a la del extractor.

    `PIPELINE_MODELO_ARBITRO` manda; `none|off|false|ninguno` lo desactiva. Sin variable, se elige el
    primer modelo disponible cuya familia no sea la del extractor ni la del revisor. Un árbitro de la
    familia del extractor se rechaza siempre: es el sesgo de autopreferencia que este átomo corrige."""
    explicito = os.environ.get("PIPELINE_MODELO_ARBITRO", "").strip()
    if explicito.lower() in ("none", "off", "false", "ninguno"):
        return None
    if not explicito:
        candidatos = [m for m in modelos_disponibles() if familia_de(m) not in FAMILIAS_YA_EN_JUEGO]
        return candidatos[0] if candidatos else None
    if familia_de(explicito) == FAMILIA_EXTRACTOR:
        if explicito not in _AVISADOS_ARBITRO:
            _AVISADOS_ARBITRO.add(explicito)
            print(f"  [árbitro] `{explicito}` es de la familia del extractor "
                  f"({FAMILIA_EXTRACTOR}): no arbitra; las discrepancias van a revisión rápida "
                  "humana", file=sys.stderr)
        return None
    return explicito


ADJUDICAR = """Eres el árbitro entre dos lecturas de una deducción autonómica del IRPF. No uses herramientas:
decide SOLO con el texto oficial.

La FICHA es la formalización que se va a usar; se calcula así: si no se cumplen los requisitos o las
condiciones del colectivo (`condiciones`: todos los grupos, y en cada grupo basta una) o la renta
mínima `desde`, 0; se limita el gasto por `base_maxima_por_unidad * unidades` si existe; se calcula
la cuantía (porcentaje del gasto con base máxima y topes, o fija `importe_base + por_unidad * unidades`
con tope, o escala por renta, o tipo medio sobre el importe); se aplican los `incrementos` cuya
condición se cumple; tope en % de la cuota si lo hay; si la base imponible supera el límite de renta
(subido por el primer `limite_renta.incrementos` cuya condición se cumpla), 0 (o `porcentaje_si_supera`);
si `se_prorratea`, se reparte por partes iguales entre `cotitulares` (o por mitad si `compartida`);
finalmente se divide entre `reparto_ejercicios` (por defecto 1).

FICHA:
{FICHA}

CASO (calculado por otro asesor sin ver la ficha):
{CASO}

La ficha da {OBTENIDO} € y el asesor esperaba {ESPERADO} € («{RAZON}»).

Decide quién tiene razón según el texto:
- "ficha": la ficha está mal (una cifra, un umbral incluido o excluido, un tope, `importe_base`,
  `base_maxima_por_unidad`, `reparto_ejercicios` o un incremento mal puesto, o una regla del texto que
  la ficha no recoge). Di qué campo hay que cambiar y cómo.
- "caso": el asesor se equivocó (leyó mal el texto, usó mal los datos —por ejemplo `unidades`,
  `gasto` o `compartida`— o aplicó una regla que no está en el texto).
- "ambiguo": el texto admite de verdad las dos lecturas.

Responde SOLO con JSON: {{"veredicto": "ficha|caso|ambiguo", "motivo": "una o dos frases",
"correccion": "qué cambiar en la ficha (solo si el veredicto es ficha)"}}

Texto oficial del artículo {ARTICULO}:
<<<
{TEXTO}
>>>
"""

SEGUNDO_MODELO = """Eres un revisor independiente (de otra familia de modelo) que audita el cierre de
una deducción autonómica del IRPF antes de aprobarla. No uses herramientas: trabaja SOLO con el texto
oficial de la ley y, si se adjunta, la guía de la AEAT.

Motivo de esta revisión reforzada: {MOTIVOS}

FICHAS Y CRITERIOS GENERADOS:
{FICHAS}

Revisa:
1. ¿Las cifras, topes, umbrales, colectivos, incrementos y prorrateos de cada ficha siguen fielmente
   la ley?
2. Para cada `Criterio` sin fuente AEAT: ¿es una ambigüedad real de la ley, o está mal planteado o ya
   resuelto por el texto? ¿Es correcta la lectura por defecto?

Responde SOLO con JSON:
{{
  "conforme": true,
  "objeciones": [{{"ficha": "id", "severidad": "alta|media", "motivo": "una o dos frases"}}],
  "criterios_revisados": [{{"ficha": "id", "criterio": "nombre", "valido": true, "nota": "una frase"}}]
}}

TEXTO OFICIAL ({ARTICULO}):
<<<
{LEY}
>>>

GUÍA DE LA AEAT (si existe):
<<<
{GUIA}
>>>
"""


def adjudicar(clave: str, art: dict, caso: dict, modelo: str | None = None) -> dict:
    """Veredicto del árbitro sobre una discrepancia entre la ficha y el caso ciego. Arbitra el modelo
    de `modelo_arbitro()` (o el que se pase en `modelo`); si no hay ninguno de otra familia que la del
    extractor, la discrepancia se marca para revisión rápida humana en vez de adjudicarla con el mismo
    modelo que extrajo la ficha."""
    arbitro = modelo if modelo is not None else modelo_arbitro()
    if arbitro is None:
        return {"veredicto": "revision_humana", "modelo": None,
                "motivo": f"sin árbitro de familia distinta a la del extractor ({FAMILIA_EXTRACTOR})",
                "correccion": ""}
    n = NORMAS[clave]
    p = precepto(RAIZ / n["fuente"], art["articulo"])
    ficha = next(d for d in art["deducciones"] if d["id"] == caso["deduccion"])
    ficha_sin_ruido = {k: ficha.get(k) for k in ("id", "nombre", "cuantia", "limite_renta",
                                                   "se_prorratea", "base_maxima_por_unidad",
                                                   "reparto_ejercicios", "condiciones", "incrementos",
                                                   "requisitos")}
    prompt = ADJUDICAR.format(
        FICHA=json.dumps(ficha_sin_ruido, ensure_ascii=False, indent=1),
        CASO=json.dumps(caso.get("datos"), ensure_ascii=False), OBTENIDO=caso.get("obtenido"),
        ESPERADO=caso.get("importe_esperado"), RAZON=caso.get("razonamiento", ""),
        ARTICULO=art["articulo"], TEXTO=p.texto)
    clave_cache = f"adjudicar-{clave}-{art['articulo']}-{caso['deduccion']}"
    try:
        return {**json_de(preguntar(prompt, clave_cache, modelo=arbitro, thinking="high")),
                "modelo": arbitro}
    except (ValueError, json.JSONDecodeError):
        return {"veredicto": "ambiguo", "modelo": arbitro, "motivo": "el árbitro no devolvió JSON"}


def revisar_segundo_modelo(clave: str, art: dict, motivos: list[str]) -> dict:
    """Contraste de cierre con un segundo modelo distinto al principal (`MODELO_SECUNDARIO`)."""
    modelo_2 = (MODELO_SECUNDARIO or "").strip()
    if not modelo_2 or modelo_2.lower() in ("none", "off", "false") or modelo_2 == MODELO:
        return {
            "modelo": None,
            "motivos_disparo": motivos,
            "conforme": False,
            "estado": "sin_segundo_modelo",
            "objeciones": [{"ficha": "*", "severidad": "alta",
                            "motivo": "sin segundo modelo configurado: requiere revisión humana"}],
            "criterios_revisados": [],
        }
    n = NORMAS[clave]
    ley = precepto(RAIZ / n["fuente"], art["articulo"]).texto
    secs = secciones_aeat_detalladas(clave).get(art["articulo"], [])
    guia = "\n\n".join(f"[{s.url}]\n{s.texto}" for s in secs) if secs else "(sin sección AEAT)"
    deds = [
        {k: d.get(k) for k in ("id", "nombre", "cuantia", "limite_renta", "se_prorratea",
                               "base_maxima_por_unidad", "reparto_ejercicios", "condiciones",
                               "incrementos", "criterios", "incompatible_con", "arrastre_ejercicios")}
        for d in art["deducciones"] if d.get("encaja")
    ]
    prompt = SEGUNDO_MODELO.format(
        MOTIVOS="; ".join(motivos),
        FICHAS=json.dumps(deds, ensure_ascii=False, indent=1),
        ARTICULO=art["articulo"],
        LEY=ley,
        GUIA=guia,
    )
    try:
        raw = preguntar(prompt, f"segundo-{modelo_2}-{clave}-{art['articulo']}",
                        modelo=modelo_2, thinking="high")
        res = json_de(raw)
        return {
            "modelo": modelo_2,
            "motivos_disparo": motivos,
            "estado": "revisado",
            "conforme": bool(res.get("conforme", False)),
            "objeciones": res.get("objeciones") or [],
            "criterios_revisados": res.get("criterios_revisados") or [],
        }
    except (ValueError, json.JSONDecodeError, SystemExit) as e:
        return {
            "modelo": modelo_2,
            "motivos_disparo": motivos,
            "estado": "error_segundo_modelo",
            "conforme": False,
            "objeciones": [{"ficha": "*", "severidad": "alta",
                            "motivo": f"el segundo modelo ({modelo_2}) no pudo cerrar la revisión: {e}"}],
            "criterios_revisados": [],
        }


def objeciones_graves(ctrl: dict | None) -> list[str]:
    """Las objeciones de severidad «alta» del control del segundo modelo, con el formato que espera el
    extractor (`- Ficha \\`id\\`: motivo`)."""
    if not ctrl:
        return []
    return [f"- Ficha `{o.get('ficha', '*')}`: {o.get('motivo', '')}"
            for o in (ctrl.get("objeciones") or []) if o.get("severidad") == "alta"]


def depurar_casos_ciegos(art: dict) -> None:
    """Deja en `casos_ciegos` solo los ejemplos que siguen cuadrando con el estado final de cada ficha (por
    si `contrastar` adoptó un criterio de la AEAT o una re-extracción cambió el importe)."""
    from modelo import de_json as _de_json, lean_cent_val as _lean_cent_val
    from mutar import situacion_de_lean as _sit_de_lean
    fichas_final = {d["id"]: _de_json(d) for d in art["deducciones"] if d.get("encaja")}
    ciegos_ok = []
    for linea in art.get("casos_ciegos") or []:
        did = linea.split(" ")[2].split(".")[0]
        f_fin = fichas_final.get(did)
        if f_fin is None:
            continue
        try:
            s_c = _sit_de_lean(linea)
            esp_str = linea.split(" = ", 1)[1].split(" := by decide", 1)[0].strip()
            if _lean_cent_val(f_fin.importe(s_c)) == esp_str:
                ciegos_ok.append(linea)
            else:
                art.setdefault("contraste", {}).setdefault("rechazados", []).append({
                    "caso_ciego_invalidado_por_criterio": linea,
                    "nuevo_importe": f_fin.importe(s_c) / 100,
                })
        except Exception:
            continue
    art["casos_ciegos"] = ciegos_ok


def ronda_correccion_segundo_modelo(clave: str, art: dict, ctrl: dict,
                                    motivos: list[str]) -> tuple[dict, dict]:
    """Una sola ronda de corrección guiada por las objeciones graves del segundo modelo: re-extrae con
    esas objeciones como observaciones, vuelve a triar y contrastar, y repite el control de cierre para
    saber si quedan objeciones. La re-extracción solo se adopta si pasa la validación determinista: una
    ficha inventada para contentar al segundo modelo (una cifra que el BOE no dice) no sustituye a la
    anterior, y las objeciones siguen en `prioridad_alta`."""
    graves = objeciones_graves(ctrl)
    if not graves:
        return art, ctrl
    art2 = extraer(clave, art["articulo"], observaciones="\n".join(graves))
    for k in ("ciclo", "casos_ciegos"):
        if k not in art2 and k in art:
            art2[k] = art[k]
    triar(clave, art2)
    contrastar(clave, art2)
    fallos = validar_articulo(clave, art2, set())
    if fallos:
        print(f"  {art['articulo']}: ronda extra descartada, la re-extracción no pasa la validación "
              f"({len(fallos)} fallos: {fallos[0]})", file=sys.stderr)
        art["ronda_segundo_modelo"] = {"objeciones_previas": graves, "objeciones_tras": graves,
                                       "descartada": fallos}
        return art, ctrl
    depurar_casos_ciegos(art2)
    ctrl2 = revisar_segundo_modelo(
        clave, art2, motivos + ["ronda extra tras objeciones graves del segundo modelo"])
    art2["ronda_segundo_modelo"] = {"objeciones_previas": graves,
                                    "objeciones_tras": objeciones_graves(ctrl2)}
    return art2, ctrl2


def sellar_trazabilidad(clave: str, art: dict) -> None:
    """Añade versión de esquema, corte de vigencia 2025, hashes SHA-256 y alertas deterministas."""
    n = NORMAS[clave]
    fuente = RAIZ / n["fuente"]
    p = precepto(fuente, art["articulo"])
    cruce = cruce_aeat(clave)
    art["schema_version"] = SCHEMA_VERSION
    art["corte_vigencia"] = CORTE_VIGENCIA_2025
    art["trazabilidad"] = {
        "fuente": n["fuente"],
        "sha256_boe_fichero": sha256_fichero(fuente),
        "sha256_boe_unidad": sha256_texto(p.texto),
        "aeat_fichero": str(cruce.ruta.relative_to(RAIZ)) if cruce.ruta else None,
        "sha256_aeat": cruce.sha256,
        "aeat_fecha": cruce.fecha_archivo,
    }
    art["alertas_lexicas"] = detectar_disparadores_lexicos(clave, art)
    art["alertas_vigencia_2025"] = detectar_vigencia_2025(clave, art)


def escribir_manifiesto(clave: str, resultados: list[dict]) -> None:
    """Escribe `pipeline/fichas/<clave>/_manifiesto.json` para trazabilidad y regeneración sin LLM."""
    n = NORMAS[clave]
    fuente = RAIZ / n["fuente"]
    cruce = cruce_aeat(clave)
    unidades = {}
    for r in resultados:
        deds = r.get("deducciones") or []
        tr = r.get("trazabilidad") or {}
        unidades[r["articulo"]] = {
            "sha256_boe_unidad": tr.get("sha256_boe_unidad"),
            "encajan": sum(1 for d in deds if d.get("encaja")),
            "manual": sum(1 for d in deds if not d.get("encaja")),
            "alertas_lexicas": len(r.get("alertas_lexicas") or []),
            "alertas_vigencia_2025": len(r.get("alertas_vigencia_2025") or []),
            "prioridad_alta": bool(r.get("prioridad_alta")),
        }
    manifiesto = {
        "schema_version": SCHEMA_VERSION,
        "norma": clave,
        "comunidad": n["comunidad"],
        "corte_vigencia": CORTE_VIGENCIA_2025,
        "fuente": n["fuente"],
        "sha256_boe": sha256_fichero(fuente),
        "aeat_fichero": str(cruce.ruta.relative_to(RAIZ)) if cruce.ruta else None,
        "sha256_aeat": cruce.sha256,
        "aeat_fecha": cruce.fecha_archivo,
        "aeat_paginas_total": cruce.total_paginas,
        "aeat_paginas_sin_emparejar": len(cruce.paginas_sin_emparejar),
        "unidades": unidades,
    }
    dest = RAIZ / "pipeline" / "fichas" / clave / "_manifiesto.json"
    dest.write_text(json.dumps(manifiesto, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def ciclo_articulo(clave: str, articulo: str, rondas: int = 2) -> dict:
    observaciones: list[str] = []
    historial = []
    a_revisar: list[tuple[dict, dict]] = []
    art = extraer(clave, articulo)
    for ronda in range(rondas + 1):
        casos = ciegos_articulo(clave, art)
        discrepan = [c for c in casos if c["estado"] == "DISCREPA"]
        veredictos = [(c, adjudicar(clave, art, c)) for c in discrepan]
        ficha_mal = [(c, v) for c, v in veredictos if v.get("veredicto") == "ficha"]
        a_revisar = [(c, v) for c, v in veredictos if v.get("veredicto") == "revision_humana"]
        if a_revisar:
            print(f"  {articulo}: {len(a_revisar)} discrepancias sin árbitro de otra familia → "
                  "revisión rápida humana", file=sys.stderr)
        historial.append({"ronda": ronda, "casos": len(casos),
                          "coinciden": sum(c["estado"] == "coincide" for c in casos),
                          "discrepan": len(discrepan),
                          "veredictos": [{"deduccion": c["deduccion"], "datos": c.get("datos"),
                                          "esperado": c.get("importe_esperado"),
                                          "obtenido": c.get("obtenido"), **v}
                                         for c, v in veredictos]})
        art["casos_ciegos"] = [c["lean"] for c in casos if c["estado"] == "coincide"]
        obs_guia = observaciones_guia(contrastar(clave, copy.deepcopy(art)))
        historial[-1]["observaciones_guia"] = obs_guia
        if (not ficha_mal and not obs_guia) or ronda == rondas:
            break
        nuevas = [f"- Ficha `{c['deduccion']}`: {v.get('motivo')} Corrección: {v.get('correccion')}"
                  for c, v in ficha_mal] + obs_guia
        observaciones += nuevas
        print(f"  {articulo}: ronda {ronda + 1}, {len(ficha_mal)} fichas a corregir y "
              f"{len(obs_guia)} observaciones de la guía", file=sys.stderr)
        art = extraer(clave, articulo, observaciones="\n".join(observaciones))
    art["ciclo"] = historial
    triar(clave, art)
    contrastar(clave, art)
    # Revalida `casos_ciegos` frente al estado final de cada ficha (por si `contrastar` adoptó un
    # criterio de la AEAT que cambia el importe respecto a la lectura inicial de los tests ciegos).
    depurar_casos_ciegos(art)

    # Control de modelo único en cierre (segunda ronda del árbitro o Criterios sin fuente AEAT)
    motivos_2m: list[str] = []
    if len(historial) >= 3:
        motivos_2m.append("el bloque llegó a segunda ronda de re-extracción del árbitro")
    criterios_sin_fuente = [
        f"{d['id']}.{r['criterio']}"
        for d in art["deducciones"] if d.get("encaja")
        for r in (d.get("criterios") or [])
        if not r.get("fuente")
    ]
    if criterios_sin_fuente:
        motivos_2m.append(f"Criterios sin fuente AEAT: {', '.join(criterios_sin_fuente)}")
    contradicciones_aeat = [
        x for x in (art.get("contraste") or {}).get("discrepancias", [])
        if x.get("la_ley_apoya") == "ficha"
    ]
    if contradicciones_aeat:
        motivos_2m.append("el Manual AEAT contradice la ley según el contraste")

    prioridad_alta: list[str] = []
    if motivos_2m:
        ctrl = revisar_segundo_modelo(clave, art, motivos_2m)
        art, ctrl = ronda_correccion_segundo_modelo(clave, art, ctrl, motivos_2m)
        art["control_segundo_modelo"] = ctrl
        if not ctrl.get("conforme") or ctrl.get("objeciones"):
            for obj in ctrl.get("objeciones") or []:
                prioridad_alta.append(
                    f"[2º modelo {ctrl.get('modelo') or 'N/A'}] `{obj.get('ficha', '*')}` "
                    f"({obj.get('severidad', 'alta')}): {obj.get('motivo', '')}"
                )
        if criterios_sin_fuente:
            prioridad_alta.append(
                f"Criterio(s) sin fuente AEAT verificable: {', '.join(criterios_sin_fuente)}"
            )
    else:
        art["control_segundo_modelo"] = None
    # Discrepancias que se quedaron sin árbitro de otra familia: a la cola de revisión humana, con el
    # importe de la ficha y el del caso para que la revisión rápida sea mirar y decidir.
    for c, v in a_revisar:
        prioridad_alta.append(
            f"[revisión rápida] `{c['deduccion']}` sin árbitro de otra familia: la ficha da "
            f"{c.get('obtenido')} € y el caso espera {c.get('importe_esperado')} € "
            f"({v.get('motivo')})")
    art["prioridad_alta"] = prioridad_alta

    fallos = validar_articulo(clave, art, set())
    art["validacion"] = fallos
    sellar_trazabilidad(clave, art)
    return art


def _desambiguar_ids_duplicados(resultados: list[dict]) -> list[str]:
    """Si dos artículos distintos eligen el mismo `id` en paralelo, añade sufijo del artículo al
    segundo (y actualiza sus referencias internas en `casos_ciegos`, `contraste` y `variante_de`)
    para garantizar unicidad G5 en toda la norma."""
    vistos: dict[str, str] = {}
    renombrados: list[str] = []
    for r in resultados:
        art = r["articulo"]
        suf = re.sub(r"[^A-Za-z0-9]", "", art)
        mapa: dict[str, str] = {}
        for d in r.get("deducciones") or []:
            did = d.get("id")
            if not did:
                continue
            if did in vistos and vistos[did] != art:
                nuevo = f"{did}Art{suf}"
                while nuevo in vistos:
                    nuevo += "Bis"
                mapa[did] = nuevo
                d["id"] = nuevo
                vistos[nuevo] = art
                renombrados.append(f"{art}: `{did}` → `{nuevo}` (colisión con {vistos[did]})")
            else:
                vistos[did] = art
        if mapa:
            for d in r.get("deducciones") or []:
                if d.get("variante_de") in mapa:
                    d["variante_de"] = mapa[d["variante_de"]]
            nuevos_ciegos = []
            for l in r.get("casos_ciegos") or []:
                for old, new in mapa.items():
                    l = l.replace(f" {old}.", f" {new}.")
                nuevos_ciegos.append(l)
            r["casos_ciegos"] = nuevos_ciegos
            con = r.get("contraste") or {}
            for lista in ("discrepancias", "ejemplos"):
                for item in con.get(lista) or []:
                    if item.get("ficha") in mapa:
                        old, new = item["ficha"], mapa[item["ficha"]]
                        item["ficha"] = new
                        if item.get("lean"):
                            item["lean"] = item["lean"].replace(f" {old}.", f" {new}.")
    return renombrados


def main() -> int:
    clave = sys.argv[1]
    arts = sys.argv[2:] or NORMAS[clave]["articulos"]
    destino = RAIZ / "pipeline" / "fichas" / clave
    destino.mkdir(parents=True, exist_ok=True)
    with ThreadPoolExecutor(max_workers=8) as ex:
        resultados = list(ex.map(lambda a: ciclo_articulo(clave, a), arts))
    for r in resultados:
        (destino / f"{r['articulo']}.json").write_text(
            json.dumps(r, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    # resumen de TODOS los artículos de la norma, no solo de los de esta ejecución
    resultados = [json.loads(f.read_text(encoding="utf-8")) for f in ficheros_fichas(destino)]
    renombrados = _desambiguar_ids_duplicados(resultados)
    if renombrados:
        for msg in renombrados:
            print(f"  [G5 desambiguado] {msg}", file=sys.stderr)
        for r in resultados:
            (destino / f"{r['articulo']}.json").write_text(
                json.dumps(r, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    escribir_manifiesto(clave, resultados)
    tot = coinc = fichas_mal = caso_mal = ambiguo = revisar = 0
    for r in resultados:
        ult = r["ciclo"][-1]
        tot += ult["casos"]
        coinc += ult["coinciden"]
        for v in ult["veredictos"]:
            fichas_mal += v.get("veredicto") == "ficha"
            caso_mal += v.get("veredicto") == "caso"
            ambiguo += v.get("veredicto") == "ambiguo"
            revisar += v.get("veredicto") == "revision_humana"
    rondas = sum(len(r["ciclo"]) - 1 for r in resultados)
    seg = sum(1 for r in resultados if r.get("control_segundo_modelo"))
    prio = sum(1 for r in resultados if r.get("prioridad_alta"))
    print(f"casos ciegos (última ronda): {coinc}/{tot} coinciden; discrepancias: "
          f"{fichas_mal} ficha mal, {caso_mal} caso mal, {ambiguo} ambiguas, {revisar} sin árbitro; "
          f"re-extracciones: {rondas}; control 2º modelo: {seg} bloques ({prio} prioridad alta); "
          f"validación: {sum(bool(r['validacion']) for r in resultados)} artículos con fallos")
    (RAIZ / "pipeline" / "informes" / f"{clave}-ciclo.json").write_text(
        json.dumps([{"articulo": r["articulo"], "ciclo": r["ciclo"], "validacion": r["validacion"],
                     "control_segundo_modelo": r.get("control_segundo_modelo"),
                     "prioridad_alta": r.get("prioridad_alta")}
                    for r in resultados], ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    return 0


if __name__ == "__main__":
    sys.exit(main())
