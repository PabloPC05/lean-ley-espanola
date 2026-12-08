# Fuentes

Los textos vienen de [legalize-dev/legalize-es](https://github.com/legalize-dev/legalize-es)
(Markdown del BOE versionado con git: cada reforma es un commit), fijados a un commit concreto.

| Norma | Fichero | Commit de legalize-es | Última redacción |
|---|---|---|---|
| Constitución Española (BOE-A-1978-31229) | `es/BOE-A-1978-31229.md` | `b8d18522b1fae79e1d3d6dcd28a8aeaab912b31b` | 2026-05-20 (art. 69.3) |

Fuente de los datos: Agencia Estatal Boletín Oficial del Estado (https://www.boe.es), reutilizados
conforme a sus condiciones de reutilización.

Para actualizar una norma: `scripts/traer_norma.sh <ruta-en-legalize-es> [commit]`, y luego
`git diff fuentes/` dice qué artículos han cambiado y, con `scripts/cobertura.py`, qué módulos de
Lean hay que revisar.
