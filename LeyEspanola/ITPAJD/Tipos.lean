/-!
# Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados — Tipos y aritmética de base

Vocabulario común al módulo que formaliza el **Real Decreto Legislativo 1/1993,
de 24 de septiembre** (`BOE-A-1993-25359`, texto consolidado a 25/11/2026).

Todos los importes se expresan en céntimos de euro (`Centimos := Nat`) y los tipos de
gravamen en puntos básicos (`PuntosBasicos := Nat`, 100 % = 10000 pb, 6 % = 600 pb,
4 % = 400 pb, 1 % = 100 pb, 0,5 % = 50 pb).
-/

namespace LeyEspanola.ITPAJD

/-- Importe no negativo en céntimos de euro (1 € = 100 céntimos). -/
abbrev Centimos := Nat

/-- Porcentaje en puntos básicos (100 % = 10000; 6 % = 600; 4 % = 400; 1 % = 100; 0,5 % = 50). -/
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

example : aplicarPuntosBasicos (euros 200000) 600 = euros 12000 := by decide
example : aplicarPuntosBasicos (euros 200000) 50 = euros 1000 := by decide

end LeyEspanola.ITPAJD
