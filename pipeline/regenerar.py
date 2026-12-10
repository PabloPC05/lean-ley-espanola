#!/usr/bin/env python3
"""Regeneración determinista sin LLM a partir de las fichas JSON versionadas en git.

  python3 pipeline/regenerar.py                  regenera todas las CCAA con fichas en pipeline/fichas/
  python3 pipeline/regenerar.py galicia balears  solo esas CCAA
  python3 pipeline/regenerar.py --compilar       además compila con `lake build`
  python3 pipeline/regenerar.py --estricto       falla si cambió el SHA-256 del BOE o de la AEAT

No llama a ningún modelo: permite mejorar el generador Lean, la plantilla `FichaDeduccion` o los
teoremas y regenerar todas las CCAA en segundos comprobando integridad contra `_manifiesto.json`.
"""
from __future__ import annotations

import argparse
import json
import subprocess
import sys

from aeat import cruce_aeat, imprimir_cruce
from comun import RAIZ, ficheros_fichas, sha256_fichero
from generar import generar
from normas import NORMAS
from validar import validar


def comprobar_manifiesto(clave: str, estricto: bool) -> list[str]:
    avisos: list[str] = []
    mp = RAIZ / "pipeline" / "fichas" / clave / "_manifiesto.json"
    if not mp.exists():
        avisos.append(f"{clave}: falta _manifiesto.json (fichas de versión anterior sin trazabilidad completa)")
        return avisos
    m = json.loads(mp.read_text(encoding="utf-8"))
    n = NORMAS[clave]
    sha_boe_actual = sha256_fichero(RAIZ / n["fuente"])
    if m.get("sha256_boe") and m["sha256_boe"] != sha_boe_actual:
        avisos.append(f"{clave}: el texto BOE ({n['fuente']}) cambió desde la extracción "
                      f"({m['sha256_boe'][:12]} → {sha_boe_actual[:12]})")
    cruce = cruce_aeat(clave)
    if m.get("sha256_aeat") and cruce.sha256 and m["sha256_aeat"] != cruce.sha256:
        avisos.append(f"{clave}: la guía AEAT cambió desde la extracción "
                      f"({m['sha256_aeat'][:12]} → {cruce.sha256[:12]})")
    return avisos


def main() -> int:
    ap = argparse.ArgumentParser(description="Regenera módulos Lean, mutación e informes sin llamar a LLM")
    ap.add_argument("normas", nargs="*", help="Claves de normas.py (vacío = todas las que tengan fichas)")
    ap.add_argument("--compilar", action="store_true", help="Ejecuta `lake build` sobre los módulos generados")
    ap.add_argument("--estricto", action="store_true", help="Falla si cambia el SHA-256 del BOE/AEAT")
    a = ap.parse_args()

    claves = a.normas or sorted(
        d.name for d in (RAIZ / "pipeline" / "fichas").iterdir()
        if d.is_dir() and d.name in NORMAS and ficheros_fichas(d)
    )
    if not claves:
        print("No hay fichas en pipeline/fichas/", file=sys.stderr)
        return 1

    fallo = 0
    modulos_lean = ["LeyEspanola.Territorial.FichaDeduccion",
                    "LeyEspanola.Pruebas.DiferencialFichaDeduccion"]
    for clave in claves:
        print(f"=== Regenerando {clave} (sin LLM) ===")
        avisos = comprobar_manifiesto(clave, a.estricto)
        for av in avisos:
            print(f"  [TRAZABILIDAD] {av}", file=sys.stderr)
        if a.estricto and avisos:
            fallo = 1

        cruce = cruce_aeat(clave)
        if cruce.ruta is not None:
            imprimir_cruce(cruce)
            if cruce.paginas_sin_emparejar:
                fallo = 1

        total, ok, fs, lex, als26 = validar(clave)
        print(f"  validación: {ok}/{total} OK, {len(fs)} fallos, {len(lex)} alertas léxicas, "
              f"{len(als26)} alertas 2026")
        for x in fs:
            print(f"  {x}", file=sys.stderr)
        if fs:
            fallo = 1

        destino, informe, nd, ne = generar(clave)
        print(f"  generado: {destino.relative_to(RAIZ)} ({nd} deducciones, {ne} casos)")
        subprocess.run([sys.executable, str(RAIZ / "pipeline" / "mutar.py"), clave],
                       cwd=RAIZ, check=True)
        subprocess.run([sys.executable, str(RAIZ / "pipeline" / "informe.py"), clave],
                       cwd=RAIZ, check=True)
        modulos_lean.append(f"LeyEspanola.Territorial.Fichas.{NORMAS[clave]['modulo']}")
        modulos_lean.append(f"LeyEspanola.Pruebas.Fichas.{NORMAS[clave]['modulo']}")

    if a.compilar:
        print("=== Compilando Lean (diferencial + módulos generados) ===")
        r = subprocess.run(["lake", "build", *modulos_lean], cwd=RAIZ)
        if r.returncode != 0:
            fallo = 1

    return fallo


if __name__ == "__main__":
    sys.exit(main())
