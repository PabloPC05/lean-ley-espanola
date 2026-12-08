#!/usr/bin/env python3
"""Registro de remisiones de la Constitución a normas externas (ley orgánica, ley, Reglamentos de
las Cámaras, tratados, Estatutos de Autonomía...).

  scripts/remisiones.py candidatos     extrae del texto las menciones candidatas y las escribe en
                                       fuentes/remisiones/candidatos.tsv (mecánico, con ruido)
  scripts/remisiones.py lean           genera LeyEspanola/CE/Remisiones.lean desde el registro
                                       revisado fuentes/remisiones/CE.tsv
  scripts/remisiones.py lean --check   comprueba sin escribir que está regenerado (no toca el árbol)

El registro revisado (`CE.tsv`) tiene una fila por remisión real, con estas columnas separadas
por tabuladores:

  apartado   tipo   fragmento   norma_vigente   nota

- apartado: clave citable («81.1», «166», «DT4.1»).
- tipo: leyOrganica | ley | leyDeBases | leyMarco | leyArmonizacion | leyPresupuestos |
        reglamentoCamaras | estatutoAutonomia | tratado | reglamentoEjecutivo | normaConcreta
- fragmento: las palabras del texto que contienen la remisión.
- norma_vigente: identificador BOE de la norma que hoy la desarrolla si está en fuentes/es/
  (p. ej. BOE-A-1979-23709), o vacío.
- nota: aclaración breve, o vacío.
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(RAIZ / "scripts"))
import norma  # noqa: E402

TIPOS = ["leyOrganica", "ley", "leyDeBases", "leyMarco", "leyArmonizacion", "leyPresupuestos",
         "reglamentoCamaras", "estatutoAutonomia", "tratado", "reglamentoEjecutivo", "normaConcreta"]

PATRONES = [
    ("leyOrganica", r"\bley(?:es)? org[áa]nicas?\b"),
    ("leyDeBases", r"\bley(?:es)? de bases\b"),
    ("leyMarco", r"\bley(?:es)? marco\b"),
    ("leyArmonizacion", r"\bley(?:es)? que establezcan los principios necesarios para armonizar\b"),
    ("leyPresupuestos", r"\b(?:Ley de )?Presupuestos(?: Generales del Estado)?\b"),
    ("reglamentoCamaras", r"\bReglamentos?\b"),
    ("estatutoAutonomia", r"\bEstatutos?\b"),
    ("tratado", r"\b(?:tratados?|convenios?|acuerdos?) internacionales?\b|\btratados?\b"),
    ("normaConcreta", r"\bLey \d+/\d{4}\b|\bLey (?:de|Org[áa]nica del) [A-Z]"),
    ("ley", r"\bley(?:es)?\b"),
]


def candidatos() -> int:
    preceptos = norma.leer(norma.NORMA_CE)
    textos = norma.textos_por_apartado(preceptos)
    filas = []
    for clave, texto in textos.items():
        plano = re.sub(r"\s+", " ", texto)
        ocupado: list[tuple[int, int]] = []
        for tipo, patron in PATRONES:
            for m in re.finditer(patron, plano, flags=0 if tipo in ("reglamentoCamaras", "estatutoAutonomia", "normaConcreta", "leyPresupuestos") else re.I):
                if any(a <= m.start() < b for a, b in ocupado):
                    continue
                ocupado.append((m.start(), m.end()))
                ini = max(0, m.start() - 60)
                fin = min(len(plano), m.end() + 60)
                frag = plano[ini:fin].replace("\t", " ")
                filas.append((clave, tipo, frag))
    destino = RAIZ / "fuentes/remisiones/candidatos.tsv"
    destino.parent.mkdir(parents=True, exist_ok=True)
    destino.write_text("apartado\ttipo\tcontexto\n" + "".join(f"{a}\t{t}\t…{f}…\n" for a, t, f in filas),
                       encoding="utf-8")
    print(f"Escrito {destino.relative_to(RAIZ)}: {len(filas)} candidatos")
    return 0


def lean_str(s: str) -> str:
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def precepto_lean(clave: str) -> str:
    """«81.1» → ⟨.articulo 81, some 1⟩; «DT4.1» → ⟨.disposicion "DT4", some 1⟩."""
    base, _, ap = clave.partition(".")
    apartado = f"some {ap}" if ap else "none"
    if base.isdigit():
        return f"⟨.articulo {base}, {apartado}⟩"
    return f"⟨.disposicion {lean_str(base)}, {apartado}⟩"


def generar_lean() -> tuple[str, int, int] | None:
    """Contenido de `LeyEspanola/CE/Remisiones.lean`, remisiones y normas vigentes del registro;
    `None` si falta el registro o no casa con el texto (los motivos, por stderr)."""
    origen = RAIZ / "fuentes/remisiones/CE.tsv"
    if not origen.exists():
        print(f"Falta {origen.relative_to(RAIZ)}: es el registro revisado de remisiones con una "
              "fila por remisión (ver la cabecera de scripts/remisiones.py)", file=sys.stderr)
        return None
    filas = []
    preceptos = norma.leer(norma.NORMA_CE)
    validas = {a for p in preceptos for a in p.apartados()}
    textos = norma.textos_por_apartado(preceptos)
    errores = 0
    for n, linea in enumerate(origen.read_text(encoding="utf-8").splitlines(), 1):
        if not linea.strip() or linea.startswith("#") or linea.startswith("apartado\t"):
            continue
        cols = (linea.split("\t") + ["", "", "", "", ""])[:5]
        apartado, tipo, frag, vigente, nota = (c.strip() for c in cols)
        if apartado not in validas:
            print(f"{origen.name}:{n}: apartado inexistente {apartado}", file=sys.stderr); errores += 1
        if tipo not in TIPOS:
            print(f"{origen.name}:{n}: tipo desconocido {tipo}", file=sys.stderr); errores += 1
        texto = re.sub(r"\s+", " ", textos.get(apartado, ""))
        if frag and re.sub(r"\s+", " ", frag) not in texto:
            print(f"{origen.name}:{n}: el fragmento no está en el texto de {apartado}: {frag!r}", file=sys.stderr); errores += 1
        if vigente and not (RAIZ / "fuentes/es" / f"{vigente}.md").exists():
            print(f"{origen.name}:{n}: {vigente} no está en fuentes/es/", file=sys.stderr); errores += 1
        filas.append((apartado, tipo, frag, vigente, nota))
    if errores:
        return None
    normas = sorted({v for *_, v, _ in filas if v})
    titulos = {}
    for v in normas:
        t = re.search(r'^title: "(.*)"', (RAIZ / "fuentes/es" / f"{v}.md").read_text(encoding="utf-8"), re.M)
        titulos[v] = t.group(1) if t else v
    entradas = []
    for apartado, tipo, frag, vigente, nota in filas:
        cita = f"[CE {apartado}]"
        doc = f"  /- {cita}{' ' + nota if nota else ''} -/\n" if nota else ""
        entradas.append(
            f"  -- {cita}\n"
            f"  {{ precepto := {precepto_lean(apartado)}, tipo := .{tipo},\n"
            f"    fragmento := {lean_str(frag)},\n"
            f"    vigente := {('some ' + lean_str(vigente)) if vigente else 'none'} }}")
    tipos_lean = "\n".join(f"  | {t}" for t in TIPOS)
    normas_lean = "\n".join(f"  | {lean_str(v)} => some {lean_str(titulos[v])}" for v in normas)
    def arts_de(t):
        vistos = []
        for apartado, tipo, *_ in filas:
            base = apartado.split(".")[0]
            if tipo == t and base.isdigit() and int(base) not in vistos:
                vistos.append(int(base))
        return vistos
    bloques = [f"""/-- El registro tiene {len(filas)} remisiones. Si cambia, el TSV se ha tocado: revisa este mapa. -/
theorem total_remisiones : todas.length = {len(filas)} := by decide"""]
    for t, nombre in (("leyOrganica", "ley orgánica"), ("reglamentoCamaras", "los Reglamentos de las Cámaras"),
                      ("estatutoAutonomia", "los Estatutos de Autonomía"), ("tratado", "tratados")):
        lista = arts_de(t)
        bloques.append(f"""/-- Artículos que remiten a {nombre}, en el orden del texto. -/
theorem articulos_{t} : articulosQueRemitenA .{t} = {lista} := by decide""")
    mapas = "\n\n".join(bloques)
    contenido = f'''/-
  GENERADO por `scripts/remisiones.py lean` a partir de `fuentes/remisiones/CE.tsv` (registro
  revisado). No editar a mano: se corrige el TSV y se regenera.
-/
import LeyEspanola.CE.Estructura

/-!
# Remisiones de la Constitución a normas externas

Mapa tipado de las normas de desarrollo que cuelgan de cada apartado: ley orgánica, ley,
Reglamentos de las Cámaras, Estatutos de Autonomía, tratados... Cada entrada lleva el apartado
citado, el tipo de norma, el fragmento del texto que remite y, si está en `fuentes/es/`, la
norma que hoy la desarrolla (identificador BOE).

Las listas son datos comprobables con `decide`: qué apartados remiten a ley orgánica, qué normas
vigentes desarrollan cada artículo, etc.
-/

namespace LeyEspanola.CE.Remisiones

open LeyEspanola.CE

-- La lista del registro es larga: el `decide` de los teoremas del mapa necesita más recursión.
set_option maxRecDepth 100000

/-- Tipo de norma a la que remite un precepto. -/
inductive Tipo where
{tipos_lean}
  deriving Repr, DecidableEq

/-- Lugar citable: un artículo o una disposición (DA1, DT4, DD, DF). -/
inductive Lugar where
  | articulo (n : Articulo)
  | disposicion (clave : String)
  deriving Repr, DecidableEq

/-- Apartado citable. -/
structure Cita where
  lugar : Lugar
  apartado : Option Nat
  deriving Repr, DecidableEq

/-- Una remisión del texto constitucional a una norma externa. -/
structure Remision where
  precepto : Cita
  tipo : Tipo
  /-- Palabras del texto que contienen la remisión. -/
  fragmento : String
  /-- Identificador BOE de la norma que hoy la desarrolla, si está en `fuentes/es/`. -/
  vigente : Option String
  deriving Repr

/-- Todas las remisiones del registro revisado, en el orden del texto. -/
def todas : List Remision := [
{(",\n").join(entradas)}
]

/-- Remisiones de un artículo. -/
def deArticulo (a : Articulo) : List Remision :=
  todas.filter (fun r => r.precepto.lugar == .articulo a)

/-- Artículos que remiten a un tipo de norma (sin repetir). -/
def articulosQueRemitenA (t : Tipo) : List Articulo :=
  (todas.filterMap (fun r => match r.precepto.lugar with
    | .articulo a => if r.tipo == t then some a else none
    | _ => none)).eraseDups

/-- ¿Remite el artículo `a` a una norma del tipo `t`? -/
def Remite (a : Articulo) (t : Tipo) : Prop := (deArticulo a).any (·.tipo == t) = true

instance (a : Articulo) (t : Tipo) : Decidable (Remite a t) :=
  inferInstanceAs (Decidable (_ = true))

/-- Normas vigentes (identificador BOE) que desarrollan el artículo `a`. -/
def vigentesDe (a : Articulo) : List String :=
  ((deArticulo a).filterMap (·.vigente)).eraseDups

/-- Título de cada norma vigente del registro. -/
def tituloDeNorma : String → Option String
{normas_lean}
  | _ => none

{mapas}

/-- Toda norma vigente citada en el registro tiene título conocido (está en `fuentes/es/`). -/
theorem vigentes_conocidas : todas.all (fun r => match r.vigente with
    | some v => (tituloDeNorma v).isSome
    | none => true) = true := by decide

end LeyEspanola.CE.Remisiones
'''
    return contenido, len(filas), len(normas)


def lean(comprobar: bool = False) -> int:
    generado = generar_lean()
    if generado is None:
        return 1
    contenido, n_filas, n_normas = generado
    destino = RAIZ / "LeyEspanola/CE/Remisiones.lean"
    rel = destino.relative_to(RAIZ)
    if comprobar:
        actual = destino.read_text(encoding="utf-8") if destino.exists() else ""
        if actual != contenido:
            print(f"{rel} no está regenerado: scripts/remisiones.py lean", file=sys.stderr)
            return 1
        print(f"{rel} está al día: {n_filas} remisiones, {n_normas} normas vigentes")
        return 0
    destino.write_text(contenido, encoding="utf-8")
    print(f"Escrito {rel}: {n_filas} remisiones, {n_normas} normas vigentes")
    return 0


if __name__ == "__main__":
    orden = sys.argv[1] if len(sys.argv) > 1 else ""
    if orden == "candidatos":
        sys.exit(candidatos())
    if orden == "lean":
        sys.exit(lean(comprobar="--check" in sys.argv[2:]))
    print(__doc__)
    sys.exit(2)
