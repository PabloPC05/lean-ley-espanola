#!/usr/bin/env python3
"""Paso 2 del pipeline: comprobaciones deterministas de las fichas, sin modelo.

  G1 forma: tipos, campos obligatorios y prohibición de campos ajenos al tipo de cuantía.
  G2 citas estrictas: cada evidencia es subcadena contigua de ESTA unidad exacta del BOE
     (normalizando solo espacios/saltos de línea) y dentro de los apartados declarados; cada cifra
     de la ficha tiene su PROPIA evidencia literal que contiene ese número.
  G3 cobertura: cada apartado citable del artículo está en una ficha o en «no formalizados».
  G4 coherencia: porcentajes en (0, 100], conjunta ≥ individual, umbrales de la escala crecientes,
     campos de integración válidos (`grupo_exclusion`, `incompatible_con`, `arrastre_ejercicios`),
     motivo cuando la ficha no encaja.
  G5 identificadores: lowerCamelCase ASCII y únicos en la norma.
  G6 colectivo en `limite_renta.incrementos`.
  Disparadores léxicos (cola de revisión): regex sin modelo sobre el texto literal del BOE para
     detectar cláusulas omitidas (prorrateo, conjunta, incompatibilidad, medios de pago/factura,
     arrastre plurianual, colectivos/umbrales y límites conjuntos).
  Blindaje 2025 (cola de revisión): alerta automática si la unidad o su nota BOE menciona 2026.

  python3 pipeline/validar.py balears          → informe; sale 1 si alguna ficha tiene fallos G1-G6
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

from comun import (
    RAIZ,
    alertas_vigencia_2025,
    ficheros_fichas,
    normalizar_estricto,
    nota_modificacion_boe,
    precepto,
    texto_por_apartados,
)
from normas import NORMAS


UNI = ["cero", "uno", "dos", "tres", "cuatro", "cinco", "seis", "siete", "ocho", "nueve", "diez",
       "once", "doce", "trece", "catorce", "quince", "dieciséis", "diecisiete", "dieciocho",
       "diecinueve", "veinte", "veintiuno", "veintidós", "veintitrés", "veinticuatro", "veinticinco",
       "veintiséis", "veintisiete", "veintiocho", "veintinueve"]
DEC = {30: "treinta", 40: "cuarenta", 50: "cincuenta", 60: "sesenta", 70: "setenta", 80: "ochenta",
       90: "noventa"}


def en_letras(n: int) -> list[str]:
    """«36» → «treinta y seis» (y variantes «un»/«una»), para cifras de 0 a 100."""
    if n < 30:
        base = UNI[n]
    elif n == 100:
        return ["cien"]
    elif n < 100:
        d, u = divmod(n, 10)
        base = DEC[d * 10] + (f" y {UNI[u]}" if u else "")
    else:
        return []
    out = {base}
    if base.endswith("uno"):
        out |= {base[:-1], base[:-1] + "a"}
    return sorted(out)


def formas(valor: float, porcentaje: bool) -> list[str]:
    """Cómo puede aparecer un número en el texto del BOE."""
    entero = float(valor).is_integer()
    ent = int(valor)
    miles = f"{ent:,}".replace(",", ".")
    if entero:
        base = {str(ent), miles}
    else:
        dec = f"{valor:.2f}".split(".")[1].rstrip("0") or "0"
        dec2 = f"{valor:.2f}".split(".")[1]
        base = {f"{ent},{dec}", f"{miles},{dec}", f"{ent},{dec2}", f"{miles},{dec2}"}
    letras = {100: ["cien por cien", "ciento por ciento", "cien por ciento", "doble", "duplic"],
              50: ["la mitad"], 200: ["triple", "triplic"]}
    if entero:
        base |= set(en_letras(ent))
    if porcentaje:
        return sorted(base | set(letras.get(ent, []) if entero else []))
    return sorted(base | ({f"{miles},00", f"{ent},00"} if entero else set()))


def contiene_numero(literal: str, valor: float, porcentaje: bool) -> bool:
    low = literal.lower()
    for f in formas(valor, porcentaje):
        if f[0].isdigit():
            if re.search(rf"(?<![\d.,]){re.escape(f)}(?![\d]|[.,]\d)", literal):
                return True
        elif re.search(rf"(?<![a-záéíóúñ])(?<!y ){re.escape(f)}(?![a-záéíóúñ])(?! y )", low) or \
                (f in ("duplic", "triplic") and f in low):
            return True
    return False


def contiene_reparto(literal: str, valor: int) -> bool:
    """«en el ejercicio en que se realice la inversión y en los tres ejercicios siguientes» = 4."""
    if contiene_numero(literal, valor, False):
        return True
    if valor >= 2 and re.search(r"siguientes", literal, re.IGNORECASE):
        return contiene_numero(literal, valor - 1, False)
    return False


def campos_numericos(d: dict) -> list[tuple[str, float, bool]]:
    """(ruta, valor, es_porcentaje) de cada cifra de la ficha."""
    out = []
    c = d.get("cuantia") or {}
    for k in ("porcentaje", "base_maxima", "tope_individual", "tope_conjunta", "tope_por_unidad",
              "importe_base", "por_unidad", "tope", "tope_cuota_porcentaje"):
        if c.get(k) is not None:
            out.append((f"cuantia.{k}", c[k], k in ("porcentaje", "tope_cuota_porcentaje")))
    for i, t in enumerate(c.get("tramos") or []):
        if t.get("hasta") is not None:
            out.append((f"cuantia.tramos[{i}].hasta", t["hasta"], False))
        if t.get("porcentaje") is not None:
            out.append((f"cuantia.tramos[{i}].porcentaje", t["porcentaje"], True))
    lr = d.get("limite_renta") or {}
    for k in ("individual", "conjunta", "desde"):
        if lr.get(k) is not None:
            out.append((f"limite_renta.{k}", lr[k], False))
    if d.get("base_maxima_por_unidad") is not None:
        out.append(("base_maxima_por_unidad", d["base_maxima_por_unidad"], False))
    if d.get("reparto_ejercicios") not in (None, 1):
        out.append(("reparto_ejercicios", d["reparto_ejercicios"], False))
    if d.get("arrastre_ejercicios") is not None:
        out.append(("arrastre_ejercicios", d["arrastre_ejercicios"], False))
    for gi, g in enumerate(d.get("condiciones") or []):
        for ci, cond in enumerate(g or []):
            if cond.get("dato") not in ("familia_numerosa", "familia_numerosa_especial", "monoparental") \
                    and cond.get("valor") is not None:
                out.append((f"condiciones[{gi}][{ci}].valor", cond["valor"],
                            cond.get("dato") == "grado_discapacidad"))
    for ii, inc in enumerate(lr.get("incrementos") or []):
        if inc.get("aumento_porcentaje") is not None:
            out.append((f"limite_renta.incrementos[{ii}].aumento_porcentaje",
                        inc["aumento_porcentaje"], True))
        for ci, cond in enumerate(inc.get("si") or []):
            if cond.get("dato") not in ("familia_numerosa", "familia_numerosa_especial", "monoparental") \
                    and cond.get("valor") is not None:
                out.append((f"limite_renta.incrementos[{ii}].si[{ci}].valor", cond["valor"],
                            cond.get("dato") == "grado_discapacidad"))
    for ii, inc in enumerate(d.get("incrementos") or []):
        if inc.get("aumento_porcentaje") is not None:
            out.append((f"incrementos[{ii}].aumento_porcentaje", inc["aumento_porcentaje"], True))
        for ci, cond in enumerate(inc.get("si") or []):
            if cond.get("dato") not in ("familia_numerosa", "familia_numerosa_especial", "monoparental") \
                    and cond.get("valor") is not None:
                out.append((f"incrementos[{ii}].si[{ci}].valor", cond["valor"],
                            cond.get("dato") == "grado_discapacidad"))
    for i, y in enumerate(d.get("ejercicios") or []):
        out.append((f"ejercicios[{i}]", y, False))
    for k in ("incremento_porcentaje", "porcentaje_si_supera"):
        if lr.get(k) is not None:
            out.append((f"limite_renta.{k}", lr[k], True))
    return out


_CAMPOS_PROHIBIDOS_POR_TIPO = {
    "fija": ("porcentaje", "base_maxima", "tope_individual", "tope_conjunta", "tope_por_unidad", "tramos"),
    "porcentual": ("por_unidad", "importe_base", "tope", "tramos"),
    "escala": ("porcentaje", "por_unidad", "importe_base", "tope_individual", "tope_conjunta", "tope_por_unidad"),
    "tipo_medio": ("porcentaje", "por_unidad", "importe_base", "base_maxima",
                   "tope_individual", "tope_conjunta", "tope_por_unidad", "tramos"),
}


def _datos_usados_en_ficha(d: dict) -> set[str]:
    datos: set[str] = set()
    for g in d.get("condiciones") or []:
        for c in g or []:
            if c.get("dato"):
                datos.add(c["dato"])
    for inc in d.get("incrementos") or []:
        for c in inc.get("si") or []:
            if c.get("dato"):
                datos.add(c["dato"])
    for inc in (d.get("limite_renta") or {}).get("incrementos") or []:
        for c in inc.get("si") or []:
            if c.get("dato"):
                datos.add(c["dato"])
    return datos


def detectar_disparadores_lexicos(clave_norma: str, ficha: dict) -> list[dict]:
    """Detector determinista (sin modelo, coste 0) de cláusulas potencialmente omitidas en el JSON.

    Comprueba patrones léxicos sobre el texto literal de la unidad del BOE; si el texto dispara uno
    y ninguna ficha tiene relleno el campo estructurado correspondiente ni hay justificación explícita
    en `disparadores_no_aplicables`, devuelve la alerta para la cola de revisión humana.
    """
    n = NORMAS[clave_norma]
    art = ficha["articulo"]
    deds = ficha.get("deducciones") or []
    if not deds:
        return []  # precepto suprimido o sin deducciones
    p = precepto(RAIZ / n["fuente"], art)
    texto = normalizar_estricto(p.texto)

    justificados = {
        (x.get("disparador") or "").strip().lower()
        for x in (ficha.get("disparadores_no_aplicables") or [])
        if (x.get("motivo") or "").strip()
    }
    hay_no_encaja = any(not d.get("encaja") for d in deds)
    datos_todos = set().union(*(_datos_usados_en_ficha(d) for d in deds))
    req_texto = " ".join(r for d in deds for r in (d.get("requisitos") or [])).lower()
    nf_texto = " ".join(x.get("motivo", "") for x in (ficha.get("apartados_no_formalizados") or [])).lower()

    reglas = [
        (
            "prorrateo",
            re.compile(r"\bprorrate\w*|\bpartes iguales\b|\bm[aá]s de un contribuyente\b", re.IGNORECASE),
            lambda: any(d.get("se_prorratea") or (d.get("reparto_ejercicios") or 1) > 1 for d in deds)
                    or hay_no_encaja,
            "el texto menciona prorrateo/partes iguales, pero ninguna ficha tiene `se_prorratea: true` ni `reparto_ejercicios > 1`",
        ),
        (
            "tributacion_conjunta",
            re.compile(r"\btributaci[oó]n conjunta\b|\bdeclaraci[oó]n conjunta\b", re.IGNORECASE),
            lambda: any(((d.get("limite_renta") or {}).get("conjunta") is not None)
                        or ((d.get("cuantia") or {}).get("tope_conjunta") is not None) for d in deds),
            "el texto menciona tributación/declaración conjunta, pero ninguna ficha fija `limite_renta.conjunta` ni `cuantia.tope_conjunta`",
        ),
        (
            "incompatibilidad",
            re.compile(r"\bincompatibl\w*|\bno ser[aá] aplicable cuando\b|\bno dar[aá] derecho\b|\bno resultar[aá] aplicable\b",
                       re.IGNORECASE),
            lambda: any(bool(d.get("incompatible_con")) or bool(d.get("grupo_exclusion"))
                        or bool(d.get("variante_de")) for d in deds)
                    or ("incompatib" in nf_texto),
            "el texto menciona incompatibilidad/exclusión, pero ninguna ficha rellena `incompatible_con` ni `grupo_exclusion`",
        ),
        (
            "medios_de_pago_formales",
            re.compile(r"\btransferencia\w*\b|\btarjeta\w*\b|\bcheque\w*\b|\befectivo\b|\bfactura\w*\b",
                       re.IGNORECASE),
            lambda: bool(re.search(r"transferencia|tarjeta|cheque|efectivo|factura|justificante|medio de pago", req_texto)),
            "el texto exige medio de pago o factura, pero no aparece recogido en `requisitos`",
        ),
        (
            "arrastre_plurianual",
            re.compile(r"\bejercicios siguientes\b|\bper[ií]odos? impositivos? siguientes\b|"
                       r"\bcuatro ejercicios\b|\btres ejercicios\b", re.IGNORECASE),
            lambda: any(((d.get("arrastre_ejercicios") or 0) > 0)
                        or ((d.get("reparto_ejercicios") or 1) > 1) for d in deds)
                    or ("arrastr" in nf_texto),
            "el texto menciona ejercicios/períodos siguientes, pero ninguna ficha fija `arrastre_ejercicios` ni `reparto_ejercicios`",
        ),
        (
            "colectivo_discapacidad",
            re.compile(r"\bdiscapacidad\b", re.IGNORECASE),
            lambda: ("grado_discapacidad" in datos_todos) or hay_no_encaja,
            "el texto menciona discapacidad, pero ninguna condición/incremento usa `grado_discapacidad`",
        ),
        (
            "colectivo_familia_numerosa",
            re.compile(r"\bfamilias?\s+numerosas?\b", re.IGNORECASE),
            lambda: ("familia_numerosa" in datos_todos or "familia_numerosa_especial" in datos_todos)
                    or hay_no_encaja,
            "el texto menciona familia numerosa, pero ninguna condición/incremento usa `familia_numerosa`",
        ),
        (
            "colectivo_monoparental",
            re.compile(r"\bmonoparental\w*\b", re.IGNORECASE),
            lambda: ("monoparental" in datos_todos) or hay_no_encaja,
            "el texto menciona familia monoparental, pero ninguna condición/incremento usa `monoparental`",
        ),
        (
            "colectivo_municipio",
            re.compile(r"\bhabitantes\b|\bmunicipio\w*\b", re.IGNORECASE),
            lambda: ("habitantes_municipio" in datos_todos) or hay_no_encaja,
            "el texto menciona habitantes/municipio, pero ninguna condición/incremento usa `habitantes_municipio`",
        ),
        (
            "colectivo_edad",
            re.compile(r"\b(?:menor(?:es)?|mayor(?:es)?)\s+de\s+(?:\d+|edad|dieciocho|veint\w+|treint\w+|sesent\w+|setent\w+|ochent\w+)",
                       re.IGNORECASE),
            lambda: ("edad" in datos_todos) or hay_no_encaja,
            "el texto menciona umbral de edad («menor/mayor de…»), pero ninguna condición/incremento usa `edad`",
        ),
        (
            "limite_conjunto",
            re.compile(r"\bl[ií]mite conjunto\b|\bsuma de las deducciones\b|\bconjuntamente con las deducciones\b",
                       re.IGNORECASE),
            lambda: any(bool(d.get("incompatible_con")) or bool(d.get("grupo_exclusion")) for d in deds)
                    or ("límite conjunto" in nf_texto or "limite conjunto" in nf_texto),
            "el texto menciona límite conjunto o suma de deducciones, sin marca estructurada ni justificación",
        ),
    ]

    alertas: list[dict] = []
    for nombre, patron, cubierto, msg in reglas:
        m = patron.search(texto)
        if not m:
            continue
        if nombre in justificados or (nombre.startswith("colectivo_") and "colectivos_umbrales" in justificados):
            continue
        if cubierto():
            continue
        ini = max(0, m.start() - 35)
        fin = min(len(texto), m.end() + 45)
        alertas.append({
            "articulo": art,
            "disparador": nombre,
            "coincidencia": m.group(0),
            "fragmento": texto[ini:fin],
            "motivo": msg,
        })
    return alertas


def detectar_vigencia_2025(clave_norma: str, ficha: dict) -> list[str]:
    """Devuelve alertas de menciones a 2026 en la unidad o en su nota de modificación BOE."""
    n = NORMAS[clave_norma]
    fuente = RAIZ / n["fuente"]
    art = ficha["articulo"]
    p = precepto(fuente, art)
    nota = nota_modificacion_boe(fuente, art)
    return alertas_vigencia_2025(p.texto, nota)


def validar_articulo(clave_norma: str, ficha: dict, ids: set[str]) -> list[str]:
    n = NORMAS[clave_norma]
    fuente = RAIZ / n["fuente"]
    art = ficha["articulo"]
    p = precepto(fuente, art)
    texto = normalizar_estricto(p.texto)
    por_ap = {k: normalizar_estricto(v) for k, v in texto_por_apartados(fuente, art).items()}
    fallos: list[str] = []
    citables = set(p.apartados())
    cubiertos: set[str] = set()
    for nf in ficha.get("apartados_no_formalizados") or []:
        cubiertos.add(nf.get("apartado"))
        if not (nf.get("motivo") or "").strip():
            fallos.append(f"G1 {nf.get('apartado')}: no formalizado sin motivo")
    ids_articulo = {x.get("id") for x in ficha.get("deducciones") or []}
    for d in ficha.get("deducciones") or []:
        did = d.get("id", "?")
        pre = f"{art}/{did}"
        # G5
        if not re.fullmatch(r"[a-z][A-Za-z0-9]*", did):
            fallos.append(f"G5 {pre}: id no es lowerCamelCase ASCII")
        if did in ids:
            fallos.append(f"G5 {pre}: id repetido en la norma")
        ids.add(did)
        # G1
        c = d.get("cuantia") or {}
        tipo = c.get("tipo")
        if d.get("encaja") and tipo not in ("porcentual", "fija", "escala", "tipo_medio"):
            fallos.append(f"G1 {pre}: tipo de cuantía desconocido {tipo!r}")
        if d.get("encaja") and tipo in _CAMPOS_PROHIBIDOS_POR_TIPO:
            for k in _CAMPOS_PROHIBIDOS_POR_TIPO[tipo]:
                if c.get(k) not in (None, []):
                    fallos.append(f"G1 {pre}: el campo `cuantia.{k}` no aplica al tipo `{tipo}` "
                                  f"(déjalo en null)")
        if d.get("encaja") and tipo == "porcentual" and c.get("porcentaje") is None:
            fallos.append(f"G1 {pre}: porcentual sin porcentaje")
        if d.get("encaja") and tipo == "fija" and c.get("por_unidad") is None:
            fallos.append(f"G1 {pre}: fija sin importe por unidad")
        if d.get("encaja") and tipo == "escala" and not c.get("tramos"):
            fallos.append(f"G1 {pre}: escala sin tramos")
        for a in d.get("apartados") or []:
            cubiertos.add(a)
            if a not in citables:
                fallos.append(f"G3 {pre}: apartado {a} no existe (citables: {sorted(citables)})")
        # G1 campos de integración opcionales
        if d.get("grupo_exclusion") is not None and not re.fullmatch(r"[a-z][A-Za-z0-9]*",
                                                                     str(d["grupo_exclusion"])):
            fallos.append(f"G1 {pre}: `grupo_exclusion` debe ser lowerCamelCase ASCII o null")
        if d.get("incompatible_con") is not None and not isinstance(d["incompatible_con"], list):
            fallos.append(f"G1 {pre}: `incompatible_con` debe ser una lista de referencias")
        if d.get("arrastre_ejercicios") is not None and not (
            isinstance(d["arrastre_ejercicios"], int) and not isinstance(d["arrastre_ejercicios"], bool)
            and d["arrastre_ejercicios"] >= 1
        ):
            fallos.append(f"G4 {pre}: `arrastre_ejercicios` debe ser un entero ≥ 1 o null")
        # G1 condiciones e incrementos legibles
        if d.get("encaja"):
            try:
                from modelo import de_json
                f_chk = de_json(d)
                # G4: detecta grupos OR tautológicos sobre el mismo dato (p. ej. [desde 2, hasta 2]
                # escrito como OR en vez de AND [[desde 2], [hasta 2]])
                for gi, g in enumerate(f_chk.condiciones):
                    datos_g = {cond.dato for cond in g}
                    if len(g) >= 2 and len(datos_g) == 1:
                        dato_g = next(iter(datos_g))
                        if dato_g not in ("familia_numerosa", "familia_numerosa_especial", "monoparental"):
                            pts = {0, 1_000_000}
                            for cond in g:
                                pts |= {max(cond.valor - 1, 0), cond.valor, cond.valor + 1}
                            from modelo import DATOS, Situacion
                            campo = DATOS[dato_g]
                            if all(any(cond.cumple(Situacion(**{campo: pt})) for cond in g) for pt in pts):
                                fallos.append(
                                    f"G4 {pre}: `condiciones[{gi}]` es una tautología sobre `{dato_g}` "
                                    "(para un Y lógico usa grupos separados `[[A], [B]]`, no `[A, B]`)"
                                )
            except (ValueError, KeyError, TypeError, AttributeError) as e:
                fallos.append(f"G1 {pre}: ficha ilegible ({e})")
        # G2 ámbito estricto de `cita_literal` (unidad exacta + apartados declarados + cifra propia)
        evid = d.get("evidencias") or []
        aps_decl = [a for a in (d.get("apartados") or []) if a in por_ap]
        texto_aps = (por_ap.get("__cabecera__", "") + " " +
                     " ".join(por_ap[a] for a in aps_decl)).strip() if aps_decl else texto
        for e in evid:
            lit = normalizar_estricto(e.get("literal", ""))
            if not lit:
                fallos.append(f"G2 {pre}: evidencia vacía para `{e.get('campo')}`")
                continue
            if lit not in texto:
                fallos.append(f"G2 {pre}: la evidencia de `{e.get('campo')}` no es subcadena contigua "
                              f"de esta unidad del BOE: «{lit[:90]}»")
            elif len(por_ap) > 1 and aps_decl and lit not in texto_aps:
                fallos.append(f"G2 {pre}: la evidencia de `{e.get('campo')}` está fuera de los "
                              f"apartados declarados {aps_decl}: «{lit[:90]}»")
        for ruta, valor, pct in campos_numericos(d):
            claves_validas = {ruta}
            if ruta.startswith("ejercicios["):
                claves_validas.add("ejercicios")
            propios = [normalizar_estricto(e.get("literal", "")) for e in evid
                       if e.get("campo") in claves_validas]
            propios = [x for x in propios if x and x in texto]
            if ruta == "reparto_ejercicios":
                ok_num = any(contiene_reparto(x, int(valor)) for x in propios)
                en_texto = contiene_reparto(texto, int(valor))
            else:
                ok_num = any(contiene_numero(x, valor, pct) for x in propios)
                en_texto = contiene_numero(texto, valor, pct)
            if ok_num:
                continue
            if en_texto:
                fallos.append(f"G2 {pre}: `{ruta}`={valor} sin evidencia propia que contenga esa cifra "
                              "(añade su `evidencia` literal con ese `campo`)")
            else:
                fallos.append(f"G2 {pre}: `{ruta}`={valor} NO aparece en el texto de esta unidad")
        # G4
        if c.get("porcentaje") is not None and not (0 < c["porcentaje"] <= 100):
            fallos.append(f"G4 {pre}: porcentaje fuera de (0, 100]")
        if (c.get("tope_conjunta") or 0) and (c.get("tope_individual") or 0) and \
                c["tope_conjunta"] < c["tope_individual"]:
            fallos.append(f"G4 {pre}: tope conjunto menor que el individual")
        lr = d.get("limite_renta") or {}
        if lr.get("individual") and lr.get("conjunta") and lr["conjunta"] < lr["individual"]:
            fallos.append(f"G4 {pre}: límite conjunto menor que el individual")
        hastas = [t.get("hasta") for t in c.get("tramos") or []]
        nums = [h for h in hastas if h is not None]
        if nums != sorted(nums) or (hastas and hastas[-1] is not None and tipo == "escala"):
            fallos.append(f"G4 {pre}: tramos no crecientes o sin tramo final abierto")
        if d.get("encaja") and lr.get("incremento_porcentaje") is not None and not d.get("condiciones"):
            fallos.append(f"G6 {pre}: `incremento_porcentaje` sin colectivo: si el límite sube para un "
                          "colectivo, ponlo en `limite_renta.incrementos` de la MISMA ficha (con su "
                          "condición en `si`) y deja `incremento_porcentaje` en null")
        if d.get("reparto_ejercicios") is not None and not (
            isinstance(d["reparto_ejercicios"], int) and not isinstance(d["reparto_ejercicios"], bool)
            and d["reparto_ejercicios"] >= 1
        ):
            fallos.append(f"G4 {pre}: reparto_ejercicios debe ser un entero ≥ 1")
        if d.get("variante_de") and d["variante_de"] not in ids_articulo:
            fallos.append(f"G4 {pre}: variante_de apunta a una ficha que no está en el artículo")
        if not d.get("encaja") and not (d.get("motivo_no_encaja") or "").strip():
            fallos.append(f"G4 {pre}: no encaja y no dice por qué")
    for a in sorted(citables - cubiertos):
        fallos.append(f"G3 {art}: apartado {a} sin ficha ni motivo de no formalizado")
    return fallos


def validar(clave_norma: str) -> tuple[int, int, list[str], list[dict], list[tuple[str, list[str]]]]:
    carpeta = RAIZ / "pipeline" / "fichas" / clave_norma
    ids: set[str] = set()
    fallos: list[str] = []
    alertas_lex: list[dict] = []
    alertas_2026: list[tuple[str, list[str]]] = []
    total = ok = 0
    for f in ficheros_fichas(carpeta):
        ficha = json.loads(f.read_text(encoding="utf-8"))
        fs = validar_articulo(clave_norma, ficha, ids)
        total += 1
        ok += not fs
        fallos += fs
        alertas_lex += detectar_disparadores_lexicos(clave_norma, ficha)
        als26 = detectar_vigencia_2025(clave_norma, ficha)
        if als26:
            alertas_2026.append((ficha["articulo"], als26))
    return total, ok, fallos, alertas_lex, alertas_2026


def main() -> int:
    clave = sys.argv[1]
    total, ok, fallos, alertas_lex, alertas_2026 = validar(clave)
    for x in fallos:
        print(x)
    print(f"{ok}/{total} artículos sin fallos G1-G6; "
          f"{len(alertas_lex)} alertas léxicas para revisión; "
          f"{len(alertas_2026)} unidades con alerta de vigencia 2026")
    return 1 if fallos else 0


if __name__ == "__main__":
    sys.exit(main())
