#!/usr/bin/env python3
"""Paso 5 del pipeline: pruebas de mutación. Cambia cada cifra y cada regla de cada ficha y mira si
algún caso (los de borde que escribe generar.py y los ciegos acordados) lo detecta. Un mutante que
sobrevive es una parte de la ficha que ningún caso comprueba.

  python3 pipeline/mutar.py balears            → resumen y mutantes supervivientes

Se evalúa con el espejo de `modelo.py`. El espejo coincide con el Lean en todos esos casos (el kernel
lo comprueba al compilar), así que un caso que distingue al mutante en el espejo lo distingue también
en Lean siempre que el mutante sea una ficha válida de la plantilla.
"""
from __future__ import annotations

import copy
import json
import re
import sys

from comun import RAIZ, ficheros_fichas
from generar import casos
from modelo import Ficha, Situacion, de_json

CAMPOS_CENT = ("baseMaxima", "topeIndividual", "topeConjunto", "topePorUnidad", "importeBase",
               "porUnidad", "tope", "limInd", "limConj", "desde", "baseMaxPorUnidad")


def mutantes(f: Ficha) -> list[tuple[str, Ficha]]:
    out = []
    for k in CAMPOS_CENT:
        v = getattr(f, k)
        if v is not None:
            opciones = [(f"{k}+1€", v + 100), (f"{k}-1€", max(v - 100, 0))]
            if k != "porUnidad":
                opciones.append((f"sin {k}", None))
            for nombre, nv in opciones:
                m = copy.deepcopy(f)
                setattr(m, k, nv)
                out.append((nombre, m))
    for k in ("porcentajePB", "topeCuota", "siSupera"):
        v = getattr(f, k)
        if v is not None:
            for nombre, nv in ((f"{k}+1pt", v + 100), (f"{k}-1pt", max(v - 100, 0))):
                m = copy.deepcopy(f)
                setattr(m, k, nv)
                out.append((nombre, m))
            if k != "porcentajePB":
                m = copy.deepcopy(f)
                setattr(m, k, None)
                out.append((f"sin {k}", m))
    for i, (h, incl, p) in enumerate(f.tramos):
        if h is not None:
            m = copy.deepcopy(f)
            m.tramos[i] = (h + 100, incl, p)
            out.append((f"tramo{i}.hasta+1€", m))
    if f.limInd is not None or f.limConj is not None:
        m = copy.deepcopy(f)
        m.incluye = not f.incluye
        out.append(("umbral incluido↔excluido", m))
    for gi, g in enumerate(f.condiciones):
        m = copy.deepcopy(f)
        del m.condiciones[gi]
        out.append((f"sin condiciones[{gi}]", m))
        for ci, c in enumerate(g):
            if c.dato in ("familia_numerosa", "familia_numerosa_especial", "monoparental"):
                continue
            for nombre, nv in ((f"condiciones[{gi}][{ci}]+1", c.valor + 1),
                               (f"condiciones[{gi}][{ci}]-1", max(c.valor - 1, 0))):
                m = copy.deepcopy(f)
                m.condiciones[gi][ci].valor = nv
                out.append((nombre, m))
            m = copy.deepcopy(f)
            cc = m.condiciones[gi][ci]
            cc.comparacion = {"menor_que": "hasta", "hasta": "menor_que", "desde": "mayor_que",
                              "mayor_que": "desde"}[cc.comparacion]
            out.append((f"condiciones[{gi}][{ci}] estricta↔no estricta", m))
    for ii, (si, p) in enumerate(f.incrementos):
        m = copy.deepcopy(f)
        del m.incrementos[ii]
        out.append((f"sin incrementos[{ii}]", m))
        m = copy.deepcopy(f)
        m.incrementos[ii] = (si, p + 100)
        out.append((f"incrementos[{ii}]+1pt", m))
    for ii, (si, p) in enumerate(f.incLimite):
        m = copy.deepcopy(f)
        del m.incLimite[ii]
        out.append((f"sin limite.incrementos[{ii}]", m))
        m = copy.deepcopy(f)
        m.incLimite[ii] = (si, p + 100)
        out.append((f"limite.incrementos[{ii}]+1pt", m))
    if f.reparto != 1:
        m = copy.deepcopy(f)
        m.reparto = f.reparto + 1
        out.append(("reparto+1", m))
    if f.desde is not None:
        m = copy.deepcopy(f)
        m.desdeIncluido = not f.desdeIncluido
        out.append(("mínimo incluido↔excluido", m))
    m = copy.deepcopy(f)
    m.prorratea = not f.prorratea
    out.append(("prorrateo cambiado", m))
    return out


def situacion_de_lean(linea: str) -> Situacion:
    """Lee la `Situacion` de una línea `example : id.importe { … } = … := by decide`."""
    cuerpo = re.search(r"\.importe (\{.*?\}) =", linea).group(1)
    s = Situacion()
    for k, v in re.findall(r"(\w+) := ([^,}]+)", cuerpo):
        v = v.strip()
        if v.startswith("euros "):
            val = int(v.split()[1]) * 100
        elif v.startswith("eurosConCentimos"):
            _, e, c = v.split()
            val = int(e) * 100 + int(c)
        elif v in ("true", "false"):
            val = v == "true"
        else:
            val = int(v)
        setattr(s, k, val)
    return s


def main() -> int:
    clave = sys.argv[1]
    total = muertos = 0
    vivos = []
    for p in ficheros_fichas(RAIZ / "pipeline" / "fichas" / clave):
        art = json.loads(p.read_text(encoding="utf-8"))
        ciegos = art.get("casos_ciegos") or []
        for d in art["deducciones"]:
            if not d.get("encaja"):
                continue
            f = de_json(d)
            sits = casos(f, d) + [situacion_de_lean(l) for l in ciegos
                                  if l.split(" ")[2].split(".")[0] == d["id"]]
            # «cifra sin efecto»: si quitar una cifra del texto no cambia el resultado en una
            # batería amplia de situaciones, la cifra está en el campo equivocado de la ficha.
            sits_amplias = sits + [Situacion(gasto=g, unidades=u, conjunta=cj, baseImponible=b,
                                             cuotaIntegraAutonomica=1_000_000_00, tipoMedioPB=2000)
                                   for g in (100_00, 5000_00, 50_000_00, 1_000_000_00)
                                   for u in (1, 2, 4) for cj in (False, True)
                                   for b in (10_000_00,)]
            for nombre, m in mutantes(f):
                total += 1
                if any(m.importe(s) != f.importe(s) for s in sits):
                    muertos += 1
                elif nombre.startswith("sin ") and all(m.importe(s) == f.importe(s)
                                                       for s in sits_amplias):
                    vivos.append(f"{art['articulo']}/{d['id']}: CIFRA SIN EFECTO ({nombre}): "
                                 "la ficha no la usa nunca; revisar en qué campo va")
                else:
                    vivos.append(f"{art['articulo']}/{d['id']}: {nombre} (falta un caso que lo pruebe)")
    print(f"{muertos}/{total} mutantes detectados ({100 * muertos / max(total, 1):.1f} %)")
    for v in vivos:
        print(f"  sobrevive {v}")
    destino = RAIZ / "pipeline" / "informes" / f"{clave}-mutacion.json"
    destino.write_text(json.dumps({"total": total, "detectados": muertos, "sobreviven": vivos},
                                  ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    return 0


if __name__ == "__main__":
    sys.exit(main())
