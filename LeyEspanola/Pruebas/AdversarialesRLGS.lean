import LeyEspanola.Subvenciones.ReglamentoSubvenciones

/-!
# Pruebas adversariales del Reglamento de la Ley General de Subvenciones (RD 887/2006)

Casos límite, trampas jurídicas y propiedades de seguridad sobre
`LeyEspanola/Subvenciones/ReglamentoSubvenciones.lean`, escritos contra el texto oficial y no contra
los `example` del módulo probado: el **Real Decreto 887/2006, de 21 de julio**, por el que se aprueba
el Reglamento de la Ley 38/2003, de 17 de noviembre, General de Subvenciones (`BOE-A-2006-13371`,
texto consolidado a 30/06/2023). En cada frontera se busca el caso que queda justo dentro y el que
queda justo fuera.

Los cuatro bloques del encargo:

1. **Cuenta justificativa simplificada** ([RLGS 75.1] frente a [RLGS 82.1]). El art. 75.1 la abre
   «para subvenciones concedidas por importe inferior a 60.000 euros» y «siempre que así se haya
   previsto en las bases reguladoras»; el art. 82.1, para un organismo o ente del sector público
   estatal que percibe de otra entidad del mismo sector, «sin que resulte de aplicación la cuantía
   máxima de 60.000 euros» y «salvo precepto en contra contenido en las bases reguladoras». Se fijan
   las dos fronteras —59.999,99 y 60.000,00 euros— en las dos vías y se comprueba que la segunda no
   mira el importe, que la primera no mira la clase de beneficiario y que el silencio de las bases
   abre la vía estatal pero no la común.
2. **Ampliación del plazo de justificación** ([RLGS 70.1]): «que no exceda de la mitad de mismo» y
   «siempre que con ello no se perjudiquen derechos de tercero», con el silencio del texto sobre el
   redondeo de una mitad impar y sus dos lecturas en
   `Criterios.laMitadDelPlazoSeRedondeaAlAlza`; se añaden el requerimiento improrrogable de quince
   días ([RLGS 70.3]) y la subsanación de diez ([RLGS 71.2]).
3. **Garantías** ([RLGS 42]): la exoneración por importe «inferior a 3.000 euros» de la letra b) del
   apartado 2 y su excepción para quien está domiciliado fuera del territorio nacional y carece de
   establecimiento permanente (apartado 3), las exoneraciones por naturaleza de las letras a), c) y
   d), el recargo máximo del 20 por ciento de la garantía de los pagos anticipados ([RLGS 46]) y los
   efectos de la falta de acreditación ([RLGS 54.4]).
4. **Reintegro proporcional** ([RLGS 91.3]): el precepto lo abre «en los casos previstos en el
   apartado 1 del artículo 32» —subvención calculada como porcentaje del coste final—, de modo que
   con la aportación pública fijada como importe cierto solo se reintegra lo que rebasa el coste
   total ([RLGS 32.2]). Se fijan las dos ramas y se comprueba que el proporcional no excede de la
   subvención ni del coste no ejecutado.

Criterio de las fronteras: el Reglamento dice «importe inferior a» para dejar el límite fuera del
efecto y «que no exceda de la mitad» para dejarlo dentro. De ahí que 59.999,99 euros admitan la
simplificada del art. 75.1 y 60.000,00 no; que 2.999,99 euros eximan de garantía y 3.000,00 no; que
treinta días de ampliación sobre un plazo de sesenta procedan y treinta y uno no; y que una
desviación de un solo céntimo sobre un presupuesto de cien mil euros reintegre cincuenta céntimos y
no medio euro, porque el módulo trunca al céntimo inferior.

Lo que estas pruebas hacen visible y no corrigen —no se toca el módulo probado:

* `plazoTotalDeJustificacion` suma los días concedidos sin preguntar si la ampliación procede, así
  que devuelve 105 días para una ampliación de 45 sobre un plazo de 60 que no cabe en la mitad. La
  composición correcta —sumar solo lo concedido— es `plazoConcedido`, definida en este módulo, y sus
  casos van con los del art. 70.1.
* `PresupuestosDeLaSimplificada` admite la combinación contradictoria `lasBasesLaPreven` con
  `lasBasesLoExcluyen`, que ninguna bases reguladoras podría contener a la vez: la exclusión solo
  cierra la vía del art. 82.1 y deja en pie la del 75.1. Se comprueba para que el comportamiento no
  cambie sin advertirlo.
* `importeProporcionalAlCosteEfectivo` trunca al céntimo inferior: el 20 por ciento de 2.999,99
  euros deja la garantía del art. 46 en 3.599,98 y no en 3.599,988.

Cobertura: 229 comprobaciones `example ... := by decide` y 34 teoremas en cinco bloques —45 y 10 en el
primero, 48 y 7 en el segundo, 92 y 9 en el tercero, 24 y 5 en el cuarto y 20 y 3 en el quinto—, más
cuatro definiciones de apoyo (los dos casos base de la simplificada, el beneficiario del apartado 3 y
`plazoConcedido`). Dos de los teoremas son los lemas que sostienen a los demás:
`aplicarPuntosBasicos_monotono`, para el recargo del art. 46, y
`el_reintegro_proporcional_no_excede_de_la_subvencion`, del que se sirve la desigualdad sobre las dos
ramas del art. 91.3. El quinto bloque contrasta el art. 91.3 con los criterios de graduación de los
apartados 1 y 2 del art. 91 y con el art. 92.3, que son los que reparten el reintegro cuando no hay
desviación del coste.
-/

namespace LeyEspanola.Pruebas.AdversarialesRLGS

open LeyEspanola.Subvenciones
open LeyEspanola.Subvenciones.ReglamentoSubvenciones

/-! ## Instrumentos de prueba -/

/-- [RLGS 75.1] Subvención de 59.999,99 euros con previsión en las bases: el mayor importe que cabe
en la cuenta simplificada por la vía común del art. 75.1. -/
def justoBajoElTopeDelArt75 : PresupuestosDeLaSimplificada :=
  { importe := 5999999, lasBasesLaPreven := true }

/-- [RLGS 82.1] Organismo del sector público estatal sometido a control financiero permanente que
percibe de otra entidad de ese mismo sector: el supuesto completo del art. 82.1, sin importe fijado. -/
def organismoDelSectorPublicoEstatal : PresupuestosDeLaSimplificada :=
  { entidadPublicaEstatalConControlFinancieroPermanente := true,
    elConcedenteEsDelSectorPublicoEstatal := true }

/-- [RLGS 42.3] Beneficiario domiciliado fuera del territorio nacional y sin establecimiento
permanente en él: el sujeto del apartado 3, que garantiza aunque la subvención no llegue a 3.000
euros. -/
def domiciliadoFueraSinEstablecimiento : ExigenciaDeGarantia :=
  { domicilioFueraDelTerritorioNacional := true, sinEstablecimientoPermanente := true }

/-- [RLGS 70.1] Días de plazo efectivamente disponibles: los establecidos más los concedidos, pero
solo si la ampliación procede. Compone `ProcedeLaAmpliacion` con `plazoTotalDeJustificacion`, que por
sí sola suma los días sin preguntar por la mitad del plazo ni por el perjuicio a tercero. -/
def plazoConcedido (a : AmpliacionDelPlazo) (c : Criterios := {}) : Nat :=
  if ProcedeLaAmpliacion a c then plazoTotalDeJustificacion a else a.plazoEstablecidoEnDias

/-! ## Bloque 1: cuenta justificativa simplificada ([RLGS 75.1] frente a [RLGS 82.1]) -/

/-- [RLGS 75.1] El umbral del art. 75.1 y la frontera del «inferior a»: 59.999,99 euros caben y
60.000,00 no. -/
example : umbralDeLaCuentaSimplificada = euros 60000 := by decide
example : umbralDeLaCuentaSimplificada = 6000000 := by decide
example : CabePorElArt75 justoBajoElTopeDelArt75 = true := by decide
example : CabePorElArt75 { justoBajoElTopeDelArt75 with importe := 6000000 } = false := by decide
example : CabePorElArt75
    { justoBajoElTopeDelArt75 with importe := umbralDeLaCuentaSimplificada } = false := by decide
example : CabePorElArt75 { justoBajoElTopeDelArt75 with importe := 300000 } = true := by decide

/-- [RLGS 75.1] La previsión en las bases es una condición aparte del importe: sin ella no hay
simplificada ni con 3.000 euros, y con ella la hay hasta el último céntimo del umbral. -/
example : CabePorElArt75 { importe := euros 3000 } = false := by decide
example : CabePorElArt75 { importe := euros 3000, lasBasesLaPreven := true } = true := by decide
example : CabePorElArt75 { importe := 0, lasBasesLaPreven := true } = true := by decide
example : CabePorElArt75 { importe := 0 } = false := by decide
example : CabePorElArt75 { importe := euros 60000 - 1, lasBasesLaPreven := true } = true := by decide
example : CabePorElArt75 { lasBasesLaPreven := true } = true := by decide
example : CabePorElArt75 {} = false := by decide

/-- [RLGS 82.1] La vía de las entidades públicas estatales no tiene tope: 60.000 euros exactos y cinco
millones de euros caben igual, porque el precepto dice «sin que resulte de aplicación la cuantía
máxima de 60.000 euros». -/
example : CabePorElArt82 organismoDelSectorPublicoEstatal = true := by decide
example : CabePorElArt82 { organismoDelSectorPublicoEstatal with importe := 6000000 } = true := by
  decide
example : CabePorElArt82 { organismoDelSectorPublicoEstatal with importe := euros 5000000 } = true :=
  by decide
example : CabePorElArt82 { organismoDelSectorPublicoEstatal with importe := 0 } = true := by decide

/-- [RLGS 82.1] Las dos condiciones del precepto y su «salvo»: sin control financiero permanente, sin
concedente del mismo sector o con precepto en contra, la vía estatal se cierra. -/
example : CabePorElArt82 { elConcedenteEsDelSectorPublicoEstatal := true } = false := by decide
example : CabePorElArt82 { entidadPublicaEstatalConControlFinancieroPermanente := true } = false := by
  decide
example : CabePorElArt82 { organismoDelSectorPublicoEstatal with lasBasesLoExcluyen := true } = false :=
  by decide
example : CabePorElArt82 {} = false := by decide

/-- [RLGS 82.1] El art. 82.1 opera «salvo precepto en contra»: el silencio de las bases no cierra la
vía estatal, al revés de lo que pide el art. 75.1 con su «siempre que así se haya previsto». -/
example : CabePorElArt82 { organismoDelSectorPublicoEstatal with lasBasesLaPreven := false } = true :=
  by decide
example : CabeLaCuentaSimplificada { organismoDelSectorPublicoEstatal with lasBasesLaPreven := false } =
  true := by decide
example : CabePorElArt75 { organismoDelSectorPublicoEstatal with importe := 5999999 } = false := by
  decide
example : CabeLaCuentaSimplificada { organismoDelSectorPublicoEstatal with importe := 5999999 } = true :=
  by decide

/-- [RLGS 75.1] [RLGS 82.1] La unión de las dos vías: la frontera de los 60.000 euros solo muerde a
quien no reúne el supuesto del art. 82.1 entero; ni la condición aislada de entidad pública estatal ni
la de concedente del mismo sector bastan por sí solas. -/
example : CabeLaCuentaSimplificada justoBajoElTopeDelArt75 = true := by decide
example : CabeLaCuentaSimplificada
    { justoBajoElTopeDelArt75 with importe := umbralDeLaCuentaSimplificada } = false := by decide
example : CabeLaCuentaSimplificada { importe := euros 60000 } = false := by decide
example : CabeLaCuentaSimplificada { importe := euros 59999 } = false := by decide
example : CabeLaCuentaSimplificada { organismoDelSectorPublicoEstatal with importe := 6000000 } = true :=
  by decide
example : CabeLaCuentaSimplificada { organismoDelSectorPublicoEstatal with importe := euros 5000000 } =
  true := by decide
example : CabeLaCuentaSimplificada
    { importe := euros 60000, entidadPublicaEstatalConControlFinancieroPermanente := true } = false := by
  decide
example : CabeLaCuentaSimplificada
    { importe := euros 60000, lasBasesLaPreven := true, elConcedenteEsDelSectorPublicoEstatal := true } =
  false := by decide

/-- [RLGS 75.1] [RLGS 82.1] La combinación contradictoria que los datos del módulo permiten: unas
bases que prevén la simplificada y a la vez la excluyen. La exclusión del art. 82.1 no alcanza a la
vía del 75.1, que sigue abierta por debajo de los 60.000 euros y cerrada por encima. -/
example : CabeLaCuentaSimplificada
    { importe := euros 59999, lasBasesLaPreven := true, lasBasesLoExcluyen := true } = true := by decide
example : CabeLaCuentaSimplificada
    { importe := euros 500000, lasBasesLaPreven := true, lasBasesLoExcluyen := true } = false := by
  decide
example : CabeLaCuentaSimplificada
    { importe := 5999999, lasBasesLaPreven := true,
      entidadPublicaEstatalConControlFinancieroPermanente := true,
      elConcedenteEsDelSectorPublicoEstatal := true, lasBasesLoExcluyen := true } = true := by decide
example : CabeLaCuentaSimplificada
    { importe := euros 500000, entidadPublicaEstatalConControlFinancieroPermanente := true,
      elConcedenteEsDelSectorPublicoEstatal := true, lasBasesLoExcluyen := true } = false := by decide

/-- [RLGS 75.2] La cuenta simplificada está completa con la memoria, la relación de gastos y el
detalle de otros ingresos, más la carta de pago cuando hay remanentes. -/
example : CuentaSimplificadaCompleta
    { memoriaDeActuacion := true, relacionClasificadaDeGastos := true,
      detalleDeOtrosIngresos := true } = true := by decide
example : CuentaSimplificadaCompleta
    { memoriaDeActuacion := true, detalleDeOtrosIngresos := true } = false := by decide
example : CuentaSimplificadaCompleta
    { memoriaDeActuacion := true, relacionClasificadaDeGastos := true,
      detalleDeOtrosIngresos := true, hayRemanentesNoAplicados := true } = false := by decide
example : CuentaSimplificadaCompleta
    { memoriaDeActuacion := true, relacionClasificadaDeGastos := true,
      detalleDeOtrosIngresos := true, hayRemanentesNoAplicados := true,
      cartaDePagoDeReintegro := true } = true := by decide
example : CuentaSimplificadaCompleta { cartaDePagoDeReintegro := true } = false := by decide
example : SeCompruebaPorMuestreo = true := by decide
example : PuedeRequerirLosJustificantesSeleccionados true = true := by decide
example : PuedeRequerirLosJustificantesSeleccionados false = false := by decide

/-- [RLGS 75.1] La frontera del art. 75.1 en sus dos lecturas: lo que cabe justo por debajo y lo que
no cabe en el umbral exacto. -/
theorem los_sesenta_mil_son_la_frontera_exacta :
    CabePorElArt75 justoBajoElTopeDelArt75 = true
      ∧ CabePorElArt75 { justoBajoElTopeDelArt75 with importe := umbralDeLaCuentaSimplificada } =
        false := by decide

/-- [RLGS 75.1] En el umbral o por encima, la vía común del art. 75.1 está cerrada: el precepto exige
un importe «inferior a 60.000 euros». -/
theorem no_hay_simplificada_del_art75_en_el_umbral (p : PresupuestosDeLaSimplificada)
    (h : umbralDeLaCuentaSimplificada ≤ p.importe) : CabePorElArt75 p = false := by
  unfold CabePorElArt75
  simp [Nat.not_lt.mpr h]

/-- [RLGS 75.1] [RLGS 82.1] Por encima de 60.000 euros la única puerta que queda es el art. 82.1: la
simplificada depende entonces solo de la condición de entidad pública estatal, no del importe. -/
theorem por_encima_de_sesenta_mil_solo_queda_el_art82 (p : PresupuestosDeLaSimplificada)
    (h : umbralDeLaCuentaSimplificada ≤ p.importe) :
    CabeLaCuentaSimplificada p = CabePorElArt82 p := by
  unfold CabeLaCuentaSimplificada
  rw [no_hay_simplificada_del_art75_en_el_umbral p h]
  simp

/-- [RLGS 82.1] La vía estatal no consulta el importe: cualquier cantidad, desde cero céntimos hasta
el importe que se quiera, cae dentro si se cumplen las dos condiciones y las bases callan. -/
theorem la_via_estatal_no_consulta_el_importe (i : Centimos) :
    CabePorElArt82
        { importe := i, entidadPublicaEstatalConControlFinancieroPermanente := true,
          elConcedenteEsDelSectorPublicoEstatal := true } = true := by
  unfold CabePorElArt82
  simp

/-- [RLGS 75.1] La vía común tampoco distingue por la clase de beneficiario: la condición de entidad
pública estatal y el sector del concedente le son indiferentes, porque quien los mira es el art. 82.1,
que es el que abre la segunda puerta. -/
theorem la_via_comun_ignora_la_clase_de_beneficiario (p : PresupuestosDeLaSimplificada)
    (estatal concedente : Bool) :
    CabePorElArt75
        { p with
          entidadPublicaEstatalConControlFinancieroPermanente := estatal,
          elConcedenteEsDelSectorPublicoEstatal := concedente } = CabePorElArt75 p := by
  unfold CabePorElArt75
  simp

/-- [RLGS 82.1] Sin control financiero permanente de la Intervención General no hay art. 82.1: el
organismo del sector público estatal vuelve al tope de 60.000 euros del art. 75.1. -/
theorem el_sector_publico_estatal_sin_control_financiero_vuelve_al_tope
    (p : PresupuestosDeLaSimplificada)
    (h : p.entidadPublicaEstatalConControlFinancieroPermanente = false) :
    CabePorElArt82 p = false := by
  unfold CabePorElArt82
  simp [h]

/-- [RLGS 82.1] El «salvo precepto en contra contenido en las bases reguladoras» cierra la vía estatal
por sí solo, sea cual sea el importe y aunque el perceptor y el concedente cumplan sus condiciones. -/
theorem la_exclusion_de_las_bases_solo_cierra_la_via_estatal (p : PresupuestosDeLaSimplificada) :
    CabePorElArt82 { p with lasBasesLoExcluyen := true } = false := by
  unfold CabePorElArt82
  simp

/-- [RLGS 82.1] La previsión de las bases, en cualquier sentido, es indiferente para el art. 82.1: lo
que decide es el precepto en contra, no el silencio ni la previsión a favor. -/
theorem la_via_estatal_ignora_la_prevision_de_las_bases (p : PresupuestosDeLaSimplificada) :
    CabePorElArt82 { p with lasBasesLaPreven := !p.lasBasesLaPreven } = CabePorElArt82 p := by
  unfold CabePorElArt82
  simp

/-- [RLGS 75.1] [RLGS 82.1] La frontera de los 60.000 euros desplazada por el art. 82.1: el mismo
importe que cierra la simplificada a un beneficiario privado la deja abierta a un organismo del
sector público estatal. -/
theorem el_art_82_desplaza_la_frontera_del_art_75_1 :
    CabeLaCuentaSimplificada
        { importe := euros 60000, lasBasesLaPreven := true } = false
      ∧ CabeLaCuentaSimplificada
        { importe := euros 60000, entidadPublicaEstatalConControlFinancieroPermanente := true,
          elConcedenteEsDelSectorPublicoEstatal := true } = true := by decide

/-- [RLGS 75.1] [RLGS 82.1] Por encima del tope y sin control financiero permanente no queda ninguna
vía: la simplificada se cierra por las dos puertas a la vez. -/
theorem por_encima_del_tope_y_sin_control_no_hay_simplificada
    (p : PresupuestosDeLaSimplificada) (h : umbralDeLaCuentaSimplificada ≤ p.importe)
    (hc : p.entidadPublicaEstatalConControlFinancieroPermanente = false) :
    CabeLaCuentaSimplificada p = false := by
  rw [por_encima_de_sesenta_mil_solo_queda_el_art82 p h,
    el_sector_publico_estatal_sin_control_financiero_vuelve_al_tope p hc]

/-! ## Bloque 2: ampliación del plazo de justificación ([RLGS 70.1]) -/

/-- [RLGS 70.1] La mitad del plazo con sus dos lecturas: sesenta días dan treinta, sesenta y uno dan
treinta por la lectura adoptada y treinta y uno por la que redondea al alza. -/
example : diasDeAmpliacionMaxima 60 = 30 := by decide
example : diasDeAmpliacionMaxima 61 = 30 := by decide
example : diasDeAmpliacionMaxima 61 { laMitadDelPlazoSeRedondeaAlAlza := true } = 31 := by decide
example : diasDeAmpliacionMaxima 60 { laMitadDelPlazoSeRedondeaAlAlza := true } = 30 := by decide
example : diasDeAmpliacionMaxima 15 = 7 := by decide
example : diasDeAmpliacionMaxima 15 { laMitadDelPlazoSeRedondeaAlAlza := true } = 8 := by decide

/-- [RLGS 70.1] Los extremos: un plazo de un día no admite ninguno por la lectura adoptada y uno por
la que redondea al alza, y un plazo de cero días no admite ampliación en ninguna de las dos. -/
example : diasDeAmpliacionMaxima 1 = 0 := by decide
example : diasDeAmpliacionMaxima 1 { laMitadDelPlazoSeRedondeaAlAlza := true } = 1 := by decide
example : diasDeAmpliacionMaxima 0 = 0 := by decide
example : diasDeAmpliacionMaxima 0 { laMitadDelPlazoSeRedondeaAlAlza := true } = 0 := by decide

/-- [RLGS 70.1] Las tres condiciones del precepto: que las bases no lo prohiban, que no se perjudiquen
derechos de tercero y que la ampliación no exceda de la mitad. Con cero días de ampliación procede
siempre, porque lo que se comprueba es el tope de la mitad y no que la prórroga tenga días. -/
example : ProcedeLaAmpliacion { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 30 } = true := by
  decide
example : ProcedeLaAmpliacion { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 31 } = false := by
  decide
example : ProcedeLaAmpliacion { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 0 } = true := by
  decide
example : ProcedeLaAmpliacion { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 60 } = false := by
  decide
example : ProcedeLaAmpliacion
    { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 30, lasBasesLoProhiben := true } = false := by
  decide
example : ProcedeLaAmpliacion
    { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 30, perjudicaDerechosDeTercero := true } =
      false := by decide
example : ProcedeLaAmpliacion
    { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 31, lasBasesLoProhiben := true } = false := by
  decide
example : ProcedeLaAmpliacion
    { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 30, lasBasesLoProhiben := true,
      perjudicaDerechosDeTercero := true } = false := by decide
example : ProcedeLaAmpliacion { plazoEstablecidoEnDias := 0, diasDeAmpliacion := 0 } = true := by
  decide

/-- [RLGS 70.1] La mitad impar con un plazo de sesenta y uno: treinta días proceden siempre y treinta
y uno solo si se lee que la mitad se redondea al alza. -/
example : ProcedeLaAmpliacion { plazoEstablecidoEnDias := 61, diasDeAmpliacion := 30 } = true := by
  decide
example : ProcedeLaAmpliacion { plazoEstablecidoEnDias := 61, diasDeAmpliacion := 31 } = false := by
  decide
example : ProcedeLaAmpliacion { plazoEstablecidoEnDias := 61, diasDeAmpliacion := 31 }
    { laMitadDelPlazoSeRedondeaAlAlza := true } = true := by decide
example : ProcedeLaAmpliacion { plazoEstablecidoEnDias := 5, diasDeAmpliacion := 3 } = false := by
  decide
example : ProcedeLaAmpliacion { plazoEstablecidoEnDias := 5, diasDeAmpliacion := 3 }
    { laMitadDelPlazoSeRedondeaAlAlza := true } = true := by decide

/-- [RLGS 70.1] El plazo de justificación con la ampliación concedida y la composición que solo suma lo
que procede: 30 días sobre 60 dan 90, y los 45 que no caben en la mitad no dan 105. -/
example : plazoTotalDeJustificacion { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 30 } = 90 := by
  decide
example : plazoTotalDeJustificacion { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 0 } = 60 := by
  decide
example : plazoTotalDeJustificacion { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 45 } = 105 :=
  by decide
example : plazoConcedido { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 30 } = 90 := by decide
example : plazoConcedido { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 45 } = 60 := by decide
example : plazoConcedido { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 31 } = 60 := by decide
example : plazoConcedido
    { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 30, lasBasesLoProhiben := true } = 60 := by
  decide
example : plazoConcedido { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 30 }
    { laMitadDelPlazoSeRedondeaAlAlza := true } = 90 := by decide

/-- [RLGS 70.3] El requerimiento de justificación y el plazo adicional improrrogable de quince días. -/
example : diasDelRequerimientoDeJustificacion = 15 := by decide
example : SePresentaDentroDelPlazoAdicional 15 = true := by decide
example : SePresentaDentroDelPlazoAdicional 16 = false := by decide
example : SePresentaDentroDelPlazoAdicional 0 = true := by decide
example : ProcedeElReintegroPorFaltaDeJustificacion { requeridoPorElOrgano := true } = true := by
  decide
example : ProcedeElReintegroPorFaltaDeJustificacion
    { requeridoPorElOrgano := true, presentadaEnElPlazoAdicional := true } = false := by decide
example : ProcedeElReintegroPorFaltaDeJustificacion { requeridoPorElOrgano := false } = false := by
  decide
example : ProcedeElReintegroPorFaltaDeJustificacion
    { requeridoPorElOrgano := true, presentadaEnElPlazoEstablecido := true } = false := by decide
example : PresentarseEnElPlazoAdicionalEximeDeSancion = false := by decide

/-- [RLGS 71.2] El plazo de subsanación de diez días y la curación de la justificación cuando el
defecto se corrige dentro. -/
example : diasParaCorregirLosDefectos = 10 := by decide
example : SubsanacionEnPlazo { corregidoElDefecto := true, diasEmpleadosEnCorregir := 10 } = true := by
  decide
example : SubsanacionEnPlazo { corregidoElDefecto := true, diasEmpleadosEnCorregir := 11 } = false :=
  by decide
example : SubsanacionEnPlazo { diasEmpleadosEnCorregir := 10 } = false := by decide
example : JustificacionSubsanada
    { apreciaDefectoSubsanable := true, corregidoElDefecto := true, diasEmpleadosEnCorregir := 10 } =
      true := by decide
example : JustificacionSubsanada { apreciaDefectoSubsanable := true } = false := by decide
example : JustificacionSubsanada
    { apreciaDefectoSubsanable := true, corregidoElDefecto := true, diasEmpleadosEnCorregir := 11 } =
      false := by decide

/-- [RLGS 70.1] La mitad de un plazo impar, con las dos lecturas: cinco días dan dos de ampliación por
la adoptada y tres por la que redondea al alza. -/
theorem la_mitad_impar_se_trunca_a_la_baja :
    diasDeAmpliacionMaxima 5 = 2
      ∧ diasDeAmpliacionMaxima 5 { laMitadDelPlazoSeRedondeaAlAlza := true } = 3 := by decide

/-- [RLGS 70.1] La mitad crece con el plazo en las dos lecturas: cien días nunca admiten menos
ampliación que noventa y nueve. -/
theorem la_mitad_crece_con_el_plazo (p q : Nat) (h : p ≤ q) (c : Criterios) :
    diasDeAmpliacionMaxima p c ≤ diasDeAmpliacionMaxima q c := by
  by_cases hc : c.laMitadDelPlazoSeRedondeaAlAlza = true
  · simp [diasDeAmpliacionMaxima, hc]
    exact Nat.div_le_div_right (Nat.succ_le_succ h)
  · simp [diasDeAmpliacionMaxima, hc]
    exact Nat.div_le_div_right h

/-- [RLGS 70.1] Una ampliación que no procede no es plazo: concedidos 45 días sobre un plazo de 60, el
beneficiario sigue teniendo 60, porque los 45 no caben en la mitad. -/
theorem una_ampliacion_que_no_procede_no_es_plazo (a : AmpliacionDelPlazo) (c : Criterios)
    (h : ProcedeLaAmpliacion a c = false) : plazoConcedido a c = a.plazoEstablecidoEnDias := by
  unfold plazoConcedido
  rw [h]
  simp

/-- [RLGS 70.1] Sin días de ampliación, lo concedido es el plazo establecido, proceda o no la
ampliación. -/
theorem sin_ampliacion_el_plazo_concedido_es_el_establecido (a : AmpliacionDelPlazo) (c : Criterios)
    (h : a.diasDeAmpliacion = 0) : plazoConcedido a c = a.plazoEstablecidoEnDias := by
  unfold plazoConcedido plazoTotalDeJustificacion
  rw [h]
  split <;> simp

/-- [RLGS 70.1] La ampliación igual a la mitad del plazo es la que siempre cabe: con los días justos que
admite la mitad, lo único que puede impedirla es que las bases la prohiban o que perjudique a
tercero. -/
theorem el_maximo_de_la_mitad_siempre_cabe (plazo : Nat) (c : Criterios) (prohibido perjudica : Bool) :
    ProcedeLaAmpliacion
        { plazoEstablecidoEnDias := plazo, diasDeAmpliacion := diasDeAmpliacionMaxima plazo c,
          lasBasesLoProhiben := prohibido, perjudicaDerechosDeTercero := perjudica } c
      = (!prohibido && !perjudica) := by
  unfold ProcedeLaAmpliacion
  simp

/-- [RLGS 70.3] El plazo del requerimiento no se amplía con la mitad del art. 70.1: quince días más los
siete que daría esa mitad son veintidós, y a los veintidós ya se está fuera del plazo improrrogable. -/
theorem el_plazo_del_requerimiento_no_admite_la_mitad_del_art_70_1 :
    SePresentaDentroDelPlazoAdicional
        (diasDelRequerimientoDeJustificacion
          + diasDeAmpliacionMaxima diasDelRequerimientoDeJustificacion) = false := by decide

/-- [RLGS 70.3] [RLGS 92.1] Presentada la justificación en el plazo establecido no hay falta de
justificación que reintegrar: lo que el art. 70.3 castiga con el reintegro es no haberla presentado en
plazo ni en los quince días del requerimiento. -/
theorem presentada_en_plazo_no_hay_reintegro_por_falta (j : JustificacionFueraDePlazo)
    (h : j.presentadaEnElPlazoEstablecido = true) :
    ProcedeElReintegroPorFaltaDeJustificacion j = false := by
  unfold ProcedeElReintegroPorFaltaDeJustificacion
  simp [h]

/-! ## Bloque 3: garantías y la frontera de los 3.000 euros ([RLGS 42]) -/

/-- [RLGS 42.2.b] La exoneración por importe y su frontera: 2.999,99 euros se exonera y 3.000,00 no,
porque el precepto exige un importe «inferior». -/
example : umbralDeExoneracionDeGarantia = euros 3000 := by decide
example : umbralDeExoneracionDeGarantia = 300000 := by decide
example : ExoneradoDeGarantia { importe := 299999 } = true := by decide
example : ExoneradoDeGarantia { importe := 300000 } = false := by decide
example : ExoneradoDeGarantia { importe := 300001 } = false := by decide
example : ExoneradoDeGarantia { importe := umbralDeExoneracionDeGarantia - 1 } = true := by decide
example : ExoneradoDeGarantia { importe := umbralDeExoneracionDeGarantia } = false := by decide
example : ExoneradoDeGarantia { importe := 0 } = true := by decide

/-- [RLGS 42.1] [RLGS 42.2] La previsión expresa en contrario de las bases vence a todas las
exoneraciones: también a la del apartado 2 entero, no solo a la de la letra b). -/
example : ExoneradoDeGarantia { importe := 200000, lasBasesImponenGarantia := true } = false := by
  decide
example : ExoneradoDeGarantia
    { clase := .administracionesPublicasYEquivalentes, lasBasesImponenGarantia := true } = false := by
  decide
example : ExoneradoDeGarantia
    { clase := .entidadNoLucrativaDeAccionSocial, lasBasesImponenGarantia := true } = false := by
  decide

/-- [RLGS 42.2.a] [RLGS 42.2.c] [RLGS 42.2.d] Las letras a), c) y d) exoneran por la naturaleza del
beneficiario, sin mirar el importe: la Administración y la entidad no lucrativa de acción social no
garantizan ni con 500.000 euros. -/
example : ExoneradoDeGarantia { clase := .administracionesPublicasYEquivalentes } = true := by decide
example : ExoneradoDeGarantia
    { clase := .administracionesPublicasYEquivalentes, importe := 300000 } = true := by decide
example : ExoneradoDeGarantia
    { clase := .entidadNoLucrativaDeAccionSocial, importe := euros 500000 } = true := by decide
example : ExoneradoDeGarantia
    { clase := .entidadExentaPorLeyDeCauciones, importe := euros 500000 } = true := by decide
example : ExoneradoPorSuNaturaleza { clase := .administracionesPublicasYEquivalentes } = true := by
  decide
example : ExoneradoPorSuNaturaleza { clase := .entidadExentaPorLeyDeCauciones } = true := by decide
example : ExoneradoPorSuNaturaleza { clase := .entidadNoLucrativaDeAccionSocial } = true := by decide
example : ExoneradoPorSuNaturaleza { clase := .otroBeneficiario } = false := by decide
example : ExoneradoPorSuNaturaleza { clase := .otroBeneficiario, importe := 299999 } = false := by
  decide

/-- [RLGS 42.3] El sujeto del apartado 3 exige las dos condiciones a la vez —domicilio fuera del
territorio nacional y sin establecimiento permanente en él— y no ser órgano consultivo. -/
example : EsSujetoDelApartado3 domiciliadoFueraSinEstablecimiento = true := by decide
example : EsSujetoDelApartado3 { domicilioFueraDelTerritorioNacional := true } = false := by decide
example : EsSujetoDelApartado3 { sinEstablecimientoPermanente := true } = false := by decide
example : EsSujetoDelApartado3
    { domicilioFueraDelTerritorioNacional := true, sinEstablecimientoPermanente := true,
      esOrganoConsultivo := true } = false := by decide
example : EsSujetoDelApartado3
    { domicilioFueraDelTerritorioNacional := true, sinEstablecimientoPermanente := true,
      lasBasesExcluyenLaGarantiaDelApartado3 := true } = false := by decide
example : EsSujetoDelApartado3 {} = false := by decide

/-- [RLGS 42.2.b] [RLGS 42.3] La excepción del apartado 3 desplaza la exoneración por importe: el
domiciliado fuera sin establecimiento permanente garantiza con 2.500 euros, con mil y con cero. -/
example : ExoneradoDeGarantia
    { importe := euros 2500, domicilioFueraDelTerritorioNacional := true,
      sinEstablecimientoPermanente := true } = false := by decide
example : ExoneradoDeGarantia
    { importe := 0, domicilioFueraDelTerritorioNacional := true,
      sinEstablecimientoPermanente := true } = false := by decide
example : ExoneradoDeGarantia
    { importe := euros 3000, domicilioFueraDelTerritorioNacional := true,
      sinEstablecimientoPermanente := true } = false := by decide

/-- [RLGS 42.2.b] [RLGS 42.3] La excepción del apartado 3 está escrita dentro de la letra b) y solo la
desplaza a ella: el órgano consultivo, el domiciliado fuera del territorio nacional pero con
establecimiento permanente en él, el domiciliado en España aunque carezca de establecimiento, el que
se acoge a la exclusión de las bases y la entidad no lucrativa vuelven a la exoneración por importe. -/
example : ExoneradoDeGarantia
    { importe := euros 2000, domicilioFueraDelTerritorioNacional := true,
      sinEstablecimientoPermanente := true, esOrganoConsultivo := true } = true := by decide
example : ExoneradoDeGarantia { importe := euros 2000, domicilioFueraDelTerritorioNacional := true } =
  true := by decide
example : ExoneradoDeGarantia { importe := euros 2000, sinEstablecimientoPermanente := true } = true :=
  by decide
example : ExoneradoDeGarantia
    { importe := euros 2000, domicilioFueraDelTerritorioNacional := true,
      sinEstablecimientoPermanente := true, lasBasesExcluyenLaGarantiaDelApartado3 := true } = true :=
  by decide
example : ExoneradoDeGarantia
    { clase := .entidadNoLucrativaDeAccionSocial, importe := euros 2000,
      domicilioFueraDelTerritorioNacional := true, sinEstablecimientoPermanente := true } = true := by
  decide
example : ExoneradoDeGarantia
    { clase := .administracionesPublicasYEquivalentes, importe := euros 2000,
      domicilioFueraDelTerritorioNacional := true, sinEstablecimientoPermanente := true } = true := by
  decide

/-- [RLGS 46] El recargo máximo del 20 por ciento y el importe de la garantía: 2.500 euros con el
recargo máximo dan justo 3.000, que es el umbral de exoneración del art. 42.2.b. -/
example : porcentajeMaximoDeLaGarantia = 2000 := by decide
example : RecargoAdmisible { porcentajeDeRecargo := 2000 } = true := by decide
example : RecargoAdmisible { porcentajeDeRecargo := 2001 } = false := by decide
example : RecargoAdmisible { porcentajeDeRecargo := 0 } = true := by decide
example : importeDeLaGarantia { cantidad := 250000, porcentajeDeRecargo := 2000 } = 300000 := by decide
example : importeDeLaGarantia { cantidad := 250000, porcentajeDeRecargo := 2000 }
    = umbralDeExoneracionDeGarantia := by decide
example : importeDeLaGarantia { cantidad := euros 10000, porcentajeDeRecargo := 2000 } =
    euros 12000 := by decide
example : importeMaximoDeLaGarantia { cantidad := euros 3000 } = 360000 := by decide
example : importeMaximoDeLaGarantia { cantidad := euros 10000 } = euros 12000 := by decide
example : importeDeLaGarantia { cantidad := euros 3000 } = euros 3000 := by decide

/-- [RLGS 46] El truncado al céntimo inferior: el 20 por ciento de 2.999,99 euros son 599,998 euros,
que el módulo deja en 599,99, de modo que la garantía es de 3.599,98 euros y no de 3.599,988; y el 20
por ciento de tres céntimos son 0,6 céntimos, que se quedan en cero. -/
example : aplicarPuntosBasicos 299999 2000 = 59999 := by decide
example : importeDeLaGarantia { cantidad := 299999, porcentajeDeRecargo := 2000 } = 359998 := by decide
example : importeDeLaGarantia { cantidad := 3, porcentajeDeRecargo := 2000 } = 3 := by decide
example : importeDeLaGarantia { cantidad := 299999, porcentajeDeRecargo := 2000 } ≠ 359999 := by decide

/-- [RLGS 43] Los tres supuestos en que las bases pueden exigir garantía, y [RLGS 54.1] las tres formas
de la garantía de compromisos con las dos que el precepto añade. -/
example : CabeExigirGarantia .seleccionDeEntidadesColaboradoras = true := by decide
example : CabeExigirGarantia .pagosACuentaOAnticipados = true := by decide
example : CabeExigirGarantia .aseguramientoDeLosCompromisos = true := by decide
example : supuestosDeGarantia.length = 3 := by decide
example : formasDeGarantiaDeCompromisos.length = 3 := by decide
example : formasAnadidasPorElArt54.length = 2 := by decide

/-- [RLGS 49.1] La garantía del tercero exige las dos condiciones: fianza solidaria y renuncia expresa
al derecho de excusión. -/
example : GarantiaDeTerceroAdmisible true true = true := by decide
example : GarantiaDeTerceroAdmisible true false = false := by decide
example : GarantiaDeTerceroAdmisible false true = false := by decide
example : GarantiaDeTerceroAdmisible false false = false := by decide

/-- [RLGS 54.4] El requerimiento de acreditación de quince días y las consecuencias de no atenderlo. -/
example : diasParaAcreditarLaGarantia = 15 := by decide
example : SeAcreditaLaGarantiaEnPlazo 15 = true := by decide
example : SeAcreditaLaGarantiaEnPlazo 16 = false := by decide
example : ConsecuenciaDeLaFalta true true = .desestimacionDeLaSolicitud := by decide
example : ConsecuenciaDeLaFalta true false = .desestimacionDeLaSolicitud := by decide
example : ConsecuenciaDeLaFalta false true = .retencionDelPago := by decide
example : ConsecuenciaDeLaFalta false false = .perdidaDelDerechoAlCobro := by decide

/-- [RLGS 54.5] La garantía que se mantiene: no cabe con los compromisos cumplidos y no puede exceder
de lo que habría que reintegrar. -/
example : GarantiaMantenible false (euros 10000) (euros 10000) = true := by decide
example : GarantiaMantenible false (euros 10001) (euros 10000) = false := by decide
example : GarantiaMantenible true (euros 1) (euros 10000) = false := by decide

/-- [RLGS 52.2] Los dos plazos de cancelación de la garantía —tres meses desde el reintegro, seis desde
la justificación— y su concurrencia con la lectura adoptada. -/
example : mesesMaximosParaCancelar { reintegradoElAnticipo := true } = some 3 := by decide
example : mesesMaximosParaCancelar { justificacionSinPronunciamiento := true } = some 6 := by decide
example : mesesMaximosParaCancelar {} = none := by decide
example : ProcedeLaCancelacion { reintegradoElAnticipo := true, mesesTranscurridos := 3 } = true := by
  decide
example : ProcedeLaCancelacion { reintegradoElAnticipo := true, mesesTranscurridos := 2 } = false := by
  decide
example : ProcedeLaCancelacion { justificacionSinPronunciamiento := true, mesesTranscurridos := 6 } =
  true := by decide
example : ProcedeLaCancelacion { justificacionSinPronunciamiento := true, mesesTranscurridos := 5 } =
  false := by decide
example : ProcedeLaCancelacion
    { reintegradoElAnticipo := true, justificacionSinPronunciamiento := true,
      mesesTranscurridos := 3 } { prevaleceElPlazoMasBreveDeCancelacion := false } = false := by decide
example : ProcedeLaCancelacion {} = false := by decide

/-- [RLGS 52.4] La suspensión por requerimiento y el reembolso del coste de mantenimiento. -/
example : ProcedeLaCancelacion
    { reintegradoElAnticipo := true, mesesTranscurridos := 12,
      suspendidoPorRequerimiento := true } = false := by decide
example : SeReembolsaElCosteDeMantenimiento true = true := by decide
example : SeReembolsaElCosteDeMantenimiento false = false := by decide

/-- [RLGS 44] [RLGS 47] [RLGS 51] [RLGS 53.2] Los plazos y los importes de las demás garantías del
capítulo: la cancelación a los quince días, los intereses de demora, la incautación, la diferencia por
apremio y la garantía de la entidad colaboradora. -/
example : ProcedeLaCancelacionDeLaGarantiaDeSeleccion { diasDesdeLaFinalizacion := 15 } = true := by
  decide
example : ProcedeLaCancelacionDeLaGarantiaDeSeleccion { diasDesdeLaFinalizacion := 14 } = false := by
  decide
example : responsabilidadCubiertaPorLaGarantia (euros 3000) 0 = euros 3000 := by decide
example : SeSolicitaLaIncautacion true true = true := by decide
example : SeSolicitaLaIncautacion true false = false := by decide
example : SeCobraLaDiferenciaPorApremio (euros 2999) (euros 3000) = true := by decide
example : SeCobraLaDiferenciaPorApremio (euros 3000) (euros 3000) = false := by decide
example : importeDeLaGarantiaDeLaEntidadColaboradora { fondosPublicosRecibidos := 299999 } = 299999 :=
  by decide
example : importeDeLaGarantiaDeLaEntidadColaboradora
    { fondosPublicosRecibidos := 299999, lasBasesLaExceptuan := true } = 0 := by decide
example : CubreLosInteresesDeDemora 6 = true := by decide
example : CubreLosInteresesDeDemora 7 = false := by decide

/-- [RLGS 42.2.b] Los 3.000 euros son la frontera exacta de la exoneración: un céntimo menos exonera y
el importe exacto no. -/
theorem los_tres_mil_son_la_frontera_exacta :
    ExoneradoDeGarantia { importe := umbralDeExoneracionDeGarantia - 1 } = true
      ∧ ExoneradoDeGarantia { importe := umbralDeExoneracionDeGarantia } = false := by decide

/-- [RLGS 42.2.b] [RLGS 42.3] Efecto del apartado 3 sobre la letra b): para el sujeto de ese apartado
la exoneración por importe desaparece y solo queda la que venga de su naturaleza y de que las bases no
impongan la garantía. -/
theorem el_apartado3_anula_la_exoneracion_por_importe (e : ExigenciaDeGarantia)
    (h : EsSujetoDelApartado3 e = true) :
    ExoneradoDeGarantia e = (!e.lasBasesImponenGarantia && ExoneradoPorSuNaturaleza e) := by
  unfold ExoneradoDeGarantia
  rw [h]
  simp

/-- [RLGS 42.2.b] [RLGS 46] Las dos cifras del reglamento vistas juntas: la garantía del 20 por ciento
de un anticipo de 2.500 euros iguala exactamente el umbral por debajo del cual el beneficiario no
tiene que constituir garantía. -/
theorem la_garantia_del_veinte_por_ciento_de_dos_mil_quinientos_llega_al_umbral :
    importeDeLaGarantia { cantidad := 250000, porcentajeDeRecargo := 2000 }
      = umbralDeExoneracionDeGarantia := by decide

/-- [RLGS 42.2.b] [RLGS 75.1] Los dos umbrales del Reglamento y su orden: 3.000 euros de garantía y
60.000 de cuenta simplificada, con el primero muy por debajo del segundo. -/
theorem el_cuadro_de_umbrales_del_reglamento :
    umbralDeExoneracionDeGarantia = euros 3000
      ∧ umbralDeLaCuentaSimplificada = euros 60000
      ∧ umbralDeExoneracionDeGarantia < umbralDeLaCuentaSimplificada := by decide

/-- [RLGS 46] El recargo en puntos básicos es monótono: más recargo nunca da menos importe, porque la
aritmética del módulo multiplica y luego divide por el mismo divisor. -/
theorem aplicarPuntosBasicos_monotono (importe : Centimos) {p q : PuntosBasicos} (h : p ≤ q) :
    aplicarPuntosBasicos importe p ≤ aplicarPuntosBasicos importe q := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_left importe h)

/-- [RLGS 46] Con un recargo admisible, la garantía no pasa de la cantidad más el 20 por ciento: el
límite de `RecargoAdmisible` se traslada al importe. -/
theorem la_garantia_admisible_no_pasa_del_maximo (g : GarantiaDePagoAnticipado)
    (h : RecargoAdmisible g = true) :
    importeDeLaGarantia g ≤ importeMaximoDeLaGarantia g := by
  unfold RecargoAdmisible at h
  have hr : g.porcentajeDeRecargo ≤ porcentajeMaximoDeLaGarantia := of_decide_eq_true h
  unfold importeDeLaGarantia importeMaximoDeLaGarantia
  exact Nat.add_le_add_left (aplicarPuntosBasicos_monotono g.cantidad hr) g.cantidad

/-- [RLGS 54.4] La acreditación del día dieciséis no solo llega tarde: pasada esa falta por la
composición del art. 54.4, el requerimiento no atendido en quince días hace perder el derecho al
cobro. -/
theorem la_acreditacion_el_dia_dieciseis_pierde_el_derecho :
    SeAcreditaLaGarantiaEnPlazo 16 = false
      ∧ ConsecuenciaDeLaFalta false (SeAcreditaLaGarantiaEnPlazo 16) = .perdidaDelDerechoAlCobro := by
  decide

/-- [RLGS 53.2] El umbral de los 3.000 euros es del beneficiario y no alcanza a la entidad
colaboradora, que garantiza la totalidad de los fondos públicos que recibe: 2.999,99 euros se
garantizan enteros. -/
theorem el_umbral_de_los_tres_mil_no_alcanza_a_la_entidad_colaboradora :
    importeDeLaGarantiaDeLaEntidadColaboradora { fondosPublicosRecibidos := 299999 } = 299999 := by
  decide

/-- [RLGS 52.3] La suspensión por requerimiento detiene la cancelación aunque el plazo máximo esté
sobradamente vencido: a los doce meses del reintegro, con requerimiento vivo, no procede cancelar. -/
theorem el_requerimiento_suspende_aunque_el_plazo_este_vencido :
    ProcedeLaCancelacion
        { reintegradoElAnticipo := true, mesesTranscurridos := 12,
          suspendidoPorRequerimiento := true } = false := by decide

/-! ## Bloque 4: reintegro proporcional por desviación del coste ([RLGS 91.3]) -/

/-- [RLGS 91.3] La cuenta del precepto: 50.000 euros sobre un presupuesto de 100.000 ejecutado en
80.000 reintegran 10.000, la quinta parte. Ejecutado todo el presupuesto, nada. Ejecutado de más,
nada tampoco. -/
example : importeProporcionalAlCosteEfectivo (euros 50000) (euros 100000) (euros 80000) =
    euros 10000 := by decide
example : importeProporcionalAlCosteEfectivo (euros 50000) (euros 100000) (euros 90000) =
    euros 5000 := by decide
example : importeProporcionalAlCosteEfectivo (euros 50000) (euros 100000) (euros 100000) = 0 := by
  decide
example : importeProporcionalAlCosteEfectivo (euros 50000) (euros 100000) (euros 120000) = 0 := by
  decide
example : importeProporcionalAlCosteEfectivo (euros 50000) (euros 100000) 0 = euros 50000 := by decide
example : importeProporcionalAlCosteEfectivo (euros 100000) (euros 100000) 0 = euros 100000 := by
  decide

/-- [RLGS 91.3] El presupuesto de cero no divide por cero: la primera rama —«si el coste efectivo
alcanza lo presupuestado, no hay reintegro»— absorbe el caso antes de dividir, con coste ejecutado
nulo y con coste ejecutado positivo. -/
example : importeProporcionalAlCosteEfectivo (euros 50000) 0 0 = 0 := by decide
example : importeProporcionalAlCosteEfectivo (euros 50000) 0 (euros 1000) = 0 := by decide
example : importeProporcionalAlCosteEfectivo 0 (euros 100000) 0 = 0 := by decide

/-- [RLGS 91.3] El truncado al céntimo inferior: una desviación de un céntimo sobre un presupuesto de
cien mil euros reintegra cincuenta céntimos —no medio euro—; una de dos céntimos sobre un presupuesto
de tres, con una subvención de un céntimo, reintegra cero; y 50.000 euros sobre 100.000 ejecutados en
49.999 reintegran 25.000,50 euros, no 25.000,00. -/
example : importeProporcionalAlCosteEfectivo (euros 50000) (euros 100000) (euros 99999) = 50 := by
  decide
example : importeProporcionalAlCosteEfectivo 1 3 1 = 0 := by decide
example : importeProporcionalAlCosteEfectivo 3 3 0 = 3 := by decide
example : importeProporcionalAlCosteEfectivo (euros 50000) (euros 100000) (euros 49999) = 2500050 :=
  by decide

/-- [RLGS 91.3] [RLGS 32.1] [RLGS 32.2] Las dos ramas del precepto con los mismos datos: calculada la
aportación como porcentaje del coste final, 50.000 euros sobre 100.000 ejecutados en 80.000 reintegran
10.000; fijada como importe cierto, no reintegran nada. -/
example : reintegroPorDesviacionDelCoste true (euros 50000) (euros 100000) (euros 80000) =
    euros 10000 := by decide
example : reintegroPorDesviacionDelCoste false (euros 50000) (euros 100000) (euros 80000) = 0 := by
  decide
example : reintegroPorDesviacionDelCoste true (euros 50000) (euros 100000) (euros 100000) = 0 := by
  decide
example : reintegroPorDesviacionDelCoste false (euros 50000) (euros 100000) (euros 100000) = 0 := by
  decide

/-- [RLGS 91.3] [RLGS 32.1] [RLGS 32.2] Las dos ramas divergen cuando el coste ejecutado baja de la
subvención: con 40.000 ejecutados, la vía del porcentaje reintegra 30.000 y la del importe cierto
10.000, porque esta última solo devuelve lo que rebasa el coste total. -/
example : reintegroPorDesviacionDelCoste true (euros 50000) (euros 100000) (euros 40000) =
    euros 30000 := by decide
example : reintegroPorDesviacionDelCoste false (euros 50000) (euros 100000) (euros 40000) =
    euros 10000 := by decide
example : reintegroPorDesviacionDelCoste false (euros 50000) (euros 100000) (euros 60000) = 0 := by
  decide
example : reintegroPorDesviacionDelCoste false (euros 3000) (euros 100000) (euros 2999) = 100 := by
  decide
example : excesoAReintegrar (euros 3000) (euros 3000) = 0 := by decide
example : excesoAReintegrar (euros 3000) (euros 2999) = 100 := by decide
example : excesoAReintegrar 0 0 = 0 := by decide

/-- [RLGS 91.3] El proporcional no excede de la subvención: en el peor caso, un presupuesto de 100.000
ejecutado en cero con una subvención de 50.000 reintegra los 50.000 y no más. -/
theorem el_reintegro_proporcional_no_excede_de_la_subvencion
    (subvencion presupuestado costeEfectivo : Centimos) (hp : 0 < presupuestado) :
    importeProporcionalAlCosteEfectivo subvencion presupuestado costeEfectivo ≤ subvencion := by
  unfold importeProporcionalAlCosteEfectivo
  by_cases h : presupuestado ≤ costeEfectivo
  · simp [h]
  · simp only [h, ite_false]
    exact Nat.le_trans
      (Nat.div_le_div_right (Nat.mul_le_mul_left subvencion (Nat.sub_le presupuestado costeEfectivo)))
      (Nat.le_of_eq (Nat.mul_div_cancel subvencion hp))

/-- [RLGS 91.3] El proporcional tampoco pasa del coste no ejecutado cuando la subvención no supera el
presupuesto: la desviación se reparte en la proporción en que las dos partes financian la actividad. -/
theorem el_reintegro_no_excede_del_coste_no_ejecutado
    (subvencion presupuestado costeEfectivo : Centimos) (hs : subvencion ≤ presupuestado) :
    importeProporcionalAlCosteEfectivo subvencion presupuestado costeEfectivo
      ≤ presupuestado - costeEfectivo := by
  unfold importeProporcionalAlCosteEfectivo
  by_cases h : presupuestado ≤ costeEfectivo
  · simp [h]
  · simp only [h, ite_false]
    have h1 : subvencion * (presupuestado - costeEfectivo)
        ≤ presupuestado * (presupuestado - costeEfectivo) :=
      Nat.mul_le_mul_right (presupuestado - costeEfectivo) hs
    have h2 : presupuestado * (presupuestado - costeEfectivo)
        = (presupuestado - costeEfectivo) * presupuestado := Nat.mul_comm _ _
    exact Nat.div_le_of_le_mul (h2 ▸ h1)

/-- [RLGS 91.3] A más coste ejecutado, menos reintegro: ejecutar mil euros más nunca aumenta lo que se
devuelve, y cuando el coste alcanza el presupuesto el reintegro es cero. -/
theorem a_mas_coste_ejecutado_menos_reintegro (s p e1 e2 : Centimos) (h : e1 ≤ e2) :
    importeProporcionalAlCosteEfectivo s p e2 ≤ importeProporcionalAlCosteEfectivo s p e1 := by
  unfold importeProporcionalAlCosteEfectivo
  by_cases h2 : p ≤ e2
  · rw [ite_eq_left h2]
    exact Nat.zero_le _
  · have h1 : ¬ p ≤ e1 := fun h1 => h2 (Nat.le_trans h1 h)
    rw [ite_eq_right h1, ite_eq_right h2]
    exact Nat.div_le_div_right (Nat.mul_le_mul_left s (Nat.sub_le_sub_left h p))

/-- [RLGS 32.2] Con la aportación fijada como importe cierto, el reintegro solo mira el coste total de
la actividad: alcanzado el coste por la subvención, no hay nada que reintegrar aunque el presupuesto
se ejecute a la mitad. -/
theorem con_importe_cierto_el_reintegro_solo_mira_el_coste_total
    (subvencion presupuestado costeEfectivo : Centimos) (h : subvencion ≤ costeEfectivo) :
    reintegroPorDesviacionDelCoste false subvencion presupuestado costeEfectivo = 0 := by
  unfold reintegroPorDesviacionDelCoste excesoAReintegrar restarTruncado
  simp [Nat.sub_eq_zero_of_le h]

/-- [RLGS 91.3] [RLGS 32.2] El reintegro por desviación no excede de la subvención en ninguna de sus
dos ramas: ni el proporcional del art. 32.1 ni el exceso sobre el coste total del art. 32.2. -/
theorem el_reintegro_por_desviacion_no_excede_de_la_subvencion
    (porcentaje : Bool) (subvencion presupuestado costeEfectivo : Centimos)
    (hp : 0 < presupuestado) :
    reintegroPorDesviacionDelCoste porcentaje subvencion presupuestado costeEfectivo ≤ subvencion := by
  unfold reintegroPorDesviacionDelCoste
  by_cases h : porcentaje = true
  · subst h
    exact el_reintegro_proporcional_no_excede_de_la_subvencion _ _ _ hp
  · have hf : porcentaje = false := by cases porcentaje <;> simp_all
    subst hf
    unfold excesoAReintegrar restarTruncado
    exact Nat.sub_le _ _

/-! ## Bloque 5: contraste con los criterios de graduación ([RLGS 91.1], [RLGS 91.2] y [RLGS 92.3]) -/

/-- [RLGS 91.1] Cumplir todos y cada uno de los objetivos y el tope de lo percibido: sin compromiso
previo no hay incumplimiento, y un incumplimiento graduado por encima de la subvención se corta en la
subvención. -/
example : HayIncumplimiento { comprometidos := 3, cumplidos := 3 } = false := by decide
example : HayIncumplimiento { comprometidos := 0, cumplidos := 0 } = false := by decide
example : HayIncumplimiento { comprometidos := 1, cumplidos := 0 } = true := by decide
example : HayIncumplimiento { comprometidos := 0, cumplidos := 5 } = false := by decide
example : importeDelReintegroPorIncumplimiento (euros 50000) (euros 70000) = euros 50000 := by decide
example : importeDelReintegroPorIncumplimiento 0 (euros 30000) = 0 := by decide

/-- [RLGS 91.2] La compensación entre conceptos: sin ella, 120 ejecutados donde había 100 no cubren los
30 ejecutados donde había 50 y computan 130; con ella, computan los 150 ejecutados. -/
example : importeEjecutadoComputable
    { concedidos := [euros 100, euros 50], ejecutados := [euros 120, euros 30] } = euros 130 := by
  decide
example : importeEjecutadoComputable
    { concedidos := [euros 100, euros 50], ejecutados := [euros 120, euros 30],
      seAdmiteLaCompensacion := true } = euros 150 := by decide
example : importeEjecutadoComputable
    { concedidos := [euros 100, euros 50], ejecutados := [euros 100, euros 50] } = euros 150 := by
  decide
example : importeEjecutadoComputable {} = 0 := by decide

/-- [RLGS 92.3] La justificación indebida se reintegra gasto a gasto: solo el gasto que no responde a
la actividad, que no es coste subvencionable, que ya estaba financiado o que se documenta con papeles
que no reflejan la realidad. -/
example : JustificacionIndebida {} = false := by decide
example : JustificacionIndebida { respondeALaActividad := false } = true := by decide
example : JustificacionIndebida { esCosteSusceptibleDeSubvencion := false } = true := by decide
example : JustificacionIndebida { elDocumentoReflejaLaRealidad := false } = true := by decide
example : importeAReintegrarPorLaJustificacion [] = 0 := by decide
example : importeAReintegrarPorLaJustificacion
    [{ importe := euros 1000, respondeALaActividad := false }, { importe := euros 2000 }] =
      euros 1000 := by decide
example : ProcedeLaPerdidaDelDerechoAlCobro false [] = false := by decide
example : ProcedeLaPerdidaDelDerechoAlCobro true [] = true := by decide
example : cuotaDelExceso (euros 1000) 0 (euros 60000) = 0 := by decide
example : excesoQueExigeLaAdministracion (euros 40000) (euros 30000) = euros 30000 := by decide

/-- [RLGS 91.1] El reintegro graduado por las bases tiene dos topes, la subvención percibida y lo que
ellas mismas fijan: con 50.000 percibidos y una graduación de 70.000 se reintegran 50.000. -/
theorem el_reintegro_graduado_tiene_dos_topes :
    importeDelReintegroPorIncumplimiento (euros 50000) (euros 70000) = euros 50000
      ∧ importeDelReintegroPorIncumplimiento (euros 50000) (euros 30000) = euros 30000 := by decide

/-- [RLGS 92.3] El gasto indebidamente justificado arrastra solo su importe: de 1.000 euros bien
justificados y 2.000 ya financiados por otra subvención, se reintegran 2.000 y no 3.000. -/
theorem el_gasto_indebido_solo_arrastra_su_importe :
    importeAReintegrarPorLaJustificacion
        [{ importe := euros 1000 },
          { importe := euros 2000, financiadoPorOtrasSubvenciones := true }] = euros 2000 := by decide

/-- [RLGS 91.2] [RLGS 91.3] El contraste que separa los dos preceptos: cuando el coste se ejecuta
entero pero un gasto es indebido, el art. 91.3 no reintegra nada —no hay desviación— y el art. 92.3 sí
reintegra el gasto. -/
theorem sin_desviacion_el_reintegro_solo_viene_del_gasto_indebido :
    reintegroPorDesviacionDelCoste true (euros 50000) (euros 100000) (euros 100000) = 0
      ∧ importeAReintegrarPorLaJustificacion
        [{ importe := euros 2000, financiadoPorOtrasSubvenciones := true }] = euros 2000 := by decide

end LeyEspanola.Pruebas.AdversarialesRLGS
