/-!
# Financiación de las Comunidades Autónomas y Cesión de Tributos — Tipos y aritmética de base

Vocabulario común a los módulos que formalizan la **Ley 22/2009, de 18 de diciembre**
(`BOE-A-2009-20375`, texto consolidado a 29/07/2022) sobre cesión de tributos, puntos de
conexión y competencias normativas de las Comunidades Autónomas de régimen común.
-/

namespace LeyEspanola.FinanciacionCCAA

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

/-- Comunidades Autónomas de régimen común y territorios forales. -/
inductive ComunidadAutonoma where
  | andalucia
  | aragon
  | asturias
  | illesBalears
  | canarias
  | cantabria
  | castillaLaMancha
  | castillaYLeon
  | cataluna
  | extremadura
  | galicia
  | madrid
  | murcia
  | laRioja
  | comunitatValenciana
  | paisVasco
  | navarra
  deriving DecidableEq, Repr

/-- Indica si la Comunidad Autónoma pertenece al régimen común (Ley 22/2009). -/
def ComunidadAutonoma.esRegimenComun : ComunidadAutonoma → Bool
  | .paisVasco => false
  | .navarra => false
  | _ => true

theorem forales_no_son_regimen_comun :
    ComunidadAutonoma.paisVasco.esRegimenComun = false ∧
    ComunidadAutonoma.navarra.esRegimenComun = false := by
  decide

example : aplicarPorcentaje (euros 10000) 50 = euros 5000 := by decide
example : aplicarPorcentaje (euros 10000) 58 = euros 5800 := by decide

end LeyEspanola.FinanciacionCCAA
