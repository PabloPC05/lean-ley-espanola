import LeyEspanola.Nucleo.Tiempo

/-!
# Estatuto de los Trabajadores. Contratos de duración determinada y fijo-discontinuo (arts. 15 y 16)

Texto de partida: texto refundido de la Ley del Estatuto de los Trabajadores, aprobado por el Real
Decreto Legislativo 2/2015, de 23 de octubre, consolidado en `fuentes/es/BOE-A-2015-11430.md`. Los
dos artículos están en la redacción del Real Decreto-ley 32/2021, de 28 de diciembre (en vigor desde
el 30 de marzo de 2022), con las modificaciones posteriores: el art. 15.2 por la disposición final 11
de la Ley 1/2025 y el art. 15.7 por el Real Decreto-ley 39/2026, que además suprime el apartado 8 del
art. 16 y renumera el 9 como 7.

Se formaliza:
* la presunción de contrato indefinido y las dos únicas causas de temporalidad, con la precisión que
  el contrato debe contener en los tres extremos del párrafo tercero ([ET 15.1]);
* las circunstancias de la producción: qué son y qué queda fuera, la duración máxima de seis meses o
  un año por convenio sectorial, la prórroga única, el régimen de las situaciones ocasionales y
  previsibles (noventa días en el año natural, ciento veinte en el sector agrario y agroalimentario,
  sin uso continuado y con previsión anual a la representación legal), la cobertura de campañas
  agrícolas, ganaderas y forestales y la prohibición de identificar como causa la actividad habitual
  de una contrata ([ET 15.2]);
* el contrato de sustitución en sus tres modalidades: reserva de puesto con inicio anticipado,
  jornada reducida y cobertura durante un proceso de selección o promoción ([ET 15.3]);
* la conversión en fija por incumplimiento del art. 15 y por falta de alta en la Seguridad Social
  ([ET 15.4]);
* el encadenamiento de contratos por circunstancias de la producción y la regla del puesto de trabajo
  ([ET 15.5]);
* la igualdad de derechos y el cómputo de la antigüedad ([ET 15.6]);
* la notificación a la representación legal ([ET 15.7]), el contenido convencional ([ET 15.8]) y el
  documento justificativo y el certificado del servicio público de empleo ([ET 15.9]);
* los supuestos del contrato fijo-discontinuo ([ET 16.1]), su forma escrita ([ET 16.2]), el
  llamamiento y su plazo de reclamación ([ET 16.3]), la inactividad entre subcontratas ([ET 16.4]),
  el contenido de los convenios sectoriales ([ET 16.5]), la ausencia de perjuicios y la antigüedad
  ([ET 16.6]) y la prioridad en la formación ([ET 16.7]).

No formalizado (y por qué):
- [ET 16.4] no formalizado en parte: el texto ordena a la empresa adoptar «las medidas coyunturales o
  definitivas que procedan» sin decir cuáles ni en qué plazo; el modelo solo comprueba cuándo se ha
  rebasado el plazo de inactividad, que es lo que el precepto fija.
- [ET 15.8] no formalizado en parte: el precepto habilita a los convenios a fijar planes, criterios y
  porcentajes, y el modelo registra lo que pueden fijar y cuándo se incumple un porcentaje, pero no
  las consecuencias del incumplimiento, que el propio precepto deja al convenio.

Simplificaciones:
* El art. 15.2 cuenta los días de uso «independientemente de las personas trabajadoras que sean
  necesarias»: el modelo cuenta días de utilización de la modalidad, no personas.
  Caso: treinta personas contratadas en los mismos noventa días del año consumen noventa días, no dos
  mil setecientos.
  Fuente: art. 15.2, párrafo quinto, que dice exactamente «independientemente de las personas
  trabajadoras que sean necesarias para atender en cada uno de dichos días las concretas
  situaciones».
* El art. 15.5 exige que los contratos de la cadena sean «con la misma empresa o grupo de empresas» y
  añade que la regla se aplica también en los supuestos de sucesión o subrogación empresarial. El
  modelo no reconstruye el título de la sucesión: asigna a los contratos anteriores y posteriores el
  mismo identificador de titularidad.
  Caso: quien releva en la contrata a la empresa anterior subroga a una persona con dos contratos de
  once y diez meses: al llevar los dos el mismo titular, la cadena computa veintiuno y hay conversión.
  Fuente: art. 15.5, párrafo primero, última frase, y el art. 44 del Estatuto, que no forma parte de
  este módulo.
* El art. 15.2 fija la cobertura de campañas en «ciento veinte jornadas reales» y el modelo la cuenta
  como cifra propia de la campaña, sin identificarla con los días de uso del párrafo quinto.
  Caso: una campaña de doscientos días naturales con ciento diez jornadas reales está dentro del
  límite de jornadas y fuera del de días de uso.
  Fuente: art. 15.2, párrafos quinto y séptimo (ver la fricción anotada más abajo).
* El art. 15.3 admite que la prestación se inicie antes de la ausencia durante «el tiempo
  imprescindible para garantizar el desempeño adecuado del puesto y, como máximo, durante quince
  días»: el modelo comprueba el máximo legal y toma como hecho declarado que la coincidencia en las
  funciones es la imprescindible.
  Caso: quien empieza diez días antes y coincide en las funciones entra en el precepto; quien empieza
  veinte días antes, no.
  Fuente: art. 15.3, párrafo primero.
* El art. 16.4 mide la inactividad entre subcontratas en meses enteros, como el precepto («tres
  meses», «plazo máximo de inactividad entre subcontratas»).
  Caso: tres meses de inactividad sin previsión convencional están en el plazo; cuatro meses, fuera.
  Fuente: art. 16.4, párrafo segundo.
* El art. 15.4, párrafo segundo, remite al plazo que la ley permite fijar para el periodo de prueba:
  el modelo lo recibe como dato (`diasDePeriodoDePrueba`) en lugar de reproducir el art. 14.2.
  Caso: con seis meses de periodo de prueba posible, doscientos días sin alta hacen fija a la
  persona; con dos meses, no.
  Fuente: art. 14.2 del Estatuto, fuera del alcance de este módulo.

Interpretaciones:
* El art. 15.5 no dice dónde empieza la ventana de veinticuatro meses: el modelo la ancla en el mes
  de inicio de cada uno de los contratos de la persona. No se pierde ningún supuesto, porque toda
  ventana con más de dieciocho meses cubiertos puede desplazarse hasta el inicio del primer contrato
  que cubre un mes de ella.
  Caso: contratos de once y diez meses separados por tres de interrupción: la ventana que empieza en
  el primero cubre veintiuno y hay conversión.
  Fuente: art. 15.5, párrafo primero.
* El art. 15.4 dice «incumpliendo lo establecido en este artículo» sin distinguir los incumplimientos
  que condicionan la causa y la duración de los que solo incumplen deberes de información. El modelo
  adopta la lectura restringida y deja la otra en `Criterios.todoIncumplimientoDelArt15DaFijeza`.
  Caso: contrato con causa y duración correctas pero sin trasladar la previsión anual a la
  representación legal: con la lectura adoptada no hay conversión.
  Fuente: art. 15.4, párrafo primero; art. 15.2, párrafo sexto.
* El art. 15.3 prohíbe «un nuevo contrato con el mismo objeto una vez superada dicha duración máxima»:
  el modelo hace que los contratos anteriores con el mismo objeto consuman el máximo, y deja la
  lectura literal en `Criterios.laCadenaDeSeleccionConsumeElMaximo`.
  Caso: tres meses de cobertura y un mes más con el mismo objeto: con la lectura adoptada el segundo
  contrato no cabe.
  Fuente: art. 15.3, párrafo tercero.
* El art. 15.2 permite al convenio sectorial ampliar la duración máxima hasta un año: el modelo toma
  la cifra del convenio tal cual y solo le pone el techo legal de doce meses, de modo que un convenio
  que fije nueve meses se respeta.
  Caso: convenio sectorial que fija nueve meses: el contrato de ocho es conforme y el de diez, no.
  Fuente: art. 15.2, párrafo tercero.
* El art. 16.6 exceptúa del cómputo de toda la relación las condiciones «que exijan otro tratamiento
  en atención a su naturaleza» y exige que responda a «criterios de objetividad, proporcionalidad y
  transparencia»: el modelo exige los cuatro extremos a la vez.
  Caso: una prima que se paga por servicios efectivos, justificada y transparente, no se rige por la
  antigüedad de toda la relación; otra que solo se apoya en la naturaleza del trabajo, sin
  proporcionalidad, sí.
  Fuente: art. 16.6, párrafo segundo.
* El art. 15.9 no dice qué ocurre si la empresa no entrega el documento: el modelo mantiene la
  condición de fija adquirida por el transcurso del plazo y trata el documento como un deber de la
  empresa.
  Caso: la persona no recibe el documento y sigue siendo fija; la empresa incumple el art. 15.9.
  Fuente: art. 15.4 y art. 15.9, que sitúan la conversión en el cumplimiento del plazo y no en la
  entrega del documento.
* El art. 16.3 exige al llamamiento «una antelación adecuada» sin cifra: el modelo la recibe como
  parámetro (`antelacionAdecuada`) y no inventa un número.
  Caso: con una antelación exigida de quince días, un llamamiento notificado diez días antes no es
  conforme.
  Fuente: art. 16.3, párrafo primero.

Dudas:
* El art. 15.2 dice que las concretas situaciones «deberán estar debidamente identificadas en el
  contrato» sin decir con qué detalle; el modelo toma como hecho declarado que lo están.
  Caso: el contrato que dice «campaña de recolección, del 1 al 30 de abril» frente al que dice
  «campaña de recolección».
  Fuente: art. 15.2, párrafo quinto.

Fricciones:
* El art. 15.2 usa dos unidades distintas para límites del mismo orden en el sector agrario: «ciento
  veinte días en el año natural» en el párrafo quinto y «ciento veinte jornadas reales» en el
  párrafo séptimo. El modelo las separa (`UsoAnual.limite` y `CampaniaAgricola.jornadasReales`), de
  modo que un uso puede estar dentro de uno y fuera del otro.
  Caso: ciento veinte días de uso con cien jornadas reales: dentro del límite de días y del de
  jornadas.
  Fuente: art. 15.2, párrafos quinto y séptimo.
* El art. 15.2 prohíbe identificar como causa la actividad habitual de una contrata, y el art. 16.1
  admite el fijo-discontinuo precisamente para las contratas previsibles que forman parte de la
  actividad ordinaria de la empresa: la misma necesidad no cabe en un contrato temporal y sí en un
  fijo-discontinuo.
  Caso: contrata ordinaria y previsible de tres meses: no cabe como contrato por circunstancias de la
  producción y sí como fijo-discontinuo.
  Fuente: art. 15.2, párrafo octavo, y art. 16.1, párrafo segundo.

Lagunas:
* El art. 15.2 no fija la interrupción mínima entre dos usos de los noventa días («no podrán ser
  utilizados de manera continuada»); el módulo la deja en
  `Criterios.interrupcionMinimaEnDiasPrevisibles`.
  Caso: dos periodos de cuarenta y cinco días separados por un solo día de interrupción.
  Fuente: art. 15.2, párrafo sexto.
* El art. 15.5 no dice si los dos contratos exigidos han de estar dentro de la ventana de
  veinticuatro meses; el módulo lo deja en `Criterios.contratosDeLaCadenaSoloEnLaVentana`.
  Caso: un contrato de veinte meses y otro de tres, tres años antes.
  Fuente: art. 15.5, párrafo primero.
* El art. 16.3 no fija el plazo para reclamar por falta de llamamiento: solo dice cuándo empieza a
  contarse. El módulo formaliza el inicio (`inicioDelPlazoDeReclamacion`) y deja el plazo fuera.
  Caso: la persona conoce la falta de llamamiento sesenta días después de que se produjera.
  Fuente: art. 16.3, párrafo tercero, y art. 59.3 del Estatuto, fuera del alcance de este módulo.
-/

namespace LeyEspanola.ET.ContratosTemporales

open LeyEspanola

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 15.2: los noventa días (ciento veinte en el sector agrario y agroalimentario) «no podrán
  ser utilizados de manera continuada». Días de interrupción mínima que el modelo exige entre dos
  periodos de uso; `1` = basta con que los días no sean consecutivos, que es la lectura adoptada.
  Caso: dos periodos de cuarenta y cinco días separados por un solo día: con `1` son conformes; con
  `2`, no.
  Fuente: el art. 15.2, párrafo sexto, no fija la interrupción; ver la laguna del docstring del
  módulo. -/
  interrupcionMinimaEnDiasPrevisibles : Nat := 1
  /-- Art. 15.5: ¿los dos contratos exigidos han de estar dentro de la ventana de veinticuatro meses?
  `true` = sí, que es la lectura adoptada; `false` = basta con que la persona haya tenido dos
  contratos por circunstancias de la producción en cualquier momento de su relación.
  Caso: un contrato de veinte meses y otro de tres, tres años antes: con `true` no hay conversión
  (solo hay un contrato en la ventana); con `false`, sí.
  Fuente: el art. 15.5, párrafo primero, sitúa el plazo de dieciocho meses «en un periodo de
  veinticuatro» y no precisa dónde han de caer los contratos. -/
  contratosDeLaCadenaSoloEnLaVentana : Bool := true
  /-- Art. 15.4: ¿cualquier incumplimiento del art. 15 convierte en fija, o solo los que condicionan
  la causa y la duración? `false` = solo estos últimos, que es la lectura adoptada.
  Caso: contrato con causa y duración correctas, pero sin trasladar a la representación legal la
  previsión anual del art. 15.2: con `false` no hay conversión; con `true`, sí.
  Fuente: el art. 15.4, párrafo primero, dice «incumpliendo lo establecido en este artículo» sin
  distinguir. -/
  todoIncumplimientoDelArt15DaFijeza : Bool := false
  /-- Art. 15.3: la duración de los contratos anteriores con el mismo objeto, ¿consume el máximo de
  tres meses? `true` = sí, que es la lectura adoptada; `false` = la prohibición solo alcanza al
  contrato nuevo celebrado cuando el anterior ya había superado el máximo.
  Caso: tres meses de cobertura y, después, un mes más con el mismo objeto: con `true` el segundo
  contrato no cabe; con `false`, sí.
  Fuente: el art. 15.3, párrafo tercero, dice «ni pueda celebrarse un nuevo contrato con el mismo
  objeto una vez superada dicha duración máxima». -/
  laCadenaDeSeleccionConsumeElMaximo : Bool := true

/-! ## Art. 15.1. Presunción de indefinición y causa de la temporalidad -/

/-- Las dos únicas modalidades de contrato de duración determinada que admite el art. 15.1 tras el
Real Decreto-ley 32/2021: por circunstancias de la producción o por sustitución de persona
trabajadora. -/
inductive CausaTemporal where
  /-- Art. 15.2. -/
  | produccion
  /-- Art. 15.3. -/
  | sustitucion
  deriving Repr, DecidableEq

/-- [ET 15.1] Solo caben esas dos causas: no hay una tercera modalidad de contrato temporal. -/
theorem solo_dos_causas (c : CausaTemporal) : c = .produccion ∨ c = .sustitucion := by
  cases c <;> simp

/-- Los tres extremos que el contrato debe especificar con precisión para que concurra causa
justificada de temporalidad ([ET 15.1], párrafo tercero). -/
structure JustificacionCausal where
  /-- La causa habilitante de la contratación temporal. -/
  causaHabilitante : Bool
  /-- Las circunstancias concretas que la justifican. -/
  circunstanciasConcretas : Bool
  /-- Su conexión con la duración prevista. -/
  conexionConLaDuracion : Bool
  deriving Repr, DecidableEq

/-- [ET 15.1] Los tres extremos han de constar: la causa, las circunstancias y su conexión con la
duración. -/
def JustificacionCausal.Completa (j : JustificacionCausal) : Prop :=
  j.causaHabilitante = true ∧ j.circunstanciasConcretas = true ∧ j.conexionConLaDuracion = true

instance (j : JustificacionCausal) : Decidable j.Completa :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- Un contrato de trabajo con la causa de temporalidad que se le atribuye ([ET 15.1]). -/
structure Contrato where
  causa : CausaTemporal
  justificacion : JustificacionCausal
  deriving Repr, DecidableEq

/-- [ET 15.1] Concurre causa justificada de temporalidad cuando el contrato especifica con precisión
la causa habilitante, las circunstancias concretas y su conexión con la duración prevista. -/
def CausaJustificada (k : Contrato) : Prop := k.justificacion.Completa

instance (k : Contrato) : Decidable (CausaJustificada k) :=
  inferInstanceAs (Decidable k.justificacion.Completa)

/-- [ET 15.1] El contrato de trabajo se presume concertado por tiempo indefinido: sin causa
justificada de temporalidad, la duración es indefinida. -/
def PresuncionDeIndefinido (k : Contrato) : Prop := ¬ CausaJustificada k

instance (k : Contrato) : Decidable (PresuncionDeIndefinido k) :=
  inferInstanceAs (Decidable (¬ CausaJustificada k))

/-- [ET 15.1] Un contrato por circunstancias de la producción con los tres extremos especificados. -/
example : CausaJustificada
    { causa := .produccion,
      justificacion := { causaHabilitante := true, circunstanciasConcretas := true,
                          conexionConLaDuracion := true } } := by decide

/-- [ET 15.1] Sin la conexión con la duración prevista no hay causa justificada, aunque el contrato
invoque la causa y describa las circunstancias. -/
example : ¬ CausaJustificada
    { causa := .produccion,
      justificacion := { causaHabilitante := true, circunstanciasConcretas := true,
                          conexionConLaDuracion := false } } := by decide

/-- [ET 15.1] Y entonces opera la presunción: el contrato es indefinido. -/
example : PresuncionDeIndefinido
    { causa := .sustitucion,
      justificacion := { causaHabilitante := false, circunstanciasConcretas := true,
                          conexionConLaDuracion := true } } := by decide

/-- [ET 15.1] Falta la conexión con la duración prevista y por eso no hay causa justificada de
temporalidad. -/
theorem falta_la_conexion_no_hay_causa (k : Contrato)
    (h : k.justificacion.conexionConLaDuracion = false) : ¬ CausaJustificada k := by
  intro hc
  simp [CausaJustificada, JustificacionCausal.Completa, h] at hc

/-- [ET 15.1] Sin causa justificada, el contrato es indefinido: la presunción solo cede ante la causa
misma. -/
theorem sin_causa_es_indefinido (k : Contrato) (h : ¬ CausaJustificada k) :
    PresuncionDeIndefinido k := h

/-- [ET 15.1] La presunción cubre los tres extremos: basta con que falte uno para que el contrato sea
indefinido. -/
theorem la_presuncion_cubre_los_tres_extremos (k : Contrato) :
    PresuncionDeIndefinido k ↔ ¬ k.justificacion.Completa := Iff.rfl

/-! ## Art. 15.2. Circunstancias de la producción -/

/-- [ET 15.2] Los supuestos que el precepto llama circunstancias de la producción en el régimen
general: el incremento ocasional e imprevisible de la actividad y las oscilaciones, entre ellas las
que derivan de las vacaciones anuales. -/
inductive SupuestoImprevisible where
  /-- Incremento ocasional e imprevisible de la actividad. -/
  | incrementoOcasionalImprevisible
  /-- Oscilaciones que, aun siendo la actividad normal de la empresa, generan un desajuste
  temporal. -/
  | oscilacion
  /-- [ET 15.2] Las oscilaciones derivadas de las vacaciones anuales. -/
  | vacacionesAnuales
  deriving Repr, DecidableEq

/-- Hecho en que la empresa funda la temporalidad por circunstancias de la producción. -/
structure SupuestoDeProduccion where
  supuesto : SupuestoImprevisible
  /-- La necesidad responde a alguno de los supuestos del art. 16.1 (trabajo estacional, de temporada
  o de prestación intermitente con periodos ciertos). -/
  respondeAlArt16 : Bool
  /-- Genera un desajuste temporal entre el empleo estable disponible y el que se requiere. -/
  desajusteTemporal : Bool
  deriving Repr, DecidableEq

/-- [ET 15.2] Es circunstancia de la producción si no responde a un supuesto del art. 16.1 y, cuando
es una oscilación o unas vacaciones, además genera desajuste temporal. El incremento ocasional e
imprevisible no necesita ese desajuste. -/
def SupuestoDeProduccion.EsCircunstanciaDeLaProduccion (s : SupuestoDeProduccion) : Prop :=
  s.respondeAlArt16 = false ∧
    (s.supuesto = .incrementoOcasionalImprevisible ∨ s.desajusteTemporal = true)

instance (s : SupuestoDeProduccion) : Decidable s.EsCircunstanciaDeLaProduccion := by
  unfold SupuestoDeProduccion.EsCircunstanciaDeLaProduccion
  infer_instance

/-- [ET 15.2] Un incremento ocasional e imprevisible de la actividad es circunstancia de la
producción aunque no se describa como desajuste. -/
example : SupuestoDeProduccion.EsCircunstanciaDeLaProduccion
    { supuesto := .incrementoOcasionalImprevisible, respondeAlArt16 := false,
      desajusteTemporal := false } := by decide

/-- [ET 15.2] Las vacaciones anuales cuentan como oscilación y exigen el desajuste temporal. -/
example : SupuestoDeProduccion.EsCircunstanciaDeLaProduccion
    { supuesto := .vacacionesAnuales, respondeAlArt16 := false, desajusteTemporal := true } := by
  decide

/-- [ET 15.2] Lo que ya tiene cabida en el art. 16.1 como fijo-discontinuo no es circunstancia de la
producción. -/
example : ¬ SupuestoDeProduccion.EsCircunstanciaDeLaProduccion
    { supuesto := .oscilacion, respondeAlArt16 := true, desajusteTemporal := true } := by decide

/-- [ET 15.2] Y una oscilación sin desajuste temporal no es circunstancia de la producción. -/
example : ¬ SupuestoDeProduccion.EsCircunstanciaDeLaProduccion
    { supuesto := .oscilacion, respondeAlArt16 := false, desajusteTemporal := false } := by decide

/-- [ET 15.2] Todo lo que encaja en el art. 16.1 queda fuera de las circunstancias de la producción:
la frontera entre el contrato temporal y el fijo-discontinuo es el tipo de necesidad y no su
duración. -/
theorem lo_del_art16_no_es_circunstancia_de_la_produccion (s : SupuestoDeProduccion)
    (h : s.respondeAlArt16 = true) : ¬ s.EsCircunstanciaDeLaProduccion := by
  intro hs
  simp [SupuestoDeProduccion.EsCircunstanciaDeLaProduccion, h] at hs

/-! ### Duración máxima y prórroga -/

/-- [ET 15.2] Duración máxima, en meses, del contrato por circunstancias de la producción: seis
meses, o la cifra que fije un convenio colectivo de ámbito sectorial al ampliarla, sin pasar nunca
de un año. -/
def duracionMaximaMeses : Option Nat → Nat
  | none => 6
  | some m => min m 12

/-- [ET 15.2] Sin convenio sectorial, el máximo son seis meses. -/
example : duracionMaximaMeses none = 6 := by decide

/-- [ET 15.2] Un convenio sectorial que amplía a nueve meses fija el máximo en nueve. -/
example : duracionMaximaMeses (some 9) = 9 := by decide

/-- [ET 15.2] El convenio no puede llevar el máximo por encima de un año. -/
theorem el_convenio_no_pasa_de_un_anio (m : Nat) : duracionMaximaMeses (some m) ≤ 12 := by
  simp only [duracionMaximaMeses]
  exact Nat.min_le_right m 12

/-- [ET 15.2] Un convenio que fija una cifra inferior se respeta tal cual. -/
example : duracionMaximaMeses (some 5) = 5 := by decide

/-- Vida de un contrato por circunstancias de la producción: duración inicial y prórrogas pactadas,
en meses. -/
structure VidaDelContrato where
  /-- Duración inicial pactada, en meses. -/
  duracionInicial : Nat
  /-- Duración de cada prórroga, en el orden en que se pactaron, en meses. -/
  prorrogas : List Nat
  /-- Todas las prórrogas se acordaron por las partes. -/
  acordadasPorLasPartes : Bool
  deriving Repr, DecidableEq

/-- Duración total del contrato, en meses. -/
def VidaDelContrato.duracionTotal (v : VidaDelContrato) : Nat :=
  v.duracionInicial + v.prorrogas.sum

/-- [ET 15.2] Solo cabe una prórroga, solo si el contrato se concertó por menos de la duración máxima
legal o convencional, y sin que la duración total exceda de esa máxima. -/
def VidaDelContrato.ProrrogaConforme (v : VidaDelContrato) (maxima : Nat) : Prop :=
  v.prorrogas.length ≤ 1 ∧ v.duracionTotal ≤ maxima ∧
    (v.prorrogas ≠ [] → v.duracionInicial < maxima ∧ v.acordadasPorLasPartes = true)

instance (v : VidaDelContrato) (maxima : Nat) : Decidable (v.ProrrogaConforme maxima) := by
  unfold VidaDelContrato.ProrrogaConforme
  infer_instance

/-- [ET 15.2] Cuatro meses más una prórroga de dos, con seis de máximo: conforme. -/
example : ({ duracionInicial := 4, prorrogas := [2], acordadasPorLasPartes := true } :
    VidaDelContrato).ProrrogaConforme 6 := by decide

/-- [ET 15.2] Dos prórrogas no caben, aunque la suma no pase del máximo. -/
example : ¬ ({ duracionInicial := 2, prorrogas := [2, 2], acordadasPorLasPartes := true } :
    VidaDelContrato).ProrrogaConforme 6 := by decide

/-- [ET 15.2] Una prórroga pactada sin acuerdo de las partes no vale. -/
example : ¬ ({ duracionInicial := 4, prorrogas := [2], acordadasPorLasPartes := false } :
    VidaDelContrato).ProrrogaConforme 6 := by decide

/-- [ET 15.2] Concertado el contrato por la duración máxima, no cabe prórroga alguna. -/
example : ¬ ({ duracionInicial := 6, prorrogas := [1], acordadasPorLasPartes := true } :
    VidaDelContrato).ProrrogaConforme 6 := by decide

/-- [ET 15.2] La prórroga única no puede llevar la duración total por encima del máximo. -/
theorem la_prorroga_no_pasa_del_maximo (v : VidaDelContrato) (maxima : Nat)
    (h : v.ProrrogaConforme maxima) : v.duracionTotal ≤ maxima := h.2.1

/-- [ET 15.2] Concertado el contrato por el máximo, cualquier prórroga es contraria al precepto. -/
theorem sin_margen_no_cabe_prorroga (v : VidaDelContrato) (maxima : Nat)
    (hmax : maxima ≤ v.duracionInicial) (hp : v.prorrogas ≠ []) : ¬ v.ProrrogaConforme maxima := by
  intro hv
  have hmenor : v.duracionInicial < maxima := (hv.2.2 hp).1
  exact absurd hmenor (Nat.not_lt.mpr hmax)

/-- [ET 15.2] La prórroga necesita el acuerdo de las partes. -/
theorem la_prorroga_necesita_acuerdo (v : VidaDelContrato) (maxima : Nat)
    (h : v.acordadasPorLasPartes = false) (hp : v.prorrogas ≠ []) :
    ¬ v.ProrrogaConforme maxima := by
  intro hv
  have hacuerdo : v.acordadasPorLasPartes = true := (hv.2.2 hp).2
  rw [h] at hacuerdo
  exact Bool.noConfusion hacuerdo

/-! ### Situaciones ocasionales y previsibles: noventa días en el año natural -/

/-- Un periodo de uso del contrato del art. 15.2, quinto párrafo: días del año natural en que la
empresa atiende con él las situaciones ocasionales y previsibles. -/
structure PeriodoDeUso where
  /-- Primer día del año natural en que se usa el contrato (1 = 1 de enero). -/
  inicio : Nat
  /-- Días que dura el periodo. -/
  dias : Nat
  deriving Repr, DecidableEq

/-- Uso del contrato para situaciones ocasionales y previsibles a lo largo de un año natural. -/
structure UsoAnual where
  /-- Periodos de uso, en orden cronológico. -/
  periodos : List PeriodoDeUso
  /-- La empresa pertenece al sector agrario o agroalimentario, con límite de ciento veinte días. -/
  sectorAgrarioAgroalimentario : Bool := false
  /-- Las situaciones concretas están identificadas en el contrato. -/
  situacionesIdentificadas : Bool := false
  /-- Se trasladó a la representación legal la previsión anual de uso en el último trimestre del año
  anterior. -/
  previsionAnualATrasladada : Bool := false
  deriving Repr, DecidableEq

/-- Días del año natural en que la empresa usa la modalidad. -/
def UsoAnual.dias (u : UsoAnual) : Nat := (u.periodos.map (·.dias)).sum

/-- [ET 15.2] Límite de días del año natural: noventa, o ciento veinte para las empresas del sector
agrario y agroalimentario. -/
def UsoAnual.limite (u : UsoAnual) : Nat :=
  if u.sectorAgrarioAgroalimentario then 120 else 90

/-- [ET 15.2] El uso está dentro del límite anual de días. -/
def UsoAnual.DentroDelLimite (u : UsoAnual) : Prop := u.dias ≤ u.limite

instance (u : UsoAnual) : Decidable u.DentroDelLimite :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- ¿Hay dos periodos de uso consecutivos sin la interrupción mínima? -/
def periodosContinuados : List PeriodoDeUso → Nat → Prop
  | [], _ => False
  | [_], _ => False
  | a :: b :: resto, m => b.inicio < a.inicio + a.dias + m ∨ periodosContinuados (b :: resto) m

/-- Decisión de `periodosContinuados`, por recursión sobre la lista de periodos. -/
def decidirContinuados : ∀ (ps : List PeriodoDeUso) (m : Nat), Decidable (periodosContinuados ps m)
  | [], _ => isFalse (by simp [periodosContinuados])
  | [_], _ => isFalse (by simp [periodosContinuados])
  | a :: b :: resto, m =>
      haveI h : Decidable (periodosContinuados (b :: resto) m) := decidirContinuados (b :: resto) m
      inferInstanceAs (Decidable (b.inicio < a.inicio + a.dias + m ∨
        periodosContinuados (b :: resto) m))

instance (ps : List PeriodoDeUso) (m : Nat) : Decidable (periodosContinuados ps m) :=
  decidirContinuados ps m

/-- [ET 15.2] Los noventa días, o ciento veinte, «no podrán ser utilizados de manera continuada»: dos
periodos consecutivos no pueden encadenarse sin la interrupción mínima. -/
def UsoAnual.Continuado (u : UsoAnual) (c : Criterios := {}) : Prop :=
  periodosContinuados u.periodos c.interrupcionMinimaEnDiasPrevisibles

instance (u : UsoAnual) (c : Criterios) : Decidable (u.Continuado c) :=
  inferInstanceAs
    (Decidable (periodosContinuados u.periodos c.interrupcionMinimaEnDiasPrevisibles))

/-- [ET 15.2] Uso conforme del régimen de situaciones ocasionales y previsibles: dentro del límite de
días del año natural y sin usos continuados. -/
def UsoAnual.Conforme (u : UsoAnual) (c : Criterios := {}) : Prop :=
  u.DentroDelLimite ∧ ¬ u.Continuado c

instance (u : UsoAnual) (c : Criterios) : Decidable (u.Conforme c) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 15.2] Las situaciones concretas han de estar identificadas en el contrato. -/
def UsoAnual.SituacionesIdentificadas (u : UsoAnual) : Prop := u.situacionesIdentificadas = true

instance (u : UsoAnual) : Decidable u.SituacionesIdentificadas :=
  inferInstanceAs (Decidable (_ = _))

/-- [ET 15.2] La empresa debe trasladar a la representación legal, en el último trimestre de cada año,
una previsión anual de uso de estos contratos. -/
def UsoAnual.PrevisionAnualCumplida (u : UsoAnual) : Prop := u.previsionAnualATrasladada = true

instance (u : UsoAnual) : Decidable u.PrevisionAnualCumplida :=
  inferInstanceAs (Decidable (_ = _))

/-- [ET 15.2] Dos periodos de cuarenta y cinco días en el año natural, separados: conformes, con
noventa días de límite. -/
example : ({ periodos := [{ inicio := 1, dias := 45 }, { inicio := 100, dias := 45 }] } :
    UsoAnual).Conforme := by decide

/-- [ET 15.2] Sesenta días seguidos de otro periodo: uso continuado, no conforme aunque no se pase
del límite. -/
example : ¬ ({ periodos := [{ inicio := 1, dias := 60 }, { inicio := 61, dias := 10 }] } :
    UsoAnual).Conforme := by decide

/-- [ET 15.2] Noventa y cinco días son demasiados fuera del sector agrario y agroalimentario. -/
example : ¬ ({ periodos := [{ inicio := 1, dias := 50 }, { inicio := 100, dias := 45 }] } :
    UsoAnual).Conforme := by decide

/-- [ET 15.2] Y son conformes si la empresa es del sector agrario o agroalimentario, que tiene ciento
veinte. -/
example : ({ periodos := [{ inicio := 1, dias := 50 }, { inicio := 100, dias := 45 }],
    sectorAgrarioAgroalimentario := true } : UsoAnual).Conforme := by decide

/-- [ET 15.2] Con un solo periodo de noventa días no hay dos periodos que encadenar, pero el uso
consume el límite entero del año. -/
example : ({ periodos := [{ inicio := 200, dias := 90 }] } : UsoAnual).DentroDelLimite := by decide

/-- [ET 15.2] La continuidad se mide entre periodos consecutivos: basta con que uno de los pares
encadene para que el uso sea continuado. -/
example : ({ periodos := [{ inicio := 1, dias := 30 }, { inicio := 40, dias := 30 },
                          { inicio := 70, dias := 10 }] } : UsoAnual).Continuado := by decide

/-- [ET 15.2] El número de personas trabajadoras no multiplica los días: quien usa la modalidad
noventa días en el año la usa noventa días, emplee a quien emplee. -/
theorem los_dias_no_se_multiplican_por_personas (u : UsoAnual) :
    u.dias = (u.periodos.map (·.dias)).sum := rfl

/-- [ET 15.2] Superar el límite anual basta para que el uso sea disconforme, aunque los periodos estén
separados. -/
theorem fuera_de_limite_no_es_conforme (u : UsoAnual) (c : Criterios)
    (h : u.limite < u.dias) : ¬ u.Conforme c := by
  intro hc
  exact absurd hc.1 (Nat.not_le.mpr h)

/-! ### Campañas agrícolas, ganaderas y forestales -/

/-- [ET 15.2] Cobertura de una o varias campañas de corta duración en el sector agrícola, ganadero y
forestal y la industria asociada, con el límite anual de ciento veinte jornadas reales. -/
structure CampaniaAgricola where
  /-- Jornadas reales del año. -/
  jornadasReales : Nat
  /-- El trabajo es del sector agrícola, ganadero o forestal o de la industria asociada. -/
  sectorAgricolaGanaderoForestal : Bool
  deriving Repr, DecidableEq

/-- [ET 15.2] El límite de la campaña es de ciento veinte jornadas reales al año. -/
def CampaniaAgricola.DentroDelLimite (k : CampaniaAgricola) : Prop := k.jornadasReales ≤ 120

instance (k : CampaniaAgricola) : Decidable k.DentroDelLimite :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [ET 15.2] La causa de campaña exige ser del sector agrícola, ganadero, forestal o de su industria
asociada y no pasar de ciento veinte jornadas reales. -/
def CampaniaAgricola.Conforme (k : CampaniaAgricola) : Prop :=
  k.sectorAgricolaGanaderoForestal = true ∧ k.DentroDelLimite

instance (k : CampaniaAgricola) : Decidable k.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 15.2] Ciento diez jornadas reales en una campaña agrícola: conforme. -/
example : ({ jornadasReales := 110, sectorAgricolaGanaderoForestal := true } :
    CampaniaAgricola).Conforme := by decide

/-- [ET 15.2] Ciento veinte jornadas reales fuera del sector agrícola no son causa de campaña. -/
example : ¬ ({ jornadasReales := 120, sectorAgricolaGanaderoForestal := false } :
    CampaniaAgricola).Conforme := by decide

/-- [ET 15.2] Superar las ciento veinte jornadas reales deja la campaña fuera del precepto. -/
theorem campania_fuera_de_limite (k : CampaniaAgricola) (h : 120 < k.jornadasReales) :
    ¬ k.Conforme := by
  intro hk
  exact absurd hk.2 (Nat.not_le.mpr h)

/-! ### Contratas, subcontratas y concesiones administrativas -/

/-- [ET 15.2, último párrafo] Trabajo ejecutado en el marco de una contrata, subcontrata o concesión
administrativa. -/
structure TrabajoEnContrata where
  /-- La contrata, subcontrata o concesión constituye la actividad habitual u ordinaria de la
  empresa. -/
  actividadHabitualUOrdinaria : Bool
  /-- Concurren circunstancias de la producción en los términos de los párrafos anteriores. -/
  concurrenCircunstanciasDeLaProduccion : Bool
  deriving Repr, DecidableEq

/-- [ET 15.2] La actividad habitual de una contrata no puede identificarse como causa, sin perjuicio
de que el contrato se celebre cuando concurran circunstancias de la producción. -/
def TrabajoEnContrata.PuedeSerCausa (t : TrabajoEnContrata) : Prop :=
  t.actividadHabitualUOrdinaria = false ∨ t.concurrenCircunstanciasDeLaProduccion = true

instance (t : TrabajoEnContrata) : Decidable t.PuedeSerCausa :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [ET 15.2] La actividad habitual de la contrata no basta como causa. -/
example : ¬ ({ actividadHabitualUOrdinaria := true, concurrenCircunstanciasDeLaProduccion := false }
    : TrabajoEnContrata).PuedeSerCausa := by decide

/-- [ET 15.2] Pero sí cabe el contrato si además concurren circunstancias de la producción. -/
example : ({ actividadHabitualUOrdinaria := true, concurrenCircunstanciasDeLaProduccion := true }
    : TrabajoEnContrata).PuedeSerCausa := by decide

/-- [ET 15.2] La prohibición alcanza solo a la actividad habitual u ordinaria: fuera de ella, la
contrata no impide el contrato. -/
example : ({ actividadHabitualUOrdinaria := false, concurrenCircunstanciasDeLaProduccion := false }
    : TrabajoEnContrata).PuedeSerCausa := by decide

/-- [ET 15.2] La actividad habitual de la contrata, por sí sola, no es causa de temporalidad. -/
theorem la_actividad_habitual_no_es_causa (t : TrabajoEnContrata)
    (h : t.actividadHabitualUOrdinaria = true)
    (h2 : t.concurrenCircunstanciasDeLaProduccion = false) : ¬ t.PuedeSerCausa := by
  intro hp
  simp [TrabajoEnContrata.PuedeSerCausa, h, h2] at hp

/-! ## Art. 15.3. Contrato de sustitución -/

/-- [ET 15.3] Sustitución de una persona trabajadora con derecho a reserva de puesto de trabajo. -/
structure SustitucionConReserva where
  /-- El contrato especifica el nombre de la persona sustituida. -/
  nombreDeLaPersonaSustituida : Bool
  /-- El contrato especifica la causa de la sustitución. -/
  causaDeLaSustitucion : Bool
  /-- La persona sustituida tiene derecho a reserva de puesto de trabajo. -/
  derechoAReservaDePuesto : Bool
  /-- Día en que se inicia la prestación del sustituto. -/
  inicioDeLaPrestacion : Dia
  /-- Día en que empieza la ausencia de la persona sustituida. -/
  inicioDeLaAusencia : Dia
  /-- Durante el tiempo de coincidencia se desempeñan las mismas funciones. -/
  coincideEnLasFunciones : Bool
  deriving Repr, DecidableEq

/-- [ET 15.3] La prestación puede iniciarse antes de la ausencia, coincidiendo en las funciones el
tiempo imprescindible y como máximo durante quince días. -/
def SustitucionConReserva.AnticipacionPermitida (s : SustitucionConReserva) : Prop :=
  s.coincideEnLasFunciones = true ∧ DentroDeDias s.inicioDeLaPrestacion s.inicioDeLaAusencia 15

instance (s : SustitucionConReserva) : Decidable s.AnticipacionPermitida :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 15.3] Sustitución con nombre y causa en el contrato, reserva de puesto y una anticipación de
diez días con coincidencia en las funciones. -/
def sustitucionTipica : SustitucionConReserva where
  nombreDeLaPersonaSustituida := true
  causaDeLaSustitucion := true
  derechoAReservaDePuesto := true
  inicioDeLaPrestacion := 10
  inicioDeLaAusencia := 20
  coincideEnLasFunciones := true

/-- [ET 15.3] Con quince días de anticipación la coincidencia está en el máximo legal. -/
example : ({ sustitucionTipica with inicioDeLaPrestacion := 5, inicioDeLaAusencia := 20 } :
    SustitucionConReserva).AnticipacionPermitida := by decide

/-- [ET 15.3] Dieciséis días de anticipación exceden del máximo. -/
example : ¬ ({ sustitucionTipica with inicioDeLaPrestacion := 4, inicioDeLaAusencia := 20 } :
    SustitucionConReserva).AnticipacionPermitida := by decide

/-- [ET 15.3] La anticipación exige coincidencia en las funciones: sin ella, ni un solo día antes. -/
example : ¬ ({ sustitucionTipica with coincideEnLasFunciones := false } :
    SustitucionConReserva).AnticipacionPermitida := by decide

/-- [ET 15.3] Quince días es el máximo y no un mínimo: la anticipación dentro del máximo es la
permitida y el exceso la hace contraria al precepto. -/
theorem quince_dias_es_el_maximo (s : SustitucionConReserva)
    (h : 15 < s.inicioDeLaAusencia - s.inicioDeLaPrestacion) : ¬ s.AnticipacionPermitida := by
  intro hs
  have hfin : s.inicioDeLaAusencia ≤ s.inicioDeLaPrestacion + 15 := hs.2.2
  have hle : s.inicioDeLaPrestacion ≤ s.inicioDeLaAusencia := hs.2.1
  have hsuma : s.inicioDeLaPrestacion + 15 < s.inicioDeLaAusencia := by
    have := Nat.add_lt_add_left h s.inicioDeLaPrestacion
    rwa [Nat.add_sub_of_le hle] at this
  exact absurd hfin (Nat.not_le.mpr hsuma)

/-- [ET 15.3] Sustitución para completar la jornada reducida de otra persona trabajadora. -/
structure SustitucionPorJornadaReducida where
  /-- El contrato especifica el nombre de la persona sustituida. -/
  nombreDeLaPersonaSustituida : Bool
  /-- El contrato especifica la causa de la sustitución. -/
  causaDeLaSustitucion : Bool
  /-- La reducción se ampara en causas legalmente establecidas o reguladas en el convenio. -/
  reduccionAmparadaEnLeyOConvenio : Bool
  deriving Repr, DecidableEq

/-- [ET 15.3] La sustitución para completar la jornada reducida exige nombre, causa y que la
reducción se ampare en la ley o en el convenio colectivo. -/
def SustitucionPorJornadaReducida.Valida (j : SustitucionPorJornadaReducida) : Prop :=
  j.nombreDeLaPersonaSustituida = true ∧ j.causaDeLaSustitucion = true ∧
    j.reduccionAmparadaEnLeyOConvenio = true

instance (j : SustitucionPorJornadaReducida) : Decidable j.Valida :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [ET 15.3] Una reducción de jornada amparada en el convenio: la sustitución vale. -/
example : SustitucionPorJornadaReducida.Valida
    { nombreDeLaPersonaSustituida := true, causaDeLaSustitucion := true,
      reduccionAmparadaEnLeyOConvenio := true } := by decide

/-- [ET 15.3] Sin especificar la causa no hay sustitución válida. -/
example : ¬ SustitucionPorJornadaReducida.Valida
    { nombreDeLaPersonaSustituida := true, causaDeLaSustitucion := false,
      reduccionAmparadaEnLeyOConvenio := true } := by decide

/-- [ET 15.3] Completar una jornada reducida sin causa legal ni convencional no encaja en el
precepto. -/
theorem reduccion_sin_amparo_no_vale (j : SustitucionPorJornadaReducida)
    (h : j.reduccionAmparadaEnLeyOConvenio = false) : ¬ j.Valida := by
  intro hj
  simp [SustitucionPorJornadaReducida.Valida, h] at hj

/-- [ET 15.3] Cobertura temporal de un puesto de trabajo durante el proceso de selección o promoción
para cubrirlo de forma definitiva mediante contrato fijo. -/
structure CoberturaDeSeleccion where
  /-- Duración pactada del contrato, en meses. -/
  duracionMeses : Nat
  /-- Plazo inferior recogido en el convenio colectivo, si lo hay. -/
  maximoConvencional : Option Nat := none
  /-- Meses acumulados por los contratos anteriores con el mismo objeto sobre el mismo puesto. -/
  mesesDeContratosAnteriores : Nat := 0
  deriving Repr, DecidableEq

/-- [ET 15.3] Plazo máximo de la cobertura: tres meses, o el inferior que recoja el convenio. -/
def CoberturaDeSeleccion.maximo (k : CoberturaDeSeleccion) : Nat :=
  match k.maximoConvencional with
  | none => 3
  | some m => min m 3

/-- [ET 15.3] La duración no puede superar el máximo. -/
def CoberturaDeSeleccion.DentroDelPlazo (k : CoberturaDeSeleccion) : Prop :=
  k.duracionMeses ≤ k.maximo

instance (k : CoberturaDeSeleccion) : Decidable k.DentroDelPlazo :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [ET 15.3] No cabe un nuevo contrato con el mismo objeto una vez alcanzada la duración máxima. -/
def CoberturaDeSeleccion.AdmiteNuevoContrato (k : CoberturaDeSeleccion) (c : Criterios := {}) :
    Prop :=
  (c.laCadenaDeSeleccionConsumeElMaximo = true →
      k.mesesDeContratosAnteriores + k.duracionMeses ≤ k.maximo) ∧
    (c.laCadenaDeSeleccionConsumeElMaximo = false → k.mesesDeContratosAnteriores ≤ k.maximo)

instance (k : CoberturaDeSeleccion) (c : Criterios) : Decidable (k.AdmiteNuevoContrato c) := by
  unfold CoberturaDeSeleccion.AdmiteNuevoContrato
  infer_instance

/-- [ET 15.3] Tres meses de cobertura: dentro del plazo. -/
example : ({ duracionMeses := 3 } : CoberturaDeSeleccion).DentroDelPlazo := by decide

/-- [ET 15.3] Cuatro meses de cobertura exceden del plazo legal. -/
example : ¬ ({ duracionMeses := 4 } : CoberturaDeSeleccion).DentroDelPlazo := by decide

/-- [ET 15.3] Un convenio con plazo de dos meses reduce el máximo y deja fuera el contrato de tres. -/
example : ¬ ({ duracionMeses := 3, maximoConvencional := some 2 } :
    CoberturaDeSeleccion).DentroDelPlazo := by decide

/-- [ET 15.3] Agotado el máximo con un contrato anterior, no cabe otro con el mismo objeto. -/
example : ¬ ({ duracionMeses := 1, mesesDeContratosAnteriores := 3 } :
    CoberturaDeSeleccion).AdmiteNuevoContrato := by decide

/-- [ET 15.3] Con la lectura literal, el contrato anterior que no superó el máximo no impide el
nuevo. -/
example : ({ duracionMeses := 1, mesesDeContratosAnteriores := 3 } :
    CoberturaDeSeleccion).AdmiteNuevoContrato { laCadenaDeSeleccionConsumeElMaximo := false } := by
  decide

/-- [ET 15.3] Los tres meses de cobertura son un máximo, no una duración obligada: dos meses caben. -/
theorem dos_meses_caben (k : CoberturaDeSeleccion) (h : k.duracionMeses ≤ 2)
    (hc : k.maximoConvencional = none) : k.DentroDelPlazo := by
  unfold CoberturaDeSeleccion.DentroDelPlazo
  rw [show k.maximo = 3 by simp [CoberturaDeSeleccion.maximo, hc]]
  exact Nat.le_trans h (Nat.le_succ 2)

/-! ## Art. 15.4. Conversión en fija -/

/-- Lo que el modelo comprueba de un contrato de duración determinada para decidir si la persona
adquiere la condición de fija ([ET 15.4]). -/
structure RequisitosDelContrato where
  /-- Concurre causa justificada de temporalidad con la precisión del art. 15.1. -/
  causaJustificada : Bool
  /-- La duración no excede de la máxima aplicable. -/
  duracionDentroDelMaximo : Bool
  /-- El uso respeta los límites del art. 15.2. -/
  usoDentroDeLosLimites : Bool
  /-- Se identificó como causa la actividad habitual de una contrata. -/
  contrataHabitualComoCausa : Bool
  /-- Se trasladó a la representación legal la previsión anual de uso. -/
  previsionATrasladada : Bool
  deriving Repr, DecidableEq

/-- [ET 15.4] Cumple el art. 15 cuando hay causa justificada, la duración está dentro del máximo, el
uso respeta sus límites, no se invoca la actividad habitual de una contrata y, si el criterio lo
exige, se trasladó la previsión anual a la representación legal. -/
def RequisitosDelContrato.Cumple (r : RequisitosDelContrato) (c : Criterios := {}) : Prop :=
  r.causaJustificada = true ∧ r.duracionDentroDelMaximo = true ∧ r.usoDentroDeLosLimites = true ∧
    r.contrataHabitualComoCausa = false ∧
      (c.todoIncumplimientoDelArt15DaFijeza = true → r.previsionATrasladada = true)

instance (r : RequisitosDelContrato) (c : Criterios) : Decidable (r.Cumple c) := by
  unfold RequisitosDelContrato.Cumple
  infer_instance

/-- [ET 15.4] Las personas contratadas incumpliendo lo establecido en el art. 15 adquieren la
condición de fijas. -/
def AdquiereCondicionDeFija (r : RequisitosDelContrato) (c : Criterios := {}) : Prop :=
  ¬ r.Cumple c

instance (r : RequisitosDelContrato) (c : Criterios) : Decidable (AdquiereCondicionDeFija r c) :=
  inferInstanceAs (Decidable (¬ r.Cumple c))

/-- Un contrato que respeta los requisitos del art. 15. -/
def contratoConforme : RequisitosDelContrato where
  causaJustificada := true
  duracionDentroDelMaximo := true
  usoDentroDeLosLimites := true
  contrataHabitualComoCausa := false
  previsionATrasladada := true

/-- [ET 15.4] Un contrato sin causa justificada convierte a la persona en fija. -/
example : AdquiereCondicionDeFija { contratoConforme with causaJustificada := false } := by decide

/-- [ET 15.4] La falta de previsión anual no convierte en fija con la lectura restringida... -/
example : ¬ AdquiereCondicionDeFija { contratoConforme with previsionATrasladada := false } := by
  decide

/-- [ET 15.4] ... y sí lo hace si se lee que cualquier incumplimiento del art. 15 da la condición de
fija. -/
example : AdquiereCondicionDeFija { contratoConforme with previsionATrasladada := false }
    { todoIncumplimientoDelArt15DaFijeza := true } := by decide

/-- [ET 15.4] Identificar como causa la actividad habitual de una contrata convierte en fija. -/
example : AdquiereCondicionDeFija { contratoConforme with contrataHabitualComoCausa := true } := by
  decide

/-- [ET 15.4] Un contrato que cumple el art. 15 no convierte en fija a la persona. -/
theorem cumpliendo_los_requisitos_no_hay_conversion (r : RequisitosDelContrato) (c : Criterios)
    (h : r.Cumple c) : ¬ AdquiereCondicionDeFija r c := fun hc => hc h

/-- [ET 15.4] Basta con que falte la causa justificada para que la persona adquiera la condición de
fija, sin necesidad de examinar los demás requisitos. -/
theorem sin_causa_justificada_es_fija (r : RequisitosDelContrato) (c : Criterios)
    (h : r.causaJustificada = false) : AdquiereCondicionDeFija r c := by
  intro hc
  simp [RequisitosDelContrato.Cumple, h] at hc

/-- [ET 15.4] Invocar la actividad habitual de una contrata también da la condición de fija. -/
theorem contrata_habitual_es_fija (r : RequisitosDelContrato) (c : Criterios)
    (h : r.contrataHabitualComoCausa = true) : AdquiereCondicionDeFija r c := by
  intro hc
  simp [RequisitosDelContrato.Cumple, h] at hc

/-- [ET 15.4, párrafo segundo] Alta en la Seguridad Social de la persona con contrato temporal. -/
structure AltaEnLaSeguridadSocial where
  /-- Se la dio de alta. -/
  dadoDeAlta : Bool
  /-- Días transcurridos desde el inicio de la relación. -/
  diasTranscurridos : Nat
  /-- Plazo que la ley permite fijar para el periodo de prueba. ENLACE: ET art. 14.2 (no
  formalizado en este módulo): el plazo depende de la titulación y del tamaño de la empresa, y aquí
  se recibe como dato. -/
  diasDePeriodoDePrueba : Nat
  deriving Repr, DecidableEq

/-- [ET 15.4] La persona temporal no dada de alta una vez transcurrido un plazo igual al del periodo
de prueba adquiere la condición de fija. -/
def AltaEnLaSeguridadSocial.FueraDePlazo (a : AltaEnLaSeguridadSocial) : Prop :=
  a.dadoDeAlta = false ∧ a.diasDePeriodoDePrueba ≤ a.diasTranscurridos

instance (a : AltaEnLaSeguridadSocial) : Decidable a.FueraDePlazo :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 15.4] Con seis meses de periodo de prueba posible, doscientos días sin alta hacen fija a la
persona. -/
example : ({ dadoDeAlta := false, diasTranscurridos := 200, diasDePeriodoDePrueba := 180 } :
    AltaEnLaSeguridadSocial).FueraDePlazo := by decide

/-- [ET 15.4] Dentro del plazo de periodo de prueba la falta de alta todavía no convierte en fija. -/
example : ¬ ({ dadoDeAlta := false, diasTranscurridos := 120, diasDePeriodoDePrueba := 180 } :
    AltaEnLaSeguridadSocial).FueraDePlazo := by decide

/-- [ET 15.4] El alta deja sin efecto esta regla: la condición se examina cuando transcurre el
plazo. -/
example : ¬ ({ dadoDeAlta := true, diasTranscurridos := 200, diasDePeriodoDePrueba := 180 } :
    AltaEnLaSeguridadSocial).FueraDePlazo := by decide

/-- [ET 15.4] La falta de alta fuera de plazo da la condición de fija sin mirar la causa del
contrato. -/
theorem sin_alta_pasado_el_plazo_es_fija (a : AltaEnLaSeguridadSocial)
    (h : a.FueraDePlazo) : a.dadoDeAlta = false := h.1

/-! ## Art. 15.5. Encadenamiento de contratos -/

/-- Tipo de contrato a efectos del cómputo del art. 15.5. -/
inductive TipoDeContrato where
  | indefinido
  | produccion
  | sustitucion
  | formativo
  deriving Repr, DecidableEq

/-- Un contrato de la persona trabajadora situado en el tiempo: meses contados desde un origen
arbitrario. -/
structure TramoContrato where
  tipo : TipoDeContrato
  /-- Mes en que empieza. -/
  inicio : Nat
  /-- Duración en meses. -/
  duracion : Nat
  /-- Identificador de la empresa o grupo de empresas. Los contratos anteriores a una sucesión o
  subrogación llevan el mismo que los posteriores (ver la simplificación del docstring del
  módulo). -/
  titular : Nat
  /-- Se celebró mediante puesta a disposición de una empresa de trabajo temporal. -/
  viaETT : Bool := false
  deriving Repr, DecidableEq

/-- Mes en que termina el contrato. -/
def TramoContrato.fin (t : TramoContrato) : Nat := t.inicio + t.duracion

/-- El contrato es por circunstancias de la producción. -/
def TramoContrato.esDeProduccion (t : TramoContrato) : Bool := t.tipo == .produccion

/-- [ET 15.5] La persona estuvo contratada por circunstancias de la producción con la empresa o grupo
`titular` en el mes `m`. -/
def CubreMesDeProduccion (cs : List TramoContrato) (titular : Nat) (m : Nat) : Prop :=
  ∃ c ∈ cs, c.tipo = .produccion ∧ c.titular = titular ∧ c.inicio ≤ m ∧ m < c.fin

instance (cs : List TramoContrato) (titular : Nat) (m : Nat) :
    Decidable (CubreMesDeProduccion cs titular m) := by
  unfold CubreMesDeProduccion
  infer_instance

/-- [ET 15.5] Meses de la ventana de veinticuatro que empieza en `v` en que la persona estuvo
contratada por circunstancias de la producción con esa empresa o grupo. -/
def mesesDeProduccionEnVentana (cs : List TramoContrato) (titular : Nat) (v : Nat) : Nat :=
  ((List.range 24).filter (fun i => decide (CubreMesDeProduccion cs titular (v + i)))).length

/-- [ET 15.5] Contratos por circunstancias de la producción con esa empresa o grupo que caen en la
ventana de veinticuatro meses que empieza en `v`. -/
def contratosEnLaVentana (cs : List TramoContrato) (titular : Nat) (v : Nat) : Nat :=
  (cs.filter (fun c =>
    c.esDeProduccion && decide (c.titular = titular ∧ c.inicio < v + 24 ∧ v < c.fin))).length

/-- Contratos por circunstancias de la producción con esa empresa o grupo en toda la relación. -/
def contratosDeProduccion (cs : List TramoContrato) (titular : Nat) : Nat :=
  (cs.filter (fun c => c.esDeProduccion && decide (c.titular = titular))).length

/-- [ET 15.5] Encadenamiento: más de dieciocho meses contratada por circunstancias de la producción
con la misma empresa o grupo en una ventana de veinticuatro, mediante dos o más contratos, para el
mismo o distinto puesto. -/
def EncadenaContratos (cs : List TramoContrato) (titular : Nat) (c : Criterios := {}) : Prop :=
  cs.any (fun x =>
    18 < mesesDeProduccionEnVentana cs titular x.inicio &&
      decide (2 ≤ (if c.contratosDeLaCadenaSoloEnLaVentana then
                     contratosEnLaVentana cs titular x.inicio
                   else contratosDeProduccion cs titular))) = true

instance (cs : List TramoContrato) (titular : Nat) (c : Criterios) :
    Decidable (EncadenaContratos cs titular c) := by
  unfold EncadenaContratos
  infer_instance

/-- [ET 15.5] Quien encadena así adquiere la condición de persona trabajadora fija. -/
def AdquiereCondicionDeFijaPorEncadenamiento (cs : List TramoContrato) (titular : Nat)
    (c : Criterios := {}) : Prop := EncadenaContratos cs titular c

/-- [ET 15.5] Dos contratos de diez meses separados por cuatro: veinte meses en la ventana y
conversión. -/
example : EncadenaContratos
    [{ tipo := .produccion, inicio := 0, duracion := 10, titular := 1 },
     { tipo := .produccion, inicio := 14, duracion := 10, titular := 1 }] 1 := by decide

/-- [ET 15.5] Dieciocho meses justos no llegan al «superior a dieciocho». -/
example : ¬ EncadenaContratos
    [{ tipo := .produccion, inicio := 0, duracion := 10, titular := 1 },
     { tipo := .produccion, inicio := 12, duracion := 8, titular := 1 }] 1 := by decide

/-- [ET 15.5] Un solo contrato de veinte meses no encadena: el precepto exige dos o más contratos por
circunstancias de la producción. -/
example : ¬ EncadenaContratos
    [{ tipo := .produccion, inicio := 0, duracion := 20, titular := 1 }] 1 := by decide

/-- [ET 15.5] Los contratos de sustitución no cuentan para el encadenamiento. -/
example : ¬ EncadenaContratos
    [{ tipo := .sustitucion, inicio := 0, duracion := 12, titular := 1 },
     { tipo := .sustitucion, inicio := 12, duracion := 12, titular := 1 }] 1 := by decide

/-- [ET 15.5] La puesta a disposición por una empresa de trabajo temporal cuenta igual que el
contrato propio. -/
example : EncadenaContratos
    [{ tipo := .produccion, inicio := 0, duracion := 10, titular := 1 },
     { tipo := .produccion, inicio := 14, duracion := 10, titular := 1, viaETT := true }] 1 := by
  decide

/-- [ET 15.5] Los contratos con otra empresa o grupo no se computan con los de esta. -/
example : ¬ EncadenaContratos
    [{ tipo := .produccion, inicio := 0, duracion := 10, titular := 1 },
     { tipo := .produccion, inicio := 14, duracion := 10, titular := 2 }] 1 := by decide

/-- [ET 15.5] Veinte meses con dos contratos, pero uno de ellos tres años antes de la ventana: con la
lectura adoptada no hay conversión. -/
example : ¬ EncadenaContratos
    [{ tipo := .produccion, inicio := 0, duracion := 3, titular := 1 },
     { tipo := .produccion, inicio := 36, duracion := 20, titular := 1 }] 1 := by decide

/-- [ET 15.5] Con la lectura que no exige los dos contratos dentro de la ventana, la misma relación
sí convierte. -/
example : EncadenaContratos
    [{ tipo := .produccion, inicio := 0, duracion := 3, titular := 1 },
     { tipo := .produccion, inicio := 36, duracion := 20, titular := 1 }] 1
    { contratosDeLaCadenaSoloEnLaVentana := false } := by decide

/-- [ET 15.5] La ventana se ancla en el inicio de cada contrato: dos contratos de once y diez meses
con tres de interrupción cubren veintiuno. -/
example : mesesDeProduccionEnVentana
    [{ tipo := .produccion, inicio := 0, duracion := 11, titular := 1 },
     { tipo := .produccion, inicio := 14, duracion := 10, titular := 1 }] 1 0 = 21 := by decide

/-- [ET 15.5] Si la persona no llega a dieciocho meses en ninguna ventana, no hay conversión por
encadenamiento. -/
theorem sin_dieciocho_meses_no_encadena (cs : List TramoContrato) (titular : Nat) (c : Criterios)
    (h : ∀ x ∈ cs, mesesDeProduccionEnVentana cs titular x.inicio ≤ 18) :
    ¬ EncadenaContratos cs titular c := by
  intro hc
  rw [EncadenaContratos, List.any_eq_true] at hc
  rcases hc with ⟨x, hx, hall⟩
  have hmeses : 18 < mesesDeProduccionEnVentana cs titular x.inicio :=
    of_decide_eq_true (Bool.and_eq_true _ _ ▸ hall).1
  exact absurd (h x hx) (Nat.not_le.mpr hmeses)

/-- Una ocupación del puesto de trabajo mediante un contrato por circunstancias de la producción,
propio o de puesta a disposición de una empresa de trabajo temporal. -/
structure OcupacionDelPuesto where
  /-- Identificador del puesto de trabajo. -/
  puesto : Nat
  /-- Mes en que empieza la ocupación. -/
  inicio : Nat
  /-- Duración en meses. -/
  duracion : Nat
  deriving Repr, DecidableEq

/-- Mes en que termina la ocupación. -/
def OcupacionDelPuesto.fin (o : OcupacionDelPuesto) : Nat := o.inicio + o.duracion

/-- [ET 15.5] Meses de la ventana de veinticuatro que empieza en `v` en que el puesto estuvo ocupado
mediante contratos por circunstancias de la producción. -/
def mesesOcupadoEnVentana (ocs : List OcupacionDelPuesto) (p : Nat) (v : Nat) : Nat :=
  ((List.range 24).filter (fun i =>
    ocs.any (fun o => decide (o.puesto = p ∧ o.inicio ≤ v + i ∧ v + i < o.fin)))).length

/-- [ET 15.5, párrafo segundo] El puesto estuvo ocupado más de dieciocho meses en una ventana de
veinticuatro mediante contratos por circunstancias de la producción. -/
def PuestoEncadenado (ocs : List OcupacionDelPuesto) (p : Nat) : Prop :=
  ocs.any (fun o => decide (o.puesto = p) && decide (18 < mesesOcupadoEnVentana ocs p o.inicio)) = true

instance (ocs : List OcupacionDelPuesto) (p : Nat) : Decidable (PuestoEncadenado ocs p) := by
  unfold PuestoEncadenado
  infer_instance

/-- [ET 15.5] Quien ocupa un puesto así adquiere la condición de fija, aunque su contrato sea el
primero que se celebra en ese puesto. -/
def DevieneFijaPorElPuesto (ocs : List OcupacionDelPuesto) (p : Nat) : Prop :=
  PuestoEncadenado ocs p

instance (ocs : List OcupacionDelPuesto) (p : Nat) : Decidable (DevieneFijaPorElPuesto ocs p) :=
  inferInstanceAs (Decidable (PuestoEncadenado ocs p))

/-- [ET 15.5] Un solo contrato de veinte meses en el puesto basta para que quien lo ocupa sea fija,
mientras que por la vía de los contratos de la misma persona no habría conversión. -/
def puestoDeVeinteMeses : List OcupacionDelPuesto := [{ puesto := 7, inicio := 0, duracion := 20 }]

/-- [ET 15.5] La regla del puesto no exige dos contratos: el que ocupa el puesto se hace fijo. -/
theorem el_puesto_no_exige_dos_contratos : DevieneFijaPorElPuesto puestoDeVeinteMeses 7 := by
  decide

/-- [ET 15.5] Y por la vía del encadenamiento de la misma persona ese único contrato no convierte. -/
theorem el_contrato_unico_no_encadena :
    ¬ EncadenaContratos
      [{ tipo := .produccion, inicio := 0, duracion := 20, titular := 1 }] 1 := by decide

/-- [ET 15.5] Dos personas con contratos de diez meses cada una en el mismo puesto. -/
def puestoDeDosPersonas (segundo : Nat) : List OcupacionDelPuesto :=
  [{ puesto := 3, inicio := 0, duracion := 10 }, { puesto := 3, inicio := 12, duracion := segundo }]

/-- [ET 15.5] Diez más diez meses en el mismo puesto convierten en fija a quien lo ocupa. -/
example : PuestoEncadenado (puestoDeDosPersonas 10) 3 := by decide

/-- [ET 15.5] Diez más ocho no llegan a los dieciocho meses. -/
example : ¬ PuestoEncadenado (puestoDeDosPersonas 8) 3 := by decide

/-- [ET 15.5] El cómputo del puesto solo mira las ocupaciones de ese puesto: las de otro no suman. -/
example : ¬ PuestoEncadenado
    [{ puesto := 3, inicio := 0, duracion := 10 }, { puesto := 9, inicio := 12, duracion := 10 }]
    3 := by decide

/-- [ET 15.5] El puesto solo se encadena con más de dieciocho meses ocupado. -/
theorem el_puesto_exige_mas_de_dieciocho_meses (ocs : List OcupacionDelPuesto) (p : Nat)
    (h : ∀ o ∈ ocs, o.puesto = p → mesesOcupadoEnVentana ocs p o.inicio ≤ 18) :
    ¬ PuestoEncadenado ocs p := by
  intro hp
  rw [PuestoEncadenado, List.any_eq_true] at hp
  rcases hp with ⟨o, ho, hall⟩
  have hpuesto : decide (o.puesto = p) = true := (Bool.and_eq_true _ _ ▸ hall).1
  have hmeses : 18 < mesesOcupadoEnVentana ocs p o.inicio :=
    of_decide_eq_true (Bool.and_eq_true _ _ ▸ hall).2
  exact absurd (h o ho (of_decide_eq_true hpuesto)) (Nat.not_le.mpr hmeses)

/-! ## Art. 15.6. Igualdad de derechos -/

/-- [ET 15.6] Las particularidades que el precepto admite frente a la regla de igualdad de derechos:
las del régimen de extinción de cada modalidad y las previstas expresamente en la ley para los
contratos formativos. -/
structure ParticularidadDeLaModalidad where
  /-- La diferencia está en las reglas de extinción propias de la modalidad. -/
  enLaExtincion : Bool := false
  /-- La diferencia está prevista expresamente en la ley para los contratos formativos. -/
  enLosContratosFormativos : Bool := false
  deriving Repr, DecidableEq

/-- Un derecho o condición de trabajo y a quién se reconoce. -/
structure Derecho where
  /-- Se reconoce a las personas con contrato de duración indefinida. -/
  reconocidoAIndefinidos : Bool
  /-- Se reconoce a las personas con contrato de duración determinada. -/
  reconocidoATemporales : Bool
  /-- Por su naturaleza, el derecho se reconoce de manera proporcional al tiempo trabajado. -/
  proporcionalAlTiempoTrabajado : Bool := false
  /-- Particularidad de la modalidad que ampara la diferencia. -/
  particularidad : ParticularidadDeLaModalidad := {}
  deriving Repr, DecidableEq

/-- [ET 15.6] La diferencia de trato solo se admite por una particularidad de la modalidad o porque
el derecho sea, por su naturaleza, proporcional al tiempo trabajado. -/
def Derecho.DiferenciaAdmitida (d : Derecho) : Prop :=
  (d.particularidad.enLaExtincion = true ∨ d.particularidad.enLosContratosFormativos = true) ∨
    d.proporcionalAlTiempoTrabajado = true

instance (d : Derecho) : Decidable d.DiferenciaAdmitida :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [ET 15.6] Se vulnera la igualdad cuando el derecho se reconoce a las personas indefinidas y se
niega a las temporales sin que quepa diferencia admitida. -/
def Derecho.Vulnerado (d : Derecho) : Prop :=
  d.reconocidoAIndefinidos = true ∧ d.reconocidoATemporales = false ∧ ¬ d.DiferenciaAdmitida

instance (d : Derecho) : Decidable d.Vulnerado :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [ET 15.6] Negar a las temporales el mismo derecho que a las indefinidas, sin causa que lo ampare,
vulnera el precepto. -/
example : Derecho.Vulnerado
    { reconocidoAIndefinidos := true, reconocidoATemporales := false } := by decide

/-- [ET 15.6] La misma negación no vulnera nada si el derecho es proporcional al tiempo trabajado. -/
example : ¬ Derecho.Vulnerado
    { reconocidoAIndefinidos := true, reconocidoATemporales := false,
      proporcionalAlTiempoTrabajado := true } := by decide

/-- [ET 15.6] La indemnización por extinción es una particularidad de la modalidad. -/
example : ¬ Derecho.Vulnerado
    { reconocidoAIndefinidos := true, reconocidoATemporales := false,
      particularidad := { enLaExtincion := true } } := by decide

/-- [ET 15.6] Reconocer el derecho a las dos modalidades nunca vulnera la igualdad. -/
example : ¬ Derecho.Vulnerado
    { reconocidoAIndefinidos := true, reconocidoATemporales := true } := by decide

/-- [ET 15.6] Negar el derecho a las temporales sin diferencia admitida vulnera la igualdad. -/
theorem negar_sin_diferencia_vulnera (d : Derecho) (h1 : d.reconocidoAIndefinidos = true)
    (h2 : d.reconocidoATemporales = false) (h3 : ¬ d.DiferenciaAdmitida) : d.Vulnerado :=
  ⟨h1, h2, h3⟩

/-- [ET 15.6] Si el derecho se reconoce a las temporales, no hay vulneración posible. -/
theorem reconocer_elimina_la_vulneracion (d : Derecho) (h : d.reconocidoATemporales = true) :
    ¬ d.Vulnerado := by
  intro hv
  simp [Derecho.Vulnerado, h] at hv

/-- [ET 15.6, párrafo segundo] Cómputo de la antigüedad cuando un derecho depende de ella: los
mismos criterios para todas las personas, cualquiera que sea su modalidad de contratación. -/
structure ComputoDeAntiguedad where
  /-- Meses que se computan a las personas con contrato indefinido. -/
  aLosIndefinidos : Nat
  /-- Meses que se computan a las personas con contrato de duración determinada. -/
  aLosTemporales : Nat
  deriving Repr, DecidableEq

/-- [ET 15.6] El cómputo es uniforme si coincide para las dos modalidades. -/
def ComputoDeAntiguedad.Uniforme (a : ComputoDeAntiguedad) : Prop :=
  a.aLosIndefinidos = a.aLosTemporales

instance (a : ComputoDeAntiguedad) : Decidable a.Uniforme :=
  inferInstanceAs (Decidable (_ = _))

/-- [ET 15.6] Tres años para las dos modalidades: cómputo uniforme. -/
example : ({ aLosIndefinidos := 36, aLosTemporales := 36 } : ComputoDeAntiguedad).Uniforme := by
  decide

/-- [ET 15.6] Computar tres años a quien tiene contrato indefinido y dos a quien lo tiene temporal
contraviene el párrafo segundo. -/
example : ¬ ({ aLosIndefinidos := 36, aLosTemporales := 24 } : ComputoDeAntiguedad).Uniforme := by
  decide

/-- [ET 15.6] Un cómputo no uniforme de la antigüedad es contrario al precepto. -/
theorem computos_distintos_no_uniformes (a : ComputoDeAntiguedad)
    (h : a.aLosTemporales < a.aLosIndefinidos) : ¬ a.Uniforme := by
  intro hu
  rw [ComputoDeAntiguedad.Uniforme] at hu
  rw [hu] at h
  exact absurd h (Nat.lt_irrefl _)

/-! ## Art. 15.7. Notificación a la representación legal -/

/-- [ET 15.7] Notificación a la representación legal de los contratos de duración determinada cuando
no hay obligación legal de entregar copia básica. -/
structure NotificacionARepresentacion where
  /-- El contrato es de duración determinada de los del art. 15. -/
  contratoDeDuracionDeterminada : Bool
  /-- Existe obligación legal de entregar copia básica del contrato. -/
  obligacionDeCopiaBasica : Bool
  /-- Se notificó a la representación legal de las personas trabajadoras. -/
  notificado : Bool
  deriving Repr, DecidableEq

/-- [ET 15.7] La notificación es debida en los contratos de duración determinada cuando no hay
obligación de copia básica. -/
def NotificacionARepresentacion.Debida (n : NotificacionARepresentacion) : Prop :=
  n.contratoDeDuracionDeterminada = true ∧ n.obligacionDeCopiaBasica = false

/-- [ET 15.7] La empresa cumple si, siendo debida la notificación, la hizo. -/
def NotificacionARepresentacion.Cumplida (n : NotificacionARepresentacion) : Prop :=
  n.Debida → n.notificado = true

instance (n : NotificacionARepresentacion) : Decidable n.Debida :=
  inferInstanceAs (Decidable (_ ∧ _))

instance (n : NotificacionARepresentacion) : Decidable n.Cumplida :=
  inferInstanceAs (Decidable (_ → _))

/-- [ET 15.7] Contrato temporal sin copia básica notificado: cumplido. -/
example : ({ contratoDeDuracionDeterminada := true, obligacionDeCopiaBasica := false,
    notificado := true } : NotificacionARepresentacion).Cumplida := by decide

/-- [ET 15.7] Contrato temporal sin copia básica y sin notificar: incumplido. -/
example : ¬ ({ contratoDeDuracionDeterminada := true, obligacionDeCopiaBasica := false,
    notificado := false } : NotificacionARepresentacion).Cumplida := by decide

/-- [ET 15.7] Con obligación de copia básica la notificación no es exigible. -/
example : ({ contratoDeDuracionDeterminada := true, obligacionDeCopiaBasica := true,
    notificado := false } : NotificacionARepresentacion).Cumplida := by decide

/-- [ET 15.7] Sin copia básica, la notificación a la representación legal es obligatoria y su falta
incumple el precepto. -/
theorem sin_copia_basica_hay_que_notificar (n : NotificacionARepresentacion)
    (h : n.Debida) (h2 : n.notificado = false) : ¬ n.Cumplida := by
  intro hc
  have := hc h
  rw [h2] at this
  exact Bool.noConfusion this

/-- [ET 15.7] Con obligación de copia básica, la falta de notificación no incumple este precepto. -/
theorem con_copia_basica_no_hace_falta_notificar (n : NotificacionARepresentacion)
    (h : n.obligacionDeCopiaBasica = true) : n.Cumplida := by
  intro hd
  simp [NotificacionARepresentacion.Debida, h] at hd

/-! ## Art. 15.8. Convenios colectivos y temporalidad -/

/-- [ET 15.8] Contenido que los convenios colectivos pueden establecer en materia de temporalidad. -/
structure ContenidoConvencional where
  /-- Planes de reducción de la temporalidad. -/
  planDeReduccionDeLaTemporalidad : Bool := false
  /-- Criterios generales sobre la relación entre el volumen de contratación temporal y la plantilla
  total. -/
  criteriosDeRelacionTemporalidadPlantilla : Bool := false
  /-- Criterios objetivos de conversión de contratos temporales en indefinidos. -/
  criteriosObjetivosDeConversion : Bool := false
  /-- Porcentaje máximo de temporalidad, si el convenio lo fija. -/
  porcentajeMaximoDeTemporalidad : Option Nat := none
  /-- Consecuencias del incumplimiento de esos porcentajes. -/
  consecuenciasDelIncumplimiento : Bool := false
  /-- Criterios de preferencia entre personas con contratos temporales, incluidas las puestas a
  disposición. -/
  criteriosDePreferenciaEntreTemporales : Bool := false
  /-- Medidas para facilitar el acceso a la formación profesional para el empleo. -/
  medidasDeAccesoALaFormacion : Bool := false
  deriving Repr, DecidableEq

/-- [ET 15.8] El porcentaje máximo de temporalidad se incumple cuando la plantilla temporal supera
ese porcentaje de la plantilla total. -/
def ExcedeElPorcentajeMaximo (temporales plantillaTotal maximo : Nat) : Prop :=
  100 * temporales > maximo * plantillaTotal

instance (temporales plantillaTotal maximo : Nat) :
    Decidable (ExcedeElPorcentajeMaximo temporales plantillaTotal maximo) :=
  inferInstanceAs (Decidable (_ > _))

/-- [ET 15.8] Treinta personas temporales sobre cien con un máximo del veinte por ciento: se
excede. -/
example : ExcedeElPorcentajeMaximo 30 100 20 := by decide

/-- [ET 15.8] Veinte sobre cien con máximo del veinte por ciento: justo en el límite. -/
example : ¬ ExcedeElPorcentajeMaximo 20 100 20 := by decide

/-- [ET 15.8] Con un máximo del cien por cien, una plantilla temporal igual a la total no excede el
porcentaje. -/
theorem el_cien_por_cien_no_se_excede (plantilla : Nat) :
    ¬ ExcedeElPorcentajeMaximo plantilla plantilla 100 := by
  unfold ExcedeElPorcentajeMaximo
  simp

/-- [ET 15.8] Sin plantilla temporal no se excede ningún porcentaje, por bajo que sea. -/
theorem sin_temporales_no_se_excede (plantillaTotal maximo : Nat) :
    ¬ ExcedeElPorcentajeMaximo 0 plantillaTotal maximo := by
  unfold ExcedeElPorcentajeMaximo
  simp

/-- [ET 15.8] El porcentaje se mide sobre la plantilla total, no sobre la indefinida: cincuenta
temporales sobre doscientos exceden de un máximo del veinte por ciento. -/
theorem el_porcentaje_se_mide_sobre_la_plantilla_total :
    ExcedeElPorcentajeMaximo 50 200 20 := by decide

/-! ## Art. 15.9. Documento justificativo y certificado -/

/-- [ET 15.9] Documento justificativo de la nueva condición de persona trabajadora fija. -/
structure DocumentoDeFijeza where
  /-- Día en que se cumplió el plazo de los apartados 4 o 5. -/
  cumplimientoDelPlazo : Dia
  /-- Día en que se entregó el documento. -/
  entrega : Dia
  /-- Se entregó por escrito. -/
  porEscrito : Bool
  /-- Se informó a la representación legal de las personas trabajadoras. -/
  informadaLaRepresentacion : Bool
  deriving Repr, DecidableEq

/-- [ET 15.9] La empresa dispone de los diez días siguientes al cumplimiento del plazo. -/
def DocumentoDeFijeza.EnPlazo (d : DocumentoDeFijeza) : Prop :=
  DentroDeDias d.cumplimientoDelPlazo d.entrega 10

/-- [ET 15.9] El documento cumple si se entrega en plazo, por escrito y con información a la
representación legal. -/
def DocumentoDeFijeza.Cumple (d : DocumentoDeFijeza) : Prop :=
  d.EnPlazo ∧ d.porEscrito = true ∧ d.informadaLaRepresentacion = true

instance (d : DocumentoDeFijeza) : Decidable d.EnPlazo := inferInstanceAs (Decidable (_ ∧ _))
instance (d : DocumentoDeFijeza) : Decidable d.Cumple := inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [ET 15.9] Entrega el día décimo: dentro del plazo. -/
example : ({ cumplimientoDelPlazo := 100, entrega := 110, porEscrito := true,
    informadaLaRepresentacion := true } : DocumentoDeFijeza).Cumple := by decide

/-- [ET 15.9] Entrega el día undécimo: fuera de plazo. -/
example : ¬ ({ cumplimientoDelPlazo := 100, entrega := 111, porEscrito := true,
    informadaLaRepresentacion := true } : DocumentoDeFijeza).Cumple := by decide

/-- [ET 15.9] Entregado en plazo pero sin informar a la representación legal: no cumple. -/
example : ¬ ({ cumplimientoDelPlazo := 100, entrega := 105, porEscrito := true,
    informadaLaRepresentacion := false } : DocumentoDeFijeza).Cumple := by decide

/-- [ET 15.9] Los diez días son para entregar el documento: el día once ya está fuera del plazo. -/
theorem el_dia_once_esta_fuera (d : DocumentoDeFijeza)
    (h : d.entrega = d.cumplimientoDelPlazo + 11) : ¬ d.EnPlazo := by
  intro he
  have hfin : d.entrega ≤ d.cumplimientoDelPlazo + 10 := he.2
  rw [h] at hfin
  exact absurd hfin (Nat.not_le.mpr (Nat.lt_add_of_pos_right (by decide : 0 < 1)))

/-- [ET 15.9, párrafo segundo] Certificado de los contratos de duración determinada que la persona
puede pedir al servicio público de empleo para acreditar su condición de fija. -/
structure CertificadoDeContratos where
  /-- Se solicitó por escrito al servicio público de empleo correspondiente. -/
  solicitudPorEscrito : Bool
  /-- El servicio advirtió que se sobrepasaron los límites máximos temporales. -/
  advierteExcesoDeLimites : Bool
  /-- Lo puso en conocimiento de la empresa y de la Inspección de Trabajo y Seguridad Social. -/
  comunicaAEmpresaYALaInspeccion : Bool
  deriving Repr, DecidableEq

/-- [ET 15.9] El servicio público de empleo emite el certificado cuando la persona lo pide por
escrito. -/
def CertificadoDeContratos.DebeEmitirse (s : CertificadoDeContratos) : Prop :=
  s.solicitudPorEscrito = true

/-- [ET 15.9] Si advierte que se sobrepasaron los límites, además lo pone en conocimiento de la
empresa y de la Inspección. -/
def CertificadoDeContratos.ComunicaSiHayExceso (s : CertificadoDeContratos) : Prop :=
  s.advierteExcesoDeLimites = true → s.comunicaAEmpresaYALaInspeccion = true

instance (s : CertificadoDeContratos) : Decidable s.DebeEmitirse :=
  inferInstanceAs (Decidable (_ = _))

instance (s : CertificadoDeContratos) : Decidable s.ComunicaSiHayExceso :=
  inferInstanceAs (Decidable (_ → _))

/-- [ET 15.9] Pedido por escrito: hay que emitirlo. -/
example : ({ solicitudPorEscrito := true, advierteExcesoDeLimites := false,
    comunicaAEmpresaYALaInspeccion := false } : CertificadoDeContratos).DebeEmitirse := by decide

/-- [ET 15.9] Sin solicitud por escrito no hay obligación de emitir el certificado. -/
example : ¬ ({ solicitudPorEscrito := false, advierteExcesoDeLimites := true,
    comunicaAEmpresaYALaInspeccion := true } : CertificadoDeContratos).DebeEmitirse := by decide

/-- [ET 15.9] Advertido el exceso, la comunicación a la empresa y a la Inspección es obligatoria. -/
theorem advertido_el_exceso_hay_que_comunicar (s : CertificadoDeContratos)
    (h : s.advierteExcesoDeLimites = true) (h2 : s.comunicaAEmpresaYALaInspeccion = false) :
    ¬ s.ComunicaSiHayExceso := by
  intro hc
  have := hc h
  rw [h2] at this
  exact Bool.noConfusion this

/-- [ET 15.9] La comunicación no hace falta si el servicio no advierte ningún exceso. -/
theorem sin_exceso_no_hay_comunicacion (s : CertificadoDeContratos)
    (h : s.advierteExcesoDeLimites = false) : s.ComunicaSiHayExceso := by
  intro ha
  rw [h] at ha
  exact Bool.noConfusion ha

/-! ## Art. 16.1. Supuestos del contrato fijo-discontinuo -/

/-- [ET 16.1] Supuestos en que puede concertarse el contrato por tiempo indefinido
fijo-discontinuo. -/
inductive SupuestoFijoDiscontinuo where
  /-- Trabajos de naturaleza estacional. -/
  | trabajoEstacional
  /-- Trabajos vinculados a actividades productivas de temporada. -/
  | actividadDeTemporada
  /-- Trabajos que, sin naturaleza estacional, son de prestación intermitente y tienen periodos de
  ejecución ciertos, determinados o indeterminados. -/
  | prestacionIntermitenteConPeriodos
  /-- Contratas mercantiles o administrativas que, siendo previsibles, forman parte de la actividad
  ordinaria de la empresa. -/
  | contrataOrdinariaPrevisible
  /-- Puesta a disposición por una empresa de trabajo temporal, en los términos del art. 10.3 de la
  Ley 14/1994. -/
  | puestaADisposicionDeUnaETT
  deriving Repr, DecidableEq

/-- Hechos de la relación que el art. 16.1 exige para el fijo-discontinuo. -/
structure HechosFijoDiscontinuo where
  supuesto : SupuestoFijoDiscontinuo
  /-- El trabajo es estacional o está vinculado a una actividad productiva de temporada. -/
  estacional : Bool := false
  /-- La prestación es intermitente y tiene periodos de ejecución ciertos, determinados o
  indeterminados. -/
  intermitenteConPeriodos : Bool := false
  /-- La contrata es previsible y forma parte de la actividad ordinaria de la empresa. -/
  contrataPrevisibleYOrdinaria : Bool := false
  /-- Es una empresa de trabajo temporal que contrata para ceder, en los términos del art. 10.3 de la
  Ley 14/1994. -/
  ettEnLosTerminosDelArt10_3 : Bool := false
  deriving Repr, DecidableEq

/-- [ET 16.1] El contrato está acogido al precepto cuando la relación responde al supuesto que se
invoca. -/
def HechosFijoDiscontinuo.Acogido (h : HechosFijoDiscontinuo) : Prop :=
  match h.supuesto with
  | .trabajoEstacional => h.estacional = true
  | .actividadDeTemporada => h.estacional = true
  | .prestacionIntermitenteConPeriodos => h.intermitenteConPeriodos = true
  | .contrataOrdinariaPrevisible => h.contrataPrevisibleYOrdinaria = true
  | .puestaADisposicionDeUnaETT => h.ettEnLosTerminosDelArt10_3 = true

instance (h : HechosFijoDiscontinuo) : Decidable h.Acogido := by
  unfold HechosFijoDiscontinuo.Acogido
  cases h with
  | mk supuesto estacional intermitente contrata ett =>
    cases supuesto <;> infer_instance

/-- [ET 16.1] Una campaña estacional acoge el contrato fijo-discontinuo. -/
example : ({ supuesto := .trabajoEstacional, estacional := true } :
    HechosFijoDiscontinuo).Acogido := by decide

/-- [ET 16.1] Sin estacionalidad no cabe invocar el supuesto estacional. -/
example : ¬ ({ supuesto := .trabajoEstacional, estacional := false } :
    HechosFijoDiscontinuo).Acogido := by decide

/-- [ET 16.1] La prestación intermitente con periodos ciertos no exige estacionalidad. -/
example : ({ supuesto := .prestacionIntermitenteConPeriodos, intermitenteConPeriodos := true } :
    HechosFijoDiscontinuo).Acogido := by decide

/-- [ET 16.1] Una contrata previsible que forma parte de la actividad ordinaria de la empresa es
supuesto de fijo-discontinuo. -/
example : ({ supuesto := .contrataOrdinariaPrevisible, contrataPrevisibleYOrdinaria := true } :
    HechosFijoDiscontinuo).Acogido := by decide

/-- [ET 16.1] La ETT necesita celebrar el contrato en los términos del art. 10.3 de la Ley
14/1994. -/
example : ¬ ({ supuesto := .puestaADisposicionDeUnaETT, ettEnLosTerminosDelArt10_3 := false } :
    HechosFijoDiscontinuo).Acogido := by decide

/-- [ET 16.1] El supuesto invocado ha de corresponder a los hechos: la contrata ordinaria no se ampara
si no es previsible y ordinaria. -/
theorem el_supuesto_ha_de_corresponder (h : HechosFijoDiscontinuo)
    (hs : h.supuesto = .contrataOrdinariaPrevisible)
    (he : h.contrataPrevisibleYOrdinaria = false) : ¬ h.Acogido := by
  intro haco
  unfold HechosFijoDiscontinuo.Acogido at haco
  rw [hs] at haco
  simp [he] at haco

/-- [ET 16.1] La intermitencia sin periodos de ejecución no encaja en el supuesto intermitente. -/
theorem intermitencia_sin_periodos_no_acoge (h : HechosFijoDiscontinuo)
    (hs : h.supuesto = .prestacionIntermitenteConPeriodos)
    (hi : h.intermitenteConPeriodos = false) : ¬ h.Acogido := by
  intro haco
  unfold HechosFijoDiscontinuo.Acogido at haco
  rw [hs] at haco
  simp [hi] at haco

/-! ## Art. 16.2. Forma escrita -/

/-- [ET 16.2] Formalización del contrato fijo-discontinuo, con los elementos esenciales que debe
reflejar. -/
structure FormalizacionFijoDiscontinuo where
  /-- Se formalizó por escrito, conforme al art. 8.2 del Estatuto. -/
  porEscrito : Bool
  /-- Refleja la duración del periodo de actividad. -/
  duracionDelPeriodoDeActividad : Bool
  /-- Refleja la jornada y su distribución horaria. -/
  jornadaYDistribucionHoraria : Bool
  /-- La jornada figura con carácter estimado, como el precepto permite. -/
  jornadaEstimada : Bool := false
  /-- Los extremos estimados se concretan en el momento del llamamiento. -/
  concretadosEnElLlamamiento : Bool := false
  deriving Repr, DecidableEq

/-- [ET 16.2] El contrato debe formalizarse por escrito y reflejar los elementos esenciales; la
jornada y su distribución pueden figurar con carácter estimado, pero se concretan en el
llamamiento. -/
def FormalizacionFijoDiscontinuo.Valida (f : FormalizacionFijoDiscontinuo) : Prop :=
  f.porEscrito = true ∧ f.duracionDelPeriodoDeActividad = true ∧
    f.jornadaYDistribucionHoraria = true ∧
      (f.jornadaEstimada = true → f.concretadosEnElLlamamiento = true)

instance (f : FormalizacionFijoDiscontinuo) : Decidable f.Valida := by
  unfold FormalizacionFijoDiscontinuo.Valida
  infer_instance

/-- [ET 16.2] Contrato por escrito con todos los extremos fijados: válido. -/
example : FormalizacionFijoDiscontinuo.Valida
    { porEscrito := true, duracionDelPeriodoDeActividad := true,
      jornadaYDistribucionHoraria := true } := by decide

/-- [ET 16.2] La jornada estimada es válida mientras se concrete en el llamamiento. -/
example : FormalizacionFijoDiscontinuo.Valida
    { porEscrito := true, duracionDelPeriodoDeActividad := true,
      jornadaYDistribucionHoraria := true, jornadaEstimada := true,
      concretadosEnElLlamamiento := true } := by decide

/-- [ET 16.2] Estimada y sin concretar en el llamamiento: no vale. -/
example : ¬ FormalizacionFijoDiscontinuo.Valida
    { porEscrito := true, duracionDelPeriodoDeActividad := true,
      jornadaYDistribucionHoraria := true, jornadaEstimada := true,
      concretadosEnElLlamamiento := false } := by decide

/-- [ET 16.2] Sin forma escrita no hay contrato fijo-discontinuo conforme al precepto. -/
example : ¬ FormalizacionFijoDiscontinuo.Valida
    { porEscrito := false, duracionDelPeriodoDeActividad := true,
      jornadaYDistribucionHoraria := true } := by decide

/-- [ET 16.2] La forma escrita es obligatoria: no la sustituye ningún otro requisito. -/
theorem sin_forma_escrita_no_es_valida (f : FormalizacionFijoDiscontinuo)
    (h : f.porEscrito = false) : ¬ f.Valida := by
  intro hv
  simp [FormalizacionFijoDiscontinuo.Valida, h] at hv

/-- [ET 16.2] La estimación de la jornada exige concretarla en el llamamiento. -/
theorem la_estimacion_se_concreta_en_el_llamamiento (f : FormalizacionFijoDiscontinuo)
    (he : f.jornadaEstimada = true) (hc : f.concretadosEnElLlamamiento = false) : ¬ f.Valida := by
  intro hv
  simp [FormalizacionFijoDiscontinuo.Valida, he, hc] at hv

/-! ## Art. 16.3. Llamamiento -/

/-- [ET 16.3] Notificación del llamamiento a la persona fija-discontinua. -/
structure Llamamiento where
  /-- Días de antelación con que se notifica. -/
  diasDeAntelacion : Nat
  /-- Se notificó por escrito o por otro medio que deja constancia de la debida notificación. -/
  constanciaDeLaNotificacion : Bool
  /-- La notificación indica las condiciones de la incorporación. -/
  condicionesDeIncorporacion : Bool
  deriving Repr, DecidableEq

/-- [ET 16.3] El llamamiento debe hacerse por escrito o por otro medio que deje constancia, con las
condiciones de incorporación y con una antelación adecuada, que el texto no cifra. -/
def Llamamiento.Cumple (l : Llamamiento) (antelacionAdecuada : Nat) : Prop :=
  l.constanciaDeLaNotificacion = true ∧ l.condicionesDeIncorporacion = true ∧
    antelacionAdecuada ≤ l.diasDeAntelacion

instance (l : Llamamiento) (a : Nat) : Decidable (l.Cumple a) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [ET 16.3] Origen de los criterios objetivos y formales del llamamiento. -/
inductive OrigenDeLosCriterios where
  /-- Convenio colectivo. -/
  | convenioColectivo
  /-- Acuerdo de empresa, en defecto de convenio. -/
  | acuerdoDeEmpresa
  /-- Ni convenio ni acuerdo de empresa. -/
  | ninguno
  deriving Repr, DecidableEq

/-- [ET 16.3] Los criterios del llamamiento han de estar establecidos en convenio colectivo o, en su
defecto, en acuerdo de empresa. -/
def OrigenDeLosCriterios.HayCriterios (o : OrigenDeLosCriterios) : Prop := o ≠ .ninguno

instance (o : OrigenDeLosCriterios) : Decidable o.HayCriterios :=
  inferInstanceAs (Decidable (_ ≠ _))

/-- [ET 16.3] Llamamiento con quince días de antelación, constancia y condiciones: conforme. -/
example : ({ diasDeAntelacion := 15, constanciaDeLaNotificacion := true,
    condicionesDeIncorporacion := true } : Llamamiento).Cumple 15 := by decide

/-- [ET 16.3] Diez días no llegan a la antelación exigida de quince. -/
example : ¬ ({ diasDeAntelacion := 10, constanciaDeLaNotificacion := true,
    condicionesDeIncorporacion := true } : Llamamiento).Cumple 15 := by decide

/-- [ET 16.3] Sin constancia de la notificación no hay llamamiento conforme, aunque se avise con
tiempo. -/
example : ¬ ({ diasDeAntelacion := 30, constanciaDeLaNotificacion := false,
    condicionesDeIncorporacion := true } : Llamamiento).Cumple 15 := by decide

/-- [ET 16.3] Sin convenio ni acuerdo de empresa no hay criterios del llamamiento. -/
example : ¬ (OrigenDeLosCriterios.ninguno).HayCriterios := by decide

/-- [ET 16.3] En defecto de convenio, el acuerdo de empresa cumple la exigencia del precepto. -/
example : OrigenDeLosCriterios.acuerdoDeEmpresa.HayCriterios := by decide

/-- [ET 16.3] Calendario de previsiones de llamamiento y datos de las altas efectivas que la empresa
traslada a la representación legal al inicio de cada año natural. -/
structure CalendarioDeLlamamientos where
  /-- Se trasladó a la representación legal de las personas trabajadoras. -/
  trasladadoALaRepresentacion : Bool
  /-- Se trasladó con la suficiente antelación, al inicio del año natural. -/
  conSuficienteAntelacion : Bool
  /-- Incluye los datos de las altas efectivas una vez se producen. -/
  incluyeAltasEfectivas : Bool
  deriving Repr, DecidableEq

/-- [ET 16.3] La empresa cumple el calendario si lo traslada al inicio del año, con antelación
suficiente e incluyendo las altas efectivas. -/
def CalendarioDeLlamamientos.Cumplido (k : CalendarioDeLlamamientos) : Prop :=
  k.trasladadoALaRepresentacion = true ∧ k.conSuficienteAntelacion = true ∧
    k.incluyeAltasEfectivas = true

instance (k : CalendarioDeLlamamientos) : Decidable k.Cumplido :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [ET 16.3] Calendario trasladado al inicio del año con las altas efectivas: cumplido. -/
example : CalendarioDeLlamamientos.Cumplido
    { trasladadoALaRepresentacion := true, conSuficienteAntelacion := true,
      incluyeAltasEfectivas := true } := by decide

/-- [ET 16.3] Trasladado tarde, el calendario no cumple el precepto. -/
example : ¬ CalendarioDeLlamamientos.Cumplido
    { trasladadoALaRepresentacion := true, conSuficienteAntelacion := false,
      incluyeAltasEfectivas := true } := by decide

/-- [ET 16.3] Sin traslado a la representación legal no hay calendario. -/
theorem sin_traslado_no_hay_calendario (k : CalendarioDeLlamamientos)
    (h : k.trasladadoALaRepresentacion = false) : ¬ k.Cumplido := by
  intro hk
  simp [CalendarioDeLlamamientos.Cumplido, h] at hk

/-- [ET 16.3, párrafo tercero] El plazo para reclamar por incumplimientos del llamamiento empieza
cuando falta el llamamiento o cuando la persona lo conoce, si es posterior. -/
def inicioDelPlazoDeReclamacion (falta : Dia) (conocimiento : Dia) : Dia :=
  max falta conocimiento

/-- [ET 16.3] Si la persona se entera después de la falta de llamamiento, el plazo empieza cuando lo
supo. -/
example : inicioDelPlazoDeReclamacion 0 30 = 30 := by decide

/-- [ET 16.3] Si lo conoce antes de que se produzca la falta, el plazo empieza con la falta. -/
example : inicioDelPlazoDeReclamacion 30 0 = 30 := by decide

/-- [ET 16.3] El conocimiento posterior de la falta de llamamiento no puede adelantar el plazo: lo
desplaza hacia delante. -/
theorem el_conocimiento_posterior_desplaza_el_plazo (falta conocimiento : Dia)
    (h : falta ≤ conocimiento) : inicioDelPlazoDeReclamacion falta conocimiento = conocimiento := by
  unfold inicioDelPlazoDeReclamacion
  exact Nat.max_eq_right h

/-- [ET 16.3] Y el plazo nunca empieza antes de la falta de llamamiento. -/
theorem el_plazo_no_empieza_antes_de_la_falta (falta conocimiento : Dia) :
    falta ≤ inicioDelPlazoDeReclamacion falta conocimiento := by
  unfold inicioDelPlazoDeReclamacion
  exact Nat.le_max_left _ _

/-! ## Art. 16.4. Inactividad entre subcontrataciones -/

/-- [ET 16.4] Espera de recolocación entre subcontrataciones de una persona fija-discontinua cuya
contratación se justifica por contratas, subcontratas o concesiones administrativas. -/
structure EsperaDeRecolocacion where
  /-- La contratación fija-discontinua se justifica por contratas, subcontratas o concesiones. -/
  justificadaPorContratas : Bool
  /-- Meses de inactividad entre subcontrataciones. -/
  mesesDeInactividad : Nat
  /-- Plazo máximo de inactividad fijado por el convenio sectorial, si lo hay. -/
  maximoConvencional : Option Nat := none
  deriving Repr, DecidableEq

/-- [ET 16.4] Plazo máximo de inactividad: el que fije el convenio sectorial y, en su defecto, tres
meses. -/
def EsperaDeRecolocacion.maximoDeInactividad (e : EsperaDeRecolocacion) : Nat :=
  e.maximoConvencional.getD 3

/-- [ET 16.4] La inactividad solo puede durar el plazo de espera de recolocación. -/
def EsperaDeRecolocacion.DentroDelPlazo (e : EsperaDeRecolocacion) : Prop :=
  e.mesesDeInactividad ≤ e.maximoDeInactividad

/-- [ET 16.4] Cumplido el plazo, la empresa adopta las medidas coyunturales o definitivas que
procedan. -/
def EsperaDeRecolocacion.ExigeMedidas (e : EsperaDeRecolocacion) : Prop := ¬ e.DentroDelPlazo

instance (e : EsperaDeRecolocacion) : Decidable e.DentroDelPlazo :=
  inferInstanceAs (Decidable (_ ≤ _))
instance (e : EsperaDeRecolocacion) : Decidable e.ExigeMedidas :=
  inferInstanceAs (Decidable (¬ e.DentroDelPlazo))

/-- [ET 16.4] Sin previsión convencional, tres meses de inactividad están en el plazo. -/
example : ({ justificadaPorContratas := true, mesesDeInactividad := 3 } :
    EsperaDeRecolocacion).DentroDelPlazo := by decide

/-- [ET 16.4] Cuatro meses sin previsión convencional exigen medidas. -/
example : ({ justificadaPorContratas := true, mesesDeInactividad := 4 } :
    EsperaDeRecolocacion).ExigeMedidas := by decide

/-- [ET 16.4] El convenio sectorial puede alargar el plazo: con cuatro meses, cuatro de inactividad
están dentro. -/
example : ({ justificadaPorContratas := true, mesesDeInactividad := 4,
    maximoConvencional := some 4 } : EsperaDeRecolocacion).DentroDelPlazo := by decide

/-- [ET 16.4] Sin previsión convencional el plazo es de tres meses. -/
theorem sin_convenio_el_plazo_son_tres_meses (e : EsperaDeRecolocacion)
    (h : e.maximoConvencional = none) (h2 : 3 < e.mesesDeInactividad) : e.ExigeMedidas := by
  intro hd
  unfold EsperaDeRecolocacion.DentroDelPlazo EsperaDeRecolocacion.maximoDeInactividad at hd
  rw [h, Option.getD_none] at hd
  exact absurd hd (Nat.not_le.mpr h2)

/-! ## Art. 16.5. Convenios sectoriales y bolsa de empleo -/

/-- [ET 16.5] Contenido que los convenios colectivos de ámbito sectorial pueden establecer para las
personas fijas-discontinuas. -/
structure ContenidoConvencionalSectorial where
  /-- Bolsa sectorial de empleo en la que se integran durante los periodos de inactividad. -/
  bolsaSectorialDeEmpleo : Bool := false
  /-- Celebración a tiempo parcial de los contratos fijos-discontinuos. -/
  contratosATiempoParcial : Bool := false
  /-- Obligación de elaborar un censo anual del personal fijo-discontinuo. -/
  censoAnual : Bool := false
  /-- Periodo mínimo de llamamiento anual, en meses. -/
  periodoMinimoDeLlamamiento : Option Nat := none
  /-- Cuantía por fin de llamamiento. -/
  cuantiaPorFinDeLlamamiento : Option Nat := none
  deriving Repr, DecidableEq

/-- [ET 16.5] El periodo mínimo de llamamiento se cumple si el llamamiento dura al menos lo que fija
el convenio; sin previsión convencional no hay mínimo que cumplir. -/
def ContenidoConvencionalSectorial.CumpleElMinimo (c : ContenidoConvencionalSectorial)
    (mesesLlamado : Nat) : Prop :=
  match c.periodoMinimoDeLlamamiento with
  | none => True
  | some m => m ≤ mesesLlamado

instance (c : ContenidoConvencionalSectorial) (n : Nat) : Decidable (c.CumpleElMinimo n) := by
  unfold ContenidoConvencionalSectorial.CumpleElMinimo
  cases c.periodoMinimoDeLlamamiento <;> infer_instance

/-- [ET 16.5] La cuantía por fin de llamamiento se debe cuando el fin de llamamiento coincide con la
terminación de la actividad y no hay un nuevo llamamiento sin solución de continuidad. -/
def DebeCuantiaPorFinDeLlamamiento (coincideConLaTerminacion nuevoLlamamientoSinContinuidad : Bool) :
    Prop :=
  coincideConLaTerminacion = true ∧ nuevoLlamamientoSinContinuidad = false

instance (a b : Bool) : Decidable (DebeCuantiaPorFinDeLlamamiento a b) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 16.5] Convenio con mínimo de tres meses de llamamiento: cuatro meses lo cumplen. -/
example : ({ periodoMinimoDeLlamamiento := some 3 } :
    ContenidoConvencionalSectorial).CumpleElMinimo 4 := by decide

/-- [ET 16.5] Dos meses no alcanzan el mínimo de tres. -/
example : ¬ ({ periodoMinimoDeLlamamiento := some 3 } :
    ContenidoConvencionalSectorial).CumpleElMinimo 2 := by decide

/-- [ET 16.5] Sin periodo mínimo convencional, cualquier llamamiento lo cumple. -/
example : ({} : ContenidoConvencionalSectorial).CumpleElMinimo 0 := by decide

/-- [ET 16.5] Terminada la actividad y sin llamamiento posterior: se debe la cuantía. -/
example : DebeCuantiaPorFinDeLlamamiento true false := by decide

/-- [ET 16.5] Si hay un nuevo llamamiento sin solución de continuidad no hay cuantía que pagar. -/
example : ¬ DebeCuantiaPorFinDeLlamamiento true true := by decide

/-- [ET 16.5] Sin terminación de la actividad tampoco hay cuantía por fin de llamamiento. -/
example : ¬ DebeCuantiaPorFinDeLlamamiento false false := by decide

/-- [ET 16.5] La cuantía por fin de llamamiento exige que no haya un llamamiento posterior sin
solución de continuidad. -/
theorem la_cuantia_exige_corte (coincide nuevo : Bool)
    (h : nuevo = true) : ¬ DebeCuantiaPorFinDeLlamamiento coincide nuevo := by
  intro hd
  rw [h] at hd
  exact Bool.noConfusion hd.2

/-! ## Art. 16.6. Ausencia de perjuicios y antigüedad -/

/-- [ET 16.6] Decisión de la empresa sobre una persona fija-discontinua. -/
structure DecisionEmpresarial where
  /-- La decisión le perjudica. -/
  perjudicial : Bool
  /-- El perjuicio responde al ejercicio de derechos de conciliación, a una ausencia con derecho a
  reserva de puesto o a otra causa justificada de las reconocidas en la ley o el convenio. -/
  porCausaProtegida : Bool
  deriving Repr, DecidableEq

/-- [ET 16.6] Prohibida la decisión perjudicial motivada por esas causas. -/
def DecisionEmpresarial.Prohibida (d : DecisionEmpresarial) : Prop :=
  d.perjudicial = true ∧ d.porCausaProtegida = true

instance (d : DecisionEmpresarial) : Decidable d.Prohibida :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 16.6] No llamar a quien pidió una reducción de jornada por guarda legal está prohibido. -/
example : ({ perjudicial := true, porCausaProtegida := true } : DecisionEmpresarial).Prohibida := by
  decide

/-- [ET 16.6] Una decisión no perjudicial no está prohibida por este precepto. -/
example : ¬ ({ perjudicial := false, porCausaProtegida := true } :
    DecisionEmpresarial).Prohibida := by decide

/-- [ET 16.6] Un perjuicio por causa ajena a los derechos protegidos no entra en el precepto. -/
example : ¬ ({ perjudicial := true, porCausaProtegida := false } :
    DecisionEmpresarial).Prohibida := by decide

/-- [ET 16.6] El perjuicio causado por una causa protegida queda prohibido. -/
theorem el_perjuicio_por_causa_protegida_esta_prohibido (d : DecisionEmpresarial)
    (h1 : d.perjudicial = true) (h2 : d.porCausaProtegida = true) : d.Prohibida := ⟨h1, h2⟩

/-- [ET 16.6, párrafo segundo] Cómputo de la antigüedad de la persona fija-discontinua. -/
structure ComputoDeAntiguedadFijoDiscontinuo where
  /-- Meses de toda la relación laboral, incluidos los periodos de inactividad. -/
  mesesDeRelacion : Nat
  /-- Meses de servicios efectivamente prestados. -/
  mesesDeServiciosEfectivos : Nat
  /-- La condición de que se trate exige otro tratamiento en atención a su naturaleza. -/
  exigeOtroTratamiento : Bool
  /-- El otro tratamiento responde a un criterio objetivo. -/
  objetivo : Bool
  /-- Y es proporcional. -/
  proporcional : Bool
  /-- Y transparente. -/
  transparente : Bool
  deriving Repr, DecidableEq

/-- [ET 16.6] La excepción al cómputo de toda la relación exige los cuatro extremos: que la condición
exija otro tratamiento por su naturaleza y que responda a criterios de objetividad, proporcionalidad
y transparencia. -/
def ComputoDeAntiguedadFijoDiscontinuo.Excepcion (c : ComputoDeAntiguedadFijoDiscontinuo) : Prop :=
  c.exigeOtroTratamiento = true ∧ c.objetivo = true ∧ c.proporcional = true ∧
    c.transparente = true

instance (c : ComputoDeAntiguedadFijoDiscontinuo) : Decidable c.Excepcion :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

/-- [ET 16.6] Antigüedad que se computa: toda la relación laboral, salvo que la excepción concurra. -/
def ComputoDeAntiguedadFijoDiscontinuo.antiguedad
    (c : ComputoDeAntiguedadFijoDiscontinuo) : Nat :=
  if c.Excepcion then c.mesesDeServiciosEfectivos else c.mesesDeRelacion

/-- [ET 16.6] Dos años de relación con seis meses de servicios efectivos: la antigüedad es de dos
años. -/
example : ({ mesesDeRelacion := 24, mesesDeServiciosEfectivos := 6, exigeOtroTratamiento := false,
    objetivo := false, proporcional := false, transparente := false } :
    ComputoDeAntiguedadFijoDiscontinuo).antiguedad = 24 := by decide

/-- [ET 16.6] Con la excepción cumplida en sus cuatro extremos se computan los servicios
efectivos. -/
example : ({ mesesDeRelacion := 24, mesesDeServiciosEfectivos := 6, exigeOtroTratamiento := true,
    objetivo := true, proporcional := true, transparente := true } :
    ComputoDeAntiguedadFijoDiscontinuo).antiguedad = 6 := by decide

/-- [ET 16.6] La excepción sin proporcionalidad no vale: se computa toda la relación. -/
example : ({ mesesDeRelacion := 24, mesesDeServiciosEfectivos := 6, exigeOtroTratamiento := true,
    objetivo := true, proporcional := false, transparente := true } :
    ComputoDeAntiguedadFijoDiscontinuo).antiguedad = 24 := by decide

/-- [ET 16.6] Sin la excepción, la antigüedad abarca toda la relación laboral y no solo los servicios
efectivamente prestados. -/
theorem sin_excepcion_la_antiguedad_es_toda_la_relacion (c : ComputoDeAntiguedadFijoDiscontinuo)
    (h : c.proporcional = false) : c.antiguedad = c.mesesDeRelacion := by
  simp [ComputoDeAntiguedadFijoDiscontinuo.antiguedad,
    ComputoDeAntiguedadFijoDiscontinuo.Excepcion, h]

/-- [ET 16.6] Y con la excepción cumplida, la antigüedad se limita a los servicios efectivos. -/
theorem con_excepcion_la_antiguedad_son_los_servicios (c : ComputoDeAntiguedadFijoDiscontinuo)
    (h : c.Excepcion) : c.antiguedad = c.mesesDeServiciosEfectivos := by
  simp [ComputoDeAntiguedadFijoDiscontinuo.antiguedad, h]

/-! ## Art. 16.7. Prioridad en la formación -/

/-- [ET 16.7] Colectivo al que se dirige la iniciativa de formación profesional para el empleo. -/
inductive ColectivoFormativo where
  /-- Personal fijo-discontinuo. -/
  | fijoDiscontinuo
  /-- Cualquier otro colectivo. -/
  | otro
  deriving Repr, DecidableEq

/-- [ET 16.7] Las personas fijas-discontinuas son colectivo prioritario en las iniciativas de
formación durante los periodos de inactividad. -/
def EsPrioritario (colectivo : ColectivoFormativo) (enPeriodoDeInactividad : Bool) : Prop :=
  colectivo = .fijoDiscontinuo ∧ enPeriodoDeInactividad = true

instance (colectivo : ColectivoFormativo) (b : Bool) : Decidable (EsPrioritario colectivo b) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 16.7] Una persona fija-discontinua en periodo de inactividad es colectivo prioritario. -/
example : EsPrioritario .fijoDiscontinuo true := by decide

/-- [ET 16.7] La prioridad del precepto se refiere a los periodos de inactividad. -/
example : ¬ EsPrioritario .fijoDiscontinuo false := by decide

/-- [ET 16.7] Y alcanza solo al personal fijo-discontinuo. -/
example : ¬ EsPrioritario .otro true := by decide

/-- [ET 16.7] Fuera del periodo de inactividad el precepto no atribuye la prioridad. -/
theorem fuera_de_la_inactividad_no_hay_prioridad (colectivo : ColectivoFormativo) :
    ¬ EsPrioritario colectivo false := by
  intro h
  exact Bool.noConfusion h.2

/-! ## Propuestas para el núcleo -/

/-!
- `FormaEscrita`: qué significa que un contrato se formalice por escrito y qué medio deja constancia
  de una notificación. Hoy vive aquí en `FormalizacionFijoDiscontinuo`, `Llamamiento` y
  `DocumentoDeFijeza`; el art. 8.2 del Estatuto lo exige para todos los contratos y los demás
  módulos del ET lo van a necesitar con el mismo sentido ([ET 15.9], [ET 16.2], [ET 16.3]).
- `AntelacionAdecuada`: el Estatuto usa «antelación adecuada» y «suficiente antelación» sin cifra
  ([ET 16.3]). El núcleo debería dar el tipo y el cómputo, no la cifra, que depende del convenio.
- `VentanaDeMeses`: la ventana deslizante de veinticuatro meses con umbral de dieciocho ([ET 15.5])
  es una técnica que se repite en materia laboral; conviene un `ventanaDeMeses` común en lugar de
  repetir `List.range` en cada módulo.
-/

end LeyEspanola.ET.ContratosTemporales
