/-!
# Personas: nacionalidad, sexo y mayoría de edad

Datos de la persona que la Constitución usa en varios títulos: la condición de nacionalidad
([CE 11.1], [CE 13.2]), el sexo ([CE 57.1]) y la mayoría de edad ([CE 12]).

La mayoría de edad se declaraba dos veces, en el Título I (art. 12, como `MayorDeEdad`) y en el
Título II (arts. 59.4, 60.1 y 61.2, como `EsMayorDeEdad`); aquí queda una sola definición y los dos
títulos la importan.

No se sube el tipo `Persona`: el del Título II (sexo, edad, nacionalidad y cargos de los arts. 57 a
61) y el del art. 68.5 (elector con pleno uso de sus derechos políticos) tienen campos y predicados
distintos y no son el mismo concepto.
-/

namespace LeyEspanola

/-- [CE 11.1] Situaciones de nacionalidad. El art. 11.1 remite a la ley cómo se adquiere, se conserva
y se pierde la nacionalidad española: el modelo registra las situaciones, no las reglas legales que
llevan de una a otra. -/
inductive Condicion where
  /-- Español desde el origen (la categoría la define la ley). -/
  | espanolDeOrigen
  /-- Español que no lo es de origen: naturalizado o adquirido por otra vía que fije la ley. -/
  | espanolNaturalizado
  /-- Nacional de otro Estado. -/
  | extranjero
  /-- Sin nacionalidad. -/
  | apatrida
  deriving Repr, DecidableEq

/-- ¿Tiene la nacionalidad española? -/
def Condicion.esEspanol : Condicion → Bool
  | .espanolDeOrigen | .espanolNaturalizado => true
  | .extranjero | .apatrida => false

/-- [CE 57.1] Sexo, a efectos de la preferencia del art. 57.1. -/
inductive Sexo where
  | varon
  | mujer
  deriving Repr, DecidableEq

/-- [CE 12] Edad a la que se alcanza la mayoría de edad. -/
def mayoriaDeEdad : Nat := 18

/-- [CE 12] Los españoles son mayores de edad a los dieciocho años. -/
def EsMayorDeEdad (edad : Nat) : Prop := mayoriaDeEdad ≤ edad

instance (edad : Nat) : Decidable (EsMayorDeEdad edad) :=
  inferInstanceAs (Decidable (mayoriaDeEdad ≤ edad))

end LeyEspanola
