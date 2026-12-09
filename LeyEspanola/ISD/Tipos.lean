/-!
# Impuesto sobre Sucesiones y Donaciones — Tipos y aritmética de base

Vocabulario común al módulo que formaliza la **Ley 29/1987, de 18 de diciembre,
del Impuesto sobre Sucesiones y Donaciones** (`BOE-A-1987-28141`, texto consolidado a 28/12/2022).

Todos los importes se expresan en céntimos de euro (`Centimos := Nat`) y los porcentajes
en puntos básicos (`PuntosBasicos := Nat`, 100 % = 10000 pb, 34 % = 3400 pb, 7,65 % = 765 pb).
Los coeficientes multiplicadores (art. 22) se expresan en diezmilésimas (`1,0000 = 10000`,
`1,5882 = 15882`, `2,4000 = 24000`) para operar con aritmética entera exacta y decidible.
-/

namespace LeyEspanola.ISD

/-- Importe no negativo en céntimos de euro (1 € = 100 céntimos). -/
abbrev Centimos := Nat

/-- Porcentaje en puntos básicos (100 % = 10000; 7,65 % = 765; 34 % = 3400). -/
abbrev PuntosBasicos := Nat

/-- Coeficiente multiplicador en diezmilésimas (`1,0000 = 10000`, `2,4000 = 24000`). -/
abbrev Diezmilesimas := Nat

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

/-- Aplica un coeficiente multiplicador en diezmilésimas (`x * coef / 10000`). -/
def aplicarCoeficiente (cuota : Centimos) (coef : Diezmilesimas) : Centimos :=
  cuota * coef / 10000

/-- Suma de una lista de importes en céntimos. -/
def sumaCentimos (xs : List Centimos) : Centimos :=
  xs.foldl (· + ·) 0

/-- Tramo de la tarifa progresiva del art. 21 LISD. -/
structure Tramo where
  hasta : Centimos
  cuotaAcumulada : Centimos
  tipoRestoPB : PuntosBasicos
  deriving DecidableEq, Repr

/-- Aplica la tarifa progresiva ordenada de menor a mayor `hasta`. -/
def aplicarTarifa (tramos : List Tramo) (base : Centimos) : Centimos :=
  let rec aux : List Tramo → Centimos
    | [] => 0
    | [t] =>
      if t.hasta ≤ base then t.cuotaAcumulada + aplicarPuntosBasicos (base - t.hasta) t.tipoRestoPB
      else 0
    | t :: tSig :: resto =>
      if base < tSig.hasta then
        if t.hasta ≤ base then t.cuotaAcumulada + aplicarPuntosBasicos (base - t.hasta) t.tipoRestoPB
        else 0
      else aux (tSig :: resto)
  aux tramos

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

example : eurosC 15956 87 = 1595687 := by decide
example : aplicarCoeficiente (euros 10000) 15882 = euros 15882 := by decide

end LeyEspanola.ISD
