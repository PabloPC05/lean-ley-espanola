"""Paso 4 ter del pipeline: contraste de las fichas con la guía de la AEAT (la interpretación publicada
por la administración, bajada con `aeat.py` a `fuentes/contraste/`).

Por cada unidad de texto, un encargo al modelo con la ley, la guía (todas las secciones N-a-M que la
citan) y las fichas devuelve:
  - discrepancias entre ficha y guía (→ observaciones para re-extraer la ficha);
  - criterios: puntos donde la guía fija una lectura que el texto deja abierta. La lectura de la AEAT
    pasa a ser la adoptada por defecto y se cita como `Fuente:` con URL exacta y fecha de descarga. Si
    el punto no es que el texto lo deje abierto sino que no lo dice en absoluto, el criterio se marca
    `solo_en_guia`: queda documentado con esa etiqueta y su cita, en vez de como discrepancia sin dueño
    en la cola de re-extracción;
  - ejemplos numéricos de la guía, que se evalúan con la ficha y, si coinciden, se guardan para ser
    compilados en Lean (`example ... := by decide`) citando la URL del Manual.

Comprobaciones deterministas: toda cita a la guía está literalmente en ella; las cifras de los
cambios están en la ley; un criterio solo se acepta si cambia el importe en algún caso.
"""
from __future__ import annotations

import copy
import json
import re

from aeat import SeccionAEAT, cruce_aeat
from comun import RAIZ, json_de, normalizar, normalizar_estricto, precepto, preguntar, texto_por_apartados
from modelo import cent, de_json, lean_cent_val, lean_situacion
from normas import NORMAS

PROMPT = """Contrastas la formalización de una deducción autonómica del IRPF con la guía que publica la
Agencia Tributaria (Manual práctico de Renta 2025). No uses herramientas: trabaja SOLO con los dos textos.
La ley manda; la guía es la interpretación de la administración.

FICHAS (la formalización):
{FICHAS}

Devuelve SOLO JSON:
{{
 "discrepancias": [{{"ficha": "id", "que": "qué dice la ficha y qué dice la guía, en una frase",
                     "cita_guia": "frase copiada literalmente de la guía",
                     "la_ley_apoya": "ficha|guia|las_dos"}}],
 "criterios": [{{"ficha": "id", "criterio": "nombreLowerCamelCase",
                 "pregunta": "qué deja abierto la ley, en una frase",
                 "lectura_guia": "la de la guía, en una frase",
                 "lectura_otra": "la otra lectura razonable de la ley, en una frase",
                 "solo_en_guia": false,
                 "cambios_para_guia": {{"ruta.del.campo": "valor nuevo"}},
                 "cambios_para_otra": {{"ruta.del.campo": "valor nuevo"}},
                 "caso": "ejemplo concreto con los dos importes",
                 "cita_guia": "frase copiada literalmente de la guía"}}],
 "ejemplos": [{{"ficha": "id", "datos": {{...}}, "importe": 123.45,
                "cita_guia": "frase literal de la guía con el ejemplo o el importe"}}]
}}

Reglas:
- Una discrepancia es una cifra, umbral, tope, colectivo o regla de cálculo en que la ficha y la guía
  difieren. Di con `la_ley_apoya` cuál de las dos sigue el texto de la ley. Lo que la guía afirma y el
  artículo NI dice NI contradice no es una discrepancia: va en `criterios` con `solo_en_guia: true`.
- Un criterio es un punto que la LEY deja abierto y la guía resuelve (por ejemplo: si un incremento
  del apartado 1 alcanza o no a los ejercicios siguientes del apartado 2, si un «incremento adicional
  por hijo» suma o no una cuantía base inicial, si un tope elevado cuenta solo hijos menores de cierta
  edad o todos los hijos). `cambios_para_guia` es lo que hay que cambiar en la ficha para que siga la
  guía ({{}} si ya la sigue) y `cambios_para_otra` lo que hay que cambiar para la otra lectura. Las
  rutas son campos de la ficha: "cuantia.por_unidad", "cuantia.importe_base",
  "cuantia.tope_individual", "cuantia.tope_por_unidad", "condiciones", "incrementos",
  "limite_renta.incrementos", "limite_renta.individual", "se_prorratea", "base_maxima_por_unidad",
  "reparto_ejercicios"… Usa solo cifras que estén en la ley.
- `solo_en_guia`: true cuando el artículo no dice nada del punto y solo la guía lo fija (un supuesto o
  una regla que el texto no menciona: prorrateo entre cónyuges, un colectivo que la ley no nombra, un
  requisito que solo añade la guía). `false` cuando la ley regula el punto y admite dos lecturas.
  `lectura_otra` describe entonces lo que dice hoy la ficha con el silencio del artículo, y
  `cambios_para_otra` lo que la deja así. No es una cifra nueva: no inventes ninguna que la ley no
  diga; si el punto exige una cifra que no está en el texto, no lo propongas.
- En FICHAS, las `dudas` marcadas `solo_en_guia: true` ya constan como de la guía: confírmalas con su
  cita literal o ignóralas si la guía no las dice; no las repitas como discrepancia.
- `ejemplos`: si la guía trae un ejemplo numérico con importe o una tabla que fije el importe de un
  caso concreto, extráelo. `datos` usa las claves: gasto, unidades, conjunta, base_imponible,
  requisitos, compartida, cotitulares, cuota_integra_autonomica, tipo_medio, edad,
  grado_discapacidad, hijos, habitantes_municipio, familia_numerosa, familia_numerosa_especial,
  monoparental.
- Listas vacías si no hay nada.

LEY ({ARTICULO}):
<<<
{LEY}
>>>

GUÍA DE LA AEAT ({URLS}):
<<<
{GUIA}
>>>
"""


def secciones_aeat(clave: str, ej: str = "2025") -> dict[str, list[tuple[str, str]]]:
    """Compatibilidad: secciones de la guía por unidad («5.Dos», «4quater»): [(url, texto)]."""
    c = cruce_aeat(clave, ej)
    return {u: [(s.url, s.texto) for s in secs] for u, secs in c.por_unidad.items()}


def secciones_aeat_detalladas(clave: str, ej: str = "2025") -> dict[str, list[SeccionAEAT]]:
    """Secciones N-a-M completas (URL, fecha de descarga, texto, citas) por unidad del BOE."""
    return cruce_aeat(clave, ej).por_unidad


def _seccion_de_cita(secs: list[SeccionAEAT], cita: str) -> SeccionAEAT | None:
    """Devuelve la sección AEAT exacta que contiene `cita` literalmente (normalizando espacios)."""
    if not cita:
        return None
    cn = _texto_guia(cita)
    if not cn:
        return None
    for s in secs:
        if cn in _texto_guia(s.texto):
            return s
    return None


def poner(d: dict, ruta: str, valor) -> None:
    from criterios import poner as p
    p(d, ruta, valor)


def _borde_izquierdo(texto: str, i: int) -> int:
    """Inicio de la palabra en la que cae `i`: el primer carácter tras el espacio anterior."""
    while i > 0 and texto[i - 1] != " ":
        i -= 1
    return i


def _borde_derecho(texto: str, i: int) -> int:
    """Fin de la palabra en la que cae `i`: el primer espacio posterior."""
    while i < len(texto) and texto[i] != " ":
        i += 1
    return i


ANCHO_CITA = 160


def recortar_cita(cita: str, limite: int = ANCHO_CITA) -> str:
    """Recorta una cita a `limite` caracteres sin acabar a mitad de palabra.

    El texto completo sigue en la guía descargada (con su SHA-256 en la trazabilidad), así que aquí
    solo se recorta lo que se copia al docstring Lean y al informe: los espacios de la maquetación se
    unifican, se quitan los guiones blandos de la AEAT y, si se corta, se cierra con «…» para que se
    vea que falta texto. Nunca deja una palabra partida y lo que queda sigue siendo un prefijo literal
    de la guía.
    """
    texto = " ".join((cita or "").replace("\u00ad", "").split())
    if len(texto) <= limite:
        return texto
    corte = _borde_izquierdo(texto, limite) or limite
    return texto[:corte].rstrip() + "…"


def _texto_guia(texto: str) -> str:
    """Texto de la guía listo para comprobar citas: sin los guiones blandos (U+00AD) que mete la
    maquetación del Manual y que el modelo nunca reproduce, y con los espacios unificados."""
    return normalizar((texto or "").replace("\u00ad", ""))


def _fragmento_con_numero(texto_norm: str, valor: float, porcentaje: bool) -> str | None:
    """Extrae una subcadena contigua corta (<160 car.) de `texto_norm` que contiene `valor`."""
    from validar import formas
    low = texto_norm.lower()
    for f in formas(valor, porcentaje):
        if f[0].isdigit():
            m = re.search(rf"(?<![\d.,]){re.escape(f)}(?![\d]|[.,]\d)", texto_norm)
        elif f in ("duplic", "triplic"):
            m = re.search(re.escape(f), low)
        else:
            m = re.search(rf"(?<![a-záéíóúñ])(?<!y ){re.escape(f)}(?![a-záéíóúñ])(?! y )", low)
        if m:
            # Ajusta a bordes de palabra para que sea una cita limpia y contigua
            ini = _borde_izquierdo(texto_norm, max(0, m.start() - 45))
            fin = _borde_derecho(texto_norm, min(len(texto_norm), m.end() + 65))
            return texto_norm[ini:fin].strip()
    return None


def _completar_evidencias(d: dict, texto_unidad: str, por_ap: dict[str, str] | None = None) -> None:
    """Tras aplicar `cambios_para_guia`, garantiza que cada cifra nueva en `d` tiene su propia
    evidencia literal contigua dentro de los apartados declarados de `d`."""
    from validar import campos_numericos, contiene_numero, contiene_reparto
    texto_est = normalizar_estricto(texto_unidad)
    if por_ap:
        aps_decl = [a for a in (d.get("apartados") or []) if a in por_ap]
        texto_busq = (por_ap.get("__cabecera__", "") + " " +
                      " ".join(por_ap[a] for a in aps_decl)).strip() if aps_decl else texto_est
    else:
        texto_busq = texto_est
    evid = d.setdefault("evidencias", [])
    for ruta, valor, pct in campos_numericos(d):
        claves_validas = {ruta, "ejercicios"} if ruta.startswith("ejercicios[") else {ruta}
        propios = [normalizar_estricto(e.get("literal", "")) for e in evid
                   if e.get("campo") in claves_validas]
        propios = [x for x in propios if x and x in texto_busq]
        ok = (any(contiene_reparto(x, int(valor)) for x in propios)
              if ruta == "reparto_ejercicios"
              else any(contiene_numero(x, valor, pct) for x in propios))
        if not ok:
            frag = _fragmento_con_numero(texto_busq, valor, pct) or _fragmento_con_numero(texto_est, valor, pct)
            if frag:
                evid.append({"campo": ruta, "literal": frag})


def contrastar(clave: str, art: dict) -> dict:
    """Añade a `art` el contraste con la guía: `contraste` (discrepancias, ejemplos, criterios que
    constan solo en la guía) y criterios con fuente (URL + fecha) en las fichas. Devuelve el dict de
    contraste."""
    from criterios import situaciones_amplias
    from ciegos import situacion
    from validar import campos_numericos, contiene_numero

    secs = secciones_aeat_detalladas(clave).get(art["articulo"], [])
    deds = [d for d in art["deducciones"] if d.get("encaja")]
    art["contraste"] = {
        "guia": [s.url for s in secs],
        "guia_fechas": {s.url: s.fecha for s in secs},
        "discrepancias": [],
        "ejemplos": [],
        "solo_en_guia": [],
        "rechazados": [],
    }
    if not secs or not deds:
        return art["contraste"]
    n = NORMAS[clave]
    fuente = RAIZ / n["fuente"]
    ley = precepto(fuente, art["articulo"]).texto
    por_ap = {k: normalizar_estricto(v) for k, v in texto_por_apartados(fuente, art["articulo"]).items()}
    guia = "\n\n".join(f"[{s.url}]\n{s.texto}" for s in secs)
    ley_n = normalizar(ley)
    fichas = [{k: d.get(k) for k in ("id", "nombre", "cuantia", "limite_renta", "se_prorratea",
                                     "base_maxima_por_unidad", "reparto_ejercicios",
                                     "condiciones", "incrementos", "requisitos", "dudas")} for d in deds]
    prompt = PROMPT.format(
        FICHAS=json.dumps(fichas, ensure_ascii=False, indent=1),
        ARTICULO=art["articulo"],
        LEY=ley,
        URLS=", ".join(s.url for s in secs),
        GUIA=guia,
    )
    try:
        r = json_de(preguntar(prompt, f"contraste-{clave}-{art['articulo']}", thinking="high"))
    except (ValueError, json.JSONDecodeError):
        art["contraste"]["rechazados"].append("el modelo no devolvió JSON")
        return art["contraste"]
    por_id = {d["id"]: d for d in deds}

    for x in r.get("discrepancias") or []:
        sec = _seccion_de_cita(secs, x.get("cita_guia", ""))
        if x.get("ficha") in por_id and sec is not None:
            x["url"] = sec.url
            x["fecha"] = sec.fecha
            art["contraste"]["discrepancias"].append(x)
        else:
            art["contraste"]["rechazados"].append({"discrepancia": x, "motivo": "cita no literal"})

    for x in r.get("ejemplos") or []:
        d = por_id.get(x.get("ficha"))
        sec = _seccion_de_cita(secs, x.get("cita_guia", ""))
        if d is None or sec is None:
            art["contraste"]["rechazados"].append({"ejemplo": x, "motivo": "ficha o cita no válidas"})
            continue
        try:
            s = situacion(x.get("datos") or {})
            obtenido = de_json(d).importe(s)
            esperado = cent(round(float(x["importe"]), 2))
        except (ValueError, TypeError, KeyError) as e:
            art["contraste"]["rechazados"].append({"ejemplo": x, "motivo": str(e)})
            continue
        x["obtenido"] = obtenido / 100
        x["estado"] = "coincide" if abs(obtenido - esperado) <= 1 else "DISCREPA"
        x["url"] = sec.url
        x["fecha"] = sec.fecha
        x["lean"] = (f"example : {d['id']}.importe {lean_situacion(s)} = "
                     f"{lean_cent_val(obtenido)} := by decide")
        art["contraste"]["ejemplos"].append(x)

    for x in r.get("criterios") or []:
        d = por_id.get(x.get("ficha"))
        sec = _seccion_de_cita(secs, x.get("cita_guia", ""))
        if d is None or sec is None:
            art["contraste"]["rechazados"].append({"criterio": x, "motivo": "ficha o cita no válidas"})
            continue
        # El artículo no dice nada del punto y solo lo fija la guía: el criterio nace marcado.
        # Solo el booleano explícito cuenta: si llega cualquier otra cosa, el criterio se trata como
        # de la ley, que es lo que no añade ninguna afirmación sobre el silencio del artículo.
        solo = x.get("solo_en_guia") is True
        guia_d = copy.deepcopy(d)
        otra_d = copy.deepcopy(d)
        try:
            for ruta, v in (x.get("cambios_para_guia") or {}).items():
                poner(guia_d, ruta, v)
            for ruta, v in (x.get("cambios_para_otra") or {}).items():
                poner(otra_d, ruta, v)
            fg, fo = de_json(guia_d), de_json(otra_d)
        except (ValueError, KeyError, TypeError, IndexError, AttributeError) as e:
            art["contraste"]["rechazados"].append({"criterio": x, "motivo": f"cambios ilegibles: {e}"})
            continue
        nuevas = [(ruta, v) for f_ in (guia_d, otra_d) for ruta, v, pct in campos_numericos(f_)
                  if not contiene_numero(ley_n, v, pct)]
        if nuevas:
            motivo = ("criterio solo en la guía: la cifra no está en la ley y no se adopta"
                      if solo else f"cifras fuera de la ley: {nuevas}")
            art["contraste"]["rechazados"].append({"criterio": x, "motivo": motivo})
            continue
        if not any(fg.importe(s) != fo.importe(s) for s in situaciones_amplias(fg)):
            art["contraste"]["rechazados"].append({"criterio": x, "motivo": "no cambia el importe"})
            continue
        # Comprueba que ni la lectura de la guía ni la alternativa introducen errores G1/G4 (p. ej. tautologías)
        from validar import validar_articulo
        _completar_evidencias(guia_d, ley, por_ap)
        prueba_art = copy.deepcopy(art)
        prueba_art["deducciones"] = [guia_d if dd["id"] == d["id"] else dd
                                     for dd in prueba_art["deducciones"]]
        fallos_g = [err for err in validar_articulo(clave, prueba_art, set())
                    if err.startswith(("G1 ", "G4 ", "G6 "))]
        if fallos_g:
            art["contraste"]["rechazados"].append({"criterio": x, "motivo": f"ficha guía inválida: {fallos_g}"})
            continue
        # la lectura de la guía pasa a ser la de la ficha; la otra, la alternativa del criterio
        campos_modelo = ("cuantia", "limite_renta", "se_prorratea", "condiciones", "incrementos",
                         "base_maxima_por_unidad", "reparto_ejercicios")
        for k in campos_modelo:
            if k in guia_d:
                d[k] = guia_d.get(k)
        _completar_evidencias(d, ley, por_ap)
        alternativa = {}
        for k in campos_modelo:
            if otra_d.get(k) != guia_d.get(k):
                alternativa[k] = otra_d.get(k)
        nombre = re.sub(r"[^A-Za-z0-9]", "", x.get("criterio") or "criterioAeat") or "criterioAeat"
        nombre = nombre[0].lower() + nombre[1:]
        # Evita duplicar si el triaje sin fuente ya propuso un criterio con el mismo efecto
        existentes = []
        for r_ in d.get("criterios") or []:
            if r_.get("criterio") == nombre:
                continue
            try:
                alt_ = copy.deepcopy(d)
                for ruta_, v_ in (r_.get("cambios") or {}).items():
                    poner(alt_, ruta_, v_)
                falt_ = de_json(alt_)
                if any(fg.importe(s) != falt_.importe(s)
                       for s in situaciones_amplias(fg) + situaciones_amplias(falt_)):
                    existentes.append(r_)
            except (ValueError, KeyError, TypeError, IndexError, AttributeError):
                continue
        fuente_criterio = (f"AEAT, Manual práctico de Renta 2025, «{recortar_cita(x.get('cita_guia'))}» "
                           f"({sec.url}, consultado el {sec.fecha})")
        if solo:
            fuente_criterio += (f"; solo en la guía: el artículo {art['articulo']} no dice nada de "
                                "este punto y la lectura adoptada es la del Manual")
        d["criterios"] = [{
            "criterio": nombre,
            "pregunta": x.get("pregunta", ""),
            "lectura_adoptada": x.get("lectura_guia", "") + " (la de la AEAT)",
            "lectura_alternativa": x.get("lectura_otra", ""),
            "solo_en_guia": solo,
            "cambios": alternativa,
            "caso": x.get("caso", ""),
            "fuente": fuente_criterio,
            "fuente_url": sec.url,
            "fuente_fecha": sec.fecha,
        }] + existentes
        d["criterios"] = d["criterios"][:3]
        if solo:
            art["contraste"]["solo_en_guia"].append({
                "ficha": d["id"], "criterio": nombre, "cita_guia": x.get("cita_guia", ""),
                "url": sec.url,
            })
    return art["contraste"]


def observaciones(contraste: dict) -> list[str]:
    """Lo que el contraste obliga a revisar en la ficha: discrepancias en las que la ley apoya a la
    guía y ejemplos de la guía que la ficha no reproduce. Una discrepancia cuya cita ya está
    documentada como criterio «solo en la guía» de esa misma ficha no se repite: tiene dueño."""
    ya_documentadas = {(x.get("ficha"), _texto_guia(x.get("cita_guia", "")))
                       for x in contraste.get("solo_en_guia") or []}
    obs = [f"- Ficha `{x['ficha']}`: {x['que']} La guía dice: «{x['cita_guia']}»."
           for x in contraste.get("discrepancias", [])
           if x.get("la_ley_apoya") in ("guia", "las_dos")
           and (x.get("ficha"), _texto_guia(x.get("cita_guia", ""))) not in ya_documentadas]
    obs += [f"- Ficha `{x['ficha']}`: el ejemplo de la guía da {x['importe']} € y la ficha "
            f"{x['obtenido']} € con {x.get('datos')} («{x['cita_guia']}»)."
            for x in contraste.get("ejemplos", []) if x.get("estado") == "DISCREPA"]
    return obs
