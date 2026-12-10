"""Paso 4 bis del pipeline: las dudas de cada ficha pasan por el árbitro, que separa las que cambian
el importe (→ un campo de `Criterios` con la lectura alternativa como cambios de la ficha) de las que
son notas. Las comprobaciones deterministas deciden si el criterio se acepta:

  - los cambios dejan una ficha legible;
  - cada cifra nueva está en el texto oficial;
  - la lectura alternativa cambia el importe en alguna situación (si no, no es un criterio).
"""
from __future__ import annotations

import copy
import json
import re

from comun import RAIZ, json_de, normalizar_estricto, precepto, preguntar
from modelo import Situacion, de_json
from normas import NORMAS

PROMPT = """Eres el árbitro de las dudas de una ficha que formaliza una deducción autonómica del IRPF. No
uses herramientas: decide SOLO con el texto oficial.

FICHA (lectura adoptada):
{FICHA}

DUDAS anotadas por quien hizo la ficha:
{DUDAS}

Para cada duda decide si el texto admite de verdad otra lectura razonable que cambie el IMPORTE de la
deducción en algún caso. Si no la admite, o solo afecta a requisitos documentales o a algo que la ficha
no calcula, `cambia_resultado` es false.

Si la admite, describe la lectura alternativa como cambios sobre la ficha: un objeto cuyas claves son
rutas de campos de la ficha ("cuantia.tope_por_unidad", "cuantia.tope_individual",
"limite_renta.incluye_umbral", "se_prorratea", "condiciones", "incrementos", …) y cuyos valores son
los nuevos valores JSON. Usa solo cifras que estén en el texto.

Responde SOLO con JSON:
{{"dudas": [{{"duda": 0, "cambia_resultado": true,
  "criterio": "nombreLowerCamelCaseSinTildes",
  "pregunta": "qué no resuelve el texto, en una frase",
  "lectura_adoptada": "la de la ficha, en una frase",
  "lectura_alternativa": "la otra, en una frase",
  "cambios": {{"cuantia.tope_por_unidad": null, "cuantia.tope_individual": 660}},
  "caso": "un ejemplo concreto en español llano con las dos cifras resultantes"}}]}}

Texto oficial ({ARTICULO}):
<<<
{TEXTO}
>>>
"""


def poner(d: dict, ruta: str, valor) -> None:
    partes = re.findall(r"[^.\[\]]+|\[\d+\]", ruta)
    obj = d
    for i, p in enumerate(partes):
        ultimo = i == len(partes) - 1
        clave = int(p[1:-1]) if p.startswith("[") else p
        if ultimo:
            obj[clave] = valor
        else:
            if isinstance(clave, str) and (clave not in obj or obj[clave] is None):
                obj[clave] = {}
            obj = obj[clave]


def situaciones_amplias(f) -> list[Situacion]:
    from generar import casos
    out = casos(f, {})
    for g in (100_00, 2000_00, 20_000_00, 1_000_000_00):
        for u in (1, 2, 3):
            for cj in (False, True):
                for comp in (False, True):
                    for b in (15_000_00, 40_000_00, 90_000_00):
                        out.append(Situacion(gasto=g, unidades=u, conjunta=cj, compartida=comp,
                                             baseImponible=b, cuotaIntegraAutonomica=5000_00,
                                             tipoMedioPB=1500, hijos=u))
    return out


def triar(clave: str, art: dict) -> None:
    """Añade `criterios` a cada ficha que encaja y tiene dudas."""
    from validar import campos_numericos, contiene_numero
    n = NORMAS[clave]
    p = precepto(RAIZ / n["fuente"], art["articulo"])
    texto = normalizar_estricto(p.texto)
    for d in art["deducciones"]:
        d["criterios"] = []
        if not d.get("encaja") or not d.get("dudas"):
            continue
        ficha = {k: d.get(k) for k in ("id", "cuantia", "limite_renta", "se_prorratea",
                                       "base_maxima_por_unidad", "reparto_ejercicios",
                                       "condiciones", "incrementos", "requisitos")}
        prompt = PROMPT.format(FICHA=json.dumps(ficha, ensure_ascii=False, indent=1),
                               DUDAS="\n".join(f"{i}. {du['texto']} Caso: {du['caso']}"
                                               for i, du in enumerate(d["dudas"])),
                               ARTICULO=art["articulo"], TEXTO=p.texto)
        try:
            resp = json_de(preguntar(prompt, f"criterios-{clave}-{art['articulo']}-{d['id']}",
                                     thinking="high"))
        except (ValueError, json.JSONDecodeError):
            continue
        base = de_json(d)
        sits = situaciones_amplias(base)
        for r in resp.get("dudas", []):
            if not r.get("cambia_resultado") or not r.get("cambios"):
                continue
            alt = copy.deepcopy(d)
            try:
                for ruta, v in r["cambios"].items():
                    poner(alt, ruta, v)
                falt = de_json(alt)
            except (ValueError, KeyError, TypeError, IndexError, AttributeError):
                r["rechazo"] = "los cambios no dejan una ficha legible"
                d.setdefault("criterios_rechazados", []).append(r)
                continue
            nuevas = [(ruta, v) for ruta, v, pct in campos_numericos(alt)
                      if not contiene_numero(texto, v, pct)]
            if nuevas:
                r["rechazo"] = f"cifras que no están en el texto: {nuevas}"
                d.setdefault("criterios_rechazados", []).append(r)
                continue
            try:
                dif = next((s for s in sits if base.importe(s) != falt.importe(s)), None)
            except (ValueError, TypeError) as e:
                r["rechazo"] = f"la lectura alternativa no se puede calcular ({e})"
                d.setdefault("criterios_rechazados", []).append(r)
                continue
            if dif is None:
                r["rechazo"] = "la lectura alternativa no cambia el importe en ningún caso"
                d.setdefault("criterios_rechazados", []).append(r)
                continue
            nombre = re.sub(r"[^A-Za-z0-9]", "", r.get("criterio") or "criterio") or "criterio"
            nombre = nombre[0].lower() + nombre[1:]
            r["criterio"] = nombre
            d["criterios"].append(r)
        d["criterios"] = d["criterios"][:3]  # 2^3 ramas como mucho; el resto queda como duda
