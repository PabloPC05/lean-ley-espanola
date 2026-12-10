/-!
# Ley General de Subvenciones y Reglamento *de minimis* — Tipos y aritmética de base

Vocabulario común a los módulos que formalizan la **Ley 38/2003, de 17 de noviembre,
General de Subvenciones** (`BOE-A-2003-20977`, texto consolidado a 03/10/2026) y las
reglas cuantitativas del **Reglamento (UE) 2023/2831** (ayudas *de minimis*: umbral de
300.000 € en un período móvil de 3 años).

Todos los importes se expresan en céntimos de euro (`Centimos := Nat`) y los porcentajes
en puntos básicos (`PuntosBasicos := Nat`, 100 % = 10000 pb).
-/

namespace LeyEspanola.Subvenciones

/-- Importe no negativo en céntimos de euro (1 € = 100 céntimos). -/
abbrev Centimos := Nat

/-- Porcentaje en puntos básicos (100 % = 10000; 50 % = 5000; 25 % = 2500). -/
abbrev PuntosBasicos := Nat

/-- Convierte euros enteros a céntimos. -/
def euros (e : Nat) : Centimos := e * 100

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

example : euros 300000 = 30000000 := by decide
example : aplicarPuntosBasicos (euros 100000) 5000 = euros 50000 := by decide

end LeyEspanola.Subvenciones
