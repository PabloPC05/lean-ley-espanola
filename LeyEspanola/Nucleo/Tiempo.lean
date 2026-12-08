/-!
# Tiempo y plazos

El tiempo se modela como días contados desde un origen arbitrario. Los plazos en meses o años
se guardan como dato (`Plazo`) porque su duración en días depende del calendario; cuando haga
falta compararlos, se pasa la conversión como parámetro.
-/

namespace LeyEspanola

/-- Un día, contado desde un origen arbitrario. -/
abbrev Dia := Nat

/-- Días que se toman por año cuando un precepto cuenta un plazo en años y el modelo lo mide en días.
La Constitución no fija la equivalencia (365 o 366 según el año), así que es un parámetro y no una
constante: lo reciben los arts. 68.4, 69.6 y 99.5 al convertir el mandato de las Cámaras y el plazo
de la disolución. -/
abbrev DiasPorAnio := Nat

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

/-- [CE 134.2] ¿Es anual este plazo? El carácter anual no depende de la unidad con que se escriba:
un año y doce meses son la misma periodicidad. -/
def Plazo.EsAnual (p : Plazo) : Prop :=
  (p.unidad = .anios ∧ p.cantidad = 1) ∨ (p.unidad = .meses ∧ p.cantidad = 12)

instance (p : Plazo) : Decidable p.EsAnual := inferInstanceAs (Decidable (_ ∨ _))

/-- `fin` cae dentro de los `n` días siguientes a `inicio`. -/
def DentroDeDias (inicio fin : Dia) (n : Nat) : Prop :=
  inicio ≤ fin ∧ fin ≤ inicio + n

instance (inicio fin : Dia) (n : Nat) : Decidable (DentroDeDias inicio fin n) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Han transcurrido al menos `n` días entre `inicio` y `fin`: lo contrario de `DentroDeDias`, para
los plazos mínimos («no antes de cinco días», «cuarenta y ocho horas») de los arts. 99.3, 102.2,
113.3 y 115.3. -/
def AlMenosDias (inicio fin : Dia) (n : Nat) : Prop :=
  inicio + n ≤ fin

instance (inicio fin : Dia) (n : Nat) : Decidable (AlMenosDias inicio fin n) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [CE 143.3] [CE 148.2] [CE DT4.2] El plazo de cinco años de estos preceptos es el mismo. -/
def plazoCincoAnios : Plazo := .anios 5

/-- Los cinco años del plazo, para poder compararlos con `decide`. -/
def aniosDelPlazo : Nat := 5

/-- Han transcurrido los cinco años. -/
def CincoAniosCumplidos (anios : Nat) : Prop := anios ≥ aniosDelPlazo

instance (anios : Nat) : Decidable (CincoAniosCumplidos anios) :=
  inferInstanceAs (Decidable (_ ≥ _))

end LeyEspanola
