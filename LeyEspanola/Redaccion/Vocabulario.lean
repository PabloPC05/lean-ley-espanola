/-
  GENERADO por `scripts/redaccion.py lean` a partir de `redaccion/hallazgos.tsv`.
  No editar a mano: regenerar.
-/

/-!
# Vocabulario de los errores de redacción

Lo mínimo para certificar un error de remisión: en qué estado está el precepto citado y qué
apartados y letras tiene. Todo son datos finitos, así que cada certificado se cierra con `decide`.
-/

namespace LeyEspanola.Redaccion

/-- Estado de un precepto (o de uno de sus apartados) en el texto consolidado de `fuentes/es/`. -/
inductive Estado where
  /-- Se aplica hoy. -/
  | vigente
  /-- El precepto entero está derogado: el texto dice `**(Derogado)**`. -/
  | derogado
  /-- El precepto o el apartado está suprimido: el texto dice `**(Suprimido)**`. -/
  | suprimido
  /-- Quedó sin contenido sin decir cómo. -/
  | sinContenido
  deriving Repr, DecidableEq

/-- Una remisión en vigor solo puede cumplirse si el destino se aplica. -/
def Estado.aplicable : Estado → Bool
  | .vigente => true
  | .derogado => false
  | .suprimido => false
  | .sinContenido => false

end LeyEspanola.Redaccion
