/-
  GENERADO por `scripts/redaccion.py lean` a partir de `redaccion/hallazgos.tsv`.
  No editar a mano: regenerar.
-/

import LeyEspanola.Redaccion.Vocabulario

/-!
Errores de redacción en el Reglamento del Senado.

El único error que el triage de `redaccion/hallazgos.tsv` marca como `error` en esta norma, con
su certificado. Cada error apunta a un precepto —o a un apartado, o a una letra— del texto
vigente: aquí va como dato finito, leído de `fuentes/es/` al generar, y el teorema lo comprueba
con `decide`. El método y los veredictos están en `redaccion/INFORME.md`; el generador es
`scripts/redaccion.py lean`.
-/

namespace LeyEspanola.Redaccion.RS

/-! ## 160.2.e → RS 20.2 -/

/--
Estado del apartado 2 del artículo 20 del Reglamento del Senado. El texto vigente de
`fuentes/es/BOE-A-1994-10830.md` dice `**(Suprimido)**`.
-/
def estadoArt20Apartado2 : Estado :=
  .suprimido

/--
El dato es el que dice el texto, no un valor por defecto: `decide` lo reconoce en el
constructivo `.suprimido`.
-/
example : estadoArt20Apartado2 = .suprimido := by decide

/--
Ubicación: `RS 160.2.e`.

Remisión: «artículo 20.2» → RS 20.2.

Veredicto: `error`. La letra e) del apartado 2 rechaza las preguntas que pidan un informe
«conforme al artículo 20.2 de este Reglamento», y el apartado 2 del artículo 20 está
**(Suprimido)** por la reforma del Reglamento de 12 de noviembre de 2025: la letra sigue
remitiendo a un apartado vacío.
-/
theorem art_160_2_e_destino_suprimido :
    ¬ Estado.aplicable estadoArt20Apartado2 := by decide

end LeyEspanola.Redaccion.RS
