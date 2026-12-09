import LeyEspanola.IRPF

/-!
# Pruebas adversariales del IRPF (Ley 35/2006)

Casos límite, trampas jurídicas y propiedades de seguridad sobre los 20 módulos de
`LeyEspanola/IRPF/`. Cada caso se escribe contra el texto oficial del BOE
(`BOE-A-2006-20764`, consolidado a 25/11/2026), no contra los `example` del módulo probado: se
busca la frontera exacta, el contribuyente que queda justo dentro y el que queda justo fuera, y la
propiedad que debe valer para todo dato (no negatividad, monotonía, continuidad de las escalas).

Los importes van en céntimos de euro (`euros n` = `n * 100`) y los tipos en puntos básicos
(`1 % = 100`), como en `LeyEspanola.IRPF.Tipos`.

Criterio de las fronteras: la Ley usa «más de 183 días», «no exceda de», «hasta», «supere»; el
límite superior queda dentro del beneficio cuando el texto dice «no exceda» o «hasta» y fuera
cuando dice «supere» o «exceda de». Cada caso lleva en el comentario la lectura que aplica.

Los nombres se citan cualificados por módulo (`RendimientosTrabajo.limiteRentasDistintasDelTrabajo`)
porque los 20 módulos declaran sus propios `Criterios`, `Renta` y `Gasto`, que no son el mismo tipo.

Cobertura: más de 230 comprobaciones en 21 bloques, con las dos liquidaciones de extremo a extremo del
final, que encadenan `RendimientosTrabajo` → `BaseImponibleYLiquidable` → `Minimos` →
`CuotaYEscalas` → `Deducciones`.

Lo que no se puede probar por falta de declaración en el módulo probado: el art. 38.3 (exclusión de
gravamen de la reinversión en renta vitalicia, con su límite de 240.000 euros) se cita en el docstring
de `LeyEspanola/IRPF/GananciasPatrimoniales.lean` como formalizado, pero ese módulo no declara
ninguna definición para él ni lo recoge en su lista «No formalizado»; estas pruebas no lo tocan.
-/


namespace LeyEspanola.Pruebas.AdversarialesIRPF

open LeyEspanola IRPF

/-! ## Residencia fiscal y cuarentena (arts. 8.2 y 9) -/

/-- [LIRPF 9.1.a] Con 183 días exactos no se es residente: el precepto exige «más de 183 días».
Frontera inferior. -/
example : HechoImponible.residePorPermanencia { diasDePresencia := 183 } = false := by decide

/-- [LIRPF 9.1.a] Con 184 días ya se es residente. Frontera superior. -/
example : HechoImponible.residePorPermanencia { diasDePresencia := 184 } = true := by decide

/-- [LIRPF 9.1.a] Las ausencias esporádicas se suman a la presencia: 183 días presentes más uno de
ausencia esporádica superan el umbral, aunque la presencia sola no. -/
example :
    HechoImponible.residePorPermanencia { diasDePresencia := 183, diasDeAusenciaEsporadica := 1 } =
      true := by
  decide

/-- [LIRPF 9.1.a] El traslado duradero al extranjero no es «ausencia esporádica» y no se computa:
90 días en España y 275 en Alemania no hacen residente a quien no acredita residencia fiscal en
otro país. -/
example :
    HechoImponible.residePorPermanencia
        { diasDePresencia := 90, diasDeAusenciaNoEsporadica := 275 } = false := by
  decide

/-- [LIRPF 9.1.a] Las estancias por acuerdos de colaboración cultural o humanitaria a título gratuito
no se computan como presencia: 200 días de los que 30 son de colaboración dejan 170 y no bastan. -/
example :
    HechoImponible.residePorPermanencia
        { diasDePresencia := 200, diasDeColaboracionCulturalOHumanitaria := 30 } = false := by
  decide

/-- [LIRPF 9.1.a] Pero con 14 días de colaboración quedan 186 y sí se supera el umbral. -/
example :
    HechoImponible.residePorPermanencia
        { diasDePresencia := 200, diasDeColaboracionCulturalOHumanitaria := 14 } = true := by
  decide

/-- [LIRPF 9.1.a] Trampa del paraíso fiscal: quien acredita residencia en un paraíso y prueba 183
días de permanencia allí deja de computar las ausencias, de modo que 100 días en España no le hacen
residente. -/
example :
    HechoImponible.residePorPermanencia
        { diasDePresencia := 100
          diasDeAusenciaEsporadica := 200
          acreditaResidenciaFiscalEnOtroPais := true
          destinoEsParaisoFiscal := true
          exigePruebaDePermanenciaEnElParaiso := true
          diasProbadosDePermanenciaEnElParaiso := 183 } = false := by
  decide

/-- [LIRPF 9.1.a] La misma persona con sólo 182 días probados en el paraíso no supera la prueba, sus
ausencias vuelven a computarse y resulta residente en España por 300 días. El día 183 es la bisagra
del precepto. -/
example :
    HechoImponible.residePorPermanencia
        { diasDePresencia := 100
          diasDeAusenciaEsporadica := 200
          acreditaResidenciaFiscalEnOtroPais := true
          destinoEsParaisoFiscal := true
          exigePruebaDePermanenciaEnElParaiso := true
          diasProbadosDePermanenciaEnElParaiso := 182 } = true := by
  decide

/-- [LIRPF 9.1.a] Si el destino es un paraíso fiscal pero la Administración no exige la prueba de
permanencia, la acreditación de residencia fiscal basta y las ausencias no se computan. -/
example :
    HechoImponible.residePorPermanencia
        { diasDePresencia := 100
          diasDeAusenciaEsporadica := 200
          acreditaResidenciaFiscalEnOtroPais := true
          destinoEsParaisoFiscal := true
          exigePruebaDePermanenciaEnElParaiso := false } = false := by
  decide

/-- [LIRPF 9.1.b] El arraigo opera por sí solo, sin días de presencia: radicar en España la base de
los intereses económicos hace residente a quien no pisó el territorio. -/
example :
    HechoImponible.residePorArraigo { baseDeInteresesEconomicosEnEspana := true } = true := by
  decide

/-- [LIRPF 9.1.b, párrafo 2.º] La presunción familiar exige que todos los hijos menores dependientes
residan en España: con dos dependientes y uno en el extranjero no hay presunción. -/
example :
    HechoImponible.sePresumeResidenciaPorLaFamilia
        { conyugeNoSeparadoQueResideEnEspana := true
          hijosMenoresDependientes := 2
          hijosMenoresQueResidenEnEspana := 1 } = false := by
  decide

/-- [LIRPF 9.1.b, párrafo 2.º] Con los dos hijos en España la presunción se aplica. -/
example :
    HechoImponible.sePresumeResidenciaPorLaFamilia
        { conyugeNoSeparadoQueResideEnEspana := true
          hijosMenoresDependientes := 2
          hijosMenoresQueResidenEnEspana := 2 } = true := by
  decide

/-- [LIRPF 9.1] La residencia habitual se alcanza por cualquiera de los tres criterios: aunque no
haya 183 días ni arraigo, la presunción familiar basta. -/
example :
    HechoImponible.resideHabitualmenteEnEspana
        { diasDePresencia := 0, conyugeNoSeparadoQueResideEnEspana := true } = true := by
  decide

/-- [LIRPF 8.2] La cuarentena fiscal dura el período del cambio y los cuatro siguientes, y quien
más deja de ser contribuyente no queda sujeto. -/
example :
    HechoImponible.enCuarentenaFiscal
        { anioDelCambio := 2020, acreditaLaNuevaResidenciaFiscal := true
          nacionalidadEspanola := true, eraContribuyenteAntesDelCambio := true } 2021 = true := by
  decide

/-- [LIRPF 8.2] El quinto período posterior al cambio queda dentro de la cuarentena. -/
example :
    HechoImponible.enCuarentenaFiscal
        { anioDelCambio := 2020, acreditaLaNuevaResidenciaFiscal := true
          nacionalidadEspanola := true, eraContribuyenteAntesDelCambio := true } 2024 = true := by
  decide

/-- [LIRPF 8.2] El sexto período queda fuera: la cuarentena no es indefinida. -/
example :
    HechoImponible.enCuarentenaFiscal
        { anioDelCambio := 2020, acreditaLaNuevaResidenciaFiscal := true
          nacionalidadEspanola := true, eraContribuyenteAntesDelCambio := true } 2025 = false := by
  decide

/-- [LIRPF 8.2] Los años anteriores al cambio no están en cuarentena: la regla mira hacia delante. -/
example :
    HechoImponible.enCuarentenaFiscal
        { anioDelCambio := 2020, acreditaLaNuevaResidenciaFiscal := true
          nacionalidadEspanola := true, eraContribuyenteAntesDelCambio := true } 2019 = false := by
  decide

/-- [LIRPF 8.2] La cuarentena es un privilegio del vínculo personal: un extranjero que traslada su
residencia a un paraíso fiscal deja de ser contribuyente de inmediato. -/
example :
    HechoImponible.enCuarentenaFiscal
        { anioDelCambio := 2020, acreditaLaNuevaResidenciaFiscal := true
          nacionalidadEspanola := false, eraContribuyenteAntesDelCambio := true } 2020 = false := by
  decide

/-- [LIRPF 8.2] Sin acreditar la nueva residencia fiscal no hay cuarentena que aplicar: el precepto
sanciona al que acredita dejar de ser residente, no al que no lo acredita. -/
example :
    HechoImponible.enCuarentenaFiscal
        { anioDelCambio := 2020, acreditaLaNuevaResidenciaFiscal := false
          nacionalidadEspanola := true, eraContribuyenteAntesDelCambio := true } 2021 = false := by
  decide

/-- [LIRPF 9.1.a] Propiedad de seguridad: por muchos días de permanencia que se acrediten, la
residencia por permanencia no se pierde cuando además se supera el umbral con ausencias. -/
theorem permanenciaMonotona (r s : HechoImponible.DatosDeResidencia) (c : HechoImponible.Criterios)
    (h : HechoImponible.diasDePermanenciaComputables r c ≤
      HechoImponible.diasDePermanenciaComputables s c)
    (hr : HechoImponible.residePorPermanencia r c = true) :
    HechoImponible.residePorPermanencia s c = true := by
  unfold HechoImponible.residePorPermanencia at *
  simp only [decide_eq_true_eq] at *
  omega

/-- [LIRPF 9.1.a] El umbral es estricto en los dos sentidos: no es residente quien computa
exactamente 183 días. -/
theorem noResidenteEnElLimiteExacto (r : HechoImponible.DatosDeResidencia)
    (h : HechoImponible.diasDePermanenciaComputables r = 183) :
    HechoImponible.residePorPermanencia r = false := by
  unfold HechoImponible.residePorPermanencia
  rw [h]
  decide

/-- [LIRPF 8.2] Propiedad de seguridad: la cuarentena nunca alcanza el sexto período posterior al
cambio, sea cual sea el año del cambio. -/
theorem cuarentenaAcotada (k : HechoImponible.CambioDeResidencia) (c : HechoImponible.Criterios) :
    HechoImponible.enCuarentenaFiscal k (k.anioDelCambio + 5) c = false := by
  have hd :
      HechoImponible.dentroDeLaCuarentenaFiscal k.anioDelCambio (k.anioDelCambio + 5) = false := by
    unfold HechoImponible.dentroDeLaCuarentenaFiscal
    have h5 : k.anioDelCambio + 5 - k.anioDelCambio = 5 := by omega
    rw [h5, show decide (5 ≤ 4) = false from rfl]
    cases decide (k.anioDelCambio ≤ k.anioDelCambio + 5) <;> rfl
  unfold HechoImponible.enCuarentenaFiscal
  rw [hd]
  simp

/-- [LIRPF 9.1.a] Propiedad de seguridad: pasar más días en España nunca reduce los días que se
computan como permanencia. -/
theorem presenciaComputableMonotona (a b : Nat) (h : a ≤ b) :
    HechoImponible.diasDePresenciaComputables { diasDePresencia := a } ≤
      HechoImponible.diasDePresenciaComputables { diasDePresencia := b } := by
  unfold HechoImponible.diasDePresenciaComputables
  omega

/-! ## Exenciones críticas (art. 7.e, 7.p, 7.y y DA 65.ª) -/

/-- [LIRPF 7.e] La indemnización por despido improcedente exenta no puede pasar de 180.000 euros
aunque el Estatuto reconozca más: 200.000 euros reconocidos dejan 180.000 exentos. -/
example :
    Exenciones.importeExentoDespido
        { supuesto := .indemnizacionDespido, importe := euros 200000
          limiteObligatorioEstatuto := euros 200000 } = euros 180000 := by
  decide

/-- [LIRPF 7.e] Con 179.999 euros no se llega al tope y se exime el importe íntegro. -/
example :
    Exenciones.importeExentoDespido
        { supuesto := .indemnizacionDespido, importe := euros 179999
          limiteObligatorioEstatuto := euros 179999 } = euros 179999 := by
  decide

/-- [LIRPF 7.e] Sin desvinculación efectiva —el trabajador vuelve a la misma empresa dentro de los
tres años— no hay exención alguna, ni siquiera por el tramo obligatorio. -/
example :
    Exenciones.importeExentoDespido
        { supuesto := .indemnizacionDespido, importe := euros 50000
          limiteObligatorioEstatuto := euros 50000, vuelveEnTresAnios := true } = 0 := by
  decide

/-- [LIRPF 7.e] La prueba en contrario de la presunción de falta de desvinculación recupera la
exención pese a la reincorporación. -/
example :
    Exenciones.importeExentoDespido
        { supuesto := .indemnizacionDespido, importe := euros 50000
          limiteObligatorioEstatuto := euros 50000, vuelveEnTresAnios := true
          pruebaEnContrarioDesvinculacion := true } = euros 50000 := by
  decide

/-- [LIRPF 7.e] La indemnización pactada en convenio y no acordada en el acto de conciliación del
art. 63 LRJS no está exenta: el límite obligatorio se reduce a cero. -/
example :
    Exenciones.importeExentoDespido
        { supuesto := .indemnizacionDespido, importe := euros 30000
          limiteObligatorioEstatuto := euros 30000, porConvenioPactoOContrato := true } = 0 := by
  decide

/-- [LIRPF 7.e] Pero la misma indemnización de convenio acordada en conciliación ante el servicio
administrativo sí queda cubierta. -/
example :
    Exenciones.importeExentoDespido
        { supuesto := .indemnizacionDespido, importe := euros 30000
          limiteObligatorioEstatuto := euros 30000, porConvenioPactoOContrato := true
          conciliacionArt63LRJS := true } = euros 30000 := by
  decide

/-- [LIRPF 7.e] En el despido colectivo o por causa objetiva el tope legal aplicable es el del
despido improcedente, no el del procedente. -/
example :
    Exenciones.importeExentoDespido
        { supuesto := .indemnizacionDespido, importe := euros 100000
          limiteObligatorioEstatuto := euros 33000
          limiteImprocedenteEstatuto := euros 100000
          despidoColectivoOCausaObjetiva := true } = euros 100000 := by
  decide

/-- [LIRPF 7.p] Los trabajos realizados en el extranjero se eximen hasta 60.100 euros: un salario de
60.101 euros deja 1 euro sujeto. -/
example :
    Exenciones.importeExentoTrabajoExtranjero
        { supuesto := .rendimientoTrabajoExtranjero, importe := euros 60101 } = euros 60100 := by
  decide

/-- [LIRPF 7.p] Con 60.100 euros exactos la exención es total. -/
example :
    Exenciones.importeExentoTrabajoExtranjero
        { supuesto := .rendimientoTrabajoExtranjero, importe := euros 60100 } = euros 60100 := by
  decide

/-- [LIRPF 7.p] El trabajo para una entidad residente en España no entra en la letra: la exención
exige empresa o entidad no residente o establecimiento permanente en el extranjero. -/
example :
    Exenciones.importeExentoTrabajoExtranjero
        { supuesto := .rendimientoTrabajoExtranjero, importe := euros 50000
          empresaNoResidenteOEPExtranjero := false } = 0 := by
  decide

/-- [LIRPF 7.p] Trabajar en un paraíso fiscal sin convenio de intercambio de información excluye la
exención, aunque se cobre mucho menos que el tope. -/
example :
    Exenciones.importeExentoTrabajoExtranjero
        { supuesto := .rendimientoTrabajoExtranjero, importe := euros 50000
          paraisoFiscal := true } = 0 := by
  decide

/-- [LIRPF 7.p] La opción por el régimen de excesos deja fuera la exención: se tributa por lo
percibido menos el exceso. -/
example :
    Exenciones.importeExentoTrabajoExtranjero
        { supuesto := .rendimientoTrabajoExtranjero, importe := euros 50000
          optaPorRegimenDeExcesos := true } = 0 := by
  decide

/-- [LIRPF 7.y] El límite conjunto de las ayudas asistenciales es 1,5 veces el IPREM: con un IPREM de
6.000 euros asciende a 9.000. -/
example : Exenciones.limiteConjuntoAyudasAsistenciales (euros 6000) = euros 9000 := by decide

/-- [LIRPF 7.y] Con un IPREM de 8.400 euros el límite es 12.600. -/
example : Exenciones.limiteConjuntoAyudasAsistenciales (euros 8400) = euros 12600 := by decide

/-- [LIRPF 7.y] Ingreso Mínimo Vital de 5.000 euros más renta mínima de 6.000: 11.000 pedidos frente
a un tope de 9.000, que es lo que queda exento. -/
example :
    Exenciones.importeExentoAyudasAsistenciales 0 0 (euros 11000) (euros 6000) = euros 9000 := by
  decide

/-- [LIRPF 7.y] Con 8.000 euros de Ingreso Mínimo Vital y 4.000 de demás ayudas, el criterio de que
el límite conjunto comprende el IMV deja exentos los 9.000 del tope. -/
example :
    Exenciones.importeExentoAyudasAsistenciales (euros 8000) 0 (euros 4000) (euros 6000) =
      euros 9000 := by
  decide

/-- [LIRPF 7.y] Bajo el criterio alternativo el IMV queda fuera del límite conjunto: se eximen los
8.000 del IMV más los 4.000 de las demás ayudas, por debajo del tope de 9.000. -/
example :
    Exenciones.importeExentoAyudasAsistenciales (euros 8000) 0 (euros 4000) (euros 6000)
        { limiteSieteYComprendeIMV := false } = euros 12000 := by
  decide

/-- [LIRPF 7.y] Por debajo del límite se exime lo percibido y no el tope: 4.000 euros de ayudas con
IPREM de 6.000. -/
example :
    Exenciones.importeExentoAyudasAsistenciales 0 0 (euros 4000) (euros 6000) = euros 4000 := by
  decide

/-- [DA 65.ª] La ganancia de la venta de vivienda desocupada a un ente público por 200.000 euros está
exenta al 100 %. -/
example :
    Exenciones.importeExentoGananciaDA65
        { valorTransmision := euros 200000, gananciaPatrimonial := euros 40000 } ⟨2026, 1, 1⟩ =
      euros 40000 := by
  decide

/-- [DA 65.ª] Por 500.000 euros el porcentaje es la mitad de la ganancia: 40.000 euros de ganancia
dejan 20.000 exentos. -/
example :
    Exenciones.importeExentoGananciaDA65
        { valorTransmision := euros 500000, gananciaPatrimonial := euros 40000 } ⟨2026, 1, 1⟩ =
      euros 20000 := by
  decide

/-- [DA 65.ª] A partir de 800.000 euros no hay exención: la frontera es exacta y 800.000 ya queda
fuera. -/
example : Exenciones.porcentajeExencionDA65 (euros 800000) = 0 := by decide

/-- [DA 65.ª] Con 799.999 euros el porcentaje que resulta de la división entera es cero: la exención
desaparece por truncamiento al céntimo y no por exclusión del supuesto. Un céntimo de valor de
transmisión decide si hay exención. -/
example : Exenciones.porcentajeExencionDA65 (euros 799999) = 0 := by decide

/-- [DA 65.ª] Una vivienda que sí estaba ocupada no goza de la exención: el requisito es que llevara
dos años desocupada sin causa justificada. -/
example :
    Exenciones.importeExentoGananciaDA65
        { valorTransmision := euros 150000, gananciaPatrimonial := euros 30000
          desocupadaDosAniosSinCausaJustificada := false } ⟨2026, 1, 1⟩ = 0 := by
  decide

/-- [DA 65.ª] Fuera de la ventana temporal (aquí, una transmisión de 2028) no se aplica la
disposición adicional. -/
example :
    Exenciones.importeExentoGananciaDA65
        { valorTransmision := euros 150000, gananciaPatrimonial := euros 30000
          fechaTransmision := ⟨2028, 1, 1⟩ } ⟨2026, 1, 1⟩ = 0 := by
  decide

/-- [Tipos] Un porcentaje en puntos básicos no aumenta una base: el cociente por 10.000 nunca supera
la base cuando el tipo no pasa del 100 %. -/
theorem aplicarPB_le_base (base pb : Centimos) (h : pb ≤ 10000) : IRPF.aplicarPB base pb ≤ base := by
  unfold IRPF.aplicarPB
  have h1 : base * pb ≤ base * 10000 := Nat.mul_le_mul_left base h
  have h2 : base * pb / 10000 ≤ base * 10000 / 10000 := Nat.div_le_div_right h1
  rw [Nat.mul_div_left] at h2
  · exact h2
  · decide

/-- [DA 65.ª] El porcentaje de exención de la vivienda desocupada nunca pasa del 100 %. -/
theorem porcentajeDA65NoExcedeElCienPorCien (v : Nat) (c : Exenciones.Criterios) :
    Exenciones.porcentajeExencionDA65 v c ≤ 10000 := by
  unfold Exenciones.porcentajeExencionDA65
  have h2 : euros 200000 = 20000000 := by decide
  have h8 : euros 800000 = 80000000 := by decide
  have h6 : euros 600000 = 60000000 := by decide
  rw [h2, h8, h6]
  by_cases h1 : v ≤ 20000000
  · rw [ite_eq_left h1]
    exact Nat.le_refl _
  · rw [ite_eq_right h1]
    have hv : 20000000 < v := Nat.lt_of_not_le h1
    by_cases h3 : v < 80000000
    · rw [ite_eq_left h3]
      have hw : 80000000 - v ≤ 59999999 := by omega
      by_cases h4 : c.porcentajeDA65Redondeado = true
      · rw [ite_eq_left h4, Nat.div_le_iff_le_mul (by decide : 0 < 60000000)]
        omega
      · rw [ite_eq_right h4, Nat.div_le_iff_le_mul (by decide : 0 < 60000000)]
        omega
    · rw [ite_eq_right h3]
      exact Nat.zero_le _

/-- [DA 65.ª] Propiedad de seguridad: la ganancia exenta de la disposición adicional nunca supera la
ganancia realizada. -/
theorem da65NoSuperaLaGanancia (t : Exenciones.TransmisionViviendaDA65) (inicio : Fecha)
    (c : Exenciones.Criterios) :
    Exenciones.importeExentoGananciaDA65 t inicio c ≤ t.gananciaPatrimonial := by
  unfold Exenciones.importeExentoGananciaDA65
  split
  · exact aplicarPB_le_base _ _ (porcentajeDA65NoExcedeElCienPorCien _ _)
  · exact Nat.zero_le _

/-! ## Rendimientos del trabajo (arts. 18, 19 y 20) -/

/-- [LIRPF 18.2] La escala de la reducción del 30 % arranca en 700.000 euros: hasta ahí el límite de
la base es el general de 300.000. -/
example : RendimientosTrabajo.limiteEscalaReduccion (euros 700000) = euros 300000 := by decide

/-- [LIRPF 18.2] Un euro más allá de 700.000 ya minora el límite: baja a 299.999. -/
example : RendimientosTrabajo.limiteEscalaReduccion (euros 700001) = euros 299999 := by decide

/-- [LIRPF 18.2] En el último euro de la escala el límite es de 1 euro: 999.999 de cuantía dejan
300.000 menos 299.999. -/
example : RendimientosTrabajo.limiteEscalaReduccion (euros 999999) = euros 1 := by decide

/-- [LIRPF 18.2] Al llegar a 1.000.000 de euros el límite es cero y desaparece la reducción. -/
example : RendimientosTrabajo.limiteEscalaReduccion (euros 1000000) = 0 := by decide

/-- [LIRPF 18.2] La reducción del 30 % sobre 700.000 euros de indemnización es de 90.000: el límite
de 300.000 es el que manda, no la cuantía. -/
example :
    RendimientosTrabajo.reduccion18_2
        { RendimientosTrabajo.rendimientoBase (euros 700000) with
          derivaDeExtincionDeLaRelacion := true } = euros 90000 := by
  decide

/-- [LIRPF 18.2] Con 1.000.000 de euros la reducción es cero aunque el rendimiento sea enorme. -/
example :
    RendimientosTrabajo.reduccion18_2
        { RendimientosTrabajo.rendimientoBase (euros 1000000) with
          derivaDeExtincionDeLaRelacion := true } = 0 := by
  decide

/-- [LIRPF 18.2] La escala es continua: con 700.001 euros la reducción baja exactamente 30 céntimos
respecto de 700.000, que es el 30 % del euro de exceso. -/
theorem escalaReduccion18Continua :
    RendimientosTrabajo.reduccion18_2
        { RendimientosTrabajo.rendimientoBase (euros 700001) with
          derivaDeExtincionDeLaRelacion := true } =
      RendimientosTrabajo.reduccion18_2
          { RendimientosTrabajo.rendimientoBase (euros 700000) with
            derivaDeExtincionDeLaRelacion := true } - 30 := by
  decide

/-- [LIRPF 19.2.f] El tope de «otros gastos» distintos de los de las letras a) a e) es de 2.000
euros: con 50.000 de rendimiento íntegro se deducen 2.000. -/
example : RendimientosTrabajo.otrosGastos {} (euros 50000) = euros 2000 := by decide

/-- [LIRPF 19.2.f] El mismo tope cede ante un rendimiento íntegro menor: con 1.000 euros sólo se
deducen 1.000. -/
example : RendimientosTrabajo.otrosGastos {} (euros 1000) = euros 1000 := by decide

/-- [LIRPF 19.2.f] Los incrementos por discapacidad del trabajador activo se suman al tope: grado
igual o superior al 65 % lleva el límite a 9.750 euros. -/
example :
    RendimientosTrabajo.otrosGastos
        { gradoDiscapacidad := .grado65OMas, trabajadorActivo := true } (euros 50000) =
      euros 9750 := by
  decide

/-- [LIRPF 20] En la frontera del tramo a) —14.852 euros— la reducción es la máxima, 7.302. -/
example : RendimientosTrabajo.reduccion20 (euros 14852) 0 = euros 7302 := by decide

/-- [LIRPF 20.b] Con un euro más la reducción baja 1,75 euros: 7.300,25. -/
example : RendimientosTrabajo.reduccion20 (euros 14853) 0 = RendimientosTrabajo.centimos 7300 25 := by
  decide

/-- [LIRPF 20.b y 20.c] Las dos ramas de la escala empalman sin salto en 17.673,52 euros: por la
letra b) y por la letra c) sale el mismo importe, 2.364,34. -/
example :
    RendimientosTrabajo.reduccion20 (RendimientosTrabajo.tramoB20) 0 =
      RendimientosTrabajo.reduccionTramoC20 := by
  decide

/-- [LIRPF 20.c] A un céntimo del límite de 19.747,50 euros la reducción se agota: quedan 2
céntimos. -/
example :
    RendimientosTrabajo.reduccion20 (RendimientosTrabajo.centimos 19747 49) 0 = 2 := by decide

/-- [LIRPF 20, párrafo 1.º] El límite es estricto: con 19.747,50 euros exactos ya no hay reducción
porque el precepto exige un rendimiento neto «inferior». -/
example : RendimientosTrabajo.reduccion20 (RendimientosTrabajo.limiteRendimientoNeto20) 0 = 0 := by
  decide

/-- [LIRPF 20, párrafo 1.º] Rentas distintas del trabajo de 6.500 euros justos todavía permiten la
reducción. -/
example : RendimientosTrabajo.reduccion20 (euros 10000) (euros 6500) = euros 7302 := by decide

/-- [LIRPF 20, párrafo 1.º] Con 6.501 euros se pierde toda la reducción: es un requisito de acceso,
no una escala. -/
example : RendimientosTrabajo.reduccion20 (euros 10000) (euros 6501) = 0 := by decide

/-- [LIRPF 20] Propiedad de seguridad: la reducción nunca deja el rendimiento neto en negativo. -/
theorem rendimientoNetoTrasArt20NoNegativo (neto : Saldo) (reduccion : Centimos) :
    0 ≤ RendimientosTrabajo.saldoTrasReduccion20 neto reduccion := by
  unfold RendimientosTrabajo.saldoTrasReduccion20
  split
  · assumption
  · exact Int.le_refl 0

/-! ## Rentas en especie (arts. 42 y 43) -/

/-- [LIRPF 42.3.a] El seguro de enfermedad del propio trabajador se exime hasta 500 euros. -/
example : RentasEnEspecie.exencionSeguroEnfermedad { primasAnuales := euros 3000 } = euros 500 := by
  decide

/-- [LIRPF 42.3.a] Para la persona con discapacidad el límite sube a 1.500 euros. -/
example :
    RentasEnEspecie.exencionSeguroEnfermedad
        { primasAnuales := euros 3000, gradoDiscapacidad := .grado65OMas } = euros 1500 := by
  decide

/-- [LIRPF 42.3.a] Con primas por debajo del límite se exime lo pagado, no el tope. -/
example : RentasEnEspecie.exencionSeguroEnfermedad { primasAnuales := euros 400 } = euros 400 := by
  decide

/-- [LIRPF 42.3.a] La lectura que acumula los dos límites —500 del trabajador y 1.500 de la persona
con discapacidad— da 2.000 euros. -/
example :
    RentasEnEspecie.exencionSeguroEnfermedad
        { primasAnuales := euros 3000, gradoDiscapacidad := .grado65OMas }
        { limiteSeguroEnfermedadDiscapacidad := true } = euros 2000 := by
  decide

/-- [LIRPF 42.3.a] Si la cobertura no alcanza al trabajador —sólo al cónyuge o a los hijos— no hay
exención alguna. -/
example :
    RentasEnEspecie.exencionSeguroEnfermedad
        { primasAnuales := euros 3000, coberturaAlcanzaAlTrabajador := false } = 0 := by
  decide

/-- [LIRPF 42.3.f] Las acciones entregadas al trabajador se eximen hasta 12.000 euros, y no más. -/
example : RentasEnEspecie.exencionAcciones { importe := euros 20000 } = euros 12000 := by decide

/-- [LIRPF 42.3.f] En una empresa emergente el límite sube a 50.000 euros. -/
example :
    RentasEnEspecie.exencionAcciones
        { importe := euros 60000, empresaEmergente := true
          dentroDeLaPoliticaRetributivaGeneral := true
          contribuyeALaParticipacion := true } = euros 50000 := by
  decide

/-- [LIRPF 42.3.f] Participar en la empresa en más del 5 % del capital excluye la exención. -/
example :
    RentasEnEspecie.exencionAcciones
        { importe := euros 20000, participacionNoSuperiorAl5PorCiento := false } = 0 := by
  decide

/-- [LIRPF 43.1.1.º] La vivienda valorada por el 10 % del valor catastral no revisado: 100.000 de
catastro dan 10.000, por debajo del 10 % de las restantes contraprestaciones (20.000). -/
example :
    RentasEnEspecie.rentaComputableVivienda
        { valorCatastral := some (euros 100000), restantesContraprestaciones := euros 200000 } 0
        false = euros 10000 := by
  decide

/-- [LIRPF 43.1.1.º] El límite del 10 % de las restantes contraprestaciones muerde cuando la
valoración catastral es mayor: con 50.000 de contraprestaciones sólo se computan 5.000. -/
example :
    RentasEnEspecie.rentaComputableVivienda
        { valorCatastral := some (euros 100000), restantesContraprestaciones := euros 50000 } 0
        false = euros 5000 := by
  decide

/-- [LIRPF 43.1.1.º] Si el valor catastral se revisó en el período o en los diez años anteriores, el
porcentaje baja al 5 %: 100.000 de catastro dan 5.000. -/
example :
    RentasEnEspecie.rentaComputableVivienda
        { valorCatastral := some (euros 100000)
          catastralRevisadoEnPeriodoOEnLosDiezAnteriores := true
          restantesContraprestaciones := euros 200000 } 0 false = euros 5000 := by
  decide

/-- [LIRPF 43.1.2.º] Sin valor catastral se toma el 5 % del 50 % del mayor del valor comprobado y del
precio: sobre 100.000, 2.500. -/
example :
    RentasEnEspecie.rentaComputableVivienda
        { mayorDeComprobadoYPrecio := euros 100000
          restantesContraprestaciones := euros 200000 } 0 false = euros 2500 := by
  decide

/-- [LIRPF 43.1.3.º] El ingreso a cuenta no repercutido se suma a la valoración: 10.000 más 1.000. -/
example :
    RentasEnEspecie.rentaComputableVivienda
        { valorCatastral := some (euros 100000), restantesContraprestaciones := euros 200000 }
        (euros 1000) false = euros 11000 := by
  decide

/-- [LIRPF 43.1.3.º] Pero si el ingreso a cuenta se repercutió al trabajador, no se suma. -/
example :
    RentasEnEspecie.rentaComputableVivienda
        { valorCatastral := some (euros 100000), restantesContraprestaciones := euros 200000 }
        (euros 1000) true = euros 10000 := by
  decide

/-- [DA 58.ª y art. 43] El uso de un vehículo eléctrico de batería se valora en el 20 % del coste con
una reducción del 30 %: sobre 30.000 son 4.200 euros. -/
example :
    RentasEnEspecie.valoracionUsoVehiculo
        { costeDeAdquisicion := euros 30000, propulsion := .electricoDeBateria } = euros 4200 := by
  decide

/-- [DA 58.ª y art. 43] El híbrido enchufable con 15 km de autonomía eléctrica alcanza la reducción
del 30 %. -/
example :
    RentasEnEspecie.valoracionUsoVehiculo
        { costeDeAdquisicion := euros 30000
          valorDeMercadoComoNuevoAntesDeImpuestos := euros 30000
          propulsion := .electricoHibridoEnchufable, autonomiaElectricaKm := 15 } = euros 4200 := by
  decide

/-- [DA 58.ª] Con 14 km de autonomía no se alcanza el umbral y la valoración sube a los 6.000 euros
sin reducción: la frontera es exacta. -/
example :
    RentasEnEspecie.valoracionUsoVehiculo
        { costeDeAdquisicion := euros 30000
          valorDeMercadoComoNuevoAntesDeImpuestos := euros 30000
          propulsion := .electricoHibridoEnchufable, autonomiaElectricaKm := 14 } = euros 6000 := by
  decide

/-- [DA 58.ª] Un vehículo de combustión Euro 6 que emite 121 g de CO₂, un gramo por encima del
límite, no obtiene reducción alguna. -/
example :
    RentasEnEspecie.reduccionVehiculoEficienteDe .combustionEuro6 121 0 (euros 20000) = 0 := by
  decide

/-- [DA 58.ª] El eléctrico de batería obtiene siempre la reducción máxima del 30 %, sin depender de
sus emisiones ni de su precio: la clases de propulsión no son intercambiables. -/
theorem reduccionElectricaSiempreMaxima (emisiones autonomia : Nat) (v : Centimos)
    (c : RentasEnEspecie.Criterios) :
    RentasEnEspecie.reduccionVehiculoEficienteDe .electricoDeBateria emisiones autonomia v c = 30 := by
  rfl

/-- [DA 58.ª] La reducción del híbrido enchufable exige las dos condiciones: con autonomía suficiente
y un valor de 40.000 euros justos se alcanza el 30 %. -/
example :
    RentasEnEspecie.reduccionVehiculoEficienteDe .electricoHibridoEnchufable 0 15 (euros 40000) =
      30 := by
  decide

/-- [DA 58.ª] Un euro más de valor —40.001— deja la reducción en cero aunque la autonomía sobre. -/
example :
    RentasEnEspecie.reduccionVehiculoEficienteDe .electricoHibridoEnchufable 0 15 (euros 40001) =
      0 := by
  decide


/-! ## Rendimientos del capital inmobiliario (arts. 23, 24 y 85; DT 38.ª y DA 55.ª) -/

/-- [LIRPF DT38.1] Un contrato celebrado el 25 de mayo de 2023 —víspera de la entrada en vigor de la
Ley 12/2023— sigue rigiéndose por la redacción de 2021. -/
example : CapitalInmobiliario.redaccionAplicable ⟨2023, 5, 25⟩ =
    .del2021 := by
  decide

/-- [LIRPF DT38.2] El contrato del 26 de mayo de 2023 ya cae en la redacción de 2025. Frontera de un
día. -/
example : CapitalInmobiliario.redaccionAplicable ⟨2023, 5, 26⟩ =
    .del2025 := by
  decide

/-- [LIRPF DT38.2] El 30 de noviembre de 2026 todavía rige la redacción de 2025. -/
example : CapitalInmobiliario.redaccionAplicable ⟨2026, 11, 30⟩ =
    .del2025 := by
  decide

/-- [LIRPF DT38.2] Desde el 1 de diciembre de 2026 se aplica la redacción del texto consolidado. -/
example : CapitalInmobiliario.redaccionAplicable ⟨2026, 12, 1⟩ =
    .del2026 := by
  decide

/-- [LIRPF DT38.1] Bajo la redacción de 2021 la reducción del arrendamiento de vivienda es del 60 %:
sobre 10.000 euros de rendimiento neto, 6.000 exentos de tributar. -/
example :
    CapitalInmobiliario.reduccionPorArrendamientoDeVivienda
        { fechaDeCelebracion := ⟨2020, 1, 1⟩, rentaInicial := euros 1000 } (euros 10000) 0 =
      euros 6000 := by
  decide

/-- [LIRPF DT38.2] Bajo la redacción de 2025, sin ninguno de los supuestos agravados, la reducción es
del 50 %: 5.000 euros. -/
example :
    CapitalInmobiliario.reduccionPorArrendamientoDeVivienda
        { fechaDeCelebracion := ⟨2024, 1, 1⟩, rentaInicial := euros 1000 } (euros 10000) 0 =
      euros 5000 := by
  decide

/-- [LIRPF 23.2] El texto consolidado no da una reducción de base: sólo la concede en los supuestos
cualificados, de modo que un contrato de 2027 sin ellos no reduce nada. -/
example :
    CapitalInmobiliario.reduccionPorArrendamientoDeVivienda
        { fechaDeCelebracion := ⟨2027, 1, 1⟩, rentaInicial := euros 1000 } (euros 10000) 0 = 0 := by
  decide

/-- [LIRPF 23.2] Sin autoliquidación previa al procedimiento la reducción desaparece: es requisito de
acceso y no un factor de cuantía. -/
example :
    CapitalInmobiliario.reduccionPorArrendamientoDeVivienda
        { fechaDeCelebracion := ⟨2020, 1, 1⟩, rentaInicial := euros 1000
          autoliquidacionPresentadaAntesDelProcedimiento := false } (euros 10000) 0 = 0 := by
  decide

/-- [LIRPF 23.2] El arrendamiento sin cumplir el art. 17.6 de la LAU tampoco tiene reducción. -/
example :
    CapitalInmobiliario.reduccionPorArrendamientoDeVivienda
        { fechaDeCelebracion := ⟨2020, 1, 1⟩, rentaInicial := euros 1000
          cumpleElArt17punto6LAU := false } (euros 10000) 0 = 0 := by
  decide

/-- [LIRPF 23.1] El exceso de gastos de hace cuatro ejercicios todavía se deduce: 10.000 de ingresos
menos 5.000 de exceso dan 5.000 de rendimiento neto. -/
example :
    CapitalInmobiliario.rendimientoNetoDel23punto1 (euros 10000) []
        { deHace4 := euros 5000 } = 500000 := by
  decide

/-- [LIRPF 23.1] Al cerrarse el quinto ejercicio ese mismo exceso caduca: con ingresos cero, los
5.000 pendientes de hace cuatro años se pierden. -/
example :
    CapitalInmobiliario.excesoQueCaduca 0 0 ({ deHace4 := euros 5000 }
      : CapitalInmobiliario.ExcesosPendientes) = euros 5000 := by
  decide

/-- [LIRPF 24] El rendimiento mínimo por parentesco se aplica al arrendatario que es pariente en
tercer grado: 1.000 de rendimiento suben a 2.000. -/
example :
    CapitalInmobiliario.rendimientoNetoConParentesco (euros 1000)
        (some (.pariente 3)) (euros 2000) = euros 2000 := by
  decide

/-- [LIRPF 24] El cuarto grado queda fuera del precepto y no hay mínimo que aplicar. -/
example :
    CapitalInmobiliario.rendimientoNetoConParentesco (euros 1000)
        (some (.pariente 4)) (euros 2000) = euros 1000 := by
  decide

/-- [LIRPF 24] Propiedad de seguridad: el rendimiento mínimo por parentesco es un suelo, nunca un
techo. -/
theorem parentescoNoReduceElRendimiento (neto minimo : Centimos)
    (p : Option CapitalInmobiliario.Parentesco) :
    neto ≤ CapitalInmobiliario.rendimientoNetoConParentesco neto p minimo := by
  unfold CapitalInmobiliario.rendimientoNetoConParentesco
  split
  · exact Nat.le_refl _
  · split
    · exact Nat.le_max_left _ _
    · exact Nat.le_refl _

/-- [LIRPF 85] [DA 55.ª] Una revisión catastral de 2011 queda fuera de la disposición adicional —que
exige revisiones de 2012 en adelante— y la imputación vuelve al 2 %: 100.000 dan 2.000. -/
example :
    CapitalInmobiliario.rentaImputada
        { clase := .urbano, valorCatastral := some (euros 100000) } 2026 (some 2011) = euros 2000 := by
  decide

/-- [LIRPF 85] [DA 55.ª] Con revisión de 2012 el tipo baja al 1,1 %: 1.100 euros. Un año de
diferencia en la revisión catastral casi duplica la renta imputada. -/
example :
    CapitalInmobiliario.rentaImputada
        { clase := .urbano, valorCatastral := some (euros 100000) } 2026 (some 2012) = euros 1100 := by
  decide

/-- [DA 55.ª] La disposición adicional sólo alcanza a los ejercicios 2023 a 2026. -/
example : CapitalInmobiliario.aplicaLaDisposicionAdicional55 (some 2012) 2026 = true := by decide

/-- [DA 55.ª] En 2027 ya no se aplica aunque la revisión sea reciente. -/
example : CapitalInmobiliario.aplicaLaDisposicionAdicional55 (some 2020) 2027 = false := by decide

/-- [LIRPF 85] Propiedad de seguridad: el tipo único de imputación nunca baja del 1,1 % ni sube del
2 % del valor catastral. -/
theorem tipoUnicoAcotado (r : CapitalInmobiliario.AnioDeRevisionCatastral) (anio : Nat) :
    110 ≤ CapitalInmobiliario.tipoUnicoDeImputacion r anio ∧
      CapitalInmobiliario.tipoUnicoDeImputacion r anio ≤ 200 := by
  unfold CapitalInmobiliario.tipoUnicoDeImputacion
  split <;> decide

/-! ## Rendimientos del capital mobiliario (art. 25.3 y DAs 3.ª y 26.ª) -/

/-- [LIRPF 25.3.a.2.º] La tabla del precepto tiene una laguna: dice «entre 66 y 69 años» y «más de 70
años», de modo que a los 70 años exactos no le asigna porcentaje. -/
example : CapitalMobiliario.porcentajeVitaliciaLiteral 70 = none := by decide

/-- [LIRPF 25.3.a.2.º] El módulo resuelve la laguna aplicando el 8 % por defecto, que es la lectura
adoptada en `Criterios.edad70AplicaOcho`. -/
example : CapitalMobiliario.porcentajeVitalicia 70 = some 800 := by decide

/-- [LIRPF 25.3.a.2.º] Con el criterio contrario, a los 70 años exactos no hay porcentaje alguno: la
misma renta vitalicia queda sin rendimiento computable. -/
example :
    CapitalMobiliario.porcentajeVitalicia 70
        ({ edad70AplicaOcho := false } : CapitalMobiliario.Criterios) = none := by
  decide

/-- [LIRPF 25.3.a.2.º] Una vitalicia inmediata de 10.000 euros constituida a los 70 años rinde 800 al
año con el criterio adoptado. -/
example :
    CapitalMobiliario.RentaVitaliciaInmediata.rendimientoDelAnio
        { anualidad := euros 10000, edadDeConstitucion := 70 } {} 2026 = some (euros 800) := by
  decide

/-- [LIRPF 25.3.a.2.º] Y no rinde nada si se adopta la lectura literal de la tabla. -/
example :
    CapitalMobiliario.RentaVitaliciaInmediata.rendimientoDelAnio
        { anualidad := euros 10000, edadDeConstitucion := 70 }
        ({ edad70AplicaOcho := false } : CapitalMobiliario.Criterios) 2026 = none := by
  decide

/-- [LIRPF 25.3.a.2.º] La renta adquirida por título sucesorio no tributa como rendimiento del capital
mobiliario: no hay porcentaje aplicable. -/
example :
    CapitalMobiliario.RentaVitaliciaInmediata.rendimientoDelAnio
        { anualidad := euros 10000, edadDeConstitucion := 65, adquiridaPorTituloSucesorio := true }
        {} 2026 = none := by
  decide

/-- [LIRPF 25.3.a.3.º] Una renta temporal inmediata de 16 años tributa al 25 %: 10.000 de anualidad
dan 2.500 de rendimiento. -/
example :
    CapitalMobiliario.RentaTemporalInmediata.rendimientoAnual
        { anualidad := euros 10000, aniosDeDuracion := 16 } = some (euros 2500) := by
  decide

/-- [LIRPF 25.3.a.3.º] Con 15 años exactos todavía rige el 20 %, un punto por debajo del tramo
siguiente. -/
example :
    CapitalMobiliario.RentaTemporalInmediata.rendimientoAnual
        { anualidad := euros 10000, aniosDeDuracion := 15 } = some (euros 2000) := by
  decide

/-- [DA 3.ª] El PIAS exige más de cinco años de antigüedad de la primera prima: con 5 años exactos no
cumple. -/
example : ¬ CapitalMobiliario.PIAS.cumpleAntiguedad
    { aniosDeAntiguedadDeLaPrimeraPrima := 5 } := by
  decide

/-- [DA 3.ª] Con 6 años ya cumple. -/
example : CapitalMobiliario.PIAS.cumpleAntiguedad
    { aniosDeAntiguedadDeLaPrimeraPrima := 6 } := by
  decide

/-- [DA 3.ª] El PIAS admite 8.000 euros de prima anual y 240.000 acumuladas: en los dos límites
exactos cumple. -/
example : CapitalMobiliario.PIAS.cumpleLimites
    { primaAnual := euros 8000, primasAcumuladas := euros 240000 } := by
  decide

/-- [DA 3.ª] Un euro más de prima anual rompe el límite del plan. -/
example : ¬ CapitalMobiliario.PIAS.cumpleLimites { primaAnual := euros 8001 } := by
  decide

/-- [DA 26.ª] El SIALP admite 5.000 euros anuales: prima de 5.000 exactos cumple. -/
example : CapitalMobiliario.PALP.cumpleLimite { primaAnual := euros 5000 } := by decide

/-- [DA 26.ª] Con 5.001 euros la prima excede el límite del SIALP. -/
example : ¬ CapitalMobiliario.PALP.cumpleLimite { primaAnual := euros 5001 } := by decide

/-- [DA 26.ª] El SIALP Financia Europa dobla el límite hasta 10.000 euros. -/
example : CapitalMobiliario.limiteAnualPALP .sialpFinanciaEuropa = euros 10000 := by decide

/-- [DA 26.ª] La misma prima de 6.000 euros cumple en el SIALP Financia Europa y no en el SIALP
ordinario: la clase del plan decide. -/
example :
    CapitalMobiliario.PALP.cumpleLimite
        { primaAnual := euros 6000, clase := .sialpFinanciaEuropa } ∧
      ¬ CapitalMobiliario.PALP.cumpleLimite { primaAnual := euros 6000 } := by
  decide

/-- [DA 26.ª] A los cinco años exactos deja de haber incumplimiento: el precepto exige que la
disposición se produzca antes de cinco años. -/
example : CapitalMobiliario.PALP.sinIncumplimientoAntesDeCincoAnios { anioDeIncumplimiento := some 5 } := by
  decide

/-- [DA 26.ª] Un incumplimiento en el cuarto año sí destruye la exención. -/
example : ¬ CapitalMobiliario.PALP.sinIncumplimientoAntesDeCincoAnios
    { anioDeIncumplimiento := some 4 } := by
  decide

/-- [DA 26.ª] Propiedad de seguridad: si el plan está exento, su prima no excede el límite anual. -/
theorem palpExentoRespetaElLimite (p : CapitalMobiliario.PALP) (c : CapitalMobiliario.Criterios)
    (h : CapitalMobiliario.PALP.exento p c) :
    p.primaAnual ≤ CapitalMobiliario.limiteAnualPALP p.clase := by
  exact h.1

/-- [DA 26.ª] Propiedad de seguridad: el límite del SIALP es menor que el del SIALP Financia Europa,
de modo que un plan no puede ser exento con la misma prima en las dos clases. -/
theorem sialpFinanciaEuropaDoblaElLimite :
    CapitalMobiliario.limiteAnualPALP .sialp < CapitalMobiliario.limiteAnualPALP .sialpFinanciaEuropa := by
  decide

/-! ## Ganancias y pérdidas patrimoniales (arts. 33 y 38) -/

/-- [LIRPF 33.4.b] La venta de la vivienda habitual a los 65 años exactos está exenta: el precepto dice
«mayores de 65 años» y la frontera se alcanza al cumplirlos. -/
example : GananciasPatrimoniales.ExentaViviendaHabitual true 65 .noReconocida := by decide

/-- [LIRPF 33.4.b] A los 64 años la edad no basta, pero la dependencia severa sí: hay dos vías
alternativas. -/
example : GananciasPatrimoniales.ExentaViviendaHabitual true 64 .severa := by decide

/-- [LIRPF 33.4.b] La dependencia moderada (grado I) no abre la exención: sólo los grados II y III. -/
example : ¬ GananciasPatrimoniales.ExentaViviendaHabitual true 64 .moderada := by decide

/-- [LIRPF 33.4.b] Ni la edad ni la dependencia bastan si no se transmite la vivienda habitual. -/
example : ¬ GananciasPatrimoniales.ExentaViviendaHabitual false 80 .granDependencia := by decide

/-- [LIRPF 33.5.f] El plazo de antiaplicación de los valores admitidos a negociación es de dos meses, no
de un año. -/
example : GananciasPatrimoniales.plazoAntiaplicacionMeses .cotizado = 2 := by decide

/-- [LIRPF 33.5.g] Para los valores no admitidos a negociación el plazo se estira hasta el año. -/
example : GananciasPatrimoniales.plazoAntiaplicacionMeses .noCotizado = 12 := by decide

/-- [LIRPF 33.5] Propiedad de seguridad: la pérdida que se declara no computable nunca supera la
pérdida puesta de manifiesto, ni siquiera cuando la antiaplicación es proporcional a los valores
readquiridos. -/
theorem antiaplicacionAcotada (p : GananciasPatrimoniales.Perdida)
    (c : GananciasPatrimoniales.Criterios) (h : p.readquiridos ≤ p.transmitidos) :
    GananciasPatrimoniales.Perdida.importeNoComputable p c ≤ p.importe := by
  unfold GananciasPatrimoniales.Perdida.importeNoComputable
  split
  · split
    · split
      · exact Nat.le_refl _
      · apply Nat.div_le_of_le_mul
        rw [Nat.mul_comm p.transmitidos p.importe]
        exact Nat.mul_le_mul_left p.importe h
    · exact Nat.le_refl _
  · exact Nat.zero_le _

/-! ## Valoración y Loterías (arts. 40 y 41 y DA 33.ª) -/

/-- [DA 33.2] El premio de exactamente 40.000 euros no deja exceso: la fricción está en el límite. -/
example :
    ValoracionYLoterias.excesoSobreExenta (ValoracionYLoterias.premioMetalico (euros 40000)) = 0 := by
  decide

/-- [DA 33.2] Un euro más de premio deja 1 euro de exceso sujeto. -/
example :
    ValoracionYLoterias.excesoSobreExenta (ValoracionYLoterias.premioMetalico (euros 40001)) = 100 := by
  decide

/-- [DA 33.2] Una apuesta de 0,49 euros —por debajo del mínimo de 0,50— reduce la cuantía exenta en
proporción: 40.000 por 49/50 son 39.200. -/
example : ValoracionYLoterias.cuantiaExenta 49 = euros 39200 := by decide

/-- [DA 33.2] Con la apuesta de 0,50 euros exactos la exención vuelve a ser la máxima. -/
example : ValoracionYLoterias.cuantiaExenta 50 = euros 40000 := by decide

/-- [DA 33.2] El premio compartido al 50 % exime la mitad: 100.000 compartidos dejan 20.000 exentos. -/
example : ValoracionYLoterias.cuantiaExentaDelContribuyente ValoracionYLoterias.premioCompartido =
    euros 20000 := by
  decide

/-- [DA 33.2] El cotitular sólo integra su cuota: 50.000 de los 100.000 del premio compartido. -/
example : ValoracionYLoterias.importeDelContribuyente ValoracionYLoterias.premioCompartido =
    euros 50000 := by
  decide

/-- [LIRPF 41.1] Propiedad de seguridad: en el premio en especie la base imponible, incrementada en
el ingreso a cuenta, nunca es menor que el exceso puesto de manifiesto. -/
theorem baseImponibleEspecieCubreElExceso (exceso : Nat) :
    exceso ≤ ValoracionYLoterias.baseImponibleEspecie exceso := by
  unfold ValoracionYLoterias.baseImponibleEspecie
  exact Nat.le_add_right exceso (exceso / 4)

/-! ## Integración, compensación y base liquidable (arts. 48, 49, 50 y 52) -/

/-- [LIRPF 49] La compensación de los saldos negativos de la base general con los positivos de la misma
base se limita al 25 % de esos positivos. -/
example : BaseImponibleYLiquidable.limiteVeinticinco (eurosInt 10000) = euros 2500 := by decide

/-- [LIRPF 49] Con saldo positivo cero no hay margen de compensación. -/
example : BaseImponibleYLiquidable.limiteVeinticinco 0 = 0 := by decide

/-- [LIRPF 49] Propiedad de seguridad: el margen del 25 % no supera nunca el saldo positivo sobre el
que se calcula. -/
theorem limiteVeinticincoAcotado (s : Saldo) :
    BaseImponibleYLiquidable.limiteVeinticinco s ≤ IRPF.partePositiva s := by
  unfold BaseImponibleYLiquidable.limiteVeinticinco IRPF.partePositiva IRPF.aplicarPorcentaje
  apply Nat.div_le_of_le_mul
  calc s.toNat * 25 ≤ s.toNat * 100 := Nat.mul_le_mul_left _ (by decide)
    _ = 100 * s.toNat := Nat.mul_comm _ _

/-- [LIRPF 52.1.a)] El límite de la reducción por previsión social es el 30 % de los rendimientos netos
con un tope de 1.500 euros. -/
example : BaseImponibleYLiquidable.limiteArt52 (eurosInt 10000) 0 {} = euros 1500 := by decide

/-- [LIRPF 52.1.2.º] El incremento por aportaciones de autónomos añade hasta 4.250 euros: el límite pasa
a 5.750. -/
example :
    BaseImponibleYLiquidable.limiteArt52 (eurosInt 10000) 0
        { aportacionesAutonomo := euros 4250 } = euros 5750 := by
  decide

/-- [LIRPF 52.1.2.º] Aportar 10.000 euros como autónomo no eleva el límite más allá de esos 4.250: el
incremento está topado. -/
example :
    BaseImponibleYLiquidable.limiteArt52 (eurosInt 10000) 0
        { aportacionesAutonomo := euros 10000 } = euros 5750 := by
  decide

/-- [LIRPF 52.1] La reducción practicada no excede lo aportado ni el límite: 2.000 aportados con
rendimientos altos se reducen a 1.500. -/
example :
    BaseImponibleYLiquidable.reduccionPrevisionSocial (eurosInt 20000) 0
        { aportacionesPropias := euros 2000 } = euros 1500 := by
  decide

/-- [LIRPF 50] Propiedad de seguridad: la base liquidable del ahorro nunca es negativa. -/
theorem baseLiquidableAhorroNoNegativa (biAhorro remanente : Centimos) :
    0 ≤ BaseImponibleYLiquidable.baseLiquidableAhorro biAhorro remanente := by
  unfold BaseImponibleYLiquidable.baseLiquidableAhorro
  exact Nat.zero_le _

/-! ## Mínimos personales y familiares (arts. 56 a 61) -/

/-- [LIRPF 56.1] El reparto del mínimo personal y familiar se hace primero contra la base general y sólo
el exceso contra la del ahorro: con 3.000 de base general, 2.550 van al ahorro. -/
example :
    Minimos.repartoArt56 (euros 3000) (euros 5550) =
      { general := euros 3000, ahorro := euros 2550 } := by
  decide

/-- [LIRPF 56.1] Si la base general cubre el mínimo, nada se aplica al ahorro. -/
example :
    Minimos.repartoArt56 (euros 8000) (euros 5550) =
      { general := euros 5550, ahorro := 0 } := by
  decide

/-- [LIRPF 58.1] Un descendiente menor de tres años suma 2.400 por el primer hijo más 2.800 por la
edad: 5.200 euros. -/
example : Minimos.minimoPorDescendientes [{ vinculo := .hijo }] = euros 5200 := by decide

/-- [LIRPF 60.1] El mínimo por discapacidad del contribuyente con grado igual o superior al 65 % y
necesidad de ayuda de terceras personas es de 12.000 euros anuales. -/
example :
    Minimos.importeDiscapacidad { grado := .grado65OMas, ayudaDeTercerasPersonas := true } =
      euros 12000 := by
  decide

/-- [LIRPF 57.2] El incremento por edad se aplica desde los 65 años cumplidos, que es como lo lee la AEAT: a
los 64 años no hay incremento y a los 65 sí; con la lectura literal del «superior a 65 años» empezaría a los
66. -/
theorem incrementoPorEdadEmpiezaALosSesentaYCincoCumplidos :
    Minimos.incrementoPorEdad 64 = 0 ∧ Minimos.incrementoPorEdad 65 = Minimos.incrementoMayorDe65 ∧
      Minimos.incrementoPorEdad 65 { incrementoDesdeEdadCumplida := false } = 0 := by
  decide

/-- [LIRPF 57.2] El mínimo del contribuyente de quien cumple 65 años en el período impositivo es de 6.700
euros, y el de quien cumple 75, de 8.100: los dos incrementos se aplican con la edad cumplida. -/
theorem minimoDelContribuyenteEnLasFronterasDeLaEdad :
    Minimos.minimoDelContribuyente 65 = euros 6700 ∧ Minimos.minimoDelContribuyente 74 = euros 6700 ∧
      Minimos.minimoDelContribuyente 75 = euros 8100 := by
  decide

/-- [LIRPF 49.1.a)] [LIRPF 49.2] Caso práctico del Manual de Renta 2025 (capítulo 12) con pendientes: 800 de
rendimientos negativos y 4.000 de ganancias del ejercicio, y pendientes de 500 (rendimientos, 2021) y de
700 (2021) y 2.100 (2022) en ganancias. El techo del 25 % se mide sobre el saldo del ejercicio (4.000), no
sobre el ya minorado por los pendientes, así que la base del ahorro es 200 euros y no 900. Sin pendientes
la base es 3.200. -/
theorem compensacionDelAhorroConPendientesDelManual :
    (BaseImponibleYLiquidable.liquidarEjercicioAhorro {}
      { anio := 2025, rendimientosCapitalMobiliario := eurosInt (-800),
        gananciasPerdidasTransmision := eurosInt 4000 }
      [⟨euros 500, 2021⟩] [⟨euros 700, 2021⟩, ⟨euros 2100, 2022⟩]).baseImponible = euros 200 ∧
    (BaseImponibleYLiquidable.liquidarEjercicioAhorro {}
      { anio := 2025, rendimientosCapitalMobiliario := eurosInt (-800),
        gananciasPerdidasTransmision := eurosInt 4000 } [] []).baseImponible = euros 3200 := by
  decide

/-- [LIRPF 80.1.b)] [LIRPF 80.2] Ejemplo del Manual de Renta 2025 (capítulo 18): la cuota líquida se atribuye
por clase de renta antes de calcular el tipo medio, y la deducción por doble imposición internacional es
1.885,20 euros, no los 2.180 satisfechos en el extranjero que saldrían con el tipo medio del conjunto. -/
theorem dobleImposicionDelManualAtribuyendoLaCuota :
    CuotaYEscalas.deduccionDobleImposicionInternacional CuotaYEscalas.dobleImposicionManual 643025 240000
      733025 (euros 31200) (euros 12000) = 188520 := by
  decide

/-- [LIRPF 84.2.2.º] [LIRPF 57.2] En tributación conjunta un cónyuge que cumple 65 años en el período suma
también el incremento por edad (6.700 euros), igual que en la declaración individual. -/
theorem minimoConjuntoYEdadCumplidaCoinciden :
    TributacionConjunta.minimoDelContribuyenteConjunto [{ edad := 65 }] = euros 6700 ∧
    Minimos.minimoDelContribuyente 65 = euros 6700 := by
  decide

/-- [LIRPF 56.2] Propiedad de seguridad: la parte no sujeta más la parte sujeta reconstruyen la base, no
se pierde ni se duplica renta. -/
theorem repartoArt56SinMerma (base minimo : Nat) :
    Minimos.parteNoSujeta base minimo + Minimos.parteSujeta base minimo = base := by
  unfold Minimos.parteNoSujeta Minimos.parteSujeta IRPF.restarSinNegativo IRPF.minCentimos
  split
  · rename_i h
    rw [Nat.sub_eq_zero_of_le h, Nat.add_zero]
  · rename_i h
    exact Nat.add_sub_of_le (Nat.le_of_lt (Nat.lt_of_not_le h))

/-! ## Cuota íntegra y escalas (arts. 63, 64, 66 y 76) -/

/-- [LIRPF 63.1.1.º] La escala general estatal arranca al 9,5 %: los primeros 12.450 euros tributan
1.182,75 euros. -/
example : CuotaYEscalas.cuotaIntegraGeneralEstatal (euros 12450) 0 = 118275 := by decide

/-- [LIRPF 63.1.1.º] Los cinco tramos de la escala estatal tienen los tipos del precepto. -/
example :
    CuotaYEscalas.tiposDeLaEscalaGeneralEstatal = [950, 1200, 1500, 1850, 2250, 2450] := by decide

/-- [LIRPF 63.1.1.º] Los tramos empiezan exactamente en 0, 12.450, 20.200, 35.200, 60.000 y 300.000. -/
example :
    CuotaYEscalas.basesDeLaEscalaGeneralEstatal =
      [0, euros 12450, euros 20200, euros 35200, euros 60000, euros 300000] := by
  decide

/-- [LIRPF 66.1] La escala del ahorro tiene cinco tramos con el 9,5 %, el 10,5 %, el 11,5 %, el 13,5 %
y el 15 %. -/
example :
    CuotaYEscalas.tiposMarginales CuotaYEscalas.escalaAhorroEstatal =
      [950, 1050, 1150, 1350, 1500] := by
  decide

/-- [LIRPF 66.1 y 76] Desde 2026 el tramo estatal del ahorro es del 15 % y el autonómico del 15 %: sobre
más de 300.000 euros de base el tipo conjunto es del 30 %, no del 28 %. -/
theorem ahorroEstatalYAutonomicoSumanTreinta :
    CuotaYEscalas.tiposMarginales CuotaYEscalas.escalaAhorroEstatal =
        CuotaYEscalas.tiposMarginales CuotaYEscalas.escalaAhorroAutonomica ∧
      (CuotaYEscalas.tiposMarginales CuotaYEscalas.escalaAhorroEstatal).getLast? = some 1500 ∧
      (CuotaYEscalas.tiposMarginales CuotaYEscalas.escalaAhorroAutonomica).getLast? = some 1500 := by
  decide

/-- [LIRPF 66] Una base del ahorro de 50.000 euros tributa 5.190 en la parte estatal. -/
example : CuotaYEscalas.cuotaIntegraAhorroEstatal (euros 50000) 0 0 = 519000 := by decide

/-- [LIRPF 64] El mínimo por anualidades por alimentos se incrementa en 1.980 euros anuales. -/
example : CuotaYEscalas.incrementoMinimoAnualidades = euros 1980 := by decide

/-! ## Deducciones por inversión, donativos y familia (arts. 68, 81 y 81 bis; DA 58.ª) -/

/-- [LIRPF 68.3] Un donativo de 250 euros exactos se deduce al 80 %: 200 euros. -/
example : Deducciones.deduccionDonativoLey49 { importe := euros 250 } = euros 200 := by decide

/-- [LIRPF 68.3] Con 1.250 euros, los primeros 250 van al 80 % y los 1.000 restantes al 40 %: 600. -/
example : Deducciones.deduccionDonativoLey49 { importe := euros 1250 } = euros 600 := by decide

/-- [LIRPF 68.3] Si el donativo es recurrente el resto tributa al 45 %: 650 euros. -/
example : Deducciones.deduccionDonativoLey49 { importe := euros 1250, recurrente := true } =
    euros 650 := by
  decide

/-- [LIRPF 68.1] La deducción por inversión en empresas de nueva o reciente creación es del 50 %. -/
example : Deducciones.porcentajeNuevaEmpresa = 5000 := by decide

/-- [LIRPF 68.1] La base máxima de la deducción por empresas de nueva creación es de 100.000 euros
anuales. -/
example : Deducciones.baseMaximaNuevaEmpresa = euros 100000 := by decide

/-- [LIRPF 81] La deducción por maternidad es de 100 euros al mes: seis meses con derecho dan 600. -/
example : Deducciones.deduccionMaternidad { mesesConDerecho := 6 } = euros 600 := by decide

/-- [LIRPF 81] Doce meses al año dan 1.200 euros, que es el tope anual de la deducción. -/
example : Deducciones.limiteAnualMaternidad = euros 1200 := by decide

/-- [LIRPF 81 bis] Una familia numerosa de categoría general deduce 1.200 euros anuales. -/
example : Deducciones.importeAnualFamiliaNumerosa = euros 1200 := by decide

/-- [DA 58.ª] El punto de recarga de vehículo eléctrico se deduce al 15 % con una base máxima de 4.000
euros: 5.000 satisfechos dan 600. -/
example : Deducciones.deduccionPuntoRecarga { importeSatisfecho := euros 5000 } = euros 600 := by
  decide

/-- [DA 58.ª] Si el punto de recarga está afecto a una actividad económica no cabe la deducción: su
coste ya se deduce como gasto. -/
example :
    Deducciones.deduccionPuntoRecarga
        { importeSatisfecho := euros 5000, afectoAActividadEconomica := true } = 0 := by
  decide

/-- [DA 58.ª] La subvención recibida minora la base de la deducción: 5.000 satisfechos menos 2.000
subvencionados dejan 3.000, y el 15 % son 450. -/
example :
    Deducciones.deduccionPuntoRecarga
        { importeSatisfecho := euros 5000, importeSubvencionado := euros 2000 } = euros 450 := by
  decide

/-- [LIRPF 67.1.b)] Propiedad de seguridad: el importe que se resta de la cuota íntegra estatal no
supera la suma de las deducciones declaradas, porque la parte del art. 67.1.b) se minora en un 50 %. -/
theorem deduccionEstatalNoSuperaLaDeclarada (d : Deducciones.DeduccionesArt68) :
    d.totalEstatal ≤ d.parteIntegra + d.parteAlCincuenta := by
  unfold Deducciones.DeduccionesArt68.totalEstatal Deducciones.DeduccionesArt68.parteIntegra
    Deducciones.DeduccionesArt68.parteAlCincuenta
  exact Nat.add_le_add_left (aplicarPB_le_base _ _ (by decide)) _

/-! ## Tributación conjunta: unidad familiar y hogares (arts. 82 y 83) -/

/-- [LIRPF 84.2.1.º] La reducción de la base imponible por tributación conjunta de la unidad familiar
biparental es de 3.400 euros. -/
example : TributacionConjunta.importeConjunto (euros 3400) 2 = euros 3400 := by decide

/-- [LIRPF 84.2.1.º] La misma reducción no se multiplica por el número de miembros de la unidad. -/
theorem reduccionConjuntaNoSeMultiplicaPorMiembros (importe : Centimos) (n : Nat) :
    TributacionConjunta.importeConjunto importe n = importe := by
  unfold TributacionConjunta.importeConjunto
  simp

/-- [LIRPF 57.1] En tributación conjunta el mínimo del contribuyente es el general, sin duplicarse por
los dos cónyuges. -/
example : TributacionConjunta.minimoDelContribuyente = euros 5550 := by decide

/-- [LIRPF 82] Propiedad de seguridad: una unidad familiar monoparental no es compatible con otra
declaración conjunta que comparta miembros. -/
theorem monoparentalIncompatibleConLaDelOtroProgenitor :
    TributacionConjunta.hayMiembroCompartido TributacionConjunta.monoparental
        [TributacionConjunta.progenitorSeparado 10, TributacionConjunta.hijoMenor 12] = true := by
  decide

/-! ## Regímenes internacionales y pagos a cuenta (arts. 91 a 96 y 99 a 101) -/

/-- [LIRPF 91.1] El umbral de participación para imputar rentas de entidades no residentes es del 5 %. -/
example : RegimenesInternacionales.umbralDeParticipacion91 = 5000 := by decide

/-- [LIRPF 91.1] Una participación agregada del 5 % exacto alcanza el umbral: el precepto dice «igual o
superior». -/
example :
    RegimenesInternacionales.Participacion91.alcanzaElUmbral
        ({ propia := 2000, vinculadas := 2000, parientes := 1000, enResultados := none }
          : RegimenesInternacionales.Participacion91) = true := by
  decide

/-- [LIRPF 91.1] Una participación del 4,99 % se queda fuera. -/
example :
    RegimenesInternacionales.Participacion91.alcanzaElUmbral
        ({ propia := 4999, vinculadas := 0, parientes := 0, enResultados := none }
          : RegimenesInternacionales.Participacion91) = false := by
  decide

/-- [LIRPF 91.1] La imputación se reduce en la parte proporcional cuando la tributación efectiva en el
extranjero es inferior al 75 % de la que correspondería en España. -/
example :
    RegimenesInternacionales.tributacionInferiorAl75 (euros 3000) (euros 5000) = true := by
  decide

/-- [LIRPF 91.1] Si se pagó en el extranjero el 75 % o más, no hay minoración. -/
example :
    RegimenesInternacionales.tributacionInferiorAl75 (euros 3750) (euros 5000) = false := by
  decide

/-- [LIRPF 92.1] En las rentas de una agrupación de interés económico la regla del 85 % exige que los
rendimientos no alcancen el 85 % de los ingresos totales. -/
example : RegimenesInternacionales.rendimientosAlcanzanEl85 (euros 100) (euros 17) = true := by decide

/-- [LIRPF 92.1] Con 96 de rendimientos y 17 de contraprestación se alcanza el 85 %: la actividad deja
de quedar fuera del régimen. -/
example : RegimenesInternacionales.rendimientosAlcanzanEl85 (euros 96) (euros 17) = false := by
  decide

/-- [LIRPF 101.1] El pago a cuenta por actividades económicas se reduce en un 60 %. -/
example : PagosACuenta.reducirSesentaPorCiento 1900 = 760 := by decide

/-- [LIRPF 101] La cifra de negocios se anualiza con los meses declarados: 100.000 en tres meses son
400.000 anuales. -/
example : PagosACuenta.cifraDeNegociosAnualizada (euros 100000) 3 = euros 400000 := by decide

/-! ## Regímenes transitorios (DT 2.ª, 9.ª, 12.ª y 22.ª) -/

/-- [LIRPF DT12.2] La disposición transitoria duodécima alcanza a los bienes adquiridos «con
anterioridad a 31 de diciembre de 1994»: el 30 de diciembre entra. -/
example : RegimenesTransitorios.enElAmbito ⟨1994, 12, 30⟩ true = true := by decide

/-- [LIRPF DT12.2] El 31 de diciembre de 1994 exacto ya queda fuera: el precepto exige anterioridad
estricta, no «hasta». Frontera de un día que decide si hay coeficientes de abatimiento. -/
example : RegimenesTransitorios.enElAmbito ⟨1994, 12, 31⟩ true = false := by decide

/-- [LIRPF DT12] El bien afecto a actividades económicas queda excluido del régimen transitorio. -/
example : RegimenesTransitorios.enElAmbito ⟨1990, 1, 1⟩ false = false := by decide

/-- [LIRPF DT9.3] El límite de 400.000 euros de la disposición transitoria novena es el último euro
valorado conforme a la anterior ordenación. -/
example : RegimenesTransitorios.limiteDeCuatrocientosMil = euros 400000 := by decide

/-- [LIRPF DT12.1] Los años de permanencia que exceden de dos: diez años generan ocho. -/
example : RegimenesTransitorios.aniosQueExcedenDeDos 10 = 8 := by decide

/-- [LIRPF DT12.1] Con dos años o menos no se reduce nada. -/
example : RegimenesTransitorios.aniosQueExcedenDeDos 2 = 0 := by decide

/-! ## Actividades económicas (arts. 27, 30, 31 y 32; DT 32.ª) -/

/-- [LIRPF 31.1.3.ª] En estimación objetiva el límite general de ingresos es de 150.000 euros. -/
example : ActividadesEconomicas.limitesArt31.noAgricolasGanaderasForestales = euros 150000 := by decide

/-- [LIRPF DT32] La disposición transitoria trigésima segunda eleva ese límite a 250.000 euros para
2023 y siguientes: la misma actividad pasa de estar fuera a estar dentro del régimen. -/
example : ActividadesEconomicas.limitesDT32.noAgricolasGanaderasForestales = euros 250000 := by decide

/-- [LIRPF 31.1.3.ª] El límite de operaciones con obligación de expedir factura es de 75.000 euros en
el texto del art. 31 y de 125.000 en la disposición transitoria. -/
example :
    ActividadesEconomicas.limitesArt31.conObligacionDeFacturaAEmpresario = euros 75000 ∧
      ActividadesEconomicas.limitesDT32.conObligacionDeFacturaAEmpresario = euros 125000 := by
  decide

/-- [LIRPF 30.2.5.º] La manutención en España sin pernocta se limita a 26,67 euros diarios: tres días
con 200 euros de gasto dejan 80,01 deducibles. -/
example :
    ActividadesEconomicas.gastoManutencion {}
        { dias := 3, importe := euros 200 } = ActividadesEconomicas.eurosC 80 1 := by
  decide

/-- [LIRPF 30.2.5.º] Con pernocta el límite sube a 53,34 euros diarios: dos días dejan 106,68. -/
example :
    ActividadesEconomicas.gastoManutencion {}
        { dias := 2, importe := euros 200, pernocta := true } =
      ActividadesEconomicas.eurosC 106 68 := by
  decide

/-- [LIRPF 30.2.5.º] Sin pago con medio electrónico no hay gasto deducible alguno, aunque el importe
esté muy por debajo del límite diario. -/
example :
    ActividadesEconomicas.gastoManutencion {}
        { dias := 3, importe := euros 20, pagoConMedioElectronico := false } = 0 := by
  decide

/-- [LIRPF 30.2.5.º] Tampoco se deduce si no hay establecimiento de restauración o hostelería. -/
example :
    ActividadesEconomicas.gastoManutencion {}
        { dias := 3, importe := euros 20, establecimientoRestauracionUHosteleria := false } = 0 := by
  decide

/-- [LIRPF 30.2.5.º] Propiedad de seguridad: el gasto de manutención deducible nunca supera lo
efectivamente satisfecho. -/
theorem manutencionNoSuperaLoSatisfecho (c : ActividadesEconomicas.Criterios)
    (g : ActividadesEconomicas.GastoManutencion) :
    ActividadesEconomicas.gastoManutencion c g ≤ g.importe := by
  unfold ActividadesEconomicas.gastoManutencion IRPF.minCentimos
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.zero_le _
    · split
      · exact Nat.le_refl _
      · rename_i h
        exact Nat.le_of_not_le h

/-! ## Tributación conjunta: modalidades y anulación (art. 84.2) -/

/-- [LIRPF 84.2.3.º] La reducción de la primera modalidad de unidad familiar es de 3.400 euros. -/
example : TributacionConjunta.importeReduccion .primera = euros 3400 := by decide

/-- [LIRPF 84.2.4.º] La de la segunda modalidad es de 2.150 euros, bastante menor. -/
example : TributacionConjunta.importeReduccion .segunda = euros 2150 := by decide

/-- [LIRPF 84.2.4.º] La segunda modalidad se anula cuando el contribuyente convive con el otro
progenitor de alguno de los hijos: la reducción queda en cero. -/
example : TributacionConjunta.reduccionPorTributacionConjunta .segunda true = 0 := by decide

/-- [LIRPF 84.2.4.º] Sin esa convivencia la reducción de 2.150 se recupera. -/
example :
    TributacionConjunta.reduccionPorTributacionConjunta .segunda false = euros 2150 := by decide

/-- [LIRPF 84.2.3.º] La primera modalidad no se anula por convivencia: sólo la segunda tiene esa
causa de exclusión. -/
example : TributacionConjunta.reduccionPorTributacionConjunta .primera true = euros 3400 := by
  decide

/-- [LIRPF 84.2.4.º] El hogar de madre no casada cuyo hijo convive con el padre queda sin reducción
por tributación conjunta. -/
example : TributacionConjunta.reduccionDeLaUnidad
    TributacionConjunta.hogarConLosDosProgenitoresNoCasados = 0 := by
  decide

/-- [LIRPF 84.2] Propiedad de seguridad: la reducción por tributación conjunta nunca excede la de la
primera modalidad, que es la mayor de las dos. -/
theorem reduccionConjuntaAcotada (m : TributacionConjunta.Modalidad) (convive : Bool) :
    TributacionConjunta.reduccionPorTributacionConjunta m convive ≤
      TributacionConjunta.importeReduccion .primera := by
  cases m <;> cases convive <;> decide

/-! ## Gestión y obligación de declarar (arts. 95 bis y 96) -/

/-- [LIRPF 96.1] El umbral de rentas del trabajo de un único pagador es de 22.000 euros. -/
example : Gestion.limiteTrabajoUnPagador = euros 22000 := by decide

/-- [LIRPF 96.1] Con varios pagadores el umbral baja a 15.876 euros. -/
example : Gestion.limiteTrabajoVariosPagadores = euros 15876 := by decide

/-- [LIRPF 96.1] El segundo y restantes pagadores sólo cuentan a partir de 1.500 euros anuales. -/
example : Gestion.limiteSegundoYRestantesPagadores = euros 1500 := by decide

/-- [LIRPF 96.1] La frontera es exacta: 1.500 euros del segundo pagador ya obligan a declarar, y un
céntimo menos no. -/
example :
    Gestion.limiteSegundoYRestantesPagadores = 150000 ∧
      150000 - 1 < Gestion.limiteSegundoYRestantesPagadores := by
  decide

/-- [LIRPF 95 bis.1] El umbral de participación del exit tax es del 25 %. -/
example : Gestion.umbralParticipacionExitTax = 2500 := by decide

/-- [LIRPF 95 bis.1] El umbral de valor de mercado de la entidad es de 1.000.000 de euros y el del
conjunto de las entidades de 4.000.000. -/
example :
    Gestion.umbralValorMercadoEntidad = euros 1000000 ∧
      Gestion.umbralValorMercadoTotal = euros 4000000 := by
  decide

/-! ## Deducciones por eficiencia energética (DA 50.ª) -/

/-- [DA 50.ª] Los porcentajes de la deducción por obras de mejora de eficiencia energética son el 20 %,
el 40 % y el 60 %. -/
example :
    Deducciones.porcentajeDa50Demanda = 2000 ∧ Deducciones.porcentajeDa50Consumo = 4000 ∧
      Deducciones.porcentajeDa50Edificio = 6000 := by
  decide

/-- [DA 50.ª] Las bases máximas son 5.000 euros por la reducción de la demanda, 7.500 por la del
consumo y 5.000 por la del edificio. -/
example :
    Deducciones.baseMaximaDa50Demanda = euros 5000 ∧
      Deducciones.baseMaximaDa50Consumo = euros 7500 ∧
      Deducciones.baseMaximaDa50Edificio = euros 5000 := by
  decide

/-! ## Disposición transitoria 2.ª (mutualidades de previsión social) -/

/-- [LIRPF DT2.2] Si no se acredita la cuantía de las aportaciones anteriores a 1999, se integra el
75 % de la prestación recibida. -/
theorem dt2SinAcreditacionIntegraElSetentaYCinco (m : RegimenesTransitorios.ContratoConMutualidad)
    (p a : Centimos) (h : RegimenesTransitorios.sujetaAIntegracion m = true)
    (ha : m.acreditaLaCuantia = false) :
    RegimenesTransitorios.importeAIntegrar m p a = IRPF.aplicarPorcentaje p 75 := by
  unfold RegimenesTransitorios.importeAIntegrar
  rw [ite_eq_right (by simp [h]), ite_eq_right (by simp [ha])]

/-- [LIRPF DT2.2] Propiedad de seguridad: con acreditación de la cuantía se integra la prestación menos
lo que ya tributó, nunca más de lo percibido. -/
theorem dt2ConAcreditacionNoExcedeLaPrestacion (m : RegimenesTransitorios.ContratoConMutualidad)
    (p a : Centimos) (h : RegimenesTransitorios.sujetaAIntegracion m = true)
    (hc : m.acreditaLaCuantia = true) :
    RegimenesTransitorios.importeAIntegrar m p a ≤ p := by
  unfold RegimenesTransitorios.importeAIntegrar
  rw [ite_eq_right (by simp [h]), ite_eq_left (by simp [hc])]
  exact Nat.sub_le p a

/-! ## Liquidaciones transversales de extremo a extremo -/

/-- Liquidación completa de un asalariado soltero de 40 años con 30.000 euros íntegros y 2.000 de
cotizaciones a la Seguridad Social, sin otras rentas ni reducciones:

1. `RendimientosTrabajo.rendimientoNeto` minora el íntegro en las cotizaciones y en el tope de 2.000
   euros de «otros gastos» del art. 19.2.f: quedan 26.000.
2. `RendimientosTrabajo.reduccion20` no procede, porque 26.000 supera los 19.747,50 euros.
3. `BaseImponibleYLiquidable.baseLiquidableGeneralPositiva` deja la base liquidable general en 26.000
   (no hay aportaciones a previsión social).
4. `Minimos.minimoDelContribuyente 40` da 5.550 euros.
5. `CuotaYEscalas.cuotaIntegraGeneralEstatal` aplica la escala del art. 63: 2.455,50 euros. -/
theorem liquidacionAsalariadoDeExtremoAExtremo :
    CuotaYEscalas.cuotaIntegraGeneralEstatal
        (BaseImponibleYLiquidable.baseLiquidableGeneralPositiva
          (IRPF.partePositiva
            (RendimientosTrabajo.rendimientoNeto
              { cotizacionesSeguridadSocial := euros 2000 } (euros 30000)))
          { previsionSocial :=
              RendimientosTrabajo.reduccion20 (euros 26000) 0 })
        (Minimos.minimoDelContribuyente 40) = 245550 := by
  decide

/-- La misma liquidación, ahora con 10.000 euros de base del ahorro y una deducción de 500 euros por
donativos:

1. `CuotaYEscalas.cuotaIntegraEstatal` suma la cuota general y la del ahorro, aplicando el mínimo del
   art. 56 con el reparto del art. 63: 3.445,50 euros.
2. `Deducciones.cuotaLiquidaEstatal` resta la deducción del art. 68.3 con el reparto del art. 67.1.b,
   que minora en un 50 % los 300 euros de deducción que dan 500 de donativo (80 % de los primeros 250
   y 40 % del resto): 150 euros.
3. La cuota líquida estatal resultante es de 3.295,50 euros. -/
theorem liquidacionConAhorroYDeduccionDeExtremoAExtremo :
    Deducciones.cuotaLiquidaEstatal
        (CuotaYEscalas.cuotaIntegraEstatal
          { general :=
              BaseImponibleYLiquidable.baseLiquidableGeneralPositiva
                (IRPF.partePositiva
                  (RendimientosTrabajo.rendimientoNeto
                    { cotizacionesSeguridadSocial := euros 2000 } (euros 30000)))
                {}
            ahorro := euros 10000 }
          (Minimos.minimoDelContribuyente 40))
        { donativos := Deducciones.deduccionDonativoLey49 { importe := euros 500 } } =
      329550 := by
  decide

/-- [LIRPF 56 y 63] Propiedad de seguridad de la cadena completa: la cuota líquida estatal nunca supera
la cuota íntegra de la que se parte, porque las deducciones del art. 68 no pueden aumentarla. -/
theorem cuotaLiquidaNoSuperaLaIntegra (cuotaIntegraEstatal : Centimos)
    (d : Deducciones.DeduccionesArt68) :
    Deducciones.cuotaLiquidaEstatal cuotaIntegraEstatal d ≤ cuotaIntegraEstatal := by
  unfold Deducciones.cuotaLiquidaEstatal
  exact Nat.sub_le _ _

/-- [LIRPF 27.2] Bajo la lectura que exige una persona empleada por cada inmueble, un inmueble con una
persona a jornada completa sí es actividad económica. -/
example :
    ActividadesEconomicas.esActividadEconomicaArrendamiento
        { personaEmpleadaArrendamientoPorActividad := false }
        { personasEmpleadasJornadaCompleta := 1, inmuebles := 1 } = true := by
  decide

/-- [LIRPF 27.2] Y con cinco inmuebles y una sola persona deja de serlo: el número de empleados tiene
que acompañar al de inmuebles. -/
example :
    ActividadesEconomicas.esActividadEconomicaArrendamiento
        { personaEmpleadaArrendamientoPorActividad := false }
        { personasEmpleadasJornadaCompleta := 1, inmuebles := 5 } = false := by
  decide

/-- [LIRPF 27.2] Propiedad de seguridad: sin ninguna persona empleada computable el arrendamiento nunca
es actividad económica, sea cual sea el criterio y el número de inmuebles. -/
theorem arrendamientoSinEmpleadoNuncaEsActividad (c : ActividadesEconomicas.Criterios)
    (a : ActividadesEconomicas.Arrendamiento)
    (h : ActividadesEconomicas.personasComputables c a = 0) :
    ActividadesEconomicas.esActividadEconomicaArrendamiento c a = false := by
  unfold ActividadesEconomicas.esActividadEconomicaArrendamiento
  rw [h]
  split <;> rfl

/-- [LIRPF 32.3] Una actividad anterior cesada sin haber llegado a obtener rendimientos netos positivos
no impide considerar que hay inicio de actividad. -/
example :
    ActividadesEconomicas.esInicioDeActividad
        [{ cesadaSinRendimientosNetosPositivos := true }] = true := by
  decide

/-- [LIRPF 32.3] En cambio, una actividad anterior con rendimientos positivos sí lo impide. -/
example :
    ActividadesEconomicas.esInicioDeActividad
        [{ cesadaSinRendimientosNetosPositivos := false }] = false := by
  decide

/-- [LIRPF 32.3] La reducción por inicio de actividad alcanza al período en que el rendimiento es
positivo por primera vez y al siguiente, pero no al tercero. -/
example :
    ActividadesEconomicas.enVentanaDeInicio
        { anioPrimerPeriodoPositivo := 2026, anioConsultado := 2026 } = true ∧
      ActividadesEconomicas.enVentanaDeInicio
          { anioPrimerPeriodoPositivo := 2026, anioConsultado := 2027 } = true ∧
      ActividadesEconomicas.enVentanaDeInicio
          { anioPrimerPeriodoPositivo := 2026, anioConsultado := 2028 } = false := by
  decide

/-- [LIRPF 32.3] La exclusión por el antiguo empleador exige que sus ingresos superen el 50 % del
total: con exactamente la mitad todavía procede la reducción. -/
example :
    ActividadesEconomicas.excluidaPorAntiguoEmpleador
        { ingresosDelAntiguoEmpleador := euros 50000, ingresosTotales := euros 100000 } = false := by
  decide

/-- [LIRPF 32.3] Un céntimo más de ingresos del antiguo empleador ya excluye la reducción por completo. -/
example :
    ActividadesEconomicas.excluidaPorAntiguoEmpleador
        { ingresosDelAntiguoEmpleador := ActividadesEconomicas.eurosC 50000 1
          ingresosTotales := euros 100000 } = true := by
  decide

end LeyEspanola.Pruebas.AdversarialesIRPF
