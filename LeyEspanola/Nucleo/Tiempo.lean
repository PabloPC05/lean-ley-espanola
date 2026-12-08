/-!
# Tiempo y plazos

El tiempo se modela como días contados desde un origen arbitrario. Los plazos en meses o años
se guardan como dato (`Plazo`) porque su duración en días depende del calendario; cuando haga
falta compararlos, se pasa la conversión como parámetro.
-/

namespace LeyEspanola

/-- Un día, contado desde un origen arbitrario. -/
abbrev Dia := Nat

inductive UnidadTiempo where
  | dias
  | meses
  | anios
  deriving Repr, DecidableEq

/-- Un plazo: cantidad y unidad (p. ej. «quince días», «dos meses», «cuatro años»). -/
structure Plazo where
  cantidad : Nat
  unidad : UnidadTiempo
  deriving Repr, DecidableEq

def Plazo.dias (n : Nat) : Plazo := ⟨n, .dias⟩
def Plazo.meses (n : Nat) : Plazo := ⟨n, .meses⟩
def Plazo.anios (n : Nat) : Plazo := ⟨n, .anios⟩

/-- `fin` cae dentro de los `n` días siguientes a `inicio`. -/
def DentroDeDias (inicio fin : Dia) (n : Nat) : Prop :=
  inicio ≤ fin ∧ fin ≤ inicio + n

instance (inicio fin : Dia) (n : Nat) : Decidable (DentroDeDias inicio fin n) :=
  inferInstanceAs (Decidable (_ ∧ _))

end LeyEspanola
