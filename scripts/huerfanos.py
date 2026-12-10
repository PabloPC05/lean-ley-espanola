#!/usr/bin/env python3
"""Módulos de `LeyEspanola/` que `lake build` no compila porque nadie los importa.

`lakefile.toml` declara `lean_lib "LeyEspanola"` sin `globs`, así que lake solo compila lo que se
alcanza por imports desde `LeyEspanola.lean`. Un `.lean` que nadie importa no se compila nunca: puede
estar roto, o citar apartados que cuentan en la cobertura sin que el kernel haya comprobado nada.
Este script calcula el cierre transitivo de imports desde `LeyEspanola.lean`, lo compara con los
ficheros de `LeyEspanola/**/*.lean` y falla si sobra alguno.

Las excepciones van en `scripts/huerfanos-permitidos.txt`: un módulo por línea (con puntos,
`LeyEspanola.Pruebas.Borrador`), y `#` para comentarios. Una excepción que ya no hace falta (el
módulo se cableó o desapareció) también falla, para que la lista no se quede con entradas muertas.

Uso:
  python3 scripts/huerfanos.py            lista los huérfanos; sale 1 si hay alguno sin excepción
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
RAIZ_LIB = "LeyEspanola"
PERMITIDOS = RAIZ / "scripts/huerfanos-permitidos.txt"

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


def leer_permitidos(ruta: Path) -> set[str]:
    if not ruta.exists():
        return set()
    res = set()
    for linea in ruta.read_text(encoding="utf-8").splitlines():
        linea = linea.split("#")[0].strip()
        if linea:
            res.add(linea.removesuffix(".lean").replace("/", "."))
    return res


def comprobar(raiz: Path = RAIZ, permitidos: Path = PERMITIDOS) -> tuple[int, list[str]]:
    """(código de salida, líneas del informe)."""
    alcanzables = cierre(raiz)
    huerfanos = sorted(todos(raiz) - alcanzables)
    excepciones = leer_permitidos(permitidos)
    sin_excepcion = [m for m in huerfanos if m not in excepciones]
    sobrantes = sorted(excepciones - set(huerfanos))
    lineas = [f"{len(alcanzables)} módulos alcanzables desde {RAIZ_LIB}.lean; "
              f"{len(huerfanos)} fuera ({len(huerfanos) - len(sin_excepcion)} con excepción)"]
    for m in huerfanos:
        marca = "  (permitido)" if m in excepciones else ""
        lineas.append(f"  {ruta_de(m, raiz).relative_to(raiz)}{marca}")
    fallo = 0
    if sin_excepcion:
        lineas.append("ERROR: módulos que lake build no compila porque nadie los importa. Impórtalos "
                      "desde su agregador (o desde LeyEspanola.lean), o, si es a propósito, añádelos "
                      f"a {permitidos.relative_to(raiz) if permitidos.is_relative_to(raiz) else permitidos} "
                      "con un comentario que diga por qué.")
        fallo = 1
    if sobrantes:
        lineas.append("ERROR: excepciones que ya no hacen falta (el módulo se importa o no existe); "
                      "quítalas de la lista:")
        lineas.extend(f"  {m}" for m in sobrantes)
        fallo = 1
    return fallo, lineas


def main() -> int:
    fallo, lineas = comprobar()
    print("\n".join(lineas))
    return fallo


if __name__ == "__main__":
    sys.exit(main())
