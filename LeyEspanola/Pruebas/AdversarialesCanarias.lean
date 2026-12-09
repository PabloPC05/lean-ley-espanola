import LeyEspanola.FinanciacionCCAA.RegimenCanarias

/-!
# Pruebas adversariales del REF de Canarias

Casos límite, trampas jurídicas y propiedades de seguridad sobre
`LeyEspanola/FinanciacionCCAA/RegimenCanarias.lean`, que formaliza el IGIC y el AIEM de la Ley
20/1991, de 7 de junio (`BOE-A-1991-14463`), y la bonificación por producción, la Reserva para
Inversiones en Canarias y la Zona Especial Canaria de la Ley 19/1994, de 6 de julio
(`BOE-A-1994-15794`).

Cada caso se escribe contra el texto oficial, no contra los `example` del módulo probado: se busca la
frontera exacta —el bien que queda justo dentro de la franquicia y el que queda justo fuera— y la
propiedad que debe valer para todo dato.

Los importes van en céntimos de euro (`euros n` = `n * 100`) y los porcentajes en tanto por ciento
entero, como en `LeyEspanola.FinanciacionCCAA.Tipos`.

Criterio de las fronteras: el módulo lee la franquicia del art. 14.3.27.A como un umbral que se supera
cuando el valor global excede la cuantía aplicable —no cuando la iguala—; lo mismo hace con los 10.000
euros del art. 19.1.2.º.i) y con el plazo de repercusión del art. 20.Uno.4, que se agota al pasar de los
doce meses. Las pruebas fijan cada frontera por los dos lados, el valor que queda justo dentro y el que
queda justo fuera, y cada caso lleva en su comentario la lectura que aplica.

Sobre los tipos: el art. 27 de la Ley 20/1991 no fija ninguna cuantía del IGIC —remite a los arts. 51
a 61 de la Ley canaria 4/2012—, de modo que las pruebas usan `tiposDeTrabajo`, cuyas cuantías son
deliberadamente arbitrarias, y comprueban la estructura (cuatro clases, una cuota por clase, tipo
cero que no genera cuota) y no las cuantías vigentes. Lo mismo vale para los porcentajes del Anexo IV
del AIEM, que sólo existen como parámetro `tipoDelAnexoIV`.

Cobertura: 254 comprobaciones `example ... := by decide` y 57 teoremas de propiedades repartidos en
diez secciones: ámbito espacial e islas; hecho imponible del IGIC y del AIEM;
franquicia de viajeros del art. 14.3.27; franquicia de tabaco y alcohol; contraprestación y base
imponible; tipos del IGIC y devengo; AIEM, cigarrillos y exenciones de los arts. 70 a 73; RIC; ZEC; y
liquidaciones encadenadas que van de la contraprestación a la cuota del IGIC, a la base tras la reserva
y a la cuota de una entidad de la ZEC.

Lo que las pruebas dejan a la vista en el módulo probado, sin corregirlo aquí:

* `LaboresDelTabaco.porcentajeTotalUtilizadoEnMilesimas` y el homónimo de `BebidasAlcoholicas`
  dividen en milésimas, de modo que un exceso por debajo de esa milésima pasa inadvertido: 16.001 ml
  de cerveza siguen dando 1.000 milésimas y la franquicia se considera respetada. Es una frontera del
  cálculo, no del texto; se prueba en las dos secciones de la franquicia y en la del AIEM.
* `Contraprestacion.baseImponible` resta con `Nat.sub`, así que unas minoraciones del art. 22.3
  mayores que las inclusiones dejan la base en cero y no en un saldo negativo. La ley no alcanza ese
  caso —las minoraciones forman parte de la contraprestación— y se prueba como frontera.
* `porcentajeAlAlza` divide por cero cuando no hay ingresos, y en `Nat` la división por cero vale
  cero: sin ingresos el porcentaje de la ZEC es 0 y no un error. Se prueba igualmente.
-/

namespace LeyEspanola.Pruebas.AdversarialesCanarias

open LeyEspanola.FinanciacionCCAA
open LeyEspanola.FinanciacionCCAA.RegimenCanarias

/-! ## Ámbito espacial, islas y alcance geográfico de la ZEC -/

example : numeroDeIslas = 7 := by
  decide

example : millasNauticasDelMarTerritorial = 12 := by
  decide

example : Isla.granCanaria.esMayor = true := by
  decide

example : Isla.laPalma.esMayor = false := by
  decide

example : Isla.lanzarote.enElAmbitoDeLaZEC = true := by
  decide

example : Isla.elHierro.enElAmbitoDeLaZEC = true := by
  decide

example : Destino.canarias.enCanarias = true := by
  decide

example : Destino.ceutaYMelilla.esTercerPais = false := by
  decide

example : Destino.ceutaYMelilla.esEnvioAsimiladoALaExportacion = true := by
  decide

example : Destino.tercerosPaises.esEnvioAsimiladoALaExportacion = false := by
  decide

/-- [L20/1991 3.1] [L20/1991 11.2] Canarias no es a la vez ámbito del impuesto y envío asimilado a la
exportación: la entrega dentro del archipiélago no se ampara en los arts. 11 ni 12. -/
theorem en_canarias_no_hay_envio_asimilado_a_la_exportacion (d : Destino) (h : d.enCanarias = true) :
    d.esEnvioAsimiladoALaExportacion = false := by
  cases d <;> simp_all [Destino.enCanarias, Destino.esEnvioAsimiladoALaExportacion]

/-- [L19/1994 30] El ámbito de la ZEC no se limita a las islas mayores: las siete están dentro, que es
lo que permite a una entidad de La Gomera inscribirse. -/
theorem la_zec_no_deja_fuera_ninguna_isla (i : Isla) : i.enElAmbitoDeLaZEC = true := rfl

/-! ## El hecho imponible del IGIC y del AIEM -/

example : sujetaAlIGIC .importacion false false true = true := by
  decide

example : sujetaAlIGIC .importacion true true false = false := by
  decide

example : sujetaAlIGIC .prestacionDeServicios true true true = true := by
  decide

example : sujetaAlIGIC .prestacionDeServicios true false true = false := by
  decide

example : sujetaAlIGIC .entregaDeBienes false true true = false := by
  decide

example : ConceptoDelIGIC.importacion.preguntaPorLaCondicionDelSujeto = false := by
  decide

example : ConceptoDelIGIC.prestacionDeServicios.preguntaPorLaCondicionDelSujeto = true := by
  decide

example : sujetaAlAIEM .entregaDeBienProducidoPorElSujetoPasivo true false = false := by
  decide

example : sujetaAlAIEM .entregaDeBienProducidoPorElSujetoPasivo false true = false := by
  decide

example : sujetaAlAIEM .importacionDeBienDelAnexo true true = true := by
  decide

example : sujetaAlAIEM .importacionDeBienDelAnexo false false = false := by
  decide

example : noSujetaAlITP true true false = false := by
  decide

example : noSujetaAlITP false true false = true := by
  decide

example : noSujetaAlITP true true true = true := by
  decide

example : unidadEconomicaNoSujeta {} = true := by
  decide

example : unidadEconomicaNoSujeta { esEmpresarioSoloPorElArticulo5Punto4B := true } = false := by
  decide

example : entregaSinContraprestacionEstaNoSujeta true = false := by
  decide

example : entregaSinContraprestacionEstaNoSujeta false = true := by
  decide

example : segundaEntregaNoSujeta false = false := by
  decide

/-- [L20/1991 4.1] [L20/1991 4.3] Cuando no se pregunta por la condición del sujeto —las
importaciones— el predicado no es la conjunción de las tres condiciones; cuando sí se pregunta, la
sujeción es exactamente empresario, onerosidad y territorio. -/
theorem una_operacion_interior_exige_las_tres_condiciones (c : ConceptoDelIGIC)
    (h : c.preguntaPorLaCondicionDelSujeto = true) (e o t : Bool) :
    sujetaAlIGIC c e o t = (e && o && t) := by
  cases c <;> simp_all [sujetaAlIGIC, ConceptoDelIGIC.preguntaPorLaCondicionDelSujeto]

/-- [L20/1991 9.1.º] La transmisión de la unidad económica queda no sujeta justo cuando no concurre
ninguna de las cuatro exclusiones: basta una para sujetarla. -/
theorem la_unidad_economica_solo_queda_no_sujeta_sin_ninguna_exclusion
    (e : ExclusionesDeLaUnidadEconomica) :
    unidadEconomicaNoSujeta e = false ↔ e.rompenLaNoSujecion = true := by
  unfold unidadEconomicaNoSujeta
  cases e.rompenLaNoSujecion <;> simp

/-- [L20/1991 4.4] El ITP entra sólo en el hueco que deja el IGIC: inmueble, entrega exenta y sin
renuncia. -/
theorem el_itp_solo_entra_con_inmueble_exento_y_sin_renuncia (e x r : Bool) :
    noSujetaAlITP e x r = false ↔ (e && x && !r) = true := by
  cases e <;> cases x <;> cases r <;> decide

/-! ## La franquicia de viajeros del art. 14.3.27: valor global y edad -/

example : franquiciaGeneralDeViajero = euros 430 := by
  decide

example : franquiciaDeViajeroMenorDeQuinceAnios = euros 150 := by
  decide

example : excedeLaFranquicia (euros 430) false = false := by
  decide

example : excedeLaFranquicia (euros 431) false = true := by
  decide

example : excedeLaFranquicia 42999 false = false := by
  decide

example : excedeLaFranquicia 43000 false = false := by
  decide

example : excedeLaFranquicia 43001 false = true := by
  decide

example : excedeLaFranquicia (euros 150) true = false := by
  decide

example : excedeLaFranquicia (euros 151) true = true := by
  decide

example : excedeLaFranquicia (euros 430) true = true := by
  decide

example : franquiciaDelPersonalDeMediosDeTransporte (euros 430) = euros 43 := by
  decide

example : franquiciaDelPersonalDeMediosDeTransporte 9 = 0 := by
  decide

example : franquiciaDelPersonalDeMediosDeTransporte 10 = 1 := by
  decide

example : litrosDeCombustibleEnDepositosPortatiles = 10 := by
  decide

example : tieneFranquiciaDeTabacoYAlcohol true = false := by
  decide

example : tieneFranquiciaDeTabacoYAlcohol false = true := by
  decide

example : aniosDelLimiteDeValorGlobal = 15 := by
  decide

example : aniosDelLimiteDeTabacoYAlcohol = 17 := by
  decide

example : valorComputableALaFranquiciaDeValor (euros 400) (euros 2000) = euros 400 := by
  decide

/-- [L20/1991 14.3.27.A] Quien importa exactamente la franquicia que le corresponde no la excede: el
límite no se supera con el valor igual. -/
theorem quien_importa_justo_la_franquicia_no_la_excede (d : Bool) :
    excedeLaFranquicia (franquiciaAplicable d) d = false := by
  cases d <;> decide

/-- [L20/1991 14.3.27.A] Un solo céntimo por encima del límite ya deja la importación fuera de la
franquicia. -/
theorem un_centimo_de_mas_rompe_la_franquicia (d : Bool) :
    excedeLaFranquicia (franquiciaAplicable d + 1) d = true := by
  cases d <;> decide

/-- [L20/1991 14.3.27.A] El mismo bien de 430 euros: exento para el adulto, gravado para el menor de
quince años, que sólo tiene 150. -/
theorem el_mismo_bien_queda_exento_para_el_adulto_y_no_para_el_menor :
    excedeLaFranquicia (euros 430) false = false ∧ excedeLaFranquicia (euros 430) true = true := by
  decide

/-- [L20/1991 14.3.27.D] La décima parte se calcula en céntimos, de modo que un importe de nueve
céntimos no deja franquicia para el personal de los medios de transporte. -/
theorem la_decima_parte_del_personal_de_transporte_se_trunca :
    franquiciaDelPersonalDeMediosDeTransporte 9 = 0 ∧
      franquiciaDelPersonalDeMediosDeTransporte 10 = 1 := by
  decide

/-- [L20/1991 14.3.27.C.b)] El tabaco y el alcohol no consumen la franquicia de valor: el valor
computable es sólo el de los demás bienes, por mucho alcohol que se importe. -/
theorem el_tabaco_y_el_alcohol_no_consumen_la_franquicia_de_valor (a b : Centimos) :
    valorComputableALaFranquiciaDeValor a b = a := rfl

/-! ## La franquicia de tabaco y de alcohol -/

example : LaboresDelTabaco.dentroDeLaFranquicia { cigarrillos := 200 } = true := by
  decide

example : LaboresDelTabaco.dentroDeLaFranquicia { cigarrillos := 201 } = false := by
  decide

example : (LaboresDelTabaco.porcentajeTotalUtilizadoEnMilesimas { cigarrillos := 200 }) = 1000 := by
  decide

example : LaboresDelTabaco.dentroDeLaFranquicia { cigarrillos := 1 } = true := by
  decide

example : LaboresDelTabaco.dentroDeLaFranquicia { cigarrillos := 100, puritos := 50 } = true := by
  decide

example : LaboresDelTabaco.dentroDeLaFranquicia { cigarrillos := 100, puritos := 51 } = false := by
  decide

example : LaboresDelTabaco.dentroDeLaFranquicia
    { cigarrosPuros := 25, tabacoParaFumarEnGramos := 125 } = true := by
  decide

example : LaboresDelTabaco.dentroDeLaFranquicia
    { cigarrosPuros := 50, tabacoParaFumarEnGramos := 1 } = false := by
  decide

example : LaboresDelTabaco.dentroDeLaFranquicia
    { puritos := 50, tabacoParaFumarEnGramos := 125 } = true := by
  decide

example : LaboresDelTabaco.dentroDeLaFranquicia
    { puritos := 99, tabacoParaFumarEnGramos := 249 } = false := by
  decide

example : LaboresDelTabaco.dentroDeLaFranquicia { cigarrillos := 199, puritos := 1 } = false := by
  decide

example : LaboresDelTabaco.dentroDeLaFranquicia { cigarrosPuros := 49, cigarrillos := 4 } = true := by
  decide

example : LaboresDelTabaco.dentroDeLaFranquicia { cigarrosPuros := 49, cigarrillos := 5 } = false := by
  decide

example : LaboresDelTabaco.dentroDeLaFranquicia {} = true := by
  decide

example : BebidasAlcoholicas.dentroDeLaFranquicia
    { destiladasDeMasDeVeintidosGradosEnMililitros := 1000 } = true := by
  decide

example : BebidasAlcoholicas.dentroDeLaFranquicia
    { destiladasDeMasDeVeintidosGradosEnMililitros := 1001 } = false := by
  decide

example : BebidasAlcoholicas.dentroDeLaFranquicia
    { destiladasDeMasDeVeintidosGradosEnMililitros := 500, cervezaEnMililitros := 8000 } = true := by
  decide

example : BebidasAlcoholicas.dentroDeLaFranquicia
    { destiladasDeMasDeVeintidosGradosEnMililitros := 500, cervezaEnMililitros := 8100 } = false := by
  decide

example : BebidasAlcoholicas.dentroDeLaFranquicia { cervezaEnMililitros := 16000 } = true := by
  decide

example : BebidasAlcoholicas.dentroDeLaFranquicia { cervezaEnMililitros := 16001 } = true := by
  decide

example : BebidasAlcoholicas.dentroDeLaFranquicia { cervezaEnMililitros := 16016 } = false := by
  decide

example : BebidasAlcoholicas.dentroDeLaFranquicia { otrosVinosEnMililitros := 4001 } = true := by
  decide

example : BebidasAlcoholicas.dentroDeLaFranquicia { otrosVinosEnMililitros := 4004 } = false := by
  decide

example : limiteDeCervezaEnMililitros = 16 * limiteDeDestiladasDeMasDeVeintidosGradosEnMililitros := by
  decide

/-- [L20/1991 14.3.27.C.a)] [L20/1991 14.3.27.C.b)] La franquicia se aplica a cualquier combinación:
sumar milésimas de cada categoría es lo que decide, y una combinación que suma exactamente 1.000 pasa
mientras que una milésima de más no pasa. -/
theorem la_combinacion_exacta_entra_y_un_gramo_mas_queda_fuera :
    LaboresDelTabaco.dentroDeLaFranquicia { puritos := 50, tabacoParaFumarEnGramos := 125 } = true ∧
      LaboresDelTabaco.dentroDeLaFranquicia { puritos := 50, tabacoParaFumarEnGramos := 126 } = false := by
  decide

/-- [L20/1991 14.3.27.C.b)] El porcentaje de la franquicia de cerveza crece con los mililitros
importados: más cerveza nunca devuelve franquicia. -/
theorem el_porcentaje_de_la_cerveza_crece_con_los_mililitros (x y : Nat) (h : x ≤ y) :
    x * 1000 / limiteDeCervezaEnMililitros ≤ y * 1000 / limiteDeCervezaEnMililitros :=
  Nat.div_le_div_right (Nat.mul_le_mul_right 1000 h)

/-- [L20/1991 14.3.27.C.b)] Dieciséis litros justos agotan la franquicia de cerveza: el porcentaje
utilizado es exactamente el 100 por cien. -/
theorem los_dieciseis_litros_agotan_la_franquicia_de_cerveza :
    (16000 : Nat) * 1000 / limiteDeCervezaEnMililitros = 1000 := by
  decide

/-- [L20/1991 14.3.27.C.b)] El truncamiento en milésimas tolera un exceso por debajo de esa milésima:
16.001 ml de cerveza siguen dando 1.000 milésimas y el modelo considera respetada la franquicia. Es
una frontera del cálculo del modelo, no del texto. -/
theorem un_mililitro_de_mas_no_rompe_la_franquicia_de_cerveza :
    (16001 : Nat) * 1000 / limiteDeCervezaEnMililitros = 1000 := by
  decide

/-- [L20/1991 14.3.27.C.b)] La cerveza es la franquicia mayor: dieciséis veces el litro de destiladas
de más de 22 grados y cuatro veces los cuatro litros de otros vinos. -/
theorem la_cerveza_multiplica_por_cuatro_los_otros_vinos :
    limiteDeCervezaEnMililitros = 4 * limiteDeOtrosVinosEnMililitros := by
  decide

/-- [L20/1991 14.3.27.C.b)] Quien agota el litro de destiladas de más de 22 grados no tiene margen
para una sola gota de otra categoría: su porcentaje ya está en el 100 por cien. -/
theorem el_litro_de_destiladas_agota_la_franquicia_de_alcohol :
    BebidasAlcoholicas.dentroDeLaFranquicia
        { destiladasDeMasDeVeintidosGradosEnMililitros := 1000,
          cervezaEnMililitros := 8000 } = false := by
  decide

/-! ## La contraprestación y la base imponible del IGIC (arts. 22 y 25) -/

example : (Contraprestacion.baseImponible { importe := euros 1000 }) = euros 1000 := by
  decide

example : (Contraprestacion.baseImponible
    { importe := euros 1000, comisionesPortesYTransportes := euros 100 }) = euros 1100 := by
  decide

example : (Contraprestacion.baseImponible
    { importe := euros 1000, subvencionesVinculadasAlPrecio := euros 50 }) = euros 1050 := by
  decide

example : (Contraprestacion.baseImponible
    { importe := euros 1000, envasesYEmbalajes := euros 7 }) = euros 1007 := by
  decide

example : (Contraprestacion.baseImponible
    { importe := euros 100, deudasAsumidasPorElDestinatario := euros 30 }) = euros 130 := by
  decide

example : (Contraprestacion.baseImponible
    { importe := euros 100, percepcionesRetenidasPorResolucion := euros 10 }) = euros 110 := by
  decide

example : (Contraprestacion.baseImponible
    { importe := euros 100, indemnizacionesQueNoSonContraprestacion := euros 10 }) = euros 90 := by
  decide

example : (Contraprestacion.baseImponible
    { importe := euros 100, descuentosQueFiguranEnFactura := euros 10 }) = euros 90 := by
  decide

example : (Contraprestacion.baseImponible
    { importe := euros 100, sumasPagadasPorCuentaDelCliente := euros 10 }) = euros 90 := by
  decide

example : (Contraprestacion.baseImponible
    { importe := euros 100, gastosDeTrasladoEntreIslas := euros 10 }) = euros 90 := by
  decide

example : (Contraprestacion.baseImponible
    { importe := euros 100, descuentosQueFiguranEnFactura := euros 200 }) = 0 := by
  decide

example : (Contraprestacion.baseImponible
    { importe := 0, gastosDeTrasladoEntreIslas := euros 10 }) = 0 := by
  decide

example : (Contraprestacion.baseImponible
    { importe := euros 2000, comisionesPortesYTransportes := euros 100,
      subvencionesVinculadasAlPrecio := euros 50, tributosQueRecaenSobreLaOperacion := euros 25,
      percepcionesRetenidasPorResolucion := euros 10, envasesYEmbalajes := euros 5,
      deudasAsumidasPorElDestinatario := euros 5,
      indemnizacionesQueNoSonContraprestacion := euros 20, descuentosQueFiguranEnFactura := euros 30,
      sumasPagadasPorCuentaDelCliente := euros 40, gastosDeTrasladoEntreIslas := euros 5 }) =
    euros 2100 := by
  decide

example : (BaseDeLaImportacion.baseImponible { valorEnAduana := euros 1000 }) = euros 1000 := by
  decide

example : (BaseDeLaImportacion.baseImponible
    { valorEnAduana := euros 1000, gravamenesDevengadosConOcasionDeLaImportacion := euros 50,
      gastosAccesoriosHastaElPrimerDestino := euros 25 }) = euros 1075 := by
  decide

example : baseLiquidableDelAIEM (euros 500) = euros 500 := by
  decide

example : baseImponibleDelAIEMEnLasEntregas
    { importe := euros 1000, envasesYEmbalajes := euros 50 } = euros 1050 := by
  decide

/-- [L20/1991 22.1] [L20/1991 22.2] [L20/1991 22.3] Las cuatro minoraciones del apartado 3 se restan
una a una, de modo que la base es la contraprestación menos su suma. -/
theorem las_cuatro_minoraciones_se_restan_todas (i x d s g : Centimos) :
    (Contraprestacion.baseImponible
        { importe := i, indemnizacionesQueNoSonContraprestacion := x,
          descuentosQueFiguranEnFactura := d, sumasPagadasPorCuentaDelCliente := s,
          gastosDeTrasladoEntreIslas := g }) = i - (x + d + s + g) := by
  simp [Contraprestacion.baseImponible, Nat.add_assoc]

/-- [L20/1991 22.3] Las minoraciones no dejan la base en negativo: con más descuento que importe la
base se queda en cero. -/
theorem el_descuento_mayor_que_el_importe_deja_la_base_en_cero (d : Centimos) :
    (Contraprestacion.baseImponible { importe := 0, descuentosQueFiguranEnFactura := d }) = 0 := by
  simp [Contraprestacion.baseImponible]

/-- [L20/1991 25] La base de la importación es exactamente la suma del valor en aduana, los gravámenes
devengados con la importación y los gastos accesorios. -/
theorem la_base_de_la_importacion_suma_sus_tres_componentes (v g a : Centimos) :
    (BaseDeLaImportacion.baseImponible
        { valorEnAduana := v, gravamenesDevengadosConOcasionDeLaImportacion := g,
          gastosAccesoriosHastaElPrimerDestino := a }) = v + g + a := by
  simp [BaseDeLaImportacion.baseImponible]

/-- [L20/1991 79] El AIEM no tiene contraprestación propia: la base de sus entregas es, término a
término, la del IGIC. -/
theorem la_base_del_aiem_en_las_entregas_es_la_del_igic (c : Contraprestacion) :
    baseImponibleDelAIEMEnLasEntregas c = Contraprestacion.baseImponible c := rfl

/-- [L20/1991 22] [L20/1991 79] Si no queda contraprestación tampoco hay base en el arbitrio: los dos
impuestos caen juntos sobre la misma operación. -/
theorem sin_contraprestacion_tampoco_hay_base_en_el_aiem (c : Contraprestacion)
    (h : Contraprestacion.baseImponible c = 0) : baseImponibleDelAIEMEnLasEntregas c = 0 := by
  rw [la_base_del_aiem_en_las_entregas_es_la_del_igic]
  exact h

/-! ## Los tipos del IGIC y el devengo -/

example : numeroDeClasesDeTipoDelIGIC = 4 := by
  decide

example : articulosCanariosDeLosTiposDelIGIC.primero = 51 := by
  decide

example : articulosCanariosDeLosTiposDelIGIC.ultimo = 61 := by
  decide

example : articulosCanariosDeLosTiposDelIGIC.numeroDeArticulos = 11 := by
  decide

example : articulosCanariosDeLosRegimenesEspecialesDelIGIC.numeroDeArticulos = 48 := by
  decide

example : articulosSinContenidoDeLosRegimenesEspeciales.numeroDeArticulos = 9 := by
  decide

example : tiposDeTrabajo.tipoDe .tipoReducido = 1 := by
  decide

example : cuotaDelIGIC tiposDeTrabajo .tipoGeneral (euros 1000) = euros 20 := by
  decide

example : cuotaDelIGIC tiposDeTrabajo .tipoCero (euros 1000) = 0 := by
  decide

example : cuotaDelIGIC tiposDeTrabajo .tipoGeneral (euros 1) = 2 := by
  decide

example : cuotaDelIGIC tiposDeTrabajo .tipoGeneral 49 = 0 := by
  decide

example : cuotaDelIGIC tiposDeTrabajo .tipoGeneral 50 = 1 := by
  decide

example : cuotaDelIGIC { tiposDeTrabajo with tipoGeneral := 7 } .tipoGeneral (euros 1000) = euros 70 := by
  decide

example : fasesDelAIEM = 1 := by
  decide

example : fasesDelIGIC = none := by
  decide

example : elIGICGravaEnTodasLasFases = true := by
  decide

example : elArticulo50EstaSinContenido = true := by
  decide

example : umbralDelRegimenSimplificadoDelAIEM = none := by
  decide

example : elSimplificadoDelAIEMSeDeterminaPorModulos = true := by
  decide

example : MomentoDelDevengo.deUnPagoAnticipado true = .cobroAnticipado := by
  decide

example : MomentoDelDevengo.deUnPagoAnticipado false = .puestaADisposicionDelAdquirente := by
  decide

example : MomentoDelDevengo.deUnaImportacion false = .entradaEfectivaEnElArchipielago := by
  decide

example : MomentoDelDevengoDelAIEM.conPagoAnticipado false = .puestaADisposicionDelAdquirente := by
  decide

example : sePerdioElDerechoALaRepercusion 12 = false := by
  decide

example : sePerdioElDerechoALaRepercusion 13 = true := by
  decide

example : sujetoPasivoDeLaImportacion true true = .viajero := by
  decide

example : sujetoPasivoDeLaImportacion false false = .propietario := by
  decide

example : seInvierteEnLaEntregaDeMovilesYTabletas false (euros 10000) = false := by
  decide

example : seInvierteEnLaEntregaDeMovilesYTabletas false (euros 10001) = true := by
  decide

example : seInvierteEnLaEntregaDeMovilesYTabletas true 1 = true := by
  decide

example : estaEstablecidoEnCanarias false false false = false := by
  decide

example : estaEstablecidoEnCanarias false true false = true := by
  decide

example : CondicionesDeLaInversion.seInvierte
    { quienRealizaLaOperacionNoEstaEstablecido := true, elDestinatarioEstaEstablecido := true } = true := by
  decide

example : CondicionesDeLaInversion.seInvierte
    { quienRealizaLaOperacionNoEstaEstablecido := true, elDestinatarioEstaEstablecido := true,
      esArrendamientoDeInmuebleSujetoYNoExento := true } = false := by
  decide

example : ({} : Criterios).elTopeDeCincuentaPuestosSeCuentaSobreLaPlantillaTotal = true := by
  decide

example : ({} : Criterios).elDiezPorCientoDeLaProrrataEsRelativoYNoEnPuntos = true := by
  decide

/-- [L20/1991 27] El tipo cero genera cuota nula sea cual sea la base: es la única clase cuyo efecto
sobre la cuota está determinado sin conocer la cuantía que fije la ley canaria. -/
theorem el_tipo_cero_no_genera_cuota (t : TiposDelIGIC) (b : Centimos) (h : t.tipoCero = 0) :
    cuotaDelIGIC t .tipoCero b = 0 := by
  simp [cuotaDelIGIC, TiposDelIGIC.tipoDe, aplicarPorcentaje, h]

/-- [L20/1991 27] Con un tipo que no pasa del 100 por cien la cuota no supera la base, sea cual sea la
clase de operación y la cuantía que fije la ley canaria. -/
theorem la_cuota_no_supera_la_base (t : TiposDelIGIC) (c : ClaseDeTipoDelIGIC) (b : Centimos)
    (h : t.tipoDe c ≤ 100) : cuotaDelIGIC t c b ≤ b := by
  unfold cuotaDelIGIC
  exact aplicarPorcentaje_no_aumenta_el_importe b (t.tipoDe c) h

/-- [L20/1991 2] La Ley 20/1991 no cifra en ningún precepto el número de fases del IGIC: no hay
ningún natural que sea ese número. -/
theorem el_igic_no_tiene_numero_de_fases_en_la_ley (n : Nat) : fasesDelIGIC ≠ some n := by
  unfold fasesDelIGIC
  simp

/-- [L20/1991 20.Uno.4] El derecho a repercutir se conserva exactamente doce meses: el mes trece ya
está fuera del plazo. -/
theorem el_derecho_a_repercutir_se_pierde_pasado_el_anio (m : Nat) :
    sePerdioElDerechoALaRepercusion m = true ↔ 12 < m := by
  unfold sePerdioElDerechoALaRepercusion plazoParaRepercutirEnMeses
  exact decide_eq_true_iff

/-- [L20/1991 18.Dos] El cobro anticipado no adelanta el devengo al pago: lo sitúa en el cobro, que es
un momento distinto de la puesta a disposición. -/
theorem el_cobro_anticipado_no_es_la_puesta_a_disposicion :
    MomentoDelDevengo.deUnPagoAnticipado true ≠ .puestaADisposicionDelAdquirente := by
  decide

/-- [L20/1991 19.1.2.º.i)] El umbral de 10.000 euros de los móviles es estricto: una factura de
exactamente 10.000 euros no invierte el sujeto pasivo. -/
theorem diez_mil_euros_justos_no_invierten_el_sujeto_pasivo :
    seInvierteEnLaEntregaDeMovilesYTabletas false umbralDeLaInversionEnMovilesYTabletas = false := by
  decide

/-! ## El AIEM: tipos, cigarrillos y exenciones -/

example : tipoEspecificoPorMilCigarrillos = 600 := by
  decide

example : cuotaEspecificaDeLosCigarrillos 100 = 0 := by
  decide

example : cuotaEspecificaDeLosCigarrillos 166 = 0 := by
  decide

example : cuotaEspecificaDeLosCigarrillos 167 = euros 1 := by
  decide

example : cuotaEspecificaDeLosCigarrillos 999 = euros 5 := by
  decide

example : cuotaEspecificaDeLosCigarrillos 1000 = euros 6 := by
  decide

example : cuotaDeLosCigarrillos (euros 5) 999 = euros 5 := by
  decide

example : cuotaDeLosCigarrillos (euros 5) 1000 = euros 6 := by
  decide

example : cuotaDeLosCigarrillos (euros 6) 100 = euros 6 := by
  decide

example : cuotaDeLosCigarrillos 0 100 = 0 := by
  decide

example : tipoDelAIEM true 5 = 5 := by
  decide

example : tipoDelAIEM false 7 = 7 := by
  decide

example : tipoAplicableALaOperacion 5 7 = 5 := by
  decide

example : ParteDelAnexo.contenidoReal.esActualizableFormalmente = false := by
  decide

example : procedeLaActualizacionDeLosAnexos false = false := by
  decide

example : hortalizaFrescaExentaDelAIEM true = false := by
  decide

example : productoExentoDelAIEM false true = true := by
  decide

example : productoExentoDelAIEM false false = false := by
  decide

example : combustibleExentoDelAIEM false true false = true := by
  decide

example : combustibleExentoDelAIEM false false false = false := by
  decide

example : prensaExentaDelAIEM true = false := by
  decide

example : productoParaCeliacosExentoDelAIEM false = false := by
  decide

example : exentaDelAIEMPorSalidaDelArchipielago .peninsulaYBaleares = true := by
  decide

example : exentaDelAIEMPorSalidaDelArchipielago .canarias = false := by
  decide

example : exentaDelAIEMPorSalidaDelArchipielago .tercerosPaises = true := by
  decide

example : exentaDelAIEMPorRegimenAduanero false = false := by
  decide

example : (27 : Nat) ∈ numerosDelArticulo14QueSeTrasladanAlAIEM := by
  decide

example : (26 : Nat) ∉ numerosDelArticulo14QueSeTrasladanAlAIEM := by
  decide

example : (37 : Nat) ∈ numerosDelArticulo14NoTrasladadosAlAIEM := by
  decide

example : numerosDelArticulo14QueSeTrasladanAlAIEM.length = 25 := by
  decide

example : numerosDelArticulo14NoTrasladadosAlAIEM.length = 15 := by
  decide

example : numerosDelArticulo14DelApartado2QueSeTrasladanAlAIEM.length = 5 := by
  decide

example : apartadosDelArticulo2DeLaLeyCanaria4QueEximeElArticulo73.length = 3 := by
  decide

example : RequisitosDelArticulo73.seCumplen
    { elBienEstaEnElAnexoI := true, seSolicitaLaExencion := true,
      seCumplenLosRequisitosDelArticulo14 := true } = true := by
  decide

example : RequisitosDelArticulo73.seCumplen
    { elBienEstaEnElAnexoI := true, seSolicitaLaExencion := true } = false := by
  decide

example : seRepercuteElAIEMPeseALaExencion true false = false := by
  decide

example : seRepercuteElAIEMPeseALaExencion true true = true := by
  decide

example : procedeLaDevolucionDelAIEM false false = false := by
  decide

example : esDevolubleLaCuotaDeImportacion true false = false := by
  decide

example : esDevolubleLaCuotaDeImportacion true true = true := by
  decide

example : laDevolucionDelAIEMGeneraInteresesDeDemora = false := by
  decide

/-- [L20/1991 83.2] La cuota del tipo específico crece con el número de cigarrillos: el tramo de seis
euros por mil es monótono. -/
theorem la_cuota_especifica_crece_con_los_cigarrillos (u v : Nat) (h : u ≤ v) :
    cuotaEspecificaDeLosCigarrillos u ≤ cuotaEspecificaDeLosCigarrillos v := by
  unfold cuotaEspecificaDeLosCigarrillos euros
  exact Nat.mul_le_mul_right 100 (Nat.div_le_div_right (Nat.mul_le_mul_left 6 h))

/-- [L20/1991 83.2] Por debajo de 167 cigarrillos el tipo específico no llega a un euro: la cuota es
cero porque el tramo se cobra por mil unidades. -/
theorem por_debajo_de_ciento_sesenta_y_siete_cigarrillos_no_hay_cuota_especifica (u : Nat)
    (h : 6 * u < 1000) : cuotaEspecificaDeLosCigarrillos u = 0 := by
  unfold cuotaEspecificaDeLosCigarrillos euros
  rw [Nat.div_eq_of_lt h, Nat.zero_mul]

/-- [L20/1991 83.2] La cuota de los cigarrillos nunca baja de la que corresponde al Anexo IV: el tipo
específico sólo puede elevarla. -/
theorem el_anexo_iv_nunca_se_rebaja (c : Centimos) (u : Nat) : c ≤ cuotaDeLosCigarrillos c u :=
  Nat.le_max_left c _

/-- [L20/1991 73.1] [L20/1991 14.3.27] La franquicia de viajeros del art. 14.3.27 es uno de los
números que el art. 73.1 traslada al AIEM, mientras que los dos números anteriores no lo son: lo que
está exento en la importación del IGIC no lo está forzosamente en la del arbitrio. -/
theorem la_franquicia_de_viajeros_es_de_las_que_el_aiem_traslada :
    (27 : Nat) ∈ numerosDelArticulo14QueSeTrasladanAlAIEM ∧
      (26 : Nat) ∉ numerosDelArticulo14QueSeTrasladanAlAIEM ∧
        (25 : Nat) ∉ numerosDelArticulo14QueSeTrasladanAlAIEM := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- [L20/1991 73.1] Las dos listas del art. 73.1 no se solapan: ningún número del art. 14 se traslada
al AIEM y se deja de trasladar a la vez. -/
theorem las_dos_listas_del_articulo_73_no_se_solapan :
    numerosDelArticulo14QueSeTrasladanAlAIEM.all
        (fun n => !decide (n ∈ numerosDelArticulo14NoTrasladadosAlAIEM)) = true := by
  decide

/-- [L20/1991 71.1] El AIEM exime en un solo precepto la salida al resto del territorio nacional, a
otro Estado miembro y a terceros países; el IGIC los separa en los arts. 11 y 12. -/
theorem el_aiem_exime_las_tres_salidas_en_un_solo_precepto :
    exentaDelAIEMPorSalidaDelArchipielago .peninsulaYBaleares = true ∧
      exentaDelAIEMPorSalidaDelArchipielago .otroEstadoMiembro = true ∧
        exentaDelAIEMPorSalidaDelArchipielago .tercerosPaises = true := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- [L20/1991 70.1] La cebolla, la papa y el tomate son la excepción expresa de la exención de las
hortalizas frescas: el agrio fresco sigue exento, la hortaliza exceptuada no. -/
theorem la_cebolla_y_la_papa_tributan_y_el_agrio_no :
    productoExentoDelAIEM (hortalizaFrescaExentaDelAIEM true) false = false ∧
      productoExentoDelAIEM (hortalizaFrescaExentaDelAIEM false) false = true ∧
        productoExentoDelAIEM false true = true := by
  decide

/-! ## La Reserva para Inversiones en Canarias -/

example : porcentajeMaximoDeLaReservaParaInversiones = 90 := by
  decide

example : limiteDeLaReduccion (euros 1000) = euros 900 := by
  decide

example : limiteDeLaReduccion (euros 100) = euros 90 := by
  decide

example : limiteDeLaReduccion (euros 10) = euros 9 := by
  decide

example : limiteDeLaReduccion 1 = 0 := by
  decide

example : cuotaDeLaReduccion (euros 1000) (euros 1000) = euros 900 := by
  decide

example : cuotaDeLaReduccion (euros 1000) (euros 500) = euros 450 := by
  decide

example : cuotaDeLaReduccion (euros 100) (euros 1000) = euros 100 := by
  decide

example : baseTrasLaReduccion (euros 1000) (euros 1000) = euros 100 := by
  decide

example : baseTrasLaReduccion (euros 100) (euros 1000) = 0 := by
  decide

example : baseTrasLaReduccion (euros 1000) 0 = euros 1000 := by
  decide

example : plazoDeMaterializacionEnAnios = 3 := by
  decide

example : plazoDeMantenimientoEnAnios = 5 := by
  decide

example : plazoDeMantenimientoDelSueloEnAnios = 10 := by
  decide

example : plazoDeSustitucionEnMeses = 6 := by
  decide

example : plazoParaCrearLosPuestosDeTrabajoEnMeses = 6 := by
  decide

example : plazoDeMantenimientoDelIncrementoDePlantillaEnAnios = 5 := by
  decide

example : plazoDeMantenimientoDelIncrementoDePlantillaDelArticulo101EnAnios = 3 := by
  decide

example : ejercicioLimiteDeLaInversionAnticipada = 3 := by
  decide

example : cabeLaInversionAnticipada 0 = true := by
  decide

example : cabeLaInversionAnticipada 3 = true := by
  decide

example : cabeLaInversionAnticipada 4 = false := by
  decide

example : cabeLaSustitucion 6 = true := by
  decide

example : cabeLaSustitucion 7 = false := by
  decide

example : porcentajeDelLimiteDeLaLetraBBis = 50 := by
  decide

example : limiteDeLaLetraBBis (euros 1000) = euros 500 := by
  decide

example : porcentajeDelLimiteDeLaDeduccionEnElIRPF = 80 := by
  decide

example : deduccionEnElIRPF 20 (euros 1000) = euros 200 := by
  decide

example : limiteDeLaDeduccionEnElIRPF (euros 1000) = euros 800 := by
  decide

example : deduccionAplicableEnElIRPF 35 (euros 1000) (euros 1000) = euros 350 := by
  decide

example : deduccionAplicableEnElIRPF 90 (euros 1000) (euros 1000) = euros 800 := by
  decide

example : esIncompatibleConLasDeduccionesPorInversiones = true := by
  decide

example : cantidadAIntegrarPorIncumplimiento (euros 900) = euros 900 := by
  decide

example : admiteSuelo .letraA = true := by
  decide

example : admiteSuelo .letraB = false := by
  decide

example : admiteViviendaVacacional .letraC = false := by
  decide

example : SupuestoDeLaLetraA.diversificacionDeLaActividad.esInversionInicial = true := by
  decide

/-- [L19/1994 27.2] Cuando la base alcanza el límite del noventa por ciento, la reducción es ese
límite y lo que queda en la base es exactamente la diferencia. -/
theorem el_noventa_por_cien_deja_la_diferencia_en_la_base (b x : Centimos)
    (h : limiteDeLaReduccion x ≤ b) : baseTrasLaReduccion b x = b - limiteDeLaReduccion x := by
  unfold baseTrasLaReduccion cuotaDeLaReduccion
  rw [Nat.min_eq_right h]

/-- [L19/1994 27.2] Si el límite del noventa por ciento cubre la base entera, la reducción la anula: la
reserva no puede determinar una base negativa. -/
theorem la_reserva_anula_la_base_cuando_la_cubre (b x : Centimos) (h : b ≤ limiteDeLaReduccion x) :
    baseTrasLaReduccion b x = 0 := by
  unfold baseTrasLaReduccion cuotaDeLaReduccion
  rw [Nat.min_eq_left h, Nat.sub_self]

/-- [L19/1994 27.2] La reducción máxima crece con el beneficio no distribuido: noventa por ciento de
más beneficio es más reducción. -/
theorem la_reserva_crece_con_el_beneficio (x y : Centimos) (h : x ≤ y) :
    limiteDeLaReduccion x ≤ limiteDeLaReduccion y := by
  unfold limiteDeLaReduccion aplicarPorcentaje porcentajeMaximoDeLaReservaParaInversiones
  exact Nat.div_le_div_right (Nat.mul_le_mul_right 90 h)

/-- [L19/1994 27.2] El noventa por ciento nunca llega al cien: con cualquier beneficio positivo queda
algo en la base, de modo que la reserva no es una exención. -/
theorem la_reserva_siempre_deja_algo_en_la_base (x : Centimos) (h : 0 < x) :
    limiteDeLaReduccion x < x := by
  unfold limiteDeLaReduccion aplicarPorcentaje porcentajeMaximoDeLaReservaParaInversiones
  rw [Nat.div_lt_iff_lt_mul (by decide : 0 < 100)]
  exact Nat.mul_lt_mul_of_pos_left (by decide : 90 < 100) h

/-- [L19/1994 27.2] La reducción aplicada nunca puede reducir más de lo que hay en la base. -/
theorem la_reserva_no_reduce_mas_de_lo_que_hay (b x : Centimos) : baseTrasLaReduccion b x ≤ b := by
  unfold baseTrasLaReduccion
  exact Nat.sub_le b _

/-- [L19/1994 27.11] La inversión anticipada ampara la reserva del ejercicio de la inversión y de los
tres siguientes, y de ningún otro. -/
theorem el_plazo_de_la_inversion_anticipada_es_de_tres_ejercicios (k : Nat) :
    cabeLaInversionAnticipada k = true ↔ k ≤ 3 := by
  unfold cabeLaInversionAnticipada ejercicioLimiteDeLaInversionAnticipada
  exact decide_eq_true_iff

/-- [L19/1994 27.15] La deducción aplicable en el IRPF no supera nunca la que resulta del tipo medio: el
límite del ochenta por ciento sólo recorta, no amplía. -/
theorem la_deduccion_aplicable_no_supera_la_del_tipo_medio (t : Porcentaje) (d c : Centimos) :
    deduccionAplicableEnElIRPF t d c ≤ deduccionEnElIRPF t d := by
  unfold deduccionAplicableEnElIRPF
  exact Nat.min_le_left _ _

/-- [L19/1994 27.16] Regularizar por incumplimiento devuelve a la base exactamente la reducción que se
había aplicado: no hay penalización añadida en la cantidad a integrar. -/
theorem la_regularizacion_devuelve_lo_reducido (b x : Centimos) :
    cantidadAIntegrarPorIncumplimiento (cuotaDeLaReduccion b x) = cuotaDeLaReduccion b x := rfl

/-- [L19/1994 27.4.A] [L19/1994 27.4.C] La vivienda vacacional no es inversión apta en ninguna de las
letras que admiten inmuebles. -/
theorem la_vivienda_vacacional_no_es_apta_en_ninguna_letra (i : InversionApta) :
    admiteViviendaVacacional i = false := rfl

/-! ## La Zona Especial Canaria -/

example : tipoDeGravamenEspecialDeLaZEC = 4 := by
  decide

example : inversionMinimaDeLaZEC .granCanaria = euros 100000 := by
  decide

example : inversionMinimaDeLaZEC .tenerife = euros 100000 := by
  decide

example : inversionMinimaDeLaZEC .laGomera = euros 50000 := by
  decide

example : inversionMinimaDeLaZEC .fuerteventura = euros 50000 := by
  decide

example : empleoMinimoDeLaZEC .granCanaria = 5 := by
  decide

example : empleoMinimoDeLaZEC .tenerife = 5 := by
  decide

example : empleoMinimoDeLaZEC .elHierro = 3 := by
  decide

example : empleoMinimoDeLaZEC .laPalma = 3 := by
  decide

example : plazoDeInversionDeLaZECEnAnios = 2 := by
  decide

example : plazoParaCrearElEmpleoDeLaZECEnMeses = 6 := by
  decide

example : aniosDeDisfruteDeLosIncentivosTrasLaVigenciaDelReglamento = 6 := by
  decide

example : baseMinimaDelTipoEspecialDeLaZEC = euros 1800000 := by
  decide

example : importeAdicionalPorPuestoDeTrabajoDeLaZEC = euros 500000 := by
  decide

example : puestosDeTrabajoDelTopeDeLaZEC = 50 := by
  decide

example : limitePorCreacionDeEmpleo {} 5 5 = euros 1800000 := by
  decide

example : limitePorCreacionDeEmpleo {} 5 6 = euros 2300000 := by
  decide

example : limitePorCreacionDeEmpleo {} 5 4 = euros 1800000 := by
  decide

example : limitePorCreacionDeEmpleo {} 5 50 = euros 24300000 := by
  decide

example : limitePorCreacionDeEmpleo {} 5 53 = euros 24300000 := by
  decide

example : limitePorCreacionDeEmpleo
    { elTopeDeCincuentaPuestosSeCuentaSobreLaPlantillaTotal := false } 5 53 =
    euros 25800000 := by
  decide

example : tramosAdicionalesDeLaZEC {} 5 53 = 45 := by
  decide

example : tramosAdicionalesDeLaZEC
    { elTopeDeCincuentaPuestosSeCuentaSobreLaPlantillaTotal := false } 5 53 = 48 := by
  decide

example : baseAGravamenEspecial {} (euros 1000000) 100 5 5 = euros 1000000 := by
  decide

example : baseAGravamenEspecial {} (euros 10000000) 30 5 5 = euros 1800000 := by
  decide

example : cuotaDeLaEntidadZEC {} (euros 1000000) 100 5 5 = euros 40000 := by
  decide

example : cuotaDeLaEntidadZEC {} (euros 100000) 50 5 5 = euros 2000 := by
  decide

example : porcentajeDeLaBaseImponibleDeLaZEC 1 3 = 34 := by
  decide

example : porcentajeDeLaBaseImponibleDeLaZEC 2 3 = 67 := by
  decide

example : porcentajeDeLaBaseImponibleDeLaZEC 3 7 = 43 := by
  decide

example : porcentajeDeLaBaseImponibleDeLaZEC 1 7 = 15 := by
  decide

example : porcentajeDeLaBaseImponibleDeLaZEC 1 1000 = 1 := by
  decide

example : porcentajeDeLaBaseImponibleDeLaZEC 0 100 = 0 := by
  decide

example : porcentajeDeLaBaseImponibleDeLaZEC 0 0 = 0 := by
  decide

example : porcentajeDelLimiteDeLaMinoracionDeLaCuota = 30 := by
  decide

example : limiteDeLaMinoracionDeLaCuota (euros 1000) = euros 300 := by
  decide

example : seEntiendeRealizadaEnLaZEC true = false := by
  decide

example : exentaEnElITPAJD true false = false := by
  decide

example : exentaLaOperacionSocietariaEnElITPAJD true = false := by
  decide

example : exentaDelIGICPorEntreEntidadesDeLaZEC true true = true := by
  decide

example : exentaDelIGICPorEntreEntidadesDeLaZEC true false = false := by
  decide

example : exentaLaImportacionDeLaEntidadDeLaZEC false = false := by
  decide

example : RequisitosDeLaEntidadZEC.esInscribible
    { domicilioSocialYSedeDeDireccionEfectivaEnLaZEC := true, administradorResidenteEnCanarias := true,
      objetoSocialDeActividadesDelAnexo := true, alcanzaLaInversionMinima := true,
      alcanzaElEmpleoMinimo := true } = false := by
  decide

example : sePuedePrescindirDeLaInversionMinima true = true := by
  decide

example : sePuedePrescindirDeLaInversionMinima false = false := by
  decide

/-- [L19/1994 31.2.e] Las islas mayores —Gran Canaria y Tenerife— exigen cinco puestos de trabajo. -/
theorem las_islas_mayores_exigen_el_empleo_maximo (i : Isla) (h : i.esMayor = true) :
    empleoMinimoDeLaZEC i = 5 := by
  cases i <;> simp_all [Isla.esMayor, empleoMinimoDeLaZEC]

/-- [L19/1994 31.2.e] Las cinco islas menores exigen tres puestos de trabajo, ni uno más. -/
theorem las_islas_menores_exigen_tres_empleos (i : Isla) (h : i.esMayor = false) :
    empleoMinimoDeLaZEC i = 3 := by
  cases i <;> simp_all [Isla.esMayor, empleoMinimoDeLaZEC]

/-- [L19/1994 31.2.d] La inversión mínima es la de las islas mayores en las mayores y la mitad en las
demás: la isla decide la cuantía. -/
theorem la_inversion_minima_depende_de_la_isla (i : Isla) :
    inversionMinimaDeLaZEC i = (if i.esMayor then euros 100000 else euros 50000) := by
  cases i <;> decide

/-- [L19/1994 31.2.d] [L19/1994 31.2.e] Las dos islas mayores exigen el doble de inversión y dos
puestos más que las cinco menores. -/
theorem las_islas_mayores_exigen_el_doble_de_inversion_y_dos_empleos_mas (i j : Isla)
    (hm : i.esMayor = true) (hn : j.esMayor = false) :
    inversionMinimaDeLaZEC i = 2 * inversionMinimaDeLaZEC j ∧
      empleoMinimoDeLaZEC i = empleoMinimoDeLaZEC j + 2 := by
  cases i <;> cases j <;>
    simp_all [Isla.esMayor, inversionMinimaDeLaZEC, empleoMinimoDeLaZEC, euros] <;> decide

/-- [L19/1994 43] La cuota de una entidad de la ZEC no pasa del cuatro por ciento de la base imponible:
el tipo especial se aplica a la base a la que alcanza y nunca a más. -/
theorem la_cuota_de_la_zec_no_pasa_del_cuatro_por_cien (c : Criterios) (b : Centimos)
    (p : Porcentaje) (m q : Nat) (hp : p ≤ 100) :
    cuotaDeLaEntidadZEC c b p m q ≤ aplicarPorcentaje b 4 := by
  have hbase : baseAGravamenEspecial c b p m q ≤ b :=
    Nat.le_trans (el_tipo_especial_no_alcanza_mas_que_el_porcentaje_de_la_base c b p m q)
      (aplicarPorcentaje_no_aumenta_el_importe b p hp)
  unfold cuotaDeLaEntidadZEC tipoDeGravamenEspecialDeLaZEC aplicarPorcentaje
  exact Nat.div_le_div_right (Nat.mul_le_mul_right 4 hbase)

/-- [L19/1994 44.6] El tipo especial se aplica como mucho a la parte de base que da el porcentaje de
operaciones realizadas en la ZEC: no alcanza nunca a la base entera si ese porcentaje es menor. -/
theorem el_tipo_especial_se_queda_en_la_parte_de_la_zec (c : Criterios) (b : Centimos)
    (p : Porcentaje) (m q : Nat) : baseAGravamenEspecial c b p m q ≤ b * p / 100 := by
  unfold baseAGravamenEspecial aplicarPorcentaje
  exact Nat.min_le_left _ _

/-- [L19/1994 44.6] Con la plantilla por debajo del mínimo no se reconoce ningún tramo adicional: el
límite se queda en los 1.800.000 euros, porque los 500.000 se pagan «por cada puesto que exceda». -/
theorem sin_exceso_de_plantilla_no_hay_tramo_adicional (c : Criterios) (m p : Nat) (h : p ≤ m) :
    limitePorCreacionDeEmpleo c m p = baseMinimaDelTipoEspecialDeLaZEC := by
  unfold limitePorCreacionDeEmpleo tramosAdicionalesDeLaZEC
  rw [Nat.sub_eq_zero_of_le h]
  split <;> simp

/-- [L19/1994 44.4] El porcentaje de la base que corresponde a la ZEC se redondea al alza: con una
tercera parte de operaciones se aplica el tipo especial al 34 por ciento, no al 33. -/
theorem el_porcentaje_de_la_zec_se_redondea_hacia_arriba :
    porcentajeDeLaBaseImponibleDeLaZEC 1 3 = 34 ∧ porcentajeDeLaBaseImponibleDeLaZEC 2 3 = 67 := by
  decide

/-- [L19/1994 44.4] El porcentaje nunca pasa del cien cuando las operaciones en la ZEC no superan los
ingresos totales. -/
theorem el_porcentaje_de_la_zec_no_pasa_del_cien (n d : Centimos) (hd : 0 < d) (hnd : n ≤ d) :
    porcentajeDeLaBaseImponibleDeLaZEC n d ≤ 100 :=
  la_prorrata_general_no_pasa_del_cien n d hd hnd

/-- [L19/1994 31.2] Sin el requisito de inversión mínima no hay inscripción en el Registro Oficial de
Entidades de la ZEC, aunque se cumplan los otros cinco. -/
theorem sin_inversion_no_hay_inscripcion (r : RequisitosDeLaEntidadZEC)
    (h : r.alcanzaLaInversionMinima = false) : r.esInscribible = false := by
  simp [RequisitosDeLaEntidadZEC.esInscribible, h]

/-- [L19/1994 31.2] Sin el requisito de empleo mínimo tampoco hay inscripción: los dos requisitos
cuantitativos son independientes y los dos necesarios. -/
theorem sin_empleo_no_hay_inscripcion (r : RequisitosDeLaEntidadZEC)
    (h : r.alcanzaElEmpleoMinimo = false) : r.esInscribible = false := by
  simp [RequisitosDeLaEntidadZEC.esInscribible, h]

/-- [L19/1994 44.7] Una operación con residente en jurisdicción no cooperativa no se entiende realizada
en la ZEC y, por tanto, queda fuera del tipo especial. -/
theorem las_operaciones_con_paraisos_no_disfrutan_del_tipo_especial :
    seEntiendeRealizadaEnLaZEC true = false := by
  decide

/-- [L19/1994 46.b)] La disolución es la única operación societaria de una entidad de la ZEC que
tributa por el ITP y AJD. -/
theorem solo_la_disolucion_tributa_por_operaciones_societarias :
    exentaLaOperacionSocietariaEnElITPAJD true = false := by
  decide

/-! ## Liquidaciones encadenadas -/

/-- [L20/1991 22] [L20/1991 27] La cuota del IGIC se calcula sobre la contraprestación con accesorios y
descuentos, y no sobre el importe nominal: 1.000 euros con 100 de portes y 50 de descuento dan 1.050 de
base y, al tipo general de trabajo del 2 por ciento, 21 euros. -/
example : cuotaDelIGIC tiposDeTrabajo .tipoGeneral
    (Contraprestacion.baseImponible
      { importe := euros 1000, comisionesPortesYTransportes := euros 100,
        descuentosQueFiguranEnFactura := euros 50 }) = euros 21 := by
  decide

/-- [L19/1994 27.2] La reserva se aplica después de la base del IGIC: sobre 1.050 euros de base y
1.000 de beneficio no distribuido, la reducción de 900 deja 150 en la base. -/
example : baseTrasLaReduccion
    (Contraprestacion.baseImponible
      { importe := euros 1000, comisionesPortesYTransportes := euros 100,
        descuentosQueFiguranEnFactura := euros 50 }) (euros 1000) = euros 150 := by
  decide

/-- [L19/1994 43] [L19/1994 44.6] Una entidad de la ZEC con 1.000.000 de base y el mínimo de empleo
paga 40.000 euros al 4 por ciento. -/
example : cuotaDeLaEntidadZEC {} (euros 1000000) 100 5 5 = euros 40000 := by
  decide

/-- [L19/1994 44.6] Con la misma base y diez puestos de trabajo en Tenerife el límite sube a
4.300.000 euros, de modo que la base entera queda dentro del tipo especial y la cuota no cambia. -/
example : cuotaDeLaEntidadZEC {} (euros 1000000) 100 5 10 = euros 40000 := by
  decide

/-- [L19/1994 44.6] Una base de 5.000.000 con el empleo mínimo se corta en 1.800.000: la cuota es de
72.000 euros y no del 4 por ciento de la base entera. -/
example : cuotaDeLaEntidadZEC {} (euros 5000000) 100 5 5 = euros 72000 := by
  decide

/-- [L20/1991 79] [L20/1991 83] La misma entrega que soporta 21 euros de IGIC soporta la cuota del
AIEM sobre idéntica base: el arbitrio no reconstruye la contraprestación. Al 5 por ciento del Anexo IV,
1.050 euros de base dan 52,50 euros, o sea 5.250 céntimos. -/
example : aplicarPorcentaje
    (baseImponibleDelAIEMEnLasEntregas
      { importe := euros 1000, comisionesPortesYTransportes := euros 100,
        descuentosQueFiguranEnFactura := euros 50 }) (tipoDelAIEM false 5) = 5250 := by
  decide

/-- [L20/1991 83.2] El tipo específico de los cigarrillos se calcula por mil unidades: 1.000
cigarrillos con una cuota del Anexo IV de 5 euros pagan 6, y 2.000 pagan 12. -/
theorem el_tipo_especifico_escala_por_mil_unidades :
    cuotaDeLosCigarrillos (euros 5) 1000 = euros 6 ∧ cuotaDeLosCigarrillos (euros 5) 2000 = euros 12 := by
  decide

end LeyEspanola.Pruebas.AdversarialesCanarias
