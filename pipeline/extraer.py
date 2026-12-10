#!/usr/bin/env python3
"""Paso 1 del pipeline: el modelo extrae una ficha JSON por deducción de cada artículo.

  python3 pipeline/extraer.py balears 3 3bis 4 4bis ...

Lo que la guía de la AEAT afirma y el artículo no dice no se convierte en una cifra de la ficha (su
evidencia sería una frase del BOE que no existe): se declara en `dudas` con `solo_en_guia: true` y el
contraste lo formaliza como criterio documentado «solo en la guía».
"""
from __future__ import annotations

import argparse
import json
import sys

from comun import RAIZ, json_de, precepto, preguntar
from normas import NORMAS
from validar import detectar_disparadores_lexicos, validar_articulo

REPARAR = """Tu respuesta anterior fue este JSON:

{JSON}

Un comprobador automático ha encontrado estos fallos:

{FALLOS}

Corrige SOLO lo que señalan (copia las evidencias carácter a carácter del texto de ESTA unidad,
asegúrate de que cada campo numérico tiene su propia evidencia con esa ruta exacta, no pongas campos
de cuantía incompatibles con el tipo, añade los apartados que faltan, rellena los campos de
integración o explica en `disparadores_no_aplicables` por qué un disparador léxico no aplica, y pon
`encaja: false` con su motivo si la cifra no está en el texto) y devuelve el JSON completo corregido,
sin nada más. Si un extremo solo lo dice la guía de la AEAT y no este artículo, no inventes su
evidencia: anótalo en `dudas` con `solo_en_guia: true` (regla 11 bis del encargo)."""

PROMPT = (RAIZ / "pipeline" / "prompts" / "extraer.md").read_text(encoding="utf-8")


OBSERVAR = """Un árbitro que comparó tu ficha anterior con casos calculados a mano o con la guía de la AEAT ha visto estos errores.
Tenlos en cuenta al hacer la ficha de nuevo:

{OBS}

Si una observación viene de la guía de la AEAT y este artículo no dice nada de ese extremo, no la
conviertas en cifra, requisito ni evidencia del BOE: anótala en `dudas` con `solo_en_guia: true` y el
`texto` empezando por «Solo en la guía de la AEAT:»."""


def declarar_solo_en_guia(ficha: dict) -> dict:
    """Deja cada duda con su marca booleana `solo_en_guia`: el extremo que afirma la guía de la AEAT y
    el artículo no dice se declara ahí (el contraste lo formaliza como criterio documentado) en vez de
    acabar como cifra sin evidencia o como aviso sin dueño."""
    for du in ficha.get("dudas") or []:
        if not isinstance(du, dict):
            continue
        texto = (du.get("texto") or "").strip().lower()
        du["solo_en_guia"] = (du.get("solo_en_guia") is True
                              or texto.startswith("solo en la guía"))
    return ficha


def extraer(clave_norma: str, articulo: str, usar_cache: bool = True, thinking: str = "low",
            observaciones: str = "") -> dict:
    n = NORMAS[clave_norma]
    p = precepto(RAIZ / n["fuente"], articulo)
    prompt = (PROMPT.replace("{ARTICULO}", articulo)
              .replace("{APARTADOS}", ", ".join(f'"{a}"' for a in p.apartados()))
              .replace("{COMUNIDAD}", n["comunidad"]).replace("{NORMA}", n["titulo"])
              .replace("{TEXTO}", p.texto))
    if observaciones:
        prompt += "\n\n" + OBSERVAR.replace("{OBS}", observaciones)
    resp = preguntar(prompt, f"extraer-{clave_norma}-{articulo}", thinking=thinking,
                     usar_cache=usar_cache)
    ficha = json_de(resp)
    ficha["articulo"] = articulo
    ficha["reparaciones"] = 0
    declarar_solo_en_guia(ficha)
    for intento in range(2):
        fallos = validar_articulo(clave_norma, ficha, set())
        lex = detectar_disparadores_lexicos(clave_norma, ficha) if intento == 0 else []
        avisos = list(fallos) + [
            f"DISPARADOR LÉXICO `{a['disparador']}` («{a['coincidencia']}»): {a['motivo']}. "
            f"Rellena el campo correspondiente o añádelo a `disparadores_no_aplicables` con su motivo."
            for a in lex
        ]
        if not avisos:
            break
        print(f"  {articulo}: reparación {intento + 1} por {len(fallos)} fallos y "
              f"{len(lex)} disparadores léxicos", file=sys.stderr)
        anterior = {k: v for k, v in ficha.items() if k != "reparaciones"}
        reparar = (prompt + "\n\n" + REPARAR.replace("{JSON}", json.dumps(anterior, ensure_ascii=False))
                   .replace("{FALLOS}", "\n".join(f"- {x}" for x in avisos)))
        resp = preguntar(reparar, f"reparar-{clave_norma}-{articulo}", thinking=thinking,
                         usar_cache=usar_cache)
        n_rep = ficha["reparaciones"] + 1
        ficha = json_de(resp)
        ficha["articulo"] = articulo
        ficha["reparaciones"] = n_rep
        declarar_solo_en_guia(ficha)
    return ficha


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("norma")
    ap.add_argument("articulos", nargs="+")
    ap.add_argument("--sin-cache", action="store_true")
    ap.add_argument("--thinking", default="low")
    a = ap.parse_args()
    destino = RAIZ / "pipeline" / "fichas" / a.norma
    destino.mkdir(parents=True, exist_ok=True)
    for art in a.articulos:
        try:
            f = extraer(a.norma, art, not a.sin_cache, a.thinking)
        except (ValueError, json.JSONDecodeError) as e:
            print(f"{art}: respuesta sin JSON válido ({e})", file=sys.stderr)
            continue
        (destino / f"{art}.json").write_text(json.dumps(f, ensure_ascii=False, indent=2) + "\n",
                                             encoding="utf-8")
        print(f"{art}: {len(f.get('deducciones', []))} fichas")
    return 0


if __name__ == "__main__":
    sys.exit(main())
