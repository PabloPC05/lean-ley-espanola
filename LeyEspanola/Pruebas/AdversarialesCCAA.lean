import LeyEspanola.FinanciacionCCAA.LOFCA
import LeyEspanola.FinanciacionCCAA.CesionTributos
import LeyEspanola.FinanciacionCCAA.ConciertoVasco

/-!
# Pruebas adversariales de la financiación autonómica

Casos límite, trampas jurídicas y propiedades de seguridad sobre los tres módulos de
`LeyEspanola/FinanciacionCCAA/`:

* `LOFCA.lean` — Ley Orgánica 8/1980, de 22 de septiembre, de Financiación de las Comunidades
  Autónomas (`BOE-A-1980-21166`).
* `CesionTributos.lean` — Ley 22/2009, de 18 de diciembre, por la que se regula el sistema de
  financiación de las Comunidades Autónomas de régimen común y Ciudades con Estatuto de Autonomía y
  se modifican determinadas normas tributarias (`BOE-A-2009-20375`).
* `ConciertoVasco.lean` — Ley 12/2002, de 23 de mayo, por la que se aprueba el Concierto Económico con
  la Comunidad Autónoma del País Vasco (`BOE-A-2002-9969`).

Cada caso se escribe contra el texto oficial, no contra los `example` del módulo probado: se busca la
frontera exacta —la Comunidad que queda justo dentro y la que queda justo fuera— y la propiedad que
debe valer para todo dato.

Los importes van en céntimos de euro (`euros n` = `n * 100`), los porcentajes en tanto por ciento
entero y los repartos, índices de consumo e índices de imputación del cupo en puntos básicos
(`10000 = 100 %`), como en `LeyEspanola.FinanciacionCCAA.Tipos`.

Criterio de las fronteras: la LOFCA dice «con el límite máximo del 50 por ciento», «no podrá exceder
del 25 por ciento», «el 22,5 por ciento», «se desvíe del nivel medio», «supere en, al menos, un 50 por
ciento»; el Concierto dice «hubiera excedido de 12 millones de euros», «no podrá exceder en más del 15
por ciento», «una alteración de, al menos, 15 puntos porcentuales». El límite entra en el efecto
cuando el texto usa «no exceda», «no podrá exceder de», «al menos» o «hasta», y queda fuera cuando usa
«exceda de», «supere», «más de» o «inferior a». Cada caso lleva en su comentario la lectura que aplica.

Las bifurcaciones interpretativas del módulo se prueban por los dos lados, con el `Criterios`
correspondiente: la desviación que activa la garantía del art. 15.Uno
(`desviacionSoloPorDefecto`), la compensación local como condición de validez del tributo propio
(`compensacionLocalComoCondicionDeValidez`), el depósito de residuos como Impuesto Especial a efectos
de recargo (`depositoDeResiduosEsImpuestoEspecial`), la presión fiscal «equivalente»
(`presionFiscalEquivalenteAdmitePresionSuperior`), la carga financiera del art. 14.Dos.b) que incluye
o no la deuda viva (`cargaFinancieraIncluyeDeudaViva`) y el límite del art. 51 de la Ley 22/2009 leído
en puntos o en porcentaje (`iedmtIncrementoRelativo`).

Cobertura: 311 comprobaciones `example ... := by decide` y 25 teoremas de invariantes repartidos en doce
bloques —once por bloques de preceptos y uno final con liquidaciones encadenadas que van del cupo bruto
al cupo líquido y de ahí a la cuota de cada Administración, y del índice de consumo al rendimiento
cedido—.

Sobre el Fondo de Competitividad: la Ley 22/2009 lo creó en su art. 2 y la Ley 22/2013 lo suprimió con
efectos desde 2014, de modo que no hay precepto vigente que formalizar y el módulo no lo modela. Lo que
queda de la nivelación se prueba donde está: el Fondo de Garantía de Servicios Públicos Fundamentales
(LOFCA art. 15), el Fondo de Suficiencia Global (LOFCA art. 13) y el Fondo de Compensación con su
Complementario (LOFCA art. 16).

Lo que las pruebas dejan a la vista en los módulos probados, sin corregirlo aquí:

* `ComponentesCedidosIRPF.parteCedida` resta la minoración con `Nat.sub`, de modo que unas deducciones
  por doble imposición superiores a la cuota líquida autonómica dejan la parte cedida en cero y no en
  un saldo negativo. Es una frontera que la ley no alcanza —las deducciones no superan la cuota— y se
  prueba como tal en el bloque 8.
* `AutoliquidacionComplementaria.aIngresar` trunca igual: si la cuota con la residencia que se mantiene
  es inferior a la ingresada, el resultado no es un saldo a devolver sino cero más los intereses.
* `cupoLiquido` trunca en cero cuando las compensaciones del art. 56 superan el cupo bruto, y
  `importeDeLasCargasNoAsumidas` trunca en cero cuando la asignación de las competencias asumidas supera
  el total de gastos del Presupuesto del Estado.
* `territorioDeLaUnidadFamiliar` rompe el empate de bases liquidables a favor del primer miembro que
  recibe, mientras que el mismo empate en `puntoConexionUnidadFamiliar` (Ley 22/2009 art. 30.3) deja el
  punto de conexión sin determinar: dos criterios distintos para el mismo empate, uno en cada módulo.
* `mismosRecursosPorHabitante` compara por productos cruzados, de modo que dos Comunidades sin población
  y sin recursos del Fondo resultan «iguales» por vacuidad.
-/

namespace LeyEspanola.Pruebas.AdversarialesCCAA

open LeyEspanola.FinanciacionCCAA

/-! ## 1. Aritmética de base y territorio (Tipos) -/

/-- `euros` pasa a céntimos multiplicando por cien. -/
example : euros 1 = 100 := by decide

/-- El 58 % de 1.000 € se trunca al céntimo: 580 € exactos. -/
example : aplicarPorcentaje (euros 1000) 58 = euros 580 := by decide

/-- Frontera por abajo: el 50 % de un céntimo es cero, porque la división entera trunca. -/
example : aplicarPorcentaje 1 50 = 0 := by decide

/-- 624 puntos básicos sobre 1.000 € son 62,40 €, no 62 € ni 63 €. -/
example : aplicarPuntosBasicos (euros 1000) 624 = 6240 := by decide

/-- Frontera por abajo en puntos básicos: 9.999 sobre un céntimo también es cero. -/
example : aplicarPuntosBasicos 1 9999 = 0 := by decide

/-- El País Vasco no es de régimen común. -/
example : ComunidadAutonoma.paisVasco.esRegimenComun = false := by decide

/-- Navarra tampoco. -/
example : ComunidadAutonoma.navarra.esRegimenComun = false := by decide

/-- Canarias sí es de régimen común a efectos de la Ley 22/2009: su régimen económico y fiscal propio
es una disposición adicional, no una exclusión del sistema. -/
example : ComunidadAutonoma.canarias.esRegimenComun = true := by decide

/-! ## 2. LOFCA arts. 1 a 3: autonomía, principios y Consejo de Política Fiscal y Financiera -/

section LOFCA

open LeyEspanola.FinanciacionCCAA.LOFCA

/-- [LOFCA 1.1] Sin competencia atribuida por la Ley o el Estatuto no hay autonomía financiera. -/
example : hayAutonomiaFinanciera false = false := by decide

/-- [LOFCA 1.2] La financiación se rige por tres clases de norma: la LOFCA, los Estatutos y las leyes
ordinarias y reglamentos. -/
example : normasDeFinanciacion.length = 3 := by decide

/-- [LOFCA 2.1] Las letras a) a g) son siete principios de coordinación. -/
example : principiosDeCoordinacion.length = 7 := by decide

/-- [LOFCA 2.1.b] El equilibrio económico y la estabilidad presupuestaria los garantiza el Estado. -/
example : titularDeLaGarantiaDelEquilibrioEconomico = .estado := by decide

/-- [LOFCA 2.1.c] Nivel base equivalente: dos Comunidades con niveles distintos rompen la equivalencia
aunque la tercera coincida con la primera. -/
example : mismoNivelEnTodasLasComunidades [100, 100, 90] = false := by decide

/-- [LOFCA 2.1.c] Un nivel idéntico en todas, sí. -/
example : mismoNivelEnTodasLasComunidades [100, 100, 100] = true := by decide

/-- [LOFCA 2.1.c] Frontera por vacuidad: una lista vacía no rompe la equivalencia. -/
example : mismoNivelEnTodasLasComunidades [] = true := by decide

/-- [LOFCA 2.1.g] El quinquenio de la lealtad institucional son cinco años. -/
example : aniosDelQuinquenio = 5 := by decide

/-- [LOFCA 2.2] La compensación del impacto se valora al quinquenio siguiente. -/
example : quinquenioDeLaCompensacion 2 = 3 := by decide

/-- [LOFCA 2.3] El mismo tratamiento fiscal es una igualdad, no una implicación en un sentido. -/
example : mismoTratamientoFiscalQueElEstado true false = false := by decide

/-- [LOFCA 3.1] El Consejo tiene dos miembros por el Estado. -/
example : miembrosDelEstadoEnElCPFF = 2 := by decide

/-- [LOFCA 3.1] Con las diecisiete Comunidades y las dos Ciudades con Estatuto, veintiún miembros. -/
example : miembrosDelCPFF 19 = 21 := by decide

/-- [LOFCA 3.1] Frontera de la mayoría absoluta: con 21 miembros, 11 votos la alcanzan. -/
example : alcanzaLaMayoriaAbsoluta 21 11 = true := by decide

/-- [LOFCA 3.1] Frontera de la mayoría absoluta: con 21 miembros, 10 votos no. -/
example : alcanzaLaMayoriaAbsoluta 21 10 = false := by decide

/-- [LOFCA 3.1] Trampa del empate: con veinte miembros, diez votos son exactamente la mitad y no hay
mayoría absoluta. -/
example : alcanzaLaMayoriaAbsoluta 20 10 = false := by decide

/-- [LOFCA 3.2] El Consejo entiende de ocho materias. -/
example : materiasDelCPFF.length = 8 := by decide

/-- [LOFCA 4.1] Los recursos ordinarios del apartado uno son nueve. -/
example : recursosDelArt4Uno.length = 9 := by decide

/-- [LOFCA 4.2] Los recursos eventuales del apartado dos son dos. -/
example : recursosEventualesDelArt4Dos.length = 2 := by decide

/-- [LOFCA 4.2] Las transferencias del Fondo de Compensación son recurso eventual. -/
example : hayRecursoEventual false = false := by decide

/-- [LOFCA 4.2] Los fondos de compensación son carga general del Estado, cualquiera que sea el recurso
eventual de que se trate. -/
example : esCargaGeneralDelEstado .asignacionesDeLosPGE = true := by decide

/-- [LOFCA 5.1] Los ingresos de Derecho privado del apartado uno son cuatro. -/
example : ingresosDeDerechoPrivado.length = 4 := by decide

/-- [LOFCA 2.1.f] La suficiencia se alcanza justo cuando los recursos igualan las necesidades. -/
example : haySuficiencia (euros 100) (euros 100) = true := by decide

/-- [LOFCA 2.1.f] Un céntimo menos rompe la suficiencia: la frontera es exacta. -/
example : haySuficiencia (euros 100) (euros 100 - 1) = false := by decide

/-! ## 3. LOFCA arts. 5 a 9: tributos propios, tasas, contribuciones especiales y territorialidad -/

/-- [LOFCA 5.2] Un bien de propiedad de la Comunidad, valorable y no afecto al servicio público
integra su patrimonio. -/
example : BienPatrimonial.esPatrimonio
    { dePropiedadOSerTitularDeDerecho := true, susceptibleDeValoracionEconomica := true } := by decide

/-- [LOFCA 5.2] Frontera: sin valoración económica no hay bien patrimonial, aunque sea de su
propiedad. -/
example : ¬ BienPatrimonial.esPatrimonio
    { dePropiedadOSerTitularDeDerecho := true } := by decide

/-- [LOFCA 5.2] Un bien afecto al uso o al servicio público queda fuera del patrimonio: es dominio
público y no ingreso de Derecho privado. -/
example : ¬ BienPatrimonial.esPatrimonio
    { dePropiedadOSerTitularDeDerecho := true, susceptibleDeValoracionEconomica := true,
      afectoAlUsoOServicioPublico := true } := by decide

/-- [LOFCA 6.1] [LOFCA 6.2] Un tributo que no grava hechos del Estado ni de los municipios es
admisible. -/
example : TributoAutonomico.admisible {} := by decide

/-- [LOFCA 6.2] Frontera: recaer sobre un hecho imponible del Estado no se salva con compensación
alguna. -/
example : ¬ TributoAutonomico.admisible
    { gravaHechoImponibleDelEstado := true, compensaALasCorporacionesLocales := true } := by decide

/-- [LOFCA 6.3] Lectura adoptada: gravar una materia reservada a las Corporaciones Locales sin articular
compensación es admisible, y el deber de compensar queda incumplido aparte. -/
example : TributoAutonomico.admisible
    { materiaReservadaALasCorporacionesLocales := true } := by decide

/-- [LOFCA 6.3] Lectura alternativa: si la compensación fuese condición de validez, el mismo tributo no
sería admisible. -/
example : ¬ TributoAutonomico.admisible
    { materiaReservadaALasCorporacionesLocales := true }
    { compensacionLocalComoCondicionDeValidez := true } := by decide

/-- [LOFCA 6.3] Con la compensación establecida, el tributo pasa por las dos lecturas. -/
example : TributoAutonomico.admisible
    { materiaReservadaALasCorporacionesLocales := true, compensaALasCorporacionesLocales := true }
    { compensacionLocalComoCondicionDeValidez := true } := by decide

/-- [LOFCA 6.2] El Estado compensa sólo cuando concurren el hecho imponible autonómico y la merma de
ingresos: las dos cosas, no una. -/
example : elEstadoDebeCompensar true false = false := by decide

/-- [LOFCA 6.3] La compensación a las Corporaciones Locales repone el ingreso y además las
posibilidades: igualar ingresos sin igualar posibilidades no basta. -/
example : compensacionLocalSuficiente (euros 100) (euros 100) (euros 50) (euros 40) = false := by
  decide

/-- [LOFCA 7.1] Una tasa con el hecho referido al sujeto pasivo, solicitud no voluntaria y rendimiento
igual al coste es admisible. -/
example : Tasa.admisible
    { seRefiereAfectaOBeneficiaAlSujetoPasivo := true, rendimiento := euros 10,
      coste := euros 10 } := by decide

/-- [LOFCA 7.3] Frontera: un céntimo de rendimiento por encima del coste ya no es tasa. -/
example : ¬ Tasa.admisible
    { seRefiereAfectaOBeneficiaAlSujetoPasivo := true, rendimiento := euros 10 + 1,
      coste := euros 10 } := by decide

/-- [LOFCA 7.1.a] Una solicitud voluntaria deja de serlo si la impone una disposición legal o
reglamentaria. -/
example : Tasa.noEsDeSolicitudVoluntaria
    { solicitudVoluntaria := true, impuestaPorDisposicionesLegalesOReglamentarias := true } = true := by
  decide

/-- [LOFCA 7.1.a] Lo imprescindible para la vida privada o social tampoco es de solicitud voluntaria. -/
example : Tasa.noEsDeSolicitudVoluntaria
    { solicitudVoluntaria := true, imprescindibleParaLaVidaPrivadaOSocial := true } = true := by decide

/-- [LOFCA 7.4] Atender a la capacidad económica sólo es lícito si la naturaleza de la tasa lo
permite. -/
example : Tasa.tarifaConCapacidadEconomicaEsAdmisible
    { tarifaAtiendeACapacidadEconomica := true } = false := by decide

/-- [LOFCA 7.2] La tasa transferida es tributo propio sólo si concurren las dos cosas: estaba
establecida antes y se transfiere el bien o la competencia. -/
example : TasaTransferida.pasaASerTributoPropioDeLaComunidad
    { establecidaAntesDeLaTransferencia := true } = false := by decide

/-- [LOFCA 8.2] La contribución especial cabe justo cuando la recaudación iguala el coste. -/
example : ContribucionEspecial.admisible
    { beneficioOAumentoDeValor := true, obraOServicioACostaDeLaComunidad := true,
      recaudacion := euros 100, coste := euros 100 } := by decide

/-- [LOFCA 8.2] Frontera: un céntimo por encima del coste y la contribución deja de ser admisible. -/
example : ¬ ContribucionEspecial.admisible
    { beneficioOAumentoDeValor := true, obraOServicioACostaDeLaComunidad := true,
      recaudacion := euros 100 + 1, coste := euros 100 } := by decide

/-- [LOFCA 8.1] Sin beneficio o aumento de valor no hay contribución especial, por pública que sea la
obra. -/
example : ¬ ContribucionEspecial.admisible { obraOServicioACostaDeLaComunidad := true } := by decide

/-- [LOFCA 9] Los principios de territorialidad del art. 9 son tres. -/
example : principiosDeTerritorialidad.length = 3 := by decide

/-- [LOFCA 9.b] El adquirente no residente se computa en la letra b) —la transmisión o ejercicio de
bienes, derechos y obligaciones— y no en la a). -/
example : ImpuestoPropio.infringe { adquirenteNoResideEnElTerritorio := true }
    .noGravamenDeOperacionesAjenasAlTerritorio = true := by decide

/-- [LOFCA 9.b] El mismo dato no infringe la letra a), que es un principio distinto. -/
example : ImpuestoPropio.infringe { adquirenteNoResideEnElTerritorio := true }
    .noSujecionFueraDelTerritorio = false := by decide

/-- [LOFCA 9.a] Sujetar elementos situados fuera del territorio sí infringe la letra a). -/
example : ImpuestoPropio.infringe { sujetaElementosFueraDelTerritorio := true }
    .noSujecionFueraDelTerritorio = true := by decide

/-- [LOFCA 9] Un impuesto que no infringe ninguna de las tres letras respeta la territorialidad. -/
example : ImpuestoPropio.respetaLaTerritorialidad {} := by decide

/-- [LOFCA 9.c] Frontera: basta una de las tres notas de la letra c) —aquí, cargas trasladables— para
infringirla. -/
example : ¬ ImpuestoPropio.respetaLaTerritorialidad
    { cargasTrasladablesAOtrasComunidades := true } := by decide

/-! ## 4. LOFCA arts. 10 a 12: cesión, alcance, puntos de conexión y recargos -/

/-- [LOFCA 10.2] Sin precepto expreso del Estatuto no hay cesión, aunque una Ley específica regule su
alcance. -/
example : cesionEfectuada false = false := by decide

/-- [LOFCA 10.3] La cesión de todos los hechos imponibles y de toda la recaudación es total. -/
example : alcanceDeLaCesion 3 3 false = .total := by decide

/-- [LOFCA 10.3] Frontera: ceder toda la recaudación es imprescindible; con parte de ella la cesión ya
es parcial. -/
example : alcanceDeLaCesion 3 3 true = .parcial := by decide

/-- [LOFCA 10.3] Trampa del cero: un tributo sin hechos imponibles no admite cesión total. -/
example : alcanceDeLaCesion 0 0 false = .parcial := by decide

/-- [LOFCA 10.3] Ceder dos de tres hechos imponibles es cesión parcial. -/
example : alcanceDeLaCesion 2 3 false = .parcial := by decide

/-- [LOFCA 10.3] Las competencias normativas caben también en la cesión parcial: no dependen del
alcance. -/
example : comprendeCompetenciasNormativas .parcial true = true := by decide

/-- [LOFCA 10.4.a] En los tributos de naturaleza personal el punto de conexión es el domicilio fiscal
del sujeto pasivo. -/
example : puntosDeConexion .deNaturalezaPersonal = [.domicilioFiscalDelSujetoPasivo] := by decide

/-- [LOFCA 10.4.a] En las adquisiciones por causa de muerte, el del causante y no el del adquirente. -/
example : puntosDeConexion .deNaturalezaPersonal true = [.domicilioFiscalDelCausante] := by decide

/-- [LOFCA 10.4.b] El consumo admite tres puntos de conexión alternativos, no uno. -/
example : (puntosDeConexion .queGravaElConsumo).length = 3 := by decide

/-- [LOFCA 10.4.c] La operación inmobiliaria se atribuye por el inmueble y por nada más. -/
example : puntosDeConexion .queGravaOperacionesInmobiliarias = [.lugarDondeRadicaElInmueble] := by
  decide

/-- [LOFCA 11] La lista cerrada del art. 11 tiene once tributos. -/
example : tributosCedibles.length = 11 := by decide

/-- [LOFCA 11.a] El tope del IRPF es el 50 %. -/
example : limiteDeCesion .irpf = 50 := by decide

/-- [LOFCA 11.g] La electricidad se cede entera: su letra no fija límite. -/
example : limiteDeCesion .electricidad = 100 := by decide

/-- [LOFCA 11.f] Los Impuestos Especiales de Fabricación se ceden como mucho al 58 %. -/
example : limiteDeCesion .impuestosEspecialesDeFabricacion = 58 := by decide

/-- [LOFCA 11.j] El tipo autonómico de hidrocarburos se cede entero; el tope del 58 % es del tipo
estatal general. -/
example : limiteDeCesionDeHidrocarburos .tipoAutonomico = 100 := by decide

/-- [LOFCA 11.a] Frontera: el 50 % del IRPF cabe en el art. 11. -/
example : Cesion.cabeEnElArt11 { tributo := some .irpf, porcentaje := 50 } = true := by decide

/-- [LOFCA 11.a] Frontera: el 51 % ya no cabe. -/
example : Cesion.cabeEnElArt11 { tributo := some .irpf, porcentaje := 51 } = false := by decide

/-- [LOFCA 11.j] El 58 % del Impuesto sobre Hidrocarburos cabe. -/
example : Cesion.cabeEnElArt11 { tributo := some .hidrocarburos, porcentaje := 58 } = true := by
  decide

/-- [LOFCA 11.j] El 59 % no. -/
example : Cesion.cabeEnElArt11 { tributo := some .hidrocarburos, porcentaje := 59 } = false := by
  decide

/-- [LOFCA 11] La lista es cerrada: un tributo que no figura no puede cederse ni en el 0 %. -/
example : Cesion.cabeEnElArt11 { tributo := none, porcentaje := 0 } = false := by decide

/-- [LOFCA 12.1] El Impuesto sobre Hidrocarburos es la única excepción absoluta al recargo: no lo
admite ni con competencias sobre el tipo autonómico. -/
example : puedeEstablecerRecargo .hidrocarburos true = false := by decide

/-- [LOFCA 12.1] En el IVA y en los Impuestos Especiales el recargo exige competencias normativas
sobre tipos. -/
example : puedeEstablecerRecargo .iva false = false := by decide

/-- [LOFCA 12.1] Con competencias sobre tipos, el recargo sobre el IVA sí cabe. -/
example : puedeEstablecerRecargo .iva true = true := by decide

/-- [LOFCA 12.1] Sobre el Impuesto sobre el Patrimonio no hacen falta competencias sobre tipos. -/
example : puedeEstablecerRecargo .patrimonio false = true := by decide

/-- [LOFCA 12.1] Lectura adoptada: el depósito de residuos no es Impuesto Especial a estos efectos y
admite recargo sin competencias sobre tipos. -/
example : puedeEstablecerRecargo .depositoDeResiduos false = true := by decide

/-- [LOFCA 12.1] Lectura alternativa: si el depósito de residuos fuese Impuesto Especial, el recargo
exigiría competencias sobre tipos. -/
example : puedeEstablecerRecargo .depositoDeResiduos false
    { depositoDeResiduosEsImpuestoEspecial := true } = false := by decide

/-- [LOFCA 12.2] Un recargo que ni minora los ingresos del Estado ni desvirtúa el tributo es
admisible. -/
example : Recargo.admisible {} := by decide

/-- [LOFCA 12.2] Frontera: minorar los ingresos del Estado basta para que el recargo no sea
admisible. -/
example : ¬ Recargo.admisible { minoraLosIngresosDelEstado := true } := by decide

/-- [LOFCA 19.2] Una norma autonómica que no discrimina y mantiene la presión fiscal equivalente es
admisible. -/
example : NormaSobreTributoCedido.admisible {} := by decide

/-- [LOFCA 19.2] Discriminar por realización del gasto la hace inadmisible. -/
example : ¬ NormaSobreTributoCedido.admisible
    { discriminaPorRealizacionDelGasto := true } := by decide

/-- [LOFCA 19.2] Lectura adoptada de «equivalente»: una presión de 105 frente a 100 del resto no es
equivalente, porque no puede superarla. -/
example : ¬ NormaSobreTributoCedido.admisible
    { presionFiscalEfectivaGlobal := 105, presionFiscalEfectivaDelRestoDelTerritorio := 100 } := by
  decide

/-- [LOFCA 19.2] Lectura alternativa: si «equivalente» admitiese la presión superior, la misma norma
sería admisible. -/
example : NormaSobreTributoCedido.admisible
    { presionFiscalEfectivaGlobal := 105, presionFiscalEfectivaDelRestoDelTerritorio := 100 }
    { presionFiscalEquivalenteAdmitePresionSuperior := true } := by decide

/-! ## 5. LOFCA art. 13: Fondo de Suficiencia Global -/

/-- [LOFCA 13.2] Con 500 € de necesidades, 300 € de capacidad y 150 € del Fondo de Garantía, el Fondo
de Suficiencia Global cubre los 50 € que faltan. -/
example : fondoDeSuficienciaGlobal (euros 500) (euros 300) (euros 150) = euros 50 := by decide

/-- [LOFCA 13.2] Frontera por arriba: la capacidad y la transferencia igualan las necesidades y el Fondo
es nulo. -/
example : fondoDeSuficienciaGlobal (euros 500) (euros 500) 0 = 0 := by decide

/-- [LOFCA 13.2] Trampa: si capacidad y transferencia superan las necesidades por un céntimo, el texto
no prevé devolución y el Fondo es cero, no negativo. -/
example : fondoDeSuficienciaGlobal (euros 500) (euros 300) (euros 201) = 0 := by decide

/-- [LOFCA 13.4] Traspasar servicios habilita la revisión por sí sola. -/
example : admiteRevision .traspasoORevisionDeServicios = true := by decide

/-- [LOFCA 13.4.c] Las «otras circunstancias» no habilitan la revisión sin estar en la Ley. -/
example : admiteRevision .otrasCircunstanciasEstablecidasEnLaLey = false := by decide

/-- [LOFCA 13.5] La participación del apartado uno no agota las formas de participación en los ingresos
del Estado. -/
example : otrasFormasDeParticipacion false = false := by decide

/-! ## 6. LOFCA art. 14: límites al endeudamiento -/

/-- [LOFCA 14.1] Un plazo de once meses es inferior a un año. -/
example : plazoDeCredito 11 = .inferiorAUnAnio := by decide

/-- [LOFCA 14.1] Frontera: doce meses exactos no están en el apartado uno ni en el dos, y el legislador
sólo previó «inferior» y «superior». -/
example : plazoDeCredito 12 = .unAnioExacto := by decide

/-- [LOFCA 14.2] Trece meses ya es plazo superior a un año. -/
example : plazoDeCredito 13 = .superiorAUnAnio := by decide

/-- [LOFCA 14.2.b] Frontera exacta del tope: 25 € de anualidades sobre 100 € de ingresos corrientes
caben. -/
example : anualidadesDentroDelLimite (euros 25) (euros 100) = true := by decide

/-- [LOFCA 14.2.b] Frontera exacta del tope: 25 € más un céntimo ya no caben. -/
example : anualidadesDentroDelLimite (euros 25 + 1) (euros 100) = false := by decide

/-- [LOFCA 14.2.b] El tope es relativo: 1.000 € de anualidades caben si los ingresos corrientes son
4.000 €, exactamente el 25 %. -/
example : anualidadesDentroDelLimite (euros 1000) (euros 4000) = true := by decide

/-- [LOFCA 14.2.b] Trampa del cero: sin ingresos corrientes no cabe ninguna anualidad. -/
example : anualidadesDentroDelLimite 1 0 = false := by decide

/-- [LOFCA 14.2.b] Cero anualidades sí cabe con cero ingresos corrientes: cero no excede del 25 %. -/
example : anualidadesDentroDelLimite 0 0 = true := by decide

/-- [LOFCA 14.1] Una operación a seis meses cubre necesidades transitorias de tesorería y es
admisible. -/
example : OperacionDeCredito.admisible
    { plazoEnMeses := 6, paraNecesidadesTransitoriasDeTesoreria := true } = true := by decide

/-- [LOFCA 14.1] Sin necesidad transitoria de tesorería, la operación a corto no es admisible. -/
example : OperacionDeCredito.admisible { plazoEnMeses := 6 } = false := by decide

/-- [LOFCA 14] Frontera: doce meses exactos no son admisibles por ninguno de los dos apartados. -/
example : OperacionDeCredito.admisible
    { plazoEnMeses := 12, paraNecesidadesTransitoriasDeTesoreria := true,
      destinadaAGastosDeInversion := true } = false := by decide

/-- [LOFCA 14.2] Trampa: la tesorería no autoriza el largo plazo. -/
example : OperacionDeCredito.admisible
    { plazoEnMeses := 24, paraNecesidadesTransitoriasDeTesoreria := true } = false := by decide

/-- [LOFCA 14.2] Una operación a largo plazo destinada a inversión y dentro del tope del 25 % es
admisible. -/
example : OperacionDeCredito.admisible
    { plazoEnMeses := 24, destinadaAGastosDeInversion := true,
      anualidadesDeAmortizacion := euros 25, ingresosCorrientes := euros 100 } = true := by decide

/-- [LOFCA 14.2.b] Frontera: un céntimo más de anualidades y la misma operación deja de caber. -/
example : OperacionDeCredito.admisible
    { plazoEnMeses := 24, destinadaAGastosDeInversion := true,
      anualidadesDeAmortizacion := euros 25 + 1, ingresosCorrientes := euros 100 } = false := by
  decide

/-- [LOFCA 14.2.a] A largo plazo sin destinar el importe a gastos de inversión no hay operación
admisible, aunque quepa en el tope. -/
example : OperacionDeCredito.admisible
    { plazoEnMeses := 24, anualidadesDeAmortizacion := euros 25,
      ingresosCorrientes := euros 100 } = false := by decide

/-- [LOFCA 14.2.b] La lectura adoptada del «importe total de las anualidades» comprende la deuda viva:
con 25 € de deuda preexistente y un céntimo de operación nueva, el total excede el tope. -/
example : OperacionDeCredito.admisible
    { plazoEnMeses := 24, destinadaAGastosDeInversion := true,
      anualidadesDeudaVivaPreexistente := euros 25, anualidadesDeAmortizacion := 1,
      ingresosCorrientes := euros 100 } = false := by decide

/-- [LOFCA 14.2.b] Lectura alternativa: mirando sólo la operación que se concierta, la misma operación
cabe en el tope. -/
example : OperacionDeCredito.admisible
    { plazoEnMeses := 24, destinadaAGastosDeInversion := true,
      anualidadesDeudaVivaPreexistente := euros 25, anualidadesDeAmortizacion := 1,
      ingresosCorrientes := euros 100 } { cargaFinancieraIncluyeDeudaViva := false } = true := by
  decide

/-- [LOFCA 14.3] Concertar la operación en el extranjero sin denominarla en euros dentro de la Unión es
financiación exterior. -/
example : esFinanciacionExterior { enElExtranjero := true } = true := by decide

/-- [LOFCA 14.3] Frontera: concertada en el extranjero pero en euros y dentro de la Unión, ya no es
financiación exterior. -/
example : esFinanciacionExterior
    { enElExtranjero := true, denominadaEnEurosDentroDeLaUnionEuropea := true } = false := by
  decide

/-- [LOFCA 14.3] La emisión de deuda pública exige autorización del Estado aunque la operación sea
interior y en euros. -/
example : requiereAutorizacionDelEstado { emisionDeDeudaPublica := true } = true := by decide

/-- [LOFCA 14.3] Sin emisión, sin exterior y sin incumplimiento, no hace falta autorización. -/
example : requiereAutorizacionDelEstado {} = false := by decide

/-- [LOFCA 13 bis.2] Las tres clases de operación financiera están sujetas al principio de prudencia
financiera. -/
example : sujetaAPrudenciaFinanciera .garantiasYMedidasDeApoyo = true := by decide

/-- [LOFCA 13 bis.3] Las condiciones de los pasivos financieros las fija el Tesoro. -/
example : organoQueFijaLasCondiciones .pasivosFinancieros =
    .secretariaGeneralDelTesoroYPoliticaFinanciera := by decide

/-- [LOFCA 13 bis.3] Las de los activos financieros, la Secretaría General de Coordinación Autonómica y
Local. -/
example : organoQueFijaLasCondiciones .activosFinancieros =
    .secretariaGeneralDeCoordinacionAutonomicaYLocal := by decide

/-- [LOFCA 13 bis.5] Sólo las garantías que no se ajustan al principio de prudencia precisan
autorización del Estado. -/
example : requiereAutorizacionEstatal .garantiasYMedidasDeApoyo false = true := by decide

/-- [LOFCA 13 bis.5] Una operación de pasivos que no se ajusta al principio no precisa autorización por
el apartado cinco. -/
example : requiereAutorizacionEstatal .pasivosFinancieros false = false := by decide

/-- [LOFCA 13 bis] Avalar no exime de reducir el riesgo y el coste. -/
example : reduceElRiesgoYCosteDeLasGarantias true false = false := by decide

/-- [LOFCA 14.4] La deuda autonómica se rige por las mismas normas y beneficios que la del Estado, no
por una de las dos. -/
example : mismaNormativaQueLaDeudaDelEstado true false = false := by decide

/-! ## 7. LOFCA arts. 15 y 16: Fondo de Garantía y Fondo de Compensación -/

/-- [LOFCA 15.1] Los servicios públicos fundamentales que enumera el precepto son tres. -/
example : serviciosPublicosFundamentales.length = 3 := by decide

/-- [LOFCA 15.1] Frontera de la garantía: noventa y nueve sobre cien no alcanzan el nivel mínimo. -/
example : noSeAlcanzaElNivelMinimo {} 99 100 = true := by decide

/-- [LOFCA 15.1] Frontera de la garantía: igualar la media nacional basta. -/
example : noSeAlcanzaElNivelMinimo {} 100 100 = false := by decide

/-- [LOFCA 15.1] Lectura adoptada: una cobertura superior a la media no activa la garantía, porque el
precepto garantiza un nivel mínimo. -/
example : noSeAlcanzaElNivelMinimo {} 120 100 = false := by decide

/-- [LOFCA 15.1] Lectura literal del «se desvíe»: la misma cobertura superior sí se marcaría como
incumplida. -/
example : noSeAlcanzaElNivelMinimo { desviacionSoloPorDefecto := false } 120 100 = true := by
  decide

/-- [LOFCA 15.2] El Fondo iguala los recursos por habitante: duplicar la población exige duplicar los
recursos. -/
example : mismosRecursosPorHabitante (euros 100) 10 (euros 200) 20 = true := by decide

/-- [LOFCA 15.2] Frontera: con un habitante más en la segunda Comunidad, los recursos ya no son
iguales. -/
example : mismosRecursosPorHabitante (euros 100) 10 (euros 200) 21 = false := by decide

/-- [LOFCA 15.2] Trampa de la población nula: dos Comunidades sin población y sin recursos del Fondo
resultan iguales por vacuidad del producto cruzado. -/
example : mismosRecursosPorHabitante 0 0 0 0 = true := by decide

/-- [LOFCA 15.2] El Fondo se constituye entre el Estado y las Comunidades, no sólo por el Estado. -/
example : participanElEstadoYLasComunidades = true := by decide

/-- [LOFCA 16.1] La distribución del Fondo de Compensación necesita las dos Cámaras. -/
example : DistribucionDelFondo.aprobadaPorLasCortes
    { aprobadaPorElCongreso := true, aprobadaPorElSenado := true } := by decide

/-- [LOFCA 16.1] Frontera: la aprobación del Senado sola no basta. -/
example : ¬ DistribucionDelFondo.aprobadaPorLasCortes { aprobadaPorElSenado := true } := by decide

/-- [LOFCA 16.3.a] El mínimo del 22,5 % de una base de 200.000 € son 45.000 €. -/
example : dotacionMinimaDelFondoDeCompensacion (euros 200000) = euros 45000 := by decide

/-- [LOFCA 16.3.a] Frontera exacta del mínimo: 45.000 € sobre 200.000 € lo cumplen. -/
example : cumpleElMinimoDelVeintidosYMedioPorCiento (euros 45000) (euros 200000) = true := by decide

/-- [LOFCA 16.3.a] Frontera exacta del mínimo: un céntimo menos no lo cumple. -/
example : cumpleElMinimoDelVeintidosYMedioPorCiento (euros 45000 - 1) (euros 200000) = false := by
  decide

/-- [LOFCA 16.3.b] El 1,5 % de 45.000 € son 675 €. -/
example : incrementoPorCiudadesConEstatutoDeAutonomia (euros 45000) = euros 675 := by decide

/-- [LOFCA 16.3.c] El 4,02 % de 45.000 € son 1.809 €, más del doble que la letra b). -/
example : incrementoPorRegionUltraperiferica (euros 45000) = euros 1809 := by decide

/-- [LOFCA 16.3] La dotación suma el mínimo, los dos incrementos y los importes de las dos variables:
45.000 + 675 + 1.000 + 1.809 + 500. -/
example : dotacionDelFondoDeCompensacion (euros 200000) (euros 1000) (euros 500) = euros 48984 := by
  decide

/-- [LOFCA 16.4] Los criterios de distribución del Fondo son seis. -/
example : criteriosDeDistribucion.length = 6 := by decide

/-- [LOFCA 16.5] El Fondo Complementario es el 33,33 % del de Compensación: 66.660 € sobre 200.000 €. -/
example : fondoComplementario (euros 200000) = euros 66660 := by decide

/-- [LOFCA 16] El reparto a partes iguales de 300 € entre tres Comunidades son 100 € cada una. -/
example : porPartesIguales (euros 300) 3 = euros 100 := by decide

/-- [LOFCA 16] Trampa: sin Comunidades perceptoras no hay reparto que hacer y la cuota es cero, no una
división por cero. -/
example : porPartesIguales (euros 300) 0 = 0 := by decide

/-- [LOFCA 16.6] El Fondo de Compensación no financia gastos de funcionamiento ni con solicitud del
territorio. -/
example : destinoAdmisible .compensacion .gastosDeFuncionamiento true = false := by decide

/-- [LOFCA 16.6] El Complementario sí puede financiarlos, pero sólo si lo solicita el territorio
beneficiario. -/
example : destinoAdmisible .complementario .gastosDeFuncionamiento false = false := by decide

/-- [LOFCA 16.6] Los gastos de inversión son admisibles con cargo a cualquiera de los dos fondos y sin
solicitud previa. -/
example : destinoAdmisible .compensacion .gastosDeInversion false = true := by decide

/-- [LOFCA 16.7] El excedente de un ejercicio se incorpora al siguiente. -/
example : dotacionDelEjercicioSiguiente (euros 23742) (euros 100) = euros 23842 := by decide

end LOFCA

/-! ## 8. Ley 22/2009: tributos cedidos, porcentajes y componentes del IRPF -/

section CesionTributos

open LeyEspanola.FinanciacionCCAA.CesionTributos

/-- [Ley22/2009 25.1] La enumeración de tributos cedidos tiene dieciséis entradas. -/
example : todosLosTributosCedidos.length = 16 := by decide

/-- [Ley22/2009 25.2] Suprimir un tributo cedido extingue la cesión aunque al mismo tiempo se
modifique. -/
example : efectoDeLaReformaEstatal true true = .seExtingueLaCesion := by decide

/-- [Ley22/2009 25.2] Sin reforma la cesión se mantiene. -/
example : efectoDeLaReformaEstatal false false = .seMantiene := by decide

/-- [Ley22/2009 26.2] El IRPF se cede en el 50 % de los componentes de la parte cedida. -/
example : porcentajeCedido .irpf = 50 := by decide

/-- [Ley22/2009 42.1] La electricidad se cede entera: no sufre la reducción del 58 %. -/
example : porcentajeCedido .electricidad = 100 := by decide

/-- [Ley22/2009 26.1] El Impuesto sobre el Patrimonio se cede por la recaudación íntegra de sus deudas
tributarias. -/
example : cesionDeLaRecaudacionIntegra .patrimonio = true := by decide

/-- [Ley22/2009 26.1] La electricidad se cede entera pero por la letra B), no por la A): pertenecer a la
letra A) no es lo mismo que cederse al 100 %. -/
example : cesionDeLaRecaudacionIntegra .electricidad = false := by decide

/-- [Ley22/2009 26.2] Con 10.000 € de cuota líquida autonómica, 500 € de deducciones por doble
imposición, 200 € de compensaciones, 1.000 € de cuotas de impatriados, 400 € de pagos a cuenta de no
obligados y 200 € de pagos sin declaración en plazo, la parte cedida es 10.450 €: 10.000 − 250 − 100 +
500 + 200 + 100. -/
example : ComponentesCedidosIRPF.parteCedida
    { cuotaLiquidaAutonomica := euros 10000, deduccionesPorDobleImposicion := euros 500,
      compensacionesFiscalesDT13 := euros 200, cuotasLiquidasImpatriados := euros 1000,
      pagosACuentaNoObligadosADeclarar := euros 400,
      pagosACuentaSinDeclaracionEnPlazo := euros 200 } = euros 10450 := by decide

/-- [Ley22/2009 26.2] El 50 % se aplica componente a componente: dos céntimos de pagos a cuenta, uno en
cada componente, no ceden nada. -/
example : ComponentesCedidosIRPF.parteCedidaSinMinorar
    { cuotaLiquidaAutonomica := 0, deduccionesPorDobleImposicion := 0,
      compensacionesFiscalesDT13 := 0, cuotasLiquidasImpatriados := 0,
      pagosACuentaNoObligadosADeclarar := 1, pagosACuentaSinDeclaracionEnPlazo := 1 } = 0 := by
  decide

/-- [Ley22/2009 26.2] Frontera de la truncación: si las deducciones por doble imposición parten de una
cuota líquida autonómica de un céntimo, la parte cedida queda en cero y no en un saldo negativo. -/
example : ComponentesCedidosIRPF.parteCedida
    { cuotaLiquidaAutonomica := 1, deduccionesPorDobleImposicion := 100,
      compensacionesFiscalesDT13 := 0, cuotasLiquidasImpatriados := 0,
      pagosACuentaNoObligadosADeclarar := 0, pagosACuentaSinDeclaracionEnPlazo := 0 } = 0 := by
  decide

/-- [Ley22/2009 26.2] b) Los ingresos líquidos restan devoluciones y ajustes negativos y suman los
positivos: 1.000 − 100 + 20 − 10. -/
example : (⟨euros 1000, euros 100, euros 20, euros 10⟩ : IngresosLiquidosDelImpuesto).liquidos =
    euros 910 := by decide

/-- [Ley22/2009 26.2] b) Frontera por abajo: unas devoluciones mayores que la recaudación bruta dejan los
ingresos líquidos en cero. -/
example : (⟨euros 100, euros 500, 0, 0⟩ : IngresosLiquidosDelImpuesto).liquidos = 0 := by decide

/-- [Ley22/2009 28.1] El período de cómputo del ISD son cinco años, no el período impositivo. -/
example : periodoDePermanencia .sucesionesYDonaciones = some .cincoAnios := by decide

/-- [Ley22/2009 28.1] El IVA no localiza a la persona física por su residencia y no tiene período que
computar. -/
example : periodoDePermanencia .iva = none := by decide

/-- [Ley22/2009 28.1] Cinco años son cinco años. -/
example : PeriodoDePermanencia.cincoAnios.anios = 5 := by decide

/-- [Ley22/2009 28.1] La permanencia manda sobre la vivienda habitual: 300 días en Madrid frente a una
vivienda en Galicia dan Madrid. -/
example : Permanencia.residencia
    { dias := concentradoEn .madrid 300, viviendaHabitual := some .galicia,
      hayPruebaEnContra := false } = some .madrid := by decide

/-- [Ley22/2009 28.1] Sin mayoría de días y sin prueba en contrario decide la vivienda habitual. -/
example : Permanencia.residencia
    { dias := fun _ => 0, viviendaHabitual := some .galicia, hayPruebaEnContra := false } =
    some .galicia := by decide

/-- [Ley22/2009 28.1] Con prueba en contra de la presunción, el empate de días deja la residencia sin
determinar. -/
example : Permanencia.residencia
    { dias := fun _ => 0, viviendaHabitual := some .galicia, hayPruebaEnContra := true } = none := by
  decide

/-- [Ley22/2009 28.1] Dos Comunidades con los mismos días no determinan una sola residencia. -/
example : porMasDias (fun ca => if ca = .madrid then 200 else if ca = .galicia then 200 else 0) =
    none := by decide

/-- [Ley22/2009 28.1] Permanecer cero días en todas tampoco determina la residencia. -/
example : porMasDias (fun _ => 0) = none := by decide

/-- [Ley22/2009 28.2] La residencia en el Impuesto sobre el Patrimonio es la del IRPF a la fecha del
devengo, no la de los bienes. -/
example : (⟨.madrid, .cataluna⟩ : DatosPatrimonio).comunidadDelRendimiento = .madrid := by decide

/-- [Ley22/2009 29] Con la gestión centralizada en el domicilio social, el domicilio fiscal es el
social, aunque la dirección se lleve en otra Comunidad. -/
example : (⟨.madrid, true, .galicia, .cataluna, true⟩ : DomicilioFiscal).comunidad = .madrid := by
  decide

/-- [Ley22/2009 29] Sin gestión centralizada manda el lugar de la gestión o dirección. -/
example : (⟨.madrid, false, .galicia, .cataluna, true⟩ : DomicilioFiscal).comunidad = .galicia := by
  decide

/-- [Ley22/2009 29] Si no puede determinarse por los criterios anteriores, el mayor valor del
inmovilizado. -/
example : (⟨.madrid, true, .galicia, .cataluna, false⟩ : DomicilioFiscal).comunidad = .cataluna := by
  decide

/-- [Ley22/2009 30.1] El IRPF se localiza donde reside el contribuyente. -/
example : puntoConexionIRPF .madrid = .madrid := by decide

/-- [Ley22/2009 30.3] La unidad familiar se atribuye al miembro con mayor base liquidable, no al primero
de la lista. -/
example : puntoConexionUnidadFamiliar [⟨.madrid, euros 20000⟩, ⟨.galicia, euros 45000⟩] =
    some .galicia := by decide

/-- [Ley22/2009 30.3] Frontera: con la misma base liquidable en dos Comunidades el precepto no decide y
el modelo no inventa el punto de conexión. -/
example : puntoConexionUnidadFamiliar [⟨.madrid, euros 30000⟩, ⟨.galicia, euros 30000⟩] = none := by
  decide

/-- [Ley22/2009 30.3] El mismo empate dentro de una sola Comunidad no es empate: la Comunidad es una. -/
example : puntoConexionUnidadFamiliar [⟨.madrid, euros 30000⟩, ⟨.madrid, euros 30000⟩] =
    some .madrid := by decide

/-- [Ley22/2009 28.4] a) Frontera: un 50 % justo de subida de base imponible basta. -/
example : CambioDeResidencia.baseImponibleSubeAlMenosElCincuentaPorCiento
    { baseImponibleAnioAnterior := euros 100, baseImponibleAnioDelCambioOSiguiente := euros 150
      tributacionEfectivaNuevaResidencia := 0, tributacionEfectivaResidenciaAnterior := 0
      anioEnQueSeProduceLaSituacionA := 2026, anioDeVuelta := none, aniosDeNuevaResidencia := 0 } =
    true := by decide

/-- [Ley22/2009 28.4] a) Frontera: un céntimo menos ya no llega al 50 %. -/
example : CambioDeResidencia.baseImponibleSubeAlMenosElCincuentaPorCiento
    { baseImponibleAnioAnterior := euros 100,
      baseImponibleAnioDelCambioOSiguiente := euros 150 - 1
      tributacionEfectivaNuevaResidencia := 0, tributacionEfectivaResidenciaAnterior := 0
      anioEnQueSeProduceLaSituacionA := 2026, anioDeVuelta := none, aniosDeNuevaResidencia := 0 } =
    false := by decide

/-- [Ley22/2009 28.4] c) Con la situación a) en 2026, volver en 2028 —dos años después— activa la
letra c). -/
example : CambioDeResidencia.vuelveALaResidenciaAnterior
    { baseImponibleAnioAnterior := 0, baseImponibleAnioDelCambioOSiguiente := 0
      tributacionEfectivaNuevaResidencia := 0, tributacionEfectivaResidenciaAnterior := 0
      anioEnQueSeProduceLaSituacionA := 2026, anioDeVuelta := some 2028,
      aniosDeNuevaResidencia := 0 } = true := by decide

/-- [Ley22/2009 28.4] c) Volver en 2029 —tres años después— queda fuera del plazo. -/
example : CambioDeResidencia.vuelveALaResidenciaAnterior
    { baseImponibleAnioAnterior := 0, baseImponibleAnioDelCambioOSiguiente := 0
      tributacionEfectivaNuevaResidencia := 0, tributacionEfectivaResidenciaAnterior := 0
      anioEnQueSeProduceLaSituacionA := 2026, anioDeVuelta := some 2029,
      aniosDeNuevaResidencia := 0 } = false := by decide

/-- [Ley22/2009 28.4] c) Volver el mismo año de la situación a) tampoco es «el año siguiente». -/
example : CambioDeResidencia.vuelveALaResidenciaAnterior
    { baseImponibleAnioAnterior := 0, baseImponibleAnioDelCambioOSiguiente := 0
      tributacionEfectivaNuevaResidencia := 0, tributacionEfectivaResidenciaAnterior := 0
      anioEnQueSeProduceLaSituacionA := 2026, anioDeVuelta := some 2026,
      aniosDeNuevaResidencia := 0 } = false := by decide

/-- [Ley22/2009 28.4] Sin volver a la Comunidad de origen no se activa la letra c). -/
example : CambioDeResidencia.vuelveALaResidenciaAnterior
    { baseImponibleAnioAnterior := 0, baseImponibleAnioDelCambioOSiguiente := 0
      tributacionEfectivaNuevaResidencia := 0, tributacionEfectivaResidenciaAnterior := 0
      anioEnQueSeProduceLaSituacionA := 2026, anioDeVuelta := none,
      aniosDeNuevaResidencia := 0 } = false := by decide

/-- [Ley22/2009 28.4] La presunción se limita al IRPF y al Patrimonio: el ISD no entra. -/
example : afectadaPorLaPresuncion .sucesionesYDonaciones = false := by decide

/-- [Ley22/2009 28.4] Párrafo 1.º: el fin principal de minorar la tributación basta por sí solo, sin las
tres circunstancias y con cinco años de nueva residencia. -/
example : CambioDeResidencia.noProduceEfecto
    { baseImponibleAnioAnterior := euros 40000,
      baseImponibleAnioDelCambioOSiguiente := euros 45000
      tributacionEfectivaNuevaResidencia := euros 12000
      tributacionEfectivaResidenciaAnterior := euros 15000
      anioEnQueSeProduceLaSituacionA := 2026, anioDeVuelta := none,
      finPrincipalMinorarLaTributacion := true, aniosDeNuevaResidencia := 5 } = true := by decide

/-- [Ley22/2009 28.4] Párrafo 2.º: las tres circunstancias con una nueva residencia de un año activan la
presunción. -/
example : CambioDeResidencia.sePresumeQueNoHuboCambio
    { baseImponibleAnioAnterior := euros 40000,
      baseImponibleAnioDelCambioOSiguiente := euros 70000
      tributacionEfectivaNuevaResidencia := euros 12000
      tributacionEfectivaResidenciaAnterior := euros 15000
      anioEnQueSeProduceLaSituacionA := 2026, anioDeVuelta := some 2027,
      aniosDeNuevaResidencia := 1 } = true := by decide

/-- [Ley22/2009 28.4] Frontera de los tres años: tres años de nueva residencia bastan para que la
presunción no juegue, y dos no bastan. -/
example : CambioDeResidencia.nuevaResidenciaTresAnios
    { baseImponibleAnioAnterior := 0, baseImponibleAnioDelCambioOSiguiente := 0
      tributacionEfectivaNuevaResidencia := 0, tributacionEfectivaResidenciaAnterior := 0
      anioEnQueSeProduceLaSituacionA := 2026, anioDeVuelta := none
      aniosDeNuevaResidencia := 3 } = true := by decide

/-- [Ley22/2009 28.4] Frontera de los tres años por el otro lado: con dos años la presunción sigue en
pie aunque la base imponible y la tributación hayan cambiado y aunque haya vuelta. -/
example : CambioDeResidencia.sePresumeQueNoHuboCambio
    { baseImponibleAnioAnterior := euros 40000
      baseImponibleAnioDelCambioOSiguiente := euros 70000
      tributacionEfectivaNuevaResidencia := euros 12000
      tributacionEfectivaResidenciaAnterior := euros 15000
      anioEnQueSeProduceLaSituacionA := 2026, anioDeVuelta := some 2027
      aniosDeNuevaResidencia := 2 } = true := by decide

/-- [Ley22/2009 28.3] La complementaria del art. 28.3 se debe cuando se presume que no hubo cambio. -/
example : AutoliquidacionComplementaria.exigible
    { sePresumeQueNoHuboCambio := true, cuotaIngresada := 0,
      cuotaConLaResidenciaQueSeMantiene := 0, interesesDeDemora := 0,
      anioEnQueConcurrenLasCircunstancias := 2026 } = true := by decide

/-- [Ley22/2009 28.3] Sin presunción no hay complementaria. -/
example : AutoliquidacionComplementaria.exigible
    { sePresumeQueNoHuboCambio := false, cuotaIngresada := euros 1000,
      cuotaConLaResidenciaQueSeMantiene := euros 1200, interesesDeDemora := euros 10,
      anioEnQueConcurrenLasCircunstancias := 2026 } = false := by decide

/-- [Ley22/2009 28.3] La complementaria es la diferencia de cuota más los intereses de demora: 15.000 −
12.000 + 300. -/
example : AutoliquidacionComplementaria.aIngresar
    { sePresumeQueNoHuboCambio := true, cuotaIngresada := euros 12000,
      cuotaConLaResidenciaQueSeMantiene := euros 15000, interesesDeDemora := euros 300,
      anioEnQueConcurrenLasCircunstancias := 2026 } = euros 3300 := by decide

/-- [Ley22/2009 28.3] Frontera de la truncación: si la cuota que se mantiene es inferior a la ingresada,
la complementaria no arroja un saldo a devolver sino cero, más los intereses. -/
example : AutoliquidacionComplementaria.aIngresar
    { sePresumeQueNoHuboCambio := true, cuotaIngresada := euros 15000,
      cuotaConLaResidenciaQueSeMantiene := euros 12000, interesesDeDemora := 0,
      anioEnQueConcurrenLasCircunstancias := 2026 } = 0 := by decide

/-- [Ley22/2009 28.5] Frontera de los ciento ochenta y tres días: el día 183 inclusive, manda el núcleo
de actividades o intereses. -/
example : (⟨183, .madrid⟩ : SinPermanenciaSuficiente).residencia = some .madrid := by decide

/-- [Ley22/2009 28.5] Frontera de los ciento ochenta y tres días: el 184 ya no. -/
example : (⟨184, .madrid⟩ : SinPermanenciaSuficiente).residencia = none := by decide

/-- [Ley22/2009 28.6] Aplicándose la presunción familiar, la residencia es la de la familia. -/
example : (⟨true, .murcia⟩ : PresuncionFamiliar).residencia = some .murcia := by decide

/-- [Ley22/2009 28.6] Sin la presunción del art. 9.1 de la Ley 35/2006 no hay regla familiar. -/
example : (⟨false, .murcia⟩ : PresuncionFamiliar).residencia = none := by decide

/-! ## 9. Ley 22/2009: puntos de conexión del ISD, el ITP y el juego -/

/-- [Ley22/2009 32.2] En las adquisiciones «mortis causa» manda la residencia del causante. -/
example : puntoConexionISD (hechoImponibleISD true false .madrid .galicia .cataluna) = .madrid := by
  decide

/-- [Ley22/2009 32.2.b] En la donación de inmuebles manda el lugar del inmueble, no el del donatario. -/
example : puntoConexionISD (hechoImponibleISD false true .aragon .madrid .galicia) = .madrid := by
  decide

/-- [Ley22/2009 32.2.c] En la donación de los demás bienes manda la residencia del donatario. -/
example : puntoConexionISD (hechoImponibleISD false false .aragon .madrid .galicia) = .galicia := by
  decide

/-- [Ley22/2009 32.3] El tipo medio de una cuota de 100 € sobre 1.000 € es el 10 %, en puntos básicos. -/
example : tipoMedioEnPuntosBasicos (euros 100) (euros 1000) = 1000 := by decide

/-- [Ley22/2009 32.3] Sin valor total no hay tipo medio. -/
example : tipoMedioEnPuntosBasicos (euros 100) 0 = 0 := by decide

/-- [Ley22/2009 32.3] Al 10 % medio, 600 € de bienes en una Comunidad dan 60 € de cuota y 400 € en otra
dan 40 €: el reparto agota la cuota. -/
example : cuotaPorTipoMedio (euros 600) (euros 100) (euros 1000) +
    cuotaPorTipoMedio (euros 400) (euros 100) (euros 1000) = euros 100 := by decide

/-- [Ley22/2009 33.2] 1.º La cuota fija de los documentos notariales se atribuye donde se otorgan. -/
example : puntoConexionITP (documentoITP .cuotaFijaDeDocumentosNotariales) = some .laRioja := by
  decide

/-- [Ley22/2009 33.2] 2.º A) Frontera: la cuota gradual se atribuye al Registro aunque el documento
comprenda un inmueble en otra Comunidad. -/
example : puntoConexionITP (documentoITP .cuotaGradualDeDocumentosNotariales) = some .madrid := by
  decide

/-- [Ley22/2009 33.2] 2.º C) 1.ª Los inmuebles mandan sobre la residencia del adquirente. -/
example : puntoConexionITP (documentoITP .bienesInmuebles) = some .cataluna := by decide

/-- [Ley22/2009 33.2] 2.º C) 3.ª Los bienes muebles y créditos van al adquirente. -/
example : puntoConexionITP (documentoITP .bienesMueblesCreditosYDerechosReales) = some .galicia := by
  decide

/-- [Ley22/2009 33.2] 2.º C) 5.ª Los préstamos, fianzas y arrendamientos no inmobiliarios también se
atribuyen al adquirente. -/
example : puntoConexionITP (documentoITP .prestamosFianzasArrendamientosNoInmobiliariosYPensiones) =
    some .galicia := by decide

/-- [Ley22/2009 33.2] 2.º C) 8.ª Una letra librada en Canarias se atribuye donde se libra. -/
example : puntoConexionITP (documentoITP .letrasDeCambioYDocumentosQueLasSuplen) = some .canarias := by
  decide

/-- [Ley22/2009 33.2] 2.º C) 8.ª Frontera: librada en el extranjero, manda el primer tenedor. -/
example : puntoConexionITP
    { documentoITP .letrasDeCambioYDocumentosQueLasSuplen with comunidadDelLibramiento := none } =
    some .andalucia := by decide

/-- [Ley22/2009 33.2] 2.º B) En las operaciones societarias el domicilio fiscal prevalece sobre el social
y sobre las operaciones. -/
example : puntoConexionITP
    { documentoITP .operacionesSocietarias with domicilioFiscalDeLaEntidad := some .cantabria } =
    some .cantabria := by decide

/-- [Ley22/2009 33.2] 2.º B) Sin domicilio fiscal ni social en una Comunidad, manda el lugar de las
operaciones. -/
example : puntoConexionITP (documentoITP .operacionesSocietarias) = some .extremadura := by decide

/-- [Ley22/2009 33.2] 2.º B) Laguna: con el domicilio social en Madrid y la sede de dirección efectiva en
otro Estado miembro ninguna de las tres reglas concurre. -/
example : puntoConexionITP
    { documentoITP .operacionesSocietarias with
      domicilioSocialDeLaEntidad := some .madrid,
      sedeDeDireccionEfectivaEnOtraAdministracionDeLaUnion := true } = none := by decide

/-- [Ley22/2009 33.2] 2.º B) c) Si el domicilio social está en el ámbito de otra Administración tributaria
de un Estado miembro, tampoco concurre el lugar de las operaciones. -/
example : puntoConexionITP
    { documentoITP .operacionesSocietarias with
      domicilioSocialEnOtraAdministracionDeLaUnion := true } = none := by decide

/-- [Ley22/2009 33.2] La concesión que excede una Comunidad se reparte por la media de población y
superficie: 60 % y 20 % dan 40 %. -/
example : porcentajeDeLaConcesionDeServicios 6000 2000 = 4000 := by decide

/-- [Ley22/2009 33.2] 2.º C) 7.ª La cuota de la anotación se limita al valor real de los bienes: 60 €
sobre una parte de 100 €. -/
example : cuotaDeLaAnotacionPreventiva (euros 300) 3 (euros 60) = euros 60 := by decide

/-- [Ley22/2009 33.2] 2.º C) 7.ª Si el valor real permite más, la cuota no supera la parte que resulta
del reparto: 100 € de 300 € entre tres. -/
example : cuotaDeLaAnotacionPreventiva (euros 300) 3 (euros 120) = euros 100 := by decide

/-- [Ley22/2009 34.2] En los juegos de suerte, envite o azar manda el lugar del hecho imponible. -/
example : puntoConexionJuego (hechoJuego .juegosDeSuerteEnviteOAzar) = some .madrid := by decide

/-- [Ley22/2009 34.3.a] En rifas, tómbolas y apuestas manda la Comunidad que autoriza. -/
example : puntoConexionJuego (hechoJuego .rifasTombolasYApuestas) = some .galicia := by decide

/-- [Ley22/2009 34.3.b] En las combinaciones aleatorias manda el ámbito, si no excede una Comunidad. -/
example : puntoConexionJuego (hechoJuego .combinacionesAleatorias) = some .murcia := by decide

/-- [Ley22/2009 34.3.b] Frontera: si el ámbito excede la Comunidad, el punto de conexión no queda
determinado. -/
example : puntoConexionJuego
    { hechoJuego .combinacionesAleatorias with ambitoDentroDeUnaSolaComunidad := false } = none := by
  decide

/-! ## 10. Ley 22/2009: rendimientos por índices de consumo, gestión y cuenta de gestión -/

/-- [Ley22/2009 35.2] Un índice del 30 % sobre 1.000 € de recaudación estatal imputa 300 €. -/
example : rendimientoPorIndice (euros 1000) ⟨.madrid, 3000⟩ = euros 300 := by decide

/-- [Ley22/2009 35.1] Con un índice del 30 %, el IVA cedido son 150 €: el 50 % de los 300 €
imputados. -/
example : rendimientoCedidoIVA (euros 1000) ⟨.madrid, 3000⟩ = euros 150 := by decide

/-- [Ley22/2009 36.1] Frontera entre porcentajes: el 58 % de la cerveza sobre los mismos 300 € imputados
son 174 €. -/
example : rendimientoCedidoCerveza (euros 1000) ⟨.madrid, 3000⟩ = euros 174 := by decide

/-- [Ley22/2009 35.2] Trampa: un índice de consumo nulo no imputa nada, y el porcentaje de cesión no lo
rescata. -/
example : rendimientoCedidoIVA (euros 1000) ⟨.madrid, 0⟩ = 0 := by decide

/-- [Ley22/2009 40.1] El 58 % del tipo estatal general, más el tipo estatal especial íntegro, más el tipo
autonómico íntegro: 580 + 200 + 50. -/
example : (⟨euros 1000, euros 200, euros 50⟩ : RendimientoHidrocarburos).cedido = euros 830 := by
  decide

/-- [Ley22/2009 40.1] Frontera entre componentes: el tipo especial se cede entero y el general no, de
modo que 1.000 € de cada uno no producen el mismo rendimiento cedido. -/
example : (⟨0, euros 1000, 0⟩ : RendimientoHidrocarburos).cedido = euros 1000 := by decide

/-- [Ley22/2009 44] El tipo autonómico de hidrocarburos se atribuye donde se produce el consumo final. -/
example : puntoConexionTipoAutonomicoHidrocarburos .galicia = .galicia := by decide

/-- [Ley22/2009 51] Frontera del límite relativo del IEDMT: 546 sobre 475 es justo el 15 % de
incremento. -/
example : (⟨475, 546⟩ : TipoIEDMT).dentroDelLimiteRelativo = true := by decide

/-- [Ley22/2009 51] Frontera del límite relativo del IEDMT: 547 sobre 475 ya lo excede. -/
example : (⟨475, 547⟩ : TipoIEDMT).dentroDelLimiteRelativo = false := by decide

/-- [Ley22/2009 51] Lectura en puntos: 1.975 puntos básicos sobre 475 son justo quince puntos
porcentuales más. -/
example : (⟨475, 1975⟩ : TipoIEDMT).dentroDelLimiteEnPuntos = true := by decide

/-- [Ley22/2009 58.1] La aplicación de los tributos cedidos corresponde a la Comunidad en siete de
ellos. -/
example : aplicacionPorLaComunidadAutonoma .patrimonio = true := by decide

/-- [Ley22/2009 58.1] El IRPF corresponde al Estado. -/
example : aplicacionPorLaComunidadAutonoma .irpf = false := by decide

/-- [Ley22/2009 54.1] El Impuesto sobre Sucesiones y Donaciones figura en la cuenta de gestión de
tributos cedidos. -/
example : sujetoALaCuentaDeGestion .sucesionesYDonaciones = true := by decide

/-- [Ley22/2009 54.1] El IRPF no figura en ella. -/
example : sujetoALaCuentaDeGestion .irpf = false := by decide

/-- [Ley22/2009 57] Suplencia estatal: si la Comunidad no usa su competencia sobre la escala autonómica,
rige la escala del Estado... salvo que la use, y entonces no hay suplencia. -/
example : suplenciaEstatal (.irpf .escalaAutonomica) = false := by decide

/-- [Ley22/2009 57] Suplencia estatal: en las materias que no se asumen rige la normativa del Estado. -/
example : suplenciaEstatal (.irpf .deduccionesDelEstado) = true := by decide

/-- [Ley22/2009 46.1] La Comunidad asume el tramo autonómico de vivienda habitual. -/
example : MateriaIRPF.asumible .tramoAutonomicoDeViviendaHabitual = true := by decide

/-- [Ley22/2009 46.1] No asume los pagos a cuenta. -/
example : MateriaIRPF.asumible .pagosACuenta = false := by decide

/-- [Ley22/2009 48.1] La Comunidad no asume el régimen de autoliquidación obligatoria del ISD. -/
example : MateriaISD.asumible .regimenDeAutoliquidacionObligatoria = false := by decide

/-- [Ley22/2009 49.1] La Comunidad no asume los derechos reales de garantía en el ITP. -/
example : MateriaITP.asumible .tipoDeDerechosRealesDeGarantia = false := by decide

/-- [Ley22/2009 50.2] Tampoco el hecho imponible ni los sujetos pasivos del juego. -/
example : MateriaJuego.asumible .sujetosPasivos = false := by decide

/-- [Ley22/2009 51] La clasificación de residuos queda fuera de las competencias autonómicas sobre el
depósito de residuos: sólo el incremento de tipos y la gestión. -/
example : MateriaResiduos.asumible .clasificacionDeResiduosYDeInstalaciones = false := by decide

/-- [Ley22/2009 43.2] El tipo autonómico de hidrocarburos del grupo A no puede pasar de 48 por mil
litros. -/
example : dentroDeLaBanda .productosDelGrupoA 48 = true := by decide

/-- [Ley22/2009 43.2] Frontera: 49 por mil litros ya excede la banda del grupo A. -/
example : dentroDeLaBanda .productosDelGrupoA 49 = false := by decide

/-- [Ley22/2009 43.2] El grupo C se mide por tonelada y su banda es mucho menor: 2 sí, 3 no. -/
example : dentroDeLaBanda .productosDelGrupoC 3 = false := by decide

/-- [Ley22/2009 43.2] Los epígrafes sin banda no admiten tipo autonómico. -/
example : dentroDeLaBanda .otroEpigrafe 0 = false := by decide

end CesionTributos

/-! ## 11. Concierto Económico: reparto de cuotas, umbral, puntos de conexión y cupo -/

section ConciertoVasco

open LeyEspanola.FinanciacionCCAA.ConciertoVasco

/-- [CEPV 1.Dos] El territorio vasco exacciona por la Diputación Foral. -/
example : Territorio.vasco.administracion = .diputacionForal := by decide

/-- [CEPV 1.Dos] El contrario del territorio común es el vasco. -/
example : Territorio.comun.contrario = .vasco := by decide

/-- [CEPV 1.Dos] El reparto exclusivo del Estado es el cien por cien para él. -/
example : Reparto.exclusivo .estado = (⟨10000, 0⟩ : Reparto) := by decide

/-- [CEPV 15.Dos] Un reparto proporcional del 30 % para la Diputación deja el 70 % al Estado. -/
example : Reparto.proporcional 3000 = (⟨7000, 3000⟩ : Reparto) := by decide

/-- [CEPV 15.Dos] Frontera: el reparto proporcional del cien por cien deja cero al Estado, y no un saldo
negativo. -/
example : Reparto.proporcional 10000 = (⟨0, 10000⟩ : Reparto) := by decide

/-- [CEPV 15.Dos] Con el reparto exclusivo del Estado, la Diputación no cobra nada aunque el importe sea
grande. -/
example : (Reparto.exclusivo .estado).cuota (euros 1000000) .diputacionForal = 0 := by decide

/-- [CEPV 15.Dos] Con el reparto exclusivo de la Diputación, cobra el importe entero. -/
example : (Reparto.exclusivo .diputacionForal).cuota (euros 1000) .diputacionForal = euros 1000 := by
  decide

/-- [CEPV 15.Dos] Un reparto del 25 % sobre 1.000 € da 250 € a la Diputación. -/
example : (Reparto.proporcional 2500).cuota (euros 1000) .diputacionForal = euros 250 := by decide

/-- [CEPV 14.Uno] Frontera del umbral: 12.000.000 € exactos no exceden de 12 millones. -/
example : superaElUmbral (euros 12000000) = false := by decide

/-- [CEPV 14.Uno] Frontera del umbral: 12.000.001 € ya lo exceden. -/
example : superaElUmbral (euros 12000001) = true := by decide

/-- [CEPV 14.Uno] Los 10 millones de la redacción anterior están hoy muy por debajo del umbral. -/
example : superaElUmbral (euros 10000000) = false := by decide

/-- [CEPV 14.Uno] El umbral son doce millones de euros en céntimos. -/
example : umbralVolumenOperaciones = 1200000000 := by decide

/-- [CEPV 14.Uno] El predicado decidible del umbral se cumple por encima del límite. -/
example : SuperaElUmbral (euros 13000000) := by decide

/-- [CEPV 14.Uno] Frontera: en el límite exacto el predicado no se cumple. -/
example : ¬ SuperaElUmbral (euros 12000000) := by decide

/-- [CEPV 15.Dos] El 25 % de 20.000.000 € son 2.500 puntos básicos. -/
example : proporcion (euros 5000000) (euros 20000000) = 2500 := by decide

/-- [CEPV 15.Dos] Trampa del total nulo: sin denominador la proporción es cero, no una división por
cero. -/
example : proporcion 0 0 = 0 := by decide

/-- [CEPV 15.Dos] Redondeo con la mitad hacia arriba: 1 sobre 20.000 son 0,5 puntos básicos y se
redondean a 1. -/
example : proporcion 1 20000 = 1 := by decide

/-- [CEPV 15.Dos] Frontera del redondeo: 1 sobre 20.001 queda por debajo de la mitad y son 0 puntos
básicos. -/
example : proporcion 1 20001 = 0 := by decide

/-- [CEPV 15.Dos] La proporción vasca es la del volumen vasco sobre el volumen de los dos territorios. -/
example : proporcionVasca (euros 5000000) (euros 15000000) = 2500 := by decide

/-- [CEPV 15.Dos] Sin volumen en ninguno de los dos territorios la proporción vasca es cero. -/
example : proporcionVasca 0 0 = 0 := by decide

/-- [CEPV 17.Dos] La distancia entre porcentajes no depende del orden de los argumentos. -/
example : distancia 3000 4500 = distancia 4500 3000 := by decide

/-- [CEPV 17.Dos] Frontera: quince puntos porcentuales son una variación significativa. -/
example : variacionSignificativa 3000 4500 = true := by decide

/-- [CEPV 17.Dos] Frontera: catorce con noventa y nueve puntos porcentuales no lo son. -/
example : variacionSignificativa 3000 4499 = false := by decide

/-- [CEPV 29.Nueve] Frontera: cuarenta puntos porcentuales son una variación sustancial. -/
example : variacionSustancial 3000 7000 = true := by decide

/-- [CEPV 29.Nueve] Frontera: treinta y nueve con noventa y nueve no lo son. -/
example : variacionSustancial 3000 6999 = false := by decide

/-- [CEPV 48.Primero] Las relaciones financieras tienen cinco principios. -/
example : principiosDeLasRelacionesFinancieras.length = 5 := by decide

/-- [CEPV 48.Quinto] Frontera de la tutela financiera: el 99 % del nivel de autonomía del régimen común
la rebaja y no vale. -/
example : laTutelaFinancieraNoReduceLaAutonomiaLocal 9900 = false := by decide

/-- [CEPV 48.Quinto] Frontera de la tutela financiera: igualar el 100 % sí vale. -/
example : laTutelaFinancieraNoReduceLaAutonomiaLocal 10000 = true := by decide

/-- [CEPV 1.Dos] Las Diputaciones ejercen seis funciones tributarias. -/
example : funcionesDeLasDiputaciones.length = 6 := by decide

/-- [CEPV 2.Uno] El sistema tributario vasco se somete a cinco principios. -/
example : principiosDelSistemaTributario.length = 5 := by decide

/-- [CEPV 3] La armonización impone cuatro obligaciones. -/
example : obligacionesDeArmonizacion.length = 4 := by decide

/-- [CEPV 3.b] Frontera de la presión fiscal equivalente: dos puntos porcentuales de diferencia no caben
en un margen cero. -/
example : presionFiscalEquivalente 2000 2100 0 = false := by decide

/-- [CEPV 3.b] Frontera de la presión fiscal equivalente: los mismos dos puntos caben en un margen de
cien puntos básicos. -/
example : presionFiscalEquivalente 2000 2100 100 = true := by decide

/-- [CEPV 3.b] La presión fiscal equivalente se mide en los dos sentidos: también cuando la vasca es
superior. -/
example : presionFiscalEquivalente 2100 2000 100 = true := by decide

/-- [CEPV 4] Los deberes de colaboración son seis. -/
example : deberesDeColaboracion.length = 6 := by decide

/-- [CEPV 5] Los planes conjuntos de inspección cubren tres objetivos. -/
example : objetivosDeLosPlanesConjuntos.length = 3 := by decide

/-- [CEPV 5] El Estado sólo tiene dos competencias exclusivas. -/
example : competenciasExclusivasDelEstado.length = 2 := by decide

/-- [CEPV 7.Uno.a)] Si el trabajo se presta en los dos territorios, se entiende prestado en el centro de
trabajo al que está adscrita la persona. -/
example : territorioDeLosTrabajos
    { territorioDePrestacion := .vasco, centroDeTrabajoDeLaPersona := .comun,
      sePrestaEnAmbosTerritoriosOEsIndeterminado := true } = .comun := by decide

/-- [CEPV 7.Uno.a)] Frontera: prestado en un solo territorio, manda el lugar de prestación y no el centro
de trabajo. -/
example : territorioDeLosTrabajos
    { territorioDePrestacion := .vasco, centroDeTrabajoDeLaPersona := .comun } = .vasco := by
  decide

/-- [CEPV 7.Uno.a)] El teletrabajo se entiende prestado en el centro de trabajo. -/
example : territorioDeLosTrabajos
    { territorioDePrestacion := .vasco, centroDeTrabajoDeLaPersona := .comun,
      sePrestaEnElExtranjeroOEsTeletrabajo := true } = .comun := by decide

/-- [CEPV 6.Uno] Quien reside en el País Vasco tributa por el IRPF ante la Diputación. -/
example : administracionDelIRPF .vasco = .diputacionForal := by decide

/-- [CEPV 6.Uno] Quien reside en el territorio común tributa ante el Estado. -/
example : administracionDelIRPF .comun = .estado := by decide

/-- [CEPV 7.Uno.c)] En la tributación conjunta manda el miembro con mayor base liquidable. -/
example : territorioDeLaUnidadFamiliar
    { residenciaHabitual := .comun, baseLiquidable := 30000 }
    { residenciaHabitual := .vasco, baseLiquidable := 40000 } = .vasco := by decide

/-- [CEPV 7.Uno.c)] Trampa del empate: con bases iguales el modelo se queda con el primer miembro que
recibe y no deja la unidad familiar sin territorio. -/
example : territorioDeLaUnidadFamiliar
    { residenciaHabitual := .comun, baseLiquidable := 30000 }
    { residenciaHabitual := .vasco, baseLiquidable := 30000 } = .comun := by decide

/-- [CEPV 49] El cupo global es la suma de los tres Territorios Históricos. -/
example : cupoGlobal (euros 100) (euros 200) (euros 300) = euros 600 := by decide

/-- [CEPV 52.Dos] Las cargas no asumidas son el total de gastos del Estado menos la asignación de las
competencias asumidas: 1.000 − 400. -/
example : importeDeLasCargasNoAsumidas
    { totalDeGastosDelPresupuestoDelEstado := euros 1000,
      asignacionDeLasCompetenciasAsumidas := euros 400 } = euros 600 := by decide

/-- [CEPV 52.Dos] Trampa: si la asignación supera el total de gastos, el importe queda en cero, no en un
saldo negativo. -/
example : importeDeLasCargasNoAsumidas
    { totalDeGastosDelPresupuestoDelEstado := euros 400,
      asignacionDeLasCompetenciasAsumidas := euros 1000 } = 0 := by decide

/-- [CEPV 52.Tres] Las cargas no asumidas que el texto enumera son tres. -/
example : cargasNoAsumidasEnumeradas.length = 3 := by decide

/-- [CEPV 52.Cuatro] La imputación aplica el índice del art. 57: 624 puntos básicos sobre 1.000 €. -/
example : imputacionAlTerritorioHistorico 624 (euros 1000) = 6240 := by decide

/-- [CEPV 57.Dos] El cupo bruto es la parte imputable de las cargas no asumidas. -/
example : cupoBruto { indiceDeImputacion := 624 } (euros 1000) = 6240 := by decide

/-- [CEPV 57.Dos] Frontera: un índice del cien por cien imputa todas las cargas. -/
example : cupoBruto { indiceDeImputacion := 10000 } (euros 1000) = euros 1000 := by decide

/-- [CEPV 55] [CEPV 56] El cupo líquido resta las compensaciones y suma los ajustes: 1.000 − 100 + 50
con un índice del 10 %. -/
example : cupoLiquido { indiceDeImputacion := 1000 } (euros 1000) (euros 100) (euros 50) =
    euros 50 := by decide

/-- [CEPV 56.Uno] Las compensaciones no pueden llevar el cupo líquido por debajo de cero. -/
example : cupoLiquido { indiceDeImputacion := 1000 } (euros 1000) (euros 1000) 0 = 0 := by decide

/-- [CEPV 56.Uno] Los conceptos compensables son tres. -/
example : conceptosCompensables.length = 3 := by decide

/-- [CEPV 56.Uno.c)] Con superávit en los Presupuestos Generales del Estado la compensación por el
déficit opera en sentido inverso. -/
example : laCompensacionPorElDeficitOperaEnSentidoInverso true = true := by decide

/-- [CEPV 50.Uno] El cupo del primer año del quinquenio lo aprueba la ley de las Cortes. -/
example : seApruebaPorLeyDeLasCortes ⟨1⟩ = true := by decide

/-- [CEPV 50.Dos] Frontera: en el segundo año ya no lo aprueba la ley y lo actualiza la Comisión
Mixta. -/
example : seActualizaPorLaComisionMixta ⟨2⟩ = true := by decide

/-- [CEPV 50.Uno] Frontera: en el primer año la Comisión Mixta no actualiza, porque aprueba la ley. -/
example : seActualizaPorLaComisionMixta ⟨1⟩ = false := by decide

/-- [CEPV 50.Uno] El quinquenio del cupo son cinco años. -/
example : aniosDelQuinquenioDelCupo = 5 := by decide

/-- [CEPV 53.Uno] El ajuste a consumo favorece al País Vasco cuando el índice de capacidad supera al de
consumo. -/
example : elAjusteFavoreceAlPaisVasco
    { indiceDeCapacidadRecaudatoria := 3000, indiceDeConsumo := 2500 } = true := by decide

/-- [CEPV 53.Uno] Frontera: con los índices iguales no hay ajuste que favorezca. -/
example : elAjusteFavoreceAlPaisVasco
    { indiceDeCapacidadRecaudatoria := 3000, indiceDeConsumo := 3000 } = false := by decide

/-- [CEPV 53.Uno] El sentido inverso tampoco favorece: si el consumo supera la capacidad, el ajuste va
en contra. -/
example : elAjusteFavoreceAlPaisVasco
    { indiceDeCapacidadRecaudatoria := 2500, indiceDeConsumo := 3000 } = false := by decide

/-- [CEPV 55.Uno] El ajuste por imposición directa no altera las cantidades que resulten. -/
example : ajustePorImposicionDirecta (euros 700) = euros 700 := by decide

/-- [CEPV 1.Dos] Frontera del régimen: el País Vasco no es Comunidad de régimen común. -/
example : ComunidadAutonoma.paisVasco.esRegimenComun = false := by decide

/-- [LOFCA DA1] El régimen foral del País Vasco se articula por Concierto Económico. -/
example : LeyEspanola.FinanciacionCCAA.LOFCA.regimenForal .paisVasco =
    some .conciertoEconomico := by decide

/-- [LOFCA DA2] El de Navarra, por Convenio. -/
example : LeyEspanola.FinanciacionCCAA.LOFCA.regimenForal .navarra =
    some .convenioEconomico := by decide

/-- [LOFCA DA1] Frontera: una Comunidad de régimen común no tiene régimen foral. -/
example : LeyEspanola.FinanciacionCCAA.LOFCA.regimenForal .madrid = none := by decide

end ConciertoVasco

/-! ## 12. Invariantes de los tres módulos -/

section InvariantesConcierto

open LeyEspanola.FinanciacionCCAA.ConciertoVasco

/-- [CEPV 49] El cupo global nunca baja de ninguno de los tres cupos que lo integran: sumar los cupos de
Álava, Vizcaya y Guipúzcoa no puede dar menos que cualquiera de ellos. -/
theorem el_cupo_global_no_baja_de_sus_cupos (a b c : Centimos) : a ≤ cupoGlobal a b c := by
  unfold cupoGlobal
  exact Nat.le_trans (Nat.le_add_right a b) (Nat.le_add_right (a + b) c)

/-- [CEPV 15.Uno] Un reparto exclusivo paga el importe entero a la Administración que exacciona. -/
theorem el_reparto_exclusivo_paga_el_importe_entero (importe : Centimos) :
    (Reparto.exclusivo .estado).cuota importe .estado = importe := by
  unfold Reparto.cuota Reparto.exclusivo aplicarPuntosBasicos
  exact Nat.mul_div_left importe (by decide : 0 < 10000)

/-- [CEPV 15.Dos] Todo reparto proporcional con una parte vasca de como mucho el cien por cien suma el
cien por cien: no se pierde ni se gana un punto básico en el reparto. -/
theorem el_reparto_proporcional_suma_el_cien_por_cien (p : PuntosBasicos) (h : p ≤ 10000) :
    (Reparto.proporcional p).alEstado + (Reparto.proporcional p).aLaDiputacion = 10000 := by
  show (10000 - p) + p = 10000
  exact Nat.sub_add_cancel h

/-- [CEPV 14.Uno] El umbral no se supera a sí mismo: el volumen igual al umbral no excede de él. -/
theorem el_umbral_no_se_supera_a_si_mismo : ¬ SuperaElUmbral umbralVolumenOperaciones := by
  simp [SuperaElUmbral]

/-- [CEPV 14.Uno] Quien no supera el umbral tampoco lo supera con menos volumen: la función es monótona
en el volumen de operaciones. -/
theorem por_debajo_del_umbral_se_sigue_estando_por_debajo (a b : Centimos) (h : a ≤ b)
    (hb : superaElUmbral b = false) : superaElUmbral a = false := by
  have hb' : ¬ umbralVolumenOperaciones < b := by simpa [superaElUmbral] using hb
  have : ¬ umbralVolumenOperaciones < a := fun hlt => hb' (Nat.lt_of_lt_of_le hlt h)
  simpa [superaElUmbral] using this

/-- [CEPV 55] [CEPV 56] El cupo líquido no supera nunca el cupo bruto más los ajustes: las
compensaciones sólo pueden restar. -/
theorem el_cupo_liquido_no_supera_el_bruto_mas_los_ajustes (p : ParametrosDelCupo)
    (cargas compensaciones ajustes : Centimos) :
    cupoLiquido p cargas compensaciones ajustes ≤ cupoBruto p cargas + ajustes := by
  unfold cupoLiquido
  exact Nat.add_le_add_right (Nat.sub_le _ _) _

/-- [CEPV 1.Dos] El territorio contrario es involutivo: el contrario del contrario es el de partida. -/
theorem los_territorios_son_involutivos (t : Territorio) : t.contrario.contrario = t := by
  cases t <;> rfl

/-- [CEPV 1.Dos] La Administración contraria también es involutiva. -/
theorem las_administraciones_son_involutivas (a : Administracion) : a.contraria.contraria = a := by
  cases a <;> rfl

/-- [CEPV 1.Dos] Sólo el territorio común exacciona por el Estado: si exacciona el Estado, es el
territorio común. -/
theorem solo_el_territorio_comun_exacciona_por_el_estado (t : Territorio)
    (h : t.administracion = .estado) : t = .comun := by
  cases t <;> simp [Territorio.administracion] at h ⊢

/-- [CEPV 55] [CEPV 56] Liquidación encadenada del cupo: con un índice de imputación del 10 % sobre
1.000 € de cargas no asumidas, el cupo bruto son 100 €; 100 € de compensaciones lo agotan y un solo
céntimo más de compensación lo dejan igualmente en cero, sin saldo negativo. -/
theorem la_compensacion_puede_agotar_el_cupo :
    cupoBruto { indiceDeImputacion := 1000 } (euros 1000) = euros 100 ∧
      cupoLiquido { indiceDeImputacion := 1000 } (euros 1000) (euros 100) 0 = 0 ∧
        cupoLiquido { indiceDeImputacion := 1000 } (euros 1000) (euros 100 + 1) 0 = 0 := by
  decide

end InvariantesConcierto

section InvariantesLOFCA

open LeyEspanola.FinanciacionCCAA.LOFCA

/-- [LOFCA 16.5] El Fondo Complementario nunca supera al de Compensación del que se calcula. -/
theorem el_fondo_complementario_no_supera_el_fondo (f : Centimos) : fondoComplementario f ≤ f := by
  unfold fondoComplementario
  exact Nat.div_le_of_le_mul (Nat.mul_le_mul_right f (by decide : 3333 ≤ 10000))

/-- [LOFCA 13.2] El Fondo de Suficiencia Global no crece al crecer la capacidad tributaria: lo que
aumenta la capacidad disminuye la transferencia. -/
theorem el_fondo_de_suficiencia_no_crece_con_la_capacidad (n c1 c2 t : Centimos) (h : c1 ≤ c2) :
    fondoDeSuficienciaGlobal n c2 t ≤ fondoDeSuficienciaGlobal n c1 t := by
  unfold fondoDeSuficienciaGlobal
  exact Nat.sub_le_sub_left (Nat.add_le_add_right h t) n

/-- [LOFCA 15.2] Igualar recursos y población da siempre los mismos recursos por habitante. -/
theorem igualar_recursos_y_poblacion_iguala_los_recursos_por_habitante (r p : Centimos) :
    mismosRecursosPorHabitante r p r p = true := by
  simp [mismosRecursosPorHabitante]

/-- [LOFCA 15.2] La comparación del Fondo de Garantía es simétrica: no depende del orden en que se den
las dos Comunidades. -/
theorem la_comparacion_del_fondo_es_simetrica (ra pa rb pb : Centimos) :
    mismosRecursosPorHabitante ra pa rb pb = mismosRecursosPorHabitante rb pb ra pa := by
  apply Bool.eq_iff_iff.mpr
  simp only [mismosRecursosPorHabitante, beq_iff_eq]
  rw [Nat.mul_comm pb ra]
  exact eq_comm

/-- [LOFCA 3.1] La mayoría absoluta exige más de la mitad de los votos: el Consejo no puede acordar con
una mayoría que sea exactamente la mitad de sus miembros. -/
theorem la_mayoria_absoluta_exige_mas_de_la_mitad (m a : Nat)
    (h : alcanzaLaMayoriaAbsoluta m a = true) : m < 2 * a := by
  simpa [alcanzaLaMayoriaAbsoluta] using h

/-- [LOFCA 16.3.b] El incremento por Ciudades con Estatuto de Autonomía respeta su tipo: el importe
multiplicado por mil no supera quince veces la cantidad de la letra a). -/
theorem el_incremento_por_ciudades_respeta_su_tipo (c : Centimos) :
    incrementoPorCiudadesConEstatutoDeAutonomia c * 1000 ≤ 15 * c := by
  unfold incrementoPorCiudadesConEstatutoDeAutonomia
  exact Nat.div_mul_le_self (15 * c) 1000

/-- [LOFCA 24.1] La Junta Arbitral crece con cada Comunidad en conflicto y nunca baja de los cuatro
vocales del Estado. -/
theorem la_junta_arbitral_crece_con_las_comunidades (n : Nat) : 4 ≤ vocalesDeLaJuntaArbitral n := by
  unfold vocalesDeLaJuntaArbitral vocalesDelEstadoEnLaJuntaArbitral
  exact Nat.le_add_right 4 _

/-- [LOFCA 23.5] Frontera del procedimiento simplificado: el umbral no distingue el orden en que se dan
las dos cuotas. -/
theorem el_procedimiento_simplificado_no_distingue_el_orden (a b : Centimos) :
    procedeElProcedimientoSimplificado a b → procedeElProcedimientoSimplificado b a := by
  unfold procedeElProcedimientoSimplificado
  rintro ⟨h1, h2⟩
  exact ⟨h2, h1⟩

/-- [LOFCA 16.1] La aprobación del Fondo por las dos Cámaras es conmutativa: la distribución no depende
del orden en que se hayan producido las aprobaciones. -/
theorem la_aprobacion_del_fondo_es_conmutativa (d : DistribucionDelFondo)
    (h : d.aprobadaPorLasCortes) :
    DistribucionDelFondo.aprobadaPorLasCortes
      { aprobadaPorElCongreso := d.aprobadaPorElSenado
        aprobadaPorElSenado := d.aprobadaPorElCongreso } := by
  exact ⟨h.2, h.1⟩

/-- [LOFCA 11] El tope de cesión nunca pasa del cien por cien: la lista cerrada del art. 11 no permite
ceder más de lo que el tributo recauda. -/
theorem el_tope_de_cesion_nunca_pasa_del_cien_por_cien (t : TributoCedible) :
    limiteDeCesion t ≤ 100 := by
  cases t <;> decide

end InvariantesLOFCA

section InvariantesCesion

open LeyEspanola.FinanciacionCCAA.CesionTributos

/-- [Ley22/2009 26.2] [Ley22/2009 35.1] [Ley22/2009 42.1] Los porcentajes de cesión del art. 25.1 son una
partición: dos tributos al 50 %, seis al 58 % y ocho al 100 %. -/
theorem los_porcentajes_de_cesion_son_una_particion :
    (todosLosTributosCedidos.filter fun t => porcentajeCedido t == 50) = [.irpf, .iva] ∧
      (todosLosTributosCedidos.filter fun t => porcentajeCedido t == 58).length = 6 ∧
        (todosLosTributosCedidos.filter fun t => porcentajeCedido t == 100).length = 8 := by
  decide

/-- [Ley22/2009 25.1] Ningún tributo cedido se cede en el cero por ciento: figurar en la lista del
art. 25.1 es ceder algo. -/
theorem ningun_tributo_cedido_se_cede_en_cero (t : TributoCedido) : porcentajeCedido t ≠ 0 := by
  cases t <;> decide

/-- [Ley22/2009 44] El tipo autonómico de hidrocarburos se cede entero: el 58 % no le alcanza. -/
theorem el_tipo_autonomico_se_cede_entero (tipo : Centimos) :
    (⟨0, 0, tipo⟩ : RendimientoHidrocarburos).cedido = tipo := by
  have h0 : aplicarPorcentaje 0 58 = 0 := by decide
  unfold RendimientoHidrocarburos.cedido
  rw [h0]
  simp

/-- [Ley22/2009 42.1] La electricidad, que se cede al 100 %, no sufre reducción alguna: su rendimiento
cedido es el rendimiento imputado por el índice de consumo. -/
theorem la_electricidad_no_se_ve_reducida (total : Centimos) (i : IndiceDeConsumo) :
    rendimientoCedidoElectricidad total i = rendimientoPorIndice total i := by
  unfold rendimientoCedidoElectricidad porcentajeCedido aplicarPorcentaje
  exact Nat.mul_div_left (rendimientoPorIndice total i) (by decide : 0 < 100)

/-- [Ley22/2009 28.5] Los ciento ochenta y tres días son la frontera de la regla especial: hasta ese día
inclusive manda el núcleo de actividades o intereses y a partir del siguiente la regla no se aplica, sea
cual sea la Comunidad. -/
theorem los_ciento_ochenta_y_tres_dias_son_la_frontera (ca : ComunidadAutonoma) :
    (⟨183, ca⟩ : SinPermanenciaSuficiente).residencia = some ca ∧
      (⟨184, ca⟩ : SinPermanenciaSuficiente).residencia = none := by
  cases ca <;> decide

end InvariantesCesion

end LeyEspanola.Pruebas.AdversarialesCCAA
