import LeyEspanola.IRPF.Tipos
import LeyEspanola.IRPF.Deducciones

/-!
# Cataluña: tramo autonómico de la deducción por inversión en vivienda habitual (art. 613-1)

Decreto Legislativo 1/2024, de 12 de marzo, por el que se aprueba el libro sexto del Código tributario
de Catalunya (`BOE-A-2024-6951`), **art. 613-1**, capítulo III del título I, «Deducción por inversión
en la vivienda habitual». Se formaliza el texto consolidado de `fuentes/es/BOE-A-2024-6951.md`,
bloque `a6-13` de la API de legislación consolidada del BOE
(https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2024-6951/texto/bloque/a6-13).
El artículo no lleva nota de modificación en el texto consolidado consultado: su redacción es la del
propio Decreto Legislativo 1/2024, que entró en vigor al día siguiente de su publicación en el «Diari
Oficial de la Generalitat de Catalunya» (disposición final), de modo que rige el ejercicio 2025 y los
siguientes.

El artículo no crea una deducción nueva: fija el **porcentaje del tramo autonómico** de la deducción
por inversión en vivienda habitual que subsiste en el régimen transitorio de la disposición transitoria
decimoctava de la LIRPF, sobre la base que ese régimen ya determina. `LeyEspanola.IRPF.Deducciones`
formaliza el régimen transitorio —base máxima general de 9.040 € y 15 % repartido entre las dos cuotas—,
de modo que este módulo es aditivo: toma de allí la base de las inversiones que no son obras de
adecuación y sustituye el 7,5 % autonómico por el porcentaje que el precepto catalán fija, y añade el
tope propio de 12.080 € de las obras e instalaciones de adecuación de [LIRPF 68.1.4.º], que ese módulo no
distingue.

Citas que se abrevian en los docstrings:

* [Cataluña 613-1] libro sexto del Código tributario de Catalunya (`BOE-A-2024-6951`), art. 613-1;
  [Cataluña 613-1.N] es su apartado N y [Cataluña 613-1.N.x)] su letra x.
* [LIRPF DT18] Ley 35/2006, de 28 de noviembre, del Impuesto sobre la Renta de las Personas Físicas
  (`BOE-A-2006-20764`), disposición transitoria decimoctava, «Deducción por inversión en vivienda
  habitual»; [LIRPF DT18.N] es su apartado N.
* [LIRPF 68.1.4.º] el número 4.º del art. 68.1 de la LIRPF en la redacción en vigor a 31 de diciembre
  de 2012, al que remiten [Cataluña 613-1.1.b)] y [LIRPF DT18.2], y en el que están las obras e
  instalaciones de adecuación de la vivienda habitual de las personas con discapacidad y su base máxima
  propia de 12.080 € anuales, independiente de los 9.040 € generales.
* [LIRPF 57.1] y [LIRPF 58.1] arts. 57.1 y 58.1 de la LIRPF, mínimo del contribuyente y mínimo por
  descendientes, con los que se contrastan el mínimo personal y familiar del límite de 30.000 € y el
  «hijo» del apartado 2.

Formalizado:

* los **tres porcentajes** del artículo: el 7,5 % general de [Cataluña 613-1.1.a)], el 15 % de las obras
  de adecuación de [Cataluña 613-1.1.b)] y el 9 % de [Cataluña 613-1.2], con sus cifras en `Parametros`
  y la selección en `porcentaje`;
* las **cuatro situaciones** del apartado 2 en `Datos.tieneLaEdadDelApartadoDos`,
  `Datos.tieneElParoDelApartadoDos`, `Datos.tieneLaDiscapacidadDelApartadoDos` y
  `Datos.tieneHijoEnLaUnidadFamiliar`, y su disyunción en `Datos.concurreAlgunaSituacion`;
* la **fecha límite del 30 de julio de 2011** de [Cataluña 613-1.2] —adquisición de la vivienda o
  cantidades satisfechas para su construcción— en `Datos.accedioAntesDeLaFechaLimite`;
* el **límite de 30.000 €** de la suma de la base imponible general y la del ahorro menos el mínimo
  personal y familiar en `Datos.baseImponibleMenosMinimo` y `Datos.dentroDelLimiteDeBase`, y su cómputo
  individual en la tributación conjunta en `Declaracion.totalDelTramoAutonomico`, que suma los importes
  de cada contribuyente que invirtió en el ejercicio sin agregar las bases de los cónyuges;
* la **base** de la deducción en `baseDeLaDeduccion`: la del régimen transitorio de [LIRPF DT18], con la
  base máxima general de 9.040 € —que se toma de `ParametrosVivienda2012` y no se reescribe— y la base
  máxima propia de las obras de adecuación de [LIRPF 68.1.4.º], que es de 12.080 €
  (`baseMaximaDeLaModalidad`), de modo que las obras de adecuación de [LIRPF DT18.1.c)] no se rigen por el
  tope general;
* el **importe** en `importe`: el porcentaje que corresponda de esa base, y cero si el contribuyente no
  tiene derecho a la deducción por inversión en vivienda habitual del régimen transitorio.

Simplificación: `Parametros` y `Datos` reciben el grado de discapacidad, los días de paro, los hijos y
la base imponible ya determinados; el módulo no reconstruye el mínimo personal y familiar a partir de
los arts. 56 a 61 de la LIRPF ni cuenta los días de paro a partir de fechas.
Caso: un contribuyente con una base imponible general de 40.000 €, una del ahorro de 0 € y un mínimo
personal y familiar de 10.000 € llega al modelo como 30.000 € y aplica el 9 %; el módulo no comprueba
de dónde sale cada una de las tres cifras.
Fuente: [Cataluña 613-1.2], que habla de «la suma de la base imponible general y del ahorro, menos el
mínimo personal y familiar», magnitudes que la LIRPF define en otros preceptos (arts. 48 a 55 y 56 a 61).

Simplificación: la base de la deducción es la del régimen transitorio de [LIRPF DT18], con dos topes que
`Parametros` recoge y el modelo no recalcula: los 9.040 € generales —tomados de `ParametrosVivienda2012`,
sin reescribirlos— y los 12.080 € propios de las obras e instalaciones de adecuación de [LIRPF 68.1.4.º].
Tampoco comprueba el límite del aumento del patrimonio de [LIRPF 68.1.4.º]:
`InversionViviendaHabitual.importeSatisfecho` llega ya con él aplicado. [Cataluña 613-1] no fija base
propia: remite a la del régimen transitorio de [LIRPF DT18].
Caso: 20.000 € de obras de adecuación de la vivienda de una persona con discapacidad dan una base de
12.080 € y una deducción del 15 % de 1.812 € —con el tope general de 9.040 € serían 1.356 €—, y quien
satisface esos 20.000 € pero solo aumenta su patrimonio en 8.000 € debería rebajar además la base a esos
8.000 € más los intereses y gastos de financiación.
Fuente: [LIRPF 68.1.4.º] en su redacción a 31 de diciembre de 2012, al que remiten [Cataluña 613-1.1.b)] y
[LIRPF DT18.2], y Agencia Tributaria, Manual práctico de Renta, «Bases máximas de inversiones deducibles»
y «Deducción por obras e instalaciones de adecuación de la vivienda habitual. Régimen transitorio», que
fijan la base de las obras en 12.080 €, independiente del límite general de 9.040 €, y recogen el límite
del aumento del patrimonio.

Simplificación: la naturaleza de las cantidades satisfechas se recibe como dato en `Modalidad`; el
modelo no califica las obras ni comprueba que sean las de [LIRPF 68.1.4.º].
Caso: quien pinta el salón de su casa y declara la inversión con `Modalidad.obrasDeAdecuacionPorDiscapacidad`
obtiene el 15 % del modelo, y el precepto solo lo da a las obras e instalaciones de adecuación de la
vivienda habitual de personas con discapacidad.
Fuente: [Cataluña 613-1.1.b)] y [LIRPF 68.1.4.º], a los que remite.

Interpretación: la exigencia de «tengan derecho a la deducción por inversión en la vivienda» del segundo
párrafo de [Cataluña 613-1.2] se refiere a las dos alternativas de la primera frase —haber adquirido la
vivienda antes del 30 de julio de 2011 y haber satisfecho antes de esa fecha cantidades para su
construcción—, no solo a la segunda. Por eso el 9 % exige el régimen transitorio (`i.cumple`) además de
la fecha: sin él no hay deducción por inversión en vivienda habitual a la que aplicar porcentaje autonómico
alguno.
Caso: quien compró su vivienda en 2010, no practicó la deducción antes de 2013 y no abrió una cuenta
vivienda no tiene derecho al régimen transitorio de [LIRPF DT18.1] y no aplica el 9 % aunque tenga 30
años; con la lectura contraria deduciría 813,60 € sobre una base que el régimen transitorio no le
reconoce.
Fuente: [Cataluña 613-1.1] («Para los contribuyentes a los que sea aplicable el régimen transitorio de la
deducción por inversión en la vivienda habitual regulada en la disposición transitoria decimoctava») y
[LIRPF DT18.1], último párrafo, que condiciona el régimen transitorio a haber practicado la deducción
antes de 2013.

Interpretación: «no exceda de 30.000 euros» admite el límite mismo: con 30.000 € exactos se aplica el
9 % y solo se pierde al pasar de 30.000 €.
Caso: base imponible general de 40.000 € y mínimo personal y familiar de 10.000 € —30.000 €— aplican el
9 %; con un mínimo de 9.999 € —30.001 €— la deducción cae al 7,5 %.
Fuente: [Cataluña 613-1.2] («no exceda de 30.000 euros»), frente a «inferior a» cuando el texto quiere
excluir el umbral.

Laguna: [Cataluña 613-1.2] ordena computar el límite «de modo individual para cada uno de los
contribuyentes» en la tributación conjunta, pero no dice cómo se reparte entre ellos el mínimo personal
y familiar, que en la declaración conjunta es único. El modelo recibe el mínimo de cada contribuyente ya
atribuido y no lo reparte.
Caso: matrimonio en declaración conjunta con 80.000 € de base imponible —40.000 € cada cónyuge— y un
mínimo personal y familiar de 11.100 €: si el mínimo se atribuye por mitades, ninguno de los dos aplica el
9 % —34.450 € cada uno—; si se atribuye entero al primero, este se queda en 28.900 € y sí lo aplica.
Fuente: [Cataluña 613-1.2], que solo fija el cómputo individual del límite.

Duda: [Cataluña 613-1.2.b)] dice «haber estado en el paro durante ciento ochenta y tres días o más
durante el ejercicio» sin precisar si el paro ha de ser contributivo, asistencial o cualquier situación
de desempleo, y el modelo no lo decide: recibe los días ya contados.
Caso: quien estuvo 183 días cobrando el subsidio asistencial aplica el 9 % con el modelo si declara esos
días, y quien solo computa los días de prestación contributiva puede quedarse por debajo del umbral.
Fuente: [Cataluña 613-1.2.b)], que no remite a la legislación de la Seguridad Social ni califica el paro.

Propuestas para el núcleo: `minCentimos`, `aplicarPB` y sus cotas (`minCentimos_le_izq`,
`minCentimos_le_der`, `minCentimos_der`, `aplicarPB_mono`) se repiten en los módulos autonómicos y
deberían subir a `Nucleo/`; ver la sección final.
-/

namespace LeyEspanola.Territorial.DeduccionesIRPFCatalunaViviendaHabitual

open LeyEspanola.IRPF
open LeyEspanola.IRPF.Deducciones (ParametrosVivienda2012 InversionViviendaHabitual
  baseInversionVivienda deduccionViviendaAutonomica eurosC aplicarPB_mono minCentimos_der
  minCentimos_le_der minCentimos_le_izq)

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [Cataluña 613-1.2.d)] «Formar parte de una unidad familiar que incluya por lo menos un hijo en la
  fecha de devengo del impuesto»: `true` = cuenta cualquier hijo, sin límite de edad (lectura adoptada,
  la literal); `false` = cuenta solo el hijo que da derecho al mínimo por descendientes del art. 58.1 de
  la LIRPF —menor de veinticinco años o con discapacidad y con las rentas y la convivencia que el
  precepto pide—.
  Caso: contribuyente de 40 años, con la vivienda adquirida en 2010 y un hijo de 30 años que convive y
  trabaja: con `true` aplica el 9 % —813,60 € sobre 9.040 €— y con `false` se queda en el 7,5 % —678 €—.
  Fuente: [Cataluña 613-1.2.d)], que no pone edad al hijo, frente a [LIRPF 58.1], que sí la pone para el
  mínimo por descendientes. -/
  hijoDeCualquierEdadBasta : Bool := true
  /-- [Cataluña 613-1.1.b)] [Cataluña 613-1.2] ¿El 9 % del apartado 2 desplaza también al 15 % de las
  obras de adecuación? `false` = el 9 % sustituye a cualquier otro porcentaje, incluidas las obras de
  adecuación; `true` = el 15 % de la letra b) del apartado 1 se mantiene, porque describe la naturaleza
  de las cantidades satisfechas y no las circunstancias del contribuyente (lectura adoptada).
  Caso: obras de adecuación por discapacidad de 9.040 € satisfechas por un contribuyente de 30 años que
  adquirió la vivienda en 2010 y no llega a 30.000 € de base imponible menos el mínimo: con `true`
  deduce 1.356 € —el 15 %— y con `false` 813,60 € —el 9 %—.
  Fuente: [Cataluña 613-1.1.b)], que ata el 15 % a «las obras de adecuación de la vivienda habitual de
  personas con discapacidad», frente a [Cataluña 613-1.2], que ata el 9 % a las circunstancias de quien
  declara. -/
  elQuincePrevaleceSobreElNueve : Bool := true
  deriving Repr, DecidableEq

/-! ## Cifras y parámetros del art. 613-1 -/

/-- [Cataluña 613-1] Cifras del artículo con sus valores vigentes: el 7,5 % general, el 15 % de las obras
de adecuación, el 9 % del apartado 2, los 32 años, los 183 días de paro, la discapacidad igual o superior
al 65 %, el 30 de julio de 2011 y el límite de 30.000 €, sobre las bases máximas de 9.040 € generales y
12.080 € de las obras de adecuación de [LIRPF 68.1.4.º]. -/
structure Parametros where
  /-- [Cataluña 613-1.1.a)] Porcentaje general del tramo autonómico: el 7,5 %. -/
  porcentajeGeneralPB : PuntosBasicos := 750
  /-- [Cataluña 613-1.1.b)] Porcentaje de las obras de adecuación de la vivienda de personas con
  discapacidad: el 15 %. -/
  porcentajeObrasDeAdecuacionPB : PuntosBasicos := 1500
  /-- [Cataluña 613-1.2] Porcentaje de quien está en alguna de las cuatro situaciones del apartado 2: el
  9 %. -/
  porcentajeDelApartadoDosPB : PuntosBasicos := 900
  /-- [Cataluña 613-1.2.a)] Edad máxima del contribuyente en la fecha de devengo: treinta y dos años. -/
  edadMaxima : Nat := 32
  /-- [Cataluña 613-1.2.b)] Días en paro durante el ejercicio: ciento ochenta y tres. -/
  diasDeParo : Nat := 183
  /-- [Cataluña 613-1.2.c)] Grado de discapacidad que abre el 9 %: igual o superior al 65 %, que en
  `GradoDiscapacidad` es el nivel `grado65OMas`. -/
  gradoDeDiscapacidadQueAbreElNueve : GradoDiscapacidad := .grado65OMas
  /-- [Cataluña 613-1.2] Fecha límite del acceso a la vivienda: el 30 de julio de 2011, que el precepto
  excluye («antes del 30 de julio de 2011»). -/
  fechaLimite : Fecha := ⟨2011, 7, 30⟩
  /-- [Cataluña 613-1.2] Límite de la suma de la base imponible general y la del ahorro, menos el mínimo
  personal y familiar: 30.000 €. -/
  limiteBaseImponibleMenosMinimo : Centimos := euros 30000
  /-- [LIRPF DT18.2] Base máxima general de la deducción del régimen transitorio: los 9.040 € anuales del
  art. 68.1 de la LIRPF en la redacción en vigor a 31 de diciembre de 2012. Se toma de
  `LeyEspanola.IRPF.Deducciones.ParametrosVivienda2012.baseMaxima` en lugar de reescribir la cifra. -/
  baseMaxima : Centimos := ({ } : ParametrosVivienda2012).baseMaxima
  /-- [LIRPF 68.1.4.º] Base máxima propia de las obras e instalaciones de adecuación de la vivienda habitual
  de personas con discapacidad: los 12.080 € anuales de la redacción a 31 de diciembre de 2012, que no son
  los 9.040 € generales. -/
  baseMaximaObrasDeAdecuacion : Centimos := euros 12080
  deriving Repr, DecidableEq

/-- [Cataluña 613-1.1.a)] [Cataluña 613-1.1.b)] [Cataluña 613-1.2] Los tres porcentajes del artículo son
el 7,5 %, el 15 % y el 9 %. -/
theorem porcentajes_valor :
    ({ } : Parametros).porcentajeGeneralPB = 750 ∧
      ({ } : Parametros).porcentajeObrasDeAdecuacionPB = 1500 ∧
        ({ } : Parametros).porcentajeDelApartadoDosPB = 900 := by decide

/-- [Cataluña 613-1.2] Los umbrales del apartado 2 son 32 años, 183 días de paro y 30.000 € de base
imponible menos el mínimo. -/
theorem umbrales_valor :
    ({ } : Parametros).edadMaxima = 32 ∧ ({ } : Parametros).diasDeParo = 183 ∧
      ({ } : Parametros).limiteBaseImponibleMenosMinimo = euros 30000 := by decide

/-- [Cataluña 613-1.2] La fecha límite del acceso a la vivienda es el 30 de julio de 2011. -/
theorem fechaLimite_valor : ({ } : Parametros).fechaLimite = (⟨2011, 7, 30⟩ : Fecha) := rfl

/-- [LIRPF DT18.2] La base máxima general con la que se calcula el tramo autonómico es la del régimen
transitorio: 9.040 €. -/
theorem baseMaxima_valor : ({ } : Parametros).baseMaxima = euros 9040 := rfl

/-- [LIRPF 68.1.4.º] La base máxima de las obras de adecuación de la vivienda de personas con discapacidad
es de 12.080 €, y no los 9.040 € generales. -/
theorem baseMaximaObrasDeAdecuacion_valor :
    ({ } : Parametros).baseMaximaObrasDeAdecuacion = euros 12080 := rfl

/-! ## Modalidad de la inversión -/

/-- [Cataluña 613-1.1] Naturaleza de las cantidades satisfechas: las obras de adecuación de la vivienda
habitual de personas con discapacidad de la letra b) del apartado 1, que van al 15 %, o el resto de
inversiones del régimen transitorio, que van al 7,5 % o al 9 %. -/
inductive Modalidad where
  /-- [Cataluña 613-1.1.a)] Inversión en la vivienda habitual que no son obras de adecuación por
  discapacidad. -/
  | inversionEnLaViviendaHabitual
  /-- [Cataluña 613-1.1.b)] Obras e instalaciones de adecuación de la vivienda habitual de personas con
  discapacidad de [LIRPF 68.1.4.º]. -/
  | obrasDeAdecuacionPorDiscapacidad
  deriving Repr, DecidableEq

/-! ## Datos del contribuyente -/

/-- [Cataluña 613-1.2] Datos del contribuyente que el artículo comprueba: el acceso a la vivienda y su
fecha, las cuatro situaciones del apartado 2 y la base imponible menos el mínimo personal y familiar. -/
structure Datos where
  /-- [Cataluña 613-1.2] Fecha de adquisición de la vivienda habitual, si la hubo. -/
  fechaDeAdquisicion : Option Fecha := none
  /-- [Cataluña 613-1.2] Fecha en que se satisfacieron las cantidades para la construcción de la vivienda
  habitual, si el acceso fue por construcción. -/
  fechaDeLasCantidadesParaLaConstruccion : Option Fecha := none
  /-- [Cataluña 613-1.2.a)] Edad del contribuyente en la fecha de devengo del impuesto, en años
  cumplidos. -/
  edadEnElDevengo : Nat := 0
  /-- [Cataluña 613-1.2.b)] Días que el contribuyente estuvo en paro durante el ejercicio. -/
  diasEnParo : Nat := 0
  /-- [Cataluña 613-1.2.c)] Grado de discapacidad reconocido al contribuyente. -/
  gradoDiscapacidad : GradoDiscapacidad := .ninguna
  /-- [Cataluña 613-1.2.d)] Hijos que forman parte de la unidad familiar en la fecha de devengo, sea
  cual sea su edad. -/
  hijosEnLaUnidadFamiliar : Nat := 0
  /-- [Cataluña 613-1.2.d)] De esos hijos, los que dan derecho al mínimo por descendientes de [LIRPF 58.1];
  solo cuentan con la lectura restrictiva de `Criterios.hijoDeCualquierEdadBasta`. -/
  hijosQueDanDerechoAlMinimoPorDescendientes : Nat := 0
  /-- [Cataluña 613-1.2] Base imponible general del período. -/
  baseImponibleGeneral : Centimos := 0
  /-- [Cataluña 613-1.2] Base imponible del ahorro del período. -/
  baseImponibleAhorro : Centimos := 0
  /-- [Cataluña 613-1.2] Mínimo personal y familiar del contribuyente en la declaración, que incluye los
  5.550 € del mínimo del contribuyente de [LIRPF 57.1] y los mínimos por descendientes y ascendientes. -/
  minimoPersonalYFamiliar : Centimos := 0
  deriving Repr, DecidableEq

/-- [Cataluña 613-1.2] ¿La fecha recibida es anterior a la fecha límite del artículo? Sin fecha, no. -/
def anteriorALaFechaLimite (p : Parametros) : Option Fecha → Bool
  | none => false
  | some f => f.lt p.fechaLimite

/-- [Cataluña 613-1.2] ¿Adquirió el contribuyente la vivienda habitual antes del 30 de julio de 2011, o
satisfizo antes de esa fecha cantidades para su construcción? -/
def Datos.accedioAntesDeLaFechaLimite (d : Datos) (p : Parametros := {}) : Bool :=
  anteriorALaFechaLimite p d.fechaDeAdquisicion
    || anteriorALaFechaLimite p d.fechaDeLasCantidadesParaLaConstruccion

/-- [Cataluña 613-1.2.a)] ¿Tiene el contribuyente treinta y dos años o menos en la fecha de devengo? -/
def Datos.tieneLaEdadDelApartadoDos (d : Datos) (p : Parametros := {}) : Bool :=
  decide (d.edadEnElDevengo ≤ p.edadMaxima)

/-- [Cataluña 613-1.2.b)] ¿Estuvo el contribuyente en paro ciento ochenta y tres días o más durante el
ejercicio? -/
def Datos.tieneElParoDelApartadoDos (d : Datos) (p : Parametros := {}) : Bool :=
  decide (p.diasDeParo ≤ d.diasEnParo)

/-- [Cataluña 613-1.2.c)] ¿Tiene el contribuyente un grado de discapacidad igual o superior al 65 %? -/
def Datos.tieneLaDiscapacidadDelApartadoDos (d : Datos) (p : Parametros := {}) : Bool :=
  decide (d.gradoDiscapacidad = p.gradoDeDiscapacidadQueAbreElNueve)

/-- [Cataluña 613-1.2.d)] ¿Forma el contribuyente parte de una unidad familiar que incluye por lo menos
un hijo en la fecha de devengo? El cómputo del hijo se resuelve con
`Criterios.hijoDeCualquierEdadBasta`. -/
def Datos.tieneHijoEnLaUnidadFamiliar (d : Datos) (c : Criterios := {}) : Bool :=
  if c.hijoDeCualquierEdadBasta then decide (0 < d.hijosEnLaUnidadFamiliar)
  else decide (0 < d.hijosQueDanDerechoAlMinimoPorDescendientes)

/-- [Cataluña 613-1.2] ¿Concurre alguna de las cuatro situaciones del apartado 2: 32 años o menos, 183
días de paro, discapacidad igual o superior al 65 % o unidad familiar con un hijo? -/
def Datos.concurreAlgunaSituacion (d : Datos) (c : Criterios := {}) (p : Parametros := {}) : Bool :=
  d.tieneLaEdadDelApartadoDos p || d.tieneElParoDelApartadoDos p
    || d.tieneLaDiscapacidadDelApartadoDos p || d.tieneHijoEnLaUnidadFamiliar c

/-- [Cataluña 613-1.2] La suma de la base imponible general y la del ahorro, menos el mínimo personal y
familiar, sin resultado negativo: un mínimo mayor que la base deja el límite en cero y lo cumple. -/
def Datos.baseImponibleMenosMinimo (d : Datos) : Centimos :=
  restarSinNegativo (d.baseImponibleGeneral + d.baseImponibleAhorro) d.minimoPersonalYFamiliar

/-- [Cataluña 613-1.2] ¿La base imponible general más la del ahorro, menos el mínimo personal y familiar,
no excede de 30.000 €? -/
def Datos.dentroDelLimiteDeBase (d : Datos) (p : Parametros := {}) : Bool :=
  decide (d.baseImponibleMenosMinimo ≤ p.limiteBaseImponibleMenosMinimo)

/-- [Cataluña 613-1.2] Predicado del límite de base, con la misma lectura que
`Datos.dentroDelLimiteDeBase`. -/
def Datos.CumpleElLimiteDeBase (d : Datos) (p : Parametros := {}) : Prop :=
  d.dentroDelLimiteDeBase p = true

/-- El límite de base es decidible: compara dos importes en céntimos. -/
instance Datos.instDecidableCumpleElLimiteDeBase (d : Datos) (p : Parametros) :
    Decidable (d.CumpleElLimiteDeBase p) :=
  inferInstanceAs (Decidable (d.dentroDelLimiteDeBase p = true))

/-- [Cataluña 613-1.2] [Cataluña 613-1.2.a)] [Cataluña 613-1.2.b)] [Cataluña 613-1.2.c)]
[Cataluña 613-1.2.d)] ¿Procede el 9 %? Hacen falta las tres cosas: el acceso a la vivienda antes del 30
de julio de 2011, alguna de las cuatro situaciones del apartado 2 y la base imponible menos el mínimo sin
exceder de 30.000 €. -/
def Datos.procedeElNueve (d : Datos) (c : Criterios := {}) (p : Parametros := {}) : Bool :=
  d.accedioAntesDeLaFechaLimite p && d.concurreAlgunaSituacion c p && d.dentroDelLimiteDeBase p

/-- [Cataluña 613-1.2] Predicado del 9 %, con la misma lectura que `Datos.procedeElNueve`. -/
def Datos.ProcedeElNueve (d : Datos) (c : Criterios := {}) (p : Parametros := {}) : Prop :=
  d.procedeElNueve c p = true

/-- La procedencia del 9 % es decidible: es una conjunción de comparaciones sobre datos finitos. -/
instance Datos.instDecidableProcedeElNueve (d : Datos) (c : Criterios) (p : Parametros) :
    Decidable (d.ProcedeElNueve c p) :=
  inferInstanceAs (Decidable (d.procedeElNueve c p = true))

/-- [Cataluña 613-1.2.d)] Con la lectura literal, un hijo de cualquier edad basta: el modelo no le pone la
edad del mínimo por descendientes. -/
theorem tieneHijo_cualquierEdad (d : Datos) (h : 0 < d.hijosEnLaUnidadFamiliar) :
    d.tieneHijoEnLaUnidadFamiliar {} = true := by
  have h0 : decide (0 < d.hijosEnLaUnidadFamiliar) = true := decide_eq_true h
  simp [Datos.tieneHijoEnLaUnidadFamiliar, h0]

/-- [Cataluña 613-1.2.d)] Sin ningún hijo en la unidad familiar no hay situación del apartado, ni con la
lectura amplia ni con la restrictiva. -/
theorem noTieneHijo_sinHijos (d : Datos) (c : Criterios)
    (h : d.hijosEnLaUnidadFamiliar = 0)
    (h' : d.hijosQueDanDerechoAlMinimoPorDescendientes = 0) :
    d.tieneHijoEnLaUnidadFamiliar c = false := by
  have h0 : decide (0 < d.hijosEnLaUnidadFamiliar) = false := by simp [h]
  have h1 : decide (0 < d.hijosQueDanDerechoAlMinimoPorDescendientes) = false := by simp [h']
  unfold Datos.tieneHijoEnLaUnidadFamiliar
  split
  · simp [h0]
  · simp [h1]

/-- [Cataluña 613-1.2.d)] Con la lectura restrictiva, el hijo que no da derecho al mínimo por descendientes
no abre el 9 %. -/
theorem noTieneHijo_soloConHijosSinDerechoAlMinimo (d : Datos)
    (h : d.hijosQueDanDerechoAlMinimoPorDescendientes = 0) :
    d.tieneHijoEnLaUnidadFamiliar { hijoDeCualquierEdadBasta := false } = false := by
  have h0 : decide (0 < d.hijosQueDanDerechoAlMinimoPorDescendientes) = false := by simp [h]
  simp [Datos.tieneHijoEnLaUnidadFamiliar, h0]

/-- [Cataluña 613-1.2] La base imponible menos el mínimo es la suma de la base general y la del ahorro
menos el mínimo personal y familiar, con la resta truncada en cero de la aritmética de los naturales: el
modelo nunca produce una base negativa. -/
theorem baseImponibleMenosMinimo_eq_sub (d : Datos) :
    d.baseImponibleMenosMinimo =
      d.baseImponibleGeneral + d.baseImponibleAhorro - d.minimoPersonalYFamiliar := rfl

/-- [Cataluña 613-1.2] Si el mínimo personal y familiar supera la suma de las bases, el límite de 30.000 €
se compara con cero: un mínimo mayor que la base no deja fuera del 9 %. -/
theorem baseImponibleMenosMinimo_truncada (d : Datos)
    (h : d.baseImponibleGeneral + d.baseImponibleAhorro ≤ d.minimoPersonalYFamiliar) :
    d.baseImponibleMenosMinimo = 0 := by
  unfold Datos.baseImponibleMenosMinimo restarSinNegativo
  exact Nat.sub_eq_zero_of_le h

/-- [Cataluña 613-1.2] La procedencia del 9 % exige las tres condiciones del apartado 2 y del párrafo
siguiente: acceso a la vivienda antes del 30 de julio de 2011, alguna de las cuatro situaciones y el
límite de 30.000 €. Ninguna se puede saltar. -/
theorem procedeElNueve_exige (d : Datos) (c : Criterios) (p : Parametros)
    (h : d.procedeElNueve c p = true) :
    d.accedioAntesDeLaFechaLimite p = true ∧ d.concurreAlgunaSituacion c p = true ∧
      d.dentroDelLimiteDeBase p = true := by
  unfold Datos.procedeElNueve at h
  simp only [Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

/-! ## Porcentaje, base e importe -/

/-- [Cataluña 613-1.1.a)] [Cataluña 613-1.1.b)] [Cataluña 613-1.2] Porcentaje del tramo autonómico que
corresponde al contribuyente: el 15 % en las obras de adecuación de la vivienda de personas con
discapacidad y, en las demás inversiones, el 9 % si procede y el 7,5 % en otro caso. El criterio
`Criterios.elQuincePrevaleceSobreElNueve` decide si el 9 % desplaza al 15 % en las obras de adecuación. -/
def porcentaje (d : Datos) (m : Modalidad) (c : Criterios := {}) (p : Parametros := {}) :
    PuntosBasicos :=
  match m with
  | .obrasDeAdecuacionPorDiscapacidad =>
      if c.elQuincePrevaleceSobreElNueve then p.porcentajeObrasDeAdecuacionPB
      else if d.procedeElNueve c p then p.porcentajeDelApartadoDosPB
      else p.porcentajeObrasDeAdecuacionPB
  | .inversionEnLaViviendaHabitual =>
      if d.procedeElNueve c p then p.porcentajeDelApartadoDosPB else p.porcentajeGeneralPB

/-- [LIRPF DT18.2] [LIRPF 68.1.4.º] Base máxima de la deducción según la naturaleza de las cantidades
satisfechas: los 9.040 € del régimen transitorio y, para las obras e instalaciones de adecuación de la
vivienda habitual de personas con discapacidad, los 12.080 € de [LIRPF 68.1.4.º]. -/
def baseMaximaDeLaModalidad (m : Modalidad) (p : Parametros := {}) : Centimos :=
  match m with
  | .obrasDeAdecuacionPorDiscapacidad => p.baseMaximaObrasDeAdecuacion
  | .inversionEnLaViviendaHabitual => p.baseMaxima

/-- [LIRPF DT18.2] [LIRPF 68.1.4.º] [Cataluña 613-1] Base de la deducción del tramo autonómico: las
cantidades satisfechas en el ejercicio con la base máxima que corresponde a su naturaleza. [Cataluña
613-1] no fija base propia: la toma de [LIRPF DT18], que remite al art. 68.1 en su redacción a 31 de
diciembre de 2012. -/
def baseDeLaDeduccion (i : InversionViviendaHabitual) (m : Modalidad := .inversionEnLaViviendaHabitual)
    (p : Parametros := {}) : Centimos :=
  minCentimos i.importeSatisfecho (baseMaximaDeLaModalidad m p)

/-- [LIRPF DT18.2] En las inversiones que no son obras de adecuación la base del tramo autonómico es
exactamente la que el régimen transitorio ya formaliza en
`LeyEspanola.IRPF.Deducciones.baseInversionVivienda`: 9.040 € como máximo. -/
theorem baseDeLaDeduccion_eq_transitorio (i : InversionViviendaHabitual) :
    baseDeLaDeduccion i .inversionEnLaViviendaHabitual = baseInversionVivienda i := rfl

/-- [LIRPF DT18.2] [LIRPF 68.1.4.º] La base del tramo autonómico no supera la base máxima que corresponde a
la naturaleza de las cantidades: 9.040 € o, en las obras de adecuación, 12.080 €. -/
theorem baseDeLaDeduccion_le_baseMaxima (i : InversionViviendaHabitual) (m : Modalidad)
    (p : Parametros) : baseDeLaDeduccion i m p ≤ baseMaximaDeLaModalidad m p := by
  unfold baseDeLaDeduccion
  exact minCentimos_le_der _ _

/-- [LIRPF DT18] [Cataluña 613-1] La base del tramo autonómico nunca supera las cantidades satisfechas en
el ejercicio: la base máxima solo puede recortarla. -/
theorem baseDeLaDeduccion_le_cantidades (i : InversionViviendaHabitual) (m : Modalidad)
    (p : Parametros) : baseDeLaDeduccion i m p ≤ i.importeSatisfecho := by
  unfold baseDeLaDeduccion
  exact minCentimos_le_izq _ _

/-- [LIRPF 68.1.4.º] El tope de las obras de adecuación es propio: en cuanto se satisfacen los 12.080 €, la
base del tramo autonómico son esos 12.080 € y no los 9.040 € generales. -/
theorem baseDeLaDeduccion_obras_alcanzaSuTope (i : InversionViviendaHabitual) (p : Parametros)
    (h : p.baseMaximaObrasDeAdecuacion ≤ i.importeSatisfecho) :
    baseDeLaDeduccion i .obrasDeAdecuacionPorDiscapacidad p = p.baseMaximaObrasDeAdecuacion := by
  unfold baseDeLaDeduccion baseMaximaDeLaModalidad
  exact minCentimos_der _ _ h

/-- [Cataluña 613-1] Importe de la deducción del tramo autonómico: el porcentaje que corresponda sobre la
base del régimen transitorio de [LIRPF DT18], con el tope general o el de las obras de adecuación según la
modalidad. Es cero si el contribuyente no tiene derecho a la deducción por inversión en vivienda habitual
del régimen transitorio, que es la condición de entrada del artículo. -/
def importe (d : Datos) (i : InversionViviendaHabitual) (m : Modalidad)
    (c : Criterios := {}) (p : Parametros := {}) : Centimos :=
  if InversionViviendaHabitual.cumple i then
    aplicarPB (baseDeLaDeduccion i m p) (porcentaje d m c p)
  else 0

/-- [Cataluña 613-1.1.a)] [Cataluña 613-1.1.b)] [Cataluña 613-1.2] El porcentaje del artículo nunca pasa
del 15 % de las obras de adecuación, que es el más alto de los tres. -/
theorem porcentaje_le_quince (d : Datos) (m : Modalidad) (c : Criterios) :
    porcentaje d m c {} ≤ 1500 := by
  cases m with
  | obrasDeAdecuacionPorDiscapacidad =>
    cases hq : c.elQuincePrevaleceSobreElNueve <;>
      cases h9 : d.procedeElNueve c {} <;> simp [porcentaje, hq, h9]
  | inversionEnLaViviendaHabitual =>
    cases h9 : d.procedeElNueve c {} <;> simp [porcentaje, h9]

/-- [Cataluña 613-1.1.a)] [Cataluña 613-1.2] En las inversiones que no son obras de adecuación el
porcentaje es el 7,5 % o el 9 %, nunca más. -/
theorem porcentaje_inversion_le_nueve (d : Datos) (c : Criterios) :
    porcentaje d .inversionEnLaViviendaHabitual c {} ≤ 900 := by
  cases h9 : d.procedeElNueve c {} <;> simp [porcentaje, h9]

/-- [Cataluña 613-1.2] Sin el acceso a la vivienda antes del 30 de julio de 2011 no hay 9 %: queda el 7,5 %
general, por muy joven que sea el contribuyente y por pequeña que sea su base imponible. -/
theorem porcentaje_general_sin_fecha (d : Datos) (c : Criterios) (p : Parametros)
    (h : d.accedioAntesDeLaFechaLimite p = false) :
    porcentaje d .inversionEnLaViviendaHabitual c p = p.porcentajeGeneralPB := by
  simp [porcentaje, Datos.procedeElNueve, h]

/-- [Cataluña 613-1.2] Sin ninguna de las cuatro situaciones del apartado 2 no hay 9 %: queda el 7,5 %
general. -/
theorem porcentaje_general_sin_situacion (d : Datos) (c : Criterios) (p : Parametros)
    (h : d.concurreAlgunaSituacion c p = false) :
    porcentaje d .inversionEnLaViviendaHabitual c p = p.porcentajeGeneralPB := by
  simp [porcentaje, Datos.procedeElNueve, h]

/-- [Cataluña 613-1.2] Superado el límite de 30.000 € de base imponible menos el mínimo personal y familiar
no hay 9 %: queda el 7,5 % general. -/
theorem porcentaje_general_base_superada (d : Datos) (c : Criterios) (p : Parametros)
    (h : p.limiteBaseImponibleMenosMinimo < d.baseImponibleMenosMinimo) :
    porcentaje d .inversionEnLaViviendaHabitual c p = p.porcentajeGeneralPB := by
  have hd : d.dentroDelLimiteDeBase p = false := decide_eq_false (Nat.not_le.mpr h)
  simp [porcentaje, Datos.procedeElNueve, hd]

/-- [Cataluña 613-1.2] El 9 % exige las tres condiciones a la vez: si falta cualquiera de ellas el
porcentaje es el 7,5 % general. -/
theorem porcentaje_general_si_falta_alguna (d : Datos) (c : Criterios) (p : Parametros)
    (h : d.accedioAntesDeLaFechaLimite p = false ∨ d.concurreAlgunaSituacion c p = false ∨
      d.dentroDelLimiteDeBase p = false) :
    porcentaje d .inversionEnLaViviendaHabitual c p = p.porcentajeGeneralPB := by
  rcases h with h | h | h
  · exact porcentaje_general_sin_fecha d c p h
  · exact porcentaje_general_sin_situacion d c p h
  · simp [porcentaje, Datos.procedeElNueve, h]

/-- [Cataluña 613-1.1.b)] Con la lectura por defecto, las obras de adecuación de la vivienda de personas con
discapacidad van al 15 % aunque el contribuyente esté en una de las cuatro situaciones del apartado 2, y lo
hacen sobre su propia base máxima de 12.080 €. -/
theorem importe_obrasDeAdecuacion_quince (d : Datos) (i : InversionViviendaHabitual) (c : Criterios)
    (hq : c.elQuincePrevaleceSobreElNueve = true)
    (hi : InversionViviendaHabitual.cumple i = true) :
    importe d i .obrasDeAdecuacionPorDiscapacidad c {} =
      aplicarPB (baseDeLaDeduccion i .obrasDeAdecuacionPorDiscapacidad) 1500 := by
  simp [importe, porcentaje, hq, hi]

/-- [Cataluña 613-1] La deducción nunca supera el 15 % de la base del régimen transitorio, que es el
porcentaje máximo del artículo. -/
theorem importe_le_quince (d : Datos) (i : InversionViviendaHabitual) (m : Modalidad)
    (c : Criterios) : importe d i m c ≤ aplicarPB (baseDeLaDeduccion i m) 1500 := by
  unfold importe
  split
  · exact aplicarPB_mono _ (porcentaje_le_quince d m c)
  · exact Nat.zero_le _

/-- [Cataluña 613-1.2] Sin las cuatro situaciones del apartado 2 el tramo autonómico se queda en el 7,5 %
de la base, que es la parte autonómica del régimen transitorio ya formalizada en
`LeyEspanola.IRPF.Deducciones.deduccionViviendaAutonomica`. -/
theorem importe_coincide_con_el_transitorio (d : Datos) (i : InversionViviendaHabitual)
    (c : Criterios) (h : d.concurreAlgunaSituacion c {} = false) :
    importe d i .inversionEnLaViviendaHabitual c {} = deduccionViviendaAutonomica i := by
  have hp : porcentaje d .inversionEnLaViviendaHabitual c {} =
      ({ } : Parametros).porcentajeGeneralPB :=
    porcentaje_general_sin_situacion d c {} h
  simp [importe, hp, baseDeLaDeduccion, baseMaximaDeLaModalidad, baseInversionVivienda,
    deduccionViviendaAutonomica]

/-- [Cataluña 613-1.2] Sin derecho a la deducción por inversión en vivienda habitual del régimen transitorio
no hay tramo autonómico, por muchas cantidades que se hayan satisfecho. -/
theorem importe_eq_cero_sinDerecho (d : Datos) (i : InversionViviendaHabitual) (m : Modalidad)
    (c : Criterios) (p : Parametros) (h : InversionViviendaHabitual.cumple i = false) :
    importe d i m c p = 0 := by
  simp [importe, h]

/-! ## Tributación conjunta -/

/-- [Cataluña 613-1.2] Un contribuyente de la declaración con su inversión en la vivienda habitual. -/
structure Contribuyente where
  /-- [Cataluña 613-1.2] Datos del contribuyente. -/
  datos : Datos := {}
  /-- [LIRPF DT18.1] Inversión del régimen transitorio. -/
  inversion : InversionViviendaHabitual := {}
  /-- [Cataluña 613-1.1] Naturaleza de las cantidades satisfechas. -/
  modalidad : Modalidad := .inversionEnLaViviendaHabitual
  deriving Repr, DecidableEq

/-- [Cataluña 613-1.2] Declaración del impuesto: los contribuyentes que realizaron inversiones en la
vivienda habitual durante el ejercicio. -/
structure Declaracion where
  /-- [Cataluña 613-1.2] Los contribuyentes con derecho a la deducción por haber realizado inversiones en
  la vivienda habitual durante el ejercicio. -/
  contribuyentes : List Contribuyente := []
  deriving Repr, DecidableEq

/-- [Cataluña 613-1.2] Importes individuales de la declaración: el límite de 30.000 € se computa para cada
contribuyente con su propia base imponible menos el mínimo, sin sumar las bases de los cónyuges. -/
def Declaracion.importesPorContribuyente (ds : Declaracion) (c : Criterios := {})
    (p : Parametros := {}) : List Centimos :=
  ds.contribuyentes.map (fun x => importe x.datos x.inversion x.modalidad c p)

/-- [Cataluña 613-1.2] Importe de la declaración: la suma de los importes individuales. En la tributación
conjunta cada contribuyente aplica su porcentaje sobre su base, de modo que uno puede quedarse en el 7,5 %
mientras el otro aplica el 9 %. -/
def Declaracion.totalDelTramoAutonomico (ds : Declaracion) (c : Criterios := {})
    (p : Parametros := {}) : Centimos :=
  (ds.importesPorContribuyente c p).sum

/-- [Cataluña 613-1.2] El importe de la declaración es la suma de los importes individuales, no el
porcentaje de una base agregada. -/
theorem Declaracion.totalDelTramoAutonomico_eq_suma (ds : Declaracion) (c : Criterios) (p : Parametros) :
    ds.totalDelTramoAutonomico c p = (ds.importesPorContribuyente c p).sum := rfl

/-- [Cataluña 613-1.2] Una declaración sin contribuyentes que hayan invertido no da deducción. -/
theorem Declaracion.totalDelTramoAutonomico_vacia (c : Criterios) (p : Parametros) :
    ({} : Declaracion).totalDelTramoAutonomico c p = 0 := rfl

/-- [Cataluña 613-1.2] El importe de una declaración con un solo contribuyente es el importe de ese
contribuyente: la suma de la conjunta no añade nada por sí misma. -/
theorem Declaracion.totalDelTramoAutonomico_unico (x : Contribuyente) (c : Criterios) (p : Parametros) :
    ({ contribuyentes := [x] } : Declaracion).totalDelTramoAutonomico c p =
      importe x.datos x.inversion x.modalidad c p := rfl

/-- [Cataluña 613-1] Cada contribuyente de la declaración lleva su propio tope del 15 %, también en la
tributación conjunta: el porcentaje máximo del artículo se aplica a la base de cada uno, con la base máxima
de su modalidad. -/
theorem importesPorContribuyente_le_quince (cs : List Contribuyente) (c : Criterios) :
    (cs.map (fun x => importe x.datos x.inversion x.modalidad c)).sum
      ≤ (cs.map (fun x => aplicarPB (baseDeLaDeduccion x.inversion x.modalidad) 1500)).sum := by
  induction cs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (importe_le_quince x.datos x.inversion x.modalidad c) ih

/-- [Cataluña 613-1.2] El importe de la declaración nunca supera el 15 % de la base de cada contribuyente,
sumado: el tope del artículo se aplica contribuyente a contribuyente, no a la base agregada. -/
theorem Declaracion.totalDelTramoAutonomico_le_quince (ds : Declaracion) (c : Criterios) :
    ds.totalDelTramoAutonomico c {} ≤ (ds.contribuyentes.map
      (fun x => aplicarPB (baseDeLaDeduccion x.inversion x.modalidad) 1500)).sum :=
  importesPorContribuyente_le_quince ds.contribuyentes c

/-! ## Comprobaciones -/

/-- Contribuyente de los casos comprobados: vivienda adquirida el 1 de mayo de 2010, 30 años en la fecha de
devengo y base imponible dentro del límite de 30.000 €. -/
def contribuyenteDeLosCasos : Datos :=
  { fechaDeAdquisicion := some ⟨2010, 5, 1⟩, edadEnElDevengo := 30,
    baseImponibleGeneral := euros 20000, minimoPersonalYFamiliar := euros 5550 }

/-- Inversión de los casos comprobados: 9.040 € satisfechos, que es la base máxima general del régimen
transitorio de [LIRPF DT18]. -/
def inversionDeLosCasos : InversionViviendaHabitual :=
  { importeSatisfecho := euros 9040 }

/-- [Cataluña 613-1.2] Contribuyente con 30.000 € justos de base imponible menos el mínimo personal y
familiar: está dentro del límite. -/
def datosJustoEnElLimite : Datos :=
  { contribuyenteDeLosCasos with
    baseImponibleGeneral := euros 40000
    minimoPersonalYFamiliar := euros 10000 }

/-- [Cataluña 613-1.2] Contribuyente con 30.001 € de base imponible menos el mínimo personal y familiar:
está fuera del límite. -/
def datosPorEncimaDelLimite : Datos :=
  { contribuyenteDeLosCasos with
    baseImponibleGeneral := euros 40000
    minimoPersonalYFamiliar := euros 9999 }

/-- [Cataluña 613-1.2] Contribuyente que satisfizo en 2009 cantidades para construir la vivienda habitual y
tiene 32 años: la otra rama de la primera frase del apartado 2. -/
def datosPorConstruccion : Datos :=
  { contribuyenteDeLosCasos with
    fechaDeLasCantidadesParaLaConstruccion := some ⟨2009, 3, 15⟩
    fechaDeAdquisicion := none
    edadEnElDevengo := 32 }

/-- [Cataluña 613-1.2] Contribuyente con 25.000 € de base imponible general y 6.000 € de base del ahorro, sin
mínimo personal y familiar: la suma supera los 30.000 € aunque la base general sola no. -/
def datosConAhorroQueSuperaElLimite : Datos :=
  { contribuyenteDeLosCasos with
    baseImponibleGeneral := euros 25000
    baseImponibleAhorro := euros 6000
    minimoPersonalYFamiliar := 0 }

/-- [Cataluña 613-1.2] Contribuyente con una base imponible menor que el mínimo personal y familiar. -/
def datosConBaseMenorQueElMinimo : Datos :=
  { contribuyenteDeLosCasos with
    baseImponibleGeneral := euros 3000 }

/-- [Cataluña 613-1.2] Contribuyente de la declaración conjunta que está fuera del límite. -/
def contribuyenteFueraDelLimite : Contribuyente :=
  { datos := datosPorEncimaDelLimite, inversion := inversionDeLosCasos }

/-- [Cataluña 613-1.2] Contribuyente de la declaración conjunta que está dentro del límite. -/
def contribuyenteDentroDelLimite : Contribuyente :=
  { datos := datosJustoEnElLimite, inversion := inversionDeLosCasos }

/-- [Cataluña 613-1.2] Declaración conjunta de los dos contribuyentes anteriores: el primero supera el límite
de 30.000 € y el segundo no. -/
def declaracionConjunta : Declaracion :=
  { contribuyentes := [contribuyenteFueraDelLimite, contribuyenteDentroDelLimite] }

/-- [Cataluña 613-1.1.a)] Base de 9.040 € y contribuyente de 40 años: el 7,5 % general son 678 €. -/
example :
    importe { contribuyenteDeLosCasos with edadEnElDevengo := 40, fechaDeAdquisicion := none }
      inversionDeLosCasos .inversionEnLaViviendaHabitual = euros 678 := by decide

/-- [Cataluña 613-1.2] El mismo contribuyente con 30 años y la vivienda adquirida antes del 30 de julio de
2011 aplica el 9 %: 813,60 €. -/
example :
    importe contribuyenteDeLosCasos inversionDeLosCasos .inversionEnLaViviendaHabitual =
      eurosC 813 60 := by decide

/-- [Cataluña 613-1.2] El 9 % de la base máxima son 813,60 € y el 7,5 % 678 €: la diferencia entre los dos
tramos autonómicos es de 135,60 €. -/
example :
    importe contribuyenteDeLosCasos inversionDeLosCasos .inversionEnLaViviendaHabitual
        - importe { contribuyenteDeLosCasos with edadEnElDevengo := 40, fechaDeAdquisicion := none }
            inversionDeLosCasos .inversionEnLaViviendaHabitual =
      eurosC 135 60 := by decide

/-- [Cataluña 613-1.1.b)] Las obras de adecuación de la vivienda de personas con discapacidad van al 15 %:
1.356 € sobre los 9.040 € satisfechos, que no llegan al tope propio de 12.080 €. -/
example :
    importe { contribuyenteDeLosCasos with edadEnElDevengo := 40, fechaDeAdquisicion := none }
      { inversionDeLosCasos with obrasORehabilitacion := true, obrasTerminadasAntes2017 := true }
      .obrasDeAdecuacionPorDiscapacidad = euros 1356 := by decide

/-- [LIRPF 68.1.4.º] [Cataluña 613-1.1.b)] El tope de las obras de adecuación es 12.080 €, no 9.040 €: con
20.000 € satisfechos la base son 12.080 € y el 15 % son 1.812 €. -/
example :
    importe { contribuyenteDeLosCasos with edadEnElDevengo := 40, fechaDeAdquisicion := none }
      { inversionDeLosCasos with
        obrasORehabilitacion := true
        obrasTerminadasAntes2017 := true
        importeSatisfecho := euros 20000 }
      .obrasDeAdecuacionPorDiscapacidad = euros 1812 := by decide

/-- [LIRPF 68.1.4.º] La base de las obras de adecuación no se queda en el tope general de 9.040 €. -/
example :
    baseDeLaDeduccion { importeSatisfecho := euros 20000 } .obrasDeAdecuacionPorDiscapacidad =
      euros 12080 := by decide

/-- [Cataluña 613-1.2.d)] Con un hijo en la unidad familiar y 45 años el 9 % viene de la letra d). -/
example :
    importe { contribuyenteDeLosCasos with edadEnElDevengo := 45, hijosEnLaUnidadFamiliar := 1 }
      inversionDeLosCasos .inversionEnLaViviendaHabitual = eurosC 813 60 := by decide

/-- [Cataluña 613-1.2.d)] Con la lectura restrictiva del criterio, un hijo que no da derecho al mínimo por
descendientes no abre el 9 %. -/
example :
    importe { contribuyenteDeLosCasos with edadEnElDevengo := 45, hijosEnLaUnidadFamiliar := 1 }
      inversionDeLosCasos .inversionEnLaViviendaHabitual { hijoDeCualquierEdadBasta := false } =
      euros 678 := by decide

/-- [Cataluña 613-1.2.b)] Ciento ochenta y tres días de paro abren el 9 % y ciento ochenta y dos no. -/
example :
    importe { contribuyenteDeLosCasos with edadEnElDevengo := 45, diasEnParo := 183 }
      inversionDeLosCasos .inversionEnLaViviendaHabitual = eurosC 813 60 := by decide

example :
    importe { contribuyenteDeLosCasos with edadEnElDevengo := 45, diasEnParo := 182 }
      inversionDeLosCasos .inversionEnLaViviendaHabitual = euros 678 := by decide

/-- [Cataluña 613-1.2.c)] Una discapacidad igual o superior al 65 % abre el 9 %; el grado del 33 % no. -/
example :
    importe { contribuyenteDeLosCasos with edadEnElDevengo := 45, gradoDiscapacidad := .grado65OMas }
      inversionDeLosCasos .inversionEnLaViviendaHabitual = eurosC 813 60 := by decide

example :
    importe { contribuyenteDeLosCasos with edadEnElDevengo := 45, gradoDiscapacidad := .grado33 }
      inversionDeLosCasos .inversionEnLaViviendaHabitual = euros 678 := by decide

/-- [Cataluña 613-1.2] La fecha límite es el 30 de julio de 2011: la adquisición del día 29 abre el 9 % y la
del mismo día 30 no, porque el precepto dice «antes». -/
example :
    importe { contribuyenteDeLosCasos with fechaDeAdquisicion := some ⟨2011, 7, 29⟩ }
      inversionDeLosCasos .inversionEnLaViviendaHabitual = eurosC 813 60 := by decide

example :
    importe { contribuyenteDeLosCasos with fechaDeAdquisicion := some ⟨2011, 7, 30⟩ }
      inversionDeLosCasos .inversionEnLaViviendaHabitual = euros 678 := by decide

/-- [Cataluña 613-1.2] Las cantidades satisfechas para la construcción antes del 30 de julio de 2011 abren
el 9 % igual que la adquisición. -/
example :
    importe datosPorConstruccion inversionDeLosCasos .inversionEnLaViviendaHabitual =
      eurosC 813 60 := by decide

/-- [Cataluña 613-1.2] Los 32 años son el máximo: con 33 años y sin otra situación el porcentaje es el
7,5 %. -/
example :
    importe { contribuyenteDeLosCasos with edadEnElDevengo := 33 } inversionDeLosCasos
      .inversionEnLaViviendaHabitual = euros 678 := by decide

/-- [Cataluña 613-1.2] Con 30.000 € de base imponible menos el mínimo se aplica el 9 %; con 30.001 € decae
al 7,5 %. -/
example :
    importe datosJustoEnElLimite inversionDeLosCasos .inversionEnLaViviendaHabitual =
      eurosC 813 60 := by decide

example :
    importe datosPorEncimaDelLimite inversionDeLosCasos .inversionEnLaViviendaHabitual =
      euros 678 := by decide

/-- [Cataluña 613-1.2] La base que se compara con los 30.000 € es la suma de la base imponible general y la
del ahorro: 25.000 € de general no pasan del límite, pero con 6.000 € de ahorro sí. -/
example :
    importe datosConAhorroQueSuperaElLimite inversionDeLosCasos .inversionEnLaViviendaHabitual =
      euros 678 := by decide

/-- [Cataluña 613-1.2] Una base imponible menor que el mínimo personal y familiar deja el límite en cero y no
impide el 9 %: el modelo no produce una base negativa. -/
example :
    importe datosConBaseMenorQueElMinimo inversionDeLosCasos .inversionEnLaViviendaHabitual =
      eurosC 813 60 := by decide

/-- [Cataluña 613-1.2] En la declaración conjunta el límite se computa para cada contribuyente: el primero,
con 30.001 € de base imponible menos el mínimo, se queda en el 7,5 % (678 €), y el segundo, con 30.000 €,
aplica el 9 % (813,60 €); suman 1.491,60 €. -/
example : declaracionConjunta.totalDelTramoAutonomico = eurosC 1491 60 := by decide

/-- [Cataluña 613-1.2] La declaración conjunta no suma las bases ni comparte el límite: los importes
individuales son 678 € y 813,60 €, no el 9 % ni el 7,5 % de una base agregada. -/
example : declaracionConjunta.importesPorContribuyente = [euros 678, eurosC 813 60] := by decide

/-- [Cataluña 613-1] Sin derecho al régimen transitorio de [LIRPF DT18] no hay tramo autonómico. -/
example :
    importe contribuyenteDeLosCasos
      { inversionDeLosCasos with practicoDeduccionAntes2013 := false }
      .inversionEnLaViviendaHabitual = 0 := by decide

/-- [Cataluña 613-1] La deducción se calcula sobre la base máxima general de 9.040 €: con 20.000 €
satisfechos el 7,5 % sigue siendo 678 €. -/
example :
    importe { contribuyenteDeLosCasos with edadEnElDevengo := 40, fechaDeAdquisicion := none }
      { importeSatisfecho := euros 20000 } .inversionEnLaViviendaHabitual = euros 678 := by decide

/-- [Cataluña 613-1] Con 4.000 € satisfechos la base es la cantidad entera y el 7,5 % son 300 €. -/
example :
    importe { contribuyenteDeLosCasos with edadEnElDevengo := 40, fechaDeAdquisicion := none }
      { importeSatisfecho := euros 4000 } .inversionEnLaViviendaHabitual = euros 300 := by decide

/-- [LIRPF DT18.2] La base del tramo autonómico es la del régimen transitorio, también en los casos. -/
example : baseDeLaDeduccion { importeSatisfecho := euros 20000 } = euros 9040 := by decide

/-- [Cataluña 613-1.2] La procedencia del 9 % es decidible y se comprueba con `decide`. -/
example : contribuyenteDeLosCasos.ProcedeElNueve := by decide

example :
    ¬({ contribuyenteDeLosCasos with fechaDeAdquisicion := some ⟨2011, 7, 30⟩ } : Datos).ProcedeElNueve :=
  by decide

/-- [Cataluña 613-1.2.d)] El hijo de cualquier edad basta con la lectura por defecto y no basta con la
restrictiva. -/
example : ({ hijosEnLaUnidadFamiliar := 1 } : Datos).tieneHijoEnLaUnidadFamiliar {} = true := by decide

example :
    ({ hijosEnLaUnidadFamiliar := 1 } : Datos).tieneHijoEnLaUnidadFamiliar
      { hijoDeCualquierEdadBasta := false } = false := by decide

/-! ## Propuestas para el núcleo -/

/-!
`minCentimos` y `aplicarPB` viven en `LeyEspanola.IRPF.Tipos`, pero sus cotas
(`minCentimos_le_izq`, `minCentimos_le_der`, `minCentimos_der`, `aplicarPB_mono`,
`aplicarPB_monoBase`) se redefinen o se importan módulo a módulo desde
`LeyEspanola.IRPF.Deducciones`; los módulos autonómicos de vivienda habitual
(`DeduccionesIRPFMurciaVivienda`, `IRPFAndaluciaConceptos` y este) repiten la misma aritmética.
Cuando un cuarto módulo las necesite, deberían subir a `Nucleo/` con el resto del vocabulario común.

El límite de 30.000 € de la base imponible general más la del ahorro menos el mínimo personal y familiar
y su cómputo individual en la tributación conjunta también aparecen, con cifras distintas, en los arts.
612-3.3 y 612-11 catalanes y en las deducciones de otras comunidades: un `LimiteDeBaseImponibleMenosMinimo`
común —con su regla individual o de unidad familiar— evitaría repetir la definición y la instancia
`Decidable` en cada módulo.
-/

end LeyEspanola.Territorial.DeduccionesIRPFCatalunaViviendaHabitual
