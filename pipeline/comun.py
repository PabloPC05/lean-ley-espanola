"""Piezas comunes del pipeline: el texto oficial, trazabilidad (SHA-256), blindaje 2025,
llamadas al modelo y caché de respuestas."""
from __future__ import annotations

import hashlib
import json
import os
import re
import subprocess
import sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(RAIZ / "scripts"))
import norma  # noqa: E402

CACHE = RAIZ / "pipeline" / "cache"
MODELO = os.environ.get("PIPELINE_MODELO", "deepseek-v4-1-flash-1017")
MODELO_SECUNDARIO = os.environ.get("PIPELINE_MODELO_SECUNDARIO", "mistral-large-4")
CORTE_VIGENCIA_2025 = "2025-12-31"


ORDINALES = ["Uno", "Dos", "Tres", "Cuatro", "Cinco", "Seis", "Siete", "Ocho", "Nueve", "Diez",
             "Once", "Doce", "Trece", "Catorce", "Quince", "Dieciséis", "Diecisiete", "Dieciocho",
             "Diecinueve", "Veinte", "Veintiuno", "Veintidós", "Veintitrés", "Veinticuatro",
             "Veinticinco", "Veintiséis", "Veintisiete", "Veintiocho", "Veintinueve", "Treinta"]


class Unidad:
    """Lo que el pipeline procesa de una vez: un artículo («4bis») o un bloque de un artículo que
    numera sus apartados con ordinales en letra («5.Dos», como Galicia o Murcia)."""

    def __init__(self, clave: str, texto: str, citables: list[str], lineas: list[str] | None = None):
        self.clave, self.texto, self._citables = clave, texto, citables
        self.lineas = lineas if lineas is not None else texto.splitlines()

    def apartados(self) -> list[str]:
        return self._citables


def bloques_ordinales(p: "norma.Precepto") -> dict[str, Unidad]:
    patron = re.compile(rf"^({'|'.join(ORDINALES)})\\?\. ")
    bloques: dict[str, list[str]] = {}
    actual = None
    for linea in p.lineas:
        m = patron.match(linea)
        if m:
            actual = m.group(1)
            bloques[actual] = []
        if actual is not None:
            bloques[actual].append(linea)
    out = {}
    for ord_, lineas in bloques.items():
        nums = [m.group(1) for l in lineas if (m := re.match(r"^(\d+)\\\.", l))]
        clave = f"{p.clave}.{ord_}"
        citables = list(dict.fromkeys(f"{clave}.{n}" for n in nums)) or [clave]
        out[clave] = Unidad(clave, "\n".join(lineas).strip(), citables, lineas=list(lineas))
    return out


def precepto(fuente: Path, clave: str):
    """El artículo `clave` («4bis») o el bloque «5.Dos» del texto consolidado `fuente`."""
    art, _, ord_ = clave.partition(".")
    for p in norma.leer(fuente):
        if p.clave == art:
            if not ord_:
                return p
            b = bloques_ordinales(p).get(clave)
            if b is not None:
                return b
    raise SystemExit(f"No existe el precepto {clave} en {fuente}")


def texto_por_apartados(fuente: Path, clave: str) -> dict[str, str]:
    """Divide una unidad del BOE en sus apartados numerados (`{clave}.1`, `{clave}.2`, …) más
    `"__cabecera__"` para el texto previo al primer apartado numerado. Si la unidad no tiene
    apartados numerados, devuelve `{clave: p.texto}`."""
    p = precepto(fuente, clave)
    citables = p.apartados()
    if citables == [clave]:
        return {clave: p.texto}
    secciones: dict[str, list[str]] = {"__cabecera__": []}
    actual = "__cabecera__"
    for linea in p.lineas:
        m = re.match(r"^(\d+)\\?\.", linea)
        if m:
            cand = f"{clave}.{m.group(1)}"
            if cand in citables:
                actual = cand
                secciones.setdefault(actual, [])
        secciones[actual].append(linea)
    return {k: "\n".join(v).strip() for k, v in secciones.items() if v}


def nota_modificacion_boe(fuente: Path, clave: str) -> str:
    """Extrae las notas de modificación del BOE (`> <small>...</small>`) que aparecen dentro o justo
    al pie del precepto `clave` en el Markdown consolidado."""
    art, _, _ = clave.partition(".")
    raw = fuente.read_text(encoding="utf-8")
    # Busca el encabezado del artículo y lee hasta el siguiente encabezado de artículo/disposición
    pat_cab = re.compile(r"^#{1,6}\s+(?:Artículo|Art\.|Disposición)\s+([^\n]+)", re.MULTILINE)
    hits = list(pat_cab.finditer(raw))
    # Usamos norma.leer para encontrar el índice exacto del precepto
    preceptos = norma.leer(fuente)
    idx = next((i for i, p in enumerate(preceptos) if p.clave == art), None)
    if idx is None or idx >= len(hits):
        return ""
    ini = hits[idx].start()
    fin = hits[idx + 1].start() if idx + 1 < len(hits) else len(raw)
    bloque = raw[ini:fin]
    notas = re.findall(r"^>\s*<small>(.*?)</small>", bloque, flags=re.MULTILINE)
    return "\n".join(notas)


_PATRONES_2026_TEXTO = [
    (re.compile(r"\b1 de enero de 2026\b", re.IGNORECASE), "mención a «1 de enero de 2026»"),
    (re.compile(r"\befectos desde(?:\s+el)?(?:\s+1 de enero de)?\s+2026\b", re.IGNORECASE),
     "mención a «efectos desde 2026»"),
    (re.compile(r"\bejercicio(?:\s+fiscal)?(?:\s+de)?\s+2026\b", re.IGNORECASE),
     "mención a ejercicio 2026"),
    (re.compile(r"\b2026\b"), "mención al año 2026 en el texto normativo"),
]

_PATRONES_2026_NOTA = [
    (re.compile(r"\b(?:Ley|Decreto[- ]ley|Decreto\s+Legislativo)\s+\d+/2026\b", re.IGNORECASE),
     "nota BOE de reforma por norma de 2026"),
    (re.compile(r"\befectos desde(?:\s+el)?(?:\s+1 de enero de)?\s+2026\b", re.IGNORECASE),
     "nota BOE con efectos desde 2026"),
]


def alertas_vigencia_2025(texto_unidad: str, nota_boe: str = "") -> list[str]:
    """Blindaje del ejercicio 2025: avisa si el cuerpo normativo de la unidad o su nota de
    modificación BOE contiene referencias a reformas o vigencia de 2026, para evitar que se cuele
    una reforma del ejercicio siguiente en el IRPF 2025."""
    cuerpo_lineas: list[str] = []
    notas_lineas: list[str] = [nota_boe] if nota_boe else []
    for linea in texto_unidad.splitlines():
        if re.match(r"^\s*>\s*<small>", linea):
            notas_lineas.append(linea)
        else:
            cuerpo_lineas.append(linea)
    cuerpo = "\n".join(cuerpo_lineas)
    notas = "\n".join(notas_lineas)
    alertas: list[str] = []
    for pat, desc in _PATRONES_2026_TEXTO:
        m = pat.search(cuerpo)
        if m:
            ini = max(0, m.start() - 40)
            fin = min(len(cuerpo), m.end() + 40)
            ctx = normalizar_estricto(cuerpo[ini:fin])
            alertas.append(f"{desc}: «{ctx}»")
            break
    if notas:
        for pat, desc in _PATRONES_2026_NOTA:
            m = pat.search(notas)
            if m:
                ini = max(0, m.start() - 40)
                fin = min(len(notas), m.end() + 60)
                ctx = normalizar_estricto(notas[ini:fin])
                alertas.append(f"{desc}: «{ctx}»")
                break
    return alertas


def sha256_fichero(ruta: Path) -> str:
    return hashlib.sha256(ruta.read_bytes()).hexdigest()


def sha256_texto(texto: str) -> str:
    return hashlib.sha256(texto.encode("utf-8")).hexdigest()


def ficheros_fichas(carpeta: Path) -> list[Path]:
    """Lista solo los JSON de unidades (excluye ficheros de metadatos como `_manifiesto.json`)."""
    if not carpeta.exists():
        return []
    return sorted(p for p in carpeta.glob("*.json") if not p.name.startswith("_"))


def normalizar_estricto(t: str) -> str:
    """Normalización estricta para comprobar citas literales: solo unifica espacios, saltos de línea,
    espacio duro (NBSP) y el escape Markdown `\\.` de listas numeradas del BOE."""
    t = t.replace("\\.", ".").replace("\u00a0", " ")
    t = re.sub(r"[ \t]+", " ", t)
    return re.sub(r"\s*\n\s*", " ", t).strip()


def normalizar(t: str) -> str:
    """Texto para comparar literales (incluye equivalencia de comillas angulares/rectas)."""
    t = normalizar_estricto(t).replace("«", '"').replace("»", '"')
    return t


def preguntar(prompt: str, etiqueta: str, modelo: str = MODELO, thinking: str = "low",
              usar_cache: bool = True) -> str:
    """Respuesta de texto del modelo. Se cachea por (modelo, thinking, prompt): repetir una ejecución
    no vuelve a llamar al modelo y el resultado es reproducible."""
    clave = hashlib.sha256(f"{modelo}\n{thinking}\n{prompt}".encode()).hexdigest()[:24]
    ruta = CACHE / f"{etiqueta}-{clave}.txt"
    if usar_cache and ruta.exists():
        return ruta.read_text(encoding="utf-8")
    CACHE.mkdir(parents=True, exist_ok=True)
    fprompt = CACHE / f"{etiqueta}-{clave}.prompt"
    fprompt.write_text(prompt, encoding="utf-8")
    for intento in range(3):
        r = subprocess.run(
            ["vibe", "--prompt-file", str(fprompt), "--output", "text", "--model", modelo,
             "--thinking", thinking, "--max-turns", "2", "--max-price", "0.5",
             "--time-limit", "600", "--workdir", str(CACHE)],
            capture_output=True, text=True)
        if r.returncode == 0 and r.stdout.strip():
            ruta.write_text(r.stdout, encoding="utf-8")
            return r.stdout
        print(f"  [{etiqueta}] intento {intento + 1} falló: {r.stderr[-300:]}", file=sys.stderr)
    raise SystemExit(f"El modelo no respondió para {etiqueta}")


def json_de(texto: str):
    """El primer objeto o lista JSON del texto (el modelo a veces lo envuelve en ```json)."""
    texto = re.sub(r"```(?:json)?", "", texto)
    ini = min((i for i in (texto.find("{"), texto.find("[")) if i >= 0), default=-1)
    if ini < 0:
        raise ValueError("sin JSON en la respuesta")
    cierre = "}" if texto[ini] == "{" else "]"
    fin = texto.rfind(cierre)
    return json.loads(texto[ini:fin + 1])
