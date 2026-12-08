import LeyEspanola.Nucleo.Votacion

/-!
# Quórum y mayoría de los presentes

La tercera mayoría constitucional junto a `Mayoria.simple`, `Mayoria.absoluta` y las cualificadas: la
asistencia mínima para adoptar acuerdos y la «mayoría de los miembros presentes».

La regla es la de los arts. 79.1 y 79.2 para las Cámaras, y la usan todos los órganos colegiados que
remiten a la regla parlamentaria. La bifurcación interpretativa del art. 79.2 —si las abstenciones
cuentan para el total de los presentes— viaja con la definición como parámetro: quien la necesite la
expone en sus propios `Criterios`.
-/

namespace LeyEspanola

namespace Votacion

/-- Miembros presentes en una votación: los que votan a favor, en contra o se abstienen. -/
def presentes (v : Votacion) : Nat := v.aFavor + v.enContra + v.abstenciones

/-- [CE 79.1] Para adoptar acuerdos el órgano necesita la asistencia de la mayoría de sus miembros.
Se exige además que la votación sea coherente: no pueden estar presentes más personas de las que
forman el órgano. -/
def ConQuorum (v : Votacion) : Prop := v.Coherente ∧ 2 * v.presentes > v.miembros

instance (v : Votacion) : Decidable v.ConQuorum := by
  unfold Votacion.ConQuorum; infer_instance

end Votacion

namespace Mayoria

/-- [CE 79.2] Los acuerdos se aprueban por la mayoría de los miembros presentes.

`abstencionesCuentanEnContra` recoge la bifurcación: con `true` (lectura literal, y valor por
defecto) hace falta más de la mitad de los presentes, de modo que las abstenciones suman al total y
no como favorables; con `false` (la práctica parlamentaria y la de `Mayoria.simple`) basta con más
votos a favor que en contra y las abstenciones son indiferentes. Solo difieren cuando hay
abstenciones. -/
def deLosPresentes (v : Votacion) (abstencionesCuentanEnContra : Bool := true) : Prop :=
  match abstencionesCuentanEnContra with
  | true => 2 * v.aFavor > v.presentes
  | false => simple.Alcanza v

instance (v : Votacion) (b : Bool) : Decidable (deLosPresentes v b) := by
  cases b <;> unfold deLosPresentes <;> infer_instance

end Mayoria

end LeyEspanola
