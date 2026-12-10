#!/usr/bin/env python3
"""Cobertura por artículos de todas las normas tributarias y de Hacienda de `fuentes/es/`.

Para cada norma con sigla de cita conocida cuenta qué artículos aparecen citados al menos una vez
(`[LGT 12.1]`, `[LIVA 91.Uno]`…) en algún `.lean` de `LeyEspanola/`, y los agrupa por bloque. Es la
medida gruesa que alimenta `PLAN.md`: una cita no dice que el artículo esté formalizado entero
(puede estar marcado «no formalizado» o formalizado en parte); el detalle por apartado de las leyes
registradas en `scripts/norma.py` (CE e IRPF) lo da `norma.py cobertura`.

Uso:
  python3 scripts/cobertura_leyes.py            tabla Markdown por norma y resumen por bloque
  python3 scripts/cobertura_leyes.py --faltan   añade los artículos sin citar de cada norma
"""
from __future__ import annotations

import argparse
import re
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent

BLOQUES = {
    "A": "Ley General Tributaria",
    "B": "Leyes de los impuestos estatales",
    "R": "Reglamentos",
    "C": "Financiación territorial y local",
    "D": "Hacienda Pública no tributaria",
    "E": "Otros tributos y regímenes especiales",
    "P": "Normas de las que solo interesa una parte (no cuentan en el total)",
}

# sigla de cita, identificador BOE, nombre, bloque
NORMAS = [
    ("LGT", "2003-23186", "Ley General Tributaria (Ley 58/2003)", "A"),
    ("LIRPF", "2006-20764", "IRPF (Ley 35/2006)", "B"),
    ("LIS", "2014-12328", "Impuesto sobre Sociedades (Ley 27/2014)", "B"),
    ("LIVA", "1992-28740", "IVA (Ley 37/1992)", "B"),
    ("TRLIRNR", "2004-4527", "IRNR (RDLeg 5/2004)", "B"),
    ("LISD", "1987-28141", "Sucesiones y Donaciones (Ley 29/1987)", "B"),
    ("LIP", "1991-14392", "Patrimonio (Ley 19/1991)", "B"),
    ("LITPAJD", "1993-25359", "ITP y AJD (RDLeg 1/1993)", "B"),
    ("LIE", "1992-28741", "Impuestos Especiales (Ley 38/1992)", "B"),
    ("RGAT", "2007-15984", "Reglamento de gestión e inspección (RD 1065/2007)", "R"),
    ("RGR", "2005-14803", "Reglamento General de Recaudación (RD 939/2005)", "R"),
    ("RGRV", "2005-8662", "Reglamento de revisión en vía administrativa (RD 520/2005)", "R"),
    ("RGRST", "2004-18398", "Reglamento del régimen sancionador (RD 2063/2004)", "R"),
    ("RRF", "2012-14696", "Reglamento de facturación (RD 1619/2012)", "R"),
    ("RIRPF", "2007-6820", "Reglamento del IRPF (RD 439/2007)", "R"),
    ("RIS", "2015-7771", "Reglamento del IS (RD 634/2015)", "R"),
    ("RIVA", "1992-28925", "Reglamento del IVA (RD 1624/1992)", "R"),
    ("RIRNR", "2004-14532", "Reglamento del IRNR (RD 1776/2004)", "R"),
    ("RITPAJD", "1995-15071", "Reglamento del ITPAJD (RD 828/1995)", "R"),
    ("RIE", "1995-18266", "Reglamento de los Impuestos Especiales (RD 1165/1995)", "R"),
    ("RLGS", "2006-13371", "Reglamento de Subvenciones (RD 887/2006)", "R"),
    ("TRLRHL", "2004-4214", "Haciendas Locales (RDLeg 2/2004)", "C"),
    ("TRLCI", "2004-4163", "Catastro inmobiliario (RDLeg 1/2004)", "C"),
    ("LOFCA", "1980-21166", "LOFCA (LO 8/1980)", "C"),
    ("Ley22/2009", "2009-20375", "Financiación de las CCAA y cesión de tributos (Ley 22/2009)", "C"),
    ("CEPV", "2002-9969", "Concierto Económico vasco (Ley 12/2002)", "C"),
    ("CEN", "1990-31117", "Convenio Económico navarro (Ley 28/1990)", "C"),
    ("LGP", "2003-21614", "General Presupuestaria (Ley 47/2003)", "D"),
    ("LOEPSF", "2012-5730", "Estabilidad Presupuestaria (LO 2/2012)", "D"),
    ("LGS", "2003-20977", "General de Subvenciones (Ley 38/2003)", "D"),
    ("LPAAPP", "2003-20254", "Patrimonio de las Administraciones Públicas (Ley 33/2003)", "D"),
    ("LFTCu", "1988-8678", "Funcionamiento del Tribunal de Cuentas (Ley 7/1988)", "D"),
    ("LMec", "2002-25039", "Mecenazgo (Ley 49/2002)", "E"),
    ("LRC", "1990-30735", "Cooperativas (Ley 20/1990)", "E"),
    ("SOCIMI", "2009-17000", "SOCIMI (Ley 11/2009)", "E"),
    ("LTPP", "1989-8508", "Tasas y Precios Públicos (Ley 8/1989)", "E"),
    ("LIC", "2024-26694", "Impuesto Complementario y otras medidas (Ley 7/2024)", "E"),
    ("IDSD", "2020-12355", "Servicios Digitales (Ley 4/2020)", "E"),
    ("ITF", "2020-12356", "Transacciones Financieras (Ley 5/2020)", "E"),
    ("L15/2012", "2012-15649", "Sostenibilidad energética (Ley 15/2012)", "E"),
    ("L20/1991", "1991-14463", "REF de Canarias, IGIC (Ley 20/1991)", "E"),
    ("L19/1994", "1994-15794", "REF de Canarias (Ley 19/1994)", "E"),
    ("L8/1991", "1991-7645", "IPSI de Ceuta y Melilla (Ley 8/1991)", "E"),
    ("LOC", "1995-26836", "Represión del Contrabando (LO 12/1995)", "E"),
    ("ITSGF", "2022-22684", "Gravámenes temporales y Grandes Fortunas (Ley 38/2022)", "P"),
    ("IPS", "1996-29117", "Ley 13/1996 (solo el art. 12: Primas de Seguros)", "P"),
    ("LJ", "2011-9280", "Ley del Juego (solo los tributos)", "P"),
    ("IDEC", "2012-15650", "Ley 16/2012 (solo el art. 19: IDEC)", "P"),
    ("L16/2013", "2013-11331", "Ley 16/2013 (solo el art. 5: gases fluorados)", "P"),
    ("L7/2022", "2022-5809", "Ley 7/2022 de residuos (solo los impuestos)", "P"),
]

SUFIJO = r"(?:\s?(?:bis|ter|qu[aá]ter|quinquies|sexies|septies|octies|nonies|decies|undecies|duodecies))?"
RE_ARTICULO = re.compile(r"^#+\s*Art[íi]culo\s+(\d+)(\s*(?:bis|ter|qu[aá]ter|quinquies|sexies|septies|"
                         r"octies|nonies|decies|undecies|duodecies))?")


def clave(numero: str, sufijo: str | None) -> str:
    return (numero + (sufijo or "").replace(" ", "")).replace("quáter", "quater")


def articulos(boe: str) -> list[str]:
    ruta = RAIZ / "fuentes/es" / f"BOE-A-{boe}.md"
    vistos: list[str] = []
    for linea in ruta.read_text(encoding="utf-8").splitlines():
        if m := RE_ARTICULO.match(linea):
            k = clave(m.group(1), m.group(2))
            if k not in vistos:
                vistos.append(k)
    return vistos


def rangos(claves: list[str]) -> str:
    nums = sorted(int(k) for k in claves if k.isdigit())
    otros = [k for k in claves if not k.isdigit()]
    trozos, i = [], 0
    while i < len(nums):
        j = i
        while j + 1 < len(nums) and nums[j + 1] == nums[j] + 1:
            j += 1
        trozos.append(f"{nums[i]}" if i == j else f"{nums[i]}-{nums[j]}")
        i = j + 1
    return ", ".join(trozos + otros)


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--faltan", action="store_true", help="lista los artículos sin citar")
    a = ap.parse_args()
    todo = "\n".join(p.read_text(encoding="utf-8") for p in (RAIZ / "LeyEspanola").rglob("*.lean"))
    print("| Norma | Bloque | Artículos citados | % |")
    print("|---|---|---:|---:|")
    por_bloque: dict[str, list[int]] = {}
    faltan: list[tuple[str, str]] = []
    for sigla, boe, nombre, bloque in NORMAS:
        arts = articulos(boe)
        rx = re.compile(r"\[" + re.escape(sigla) + r" (\d+" + SUFIJO + r")")
        citados = {clave(re.sub(r"\s+", "", m.group(1)), None) for m in rx.finditer(todo)}
        hechos = [k for k in arts if k in citados]
        pct = 100 * len(hechos) / len(arts) if arts else 0
        print(f"| {nombre} | {bloque} | {len(hechos)}/{len(arts)} | {pct:.0f} % |")
        por_bloque.setdefault(bloque, [0, 0])
        por_bloque[bloque][0] += len(hechos)
        por_bloque[bloque][1] += len(arts)
        sin = [k for k in arts if k not in citados]
        if sin:
            faltan.append((sigla, rangos(sin)))
    print()
    print("| Bloque | Artículos citados | % |")
    print("|---|---:|---:|")
    c = t = 0
    for b, nombre in BLOQUES.items():
        if b not in por_bloque:
            continue
        h, n = por_bloque[b]
        print(f"| {nombre} | {h}/{n} | {100 * h / n:.0f} % |")
        if b != "P":
            c, t = c + h, t + n
    print(f"| **Total (sin las normas parciales)** | **{c}/{t}** | **{100 * c / t:.0f} %** |")
    if a.faltan:
        print()
        for sigla, r in faltan:
            print(f"- {sigla}: {r}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
