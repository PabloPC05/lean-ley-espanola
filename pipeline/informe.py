#!/usr/bin/env python3
"""Paso 6 del pipeline: la cola de revisión humana de una norma, ordenada por prioridad.

  python3 pipeline/informe.py balears      → pipeline/informes/balears-revision.md

Una persona solo mira esto. Lo que no aparece aquí ha pasado todas las comprobaciones.
"""
from __future__ import annotations

import json
import sys

from comun import RAIZ
from generar import clave_orden
from normas import NORMAS


def main() -> int:
    clave = sys.argv[1]
    n = NORMAS[clave]
    sigla = n["sigla"]
    arts = [json.loads(p.read_text(encoding="utf-8"))
            for p in sorted((RAIZ / "pipeline" / "fichas" / clave).glob("*.json"),
                            key=lambda p: clave_orden(p.stem))]
    mut_p = RAIZ / "pipeline" / "informes" / f"{clave}-mutacion.json"
    mut = json.loads(mut_p.read_text(encoding="utf-8")) if mut_p.exists() else None
    fichas = [(a["articulo"], d) for a in arts for d in a["deducciones"]]
    encajan = [x for x in fichas if x[1].get("encaja")]
    ult = [a["ciclo"][-1] for a in arts if a.get("ciclo")]
    casos = sum(u["casos"] for u in ult)
    coinc = sum(u["coinciden"] for u in ult)
    rextr = sum(len(a.get("ciclo", [])) - 1 for a in arts)
    pendientes = [(a["articulo"], v) for a in arts if a.get("ciclo")
                  for v in a["ciclo"][-1]["veredictos"] if v.get("veredicto") in ("ficha", "ambiguo")]
    sin_efecto = [s for s in (mut or {}).get("sobreviven", []) if "CIFRA SIN EFECTO" in s]
    sin_caso = [s for s in (mut or {}).get("sobreviven", []) if "falta un caso" in s]
    dudas = [(art, d["id"], du) for art, d in encajan for du in d.get("dudas") or []]
    vigencia = [(art, d) for art, d in fichas if d.get("ejercicios")]
    no_encaja = [(art, d) for art, d in fichas if not d.get("encaja")]

    def c(art: str) -> str:
        return f"[{sigla} {art}]"

    lineas = [
        f"# Revisión de {n['comunidad']}: lo que el pipeline no ha podido cerrar solo",
        "",
        "## Métricas",
        "",
        f"- Unidades de texto: {len(arts)}. Fichas: {len(fichas)}; caben en la plantilla: "
        f"{len(encajan)} ({100 * len(encajan) / max(len(fichas), 1):.0f} %).",
        f"- Casos ciegos (última ronda): {coinc}/{casos} coinciden "
        f"({100 * coinc / max(casos, 1):.1f} %). Re-extracciones por el árbitro: {rextr}.",
    ]
    if mut:
        lineas.append(f"- Mutación: {mut['detectados']}/{mut['total']} mutantes detectados "
                      f"({100 * mut['detectados'] / max(mut['total'], 1):.1f} %).")
    lineas += ["", "## 1. Discrepancias que el árbitro atribuye a la ficha o al texto (prioridad alta)", ""]
    lineas += [f"- {c(a)} `{v['deduccion']}` ({v['veredicto']}): esperado {v['esperado']} €, ficha "
               f"{v['obtenido']} €. {v.get('motivo', '')} Corrección propuesta: "
               f"{v.get('correccion') or '—'}" for a, v in pendientes] or ["- Ninguna."]
    lineas += ["", "## 2. Cifras sin efecto (prioridad alta: la cifra está en el campo equivocado)", ""]
    lineas += [f"- {s}" for s in sin_efecto] or ["- Ninguna."]
    lineas += ["", "## 3. Deducciones que no caben en la plantilla (formalizar a mano)", ""]
    lineas += [f"- {c(a)} `{d['id']}`: {d.get('motivo_no_encaja')}" for a, d in no_encaja] or ["- Ninguna."]
    lineas += ["", "## 4. Fichas con vigencia limitada a ciertos ejercicios", ""]
    lineas += [f"- {c(a)} `{d['id']}`: {d['ejercicios']}" for a, d in vigencia] or ["- Ninguna."]
    lineas += ["", "## 5. Dudas anotadas (posibles `Criterios`)", ""]
    lineas += [f"- {c(a)} `{i}`: {du['texto']} Caso: {du['caso']}" for a, i, du in dudas] or ["- Ninguna."]
    if sin_caso:
        lineas += ["", "## 6. Mutantes sin caso que los detecte", ""] + [f"- {s}" for s in sin_caso]
    destino = RAIZ / "pipeline" / "informes" / f"{clave}-revision.md"
    destino.write_text("\n".join(lineas) + "\n", encoding="utf-8")
    print(f"{destino.relative_to(RAIZ)}: {len(pendientes)} discrepancias, {len(sin_efecto)} cifras "
          f"sin efecto, {len(no_encaja)} a mano, {len(vigencia)} con vigencia, {len(dudas)} dudas")
    return 0


if __name__ == "__main__":
    sys.exit(main())
