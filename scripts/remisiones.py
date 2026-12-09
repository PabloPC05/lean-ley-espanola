#!/usr/bin/env python3
"""Registro de remisiones de la Constitución a normas externas (ley orgánica, ley, Reglamentos de
las Cámaras, tratados, Estatutos de Autonomía...).

  scripts/remisiones.py candidatos     extrae del texto las menciones candidatas y las escribe en
                                       fuentes/remisiones/candidatos.tsv (mecánico, con ruido)
  scripts/remisiones.py lean           genera LeyEspanola/CE/Remisiones.lean desde el registro
                                       revisado fuentes/remisiones/CE.tsv
  scripts/remisiones.py lean --ley IRPF     genera LeyEspanola/IRPF/Remisiones.lean desde
                                       fuentes/remisiones/IRPF.tsv
  scripts/remisiones.py lean --check   comprueba sin escribir que está regenerado (no toca el árbol)
  scripts/remisiones.py validar --ley IRPF  valida el registro contra el texto sin generar nada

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

El registro del IRPF (`IRPF.tsv`) añade la columna `clase`, porque sus 340 filas mezclan dos cosas
distintas: la remisión a la norma que regula o desarrolla lo que el precepto aplica y la simple
mención de otra norma.

  apartado   tipo   clase   fragmento   norma_vigente   nota

- clase: `remision` si la norma citada aporta la regla que el precepto aplica (el desarrollo
  reglamentario, el régimen, el límite, el procedimiento, la definición legal de la que el
  precepto parte para calcular), y `mencion` si la cita solo nombra o identifica algo —una ayuda,
  una entidad, un instrumento, una condición de hecho— o la norma resulta modificada, derogada o
  excluida sin que el precepto le encomiende regla alguna. Toda mención lleva en la nota el
  motivo, que empieza por «Mención:»; sin él la fila no se acepta.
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


# Motivo de cada mención: el registro lo escribe tras «Mención:» en la nota, con una de estas
# fórmulas, y de ahí sale el constructor `Motivo` del registro en Lean.
MOTIVOS = {
    "identifica la ayuda, la exención o el beneficio": "ayuda",
    "identifica el sujeto o la entidad": "sujeto",
    "identifica el instrumento o el producto": "instrumento",
    "condición de hecho": "condicionDeHecho",
    "modifica o deroga otra ley": "modificaOtraLey",
    "fija un plazo o una fecha por referencia a otra ley": "plazoDeOtraLey",
    "excluye la aplicación de otra norma": "excluyeOtraNorma",
    "identifica la habilitación o el reparto competencial": "habilitacion",
    "nombra otra ley de pasada": "mencionDePaso",
}


def motivo_de(nota: str) -> str | None:
    """Constructor de `Motivo` que corresponde a la nota de una mención, o `None` si no lo dice.

    La nota empieza por «Mención: » y sigue una de las fórmulas de `MOTIVOS`; lo que venga detrás
    (una aclaración tras «:» o el final de la frase) es libre. Se toma la fórmula más larga que
    encaje para que «identifica la ayuda...» no se confunda con otra que empiece igual.
    """
    if not nota.startswith("Mención: "):
        return None
    resto = nota[len("Mención: "):]
    for texto in sorted(MOTIVOS, key=len, reverse=True):
        if resto.startswith(texto):
            return MOTIVOS[texto]
    return None


def lista_lean(claves: list[str]) -> str:
    """Una lista de claves como lista de cadenas de Lean, entre corchetes."""
    return "[" + ", ".join(lean_str(c) for c in claves) + "]"


def lean_str(s: str) -> str:
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def precepto_lean(clave: str, clavesEnTexto: bool = False) -> str:
    """«81.1» → ⟨.articulo 81, some 1⟩; «DT4.1» → ⟨.disposicion "DT4", some 1⟩.

    La Constitución numera sus artículos con un tipo (`Articulo`), así que la clave de un artículo
    va sin comillas; la Ley del IRPF los cita con su clave del texto («81bis», «95 ter»), porque
    los hay con sufijo, y entonces va entrecomillada (`clavesEnTexto`).
    """
    base, _, ap = clave.partition(".")
    apartado = f"some {ap}" if ap else "none"
    if base.isdigit():
        return f"⟨.articulo {lean_str(base) if clavesEnTexto else base}, {apartado}⟩"
    if base[0].isdigit():
        return f"⟨.articulo {lean_str(base)}, {apartado}⟩"
    return f"⟨.disposicion {lean_str(base)}, {apartado}⟩"


# Las leyes cuyo registro distingue la remisión de la simple mención (columna `clase`).
CON_CLASE = {"IRPF"}
CLASES = ["remision", "mencion"]


TIPOS_DISPOSICION = {"DA": "adicional", "DT": "transitoria", "DD": "derogatoria", "DF": "final"}


def cita_irpf_lean(clave: str) -> str:
    """«81.1» → ⟨.articulo "81", some 1⟩; «DA1.2» → ⟨.disposicion .adicional 1, some 2⟩.

    En el registro del IRPF el artículo se identifica con la clave del texto («81bis», «95ter») y
    la disposición con su tipo y su número, de modo que todo el lugar es decidible con `decide`.
    """
    base, _, ap = clave.partition(".")
    apartado = f"some {ap}" if ap else "none"
    m = re.fullmatch(r"(DA|DT|DD|DF)(\d+)", base)
    if m:
        return f"⟨.disposicion .{TIPOS_DISPOSICION[m.group(1)]} {m.group(2)}, {apartado}⟩"
    return f"⟨.articulo {lean_str(base)}, {apartado}⟩"


def lugar_lean(clave: str) -> str:
    """«81bis» → .articulo "81bis"; «DA1» → .disposicion .adicional 1."""
    m = re.fullmatch(r"(DA|DT|DD|DF)(\d+)", clave)
    if m:
        return f".disposicion .{TIPOS_DISPOSICION[m.group(1)]} {m.group(2)}"
    return f".articulo {lean_str(clave)}"


def leer_registro(ley: norma.Ley | None = None) -> list[tuple[str, ...]] | None:
    """Filas del registro revisado de `ley`, comprobadas contra el texto de la norma.

    Cada fila se valida igual para todas las leyes: el apartado ha de existir, el tipo ha de ser de
    los suyos, el fragmento ha de estar literalmente en el texto de ese apartado y la norma vigente,
    si la hay, ha de estar en `fuentes/es/`. En las leyes de `CON_CLASE` hay además una columna
    `clase` (`remision` o `mencion`), y toda mención ha de llevar en la nota el motivo, que empieza
    por «Mención:». Las filas salen como tuplas de cinco o seis campos según la ley. `None` si algo
    no casa (los motivos, por stderr).
    """
    ley = ley or norma.LEYES["CE"]
    con_clase = ley.clave in CON_CLASE
    origen = RAIZ / "fuentes/remisiones" / f"{ley.clave}.tsv"
    if not origen.exists():
        print(f"Falta {origen.relative_to(RAIZ)}: es el registro revisado de remisiones con una "
              "fila por remisión (ver la cabecera de scripts/remisiones.py)", file=sys.stderr)
        return None
    filas = []
    validas = {a for p in norma.leer(ley.norma) for a in p.apartados()}
    textos = norma.textos_por_apartado(norma.leer(ley.norma))
    ancho = 6 if con_clase else 5
    errores = 0
    for n, linea in enumerate(origen.read_text(encoding="utf-8").splitlines(), 1):
        if not linea.strip() or linea.startswith("#") or linea.startswith("apartado\t"):
            continue
        cols = (linea.split("\t") + [""] * ancho)[:ancho]
        if con_clase:
            apartado, tipo, clase, frag, vigente, nota = (c.strip() for c in cols)
        else:
            apartado, tipo, frag, vigente, nota = (c.strip() for c in cols)
            clase = ""
        if apartado not in validas:
            print(f"{origen.name}:{n}: apartado inexistente {apartado}", file=sys.stderr); errores += 1
        if tipo not in TIPOS_DE[ley.clave]:
            print(f"{origen.name}:{n}: tipo desconocido {tipo}", file=sys.stderr); errores += 1
        if con_clase:
            if clase not in CLASES:
                print(f"{origen.name}:{n}: clase desconocida {clase!r}: usa "
                      f"{' o '.join(CLASES)}", file=sys.stderr); errores += 1
            elif clase == "mencion" and motivo_de(nota) is None:
                print(f"{origen.name}:{n}: la mención de {apartado} no dice su motivo: la nota ha "
                      "de empezar por «Mención:» y seguir una de las fórmulas de MOTIVOS "
                      f"({', '.join(sorted(MOTIVOS))})", file=sys.stderr); errores += 1
        texto = re.sub(r"\s+", " ", textos.get(apartado, ""))
        if frag and re.sub(r"\s+", " ", frag) not in texto:
            print(f"{origen.name}:{n}: el fragmento no está en el texto de {apartado}: {frag!r}", file=sys.stderr); errores += 1
        if vigente and not (RAIZ / "fuentes/es" / f"{vigente}.md").exists():
            print(f"{origen.name}:{n}: {vigente} no está en fuentes/es/", file=sys.stderr); errores += 1
        filas.append((apartado, tipo, clase, frag, vigente, nota) if con_clase
                     else (apartado, tipo, frag, vigente, nota))
    if errores:
        return None
    return filas


def resumen(filas: list[tuple[str, ...]], ley: norma.Ley) -> str:
    """Recuento del registro: remisiones y menciones, por tipo de norma y por clase."""
    con_clase = ley.clave in CON_CLASE
    tipos: dict[str, int] = {}
    clases: dict[str, int] = {}
    for fila in filas:
        tipos[fila[1]] = tipos.get(fila[1], 0) + 1
        if con_clase:
            clases[fila[2]] = clases.get(fila[2], 0) + 1
    vigentes = sorted({f[-2] for f in filas if f[-2]})
    detalle = ", ".join(f"{k} {v}" for k, v in sorted(tipos.items(), key=lambda x: -x[1]))
    if not con_clase:
        return (f"{len(filas)} remisiones ({detalle}); normas vigentes citadas: {len(vigentes)}")
    reparto = ", ".join(f"{k} {clases.get(k, 0)}" for k in CLASES)
    return (f"{len(filas)} citas externas ({reparto}; {detalle}); normas vigentes citadas: "
            f"{len(vigentes)}")


def validar(ley: norma.Ley | None = None) -> int:
    """Comprueba el registro de `ley` contra el texto, sin generar nada."""
    ley = ley or norma.LEYES["CE"]
    filas = leer_registro(ley)
    if filas is None:
        return 1
    print(f"fuentes/remisiones/{ley.clave}.tsv: {resumen(filas, ley)} de {ley.nombre} que casan "
          "con el texto")
    return 0


def generar_lean(ley: norma.Ley | None = None) -> tuple[str, int, int] | None:
    """Contenido de `LeyEspanola/CE/Remisiones.lean` o `LeyEspanola/IRPF/Remisiones.lean` según la
    ley: el número de filas del registro y el de normas vigentes que cita. `None` si falta el
    registro o no casa con el texto (los motivos, por stderr)."""
    ley = ley or norma.LEYES["CE"]
    filas = leer_registro(ley)
    if filas is None:
        return None
    normas = sorted({f[-2] for f in filas if f[-2]})
    titulos = {}
    for v in normas:
        t = re.search(r'^title: "(.*)"', (RAIZ / "fuentes/es" / f"{v}.md").read_text(encoding="utf-8"), re.M)
        titulos[v] = t.group(1) if t else v
    if ley.clave in CON_CLASE:
        return _lean_irpf(filas, normas, titulos)
    return _lean_ce(filas, normas, titulos)


def _lean_ce(filas: list[tuple[str, str, str, str, str]], normas: list[str],
             titulos: dict[str, str]) -> tuple[str, int, int]:
    """El registro de la Constitución, que solo tiene remisiones (sin columna `clase`)."""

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


def _lean_irpf(filas: list[tuple[str, str, str, str, str, str]], normas: list[str],
               titulos: dict[str, str]) -> tuple[str, int, int]:
    """El registro del IRPF, que distingue la remisión de la mención (columna `clase`)."""
    entradas = []
    for apartado, tipo, clase, frag, vigente, nota in filas:
        # Sin corchetes a propósito: este módulo es el registro de citas, no la formalización de
        # cada apartado, y la cobertura de `scripts/norma.py` no debe contar estas líneas.
        cita = f"cita LIRPF {apartado}"
        motivo = motivo_de(nota)
        entradas.append(
            f"  -- {cita}{(' ' + nota) if nota else ''}\n"
            f"  {{ precepto := {cita_irpf_lean(apartado)}, tipo := .{tipo},\n"
            f"    clase := .{clase}, motivo := {('some .' + motivo) if motivo else 'none'},\n"
            f"    fragmento := {lean_str(frag)},\n"
            f"    vigente := {('some ' + lean_str(vigente)) if vigente else 'none'},\n"
            f"    nota := {lean_str(nota)} }}")
    tipos_lean = "\n".join(f"  | {t}" for t in TIPOS_IRPF)
    normas_lean = "\n".join(f"  | {lean_str(v)} => some {lean_str(titulos[v])}" for v in normas)
    n = len(filas)
    remisiones = sum(1 for f in filas if f[2] == "remision")
    menciones = n - remisiones
    reglamento = sum(1 for f in filas if f[1] == "reglamentoEjecutivo" and f[2] == "remision")
    tratados_m = sum(1 for f in filas if f[1] == "tratado" and f[2] == "mencion")
    tratados_r = sum(1 for f in filas if f[1] == "tratado" and f[2] == "remision")

    def claves(clase: str, tipo: str | None = None) -> list[str]:
        vistas: list[str] = []
        for apartado, t, c, *_ in filas:
            base = apartado.split(".")[0]
            if c == clase and (tipo is None or t == tipo) and base not in vistas:
                vistas.append(base)
        return vistas

    arts_reglamento = [c for c in claves("remision", "reglamentoEjecutivo")
                       if not c.startswith(("DA", "DT", "DD", "DF"))]
    con_remision = claves("remision")
    derogatorias = [a for a in claves("mencion") if a.startswith("DD")]
    bloques = [
        f"""/-- El registro tiene {n} citas externas. Si cambia, el TSV se ha tocado: revisa este mapa. -/
theorem total_citas : todas.length = {n} := by decide""",
        f"""/-- De las {n} citas, {remisiones} son remisiones y {menciones} menciones. -/
theorem reparto_de_clases : remisiones.length = {remisiones} ∧ menciones.length = {menciones} := by
  decide""",
        """/-- Toda cita está en una de las dos clases: no hay ninguna sin clasificar. -/
theorem las_dos_clases_agotan_el_registro :
    remisiones.length + menciones.length = todas.length := by decide""",
        """/-- Toda mención dice su motivo; sin él, la fila del TSV no se acepta. -/
theorem toda_mencion_dice_su_motivo :
    todas.all (fun r => r.clase != .mencion || r.motivo.isSome) = true := by decide""",
        """/-- Ninguna remisión lleva motivo de mención: las clases no se solapan. -/
theorem solo_las_menciones_llevan_motivo :
    todas.all (fun r => r.motivo.isNone || r.clase == .mencion) = true := by decide""",
        f"""/-- Las {reglamento} remisiones al reglamento son el grueso del registro: el IRPF se desarrolla
por el Reglamento del impuesto (RD 439/2007). -/
theorem el_reglamento_es_el_desarrollo_de_la_ley :
    (todas.filter (fun r => r.tipo == .reglamentoEjecutivo && r.clase == .remision)).length
      = {reglamento} := by decide""",
        f"""/-- Los convenios de doble imposición se citan casi siempre como condición de hecho
({tratados_m} menciones frente a {tratados_r} remisiones): la ley no los desarrolla, los presupone. -/
theorem los_convenios_se_mencionan_mas_de_lo_que_se_remiten :
    (todas.filter (fun r => r.tipo == .tratado && r.clase == .mencion)).length
      > (todas.filter (fun r => r.tipo == .tratado && r.clase == .remision)).length := by decide""",
        f"""/-- Las disposiciones derogatorias solo mencionan lo que derogan: {', '.join(derogatorias)} no
remiten a norma ninguna. -/
theorem las_derogatorias_no_remiten :
    (todas.filter (fun r => r.precepto.lugar.esDerogatoria)).all (·.clase == .mencion) = true := by
  decide""",
        f"""/-- Artículos que remiten al reglamento del impuesto, en el orden del texto. -/
theorem articulos_que_remiten_al_reglamento :
    articulosQueRemitenA .reglamentoEjecutivo = {lista_lean(arts_reglamento)} := by decide""",
        f"""/-- Preceptos con alguna remisión (no con meras menciones), en el orden del texto. -/
theorem preceptos_con_remision : preceptosQueRemiten = [{", ".join(lugar_lean(c) for c in con_remision)}] := by decide""",
        """/-- Toda norma vigente citada en el registro tiene título conocido (está en `fuentes/es/`). -/
theorem vigentes_conocidas : todas.all (fun r => match r.vigente with
    | some v => (tituloDeNorma v).isSome
    | none => true) = true := by decide""",
    ]
    mapas = "\n\n".join(bloques)
    contenido = '''/-
  GENERADO por `scripts/remisiones.py lean --ley IRPF` a partir de `fuentes/remisiones/IRPF.tsv`
  (registro revisado). No editar a mano: se corrige el TSV y se regenera.
-/

/-!
# Remisiones y menciones del IRPF a normas externas

Proyección tipada de `fuentes/remisiones/IRPF.tsv`: las citas de la Ley 35/2006 a normas distintas
de ella misma, con el precepto que las hace, el tipo de norma, la clase y el fragmento del texto.

La columna `clase` separa dos cosas que el texto mezcla: la remisión —la norma citada aporta la
regla que el precepto aplica, sea el desarrollo reglamentario, el régimen, el límite, el
procedimiento o la definición legal de la que se parte— y la mención —la cita solo nombra una
ayuda, una entidad, un instrumento o una condición de hecho, o la norma resulta modificada,
derogada o excluida sin que el precepto le encomiende regla alguna—. Toda mención lleva su motivo.

Las listas son datos comprobables con `decide`: qué artículos remiten al reglamento, cuántas citas
son remisiones y cuántas menciones, por qué se menciona cada norma que solo se menciona.
-/

namespace LeyEspanola.IRPF.Remisiones

-- La lista del registro es larga: el `decide` de los teoremas del mapa necesita más recursión.
set_option maxRecDepth 100000

/-- Tipo de norma a la que remite o que menciona un precepto. -/
inductive Tipo where
''' + tipos_lean + '''
  deriving Repr, DecidableEq

/-- Qué hace el precepto con la norma citada. -/
inductive Clase where
  /-- La norma citada aporta la regla que el precepto aplica. -/
  | remision
  /-- La cita solo nombra o identifica algo, o la norma se modifica, deroga o excluye. -/
  | mencion
  deriving Repr, DecidableEq

/-- Por qué se menciona una norma que no aporta ninguna regla. -/
inductive Motivo where
  /-- Identifica la ayuda, la exención o el beneficio. -/
  | ayuda
  /-- Identifica el sujeto o la entidad. -/
  | sujeto
  /-- Identifica el instrumento o el producto. -/
  | instrumento
  /-- Es una condición de hecho (un convenio suscrito, un visado, una zona declarada). -/
  | condicionDeHecho
  /-- La disposición modifica o deroga la otra ley. -/
  | modificaOtraLey
  /-- Fija un plazo o una fecha por referencia a la entrada en vigor de otra ley. -/
  | plazoDeOtraLey
  /-- Excluye la aplicación de otra norma. -/
  | excluyeOtraNorma
  /-- Identifica la habilitación o el reparto competencial. -/
  | habilitacion
  /-- Nombra otra ley de paso, sin regla. -/
  | mencionDePaso
  deriving Repr, DecidableEq

/-- Tipo de disposición de la parte final de la ley. -/
inductive TipoDisposicion where
  /-- Disposición adicional. -/
  | adicional
  /-- Disposición transitoria. -/
  | transitoria
  /-- Disposición derogatoria. -/
  | derogatoria
  /-- Disposición final. -/
  | final
  deriving Repr, DecidableEq

/-- Lugar citable: un artículo («5», «81bis») o una disposición (DA 1.ª, DT 4.ª, DD 2.ª, DF 5.ª). -/
inductive Lugar where
  | articulo (clave : String)
  | disposicion (tipo : TipoDisposicion) (n : Nat)
  deriving Repr, DecidableEq

/-- ¿Es el lugar una disposición derogatoria? -/
def Lugar.esDerogatoria : Lugar → Bool
  | .disposicion .derogatoria _ => true
  | _ => false

/-- Apartado citable. -/
structure Cita where
  lugar : Lugar
  apartado : Option Nat
  deriving Repr, DecidableEq

/-- Una cita de la ley a una norma externa, con la clase que le da el registro revisado. -/
structure Remision where
  precepto : Cita
  tipo : Tipo
  clase : Clase
  /-- Motivo de la mención; `none` en las remisiones. -/
  motivo : Option Motivo
  /-- Palabras del texto que contienen la cita. -/
  fragmento : String
  /-- Identificador BOE de la norma que hoy la desarrolla, si está en `fuentes/es/`. -/
  vigente : Option String
  /-- Aclaración del registro; en las menciones, el motivo por escrito. -/
  nota : String
  deriving Repr

/-- Todas las citas del registro revisado, en el orden del texto. -/
def todas : List Remision := [
''' + (",\n").join(entradas) + '''
]

/-- Citas de un artículo (por su clave tal y como la escribe el texto: «5», «81bis»). -/
def deArticulo (clave : String) : List Remision :=
  todas.filter (fun r => r.precepto.lugar == .articulo clave)

/-- Citas de una disposición, por su tipo y su número (DA 1.ª, DT 4.ª...). -/
def deDisposicion (tipo : TipoDisposicion) (n : Nat) : List Remision :=
  todas.filter (fun r => r.precepto.lugar == .disposicion tipo n)

/-- Las citas que son remisión. -/
def remisiones : List Remision := todas.filter (·.clase == .remision)

/-- Las citas que son simple mención. -/
def menciones : List Remision := todas.filter (·.clase == .mencion)

/-- Artículos que remiten a un tipo de norma (sin repetir), en el orden del texto. -/
def articulosQueRemitenA (t : Tipo) : List String :=
  (todas.filterMap (fun r => match r.precepto.lugar with
    | .articulo c => if r.tipo == t && r.clase == .remision then some c else none
    | _ => none)).eraseDups

/-- Preceptos con alguna remisión (artículos y disposiciones, sin repetir). -/
def preceptosQueRemiten : List Lugar := (remisiones.map (·.precepto.lugar)).eraseDups

/-- ¿Remite el artículo `clave` a una norma del tipo `t`? -/
def Remite (clave : String) (t : Tipo) : Prop := (deArticulo clave).any (·.tipo == t) = true

instance (clave : String) (t : Tipo) : Decidable (Remite clave t) :=
  inferInstanceAs (Decidable (_ = true))

/-- ¿Menciona el artículo `clave` una norma del tipo `t`? -/
def Menciona (clave : String) (t : Tipo) : Prop :=
  (deArticulo clave).any (fun r => r.tipo == t && r.clase == .mencion) = true

instance (clave : String) (t : Tipo) : Decidable (Menciona clave t) :=
  inferInstanceAs (Decidable (_ = true))

/-- Normas vigentes (identificador BOE) que desarrollan el artículo `clave`. -/
def vigentesDe (clave : String) : List String :=
  ((deArticulo clave).filterMap (·.vigente)).eraseDups

/-- Título de cada norma vigente del registro. -/
def tituloDeNorma : String → Option String
''' + normas_lean + '''
  | _ => none

/-! ## Comprobaciones -/

/-- El art. 5 remite a la Constitución: los tratados prevalecen por el art. 96 CE. -/
example : Remite "5" .constitucion = true := by decide

/-- El art. 5 no remite a ninguna ley orgánica. -/
example : Remite "5" .leyOrganica = false := by decide

/-- El art. 7 menciona un convenio para evitar la doble imposición como condición de hecho. -/
example : Menciona "7" .tratado = true := by decide

/-- El art. 7 sí remite al reglamento del impuesto, que es el que desarrolla sus exenciones. -/
example : Remite "7" .reglamentoEjecutivo = true := by decide

/-- La DA 1.ª remite al texto refundido de los planes y fondos de pensiones. -/
example : (deDisposicion .adicional 1).any (·.tipo == .textoRefundido) = true := by decide

/-- La disposición derogatoria 2.ª solo menciona lo que deroga. -/
example : (deDisposicion .derogatoria 2).all (·.clase == .mencion) = true := by decide

''' + mapas + '''

end LeyEspanola.IRPF.Remisiones
'''
    return contenido, len(filas), len(normas)


def lean(comprobar: bool = False, ley: norma.Ley | None = None) -> int:
    """Escribe (o, con `comprobar`, verifica) el registro en Lean de `ley`."""
    ley = ley or norma.LEYES["CE"]
    generado = generar_lean(ley)
    if generado is None:
        return 1
    contenido, n_filas, n_normas = generado
    destino = RAIZ / "LeyEspanola" / ley.clave / "Remisiones.lean"
    rel = destino.relative_to(RAIZ)
    if comprobar:
        actual = destino.read_text(encoding="utf-8") if destino.exists() else ""
        if actual != contenido:
            print(f"{rel} no está regenerado: scripts/remisiones.py lean --ley {ley.clave}",
                  file=sys.stderr)
            return 1
        print(f"{rel} está al día: {n_filas} citas externas, {n_normas} normas vigentes")
        return 0
    destino.parent.mkdir(parents=True, exist_ok=True)
    destino.write_text(contenido, encoding="utf-8")
    print(f"Escrito {rel}: {n_filas} citas externas, {n_normas} normas vigentes")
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
        sys.exit(lean(comprobar="--check" in resto, ley=ley_de_argumentos(resto)))
    if orden == "validar":
        sys.exit(validar(ley_de_argumentos(resto)))
    print(__doc__)
    sys.exit(2)
