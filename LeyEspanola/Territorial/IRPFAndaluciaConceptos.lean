import LeyEspanola.IRPF.Tipos
import LeyEspanola.IRPF.Deducciones

/-!
# Andalucía: concepto autonómico de vivienda habitual y su remisión estatal (arts. 2 y DA 1.ª)

Ley 5/2021, de 20 de octubre, de Tributos Cedidos de la Comunidad Autónoma de Andalucía
(`BOE-A-2021-17915`), **art. 2** y **disposición adicional primera**. Se formaliza el texto consolidado
de la API de legislación consolidada del BOE —bloques `a2` y `da`—, en la única versión que devuelve el
servicio para cada bloque, con fecha de vigencia 1 de enero de 2022.

El art. 2 no crea un concepto propio: declara que, a efectos de la ley andaluza, el concepto de
vivienda habitual **es el de la normativa estatal del IRPF vigente a 31 de diciembre de 2012**, y lo
reproduce en tres apartados —residencia continuada de tres años con sus dos excepciones, ocupación
efectiva dentro del plazo de doce meses con sus dos letras, y asimilación de anexos y de hasta dos
plazas de garaje—. La disposición adicional primera cierra el sistema: dice a qué preceptos estatales
remite cada extremo y **congela su redacción a esa fecha**, de modo que el concepto andaluz y la base de
9.040 € de las deducciones por inversión en vivienda habitual no se mueven con las reformas estatales
posteriores.

Citas que se abrevian:

* [Andalucía 2] Ley 5/2021 (`BOE-A-2021-17915`), art. 2, «Concepto de vivienda habitual»;
  [Andalucía 2.N] es su apartado N y [Andalucía 2.N.x)] su letra x.
* [Andalucía DA1] Ley 5/2021, disposición adicional primera, «Cita de la normativa estatal del impuesto
  sobre la renta de las personas físicas reguladora del concepto de vivienda habitual, bases máximas de
  inversiones deducibles y concepto de adquisición y rehabilitación de vivienda, en vigor a 31 de
  diciembre de 2012»; [Andalucía DA1.N] es su apartado N.
* [RIRPF] Real Decreto 439/2007, de 30 de marzo, por el que se aprueba el Reglamento del Impuesto sobre
  la Renta de las Personas Físicas (`BOE-A-2007-6820`), en la redacción en vigor a 31 de diciembre de
  2012, que es a la que remite [Andalucía DA1].
* [LIRPF DT18.2] Ley 35/2006, de 28 de noviembre, del IRPF (`BOE-A-2006-20764`), disposición transitoria
  decimoctava, apartado 2, que remite a los arts. 67.1, 68.1, 70.1, 77.1 y 78 en su redacción en vigor a
  31 de diciembre de 2012, donde está la base máxima de 9.040 €.

Formalizado:

* el **plazo de doce meses** ([Andalucía 2.2]) en `Plazo`, la constante `doceMeses` y la comparación
  `Plazo.noSupera`, que mide el tiempo transcurrido hasta la ocupación desde la adquisición o la
  terminación de las obras;
* la **residencia continuada de tres años** de [Andalucía 2.1] en `ViviendaHabitual.cumpleElApartadoUno`,
  con la exigencia de que el inmueble sea una edificación y con las dos excepciones —fallecimiento y
  circunstancias que necesariamente exijan el cambio de domicilio, enumeradas en `Circunstancia` y con
  la exigencia de justificación para las analógicas— en
  `ViviendaHabitual.tieneLaExcepcionDelApartadoUno`;
* la **ocupación efectiva y permanente** de [Andalucía 2.2] en `ViviendaHabitual.cumpleElApartadoDos`,
  con el plazo máximo de doce meses en `ViviendaHabitual.cumpleElPlazoDeDoceMeses`, la excepción de la
  letra a) en `ViviendaHabitual.tieneLaExcepcionDeLaLetraA` y el reanclaje del cómputo desde el cese de
  la letra b) en `ViviendaHabitual.plazoComputable`;
* el **concepto conjunto** de [Andalucía 2] en `ViviendaHabitual.esViviendaHabitual`, su predicado
  `ViviendaHabitual.EsViviendaHabitual` y la instancia `Decidable`;
* la **asimilación de anexos** de [Andalucía 2.3.a)] en `Anexo.esViviendaHabitual` —solo si se adquieren
  conjuntamente con la vivienda, con las clases de ejemplo del precepto en `ClaseDeAnexo`— y la de
  **plazas de garaje** de [Andalucía 2.3.b)] en `PlazasDeGaraje.queComputan`: adquiridas conjuntamente
  con la vivienda y con el máximo de dos;
* la **remisión estatal congelada** de [Andalucía DA1] en `PreceptoEstatal`,
  `estaEnLaRemisionDelReglamento` —lista cerrada de preceptos, con el art. 54.4 del RIRPF fuera—,
  `fechaDeReferencia` y `estaEnLaRemision`, y la asimilación de la construcción y la ampliación a la
  adquisición de [Andalucía DA1.2] en `FormaDeAccesoALaVivienda.seAsimilaALaAdquisicion`;
* la **base y el límite máximo** de las deducciones autonómicas por inversión en vivienda habitual
  protegida y por personas jóvenes de [Andalucía DA1.3] en `baseDeLaDeduccion` y
  `limiteMaximoDeLaDeduccion`, que reutilizan `ParametrosVivienda2012` y `baseInversionVivienda` de la
  DT 18.ª de la LIRPF ya formalizada en `LeyEspanola.IRPF.Deducciones`: 9.040 € anuales.

Simplificaciones:

* El concepto se modela con los tres apartados del art. 2 y no con el texto completo del RIRPF al que
  remite [Andalucía DA1.1]: no se reproducen los supuestos del art. 54.4 (transmisión de la vivienda
  habitual a efectos de exención) ni el art. 54.3 (hasta cuándo se practica la deducción cuando se da la
  excepción), que el art. 2 andaluz no recoge.
  Caso: quien transmite su vivienda en 2025 y quiere aplicar la exención por reinversión no encuentra en
  este módulo la regla de los dos años del art. 54.4; el art. 2 andaluz tampoco la incorpora.
  Fuente: [Andalucía 2], [Andalucía DA1.1] y arts. 54.3 y 54.4 del RIRPF (`BOE-A-2007-6820`).
* Los años de residencia y los meses de ocupación se reciben **ya contados** en los campos
  `aniosDeResidenciaContinuada` y `plazoDeOcupacion`; el modelo no lleva calendario ni comprueba las
  fechas de adquisición, de terminación de las obras o de cese.
  Caso: quien ocupó la vivienda el 15 de enero de 2024 una vivienda comprada el 15 de enero de 2023
  declara `plazoDeOcupacion := { meses := 12, dias := 0 }`; el modelo no distingue ese caso del de quien
  la ocupó el 14 de enero de 2024.
  Fuente: [Andalucía 2.2], que cuenta el plazo «a partir de la fecha de adquisición o de terminación de
  las obras».
* `laLetraADispensaLaOcupacionEfectiva` deja fuera del cómputo el requisito de ocupación cuando se invoca
  la letra a); por defecto se exige la ocupación efectiva aunque se invoque la excepción.
  Caso: el contribuyente que compra la vivienda, no llega a ocuparla y fallece a los seis meses no tiene
  vivienda habitual con el valor por defecto, y sí la tendría con `true`.
  Fuente: [Andalucía 2.2.a)] y art. 54.3 del RIRPF (`BOE-A-2007-6820`).

Interpretaciones:

* [Andalucía 2.2] cuenta los doce meses «a partir de la fecha de adquisición o de terminación de las
  obras»: son el **plazo máximo** del que dispone el contribuyente para ocupar la vivienda, no una
  duración mínima de la ocupación. No se modela la lectura contraria —doce meses de ocupación— porque el
  precepto no la admite: una duración de ocupación no puede contarse desde una fecha anterior a la
  ocupación, y el art. 55.3 del RIRPF al que remite [Andalucía DA1] confirma que ese plazo «comenzará a
  contarse a partir de la entrega».
  Caso: quien compra la vivienda el 1 de enero de 2023 y la ocupa el 30 de diciembre de 2023 —once meses
  y veintinueve días después— sí tiene vivienda habitual por este concepto, y quien la ocupa el 15 de
  enero de 2024, pasado el plazo, no la tiene aunque la habite de manera efectiva y permanente.
  Fuente: [Andalucía 2.2] y arts. 54.2 y 55.3 del RIRPF (`BOE-A-2007-6820`) en la redacción en vigor a 31
  de diciembre de 2012.
* [Andalucía 2.1] exige que sea «la edificación» la que constituya la residencia, y [Andalucía 2.3]
  asimila aparte los anexos y las plazas de garaje; por eso `esUnaEdificacion` es un requisito y la
  asimilación no convierte en vivienda habitual un trastero o un garaje sueltos.
  Caso: quien reside en una plaza de garaje adquirida sola no tiene vivienda habitual por el art. 2,
  aunque la habite de manera efectiva y permanente durante más de tres años.
  Fuente: [Andalucía 2.1], [Andalucía 2.3] y el art. 55.2.c) del RIRPF (`BOE-A-2007-6820`), que asimila
  las plazas de garaje «adquiridas con éstas, con el máximo de dos».
* [Andalucía 2.1] enumera las circunstancias con «tales como» y cierra con «u otras análogas
  justificadas»: la lista es abierta y la justificación se exige solo a las analógicas, no a las cinco
  que el precepto nombra.
  Caso: un traslado laboral antes de los tres años hace habitual la vivienda sin más prueba, y una
  circunstancia no enumerada —por ejemplo, cuidar de un familiar— solo la hace habitual si
  `analogaJustificada` es `true`.
  Fuente: [Andalucía 2.1] y el art. 54.1 del RIRPF (`BOE-A-2007-6820`), con la misma enumeración y la
  misma cláusula final.

Laguna: [Andalucía 2.1] y [Andalucía 2.2.a)] no dicen quién aprecia la analogía de la circunstancia ni
qué prueba exige su justificación, y el módulo la recibe como dato (`analogaJustificada`) sin calificarla.
Caso: dos contribuyentes con la misma circunstancia no enumerada obtienen resultados distintos según
quien rellene el campo, y el precepto no da criterio para decidirlo.

No formalizado:

* [Andalucía 2] no formalizado en su encabezado: la declaración de que el concepto «es el fijado por la
  normativa estatal vigente a 31 de diciembre de 2012» es la remisión que se formaliza en
  `fechaDeReferencia` y `estaEnLaRemision`, no una regla independiente.
-/

namespace LeyEspanola.Territorial.IRPFAndaluciaConceptos

open LeyEspanola.IRPF
open LeyEspanola.IRPF.Deducciones (ParametrosVivienda2012 InversionViviendaHabitual
  baseInversionVivienda)

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [Andalucía 2.2.a)] La letra a) dice que la vivienda «no pierde el carácter de habitual» por
  fallecimiento del contribuyente o por circunstancias que necesariamente impidan la ocupación: ¿esa
  excepción dispensa también la ocupación efectiva (`true`) o solo el plazo de doce meses (`false`,
  adoptado)?
  Caso: quien compra la vivienda, no llega a ocuparla y fallece a los seis meses: con `true` la vivienda
  es habitual —la excepción sustituye a la ocupación— y con `false` no lo es, porque la excepción solo
  levanta el plazo y la ocupación efectiva se presume.
  Fuente: [Andalucía 2.2.a)] y el art. 54.3 del RIRPF (`BOE-A-2007-6820`), que practica la deducción
  «hasta el momento en que se den las circunstancias que necesariamente exijan el cambio de vivienda o
  impidan la ocupación de la misma», lo que presupone una vivienda que se estaba ocupando. -/
  laLetraADispensaLaOcupacionEfectiva : Bool := false
  deriving Repr, DecidableEq

/-! ## El plazo de doce meses ([Andalucía 2.2]) -/

/-- Un plazo en meses y días sueltos: la norma habla de meses y no fija el mes concreto, así que el
módulo no convierte a días con una longitud de mes inventada. -/
structure Plazo where
  /-- Meses completos del plazo. -/
  meses : Nat := 0
  /-- Días que no completan un mes. -/
  dias : Nat := 0
  deriving Repr, DecidableEq

/-- Los doce meses que fija [Andalucía 2.2] como plazo máximo contado desde la adquisición o la
terminación de las obras. -/
def doceMeses : Plazo := { meses := 12, dias := 0 }

/-- [Andalucía 2.2] ¿El plazo `p` transcurrido hasta la ocupación no supera el plazo `q`? Es la
comparación que pide el precepto —«un plazo no superior a doce meses»— y compara meses y, a igualdad,
días. -/
def Plazo.noSupera (p q : Plazo) : Bool :=
  p.meses < q.meses || (p.meses == q.meses && p.dias ≤ q.dias)

/-- Doce meses justos caben en el plazo: el precepto dice «no superior», de modo que el límite exacto
cumple. -/
theorem doceMeses_cumpleElPlazo : doceMeses.noSupera doceMeses = true := by decide

/-- Once meses y veintinueve días desde la adquisición hasta la ocupación caben en el plazo de doce
meses; un día más, o trece meses, ya no. -/
example : (Plazo.mk 11 29).noSupera doceMeses = true := by decide
example : (Plazo.mk 12 0).noSupera doceMeses = true := by decide
example : (Plazo.mk 12 1).noSupera doceMeses = false := by decide
example : (Plazo.mk 13 0).noSupera doceMeses = false := by decide

/-- [Andalucía 2.2] Un plazo que pasa de doce meses supera el que fija el precepto. -/
theorem Plazo.superaDeDoceMeses (p : Plazo) (h : 12 < p.meses) :
    p.noSupera doceMeses = false := by
  have hlt : ¬ p.meses < 12 := Nat.lt_asymm h
  have hne : p.meses ≠ 12 := Nat.ne_of_gt h
  simp [Plazo.noSupera, doceMeses, hlt, hne]

/-! ## Art. 2.1. Residencia continuada de tres años y sus dos excepciones -/

/-- [Andalucía 2.1] Circunstancias que, sin haber transcurrido los tres años de residencia, hacen que la
vivienda haya tenido el carácter de habitual. Las cinco primeras son las que enumera el precepto con
«tales como»; la última recoge su cláusula abierta, «u otras análogas justificadas». -/
inductive Circunstancia where
  /-- Celebración de matrimonio. -/
  | matrimonio
  /-- Separación matrimonial. -/
  | separacionMatrimonial
  /-- Traslado laboral. -/
  | trasladoLaboral
  /-- Obtención de primer empleo. -/
  | primerEmpleo
  /-- Cambio de empleo. -/
  | cambioDeEmpleo
  /-- Otras circunstancias análogas que necesariamente exijan el cambio de domicilio. -/
  | otraAnaloga
  deriving Repr, DecidableEq

/-- [Andalucía 2.1] [Andalucía 2.2.a)] ¿Concurre una de las circunstancias del apartado 1? Las cinco que
el precepto nombra hacen habitual la vivienda por sí solas; la de la cláusula abierta, solo si está
«justificada». La letra a) del apartado 2 invoca las mismas circunstancias «en los términos previstos en
el apartado 1».
Interpretación: la exigencia de justificación se aplica también a la circunstancia análoga que impide la
ocupación, porque [Andalucía 2.2.a)] remite al apartado 1, donde la cláusula abierta es la de las
«análogas justificadas».
Caso: quien compra la vivienda y no la ocupa por cuidar de un familiar solo invoca una circunstancia del
precepto con `analogaJustificada := true`; con `false` la excepción no concurre.
Fuente: [Andalucía 2.1] y [Andalucía 2.2.a)], y arts. 54.1 y 54.2.a) del RIRPF (`BOE-A-2007-6820`) en la
redacción en vigor a 31 de diciembre de 2012, que repiten la misma remisión interna. -/
def Circunstancia.concurre (c : Option Circunstancia) (justificada : Bool) : Bool :=
  match c with
  | none => false
  | some .otraAnaloga => justificada
  | some _ => true

/-- [Andalucía 2] Datos de la vivienda a efectos del concepto autonómico de vivienda habitual. Los
campos están agrupados por apartado en su docstring. -/
structure ViviendaHabitual where
  /-- [Andalucía 2.1] El inmueble es una edificación: el precepto dice «la edificación que constituya su
  residencia», y los anexos y garajes se asimilan aparte en el apartado 3. -/
  esUnaEdificacion : Bool := true
  /-- [Andalucía 2.1] Años de residencia continuada en la vivienda. Por defecto, ninguno. -/
  aniosDeResidenciaContinuada : Nat := 0
  /-- [Andalucía 2.1] [Andalucía 2.2.a)] Fallecimiento del contribuyente. -/
  fallecimientoDelContribuyente : Bool := false
  /-- [Andalucía 2.1] Circunstancia que necesariamente exige el cambio de domicilio antes de los tres
  años. -/
  circunstanciaQueExigeElCambioDeDomicilio : Option Circunstancia := none
  /-- [Andalucía 2.1] [Andalucía 2.2.a)] Cuando la circunstancia es `otraAnaloga`, que sea «justificada»
  como pide el precepto. No afecta a las cinco circunstancias que el texto enumera. -/
  analogaJustificada : Bool := true
  /-- [Andalucía 2.2] La vivienda es habitada de manera efectiva. -/
  ocupacionEfectiva : Bool := false
  /-- [Andalucía 2.2] La vivienda es habitada con carácter permanente. -/
  caracterPermanente : Bool := false
  /-- [Andalucía 2.2] Meses y días transcurridos desde la fecha de adquisición o de terminación de las
  obras hasta la ocupación efectiva de la vivienda: ese tiempo es el que el precepto limita a doce
  meses. En el supuesto de la letra b) el cómputo se reancla en la fecha del cese, que es lo que recoge
  `plazoDesdeElCese`. -/
  plazoDeOcupacion : Plazo := {}
  /-- [Andalucía 2.2.b)] Meses y días de ocupación efectiva computados desde la fecha del cese. -/
  plazoDesdeElCese : Plazo := {}
  /-- [Andalucía 2.2.b)] El contribuyente disfruta de vivienda habitual por razón de cargo o empleo. -/
  disfrutaViviendaHabitualPorCargoOEmpleo : Bool := false
  /-- [Andalucía 2.2.b)] La vivienda adquirida no es objeto de utilización. -/
  viviendaNoUtilizada : Bool := false
  /-- [Andalucía 2.2.a)] Circunstancia que necesariamente impide la ocupación de la vivienda, en los
  términos del apartado 1. -/
  circunstanciaQueImpideLaOcupacion : Option Circunstancia := none
  deriving Repr, DecidableEq

/-- [Andalucía 2.1] ¿Concurre alguna de las dos excepciones al plazo de tres años? La primera es el
fallecimiento del contribuyente; la segunda, una circunstancia que necesariamente exija el cambio de
domicilio, con la justificación que el precepto pide solo a las analógicas. -/
def ViviendaHabitual.tieneLaExcepcionDelApartadoUno (v : ViviendaHabitual) : Bool :=
  v.fallecimientoDelContribuyente ||
    Circunstancia.concurre v.circunstanciaQueExigeElCambioDeDomicilio v.analogaJustificada

/-- [Andalucía 2.1] ¿Constituye la vivienda la residencia del contribuyente durante un plazo continuado
de al menos tres años, o concurre una de las dos excepciones? -/
def ViviendaHabitual.cumpleElApartadoUno (v : ViviendaHabitual) : Bool :=
  v.esUnaEdificacion &&
    (decide (3 ≤ v.aniosDeResidenciaContinuada) || v.tieneLaExcepcionDelApartadoUno)

/-! ## Art. 2.2. Ocupación efectiva, plazo de doce meses y sus dos letras -/

/-- [Andalucía 2.2.b)] Plazo computable: el de la adquisición o terminación de las obras y, cuando el
contribuyente disfruta de vivienda habitual por razón de cargo o empleo y la adquirida no se utiliza, el
que se cuenta desde la fecha del cese. -/
def ViviendaHabitual.plazoComputable (v : ViviendaHabitual) : Plazo :=
  if v.disfrutaViviendaHabitualPorCargoOEmpleo && v.viviendaNoUtilizada then v.plazoDesdeElCese
  else v.plazoDeOcupacion

/-- [Andalucía 2.2.a)] ¿Concurre la excepción de la letra a): fallecimiento del contribuyente u otras
circunstancias que necesariamente impidan la ocupación de la vivienda en los términos del apartado 1? -/
def ViviendaHabitual.tieneLaExcepcionDeLaLetraA (v : ViviendaHabitual) : Bool :=
  v.fallecimientoDelContribuyente ||
    Circunstancia.concurre v.circunstanciaQueImpideLaOcupacion v.analogaJustificada

/-- [Andalucía 2.2] ¿Se cumple el plazo de doce meses? Se cumple por la excepción de la letra a) o porque
el tiempo transcurrido hasta la ocupación no supere los doce meses contados desde la adquisición o la
terminación de las obras. -/
def ViviendaHabitual.cumpleElPlazoDeDoceMeses (v : ViviendaHabitual) : Bool :=
  v.tieneLaExcepcionDeLaLetraA || v.plazoComputable.noSupera doceMeses

/-- [Andalucía 2.2] ¿Se cumple el apartado 2: habitada de manera efectiva y con carácter permanente,
dentro del plazo de doce meses o al amparo de la excepción de la letra a)? -/
def ViviendaHabitual.cumpleElApartadoDos (v : ViviendaHabitual) (c : Criterios := {}) : Bool :=
  (v.ocupacionEfectiva && v.caracterPermanente ||
      (c.laLetraADispensaLaOcupacionEfectiva && v.tieneLaExcepcionDeLaLetraA)) &&
    v.cumpleElPlazoDeDoceMeses

/-- [Andalucía 2] ¿Es vivienda habitual? Lo es la que cumple el apartado 1 —edificación residida tres
años continuados o una de sus dos excepciones— y el apartado 2 —ocupación efectiva y permanente en el
plazo de doce meses o la excepción de su letra a. -/
def ViviendaHabitual.esViviendaHabitual (v : ViviendaHabitual) (c : Criterios := {}) : Bool :=
  v.cumpleElApartadoUno && v.cumpleElApartadoDos c

/-- [Andalucía 2] Predicado de vivienda habitual, con la misma lectura que
`ViviendaHabitual.esViviendaHabitual`. -/
def ViviendaHabitual.EsViviendaHabitual (v : ViviendaHabitual) (c : Criterios := {}) : Prop :=
  v.esViviendaHabitual c = true

/-- La comprobación de la vivienda habitual es decidible: los datos son finitos y los predicados se
calculan con `Bool`. -/
instance ViviendaHabitual.instDecidableEsViviendaHabitual (v : ViviendaHabitual) (c : Criterios) :
    Decidable (v.EsViviendaHabitual c) :=
  inferInstanceAs (Decidable (v.esViviendaHabitual c = true))

/-- [Andalucía 2.2.b)] Si el contribuyente disfruta de vivienda habitual por razón de cargo o empleo y la
adquirida no se utiliza, el plazo se cuenta desde la fecha del cese. -/
theorem ViviendaHabitual.plazoComputable_porCargoOEmpleo (v : ViviendaHabitual)
    (hc : v.disfrutaViviendaHabitualPorCargoOEmpleo = true) (hu : v.viviendaNoUtilizada = true) :
    v.plazoComputable = v.plazoDesdeElCese := by
  simp [ViviendaHabitual.plazoComputable, hc, hu]

/-- [Andalucía 2.1] Una vivienda con tres años de residencia continuada cumple el apartado 1 sin necesidad
de invocar ninguna de sus dos excepciones. -/
theorem ViviendaHabitual.cumpleElApartadoUno_tresAnios (v : ViviendaHabitual)
    (he : v.esUnaEdificacion = true) (h : 3 ≤ v.aniosDeResidenciaContinuada) :
    v.cumpleElApartadoUno = true := by
  have h3 : decide (3 ≤ v.aniosDeResidenciaContinuada) = true := decide_eq_true h
  simp [ViviendaHabitual.cumpleElApartadoUno, he, h3]

/-- [Andalucía 2.1] Una circunstancia que necesariamente exige el cambio de domicilio antes de los tres
años también hace habitual la vivienda. -/
theorem ViviendaHabitual.cumpleElApartadoUno_porCambioDeDomicilio (v : ViviendaHabitual)
    (he : v.esUnaEdificacion = true) (h : v.aniosDeResidenciaContinuada < 3)
    (hc : v.circunstanciaQueExigeElCambioDeDomicilio = some .trasladoLaboral) :
    v.cumpleElApartadoUno = true := by
  have h3 : decide (3 ≤ v.aniosDeResidenciaContinuada) = false :=
    decide_eq_false (Nat.not_le.mpr h)
  simp [ViviendaHabitual.cumpleElApartadoUno, ViviendaHabitual.tieneLaExcepcionDelApartadoUno,
    Circunstancia.concurre, he, h3, hc]

/-- [Andalucía 2.1] Sin los tres años, sin fallecimiento y sin circunstancia que exija el cambio de
domicilio, la vivienda no cumple el apartado 1. -/
theorem ViviendaHabitual.noCumpleElApartadoUno (v : ViviendaHabitual)
    (he : v.esUnaEdificacion = true) (h : v.aniosDeResidenciaContinuada < 3)
    (hf : v.fallecimientoDelContribuyente = false)
    (hc : v.circunstanciaQueExigeElCambioDeDomicilio = none) : v.cumpleElApartadoUno = false := by
  have h3 : decide (3 ≤ v.aniosDeResidenciaContinuada) = false :=
    decide_eq_false (Nat.not_le.mpr h)
  simp [ViviendaHabitual.cumpleElApartadoUno, ViviendaHabitual.tieneLaExcepcionDelApartadoUno,
    Circunstancia.concurre, he, h3, hf, hc]

/-- [Andalucía 2.1] Una plaza de garaje no es la edificación que el apartado 1 exige como residencia,
aunque se habite en ella. -/
theorem ViviendaHabitual.noCumpleElApartadoUno_sinEdificacion (v : ViviendaHabitual)
    (he : v.esUnaEdificacion = false) : v.cumpleElApartadoUno = false := by
  simp [ViviendaHabitual.cumpleElApartadoUno, he]

/-- [Andalucía 2.1] [Andalucía 2.2] Con tres años de residencia continuada en una edificación, ocupada de
manera efectiva y permanente dentro del plazo de doce meses contado desde la adquisición o la terminación
de las obras, la vivienda es habitual sin invocar ninguna excepción. -/
theorem ViviendaHabitual.esViviendaHabitual_dentroDelPlazo (c : Criterios) (v : ViviendaHabitual)
    (he : v.esUnaEdificacion = true) (h : 3 ≤ v.aniosDeResidenciaContinuada)
    (ho : v.ocupacionEfectiva = true) (hp : v.caracterPermanente = true)
    (hz : v.plazoComputable.noSupera doceMeses = true) : v.esViviendaHabitual c = true := by
  have huno : v.cumpleElApartadoUno = true := v.cumpleElApartadoUno_tresAnios he h
  have hplazo : v.cumpleElPlazoDeDoceMeses = true := by
    simp [ViviendaHabitual.cumpleElPlazoDeDoceMeses, hz]
  have hdos : v.cumpleElApartadoDos c = true := by
    simp [ViviendaHabitual.cumpleElApartadoDos, ho, hp, hplazo]
  simp [ViviendaHabitual.esViviendaHabitual, huno, hdos]

/-- [Andalucía 2.1] El fallecimiento a los dos años conserva el carácter de habitual: no hace falta
llegar a los tres años, y la letra a) del apartado 2 levanta además el plazo de doce meses. -/
theorem ViviendaHabitual.fallecimientoConservaElCaracter (c : Criterios) (v : ViviendaHabitual)
    (he : v.esUnaEdificacion = true) (h : v.aniosDeResidenciaContinuada < 3)
    (hf : v.fallecimientoDelContribuyente = true)
    (ho : v.ocupacionEfectiva = true) (hp : v.caracterPermanente = true) :
    v.esViviendaHabitual c = true := by
  have h3 : decide (3 ≤ v.aniosDeResidenciaContinuada) = false :=
    decide_eq_false (Nat.not_le.mpr h)
  have huno : v.cumpleElApartadoUno = true := by
    simp [ViviendaHabitual.cumpleElApartadoUno, ViviendaHabitual.tieneLaExcepcionDelApartadoUno, he,
      h3, hf]
  have hplazo : v.cumpleElPlazoDeDoceMeses = true := by
    simp [ViviendaHabitual.cumpleElPlazoDeDoceMeses, ViviendaHabitual.tieneLaExcepcionDeLaLetraA, hf]
  have hdos : v.cumpleElApartadoDos c = true := by
    simp [ViviendaHabitual.cumpleElApartadoDos, ho, hp, hplazo]
  simp [ViviendaHabitual.esViviendaHabitual, huno, hdos]

/-- [Andalucía 2.1] Dos años de residencia sin fallecimiento y sin circunstancia que exija el cambio de
domicilio no bastan: la vivienda no es habitual, esté o no ocupada de manera efectiva. -/
theorem ViviendaHabitual.noEsViviendaHabitual_sinTresAnios (c : Criterios) (v : ViviendaHabitual)
    (he : v.esUnaEdificacion = true) (h : v.aniosDeResidenciaContinuada < 3)
    (hf : v.fallecimientoDelContribuyente = false)
    (hc : v.circunstanciaQueExigeElCambioDeDomicilio = none) :
    v.esViviendaHabitual c = false := by
  have huno : v.cumpleElApartadoUno = false := v.noCumpleElApartadoUno he h hf hc
  simp [ViviendaHabitual.esViviendaHabitual, huno]

/-- [Andalucía 2.2] Quien ocupa la vivienda once meses y veintinueve días después de adquirirla está
dentro del plazo: la vivienda es habitual sin necesidad de ocuparla doce meses completos. -/
theorem ViviendaHabitual.esViviendaHabitual_conOnceMesesYVeintinueveDias (c : Criterios)
    (v : ViviendaHabitual) (he : v.esUnaEdificacion = true) (h : 3 ≤ v.aniosDeResidenciaContinuada)
    (ho : v.ocupacionEfectiva = true) (hp : v.caracterPermanente = true)
    (hz : v.plazoComputable = { meses := 11, dias := 29 }) : v.esViviendaHabitual c = true := by
  have hns : ({ meses := 11, dias := 29 } : Plazo).noSupera doceMeses = true := by decide
  exact v.esViviendaHabitual_dentroDelPlazo c he h ho hp (by rw [hz]; exact hns)

/-- [Andalucía 2.2] Ocupada la vivienda pasado el plazo de doce meses desde la adquisición, no es habitual
aunque se habite de manera efectiva y permanente y no concurra la excepción de la letra a). -/
theorem ViviendaHabitual.noEsViviendaHabitual_fueraDelPlazo (c : Criterios) (v : ViviendaHabitual)
    (he : v.esUnaEdificacion = true) (h : 3 ≤ v.aniosDeResidenciaContinuada)
    (ho : v.ocupacionEfectiva = true) (hp : v.caracterPermanente = true)
    (hf : v.fallecimientoDelContribuyente = false)
    (him : v.circunstanciaQueImpideLaOcupacion = none)
    (hz : 12 < v.plazoComputable.meses) : v.esViviendaHabitual c = false := by
  have huno : v.cumpleElApartadoUno = true := v.cumpleElApartadoUno_tresAnios he h
  have hns : v.plazoComputable.noSupera doceMeses = false := Plazo.superaDeDoceMeses _ hz
  have hplazo : v.cumpleElPlazoDeDoceMeses = false := by
    simp [ViviendaHabitual.cumpleElPlazoDeDoceMeses, ViviendaHabitual.tieneLaExcepcionDeLaLetraA,
      Circunstancia.concurre, hf, him, hns]
  have hdos : v.cumpleElApartadoDos c = false := by
    simp [ViviendaHabitual.cumpleElApartadoDos, ho, hp, hplazo]
  simp [ViviendaHabitual.esViviendaHabitual, huno, hdos]

/-- [Andalucía 2.2] Once meses y veintinueve días desde la adquisición hasta la ocupación no superan el
plazo de doce meses: la vivienda es habitual sin ocuparla doce meses completos. -/
example : ViviendaHabitual.esViviendaHabitual
    { aniosDeResidenciaContinuada := 3, ocupacionEfectiva := true, caracterPermanente := true,
      plazoDeOcupacion := { meses := 11, dias := 29 } } = true := by decide
/-- [Andalucía 2.2] Doce meses justos todavía caben: el precepto dice «no superior a doce meses». -/
example : ViviendaHabitual.esViviendaHabitual
    { aniosDeResidenciaContinuada := 3, ocupacionEfectiva := true, caracterPermanente := true,
      plazoDeOcupacion := { meses := 12, dias := 0 } } = true := by decide
/-- [Andalucía 2.2] Trece meses desde la adquisición hasta la ocupación superan el plazo: la vivienda no
es habitual aunque se habite de manera efectiva y permanente. -/
example : ViviendaHabitual.esViviendaHabitual
    { aniosDeResidenciaContinuada := 3, ocupacionEfectiva := true, caracterPermanente := true,
      plazoDeOcupacion := { meses := 13, dias := 0 } } = false := by decide
/-- [Andalucía 2.1] El fallecimiento a los dos años conserva el carácter de habitual. -/
example : ViviendaHabitual.esViviendaHabitual
    { aniosDeResidenciaContinuada := 2, ocupacionEfectiva := true, caracterPermanente := true,
      fallecimientoDelContribuyente := true } = true := by decide
example : ViviendaHabitual.esViviendaHabitual
    { aniosDeResidenciaContinuada := 2, ocupacionEfectiva := true,
      caracterPermanente := true } = false := by decide
/-- [Andalucía 2.1] Un traslado laboral antes de los tres años hace habitual la vivienda. -/
example : ViviendaHabitual.esViviendaHabitual
    { aniosDeResidenciaContinuada := 1, ocupacionEfectiva := true, caracterPermanente := true,
      plazoDeOcupacion := { meses := 6 },
      circunstanciaQueExigeElCambioDeDomicilio := some .trasladoLaboral } = true := by decide
/-- [Andalucía 2.1] La circunstancia análoga no justificada no hace habitual la vivienda. -/
example : ViviendaHabitual.esViviendaHabitual
    { aniosDeResidenciaContinuada := 1, ocupacionEfectiva := true, caracterPermanente := true,
      plazoDeOcupacion := { meses := 6 },
      circunstanciaQueExigeElCambioDeDomicilio := some .otraAnaloga,
      analogaJustificada := false } = false := by decide
/-- [Andalucía 2.1] Una plaza de garaje no es la edificación que constituye la residencia. -/
example : ViviendaHabitual.esViviendaHabitual
    { esUnaEdificacion := false, aniosDeResidenciaContinuada := 5, ocupacionEfectiva := true,
      caracterPermanente := true, plazoDeOcupacion := { meses := 60 } } = false := by decide
/-- [Andalucía 2.2.b)] Con vivienda habitual por razón de cargo o empleo, el plazo se cuenta desde el
cese. -/
example : ViviendaHabitual.esViviendaHabitual
    { aniosDeResidenciaContinuada := 3, ocupacionEfectiva := true, caracterPermanente := true,
      disfrutaViviendaHabitualPorCargoOEmpleo := true, viviendaNoUtilizada := true,
      plazoDesdeElCese := { meses := 12 } } = true := by decide

/-- El predicado en `Prop` y su instancia `Decidable` coinciden: con los datos por defecto la vivienda no
es habitual. -/
example : ¬ ({} : ViviendaHabitual).EsViviendaHabitual {} := by decide

/-! ## Art. 2.3. Asimilación de anexos y de plazas de garaje -/

/-- [Andalucía 2.3.a)] Elementos que el precepto pone como ejemplo de anexo o de elemento que no
constituye la vivienda propiamente dicha. -/
inductive ClaseDeAnexo where
  /-- Jardín. -/
  | jardin
  /-- Parque. -/
  | parque
  /-- Piscina. -/
  | piscina
  /-- Instalación deportiva. -/
  | instalacionDeportiva
  /-- Cualquier otro elemento que no constituya la vivienda propiamente dicha. -/
  | otroElemento
  deriving Repr, DecidableEq

/-- [Andalucía 2.3] [Andalucía 2.3.a)] Un anexo de la vivienda y si se adquirió conjuntamente con
ella. -/
structure Anexo where
  /-- Clase de anexo. -/
  clase : ClaseDeAnexo := .jardin
  /-- El anexo se adquirió conjuntamente con la vivienda. -/
  adquiridoConjuntamenteConLaVivienda : Bool := false
  deriving Repr, DecidableEq

/-- [Andalucía 2.3.a)] Los anexos se asimilan a la vivienda habitual solo si se adquieren conjuntamente
con ella. -/
def Anexo.esViviendaHabitual (a : Anexo) : Bool :=
  a.adquiridoConjuntamenteConLaVivienda

/-- [Andalucía 2.3.a)] Predicado de asimilación del anexo, con la misma lectura que
`Anexo.esViviendaHabitual`. -/
def Anexo.EsViviendaHabitual (a : Anexo) : Prop :=
  a.esViviendaHabitual = true

/-- La asimilación del anexo es decidible: solo depende de si se adquirió con la vivienda. -/
instance Anexo.instDecidableEsViviendaHabitual (a : Anexo) : Decidable a.EsViviendaHabitual :=
  inferInstanceAs (Decidable (a.esViviendaHabitual = true))

/-- [Andalucía 2.3] [Andalucía 2.3.b)] Plazas de garaje y si se adquirieron conjuntamente con la
vivienda. -/
structure PlazasDeGaraje where
  /-- Número de plazas de garaje. -/
  numero : Nat := 0
  /-- Las plazas se adquirieron conjuntamente con la vivienda. -/
  adquiridasConjuntamenteConLaVivienda : Bool := false
  deriving Repr, DecidableEq

/-- [Andalucía 2.3.b)] Plazas de garaje que se asimilan a la vivienda habitual: las adquiridas
conjuntamente con ésta y como máximo dos. De tres plazas compradas con la vivienda solo computan dos: la
tercera queda fuera de la asimilación. -/
def PlazasDeGaraje.queComputan (g : PlazasDeGaraje) : Nat :=
  if g.adquiridasConjuntamenteConLaVivienda then
    if 2 ≤ g.numero then 2 else g.numero
  else 0

/-- [Andalucía 2.3.a)] Un anexo adquirido independientemente de la vivienda no se asimila a la vivienda
habitual. -/
theorem Anexo.noEsViviendaHabitual (a : Anexo) (h : a.adquiridoConjuntamenteConLaVivienda = false) :
    a.esViviendaHabitual = false := by
  simp [Anexo.esViviendaHabitual, h]

/-- La asimilación del anexo en `Prop` y su instancia `Decidable` coinciden con la versión `Bool`. -/
example : ({ clase := .parque, adquiridoConjuntamenteConLaVivienda := true } : Anexo).EsViviendaHabitual :=
  by decide

/-- [Andalucía 2.3.b)] Nunca computan más de dos plazas de garaje. -/
theorem PlazasDeGaraje.queComputan_le_dos (g : PlazasDeGaraje) : g.queComputan ≤ 2 := by
  unfold PlazasDeGaraje.queComputan
  split
  · next hconj =>
    split
    · exact Nat.le_refl 2
    · next h => omega
  · exact Nat.zero_le 2

/-- [Andalucía 2.3.b)] Una plaza de garaje adquirida independientemente de la vivienda no computa. -/
theorem PlazasDeGaraje.queComputan_sinAdquisicionConjunta (g : PlazasDeGaraje)
    (h : g.adquiridasConjuntamenteConLaVivienda = false) : g.queComputan = 0 := by
  simp [PlazasDeGaraje.queComputan, h]

/-- [Andalucía 2.3.a)] Un jardín comprado con la vivienda se asimila a ella. -/
example : ({ clase := .jardin, adquiridoConjuntamenteConLaVivienda := true } :
    Anexo).esViviendaHabitual = true := by decide
/-- [Andalucía 2.3.a)] Una piscina comprada aparte, no. -/
example : ({ clase := .piscina, adquiridoConjuntamenteConLaVivienda := false } :
    Anexo).esViviendaHabitual = false := by decide
/-- [Andalucía 2.3.b)] Dos plazas de garaje compradas con la vivienda computan. -/
example : ({ numero := 2, adquiridasConjuntamenteConLaVivienda := true } :
    PlazasDeGaraje).queComputan = 2 := by decide
/-- [Andalucía 2.3.b)] Compradas tres con la vivienda, solo computan dos: la tercera queda fuera. -/
example : ({ numero := 3, adquiridasConjuntamenteConLaVivienda := true } :
    PlazasDeGaraje).queComputan = 2 := by decide
/-- [Andalucía 2.3.b)] Dos plazas compradas aparte de la vivienda no computan. -/
example : ({ numero := 2, adquiridasConjuntamenteConLaVivienda := false } :
    PlazasDeGaraje).queComputan = 0 := by decide

/-! ## DA 1.ª. Remisión a la normativa estatal vigente a 31 de diciembre de 2012 -/

/-- [Andalucía DA1] Preceptos estatales que la disposición adicional primera cita, en la redacción en
vigor a 31 de diciembre de 2012. -/
inductive PreceptoEstatal where
  /-- Art. 54.1 del RIRPF: la edificación que constituye la residencia durante tres años continuados y
  sus dos excepciones. -/
  | rirpf54_1
  /-- Art. 54.2 del RIRPF: la ocupación efectiva y permanente en el plazo de doce meses y sus dos
  letras. -/
  | rirpf54_2
  /-- Art. 54.4 del RIRPF: la regla de los dos años a efectos de las exenciones por transmisión de la
  vivienda habitual. -/
  | rirpf54_4
  /-- Art. 55.1.1.º del RIRPF: la construcción y la ampliación asimiladas a la adquisición. -/
  | rirpf55_1_1
  /-- Art. 55.2.c) del RIRPF: los garajes, jardines, parques, piscinas, instalaciones deportivas y
  anexos, y la asimilación de las plazas de garaje adquiridas con la vivienda con el máximo de dos. -/
  | rirpf55_2_c
  /-- Art. 55.5 del RIRPF: la consideración de rehabilitación de vivienda. -/
  | rirpf55_5
  deriving Repr, DecidableEq

/-- [Andalucía DA1] ¿Entra este precepto en la remisión de la disposición adicional primera? El apartado 1
remite a los arts. 54.1 y 54.2 del Reglamento —de donde sale el concepto de vivienda habitual que
reproduce el art. 2— y al 55.2.c) —de donde sale la asimilación de anexos y de dos plazas de garaje del
art. 2.3—; el apartado 2, al 55.1.1.º para la construcción y la ampliación; el apartado 4, al 55.5 para la
rehabilitación.
Interpretación: la disposición adicional primera enumera los preceptos estatales a los que remite y no
remite en bloque al concepto de vivienda habitual del Reglamento, de modo que el art. 54.4 del RIRPF —la
regla de los dos años a efectos de las exenciones por transmisión— queda fuera aunque hable de vivienda
habitual.
Caso: quien transmitió su vivienda y quiere aplicar la exención por reinversión no encuentra en este módulo
la regla de los dos años del art. 54.4, y sí encuentra la asimilación de las dos plazas de garaje del
art. 55.2.c), que el apartado 1 cita expresamente.
Fuente: [Andalucía DA1.1], [Andalucía DA1.2] y [Andalucía DA1.4], y arts. 54.1, 54.2, 54.4, 55.1.1.º,
55.2.c) y 55.5 del RIRPF (`BOE-A-2007-6820`). -/
def estaEnLaRemisionDelReglamento : PreceptoEstatal → Bool
  | .rirpf54_1 => true
  | .rirpf54_2 => true
  | .rirpf54_4 => false
  | .rirpf55_1_1 => true
  | .rirpf55_2_c => true
  | .rirpf55_5 => true

/-- [Andalucía DA1] La regla de los dos años del art. 54.4 del RIRPF queda fuera de la remisión: el
concepto del art. 2 no la incorpora. -/
theorem art54_4_fueraDeLaRemision : estaEnLaRemisionDelReglamento .rirpf54_4 = false := rfl

/-- [Andalucía DA1] Fecha a la que la disposición adicional primera congela la normativa estatal
remitida: 31 de diciembre de 2012. -/
def fechaDeReferencia : Fecha := ⟨2012, 12, 31⟩

/-- [Andalucía DA1] ¿Entra en la remisión una norma con esta fecha? Solo las que ya estaban en vigor a
31 de diciembre de 2012: la disposición adicional primera no alcanza a las reformas posteriores, que es
lo que permite seguir aplicando el concepto del art. 2 y la base de 9.040 € del art. 68.1 en su
redacción de 2012.
Simplificación: se compara la fecha de la norma con la de referencia y no se comprueba su vigencia
efectiva ese día (derogaciones, vacatio legis, prórrogas).
Caso: la reforma de los arts. 68 y 77 de la LIRPF por la Ley 26/2014, de 27 de noviembre, publicada en
2014, queda fuera de la remisión y no mueve el concepto andaluz ni la base de 9.040 €; la Ley 35/2006,
publicada en 2006, entra.
Fuente: [Andalucía DA1.1] y [Andalucía DA1.3], que citan los preceptos estatales «en vigor a 31 de
diciembre de 2012», y [LIRPF DT18.2], que hace la misma congelación. -/
def estaEnLaRemision (fechaDeLaNorma : Fecha) : Bool :=
  Fecha.le fechaDeLaNorma fechaDeReferencia

/-- [Andalucía DA1] Formas de acceso a la vivienda que la disposición adicional primera distingue. -/
inductive FormaDeAccesoALaVivienda where
  /-- Adquisición de la vivienda. -/
  | adquisicion
  /-- Construcción de la vivienda. -/
  | construccion
  /-- Ampliación de la vivienda. -/
  | ampliacion
  /-- Rehabilitación de la vivienda. -/
  | rehabilitacion
  deriving Repr, DecidableEq

/-- [Andalucía DA1.2] La construcción y la ampliación de la vivienda se asimilan a su adquisición, en los
términos del art. 55.1.1.º del RIRPF en vigor a 31 de diciembre de 2012. La rehabilitación no se asimila
a la adquisición: tiene su propio precepto, el art. 55.5 del RIRPF, al que remite [Andalucía DA1.4]. -/
def FormaDeAccesoALaVivienda.seAsimilaALaAdquisicion :
    FormaDeAccesoALaVivienda → Bool
  | .adquisicion => true
  | .construccion => true
  | .ampliacion => true
  | .rehabilitacion => false

/-- [Andalucía DA1.3] Límite máximo de las deducciones autonómicas por inversión en vivienda habitual que
tenga la consideración de protegida y por las personas jóvenes del art. 9 de la ley andaluza: el del
art. 68.1.1.º de la LIRPF en vigor a 31 de diciembre de 2012, 9.040 € anuales. Es el mismo que ya fija
`ParametrosVivienda2012.baseMaxima` para la DT 18.ª de la LIRPF, al que remite
[LIRPF DT18.2], y no se reescribe aquí.
Interpretación: [Andalucía DA1.3] cita el art. 68.1 1.º y 2.º de la LIRPF, y no los preceptos del RIRPF
que la disposición menciona en sus apartados 1 y 2, para la base y el límite; por eso la cifra sale de
la LIRPF de 2012 y no del Reglamento.
Caso: con una base de 20.000 € satisfechos, el límite es de 9.040 € y no los 9.015 € del límite conjunto
del art. 55.1.2.º del RIRPF.
Fuente: [Andalucía DA1.3] y art. 68.1 de la LIRPF en la redacción a 31 de diciembre de 2012
([LIRPF DT18.2] y `LeyEspanola.IRPF.Deducciones`). -/
def limiteMaximoDeLaDeduccion (p : ParametrosVivienda2012 := {}) : Centimos :=
  p.baseMaxima

/-- [Andalucía DA1.3] Base de las deducciones autonómicas por inversión en vivienda habitual protegida y
por personas jóvenes: las cantidades satisfechas con el límite del art. 68.1.1.º de la LIRPF en vigor a
31 de diciembre de 2012. Es la misma base que calcula la DT 18.ª de la LIRPF, que se reutiliza tal cual. -/
def baseDeLaDeduccion (a : InversionViviendaHabitual) (p : ParametrosVivienda2012 := {}) : Centimos :=
  baseInversionVivienda a p

/-- [Andalucía DA1] El límite máximo de la deducción autonómica es el de 2012: 9.040 € anuales. -/
theorem limiteMaximoDeLaDeduccion_eq : limiteMaximoDeLaDeduccion = euros 9040 := by decide

/-- [Andalucía DA1.3] La base de la deducción autonómica nunca supera el límite máximo del art. 68.1.1.º
de la LIRPF en vigor a 31 de diciembre de 2012. -/
theorem baseDeLaDeduccion_le_limite (a : InversionViviendaHabitual)
    (p : ParametrosVivienda2012 := {}) :
    baseDeLaDeduccion a p ≤ limiteMaximoDeLaDeduccion p := by
  unfold baseDeLaDeduccion limiteMaximoDeLaDeduccion baseInversionVivienda
  exact LeyEspanola.IRPF.Deducciones.minCentimos_le_der _ _

/-- [Andalucía DA1] Con la remisión congelada a 31 de diciembre de 2012, la base de la deducción
autonómica por inversión en vivienda habitual no pasa de 9.040 € por mucho que se reforme la LIRPF
después: la reforma de los arts. 68 y 77 por la Ley 26/2014 no entra en la remisión. -/
theorem baseDeLaDeduccion_noSuperaLaBaseDe2012 (a : InversionViviendaHabitual) :
    baseDeLaDeduccion a ≤ euros 9040 := by
  have h := baseDeLaDeduccion_le_limite a
  exact Nat.le_trans h (by decide : limiteMaximoDeLaDeduccion ≤ euros 9040)

/-- [Andalucía DA1.2] La construcción de la vivienda se asimila a su adquisición. -/
example : FormaDeAccesoALaVivienda.construccion.seAsimilaALaAdquisicion = true := by decide
/-- [Andalucía DA1.2] La ampliación también. -/
example : FormaDeAccesoALaVivienda.ampliacion.seAsimilaALaAdquisicion = true := by decide
/-- [Andalucía DA1.4] La rehabilitación no: tiene su propio precepto, el art. 55.5 del RIRPF. -/
example : FormaDeAccesoALaVivienda.rehabilitacion.seAsimilaALaAdquisicion = false := by decide
/-- [Andalucía DA1] Los arts. 54.1, 54.2, 55.1.1.º, 55.2.c) y 55.5 del RIRPF entran en la remisión. -/
example : estaEnLaRemisionDelReglamento .rirpf54_1 = true := rfl
example : estaEnLaRemisionDelReglamento .rirpf54_2 = true := rfl
example : estaEnLaRemisionDelReglamento .rirpf55_1_1 = true := rfl
example : estaEnLaRemisionDelReglamento .rirpf55_2_c = true := rfl
example : estaEnLaRemisionDelReglamento .rirpf55_5 = true := rfl
/-- [Andalucía DA1] La LIRPF de 2006 entra en la remisión. -/
example : estaEnLaRemision ⟨2006, 11, 28⟩ = true := by decide
/-- [Andalucía DA1] El 31 de diciembre de 2012 entra: es la fecha de referencia. -/
example : estaEnLaRemision fechaDeReferencia = true := by decide
/-- [Andalucía DA1] La reforma de 2014 queda fuera de la remisión. -/
example : estaEnLaRemision ⟨2014, 11, 27⟩ = false := by decide
/-- [Andalucía DA1.3] Base de 20.000 € satisfechos: se limita a los 9.040 € de 2012. -/
example : baseDeLaDeduccion { importeSatisfecho := euros 20000 } = euros 9040 := by decide
/-- [Andalucía DA1.3] Base de 4.000 € satisfechos: no llega al límite. -/
example : baseDeLaDeduccion { importeSatisfecho := euros 4000 } = euros 4000 := by decide

/-! ## Propuestas para el núcleo -/

/-- Propuestas para el núcleo.

* `Plazo` —meses y días sin convertir a días, para no inventar la longitud del mes— y `noSupera` son
  vocabulario de cómputo de plazos en meses que este módulo necesita y que
  `LeyEspanola.Nucleo.Calendario` no cubre: su `DentroDeMeses` compara dos fechas de un `Calendario`, y
  el plazo de doce meses del art. 2.2 no tiene fechas. Si otro módulo tiene que comparar otro plazo en
  meses sin fechas, debería subir a `Nucleo/Tiempo.lean`.
* `ViviendaHabitual` —tres años de residencia continuada con las excepciones de fallecimiento y cambio
  de domicilio, ocupación efectiva y permanente dentro del plazo de doce meses y asimilación de anexos y
  de dos plazas de garaje— no
  es un concepto andaluz: reproduce el de la normativa estatal de 2012, y la Región de Murcia formaliza
  ya la misma regla de los tres años de su propio art. 1.Uno.4 en
  `LeyEspanola.Territorial.DeduccionesIRPFMurciaVivienda`. Es un candidato claro a
  `Nucleo/ViviendaHabitual.lean`, con los apartados como predicados separados para que cada comunidad
  elija los suyos.
* La bifurcación de `Criterios` —el alcance de la excepción de la letra a)— no es una duda andaluza: viene
  del texto estatal de 2012 y se repetirá en cada módulo autonómico que lo copie. Si sube el concepto,
  sube con él. -/
def propuestasNucleo : String :=
  "Plazo y noSupera, y el concepto de vivienda habitual de 2012, son candidatos a Nucleo/"

end LeyEspanola.Territorial.IRPFAndaluciaConceptos
