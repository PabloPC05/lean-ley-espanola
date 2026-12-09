#!/usr/bin/env python3
"""Registro de remisiones de la Constitución a normas externas (ley orgánica, ley, Reglamentos de
las Cámaras, tratados, Estatutos de Autonomía...).

  scripts/remisiones.py candidatos     extrae del texto las menciones candidatas y las escribe en
                                       fuentes/remisiones/candidatos.tsv (mecánico, con ruido)
  scripts/remisiones.py lean           genera LeyEspanola/CE/Remisiones.lean desde el registro
                                       revisado fuentes/remisiones/CE.tsv
  scripts/remisiones.py lean --check   comprueba sin escribir que está regenerado (no toca el árbol)
  scripts/remisiones.py validar --ley IRPF  valida fuentes/remisiones/IRPF.tsv contra el texto de la
                                       Ley 35/2006 sin generar registro en Lean (no lo tiene)

Con `--ley IRPF` los candidatos salen del texto de la Ley 35/2006 y se escriben en
`fuentes/remisiones/candidatos-IRPF.tsv`; ahí los candidatos son remisiones a normas distintas de la
propia ley (el reglamento, la Ley General Tributaria, la Ley de Presupuestos, los convenios de doble
imposición, los textos refundidos y el Derecho de la Unión), y solo se dan por candidatos los de
estas últimas clases si el contexto remite de verdad («de conformidad con», «en los términos
previstos en»…), para no llenar el registro de menciones de paso.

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


# La Ley del IRPF no manda a los Reglamentos de las Cámaras ni a los Estatutos, pero sí al reglamento
# del impuesto, a la Ley General Tributaria, a los textos refundidos, a las leyes autonómicas y al
# Derecho de la Unión.
TIPOS_IRPF = ["ley", "leyOrganica", "leyTributaria", "textoRefundido", "leyPresupuestos",
              "leyAutonomica", "reglamentoEjecutivo", "tratado", "normaComunitaria", "normaConcreta",
              "constitucion"]

PATRONES_IRPF = [
    ("leyTributaria", r"\bLey General Tributaria\b|\bLey 58/2003\b"),
    ("leyPresupuestos", r"\bLey de Presupuestos Generales del Estado\b"),
    ("tratado", r"\bconvenios? (?:para evitar la doble imposición|de doble imposición)\b"
                r"|\btratados? internacionales?\b"),
    ("constitucion", r"\bConstitución Española\b"),
    ("leyAutonomica", r"\b(?:normativa|legislación) autonómica\b"),
    ("textoRefundido", r"\btexto refundido de la (?:Ley|ley)\b"),
    ("normaComunitaria", r"\bDirectiva\b|\bReglamento \(UE\)\b|\bDerecho de la Unión\b"),
    ("normaConcreta", r"\bLey \d+/\d{4}\b|\bReal Decreto Legislativo \d+/\d{4}\b"
                      r"|\bReal Decreto-ley \d+/\d{4}\b"),
    ("leyOrganica", r"\bley(?:es)? org[áa]nicas?\b"),
    ("reglamentoEjecutivo", r"\breglamentariamente\b|\bReglamento del Impuesto\b"
                            r"|\bel reglamento\b|\bpor real decreto\b"),
]

# Clases que solo son remisión si el contexto la enuncia (si no, son menciones de paso).
CON_REMISION = {"textoRefundido", "normaConcreta", "normaComunitaria", "leyOrganica"}
REMISION = re.compile(r"de conformidad con|de acuerdo con|conforme a|en los términos|se regir|se aplicar"
                      r"|lo dispuesto en|previst[oa]s? en|reglamentariamente|el reglamento"
                      r"|Reglamento del Impuesto|se determin|se establez|se desarroll|según lo|tal como")

PATRONES_DE = {"CE": PATRONES, "IRPF": PATRONES_IRPF}
TIPOS_DE = {"CE": TIPOS, "IRPF": TIPOS_IRPF}
# La norma de `fuentes/es/` que hoy desarrolla lo que el fragmento remite, si está.
VIGENTE_DE = {"reglamentoEjecutivo": "BOE-A-2007-6820"}


def candidatos(ley: norma.Ley | None = None) -> int:
    """Menciones candidatas del texto de `ley`, a `fuentes/remisiones/candidatos[-LEY].tsv`."""
    ley = ley or norma.LEYES["CE"]
    textos = norma.textos_por_apartado(norma.leer(ley.norma))
    filas = []
    for clave, texto in textos.items():
        plano = re.sub(r"\s+", " ", texto)
        ocupado: list[tuple[int, int]] = []
        for tipo, patron in PATRONES_DE[ley.clave]:
            for m in re.finditer(patron, plano,
                                 flags=0 if tipo in ("reglamentoCamaras", "estatutoAutonomia",
                                                     "normaConcreta", "leyPresupuestos") else re.I):
                if any(a <= m.start() < b for a, b in ocupado):
                    continue
                if tipo in CON_REMISION and not REMISION.search(plano[max(0, m.start() - 90):m.start()]):
                    continue
                ocupado.append((m.start(), m.end()))
                ini = max(0, m.start() - 60)
                fin = min(len(plano), m.end() + 60)
                frag = plano[ini:fin].replace("\t", " ")
                filas.append((clave, tipo, frag))
    nombre = "candidatos.tsv" if ley.clave == "CE" else f"candidatos-{ley.clave}.tsv"
    destino = RAIZ / "fuentes/remisiones" / nombre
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


def leer_registro(ley: norma.Ley | None = None) -> list[tuple[str, str, str, str, str]] | None:
    """Filas del registro revisado de `ley`, comprobadas contra el texto de la norma.

    Cada fila se valida igual para todas las leyes: el apartado ha de existir, el tipo ha de ser de
    los suyos, el fragmento ha de estar literalmente en el texto de ese apartado y la norma vigente,
    si la hay, ha de estar en `fuentes/es/`. `None` si algo no casa (los motivos, por stderr).
    """
    ley = ley or norma.LEYES["CE"]
    origen = RAIZ / "fuentes/remisiones" / f"{ley.clave}.tsv"
    if not origen.exists():
        print(f"Falta {origen.relative_to(RAIZ)}: es el registro revisado de remisiones con una "
              "fila por remisión (ver la cabecera de scripts/remisiones.py)", file=sys.stderr)
        return None
    filas = []
    validas = {a for p in norma.leer(ley.norma) for a in p.apartados()}
    textos = norma.textos_por_apartado(norma.leer(ley.norma))
    errores = 0
    for n, linea in enumerate(origen.read_text(encoding="utf-8").splitlines(), 1):
        if not linea.strip() or linea.startswith("#") or linea.startswith("apartado\t"):
            continue
        cols = (linea.split("\t") + ["", "", "", "", ""])[:5]
        apartado, tipo, frag, vigente, nota = (c.strip() for c in cols)
        if apartado not in validas:
            print(f"{origen.name}:{n}: apartado inexistente {apartado}", file=sys.stderr); errores += 1
        if tipo not in TIPOS_DE[ley.clave]:
            print(f"{origen.name}:{n}: tipo desconocido {tipo}", file=sys.stderr); errores += 1
        texto = re.sub(r"\s+", " ", textos.get(apartado, ""))
        if frag and re.sub(r"\s+", " ", frag) not in texto:
            print(f"{origen.name}:{n}: el fragmento no está en el texto de {apartado}: {frag!r}", file=sys.stderr); errores += 1
        if vigente and not (RAIZ / "fuentes/es" / f"{vigente}.md").exists():
            print(f"{origen.name}:{n}: {vigente} no está en fuentes/es/", file=sys.stderr); errores += 1
        filas.append((apartado, tipo, frag, vigente, nota))
    if errores:
        return None
    return filas


def validar(ley: norma.Ley | None = None) -> int:
    """Comprueba el registro de `ley` contra el texto, sin generar nada. Es lo que se hace con la
    Ley del IRPF, que no tiene registro tipado en Lean: sirve que el TSV siga casando con el texto."""
    ley = ley or norma.LEYES["CE"]
    filas = leer_registro(ley)
    if filas is None:
        return 1
    tipos: dict[str, int] = {}
    for _, tipo, *_ in filas:
        tipos[tipo] = tipos.get(tipo, 0) + 1
    vigentes = sorted({f[3] for f in filas if f[3]})
    print(f"fuentes/remisiones/{ley.clave}.tsv: {len(filas)} remisiones de {ley.nombre} que casan "
          f"con el texto (" + ", ".join(f"{k} {v}" for k, v in sorted(tipos.items(), key=lambda x: -x[1]))
          + f"); normas vigentes citadas: {len(vigentes)}")
    return 0


def generar_lean(ley: norma.Ley | None = None) -> tuple[str, int, int] | None:
    """Contenido de `LeyEspanola/CE/Remisiones.lean`, remisiones y normas vigentes del registro;
    `None` si falta el registro o no casa con el texto (los motivos, por stderr)."""
    ley = ley or norma.LEYES["CE"]
    filas = leer_registro(ley)
    if filas is None:
        return None
    origen = RAIZ / "fuentes/remisiones" / f"{ley.clave}.tsv"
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


def ley_de_argumentos(args: list[str]) -> norma.Ley:
    """La ley que pide `--ley`, con la Constitución por defecto."""
    for i, a in enumerate(args):
        if a == "--ley" and i + 1 < len(args):
            return norma.ley_de(args[i + 1])
        if a.startswith("--ley="):
            return norma.ley_de(a.split("=", 1)[1])
    return norma.LEYES["CE"]


if __name__ == "__main__":
    orden = sys.argv[1] if len(sys.argv) > 1 else ""
    resto = sys.argv[2:]
    if orden == "candidatos":
        sys.exit(candidatos(ley_de_argumentos(resto)))
    if orden == "lean":
        sys.exit(lean(comprobar="--check" in resto))
    if orden == "validar":
        sys.exit(validar(ley_de_argumentos(resto)))
    print(__doc__)
    sys.exit(2)
