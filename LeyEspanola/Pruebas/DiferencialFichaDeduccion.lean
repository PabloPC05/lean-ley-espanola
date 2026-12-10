import LeyEspanola.Territorial.FichaDeduccion

/-!
# Test diferencial automático Python ↔ Lean sobre `FichaDeduccion`

Módulo generado de forma determinista por `pipeline/test_diferencial.py`.
Cada igualdad se calcula en el espejo Python (`pipeline/modelo.py`) y la demuestra
el kernel de Lean con `by decide`. Si Python y Lean divergen en redondeo/truncado,
orden de operaciones, desigualdades estrictas o prorrateos, la compilación falla.
-/

namespace LeyEspanola.Pruebas.DiferencialFichaDeduccion

open LeyEspanola.IRPF
open LeyEspanola.Territorial.FichaDeduccion
open LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA (eurosConCentimos)

/-- Criterio de prueba para comprobar el test diferencial en sus dos valores. -/
structure CriteriosDiferencial where
  /-- `true` = incluye importe base e incremento; `false` = solo importe por unidad. -/
  lecturaCompleta : Bool := true
  deriving Repr, DecidableEq

private def fPorcentual : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1525, baseMaxima := some (euros 6000), topeIndividual := some (euros 750), topeConjunto := some (euros 1200), topePorUnidad := some (euros 400) }
    topeCuota := some 1250
    limite := { individual := some (euros 30000), conjunta := some (euros 50000) }
    seProrratea := true
    baseMaximaPorUnidad := some (euros 3000)
    repartoEnEjercicios := 4 }

private def fFijaBase : Ficha :=
  { cuantia := .fijaConBase (euros 250) (euros 250) (some (euros 1150))
    seProrratea := true
    condiciones := [[{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 }, { dato := .familiaNumerosaEspecial, comparacion := .desde, valor := 1 }],
      [{ dato := .hijos, comparacion := .mayorQue, valor := 2 }]]
    incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
      { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 65 }], porcentajePB := 20000 }] }

private def fEscala : Ficha :=
  { cuantia := .escala [{ hasta := some (euros 15000), porcentajePB := some 3000 }, { hasta := some (euros 25000), incluyeElUmbral := true, porcentajePB := some 2000 }, { porcentajePB := some 1000 }] (some (euros 5000)) (some (euros 900))
    limite := { individual := some (euros 33000), conjunta := some (euros 52800), incluyeElUmbral := false, porcentajeSiSupera := some 5000, incrementos := [{ si := [{ dato := .familiaNumerosaEspecial, comparacion := .desde, valor := 1 }], porcentajePB := 13000 }, { si := [{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 }, { dato := .monoparental, comparacion := .desde, valor := 1 }], porcentajePB := 12000 }] }
    seProrratea := true }

private def fTramoInclusivo : Ficha :=
  { cuantia := .fija (euros 300) none
    limite := { individual := some (euros 31000), desde := some (eurosConCentimos 22000 1) }
    condiciones := [[{ dato := .edad, comparacion := .menorQue, valor := 36 }]] }

private def fTramoEstricto : Ficha :=
  { cuantia := .fija (eurosConCentimos 333 33) none
    limite := { individual := some (euros 22000), incluyeElUmbral := false, desde := some (euros 10000), desdeIncluido := false }
    seProrratea := true
    condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 35 }]] }

private def fTipoMedio : Ficha :=
  { cuantia := .tipoMedio (some (eurosConCentimos 450 1))
    seProrratea := true
    repartoEnEjercicios := 3 }

private def fCriterio (c : CriteriosDiferencial := {}) : Ficha :=
  match c.lecturaCompleta with
  | true =>
    { cuantia := .fijaConBase (euros 250) (euros 250) none
      seProrratea := true
      condiciones := [[{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 }],
        [{ dato := .hijos, comparacion := .mayorQue, valor := 2 }]]
      incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 }] }
  | false =>
    { cuantia := .fija (euros 250) none
      seProrratea := true
      condiciones := [[{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 }],
        [{ dato := .hijos, comparacion := .mayorQue, valor := 2 }]] }

/-! ## Batería diferencial: importe y derecho (Python vs Lean) -/

example : fPorcentual.importe { gasto := eurosConCentimos 1000 1, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000 } = eurosConCentimos 38 12 := by decide
example : fPorcentual.tieneDerecho { gasto := eurosConCentimos 1000 1, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000 } = true := by decide
example : fPorcentual.importe { gasto := eurosConCentimos 1333 33, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000 } = eurosConCentimos 50 83 := by decide
example : fPorcentual.tieneDerecho { gasto := eurosConCentimos 1333 33, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000 } = true := by decide
example : fPorcentual.importe { gasto := eurosConCentimos 2999 99, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000 } = euros 100 := by decide
example : fPorcentual.tieneDerecho { gasto := eurosConCentimos 2999 99, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000 } = true := by decide
example : fPorcentual.importe { gasto := euros 3000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000 } = euros 100 := by decide
example : fPorcentual.tieneDerecho { gasto := euros 3000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000 } = true := by decide
example : fPorcentual.importe { gasto := eurosConCentimos 3000 1, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000 } = euros 100 := by decide
example : fPorcentual.tieneDerecho { gasto := eurosConCentimos 3000 1, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000 } = true := by decide
example : fPorcentual.importe { gasto := euros 6000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 10000, unidades := 2 } = eurosConCentimos 187 50 := by decide
example : fPorcentual.tieneDerecho { gasto := euros 6000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 10000, unidades := 2 } = true := by decide
example : fPorcentual.importe { gasto := euros 9000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 10000, unidades := 3 } = eurosConCentimos 187 50 := by decide
example : fPorcentual.tieneDerecho { gasto := euros 9000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 10000, unidades := 3 } = true := by decide
example : fPorcentual.importe { gasto := euros 9000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 10000, unidades := 3, conjunta := true } = eurosConCentimos 228 75 := by decide
example : fPorcentual.tieneDerecho { gasto := euros 9000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 10000, unidades := 3, conjunta := true } = true := by decide
example : fPorcentual.importe { gasto := eurosConCentimos 2500 1, baseImponible := eurosConCentimos 29999 99, cuotaIntegraAutonomica := euros 5000 } = eurosConCentimos 95 31 := by decide
example : fPorcentual.tieneDerecho { gasto := eurosConCentimos 2500 1, baseImponible := eurosConCentimos 29999 99, cuotaIntegraAutonomica := euros 5000 } = true := by decide
example : fPorcentual.importe { gasto := eurosConCentimos 2500 1, baseImponible := euros 30000, cuotaIntegraAutonomica := euros 5000 } = eurosConCentimos 95 31 := by decide
example : fPorcentual.tieneDerecho { gasto := eurosConCentimos 2500 1, baseImponible := euros 30000, cuotaIntegraAutonomica := euros 5000 } = true := by decide
example : fPorcentual.importe { gasto := eurosConCentimos 2500 1, baseImponible := eurosConCentimos 30000 1, cuotaIntegraAutonomica := euros 5000 } = euros 0 := by decide
example : fPorcentual.tieneDerecho { gasto := eurosConCentimos 2500 1, baseImponible := eurosConCentimos 30000 1, cuotaIntegraAutonomica := euros 5000 } = false := by decide
example : fPorcentual.importe { gasto := eurosConCentimos 2500 1, baseImponible := euros 50000, cuotaIntegraAutonomica := euros 5000, conjunta := true } = eurosConCentimos 95 31 := by decide
example : fPorcentual.tieneDerecho { gasto := eurosConCentimos 2500 1, baseImponible := euros 50000, cuotaIntegraAutonomica := euros 5000, conjunta := true } = true := by decide
example : fPorcentual.importe { gasto := eurosConCentimos 2500 1, baseImponible := eurosConCentimos 50000 1, cuotaIntegraAutonomica := euros 5000, conjunta := true } = euros 0 := by decide
example : fPorcentual.tieneDerecho { gasto := eurosConCentimos 2500 1, baseImponible := eurosConCentimos 50000 1, cuotaIntegraAutonomica := euros 5000, conjunta := true } = false := by decide
example : fPorcentual.importe { gasto := euros 3000, baseImponible := euros 20000, cuotaIntegraAutonomica := eurosConCentimos 1000 3 } = eurosConCentimos 31 25 := by decide
example : fPorcentual.tieneDerecho { gasto := euros 3000, baseImponible := euros 20000, cuotaIntegraAutonomica := eurosConCentimos 1000 3 } = true := by decide
example : fPorcentual.importe { gasto := euros 3000, baseImponible := euros 20000 } = euros 0 := by decide
example : fPorcentual.tieneDerecho { gasto := euros 3000, baseImponible := euros 20000 } = true := by decide
example : fPorcentual.importe { gasto := eurosConCentimos 2501 1, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, compartida := true } = eurosConCentimos 47 67 := by decide
example : fPorcentual.tieneDerecho { gasto := eurosConCentimos 2501 1, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, compartida := true } = true := by decide
example : fPorcentual.importe { gasto := eurosConCentimos 2501 1, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, cotitulares := 2 } = eurosConCentimos 47 67 := by decide
example : fPorcentual.tieneDerecho { gasto := eurosConCentimos 2501 1, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, cotitulares := 2 } = true := by decide
example : fPorcentual.importe { gasto := eurosConCentimos 2501 1, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, cotitulares := 3 } = eurosConCentimos 31 78 := by decide
example : fPorcentual.tieneDerecho { gasto := eurosConCentimos 2501 1, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, cotitulares := 3 } = true := by decide
example : fPorcentual.importe { gasto := eurosConCentimos 2501 1, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, cotitulares := 3, compartida := true } = eurosConCentimos 31 78 := by decide
example : fPorcentual.tieneDerecho { gasto := eurosConCentimos 2501 1, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, cotitulares := 3, compartida := true } = true := by decide
example : fPorcentual.importe { gasto := eurosConCentimos 2501 1, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, requisitos := false } = euros 0 := by decide
example : fPorcentual.tieneDerecho { gasto := eurosConCentimos 2501 1, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, requisitos := false } = false := by decide
example : fFijaBase.importe { hijos := 2, familiaNumerosa := true, unidades := 2 } = euros 0 := by decide
example : fFijaBase.tieneDerecho { hijos := 2, familiaNumerosa := true, unidades := 2 } = false := by decide
example : fFijaBase.importe { hijos := 3, unidades := 3 } = euros 0 := by decide
example : fFijaBase.tieneDerecho { hijos := 3, unidades := 3 } = false := by decide
example : fFijaBase.importe { hijos := 3, familiaNumerosa := true, unidades := 3 } = euros 1000 := by decide
example : fFijaBase.tieneDerecho { hijos := 3, familiaNumerosa := true, unidades := 3 } = true := by decide
example : fFijaBase.importe { hijos := 3, familiaNumerosaEspecial := true, unidades := 3 } = euros 1000 := by decide
example : fFijaBase.tieneDerecho { hijos := 3, familiaNumerosaEspecial := true, unidades := 3 } = true := by decide
example : fFijaBase.importe { hijos := 4, familiaNumerosa := true, unidades := 4 } = euros 1150 := by decide
example : fFijaBase.tieneDerecho { hijos := 4, familiaNumerosa := true, unidades := 4 } = true := by decide
example : fFijaBase.importe { hijos := 3, habitantesMunicipio := 5000, familiaNumerosa := true, unidades := 3 } = euros 1000 := by decide
example : fFijaBase.tieneDerecho { hijos := 3, habitantesMunicipio := 5000, familiaNumerosa := true, unidades := 3 } = true := by decide
example : fFijaBase.importe { hijos := 3, habitantesMunicipio := 4999, familiaNumerosa := true, unidades := 3 } = euros 1200 := by decide
example : fFijaBase.tieneDerecho { hijos := 3, habitantesMunicipio := 4999, familiaNumerosa := true, unidades := 3 } = true := by decide
example : fFijaBase.importe { gradoDiscapacidad := 64, hijos := 3, familiaNumerosa := true, unidades := 3 } = euros 1000 := by decide
example : fFijaBase.tieneDerecho { gradoDiscapacidad := 64, hijos := 3, familiaNumerosa := true, unidades := 3 } = true := by decide
example : fFijaBase.importe { gradoDiscapacidad := 65, hijos := 3, familiaNumerosa := true, unidades := 3 } = euros 2000 := by decide
example : fFijaBase.tieneDerecho { gradoDiscapacidad := 65, hijos := 3, familiaNumerosa := true, unidades := 3 } = true := by decide
example : fFijaBase.importe { gradoDiscapacidad := 65, hijos := 3, habitantesMunicipio := 4999, familiaNumerosa := true, unidades := 3 } = euros 2400 := by decide
example : fFijaBase.tieneDerecho { gradoDiscapacidad := 65, hijos := 3, habitantesMunicipio := 4999, familiaNumerosa := true, unidades := 3 } = true := by decide
example : fFijaBase.importe { gradoDiscapacidad := 65, hijos := 4, habitantesMunicipio := 4999, familiaNumerosa := true, unidades := 4 } = euros 2760 := by decide
example : fFijaBase.tieneDerecho { gradoDiscapacidad := 65, hijos := 4, habitantesMunicipio := 4999, familiaNumerosa := true, unidades := 4 } = true := by decide
example : fFijaBase.importe { hijos := 3, familiaNumerosa := true, unidades := 3, compartida := true } = euros 500 := by decide
example : fFijaBase.tieneDerecho { hijos := 3, familiaNumerosa := true, unidades := 3, compartida := true } = true := by decide
example : fFijaBase.importe { hijos := 3, familiaNumerosa := true, unidades := 3, cotitulares := 3 } = eurosConCentimos 333 33 := by decide
example : fFijaBase.tieneDerecho { hijos := 3, familiaNumerosa := true, unidades := 3, cotitulares := 3 } = true := by decide
example : fFijaBase.importe { hijos := 3, habitantesMunicipio := 4999, familiaNumerosa := true, unidades := 3, cotitulares := 3 } = euros 400 := by decide
example : fFijaBase.tieneDerecho { hijos := 3, habitantesMunicipio := 4999, familiaNumerosa := true, unidades := 3, cotitulares := 3 } = true := by decide
example : fFijaBase.importe { hijos := 4, familiaNumerosa := true, unidades := 4, cotitulares := 3 } = eurosConCentimos 383 33 := by decide
example : fFijaBase.tieneDerecho { hijos := 4, familiaNumerosa := true, unidades := 4, cotitulares := 3 } = true := by decide
example : fFijaBase.importe { hijos := 3, familiaNumerosa := true, unidades := 3, requisitos := false } = euros 0 := by decide
example : fFijaBase.tieneDerecho { hijos := 3, familiaNumerosa := true, unidades := 3, requisitos := false } = false := by decide
example : fEscala.importe { gasto := eurosConCentimos 2333 33, baseImponible := eurosConCentimos 14999 99 } = eurosConCentimos 699 99 := by decide
example : fEscala.tieneDerecho { gasto := eurosConCentimos 2333 33, baseImponible := eurosConCentimos 14999 99 } = true := by decide
example : fEscala.importe { gasto := eurosConCentimos 2333 33, baseImponible := euros 15000 } = eurosConCentimos 466 66 := by decide
example : fEscala.tieneDerecho { gasto := eurosConCentimos 2333 33, baseImponible := euros 15000 } = true := by decide
example : fEscala.importe { gasto := eurosConCentimos 2333 33, baseImponible := eurosConCentimos 15000 1 } = eurosConCentimos 466 66 := by decide
example : fEscala.tieneDerecho { gasto := eurosConCentimos 2333 33, baseImponible := eurosConCentimos 15000 1 } = true := by decide
example : fEscala.importe { gasto := eurosConCentimos 2333 33, baseImponible := eurosConCentimos 24999 99 } = eurosConCentimos 466 66 := by decide
example : fEscala.tieneDerecho { gasto := eurosConCentimos 2333 33, baseImponible := eurosConCentimos 24999 99 } = true := by decide
example : fEscala.importe { gasto := eurosConCentimos 2333 33, baseImponible := euros 25000 } = eurosConCentimos 466 66 := by decide
example : fEscala.tieneDerecho { gasto := eurosConCentimos 2333 33, baseImponible := euros 25000 } = true := by decide
example : fEscala.importe { gasto := eurosConCentimos 2333 33, baseImponible := eurosConCentimos 25000 1 } = eurosConCentimos 233 33 := by decide
example : fEscala.tieneDerecho { gasto := eurosConCentimos 2333 33, baseImponible := eurosConCentimos 25000 1 } = true := by decide
example : fEscala.importe { gasto := eurosConCentimos 5000 1, baseImponible := euros 14000 } = euros 900 := by decide
example : fEscala.tieneDerecho { gasto := eurosConCentimos 5000 1, baseImponible := euros 14000 } = true := by decide
example : fEscala.importe { gasto := eurosConCentimos 3333 33, baseImponible := eurosConCentimos 32999 99 } = eurosConCentimos 333 33 := by decide
example : fEscala.tieneDerecho { gasto := eurosConCentimos 3333 33, baseImponible := eurosConCentimos 32999 99 } = true := by decide
example : fEscala.importe { gasto := eurosConCentimos 3333 33, baseImponible := euros 33000 } = eurosConCentimos 166 66 := by decide
example : fEscala.tieneDerecho { gasto := eurosConCentimos 3333 33, baseImponible := euros 33000 } = true := by decide
example : fEscala.importe { gasto := eurosConCentimos 3333 33, baseImponible := eurosConCentimos 33000 1 } = eurosConCentimos 166 66 := by decide
example : fEscala.tieneDerecho { gasto := eurosConCentimos 3333 33, baseImponible := eurosConCentimos 33000 1 } = true := by decide
example : fEscala.importe { gasto := eurosConCentimos 3333 33, baseImponible := eurosConCentimos 52799 99, conjunta := true } = eurosConCentimos 333 33 := by decide
example : fEscala.tieneDerecho { gasto := eurosConCentimos 3333 33, baseImponible := eurosConCentimos 52799 99, conjunta := true } = true := by decide
example : fEscala.importe { gasto := eurosConCentimos 3333 33, baseImponible := euros 52800, conjunta := true } = eurosConCentimos 166 66 := by decide
example : fEscala.tieneDerecho { gasto := eurosConCentimos 3333 33, baseImponible := euros 52800, conjunta := true } = true := by decide
example : fEscala.importe { familiaNumerosa := true, gasto := eurosConCentimos 3333 33, baseImponible := eurosConCentimos 39599 99 } = eurosConCentimos 333 33 := by decide
example : fEscala.tieneDerecho { familiaNumerosa := true, gasto := eurosConCentimos 3333 33, baseImponible := eurosConCentimos 39599 99 } = true := by decide
example : fEscala.importe { familiaNumerosa := true, gasto := eurosConCentimos 3333 33, baseImponible := euros 39600 } = eurosConCentimos 166 66 := by decide
example : fEscala.tieneDerecho { familiaNumerosa := true, gasto := eurosConCentimos 3333 33, baseImponible := euros 39600 } = true := by decide
example : fEscala.importe { monoparental := true, gasto := eurosConCentimos 3333 33, baseImponible := eurosConCentimos 39599 99 } = eurosConCentimos 333 33 := by decide
example : fEscala.tieneDerecho { monoparental := true, gasto := eurosConCentimos 3333 33, baseImponible := eurosConCentimos 39599 99 } = true := by decide
example : fEscala.importe { familiaNumerosa := true, familiaNumerosaEspecial := true, gasto := eurosConCentimos 3333 33, baseImponible := eurosConCentimos 42899 99 } = eurosConCentimos 333 33 := by decide
example : fEscala.tieneDerecho { familiaNumerosa := true, familiaNumerosaEspecial := true, gasto := eurosConCentimos 3333 33, baseImponible := eurosConCentimos 42899 99 } = true := by decide
example : fEscala.importe { familiaNumerosa := true, familiaNumerosaEspecial := true, gasto := eurosConCentimos 3333 33, baseImponible := euros 42900 } = eurosConCentimos 166 66 := by decide
example : fEscala.tieneDerecho { familiaNumerosa := true, familiaNumerosaEspecial := true, gasto := eurosConCentimos 3333 33, baseImponible := euros 42900 } = true := by decide
example : fEscala.importe { monoparental := true, gasto := eurosConCentimos 3333 33, baseImponible := eurosConCentimos 63359 99, conjunta := true } = eurosConCentimos 333 33 := by decide
example : fEscala.tieneDerecho { monoparental := true, gasto := eurosConCentimos 3333 33, baseImponible := eurosConCentimos 63359 99, conjunta := true } = true := by decide
example : fEscala.importe { monoparental := true, gasto := eurosConCentimos 3333 33, baseImponible := euros 63360, conjunta := true } = eurosConCentimos 166 66 := by decide
example : fEscala.tieneDerecho { monoparental := true, gasto := eurosConCentimos 3333 33, baseImponible := euros 63360, conjunta := true } = true := by decide
example : fEscala.importe { gasto := eurosConCentimos 3333 33, baseImponible := euros 40000, compartida := true } = eurosConCentimos 83 33 := by decide
example : fEscala.tieneDerecho { gasto := eurosConCentimos 3333 33, baseImponible := euros 40000, compartida := true } = true := by decide
example : fEscala.importe { gasto := eurosConCentimos 3333 33, baseImponible := euros 40000, cotitulares := 3 } = eurosConCentimos 55 55 := by decide
example : fEscala.tieneDerecho { gasto := eurosConCentimos 3333 33, baseImponible := euros 40000, cotitulares := 3 } = true := by decide
example : fEscala.importe { gasto := eurosConCentimos 3333 33, baseImponible := euros 40000, requisitos := false } = euros 0 := by decide
example : fEscala.tieneDerecho { gasto := eurosConCentimos 3333 33, baseImponible := euros 40000, requisitos := false } = false := by decide
example : fTramoInclusivo.importe { edad := 35, baseImponible := euros 22000 } = euros 0 := by decide
example : fTramoInclusivo.tieneDerecho { edad := 35, baseImponible := euros 22000 } = false := by decide
example : fTramoInclusivo.importe { edad := 35, baseImponible := eurosConCentimos 22000 1 } = euros 300 := by decide
example : fTramoInclusivo.tieneDerecho { edad := 35, baseImponible := eurosConCentimos 22000 1 } = true := by decide
example : fTramoInclusivo.importe { edad := 35, baseImponible := euros 31000 } = euros 300 := by decide
example : fTramoInclusivo.tieneDerecho { edad := 35, baseImponible := euros 31000 } = true := by decide
example : fTramoInclusivo.importe { edad := 35, baseImponible := eurosConCentimos 31000 1 } = euros 0 := by decide
example : fTramoInclusivo.tieneDerecho { edad := 35, baseImponible := eurosConCentimos 31000 1 } = false := by decide
example : fTramoInclusivo.importe { edad := 36, baseImponible := euros 25000 } = euros 0 := by decide
example : fTramoInclusivo.tieneDerecho { edad := 36, baseImponible := euros 25000 } = false := by decide
example : fTramoInclusivo.importe { edad := 0, baseImponible := euros 25000 } = euros 300 := by decide
example : fTramoInclusivo.tieneDerecho { edad := 0, baseImponible := euros 25000 } = true := by decide
example : fTramoInclusivo.importe { edad := 35, baseImponible := euros 25000, unidades := 2 } = euros 600 := by decide
example : fTramoInclusivo.tieneDerecho { edad := 35, baseImponible := euros 25000, unidades := 2 } = true := by decide
example : fTramoInclusivo.importe { edad := 35, baseImponible := euros 25000, compartida := true } = euros 300 := by decide
example : fTramoInclusivo.tieneDerecho { edad := 35, baseImponible := euros 25000, compartida := true } = true := by decide
example : fTramoInclusivo.importe { edad := 35, baseImponible := euros 25000, cotitulares := 3 } = euros 300 := by decide
example : fTramoInclusivo.tieneDerecho { edad := 35, baseImponible := euros 25000, cotitulares := 3 } = true := by decide
example : fTramoEstricto.importe { edad := 35, baseImponible := euros 10000 } = euros 0 := by decide
example : fTramoEstricto.tieneDerecho { edad := 35, baseImponible := euros 10000 } = false := by decide
example : fTramoEstricto.importe { edad := 35, baseImponible := eurosConCentimos 10000 1 } = eurosConCentimos 333 33 := by decide
example : fTramoEstricto.tieneDerecho { edad := 35, baseImponible := eurosConCentimos 10000 1 } = true := by decide
example : fTramoEstricto.importe { edad := 35, baseImponible := eurosConCentimos 21999 99 } = eurosConCentimos 333 33 := by decide
example : fTramoEstricto.tieneDerecho { edad := 35, baseImponible := eurosConCentimos 21999 99 } = true := by decide
example : fTramoEstricto.importe { edad := 35, baseImponible := euros 22000 } = euros 0 := by decide
example : fTramoEstricto.tieneDerecho { edad := 35, baseImponible := euros 22000 } = false := by decide
example : fTramoEstricto.importe { edad := 36, baseImponible := euros 15000 } = euros 0 := by decide
example : fTramoEstricto.tieneDerecho { edad := 36, baseImponible := euros 15000 } = false := by decide
example : fTramoEstricto.importe { edad := 35, baseImponible := euros 15000, compartida := true } = eurosConCentimos 166 66 := by decide
example : fTramoEstricto.tieneDerecho { edad := 35, baseImponible := euros 15000, compartida := true } = true := by decide
example : fTramoEstricto.importe { edad := 35, baseImponible := euros 15000, cotitulares := 2 } = eurosConCentimos 166 66 := by decide
example : fTramoEstricto.tieneDerecho { edad := 35, baseImponible := euros 15000, cotitulares := 2 } = true := by decide
example : fTramoEstricto.importe { edad := 35, baseImponible := euros 15000, cotitulares := 3 } = eurosConCentimos 111 11 := by decide
example : fTramoEstricto.tieneDerecho { edad := 35, baseImponible := euros 15000, cotitulares := 3 } = true := by decide
example : fTramoEstricto.importe { edad := 35, baseImponible := euros 15000, unidades := 2, cotitulares := 3 } = eurosConCentimos 222 22 := by decide
example : fTramoEstricto.tieneDerecho { edad := 35, baseImponible := euros 15000, unidades := 2, cotitulares := 3 } = true := by decide
example : fTipoMedio.importe { gasto := eurosConCentimos 1234 57, tipoMedioPB := 1733 } = eurosConCentimos 71 31 := by decide
example : fTipoMedio.tieneDerecho { gasto := eurosConCentimos 1234 57, tipoMedioPB := 1733 } = true := by decide
example : fTipoMedio.importe { gasto := eurosConCentimos 1234 57, tipoMedioPB := 1733, compartida := true } = eurosConCentimos 35 65 := by decide
example : fTipoMedio.tieneDerecho { gasto := eurosConCentimos 1234 57, tipoMedioPB := 1733, compartida := true } = true := by decide
example : fTipoMedio.importe { gasto := eurosConCentimos 1234 57, tipoMedioPB := 1733, cotitulares := 3 } = eurosConCentimos 23 77 := by decide
example : fTipoMedio.tieneDerecho { gasto := eurosConCentimos 1234 57, tipoMedioPB := 1733, cotitulares := 3 } = true := by decide
example : fTipoMedio.importe { gasto := euros 5000, tipoMedioPB := 2500 } = euros 150 := by decide
example : fTipoMedio.tieneDerecho { gasto := euros 5000, tipoMedioPB := 2500 } = true := by decide
example : fTipoMedio.importe { gasto := euros 5000, tipoMedioPB := 2500, compartida := true } = euros 75 := by decide
example : fTipoMedio.tieneDerecho { gasto := euros 5000, tipoMedioPB := 2500, compartida := true } = true := by decide
example : fTipoMedio.importe { gasto := euros 5000, tipoMedioPB := 2500, cotitulares := 3 } = euros 50 := by decide
example : fTipoMedio.tieneDerecho { gasto := euros 5000, tipoMedioPB := 2500, cotitulares := 3 } = true := by decide

/-! ## Batería diferencial: `Criterios` en ambos valores -/

example : (fCriterio { lecturaCompleta := true }).importe { hijos := 3, familiaNumerosa := true, unidades := 3 } = euros 1000 := by decide
example : (fCriterio { lecturaCompleta := false }).importe { hijos := 3, familiaNumerosa := true, unidades := 3 } = euros 750 := by decide
example : (fCriterio { lecturaCompleta := true }).importe { hijos := 3, habitantesMunicipio := 3000, familiaNumerosa := true, unidades := 3 } = euros 1200 := by decide
example : (fCriterio { lecturaCompleta := false }).importe { hijos := 3, habitantesMunicipio := 3000, familiaNumerosa := true, unidades := 3 } = euros 750 := by decide
example : (fCriterio { lecturaCompleta := true }).importe { hijos := 3, habitantesMunicipio := 3000, familiaNumerosa := true, unidades := 3, compartida := true } = euros 600 := by decide
example : (fCriterio { lecturaCompleta := false }).importe { hijos := 3, habitantesMunicipio := 3000, familiaNumerosa := true, unidades := 3, compartida := true } = euros 375 := by decide
example : (fCriterio { lecturaCompleta := true }).importe { hijos := 3, habitantesMunicipio := 3000, familiaNumerosa := true, unidades := 3, cotitulares := 3 } = euros 400 := by decide
example : (fCriterio { lecturaCompleta := false }).importe { hijos := 3, habitantesMunicipio := 3000, familiaNumerosa := true, unidades := 3, cotitulares := 3 } = euros 250 := by decide

/-! ## Batería diferencial: `mejorDe` entre variantes excluyentes -/

example : mejorDe [fPorcentual, fFijaBase] { hijos := 3, gasto := euros 2000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3 } = eurosConCentimos 76 25 := by decide
example : mejorDe [fPorcentual, fFijaBase] { hijos := 3, familiaNumerosa := true, gasto := euros 2000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3 } = euros 1000 := by decide
example : mejorDe [fPorcentual, fFijaBase] { hijos := 3, familiaNumerosa := true, gasto := euros 2000, baseImponible := euros 35000, cuotaIntegraAutonomica := euros 5000, unidades := 3, cotitulares := 3 } = eurosConCentimos 333 33 := by decide
example : mejorDe [fPorcentual, fFijaBase] { hijos := 1, gasto := euros 2000, baseImponible := euros 35000, cuotaIntegraAutonomica := euros 5000 } = euros 0 := by decide

end LeyEspanola.Pruebas.DiferencialFichaDeduccion
