/-
  GENERADO por `scripts/redaccion.py lean` a partir de `redaccion/hallazgos.tsv`.
  No editar a mano: regenerar.
-/

import LeyEspanola.Redaccion.Vocabulario

/-!
Errores de redacción en la Ley 50/1981, del Estatuto Orgánico del Ministerio Fiscal.

El único error que el triage de `redaccion/hallazgos.tsv` marca como `error` en esta norma, con
su certificado. Cada error apunta a un precepto —o a un apartado, o a una letra— del texto
vigente: aquí va como dato finito, leído de `fuentes/es/` al generar, y el teorema lo comprueba
con `decide`. El método y los veredictos están en `redaccion/INFORME.md`; el generador es
`scripts/redaccion.py lean`.
-/

namespace LeyEspanola.Redaccion.EOMF

/-! ## 20.1.b → LOPJ 87ter -/

/--
Estado del artículo 87 ter de la Ley Orgánica 6/1985, del Poder Judicial. El texto vigente de
`fuentes/es/BOE-A-1985-12666.md` dice `**(Suprimido)**`.
-/
def estadoLOPJArt87ter : Estado :=
  .suprimido

/--
El dato es el que dice el texto, no un valor por defecto: `decide` lo reconoce en el
constructivo `.suprimido`.
-/
example : estadoLOPJArt87ter = .suprimido := by decide

/--
Ubicación: `EOMF 20.1.b`.

Remisión: «artículo 87 ter» → LOPJ 87ter.

Veredicto: `error`. La letra b) del apartado 1 remite al artículo 87 ter.2 de la LOPJ, que el
BOE da por **(Suprimido)** desde el art. 1.26 de la Ley Orgánica 1/2025. La misma ley reformó
las letras a), d) y e) del propio art. 20.1 (nota del BOE) y dejó la b) apuntando a un precepto
que ya no existe.
-/
theorem art_20_1_b_destino_suprimido :
    ¬ Estado.aplicable estadoLOPJArt87ter := by decide

end LeyEspanola.Redaccion.EOMF
