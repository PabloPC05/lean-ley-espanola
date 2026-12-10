#!/usr/bin/env python3
"""Paso 2 del pipeline: comprobaciones deterministas de las fichas, sin modelo.

  G1 forma: tipos y campos obligatorios.
  G2 cifras: cada número de la ficha tiene una evidencia que está LITERALMENTE en el texto y que
     contiene ese número escrito como lo escribe el BOE.
  G3 cobertura: cada apartado citable del artículo está en una ficha o en «no formalizados».
  G4 coherencia: porcentajes en (0, 100], conjunta ≥ individual, umbrales de la escala crecientes,
     motivo cuando la ficha no encaja.
  G5 identificadores: lowerCamelCase ASCII y únicos en la norma.

  python3 pipeline/validar.py balears          → informe; sale 1 si alguna ficha no pasa
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

from comun import RAIZ, normalizar, precepto
from normas import NORMAS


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
    letras = {100: ["cien por cien", "ciento por ciento", "cien por ciento"], 50: ["la mitad"]}
    if porcentaje:
        return sorted(base | set(letras.get(ent, []) if entero else []))
    return sorted(base | ({f"{miles},00", f"{ent},00"} if entero else set()))


def contiene_numero(literal: str, valor: float, porcentaje: bool) -> bool:
    for f in formas(valor, porcentaje):
        if re.search(rf"(?<![\d.,]){re.escape(f)}(?![\d]|[.,]\d)", literal):
            return True
    return False


def campos_numericos(d: dict) -> list[tuple[str, float, bool]]:
    """(ruta, valor, es_porcentaje) de cada cifra de la ficha."""
    out = []
    c = d.get("cuantia") or {}
    for k in ("porcentaje", "base_maxima", "tope_individual", "tope_conjunta", "tope_por_unidad",
              "por_unidad", "tope", "tope_cuota_porcentaje"):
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
    for i, y in enumerate(d.get("ejercicios") or []):
        out.append((f"ejercicios[{i}]", y, True))
    for k in ("incremento_porcentaje", "porcentaje_si_supera"):
        if lr.get(k) is not None:
            out.append((f"limite_renta.{k}", lr[k], True))
    return out


def validar_articulo(clave_norma: str, ficha: dict, ids: set[str]) -> list[str]:
    n = NORMAS[clave_norma]
    art = ficha["articulo"]
    p = precepto(RAIZ / n["fuente"], art)
    texto = normalizar(p.texto)
    fallos: list[str] = []
    citables = set(p.apartados())
    cubiertos: set[str] = set()
    for nf in ficha.get("apartados_no_formalizados") or []:
        cubiertos.add(nf.get("apartado"))
        if not (nf.get("motivo") or "").strip():
            fallos.append(f"G1 {nf.get('apartado')}: no formalizado sin motivo")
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
        if d.get("encaja") and c.get("tipo") not in ("porcentual", "fija", "escala", "tipo_medio"):
            fallos.append(f"G1 {pre}: tipo de cuantía desconocido {c.get('tipo')!r}")
        if d.get("encaja") and c.get("tipo") == "porcentual" and c.get("porcentaje") is None:
            fallos.append(f"G1 {pre}: porcentual sin porcentaje")
        if d.get("encaja") and c.get("tipo") == "fija" and c.get("por_unidad") is None:
            fallos.append(f"G1 {pre}: fija sin importe por unidad")
        if d.get("encaja") and c.get("tipo") == "escala" and not c.get("tramos"):
            fallos.append(f"G1 {pre}: escala sin tramos")
        for a in d.get("apartados") or []:
            cubiertos.add(a)
            if a not in citables:
                fallos.append(f"G3 {pre}: apartado {a} no existe (citables: {sorted(citables)})")
        # G2
        evid = d.get("evidencias") or []
        for e in evid:
            lit = normalizar(e.get("literal", ""))
            if lit and lit not in texto:
                fallos.append(f"G2 {pre}: la evidencia de {e.get('campo')} no está en el texto: "
                              f"«{lit[:90]}»")
        literales = [normalizar(e.get("literal", "")) for e in evid
                     if normalizar(e.get("literal", "")) in texto]
        for ruta, valor, pct in campos_numericos(d):
            propios = [normalizar(e.get("literal", "")) for e in evid if e.get("campo") == ruta]
            propios = [x for x in propios if x in texto]
            if any(contiene_numero(x, valor, pct) for x in propios):
                continue
            if any(contiene_numero(x, valor, pct) for x in literales):
                continue  # la cifra está en otra evidencia literal: vale
            if contiene_numero(texto, valor, pct):
                fallos.append(f"G2 {pre}: {ruta}={valor} sin evidencia (la cifra sí está en el texto)")
            else:
                fallos.append(f"G2 {pre}: {ruta}={valor} NO aparece en el texto")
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
        if nums != sorted(nums) or (hastas and hastas[-1] is not None and c.get("tipo") == "escala"):
            fallos.append(f"G4 {pre}: tramos no crecientes o sin tramo final abierto")
        if not d.get("encaja") and not (d.get("motivo_no_encaja") or "").strip():
            fallos.append(f"G4 {pre}: no encaja y no dice por qué")
    for a in sorted(citables - cubiertos):
        fallos.append(f"G3 {art}: apartado {a} sin ficha ni motivo de no formalizado")
    return fallos


def validar(clave_norma: str) -> tuple[int, int, list[str]]:
    carpeta = RAIZ / "pipeline" / "fichas" / clave_norma
    ids: set[str] = set()
    fallos: list[str] = []
    total = ok = 0
    for f in sorted(carpeta.glob("*.json")):
        ficha = json.loads(f.read_text(encoding="utf-8"))
        fs = validar_articulo(clave_norma, ficha, ids)
        total += 1
        ok += not fs
        fallos += fs
    return total, ok, fallos


def main() -> int:
    clave = sys.argv[1]
    total, ok, fallos = validar(clave)
    for x in fallos:
        print(x)
    print(f"{ok}/{total} artículos sin fallos")
    return 1 if fallos else 0


if __name__ == "__main__":
    sys.exit(main())
