"""Piezas comunes del pipeline: el texto oficial, la llamada al modelo y la caché de respuestas."""
from __future__ import annotations

import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(RAIZ / "scripts"))
import norma  # noqa: E402

CACHE = RAIZ / "pipeline" / "cache"
MODELO = "deepseek-v4-1-flash-1017"


ORDINALES = ["Uno", "Dos", "Tres", "Cuatro", "Cinco", "Seis", "Siete", "Ocho", "Nueve", "Diez",
             "Once", "Doce", "Trece", "Catorce", "Quince", "Dieciséis", "Diecisiete", "Dieciocho",
             "Diecinueve", "Veinte", "Veintiuno", "Veintidós", "Veintitrés", "Veinticuatro",
             "Veinticinco", "Veintiséis", "Veintisiete", "Veintiocho", "Veintinueve", "Treinta"]


class Unidad:
    """Lo que el pipeline procesa de una vez: un artículo («4bis») o un bloque de un artículo que
    numera sus apartados con ordinales en letra («5.Dos», como Galicia o Murcia)."""

    def __init__(self, clave: str, texto: str, citables: list[str]):
        self.clave, self.texto, self._citables = clave, texto, citables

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
        out[clave] = Unidad(clave, "\n".join(lineas).strip(), citables)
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


def normalizar(t: str) -> str:
    """Texto para comparar literales: sin escapes de Markdown y con los espacios unificados."""
    t = t.replace("\\.", ".").replace(" ", " ").replace("«", '"').replace("»", '"')
    t = re.sub(r"[ \t]+", " ", t)
    return re.sub(r"\s*\n\s*", " ", t).strip()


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
