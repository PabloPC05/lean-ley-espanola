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

/-- [CE 79.1] Quórum de asistencia contando como presentes a los miembros ausentes que tienen
autorización expresa de la Mesa para participar en la votación.

La autorización no crea escaños: el cómputo de presentes y autorizados no puede pasar de los
miembros de derecho del órgano, de modo que 350 presentes y un autorizado sobre 350 escaños no dan
quórum.

Caso: con 350 miembros y 175 presentes, un autorizado por la Mesa da quórum; sin él, no.
Fuente: RC art. 79.3 y RS art. 93.3: se computa como presente al miembro que, pese a estar ausente,
ha recibido autorización expresa de la Mesa; el art. 79.1 CE exige «la asistencia de la mayoría de
sus miembros», y la Cámara no tiene más miembros que los que la componen. -/
def ConQuorumConAutorizados (v : Votacion) (autorizadosPorLaMesa : Nat) : Prop :=
  v.Coherente ∧ v.presentes + autorizadosPorLaMesa ≤ v.miembros ∧
    2 * (v.presentes + autorizadosPorLaMesa) > v.miembros

instance (v : Votacion) (autorizadosPorLaMesa : Nat) :
    Decidable (ConQuorumConAutorizados v autorizadosPorLaMesa) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : ConQuorumConAutorizados { miembros := 350, aFavor := 175, enContra := 0 } 1 := by decide
example : ¬ ConQuorumConAutorizados { miembros := 350, aFavor := 175, enContra := 0 } 0 := by decide
/-- La autorización de la Mesa no añade escaños: 350 presentes y un autorizado son 351 sobre 350 y
no dan quórum. -/
example : ¬ ConQuorumConAutorizados { miembros := 350, aFavor := 350, enContra := 0 } 1 := by decide
/-- [CE 79.1] Sin autorizados, el quórum es el de los presentes que votan. -/
theorem sin_autorizados_el_quorum_es_el_de_los_presentes (v : Votacion) :
    ConQuorumConAutorizados v 0 ↔ v.ConQuorum := by
  simp only [ConQuorumConAutorizados, Votacion.ConQuorum, Votacion.Coherente,
    Votacion.presentes, Nat.add_zero]
  exact ⟨fun h => ⟨h.1, h.2.2⟩, fun h => ⟨h.1, h.1, h.2⟩⟩

end Votacion

namespace Mayoria

/-- [CE 79.2] Los acuerdos se aprueban por la mayoría de los miembros presentes.

`abstencionesCuentanEnContra` recoge la bifurcación: con `false` (valor por defecto, que es la
práctica parlamentaria y la de `Mayoria.simple`) basta con más votos a favor que en contra y las
abstenciones son indiferentes; con `true` (lectura literal) hace falta más de la mitad de los
presentes, de modo que las abstenciones suman al total y no como favorables. Solo difieren cuando hay
abstenciones.

En las dos lecturas la votación ha de ser coherente: la lectura por defecto la hereda de
`simple.Alcanza` y la literal la exige aquí, de modo que 400 votos a favor sobre 350 miembros no son
mayoría de los presentes en ningún caso.

Caso: 90 votos a favor, ninguno en contra y 100 abstenciones sobre 350 miembros: hay acuerdo con la
lectura por defecto y no con la literal; los mismos 90 síes con 400 en contra no son mayoría con
ninguna de las dos.
Fuente: RC art. 79.1 y RS art. 93.1 («la mayoría simple de los miembros presentes»); Sinopsis del
art. 79 (https://constitucion.congreso.es/detalle-articulo?numero=79): la práctica excluye las
abstenciones. -/
def deLosPresentes (v : Votacion) (abstencionesCuentanEnContra : Bool := false) : Prop :=
  match abstencionesCuentanEnContra with
  | true => v.Coherente ∧ 2 * v.aFavor > v.presentes
  | false => simple.Alcanza v

instance (v : Votacion) (b : Bool) : Decidable (deLosPresentes v b) := by
  cases b <;> unfold deLosPresentes <;> infer_instance

/-- 400 votos a favor sobre 350 miembros no son mayoría de los presentes con la lectura literal:
votan más personas de las que forman el órgano. -/
example : ¬ Mayoria.deLosPresentes { miembros := 350, aFavor := 400, enContra := 0 } true := by
  decide

/-- [CE 79.2] Una votación incoherente no alcanza la mayoría de los presentes con ninguna de las dos
lecturas de la abstención: son votos que no existen. -/
theorem incoherente_no_alcanza_de_los_presentes (v : Votacion)
    (abstencionesCuentanEnContra : Bool) (h : ¬ v.Coherente) :
    ¬ deLosPresentes v abstencionesCuentanEnContra := by
  cases abstencionesCuentanEnContra with
  | true => intro hd; exact h hd.1
  | false => intro hd; exact h hd.1

end Mayoria

end LeyEspanola
