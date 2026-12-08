import LeyEspanola.Nucleo.Votacion

/-!
# Quórum y mayoría de los presentes

La tercera mayoría constitucional junto a `Mayoria.simple`, `Mayoria.absoluta` y las cualificadas: la
asistencia mínima para adoptar acuerdos y la «mayoría de los miembros presentes».

La regla es la de los arts. 79.1 y 79.2 para las Cámaras, y la usan todos los órganos colegiados que
remiten a la regla parlamentaria. La bifurcación interpretativa del art. 79.2 —si las abstenciones
cuentan para el total de los presentes— viaja con la definición como parámetro (`true`) y por defecto
se resuelve como la mayoría simple de los Reglamentos: más votos a favor que en contra.

Caso: 90 votos a favor, ninguno en contra y 100 abstenciones sobre 350 miembros: con la lectura del
Reglamento hay mayoría y con la literal no la hay.
Fuente: RC art. 79.1 y RS art. 93.1: los acuerdos se aprueban «por la mayoría simple de los miembros
presentes»; Sinopsis del art. 79
(https://constitucion.congreso.es/detalle-articulo?numero=79): la práctica excluye las abstenciones
desde 1978.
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

`abstencionesCuentanEnContra` recoge la bifurcación: con `false` (valor por defecto, que es la
práctica parlamentaria y la de `Mayoria.simple`) basta con más votos a favor que en contra y las
abstenciones son indiferentes; con `true` (lectura literal) hace falta más de la mitad de los
presentes, de modo que las abstenciones suman al total y no como favorables. Solo difieren cuando hay
abstenciones.

Caso: 90 votos a favor, ninguno en contra y 100 abstenciones sobre 350 miembros: hay acuerdo con la
lectura por defecto y no con la literal.
Fuente: RC art. 79.1 y RS art. 93.1 («la mayoría simple de los miembros presentes»); Sinopsis del
art. 79 (https://constitucion.congreso.es/detalle-articulo?numero=79): la práctica excluye las
abstenciones. -/
def deLosPresentes (v : Votacion) (abstencionesCuentanEnContra : Bool := false) : Prop :=
  match abstencionesCuentanEnContra with
  | true => 2 * v.aFavor > v.presentes
  | false => simple.Alcanza v

instance (v : Votacion) (b : Bool) : Decidable (deLosPresentes v b) := by
  cases b <;> unfold deLosPresentes <;> infer_instance

end Mayoria

end LeyEspanola
