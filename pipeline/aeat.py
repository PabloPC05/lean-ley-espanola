#!/usr/bin/env python3
"""Baja la guía de deducciones autonómicas del Manual práctico de Renta de la AEAT de una comunidad a
`fuentes/contraste/aeat-irpf-<ejercicio>-<comunidad>.md`: una sección por página, con su URL exacta y
fecha de descarga, en texto limpio. También hace el emparejamiento N-a-M entre páginas de la AEAT y
unidades del BOE, con comprobación dura de cobertura.

  python3 pipeline/aeat.py galicia                (descarga y comprueba cobertura N-a-M)
  python3 pipeline/aeat.py --comprobar galicia    (comprueba cobertura N-a-M sin descargar)

Es la interpretación publicada por la administración: sirve para contrastar las fichas, elegir la
lectura por defecto de los `Criterios` (citándola como `Fuente:` con URL y fecha) y sacar casos de
prueba de sus ejemplos. Se baja una vez; no se consulta en cada ejecución.
"""
from __future__ import annotations

import argparse
import datetime
import hashlib
import re
import sys
import urllib.request
from dataclasses import dataclass, field
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import urljoin

from comun import ORDINALES, RAIZ, norma
from normas import NORMAS

BASE = ("https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/"
        "manuales-practicos/irpf-{ej}-deducciones-autonomicas/")

_ORD_RE = "|".join(sorted(ORDINALES, key=len, reverse=True))
_SUF_RE = r"(?:bis|ter|qu[aá]ter|cu[aá]ter|[a-z]*(?:ies|decies))"


class Texto(HTMLParser):
    """Texto del contenido principal: párrafos, listas, tablas y títulos, sin menús ni pie."""

    BLOQUES = {"p", "li", "h1", "h2", "h3", "h4", "h5", "tr", "div", "br", "table"}

    def __init__(self):
        super().__init__()
        self.partes: list[str] = []
        self.enlaces: list[str] = []
        self.saltar = 0
        self.dentro = 0

    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        if tag in ("script", "style", "nav", "header", "footer"):
            self.saltar += 1
        if tag == "main" or a.get("id") in ("acc-main", "contenido") or a.get("role") == "main":
            self.dentro += 1
        if tag == "a" and a.get("href"):
            self.enlaces.append(a["href"])
        if tag in self.BLOQUES:
            self.partes.append("\n")
        if tag in ("td", "th"):
            self.partes.append(" | ")

    def handle_endtag(self, tag):
        if tag in ("script", "style", "nav", "header", "footer") and self.saltar:
            self.saltar -= 1

    def handle_data(self, data):
        if not self.saltar:
            self.partes.append(data)

    def texto(self) -> str:
        t = "".join(self.partes)
        t = re.sub(r"[ \t\r\f\v]+", " ", t)
        return re.sub(r"\n\s*\n+", "\n\n", t).strip()


def bajar(url: str) -> str:
    req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0 (pipeline de fichas)"})
    with urllib.request.urlopen(req, timeout=60) as r:
        return r.read().decode("utf-8", errors="replace")


def recortar(t: str) -> str:
    """Quita la cabecera, el pie comunes de la sede y el diálogo modal de generar PDF."""
    ini = t.find("Manual práctico")
    fin = t.rfind("Ir al inicio")
    rec = t[ini if ini >= 0 else 0: fin if fin > 0 else None].strip()
    pdf_idx = rec.find("Generar PDFCerrar")
    if pdf_idx >= 0:
        rec = rec[:pdf_idx].strip()
    return rec


def _normalizar_sufijo(s: str) -> str:
    return s.lower().replace("á", "a").replace("cuater", "quater")


def extraer_referencias_normativa(texto: str) -> tuple[list[str], list[str]]:
    """Extrae todas las referencias a artículos y disposiciones de las líneas `Normativa:` de una
    página del Manual de la AEAT (soporta múltiples citas en la misma página: relación N-a-M).

    Devuelve `(referencias_normalizadas, lineas_normativa)`.
    """
    lineas = re.findall(r"Normativa\s*:[^\n]+", texto, flags=re.IGNORECASE)
    if not lineas:
        # Fallback: primeras 6 líneas por si el Manual omite la etiqueta literal «Normativa:»
        lineas = [l for l in texto.splitlines()[:8] if re.search(r"\b(?:Arts?\.|Artículos?|Disposici[oó]n)\b", l)]
    refs: list[str] = []

    def add(ref: str) -> None:
        if ref and ref not in refs:
            refs.append(ref)

    for linea in lineas:
        # Limpia fechas y números de ley («Ley 5/2025, de 23 de diciembre», «Decreto Legislativo 1/2011»)
        # para no confundir números de ley o de fecha con artículos.
        limpia = re.sub(
            r"\b(?:Texto\s+Refundido|Decreto(?:\s+Legislativo)?|Ley\s+Org[aá]nica|Ley|Orden|Real\s+Decreto)"
            r"[^;.]*",
            " ; ",
            linea,
            flags=re.IGNORECASE,
        )
        # 1. Disposiciones (adicional, transitoria, final, derogatoria)
        for m in re.finditer(
            r"\bDisposici[oó]n\s+(adicional|transitoria|final|derogatoria)\s+"
            r"(\d+[ªºa]?|[a-záéíóúñ]+(?:\s+[a-záéíóúñ]+)?)",
            limpia,
            flags=re.IGNORECASE,
        ):
            pref = {"adicional": "DA", "transitoria": "DT", "final": "DF", "derogatoria": "DD"}[
                m.group(1).lower()
            ]
            raw_ord = m.group(2).strip().rstrip(".,;:")
            if raw_ord[0].isdigit():
                num = re.match(r"\d+", raw_ord).group(0)
                add(f"{pref}{num}")
            else:
                # Prueba primero dos palabras, luego una (por si la segunda es preposición «de»)
                palabras = raw_ord.split()
                val = norma.ordinal_de(" ".join(palabras))
                if val is None and len(palabras) > 1:
                    val = norma.ordinal_de(palabras[0])
                if val is not None:
                    add(f"{pref}{val}")
        for m in re.finditer(r"\b(DA|DT|DF|DD)\s*\.?\s*(\d+)?\b", limpia):
            add(f"{m.group(1)}{m.group(2) or ''}")

        # 2. Artículos: «Art. 5.Tres.1», «Arts. 3, 4 bis y 5», «Art. 612-1», «Art. 14 novodecies»
        # Localizamos cada bloque introducido por Art. / Arts. / Artículo(s)
        for bloque_m in re.finditer(
            r"\b(?:Arts?\.|Art[ií]culos?)\s*([^;]+)",
            limpia,
            flags=re.IGNORECASE,
        ):
            seg = bloque_m.group(1)
            for m in re.finditer(
                rf"(?<![\d\-/])(\d+(?:-\d+)?)\s*({_SUF_RE})?(?![a-záéíóúñ])"
                rf"(?:\s*\.\s*({_ORD_RE}))?"
                rf"(?:\s*\.\s*(\d+))?",
                seg,
            ):
                num = m.group(1)
                suf = _normalizar_sufijo(m.group(2)) if m.group(2) else ""
                ord_ = m.group(3) or ""
                sub = m.group(4) or ""
                base = num + suf + (f".{ord_}" if ord_ else "")
                if sub:
                    add(f"{base}.{sub}")
                else:
                    add(base)
    return refs, [l.strip() for l in lineas]


def emparejar_referencia(ref: str, articulos: list[str]) -> list[str]:
    """Empareja una referencia extraída de la AEAT contra la lista de unidades de `NORMAS[clave]`.

    - Coincidencia exacta primero (`5.Tres` → `['5.Tres']`, `4quater` → `['4quater']`).
    - Si la AEAT cita un subapartado (`5.Tres.1`, `4quater.2`), enlaza con su unidad padre (`5.Tres`, `4quater`).
    - Si la AEAT cita un artículo padre (`5`) y las unidades son bloques ordinales (`5.Dos`…), enlaza
      solo si no hay sub-unidades más específicas; por seguridad, se prefiere coincidencia exacta o prefijo.
    """
    art_set = set(articulos)
    if ref in art_set:
        return [ref]
    # Subapartado de una unidad: p. ej. 5.Tres.1 -> 5.Tres, 4quater.2 -> 4quater
    candidatos = [u for u in articulos if ref.startswith(u + ".")]
    if candidatos:
        # El prefijo más largo (más específico)
        mejor = max(candidatos, key=len)
        return [mejor]
    # Caso inverso: la página cita un artículo entero que en NORMAS se partió en bloques ordinales
    hijos = [u for u in articulos if u.startswith(ref + ".")]
    if hijos:
        return hijos
    return []


@dataclass
class SeccionAEAT:
    url: str
    fecha: str
    texto: str
    citas: list[str] = field(default_factory=list)


@dataclass
class CruceAEAT:
    clave: str
    ejercicio: str
    ruta: Path | None
    sha256: str | None
    fecha_archivo: str | None
    total_paginas: int = 0
    por_unidad: dict[str, list[SeccionAEAT]] = field(default_factory=dict)
    paginas_sin_emparejar: list[dict] = field(default_factory=list)
    referencias_sin_unidad: list[dict] = field(default_factory=list)
    unidades_sin_aeat: list[str] = field(default_factory=list)

    @property
    def paginas_emparejadas(self) -> int:
        return self.total_paginas - len(self.paginas_sin_emparejar)


def cruce_aeat(clave: str, ej: str = "2025") -> CruceAEAT:
    """Emparejamiento N-a-M entre `fuentes/contraste/aeat-irpf-<ej>-<clave>.md` y `NORMAS[clave]`.

    - Una página de la AEAT puede alimentar a varias unidades del BOE (1-a-N).
    - Una unidad del BOE recibe todas las páginas de la AEAT que la citen (N-a-1).
    - Toda página que no empareja con ninguna unidad queda en `paginas_sin_emparejar` (nunca se descarta).
    - Toda unidad de `NORMAS[clave]['articulos']` sin sección queda en `unidades_sin_aeat`.
    """
    n = NORMAS[clave]
    articulos = list(n["articulos"])
    ruta = RAIZ / "fuentes" / "contraste" / f"aeat-irpf-{ej}-{clave}.md"
    if not ruta.exists():
        return CruceAEAT(clave=clave, ejercicio=ej, ruta=None, sha256=None, fecha_archivo=None,
                         unidades_sin_aeat=articulos)
    raw = ruta.read_bytes()
    sha = hashlib.sha256(raw).hexdigest()
    contenido = raw.decode("utf-8")
    partes = contenido.split("\n## ")
    cabecera = partes[0]
    m_fecha_cab = re.search(r"Descargado:\s*(\d{4}-\d{2}-\d{2})", cabecera)
    fecha_archivo = (m_fecha_cab.group(1) if m_fecha_cab
                     else datetime.date.fromtimestamp(ruta.stat().st_mtime).isoformat())

    cruce = CruceAEAT(clave=clave, ejercicio=ej, ruta=ruta, sha256=sha, fecha_archivo=fecha_archivo)
    bloques = partes[1:]
    cruce.total_paginas = len(bloques)

    for bloque in bloques:
        url, _, resto = bloque.partition("\n")
        url = url.strip()
        m_fecha = re.match(r"\s*Descargado:\s*(\d{4}-\d{2}-\d{2})\s*\n", resto)
        if m_fecha:
            fecha = m_fecha.group(1)
            texto = resto[m_fecha.end():].strip()
        else:
            fecha = fecha_archivo
            texto = resto.strip()

        refs, lineas_norm = extraer_referencias_normativa(texto)
        unidades_pagina: list[str] = []
        refs_huerfanas: list[str] = []
        for ref in refs:
            emparejadas = emparejar_referencia(ref, articulos)
            if emparejadas:
                for u in emparejadas:
                    if u not in unidades_pagina:
                        unidades_pagina.append(u)
            else:
                refs_huerfanas.append(ref)

        if not unidades_pagina:
            cruce.paginas_sin_emparejar.append({
                "url": url,
                "fecha": fecha,
                "normativa": lineas_norm,
                "referencias_detectadas": refs,
                "motivo": "sin referencia coincidente con NORMAS[clave]['articulos']" if refs
                          else "sin línea Normativa reconocible",
            })
        else:
            sec = SeccionAEAT(url=url, fecha=fecha, texto=texto, citas=refs)
            for u in unidades_pagina:
                cruce.por_unidad.setdefault(u, []).append(sec)
            if refs_huerfanas:
                cruce.referencias_sin_unidad.append({
                    "url": url, "fecha": fecha, "unidades_emparejadas": unidades_pagina,
                    "referencias_no_en_normas": refs_huerfanas,
                })

    cruce.unidades_sin_aeat = [u for u in articulos if u not in cruce.por_unidad]
    return cruce


def descargar(clave: str, ej: str = "2025") -> Path:
    n = NORMAS[clave]
    hoy = datetime.date.today().isoformat()
    indice = urljoin(BASE.format(ej=ej), n["aeat"] + ".html")
    p = Texto()
    p.feed(bajar(indice))
    prefijo = urljoin(BASE.format(ej=ej), n["aeat"] + "/")
    paginas = []
    for h in p.enlaces:
        u = urljoin(indice, h).split("#")[0]
        if u.startswith(prefijo) and u.endswith(".html") and u not in paginas:
            paginas.append(u)
    salida = [
        f"# Manual práctico de Renta {ej} de la AEAT: deducciones autonómicas de {n['comunidad']}\n",
        f"Índice: {indice}",
        f"Descargado: {hoy}\n",
        "Texto bajado por `pipeline/aeat.py` para contrastar las fichas. Es la interpretación "
        "publicada por la Agencia Tributaria, no la norma.\n",
    ]
    for u in paginas:
        q = Texto()
        q.feed(bajar(u))
        salida.append(f"\n## {u}\nDescargado: {hoy}\n\n{recortar(q.texto())}\n")
    destino = RAIZ / "fuentes" / "contraste" / f"aeat-irpf-{ej}-{clave}.md"
    destino.parent.mkdir(parents=True, exist_ok=True)
    destino.write_text("\n".join(salida), encoding="utf-8")
    print(f"{destino.relative_to(RAIZ)}: {len(paginas)} páginas (descargado {hoy})")
    return destino


def imprimir_cruce(cruce: CruceAEAT) -> None:
    multi_u = [u for u, s in cruce.por_unidad.items() if len(s) > 1]
    print(f"AEAT {cruce.clave} ({cruce.ejercicio}): {cruce.paginas_emparejadas}/{cruce.total_paginas} "
          f"páginas emparejadas → {len(cruce.por_unidad)} unidades "
          f"({len(multi_u)} unidades con varias páginas AEAT); "
          f"{len(cruce.paginas_sin_emparejar)} páginas sin emparejar; "
          f"{len(cruce.unidades_sin_aeat)} unidades sin guía AEAT")
    for p in cruce.paginas_sin_emparejar:
        print(f"  [SIN EMPAREJAR] {p['url']} ({p['motivo']}; refs={p['referencias_detectadas']})")
    for r in cruce.referencias_sin_unidad:
        print(f"  [REF EXTRA] {r['url']}: refs fuera de NORMAS = {r['referencias_no_en_normas']}")
    if cruce.unidades_sin_aeat:
        print(f"  [SIN GUÍA AEAT] {', '.join(cruce.unidades_sin_aeat)}")


def main() -> int:
    ap = argparse.ArgumentParser(description="Descarga y emparejamiento N-a-M del Manual de la AEAT")
    ap.add_argument("norma", choices=sorted(NORMAS))
    ap.add_argument("ejercicio", nargs="?", default="2025")
    ap.add_argument("--comprobar", action="store_true",
                    help="Comprueba cobertura N-a-M sin volver a descargar")
    a = ap.parse_args()
    if not a.comprobar:
        descargar(a.norma, a.ejercicio)
    cruce = cruce_aeat(a.norma, a.ejercicio)
    imprimir_cruce(cruce)
    if cruce.ruta is None:
        print(f"ERROR: no existe fuentes/contraste/aeat-irpf-{a.ejercicio}-{a.norma}.md",
              file=sys.stderr)
        return 1
    if cruce.paginas_sin_emparejar:
        print(f"ERROR: {len(cruce.paginas_sin_emparejar)} páginas AEAT sin emparejar",
              file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
