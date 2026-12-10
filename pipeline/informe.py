#!/usr/bin/env python3
"""Paso 6 del pipeline: la cola de revisión humana de una norma, ordenada por prioridad.

  python3 pipeline/informe.py balears      → pipeline/informes/balears-revision.md

Una persona solo mira esto. Lo que no aparece aquí ha pasado todas las comprobaciones.
Incluye cobertura total del cruce N-a-M con AEAT, alertas de disparadores léxicos, alertas de
vigencia 2025 (menciones a 2026) y control de segundo modelo / `Criterios` sin fuente.

La cola se ordena por prioridad: arriba los avisos y dudas que pueden cambiar lo que calcula la
ficha (`Ficha.importe`: una rama de `condiciones`, un importe, un porcentaje, un tope, la base o la
incompatibilidad) y debajo, sin borrarse, los que solo dicen cómo se acredita o se formaliza
(factura, certificado, justificante, plazo, medios de pago, registro, escritura pública, alta en la
Seguridad Social) y los `Criterio` sin fuente AEAT verificable, que son un problema de procedencia
documental. El criterio y el reparto están en `afecta_al_resultado`.
"""
from __future__ import annotations

import json
import re
import sys

from aeat import cruce_aeat
from comun import CORTE_VIGENCIA_2025, RAIZ, ficheros_fichas, sha256_fichero
from generar import clave_orden
from modelo import SCHEMA_VERSION
from normas import NORMAS
from validar import detectar_disparadores_lexicos, detectar_vigencia_2025


# --- Prioridad: lo que cambia un número frente a lo que solo se acredita ---
#
# Sube a prioridad alta todo lo que puede cambiar el resultado del evaluador
# (`LeyEspanola/Territorial/FichaDeduccion.lean`, `Ficha.importe`): cifras, topes, límites,
# umbrales, porcentajes, prorrateos, arrastres e incompatibilidades, y los datos del supuesto con
# los que decide (`modelo.Situacion`: edad, hijos, convivencia, renta, unidad familiar,
# cotitulares) o que delimitan la base (destinatarios, donativos monetarios o en especie,
# participación). Baja a prioridad baja lo que solo dice cómo se justifica o se formaliza
# (factura, certificado, justificante, plazo, medios de pago, registro, escritura pública, alta en
# la Seguridad Social) y la falta de fuente documental. No se borra nada: cada grupo sale listado.
CIFRAS = [
    r"\d[\d.,]*\s*(?:€|euros?|%)",
    r"\b(?:importe|cuant[ií]a|tope|topes|l[ií]mite|l[ií]mites|umbral|porcentaje|prorrate\w*|"
    r"base\s*m[aá]xima|tramo|arrastre\w*)\b",
    r"\bincompatib\w*",
    r"\bse_prorratea\b",
]
SUPUESTOS = [
    r"\b(?:edad|a[nñ]os|hijos?|hijas?|descendient\w*|convive\w*|convivencia|c[oó]nyuges?|"
    r"progenitor\w*|unidad familiar|familia numerosa|monoparental|discapacidad|habitantes|"
    r"municipio\w*|renta|base imponible|cotitular\w*)\b",
    r"\b(?:destinatari\w*|monetari\w*|en especie|participaci[oó]n)\b",
]
PROCEDIMENTALES = [
    r"\bfactura\w*",
    r"\bcertificad\w*",
    r"\bjustific\w*",
    r"\bacredit\w*",
    r"\bdocumental\w*",
    r"\bplazo\b",
    r"\bpago\b",
    r"\bmedios de pago\b",
    r"\befectivo\b",
    r"\bbancari\w*",
    r"\btransferencia\w*",
    r"\bregistro\b",
    r"\bescritura p[uú]blica\b",
    r"\bsello\b",
    r"\bseguridad social\b",
    r"\bcompulsad\w*",
    r"\binforme t[eé]cnico\b",
    r"\bpresentaci[oó]n\b",
]
_CIFRAS = tuple(re.compile(p) for p in CIFRAS)
_SUPUESTOS = tuple(re.compile(p) for p in SUPUESTOS)
_PROCEDIMENTALES = tuple(re.compile(p) for p in PROCEDIMENTALES)
# Un `Criterio` sin fuente AEAT es un problema de procedencia documental, no una cifra, aunque su
# nombre hable de prorrateos o de límites (`prorrateoEntreCotitulares`, `limiteRecaeSobreLa
# Deduccion`): el aviso no dice que la ficha calcule otra cosa.
_SOLO_PROCEDENCIA = re.compile(r"^criterios?\(s\)?\s+sin\s+fuente")
# Si el propio aviso dice que no toca cifras, se le cree: el segundo modelo a veces lo escribe
# («no afecta a cifras ni topes, pero el cierre no puede ignorarlos»).
_NO_TOCA_CIFRAS = re.compile(r"\bno afecta a (?:las )?cifras\b|\bsin afectar a (?:las )?cifras\b")
# Los identificadores de ficha y de criterio van en `backticks` y son lowerCamelCase: dentro de
# `obrasMejoraEficienciaEnergeticaCertificadoHonorarios` no hay ningún certificado que acreditar.
_IDENTIFICADOR = re.compile(r"`[^`]*`")


def afecta_al_resultado(texto: str) -> bool:
    """`True` si el aviso o la duda puede cambiar lo que calcula la ficha; `False` si solo habla de
    acreditación, formalización o procedencia documental.

    Sin marcas se queda en prioridad alta: la cola no debe esconder lo que no sabe clasificar.
    """
    t = _IDENTIFICADOR.sub(" ", texto or "").lower()
    if _SOLO_PROCEDENCIA.match(t) or _NO_TOCA_CIFRAS.search(t):
        return False
    if any(p.search(t) for p in _CIFRAS) or any(p.search(t) for p in _SUPUESTOS):
        return True
    return not any(p.search(t) for p in _PROCEDIMENTALES)


def construir_informe(clave: str) -> tuple[list[str], dict[str, int]]:
    """Devuelve las líneas del informe de `clave` y los contadores que resume `main`.

    No escribe nada: separado de la escritura para poder comprobar el reparto de prioridades en los
    tests sin tocar `pipeline/informes/`.
    """
    n = NORMAS[clave]
    sigla = n["sigla"]
    carpeta = RAIZ / "pipeline" / "fichas" / clave
    arts = [json.loads(p.read_text(encoding="utf-8"))
            for p in sorted(ficheros_fichas(carpeta), key=lambda p: clave_orden(p.stem))]
    mut_p = RAIZ / "pipeline" / "informes" / f"{clave}-mutacion.json"
    mut = json.loads(mut_p.read_text(encoding="utf-8")) if mut_p.exists() else None
    cruce = cruce_aeat(clave)
    sha_boe = sha256_fichero(RAIZ / n["fuente"])

    fichas = [(a["articulo"], d) for a in arts for d in a["deducciones"]]
    encajan = [x for x in fichas if x[1].get("encaja")]
    ult = [a["ciclo"][-1] for a in arts if a.get("ciclo")]
    casos = sum(u["casos"] for u in ult)
    coinc = sum(u["coinciden"] for u in ult)
    rextr = sum(len(a.get("ciclo", [])) - 1 for a in arts)
    pendientes = [(a["articulo"], v) for a in arts if a.get("ciclo")
                  for v in a["ciclo"][-1]["veredictos"] if v.get("veredicto") in ("ficha", "ambiguo")]
    sin_efecto = [s for s in (mut or {}).get("sobreviven", []) if "CIFRA SIN EFECTO" in s]
    sin_caso = [s for s in (mut or {}).get("sobreviven", []) if "falta un caso" in s]
    dudas = [(art, d["id"], du) for art, d in encajan for du in d.get("dudas") or []]
    vigencia = [(art, d) for art, d in fichas if d.get("ejercicios")]
    no_encaja = [(art, d) for art, d in fichas if not d.get("encaja")]

    # Recalcula deterministamente alertas léxicas y 2026 sobre el estado actual
    alertas_lex = [al for a in arts for al in detectar_disparadores_lexicos(clave, a)]
    alertas_2026 = [(a["articulo"], als) for a in arts
                    if (als := detectar_vigencia_2025(clave, a))]
    prio_alta = [(a["articulo"], msg) for a in arts for msg in (a.get("prioridad_alta") or [])]
    avisos_alta = [(art, msg) for art, msg in prio_alta if afecta_al_resultado(msg)]
    avisos_baja = [(art, msg) for art, msg in prio_alta if not afecta_al_resultado(msg)]
    dudas_alta = [x for x in dudas if afecta_al_resultado(x[2]["texto"])]
    dudas_baja = [x for x in dudas if not afecta_al_resultado(x[2]["texto"])]
    ctrl_2m = [(a["articulo"], a["control_segundo_modelo"]) for a in arts
               if a.get("control_segundo_modelo")]

    por_art = {a["articulo"]: a for a in arts}
    unidades_con_ded_sin_aeat = [
        u for u in cruce.unidades_sin_aeat
        if (por_art.get(u) or {}).get("deducciones")
    ]
    unidades_vacias_sin_aeat = [
        u for u in cruce.unidades_sin_aeat
        if not (por_art.get(u) or {}).get("deducciones")
    ]

    ej_ok = sum(x.get("estado") == "coincide" for a in arts
                for x in (a.get("contraste") or {}).get("ejemplos", []))
    ej_tot = sum(len((a.get("contraste") or {}).get("ejemplos", [])) for a in arts)
    con_fuente = sum(1 for _, d in encajan for r in d.get("criterios") or [] if r.get("fuente"))
    sin_fuente = sum(1 for _, d in encajan for r in d.get("criterios") or [] if not r.get("fuente"))

    def c(art: str) -> str:
        return f"[{sigla} {art}]"

    lineas = [
        f"# Revisión de {n['comunidad']}: lo que el pipeline no ha podido cerrar solo",
        "",
        "## Métricas y trazabilidad",
        "",
        f"- Esquema: `v{SCHEMA_VERSION}`. Corte de vigencia: `{CORTE_VIGENCIA_2025}`.",
        f"- Fuente BOE: `{n['fuente']}` (SHA-256 `{sha_boe[:16]}…`).",
        f"- Contraste AEAT: " + (
            f"`{cruce.ruta.relative_to(RAIZ)}` (SHA-256 `{(cruce.sha256 or '')[:16]}…`, "
            f"descargado {cruce.fecha_archivo}): **{cruce.paginas_emparejadas}/{cruce.total_paginas}** "
            f"páginas emparejadas, **{len(cruce.paginas_sin_emparejar)}** sin emparejar."
            if cruce.ruta else "sin fichero AEAT descargado."
        ),
        f"- Unidades de texto: {len(arts)}. Fichas: {len(fichas)}; caben en la plantilla: "
        f"{len(encajan)} ({100 * len(encajan) / max(len(fichas), 1):.0f} %).",
        f"- Casos ciegos (última ronda): {coinc}/{casos} coinciden "
        f"({100 * coinc / max(casos, 1):.1f} %). Re-extracciones por el árbitro: {rextr}.",
        f"- Ejemplos de la guía de la AEAT reproducidos y compilados en Lean: {ej_ok}/{ej_tot}. "
        f"`Criterios` con fuente AEAT: {con_fuente}; sin fuente AEAT: {sin_fuente}.",
        f"- Control de segundo modelo: {len(ctrl_2m)} bloques revisados; {len(avisos_alta)} avisos de "
        f"prioridad alta y {len(avisos_baja)} de prioridad baja (acreditación o procedencia).",
        f"- Dudas anotadas: {len(dudas_alta)} de prioridad alta y {len(dudas_baja)} de prioridad baja.",
        f"- Alertas deterministas: {len(alertas_lex)} disparadores léxicos sin cubrir; "
        f"{len(alertas_2026)} unidades con menciones a 2026.",
    ]
    if mut:
        lineas.append(f"- Mutación: {mut['detectados']}/{mut['total']} mutantes detectados "
                      f"({100 * mut['detectados'] / max(mut['total'], 1):.1f} %).")

    # --- 0. Cobertura AEAT N-a-M ---
    lineas += ["", "## 0. Cobertura del Manual de la AEAT (emparejamiento N-a-M)", ""]
    if cruce.paginas_sin_emparejar:
        lineas.append("### Páginas descargadas de la AEAT sin emparejar con ninguna unidad del BOE (PRIORIDAD ALTA)")
        lineas.append("")
        for p in cruce.paginas_sin_emparejar:
            lineas.append(f"- {p['url']} (descargado {p['fecha']}): {p['motivo']}; "
                          f"referencias detectadas={p['referencias_detectadas']}; "
                          f"normativa={p['normativa']}")
    else:
        lineas.append("- Páginas AEAT perdidas/sin emparejar: **0**.")
    if cruce.referencias_sin_unidad:
        lineas.append("")
        lineas.append("### Referencias adicionales en páginas AEAT fuera de `NORMAS[clave]['articulos']`")
        lineas.append("")
        for r in cruce.referencias_sin_unidad:
            lineas.append(f"- {r['url']}: emparejada con {r['unidades_emparejadas']}, "
                          f"pero también cita {r['referencias_no_en_normas']}")
    if unidades_con_ded_sin_aeat:
        lineas.append(f"- Unidades con deducción sin sección AEAT ({len(unidades_con_ded_sin_aeat)}): "
                      + ", ".join(c(u) for u in unidades_con_ded_sin_aeat) + ".")
    else:
        lineas.append("- Unidades con deducción sin sección AEAT: **0**.")
    if unidades_vacias_sin_aeat:
        lineas.append(f"- Unidades suprimidas/sin deducción sin sección AEAT ({len(unidades_vacias_sin_aeat)}): "
                      + ", ".join(c(u) for u in unidades_vacias_sin_aeat) + ".")

    # --- 1. Discrepancias del árbitro ---
    lineas += ["", "## 1. Discrepancias que el árbitro atribuye a la ficha o al texto (prioridad alta)", ""]
    lineas += [f"- {c(a)} `{v['deduccion']}` ({v['veredicto']}): esperado {v['esperado']} €, ficha "
               f"{v['obtenido']} €. {v.get('motivo', '')} Corrección propuesta: "
               f"{v.get('correccion') or '—'}" for a, v in pendientes] or ["- Ninguna."]

    # --- 1 bis. Contraste AEAT ---
    lineas += ["", "## 1 bis. Contraste con la guía de la AEAT que no se ha cerrado", ""]
    pend_guia = []
    for a in arts:
        con = a.get("contraste") or {}
        for x in con.get("discrepancias", []):
            url_txt = f" ({x['url']}, {x.get('fecha', '')})" if x.get("url") else ""
            pend_guia.append(f"- {c(a['articulo'])} `{x['ficha']}`: {x['que']} (la ley apoya a: "
                             f"{x.get('la_ley_apoya')}). Guía{url_txt}: «{x['cita_guia'][:200]}»")
        for x in con.get("ejemplos", []):
            if x.get("estado") == "DISCREPA":
                pend_guia.append(f"- {c(a['articulo'])} `{x['ficha']}`: ejemplo de la guía "
                                 f"{x['importe']} €, ficha {x['obtenido']} € ({x.get('datos')}).")
    lineas += pend_guia or ["- Nada."]

    # --- 1 ter. Control de segundo modelo y prioridad alta ---
    lineas += ["", "## 1 ter. Control de segundo modelo y `Criterios` sin fuente (prioridad alta)", ""]
    if avisos_alta:
        lineas += [f"- {c(a)} {msg}" for a, msg in avisos_alta]
    else:
        lineas.append("- Ninguna alerta de prioridad alta.")
    if ctrl_2m:
        lineas.append("")
        lineas.append("Resumen de bloques pasados por el segundo modelo:")
        for a, ctrl in ctrl_2m:
            lineas.append(f"- {c(a)} (`{ctrl.get('modelo') or 'sin modelo'}`, "
                          f"conforme={ctrl.get('conforme')}): disparo={'; '.join(ctrl.get('motivos_disparo') or [])}")
    if avisos_baja:
        lineas += ["",
                   "### Prioridad baja: solo acreditación, formalización o procedencia documental "
                   "(se listan, no se borran)",
                   ""]
        lineas += [f"- {c(a)} {msg}" for a, msg in avisos_baja]

    # --- 1 quater. Disparadores léxicos ---
    lineas += ["", "## 1 quater. Disparadores léxicos sin campo estructurado ni justificación", ""]
    lineas += [f"- {c(al['articulo'])} `{al['disparador']}` («{al['coincidencia']}»): "
               f"{al['motivo']}. Texto: «{al['fragmento']}»"
               for al in alertas_lex] or ["- Ninguno."]

    # --- 1 quinquies. Blindaje vigencia 2025 ---
    lineas += ["", "## 1 quinquies. Alertas de vigencia 2025 (menciones a 2026)", ""]
    lineas += [f"- {c(a)}: {al}" for a, als in alertas_2026 for al in als] or ["- Ninguna."]

    # --- 2..6 ---
    lineas += ["", "## 2. Cifras sin efecto (prioridad alta: la cifra está en el campo equivocado)", ""]
    lineas += [f"- {s}" for s in sin_efecto] or ["- Ninguna."]
    lineas += ["", "## 3. Deducciones que no caben en la plantilla (formalizar a mano)", ""]
    lineas += [f"- {c(a)} `{d['id']}`: {d.get('motivo_no_encaja')}" for a, d in no_encaja] or ["- Ninguna."]
    lineas += ["", "## 4. Fichas con vigencia limitada a ciertos ejercicios", ""]
    lineas += [f"- {c(a)} `{d['id']}`: {d['ejercicios']}" for a, d in vigencia] or ["- Ninguna."]
    lineas += ["", "## 5. Dudas anotadas (posibles `Criterios`)", ""]
    lineas += [f"- {c(a)} `{i}`: {du['texto']} Caso: {du['caso']}" for a, i, du in dudas_alta] \
        or ["- Ninguna."]
    if dudas_baja:
        lineas += ["",
                   "### Dudas de prioridad baja: acreditación o formalización (no se borran)",
                   ""]
        lineas += [f"- {c(a)} `{i}`: {du['texto']} Caso: {du['caso']}" for a, i, du in dudas_baja]
    if sin_caso:
        lineas += ["", "## 6. Mutantes sin caso que los detecte", ""] + [f"- {s}" for s in sin_caso]

    resumen = {
        "discrepancias": len(pendientes),
        "avisos_alta": len(avisos_alta),
        "avisos_baja": len(avisos_baja),
        "alertas_lexicas": len(alertas_lex),
        "alertas_2026": len(alertas_2026),
        "paginas_perdidas": len(cruce.paginas_sin_emparejar),
        "cifras_sin_efecto": len(sin_efecto),
        "a_mano": len(no_encaja),
        "dudas_alta": len(dudas_alta),
        "dudas_baja": len(dudas_baja),
    }
    return lineas, resumen


def main() -> int:
    clave = sys.argv[1]
    lineas, r = construir_informe(clave)
    destino = RAIZ / "pipeline" / "informes" / f"{clave}-revision.md"
    destino.write_text("\n".join(lineas) + "\n", encoding="utf-8")
    print(f"{destino.relative_to(RAIZ)}: {r['discrepancias']} discrepancias, "
          f"{r['avisos_alta']} prioridad alta ({r['avisos_baja']} documentales), "
          f"{r['dudas_alta']} dudas altas ({r['dudas_baja']} documentales), "
          f"{r['alertas_lexicas']} alertas léxicas, {r['alertas_2026']} alertas 2026, "
          f"{r['paginas_perdidas']} páginas AEAT perdidas, {r['cifras_sin_efecto']} cifras sin efecto, "
          f"{r['a_mano']} a mano")
    return 0


if __name__ == "__main__":
    sys.exit(main())
