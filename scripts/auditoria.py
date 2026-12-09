#!/usr/bin/env python3
"""Informe de auditoría jurídica: todas las interpretaciones, dudas y criterios de la
formalización, en Markdown y sin Lean, para que los revise un jurista.

  scripts/auditoria.py                    escribe auditoria/CE.md
  scripts/auditoria.py --ley IRPF         escribe auditoria/IRPF.md (la Ley 35/2006 del IRPF)
  scripts/auditoria.py --salida -         lo imprime
  scripts/auditoria.py --pendientes       solo las notas sin «Caso:» o sin una «Fuente:» que las respalde
  scripts/auditoria.py --check            comprueba que el informe de la ley está al día; no escribe

Extrae de los docstrings los fragmentos que empiezan por «Interpretación:» o «Duda:», y todos
los campos de las estructuras `Criterios` (bifurcaciones interpretativas parametrizadas). Para
cada uno da: artículo citado, declaración, fichero:línea, la decisión tomada, el caso concreto
(«Caso: …») y la fuente que la respalda («Fuente: …», p. ej. Sinopsis del Congreso, LOTC,
Reglamento del Congreso, STC).

Cada nota lleva solo las citas `[CE …]` de su propio párrafo: en el docstring de un módulo, que
cita decenas de artículos, heredar la lista entera agruparía todas sus notas bajo el primer
artículo que se menciona arriba. Si el párrafo no tiene corchetes, se usan los artículos escritos
en prosa («art. 30.3»); si tampoco, la nota queda sin cita. El artículo del que cuelga cada nota
es el primero que trata.

Cada ley registrada en `scripts/norma.py` tiene su informe: la Constitución en `auditoria/CE.md` y
la Ley 35/2006 del IRPF en `auditoria/IRPF.md`. `--ley` elige de qué ley se leen los docstrings
(los módulos de esa ley y sus pruebas adversariales, no los de la otra) y con qué siglas se
etiquetan las citas de las notas: `[CE 87.1]` o `[LIRPF 93.1]`.

`--check` compara el informe regenerado en memoria con el fichero de esa ley y no escribe: sale 0 si
coinciden y 1 con un resumen del diff si no. Para que la comparación sea determinista no entra en
ella el estado de `lake build` —«compila» o «NO COMPILA»—: depende de si en esa máquina se ha
compilado con éxito, no de los docstrings, así que se sustituye por un marcador fijo en las dos
partes antes de compararlas (ese estado sigue escribiéndose al regenerar, y de que el árbol
compile se encarga `scripts/comprobar.sh` al principio). El resto sí se compara y sale de los
ficheros, no del compilador: el recuento de teoremas y `example`, la cobertura, el desfase del
manifiesto y las remisiones. Por eso `--check` tampoco ejecuta `lake build`.
"""
from __future__ import annotations

import argparse
import difflib
import re
import sys
from dataclasses import dataclass, field
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(RAIZ / "scripts"))
import norma  # noqa: E402

LEYES = norma.LEYES
CITA = LEYES["CE"].cita
CLAVES = ("Interpretación:", "Simplificación:", "Duda:", "Laguna:", "Fricción:", "Caso:", "Fuente:")
LISTAS = {"Interpretaciones:": "Interpretación", "Simplificaciones:": "Simplificación", "Dudas:": "Duda",
          "Lagunas:": "Laguna", "Fricciones:": "Fricción"}
# Los artículos escritos en prosa («art. 30.3», «CE 143.2»); la sigla de cada ley se añade al leer.
ART_PROSA = r"\b(?:arts?\.|art[íi]culos?|%s)\s*(\d+)(?:\.(\d+))?(?!\s*[-–]\s*\d)"
DECL = re.compile(
    r"^\s*(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+)*"
    r"(def|theorem|lemma|structure|inductive|abbrev|instance|example|class)\s+([^\s:(\[{]*)"
)
CAMPO = re.compile(r"^\s+([a-zA-Z_][\w']*)\s*:\s*([^:=]+?)(?::=\s*(.+))?$")


class ErrorComprobacion(RuntimeError):
    """Falló una comprobación mecánica de los scripts: sin ella el informe no es de fiar."""


@dataclass
class Nota:
    tipo: str                    # "Interpretación", "Simplificación", "Duda", "Laguna", "Fricción" o "Criterio"
    fichero: str
    linea: int
    declaracion: str
    citas: list[str]
    texto: str
    caso: str = ""
    fuente: str = ""
    defecto: str = ""
    extra: list[str] = field(default_factory=list)

    @property
    def orden(self) -> tuple:
        c = self.citas[0] if self.citas else "999"
        base = c.split(".")[0]
        num = int(base) if base.isdigit() else 1000
        return (num, c, self.fichero, self.linea)


def modulos_de(ley: norma.Ley) -> list[Path]:
    """Los .lean de una ley: sus módulos, sus pruebas adversariales y, en la Constitución, el
    vocabulario común de `Nucleo/` (la Ley del IRPF no lo importa). Los de la otra ley no entran:
    el informe de una norma no cuenta los teoremas de la otra."""
    todos = sorted((RAIZ / "LeyEspanola").rglob("*.lean"))

    def rel(f: Path) -> str:
        return str(f.relative_to(RAIZ))

    def propio(f: Path) -> bool:
        return rel(f).startswith(ley.modulo) or rel(f) in norma.PRUEBAS[ley.clave]

    ajenos = {f for otra in norma.LEYES.values() if otra.clave != ley.clave for f in todos
              if rel(f).startswith(otra.modulo) or rel(f) in norma.PRUEBAS[otra.clave]}
    # Los certificados de errores de redacción tampoco: cubren las dieciocho normas de
    # `fuentes/es/` y no citan apartados como `[CE …]`, así que no son la formalización de
    # ninguna de las dos leyes y no se cuentan en el informe de ninguna.
    ajenos |= {f for f in todos if rel(f).startswith("LeyEspanola/Redaccion")}
    if ley.clave == "CE":
        return [f for f in todos if f not in ajenos]
    return [f for f in todos if propio(f)]


def limpiar(t: str) -> str:
    return re.sub(r"\s+", " ", t).strip()


def respaldada(n: Nota) -> bool:
    """¿La respalda una fuente? La marca «no encontrada en las fuentes admitidas» cuenta como no
    tenerla, y así la cabecera del informe y el nivel (c) dan la misma cifra."""
    return bool(n.fuente) and "no encontrada" not in n.fuente.lower()


ESTADO_BUILD = re.compile(r"(Estado de `lake build`: ).*?(\. Teoremas:)")


def normalizar_estado(texto: str) -> str:
    """Fija el estado de `lake build` para poder comparar dos versiones del informe: dice si el
    árbol compila en esta máquina, no lo que dicen los docstrings, así que no debe decidir si el
    informe está al día."""
    return ESTADO_BUILD.sub(r"\1…\2", texto)


def partir_listas(doc: str) -> tuple[str, list[tuple[str, str]]]:
    """Separa las viñetas de «Interpretaciones:», «Simplificaciones:», «Dudas:», «Lagunas:» y
    «Fricciones:» del resto del docstring. Cada viñeta es una nota entera —lleva dentro su «Caso:»
    y su «Fuente:»—, así que el resto se analiza sin ellas."""
    resto: list[str] = []
    vinietas: list[tuple[str, str]] = []
    tipo = None
    actual: list[str] = []
    def cerrar():
        if tipo and actual:
            vinietas.append((tipo, limpiar(" ".join(actual))))
    for l in doc.splitlines():
        e = l.strip()
        if e in LISTAS:
            cerrar(); actual = []; tipo = LISTAS[e]; continue
        if tipo is None:
            resto.append(l); continue
        if e.startswith(("* ", "- ")):
            cerrar(); actual = [e[2:]]
        elif e and actual and l.startswith((" ", "\t")):
            actual.append(e)
        else:
            cerrar(); actual = []; tipo = None
            resto.append(l)
    cerrar()
    return "\n".join(resto), vinietas


def emparejar(doc: str, tipo_base: str = "") -> tuple[list[tuple[str, str, str, str, list[str]]], tuple[list[str], list[str]]]:
    """Cada «Interpretación:», «Simplificación:», «Duda:», «Laguna:» o «Fricción:» con el «Caso:» y
    la «Fuente:» que le siguen, hasta la clave siguiente: ninguna nota hereda los de otra. Un
    «Caso:» o una «Fuente:» cierran las notas abiertas desde la última «Fuente:», aunque un párrafo
    en blanco las separe; los que no cuelgan de ninguna —los docstrings de los campos de `Criterios`,
    que no llevan clave— se devuelven aparte, en `sueltos`. Con `tipo_base`, el texto que precede a
    la primera clave cuenta como una nota más de ese tipo: es la viñeta de una lista.

    De cada nota se devuelve además su texto propio —el de la clave y el de su «Caso:» y su
    «Fuente:»—, que es donde se buscan las citas: en el docstring de un módulo, heredar las del
    docstring entero la agruparía bajo el primer artículo que se cita en él."""
    patron = re.compile("(" + "|".join(re.escape(k) for k in CLAVES) + ")")
    entradas: list[list] = []
    abiertas: list[list] = []
    sueltos: tuple[list[str], list[str]] = ([], [])
    for k, parrafo in enumerate(re.split(r"\n\s*\n", doc)):
        partes = patron.split(parrafo)
        if k == 0 and tipo_base and limpiar(partes[0]):
            abiertas.append([tipo_base, limpiar(partes[0]), [], [], [limpiar(partes[0])]])
            entradas.append(abiertas[-1])
        for i in range(1, len(partes), 2):
            clave = partes[i][:-1]
            texto = limpiar(partes[i + 1])
            if clave not in ("Caso", "Fuente"):
                abiertas.append([clave, texto, [], [], [texto]])
                entradas.append(abiertas[-1])
                continue
            campo = 2 if clave == "Caso" else 3
            pendientes = [e for e in abiertas if not e[campo]]
            if pendientes:
                for e in pendientes:
                    e[campo].append(texto)
                    e[4].append(texto)
            else:
                sueltos[0 if clave == "Caso" else 1].append(texto)
            if clave == "Fuente":
                abiertas = [e for e in abiertas if not e[3]]
    return ([(e[0], e[1], " / ".join(e[2]), " / ".join(e[3]), e[4]) for e in entradas], sueltos)


def citas_de(doc: str, ley: norma.Ley | None = None) -> list[str]:
    """Citas de un texto: primero los corchetes `[CE x.y]`; si no hay ninguno, los artículos
    escritos en prosa, con «art.» o con la sigla suelta («art. 30.3», «CE 143.2»)."""
    ley = ley or LEYES["CE"]
    prosa = re.compile(ART_PROSA % re.escape(ley.sigla), re.I)
    vistas = []
    for m in ley.cita.finditer(doc):
        c = re.sub(r"\s+", "", m.group(1)) + (f".{m.group(2)}" if m.group(2) else "")
        if c not in vistas:
            vistas.append(c)
    if not vistas:
        for m in prosa.finditer(doc):
            if not (1 <= int(m.group(1)) <= ley.articulos):
                continue
            c = m.group(1) + (f".{m.group(2)}" if m.group(2) else "")
            if c not in vistas:
                vistas.append(c)
    return vistas


def analizar(f: Path, ley: norma.Ley | None = None) -> list[Nota]:
    rel = str(f.relative_to(RAIZ))
    lineas = f.read_text(encoding="utf-8").splitlines()
    notas: list[Nota] = []
    i = 0
    estructura_actual = ""
    while i < len(lineas):
        l = lineas[i]
        if m := re.match(r"^\s*structure\s+(\w+)", l):
            estructura_actual = m.group(1)
        elif re.match(r"^\S", l) and not l.startswith("/-"):
            estructura_actual = ""
        ini = l.find("/--")
        ini_mod = l.find("/-!")
        if ini < 0 and ini_mod < 0:
            i += 1
            continue
        # recoger el docstring
        inicio = i
        cuerpo = [l[(ini if ini >= 0 else ini_mod) + 3:]]
        while "-/" not in cuerpo[-1]:
            i += 1
            if i >= len(lineas):
                break
            cuerpo.append(lineas[i])
        cuerpo[-1] = cuerpo[-1].split("-/")[0]
        doc = "\n".join(cuerpo)
        # declaración que documenta
        j = i + 1
        while j < len(lineas) and not lineas[j].strip():
            j += 1
        sig = lineas[j] if j < len(lineas) else ""
        decl = ""
        defecto = ""
        es_campo_criterio = False
        if m := DECL.match(sig):
            decl = f"{m.group(1)} {m.group(2)}".strip()
            if m.group(1) == "structure":
                estructura_actual = m.group(2)
        elif (m := CAMPO.match(sig)) and estructura_actual.startswith("Criterios"):
            decl = f"{estructura_actual}.{m.group(1)}"
            defecto = (m.group(3) or "").strip()
            es_campo_criterio = True
        elif ini_mod >= 0:
            decl = "(módulo)"
        citas = citas_de(doc, ley)
        modulo = decl == "(módulo)"
        sin_listas, vinietas = partir_listas(doc)
        entradas, sueltos = emparejar(sin_listas)
        if es_campo_criterio:
            interp = [e for e in entradas if e[0] == "Interpretación"]
            propias = interp or entradas
            texto = (" ".join(e[1] for e in interp) if interp
                     else limpiar((ley or LEYES["CE"]).cita.sub("", doc)))
            caso = " / ".join(sueltos[0]) or (propias[0][2] if propias else "")
            fuente = " / ".join(sueltos[1]) or (propias[0][3] if propias else "")
            notas.append(Nota("Criterio", rel, inicio + 1, decl, citas, texto, caso, fuente, defecto))
        else:
            for tipo, texto, caso, fuente, propio in entradas:
                # El docstring de un módulo cita decenas de artículos: la nota lleva solo las citas
                # de su propio párrafo (con su Caso y su Fuente), o los artículos que ese párrafo
                # nombra en prosa. Heredar las del docstring entero la agruparía bajo el primero.
                c = citas_de(" ".join(propio), ley) if modulo else citas
                notas.append(Nota(tipo, rel, inicio + 1, decl, c, texto, caso, fuente))
            for tipo, texto in vinietas:
                c2 = citas_de(texto, ley) if modulo else (citas_de(texto, ley) or citas)
                for tipo_v, texto_v, caso_v, fuente_v, _ in emparejar(texto, tipo)[0]:
                    notas.append(Nota(tipo_v, rel, inicio + 1, decl, c2, texto_v, caso_v, fuente_v))
        i += 1
    return notas



def nivel_kernel(ley: norma.Ley, comprobar_build: bool = True) -> list[str]:
    """(a) Lo que comprueba el kernel de Lean: teoremas y ejemplos que compilan. El recuento sale
    de los ficheros; `comprobar_build` solo decide si además se compila para escribir el estado."""
    import subprocess
    filas = []
    tot_t = tot_e = 0
    for f in modulos_de(ley):
        txt = f.read_text(encoding="utf-8")
        t = len(re.findall(r"^\s*(?:private\s+)?theorem\s", txt, re.M))
        e = len(re.findall(r"^\s*example\s", txt, re.M))
        tot_t += t; tot_e += e
        filas.append(f"| `{f.relative_to(RAIZ)}` | {t} | {e} |")
    if comprobar_build:
        r = subprocess.run(["lake", "build"], cwd=RAIZ, capture_output=True, text=True)
        estado = "compila" if r.returncode == 0 else "**NO COMPILA**"
    else:
        estado = "…"   # no se compila: `--check` no debe depender de esta máquina
    return ([f"Estado de `lake build`: {estado}. Teoremas: {tot_t}. Casos (`example`): {tot_e}.",
             "Cada uno lo ha comprobado el kernel de Lean; sin `sorry`, `axiom` propios ni",
             "`native_decide` (lo vigila el nivel b), su corrección depende solo del kernel y de que",
             "las definiciones digan lo que dice el texto, que es lo que vigila el nivel c.", "",
             "<details><summary>Por módulo</summary>", "",
             "| Módulo | Teoremas | Casos |", "|---|---|---|"] + filas + ["", "</details>"])


def nivel_mecanico(ley: norma.Ley) -> list[str]:
    """(b) Comprobaciones mecánicas de los scripts."""
    import subprocess
    def correr(*args):
        r = subprocess.run(["python3", "-I", str(RAIZ / "scripts/norma.py"), *args], cwd=RAIZ,
                           capture_output=True, text=True)
        return r.returncode, (r.stdout + r.stderr).strip()
    cd, cob = correr("cobertura", "--ley", ley.clave)
    if cd != 0:
        raise ErrorComprobacion(f"`scripts/norma.py cobertura --ley {ley.clave}` falló (código {cd}):\n{cob}")
    cd, des = correr("desfase", "--ley", ley.clave)
    if cd != 0:
        raise ErrorComprobacion(f"`scripts/norma.py desfase --ley {ley.clave}` falló (código {cd}):\n{des}")
    citados = modulos_de(ley) + [RAIZ / "LeyEspanola.lean"]
    prohibidos = "\n".join(
        f"{f.relative_to(RAIZ)}:{n}:{l.strip()}"
        for f in citados for n, l in enumerate(f.read_text(encoding="utf-8").splitlines(), 1)
        if re.search(r"\bsorry\b|\badmit\b|^\s*(private\s+)?axiom\b|native_decide|implemented_by|\bunsafe\b", l)
    ).strip()
    n_enlaces = sum(1 for f in modulos_de(ley)
                    for l in f.read_text(encoding="utf-8").splitlines() if "ENLACE" in l)
    lineas = [f"- **Cobertura de citas** (`scripts/norma.py cobertura`): {cob.splitlines()[0] if cob else '?'}"]
    if ley.rango:
        # La ley que no se ha formalizado entera: se mide también el trozo que sí se revisa.
        cd, art = correr("cobertura", "--ley", ley.clave, "--rango", ley.rango)
        if cd != 0:
            raise ErrorComprobacion(f"`scripts/norma.py cobertura --ley {ley.clave} --rango {ley.rango}` "
                                    f"falló (código {cd}):\n{art}")
        lineas.append(f"- **Cobertura de los artículos** (`--rango {ley.rango}`): "
                      f"{art.splitlines()[0] if art else '?'}")
    return lineas + [
            f"- **Atajos prohibidos** (`sorry`, `axiom`, `native_decide`…): {'ninguno' if not prohibidos else 'HAY: ' + prohibidos}",
            f"- **Huellas del texto** (`scripts/norma.py desfase`, manifiesto en `fuentes/manifiesto/`): "
            f"{des.splitlines()[0] if des else '?'}",
            f"- **Remisiones sin tipar** (`-- ENLACE`): {n_enlaces}"]


def contar_veredictos(ficheros: list[Path], patron: str) -> dict[str, int]:
    vered: dict[str, int] = {}
    for f in ficheros:
        for m in re.finditer(patron, f.read_text(encoding="utf-8"), re.M):
            v = m.group(1).strip()
            vered[v] = vered.get(v, 0) + 1
    return vered


# Dónde está el contraste con fuentes externas de cada ley, y cómo se anota allí el veredicto.
CONTRASTE = {
    "CE": ((RAIZ / "fuentes/contraste").glob("*.md"),
           r"Veredicto:\**\s*\**([A-ZÁÉÍÓÚ ]+?)\**\s*(?:\(|$|—|-|\.)",
           "- Contraste con Sinopsis del Congreso y leyes de desarrollo (`fuentes/contraste/`): "),
    "IRPF": ((RAIZ / "revision").glob("contraste-legalitas-irpf.md"),
             r"Veredicto:\**\s*`?([A-ZÁÉÍÓÚ ]+?)`?\s*(?:\(|$|—|-|\.|\*)",
             "- Contraste con la IA de Legálitas (`revision/contraste-legalitas-irpf.md`, sin abogados "
             "humanos: sirve de objeción, no de fuente): "),
}


def nivel_interpretativo(notas: list[Nota], ley: norma.Ley) -> list[str]:
    """(c) Revisión interpretativa: notas con y sin fuente, y veredictos de los contrastes."""
    con_fuente = sum(1 for n in notas if respaldada(n))
    lineas = [f"- Decisiones interpretativas en el código: {len(notas)}; con fuente verificable: {con_fuente}; "
              f"sin ella: {len(notas) - con_fuente}."]
    ficheros, patron, etiqueta = CONTRASTE[ley.clave]
    vered = contar_veredictos(sorted(ficheros), patron)
    if vered:
        lineas.append(etiqueta
                      + ", ".join(f"{k.lower()} {v}" for k, v in sorted(vered.items(), key=lambda x: -x[1])) + ".")
    if ley.clave == "CE":
        revs = sorted((RAIZ / "revision").glob("R*.md"))
        if revs:
            lineas.append(f"- Revisión independiente de fidelidad (`revision/`): {len(revs)} informes; sus hallazgos "
                          "se corrigieron y el estado de cada uno consta en los commits de corrección.")
    return lineas



def seccion_remisiones(ley: norma.Ley) -> list[str]:
    """Mapa de remisiones a normas externas (de `fuentes/remisiones/<LEY>.tsv`).

    El registro de la Constitución tiene cinco columnas; el del IRPF añade `clase`, que separa la
    remisión de la simple mención. Las columnas se localizan por la cabecera para no depender del
    orden.
    """
    ruta = RAIZ / "fuentes/remisiones" / f"{ley.clave}.tsv"
    if not ruta.exists():
        return [f"Sin registro todavía (`fuentes/remisiones/{ley.clave}.tsv`)."]
    lineas = ruta.read_text(encoding="utf-8").splitlines()
    cabecera = next((l.split("\t") for l in lineas if l.startswith("apartado\t")),
                    ["apartado", "tipo", "fragmento", "norma_vigente", "nota"])
    col = {nombre: i for i, nombre in enumerate(cabecera)}
    filas = [l.split("\t") for l in lineas if l.strip() and not l.startswith(("#", "apartado\t"))]
    por_tipo: dict[str, int] = {}
    por_clase: dict[str, int] = {}
    por_norma: dict[str, list[str]] = {}
    for f in filas:
        f += [""] * (len(cabecera) - len(f))
        por_tipo[f[col["tipo"]]] = por_tipo.get(f[col["tipo"]], 0) + 1
        if "clase" in col:
            por_clase[f[col["clase"]]] = por_clase.get(f[col["clase"]], 0) + 1
        if f[col["norma_vigente"]].strip():
            por_norma.setdefault(f[col["norma_vigente"]].strip(), []).append(f"[{ley.sigla} {f[0]}]")
    tipado = {"CE": "tipado en `LeyEspanola/CE/Remisiones.lean`, con el mapa por tipo fijado por teoremas",
              "IRPF": "tipado en `LeyEspanola/IRPF/Remisiones.lean`, con la clase y el motivo de cada "
                      "mención fijados por teoremas"}[ley.clave]
    if por_clase:
        cab = (f"{len(filas)} citas externas —" + ", ".join(
            f"{por_clase.get(k, 0)} {k}" for k in ("remision", "mencion"))
            + f" (registro revisado en `fuentes/remisiones/{ley.clave}.tsv`, {tipado}): "
            + ", ".join(f"{k} {v}" for k, v in sorted(por_tipo.items(), key=lambda x: -x[1])) + ".")
    else:
        cab = (f"{len(filas)} remisiones (registro revisado en `fuentes/remisiones/{ley.clave}.tsv`, "
               f"{tipado}): "
               + ", ".join(f"{k} {v}" for k, v in sorted(por_tipo.items(), key=lambda x: -x[1])) + ".")
    out = [cab, "", "| Norma vigente que las desarrolla | Apartados |", "|---|---|"]
    for norma_id, citas in sorted(por_norma.items(), key=lambda x: -len(x[1])):
        t = re.search(r'^title: "(.*)"', (RAIZ / "fuentes/es" / f"{norma_id}.md").read_text(encoding="utf-8"), re.M)
        out.append(f"| {t.group(1) if t else norma_id} ({norma_id}) | {' '.join(dict.fromkeys(citas))} |")
    return out


# Lo que cambia de una ley a otra en la cabecera del informe (la Constitución, literal de siempre).
TITULO = {"CE": "# Auditoría jurídica de la formalización de la Constitución",
          "IRPF": "# Auditoría jurídica de la formalización de la Ley 35/2006, del IRPF"}
DECISION = {"CE": "Cada entrada es una decisión que el texto constitucional no zanja por sí solo:",
            "IRPF": "Cada entrada es una decisión que el texto de la Ley no zanja por sí solo:"}
LAGUNA = {"CE": ["- **Laguna**: hueco procedimental del propio texto constitucional (algo que el procedimiento",
                 "  no resuelve, p. ej. qué pasa si el Senado actúa fuera de plazo en el art. 90)."],
          "IRPF": ["- **Laguna**: hueco del propio texto legal (algo que la ley no resuelve y que remite a la",
                   "  práctica o al reglamento sin fijarlo)."]}
FRICCION = {"CE": ["- **Fricción**: términos parecidos que cubren conjuntos distintos de artículos (p. ej.",
                   "  «derechos fundamentales» en los arts. 53, 81 y 86)."],
            "IRPF": ["- **Fricción**: términos parecidos que cubren conjuntos distintos de artículos (p. ej.",
                     "  «rendimientos del trabajo» en los arts. 17 y 42.2)."]}
FUENTES = {"CE": ["Fuentes de contraste admitidas: Sinopsis de la Constitución del Congreso "
                  "(https://constitucion.congreso.es/detalle-articulo?numero=N), LOTC, LO 4/1981, Reglamentos del "
                  "Congreso y del Senado, demás leyes de desarrollo y jurisprudencia del Tribunal Constitucional."],
           "IRPF": ["Fuentes de contraste admitidas: el texto consolidado del BOE de la Ley 35/2006 y del "
                    "Reglamento del IRPF (RD 439/2007, `fuentes/es/`), la Ley General Tributaria (Ley 58/2003), "
                    "las leyes que la ley cita (planes y fondos de pensiones, LAU, Ley 12/2023…) y la doctrina "
                    "administrativa y judicial asentada; las respuestas de la IA de Legálitas se usan como "
                    "objeción, nunca como fuente."]}


def informe(notas: list[Nota], ley: norma.Ley, comprobar_build: bool = True) -> str:
    total = len(notas)
    sin_caso = sum(1 for n in notas if not n.caso)
    sin_fuente = sum(1 for n in notas if not respaldada(n))
    por_tipo = {t: sum(1 for n in notas if n.tipo == t) for t in ("Criterio", "Interpretación", "Simplificación", "Duda", "Laguna", "Fricción")}
    out = [
        TITULO[ley.clave],
        "",
        "Generado por `scripts/auditoria.py` a partir de los docstrings del código Lean. No editar a",
        "mano: se corrige en el código y se regenera.",
        "",
        DECISION[ley.clave],
        "",
        "- **Criterio**: bifurcación parametrizada en una estructura `Criterios`; la formalización",
        "  admite las dos lecturas y los teoremas dicen de cuál dependen.",
        "- **Interpretación**: lectura fijada en el código.",
        "- **Simplificación**: parte del precepto que se deja fuera o se modela de forma más pobre.",
        "- **Duda**: cuestión abierta que se ha dejado anotada.",
        *LAGUNA[ley.clave],
        *FRICCION[ley.clave],
        "",
        f"Total: {total} ({por_tipo['Criterio']} criterios, {por_tipo['Interpretación']} interpretaciones, "
        f"{por_tipo['Simplificación']} simplificaciones, {por_tipo['Duda']} dudas, {por_tipo['Laguna']} lagunas, "
        f"{por_tipo['Fricción']} fricciones). Sin caso concreto: {sin_caso}. Sin fuente que la respalde: {sin_fuente}.",
        "",
        *FUENTES[ley.clave],
        "",
    ]
    out += ["## Niveles de garantía", "",
            "Qué respalda cada afirmación de la formalización, de más a menos fuerte.", "",
            "### (a) Probado por el kernel de Lean", ""] + nivel_kernel(ley, comprobar_build)
    out += ["", "### (b) Comprobación mecánica (scripts)", ""] + nivel_mecanico(ley)
    out += ["", "### (c) Revisión interpretativa (lectura humana o de modelo, contrastada con fuentes)", ""]
    out += nivel_interpretativo(notas, ley)
    for tipo, titulo, vacio in (
            ("Laguna", "Lagunas procedimentales detectadas al formalizar",
             "Ninguna anotada todavía con «Laguna:» en el código."),
            ("Fricción", "Fricciones de alcance entre preceptos",
             "Ninguna anotada todavía con «Fricción:» en el código.")):
        sel = sorted((n for n in notas if n.tipo == tipo), key=lambda n: n.orden)
        out += ["", f"## {titulo}", ""]
        if not sel:
            out.append(vacio)
        for n in sel:
            citas = " ".join(f"[{ley.sigla} {c}]" for c in n.citas) or "—"
            extra = f" Caso: {n.caso}" if n.caso else ""
            out.append(f"- {citas} — {n.texto}{extra} (`{n.fichero}:{n.linea}`)")
    out += ["", "## Remisiones a normas externas", ""] + seccion_remisiones(ley)
    out += ["", "## Decisiones por artículo", ""]
    actual = None
    for n in sorted(notas, key=lambda n: n.orden):
        art = n.citas[0].split(".")[0] if n.citas else "sin cita"
        if art != actual:
            actual = art
            titulo = f"Artículo {art}" if art.isdigit() else ("Sin cita" if art == "sin cita" else f"Disposición {art}")
            out += ["", f"### {titulo}", ""]
        citas = " ".join(f"[{ley.sigla} {c}]" for c in n.citas) or "—"
        out.append(f"#### {n.tipo} · {citas} · `{n.declaracion or '?'}`")
        out.append("")
        out.append(f"- **Dónde:** `{n.fichero}:{n.linea}`")
        if n.tipo == "Criterio":
            out.append(f"- **Bifurcación:** {n.texto}")
            out.append(f"- **Lectura por defecto:** `{n.defecto or '?'}`")
        else:
            out.append(f"- **Decisión:** {n.texto}")
        out.append(f"- **Caso:** {n.caso or '_falta_'}")
        out.append(f"- **Fuente:** {n.fuente or '_sin contrastar_'}")
        out.append("")
    return "\n".join(out) + "\n"


def comprobar(texto: str, ley: norma.Ley | None = None) -> int:
    """¿Es `auditoria/<LEY>.md` exactamente el informe que sale de los docstrings? No escribe nada:
    si no coinciden, resume el diff y devuelve 1 para que `scripts/comprobar.sh` lo note."""
    ley = ley or LEYES["CE"]
    ruta = RAIZ / "auditoria" / f"{ley.clave}.md"
    rel = ruta.relative_to(RAIZ) if ruta.is_relative_to(RAIZ) else ruta
    if not ruta.exists():
        print(f"Error: falta {rel}: genérala con scripts/auditoria.py --ley {ley.clave}", file=sys.stderr)
        return 1
    registrado = normalizar_estado(ruta.read_text(encoding="utf-8"))
    generado = normalizar_estado(texto)
    if registrado == generado:
        print(f"{rel} está al día")
        return 0
    dif = list(difflib.unified_diff(registrado.splitlines(), generado.splitlines(), n=0, lineterm=""))
    puestas = sum(1 for l in dif if l.startswith("+") and not l.startswith("+++"))
    quitadas = sum(1 for l in dif if l.startswith("-") and not l.startswith("---"))
    print(f"{rel} no está al día: sobran {quitadas} líneas y faltan {puestas}. Regenérala con "
          f"scripts/auditoria.py --ley {ley.clave}.", file=sys.stderr)
    cambios = [l if len(l) <= 160 else l[:160] + " …" for l in dif[2:] if not l.startswith("@@")]
    for l in cambios[:16]:
        print(l, file=sys.stderr)
    if len(cambios) > 16:
        print(f"… y {len(cambios) - 16} líneas más", file=sys.stderr)
    return 1


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--ley", choices=list(LEYES), default="CE",
                    help="ley cuyo informe se genera (por defecto, la Constitución)")
    ap.add_argument("--salida", default=None)
    modo = ap.add_mutually_exclusive_group()
    modo.add_argument("--pendientes", action="store_true")
    modo.add_argument("--check", action="store_true",
                      help="comprueba que el informe de la ley está al día sin escribir nada")
    a = ap.parse_args()
    ley = LEYES[a.ley]
    destino = RAIZ / "auditoria" / f"{ley.clave}.md"
    a.salida = a.salida or str(destino)
    notas = []
    for f in modulos_de(ley):
        notas += analizar(f, ley)
    if a.pendientes:
        notas = [n for n in notas if not n.caso or not respaldada(n)]
        if Path(a.salida).resolve() == destino.resolve():
            a.salida = "-"   # listar pendientes nunca sobrescribe el informe completo
    try:
        texto = informe(notas, ley, comprobar_build=not a.check)
    except ErrorComprobacion as e:
        print(f"Error: no se genera el informe: {e}", file=sys.stderr)
        return 1
    if a.check:
        return comprobar(texto, ley)
    if a.salida == "-":
        sys.stdout.write(texto)
    else:
        p = Path(a.salida)
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(texto, encoding="utf-8")
        print(f"Escrito {p.relative_to(RAIZ) if p.is_relative_to(RAIZ) else p}: {len(notas)} notas")
    return 0


if __name__ == "__main__":
    sys.exit(main())
