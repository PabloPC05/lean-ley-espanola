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

Fuente de los datos: Agencia Estatal Boletín Oficial del Estado (https://www.boe.es), reutilizados
conforme a sus condiciones de reutilización.

Para actualizar una norma: `scripts/traer_norma.sh <ruta-en-legalize-es> [commit]`, y luego
`git diff fuentes/` dice qué artículos han cambiado y, con `scripts/cobertura.py`, qué módulos de
Lean hay que revisar.

Las leyes de desarrollo sirven para contrastar las interpretaciones (ver `AGENTS.md`, regla 3):
`scripts/norma.py articulo 90 --norma fuentes/es/BOE-A-1982-5196.md`. Para la doctrina, la
Sinopsis de cada artículo del Congreso: https://constitucion.congreso.es/detalle-articulo?numero=N
(no se descarga con `curl`: el servidor la bloquea; se consulta con un lector web).
