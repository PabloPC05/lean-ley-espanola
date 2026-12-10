#!/usr/bin/env python3
"""Módulos de `LeyEspanola/` que `lake build` no compila porque nadie los importa.

`lakefile.toml` declara `lean_lib "LeyEspanola"` sin `globs`, así que lake solo compila lo que se
alcanza por imports desde `LeyEspanola.lean`. Un `.lean` que nadie importa no se compila nunca: puede
estar roto, o citar apartados que cuentan en la cobertura sin que el kernel haya comprobado nada.
Este script calcula el cierre transitivo de imports desde `LeyEspanola.lean`, lo compara con los
ficheros de `LeyEspanola/**/*.lean` y falla si sobra alguno.

Las excepciones, si alguna vez hacen falta, van en `EXCEPCIONES`, aquí abajo: una lista explícita en
el código para que se vea en el mismo sitio que la comprobación y no se quede desincronizada. Una
excepción que ya no hace falta (el módulo pasó a importarse o desapareció) también falla, para que la
lista no acumule entradas muertas.

Uso:
  python3 scripts/huerfanos.py            lista los huérfanos; sale 1 si hay alguno sin excepción
"""
from __future__ import annotations

import re
import sys
from collections.abc import Iterable
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
RAIZ_LIB = "LeyEspanola"

# Módulos que pueden quedar fuera del cierre de imports a propósito, con puntos y el porqué al lado.
# Vacía a propósito: no hay ningún módulo que deba quedarse fuera de `lake build`. Los dos que hoy
# salen huérfanos —`LeyEspanola.CE.Conceptos.Ciudadano` y `LeyEspanola.Pruebas.ValidacionExternaIRPF`
# — no son una excepción, son deuda: nadie los importa todavía y se cablean desde `LeyEspanola.lean`
# (átomo A5). Mientras tanto, esta comprobación falla y lo dice, que es justo lo que debe hacer.
EXCEPCIONES: tuple[str, ...] = (
    # "LeyEspanola.Pruebas.Borrador",   # p. ej.: borrador sin cablear, a propósito hasta que X
)

# Una línea de la cabecera de imports: `import A B`, `public import A`, `meta import A`…
RE_IMPORT = re.compile(r"^(?:(?:public|private|meta)\s+)*import\s+(.+)$")


def imports_de(texto: str) -> list[str]:
    """Los módulos que importa un fichero Lean, leídos solo de la cabecera.

    Lean solo admite `import` al principio del fichero (tras comentarios, `module` o `prelude`), así
    que la lectura se para en la primera línea que no es nada de eso: un «import» en un docstring no
    cuenta.
    """
    res: list[str] = []
    en_bloque = 0
    for linea in texto.splitlines():
        s = linea.strip()
        if en_bloque:
            en_bloque += s.count("/-") - s.count("-/")
            continue
        if not s or s.startswith("--") or s in ("module", "prelude"):
            continue
        if s.startswith("/-"):
            en_bloque = s.count("/-") - s.count("-/")
            continue
        if m := RE_IMPORT.match(s):
            res.extend(t for t in m.group(1).split("--")[0].split() if t)
            continue
        break
    return res


def modulo_de(ruta: Path, raiz: Path) -> str:
    """`LeyEspanola/IRPF/Gestion.lean` → `LeyEspanola.IRPF.Gestion`."""
    return ".".join(ruta.relative_to(raiz).with_suffix("").parts)


def ruta_de(modulo: str, raiz: Path) -> Path:
    return raiz.joinpath(*modulo.split(".")).with_suffix(".lean")


def cierre(raiz: Path, inicio: str = RAIZ_LIB) -> set[str]:
    """Los módulos de la biblioteca alcanzables por imports desde `inicio`."""
    vistos: set[str] = set()
    pendientes = [inicio]
    while pendientes:
        m = pendientes.pop()
        if m in vistos:
            continue
        ruta = ruta_de(m, raiz)
        if not ruta.exists():
            continue   # Init, Std, Lean… o un import roto, que ya lo caza lake
        vistos.add(m)
        for i in imports_de(ruta.read_text(encoding="utf-8")):
            if i == RAIZ_LIB or i.startswith(RAIZ_LIB + "."):
                pendientes.append(i)
    return vistos


def todos(raiz: Path) -> set[str]:
    return {modulo_de(f, raiz) for f in (raiz / RAIZ_LIB).rglob("*.lean")}


def normalizar(entradas: Iterable[str]) -> set[str]:
    """Acepta `LeyEspanola.A.B`, `LeyEspanola.A.B.lean` o `LeyEspanola/A/B.lean` indistintamente."""
    return {e.strip().removesuffix(".lean").replace("/", ".") for e in entradas if e.strip()}


def comprobar(raiz: Path = RAIZ, excepciones: Iterable[str] = EXCEPCIONES) -> tuple[int, list[str]]:
    """(código de salida, líneas del informe)."""
    alcanzables = cierre(raiz)
    huerfanos = sorted(todos(raiz) - alcanzables)
    permitidos = normalizar(excepciones)
    sin_excepcion = [m for m in huerfanos if m not in permitidos]
    sobrantes = sorted(permitidos - set(huerfanos))
    lineas = [f"{len(alcanzables)} módulos alcanzables desde {RAIZ_LIB}.lean; "
              f"{len(huerfanos)} fuera ({len(huerfanos) - len(sin_excepcion)} con excepción)"]
    for m in huerfanos:
        marca = "  (permitido)" if m in permitidos else ""
        lineas.append(f"  {ruta_de(m, raiz).relative_to(raiz)}{marca}")
    fallo = 0
    if sin_excepcion:
        lineas.append("ERROR: módulos que lake build no compila porque nadie los importa. Impórtalos "
                      "desde su agregador (o desde LeyEspanola.lean); si de verdad tiene que quedarse "
                      "fuera, añádelo a EXCEPCIONES en scripts/huerfanos.py con un comentario que "
                      "diga por qué.")
        fallo = 1
    if sobrantes:
        lineas.append("ERROR: excepciones que ya no hacen falta (el módulo se importa o no existe); "
                      "quítalas de EXCEPCIONES en scripts/huerfanos.py:")
        lineas.extend(f"  {m}" for m in sobrantes)
        fallo = 1
    return fallo, lineas


def main() -> int:
    fallo, lineas = comprobar()
    print("\n".join(lineas))
    return fallo


if __name__ == "__main__":
    sys.exit(main())
