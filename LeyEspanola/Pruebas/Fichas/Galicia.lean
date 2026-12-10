import LeyEspanola.Territorial.Fichas.Galicia

/-!
# Pruebas ciegas de las deducciones de Galicia

Casos calculados por un modelo que NO vio las fichas, solo el texto oficial, y en los que su cuenta
coincide con la de la ficha. Los generan `pipeline/ciclo.py` y `pipeline/generar.py`; las
discrepancias no están aquí: se adjudicaron y corrigieron, o están en el informe de revisión.
167 casos.
-/

namespace LeyEspanola.Pruebas.Fichas.Galicia

open LeyEspanola.IRPF
open LeyEspanola.Territorial.FichaDeduccion
open LeyEspanola.Territorial.Fichas.Galicia
open LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA (eurosConCentimos)

-- [Galicia 5.Dos]
example : nacimiento300RentaAlta.importe { baseImponible := eurosConCentimos 22000 1 } = euros 300 := by decide
-- [Galicia 5.Dos]
example : nacimiento300RentaAlta.importe { baseImponible := euros 22000 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimiento300RentaAlta.importe { baseImponible := euros 30000, compartida := true } = euros 150 := by decide
-- [Galicia 5.Dos]
example : nacimiento300RentaAlta.importe { baseImponible := euros 35000, unidades := 2, conjunta := true } = euros 600 := by decide
-- [Galicia 5.Dos]
example : nacimientoPartoMultiple360.importe { baseImponible := eurosConCentimos 22000 1, unidades := 2 } = euros 720 := by decide
-- [Galicia 5.Dos]
example : nacimientoPartoMultiple360.importe { baseImponible := euros 22000, unidades := 2 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoPartoMultiple360.importe { baseImponible := euros 28000, unidades := 3, conjunta := true } = euros 1080 := by decide
-- [Galicia 5.Dos]
example : nacimientoPartoMultiple360.importe { baseImponible := euros 24000, unidades := 2, compartida := true } = euros 360 := by decide
-- [Galicia 5.Dos]
example : nacimientoPrimerHijo360.importe { baseImponible := euros 22000 } = euros 360 := by decide
-- [Galicia 5.Dos]
example : nacimientoPrimerHijo360.importe { baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoPrimerHijo360.importe { baseImponible := euros 12000, compartida := true } = euros 180 := by decide
-- [Galicia 5.Dos]
example : nacimientoPrimerHijo360.importe { baseImponible := euros 19000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoSegundoHijo1200.importe { baseImponible := euros 22000 } = euros 1200 := by decide
-- [Galicia 5.Dos]
example : nacimientoSegundoHijo1200.importe { baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoSegundoHijo1200.importe { baseImponible := euros 15000, compartida := true } = euros 600 := by decide
-- [Galicia 5.Dos]
example : nacimientoSegundoHijo1200.importe { baseImponible := euros 9000, conjunta := true } = euros 1200 := by decide
-- [Galicia 5.Dos]
example : nacimientoTercerHijoOSiguientes2400.importe { baseImponible := euros 22000 } = euros 2400 := by decide
-- [Galicia 5.Dos]
example : nacimientoTercerHijoOSiguientes2400.importe { baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : nacimientoTercerHijoOSiguientes2400.importe { baseImponible := euros 13000, compartida := true } = euros 1200 := by decide
-- [Galicia 5.Dos]
example : nacimientoTercerHijoOSiguientes2400.importe { baseImponible := euros 18000, unidades := 2, conjunta := true } = euros 4800 := by decide
-- [Galicia 5.Dos]
example : dosEjerciciosSiguientes300.importe { baseImponible := eurosConCentimos 22000 1 } = euros 300 := by decide
-- [Galicia 5.Dos]
example : dosEjerciciosSiguientes300.importe { baseImponible := euros 31000 } = euros 300 := by decide
-- [Galicia 5.Dos]
example : dosEjerciciosSiguientes300.importe { baseImponible := eurosConCentimos 31000 1 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : dosEjerciciosSiguientes300.importe { baseImponible := euros 25000, compartida := true } = euros 150 := by decide
-- [Galicia 5.Dos]
example : dosEjerciciosSiguientesPrimerHijo360.importe { baseImponible := euros 22000 } = euros 360 := by decide
-- [Galicia 5.Dos]
example : dosEjerciciosSiguientesPrimerHijo360.importe { baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : dosEjerciciosSiguientesPrimerHijo360.importe { baseImponible := euros 10000, compartida := true } = euros 180 := by decide
-- [Galicia 5.Dos]
example : dosEjerciciosSiguientesPrimerHijo360.importe { baseImponible := euros 17000, conjunta := true } = euros 360 := by decide
-- [Galicia 5.Dos]
example : dosEjerciciosSiguientesSegundoHijo1200.importe { baseImponible := euros 22000 } = euros 1200 := by decide
-- [Galicia 5.Dos]
example : dosEjerciciosSiguientesSegundoHijo1200.importe { baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : dosEjerciciosSiguientesSegundoHijo1200.importe { baseImponible := euros 8000, compartida := true } = euros 600 := by decide
-- [Galicia 5.Dos]
example : dosEjerciciosSiguientesSegundoHijo1200.importe { baseImponible := euros 14000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Dos]
example : dosEjerciciosSiguientesTercerHijoOSiguientes2400.importe { baseImponible := euros 22000 } = euros 2400 := by decide
-- [Galicia 5.Dos]
example : dosEjerciciosSiguientesTercerHijoOSiguientes2400.importe { baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Dos]
example : dosEjerciciosSiguientesTercerHijoOSiguientes2400.importe { baseImponible := euros 12000, compartida := true } = euros 1200 := by decide
-- [Galicia 5.Dos]
example : dosEjerciciosSiguientesTercerHijoOSiguientes2400.importe { baseImponible := euros 16000, conjunta := true } = euros 2400 := by decide
-- [Galicia 5.Tres]
example : dosDescendientes.importe {} = euros 250 := by decide
-- [Galicia 5.Tres]
example : dosDescendientes.importe { compartida := true } = euros 125 := by decide
-- [Galicia 5.Tres]
example : dosDescendientes.importe { baseImponible := euros 250000, cuotaIntegraAutonomica := euros 120, conjunta := true } = euros 250 := by decide
-- [Galicia 5.Tres]
example : dosDescendientes.importe { requisitos := false } = euros 0 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaHastaDosHijos.importe {} = euros 250 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaHastaDosHijos.importe { compartida := true } = euros 125 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaHastaDosHijos.importe { baseImponible := euros 180000, cuotaIntegraAutonomica := euros 90, conjunta := true } = euros 250 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaHastaDosHijos.importe { requisitos := false } = euros 0 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaCategoriaEspecial.importe {} = euros 400 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaCategoriaEspecial.importe { compartida := true } = euros 200 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaCategoriaEspecial.importe { baseImponible := euros 240000, cuotaIntegraAutonomica := euros 60, conjunta := true } = euros 400 := by decide
-- [Galicia 5.Tres]
example : familiaNumerosaCategoriaEspecial.importe { requisitos := false } = euros 0 := by decide
-- [Galicia 5.Cuatro]
example : acogimiento.importe {} = euros 300 := by decide
-- [Galicia 5.Cuatro]
example : acogimiento.importe { unidades := 4, conjunta := true } = euros 1200 := by decide
-- [Galicia 5.Cuatro]
example : acogimiento.importe { unidades := 2, compartida := true } = euros 300 := by decide
-- [Galicia 5.Cuatro]
example : acogimiento.importe { requisitos := false } = euros 0 := by decide
-- [Galicia 5.Cinco]
example : cuidadoDeHijosMenores.importe { gasto := euros 2000, baseImponible := euros 22000 } = euros 400 := by decide
-- [Galicia 5.Cinco]
example : cuidadoDeHijosMenores.importe { gasto := euros 1500, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Cinco]
example : cuidadoDeHijosMenores.importe { gasto := euros 1000, baseImponible := euros 31000, conjunta := true } = euros 300 := by decide
-- [Galicia 5.Cinco]
example : cuidadoDeHijosMenores.importe { gasto := euros 1200, baseImponible := euros 18000, compartida := true } = euros 180 := by decide
-- [Galicia 5.Cinco]
example : cuidadoDeHijosMenoresDosOMasHijos.importe { gasto := euros 1500, baseImponible := eurosConCentimos 21999 99, unidades := 2 } = euros 450 := by decide
-- [Galicia 5.Cinco]
example : cuidadoDeHijosMenoresDosOMasHijos.importe { gasto := euros 3000, baseImponible := euros 22000, unidades := 3 } = euros 600 := by decide
-- [Galicia 5.Cinco]
example : cuidadoDeHijosMenoresDosOMasHijos.importe { gasto := euros 1800, baseImponible := eurosConCentimos 31000 1, unidades := 2, conjunta := true } = euros 0 := by decide
-- [Galicia 5.Cinco]
example : cuidadoDeHijosMenoresDosOMasHijos.importe { gasto := euros 1400, baseImponible := euros 20000, unidades := 2, compartida := true } = euros 210 := by decide
-- [Galicia 5.Seis]
example : discapacitadosMayoresDeSesentaYCincoConAyudaDeTercerasPersonas.importe { gasto := euros 6500, baseImponible := euros 22000 } = euros 600 := by decide
-- [Galicia 5.Seis]
example : discapacitadosMayoresDeSesentaYCincoConAyudaDeTercerasPersonas.importe { gasto := euros 6500, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Seis]
example : discapacitadosMayoresDeSesentaYCincoConAyudaDeTercerasPersonas.importe { gasto := euros 5999, baseImponible := euros 31000, conjunta := true } = eurosConCentimos 599 90 := by decide
-- [Galicia 5.Seis]
example : discapacitadosMayoresDeSesentaYCincoConAyudaDeTercerasPersonas.importe { gasto := euros 8000, baseImponible := eurosConCentimos 31000 1, conjunta := true } = euros 0 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitual.importe { gasto := euros 2400, baseImponible := euros 18000 } = euros 240 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitual.importe { gasto := euros 5000, baseImponible := euros 22000 } = euros 300 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitual.importe { gasto := euros 3000, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitual.importe { gasto := euros 3200, baseImponible := euros 19000, compartida := true } = euros 150 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitualDosHijos.importe { gasto := euros 2500, baseImponible := euros 20000 } = euros 500 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitualDosHijos.importe { gasto := euros 4000, baseImponible := eurosConCentimos 22000 1 } = euros 0 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitualDosHijos.importe { gasto := euros 4000, baseImponible := euros 21000, compartida := true } = euros 300 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitualDosHijos.importe { gasto := euros 5000, baseImponible := euros 21500, conjunta := true } = euros 600 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitualDiscapacidad.importe { gasto := euros 2000, baseImponible := euros 20000 } = euros 400 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitualDiscapacidad.importe { gasto := euros 4500, baseImponible := euros 21000 } = euros 600 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitualDiscapacidad.importe { gasto := euros 2400, baseImponible := euros 19000, compartida := true } = euros 240 := by decide
-- [Galicia 5.Siete]
example : alquilerViviendaHabitualDiscapacidad.importe { gasto := euros 3000, baseImponible := euros 20000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Ocho]
example : gastosUsoNuevasTecnologiasHogaresGallegos.importe { gasto := euros 330 } = euros 99 := by decide
-- [Galicia 5.Ocho]
example : gastosUsoNuevasTecnologiasHogaresGallegos.importe { gasto := eurosConCentimos 333 34 } = euros 100 := by decide
-- [Galicia 5.Ocho]
example : gastosUsoNuevasTecnologiasHogaresGallegos.importe { gasto := euros 450, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Ocho]
example : gastosUsoNuevasTecnologiasHogaresGallegos.importe { gasto := euros 600, conjunta := true } = euros 100 := by decide
-- [Galicia 5.Nueve]
example : inversionEnEntidadesNuevasORecienteCreacion.importe { gasto := euros 20000 } = euros 6000 := by decide
-- [Galicia 5.Nueve]
example : inversionEnEntidadesNuevasORecienteCreacion.importe { gasto := eurosConCentimos 20000 1 } = euros 6000 := by decide
-- [Galicia 5.Nueve]
example : inversionEnEntidadesNuevasORecienteCreacion.importe { gasto := eurosConCentimos 19999 90, conjunta := true } = eurosConCentimos 5999 97 := by decide
-- [Galicia 5.Nueve]
example : inversionEnEntidadesNuevasORecienteCreacion.importe { gasto := euros 60000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Nueve]
example : inversionEnEntidadesNuevasORecienteCreacionIncremento.importe { gasto := euros 60000 } = euros 9000 := by decide
-- [Galicia 5.Nueve]
example : inversionEnEntidadesNuevasORecienteCreacionIncremento.importe { gasto := eurosConCentimos 60000 1 } = euros 9000 := by decide
-- [Galicia 5.Nueve]
example : inversionEnEntidadesNuevasORecienteCreacionIncremento.importe { gasto := eurosConCentimos 59999 80, conjunta := true } = eurosConCentimos 8999 97 := by decide
-- [Galicia 5.Nueve]
example : inversionEnEntidadesNuevasORecienteCreacionIncremento.importe { gasto := euros 80000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Diez]
example : inversionCapitalEntidadesNuevas.importe { gasto := euros 10000 } = euros 3000 := by decide
-- [Galicia 5.Diez]
example : inversionCapitalEntidadesNuevas.importe { gasto := euros 66000 } = euros 19800 := by decide
-- [Galicia 5.Diez]
example : inversionCapitalEntidadesNuevas.importe { gasto := eurosConCentimos 66666 67 } = euros 20000 := by decide
-- [Galicia 5.Diez]
example : inversionCapitalEntidadesNuevas.importe { gasto := euros 70000, conjunta := true, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Diez]
example : prestamosYGarantiasEntidadesNuevas.importe { gasto := euros 12000 } = euros 3600 := by decide
-- [Galicia 5.Diez]
example : prestamosYGarantiasEntidadesNuevas.importe { gasto := eurosConCentimos 66666 67 } = euros 20000 := by decide
-- [Galicia 5.Diez]
example : prestamosYGarantiasEntidadesNuevas.importe { gasto := euros 100000, conjunta := true } = euros 20000 := by decide
-- [Galicia 5.Diez]
example : prestamosYGarantiasEntidadesNuevas.importe { gasto := euros 30000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Diez]
example : incrementoPorEmpresasInnovadorasYParticipadas.importe { gasto := euros 20000 } = euros 3000 := by decide
-- [Galicia 5.Diez]
example : incrementoPorEmpresasInnovadorasYParticipadas.importe { gasto := euros 233000 } = euros 34950 := by decide
-- [Galicia 5.Diez]
example : incrementoPorEmpresasInnovadorasYParticipadas.importe { gasto := euros 240000, conjunta := true } = euros 35000 := by decide
-- [Galicia 5.Diez]
example : incrementoPorEmpresasInnovadorasYParticipadas.importe { gasto := euros 45000, conjunta := true, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Once]
example : inversionAccionesEmpresasEnExpansionMab.importe { gasto := euros 40000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Doce]
example : donacionesInvestigacionDesarrolloInnovacion.importe { gasto := euros 400, cuotaIntegraAutonomica := euros 30000, conjunta := true } = euros 100 := by decide
-- [Galicia 5.Doce]
example : donacionesInvestigacionDesarrolloInnovacion.importe { gasto := euros 1000, cuotaIntegraAutonomica := euros 2500 } = euros 250 := by decide
-- [Galicia 5.Doce]
example : donacionesInvestigacionDesarrolloInnovacion.importe { gasto := eurosConCentimos 1000 4, cuotaIntegraAutonomica := euros 2500 } = euros 250 := by decide
-- [Galicia 5.Doce]
example : donacionesInvestigacionDesarrolloInnovacion.importe { gasto := euros 5000, cuotaIntegraAutonomica := euros 30000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Trece]
example : climatizacionYACSrenovablesViviendaHabitual.importe { gasto := euros 3200 } = euros 160 := by decide
-- [Galicia 5.Trece]
example : climatizacionYACSrenovablesViviendaHabitual.importe { gasto := eurosConCentimos 5600 20 } = euros 280 := by decide
-- [Galicia 5.Trece]
example : climatizacionYACSrenovablesViviendaHabitual.importe { gasto := euros 2500, conjunta := true } = euros 125 := by decide
-- [Galicia 5.Trece]
example : climatizacionYACSrenovablesViviendaHabitual.importe { gasto := euros 4800, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Catorce]
example : rehabilitacionBienesInmueblesCentrosHistoricos.importe { gasto := euros 12000 } = euros 1800 := by decide
-- [Galicia 5.Catorce]
example : rehabilitacionBienesInmueblesCentrosHistoricos.importe { gasto := euros 60000, conjunta := true } = euros 9000 := by decide
-- [Galicia 5.Catorce]
example : rehabilitacionBienesInmueblesCentrosHistoricos.importe { gasto := eurosConCentimos 60000 10 } = euros 9000 := by decide
-- [Galicia 5.Catorce]
example : rehabilitacionBienesInmueblesCentrosHistoricos.importe { gasto := euros 80000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Quince]
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 40000 } = euros 8000 := by decide
-- [Galicia 5.Quince]
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 100000 } = euros 20000 := by decide
-- [Galicia 5.Quince]
example : inversionEmpresasActividadesAgrarias.importe { gasto := eurosConCentimos 100000 1, conjunta := true } = euros 20000 := by decide
-- [Galicia 5.Quince]
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 150000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Dieciséis]
example : subvencionesIncendiosForestalesPeifoga.importe { gasto := euros 12000, baseImponible := euros 34000, tipoMedioPB := 1850 } = euros 2220 := by decide
-- [Galicia 5.Dieciséis]
example : subvencionesIncendiosForestalesPeifoga.importe { gasto := euros 35000, baseImponible := euros 78000, tipoMedioPB := 2675 } = eurosConCentimos 9362 50 := by decide
-- [Galicia 5.Dieciséis]
example : subvencionesIncendiosForestalesPeifoga.importe { gasto := euros 9000, baseImponible := euros 25000, tipoMedioPB := 1600, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Dieciséis]
example : subvencionesIncendiosForestalesPeifoga.importe { gasto := eurosConCentimos 15250 40, baseImponible := euros 61000, tipoMedioPB := 2335, conjunta := true } = eurosConCentimos 3560 96 := by decide
-- [Galicia 5.Dieciocho]
example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 9000 } = euros 1350 := by decide
-- [Galicia 5.Dieciocho]
example : obrasMejoraEficienciaEnergetica.importe { gasto := eurosConCentimos 9000 1 } = euros 1350 := by decide
-- [Galicia 5.Dieciocho]
example : obrasMejoraEficienciaEnergetica.importe { gasto := eurosConCentimos 18000 1, unidades := 2, conjunta := true } = euros 2700 := by decide
-- [Galicia 5.Dieciocho]
example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 12000, unidades := 2, conjunta := true } = euros 1800 := by decide
-- [Galicia 5.Dieciocho]
example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 18000, unidades := 2, conjunta := true, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Diecinueve]
example : ayudasYSubvencionesDeportistasAltoNivel.importe { gasto := euros 3000, tipoMedioPB := 1550 } = euros 465 := by decide
-- [Galicia 5.Diecinueve]
example : ayudasYSubvencionesDeportistasAltoNivel.importe { gasto := euros 12000, tipoMedioPB := 2235, conjunta := true } = euros 2682 := by decide
-- [Galicia 5.Diecinueve]
example : ayudasYSubvencionesDeportistasAltoNivel.importe { gasto := eurosConCentimos 450 75, tipoMedioPB := 1975 } = eurosConCentimos 89 2 := by decide
-- [Galicia 5.Diecinueve]
example : ayudasYSubvencionesDeportistasAltoNivel.importe { gasto := euros 6000, tipoMedioPB := 2100, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veinte]
example : aldeasModeloViviendaHabitual.importe { gasto := euros 6800, baseImponible := euros 27000 } = euros 1020 := by decide
-- [Galicia 5.Veinte]
example : aldeasModeloViviendaHabitual.importe { gasto := euros 9000 } = euros 1350 := by decide
-- [Galicia 5.Veinte]
example : aldeasModeloViviendaHabitual.importe { gasto := eurosConCentimos 9000 1 } = euros 1350 := by decide
-- [Galicia 5.Veinte]
example : aldeasModeloViviendaHabitual.importe { gasto := euros 14000, conjunta := true } = euros 1350 := by decide
-- [Galicia 5.Veinte]
example : aldeasModeloViviendaHabitual.importe { gasto := euros 8000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veinte]
example : aldeasModeloViviendaNoHabitual.importe { gasto := euros 3200 } = euros 480 := by decide
-- [Galicia 5.Veinte]
example : aldeasModeloViviendaNoHabitual.importe { gasto := euros 4500 } = euros 675 := by decide
-- [Galicia 5.Veinte]
example : aldeasModeloViviendaNoHabitual.importe { gasto := eurosConCentimos 4500 1 } = euros 675 := by decide
-- [Galicia 5.Veinte]
example : aldeasModeloViviendaNoHabitual.importe { gasto := euros 9000, conjunta := true } = euros 675 := by decide
-- [Galicia 5.Veinte]
example : aldeasModeloViviendaNoHabitual.importe { gasto := euros 4200, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veintiuno]
example : inversionAccionesEntidadesProyectosInteresPublico.importe { gasto := euros 10000 } = euros 2000 := by decide
-- [Galicia 5.Veintiuno]
example : inversionAccionesEntidadesProyectosInteresPublico.importe { gasto := euros 16000, unidades := 2 } = euros 3200 := by decide
-- [Galicia 5.Veintiuno]
example : inversionAccionesEntidadesProyectosInteresPublico.importe { gasto := euros 9000, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veintidós]
example : adecuacionInmuebleVacioParaArrendamiento.importe { gasto := euros 3000 } = euros 450 := by decide
-- [Galicia 5.Veintidós]
example : adecuacionInmuebleVacioParaArrendamiento.importe { gasto := eurosConCentimos 3000 1 } = euros 450 := by decide
-- [Galicia 5.Veintidós]
example : adecuacionInmuebleVacioParaArrendamiento.importe { gasto := euros 2400, conjunta := true } = euros 360 := by decide
-- [Galicia 5.Veintidós]
example : adecuacionInmuebleVacioParaArrendamiento.importe { gasto := euros 2900, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veintidós]
example : adecuacionInmuebleVacioVariasViviendas.importe { gasto := euros 6000 } = euros 900 := by decide
-- [Galicia 5.Veintidós]
example : adecuacionInmuebleVacioVariasViviendas.importe { gasto := eurosConCentimos 6000 1 } = euros 900 := by decide
-- [Galicia 5.Veintidós]
example : adecuacionInmuebleVacioVariasViviendas.importe { gasto := euros 4800, conjunta := true } = euros 720 := by decide
-- [Galicia 5.Veintidós]
example : adecuacionInmuebleVacioVariasViviendas.importe { gasto := euros 5400, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veintitrés]
example : arrendamientoViviendasVacias.importe {} = euros 500 := by decide
-- [Galicia 5.Veintitrés]
example : arrendamientoViviendasVacias.importe { unidades := 3 } = euros 1500 := by decide
-- [Galicia 5.Veintitrés]
example : arrendamientoViviendasVacias.importe { unidades := 4, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veintitrés]
example : arrendamientoViviendasVacias.importe { unidades := 2, conjunta := true } = euros 1000 := by decide
-- [Galicia 5.Veinticuatro]
example : subvencionesEsclerosisLateralAmiotrofica.importe { gasto := euros 3000, baseImponible := euros 24000, tipoMedioPB := 1450 } = euros 435 := by decide
-- [Galicia 5.Veinticuatro]
example : subvencionesEsclerosisLateralAmiotrofica.importe { gasto := eurosConCentimos 12500 75, baseImponible := euros 41000, tipoMedioPB := 2135 } = eurosConCentimos 2668 91 := by decide
-- [Galicia 5.Veinticuatro]
example : subvencionesEsclerosisLateralAmiotrofica.importe { gasto := euros 5000, baseImponible := euros 30000, tipoMedioPB := 1800, requisitos := false } = euros 0 := by decide
-- [Galicia 5.Veinticuatro]
example : subvencionesEsclerosisLateralAmiotrofica.importe { gasto := euros 8000, baseImponible := euros 52000, tipoMedioPB := 1975, conjunta := true } = euros 1580 := by decide
-- [Galicia 5.Veinticinco]
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 500, baseImponible := euros 30000 } = euros 75 := by decide
-- [Galicia 5.Veinticinco]
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 500, baseImponible := eurosConCentimos 30000 1 } = euros 0 := by decide
-- [Galicia 5.Veinticinco]
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 2000, baseImponible := euros 24500, unidades := 2 } = euros 210 := by decide
-- [Galicia 5.Veinticinco]
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1200, baseImponible := euros 29500, unidades := 3, conjunta := true } = euros 180 := by decide
-- [Galicia 5.Veintiséis]
example : talidomida.importe { gasto := euros 18000, tipoMedioPB := 1550 } = euros 2790 := by decide
-- [Galicia 5.Veintiséis]
example : talidomida.importe { gasto := eurosConCentimos 9250 50, baseImponible := euros 60000, tipoMedioPB := 2235 } = eurosConCentimos 2067 48 := by decide
-- [Galicia 5.Veintiséis]
example : talidomida.importe { gasto := euros 24000, baseImponible := euros 48000, tipoMedioPB := 2985, conjunta := true } = euros 7164 := by decide
-- [Galicia 5.Veintiséis]
example : talidomida.importe { gasto := euros 12000, tipoMedioPB := 1800, requisitos := false } = euros 0 := by decide

end LeyEspanola.Pruebas.Fichas.Galicia
