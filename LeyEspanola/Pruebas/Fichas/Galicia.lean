import LeyEspanola.Territorial.Fichas.Galicia

/-!
# Pruebas ciegas de las deducciones de Galicia

Casos calculados por un modelo que NO vio las fichas, solo el texto oficial, y en los que su cuenta
coincide con la de la ficha. Los generan `pipeline/ciclo.py` y `pipeline/generar.py`; las
discrepancias no están aquí: se adjudicaron y corrigieron, o están en el informe de revisión.
Los ejemplos numéricos oficiales del Manual de la AEAT están compilados directamente en
`LeyEspanola.Territorial.Fichas.Galicia`.
163 casos.
-/

namespace LeyEspanola.Pruebas.Fichas.Galicia

open LeyEspanola.IRPF
open LeyEspanola.Territorial.FichaDeduccion
open LeyEspanola.Territorial.Fichas.Galicia
open LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA (eurosConCentimos)

-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosRentaAlta.importe { gradoDiscapacidad := 32, hijos := 1, habitantesMunicipio := 5000, baseImponible := eurosConCentimos 22000 1, conjunta := true } = euros 300 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosRentaAlta.importe { hijos := 1, baseImponible := euros 22000 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosRentaAlta.importe { gradoDiscapacidad := 33, hijos := 1, habitantesMunicipio := 3000, baseImponible := euros 25000, compartida := true } = euros 360 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosRentaAlta.importe { baseImponible := euros 25000, unidades := 0, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosPartoMultipleRentaAlta.importe { hijos := 2, baseImponible := eurosConCentimos 22000 1, unidades := 2, conjunta := true } = euros 720 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosPartoMultipleRentaAlta.importe { hijos := 3, habitantesMunicipio := 4999, baseImponible := eurosConCentimos 22000 2, unidades := 3, compartida := true } = euros 648 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosPartoMultipleRentaAlta.importe { hijos := 4, habitantesMunicipio := 1000, baseImponible := euros 50000, unidades := 4 } = euros 1728 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosPartoMultipleRentaAlta.importe { hijos := 1, baseImponible := euros 30000, unidades := 0, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosPrimerHijoRentaBaja.importe { hijos := 1, baseImponible := euros 22000, conjunta := true } = euros 360 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosPrimerHijoRentaBaja.importe { hijos := 1, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosPrimerHijoRentaBaja.importe { gradoDiscapacidad := 33, hijos := 1, habitantesMunicipio := 2000, baseImponible := euros 15000, compartida := true } = euros 432 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosPrimerHijoRentaBaja.importe { hijos := 2, baseImponible := euros 18000, unidades := 0, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosSegundoHijoRentaBaja.importe { hijos := 2, baseImponible := euros 22000, conjunta := true } = euros 1200 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosSegundoHijoRentaBaja.importe { hijos := 2, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosSegundoHijoRentaBaja.importe { gradoDiscapacidad := 40, hijos := 2, habitantesMunicipio := 4500, baseImponible := euros 18000, compartida := true } = euros 1440 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosSegundoHijoRentaBaja.importe { hijos := 3, baseImponible := euros 15000, unidades := 0, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosTercerHijoRentaBaja.importe { hijos := 3, baseImponible := euros 22000, conjunta := true } = euros 2400 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosTercerHijoRentaBaja.importe { hijos := 3, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosTercerHijoRentaBaja.importe { gradoDiscapacidad := 33, hijos := 4, habitantesMunicipio := 1000, baseImponible := euros 10000, compartida := true } = euros 2880 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosTercerHijoRentaBaja.importe { hijos := 2, baseImponible := euros 12000, unidades := 0, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta.importe { hijos := 1, habitantesMunicipio := 3000, baseImponible := eurosConCentimos 22000 1, compartida := true } = euros 180 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta.importe { hijos := 1, baseImponible := euros 31000, conjunta := true } = euros 300 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta.importe { hijos := 1, baseImponible := eurosConCentimos 31000 1 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta.importe { hijos := 1, baseImponible := euros 25000, unidades := 0, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosEjerciciosSiguientesPrimerHijoRentaBaja.importe { hijos := 1, baseImponible := euros 22000, conjunta := true } = euros 360 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosEjerciciosSiguientesPrimerHijoRentaBaja.importe { hijos := 1, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosEjerciciosSiguientesPrimerHijoRentaBaja.importe { gradoDiscapacidad := 33, hijos := 1, habitantesMunicipio := 2000, baseImponible := euros 12000, compartida := true } = euros 432 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosEjerciciosSiguientesPrimerHijoRentaBaja.importe { hijos := 2, baseImponible := euros 15000, unidades := 0, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosEjerciciosSiguientesSegundoHijoRentaBaja.importe { hijos := 2, baseImponible := euros 22000, conjunta := true } = euros 1200 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosEjerciciosSiguientesSegundoHijoRentaBaja.importe { hijos := 2, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosEjerciciosSiguientesSegundoHijoRentaBaja.importe { gradoDiscapacidad := 40, hijos := 2, habitantesMunicipio := 4999, baseImponible := euros 15000, compartida := true } = euros 1440 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosEjerciciosSiguientesSegundoHijoRentaBaja.importe { hijos := 1, baseImponible := euros 15000, unidades := 0, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosEjerciciosSiguientesTercerHijoRentaBaja.importe { hijos := 3, baseImponible := euros 22000, conjunta := true } = euros 2400 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosEjerciciosSiguientesTercerHijoRentaBaja.importe { hijos := 3, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosEjerciciosSiguientesTercerHijoRentaBaja.importe { gradoDiscapacidad := 33, hijos := 4, habitantesMunicipio := 1000, baseImponible := euros 9000, compartida := true } = euros 2880 := by decide
-- [Galicia 5.Dos]
example : nacimientoOAdopcionHijosEjerciciosSiguientesTercerHijoRentaBaja.importe { hijos := 2, baseImponible := euros 12000, unidades := 0, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Tres]
example : familiaConDosDescendientes.importe { hijos := 2 } = euros 250 := by decide
-- [Galicia 5.Tres]
example : familiaConDosDescendientes.importe { hijos := 3 } = euros 250 := by decide
-- [Galicia 5.Tres]
example : familiaConDosDescendientes.importe { gradoDiscapacidad := 65, hijos := 2 } = euros 500 := by decide
-- [Galicia 5.Tres]
example : familiaConDosDescendientes.importe { hijos := 1 } = euros 0 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaHastaDosHijos.importe { hijos := 2, familiaNumerosa := true } = euros 250 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaHastaDosHijos.importe { gradoDiscapacidad := 65, hijos := 2, familiaNumerosa := true } = euros 500 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaHastaDosHijos.importe { hijos := 2 } = euros 0 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaHastaDosHijos.importe { hijos := 2, familiaNumerosa := true, conjunta := true, compartida := true } = euros 125 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaEspecialHastaDosHijos.importe { hijos := 2, familiaNumerosa := true, familiaNumerosaEspecial := true } = euros 400 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaEspecialHastaDosHijos.importe { gradoDiscapacidad := 70, hijos := 2, familiaNumerosa := true, familiaNumerosaEspecial := true } = euros 800 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaEspecialHastaDosHijos.importe { hijos := 2, familiaNumerosa := true } = euros 0 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaEspecialHastaDosHijos.importe { hijos := 2, familiaNumerosa := true, familiaNumerosaEspecial := true, compartida := true } = euros 200 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaRestoCasos.importe { hijos := 3, familiaNumerosa := true, unidades := 3 } = euros 750 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaRestoCasos.importe { gradoDiscapacidad := 65, hijos := 4, familiaNumerosa := true, unidades := 4 } = euros 2000 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaRestoCasos.importe { hijos := 3, familiaNumerosa := true, unidades := 3, conjunta := true, compartida := true } = euros 375 := by decide
-- [Galicia 5.Cuatro]
example : acogimiento.importe {} = euros 300 := by decide
-- [Galicia 5.Cuatro]
example : acogimiento.importe { unidades := 2, conjunta := true } = euros 600 := by decide
-- [Galicia 5.Cuatro]
example : acogimiento.importe { unidades := 2, compartida := true } = euros 300 := by decide
-- [Galicia 5.Cuatro]
example : acogimiento.importe { requisitos := false } = euros 0 := by decide
-- [Galicia 5.Cinco]
example : cuidadoHijosMenores.importe { gasto := euros 2000, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Cinco]
example : cuidadoHijosMenores.importe { gasto := euros 1500, baseImponible := euros 19000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Cinco]
example : cuidadoHijosMenoresDosOMasHijos.importe { hijos := 2, gasto := euros 2500, baseImponible := eurosConCentimos 31000 1, conjunta := true } = euros 0 := by decide
-- [Galicia 5.Cinco]
example : cuidadoHijosMenoresDosOMasHijos.importe { hijos := 2, gasto := euros 2000, baseImponible := euros 18000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Seis]
example : discapacidadMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 3000, baseImponible := euros 22000 } = euros 300 := by decide
-- [Galicia 5.Seis]
example : discapacidadMayores65AyudaTercerasPersonas.importe { edad := 74, gradoDiscapacidad := 80, gasto := euros 5000, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Seis]
example : discapacidadMayores65AyudaTercerasPersonas.importe { edad := 70, gradoDiscapacidad := 90, gasto := euros 7000, baseImponible := euros 31000, conjunta := true } = euros 600 := by decide
-- [Galicia 5.Seis]
example : discapacidadMayores65AyudaTercerasPersonas.importe { edad := 64, gradoDiscapacidad := 90, gasto := euros 4000, baseImponible := euros 15000 } = euros 0 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 3000, baseImponible := euros 22000 } = euros 300 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitual.importe { edad := 36, gasto := euros 4000, baseImponible := euros 15000 } = euros 0 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitual.importe { edad := 30, gasto := euros 5000, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitual.importe { edad := 34, gradoDiscapacidad := 33, gasto := euros 4000, baseImponible := euros 21000, conjunta := true } = euros 600 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 35, hijos := 2, gasto := euros 3000, baseImponible := euros 22000 } = euros 600 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 30, hijos := 1, gasto := euros 3000, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 34, gradoDiscapacidad := 33, hijos := 2, gasto := euros 4000, baseImponible := euros 21000, conjunta := true } = euros 1200 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 34, hijos := 2, gasto := euros 3000, baseImponible := euros 20000, compartida := true } = euros 300 := by decide
-- [Galicia 5.Ocho]
example : nuevasTecnologiasHogares.importe { gasto := euros 120, baseImponible := euros 28000 } = euros 36 := by decide
-- [Galicia 5.Ocho]
example : nuevasTecnologiasHogares.importe { gasto := euros 333, baseImponible := euros 31000 } = eurosConCentimos 99 90 := by decide
-- [Galicia 5.Ocho]
example : nuevasTecnologiasHogares.importe { gasto := eurosConCentimos 333 40, baseImponible := euros 52000, conjunta := true } = euros 100 := by decide
-- [Galicia 5.Ocho]
example : nuevasTecnologiasHogares.importe { gasto := euros 500, baseImponible := euros 30000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Nueve]
example : inversionEntidadesNuevas.importe { gasto := euros 20000 } = euros 6000 := by decide
-- [Galicia 5.Nueve]
example : inversionEntidadesNuevas.importe { gasto := eurosConCentimos 20000 1 } = euros 6000 := by decide
-- [Galicia 5.Nueve]
example : inversionEntidadesNuevas.importe { gasto := euros 25000 } = euros 6000 := by decide
-- [Galicia 5.Nueve]
example : inversionEntidadesNuevas.importe { gasto := euros 15000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Diez]
example : inversionEntidadesNuevasRecienteCreacion.importe { gasto := euros 20000 } = euros 6000 := by decide
-- [Galicia 5.Diez]
example : inversionEntidadesNuevasRecienteCreacion.importe { gasto := euros 67000 } = euros 20000 := by decide
-- [Galicia 5.Diez]
example : inversionEntidadesNuevasRecienteCreacion.importe { gasto := euros 55000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Diez]
example : inversionEntidadesNuevasRecienteCreacion.importe { gasto := euros 40000, conjunta := true } = euros 12000 := by decide
-- [Galicia 5.Diez]
example : inversionEntidadesInnovadoras.importe { gasto := euros 20000 } = euros 3000 := by decide
-- [Galicia 5.Diez]
example : inversionEntidadesInnovadoras.importe { gasto := euros 60000, conjunta := true } = euros 9000 := by decide
-- [Galicia 5.Diez]
example : inversionEntidadesInnovadoras.importe { gasto := euros 240000 } = euros 35000 := by decide
-- [Galicia 5.Diez]
example : inversionEntidadesInnovadoras.importe { gasto := euros 50000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Once]
example : inversionEmpresasEnExpansionMab.importe { gasto := euros 10000 } = euros 375 := by decide
-- [Galicia 5.Once]
example : inversionEmpresasEnExpansionMab.importe { gasto := euros 26640 } = euros 999 := by decide
-- [Galicia 5.Once]
example : inversionEmpresasEnExpansionMab.importe { gasto := euros 26680 } = euros 1000 := by decide
-- [Galicia 5.Once]
example : inversionEmpresasEnExpansionMab.importe { gasto := euros 16000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Doce]
example : donacionesInvestigacionDesarrollo.importe { gasto := euros 1500, cuotaIntegraAutonomica := euros 5000 } = euros 375 := by decide
-- [Galicia 5.Doce]
example : donacionesInvestigacionDesarrollo.importe { gasto := euros 1500, cuotaIntegraAutonomica := euros 3000 } = euros 300 := by decide
-- [Galicia 5.Doce]
example : donacionesInvestigacionDesarrollo.importe { gasto := euros 400, cuotaIntegraAutonomica := euros 1000 } = euros 100 := by decide
-- [Galicia 5.Doce]
example : donacionesInvestigacionDesarrollo.importe { gasto := eurosConCentimos 400 4, cuotaIntegraAutonomica := euros 1000 } = euros 100 := by decide
-- [Galicia 5.Doce]
example : donacionesInvestigacionDesarrollo.importe { gasto := euros 2000, cuotaIntegraAutonomica := euros 20000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Doce]
example : donacionesInvestigacionDesarrollo.importe { gasto := euros 6000, cuotaIntegraAutonomica := euros 40000, conjunta := true } = euros 1500 := by decide
-- [Galicia 5.Trece]
example : instalacionesClimatizacionRenovables.importe { gasto := euros 4000 } = euros 200 := by decide
-- [Galicia 5.Trece]
example : instalacionesClimatizacionRenovables.importe { gasto := euros 5600 } = euros 280 := by decide
-- [Galicia 5.Trece]
example : instalacionesClimatizacionRenovables.importe { gasto := eurosConCentimos 5600 1 } = euros 280 := by decide
-- [Galicia 5.Trece]
example : instalacionesClimatizacionRenovables.importe { gasto := euros 9000 } = euros 280 := by decide
-- [Galicia 5.Trece]
example : instalacionesClimatizacionRenovables.importe { gasto := euros 12000, unidades := 2, conjunta := true } = euros 560 := by decide
-- [Galicia 5.Trece]
example : instalacionesClimatizacionRenovables.importe { gasto := euros 12000, conjunta := true } = euros 280 := by decide
-- [Galicia 5.Trece]
example : instalacionesClimatizacionRenovables.importe { gasto := euros 5000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Catorce]
example : rehabilitacionCentrosHistoricos.importe { gasto := euros 30000, baseImponible := euros 45000 } = euros 4500 := by decide
-- [Galicia 5.Catorce]
example : rehabilitacionCentrosHistoricos.importe { gasto := euros 60000, baseImponible := euros 52000 } = euros 9000 := by decide
-- [Galicia 5.Catorce]
example : rehabilitacionCentrosHistoricos.importe { gasto := eurosConCentimos 60000 1, baseImponible := euros 60000, conjunta := true } = euros 9000 := by decide
-- [Galicia 5.Catorce]
example : rehabilitacionCentrosHistoricos.importe { gasto := euros 55000, baseImponible := euros 48000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Quince]
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 15000, baseImponible := euros 45000 } = euros 3000 := by decide
-- [Galicia 5.Quince]
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 100000, baseImponible := euros 60000 } = euros 20000 := by decide
-- [Galicia 5.Quince]
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 250000, baseImponible := euros 120000, conjunta := true } = euros 20000 := by decide
-- [Galicia 5.Quince]
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 40000, baseImponible := euros 70000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Dieciséis]
example : subvencionesIncendiosForestales.importe { gasto := euros 12000, tipoMedioPB := 1550 } = euros 1860 := by decide
-- [Galicia 5.Dieciséis]
example : subvencionesIncendiosForestales.importe { gasto := eurosConCentimos 3450 50, tipoMedioPB := 1825 } = eurosConCentimos 629 71 := by decide
-- [Galicia 5.Dieciséis]
example : subvencionesIncendiosForestales.importe { gasto := euros 30000, tipoMedioPB := 1940, conjunta := true } = euros 5820 := by decide
-- [Galicia 5.Dieciséis]
example : subvencionesIncendiosForestales.importe { gasto := euros 6000, tipoMedioPB := 1600, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Dieciocho]
example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 9000 } = euros 1350 := by decide
-- [Galicia 5.Dieciocho]
example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 12000 } = euros 1350 := by decide
-- [Galicia 5.Dieciocho]
example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 8000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Dieciocho]
example : obrasMejoraEficienciaEnergeticaCertificadoHonorarios.importe { gasto := euros 150 } = euros 150 := by decide
-- [Galicia 5.Dieciocho]
example : obrasMejoraEficienciaEnergeticaCertificadoHonorarios.importe { gasto := eurosConCentimos 210 50 } = euros 150 := by decide
-- [Galicia 5.Dieciocho]
example : obrasMejoraEficienciaEnergeticaCertificadoHonorarios.importe { gasto := euros 380, unidades := 2 } = euros 300 := by decide
-- [Galicia 5.Dieciocho]
example : obrasMejoraEficienciaEnergeticaCertificadoHonorarios.importe { gasto := euros 120, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Diecinueve]
example : subvencionesDeportistasAltoNivel.importe { gasto := euros 10000, baseImponible := euros 60000, tipoMedioPB := 1550 } = euros 1550 := by decide
-- [Galicia 5.Diecinueve]
example : subvencionesDeportistasAltoNivel.importe { gasto := eurosConCentimos 4500 50, baseImponible := euros 32000, tipoMedioPB := 2235 } = eurosConCentimos 1005 86 := by decide
-- [Galicia 5.Diecinueve]
example : subvencionesDeportistasAltoNivel.importe { gasto := euros 20000, baseImponible := euros 85000, tipoMedioPB := 1800, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Diecinueve]
example : subvencionesDeportistasAltoNivel.importe { gasto := euros 12000, baseImponible := euros 54000, tipoMedioPB := 1975, conjunta := true } = euros 2370 := by decide
-- [Galicia 5.Veinte]
example : aldeasModeloViviendaHabitual.importe { gasto := euros 6000 } = euros 900 := by decide
-- [Galicia 5.Veinte]
example : aldeasModeloViviendaHabitual.importe { gasto := euros 9000 } = euros 1350 := by decide
-- [Galicia 5.Veinte]
example : aldeasModeloViviendaHabitual.importe { gasto := euros 12000, conjunta := true } = euros 1350 := by decide
-- [Galicia 5.Veinte]
example : aldeasModeloViviendaHabitual.importe { gasto := euros 8000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veinte]
example : aldeasModeloOtrasViviendas.importe { gasto := euros 3000 } = euros 450 := by decide
-- [Galicia 5.Veinte]
example : aldeasModeloOtrasViviendas.importe { gasto := euros 4500 } = euros 675 := by decide
-- [Galicia 5.Veinte]
example : aldeasModeloOtrasViviendas.importe { gasto := euros 5000, conjunta := true } = euros 675 := by decide
-- [Galicia 5.Veinte]
example : aldeasModeloOtrasViviendas.importe { gasto := euros 4000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veintiuno]
example : inversionAccionesProyectosInteresPublico.importe { gasto := euros 6000, baseImponible := euros 45000 } = euros 1200 := by decide
-- [Galicia 5.Veintiuno]
example : inversionAccionesProyectosInteresPublico.importe { gasto := euros 10000, baseImponible := euros 320000 } = euros 2000 := by decide
-- [Galicia 5.Veintiuno]
example : inversionAccionesProyectosInteresPublico.importe { gasto := euros 25000, baseImponible := euros 60000 } = euros 2000 := by decide
-- [Galicia 5.Veintiuno]
example : inversionAccionesProyectosInteresPublico.importe { gasto := euros 8000, baseImponible := euros 50000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veintidós]
example : adecuacionInmuebleVacioAlquiler.importe { gasto := euros 9000 } = euros 450 := by decide
-- [Galicia 5.Veintidós]
example : adecuacionInmuebleVacioAlquiler.importe { gasto := eurosConCentimos 3000 1 } = euros 450 := by decide
-- [Galicia 5.Veintidós]
example : adecuacionInmuebleVacioAlquiler.importe { gasto := euros 2400, conjunta := true } = euros 360 := by decide
-- [Galicia 5.Veintidós]
example : adecuacionInmuebleVacioAlquiler.importe { gasto := euros 4500, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veintidós]
example : adecuacionInmuebleVacioAlquilerVariasViviendas.importe { gasto := euros 6000, unidades := 2 } = euros 900 := by decide
-- [Galicia 5.Veintidós]
example : adecuacionInmuebleVacioAlquilerVariasViviendas.importe { gasto := eurosConCentimos 6000 1, unidades := 3 } = euros 900 := by decide
-- [Galicia 5.Veintidós]
example : adecuacionInmuebleVacioAlquilerVariasViviendas.importe { gasto := euros 4500, unidades := 2, conjunta := true } = euros 675 := by decide
-- [Galicia 5.Veintidós]
example : adecuacionInmuebleVacioAlquilerVariasViviendas.importe { gasto := euros 6000, unidades := 3, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veintitrés]
example : arrendamientoViviendasVacias.importe {} = euros 500 := by decide
-- [Galicia 5.Veintitrés]
example : arrendamientoViviendasVacias.importe { requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veintitrés]
example : arrendamientoViviendasVacias.importe { unidades := 2 } = euros 1000 := by decide
-- [Galicia 5.Veintitrés]
example : arrendamientoViviendasVacias.importe { conjunta := true } = euros 500 := by decide
-- [Galicia 5.Veinticuatro]
example : ayudasEsclerosisLateralAmiotrofica.importe { gasto := euros 6000, tipoMedioPB := 1550 } = euros 930 := by decide
-- [Galicia 5.Veinticuatro]
example : ayudasEsclerosisLateralAmiotrofica.importe { gasto := eurosConCentimos 25000 40, tipoMedioPB := 2250 } = eurosConCentimos 5625 9 := by decide
-- [Galicia 5.Veinticuatro]
example : ayudasEsclerosisLateralAmiotrofica.importe { gasto := euros 6000, tipoMedioPB := 1550, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veinticuatro]
example : ayudasEsclerosisLateralAmiotrofica.importe { gasto := euros 9000, tipoMedioPB := 1850, conjunta := true } = euros 1665 := by decide
-- [Galicia 5.Veinticinco]
example : librosDeTextoYMaterialEscolar.importe { hijos := 1, gasto := euros 500, baseImponible := euros 30000 } = euros 75 := by decide
-- [Galicia 5.Veinticinco]
example : librosDeTextoYMaterialEscolar.importe { hijos := 1, gasto := euros 500, baseImponible := eurosConCentimos 30000 1 } = euros 0 := by decide
-- [Galicia 5.Veinticinco]
example : librosDeTextoYMaterialEscolar.importe { hijos := 2, gasto := euros 1000, baseImponible := euros 20000, unidades := 2, conjunta := true } = euros 150 := by decide
-- [Galicia 5.Veinticinco]
example : librosDeTextoYMaterialEscolar.importe { hijos := 1, gasto := euros 900, baseImponible := euros 15000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veintiséis]
example : talidomida.importe { gasto := euros 12000, tipoMedioPB := 1550 } = euros 1860 := by decide
-- [Galicia 5.Veintiséis]
example : talidomida.importe { gasto := eurosConCentimos 45000 50, baseImponible := euros 95000, cuotaIntegraAutonomica := euros 28500, tipoMedioPB := 3020 } = eurosConCentimos 13590 15 := by decide
-- [Galicia 5.Veintiséis]
example : talidomida.importe { gasto := euros 12000, tipoMedioPB := 1550, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veintiséis]
example : talidomida.importe { gasto := euros 21800, tipoMedioPB := 2150, conjunta := true } = euros 4687 := by decide

end LeyEspanola.Pruebas.Fichas.Galicia
