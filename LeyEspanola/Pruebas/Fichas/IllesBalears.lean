import LeyEspanola.Territorial.Fichas.IllesBalears

/-!
# Pruebas ciegas de las deducciones de Illes Balears

Casos calculados por un modelo que NO vio las fichas, solo el texto oficial, y en los que su cuenta
coincide con la de la ficha. Los generan `pipeline/ciclo.py` y `pipeline/generar.py`; las
discrepancias no están aquí: se adjudicaron y corrigieron, o están en el informe de revisión.
248 casos.
-/

namespace LeyEspanola.Pruebas.Fichas.IllesBalears

open LeyEspanola.IRPF
open LeyEspanola.Territorial.FichaDeduccion
open LeyEspanola.Territorial.Fichas.IllesBalears
open LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA (eurosConCentimos)

-- [Illes Balears 3]
example : mejoraCalidadSostenibilidadVivienda.importe { gasto := euros 6000, baseImponible := euros 33000 } = euros 3000 := by decide
-- [Illes Balears 3]
example : mejoraCalidadSostenibilidadVivienda.importe { gasto := euros 14000, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 3]
example : mejoraCalidadSostenibilidadVivienda.importe { gasto := euros 12000, baseImponible := euros 52800, conjunta := true } = euros 5000 := by decide
-- [Illes Balears 3]
example : mejoraCalidadSostenibilidadVivienda.importe { gasto := euros 8000, baseImponible := euros 45000, conjunta := true, requisitos := false } = euros 0 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitual.importe { gasto := euros 2000, baseImponible := euros 33000 } = euros 300 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitual.importe { gasto := euros 2000, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitual.importe { gasto := euros 4000, baseImponible := euros 25000 } = euros 530 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitual.importe { gasto := euros 3000, baseImponible := euros 52800, conjunta := true } = euros 450 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitualColectivos.importe { gasto := euros 3000, baseImponible := euros 33000 } = euros 600 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitualColectivos.importe { gasto := euros 3000, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitualColectivos.importe { gasto := euros 3500, baseImponible := euros 28000 } = euros 650 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitualColectivos.importe { gasto := euros 3000, baseImponible := euros 40000, conjunta := true, requisitos := false } = euros 0 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitualFamiliasNumerosasMonoparentales.importe { gasto := euros 2000, baseImponible := euros 39600 } = euros 400 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitualFamiliasNumerosasMonoparentales.importe { gasto := euros 2000, baseImponible := eurosConCentimos 39600 1 } = euros 0 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitualFamiliasNumerosasMonoparentales.importe { gasto := euros 4000, baseImponible := euros 25000 } = euros 650 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitualFamiliasNumerosasMonoparentales.importe { gasto := euros 3200, baseImponible := euros 63360, conjunta := true } = euros 640 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitualFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 2000, baseImponible := euros 42900 } = euros 400 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitualFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 2000, baseImponible := eurosConCentimos 42900 1 } = euros 0 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitualFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 5000, baseImponible := euros 30000 } = euros 650 := by decide
-- [Illes Balears 3bis]
example : arrendamientoViviendaHabitualFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 3100, baseImponible := euros 68640, conjunta := true } = euros 620 := by decide
-- [Illes Balears 3ter]
example : subvencionesEmergenciasProteccionCivil.importe { gasto := euros 3200, baseImponible := euros 28000, tipoMedioPB := 1550 } = euros 496 := by decide
-- [Illes Balears 3ter]
example : subvencionesEmergenciasProteccionCivil.importe { gasto := eurosConCentimos 3333 33, baseImponible := euros 30000, tipoMedioPB := 1500 } = eurosConCentimos 499 99 := by decide
-- [Illes Balears 3ter]
example : subvencionesEmergenciasProteccionCivil.importe { gasto := euros 5000, baseImponible := euros 22000, tipoMedioPB := 2000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 3ter]
example : subvencionesEmergenciasProteccionCivil.importe { gasto := euros 9000, baseImponible := euros 45000, tipoMedioPB := 2150, conjunta := true } = euros 1935 := by decide
-- [Illes Balears 3quinquies]
example : subvencionesGuerraOrienteMedioBaseGeneral.importe { gasto := euros 1500, tipoMedioPB := 1550 } = eurosConCentimos 232 50 := by decide
-- [Illes Balears 3quinquies]
example : subvencionesGuerraOrienteMedioBaseGeneral.importe { gasto := euros 2400, tipoMedioPB := 1875, conjunta := true } = euros 450 := by decide
-- [Illes Balears 3quinquies]
example : subvencionesGuerraOrienteMedioBaseGeneral.importe { gasto := euros 6000, tipoMedioPB := 2000 } = euros 1200 := by decide
-- [Illes Balears 3quinquies]
example : subvencionesGuerraOrienteMedioBaseGeneral.importe { gasto := euros 3000, tipoMedioPB := 1600, requisitos := false } = euros 0 := by decide
-- [Illes Balears 3quinquies]
example : subvencionesGuerraOrienteMedioActividadesEconomicas.importe { gasto := euros 2000, tipoMedioPB := 1550 } = euros 310 := by decide
-- [Illes Balears 3quinquies]
example : subvencionesGuerraOrienteMedioActividadesEconomicas.importe { gasto := euros 4500, tipoMedioPB := 2100 } = euros 945 := by decide
-- [Illes Balears 3quinquies]
example : subvencionesGuerraOrienteMedioActividadesEconomicas.importe { gasto := euros 1800, tipoMedioPB := 1250, conjunta := true } = euros 225 := by decide
-- [Illes Balears 3quinquies]
example : subvencionesGuerraOrienteMedioActividadesEconomicas.importe { gasto := euros 7000, tipoMedioPB := 1700, requisitos := false } = euros 0 := by decide
-- [Illes Balears 3sexties]
example : ayudaTalidomida.importe { gasto := euros 12000, tipoMedioPB := 1550 } = euros 1860 := by decide
-- [Illes Balears 3sexties]
example : ayudaTalidomida.importe { gasto := euros 20000, tipoMedioPB := 1800, conjunta := true } = euros 3600 := by decide
-- [Illes Balears 3sexties]
example : ayudaTalidomida.importe { gasto := euros 9500, tipoMedioPB := 1875 } = eurosConCentimos 1781 25 := by decide
-- [Illes Balears 3sexties]
example : ayudaTalidomida.importe { gasto := euros 30000, tipoMedioPB := 2200, conjunta := true, requisitos := false } = euros 0 := by decide
-- [Illes Balears 4]
example : gastosLibrosTexto.importe { gasto := euros 300, baseImponible := euros 33000 } = euros 220 := by decide
-- [Illes Balears 4]
example : gastosLibrosTexto.importe { gasto := euros 300, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 4]
example : gastosLibrosTexto.importe { gasto := euros 500, baseImponible := euros 30000, unidades := 3, compartida := true } = euros 250 := by decide
-- [Illes Balears 4]
example : gastosLibrosTexto.importe { gasto := euros 600, baseImponible := euros 52800, unidades := 2, conjunta := true } = euros 440 := by decide
-- [Illes Balears 4]
example : gastosLibrosTextoLimiteReforzado.importe { gasto := euros 400, baseImponible := euros 33000 } = euros 350 := by decide
-- [Illes Balears 4]
example : gastosLibrosTextoLimiteReforzado.importe { gasto := euros 800, baseImponible := eurosConCentimos 52800 1, unidades := 2, conjunta := true } = euros 0 := by decide
-- [Illes Balears 4]
example : gastosLibrosTextoLimiteReforzado.importe { gasto := euros 500, baseImponible := euros 25000, unidades := 2, compartida := true } = euros 250 := by decide
-- [Illes Balears 4]
example : gastosLibrosTextoLimiteReforzado.importe { gasto := euros 700, baseImponible := euros 20000, unidades := 2, requisitos := false } = euros 0 := by decide
-- [Illes Balears 4]
example : gastosLibrosTextoFamiliasNumerosasMonoparentales.importe { gasto := euros 1200, baseImponible := euros 39600, unidades := 3 } = euros 1050 := by decide
-- [Illes Balears 4]
example : gastosLibrosTextoFamiliasNumerosasMonoparentales.importe { gasto := euros 600, baseImponible := eurosConCentimos 39600 1, unidades := 2 } = euros 0 := by decide
-- [Illes Balears 4]
example : gastosLibrosTextoFamiliasNumerosasMonoparentales.importe { gasto := euros 400, baseImponible := euros 63360, unidades := 2, conjunta := true } = euros 400 := by decide
-- [Illes Balears 4]
example : gastosLibrosTextoFamiliasNumerosasMonoparentales.importe { gasto := euros 900, baseImponible := euros 30000, unidades := 3, compartida := true } = euros 450 := by decide
-- [Illes Balears 4]
example : gastosLibrosTextoFamiliasNumerosasCategoriaEspecial.importe { gasto := euros 2000, baseImponible := euros 42900, unidades := 4 } = euros 1400 := by decide
-- [Illes Balears 4]
example : gastosLibrosTextoFamiliasNumerosasCategoriaEspecial.importe { gasto := euros 500, baseImponible := eurosConCentimos 42900 1 } = euros 0 := by decide
-- [Illes Balears 4]
example : gastosLibrosTextoFamiliasNumerosasCategoriaEspecial.importe { gasto := euros 900, baseImponible := euros 68640, unidades := 3, conjunta := true } = euros 900 := by decide
-- [Illes Balears 4]
example : gastosLibrosTextoFamiliasNumerosasCategoriaEspecial.importe { gasto := euros 1000, baseImponible := euros 35000, unidades := 2, compartida := true } = euros 350 := by decide
-- [Illes Balears 4bis]
example : aprendizajeExtraescolarIdiomas.importe { gasto := euros 500, baseImponible := euros 33000 } = euros 75 := by decide
-- [Illes Balears 4bis]
example : aprendizajeExtraescolarIdiomas.importe { gasto := euros 500, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 4bis]
example : aprendizajeExtraescolarIdiomas.importe { gasto := euros 3000, baseImponible := euros 52800, unidades := 3, conjunta := true } = euros 330 := by decide
-- [Illes Balears 4bis]
example : aprendizajeExtraescolarIdiomas.importe { gasto := euros 1000, baseImponible := euros 30000, unidades := 2, compartida := true } = euros 75 := by decide
-- [Illes Balears 4ter]
example : descendientesEstudiosSuperioresFueraDeLaIsla.importe { baseImponible := euros 33000, cuotaIntegraAutonomica := euros 10000, unidades := 2 } = euros 3600 := by decide
-- [Illes Balears 4ter]
example : descendientesEstudiosSuperioresFueraDeLaIsla.importe { baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 20000, unidades := 2, conjunta := true } = euros 0 := by decide
-- [Illes Balears 4ter]
example : descendientesEstudiosSuperioresFueraDeLaIsla.importe { baseImponible := euros 22000, cuotaIntegraAutonomica := euros 3000 } = euros 1500 := by decide
-- [Illes Balears 4ter]
example : descendientesEstudiosSuperioresFueraDeLaIsla.importe { baseImponible := euros 25000, cuotaIntegraAutonomica := euros 6000, compartida := true } = euros 900 := by decide
-- [Illes Balears 4quater]
example : seguroImpagoRentasArrendamiento.importe { gasto := euros 400, baseImponible := euros 30000 } = euros 300 := by decide
-- [Illes Balears 4quater]
example : seguroImpagoRentasArrendamiento.importe { gasto := euros 700, baseImponible := euros 45000 } = euros 440 := by decide
-- [Illes Balears 4quater]
example : seguroImpagoRentasArrendamiento.importe { gasto := euros 400, baseImponible := eurosConCentimos 52800 1 } = euros 0 := by decide
-- [Illes Balears 4quater]
example : seguroImpagoRentasArrendamiento.importe { gasto := euros 500, baseImponible := euros 84480, conjunta := true } = euros 375 := by decide
-- [Illes Balears 4quater]
example : seguroDanosConservacionViviendaArrendada.importe { gasto := euros 2000, baseImponible := euros 45000 } = euros 1000 := by decide
-- [Illes Balears 4quater]
example : seguroDanosConservacionViviendaArrendada.importe { gasto := euros 3600, baseImponible := euros 52800 } = euros 1500 := by decide
-- [Illes Balears 4quater]
example : seguroDanosConservacionViviendaArrendada.importe { gasto := euros 4000, baseImponible := euros 84480, conjunta := true } = euros 1500 := by decide
-- [Illes Balears 4quater]
example : seguroDanosConservacionViviendaArrendada.importe { gasto := euros 4000, baseImponible := eurosConCentimos 84480 1, conjunta := true } = euros 0 := by decide
-- [Illes Balears 4quater]
example : seguroDanosConservacionArrendamientoAdministracion.importe { gasto := euros 3000, baseImponible := euros 40000 } = euros 1500 := by decide
-- [Illes Balears 4quater]
example : seguroDanosConservacionArrendamientoAdministracion.importe { gasto := euros 4000, baseImponible := euros 45000 } = euros 1800 := by decide
-- [Illes Balears 4quater]
example : seguroDanosConservacionArrendamientoAdministracion.importe { gasto := euros 3600, baseImponible := euros 52800 } = euros 1800 := by decide
-- [Illes Balears 4quater]
example : seguroDanosConservacionArrendamientoAdministracion.importe { gasto := euros 3600, baseImponible := euros 84481, conjunta := true } = euros 0 := by decide
-- [Illes Balears 4quater]
example : renovacionArrendamientoVivienda.importe { gasto := euros 1000, baseImponible := euros 84480, conjunta := true } = euros 500 := by decide
-- [Illes Balears 4quater]
example : renovacionArrendamientoVivienda.importe { gasto := euros 2000, baseImponible := euros 52800 } = euros 800 := by decide
-- [Illes Balears 4quater]
example : renovacionArrendamientoVivienda.importe { gasto := euros 4000, baseImponible := euros 45000, unidades := 2 } = euros 1600 := by decide
-- [Illes Balears 4quater]
example : renovacionArrendamientoVivienda.importe { gasto := euros 9000, baseImponible := euros 45000, unidades := 3 } = euros 2000 := by decide
-- [Illes Balears 4quinquies]
example : alquilerPorTrasladoTemporalDeIslaDeResidencia.importe { gasto := euros 2000, baseImponible := euros 33000 } = euros 300 := by decide
-- [Illes Balears 4quinquies]
example : alquilerPorTrasladoTemporalDeIslaDeResidencia.importe { gasto := euros 2000, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 4quinquies]
example : alquilerPorTrasladoTemporalDeIslaDeResidencia.importe { gasto := euros 5000, baseImponible := euros 20000 } = euros 440 := by decide
-- [Illes Balears 4quinquies]
example : alquilerPorTrasladoTemporalDeIslaDeResidencia.importe { gasto := euros 4000, baseImponible := euros 52800, unidades := 2, conjunta := true } = euros 600 := by decide
-- [Illes Balears 4sexties]
example : gastosInmuebleOcupadoIlegalmente.importe { gasto := euros 1250, baseImponible := euros 33000 } = euros 500 := by decide
-- [Illes Balears 4sexties]
example : gastosInmuebleOcupadoIlegalmente.importe { gasto := euros 1250, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 4sexties]
example : gastosInmuebleOcupadoIlegalmente.importe { gasto := euros 3000, baseImponible := euros 52800, conjunta := true } = euros 500 := by decide
-- [Illes Balears 4sexties]
example : gastosInmuebleOcupadoIlegalmente.importe { gasto := euros 900, baseImponible := euros 20000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 5]
example : donacionesInvestigacionDesarrolloCientificoInnovacion.importe { gasto := euros 6000, cuotaIntegraAutonomica := euros 10000 } = euros 1500 := by decide
-- [Illes Balears 5]
example : donacionesInvestigacionDesarrolloCientificoInnovacion.importe { gasto := eurosConCentimos 6000 4, cuotaIntegraAutonomica := euros 10000 } = euros 1500 := by decide
-- [Illes Balears 5]
example : donacionesInvestigacionDesarrolloCientificoInnovacion.importe { gasto := euros 24000, cuotaIntegraAutonomica := euros 8000, conjunta := true } = euros 1200 := by decide
-- [Illes Balears 5]
example : donacionesInvestigacionDesarrolloCientificoInnovacion.importe { gasto := euros 5000, cuotaIntegraAutonomica := euros 30000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 5bis]
example : donacionesMecenazgoCultural.importe { gasto := euros 4000, baseImponible := euros 33000 } = euros 600 := by decide
-- [Illes Balears 5bis]
example : donacionesMecenazgoCultural.importe { gasto := euros 4000, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 5bis]
example : donacionesMecenazgoCultural.importe { gasto := euros 5000, baseImponible := euros 52800, conjunta := true } = euros 660 := by decide
-- [Illes Balears 5bis]
example : donacionesMecenazgoCultural.importe { gasto := euros 5000, baseImponible := eurosConCentimos 52800 1, conjunta := true } = euros 0 := by decide
-- [Illes Balears 5bis]
example : donacionesMecenazgoAdministracionAutonomica.importe { gasto := euros 3000, baseImponible := euros 100000 } = euros 750 := by decide
-- [Illes Balears 5bis]
example : donacionesMecenazgoAdministracionAutonomica.importe { gasto := euros 6000, baseImponible := euros 40000 } = euros 1200 := by decide
-- [Illes Balears 5bis]
example : donacionesMecenazgoAdministracionAutonomica.importe { gasto := euros 4800, baseImponible := euros 60000 } = euros 1200 := by decide
-- [Illes Balears 5bis]
example : donacionesMecenazgoAdministracionAutonomica.importe { gasto := euros 5000, baseImponible := euros 30000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 5ter]
example : mecenazgoDeportivo.importe { gasto := euros 3000, baseImponible := euros 33000, tipoMedioPB := 1500 } = euros 450 := by decide
-- [Illes Balears 5ter]
example : mecenazgoDeportivo.importe { gasto := euros 3000, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 5ter]
example : mecenazgoDeportivo.importe { gasto := eurosConCentimos 4400 1, baseImponible := euros 52800, conjunta := true } = euros 660 := by decide
-- [Illes Balears 5ter]
example : mecenazgoDeportivo.importe { gasto := euros 1500, baseImponible := euros 20000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 5quater]
example : donacionesFomentoLenguaCatalana.importe { gasto := euros 1000, baseImponible := euros 30000, cuotaIntegraAutonomica := euros 2000 } = euros 150 := by decide
-- [Illes Balears 5quater]
example : donacionesFomentoLenguaCatalana.importe { gasto := euros 2000, cuotaIntegraAutonomica := euros 3000 } = euros 300 := by decide
-- [Illes Balears 5quater]
example : donacionesFomentoLenguaCatalana.importe { gasto := eurosConCentimos 2000 1, cuotaIntegraAutonomica := euros 3000 } = euros 300 := by decide
-- [Illes Balears 5quater]
example : donacionesFomentoLenguaCatalana.importe { gasto := euros 12000, cuotaIntegraAutonomica := euros 15000, conjunta := true } = euros 1500 := by decide
-- [Illes Balears 5quinquies]
example : donacionesEntidadesSinAnimoDeLucroTercerSector.importe { gasto := euros 165 } = eurosConCentimos 41 25 := by decide
-- [Illes Balears 5quinquies]
example : donacionesEntidadesSinAnimoDeLucroTercerSector.importe { gasto := eurosConCentimos 165 1 } = eurosConCentimos 41 25 := by decide
-- [Illes Balears 5quinquies]
example : donacionesEntidadesSinAnimoDeLucroTercerSector.importe { gasto := eurosConCentimos 82 40, conjunta := true } = eurosConCentimos 20 60 := by decide
-- [Illes Balears 5quinquies]
example : donacionesEntidadesSinAnimoDeLucroTercerSector.importe { gasto := euros 300, requisitos := false } = euros 0 := by decide
-- [Illes Balears 5sexties]
example : donacionesUcrania.importe { gasto := euros 200 } = euros 100 := by decide
-- [Illes Balears 5sexties]
example : donacionesUcrania.importe { gasto := euros 300, conjunta := true } = euros 150 := by decide
-- [Illes Balears 5sexties]
example : donacionesUcrania.importe { gasto := eurosConCentimos 300 2 } = euros 150 := by decide
-- [Illes Balears 5sexties]
example : donacionesUcrania.importe { gasto := euros 1200, requisitos := false } = euros 0 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaSensorial33a65.importe { baseImponible := euros 33000 } = euros 88 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaSensorial33a65.importe { baseImponible := eurosConCentimos 33000 1, unidades := 2 } = euros 0 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaSensorial33a65.importe { baseImponible := euros 52800, unidades := 3, conjunta := true } = euros 264 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaSensorial33a65.importe { baseImponible := euros 25000 } = euros 88 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaSensorial65.importe { baseImponible := euros 52800, unidades := 2, conjunta := true } = euros 330 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaSensorial65.importe { baseImponible := eurosConCentimos 52800 1, unidades := 2, conjunta := true } = euros 0 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaSensorial65.importe { baseImponible := eurosConCentimos 32999 99, unidades := 3 } = euros 495 := by decide
-- [Illes Balears 6]
example : minusvaliaFisicaSensorial65.importe { baseImponible := euros 20000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 6]
example : minusvaliaPsiquica33.importe { baseImponible := euros 33000 } = euros 165 := by decide
-- [Illes Balears 6]
example : minusvaliaPsiquica33.importe { baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 6]
example : minusvaliaPsiquica33.importe { baseImponible := euros 52800, unidades := 4, conjunta := true } = euros 660 := by decide
-- [Illes Balears 6]
example : minusvaliaPsiquica33.importe { baseImponible := euros 30000, unidades := 2 } = euros 330 := by decide
-- [Illes Balears 6bis]
example : gastosCustodiaDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := euros 33000 } = euros 400 := by decide
-- [Illes Balears 6bis]
example : gastosCustodiaDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 6bis]
example : gastosCustodiaDescendientesMenoresSeisAnios.importe { gasto := euros 2000, baseImponible := euros 30000 } = euros 660 := by decide
-- [Illes Balears 6bis]
example : gastosCustodiaDescendientesMenoresSeisAnios.importe { gasto := euros 2000, baseImponible := euros 28000, compartida := true } = euros 330 := by decide
-- [Illes Balears 6bis]
example : gastosCustodiaColectivosEspecificos.importe { gasto := euros 1500, baseImponible := euros 33000 } = euros 750 := by decide
-- [Illes Balears 6bis]
example : gastosCustodiaColectivosEspecificos.importe { gasto := euros 2000, baseImponible := euros 20000 } = euros 900 := by decide
-- [Illes Balears 6bis]
example : gastosCustodiaColectivosEspecificos.importe { gasto := euros 1500, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 6bis]
example : gastosCustodiaColectivosEspecificos.importe { gasto := euros 1800, baseImponible := euros 25000 } = euros 900 := by decide
-- [Illes Balears 6bis]
example : gastosCustodiaFamiliasNumerosasYMonoparentales.importe { gasto := euros 1000, baseImponible := euros 39600 } = euros 500 := by decide
-- [Illes Balears 6bis]
example : gastosCustodiaFamiliasNumerosasYMonoparentales.importe { gasto := euros 1000, baseImponible := eurosConCentimos 39600 1 } = euros 0 := by decide
-- [Illes Balears 6bis]
example : gastosCustodiaFamiliasNumerosasYMonoparentales.importe { gasto := euros 2000, baseImponible := euros 63360, conjunta := true } = euros 900 := by decide
-- [Illes Balears 6bis]
example : gastosCustodiaFamiliasNumerosasYMonoparentales.importe { gasto := euros 1600, baseImponible := euros 30000, compartida := true } = euros 400 := by decide
-- [Illes Balears 6bis]
example : gastosCustodiaFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 1200, baseImponible := euros 42900 } = euros 600 := by decide
-- [Illes Balears 6bis]
example : gastosCustodiaFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 1200, baseImponible := eurosConCentimos 42900 1 } = euros 0 := by decide
-- [Illes Balears 6bis]
example : gastosCustodiaFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 2400, baseImponible := euros 68640, conjunta := true } = euros 900 := by decide
-- [Illes Balears 6bis]
example : gastosCustodiaFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 1200, baseImponible := euros 40000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 6ter]
example : primerHijo.importe { baseImponible := euros 52800 } = euros 900 := by decide
-- [Illes Balears 6ter]
example : primerHijo.importe { baseImponible := eurosConCentimos 52800 1 } = euros 450 := by decide
-- [Illes Balears 6ter]
example : primerHijo.importe { baseImponible := euros 84480, conjunta := true } = euros 900 := by decide
-- [Illes Balears 6ter]
example : primerHijo.importe { baseImponible := euros 30000, compartida := true } = euros 450 := by decide
-- [Illes Balears 6ter]
example : segundoHijo.importe { baseImponible := euros 52800 } = euros 1200 := by decide
-- [Illes Balears 6ter]
example : segundoHijo.importe { baseImponible := eurosConCentimos 84480 1, conjunta := true } = euros 600 := by decide
-- [Illes Balears 6ter]
example : segundoHijo.importe { baseImponible := euros 40000, compartida := true } = euros 600 := by decide
-- [Illes Balears 6ter]
example : segundoHijo.importe { baseImponible := euros 40000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 6ter]
example : tercerHijo.importe { baseImponible := euros 52800 } = euros 1500 := by decide
-- [Illes Balears 6ter]
example : tercerHijo.importe { baseImponible := eurosConCentimos 52800 1 } = euros 750 := by decide
-- [Illes Balears 6ter]
example : tercerHijo.importe { baseImponible := euros 84480, conjunta := true } = euros 1500 := by decide
-- [Illes Balears 6ter]
example : tercerHijo.importe { baseImponible := euros 35000, compartida := true } = euros 750 := by decide
-- [Illes Balears 6ter]
example : cuartoHijoYSiguientes.importe { baseImponible := euros 52800 } = euros 1800 := by decide
-- [Illes Balears 6ter]
example : cuartoHijoYSiguientes.importe { baseImponible := euros 52800, unidades := 3 } = euros 5400 := by decide
-- [Illes Balears 6ter]
example : cuartoHijoYSiguientes.importe { baseImponible := euros 84480, unidades := 2, conjunta := true } = euros 3600 := by decide
-- [Illes Balears 6ter]
example : cuartoHijoYSiguientes.importe { baseImponible := eurosConCentimos 52800 1, unidades := 2 } = euros 1800 := by decide
-- [Illes Balears 6ter]
example : primerHijoFamiliasNumerosasOMonoparentales.importe { baseImponible := euros 63360 } = euros 900 := by decide
-- [Illes Balears 6ter]
example : primerHijoFamiliasNumerosasOMonoparentales.importe { baseImponible := eurosConCentimos 63360 1 } = euros 450 := by decide
-- [Illes Balears 6ter]
example : primerHijoFamiliasNumerosasOMonoparentales.importe { baseImponible := euros 60000 } = euros 900 := by decide
-- [Illes Balears 6ter]
example : primerHijoFamiliasNumerosasOMonoparentales.importe { baseImponible := euros 30000, compartida := true } = euros 450 := by decide
-- [Illes Balears 6ter]
example : segundoHijoFamiliasNumerosasOMonoparentales.importe { baseImponible := euros 63360 } = euros 1200 := by decide
-- [Illes Balears 6ter]
example : segundoHijoFamiliasNumerosasOMonoparentales.importe { baseImponible := eurosConCentimos 63360 1 } = euros 600 := by decide
-- [Illes Balears 6ter]
example : segundoHijoFamiliasNumerosasOMonoparentales.importe { baseImponible := euros 101376, conjunta := true } = euros 1200 := by decide
-- [Illes Balears 6ter]
example : segundoHijoFamiliasNumerosasOMonoparentales.importe { baseImponible := euros 70000, compartida := true } = euros 300 := by decide
-- [Illes Balears 6ter]
example : tercerHijoFamiliasNumerosasOMonoparentales.importe { baseImponible := euros 101376, conjunta := true } = euros 1500 := by decide
-- [Illes Balears 6ter]
example : tercerHijoFamiliasNumerosasOMonoparentales.importe { baseImponible := eurosConCentimos 63360 1 } = euros 750 := by decide
-- [Illes Balears 6ter]
example : tercerHijoFamiliasNumerosasOMonoparentales.importe { baseImponible := euros 60000, compartida := true } = euros 750 := by decide
-- [Illes Balears 6ter]
example : tercerHijoFamiliasNumerosasOMonoparentales.importe { baseImponible := euros 30000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 6ter]
example : cuartoHijoYSiguientesFamiliasNumerosasOMonoparentales.importe { baseImponible := euros 63360 } = euros 1800 := by decide
-- [Illes Balears 6ter]
example : cuartoHijoYSiguientesFamiliasNumerosasOMonoparentales.importe { baseImponible := euros 101376, unidades := 2, conjunta := true } = euros 3600 := by decide
-- [Illes Balears 6ter]
example : cuartoHijoYSiguientesFamiliasNumerosasOMonoparentales.importe { baseImponible := eurosConCentimos 63360 1, unidades := 2 } = euros 1800 := by decide
-- [Illes Balears 6ter]
example : cuartoHijoYSiguientesFamiliasNumerosasOMonoparentales.importe { baseImponible := euros 40000, compartida := true } = euros 900 := by decide
-- [Illes Balears 6quater]
example : adopcionPrimerHijo.importe { baseImponible := euros 33000 } = euros 900 := by decide
-- [Illes Balears 6quater]
example : adopcionPrimerHijo.importe { baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 6quater]
example : adopcionPrimerHijo.importe { baseImponible := euros 30000, compartida := true } = euros 450 := by decide
-- [Illes Balears 6quater]
example : adopcionPrimerHijo.importe { baseImponible := euros 20000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 6quater]
example : adopcionSegundoHijo.importe { baseImponible := euros 52800, conjunta := true } = euros 1200 := by decide
-- [Illes Balears 6quater]
example : adopcionSegundoHijo.importe { baseImponible := eurosConCentimos 52800 1, conjunta := true } = euros 0 := by decide
-- [Illes Balears 6quater]
example : adopcionSegundoHijo.importe { baseImponible := euros 26000, compartida := true } = euros 600 := by decide
-- [Illes Balears 6quater]
example : adopcionSegundoHijo.importe { baseImponible := euros 32000 } = euros 1200 := by decide
-- [Illes Balears 6quater]
example : adopcionTercerHijo.importe { baseImponible := euros 33000 } = euros 1500 := by decide
-- [Illes Balears 6quater]
example : adopcionTercerHijo.importe { baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 6quater]
example : adopcionTercerHijo.importe { baseImponible := euros 18000, compartida := true } = euros 750 := by decide
-- [Illes Balears 6quater]
example : adopcionTercerHijo.importe { baseImponible := euros 50000, conjunta := true } = euros 1500 := by decide
-- [Illes Balears 6quater]
example : adopcionCuartoHijoSiguientes.importe { baseImponible := euros 33000 } = euros 1800 := by decide
-- [Illes Balears 6quater]
example : adopcionCuartoHijoSiguientes.importe { baseImponible := euros 40000 } = euros 0 := by decide
-- [Illes Balears 6quater]
example : adopcionCuartoHijoSiguientes.importe { baseImponible := euros 52800, conjunta := true } = euros 1800 := by decide
-- [Illes Balears 6quater]
example : adopcionCuartoHijoSiguientes.importe { baseImponible := euros 30000, compartida := true } = euros 900 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaNumerosaPrimerHijo.importe { baseImponible := euros 39600 } = euros 900 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaNumerosaPrimerHijo.importe { baseImponible := eurosConCentimos 39600 1 } = euros 0 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaNumerosaPrimerHijo.importe { baseImponible := euros 38000, compartida := true } = euros 450 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaNumerosaPrimerHijo.importe { baseImponible := euros 63360, conjunta := true } = euros 900 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaNumerosaSegundoHijo.importe { baseImponible := euros 39600 } = euros 1200 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaNumerosaSegundoHijo.importe { baseImponible := eurosConCentimos 39600 1 } = euros 0 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaNumerosaSegundoHijo.importe { baseImponible := eurosConCentimos 63360 1, conjunta := true } = euros 0 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaNumerosaSegundoHijo.importe { baseImponible := euros 35000, compartida := true } = euros 600 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaNumerosaTercerHijo.importe { baseImponible := euros 39000 } = euros 1500 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaNumerosaTercerHijo.importe { baseImponible := eurosConCentimos 39600 1 } = euros 0 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaNumerosaTercerHijo.importe { baseImponible := euros 60000, conjunta := true } = euros 1500 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaNumerosaTercerHijo.importe { baseImponible := euros 28000, compartida := true } = euros 750 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaNumerosaCuartoHijoSiguientes.importe { baseImponible := euros 33900 } = euros 1800 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaNumerosaCuartoHijoSiguientes.importe { baseImponible := euros 39600 } = euros 1800 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaNumerosaCuartoHijoSiguientes.importe { baseImponible := eurosConCentimos 39600 1 } = euros 0 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaNumerosaCuartoHijoSiguientes.importe { baseImponible := euros 30000, compartida := true } = euros 900 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaMonoparentalPrimerHijo.importe { baseImponible := euros 39600 } = euros 900 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaMonoparentalPrimerHijo.importe { baseImponible := eurosConCentimos 39600 1 } = euros 0 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaMonoparentalPrimerHijo.importe { baseImponible := euros 63360, conjunta := true } = euros 900 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaMonoparentalPrimerHijo.importe { baseImponible := eurosConCentimos 63360 1, conjunta := true } = euros 0 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaMonoparentalSegundoHijo.importe { baseImponible := euros 39600 } = euros 1200 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaMonoparentalSegundoHijo.importe { baseImponible := eurosConCentimos 39600 1 } = euros 0 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaMonoparentalSegundoHijo.importe { baseImponible := euros 30000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaMonoparentalSegundoHijo.importe { baseImponible := euros 63360, conjunta := true } = euros 1200 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaMonoparentalTercerHijo.importe { baseImponible := euros 39600 } = euros 1500 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaMonoparentalTercerHijo.importe { baseImponible := eurosConCentimos 39600 1 } = euros 0 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaMonoparentalTercerHijo.importe { baseImponible := euros 45000, conjunta := true } = euros 1500 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaMonoparentalTercerHijo.importe { baseImponible := euros 25000 } = euros 1500 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaMonoparentalCuartoHijoSiguientes.importe { baseImponible := euros 39600 } = euros 1800 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaMonoparentalCuartoHijoSiguientes.importe { baseImponible := eurosConCentimos 39600 1 } = euros 0 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaMonoparentalCuartoHijoSiguientes.importe { baseImponible := euros 33900 } = euros 1800 := by decide
-- [Illes Balears 6quater]
example : adopcionFamiliaMonoparentalCuartoHijoSiguientes.importe { baseImponible := euros 63360, conjunta := true } = euros 1800 := by decide
-- [Illes Balears 6quinquies]
example : gastosServiciosAscendientesMayores65.importe { gasto := euros 1200, baseImponible := euros 33000 } = euros 480 := by decide
-- [Illes Balears 6quinquies]
example : gastosServiciosAscendientesMayores65.importe { gasto := euros 1200, baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 6quinquies]
example : gastosServiciosAscendientesMayores65.importe { gasto := euros 3000, baseImponible := euros 52800, conjunta := true } = euros 660 := by decide
-- [Illes Balears 6quinquies]
example : gastosServiciosAscendientesMayores65.importe { gasto := euros 1500, baseImponible := euros 25000 } = euros 600 := by decide
-- [Illes Balears 6sexties]
example : esclerosisLateralAmiotrofica.importe { gasto := euros 3500, baseImponible := euros 52800 } = euros 3500 := by decide
-- [Illes Balears 6sexties]
example : esclerosisLateralAmiotrofica.importe { gasto := euros 4000, baseImponible := eurosConCentimos 52800 1 } = euros 0 := by decide
-- [Illes Balears 6sexties]
example : esclerosisLateralAmiotrofica.importe { gasto := euros 5000, baseImponible := euros 84480, conjunta := true } = euros 3500 := by decide
-- [Illes Balears 6sexties]
example : esclerosisLateralAmiotrofica.importe { gasto := euros 2000, baseImponible := euros 30000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 7]
example : inversionSociedadesNuevasIllesBalears.importe { gasto := euros 15000 } = euros 4500 := by decide
-- [Illes Balears 7]
example : inversionSociedadesNuevasIllesBalears.importe { gasto := euros 20000 } = euros 6000 := by decide
-- [Illes Balears 7]
example : inversionSociedadesNuevasIllesBalears.importe { gasto := euros 20001 } = euros 6000 := by decide
-- [Illes Balears 7]
example : inversionSociedadesNuevasIllesBalears.importe { gasto := euros 44000, unidades := 2, conjunta := true } = euros 12000 := by decide
-- [Illes Balears 7]
example : inversionSociedadesInvestigacionUniversidades.importe { gasto := euros 20000 } = euros 10000 := by decide
-- [Illes Balears 7]
example : inversionSociedadesInvestigacionUniversidades.importe { gasto := euros 24000 } = euros 12000 := by decide
-- [Illes Balears 7]
example : inversionSociedadesInvestigacionUniversidades.importe { gasto := euros 50000, unidades := 2, conjunta := true } = euros 24000 := by decide
-- [Illes Balears 7]
example : inversionSociedadesInvestigacionUniversidades.importe { gasto := euros 30000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 7bis]
example : altaInicialCensoEmpresariosProfesionalesRetenedores.importe { baseImponible := euros 33000 } = euros 1000 := by decide
-- [Illes Balears 7bis]
example : altaInicialCensoEmpresariosProfesionalesRetenedores.importe { baseImponible := eurosConCentimos 33000 1 } = euros 0 := by decide
-- [Illes Balears 7bis]
example : altaInicialCensoEmpresariosProfesionalesRetenedores.importe { baseImponible := euros 52800, unidades := 2, conjunta := true } = euros 2000 := by decide
-- [Illes Balears 7bis]
example : altaInicialCensoEmpresariosProfesionalesRetenedores.importe { baseImponible := eurosConCentimos 52800 1, unidades := 2, conjunta := true } = euros 0 := by decide
-- [Illes Balears 7ter]
example : gastosViviendaYTransporteTope2000.importe { gasto := euros 6000, baseImponible := euros 33000 } = euros 2000 := by decide
-- [Illes Balears 7ter]
example : gastosViviendaYTransporteTope2000.importe { gasto := euros 3000, baseImponible := euros 20000 } = euros 1200 := by decide
-- [Illes Balears 7ter]
example : gastosViviendaYTransporteTope2000.importe { gasto := euros 5500, baseImponible := euros 52800, conjunta := true } = euros 2000 := by decide
-- [Illes Balears 7ter]
example : gastosViviendaYTransporteTope2000.importe { gasto := euros 8000, baseImponible := euros 25000, requisitos := false } = euros 0 := by decide
-- [Illes Balears 7ter]
example : gastosViviendaYTransporteTope1000.importe { gasto := euros 3000, baseImponible := eurosConCentimos 33000 1 } = euros 1000 := by decide
-- [Illes Balears 7ter]
example : gastosViviendaYTransporteTope1000.importe { gasto := euros 2000, baseImponible := euros 40000 } = euros 800 := by decide
-- [Illes Balears 7ter]
example : gastosViviendaYTransporteTope1000.importe { gasto := euros 3000, baseImponible := euros 84480, conjunta := true } = euros 1000 := by decide
-- [Illes Balears 7ter]
example : gastosViviendaYTransporteTope1000.importe { gasto := euros 3000, baseImponible := eurosConCentimos 52800 1 } = euros 0 := by decide

end LeyEspanola.Pruebas.Fichas.IllesBalears
