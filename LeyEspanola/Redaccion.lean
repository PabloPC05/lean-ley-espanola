/-
  GENERADO por `scripts/redaccion.py lean` a partir de `redaccion/hallazgos.tsv`.
  No editar a mano: regenerar.
-/

import LeyEspanola.Redaccion.LOTC
import LeyEspanola.Redaccion.EOMF
import LeyEspanola.Redaccion.RS
import LeyEspanola.Redaccion.LIRPF

/-!
Errores de redacción de las normas de `fuentes/es/`: 6 certificados, uno por cada veredicto
`error` del triage de `redaccion/hallazgos.tsv`.

Importa un módulo por norma con errores:

- `LOTC`: 3 — la Ley Orgánica 2/1979, del Tribunal Constitucional.
- `EOMF`: 1 — la Ley 50/1981, del Estatuto Orgánico del Ministerio Fiscal.
- `RS`: 1 — el Reglamento del Senado.
- `LIRPF`: 1 — la Ley 35/2006, del IRPF.

Cada módulo lleva los datos del precepto citado —apartados, letras o estado— y un teorema
comprobado con `decide`. El método, el recuento por norma y veredicto y la explicación de cada
error están en `redaccion/INFORME.md`.

Esto no es la formalización de la norma: es la prueba de que su redacción tiene las grietas que
dice el informe.
-/
