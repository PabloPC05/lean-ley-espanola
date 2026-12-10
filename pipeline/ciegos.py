#!/usr/bin/env python3
"""Paso 4 del pipeline: tests ciegos. Otro encargo al modelo, que NO ve las fichas, calcula casos a
partir del texto; el pipeline los evalúa con la ficha y lista las discrepancias.

  python3 pipeline/ciegos.py balears            → pipeline/informes/balears-ciegos.json y resumen

Un caso en el que la ficha y el cálculo ciego coinciden pasa a `LeyEspanola/Pruebas/Fichas/`. Una
discrepancia es un hallazgo: la ficha está mal, el cálculo ciego está mal o el texto es ambiguo. Se
adjudica (persona o modelo más fuerte) y se corrige la ficha o se anota la duda.
"""
from __future__ import annotations

import json
import sys
from concurrent.futures import ThreadPoolExecutor

import os

from comun import RAIZ, ficheros_fichas, json_de, precepto, preguntar
from modelo import Situacion, cent, de_json, lean_cent_val, lean_situacion, pb
from normas import NORMAS

PROMPT = """Eres un asesor fiscal que comprueba deducciones autonómicas del IRPF. No uses herramientas:
trabaja SOLO con el texto oficial de abajo.

Para cada deducción de la lista, inventa {N} casos concretos (al menos uno de alguien que NO pertenece
al colectivo de esa deducción, si la deducción es para un colectivo) y calcula a mano el importe de la
deducción que corresponde según el texto. Busca casos que pongan a prueba los límites: renta justo en
el umbral y un céntimo por encima, gasto que supera el tope, varios hijos, tributación conjunta, dos
progenitores que se reparten la deducción.

Cada caso es la declaración de UN contribuyente (o de la unidad familiar si es conjunta) y se describe
con estos datos (los que no uses déjalos fuera):
- "gasto": euros TOTALES de gasto, inversión, donación o ayuda que ese contribuyente ha satisfecho o
  integrado en el ejercicio y que dan derecho a la deducción, sumando todas las unidades (o el importe
  al que se aplica el tipo medio). No lo repartas tú: si hay dos con derecho, usa "compartida".
- "unidades": cuántas unidades del tipo que indica la lista hay en el caso (1 si no aplica). Lee bien
  qué es una unidad para cada deducción.
- "conjunta": true si es tributación conjunta.
- "base_imponible": euros de la renta que la norma compara con su límite.
- "requisitos": false si el caso incumple algún requisito que no es una cifra (por defecto true).
- "compartida": true SOLO si el texto ordena repartir la deducción por partes iguales y en el caso hay
  dos contribuyentes con derecho que la reparten; el importe esperado es entonces la parte de uno.
- "cuota_integra_autonomica": euros de cuota íntegra autonómica (solo importa si la deducción tiene un
  límite en porcentaje de la cuota).
- "tipo_medio": tipo medio de gravamen en % (por ejemplo 15.5).
- "edad": años cumplidos de la persona que la deducción mira (por defecto 40).
- "grado_discapacidad": % de discapacidad de la persona que la deducción mira (por defecto 0).
- "hijos": número de hijos que la norma cuenta (por defecto 0).
- "habitantes_municipio": habitantes del municipio de residencia (por defecto 100000).
- "familia_numerosa", "familia_numerosa_especial", "monoparental": true o false (por defecto false).

El importe esperado es el del ejercicio que se declara: si la deducción se reparte entre varios
ejercicios, solo la parte de este. Si una deducción tiene variantes para colectivos, el importe es el
de la ficha que se te pide, no el de la más favorable.
No apliques el límite general de que la cuota líquida no puede ser negativa ni el orden entre
deducciones: se aplican después, al sumar todas. No uses casos que dependan de prorrateos por días o
meses ni de reglas que no puedas expresar con estos datos.

Responde SOLO con JSON:
{{"casos": [{{"deduccion": "id de la lista", "datos": {{...}}, "importe_esperado": 123.45,
  "razonamiento": "cuenta en una línea"}}]}}

Deducciones (id: descripción):
{LISTA}

Texto oficial del artículo {ARTICULO} ({COMUNIDAD}):
<<<
{TEXTO}
>>>
"""


def situacion(datos: dict) -> Situacion:
    return Situacion(
        gasto=cent(round(float(datos.get("gasto", 0)), 2)),
        unidades=int(datos.get("unidades", 1)),
        conjunta=bool(datos.get("conjunta", False)),
        baseImponible=cent(round(float(datos.get("base_imponible", 0)), 2)),
        requisitos=bool(datos.get("requisitos", True)),
        compartida=bool(datos.get("compartida", False)),
        cotitulares=int(datos.get("cotitulares", 1)),
        cuotaIntegraAutonomica=cent(round(float(datos.get("cuota_integra_autonomica", 0)), 2)),
        tipoMedioPB=pb(round(float(datos.get("tipo_medio", 0)), 2)),
        edad=int(datos.get("edad", 40)),
        gradoDiscapacidad=int(datos.get("grado_discapacidad", 0)),
        hijos=int(datos.get("hijos", 0)),
        habitantesMunicipio=int(datos.get("habitantes_municipio", 100000)),
        familiaNumerosa=bool(datos.get("familia_numerosa", False)),
        familiaNumerosaEspecial=bool(datos.get("familia_numerosa_especial", False)),
        monoparental=bool(datos.get("monoparental", False)),
    )


def ciegos_articulo(clave: str, art: dict, n_casos: int = 4) -> list[dict]:
    n = NORMAS[clave]
    deds = [d for d in art["deducciones"] if d.get("encaja")]
    if not deds:
        return []
    p = precepto(RAIZ / n["fuente"], art["articulo"])
    lista = "\n".join(f"- {d['id']}: {d['nombre']}. Una unidad es: "
                      f"{(d.get('cuantia') or {}).get('unidad') or 'no aplica (usa 1)'}. "
                      f"Colectivo o condiciones: {'; '.join(d.get('requisitos') or []) or '—'}"
                      for d in deds)
    prompt = PROMPT.format(N=n_casos, LISTA=lista, ARTICULO=art["articulo"],
                           COMUNIDAD=n["comunidad"], TEXTO=p.texto)
    modelo = os.environ.get("PIPELINE_MODELO_CIEGOS")
    if modelo:
        resp = preguntar(prompt, f"ciegos-{modelo}-{clave}-{art['articulo']}", modelo=modelo,
                         thinking="high")
    else:
        resp = preguntar(prompt, f"ciegos-{clave}-{art['articulo']}", thinking="high")
    casos = json_de(resp).get("casos", [])
    fichas = {d["id"]: de_json(d) for d in deds}
    out = []
    for c in casos:
        f = fichas.get(c.get("deduccion"))
        if f is None:
            out.append({**c, "articulo": art["articulo"], "estado": "id desconocido"})
            continue
        try:
            s = situacion(c.get("datos") or {})
        except (ValueError, TypeError) as e:
            out.append({**c, "articulo": art["articulo"], "estado": f"datos ilegibles: {e}"})
            continue
        obtenido = f.importe(s)
        esperado = cent(round(float(c.get("importe_esperado", 0)), 2))
        out.append({**c, "articulo": art["articulo"], "obtenido": obtenido / 100,
                    "estado": "coincide" if abs(obtenido - esperado) <= 1 else "DISCREPA",
                    "lean": f"example : {c['deduccion']}.importe {lean_situacion(s)} = "
                            f"{lean_cent_val(obtenido)} := by decide"})
    return out


def main() -> int:
    clave = sys.argv[1]
    arts = [json.loads(p.read_text(encoding="utf-8"))
            for p in ficheros_fichas(RAIZ / "pipeline" / "fichas" / clave)]
    with ThreadPoolExecutor(max_workers=8) as ex:
        res = [c for r in ex.map(lambda a: ciegos_articulo(clave, a), arts) for c in r]
    destino = RAIZ / "pipeline" / "informes" / f"{clave}-ciegos.json"
    destino.write_text(json.dumps(res, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    total = len(res)
    ok = sum(c["estado"] == "coincide" for c in res)
    print(f"{ok}/{total} casos ciegos coinciden con las fichas")
    for c in res:
        if c["estado"] != "coincide":
            print(f"- {c['articulo']}/{c.get('deduccion')}: {c['estado']} esperado "
                  f"{c.get('importe_esperado')} obtenido {c.get('obtenido')} — datos {c.get('datos')}"
                  f" — {c.get('razonamiento', '')[:160]}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
