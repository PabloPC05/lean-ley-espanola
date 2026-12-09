import LeyEspanola.Nucleo.Tiempo

/-!
# Calendario: días hábiles y meses de fecha a fecha

Las fuentes de desarrollo fijan cómo se cuentan los plazos que la Constitución da en días o meses:

* Reglamento del Congreso, art. 90.1: «los plazos señalados por días en este Reglamento se
  computarán en días hábiles, y los señalados por meses de fecha a fecha»; el art. 90.2 excluye
  los períodos sin sesiones. La Sinopsis del art. 113 CE lo aplica a la moción de censura.
* Reglamento del Senado, arts. 106.2, 133 y 134: plazos dentro de los períodos de sesiones.

Qué días son hábiles depende del año, de la Cámara y de los acuerdos de su Mesa, así que no se
fija aquí: un `Calendario` es un parámetro. Lo que sí se fija es **cómo se cuenta** con él, para
que todos los títulos cuenten igual.

Convención: un plazo de `n` días «desde» el día `a` empieza a contarse el día siguiente a `a`
(el día de inicio no se cuenta), como en el art. 176.2 del Reglamento del Congreso («dentro de
los dos días siguientes a la presentación»).
-/

namespace LeyEspanola

/-- Calendario de cómputo de plazos. -/
structure Calendario where
  /-- ¿Cuenta este día para los plazos por días? -/
  habil : Dia → Bool
  /-- Día en que vence un plazo de `m` meses contado de fecha a fecha desde `d`. -/
  masMeses : Dia → Nat → Dia

namespace Calendario

/-- Calendario de días naturales: todos los días cuentan y un mes son 30 días. Sirve para casos
de prueba y para los plazos que la Constitución cuenta en días naturales (p. ej. «veinte días
naturales» del art. 90.3). -/
def naturales : Calendario where
  habil _ := true
  masMeses d m := d + 30 * m

/-- Días hábiles en el intervalo `(a, b]`: desde el día siguiente a `a` hasta `b` incluido. -/
def habilesEntre (cal : Calendario) (a b : Dia) : Nat :=
  ((List.range (b - a)).filter (fun i => cal.habil (a + 1 + i))).length

/-- `d` cae dentro de los `n` días hábiles siguientes a `a`: es posterior a `a`, entre `a` y `d`
no hay más de `n` días hábiles y, si `d` es inhábil, aún no se han consumido los `n` días hábiles
(RS art. 69.2; Ley 39/2015, art. 30.5: un día inhábil posterior al vencimiento queda fuera de plazo). -/
def DentroDeHabiles (cal : Calendario) (a d : Dia) (n : Nat) : Prop :=
  a < d ∧ cal.habilesEntre a d ≤ n ∧ (cal.habil d = true ∨ cal.habilesEntre a d < n)

instance (cal : Calendario) (a d : Dia) (n : Nat) : Decidable (cal.DentroDeHabiles a d n) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ (_ ∨ _)))

/-- Entre `a` y `d` han transcurrido al menos `n` días hábiles (plazos mínimos: «no podrá ser
votada hasta que transcurran cinco días»). -/
def TranscurridosHabiles (cal : Calendario) (a d : Dia) (n : Nat) : Prop :=
  cal.habilesEntre a d ≥ n

instance (cal : Calendario) (a d : Dia) (n : Nat) : Decidable (cal.TranscurridosHabiles a d n) :=
  inferInstanceAs (Decidable (_ ≥ _))

/-- `d` no pasa del vencimiento de un plazo de `m` meses contado de fecha a fecha desde `a`. -/
def DentroDeMeses (cal : Calendario) (a d : Dia) (m : Nat) : Prop :=
  a ≤ d ∧ d ≤ cal.masMeses a m

instance (cal : Calendario) (a d : Dia) (m : Nat) : Decidable (cal.DentroDeMeses a d m) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Con el calendario de días naturales, contar días hábiles es restar fechas. -/
theorem habilesEntre_naturales (a b : Dia) : naturales.habilesEntre a b = b - a := by
  have h : ∀ l : List Nat, l.filter (fun _ => true) = l := by
    intro l; induction l with
    | nil => rfl
    | cons x xs ih => simp [List.filter, ih]
  simp only [habilesEntre, naturales, h, List.length_range]

/-- Con días naturales, `DentroDeHabiles` coincide con el cómputo del núcleo «al día siguiente». -/
theorem dentroDeHabiles_naturales (a d n : Nat) :
    naturales.DentroDeHabiles a d n ↔ a < d ∧ d ≤ a + n := by
  simp only [DentroDeHabiles, habilesEntre_naturales]
  have hh : naturales.habil d = true := rfl
  simp only [hh, true_or, and_true]
  constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨h1, by omega⟩

/-- Un calendario de ejemplo con fines de semana: los días 5 y 6 de cada semana no son hábiles
(día 0 = lunes). -/
def conFinesDeSemana : Calendario where
  habil d := d % 7 < 5
  masMeses d m := d + 30 * m

-- Presentación un viernes (día 4): los dos días hábiles siguientes son el lunes 7 y el martes 8.
example : conFinesDeSemana.DentroDeHabiles 4 8 2 := by decide
example : ¬ conFinesDeSemana.DentroDeHabiles 4 9 2 := by decide
-- Presentación un miércoles (día 2): vence el viernes 4; el sábado 5 (inhábil) ya queda fuera.
example : conFinesDeSemana.DentroDeHabiles 2 4 2 := by decide
example : ¬ conFinesDeSemana.DentroDeHabiles 2 5 2 := by decide
-- En días naturales, el martes ya queda fuera.
example : ¬ naturales.DentroDeHabiles 4 8 2 := by decide
-- Cinco días hábiles desde el viernes 4 se cumplen el viernes 11, no el jueves 10.
example : conFinesDeSemana.TranscurridosHabiles 4 11 5 := by decide
example : ¬ conFinesDeSemana.TranscurridosHabiles 4 10 5 := by decide

end Calendario

end LeyEspanola
