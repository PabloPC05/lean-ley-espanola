import LeyEspanola.Presupuestaria.HaciendaYPresupuestos
import LeyEspanola.Presupuestaria.EstabilidadPresupuestaria

/-!
# Flujos presupuestarios encadenados: de la restricción de estabilidad al pago

Encadena, sobre los módulos de la **Ley 47/2003, de 26 de noviembre, General Presupuestaria**
(`HaciendaYPresupuestos`) y de la **Ley Orgánica 2/2012, de 27 de abril, de Estabilidad
Presupuestaria y Sostenibilidad Financiera** (`EstabilidadPresupuestaria`), el recorrido completo de
un mismo gasto: las cinco etapas que atraviesa desde que se comprueba que cabe en los límites del
ejercicio hasta que se paga —y, en su caso, devenga interés de demora— y, si el flujo se sale de los
límites, hasta las medidas de estabilidad que la ley impone.

Se formaliza, como cadena y no como cinco piezas sueltas:

* **la cadena** (`Etapa`, `ordenDeLasEtapas`, `avanzar`): las cinco etapas en su orden, con la
  comprobación de que la cadena no vuelve atrás (`laCadenaNoSeRepite`), no tiene huecos
  (`cadaEtapaTieneSuSiguiente`) y termina (`laCadenaTermina`).
* **etapa 1, la restricción de estabilidad** (`SituacionDelEjercicio`): el límite de deuda del art.
  13.1 de la LOEPSF aplicado al PIB del subsector ([LOEPSF 13.1], [LOEPSF 13.2]), el límite de déficit
  estructural —o el equilibrio, donde se exige— del art. 11 ([LOEPSF 11.2], [LOEPSF 11.4],
  [LOEPSF 11.5]) y el techo de gasto no financiero del art. 30.1 ([LOEPSF 30.1]), con el margen de
  deuda y el margen del techo que quedan.
* **etapa 2, el compromiso de gasto plurianual** (art. 47 de la LGP): la conformidad del compromiso
  ([LGP 47.1], [LGP 47.2]) y el encaje del importe comprometido en los ejercicios posteriores dentro
  del margen de deuda, que es el modo en que [LOEPSF 4.2] exige poder financiar los compromisos
  presentes y futuros dentro de los límites de deuda; con la consecuencia de que ninguna anualidad
  supera el crédito inicial ([LGP 46]).
* **etapa 3, la modificación de crédito y el Fondo de Contingencia** (arts. 50, 51, 52, 55 y 59 de la
  LGP): la figura en que encaja ([LGP 51]), la validez de la transferencia ([LGP 52]) o la financiación
  admisible del suplemento ([LGP 55.1]) y su vía de autorización ([LGP 55.2], [LGP 55.3]), la
  aplicación del Fondo solo a los tres usos tasados, a necesidades inaplazables no discrecionales y con
  acuerdo del Consejo de Ministros ([LGP 50.1], [LGP 50.2]), su exclusión para la Deuda Pública y para
  los sistemas de financiación salvo el art. 58.c) ([LGP 59]) y el encaje en la dotación del Fondo y en
  el techo de gasto.
* **etapa 4, el pago y el interés de demora** (arts. 17, 24, 46 y 77 de la LGP): el pago ajustado al
  derecho reconocido y al crédito ([LGP 46], [LGP 77.1], [LGP 77.2]), el interés del acreedor cuando la
  Administración no paga en tres meses y él reclama ([LGP 24]) y el interés de demora de la cantidad a
  restituir por un pago indebido ([LGP 17.1], [LGP 17.2], [LGP 77.2]).
* **etapa 5, las medidas de estabilidad** (arts. 19 a 22 de la LOEPSF): la advertencia motivada
  ([LOEPSF 19.1]), el plazo de un mes y las medidas correctivas ([LOEPSF 19.2], [LOEPSF 20.4]), el
  plan económico-financiero ([LOEPSF 21.2]) y el plan de reequilibrio con la senda que exige el supuesto
  que lo motiva ([LOEPSF 22.1], [LOEPSF 22.2]).
* **el expediente** (`Expediente`, `esTramitable`): la composición de las cinco etapas sobre un mismo
  gasto, por la vía ordinaria —respeta las restricciones— o por la excepcional —no las respeta y lleva
  las medidas de los arts. 19 y siguientes—, con las consecuencias de cada etapa sobre el conjunto
  (`elCompromisoDelExpedienteCabeEnElMargen`, `elExpedienteNoAdmitePagoIndebido`,
  `elFondoNoCubreLaModificacionQueExcedeElDosPorCiento`, …).

Simplificaciones:

* Los importes y los saldos se reciben ya calculados en céntimos de euro y en puntos básicos del PIB,
  como en los dos módulos que se encadenan; el flujo no rehace la contabilidad nacional ni la
  liquidación del presupuesto.
  Caso: un PIB de un millón de euros entra como 100.000.000 de céntimos y el 44 por ciento del art. 13.1
  se compara con ese entero (440.000 euros de límite).
  Fuente: LGP arts. 34.1 y 46 y LOEPSF art. 11.6, textos consolidados ya citados en los módulos que se
  encadenan.
* El expediente es una composición de predicados sobre datos ya decididos, no un procedimiento con
  fechas: la cadena comprueba que cada etapa se cumple, no el orden temporal de los actos
  administrativos.
  Caso: un expediente cuyo pago material se documenta antes de la modificación de crédito se tramita
  igual, porque lo que se comprueba es que las cinco etapas se cumplan.
  Fuente: LGP arts. 51 a 55 y 73.1, que ordenan las figuras y las fases, no un calendario único.
* La vía de tramitación (`Via`) se recibe como dato del expediente: el modelo no decide si concurre la
  excepción del art. 11.3, que exige la apreciación del Congreso por mayoría absoluta y ya se formaliza
  en `EstabilidadPresupuestaria` (`Excepcion`, `procedeDeficitExcepcional`).
  Caso: un ejercicio con déficit estructural del 0,4 por ciento sin reformas estructurales incumple el
  art. 11.2, de modo que solo puede ir por la vía excepcional llevando las medidas del art. 19 y
  siguientes.
  Fuente: LOEPSF arts. 11.3 y 13.3, texto consolidado BOE-A-2012-5730.

Interpretaciones:

* [LOEPSF 4.2] El importe que el compromiso plurianual imputa a los ejercicios posteriores ha de caber
  en el margen del límite de deuda del ejercicio: el art. 4.2 define la sostenibilidad financiera como
  la capacidad de financiar «compromisos de gasto presentes y futuros» dentro de los límites de deuda
  pública, y el compromiso del art. 47 de la LGP es precisamente un compromiso futuro.
  Caso: con un límite de 440.000 euros y una deuda de 430.000, el margen es de 10.000 y un compromiso
  que imputa 26.000 euros a los dos ejercicios siguientes no es admisible aunque respete los porcentajes
  del art. 47.2.
  Fuente: LOEPSF art. 4.2 y LGP art. 47.1, textos consolidados ya citados.
* [LGP 46] El crédito con que se compara el pago es el que resulta de la modificación de la etapa 3, no
  el crédito inicial: el art. 42 destina los créditos a la finalidad que resulte «de las modificaciones
  aprobadas conforme a esta ley» y el art. 46 limita los compromisos al crédito autorizado, que es el
  vigente tras la modificación.
  Caso: un crédito inicial de 1.000 euros ampliado con un suplemento de 2.000 admite un pago de 3.000 y
  no uno de 3.001.
  Fuente: LGP arts. 42, 46 y 51, texto consolidado BOE-A-2003-21614.

Fricción:

* [LGP 50.1] y [LOEPSF 31] La LGP y la LOEPSF regulan dos fondos de contingencia con el mismo nombre y
  régimen distinto: la LGP dota el del Estado con el 2 por ciento de los gastos no financieros, tasa
  tres usos y exige acuerdo del Consejo de Ministros; la LOEPSF solo exige a cada Administración una
  dotación diferenciada para necesidades no discrecionales y no previstas y le deja fijar la cuantía. El
  módulo encadena el de la LGP (`dotacionDelFondoDelEjercicio`) y comprueba el de la LOEPSF como
  requisito de forma (`fondoDeContingenciaConforme`, importado del módulo de estabilidad).
  Caso: una dotación diferenciada de 1.000 euros para necesidades no previstas cumple el art. 31 de la
  LOEPSF aunque no llegue al 2 por ciento que el art. 50.1 de la LGP exige al Estado.
  Fuente: LGP art. 50.1 y LOEPSF art. 31, textos consolidados ya citados.

Laguna:

* [LGP 50.1] y [LGP 55.1] La LGP no dice qué ocurre cuando la modificación excede la dotación del Fondo:
  no fija si el exceso se cubre con baja en otros créditos, con Deuda Pública o ampliando el Fondo. El
  modelo exige que la modificación quepa en la dotación (`cabeEnLaDotacionDelFondo`) y deja la
  financiación del exceso fuera.
  Caso: un suplemento de 4.000 euros con una dotación de 3.000 no es admisible con cargo al Fondo, y la
  ley no dice cómo financiar los 1.000 euros restantes.
  Fuente: LGP arts. 50.1, 55.1 y 55.2, texto consolidado BOE-A-2003-21614.

No formalizado:

- [LGP 73.1] no formalizado en parte: las fases de aprobación del gasto y de reconocimiento de la
  obligación se dan por cumplidas al llegar a la etapa del pago; se formaliza la ordenación del pago y
  el pago material, con el control del crédito del art. 46 y del pago indebido del art. 77.
- [LOEPSF 20.5] a [LOEPSF 20.7] no formalizado en parte: los efectos del exceso de periodo medio de pago
  y la retención de recursos ya se formalizan en `EstabilidadPresupuestaria`; aquí solo se encadenan a
  través de los hechos del art. 25.1 (`HechosCoercitivos`), que el expediente no vuelve a comprobar.
- [LGP 17.3] no formalizado: el recargo del 25 por ciento sobre el interés legal es materia de la Ley
  58/2003, General Tributaria (art. 26.6), como advierte el módulo de la LGP.
-/

namespace LeyEspanola.Presupuestaria.Flujos

open LeyEspanola.Presupuestaria
open LeyEspanola.Presupuestaria.HaciendaYPresupuestos
open LeyEspanola.Presupuestaria.EstabilidadPresupuestaria

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. Las de los dos módulos que se
encadenan siguen en sus respectivos `Criterios`, que este no sustituye; aquí solo constan las que nacen del
encadenamiento. -/
structure Criterios where
  /-- [LOEPSF 30.1] [LGP 50.1] ¿Consume el techo de gasto no financiero la modificación financiada con el
  Fondo de Contingencia? `false` = no lo consume, porque el Fondo ya está dotado dentro del techo y la
  modificación solo traslada la cobertura a la sección que la necesita (lectura adoptada); `true` = la
  modificación se compara con el margen del techo y no cabe si lo supera.
  Caso: techo de gasto de 100.000 euros con 99.500 ya comprometidos y un suplemento de 1.000 financiado
  con el Fondo: con `false` se tramita y con `true` no cabe.
  Fuente: LOEPSF art. 30.1 y LGP arts. 50.1 y 55.1, que no dicen si la aplicación del Fondo reabre el
  techo de gasto. -/
  elTechoDeGastoLimitaLaModificacionConFondo : Bool := false
  /-- [LGP 17.1] [LGP 77.2] ¿Desde cuándo devenga interés la cantidad a restituir por un pago indebido?
  `true` = desde el pago indebido (lectura adoptada); `false` = desde el requerimiento de restitución.
  Caso: pago indebido de 200 euros el 1 de febrero y requerimiento de restitución el 1 de junio, al
  interés legal del 3,25 por ciento: con `true` devenga 213 céntimos (los 120 días que van de febrero a
  junio) y con `false` no devenga nada (cero días).
  Fuente: LGP arts. 17.1 y 77.2, texto consolidado BOE-A-2003-21614. -/
  laRestitucionDevengaInteresDesdeElPago : Bool := true

/-! ## La cadena de las cinco etapas -/

/-- Las cinco etapas que recorre un mismo gasto, en el orden en que se encadenan. -/
inductive Etapa where
  /-- El gasto ha de caber en los límites de déficit y de deuda del ejercicio y en el techo de gasto
  ([LOEPSF 11.2], [LOEPSF 13.2], [LOEPSF 30.1]). -/
  | restriccionDeEstabilidad
  /-- Se compromete el gasto, con su proyección en los ejercicios siguientes ([LGP 47]). -/
  | compromisoPlurianual
  /-- Se modifica el crédito, o se dota el gasto con el Fondo de Contingencia ([LGP 50] a [LGP 55]). -/
  | modificacionDeCredito
  /-- Se ordena el pago y se reconoce, en su caso, el interés de demora ([LGP 17], [LGP 24]). -/
  | pagoYInteresDeDemora
  /-- Si el flujo se sale de los límites, se adoptan las medidas de estabilidad ([LOEPSF 19] a
  [LOEPSF 22]). -/
  | medidasDeEstabilidad
  deriving DecidableEq, Repr

/-- El orden de la cadena, que es el de los hechos: primero el límite, después el compromiso, después la
cobertura presupuestaria, después el pago y, si hace falta, las medidas. -/
def ordenDeLasEtapas : List Etapa :=
  [.restriccionDeEstabilidad, .compromisoPlurianual, .modificacionDeCredito, .pagoYInteresDeDemora,
   .medidasDeEstabilidad]

/-- La cadena tiene cinco etapas. -/
theorem hayCincoEtapas : ordenDeLasEtapas.length = 5 := rfl

/-- Etapa siguiente de la cadena; `none` al terminarla. -/
def Etapa.siguiente : Etapa → Option Etapa
  | .restriccionDeEstabilidad => some .compromisoPlurianual
  | .compromisoPlurianual => some .modificacionDeCredito
  | .modificacionDeCredito => some .pagoYInteresDeDemora
  | .pagoYInteresDeDemora => some .medidasDeEstabilidad
  | .medidasDeEstabilidad => none

/-- Avanza `n` etapas desde una posición de la cadena. -/
def avanzar : Nat → Option Etapa → Option Etapa
  | 0, etapa => etapa
  | _ + 1, none => none
  | n + 1, some etapa => avanzar n etapa.siguiente

/-- Ninguna etapa es la siguiente de sí misma: la cadena no vuelve atrás. -/
theorem laCadenaNoSeRepite (e : Etapa) : e.siguiente ≠ some e := by
  cases e <;> decide

/-- Recorrida entera desde la primera etapa, la cadena termina. -/
theorem laCadenaTermina : avanzar 5 (some .restriccionDeEstabilidad) = none := rfl

/-- Toda etapa salvo la última tiene siguiente: la cadena no tiene huecos. -/
theorem cadaEtapaTieneSuSiguiente (e : Etapa) (h : e ≠ .medidasDeEstabilidad) :
    e.siguiente.isSome = true := by
  cases e <;> simp_all [Etapa.siguiente]

/-- La cadena empieza por la restricción de estabilidad. -/
example : avanzar 0 (some .restriccionDeEstabilidad) = some .restriccionDeEstabilidad := rfl
/-- Dos etapas después de la primera está la modificación de crédito. -/
example : avanzar 2 (some .restriccionDeEstabilidad) = some .modificacionDeCredito := rfl
/-- Después del pago solo queda la etapa de las medidas. -/
example : (Etapa.pagoYInteresDeDemora).siguiente = some .medidasDeEstabilidad := rfl

/-! ## Etapa 1. La restricción de estabilidad (LOEPSF arts. 11, 13 y 30) -/

/-- Los datos del ejercicio que fijan las restricciones de la primera etapa. -/
structure SituacionDelEjercicio where
  /-- [LOEPSF 2.1] Subsector de que se trata. -/
  subsector : Subsector
  /-- PIB nominal del ejercicio, al que se aplican los porcentajes del art. 13.1. -/
  pibNacional : Centimos
  /-- Deuda pública viva a la fecha de la operación. -/
  deudaActual : Centimos
  /-- [LOEPSF 11.2] Déficit estructural del ejercicio, en puntos básicos del PIB. -/
  deficitEstructural : PuntosBasicos := 0
  /-- Saldo presupuestario del ejercicio, en céntimos de euro (negativo = déficit). -/
  saldo : Saldo := 0
  /-- [LOEPSF 11.2] Hay reformas estructurales con efectos presupuestarios a largo plazo. -/
  reformasEstructurales : Bool := false
  /-- Límite de déficit estructural de la normativa europea, en puntos básicos del PIB. El módulo lo
  recibe como parámetro, igual que `EstabilidadPresupuestaria`: el 0,4 por ciento del art. 11.2 es el
  techo y el límite europeo puede ser inferior ([LOEPSF 11.2]). -/
  limiteEuropeo : PuntosBasicos := 40
  /-- [LOEPSF 11.5] Actúa la excepción del Fondo de Reserva. -/
  fondoDeReserva : Bool := false
  /-- [LOEPSF 30.1] Gasto no financiero total del ejercicio, antes de excluir las transferencias de los
  sistemas de financiación. -/
  gastoNoFinancieroTotal : Centimos := 0
  /-- [LOEPSF 30.1] Transferencias vinculadas a los sistemas de financiación de comunidades autónomas y
  corporaciones locales. -/
  transferenciasDeLosSistemasDeFinanciacion : Centimos := 0
  /-- Gasto no financiero ya comprometido con cargo al techo de gasto. -/
  gastoComprometido : Centimos := 0

/-- [LOEPSF 13.1] Límite de deuda del ejercicio: el porcentaje del PIB nacional que corresponde al
subsector, con el reparto del 44, 13 y 3 por ciento del precepto. -/
def limiteDeDeudaDelEjercicio (s : SituacionDelEjercicio) : Centimos :=
  limiteDeDeuda s.subsector s.pibNacional

/-- [LOEPSF 13.2] Deuda que aún cabe dentro del límite del art. 13.1: el margen con que cuenta el flujo
antes de que la Administración no pueda endeudarse netamente. -/
def margenDeDeuda (s : SituacionDelEjercicio) : Centimos :=
  limiteDeDeudaDelEjercicio s - s.deudaActual

/-- [LOEPSF 13.2] La deuda del ejercicio no supera el límite del art. 13.1. -/
def respetaElLimiteDeDeuda (s : SituacionDelEjercicio) : Prop :=
  puedeEndeudarseNetamente s.deudaActual (limiteDeDeudaDelEjercicio s)

instance (s : SituacionDelEjercicio) : Decidable (respetaElLimiteDeDeuda s) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [LOEPSF 11.2] [LOEPSF 11.4] [LOEPSF 11.5] El déficit estructural —o el saldo, en los subsectores que
han de mantener equilibrio— respeta el art. 11. -/
def respetaElLimiteDeDeficit (s : SituacionDelEjercicio) : Prop :=
  cumpleEstabilidad s.subsector s.deficitEstructural s.saldo s.reformasEstructurales s.limiteEuropeo
    s.fondoDeReserva

instance (s : SituacionDelEjercicio) : Decidable (respetaElLimiteDeDeficit s) :=
  inferInstanceAs (Decidable (cumpleEstabilidad _ _ _ _ _ _ _))

/-- [LOEPSF 30.1] Techo de gasto no financiero: el gasto no financiero total menos las transferencias
vinculadas a los sistemas de financiación. -/
def techoDeGastoDelEjercicio (s : SituacionDelEjercicio) : Centimos :=
  s.gastoNoFinancieroTotal - s.transferenciasDeLosSistemasDeFinanciacion

/-- Margen del techo de gasto que queda sin comprometer. -/
def margenDelTechoDeGasto (s : SituacionDelEjercicio) : Centimos :=
  techoDeGastoDelEjercicio s - s.gastoComprometido

/-- [LGP 50.1] Dotación del Fondo de Contingencia del ejercicio: el 2 por ciento de los gastos para
operaciones no financieras, excluidos los destinados a financiar a comunidades autónomas y entidades
locales en aplicación de sus sistemas de financiación, que es la misma base del techo de gasto del art.
30.1 de la LOEPSF. -/
def dotacionDelFondoDelEjercicio (s : SituacionDelEjercicio) : Centimos :=
  dotacionDelFondoDeContingencia s.gastoNoFinancieroTotal
    s.transferenciasDeLosSistemasDeFinanciacion

/-- [LOEPSF 11.2] [LOEPSF 13.2] La primera etapa de la cadena: el ejercicio respeta a la vez el límite de
déficit estructural y el de deuda. -/
def cumpleLaRestriccionDeEstabilidad (s : SituacionDelEjercicio) : Prop :=
  respetaElLimiteDeDeuda s ∧ respetaElLimiteDeDeficit s

instance (s : SituacionDelEjercicio) : Decidable (cumpleLaRestriccionDeEstabilidad s) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- La Administración central con un PIB de un millón de euros, 400.000 de deuda, un techo de gasto de
150.000 y 100.000 ya comprometidos. -/
def centralConMargen : SituacionDelEjercicio :=
  { subsector := .administracionCentral, pibNacional := euros 1000000, deudaActual := euros 400000,
    gastoNoFinancieroTotal := euros 200000, transferenciasDeLosSistemasDeFinanciacion := euros 50000,
    gastoComprometido := euros 100000 }

/-- La misma Administración central con la deuda en 430.000: solo quedan 10.000 de margen. -/
def centralConPocoMargen : SituacionDelEjercicio :=
  { centralConMargen with deudaActual := euros 430000 }

/-- La misma Administración central con la deuda un euro por encima del límite del art. 13.1. -/
def centralPorEncimaDelLimite : SituacionDelEjercicio :=
  { centralConMargen with deudaActual := euros 440001 }

/-- Una Corporación Local con equilibrio presupuestario y sin deuda. -/
def localEnEquilibrio : SituacionDelEjercicio :=
  { subsector := .corporacionesLocales, pibNacional := euros 1000000, deudaActual := 0,
    gastoNoFinancieroTotal := euros 200000, transferenciasDeLosSistemasDeFinanciacion := euros 50000,
    gastoComprometido := euros 100000 }

/-- La misma Corporación Local con un céntimo de déficit presupuestario. -/
def localConDeficit : SituacionDelEjercicio :=
  { localEnEquilibrio with saldo := -1 }

/-- El límite de la Administración central es el 44 por ciento del PIB ([LOEPSF 13.1]). -/
example : limiteDeDeudaDelEjercicio centralConMargen = euros 440000 := by decide
/-- El margen es lo que va de la deuda al límite ([LOEPSF 13.2]). -/
example : margenDeDeuda centralConMargen = euros 40000 := by decide
/-- El techo de gasto excluye las transferencias de los sistemas de financiación ([LOEPSF 30.1]). -/
example : techoDeGastoDelEjercicio centralConMargen = euros 150000 := by decide
/-- La dotación del Fondo es el 2 por ciento de esa misma base ([LGP 50.1]). -/
example : dotacionDelFondoDelEjercicio centralConMargen = euros 3000 := by decide
/-- La Administración central con la deuda dentro del límite y sin déficit cumple la primera etapa. -/
example : cumpleLaRestriccionDeEstabilidad centralConMargen := by decide
/-- Un euro por encima del límite de deuda la incumple ([LOEPSF 13.2]). -/
example : ¬ cumpleLaRestriccionDeEstabilidad centralPorEncimaDelLimite := by decide
/-- Una Corporación Local en equilibrio cumple la primera etapa. -/
example : cumpleLaRestriccionDeEstabilidad localEnEquilibrio := by decide
/-- Con un céntimo de déficit presupuestario ya no, aunque su deuda sea nula ([LOEPSF 11.4]). -/
example : ¬ cumpleLaRestriccionDeEstabilidad localConDeficit := by decide
/-- Con reformas estructurales, un déficit estructural del 0,4 por ciento cabe ([LOEPSF 11.2]). -/
example : respetaElLimiteDeDeficit
    { centralConMargen with deficitEstructural := 40, reformasEstructurales := true } := by decide
/-- Sin reformas estructurales, el mismo déficit estructural no cabe ([LOEPSF 11.2]). -/
example : ¬ respetaElLimiteDeDeficit { centralConMargen with deficitEstructural := 40 } := by decide

/-- [LOEPSF 13.1] El límite de deuda del ejercicio es el que fija el reparto del art. 13.1. -/
theorem elLimiteDeDeudaEsElDelArt131 (s : SituacionDelEjercicio) :
    limiteDeDeudaDelEjercicio s = limiteDeDeuda s.subsector s.pibNacional := rfl

/-- [LOEPSF 13.2] Dentro del límite, el margen más la deuda reconstruyen el límite. -/
theorem elMargenDeDeudaCompletaElLimite (s : SituacionDelEjercicio)
    (h : s.deudaActual ≤ limiteDeDeudaDelEjercicio s) :
    margenDeDeuda s + s.deudaActual = limiteDeDeudaDelEjercicio s := by
  unfold margenDeDeuda
  exact Nat.sub_add_cancel h

/-- [LOEPSF 13.2] Superar el límite de deuda cierra la primera etapa: la Administración ya no puede
endeudarse netamente. -/
theorem superarElLimiteCierraLaEtapa (s : SituacionDelEjercicio)
    (h : limiteDeDeudaDelEjercicio s < s.deudaActual) : ¬ cumpleLaRestriccionDeEstabilidad s :=
  fun hc => Nat.not_le_of_gt h hc.1

/-- [LOEPSF 13.1] Cuanta más deuda viva, menos margen: el mismo compromiso que cabía deja de caber. -/
theorem elMargenDecreceConLaDeuda (s : SituacionDelEjercicio) (masDeuda : Centimos) :
    margenDeDeuda { s with deudaActual := s.deudaActual + masDeuda } ≤ margenDeDeuda s := by
  unfold margenDeDeuda limiteDeDeudaDelEjercicio
  exact Nat.sub_le_sub_left (Nat.le_add_right s.deudaActual masDeuda) _

/-- [LOEPSF 11.2] Sin reformas estructurales no hay margen de déficit estructural: cualquier déficit
positivo incumple el art. 11.2. -/
theorem sinReformasNoCabeDeficitEstructural (d l : PuntosBasicos) (hd : 0 < d) :
    ¬ cumpleLimiteEstructural d false l := by
  unfold cumpleLimiteEstructural
  split
  · rw [limite_sinReformas]
    exact Nat.not_le_of_gt hd
  · exact Nat.not_le_of_gt hd

/-- [LOEPSF 11.4] Un subsector que ha de mantener el equilibrio incumple la primera etapa con déficit
presupuestario, por holgura estructural que tenga. -/
theorem conDeficitPresupuestarioNoHayEquilibrio (s : SituacionDelEjercicio)
    (hs : s.subsector = .corporacionesLocales) (h : s.saldo < 0) :
    ¬ respetaElLimiteDeDeficit s := by
  have hid : ¬ mantieneEquilibrioPresupuestario s.saldo := Int.not_le.mpr h
  simp [respetaElLimiteDeDeficit, cumpleEstabilidad, hs, exigeEquilibrioPresupuestario,
    excepcionDelFondoDeReserva, hid]

/-- [LOEPSF 30.1] El techo de gasto no supera el gasto no financiero total: la exclusión solo resta. -/
theorem elTechoDeGastoNoSuperaLosGastos (s : SituacionDelEjercicio) :
    techoDeGastoDelEjercicio s ≤ s.gastoNoFinancieroTotal :=
  elTechoDeGastoNoSuperaElTotal
    { gastoNoFinancieroTotal := s.gastoNoFinancieroTotal
      transferenciasDeLosSistemasDeFinanciacion := s.transferenciasDeLosSistemasDeFinanciacion
      coherenteConElObjetivoYLaReglaDeGasto := true }

/-- [LGP 50.1] La dotación del Fondo se calcula sobre el techo de gasto del art. 30.1 de la LOEPSF: la
base del 2 por ciento es la misma. -/
theorem laDotacionDelFondoSeCalculaSobreElTechoDeGasto (s : SituacionDelEjercicio) :
    dotacionDelFondoDelEjercicio s = aplicarPorcentaje (techoDeGastoDelEjercicio s) 2 := rfl

/-- [LGP 50.1] El Fondo no pasa del 2 por ciento de los gastos no financieros computables. -/
theorem laDotacionDelFondoNoPasaDelDosPorCiento (s : SituacionDelEjercicio) :
    dotacionDelFondoDelEjercicio s ≤ techoDeGastoDelEjercicio s :=
  el_fondo_no_pasa_del_dos_por_ciento (techoDeGastoDelEjercicio s)

/-! ## Etapa 2. El compromiso de gasto plurianual (LGP art. 47 y LOEPSF art. 4.2) -/

/-- [LGP 47.2] Importe que el compromiso imputa al conjunto de los ejercicios posteriores al corriente. -/
def importeComprometido (p : CompromisoPlurianual) : Centimos :=
  p.anualidades.foldl (fun acumulado importe => acumulado + importe) 0

/-- [LGP 47.1] [LGP 47.2] El compromiso es conforme al art. 47: se inicia en el ejercicio, no pasa de
cuatro anualidades posteriores y cada una cabe en su porcentaje o el compromiso está exento. -/
def compromisoConforme (p : CompromisoPlurianual) : Prop :=
  p.esConforme

instance (p : CompromisoPlurianual) : Decidable (compromisoConforme p) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [LOEPSF 4.2] Los compromisos de gasto futuros caben en el margen del límite de deuda: la
sostenibilidad financiera es la capacidad de financiarlos dentro de los límites de deuda pública. -/
def cabeEnElMargenDeDeuda (p : CompromisoPlurianual) (s : SituacionDelEjercicio) : Prop :=
  importeComprometido p ≤ margenDeDeuda s

instance (p : CompromisoPlurianual) (s : SituacionDelEjercicio) :
    Decidable (cabeEnElMargenDeDeuda p s) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [LGP 47] [LOEPSF 4.2] La segunda etapa: el compromiso es conforme al art. 47 y su importe futuro cabe
en el margen de deuda del ejercicio. -/
def compromisoAdmisible (p : CompromisoPlurianual) (s : SituacionDelEjercicio) : Prop :=
  compromisoConforme p ∧ cabeEnElMargenDeDeuda p s

instance (p : CompromisoPlurianual) (s : SituacionDelEjercicio) :
    Decidable (compromisoAdmisible p s) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Compromiso de dos anualidades con los porcentajes máximos del art. 47.2: 26.000 euros. -/
def compromisoDentroDelMargen : CompromisoPlurianual :=
  { creditoInicial := euros 20000, anualidades := [euros 14000, euros 12000] }

/-- Compromiso de cuatro anualidades, con 46.000 euros imputados a los ejercicios posteriores. -/
def compromisoFueraDelMargen : CompromisoPlurianual :=
  { creditoInicial := euros 20000,
    anualidades := [euros 14000, euros 12000, euros 10000, euros 10000] }

/-- El compromiso del art. 47.2 en el límite imputa 230.000 euros a los ejercicios posteriores. -/
example : importeComprometido plurianualEnElLimite = euros 230000 := by decide
/-- El de dos anualidades cabe en el margen de 40.000 euros del ejercicio. -/
example : compromisoAdmisible compromisoDentroDelMargen centralConMargen := by decide
/-- El de cuatro anualidades, con 46.000 euros, no cabe en ese margen ([LOEPSF 4.2]). -/
example : ¬ compromisoAdmisible compromisoFueraDelMargen centralConMargen := by decide
/-- Con la deuda en 430.000 el margen baja a 10.000 y el de dos anualidades tampoco cabe. -/
example : ¬ compromisoAdmisible compromisoDentroDelMargen centralConPocoMargen := by decide
/-- Un compromiso de cinco anualidades no es conforme al art. 47.2. -/
example : ¬ compromisoConforme plurianualDeCincoEjercicios := by decide

/-- [LGP 47.2] Ningún porcentaje del art. 47.2 supera el 100 por ciento del crédito inicial. -/
theorem porcentajeMaximoPlurianualNoSuperaCien (n : Nat) :
    porcentajeMaximoPlurianual n ≤ 100 := by
  rcases n with _ | _ | _ | _ | _ | m
  · decide
  · decide
  · decide
  · decide
  · decide
  · exact Nat.zero_le 100

/-- [LGP 47.2] [LGP 46] Toda anualidad de un compromiso que respeta los porcentajes del art. 47.2 cabe en
el crédito inicial: el 70, el 60 y el 50 por ciento no lo superan nunca. -/
theorem laAnualidadCabeEnElCredito (credito : Centimos) (anualidades : List Centimos) (n : Nat)
    (h : anualidadesCaben credito anualidades n = true) :
    ∀ importe ∈ anualidades, importe ≤ credito := by
  induction anualidades generalizing n with
  | nil => intro importe hmem; simp at hmem
  | cons primero resto ih =>
      intro importe hmem
      simp only [anualidadesCaben, Bool.and_eq_true] at h
      rcases List.mem_cons.mp hmem with rfl | hmem'
      · exact Nat.le_trans (of_decide_eq_true h.1)
          (porcentaje_no_supera_el_importe credito _
            (porcentajeMaximoPlurianualNoSuperaCien n))
      · exact ih (n + 1) h.2 importe hmem'

/-- [LGP 47.2] [LGP 46] La primera anualidad de un compromiso conforme y no exento cabe en el crédito
inicial. -/
theorem laPrimeraAnualidadCabeEnElCredito (p : CompromisoPlurianual) (primera : Centimos)
    (resto : List Centimos) (hp : p.anualidades = primera :: resto)
    (h : p.respetaLosPorcentajes) (hne : p.exentoDeLosPorcentajes = false) :
    primera ≤ p.creditoInicial := by
  unfold CompromisoPlurianual.respetaLosPorcentajes at h
  rw [hne] at h
  simp only [Bool.false_eq_true, false_or] at h
  rw [hp] at h
  exact laAnualidadCabeEnElCredito p.creditoInicial (primera :: resto) 1 h primera (by simp)

/-- [LGP 47.2] La exención de los porcentajes no alarga la cadena: cinco anualidades de la carga
financiera de la Deuda siguen sin caber. -/
theorem laExencionNoAlargaLaCadena (p : CompromisoPlurianual)
    (h : anualidadesMaximas < p.anualidades.length) : ¬ compromisoConforme p :=
  el_quinto_ejercicio_queda_fuera p h

/-- [LOEPSF 4.2] Un compromiso conforme al art. 47 de la LGP que no cabe en el margen de deuda no es
admisible: la conformidad presupuestaria no basta para la sostenibilidad financiera. -/
theorem elCompromisoFueraDelMargenNoEsAdmisible (p : CompromisoPlurianual)
    (s : SituacionDelEjercicio) (h : margenDeDeuda s < importeComprometido p) :
    ¬ compromisoAdmisible p s :=
  fun ha => Nat.not_le_of_gt h ha.2

/-! ## Etapa 3. La modificación de crédito y el Fondo de Contingencia (LGP arts. 50, 51, 52, 55 y 59) -/

/-- [LGP 50.1] Uso del Fondo de Contingencia que corresponde a cada figura del art. 51: solo las
ampliaciones, los créditos extraordinarios y suplementos y las incorporaciones se financian con él; la
transferencia y la generación no tienen uso del Fondo. -/
def usoDelFondoDeLaFigura : FiguraDeModificacion → UsoDelFondo
  | .ampliacion => .ampliacionDeCredito
  | .creditoExtraordinarioOSuplemento => .creditoExtraordinarioOSuplemento
  | .incorporacion => .incorporacionDeCredito
  | .transferencia => .otroUso
  | .generacion => .otroUso

/-- [LGP 50.1] La transferencia de crédito no se financia con el Fondo. -/
theorem laTransferenciaNoTieneUsoDelFondo :
    ¬ ElFondoPuedeFinanciar (usoDelFondoDeLaFigura .transferencia) := by decide

/-- [LGP 50.1] La generación de crédito tampoco. -/
theorem laGeneracionNoTieneUsoDelFondo :
    ¬ ElFondoPuedeFinanciar (usoDelFondoDeLaFigura .generacion) := by decide

/-- [LGP 50.1] Las tres figuras del art. 51 que sí se financian con el Fondo. -/
theorem soloTresFigurasTienenUsoDelFondo :
    ElFondoPuedeFinanciar (usoDelFondoDeLaFigura .ampliacion) ∧
      ElFondoPuedeFinanciar (usoDelFondoDeLaFigura .creditoExtraordinarioOSuplemento) ∧
        ElFondoPuedeFinanciar (usoDelFondoDeLaFigura .incorporacion) := by decide

/-- La modificación de crédito que da cobertura al gasto comprometido en la tercera etapa. -/
structure Modificacion where
  /-- [LGP 51] Figura del art. 51 en que encaja la modificación. -/
  figura : FiguraDeModificacion := .creditoExtraordinarioOSuplemento
  /-- [LGP 52] Transferencia propuesta, si la figura es la del art. 51.a. -/
  transferencia : Transferencia :=
    { origen := .operacionesCorrientes, destino := .operacionesCorrientes,
      seccionOrigen := 0, seccionDestino := 0 }
  /-- [LGP 55] Crédito extraordinario o suplemento propuesto, si la figura es la del art. 51.d. -/
  suplemento : CreditoExtraordinario :=
    { necesidad := .operacionesCorrientes, financiacion := .bajaEnElFondoDeContingencia }
  /-- [LGP 50.1] La modificación se financia con el Fondo de Contingencia. -/
  seFinanciaConElFondo : Bool := false
  /-- [LGP 50.1] Aplicación del Fondo que la financia, si se financia con él. -/
  fondo : AplicacionDelFondo :=
    { uso := .creditoExtraordinarioOSuplemento, inaplazableYNoDiscrecional := true,
      acuerdoDelConsejoDeMinistros := true }
  /-- Importe de la modificación. -/
  importe : Centimos := 0

/-- [LGP 52] Si la figura es la transferencia, ha de ser válida conforme a los apartados 1 a 3 del
art. 52. -/
def transferenciaConforme (m : Modificacion) : Prop :=
  m.figura ≠ .transferencia ∨ m.transferencia.esValida

instance (m : Modificacion) : Decidable (transferenciaConforme m) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LGP 55.1] Si la figura es el crédito extraordinario o suplemento, la necesidad y su financiación han
de ser las que el apartado 1 admite. -/
def suplementoConforme (m : Modificacion) : Prop :=
  m.figura ≠ .creditoExtraordinarioOSuplemento ∨
    financiacionAdmisible m.suplemento.necesidad m.suplemento.financiacion

instance (m : Modificacion) : Decidable (suplementoConforme m) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LGP 50.1] [LGP 50.2] [LGP 59] Si se financia con el Fondo, la aplicación ha de ser admisible —uso
tasado, necesidad inaplazable no discrecional, acuerdo del Consejo de Ministros y no excluida por el art.
59— y del uso que corresponde a la figura del art. 51. -/
def fondoConforme (m : Modificacion) : Prop :=
  m.seFinanciaConElFondo = false ∨
    (m.fondo.esAdmisible ∧ m.fondo.uso = usoDelFondoDeLaFigura m.figura)

instance (m : Modificacion) : Decidable (fondoConforme m) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LGP 50.1] La modificación financiada con el Fondo no puede exceder la dotación del Fondo. -/
def cabeEnLaDotacionDelFondo (m : Modificacion) (dotacionDelFondo : Centimos) : Prop :=
  m.seFinanciaConElFondo = false ∨ m.importe ≤ dotacionDelFondo

instance (m : Modificacion) (d : Centimos) : Decidable (cabeEnLaDotacionDelFondo m d) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LOEPSF 30.1] La modificación financiada con el Fondo cabe en el margen del techo de gasto cuando el
criterio adoptado lo exige; con el criterio por defecto el Fondo no reabre el techo. -/
def cabeEnElTechoDeGasto (m : Modificacion) (margenDelTecho : Centimos)
    (c : Criterios := {}) : Prop :=
  if c.elTechoDeGastoLimitaLaModificacionConFondo then
    m.seFinanciaConElFondo = false ∨ m.importe ≤ margenDelTecho
  else True

instance (m : Modificacion) (margen : Centimos) (c : Criterios) :
    Decidable (cabeEnElTechoDeGasto m margen c) := by
  unfold cabeEnElTechoDeGasto
  split <;> infer_instance

/-- [LGP 50] [LGP 51] [LGP 52] [LGP 55] La tercera etapa es admisible si la figura y su contenido cumplen
la LGP, la aplicación del Fondo es conforme y la modificación cabe en la dotación del Fondo y en el techo
de gasto. -/
def modificacionAdmisible (m : Modificacion) (dotacionDelFondo margenDelTecho : Centimos)
    (c : Criterios := {}) : Prop :=
  transferenciaConforme m ∧ suplementoConforme m ∧ fondoConforme m ∧
    cabeEnLaDotacionDelFondo m dotacionDelFondo ∧ cabeEnElTechoDeGasto m margenDelTecho c

instance (m : Modificacion) (d margen : Centimos) (c : Criterios) :
    Decidable (modificacionAdmisible m d margen c) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _))

/-- Suplemento de crédito corriente de 2.000 euros financiado con el Fondo ([LGP 55.1.a]). -/
def suplementoConFondo : Modificacion :=
  { figura := .creditoExtraordinarioOSuplemento, seFinanciaConElFondo := true, importe := euros 2000 }

/-- El mismo suplemento, pero con la Deuda Pública como financiación de un gasto corriente. -/
def suplementoConDeudaParaGastoCorriente : Modificacion :=
  { figura := .creditoExtraordinarioOSuplemento, seFinanciaConElFondo := true,
    suplemento := { necesidad := .operacionesCorrientes, financiacion := .deudaPublica },
    importe := euros 2000 }

/-- Suplemento de 4.000 euros con una dotación del Fondo de 3.000. -/
def suplementoQueExcedeLaDotacion : Modificacion :=
  { figura := .creditoExtraordinarioOSuplemento, seFinanciaConElFondo := true, importe := euros 4000 }

/-- Suplemento cuya aplicación del Fondo no se acordó en Consejo de Ministros ([LGP 50.2]). -/
def suplementoSinAcuerdo : Modificacion :=
  { figura := .creditoExtraordinarioOSuplemento, seFinanciaConElFondo := true, importe := euros 2000,
    fondo := { uso := .creditoExtraordinarioOSuplemento, inaplazableYNoDiscrecional := true } }

/-- Transferencia de capital a capital dentro de la misma sección, sin el Fondo. -/
def transferenciaSinFondo : Modificacion :=
  { figura := .transferencia, transferencia := transferenciaCapitalACapital }

/-- [LGP 50.1] Aplicación del Fondo con un uso no tasado, que no puede financiar modificación alguna. -/
def fondoDeUsoNoTasado : AplicacionDelFondo :=
  { uso := .otroUso, inaplazableYNoDiscrecional := true, acuerdoDelConsejoDeMinistros := true }

/-- La misma transferencia, pretendidamente financiada con el Fondo. -/
def transferenciaConFondo : Modificacion :=
  { figura := .transferencia, transferencia := transferenciaCapitalACapital,
    seFinanciaConElFondo := true, fondo := fondoDeUsoNoTasado, importe := euros 1000 }

/-- El suplemento corriente financiado con el Fondo es admisible ([LGP 50.1], [LGP 55.1.a]). -/
example : modificacionAdmisible suplementoConFondo (euros 3000) (euros 50000) := by decide
/-- La Deuda Pública no financia un gasto corriente ([LGP 55.1.a]). -/
example : ¬ modificacionAdmisible suplementoConDeudaParaGastoCorriente (euros 3000) (euros 50000) := by
  decide
/-- Un suplemento de 4.000 no cabe en una dotación de 3.000 ([LGP 50.1]). -/
example : ¬ modificacionAdmisible suplementoQueExcedeLaDotacion (euros 3000) (euros 50000) := by decide
/-- Sin acuerdo del Consejo de Ministros no hay aplicación del Fondo ([LGP 50.2]). -/
example : ¬ modificacionAdmisible suplementoSinAcuerdo (euros 3000) (euros 50000) := by decide
/-- La transferencia de capital a capital es válida sin el Fondo ([LGP 52.1.a]). -/
example : modificacionAdmisible transferenciaSinFondo (euros 3000) (euros 50000) := by decide
/-- Financiada con el Fondo, no: la transferencia no tiene uso del Fondo ([LGP 50.1]). -/
example : ¬ modificacionAdmisible transferenciaConFondo (euros 3000) (euros 50000) := by decide
/-- Con el criterio del techo, un suplemento de 2.000 no cabe en un margen de 1.000 ([LOEPSF 30.1]). -/
example : ¬ modificacionAdmisible suplementoConFondo (euros 3000) (euros 1000)
    { elTechoDeGastoLimitaLaModificacionConFondo := true } := by decide

/-- [LGP 50.1] Una transferencia de crédito no se financia con el Fondo: la figura no tiene uso del Fondo
y la aplicación deja de ser admisible. -/
theorem laTransferenciaNoSeFinanciaConElFondo (m : Modificacion) (hf : m.figura = .transferencia)
    (hn : m.seFinanciaConElFondo = true) : ¬ fondoConforme m := by
  intro h
  rcases h with hnone | hfondo
  · rw [hn] at hnone
    exact Bool.noConfusion hnone
  · have huso : m.fondo.uso = .otroUso := by rw [hfondo.2, hf]; rfl
    have hno : ¬ ElFondoPuedeFinanciar m.fondo.uso := by rw [huso]; exact id
    exact hno hfondo.1.1

/-- [LGP 50.1] Sin dotación no hay modificación con cargo al Fondo. -/
theorem sinDotacionNoHayModificacionConElFondo (m : Modificacion) (margen : Centimos)
    (hn : m.seFinanciaConElFondo = true) (hi : 0 < m.importe) (c : Criterios) :
    ¬ modificacionAdmisible m 0 margen c := by
  intro h
  have hcabe : m.importe ≤ 0 := by
    rcases h.2.2.2.1 with hnone | hle
    · rw [hn] at hnone
      exact Bool.noConfusion hnone
    · exact hle
  exact Nat.lt_irrefl 0 (Nat.lt_of_lt_of_le hi hcabe)

/-- [LGP 50.2] El acuerdo del Consejo de Ministros es lo que autoriza la aplicación del Fondo: sin él la
modificación no es admisible. -/
theorem sinAcuerdoDelConsejoNoHayModificacionConElFondo (m : Modificacion)
    (dotacion margen : Centimos) (hn : m.seFinanciaConElFondo = true)
    (ha : m.fondo.acuerdoDelConsejoDeMinistros = false) (c : Criterios) :
    ¬ modificacionAdmisible m dotacion margen c := by
  intro h
  have hfondo : m.fondo.esAdmisible := by
    rcases h.2.2.1 with hnone | hfondo
    · rw [hn] at hnone
      exact Bool.noConfusion hnone
    · exact hfondo.1
  exact el_fondo_exige_acuerdo_del_consejo m.fondo ha hfondo

/-- [LGP 59] El Fondo no financia el pago de la Deuda Pública ni los sistemas de financiación: la
modificación no es admisible por muy dotado que esté el Fondo. -/
theorem elArt59CierraLaEtapa (m : Modificacion) (dotacion margen : Centimos)
    (hn : m.seFinanciaConElFondo = true) (he : m.fondo.estaExcluidaPorElArt59 = true)
    (c : Criterios) : ¬ modificacionAdmisible m dotacion margen c := by
  intro h
  have hfondo : m.fondo.esAdmisible := by
    rcases h.2.2.1 with hnone | hfondo
    · rw [hn] at hnone
      exact Bool.noConfusion hnone
    · exact hfondo.1
  exact el_art59_excluye_del_fondo m.fondo he hfondo

/-- [LGP 55.2] [LGP 55.3] El suplemento del propio ejercicio financiado con el Fondo no exige proyecto de
ley: lo autoriza el Consejo de Ministros. -/
theorem elSuplementoDelPropioEjercicioLoAutorizaElConsejo (m : Modificacion)
    (hnec : m.suplemento.necesidad ≠ .operacionesFinancieras)
    (hfin : m.suplemento.financiacion = .bajaEnElFondoDeContingencia)
    (han : m.suplemento.deEjerciciosAnteriores = false) :
    ¬ m.suplemento.exigeProyectoDeLey := by
  unfold CreditoExtraordinario.exigeProyectoDeLey
  simp [hnec, hfin, han]

/-- [LGP 55.2.b] El suplemento financiado con baja en otros créditos no financieros exige proyecto de ley,
aunque atienda necesidades del propio ejercicio. -/
theorem elSuplementoConBajaEnOtrosCreditosExigeLey (c : CreditoExtraordinario)
    (h : c.financiacion = .bajaEnOtrosCreditosNoFinancieros) : c.exigeProyectoDeLey :=
  la_baja_en_otros_creditos_exige_ley c h

/-- [LGP 50.1] [LOEPSF 30.1] El Fondo no cubre una modificación que exceda el 2 por ciento del techo de
gasto: su dotación no pasa de ese porcentaje. -/
theorem elFondoNoCubreLaModificacionQueExcedeElDosPorCiento (m : Modificacion)
    (s : SituacionDelEjercicio) (hn : m.seFinanciaConElFondo = true)
    (h : techoDeGastoDelEjercicio s < m.importe) :
    ¬ modificacionAdmisible m (dotacionDelFondoDelEjercicio s) (margenDelTechoDeGasto s) := by
  intro hc
  have hcabe : m.importe ≤ dotacionDelFondoDelEjercicio s := by
    rcases hc.2.2.2.1 with hnone | hle
    · rw [hn] at hnone
      exact Bool.noConfusion hnone
    · exact hle
  have hdos := laDotacionDelFondoNoPasaDelDosPorCiento s
  exact Nat.lt_irrefl m.importe (Nat.lt_of_le_of_lt (Nat.le_trans hcabe hdos) h)

/-! ## Etapa 4. El pago y el interés de demora (LGP arts. 17, 24, 46 y 77) -/

/-- [LGP 24] Acreedor general cuya obligación sigue impagada y que reclama por escrito al cuarto mes. -/
def acreedorImpagadoAlCuartoMes : AcreedorDeLaHacienda :=
  { materia := .general, pagoDentroDeLosTresMeses := false, mesesHastaLaReclamacionEscrita := 4 }

/-- [LGP 77.1] Pago por error aritmético de 1.200 euros sobre un derecho reconocido de 1.000. -/
def pagoPorErrorDeImporte : Pago :=
  { importePagado := euros 1200, importeReconocido := euros 1000,
    errorMaterialAritmeticoODeHecho := true }

/-- Los datos de la cuarta etapa: el pago ordenado, el crédito en que se imputa, el interés que reclama
el acreedor y el de la cantidad a restituir. -/
structure PagoYDemora where
  /-- [LGP 77.1] El pago con cargo a la Hacienda Pública estatal. -/
  pago : Pago := { importePagado := 100, importeReconocido := 100 }
  /-- [LGP 46] Crédito autorizado en que el pago se imputa, ya con las modificaciones aprobadas. -/
  creditoAutorizado : Centimos := 100
  /-- [LGP 24] Acreedor que reclama el interés de demora. -/
  acreedor : AcreedorDeLaHacienda := {}
  /-- [LGP 17.1] Días transcurridos desde el vencimiento de la cantidad adeudada. -/
  diasDesdeElVencimiento : Nat := 0
  /-- [LGP 17.2] Períodos de cálculo del interés de demora de la cantidad adeudada. -/
  periodos : List PeriodoDeCalculo := []
  /-- [LGP 77.2] Días transcurridos desde el pago indebido. -/
  diasDesdeElPagoIndebido : Nat := 0
  /-- Días transcurridos desde el requerimiento de restitución. -/
  diasDesdeElRequerimientoDeRestitucion : Nat := 0

/-- [LGP 77.1] El pago se ajusta al derecho reconocido: no es indebido. -/
def pagoAjustadoAlDerecho (d : PagoYDemora) : Prop := ¬ d.pago.esIndebido

instance (d : PagoYDemora) : Decidable (pagoAjustadoAlDerecho d) :=
  inferInstanceAs (Decidable (¬ _))

/-- [LGP 46] El pago no supera el crédito autorizado. -/
def pagoCabeEnElCredito (d : PagoYDemora) : Prop := d.pago.importePagado ≤ d.creditoAutorizado

instance (d : PagoYDemora) : Decidable (pagoCabeEnElCredito d) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [LGP 24] El acreedor devenga el interés de demora del art. 24. -/
def devengaElInteresDelAcreedor (d : PagoYDemora) : Prop := d.acreedor.devengaInteres

instance (d : PagoYDemora) : Decidable (devengaElInteresDelAcreedor d) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [LGP 17.1] La cantidad adeudada a la Hacienda devenga interés desde el día siguiente al vencimiento. -/
def devengaElInteresDeLaHacienda (d : PagoYDemora) : Prop :=
  devengaInteresDesdeElVencimiento d.diasDesdeElVencimiento

instance (d : PagoYDemora) : Decidable (devengaElInteresDeLaHacienda d) :=
  inferInstanceAs (Decidable (0 < _))

/-- [LGP 17.2] Interés de demora de la cantidad reconocida, período a período. -/
def interesDeLaDeuda (d : PagoYDemora) : Centimos :=
  interesDeDemoraEnPeriodos d.pago.importeReconocido d.periodos

/-- [LGP 17.1] [LGP 77.2] Días que devenga la cantidad a restituir por el pago indebido, según el
criterio adoptado. -/
def diasDeLaRestitucion (d : PagoYDemora) (c : Criterios := {}) : Nat :=
  if c.laRestitucionDevengaInteresDesdeElPago then d.diasDesdeElPagoIndebido
  else d.diasDesdeElRequerimientoDeRestitucion

/-- [LGP 17.2] [LGP 77.2] Interés de demora de la cantidad a restituir, al interés legal del ejercicio y
prorrateado por días sobre el año de 365. -/
def interesDeLaRestitucion (d : PagoYDemora) (tipoLegal : PuntosBasicos)
    (c : Criterios := {}) : Centimos :=
  aplicarPuntosBasicos d.pago.cuantiaARestituir tipoLegal * diasDeLaRestitucion d c / 365

/-- [LGP 46] [LGP 77.1] [LGP 24] La cuarta etapa es conforme si el pago se ajusta al derecho reconocido,
cabe en el crédito autorizado y, cuando el acreedor devenga interés, el interés reconocido es positivo. -/
def etapaDePagoConforme (d : PagoYDemora) : Prop :=
  pagoAjustadoAlDerecho d ∧ pagoCabeEnElCredito d ∧
    (¬ devengaElInteresDelAcreedor d ∨ 0 < interesDeLaDeuda d)

instance (d : PagoYDemora) : Decidable (etapaDePagoConforme d) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [LGP 17.2] [LGP 24] Un pago por el que el acreedor devenga interés, sin período de cálculo, no pasa la
cuarta etapa: el interés reconocido sería cero. -/
theorem sinPeriodoDeCalculoNoHayPagoConforme (d : PagoYDemora)
    (hd : devengaElInteresDelAcreedor d) (hp : d.periodos = []) : ¬ etapaDePagoConforme d := by
  intro h
  rcases h.2.2 with hno | hpos
  · exact absurd hd hno
  · rw [interesDeLaDeuda, hp] at hpos
    exact Nat.lt_irrefl 0 hpos

/-- Pago correcto de 1.000 euros con crédito suficiente y sin acreedor que reclame. -/
def pagoCorrectoSinDemora : PagoYDemora :=
  { pago := { importePagado := euros 1000, importeReconocido := euros 1000 },
    creditoAutorizado := euros 1000 }

/-- Pago por error de 1.200 euros sobre un derecho de 1.000, con crédito de 1.200. -/
def pagoIndebidoConCreditoSuficiente : PagoYDemora :=
  { pago := pagoPorErrorDeImporte, creditoAutorizado := euros 1200, diasDesdeElPagoIndebido := 120 }

/-- Pago de lo reconocido que excede el crédito autorizado en 200 euros ([LGP 46]). -/
def pagoQueExcedeElCredito : PagoYDemora :=
  { pago := { importePagado := euros 1200, importeReconocido := euros 1200 },
    creditoAutorizado := euros 1000 }

/-- Obligación de 1.000 euros impagada, con el acreedor reclamando al cuarto mes y un año de interés
legal al 10 por ciento ([LGP 24], [LGP 17.2]). -/
def pagoImpagadoConInteres : PagoYDemora :=
  { pago := { importePagado := euros 1000, importeReconocido := euros 1000 },
    creditoAutorizado := euros 1000, acreedor := acreedorImpagadoAlCuartoMes,
    periodos := [periodoDeUnAnio 1000] }

/-- La misma obligación impagada, sin período de cálculo del interés. -/
def pagoImpagadoSinPeriodos : PagoYDemora :=
  { pago := { importePagado := euros 1000, importeReconocido := euros 1000 },
    creditoAutorizado := euros 1000, acreedor := acreedorImpagadoAlCuartoMes }

/-- El pago correcto pasa la cuarta etapa. -/
example : etapaDePagoConforme pagoCorrectoSinDemora := by decide
/-- Un pago que excede el crédito autorizado no la pasa ([LGP 46]). -/
example : ¬ etapaDePagoConforme pagoQueExcedeElCredito := by decide
/-- Un pago indebido tampoco ([LGP 77.1]). -/
example : ¬ etapaDePagoConforme pagoIndebidoConCreditoSuficiente := by decide
/-- El impago con reclamación al cuarto mes y un año al 10 por ciento sí, con 100 euros de interés. -/
example : etapaDePagoConforme pagoImpagadoConInteres := by decide
/-- Reclamado el interés sin período de cálculo, la etapa no se cumple: el interés sería cero. -/
example : ¬ etapaDePagoConforme pagoImpagadoSinPeriodos := by decide
/-- [LGP 17.2] El interés de la restitución de 200 euros al 3,25 por ciento durante 120 días. -/
example : interesDeLaRestitucion pagoIndebidoConCreditoSuficiente 325 = 213 := by decide
/-- Contado desde el requerimiento, los mismos 200 euros no devengan nada. -/
example : interesDeLaRestitucion pagoIndebidoConCreditoSuficiente 325
    { laRestitucionDevengaInteresDesdeElPago := false } = 0 := by decide
/-- El día del vencimiento no devenga interés ([LGP 17.1]). -/
example : ¬ devengaElInteresDeLaHacienda pagoImpagadoConInteres := by decide

/-- [LGP 17.1] Contar el interés desde el pago toma los días transcurridos desde el pago indebido. -/
theorem elCriterioDelPagoTomaLosDiasDelPago (d : PagoYDemora) :
    diasDeLaRestitucion d { laRestitucionDevengaInteresDesdeElPago := true } =
      d.diasDesdeElPagoIndebido :=
  ite_eq_left rfl

/-- [LGP 17.1] Contarlo desde el requerimiento toma los días del requerimiento. -/
theorem elCriterioDelRequerimientoTomaLosDiasDelRequerimiento (d : PagoYDemora) :
    diasDeLaRestitucion d { laRestitucionDevengaInteresDesdeElPago := false } =
      d.diasDesdeElRequerimientoDeRestitucion :=
  ite_eq_right (by decide)

/-- [LGP 17.1] [LGP 17.2] Contar el interés desde el pago nunca devenga menos que contarlo desde el
requerimiento, cuando el requerimiento es posterior al pago. -/
theorem elCriterioDelPagoNoDevengaMenos (d : PagoYDemora) (tipo : PuntosBasicos)
    (h : d.diasDesdeElRequerimientoDeRestitucion ≤ d.diasDesdeElPagoIndebido) :
    interesDeLaRestitucion d tipo { laRestitucionDevengaInteresDesdeElPago := false } ≤
      interesDeLaRestitucion d tipo := by
  unfold interesDeLaRestitucion
  rw [elCriterioDelRequerimientoTomaLosDiasDelRequerimiento,
    elCriterioDelPagoTomaLosDiasDelPago]
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- [LGP 77.2] Sin pago indebido no hay cantidad que restituir y, por tanto, no hay interés de la
restitución. -/
theorem sinPagoIndebidoNoHayInteresDeLaRestitucion (d : PagoYDemora) (tipo : PuntosBasicos)
    (c : Criterios) (h : ¬ d.pago.esIndebido) : interesDeLaRestitucion d tipo c = 0 := by
  unfold interesDeLaRestitucion
  rw [el_pago_correcto_no_se_restituye d.pago h]
  simp [aplicarPuntosBasicos]

/-- [LGP 77.2] La cantidad a restituir es la que el art. 77.2 obliga a devolver: el exceso si había
derecho de cobro. -/
theorem laRestitucionEsLaDelArt772 (d : PagoYDemora) (hi : d.pago.esIndebido)
    (hd : d.pago.tieneDerechoDeCobro = true) :
    d.pago.cuantiaARestituir = d.pago.importePagado - d.pago.importeReconocido :=
  el_pago_indebido_se_restituye_en_el_exceso d.pago hi hd

/-- [LGP 24] Pagada la obligación dentro de los tres meses, el acreedor no devenga interés. -/
theorem sinImpagoNoHayInteresDelAcreedor (d : PagoYDemora)
    (h : d.acreedor.pagoDentroDeLosTresMeses = true) : ¬ devengaElInteresDelAcreedor d :=
  sin_impago_no_hay_interes_del_acreedor d.acreedor h

/-- [LGP 24] En materia tributaria o expropiatoria rige la legislación específica y el acreedor no devenga
el interés del art. 24. -/
theorem materiaEspecificaNoDevengaElInteres (d : PagoYDemora)
    (h : d.acreedor.materia ≠ .general) : ¬ devengaElInteresDelAcreedor d :=
  materia_especifica_no_devenga d.acreedor h

/-- [LGP 17.2] El interés de la cantidad adeudada crece con el interés legal de la Ley de Presupuestos. -/
theorem elInteresDeLaDeudaCreceConElTipo (importe : Centimos) (tipo tipo' : PuntosBasicos)
    (h : tipo ≤ tipo') : aplicarPuntosBasicos importe tipo ≤ aplicarPuntosBasicos importe tipo' :=
  el_interes_crece_con_el_tipo importe tipo tipo' h

/-! ## Etapa 5. Las medidas de estabilidad (LOEPSF arts. 19 a 22) -/

/-- [LOEPSF 21.2] Plan económico-financiero con todo el contenido mínimo del art. 21.2 y la información
adicional europea del art. 21.3. -/
def planEconomicoFinancieroCompletoDelArt21 : PlanEconomicoFinanciero :=
  { causasDelIncumplimiento := true, previsionesTendenciales := true,
    medidasCuantificadasYCalendario := true, previsionesDeVariablesYSupuestos := true,
    analisisDeSensibilidad := true, cubreElAnioEnCursoYElSiguiente := true }

/-- [LOEPSF 22] Plan de reequilibrio con las dos sendas y el análisis de la dinámica de la deuda. -/
def planDeReequilibrioCompletoDelArt22 : PlanDeReequilibrio :=
  { causasDelIncumplimiento := true, previsionesTendenciales := true,
    medidasCuantificadasYCalendario := true, previsionesDeVariablesYSupuestos := true,
    analisisDeSensibilidad := true, cubreElAnioEnCursoYElSiguiente := true,
    sendaParaAlcanzarElObjetivo := true, sendaParaAlcanzarElObjetivoDeDeuda := true,
    analisisDeLaDinamicaDeLaDeuda := true }

/-- [LOEPSF 22.1] El mismo plan sin la senda del objetivo de estabilidad. -/
def planDeReequilibrioSinSendaDeEstabilidad : PlanDeReequilibrio :=
  { planDeReequilibrioCompletoDelArt22 with sendaParaAlcanzarElObjetivo := false }

/-- [LOEPSF 22.2.b)] El mismo plan sin el análisis de la dinámica de la deuda. -/
def planDeReequilibrioSinAnalisisDeLaDeuda : PlanDeReequilibrio :=
  { planDeReequilibrioCompletoDelArt22 with analisisDeLaDinamicaDeLaDeuda := false }

/-- [LOEPSF 21.2] Plan económico-financiero al que le falta el análisis de sensibilidad. -/
def planEconomicoSinAnalisisDeSensibilidad : PlanEconomicoFinanciero :=
  { planEconomicoFinancieroCompletoDelArt21 with analisisDeSensibilidad := false }

/-- [LOEPSF 19.1] Advertencia motivada, con audiencia previa y publicada. -/
def advertenciaConformeDelArt19 : Advertencia :=
  { riesgoApreciado := true, audienciaPrevia := true, motivada := true, publicada := true }

/-- [LOEPSF 19.1] La misma advertencia, sin motivar. -/
def advertenciaSinMotivar : Advertencia :=
  { riesgoApreciado := true, audienciaPrevia := true, motivada := false, publicada := true }

/-- Los datos de la quinta etapa: la advertencia, las medidas adoptadas y los planes. -/
structure MedidasDeEstabilidad where
  /-- [LOEPSF 19.1] La advertencia de riesgo de incumplimiento. -/
  advertencia : Advertencia := advertenciaConformeDelArt19
  /-- [LOEPSF 19.2] Se han adoptado las medidas necesarias en el plazo de un mes. -/
  medidasAdoptadas : Bool := true
  /-- [LOEPSF 19.2] El Ministro las aprecia suficientes. -/
  medidasSuficientes : Bool := true
  /-- [LOEPSF 20.4] Hay incumplimiento del objetivo, del límite de deuda o de la regla de gasto. -/
  hayIncumplimiento : Bool := false
  /-- [LOEPSF 20.4] Se ha formulado la advertencia previa del art. 19. -/
  advertenciaPrevia : Bool := false
  /-- [LOEPSF 21.2] Plan económico-financiero. -/
  planEconomico : PlanEconomicoFinanciero := planEconomicoFinancieroCompletoDelArt21
  /-- [LOEPSF 22] Plan de reequilibrio. -/
  planDeReequilibrio : PlanDeReequilibrio := planDeReequilibrioCompletoDelArt22
  /-- [LOEPSF 22] Supuesto que motiva el plan de reequilibrio. -/
  supuestoDelPlan : SupuestoDeReequilibrio := .deficitEstructuralDelArt11_3

/-- [LOEPSF 19.1] La advertencia cumple el art. 19.1. -/
def advertenciaDelArt19Conforme (m : MedidasDeEstabilidad) : Prop :=
  advertenciaConforme m.advertencia

instance (m : MedidasDeEstabilidad) : Decidable (advertenciaDelArt19Conforme m) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

/-- [LOEPSF 19.2] [LOEPSF 20.4] Se aplican las medidas correctivas: o no se adoptaron medidas en el plazo
de un mes, o el Ministro las aprecia insuficientes, o ha habido incumplimiento o advertencia previa. -/
def seAplicanLasCorrectivas (m : MedidasDeEstabilidad) : Prop :=
  seAplicanLasMedidasCorrectivas m.medidasAdoptadas m.medidasSuficientes ∨
    seAplicanLasMedidasDelArt20 m.hayIncumplimiento m.advertenciaPrevia

instance (m : MedidasDeEstabilidad) : Decidable (seAplicanLasCorrectivas m) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LOEPSF 21.2] El plan económico-financiero contiene el contenido mínimo del art. 21.2. -/
def planEconomicoDelArt21Completo (m : MedidasDeEstabilidad) : Prop :=
  planEconomicoFinancieroCompleto m.planEconomico

instance (m : MedidasDeEstabilidad) : Decidable (planEconomicoDelArt21Completo m) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LOEPSF 22] El plan de reequilibrio contiene lo que exige el supuesto que lo motiva. -/
def planDeReequilibrioDelArt22Completo (m : MedidasDeEstabilidad) : Prop :=
  planDeReequilibrioCompleto m.planDeReequilibrio m.supuestoDelPlan

instance (m : MedidasDeEstabilidad) : Decidable (planDeReequilibrioDelArt22Completo m) :=
  inferInstanceAs (Decidable (planDeReequilibrioCompleto _ _))

/-- [LOEPSF 19] [LOEPSF 20] [LOEPSF 21] [LOEPSF 22] La quinta etapa es conforme si la advertencia está
motivada, si las medidas correctivas llevan el plan económico-financiero del art. 21.2 y si el plan de
reequilibrio contiene lo que exige su supuesto. Simplificación: cuando la etapa se activa —vía
excepcional— el modelo da por exigible el plan de reequilibrio, que los arts. 11.3 y 13.3 solo imponen en
sus supuestos; lo comprueba con el supuesto que el expediente declara.
Caso: un expediente excepcional con el plan completo del art. 22 es conforme y uno al que le falta el
análisis de la dinámica de la deuda no lo es.
Fuente: LOEPSF arts. 11.3, 13.3 y 22, texto consolidado BOE-A-2012-5730. -/
def medidasDeEstabilidadConformes (m : MedidasDeEstabilidad) : Prop :=
  advertenciaDelArt19Conforme m ∧ (¬ seAplicanLasCorrectivas m ∨ planEconomicoDelArt21Completo m) ∧
    planDeReequilibrioDelArt22Completo m

instance (m : MedidasDeEstabilidad) : Decidable (medidasDeEstabilidadConformes m) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- Las medidas por defecto: advertencia motivada y ambos planes completos. -/
def medidasConformes : MedidasDeEstabilidad := {}

/-- Las medidas con la advertencia sin motivar. -/
def medidasSinAdvertenciaMotivada : MedidasDeEstabilidad :=
  { advertencia := advertenciaSinMotivar }

/-- Las medidas sin adoptar en el plazo de un mes y con el plan económico incompleto. -/
def medidasSinPlanEconomicoCompleto : MedidasDeEstabilidad :=
  { medidasAdoptadas := false, planEconomico := planEconomicoSinAnalisisDeSensibilidad }

/-- Las medidas adoptadas en plazo, con un plan económico incompleto que nadie exige. -/
def medidasConPlanEconomicoIncompleto : MedidasDeEstabilidad :=
  { planEconomico := planEconomicoSinAnalisisDeSensibilidad }

/-- Las medidas motivadas por el límite de deuda, sin el análisis de su dinámica. -/
def medidasDelLimiteDeDeudaSinAnalisis : MedidasDeEstabilidad :=
  { supuestoDelPlan := .limiteDeDeudaDelArt13_3,
    planDeReequilibrio := planDeReequilibrioSinAnalisisDeLaDeuda }

/-- Las medidas sin la senda del objetivo de estabilidad. -/
def medidasSinSendaDeEstabilidad : MedidasDeEstabilidad :=
  { planDeReequilibrio := planDeReequilibrioSinSendaDeEstabilidad }

/-- Las medidas por defecto son conformes ([LOEPSF 19.1], [LOEPSF 21.2], [LOEPSF 22]). -/
example : medidasDeEstabilidadConformes medidasConformes := by decide
/-- Una advertencia sin motivar no lo es ([LOEPSF 19.1]). -/
example : ¬ medidasDeEstabilidadConformes medidasSinAdvertenciaMotivada := by decide
/-- Sin medidas en el plazo de un mes, el plan económico-financiero es obligatorio y ha de estar completo
([LOEPSF 19.2], [LOEPSF 21.2]). -/
example : ¬ medidasDeEstabilidadConformes medidasSinPlanEconomicoCompleto := by decide
/-- Cumplido el plazo con medidas suficientes, el plan incompleto no impide la conformidad. -/
example : medidasDeEstabilidadConformes medidasConPlanEconomicoIncompleto := by decide
/-- Un plan motivado por el límite de deuda sin el análisis de su dinámica no es completo
([LOEPSF 22.2.b)]). -/
example : ¬ medidasDeEstabilidadConformes medidasDelLimiteDeDeudaSinAnalisis := by decide
/-- Sin la senda del objetivo de estabilidad no sirve para el supuesto del art. 11.3 ([LOEPSF 22.1]). -/
example : ¬ medidasDeEstabilidadConformes medidasSinSendaDeEstabilidad := by decide

/-- [LOEPSF 19.1] La advertencia que no está motivada cierra la quinta etapa: no hay medidas conformes. -/
theorem sinAdvertenciaMotivadaNoHayMedidas (m : MedidasDeEstabilidad)
    (h : m.advertencia.motivada = false) : ¬ medidasDeEstabilidadConformes m := by
  intro hc
  have h1 : advertenciaConforme m.advertencia := hc.1
  unfold advertenciaConforme at h1
  rw [h] at h1
  exact Bool.noConfusion h1.2.2.1

/-- [LOEPSF 19.2] Si se aplican las medidas correctivas, el plan económico-financiero del art. 21.2 es
obligatorio y ha de estar completo. -/
theorem laMedidaCorrectivaObligaAlPlanEconomico (m : MedidasDeEstabilidad)
    (hc : medidasDeEstabilidadConformes m) (ha : seAplicanLasCorrectivas m) :
    planEconomicoDelArt21Completo m := by
  rcases hc.2.1 with hno | hplan
  · exact absurd ha hno
  · exact hplan

/-- [LOEPSF 22.2] Un plan motivado por haber superado el límite de deuda ha de llevar la senda del
objetivo de deuda y el análisis de su dinámica. -/
theorem elPlanDeDeudaLlevaLaSendaYElAnalisis (p : PlanDeReequilibrio)
    (hc : planDeReequilibrioCompleto p .limiteDeDeudaDelArt13_3) :
    p.sendaParaAlcanzarElObjetivoDeDeuda = true ∧ p.analisisDeLaDinamicaDeLaDeuda = true := by
  unfold planDeReequilibrioCompleto at hc
  exact hc.2

/-- [LOEPSF 22.1] Un plan motivado por el déficit estructural excepcional ha de llevar la senda del
objetivo de estabilidad; no se le exige la de la deuda. -/
theorem elPlanDelArt113LlevaLaSendaDeEstabilidad (p : PlanDeReequilibrio)
    (hc : planDeReequilibrioCompleto p .deficitEstructuralDelArt11_3) :
    p.sendaParaAlcanzarElObjetivo = true := by
  unfold planDeReequilibrioCompleto at hc
  exact hc.2

/-- [LOEPSF 21.2] Sin el contenido del art. 21.2 no hay plan de reequilibrio completo en ninguno de los
dos supuestos del art. 22. -/
theorem sinElContenidoDelArt212NoHayPlanDeReequilibrio (p : PlanDeReequilibrio)
    (s : SupuestoDeReequilibrio)
    (h : ¬ planEconomicoFinancieroCompleto p.toPlanEconomicoFinanciero) :
    ¬ planDeReequilibrioCompleto p s := by
  intro hc
  unfold planDeReequilibrioCompleto at hc
  exact h hc.1

/-! ## El expediente completo: las cinco etapas sobre un mismo gasto -/

/-- Vía por la que se tramita el expediente. -/
inductive Via where
  /-- [LOEPSF 11.2] [LOEPSF 13.2] La ordinaria: el ejercicio respeta las restricciones del art. 11 y del
  art. 13. -/
  | ordinaria
  /-- [LOEPSF 11.3] [LOEPSF 19] a [LOEPSF 22] La excepcional: el ejercicio se aparta de los límites y el
  expediente lleva las medidas de estabilidad. -/
  | excepcional
  deriving DecidableEq, Repr

/-- Un expediente de gasto: un mismo gasto con sus cinco etapas. -/
structure Expediente where
  /-- Etapa 1: los datos del ejercicio. -/
  situacion : SituacionDelEjercicio
  /-- Etapa 2: el compromiso plurianual. -/
  compromiso : CompromisoPlurianual
  /-- Etapa 3: la modificación de crédito. -/
  modificacion : Modificacion
  /-- Etapa 4: el pago y el interés. -/
  pago : PagoYDemora
  /-- Etapa 5: las medidas de estabilidad. -/
  medidas : MedidasDeEstabilidad
  /-- Vía de tramitación del expediente. -/
  via : Via := .ordinaria

/-- [LOEPSF 11.2] [LOEPSF 13.2] La primera etapa del expediente. -/
def etapaDeRestriccion (e : Expediente) : Prop :=
  cumpleLaRestriccionDeEstabilidad e.situacion

instance (e : Expediente) : Decidable (etapaDeRestriccion e) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGP 47] [LOEPSF 4.2] La segunda etapa: el compromiso es conforme y cabe en el margen de deuda, salvo
que el expediente vaya por la vía excepcional. -/
def etapaDeCompromiso (e : Expediente) : Prop :=
  compromisoConforme e.compromiso ∧
    (e.via = .excepcional ∨ cabeEnElMargenDeDeuda e.compromiso e.situacion)

instance (e : Expediente) : Decidable (etapaDeCompromiso e) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGP 50] [LGP 51] [LGP 52] [LGP 55] La tercera etapa: la modificación es admisible, con la dotación
del Fondo y el margen del techo de gasto que resultan de la primera etapa. -/
def etapaDeModificacion (e : Expediente) (c : Criterios := {}) : Prop :=
  modificacionAdmisible e.modificacion (dotacionDelFondoDelEjercicio e.situacion)
    (margenDelTechoDeGasto e.situacion) c

instance (e : Expediente) (c : Criterios) : Decidable (etapaDeModificacion e c) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _))

/-- [LGP 17] [LGP 24] [LGP 46] [LGP 77] La cuarta etapa del expediente. -/
def etapaDePago (e : Expediente) : Prop :=
  etapaDePagoConforme e.pago

instance (e : Expediente) : Decidable (etapaDePago e) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [LOEPSF 19] [LOEPSF 20] [LOEPSF 21] [LOEPSF 22] La quinta etapa del expediente. -/
def etapaDeMedidas (e : Expediente) : Prop :=
  medidasDeEstabilidadConformes e.medidas

instance (e : Expediente) : Decidable (etapaDeMedidas e) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [LOEPSF 11.2] [LOEPSF 13.2] [LOEPSF 19] a [LOEPSF 22] La primera y la quinta etapa se resuelven según
la vía: por la ordinaria, respetando las restricciones del ejercicio; por la excepcional, con las medidas
de estabilidad conformes. -/
def etapaDeRestriccionYMedidas (e : Expediente) : Prop :=
  if e.via = .ordinaria then cumpleLaRestriccionDeEstabilidad e.situacion
  else medidasDeEstabilidadConformes e.medidas

instance (e : Expediente) : Decidable (etapaDeRestriccionYMedidas e) := by
  unfold etapaDeRestriccionYMedidas
  split <;> infer_instance

/-- [LOEPSF 11.2] [LOEPSF 13.2] [LOEPSF 19] a [LOEPSF 22] La etapa conjunta es la primera por la vía
ordinaria y la quinta por la excepcional: la cadena no comprueba las dos, sino la que la ley exige. -/
theorem laEtapaConjuntaEsLaDeLaVia (e : Expediente) :
    etapaDeRestriccionYMedidas e =
      (if e.via = .ordinaria then etapaDeRestriccion e else etapaDeMedidas e) := rfl

/-- [LGP 47] [LGP 50] [LGP 52] [LGP 55] [LGP 77] [LOEPSF 4.2] [LOEPSF 19] a [LOEPSF 22] El expediente es
tramitable si recorre las cinco etapas: tiene vía de tramitación y el compromiso, la modificación y el
pago son conformes. -/
def esTramitable (e : Expediente) (c : Criterios := {}) : Prop :=
  etapaDeRestriccionYMedidas e ∧ etapaDeCompromiso e ∧ etapaDeModificacion e c ∧ etapaDePago e

instance (e : Expediente) (c : Criterios) : Decidable (esTramitable e c) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

/-- El expediente que recorre las cinco etapas sin incidencias. -/
def expedienteCompleto : Expediente :=
  { situacion := centralConMargen
    compromiso := compromisoDentroDelMargen
    modificacion := suplementoConFondo
    pago := pagoCorrectoSinDemora
    medidas := medidasConformes }

/-- El mismo expediente en una Corporación Local con un céntimo de déficit presupuestario. -/
def expedienteLocalConDeficit : Expediente :=
  { expedienteCompleto with situacion := localConDeficit }

/-- El mismo expediente con el compromiso fuera del margen de deuda. -/
def expedienteConCompromisoExcesivo : Expediente :=
  { expedienteCompleto with situacion := centralConPocoMargen }

/-- El mismo expediente con una transferencia pretendidamente financiada con el Fondo. -/
def expedienteConTransferenciaConFondo : Expediente :=
  { expedienteCompleto with modificacion := transferenciaConFondo }

/-- El mismo expediente con un pago indebido. -/
def expedienteConPagoIndebido : Expediente :=
  { expedienteCompleto with pago := pagoIndebidoConCreditoSuficiente }

/-- El expediente de la Corporación Local incumplidora, por la vía excepcional con medidas conformes. -/
def expedienteExcepcional : Expediente :=
  { expedienteLocalConDeficit with via := .excepcional }

/-- El mismo expediente excepcional, con la advertencia sin motivar. -/
def expedienteExcepcionalSinMotivar : Expediente :=
  { expedienteExcepcional with medidas := medidasSinAdvertenciaMotivada }

/-- Escenario 1: el expediente completo recorre las cinco etapas y se tramita. -/
example : esTramitable expedienteCompleto := by decide
/-- Escenario 2: con déficit presupuestario en una Corporación Local falla la primera etapa. -/
example : ¬ esTramitable expedienteLocalConDeficit := by decide
/-- Escenario 3: con el compromiso fuera del margen de deuda falla la segunda etapa ([LOEPSF 4.2]). -/
example : ¬ esTramitable expedienteConCompromisoExcesivo := by decide
/-- Escenario 4: con la transferencia financiada con el Fondo falla la tercera etapa ([LGP 50.1]). -/
example : ¬ esTramitable expedienteConTransferenciaConFondo := by decide
/-- Escenario 5: con un pago indebido falla la cuarta etapa ([LGP 77.1]). -/
example : ¬ esTramitable expedienteConPagoIndebido := by decide
/-- Escenario 6: la misma Corporación Local incumplidora se tramita por la vía excepcional con las medidas
de los arts. 19 a 22. -/
example : esTramitable expedienteExcepcional := by decide
/-- Escenario 7: por la vía excepcional, sin la advertencia motivada del art. 19.1, tampoco. -/
example : ¬ esTramitable expedienteExcepcionalSinMotivar := by decide
/-- Escenario 8: el expediente completo no lleva medidas correctivas porque respeta las restricciones. -/
example : ¬ seAplicanLasCorrectivas expedienteCompleto.medidas := by decide
/-- Escenario 9: con la deuda un euro por encima del límite, la vía ordinaria no se abre
([LOEPSF 13.2]). -/
example : ¬ esTramitable { expedienteCompleto with situacion := centralPorEncimaDelLimite } := by decide

/-- [LOEPSF 11.2] [LOEPSF 13.2] En la vía ordinaria, el expediente respeta el límite de deuda y el de
déficit. -/
theorem elExpedienteOrdinarioRespetaLasRestricciones (e : Expediente) (hv : e.via = .ordinaria)
    (h : esTramitable e) : cumpleLaRestriccionDeEstabilidad e.situacion := by
  have h1 := h.1
  unfold etapaDeRestriccionYMedidas at h1
  rw [hv] at h1
  simpa using h1

/-- [LOEPSF 19] a [LOEPSF 22] En la vía excepcional, el expediente lleva las medidas de estabilidad
conformes. -/
theorem elExpedienteExcepcionalLlevaMedidas (e : Expediente) (hv : e.via = .excepcional)
    (h : esTramitable e) : medidasDeEstabilidadConformes e.medidas := by
  have h1 := h.1
  unfold etapaDeRestriccionYMedidas at h1
  rw [hv] at h1
  simpa using h1

/-- [LGP 47] El compromiso del expediente tramitable es conforme al art. 47. -/
theorem elCompromisoDelExpedienteEsConforme (e : Expediente) (h : esTramitable e) :
    compromisoConforme e.compromiso :=
  h.2.1.1

/-- [LOEPSF 4.2] Por la vía ordinaria, el compromiso del expediente tramitable cabe en el margen de
deuda. -/
theorem elCompromisoDelExpedienteCabeEnElMargen (e : Expediente) (hv : e.via = .ordinaria)
    (h : esTramitable e) : cabeEnElMargenDeDeuda e.compromiso e.situacion := by
  rcases h.2.1.2 with hvia | hmargen
  · rw [hv] at hvia
    exact absurd hvia (by decide)
  · exact hmargen

/-- [LGP 47.2] El compromiso del expediente tramitable no pasa de cuatro anualidades posteriores. -/
theorem elCompromisoDelExpedienteNoPasaDeCuatroAnualidades (e : Expediente)
    (h : esTramitable e) : e.compromiso.anualidades.length ≤ anualidadesMaximas :=
  h.2.1.1.2.1

/-- [LGP 50.1] [LOEPSF 30.1] La modificación del expediente tramitable cabe en la dotación del Fondo del
ejercicio cuando se financia con él. -/
theorem laModificacionDelExpedienteCabeEnElFondo (e : Expediente) (c : Criterios)
    (h : esTramitable e c) (hn : e.modificacion.seFinanciaConElFondo = true) :
    e.modificacion.importe ≤ dotacionDelFondoDelEjercicio e.situacion := by
  have hm := h.2.2.1
  unfold etapaDeModificacion at hm
  rcases hm.2.2.2.1 with hnone | hle
  · rw [hn] at hnone
    exact Bool.noConfusion hnone
  · exact hle

/-- [LGP 50.1] [LGP 50.2] La modificación del expediente tramitable que se financia con el Fondo lleva una
aplicación admisible del Fondo. -/
theorem elExpedienteLlevaUnaAplicacionAdmisibleDelFondo (e : Expediente) (c : Criterios)
    (h : esTramitable e c) (hn : e.modificacion.seFinanciaConElFondo = true) :
    e.modificacion.fondo.esAdmisible := by
  have hm := h.2.2.1
  unfold etapaDeModificacion at hm
  rcases hm.2.2.1 with hnone | hfondo
  · rw [hn] at hnone
    exact Bool.noConfusion hnone
  · exact hfondo.1

/-- [LGP 77.1] El expediente tramitable no admite un pago indebido. -/
theorem elExpedienteNoAdmitePagoIndebido (e : Expediente) (c : Criterios)
    (h : esTramitable e c) : ¬ e.pago.pago.esIndebido :=
  h.2.2.2.1

/-- [LGP 46] El pago del expediente tramitable no supera el crédito autorizado. -/
theorem elPagoDelExpedienteCabeEnElCredito (e : Expediente) (c : Criterios)
    (h : esTramitable e c) : e.pago.pago.importePagado ≤ e.pago.creditoAutorizado :=
  h.2.2.2.2.1

/-- [LGP 47] Cada etapa es necesaria: un compromiso que no es conforme al art. 47 impide tramitar el
expediente. -/
theorem sinCompromisoConformeNoHayExpediente (e : Expediente) (c : Criterios)
    (h : ¬ compromisoConforme e.compromiso) : ¬ esTramitable e c :=
  fun ht => h ht.2.1.1

/-- [LGP 77.1] Un pago indebido impide tramitar el expediente, aunque las demás etapas se cumplan. -/
theorem sinPagoAjustadoNoHayExpediente (e : Expediente) (c : Criterios)
    (h : e.pago.pago.esIndebido) : ¬ esTramitable e c :=
  fun ht => ht.2.2.2.1 h

/-- [LGP 50.1] Una transferencia financiada con el Fondo impide tramitar el expediente. -/
theorem laTransferenciaConFondoNoSeTramita (e : Expediente) (c : Criterios)
    (hf : e.modificacion.figura = .transferencia)
    (hn : e.modificacion.seFinanciaConElFondo = true) : ¬ esTramitable e c := by
  intro ht
  have hm := ht.2.2.1
  unfold etapaDeModificacion at hm
  exact laTransferenciaNoSeFinanciaConElFondo e.modificacion hf hn hm.2.2.1

/-- [LOEPSF 13.2] [LOEPSF 4.2] Con la deuda por encima del límite del ejercicio, la vía ordinaria no se
abre: el expediente no se tramita. -/
theorem elExpedienteNoSeTramitaConLaDeudaPorEncimaDelLimite (e : Expediente) (c : Criterios)
    (h : limiteDeDeudaDelEjercicio e.situacion < e.situacion.deudaActual) :
    ¬ esTramitable { e with via := .ordinaria } c := by
  intro ht
  have h1 := ht.1
  unfold etapaDeRestriccionYMedidas at h1
  exact superarElLimiteCierraLaEtapa e.situacion h (by simpa using h1)

end LeyEspanola.Presupuestaria.Flujos
