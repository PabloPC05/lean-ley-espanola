/-!
# Impuesto sobre Sociedades — Tipos y aritmética de base

Vocabulario común a los módulos que formalizan la **Ley 27/2014, de 27 de noviembre,
del Impuesto sobre Sociedades** (`BOE-A-2014-12328`, texto consolidado a 21/11/2026).

Todo importe monetario se expresa en céntimos de euro (`Centimos := Nat`) o en saldo
con signo en céntimos (`Saldo := Int`) para trabajar con aritmética entera exacta y
decidible sin coma flotante. Los tipos impositivos y porcentajes con hasta dos
decimales se expresan en puntos básicos (`PuntosBasicos := Nat`, 100 % = 10000 pb,
25 % = 2500 pb, 15 % = 1500 pb, 23 % = 2300 pb).
-/

namespace LeyEspanola.IS

/-- Importe no negativo en céntimos de euro (1 € = 100 céntimos). -/
abbrev Centimos := Nat

/-- Importe con signo en céntimos de euro (bases imponibles, ajustes extracontables, cuotas). -/
abbrev Saldo := Int

/-- Porcentaje en puntos básicos (100 % = 10000; 25 % = 2500; 15 % = 1500). -/
abbrev PuntosBasicos := Nat

/-- Porcentaje entero (0..100). -/
abbrev Porcentaje := Nat

/-- Convierte euros enteros a céntimos. -/
def euros (e : Nat) : Centimos := e * 100

/-- Convierte euros y céntimos a `Centimos`. -/
def eurosC (e c : Nat) : Centimos := e * 100 + c

/-- Convierte euros enteros a `Saldo` positivo. -/
def saldoEuros (e : Int) : Saldo := e * 100

/-- Parte positiva de un saldo (0 si es negativo o cero). -/
def partePositiva (s : Saldo) : Centimos := s.toNat

/-- Valor absoluto de la parte negativa de un saldo (0 si es positivo o cero). -/
def parteNegativa (s : Saldo) : Centimos := (-s).toNat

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

/-- Aplica un tipo de gravamen en puntos básicos a un importe en céntimos. -/
def aplicarTipo (base : Centimos) (tipo : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos base tipo

/-- Aplica un porcentaje en puntos básicos a un saldo con signo. -/
def aplicarPuntosBasicosSaldo (s : Saldo) (pb : PuntosBasicos) : Saldo :=
  s * (pb : Int) / 10000

/-- Suma de una lista de importes en céntimos. -/
def sumaCentimos (xs : List Centimos) : Centimos :=
  xs.foldl (· + ·) 0

/-- Suma de una lista de saldos con signo. -/
def sumaSaldos (xs : List Saldo) : Saldo :=
  xs.foldl (· + ·) 0

/-- Fecha de calendario simplificada (año, mes 1..12, día 1..31). -/
structure Fecha where
  anio : Nat
  mes : Nat
  dia : Nat
  deriving DecidableEq, Repr

/-- Orden cronológico lexicográfico de fechas. -/
def Fecha.esAnteriorOIgual (a b : Fecha) : Bool :=
  a.anio < b.anio ||
    (a.anio == b.anio && (a.mes < b.mes || (a.mes == b.mes && a.dia ≤ b.dia)))

/-- Orden estricto entre fechas. -/
def Fecha.esAnterior (a b : Fecha) : Bool :=
  a.anio < b.anio ||
    (a.anio == b.anio && (a.mes < b.mes || (a.mes == b.mes && a.dia < b.dia)))

/-- Comprobación de que una fecha cae dentro de un intervalo cerrado `[inicio, fin]`. -/
def Fecha.enRango (f inicio fin : Fecha) : Bool :=
  inicio.esAnteriorOIgual f && f.esAnteriorOIgual fin

/-! ## Propiedades aritméticas básicas -/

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

theorem le_maxCentimos_izq (a b : Centimos) : a ≤ maxCentimos a b := by
  unfold maxCentimos
  split
  · next h => exact h
  · exact Nat.le_refl a

theorem le_maxCentimos_der (a b : Centimos) : b ≤ maxCentimos a b := by
  unfold maxCentimos
  split
  · exact Nat.le_refl b
  · next h => exact Nat.le_of_lt (Nat.lt_of_not_ge h)

theorem aplicarPuntosBasicos_cero (pb : PuntosBasicos) :
    aplicarPuntosBasicos 0 pb = 0 := by
  simp [aplicarPuntosBasicos]

theorem aplicarPuntosBasicos_le_importe (x : Centimos) (pb : PuntosBasicos)
    (h : pb ≤ 10000) : aplicarPuntosBasicos x pb ≤ x := by
  unfold aplicarPuntosBasicos
  have h1 : x * pb ≤ x * 10000 := Nat.mul_le_mul_left x h
  have h2 : x * pb / 10000 ≤ x * 10000 / 10000 := Nat.div_le_div_right h1
  simpa [Nat.mul_div_cancel _ (by decide : 0 < 10000)] using h2

theorem aplicarPorcentaje_le_importe (x : Centimos) (p : Porcentaje)
    (h : p ≤ 100) : aplicarPorcentaje x p ≤ x := by
  unfold aplicarPorcentaje
  have h1 : x * p ≤ x * 100 := Nat.mul_le_mul_left x h
  have h2 : x * p / 100 ≤ x * 100 / 100 := Nat.div_le_div_right h1
  simpa [Nat.mul_div_cancel _ (by decide : 0 < 100)] using h2

theorem partePositiva_negativa_excluyentes (s : Saldo) :
    partePositiva s = 0 ∨ parteNegativa s = 0 := by
  cases s with
  | ofNat n =>
    right
    cases n <;> rfl
  | negSucc n =>
    left
    rfl

example : euros 1000 = 100000 := by decide
example : aplicarTipo (euros 100000) 2500 = euros 25000 := by decide
example : aplicarTipo (euros 100000) 1500 = euros 15000 := by decide
example : Fecha.enRango ⟨2026, 6, 15⟩ ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ = true := by decide
example : Fecha.esAnterior ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ = true := by decide

end LeyEspanola.IS
