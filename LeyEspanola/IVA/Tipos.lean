/-!
# Tipos comunes de la Ley del IVA (Ley 37/1992)

Vocabulario aritmético, territorial y procedimental compartido por los módulos de `LeyEspanola/IVA/`:

* `Centimos` (`Nat`) y `Saldo` (`Int`): importes monetarios en céntimos de euro (`1 € = 100 céntimos`,
  constructor `euros`), operando en aritmética entera exacta y decidible (`decide`).
* `PuntosBasicos` (`Nat`): tipos impositivos, prorratas y recargos de equivalencia expresados en
  centésimas de punto porcentual (`1 % = 100`, `21 % = 2100`, `10 % = 1000`, `4 % = 400`,
  `5,2 % = 520`, `1,4 % = 140`, `0,5 % = 50`, `1,75 % = 175`).
* `TerritorioIVA` (art. 3 LIVA: TAI —Península e Islas Baleares—, Canarias, Ceuta, Melilla, resto UE
  y terceros países).
* `Fecha`, `redondearPorcentajeArriba` (para la regla de redondeo a la unidad superior de la
  prorrata del art. 104.2 LIVA!) y lemas aritméticos auxiliares.

Simplificaciones:
* El redondeo al céntimo en cuotas usa división entera truncada (`/` en `Nat`), salvo la prorrata
  general del art. 104.2 LIVA que se redondea por exceso a la unidad porcentual superior mediante
  `porcentajeRedondeadoArriba`.
  Caso: una base de 333 céntimos al 21 % da `333 * 2100 / 10000 = 69` céntimos en división entera
  frente a 70 céntimos con redondeo simétrico.
  Fuente: Ley 46/1998, art. 11; LIVA art. 104.2 («se redondeará en la unidad superior»).
-/

namespace LeyEspanola.IVA

/-- Importe no negativo expresado en céntimos de euro (`1 € = 100`). -/
abbrev Centimos := Nat

/-- Importe con signo expresado en céntimos de euro. -/
abbrev Saldo := Int

/-- Porcentaje expresado en puntos básicos (`1 % = 100`, `21 % = 2100`, `5,2 % = 520`). -/
abbrev PuntosBasicos := Nat

/-- Convierte euros enteros a céntimos de euro. -/
def euros (n : Nat) : Centimos := n * 100

/-- Convierte euros con signo a saldo en céntimos de euro. -/
def eurosInt (n : Int) : Saldo := n * 100

/-- Aplica un porcentaje en puntos básicos (`100 % = 10000`) a una base en céntimos. -/
def aplicarPB (base : Centimos) (pb : PuntosBasicos) : Centimos :=
  (base * pb) / 10000

/-- Aplica un porcentaje entero (`pct` %) a una base en céntimos. -/
def aplicarPorcentaje (base : Centimos) (pct : Nat) : Centimos :=
  (base * pct) / 100

/-- [LIVA 104.2] Porcentaje `num / den` expresado en enteros (0..100) redondeado **a la unidad
superior** (`ceil(num * 100 / den)`). Si `den = 0` devuelve `0`. -/
def porcentajeRedondeadoArriba (num den : Nat) : Nat :=
  if den == 0 then 0
  else (num * 100 + den - 1) / den

/-- Mínimo de dos importes en céntimos. -/
def minCentimos (a b : Centimos) : Centimos :=
  if a ≤ b then a else b

/-- Máximo de dos importes en céntimos. -/
def maxCentimos (a b : Centimos) : Centimos :=
  if a ≤ b then b else a

/-- Resta truncada en cero. -/
def restarSinNegativo (a b : Centimos) : Centimos :=
  a - b

/-- Fecha simple (año, mes, día). -/
structure Fecha where
  anio : Nat
  mes : Nat
  dia : Nat
  deriving Repr, DecidableEq

def Fecha.le (a b : Fecha) : Bool :=
  a.anio < b.anio ||
    (a.anio == b.anio && (a.mes < b.mes || (a.mes == b.mes && a.dia ≤ b.dia)))

def Fecha.lt (a b : Fecha) : Bool :=
  a.anio < b.anio ||
    (a.anio == b.anio && (a.mes < b.mes || (a.mes == b.mes && a.dia < b.dia)))

/-- [LIVA 3] Clasificación territorial a efectos del IVA. -/
inductive TerritorioIVA where
  /-- Territorio de aplicación del impuesto (Península e Islas Baleares, art. 3.1). -/
  | tai
  /-- Islas Canarias (excluido del TAI, territorio tercero a efectos IVA, art. 3.2.1.º.a). -/
  | canarias
  /-- Ceuta y Melilla (excluidos del TAI y de la Unión Aduanera, art. 3.2.1.º.b). -/
  | ceutaYMelilla
  /-- Otro Estado miembro de la Unión Europea (territorio comunitario distinto del TAI). -/
  | otroEstadoMiembroUE
  /-- País o territorio tercero fuera de la Unión Europea. -/
  | paisTercero
  deriving Repr, DecidableEq

/-- [LIVA 3.1] ¿Forma parte del territorio de aplicación del impuesto (TAI)? -/
def TerritorioIVA.esTAI : TerritorioIVA → Bool
  | .tai => true
  | _ => false

/-! ## Lemas aritméticos auxiliares -/

theorem minCentimos_le_izquierda (a b : Centimos) : minCentimos a b ≤ a := by
  unfold minCentimos
  split
  · exact Nat.le_refl a
  · rename_i h; exact Nat.le_of_not_le h

theorem minCentimos_le_derecha (a b : Centimos) : minCentimos a b ≤ b := by
  unfold minCentimos
  split
  · rename_i h; exact h
  · exact Nat.le_refl b

theorem aplicarPB_cero (base : Centimos) : aplicarPB base 0 = 0 := by
  simp [aplicarPB]

theorem aplicarPB_base_cero (pb : PuntosBasicos) : aplicarPB 0 pb = 0 := by
  simp [aplicarPB]

theorem aplicarPB_le_self (base : Centimos) (pb : PuntosBasicos) (h : pb ≤ 10000) :
    aplicarPB base pb ≤ base := by
  unfold aplicarPB
  calc
    (base * pb) / 10000 ≤ (base * 10000) / 10000 :=
      Nat.div_le_div_right (Nat.mul_le_mul_left base h)
    _ = base := Nat.mul_div_left base (by decide : 0 < 10000)

theorem aplicarPorcentaje_le_self (base : Centimos) (pct : Nat) (h : pct ≤ 100) :
    aplicarPorcentaje base pct ≤ base := by
  unfold aplicarPorcentaje
  calc
    (base * pct) / 100 ≤ (base * 100) / 100 :=
      Nat.div_le_div_right (Nat.mul_le_mul_left base h)
    _ = base := Nat.mul_div_left base (by decide : 0 < 100)

theorem aplicarPorcentaje_monoBase {a b : Centimos} (h : a ≤ b) (pct : Nat) :
    aplicarPorcentaje a pct ≤ aplicarPorcentaje b pct := by
  unfold aplicarPorcentaje
  exact Nat.div_le_div_right (Nat.mul_le_mul_right pct h)

/-! ## Comprobaciones básicas -/

example : euros 100 = 10000 := by decide
example : aplicarPB (euros 100) 2100 = euros 21 := by decide
example : aplicarPB (euros 100) 520 = 520 := by decide
example : porcentajeRedondeadoArriba 1 3 = 34 := by decide
example : porcentajeRedondeadoArriba 1 2 = 50 := by decide
example : porcentajeRedondeadoArriba 0 100 = 0 := by decide
example : TerritorioIVA.tai.esTAI = true := by decide
example : TerritorioIVA.canarias.esTAI = false := by decide

end LeyEspanola.IVA
