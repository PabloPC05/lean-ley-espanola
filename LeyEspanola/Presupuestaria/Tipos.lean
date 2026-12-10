/-!
# Ley General Presupuestaria — Tipos y aritmética de base

Vocabulario común al módulo que formaliza la **Ley 47/2003, de 26 de noviembre,
General Presupuestaria** (`BOE-A-2003-21614`, texto consolidado a 24/12/2022).
-/

namespace LeyEspanola.Presupuestaria

/-- Importe no negativo en céntimos de euro (1 € = 100 céntimos). -/
abbrev Centimos := Nat

/-- Porcentaje entero (0..100). -/
abbrev Porcentaje := Nat

/-- Porcentaje en puntos básicos (100 % = 10000). -/
abbrev PuntosBasicos := Nat

/-- Convierte euros enteros a céntimos. -/
def euros (e : Nat) : Centimos := e * 100

/-- Aplica un porcentaje entero truncando al céntimo inferior (`x * p / 100`). -/
def aplicarPorcentaje (importe : Centimos) (p : Porcentaje) : Centimos :=
  importe * p / 100

/-- Aplica un porcentaje en puntos básicos truncando al céntimo inferior (`x * pb / 10000`). -/
def aplicarPuntosBasicos (importe : Centimos) (pb : PuntosBasicos) : Centimos :=
  importe * pb / 10000

example : aplicarPorcentaje (euros 100000) 70 = euros 70000 := by decide

end LeyEspanola.Presupuestaria
