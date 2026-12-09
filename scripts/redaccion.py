#!/usr/bin/env python3
"""Auditoría de redacción de las normas de `fuentes/es/`: remisiones internas y forma.

  scripts/redaccion.py candidatos           escribe redaccion/candidatos.tsv (lo que hay que triar)
  scripts/redaccion.py candidatos --todas   también las remisiones que resuelven bien
  scripts/redaccion.py resumen              recuento por norma y tipo, sin escribir nada
  scripts/redaccion.py lean                 genera LeyEspanola/Redaccion/<Sigla>.lean
  scripts/redaccion.py lean --check         falla si los módulos generados no están al día
  scripts/redaccion.py veredictos           falla si un candidato de candidatos.tsv no tiene
                                            veredicto en hallazgos.tsv, o si sobra alguno

Sigue el método del trabajo de Lexifina con el código fiscal de EE. UU.: comprobar cada remisión
interna del texto contra la estructura real de la norma. Una remisión es interna cuando no lleva
detrás la mención de otra norma («de la Ley…», «del Real Decreto…», «de la Constitución»); las
que la llevan se resuelven contra la norma citada si está en `fuentes/es/`, y se dejan fuera si no
lo está, porque no hay texto contra el que comprobarlas.

La salida bruta (`candidatos.tsv`) no es el resultado: es la lista de sospechosos. El veredicto es
humano y vive en `redaccion/hallazgos.tsv` (ver `redaccion/INFORME.md`).

Reutiliza de `scripts/norma.py` las claves de los preceptos (`clave_de_articulo`, `ordinal_de`,
`TIPOS_DISP`) para que las ubicaciones coincidan con las citas de la formalización (`[CE 87.1]`).
El lector de líneas es propio porque `norma.leer` supone que todo encabezado no reconocido cierra
el precepto, y en estas dieciocho normas no es así: el texto refundido de Haciendas Locales lleva
fórmulas como «### PIVA~t~ = …» a media página, el Reglamento del Congreso «##### Subsección 1.ª»,
la Ley Orgánica 2/2012 y la 40/2015 «Subsección», la LOPJ «# LIBRO II», la Ley 40/2015
«## «TÍTULO V…»» entre comillas y la Ley Orgánica 9/1983 rotula sus disposiciones finales como
«###### Primera.». Todo eso, leído con `norma.leer`, corta el cuerpo del artículo por la mitad y
pierde disposiciones enteras.
"""
from __future__ import annotations

import argparse
import importlib.util
import re
import sys
from dataclasses import dataclass, field
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
FUENTES = RAIZ / "fuentes/es"
SALIDA = RAIZ / "redaccion"
DIR_LEAN = RAIZ / "LeyEspanola/Redaccion"


def _cargar_norma():
    """`scripts/norma.py` como módulo, para reutilizar sus claves sin depender del directorio."""
    ruta = Path(__file__).resolve().parent / "norma.py"
    spec = importlib.util.spec_from_file_location("norma", ruta)
    modulo = importlib.util.module_from_spec(spec)
    sys.modules.setdefault("norma", modulo)   # dataclasses necesita poder reencontrar el módulo
    spec.loader.exec_module(modulo)
    return modulo


norma = _cargar_norma()


# --------------------------------------------------------------------------------------
# Números
# --------------------------------------------------------------------------------------

CENTENAS = {
    "doscientos": 200, "doscientas": 200, "trescientos": 300, "trescientas": 300,
    "cuatrocientos": 400, "cuatrocientas": 400, "quinientos": 500, "quinientas": 500,
    "seiscientos": 600, "seiscientas": 600, "setecientos": 700, "setecientas": 700,
    "ochocientos": 800, "ochocientas": 800, "novecientos": 900, "novecientas": 900,
}
# Los adjetivos con los que el BOE numera los artículos añadidos («61 bis», «22 quáter»,
# «22 sexies»). Se guardan sin tilde ni espacio: la clave citable es «22quater».
ADJETIVOS = ("bis", "ter", "quater", "quinquies", "sexies", "septies", "octies", "nonies", "decies")


def sin_tilde(texto: str) -> str:
    """Quita las tildes sin tocar el resto: «quáter» → "quater", «dieciséis» → "dieciseis"."""
    tabla = str.maketrans("áéíóúüàèìòùÁÉÍÓÚÜ", "aeiouuaeiouAEIOUU")
    return texto.translate(tabla)


UNIDADES_SIN_TILDE = {sin_tilde(k): v for k, v in norma.UNIDADES.items()}
ORDINALES_SIN_TILDE = {sin_tilde(k): v for k, v in norma.ORDINALES.items()}
DECENAS_SIN_TILDE = {sin_tilde(k): v for k, v in norma.DECENAS.items()}


def numero_de(texto: str) -> str:
    """«doscientos veintisiete» → "227"; «61 bis» → "61bis"; «22 quáter» → "22quater".

    Extiende `norma.numero_de`, que llega hasta «noventa»: la LOPJ y la LOREG rotulan sus
    artículos en palabras hasta el 642, y sin esto sus claves no casarían con las citas.
    Si no se entiende, devuelve el texto sin tilde ni espacios (y el precepto queda ilegible).
    """
    t = re.sub(r"\s+", " ", sin_tilde(texto.strip()).lower()).rstrip(".")
    if re.fullmatch(r"\d+( (bis|ter|quater|quinquies|sexies|septies|octies|nonies|decies))?", t):
        return re.sub(r"\s+", "", t)
    total = 0
    resto: list[str] = []
    anterior = 10 ** 6
    for palabra in t.replace(" y ", " ").split():
        if palabra in CENTENAS:
            valor = CENTENAS[palabra]
        elif palabra in UNIDADES_SIN_TILDE:
            valor = UNIDADES_SIN_TILDE[palabra]
        elif palabra in ADJETIVOS:
            resto.append(palabra)
            continue
        else:
            return re.sub(r"\s+", "", t)
        # «diez y once» no es un número: son dos artículos. Los sumandos bajan de mayor a menor
        # (doscientos treinta y uno), y si suben es que la «y» une dos números de una lista.
        if valor >= anterior:
            return re.sub(r"\s+", "", t)
        total += valor
        anterior = valor
    if not total:
        return re.sub(r"\s+", "", t)
    return str(total) + "".join(resto)


def ordinal_de(texto: str) -> str | None:
    """«decimonovena» → "19"; «vigesimoprimera» → "21"; «» → ""; si no se entiende, `None`.

    Completa `norma.ordinal_de`, que no entiende los ordinales de una sola palabra ni los
    acentos («vigesimoprimera» es la transitoria vigesimoprimera del Reglamento del IRPF).
    """
    t = sin_tilde(texto.strip().lower().rstrip("."))
    if not t:
        return ""
    if t in ORDINALES_SIN_TILDE:
        return str(ORDINALES_SIN_TILDE[t])
    if t in DECENAS_SIN_TILDE:
        return str(DECENAS_SIN_TILDE[t])
    partes = t.split()
    if len(partes) == 2 and partes[0] in DECENAS_SIN_TILDE and partes[1] in ORDINALES_SIN_TILDE:
        return str(DECENAS_SIN_TILDE[partes[0]] + ORDINALES_SIN_TILDE[partes[1]])
    # De una sola palabra la vocal de unión se elide: «vigesimo» + «primera» → «vigesimoprimera»,
    # «vigesimo» + «octava» → «vigesimoctava».
    for decena, valor in DECENAS_SIN_TILDE.items():
        raiz = decena.rstrip("ao")
        if not t.startswith(raiz):
            continue
        for resto in (t[len(raiz):], t[len(raiz) + 1:]):
            if resto in ORDINALES_SIN_TILDE and ORDINALES_SIN_TILDE[resto] < 10:
                return str(valor + ORDINALES_SIN_TILDE[resto])
    return None


def es_clave_numerica(clave: str) -> bool:
    """¿Es la clave de un artículo numerado («87», «61bis», «22quater»; no «DA4» ni «unico»)? """
    return re.fullmatch(r"\d+(bis|ter|quater|quinquies|sexies|septies|octies|nonies|decies)?\d*",
                        clave) is not None


# --------------------------------------------------------------------------------------
# Las normas de fuentes/es/
# --------------------------------------------------------------------------------------


@dataclass(frozen=True)
class Norma:
    """Una norma de `fuentes/es/` con la sigla con la que se cita en los informes."""

    clave: str          # identificador BOE, sin «BOE-A-»: «1978-31229»
    sigla: str          # sigla corta para las tablas y los módulos: «CE», «LOREG»
    nombre: str         # cómo se llama en prosa
    ruta: Path
    alias: tuple[str, ...]  # cómo la nombra el texto de las demás («de la Constitución»)


def _norma(clave: str, sigla: str, nombre: str, fichero: str, alias: tuple[str, ...]) -> Norma:
    return Norma(clave, sigla, nombre, FUENTES / fichero, alias)


NORMAS: tuple[Norma, ...] = (
    _norma("1978-31229", "CE", "la Constitución", "BOE-A-1978-31229.md",
           ("la Constitución", "la Constitución Española", )),
    _norma("1979-23709", "LOTC", "la Ley Orgánica 2/1979, del Tribunal Constitucional",
           "BOE-A-1979-23709.md",
           ("la Ley Orgánica 2/1979", "la Ley Orgánica del Tribunal Constitucional",
            )),
    _norma("1980-21166", "LOFCA", "la Ley Orgánica 8/1980, de Financiación de las CCAA",
           "BOE-A-1980-21166.md",
           ("la Ley Orgánica 8/1980", "la LOFCA",
            "la Ley Orgánica de Financiación de las Comunidades Autónomas")),
    _norma("1981-10325", "LODP", "la Ley Orgánica 3/1981, del Defensor del Pueblo",
           "BOE-A-1981-10325.md", ("la Ley Orgánica 3/1981",)),
    _norma("1981-12774", "LOAES", "la Ley Orgánica 4/1981, de los estados de alarma, excepción y sitio",
           "BOE-A-1981-12774.md", ("la Ley Orgánica 4/1981",)),
    _norma("1982-5196", "RC", "el Reglamento del Congreso de los Diputados",
           "BOE-A-1982-5196.md",
           ("el Reglamento del Congreso de los Diputados", "el Reglamento del Congreso",
            )),
    _norma("1982-837", "EOMF", "la Ley 50/1981, del Estatuto Orgánico del Ministerio Fiscal",
           "BOE-A-1982-837.md",
           ("la Ley 50/1981", "el Estatuto Orgánico del Ministerio Fiscal")),
    _norma("1983-19946", "LORD", "la Ley Orgánica 9/1983, del derecho de reunión",
           "BOE-A-1983-19946.md", ("la Ley Orgánica 9/1983",)),
    _norma("1985-11672", "LOREG", "la Ley Orgánica 5/1985, del Régimen Electoral General",
           "BOE-A-1985-11672.md",
           ("la Ley Orgánica 5/1985", "la Ley Orgánica del Régimen Electoral General")),
    _norma("1985-12666", "LOPJ", "la Ley Orgánica 6/1985, del Poder Judicial",
           "BOE-A-1985-12666.md",
           ("la Ley Orgánica 6/1985", "la Ley Orgánica del Poder Judicial")),
    _norma("1994-10830", "RS", "el Reglamento del Senado", "BOE-A-1994-10830.md",
           ("el Reglamento del Senado", )),
    _norma("1997-25336", "LG", "la Ley 50/1997, del Gobierno", "BOE-A-1997-25336.md",
           ("la Ley 50/1997", "la Ley del Gobierno")),
    _norma("2004-4214", "TRLHL", "el texto refundido de la Ley Reguladora de las Haciendas Locales",
           "BOE-A-2004-4214.md",
           ("el texto refundido de la Ley Reguladora de las Haciendas Locales",
            "la Ley Reguladora de las Haciendas Locales")),
    _norma("2005-18933", "LODN", "la Ley Orgánica 5/2005, de la Defensa Nacional",
           "BOE-A-2005-18933.md", ("la Ley Orgánica 5/2005",)),
    _norma("2006-20764", "LIRPF", "la Ley 35/2006, del IRPF", "BOE-A-2006-20764.md",
           ("la Ley 35/2006", "la Ley del Impuesto sobre la Renta de las Personas Físicas",
            "la Ley del Impuesto", )),
    _norma("2007-6820", "RIRPF", "el Reglamento del IRPF (RD 439/2007)", "BOE-A-2007-6820.md",
           ("el Reglamento del Impuesto sobre la Renta de las Personas Físicas",
            "el Reglamento del Impuesto", )),
    _norma("2012-5730", "LOEPSF", "la Ley Orgánica 2/2012, de Estabilidad Presupuestaria",
           "BOE-A-2012-5730.md", ("la Ley Orgánica 2/2012",)),
    _norma("2015-10566", "LRJSP", "la Ley 40/2015, de Régimen Jurídico del Sector Público",
           "BOE-A-2015-10566.md",
           ("la Ley 40/2015", "la Ley de Régimen Jurídico del Sector Público")),
)

POR_CLAVE = {n.clave: n for n in NORMAS}

# Nombres de norma que NO están en `fuentes/es/`: una remisión que acabe en uno de ellos se deja
# fuera (no hay texto contra el que comprobarla) en lugar de contarla como interna.
EXTERNAS = (
    r"la Ley Orgánica del Tribunal de Cuentas", r"la Ley Orgánica 2/1982",
    r"el Estatuto de los Trabajadores", r"el texto refundido de la Ley del Estatuto de los Trabajadores",
    r"el texto refundido de la Ley General de la Seguridad Social", r"la Ley General de la Seguridad Social",
    r"el texto refundido de la Ley del Impuesto sobre Sociedades", r"la Ley del Impuesto sobre Sociedades",
    r"el texto refundido de la Ley del Impuesto sobre la Renta de las Personas Físicas",
    r"el texto refundido de la Ley del Impuesto sobre la Renta de no Residentes",
    r"la Ley del Impuesto sobre la Renta de no Residentes",
    r"el texto refundido de la Ley del Impuesto sobre Transmisiones Patrimoniales",
    r"la Ley General Tributaria", r"la Ley 58/2003", r"la Ley Concursal",
    r"la Ley de Enjuiciamiento Civil", r"la Ley de Enjuiciamiento Criminal",
    r"la Ley del Impuesto sobre el Valor Añadido",
    r"la Ley 37/1992", r"la Ley de la Jurisdicción Contencioso-Administrativa",
    r"la Ley 47/2003", r"la Ley General Presupuestaria",
    r"el Código Civil", r"el Código Penal", r"la Ley Hipotecaria", r"la Ley de Sociedades de Capital",
    r"el texto refundido de la Ley de Sociedades de Capital", r"la Ley de Contratos del Sector Público",
    r"la Ley 9/2017", r"la Ley 39/2015", r"el Reglamento de Organización",
    r"la Ley Orgánica 1/2002", r"la Ley Orgánica 1/1982", r"la Ley 1/2000",
    r"el Reglamento \(UE\)", r"el Reglamento \(CE\)", r"la Directiva", r"el Tratado",
    r"la Ley Orgánica 3/2018", r"la Ley 19/2013", r"la Ley 39/2015, de 1 de octubre",
)


# --------------------------------------------------------------------------------------
# Lectura de la norma
# --------------------------------------------------------------------------------------

RE_TITULO = re.compile(r"^## «?T[ÍI]TULO (PRELIMINAR|[IVX]+(?: BIS)?)")
RE_CAPITULO = re.compile(r"^### CAP[ÍI]TULO ([\w]+)")
RE_SECCION = re.compile(r"^#### \*?Secci[óo]n (\d+)")
RE_ARTICULO = re.compile(r"^###### «?Art[íi]culos? (.+?)\*?\*?$")
RE_DISPOSICION = re.compile(
    r"^###### «?Disposici[óo]n (adicional|transitoria|derogatoria|final)\b(.*)$", re.I)
RE_BLOQUE_DISP = re.compile(r"^### DISPOSICI[ÓO]N(?:ES)? (ADICIONAL|TRANSITORIA|DEROGATORIA|FINAL)"
                            r"(?:ES)?\b", re.I)
BLOQUE_A_TIPO = {"adicional": "DA", "transitoria": "DT", "derogatoria": "DD", "final": "DF"}
RE_ORDINAL_SUELTO = re.compile(r"^###### (primera|segunda|tercera|cuarta|quinta|sexta|séptima|"
                               r"octava|novena|décima|única)\b\.?", re.I)
RE_APARTADO = re.compile(r"^(\d+)\\?\.\s")
RE_APARTADO_PALABRA = re.compile(
    r"^(Uno|Dos|Tres|Cuatro|Cinco|Seis|Siete|Ocho|Nueve|Diez|Once|Doce|Trece|Catorce|Quince|"
    r"Dieciséis|Diecisiete|Dieciocho|Diecinueve|Veinte)\\?\.\s")
RE_LETRA = re.compile(r"^([a-z])\)\s*(bis\b)?\s*\.?\s*")
RE_NUMERO_LETRA = re.compile(r"^(\d+)\.[ºª]\s")
RE_ROMANO = re.compile(r"^([ivx]+)\)\s")
RE_NOTA = re.compile(r"^>")
# El BOE separa sílabas al justificar con guiones blandos: «artícu­lo» es «artículo».
INVISIBLES = re.compile("[\u00ad\u200b\u200c\u200d\ufeff]")
# El BOE marca con negrita lo que quedó sin texto: «**(Suprimido)**», «**(Derogada).**»,
# «**(Derogado)**.» y «**(Sin contenido)**».
RE_MARCA_DEROGADO = re.compile(
    r"\*\*\((suprimid[oa]s?|derogad[oa]s?|anulad[oa]s?|sin contenido)\)\.?\*\*\.?", re.I)

PALABRA_APARTADO = {"uno": "1", "dos": "2", "tres": "3", "cuatro": "4", "cinco": "5", "seis": "6",
                    "siete": "7", "ocho": "8", "nueve": "9", "diez": "10", "once": "11",
                    "doce": "12", "trece": "13", "catorce": "14", "quince": "15", "dieciséis": "16",
                    "diecisiete": "17", "dieciocho": "18", "diecinueve": "19", "veinte": "20"}


@dataclass
class Letra:
    """Una letra (`a)`) de un apartado, con sus números (`1.ª`) si los tiene."""

    letra: str
    lineas: list[str] = field(default_factory=list)
    numeros: dict[str, list[str]] = field(default_factory=dict)
    sin_contenido: bool = False

    @property
    def texto(self) -> str:
        return "\n".join(self.lineas).strip()


@dataclass
class Apartado:
    r"""Un apartado numerado (en el Markdown, `1\.`) de un artículo. La clave vacía es el cuerpo
    sin apartados numerados."""

    numero: str
    lineas: list[str] = field(default_factory=list)
    letras: dict[str, Letra] = field(default_factory=dict)
    orden: list[str] = field(default_factory=list)      # letras en el orden del texto, con repes
    sin_contenido: bool = False

    @property
    def texto(self) -> str:
        partes = list(self.lineas)
        for letra in self.letras.values():
            partes.append(letra.texto)
        return "\n".join(p for p in partes if p).strip()


# «Disposición final primera. Modificación del texto refundido de la Ley del IRPF…»: el título ya
# dice que lo que sigue es la reforma de otra norma.
RE_ROTULO_REFORMA = re.compile(r"\bmodificaci[oó]n de|\bmodifica(?:n)? (?:el|la|los|las|un)\b|"
                               r"\bderoga(?:cion)? ")
RE_REFORMA = re.compile(r"\b(queda redactad|quedan redactad|se modific|se aniad|se anad|"
                        r"con la siguiente redaccion|en los siguientes terminos|quedan derogad|"
                        r"se deroga|se suprimen)", re.I)


@dataclass
class Precepto:
    """Un artículo o una disposición, con su estructura de apartados y letras."""

    clave: str
    tipo: str                       # "articulo" | "DA" | "DT" | "DD" | "DF"
    rotulo: str                     # el encabezado tal cual, para los informes
    titulo: str | None = None
    capitulo: int | None = None
    seccion: int | None = None
    apartados: dict[str, Apartado] = field(default_factory=dict)
    orden: list[str] = field(default_factory=list)      # apartados en el orden del texto, con repes
    notas: list[str] = field(default_factory=list)
    sin_contenido: bool = False
    rango_hasta: str | None = None  # «Artículo 279 a 291»: el encabezado cubre una serie

    @property
    def texto(self) -> str:
        return "\n".join(a.texto for a in self.apartados.values() if a.texto).strip()

    @property
    def reforma(self) -> bool:
        """¿Es una disposición que reforma otra norma («El apartado 1 del artículo 166 queda
        redactado como sigue»)? Entonces sus remisiones no hablan de esta ley, sino de la
        reformada, y no se auditan: el destino no está en `fuentes/es/`."""
        if self.tipo == "articulo":
            return False
        if RE_ROTULO_REFORMA.search(sin_tilde(self.rotulo.lower())):
            return True
        return bool(RE_REFORMA.search(sin_tilde(self.texto.lower())))

    def unidades(self) -> list[tuple[str, str]]:
        """Pares (ubicación dentro del precepto, texto) sobre los que buscar remisiones.

        La ubicación es `""` (cuerpo del artículo sin apartados), `"2"` (apartado 2), `"2.a"`
        (letra a) del apartado 2) o `"a"` (letra de un artículo sin apartados numerados).
        """
        salida: list[tuple[str, str]] = []
        for numero, apartado in self.apartados.items():
            if apartado.lineas:
                salida.append((numero, "\n".join(apartado.lineas)))
            for letra in apartado.letras.values():
                total = "\n".join([*letra.lineas, *[t for v in letra.numeros.values() for t in v]])
                ubicacion = f"{numero}.{letra.letra}" if numero else letra.letra
                if total:
                    salida.append((ubicacion, total))
        return salida


def _clave_articulo(encabezado: str) -> tuple[str, str | None]:
    """«veintitrés.» → ("23", None); «279 a 291.» → ("279", "291"); «61 bis. X» → ("61bis", None)."""
    limpio = encabezado.strip().rstrip("*").strip().rstrip(".")
    m = re.match(r"(.+?)\s+a\s+(.+)$", limpio)
    if m:
        desde = numero_de(m.group(1).split(".")[0])
        hasta = numero_de(m.group(2).split(".")[0])
        if es_clave_numerica(desde) and es_clave_numerica(hasta):
            return desde, hasta
    return numero_de(limpio.split(".")[0]), None


def leer(ruta: Path) -> list[Precepto]:
    """Preceptos de la norma, con apartados, letras y notas del BOE separadas."""
    preceptos: list[Precepto] = []
    actual: Precepto | None = None
    apartado: Apartado | None = None
    letra: Letra | None = None
    numero_letra: str | None = None
    titulo = capitulo = seccion = None
    tipo_bloque: str | None = None
    for linea in ruta.read_text(encoding="utf-8").splitlines():
        linea = INVISIBLES.sub("", linea)
        if m := RE_TITULO.match(linea):
            titulo = "preliminar" if m.group(1) == "PRELIMINAR" else m.group(1)
            capitulo = seccion = None
            actual = None
            continue
        if m := RE_CAPITULO.match(linea):
            capitulo = norma.CAPITULOS.get(m.group(1)) or norma.romano_a_int(m.group(1))
            seccion, actual = None, None
            continue
        if m := RE_SECCION.match(linea):
            seccion, actual = int(m.group(1)), None
            continue
        if m := RE_BLOQUE_DISP.match(linea):
            tipo_bloque = BLOQUE_A_TIPO[m.group(1).lower()]
            actual = None
            continue
        if m := RE_ARTICULO.match(linea):
            clave, hasta = _clave_articulo(m.group(1))
            actual = Precepto(clave, "articulo", m.group(1).strip(), titulo, capitulo, seccion,
                              rango_hasta=hasta)
            preceptos.append(actual)
            apartado = letra = numero_letra = None
            continue
        if m := RE_DISPOSICION.match(linea):
            tipo = norma.TIPOS_DISP[m.group(1).lower()]
            crudo = m.group(2).split(".")[0].strip()
            ordinal = "" if crudo.lower() == "única" else ordinal_de(crudo)
            if ordinal is None:
                raise SystemExit(f"Error: no se entiende el ordinal de «{linea.strip()}»")
            actual = Precepto(f"{tipo}{ordinal}", tipo, linea[len("###### "):].strip(), None, None, None)
            preceptos.append(actual)
            apartado = letra = numero_letra = None
            continue
        if m := RE_ORDINAL_SUELTO.match(linea):
            if tipo_bloque is not None:
                ordinal = "" if m.group(1).lower() == "única" else ordinal_de(m.group(1))
                if ordinal is None:
                    raise SystemExit(f"Error: no se entiende el ordinal de «{linea.strip()}»")
                actual = Precepto(f"{tipo_bloque}{ordinal}", tipo_bloque, linea[len("###### "):].strip())
                preceptos.append(actual)
                apartado = letra = numero_letra = None
                continue
        if linea.startswith("#") and not linea.startswith("#######"):
            if actual is None:
                continue
        if actual is None:
            continue
        if RE_NOTA.match(linea):
            actual.notas.append(linea)
            continue
        if m := RE_APARTADO.match(linea):
            apartado = Apartado(m.group(1))
            actual.apartados[m.group(1)] = apartado
            actual.orden.append(m.group(1))
            letra = numero_letra = None
            apartado.lineas.append(linea[m.end():])
            continue
        if m := RE_APARTADO_PALABRA.match(linea):
            apartado = Apartado(PALABRA_APARTADO[m.group(1).lower()])
            actual.apartados[apartado.numero] = apartado
            actual.orden.append(apartado.numero)
            letra = numero_letra = None
            apartado.lineas.append(linea[m.end():])
            continue
        if m := RE_LETRA.match(linea):
            if apartado is None:
                apartado = Apartado("")
                actual.apartados[""] = apartado
            letra = Letra(m.group(1) + (m.group(2) or ""))
            apartado.letras[letra.letra] = letra
            apartado.orden.append(letra.letra)
            numero_letra = None
            letra.lineas.append(linea[m.end():])
            continue
        if m := RE_NUMERO_LETRA.match(linea):
            if letra is None:
                if apartado is None:
                    apartado = Apartado("")
                    actual.apartados[""] = apartado
                letra = Letra("")
                apartado.letras[""] = letra
            numero_letra = m.group(1)
            letra.numeros[numero_letra] = [linea[m.end():]]
            continue
        if m := RE_ROMANO.match(linea):
            if letra is not None and numero_letra is not None:
                letra.numeros[numero_letra].append(linea[m.end():])
                continue
            if letra is not None:
                letra.lineas.append(linea[m.end():])
                continue
        if apartado is None:
            apartado = Apartado("")
            actual.apartados[""] = apartado
        if numero_letra is not None and letra is not None:
            letra.numeros[numero_letra].append(linea)
        elif letra is not None:
            letra.lineas.append(linea)
        else:
            apartado.lineas.append(linea)
    for precepto in preceptos:
        _marcar_sin_contenido(precepto)
    return preceptos


def _marcar_sin_contenido(precepto: Precepto) -> None:
    """Marca los preceptos, apartados y letras que el BOE rotula como suprimidos o derogados."""
    texto = precepto.texto
    if RE_MARCA_DEROGADO.fullmatch(texto.strip().rstrip(".")):
        precepto.sin_contenido = True
    for apartado in precepto.apartados.values():
        cuerpo = "\n".join(apartado.lineas).strip()
        if cuerpo and RE_MARCA_DEROGADO.fullmatch(cuerpo.rstrip(".")):
            apartado.sin_contenido = True
        for letra in apartado.letras.values():
            if RE_MARCA_DEROGADO.fullmatch(letra.texto.strip().rstrip(".")):
                letra.sin_contenido = True


# --------------------------------------------------------------------------------------
# Remisiones
# --------------------------------------------------------------------------------------

# Las palabras con las que el BOE escribe un número en letras («artículo ciento dieciséis»).
# Las alternativas van de la más larga a la más corta: «veintiuno» antes que «veinte» y «uno»
# antes que «un», o el motor se queda con el trozo corto y parte la palabra («veinte»+«iuno»).
def _alternativas(*palabras: str) -> str:
    return "|".join(sorted(palabras, key=len, reverse=True))


P_UNIDAD = _alternativas("un", "uno", "una", "dos", "tres", "cuatro", "cinco", "seis", "siete",
                         "ocho", "nueve")
P_DECENA = _alternativas("diez", "once", "doce", "trece", "catorce", "quince", "dieciseis",
                         "diecisiete", "dieciocho", "diecinueve", "veinte", "veintiuno",
                         "veintidos", "veintitres", "veinticuatro", "veinticinco", "veintiseis",
                         "veintisiete", "veintiocho", "veintinueve", "treinta", "cuarenta",
                         "cincuenta", "sesenta", "setenta", "ochenta", "noventa")
P_CENTENA = _alternativas("cien", "ciento", "doscientos", "doscientas", "trescientos",
                          "trescientas", "cuatrocientos", "cuatrocientas", "quinientos",
                          "quinientas", "seiscientos", "seiscientas", "setecientos", "setecientas",
                          "ochocientos", "ochocientas", "novecientos", "novecientas")
# Un número escrito con letras: «veintitrés», «cincuenta y tres», «ciento sesenta y uno». La «y»
# solo une decena con unidad, que es lo que distingue «cincuenta y tres» (53) de «diez y once»
# (los artículos 10 y 11).
NUM_PAL = (rf"(?:(?:{P_CENTENA})\s+)?(?:(?:{P_DECENA})(?:\s+y\s+(?:{P_UNIDAD}))?"
           rf"|(?:{P_UNIDAD}))")
# Un número de artículo o apartado: cifras o letras, con el adjetivo («116», «61 bis»).
NUM = rf"(?:\d{{1,3}}(?:\s(?:bis|ter|quater|quinquies|sexies|septies|octies|nonies))?|{NUM_PAL})"
# Una enumeración de números: «23», «23 y 24», «23, 24 y 25», «23 a 27».
SEPARADOR = r"(?:,|y|e|a|hasta)"
LISTA_NUMS = rf"{NUM}(?:\s*{SEPARADOR}\s*{NUM})*"

RE_MAS_LETRAS = re.compile(r"(?:\s*,\s*|\s+y\s+)([a-z])\)")
RE_NUM_ART = re.compile(rf"(?:\d{{1,3}}(?:\s(?:bis|ter|quater|quinquies|sexies|septies|octies|nonies))?)")
RE_LETRA_MENCION = re.compile(r"\bletras?\s+([a-z])(?![a-z])(?:\))?")
RE_DISP_MENCION = re.compile(
    r"\bdisposicion(?:es)?\s+(adicional|transitoria|derogatoria|final)(?:es)?\s+"
    r"(\d{1,2}|[a-z]+(?:\s+[a-z]+)?)\b")
RE_ART_MENCION = re.compile(rf"\b(?:articulos?|arts?\.)\s+({LISTA_NUMS})")
RE_AP_MENCION = re.compile(rf"\bapartados?\s+({LISTA_NUMS})")
RE_AP_DEL_ART = re.compile(rf"\bapartados?\s+({LISTA_NUMS})\s*(?:[a-z]\))?\s+(?:del|de el)\s+"
                           rf"(?:articulo|art\.)?\s*({LISTA_NUMS})")
# El «artículo» puede ir detrás sin la palabra: «los apartados uno y dos del ciento treinta y ocho».
RE_AP_DEL_NUM = re.compile(rf"\bapartados?\s+({LISTA_NUMS})\s+(?:del|de el)\s+({NUM})\b")
RE_LETRA_DE_AP = re.compile(rf"\bletras?\s+([a-z])(?![a-z])[)]?\s+(?:del|de el)\s+apartado\s+({NUM})")
RE_LETRA_AP_ART = re.compile(
    rf"\bletras?\s+((?:[a-z](?![a-z])[)]?(?:\s*(?:,|y|e|o|u)\s+(?=[a-z](?![a-z])\)))?)+)"
    rf"(?:\s*(?:del|de el)\s+apartado\s+({LISTA_NUMS}))?"
    rf"(?:\s+(?:del|de el)\s+(?:articulo|art\.)\s+({LISTA_NUMS})(?:\s*\.\s*(\d+))?)?")
RE_AP_ANTERIOR = re.compile(r"\b(?:el|los|la|las)\s+(apartados?|parrafos?|articulos?)\s+"
                            r"(anterior(?:es)?|precedente(?:s)?|siguiente(?:s)?)")
RE_ESTE = re.compile(r"\b(este|esta|el presente|la presente)\s+(articulo|ley|ley organica|"
                     r"reglamento|disposicion|texto refundido|apartado|parrafo)\b")
RE_PRESENTE_LEY = re.compile(r"\b(la presente|esta|la actual|la misma)\s+(ley|ley organica|"
                             r"norma|disposicion|reglamento|orden)\b")

RE_LEY_NUMERO = re.compile(r"\b(?:ley organica|ley|real decreto legislativo|real decreto)\s+"
                           r"\d+/\d{4}")


def _frases() -> list[tuple[str, Norma | bool]]:
    """Cada nombre de norma, del más largo al más corto, con su destino (`None` = de fuera).

    El orden importa: «el texto refundido de la Ley del Impuesto sobre la Renta de las Personas
    Físicas» (de 2004, fuera de `fuentes/`) contiene «la Ley del Impuesto sobre la Renta de las
    Personas Físicas» (la de 2006, que sí está). Gana la más larga, que es la que estaba escrita.
    """
    frases: list[tuple[str, Norma | bool]] = []
    for n in NORMAS:
        for alias in n.alias:
            frases.append((alias, n))
    for externa in EXTERNAS:
        frases.append((externa, False))
    return sorted(frases, key=lambda par: -len(par[0]))


FRASES = _frases()
# Si la coletilla nombra una norma («de la Ley de Arrendamientos Urbanos») y no ha casado con
# ninguna de `fuentes/es/`, es una remisión a una norma que no tenemos.
RE_NORMA_GENERICA = re.compile(r"\b(ley|real decreto|decreto legislativo|reglamento|codigo|estatuto|"
                               r"texto refundido|directiva|convenio|tratado|orden|circular|"
                               r"instruccion)\b")


def _norma_citada(trozo: str, actual: Norma) -> Norma | None | bool:
    """Norma a la que se refiere una coletilla como «de la Ley Orgánica 5/1985».

    Devuelve la `Norma` si está en `fuentes/es/`, `actual` si la coletilla es «de esta Ley» (o el
    nombre de la propia norma), `False` si nombra una norma de fuera y `None` si no dice nada.
    """
    for frase, n in FRASES:
        if frase in trozo:
            return n
    llano = sin_tilde(trozo.lower())
    if RE_PRESENTE_LEY.search(llano) or RE_ESTE.search(llano):
        return actual
    if RE_LEY_NUMERO.search(llano) or RE_NORMA_GENERICA.search(llano):
        return False
    return None


@dataclass
class Remision:
    """Una remisión encontrada en el texto, ya resuelta contra la estructura de su destino."""

    norma: Norma
    ubicacion: str          # «23.4»: precepto y, si lo hay, apartado y letra donde está
    mencion: str            # el texto de la remisión, tal cual
    destino: str            # «LOREG 23.4», «CE 87.1», «LIRPF 20» (o «?» si no se resuelve)
    tipo: str               # ver TIPOS
    extracto: str           # contexto, para triar sin abrir el fichero


TIPOS = (
    "resuelve",              # la remisión apunta a algo que existe y está en vigor
    "precepto_inexistente",  # el artículo o la disposición citada no existe
    "apartado_inexistente",  # el artículo existe, el apartado no
    "letra_inexistente",     # el apartado existe, la letra no
    "derogado",              # el destino existe pero está derogado, suprimido o sin contenido
    "ambigua",               # no se puede decidir a qué norma apunta
    "externa",               # apunta a una norma que no está en fuentes/: no se comprueba
)


def _numeros(trozo: str) -> list[str]:
    """Los números de una enumeración: «23 y 24» → ["23", "24"]; «23 a 27» → ["23", …, "27"].

    Se buscan los números uno a uno con la gramática de `NUM` en vez de partir por comas, porque
    la «y» unas veces separa («diez y once») y otras suma («cincuenta y tres»).
    """
    plano = re.sub(r"\s+", " ", sin_tilde(trozo.strip()).lower())
    trozos = [(m.start(), m.end(), m.group(0)) for m in re.finditer(NUM, plano)]
    salida: list[str] = []
    for i, (_, fin, crudo) in enumerate(trozos):
        clave = numero_de(crudo)
        if i + 1 < len(trozos):
            siguiente_ini, _, siguiente_crudo = trozos[i + 1]
            entre = plano[fin:siguiente_ini]
            if re.fullmatch(r"\s*(?:a|hasta)\s*", entre):
                hasta = numero_de(siguiente_crudo)
                if clave.isdigit() and hasta.isdigit() and int(clave) <= int(hasta) <= int(clave) + 60:
                    salida.extend(str(n) for n in range(int(clave), int(hasta) + 1))
                    trozos[i + 1] = (siguiente_ini, trozos[i + 1][1], "")
                    continue
        if crudo and clave:
            salida.append(clave)
    return [n for n in salida if n]


def indice(preceptos: list[Precepto]) -> dict[str, Precepto]:
    """Índice por clave. Los encabezados de rango («Artículo 279 a 291.») no pisan al artículo 279."""
    indice: dict[str, Precepto] = {}
    for p in preceptos:
        previo = indice.get(p.clave)
        if previo is None or (previo.rango_hasta and not p.rango_hasta):
            indice[p.clave] = p
    # «Artículos 54 a 57.» es un solo encabezado que cubre los cuatro: cada uno existe (vacío).
    for p in preceptos:
        if not p.rango_hasta or not p.clave.isdigit() or not p.rango_hasta.isdigit():
            continue
        for numero in range(int(p.clave), int(p.rango_hasta) + 1):
            indice.setdefault(str(numero), p)
    return indice


def existe_articulo(corpus: dict[str, Precepto], clave: str) -> Precepto | None:
    """El precepto con esa clave, admitiendo «56 bis» por «56 bis 1» (Reglamento del Senado)."""
    if clave in corpus:
        return corpus[clave]
    for candidato in (clave + "1", clave + "2"):
        if candidato in corpus:
            return corpus[candidato]
    return None


def _ubicacion(precepto: Precepto, unidad: str) -> str:
    return f"{precepto.clave}.{unidad}" if unidad else precepto.clave


def _extracto(texto: str, desde: int, hasta: int, ancho: int = 90) -> str:
    ini, fin = max(0, desde - ancho), min(len(texto), hasta + ancho)
    trozo = re.sub(r"\s+", " ", texto[ini:fin]).strip()
    return ("…" if ini else "") + trozo + ("…" if fin < len(texto) else "")


def _destino(norma_destino: Norma, clave: str, apartado: str | None = None,
             letra: str | None = None) -> str:
    partes = f"{norma_destino.sigla} {clave}"
    if apartado:
        partes += f".{apartado}"
    if letra:
        partes += f".{letra}"
    return partes


RE_ART_PUNTO = re.compile(r"\b(?:articulos?|arts?\.)\s+(\d{1,3})\s*\.\s*(\d{1,2})(?!\d)"
                            r"(?:\s*\.\s*([a-z])(?![a-z])\)?)?")


@dataclass
class _Mencion:
    """Una mención cruda encontrada en el texto, antes de resolverla."""

    desde: int
    hasta: int
    clase: str                       # articulo | apartado | letra | disp | anterior
    numeros: list[str] = field(default_factory=list)
    letra: str | None = None
    tipo_disp: str | None = None     # DA | DT | DD | DF
    ordinal_disp: str | None = None
    articulo: str | None = None      # artículo del que se predica el apartado
    relativo: str | None = None      # anterior | siguiente


def _menciones(plano: str) -> list[_Mencion]:
    """Todas las menciones de la unidad de texto, sin las que quedan dentro de otra mayor."""
    crudas: list[_Mencion] = []
    # «artículo 114.2»
    for m in RE_ART_PUNTO.finditer(plano):
        crudas.append(_Mencion(m.start(), m.end(), "articulo_punto",
                               [m.group(1), m.group(2)], letra=m.group(3)))
    # «letra a) del apartado 2 del artículo 5», y «letras a), b) y c)»
    for m in RE_LETRA_AP_ART.finditer(plano):
        apar = _numeros(m.group(2)) if m.group(2) else []
        art = _numeros(m.group(3)) if m.group(3) else []
        if m.group(4):
            apar = [m.group(4)]
        letras = re.findall(r"([a-z])(?![a-z])(?=\))", m.group(1))[:10] or [m.group(1)[0]]
        for letra in letras:
            crudas.append(_Mencion(m.start(), m.end(), "letra", apar, letra=letra,
                                   articulo=art[0] if art else None))
    # «apartado 2 del artículo 5»
    for m in RE_AP_DEL_ART.finditer(plano):
        crudas.append(_Mencion(m.start(), m.end(), "apartado", _numeros(m.group(1)),
                               articulo=_numeros(m.group(2))[0]))
    # «los apartados 1 y 2»
    for m in RE_AP_MENCION.finditer(plano):
        crudas.append(_Mencion(m.start(), m.end(), "apartado", _numeros(m.group(1))))
    # «los artículos 5 y 6»
    for m in RE_ART_MENCION.finditer(plano):
        numeros = _numeros(m.group(1))
        crudas.append(_Mencion(m.start(), m.end(), "articulo", numeros))
    # «la disposición adicional cuarta»
    for m in RE_DISP_MENCION.finditer(plano):
        tipo = {"adicional": "DA", "transitoria": "DT", "derogatoria": "DD", "final": "DF"}[
            m.group(1)]
        ordinal = "" if m.group(2) in ("unica",) else ordinal_de(m.group(2))
        if ordinal is None:
            continue
        crudas.append(_Mencion(m.start(), m.end(), "disp", tipo_disp=tipo, ordinal_disp=ordinal))
    # «el apartado anterior», «el artículo siguiente»
    for m in RE_AP_ANTERIOR.finditer(plano):
        clase = {"apartado": "apartado", "apartados": "apartado", "parrafo": "parrafo",
                 "parrafos": "parrafo", "articulo": "articulo",
                 "articulos": "articulo"}.get(m.group(1), "otro")
        if clase == "otro":
            continue
        relativo = "anterior" if m.group(2).startswith(("anterior", "precedente")) else "siguiente"
        crudas.append(_Mencion(m.start(), m.end(), "anterior", relativo=relativo))
        crudas[-1].tipo_disp = clase
    # «arts. 17 y 18, apartados 2 y 3»: el apartado va del último artículo citado, no del artículo
    # en el que está escrita la remisión.
    articulos = [m for m in crudas if m.clase in ("articulo", "articulo_punto") and m.numeros]
    for mencion in crudas:
        if mencion.clase != "apartado" or mencion.numeros is None:
            continue
        continuacion = plano[mencion.hasta:mencion.hasta + 48]
        if re.search(r"de[l]?\s+(?:el\s+)?(?:articulo|apartado)\s+(?:anterior|siguiente)",
                     continuacion[:45]):
            mencion.clase = "ignorar"
            continue
        if re.match(r"[\s.,;)]*(?:[a-z]\)\s*)?de\s+(?:la|el)\s+disposicion", continuacion):
            mencion.clase = "ignorar"
            continue
        if mencion.articulo or not mencion.numeros:
            continue
        for articulo in reversed(articulos):
            entre = plano[articulo.hasta:mencion.desde]
            if not 0 <= mencion.desde - articulo.hasta <= 60:
                continue
            # entre los dos puede haber más apartados del mismo artículo («arts. 17, apartado 2, y
            # 18, apartados 2 y 3»), pero no el final de la frase.
            if re.fullmatch(r"[\s,;:()y]*|.*\bapartados?\b[\d\s,y]*", entre, re.S) and "." not in entre:
                mencion.articulo = articulo.numeros[-1]
                break
    # «la letra c) del artículo anterior»: el artículo es el de al lado.
    for mencion in crudas:
        if mencion.clase != "letra" or mencion.articulo or mencion.numeros:
            continue
        sigue = plano[mencion.hasta:mencion.hasta + 40]
        if re.search(r"de[l]?\s+(?:el\s+)?articulo\s+(anterior|siguiente)", sigue[:45]):
            mencion.clase = "letra_relativa"
            mencion.articulo = sigue  # se resuelve al vuelo en `_resolver`
    # «apartado 2 de dicho artículo»: el artículo es el último citado en la misma unidad.
    ultimo_articulo = None
    for mencion in sorted(crudas, key=lambda m: m.desde):
        if mencion.clase in ("articulo", "articulo_punto") and mencion.numeros:
            ultimo_articulo = mencion.numeros[-1]
        elif mencion.clase in ("apartado", "letra") and not mencion.articulo and ultimo_articulo:
            sigue = plano[mencion.hasta:mencion.hasta + 40]
            if re.match(r"[\s.,;)]*de\s+(?:dicho|este|el\s+mismo|aquel)\s+articulo", sigue):
                mencion.articulo = ultimo_articulo
    # El artículo puede estar detrás de la lista: «del apartado cuatro y el apartado cinco del
    # artículo dieciocho». Se toma el del apartado que sí lo lleva.
    con_articulo = [m for m in crudas if m.clase in ("apartado", "letra") and m.articulo]
    for mencion in crudas:
        if mencion.clase != "apartado" or mencion.articulo:
            continue
        for otro in con_articulo:
            if 0 <= otro.desde - mencion.hasta <= 60 and otro is not mencion:
                if "." not in plano[mencion.hasta:otro.desde]:
                    mencion.articulo = otro.articulo
                    break
    # Fuera las menciones contenidas en otra: «apartado 2» dentro de «letra a) del apartado 2».
    crudas.sort(key=lambda x: (x.desde, -(x.hasta - x.desde)))
    elegidas: list[_Mencion] = []
    for c in crudas:
        if any(o.desde <= c.desde and c.hasta <= o.hasta and o is not c and
               (o.hasta - o.desde) > (c.hasta - c.desde) for o in elegidas):
            continue
        elegidas.append(c)
    return elegidas


FIN_SINTAGMA = re.compile(r"[;.\n]|,\s+(?:que|y|con|en|a los|salvo|excepto|sin|segun|por)\b")
# En la ventana ancha solo corta el final de la frase: un punto seguido de mayúscula.
FIN_LARGO = re.compile(r"[;\n]|\.\s+(?:[A-ZÁÉÍÓÚ]|«)")


def _coletilla(texto: str, plano: str, fin: int, largo: int = 150) -> str:
    """Lo que sigue a la mención y la califica: «de la Ley Orgánica 5/1985», «de esta Ley».

    Se corta con el texto sin tildes (las pautas están escritas así) pero se devuelve el original:
    «la Constitución» nombra la norma; «la constitución definitiva» de una mesa, no.
    """
    trozo = plano[fin:fin + largo].lstrip(" .·,;)ºª")
    ini = fin + len(plano[fin:fin + largo]) - len(trozo)
    corte = FIN_SINTAGMA.split(trozo, maxsplit=1)[0]
    return texto[ini:ini + len(corte)]


def _apartado_actual(unidad: str) -> str:
    """El apartado en el que está escrita la remisión: «2.a» → "2"; «a» o "" → "" (el artículo)."""
    if not unidad:
        return ""
    if unidad.isdigit():
        return unidad
    return unidad.split(".")[0]


def _coletilla_larga(texto: str, plano: str, fin: int, largo: int = 300) -> str:
    """La coletilla sin cortar en los puntos de las citas («159.1»), para el segundo intento."""
    trozo = plano[fin:fin + largo].lstrip(" .·,;)ºª")
    ini = fin + len(plano[fin:fin + largo]) - len(trozo)
    corte = FIN_LARGO.split(trozo, maxsplit=1)[0]
    return texto[ini:ini + len(corte)]


def _resolver(norma_actual: Norma, precepto: Precepto, unidad: str, mencion: _Mencion,
              destino: Norma, corpus: dict[str, Precepto]) -> tuple[str, str]:
    """(tipo, destino textual) de una mención ya atribuida a una norma."""
    if mencion.clase == "disp":
        clave = f"{mencion.tipo_disp}{mencion.ordinal_disp}"
        destino_txt = _destino(destino, clave)
        hallado = corpus.get(clave)
        if hallado is None:
            # «la disposición adicional primera» cuando la norma solo tiene una DA sin ordinal.
            hallado = corpus.get(mencion.tipo_disp)
            clave = mencion.tipo_disp
            destino_txt = _destino(destino, clave)
        if hallado is None:
            return "precepto_inexistente", destino_txt
        if hallado.sin_contenido:
            return "derogado", destino_txt
        return "resuelve", destino_txt

    if mencion.clase == "letra_relativa":
        if not precepto.clave.isdigit() or "anterior" not in (mencion.articulo or ""):
            return "resuelve", _destino(destino, precepto.clave)
        vecino = str(int(precepto.clave) - 1)
        mencion.articulo = vecino
        mencion.clase = "letra"
        return _resolver(norma_actual, precepto, unidad, mencion, destino, corpus)

    if mencion.clase in ("apartado", "letra"):
        clave_art = mencion.articulo or precepto.clave
        articulo = existe_articulo(corpus, clave_art)
        if articulo is None:
            return "precepto_inexistente", _destino(destino, clave_art)
        if articulo.sin_contenido:
            return "derogado", _destino(destino, clave_art)
        if mencion.clase == "apartado":
            for apartado in mencion.numeros:
                if apartado not in articulo.apartados:
                    return "apartado_inexistente", _destino(destino, clave_art, apartado)
                if articulo.apartados[apartado].sin_contenido:
                    return "derogado", _destino(destino, clave_art, apartado)
            return "resuelve", _destino(destino, clave_art, mencion.numeros[-1])
        # Letras: `apartado` es el apartado del que cuelgan, "" si cuelgan del artículo.
        if mencion.numeros:
            apartado = mencion.numeros[-1]
        elif mencion.articulo:
            apartado = ""
        else:
            apartado = _apartado_actual(unidad)
        if apartado not in articulo.apartados:
            return "apartado_inexistente", _destino(destino, clave_art, apartado or None,
                                                    mencion.letra)
        if articulo.apartados[apartado].sin_contenido:
            return "derogado", _destino(destino, clave_art, apartado)
        letras = articulo.apartados[apartado].letras
        if mencion.letra not in letras and not mencion.numeros:
            # «la letra a) del artículo 17» sin decir el apartado: si la letra está en uno de los
            # apartados del artículo, la remisión se entiende aunque no lo concrete.
            for otro in articulo.apartados.values():
                if mencion.letra in otro.letras:
                    letras, apartado = otro.letras, otro.numero
                    break
        if mencion.letra not in letras:
            return "letra_inexistente", _destino(destino, clave_art, apartado or None,
                                                 mencion.letra)
        if letras[mencion.letra].sin_contenido:
            return "derogado", _destino(destino, clave_art, apartado or None, mencion.letra)
        return "resuelve", _destino(destino, clave_art, apartado or None, mencion.letra)

    if mencion.clase == "anterior":
        if mencion.tipo_disp == "parrafo":
            return "resuelve", _destino(destino, precepto.clave)
        if mencion.tipo_disp == "apartado":
            actual = unidad.split(".")[0] if unidad else ""
            if not actual.isdigit() or actual == "1":
                # En el apartado 1 «el apartado anterior» no puede ser el 0: remite a un párrafo
                # de la introducción del artículo, que este extractor no numera.
                return "resuelve", _destino(destino, precepto.clave)
            vecino = str(int(actual) - 1) if mencion.relativo == "anterior" else str(int(actual) + 1)
            destino_txt = _destino(destino, precepto.clave, vecino)
            if vecino in precepto.apartados:
                return "resuelve", destino_txt
            return "apartado_inexistente", destino_txt
        # «el artículo anterior» / «el artículo siguiente»
        claves = sorted(k for k in corpus if es_clave_numerica(k) and k.isdigit())
        if not precepto.clave.isdigit() or not claves:
            return "resuelve", _destino(destino, precepto.clave)
        vecino = str(int(precepto.clave) - 1) if mencion.relativo == "anterior" else str(
            int(precepto.clave) + 1)
        destino_txt = _destino(destino, vecino)
        if vecino not in corpus:
            return "precepto_inexistente", destino_txt
        if corpus[vecino].sin_contenido:
            return "derogado", destino_txt
        return "resuelve", destino_txt

    # Artículos, con o sin apartado pegado («artículo 114.2»).
    numeros = list(mencion.numeros)
    apartado: str | None = None
    letra = mencion.letra
    if mencion.clase == "articulo_punto":
        apartado = numeros.pop() if numeros else None
    destino_txt = _destino(destino, numeros[0] if numeros else "?")
    for numero in numeros:
        destino_txt = _destino(destino, numero)
        hallado = existe_articulo(corpus, numero)
        if hallado is None:
            return "precepto_inexistente", destino_txt
        if hallado.sin_contenido:
            return "derogado", destino_txt
        if apartado is not None:
            destino_txt = _destino(destino, numero, apartado, letra)
            if apartado not in hallado.apartados:
                return "apartado_inexistente", destino_txt
            if hallado.apartados[apartado].sin_contenido:
                return "derogado", destino_txt
            if letra and letra not in hallado.apartados[apartado].letras:
                return "letra_inexistente", destino_txt
    return "resuelve", destino_txt


def remisiones_de(norma_actual: Norma, preceptos: list[Precepto],
                  corpus_de: dict[str, dict[str, Precepto]]) -> list[Remision]:
    """Todas las remisiones de una norma, resueltas contra su destino."""
    corpus = corpus_de[norma_actual.clave]
    salida: list[Remision] = []
    for precepto in preceptos:
        if precepto.rango_hasta or precepto.reforma:
            continue
        for unidad, texto in precepto.unidades():
            plano = sin_tilde(texto.lower())
            plano = re.sub(r"(?<=\d)\.(?=\s*[ªº])", "·", plano)
            for mencion in _menciones(plano):
                crudo = texto[mencion.desde:mencion.hasta]
                corta = _coletilla(texto, plano, mencion.hasta)
                citada = _norma_citada(corta, norma_actual)
                if citada is None and not corta.strip():
                    # El nombre de la norma puede estar más lejos («… en el artículo 149.1.4.ª y en
                    # relación con lo dispuesto en el artículo 8.2 … , todos ellos de la
                    # Constitución»): segundo intento con una ventana más ancha.
                    citada = _norma_citada(_coletilla_larga(texto, plano, mencion.hasta),
                                           norma_actual)
                if citada is False:
                    tipo, destino_txt = "externa", _destino(norma_actual, "?")
                else:
                    objetivo = norma_actual if citada is None else citada
                    tipo, destino_txt = _resolver(norma_actual, precepto, unidad, mencion,
                                                  objetivo, corpus_de[objetivo.clave])
                salida.append(Remision(norma_actual, _ubicacion(precepto, unidad),
                                       re.sub(r"\s+", " ", crudo).strip(), destino_txt, tipo,
                                       _extracto(texto, mencion.desde, mencion.hasta)))
    return salida


# --------------------------------------------------------------------------------------
# Comprobaciones de forma
# --------------------------------------------------------------------------------------

def forma_de(norma_actual: Norma, preceptos: list[Precepto]) -> list[Remision]:
    """Descuadres de paréntesis y comillas, saltos en la numeración y preceptos duplicados.

    Se dejan fuera las disposiciones que reforman otra norma: su texto va entre comillas y con la
    numeración del precepto reformado, así que un ««» sin cerrar o un apartado que vuelve a
    empezar en 1 no dicen nada de esta ley.
    """
    salida: list[Remision] = []
    vistos: dict[str, list[Precepto]] = {}
    for precepto in preceptos:
        vistos.setdefault(precepto.clave, []).append(precepto)
    for grupo in vistos.values():
        if len(grupo) > 1 and grupo[0].tipo == "articulo" and not any(p.rango_hasta for p in grupo):
            primero = grupo[0]
            salida.append(Remision(norma_actual, primero.clave, f"artículo {primero.clave}",
                                   primero.clave, "duplicado",
                                   f"aparece {len(grupo)} veces: "
                                   + "; ".join(p.rotulo for p in grupo)))
    for precepto in preceptos:
        if precepto.reforma:
            continue
        ubicacion = precepto.clave
        for problema in _secuencia(precepto.orden, numerica=True):
            salida.append(Remision(norma_actual, ubicacion, f"apartados {precepto.orden}",
                                   ubicacion, "numeracion", problema))
        if _comillas_descuadradas(precepto.texto):
            salida.append(Remision(norma_actual, ubicacion, "comillas «»",
                                   _comillas_descuadradas(precepto.texto), "comillas",
                                   _extracto(precepto.texto, 0, 0, ancho=160)))
        for numero, apartado in precepto.apartados.items():
            lugar = f"{ubicacion}.{numero}" if numero else ubicacion
            for problema in _secuencia(apartado.orden, numerica=False):
                salida.append(Remision(norma_actual, lugar, f"letras {apartado.orden}",
                                       lugar, "numeracion", problema))
            sin_cerrar = _parentesis_sin_cerrar(apartado.texto)
            if sin_cerrar:
                salida.append(Remision(norma_actual, lugar, "paréntesis sin cerrar", sin_cerrar,
                                       "parentesis", _extracto(apartado.texto, 0, 0, ancho=160)))
    return salida


# «a)», «1.º)», «iii)»: el paréntesis de cierre de una enumeración no abre nada.
RE_CIERRE_ENUMERACION = re.compile(r"\b(?:[a-z]|\d{1,2}\.[ºª]?|[ivx]{1,4})\)")


def _parentesis_sin_cerrar(texto: str) -> str:
    """Descripción del descuadre si queda algún «(» sin cerrar; si no, cadena vacía.

    Los «)» de las enumeraciones («a)», «1.º)», «iii)») no cuentan: son marcas de lista, no
    paréntesis, y por eso no se exige que abran nada.
    """
    limpio = RE_CIERRE_ENUMERACION.sub("", texto)
    if limpio.count("(") <= limpio.count(")"):
        return ""
    return f"{limpio.count('(')} «(» y {limpio.count(')')} «)»"


def _comillas_descuadradas(texto: str) -> str:
    if texto.count("«") == texto.count("»"):
        return ""
    return f"{texto.count('«')} « y {texto.count('»')} »"


def _secuencia(orden: list[str], numerica: bool) -> list[str]:
    """Problemas de una numeración: saltos y repeticiones.

    Se lee la serie como una sucesión de bloques: mientras los valores suban o vuelvan a empezar,
    se acepta («1, 2, 1, 2» son dos apartados del texto con los mismos números, cosa que pasa en
    las normas que reproducen un precepto); lo que no se acepta es un número repetido seguido
    («3, 3») ni un salto en una serie que sube («1, 2, 4»).
    """
    if len(orden) < 2:
        return []
    problemas: list[str] = []
    if numerica:
        valores: list = [int(k) for k in orden if k.isdigit()]
        if valores and max(valores) > 30:
            return []   # una lista de códigos («160. Alcantarillado.») no es una serie de apartados
    else:
        valores = [ord(k[0]) for k in orden if re.match(r"[a-z]$", k)]   # fuera los «dbis»
    for anterior, actual in zip(valores, valores[1:]):
        if actual == anterior:
            problemas.append(f"repetido: {_rotulo(actual, numerica)}")
        elif actual > anterior + 1:
            faltan = [_rotulo(k, numerica) for k in range(anterior + 1, actual)]
            problemas.append(f"salto: faltan {', '.join(faltan)}")
    return problemas


def _rotulo(valor, numerica: bool) -> str:
    return str(valor) if numerica else chr(valor)



# --------------------------------------------------------------------------------------
# Auditoría completa y salida
# --------------------------------------------------------------------------------------

CANDIDATOS = SALIDA / "candidatos.tsv"
HALLAZGOS = SALIDA / "hallazgos.tsv"
CABECERA_CANDIDATOS = ("norma", "ubicacion", "tipo", "mencion", "destino", "extracto")
CABECERA_HALLAZGOS = ("norma", "ubicacion", "tipo", "mencion", "destino", "veredicto",
                      "justificacion")
VEREDICTOS = ("error", "intencionado", "falso_positivo", "dudoso")


@dataclass
class Auditoria:
    """Todo lo que sale de leer una norma: remisiones resueltas y problemas de forma."""

    norma: Norma
    remisiones: list[Remision]
    forma: list[Remision]

    @property
    def candidatos(self) -> list[Remision]:
        """Lo que hay que triar: remisiones que no resuelven y problemas de forma.

        Sin repeticiones: dos apariciones de la misma remisión en el mismo sitio son un solo
        hallazgo, y el TSV de candidatos también las funde.
        """
        filas = [r for r in self.remisiones if r.tipo not in ("resuelve", "externa")] + self.forma
        vistas: set[tuple[str, str, str]] = set()
        unicas: list[Remision] = []
        for r in filas:
            if (r.ubicacion, r.mencion, r.tipo) not in vistas:
                vistas.add((r.ubicacion, r.mencion, r.tipo))
                unicas.append(r)
        return unicas

    @property
    def resueltas(self) -> list[Remision]:
        return [r for r in self.remisiones if r.tipo == "resuelve"]


def leer_todas() -> tuple[dict[str, list[Precepto]], dict[str, dict[str, Precepto]]]:
    """Los preceptos de las dieciocho normas, en lista (para la forma) y en índice (para resolver)."""
    preceptos = {n.clave: leer(n.ruta) for n in NORMAS}
    return preceptos, {clave: indice(ps) for clave, ps in preceptos.items()}


def auditar(norma_actual: Norma, preceptos: dict[str, list[Precepto]],
            corpus: dict[str, dict[str, Precepto]]) -> Auditoria:
    return Auditoria(norma_actual,
                     remisiones_de(norma_actual, preceptos[norma_actual.clave], corpus),
                     forma_de(norma_actual, preceptos[norma_actual.clave]))


def auditar_todo() -> list[Auditoria]:
    preceptos, corpus = leer_todas()
    return [auditar(n, preceptos, corpus) for n in NORMAS]


def _limpio(campo: str) -> str:
    return re.sub(r"[\t\r\n]+", " ", campo).strip()


def escribir_candidatos(auditorias: list[Auditoria], todas: bool = False) -> int:
    """Escribe `redaccion/candidatos.tsv`: lo que hay que triar (o todo, con `todas`)."""
    filas = [r for a in auditorias for r in (a.candidatos + (a.resueltas if todas else []))]
    filas.sort(key=lambda r: (r.norma.sigla, _orden_ubicacion(r.ubicacion), r.tipo, r.mencion))
    vistas: set[tuple[str, str, str, str]] = set()
    unicas: list[Remision] = []
    for r in filas:
        clave = (r.norma.sigla, r.ubicacion, r.mencion, r.tipo)
        if clave not in vistas:
            vistas.add(clave)
            unicas.append(r)
    filas = unicas
    SALIDA.mkdir(exist_ok=True)
    with CANDIDATOS.open("w", encoding="utf-8") as salida:
        salida.write("\t".join(CABECERA_CANDIDATOS) + "\n")
        for r in filas:
            salida.write("\t".join(_limpio(c) for c in
                                   (r.norma.sigla, r.ubicacion, r.tipo, r.mencion, r.destino,
                                    r.extracto)) + "\n")
    return len(filas)


def _orden_ubicacion(ubicacion: str) -> tuple:
    """Orden natural: artículos por número y luego por apartado y letra."""
    m = re.match(r"(\d+)(bis|ter|quater|quinquies)?(?:\.(\d+))?(?:\.([a-z]+))?$", ubicacion)
    if m:
        return (0, int(m.group(1)), m.group(2) or "", int(m.group(3) or 0), m.group(4) or "")
    m = re.match(r"(D[ATDF])(\d*)(?:\.(.*))?$", ubicacion)
    if m:
        return (1, int(m.group(2) or 0), m.group(1), 0, m.group(3) or "")
    return (2, 0, ubicacion, 0, "")


def leer_hallazgos() -> dict[tuple[str, str, str, str], dict[str, str]]:
    """Los veredictos ya puestos, por (norma, ubicación, mención, tipo)."""
    if not HALLAZGOS.exists():
        return {}
    salida: dict[tuple[str, str, str, str], dict[str, str]] = {}
    for linea in HALLAZGOS.read_text(encoding="utf-8").splitlines()[1:]:
        if not linea.strip() or linea.startswith("#"):
            continue
        campos = linea.split("\t")
        campos += [""] * (len(CABECERA_HALLAZGOS) - len(campos))
        fila = dict(zip(CABECERA_HALLAZGOS[:len(campos)], campos))
        salida[(fila["norma"], fila["ubicacion"], fila["mencion"], fila["tipo"])] = fila
    return salida


def comprobar_veredictos(auditorias: list[Auditoria]) -> list[str]:
    """Problemas del triage: candidatos sin veredicto, veredictos huérfanos, veredictos mal puestos."""
    veredictos = leer_hallazgos()
    problemas: list[str] = []
    candidatos = {(r.norma.sigla, r.ubicacion, r.mencion, r.tipo)
                  for a in auditorias for r in a.candidatos}
    for clave in sorted(candidatos - set(veredictos)):
        problemas.append(f"candidato sin veredicto: {clave[0]} {clave[1]} — "
                         f"«{clave[2]}» ({clave[3]})")
    for clave in sorted(set(veredictos) - candidatos):
        problemas.append(f"veredicto sin candidato: {clave[0]} {clave[1]} — "
                         f"«{clave[2]}» ({clave[3]})")
    for clave, fila in sorted(veredictos.items()):
        if fila["veredicto"] not in VEREDICTOS:
            problemas.append(f"veredicto desconocido {fila['veredicto']!r} en {clave[0]} {clave[1]}")
        if fila["veredicto"] in ("error", "dudoso") and not fila["justificacion"].strip():
            problemas.append(f"falta la justificación en {clave[0]} {clave[1]} — «{clave[2]}»")
    return problemas


def resumen(auditorias: list[Auditoria]) -> str:
    """Recuento por tipo de hallazgo y, si hay triage, por veredicto."""
    lineas = [f"remisiones extraídas: {sum(len(a.remisiones) for a in auditorias)}"]
    por_tipo: dict[str, int] = {}
    for a in auditorias:
        for r in a.remisiones + a.forma:
            por_tipo[r.tipo] = por_tipo.get(r.tipo, 0) + 1
    for tipo, cuantos in sorted(por_tipo.items(), key=lambda t: -t[1]):
        lineas.append(f"  {tipo:22} {cuantos}")
    if HALLAZGOS.exists():
        cuenta: dict[str, int] = {}
        for fila in leer_hallazgos().values():
            cuenta[fila["veredicto"]] = cuenta.get(fila["veredicto"], 0) + 1
        lineas.append("veredictos:")
        for veredicto, cuantos in sorted(cuenta.items(), key=lambda t: -t[1]):
            lineas.append(f"  {veredicto:22} {cuantos}")
    return "\n".join(lineas)


# --------------------------------------------------------------------------------------
# Certificados en Lean: un módulo por norma con errores, un teorema por error
# --------------------------------------------------------------------------------------

LEAN_RAIZ = RAIZ / "LeyEspanola/Redaccion.lean"
MODULO_LEAN = RAIZ / "LeyEspanola.lean"
IMPORT_RAIZ = "import LeyEspanola.Redaccion"
CABECERA_LEAN = """\
/-
  GENERADO por `scripts/redaccion.py lean` a partir de `redaccion/hallazgos.tsv`.
  No editar a mano: regenerar.
-/
"""
VOCABULARIO = CABECERA_LEAN + """
/-!
# Vocabulario de los errores de redacción

Lo mínimo para certificar un error de remisión: en qué estado está el precepto citado y qué
apartados y letras tiene. Todo son datos finitos, así que cada certificado se cierra con `decide`.
-/

namespace LeyEspanola.Redaccion

/-- Estado de un precepto (o de uno de sus apartados) en el texto consolidado de `fuentes/es/`. -/
inductive Estado where
  /-- Se aplica hoy. -/
  | vigente
  /-- El precepto entero está derogado: el texto dice `**(Derogado)**`. -/
  | derogado
  /-- El precepto o el apartado está suprimido: el texto dice `**(Suprimido)**`. -/
  | suprimido
  /-- Quedó sin contenido sin decir cómo. -/
  | sinContenido
  deriving Repr, DecidableEq

/-- Una remisión en vigor solo puede cumplirse si el destino se aplica. -/
def Estado.aplicable : Estado → Bool
  | .vigente => true
  | .derogado => false
  | .suprimido => false
  | .sinContenido => false

end LeyEspanola.Redaccion
"""


def _envolver(texto: str, anchura: int = 96, sangria: str = "") -> list[str]:
    """Reparte un texto en líneas de como mucho `anchura` columnas."""
    lineas: list[str] = []
    actual = ""
    for palabra in _limpio(texto).split(" "):
        if actual and len(sangria) + len(actual) + 1 + len(palabra) > anchura:
            lineas.append(sangria + actual)
            actual = palabra
        else:
            actual = f"{actual} {palabra}" if actual else palabra
    if actual:
        lineas.append(sangria + actual)
    return lineas


def _doc(cuerpo: list[str], bloque: bool = False) -> list[str]:
    """Un docstring de Lean con esas líneas dentro."""
    return ["/-!" if bloque else "/--", *cuerpo, "-/"]


def _ident(texto: str) -> str:
    """Un nombre de declaración de Lean a partir de una ubicación: «46.1.a» → «art_46_1_a»."""
    nombre = re.sub(r"[^0-9A-Za-z]+", "_", texto).strip("_")
    if nombre[:1].isdigit():
        nombre = "art_" + nombre
    return nombre


def _estado(texto: str) -> str:
    """El estado que declara una marca del BOE: «**(Derogado)**» → `derogado`."""
    plano = sin_tilde(texto.lower())
    if "derogad" in plano:
        return "derogado"
    if "suprimid" in plano:
        return "suprimido"
    if "sin contenido" in plano:
        return "sinContenido"
    raise SystemExit(f"no sé leer el estado de este texto: {_limpio(texto)[:80]!r}")


def _ruta_citada(ruta: Path) -> str:
    """La ruta tal como se cita en un docstring: relativa al repositorio, o el nombre y ya."""
    try:
        return ruta.relative_to(RAIZ).as_posix()
    except ValueError:
        return ruta.name


def _norma_por_sigla(sigla: str) -> Norma:
    for norma in NORMAS:
        if norma.sigla == sigla:
            return norma
    raise SystemExit(f"sigla desconocida en un destino: {sigla!r}")


@dataclass
class _Dato:
    """Un dato finito del texto citado, tal como lo lee el extractor, para el certificado."""

    nombre: str
    clase: str                              # «apartados» | «letras» | «estado»
    doc: str
    valor: list[int] | list[str] | str

    def render(self) -> list[str]:
        if self.clase == "apartados":
            tipo, cuerpo = "List Nat", "[" + ", ".join(str(n) for n in self.valor) + "]"
        elif self.clase == "letras":
            tipo, cuerpo = "List String", "[" + ", ".join(f'"{v}"' for v in self.valor) + "]"
        else:
            tipo, cuerpo = "Estado", f".{self.valor}"
        salida = _doc(_envolver(self.doc))
        salida.append(f"def {self.nombre} : {tipo} :=")
        salida.append(f"  {cuerpo}")
        salida.append("")
        salida.extend(self._ejemplo())
        return salida

    def _ejemplo(self) -> list[str]:
        """Un caso que sí cumple, para que se vea que el dato no está vacío por accidente."""
        if self.clase == "estado":
            return _doc(_envolver(f"El dato es el que dice el texto, no un valor por defecto: "
                                  f"`decide` lo reconoce en el constructivo `.{self.valor}`.")) + [
                f"example : {self.nombre} = .{self.valor} := by decide", ""]
        if not self.valor:
            # Un precepto sin apartados numerados (o sin letras) deja la lista vacía: el
            # certificado lo dice en vez de suponer que siempre hay un primero.
            return _doc(_envolver("La lista está vacía: el precepto no numera apartados (o letras), "
                                  "y por eso cualquier remisión a un apartado suyo apunta a nada.")) + [
                f"example : {self.nombre} = [] := by decide", ""]
        primero = self.valor[0]
        if self.clase == "apartados":
            return _doc(_envolver("El primer elemento de la lista está: no es una lista vacía.")) + [
                f"example : ({primero} : Nat) ∈ {self.nombre} := by decide", ""]
        return _doc(_envolver("La primera letra de la lista está: no es una lista vacía.")) + [
            f'example : ("{primero}" : String) ∈ {self.nombre} := by decide', ""]


def _cita(destino: str, corpus: dict[str, dict[str, Precepto]]) -> tuple[Norma, Precepto, str | None,
                                                                        str | None]:
    """Parte un destino («LOTC 59.3») en la norma, el precepto y —si los hay— apartado y letra."""
    sigla, _, resto = destino.partition(" ")
    norma = _norma_por_sigla(sigla)
    partes = resto.split(".")
    precepto = corpus[norma.clave].get(partes[0])
    if precepto is None:
        raise SystemExit(f"el destino {destino!r} de un error no existe en {norma.ruta.name}")
    apartado = partes[1] if len(partes) > 1 else None
    letra = partes[2] if len(partes) > 2 else None
    return norma, precepto, apartado, letra


def _de(nombre: str) -> str:
    """«de» con el nombre de la norma, contraído: «del Reglamento del Senado», «de la LOPJ»."""
    for articulo, contraido in (("el ", "del "), ("los ", "de los "), ("la ", "de la "),
                                ("las ", "de las ")):
        if nombre.startswith(articulo):
            return contraido + nombre[len(articulo):]
    return f"de {nombre}"


def _contra(texto: str) -> str:
    """«de» + un sintagma con artículo, contraído: «el artículo 45» → «del artículo 45»."""
    for articulo, contraido in (("el ", "del "), ("los ", "de los "), ("la ", "de la "),
                                ("las ", "de las ")):
        if texto.startswith(articulo):
            return contraido + texto[len(articulo):]
    return f"de {texto}"


def _etiqueta(norma: Norma, clave: str) -> str:
    """«el artículo 87 ter de la Ley Orgánica 6/1985, del Poder Judicial», con su artículo."""
    disposiciones = {"DA": "la disposición adicional", "DT": "la disposición transitoria",
                     "DD": "la disposición derogatoria", "DF": "la disposición final"}
    siglas = re.fullmatch(r"(DA|DT|DD|DF)(\d*)", clave)
    if siglas:
        cual = f"{disposiciones[siglas.group(1)]} {siglas.group(2)}".strip()
    else:
        cual = f"el artículo {re.sub(r'ter$', ' ter', clave)}"
    return f"{cual} {_de(norma.nombre)}"


def _certificado(fila: dict[str, str], corpus: dict[str, dict[str, Precepto]],
                 actual: Norma) -> tuple[_Dato, str, str]:
    """El dato, la proposición y el nombre del teorema que certifican un veredicto `error`."""
    norma, precepto, apartado, letra = _cita(fila["destino"], corpus)
    fichero = _ruta_citada(norma.ruta)
    sigla = "" if norma.clave == actual.clave else norma.sigla
    tipo = fila["tipo"]

    if tipo in ("apartado_inexistente", "letra_inexistente") and apartado is None:
        raise SystemExit(f"falta el apartado en el destino {fila['destino']!r}")

    if tipo == "apartado_inexistente":
        vigentes = sorted(int(k) for k in precepto.apartados if k.isdigit())
        dato = _Dato(f"apartados{sigla}Art{precepto.clave}", "apartados",
                     f"Apartados numerados que tiene {_etiqueta(norma, precepto.clave)} "
                     f"en `{fichero}`: ni uno más. Los lee `scripts/redaccion.py` del encabezado de "
                     f"cada apartado (`1\\.`, `2\\.`…), no de una lista escrita a mano.", vigentes)
        return dato, f"({apartado} : Nat) ∉ {dato.nombre}", "apartado_inexistente"

    if tipo == "letra_inexistente":
        objetivo = precepto.apartados.get(apartado or "")
        if objetivo is None:
            raise SystemExit(f"el apartado {apartado} de {fila['destino']!r} no existe")
        letras = [k for k in objetivo.letras if k]
        dato = _Dato(f"letras{sigla}Art{precepto.clave}Apartado{apartado}", "letras",
                     f"Letras que tiene el apartado {apartado} "
                     f"{_contra(_etiqueta(norma, precepto.clave))} en `{fichero}`.", letras)
        return dato, f'("{letra}" : String) ∉ {dato.nombre}', "letra_inexistente"

    if tipo == "derogado":
        if apartado:
            objetivo = precepto.apartados.get(apartado)
            if objetivo is None:
                raise SystemExit(f"el apartado {apartado} de {fila['destino']!r} no existe")
            texto, donde = objetivo.texto, f"del apartado {apartado} "
        else:
            texto, donde = precepto.texto, "del "
        estado = _estado(texto)
        if apartado:
            dato = _Dato(f"estado{sigla}Art{precepto.clave}Apartado{apartado}", "estado",
                         f"Estado {donde}{_contra(_etiqueta(norma, precepto.clave))}. El texto vigente de "
                         f"`{fichero}` dice `{_limpio(texto)[:60]}`.", estado)
        elif precepto.rango_hasta:
            # «Artículos 107 a 148.» es un solo encabezado: el dato es el del bloque entero.
            dato = _Dato(f"estado{sigla}Arts{precepto.clave}a{precepto.rango_hasta}", "estado",
                         f"Estado de los artículos {precepto.clave} a {precepto.rango_hasta} "
                         f"{_de(norma.nombre)}, un solo encabezado en el texto. El texto vigente de "
                         f"`{fichero}` dice `{_limpio(texto)[:60]}`.", estado)
        else:
            dato = _Dato(f"estado{sigla}Art{precepto.clave}", "estado",
                         f"Estado {_contra(_etiqueta(norma, precepto.clave))}. El texto vigente de "
                         f"`{fichero}` dice `{_limpio(texto)[:60]}`.", estado)
        return dato, f"¬ Estado.aplicable {dato.nombre}", f"destino_{estado}"

    raise SystemExit(f"no sé certificar un error de tipo {tipo!r} ({fila['norma']} "
                     f"{fila['ubicacion']}): añade el caso a `scripts/redaccion.py lean`")
def _teorema(nombre: str, fila: dict[str, str], proposicion: str) -> list[str]:
    """Un teorema con la ubicación, el texto de la remisión y el veredicto en el docstring."""
    destino = fila["destino"] if fila["destino"] not in ("", "?") else "—"
    porque = _limpio(fila["justificacion"])
    parrafos = [f"Ubicación: `{fila['norma']} {fila['ubicacion']}`.",
                f"Remisión: «{_limpio(fila['mencion'])}» → {destino}.",
                f"Veredicto: `error`. {porque[:1].upper()}{porque[1:]}"]
    cuerpo: list[str] = []
    for parrafo in parrafos:
        cuerpo.extend(_envolver(parrafo))
        cuerpo.append("")
    cuerpo.pop()
    salida = _doc(cuerpo)
    salida.extend([f"theorem {nombre} :", f"    {proposicion} := by decide", ""])
    return salida


def _modulo_lean(norma: Norma, errores: list[dict[str, str]],
                 corpus: dict[str, dict[str, Precepto]]) -> str:
    """El módulo `LeyEspanola/Redaccion/<Sigla>.lean`: los datos y un teorema por error."""
    cuantos = (f"Los {len(errores)} errores" if len(errores) > 1 else "El único error")
    salida = [CABECERA_LEAN, "import LeyEspanola.Redaccion.Vocabulario", ""]
    salida.extend(_doc(_envolver(
        f"Errores de redacción en {norma.nombre}.") + [""] + _envolver(
        f"{cuantos} que el triage de `redaccion/hallazgos.tsv` marca como `error` "
        "en esta norma, con su certificado. Cada error apunta a un precepto —o a un apartado, o a "
        "una letra— del texto vigente: aquí va como dato finito, leído de `fuentes/es/` al generar, "
        "y el teorema lo comprueba con `decide`. El método y los veredictos están en "
        "`redaccion/INFORME.md`; el generador es `scripts/redaccion.py lean`."),
        bloque=True))
    salida.extend(["", f"namespace LeyEspanola.Redaccion.{norma.sigla}", ""])
    datos: dict[str, _Dato] = {}
    nombres: set[str] = set()
    for fila in errores:
        dato, proposicion, sufijo = _certificado(fila, corpus, norma)
        tema = f"{fila['ubicacion']} → {fila['destino']}"
        salida.extend([f"/-! ## {tema} -/", ""])
        if dato.nombre not in datos:
            datos[dato.nombre] = dato
            salida.extend(dato.render())
        elif datos[dato.nombre].valor != dato.valor:
            raise SystemExit(f"dos errores piden valores distintos para {dato.nombre}")
        nombre = f"{_ident(fila['ubicacion'])}_{sufijo}"
        while nombre in nombres:
            nombre += "_bis"
        nombres.add(nombre)
        salida.extend(_teorema(nombre, fila, proposicion))
    salida.append(f"end LeyEspanola.Redaccion.{norma.sigla}")
    return "\n".join(salida) + "\n"


def _raiz_lean(por_norma: list[tuple[Norma, list[dict[str, str]]]]) -> str:
    """El módulo `LeyEspanola/Redaccion.lean`, que importa todos los de las normas con errores."""
    total = sum(len(e) for _, e in por_norma)
    resumen = [f"- `{n.sigla}`: {len(e)} — {n.nombre}." for n, e in por_norma]
    salida = [CABECERA_LEAN]
    salida.extend(f"import LeyEspanola.Redaccion.{n.sigla}" for n, _ in por_norma)
    salida.append("")
    salida.extend(_doc(_envolver(
        f"Errores de redacción de las normas de `fuentes/es/`: {total} certificados, uno por cada "
        "veredicto `error` del triage de `redaccion/hallazgos.tsv`.") + [""] +
        ["Importa un módulo por norma con errores:", ""] + resumen + [""] + _envolver(
        "Cada módulo lleva los datos del precepto citado —apartados, letras o estado— y un teorema "
        "comprobado con `decide`. El método, el recuento por norma y veredicto y la explicación de "
        "cada error están en `redaccion/INFORME.md`.") + [""] + _envolver(
        "Esto no es la formalización de la norma: es la prueba de que su redacción tiene las "
        "grietas que dice el informe."), bloque=True))
    return "\n".join(salida) + "\n"


def generar_lean(check: bool = False) -> int:
    """Escribe (o comprueba) los módulos de `LeyEspanola/Redaccion/` desde `hallazgos.tsv`."""
    _, corpus = leer_todas()
    errores = [fila for fila in leer_hallazgos().values() if fila["veredicto"] == "error"]
    orden = {n.sigla: i for i, n in enumerate(NORMAS)}
    errores.sort(key=lambda f: (orden[f["norma"]], _orden_ubicacion(f["ubicacion"])))
    por_norma = [(n, [f for f in errores if f["norma"] == n.sigla]) for n in NORMAS]
    por_norma = [(n, e) for n, e in por_norma if e]

    ficheros = {DIR_LEAN / "Vocabulario.lean": VOCABULARIO}
    for norma, suyos in por_norma:
        ficheros[DIR_LEAN / f"{norma.sigla}.lean"] = _modulo_lean(norma, suyos, corpus)
    ficheros[LEAN_RAIZ] = _raiz_lean(por_norma)

    sobrantes = sorted(set(DIR_LEAN.glob("*.lean")) - set(ficheros)) if DIR_LEAN.is_dir() else []
    problemas = [f"no está al día: {p.relative_to(RAIZ).as_posix()}"
                 for p, texto in sorted(ficheros.items())
                 if not p.exists() or p.read_text(encoding="utf-8") != texto]
    problemas += [f"sobra: {p.relative_to(RAIZ).as_posix()} (ningún error en esa norma)"
                  for p in sobrantes]
    if IMPORT_RAIZ not in MODULO_LEAN.read_text(encoding="utf-8").splitlines():
        problemas.append(f"falta «{IMPORT_RAIZ}» en LeyEspanola.lean")

    if check:
        for problema in problemas:
            print(problema, file=sys.stderr)
        if problemas:
            print(f"{len(problemas)} problemas: `scripts/redaccion.py lean` los arregla",
                  file=sys.stderr)
            return 1
        print(f"al día: {len(ficheros)} módulos, {len(errores)} certificados")
        return 0

    for ruta, texto in ficheros.items():
        ruta.parent.mkdir(parents=True, exist_ok=True)
        ruta.write_text(texto, encoding="utf-8")
    for ruta in sobrantes:
        ruta.unlink()
    if IMPORT_RAIZ not in MODULO_LEAN.read_text(encoding="utf-8").splitlines():
        print(f"añade «{IMPORT_RAIZ}» a LeyEspanola.lean", file=sys.stderr)
    print(f"{DIR_LEAN.relative_to(RAIZ).as_posix()}/: {len(ficheros) - 1} módulos, "
          f"{len(errores)} certificados en {len(por_norma)} normas")
    return 0


# --------------------------------------------------------------------------------------
# Línea de órdenes
# --------------------------------------------------------------------------------------


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Auditoría de redacción de las normas de fuentes/es/: remisiones y forma.")
    ordenes = parser.add_subparsers(dest="orden", required=True)

    candidatos = ordenes.add_parser("candidatos", help="escribe redaccion/candidatos.tsv")
    candidatos.add_argument("--todas", action="store_true",
                            help="incluye también las remisiones que resuelven bien")

    ordenes.add_parser("resumen", help="recuento por tipo y veredicto, sin escribir nada")

    lean = ordenes.add_parser("lean", help="genera LeyEspanola/Redaccion/ desde hallazgos.tsv")
    lean.add_argument("--check", action="store_true",
                      help="no escribe: falla si los módulos no están al día")

    ordenes.add_parser("veredictos", help="comprueba que el triage cubre todos los candidatos")

    args = parser.parse_args(argv)
    auditorias = auditar_todo()

    if args.orden == "candidatos":
        cuantos = escribir_candidatos(auditorias, args.todas)
        print(f"{CANDIDATOS.relative_to(RAIZ)}: {cuantos} filas")
        return 0

    if args.orden == "resumen":
        print(resumen(auditorias))
        return 0

    if args.orden == "veredictos":
        problemas = comprobar_veredictos(auditorias)
        if problemas:
            for problema in problemas:
                print(problema, file=sys.stderr)
            print(f"{len(problemas)} problemas en {HALLAZGOS.relative_to(RAIZ)}", file=sys.stderr)
            return 1
        print(f"triage completo: {len(leer_hallazgos())} veredictos para "
              f"{sum(len(a.candidatos) for a in auditorias)} candidatos")
        return 0

    return generar_lean(args.check)


if __name__ == "__main__":
    raise SystemExit(main())
