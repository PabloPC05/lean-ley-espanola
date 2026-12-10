import LeyEspanola.Territorial.Fichas.IllesBalears

/-!
# Pruebas ciegas de las deducciones de Illes Balears

Casos calculados por un modelo que NO vio las fichas, solo el texto oficial, y en los que su cuenta
coincide con la de la ficha. Los generan `pipeline/ciclo.py` y `pipeline/generar.py`; las
discrepancias no están aquí: se adjudicaron y corrigieron, o están en el informe de revisión.
184 casos.
-/

namespace LeyEspanola.Pruebas.Fichas.IllesBalears

open LeyEspanola.IRPF
open LeyEspanola.Territorial.FichaDeduccion
open LeyEspanola.Territorial.Fichas.IllesBalears
open LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA (eurosConCentimos)

-- [Illes Balears 3]
example : inversionesMejoraCalidadSostenibilidadVivienda.importe { gasto := euros 12000, baseImponible := euros 33000 } = euros 5000 := by decide
-- [Illes Balears 3]
example : inversionesMejoraCalidadSostenibilidadVivienda.importe { gasto := euros 6000, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 3]
example : inversionesMejoraCalidadSostenibilidadVivienda.importe { gasto := euros 3200, baseImponible := euros 52800, conjunta := true } = euros 1600 := by decide
-- [Illes Balears 3]
example : inversionesMejoraCalidadSostenibilidadVivienda.importe { gasto := euros 9000, baseImponible := euros 25000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitual.importe { edad := 30, gasto := euros 3000, baseImponible := euros 33000 } = euros 450 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitual.importe { edad := 30, gasto := euros 3000, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitual.importe { edad := 30, gasto := euros 4500, baseImponible := euros 52800, conjunta := true } = euros 530 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitual.importe { gasto := euros 3000, baseImponible := euros 20000 } = euros 0 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { gradoDiscapacidad := 40, gasto := euros 3000, baseImponible := euros 33000 } = euros 600 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { gradoDiscapacidad := 33, gasto := euros 3500, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { hijos := 5, familiaNumerosa := true, familiaNumerosaEspecial := true, gasto := euros 4000, baseImponible := euros 68640, conjunta := true } = euros 650 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { gasto := euros 3000, baseImponible := euros 20000 } = euros 0 := by decide
-- [Illes Balears 3ter]
example : subvencionesEmergenciasProteccionCivil.importe { gasto := euros 6000, baseImponible := euros 24000, tipoMedioPB := 1550 } = euros 930 := by decide
-- [Illes Balears 3ter]
example : subvencionesEmergenciasProteccionCivil.importe { gasto := euros 4000, baseImponible := euros 18000, tipoMedioPB := 1550, requisitos := false } = euros 0 := by decide
-- [Illes Balears 3ter]
example : subvencionesEmergenciasProteccionCivil.importe { gasto := euros 9500, baseImponible := euros 46000, tipoMedioPB := 1725, conjunta := true } = eurosConCentimos 1638 75 := by decide
-- [Illes Balears 3ter]
example : subvencionesEmergenciasProteccionCivil.importe { gasto := euros 12000, baseImponible := euros 310000, tipoMedioPB := 2450 } = euros 2940 := by decide
-- [Illes Balears 3quinquies]
example : subvencionesGuerraOrienteMedio.importe { gasto := euros 1500, baseImponible := euros 24000, tipoMedioPB := 1550 } = eurosConCentimos 232 50 := by decide
-- [Illes Balears 3quinquies]
example : subvencionesGuerraOrienteMedio.importe { gasto := euros 3200, baseImponible := euros 61000, tipoMedioPB := 2140 } = eurosConCentimos 684 80 := by decide
-- [Illes Balears 3quinquies]
example : subvencionesGuerraOrienteMedio.importe { gasto := euros 1200, baseImponible := euros 18000, tipoMedioPB := 1420, requisitos := false } = euros 0 := by decide
-- [Illes Balears 3quinquies]
example : subvencionesGuerraOrienteMedio.importe { gasto := euros 250, baseImponible := euros 8000 } = euros 0 := by decide
-- [Illes Balears 3sexties]
example : talidomida.importe { gasto := euros 12000, tipoMedioPB := 1550 } = euros 1860 := by decide
-- [Illes Balears 3sexties]
example : talidomida.importe { gasto := eurosConCentimos 7345 60, tipoMedioPB := 1730, conjunta := true } = eurosConCentimos 1270 78 := by decide
-- [Illes Balears 3sexties]
example : talidomida.importe { gasto := euros 9000, tipoMedioPB := 1550, requisitos := false } = euros 0 := by decide
-- [Illes Balears 3sexties]
example : talidomida.importe { gasto := euros 48000, tipoMedioPB := 2450 } = euros 11760 := by decide
-- [Illes Balears 4]
example : librosDeTexto.importe { hijos := 1, gasto := euros 300, baseImponible := euros 33000 } = euros 220 := by decide
-- [Illes Balears 4]
example : librosDeTexto.importe { hijos := 1, gasto := euros 300, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 4]
example : librosDeTexto.importe { hijos := 3, gasto := euros 800, baseImponible := euros 52800, unidades := 3, conjunta := true } = euros 660 := by decide
-- [Illes Balears 4]
example : librosDeTexto.importe { hijos := 2, gasto := euros 500, baseImponible := euros 30000, unidades := 2, compartida := true } = euros 220 := by decide
-- [Illes Balears 4]
example : librosDeTextoLimiteIncrementado.importe { hijos := 1, gasto := euros 500, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 4]
example : librosDeTextoLimiteIncrementado.importe { edad := 29, hijos := 1, gasto := euros 500, baseImponible := euros 33000 } = euros 350 := by decide
-- [Illes Balears 4]
example : librosDeTextoLimiteIncrementado.importe { hijos := 3, familiaNumerosa := true, gasto := euros 1200, baseImponible := eurosConCentimos 63360 1, unidades := 3, conjunta := true } = euros 0 := by decide
-- [Illes Balears 4]
example : librosDeTextoLimiteIncrementado.importe { hijos := 2, familiaNumerosa := true, familiaNumerosaEspecial := true, gasto := euros 800, baseImponible := euros 42900, unidades := 2 } = euros 700 := by decide
-- [Illes Balears 4bis]
example : aprendizajeExtraescolarIdiomasExtranjeros.importe { gasto := euros 800, baseImponible := euros 33000 } = euros 110 := by decide
-- [Illes Balears 4bis]
example : aprendizajeExtraescolarIdiomasExtranjeros.importe { gasto := euros 800, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 4bis]
example : aprendizajeExtraescolarIdiomasExtranjeros.importe { gasto := euros 1600, baseImponible := euros 52800, unidades := 2, conjunta := true } = euros 220 := by decide
-- [Illes Balears 4bis]
example : aprendizajeExtraescolarIdiomasExtranjeros.importe { gasto := euros 400, baseImponible := euros 30000, compartida := true } = euros 30 := by decide
-- [Illes Balears 4ter]
example : deduccionEstudiosSuperioresFueraDeLaIsla.importe { baseImponible := euros 33000, cuotaIntegraAutonomica := euros 10000 } = euros 1800 := by decide
-- [Illes Balears 4ter]
example : deduccionEstudiosSuperioresFueraDeLaIsla.importe { baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 10000 } = euros 0 := by decide
-- [Illes Balears 4ter]
example : deduccionEstudiosSuperioresFueraDeLaIsla.importe { baseImponible := euros 52800, cuotaIntegraAutonomica := euros 8000, unidades := 3, conjunta := true } = euros 4000 := by decide
-- [Illes Balears 4ter]
example : deduccionEstudiosSuperioresFueraDeLaIsla.importe { baseImponible := euros 25000, cuotaIntegraAutonomica := euros 9000, unidades := 2, compartida := true } = euros 1800 := by decide
-- [Illes Balears 4quater]
example : seguroImpagoRentasArrendamiento.importe { gasto := euros 400, baseImponible := euros 52800 } = euros 300 := by decide
-- [Illes Balears 4quater]
example : seguroImpagoRentasArrendamiento.importe { gasto := euros 600, baseImponible := eurosConCentimos 52800 1 } = euros 0 := by decide
-- [Illes Balears 4quater]
example : seguroImpagoRentasArrendamiento.importe { gasto := euros 1000, baseImponible := euros 84480, conjunta := true } = euros 440 := by decide
-- [Illes Balears 4quater]
example : seguroImpagoRentasArrendamiento.importe { gasto := euros 500, baseImponible := euros 40000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 4quater]
example : gastosPrimerArrendamientoVivienda.importe { gasto := euros 2000, baseImponible := euros 52800 } = euros 1000 := by decide
-- [Illes Balears 4quater]
example : gastosPrimerArrendamientoVivienda.importe { gasto := euros 4000, baseImponible := euros 84480, conjunta := true } = euros 1500 := by decide
-- [Illes Balears 4quater]
example : gastosPrimerArrendamientoVivienda.importe { gasto := euros 3000, baseImponible := eurosConCentimos 52800 1 } = euros 0 := by decide
-- [Illes Balears 4quater]
example : gastosPrimerArrendamientoVivienda.importe { gasto := euros 3600, baseImponible := euros 40000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 4quater]
example : renovacionArrendamientoSinIncrementoRenta.importe { gasto := euros 1000, baseImponible := euros 52800 } = euros 500 := by decide
-- [Illes Balears 4quater]
example : renovacionArrendamientoSinIncrementoRenta.importe { gasto := euros 2000, baseImponible := euros 40000 } = euros 800 := by decide
-- [Illes Balears 4quater]
example : renovacionArrendamientoSinIncrementoRenta.importe { gasto := euros 4500, baseImponible := euros 52800, unidades := 3 } = euros 2000 := by decide
-- [Illes Balears 4quater]
example : renovacionArrendamientoSinIncrementoRenta.importe { gasto := euros 1000, baseImponible := eurosConCentimos 84480 1, conjunta := true } = euros 0 := by decide
-- [Illes Balears 4quinquies]
example : alquilerPorTrasladoTemporalOtraIsla.importe { gasto := euros 2400, baseImponible := euros 33000 } = euros 360 := by decide
-- [Illes Balears 4quinquies]
example : alquilerPorTrasladoTemporalOtraIsla.importe { gasto := euros 2400, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 4quinquies]
example : alquilerPorTrasladoTemporalOtraIsla.importe { gasto := euros 3600, baseImponible := euros 30000 } = euros 440 := by decide
-- [Illes Balears 4quinquies]
example : alquilerPorTrasladoTemporalOtraIsla.importe { gasto := euros 3000, baseImponible := euros 52800, conjunta := true } = euros 440 := by decide
-- [Illes Balears 4sexties]
example : propietarioInmuebleOcupadoIlegalmente.importe { gasto := euros 1500, baseImponible := euros 33000 } = euros 500 := by decide
-- [Illes Balears 4sexties]
example : propietarioInmuebleOcupadoIlegalmente.importe { gasto := euros 1500, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 4sexties]
example : propietarioInmuebleOcupadoIlegalmente.importe { gasto := euros 800, baseImponible := euros 52800, conjunta := true } = euros 320 := by decide
-- [Illes Balears 4sexties]
example : propietarioInmuebleOcupadoIlegalmente.importe { gasto := euros 2000, baseImponible := euros 25000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 5]
example : donacionesInvestigacionDesarrolloCientificoOtecnologico.importe { gasto := euros 1000, cuotaIntegraAutonomica := euros 10000 } = euros 250 := by decide
-- [Illes Balears 5]
example : donacionesInvestigacionDesarrolloCientificoOtecnologico.importe { gasto := euros 600, cuotaIntegraAutonomica := euros 1000, conjunta := true } = euros 150 := by decide
-- [Illes Balears 5]
example : donacionesInvestigacionDesarrolloCientificoOtecnologico.importe { gasto := eurosConCentimos 600 4, cuotaIntegraAutonomica := euros 1000 } = euros 150 := by decide
-- [Illes Balears 5]
example : donacionesInvestigacionDesarrolloCientificoOtecnologico.importe { gasto := euros 2000, cuotaIntegraAutonomica := euros 10000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 5bis]
example : donacionesMecenazgoCultural.importe { gasto := euros 3000, baseImponible := euros 20000 } = euros 450 := by decide
-- [Illes Balears 5bis]
example : donacionesMecenazgoCultural.importe { gasto := euros 5000, baseImponible := euros 33000 } = euros 660 := by decide
-- [Illes Balears 5bis]
example : donacionesMecenazgoCultural.importe { gasto := euros 5000, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 5bis]
example : donacionesMecenazgoCultural.importe { gasto := euros 1000, baseImponible := euros 52800, conjunta := true } = euros 150 := by decide
-- [Illes Balears 5bis]
example : donacionesAdministracionMecenazgoCultural.importe { gasto := euros 2000, baseImponible := euros 40000 } = euros 500 := by decide
-- [Illes Balears 5bis]
example : donacionesAdministracionMecenazgoCultural.importe { gasto := euros 4800, baseImponible := euros 100000 } = euros 1200 := by decide
-- [Illes Balears 5bis]
example : donacionesAdministracionMecenazgoCultural.importe { gasto := euros 10000, baseImponible := euros 200000, conjunta := true } = euros 1200 := by decide
-- [Illes Balears 5bis]
example : donacionesAdministracionMecenazgoCultural.importe { gasto := euros 5000, baseImponible := euros 30000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 5ter]
example : mecenazgoDeportivo.importe { gasto := euros 2000, baseImponible := euros 33000 } = euros 300 := by decide
-- [Illes Balears 5ter]
example : mecenazgoDeportivo.importe { gasto := euros 2000, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 5ter]
example : mecenazgoDeportivo.importe { gasto := euros 10000, baseImponible := euros 52800, conjunta := true } = euros 660 := by decide
-- [Illes Balears 5ter]
example : mecenazgoDeportivo.importe { gasto := euros 5000, baseImponible := euros 20000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 5quater]
example : donacionesFomentoLenguaCatalana.importe { gasto := euros 1000, cuotaIntegraAutonomica := euros 20000 } = euros 150 := by decide
-- [Illes Balears 5quater]
example : donacionesFomentoLenguaCatalana.importe { gasto := euros 20000, cuotaIntegraAutonomica := euros 20000 } = euros 2000 := by decide
-- [Illes Balears 5quater]
example : donacionesFomentoLenguaCatalana.importe { gasto := euros 10000, cuotaIntegraAutonomica := euros 15000 } = euros 1500 := by decide
-- [Illes Balears 5quater]
example : donacionesFomentoLenguaCatalana.importe { gasto := eurosConCentimos 10000 1, cuotaIntegraAutonomica := euros 15000 } = euros 1500 := by decide
-- [Illes Balears 5quater]
example : donacionesFomentoLenguaCatalana.importe { gasto := euros 5000, cuotaIntegraAutonomica := euros 20000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 5quater]
example : donacionesFomentoLenguaCatalana.importe { gasto := euros 3000, cuotaIntegraAutonomica := euros 12000, conjunta := true } = euros 450 := by decide
-- [Illes Balears 5quater]
example : donacionesFomentoLenguaCatalana.importe { gasto := euros 800, cuotaIntegraAutonomica := euros 10000 } = euros 120 := by decide
-- [Illes Balears 5quinquies]
example : donacionesEntidadesSinAnimoDeLucroTercerSector.importe { gasto := euros 100, baseImponible := euros 28000 } = euros 25 := by decide
-- [Illes Balears 5quinquies]
example : donacionesEntidadesSinAnimoDeLucroTercerSector.importe { gasto := euros 165, baseImponible := euros 45000 } = eurosConCentimos 41 25 := by decide
-- [Illes Balears 5quinquies]
example : donacionesEntidadesSinAnimoDeLucroTercerSector.importe { gasto := eurosConCentimos 165 1, baseImponible := euros 52000, conjunta := true } = eurosConCentimos 41 25 := by decide
-- [Illes Balears 5quinquies]
example : donacionesEntidadesSinAnimoDeLucroTercerSector.importe { gasto := euros 1000, baseImponible := euros 70000 } = eurosConCentimos 41 25 := by decide
-- [Illes Balears 5quinquies]
example : donacionesEntidadesSinAnimoDeLucroTercerSector.importe { gasto := euros 200, baseImponible := euros 30000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 5sexties]
example : donacionesUcrania.importe { gasto := euros 200 } = euros 100 := by decide
-- [Illes Balears 5sexties]
example : donacionesUcrania.importe { gasto := euros 300 } = euros 150 := by decide
-- [Illes Balears 5sexties]
example : donacionesUcrania.importe { gasto := eurosConCentimos 300 2, conjunta := true } = euros 150 := by decide
-- [Illes Balears 5sexties]
example : donacionesUcrania.importe { gasto := euros 500, requisitos := false } = euros 0 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaOSensorialDe33A64.importe { gradoDiscapacidad := 33, baseImponible := euros 33000 } = euros 88 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaOSensorialDe33A64.importe { gradoDiscapacidad := 45, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaOSensorialDe33A64.importe { gradoDiscapacidad := 64, baseImponible := euros 20000 } = euros 88 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaOSensorialDe33A64.importe { gradoDiscapacidad := 32, baseImponible := euros 20000 } = euros 0 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaOSensorialDe33A64.importe { gradoDiscapacidad := 40, hijos := 1, baseImponible := euros 52800, unidades := 2, conjunta := true } = euros 176 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaOSensorialDe33A64.importe { gradoDiscapacidad := 55, baseImponible := eurosConCentimos 52800 1, unidades := 2, conjunta := true } = euros 0 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaOSensorialDe33A64.importe { gradoDiscapacidad := 40, hijos := 2, baseImponible := euros 25000 } = euros 88 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaOSensorialDe33A64.importe { gradoDiscapacidad := 50, baseImponible := euros 20000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaOSensorialDesde65.importe { gradoDiscapacidad := 65, baseImponible := euros 33000 } = euros 165 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaOSensorialDesde65.importe { gradoDiscapacidad := 90, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaOSensorialDesde65.importe { gradoDiscapacidad := 64, baseImponible := euros 20000 } = euros 0 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaOSensorialDesde65.importe { gradoDiscapacidad := 70, baseImponible := euros 52800, unidades := 2, conjunta := true } = euros 330 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaOSensorialDesde65.importe { gradoDiscapacidad := 70, baseImponible := eurosConCentimos 52800 1, unidades := 2, conjunta := true } = euros 0 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaOSensorialDesde65.importe { gradoDiscapacidad := 80, baseImponible := euros 25000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 6]
example : minusvaliaPsiquicaDesde33.importe { gradoDiscapacidad := 33, baseImponible := euros 33000 } = euros 165 := by decide
-- [Illes Balears 6]
example : minusvaliaPsiquicaDesde33.importe { gradoDiscapacidad := 33, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 6]
example : minusvaliaPsiquicaDesde33.importe { gradoDiscapacidad := 32, baseImponible := euros 20000 } = euros 0 := by decide
-- [Illes Balears 6]
example : minusvaliaPsiquicaDesde33.importe { gradoDiscapacidad := 65, hijos := 1, baseImponible := euros 52800, unidades := 2, conjunta := true } = euros 330 := by decide
-- [Illes Balears 6]
example : minusvaliaPsiquicaDesde33.importe { gradoDiscapacidad := 65, baseImponible := euros 52801, unidades := 2, conjunta := true } = euros 0 := by decide
-- [Illes Balears 6]
example : minusvaliaPsiquicaDesde33.importe { gradoDiscapacidad := 45, hijos := 2, baseImponible := euros 30000 } = euros 165 := by decide
-- [Illes Balears 6bis]
example : gastosDescendientesMenoresSeisAnios.importe { gasto := euros 2000, baseImponible := euros 33000 } = euros 660 := by decide
-- [Illes Balears 6bis]
example : gastosDescendientesMenoresSeisAnios.importe { gasto := euros 2000, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 6bis]
example : gastosDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := euros 52800, conjunta := true } = euros 400 := by decide
-- [Illes Balears 6bis]
example : gastosDescendientesMenoresSeisAnios.importe { gasto := euros 1800, baseImponible := euros 30000, compartida := true } = euros 330 := by decide
-- [Illes Balears 6bis]
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 33, gasto := euros 2000, baseImponible := euros 33000 } = euros 900 := by decide
-- [Illes Balears 6bis]
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 45, gasto := euros 1800, baseImponible := euros 25000 } = euros 0 := by decide
-- [Illes Balears 6bis]
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { familiaNumerosa := true, familiaNumerosaEspecial := true, gasto := euros 1800, baseImponible := euros 68640, conjunta := true } = euros 900 := by decide
-- [Illes Balears 6bis]
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 34, familiaNumerosa := true, gasto := euros 1900, baseImponible := euros 30000, compartida := true } = euros 450 := by decide
-- [Illes Balears 6ter]
example : primerHijo.importe { hijos := 1, baseImponible := euros 52800 } = euros 900 := by decide
-- [Illes Balears 6ter]
example : primerHijo.importe { hijos := 1, baseImponible := eurosConCentimos 52800 1 } = euros 450 := by decide
-- [Illes Balears 6ter]
example : primerHijo.importe { hijos := 1, baseImponible := euros 40000, compartida := true } = euros 450 := by decide
-- [Illes Balears 6ter]
example : primerHijo.importe { hijos := 1, baseImponible := euros 40000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 6ter]
example : segundoHijo.importe { hijos := 2, monoparental := true, baseImponible := euros 63360 } = euros 1200 := by decide
-- [Illes Balears 6ter]
example : segundoHijo.importe { hijos := 2, monoparental := true, baseImponible := eurosConCentimos 63360 1 } = euros 600 := by decide
-- [Illes Balears 6ter]
example : segundoHijo.importe { hijos := 2, baseImponible := euros 60000 } = euros 600 := by decide
-- [Illes Balears 6ter]
example : segundoHijo.importe { hijos := 2, baseImponible := euros 30000, compartida := true } = euros 600 := by decide
-- [Illes Balears 6ter]
example : tercerHijo.importe { hijos := 3, baseImponible := euros 84480, conjunta := true } = euros 1500 := by decide
-- [Illes Balears 6ter]
example : tercerHijo.importe { hijos := 3, baseImponible := eurosConCentimos 84480 1, conjunta := true } = euros 750 := by decide
-- [Illes Balears 6ter]
example : tercerHijo.importe { hijos := 3, familiaNumerosa := true, baseImponible := euros 63360 } = euros 1500 := by decide
-- [Illes Balears 6ter]
example : tercerHijo.importe { hijos := 3, baseImponible := euros 30000, compartida := true } = euros 750 := by decide
-- [Illes Balears 6ter]
example : cuartoHijoYSiguientes.importe { hijos := 4, baseImponible := eurosConCentimos 52800 1 } = euros 900 := by decide
-- [Illes Balears 6ter]
example : cuartoHijoYSiguientes.importe { hijos := 4, familiaNumerosa := true, baseImponible := euros 101376, conjunta := true } = euros 1800 := by decide
-- [Illes Balears 6ter]
example : cuartoHijoYSiguientes.importe { hijos := 5, baseImponible := euros 50000, unidades := 2, conjunta := true } = euros 3600 := by decide
-- [Illes Balears 6ter]
example : cuartoHijoYSiguientes.importe { hijos := 4, baseImponible := euros 45000, compartida := true } = euros 900 := by decide
-- [Illes Balears 6quater]
example : primerHijoAdoptado.importe { hijos := 1, baseImponible := euros 33000 } = euros 900 := by decide
-- [Illes Balears 6quater]
example : primerHijoAdoptado.importe { hijos := 1, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 6quater]
example : primerHijoAdoptado.importe { hijos := 1, baseImponible := euros 28000, compartida := true } = euros 450 := by decide
-- [Illes Balears 6quater]
example : primerHijoAdoptado.importe { hijos := 1, baseImponible := euros 22000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 6quater]
example : segundoHijoAdoptado.importe { hijos := 2, baseImponible := euros 52800, conjunta := true } = euros 1200 := by decide
-- [Illes Balears 6quater]
example : segundoHijoAdoptado.importe { hijos := 2, baseImponible := eurosConCentimos 52800 1, conjunta := true } = euros 0 := by decide
-- [Illes Balears 6quater]
example : segundoHijoAdoptado.importe { hijos := 2, baseImponible := euros 30000, compartida := true } = euros 600 := by decide
-- [Illes Balears 6quater]
example : segundoHijoAdoptado.importe { hijos := 2, baseImponible := euros 25000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 6quater]
example : tercerHijoAdoptado.importe { hijos := 3, familiaNumerosa := true, baseImponible := euros 39600 } = euros 1500 := by decide
-- [Illes Balears 6quater]
example : tercerHijoAdoptado.importe { hijos := 3, familiaNumerosa := true, baseImponible := eurosConCentimos 39600 1 } = euros 0 := by decide
-- [Illes Balears 6quater]
example : tercerHijoAdoptado.importe { hijos := 3, monoparental := true, baseImponible := euros 38000 } = euros 1500 := by decide
-- [Illes Balears 6quater]
example : tercerHijoAdoptado.importe { hijos := 3, baseImponible := euros 28000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 6quater]
example : cuartoYSiguientesHijosAdoptados.importe { hijos := 5, baseImponible := euros 33000, unidades := 2 } = euros 3600 := by decide
-- [Illes Balears 6quater]
example : cuartoYSiguientesHijosAdoptados.importe { hijos := 4, baseImponible := euros 31000, compartida := true } = euros 900 := by decide
-- [Illes Balears 6quater]
example : cuartoYSiguientesHijosAdoptados.importe { hijos := 4, monoparental := true, baseImponible := euros 63360, conjunta := true } = euros 1800 := by decide
-- [Illes Balears 6quater]
example : cuartoYSiguientesHijosAdoptados.importe { hijos := 4, baseImponible := euros 30000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 6quinquies]
example : gastosAscendientesMayores65ODiscapacidad.importe { edad := 68, gasto := euros 1650, baseImponible := euros 33000 } = euros 660 := by decide
-- [Illes Balears 6quinquies]
example : gastosAscendientesMayores65ODiscapacidad.importe { edad := 58, gasto := euros 2000, baseImponible := euros 25000 } = euros 0 := by decide
-- [Illes Balears 6quinquies]
example : gastosAscendientesMayores65ODiscapacidad.importe { edad := 75, gasto := euros 4000, baseImponible := eurosConCentimos 52800 1, unidades := 2, conjunta := true } = euros 0 := by decide
-- [Illes Balears 6quinquies]
example : gastosAscendientesMayores65ODiscapacidad.importe { gradoDiscapacidad := 40, gasto := euros 1800, baseImponible := euros 30000, compartida := true } = euros 330 := by decide
-- [Illes Balears 6sexties]
example : gastosEsclerosisLateralAmiotrofica.importe { gasto := euros 4200, baseImponible := euros 52800 } = euros 3500 := by decide
-- [Illes Balears 6sexties]
example : gastosEsclerosisLateralAmiotrofica.importe { gasto := euros 2000, baseImponible := eurosConCentimos 52800 1 } = euros 0 := by decide
-- [Illes Balears 6sexties]
example : gastosEsclerosisLateralAmiotrofica.importe { hijos := 2, gasto := euros 5000, baseImponible := euros 84480, conjunta := true } = euros 3500 := by decide
-- [Illes Balears 6sexties]
example : gastosEsclerosisLateralAmiotrofica.importe { gasto := euros 1500, baseImponible := euros 30000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 7]
example : inversionEnAccionesOParticipacionesDeSociedades.importe { gasto := euros 15000 } = euros 4500 := by decide
-- [Illes Balears 7]
example : inversionEnAccionesOParticipacionesDeSociedades.importe { gasto := euros 20000 } = euros 6000 := by decide
-- [Illes Balears 7]
example : inversionEnAccionesOParticipacionesDeSociedades.importe { gasto := eurosConCentimos 20000 1 } = euros 6000 := by decide
-- [Illes Balears 7]
example : inversionEnAccionesOParticipacionesDeSociedades.importe { gasto := euros 40000 } = euros 6000 := by decide
-- [Illes Balears 7]
example : inversionEnAccionesOParticipacionesDeSociedades.importe { gasto := euros 40000, unidades := 2, conjunta := true } = euros 12000 := by decide
-- [Illes Balears 7]
example : inversionEnAccionesOParticipacionesDeSociedades.importe { gasto := euros 30000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 7]
example : inversionEnSociedadesParticipadasPorCentrosDeInvestigacionOUniversidades.importe { gasto := euros 12000 } = euros 6000 := by decide
-- [Illes Balears 7]
example : inversionEnSociedadesParticipadasPorCentrosDeInvestigacionOUniversidades.importe { gasto := euros 24000 } = euros 12000 := by decide
-- [Illes Balears 7]
example : inversionEnSociedadesParticipadasPorCentrosDeInvestigacionOUniversidades.importe { gasto := eurosConCentimos 24000 2 } = euros 12000 := by decide
-- [Illes Balears 7]
example : inversionEnSociedadesParticipadasPorCentrosDeInvestigacionOUniversidades.importe { gasto := euros 30000, conjunta := true } = euros 12000 := by decide
-- [Illes Balears 7]
example : inversionEnSociedadesParticipadasPorCentrosDeInvestigacionOUniversidades.importe { gasto := euros 50000, unidades := 2, conjunta := true } = euros 24000 := by decide
-- [Illes Balears 7]
example : inversionEnSociedadesParticipadasPorCentrosDeInvestigacionOUniversidades.importe { gasto := euros 30000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 7bis]
example : altaCensoEmpresariosProfesionalesRetenedores.importe { baseImponible := euros 33000 } = euros 1000 := by decide
-- [Illes Balears 7bis]
example : altaCensoEmpresariosProfesionalesRetenedores.importe { baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 7bis]
example : altaCensoEmpresariosProfesionalesRetenedores.importe { baseImponible := euros 52800, unidades := 2, conjunta := true } = euros 2000 := by decide
-- [Illes Balears 7bis]
example : altaCensoEmpresariosProfesionalesRetenedores.importe { baseImponible := euros 20000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 7ter]
example : gastosViviendaTransporteInterinsular.importe { gasto := euros 3000, baseImponible := euros 52800, conjunta := true } = euros 1200 := by decide
-- [Illes Balears 7ter]
example : gastosViviendaTransporteInterinsular.importe { gasto := euros 6000, baseImponible := euros 33000 } = euros 2000 := by decide
-- [Illes Balears 7ter]
example : gastosViviendaTransporteInterinsular.importe { gasto := euros 6000, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 7ter]
example : gastosViviendaTransporteInterinsular.importe { gasto := euros 6000, baseImponible := euros 25000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 7ter]
example : gastosViviendaTransporteInterinsularTramoSuperior.importe { gasto := euros 3000, baseImponible := eurosConCentimos 33000 1 } = euros 1000 := by decide
-- [Illes Balears 7ter]
example : gastosViviendaTransporteInterinsularTramoSuperior.importe { gasto := euros 3000, baseImponible := eurosConCentimos 52800 1 } = euros 0 := by decide
-- [Illes Balears 7ter]
example : gastosViviendaTransporteInterinsularTramoSuperior.importe { gasto := euros 2000, baseImponible := euros 84480, conjunta := true } = euros 800 := by decide
-- [Illes Balears 7ter]
example : gastosViviendaTransporteInterinsularTramoSuperior.importe { gasto := euros 5000, baseImponible := euros 40000, requisitos := false } = euros 0 := by decide

end LeyEspanola.Pruebas.Fichas.IllesBalears
