#!/usr/bin/env python3
"""Registro de remisiones de una ley a normas distintas de ella misma (ley orgánica, ley,
Reglamentos de las Cámaras, tratados, Estatutos de Autonomía, el reglamento del impuesto...).

  scripts/remisiones.py candidatos     extrae del texto las menciones candidatas y las escribe en
                                       fuentes/remisiones/candidatos.tsv (mecánico, con ruido)
  scripts/remisiones.py lean           genera LeyEspanola/CE/Remisiones.lean desde el registro
                                       revisado fuentes/remisiones/CE.tsv
  scripts/remisiones.py lean --check   comprueba sin escribir que está regenerado (no toca el árbol)
  scripts/remisiones.py validar        comprueba el registro contra el texto, sin generar nada

Con `--ley IRPF` todo trabaja sobre la Ley 35/2006, del IRPF: los candidatos salen de su texto y se
escriben en `fuentes/remisiones/candidatos-IRPF.tsv`, `lean` genera
`LeyEspanola/IRPF/Remisiones.lean` desde `fuentes/remisiones/IRPF.tsv` y `validar` comprueba ese
mismo registro. Ahí los candidatos son remisiones a normas distintas de la propia ley (el reglamento,
la Ley General Tributaria, la Ley de Presupuestos, los convenios de doble imposición, los textos
refundidos y el Derecho de la Unión), y solo se dan por candidatos los de estas últimas clases si el
contexto remite de verdad («de conformidad con», «en los términos previstos en»…), para no llenar el
registro de menciones de paso.

El registro revisado (`CE.tsv`, `IRPF.tsv`) tiene una fila por remisión real, con estas columnas
separadas por tabuladores:

  apartado   tipo   fragmento   norma_vigente   nota

- apartado: clave citable («81.1», «166», «DT4.1»; en la Ley del IRPF también «81bis.1», «DA1»).
- tipo: los de `TIPOS` para la Constitución (leyOrganica | ley | leyDeBases | leyMarco |
        leyArmonizacion | leyPresupuestos | reglamentoCamaras | estatutoAutonomia | tratado |
        reglamentoEjecutivo | normaConcreta) y los de `TIPOS_IRPF` para la Ley del IRPF (ley |
        leyOrganica | leyTributaria | textoRefundido | leyPresupuestos | leyAutonomica |
        reglamentoEjecutivo | tratado | normaComunitaria | normaConcreta | constitucion).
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

# Piezas del módulo de Lean que cambian de una ley a otra. El registro se valida igual para todas;
# lo propio de cada norma es cómo se cita el artículo (la Constitución lo numera; la Ley del IRPF
# usa claves del texto con letras, «81bis»), qué tipos tienen teorema propio y qué módulo importa.
PLANTILLA = {
    "CE": {
        "por_clave": False,
        "import": "import LeyEspanola.CE.Estructura\n",
        "namespace": "LeyEspanola.CE.Remisiones",
        "open": "open LeyEspanola.CE\n\n",
        "doc": """# Remisiones de la Constitución a normas externas

Mapa tipado de las normas de desarrollo que cuelgan de cada apartado: ley orgánica, ley,
Reglamentos de las Cámaras, Estatutos de Autonomía, tratados... Cada entrada lleva el apartado
citado, el tipo de norma, el fragmento del texto que remite y, si está en `fuentes/es/`, la
norma que hoy la desarrolla (identificador BOE).

Las listas son datos comprobables con `decide`: qué apartados remiten a ley orgánica, qué normas
vigentes desarrollan cada artículo, etc.
""",
        "tipo": "Tipo de norma a la que remite un precepto.",
        "lugar": """/-- Lugar citable: un artículo o una disposición (DA1, DT4, DD, DF). -/
inductive Lugar where
  | articulo (n : Articulo)
  | disposicion (clave : String)
  deriving Repr, DecidableEq""",
        "cita": "Apartado citable.",
        "remision": "Una remisión del texto constitucional a una norma externa.",
        "funciones": """/-- Remisiones de un artículo. -/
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
  ((deArticulo a).filterMap (·.vigente)).eraseDups""",
        "teoremas": [("leyOrganica", "Artículos que remiten a ley orgánica"),
                     ("reglamentoCamaras", "Artículos que remiten a los Reglamentos de las Cámaras"),
                     ("estatutoAutonomia", "Artículos que remiten a los Estatutos de Autonomía"),
                     ("tratado", "Artículos que remiten a tratados")],
    },
    "IRPF": {
        "por_clave": True,
        "import": "",
        "namespace": "LeyEspanola.IRPF.Remisiones",
        "open": "",
        "doc": """# Remisiones de la Ley del IRPF a normas externas

Mapa tipado de las normas a las que manda la Ley 35/2006: el reglamento del impuesto, la Ley
General Tributaria, los textos refundidos, la Ley de Presupuestos Generales del Estado, los
convenios para evitar la doble imposición, el Derecho de la Unión y las leyes concretas que cita.
Cada entrada lleva el precepto citado, el tipo de norma, el fragmento del texto que remite y, si
está en `fuentes/es/`, la norma que hoy la desarrolla (identificador BOE).

Las listas son datos comprobables con `decide`: qué preceptos remiten al reglamento, qué
disposiciones remiten a textos refundidos, qué normas vigentes desarrollan cada artículo, etc.

El artículo se cita por la clave del texto, que lleva letras cuando el legislador intercala un
precepto («81bis», «95bis», «95ter»); las disposiciones, por la suya («DA1», «DT33», «DD2»,
«DF2»).
""",
        "tipo": "Tipo de norma a la que remite un precepto de la Ley del IRPF.",
        "lugar": """/-- Lugar citable: un artículo por la clave del texto («3», «81bis», «95ter») o una
disposición («DA1», «DT33», «DD2», «DF2»). -/
inductive Lugar where
  | articulo (clave : String)
  | disposicion (clave : String)
  deriving Repr, DecidableEq""",
        "cita": "Precepto citable: artículo o disposición y, si lo tiene, apartado numerado.",
        "remision": "Una remisión del texto de la Ley del IRPF a una norma externa.",
        "funciones": """/-- Clave del precepto, como se cita en el texto: «7.2», «81bis.1», «DA1», «DT33». -/
def Cita.clave : Cita → String
  | ⟨.articulo a, some n⟩ => s!"{a}.{n}"
  | ⟨.articulo a, none⟩ => a
  | ⟨.disposicion d, some n⟩ => s!"{d}.{n}"
  | ⟨.disposicion d, none⟩ => d

/-- Remisiones de un artículo, por su clave del texto. -/
def deArticulo (a : String) : List Remision :=
  todas.filter (fun r => r.precepto.lugar == .articulo a)

/-- Preceptos que remiten a un tipo de norma (sin repetir), con su clave del texto. -/
def preceptosQueRemitenA (t : Tipo) : List String :=
  ((todas.filter (fun r => r.tipo == t)).map (·.precepto.clave)).eraseDups

/-- ¿Remite el artículo `a` a una norma del tipo `t`? -/
def Remite (a : String) (t : Tipo) : Prop := (deArticulo a).any (·.tipo == t) = true

instance (a : String) (t : Tipo) : Decidable (Remite a t) :=
  inferInstanceAs (Decidable (_ = true))

/-- Normas vigentes (identificador BOE) que desarrollan el artículo `a`. -/
def vigentesDe (a : String) : List String :=
  ((deArticulo a).filterMap (·.vigente)).eraseDups""",
        "teoremas": [("reglamentoEjecutivo", "Preceptos que remiten al reglamento del impuesto"),
                     ("textoRefundido", "Preceptos que remiten a textos refundidos"),
                     ("leyTributaria", "Preceptos que remiten a la Ley General Tributaria"),
                     ("leyPresupuestos", "Preceptos que remiten a la Ley de Presupuestos Generales "
                                         "del Estado"),
                     ("tratado", "Preceptos que remiten a convenios para evitar la doble imposición"),
                     ("normaComunitaria", "Preceptos que remiten al Derecho de la Unión"),
                     ("leyOrganica", "Preceptos que remiten a leyes orgánicas"),
                     ("constitucion", "Preceptos que remiten a la Constitución"),
                     ("normaConcreta", "Preceptos que remiten a leyes concretas")],
    },
}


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


def precepto_lean(clave: str, por_clave: bool = False) -> str:
    """«81.1» → ⟨.articulo 81, some 1⟩; «DT4.1» → ⟨.disposicion "DT4", some 1⟩.

    Con `por_clave`, el artículo se cita por la clave del texto, como los numera la Ley del IRPF
    («81bis.1» → ⟨.articulo "81bis", some 1⟩).
    """
    base, _, ap = clave.partition(".")
    apartado = f"some {ap}" if ap else "none"
    if re.fullmatch(r"\d+[a-z]*", base):
        if por_clave:
            return f"⟨.articulo {lean_str(base)}, {apartado}⟩"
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
    """Comprueba el registro de `ley` contra el texto, sin generar nada: que el TSV siga casando
    con la norma aunque no se regenere el módulo de Lean (o antes de tenerlo)."""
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


def comando_lean(ley: norma.Ley) -> str:
    """Cómo se regenera el módulo de `ley` (`--ley` solo cuando no es la Constitución)."""
    return "scripts/remisiones.py lean" + ("" if ley.clave == "CE" else f" --ley {ley.clave}")


def bloques_teoremas(ley: norma.Ley, filas: list[tuple[str, str, str, str, str]]) -> list[str]:
    """Teoremas que fijan, tipo a tipo, qué preceptos remiten a cada norma externa (y el total).

    En la Constitución la lista son números de artículo; en la Ley del IRPF, las claves del texto
    de los preceptos («7.2», «81bis.1», «DA1»), que es lo que devuelve `preceptosQueRemitenA`.
    """
    bloques = [f"""/-- El registro tiene {len(filas)} remisiones. Si cambia, el TSV se ha tocado: revisa este mapa. -/
theorem total_remisiones : todas.length = {len(filas)} := by decide"""]
    por_clave = PLANTILLA[ley.clave]["por_clave"]
    for tipo, titulo in PLANTILLA[ley.clave]["teoremas"]:
        claves: list = []
        for apartado, t, *_ in filas:
            if t != tipo:
                continue
            base, _, ap = apartado.partition(".")
            if por_clave:
                clave = f"{base}.{ap}" if ap else base
                if clave not in claves:
                    claves.append(clave)
            elif base.isdigit() and int(base) not in claves:
                claves.append(int(base))
        lista = "[" + ", ".join(lean_str(c) for c in claves) + "]" if por_clave else str(claves)
        nombre = "preceptos" if por_clave else "articulos"
        bloques.append(f"""/-- {titulo}, en el orden del texto. -/
theorem {nombre}_{tipo} : {nombre}QueRemitenA .{tipo} = {lista} := by decide""")
    return bloques


def generar_lean(ley: norma.Ley | None = None) -> tuple[str, int, int] | None:
    """Contenido de `LeyEspanola/<LEY>/Remisiones.lean`, remisiones y normas vigentes del registro;
    `None` si falta el registro o no casa con el texto (los motivos, por stderr)."""
    ley = ley or norma.LEYES["CE"]
    filas = leer_registro(ley)
    if filas is None:
        return None
    plantilla = PLANTILLA[ley.clave]
    normas = sorted({v for *_, v, _ in filas if v})
    titulos = {}
    for v in normas:
        t = re.search(r'^title: "(.*)"', (RAIZ / "fuentes/es" / f"{v}.md").read_text(encoding="utf-8"), re.M)
        titulos[v] = t.group(1) if t else v
    entradas = []
    for apartado, tipo, frag, vigente, _ in filas:
        cita = f"[{ley.sigla} {apartado}]"
        entradas.append(
            f"  -- {cita}\n"
            f"  {{ precepto := {precepto_lean(apartado, plantilla['por_clave'])}, tipo := .{tipo},\n"
            f"    fragmento := {lean_str(frag)},\n"
            f"    vigente := {('some ' + lean_str(vigente)) if vigente else 'none'} }}")
    tipos_lean = "\n".join(f"  | {t}" for t in TIPOS_DE[ley.clave])
    normas_lean = "".join(f"  | {lean_str(v)} => some {lean_str(titulos[v])}\n" for v in normas)
    mapas = "\n\n".join(bloques_teoremas(ley, filas))
    contenido = f'''/-
  GENERADO por `{comando_lean(ley)}` a partir de `fuentes/remisiones/{ley.clave}.tsv` (registro
  revisado). No editar a mano: se corrige el TSV y se regenera.
-/
{plantilla["import"]}
/-!
{plantilla["doc"]}-/

namespace {plantilla["namespace"]}

{plantilla["open"]}-- La lista del registro es larga: el `decide` de los teoremas del mapa necesita más recursión.
set_option maxRecDepth 100000

/-- {plantilla["tipo"]} -/
inductive Tipo where
{tipos_lean}
  deriving Repr, DecidableEq

{plantilla["lugar"]}

/-- {plantilla["cita"]} -/
structure Cita where
  lugar : Lugar
  apartado : Option Nat
  deriving Repr, DecidableEq

/-- {plantilla["remision"]} -/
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

{plantilla["funciones"]}

/-- Título de cada norma vigente del registro. -/
def tituloDeNorma : String → Option String
{normas_lean}  | _ => none

{mapas}

/-- Toda norma vigente citada en el registro tiene título conocido (está en `fuentes/es/`). -/
theorem vigentes_conocidas : todas.all (fun r => match r.vigente with
    | some v => (tituloDeNorma v).isSome
    | none => true) = true := by decide

end {plantilla["namespace"]}
'''
    return contenido, len(filas), len(normas)


def lean(comprobar: bool = False, ley: norma.Ley | None = None) -> int:
    ley = ley or norma.LEYES["CE"]
    generado = generar_lean(ley)
    if generado is None:
        return 1
    contenido, n_filas, n_normas = generado
    destino = RAIZ / "LeyEspanola" / ley.clave / "Remisiones.lean"
    rel = destino.relative_to(RAIZ)
    vigentes = f"{n_normas} norma vigente" if n_normas == 1 else f"{n_normas} normas vigentes"
    if comprobar:
        actual = destino.read_text(encoding="utf-8") if destino.exists() else ""
        if actual != contenido:
            print(f"{rel} no está regenerado: {comando_lean(ley)}", file=sys.stderr)
            return 1
        print(f"{rel} está al día: {n_filas} remisiones, {vigentes}")
        return 0
    destino.parent.mkdir(parents=True, exist_ok=True)
    destino.write_text(contenido, encoding="utf-8")
    print(f"Escrito {rel}: {n_filas} remisiones, {vigentes}")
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
