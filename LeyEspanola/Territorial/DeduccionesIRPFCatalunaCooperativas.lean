import LeyEspanola.IRPF.Tipos
import LeyEspanola.IRPF.Deducciones

/-!
# Cataluña: deducción por inversión en sociedades cooperativas agrarias y de vivienda

Decreto Legislativo 1/2024, de 12 de marzo, por el que se aprueba el libro sexto del Código tributario
de Catalunya (`BOE-A-2024-6951`), **art. 612-12**, añadido con efectos de 1 de enero de 2025 por el
art. 3.5 del Decreto-ley 5/2025, de 25 de marzo (`BOE-A-2025-10270`). El bloque `a6-135` de la API de
legislación consolidada del BOE tiene una sola versión, con fecha de vigencia 27 de marzo de 2025 y
efectos desde el 1 de enero de 2025, de modo que el texto que se formaliza es el que rige el ejercicio
2025 y los siguientes; en la declaración del impuesto la deducción ocupa la casilla CT12 (código
[2003]), con las casillas CANTCT12 (código [2004]) y PDTECT12 (código [2005]).

Citas que se abrevian en los docstrings:

* [Cataluña 612-12] libro sexto del Código tributario de Catalunya (`BOE-A-2024-6951`), art. 612-12,
  «Deducción por inversión en sociedades cooperativas agrarias y de vivienda»; [Cataluña 612-12.N] es
  su apartado N y [Cataluña 612-12.2.N] el subapartado N del apartado 2. La misma forma cita los
  preceptos del libro que se usan de contraste ([Cataluña 612-9.1]).
* [Ley 12/2015] Ley 12/2015, de 9 de julio, de cooperativas, a la que remiten los subapartados 2.1 y 2.2
  para el tipo de socio, las prescripciones de la cooperativa y el régimen del voto.

Formalizado:

* la cuantía ([Cataluña 612-12.1]): el 20 % de las aportaciones de capital, obligatorias y voluntarias,
  invertidas y efectivamente desembolsadas en sociedades cooperativas agrarias o de vivienda, con el
  límite de 3.000 € por ejercicio;
* la aplicación del límite cuando la cuota es insuficiente ([Cataluña 612-12.1]): lo que no cabe en la
  cuota íntegra autonómica queda pendiente y se aplica en ejercicios futuros, sin que se pierda;
* los requisitos del contribuyente ([Cataluña 612-12.2.1]): ser socio de cualquiera de los tipos de la
  Ley 12/2015 —excluido el socio temporal— y que el total de voto no supere el 25 % del total de los
  votos sociales;
* los requisitos de la cooperativa ([Cataluña 612-12.2.2]): inscripción en el Registro de cooperativas
  de la Generalitat como cooperativa agraria o de vivienda, cumplimiento de las prescripciones de la
  Ley 12/2015 y exclusión de la aportación a una cooperativa de vivienda para uso turístico o de corta
  duración;
* la certificación de la cooperativa ([Cataluña 612-12.2.3]) como condición de la deducción;
* el mantenimiento de las aportaciones durante cinco años desde la fecha de la aportación, plazo en el
  que además deben cumplirse los requisitos de los apartados 2.1 y 2.2 ([Cataluña 612-12.2.4]);
* la pérdida del beneficio y la regularización ([Cataluña 612-12.3]): si se incumple dentro del plazo
  de los cinco años, la declaración del ejercicio del incumplimiento incluye la parte del impuesto
  dejada de pagar por la deducción practicada más los intereses de demora; no hay pérdida si el socio
  causa baja y reinvierte la aportación en otra cooperativa que cumpla los requisitos, ni si transmite
  la aportación al capital social de acuerdo con los estatutos.

Interpretación: «no puede superar, en ningún caso, el 25 % del total de los votos sociales» es un límite
con su borde incluido: cumple el socio con el 25 % exacto y solo lo incumple el que excede del 25 %,
porque superar es exceder y no igualar.
Caso: un socio con el 25 % de los votos deduce y otro con el 25,01 % no deduce, aunque la diferencia sea
de un solo voto.
Fuente: [Cataluña 612-12.2.1] (BOE-A-2024-6951), letra b): «El total de voto de la persona socia no puede
superar, en ningún caso, el 25 % del total de los votos sociales».

Interpretación: la segunda excepción del apartado 3 es una transmisión de la aportación al capital
social acordada conforme a los estatutos, no un reembolso de la aportación por la cooperativa: el texto
no exonera de la pérdida del beneficio al socio al que la cooperativa le devuelve el capital, y el
modelo lo trata como una salida no exceptuada.
Caso: socio al que la cooperativa reembolsa 10.000 € a los cuatro años, sin cláusula estatutaria que
prevea la transmisión: el modelo regulariza los 2.000 € deducidos y no le reconoce la excepción.
Fuente: [Cataluña 612-12.3] (BOE-A-2024-6951): «Tampoco se produce si, de acuerdo con los estatutos de la
cooperativa, el contribuyente transmite la aportación al capital social».

Simplificación: los datos de la aportación y de la cooperativa —tipo de socio, porcentaje de voto, clase
de cooperativa, inscripción, conformidad con la Ley 12/2015 y certificación— son los del momento de la
aportación, que es el que decide si la deducción se practica; el incumplimiento posterior de los
requisitos de los apartados 2.1 y 2.2, que el apartado 2.4 exige mantener durante los cinco años, se
recibe como un dato aparte y solo produce la regularización del apartado 3. Así el módulo no reconstruye
la evolución del voto ni la del Registro ejercicio a ejercicio.
Caso: un socio que aporta con el 20 % del voto y llega al 30 % en el cuarto año: la deducción del año de
la aportación es del 20 % de lo aportado y el modelo la regulariza en el ejercicio del incumplimiento; si
el modelo leyera el voto solo al final, la deducción habría sido cero desde el principio y no habría nada
que regularizar.
Fuente: [Cataluña 612-12.2.4] y [Cataluña 612-12.3] (BOE-A-2024-6951), que separan el cumplimiento
inicial, el mantenimiento en el plazo y la regularización de «la parte del impuesto que se ha dejado de
pagar a consecuencia de la deducción practicada».

Simplificación: el módulo estudia una aportación a una cooperativa, con un único plazo de cinco años
contado desde su fecha. Quien aporta a varias cooperativas o hace aportaciones obligatorias en varios
ejercicios suma varias instancias de este modelo, cada una con su propio plazo, y el conjunto se limita a
3.000 € por ejercicio en la declaración.
Caso: dos aportaciones de 10.000 € en el mismo ejercicio a dos cooperativas agrarias dan 2.000 € cada
una, 4.000 € en total antes del límite, que las deja en 3.000 €.
Fuente: [Cataluña 612-12.1] y [Cataluña 612-12.2.4] (BOE-A-2024-6951).

Simplificación: la deducción pendiente de ejercicios anteriores y la del ejercicio se acumulan en un solo
importe que se aplica hasta donde llega la cuota; el modelo no distingue el orden en que se imputan, que
no cambia el total aplicado ni el pendiente.
Caso: 3.000 € pendientes de 2025 y 1.000 € de 2026 con 2.000 € de cuota en 2026: se aplican 2.000 € y
quedan 2.000 € pendientes, sea cual sea el orden en que se imputen.
Fuente: [Cataluña 612-12.1] (BOE-A-2024-6951), que no ordena la imputación y solo dice que la deducción
es «susceptible de ser aplicada [...] en ejercicios futuros en caso de insuficiencia de cuota».

Simplificación: la regularización del apartado 3 se calcula sobre la deducción que la aportación genera en
el ejercicio en que se desembolsa, no sobre la parte de ella que llegó a aplicarse en las declaraciones.
Coinciden cuando la cuota íntegra autonómica de ese ejercicio cubrió la deducción; si no la cubrió y el
saldo pendiente no llegó a aplicarse, «la parte del impuesto que se ha dejado de pagar» es solo la
aplicada y el modelo regulariza de más.
Caso: aportación de 10.000 € con 1.000 € de cuota íntegra autonómica: se aplican 1.000 € y quedan 1.000 €
pendientes; si el socio causa baja sin reinversión al cuarto año sin haber aplicado el pendiente, el
modelo regulariza 2.000 € y el impuesto que se dejó de pagar era de 1.000 €.
Fuente: [Cataluña 612-12.1] y [Cataluña 612-12.3] (BOE-A-2024-6951), que miden la pérdida por «la parte
del impuesto que se ha dejado de pagar a consecuencia de la deducción practicada».

Interpretación: las dos excepciones del párrafo segundo del apartado 3 alcanzan a la salida de la
aportación, no al incumplimiento de los requisitos de los apartados 2.1 y 2.2: el párrafo primero anuda la
pérdida a la declaración del ejercicio «en el que se haya producido el incumplimiento», de modo que el
incumplimiento de los requisitos se consuma en su ejercicio y no lo borra una baja posterior.
Caso: socio con el 30 % del voto desde el tercer año que causa baja y reinvierte en otra cooperativa en el
cuarto: el modelo regulariza los 2.000 € deducidos por una aportación de 10.000 € en la declaración del
tercer año; si la baja con reinversión se produjera antes de superar el 25 %, no habría nada que
regularizar.
Fuente: [Cataluña 612-12.3] (BOE-A-2024-6951): «El incumplimiento de los requisitos y condiciones del
apartado 2 dentro del plazo de los cinco años comporta la pérdida del beneficio fiscal; en este caso, el
contribuyente tendrá que incluir en la declaración del impuesto correspondiente al ejercicio en el que se
haya producido el incumplimiento [...]», párrafo al que sigue el que exceptúa la baja con reinversión.

Laguna: el apartado 1 no fija plazo para aplicar la deducción que queda pendiente por insuficiencia de
cuota, a diferencia de las deducciones estatales que la ley limita a cuatro ejercicios; el modelo deja el
pendiente sin caducidad y lo arrastra hasta que haya cuota.
Caso: 3.000 € pendientes de 2025 sin cuota hasta 2035: el modelo los aplica en 2035 y el texto no dice si
a esa altura siguen vivos.

Laguna: el precepto no dice si el límite de 3.000 € es de cada contribuyente o de la declaración cuando
la tributación es conjunta, ni cómo se reparte entre los cónyuges el pendiente. El modelo recibe la
aportación de un contribuyente y aplica el límite a esa aportación.
Caso: dos cónyuges que aportan 20.000 € cada uno a la misma cooperativa: el modelo da 3.000 € a cada uno
—6.000 € en la declaración conjunta— y, leído como límite de la declaración, serían 3.000 €.
Fuente: [Cataluña 612-9.1] (BOE-A-2024-6951) resuelve el mismo problema en la deducción por ángel
inversor: «En caso de declaración conjunta estos límites se aplican a cada una de las personas
contribuyentes»; el art. 612-12 no lo dice.
-/

namespace LeyEspanola.Territorial.DeduccionesIRPFCatalunaCooperativas

open LeyEspanola.IRPF
open LeyEspanola.IRPF.Deducciones (aplicarPB_mono minCentimos_le_der minCentimos_le_izq)

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [Cataluña 612-12.3] «de acuerdo con los estatutos de la cooperativa, el contribuyente transmite la
  aportación al capital social»: `false` = los estatutos tienen que prever la transmisión, de modo que
  una transmisión acordada con la cooperativa al margen de ellos no evita la pérdida del beneficio
  (lectura adoptada por defecto); `true` = basta con que la transmisión se haga de acuerdo con los
  estatutos, aunque estos no la prevean.
  Caso: socio que transmite su aportación con el acuerdo de la cooperativa pero sin cláusula estatutaria
  que la prevea: con `false` pierde el beneficio y regulariza los 2.000 € deducidos por una aportación
  de 10.000 €; con `true` los conserva.
  Fuente: [Cataluña 612-12.3] (BOE-A-2024-6951), que remite a los estatutos como título de la
  transmisión y no menciona el acuerdo del socio con la cooperativa; si bastara cualquier transmisión
  conforme a los estatutos, la mención de estos sería superflua, porque toda transmisión debe respetar
  los estatutos. -/
  eximeLaTransmisionAunqueLosEstatutosNoLaPrevean : Bool := false
  /-- [Cataluña 612-12.3] Las dos excepciones del párrafo segundo, ¿evitan la pérdida también cuando lo
  incumplido son los requisitos de los apartados 2.1 y 2.2, o solo cuando la aportación no se mantiene?
  `false` = solo cubren la salida de la aportación, de modo que el incumplimiento de los requisitos se
  regulariza igual (lectura adoptada por defecto); `true` = cualquier incumplimiento dentro del plazo de
  los cinco años queda exceptuado por la baja con reinversión o por la transmisión al capital social.
  Caso: socio con el 30 % del voto desde el tercer año que causa baja y reinvierte en otra cooperativa en
  el cuarto: con `false` regulariza los 2.000 € deducidos por una aportación de 10.000 € en la declaración
  del tercer año; con `true` los conserva.
  Fuente: [Cataluña 612-12.3] (BOE-A-2024-6951): «No se produce la pérdida del beneficio fiscal, si la
  persona contribuyente causa baja en la cooperativa y reinvierte la aportación en otra sociedad
  cooperativa que cumpla los requisitos previstos en este artículo», que sigue al párrafo que anuda la
  pérdida al incumplimiento «del apartado 2» sin distinguir su causa; la lectura adoptada se apoya en que
  ese mismo párrafo fija la pérdida en la declaración del ejercicio del incumplimiento, ya cerrada cuando
  la baja posterior se produce. -/
  eximeTambienElIncumplimientoDeLosRequisitos : Bool := false
  deriving Repr, DecidableEq

/-! ## Cifras del art. 612-12 -/

/-- [Cataluña 612-12] Cifras del art. 612-12: el 20 % de las aportaciones, el límite de 3.000 € por
ejercicio, el 25 % del total de los votos sociales y los cinco años de mantenimiento. -/
structure ParametrosCooperativas where
  /-- [Cataluña 612-12.1] Porcentaje de deducción, en puntos básicos. -/
  porcentajePB : PuntosBasicos := 2000
  /-- [Cataluña 612-12.1] Límite de la deducción por ejercicio. -/
  topePorEjercicio : Centimos := euros 3000
  /-- [Cataluña 612-12.2.1] Porcentaje máximo del total de los votos sociales que puede reunir la
  persona socia, en puntos básicos. -/
  votoMaximoPB : PuntosBasicos := 2500
  /-- [Cataluña 612-12.2.4] Años que deben mantenerse las aportaciones desde la fecha de la aportación. -/
  aniosDeMantenimiento : Nat := 5
  deriving Repr, DecidableEq

/-- [Cataluña 612-12.1] El porcentaje es el 20 % y el límite, de 3.000 € por ejercicio. -/
theorem cifras_de_la_cuantia :
    ({ } : ParametrosCooperativas).porcentajePB = 2000 ∧
      ({ } : ParametrosCooperativas).topePorEjercicio = euros 3000 := by decide

/-- [Cataluña 612-12.2.1] [Cataluña 612-12.2.4] El voto máximo es el 25 % y el mantenimiento, de cinco
años. -/
theorem cifras_de_los_requisitos :
    ({ } : ParametrosCooperativas).votoMaximoPB = 2500 ∧
      ({ } : ParametrosCooperativas).aniosDeMantenimiento = 5 := by decide

/-! ## Tipos del precepto -/

/-- [Cataluña 612-12.2.1] Tipo de socio. La letra a) se remite al catálogo de la Ley 12/2015 y excluye al
socio temporal; el modelo no reproduce ese catálogo y distingue al socio de cualquiera de sus tipos, al
socio temporal y al que no es socio de ninguno de ellos. -/
inductive TipoSocio where
  /-- [Cataluña 612-12.2.1] Socio de cualquiera de los tipos previstos en la Ley 12/2015, que no sea
  temporal. -/
  | deTipoPrevisto
  /-- [Cataluña 612-12.2.1] Socio temporal, excluido por la letra a). -/
  | temporal
  /-- [Cataluña 612-12.2.1] Socio de un tipo que la Ley 12/2015 no prevé. -/
  | deTipoNoPrevisto
  deriving Repr, DecidableEq

/-- [Cataluña 612-12.2.2] Clase de la cooperativa a la que se aporta: la deducción solo alcanza a las
cooperativas agrarias y a las de vivienda. -/
inductive ClaseCooperativa where
  /-- [Cataluña 612-12.2.2] Cooperativa agraria. -/
  | agraria
  /-- [Cataluña 612-12.2.2] Cooperativa de vivienda que no sea para uso turístico o de corta duración. -/
  | vivienda
  /-- [Cataluña 612-12.2.2] Cooperativa de otra clase. -/
  | otra
  deriving Repr, DecidableEq

/-- [Cataluña 612-12.3] Qué ocurre con la aportación dentro del plazo de los cinco años del apartado
2.4. -/
inductive Salida where
  /-- [Cataluña 612-12.2.4] La aportación se mantiene y el plazo se cumple. -/
  | seMantiene
  /-- [Cataluña 612-12.3] El contribuyente causa baja en la cooperativa. -/
  | baja
  /-- [Cataluña 612-12.3] El contribuyente transmite la aportación al capital social de acuerdo con los
  estatutos. -/
  | transmisionAlCapitalSocial
  /-- [Cataluña 612-12.3] La aportación deja de mantenerse por una causa distinta de la baja y de la
  transmisión estatutaria (p. ej. un reembolso acordado al margen de los estatutos). -/
  | perdida
  deriving Repr, DecidableEq

/-! ## Datos del contribuyente, de la cooperativa y de la aportación -/

/-- [Cataluña 612-12] Datos de la aportación, del contribuyente y de la cooperativa. Los de situación
—tipo de socio, voto, clase, registro, Ley 12/2015 y certificación— son los del momento de la aportación;
los de evolución —años transcurridos, incumplimiento en el plazo y salida— describen los cinco años
siguientes. -/
structure DatosCooperativas where
  /-- [Cataluña 612-12.1] Aportaciones de capital, obligatorias y voluntarias, invertidas y
  efectivamente desembolsadas en el ejercicio, en céntimos. -/
  aportacionDesembolsada : Centimos := 0
  /-- [Cataluña 612-12.2.1] Tipo de socio del contribuyente al hacer la aportación. -/
  tipoSocio : TipoSocio := .deTipoPrevisto
  /-- [Cataluña 612-12.2.1] Total de voto de la persona socia, en puntos básicos del total de los votos
  sociales (`2500` = 25 %). -/
  votoPB : PuntosBasicos := 0
  /-- [Cataluña 612-12.2.2] Clase de la cooperativa. -/
  clase : ClaseCooperativa := .agraria
  /-- [Cataluña 612-12.2.2] La aportación se hace a una cooperativa de vivienda para uso turístico o de
  corta duración. -/
  viviendaParaUsoTuristicoOCortaDuracion : Bool := false
  /-- [Cataluña 612-12.2.2] La cooperativa está inscrita en el Registro de cooperativas de la
  Generalitat de Cataluña. -/
  inscritaEnElRegistroDeLaGeneralitat : Bool := true
  /-- [Cataluña 612-12.2.2] La cooperativa cumple las prescripciones de la Ley 12/2015. -/
  cumplePrescripcionesLey12 : Bool := true
  /-- [Cataluña 612-12.2.3] El contribuyente dispone de la certificación de la cooperativa que acredita
  los requisitos anteriores. -/
  certificacionDeLaCooperativa : Bool := true
  /-- [Cataluña 612-12.2.4] Años transcurridos desde la fecha de la aportación. -/
  aniosTranscurridos : Nat := 0
  /-- [Cataluña 612-12.2.4] Deja de cumplir los requisitos de los apartados 2.1 y 2.2 —los dos que el
  apartado 2.4 exige mantener— dentro del plazo de los cinco años. -/
  incumpleLosRequisitosDuranteElPlazo : Bool := false
  /-- [Cataluña 612-12.3] Salida de la aportación de la cooperativa. -/
  salida : Salida := .seMantiene
  /-- [Cataluña 612-12.3] Reinvierte la aportación en otra sociedad cooperativa que cumpla los
  requisitos del artículo. -/
  reinvierteEnOtraCooperativa : Bool := false
  /-- [Cataluña 612-12.3] Los estatutos de la cooperativa prevén la transmisión de la aportación al
  capital social. -/
  transmisionPrevistaEnLosEstatutos : Bool := false
  deriving Repr, DecidableEq

/-! ## Requisitos de los apartados 2.1, 2.2 y 2.3 -/

/-- [Cataluña 612-12.2.1] ¿Es el contribuyente socio de uno de los tipos de la Ley 12/2015 y no es socio
temporal? La letra a) excluye expresamente al socio temporal. -/
def DatosCooperativas.esSocioAdmisible (d : DatosCooperativas) : Bool :=
  match d.tipoSocio with
  | .deTipoPrevisto => true
  | .temporal => false
  | .deTipoNoPrevisto => false

/-- [Cataluña 612-12.2.1] ¿El total de voto de la persona socia respeta el límite del 25 % del total de
los votos sociales? El límite admite el valor exacto y solo excluye el que lo excede. -/
def DatosCooperativas.votoDentroDelLimite (d : DatosCooperativas)
    (p : ParametrosCooperativas := {}) : Bool :=
  decide (d.votoPB ≤ p.votoMaximoPB)

/-- [Cataluña 612-12.2.2] ¿Es la cooperativa agraria o de vivienda, está inscrita en el Registro de
cooperativas de la Generalitat, cumple las prescripciones de la Ley 12/2015 y no es una cooperativa de
vivienda para uso turístico o de corta duración? -/
def DatosCooperativas.cooperativaAdmisible (d : DatosCooperativas) : Bool :=
  match d.clase with
  | .otra => false
  | .agraria => d.inscritaEnElRegistroDeLaGeneralitat && d.cumplePrescripcionesLey12
  | .vivienda =>
    d.inscritaEnElRegistroDeLaGeneralitat && d.cumplePrescripcionesLey12 &&
      !d.viviendaParaUsoTuristicoOCortaDuracion

/-- [Cataluña 612-12.2.1] [Cataluña 612-12.2.2] [Cataluña 612-12.2.3] ¿Cumple el contribuyente y la
cooperativa los requisitos y condiciones de los que depende la aplicación de la deducción: tipo de socio,
voto, clase e inscripción de la cooperativa y certificación? -/
def DatosCooperativas.cumpleRequisitosDeLaAportacion (d : DatosCooperativas)
    (p : ParametrosCooperativas := {}) : Bool :=
  d.esSocioAdmisible && d.votoDentroDelLimite p && d.cooperativaAdmisible &&
    d.certificacionDeLaCooperativa

/-- [Cataluña 612-12.2.1] [Cataluña 612-12.2.2] [Cataluña 612-12.2.3] Predicado de los requisitos de los
que depende la aplicación de la deducción. -/
def CumpleRequisitos (d : DatosCooperativas) (p : ParametrosCooperativas := {}) : Prop :=
  d.cumpleRequisitosDeLaAportacion p = true

/-- Los requisitos son decidibles: son conjunciones de datos finitos y comparaciones en céntimos y en
puntos básicos. -/
instance instDecidableCumpleRequisitos (d : DatosCooperativas) (p : ParametrosCooperativas) :
    Decidable (CumpleRequisitos d p) := by
  unfold CumpleRequisitos
  infer_instance

/-! ## Cuantía de la deducción -/

/-- [Cataluña 612-12.1] [Cataluña 612-12.2.3] Deducción que genera la aportación del ejercicio: el 20 % de
las aportaciones de capital, obligatorias y voluntarias, invertidas y efectivamente desembolsadas, con el
límite de 3.000 € por ejercicio. Es cero si no se cumplen los requisitos de los apartados 2.1, 2.2 y 2.3.
El mantenimiento del apartado 2.4 no se exige aquí, porque solo se puede comprobar después: su
incumplimiento produce la regularización del apartado 3 sobre la deducción ya practicada. -/
def deduccionGenerada (d : DatosCooperativas) (p : ParametrosCooperativas := {}) : Centimos :=
  if d.cumpleRequisitosDeLaAportacion p then
    minCentimos (aplicarPB d.aportacionDesembolsada p.porcentajePB) p.topePorEjercicio
  else 0

/-! ## Aplicación a la cuota y deducción pendiente -/

/-- [Cataluña 612-12.1] Resultado de llevar la deducción a la cuota íntegra autonómica: lo aplicado en el
ejercicio y lo que queda pendiente para ejercicios futuros. -/
structure Aplicacion where
  /-- [Cataluña 612-12.1] Importe aplicado en la cuota del ejercicio. -/
  aplicado : Centimos := 0
  /-- [Cataluña 612-12.1] Importe que queda pendiente para ejercicios futuros. -/
  pendiente : Centimos := 0
  deriving Repr, DecidableEq

/-- [Cataluña 612-12.1] Aplicación a la cuota: se aplica el importe generado en el ejercicio junto con el
que venía pendiente, hasta donde llega la cuota disponible, y el resto —la insuficiencia de cuota— queda
pendiente para ejercicios futuros. -/
def aplicarACuota (generado pendientePrevio cuotaDisponible : Centimos) : Aplicacion :=
  let disponible := generado + pendientePrevio
  let aplicado := minCentimos disponible cuotaDisponible
  { aplicado := aplicado, pendiente := disponible - aplicado }

/-- [Cataluña 612-12.1] Lo que se aplica en el ejercicio nunca supera la cuota disponible: la insuficiencia
de cuota no se convierte en cuota negativa. -/
theorem aplicado_le_cuota (generado pendientePrevio cuotaDisponible : Centimos) :
    (aplicarACuota generado pendientePrevio cuotaDisponible).aplicado ≤ cuotaDisponible := by
  unfold aplicarACuota
  exact minCentimos_le_der _ _

/-- [Cataluña 612-12.1] Nada se pierde por la insuficiencia de cuota: lo aplicado más lo pendiente es todo
lo generado, incluido lo que ya venía pendiente de ejercicios anteriores. -/
theorem aplicadoMasPendiente (generado pendientePrevio cuotaDisponible : Centimos) :
    (aplicarACuota generado pendientePrevio cuotaDisponible).aplicado +
        (aplicarACuota generado pendientePrevio cuotaDisponible).pendiente =
      generado + pendientePrevio := by
  unfold aplicarACuota
  exact Nat.add_sub_of_le (minCentimos_le_izq _ _)

/-! ## Mantenimiento, pérdida del beneficio y regularización -/

/-- [Cataluña 612-12.3] ¿Concurre alguna de las dos excepciones con las que el precepto evita la pérdida
del beneficio fiscal? Se reciben la salida de la aportación, si se reinvierte en otra cooperativa y si la
transmisión al capital social está prevista en los estatutos. -/
def eximeLaSalida (salida : Salida) (reinvierteEnOtraCooperativa transmisionPrevistaEnLosEstatutos :
    Bool) (c : Criterios := {}) : Bool :=
  match salida with
  | .baja => reinvierteEnOtraCooperativa
  | .transmisionAlCapitalSocial =>
    transmisionPrevistaEnLosEstatutos || c.eximeLaTransmisionAunqueLosEstatutosNoLaPrevean
  | .seMantiene => false
  | .perdida => false

/-- [Cataluña 612-12.3] ¿Concurre alguna de las dos excepciones en los datos del contribuyente? -/
def DatosCooperativas.excepcionALaPerdida (d : DatosCooperativas) (c : Criterios := {}) : Bool :=
  eximeLaSalida d.salida d.reinvierteEnOtraCooperativa d.transmisionPrevistaEnLosEstatutos c

/-- [Cataluña 612-12.2.4] ¿Deja de mantenerse la aportación dentro del plazo de los cinco años? -/
def DatosCooperativas.dejaDeMantenerLaAportacion (d : DatosCooperativas) : Bool :=
  match d.salida with
  | .seMantiene => false
  | .baja => true
  | .transmisionAlCapitalSocial => true
  | .perdida => true

/-- [Cataluña 612-12.2.4] ¿Está abierto el plazo de los cinco años desde la fecha de la aportación? -/
def DatosCooperativas.dentroDelPlazo (d : DatosCooperativas) (p : ParametrosCooperativas := {}) :
    Bool :=
  decide (d.aniosTranscurridos < p.aniosDeMantenimiento)

/-- [Cataluña 612-12.2.4] [Cataluña 612-12.3] ¿Incumple el contribuyente los requisitos del apartado 2
dentro del plazo de los cinco años: deja de mantener la aportación sin que concurra una de las dos
excepciones del apartado 3, o deja de cumplir los requisitos de los apartados 2.1 y 2.2? Las excepciones
alcanzan a la salida de la aportación; el incumplimiento de los requisitos solo queda exceptuado con
`eximeTambienElIncumplimientoDeLosRequisitos`. -/
def DatosCooperativas.hayIncumplimientoEnElPlazo (d : DatosCooperativas) (c : Criterios := {})
    (p : ParametrosCooperativas := {}) : Bool :=
  d.dentroDelPlazo p &&
    ((d.dejaDeMantenerLaAportacion && !d.excepcionALaPerdida c) ||
      (d.incumpleLosRequisitosDuranteElPlazo &&
        !(c.eximeTambienElIncumplimientoDeLosRequisitos && d.excepcionALaPerdida c)))

/-- [Cataluña 612-12.3] Predicado del incumplimiento dentro del plazo de los cinco años. -/
def IncumplimientoEnElPlazo (d : DatosCooperativas) (c : Criterios := {})
    (p : ParametrosCooperativas := {}) : Prop :=
  d.hayIncumplimientoEnElPlazo c p = true

/-- El incumplimiento es decidible: es una conjunción de datos finitos. -/
instance instDecidableIncumplimientoEnElPlazo (d : DatosCooperativas) (c : Criterios)
    (p : ParametrosCooperativas) : Decidable (IncumplimientoEnElPlazo d c p) := by
  unfold IncumplimientoEnElPlazo
  infer_instance

/-- [Cataluña 612-12.3] La parte del impuesto que se ha dejado de pagar por la deducción practicada, más
los intereses de demora que correspondan. La ley no cifra los intereses: se reciben como dato. -/
def regularizacion (deduccionPracticada interesesDeDemora : Centimos) : Centimos :=
  deduccionPracticada + interesesDeDemora

/-- [Cataluña 612-12.3] Importe que hay que incluir en la declaración del ejercicio en que se produce el
incumplimiento: cero si no lo hay y, si lo hay, la deducción practicada por la aportación más los
intereses de demora. -/
def importeARegularizar (d : DatosCooperativas) (c : Criterios := {})
    (p : ParametrosCooperativas := {}) (interesesDeDemora : Centimos := 0) : Centimos :=
  if d.hayIncumplimientoEnElPlazo c p then
    regularizacion (deduccionGenerada d p) interesesDeDemora
  else 0

/-- [Cataluña 612-12.3] La baja con reinversión en otra cooperativa que cumpla los requisitos exime de la
pérdida del beneficio: el precepto no le añade condiciones. -/
theorem laBajaConReinversionExime (c : Criterios) (prevista : Bool) :
    eximeLaSalida .baja true prevista c = true := rfl

/-- [Cataluña 612-12.3] La baja sin reinversión no exime: no hay aportación que se mantenga en otra
cooperativa. -/
theorem laBajaSinReinversionNoExime (c : Criterios) (prevista : Bool) :
    eximeLaSalida .baja false prevista c = false := rfl

/-- [Cataluña 612-12.3] La transmisión de la aportación al capital social prevista en los estatutos exime,
sin necesidad de reinversión. -/
theorem laTransmisionPrevistaExime (c : Criterios) (reinvierte : Bool) :
    eximeLaSalida .transmisionAlCapitalSocial reinvierte true c = true := rfl

/-- [Cataluña 612-12.3] La pérdida de la aportación por una causa distinta de la baja y de la transmisión
estatutaria no exime: ni hay reinversión ni hay transmisión que la cubran. -/
theorem laPerdidaNoExceptuadaNoExime (c : Criterios) (reinvierte prevista : Bool) :
    eximeLaSalida .perdida reinvierte prevista c = false := rfl

/-- [Cataluña 612-12.3] La baja dentro del plazo con reinversión en otra cooperativa que cumpla los
requisitos no es incumplimiento: no hay pérdida del beneficio ni regularización, aunque la aportación no
llegue a los cinco años. -/
theorem laBajaConReinversionNoEsIncumplimiento (d : DatosCooperativas) (c : Criterios)
    (p : ParametrosCooperativas) (hbaja : d.salida = Salida.baja)
    (hreinvierte : d.reinvierteEnOtraCooperativa = true)
    (hrequisitos : d.incumpleLosRequisitosDuranteElPlazo = false)
    (hdentro : d.dentroDelPlazo p = true) : d.hayIncumplimientoEnElPlazo c p = false := by
  unfold DatosCooperativas.hayIncumplimientoEnElPlazo DatosCooperativas.excepcionALaPerdida
    DatosCooperativas.dejaDeMantenerLaAportacion
  rw [hdentro, hrequisitos, hbaja, hreinvierte]
  rfl

/-- [Cataluña 612-12.3] La transmisión de la aportación al capital social prevista en los estatutos
conserva el beneficio dentro del plazo: no hay regularización. -/
theorem laTransmisionPrevistaNoEsIncumplimiento (d : DatosCooperativas) (c : Criterios)
    (p : ParametrosCooperativas) (htransmite : d.salida = Salida.transmisionAlCapitalSocial)
    (hprevista : d.transmisionPrevistaEnLosEstatutos = true)
    (hrequisitos : d.incumpleLosRequisitosDuranteElPlazo = false)
    (hdentro : d.dentroDelPlazo p = true) : d.hayIncumplimientoEnElPlazo c p = false := by
  unfold DatosCooperativas.hayIncumplimientoEnElPlazo DatosCooperativas.excepcionALaPerdida
    DatosCooperativas.dejaDeMantenerLaAportacion
  rw [hdentro, hrequisitos, htransmite, hprevista]
  rfl

/-- [Cataluña 612-12.3] La baja dentro del plazo sin reinversión es incumplimiento aunque no falle nada
más: el precepto solo exceptúa la baja que reinvierte la aportación. -/
theorem laBajaSinReinversionEsIncumplimiento (d : DatosCooperativas) (c : Criterios)
    (p : ParametrosCooperativas) (hbaja : d.salida = Salida.baja)
    (hnoReinvierte : d.reinvierteEnOtraCooperativa = false)
    (hdentro : d.dentroDelPlazo p = true) : d.hayIncumplimientoEnElPlazo c p = true := by
  unfold DatosCooperativas.hayIncumplimientoEnElPlazo DatosCooperativas.excepcionALaPerdida
    DatosCooperativas.dejaDeMantenerLaAportacion
  rw [hdentro, hbaja, hnoReinvierte]
  rfl

/-- [Cataluña 612-12.3] Si no hay incumplimiento no hay nada que regularizar: la declaración del ejercicio
no incorpora ni la deducción ni los intereses. -/
theorem sinIncumplimientoNoHayRegularizacion (d : DatosCooperativas) (c : Criterios)
    (p : ParametrosCooperativas) (interesesDeDemora : Centimos)
    (h : d.hayIncumplimientoEnElPlazo c p = false) :
    importeARegularizar d c p interesesDeDemora = 0 := by
  unfold importeARegularizar
  rw [ite_eq_right (by simp [h])]

/-- [Cataluña 612-12.3] Los intereses de demora se suman a la deducción practicada y no la minoran. -/
theorem losInteresesSeSuman (deduccionPracticada interesesDeDemora : Centimos) :
    deduccionPracticada ≤ regularizacion deduccionPracticada interesesDeDemora := by
  unfold regularizacion
  exact Nat.le_add_right _ _

/-- [Cataluña 612-12.3] Con incumplimiento, la regularización nunca es inferior a la deducción que se
practicó: el texto manda devolver la parte del impuesto dejada de pagar y los intereses se añaden. -/
theorem laDeduccionPracticadaNoSuperaLaRegularizacion (d : DatosCooperativas) (c : Criterios)
    (p : ParametrosCooperativas) (interesesDeDemora : Centimos)
    (h : d.hayIncumplimientoEnElPlazo c p = true) :
    deduccionGenerada d p ≤ importeARegularizar d c p interesesDeDemora := by
  unfold importeARegularizar regularizacion
  rw [ite_eq_left h]
  exact Nat.le_add_right _ _

/-! ## Comprobaciones -/

/-- [Cataluña 612-12.1] Una aportación de 10.000 € da el 20 %, 2.000 €, por debajo del límite. -/
example : deduccionGenerada { aportacionDesembolsada := euros 10000 } = euros 2000 := by decide

/-- [Cataluña 612-12.1] Una aportación de 15.000 € da justo el 20 %, 3.000 €, que es el límite. -/
example : deduccionGenerada { aportacionDesembolsada := euros 15000 } = euros 3000 := by decide

/-- [Cataluña 612-12.1] Una aportación de 20.000 € daría 4.000 €, y el límite por ejercicio la deja en
3.000 €. -/
example : deduccionGenerada { aportacionDesembolsada := euros 20000 } = euros 3000 := by decide

/-- [Cataluña 612-12] Una aportación de 500 € da 100 €, sin llegar al límite. -/
example : deduccionGenerada { aportacionDesembolsada := euros 500 } = euros 100 := by decide

/-- [Cataluña 612-12.2.1] El voto del 25 % exacto está dentro del límite y deduce; el del 25,01 % lo
excede y no deduce. -/
example : CumpleRequisitos ({ votoPB := 2500 } : DatosCooperativas) := by decide
example : ¬CumpleRequisitos ({ votoPB := 2501 } : DatosCooperativas) := by decide
example : deduccionGenerada { aportacionDesembolsada := euros 10000, votoPB := 2500 } = euros 2000 := by
  decide
example : deduccionGenerada { aportacionDesembolsada := euros 10000, votoPB := 2501 } = 0 := by decide

/-- [Cataluña 612-12.2.1] El socio temporal queda excluido de la deducción, aunque sea socio de un tipo de
la Ley 12/2015 y tenga el 0 % del voto. -/
example :
    deduccionGenerada { aportacionDesembolsada := euros 10000, tipoSocio := .temporal } = 0 := by
  decide

/-- [Cataluña 612-12.2.1] El socio de un tipo que la Ley 12/2015 no prevé tampoco deduce. -/
example :
    deduccionGenerada { aportacionDesembolsada := euros 10000, tipoSocio := .deTipoNoPrevisto } = 0 := by
  decide

/-- [Cataluña 612-12.2.2] La cooperativa de otra clase no da derecho a la deducción, y la agraria sí. -/
example : deduccionGenerada { aportacionDesembolsada := euros 10000, clase := .otra } = 0 := by decide
example : deduccionGenerada { aportacionDesembolsada := euros 10000, clase := .agraria } = euros 2000 := by
  decide

/-- [Cataluña 612-12.2.2] La cooperativa de vivienda deduce; la de vivienda para uso turístico o de corta
duración no. -/
example : deduccionGenerada { aportacionDesembolsada := euros 10000, clase := .vivienda } = euros 2000 := by
  decide
example :
    deduccionGenerada
        { aportacionDesembolsada := euros 10000, clase := .vivienda,
          viviendaParaUsoTuristicoOCortaDuracion := true } =
      0 := by decide

/-- [Cataluña 612-12.2.2] Sin inscripción en el Registro de cooperativas de la Generalitat o sin cumplir
la Ley 12/2015 no hay deducción. -/
example :
    deduccionGenerada
        { aportacionDesembolsada := euros 10000, inscritaEnElRegistroDeLaGeneralitat := false } =
      0 := by decide
example :
    deduccionGenerada
        { aportacionDesembolsada := euros 10000, cumplePrescripcionesLey12 := false } =
      0 := by decide

/-- [Cataluña 612-12.2.3] Sin la certificación de la cooperativa no hay deducción. -/
example :
    deduccionGenerada
        { aportacionDesembolsada := euros 10000, certificacionDeLaCooperativa := false } =
      0 := by decide

/-- [Cataluña 612-12.1] Con cuota suficiente se aplica toda la deducción y no queda pendiente nada. -/
example : (aplicarACuota (euros 2000) 0 (euros 5000)).aplicado = euros 2000 := by decide
example : (aplicarACuota (euros 2000) 0 (euros 5000)).pendiente = 0 := by decide

/-- [Cataluña 612-12.1] Si la cuota no llega, se aplica lo que cabe y el resto queda pendiente para
ejercicios futuros. -/
example : (aplicarACuota (euros 3000) 0 (euros 1000)).aplicado = euros 1000 := by decide
example : (aplicarACuota (euros 3000) 0 (euros 1000)).pendiente = euros 2000 := by decide

/-- [Cataluña 612-12.1] El pendiente de ejercicios anteriores se arrastra y se aplica con la deducción del
ejercicio. -/
example : (aplicarACuota (euros 1000) (euros 3000) (euros 2500)).aplicado = euros 2500 := by decide
example : (aplicarACuota (euros 1000) (euros 3000) (euros 2500)).pendiente = euros 1500 := by decide

/-- [Cataluña 612-12.3] La baja a los cuatro años con reinversión en otra cooperativa que cumpla los
requisitos conserva el beneficio: no hay nada que regularizar. -/
example :
    importeARegularizar
        { aportacionDesembolsada := euros 10000, aniosTranscurridos := 4, salida := .baja,
          reinvierteEnOtraCooperativa := true } =
      0 := by decide

/-- [Cataluña 612-12.3] La baja a los cuatro años sin reinversión hace perder el beneficio y obliga a
regularizar los 2.000 € deducidos por una aportación de 10.000 €. -/
example :
    importeARegularizar
        { aportacionDesembolsada := euros 10000, aniosTranscurridos := 4, salida := .baja } =
      euros 2000 := by decide

/-- [Cataluña 612-12.3] A la regularización se le suman los intereses de demora que correspondan. -/
example :
    importeARegularizar
        { aportacionDesembolsada := euros 10000, aniosTranscurridos := 4, salida := .baja } {}
        {} (euros 150) =
      euros 2150 := by decide

/-- [Cataluña 612-12.3] La transmisión de la aportación al capital social prevista en los estatutos
conserva el beneficio; sin previsión estatutaria, la regularización alcanza la deducción practicada. -/
example :
    importeARegularizar
        { aportacionDesembolsada := euros 10000, aniosTranscurridos := 4,
          salida := .transmisionAlCapitalSocial, transmisionPrevistaEnLosEstatutos := true } =
      0 := by decide
example :
    importeARegularizar
        { aportacionDesembolsada := euros 10000, aniosTranscurridos := 4,
          salida := .transmisionAlCapitalSocial } =
      euros 2000 := by decide

/-- [Cataluña 612-12.3] Con la lectura de que basta una transmisión de acuerdo con los estatutos, la
misma aportación que sin previsión estatutaria se regularizaba conserva el beneficio. -/
example :
    importeARegularizar
        { aportacionDesembolsada := euros 10000, aniosTranscurridos := 4,
          salida := .transmisionAlCapitalSocial }
        { eximeLaTransmisionAunqueLosEstatutosNoLaPrevean := true } =
      0 := by decide

/-- [Cataluña 612-12.3] Un reembolso de la aportación al margen de los estatutos, dentro del plazo, no
está exceptuado: se regulariza la deducción practicada. -/
example :
    importeARegularizar
        { aportacionDesembolsada := euros 10000, aniosTranscurridos := 4, salida := .perdida } =
      euros 2000 := by decide

/-- [Cataluña 612-12.2.4] Pasados los cinco años el mantenimiento ya no se exige: la baja en el sexto año
no obliga a regularizar. -/
example :
    importeARegularizar
        { aportacionDesembolsada := euros 10000, aniosTranscurridos := 5, salida := .baja } =
      0 := by decide

/-- [Cataluña 612-12.2.4] [Cataluña 612-12.3] Dejar de cumplir los requisitos de los apartados 2.1 y 2.2
dentro del plazo —aquí, superar el 25 % del voto— también hace perder el beneficio. -/
example :
    importeARegularizar
        { aportacionDesembolsada := euros 10000, aniosTranscurridos := 2,
          incumpleLosRequisitosDuranteElPlazo := true } =
      euros 2000 := by decide

/-- [Cataluña 612-12.3] El incumplimiento de los requisitos de los apartados 2.1 y 2.2 no lo borra una baja
con reinversión posterior: se regulariza en la declaración del ejercicio del incumplimiento, y solo la
lectura contraria lo exceptúa. -/
example :
    importeARegularizar
        { aportacionDesembolsada := euros 10000, aniosTranscurridos := 2,
          incumpleLosRequisitosDuranteElPlazo := true, salida := .baja,
          reinvierteEnOtraCooperativa := true } =
      euros 2000 := by decide
example :
    importeARegularizar
        { aportacionDesembolsada := euros 10000, aniosTranscurridos := 2,
          incumpleLosRequisitosDuranteElPlazo := true, salida := .baja,
          reinvierteEnOtraCooperativa := true }
        { eximeTambienElIncumplimientoDeLosRequisitos := true } =
      0 := by decide

/-- [Cataluña 612-12.3] La salida exceptuada y la que no lo es, cada una con su comprobación. -/
example : eximeLaSalida .baja true false {} = true := rfl
example : eximeLaSalida .baja false true {} = false := rfl
example : eximeLaSalida .transmisionAlCapitalSocial false true {} = true := rfl
example : eximeLaSalida .transmisionAlCapitalSocial false false {} = false := rfl
example : eximeLaSalida .perdida true true {} = false := rfl

/-- [Cataluña 612-12.2.4] [Cataluña 612-12.3] El incumplimiento es decidible: se comprueba con `decide` en
los dos sentidos. -/
example : IncumplimientoEnElPlazo
    { aniosTranscurridos := 4, salida := .baja } {} {} := by decide
example : ¬IncumplimientoEnElPlazo
    { aniosTranscurridos := 4, salida := .baja, reinvierteEnOtraCooperativa := true } {} {} := by decide

/-! ## Teoremas -/

/-- [Cataluña 612-12.1] La deducción nunca supera el límite de 3.000 € por ejercicio, sea cual sea la
aportación desembolsada. -/
theorem laDeduccionNoSuperaElLimite (d : DatosCooperativas) (p : ParametrosCooperativas)
    (h : p.topePorEjercicio = euros 3000) : deduccionGenerada d p ≤ euros 3000 := by
  rw [← h]
  unfold deduccionGenerada
  split
  · exact minCentimos_le_der _ _
  · exact Nat.zero_le _

/-- [Cataluña 612-12.1] La deducción tampoco supera el 20 % de las aportaciones: el límite de 3.000 € solo
puede reducirla, nunca elevarla por encima del porcentaje. -/
theorem laDeduccionNoSuperaElVeinte (d : DatosCooperativas) (p : ParametrosCooperativas)
    (h : p.porcentajePB ≤ 2000) :
    deduccionGenerada d p ≤ aplicarPB d.aportacionDesembolsada 2000 := by
  unfold deduccionGenerada
  split
  · exact Nat.le_trans (minCentimos_le_izq _ _) (aplicarPB_mono d.aportacionDesembolsada h)
  · exact Nat.zero_le _

/-- [Cataluña 612-12.1] Los dos límites se aplican a la vez: 20.000 € de aportación no dan 4.000 € de
deducción sino 3.000 €, y 10.000 € dan 2.000 €. -/
theorem los_dos_limites_a_la_vez :
    deduccionGenerada { aportacionDesembolsada := euros 20000 } = euros 3000 ∧
      deduccionGenerada { aportacionDesembolsada := euros 10000 } = euros 2000 := by decide

/-- [Cataluña 612-12.2.1] [Cataluña 612-12.2.2] [Cataluña 612-12.2.3] Sin los requisitos del apartado 2 no
hay deducción, por mucha aportación que se desembolse. -/
theorem laDeduccionEsCeroSinRequisitos (d : DatosCooperativas) (p : ParametrosCooperativas)
    (h : d.cumpleRequisitosDeLaAportacion p = false) : deduccionGenerada d p = 0 := by
  unfold deduccionGenerada
  rw [ite_eq_right (by simp [h])]

/-- [Cataluña 612-12.2.1] El límite del 25 % del voto se comprueba sin margen: el 25 % exacto deduce y un
punto básico más —el 25,01 %— no. -/
theorem el_voto_del_veinticinco_por_ciento_justo_deduce :
    CumpleRequisitos ({ votoPB := 2500 } : DatosCooperativas) ∧
      deduccionGenerada { aportacionDesembolsada := euros 10000, votoPB := 2501 } = 0 := by decide

end LeyEspanola.Territorial.DeduccionesIRPFCatalunaCooperativas

/-!
## Propuestas para el núcleo

`Aplicacion`, `aplicarACuota`, `aplicado_le_cuota` y `aplicadoMasPendiente` (art. 612-12.1) son el
vocabulario de cualquier deducción «susceptible de ser aplicada en ejercicios futuros en caso de
insuficiencia de cuota»: lo usan las deducciones autonómicas que el contribuyente no puede agotar en un
ejercicio y también las estatales con diferimiento. Si otro título lo necesita, debería vivir en
`LeyEspanola/IRPF/Deducciones.lean` —o en un `Nucleo/Deducciones.lean`— junto a `aplicarPB` y
`minCentimos`, y no duplicarse en cada módulo territorial.
-/
