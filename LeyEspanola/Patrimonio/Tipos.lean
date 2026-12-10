/-!
# Impuesto sobre el Patrimonio y Grandes Fortunas — Tipos y aritmética de base

Vocabulario común a los módulos que formalizan la **Ley 19/1991, de 6 de junio,
del Impuesto sobre el Patrimonio** (`BOE-A-1991-14392`, texto consolidado a 28/12/2023)
y el **art. 3 de la Ley 38/2022** (Impuesto Temporal de Solidaridad de las Grandes
Fortunas, `BOE-A-2022-22684`).

Todos los importes se expresan en céntimos de euro (`Centimos := Nat`) o saldos con signo
(`Saldo := Int`), y los tipos de gravamen en puntos básicos (`PuntosBasicos := Nat`,
100 % = 10000 pb, 3,5 % = 350 pb, 0,2 % = 20 pb).
-/

namespace LeyEspanola.Patrimonio

/-- Importe no negativo en céntimos de euro (1 € = 100 céntimos). -/
abbrev Centimos := Nat

/-- Importe con signo en céntimos de euro. -/
abbrev Saldo := Int

/-- Porcentaje en puntos básicos (100 % = 10000; 3,5 % = 350; 0,2 % = 20). -/
abbrev PuntosBasicos := Nat

/-- Porcentaje entero (0..100). -/
abbrev Porcentaje := Nat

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

/-- Aplica un porcentaje entero truncando al céntimo inferior (`x * p / 100`). -/
def aplicarPorcentaje (importe : Centimos) (p : Porcentaje) : Centimos :=
  importe * p / 100

/-- Suma de una lista de importes en céntimos. -/
def sumaCentimos (xs : List Centimos) : Centimos :=
  xs.foldl (· + ·) 0

/-- Tramo de una tarifa progresiva estatal (base hasta, cuota íntegra acumulada, tipo sobre el resto en pb). -/
structure Tramo where
  hasta : Centimos
  cuotaAcumulada : Centimos
  tipoRestoPB : PuntosBasicos
  deriving DecidableEq, Repr

/-- Aplica una tarifa progresiva ordenada de menor a mayor `hasta`. -/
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

example : euros 700000 = 70000000 := by decide
example : aplicarPuntosBasicos (euros 1000000) 350 = euros 35000 := by decide

end LeyEspanola.Patrimonio
