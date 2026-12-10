/-!
# Tipos comunes de la Ley General Tributaria (Ley 58/2003)

Vocabulario aritmético, temporal y procedimental compartido por los módulos de `LeyEspanola/LGT/`:

* `Centimos` (`Nat`) y `Saldo` (`Int`): importes monetarios en céntimos de euro (`1 € = 100 céntimos`,
  constructor `euros`), operando en aritmética entera exacta y decidible (`decide`).
* `PuntosBasicos` (`Nat`): tipos, recargos, porcentajes sancionadores y reducciones expresados en
  centésimas de punto porcentual (`1 % = 100`, `15 % = 1500`, `65 % = 6500`, `100 % = 10000`).
* Lemas auxiliares de aritmética entera (`minCentimos_le_izquierda`, `minCentimos_le_derecha`,
  `aplicarPB_le_self`, `aplicarPorcentaje_le_self`, `aplicarPorcentaje_monoBase`).
* `Fecha` con comparación cronológica (`Fecha.le`, `Fecha.lt`), `ClaseTributo` (art. 2.2 LGT) y
  `CalificacionInfraccion` (art. 184 LGT).

Simplificaciones:
* El redondeo al céntimo en operaciones porcentuales usa división entera truncada (`/` en `Nat`);
  la diferencia de 1 céntimo frente al redondeo simétrico del art. 11 de la Ley 46/1998 no altera
  umbrales, calificaciones ni requisitos procedimentales.
  Caso: un recargo del 5 % sobre 333 céntimos (3,33 €) da `333 * 500 / 10000 = 16` céntimos en
  división entera frente a 17 céntimos con redondeo al más próximo.
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11.
-/

namespace LeyEspanola.LGT

/-- Importe no negativo expresado en céntimos de euro (`1 € = 100`). -/
abbrev Centimos := Nat

/-- Importe con signo expresado en céntimos de euro. -/
abbrev Saldo := Int

/-- Porcentaje expresado en puntos básicos (`1 % = 100`, `25 % = 2500`, `100 % = 10000`). -/
abbrev PuntosBasicos := Nat

/-- Convierte euros enteros a céntimos de euro. -/
def euros (n : Nat) : Centimos := n * 100

/-- Convierte euros con signo a saldo en céntimos de euro. -/
def eurosInt (n : Int) : Saldo := n * 100

/-- Aplica un porcentaje en puntos básicos (`100 % = 10000`) a una base en céntimos. -/
def aplicarPB (base : Centimos) (pb : PuntosBasicos) : Centimos :=
  (base * pb) / 10000

/-- Aplica un porcentaje entero (`pct` %) a una base en céntimos. -/
def aplicarPorcentaje (base : Centimos) (pct : Nat) : Centimos :=
  (base * pct) / 100

/-- Mínimo de dos importes en céntimos. -/
def minCentimos (a b : Centimos) : Centimos :=
  if a ≤ b then a else b

/-- Máximo de dos importes en céntimos. -/
def maxCentimos (a b : Centimos) : Centimos :=
  if a ≤ b then b else a

/-- Resta truncada en cero (`max 0 (a - b)`). -/
def restarSinNegativo (a b : Centimos) : Centimos :=
  a - b

/-- Fecha simple (año, mes, día) para cómputos de plazos, devengos y prescripción. -/
structure Fecha where
  anio : Nat
  mes : Nat
  dia : Nat
  deriving Repr, DecidableEq

/-- Comparación cronológica `a ≤ b`. -/
def Fecha.le (a b : Fecha) : Bool :=
  a.anio < b.anio ||
    (a.anio == b.anio && (a.mes < b.mes || (a.mes == b.mes && a.dia ≤ b.dia)))

/-- Comparación cronológica estricta `a < b`. -/
def Fecha.lt (a b : Fecha) : Bool :=
  a.anio < b.anio ||
    (a.anio == b.anio && (a.mes < b.mes || (a.mes == b.mes && a.dia < b.dia)))

/-- [LGT 2.2] Clases de tributos: tasas, contribuciones especiales e impuestos. -/
inductive ClaseTributo where
  | tasa
  | contribucionEspecial
  | impuesto
  deriving Repr, DecidableEq

/-- [LGT 184.1] Clasificación general de las infracciones tributarias. -/
inductive CalificacionInfraccion where
  | leve
  | grave
  | muyGrave
  deriving Repr, DecidableEq

/-! ## Lemas aritméticos auxiliares -/

theorem minCentimos_le_izquierda (a b : Centimos) : minCentimos a b ≤ a := by
  unfold minCentimos
  split
  · exact Nat.le_refl a
  · rename_i h; exact Nat.le_of_not_le h

theorem minCentimos_le_derecha (a b : Centimos) : minCentimos a b ≤ b := by
  unfold minCentimos
  split
  · rename_i h; exact h
  · exact Nat.le_refl b

theorem maxCentimos_ge_izquierda (a b : Centimos) : a ≤ maxCentimos a b := by
  unfold maxCentimos
  split
  · rename_i h; exact h
  · exact Nat.le_refl a

theorem maxCentimos_ge_derecha (a b : Centimos) : b ≤ maxCentimos a b := by
  unfold maxCentimos
  split
  · exact Nat.le_refl b
  · rename_i h; exact Nat.le_of_not_le h

theorem aplicarPB_cero (base : Centimos) : aplicarPB base 0 = 0 := by
  simp [aplicarPB]

theorem aplicarPB_base_cero (pb : PuntosBasicos) : aplicarPB 0 pb = 0 := by
  simp [aplicarPB]

theorem aplicarPB_cien (base : Centimos) : aplicarPB base 10000 = base := by
  simp [aplicarPB]

theorem aplicarPB_le_self (base : Centimos) (pb : PuntosBasicos) (h : pb ≤ 10000) :
    aplicarPB base pb ≤ base := by
  unfold aplicarPB
  calc
    (base * pb) / 10000 ≤ (base * 10000) / 10000 :=
      Nat.div_le_div_right (Nat.mul_le_mul_left base h)
    _ = base := Nat.mul_div_left base (by decide : 0 < 10000)

theorem aplicarPorcentaje_le_self (base : Centimos) (pct : Nat) (h : pct ≤ 100) :
    aplicarPorcentaje base pct ≤ base := by
  unfold aplicarPorcentaje
  calc
    (base * pct) / 100 ≤ (base * 100) / 100 :=
      Nat.div_le_div_right (Nat.mul_le_mul_left base h)
    _ = base := Nat.mul_div_left base (by decide : 0 < 100)

theorem aplicarPorcentaje_monoBase {a b : Centimos} (h : a ≤ b) (pct : Nat) :
    aplicarPorcentaje a pct ≤ aplicarPorcentaje b pct := by
  unfold aplicarPorcentaje
  exact Nat.div_le_div_right (Nat.mul_le_mul_right pct h)

/-! ## Comprobaciones básicas -/

example : euros 3000 = 300000 := by decide
example : aplicarPB (euros 1000) 500 = euros 50 := by decide
example : aplicarPorcentaje (euros 1000) 40 = euros 400 := by decide
example : Fecha.le ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ = true := by decide
example : Fecha.lt ⟨2026, 12, 31⟩ ⟨2026, 1, 1⟩ = false := by decide

end LeyEspanola.LGT
