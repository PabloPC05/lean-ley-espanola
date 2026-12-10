#!/usr/bin/env python3
"""El pipeline completo por artículo, con el bucle de corrección:

  1 extraer (+ reparación por el validador determinista)
  2 tests ciegos (otro encargo, sin ver la ficha)
  3 adjudicar cada discrepancia (un tercer encargo con texto, ficha, caso y las dos cuentas):
      «ficha»  → la ficha está mal: se re-extrae el artículo con la observación y se vuelve a 2
      «caso»   → el test ciego está mal: se descarta el caso
      «ambiguo»→ el texto admite las dos lecturas: se anota como duda para revisión humana
  4 tras como mucho 2 rondas, lo que siga discrepando va al informe de revisión humana

  python3 pipeline/ciclo.py balears [art ...]      (sin artículos: todos los de NORMAS[...]["articulos"])

Escribe pipeline/fichas/<norma>/<art>.json, pipeline/informes/<norma>-ciclo.json y, con
generar.py, el módulo Lean y las pruebas.
"""
from __future__ import annotations

import json
import sys
from concurrent.futures import ThreadPoolExecutor

from ciegos import ciegos_articulo
from criterios import triar
from comun import RAIZ, json_de, precepto, preguntar
from extraer import extraer
from normas import NORMAS
from validar import validar_articulo

ADJUDICAR = """Eres el árbitro entre dos lecturas de una deducción autonómica del IRPF. No uses herramientas:
decide SOLO con el texto oficial.

La FICHA es la formalización que se va a usar; se calcula así: si no se cumplen los requisitos o las
condiciones del colectivo (`condiciones`: todos los grupos, y en cada grupo basta una), 0;
cuantía (porcentaje del gasto con base máxima y topes, o importe fijo por unidad con tope, o tipo medio
sobre el importe); los `incrementos` cuya condición se cumple; tope en % de la cuota si lo hay; si la base imponible supera el límite de renta (subido por el primer
`limite_renta.incrementos` cuya condición se cumpla), 0
(o el porcentaje que se conserve); si `compartida` y la ficha se prorratea, la mitad.

FICHA:
{FICHA}

CASO (calculado por otro asesor sin ver la ficha):
{CASO}

La ficha da {OBTENIDO} € y el asesor esperaba {ESPERADO} € («{RAZON}»).

Decide quién tiene razón según el texto:
- "ficha": la ficha está mal (una cifra, un umbral incluido o excluido, un tope o un incremento mal
  puesto, una regla del texto que la ficha no recoge). Di qué campo hay que cambiar y cómo.
- "caso": el asesor se equivocó (leyó mal el texto, usó mal los datos —por ejemplo `unidades`,
  `gasto` o `compartida`— o aplicó una regla que no está en el texto).
- "ambiguo": el texto admite de verdad las dos lecturas.

Responde SOLO con JSON: {{"veredicto": "ficha|caso|ambiguo", "motivo": "una o dos frases",
"correccion": "qué cambiar en la ficha (solo si el veredicto es ficha)"}}

Texto oficial del artículo {ARTICULO}:
<<<
{TEXTO}
>>>
"""


def adjudicar(clave: str, art: dict, caso: dict) -> dict:
    n = NORMAS[clave]
    p = precepto(RAIZ / n["fuente"], art["articulo"])
    ficha = next(d for d in art["deducciones"] if d["id"] == caso["deduccion"])
    ficha_sin_ruido = {k: ficha.get(k) for k in ("id", "nombre", "cuantia", "limite_renta",
                                                   "se_prorratea", "condiciones", "incrementos",
                                                   "requisitos")}
    prompt = ADJUDICAR.format(
        FICHA=json.dumps(ficha_sin_ruido, ensure_ascii=False, indent=1),
        CASO=json.dumps(caso.get("datos"), ensure_ascii=False), OBTENIDO=caso.get("obtenido"),
        ESPERADO=caso.get("importe_esperado"), RAZON=caso.get("razonamiento", ""),
        ARTICULO=art["articulo"], TEXTO=p.texto)
    clave_cache = f"adjudicar-{clave}-{art['articulo']}-{caso['deduccion']}"
    try:
        return json_de(preguntar(prompt, clave_cache, thinking="high"))
    except (ValueError, json.JSONDecodeError):
        return {"veredicto": "ambiguo", "motivo": "el árbitro no devolvió JSON"}


def ciclo_articulo(clave: str, articulo: str, rondas: int = 2) -> dict:
    observaciones: list[str] = []
    historial = []
    art = extraer(clave, articulo)
    for ronda in range(rondas + 1):
        casos = ciegos_articulo(clave, art)
        discrepan = [c for c in casos if c["estado"] == "DISCREPA"]
        veredictos = [(c, adjudicar(clave, art, c)) for c in discrepan]
        ficha_mal = [(c, v) for c, v in veredictos if v.get("veredicto") == "ficha"]
        historial.append({"ronda": ronda, "casos": len(casos),
                          "coinciden": sum(c["estado"] == "coincide" for c in casos),
                          "discrepan": len(discrepan),
                          "veredictos": [{"deduccion": c["deduccion"], "datos": c.get("datos"),
                                          "esperado": c.get("importe_esperado"),
                                          "obtenido": c.get("obtenido"), **v}
                                         for c, v in veredictos]})
        art["casos_ciegos"] = [c["lean"] for c in casos if c["estado"] == "coincide"]
        if not ficha_mal or ronda == rondas:
            break
        nuevas = [f"- Ficha `{c['deduccion']}`: {v.get('motivo')} Corrección: {v.get('correccion')}"
                  for c, v in ficha_mal]
        observaciones += nuevas
        print(f"  {articulo}: ronda {ronda + 1}, {len(ficha_mal)} fichas a corregir", file=sys.stderr)
        art = extraer(clave, articulo, observaciones="\n".join(observaciones))
    art["ciclo"] = historial
    triar(clave, art)
    fallos = validar_articulo(clave, art, set())
    art["validacion"] = fallos
    return art


def main() -> int:
    clave = sys.argv[1]
    arts = sys.argv[2:] or NORMAS[clave]["articulos"]
    destino = RAIZ / "pipeline" / "fichas" / clave
    destino.mkdir(parents=True, exist_ok=True)
    with ThreadPoolExecutor(max_workers=8) as ex:
        resultados = list(ex.map(lambda a: ciclo_articulo(clave, a), arts))
    for r in resultados:
        (destino / f"{r['articulo']}.json").write_text(
            json.dumps(r, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    # resumen de TODOS los artículos de la norma, no solo de los de esta ejecución
    resultados = [json.loads(f.read_text(encoding="utf-8")) for f in sorted(destino.glob("*.json"))]
    tot = coinc = fichas_mal = caso_mal = ambiguo = 0
    for r in resultados:
        ult = r["ciclo"][-1]
        tot += ult["casos"]
        coinc += ult["coinciden"]
        for v in ult["veredictos"]:
            fichas_mal += v.get("veredicto") == "ficha"
            caso_mal += v.get("veredicto") == "caso"
            ambiguo += v.get("veredicto") == "ambiguo"
    rondas = sum(len(r["ciclo"]) - 1 for r in resultados)
    print(f"casos ciegos (última ronda): {coinc}/{tot} coinciden; discrepancias: "
          f"{fichas_mal} ficha mal, {caso_mal} caso mal, {ambiguo} ambiguas; "
          f"re-extracciones: {rondas}; validación: "
          f"{sum(bool(r['validacion']) for r in resultados)} artículos con fallos")
    (RAIZ / "pipeline" / "informes" / f"{clave}-ciclo.json").write_text(
        json.dumps([{"articulo": r["articulo"], "ciclo": r["ciclo"], "validacion": r["validacion"]}
                    for r in resultados], ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    return 0


if __name__ == "__main__":
    sys.exit(main())
