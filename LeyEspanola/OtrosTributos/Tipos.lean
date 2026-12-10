/-!
# Otros Tributos Estatales — Tipos y aritmética de base

Vocabulario común al módulo que formaliza la **Ley 4/2020** (Impuesto sobre Determinados
Servicios Digitales, `BOE-A-2020-12355`) y la **Ley 5/2020** (Impuesto sobre las
Transacciones Financieras, `BOE-A-2020-12356`).
-/

namespace LeyEspanola.OtrosTributos

/-- Importe no negativo en céntimos de euro (1 € = 100 céntimos). -/
abbrev Centimos := Nat

/-- Porcentaje en puntos básicos (100 % = 10000; 3 % = 300; 0,2 % = 20). -/
abbrev PuntosBasicos := Nat

/-- Convierte euros enteros a céntimos. -/
def euros (e : Nat) : Centimos := e * 100

/-- Aplica un porcentaje en puntos básicos truncando al céntimo inferior (`x * pb / 10000`). -/
def aplicarPuntosBasicos (importe : Centimos) (pb : PuntosBasicos) : Centimos :=
  importe * pb / 10000

theorem aplicarPuntosBasicos_cero (pb : PuntosBasicos) :
    aplicarPuntosBasicos 0 pb = 0 := by
  simp [aplicarPuntosBasicos]

example : aplicarPuntosBasicos (euros 1000000) 300 = euros 30000 := by decide
example : aplicarPuntosBasicos (euros 1000000) 20 = euros 2000 := by decide

end LeyEspanola.OtrosTributos
