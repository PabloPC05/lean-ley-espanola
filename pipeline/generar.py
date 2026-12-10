#!/usr/bin/env python3
"""Paso 3 del pipeline: fichas validadas → módulo Lean, sin escribir aritmética nueva.

  python3 pipeline/generar.py balears   → LeyEspanola/Territorial/Fichas/IllesBalears.lean
                                          + pipeline/informes/balears-manual.md (lo que no encaja)

Cada ficha que encaja da una `def` de tipo `Ficha` con su docstring (citas, requisitos que se dan
por acreditados, evidencias literales de cada cifra, metadatos de integración, ejemplos AEAT con URL,
dudas) y casos `example … := by decide` en los bordes, más los ejemplos numéricos oficiales extraídos
del Manual práctico de la AEAT compilados directamente en el módulo generado.
"""
from __future__ import annotations

import copy
import itertools
import json
import re
import sys
from pathlib import Path

from aeat import cruce_aeat
from comun import CORTE_VIGENCIA_2025, RAIZ, ficheros_fichas, sha256_fichero
from criterios import poner, situaciones_amplias
from modelo import SCHEMA_VERSION, Situacion, de_json, lean_cent_val, lean_ficha, lean_situacion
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
    sb = Situacion(gasto=1000_00, baseImponible=base_renta, cuotaIntegraAutonomica=5000_00,
                   tipoMedioPB=1500)
    for g in f.condiciones:  # la situación base pertenece al colectivo
        if not any(c.cumple(sb) for c in g):
            g[0].aplicar(sb, True)
    b = dict(vars(sb))
    bordes = []
    for g in f.condiciones:  # cada condición, sola en su grupo, justo dentro y justo fuera
        for c in g:
            for dentro in (True, False):
                x = Situacion(**b)
                for otra in g:
                    otra.aplicar(x, False)
                c.aplicar(x, dentro)
                bordes.append(x)
    for si, p in f.incLimite:  # el umbral incrementado, justo en el borde, dentro y fuera del colectivo
        for c in si:
            for lim, conj in ((f.limInd, False), (f.limConj, True)):
                if lim is None:
                    continue
                u = lim * p // 10000
                for dentro in (True, False):
                    for renta in (u, u + 1):
                        x = Situacion(**{**b, "conjunta": conj, "baseImponible": renta})
                        for otra in si:
                            otra.aplicar(x, False)
                        c.aplicar(x, dentro)
                        bordes.append(x)
    for si, _ in f.incrementos:  # cada incremento, con y sin su condición
        for c in si:
            for dentro in (True, False):
                x = Situacion(**b)
                for otra in si:
                    otra.aplicar(x, False)
                c.aplicar(x, dentro)
                bordes.append(x)
    out = bordes + [Situacion(**b),
           Situacion(**{**b, "gasto": 1_000_000_00, "unidades": 2}),
           Situacion(**{**b, "requisitos": False})]
    if f.topePorUnidad is not None or f.tipo == "fija":
        out.append(Situacion(**{**b, "gasto": 1_000_000_00, "unidades": 3}))
    if f.importeBase is not None:
        out += [Situacion(**{**b, "unidades": 1}), Situacion(**{**b, "unidades": 3})]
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
    if f.baseMaxPorUnidad is not None:
        for u in (1, 2, 3):
            out.append(Situacion(**{**b, "gasto": f.baseMaxPorUnidad * u + 100_00, "unidades": u}))
    vistos, unicos = set(), []
    for s in out:
        k = tuple(vars(s).items())
        if k not in vistos:
            vistos.add(k)
            unicos.append(s)
    return unicos


def condicion_texto(c: dict) -> str:
    nombre = c["dato"].replace("_", " ")
    if c["dato"] in ("familia_numerosa", "familia_numerosa_especial", "monoparental"):
        return nombre
    comp = {"menor_que": "menor que", "hasta": "como mucho", "desde": "al menos",
            "mayor_que": "mayor que"}.get(c.get("comparacion"), c.get("comparacion"))
    return f"{nombre} {comp} {c['valor']}"


def docstring_ficha(sigla: str, d: dict, ejemplos_aeat: list[dict] | None = None) -> str:
    citas = " ".join(cita(sigla, a) for a in d["apartados"])
    partes = [f"{citas} {limpiar(d['nombre'])}."]
    if d.get("ejercicios"):
        partes.append(f"\n\nSolo para los ejercicios {', '.join(map(str, d['ejercicios']))}: "
                      "fuera de ellos no se aplica (la ficha no lo comprueba).")
    integ = []
    grupo = d.get("grupo_exclusion") or d.get("variante_de")
    if grupo:
        integ.append(f"grupo de exclusión mutua `{grupo}`")
    if d.get("incompatible_con"):
        integ.append("incompatible con " + ", ".join(f"`{limpiar(str(x))}`" for x in d["incompatible_con"]))
    if d.get("arrastre_ejercicios"):
        integ.append(f"arrastre de exceso en los {d['arrastre_ejercicios']} ejercicios siguientes")
    if integ:
        partes.append("\n\nIntegración en la cuota autonómica: " + "; ".join(integ) + ".")
    if d.get("condiciones"):
        partes.append("\n\nCondiciones del colectivo que comprueba el kernel (todas las líneas; en "
                      "cada línea basta una):\n" + "\n".join(
                          "* " + " o ".join(condicion_texto(c) for c in g)
                          for g in d["condiciones"] if g))
    if (d.get("limite_renta") or {}).get("incrementos"):
        partes.append("\n\nLímite de renta incrementado para colectivos (se aplica el primero que se "
                      "cumple):\n" + "\n".join(
                          f"* +{i['aumento_porcentaje']} % si " +
                          " o ".join(condicion_texto(c) for c in i["si"])
                          for i in d["limite_renta"]["incrementos"]))
    if d.get("incrementos"):
        partes.append("\n\nIncrementos de la cuantía:\n" + "\n".join(
            f"* +{i['aumento_porcentaje']} % si " + " o ".join(condicion_texto(c) for c in i["si"])
            for i in d["incrementos"]))
    if d.get("requisitos"):
        partes.append("\n\nRequisitos que se dan por acreditados en `Situacion.requisitos`:\n" +
                      "\n".join(f"* {limpiar(r)}" for r in d["requisitos"]))
    if d.get("evidencias"):
        partes.append("\n\nCifras y su texto literal:\n" + "\n".join(
            f"* `{e['campo']}`: «{limpiar(e['literal'])}»" for e in d["evidencias"]))
    if ejemplos_aeat:
        urls = list(dict.fromkeys(
            (e.get("url") or "", e.get("fecha") or "") for e in ejemplos_aeat if e.get("url")
        ))
        fuentes_ej = "; ".join(
            f"{u}" + (f" (consultado el {fe})" if fe else "") for u, fe in urls
        )
        partes.append(f"\n\nEjemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT "
                      f"compilados a continuación ({len(ejemplos_aeat)})."
                      + (f"\nFuente: {fuentes_ej}." if fuentes_ej else ""))
    en_criterio = {r.get("duda") for r in d.get("criterios") or []}
    for i, du in enumerate(d.get("dudas") or []):
        if i in en_criterio:
            continue
        partes.append(f"\n\nDuda: {limpiar(du['texto'])}\nCaso: {limpiar(du['caso'])}\n"
                      f"Fuente: {citas}.")
    return "/-- " + "".join(partes) + " -/"


def generar(clave: str) -> tuple[Path, Path, int, int]:
    n = NORMAS[clave]
    sigla = n["sigla"]
    fuente_ruta = RAIZ / n["fuente"]
    sha_boe = sha256_fichero(fuente_ruta)
    cruce = cruce_aeat(clave)
    fichas = [json.loads(p.read_text(encoding="utf-8"))
              for p in sorted(ficheros_fichas(RAIZ / "pipeline" / "fichas" / clave),
                              key=lambda p: clave_orden(p.stem))]
    defs, manual, no_form, ejemplos, ejemplos_aeat_total = [], [], [], 0, 0
    campos_criterios: list[str] = []
    usados: set[str] = set()
    for art in fichas:
        for nf in art.get("apartados_no_formalizados") or []:
            no_form.append(f"- {cita(sigla, nf['apartado'])} no formalizado: "
                           f"{limpiar(nf['motivo']).rstrip('.')}.")
        ej_por_ficha: dict[str, list[dict]] = {}
        urls_guia = (art.get("contraste") or {}).get("guia") or []
        fechas_guia = (art.get("contraste") or {}).get("guia_fechas") or {}
        for x in (art.get("contraste") or {}).get("ejemplos", []):
            if x.get("estado") == "coincide" and x.get("ficha") and x.get("lean"):
                if not x.get("url") and urls_guia:
                    x = {**x, "url": urls_guia[0], "fecha": fechas_guia.get(urls_guia[0], "")}
                ej_por_ficha.setdefault(x["ficha"], []).append(x)

        for d in art["deducciones"]:
            if not d.get("encaja"):
                manual.append((art["articulo"], d))
                continue
            f = de_json(d)
            nombre = d["id"]
            crits = d.get("criterios") or []
            ej_aeat = ej_por_ficha.get(nombre, [])
            if not crits:
                bloque = [docstring_ficha(sigla, d, ej_aeat),
                          f"def {nombre} : Ficha :=\n  {lean_ficha(f)}", ""]
            else:
                citas = " ".join(cita(sigla, a) for a in d["apartados"])
                nombres = []
                for r in crits:
                    nc = r["criterio"]
                    if nc in usados:
                        nc = nombre + nc[0].upper() + nc[1:]
                    usados.add(nc)
                    nombres.append(nc)
                    campos_criterios.append(
                        f"  /-- {citas} `{nombre}`: {limpiar(r.get('pregunta', ''))} `true` = "
                        f"{limpiar(r.get('lectura_adoptada', ''))} (adoptada por defecto); `false` = "
                        f"{limpiar(r.get('lectura_alternativa', ''))}\n"
                        f"  Caso: {limpiar(r.get('caso', ''))}\n  Fuente: {citas}"
                        + (f"; {limpiar(r['fuente'])}" if r.get("fuente") else "") + ". -/\n"
                        f"  {nc} : Bool := true")
                ramas = []
                for combo in itertools.product([True, False], repeat=len(crits)):
                    alt = copy.deepcopy(d)
                    for r, adoptada in zip(crits, combo):
                        if not adoptada:
                            for ruta, v in r["cambios"].items():
                                poner(alt, ruta, v)
                    patron = ", ".join("true" if x else "false" for x in combo)
                    ramas.append(f"  | {patron} =>\n    {lean_ficha(de_json(alt)).replace(chr(10), chr(10) + '  ')}")
                cabeza = ", ".join(f"c.{x}" for x in nombres)
                bloque = [docstring_ficha(sigla, d, ej_aeat),
                          f"def {nombre} (c : Criterios := {{}}) : Ficha :=\n  match {cabeza} with\n"
                          + "\n".join(ramas), ""]
                # un caso por criterio en el que las dos lecturas dan importes distintos
                for r, nc in zip(crits, nombres):
                    alt = copy.deepcopy(d)
                    for ruta, v in r["cambios"].items():
                        poner(alt, ruta, v)
                    falt = de_json(alt)
                    dif = next((x for x in situaciones_amplias(f) + situaciones_amplias(falt)
                                if f.importe(x) != falt.importe(x)), None)
                    if dif is not None:
                        bloque.append(f"example : ({nombre} {{ {nc} := false }}).importe "
                                      f"{lean_situacion(dif)} = {lean_cent_val(falt.importe(dif))} := by decide")
                        bloque.append(f"example : {nombre}.importe {lean_situacion(dif)} = "
                                      f"{lean_cent_val(f.importe(dif))} := by decide")
                        ejemplos += 2
            for s in casos(f, d):
                bloque.append(f"example : {nombre}.importe {lean_situacion(s)} = "
                              f"{lean_cent_val(f.importe(s))} := by decide")
                ejemplos += 1
            for x in ej_aeat:
                url_txt = x.get("url") or "Manual práctico de Renta 2025 AEAT"
                fecha_txt = f", consultado el {x['fecha']}" if x.get("fecha") else ""
                bloque.append(
                    f"-- Ejemplo oficial AEAT ({url_txt}{fecha_txt}): «{limpiar(x['cita_guia'])[:160]}»"
                )
                bloque.append(x["lean"])
                ejemplos += 1
                ejemplos_aeat_total += 1
            defs.append("\n".join(bloque))
    modulo = n["modulo"]
    traza_aeat = (f"`{cruce.ruta.relative_to(RAIZ)}` (SHA-256 `{cruce.sha256[:16]}…`, "
                  f"descargado {cruce.fecha_archivo})" if cruce.ruta and cruce.sha256 else "sin guía AEAT")
    cabecera = f"""import LeyEspanola.Territorial.FichaDeduccion

/-!
# Deducciones autonómicas del IRPF de {n['comunidad']}, generadas por el pipeline de fichas

Texto: {n['titulo']} (`{Path(n['fuente']).stem}`), en la redacción de `{n['fuente']}`
(corte de vigencia `{CORTE_VIGENCIA_2025}`, SHA-256 `{sha_boe[:16]}…`; contraste AEAT: {traza_aeat};
esquema `v{SCHEMA_VERSION}`). Citas: `[{sigla} 4bis.1]` = art. 4 bis, apartado 1.

Este módulo lo escribe `pipeline/generar.py` a partir de las fichas versionadas de
`pipeline/fichas/{clave}/`, que han pasado las comprobaciones deterministas de `pipeline/validar.py`
(cada cifra tiene evidencia literal contigua en su unidad del BOE y cada apartado está en una ficha o
en «No formalizado»). No se edita a mano: se corrige la ficha y se regenera con `pipeline/regenerar.py`
sin volver a llamar a ningún modelo.

Formalizado: {len(defs)} deducciones, cada una como `Ficha` de
`LeyEspanola.Territorial.FichaDeduccion`, con {ejemplos} casos comprobados por el kernel
({ejemplos_aeat_total} de ellos ejemplos numéricos oficiales del Manual práctico de la AEAT).

Simplificaciones: las de `LeyEspanola.Territorial.FichaDeduccion` (los requisitos que no son cifras se
dan por acreditados con `Situacion.requisitos`; cada ficha los enumera).
Caso: con `requisitos := false` cualquier deducción de este módulo vale 0 €.
Fuente: [Ley22/2009 46.1.c)].

Pendientes de formalización a mano (no caben en la plantilla; ver
`pipeline/informes/{clave}-manual.md`):
""" + ("\n".join(f"* {cita(sigla, art)} `{d['id']}`: {limpiar(d.get('motivo_no_encaja') or '')}"
                  for art, d in manual) or "* ninguna.") + """

No formalizado:
""" + ("\n".join(no_form) if no_form else "* nada.") + f"""
-/

namespace LeyEspanola.Territorial.Fichas.{modulo}

open LeyEspanola.IRPF
open LeyEspanola.Territorial.FichaDeduccion
open LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA (eurosConCentimos)

"""
    grupos: dict[str, list[str]] = {}
    for art in fichas:
        ids_encajan = {x.get("id") for x in art["deducciones"] if x.get("encaja")}
        for d in art["deducciones"]:
            if not d.get("encaja"):
                continue
            grp = d.get("grupo_exclusion")
            var = d.get("variante_de")
            if grp:
                lst = grupos.setdefault(grp, [])
                if d["id"] not in lst:
                    lst.append(d["id"])
            elif var and var in ids_encajan:
                lst = grupos.setdefault(var, [var])
                if d["id"] not in lst:
                    lst.append(d["id"])
    for base, ids in grupos.items():
        if len(ids) >= 2:
            defs.append(f"/-- Variantes excluyentes del grupo `{base}`: el contribuyente aplica una "
                        f"sola, la más favorable (`mejorDe`). -/\n"
                        f"def {base}Variantes : List Ficha := [{', '.join(ids)}]")
    if campos_criterios:
        defs.insert(0, "/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. "
                       "Las propone el contraste con el Manual de la AEAT o el árbitro del pipeline a "
                       "partir de las dudas de cada ficha, y se aceptan solo si la lectura alternativa "
                       "usa cifras del texto y cambia el importe. -/\nstructure Criterios where\n"
                       + "\n".join(campos_criterios))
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
Los ejemplos numéricos oficiales del Manual de la AEAT están compilados directamente en
`LeyEspanola.Territorial.Fichas.{modulo}`.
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
    orden = ["", "bis", "ter", "quater", "quinquies", "sexties", "septies", "octies",
             "nonies", "decies", "undecies", "duodecies", "terdecies", "quaterdecies",
             "quindecies", "sexdecies", "septendecies", "octodecies", "novodecies"]
    suf = m.group(2)
    return (int(m.group(1)), orden.index(suf) if suf in orden else 99, suf, sub)


def main() -> int:
    destino, informe, nd, ne = generar(sys.argv[1])
    print(f"{destino.relative_to(RAIZ)}: {nd} deducciones, {ne} casos; manual: "
          f"{informe.relative_to(RAIZ)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
