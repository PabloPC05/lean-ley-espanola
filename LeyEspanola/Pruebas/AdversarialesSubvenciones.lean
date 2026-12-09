import LeyEspanola.Subvenciones.LeyGeneralSubvenciones

/-!
# Pruebas adversariales de la Ley General de Subvenciones y del *de minimis*

Casos límite, trampas jurídicas y propiedades de seguridad sobre
`LeyEspanola/Subvenciones/LeyGeneralSubvenciones.lean`, escritos contra el texto oficial y no contra los
`example` del módulo probado: la **Ley 38/2003, de 17 de noviembre, General de Subvenciones**
(`BOE-A-2003-20977`, consolidado a 03/10/2026) y el **Reglamento (UE) 2023/2831**, de 13 de diciembre de
2023 (https://eur-lex.europa.eu/eli/reg/2023/2831/oj). En cada frontera se busca el caso que queda justo
dentro y el que queda justo fuera.

Los importes van en céntimos de euro (`euros n` = `n * 100`) y los porcentajes en puntos básicos
(50 % = 5000), como en `LeyEspanola.Subvenciones.Tipos`. Las fechas del *de minimis* se dan completas (día,
mes y año), porque la ventana se evalúa de fecha a fecha y no por ejercicios.

Criterio de las fronteras: el texto dice «exceda de», «superior a», «más de» o «supere» para dejar el
límite fuera del efecto, y «no exceda», «igual o superior», «hasta» o «transcurrido» para dejarlo dentro.
De ahí que una subvención de 30.000 euros exactos no obligue a acreditar los plazos de pago del art. 13.3bis
y una de 30.001 sí; que una subvención de 60.000 euros exactos no exija la autorización previa del art. 29.3;
que un perjuicio de 30.000 euros exactos no habilite la sanción no pecuniaria del art. 62.2; y que 300.000
euros exactos quepan en el umbral *de minimis* y 300.001 no. En el procedimiento de reintegro, el módulo
sitúa la caducidad del art. 42.4 al mes siguiente del duodécimo y no en el duodécimo —lectura de
«transcurrido el plazo» en la que el día del vencimiento todavía está dentro—; las pruebas fijan esa frontera
para que un cambio de lectura no pase inadvertido.

Cobertura: 224 comprobaciones `example ... := by decide` y 28 teoremas en cinco bloques:

1. **Prohibiciones** (art. 13): la frontera de los 30.000 euros del 13.3bis y el nivel de cumplimiento
   («igual o superior») del último párrafo; que la excepción por naturaleza de la subvención del 13.2 no
   alcanza ni al 13.3 ni al 13.3bis; que la letra c) del 13.2 es la única prohibición que no se aprecia de
   forma automática (13.4 y 13.6); y que el tope de cinco años del 13.5 solo rige cuando la prohibición no
   deriva de sentencia o resolución firme.
2. **Subcontratación** (art. 29): el tope del 50 por ciento con su frontera exacta y su desplazamiento por
   las bases (29.2); el umbral del 29.3 —más del 20 por ciento y más de 60.000 euros— con las dos lecturas
   de «dicho importe»; que la autorización previa no levanta el tope; el fraccionamiento del 29.4 y el
   aumento de coste sin valor añadido; y el 29.7.c, donde el pago porcentual a un intermediario o asesor se
   prohíbe solo si no está justificado con referencia al valor de mercado del trabajo realizado, con
   independencia de los datos de la entidad vinculada.
3. **Reintegro** (arts. 36 a 42): el 37.2 —aproximación significativa **y** actuación inequívoca, las dos
   juntas—, la garantía de que no se reintegra más de lo percibido, el exceso del 37.3, el 4,0625 por ciento
   del 38.2 frente a la lectura aditiva, los cuatro años del 39.1 con sus hitos de cómputo, la responsabilidad
   de administradores, socios y causahabientes del 40 y la caducidad del 42.4.
4. **Sanciones** (arts. 52 a 69): los rangos de 75 a 900 y de 150 a 6.000 euros del 61.1 y 61.2; el tanto, el
   doble y el triple del 62.1 y 63.1; el 50 por ciento que el 62.2 exige a la infracción grave y que el 63.2
   no exige a la muy grave; el reintegro sin requerimiento, que solo exime en las letras b) y d) del art. 58;
   la graduación del 60.1 a 60.3; los topes conjuntos del 60.4 y 60.5; y los cuatro años del 65.1 a 65.4.
5. **Reglamento (UE) 2023/2831**: el umbral de 300.000 euros por única empresa en cualquier período móvil de
   tres años, con casos que separan la ventana móvil del año natural —200.000 euros el 31/12/2024 y 150.000
   el 1/1/2027 no caben, aunque caigan en ejercicios distintos— y con la frontera del día del aniversario; la
   prohibición de fraccionamiento del 3.7; la única empresa del 2.2; las exclusiones del 1.1; el equivalente
   bruto del art. 4; la acumulación del art. 5; y los diez años de conservación de registros del 6.4.

No se ha encontrado ningún defecto en el módulo probado: todas las fronteras dan el resultado que impone el
texto. Lo que las pruebas hacen visible y no se toca aquí es que `LaCaducidadInterrumpeLaPrescripcion` se
llama como una afirmación pero vale `false`, que es lo que manda el precepto ([LGS 42.4] en el módulo: «los
procedimientos caducados no interrumpirán el plazo de prescripción»); el docstring lo explica, pero el nombre
invita a leerlo al revés. Y `Fecha` no valida el calendario —`fecha 29 2 2027` existe como dato—, como el
propio módulo advierte al no fijar el vencimiento del 29 de febrero.
-/

namespace LeyEspanola.Pruebas.AdversarialesSubvenciones

open LeyEspanola.Subvenciones LeyEspanola.Subvenciones.LeyGeneralSubvenciones

/-! ## 1. Prohibiciones para ser beneficiario (art. 13) -/

example : umbralDeAcreditacionDeLosPlazosDePago = euros 30000 := by decide
example : diasHabilesParaAcreditarLosPlazosDePago = 10 := by decide
example : PlazoDeAcreditacionEnDias true = 10 := by decide
example : PlazoDeAcreditacionEnDias false = 10 := by decide
example : ExigeAcreditarLosPlazosDePago { importe := euros 30000, sujetoALaLey3_2004 := true } = false := by
  decide
example : ExigeAcreditarLosPlazosDePago { importe := euros 30001, sujetoALaLey3_2004 := true } = true := by
  decide
example : ExigeAcreditarLosPlazosDePago { importe := euros 50000, sujetoALaLey3_2004 := false } = false := by
  decide
example : ConcurreLaProhibicionPorMorosidad 5000
    { importe := euros 50000, sujetoALaLey3_2004 := true, nivelDeCumplimiento := 4999 } = true := by decide
example : ConcurreLaProhibicionPorMorosidad 5000
    { importe := euros 50000, sujetoALaLey3_2004 := true, nivelDeCumplimiento := 5000 } = false := by decide
example : ConcurreLaProhibicionPorMorosidad 5000
    { importe := euros 30000, sujetoALaLey3_2004 := true, nivelDeCumplimiento := 0 } = false := by decide
example : ConcurreLaProhibicionPorMorosidad 0 { importe := euros 50000, sujetoALaLey3_2004 := false } =
    false := by decide
example : ConcurreAlgunaProhibicion 0 { prohibiciones := [.sancionFirmeDePerdida] } = true := by decide
example : ConcurreAlgunaProhibicion 0
    { prohibiciones := [.condenaPenalFirme], excepcionPorNaturalezaDeLaSubvencion := true } = false := by
  decide
example : ConcurreAlgunaProhibicion 0
    { prohibicionesAbsolutas := [.asociacionConInscripcionSuspendida],
      excepcionPorNaturalezaDeLaSubvencion := true } = true := by decide
example : ConcurreAlgunaProhibicion 5000
    { importe := euros 50000, sujetoALaLey3_2004 := true, nivelDeCumplimiento := 4000,
      excepcionPorNaturalezaDeLaSubvencion := true } = true := by decide
example : PuedeObtenerLaCondicion 0 { prohibiciones := [.noAlCorrienteDeReintegro] } = false := by decide
example : PuedeObtenerLaCondicion 5000
    { importe := euros 50000, sujetoALaLey3_2004 := true, nivelDeCumplimiento := 4999 } = false := by decide
example : PuedeObtenerLaCondicion 5000
    { importe := euros 50000, sujetoALaLey3_2004 := true, nivelDeCumplimiento := 5000 } = true := by decide
example : SeApreciaDeFormaAutomatica .condenaPenalFirme = true := by decide
example : SeApreciaDeFormaAutomatica .agrupacionConMiembroProhibido = true := by decide
example : SeApreciaDeFormaAutomatica .continuacionDeEmpresaProhibida = true := by decide
example : SeApreciaDeFormaAutomatica .resolucionFirmeDeContrato = false := by decide
example : AlcanceMaximoDeLaProhibicionEnAnios false = some 5 := by decide
example : AlcanceMaximoDeLaProhibicionEnAnios true = none := by decide
example : ValeComoAcreditacionDePagos
    { permiteElCobroAnticipadoDelProveedor := true, costeACargoDelCliente := true } = true := by decide
example : ValeComoAcreditacionDePagos
    { permiteElCobroAnticipadoDelProveedor := true, costeACargoDelCliente := false } = false := by decide
example : AcreditaPorSiSoloElNivelDeCumplimiento .certificacionDelOrganoDeAdministracion = true := by decide
example : AcreditaPorSiSoloElNivelDeCumplimiento .justificanteDeHaberSolicitadoElMedio = false := by decide
example : AcreditacionEnPlazo { diasTranscurridos := 10 } = true := by decide
example : AcreditacionEnPlazo { diasTranscurridos := 10, plazoDeLasBasesEnDias := some 9 } = false := by
  decide
example : AcreditacionEnPlazo { diasTranscurridos := 0, plazoDeLasBasesEnDias := some 0 } = true := by decide

theorem la_prohibicion_del_13_3bis_decide_sola (nivelExigido : PuntosBasicos)
    (s : SituacionDelSolicitante) (h : ExigeAcreditarLosPlazosDePago s = true)
    (hn : s.nivelDeCumplimiento < nivelExigido) :
    ConcurreLaProhibicionPorMorosidad nivelExigido s = true := by
  unfold ConcurreLaProhibicionPorMorosidad CumpleElNivelDeLosPlazosDePago
  rw [h]
  simp [Nat.not_le_of_lt hn]

theorem alcanzado_el_nivel_no_concurre_la_morosidad (nivelExigido : PuntosBasicos)
    (s : SituacionDelSolicitante) (h : nivelExigido ≤ s.nivelDeCumplimiento) :
    ConcurreLaProhibicionPorMorosidad nivelExigido s = false := by
  unfold ConcurreLaProhibicionPorMorosidad CumpleElNivelDeLosPlazosDePago
  simp [decide_eq_true h]

theorem la_excepcion_por_naturaleza_no_salva_la_morosidad (nivelExigido : PuntosBasicos)
    (s : SituacionDelSolicitante) (hexc : s.excepcionPorNaturalezaDeLaSubvencion = true)
    (h : ExigeAcreditarLosPlazosDePago s = true) (hn : s.nivelDeCumplimiento < nivelExigido) :
    ConcurreAlgunaProhibicion nivelExigido s = true := by
  unfold ConcurreAlgunaProhibicion ConcurreLaProhibicionPorMorosidad CumpleElNivelDeLosPlazosDePago
  rw [hexc, h]
  simp [Nat.not_le_of_lt hn]

theorem la_asociacion_del_13_3_no_admite_excepcion (s : SituacionDelSolicitante)
    (h : s.prohibicionesAbsolutas = [.asociacionConInscripcionSuspendida]) :
    ConcurreAlgunaProhibicion 0 s = true := by
  unfold ConcurreAlgunaProhibicion ConcurreLaProhibicionPorMorosidad
  rw [h]
  simp

theorem solo_la_letra_c_del_art13_2_escapa_de_la_apreciacion_automatica (p : Prohibicion)
    (h : SeApreciaDeFormaAutomatica p = false) : p = .resolucionFirmeDeContrato := by
  cases p <;> simp [SeApreciaDeFormaAutomatica] at h ⊢

theorem con_sentencia_no_hay_tope_legal_de_cinco_anios (anios : Nat)
    (h : AlcanceMaximoDeLaProhibicionEnAnios true = some anios) : False := by
  simp [AlcanceMaximoDeLaProhibicionEnAnios] at h

/-! ## 2. Subcontratación (art. 29) y valor de mercado del pago porcentual (art. 29.7.c) -/

/-- [LGS 29.2] El 60 por ciento con contrato escrito y autorización previa, pero sin que las bases
eleven el tope por defecto del 50 por ciento: papeles en regla y tope incumplido. -/
def subcontratacionSesentaPorCientoConPapeles : Subcontratacion :=
  { importeDeLaActividadSubvencionada := euros 100000, importeDeLaSubvencion := euros 100000,
    importeConcertado := euros 60000, contratoPorEscrito := true,
    autorizadaPreviamentePorLaEntidadConcedente := true }

/-- [LGS 29.4] El 40 por ciento autorizado, pero fraccionado para eludir los requisitos. -/
def subcontratacionFraccionada : Subcontratacion :=
  { subcontratacionDelCuarentaPorCientoAutorizada with fraccionadaParaEludirLosRequisitos := true }

/-- [LGS 29.2, párrafo 2.º] El 40 por ciento autorizado, pero la actividad concertada aumenta el coste
sin aportar valor añadido. -/
def subcontratacionQueAumentaElCoste : Subcontratacion :=
  { subcontratacionDelCuarentaPorCientoAutorizada with aumentaElCosteSinValorAniadido := true }

/-- [LGS 29.2] El 40 por ciento autorizado por una normativa reguladora que no prevé la
subcontratación. -/
def subcontratacionNoPrevista : Subcontratacion :=
  { subcontratacionDelCuarentaPorCientoAutorizada with previstaEnLaNormativaReguladora := false }

/-- [LGS 29.2] El 60 por ciento con papeles y con bases que elevan el tope al 59,99 por ciento: un punto
básico por debajo de lo concertado. -/
def subcontratacionConTopeDe5999 : Subcontratacion :=
  { subcontratacionDelSesentaPorCientoAutorizada with porcentajeDeLasBases := some 5999 }

example : topeDeSubcontratacionPorDefecto = 5000 := by decide
example : porcentajeQueExigeAutorizacionPrevia = 2000 := by decide
example : importeQueExigeAutorizacionPrevia = euros 60000 := by decide
example : TopeDeSubcontratacion {} = 5000 := by decide
example : TopeDeSubcontratacion { porcentajeDeLasBases := some 2500 } = 2500 := by decide
example : DentroDelTope subcontratacionDelCuarentaPorCiento = true := by decide
example : DentroDelTope subcontratacionDelSesentaPorCiento = false := by decide
example : DentroDelTope subcontratacionDelSesentaPorCientoAutorizada = true := by decide
example : DentroDelTope subcontratacionConTopeDe5999 = false := by decide
example : DentroDelTope
    { importeDeLaActividadSubvencionada := euros 100000, importeConcertado := euros 50000 } = true := by
  decide
example : DentroDelTope
    { importeDeLaActividadSubvencionada := euros 100000, importeConcertado := euros 50001 } = false := by
  decide
example : ExcedeElPorcentajeDelVeinte
    { importeDeLaSubvencion := euros 100000, importeConcertado := euros 20000 } = false := by decide
example : ExcedeElPorcentajeDelVeinte
    { importeDeLaSubvencion := euros 100000, importeConcertado := euros 20001 } = true := by decide
example : ExigeAutorizacionPrevia {} subcontratacionDelCuarentaPorCiento = true := by decide
example : ExigeAutorizacionPrevia {} subcontratacionBajoElUmbralDeSesentaMil = false := by decide
example : ExigeAutorizacionPrevia { importeDelArt29_3EsElDeLaSubvencion := false }
    subcontratacionDelCuarentaPorCiento = false := by decide
example : ExigeAutorizacionPrevia {}
    { importeDeLaSubvencion := euros 60000, importeConcertado := euros 20000 } = false := by decide
example : ExigeAutorizacionPrevia {}
    { importeDeLaSubvencion := euros 60001, importeConcertado := euros 20001 } = true := by decide
example : ImporteDeReferenciaDelArt29_3 {}
    { importeDeLaSubvencion := euros 70000, importeConcertado := euros 15000 } = euros 70000 := by decide
example : ImporteDeReferenciaDelArt29_3 { importeDelArt29_3EsElDeLaSubvencion := false }
    { importeDeLaSubvencion := euros 70000, importeConcertado := euros 15000 } = euros 15000 := by decide
example : SubcontratacionPermitida {} subcontratacionDelCuarentaPorCiento = false := by decide
example : SubcontratacionPermitida {} subcontratacionDelCuarentaPorCientoAutorizada = true := by decide
example : SubcontratacionPermitida {} subcontratacionDelSesentaPorCiento = false := by decide
example : SubcontratacionPermitida {} subcontratacionDelSesentaPorCientoAutorizada = true := by decide
example : SubcontratacionPermitida {} subcontratacionFraccionada = false := by decide
example : SubcontratacionPermitida {} subcontratacionQueAumentaElCoste = false := by decide
example : SubcontratacionPermitida {} subcontratacionNoPrevista = false := by decide
example : SubcontratacionPermitida {} subcontratacionBajoElUmbralDeSesentaMil = true := by decide
example : SubcontratacionPermitida {} subcontratacionConTopeDe5999 = false := by decide
example : SubcontratacionPermitida {} subcontratacionSesentaPorCientoConPapeles = false := by decide

example : CumpleLosRequisitosDeVinculada
    { autorizacionExpresaDelOrganoConcedente := true, importeSubvencionable := euros 4000,
      costeIncurridoPorLaVinculada := euros 5000 } = true := by decide
example : ConcertacionProhibida .entidadVinculadaConElBeneficiario
    { autorizacionExpresaDelOrganoConcedente := true, importeSubvencionable := euros 5000,
      costeIncurridoPorLaVinculada := euros 5000 } = false := by decide
example : ConcertacionProhibida .entidadVinculadaConElBeneficiario
    { autorizacionExpresaDelOrganoConcedente := false, importeSubvencionable := euros 5000,
      costeIncurridoPorLaVinculada := euros 5000 } = true := by decide
example : ConcertacionProhibida .entidadVinculadaConElBeneficiario
    { autorizacionExpresaDelOrganoConcedente := true, importeSubvencionable := euros 5001,
      costeIncurridoPorLaVinculada := euros 5000 } = true := by decide
example : ConcertacionProhibida .incursoEnLasProhibicionesDelArt13 {} = true := by decide
example : ConcertacionProhibida .perceptorDeOtrasSubvencionesParaLaActividad {} = true := by decide
example : ConcertacionProhibida .solicitanteSinSubvencionEnLaMismaConvocatoria {} = true := by decide
example : ConcertacionProhibida (.intermediarioConPagoPorcentual true) {} = false := by decide
example : ConcertacionProhibida (.intermediarioConPagoPorcentual false) {} = true := by decide
example : ConcertacionProhibida (.intermediarioConPagoPorcentual true)
    { autorizacionExpresaDelOrganoConcedente := false } = false := by decide
example : ConcertacionProhibida (.intermediarioConPagoPorcentual false)
    { autorizacionExpresaDelOrganoConcedente := true, importeSubvencionable := euros 5000,
      costeIncurridoPorLaVinculada := euros 5000 } = true := by decide
example : RespondeFrenteALaAdministracion .beneficiario = true := by decide
example : RespondeFrenteALaAdministracion .contratista = false := by decide
example : CumpleLosLimitesDeLaActividadConcertada true true = true := by decide
example : CumpleLosLimitesDeLaActividadConcertada true false = false := by decide
example : CumpleLosLimitesDeLaActividadConcertada false true = false := by decide

theorem la_autorizacion_previa_no_levanta_el_tope_del_art29_2 :
    SubcontratacionPermitida {} subcontratacionSesentaPorCientoConPapeles = false := by decide

theorem sin_contrato_escrito_no_se_concierta (c : Criterios) (s : Subcontratacion)
    (he : ExigeAutorizacionPrevia c s = true) (hc : s.contratoPorEscrito = false) :
    SubcontratacionPermitida c s = false := by
  unfold SubcontratacionPermitida
  rw [he]
  simp [hc]

theorem fuera_de_la_normativa_reguladora_no_hay_subcontratacion (c : Criterios)
    (s : Subcontratacion) (h : s.previstaEnLaNormativaReguladora = false) :
    SubcontratacionPermitida c s = false := by
  unfold SubcontratacionPermitida
  simp [h]

theorem el_valor_de_mercado_es_el_unico_criterio_del_art29_7_c (j : Bool) (v w : EntidadVinculada) :
    ConcertacionProhibida (.intermediarioConPagoPorcentual j) v =
      ConcertacionProhibida (.intermediarioConPagoPorcentual j) w := rfl

theorem respetar_el_tope_no_legitima_al_intermediario_sin_valor_de_mercado :
    DentroDelTope subcontratacionDelCuarentaPorCientoAutorizada = true ∧
      ConcertacionProhibida (.intermediarioConPagoPorcentual false) {} = true := by decide

/-! ## 3. Reintegro, interés de demora y prescripción (arts. 36 a 42) -/

example : ObligaADevolverLasCantidades = true := by decide
example : ProcedeLaRevisionDeOficio false = true := by decide
example : ProcedeLaRevisionDeOficio true = false := by decide
example : ProcedeElReintegro [] = false := by decide
example : ProcedeElReintegro [.falseamientoDeLasCondiciones] = true := by decide
example : ProcedeElReintegro [.faltaOInsuficienciaDeJustificacion, .resistenciaALasActuacionesDeControl] =
    true := by decide
example : ProcedeElReintegro [.decisionDeLaUnionEuropea] = true := by decide
example : AplicaCriteriosDeGraduacion { seAproximaDeModoSignificativo := true } = false := by decide
example : AplicaCriteriosDeGraduacion { actuacionInequivocamenteTendente := true } = false := by decide
example : CantidadAReintegrar (euros 10000) {} = euros 10000 := by decide
example : CantidadAReintegrar (euros 10000)
    { seAproximaDeModoSignificativo := true, actuacionInequivocamenteTendente := true,
      porcentajeSegunLosCriteriosDeGraduacion := 4000 } = euros 4000 := by decide
example : CantidadAReintegrar (euros 10000)
    { seAproximaDeModoSignificativo := true, actuacionInequivocamenteTendente := false,
      porcentajeSegunLosCriteriosDeGraduacion := 4000 } = euros 10000 := by decide
example : ReintegroDelExcesoSobreElCoste actividadSobrefinanciada = euros 2000 := by decide
example : ReintegroDelExcesoSobreElCoste
    { importe := euros 10000, otrasAportaciones := euros 5000, costeDeLaActividad := euros 12000 } =
    euros 3000 := by decide
example : ReintegroDelExcesoSobreElCoste { importe := euros 6000, costeDeLaActividad := euros 10000 } =
    0 := by decide
example : InteresDeDemoraEnCentiPuntosBasicos {} 32500 none = 40625 := by decide
example : InteresDeDemoraEnCentiPuntosBasicos {} 30000 none = 37500 := by decide
example : InteresDeDemoraEnCentiPuntosBasicos { incrementoDelInteresLegalEsMultiplicativo := false } 30000
    none = 280000 := by decide
example : InteresDeDemoraEnCentiPuntosBasicos {} 32500 (some 40000) = 40000 := by decide
example : plazoDePrescripcionDelReintegroEnAnios = 4 := by decide
example : InicioDelComputo {} = .vencimientoDelPlazoParaJustificar := by decide
example : InicioDelComputo
    { concedidaPorConcurrenciaDeSituacion := true, condicionesQueDebenMantenerseDuranteUnPeriodo := true } =
    .fechaDeLaConcesion := by decide
example : InicioDelComputo { condicionesQueDebenMantenerseDuranteUnPeriodo := true } =
    .vencimientoDelPeriodoDeCondiciones := by decide
example : Prescrito { aniosHastaLaAccionDeLaAdministracion := 3 } = false := by decide
example : Prescrito { aniosHastaLaAccionDeLaAdministracion := 4 } = true := by decide
example : Prescrito { aniosHastaLaAccionDeLaAdministracion := 4, interrumpida := true } = false := by decide
example : RespondeConCaracterPrincipal .entidadColaboradora = true := by decide
example : RespondeConCaracterPrincipal .miembroDeLaEntidadDelArt11 = false := by decide
example : RespondeSolidariamente .miembroDeLaEntidadDelArt11 = true := by decide
example : ResponsabilidadDelTercero .representanteLegalQueCeso = .subsidiaria := by decide
example : ResponsabilidadDelTercero .socioDeSociedadDisuelta = .solidaria := by decide
example : ResponsabilidadDelTercero .causahabienteDelFallecido = .laQueFijeElDerechoSucesorio := by decide
example : ReintegroACargoDelSocio (euros 10000) (euros 3000) = euros 3000 := by decide
example : ReintegroACargoDelSocio (euros 2000) (euros 3000) = euros 2000 := by decide
example : ElReintegroEsIndependienteDeLaSancion = true := by decide
example : plazoMaximoDelProcedimientoDeReintegroEnMeses = 12 := by decide
example : Caducado { mesesTranscurridos := 12 } = false := by decide
example : Caducado { mesesTranscurridos := 13 } = true := by decide
example : Caducado { mesesTranscurridos := 13, resueltaYNotificada := true } = false := by decide
example : LaCaducidadInterrumpeLaPrescripcion = false := by decide

theorem con_una_sola_causa_basta_para_el_reintegro (c : CausaDeReintegro)
    (cs : List CausaDeReintegro) : ProcedeElReintegro (c :: cs) = true := by
  unfold ProcedeElReintegro
  simp

theorem antes_de_los_cuatro_anios_no_prescribe (p : ComputoDeLaPrescripcion)
    (h : p.aniosHastaLaAccionDeLaAdministracion < plazoDePrescripcionDelReintegroEnAnios) :
    Prescrito p = false := by
  unfold Prescrito
  simp [Nat.not_le_of_lt h]

theorem la_caducidad_no_extingue_el_reintegro :
    Caducado { mesesTranscurridos := 13 } = true ∧ LaCaducidadInterrumpeLaPrescripcion = false := by
  decide

theorem no_se_reintegra_mas_de_lo_percibido (importe : Centimos) (c : CumplimientoAproximado)
    (h : c.porcentajeSegunLosCriteriosDeGraduacion ≤ 10000) :
    CantidadAReintegrar importe c ≤ importe := by
  unfold CantidadAReintegrar AplicaCriteriosDeGraduacion
  split
  · unfold aplicarPuntosBasicos
    have hle : importe * c.porcentajeSegunLosCriteriosDeGraduacion ≤ importe * 10000 :=
      Nat.mul_le_mul_left importe h
    exact Nat.le_trans (Nat.div_le_div_right hle) (Nat.le_of_eq (Nat.mul_div_cancel importe (by decide)))
  · exact Nat.le_refl importe

/-! ## 4. Infracciones, sanciones y prescripción sancionadora (arts. 52 a 69) -/

example : SeSancionaLaSimpleNegligencia = true := by decide
example : EximeDeResponsabilidad .fuerzaMayor false = true := by decide
example : EximeDeResponsabilidad .carenciaDeCapacidadDeObrar false = true := by decide
example : EximeDeResponsabilidad .decisionColectiva true = true := by decide
example : EximeDeResponsabilidad .decisionColectiva false = false := by decide
example : ProcedeLaSancionAdministrativa .tramitacionPenalEnCurso = false := by decide
example : ProcedeLaSancionAdministrativa .condenaPenal = false := by decide
example : ProcedeLaSancionAdministrativa .noSeAprecioDelito = true := by decide
example : GravedadDeLaInfraccionLeve = .leve := by decide
example : GravedadDeLaInfraccionGrave = .grave := by decide
example : GravedadDeLaInfraccionMuyGrave = .muyGrave := by decide
example : ClasesDeSancionAplicables .leve = [.pecuniaria] := by decide
example : ClasesDeSancionAplicables .grave = [.pecuniaria, .noPecuniaria] := by decide
example : rangoDeLaMultaFija.minimo = euros 75 := by decide
example : rangoDeLaMultaFija.maximo = euros 6000 := by decide
example : rangoDeLaMultaLeveOrdinaria = { minimo := euros 75, maximo := euros 900 } := by decide
example : rangoDeLaMultaLeveAgravada = { minimo := euros 150, maximo := euros 6000 } := by decide
example : RangoDeLaMultaLeve .cuentasJustificativasFueraDePlazo = rangoDeLaMultaLeveOrdinaria := by decide
example : RangoDeLaMultaLeve .resistenciaAlControlFinanciero = rangoDeLaMultaLeveAgravada := by decide
example : multaLeveAgravada .incumplimientoDeLaObligacionDeColaboracion = true := by decide
example : multaLeveAgravada .otrasDeLaNormativaDeLaUnion = false := by decide
example : RangoDeLaMultaProporcional .grave = { minimo := 10000, maximo := 20000 } := by decide
example : RangoDeLaMultaProporcional .muyGrave = { minimo := 20000, maximo := 30000 } := by decide
example : MultaProporcionalMaxima .grave (euros 1000) = euros 2000 := by decide
example : MultaProporcionalMaxima .muyGrave (euros 1000) = euros 3000 := by decide
example : MultaProporcionalMinima .muyGrave (euros 1000) = euros 2000 := by decide
example : MultaProporcionalMaxima .leve (euros 1000) = 0 := by decide
example : ProcedeLaSancionNoPecuniaria sancionAccesoriaGrave = true := by decide
example : ProcedeLaSancionNoPecuniaria sancionAccesoriaGraveBajoElCincuenta = false := by decide
example : DuracionMaximaEnAnios .leve = 0 := by decide
example : DuracionMaximaEnAnios .grave = 3 := by decide
example : DuracionMaximaEnAnios .muyGrave = 5 := by decide
example : multaPorNoSuministrarInformacionALaBDNS = euros 3000 := by decide
example : LaMultaDeLaBDNSSeReiteraMensualmente = true := by decide
example : ExentaSiHayReintegroSinRequerimiento .noAplicacionDeLasCantidades = true := by decide
example : ExentaSiHayReintegroSinRequerimiento .obtencionFalseandoLasCondiciones = false := by decide
example : ProcedeLaSancionMuyGrave .noAplicacionDeLasCantidades true = false := by decide
example : ProcedeLaSancionMuyGrave .obtencionFalseandoLasCondiciones true = true := by decide
example : AdmitePublicidadEnLaBDNS .muyGrave = true := by decide
example : AdmitePublicidadEnLaBDNS .leve = false := by decide
example : IncrementoAplicable .comisionRepetida = some { minimo := 10, maximo := 75 } := by decide
example : IncrementoAplicable .ocultacion = some { minimo := 10, maximo := 50 } := by decide
example : IncrementoAplicable .retrasoEnElCumplimiento = none := by decide
example : GradiaSoloLasLeves .retrasoEnElCumplimiento = true := by decide
example : GradiaSoloLasLeves .ocultacion = false := by decide
example : aniosDeLaReincidencia = 4 := by decide
example : PuedeAgravarLaSancion true false = false := by decide
example : PuedeAgravarLaSancion false true = false := by decide
example : TopeConjuntoDeLasSancionesLeves (euros 10000) = euros 10000 := by decide
example : TopeConjuntoDeLasSancionesGraves (euros 10000) = euros 30000 := by decide
example : plazoDePrescripcionDeLasInfraccionesEnAnios = 4 := by decide
example : plazoDePrescripcionDeLasSancionesEnAnios = 4 := by decide
example : InfraccionPrescrita { aniosDesdeLaComision := 3 } = false := by decide
example : InfraccionPrescrita { aniosDesdeLaComision := 4 } = true := by decide
example : InfraccionPrescrita { aniosDesdeLaComision := 4, concurreCausaDeInterrupcionDelArt132 := true } =
    false := by decide
example : SancionPrescrita { aniosDesdeLaFirmezaDeLaSancion := 4 } = true := by decide
example : SeApreciaLaPrescripcion false = true := by decide
example : ExtingueLaResponsabilidad .fallecimiento = true := by decide
example : ExtingueLaResponsabilidad .pagoOCumplimientoDeLaSancion = true := by decide
example : ResponsabilidadDeLosMiembrosDeLaEntidad = .solidaria := by decide
example : ResponsabilidadDeLosAdministradores = .subsidiaria := by decide
example : SancionTransmitidaALosSocios (euros 10000) (euros 4000) = euros 4000 := by decide
example : SancionTransmitidaALosSocios (euros 3000) (euros 4000) = euros 3000 := by decide

theorem la_decision_colectiva_exime_a_quien_salvo_el_voto (b : Bool) (h : b = true) :
    EximeDeResponsabilidad .decisionColectiva b = true := by
  unfold EximeDeResponsabilidad
  exact h

theorem el_tope_de_las_graves_es_el_triple_de_lo_indebido (importe : Centimos) :
    TopeConjuntoDeLasSancionesGraves importe = importe * 3 := by
  unfold TopeConjuntoDeLasSancionesGraves
  exact aplicarPuntosBasicos_30000 importe

theorem el_minimo_muy_grave_iguala_el_maximo_grave (importe : Centimos) :
    MultaProporcionalMinima .muyGrave importe = MultaProporcionalMaxima .grave importe := by
  rw [la_multa_muy_grave_arranca_en_el_doble, la_multa_grave_llega_al_doble]

theorem el_reintegro_sin_requerimiento_solo_exime_las_letras_b_y_d :
    ProcedeLaSancionMuyGrave .obtencionFalseandoLasCondiciones true = true ∧
      ProcedeLaSancionMuyGrave .noAplicacionDeLasCantidades true = false := by decide

theorem la_sancion_puede_sobrevivir_a_la_infraccion (p : ComputoDeLaPrescripcionSancionadora)
    (hi : plazoDePrescripcionDeLasInfraccionesEnAnios ≤ p.aniosDesdeLaComision)
    (hs : p.aniosDesdeLaFirmezaDeLaSancion < plazoDePrescripcionDeLasSancionesEnAnios)
    (hint : p.concurreCausaDeInterrupcionDelArt132 = false) :
    InfraccionPrescrita p = true ∧ SancionPrescrita p = false := by
  unfold InfraccionPrescrita SancionPrescrita
  exact ⟨by simp [hint, hi], by simp [Nat.not_le_of_lt hs]⟩

/-! ## 5. Reglamento (UE) 2023/2831: umbral de 300.000 euros en la ventana móvil de tres años -/

example : umbralDeMinimis = euros 300000 := by decide
example : periodoMovilDeMinimisEnAnios = 3 := by decide
example : anioDeInicioDeAplicacionDeMinimis = 2024 := by decide
example : anioDeFinDeAplicacionDeMinimis = 2030 := by decide
example : EstaEnVigorElReglamento 2023 = false := by decide
example : EstaEnVigorElReglamento 2024 = true := by decide
example : EstaEnVigorElReglamento 2030 = true := by decide
example : EstaEnVigorElReglamento 2031 = false := by decide
example : Fecha.VencimientoDelPeriodoMovil (fecha 15 6 2024) = fecha 15 6 2027 := by decide
example : Fecha.AnteriorQue (fecha 31 12 2026) (fecha 1 1 2027) = true := by decide
example : Fecha.AnteriorOIgualQue (fecha 15 6 2027) (fecha 15 6 2027) = true := by decide
example : Fecha.AnteriorQue (fecha 15 6 2027) (fecha 15 6 2027) = false := by decide
example : DentroDelPeriodoMovil {} (fecha 15 6 2024) (fecha 15 6 2027) = true := by decide
example : DentroDelPeriodoMovil {} (fecha 15 6 2024) (fecha 16 6 2027) = false := by decide
example : DentroDelPeriodoMovil { elDiaDelAniversarioCuenta := false } (fecha 15 6 2024) (fecha 15 6 2027) =
    false := by decide
example : DentroDelPeriodoMovil {} (fecha 15 6 2024) (fecha 14 6 2024) = false := by decide
example : DentroDelPeriodoMovil {} (fecha 15 6 2024) (fecha 15 6 2024) = true := by decide
example : AcumuladoEnLaVentana {}
    [ayudaEl 15 6 2024 (euros 100000), ayudaEl 15 6 2027 (euros 100000)] (fecha 15 6 2024) =
    euros 200000 := by decide
example : AcumuladoEnLaVentana { elDiaDelAniversarioCuenta := false }
    [ayudaEl 15 6 2024 (euros 100000), ayudaEl 15 6 2027 (euros 100000)] (fecha 15 6 2024) =
    euros 100000 := by decide
example : AcumuladoEnLaVentana {}
    [ayudaEl 15 6 2024 (euros 100000)] (fecha 1 1 2030) = 0 := by decide
example : fechasConAyuda [ayudaEl 15 6 2024 (euros 100000), ayudaEl 15 6 2024 (euros 200000)] =
    [fecha 15 6 2024] := by decide
example : fechasConAyuda [] = [] := by decide
example : RespetaElUmbralDeMinimis {} [] = true := by decide
example : RespetaElUmbralDeMinimis {} [ayudaEl 1 1 2024 (euros 300000)] = true := by decide
example : RespetaElUmbralDeMinimis {} [ayudaEl 1 1 2024 (euros 300001)] = false := by decide
example : RespetaElUmbralDeMinimis {} [ayudaEl 1 1 2024 (euros 150000), ayudaEl 1 1 2025 (euros 150000)] =
    true := by decide
example : RespetaElUmbralDeMinimis {} [ayudaEl 1 1 2024 (euros 150000), ayudaEl 1 1 2025 (euros 150001)] =
    false := by decide
example : AyudaAdmisibleComoMinimis {} [] (ayudaEl 1 1 2026 (euros 300000)) = true := by decide
example : AyudaAdmisibleComoMinimis {} [ayudaEl 1 1 2026 (euros 300000)] (ayudaEl 1 1 2026 (euros 1)) =
    false := by decide
example : AyudaAdmisibleComoMinimis {} [ayudaEl 1 1 2024 (euros 250000)] (ayudaEl 2 1 2027 (euros 150000)) =
    true := by decide
example : AyudaAdmisibleComoMinimis {} [ayudaEl 1 1 2024 (euros 250000)] (ayudaEl 1 1 2027 (euros 150000)) =
    false := by decide
example : AcumuladoDeLaUnicaEmpresa (euros 100000) grupoDePrueba = euros 250000 := by decide
example : AcumuladoDeLaUnicaEmpresa (euros 100000)
    [{ importeAcumulado := euros 200000, vinculo := none }] = euros 100000 := by decide
example : CabeEnElUmbralDeLaUnicaEmpresa (euros 100000) grupoDePrueba (euros 50000) = true := by decide
example : CabeEnElUmbralDeLaUnicaEmpresa (euros 100000) grupoDePrueba (euros 50001) = false := by decide
example : CabeEnElUmbralDeLaUnicaEmpresa (euros 200000)
    [{ importeAcumulado := euros 100000, vinculo := some .controlDelOrganoDeAdministracion }] (euros 1) =
    false := by decide
example : CubiertaPorElReglamento none = true := by decide
example : CubiertaPorElReglamento (some .produccionPrimariaDeProductosAgricolas) = false := by decide
example : CubiertaPorElReglamento (some .ayudaALaExportacion) = false := by decide
example : ImporteComputableContraElUmbral
    { importeBrutoConcedido := euros 100000, deduccionesAplicadasPorElBeneficiario := euros 40000 } =
    euros 100000 := by decide
example : CumpleLaAcumulacion (acumulacionAlCienPorCiento (euros 100000) (euros 100000)) = true := by decide
example : CumpleLaAcumulacion (acumulacionAlCienPorCiento (euros 100000) (euros 100001)) = false := by decide
example : CumpleLaAcumulacion (acumulacionAlCienPorCiento (euros 300000) 0) = false := by decide
example : aniosDeConservacionDeLosRegistrosDeMinimis = 10 := by decide

theorem el_umbral_admite_trescientos_mil_exactos :
    RespetaElUmbralDeMinimis {} [ayudaEl 1 1 2025 (euros 300000)] = true ∧
      RespetaElUmbralDeMinimis {} [ayudaEl 1 1 2025 (euros 300001)] = false := by
  decide

theorem la_ventana_ignora_el_anio_natural :
    RespetaElUmbralDeMinimis {}
      [ayudaEl 31 12 2024 (euros 200000), ayudaEl 1 1 2027 (euros 150000)] = false := by
  decide

theorem pasado_el_trienio_el_contador_se_abre :
    RespetaElUmbralDeMinimis {}
        [ayudaEl 15 6 2024 (euros 200000), ayudaEl 16 6 2027 (euros 200000)] = true ∧
      RespetaElUmbralDeMinimis {}
        [ayudaEl 15 6 2024 (euros 200000), ayudaEl 15 6 2027 (euros 200000)] = false := by
  decide

theorem la_frontera_del_aniversario_cambia_el_encaje :
    RespetaElUmbralDeMinimis {}
        [ayudaEl 15 6 2024 (euros 200000), ayudaEl 15 6 2027 (euros 100001)] = false ∧
      RespetaElUmbralDeMinimis { elDiaDelAniversarioCuenta := false }
        [ayudaEl 15 6 2024 (euros 200000), ayudaEl 15 6 2027 (euros 100001)] = true := by
  decide

theorem tres_ayudas_de_cien_mil_en_el_trienio_no_caben :
    RespetaElUmbralDeMinimis {}
      [ayudaEl 1 1 2024 (euros 100000), ayudaEl 1 1 2025 (euros 100000),
        ayudaEl 1 1 2026 (euros 100001)] = false := by
  decide

theorem el_umbral_es_por_unica_empresa_y_no_por_ayuda :
    CabeEnElUmbralDeLaUnicaEmpresa (euros 200000) [] (euros 100000) = true ∧
      CabeEnElUmbralDeLaUnicaEmpresa (euros 200000)
        [{ importeAcumulado := euros 100000, vinculo := some .influenciaDominante }] (euros 1) = false := by
  decide

theorem una_ayuda_menor_tambien_cabe (x : Centimos) (g : List EmpresaDelGrupo) (n m : Centimos)
    (h : CabeEnElUmbralDeLaUnicaEmpresa x g n = true) (hm : m ≤ n) :
    CabeEnElUmbralDeLaUnicaEmpresa x g m = true := by
  unfold CabeEnElUmbralDeLaUnicaEmpresa at *
  rw [decide_eq_true_eq] at h ⊢
  exact Nat.le_trans (Nat.add_le_add_left hm _) h

theorem una_empresa_vinculada_mas_reduce_el_margen (x y : Centimos) :
    x + y ≤ AcumuladoDeLaUnicaEmpresa x [{ importeAcumulado := y, vinculo := some .participacion }] := by
  unfold AcumuladoDeLaUnicaEmpresa sumaCentimos
  simp

end LeyEspanola.Pruebas.AdversarialesSubvenciones
