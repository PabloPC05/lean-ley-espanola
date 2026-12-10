/-!
# Haciendas Locales — Tipos y aritmética de base

Vocabulario común al módulo que formaliza el **Real Decreto Legislativo 2/2004,
de 5 de marzo, por el que se aprueba el texto refundido de la Ley Reguladora de las
Haciendas Locales** (`BOE-A-2004-4214`, texto consolidado a 07/10/2026).

Todos los importes se expresan en céntimos de euro (`Centimos := Nat`) o saldos con signo
(`Saldo := Int`), y los porcentajes en puntos básicos (`PuntosBasicos := Nat`, 100 % = 10000 pb,
0,4 % = 40 pb, 1,1 % = 110 pb, 30 % = 3000 pb).
-/

namespace LeyEspanola.HaciendasLocales

/-- Importe no negativo en céntimos de euro (1 € = 100 céntimos). -/
abbrev Centimos := Nat

/-- Importe con signo en céntimos de euro (ganancias/pérdidas en IIVTNU). -/
abbrev Saldo := Int

/-- Porcentaje en puntos básicos (100 % = 10000; 0,4 % = 40; 1,1 % = 110; 4 % = 400; 30 % = 3000). -/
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

example : aplicarPuntosBasicos (euros 100000) 40 = euros 400 := by decide
example : aplicarPuntosBasicos (euros 100000) 3000 = euros 30000 := by decide

end LeyEspanola.HaciendasLocales
