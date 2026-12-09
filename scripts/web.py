#!/usr/bin/env python3
"""Explorador web de la formalización: genera `web/` (HTML/CSS/JS estáticos + JSON de datos).

  python3 scripts/web.py                  genera web/ (copia web-src/ y escribe los JSON)
  python3 scripts/web.py --salida DIR     en otro directorio
  python3 -m http.server -d web           para verlo en local

Todo sale del repositorio, reutilizando los analizadores existentes:
  - scripts/norma.py: texto oficial por apartado, citas `[CE x.y]` y apartados «no formalizado»;
  - scripts/auditoria.py: notas interpretativas (Interpretación, Simplificación, Duda, Laguna,
    Fricción) y campos de `Criterios`, con su Caso y su Fuente;
  - fuentes/remisiones/CE.tsv: remisiones a leyes externas;
  - un recorrido propio de los .lean para las declaraciones (tipo, nombre, docstring, línea,
    código) y los imports.

El front end (`web-src/`) usa solo URLs relativas: se puede servir desde cualquier subruta.
"""
from __future__ import annotations

import argparse
import json
import re
import shutil
import subprocess
import sys
from datetime import date
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import auditoria  # noqa: E402
import norma  # noqa: E402

RAIZ = norma.RAIZ
REPO = "https://github.com/PabloPC05/lean-ley-espanola/blob/main/"
DECL = auditoria.DECL
MAX_FUENTE = 70          # líneas de código que se guardan por declaración
COMPROBACIONES = ("theorem", "lemma", "example")

# Flujos de CE/Flujos.lean. Los pasos están escritos a mano a partir de la cabecera de cada
# «## Flujo N» y del docstring del módulo; los artículos de cada paso son los que esos textos
# citan. `rama` agrupa pasos alternativos (solo en la reforma constitucional).
FLUJOS = [
    {"id": 1, "titulo": "Ley ordinaria", "escenario": "EscenarioLeyOrdinaria",
     "ejemplo": "leyOrdinariaDelGobierno", "variante": "leyOrdinariaConVetoNoLevantado",
     "pasos": [
         ("Iniciativa", "Gobierno, Congreso, Senado, Asambleas autonómicas o iniciativa popular.", ["87.1", "87.2", "87.3"]),
         ("Congreso", "Proyecto del Gobierno y tramitación de la proposición.", ["88", "89.1", "89.2"]),
         ("Senado", "Veto o enmiendas: plazo de dos meses.", ["90.1", "90.2"]),
         ("Levantamiento del veto", "El Congreso lo levanta por mayoría absoluta o simple pasados dos meses.", ["90.2", "90.3"]),
         ("Sanción", "Sanción, promulgación y publicación por el Rey.", ["91"]),
     ]},
    {"id": 2, "titulo": "Ley orgánica", "escenario": "EscenarioLeyOrganica",
     "ejemplo": "leyOrganicaDeDerechos", "variante": "leyOrganicaVotadaPorPartes",
     "pasos": [
         ("Iniciativa", "Igual que la ley ordinaria.", ["87.1", "87.2", "87.3"]),
         ("Materia reservada", "¿La materia exige ley orgánica?", ["81.1"]),
         ("Votación final", "Mayoría absoluta del Congreso en votación final sobre el conjunto.", ["81.2"]),
         ("Senado", "Veto o enmiendas; el levantamiento exige la mayoría de una orgánica.", ["90.1", "90.2", "90.3"]),
         ("Sanción", "Sanción, promulgación y publicación.", ["91"]),
     ]},
    {"id": 3, "titulo": "Decreto-ley", "escenario": "EscenarioDecretoLey",
     "ejemplo": "decretoLeyConvalidado", "variante": "decretoLeySinConvalidar",
     "pasos": [
         ("Dictado", "El Gobierno lo dicta en caso de extraordinaria y urgente necesidad.", ["86.1"]),
         ("Convalidación", "El Congreso debe pronunciarse en treinta días.", ["86.2"]),
         ("Proyecto de ley", "Tramitación como proyecto por el procedimiento de urgencia.", ["86.3"]),
     ]},
    {"id": 4, "titulo": "Reforma constitucional", "escenario": "EscenarioReformaOrdinaria",
     "ejemplo": "reformaDel49", "variante": "reformaConSolicitudExtemporanea",
     "pasos": [
         ("Iniciativa", "Gobierno, Congreso, Senado o Asambleas autonómicas.", ["166"], None),
         ("Límite temporal", "No en guerra ni bajo un estado del art. 116.", ["169"], None),
         ("Aprobación ordinaria", "Tres quintos de cada Cámara; comisión paritaria.", ["167.1", "167.2"], "Procedimiento ordinario"),
         ("Referéndum", "Si lo solicita una décima parte de una Cámara en quince días.", ["167.3"], "Procedimiento ordinario"),
         ("Procedimiento agravado", "Dos tercios, disolución, ratificación y referéndum.", ["168.1", "168.2", "168.3"], "Procedimiento agravado"),
     ]},
    {"id": 5, "titulo": "Investidura fallida y repetición electoral", "escenario": "EscenarioInvestidura",
     "ejemplo": "investiduraFallida", "variante": "eleccionesFueraDePlazo",
     "pasos": [
         ("Propuesta de candidato", "El Rey propone previa consulta.", ["99.1"]),
         ("Votaciones", "Mayoría absoluta y, si no, simple a las 48 horas.", ["99.3"]),
         ("Propuestas sucesivas", "Dos meses desde la primera votación.", ["99.4"]),
         ("Disolución", "Si transcurren dos meses sin investidura.", ["99.5", "115.3"]),
         ("Elecciones", "Entre treinta y sesenta días desde la disolución.", ["68.4", "68.6"]),
     ]},
    {"id": 6, "titulo": "Moción de censura", "escenario": "EscenarioCensura",
     "ejemplo": "mocionDeCensuraAprobada", "variante": "mocionVotadaAntesDePlazo",
     "pasos": [
         ("Presentación", "Una décima parte de los diputados, con candidato alternativo.", ["113.2"]),
         ("Plazos", "Cinco días para alternativas, votación pasados cinco días.", ["113.3"]),
         ("Adopción", "Mayoría absoluta del Congreso.", ["113.1"]),
         ("Efectos", "Cese del Gobierno y nombramiento del candidato.", ["114.2"]),
         ("Sin disolución", "No cabe disolver mientras está en trámite.", ["115.2"]),
     ]},
    {"id": 7, "titulo": "Estado de excepción", "escenario": "EscenarioExcepcion",
     "ejemplo": "estadoDeExcepcion", "variante": "excepcionSinDerechoSuspendible",
     "pasos": [
         ("Declaración", "Acuerdo del Gobierno con autorización del Congreso.", ["116.3"]),
         ("Suspensión de derechos", "Solo los del art. 55.1.", ["55.1"]),
         ("Congreso no disuelto", "Funcionamiento garantizado durante el estado.", ["116.5"]),
     ]},
    {"id": 8, "titulo": "Tratado internacional", "escenario": "EscenarioTratado",
     "ejemplo": "tratadoPoliticoDeDerechos", "variante": "tratadoContrarioSinRevision",
     "pasos": [
         ("Requerimiento", "El Gobierno o una Cámara piden al Tribunal Constitucional que se pronuncie.", ["95.1", "95.2"]),
         ("Autorización de las Cortes", "Previa para los tratados del art. 94.1.", ["94.1"]),
         ("Incorporación", "Publicado oficialmente, forma parte del ordenamiento interno.", ["96.1"]),
     ]},
    {"id": 9, "titulo": "Acceso a la autonomía", "escenario": "EscenarioAutonomia",
     "ejemplo": "estatutoDeUnaProvincia", "variante": "estatutoConIniciativaInsuficiente",
     "pasos": [
         ("Iniciativa", "Diputaciones o corporaciones con dos tercios de municipios y mayoría del censo.", ["143.2"]),
         ("Proyecto de Estatuto", "Lo elabora la asamblea de parlamentarios y diputados.", ["146"]),
         ("Ley orgánica", "Aprobación por las Cortes como ley orgánica.", ["81.1", "81.2", "147.1"]),
     ]},
]


# ---------------------------------------------------------------- Lean

def modulo_de(f: Path) -> str:
    return ".".join(f.relative_to(RAIZ).with_suffix("").parts)


def parsear_lean(f: Path, ctx_global: dict) -> list[dict]:
    """Declaraciones de un .lean. Las que llevan docstring se guardan siempre; los teoremas y
    ejemplos sin cita propia heredan las citas de la última definición documentada (aproximación
    por proximidad, marcada con `heredada`)."""
    rel = str(f.relative_to(RAIZ))
    lineas = f.read_text(encoding="utf-8").splitlines()
    n = len(lineas)
    res: list[dict] = []
    contexto: list[str] = []
    i = 0

    def fuente(j: int, tope: int) -> str:
        fin = j + 1
        while fin < n and fin - j < tope:
            l = lineas[fin]
            if l.strip() and not l[0].isspace() and not l.startswith("|"):
                break
            fin += 1
        trozo = lineas[j:fin]
        while trozo and not trozo[-1].strip():
            trozo.pop()
        return "\n".join(trozo)

    while i < n:
        l = lineas[i]
        s = l.lstrip()
        if s.startswith("/--") or s.startswith("/-!"):
            modulo = s.startswith("/-!")
            cuerpo = [s[3:]]
            fin = i
            while "-/" not in cuerpo[-1] and fin + 1 < n:
                fin += 1
                cuerpo.append(lineas[fin])
            cuerpo[-1] = cuerpo[-1].split("-/")[0]
            doc = "\n".join(cuerpo).strip()
            if modulo:
                contexto = []
                i = fin + 1
                continue
            j = fin + 1
            while j < n and not lineas[j].strip():
                j += 1
            m = DECL.match(lineas[j]) if j < n else None
            if m:
                kind, name = m.group(1), m.group(2) or "example"
                citas = auditoria.citas_de(doc) if norma.CITA.search(doc) else []
                heredada = False
                if not citas and kind in COMPROBACIONES:
                    citas, heredada = list(contexto), True
                elif citas and kind not in COMPROBACIONES:
                    contexto = list(citas)
                res.append({"k": kind, "n": name, "f": rel, "l": j + 1, "doc": doc, "c": citas,
                            "h": heredada, "src": fuente(j, MAX_FUENTE)})
                i = j + 1
            else:
                i = fin + 1
            continue
        m = DECL.match(l)
        if m and m.group(1) in COMPROBACIONES:
            res.append({"k": m.group(1), "n": m.group(2) or "example", "f": rel, "l": i + 1,
                        "doc": "", "c": list(contexto), "h": True, "src": fuente(i, 14)})
        i += 1
    return res


def importaciones(f: Path) -> list[str]:
    return [m.group(1) for l in f.read_text(encoding="utf-8").splitlines()
            if (m := re.match(r"^import\s+(LeyEspanola\.[\w.]+)", l))]


def grupo_modulo(mod: str) -> str:
    if ".Nucleo." in mod:
        return "nucleo"
    if mod.endswith((".Integracion", ".Flujos")):
        return "integracion"
    if ".Pruebas." in mod:
        return "pruebas"
    if mod.endswith((".Estructura", ".Remisiones")):
        return "apoyo"
    return "titulo"


# ---------------------------------------------------------------- Texto oficial

def limpiar_md(t: str) -> str:
    t = re.sub(r"\\(.)", r"\1", t)
    t = t.replace("**", "")
    t = re.sub(r"(?<!\w)\*(?!\s)|(?<=\S)\*(?!\w)", "", t)
    return re.sub(r"\n{3,}", "\n\n", t).strip()


def nombres_estructura() -> dict:
    nombres = {}
    for l in norma.NORMA_CE.read_text(encoding="utf-8").splitlines():
        if m := re.match(r"^## T[ÍI]TULO (PRELIMINAR|[IVX]+)\.?\s*(.*)", l):
            nombres[("t", "preliminar" if m.group(1) == "PRELIMINAR" else m.group(1))] = m.group(2).strip()
            t = "preliminar" if m.group(1) == "PRELIMINAR" else m.group(1)
        elif m := re.match(r"^### CAP[ÍI]TULO (\w+)\.?\s*(.*)", l):
            c = norma.CAPITULOS.get(m.group(1)) or norma.romano_a_int(m.group(1))
            nombres[("c", t, c)] = m.group(2).strip()
        elif m := re.match(r"^#### Sección (\d+)\.?ª?\s*(.*)", l):
            nombres[("s", t, c, int(m.group(1)))] = m.group(2).strip()
    return nombres


def titulo_remision(norma_id: str) -> str:
    ruta = RAIZ / "fuentes/es" / f"{norma_id}.md"
    if not ruta.exists():
        return norma_id
    m = re.search(r'^title: "(.*)"', ruta.read_text(encoding="utf-8"), re.M)
    return m.group(1) if m else norma_id


# ---------------------------------------------------------------- Datos

def construir() -> tuple[dict, list[dict]]:
    preceptos = norma.leer(norma.NORMA_CE)
    textos = norma.textos_por_apartado(preceptos)
    citados, no_form, motivos = norma.leer_citas(norma.LEYES["CE"])
    nombres = nombres_estructura()

    # Declaraciones
    # Solo la Constitución (y Nucleo/): los módulos de otras leyes no entran en este explorador.
    ficheros = auditoria.modulos_de(norma.LEYES["CE"])
    decls: list[dict] = []
    for f in ficheros:
        decls += parsear_lean(f, {})
    for d in decls:
        d["url"] = f"{REPO}{d['f']}#L{d['l']}"

    # Notas (auditoría)
    notas = []
    for f in ficheros:
        notas += auditoria.analizar(f, norma.LEYES["CE"])
    notas_json = []
    for n in notas:
        notas_json.append({"tipo": n.tipo, "fichero": n.fichero, "linea": n.linea,
                           "decl": n.declaracion, "citas": n.citas, "texto": n.texto,
                           "caso": n.caso, "fuente": n.fuente, "defecto": n.defecto,
                           "respaldada": auditoria.respaldada(n),
                           "url": f"{REPO}{n.fichero}#L{n.linea}"})

    # Remisiones
    remisiones = []
    ruta = RAIZ / "fuentes/remisiones/CE.tsv"
    for l in ruta.read_text(encoding="utf-8").splitlines():
        if l.strip() and not l.startswith(("#", "apartado\t")):
            c = l.split("\t") + [""] * 5
            nid = c[3].strip()
            remisiones.append({"apartado": c[0], "tipo": c[1], "fragmento": c[2], "norma": nid,
                               "norma_titulo": titulo_remision(nid) if nid else "", "nota": c[4]})

    # Apartados
    apartados: dict[str, dict] = {}
    articulos: dict[str, dict] = {}
    for p in preceptos:
        claves = p.apartados()
        articulos[p.clave] = {"clave": p.clave, "titulo": p.titulo, "capitulo": p.capitulo,
                              "seccion": p.seccion, "apartados": claves}
        for a in claves:
            nf = a in no_form or p.clave in no_form
            motivo = (motivos.get(a) or motivos.get(p.clave, "")) if nf else ""
            parcial = motivo.startswith("[en parte] ")
            apartados[a] = {"art": p.clave, "texto": limpiar_md(textos[a]),
                            "estado": "no_formalizado" if nf else "formalizado",
                            "motivo": motivo.removeprefix("[en parte] "), "parcial": parcial,
                            "notas": [], "decls": [], "remisiones": [],
                            "ejemplos": 0, "teoremas": 0}
    general: dict[str, dict] = {p.clave: {"notas": [], "decls": [], "remisiones": []} for p in preceptos}

    def destinos(c: str) -> list[dict]:
        if c in apartados:
            return [apartados[c]]
        return [general[c]] if c in general else []

    for i, d in enumerate(decls):
        for c in d["c"]:
            for t in destinos(c):
                t["decls"].append(i)
            if c in apartados:
                if d["k"] == "example":
                    apartados[c]["ejemplos"] += 1
                elif d["k"] in ("theorem", "lemma"):
                    apartados[c]["teoremas"] += 1
    for i, n in enumerate(notas_json):
        for c in n["citas"]:
            for t in destinos(c):
                t["notas"].append(i)
    for i, r in enumerate(remisiones):
        for t in destinos(r["apartado"]):
            t["remisiones"].append(i)
    # estado visual: laguna/fricción, nota interpretativa
    for a, ap in apartados.items():
        tipos = {notas_json[i]["tipo"] for i in ap["notas"]}
        ap["laguna"] = bool(tipos & {"Laguna", "Fricción"})
        ap["nota"] = bool(tipos)
        ap["criterio"] = "Criterio" in tipos
    # Artículos citados enteros: marcan las notas generales sobre los apartados (solo estado)
    for art, g in general.items():
        tipos = {notas_json[i]["tipo"] for i in g["notas"]}
        for a in articulos[art]["apartados"]:
            if a != art and tipos:
                apartados[a]["nota_general"] = True
                if tipos & {"Laguna", "Fricción"}:
                    apartados[a]["laguna"] = True

    # Estructura
    orden = list(articulos)
    for k, c in enumerate(orden):
        articulos[c]["prev"] = orden[k - 1] if k else None
        articulos[c]["next"] = orden[k + 1] if k + 1 < len(orden) else None
        articulos[c]["general"] = general[c]
    arbol: list[dict] = []
    for p in preceptos:
        if p.titulo is None:
            grupo_id = "disposiciones"
            nombre = "Disposiciones"
        else:
            grupo_id = p.titulo
            nombre = ("Título preliminar" if p.titulo == "preliminar" else f"Título {p.titulo}")
            if t := nombres.get(("t", p.titulo)):
                nombre += f". {t}"
        if not arbol or arbol[-1]["id"] != grupo_id:
            arbol.append({"id": grupo_id, "nombre": nombre, "capitulos": []})
        tit = arbol[-1]
        etiq = None
        if p.capitulo:
            etiq = f"Capítulo {p.capitulo}"
            if n := nombres.get(("c", p.titulo, p.capitulo)):
                etiq += f". {n}"
        if p.seccion:
            etiq = (etiq or "") + f" · Sección {p.seccion}"
            if n := nombres.get(("s", p.titulo, p.capitulo, p.seccion)):
                etiq += f". {n}"
        if not tit["capitulos"] or tit["capitulos"][-1]["nombre"] != etiq:
            tit["capitulos"].append({"nombre": etiq, "articulos": []})
        tit["capitulos"][-1]["articulos"].append(p.clave)

    # Módulos
    modulos = []
    for f in ficheros:
        mod = modulo_de(f)
        modulos.append({"id": mod, "grupo": grupo_modulo(mod), "ruta": str(f.relative_to(RAIZ)),
                        "imports": importaciones(f), "lineas": len(f.read_text(encoding="utf-8").splitlines())})

    # Flujos: enlaza escenarios por nombre dentro de Flujos.lean
    en_flujos = {d["n"]: i for i, d in enumerate(decls) if d["f"].endswith("CE/Flujos.lean")}
    flujos = []
    for fl in FLUJOS:
        pasos = []
        for p in fl["pasos"]:
            pasos.append({"nombre": p[0], "descripcion": p[1], "articulos": p[2],
                          "rama": p[3] if len(p) > 3 else None})
        flujos.append({"id": fl["id"], "titulo": fl["titulo"], "pasos": pasos,
                       "decls": {k: en_flujos.get(fl[k]) for k in ("escenario", "ejemplo", "variante")}})

    # Cifras
    teoremas = ejemplos = 0
    for f in ficheros:
        txt = f.read_text(encoding="utf-8")
        teoremas += len(re.findall(r"^\s*(?:private\s+)?theorem\s", txt, re.M))
        ejemplos += len(re.findall(r"^\s*example\s", txt, re.M))
    tipos = {}
    for n in notas_json:
        tipos[n["tipo"]] = tipos.get(n["tipo"], 0) + 1
    por_estado = {"formalizado": 0, "no_formalizado": 0}
    for a in apartados.values():
        por_estado[a["estado"]] += 1
    con_laguna = sum(1 for a in apartados.values() if a["laguna"])
    con_nota = sum(1 for a in apartados.values() if a["nota"] or a.get("nota_general"))
    try:
        commit = subprocess.run(["git", "rev-parse", "--short", "HEAD"], cwd=RAIZ, capture_output=True,
                                text=True).stdout.strip()
    except OSError:
        commit = ""
    stats = {
        "parcialmente_no_formalizados": sum(1 for a in apartados.values() if a["parcial"]),
        "apartados": len(apartados), "apartados_citados": sum(1 for a in apartados if a in citados or apartados[a]["art"] in citados),
        "formalizados": por_estado["formalizado"], "no_formalizados": por_estado["no_formalizado"],
        "teoremas": teoremas, "ejemplos": ejemplos,
        "notas": len(notas_json), "notas_con_caso": sum(1 for n in notas_json if n["caso"]),
        "notas_con_fuente": sum(1 for n in notas_json if n["respaldada"]),
        "tipos": tipos, "criterios": tipos.get("Criterio", 0), "lagunas": tipos.get("Laguna", 0),
        "fricciones": tipos.get("Fricción", 0), "remisiones": len(remisiones),
        "remisiones_con_norma": sum(1 for r in remisiones if r["norma"]),
        "modulos": len(modulos), "lineas_lean": sum(m["lineas"] for m in modulos),
        "declaraciones": len(decls), "articulos": sum(1 for a in articulos if a.isdigit()),
        "apartados_con_laguna": con_laguna, "apartados_con_nota": con_nota,
    }
    datos = {"meta": {"generado": date.today().isoformat(), "commit": commit, "repo": REPO,
                      "norma": "Constitución Española (BOE-A-1978-31229), consolidada a 2026"},
             "stats": stats, "arbol": arbol, "articulos": articulos, "apartados": apartados,
             "notas": notas_json, "remisiones": remisiones, "flujos": flujos, "modulos": modulos}
    return datos, decls


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--salida", type=Path, default=RAIZ / "web")
    a = ap.parse_args()
    datos, decls = construir()
    out = a.salida
    if out.exists():
        shutil.rmtree(out)
    shutil.copytree(RAIZ / "web-src", out)
    (out / "datos.json").write_text(json.dumps(datos, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    (out / "declaraciones.json").write_text(json.dumps(decls, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    s = datos["stats"]
    print(f"Escrito {out}: {s['apartados']} apartados ({s['formalizados']} formalizados, "
          f"{s['no_formalizados']} no formalizados), {s['declaraciones']} declaraciones, "
          f"{s['notas']} notas, {s['remisiones']} remisiones")
    return 0


if __name__ == "__main__":
    sys.exit(main())
