import LeyEspanola.Territorial.Fichas.Galicia

/-!
# Pruebas ciegas de las deducciones de Galicia

Casos calculados por un modelo que NO vio las fichas, solo el texto oficial, y en los que su cuenta
coincide con la de la ficha. Los generan `pipeline/ciclo.py` y `pipeline/generar.py`; las
discrepancias no están aquí: se adjudicaron y corrigieron, o están en el informe de revisión.
175 casos.
-/

namespace LeyEspanola.Pruebas.Fichas.Galicia

open LeyEspanola.IRPF
open LeyEspanola.Territorial.FichaDeduccion
open LeyEspanola.Territorial.Fichas.Galicia
open LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA (eurosConCentimos)

-- [Galicia 5.Dos]
example : nacimientoHijoBaseDesde22000.importe { hijos := 1, baseImponible := eurosConCentimos 22000 1, compartida := true } = euros 150 := by decide
-- [Galicia 5.Dos]
example : nacimientoHijoBaseDesde22000.importe { hijos := 1, baseImponible := euros 22000 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoHijoBaseDesde22000.importe { hijos := 2, habitantesMunicipio := 4999, baseImponible := euros 25000, unidades := 2 } = euros 720 := by decide
-- [Galicia 5.Dos]
example : nacimientoHijoBaseDesde22000.importe { gradoDiscapacidad := 33, hijos := 1, baseImponible := eurosConCentimos 22000 1, conjunta := true } = euros 600 := by decide
-- [Galicia 5.Dos]
example : nacimientoHijoBaseHasta22000.importe { hijos := 1, baseImponible := euros 22000, compartida := true } = euros 180 := by decide
-- [Galicia 5.Dos]
example : nacimientoHijoBaseHasta22000.importe { hijos := 1, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoHijoBaseHasta22000.importe { hijos := 1, habitantesMunicipio := 5000, baseImponible := euros 15000 } = euros 360 := by decide
-- [Galicia 5.Dos]
example : nacimientoHijoBaseHasta22000.importe { gradoDiscapacidad := 33, hijos := 1, baseImponible := eurosConCentimos 21999 99 } = euros 720 := by decide
-- [Galicia 5.Dos]
example : partoMultipleBaseDesde22000.importe { hijos := 2, baseImponible := eurosConCentimos 22000 1, unidades := 2, compartida := true } = euros 360 := by decide
-- [Galicia 5.Dos]
example : partoMultipleBaseDesde22000.importe { hijos := 2, baseImponible := euros 22000, unidades := 2 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : partoMultipleBaseDesde22000.importe { hijos := 3, habitantesMunicipio := 3000, baseImponible := euros 30000, unidades := 3 } = euros 1296 := by decide
-- [Galicia 5.Dos]
example : partoMultipleBaseDesde22000.importe { hijos := 2, baseImponible := eurosConCentimos 22000 1, unidades := 2, conjunta := true } = euros 720 := by decide
-- [Galicia 5.Dos]
example : segundoHijoBaseHasta22000.importe { hijos := 2, baseImponible := euros 22000, compartida := true } = euros 600 := by decide
-- [Galicia 5.Dos]
example : segundoHijoBaseHasta22000.importe { hijos := 2, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : segundoHijoBaseHasta22000.importe { gradoDiscapacidad := 33, hijos := 2, habitantesMunicipio := 3000, baseImponible := euros 20000 } = euros 2880 := by decide
-- [Galicia 5.Dos]
example : segundoHijoBaseHasta22000.importe { hijos := 1, baseImponible := euros 21000, unidades := 0, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Dos]
example : tercerHijoSiguientesBaseHasta22000.importe { hijos := 3, baseImponible := euros 22000, compartida := true } = euros 1200 := by decide
-- [Galicia 5.Dos]
example : tercerHijoSiguientesBaseHasta22000.importe { hijos := 3, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : tercerHijoSiguientesBaseHasta22000.importe { hijos := 4, habitantesMunicipio := 3000, baseImponible := euros 18000, unidades := 2 } = euros 5760 := by decide
-- [Galicia 5.Dos]
example : tercerHijoSiguientesBaseHasta22000.importe { hijos := 2, baseImponible := euros 20000, unidades := 0, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Dos]
example : siguientesEjerciciosBaseEntre22000y31000.importe { hijos := 1, baseImponible := eurosConCentimos 22000 1, compartida := true } = euros 150 := by decide
-- [Galicia 5.Dos]
example : siguientesEjerciciosBaseEntre22000y31000.importe { hijos := 1, baseImponible := euros 22000 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : siguientesEjerciciosBaseEntre22000y31000.importe { hijos := 2, habitantesMunicipio := 3000, baseImponible := euros 31000, unidades := 2 } = euros 600 := by decide
-- [Galicia 5.Dos]
example : siguientesEjerciciosBaseEntre22000y31000.importe { hijos := 1, baseImponible := eurosConCentimos 31000 1 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : siguientesEjerciciosBaseHasta22000.importe { hijos := 1, baseImponible := euros 22000, compartida := true } = euros 180 := by decide
-- [Galicia 5.Dos]
example : siguientesEjerciciosBaseHasta22000.importe { hijos := 1, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : siguientesEjerciciosBaseHasta22000.importe { gradoDiscapacidad := 33, hijos := 1, baseImponible := euros 10000 } = euros 720 := by decide
-- [Galicia 5.Dos]
example : siguientesEjerciciosBaseHasta22000.importe { hijos := 1, baseImponible := eurosConCentimos 21999 99, conjunta := true } = euros 360 := by decide
-- [Galicia 5.Dos]
example : siguientesEjerciciosSegundoHijoBaseHasta22000.importe { hijos := 2, baseImponible := euros 22000, compartida := true } = euros 600 := by decide
-- [Galicia 5.Dos]
example : siguientesEjerciciosSegundoHijoBaseHasta22000.importe { hijos := 2, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : siguientesEjerciciosSegundoHijoBaseHasta22000.importe { gradoDiscapacidad := 33, hijos := 2, baseImponible := euros 19000 } = euros 2400 := by decide
-- [Galicia 5.Dos]
example : siguientesEjerciciosSegundoHijoBaseHasta22000.importe { hijos := 1, baseImponible := euros 20000, unidades := 0, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Dos]
example : siguientesEjerciciosTercerHijoSiguientesBaseHasta22000.importe { hijos := 4, baseImponible := euros 22000, unidades := 2, compartida := true } = euros 2400 := by decide
-- [Galicia 5.Dos]
example : siguientesEjerciciosTercerHijoSiguientesBaseHasta22000.importe { hijos := 3, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : siguientesEjerciciosTercerHijoSiguientesBaseHasta22000.importe { hijos := 5, baseImponible := euros 15000, unidades := 3 } = euros 7200 := by decide
-- [Galicia 5.Dos]
example : siguientesEjerciciosTercerHijoSiguientesBaseHasta22000.importe { hijos := 2, baseImponible := euros 18000, unidades := 0, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Tres]
example : familiasConDosDescendientes.importe { hijos := 2 } = euros 250 := by decide
-- [Galicia 5.Tres]
example : familiasConDosDescendientes.importe { hijos := 3, conjunta := true } = euros 250 := by decide
-- [Galicia 5.Tres]
example : familiasConDosDescendientes.importe { gradoDiscapacidad := 65, hijos := 2 } = euros 500 := by decide
-- [Galicia 5.Tres]
example : familiasConDosDescendientes.importe { hijos := 1 } = euros 0 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaHastaDosHijos.importe { hijos := 2, familiaNumerosa := true } = euros 250 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaHastaDosHijos.importe { gradoDiscapacidad := 65, hijos := 2, familiaNumerosa := true } = euros 500 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaHastaDosHijos.importe { gradoDiscapacidad := 64, hijos := 2, familiaNumerosa := true, conjunta := true } = euros 250 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaHastaDosHijos.importe { hijos := 2, familiaNumerosa := true, familiaNumerosaEspecial := true, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaEspecialHastaDosHijos.importe { hijos := 2, familiaNumerosa := true, familiaNumerosaEspecial := true } = euros 400 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaEspecialHastaDosHijos.importe { gradoDiscapacidad := 65, hijos := 2, familiaNumerosa := true, familiaNumerosaEspecial := true } = euros 800 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaEspecialHastaDosHijos.importe { gradoDiscapacidad := 64, hijos := 2, familiaNumerosa := true, familiaNumerosaEspecial := true, conjunta := true } = euros 400 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaEspecialHastaDosHijos.importe { hijos := 2, familiaNumerosa := true, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaRestoDeCasos.importe { hijos := 2, familiaNumerosa := true, unidades := 2 } = euros 0 := by decide
-- [Galicia 5.Cuatro]
example : acogimientoFamiliar.importe { requisitos := false } = euros 0 := by decide
-- [Galicia 5.Cuatro]
example : acogimientoFamiliar.importe { unidades := 3 } = euros 900 := by decide
-- [Galicia 5.Cuatro]
example : acogimientoFamiliar.importe { unidades := 2, conjunta := true } = euros 600 := by decide
-- [Galicia 5.Cuatro]
example : acogimientoFamiliar.importe { unidades := 2, compartida := true } = euros 300 := by decide
-- [Galicia 5.Cinco]
example : cuidadoDeHijosMenoresUnHijo.importe { edad := 3, hijos := 1, gasto := euros 1000, baseImponible := euros 22000 } = euros 300 := by decide
-- [Galicia 5.Cinco]
example : cuidadoDeHijosMenoresUnHijo.importe { edad := 2, hijos := 1, gasto := euros 2000, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Cinco]
example : cuidadoDeHijosMenoresUnHijo.importe { edad := 1, hijos := 1, gasto := euros 2000, baseImponible := euros 31000, conjunta := true } = euros 400 := by decide
-- [Galicia 5.Cinco]
example : cuidadoDeHijosMenoresUnHijo.importe { edad := 2, hijos := 1, gasto := euros 2000, baseImponible := euros 21500, compartida := true } = euros 200 := by decide
-- [Galicia 5.Cinco]
example : cuidadoDeHijosMenoresUnHijo.importe { edad := 4, hijos := 1, gasto := euros 1200, baseImponible := euros 21000 } = euros 0 := by decide
-- [Galicia 5.Cinco]
example : cuidadoDeHijosMenoresDosOMasHijos.importe { edad := 2, hijos := 2, gasto := euros 1500, baseImponible := euros 22000 } = euros 450 := by decide
-- [Galicia 5.Cinco]
example : cuidadoDeHijosMenoresDosOMasHijos.importe { edad := 1, hijos := 3, gasto := euros 2500, baseImponible := euros 20000 } = euros 600 := by decide
-- [Galicia 5.Cinco]
example : cuidadoDeHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 2, gasto := euros 2500, baseImponible := eurosConCentimos 31000 1, conjunta := true } = euros 0 := by decide
-- [Galicia 5.Cinco]
example : cuidadoDeHijosMenoresDosOMasHijos.importe { edad := 2, hijos := 2, gasto := euros 2000, baseImponible := euros 21000, compartida := true } = euros 300 := by decide
-- [Galicia 5.Cinco]
example : cuidadoDeHijosMenoresDosOMasHijos.importe { edad := 2, hijos := 2, gasto := euros 1800, baseImponible := euros 20000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Seis]
example : discapacitadosMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 5000, baseImponible := euros 22000 } = euros 500 := by decide
-- [Galicia 5.Seis]
example : discapacitadosMayores65AyudaTercerasPersonas.importe { edad := 70, gradoDiscapacidad := 80, gasto := euros 5000, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Seis]
example : discapacitadosMayores65AyudaTercerasPersonas.importe { edad := 68, gradoDiscapacidad := 70, hijos := 3, gasto := euros 6500, baseImponible := euros 31000, conjunta := true } = euros 600 := by decide
-- [Galicia 5.Seis]
example : discapacitadosMayores65AyudaTercerasPersonas.importe { edad := 64, gradoDiscapacidad := 80, gasto := euros 4000, baseImponible := euros 15000 } = euros 0 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 2400, baseImponible := euros 22000 } = euros 240 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitual.importe { edad := 30, gasto := euros 3500, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitual.importe { edad := 30, gasto := euros 4500, baseImponible := euros 20000 } = euros 300 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitual.importe { edad := 36, gasto := euros 4000, baseImponible := euros 19000 } = euros 0 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitual.importe { edad := 30, gradoDiscapacidad := 33, gasto := euros 2500, baseImponible := euros 18000 } = euros 500 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitual.importe { edad := 30, gasto := euros 2000, baseImponible := euros 21000, compartida := true } = euros 100 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitual.importe { edad := 34, gasto := euros 2500, baseImponible := euros 21500, conjunta := true } = euros 250 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitual.importe { edad := 30, gasto := euros 4000, baseImponible := euros 20000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 33, hijos := 2, gasto := euros 2000, baseImponible := euros 21000 } = euros 400 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 30, hijos := 1, gasto := euros 3000, baseImponible := euros 20000 } = euros 0 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 35, hijos := 3, gasto := euros 4000, baseImponible := euros 22000 } = euros 600 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 30, hijos := 2, gasto := euros 1500, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 32, gradoDiscapacidad := 33, hijos := 2, gasto := euros 2000, baseImponible := euros 20000 } = euros 800 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 30, hijos := 2, gasto := euros 3000, baseImponible := euros 21000, compartida := true } = euros 300 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 30, hijos := 2, gasto := euros 1500, baseImponible := euros 20000, conjunta := true } = euros 300 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 30, hijos := 2, gasto := euros 3000, baseImponible := euros 20000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Ocho]
example : gastosNuevasTecnologiasHogar.importe { gasto := euros 200, baseImponible := euros 24000, tipoMedioPB := 1550 } = euros 60 := by decide
-- [Galicia 5.Ocho]
example : gastosNuevasTecnologiasHogar.importe { gasto := euros 500, baseImponible := euros 60000, tipoMedioPB := 3000 } = euros 100 := by decide
-- [Galicia 5.Ocho]
example : gastosNuevasTecnologiasHogar.importe { gasto := eurosConCentimos 333 33, baseImponible := euros 30000, tipoMedioPB := 1800 } = eurosConCentimos 99 99 := by decide
-- [Galicia 5.Ocho]
example : gastosNuevasTecnologiasHogar.importe { gasto := euros 450, baseImponible := euros 35000, unidades := 2, tipoMedioPB := 2000, conjunta := true } = euros 100 := by decide
-- [Galicia 5.Ocho]
example : gastosNuevasTecnologiasHogar.importe { gasto := euros 600, baseImponible := euros 28000, tipoMedioPB := 1600, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Nueve]
example : inversionEntidadesNuevasORecienteCreacion.importe { gasto := euros 10000, conjunta := true } = euros 3000 := by decide
-- [Galicia 5.Nueve]
example : inversionEntidadesNuevasORecienteCreacion.importe { gasto := euros 20000 } = euros 6000 := by decide
-- [Galicia 5.Nueve]
example : inversionEntidadesNuevasORecienteCreacion.importe { gasto := eurosConCentimos 20000 4 } = euros 6000 := by decide
-- [Galicia 5.Nueve]
example : inversionEntidadesNuevasORecienteCreacion.importe { gasto := euros 15000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Nueve]
example : inversionEntidadesNuevasORecienteCreacionInnovadoras.importe { gasto := euros 10000 } = euros 1500 := by decide
-- [Galicia 5.Nueve]
example : inversionEntidadesNuevasORecienteCreacionInnovadoras.importe { gasto := euros 60000 } = euros 9000 := by decide
-- [Galicia 5.Nueve]
example : inversionEntidadesNuevasORecienteCreacionInnovadoras.importe { gasto := eurosConCentimos 60000 4, conjunta := true } = euros 9000 := by decide
-- [Galicia 5.Nueve]
example : inversionEntidadesNuevasORecienteCreacionInnovadoras.importe { gasto := euros 40000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Diez]
example : inversionCapitalEntidadesNuevas.importe { gasto := euros 10000, baseImponible := euros 45000 } = euros 3000 := by decide
-- [Galicia 5.Diez]
example : inversionCapitalEntidadesNuevas.importe { gasto := euros 66666, baseImponible := euros 60000 } = eurosConCentimos 19999 80 := by decide
-- [Galicia 5.Diez]
example : inversionCapitalEntidadesNuevas.importe { gasto := euros 66667, baseImponible := euros 90000, conjunta := true } = euros 20000 := by decide
-- [Galicia 5.Diez]
example : inversionCapitalEntidadesNuevas.importe { gasto := euros 50000, baseImponible := euros 55000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Diez]
example : prestamosYGarantiasEntidadesNuevas.importe { gasto := euros 20000, baseImponible := euros 40000 } = euros 6000 := by decide
-- [Galicia 5.Diez]
example : prestamosYGarantiasEntidadesNuevas.importe { gasto := euros 66666, baseImponible := euros 70000 } = eurosConCentimos 19999 80 := by decide
-- [Galicia 5.Diez]
example : prestamosYGarantiasEntidadesNuevas.importe { gasto := euros 70000, baseImponible := euros 95000, conjunta := true } = euros 20000 := by decide
-- [Galicia 5.Diez]
example : prestamosYGarantiasEntidadesNuevas.importe { gasto := euros 40000, baseImponible := euros 50000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Diez]
example : incrementoPymesInnovadoras.importe { gasto := euros 30000, baseImponible := euros 50000 } = euros 4500 := by decide
-- [Galicia 5.Diez]
example : incrementoPymesInnovadoras.importe { gasto := euros 233333, baseImponible := euros 120000 } = eurosConCentimos 34999 95 := by decide
-- [Galicia 5.Diez]
example : incrementoPymesInnovadoras.importe { gasto := euros 233334, baseImponible := euros 200000, conjunta := true } = euros 35000 := by decide
-- [Galicia 5.Diez]
example : incrementoPymesInnovadoras.importe { gasto := euros 100000, baseImponible := euros 80000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Once]
example : inversionAccionesEmpresasEnExpansionMab.importe { gasto := euros 20000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Doce]
example : donacionesInvestigacionDesarrolloInnovacion.importe { gasto := euros 1000, cuotaIntegraAutonomica := euros 12000 } = euros 250 := by decide
-- [Galicia 5.Doce]
example : donacionesInvestigacionDesarrolloInnovacion.importe { gasto := euros 1600, cuotaIntegraAutonomica := euros 4000 } = euros 400 := by decide
-- [Galicia 5.Doce]
example : donacionesInvestigacionDesarrolloInnovacion.importe { gasto := eurosConCentimos 1600 4, cuotaIntegraAutonomica := euros 4000 } = euros 400 := by decide
-- [Galicia 5.Doce]
example : donacionesInvestigacionDesarrolloInnovacion.importe { gasto := euros 5000, cuotaIntegraAutonomica := euros 4000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Trece]
example : instalacionesClimatizacionAguaCalienteRenovables.importe { gasto := euros 5000 } = euros 250 := by decide
-- [Galicia 5.Trece]
example : instalacionesClimatizacionAguaCalienteRenovables.importe { gasto := euros 5600 } = euros 280 := by decide
-- [Galicia 5.Trece]
example : instalacionesClimatizacionAguaCalienteRenovables.importe { gasto := euros 5601 } = euros 280 := by decide
-- [Galicia 5.Trece]
example : instalacionesClimatizacionAguaCalienteRenovables.importe { gasto := euros 4000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Catorce]
example : rehabilitacionCentrosHistoricos.importe { gasto := euros 60000 } = euros 9000 := by decide
-- [Galicia 5.Catorce]
example : rehabilitacionCentrosHistoricos.importe { gasto := eurosConCentimos 60000 1 } = euros 9000 := by decide
-- [Galicia 5.Catorce]
example : rehabilitacionCentrosHistoricos.importe { gasto := euros 80000, conjunta := true } = euros 9000 := by decide
-- [Galicia 5.Catorce]
example : rehabilitacionCentrosHistoricos.importe { gasto := euros 45000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Quince]
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 100000 } = euros 20000 := by decide
-- [Galicia 5.Quince]
example : inversionEmpresasActividadesAgrarias.importe { gasto := eurosConCentimos 100000 5 } = euros 20000 := by decide
-- [Galicia 5.Quince]
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 50000, conjunta := true } = euros 10000 := by decide
-- [Galicia 5.Quince]
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 30000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Dieciséis]
example : subvencionesIncendiosForestalesPeifoga2025.importe { gasto := euros 6000, tipoMedioPB := 1850 } = euros 1110 := by decide
-- [Galicia 5.Dieciséis]
example : subvencionesIncendiosForestalesPeifoga2025.importe { gasto := euros 24000, tipoMedioPB := 2475 } = euros 5940 := by decide
-- [Galicia 5.Dieciséis]
example : subvencionesIncendiosForestalesPeifoga2025.importe { gasto := eurosConCentimos 3450 55, tipoMedioPB := 2135, conjunta := true } = eurosConCentimos 736 69 := by decide
-- [Galicia 5.Dieciséis]
example : subvencionesIncendiosForestalesPeifoga2025.importe { gasto := euros 8000, tipoMedioPB := 1900, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Dieciocho]
example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 9000, baseImponible := euros 42000 } = euros 1350 := by decide
-- [Galicia 5.Dieciocho]
example : obrasMejoraEficienciaEnergetica.importe { gasto := eurosConCentimos 9000 1, baseImponible := euros 42000 } = euros 1350 := by decide
-- [Galicia 5.Dieciocho]
example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 5000, baseImponible := euros 300000, conjunta := true } = euros 750 := by decide
-- [Galicia 5.Dieciocho]
example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 7000, baseImponible := euros 55000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Diecinueve]
example : subvencionesDeportistasAltoNivel.importe { gasto := euros 5000, baseImponible := euros 32000, tipoMedioPB := 1550 } = euros 775 := by decide
-- [Galicia 5.Diecinueve]
example : subvencionesDeportistasAltoNivel.importe { gasto := euros 8000, baseImponible := euros 45000, tipoMedioPB := 2000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Diecinueve]
example : subvencionesDeportistasAltoNivel.importe { gasto := eurosConCentimos 733 33, baseImponible := euros 21000, tipoMedioPB := 1550 } = eurosConCentimos 113 66 := by decide
-- [Galicia 5.Diecinueve]
example : subvencionesDeportistasAltoNivel.importe { gasto := euros 12000, baseImponible := euros 38000, tipoMedioPB := 1875, conjunta := true } = euros 2250 := by decide
-- [Galicia 5.Veinte]
example : adquisicionRehabilitacionViviendaHabitualAldeaModelo.importe { gasto := euros 6000 } = euros 900 := by decide
-- [Galicia 5.Veinte]
example : adquisicionRehabilitacionViviendaHabitualAldeaModelo.importe { gasto := euros 9000 } = euros 1350 := by decide
-- [Galicia 5.Veinte]
example : adquisicionRehabilitacionViviendaHabitualAldeaModelo.importe { gasto := eurosConCentimos 9000 1 } = euros 1350 := by decide
-- [Galicia 5.Veinte]
example : adquisicionRehabilitacionViviendaHabitualAldeaModelo.importe { gasto := euros 25000, conjunta := true } = euros 1350 := by decide
-- [Galicia 5.Veinte]
example : adquisicionRehabilitacionViviendaHabitualAldeaModelo.importe { gasto := euros 7000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veinte]
example : adquisicionRehabilitacionViviendaNoHabitualAldeaModelo.importe { gasto := euros 3000 } = euros 450 := by decide
-- [Galicia 5.Veinte]
example : adquisicionRehabilitacionViviendaNoHabitualAldeaModelo.importe { gasto := euros 4500 } = euros 675 := by decide
-- [Galicia 5.Veinte]
example : adquisicionRehabilitacionViviendaNoHabitualAldeaModelo.importe { gasto := eurosConCentimos 4500 1 } = euros 675 := by decide
-- [Galicia 5.Veinte]
example : adquisicionRehabilitacionViviendaNoHabitualAldeaModelo.importe { gasto := euros 12000, conjunta := true } = euros 675 := by decide
-- [Galicia 5.Veinte]
example : adquisicionRehabilitacionViviendaNoHabitualAldeaModelo.importe { gasto := euros 4000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veintiuno]
example : inversionEntidadesProyectosInteresPublico.importe { gasto := euros 10000 } = euros 2000 := by decide
-- [Galicia 5.Veintiuno]
example : inversionEntidadesProyectosInteresPublico.importe { gasto := eurosConCentimos 10000 1, conjunta := true } = euros 2000 := by decide
-- [Galicia 5.Veintiuno]
example : inversionEntidadesProyectosInteresPublico.importe { gasto := eurosConCentimos 6250 50, baseImponible := euros 48000, tipoMedioPB := 1850 } = eurosConCentimos 1250 10 := by decide
-- [Galicia 5.Veintiuno]
example : inversionEntidadesProyectosInteresPublico.importe { gasto := euros 8000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veintidós]
example : adecuacionInmuebleVacioParaArrendamiento.importe { gasto := euros 3000 } = euros 450 := by decide
-- [Galicia 5.Veintidós]
example : adecuacionInmuebleVacioParaArrendamiento.importe { gasto := eurosConCentimos 3000 1 } = euros 450 := by decide
-- [Galicia 5.Veintidós]
example : adecuacionInmuebleVacioParaArrendamiento.importe { gasto := euros 4500, conjunta := true } = euros 450 := by decide
-- [Galicia 5.Veintidós]
example : adecuacionInmuebleVacioParaArrendamiento.importe { gasto := euros 3000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veintitrés]
example : arrendamientoViviendasVacias.importe {} = euros 500 := by decide
-- [Galicia 5.Veintitrés]
example : arrendamientoViviendasVacias.importe { unidades := 3 } = euros 1500 := by decide
-- [Galicia 5.Veintitrés]
example : arrendamientoViviendasVacias.importe { unidades := 4, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veintitrés]
example : arrendamientoViviendasVacias.importe { unidades := 2, conjunta := true } = euros 1000 := by decide
-- [Galicia 5.Veinticuatro]
example : ayudasSubvencionesElaFenotipos.importe { gasto := euros 6000, baseImponible := euros 32000, tipoMedioPB := 1550 } = euros 930 := by decide
-- [Galicia 5.Veinticuatro]
example : ayudasSubvencionesElaFenotipos.importe { gasto := euros 12500, baseImponible := euros 68000, tipoMedioPB := 2450 } = eurosConCentimos 3062 50 := by decide
-- [Galicia 5.Veinticuatro]
example : ayudasSubvencionesElaFenotipos.importe { gasto := euros 6000, baseImponible := euros 32000, tipoMedioPB := 1550, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veinticuatro]
example : ayudasSubvencionesElaFenotipos.importe { gasto := euros 9000, baseImponible := euros 45000, tipoMedioPB := 1820, conjunta := true } = euros 1638 := by decide
-- [Galicia 5.Veinticuatro]
example : ayudasSubvencionesElaFenotipos.importe { gasto := euros 1500, baseImponible := euros 12000, tipoMedioPB := 900 } = euros 135 := by decide
-- [Galicia 5.Veinticinco]
example : librosDeTextoYMaterialEscolar.importe { hijos := 1, gasto := euros 700, baseImponible := euros 30000 } = euros 105 := by decide
-- [Galicia 5.Veinticinco]
example : librosDeTextoYMaterialEscolar.importe { hijos := 1, gasto := euros 500, baseImponible := eurosConCentimos 30000 1 } = euros 0 := by decide
-- [Galicia 5.Veinticinco]
example : librosDeTextoYMaterialEscolar.importe { hijos := 2, gasto := euros 1600, baseImponible := euros 24000, unidades := 2 } = euros 210 := by decide
-- [Galicia 5.Veinticinco]
example : librosDeTextoYMaterialEscolar.importe { hijos := 1, gasto := euros 900, baseImponible := euros 15000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veinticinco]
example : librosDeTextoYMaterialEscolar.importe { hijos := 1, gasto := euros 800, baseImponible := euros 20000, compartida := true } = eurosConCentimos 52 50 := by decide
-- [Galicia 5.Veinticinco]
example : librosDeTextoYMaterialEscolar.importe { hijos := 2, gasto := euros 1200, baseImponible := euros 28000, unidades := 2, conjunta := true } = euros 180 := by decide
-- [Galicia 5.Veinticinco]
example : librosDeTextoYMaterialEscolar.importe { hijos := 3, gasto := euros 400, baseImponible := euros 21000, unidades := 3 } = euros 60 := by decide
-- [Galicia 5.Veintiséis]
example : ayudasTalidomida.importe { gasto := euros 12000, baseImponible := euros 32000, tipoMedioPB := 1550 } = euros 1860 := by decide
-- [Galicia 5.Veintiséis]
example : ayudasTalidomida.importe { gasto := euros 12000, baseImponible := euros 32000, tipoMedioPB := 1550, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veintiséis]
example : ayudasTalidomida.importe { gasto := euros 25000, baseImponible := euros 41000, cuotaIntegraAutonomica := euros 8200, unidades := 2, tipoMedioPB := 1825, conjunta := true } = eurosConCentimos 4562 50 := by decide
-- [Galicia 5.Veintiséis]
example : ayudasTalidomida.importe { gasto := eurosConCentimos 6750 40, baseImponible := euros 14200, tipoMedioPB := 1135 } = eurosConCentimos 766 17 := by decide

end LeyEspanola.Pruebas.Fichas.Galicia
