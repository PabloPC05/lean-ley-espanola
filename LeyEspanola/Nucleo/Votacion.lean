/-!
# Votaciones y mayorías

Vocabulario común para las mayorías que exige la Constitución: simple, absoluta y cualificadas
(tres quintos, dos tercios...). Todo se cuenta con números naturales, sin fracciones, para que
`decide` compruebe casos concretos y `omega` demuestre propiedades generales.
-/

namespace LeyEspanola

/-- Resultado de una votación en un órgano colegiado.

`miembros` son los miembros de derecho del órgano: la base sobre la que se calculan la mayoría
absoluta y las cualificadas. -/
structure Votacion where
  miembros : Nat
  aFavor : Nat
  enContra : Nat
  abstenciones : Nat := 0
  deriving Repr, DecidableEq

namespace Votacion

/-- Una votación es coherente si no votan más personas de las que forman el órgano. -/
def Coherente (v : Votacion) : Prop :=
  v.aFavor + v.enContra + v.abstenciones ≤ v.miembros

instance (v : Votacion) : Decidable v.Coherente :=
  inferInstanceAs (Decidable (_ ≤ _))

end Votacion

/-- Tipos de mayoría. -/
inductive Mayoria where
  /-- Más votos a favor que en contra. -/
  | simple
  /-- Más de la mitad de los miembros de derecho. -/
  | absoluta
  /-- Al menos `num / den` de los miembros de derecho (p. ej. tres quintos, dos tercios). -/
  | cualificada (num den : Nat)
  deriving Repr, DecidableEq

namespace Mayoria

def tresQuintos : Mayoria := .cualificada 3 5
def dosTercios : Mayoria := .cualificada 2 3

/-- La votación `v` alcanza la mayoría `m`. -/
def Alcanza : Mayoria → Votacion → Prop
  | .simple, v => v.aFavor > v.enContra
  | .absoluta, v => 2 * v.aFavor > v.miembros
  | .cualificada n d, v => d * v.aFavor ≥ n * v.miembros

instance : (m : Mayoria) → (v : Votacion) → Decidable (m.Alcanza v)
  | .simple, _ => inferInstanceAs (Decidable (_ > _))
  | .absoluta, _ => inferInstanceAs (Decidable (_ > _))
  | .cualificada _ _, _ => inferInstanceAs (Decidable (_ ≥ _))

/-- En una votación coherente, quien tiene mayoría absoluta tiene también mayoría simple. -/
theorem absoluta_simple {v : Votacion} (hc : v.Coherente) (h : absoluta.Alcanza v) :
    simple.Alcanza v := by
  simp only [Votacion.Coherente, Alcanza] at *
  omega

/-- Dos tercios implican tres quintos. -/
theorem dosTercios_tresQuintos {v : Votacion} (h : dosTercios.Alcanza v) :
    tresQuintos.Alcanza v := by
  simp only [dosTercios, tresQuintos, Alcanza] at *
  omega

/-- Tres quintos implican mayoría absoluta (en un órgano con algún miembro). -/
theorem tresQuintos_absoluta {v : Votacion} (hm : 0 < v.miembros) (h : tresQuintos.Alcanza v) :
    absoluta.Alcanza v := by
  simp only [tresQuintos, Alcanza] at *
  omega

-- Casos concretos: un Congreso de 350 diputados.
example : tresQuintos.Alcanza { miembros := 350, aFavor := 210, enContra := 140 } := by decide
example : ¬ tresQuintos.Alcanza { miembros := 350, aFavor := 209, enContra := 141 } := by decide
example : dosTercios.Alcanza { miembros := 350, aFavor := 234, enContra := 116 } := by decide
example : ¬ dosTercios.Alcanza { miembros := 350, aFavor := 233, enContra := 117 } := by decide
example : absoluta.Alcanza { miembros := 350, aFavor := 176, enContra := 0 } := by decide
example : ¬ absoluta.Alcanza { miembros := 350, aFavor := 175, enContra := 0 } := by decide

end Mayoria

end LeyEspanola
