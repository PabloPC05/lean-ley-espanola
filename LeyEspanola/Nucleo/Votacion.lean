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

/-- La votación `v` alcanza la mayoría `m`.

Interpretación: una mayoría solo la alcanza una votación posible, y por eso `Alcanza` incluye las dos
condiciones que la hacen posible. La primera es `Votacion.Coherente`: no pueden votar más personas de
las que forman el órgano, de modo que cuatro mil votos a favor sobre trescientos cincuenta diputados
no alcanzan nada. La segunda vale para las mayorías cualificadas: el órgano ha de tener algún
miembro, porque «tres quintos de cada una de las Cámaras» supone una Cámara con miembros y una Cámara
vacía no aprueba una reforma constitucional. La mayoría absoluta y la simple ya niegan el caso del
órgano vacío por su propia aritmética.
Caso: 400 votos a favor y ninguno en contra sobre 350 miembros no alcanzan la absoluta ni los tres
quintos, porque la votación es incoherente; una Cámara de 0 miembros y 0 votos no alcanza los tres
quintos ni los dos tercios, y sí los niega la mayoría absoluta. La misma Cámara de 350 miembros con
210 votos a favor y 140 en contra sí alcanza los tres quintos.
Fuente: CE 79.1 y 79.2 (los acuerdos se adoptan con «asistencia de la mayoría de sus miembros» y por
la mayoría de «los miembros presentes», que son quienes votan) y CE 167.1 («tres quintos de cada una
de las Cámaras»); el art. 79.1 es la misma regla que `Nucleo/Quorum.lean` exige en `ConQuorum`, que
ya rechazaba la votación incoherente. Los preceptos no dicen nada más: la coherencia no es una
lectura discutible, es la condición de posibilidad de contar votos. -/
def Alcanza : Mayoria → Votacion → Prop
  | .simple, v => v.Coherente ∧ v.aFavor > v.enContra
  | .absoluta, v => v.Coherente ∧ 2 * v.aFavor > v.miembros
  | .cualificada n d, v => v.Coherente ∧ 0 < v.miembros ∧ d * v.aFavor ≥ n * v.miembros

instance : (m : Mayoria) → (v : Votacion) → Decidable (m.Alcanza v)
  | .simple, _ => inferInstanceAs (Decidable (_ ∧ _))
  | .absoluta, _ => inferInstanceAs (Decidable (_ ∧ _))
  | .cualificada _ _, _ => inferInstanceAs (Decidable (_ ∧ _))

/-- Quien tiene mayoría absoluta tiene también mayoría simple: la coherencia de la votación ya va
incluida en `Alcanza`. -/
theorem absoluta_simple {v : Votacion} (hc : v.Coherente) (h : absoluta.Alcanza v) :
    simple.Alcanza v := by
  simp only [Alcanza, Votacion.Coherente] at *
  exact ⟨hc, by omega⟩

/-- Dos tercios implican tres quintos. -/
theorem dosTercios_tresQuintos {v : Votacion} (h : dosTercios.Alcanza v) :
    tresQuintos.Alcanza v := by
  simp only [dosTercios, tresQuintos, Alcanza] at *
  exact ⟨h.1, h.2.1, by omega⟩

/-- Tres quintos implican mayoría absoluta. -/
theorem tresQuintos_absoluta {v : Votacion} (h : tresQuintos.Alcanza v) :
    absoluta.Alcanza v := by
  simp only [tresQuintos, Alcanza] at *
  exact ⟨h.1, by omega⟩

/-- Una votación incoherente no alcanza ninguna mayoría: es la condición de posibilidad que
`Alcanza` exige en las tres ramas. -/
theorem incoherente_no_alcanza_ninguna_mayoria (m : Mayoria) {v : Votacion}
    (h : ¬ v.Coherente) : ¬ m.Alcanza v := by
  cases m with
  | simple => intro ha; exact h ha.1
  | absoluta => intro ha; exact h ha.1
  | cualificada _ _ => intro ha; exact h ha.1

/-- El órgano vacío no alcanza las mayorías cualificadas: es el otro requisito que `Alcanza` añade
en esa rama. -/
theorem cualificada_exige_algun_miembro {n d : Nat} {v : Votacion}
    (h : (Mayoria.cualificada n d).Alcanza v) : 0 < v.miembros := h.2.1

-- Casos concretos: un Congreso de 350 diputados.
example : tresQuintos.Alcanza { miembros := 350, aFavor := 210, enContra := 140 } := by decide
example : ¬ tresQuintos.Alcanza { miembros := 350, aFavor := 209, enContra := 141 } := by decide
example : dosTercios.Alcanza { miembros := 350, aFavor := 234, enContra := 116 } := by decide
example : ¬ dosTercios.Alcanza { miembros := 350, aFavor := 233, enContra := 117 } := by decide
example : absoluta.Alcanza { miembros := 350, aFavor := 176, enContra := 0 } := by decide
example : ¬ absoluta.Alcanza { miembros := 350, aFavor := 175, enContra := 0 } := by decide

-- Votaciones imposibles y órganos vacíos: el caso del informe adversarial.
/-- 400 votos a favor sobre 350 miembros no alcanzan la mayoría absoluta: votan más personas de las
que forman el órgano. -/
example : ¬ absoluta.Alcanza { miembros := 350, aFavor := 400, enContra := 0 } := by decide
/-- Ni tampoco los tres quintos. -/
example : ¬ tresQuintos.Alcanza { miembros := 350, aFavor := 400, enContra := 0 } := by decide
/-- Una Cámara vacía no alcanza los tres quintos. -/
example : ¬ tresQuintos.Alcanza { miembros := 0, aFavor := 0, enContra := 0 } := by decide
/-- Ni los dos tercios. -/
example : ¬ dosTercios.Alcanza { miembros := 0, aFavor := 0, enContra := 0 } := by decide
/-- Ni la absoluta, como ya hacía. -/
example : ¬ absoluta.Alcanza { miembros := 0, aFavor := 0, enContra := 0 } := by decide

end Mayoria

end LeyEspanola
