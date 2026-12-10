#!/usr/bin/env python3
"""Paso 3 del pipeline: fichas validadas → módulo Lean, sin escribir aritmética nueva.

  python3 pipeline/generar.py balears   → LeyEspanola/Territorial/Fichas/IllesBalears.lean
                                          + pipeline/informes/balears-manual.md (lo que no encaja)

Cada ficha que encaja da una `def` de tipo `Ficha` con su docstring (citas, requisitos que se dan
por acreditados, evidencias literales de cada cifra, dudas) y casos `example … := by decide` en los
bordes: umbral de renta exacto y un céntimo por encima, topes, conjunta, prorrateo y sin requisitos.
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

from comun import RAIZ
from modelo import Situacion, de_json, lean_cent_val, lean_ficha, lean_situacion
from normas import NORMAS


def cita(sigla: str, apartado: str) -> str:
    return f"[{sigla} {apartado}]"


def limpiar(t: str) -> str:
    """Texto seguro dentro de un docstring de Lean."""
    return re.sub(r"\s+", " ", t.replace("-/", "- /").replace("/-", "/ -")).strip()


def casos(f, d: dict) -> list[Situacion]:
    """Situaciones en los bordes de la ficha."""
    base_renta = 20000_00
    lims = [x for x in (f.limInd, f.limConj) if x is not None]
    if lims:
        base_renta = min(base_renta, min(lims) // 2)
    if f.desde is not None:
        base_renta = max(base_renta, f.desde + 1)
    hastas = [h for h, _, _ in f.tramos if h is not None]
    if hastas:
        base_renta = min(base_renta, hastas[0] // 2)
    b = dict(gasto=1000_00, baseImponible=base_renta, cuotaIntegraAutonomica=5000_00,
             tipoMedioPB=1500)
    out = [Situacion(**b),
           Situacion(**{**b, "gasto": 1_000_000_00, "unidades": 2}),
           Situacion(**{**b, "requisitos": False})]
    if f.topePorUnidad is not None or f.tipo == "fija":
        out.append(Situacion(**{**b, "gasto": 1_000_000_00, "unidades": 3}))
    if f.desde is not None:
        out += [Situacion(**{**b, "baseImponible": f.desde}),
                Situacion(**{**b, "baseImponible": max(f.desde - 1, 0)}),
                Situacion(**{**b, "baseImponible": f.desde + 1})]
    if f.limInd is not None:
        out += [Situacion(**{**b, "baseImponible": f.limInd}),
                Situacion(**{**b, "baseImponible": f.limInd + 1})]
    if f.limConj is not None:
        out += [Situacion(**{**b, "conjunta": True, "baseImponible": f.limConj}),
                Situacion(**{**b, "conjunta": True, "baseImponible": f.limConj + 1})]
    if f.topeConjunto is not None:
        out.append(Situacion(**{**b, "conjunta": True, "gasto": 1_000_000_00}))
    for h in hastas:
        out += [Situacion(**{**b, "baseImponible": h}), Situacion(**{**b, "baseImponible": h + 1})]
    out.append(Situacion(**{**b, "compartida": True}))  # con y sin prorrateo: lo fija la mutación
    if f.topeCuota is not None:
        out.append(Situacion(**{**b, "gasto": 1_000_000_00, "cuotaIntegraAutonomica": 1000_00}))
    vistos, unicos = set(), []
    for s in out:
        k = tuple(vars(s).items())
        if k not in vistos:
            vistos.add(k)
            unicos.append(s)
    return unicos


def docstring_ficha(sigla: str, d: dict) -> str:
    citas = " ".join(cita(sigla, a) for a in d["apartados"])
    partes = [f"{citas} {limpiar(d['nombre'])}."]
    if d.get("ejercicios"):
        partes.append(f"\n\nSolo para los ejercicios {', '.join(map(str, d['ejercicios']))}: "
                      "fuera de ellos no se aplica (la ficha no lo comprueba).")
    if d.get("requisitos"):
        partes.append("\n\nRequisitos que se dan por acreditados en `Situacion.requisitos`:\n" +
                      "\n".join(f"* {limpiar(r)}" for r in d["requisitos"]))
    if d.get("evidencias"):
        partes.append("\n\nCifras y su texto literal:\n" + "\n".join(
            f"* `{e['campo']}`: «{limpiar(e['literal'])}»" for e in d["evidencias"]))
    for du in d.get("dudas") or []:
        partes.append(f"\n\nDuda: {limpiar(du['texto'])}\nCaso: {limpiar(du['caso'])}\n"
                      f"Fuente: {citas}.")
    return "/-- " + "".join(partes) + " -/"


def generar(clave: str) -> tuple[Path, Path, int, int]:
    n = NORMAS[clave]
    sigla = n["sigla"]
    fichas = [json.loads(p.read_text(encoding="utf-8"))
              for p in sorted((RAIZ / "pipeline" / "fichas" / clave).glob("*.json"),
                              key=lambda p: clave_orden(p.stem))]
    defs, manual, no_form, ejemplos = [], [], [], 0
    for art in fichas:
        for nf in art.get("apartados_no_formalizados") or []:
            no_form.append(f"- {cita(sigla, nf['apartado'])} no formalizado: "
                           f"{limpiar(nf['motivo']).rstrip('.')}.")
        for d in art["deducciones"]:
            if not d.get("encaja"):
                manual.append((art["articulo"], d))
                continue
            f = de_json(d)
            nombre = d["id"]
            bloque = [docstring_ficha(sigla, d), f"def {nombre} : Ficha :=\n  {lean_ficha(f)}", ""]
            for s in casos(f, d):
                bloque.append(f"example : {nombre}.importe {lean_situacion(s)} = "
                              f"{lean_cent_val(f.importe(s))} := by decide")
                ejemplos += 1
            defs.append("\n".join(bloque))
    modulo = n["modulo"]
    cabecera = f"""import LeyEspanola.Territorial.FichaDeduccion

/-!
# Deducciones autonómicas del IRPF de {n['comunidad']}, generadas por el pipeline de fichas

Texto: {n['titulo']} (`{Path(n['fuente']).stem}`), en la redacción de `{n['fuente']}`. Citas:
`[{sigla} 4bis.1]` = art. 4 bis, apartado 1.

Este módulo lo escribe `pipeline/generar.py` a partir de las fichas de `pipeline/fichas/{clave}/`, que
ha extraído un modelo y han pasado las comprobaciones deterministas de `pipeline/validar.py` (cada
cifra está literalmente en el texto y cada apartado está en una ficha o en «No formalizado»). No se
edita a mano: se corrige la ficha y se regenera.

Formalizado: {len(defs)} deducciones, cada una como `Ficha` de
`LeyEspanola.Territorial.FichaDeduccion`, con {ejemplos} casos comprobados por el kernel.

Simplificaciones: las de `LeyEspanola.Territorial.FichaDeduccion` (los requisitos que no son cifras se
dan por acreditados con `Situacion.requisitos`; cada ficha los enumera).
Caso: con `requisitos := false` cualquier deducción de este módulo vale 0 €.
Fuente: [Ley22/2009 46.1.c)].

Pendientes de formalización a mano (no caben en la plantilla; ver
`pipeline/informes/{clave}-manual.md`):
""" + "\n".join(f"* {cita(sigla, art)} `{d['id']}`: {limpiar(d.get('motivo_no_encaja') or '')}"
                 for art, d in manual) + """

No formalizado:
""" + ("\n".join(no_form) if no_form else "* nada.") + f"""
-/

namespace LeyEspanola.Territorial.Fichas.{modulo}

open LeyEspanola.IRPF
open LeyEspanola.Territorial.FichaDeduccion
open LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA (eurosConCentimos)

"""
    cuerpo = "\n\n".join(defs)
    destino = RAIZ / "LeyEspanola" / "Territorial" / "Fichas" / f"{modulo}.lean"
    destino.parent.mkdir(parents=True, exist_ok=True)
    destino.write_text(cabecera + cuerpo + f"\n\nend LeyEspanola.Territorial.Fichas.{modulo}\n",
                       encoding="utf-8")
    ciegos = [(art["articulo"], l) for art in fichas for l in art.get("casos_ciegos") or []
              if l.split(" ")[2].split(".")[0] in {d["id"] for d in art["deducciones"] if d.get("encaja")}]
    pruebas = RAIZ / "LeyEspanola" / "Pruebas" / "Fichas" / f"{modulo}.lean"
    pruebas.parent.mkdir(parents=True, exist_ok=True)
    pruebas.write_text(f"""import LeyEspanola.Territorial.Fichas.{modulo}

/-!
# Pruebas ciegas de las deducciones de {n['comunidad']}

Casos calculados por un modelo que NO vio las fichas, solo el texto oficial, y en los que su cuenta
coincide con la de la ficha. Los generan `pipeline/ciclo.py` y `pipeline/generar.py`; las
discrepancias no están aquí: se adjudicaron y corrigieron, o están en el informe de revisión.
{len(ciegos)} casos.
-/

namespace LeyEspanola.Pruebas.Fichas.{modulo}

open LeyEspanola.IRPF
open LeyEspanola.Territorial.FichaDeduccion
open LeyEspanola.Territorial.Fichas.{modulo}
open LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA (eurosConCentimos)

""" + "\n".join(f"-- [{sigla} {a}]\n{l}" for a, l in ciegos) +
                       f"\n\nend LeyEspanola.Pruebas.Fichas.{modulo}\n", encoding="utf-8")
    informe = RAIZ / "pipeline" / "informes" / f"{clave}-manual.md"
    informe.parent.mkdir(parents=True, exist_ok=True)
    informe.write_text(f"# {n['comunidad']}: deducciones para formalizar a mano\n\n" + "\n\n".join(
        f"## {cita(sigla, art)} {d['nombre']} (`{d['id']}`)\n\n{d.get('motivo_no_encaja')}\n\n"
        f"Ficha parcial:\n\n```json\n{json.dumps(d, ensure_ascii=False, indent=2)}\n```"
        for art, d in manual) + "\n", encoding="utf-8")
    return destino, informe, len(defs), ejemplos


def clave_orden(art: str):
    from comun import ORDINALES
    art, _, ord_ = art.partition(".")
    sub = ORDINALES.index(ord_) if ord_ in ORDINALES else -1
    m = re.match(r"(\d+)([a-z]*)", art)
    orden = ["", "bis", "ter", "quater", "quinquies", "sexties", "septies", "octies"]
    suf = m.group(2)
    return (int(m.group(1)), orden.index(suf) if suf in orden else 99, suf, sub)


def main() -> int:
    destino, informe, nd, ne = generar(sys.argv[1])
    print(f"{destino.relative_to(RAIZ)}: {nd} deducciones, {ne} casos; manual: "
          f"{informe.relative_to(RAIZ)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
