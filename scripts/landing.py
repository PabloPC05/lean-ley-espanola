#!/usr/bin/env python3
"""Generador de la landing independiente de Quod (`quod.ppardocotos.com`) en `landing/`.

Calcula de forma determinista el estado real del repositorio (Constitución, Ley del IRPF,
auditoría de errores de redacción, grafo completo de módulos Lean e imports, y progreso de
`ROADMAP.md`) y genera:

  - `landing/index.html`   landing independiente estilo claro y formal con grafo interactivo
  - `landing/estado.json`  instantánea estructurada del estado actual y del grafo
  - `landing/fonts/` y `landing/favicon.svg` copiados desde `web-src/`

Uso:
  python3 scripts/landing.py                regenera `landing/`
  python3 scripts/landing.py --check        comprueba que `landing/` está al día (sale != 0 si no)
  python3 scripts/landing.py --salida DIR   escribe la landing en otro directorio
"""
from __future__ import annotations

import argparse
import html
import json
import math
import re
import shutil
import sys
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import auditoria  # noqa: E402
import norma  # noqa: E402
import redaccion  # noqa: E402

RAIZ = norma.RAIZ
SALIDA_DEFECTO = RAIZ / "landing"
WEB_SRC = RAIZ / "web-src"
ROADMAP_MD = RAIZ / "ROADMAP.md"
FUENTES_MD = RAIZ / "fuentes" / "FUENTES.md"
REPO_URL = "https://github.com/PabloPC05/lean-ley-espanola"

NOMBRE_PROYECTO = "Quod"
DOMINIO = "quod.ppardocotos.com"
URL_POST_PORTFOLIO = "https://ppardocotos.com/es/projects/lean-ley-espanola"
URL_EXPLORADOR = "explorador/"

TITULOS_LEY = {
    "CE": "Constitución Española",
    "IRPF": "Ley 35/2006, del IRPF",
}


# ------------------------------------------------------------ Extracción de datos


def _fechas_fuentes(ruta: Path = FUENTES_MD) -> dict[str, str]:
    """Extrae la columna «Última redacción» de `fuentes/FUENTES.md` indexada por fichero `es/...`."""
    fechas: dict[str, str] = {}
    if not ruta.exists():
        return fechas
    for linea in ruta.read_text(encoding="utf-8").splitlines():
        if not linea.startswith("|"):
            continue
        celdas = [c.strip() for c in linea.strip().strip("|").split("|")]
        if len(celdas) >= 4 and celdas[1].startswith("`es/"):
            fichero = celdas[1].strip("`")
            fechas[fichero] = celdas[3]
    return fechas


def estado_ley(clave: str, fechas_fuentes: dict[str, str] | None = None) -> dict:
    """Métricas en vivo de una ley formalizada (`CE` o `IRPF`), alineadas con `norma.py` y `auditoria.py`."""
    ley = norma.ley_de(clave)
    preceptos = norma.leer(ley.norma)
    citados, no_formalizados, _ = norma.leer_citas(ley)
    rango = ley.rango

    apartados_total = 0
    apartados_citados = 0
    apartados_no_formalizados = 0
    for p in preceptos:
        if not norma.en_rango(p.clave, rango):
            continue
        for a in p.apartados():
            apartados_total += 1
            if a in citados or p.clave in citados:
                apartados_citados += 1
                if a in no_formalizados or p.clave in no_formalizados:
                    apartados_no_formalizados += 1

    apartados_formalizados = apartados_citados - apartados_no_formalizados

    modulos = auditoria.modulos_de(ley)
    teoremas = 0
    casos = 0
    notas = []
    for f in modulos:
        txt = f.read_text(encoding="utf-8")
        teoremas += len(re.findall(r"^\s*(?:private\s+)?theorem\s", txt, re.M))
        casos += len(re.findall(r"^\s*example\s", txt, re.M))
        notas.extend(auditoria.analizar(f, ley))

    por_tipo = Counter(n.tipo for n in notas)
    fechas = fechas_fuentes if fechas_fuentes is not None else _fechas_fuentes()
    rel_fuente = str(ley.norma.relative_to(RAIZ / "fuentes"))

    return {
        "clave": clave,
        "sigla": ley.sigla,
        "titulo": TITULOS_LEY.get(clave, ley.nombre),
        "boe_id": ley.norma.stem,
        "ultima_redaccion": fechas.get(rel_fuente, ""),
        "modulos": len(modulos),
        "apartados_total": apartados_total,
        "apartados_citados": apartados_citados,
        "apartados_formalizados": apartados_formalizados,
        "apartados_no_formalizados": apartados_no_formalizados,
        "cobertura_pct": round(100 * apartados_citados / apartados_total) if apartados_total else 0,
        "teoremas": teoremas,
        "casos": casos,
        "notas_total": len(notas),
        "criterios": por_tipo.get("Criterio", 0),
        "interpretaciones": por_tipo.get("Interpretación", 0),
        "simplificaciones": por_tipo.get("Simplificación", 0),
        "dudas": por_tipo.get("Duda", 0),
        "lagunas": por_tipo.get("Laguna", 0),
        "fricciones": por_tipo.get("Fricción", 0),
        "auditoria_md": f"auditoria/{clave}.md",
    }


def estado_redaccion() -> dict:
    """Métricas de la auditoría de errores de redacción sobre el corpus de `fuentes/es/`."""
    hallazgos = redaccion.leer_hallazgos()
    veredictos = Counter(f.get("veredicto", "") for f in hallazgos.values())
    remisiones_total = 0
    informe_md = RAIZ / "redaccion" / "INFORME.md"
    if informe_md.exists():
        m = re.search(r"comprueba las\s+([\d.]+)\s+remisiones", informe_md.read_text(encoding="utf-8"))
        if m:
            remisiones_total = int(m.group(1).replace(".", ""))
    return {
        "normas": len(redaccion.NORMAS),
        "remisiones_comprobadas": remisiones_total,
        "candidatos": len(hallazgos),
        "errores_certificados": veredictos.get("error", 0),
        "dudosos": veredictos.get("dudoso", 0),
        "intencionados": veredictos.get("intencionado", 0),
        "falsos_positivos": veredictos.get("falso_positivo", 0),
    }


def _grupo_de_modulo(mod: str) -> str:
    if mod.startswith("LeyEspanola.Nucleo."):
        return "nucleo"
    if mod.startswith("LeyEspanola.CE.") or mod == "LeyEspanola.CE":
        return "ce"
    if mod.startswith("LeyEspanola.IRPF.") or mod == "LeyEspanola.IRPF":
        return "irpf"
    if mod.startswith("LeyEspanola.Redaccion.") or mod == "LeyEspanola.Redaccion":
        return "redaccion"
    if mod.startswith("LeyEspanola.Pruebas."):
        return "pruebas"
    return "nucleo"


def _etiqueta_corta(mod: str) -> str:
    sin_pref = mod.removeprefix("LeyEspanola.")
    if sin_pref.startswith("CE.TituloI."):
        return "T.I · " + sin_pref.split(".")[-1]
    if sin_pref.startswith("CE.TituloIII."):
        return "T.III · " + sin_pref.split(".")[-1]
    if "." in sin_pref:
        return sin_pref.split(".")[-1]
    return sin_pref


def construir_grafo_lean() -> dict:
    """Extrae todos los módulos `.lean` bajo `LeyEspanola/` y sus `import` reales, con layout determinista."""
    ficheros = sorted((RAIZ / "LeyEspanola").rglob("*.lean"))
    ce_ley = norma.ley_de("CE")
    irpf_ley = norma.ley_de("IRPF")

    nodos_por_id: dict[str, dict] = {}
    aristas: list[dict] = []

    for f in ficheros:
        mod = ".".join(f.relative_to(RAIZ).with_suffix("").parts)
        rel = str(f.relative_to(RAIZ))
        txt = f.read_text(encoding="utf-8")
        lineas = txt.splitlines()
        grupo = _grupo_de_modulo(mod)
        teoremas = len(re.findall(r"^\s*(?:private\s+)?theorem\s", txt, re.M))
        casos = len(re.findall(r"^\s*example\s", txt, re.M))
        defs = len(re.findall(r"^\s*(?:private\s+|protected\s+)?(?:def|structure|inductive|abbrev)\s", txt, re.M))
        ley_obj = irpf_ley if grupo == "irpf" else (ce_ley if grupo == "ce" else None)
        notas = auditoria.analizar(f, ley_obj) if ley_obj else []
        criterios = sum(1 for n in notas if n.tipo == "Criterio")
        imps = [
            m.group(1)
            for l in lineas
            if (m := re.match(r"^import\s+(LeyEspanola\.[\w.]+)", l))
        ]
        # Primera línea del docstring de módulo si existe
        resumen = ""
        m_doc = re.search(r"/-!\s*\n#\s*(.+)", txt)
        if m_doc:
            resumen = m_doc.group(1).strip()

        nodos_por_id[mod] = {
            "id": mod,
            "label": _etiqueta_corta(mod),
            "grupo": grupo,
            "fichero": rel,
            "lineas": len(lineas),
            "defs": defs,
            "teoremas": teoremas,
            "casos": casos,
            "criterios": criterios,
            "notas": len(notas),
            "resumen": resumen,
            "imports": imps,
            "usado_por": [],
        }

    for mod, nodo in nodos_por_id.items():
        for imp in nodo["imports"]:
            if imp in nodos_por_id:
                aristas.append({"from": imp, "to": mod})
                nodos_por_id[imp]["usado_por"].append(mod)

    # Layout determinista por zonas arquitectónicas (canvas 1240 x 660)
    # Zona 1: Nucleo (1 col) | Zona 2: CE (2 cols) | Zona 3: IRPF (2 cols)
    # Zona 4: Redaccion (arriba, 1 col) + Pruebas (abajo, 1 col)
    def _colocar_columnas(ids: list[str], xs: list[float], y0: float, y1: float) -> None:
        n = len(ids)
        if n == 0:
            return
        cols = len(xs)
        rows = math.ceil(n / cols)
        for idx, nid in enumerate(ids):
            r = idx // cols
            c = idx % cols
            fy = (r + 0.5) / rows if rows > 1 else 0.5
            nodos_por_id[nid]["x"] = round(xs[c], 1)
            nodos_por_id[nid]["y"] = round(y0 + fy * (y1 - y0), 1)

    por_grupo: dict[str, list[str]] = {g: [] for g in ("nucleo", "ce", "irpf", "redaccion", "pruebas")}
    for nid in sorted(nodos_por_id):
        por_grupo[nodos_por_id[nid]["grupo"]].append(nid)

    # Ordenar dentro de cada grupo por grado + nombre para un layout visualmente equilibrado
    for g in por_grupo:
        por_grupo[g].sort(key=lambda nid: (
            0 if nid.endswith((".Tipos", ".Estructura", ".Remisiones")) else
            2 if nid.endswith((".Integracion", ".Flujos", ".IRPF", ".Redaccion")) else 1,
            nid,
        ))

    _colocar_columnas(por_grupo["nucleo"], [44.0], 62.0, 626.0)
    _colocar_columnas(por_grupo["ce"], [264.0, 428.0], 60.0, 628.0)
    _colocar_columnas(por_grupo["irpf"], [626.0, 836.0], 60.0, 628.0)
    _colocar_columnas(por_grupo["redaccion"], [1076.0], 72.0, 390.0)
    _colocar_columnas(por_grupo["pruebas"], [1076.0], 472.0, 626.0)

    nodos = [nodos_por_id[k] for k in sorted(nodos_por_id)]
    conteo_grupos = Counter(n["grupo"] for n in nodos)

    return {
        "nodos": nodos,
        "aristas": aristas,
        "total_nodos": len(nodos),
        "total_aristas": len(aristas),
        "por_grupo": dict(conteo_grupos),
    }


def parsear_roadmap(texto: str) -> dict:
    """Parsea las fases (`## Fase N — ...`) y checkboxes (`- [ ]` / `- [x]`) de `ROADMAP.md`."""
    fases: list[dict] = []
    actual: dict | None = None
    padre_actual: dict | None = None

    for linea in texto.splitlines():
        m_fase = re.match(r"^##\s+Fase\s+(\d+)\s+[—-]\s+(.+?)\s*$", linea)
        if m_fase:
            actual = {
                "numero": int(m_fase.group(1)),
                "titulo": m_fase.group(2).strip(),
                "descripcion": "",
                "items": [],
            }
            fases.append(actual)
            padre_actual = None
            continue

        if actual is None:
            continue

        if linea.strip() == "---":
            padre_actual = None
            continue

        m_item = re.match(r"^(\s*)-\s+\[([ xX])\]\s+(.+?)\s*$", linea)
        if m_item:
            indent = len(m_item.group(1))
            hecho = m_item.group(2).lower() == "x"
            contenido = m_item.group(3).strip()
            item = {"texto": contenido, "hecho": hecho, "subitems": []}
            if indent >= 2 and padre_actual is not None:
                padre_actual["subitems"].append(item)
            else:
                actual["items"].append(item)
                padre_actual = item
            continue

        if not actual["items"] and linea.strip() and not linea.startswith("#"):
            actual["descripcion"] = (actual["descripcion"] + " " + linea.strip()).strip()

    total_hitos = 0
    completados_hitos = 0
    primera_pendiente: int | None = None

    for fase in fases:
        hojas = []
        for it in fase["items"]:
            if it["subitems"]:
                hojas.extend(it["subitems"])
            else:
                hojas.append(it)
        hechos = sum(1 for h in hojas if h["hecho"])
        tot = len(hojas)
        fase["total"] = tot
        fase["completados"] = hechos
        fase["porcentaje"] = round(100 * hechos / tot) if tot else 0
        if tot > 0 and hechos == tot:
            fase["estado"] = "completada"
        elif hechos > 0:
            fase["estado"] = "en_curso"
            if primera_pendiente is None:
                primera_pendiente = fase["numero"]
        else:
            if primera_pendiente is None:
                primera_pendiente = fase["numero"]
                fase["estado"] = "proxima"
            else:
                fase["estado"] = "pendiente"
        total_hitos += tot
        completados_hitos += hechos

    fase_actual = next((f["numero"] for f in fases if f["numero"] == primera_pendiente), None)
    return {
        "fases": fases,
        "total_fases": len(fases),
        "fases_completadas": sum(1 for f in fases if f["estado"] == "completada"),
        "total_hitos": total_hitos,
        "completados_hitos": completados_hitos,
        "porcentaje": round(100 * completados_hitos / total_hitos) if total_hitos else 0,
        "fase_actual": fase_actual,
    }


def recopilar_estado(roadmap_ruta: Path = ROADMAP_MD) -> dict:
    """Construye el diccionario completo y determinista del estado actual del proyecto."""
    fechas = _fechas_fuentes()
    ce = estado_ley("CE", fechas)
    irpf = estado_ley("IRPF", fechas)
    red = estado_redaccion()
    grafo = construir_grafo_lean()
    roadmap_txt = roadmap_ruta.read_text(encoding="utf-8") if roadmap_ruta.exists() else ""
    roadmap = parsear_roadmap(roadmap_txt)

    totales = {
        "leyes_formalizadas": 2,
        "modulos_lean": grafo["total_nodos"],
        "aristas_imports": grafo["total_aristas"],
        "apartados_total": ce["apartados_total"] + irpf["apartados_total"],
        "apartados_citados": ce["apartados_citados"] + irpf["apartados_citados"],
        "apartados_formalizados": ce["apartados_formalizados"] + irpf["apartados_formalizados"],
        "teoremas": ce["teoremas"] + irpf["teoremas"],
        "casos": ce["casos"] + irpf["casos"],
        "notas_auditoria": ce["notas_total"] + irpf["notas_total"],
        "criterios": ce["criterios"] + irpf["criterios"],
        "lagunas": ce["lagunas"] + irpf["lagunas"],
        "fricciones": ce["fricciones"] + irpf["fricciones"],
        "errores_redaccion": red["errores_certificados"],
    }

    return {
        "proyecto": NOMBRE_PROYECTO,
        "dominio": DOMINIO,
        "repositorio": REPO_URL,
        "totales": totales,
        "leyes": {"CE": ce, "IRPF": irpf},
        "redaccion": red,
        "grafo": grafo,
        "roadmap": roadmap,
    }


# ------------------------------------------------------------ Renderizado HTML


def _fmt(n: int) -> str:
    return f"{n:,}".replace(",", ".")


def _md_inline(texto: str) -> str:
    s = html.escape(texto, quote=True)

    def _rep_link(m: re.Match) -> str:
        etiqueta, destino = m.group(1), m.group(2)
        if not destino.startswith(("http://", "https://", "#", "/")):
            destino = f"{REPO_URL}/blob/main/{destino}"
        return f'<a href="{destino}" target="_blank" rel="noopener">{etiqueta}</a>'

    s = re.sub(r"\[([^\]]+)\]\(([^)]+)\)", _rep_link, s)
    s = re.sub(r"`([^`]+)`", r"<code>\1</code>", s)
    s = re.sub(r"\*\*([^*]+)\*\*", r"<strong>\1</strong>", s)
    s = re.sub(r"\*([^*]+)\*", r"<em>\1</em>", s)
    return s


def _badge_estado(estado: str) -> tuple[str, str]:
    etiquetas = {
        "completada": ("Completada", "pill ok"),
        "en_curso": ("En curso", "pill blue"),
        "proxima": ("Siguiente fase", "pill blue"),
        "pendiente": ("Pendiente", "pill"),
    }
    return etiquetas.get(estado, ("Pendiente", "pill"))


def _render_tarjeta_ley(ley: dict, resumen: str, color: str, enlace_extra: str = "") -> str:
    extra_html = f' <span class="sep">·</span> {enlace_extra}' if enlace_extra else ""
    pct_form = round(100 * ley["apartados_formalizados"] / ley["apartados_total"]) if ley["apartados_total"] else 0
    return f"""      <article class="law-card accent-{color}">
        <div class="law-head">
          <div>
            <p class="kicker mono">{html.escape(ley["boe_id"])} · BOE {html.escape(ley["ultima_redaccion"] or "consolidado")}</p>
            <h3>{html.escape(ley["titulo"])}</h3>
          </div>
          <span class="pill ok">{ley["cobertura_pct"]}% cubierto</span>
        </div>
        <div class="law-body">
          <p class="card-copy">{resumen}</p>
          <div class="progress-block">
            <div class="bar-track" aria-label="Cobertura de apartados">
              <div class="bar-fill {color}" style="width:{pct_form}%"></div>
              <div class="bar-fill dim" style="width:{ley['cobertura_pct'] - pct_form}%"></div>
            </div>
            <div class="bar-meta">
              <span><strong>{_fmt(ley["apartados_formalizados"])}</strong> formalizados íntegros</span>
              <span>{_fmt(ley["apartados_no_formalizados"])} con nota «no formalizado»</span>
              <span class="mono">{_fmt(ley["apartados_total"])} aptdos.</span>
            </div>
          </div>
          <dl class="stat-grid">
            <div><dt>Teoremas</dt><dd>{_fmt(ley["teoremas"])}</dd></div>
            <div><dt>Casos <code>decide</code></dt><dd>{_fmt(ley["casos"])}</dd></div>
            <div><dt>Módulos</dt><dd>{_fmt(ley["modulos"])}</dd></div>
            <div><dt>Criterios</dt><dd>{_fmt(ley["criterios"])}</dd></div>
            <div><dt>Lagunas / Fric.</dt><dd>{ley["lagunas"]} / {ley["fricciones"]}</dd></div>
            <div><dt>Notas auditadas</dt><dd>{_fmt(ley["notas_total"])}</dd></div>
          </dl>
        </div>
        <div class="law-links">
          <a href="{REPO_URL}/blob/main/{html.escape(ley["auditoria_md"])}" target="_blank" rel="noopener">Auditoría {html.escape(ley["sigla"])} ↗</a>{extra_html}
        </div>
      </article>"""


def _render_fase(fase: dict, abierta: bool) -> str:
    etiqueta, clase = _badge_estado(fase["estado"])
    open_attr = " open" if abierta else ""
    items_html = []
    for it in fase["items"]:
        marca = "✓" if it["hecho"] else "○"
        cls_it = "done" if it["hecho"] else "todo"
        sub_html = ""
        if it["subitems"]:
            subs = []
            for sub in it["subitems"]:
                sm = "✓" if sub["hecho"] else "○"
                sc = "done" if sub["hecho"] else "todo"
                subs.append(
                    f'<li class="{sc}"><span class="mark" aria-hidden="true">{sm}</span>'
                    f'<span>{_md_inline(sub["texto"])}</span></li>'
                )
            sub_html = '<ul class="subchecks">' + "".join(subs) + "</ul>"
        items_html.append(
            f'<li class="{cls_it}"><span class="mark" aria-hidden="true">{marca}</span>'
            f'<div class="chk-body"><span>{_md_inline(it["texto"])}</span>{sub_html}</div></li>'
        )

    desc = f'<p class="fase-desc">{_md_inline(fase["descripcion"])}</p>' if fase["descripcion"] else ""
    return f"""      <details class="fase fase-{html.escape(fase["estado"])}"{open_attr}>
        <summary>
          <span class="fase-num mono">FASE 0{fase["numero"]}</span>
          <span class="fase-title">{html.escape(fase["titulo"])}</span>
          <span class="fase-right">
            <span class="fase-count mono">{fase["completados"]}/{fase["total"]}</span>
            <span class="{clase}">{etiqueta}</span>
          </span>
        </summary>
        <div class="fase-body">
          {desc}
          <div class="bar-track thin"><div class="bar-fill blue" style="width:{fase['porcentaje']}%"></div></div>
          <ul class="checks">
            {"".join(items_html)}
          </ul>
        </div>
      </details>"""


CSS = """@font-face{font-family:'Inter Variable';font-style:normal;font-display:swap;font-weight:100 900;src:url(fonts/inter-latin-wght-normal.woff2) format('woff2-variations')}
@font-face{font-family:'Newsreader Variable';font-style:normal;font-display:swap;font-weight:200 800;src:url(fonts/newsreader-latin-wght-normal.woff2) format('woff2-variations')}
@font-face{font-family:'Newsreader Variable';font-style:italic;font-display:swap;font-weight:200 800;src:url(fonts/newsreader-latin-wght-italic.woff2) format('woff2-variations')}
:root{
  --bg:#f8f7f4;
  --bg-subtle:#f1efe9;
  --surface:#ffffff;
  --rule:#dad6cc;
  --rule-strong:#b8b2a4;
  --text:#141413;
  --muted:#57554e;
  --faint:#7d7970;
  --ink-blue:#1d3557;
  --ink-blue-hover:#142640;
  --ink-blue-soft:rgba(29,53,87,.08);
  --forest:#245940;
  --forest-soft:rgba(36,89,64,.09);
  --slate:#46426e;
  --slate-soft:rgba(70,66,110,.09);
  --ochre:#8a5d0e;
  --ochre-soft:rgba(138,93,14,.10);
  --burgundy:#7d2935;
  --burgundy-soft:rgba(125,41,53,.09);
  --font-display:'Newsreader Variable',ui-serif,Georgia,serif;
  --font-sans:'Inter Variable',ui-sans-serif,system-ui,-apple-system,sans-serif;
  --font-mono:ui-monospace,'SF Mono',Menlo,Consolas,monospace;
  --max:74rem;
  --gutter:24px;
  color-scheme:light;
}
*,*::before,*::after{box-sizing:border-box}
html{-webkit-text-size-adjust:100%;scroll-behavior:smooth}
body{
  margin:0;
  background:var(--bg);
  color:var(--text);
  font-family:var(--font-sans);
  font-size:15.5px;
  line-height:1.62;
  -webkit-font-smoothing:antialiased;
  overflow-x:hidden;
}
.wrap{width:100%;max-width:calc(var(--max) + 2*var(--gutter));margin:0 auto;padding:0 var(--gutter)}
h1,h2,h3,h4{margin:0;font-family:var(--font-display);font-weight:500;letter-spacing:-.015em;line-height:1.15;text-wrap:balance;color:var(--text)}
h1{font-size:clamp(2.4rem,4.8vw,3.85rem);line-height:1.08;letter-spacing:-.022em}
h2{font-size:clamp(1.65rem,2.8vw,2.2rem)}
h3{font-size:1.22rem;line-height:1.25}
p{margin:0 0 1rem;text-wrap:pretty}
a{color:inherit;text-decoration:none;transition:color 140ms,border-color 140ms,background-color 140ms}
a:focus-visible,button:focus-visible,input:focus-visible,summary:focus-visible{outline:2px solid var(--ink-blue);outline-offset:2px;border-radius:2px}
::selection{background:var(--ink-blue-soft);color:var(--text)}
.skip:not(:focus){position:absolute;width:1px;height:1px;overflow:hidden;clip:rect(0 0 0 0);white-space:nowrap}
.skip:focus{position:fixed;top:12px;left:12px;background:var(--surface);border:1px solid var(--ink-blue);padding:.5rem .9rem;z-index:50;border-radius:2px}
.mono,code{font-family:var(--font-mono);font-size:.85em}
code{background:var(--bg-subtle);border:1px solid var(--rule);padding:.05em .35em;border-radius:2px;color:var(--text);overflow-wrap:anywhere}
.muted{color:var(--muted)}
.kicker{font-size:.72rem;letter-spacing:.09em;text-transform:uppercase;color:var(--faint);margin:0 0 .45rem}

/* Cabecera independiente */
.nav-bar{
  position:sticky;top:0;z-index:30;
  border-bottom:1px solid var(--rule);
  background:rgba(248,247,244,.95);
  backdrop-filter:blur(8px);
}
.nav-inner{display:flex;align-items:center;justify-content:space-between;gap:1rem;min-height:60px;flex-wrap:wrap;padding:.45rem 0}
.brand-group{display:flex;align-items:center;gap:.65rem}
.logo-mark{
  width:26px;height:26px;border-radius:2px;
  background:var(--ink-blue);color:#ffffff;
  display:grid;place-items:center;
  font-family:var(--font-display);font-weight:600;font-size:1rem;line-height:1;
}
.brand-name{font-family:var(--font-display);font-size:1.22rem;font-weight:600;letter-spacing:-.01em}
.domain-tag{
  font-size:.72rem;color:var(--muted);
  border:1px solid var(--rule);background:var(--surface);
  padding:.14rem .5rem;border-radius:2px;
}
.nav-links{display:flex;align-items:center;gap:.25rem 1.35rem;flex-wrap:wrap;font-size:.875rem;color:var(--muted)}
.nav-links a{padding:.2rem 0;border-bottom:1px solid transparent}
.nav-links a:hover{color:var(--text);border-bottom-color:var(--ink-blue)}
.nav-actions{display:flex;align-items:center;gap:.5rem}

/* Botones y etiquetas */
.btn{
  display:inline-flex;align-items:center;justify-content:center;gap:.45rem;
  padding:.58rem 1.1rem;border-radius:2px;font-size:.88rem;font-weight:500;
  border:1px solid var(--rule-strong);background:var(--surface);color:var(--text);cursor:pointer;
}
.btn:hover{border-color:var(--text);background:var(--bg-subtle)}
.btn.sm{padding:.38rem .82rem;font-size:.82rem}
.btn.primary{background:var(--ink-blue);border-color:var(--ink-blue);color:#ffffff;font-weight:500}
.btn.primary:hover{background:var(--ink-blue-hover);border-color:var(--ink-blue-hover)}
.pill{
  display:inline-flex;align-items:center;gap:.38rem;
  font-family:var(--font-mono);font-size:.72rem;font-weight:500;letter-spacing:.02em;
  padding:.18rem .56rem;border-radius:2px;
  border:1px solid var(--rule);background:var(--bg-subtle);color:var(--muted);white-space:nowrap;
}
.pill.ok,.pill.forest{background:var(--forest-soft);border-color:rgba(36,89,64,.28);color:var(--forest)}
.pill.blue{background:var(--ink-blue-soft);border-color:rgba(29,53,87,.28);color:var(--ink-blue)}
.pill.slate{background:var(--slate-soft);border-color:rgba(70,66,110,.28);color:var(--slate)}
.pill.ochre{background:var(--ochre-soft);border-color:rgba(138,93,14,.28);color:var(--ochre)}
.pill.burgundy{background:var(--burgundy-soft);border-color:rgba(125,41,53,.28);color:var(--burgundy)}

/* Hero formal */
.hero{padding:3.8rem 0 3.2rem;border-bottom:1px solid var(--rule)}
.hero-inner{max-width:56rem}
.hero-seal{
  display:inline-flex;align-items:center;gap:.55rem;
  padding:.26rem .72rem;border:1px solid var(--rule);background:var(--surface);
  font-family:var(--font-mono);font-size:.74rem;letter-spacing:.06em;text-transform:uppercase;color:var(--muted);
  margin-bottom:1.35rem;
}
.hero-seal-dot{width:6px;height:6px;border-radius:1px;background:var(--ink-blue)}
.hero h1 em{font-style:italic;color:var(--ink-blue)}
.hero-sub{
  font-size:1.06rem;line-height:1.68;color:var(--muted);
  max-width:45rem;margin:1.25rem 0 1.85rem;
}
.hero-sub strong{color:var(--text);font-weight:600}
.hero-ctas{display:flex;flex-wrap:wrap;gap:.65rem;margin-bottom:2.6rem}

/* Cuadro de indicadores verificados */
.telemetry{
  display:grid;grid-template-columns:repeat(5,minmax(0,1fr));
  gap:1px;background:var(--rule);border:1px solid var(--rule);
}
.tel-cell{background:var(--surface);padding:1.1rem 1.2rem;display:flex;flex-direction:column;justify-content:space-between}
.tel-idx{font-family:var(--font-mono);font-size:.68rem;letter-spacing:.08em;color:var(--faint);margin-bottom:.35rem}
.tel-val{font-family:var(--font-display);font-size:2rem;font-weight:500;letter-spacing:-.02em;font-variant-numeric:tabular-nums;line-height:1.08;color:var(--text)}
.tel-val.accent{color:var(--ink-blue)}
.tel-lbl{font-size:.8rem;color:var(--muted);margin-top:.42rem;line-height:1.38}

/* Secciones numeradas */
section.sec{padding:3.6rem 0;border-bottom:1px solid var(--rule)}
.sec-head{display:flex;flex-wrap:wrap;justify-content:space-between;align-items:flex-end;gap:1rem 2rem;margin-bottom:1.85rem}
.sec-head-copy{max-width:46rem}
.sec-num{
  display:inline-flex;align-items:center;gap:.55rem;
  font-family:var(--font-mono);font-size:.73rem;letter-spacing:.08em;text-transform:uppercase;color:var(--ink-blue);
  margin-bottom:.55rem;
}
.sec-num-box{
  display:inline-block;padding:.1rem .4rem;border:1px solid var(--ink-blue);background:var(--surface);font-weight:600;
}
.sec-head-copy p{color:var(--muted);margin:.55rem 0 0}

/* Lámina del grafo interactivo */
.graph-shell{
  border:1px solid var(--rule);background:var(--surface);
}
.graph-bar{
  display:flex;flex-wrap:wrap;align-items:center;justify-content:space-between;gap:.75rem;
  padding:.8rem 1.05rem;border-bottom:1px solid var(--rule);background:var(--bg-subtle);
}
.seg{display:inline-flex;background:var(--surface);border:1px solid var(--rule);border-radius:2px;padding:2px;gap:2px}
.seg button{
  font:inherit;font-size:.82rem;font-weight:500;color:var(--muted);
  background:transparent;border:none;padding:.36rem .78rem;border-radius:1px;cursor:pointer;
}
.seg button[aria-pressed=true]{background:var(--ink-blue);color:#ffffff}
.filters{display:flex;flex-wrap:wrap;align-items:center;gap:.35rem}
.fbtn{
  font:inherit;font-size:.78rem;padding:.28rem .62rem;border-radius:2px;
  border:1px solid var(--rule);background:var(--surface);color:var(--muted);cursor:pointer;
  display:inline-flex;align-items:center;gap:.38rem;
}
.fbtn:hover{border-color:var(--rule-strong);color:var(--text)}
.fbtn[aria-pressed=true]{color:var(--text);border-color:var(--text);background:var(--surface);font-weight:600}
.swatch{width:8px;height:8px;border-radius:1px;display:inline-block}
.g-search{
  font:inherit;font-size:.82rem;color:var(--text);background:var(--surface);
  border:1px solid var(--rule-strong);border-radius:2px;padding:.34rem .68rem;width:14rem;max-width:100%;
}
.g-search::placeholder{color:var(--faint)}
.graph-main{display:grid;grid-template-columns:minmax(0,1fr) 20.5rem}
.graph-left{display:flex;flex-direction:column;min-width:0;background:var(--surface)}
.graph-stage{position:relative;background:var(--surface);padding:.45rem;overflow:hidden}
.graph-svg{width:100%;height:auto;min-height:460px;display:block}
.graph-svg .arch-zone{fill:#fcfbf9;stroke:var(--rule);stroke-width:1}
.graph-svg .edge{fill:none;stroke:#c9c4b8;stroke-width:.95;transition:opacity 140ms,stroke 140ms,stroke-width 140ms}
.graph-svg .edge.in{stroke:var(--ink-blue);stroke-width:1.85;opacity:1}
.graph-svg .edge.out{stroke:var(--forest);stroke-width:1.85;opacity:1}
.graph-svg.dimmed .edge:not(.in):not(.out){opacity:.18}
.graph-svg .node{cursor:pointer;transition:opacity 140ms}
.graph-svg.dimmed .node:not(.active):not(.neighbor){opacity:.24}
.graph-svg .node circle{stroke-width:1.6;transition:stroke-width 120ms}
.graph-svg .node.active circle{stroke:#141413 !important;stroke-width:2.2}
.graph-svg .node text{
  font-family:var(--font-sans);font-size:11.5px;font-weight:500;fill:var(--text);
  paint-order:stroke;stroke:#fcfbf9;stroke-width:3px;stroke-linejoin:round;
  user-select:none;
}
.graph-svg .node.active text{font-weight:700}
.graph-svg .node.neighbor text{font-weight:600}
.graph-svg .col-hdr{font-family:var(--font-mono);font-size:11px;font-weight:600;fill:var(--muted);letter-spacing:.08em;text-transform:uppercase}
.graph-svg .sub-hdr{font-family:var(--font-mono);font-size:10px;font-weight:600;fill:var(--faint);letter-spacing:.08em;text-transform:uppercase}
.graph-svg .flow-box{rx:2;ry:2;fill:#ffffff;stroke-width:1.3}
.graph-svg .node.active .flow-box{fill:#eef2f7;stroke-width:2}
.graph-svg .flow-box.future{stroke-dasharray:5 3;fill:rgba(36,89,64,.05)}
.graph-legend{
  border-top:1px solid var(--rule);background:var(--bg-subtle);
  padding:.52rem 1rem;display:flex;flex-wrap:wrap;gap:.45rem 1.35rem;
  font-size:.76rem;color:var(--muted);align-items:center;
}
.leg-item{display:inline-flex;align-items:center;gap:.42rem}
.leg-line{width:18px;height:2px;display:inline-block}

.inspector{
  border-left:1px solid var(--rule);background:#faf9f7;
  padding:1.15rem 1.2rem;display:flex;flex-direction:column;gap:.88rem;
}
.insp-head{border-bottom:1px solid var(--rule);padding-bottom:.8rem}
.insp-title{font-family:var(--font-display);font-size:1.25rem;font-weight:500;word-break:break-word;margin-top:.5rem}
.insp-path{font-size:.75rem;color:var(--faint);word-break:break-all;margin-top:.2rem}
.insp-desc{font-size:.86rem;color:var(--muted);margin:0;line-height:1.52}
.insp-stats{
  display:grid;grid-template-columns:repeat(2,minmax(0,1fr));
  gap:1px;background:var(--rule);border:1px solid var(--rule);margin:0;
}
.insp-stats div{background:var(--surface);padding:.55rem .68rem}
.insp-stats dt{font-family:var(--font-mono);font-size:.66rem;text-transform:uppercase;letter-spacing:.06em;color:var(--faint)}
.insp-stats dd{margin:.15rem 0 0;font-family:var(--font-display);font-size:1.22rem;font-weight:500;font-variant-numeric:tabular-nums}
.dep-list{display:flex;flex-wrap:wrap;gap:.32rem;margin-top:.35rem}
.dep-chip{
  font-family:var(--font-mono);font-size:.71rem;padding:.18rem .46rem;border-radius:2px;
  border:1px solid var(--rule);background:var(--surface);color:var(--muted);cursor:pointer;
}
.dep-chip:hover{border-color:var(--ink-blue);color:var(--ink-blue)}
.insp-foot{margin-top:auto;padding-top:.75rem;border-top:1px solid var(--rule);display:flex;justify-content:space-between;align-items:center;gap:.5rem;font-size:.82rem}
.insp-foot a{color:var(--ink-blue);font-weight:500}
.insp-foot a:hover{text-decoration:underline}

/* Cuadro de aplicaciones (2x2 simétrico) */
.apps-grid{
  display:grid;grid-template-columns:repeat(2,minmax(0,1fr));
  gap:1px;background:var(--rule);border:1px solid var(--rule);
}
.app-cell{
  background:var(--surface);padding:1.55rem 1.65rem;
  display:flex;flex-direction:column;gap:.75rem;
}
.app-top{display:flex;justify-content:space-between;align-items:center;gap:.5rem;border-bottom:1px solid var(--rule);padding-bottom:.58rem}
.app-kicker{font-family:var(--font-mono);font-size:.72rem;letter-spacing:.07em;text-transform:uppercase;color:var(--ink-blue);font-weight:600}
.app-cell h3{font-size:1.28rem}
.card-copy{font-size:.92rem;color:var(--muted);margin:0;line-height:1.6}
.tag-row{display:flex;flex-wrap:wrap;gap:.38rem;margin-top:auto;padding-top:.35rem}

/* Hitos y Normas */
.now-grid{
  display:grid;grid-template-columns:repeat(4,minmax(0,1fr));
  gap:1px;background:var(--rule);border:1px solid var(--rule);margin-bottom:1.5rem;
}
.now-card{
  background:var(--surface);padding:1.05rem 1.15rem;display:flex;flex-direction:column;gap:.45rem;
}
.now-card.active{background:#f4f6f9;box-shadow:inset 0 3px 0 var(--ink-blue)}
.now-top{display:flex;justify-content:space-between;align-items:center;gap:.5rem}
.now-card h3{font-size:1.12rem}
.now-card p{margin:0;font-size:.86rem;color:var(--muted);line-height:1.48}

.laws{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:1.25rem}
.law-card{
  background:var(--surface);border:1px solid var(--rule);
  display:flex;flex-direction:column;
}
.law-card.accent-slate{border-top:3px solid var(--slate)}
.law-card.accent-blue{border-top:3px solid var(--ink-blue)}
.law-head{
  display:flex;justify-content:space-between;align-items:flex-start;gap:.75rem;
  padding:1.15rem 1.35rem;background:var(--bg-subtle);border-bottom:1px solid var(--rule);
}
.law-body{padding:1.25rem 1.35rem;display:flex;flex-direction:column;gap:1.05rem;flex:1}
.progress-block{display:flex;flex-direction:column;gap:.42rem}
.bar-track{height:8px;background:var(--bg-subtle);border:1px solid var(--rule);overflow:hidden;display:flex}
.bar-track.thin{height:6px;margin-bottom:.9rem}
.bar-fill{height:100%}
.bar-fill.blue{background:var(--ink-blue)}
.bar-fill.slate{background:var(--slate)}
.bar-fill.forest{background:var(--forest)}
.bar-fill.dim{background:var(--rule-strong)}
.bar-meta{display:flex;flex-wrap:wrap;justify-content:space-between;gap:.25rem .7rem;font-size:.78rem;color:var(--muted)}
.stat-grid{
  display:grid;grid-template-columns:repeat(3,minmax(0,1fr));
  gap:1px;background:var(--rule);border:1px solid var(--rule);margin:0;
}
.stat-grid div{background:var(--surface);padding:.62rem .75rem}
.stat-grid dt{font-family:var(--font-mono);font-size:.66rem;color:var(--faint);text-transform:uppercase;letter-spacing:.05em}
.stat-grid dd{margin:.12rem 0 0;font-family:var(--font-display);font-size:1.25rem;font-weight:500;font-variant-numeric:tabular-nums}
.law-links{
  padding:.85rem 1.35rem;border-top:1px solid var(--rule);background:#faf9f7;
  font-size:.86rem;color:var(--ink-blue);font-weight:500;display:flex;flex-wrap:wrap;align-items:center;gap:.4rem;
}
.law-links a:hover{text-decoration:underline}
.sep{color:var(--faint)}

.red-strip{
  margin-top:1.25rem;border:1px solid var(--rule);background:var(--surface);
  padding:1.1rem 1.35rem;display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:1rem;
}

/* Hoja de ruta */
.rm-summary{
  background:var(--surface);border:1px solid var(--rule);
  padding:1.15rem 1.35rem;margin-bottom:1.1rem;
  display:flex;flex-wrap:wrap;align-items:center;justify-content:space-between;gap:1rem;
}
.rm-bar{flex:1 1 16rem;min-width:14rem}
.fases{display:flex;flex-direction:column;gap:.55rem}
.fase{background:var(--surface);border:1px solid var(--rule);overflow:hidden}
.fase-en_curso,.fase-proxima{border-left:3px solid var(--ink-blue)}
.fase>summary{
  cursor:pointer;list-style:none;padding:.92rem 1.2rem;
  display:flex;flex-wrap:wrap;align-items:center;gap:.5rem .9rem;
}
.fase>summary:hover{background:#faf9f7}
.fase>summary::-webkit-details-marker{display:none}
.fase>summary::before{content:"▸";color:var(--faint);font-size:.85rem}
.fase[open]>summary::before{content:"▾";color:var(--ink-blue)}
.fase-num{font-size:.74rem;color:var(--faint);min-width:4.4rem}
.fase-title{font-family:var(--font-display);font-size:1.12rem;font-weight:500;flex:1 1 16rem}
.fase-right{display:flex;align-items:center;gap:.65rem;margin-left:auto}
.fase-count{font-size:.78rem;color:var(--muted)}
.fase-body{padding:1rem 1.3rem 1.2rem;border-top:1px solid var(--rule);background:#faf9f7}
.fase-desc{font-size:.9rem;color:var(--muted);margin:0 0 .85rem}
.checks,.subchecks{list-style:none;margin:0;padding:0;display:flex;flex-direction:column;gap:.45rem}
.subchecks{margin-top:.4rem;padding-left:.25rem}
.checks li{display:flex;gap:.58rem;align-items:flex-start;font-size:.9rem;line-height:1.52;color:var(--text)}
.checks li.done{color:var(--muted)}
.checks li.done .mark{color:var(--forest);font-weight:700}
.checks li.todo .mark{color:var(--faint)}
.chk-body{flex:1;min-width:0}
.checks a{color:var(--ink-blue);text-decoration:underline;text-decoration-color:var(--rule-strong);text-underline-offset:2px}
.checks a:hover{text-decoration-color:var(--ink-blue)}

.ci-banner{
  margin-top:1.25rem;border:1px solid var(--rule);border-left:3px solid var(--ink-blue);background:var(--surface);
  padding:.95rem 1.25rem;font-size:.88rem;color:var(--muted);
  display:flex;flex-wrap:wrap;align-items:center;justify-content:space-between;gap:.75rem;
}
.ci-banner strong{color:var(--text);font-weight:600}
.ci-banner a{color:var(--ink-blue);font-weight:500}
.ci-banner a:hover{text-decoration:underline}

/* Pie independiente */
.foot{background:var(--bg-subtle);padding:2.2rem 0 2.8rem;font-size:.84rem;color:var(--muted)}
.foot-inner{display:flex;flex-wrap:wrap;justify-content:space-between;gap:1rem 2rem;align-items:center}
.foot a{text-decoration:underline;text-decoration-color:var(--rule-strong);text-underline-offset:2px}
.foot a:hover{color:var(--text);text-decoration-color:var(--text)}
.foot-links{display:flex;flex-wrap:wrap;gap:.5rem 1.2rem}

@media (max-width:1020px){
  .telemetry{grid-template-columns:repeat(3,minmax(0,1fr))}
  .now-grid{grid-template-columns:repeat(2,minmax(0,1fr))}
}
@media (max-width:920px){
  .graph-main{grid-template-columns:1fr}
  .graph-svg{min-height:360px}
  .inspector{border-left:none;border-top:1px solid var(--rule)}
  .laws{grid-template-columns:1fr}
}
@media (max-width:720px){
  .apps-grid{grid-template-columns:1fr}
  .telemetry{grid-template-columns:repeat(2,minmax(0,1fr))}
}
@media (max-width:560px){
  .hero{padding:2.6rem 0 2.2rem}
  .now-grid,.telemetry{grid-template-columns:1fr}
  .stat-grid{grid-template-columns:repeat(2,minmax(0,1fr))}
  .fase-right{margin-left:0}
  .domain-tag{display:none}
}
"""


GRAPH_JS = r"""(function(){
  const DATA = JSON.parse(document.getElementById('quod-graph-data').textContent);
  const REPO = DATA.repo;
  const COLORS = {
    nucleo: '#245940',
    ce: '#46426e',
    irpf: '#1d3557',
    redaccion: '#8a5d0e',
    pruebas: '#7d2935'
  };
  const GROUP_NAMES = {
    nucleo: 'Núcleo compartido',
    ce: 'Constitución Española',
    irpf: 'Ley del IRPF',
    redaccion: 'Redacción BOE',
    pruebas: 'Pruebas adversariales'
  };

  // Pipeline conceptual del IRPF (enlazado a los módulos reales de DATA.nodos)
  const FLOW_NODES = [
    {id:'LeyEspanola.IRPF.HechoImponible', col:0, row:0, title:'Hecho imponible', sub:'Residencia y ámbito'},
    {id:'LeyEspanola.IRPF.ImputacionTemporal', col:0, row:1, title:'Imputación temporal', sub:'Ejercicio y devengo'},
    {id:'LeyEspanola.IRPF.Exenciones', col:0, row:2, title:'Exenciones (art. 7)', sub:'Rentas exentas'},
    {id:'LeyEspanola.IRPF.Tipos', col:0, row:3, title:'Tipos y céntimos', sub:'Aritmética exacta'},

    {id:'LeyEspanola.IRPF.RendimientosTrabajo', col:1, row:0, title:'Trabajo', sub:'Arts. 17–20'},
    {id:'LeyEspanola.IRPF.RentasEnEspecie', col:1, row:1, title:'Especie', sub:'Arts. 42–43'},
    {id:'LeyEspanola.IRPF.CapitalInmobiliario', col:1, row:2, title:'Inmobiliario', sub:'Alquileres e imputación'},
    {id:'LeyEspanola.IRPF.CapitalMobiliario', col:1, row:3, title:'Mobiliario', sub:'Intereses, dividendos'},
    {id:'LeyEspanola.IRPF.ActividadesEconomicas', col:1, row:4, title:'Actividades econ.', sub:'Autónomos y módulos'},
    {id:'LeyEspanola.IRPF.GananciasPatrimoniales', col:1, row:5, title:'Ganancias patrim.', sub:'Transmisiones y reinv.'},
    {id:'LeyEspanola.IRPF.ValoracionYLoterias', col:1, row:6, title:'Valoración y loterías', sub:'Arts. 40–41 y DA 33'},

    {id:'LeyEspanola.IRPF.BaseImponibleYLiquidable', col:2, row:1, title:'Bases general / ahorro', sub:'Compensación 25 % y red.'},
    {id:'LeyEspanola.IRPF.Minimos', col:2, row:3, title:'Mínimos personal/fam.', sub:'Arts. 56–61'},
    {id:'LeyEspanola.IRPF.TributacionConjunta', col:2, row:5, title:'Tributación conjunta', sub:'Arts. 82–84'},

    {id:'LeyEspanola.IRPF.CuotaYEscalas', col:3, row:0.8, title:'Cuota y escalas', sub:'Estatal y autonómica'},
    {id:'LeyEspanola.IRPF.Deducciones', col:3, row:2.4, title:'Deducciones', sub:'Estatal, maternidad, fam.'},
    {id:'LeyEspanola.IRPF.RegimenesInternacionales', col:3, row:4.0, title:'Reg. internacionales', sub:'TFI, salida, doble imp.'},
    {id:'LeyEspanola.IRPF.RegimenesTransitorios', col:3, row:5.6, title:'Transitorios', sub:'DT 2.ª, DT 9.ª, DT 12.ª'},

    {id:'LeyEspanola.IRPF.PagosACuenta', col:4, row:1.2, title:'Pagos a cuenta', sub:'Retenciones y Mod. 130'},
    {id:'LeyEspanola.IRPF.Gestion', col:4, row:3.0, title:'Gestión y art. 93', sub:'Obligación y Beckham'},
    {id:'__LIQUIDACION__', col:4, row:4.8, title:'Liquidación E2E', sub:'Fase 1 · API / MCP / Local', future:true}
  ];
  const FLOW_EDGES = [
    ['LeyEspanola.IRPF.HechoImponible','LeyEspanola.IRPF.RendimientosTrabajo'],
    ['LeyEspanola.IRPF.Exenciones','LeyEspanola.IRPF.RendimientosTrabajo'],
    ['LeyEspanola.IRPF.ImputacionTemporal','LeyEspanola.IRPF.BaseImponibleYLiquidable'],
    ['LeyEspanola.IRPF.RendimientosTrabajo','LeyEspanola.IRPF.BaseImponibleYLiquidable'],
    ['LeyEspanola.IRPF.RentasEnEspecie','LeyEspanola.IRPF.BaseImponibleYLiquidable'],
    ['LeyEspanola.IRPF.CapitalInmobiliario','LeyEspanola.IRPF.BaseImponibleYLiquidable'],
    ['LeyEspanola.IRPF.CapitalMobiliario','LeyEspanola.IRPF.BaseImponibleYLiquidable'],
    ['LeyEspanola.IRPF.ActividadesEconomicas','LeyEspanola.IRPF.BaseImponibleYLiquidable'],
    ['LeyEspanola.IRPF.GananciasPatrimoniales','LeyEspanola.IRPF.BaseImponibleYLiquidable'],
    ['LeyEspanola.IRPF.ValoracionYLoterias','LeyEspanola.IRPF.BaseImponibleYLiquidable'],
    ['LeyEspanola.IRPF.BaseImponibleYLiquidable','LeyEspanola.IRPF.CuotaYEscalas'],
    ['LeyEspanola.IRPF.Minimos','LeyEspanola.IRPF.CuotaYEscalas'],
    ['LeyEspanola.IRPF.TributacionConjunta','LeyEspanola.IRPF.BaseImponibleYLiquidable'],
    ['LeyEspanola.IRPF.TributacionConjunta','LeyEspanola.IRPF.CuotaYEscalas'],
    ['LeyEspanola.IRPF.CuotaYEscalas','LeyEspanola.IRPF.Deducciones'],
    ['LeyEspanola.IRPF.RegimenesInternacionales','LeyEspanola.IRPF.CuotaYEscalas'],
    ['LeyEspanola.IRPF.RegimenesTransitorios','LeyEspanola.IRPF.Deducciones'],
    ['LeyEspanola.IRPF.Deducciones','LeyEspanola.IRPF.PagosACuenta'],
    ['LeyEspanola.IRPF.PagosACuenta','__LIQUIDACION__'],
    ['LeyEspanola.IRPF.Gestion','__LIQUIDACION__'],
    ['LeyEspanola.IRPF.CuotaYEscalas','__LIQUIDACION__']
  ];

  const byId = Object.fromEntries(DATA.nodos.map(n => [n.id, n]));
  const counts = DATA.nodos.reduce((acc, n) => { acc[n.grupo] = (acc[n.grupo] || 0) + 1; return acc; }, {});
  const svg = document.getElementById('graph-svg');
  const insp = document.getElementById('graph-inspector');
  const searchEl = document.getElementById('graph-search');
  const filterWrap = document.getElementById('graph-filters');
  const modeBtns = Array.from(document.querySelectorAll('[data-gmode]'));
  const filterBtns = Array.from(document.querySelectorAll('[data-gfilter]'));

  let mode = 'arch';
  let activeGroup = 'todos';
  let query = '';
  let selectedId = 'LeyEspanola.IRPF.CuotaYEscalas';

  const NS = 'http://www.w3.org/2000/svg';
  const el = (tag, attrs, text) => {
    const node = document.createElementNS(NS, tag);
    for (const [k, v] of Object.entries(attrs || {})) node.setAttribute(k, String(v));
    if (text != null) node.textContent = text;
    return node;
  };

  function updateInspector(id) {
    if (id === '__LIQUIDACION__') {
      insp.innerHTML = `
        <div class="insp-head">
          <span class="pill forest">Fase 1 del Roadmap</span>
          <h3 class="insp-title">Liquidacion.lean (Orquestador)</h3>
          <div class="insp-path mono">LeyEspanola/IRPF/Liquidacion.lean</div>
        </div>
        <p class="insp-desc">Siguiente hito de Quod: encadenar los 20 módulos ya formalizados en una única función <code>Declaracion → Liquidacion</code>, exponer <code>irpf-cli</code>, API REST, servidor MCP sin PII y el binario embebible offline.</p>
        <dl class="insp-stats">
          <div><dt>Módulos fuente</dt><dd>20</dd></div>
          <div><dt>Criterios IRPF</dt><dd>${DATA.irpf_criterios || 54}</dd></div>
        </dl>
        <div class="insp-foot">
          <span class="muted">En planificación</span>
          <a href="#roadmap">Ver Fase 1 ↓</a>
        </div>`;
      return;
    }
    const n = byId[id];
    if (!n) return;
    const pillCls = n.grupo === 'nucleo' ? 'forest' : n.grupo === 'ce' ? 'slate' : n.grupo === 'irpf' ? 'blue' : n.grupo === 'redaccion' ? 'ochre' : 'burgundy';
    const mkDeps = (list, empty) => list.length
      ? '<div class="dep-list">' + list.slice(0, 14).map(d => {
          const t = byId[d];
          return `<button type="button" class="dep-chip" data-jump="${d}">${t ? t.label : d}</button>`;
        }).join('') + (list.length > 14 ? `<span class="dep-chip">+${list.length - 14}</span>` : '') + '</div>'
      : `<p class="muted" style="font-size:.8rem;margin:.2rem 0 0">${empty}</p>`;

    insp.innerHTML = `
      <div class="insp-head">
        <span class="pill ${pillCls}">${GROUP_NAMES[n.grupo] || n.grupo}</span>
        <h3 class="insp-title">${n.label}</h3>
        <div class="insp-path mono">${n.fichero}</div>
      </div>
      ${n.resumen ? `<p class="insp-desc">${n.resumen}</p>` : ''}
      <dl class="insp-stats">
        <div><dt>Teoremas</dt><dd>${n.teoremas}</dd></div>
        <div><dt>Casos decide</dt><dd>${n.casos}</dd></div>
        <div><dt>Criterios</dt><dd>${n.criterios}</dd></div>
        <div><dt>Líneas Lean</dt><dd>${n.lineas}</dd></div>
      </dl>
      <div>
        <div class="kicker" style="margin:0">Importa (${n.imports.length})</div>
        ${mkDeps(n.imports, 'Módulo base sin imports locales.')}
      </div>
      <div>
        <div class="kicker" style="margin:0">Usado por (${n.usado_por.length})</div>
        ${mkDeps(n.usado_por, 'Módulo hoja o agregador.')}
      </div>
      <div class="insp-foot">
        <span class="mono muted">${n.defs} defs</span>
        <a href="${REPO}/blob/main/${n.fichero}" target="_blank" rel="noopener">Abrir en GitHub ↗</a>
      </div>`;

    insp.querySelectorAll('[data-jump]').forEach(btn => {
      btn.addEventListener('click', () => {
        selectedId = btn.dataset.jump;
        if (mode === 'flow' && !FLOW_NODES.some(f => f.id === selectedId)) {
          mode = 'arch';
          syncControls();
        }
        render();
      });
    });
  }

  function renderArch() {
    svg.setAttribute('viewBox', '0 0 1240 660');
    svg.innerHTML = '';

    // Cuadros de zona arquitectónica (lámina técnica)
    const zones = [
      {x: 16,   y: 42,  w: 210, h: 602, hx: 121,  hy: 26, title: `01 · NÚCLEO (${counts.nucleo || 0})`},
      {x: 242,  y: 42,  w: 346, h: 602, hx: 415,  hy: 26, title: `02 · CONSTITUCIÓN (${counts.ce || 0})`},
      {x: 604,  y: 42,  w: 434, h: 602, hx: 821,  hy: 26, title: `03 · LEY DEL IRPF (${counts.irpf || 0})`},
      {x: 1054, y: 42,  w: 170, h: 366, hx: 1139, hy: 26, title: `04 · REDACCIÓN (${counts.redaccion || 0})`}
    ];
    zones.forEach(z => {
      svg.appendChild(el('rect', {x: z.x, y: z.y, width: z.w, height: z.h, class: 'arch-zone'}));
      svg.appendChild(el('text', {x: z.hx, y: z.hy, 'text-anchor': 'middle', class: 'col-hdr'}, z.title));
    });
    svg.appendChild(el('rect', {x: 1054, y: 424, width: 170, height: 220, class: 'arch-zone'}));
    svg.appendChild(el('text', {x: 1139, y: 444, 'text-anchor': 'middle', class: 'sub-hdr'}, `05 · PRUEBAS (${counts.pruebas || 0})`));

    const visibleSet = new Set(DATA.nodos.filter(n => {
      if (activeGroup !== 'todos' && n.grupo !== activeGroup) return false;
      if (query && !(n.label.toLowerCase().includes(query) || n.id.toLowerCase().includes(query))) return false;
      return true;
    }).map(n => n.id));

    const sel = byId[selectedId];
    const neighbors = new Set();
    if (sel) {
      sel.imports.forEach(i => neighbors.add(i));
      sel.usado_por.forEach(u => neighbors.add(u));
    }
    const highlight = Boolean(sel && visibleSet.has(selectedId));
    svg.classList.toggle('dimmed', highlight);

    const gEdges = el('g');
    DATA.aristas.forEach(a => {
      if (!visibleSet.has(a.from) || !visibleSet.has(a.to)) return;
      const p1 = byId[a.from], p2 = byId[a.to];
      let d;
      if (Math.abs(p2.x - p1.x) < 16) {
        const arc = Math.min(26, 12 + Math.abs(p2.y - p1.y) * 0.12);
        d = `M ${p1.x} ${p1.y} C ${p1.x - arc} ${p1.y}, ${p2.x - arc} ${p2.y}, ${p2.x} ${p2.y}`;
      } else {
        const dx = (p2.x - p1.x) * 0.42;
        d = `M ${p1.x} ${p1.y} C ${p1.x + dx} ${p1.y}, ${p2.x - dx} ${p2.y}, ${p2.x} ${p2.y}`;
      }
      let cls = 'edge';
      if (highlight && a.to === selectedId) cls += ' in';
      else if (highlight && a.from === selectedId) cls += ' out';
      gEdges.appendChild(el('path', {d, class: cls}));
    });
    svg.appendChild(gEdges);

    const gNodes = el('g');
    DATA.nodos.forEach(n => {
      if (!visibleSet.has(n.id)) return;
      const isAct = n.id === selectedId;
      const isNei = neighbors.has(n.id);
      const cls = 'node' + (isAct ? ' active' : isNei ? ' neighbor' : '');
      const r = Math.max(5.5, Math.min(11.5, 5 + Math.sqrt(n.teoremas + n.casos * 0.35) * 0.38));
      const g = el('g', {class: cls, transform: `translate(${n.x},${n.y})`, tabindex: 0, role: 'button', 'aria-label': n.id});
      const hitW = Math.min(185, Math.max(90, n.label.length * 6.8 + 26));
      g.appendChild(el('rect', {x: -14, y: -15, width: hitW, height: 30, fill: 'transparent'}));
      const col = COLORS[n.grupo] || '#1d3557';
      g.appendChild(el('circle', {r, fill: isAct ? col : '#ffffff', stroke: col}));
      g.appendChild(el('text', {x: r + 7, y: 4}, n.label));
      const pick = () => { selectedId = n.id; render(); };
      g.addEventListener('click', pick);
      g.addEventListener('keydown', ev => { if (ev.key === 'Enter' || ev.key === ' ') { ev.preventDefault(); pick(); } });
      gNodes.appendChild(g);
    });
    svg.appendChild(gNodes);
  }

  function renderFlow() {
    svg.setAttribute('viewBox', '0 0 1240 660');
    svg.innerHTML = '';
    const colX = [36, 278, 520, 762, 1004];
    const colW = 200, boxH = 58;
    const hdrs = ['01 · ÁMBITO', '02 · FUENTES DE RENTA', '03 · BASES Y MÍNIMOS', '04 · CUOTAS Y AJUSTES', '05 · RESULTADO'];
    hdrs.forEach((h, i) => {
      svg.appendChild(el('rect', {x: colX[i] - 8, y: 42, width: colW + 16, height: 602, class: 'arch-zone'}));
      svg.appendChild(el('text', {x: colX[i] + colW/2, y: 26, 'text-anchor': 'middle', class: 'col-hdr'}, h));
    });

    const pos = {};
    FLOW_NODES.forEach(fn => {
      const yStep = fn.col === 0 ? 126 : 80;
      const yOff = fn.col === 0 ? 104 : 68;
      const y = yOff + fn.row * yStep;
      pos[fn.id] = {x: colX[fn.col], y, cx: colX[fn.col] + colW/2, cy: y + boxH/2};
    });

    const neighbors = new Set();
    FLOW_EDGES.forEach(([a, b]) => {
      if (a === selectedId) neighbors.add(b);
      if (b === selectedId) neighbors.add(a);
    });
    const highlight = Boolean(pos[selectedId]);
    svg.classList.toggle('dimmed', highlight);

    const gEdges = el('g');
    FLOW_EDGES.forEach(([a, b]) => {
      const p1 = pos[a], p2 = pos[b];
      if (!p1 || !p2) return;
      const x1 = p1.x + colW, y1 = p1.cy, x2 = p2.x, y2 = p2.cy;
      const dx = Math.max(28, (x2 - x1) * 0.5);
      const d = `M ${x1} ${y1} C ${x1 + dx} ${y1}, ${x2 - dx} ${y2}, ${x2} ${y2}`;
      let cls = 'edge';
      if (highlight && b === selectedId) cls += ' in';
      else if (highlight && a === selectedId) cls += ' out';
      gEdges.appendChild(el('path', {d, class: cls}));
    });
    svg.appendChild(gEdges);

    const gNodes = el('g');
    FLOW_NODES.forEach(fn => {
      const p = pos[fn.id];
      const real = byId[fn.id];
      const isAct = fn.id === selectedId;
      const isNei = neighbors.has(fn.id);
      const cls = 'node' + (isAct ? ' active' : isNei ? ' neighbor' : '');
      const g = el('g', {class: cls, transform: `translate(${p.x},${p.y})`, tabindex: 0, role: 'button', 'aria-label': fn.title});
      const stroke = fn.future ? '#245940' : (isAct ? '#141413' : '#1d3557');
      g.appendChild(el('rect', {width: colW, height: boxH, class: 'flow-box' + (fn.future ? ' future' : ''), stroke}));
      g.appendChild(el('text', {x: 12, y: 23, style: 'font-size:12.5px;font-weight:600;fill:#141413;stroke:none'}, fn.title));
      const meta = real ? `${real.teoremas} teo · ${real.criterios} crit` : fn.sub;
      g.appendChild(el('text', {x: 12, y: 42, style: `font-size:10.5px;fill:${fn.future ? '#245940' : '#57554e'};stroke:none`}, meta));
      const pick = () => { selectedId = fn.id; render(); };
      g.addEventListener('click', pick);
      g.addEventListener('keydown', ev => { if (ev.key === 'Enter' || ev.key === ' ') { ev.preventDefault(); pick(); } });
      gNodes.appendChild(g);
    });
    svg.appendChild(gNodes);
  }

  function syncControls() {
    modeBtns.forEach(b => b.setAttribute('aria-pressed', String(b.dataset.gmode === mode)));
    filterBtns.forEach(b => b.setAttribute('aria-pressed', String(b.dataset.gfilter === activeGroup)));
    filterWrap.style.display = mode === 'arch' ? 'flex' : 'none';
    searchEl.style.display = mode === 'arch' ? 'block' : 'none';
  }

  function render() {
    syncControls();
    if (mode === 'arch') renderArch();
    else renderFlow();
    updateInspector(selectedId);
  }

  modeBtns.forEach(b => b.addEventListener('click', () => {
    mode = b.dataset.gmode;
    if (mode === 'flow' && !FLOW_NODES.some(f => f.id === selectedId)) selectedId = 'LeyEspanola.IRPF.CuotaYEscalas';
    render();
  }));
  filterBtns.forEach(b => b.addEventListener('click', () => {
    activeGroup = b.dataset.gfilter;
    render();
  }));
  searchEl.addEventListener('input', () => {
    query = searchEl.value.trim().toLowerCase();
    render();
  });

  render();
})();"""


def render_html(estado: dict) -> str:
    """Genera el documento HTML completo y determinista de la landing de Quod."""
    t = estado["totales"]
    ce = estado["leyes"]["CE"]
    irpf = estado["leyes"]["IRPF"]
    red = estado["redaccion"]
    grafo = estado["grafo"]
    rm = estado["roadmap"]

    fase_activa = next((f for f in rm["fases"] if f["numero"] == rm["fase_actual"]), None)
    texto_siguiente = (
        f'Fase {fase_activa["numero"]}: {html.escape(fase_activa["titulo"])}'
        if fase_activa
        else "Todas las fases completadas"
    )
    chip_siguiente = '<span class="pill blue">Siguiente hito</span>' if fase_activa else '<span class="pill ok">Completado</span>'

    fases_html = "\n".join(
        _render_fase(f, abierta=(f["numero"] == rm["fase_actual"]))
        for f in rm["fases"]
    )

    tarjeta_ce = _render_tarjeta_ley(
        ce,
        "Texto íntegro de la Constitución Española: títulos, disposiciones, flujos "
        "procedimentales de extremo a extremo, remisiones a leyes orgánicas y tests con "
        "votaciones reales del Diario de Sesiones.",
        "slate",
        f'<a href="{URL_EXPLORADOR}">Explorador interactivo →</a>',
    )
    tarjeta_irpf = _render_tarjeta_ley(
        irpf,
        f"Formalización completa del articulado (arts. 1–108 y disposiciones clave) en "
        f"{irpf['modulos']} módulos Lean con aritmética entera exacta en céntimos y puntos "
        "básicos: rendimientos, exenciones, bases, mínimos, escalas, deducciones, tributación "
        "conjunta, regímenes internacionales y gestión.",
        "blue",
        f'<a href="{REPO_URL}/blob/main/LeyEspanola/IRPF.lean" target="_blank" rel="noopener">Módulos en GitHub ↗</a>',
    )

    grafo_embed = json.dumps(
        {
            "repo": REPO_URL,
            "irpf_criterios": irpf["criterios"],
            "nodos": grafo["nodos"],
            "aristas": grafo["aristas"],
        },
        ensure_ascii=False,
        separators=(",", ":"),
    ).replace("</", "<\\/")

    pg = grafo["por_grupo"]

    return f"""<!doctype html>
<html lang="es">
<head>
<meta charset="utf-8">
<script>/* Las rutas son relativas: sin barra final se resolverían contra la carpeta padre. */
if (/^https?:$/.test(location.protocol) && !/\\/$|\\.html$/.test(location.pathname)) location.replace(location.pathname + "/" + location.search + location.hash);</script>
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{html.escape(estado["proyecto"])} — Legislación española verificada en Lean 4</title>
<meta name="description" content="Quod ({html.escape(estado['dominio'])}): Constitución Española y Ley del IRPF formalizadas en Lean 4 con {_fmt(t['teoremas'])} teoremas, {_fmt(t['casos'])} casos comprobados, grafo interactivo de {grafo['total_nodos']} módulos y hoja de ruta hacia ciudadanos, gestorías, API/MCP y ejecución 100 % local.">
<link rel="icon" href="favicon.svg" type="image/svg+xml">
<style>
{CSS}</style>
</head>
<body>
<a class="skip" href="#contenido">Saltar al contenido</a>

<header class="nav-bar">
  <div class="wrap nav-inner">
    <a class="brand-group" href="#inicio" aria-label="{html.escape(estado['proyecto'])} inicio">
      <span class="logo-mark" aria-hidden="true">Q</span>
      <span class="brand-name">{html.escape(estado["proyecto"])}</span>
      <span class="domain-tag mono">{html.escape(estado["dominio"])}</span>
    </a>
    <nav class="nav-links" aria-label="Navegación principal">
      <a href="#grafo">Grafo</a>
      <a href="#aplicaciones">Aplicaciones</a>
      <a href="#leyes">Normas</a>
      <a href="#roadmap">Hoja de ruta</a>
      <a href="{URL_EXPLORADOR}">Explorador CE</a>
    </nav>
    <div class="nav-actions">
      <a class="btn sm" href="{REPO_URL}" target="_blank" rel="noopener">GitHub ↗</a>
    </div>
  </div>
</header>

<main id="contenido">
  <section id="inicio" class="hero">
    <div class="wrap">
      <div class="hero-inner">
        <div class="hero-seal">
          <span class="hero-seal-dot" aria-hidden="true"></span>
          <span>Quod erat demonstrandum · Lean 4 · 0 sorry · Apache-2.0</span>
        </div>
        <h1>La ley española, <em>compilada y probada.</em></h1>
        <p class="hero-sub">
          <strong>Quod</strong> convierte la legislación española en software verificable por el
          kernel de Lean 4: la <strong>Constitución</strong> y la <strong>Ley del IRPF</strong>
          formalizadas al 100&nbsp;% con aritmética exacta al céntimo, <strong>{t["criterios"]} criterios
          interpretativos</strong> explícitos y una hoja de ruta hacia herramientas para
          <strong>ciudadanos, gestorías, API/MCP y ejecución 100&nbsp;% privada en local</strong>.
        </p>
        <div class="hero-ctas">
          <a class="btn primary" href="#grafo">Explorar grafo ({grafo["total_nodos"]} módulos)</a>
          <a class="btn" href="#roadmap">Hoja de ruta ({rm["completados_hitos"]}/{rm["total_hitos"]})</a>
          <a class="btn" href="{URL_EXPLORADOR}">Abrir explorador CE →</a>
        </div>
      </div>

      <div class="telemetry" aria-label="Cifras actuales verificadas por Lean">
        <div class="tel-cell">
          <span class="tel-idx">01 · KERNEL</span>
          <div class="tel-val accent">{_fmt(t["teoremas"])}</div>
          <div class="tel-lbl">teoremas probados sin axiomas ni <code>sorry</code></div>
        </div>
        <div class="tel-cell">
          <span class="tel-idx">02 · CASOS</span>
          <div class="tel-val">{_fmt(t["casos"])}</div>
          <div class="tel-lbl">casos verificados mediante <code>decide</code></div>
        </div>
        <div class="tel-cell">
          <span class="tel-idx">03 · GRAFO</span>
          <div class="tel-val accent">{grafo["total_nodos"]} · {grafo["total_aristas"]}</div>
          <div class="tel-lbl">módulos Lean e imports reales</div>
        </div>
        <div class="tel-cell">
          <span class="tel-idx">04 · CRITERIOS</span>
          <div class="tel-val">{_fmt(t["criterios"])}</div>
          <div class="tel-lbl">bifurcaciones interpretativas parametrizadas</div>
        </div>
        <div class="tel-cell">
          <span class="tel-idx">05 · REDACCIÓN</span>
          <div class="tel-val">{red["errores_certificados"]}</div>
          <div class="tel-lbl">errores del BOE certificados en Lean</div>
        </div>
      </div>
    </div>
  </section>

  <section id="grafo" class="sec">
    <div class="wrap">
      <div class="sec-head">
        <div class="sec-head-copy">
          <div class="sec-num"><span class="sec-num-box">01</span><span>Lámina técnica · código fuente</span></div>
          <h2>Arquitectura e imports verificados</h2>
          <p>Explora los <strong>{grafo["total_nodos"]} módulos Lean</strong> y sus <strong>{grafo["total_aristas"]} dependencias <code>import</code> reales</strong>, o conmuta a <strong>Pipeline IRPF</strong> para seguir el flujo fiscal de los 20 bloques hacia el motor de liquidación.</p>
        </div>
        <span class="pill">Haz clic en cualquier nodo para inspeccionarlo</span>
      </div>

      <div class="graph-shell">
        <div class="graph-bar">
          <div class="seg" role="group" aria-label="Vista del grafo">
            <button type="button" data-gmode="arch" aria-pressed="true">Arquitectura Lean ({grafo["total_nodos"]} · {grafo["total_aristas"]})</button>
            <button type="button" data-gmode="flow" aria-pressed="false">Pipeline IRPF (20 → Liquidación)</button>
          </div>
          <div id="graph-filters" class="filters" role="group" aria-label="Filtrar por capa">
            <button type="button" class="fbtn" data-gfilter="todos" aria-pressed="true">Todos ({grafo["total_nodos"]})</button>
            <button type="button" class="fbtn" data-gfilter="nucleo" aria-pressed="false"><span class="swatch" style="background:var(--forest)"></span>Núcleo ({pg.get("nucleo", 0)})</button>
            <button type="button" class="fbtn" data-gfilter="ce" aria-pressed="false"><span class="swatch" style="background:var(--slate)"></span>CE ({pg.get("ce", 0)})</button>
            <button type="button" class="fbtn" data-gfilter="irpf" aria-pressed="false"><span class="swatch" style="background:var(--ink-blue)"></span>IRPF ({pg.get("irpf", 0)})</button>
            <button type="button" class="fbtn" data-gfilter="redaccion" aria-pressed="false"><span class="swatch" style="background:var(--ochre)"></span>Redacción ({pg.get("redaccion", 0)})</button>
            <button type="button" class="fbtn" data-gfilter="pruebas" aria-pressed="false"><span class="swatch" style="background:var(--burgundy)"></span>Pruebas ({pg.get("pruebas", 0)})</button>
          </div>
          <input id="graph-search" class="g-search" type="search" placeholder="Filtrar módulo: Cuota, TituloX…" aria-label="Filtrar módulo en el grafo">
        </div>
        <div class="graph-main">
          <div class="graph-left">
            <div class="graph-stage">
              <svg id="graph-svg" class="graph-svg" role="img" aria-label="Lámina interactiva de módulos Lean de Quod"></svg>
            </div>
            <div class="graph-legend">
              <span class="leg-item"><span class="leg-line" style="background:var(--ink-blue)"></span>Importa (entrada)</span>
              <span class="leg-item"><span class="leg-line" style="background:var(--forest)"></span>Usado por (salida)</span>
              <span class="leg-item">Radio proporcional a teoremas y casos <code>decide</code></span>
            </div>
          </div>
          <aside id="graph-inspector" class="inspector" aria-live="polite"></aside>
        </div>
      </div>
    </div>
  </section>

  <section id="aplicaciones" class="sec">
    <div class="wrap">
      <div class="sec-head">
        <div class="sec-head-copy">
          <div class="sec-num"><span class="sec-num-box">02</span><span>Aplicaciones del motor</span></div>
          <h2>Un núcleo formal, cuatro ámbitos de uso</h2>
          <p>El mismo motor compilado desde Lean 4 alimenta herramientas locales para ciudadanos, auditorías en lote para gestorías, API REST/MCP sin datos personales y vigilancia diaria del BOE.</p>
        </div>
      </div>

      <div class="apps-grid">
        <article class="app-cell">
          <div class="app-top">
            <span class="app-kicker">01 · Ciudadanos · 100 % privado</span>
            <span class="pill ok">Offline / 0 PII</span>
          </div>
          <h3>Renta sin caja negra ni servidores externos</h3>
          <p class="card-copy">Verificador de obligación de declarar (art. 96), comparativa individual frente a conjunta, simulador antes del 31 de diciembre y exportación local del fichero oficial <code>.100</code>. Con opción de modelo pequeño (SLM de 1,5B–4B) ejecutado íntegramente en tu móvil u ordenador.</p>
          <div class="tag-row">
            <span class="pill">Ley Beckham &amp; DT 2.ª</span>
            <span class="pill">Exportación .100</span>
            <span class="pill">SLM en dispositivo</span>
          </div>
        </article>

        <article class="app-cell">
          <div class="app-top">
            <span class="app-kicker">02 · Gestorías y asesorías</span>
            <span class="pill blue">{irpf["criterios"]} criterios IRPF</span>
          </div>
          <h3>Auditor en lote y semáforo de criterios</h3>
          <p class="card-copy">Segunda opinión determinista frente a A3, Sage o Renta WEB mediante auditor local de ficheros <code>.100</code>. Señala qué expedientes tocan una zona gris de los {irpf["criterios"]} <code>Criterios</code>, cuantifica la diferencia exacta en euros frente al criterio AEAT y entrega base citable ante TEAR/TEAC.</p>
          <div class="tag-row">
            <span class="pill">Auditor .100 en local</span>
            <span class="pill">Semáforo normativo</span>
            <span class="pill">Defensa TEAR / TEAC</span>
          </div>
        </article>

        <article class="app-cell">
          <div class="app-top">
            <span class="app-kicker">03 · Desarrolladores y agentes IA</span>
            <span class="pill slate">Diseño 0-PII</span>
          </div>
          <h3>API REST y Servidor MCP respaldados por Lean 4</h3>
          <p class="card-copy">Integra Claude, ChatGPT, Gemini, ERPs o plataformas de nóminas con cálculo formal: <code>simular_irpf</code>, <code>sensibilidad_criterios</code>, <code>comparar_escenarios</code> y <code>leer_articulo</code>. Cero alucinaciones aritméticas y bloque <code>vigencia</code> con estado del BOE en cada respuesta.</p>
          <div class="tag-row">
            <span class="pill">MCP Streamable HTTP &amp; stdio</span>
            <span class="pill">JSON Schema exacto</span>
            <span class="pill">4 ejercicios versionados</span>
          </div>
        </article>

        <article class="app-cell">
          <div class="app-top">
            <span class="app-kicker">04 · Actualización continua</span>
            <span class="pill ochre">BOE + 15 CCAA</span>
          </div>
          <h3>Radar normativo y sello de vigencia</h3>
          <p class="card-copy">Monitorización diaria contra la API de Datos Abiertos del BOE, huellas por apartado (<code>norma.py desfase</code>), catálogo autonómico de 15 comunidades de régimen común, cotejo anual frente a Renta WEB y alertas tempranas ante reformas pendientes.</p>
          <div class="tag-row">
            <span class="pill">API BOE diaria</span>
            <span class="pill">Diff semántico</span>
            <span class="pill">15 CCAA + RIRPF</span>
          </div>
        </article>
      </div>
    </div>
  </section>

  <section id="leyes" class="sec">
    <div class="wrap">
      <div class="sec-head">
        <div class="sec-head-copy">
          <div class="sec-num"><span class="sec-num-box">03</span><span>Estado actual y normas formalizadas</span></div>
          <h2>Por dónde vamos y corpus verificado</h2>
          <p>Todas las métricas se calculan de forma determinista desde los módulos Lean, los textos oficiales consolidados de <code>fuentes/es/</code> y los informes de auditoría.</p>
        </div>
      </div>

      <div class="now-grid">
        <article class="now-card">
          <div class="now-top"><span class="mono muted">HITO 01</span><span class="pill ok">Completado</span></div>
          <h3>Constitución Española</h3>
          <p>{_fmt(ce["apartados_citados"])}/{_fmt(ce["apartados_total"])} apartados, {_fmt(ce["teoremas"])} teoremas y explorador interactivo.</p>
        </article>
        <article class="now-card">
          <div class="now-top"><span class="mono muted">HITO 02</span><span class="pill ok">Completado</span></div>
          <h3>Ley 35/2006 del IRPF</h3>
          <p>{_fmt(irpf["apartados_citados"])}/{_fmt(irpf["apartados_total"])} apartados, {_fmt(irpf["teoremas"])} teoremas y {irpf["criterios"]} criterios parametrizados.</p>
        </article>
        <article class="now-card">
          <div class="now-top"><span class="mono muted">HITO 03</span><span class="pill ok">Completado</span></div>
          <h3>Auditoría de redacción</h3>
          <p>{_fmt(red["remisiones_comprobadas"])} remisiones comprobadas en {red["normas"]} normas: {red["errores_certificados"]} errores certificados.</p>
        </article>
        <article class="now-card active">
          <div class="now-top"><span class="mono muted">EN FOCO</span>{chip_siguiente}</div>
          <h3>{texto_siguiente}</h3>
          <p>Roadmap de producto IRPF: {rm["completados_hitos"]}/{rm["total_hitos"]} hitos ({rm["porcentaje"]}&nbsp;%) en {rm["total_fases"]} fases.</p>
        </article>
      </div>

      <div class="laws">
{tarjeta_ce}
{tarjeta_irpf}
      </div>

      <div class="red-strip">
        <div>
          <p class="kicker mono" style="margin-bottom:.25rem">Auditoría de remisiones internas · estilo Lexifina</p>
          <strong>{_fmt(red["remisiones_comprobadas"])} remisiones comprobadas en {red["normas"]} normas del BOE</strong>
          <span class="muted"> · {red["candidatos"]} candidatos triados · {red["errores_certificados"]} errores certificados en Lean · {red["dudosos"]} dudosos</span>
        </div>
        <a class="btn sm" href="{REPO_URL}/blob/main/redaccion/INFORME.md" target="_blank" rel="noopener">Leer informe ↗</a>
      </div>
    </div>
  </section>

  <section id="roadmap" class="sec">
    <div class="wrap">
      <div class="sec-head">
        <div class="sec-head-copy">
          <div class="sec-num"><span class="sec-num-box">04</span><span>Hoja de ruta viva · ROADMAP.md</span></div>
          <h2>Del kernel a ciudadanos y gestorías</h2>
          <p>Siete fases ordenadas por dependencias: orquestador y MCP, bloque estatal y capas territorial e internacional, puente AEAT, herramientas para ciudadanos y gestorías, radar continuo del BOE y ejecución offline en dispositivo.</p>
        </div>
      </div>

      <div class="rm-summary">
        <div>
          <p class="kicker mono" style="margin-bottom:.15rem">Progreso global</p>
          <strong>{rm["completados_hitos"]} de {rm["total_hitos"]} hitos completados ({rm["porcentaje"]}&nbsp;%)</strong>
          <span class="muted"> · {rm["fases_completadas"]}/{rm["total_fases"]} fases cerradas</span>
        </div>
        <div class="rm-bar">
          <div class="bar-track" aria-label="Progreso global del roadmap">
            <div class="bar-fill blue" style="width:{rm['porcentaje']}%"></div>
          </div>
        </div>
      </div>

      <div class="fases">
{fases_html}
      </div>

      <div class="ci-banner">
        <div>
          <strong>Landing verificada en cada <code>push</code>:</strong> generada automáticamente desde Lean, las auditorías y <code>ROADMAP.md</code>. GitHub Actions ejecuta <code>python3 scripts/landing.py --check</code> en cada rama.
        </div>
        <a class="mono" href="estado.json">estado.json →</a>
      </div>
    </div>
  </section>
</main>

<footer class="foot">
  <div class="wrap foot-inner">
    <div>
      <strong>{html.escape(estado["proyecto"])}</strong> (<span class="mono">{html.escape(estado["dominio"])}</span>) ·
      Un proyecto de <a href="{URL_POST_PORTFOLIO}" target="_blank" rel="noopener">Pablo Pardo</a> ·
      Licencia <a href="{REPO_URL}/blob/main/LICENSE" target="_blank" rel="noopener">Apache-2.0</a> ·
      Textos del BOE vía <a href="https://github.com/legalize-dev/legalize-es" target="_blank" rel="noopener">legalize-es</a>.
    </div>
    <div class="foot-links">
      <a href="#grafo">Grafo</a>
      <a href="#aplicaciones">Aplicaciones</a>
      <a href="#leyes">Normas</a>
      <a href="{URL_EXPLORADOR}">Explorador CE</a>
      <a href="estado.json">estado.json</a>
      <a href="{REPO_URL}/blob/main/ROADMAP.md" target="_blank" rel="noopener">Roadmap</a>
      <a href="{REPO_URL}" target="_blank" rel="noopener">GitHub</a>
    </div>
  </div>
</footer>

<script id="quod-graph-data" type="application/json">{grafo_embed}</script>
<script>
{GRAPH_JS}
</script>
</body>
</html>
"""


def render_json(estado: dict) -> str:
    return json.dumps(estado, ensure_ascii=False, indent=2) + "\n"


def copiar_recursos(salida: Path) -> None:
    """Copia fuentes locales y favicon desde `web-src/` para que `landing/` sea autosuficiente."""
    fuentes_dst = salida / "fonts"
    if (WEB_SRC / "fonts").is_dir():
        shutil.copytree(WEB_SRC / "fonts", fuentes_dst, dirs_exist_ok=True)
    if (WEB_SRC / "favicon.svg").is_file():
        shutil.copy2(WEB_SRC / "favicon.svg", salida / "favicon.svg")


def escribir(salida: Path = SALIDA_DEFECTO) -> dict:
    estado = recopilar_estado()
    salida.mkdir(parents=True, exist_ok=True)
    copiar_recursos(salida)
    (salida / "estado.json").write_text(render_json(estado), encoding="utf-8")
    (salida / "index.html").write_text(render_html(estado), encoding="utf-8")
    return estado


def comprobar(salida: Path = SALIDA_DEFECTO) -> list[str]:
    """Comprueba que `landing/` refleja el estado actual del repositorio. Devuelve errores."""
    estado = recopilar_estado()
    esperado_json = render_json(estado)
    esperado_html = render_html(estado)
    errores: list[str] = []

    for nombre, esperado in (("estado.json", esperado_json), ("index.html", esperado_html)):
        ruta = salida / nombre
        if not ruta.is_file():
            errores.append(f"falta {ruta.relative_to(RAIZ) if ruta.is_relative_to(RAIZ) else ruta}")
        elif ruta.read_text(encoding="utf-8") != esperado:
            errores.append(f"{ruta.relative_to(RAIZ) if ruta.is_relative_to(RAIZ) else ruta} no coincide con el estado actual")

    if not (salida / "favicon.svg").is_file():
        errores.append("falta favicon.svg en la landing")
    if not (salida / "fonts" / "inter-latin-wght-normal.woff2").is_file():
        errores.append("faltan las fuentes locales en landing/fonts/")

    return errores


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description="Genera o comprueba la landing de Quod.")
    ap.add_argument("--salida", type=Path, default=SALIDA_DEFECTO,
                    help="Directorio de salida (por defecto: landing/)")
    ap.add_argument("--check", action="store_true",
                    help="Comprueba que la landing está sincronizada con el estado actual")
    args = ap.parse_args(argv)

    if args.check:
        errores = comprobar(args.salida)
        if errores:
            print("Landing desactualizada respecto al estado del repositorio:", file=sys.stderr)
            for e in errores:
                print(f"  - {e}", file=sys.stderr)
            print("Ejecuta: python3 scripts/landing.py", file=sys.stderr)
            return 1
        print(f"Landing sincronizada ({args.salida})")
        return 0

    estado = escribir(args.salida)
    t = estado["totales"]
    rm = estado["roadmap"]
    print(
        f"Landing de {estado['proyecto']} ({estado['dominio']}) generada en {args.salida}: "
        f"{t['teoremas']} teoremas, {t['casos']} casos, "
        f"{t['modulos_lean']} módulos ({t['aristas_imports']} imports), "
        f"roadmap {rm['completados_hitos']}/{rm['total_hitos']}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
