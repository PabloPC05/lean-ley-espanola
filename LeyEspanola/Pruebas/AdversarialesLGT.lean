import LeyEspanola.LGT

/-!
# Pruebas adversariales de la Ley General Tributaria (Ley 58/2003)

Casos límite, trampas jurídicas y propiedades de seguridad sobre los 14 módulos sustantivos de
`LeyEspanola/LGT/`. Cada caso se escribe contra el texto oficial del BOE (`BOE-A-2003-23186`,
consolidado a 25/11/2026), no contra los `example` del módulo probado: se busca la frontera exacta
—el obligado que queda justo dentro y el que queda justo fuera— y la propiedad que debe valer para
todo dato (monotonía de los recargos, exclusión de la sanción de la deuda tributaria, la suspensión
que exige garantía frente a la que no la exige).

Los importes van en céntimos de euro (`euros n` = `n * 100`) y los tipos en puntos básicos
(`1 % = 100`), como en `LeyEspanola.LGT.Tipos`.

Criterio de las fronteras: la Ley usa «antes de», «una vez transcurridos», «exceda de», «no exceda»,
«igual o superior», «superior a»; el límite queda dentro del efecto cuando el texto dice
«transcurrido», «hasta», «no exceda» o «igual» y fuera cuando dice «antes de», «exceda de»,
«superior a» o «supere». Cada caso lleva en el comentario la lectura que aplica.

Los nombres se citan cualificados por módulo (`ObligacionesYRecargos.porcentajeRecargoExtemporaneo`)
porque los 14 módulos declaran sus propios `Criterios` y sus propios `Fecha`, `Centimos` y `Plazo`,
que no son el mismo tipo; de ahí que dentro de un bloque se escriba el prefijo del módulo y no se
abran sus namespaces.

Cobertura: 250 comprobaciones `example ... := by decide` y 28 teoremas de regresión en 14 bloques, uno
por módulo, con las fronteras y los defectos corregidos en auditoría:

1. `PrincipiosYFuentes`: tasa de dominio público voluntaria y privada (2.2.a), retroactividad expresa
   y por favorabilidad (10.2), calificación frente a conflicto y simulación (13, 15 y 16).
2. `ObligacionesYRecargos`: doce meses exactos frente a doce meses y un día (27.2), el 15 % y el día
   de interés de demora sobre 10.000 € al 4,0625 %, la dispensa de garantía que hace perder el 25 %
   (27.5), los recargos del 5, 10 y 20 % (28) y el aval solidario que rebaja el interés al legal
   (26.6).
3. `ObligadosYResponsables`: las sanciones nunca se transmiten mortis causa (39.1), el tope único del
   art. 40.1, el plazo vencido del responsable (41.3), las reducciones del 30 % y del 40 % sobre la
   sanción derivada (41.4 con 43.1.a) y la regla del 25 % (43.2).
4. `CuantificacionYDeuda`: el error de salto (56.3), las sanciones fuera de la deuda (58.3), los
   plazos quincenales (62.2 y 62.5), el aplazamiento parcial de cuotas repercutidas (65.2.f) y las
   medidas cautelares con sus gastos de garantía (81.5 y 81.7).
5. `Prescripcion`: los cuatro años (66), los diez de bases y deducciones (66 bis.2), el cobro
   periódico por recibo que computa desde el devengo (67.1) y el concurso que espera a la firmeza
   (68.7, párrafo 2.º).
6. `NormasComunesProcedimientos`: el listado de deudores por encima de 600.000 € y el pago íntegro
   (95 bis), la caducidad y el valor probatorio de lo actuado (104.5), la factura cuestionada (106.4)
   y la comparecencia de quince días naturales (112).
7. `GestionTributaria`: los umbrales conjuntivos de 120.000 € y el 10 % (135.2), el examen de la
   contabilidad (136.2), el lugar de las actuaciones (136.4) y la preclusión (140.1).
8. `Inspeccion`: los dieciocho y veintisiete meses (150.1), el tope acumulado de sesenta días de
   cortesía (150.4), los efectos sobre las obligaciones pendientes de liquidar (150.6), la conformidad
   (156.5) y la estimación indirecta (158).
9. `Recaudacion`: los intereses que subsisten sin período ejecutivo, los motivos tasados (167.3), la
   extinción parcial (170.3.a), la parte inembargable de la cuenta (171.3) y la suspensión por
   procedimiento amistoso (177 terdecies.3).
10. `SancionesPrincipiosYCuantificacion`: la cadena 100 → 70 → 42 € (188), el art. 198 sin el 30 %,
    recurrir solo la sanción que conserva el 30 % y pierde el 40 % (10.000 € → 7.000 €), las fronteras
    del 10, 25, 50 y 75 % (187.1.b) y el último día del cuarto aniversario (189.2).
11. `SancionesTipificacionYProcedimiento`: las fronteras de 3.000 € y del 50 % (191), los seis meses
    preclusivos (209.2), la caducidad que impide el nuevo sancionador (211.4) y la suspensión
    automática sin garantías ni intereses (212.3).
12. `RevisionYReposicion`: la revocación de actos firmes (219), la concurrencia solo dentro de plazo
    (222.2), la suspensión potestativa por error que puede denegarse (224.3) y el plazo de un mes
    (225.4).
13. `EconomicoAdministrativa`: el domicilio fuera de España solo en actuaciones de particulares
    (229.5), el mantenimiento en el contencioso (233.11), el cese de intereses tras un año (240.2), la
    unificación de criterio (242.1), las causas que exigen sentencia firme (244.1.b y c) y los seis
    meses del abreviado (247.2).
14. `DelitoFiscalYAyudasEstado`: la liquidación vinculada a delito irrecurrible (254.1), la recaudación
    que solo paraliza el juez penal (255), la firmeza que exigen las letras b) y c) del art. 257.2, la
    retroacción sujeta al título V, los diez años de las ayudas de Estado (262) y el depósito en la
    Caja General de Depósitos (264).

No se ha encontrado ningún defecto nuevo en los módulos probados: todos los casos de frontera dan el
resultado que el texto del BOE impone. Lo que las pruebas hacen visible y no se toca aquí es que
`ObligadosYResponsables.ClaseSucesorPf` usa un constructor con tilde (`legatarioDeParteAlícuota`),
contra la regla de nombres sin tildes del repositorio; se cita tal cual porque renombrarlo exigiría
editar el módulo probado.
-/

namespace LeyEspanola.Pruebas.AdversarialesLGT

open LeyEspanola LGT

/-! ## 1. Principios y fuentes (arts. 1-16) -/

/-- [LGT 2.2.a] La ocupación de la vía pública con un quiosco es tasa aunque la licencia se solicite
voluntariamente y la explote una concesionaria privada: la condición de la letra solo alcanza a los
servicios y a las actividades, no al dominio público. -/
example :
    PrincipiosYFuentes.SupuestoTasa.EsTasa
      { utilizacionPrivativaOAprovechamientoEspecialDelDominioPublico := true
        prestacionDeServiciosOActividadesEnRegimenDeDerechoPublico := false
        seRefiereAfectaOBeneficiaDeModoParticular := true
        voluntaria := true
        porElSectorPrivado := true } = true := by
  decide

/-- [LGT 2.2.a] El acceso a una piscina municipal explotada por una empresa privada, de solicitud
voluntaria, no es tasa: la condición sí alcanza al servicio. -/
example :
    PrincipiosYFuentes.SupuestoTasa.EsTasa
      { utilizacionPrivativaOAprovechamientoEspecialDelDominioPublico := false
        prestacionDeServiciosOActividadesEnRegimenDeDerechoPublico := true
        seRefiereAfectaOBeneficiaDeModoParticular := true
        voluntaria := true
        porElSectorPrivado := true } = false := by
  decide

/-- [LGT 2.2.a] El mismo servicio deja de ser voluntario (o pasa a prestarse en régimen de derecho
público sin alternativa privada) y ya es tasa, aunque siga siendo de solicitud voluntaria. -/
example :
    PrincipiosYFuentes.SupuestoTasa.EsTasa
      { utilizacionPrivativaOAprovechamientoEspecialDelDominioPublico := false
        prestacionDeServiciosOActividadesEnRegimenDeDerechoPublico := true
        seRefiereAfectaOBeneficiaDeModoParticular := true
        voluntaria := true
        porElSectorPrivado := false } = true := by
  decide

/-- [LGT 2.2.a] Sin referencia, afectación o beneficio particular no hay tasa: el dominio público
utilizado en interés general no la genera. -/
example :
    PrincipiosYFuentes.SupuestoTasa.EsTasa
      { utilizacionPrivativaOAprovechamientoEspecialDelDominioPublico := true
        prestacionDeServiciosOActividadesEnRegimenDeDerechoPublico := true
        seRefiereAfectaOBeneficiaDeModoParticular := false
        voluntaria := true
        porElSectorPrivado := true } = false := by
  decide

/-- [LGT 2.2.a] La tasa por dominio público no depende ni de la voluntariedad ni del sector que la
exploten: las dos lecturas dan tasa. -/
example :
    PrincipiosYFuentes.SupuestoTasa.EsTasa
        { utilizacionPrivativaOAprovechamientoEspecialDelDominioPublico := true
          prestacionDeServiciosOActividadesEnRegimenDeDerechoPublico := false
          seRefiereAfectaOBeneficiaDeModoParticular := true
          voluntaria := true
          porElSectorPrivado := true } =
      PrincipiosYFuentes.SupuestoTasa.EsTasa
        { utilizacionPrivativaOAprovechamientoEspecialDelDominioPublico := true
          prestacionDeServiciosOActividadesEnRegimenDeDerechoPublico := false
          seRefiereAfectaOBeneficiaDeModoParticular := true
          voluntaria := false
          porElSectorPrivado := false } := by
  decide

/-- [LGT 2.2.b] La contribución especial exige obra o servicio público: sin él no hay contribución
aunque el obligado obtenga un aumento de valor. -/
example :
    PrincipiosYFuentes.SupuestoContribucionEspecial.EsContribucionEspecial
      { beneficioOAumentoDeValorDeLosBienes := true
        obraOServicioPublicoQueLoCausa := false } = false := by
  decide

/-- [LGT 2.2.b] Con obra pública y beneficio sí lo es. -/
example :
    PrincipiosYFuentes.SupuestoContribucionEspecial.EsContribucionEspecial
      { beneficioOAumentoDeValorDeLosBienes := true
        obraOServicioPublicoQueLoCausa := true } = true := by
  decide

/-- [LGT 10.2] Una norma sancionadora posterior más favorable se aplica a los actos no firmes. -/
example :
    PrincipiosYFuentes.EsRetroactiva
      { clase := .infraccionesYSanciones, actoFirme := false
        masFavorableParaElInteresado := true } = true := by
  decide

/-- [LGT 10.2] Pero no a los actos firmes: la firmeza cierra la retroactividad aunque la norma sea
más favorable. -/
example :
    PrincipiosYFuentes.EsRetroactiva
      { clase := .infraccionesYSanciones, actoFirme := true
        masFavorableParaElInteresado := true } = false := by
  decide

/-- [LGT 10.2] Ni a los actos no firmes cuando la norma nueva es más gravosa. -/
example :
    PrincipiosYFuentes.EsRetroactiva
      { clase := .recargos, actoFirme := false
        masFavorableParaElInteresado := false } = false := by
  decide

/-- [LGT 10.2] Las demás normas no son retroactivas salvo que la propia norma lo disponga, y entonces
lo son sin exigir favorabilidad. -/
example :
    PrincipiosYFuentes.EsRetroactiva
        { clase := .otra, actoFirme := false, masFavorableParaElInteresado := false } = false ∧
      PrincipiosYFuentes.EsRetroactiva
        { clase := .otra, actoFirme := true, masFavorableParaElInteresado := false
          laNormaDisponeLaRetroactividad := true } = true := by
  decide

/-- [LGT 13] Una donación que las partes llaman «compraventa» se califica por su naturaleza jurídica. -/
example :
    PrincipiosYFuentes.NegocioJuridico.Calificacion
      { naturaleza := .donacion, denominacionDeLosInteresados := "compraventa" } = .donacion := by
  decide

/-- [LGT 13] Y los defectos de validez no alteran la calificación. -/
example :
    PrincipiosYFuentes.NegocioJuridico.Calificacion
      { naturaleza := .permuta, denominacionDeLosInteresados := "arrendamiento"
        defectosQueAfectanALaValidez := true } = .permuta := by
  decide

/-- [LGT 15.1] Hay conflicto cuando la artificiosidad se aprecia en el conjunto de los actos, aunque
ninguno sea artificioso por separado. -/
example :
    PrincipiosYFuentes.HayConflictoEnLaAplicacion
      { notoriamenteArtificiosoOImpropio := false
        notoriamenteArtificiosoOImpropioEnSuConjunto := true
        efectosRelevantesDistintosDelAhorroFiscal := false
        evitaElHechoImponible := false
        minoraLaBaseOLaDeuda := true } := by
  decide

/-- [LGT 15.1.b] Con efectos jurídicos o económicos relevantes distintos del ahorro fiscal no hay
conflicto, aunque el acto sea artificioso y ahorre impuestos. -/
example :
    ¬ PrincipiosYFuentes.HayConflictoEnLaAplicacion
      { notoriamenteArtificiosoOImpropio := true
        notoriamenteArtificiosoOImpropioEnSuConjunto := true
        efectosRelevantesDistintosDelAhorroFiscal := true
        evitaElHechoImponible := true
        minoraLaBaseOLaDeuda := true } := by
  decide

/-- [LGT 15.1] Sin evitar el hecho imponible ni minorar la base o la deuda no hay conflicto, por muy
artificioso que sea el negocio. -/
example :
    ¬ PrincipiosYFuentes.HayConflictoEnLaAplicacion
      { notoriamenteArtificiosoOImpropio := true
        notoriamenteArtificiosoOImpropioEnSuConjunto := true
        efectosRelevantesDistintosDelAhorroFiscal := false
        evitaElHechoImponible := false
        minoraLaBaseOLaDeuda := false } := by
  decide

/-- [LGT 15.2] Sin informe previo y favorable de la Comisión consultiva no puede declararse el
conflicto. -/
example :
    PrincipiosYFuentes.DeclaracionDeConflicto.PuedeDeclararse
      { informePrevioYFavorableDeLaComisionConsultiva := false } = false := by
  decide

/-- [LGT 15.3] El conflicto obliga a exigir el tributo y a liquidar intereses de demora, pero la
sanción solo procede en el supuesto del art. 206 bis. -/
example :
    PrincipiosYFuentes.LiquidacionPorConflicto.ExigeSancion
      { metodo := .aplicarLaNormaDeLosActosUsualesOPropios } = false := by
  decide

/-- [LGT 16.1] Una donación encubierta bajo apariencia de compraventa se grava como donación: se
atiende al hecho efectivamente realizado. -/
example :
    PrincipiosYFuentes.ActoConSimulacion.HechoImponibleGravado
      { hechoDeclarado := .compraventa, hechoEfectivamenteRealizado := .donacion
        haySimulacion := true } = .donacion := by
  decide

/-- [LGT 16.1] Sin simulación se grava el hecho declarado, aunque el efectivo sea otro. -/
example :
    PrincipiosYFuentes.ActoConSimulacion.HechoImponibleGravado
      { hechoDeclarado := .compraventa, hechoEfectivamenteRealizado := .donacion
        haySimulacion := false } = .compraventa := by
  decide

/-- [LGT 16.2] La simulación se declara en el acto de liquidación y sin efectos no tributarios; fuera
de la liquidación la declaración no vale. -/
example :
    PrincipiosYFuentes.DeclaracionDeSimulacion.Valida
        { enElActoDeLiquidacion := false, produceEfectosNoTributarios := false } = false ∧
      PrincipiosYFuentes.DeclaracionDeSimulacion.Valida
        { enElActoDeLiquidacion := true, produceEfectosNoTributarios := true } = false ∧
      PrincipiosYFuentes.DeclaracionDeSimulacion.Valida
        { enElActoDeLiquidacion := true, produceEfectosNoTributarios := false } = true := by
  decide

/-- [LGT 16.3] En la regularización por simulación se exigen siempre intereses de demora y, en su
caso, la sanción. -/
example :
    PrincipiosYFuentes.RegularizacionPorSimulacion.ExigeInteresesDeDemora
        { procedeSancion := false } = true ∧
      PrincipiosYFuentes.RegularizacionPorSimulacion.ExigeSancion
        { procedeSancion := false } = false ∧
      PrincipiosYFuentes.RegularizacionPorSimulacion.ExigeSancion
        { procedeSancion := true } = true := by
  decide

/-- [LGT 13] [LGT 15.1] Calificación y conflicto son cuestiones distintas: la calificación no mira la
artificiosidad y el conflicto no mira la denominación de los interesados. -/
theorem calificacionYConflictoSonIndependientes (n : PrincipiosYFuentes.NegocioJuridico)
    (d : String) :
    (PrincipiosYFuentes.NegocioJuridico.Calificacion
        { n with denominacionDeLosInteresados := d }) =
      PrincipiosYFuentes.NegocioJuridico.Calificacion n := by
  rfl

/-- [LGT 15.1] El conflicto exige siempre evitar el hecho imponible o minorar la base o la deuda: sin
esa nota el predicado es falso para todo acto. -/
theorem sinEvitacionNiMinoracionNoHayConflicto (a : PrincipiosYFuentes.ActoONegocio)
    (h1 : a.evitaElHechoImponible = false) (h2 : a.minoraLaBaseOLaDeuda = false) :
    a.HayConflicto = false := by
  simp [PrincipiosYFuentes.ActoONegocio.HayConflicto, h1, h2]

/-! ## 2. Obligaciones y recargos (arts. 17-28) -/

/-- [LGT 27.2] A los doce meses exactos de retraso el recargo es del 13 % (1 % más 12 meses al 1 %):
los doce meses que el párrafo 3.º exige «transcurridos» para el 15 % todavía no han transcurrido. -/
example : ObligacionesYRecargos.porcentajeRecargoExtemporaneo 12 = 1300 := by decide

/-- [LGT 27.2] Con doce meses completos y un solo día más ya procede el 15 %: el salto está en el día
siguiente al aniversario, no en el aniversario. -/
example : ObligacionesYRecargos.porcentajeRecargoExtemporaneo 12 1 = 1500 := by decide

/-- [LGT 27.2] Y a partir del mes decimotercero completo el 15 % es firme, con cero días adicionales. -/
example : ObligacionesYRecargos.porcentajeRecargoExtemporaneo 13 = 1500 := by
  decide

/-- [LGT 27.2] Mientras no se llega a los doce meses cada mes completo añade un punto: once meses dan
el 12 %, no el 11 %. -/
example : ObligacionesYRecargos.porcentajeRecargoExtemporaneo 11 29 = 1200 := by decide

/-- [LGT 27.2] El recargo de doce meses exactos sobre 10.000 € son 1.300 €; el de doce meses y un día,
1.500 €. -/
example :
    ObligacionesYRecargos.importeRecargoExtemporaneo
        { mesesCompletosDeRetraso := 12, importeAIngresar := euros 10000 } = euros 1300 ∧
      ObligacionesYRecargos.importeRecargoExtemporaneo
        { mesesCompletosDeRetraso := 12, diasAdicionalesSobreMeses := 1
          importeAIngresar := euros 10000 } = euros 1500 := by
  decide

/-- [LGT 27.2, párrafo 3.º] Junto al 15 % del recargo, el día que excede de los doce meses devenga un
día de interés de demora al 4,0625 %: 1,11 € sobre 10.000 €. -/
example :
    ObligacionesYRecargos.interesDeDemoraDeLaExtemporanea
      { mesesCompletosDeRetraso := 12, diasAdicionalesSobreMeses := 1
        importeAIngresar := euros 10000 }
      40625 = 111 := by
  decide

/-- [LGT 27.2, párrafo 3.º] El interés de demora empieza el día siguiente al cumplimiento de los doce
meses: el día exacto del aniversario no devenga ninguno y no se excluye el recargo del 13 %. -/
example :
    ObligacionesYRecargos.DeclaracionExtemporanea.ExcluyeLosIntereses
        { mesesCompletosDeRetraso := 12, diasAdicionalesSobreMeses := 0 } ∧
      ObligacionesYRecargos.DeclaracionExtemporanea.diasConInteresesDeDemora
        { mesesCompletosDeRetraso := 12, diasAdicionalesSobreMeses := 0 } = 0 ∧
      ObligacionesYRecargos.DeclaracionExtemporanea.diasConInteresesDeDemora
        { mesesCompletosDeRetraso := 12, diasAdicionalesSobreMeses := 1 } = 1 := by
  decide

/-- [LGT 27.1] Presentada la autoliquidación tras un requerimiento previo de la Administración no hay
recargo, aunque el retraso sea de treinta meses. -/
example :
    ObligacionesYRecargos.importeRecargoExtemporaneo
      { mesesCompletosDeRetraso := 30, importeAIngresar := euros 10000
        requerimientoPrevio := true } = 0 := by
  decide

/-- [LGT 27.5] El recargo del 15 % de una deuda de 10.000 €, que son 1.500 €, se reduce a 1.125 € si se
ingresa en el plazo del art. 62.2. -/
example :
    ObligacionesYRecargos.importeRecargoConReduccion
      { mesesCompletosDeRetraso := 13, importeAIngresar := euros 10000 }
      { ingresoDelRecargoEnElPlazoDel62_2 := true
        ingresoDeLaDeudaAlPresentarOEnElPlazoDel62_2 := true } = euros 1125 := by
  decide

/-- [LGT 27.5] La dispensa de garantía del art. 82.2 hace perder el 25 %: con la deuda aplazada sin aval
ni seguro de caución se exigen los 1.500 € íntegros. -/
example :
    ObligacionesYRecargos.importeRecargoConReduccion
      { mesesCompletosDeRetraso := 13, importeAIngresar := euros 10000 }
      { ingresoDelRecargoEnElPlazoDel62_2 := true
        ingresoEnLosPlazosDelAplazamiento := true
        garantiaDelAplazamiento := .otraGarantia
        solicitudDelAplazamientoEnPlazo := true } = euros 1500 := by
  decide

/-- [LGT 27.5] Con aval solidario de entidad de crédito y solicitud en plazo la reducción sí procede. -/
example :
    ObligacionesYRecargos.importeRecargoConReduccion
      { mesesCompletosDeRetraso := 13, importeAIngresar := euros 10000 }
      { ingresoDelRecargoEnElPlazoDel62_2 := true
        ingresoEnLosPlazosDelAplazamiento := true
        garantiaDelAplazamiento := .avalSolidarioDeEntidadDeCredito
        solicitudDelAplazamientoEnPlazo := true } = euros 1125 := by
  decide

/-- [LGT 27.5] La reducción es del 25 % del recargo y no puede superarlo nunca. -/
example :
    ObligacionesYRecargos.reduccion25 (euros 1000) = euros 250 ∧
      ObligacionesYRecargos.reduccion25 (euros 3) ≤ euros 3 := by
  decide

/-- [LGT 28.2] [LGT 28.3] [LGT 28.4] Los tres recargos del período ejecutivo son del 5, 10 y 20 por
ciento. -/
example :
    ObligacionesYRecargos.RecargoDelPeriodoEjecutivo.ejecutivo.porcentaje = 500 ∧
      ObligacionesYRecargos.RecargoDelPeriodoEjecutivo.apremioReducido.porcentaje = 1000 ∧
        ObligacionesYRecargos.RecargoDelPeriodoEjecutivo.apremioOrdinario.porcentaje = 2000 := by
  decide

/-- [LGT 28.2] Pagada la deuda antes de la providencia de apremio, el recargo ejecutivo del 5 % sobre
10.000 € son 500 €, la mitad que el reducido y la cuarta parte que el ordinario. -/
example :
    ObligacionesYRecargos.importeRecargoDelPeriodoEjecutivo
        { pagoAntesDeLaProvidenciaDeApremio := true } (euros 10000) = euros 500 ∧
      ObligacionesYRecargos.importeRecargoDelPeriodoEjecutivo
        { pagoDentroDelPlazoDel62_5ConElRecargo := true } (euros 10000) = euros 1000 ∧
      ObligacionesYRecargos.importeRecargoDelPeriodoEjecutivo {} (euros 10000) = euros 2000 := by
  decide

/-- [LGT 28.6] Las deudas de otros Estados o de entidades internacionales no devengan recargo, salvo
que la normativa sobre asistencia mutua lo establezca. -/
example :
    ObligacionesYRecargos.importeRecargoDelPeriodoEjecutivo
        { deudaDeOtroEstadoOEntidadInternacional := true } (euros 10000) = 0 ∧
      ObligacionesYRecargos.importeRecargoDelPeriodoEjecutivo
        { deudaDeOtroEstadoOEntidadInternacional := true
          laNormativaDeAsistenciaMutuaEstableceElRecargo := true } (euros 10000) =
        euros 2000 := by
  decide

/-- [LGT 26.6] El interés de demora es el legal incrementado en el 25 %: el 3,25 % legal da el 4,0625 %. -/
example : ObligacionesYRecargos.incremento25 (ObligacionesYRecargos.enDiezmilesimas 325) = 40625 := by
  decide

/-- [LGT 26.6] El aval solidario de entidad de crédito que cubre toda la deuda aplazada rebaja el
interés al legal (3,25 %), pero una garantía distinta, aunque cubra todo, no lo rebaja (4,0625 %). -/
example :
    ObligacionesYRecargos.tipoInteresDemora
        (ObligacionesYRecargos.aplazamientoConAvalSolidario 32500 40625) = 32500 ∧
      ObligacionesYRecargos.tipoInteresDemora
        (ObligacionesYRecargos.aplazamientoConOtraGarantia 32500) = 40625 := by
  decide

/-- [LGT 26.6] La Ley de Presupuestos sustituye el tipo general, pero no alcanza por sí sola a las
deudas garantizadas con aval: con la lectura adoptada siguen al interés legal. -/
example :
    ObligacionesYRecargos.tipoInteresDemora
        (ObligacionesYRecargos.aplazamientoConAvalSolidario 32500 40625)
        { lpgcSustituyeElInteresLegalDeLasDeudasGarantizadas := true } = 40625 := by
  decide

/-- [LGT 27.2] Propiedad de seguridad: el recargo por declaración extemporánea es siempre el 15 % llano
o el 1 % más un punto por cada mes completo de retraso; no hay un tercer supuesto. -/
theorem recargoEsElQuinceOElCrecimientoMensual (m d : Nat)
    (c : ObligacionesYRecargos.Criterios) :
    ObligacionesYRecargos.porcentajeRecargoExtemporaneo m d c = 1500 ∨
      ObligacionesYRecargos.porcentajeRecargoExtemporaneo m d c = 100 + 100 * m := by
  unfold ObligacionesYRecargos.porcentajeRecargoExtemporaneo
  split
  · exact Or.inl rfl
  · split
    · exact Or.inl rfl
    · exact Or.inr rfl

/-- [LGT 27.2] Propiedad de seguridad de la frontera del aniversario: con doce meses completos el recargo
nunca pasa del 15 %, tenga los días que tenga y se adopte la lectura que se adopte. -/
theorem recargoDelAniversarioNoSuperaElQuincePorCiento (d : Nat)
    (c : ObligacionesYRecargos.Criterios) :
    ObligacionesYRecargos.porcentajeRecargoExtemporaneo 12 d c ≤ 1500 := by
  by_cases hd : d = 0
  · rw [hd, ObligacionesYRecargos.en_el_aniversario_el_recargo_depende_del_criterio c]
    split <;> decide
  · have hdpos : 0 < d := Nat.pos_of_ne_zero hd
    rw [ObligacionesYRecargos.un_dia_mas_alla_de_los_doce_meses_lleva_al_quince d hdpos c]
    decide

/-- [LGT 28.1] Propiedad de seguridad: el recargo del período ejecutivo nunca devenga un importe mayor
que la deuda no ingresada sobre la que se calcula. -/
theorem recargoEjecutivoNoSuperaLaDeuda (s : ObligacionesYRecargos.SituacionDeRecaudacion)
    (deuda : Centimos) :
    ObligacionesYRecargos.importeRecargoDelPeriodoEjecutivo s deuda ≤ deuda := by
  unfold ObligacionesYRecargos.importeRecargoDelPeriodoEjecutivo
  split
  · exact aplicarPB_le_self deuda _
      (Nat.le_trans
        (ObligacionesYRecargos.el_porcentaje_no_supera_el_veinte_por_ciento s.recargo)
        (by decide))
  · exact Nat.zero_le deuda

/-! ## 3. Obligados y responsables (arts. 30-48) -/

/-- [LGT 39.1] Las sanciones no se transmiten mortis causa en ningún caso: un heredero de un causante con
500 € de sanción pendiente no recibe nada por ese concepto. -/
example :
    ObligadosYResponsables.SucesionPf.sancionTransmitida
      { clase := .heredero, sancionPendiente := euros 500 } = 0 := by
  decide

/-- [LGT 39.1] El heredero recibe la deuda pendiente (1.000 €) y no la sanción (500 €). -/
example :
    ObligadosYResponsables.SucesionPf.totalTransmitido
      { clase := .heredero, deudaPendiente := euros 1000, sancionPendiente := euros 500 } =
      euros 1000 := by
  decide

/-- [LGT 39.1] La obligación del responsable solo se transmite si el acuerdo de derivación se notificó
antes del fallecimiento: 400 € notificados sí, 400 € no notificados no. -/
example :
    ObligadosYResponsables.SucesionPf.obligacionDeResponsableTransmitida
        { obligacionDeResponsablePendiente := euros 400 } = 0 ∧
      ObligadosYResponsables.SucesionPf.obligacionDeResponsableTransmitida
        { obligacionDeResponsablePendiente := euros 400
          acuerdoDeDerivacionNotificadoAntesDelFallecimiento := true } = euros 400 := by
  decide

/-- [LGT 39.1] Los tres sucesores mortis causa —heredero, legatario en distribución por legados y
legatario de parte alícuota— reciben las obligaciones pendientes. -/
example :
    ObligadosYResponsables.ClaseSucesorPf.Transmite .heredero ∧
      ObligadosYResponsables.ClaseSucesorPf.Transmite .legatarioEnDistribucionPorLegados ∧
        ObligadosYResponsables.ClaseSucesorPf.Transmite .legatarioDeParteAlícuota :=
  ⟨trivial, trivial, trivial⟩

/-- [LGT 40.1] El socio de la sociedad con responsabilidad limitada responde hasta la cuota de
liquidación más las percepciones de los dos años anteriores: 600 + 100 = 700 € de una deuda de 1.000 €. -/
example :
    (ObligadosYResponsables.SucesionPj.mk .limitada (euros 1000) 0 (euros 600) (euros 100)
      false).deudaExigible = euros 700 := by
  decide

/-- [LGT 40.1] Si la ley no limita la responsabilidad patrimonial, el socio responde de los 1.000 €
íntegros aunque su cuota de liquidación sea de 600 €. -/
example :
    (ObligadosYResponsables.SucesionPj.mk .ilimitada (euros 1000) 0 (euros 600) 0 false).deudaExigible =
        euros 1000 ∧
      (ObligadosYResponsables.SucesionPj.mk .ilimitada 0 (euros 500) (euros 1) 0 false).sancionExigible =
        euros 500 := by
  decide

/-- [LGT 40.5] El límite del art. 40.1 es un tope único por sucesor: deuda de 1.000 € y sanción de 200 €
con una cuota de 600 € dejan 600 € exigibles, no los 800 € que salen si se aplica por conceptos. -/
example :
    (ObligadosYResponsables.SucesionPj.mk .limitada (euros 1000) (euros 200) (euros 600) 0
        false).totalExigible = euros 600 ∧
      (ObligadosYResponsables.SucesionPj.mk .limitada (euros 1000) (euros 200) (euros 600) 0
          false).totalExigible { limiteArt40Unico := false } = euros 800 := by
  decide

/-- [LGT 40.5] La sanción de 900 € de la sociedad se exige al socio limitado solo hasta su cuota de
600 €. -/
example :
    (ObligadosYResponsables.SucesionPj.mk .limitada 0 (euros 900) (euros 600) 0 false).sancionExigible =
      euros 600 := by
  decide

/-- [LGT 41.3, párrafo 2.º] Transcurrido el plazo voluntario del responsable sin ingresar se le exigen
también el recargo y el interés del período ejecutivo, aunque no sea un supuesto del art. 42.2: 1.000 €
más 200 €. -/
example :
    ObligadosYResponsables.Alcance.deudaExigibleAlResponsable
        { deudaExigidaEnPeriodoVoluntario := euros 1000
          recargoEInteresDelPeriodoEjecutivo := euros 200 } = euros 1000 ∧
      ObligadosYResponsables.Alcance.deudaExigibleAlResponsable
        { deudaExigidaEnPeriodoVoluntario := euros 1000
          recargoEInteresDelPeriodoEjecutivo := euros 200
          transcurridoElPlazoVoluntarioDelResponsable := true } = euros 1200 := by
  decide

/-- [LGT 41.4] La responsabilidad no alcanza a las sanciones salvo excepción legal: 300 € de sanción
quedan en 0 € para el responsable. -/
example :
    ObligadosYResponsables.Alcance.sancionExigibleAlResponsable
        { sancion := euros 300 } = 0 ∧
      ObligadosYResponsables.Alcance.sancionExigibleAlResponsable
        { sancion := euros 300, excepcionLegalAlcanzaSanciones := true } = euros 300 := by
  decide

/-- [LGT 41.4] [LGT 43.1.a] Una sanción de 10.000 € derivada al administrador queda en 4.200 €: la
reducción del 30 % del art. 188.1.b) y la del 40 % del art. 188.3 se aplican sucesivamente. -/
example :
    (ObligadosYResponsables.DerivacionDeSancion.mk (euros 10000) true true true false false).deudaDerivada =
      euros 4200 := by
  decide

/-- [LGT 41.4] La base derivada es la sanción íntegra: la reducción del 30 % que hubiera tenido el deudor
principal no se descuenta antes de calcular la del responsable. -/
example :
    (ObligadosYResponsables.DerivacionDeSancion.mk (euros 10000) true false false false
        false).baseDerivada = euros 10000 ∧
      (ObligadosYResponsables.DerivacionDeSancion.mk (euros 10000) true true false false
          false).deudaDerivada = euros 7000 := by
  decide

/-- [LGT 41.4] Si el responsable recurre el acuerdo de declaración, se le exige la reducción obtenida sin
más trámite y vuelve a deber los 10.000 € íntegros. -/
example :
    (ObligadosYResponsables.DerivacionDeSancion.mk (euros 10000) true true true true
        false).importeFinal = euros 10000 := by
  decide

/-- [LGT 41.4] En los supuestos del art. 42.2 no se aplica ninguna reducción: 10.000 € de sanción se
derivan íntegros aunque el responsable sea conforme e ingrese en plazo. -/
example :
    (ObligadosYResponsables.DerivacionDeSancion.mk (euros 10000) true true true false
        true).deudaDerivada = euros 10000 := by
  decide

/-- [LGT 41.5] La derivación exige acto administrativo, audiencia previa y determinación del alcance;
al subsidiario se le exige además el fallido previo del deudor principal. -/
example :
    ObligadosYResponsables.DeclaracionDeResponsabilidad.ProcedeLaDerivacion
        { hayActoAdministrativo := true, audienciaPrevia := true
          determinaAlcanceYExtension := true } ∧
      ¬ ObligadosYResponsables.DeclaracionDeResponsabilidad.ProcedeLaDerivacion
        { hayActoAdministrativo := true, audienciaPrevia := true
          determinaAlcanceYExtension := true, esSubsidiaria := true
          deudorPrincipalDeclaradoFallido := false } ∧
      ObligadosYResponsables.DeclaracionDeResponsabilidad.ProcedeLaDerivacion
        { hayActoAdministrativo := true, audienciaPrevia := true
          determinaAlcanceYExtension := true, esSubsidiaria := true
          deudorPrincipalDeclaradoFallido := true } := by
  decide

/-- [LGT 41.5] Una norma con rango de ley puede dispensar de los requisitos del acto. -/
example :
    ObligadosYResponsables.DeclaracionDeResponsabilidad.ProcedeLaDerivacion
      { normaConRangoDeLeyDisponeOtraCosa := true } := by
  decide

/-- [LGT 42.1.c] [LGT 175.2] El sucesor que no pide el certificado responde de las obligaciones del
anterior titular y de las retenciones no ingresadas (1.200 €) y también de las sanciones (300 €). -/
example :
    ObligadosYResponsables.sucesorSinCertificado.deudaSolidaria = euros 1200 ∧
      ObligadosYResponsables.sucesorSinCertificado.sancionSolidaria = euros 300 := by
  decide

/-- [LGT 42.1.c] [LGT 175.2] Con el certificado pedido sin la conformidad del titular, la lectura
adoptada entiende que no se solicitó y las sanciones de 300 € sí se exigen. -/
example :
    ObligadosYResponsables.sucesorSinConformidadDelTitular.sancionSolidaria
        { conformidadDelTitularNecesariaParaLimitar := true } = euros 300 ∧
      ObligadosYResponsables.sucesorSinConformidadDelTitular.sancionSolidaria
        { conformidadDelTitularNecesariaParaLimitar := false } = 0 := by
  decide

/-- [LGT 43.1.a] El administrador de hecho o de derecho que consintió el incumplimiento responde de la
deuda y de la sanción (1.000 € + 300 €), pero no responde si la persona jurídica no cometió infracción. -/
example :
    (ObligadosYResponsables.AdministradorPorInfraccion.mk true true false true false (euros 1000)
        (euros 300)).deudaExigible = euros 1300 ∧
      (ObligadosYResponsables.AdministradorPorInfraccion.mk true false true true true (euros 1000)
          (euros 300)).deudaExigible = 0 := by
  decide

/-- [LGT 43.2] La regla del 25 % alcanza a las autoliquidaciones con ingreso parcial: cinco sin ingreso y
siete al 25 % justo cuentan como doce presentadas sin ingreso y hay reiteración. -/
example :
    ObligadosYResponsables.hayReiteracion432 ObligadosYResponsables.doceConCincoSinIngreso432 ∧
      ¬ ObligadosYResponsables.hayReiteracion432
        ObligadosYResponsables.doceConCincoSinIngresoYParcialesAltos432 := by
  decide

/-- [LGT 43.2] Un año sin autoliquidaciones computables no genera reiteración, y seis de doce —la mitad
exacta— sí. -/
example :
    ¬ ObligadosYResponsables.hayReiteracion432 [] ∧
      ObligadosYResponsables.hayReiteracion432 ObligadosYResponsables.doceConSeisSinIngreso432 := by
  decide

/-- [LGT 43.2] La autoliquidación aplazada con garantía formalizada no se computa aunque se incumpla; la
concedida sin garantía e incumplida sí. -/
example :
    ObligadosYResponsables.Autoliquidacion432.computa
        ObligadosYResponsables.autoliquidacionAplazadaConGarantia432 = false ∧
      ObligadosYResponsables.Autoliquidacion432.computa
        ObligadosYResponsables.autoliquidacionAplazadaIncumplida432 = true := by
  decide

/-- [LGT 39.1] Propiedad de seguridad: al sucesor mortis causa nunca le llega nada por sanciones, sea
cual sea el importe pendiente. -/
theorem elSucesorNuncaRespondeDeLaSancion (s : ObligadosYResponsables.SucesionPf) :
    s.sancionTransmitida = 0 := rfl

/-- [LGT 40.5] Propiedad de seguridad de la diferencia entre las dos lecturas: aplicando el límite por
conceptos, el socio de la sociedad limitada puede llegar a deber el doble de su cuota de liquidación; con
el tope único nunca pasa de ella. -/
theorem conElLimitePorConceptosElSocioDebeHastaElDoble (s : ObligadosYResponsables.SucesionPj)
    (h : s.regimen = .limitada) :
    s.totalExigible { limiteArt40Unico := false } ≤ 2 * s.limiteArt401 := by
  rw [ObligadosYResponsables.el_limite_por_conceptos_suma s
    { limiteArt40Unico := false } rfl]
  have h1 := ObligadosYResponsables.el_socio_limitado_no_responde_mas_alla_del_limite s h
  have h2 := ObligadosYResponsables.la_sancion_del_socio_limitado_no_supera_el_limite s h
  calc s.deudaExigible + s.sancionExigible ≤ s.limiteArt401 + s.limiteArt401 :=
        Nat.add_le_add h1 h2
    _ = 2 * s.limiteArt401 := (Nat.two_mul s.limiteArt401).symm

/-! ## 4. Cuantificación y deuda tributaria (arts. 49-65 y 81) -/

/-- [LGT 56.3] Error de salto: un incremento de base de 1.000 € que produce una porción de cuota de
1.200 € obliga a reducir los 200 € de exceso, y la cuota corregida es la inicial más 1.000 €. -/
example :
    CuantificacionYDeuda.cuotaIntegraConErrorDeSalto 0 (euros 1000) 0 (euros 1200) False =
      euros 1000 := by
  decide

/-- [LGT 56.3] Sin error de salto —la cuota crece menos que la base— no hay nada que reducir. -/
example :
    CuantificacionYDeuda.excesoDeSalto 0 (euros 1000) 0 (euros 900) = 0 ∧
      CuantificacionYDeuda.cuotaIntegraConErrorDeSalto 0 (euros 1000) 0 (euros 900) False =
        euros 900 := by
  decide

/-- [LGT 56.3] La excepción del pago por efectos timbrados deja la cuota como resulta de los tipos: el
exceso de 200 € no se reduce. -/
example :
    CuantificacionYDeuda.reduccionPorErrorDeSalto (euros 200) True = 0 ∧
      CuantificacionYDeuda.cuotaIntegraConErrorDeSalto 0 (euros 1000) 0 (euros 1200) True =
        euros 1200 := by
  decide

/-- [LGT 58.3] Las sanciones no forman parte de la deuda tributaria: 10.000 € de cuota con 4.000 € de
sanción dan una deuda de 10.000 € y un total a recaudar de 14.000 €. -/
example :
    (CuantificacionYDeuda.DeudaTributaria.mk (euros 10000) 0 0 0 0 (euros 4000)).importe =
        euros 10000 ∧
      (CuantificacionYDeuda.DeudaTributaria.mk (euros 10000) 0 0 0 0 (euros 4000)).totalARecaudar =
        euros 14000 := by
  decide

/-- [LGT 58.1] [LGT 58.2] [LGT 58.3] Solo la sanción queda fuera de la deuda: los cuatro componentes del
apartado 2 y la cuota la integran. -/
example :
    CuantificacionYDeuda.ComponenteDeuda.integraLaDeuda .sancion = false ∧
      CuantificacionYDeuda.ComponenteDeuda.integraLaDeuda .cuota = true ∧
        CuantificacionYDeuda.ComponenteDeuda.integraLaDeuda .interesDemora = true ∧
          CuantificacionYDeuda.ComponenteDeuda.integraLaDeuda .recargoEjecutivo = true := by
  decide

/-- [LGT 58.3] La sanción se recauda con las mismas normas que la cuota, aunque no sea deuda tributaria. -/
example :
    CuantificacionYDeuda.normasDeRecaudacion .sancion =
      CuantificacionYDeuda.normasDeRecaudacion .cuota := rfl

/-- [LGT 62.2.a)] Notificada la liquidación el día 15 —el último de la primera quincena—, el plazo
voluntario vence el día 20 del mes siguiente. -/
example : CuantificacionYDeuda.vencimientoVoluntarioLiquidacion 15 = ⟨1, 20⟩ := by decide

/-- [LGT 62.2.b)] Notificada el día 16 —el primero de la segunda quincena—, vence el día 5 del segundo mes
posterior. -/
example : CuantificacionYDeuda.vencimientoVoluntarioLiquidacion 16 = ⟨2, 5⟩ := by decide

/-- [LGT 62.5.a)] Notificada la providencia de apremio el día 15, el plazo ejecutivo vence el día 20 del
mismo mes. -/
example : CuantificacionYDeuda.vencimientoEjecutivoApremio 15 = ⟨0, 20⟩ := by decide

/-- [LGT 62.5.b)] Notificada el día 16, vence el día 5 del mes siguiente. -/
example : CuantificacionYDeuda.vencimientoEjecutivoApremio 16 = ⟨1, 5⟩ := by decide

/-- [LGT 62.2] [LGT 62.5] El plazo del apremio es siempre más corto que el voluntario para el mismo día
de notificación: el día 10 da el 20 de este mes frente al 20 del siguiente. -/
example :
    (CuantificacionYDeuda.vencimientoEjecutivoApremio 10).antesOIgual
        (CuantificacionYDeuda.vencimientoVoluntarioLiquidacion 10) = true ∧
      CuantificacionYDeuda.vencimientoEjecutivoApremio 10 =
        ⟨0, 20⟩ ∧
      CuantificacionYDeuda.vencimientoVoluntarioLiquidacion 10 = ⟨1, 20⟩ := by
  decide

/-- [LGT 62.2] [LGT 62.5] Si el día de vencimiento no es hábil se traslada al inmediato hábil siguiente;
si lo es, no se traslada. -/
example :
    CuantificacionYDeuda.vencimientoEfectivo ⟨1, 20⟩ ⟨1, 22⟩ false = ⟨1, 22⟩ ∧
      CuantificacionYDeuda.vencimientoEfectivo ⟨1, 20⟩ ⟨1, 22⟩ true = ⟨1, 20⟩ := by
  decide

/-- [LGT 65.2.f] Las cuotas de un tributo legalmente repercutido son inaplazables mientras no se
justifique que han quedado impagadas; justificado el impago, dejan de serlo. -/
example :
    CuantificacionYDeuda.DatosDeudaAplazable.esInaplazable
        { esTributoLegalmenteRepercutido := true } = true ∧
      CuantificacionYDeuda.DatosDeudaAplazable.esInaplazable
        { esTributoLegalmenteRepercutido := true, cuotasRepercutidasImpagadasJustificadas := true } =
        false := by
  decide

/-- [LGT 65.2] Una deuda sin ninguna de las circunstancias de las letras a) a g) es aplazable. -/
example :
    CuantificacionYDeuda.DatosDeudaAplazable.esInaplazable {} = false := by
  decide

/-- [LGT 81.5] Durante la tramitación la medida solo puede adoptarse desde que la Administración acredita
de forma motivada y suficiente los presupuestos y los límites. -/
example :
    CuantificacionYDeuda.puedeAdoptarseDuranteLaTramitacion true = true ∧
      CuantificacionYDeuda.puedeAdoptarseDuranteLaTramitacion false = false := by
  decide

/-- [LGT 81.7.d)] Sin ampliación la medida dura seis meses; con ampliación de tres meses, nueve. -/
example :
    CuantificacionYDeuda.duracionMaximaEnMeses false 0 = 6 ∧
      CuantificacionYDeuda.duracionMaximaEnMeses true 3 = 9 := by
  decide

/-- [LGT 81.7.d)] La ampliación no puede pasar de seis meses: pedir veinte da doce meses en total. -/
example : CuantificacionYDeuda.duracionMaximaEnMeses true 20 = 12 := by decide

/-- [LGT 81.7] Los efectos siguen vigentes a los ocho meses con ampliación de tres, pero no a los nueve. -/
example :
    CuantificacionYDeuda.efectosVigentes {} 8 true 3 0 = true ∧
      CuantificacionYDeuda.efectosVigentes {} 9 true 3 0 = false ∧
        CuantificacionYDeuda.efectosVigentes {} 6 false 0 0 = false := by
  decide

/-- [LGT 81.7] La ampliación acordada después del cese de los seis meses no prorroga la medida: a los
ocho meses los efectos han cesado aunque la ampliación sea de tres meses. -/
example :
    CuantificacionYDeuda.efectosVigentes {} 8 true 3 7 = false ∧
      CuantificacionYDeuda.efectosVigentes
        { ampliacionSoloAntesDelCese := false } 8 true 3 7 = true := by
  decide

/-- [LGT 81.7] Los gastos de la garantía se abonan si el obligado paga la obligación asegurada en período
voluntario y no media suspensión del ingreso: 300 € sí, nada si hay suspensión. -/
example :
    CuantificacionYDeuda.abonoDeLosGastosDeLaGarantia
        (CuantificacionYDeuda.PagoDeLaObligacionAsegurada.mk true true false (euros 300)) =
        euros 300 ∧
      CuantificacionYDeuda.abonoDeLosGastosDeLaGarantia
        (CuantificacionYDeuda.PagoDeLaObligacionAsegurada.mk true true true (euros 300)) = 0 ∧
      CuantificacionYDeuda.abonoDeLosGastosDeLaGarantia
        (CuantificacionYDeuda.PagoDeLaObligacionAsegurada.mk true false false (euros 300)) = 0 := by
  decide

/-- [LGT 58.3] Propiedad de seguridad: por grande que sea la sanción, la deuda tributaria no cambia. -/
theorem laSancionNuncaAlteraLaDeuda (d : CuantificacionYDeuda.DeudaTributaria) (s : Centimos) :
    ({ d with sanciones := s }).importe = d.importe := rfl

/-- [LGT 58.3] Propiedad de seguridad: el total a recaudar es la deuda más las sanciones, y solo por
estas puede superar la deuda. -/
theorem elTotalARecaudarEsLaDeudaMasLaSancion (d : CuantificacionYDeuda.DeudaTributaria) :
    d.totalARecaudar = d.importe + d.sanciones := rfl

/-- [LGT 56.3] Propiedad de seguridad: la reducción por error de salto nunca excede del exceso de la
porción de cuota sobre el incremento de base. -/
theorem laReduccionPorErrorDeSaltoNoExcedeElExceso (exceso : Centimos) :
    CuantificacionYDeuda.reduccionPorErrorDeSalto exceso False ≤ exceso := by
  simp [CuantificacionYDeuda.reduccionPorErrorDeSalto]

/-! ## 5. Prescripción (arts. 66 a 70) -/

/-- [LGT 66] Los cuatro derechos del art. 66 prescriben a los cuatro años: a los tres años y once meses
ninguno ha prescrito y a los cuatro años todos. -/
example :
    Prescripcion.HaPrescrito .determinarDeuda 3 = false ∧
      Prescripcion.HaPrescrito .exigirPago 3 = false ∧
        Prescripcion.HaPrescrito .solicitarDevolucion 3 = false ∧
          Prescripcion.HaPrescrito .obtenerDevolucion 3 = false ∧
            Prescripcion.HaPrescrito .determinarDeuda 4 = true ∧
              Prescripcion.HaPrescrito .obtenerDevolucion 4 = true := by
  decide

/-- [LGT 66] El plazo es el mismo para los cuatro derechos: cuatro años, sin distinción. -/
example : Prescripcion.plazoAnios .determinarDeuda = 4 ∧ Prescripcion.plazoAnios .obtenerDevolucion = 4 := by
  decide

/-- [LGT 66bis.2] Una base pendiente de compensación generada nueve años atrás todavía se puede comprobar;
la misma base a los diez años ya no. -/
example :
    Prescripcion.BaseCompensable.admisible { aniosDesdeFinPlazoReglamentario := 9 } ∧
      ¬ Prescripcion.BaseCompensable.admisible { aniosDesdeFinPlazoReglamentario := 10 } := by
  decide

/-- [LGT 66bis.1] El límite de los diez años del art. 66bis.2 vence incluso la regla de la eficacia en un
período no prescrito: la base que lo ha agotado no se comprueba. -/
example :
    Prescripcion.HechosPrescritos.admisible
        { basesCuotasODeducciones := true, aniosDesdeFinPlazoReglamentario := 9 } ∧
      ¬ Prescripcion.HechosPrescritos.admisible
        { basesCuotasODeducciones := true, aniosDesdeFinPlazoReglamentario := 10 } := by
  decide

/-- [LGT 66bis.1] Los hechos de un período prescrito se comprueban solo si han de surtir efectos en un
período no prescrito; los de un período no prescrito, siempre. -/
example :
    ¬ Prescripcion.HechosPrescritos.admisible
        { periodoPrescrito := true, eficaciaEnPeriodoNoPrescrito := false } ∧
      Prescripcion.HechosPrescritos.admisible
        { periodoPrescrito := false, eficaciaEnPeriodoNoPrescrito := false } := by
  decide

/-- [LGT 66bis.2] La comprobación de bases compensables exige además que el derecho a liquidar del
procedimiento no esté prescrito. -/
example :
    ¬ Prescripcion.BaseCompensable.admisible
        { aniosDesdeFinPlazoReglamentario := 0, derechoALiquidarNoPrescrito := false } := by
  decide

/-- [LGT 66bis.2] En la inspección de alcance general la comprobación de las bases pendientes no prescritas
se entiende incluida en el objeto del procedimiento sin mención expresa. -/
example :
    Prescripcion.BaseCompensable.enElObjeto { inspeccionAlcanceGeneral := true } ∧
      ¬ Prescripcion.BaseCompensable.enElObjeto
        { inspeccionAlcanceGeneral := false, mencionExpresaEnElObjeto := false } := by
  decide

/-- [LGT 67.1] En los tributos de cobro periódico por recibo el cómputo empieza el mismo día del devengo,
no el día siguiente: el recibo devengado el día 365 de 2016 prescribe el día 365 de 2020. -/
example :
    Prescripcion.inicioDelComputo ⟨2016, 365⟩ true = ⟨2016, 365⟩ ∧
      Prescripcion.inicioDelComputo ⟨2016, 365⟩ = ⟨2017, 1⟩ := by
  decide

/-- [LGT 67.1] La diferencia del día del devengo decide la prescripción: ese mismo recibo, computado por la
regla general, no ha prescrito el día 365 de 2020. -/
example :
    Prescripcion.HaPrescritoEn .determinarDeuda (Prescripcion.inicioDelComputo ⟨2016, 365⟩ true)
        ⟨2020, 365⟩ = true ∧
      Prescripcion.HaPrescritoEn .determinarDeuda (Prescripcion.inicioDelComputo ⟨2016, 365⟩)
        ⟨2020, 365⟩ = false := by
  decide

/-- [LGT 66] [LGT 67.1] El derecho prescribe el mismo día del cuarto aniversario, y un día antes todavía
no. -/
example :
    Prescripcion.HaPrescritoEn .determinarDeuda (Prescripcion.inicioDelComputo ⟨2016, 182⟩)
        ⟨2020, 183⟩ = true ∧
      Prescripcion.HaPrescritoEn .determinarDeuda (Prescripcion.inicioDelComputo ⟨2016, 182⟩)
        ⟨2020, 182⟩ = false := by
  decide

/-- [LGT 67.1] El cómputo «de fecha a fecha» no mueve el día: el vencimiento conserva el día del año en que
se abrió. -/
example : (Prescripcion.inicioDelComputo ⟨2016, 182⟩).venceA 4 = ⟨2020, 183⟩ := by decide

/-- [LGT 68.7, párrafo 2.º] La declaración de concurso no reinicia el cómputo el día de la interrupción:
espera a la firmeza de la resolución judicial de conclusión del concurso. -/
example :
    Prescripcion.momentoDeReinicio .exigirPago true .declaracionDeConcurso =
        .firmezaConclusionDelConcurso ∧
      Prescripcion.momentoDeReinicio .exigirPago true .declaracionDeConcurso ≠
        .alProducirseLaInterrupcion := by
  decide

/-- [LGT 68.7, párrafo 3.º] Sin suspensión acordada en vía contencioso-administrativa, el plazo del derecho
a exigir el pago se reinicia al producirse la interrupción, sea cual sea la causa. -/
example :
    Prescripcion.momentoDeReinicio .exigirPago false .declaracionDeConcurso =
        .alProducirseLaInterrupcion ∧
      Prescripcion.reinicioDiferidoAplicable .exigirPago false .declaracionDeConcurso = false := by
  decide

/-- [LGT 68.7, párrafo 1.º] El recurso contencioso-administrativo difiere el reinicio hasta la notificación
de la resolución firme, no hasta la conclusión de un concurso. -/
example :
    Prescripcion.momentoDeReinicio .determinarDeuda false .recursoContenciosoAdministrativo =
        .notificacionResolucionFirme ∧
      Prescripcion.retrasaElReinicioHastaLaConclusionDelConcurso .recursoContenciosoAdministrativo =
        false := by
  decide

/-- [LGT 68.8] La interrupción se extiende a todos los obligados, salvo en la obligación mancomunada en la
que solo se reclama a uno su parte. -/
example :
    Prescripcion.ExtensionAObligados.seExtiende {} ∧
      Prescripcion.ExtensionAObligados.seExtiende { mancomunada := true } ∧
        ¬ Prescripcion.ExtensionAObligados.seExtiende
          { mancomunada := true, soloSeReclamaSuParte := true } := by
  decide

/-- [LGT 67.2] El responsable solidario computa desde el plazo voluntario del deudor principal y el
subsidiario desde la última actuación recaudatoria practicada a este. -/
example :
    Prescripcion.Responsable.hechoInicial { clase := .solidario } =
        .finPlazoPagoVoluntario ∧
      Prescripcion.Responsable.hechoInicial { clase := .subsidiario } =
        .ultimaActuacionRecaudatoria := by
  decide

/-- [LGT 68.8] La suspensión acordada respecto del deudor principal o de un responsable alcanza al resto de
los solidarios solo si se ha producido respecto de alguno de ellos. -/
example :
    Prescripcion.Suspension.alcanzaAlResto {} ∧
      ¬ Prescripcion.Suspension.alcanzaAlResto
        { respectoDelDeudorPrincipalODeUnResponsable := false } := by
  decide

/-- [LGT 66] Propiedad de seguridad: la prescripción no se deshace, y a partir de los cuatro años todo
derecho del art. 66 está prescrito. -/
theorem todosLosDerechosPrescribenACuatroAnios (d : Prescripcion.Derecho) (t : Nat) (h : 4 ≤ t) :
    Prescripcion.HaPrescrito d t = true := by
  unfold Prescripcion.HaPrescrito Prescripcion.plazoAnios Prescripcion.aniosGenerales
  cases d <;> exact decide_eq_true h

/-! ## 6. Normas comunes de los procedimientos (arts. 83 a 116) -/

/-- [LGT 95bis.1.a] El umbral del listado de deudores es superar 600.000 €: con 600.000 € exactos no se
entra y con un céntimo más sí. -/
example :
    NormasComunesProcedimientos.IncluibleEnElListado
        { deudasPendientesDeIngreso := euros 600000 } = false ∧
      NormasComunesProcedimientos.IncluibleEnElListado
        { deudasPendientesDeIngreso := euros 600000 + 1 } = true := by
  decide

/-- [LGT 95bis.1.a] El umbral se mide sumando deudas y sanciones: 500.000 € de deuda más 100.001 € de
sanción superan los 600.000 €, y 500.001 más 99.999 no. -/
example :
    NormasComunesProcedimientos.IncluibleEnElListado
        { deudasPendientesDeIngreso := euros 500000
          sancionesPendientesDeIngreso := euros 100001 } ∧
      ¬ NormasComunesProcedimientos.IncluibleEnElListado
        { deudasPendientesDeIngreso := euros 500001
          sancionesPendientesDeIngreso := euros 99999 } := by
  decide

/-- [LGT 95bis.1] [LGT 95bis.4] El pago íntegro antes de terminar el plazo de alegaciones saca al deudor
del listado, y la deuda aplazada o suspendida no entra. -/
example :
    ¬ NormasComunesProcedimientos.IncluibleEnElListado
        { deudasPendientesDeIngreso := euros 900000
          pagoIntegroAntesDeTerminarLasAlegaciones := true } ∧
      ¬ NormasComunesProcedimientos.IncluibleEnElListado
        { deudasPendientesDeIngreso := euros 900000, aplazadaOSuspendida := true } := by
  decide

/-- [LGT 95bis.1] El responsable solidario solo entra en el listado cuando ha transcurrido el plazo del
art. 62.2 tras la notificación del acuerdo de declaración. -/
example :
    ¬ NormasComunesProcedimientos.IncluibleEnElListado
        { deudasPendientesDeIngreso := euros 900000, esResponsableSolidario := true
          transcurridoElPlazoDel62_2 := false } ∧
      NormasComunesProcedimientos.IncluibleEnElListado
        { deudasPendientesDeIngreso := euros 900000, esResponsableSolidario := true } := by
  decide

/-- [LGT 95bis.4] Las alegaciones se admiten dentro de los diez días y la discrepancia sobre la procedencia
de la deuda no es motivo admisible en este trámite. -/
example :
    NormasComunesProcedimientos.AlegacionAdmisible .errorAritmetico 10 false ∧
      ¬ NormasComunesProcedimientos.AlegacionAdmisible .errorMaterial 11 true ∧
        ¬ NormasComunesProcedimientos.AlegacionAdmisible
          .discrepanciaSobreLaProcedenciaDeLaDeuda 3 true := by
  decide

/-- [LGT 95bis.4] Alegar el pago exige justificación fehaciente, y la rectificación del listado procede si
no concurren los requisitos o si se ha satisfecho la totalidad de la deuda. -/
example :
    NormasComunesProcedimientos.AlegacionAdmisible .pagoEfectuado 5 true ∧
      ¬ NormasComunesProcedimientos.AlegacionAdmisible .pagoEfectuado 5 false ∧
        NormasComunesProcedimientos.ProcedeRectificacion false true ∧
          ¬ NormasComunesProcedimientos.ProcedeRectificacion false false := by
  decide

/-- [LGT 95bis.6] La publicidad no interrumpe la prescripción ni impide actuaciones posteriores. -/
example :
    NormasComunesProcedimientos.InterrumpeLaPrescripcion .acuerdoDePublicacion = false ∧
      NormasComunesProcedimientos.AdmiteActuacionesPosteriores false = true ∧
        NormasComunesProcedimientos.AdmiteActuacionesPosteriores true = false := by
  decide

/-- [LGT 104.4] El vencimiento del plazo en un procedimiento de oficio del que pueden derivarse derechos
produce desestimación presunta; en los de gravamen, caducidad. -/
example :
    NormasComunesProcedimientos.EfectoDelVencimientoDeOficio true = .desestimacionPresunta ∧
      NormasComunesProcedimientos.EfectoDelVencimientoDeOficio false = .caducidad := by
  decide

/-- [LGT 104.5] La caducidad no prescribe por sí sola ni las actuaciones caducadas interrumpen la
prescripción o valen como requerimiento del art. 27.1. -/
example :
    NormasComunesProcedimientos.LaCaducidadProducePorSiSolaLaPrescripcion = false ∧
      NormasComunesProcedimientos.LasActuacionesCaducadasInterrumpenLaPrescripcion = false ∧
        NormasComunesProcedimientos.LasActuacionesCaducadasSonRequerimientosDel27_1 = false := by
  decide

/-- [LGT 104.5] Lo actuado en el procedimiento caducado conserva valor probatorio en el procedimiento
posterior, y solo en el iniciado después de la caducidad. -/
example :
    NormasComunesProcedimientos.ConservanValorProbatorio {} = true ∧
      NormasComunesProcedimientos.ConservanValorProbatorio
        { iniciadoDespuesDeLaCaducidad := false } = false := by
  decide

/-- [LGT 106.4] Cuestionada fundadamente la factura, esta deja de bastar por sí sola: sin otras pruebas
sobre la realidad de la operación no hay prueba suficiente. -/
example :
    ¬ NormasComunesProcedimientos.PruebaSuficiente
        { laAdministracionCuestionaFundadamenteLaFactura := true
          otrasPruebasSobreLaRealidad := false } ∧
      NormasComunesProcedimientos.PruebaSuficiente
        { laAdministracionCuestionaFundadamenteLaFactura := true
          otrasPruebasSobreLaRealidad := true } := by
  decide

/-- [LGT 106.4] Sin cuestionamiento, la factura con los requisitos formales basta; sin factura ni otras
pruebas, no hay prueba alguna. -/
example :
    NormasComunesProcedimientos.PruebaSuficiente {} ∧
      ¬ NormasComunesProcedimientos.PruebaSuficiente { facturaConRequisitos := false } := by
  decide

/-- [LGT 106.4] Cuestionada la factura, la carga de probar la realidad de la operación pasa al obligado. -/
example :
    ¬ NormasComunesProcedimientos.ExigeProbarLaRealidadDeLaOperacion
        { laAdministracionCuestionaFundadamenteLaFactura := true
          otrasPruebasSobreLaRealidad := false } ∧
      NormasComunesProcedimientos.ExigeProbarLaRealidadDeLaOperacion
        { laAdministracionCuestionaFundadamenteLaFactura := false } := by
  decide

/-- [LGT 112.2] El plazo de comparecencia es de quince días naturales: el día 15 está en plazo y el 16 no,
y la notificación se entiende producida solo a partir del 16. -/
example :
    NormasComunesProcedimientos.ComparecenciaEnPlazo 15 ∧
      ¬ NormasComunesProcedimientos.ComparecenciaEnPlazo 16 ∧
        ¬ NormasComunesProcedimientos.NotificacionEntendidaProducida 15 ∧
          NormasComunesProcedimientos.NotificacionEntendidaProducida 16 := by
  decide

/-- [LGT 112.3] La liquidación y el acuerdo de enajenación de bienes embargados exigen notificación
ordinaria, aunque el inicio del procedimiento se entienda notificado por comparecencia. -/
example :
    NormasComunesProcedimientos.ExigeNotificacionOrdinaria .liquidacion ∧
      NormasComunesProcedimientos.ExigeNotificacionOrdinaria .acuerdoDeEnajenacionDeBienesEmbargados ∧
        ¬ NormasComunesProcedimientos.ExigeNotificacionOrdinaria .otroActo := by
  decide

/-- [LGT 104.5] Propiedad de seguridad: el valor probatorio de lo actuado en el procedimiento caducado no
resucita la interrupción de la prescripción, que sigue siendo falsa en todo caso. -/
theorem loCaducadoPruebaPeroNoInterrumpe :
    NormasComunesProcedimientos.ConservanValorProbatorio {} = true ∧
      NormasComunesProcedimientos.LasActuacionesCaducadasInterrumpenLaPrescripcion = false := by
  decide

/-- [LGT 112.2] Propiedad de seguridad: el día de la comparecencia y el de la notificación presunta nunca
coinciden, porque la notificación se produce al día siguiente del vencimiento. -/
theorem losDiasDeComparecenciaYNotificacionNoCoinciden (dias : Nat) :
    ¬ (NormasComunesProcedimientos.ComparecenciaEnPlazo dias ∧
        NormasComunesProcedimientos.NotificacionEntendidaProducida dias) := by
  unfold NormasComunesProcedimientos.ComparecenciaEnPlazo
    NormasComunesProcedimientos.NotificacionEntendidaProducida
    NormasComunesProcedimientos.PlazoDeComparecenciaDias
  omega

/-! ## 7. Gestión tributaria (arts. 117 a 140) -/

/-- [LGT 135.2] Prevalece la tasación del perito del obligado cuando la diferencia es igual o inferior a
120.000 € y al 10 % de su tasación: 120.000 € sobre 1.200.000 € cumple los dos umbrales justos. -/
example :
    GestionTributaria.PrevaleceElPeritoDelObligado (euros 1320000) (euros 1200000) := by
  decide

/-- [LGT 135.2] Un céntimo más de diferencia incumple los dos umbrales y obliga a designar perito tercero. -/
example :
    ¬ GestionTributaria.PrevaleceElPeritoDelObligado (euros 1320000 + 1) (euros 1200000) ∧
      GestionTributaria.ProcedeTercerPerito (euros 1320000 + 1) (euros 1200000) := by
  decide

/-- [LGT 135.2] Los umbrales son conjuntivos: 120.000 € de diferencia sobre una tasación de 600.000 €
superan el 10 % aunque no pasen del importe, de modo que no prevalece. -/
example :
    GestionTributaria.diferenciaEnValorAbsoluto (euros 720000) (euros 600000) = euros 120000 ∧
      ¬ GestionTributaria.PrevaleceElPeritoDelObligado (euros 720000) (euros 600000) := by
  decide

/-- [LGT 135.2] Hace falta perito de la Administración cuando el valor no se cuantificó por dictamen de
peritos suyos. -/
example :
    GestionTributaria.RequierePeritoDeLaAdministracion false ∧
      ¬ GestionTributaria.RequierePeritoDeLaAdministracion true := by
  decide

/-- [LGT 136.2] La comprobación limitada admite exactamente cuatro actuaciones. -/
example : GestionTributaria.actuacionesDeLaComprobacionLimitada.length = 4 := by decide

/-- [LGT 136.2.c] El examen de la contabilidad en la comprobación limitada se ajusta al límite mientras no
pretenda calificar el asiento; calificarlo exige la inspección. -/
example :
    GestionTributaria.ExamenDeLaContabilidad.SeAjustaAlLimite
        { coincideConLaInformacionDisponible := true, pretendeCalificarElAsiento := false } ∧
      ¬ GestionTributaria.ExamenDeLaContabilidad.SeAjustaAlLimite
        { coincideConLaInformacionDisponible := true, pretendeCalificarElAsiento := true } := by
  decide

/-- [LGT 136.2.c] El examen de la contabilidad cabe aunque el asiento no coincida con la información
disponible: el límite es la finalidad de constatar, no el resultado. -/
example :
    GestionTributaria.ExamenDeLaContabilidad.SeAjustaAlLimite
      { coincideConLaInformacionDisponible := false, pretendeCalificarElAsiento := false } := by
  decide

/-- [LGT 136.4] Las actuaciones se realizan en las oficinas de la Administración salvo que concurra alguna
de las tres excepciones; el examen de la contabilidad es una de ellas. -/
example :
    GestionTributaria.lugarDeLaActuacion (⟨false, true, false⟩ : GestionTributaria.SupuestoDeLugar) =
        .fueraDeLasOficinas ∧
      GestionTributaria.lugarDeLaActuacion
        (⟨false, false, false⟩ : GestionTributaria.SupuestoDeLugar) = .oficinasDeLaAdministracion := by
  decide

/-- [LGT 136.4] La cláusula de las excepciones es cerrada: son tres, ni dos ni cuatro. -/
example : GestionTributaria.excepcionesDeLugar.length = 3 := by decide

/-- [LGT 136.4] La comprobación censal o de métodos objetivos exige además el supuesto reglamentario. -/
example :
    ¬ (⟨false, false, false⟩ : GestionTributaria.SupuestoDeLugar).ProcedeFueraDeLasOficinas ∧
      (⟨false, false, true⟩ : GestionTributaria.SupuestoDeLugar).ProcedeFueraDeLasOficinas := by
  decide

/-- [LGT 138.2] La contabilidad se examina en el domicilio del obligado y en su presencia; sobre copias, o
con su consentimiento, en las oficinas públicas. -/
example :
    GestionTributaria.ExamenEnElProcedimiento.lugar
        { presenteElObligadoOSuDesignado := true, consienteElExamenEnLaOficina := false
          sonCopiasDeLaContabilidad := false } = .domicilioDelObligado ∧
      GestionTributaria.ExamenEnElProcedimiento.lugar
        { presenteElObligadoOSuDesignado := false, consienteElExamenEnLaOficina := false
          sonCopiasDeLaContabilidad := true } = .oficinasPublicas := by
  decide

/-- [LGT 138.2] Sin presencia del obligado, sin consentimiento y sin copias, el examen no es regular. -/
example :
    ¬ GestionTributaria.ExamenEnElProcedimiento.EsRegular
      { presenteElObligadoOSuDesignado := false, consienteElExamenEnLaOficina := false
        sonCopiasDeLaContabilidad := false } := by
  decide

/-- [LGT 140.1] Dictada resolución, no cabe una nueva regularización sobre el mismo objeto si no hay hechos
nuevos; fuera del objeto comprobado sí cabe. -/
example :
    ¬ GestionTributaria.NuevaRegularizacion.Procede
        { mismoObjeto := true, hayHechosNuevos := false } ∧
      GestionTributaria.NuevaRegularizacion.Procede
        { mismoObjeto := true, hayHechosNuevos := true } ∧
        GestionTributaria.NuevaRegularizacion.Procede
          { mismoObjeto := false, hayHechosNuevos := false } := by
  decide

/-- [LGT 140.1] Los hechos nuevos solo sirven si se descubren en un procedimiento posterior y resultan de
actuaciones distintas de las ya especificadas en la resolución. -/
example :
    GestionTributaria.HechosNuevos.SirvenParaRegularizar
        { enProcedimientoPosterior := true, deActuacionesDistintas := true } ∧
      ¬ GestionTributaria.HechosNuevos.SirvenParaRegularizar
        { enProcedimientoPosterior := true, deActuacionesDistintas := false } ∧
        ¬ GestionTributaria.HechosNuevos.SirvenParaRegularizar
          { enProcedimientoPosterior := false, deActuacionesDistintas := true } := by
  decide

/-- [LGT 135.2] Propiedad de seguridad: cuando prevalece la tasación del perito del obligado, la diferencia
nunca excede del 10 % de esa tasación. -/
theorem elPeritoDelObligadoNoSuperaElDiezPorCiento (valorAdministracion valorObligado : Centimos)
    (h : GestionTributaria.PrevaleceElPeritoDelObligado valorAdministracion valorObligado) :
    GestionTributaria.diferenciaEnValorAbsoluto valorAdministracion valorObligado ≤
      aplicarPB valorObligado GestionTributaria.umbralPorcentualDelPeritoDelObligado :=
  h.2

/-- [LGT 140.1] Propiedad de seguridad: si no se ha dictado resolución sobre el mismo objeto —o hay hechos
nuevos—, la Administración puede volver a regularizar. -/
theorem sinHechosNuevosSoloFueraDelObjeto (n : GestionTributaria.NuevaRegularizacion)
    (h : n.hayHechosNuevos = false) : n.Procede ↔ n.mismoObjeto = false := by
  unfold GestionTributaria.NuevaRegularizacion.Procede
  rw [h]
  constructor
  · intro hx
    rcases hx with hm | hc
    · exact hm
    · exact absurd hc (by decide)
  · intro hm
    exact Or.inl hm

/-! ## 8. Inspección (arts. 141 a 159) -/

/-- [LGT 150.1.a)] Sin ninguna circunstancia de la letra b) el plazo de las actuaciones es de dieciocho
meses. -/
example : Inspeccion.plazoEnMeses {} = 18 := by decide

/-- [LGT 150.1.b).1.º] La cifra anual de negocios igual al umbral de auditoría ya da veintisiete meses: el
texto dice «igual o superior». -/
example : Inspeccion.plazoEnMeses Inspeccion.obligadoEnElUmbral = 27 := by decide

/-- [LGT 150.1.b).1.º] Un céntimo por debajo del umbral vuelve al plazo de dieciocho meses. -/
example : Inspeccion.plazoEnMeses Inspeccion.obligadoBajoElUmbral = 18 := by decide

/-- [LGT 150.1.b).2.º] El régimen especial de grupo de entidades solo eleva el plazo si el grupo está
siendo objeto de comprobación inspectora. -/
example :
    Inspeccion.plazoEnMeses Inspeccion.obligadoDeGrupoComprobado = 27 ∧
      Inspeccion.plazoEnMeses Inspeccion.obligadoDeGrupoNoComprobado = 18 := by
  decide

/-- [LGT 150.1.b).3.º] La comprobación del Impuesto Complementario da por sí sola veintisiete meses. -/
example : Inspeccion.plazoEnMeses { objetoEsElImpuestoComplementario := true } = 27 := by decide

/-- [LGT 150.1] Propiedad de frontera: el plazo solo puede ser de dieciocho o de veintisiete meses. -/
example :
    Inspeccion.plazoEnMeses { cifraAnualDeNegocios := euros 100000 } = 18 ∧
      Inspeccion.plazoEnMeses
        { cifraAnualDeNegocios := euros 6000000
          umbralDeAuditoriaDeCuentas := some (euros 5700000) } = 27 := by
  decide

/-- [LGT 150.4] Los días de cortesía se acumulan a lo largo del procedimiento con un tope conjunto de
sesenta días naturales: dos peticiones de cuarenta dan sesenta, no ochenta. -/
example :
    Inspeccion.topeDiasDeCortesia = 60 ∧
      Inspeccion.diasDeCortesiaAcumulados 0 [40, 40] = 60 ∧
        Inspeccion.diasDeCortesiaAcumulados 0 [30] = 30 := by
  decide

/-- [LGT 150.4] Agotado el tope, una petición posterior no concede ningún día más. -/
example : Inspeccion.diasDeCortesiaAcumulados 0 [60, 30] = 60 := by decide

/-- [LGT 150.4] La denegación de los días de cortesía no es recurrible. -/
example : Inspeccion.denegacionDeCortesiaRecurrible = false := by decide

/-- [LGT 150.5] La aportación posterior al acta que determina actuaciones complementarias extiende seis
meses; la aportación a los diez meses del inicio, tres. -/
example :
    (Inspeccion.AportacionTardia.mk true 3 true true).Extension = .seisMeses ∧
      Inspeccion.aportacionALosDiezMeses.Extension = .tresMeses ∧
        Inspeccion.aportacionALosCincoMeses.Extension = .ninguna := by
  decide

/-- [LGT 150.6] El incumplimiento del plazo no produce la caducidad del procedimiento, que continúa hasta
su terminación. -/
example : Inspeccion.hayCaducidadPorIncumplimientoDelPlazo = false := by decide

/-- [LGT 150.6.c)] No se exigen intereses de demora desde el incumplimiento hasta la finalización, pero sí
durante el plazo y tras la finalización, y sí se exigen en las obligaciones ya liquidadas. -/
example :
    Inspeccion.seExigenInteresesDeDemora true .desdeElIncumplimientoHastaLaFinalizacion = false ∧
      Inspeccion.seExigenInteresesDeDemora true .duranteElPlazo = true ∧
        Inspeccion.seExigenInteresesDeDemora true .trasLaFinalizacion = true ∧
          Inspeccion.seExigenInteresesDeDemora false .desdeElIncumplimientoHastaLaFinalizacion = true := by
  decide

/-- [LGT 150.6.a)] La prescripción no se entiende interrumpida por las actuaciones realizadas durante el
plazo, y sí por las posteriores, solo respecto de las obligaciones pendientes de liquidar. -/
example :
    Inspeccion.interrumpeLaPrescripcion true true = false ∧
      Inspeccion.interrumpeLaPrescripcion true false = true ∧
        Inspeccion.interrumpeLaPrescripcion false true = true := by
  decide

/-- [LGT 150.6.b)] El ingreso imputado al tributo y período, anterior a la primera actuación posterior al
incumplimiento, tiene carácter de espontáneo solo si la obligación está pendiente de liquidar. -/
example :
    Inspeccion.Ingreso.EsEspontaneo ⟨true, true, true⟩ = true ∧
      Inspeccion.Ingreso.EsEspontaneo ⟨true, true, false⟩ = false ∧
        Inspeccion.Ingreso.EsEspontaneo ⟨true, false, true⟩ = false := by
  decide

/-- [LGT 156.3] Sin acuerdo notificado dentro del mes siguiente al acta, la liquidación se entiende
producida y notificada conforme a la propuesta. -/
example :
    Inspeccion.ActaDeConformidad.LiquidacionTacita Inspeccion.actaDeConformidadSinAcuerdo ∧
      ¬ Inspeccion.ActaDeConformidad.LiquidacionTacita Inspeccion.actaDeConformidadQueContinua := by
  decide

/-- [LGT 156.3] Antes de transcurrir el mes no hay liquidación tácita; al mes exacto, sí. -/
example :
    ¬ Inspeccion.ActaDeConformidad.LiquidacionTacita ⟨true, true, 0, false⟩ ∧
      Inspeccion.ActaDeConformidad.LiquidacionTacita ⟨true, true, 1, false⟩ := by
  decide

/-- [LGT 156.5] Los hechos aceptados en conformidad se presumen ciertos aunque el órgano competente para
liquidar haya notificado un acuerdo; sin conformidad expresa no hay hechos que presumir. -/
example :
    Inspeccion.ActaDeConformidad.HechosPresuntos Inspeccion.actaDeConformidadQueContinua = true ∧
      Inspeccion.ActaDeConformidad.HechosPresuntos ⟨true, false, 1, false⟩ = false := by
  decide

/-- [LGT 156.4] [LGT 188.1.b)] La conformidad reduce la sanción un 30 % y el acta con acuerdo un 65 %. -/
example :
    Inspeccion.reduccionDeLaSancion .deConformidad = 3000 ∧
      Inspeccion.reduccionDeLaSancion .conAcuerdo = 6500 := by
  decide

/-- [LGT 158.1] El informe de estimación indirecta está completo solo si razona los cuatro extremos de las
letras a) a d). -/
example :
    Inspeccion.InformeEstimacionIndirecta.Completo {} ∧
      ¬ Inspeccion.InformeEstimacionIndirecta.Completo
        { calculosYEstimaciones := false } := by
  decide

/-- [LGT 158.2] La aplicación del método de estimación indirecta no requiere acto administrativo previo
que lo declare. -/
example : Inspeccion.requiereActoAdministrativoPrevio = false := by decide

/-- [LGT 150.1] Propiedad de seguridad: el plazo del procedimiento inspector, con cualquier lectura del
criterio del grupo, solo puede ser de dieciocho o de veintisiete meses. -/
theorem elPlazoInspectorEsDeDieciochoOVeintisiete (o : Inspeccion.DatosDelObligado)
    (c : Inspeccion.Criterios) :
    Inspeccion.plazoEnMeses o c = 18 ∨ Inspeccion.plazoEnMeses o c = 27 := by
  unfold Inspeccion.plazoEnMeses Inspeccion.plazoDeVeintisieteMeses Inspeccion.plazoGeneralEnMeses
  split <;> simp

/-! ## 9. Recaudación (arts. 160 a 177) -/

/-- [LGT 161.4] [LGT 26.2.a)] Sin período ejecutivo subsisten los intereses de demora y solo ellos: los
recargos y las costas del apremio no se exigen. -/
example :
    Recaudacion.cargasExigibles false ⟨100, 500, 60⟩ = 100 ∧
      Recaudacion.cargasExigibles false ⟨euros 30, euros 50, euros 6⟩ = euros 30 := by
  decide

/-- [LGT 161.4] Con el período ejecutivo iniciado se exige el total: 1 € de intereses, 5 € de recargo y
0,60 € de costas son 6,60 €. -/
example : Recaudacion.cargasExigibles true ⟨100, 500, 60⟩ = 660 := by decide

/-- [LGT 161.4] Propiedad de frontera: el inicio del período ejecutivo solo añade cargas, nunca las quita. -/
example :
    Recaudacion.cargasExigibles false ⟨100, 500, 60⟩ ≤ Recaudacion.cargasExigibles true ⟨100, 500, 60⟩ := by
  decide

/-- [LGT 167.3.a)] La extinción total de la deuda opone la providencia de apremio; la parcial no, porque la
letra a) del art. 167.3 exige que la extinción sea «total». -/
example :
    Recaudacion.MotivoOposicion.extincionTotalDeLaDeuda.admisibleContraLaProvidencia = true ∧
      Recaudacion.MotivoOposicion.extincionParcialDeLaDeuda.admisibleContraLaProvidencia = false := by
  decide

/-- [LGT 170.3.a)] Contra la diligencia de embargo sí vale la extinción parcial: el art. 170.3.a) no exige
que sea total. -/
example :
    Recaudacion.MotivoOposicion.extincionParcialDeLaDeuda.admisibleContraLaDiligencia = true := by
  decide

/-- [LGT 167.3] El catálogo del art. 167.3 es cerrado: la falta de notificación de la providencia y el
incumplimiento de las normas del embargo no se oponen a la providencia. -/
example :
    Recaudacion.MotivoOposicion.faltaDeNotificacionDeLaProvidencia.admisibleContraLaProvidencia = false ∧
      Recaudacion.MotivoOposicion.incumplimientoDeLasNormasDeEmbargo.admisibleContraLaProvidencia =
        false := by
  decide

/-- [LGT 167.3] Los siete motivos del art. 167.3 son exactamente los admisibles contra la providencia de
apremio. -/
example :
    [Recaudacion.MotivoOposicion.extincionTotalDeLaDeuda,
      Recaudacion.MotivoOposicion.prescripcionDelDerecho,
      Recaudacion.MotivoOposicion.solicitudEnPeriodoVoluntario,
      Recaudacion.MotivoOposicion.causasDeSuspension,
      Recaudacion.MotivoOposicion.faltaDeNotificacionDeLaLiquidacion,
      Recaudacion.MotivoOposicion.anulacionDeLaLiquidacion,
      Recaudacion.MotivoOposicion.errorDeIdentificacion].all
        (fun m => m.admisibleContraLaProvidencia) = true := by
  decide

/-- [LGT 171.3] Con 3.400 € en la cuenta y un sueldo de referencia de 1.134 € —íntegramente inembargable
según la escala recibida—, quedan 1.134 € inembargables y 2.266 € embargables. -/
example :
    Recaudacion.inembargableEnCuenta (euros 3400) (some (euros 1134)) 0 (fun _ => 0) = euros 1134 ∧
      euros 3400 - Recaudacion.inembargableEnCuenta (euros 3400) (some (euros 1134)) 0
        (fun _ => 0) = euros 2266 := by
  decide

/-- [LGT 171.3] La parte inembargable de la cuenta nunca excede del saldo existente, por alto que sea el
importe de referencia del sueldo. -/
example :
    Recaudacion.inembargableEnCuenta (euros 500) (some (euros 1134)) 0 (fun _ => 0) = euros 500 := by
  decide

/-- [LGT 171.3] Manda el ingreso del mes en que se practica el embargo; sin ingreso en ese mes, el del mes
anterior. -/
example :
    Recaudacion.importeDeReferencia (some (euros 2000)) (euros 1500) = euros 2000 ∧
      Recaudacion.importeDeReferencia none (euros 1500) = euros 1500 := by
  decide

/-- [LGT 171.3] El embargo de un sueldo no excede nunca de su importe, aunque la escala legal permita más. -/
example :
    Recaudacion.embargableDeSueldo (euros 2000) (fun _ => euros 2500) = euros 2000 ∧
      Recaudacion.embargableDeSueldo (euros 2000) (fun _ => euros 900) = euros 900 := by
  decide

/-- [LGT 177 terdecies.1] Un litigio comunicado que puede afectar al crédito suspende la recaudación, y la
voluntad de ejecutar del Estado requirente levanta la suspensión. -/
example :
    Recaudacion.suspendePorLitigio {} = true ∧
      Recaudacion.suspendePorLitigio { manifiestaSuVoluntadDeEjecutar := true } = false := by
  decide

/-- [LGT 177 terdecies.3] El procedimiento amistoso iniciado suspende la recaudación, salvo que la normativa
de asistencia mutua establezca otra cosa o haya indicios racionales de frustración del cobro. -/
example :
    Recaudacion.suspendePorProcedimientoAmistoso
        { procedimientoAmistosoIniciado := true } = true ∧
      Recaudacion.suspendePorProcedimientoAmistoso
        { procedimientoAmistosoIniciado := true, normativaAsistenciaMutuaEstableceOtraCosa := true } =
        false ∧
      Recaudacion.suspendePorProcedimientoAmistoso
        { procedimientoAmistosoIniciado := true, indiciosDeFrustracionDelCobro := true } = false := by
  decide

/-- [LGT 177 terdecies.3] Sin procedimiento amistoso iniciado —o si su resultado no puede afectar al
crédito— no hay suspensión. -/
example :
    Recaudacion.suspendePorProcedimientoAmistoso {} = false ∧
      Recaudacion.suspendePorProcedimientoAmistoso
        { procedimientoAmistosoIniciado := true, puedeAfectarAlCredito := false } = false := by
  decide

/-- [LGT 172.2] La adjudicación a la Hacienda Pública no rebasa el 75 % del tipo inicial ni el débito
perseguido: sobre un tipo de 1.000 € y un débito de 700 € da 700 €. -/
example :
    Recaudacion.importeDeLaAdjudicacion (euros 700) (euros 1000) = euros 700 ∧
      Recaudacion.importeDeLaAdjudicacion (euros 900) (euros 1000) = euros 750 := by
  decide

/-- [LGT 161.4] Propiedad de seguridad: sin período ejecutivo, las cargas exigibles son exactamente los
intereses de demora ya devengados, sean cuales sean los recargos y las costas. -/
theorem sinPeriodoEjecutivoSoloIntereses (c : Recaudacion.CargasEjecutivas) :
    Recaudacion.cargasExigibles false c = c.interesesDeDemora := by
  unfold Recaudacion.cargasExigibles
  rw [ite_eq_right (by decide), Nat.add_zero]

/-- [LGT 171.3] Propiedad de seguridad: la parte inembargable del saldo de la cuenta nunca supera el saldo. -/
theorem loInembargableNoExcedeDelSaldo (saldo : Centimos) (ingresoDelMesDelEmbargo : Option Centimos)
    (ingresoDelMesAnterior : Centimos) (limiteLEC : Centimos → Centimos) :
    Recaudacion.inembargableEnCuenta saldo ingresoDelMesDelEmbargo ingresoDelMesAnterior limiteLEC ≤
      saldo :=
  Recaudacion.lo_inembargable_de_la_cuenta_no_excede_del_saldo saldo ingresoDelMesDelEmbargo
    ingresoDelMesAnterior limiteLEC

/-! ## 10. Sanciones: principios y cuantificación (arts. 178 a 189) -/

/-- [LGT 188.1.b)] La conformidad reduce la sanción un 30 %: 100 € de sanción quedan en 70 €. -/
example :
    SancionesPrincipiosYCuantificacion.Reduccion1881 (euros 100) .conformidad = euros 30 ∧
      SancionesPrincipiosYCuantificacion.SancionTras1881 (euros 100) .conformidad = euros 70 := by
  decide

/-- [LGT 188.1.a)] El acta con acuerdo reduce un 65 %: 100 € quedan en 35 €, y las dos vías del apartado 1
no se acumulan. -/
example :
    SancionesPrincipiosYCuantificacion.SancionTras1881 (euros 100) .actaConAcuerdo = euros 35 ∧
      SancionesPrincipiosYCuantificacion.SancionTras1881 (euros 100) .actaConAcuerdo ≠
        SancionesPrincipiosYCuantificacion.SancionTras1881 (euros 100) .conformidad := by
  decide

/-- [LGT 188.1] [LGT 188.3] La cadena completa de la conformidad: 100 € menos el 30 % dejan 70 €, y el 40 %
de esos 70 son 28 €, de modo que se ingresan 42 €. -/
example :
    SancionesPrincipiosYCuantificacion.Reduccion1883 (euros 100) .conformidad true true = euros 28 ∧
      SancionesPrincipiosYCuantificacion.SancionAIngresar188 (euros 100) .conformidad true true =
        euros 42 := by
  decide

/-- [LGT 188.3] Sin ingreso total en plazo o con recurso no hay 40 %: la sanción se queda en los 70 € de la
conformidad. -/
example :
    SancionesPrincipiosYCuantificacion.SancionAIngresar188 (euros 100) .conformidad false true =
        euros 70 ∧
      SancionesPrincipiosYCuantificacion.SancionAIngresar188 (euros 100) .conformidad true false =
        euros 70 := by
  decide

/-- [LGT 188.3] En el acta con acuerdo el 40 % no se aplica: los 100 € se quedan en los 35 € del 65 %. -/
example :
    SancionesPrincipiosYCuantificacion.Reduccion1883 (euros 100) .actaConAcuerdo true true = 0 ∧
      SancionesPrincipiosYCuantificacion.SancionAIngresar188 (euros 100) .actaConAcuerdo true true =
        euros 35 := by
  decide

/-- [LGT 188.1] [LGT 188.3] Las sanciones del art. 198 no llevan el 30 % del apartado 1, solo el 40 % del
apartado 3: 100 € de multa se quedan en 60 €. -/
example :
    ¬ SancionesPrincipiosYCuantificacion.Aplicable1881 198 ∧
      SancionesPrincipiosYCuantificacion.Reduccion1881 (euros 100) .sinReduccion1881 = 0 ∧
        SancionesPrincipiosYCuantificacion.SancionAIngresar188 (euros 100) .sinReduccion1881 true true =
          euros 60 := by
  decide

/-- [LGT 188.2.b] [LGT 188.3.b] Recurrir la regularización hace perder el 30 % y el 40 %: la sanción vuelve
a los 100 €. -/
example :
    SancionesPrincipiosYCuantificacion.ImporteFinal188 (euros 100)
      { via := .conformidad, recursoOReclamacionContraLaRegularizacion := true } = euros 100 := by
  decide

/-- [LGT 188.3.b] Recurrir solo la sanción conserva el 30 % y pierde únicamente el 40 %: de 10.000 € se
ingresan 7.000 €. -/
example :
    SancionesPrincipiosYCuantificacion.ImporteFinal188 (euros 10000)
      { via := .conformidad, recursoOReclamacionContraLaSancion := true } = euros 7000 := by
  decide

/-- [LGT 187.1.b] Frontera inferior: un perjuicio del 10 % exacto no suma nada y el 10 % superado en un
céntimo ya suma diez puntos. -/
example :
    SancionesPrincipiosYCuantificacion.puntosPerjuicio (euros 100) (euros 1000) = 0 ∧
      SancionesPrincipiosYCuantificacion.puntosPerjuicio (euros 100 + 1) (euros 1000) = 10 := by
  decide

/-- [LGT 187.1.b] El 25 % exacto se queda en diez puntos y el 25 % superado salta a quince. -/
example :
    SancionesPrincipiosYCuantificacion.puntosPerjuicio (euros 250) (euros 1000) = 10 ∧
      SancionesPrincipiosYCuantificacion.puntosPerjuicio (euros 250 + 1) (euros 1000) = 15 := by
  decide

/-- [LGT 187.1.b] El 50 % exacto se queda en los quince puntos del tramo «superior al 25 % e inferior o
igual al 50 %». -/
example : SancionesPrincipiosYCuantificacion.puntosPerjuicio (euros 500) (euros 1000) = 15 := by
  decide

/-- [LGT 187.1.b] El 75 % exacto se queda en veinte puntos y el 75 % superado en veinticinco. -/
example :
    SancionesPrincipiosYCuantificacion.puntosPerjuicio (euros 750) (euros 1000) = 20 ∧
      SancionesPrincipiosYCuantificacion.puntosPerjuicio (euros 751) (euros 1000) = 25 := by
  decide

/-- [LGT 187.1.a] Comisión repetida: una sanción firme del 1 de marzo de 2020 alcanza a la infracción
cometida el mismo día de 2024 (el cuarto año está dentro) y ya no a la del día siguiente. -/
example :
    SancionesPrincipiosYCuantificacion.RepiteInfraccion187
        { firme := true, fechaResolucion := ⟨2020, 3, 1⟩ } ⟨2024, 3, 1⟩ ∧
      ¬ SancionesPrincipiosYCuantificacion.RepiteInfraccion187
        { firme := true, fechaResolucion := ⟨2020, 3, 1⟩ } ⟨2024, 3, 2⟩ := by
  decide

/-- [LGT 187.1.a] Los puntos de la comisión repetida son 5, 15 y 25 según la calificación anterior. -/
example :
    SancionesPrincipiosYCuantificacion.puntosRepeticion187
        { firme := true, fechaResolucion := ⟨2023, 3, 1⟩, calificacion := .leve } ⟨2024, 3, 1⟩ = 5 ∧
      SancionesPrincipiosYCuantificacion.puntosRepeticion187
        { firme := true, fechaResolucion := ⟨2023, 3, 1⟩, calificacion := .grave } ⟨2024, 3, 1⟩ = 15 ∧
        SancionesPrincipiosYCuantificacion.puntosRepeticion187
          { firme := true, fechaResolucion := ⟨2023, 3, 1⟩, calificacion := .muyGrave }
          ⟨2024, 3, 1⟩ = 25 := by
  decide

/-- [LGT 189.2] El último día del cuarto aniversario la sanción todavía se puede imponer; al día siguiente
ya ha prescrito. -/
example :
    ¬ SancionesPrincipiosYCuantificacion.Prescrita189 ⟨2020, 1, 1⟩ [] ⟨2024, 1, 1⟩ ∧
      SancionesPrincipiosYCuantificacion.Prescrita189 ⟨2020, 1, 1⟩ [] ⟨2024, 1, 2⟩ := by
  decide

/-- [LGT 189.3.a] Una acción de la Administración con conocimiento formal en 2022 reinicia el plazo: en
2024 no ha prescrito. -/
example :
    ¬ SancionesPrincipiosYCuantificacion.Prescrita189 ⟨2020, 1, 1⟩
        [⟨⟨2022, 6, 1⟩, .accionAdministrativaConConocimientoFormal⟩] ⟨2024, 1, 1⟩ := by
  decide

/-- [LGT 188.4] No hace falta recurso independiente contra el acto que exige la reducción si se recurrió
antes la sanción reducida, y la cuantía de ese recurso es la sanción total. -/
example :
    ¬ SancionesPrincipiosYCuantificacion.RequiereRecursoIndependiente1884 true ∧
      SancionesPrincipiosYCuantificacion.RequiereRecursoIndependiente1884 false ∧
        SancionesPrincipiosYCuantificacion.CuantiaDelRecurso1884 (euros 10000) = euros 10000 := by
  decide

/-- [LGT 187.1.b] Propiedad de seguridad: ningún perjuicio económico puede sumar más de veinticinco puntos. -/
theorem elPerjuicioNoSumaMasDeVeinticincoPuntos (base debia : Centimos) :
    SancionesPrincipiosYCuantificacion.puntosPerjuicio base debia ≤ 25 := by
  unfold SancionesPrincipiosYCuantificacion.puntosPerjuicio
  split <;> split <;> split <;> split <;> omega

/-- [LGT 188.1] [LGT 188.3] Propiedad de seguridad: la sanción a ingresar nunca supera la sanción impuesta,
por muchas reducciones que se apliquen. -/
theorem laSancionAIngresarNoSuperaLaImpuesta (sancion : Centimos)
    (via : SancionesPrincipiosYCuantificacion.ViaReduccion188)
    (ingresoTotalEnPlazo noRecurso : Bool) :
    SancionesPrincipiosYCuantificacion.SancionAIngresar188 sancion via ingresoTotalEnPlazo noRecurso ≤
      sancion :=
  SancionesPrincipiosYCuantificacion.sancion_a_ingresar_no_excede sancion via ingresoTotalEnPlazo
    noRecurso

/-! ## 11. Sanciones: tipificación y procedimiento (arts. 191 a 212) -/

/-- [LGT 191.2] El umbral de la infracción leve son 3.000 €: con base de 3.000 € y ocultación la infracción
es leve, y con 3.001 € ya es grave. -/
example :
    SancionesTipificacionYProcedimiento.calificar191
        { base := euros 3000, ocultacion := true } = .leve ∧
      SancionesTipificacionYProcedimiento.calificar191
        { base := euros 3000 + 1, ocultacion := true } = .grave := by
  decide

/-- [LGT 191.2] Sin ocultación, la base superior a 3.000 € no basta para la calificación grave. -/
example :
    SancionesTipificacionYProcedimiento.calificar191
      { base := euros 3000 + 1, ocultacion := false } = .leve := by
  decide

/-- [LGT 191.3.c)] Las cantidades retenidas dejadas de ingresar hacen la infracción grave aunque la base no
pase de 3.000 €. -/
example :
    SancionesTipificacionYProcedimiento.calificar191
      { base := euros 1000, retencionesNoIngresadas := 1 } = .grave := by
  decide

/-- [LGT 191.4] Retenciones dejadas de ingresar del 50 % exacto de la base no superan la mitad y la
infracción no es muy grave; un céntimo más sí. -/
example :
    SancionesTipificacionYProcedimiento.calificar191
        { base := euros 1000, retencionesNoIngresadas := euros 500 } = .grave ∧
      SancionesTipificacionYProcedimiento.calificar191
        { base := euros 1000, retencionesNoIngresadas := euros 500 + 1 } = .muyGrave := by
  decide

/-- [LGT 191.2.a)] Con documentos falsos la infracción nunca es leve: es grave aunque la base sea mínima. -/
example :
    SancionesTipificacionYProcedimiento.calificar191
      { base := euros 10, documentosFalsos := true } = .grave := by
  decide

/-- [LGT 191.6] La regularización sin requerimiento previo se califica leve antes que cualquier otra regla,
salvo que la autoliquidación incluya períodos ya requeridos. -/
example :
    SancionesTipificacionYProcedimiento.calificar191
        { base := euros 100000, ocultacion := true, regularizadaSinRequerimiento := true } = .leve ∧
      SancionesTipificacionYProcedimiento.calificar191
        { base := euros 100000, ocultacion := true, regularizadaSinRequerimiento := true
          requerimientoPrevioNotificado := true } = .grave := by
  decide

/-- [LGT 191.2] [LGT 191.3] [LGT 191.4] La escala del art. 191 es la del 50 % para la leve, del 50 al 100 %
para la grave y del 100 al 150 % para la muy grave. -/
example :
    SancionesTipificacionYProcedimiento.multaProporcional .leve =
        .porcentual 5000 5000 ∧
      SancionesTipificacionYProcedimiento.multaProporcional .grave =
        .porcentual 5000 10000 ∧
        SancionesTipificacionYProcedimiento.multaProporcional .muyGrave =
          .porcentual 10000 15000 := by
  decide

/-- [LGT 191.2] Propiedad de frontera: la grave empieza donde acaba la leve (50 %) y la muy grave donde
acaba la grave (100 %), sin huecos ni solapes. -/
example :
    (SancionesTipificacionYProcedimiento.multaProporcional .grave).porcentajeMinimo =
        (SancionesTipificacionYProcedimiento.multaProporcional .leve).porcentajeMaximo ∧
      (SancionesTipificacionYProcedimiento.multaProporcional .muyGrave).porcentajeMinimo =
        (SancionesTipificacionYProcedimiento.multaProporcional .grave).porcentajeMaximo := by
  decide

/-- [LGT 191.1] No hay infracción del art. 191 si la falta de ingreso se regulariza conforme al art. 27 o
si procede la aplicación del art. 161.1.b). -/
example :
    ¬ SancionesTipificacionYProcedimiento.esInfraccion191 true false ∧
      ¬ SancionesTipificacionYProcedimiento.esInfraccion191 false true ∧
        SancionesTipificacionYProcedimiento.esInfraccion191 false false := by
  decide

/-- [LGT 209.2] El procedimiento se puede incoar a los seis meses de la notificación de la liquidación y ya
no a los siete. -/
example :
    SancionesTipificacionYProcedimiento.Cronologia.puedeIniciarse
        { mesesDesdeLaLiquidacion := 6 } = true ∧
      SancionesTipificacionYProcedimiento.Cronologia.puedeIniciarse
        { mesesDesdeLaLiquidacion := 7 } = false := by
  decide

/-- [LGT 211.2] La resolución notificada dentro del plazo más la extensión concluye en plazo; un mes más
allá, no. -/
example :
    SancionesTipificacionYProcedimiento.Cronologia.concluidoEnPlazo
        { mesesDesdeElInicio := 6 } = true ∧
      SancionesTipificacionYProcedimiento.Cronologia.concluidoEnPlazo
        { mesesDesdeElInicio := 9, mesesDeExtension := 3 } = true ∧
        SancionesTipificacionYProcedimiento.Cronologia.concluidoEnPlazo
          { mesesDesdeElInicio := 10, mesesDeExtension := 3 } = false := by
  decide

/-- [LGT 211.4] Vencido el plazo sin resolución notificada el procedimiento caduca, y la caducidad impide
iniciar un nuevo procedimiento sancionador. -/
example :
    SancionesTipificacionYProcedimiento.Cronologia.caduca
        { mesesDesdeElInicio := 7 } = true ∧
      SancionesTipificacionYProcedimiento.permiteNuevoProcedimientoSancionador true = false ∧
        SancionesTipificacionYProcedimiento.permiteNuevoProcedimientoSancionador false = true := by
  decide

/-- [LGT 212.3] La interposición en tiempo y forma suspende automáticamente la ejecución en período
voluntario, sin garantías y sin intereses hasta la firmeza. -/
example :
    let e := SancionesTipificacionYProcedimiento.efectosSuspension212
      { enTiempoYForma := true }
    e.suspensionAutomatica = true ∧ e.exigeGarantia = false ∧
      e.devengaInteresesHastaLaFirmeza = false := by
  decide

/-- [LGT 212.3] El recurso extemporáneo no suspende la ejecución. -/
example :
    (SancionesTipificacionYProcedimiento.efectosSuspension212
      { enTiempoYForma := false }).suspensionAutomatica = false := by
  decide

/-- [LGT 212.3, párrafo 2.º] La suspensión automática no alcanza a la deuda tributaria objeto de derivación
de responsabilidad. -/
example :
    SancionesTipificacionYProcedimiento.suspendeLaDeudaDerivada = false := by
  decide

/-- [LGT 209.1] El inicio solo es válido si es de oficio y se notifica el acuerdo. -/
example :
    SancionesTipificacionYProcedimiento.Inicio209.valido ⟨true, true⟩ ∧
      ¬ SancionesTipificacionYProcedimiento.Inicio209.valido ⟨true, false⟩ ∧
        ¬ SancionesTipificacionYProcedimiento.Inicio209.valido ⟨false, true⟩ := by
  decide

/-- [LGT 191.2] Propiedad de seguridad: la multa del art. 191 nunca baja del 50 % ni pasa del 150 % de la
base, sea cual sea la calificación. -/
theorem laMultaDel191EstaEntreElCincuentaYElCientoCincuenta (c : CalificacionInfraccion) :
    (SancionesTipificacionYProcedimiento.multaProporcional c).porcentajeMinimo ≥ 5000 ∧
      (SancionesTipificacionYProcedimiento.multaProporcional c).porcentajeMaximo ≤ 15000 := by
  cases c <;> decide

/-- [LGT 211.4] Propiedad de seguridad: un procedimiento caducado nunca permite iniciar otro sancionador. -/
theorem loCaducadoNoAbreOtroProcedimiento (c : SancionesTipificacionYProcedimiento.Cronologia)
    (h : c.caduca = true) :
    SancionesTipificacionYProcedimiento.permiteNuevoProcedimientoSancionador c.caduca = false := by
  simp [SancionesTipificacionYProcedimiento.permiteNuevoProcedimientoSancionador, h]

/-! ## 12. Revisión en vía administrativa y recurso de reposición (arts. 213 a 249) -/

/-- [LGT 219.1] La revocación exige una causa tasada: de las tres del precepto, sin ninguna no procede. -/
example :
    RevisionYReposicion.Revocacion.Procede
        { causa := some .indefensionEnLaTramitacion } ∧
      ¬ RevisionYReposicion.Revocacion.Procede {} := by
  decide

/-- [LGT 219.1] Las tres causas de revocación, ni dos ni cuatro. -/
example : RevisionYReposicion.causasDeRevocacion.length = 3 := rfl

/-- [LGT 213.2] [LGT 219] Sobre un acto ya resuelto en vía económico-administrativa no cabe revocación: la
resolución económica cierra esa puerta. -/
example :
    ¬ RevisionYReposicion.Revocacion.Procede
      { acto := { resueltoEnViaEconomica := true }, causa := some .infringeManifiestamenteLaLey } := by
  decide

/-- [LGT 219.1, párrafo 2.º] La revocación no puede constituir dispensa o exención no permitida, ni ser
contraria a la igualdad, al interés público o al ordenamiento jurídico. -/
example :
    ¬ RevisionYReposicion.Revocacion.Procede
        { causa := some .circunstanciasSobrevenidas, constituyeDispensaOExencionNoPermitida := true } ∧
      ¬ RevisionYReposicion.Revocacion.Procede
        { causa := some .circunstanciasSobrevenidas, contrariaAlPrincipioDeIgualdad := true } ∧
        ¬ RevisionYReposicion.Revocacion.Procede
          { causa := some .circunstanciasSobrevenidas, contrariaAlInteresPublico := true } ∧
          ¬ RevisionYReposicion.Revocacion.Procede
            { causa := some .circunstanciasSobrevenidas, contrariaAlOrdenamientoJuridico := true } := by
  decide

/-- [LGT 219.1] La revocación ha de acordarse en beneficio de los interesados: si no, no procede. -/
example :
    ¬ RevisionYReposicion.Revocacion.Procede
      { causa := some .infringeManifiestamenteLaLey, enBeneficioDeLosInteresados := false } := by
  decide

/-- [LGT 219.3] La revocación exige órgano distinto del que dictó el acto, informe de asesoramiento
jurídico y audiencia a los interesados. -/
example :
    ¬ RevisionYReposicion.Revocacion.Procede
        { causa := some .infringeManifiestamenteLaLey, organoDistintoDelQueDictoElActo := false } ∧
      ¬ RevisionYReposicion.Revocacion.Procede
        { causa := some .infringeManifiestamenteLaLey, informeDeAsesoramientoJuridico := false } ∧
        ¬ RevisionYReposicion.Revocacion.Procede
          { causa := some .infringeManifiestamenteLaLey, audienciaALosInteresados := false } := by
  decide

/-- [LGT 219.4] La resolución de la revocación se notifica en los seis meses siguientes a su iniciación. -/
example :
    RevisionYReposicion.Revocacion.NotificadaEnPlazo
        { causa := some .infringeManifiestamenteLaLey, mesesHastaLaResolucion := 6 } ∧
      ¬ RevisionYReposicion.Revocacion.NotificadaEnPlazo
        { causa := some .infringeManifiestamenteLaLey, mesesHastaLaResolucion := 7 } := by
  decide

/-- [LGT 219] La revocación se inicia siempre de oficio y su caducidad no produce silencio. -/
example :
    RevisionYReposicion.iniciacionRevocacion = .deOficio ∧
      RevisionYReposicion.EfectoRevocacion = .caducidad := by
  decide

/-- [LGT 222.1] El recurso de reposición es potestativo: sin interponerlo se acude directamente a la vía
económico-administrativa. -/
example : RevisionYReposicion.ViasDisponibles.PuedePromoverseReclamacion {} := by decide

/-- [LGT 222.2] Interpuesta la reposición, la reclamación espera a que se resuelva expresamente o a que
pueda tenerse por desestimada por silencio. -/
example :
    ¬ RevisionYReposicion.ViasDisponibles.PuedePromoverseReclamacion
        { reposicionInterpuesta := true } ∧
      RevisionYReposicion.ViasDisponibles.PuedePromoverseReclamacion
        { reposicionInterpuesta := true, reposicionResueltaExpresamente := true } ∧
        RevisionYReposicion.ViasDisponibles.PuedePromoverseReclamacion
          { reposicionInterpuesta := true, silencioDesestimatorio := true } := by
  decide

/-- [LGT 222.2, párrafo 3.º] El reparto por concurrencia solo opera si las dos presentaciones se hicieron
dentro del plazo para recurrir: fuera de plazo no hay concurrencia. -/
example :
    RevisionYReposicion.Presentaciones.ConcurrenciaEnPlazo
        { reposicion := some ⟨2026, 1, 20⟩, reclamacion := some ⟨2026, 2, 10⟩ } ∧
      ¬ RevisionYReposicion.Presentaciones.ConcurrenciaEnPlazo
        { reposicion := some ⟨2026, 1, 20⟩, reclamacion := some ⟨2026, 2, 10⟩
          reclamacionEnPlazo := false } ∧
        ¬ RevisionYReposicion.Presentaciones.ConcurrenciaEnPlazo
          { reposicion := some ⟨2026, 1, 20⟩ } := by
  decide

/-- [LGT 224.1] [LGT 224.2] La suspensión es automática con garantía tasada que cubra el importe del acto,
los intereses y los recargos, o cuando la impugnación afecta a una sanción. -/
example :
    RevisionYReposicion.Suspension.EsAutomatica
        { garantia := some .depositoDeDineroOValoresPublicos, importeDelActo := euros 1000
          importeGarantizado := euros 1000 } ∧
      RevisionYReposicion.Suspension.EsAutomatica { esSancion := true } ∧
        ¬ RevisionYReposicion.Suspension.EsAutomatica {} := by
  decide

/-- [LGT 224.1] La garantía ha de cubrir también los intereses de la suspensión y los recargos de la
ejecución: 1.000 € de acto con 100 € de intereses no quedan cubiertos por 1.000 €. -/
example :
    RevisionYReposicion.Suspension.importeAGarantizar
        { importeDelActo := euros 1000, interesesDeDemoraDeLaSuspension := euros 100 } =
        euros 1100 ∧
      ¬ RevisionYReposicion.Suspension.EsAutomatica
        { garantia := some .depositoDeDineroOValoresPublicos, importeDelActo := euros 1000
          interesesDeDemoraDeLaSuspension := euros 100, importeGarantizado := euros 1000 } := by
  decide

/-- [LGT 224.3] La suspensión por error aritmético, material o de hecho es potestativa: procede solo si la
Administración aprecia el error, de modo que puede denegarse. -/
example :
    RevisionYReposicion.Suspension.ProcedeSinGarantia
        { posibleErrorAritmeticoMaterialODeHecho := true, apreciadoPorAdministracion := true } ∧
      ¬ RevisionYReposicion.Suspension.ProcedeSinGarantia
        { posibleErrorAritmeticoMaterialODeHecho := true, apreciadoPorAdministracion := false } := by
  decide

/-- [LGT 224.3] El error por sí solo no suspende ni convierte la suspensión en automática. -/
example :
    ¬ RevisionYReposicion.Suspension.ProcedeSinGarantia
        { posibleErrorAritmeticoMaterialODeHecho := true } ∧
      ¬ RevisionYReposicion.Suspension.EsAutomatica
        { posibleErrorAritmeticoMaterialODeHecho := true, apreciadoPorAdministracion := true } := by
  decide

/-- [LGT 225.4] El plazo máximo para notificar la resolución del recurso es de un mes, ampliable por los
períodos excluidos, que no pueden exceder de dos meses. -/
example :
    RevisionYReposicion.plazoMaximoConExclusiones 0 = 1 ∧
      RevisionYReposicion.plazoMaximoConExclusiones 2 = 3 := by
  decide

/-- [LGT 219] Propiedad de seguridad: sin causa tasada no hay revocación, por muchos requisitos
procedimentales que concurran. -/
theorem sinCausaNoHayRevocacion (r : RevisionYReposicion.Revocacion)
    (h : r.causa = none) : ¬ r.Procede := by
  unfold RevisionYReposicion.Revocacion.Procede
  rw [h]
  simp

/-- [LGT 224.3] Propiedad de seguridad: la suspensión por error nunca es automática; su concesión queda
siempre en manos de la Administración. -/
theorem laSuspensionPorErrorNuncaEsAutomatica :
    ¬ RevisionYReposicion.Suspension.EsAutomatica
      { posibleErrorAritmeticoMaterialODeHecho := true, apreciadoPorAdministracion := true } := by
  decide

/-! ## 13. Revisión económico-administrativa (arts. 226 a 249) -/

/-- [LGT 229.5] El domicilio fiscal fuera de España atrae la reclamación al TEAC cuando se reclama contra
una actuación de un particular. -/
example :
    EconomicoAdministrativa.organoCompetente
        { autor := .organoPerifericoDeLaAGE, esActuacionDeParticular := true
          domicilioFueraDeEspana := true } = .teac := by
  decide

/-- [LGT 229.5] Pero no cuando el acto es de un órgano administrativo: el domicilio fuera de España no
desplaza la competencia y conoce el tribunal regional. -/
example :
    EconomicoAdministrativa.organoCompetente
        { autor := .organoPerifericoDeLaAGE, esActuacionDeParticular := false
          domicilioFueraDeEspana := true } = .tear := by
  decide

/-- [LGT 229.1.a)] Los actos de los órganos centrales los resuelve el TEAC en única instancia, sea cual
sea la cuantía. -/
example :
    EconomicoAdministrativa.organoCompetente
        { autor := .organoCentralMinisterial, cuantia := euros 1 } = .teac ∧
      EconomicoAdministrativa.instanciaCompetente
        { autor := .organoCentralMinisterial, cuantia := euros 1 } = .unica := by
  decide

/-- [LGT 229.2.a)] La cuantía igual al umbral reglamentario se resuelve en única instancia: el texto dice
«igual o inferior». -/
example :
    EconomicoAdministrativa.instanciaCompetente
        { autor := .organoPerifericoDeLaAGE, cuantia := euros 6000
          umbralReglamentario := euros 6000 } = .unica ∧
      EconomicoAdministrativa.instanciaCompetente
        { autor := .organoPerifericoDeLaAGE, cuantia := euros 6000 + 1
          umbralReglamentario := euros 6000 } = .primera := by
  decide

/-- [LGT 229.1.c)] La resolución de primera instancia de un tribunal territorial sube al TEAC en alzada
ordinaria; la de única instancia no. -/
example :
    EconomicoAdministrativa.conoceTEACEnSegundaInstancia .tear .primera ∧
      ¬ EconomicoAdministrativa.conoceTEACEnSegundaInstancia .tear .unica := by
  decide

/-- [LGT 233.11] La suspensión se mantiene en el contencioso si se comunica en plazo, se interpone el
recurso, se solicita la suspensión y la garantía conserva su vigencia. -/
example :
    EconomicoAdministrativa.MantenimientoEnElContencioso.procede
      { comunicaEnElPlazoDeInterposicion := true, haInterpuestoElRecurso := true
        haSolicitadoLaSuspension := true, laGarantiaConservaVigencia := true } := by
  decide

/-- [LGT 233.11] Sin comunicar la interposición en plazo no hay mantenimiento, ni siquiera en las
sanciones; y si la garantía pierde vigencia y no es sanción, tampoco. -/
example :
    ¬ EconomicoAdministrativa.MantenimientoEnElContencioso.procede
        { comunicaEnElPlazoDeInterposicion := false, haInterpuestoElRecurso := true
          haSolicitadoLaSuspension := true, esSancion := true } ∧
      ¬ EconomicoAdministrativa.MantenimientoEnElContencioso.procede
        { comunicaEnElPlazoDeInterposicion := true, haInterpuestoElRecurso := true
          haSolicitadoLaSuspension := true, laGarantiaConservaVigencia := false } := by
  decide

/-- [LGT 233.11] En las sanciones la suspensión se mantiene sin necesidad de garantía. -/
example :
    EconomicoAdministrativa.MantenimientoEnElContencioso.procede
      { comunicaEnElPlazoDeInterposicion := true, haInterpuestoElRecurso := true
        haSolicitadoLaSuspension := true, esSancion := true } := by
  decide

/-- [LGT 240.2] Transcurrido un año desde la iniciación sin notificación expresa y con suspensión
acordada, cesa el devengo del interés de demora; el día del año cumplido todavía no cesa. -/
example :
    EconomicoAdministrativa.cesaElDevengoDeIntereses true false 361 := by
  decide

/-- [LGT 240.2] Sin suspensión acordada el interés no cesa nunca. -/
example :
    ¬ EconomicoAdministrativa.cesaElDevengoDeIntereses false false 361 ∧
      ¬ EconomicoAdministrativa.cesaElDevengoDeIntereses true false 360 := by
  decide

/-- [LGT 242.1] Solo los órganos de la Administración están legitimados para el recurso extraordinario de
alzada para la unificación de criterio: el interesado no. -/
example :
    EconomicoAdministrativa.RecurrenteDeLaUnificacion.directorGeneralDelMinisterio.legitimado ∧
      EconomicoAdministrativa.RecurrenteDeLaUnificacion.directorDeDepartamentoDeLaAgencia.legitimado ∧
        ¬ EconomicoAdministrativa.RecurrenteDeLaUnificacion.interesado.legitimado := by
  decide

/-- [LGT 242.1] La resolución autonómica dictada en única instancia se combate por la unificación de
criterio; la dictada en primera instancia es susceptible de alzada ordinaria y se combate por esa vía. -/
example :
    EconomicoAdministrativa.UnificacionDeCriterio.procede
        { origen := .organoDeComunidadOCiudad, instancia := .unica
          susceptibleDeAlzadaOrdinaria := true, gravementeDanosaYErronea := true } ∧
      ¬ EconomicoAdministrativa.UnificacionDeCriterio.procede
        { origen := .organoDeComunidadOCiudad, instancia := .primera
          susceptibleDeAlzadaOrdinaria := true, gravementeDanosaYErronea := true } := by
  decide

/-- [LGT 242.1] El recurso exige que la resolución sea gravemente dañosa y errónea o que aplique
criterios distintos. -/
example :
    ¬ EconomicoAdministrativa.UnificacionDeCriterio.procede {} ∧
      EconomicoAdministrativa.UnificacionDeCriterio.procede
        { aplicaCriteriosDistintos := true } := by
  decide

/-- [LGT 244.1.b)] [LGT 244.1.c)] Las causas de las letras b) y c) del recurso extraordinario de revisión
exigen sentencia judicial firme que declare la falsedad de los documentos o la conducta punible. -/
example :
    ¬ EconomicoAdministrativa.Revision.procede
        { causa := .documentosOTestimoniosDeclaradosFalsos, sentenciaJudicialFirme := false } ∧
      EconomicoAdministrativa.Revision.procede
        { causa := .documentosOTestimoniosDeclaradosFalsos, sentenciaJudicialFirme := true } ∧
        ¬ EconomicoAdministrativa.Revision.procede
          { causa := .prevaricacionCohechoViolenciaOMaquinacion, sentenciaJudicialFirme := false } := by
  decide

/-- [LGT 244.1.a)] La causa de la letra a) —documentos esenciales posteriores— no exige sentencia firme,
pero sí que el recurso se dirija contra un acto firme. -/
example :
    EconomicoAdministrativa.Revision.procede
        { causa := .documentosEsencialesPosterioresODeImposibleAportacion
          sentenciaJudicialFirme := false } ∧
      ¬ EconomicoAdministrativa.Revision.procede
        { causa := .documentosEsencialesPosterioresODeImposibleAportacion, actoFirme := false } := by
  decide

/-- [LGT 244.3] Alegar circunstancias distintas de las tres tasadas determina la inadmisibilidad. -/
example :
    EconomicoAdministrativa.Revision.inadmisible { alegaCircunstanciaDistinta := true } := by
  decide

/-- [LGT 247.2] El procedimiento abreviado se resuelve en el plazo máximo de seis meses. -/
example :
    EconomicoAdministrativa.plazoDeResolucionDelAbreviado =
      EconomicoAdministrativa.Plazo.meses 6 := rfl

/-- [LGT 247.3] Seis meses sin notificar y con suspensión acordada: cesa el devengo de intereses en el
abreviado. -/
example :
    EconomicoAdministrativa.cesaElDevengoDeInteresesEnElAbreviado true false 181 ∧
      ¬ EconomicoAdministrativa.cesaElDevengoDeInteresesEnElAbreviado false false 181 := by
  decide

/-- [LGT 245.1] La cuantía igual al umbral no es «inferior» y va por el procedimiento general, aunque se
resuelva en única instancia por el art. 229.2.a). -/
example :
    ¬ EconomicoAdministrativa.procedeElAbreviado (euros 6000) (euros 6000) ∧
      EconomicoAdministrativa.procedeElAbreviado (euros 6000 - 1) (euros 6000) := by
  decide

/-- [LGT 248] Contra las resoluciones del abreviado solo queda excluida la alzada ordinaria; los demás
recursos proceden. -/
example :
    EconomicoAdministrativa.recursoProcedenteTrasElAbreviado .alzadaOrdinaria = false ∧
      EconomicoAdministrativa.recursoProcedenteTrasElAbreviado .extraordinarioDeRevision = true := by
  decide

/-- [LGT 249] La resolución de única instancia, la de segunda y la del abreviado ponen fin a la vía
económico-administrativa y abren el contencioso. -/
example :
    EconomicoAdministrativa.poneFinALaViaEconomicoAdministrativa .unica false ∧
      EconomicoAdministrativa.poneFinALaViaEconomicoAdministrativa .primera true ∧
        ¬ EconomicoAdministrativa.poneFinALaViaEconomicoAdministrativa .primera false := by
  decide

/-- [LGT 229.7] Propiedad de seguridad: el tribunal territorial nunca es el TEAC. -/
theorem elTribunalTerritorialNoEsElTeac (k : EconomicoAdministrativa.Competencia) :
    EconomicoAdministrativa.tribunalTerritorial k ≠ .teac := by
  unfold EconomicoAdministrativa.tribunalTerritorial
  split <;> simp

/-- [LGT 240.2] Propiedad de seguridad: sin suspensión acordada no cesa nunca el devengo de intereses, por
largo que sea el retraso del tribunal. -/
theorem sinSuspensionNoCesaElDevengo (notificada : Bool) (dias diasPorMes : Nat) :
    ¬ EconomicoAdministrativa.cesaElDevengoDeIntereses false notificada dias diasPorMes := by
  unfold EconomicoAdministrativa.cesaElDevengoDeIntereses
  simp

/-! ## 14. Delito fiscal y ayudas de Estado (arts. 250 a 271) -/

/-- [LGT 254.1] La liquidación vinculada a delito no admite recurso ni reclamación en vía administrativa, y
sí la de los elementos no vinculados. -/
example :
    DelitoFiscalYAyudasEstado.admiteRecursoEnViaAdministrativa .vinculadaADelito = false ∧
      DelitoFiscalYAyudasEstado.admiteRecursoEnViaAdministrativa .noVinculada = true := by
  decide

/-- [LGT 254.1] [LGT 254.2] Los regímenes de tramitación y revisión de las dos liquidaciones son
opuestos: título VI sin recurso frente al procedimiento ordinario con título V. -/
example :
    DelitoFiscalYAyudasEstado.revisionDe .vinculadaADelito =
        .sinRecursoNiReclamacionEnViaAdministrativa ∧
      DelitoFiscalYAyudasEstado.revisionDe .noVinculada = .tituloV := by
  decide

/-- [LGT 255] El proceso penal no paraliza por sí solo la recaudación: la única causa de paralización es
la suspensión acordada por el Juez. -/
example :
    ¬ (⟨true, false, false⟩ : DelitoFiscalYAyudasEstado.Recaudacion255).paralizada ∧
      (⟨true, true, false⟩ : DelitoFiscalYAyudasEstado.Recaudacion255).paralizada := by
  decide

/-- [LGT 255] El periodo voluntario solo se abre una vez consta admitida la denuncia o querella. -/
example :
    (⟨true, false, false⟩ : DelitoFiscalYAyudasEstado.Recaudacion255).periodoVoluntarioAbierto = false ∧
      (⟨true, false, true⟩ : DelitoFiscalYAyudasEstado.Recaudacion255).periodoVoluntarioAbierto = true := by
  decide

/-- [LGT 255] Propiedad de seguridad: con el proceso penal abierto y sin suspensión judicial, la
recaudación nunca está paralizada. -/
example :
    ¬ ({ procedimientoPenalAbierto := true } : DelitoFiscalYAyudasEstado.Recaudacion255).paralizada := by
  decide

/-- [LGT 257.2.a] Cuota penal idéntica a la liquidada: no se modifica la liquidación; cuota distinta:
procede la modificación. -/
example :
    (DelitoFiscalYAyudasEstado.ResolucionJudicialPenal.mk true (euros 1000) (euros 1000) true
        false).ajuste = .sinModificacion ∧
      (DelitoFiscalYAyudasEstado.ResolucionJudicialPenal.mk true (euros 900) (euros 1000) true
          false).ajuste = .modificacion := by
  decide

/-- [LGT 257.2.b] La anulación con devolución exige resolución firme: sin firmeza el ajuste queda pendiente
y la liquidación administrativa sigue siendo la exigible. -/
example :
    (DelitoFiscalYAyudasEstado.ResolucionJudicialPenal.mk false 0 (euros 1000) true
        true).ajuste = .anulacionConDevolucion ∧
      (DelitoFiscalYAyudasEstado.ResolucionJudicialPenal.mk false 0 (euros 1000) false
          true).ajuste = .pendienteDeResolucionFirme := by
  decide

/-- [LGT 257.2.c] La retroacción también exige resolución firme: sin ella la liquidación no se retrotrae. -/
example :
    (DelitoFiscalYAyudasEstado.ResolucionJudicialPenal.mk false 0 (euros 1000) true
        false).ajuste = .retroaccionAlMomentoAnteriorALaPropuesta ∧
      (DelitoFiscalYAyudasEstado.ResolucionJudicialPenal.mk false 0 (euros 1000) false
          false).ajuste = .pendienteDeResolucionFirme := by
  decide

/-- [LGT 257.2.c] La retroacción sujeta la nueva liquidación al título V de la ley. -/
example : DelitoFiscalYAyudasEstado.revisionTrasRetroaccion2572c = .tituloV := rfl

/-- [LGT 257.2.b] Sin resolución firme no hay devolución, aunque se aprecie la inexistencia de la
obligación tributaria. -/
example :
    (DelitoFiscalYAyudasEstado.ResolucionJudicialPenal.mk false 0 (euros 1000) false
        true).procedeDevolucion = false := by
  decide

/-- [LGT 262.1] La recuperación de ayudas de Estado prescribe a los diez años: a los nueve no ha prescrito
y a los diez sí. -/
example :
    ¬ (⟨9, 0, 0, false⟩ : DelitoFiscalYAyudasEstado.CursoPrescripcion262).prescrito {} ∧
      (⟨10, 0, 0, false⟩ : DelitoFiscalYAyudasEstado.CursoPrescripcion262).prescrito {} := by
  decide

/-- [LGT 262.1] El plazo de las ayudas de Estado es de diez años, más del doble que los cuatro del régimen
general. -/
example : DelitoFiscalYAyudasEstado.plazoPrescripcion262 = 10 := rfl

/-- [LGT 262.4] Los años de suspensión ante el Tribunal de Justicia de la Unión Europea amplían el plazo:
con un año suspendido, a los nueve años todavía no ha prescrito. -/
example :
    ¬ (⟨9, 0, 1, false⟩ : DelitoFiscalYAyudasEstado.CursoPrescripcion262).prescrito {} ∧
      (⟨11, 0, 1, false⟩ : DelitoFiscalYAyudasEstado.CursoPrescripcion262).prescrito {} := by
  decide

/-- [LGT 262.3] La interrupción impide tener por transcurrido el plazo, por muchos años que hayan pasado. -/
example :
    ¬ (⟨15, 0, 0, true⟩ : DelitoFiscalYAyudasEstado.CursoPrescripcion262).prescrito {} := by
  decide

/-- [LGT 262.2] Con la otra lectura del `dies a quo` manda la notificación de la decisión de recuperación:
once años desde los efectos de la ayuda no prescriben si solo han pasado dos desde la notificación. -/
example :
    (⟨11, 2, 0, false⟩ : DelitoFiscalYAyudasEstado.CursoPrescripcion262).prescrito {} ∧
      ¬ (⟨11, 2, 0, false⟩ : DelitoFiscalYAyudasEstado.CursoPrescripcion262).prescrito
        { diesAQuoDesdeLaAplicacion := false } := by
  decide

/-- [LGT 264] Solo el depósito de dinero en la Caja General de Depósitos suspende la resolución dictada en
ejecución de la decisión de recuperación; el aval, la fianza personal y el embargo no. -/
example :
    DelitoFiscalYAyudasEstado.admiteSuspension264 .depositoDeDineroEnLaCajaGeneralDeDepositos ∧
      ¬ DelitoFiscalYAyudasEstado.admiteSuspension264 .aval ∧
        ¬ DelitoFiscalYAyudasEstado.admiteSuspension264 .fianzaPersonal ∧
          ¬ DelitoFiscalYAyudasEstado.admiteSuspension264 .embargoDeBienes := by
  decide

/-- [LGT 264] El acto de ejecución es recurrible en reposición y reclamación aunque su suspensión quede
limitada al depósito de dinero. -/
example : DelitoFiscalYAyudasEstado.admiteReposicionYReclamacion264 = true := by decide

/-- [LGT 257.2.c] Propiedad de seguridad: sin resolución firme nunca hay retroacción ni anulación. -/
theorem sinFirmezaNuncaHayRetroaccion (r : DelitoFiscalYAyudasEstado.ResolucionJudicialPenal) :
    ¬ (r.ajuste = .retroaccionAlMomentoAnteriorALaPropuesta ∧ r.firmeza = false) := by
  intro ⟨hajuste, hfirmeza⟩
  unfold DelitoFiscalYAyudasEstado.ResolucionJudicialPenal.ajuste at hajuste
  by_cases hc : r.condena = true
  · rw [ite_eq_left hc] at hajuste
    split at hajuste <;> exact absurd hajuste (by decide)
  · rw [ite_eq_right hc] at hajuste
    by_cases hi : r.inexistenciaDeLaObligacionTributaria = true
    · rw [ite_eq_left hi] at hajuste
      split at hajuste <;> exact absurd hajuste (by decide)
    · rw [ite_eq_right hi] at hajuste
      rw [hfirmeza] at hajuste
      exact absurd hajuste (by decide)

/-- [LGT 264] Propiedad de seguridad: la única garantía que suspende el acto de ejecución es el depósito en
la Caja General de Depósitos. -/
theorem soloElDepositoSuspende (g : DelitoFiscalYAyudasEstado.GarantiaSuspension264)
    (h : DelitoFiscalYAyudasEstado.admiteSuspension264 g = true) :
    g = .depositoDeDineroEnLaCajaGeneralDeDepositos :=
  DelitoFiscalYAyudasEstado.solo_el_deposito_suspende g h

end LeyEspanola.Pruebas.AdversarialesLGT
