#!/usr/bin/env python3
"""Herramientas sobre el Markdown de una norma de legalize-es.

  scripts/norma.py articulo 167            texto del artículo 167 de la CE
  scripts/norma.py articulo 'DT4'          disposición transitoria cuarta (DA, DT, DD, DF)
  scripts/norma.py articulo 90 --norma fuentes/es/BOE-A-1982-5196.md   otra norma (aquí, el
                                           Reglamento del Congreso; ver fuentes/FUENTES.md)
  scripts/norma.py apartados               lista de apartados citables ([CE 167.1], ...)
  scripts/norma.py estructura              genera LeyEspanola/CE/Estructura.lean
  scripts/norma.py cobertura [--faltan] [--rango 66-80]   qué apartados están citados en los .lean

La norma por defecto es la Constitución (--norma para otra; --sigla para su sigla en las citas).
"""
from __future__ import annotations

import argparse
import re
import sys
from dataclasses import dataclass, field
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
NORMA_CE = RAIZ / "fuentes/es/BOE-A-1978-31229.md"

ROMANOS = ["I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX", "X"]
ORDINALES = {
    "primera": 1, "segunda": 2, "tercera": 3, "cuarta": 4, "quinta": 5,
    "sexta": 6, "séptima": 7, "octava": 8, "novena": 9,
}
CAPITULOS = {
    "PRIMERO": 1, "SEGUNDO": 2, "TERCERO": 3, "CUARTO": 4, "QUINTO": 5,
}
TIPOS_DISP = {"adicional": "DA", "transitoria": "DT", "derogatoria": "DD", "final": "DF"}

UNIDADES = {"uno": 1, "un": 1, "dos": 2, "tres": 3, "cuatro": 4, "cinco": 5, "seis": 6, "siete": 7,
            "ocho": 8, "nueve": 9, "diez": 10, "once": 11, "doce": 12, "trece": 13, "catorce": 14,
            "quince": 15, "dieciséis": 16, "diecisiete": 17, "dieciocho": 18, "diecinueve": 19,
            "veinte": 20, "veintiuno": 21, "veintidós": 22, "veintitrés": 23, "veinticuatro": 24,
            "veinticinco": 25, "veintiséis": 26, "veintisiete": 27, "veintiocho": 28,
            "veintinueve": 29, "treinta": 30, "cuarenta": 40, "cincuenta": 50, "sesenta": 60,
            "setenta": 70, "ochenta": 80, "noventa": 90, "cien": 100, "ciento": 100,
            "primero": 1, "segundo": 2, "tercero": 3, "cuarto": 4, "quinto": 5, "sexto": 6,
            "séptimo": 7, "octavo": 8, "noveno": 9, "décimo": 10}


def numero_de(texto: str) -> str:
    """«cuarenta y uno» → "41"; «90.» → "90"; «5 bis» → "5bis". Si no se entiende, el texto."""
    t = texto.strip().rstrip(".").lower()
    if re.fullmatch(r"\d+(\s*(bis|ter|quater))?", t):
        return re.sub(r"\s+", "", t)
    total = 0
    for palabra in t.replace(" y ", " ").split():
        if palabra not in UNIDADES:
            return t
        total += UNIDADES[palabra]
    return str(total) if total else t


def romano_a_int(r: str) -> int | None:
    vals = {"I": 1, "V": 5, "X": 10, "L": 50, "C": 100}
    if not r or any(c not in vals for c in r):
        return None
    n = 0
    for a, b in zip(r, r[1:] + " "):
        v = vals[a]
        n += -v if b in vals and vals[b] > v else v
    return n


@dataclass
class Precepto:
    clave: str                 # "167", "DT4", "DD"
    titulo: str | None         # "preliminar", "I".."X" o None (disposiciones)
    capitulo: int | None
    seccion: int | None
    lineas: list[str] = field(default_factory=list)

    @property
    def texto(self) -> str:
        return "\n".join(self.lineas).strip()

    def apartados(self) -> list[str]:
        nums = [m.group(1) for l in self.lineas if (m := re.match(r"^(\d+)\\\.", l))]
        return [f"{self.clave}.{n}" for n in nums] if nums else [self.clave]


def leer(ruta: Path) -> list[Precepto]:
    preceptos: list[Precepto] = []
    titulo = capitulo = seccion = None
    actual: Precepto | None = None
    for linea in ruta.read_text(encoding="utf-8").splitlines():
        if m := re.match(r"^## T[ÍI]TULO (PRELIMINAR|[IVX]+(?: BIS)?)", linea):
            titulo = "preliminar" if m.group(1) == "PRELIMINAR" else m.group(1)
            capitulo = seccion = None
            actual = None
            continue
        if m := re.match(r"^### CAP[ÍI]TULO (\w+)", linea):
            capitulo = CAPITULOS.get(m.group(1)) or romano_a_int(m.group(1))
            seccion, actual = None, None
            continue
        if m := re.match(r"^#### Sección (\d+)", linea):
            seccion, actual = int(m.group(1)), None
            continue
        if m := re.match(r"^###### Artículo (.+)$", linea):
            actual = Precepto(numero_de(m.group(1)), titulo, capitulo, seccion)
            preceptos.append(actual)
            continue
        if m := re.match(r"^###### Disposici[óo]n (adicional|transitoria|derogatoria|final)\s*(\w*)", linea, re.I):
            tipo = TIPOS_DISP[m.group(1).lower()]
            ordinal = ORDINALES.get(m.group(2).rstrip("."), "") if m.group(2) else ""
            actual = Precepto(f"{tipo}{ordinal}", None, None, None)
            preceptos.append(actual)
            continue
        if linea.startswith("#"):
            actual = None
            continue
        if actual is not None:
            actual.lineas.append(linea)
    return preceptos


def lean_estructura(preceptos: list[Precepto]) -> str:
    def titulo_lean(t: str) -> str:
        return ".preliminar" if t == "preliminar" else "." + t.lower()

    def opt(x: int | None) -> str:
        return "none" if x is None else f"some {x}"

    casos = []
    for p in preceptos:
        if not p.clave.isdigit():
            continue
        casos.append(
            f"  | {p.clave} => some ⟨{titulo_lean(p.titulo)}, {opt(p.capitulo)}, {opt(p.seccion)}⟩"
        )
    apartados = []
    for p in preceptos:
        if p.clave.isdigit():
            n = len(p.apartados()) if p.apartados()[0] != p.clave else 0
            apartados.append(f"  | {p.clave} => {n}")
    return f'''/-
  GENERADO por `scripts/norma.py estructura` a partir de `fuentes/es/BOE-A-1978-31229.md`.
  No editar a mano: regenerar.
-/

/-!
# Estructura de la Constitución

Dónde está cada artículo (título, capítulo, sección) y cuántos apartados numerados tiene.
Sirve para las normas que remiten a partes enteras de la Constitución (arts. 53, 55, 81, 86,
168...) sin tener que importar los módulos de esos títulos.
-/

namespace LeyEspanola.CE

/-- Títulos de la Constitución. -/
inductive Titulo where
  | preliminar | i | ii | iii | iv | v | vi | vii | viii | ix | x
  deriving Repr, DecidableEq, Inhabited

/-- Lugar de un artículo en la Constitución. `capitulo` y `seccion` son `none` si el artículo
no está dentro de ninguno (p. ej. el art. 10 o el art. 14). -/
structure Ubicacion where
  titulo : Titulo
  capitulo : Option Nat
  seccion : Option Nat
  deriving Repr, DecidableEq

/-- Número de artículo de la Constitución (1 a 169). -/
abbrev Articulo := Nat

/-- Un precepto citable: artículo y, si lo tiene, apartado numerado. -/
structure Precepto where
  articulo : Articulo
  apartado : Option Nat := none
  deriving Repr, DecidableEq

/-- Ubicación de cada artículo; `none` si el número no es un artículo de la Constitución. -/
def ubicacion : Articulo → Option Ubicacion
{chr(10).join(casos)}
  | _ => none

/-- Número de apartados numerados del artículo (0 si es un párrafo único). -/
def numApartados : Articulo → Nat
{chr(10).join(apartados)}
  | _ => 0

/-- ¿Está el artículo en el título `t`? -/
def Articulo.enTitulo (a : Articulo) (t : Titulo) : Bool :=
  match ubicacion a with
  | some u => u.titulo == t
  | none => false

/-- ¿Está el artículo en el capítulo `c` del título `t`? -/
def Articulo.enCapitulo (a : Articulo) (t : Titulo) (c : Nat) : Bool :=
  match ubicacion a with
  | some u => u.titulo == t && u.capitulo == some c
  | none => false

/-- ¿Está el artículo en la sección `s` del capítulo `c` del título `t`? -/
def Articulo.enSeccion (a : Articulo) (t : Titulo) (c s : Nat) : Bool :=
  match ubicacion a with
  | some u => u.titulo == t && u.capitulo == some c && u.seccion == some s
  | none => false

end LeyEspanola.CE
'''


CITA = re.compile(r"\[CE (\d+|D[ATDF]\d*)(?:\.(\d+))?[^\]]*\]")


def en_rango(clave: str, rango: str | None) -> bool:
    if not rango:
        return True
    for parte in rango.split(","):
        if "-" in parte and clave.isdigit():
            a, b = parte.split("-")
            if int(a) <= int(clave) <= int(b):
                return True
        elif parte == "D" and not clave.isdigit():
            return True
        elif parte == clave:
            return True
    return False


def cobertura(preceptos: list[Precepto], faltan: bool, rango: str | None) -> int:
    citados: dict[str, list[str]] = {}
    no_formalizados: set[str] = set()
    for f in sorted((RAIZ / "LeyEspanola").rglob("*.lean")):
        for i, linea in enumerate(f.read_text(encoding="utf-8").splitlines(), 1):
            for m in CITA.finditer(linea):
                clave = m.group(1) + (f".{m.group(2)}" if m.group(2) else "")
                citados.setdefault(clave, []).append(f"{f.relative_to(RAIZ)}:{i}")
                if "no formalizado" in linea.lower():
                    no_formalizados.add(clave)
    validas = {p.clave for p in preceptos} | {a for p in preceptos for a in p.apartados()}
    inexistentes = sorted(set(citados) - validas)
    total = cubiertos = nf = 0
    pendientes = []
    for p in preceptos:
        if not en_rango(p.clave, rango):
            continue
        for a in p.apartados():
            total += 1
            # citar el artículo entero cubre todos sus apartados
            if a in citados or p.clave in citados:
                cubiertos += 1
                nf += a in no_formalizados or p.clave in no_formalizados
            else:
                pendientes.append(a)
    print(f"Apartados citados: {cubiertos}/{total} ({100 * cubiertos / max(total, 1):.0f} %), "
          f"de ellos marcados «no formalizado»: {nf}")
    if faltan and pendientes:
        print("Sin citar:", " ".join(pendientes))
    if inexistentes:
        print("ERROR: citas a preceptos que no existen:")
        for c in inexistentes:
            print(f"  [CE {c}] en {', '.join(citados[c])}")
        return 1
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("orden", choices=["articulo", "apartados", "estructura", "cobertura"])
    ap.add_argument("args", nargs="*")
    ap.add_argument("--norma", type=Path, default=NORMA_CE)
    ap.add_argument("--faltan", action="store_true")
    ap.add_argument("--rango", help="p. ej. 66-80 o 137-158,D (D = disposiciones)")
    a = ap.parse_args()
    preceptos = leer(a.norma)
    if a.orden == "articulo":
        claves = {p.clave: p for p in preceptos}
        for c in a.args:
            p = claves.get(c)
            if p is None:
                print(f"No existe el precepto {c}", file=sys.stderr)
                return 1
            ubic = f"Título {p.titulo}" if p.titulo else "Disposiciones"
            if p.capitulo:
                ubic += f", Capítulo {p.capitulo}"
            if p.seccion:
                ubic += f", Sección {p.seccion}"
            print(f"## {c} ({ubic}) — citas: {' '.join('[CE ' + x + ']' for x in p.apartados())}\n")
            print(p.texto + "\n")
    elif a.orden == "apartados":
        for p in preceptos:
            print(" ".join(p.apartados()))
    elif a.orden == "estructura":
        destino = RAIZ / "LeyEspanola/CE/Estructura.lean"
        destino.write_text(lean_estructura(preceptos), encoding="utf-8")
        print(f"Escrito {destino.relative_to(RAIZ)}")
    else:
        return cobertura(preceptos, a.faltan, a.rango)
    return 0


if __name__ == "__main__":
    sys.exit(main())
