#!/usr/bin/env python3
"""Descarga consolidada al corte de vigencia 2025-12-31 desde la API del BOE y auditoría de
menciones a 2026 sobre `fuentes/`.

  python3 pipeline/boe_2025.py --auditar galicia
  python3 pipeline/boe_2025.py --bajar BOE-A-2018-8159 --corte 2025-12-31 --salida fuentes/es-2025/BOE-A-2018-8159.md

La API de legislación consolidada del BOE devuelve todas las versiones históricas de cada bloque con
su atributo `fecha_vigencia` (YYYYMMDD). Este script selecciona la última versión cuya vigencia sea
<= 20251231, blindando el IRPF 2025 contra reformas posteriores (p. ej. Ley 2/2026 de Extremadura o
Ley 4/2026 de Illes Balears).
"""
from __future__ import annotations

import argparse
import re
import sys
import urllib.request
import xml.etree.ElementTree as ET
from pathlib import Path

from comun import CORTE_VIGENCIA_2025, RAIZ, alertas_vigencia_2025, nota_modificacion_boe, precepto
from normas import NORMAS

API_BOE = "https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/{boe_id}"


def _get_xml(url: str) -> ET.Element:
    req = urllib.request.Request(url, headers={
        "Accept": "application/xml",
        "User-Agent": "Mozilla/5.0 (pipeline lean-ley-espanola)",
    })
    with urllib.request.urlopen(req, timeout=60) as r:
        return ET.fromstring(r.read())


def _texto_bloque(elem: ET.Element) -> str:
    lineas: list[str] = []
    for p in elem.iter("p"):
        txt = "".join(p.itertext()).strip()
        if txt:
            cls = p.attrib.get("class", "")
            if cls == "articulo":
                lineas.append(f"###### {txt}")
            elif cls.startswith("nota"):
                lineas.append(f"> <small>{txt}</small>")
            else:
                # Escapa el punto de apartados numerados como hace legalize-es
                txt = re.sub(r"^(\d+)\. ", r"\1\\. ", txt)
                lineas.append(txt)
    return "\n\n".join(lineas)


def seleccionar_version_en_fecha(bloque_xml: ET.Element, corte_yyyymmdd: str) -> ET.Element | None:
    """Devuelve el elemento `<version>` vigente en `corte_yyyymmdd` (última `fecha_vigencia <= corte`)."""
    versiones = list(bloque_xml.findall(".//version"))
    elegible: list[tuple[str, ET.Element]] = []
    for v in versiones:
        fv = (v.attrib.get("fecha_vigencia") or "00000000").strip()
        if fv <= corte_yyyymmdd:
            elegible.append((fv, v))
    if not elegible:
        return None
    elegible.sort(key=lambda x: x[0])
    return elegible[-1][1]


def descargar_corte(boe_id: str, corte: str = CORTE_VIGENCIA_2025,
                    solo_bloques: list[str] | None = None) -> str:
    corte_num = corte.replace("-", "")
    indice = _get_xml(f"{API_BOE.format(boe_id=boe_id)}/texto/indice")
    bloques = [b.findtext("id") for b in indice.findall(".//bloque") if b.findtext("id")]
    if solo_bloques:
        bloques = [b for b in bloques if b in set(solo_bloques)]
    salida = [
        "---",
        f'id: "{boe_id}"',
        f'corte_vigencia: "{corte}"',
        f'source: "{API_BOE.format(boe_id=boe_id)}"',
        "---",
        "",
    ]
    for bid in bloques:
        bxml = _get_xml(f"{API_BOE.format(boe_id=boe_id)}/texto/bloque/{bid}")
        ver = seleccionar_version_en_fecha(bxml, corte_num)
        if ver is None:
            continue  # bloque añadido después del corte (p. ej. en 2026)
        txt = _texto_bloque(ver)
        if txt:
            salida.append(txt)
            salida.append("")
    return "\n".join(salida)


def auditar_norma(clave: str) -> list[tuple[str, list[str]]]:
    n = NORMAS[clave]
    fuente = RAIZ / n["fuente"]
    hallazgos: list[tuple[str, list[str]]] = []
    for art in n["articulos"]:
        p = precepto(fuente, art)
        nota = nota_modificacion_boe(fuente, art)
        als = alertas_vigencia_2025(p.texto, nota)
        if als:
            hallazgos.append((art, als))
    return hallazgos


def main() -> int:
    ap = argparse.ArgumentParser(description="Corte consolidado 2025-12-31 y auditoría de menciones 2026")
    ap.add_argument("--auditar", choices=sorted(NORMAS), help="Audita una norma de normas.py contra menciones a 2026")
    ap.add_argument("--bajar", help="ID BOE a descargar en su redacción vigente al corte (p. ej. BOE-A-2018-8159)")
    ap.add_argument("--corte", default=CORTE_VIGENCIA_2025, help="Fecha de corte YYYY-MM-DD (defecto 2025-12-31)")
    ap.add_argument("--bloques", nargs="*", help="Solo estos IDs de bloque del BOE (p. ej. a1 a2 a3)")
    ap.add_argument("--salida", type=Path, help="Ruta de salida del Markdown consolidado")
    a = ap.parse_args()

    if a.auditar:
        hallazgos = auditar_norma(a.auditar)
        print(f"Auditoría vigencia 2025 ({a.auditar}): {len(hallazgos)} unidades con alertas de 2026")
        for art, als in hallazgos:
            for al in als:
                print(f"  [{art}] {al}")
        return 1 if hallazgos else 0

    if a.bajar:
        md = descargar_corte(a.bajar, a.corte, a.bloques)
        dest = a.salida or (RAIZ / "fuentes" / "es-2025" / f"{a.bajar}.md")
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_text(md, encoding="utf-8")
        print(f"{dest}: descargado al corte {a.corte} ({len(md)} bytes)")
        return 0

    ap.print_help()
    return 2


if __name__ == "__main__":
    sys.exit(main())
