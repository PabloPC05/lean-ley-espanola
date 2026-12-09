#!/usr/bin/env python3
"""Herramientas sobre el Markdown de una norma de legalize-es.

  scripts/norma.py articulo 167            texto del artículo 167 de la CE
  scripts/norma.py articulo 'DT4'          disposición transitoria cuarta (DA, DT, DD, DF)
  scripts/norma.py articulo 90 --norma fuentes/es/BOE-A-1982-5196.md   otra norma (aquí, el
                                           Reglamento del Congreso; ver fuentes/FUENTES.md)
  scripts/norma.py apartados               lista de apartados citables ([CE 167.1], ...)
  scripts/norma.py estructura              genera LeyEspanola/CE/Estructura.lean
  scripts/norma.py cobertura [--faltan] [--rango 66-80]
                                           qué apartados están citados en los .lean; con --faltan
                                           sale 1 si alguno del rango queda sin citar
  scripts/norma.py manifiesto [--aceptar 69.3 ...]   huella del texto de cada apartado
  scripts/norma.py desfase                 apartados cuyo texto cambió desde el manifiesto y
                                           qué declaraciones .lean los citan

La norma por defecto es la Constitución (`--norma` para otra). Las citas que imprime llevan la
sigla de `--sigla`; sin ella, «CE» para la Constitución y el identificador BOE de la norma
(`BOE-A-1982-5196`) para cualquier otra, para no etiquetar como constitucional un texto ajeno.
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

TRAMO_RANGO = re.compile(r"([0-9]+)(?:-([0-9]+))?|D|D[ATDF][0-9]*")


def validar_rango(rango: str) -> str | None:
    """Motivo por el que `--rango` no se entiende, o `None` si es válido."""
    for tramo in rango.split(","):
        if not tramo.strip():
            return "hay un tramo vacío (¿una coma de más?)"
        m = TRAMO_RANGO.fullmatch(tramo)
        if m is None:
            return (f"«{tramo}» no es un tramo: usa un artículo (66), un intervalo (66-80), "
                    "D (todas las disposiciones) o una disposición (DT4)")
        if m.group(2) and int(m.group(2)) < int(m.group(1)):
            return f"el intervalo {tramo} está al revés (empieza por encima del final)"
    return None


def sigla_de(norma: Path, sigla: str | None) -> str:
    """Sigla con la que se etiquetan las citas de `norma`: la de `--sigla`; «CE» si es la
    Constitución; si no, su identificador, para no etiquetar como «CE» un texto que no lo es."""
    if sigla:
        return sigla
    return "CE" if norma.resolve() == NORMA_CE.resolve() else norma.stem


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


def leer_citas() -> tuple[dict[str, list[str]], set[str], dict[str, str]]:
    """Citas `[CE x.y]` de los .lean: (clave → «fichero:línea», claves marcadas «no formalizado»,
    clave → motivo escrito tras «no formalizado:»)."""
    citados: dict[str, list[str]] = {}
    no_formalizados: set[str] = set()
    motivos: dict[str, str] = {}
    for f in sorted((RAIZ / "LeyEspanola").rglob("*.lean")):
        lineas = f.read_text(encoding="utf-8").splitlines()
        for i, linea in enumerate(lineas, 1):
            for m in CITA.finditer(linea):
                clave = m.group(1) + (f".{m.group(2)}" if m.group(2) else "")
                citados.setdefault(clave, []).append(f"{f.relative_to(RAIZ)}:{i}")
                if "no formalizado" in linea.lower():
                    no_formalizados.add(clave)
                    if clave not in motivos and (mm := re.search(r"no formalizado( en parte)?:", linea, re.I)):
                        motivo = [("[en parte] " if mm.group(1) else "") + linea[mm.end():].strip()]
                        for sig in lineas[i:i + 6]:
                            if not sig.strip() or sig.lstrip().startswith(("-", "*", "/-", "-/")):
                                break
                            motivo.append(sig.strip())
                        motivos[clave] = " ".join(motivo).replace("-/", "").strip()
    return citados, no_formalizados, motivos


def cobertura(preceptos: list[Precepto], faltan: bool, rango: str | None) -> int:
    citados, no_formalizados, _ = leer_citas()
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
    if total == 0:
        print(f"Error: --rango {rango!r} no selecciona ningún apartado de la norma", file=sys.stderr)
        return 1
    print(f"Apartados citados: {cubiertos}/{total} ({100 * cubiertos / total:.0f} %), "
          f"de ellos marcados «no formalizado»: {nf}")
    fallo = 0
    if faltan and pendientes:
        print("Sin citar:", " ".join(pendientes))
        fallo = 1
    if inexistentes:
        print("ERROR: citas a preceptos que no existen:")
        for c in inexistentes:
            print(f"  [CE {c}] en {', '.join(citados[c])}")
        fallo = 1
    return fallo


def textos_por_apartado(preceptos: list[Precepto]) -> dict[str, str]:
    """Texto de cada apartado citable. En un artículo sin apartados numerados, el artículo
    entero; con apartados, el texto desde «N.» hasta el siguiente (lo que va antes del primero
    se asigna al primero)."""
    res: dict[str, str] = {}
    for p in preceptos:
        claves = p.apartados()
        if claves == [p.clave]:
            res[p.clave] = "\n".join(l for l in p.lineas if not l.lstrip().startswith(">")).strip()
            continue
        actual = claves[0]
        trozos: dict[str, list[str]] = {c: [] for c in claves}
        for l in p.lineas:
            if l.lstrip().startswith(">"):   # notas editoriales del BOE, no son texto normativo
                continue
            if m := re.match(r"^(\d+)\\\.", l):
                actual = f"{p.clave}.{m.group(1)}"
            trozos[actual].append(l)
        for c, ls in trozos.items():
            res[c] = "\n".join(ls).strip()
    return res


def huella(texto: str) -> str:
    import hashlib
    normal = re.sub(r"\s+", " ", texto).strip()
    return hashlib.sha256(normal.encode("utf-8")).hexdigest()[:16]


def ruta_manifiesto(norma: Path) -> Path:
    return RAIZ / "fuentes/manifiesto" / (norma.stem + ".tsv")


def leer_manifiesto(ruta: Path) -> dict[str, str]:
    if not ruta.exists():
        return {}
    res = {}
    for l in ruta.read_text(encoding="utf-8").splitlines():
        if l and not l.startswith("#"):
            clave, h = l.split("\t")[:2]
            res[clave] = h
    return res


def escribir_manifiesto(norma: Path, preceptos: list[Precepto], solo: list[str] | None) -> int:
    ruta = ruta_manifiesto(norma)
    actual = {c: huella(t) for c, t in textos_por_apartado(preceptos).items()}
    previo = leer_manifiesto(ruta)
    if solo:
        if not ruta.exists():
            print(f"Error: no hay manifiesto previo ({ruta.relative_to(RAIZ)}); genéralo entero "
                  "antes de aceptar apartados: scripts/norma.py manifiesto", file=sys.stderr)
            return 1
        desconocidos = [c for c in solo if c not in actual and c not in previo]
        if desconocidos:
            print(f"Error: no existe en {norma.name} ni en el manifiesto previo: "
                  f"{', '.join(desconocidos)}", file=sys.stderr)
            print("Los apartados citables los lista: scripts/norma.py apartados", file=sys.stderr)
            return 1
        nuevo = dict(previo)
        for c in solo:
            if c in actual:
                nuevo[c] = actual[c]
            else:
                nuevo.pop(c, None)
    else:
        nuevo = actual
    ruta.parent.mkdir(parents=True, exist_ok=True)
    orden = [c for c in actual if c in nuevo] + sorted(c for c in nuevo if c not in actual)
    cab = (f"# Huella (sha256 normalizado, 16 hex) del texto de cada apartado de {norma.name}\n"
           "# tal como estaba cuando se formalizó. Generado por scripts/norma.py manifiesto.\n"
           "# Tras revisar los .lean de un apartado reformado: scripts/norma.py manifiesto --aceptar 69.3\n")
    ruta.write_text(cab + "".join(f"{c}\t{nuevo[c]}\n" for c in orden), encoding="utf-8")
    print(f"Escrito {ruta.relative_to(RAIZ)}: {len(nuevo)} apartados")
    return 0


DECL_LEAN = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+)*"
                       r"(?:def|theorem|lemma|structure|inductive|abbrev|instance|example|class)\s+([^\s:(\[{]*)")


def citas_por_clave() -> dict[str, list[str]]:
    """clave → lista de «fichero:línea (declaración)» que la citan."""
    res: dict[str, list[str]] = {}
    for f in sorted((RAIZ / "LeyEspanola").rglob("*.lean")):
        lineas = f.read_text(encoding="utf-8").splitlines()
        for i, linea in enumerate(lineas):
            for m in CITA.finditer(linea):
                clave = m.group(1) + (f".{m.group(2)}" if m.group(2) else "")
                decl = "(módulo)"
                for j in range(i, min(i + 60, len(lineas))):
                    if "-/" in lineas[j]:
                        for k in range(j + 1, min(j + 4, len(lineas))):
                            if d := DECL_LEAN.match(lineas[k]):
                                decl = d.group(1) or "example"
                                break
                        break
                res.setdefault(clave, []).append(f"{f.relative_to(RAIZ)}:{i + 1} ({decl})")
    return res


def desfase(norma: Path, preceptos: list[Precepto], sigla: str) -> int:
    ruta = ruta_manifiesto(norma)
    previo = leer_manifiesto(ruta)
    if not previo:
        print(f"No hay manifiesto ({ruta.relative_to(RAIZ)}): genéralo con scripts/norma.py manifiesto")
        return 1
    actual = {c: huella(t) for c, t in textos_por_apartado(preceptos).items()}
    cambiados = [c for c in actual if c in previo and previo[c] != actual[c]]
    nuevos = [c for c in actual if c not in previo]
    quitados = [c for c in previo if c not in actual]
    if not (cambiados or nuevos or quitados):
        print(f"Sin desfase: los {len(actual)} apartados coinciden con el manifiesto")
        return 0
    citas = citas_por_clave()
    print("DESFASE entre fuentes/ y el manifiesto (texto reformado desde que se formalizó):")
    for etiqueta, lista in (("cambiado", cambiados), ("nuevo", nuevos), ("desaparecido", quitados)):
        for c in lista:
            art = c.split(".")[0]
            usos = citas.get(c, []) + [u for u in citas.get(art, []) if art != c]
            print(f"  [{sigla} {c}] {etiqueta}")
            for u in usos or ["(ningún .lean lo cita)"]:
                print(f"      {u}")
    print("Revisa esas declaraciones y luego: scripts/norma.py manifiesto --aceptar <apartados>")
    return 1


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("orden", choices=["articulo", "apartados", "estructura", "cobertura", "manifiesto", "desfase"])
    ap.add_argument("args", nargs="*")
    ap.add_argument("--norma", type=Path, default=NORMA_CE)
    ap.add_argument("--sigla", metavar="SIGLA",
                    help="sigla de las citas que imprime (por defecto: CE para la Constitución, "
                         "el identificador BOE de la norma para las demás)")
    ap.add_argument("--faltan", action="store_true")
    ap.add_argument("--aceptar", nargs="+", metavar="APARTADO")
    ap.add_argument("--rango", help="p. ej. 66-80 o 137-158,D (D = disposiciones)")
    a = ap.parse_args()
    if a.rango is not None and (problema := validar_rango(a.rango)):
        print(f"Error: --rango {a.rango!r}: {problema}", file=sys.stderr)
        return 1
    sigla = sigla_de(a.norma, a.sigla)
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
            print(f"## {c} ({ubic}) — citas: "
                  f"{' '.join(f'[{sigla} {x}]' for x in p.apartados())}\n")
            print(p.texto + "\n")
    elif a.orden == "apartados":
        for p in preceptos:
            print(" ".join(p.apartados()))
    elif a.orden == "estructura":
        destino = RAIZ / "LeyEspanola/CE/Estructura.lean"
        destino.write_text(lean_estructura(preceptos), encoding="utf-8")
        print(f"Escrito {destino.relative_to(RAIZ)}")
    elif a.orden == "manifiesto":
        return escribir_manifiesto(a.norma, preceptos, a.aceptar)
    elif a.orden == "desfase":
        return desfase(a.norma, preceptos, sigla)
    else:
        return cobertura(preceptos, a.faltan, a.rango)
    return 0


if __name__ == "__main__":
    sys.exit(main())
