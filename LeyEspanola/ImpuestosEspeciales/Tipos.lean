/-!
# Impuestos Especiales — Tipos y aritmética de base

Vocabulario común al módulo que formaliza la **Ley 38/1992, de 28 de diciembre,
de Impuestos Especiales** (`BOE-A-1992-28741`, texto consolidado a 30/09/2026):
Impuestos Especiales de Fabricación (alcohol, hidrocarburos, labores del tabaco),
Impuesto Especial sobre Determinados Medios de Transporte (IEDMT / matriculación),
Impuesto Especial sobre el Carbón e Impuesto Especial sobre la Electricidad.
-/

namespace LeyEspanola.ImpuestosEspeciales

/-- Importe no negativo en céntimos de euro (1 € = 100 céntimos). -/
abbrev Centimos := Nat

/-- Porcentaje en puntos básicos (100 % = 10000; 5,11269632 % se expresa en unidades apropiadas o pb). -/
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

example : aplicarPuntosBasicos (euros 30000) 475 = euros 1425 := by decide
example : aplicarPuntosBasicos (euros 30000) 1475 = euros 4425 := by decide

end LeyEspanola.ImpuestosEspeciales
