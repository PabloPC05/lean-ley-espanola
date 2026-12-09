# Fuentes

Los textos vienen de [legalize-dev/legalize-es](https://github.com/legalize-dev/legalize-es)
(Markdown del BOE versionado con git: cada reforma es un commit), fijados a un commit concreto.

| Norma | Fichero | Commit de legalize-es | Última redacción |
|---|---|---|---|
| Constitución Española (BOE-A-1978-31229) | `es/BOE-A-1978-31229.md` | `b8d18522b1fae79e1d3d6dcd28a8aeaab912b31b` | 2026-05-20 (art. 69.3) |
| LO 2/1979, del Tribunal Constitucional (LOTC) | `es/BOE-A-1979-23709.md` | `b8d18522…` | 2024-08-22 |
| LO 4/1981, de los estados de alarma, excepción y sitio | `es/BOE-A-1981-12774.md` | `b8d18522…` | 1981-06-06 |
| Reglamento del Congreso de los Diputados (1982) | `es/BOE-A-1982-5196.md` | `b8d18522…` | — |
| Texto refundido del Reglamento del Senado (1994) | `es/BOE-A-1994-10830.md` | `b8d18522…` | 2025-11-15 |
| LO 5/1985, del Régimen Electoral General (LOREG) | `es/BOE-A-1985-11672.md` | `b8d18522…` | 2026-07-03 |
| LO 3/1981, del Defensor del Pueblo | `es/BOE-A-1981-10325.md` | `b8d18522…` | 2009-11-05 |
| LO 5/2005, de la Defensa Nacional | `es/BOE-A-2005-18933.md` | `b8d18522…` | 2005-12-08 |
| LO 9/1983, del derecho de reunión | `es/BOE-A-1983-19946.md` | `b8d18522…` | 2015-03-05 |
| LO 6/1985, del Poder Judicial (LOPJ) | `es/BOE-A-1985-12666.md` | `b8d18522…` | — |
| Ley 50/1997, del Gobierno | `es/BOE-A-1997-25336.md` | `b8d18522…` | 2025-04-03 |
| Ley 50/1981, Estatuto Orgánico del Ministerio Fiscal | `es/BOE-A-1982-837.md` | `b8d18522…` | 2025-04-03 |
| LO 8/1980, de Financiación de las CCAA (LOFCA) | `es/BOE-A-1980-21166.md` | `b8d18522…` | 2022-08-29 |
| LO 2/2012, de Estabilidad Presupuestaria y Sostenibilidad Financiera | `es/BOE-A-2012-5730.md` | `b8d18522…` | — |
| Texto refundido de la Ley Reguladora de las Haciendas Locales (RDLeg 2/2004) | `es/BOE-A-2004-4214.md` | `b8d18522…` | — |
| Ley 40/2015, de Régimen Jurídico del Sector Público | `es/BOE-A-2015-10566.md` | `b8d18522…` | — |
| Ley 35/2006, del Impuesto sobre la Renta de las Personas Físicas (LIRPF) | `es/BOE-A-2006-20764.md` | `b8d18522…` | 2026-11-25 (vigente 2027-01-01) |
| RD 439/2007, Reglamento del IRPF (RIRPF) | `es/BOE-A-2007-6820.md` | `b8d18522…` | 2026 |

Fuente de los datos: Agencia Estatal Boletín Oficial del Estado (https://www.boe.es), reutilizados
conforme a sus condiciones de reutilización.

Para actualizar una norma: `scripts/traer_norma.sh es/bb/BOE-A-1978-31229.md [commit]`, y luego
`git diff fuentes/` dice qué artículos han cambiado y, con `scripts/norma.py desfase`, qué
declaraciones de Lean los citan (el desfase se mide contra el manifiesto de huellas de
`fuentes/manifiesto/`, uno por ley formalizada: `BOE-A-1978-31229.tsv` para la Constitución y
`BOE-A-2006-20764.tsv` para la Ley 35/2006, del IRPF; las demás normas de la tabla se leen con
`--norma` y no tienen manifiesto).

Las leyes de desarrollo sirven para contrastar las interpretaciones (ver `AGENTS.md`, regla 3):
`scripts/norma.py articulo 90 --norma fuentes/es/BOE-A-1982-5196.md`. Para la doctrina, la
Sinopsis de cada artículo del Congreso: https://constitucion.congreso.es/detalle-articulo?numero=N
(no se descarga con `curl`: el servidor la bloquea; se consulta con un lector web).
