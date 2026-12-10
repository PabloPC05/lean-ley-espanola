import LeyEspanola.LGT.ReglamentoGestionInspeccion

/-!
# Pruebas adversariales de la duración del procedimiento inspector y de las actas del RGAT

Casos límite, trampas jurídicas y propiedades de seguridad sobre
`LeyEspanola/LGT/ReglamentoGestionInspeccion.lean` (Real Decreto 1065/2007, de 27 de julio, por el
que se aprueba el Reglamento General de las actuaciones y los procedimientos de gestión e inspección
tributaria, texto consolidado de 07/10/2026, `BOE-A-2007-15984`). Cada caso se escribe contra el
texto oficial, no contra los `example` del módulo probado: se busca la frontera exacta —la
interrupción justificada que cabe entera y la que se recorta, el período de cortesía de seis días
frente al de siete, el período que se recorta al tope y el que se deniega— y la propiedad que debe
valer para todo dato (las interrupciones acotadas frente a las dilaciones sin tope, el recorte que
agota exactamente los sesenta días, la interrupción que vale aunque la superación del plazo no se
haya comunicado).

Los bloques siguen los preceptos del encargo:

1. Art. 102.2: el cómputo del plazo con descuento de interrupciones y dilaciones, con su aritmética
   saturada.
2. Art. 103: las siete causas de interrupción justificada (la letra a) desdoblada en peticiones
   internas, de seis meses, y a otros Estados, de doce) y el doble tope independiente de la letra b).
3. Art. 104: las nueve dilaciones, ninguna con tope, y su descuento entero.
4. Art. 103 frente al art. 104: el contraste entre lo acotado y lo no acotado.
5. Arts. 184.1 y 184.2: los períodos de cortesía, de siete a sesenta días, con el recorte al tope
   conjunto y la denegación notificada antes del inicio.
6. Art. 184.3: el efecto interruptivo de las actuaciones posteriores al plazo máximo y la
   comunicación de su superación.
7. Arts. 185.2 y siguientes: la firma del acta, la disconformidad, la suspensión del plazo y las
   garantías del acta con acuerdo.

Criterio de las fronteras: el Reglamento usa «un mínimo de 7 días naturales», «no podrán exceder en
su conjunto de 60 días naturales», «inferior a 7 días», «sin que la interrupción ... pueda exceder de
seis meses», «este plazo será de 12 meses». El límite queda **dentro** del efecto cuando el texto
dice «mínimo», «hasta» o «no exceder» (el período de siete días se concede, el de sesenta cabe y la
interrupción de seis meses se descuenta entera) y **fuera** cuando dice «inferior a» o «exceder de»
(la solicitud de seis días no se concede, el período de sesenta y uno se recorta y el mes séptimo de
una petición interna ya no se descuenta). Los casos de frontera que admiten dos lecturas llevan el
comentario que fija la aplicada.

Composición de la cortesía: el módulo probado separa la comprobación de requisitos
(`periodoDeCortesiaProcede`: los tres del art. 184.2 más el mínimo de siete días) del cálculo de los
días (`diasDeCortesiaConcedidos`: denegación expresa, tope conjunto y recorte), de modo que la
aplicación de los requisitos al resultado queda en el llamante. Las comprobaciones de esta parte del
bloque 5 usan `cortesiaDisfrutada`, que es esa composición, para no dar por concedida una solicitud
que el art. 184.2, párrafo cuarto, tiene por automáticamente denegada por durar menos de siete días
naturales; las comprobaciones de las dos funciones por separado van antes, para fijar sus fronteras.

Lo que el módulo probado no declara y estas pruebas no pueden comprobar: el art. 184.2, párrafo
quinto, permite que la notificación expresa de la concesión fije «un plazo distinto al solicitado»,
sin decir en qué sentido ni con qué límite; el módulo no lo modela. Y el art. 184.2, párrafo tercero,
dice que incumplidos los requisitos «el órgano actuante podrá denegar la solicitud», facultad
potestativa que el módulo reduce a que la solicitud no proceda.

Cobertura: 143 comprobaciones `example ... := by decide` y 30 teoremas en siete bloques, más cinco
definiciones de apoyo (los dos períodos de cortesía de referencia, la composición de la cortesía
disfrutada y las dos enumeraciones de causas con las que se comprueba que el módulo recoge todas las
letras de los arts. 103 y 104). De los 30 teoremas, uno —`min_del_mismo_tope_es_monotono`— es el
lema aritmético que sostiene la monotonía del art. 103.
-/

namespace LeyEspanola.Pruebas.AdversarialesRGAT

open LeyEspanola LGT
open LeyEspanola.LGT.ReglamentoGestionInspeccion

/-! ## Instrumentos de prueba -/

/-- Período de cortesía que cumple los tres requisitos del art. 184.2 y no ha sido denegado de forma
expresa: el caso base contra el que se mide la frontera de los siete días y el tope de sesenta. -/
def cortesiaValida (dias : Nat) : PeriodoDeCortesia :=
  ⟨dias, true, true, true, false⟩

/-- Período de cortesía que cumple los requisitos del art. 184.2 pero cuya denegación se notificó de
forma expresa antes de que se iniciase, que es la única salida de la concesión automática. -/
def cortesiaDenegada (dias : Nat) : PeriodoDeCortesia :=
  ⟨dias, true, true, true, true⟩

/-- Días de cortesía efectivamente disfrutados: los que concede `diasDeCortesiaConcedidos` solo si la
solicitud cumple además los requisitos del art. 184.2 y dura al menos siete días naturales, que el
párrafo cuarto del precepto exige para no tenerla por automáticamente denegada. -/
def cortesiaDisfrutada (periodos : List PeriodoDeCortesia) (p : PeriodoDeCortesia)
    (c : Criterios := {}) : Nat :=
  if periodoDeCortesiaProcede p then diasDeCortesiaConcedidos periodos p c else 0

/-- Las siete causas de interrupción justificada del art. 103: la letra a) desdoblada en la petición
interna y la formulada a otro Estado, la letra b) y las letras c) a f). -/
def causasDeInterrupcion : List CausaDeInterrupcionJustificada :=
  [.peticionAOtroOrgano, .peticionAOtroEstado, .asistenciaMutua,
   .indiciosDeDelitoContraLaHaciendaPublica, .actuacionesJudicialesPenales, .fuerzaMayor,
   .conflictoDeCompetencias]

/-- Las nueve causas de dilación del art. 104, en el orden de sus letras a) a i). -/
def causasDeDilacion : List CausaDeDilacion :=
  [.documentosRequeridosNoAtendidos, .documentosAportadosTrasLaAudiencia,
   .ampliacionOAplazamientoConcedidos, .paralizacionPorElObligado,
   .retrasoEnLaNotificacionDeLaPropuesta, .declaracionesComplementariasOSustitutivas,
   .librosRegistroNoPresentados, .retrasoPorLaDisposicionAdicionalTercera,
   .librosRegistroNoLlevadosEnLaSedeElectronica]

/-! ## Bloque 1. Art. 102.2: el cómputo con interrupciones y dilaciones -/

/-- [RGAT 102.2] Descontar interrupciones y dilaciones nunca alarga el plazo: el cómputo es monótono
a la baja en los días descontados. -/
theorem descontar_mas_nunca_alarga_el_computo (total internos externos dilacionInterna dilacionExterna : Nat)
    (h1 : internos ≤ externos) (h2 : dilacionInterna ≤ dilacionExterna) :
    diasComputablesDelProcedimiento total externos dilacionExterna
      ≤ diasComputablesDelProcedimiento total internos dilacionInterna := by
  unfold diasComputablesDelProcedimiento
  omega

/-- [RGAT 102.2] La interrupción y la dilación se suman: descontar seis días de interrupción y diez
de dilación deja el mismo plazo computable que descontar dieciséis de una sola vez. -/
theorem la_interrupcion_y_la_dilacion_se_suman_al_descontarse (total interrumpidos dilatados : Nat) :
    diasComputablesDelProcedimiento total interrumpidos dilatados
      = diasComputablesDelProcedimiento total (interrumpidos + dilatados) 0 := by
  unfold diasComputablesDelProcedimiento
  omega

/-- [RGAT 102.2] Mientras quede plazo, cada día más de dilación descuenta exactamente un día del
cómputo: el descuento no tiene efecto de salto. -/
theorem un_dia_mas_de_dilacion_descuenta_un_dia (total interrumpidos dilatados : Nat)
    (h : interrumpidos + dilatados < total) :
    diasComputablesDelProcedimiento total interrumpidos (dilatados + 1) + 1
      = diasComputablesDelProcedimiento total interrumpidos dilatados := by
  unfold diasComputablesDelProcedimiento
  omega

example : diasComputablesDelProcedimiento 100 0 0 = 100 := by decide
example : diasComputablesDelProcedimiento 100 6 0 = 94 := by decide
example : diasComputablesDelProcedimiento 100 0 10 = 90 := by decide
example : diasComputablesDelProcedimiento 100 6 10 = 84 := by decide
example : diasComputablesDelProcedimiento 100 0 100 = 0 := by decide
example : diasComputablesDelProcedimiento 100 60 60 = 0 := by decide
example : diasComputablesDelProcedimiento 0 0 0 = 0 := by decide
example : diasComputablesDelProcedimiento 12 6 6 = 0 := by decide
example : diasComputablesDelProcedimiento 12 6 5 = 1 := by decide
example : diasComputablesDelProcedimiento 181 0 60 = 121 := by decide
example : diasComputablesDelProcedimiento 730 6 12 = 712 := by decide

/-! ## Bloque 2. Art. 103: las interrupciones justificadas y sus topes de seis y doce meses -/

/-- [RGAT 103] Solo las dos peticiones de la letra a) y la asistencia mutua de la letra b) tienen
tope en meses; las causas de las letras c) a f) se descuentan por el tiempo que duren. -/
theorem solo_la_letra_a_y_la_letra_b_tienen_tope (c : CausaDeInterrupcionJustificada)
    (h : topeDeInterrupcionMeses c ≠ none) :
    c = .peticionAOtroOrgano ∨ c = .peticionAOtroEstado ∨ c = .asistenciaMutua := by
  cases c <;> simp [topeDeInterrupcionMeses] at h ⊢

/-- [RGAT 103.a)] La interrupción que cabe entera dentro de su tope se descuenta entera: con seis
meses o menos, la petición a otro órgano no se recorta. -/
theorem la_interrupcion_que_cabe_se_descuenta_entera (c : CausaDeInterrupcionJustificada) {meses tope : Nat}
    (h : topeDeInterrupcionMeses c = some tope) (hm : meses ≤ tope) :
    mesesDeInterrupcionComputables c meses = meses := by
  unfold mesesDeInterrupcionComputables
  rw [h]
  exact Nat.min_eq_left hm

/-- [RGAT 103.c)] Sin tope legal, la interrupción por indicios de delito se descuenta por los meses
que dure, sean los que sean. -/
theorem la_causa_sin_tope_se_descuenta_entera (c : CausaDeInterrupcionJustificada) {meses : Nat}
    (h : topeDeInterrupcionMeses c = none) :
    mesesDeInterrupcionComputables c meses = meses := by
  unfold mesesDeInterrupcionComputables
  rw [h]

/-- `min` es monótona en el primer argumento: si el tope es mayor que el primer sumando, manda el
sumando, y si no, manda el tope. Lema auxiliar de las pruebas. -/
theorem min_del_mismo_tope_es_monotono {a b tope : Nat} (h : a ≤ b) :
    Nat.min a tope ≤ Nat.min b tope := by
  by_cases hta : tope ≤ a
  · simp only [Nat.min_eq_right hta]
    exact Nat.le_min.mpr ⟨Nat.le_trans hta h, Nat.le_refl tope⟩
  · have hat : a ≤ tope := Nat.le_of_lt (Nat.lt_of_not_le hta)
    simp only [Nat.min_eq_left hat]
    exact Nat.le_min.mpr ⟨h, hat⟩

/-- [RGAT 103] La interrupción computable crece con los meses transcurridos: no hay saltos ni
recortes ocultos más allá del tope de cada causa. -/
theorem la_interrupcion_computable_crece_con_los_meses (c : CausaDeInterrupcionJustificada)
    {a b : Nat} (h : a ≤ b) :
    mesesDeInterrupcionComputables c a ≤ mesesDeInterrupcionComputables c b := by
  cases c <;>
    simp only [mesesDeInterrupcionComputables, topeDeInterrupcionMeses] <;>
    first
      | exact h
      | exact min_del_mismo_tope_es_monotono h

/-- [RGAT 103.a)] El tope de la petición formulada a otro Estado es exactamente el doble del tope de
la petición interna: seis meses frente a doce dentro de la misma letra a). -/
theorem el_tope_de_otro_estado_duplica_el_interno :
    topeDeInterrupcionMeses .peticionAOtroEstado
      = (topeDeInterrupcionMeses .peticionAOtroOrgano).map (fun tope => 2 * tope) := by decide

/-- [RGAT 103.b)] La asistencia mutua tiene el mismo tope de doce meses que la solicitud formulada a
otro Estado por la letra a): el texto no distingue entre ambas cifras. -/
theorem el_tope_de_la_asistencia_mutua_es_el_de_doce_meses :
    topeDeInterrupcionMeses .asistenciaMutua = topeDeInterrupcionMeses .peticionAOtroEstado := by decide

example : topeDeInterrupcionMeses .peticionAOtroOrgano = some 6 := by decide
example : topeDeInterrupcionMeses .peticionAOtroEstado = some 12 := by decide
example : topeDeInterrupcionMeses .asistenciaMutua = some 12 := by decide
example : topeDeInterrupcionMeses .indiciosDeDelitoContraLaHaciendaPublica = none := by decide
example : topeDeInterrupcionMeses .actuacionesJudicialesPenales = none := by decide
example : topeDeInterrupcionMeses .fuerzaMayor = none := by decide
example : topeDeInterrupcionMeses .conflictoDeCompetencias = none := by decide
example : causasDeInterrupcion.length = 7 := by decide
example : (causasDeInterrupcion.filter (fun c => (topeDeInterrupcionMeses c).isSome)).length
    = 3 := by decide
example : mesesDeInterrupcionComputables .peticionAOtroOrgano 0 = 0 := by decide
example : mesesDeInterrupcionComputables .peticionAOtroOrgano 5 = 5 := by decide
example : mesesDeInterrupcionComputables .peticionAOtroOrgano 6 = 6 := by decide
example : mesesDeInterrupcionComputables .peticionAOtroOrgano 7 = 6 := by decide
example : mesesDeInterrupcionComputables .peticionAOtroOrgano 18 = 6 := by decide
example : mesesDeInterrupcionComputables .peticionAOtroEstado 11 = 11 := by decide
example : mesesDeInterrupcionComputables .peticionAOtroEstado 12 = 12 := by decide
example : mesesDeInterrupcionComputables .peticionAOtroEstado 13 = 12 := by decide
example : mesesDeInterrupcionComputables .asistenciaMutua 0 = 0 := by decide
example : mesesDeInterrupcionComputables .asistenciaMutua 12 = 12 := by decide
example : mesesDeInterrupcionComputables .asistenciaMutua 13 = 12 := by decide
example : mesesDeInterrupcionComputables .indiciosDeDelitoContraLaHaciendaPublica 24 = 24 := by decide
example : mesesDeInterrupcionComputables .actuacionesJudicialesPenales 41 = 41 := by decide
example : mesesDeInterrupcionComputables .fuerzaMayor 13 = 13 := by decide
example : mesesDeInterrupcionComputables .conflictoDeCompetencias 6 = 6 := by decide
example : mesesDeInterrupcionComputables .conflictoDeCompetencias 100 = 100 := by decide

/-! ## Bloque 3. Art. 104: las dilaciones no imputables a la Administración -/

/-- [RGAT 104] La dilación no imputable se descuenta entera aunque dure más que el propio plazo del
procedimiento: el art. 104 no fija tope y el cómputo satura en cero, no en negativo. -/
theorem la_dilacion_puede_consumir_el_procedimiento_entero (c : CausaDeDilacion) :
    diasComputablesDelProcedimiento 100 (mesesDeInterrupcionComputables .peticionAOtroOrgano 100)
      (mesesDeDilacionComputables c 200) = 0 := by
  cases c <;> decide

/-- [RGAT 104] Cada una de las nueve dilaciones del art. 104 se descuenta por los meses que dure, sin
recorte: la función de cómputo es la identidad para las nueve causas. -/
theorem las_nueve_dilaciones_se_descuentan_enteras (meses : Nat) :
    ∀ c ∈ causasDeDilacion, mesesDeDilacionComputables c meses = meses := by
  intro c _
  exact la_dilacion_se_descuenta_entera c meses

/-- [RGAT 104] Ninguna de las nueve letras del art. 104 tiene tope en meses: frente a las causas del
art. 103, que llevan su tope en la propia definición, aquí el filtro no deja ninguna. -/
theorem las_nueve_dilaciones_carecen_de_tope :
    (causasDeDilacion.filter (fun c => (topeDeDilacionMeses c).isSome)).length = 0 := by decide

/-- [RGAT 104] El art. 104 enumera nueve causas de dilación, de la letra a) a la letra i). -/
theorem hay_nueve_causas_de_dilacion : causasDeDilacion.length = 9 := by decide

example : topeDeDilacionMeses .documentosRequeridosNoAtendidos = none := by decide
example : topeDeDilacionMeses .documentosAportadosTrasLaAudiencia = none := by decide
example : topeDeDilacionMeses .ampliacionOAplazamientoConcedidos = none := by decide
example : topeDeDilacionMeses .paralizacionPorElObligado = none := by decide
example : topeDeDilacionMeses .retrasoEnLaNotificacionDeLaPropuesta = none := by decide
example : topeDeDilacionMeses .declaracionesComplementariasOSustitutivas = none := by decide
example : topeDeDilacionMeses .librosRegistroNoPresentados = none := by decide
example : topeDeDilacionMeses .retrasoPorLaDisposicionAdicionalTercera = none := by decide
example : topeDeDilacionMeses .librosRegistroNoLlevadosEnLaSedeElectronica = none := by decide
example : mesesDeDilacionComputables .paralizacionPorElObligado 0 = 0 := by decide
example : mesesDeDilacionComputables .paralizacionPorElObligado 1 = 1 := by decide
example : mesesDeDilacionComputables .paralizacionPorElObligado 24 = 24 := by decide
example : mesesDeDilacionComputables .documentosRequeridosNoAtendidos 6 = 6 := by decide
example : mesesDeDilacionComputables .documentosRequeridosNoAtendidos 7 = 7 := by decide
example : mesesDeDilacionComputables .documentosRequeridosNoAtendidos 120 = 120 := by decide
example : mesesDeDilacionComputables .librosRegistroNoLlevadosEnLaSedeElectronica 1 = 1 := by decide
example : mesesDeDilacionComputables .retrasoPorLaDisposicionAdicionalTercera 999 = 999 := by decide
example : laParalizacionPermiteDeclararLaCaducidad = true := by decide

/-! ## Bloque 4. Art. 103 frente al art. 104: lo acotado y lo no acotado -/

/-- [RGAT 103.a)] [RGAT 104.a)] El retraso del obligado en atender un requerimiento no tiene el tope
de seis meses de la petición que la Administración dirige a otro órgano: son hechos distintos y el
art. 104 no acota ninguno de ellos. -/
theorem el_retraso_del_obligado_no_tiene_el_tope_de_seis_meses :
    (∀ meses, mesesDeInterrupcionComputables .peticionAOtroOrgano meses ≤ 6)
      ∧ (∀ meses, mesesDeDilacionComputables .documentosRequeridosNoAtendidos meses = meses) :=
  ⟨interrupcion_interna_no_supera_seis_meses,
   fun meses => la_dilacion_se_descuenta_entera _ meses⟩

/-- [RGAT 103.b)] [RGAT 104] Los dos topes de doce meses de la asistencia mutua y la dilación del
obligado: el primero recorta y el segundo no, aunque los dos duren lo mismo. -/
theorem los_dos_regimenes_difieren_en_el_mismo_numero :
    (∀ meses, mesesDeInterrupcionComputables .asistenciaMutua meses
        = Nat.min meses 12)
      ∧ (∀ meses, mesesDeDilacionComputables .ampliacionOAplazamientoConcedidos meses = meses) :=
  ⟨fun _ => rfl, fun meses => la_dilacion_se_descuenta_entera _ meses⟩

example : mesesDeInterrupcionComputables .peticionAOtroOrgano 7 = 6 := by decide
example : mesesDeDilacionComputables .documentosRequeridosNoAtendidos 7 = 7 := by decide
example : mesesDeInterrupcionComputables .asistenciaMutua 12 = 12 := by decide
example : mesesDeDilacionComputables .ampliacionOAplazamientoConcedidos 12 = 12 := by decide
example : mesesDeInterrupcionComputables .asistenciaMutua 13 = 12 := by decide
example : mesesDeDilacionComputables .ampliacionOAplazamientoConcedidos 13 = 13 := by decide
example : mesesDeInterrupcionComputables .peticionAOtroOrgano 6
    + mesesDeInterrupcionComputables .asistenciaMutua 12 = 18 := by decide
example : mesesDeInterrupcionComputables .peticionAOtroOrgano 9
    + mesesDeInterrupcionComputables .asistenciaMutua 20 = 18 := by decide
example : diasComputablesDelProcedimiento 100
    (mesesDeInterrupcionComputables .peticionAOtroOrgano 100)
    (mesesDeDilacionComputables .documentosRequeridosNoAtendidos 10) = 84 := by decide

/-! ## Bloque 5. Arts. 184.1 y 184.2: los períodos de cortesía -/

/-- [RGAT 184.2] El párrafo cuarto tiene por automáticamente denegada la solicitud de un período
inferior a siete días naturales: compuesta la comprobación de requisitos con el cálculo de días, la
solicitud corta no concede nada, por muchos días que el obligado pida. -/
theorem la_solicitud_corta_no_se_disfruta (periodos : List PeriodoDeCortesia) (p : PeriodoDeCortesia)
    (c : Criterios) (h : p.dias < diasMinimosPorPeriodoDeCortesia) :
    cortesiaDisfrutada periodos p c = 0 := by
  have hproc : periodoDeCortesiaProcede p = false := by
    unfold periodoDeCortesiaProcede
    have hdec : decide (diasMinimosPorPeriodoDeCortesia ≤ p.dias) = false := by
      simp [Nat.not_le.mpr h]
    simp [hdec]
  unfold cortesiaDisfrutada
  rw [hproc]
  rfl

/-- [RGAT 184.2] La denegación notificada de forma expresa antes del inicio del período prevalece
sobre los requisitos cumplidos: el obligado no disfruta ningún día, ni los que cabrían en el tope. -/
theorem la_denegacion_expresa_prevalece (periodos : List PeriodoDeCortesia) (p : PeriodoDeCortesia)
    (c : Criterios) (h : p.denegacionNotificadaAntesDelInicio = true) :
    cortesiaDisfrutada periodos p c = 0 := by
  unfold cortesiaDisfrutada
  rw [la_denegacion_expresa_anula_la_cortesia periodos p c h]
  split <;> rfl

/-- [RGAT 184.1] El tope de sesenta días es del conjunto del procedimiento y no de cada período: un
período de sesenta días cabe y, sobre él, ni siete más. -/
theorem el_tope_de_sesenta_es_del_conjunto :
    cabeLaCortesia [cortesiaValida 60] = true
      ∧ cabeLaCortesia [cortesiaValida 60, cortesiaValida 7] = false := by decide

/-- [RGAT 184.2] El recorte agota exactamente el tope: con siete y treinta días ya concedidos, los
treinta solicitados dejan el procedimiento en sesenta, que es el máximo del art. 184.1. -/
theorem el_recorte_agota_exactamente_el_tope :
    diasDeCortesiaAcumulados [cortesiaValida 7, cortesiaValida 30]
        + diasDeCortesiaConcedidos [cortesiaValida 7, cortesiaValida 30] (cortesiaValida 30)
      = diasMaximosDeCortesiaEnElProcedimiento := by decide

/-- [RGAT 184.2] La lectura del recorte cambia el resultado: concedido lo que resta son veintitrés
días y, denegada la solicitud que no cabe entera, ninguno. -/
theorem la_lectura_del_recorte_cambia_el_resultado :
    diasDeCortesiaConcedidos [cortesiaValida 7, cortesiaValida 30] (cortesiaValida 30)
        { cortesiaSeRecortaAlLimite := true } = 23
      ∧ diasDeCortesiaConcedidos [cortesiaValida 7, cortesiaValida 30] (cortesiaValida 30)
        { cortesiaSeRecortaAlLimite := false } = 0 := by decide

/-- [RGAT 184.1] Un período solicitado por más de sesenta días naturales se recorta al tope conjunto:
el texto lo limita a «60 días naturales para todo el procedimiento», no a lo que se pida. -/
theorem un_periodo_de_sesenta_y_un_dias_se_recorta_a_sesenta :
    cortesiaDisfrutada [] (cortesiaValida 61) = diasMaximosDeCortesiaEnElProcedimiento := by decide

/-- [RGAT 184.2.a)] Sin la antelación de siete días naturales la solicitud no procede, aunque dure
veinte y esté justificada: la antelación es requisito de la concesión automática. -/
theorem sin_antelacion_no_hay_cortesia_disfrutada :
    cortesiaDisfrutada [] ⟨20, false, true, true, false⟩ = 0 := by decide

example : diasMinimosPorPeriodoDeCortesia = 7 := by decide
example : diasMaximosDeCortesiaEnElProcedimiento = 60 := by decide
example : diasNaturalesDeAntelacionDeLaCortesia = 7 := by decide

-- Frontera de los siete días y de los tres requisitos del art. 184.2: con siete se procede y con
-- seis no; falta la antelación, la justificación o la no lesión y tampoco procede.
example : periodoDeCortesiaProcede (cortesiaValida 0) = false := by decide
example : periodoDeCortesiaProcede (cortesiaValida 6) = false := by decide
example : periodoDeCortesiaProcede (cortesiaValida 7) = true := by decide
example : periodoDeCortesiaProcede (cortesiaValida 8) = true := by decide
example : periodoDeCortesiaProcede (cortesiaValida 60) = true := by decide
-- Sesenta y uno no lo rechaza esta comprobación: el tope es del conjunto del procedimiento y lo
-- guarda `cabeLaCortesia`, no el requisito de duración de cada período.
example : periodoDeCortesiaProcede (cortesiaValida 61) = true := by decide
example : periodoDeCortesiaProcede ⟨7, false, true, true, false⟩ = false := by decide
example : periodoDeCortesiaProcede ⟨7, true, false, true, false⟩ = false := by decide
example : periodoDeCortesiaProcede ⟨7, true, true, false, false⟩ = false := by decide
-- La denegación expresa no se mira en la comprobación de requisitos: el módulo la aplica al
-- calcular los días concedidos, y por eso la concesión se mide aquí con `cortesiaDisfrutada`.
example : periodoDeCortesiaProcede (cortesiaDenegada 30) = true := by decide
example : cortesiaBienSolicitada (cortesiaValida 7) = true := by decide
example : cortesiaBienSolicitada ⟨7, true, true, false, false⟩ = false := by decide
example : cortesiaBienSolicitada ⟨7, false, true, true, false⟩ = false := by decide

-- El tope de sesenta días es del conjunto del procedimiento y no se aplica al sumar la lista de
-- períodos ya concedidos: la guarda está en `cabeLaCortesia`, de ahí que la suma pueda pasarse.
example : diasDeCortesiaAcumulados [] = 0 := by decide
example : diasDeCortesiaAcumulados [cortesiaValida 7] = 7 := by decide
example : diasDeCortesiaAcumulados [cortesiaValida 7, cortesiaValida 30] = 37 := by decide
example : diasDeCortesiaAcumulados [cortesiaValida 60, cortesiaValida 60] = 120 := by decide
example : cabeLaCortesia [] = true := by decide
example : cabeLaCortesia [cortesiaValida 60] = true := by decide
example : cabeLaCortesia [cortesiaValida 61] = false := by decide
example : cabeLaCortesia [cortesiaValida 30, cortesiaValida 30] = true := by decide
example : cabeLaCortesia [cortesiaValida 30, cortesiaValida 31] = false := by decide
example : cabeLaCortesia [cortesiaValida 7, cortesiaValida 30, cortesiaValida 23] = true := by decide
example : cabeLaCortesia [cortesiaValida 7, cortesiaValida 30, cortesiaValida 24] = false := by decide
example : diasDeCortesiaConcedidos [] (cortesiaValida 7) = 7 := by decide
example : diasDeCortesiaConcedidos [] (cortesiaValida 60) = 60 := by decide
example : diasDeCortesiaConcedidos [] (cortesiaValida 61) = 60 := by decide
example : diasDeCortesiaConcedidos [cortesiaValida 7, cortesiaValida 30] (cortesiaValida 30)
    = 23 := by decide
example : diasDeCortesiaConcedidos [cortesiaValida 7, cortesiaValida 30] (cortesiaValida 30)
    { cortesiaSeRecortaAlLimite := false } = 0 := by decide
example : diasDeCortesiaConcedidos [cortesiaValida 30] (cortesiaValida 30) = 30 := by decide
example : diasDeCortesiaConcedidos [cortesiaValida 30] (cortesiaValida 31) = 30 := by decide
example : diasDeCortesiaConcedidos [cortesiaValida 60] (cortesiaValida 7) = 0 := by decide
example : diasDeCortesiaConcedidos [] (cortesiaDenegada 30) = 0 := by decide
example : diasDeCortesiaConcedidos [cortesiaValida 60] (cortesiaDenegada 7) = 0 := by decide
-- El cálculo de días tampoco aplica por sí solo el mínimo de siete: con cinco días solicitados
-- devuelve cinco, y es la composición con `periodoDeCortesiaProcede` la que la deja en cero.
example : diasDeCortesiaConcedidos [] (cortesiaValida 5) = 5 := by decide
example : cortesiaDisfrutada [] (cortesiaValida 5) = 0 := by decide
example : cortesiaDisfrutada [] (cortesiaValida 6) = 0 := by decide
example : cortesiaDisfrutada [] (cortesiaValida 7) = 7 := by decide
example : cortesiaDisfrutada [] (cortesiaValida 8) = 8 := by decide
example : cortesiaDisfrutada [] (cortesiaValida 61) = 60 := by decide
example : cortesiaDisfrutada [cortesiaValida 7, cortesiaValida 30] (cortesiaValida 30) = 23 := by decide
example : cortesiaDisfrutada [cortesiaValida 60] (cortesiaValida 7) = 0 := by decide
example : cortesiaDisfrutada [] ⟨7, false, true, true, false⟩ = 0 := by decide
example : cortesiaDisfrutada [] ⟨7, true, false, true, false⟩ = 0 := by decide
example : cortesiaDisfrutada [] ⟨7, true, true, false, false⟩ = 0 := by decide
example : cortesiaDisfrutada [] ⟨7, true, true, true, true⟩ = 0 := by decide

/-! ## Bloque 6. Art. 184.3: el plazo máximo y la prescripción -/

/-- [RGAT 184.3] El efecto interruptivo vale para la totalidad de las obligaciones y periodos del
procedimiento y no depende de que se haya constatado y comunicado la superación: lo único que varía
con el momento en que se constata es el deber de comunicarla. -/
theorem la_interrupcion_es_constante_y_la_comunicacion_condicional
    (seConstataDuranteElProcedimiento : Bool) :
    interrumpeLaPrescripcionTrasElPlazoMaximo = true
      ∧ (seComunicaLaSuperacionDelPlazoMaximo seConstataDuranteElProcedimiento = true
          ↔ seConstataDuranteElProcedimiento = true) := by
  refine ⟨rfl, ?_⟩
  cases seConstataDuranteElProcedimiento <;> simp [seComunicaLaSuperacionDelPlazoMaximo]

/-- [RGAT 184.3] La interrupción posterior al plazo máximo alcanza a más de lo comprobado, mientras
que la comunicación se limita a indicar las obligaciones y periodos por los que se continúa: la una
es efecto legal, la otra es garantía del obligado. -/
theorem la_actuacion_tardia_interrumpe_y_se_comunica :
    interrumpeLaPrescripcionTrasElPlazoMaximo = true
      ∧ seComunicaLaSuperacionDelPlazoMaximo true = true
      ∧ seComunicaLaSuperacionDelPlazoMaximo false = false := by decide

example : interrumpeLaPrescripcionTrasElPlazoMaximo = true := by decide
example : seComunicaLaSuperacionDelPlazoMaximo true = true := by decide
example : seComunicaLaSuperacionDelPlazoMaximo false = false := by decide

/-! ## Bloque 7. Arts. 185.2 y siguientes: la formalización de las actas -/

-- [RGAT 183] El trámite de audiencia previo a las actas no tiene plazo propio: se rige por el
-- art. 96, con los diez o quince días que el módulo ya fija para cada trámite.
example : elTramiteDeAudienciaPrevioALasActasSigueEl96 = true := by decide

/-- [RGAT 185.2] No comparecer, no poder firmar o negarse a suscribir producen el mismo efecto
formal: el acta se firma solo por el funcionario, y esa es exactamente la circunstancia que hace
falta hacer constar. -/
theorem la_firma_del_funcionario_acompana_a_la_disconformidad (noCompareceONoFirma : Bool) :
    elActaSeFirmaSoloPorElFuncionario noCompareceONoFirma
      = seFormalizaActaDeDisconformidad noCompareceONoFirma := by
  cases noCompareceONoFirma <;> rfl

/-- [RGAT 185.2] Comparecer y negarse a suscribir tiene el doble efecto del precepto: la notificación
se tiene por rechazada a los efectos del art. 111 de la Ley 58/2003 y el acta se formaliza de
disconformidad, sin que quepa la conformidad. -/
theorem la_negativa_a_suscribir_es_rechazo_y_disconformidad :
    seTienePorRechazadaLaNotificacion true = true
      ∧ seFormalizaActaDeDisconformidad true = true
      ∧ elActaSeFirmaSoloPorElFuncionario true = true := by decide

/-- [RGAT 185.2] Con comparecencia y firma no hay rechazo ni suspensión: la suspensión del cómputo
del plazo inspector se anuda a la falta de comparecencia y a la notificación del acta, no a la
negativa a firmar estando presente. -/
theorem con_comparecencia_no_se_suspende_el_plazo :
    suspendeElPlazoInspectorLaNotificacionDelActa false = false
      ∧ seTienePorRechazadaLaNotificacion false = false := by decide

/-- [RGAT 186.5.b)] La garantía del acta con acuerdo cubre siempre la deuda, la sanción y su veinte
por ciento: nunca es menor que las dos primeras. -/
theorem la_garantia_cubre_la_deuda_y_la_sancion (deuda sancion : Centimos) :
    deuda + sancion ≤ importeDeLaGarantiaDelActaConAcuerdo deuda sancion := by
  unfold importeDeLaGarantiaDelActaConAcuerdo
  exact Nat.le_add_right _ _

/-- [RGAT 185.4] El acta de inspección no es objeto de recurso ni de reclamación económico-
administrativa: lo que se impugna es la liquidación que de ella resulte, que el módulo no declara
como acto propio. -/
theorem el_acta_no_es_recurrible : elActaEsRecurrible = false := by decide

-- [RGAT 185.3] La exigencia de la aceptación de todos los comparecidos no depende del número de
-- obligados: el módulo la declara constante, con el literal del precepto.
example : exigeLaAceptacionDeTodosLosComparecidos false = true := by decide
example : exigeLaAceptacionDeTodosLosComparecidos true = true := by decide

example : elActaSeFirmaSoloPorElFuncionario true = true := by decide
example : elActaSeFirmaSoloPorElFuncionario false = false := by decide
example : seFormalizaActaDeDisconformidad true = true := by decide
example : seFormalizaActaDeDisconformidad false = false := by decide
example : seTienePorRechazadaLaNotificacion true = true := by decide
example : seTienePorRechazadaLaNotificacion false = false := by decide
example : suspendeElPlazoInspectorLaNotificacionDelActa true = true := by decide
example : suspendeElPlazoInspectorLaNotificacionDelActa false = false := by decide
example : elActaEsRecurrible = false := by decide
example : diasAlegacionesDelActaDeDisconformidad = 15 := by decide
example : diasAlegacionesTrasElAcuerdoDeRectificacion = 15 := by decide
example : diasPuestaDeManifiestoTrasCompletarElExpediente = 15 := by decide
example : mesesParaLiquidarElActaDeConformidad = 1 := by decide
example : liquidacionTacitaDelActaDeConformidad 0 = false := by decide
example : liquidacionTacitaDelActaDeConformidad 1 = true := by decide
example : actasDeLaConformidadParcial false = 2 := by decide
example : actasDeLaConformidadParcial true = 1 := by decide
example : elObligadoPuedeRevocarLaConformidad = false := by decide
example : diasHabilesDelActaConAcuerdo = 10 := by decide
example : hayLiquidacionTacitaDelActaConAcuerdo 9 = false := by decide
example : hayLiquidacionTacitaDelActaConAcuerdo 10 = true := by decide
example : seDesisteDelActaConAcuerdo false = true := by decide
example : seDesisteDelActaConAcuerdo true = false := by decide
example : importeDeLaGarantiaDelActaConAcuerdo (euros 1000) (euros 500) = euros 1800 := by decide
example : importeDeLaGarantiaDelActaConAcuerdo 0 0 = 0 := by decide

end LeyEspanola.Pruebas.AdversarialesRGAT
