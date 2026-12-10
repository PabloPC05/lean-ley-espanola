/-!
# Impuesto sobre la Renta de no Residentes — Tipos y aritmética de base

Vocabulario común al módulo que formaliza el **Real Decreto Legislativo 5/2004,
de 5 de marzo, por el que se aprueba el texto refundido de la Ley del Impuesto
sobre la Renta de no Residentes** (`BOE-A-2004-4527`, texto consolidado a 25/05/2023).

Todos los importes se expresan en céntimos de euro (`Centimos := Nat`) o saldos con signo
(`Saldo := Int`), y los tipos impositivos en puntos básicos (`PuntosBasicos := Nat`,
100 % = 10000 pb, 24 % = 2400 pb, 19 % = 1900 pb, 3 % = 300 pb).
-/

namespace LeyEspanola.IRNR

/-- Importe no negativo en céntimos de euro (1 € = 100 céntimos). -/
abbrev Centimos := Nat

/-- Importe con signo en céntimos de euro. -/
abbrev Saldo := Int

/-- Porcentaje en puntos básicos (100 % = 10000; 24 % = 2400; 19 % = 1900; 3 % = 300). -/
abbrev PuntosBasicos := Nat

/-- Convierte euros enteros a céntimos. -/
def euros (e : Nat) : Centimos := e * 100

/-- Convierte euros y céntimos a `Centimos`. -/
def eurosC (e c : Nat) : Centimos := e * 100 + c

/-- Resta truncada a cero en céntimos (`max (a - b) 0`). -/
def restarTruncado (a b : Centimos) : Centimos := a - b

/-- Mínimo de dos importes en céntimos. -/
def minCentimos (a b : Centimos) : Centimos := if a ≤ b then a else b

/-- Máximo de dos importes en céntimos. -/
def maxCentimos (a b : Centimos) : Centimos := if a ≤ b then b else a

/-- Aplica un porcentaje en puntos básicos truncando al céntimo inferior (`x * pb / 10000`). -/
def aplicarPuntosBasicos (importe : Centimos) (pb : PuntosBasicos) : Centimos :=
  importe * pb / 10000

/-- Suma de una lista de importes en céntimos. -/
def sumaCentimos (xs : List Centimos) : Centimos :=
  xs.foldl (· + ·) 0

theorem minCentimos_le_izq (a b : Centimos) : minCentimos a b ≤ a := by
  unfold minCentimos
  split
  · exact Nat.le_refl a
  · next h => exact Nat.le_of_lt (Nat.lt_of_not_ge h)

theorem minCentimos_le_der (a b : Centimos) : minCentimos a b ≤ b := by
  unfold minCentimos
  split
  · next h => exact h
  · exact Nat.le_refl b

theorem aplicarPuntosBasicos_cero (pb : PuntosBasicos) :
    aplicarPuntosBasicos 0 pb = 0 := by
  simp [aplicarPuntosBasicos]

theorem aplicarPuntosBasicos_le_importe (x : Centimos) (pb : PuntosBasicos)
    (h : pb ≤ 10000) : aplicarPuntosBasicos x pb ≤ x := by
  unfold aplicarPuntosBasicos
  have h1 : x * pb ≤ x * 10000 := Nat.mul_le_mul_left x h
  have h2 : x * pb / 10000 ≤ x * 10000 / 10000 := Nat.div_le_div_right h1
  simpa [Nat.mul_div_cancel _ (by decide : 0 < 10000)] using h2

example : aplicarPuntosBasicos (euros 10000) 2400 = euros 2400 := by decide
example : aplicarPuntosBasicos (euros 10000) 1900 = euros 1900 := by decide
example : aplicarPuntosBasicos (euros 300000) 300 = euros 9000 := by decide

end LeyEspanola.IRNR
