# Resumen maestro de cobertura IRPF y anexos (2025)

Generado automáticamente por `revision/cobertura/consolidar.py` a partir de los `*.tareas.json` y `*.md` presentes en `revision/cobertura/`. Re-ejecutable de forma idempotente en segundos cuando lleguen los bloques pendientes.

## 1. Estado de bloques (disponibles vs pendientes)

- **Bloques esperados:** 30 (**29 completos**, **0 parcial/sin consolidar**, **1 faltantes**).
- **Tareas brutas leídas:** 1819 en 29 ficheros `*.tareas.json`.
- **Duplicados fusionados:** 24 → **Backlog maestro deduplicado: 1795 tareas**.
- **Otros JSON en el directorio (no `*.tareas.json`, ya subsumidos por `s3.tareas.json`):** `s3a.json`, `s3b.json`, `s3c.json`, `s3d.json`, `s3f.json`, `s3m.json`.
- **Subficheros parciales omitidos por existir consolidado (`s5.tareas.json`):** `s5.parcial-informativos.tareas.json`, `s5.parcial-leta-foral.tareas.json`, `s5.parcial-retenciones.tareas.json`, `s5_reta_cot.tareas.json`, `s5_reta_prest.tareas.json`.

| Familia | Esperados | Completos | Parciales | Faltantes |
|---|---|---|---|---|
| LIRPF | l1, l2, l3, l4, l5, l6 | l1, l2, l3, l4, l5, l6 | — | — |
| Modelo 100 | c1, c2, c3, c4, c5 | c1, c2, c3, c4, c5 | — | — |
| Reglamento IRPF | r1, r2 | r1, r2 | — | — |
| CCAA (IRPF autonómico) | a1, a2, a3, a4, a5, a6, a7, a8 | a1, a2, a3, a4, a5, a6, a7, a8 | — | — |
| Forales (IRPF) | f1, f2, f3, f4 | f1, f2, f3, f4 | — | — |
| Anexos (s1-s5) | s1, s2, s3, s4, s5 | s1, s3, s4, s5 | — | s2 |

### Bloques pendientes para re-ejecutar `consolidar.py`

- **Faltan completamente:** `s2.tareas.json` / `s2.md`.

Comando de re-ejecución:

```bash
python3 revision/cobertura/consolidar.py
```

## 2. Backlog maestro por prioridad y tamaño

| Prioridad | Descripción | Tareas | S | M | L | % |
|---|---|---:|---:|---:|---:|---:|
| P1 | P1 — Apartados PARCIAL | 177 | 125 | 52 | 0 | 9.9 % |
| P2 | P2 — Reglamento IRPF | 68 | 36 | 32 | 0 | 3.8 % |
| P3 | P3 — Huecos Modelo 100 / CCAA / Forales / LIRPF | 581 | 196 | 385 | 0 | 32.4 % |
| P4 | P4 — Bloques anexos s1-s5 | 969 | 504 | 465 | 0 | 54.0 % |
| **Total** | | **1795** | **861** | **934** | **0** | **100,0 %** |

### Desglose por bloque (backlog deduplicado)

| Bloque | Tareas brutas | Fusionadas fuera | En backlog | P1 | P2 | P3 | P4 | S / M / L |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `a1` | 46 | 0 | 46 | 0 | 0 | 46 | 0 | 24 / 22 / 0 |
| `a2` | 29 | 0 | 29 | 3 | 0 | 26 | 0 | 13 / 16 / 0 |
| `a3` | 24 | 0 | 24 | 2 | 0 | 22 | 0 | 5 / 19 / 0 |
| `a4` | 24 | 0 | 24 | 1 | 0 | 23 | 0 | 4 / 20 / 0 |
| `a5` | 23 | 0 | 23 | 1 | 0 | 22 | 0 | 6 / 17 / 0 |
| `a6` | 25 | 0 | 25 | 3 | 0 | 22 | 0 | 14 / 11 / 0 |
| `a7` | 36 | 0 | 36 | 0 | 0 | 36 | 0 | 13 / 23 / 0 |
| `a8` | 31 | 0 | 31 | 6 | 0 | 25 | 0 | 16 / 15 / 0 |
| `c1` | 18 | 0 | 18 | 4 | 0 | 14 | 0 | 5 / 13 / 0 |
| `c2` | 21 | 1 | 20 | 12 | 1 | 7 | 0 | 12 / 8 / 0 |
| `c3` | 66 | 4 | 62 | 0 | 20 | 42 | 0 | 20 / 42 / 0 |
| `c4` | 32 | 1 | 31 | 7 | 0 | 24 | 0 | 12 / 19 / 0 |
| `c5` | 37 | 15 | 22 | 1 | 2 | 19 | 0 | 7 / 15 / 0 |
| `f1` | 55 | 0 | 55 | 0 | 0 | 55 | 0 | 14 / 41 / 0 |
| `f2` | 63 | 0 | 63 | 0 | 0 | 63 | 0 | 11 / 52 / 0 |
| `f3` | 34 | 0 | 34 | 1 | 0 | 33 | 0 | 6 / 28 / 0 |
| `f4` | 36 | 0 | 36 | 1 | 0 | 35 | 0 | 15 / 21 / 0 |
| `l1` | 13 | 0 | 13 | 8 | 0 | 5 | 0 | 8 / 5 / 0 |
| `l2` | 7 | 0 | 7 | 7 | 0 | 0 | 0 | 6 / 1 / 0 |
| `l3` | 27 | 0 | 27 | 0 | 7 | 20 | 0 | 8 / 19 / 0 |
| `l4` | 17 | 0 | 17 | 13 | 0 | 4 | 0 | 16 / 1 / 0 |
| `l5` | 8 | 0 | 8 | 6 | 0 | 2 | 0 | 6 / 2 / 0 |
| `l6` | 52 | 0 | 52 | 16 | 0 | 36 | 0 | 38 / 14 / 0 |
| `r1` | 18 | 0 | 18 | 0 | 18 | 0 | 0 | 8 / 10 / 0 |
| `r2` | 27 | 0 | 27 | 7 | 20 | 0 | 0 | 16 / 11 / 0 |
| `s1` | 146 | 0 | 146 | 33 | 0 | 0 | 113 | 70 / 76 / 0 |
| `s3` | 444 | 0 | 444 | 5 | 0 | 0 | 439 | 248 / 196 / 0 |
| `s4` | 317 | 1 | 316 | 39 | 0 | 0 | 277 | 179 / 137 / 0 |
| `s5` | 143 | 2 | 141 | 1 | 0 | 0 | 140 | 61 / 80 / 0 |

## 3. Validación de esquemas JSON y anomalías detectadas

- **Ficheros JSON válidos:** 29/29 (todos tienen los 8 campos base: `id`, `titulo`, `fuente`, `fichero`, `citas`, `descripcion`, `depende_de`, `tamano`).
- **Anomalías detectadas:** 0 errores, 9 avisos, 22 notas informativas.

| Severidad | Tipo | Fichero(s) | Detalle |
|---|---|---|---|
| INFO | `sufijo_nuevo_en_fichero` | `a3.tareas.json` | 22 tareas incluyen el sufijo ' (nuevo)' en el campo 'fichero'; se normaliza la ruta. |
| INFO | `citas_con_corchetes` | `a3.tareas.json` | 116 citas vienen envueltas en corchetes '[...]' (otros bloques omiten corchetes). |
| INFO | `fichero_no_lean` | `a5.tareas.json` | 1 tareas apuntan a ficheros que no son .lean (scripts/fuentes). |
| INFO | `citas_con_corchetes` | `a5.tareas.json` | 115 citas vienen envueltas en corchetes '[...]' (otros bloques omiten corchetes). |
| INFO | `id_base_cero` | `a5.tareas.json` | Numeración empieza en 000 (['a5-000']) en lugar de 001. |
| AVISO | `corchete_sin_cerrar_en_citas` | `a8.tareas.json` | 1 citas tienen '[' sin cerrar ']'. |
| INFO | `citas_con_corchetes` | `c2.tareas.json` | 67 citas vienen envueltas en corchetes '[...]' (otros bloques omiten corchetes). |
| AVISO | `corchete_sin_cerrar_en_citas` | `c3.tareas.json` | 12 citas tienen '[' sin cerrar ']'. |
| INFO | `sufijo_nuevo_en_fichero` | `c4.tareas.json` | 23 tareas incluyen el sufijo ' (nuevo)' en el campo 'fichero'; se normaliza la ruta. |
| INFO | `citas_con_corchetes` | `f2.tareas.json` | 545 citas vienen envueltas en corchetes '[...]' (otros bloques omiten corchetes). |
| INFO | `citas_con_corchetes` | `f3.tareas.json` | 187 citas vienen envueltas en corchetes '[...]' (otros bloques omiten corchetes). |
| INFO | `fichero_no_lean` | `f4.tareas.json` | 1 tareas apuntan a ficheros que no son .lean (scripts/fuentes). |
| INFO | `citas_con_corchetes` | `f4.tareas.json` | 101 citas vienen envueltas en corchetes '[...]' (otros bloques omiten corchetes). |
| INFO | `fichero_no_lean` | `l2.tareas.json` | 1 tareas apuntan a ficheros que no son .lean (scripts/fuentes). |
| INFO | `citas_con_corchetes` | `l6.tareas.json` | 77 citas vienen envueltas en corchetes '[...]' (otros bloques omiten corchetes). |
| AVISO | `fuente_como_lista` | `r1.tareas.json` | 'fuente' es list[str] en 18/18 tareas (el esquema común usa str); se normaliza a str unido por ' \| '. |
| INFO | `campos_extra` | `r1.tareas.json` | Campos adicionales fuera del esquema base de 8 campos: ['nota_fichero', 'orden', 'tras']. |
| INFO | `fichero_no_lean` | `r2.tareas.json` | 2 tareas apuntan a ficheros que no son .lean (scripts/fuentes). |
| AVISO | `citas_vacias` | `s1.tareas.json` | Lista 'citas' vacía |
| AVISO | `citas_vacias` | `s1.tareas.json` | Lista 'citas' vacía |
| INFO | `campos_extra` | `s1.tareas.json` | Campos adicionales fuera del esquema base de 8 campos: ['norma', 'prioridad']. |
| INFO | `fichero_no_lean` | `s1.tareas.json` | 3 tareas apuntan a ficheros que no son .lean (scripts/fuentes). |
| INFO | `campos_extra` | `s3.tareas.json` | Campos adicionales fuera del esquema base de 8 campos: ['norma', 'prioridad']. |
| INFO | `citas_con_corchetes` | `s3.tareas.json` | 400 citas vienen envueltas en corchetes '[...]' (otros bloques omiten corchetes). |
| AVISO | `citas_vacias` | `s4.tareas.json` | Lista 'citas' vacía |
| AVISO | `citas_vacias` | `s4.tareas.json` | Lista 'citas' vacía |
| AVISO | `citas_vacias` | `s4.tareas.json` | Lista 'citas' vacía |
| AVISO | `citas_vacias` | `s4.tareas.json` | Lista 'citas' vacía |
| INFO | `campos_extra` | `s4.tareas.json` | Campos adicionales fuera del esquema base de 8 campos: ['norma', 'prioridad']. |
| INFO | `campos_extra` | `s5.tareas.json` | Campos adicionales fuera del esquema base de 8 campos: ['norma', 'prioridad']. |
| INFO | `depende_de_con_modulos_lean` | `a1.tareas.json, a2.tareas.json, a6.tareas.json, a7.tareas.json (+8)` | 1031 entradas de 'depende_de' en 12 ficheros referencian módulos Lean (LeyEspanola.*) en lugar de IDs de tarea; se separan en 'depende_de_modulos'. |

## 4. Duplicados fusionados y solapes entre bloques

### 4.1 Duplicados / tareas subsumidas fusionadas (24)

| Duplicado | Bloque | Canónica | Bloque | Motivo |
|---|---|---|---|---|
| `c2-001` | `c2` | `l4-001` | `l4` | Mismo fichero (LeyEspanola/IRPF/CapitalInmobiliario.lean) y misma regla (lirpf 85.1) entre c2 y l4 |
| `c3-008` | `c3` | `l3-007` | `l3` | Solape alto de citas (Jaccard=0.50, 2 compartidas) entre c3 y l3 |
| `c3-015` | `c3` | `l3-010` | `l3` | Solape alto de citas (Jaccard=0.50, 2 compartidas) entre c3 y l3 |
| `c3-018` | `c3` | `l3-005` | `l3` | Solape alto de citas (Jaccard=0.67, 4 compartidas) entre c3 y l3 |
| `c3-020` | `c3` | `l3-012` | `l3` | Citas idénticas (1) entre c3 y l3 |
| `c4-009` | `c4` | `l5-006` | `l5` | Citas idénticas (3) entre c4 y l5 |
| `c5-019` | `c5` | `a1-022` | `a1` | Macro-tarea de catálogo CCAA en c5 subsumida por el desglose granular del bloque autonómico a1 (anclada en a1-022) |
| `c5-020` | `c5` | `a8-031` | `a8` | Macro-tarea de catálogo CCAA en c5 subsumida por el desglose granular del bloque autonómico a8 (anclada en a8-031) |
| `c5-021` | `c5` | `a5-022` | `a5` | Macro-tarea de catálogo CCAA en c5 subsumida por el desglose granular del bloque autonómico a5 (anclada en a5-022) |
| `c5-022` | `c5` | `a6-010` | `a6` | Macro-tarea de catálogo CCAA en c5 subsumida por el desglose granular del bloque autonómico a6 (anclada en a6-010) |
| `c5-023` | `c5` | `a6-023` | `a6` | Macro-tarea de catálogo CCAA en c5 subsumida por el desglose granular del bloque autonómico a6 (anclada en a6-023) |
| `c5-024` | `c5` | `a1-045` | `a1` | Macro-tarea de catálogo CCAA en c5 subsumida por el desglose granular del bloque autonómico a1 (anclada en a1-045) |
| `c5-025` | `c5` | `a2-005` | `a2` | Macro-tarea de catálogo CCAA en c5 subsumida por el desglose granular del bloque autonómico a2 (anclada en a2-005) |
| `c5-026` | `c5` | `a2-029` | `a2` | Macro-tarea de catálogo CCAA en c5 subsumida por el desglose granular del bloque autonómico a2 (anclada en a2-029) |
| `c5-027` | `c5` | `a3-024` | `a3` | Macro-tarea de catálogo CCAA en c5 subsumida por el desglose granular del bloque autonómico a3 (anclada en a3-024) |
| `c5-028` | `c5` | `a3-024` | `a3` | Macro-tarea de catálogo CCAA en c5 subsumida por el desglose granular del bloque autonómico a3 (anclada en a3-024) |
| `c5-029` | `c5` | `a4-024` | `a4` | Macro-tarea de catálogo CCAA en c5 subsumida por el desglose granular del bloque autonómico a4 (anclada en a4-024) |
| `c5-030` | `c5` | `a4-024` | `a4` | Macro-tarea de catálogo CCAA en c5 subsumida por el desglose granular del bloque autonómico a4 (anclada en a4-024) |
| `c5-031` | `c5` | `a5-021` | `a5` | Macro-tarea de catálogo CCAA en c5 subsumida por el desglose granular del bloque autonómico a5 (anclada en a5-021) |
| `c5-032` | `c5` | `a7-035` | `a7` | Macro-tarea de catálogo CCAA en c5 subsumida por el desglose granular del bloque autonómico a7 (anclada en a7-035) |
| `c5-033` | `c5` | `a7-034` | `a7` | Macro-tarea de catálogo CCAA en c5 subsumida por el desglose granular del bloque autonómico a7 (anclada en a7-034) |
| `s4-083` | `s4` | `s1-106` | `s1` | Solape alto de citas (Jaccard=0.67, 2 compartidas) entre s1 y s4 |
| `s5-117` | `s5` | `s1-028` | `s1` | Solape alto de citas (Jaccard=0.50, 2 compartidas) entre s1 y s5 |
| `s5-137` | `s5` | `c5-017` | `c5` | Solape alto de citas (Jaccard=0.71, 5 compartidas) entre c5 y s5 |

### 4.2 Solapes parciales activos entre bloques (288 pares)

Pares de tareas de bloques distintos que comparten al menos una cita normalizada pero cubren aspectos complementarios (se conservan ambas; conviene coordinarlas).

| Par de bloques | Pares con citas compartidas |
|---|---:|
| `s1` ↔ `s4` | 51 |
| `c1` ↔ `l6` | 19 |
| `c5` ↔ `s5` | 17 |
| `c3` ↔ `l3` | 17 |
| `c1` ↔ `l2` | 12 |
| `s1` ↔ `s5` | 9 |
| `c4` ↔ `l4` | 7 |
| `c2` ↔ `s5` | 7 |
| `c2` ↔ `l4` | 7 |
| `a3` ↔ `a7` | 6 |
| `f3` ↔ `s1` | 6 |
| `a2` ↔ `a7` | 6 |
| `c1` ↔ `c2` | 6 |
| `f2` ↔ `f3` | 5 |
| `f3` ↔ `f4` | 5 |
| `c2` ↔ `l2` | 5 |
| `c4` ↔ `c5` | 4 |
| `a1` ↔ `s3` | 4 |
| `a2` ↔ `a3` | 4 |
| `a7` ↔ `c1` | 4 |

Top 20 solapes parciales por similitud de citas:

| Tarea A | Tarea B | Jaccard | Mismo fichero | Citas compartidas |
|---|---|---:|---|---|
| `c4-010` (c4) | `l5-001` (l5) | 1.00 | No | lirpf 51.6 |
| `f2-063` (f2) | `f3-001` (f3) | 0.67 | No | cepv 14.uno, cepv 6.uno |
| `f2-063` (f2) | `f4-036` (f4) | 0.67 | Sí | cepv 14.uno, cepv 6.uno |
| `c5-018` (c5) | `s5-077` (s5) | 0.50 | No | rirpf 108.3, rirpf 108.4, rirpf 108.5 |
| `f3-001` (f3) | `f4-036` (f4) | 0.50 | No | cepv 14.uno, cepv 6.uno |
| `s1-137` (s1) | `s4-204` (s4) | 0.50 | No | cepv 54.uno, cepv dt7 |
| `c3-047` (c3) | `l6-016` (l6) | 0.50 | No | lirpf da6 |
| `c3-050` (c3) | `l6-016` (l6) | 0.50 | No | lirpf da7 |
| `c4-002` (c4) | `l4-010` (l4) | 0.50 | Sí | lirpf 33.3.a |
| `c4-006` (c4) | `l4-008` (l4) | 0.50 | No | lirpf 37.1.c |
| `c4-013` (c4) | `l5-002` (l5) | 0.50 | Sí | lirpf 53.4 |
| `s1-102` (s1) | `s4-084` (s4) | 0.50 | Sí | loc da42b |
| `s1-103` (s1) | `s4-084` (s4) | 0.50 | Sí | loc da42a |
| `s1-129` (s1) | `s4-176` (s4) | 0.43 | Sí | cepv 14.uno, cepv 15.uno, cepv 19.uno, cepv 27.uno (+2) |
| `c3-012` (c3) | `l3-008` (l3) | 0.40 | No | rirpf 31.1, rirpf 31.2, rirpf 31.3, rirpf 31.4 |
| `c1-015` (c1) | `c4-029` (c4) | 0.40 | No | lirpf 49.1, lirpf 49.2 |
| `c2-005` (c2) | `s5-079` (s5) | 0.40 | No | lirpf 92.8, rirpf 107 |
| `c2-020` (c2) | `l4-016` (l4) | 0.40 | No | lirpf 91.9, lirpf 92.4 |
| `c3-005` (c3) | `l3-002` (l3) | 0.40 | No | rirpf 23.1, rirpf 23.2 |
| `c3-010` (c3) | `l3-004` (l3) | 0.40 | No | rirpf 28.1, rirpf 28.2 |

### 4.3 Ficheros destino compartidos entre bloques distintos (22)

Puntos de posible conflicto de merge si varios agentes implementan bloques en paralelo:

| Fichero destino | Bloques (n.º de tareas) |
|---|---|
| `LeyEspanola/AEAT/CasillasModelo100.lean` | `c1` (1), `c2` (3), `l6` (1) |
| `LeyEspanola/FinanciacionCCAA/CesionTributos.lean` | `a8` (1), `s4` (1) |
| `LeyEspanola/FinanciacionCCAA/ConciertoVasco.lean` | `s1` (13), `s4` (21) |
| `LeyEspanola/FinanciacionCCAA/ConvenioNavarra.lean` | `s1` (3), `s4` (14) |
| `LeyEspanola/IRPF/BaseImponibleYLiquidable.lean` | `c4` (3), `l1` (1), `l5` (6), `l6` (4) |
| `LeyEspanola/IRPF/CapitalInmobiliario.lean` | `c2` (3), `l2` (1), `l4` (1) |
| `LeyEspanola/IRPF/Deducciones.lean` | `a8` (3), `c5` (1), `l5` (1), `l6` (3) |
| `LeyEspanola/IRPF/EstimacionIndirectaEnlace.lean` | `c3` (1), `l1` (1) |
| `LeyEspanola/IRPF/Exenciones.lean` | `l1` (3), `l6` (4), `r2` (1) |
| `LeyEspanola/IRPF/FIFOValoresYCripto.lean` | `c4` (1), `l4` (2) |
| `LeyEspanola/IRPF/GananciasPatrimoniales.lean` | `c4` (5), `l4` (1), `l6` (4), `r2` (1) |
| `LeyEspanola/IRPF/Gestion.lean` | `c2` (1), `l4` (1), `l6` (10), `s5` (1) |
| `LeyEspanola/IRPF/Liquidacion.lean` | `c2` (1), `l2` (3) |
| `LeyEspanola/IRPF/RegimenesInternacionales.lean` | `c2` (2), `l4` (3) |
| `LeyEspanola/IRPF/ReglamentoIRPF.lean` | `c2` (1), `r1` (1) |
| `LeyEspanola/IRPF/RendimientosTrabajo.lean` | `l2` (2), `l6` (3) |
| `LeyEspanola/OtrosTributos/Contrabando.lean` | `s1` (12), `s4` (4) |
| `LeyEspanola/Territorial/DeduccionesIRPFAndaluciaYValencia.lean` | `a1` (5), `a8` (22) |
| `LeyEspanola/Territorial/DeduccionesIRPFRestoCCAA.lean` | `a2` (2), `a3` (2), `a4` (2), `a5` (1) |
| `LeyEspanola/Territorial/IRPFAutonomico.lean` | `a6` (1), `a8` (2) |
| `LeyEspanola/Territorial/RegimenesForales.lean` | `f2` (1), `f3` (1), `f4` (1), `s1` (2), `s5` (1) |
| `scripts/norma.py` | `l2` (1), `r2` (2), `s1` (1) |

## 5. Muestra de tareas Prioridad 1 (PARCIAL / defectos): 177 totales

| ID | Bloque | Tam. | Fichero | Título |
|---|---|---|---|---|
| `a2-002` | `a2` | S | `LeyEspanola/Territorial/IRPFAutonomicoNorte.lean` | Art. 2 ter.2 asturiano: aumento de 3.080 € por menor de tres años en la adopción y el acogimiento |
| `a2-014` | `a2` | S | `LeyEspanola/Territorial/DeduccionesIRPFRestoCCAA.lean` | Completar el art. 7.3 asturiano: familias numerosas, monoparentales y víctimas de violencia de género |
| `a2-024` | `a2` | S | `LeyEspanola/Territorial/DeduccionesIRPFRestoCCAA.lean` | Art. 6 ter balear: corregir las cuantías de 2025 y añadir los incrementos y el prorrateo entre progenitores |
| `a3-014` | `a3` | S | `LeyEspanola/Territorial/DeduccionesIRPFRestoCCAA.lean` | Canarias: corregir el límite de la tributación conjunta del alquiler (art. 15.1.a) |
| `a3-023` | `a3` | S | `LeyEspanola/Territorial/DeduccionesIRPFRestoCCAA.lean` | Canarias: citar el art. 17 en `Sujeto.baseImponible` y fijar el significado de «renta» |
| `a4-024` | `a4` | M | `LeyEspanola/Territorial/DeduccionesIRPFRestoCCAA.lean` | CyL: cerrar el límite del art. 10.1 y la minoración del art. 7.5 en la instancia ya formalizada |
| `a5-001` | `a5` | S | `LeyEspanola/Territorial/DeduccionesIRPFRestoCCAA.lean` | Corregir el límite de base imponible de los arts. 6.f) y 9.1.f) y el tope por unidad familiar del art. 6 de Extremadura |
| `a6-001` | `a6` | M | `LeyEspanola/Territorial/IRPFAutonomico.lean` | Capa paramétrica: mínimos autonómicos por ascendientes y por discapacidad en ParametrosIRPFAutonomico |
| `a6-013` | `a6` | S | `LeyEspanola/Territorial/DeduccionesIRPFGalicia.lean` | Actualizar el docstring de DeduccionesIRPFGalicia: qué queda formalizado y qué no, y la vigencia retroactiva de la Ley 5/2025 |
| `a6-014` | `a6` | S | `LeyEspanola/Territorial/DeduccionesIRPFMadrid.lean` | Madrid: extender el catálogo Precepto a las 23 deducciones de 2025 y corregir la lista de letras del docstring |
| `a8-001` | `a8` | M | `LeyEspanola/Territorial/IRPFAutonomico.lean` | Corregir la escala autonómica valenciana de 2025 y todo lo que depende de ella |
| `a8-003` | `a8` | S | `LeyEspanola/Territorial/IRPFAutonomico.lean` | Art. 2 bis.3 y 2 bis.4: mínimos autonómicos por ascendientes y por discapacidad |
| `a8-028` | `a8` | S | `LeyEspanola/FinanciacionCCAA/CesionTributos.lean` | Ley22/2009, art. 46.1.c), último párrafo: las cuatro sub-materias y la suplencia |
| `a8-029` | `a8` | S | `LeyEspanola/IRPF/Deducciones.lean` | LIRPF 68.4.2.º, segundo párrafo: exclusiones de la deducción de Ceuta y Melilla |
| `a8-030` | `a8` | M | `LeyEspanola/IRPF/Deducciones.lean` | LIRPF 68.4.3.º, letras a) a i): qué rentas se consideran obtenidas en Ceuta o Melilla |
| `a8-031` | `a8` | M | `LeyEspanola/IRPF/Deducciones.lean` | LIRPF 68.4.1.º y 2.º: cuota imputable proporcional y su tope |
| `c1-009` | `c1` | M | `LeyEspanola/AEAT/CasillasModelo100Trabajo.lean` | Proyección del apartado A a casillas [0001]–[0025], [0057] y [0058] |
| `c1-016` | `c1` | M | `LeyEspanola/AEAT/CasillasModelo100CapitalMobiliario.lean` | Proyección del apartado B a casillas [0026]–[0056] y [0060] |
| `c1-017` | `c1` | M | `LeyEspanola/AEAT/CasillasModelo100.lean` | Integración de A y B en la estructura Modelo100 y teoremas de las fórmulas del diccionario |
| `c1-018` | `c1` | M | `LeyEspanola/Pruebas/AdversarialesModelo100AB.lean` | Pruebas adversariales de los apartados A y B del modelo 100 |
| `c2-002` | `c2` | M | `LeyEspanola/IRPF/CapitalInmobiliario.lean` | Art. 24 en la redacción de 2025: mínimo por las reglas del art. 85, con prorrateo por días |
| `c2-003` | `c2` | S | `LeyEspanola/IRPF/CapitalInmobiliario.lean` | Art. 23.2.b).1.º de 2025: la condición «alquilado por primera vez» en el 70 por ciento |
| `c2-005` | `c2` | S | `LeyEspanola/IRPF/RegimenesInternacionales.lean` | Art. 92.8: ingreso a cuenta con el tipo reglamentario, en metálico y en especie |
| `c2-007` | `c2` | S | `LeyEspanola/IRPF/Liquidacion.lean` | Liquidacion: llevar las imputaciones de los regímenes especiales a `saldosGenerales` |
| `c2-009` | `c2` | M | `LeyEspanola/AEAT/CasillasInmuebles.lean` | Casillas del bloque C por inmueble: identificación, situación y renta imputada ([0063] a [0089]) |
| `c2-010` | `c2` | M | `LeyEspanola/AEAT/CasillasInmuebles.lean` | Casillas del bloque C por inmueble: ingresos, gastos y rendimiento neto ([0102] a [0154]) |
| `c2-011` | `c2` | S | `LeyEspanola/IRPF/CapitalInmobiliario.lean` | `Gasto`: los cinco gastos necesarios del art. 23.1.a) que hoy no se pueden declarar |
| `c2-013` | `c2` | S | `LeyEspanola/AEAT/CasillasModelo100.lean` | CasillasModelo100: llenar [0109] a [0114] y [0152] con las reglas ya formalizadas |
| `c2-017` | `c2` | S | `LeyEspanola/AEAT/CasillasRegimenesEspeciales.lean` | Casillas de derechos de imagen y de IIC en paraísos fiscales ([0271] a [0280]) |
| `c2-019` | `c2` | S | `LeyEspanola/IRPF/RegimenesInternacionales.lean` | Art. 91.10: renta de la transmisión con las reglas de la DT 10.ª de la LIS |
| `c2-020` | `c2` | S | `LeyEspanola/AEAT/CasillasModelo100.lean` | CasillasModelo100: [0589] y [0590] calculadas por los arts. 91.9 y 92.4 |
| `c2-021` | `c2` | M | `LeyEspanola/AEAT/CasillasModelo100.lean` | CasillasModelo100: [0104], [0151], [0153] y el máximo de [0154] |
| `c4-001` | `c4` | S | `LeyEspanola/IRPF/GananciasPatrimoniales.lean` | Art. 37.1.e), párrafo 2: escisión, fusión y absorción de sociedades |
| `c4-002` | `c4` | S | `LeyEspanola/IRPF/GananciasPatrimoniales.lean` | Art. 33.3.a), párrafos 4.º a 6.º: reservas indisponibles, beneficios repartidos y dividendo posterior |
| `c4-005` | `c4` | M | `LeyEspanola/IRPF/GananciasPatrimoniales.lean` | Arts. 37.1.j) y 37.1.m): renta vitalicia a cambio de bienes y futuros y opciones |
| … | | | | *(142 tareas P1 adicionales en `backlog-maestro.json`)* |
