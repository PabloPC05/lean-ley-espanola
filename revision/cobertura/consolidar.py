#!/usr/bin/env python3
"""Consolidador idempotente de los inventarios de cobertura en revision/cobertura/.

Objetivos:
  1. Validar todos los *.tareas.json presentes y reportar anomalías de esquema,
     tipos, IDs, dependencias, citas y rutas de fichero.
  2. Detectar duplicados y solapes entre bloques (LIRPF l1-l6, Modelo 100 c1-c5,
     Reglamento r1-r2, CCAA a1-a8, Forales f1-f4 y Anexos s1-s5).
  3. Fusionar, deduplicar y priorizar todas las tareas disponibles en:
       - Prioridad 1: apartados PARCIAL (cierre de reglas parciales/defectos en
         módulos existentes).
       - Prioridad 2: Reglamento IRPF (r1-r2 y reglas puras de RIRPF).
       - Prioridad 3: huecos de Modelo 100 / CCAA / forales / LIRPF faltante.
       - Prioridad 4: bloques anexos s1-s5 (s3, s5 y futuros s1, s2, s4).
  4. Generar revision/cobertura/backlog-maestro.json y revision/cobertura/RESUMEN.md
     de forma determinista e idempotente (sin marcas de tiempo variables),
     indicando qué bloques faltan todavía para re-ejecutar en segundos.
"""

from __future__ import annotations

import argparse
import json
import os
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path
from typing import Any

REQUIRED_FIELDS = (
    "id",
    "titulo",
    "fuente",
    "fichero",
    "citas",
    "descripcion",
    "depende_de",
    "tamano",
)

VALID_TAMANOS = {"S", "M", "L"}
TAMANO_RANK = {"S": 1, "M": 2, "L": 3}

EXPECTED_BLOCKS: list[tuple[str, str, list[str]]] = [
    ("LIRPF", "l", ["l1", "l2", "l3", "l4", "l5", "l6"]),
    ("Modelo 100", "c", ["c1", "c2", "c3", "c4", "c5"]),
    ("Reglamento IRPF", "r", ["r1", "r2"]),
    ("CCAA (IRPF autonómico)", "a", ["a1", "a2", "a3", "a4", "a5", "a6", "a7", "a8"]),
    ("Forales (IRPF)", "f", ["f1", "f2", "f3", "f4"]),
    ("Anexos (s1-s5)", "s", ["s1", "s2", "s3", "s4", "s5"]),
]

# Mapeo de ficheros parciales de s5 a prefijos únicos para eliminar colisiones tmp-XXX
S5_PARTIAL_PREFIX = {
    "s5.parcial-informativos.tareas.json": "s5-inf",
    "s5.parcial-leta-foral.tareas.json": "s5-leta",
    "s5.parcial-retenciones.tareas.json": "s5-ret",
    "s5_reta_cot.tareas.json": "s5-cot",
    "s5_reta_prest.tareas.json": "s5-prest",
}

# Mapeo de CCAA mencionadas en c5 Anexo B a su bloque autonómico a1-a8
CCAA_TO_BLOCK: list[tuple[str, str]] = [
    ("andalucia", "a1"),
    ("aragon", "a1"),
    ("asturias", "a2"),
    ("balears", "a2"),
    ("baleares", "a2"),
    ("canarias", "a3"),
    ("cantabria", "a3"),
    ("castilla-la mancha", "a4"),
    ("castilla y leon", "a4"),
    ("cataluna", "a5"),
    ("extremadura", "a5"),
    ("galicia", "a6"),
    ("madrid", "a6"),
    ("murcia", "a7"),
    ("rioja", "a7"),
    ("valenciana", "a8"),
    ("valencia", "a8"),
]

STOPWORDS_ES = {
    "de", "del", "la", "las", "el", "los", "en", "y", "o", "a", "al", "por",
    "para", "con", "sin", "sobre", "su", "sus", "un", "una", "unos", "unas",
    "que", "se", "no", "si", "art", "arts", "articulo", "articulos", "ley",
    "reglamento", "apartado", "apartados", "parrafo", "letra", "letras",
    "anexo", "catalogo", "deducciones", "completar", "formalizar", "regla",
    "reglas", "modulo", "casillas", "casilla", "modelo",
}

PRIORITY_LABELS = {
    1: "P1 — Apartados PARCIAL",
    2: "P2 — Reglamento IRPF",
    3: "P3 — Huecos Modelo 100 / CCAA / Forales / LIRPF",
    4: "P4 — Bloques anexos s1-s5",
}


def strip_accents(text: str) -> str:
    table = str.maketrans(
        "áéíóúüñÁÉÍÓÚÜÑ",
        "aeiouunAEIOUUN",
    )
    return text.translate(table)


def block_of_filename(filename: str) -> str:
    if filename.startswith("s5"):
        return "s5"
    return filename.split(".")[0]


def family_of_block(block: str) -> str:
    return block[0] if block else "?"


def normalize_fichero(fichero: str) -> str:
    return re.sub(r"\s*\(nuevo\)\s*$", "", fichero).strip()


def normalize_cita(cita: str) -> str:
    s = cita.strip()
    s = s.replace("[", "").replace("]", "").strip()
    s = re.sub(r"\s+", " ", s)
    # Normalizar variantes comunes de disposiciones (DA 26.ª -> DA26)
    s = re.sub(r"\b(D[ATDF])\s*(\d+)\s*\.?[ªº]?\b", r"\1\2", s, flags=re.IGNORECASE)
    return s


def cita_key(cita: str) -> str:
    s = normalize_cita(cita).lower()
    s = strip_accents(s)
    s = s.rstrip(")")
    return s


def cita_norm_and_art(cita: str) -> tuple[str, str]:
    """Devuelve (norma_normalizada, articulo_base) si es reconocible."""
    s = strip_accents(normalize_cita(cita))
    m = re.match(
        r"^([A-Za-z0-9/.\-]+(?:\s+[A-Za-z0-9/.\-]+)?)\s+"
        r"(\d+(?:-\d+)?(?:\s*(?:bis|ter|quater|quinquies))?|D[ATDF]\d+)\b",
        s,
        flags=re.IGNORECASE,
    )
    if not m:
        return ("", "")
    norm = re.sub(r"\s+", " ", m.group(1)).upper()
    art = re.sub(r"\s+", " ", m.group(2)).upper()
    return (norm, art)


def title_tokens(text: str) -> set[str]:
    cleaned = strip_accents(text.lower())
    toks = re.findall(r"[a-z0-9]+", cleaned)
    return {t for t in toks if len(t) >= 3 and t not in STOPWORDS_ES}


def discover_input_files(cobertura_dir: Path) -> tuple[list[Path], list[str], list[str]]:
    """Devuelve (ficheros_a_procesar, ficheros_parciales_omitidos, otros_json)."""
    all_json = sorted(cobertura_dir.glob("*.json"))
    tareas_files: list[Path] = []
    other_json: list[str] = []

    for p in all_json:
        name = p.name
        if name == "backlog-maestro.json":
            continue
        if name.endswith(".tareas.json"):
            tareas_files.append(p)
        else:
            other_json.append(name)

    # Si existe s5.tareas.json consolidado, omitir los parciales de s5 para no duplicar
    names = {p.name for p in tareas_files}
    skipped_partials: list[str] = []
    if "s5.tareas.json" in names:
        filtered: list[Path] = []
        for p in tareas_files:
            if p.name != "s5.tareas.json" and p.name.startswith("s5"):
                skipped_partials.append(p.name)
            else:
                filtered.append(p)
        tareas_files = filtered

    return tareas_files, sorted(skipped_partials), sorted(other_json)


def parse_md_coverage(md_path: Path) -> dict[str, Any]:
    """Extrae recuentos de estados y referencias de unidades PARCIAL de un .md."""
    result: dict[str, Any] = {
        "existe": md_path.exists(),
        "counts": Counter(),
        "parcial_refs": set(),
        "parcial_task_ids": set(),
    }
    if not md_path.exists():
        return result

    text = md_path.read_text(encoding="utf-8")

    # Detectar si es el bloque r2 (que tiene tabla específica de apartados a medias con columna Tarea)
    in_r2_medias = False
    for line in text.splitlines():
        if re.match(r"^##\s+.*(a medias|parcial)", line, re.IGNORECASE):
            in_r2_medias = True
        elif line.startswith("## "):
            in_r2_medias = False

        if not line.strip().startswith("|"):
            continue
        cols = [c.strip() for c in line.strip().strip("|").split("|")]
        if len(cols) < 2:
            continue
        first = cols[0]
        if first.startswith("---") or re.match(
            r"^(\*\*|`)?(unidad|estado|apartado|pieza|nivel|norma|total|clave|id|orden|fuente)",
            first,
            re.IGNORECASE,
        ):
            continue
        if re.match(
            r"^(\*\*|`)?(FORMALIZADO|PARCIAL|FALTA|NO FORMALIZABLE|FUERA DE ALCANCE|SIN VERIFICAR)\b",
            first,
            re.IGNORECASE,
        ):
            continue

        if in_r2_medias and len(cols) >= 5:
            # Columna final suele tener ID de tarea como r2-001, r2-024...
            for tid in re.findall(r"\b[a-z]\d+-\d{3}\b", cols[-1]):
                result["parcial_task_ids"].add(tid)

        # Buscar columna de estado en cols[1:4]
        status = None
        for sc in cols[1:4]:
            m = re.match(
                r"^(\*\*|`)?(FORMALIZADO|PARCIAL|FALTA|NO FORMALIZABLE|FUERA DE ALCANCE|SIN VERIFICAR|F|P|X|NF|FA)(\*\*|`)?(\s|\(|$|—)",
                sc,
            )
            if m:
                code = m.group(2)
                mapping = {
                    "F": "FORMALIZADO",
                    "P": "PARCIAL",
                    "X": "FALTA",
                    "NF": "NO FORMALIZABLE",
                    "FA": "FUERA DE ALCANCE",
                }
                status = mapping.get(code, code)
                break

        if status:
            result["counts"][status] += 1
            if status == "PARCIAL":
                # Extraer casillas [0012]
                for cas in re.findall(r"\[(\d{4})\]", first):
                    result["parcial_refs"].add(f"CAS:{cas}")
                # Extraer referencias completas norma+artículo o art. N.M
                norm_first = strip_accents(first.replace("`", ""))
                for m_art in re.findall(
                    r"\b(?:LIRPF|RIRPF|LISD|RISD|TRLITPAJD|RITPAJD|LIP|TRLGSS|LETA|RGAT|RIVA|"
                    r"LIRPFN|NFB|NFG|CEPV|Alava|Andalucia|Aragon|Asturias|Balears|Canarias|"
                    r"Cantabria|Cataluna|Extremadura|Galicia|Madrid|Murcia|Rioja|Valencia)\s+"
                    r"(\d+(?:-\d+)?(?:\s*(?:bis|ter|quater|quinquies))?(?:\.\d+(?:\.[a-z])?|\.[a-z])?|D[ATDF]\s*\d+)",
                    norm_first,
                    flags=re.IGNORECASE,
                ):
                    ref = re.sub(r"\s+", " ", m_art).lower()
                    result["parcial_refs"].add(f"ART:{ref}")
                for m_art2 in re.findall(
                    r"\bart(?:iculo|\.)?\s+(\d+(?:-\d+)?(?:\s*(?:bis|ter|quater|quinquies))?(?:\.\d+(?:\.[a-z])?|\.[a-z])?)",
                    norm_first,
                    flags=re.IGNORECASE,
                ):
                    ref = re.sub(r"\s+", " ", m_art2).lower()
                    result["parcial_refs"].add(f"ART:{ref}")
                # Para tablas donde la primera columna empieza por número de artículo (p. ej. "308.1.a.5.ª (...)" o "127 bis")
                m_lead = re.match(
                    r"^(\d+(?:-\d+)?(?:\s*(?:bis|ter|quater|quinquies))?(?:\.\d+(?:\.[a-z])?|\.[a-z])?)\b",
                    norm_first,
                    flags=re.IGNORECASE,
                )
                if m_lead:
                    ref = re.sub(r"\s+", " ", m_lead.group(1)).lower()
                    result["parcial_refs"].add(f"ART:{ref}")
                # Disposiciones DA/DT/DF
                for m_disp in re.findall(r"\b(D[ATDF])\s*\.?\s*(\d+)\b", norm_first, flags=re.IGNORECASE):
                    result["parcial_refs"].add(f"DISP:{(m_disp[0] + m_disp[1]).upper()}")

    return result


def extract_task_refs(task: dict[str, Any]) -> set[str]:
    refs: set[str] = set()
    for cas in re.findall(r"\[(\d{4})\]", task.get("titulo", "") + " " + task.get("descripcion", "")):
        refs.add(f"CAS:{cas}")
    for c in task.get("citas", []):
        nc = strip_accents(normalize_cita(c))
        for m_disp in re.findall(r"\b(D[ATDF])\s*(\d+)\b", nc, flags=re.IGNORECASE):
            refs.add(f"DISP:{(m_disp[0] + m_disp[1]).upper()}")
        # Parte numérica tras el nombre de norma
        m = re.search(
            r"\b(\d+(?:-\d+)?(?:\s*(?:bis|ter|quater|quinquies))?(?:\.\d+(?:\.[a-z])?|\.[a-z])?)\b",
            nc,
            flags=re.IGNORECASE,
        )
        if m:
            val = re.sub(r"\s+", " ", m.group(1)).lower()
            refs.add(f"ART:{val}")
            # También artículo base sin subapartado si tiene punto (p. ej. 7.d -> 7)
            if "." in val:
                refs.add(f"ART_BASE:{val.split('.')[0]}")
    return refs


def validate_and_load(
    files: list[Path],
    repo_root: Path,
) -> tuple[list[dict[str, Any]], dict[str, Any], dict[str, dict[str, Any]]]:
    """Valida todos los *.tareas.json y devuelve (tareas_normalizadas, informe_validacion, md_info)."""
    anomalies: list[dict[str, Any]] = []
    file_summaries: list[dict[str, Any]] = []
    raw_tasks: list[dict[str, Any]] = []
    md_info: dict[str, dict[str, Any]] = {}

    # 1. Lectura y validación sintáctica / de esquema por fichero
    for path in files:
        fname = path.name
        block = block_of_filename(fname)
        md_path = path.with_name(fname.replace(".tareas.json", ".md"))
        md_info[fname] = parse_md_coverage(md_path)

        try:
            data = json.loads(path.read_text(encoding="utf-8"))
        except json.JSONDecodeError as exc:
            anomalies.append({
                "severidad": "error",
                "tipo": "json_invalido",
                "fichero": fname,
                "detalle": str(exc),
            })
            file_summaries.append({
                "fichero": fname,
                "bloque": block,
                "valido": False,
                "tareas": 0,
            })
            continue

        if not isinstance(data, list):
            anomalies.append({
                "severidad": "error",
                "tipo": "raiz_no_lista",
                "fichero": fname,
                "detalle": f"Se esperaba list, se encontró {type(data).__name__}",
            })
            continue

        extra_fields_counter: Counter[str] = Counter()
        fuente_list_count = 0
        bracket_citas_count = 0
        unclosed_bracket_citas: list[str] = []
        nuevo_suffix_count = 0
        non_lean_ficheros: list[tuple[str, str]] = []
        zero_indexed_ids: list[str] = []

        for idx, item in enumerate(data):
            if not isinstance(item, dict):
                anomalies.append({
                    "severidad": "error",
                    "tipo": "elemento_no_objeto",
                    "fichero": fname,
                    "indice": idx,
                    "detalle": f"Elemento {idx} es {type(item).__name__}",
                })
                continue

            tid = str(item.get("id", f"idx-{idx}"))

            for req in REQUIRED_FIELDS:
                if req not in item:
                    anomalies.append({
                        "severidad": "error",
                        "tipo": "campo_faltante",
                        "fichero": fname,
                        "id": tid,
                        "detalle": f"Falta campo obligatorio '{req}'",
                    })

            for k in item:
                if k not in REQUIRED_FIELDS:
                    extra_fields_counter[k] += 1

            # Tipos de campos
            for str_field in ("id", "titulo", "fichero", "descripcion", "tamano"):
                val = item.get(str_field)
                if val is not None and not isinstance(val, str):
                    anomalies.append({
                        "severidad": "error",
                        "tipo": "tipo_incorrecto",
                        "fichero": fname,
                        "id": tid,
                        "detalle": f"'{str_field}' es {type(val).__name__}, se esperaba str",
                    })
                elif isinstance(val, str) and not val.strip():
                    anomalies.append({
                        "severidad": "aviso",
                        "tipo": "campo_vacio",
                        "fichero": fname,
                        "id": tid,
                        "detalle": f"Campo '{str_field}' vacío",
                    })

            fuente_val = item.get("fuente")
            if isinstance(fuente_val, list):
                fuente_list_count += 1
            elif fuente_val is not None and not isinstance(fuente_val, str):
                anomalies.append({
                    "severidad": "error",
                    "tipo": "tipo_incorrecto",
                    "fichero": fname,
                    "id": tid,
                    "detalle": f"'fuente' es {type(fuente_val).__name__}, se esperaba str",
                })

            for list_field in ("citas", "depende_de"):
                val = item.get(list_field)
                if val is not None and (
                    not isinstance(val, list) or not all(isinstance(x, str) for x in val)
                ):
                    anomalies.append({
                        "severidad": "error",
                        "tipo": "tipo_incorrecto",
                        "fichero": fname,
                        "id": tid,
                        "detalle": f"'{list_field}' debe ser list[str]",
                    })

            if isinstance(item.get("citas"), list):
                if len(item["citas"]) == 0:
                    anomalies.append({
                        "severidad": "aviso",
                        "tipo": "citas_vacias",
                        "fichero": fname,
                        "id": tid,
                        "detalle": "Lista 'citas' vacía",
                    })
                for c in item["citas"]:
                    if "[" in c or "]" in c:
                        bracket_citas_count += 1
                        if ("[" in c) != ("]" in c):
                            unclosed_bracket_citas.append(c)

            tam = item.get("tamano")
            if isinstance(tam, str) and tam not in VALID_TAMANOS:
                anomalies.append({
                    "severidad": "aviso",
                    "tipo": "tamano_desconocido",
                    "fichero": fname,
                    "id": tid,
                    "detalle": f"tamano='{tam}' fuera de {sorted(VALID_TAMANOS)}",
                })

            fich = item.get("fichero", "")
            if isinstance(fich, str):
                if re.search(r"\(nuevo\)\s*$", fich):
                    nuevo_suffix_count += 1
                fich_clean = normalize_fichero(fich)
                if not fich_clean.endswith(".lean"):
                    non_lean_ficheros.append((tid, fich_clean))

            if re.search(r"-000$", tid):
                zero_indexed_ids.append(tid)

            raw_tasks.append({
                "_file": fname,
                "_block": block,
                "_family": family_of_block(block),
                "_raw": item,
            })

        if fuente_list_count:
            anomalies.append({
                "severidad": "aviso",
                "tipo": "fuente_como_lista",
                "fichero": fname,
                "cantidad": fuente_list_count,
                "detalle": f"'fuente' es list[str] en {fuente_list_count}/{len(data)} tareas (el esquema común usa str); se normaliza a str unido por ' | '.",
            })
        if extra_fields_counter:
            anomalies.append({
                "severidad": "info",
                "tipo": "campos_extra",
                "fichero": fname,
                "campos": dict(sorted(extra_fields_counter.items())),
                "detalle": f"Campos adicionales fuera del esquema base de 8 campos: {sorted(extra_fields_counter.keys())}.",
            })
        if nuevo_suffix_count:
            anomalies.append({
                "severidad": "info",
                "tipo": "sufijo_nuevo_en_fichero",
                "fichero": fname,
                "cantidad": nuevo_suffix_count,
                "detalle": f"{nuevo_suffix_count} tareas incluyen el sufijo ' (nuevo)' en el campo 'fichero'; se normaliza la ruta.",
            })
        if non_lean_ficheros:
            anomalies.append({
                "severidad": "info",
                "tipo": "fichero_no_lean",
                "fichero": fname,
                "cantidad": len(non_lean_ficheros),
                "ejemplos": [f"{tid}: {fi}" for tid, fi in non_lean_ficheros[:5]],
                "detalle": f"{len(non_lean_ficheros)} tareas apuntan a ficheros que no son .lean (scripts/fuentes).",
            })
        if unclosed_bracket_citas:
            anomalies.append({
                "severidad": "aviso",
                "tipo": "corchete_sin_cerrar_en_citas",
                "fichero": fname,
                "cantidad": len(unclosed_bracket_citas),
                "ejemplos": unclosed_bracket_citas[:5],
                "detalle": f"{len(unclosed_bracket_citas)} citas tienen '[' sin cerrar ']'.",
            })
        elif bracket_citas_count:
            anomalies.append({
                "severidad": "info",
                "tipo": "citas_con_corchetes",
                "fichero": fname,
                "cantidad": bracket_citas_count,
                "detalle": f"{bracket_citas_count} citas vienen envueltas en corchetes '[...]' (otros bloques omiten corchetes).",
            })
        if zero_indexed_ids:
            anomalies.append({
                "severidad": "info",
                "tipo": "id_base_cero",
                "fichero": fname,
                "ids": zero_indexed_ids,
                "detalle": f"Numeración empieza en 000 ({zero_indexed_ids}) en lugar de 001.",
            })

        file_summaries.append({
            "fichero": fname,
            "bloque": block,
            "valido": True,
            "tareas": len(data),
            "md_existe": md_info[fname]["existe"],
            "md_estados": dict(sorted(md_info[fname]["counts"].items())),
        })

    # 2. Detectar IDs duplicados entre ficheros (p. ej. tmp-001 en s5.parcial-*)
    id_occurrences: dict[str, list[str]] = defaultdict(list)
    for rt in raw_tasks:
        id_occurrences[rt["_raw"]["id"]].append(rt["_file"])

    dup_ids = {k: v for k, v in id_occurrences.items() if len(v) > 1}
    if dup_ids:
        affected_files = sorted({fn for fns in dup_ids.values() for fn in fns})
        anomalies.append({
            "severidad": "error",
            "tipo": "ids_duplicados_entre_ficheros",
            "cantidad": len(dup_ids),
            "ficheros": affected_files,
            "ejemplos": sorted(dup_ids.keys())[:10],
            "detalle": (
                f"{len(dup_ids)} IDs se repiten en varios ficheros ({', '.join(affected_files)}). "
                "En el backlog maestro se renombran con prefijo de subbloque preservando 'id_original'."
            ),
        })

    # Construir mapa de reescritura de IDs por fichero (para tmp-*)
    id_remap_by_file: dict[tuple[str, str], str] = {}
    for rt in raw_tasks:
        fn = rt["_file"]
        orig_id = rt["_raw"]["id"]
        if orig_id.startswith("tmp-") and fn in S5_PARTIAL_PREFIX:
            num = orig_id.split("-", 1)[1]
            new_id = f"{S5_PARTIAL_PREFIX[fn]}-{num}"
            id_remap_by_file[(fn, orig_id)] = new_id
        elif len(id_occurrences[orig_id]) > 1:
            prefix = re.sub(r"[^a-z0-9]+", "-", fn.replace(".tareas.json", "").lower()).strip("-")
            id_remap_by_file[(fn, orig_id)] = f"{prefix}-{orig_id}"

    # 3. Normalizar todas las tareas y validar depende_de
    all_final_ids: set[str] = set()
    for rt in raw_tasks:
        fn = rt["_file"]
        orig_id = rt["_raw"]["id"]
        final_id = id_remap_by_file.get((fn, orig_id), orig_id)
        all_final_ids.add(final_id)

    lean_module_deps_files: Counter[str] = Counter()
    broken_deps: list[tuple[str, str, str]] = []
    normalized_tasks: list[dict[str, Any]] = []

    for rt in raw_tasks:
        fn = rt["_file"]
        blk = rt["_block"]
        fam = rt["_family"]
        item = rt["_raw"]
        orig_id = item["id"]
        final_id = id_remap_by_file.get((fn, orig_id), orig_id)

        # Normalizar fuente
        fuente_raw = item.get("fuente", "")
        if isinstance(fuente_raw, list):
            fuente_norm = " | ".join(str(x).strip() for x in fuente_raw if str(x).strip())
        else:
            fuente_norm = str(fuente_raw).strip()

        fich_norm = normalize_fichero(item.get("fichero", ""))
        fich_exists = (repo_root / fich_norm).exists() if fich_norm else False

        # Separar depende_de en tareas vs módulos Lean
        dep_tareas: list[str] = []
        dep_modulos: list[str] = []
        for d in item.get("depende_de", []):
            mapped = id_remap_by_file.get((fn, d), d)
            if mapped in all_final_ids:
                dep_tareas.append(mapped)
            elif d.startswith("LeyEspanola.") or d.startswith("LeyEspanola/") or d.startswith("Lean:"):
                dep_modulos.append(d)
                lean_module_deps_files[fn] += 1
            else:
                broken_deps.append((fn, final_id, d))

        citas_raw = item.get("citas", [])
        citas_norm = [normalize_cita(c) for c in citas_raw]

        task_obj: dict[str, Any] = {
            "id": final_id,
            "id_original": orig_id,
            "bloque": blk,
            "familia": fam,
            "fichero_origen": fn,
            "titulo": item.get("titulo", "").strip(),
            "descripcion": item.get("descripcion", "").strip(),
            "fichero": fich_norm,
            "fichero_existe": fich_exists,
            "fuente": fuente_norm,
            "citas": citas_norm,
            "depende_de": dep_tareas,
            "depende_de_modulos": dep_modulos,
            "tamano": item.get("tamano", "M"),
        }
        if "norma" in item:
            task_obj["norma"] = item["norma"]
        if "prioridad" in item:
            task_obj["prioridad_origen"] = item["prioridad"]

        normalized_tasks.append(task_obj)

    if lean_module_deps_files:
        anomalies.append({
            "severidad": "info",
            "tipo": "depende_de_con_modulos_lean",
            "cantidad_referencias": sum(lean_module_deps_files.values()),
            "ficheros": sorted(lean_module_deps_files.keys()),
            "detalle": (
                f"{sum(lean_module_deps_files.values())} entradas de 'depende_de' en "
                f"{len(lean_module_deps_files)} ficheros referencian módulos Lean (LeyEspanola.*) "
                "en lugar de IDs de tarea; se separan en 'depende_de_modulos'."
            ),
        })

    if broken_deps:
        anomalies.append({
            "severidad": "aviso",
            "tipo": "depende_de_roto",
            "cantidad": len(broken_deps),
            "ejemplos": [f"{fn}::{tid} -> {d}" for fn, tid, d in broken_deps[:10]],
            "detalle": f"{len(broken_deps)} referencias de 'depende_de' no corresponden a ninguna tarea ni módulo conocido.",
        })

    validation_report = {
        "ficheros_validados": len(file_summaries),
        "ficheros_validos": sum(1 for x in file_summaries if x["valido"]),
        "total_tareas_brutas": len(normalized_tasks),
        "errores": sum(1 for a in anomalies if a["severidad"] == "error"),
        "avisos": sum(1 for a in anomalies if a["severidad"] == "aviso"),
        "info": sum(1 for a in anomalies if a["severidad"] == "info"),
        "anomalias": anomalies,
        "por_fichero": file_summaries,
    }
    return normalized_tasks, validation_report, md_info


def classify_priority(
    task: dict[str, Any],
    md_info: dict[str, dict[str, Any]],
) -> tuple[int, str]:
    """Asigna prioridad (1..4) y motivo auditable a una tarea.

    1: Apartados PARCIAL (cierre de reglas parciales o defectos en módulos existentes).
    2: Reglamento IRPF (r1-r2 y tareas cuyo objeto principal es RIRPF).
    3: Huecos de Modelo 100 / CCAA / Forales / LIRPF faltante.
    4: Bloques anexos s1-s5.
    """
    blk = task["bloque"]
    fam = task["familia"]
    fn = task["fichero_origen"]
    fich_exists = task["fichero_existe"]
    titulo_desc = strip_accents((task["titulo"] + " " + task["descripcion"]).lower())
    md = md_info.get(fn, {})
    parcial_refs: set[str] = md.get("parcial_refs", set())
    parcial_task_ids: set[str] = md.get("parcial_task_ids", set())

    # Detectar si es tarea de cierre PARCIAL:
    # Caso 1: r2.md la señala explícitamente en su tabla de "apartados a medias"
    if task["id_original"] in parcial_task_ids:
        return (1, "Marcada explícitamente como apartado a medias en el informe del bloque")

    # Caso 2: Tarea en bloque núcleo IRPF/CCAA/M100/RIRPF/Foral o Anexo que corrige un módulo ya existente
    # y coincide con unidades PARCIAL del .md o declara explícitamente defecto/discrepancia/parcial.
    # Nota: en f3/f4 el .md marca PARCIAL por andamio estatal, aunque las tareas crean ficheros forales nuevos;
    # exigir fichero_existe para f3/f4 evita falsos positivos.
    task_refs = extract_task_refs(task)
    # Matching preciso (solo CAS:, DISP:, o ART: exacto — no ART_BASE suelto)
    precise_refs = {r for r in task_refs if not r.startswith("ART_BASE:")}
    matches_md_parcial = bool(precise_refs & parcial_refs)

    explicit_defect = bool(
        re.search(
            r"\b(defecto|discrepancia|corregir|parcial|redaccion de 2025|sustituir el `bool|"
            r"a medias|solo se modela|solo comprueba|deja como no formalizada|podar las marcas)\b",
            titulo_desc,
        )
    )

    if fam in ("l", "r", "c", "a"):
        if fich_exists and (matches_md_parcial or explicit_defect):
            return (1, "Cierra apartado PARCIAL o defecto verificado en módulo existente")
        if fam == "l" and matches_md_parcial and blk in ("l1", "l2", "l4", "l5"):
            return (1, "Cierra apartado PARCIAL en LIRPF")
        if fam == "c" and matches_md_parcial and re.search(r"\[\d{4}\]", task["titulo"] + task["descripcion"]):
            # Casillas del Modelo 100 ya parcialmente modeladas
            if fich_exists or "proyeccion" in titulo_desc or "completar" in titulo_desc:
                return (1, "Cierra casillas PARCIAL del Modelo 100")
    elif fam == "f":
        if fich_exists and (matches_md_parcial or explicit_defect):
            return (1, "Cierra integración PARCIAL en módulo foral existente")
    elif fam == "s":
        if fich_exists and explicit_defect:
            return (1, "Corrige defecto/discrepancia verificada en módulo existente del bloque anexo")

    # Prioridad 2: Reglamento IRPF (r1, r2, o tareas puramente de RIRPF en otros bloques)
    if fam == "r":
        return (2, "Reglamento del IRPF (bloque r1/r2)")

    citas_norms = [cita_norm_and_art(c)[0] for c in task["citas"] if cita_norm_and_art(c)[0]]
    if citas_norms and all(n == "RIRPF" for n in citas_norms) and fam != "s":
        return (2, "Regla del Reglamento del IRPF (citas exclusivas RIRPF)")

    # Prioridad 3: Huecos de Modelo 100 / CCAA / Forales / LIRPF faltante
    if fam in ("c", "a", "f", "l"):
        fam_names = {
            "c": "Modelo 100",
            "a": "CCAA (IRPF autonómico)",
            "f": "Forales (IRPF)",
            "l": "LIRPF (hueco FALTA)",
        }
        return (3, f"Hueco de {fam_names[fam]}")

    # Prioridad 4: Bloques anexos s1-s5
    return (4, f"Bloque anexo {blk}")


def canonical_rank(task: dict[str, Any]) -> tuple[int, int, str]:
    """Menor tupla = mayor autoridad como tarea canónica al deduplicar."""
    fam = task["familia"]
    citas_norms = [cita_norm_and_art(c)[0] for c in task["citas"] if cita_norm_and_art(c)[0]]
    # Determinar dominio dominante por citas
    if any(n == "RIRPF" for n in citas_norms) and not any(n == "LIRPF" for n in citas_norms):
        order = {"r": 1, "l": 2, "c": 3, "s": 4, "a": 5, "f": 6}
    elif any(n == "LIRPF" for n in citas_norms):
        order = {"l": 1, "r": 2, "c": 3, "a": 4, "f": 5, "s": 6}
    else:
        order = {"a": 1, "f": 2, "l": 3, "r": 4, "c": 5, "s": 6}

    fam_score = order.get(fam, 9)
    # Preferir fichero que ya existe o tarea con más citas/descripción
    exists_score = 0 if task["fichero_existe"] else 1
    return (fam_score, exists_score, task["id"])


def detect_duplicates_and_overlaps(
    tasks: list[dict[str, Any]],
    present_blocks: set[str],
) -> tuple[list[dict[str, Any]], list[dict[str, Any]], list[dict[str, Any]], dict[str, dict[str, int]]]:
    """Detecta duplicados (fusionándolos) y solapes parciales entre bloques.

    Devuelve:
      - tareas_deduplicadas
      - duplicados_fusionados (registro detallado)
      - solapes_cruzados (pares entre bloques distintos que comparten citas sin fusionarse)
      - ficheros_compartidos (rutas .lean tocadas por >1 bloque)
    """
    # Precomputar conjuntos de citas normalizadas y tokens de título
    citas_sets: dict[str, set[str]] = {}
    tok_sets: dict[str, set[str]] = {}
    task_by_id: dict[str, dict[str, Any]] = {}
    for t in tasks:
        tid = t["id"]
        task_by_id[tid] = t
        citas_sets[tid] = {cita_key(c) for c in t["citas"] if cita_key(c)}
        tok_sets[tid] = title_tokens(t["titulo"])

    merged_into: dict[str, tuple[str, str]] = {}  # dup_id -> (canon_id, motivo)
    merged_records: list[dict[str, Any]] = []

    # Regla A: Macro-tareas de c5 "Anexo B: [completar el] catálogo de deducciones de <CCAA>"
    # subsumidas por el bloque autonómico correspondiente a1-a8 si está presente.
    for t in tasks:
        if t["bloque"] != "c5":
            continue
        t_low = strip_accents(t["titulo"].lower())
        if not t_low.startswith("anexo b:") or "catalogo de deducciones" not in t_low:
            continue
        target_a_block = None
        for ccaa_kw, ablk in CCAA_TO_BLOCK:
            if ccaa_kw in t_low:
                target_a_block = ablk
                break
        if target_a_block and target_a_block in present_blocks:
            # Buscar la tarea agregadora del bloque autonómico (o la que más citas comparte)
            candidates = [x for x in tasks if x["bloque"] == target_a_block]
            best_cand = None
            best_score = (-1, "")
            for cand in candidates:
                inter = len(citas_sets[t["id"]] & citas_sets[cand["id"]])
                is_agg = 1 if ("agregado" in cand["titulo"].lower() or "integracion" in cand["fichero"].lower()) else 0
                score = (inter * 10 + is_agg, cand["id"])
                if score > best_score:
                    best_score = score
                    best_cand = cand
            if best_cand is not None:
                motivo = (
                    f"Macro-tarea de catálogo CCAA en c5 subsumida por el desglose granular "
                    f"del bloque autonómico {target_a_block} (anclada en {best_cand['id']})"
                )
                merged_into[t["id"]] = (best_cand["id"], motivo)

    # Regla B: Duplicados entre bloques distintos por solape alto de citas normalizadas
    # Índice invertido cita_key -> lista de task_ids
    inv_citas: dict[str, list[str]] = defaultdict(list)
    for tid, cset in citas_sets.items():
        for ck in cset:
            inv_citas[ck].append(tid)

    candidate_pairs: set[tuple[str, str]] = set()
    for ck, tids in inv_citas.items():
        if len(tids) < 2 or len(tids) > 40:
            continue
        for i in range(len(tids)):
            for j in range(i + 1, len(tids)):
                a, b = tids[i], tids[j]
                if task_by_id[a]["bloque"] != task_by_id[b]["bloque"]:
                    pair = (a, b) if a < b else (b, a)
                    candidate_pairs.add(pair)

    solapes: list[dict[str, Any]] = []

    for id1, id2 in sorted(candidate_pairs):
        t1, t2 = task_by_id[id1], task_by_id[id2]
        c1, c2 = citas_sets[id1], citas_sets[id2]
        inter = c1 & c2
        union = c1 | c2
        if not inter or not union:
            continue

        jaccard = len(inter) / len(union)
        contain = max(len(inter) / len(c1), len(inter) / len(c2))
        tok1, tok2 = tok_sets[id1], tok_sets[id2]
        tok_jacc = len(tok1 & tok2) / len(tok1 | tok2) if (tok1 and tok2) else 0.0
        same_file = t1["fichero"] == t2["fichero"]

        is_dup = False
        motivo = ""

        # No fusionar tareas de distintos territorios forales entre sí (comparten CEPV 6.Uno / 14.Uno)
        if t1["familia"] == "f" and t2["familia"] == "f":
            is_dup = False
        # No fusionar pruebas adversariales con tareas sustantivas
        elif ("adversarial" in t1["titulo"].lower()) != ("adversarial" in t2["titulo"].lower()):
            is_dup = False
        # Caso B1: Conjunto exacto de citas idéntico (>=2 citas, o 1 cita con solape léxico o mismo fichero)
        elif jaccard == 1.0 and (len(inter) >= 2 or tok_jacc >= 0.25 or same_file):
            is_dup = True
            motivo = f"Citas idénticas ({len(inter)}) entre {t1['bloque']} y {t2['bloque']}"
        # Caso B2: Alta similitud de citas (>=0.50) con >=2 citas compartidas y afinidad temática/fichero
        elif jaccard >= 0.50 and len(inter) >= 2 and (tok_jacc >= 0.20 or same_file or contain >= 0.80):
            is_dup = True
            motivo = (
                f"Solape alto de citas (Jaccard={jaccard:.2f}, {len(inter)} compartidas) "
                f"entre {t1['bloque']} y {t2['bloque']}"
            )
        # Caso B3: Mismo fichero .lean existente + misma cita principal + solape léxico fuerte (p. ej. c2-001 vs l4-001)
        elif same_file and jaccard >= 0.50 and tok_jacc >= 0.25:
            is_dup = True
            motivo = (
                f"Mismo fichero ({t1['fichero']}) y misma regla ({sorted(inter)[0]}) "
                f"entre {t1['bloque']} y {t2['bloque']}"
            )

        if is_dup and id1 not in merged_into and id2 not in merged_into:
            # Elegir canónica
            if canonical_rank(t1) <= canonical_rank(t2):
                canon, dup = t1, t2
            else:
                canon, dup = t2, t1
            merged_into[dup["id"]] = (canon["id"], motivo)
        else:
            solapes.append({
                "tarea_a": id1,
                "bloque_a": t1["bloque"],
                "titulo_a": t1["titulo"],
                "tarea_b": id2,
                "bloque_b": t2["bloque"],
                "titulo_b": t2["titulo"],
                "citas_compartidas": sorted(inter),
                "jaccard_citas": round(jaccard, 3),
                "mismo_fichero": same_file,
                "fusionado": (id1 in merged_into or id2 in merged_into),
            })

    # Resolver cadenas de fusión (si A -> B -> C, entonces A -> C)
    def resolve_canon(tid: str) -> str:
        seen: set[str] = set()
        cur = tid
        while cur in merged_into and cur not in seen:
            seen.add(cur)
            cur = merged_into[cur][0]
        return cur

    # Aplicar fusiones
    merged_children: dict[str, list[dict[str, Any]]] = defaultdict(list)
    for dup_id, (raw_canon, motivo) in sorted(merged_into.items()):
        canon_id = resolve_canon(raw_canon)
        dup_t = task_by_id[dup_id]
        canon_t = task_by_id[canon_id]

        # Fusionar metadatos en canon_t
        canon_citas = list(dict.fromkeys(canon_t["citas"] + dup_t["citas"]))
        canon_t["citas"] = canon_citas
        canon_t["depende_de"] = list(dict.fromkeys(canon_t["depende_de"] + dup_t["depende_de"]))
        canon_t["depende_de_modulos"] = list(
            dict.fromkeys(canon_t["depende_de_modulos"] + dup_t["depende_de_modulos"])
        )
        # Mantener prioridad más alta (menor número) y tamaño mayor
        if dup_t["prioridad_maestra"] < canon_t["prioridad_maestra"]:
            canon_t["prioridad_maestra"] = dup_t["prioridad_maestra"]
            canon_t["motivo_prioridad"] = (
                f"{dup_t['motivo_prioridad']} (heredada de {dup_id})"
            )
        if TAMANO_RANK.get(dup_t["tamano"], 2) > TAMANO_RANK.get(canon_t["tamano"], 2):
            canon_t["tamano"] = dup_t["tamano"]

        rec = {
            "id_duplicado": dup_id,
            "bloque_duplicado": dup_t["bloque"],
            "fichero_origen": dup_t["fichero_origen"],
            "titulo_duplicado": dup_t["titulo"],
            "id_canonico": canon_id,
            "bloque_canonico": canon_t["bloque"],
            "titulo_canonico": canon_t["titulo"],
            "motivo": motivo,
        }
        merged_records.append(rec)
        merged_children[canon_id].append({
            "id": dup_id,
            "bloque": dup_t["bloque"],
            "fichero_origen": dup_t["fichero_origen"],
            "motivo": motivo,
        })

    # Construir lista final deduplicada y reescribir depende_de apuntando a canónicos
    dedup_tasks: list[dict[str, Any]] = []
    for t in tasks:
        if t["id"] in merged_into:
            continue
        new_deps = []
        for d in t["depende_de"]:
            rd = resolve_canon(d)
            if rd != t["id"] and rd not in new_deps:
                new_deps.append(rd)
        t["depende_de"] = new_deps
        if t["id"] in merged_children:
            t["fusionadas"] = merged_children[t["id"]]
        dedup_tasks.append(t)

    # Orden determinista: prioridad_maestra ASC, bloque ASC, id ASC
    dedup_tasks.sort(key=lambda x: (x["prioridad_maestra"], x["bloque"], x["id"]))

    # Ficheros destino compartidos entre bloques distintos (en el backlog deduplicado)
    fich_by_blk: dict[str, Counter[str]] = defaultdict(Counter)
    for t in dedup_tasks:
        fich_by_blk[t["fichero"]][t["bloque"]] += 1
    shared_files = {
        fi: dict(sorted(cnt.items()))
        for fi, cnt in sorted(fich_by_blk.items())
        if len(cnt) > 1
    }

    # Filtrar solapes solo a los no fusionados para el informe de solapes activos
    active_solapes = [s for s in solapes if not s["fusionado"]]
    active_solapes.sort(key=lambda x: (-x["jaccard_citas"], -len(x["citas_compartidas"]), x["tarea_a"], x["tarea_b"]))

    return dedup_tasks, merged_records, active_solapes, shared_files


def compute_block_status(
    files: list[Path],
    skipped_partials: list[str],
) -> dict[str, Any]:
    """Determina qué bloques esperados están completos, parciales o faltantes."""
    filenames = {p.name for p in files}
    present_blocks: set[str] = set()
    partial_blocks: dict[str, list[str]] = {}
    missing_blocks: list[str] = []

    expected_flat = [b for _, _, blks in EXPECTED_BLOCKS for b in blks]

    for blk in expected_flat:
        exact = f"{blk}.tareas.json"
        if exact in filenames:
            present_blocks.add(blk)
        else:
            partials = sorted(fn for fn in filenames if fn.startswith(f"{blk}.") or fn.startswith(f"{blk}_"))
            if partials:
                present_blocks.add(blk)
                partial_blocks[blk] = partials
            else:
                missing_blocks.append(blk)

    extra_blocks = sorted(
        block_of_filename(fn)
        for fn in filenames
        if block_of_filename(fn) not in expected_flat
    )

    return {
        "esperados_total": len(expected_flat),
        "completos": sorted(b for b in present_blocks if b not in partial_blocks),
        "parciales": partial_blocks,
        "faltantes": missing_blocks,
        "extra": sorted(set(extra_blocks)),
        "parciales_omitidos_por_consolidado": skipped_partials,
    }


def render_resumen_md(
    backlog: dict[str, Any],
    cobertura_dir: Path,
) -> str:
    meta = backlog["resumen"]
    val = backlog["validacion"]
    bloques_estado = backlog["estado_bloques"]
    tareas = backlog["tareas"]
    dups = backlog["duplicados_fusionados"]
    solapes = backlog["solapes_activos"]
    shared_files = backlog["ficheros_compartidos"]

    lines: list[str] = []
    lines.append("# Resumen maestro de cobertura IRPF y anexos (2025)")
    lines.append("")
    lines.append(
        "Generado automáticamente por `revision/cobertura/consolidar.py` a partir de "
        "los `*.tareas.json` y `*.md` presentes en `revision/cobertura/`. "
        "Re-ejecutable de forma idempotente en segundos cuando lleguen los bloques pendientes."
    )
    lines.append("")

    # 1. Estado de bloques y qué falta
    lines.append("## 1. Estado de bloques (disponibles vs pendientes)")
    lines.append("")
    lines.append(
        f"- **Bloques esperados:** {bloques_estado['esperados_total']} "
        f"(**{len(bloques_estado['completos'])} completos**, "
        f"**{len(bloques_estado['parciales'])} parcial/sin consolidar**, "
        f"**{len(bloques_estado['faltantes'])} faltantes**)."
    )
    lines.append(
        f"- **Tareas brutas leídas:** {val['total_tareas_brutas']} en {val['ficheros_validados']} ficheros `*.tareas.json`."
    )
    lines.append(
        f"- **Duplicados fusionados:** {len(dups)} → **Backlog maestro deduplicado: {len(tareas)} tareas**."
    )
    if backlog["otros_json_no_tareas"]:
        lines.append(
            f"- **Otros JSON en el directorio (no `*.tareas.json`, ya subsumidos por `s3.tareas.json`):** "
            + ", ".join(f"`{x}`" for x in backlog["otros_json_no_tareas"])
            + "."
        )
    if bloques_estado["parciales_omitidos_por_consolidado"]:
        lines.append(
            "- **Subficheros parciales omitidos por existir consolidado (`s5.tareas.json`):** "
            + ", ".join(f"`{x}`" for x in bloques_estado["parciales_omitidos_por_consolidado"])
            + "."
        )
    lines.append("")

    lines.append("| Familia | Esperados | Completos | Parciales | Faltantes |")
    lines.append("|---|---|---|---|---|")
    for fam_name, _fam_code, blks in EXPECTED_BLOCKS:
        comp = [b for b in blks if b in bloques_estado["completos"]]
        parc = [b for b in blks if b in bloques_estado["parciales"]]
        falt = [b for b in blks if b in bloques_estado["faltantes"]]
        lines.append(
            f"| {fam_name} | {', '.join(blks)} | "
            f"{', '.join(comp) if comp else '—'} | "
            f"{', '.join(parc) if parc else '—'} | "
            f"{', '.join(falt) if falt else '—'} |"
        )
    lines.append("")

    if bloques_estado["faltantes"] or bloques_estado["parciales"]:
        lines.append("### Bloques pendientes para re-ejecutar `consolidar.py`")
        lines.append("")
        if bloques_estado["faltantes"]:
            lines.append(
                "- **Faltan completamente:** "
                + ", ".join(f"`{b}.tareas.json` / `{b}.md`" for b in bloques_estado["faltantes"])
                + "."
            )
        for pblk, pfiles in sorted(bloques_estado["parciales"].items()):
            lines.append(
                f"- **Sin consolidar (`{pblk}.tareas.json` pendiente):** actualmente se integran "
                f"{len(pfiles)} subficheros parciales ("
                + ", ".join(f"`{pf}`" for pf in pfiles)
                + "). Cuando exista `{pblk}.tareas.json`, `consolidar.py` lo preferirá automáticamente sin duplicar."
            )
        lines.append("")
        lines.append("Comando de re-ejecución:")
        lines.append("")
        lines.append("```bash")
        lines.append("python3 revision/cobertura/consolidar.py")
        lines.append("```")
        lines.append("")

    # 2. Priorización del backlog maestro
    lines.append("## 2. Backlog maestro por prioridad y tamaño")
    lines.append("")
    lines.append("| Prioridad | Descripción | Tareas | S | M | L | % |")
    lines.append("|---|---|---:|---:|---:|---:|---:|")
    total_t = max(len(tareas), 1)
    for p in (1, 2, 3, 4):
        pts = [t for t in tareas if t["prioridad_maestra"] == p]
        cs = sum(1 for t in pts if t["tamano"] == "S")
        cm = sum(1 for t in pts if t["tamano"] == "M")
        cl = sum(1 for t in pts if t["tamano"] == "L")
        pct = 100.0 * len(pts) / total_t
        lines.append(f"| P{p} | {PRIORITY_LABELS[p]} | {len(pts)} | {cs} | {cm} | {cl} | {pct:.1f} % |")
    tot_s = sum(1 for t in tareas if t["tamano"] == "S")
    tot_m = sum(1 for t in tareas if t["tamano"] == "M")
    tot_l = sum(1 for t in tareas if t["tamano"] == "L")
    lines.append(f"| **Total** | | **{len(tareas)}** | **{tot_s}** | **{tot_m}** | **{tot_l}** | **100,0 %** |")
    lines.append("")

    # Desglose por bloque
    lines.append("### Desglose por bloque (backlog deduplicado)")
    lines.append("")
    lines.append("| Bloque | Tareas brutas | Fusionadas fuera | En backlog | P1 | P2 | P3 | P4 | S / M / L |")
    lines.append("|---|---:|---:|---:|---:|---:|---:|---:|---:|")
    brutas_by_blk = Counter(x["bloque"] for x in val["por_fichero"] for _ in range(x["tareas"]))
    merged_out_by_blk = Counter(d["bloque_duplicado"] for d in dups)
    all_blks_sorted = sorted(set(brutas_by_blk.keys()) | {t["bloque"] for t in tareas})
    for blk in all_blks_sorted:
        bt = [t for t in tareas if t["bloque"] == blk]
        p1 = sum(1 for t in bt if t["prioridad_maestra"] == 1)
        p2 = sum(1 for t in bt if t["prioridad_maestra"] == 2)
        p3 = sum(1 for t in bt if t["prioridad_maestra"] == 3)
        p4 = sum(1 for t in bt if t["prioridad_maestra"] == 4)
        bs = sum(1 for t in bt if t["tamano"] == "S")
        bm = sum(1 for t in bt if t["tamano"] == "M")
        bl = sum(1 for t in bt if t["tamano"] == "L")
        lines.append(
            f"| `{blk}` | {brutas_by_blk[blk]} | {merged_out_by_blk[blk]} | {len(bt)} | "
            f"{p1} | {p2} | {p3} | {p4} | {bs} / {bm} / {bl} |"
        )
    lines.append("")

    # 3. Validación de JSON y anomalías
    lines.append("## 3. Validación de esquemas JSON y anomalías detectadas")
    lines.append("")
    lines.append(
        f"- **Ficheros JSON válidos:** {val['ficheros_validos']}/{val['ficheros_validados']} "
        f"(todos tienen los 8 campos base: `id`, `titulo`, `fuente`, `fichero`, `citas`, `descripcion`, `depende_de`, `tamano`)."
    )
    lines.append(
        f"- **Anomalías detectadas:** {val['errores']} errores, {val['avisos']} avisos, {val['info']} notas informativas."
    )
    lines.append("")
    if val["anomalias"]:
        lines.append("| Severidad | Tipo | Fichero(s) | Detalle |")
        lines.append("|---|---|---|---|")
        for a in val["anomalias"]:
            sev = a["severidad"].upper()
            tipo = a["tipo"]
            fref = a.get("fichero") or ", ".join(a.get("ficheros", [])[:4])
            if len(a.get("ficheros", [])) > 4:
                fref += f" (+{len(a['ficheros']) - 4})"
            det = a["detalle"].replace("|", "\\|")
            lines.append(f"| {sev} | `{tipo}` | `{fref}` | {det} |")
        lines.append("")

    # 4. Duplicados fusionados y solapes entre bloques
    lines.append("## 4. Duplicados fusionados y solapes entre bloques")
    lines.append("")
    lines.append(f"### 4.1 Duplicados / tareas subsumidas fusionadas ({len(dups)})")
    lines.append("")
    if dups:
        lines.append("| Duplicado | Bloque | Canónica | Bloque | Motivo |")
        lines.append("|---|---|---|---|---|")
        for d in dups:
            lines.append(
                f"| `{d['id_duplicado']}` | `{d['bloque_duplicado']}` | "
                f"`{d['id_canonico']}` | `{d['bloque_canonico']}` | {d['motivo']} |"
            )
        lines.append("")
    else:
        lines.append("No se han detectado duplicados exactos.")
        lines.append("")

    lines.append(f"### 4.2 Solapes parciales activos entre bloques ({len(solapes)} pares)")
    lines.append("")
    lines.append(
        "Pares de tareas de bloques distintos que comparten al menos una cita normalizada "
        "pero cubren aspectos complementarios (se conservan ambas; conviene coordinarlas)."
    )
    lines.append("")
    pair_summary: Counter[tuple[str, str]] = Counter()
    for s in solapes:
        bp = tuple(sorted((s["bloque_a"], s["bloque_b"])))
        pair_summary[bp] += 1
    if pair_summary:
        lines.append("| Par de bloques | Pares con citas compartidas |")
        lines.append("|---|---:|")
        for (b1, b2), cnt in pair_summary.most_common(20):
            lines.append(f"| `{b1}` ↔ `{b2}` | {cnt} |")
        lines.append("")

    if solapes:
        lines.append("Top 20 solapes parciales por similitud de citas:")
        lines.append("")
        lines.append("| Tarea A | Tarea B | Jaccard | Mismo fichero | Citas compartidas |")
        lines.append("|---|---|---:|---|---|")
        for s in solapes[:20]:
            citas_str = ", ".join(s["citas_compartidas"][:4])
            if len(s["citas_compartidas"]) > 4:
                citas_str += f" (+{len(s['citas_compartidas']) - 4})"
            lines.append(
                f"| `{s['tarea_a']}` ({s['bloque_a']}) | `{s['tarea_b']}` ({s['bloque_b']}) | "
                f"{s['jaccard_citas']:.2f} | {'Sí' if s['mismo_fichero'] else 'No'} | {citas_str} |"
            )
        lines.append("")

    lines.append(f"### 4.3 Ficheros destino compartidos entre bloques distintos ({len(shared_files)})")
    lines.append("")
    lines.append(
        "Puntos de posible conflicto de merge si varios agentes implementan bloques en paralelo:"
    )
    lines.append("")
    if shared_files:
        lines.append("| Fichero destino | Bloques (n.º de tareas) |")
        lines.append("|---|---|")
        for fi, blks_cnt in shared_files.items():
            bstr = ", ".join(f"`{b}` ({c})" for b, c in blks_cnt.items())
            lines.append(f"| `{fi}` | {bstr} |")
        lines.append("")

    # 5. Primeras tareas P1 recomendadas
    p1_tasks = [t for t in tareas if t["prioridad_maestra"] == 1]
    lines.append(f"## 5. Muestra de tareas Prioridad 1 (PARCIAL / defectos): {len(p1_tasks)} totales")
    lines.append("")
    lines.append("| ID | Bloque | Tam. | Fichero | Título |")
    lines.append("|---|---|---|---|---|")
    for t in p1_tasks[:35]:
        tit = t["titulo"].replace("|", "\\|")
        lines.append(f"| `{t['id']}` | `{t['bloque']}` | {t['tamano']} | `{t['fichero']}` | {tit} |")
    if len(p1_tasks) > 35:
        lines.append(f"| … | | | | *({len(p1_tasks) - 35} tareas P1 adicionales en `backlog-maestro.json`)* |")
    lines.append("")

    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Consolida los inventarios de cobertura (*.tareas.json y *.md)."
    )
    parser.add_argument(
        "--dir",
        type=Path,
        default=Path(__file__).resolve().parent,
        help="Directorio de cobertura (por defecto, el de este script).",
    )
    args = parser.parse_args()

    cobertura_dir = args.dir.resolve()
    repo_root = cobertura_dir.parent.parent

    files, skipped_partials, other_json = discover_input_files(cobertura_dir)
    if not files:
        print(f"No se encontraron ficheros *.tareas.json en {cobertura_dir}", file=sys.stderr)
        return 1

    tasks, validation_report, md_info = validate_and_load(files, repo_root)
    block_status = compute_block_status(files, skipped_partials)
    present_blocks = set(block_status["completos"]) | set(block_status["parciales"].keys())

    # Clasificar prioridad de cada tarea antes de deduplicar (para heredar la mayor prioridad en fusiones)
    for t in tasks:
        prio, motivo = classify_priority(t, md_info)
        t["prioridad_maestra"] = prio
        t["motivo_prioridad"] = motivo

    dedup_tasks, merged_records, active_solapes, shared_files = detect_duplicates_and_overlaps(
        tasks, present_blocks
    )

    prio_counts = Counter(t["prioridad_maestra"] for t in dedup_tasks)
    tam_counts = Counter(t["tamano"] for t in dedup_tasks)

    backlog_maestro = {
        "esquema_version": "1.0",
        "criterios_prioridad": {str(k): v for k, v in PRIORITY_LABELS.items()},
        "estado_bloques": block_status,
        "otros_json_no_tareas": other_json,
        "resumen": {
            "tareas_brutas": validation_report["total_tareas_brutas"],
            "duplicados_fusionados": len(merged_records),
            "tareas_maestras": len(dedup_tasks),
            "por_prioridad": {f"P{p}": prio_counts[p] for p in (1, 2, 3, 4)},
            "por_tamano": {k: tam_counts[k] for k in ("S", "M", "L")},
            "solapes_activos": len(active_solapes),
            "ficheros_compartidos": len(shared_files),
        },
        "validacion": validation_report,
        "duplicados_fusionados": merged_records,
        "solapes_activos": active_solapes,
        "ficheros_compartidos": shared_files,
        "tareas": dedup_tasks,
    }

    out_json = cobertura_dir / "backlog-maestro.json"
    out_md = cobertura_dir / "RESUMEN.md"

    out_json.write_text(
        json.dumps(backlog_maestro, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )
    out_md.write_text(render_resumen_md(backlog_maestro, cobertura_dir), encoding="utf-8")

    print(
        f"OK: {len(dedup_tasks)} tareas maestras "
        f"(de {validation_report['total_tareas_brutas']} brutas, {len(merged_records)} duplicados fusionados) "
        f"| P1={prio_counts[1]} P2={prio_counts[2]} P3={prio_counts[3]} P4={prio_counts[4]} "
        f"| Faltan bloques: {', '.join(block_status['faltantes']) or 'ninguno'} "
        f"| Parciales sin consolidar: {', '.join(block_status['parciales'].keys()) or 'ninguno'}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
