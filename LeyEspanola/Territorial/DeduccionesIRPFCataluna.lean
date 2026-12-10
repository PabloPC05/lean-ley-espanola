import LeyEspanola.IRPF.Tipos
import LeyEspanola.IRPF.Deducciones

/-!
# IRPF de Cataluña: deducciones de la cuota íntegra autonómica

Decreto Legislativo 1/2024, de 12 de marzo, por el que se aprueba el libro sexto del Código tributario
de Catalunya (`BOE-A-2024-6951`), texto consolidado cuya última actualización se publicó el 13 de
julio de 2026. Se formaliza el catálogo de las principales deducciones de la cuota íntegra
autonómica —los arts. 612-1 a 612-9 del capítulo II del título I— y se registran como no formalizados
los arts. 612-10 a 612-15 del mismo capítulo y el art. 613-1 del capítulo III, con su cuantía y el
motivo de la omisión.

Citas que se abrevian en los docstrings ([LIRPF] es la del repositorio, `BOE-A-2006-20764`):

* [Cataluña 612-1] … [Cataluña 613-1]: libro sexto del Código tributario de Catalunya
  (`BOE-A-2024-6951`), con las redacciones que resultan del art. 3 del Decreto-ley 5/2025, de 25 de
  marzo (`BOE-A-2025-10270`), y de la disposición final 3 de la Ley 8/2025, de 30 de julio
  (`BOE-A-2025-16833`), ambas con efectos de 1 de enero de 2025.
* [LIRPF 68.1.1.º]: art. 68.1 de la Ley 35/2006, del IRPF, que excluye de la base estatal de la
  deducción por inversión en empresas de nueva o reciente creación las cantidades sobre las que se
  practica una deducción autonómica.

Formalizado:

* el nacimiento, la adopción y el acogimiento ([Cataluña 612-1]): 300 € en la declaración conjunta de
  los progenitores y en la del progenitor de familia monoparental, 150 € por progenitor en la
  declaración individual, la extensión al acogimiento familiar de personas menores de edad acordado
  conforme a la Ley 14/2010, de 27 de mayo, del apartado 2, y la incompatibilidad entre adopción y
  acogimiento del apartado 3;
* la viudedad ([Cataluña 612-2]): 150 € en la declaración del ejercicio en que el contribuyente queda
  viudo y en los dos inmediatamente posteriores, y 300 € si tiene a su cargo descendientes que
  computen a efectos del mínimo por descendientes;
* el alquiler de la vivienda habitual ([Cataluña 612-3]): el 10 % de las cantidades satisfechas, con
  tope de 500 € —1.000 € para familias numerosas o monoparentales—, las cuatro situaciones
  personales de la letra a) del apartado 1 (35 años o menos en la fecha de devengo, 183 días o más
  en paro, discapacidad del 65 % o más, viudedad a partir de 65 años), el límite de la base
  imponible general más la del ahorro menos el mínimo personal y familiar —30.000 €, y 45.000 € en
  la unidad familiar del apartado 3—, la no acumulación del apartado 4, el reparto entre varios
  declarantes de una misma vivienda del apartado 5, la remisión a la Ley 40/2003 del apartado 6, la
  identificación del arrendador con su número de identificación fiscal del apartado 7, la información
  de las entidades gestoras de la Seguridad Social del apartado 8 y la justificación documental del
  apartado 9, con las dos redacciones del precepto: la vigente de 2025 y la original de 2024 (300 €,
  600 €, 32 años, 20.000 € y 30.000 €, y el requisito de que el alquiler exceda del 10 % de los
  rendimientos netos);
* la rehabilitación de la vivienda habitual ([Cataluña 612-4]): 1,5 % de las cantidades satisfechas,
  con base máxima de 9.040 € anuales;
* los intereses de los préstamos de la Agencia de Gestión de Ayudas Universitarias e Investigación
  para estudios de máster y de doctorado ([Cataluña 612-5]);
* los donativos de fomento de la lengua catalana u occitana ([Cataluña 612-6]: 15 %, con el límite
  del 10 % de la cuota íntegra autonómica), de investigación científica y desarrollo e innovación
  tecnológicos ([Cataluña 612-7]: 30 %, con el límite del 10 % y la regla de que la suma con la
  deducción estatal de donativos no supere el 100 %) y en beneficio del medio ambiente, la
  conservación del patrimonio natural y la custodia del territorio ([Cataluña 612-8]: 15 %, con el
  límite del 5 %);
* la inversión de un ángel inversor ([Cataluña 612-9]): 40 % —50 % si la sociedad la han creado o
  participan universidades o centros de investigación— con tope de 12.000 € por persona contribuyente,
  que en la declaración conjunta se aplica a cada una de ellas, la participación máxima del 35 %, los
  seis requisitos de la entidad del apartado 2.b), las condiciones del contribuyente y de la operación
  de los apartados 2.c) a 2.f), la pérdida del beneficio con intereses de demora del apartado 3 y su
  relación con la base estatal del art. 68.1 de la LIRPF;
* la función agregadora `totalDeduccionesCataluna`, que suma las siete deducciones anteriores para un
  mismo contribuyente, con las comprobaciones de que ninguna de ellas supera su tope y de que el
  total no baja de cada componente.

Interpretación: la letra a del apartado 1 del art. 612-3 y el apartado 2 describen situaciones
personales alternativas, y el apartado 4 dice que la deducción «solo puede aplicarse una vez, con
independencia de que en un mismo sujeto pasivo puedan concurrir más de una» de las circunstancias de
la letra a). El modelo las trata como una disyunción y no como una suma.
Caso: contribuyente de 30 años que además ha estado 200 días en paro y tiene reconocido un grado de
discapacidad del 70 %: la deducción es una sola —el 10 % con su tope— y no el triple.
Fuente: [Cataluña 612-3.4] (BOE-A-2024-6951).

Interpretación: el art. 612-1 da un importe «por nacimiento o adopción de un hijo o de una hija», en
singular, de modo que el importe se aplica a cada hijo nacido, adoptado o acogido en el período
impositivo. El texto no dice «por cada uno», pero el precepto se numera por hijo y no por período.
Caso: dos hijos nacidos en el ejercicio, declaración conjunta de los progenitores: 600 € y no 300 €.
Fuente: [Cataluña 612-1.1.a)] (BOE-A-2024-6951): «En la declaración conjunta de los progenitores, la
deducción es de 300 euros» por «nacimiento o adopción de un hijo o de una hija».

Simplificación: el tope del apartado 1 de los arts. 612-6 a 612-8 se calcula sobre la cuota íntegra
autonómica del ejercicio, que el modelo recibe como dato; no se modela la formación de esa cuota, que
depende de la escala del art. 611-1 y del mínimo del art. 611-2, formalizados en
`LeyEspanola.Territorial.IRPFAutonomico`.
Caso: donativo de 1.000 € a una entidad de fomento de la lengua con una cuota íntegra autonómica de
6.000 €: el 15 % son 150 €, por debajo del límite del 10 % de la cuota (600 €), y la deducción es de
150 €; con una cuota de 1.000 € el límite baja a 100 € y la deducción se queda en 100 €.
Fuente: [Cataluña 612-6.1] y [Cataluña 612-7.1] (BOE-A-2024-6951).

Simplificación: los requisitos que el texto confía a un censo administrativo, a una escritura pública
o a un deber de información a la Agencia Tributaria de Cataluña se reciben como datos ya verificados.
Caso: una entidad que fomenta la lengua catalana pero no figura en el censo del departamento de
política lingüística queda fuera de la deducción por el apartado 1 del art. 612-6; el modelo no la
distingue porque recibe la condición ya comprobada y solo cuantifica el donativo.
Fuente: [Cataluña 612-6.1] (censo de entidades), [Cataluña 612-6.2] (lista de donantes a la Agencia
Tributaria de Cataluña) y [Cataluña 612-9.2.d)] (escritura pública) (BOE-A-2024-6951).

Simplificación: la «justificación documental adecuada y suficiente de los presupuestos de hecho y de
los requisitos» que condiciona las deducciones de los arts. 612-3.9, 612-5.2, 612-6.2, 612-7.2 y
612-8.2, la identificación del arrendador con su número de identificación fiscal del art. 612-3.7 y la
condición de familia numerosa que el art. 612-3.6 remite a la Ley 40/2003 se reciben como hechos ya
acreditados ante la administración tributaria; el modelo cuantifica las deducciones sin condicionarlas
a la prueba.
Caso: quien satisface 4.500 € de alquiler con 34 años, con una base imponible menos el mínimo de
15.000 € y sin haber hecho constar el número de identificación fiscal del arrendador en la
autoliquidación obtiene en el modelo los 450 € del art. 612-3.1; en la aplicación del tributo la
deducción queda condicionada al apartado 9 y a la identificación del apartado 7, que el módulo no echa
en falta.
Fuente: [Cataluña 612-3.6] (Ley 40/2003, de 18 de noviembre, de protección a las familias numerosas),
[Cataluña 612-3.7], [Cataluña 612-3.9], [Cataluña 612-5.2], [Cataluña 612-6.2], [Cataluña 612-7.2] y
[Cataluña 612-8.2] (BOE-A-2024-6951).

Simplificación: el tope del 100 % del art. 612-7.1 —la suma de la deducción autonómica por donativos a
la investigación con la deducción estatal por donativos de la Ley 49/2002— no se resta en
`importeDonativosCataluna`, que suma las tres deducciones autonómicas con su límite de cuota; se
comprueba fuera del módulo con `sumaDonativosConElEstadoAdmisible`. Tampoco se modela la cláusula común
de los arts. 612-6.1, 612-7.1 y 612-8.1, que permite aplicar la deducción «junto con la reducción
porcentual que corresponda sobre el importe total de las deducciones de la cuota establecidas por la
Ley del Estado», cuya cuantía depende de la liquidación estatal.
Caso: donativo de 1.000 € a la investigación con una cuota íntegra autonómica de 6.000 € y una
deducción estatal del 80 % de la misma aportación: el modelo da 300 € por el art. 612-7.1 y no advierte
de que el 30 % autonómico más el 80 % estatal supera el 100 % del precepto, mientras que
`sumaDonativosConElEstadoAdmisible 8000` devuelve `false`, de modo que la comprobación queda en manos de
quien liquide.
Fuente: [Cataluña 612-6.1], [Cataluña 612-7.1] y [Cataluña 612-8.1] (BOE-A-2024-6951); Ley 49/2002, de
23 de diciembre, de régimen fiscal de las entidades sin fines lucrativos y de los incentivos fiscales
al mecenazgo, art. 20.

Simplificación: el redondeo es el truncamiento al céntimo de `LeyEspanola.IRPF.Tipos`, con división
entera, y no el redondeo al céntimo más próximo de la Ley 46/1998. No cambia ningún umbral ni tope.
Caso: donativo de 3,33 € al 15 %: `333 * 1500 / 10000` da 49 céntimos y el redondeo simétrico daría 50.
Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11.

No formalizado:

- [Cataluña 612-10] no formalizado: su importe es la diferencia positiva entre la cuota íntegra
  autonómica y la cuota íntegra estatal del contribuyente obligado a declarar por tener más de un
  pagador de rendimientos del trabajo, de modo que no fija una cuantía propia sino el resultado de las
  dos liquidaciones, y no se aplica a quien puede acogerse al procedimiento especial de retenciones del
  art. 89.A) del Reglamento del IRPF (RD 439/2007).
- [Cataluña 612-11] no formalizado: la deducción por alquiler de las víctimas de violencia machista,
  añadida con efectos de 1 de enero de 2025 por el art. 3.4 del Decreto-ley 5/2025, es una modalidad
  del alquiler con cuantía propia —el 20 %, hasta 1.000 €, elevado al 25 % y 1.200 € si hay
  discapacidad del 65 % o más o algún hijo menor de edad a cargo, con una base imponible menos el
  mínimo de 30.000 € y un máximo de tres ejercicios consecutivos— que exige acreditar la condición de
  víctima por la Ley 5/2008, de 24 de abril; este módulo formaliza el alquiler general del art. 612-3 y
  no la modalidad de las víctimas.
- [Cataluña 612-12] no formalizado: la deducción por aportaciones a sociedades cooperativas agrarias y
  de vivienda —el 20 % de las aportaciones, con el límite de 3.000 € por ejercicio, añadida por el
  art. 3.5 del Decreto-ley 5/2025— exige la inscripción de la cooperativa en el Registro de
  cooperativas de la Generalitat, una certificación de la cooperativa y el mantenimiento de la
  aportación durante cinco años, requisitos que este módulo no reproduce.
- [Cataluña 612-13] no formalizado: la ayuda por la talidomida se deduce aplicando los tipos medios de
  gravamen al importe de la ayuda pública integrada en la base liquidable, de modo que su cuantía
  depende de la tarifa y no de un porcentaje propio; el precepto, añadido por la Ley 11/2026, se
  aplica a las ayudas de 2023 y ejercicios sucesivos y exige instar la rectificación en las
  autoliquidaciones de 2023 a 2025.
- [Cataluña 612-14] no formalizado: la deducción por inversiones no productivas y por prevención de
  incendios de los titulares de terrenos forestales con instrumento de ordenación forestal aprobado y
  vigente —el 15 %, con el límite del 5 % de la cuota íntegra autonómica, añadida por la Ley 11/2026—
  exige un certificado del Centro de la Propiedad Forestal, que este módulo recibe como requisito ya
  verificado y no formaliza.
- [Cataluña 612-15] no formalizado: la deducción de 250 € por cada persona de la unidad familiar con
  enfermedad celíaca diagnosticada, añadida por la Ley 11/2026, se prorratea entre los contribuyentes
  con derecho y su entrada en vigor está condicionada a que el Gobierno no apruebe antes del 31 de
  diciembre de 2026 el sistema específico de ayudas para compensar el sobrecoste alimentario de la
  enfermedad celíaca (disposición final 8.2 de la Ley 11/2026); el módulo no formaliza ayudas cuya
  vigencia es condicional.
- [Cataluña 613-1] no formalizado: el tramo autonómico de la deducción por inversión en la vivienda
  habitual se aplica a la inversión en vivienda y no a las cantidades satisfechas en el alquiler, y
  depende del régimen transitorio de la disposición transitoria decimoctava de la LIRPF; queda fuera
  del objeto de este módulo.
- [Cataluña 611-1], [Cataluña 611-2] no formalizados aquí: la escala autonómica y el mínimo del
  contribuyente se formalizan en `LeyEspanola.Territorial.IRPFAutonomico` y este módulo solo recibe la
  cuota íntegra autonómica como dato.
-/

namespace LeyEspanola.Territorial.DeduccionesIRPFCataluna

open LeyEspanola.IRPF
open LeyEspanola.IRPF.Deducciones
  (aplicarPB_mono aplicarPB_monoBase minCentimos_der minCentimos_izq minCentimos_le_izq
    minCentimos_le_der)

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 612-3.3: «si alguno de los declarantes se encuentra en alguna de las circunstancias
  especificadas por la letra a del apartado 1 y por el apartado 2, el importe máximo de la deducción
  es de 1.000 euros, y el de la suma de la base imponible general y del ahorro, menos el mínimo
  personal y familiar, de la unidad familiar es de 45.000 euros». La «y» no dice si exige que
  concurran una circunstancia de la letra a) y otra del apartado 2 o si solo enumera las dos fuentes
  de circunstancias. `false` = basta una de las dos (lectura adoptada, que es la de la AEAT y la de la
  Agència Tributària de Catalunya); `true` = exige que concurran ambas.
  Caso: matrimonio en declaración conjunta, un cónyuge de 34 años, sin familia numerosa ni
  monoparental, con 12.000 € de alquiler y una base imponible menos el mínimo de 40.000 €: con
  `false` el límite de base es el de 45.000 € de la unidad familiar y la deducción es de 1.000 €; con
  `true` el límite sigue siendo el individual de 30.000 €, la base lo supera y la deducción es cero.
  Fuente: [Cataluña 612-3.3] (BOE-A-2024-6951); Manual práctico de Renta 2025 de la AEAT, Cataluña,
  «Por alquiler de la vivienda habitual»: «En el caso de tributación conjunta, si alguno de los
  declarantes se encuentra en alguna de las situaciones anteriores, el límite máximo de la deducción
  será de 1.000 euros anuales»; Agència Tributària de Catalunya, «Deduccions del tram autonòmic de
  l'IRPF», «3.1 Règim general»: «fins a un màxim de 500 euros anuals (1.000 euros en cas de declaració
  conjunta)». -/
  condicionConjuntaExigeAmbasCircunstancias : Bool := false
  /-- Art. 612-1.3: «La deducción por adopción es incompatible con la deducción por acogimiento». El
  precepto no dice qué ocurre cuando en el período concurren un hijo adoptado y otro acogido.
  `true` = la incompatibilidad impide sumar y la deducción se calcula sobre un solo concepto, el de
  mayor número de unidades (lectura adoptada); `false` = la concurrencia de los dos conceptos anula
  la deducción.
  Caso: un hijo adoptado y otro acogido en el mismo período impositivo, declaración individual: con
  `true` la deducción es de 150 €; con `false`, de 0 €.
  Fuente: [Cataluña 612-1.1.b)] y [Cataluña 612-1.3] (BOE-A-2024-6951). -/
  incompatibilidadAdopcionAcogimientoNoAnula : Bool := true

/-! ## Importes con céntimos -/

/-- Importe de `e` euros y `c` céntimos, en céntimos de euro: `eurosConCentimos 135 60 = 135,60 €`. -/
def eurosConCentimos (e c : Nat) : Centimos := e * 100 + c

example : eurosConCentimos 135 60 = 13560 := by decide
example : eurosConCentimos 9040 0 = 904000 := by decide

/-- Un importe que no supera a los dos sumandos no supera su mínimo. -/
theorem le_minCentimos {a b c : Centimos} (h1 : a ≤ b) (h2 : a ≤ c) : a ≤ minCentimos b c := by
  unfold minCentimos
  split
  · exact h1
  · exact h2

/-- El mínimo de dos importes crece con el primero: si `a ≤ b`, el mínimo con `c` de `a` no supera el
de `b`. -/
theorem minCentimos_mono {a b : Centimos} (h : a ≤ b) (c : Centimos) :
    minCentimos a c ≤ minCentimos b c := by
  by_cases hac : a ≤ c
  · rw [minCentimos_izq a c hac]
    exact le_minCentimos h hac
  · rw [minCentimos_der a c (Nat.le_of_lt (Nat.lt_of_not_le hac))]
    rw [minCentimos_der b c (Nat.le_trans (Nat.le_of_lt (Nat.lt_of_not_le hac)) h)]
    exact Nat.le_refl c

/-! ## Alquiler de la vivienda habitual (art. 612-3) -/

/-- Parámetros cuantitativos del art. 612-3 en cada una de sus redacciones. Se separan porque la
disposición final 3 de la Ley 8/2025 y el art. 3.3 del Decreto-ley 5/2025 duplicaron los topes y
elevaron la edad y los límites de base con efectos de 1 de enero de 2025, y una liquidación de 2024
no se rige por la redacción vigente. -/
structure ParametrosAlquiler where
  /-- Letra a) del apartado 1: edad máxima, en años cumplidos en la fecha de devengo, para acceder a
  la deducción por razón de edad. -/
  edadMaxima : Nat
  /-- Apartado 1: tope anual de la deducción sin familia numerosa ni monoparental. -/
  limiteGeneral : Centimos
  /-- Apartados 2 y 3: tope anual con familia numerosa o monoparental y en la tributación conjunta en
  la que concurre alguna de las circunstancias del apartado 3. -/
  limiteFamiliar : Centimos
  /-- Letra b) del apartado 1: límite de la base imponible general más la del ahorro menos el mínimo
  personal y familiar en tributación individual. -/
  limiteBaseIndividual : Centimos
  /-- Apartado 3: límite de la misma base referido a la unidad familiar en tributación conjunta. -/
  limiteBaseConjunta : Centimos
  /-- Porcentaje de las cantidades satisfechas por el alquiler, en puntos básicos. -/
  porcentajePB : PuntosBasicos
  /-- Letra c) del apartado 1 de la redacción de 2024: que las cantidades satisfechas en concepto de
  alquiler excedan del 10 % de los rendimientos netos del sujeto pasivo. El texto vigente desde 2025
  ya no la exige. -/
  exigeAlquilerSuperiorAlDiezPorCientoDeRendimientos : Bool
  deriving Repr, DecidableEq

/-- [Cataluña 612-3] Parámetros del art. 612-3 en la redacción vigente con efectos de 1 de enero de
2025, tras el art. 3.3 del Decreto-ley 5/2025, de 25 de marzo (`BOE-A-2025-10270`) y la disposición
final 3 de la Ley 8/2025, de 30 de julio (`BOE-A-2025-16833`): 10 % de las cantidades satisfechas,
con un máximo de 500 € anuales —1.000 € para familias numerosas o monoparentales—, edad de 35 años o
menos en la fecha de devengo, 183 días o más en paro, discapacidad del 65 % o más, viudedad a partir
de 65 años y un límite de 30.000 € en la base imponible general más la del ahorro menos el mínimo
personal y familiar (45.000 € en la unidad familiar del apartado 3).

La redacción original de 2024 fijaba 300 €, 600 €, 32 años, 20.000 € y 30.000 € y exigía además que
el alquiler excediera del 10 % de los rendimientos netos; se conserva en `parametrosAlquiler2024`.
Fuente: [Cataluña 612-3] (BOE-A-2024-6951), texto consolidado con la última actualización de 13 de
julio de 2026. -/
def parametrosAlquiler2025 : ParametrosAlquiler :=
  { edadMaxima := 35
    limiteGeneral := euros 500
    limiteFamiliar := euros 1000
    limiteBaseIndividual := euros 30000
    limiteBaseConjunta := euros 45000
    porcentajePB := 1000
    exigeAlquilerSuperiorAlDiezPorCientoDeRendimientos := false }

/-- [Cataluña 612-3] Parámetros del art. 612-3 en la redacción original del Decreto Legislativo
1/2024, aplicable a los períodos impositivos anteriores a 2025: 10 % con un máximo de 300 € anuales
—600 € para familias numerosas o monoparentales—, edad de 32 años o menos en la fecha de devengo, 183
días o más en paro, discapacidad del 65 % o más, viudedad a partir de 65 años, límite de 20.000 €
(30.000 € en la unidad familiar) y la exigencia de que el alquiler exceda del 10 % de los
rendimientos netos del sujeto pasivo.
Fuente: [Cataluña 612-3] en la redacción publicada el 14 de marzo de 2024 (BOE-A-2024-6951). -/
def parametrosAlquiler2024 : ParametrosAlquiler :=
  { edadMaxima := 32
    limiteGeneral := euros 300
    limiteFamiliar := euros 600
    limiteBaseIndividual := euros 20000
    limiteBaseConjunta := euros 30000
    porcentajePB := 1000
    exigeAlquilerSuperiorAlDiezPorCientoDeRendimientos := true }

/-- Datos del contribuyente a efectos de la deducción por alquiler de la vivienda habitual del
art. 612-3. -/
structure DatosAlquiler where
  /-- [Cataluña 612-3.1.a)] Edad en la fecha de devengo del impuesto, en años. -/
  edad : Nat := 40
  /-- [Cataluña 612-3.1.a)] Días en situación de paro durante el ejercicio. -/
  diasEnParo : Nat := 0
  /-- [Cataluña 612-3.1.a)] Grado de discapacidad reconocido. -/
  gradoDiscapacidad : GradoDiscapacidad := .ninguna
  /-- [Cataluña 612-3.1.a)] El contribuyente es viudo o viuda. -/
  viudo : Bool := false
  /-- [Cataluña 612-3.2], [Cataluña 612-3.6] Pertenece en la fecha de devengo a una familia numerosa o
  monoparental: son familias numerosas las que define la Ley 40/2003, de 18 de noviembre, de protección
  a las familias numerosas, y el modelo recibe la condición ya acreditada. -/
  familiaNumerosaOMonoparental : Bool := false
  /-- [Cataluña 612-3.3] Tributación conjunta de la unidad familiar. -/
  tributacionConjunta : Bool := false
  /-- [Cataluña 612-3.1.b)] Base imponible general más la del ahorro, menos el mínimo personal y
  familiar, en céntimos. -/
  baseImponibleMenosMinimo : Centimos := 0
  /-- [Cataluña 612-3.1] Cantidades satisfechas en el período impositivo por el alquiler de la
  vivienda habitual, en céntimos. -/
  gastoAlquiler : Centimos := 0
  /-- [Cataluña 612-3.5] Número de declarantes con derecho a la deducción por la misma vivienda. -/
  declarantesConDerecho : Nat := 1
  /-- [Cataluña 612-3.1.c) de la redacción de 2024] Rendimientos netos del sujeto pasivo, en céntimos;
  solo se usa con los parámetros que exigen que el alquiler exceda del 10 % de ellos. -/
  rendimientosNetos : Centimos := 0
  deriving Repr, DecidableEq

/-- [Cataluña 612-3.1.a)] ¿Concurre alguna de las cuatro situaciones personales del precepto: tener
la edad máxima o menos en la fecha de devengo, haber estado 183 días o más en paro, tener un grado de
discapacidad igual o superior al 65 % o ser viudo o viuda con 65 años o más? -/
def DatosAlquiler.cumpleCircunstancia (d : DatosAlquiler) (p : ParametrosAlquiler) : Bool :=
  decide (d.edad ≤ p.edadMaxima) || decide (183 ≤ d.diasEnParo) ||
    (d.gradoDiscapacidad == GradoDiscapacidad.grado65OMas) || (d.viudo && decide (65 ≤ d.edad))

/-- [Cataluña 612-3.1], [Cataluña 612-3.2] ¿Tiene el contribuyente derecho a la deducción: por alguna
de las situaciones de la letra a) del apartado 1 o por pertenecer a una familia numerosa o
monoparental? -/
def DatosAlquiler.tieneDerecho (d : DatosAlquiler) (p : ParametrosAlquiler) : Bool :=
  d.cumpleCircunstancia p || d.familiaNumerosaOMonoparental

/-- [Cataluña 612-3.3] ¿Concurre en la unidad familiar alguna de las circunstancias que elevan el tope
y el límite de base en la tributación conjunta? La «y» del precepto se resuelve con
`Criterios.condicionConjuntaExigeAmbasCircunstancias`, y en la lectura adoptada basta una de las dos
fuentes de circunstancias: el Manual práctico de Renta 2025 de la AEAT sitúa la frase «si alguno de
los declarantes se encuentra en alguna de las situaciones anteriores» en el régimen general de la
letra a) del apartado 1, y la Agència Tributària de Catalunya da el tope de 1.000 € y la base de
45.000 € como el régimen de esa misma letra en la declaración conjunta, con el apartado 2 en un
apartado propio para las familias numerosas y monoparentales. -/
def DatosAlquiler.circunstanciaConjunta (d : DatosAlquiler) (c : Criterios)
    (p : ParametrosAlquiler) : Bool :=
  if c.condicionConjuntaExigeAmbasCircunstancias then
    d.cumpleCircunstancia p && d.familiaNumerosaOMonoparental
  else d.cumpleCircunstancia p || d.familiaNumerosaOMonoparental

/-- [Cataluña 612-3.1.b)], [Cataluña 612-3.3] Límite de la base imponible general más la del ahorro
menos el mínimo personal y familiar: 30.000 € en tributación individual y 45.000 € referidos a la
unidad familiar cuando en la tributación conjunta concurre alguna de las circunstancias del
apartado 3. -/
def limiteBaseAlquiler (d : DatosAlquiler) (c : Criterios) (p : ParametrosAlquiler) : Centimos :=
  if d.tributacionConjunta && d.circunstanciaConjunta c p then p.limiteBaseConjunta
  else p.limiteBaseIndividual

/-- [Cataluña 612-3.1], [Cataluña 612-3.2], [Cataluña 612-3.3] Tope anual de la deducción por
alquiler: 500 € con carácter general y 1.000 € para las familias numerosas o monoparentales y, en la
tributación conjunta, cuando alguno de los declarantes se encuentra en alguna de esas
circunstancias. -/
def limiteImporteAlquiler (d : DatosAlquiler) (c : Criterios) (p : ParametrosAlquiler) : Centimos :=
  if d.familiaNumerosaOMonoparental || (d.tributacionConjunta && d.circunstanciaConjunta c p) then
    p.limiteFamiliar
  else p.limiteGeneral

/-- [Cataluña 612-3] Deducción por alquiler de la vivienda habitual: el 10 % de las cantidades
satisfechas en el período impositivo, con el tope del precepto y con los requisitos personales y de
base imponible. Es cero si no concurre ninguna circunstancia de la letra a) del apartado 1 ni la
familia numerosa o monoparental del apartado 2, si la base imponible menos el mínimo supera el
límite y, con los parámetros de 2024, si el alquiler no excede del 10 % de los rendimientos netos.

Interpretación: el apartado 4 impide aplicar la deducción más de una vez cuando concurren varias
circunstancias de la letra a), de modo que el importe no se multiplica por el número de ellas.
Caso: contribuyente de 30 años, 200 días en paro y discapacidad del 70 %, con 4.000 € de alquiler y
una base de 15.000 €: la deducción es de 400 €, no de 1.200 €.
Fuente: [Cataluña 612-3.4] (BOE-A-2024-6951). -/
def importeAlquiler (d : DatosAlquiler) (c : Criterios := {})
    (p : ParametrosAlquiler := parametrosAlquiler2025) : Centimos :=
  if !d.tieneDerecho p then 0
  else if limiteBaseAlquiler d c p < d.baseImponibleMenosMinimo then 0
  else if p.exigeAlquilerSuperiorAlDiezPorCientoDeRendimientos &&
      decide (d.gastoAlquiler ≤ aplicarPorcentaje d.rendimientosNetos 10) then 0
  else minCentimos (aplicarPB d.gastoAlquiler p.porcentajePB) (limiteImporteAlquiler d c p)

/-- [Cataluña 612-3.5] Importe que cada declarante aplica cuando varios tienen derecho a la deducción
por la misma vivienda: su deducción, sin rebasar la parte que resulta de dividir entre ellos el 10 %
del gasto total con el tope de 1.000 € (600 € con los parámetros de 2024), de modo que una misma
vivienda no da lugar a más de ese tope. -/
def importeAlquilerRepartido (d : DatosAlquiler) (c : Criterios := {})
    (p : ParametrosAlquiler := parametrosAlquiler2025) : Centimos :=
  if d.declarantesConDerecho = 0 then 0
  else
    minCentimos (importeAlquiler d c p)
      (minCentimos (aplicarPB d.gastoAlquiler p.porcentajePB) p.limiteFamiliar /
        d.declarantesConDerecho)

example : importeAlquiler { edad := 34, gastoAlquiler := euros 4500 } = euros 450 := by decide
example : importeAlquiler { edad := 34, gastoAlquiler := euros 6000 } = euros 500 := by decide
example :
    importeAlquiler { edad := 45, familiaNumerosaOMonoparental := true, gastoAlquiler := euros 6000 } =
      euros 600 := by decide
example :
    importeAlquiler
      { edad := 45, familiaNumerosaOMonoparental := true, gastoAlquiler := euros 6000,
        tributacionConjunta := true } = euros 600 := by decide
example : importeAlquiler { edad := 35, gastoAlquiler := euros 4500 } = euros 450 := by decide
example : importeAlquiler { edad := 36, gastoAlquiler := euros 4500 } = 0 := by decide
example : importeAlquiler { diasEnParo := 183, gastoAlquiler := euros 4500 } = euros 450 := by decide
example : importeAlquiler { diasEnParo := 182, gastoAlquiler := euros 4500 } = 0 := by decide
example :
    importeAlquiler
      { gradoDiscapacidad := .grado65OMas, gastoAlquiler := euros 4500 } = euros 450 := by decide
example : importeAlquiler { viudo := true, edad := 65, gastoAlquiler := euros 4500 } = euros 450 :=
  by decide
example : importeAlquiler { viudo := true, edad := 64, gastoAlquiler := euros 4500 } = 0 := by decide
example : importeAlquiler { edad := 34, gastoAlquiler := euros 4500, baseImponibleMenosMinimo := euros 30000 } =
    euros 450 := by decide
example : importeAlquiler { edad := 34, gastoAlquiler := euros 4500, baseImponibleMenosMinimo := euros 30001 } =
    0 := by decide
example :
    importeAlquiler
      { edad := 34, gastoAlquiler := euros 4500, baseImponibleMenosMinimo := euros 40000,
        tributacionConjunta := true } = euros 450 := by decide
example :
    importeAlquiler
      { edad := 34, gastoAlquiler := euros 4500, baseImponibleMenosMinimo := euros 40000,
        tributacionConjunta := true } {} (p := parametrosAlquiler2025) =
        importeAlquiler
          { edad := 34, gastoAlquiler := euros 4500, baseImponibleMenosMinimo := euros 40000,
            tributacionConjunta := true } := by decide

/-- [Cataluña 612-3.3] Con la lectura de que la «y» del apartado 3 exige que concurran las dos clases
de circunstancias, la declaración conjunta de un contribuyente de 34 años sin familia numerosa vuelve
al límite individual de base y pierde la deducción con 40.000 € de base. -/
example :
    importeAlquiler
      { edad := 34, gastoAlquiler := euros 4500, baseImponibleMenosMinimo := euros 40000,
        tributacionConjunta := true } { condicionConjuntaExigeAmbasCircunstancias := true } =
      0 := by decide

/-- [Cataluña 612-3.3] En la declaración conjunta basta con que uno de los declarantes esté en alguna
de las circunstancias de la letra a) del apartado 1: el matrimonio de 40.000 € de base imponible menos
el mínimo, con un cónyuge de 34 años y 12.000 € de alquiler, tiene el límite de base de 45.000 € de la
unidad familiar y deduce el tope de 1.000 €, sin pertenecer a una familia numerosa ni monoparental.
Fuente: [Cataluña 612-3.3] (BOE-A-2024-6951); Manual práctico de Renta 2025 de la AEAT, Cataluña, «Por
alquiler de la vivienda habitual»; Agència Tributària de Catalunya, «Deduccions del tram autonòmic de
l'IRPF», «3.1 Règim general». -/
example :
    importeAlquiler
      { edad := 34, gastoAlquiler := euros 12000, baseImponibleMenosMinimo := euros 40000,
        tributacionConjunta := true } = euros 1000 := by decide

/-- [Cataluña 612-3] La reforma de 2025 elevó los topes: con 8.000 € de alquiler y familia numerosa,
la redacción de 2024 se queda en 600 € y la vigente da los 800 € del 10 %. -/
example :
    importeAlquiler
      { edad := 45, familiaNumerosaOMonoparental := true, gastoAlquiler := euros 8000 } {} (p := parametrosAlquiler2024) =
      euros 600 := by decide

example :
    importeAlquiler
      { edad := 45, familiaNumerosaOMonoparental := true, gastoAlquiler := euros 8000 } =
      euros 800 := by decide

/-- [Cataluña 612-3.1.a)] La redacción de 2024 no alcanzaba a los 33 años y la vigente sí. -/
example :
    importeAlquiler { edad := 33, gastoAlquiler := euros 4500 } {} (p := parametrosAlquiler2024) = 0 :=
  by decide

example : importeAlquiler { edad := 33, gastoAlquiler := euros 4500 } = euros 450 := by decide

/-- [Cataluña 612-3.1.c) de 2024] El requisito de que el alquiler exceda del 10 % de los rendimientos
netos no existe en la redacción vigente. -/
example :
    importeAlquiler
      { edad := 30, gastoAlquiler := euros 5000, rendimientosNetos := euros 60000 } {}
      (p := parametrosAlquiler2024) = 0 := by decide

example :
    importeAlquiler
      { edad := 30, gastoAlquiler := euros 5000, rendimientosNetos := euros 60000 } = euros 500 := by
  decide

example :
    importeAlquilerRepartido
      { edad := 30, familiaNumerosaOMonoparental := true, gastoAlquiler := euros 6000,
        declarantesConDerecho := 2 } = euros 300 := by decide
example :
    importeAlquilerRepartido
      { edad := 30, familiaNumerosaOMonoparental := true, gastoAlquiler := euros 6000,
        declarantesConDerecho := 0 } = 0 := by decide
example : importeAlquilerRepartido { edad := 30, gastoAlquiler := euros 6000 } = euros 500 := by decide

/-- [Cataluña 612-3] La deducción por alquiler nunca supera el tope que fija el precepto. -/
theorem importeAlquiler_le_limite (d : DatosAlquiler) (c : Criterios) (p : ParametrosAlquiler) :
    importeAlquiler d c p ≤ limiteImporteAlquiler d c p := by
  unfold importeAlquiler
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.zero_le _
    · split
      · exact Nat.zero_le _
      · exact minCentimos_le_der _ _

/-- [Cataluña 612-3.1] La deducción por alquiler nunca supera el 10 % de las cantidades satisfechas. -/
theorem importeAlquiler_le_porcentaje (d : DatosAlquiler) (c : Criterios) (p : ParametrosAlquiler) :
    importeAlquiler d c p ≤ aplicarPB d.gastoAlquiler p.porcentajePB := by
  unfold importeAlquiler
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.zero_le _
    · split
      · exact Nat.zero_le _
      · exact minCentimos_le_izq _ _

/-- [Cataluña 612-3.5] El reparto entre los declarantes de una misma vivienda nunca aumenta la
deducción que cada uno podría aplicar por separado. -/
theorem importeAlquilerRepartido_le_importe (d : DatosAlquiler) (c : Criterios)
    (p : ParametrosAlquiler) :
    importeAlquilerRepartido d c p ≤ importeAlquiler d c p := by
  unfold importeAlquilerRepartido
  split
  · exact Nat.zero_le _
  · exact minCentimos_le_izq _ _

/-- [Cataluña 612-3.1], [Cataluña 612-3.2] Sin ninguna de las cuatro situaciones de la letra a) del
apartado 1 y sin familia numerosa ni monoparental no hay deducción: el tope no basta para crearla. -/
theorem sinCircunstanciaNiFamiliaNoHayDeduccion (d : DatosAlquiler) (c : Criterios)
    (p : ParametrosAlquiler) (h : d.tieneDerecho p = false) : importeAlquiler d c p = 0 := by
  simp [importeAlquiler, h]

/-- [Cataluña 612-3.1], [Cataluña 612-3.2] El tope de la deducción por alquiler es siempre uno de los
dos del precepto: el general o el de las familias numerosas o monoparentales. -/
theorem limiteImporteAlquiler_esUnTope (d : DatosAlquiler) (c : Criterios) (p : ParametrosAlquiler) :
    limiteImporteAlquiler d c p = p.limiteGeneral ∨
      limiteImporteAlquiler d c p = p.limiteFamiliar := by
  unfold limiteImporteAlquiler
  split
  · exact Or.inr rfl
  · exact Or.inl rfl

/-- [Cataluña 612-3] El tope de la deducción por alquiler nunca supera el de las familias numerosas o
monoparentales, que es el más alto de los dos que fija el precepto. -/
theorem limiteImporteAlquiler_le_familiar (d : DatosAlquiler) (c : Criterios) (p : ParametrosAlquiler)
    (h : p.limiteGeneral ≤ p.limiteFamiliar) : limiteImporteAlquiler d c p ≤ p.limiteFamiliar := by
  unfold limiteImporteAlquiler
  split
  · exact Nat.le_refl _
  · exact h

/-! ## Nacimiento, adopción y acogimiento (art. 612-1) -/

/-- [Cataluña 612-1.1] Clase de declaración a efectos de la deducción por nacimiento o adopción. -/
inductive ClaseDeclaracion where
  /-- Declaración conjunta de los progenitores: 300 € por hijo. -/
  | conjuntaProgenitores
  /-- Declaración individual de cada progenitor: 150 € por hijo cada uno. -/
  | individualProgenitor
  /-- Declaración del progenitor de una familia monoparental: 300 € por hijo. -/
  | monoparental
  deriving Repr, DecidableEq

/-- [Cataluña 612-1.1] Importe de la deducción por cada hijo nacido o adoptado: 300 € en la
declaración conjunta de los progenitores, 150 € en la declaración individual de cada uno y 300 € en
la del progenitor de familia monoparental. -/
def importeNacimiento : ClaseDeclaracion → Centimos
  | .conjuntaProgenitores => euros 300
  | .individualProgenitor => euros 150
  | .monoparental => euros 300

/-- [Cataluña 612-1.1], [Cataluña 612-1.2] Deducción por nacimiento, adopción o acogimiento familiar
de menores de edad: el importe de la clase de declaración por cada hijo, con la incompatibilidad del
apartado 3 entre la deducción por adopción y la deducción por acogimiento.

Simplificación: el acogimiento del apartado 2 es el de personas menores de edad «acordado de
conformidad con» la Ley 14/2010, de 27 de mayo, de los derechos y las oportunidades en la infancia y la
adolescencia; el modelo recibe el número de menores acogidos como un dato ya acreditado y no comprueba
la forma del acogimiento.
Caso: un menor acogido por resolución administrativa que no se ha formalizado conforme a la Ley 14/2010
cuenta en el modelo igual que uno acogido en debida forma, y el texto solo permite el segundo.
Fuente: [Cataluña 612-1.2] (BOE-A-2024-6951), que remite a la Ley 14/2010, de 27 de mayo, de los
derechos y las oportunidades en la infancia y la adolescencia.

Interpretación: el apartado 3 declara incompatibles las dos deducciones pero no dice cómo se liquida
la concurrencia; `Criterios.incompatibilidadAdopcionAcogimientoNoAnula` decide entre calcular la
deducción sobre el concepto con más unidades y anularla.
Caso: un hijo adoptado y dos acogidos en el período, declaración conjunta: con la lectura adoptada la
deducción es de 600 € (dos unidades acogidas) y con la contraria, de 0 €.
Fuente: [Cataluña 612-1.3] (BOE-A-2024-6951). -/
def importeNacimientoAdopcionAcogimiento (clase : ClaseDeclaracion) (nacimiento adopcion acogimiento : Nat)
    (c : Criterios := {}) : Centimos :=
  if c.incompatibilidadAdopcionAcogimientoNoAnula then
    importeNacimiento clase * (nacimiento + max adopcion acogimiento)
  else if 0 < adopcion && 0 < acogimiento then 0
  else importeNacimiento clase * (nacimiento + adopcion + acogimiento)

example : importeNacimiento .conjuntaProgenitores = euros 300 := by decide
example : importeNacimiento .individualProgenitor = euros 150 := by decide
example : importeNacimiento .monoparental = euros 300 := by decide
example : importeNacimientoAdopcionAcogimiento .conjuntaProgenitores 2 0 0 = euros 600 := by decide
example : importeNacimientoAdopcionAcogimiento .individualProgenitor 2 0 0 = euros 300 := by decide
example : importeNacimientoAdopcionAcogimiento .monoparental 1 0 0 = euros 300 := by decide
example : importeNacimientoAdopcionAcogimiento .conjuntaProgenitores 1 2 0 = euros 900 := by decide

/-- [Cataluña 612-1.2] El acogimiento familiar de dos personas menores de edad da la misma deducción
que dos nacimientos: 600 € en la declaración conjunta de los progenitores. -/
example : importeNacimientoAdopcionAcogimiento .conjuntaProgenitores 0 0 2 = euros 600 := by decide

example : importeNacimientoAdopcionAcogimiento .conjuntaProgenitores 0 1 1 = euros 300 := by decide
example :
    importeNacimientoAdopcionAcogimiento .conjuntaProgenitores 0 1 1
      { incompatibilidadAdopcionAcogimientoNoAnula := false } = 0 := by decide
example : importeNacimientoAdopcionAcogimiento .conjuntaProgenitores 0 0 0 = 0 := by decide

/-- [Cataluña 612-1.1.a)] La deducción de la declaración conjunta de los progenitores es el doble de
la de cada uno en declaración individual, de modo que la opción por la tributación conjunta no
duplica ni reduce la deducción familiar. -/
theorem conjuntaEsElDobleDeIndividual :
    importeNacimiento .conjuntaProgenitores = 2 * importeNacimiento .individualProgenitor := by
  decide

/-- [Cataluña 612-1.1] Ninguna clase de declaración supera los 300 € por hijo. -/
theorem importeNacimiento_le_trescientos (clase : ClaseDeclaracion) :
    importeNacimiento clase ≤ euros 300 := by
  cases clase <;> decide

/-- [Cataluña 612-1.3] Con la lectura de que la incompatibilidad anula la deducción, quien concurre
con una adopción y un acogimiento en el mismo período no deduce nada por ninguno de los dos. -/
theorem incompatibilidadAnulaLaDeduccion (clase : ClaseDeclaracion) (nacimiento adopcion acogimiento : Nat)
    (c : Criterios) (h : c.incompatibilidadAdopcionAcogimientoNoAnula = false) (ha : 0 < adopcion)
    (hc : 0 < acogimiento) :
    importeNacimientoAdopcionAcogimiento clase nacimiento adopcion acogimiento c = 0 := by
  simp [importeNacimientoAdopcionAcogimiento, h, ha, hc]

/-! ## Viudedad (art. 612-2) -/

/-- [Cataluña 612-2] Deducción para los contribuyentes que queden viudos: 150 € en la declaración del
ejercicio en que enviudan y en los dos inmediatamente posteriores, y 300 € si tienen a su cargo
descendientes que computen a efectos del mínimo por descendientes y mantengan los requisitos en esos
ejercicios. `ejerciciosDesdeElFallecimiento` cuenta 0 en el ejercicio del fallecimiento. -/
def importeViudedad (viudo : Bool) (ejerciciosDesdeElFallecimiento : Nat)
    (descendientesACargo : Bool) : Centimos :=
  if viudo && ejerciciosDesdeElFallecimiento ≤ 2 then
    (if descendientesACargo then euros 300 else euros 150)
  else 0

example : importeViudedad true 0 false = euros 150 := by decide
example : importeViudedad true 2 false = euros 150 := by decide
example : importeViudedad true 3 false = 0 := by decide
example : importeViudedad true 0 true = euros 300 := by decide
example : importeViudedad true 1 true = euros 300 := by decide
example : importeViudedad false 0 true = 0 := by decide

/-- [Cataluña 612-2] La deducción por viudedad nunca supera los 300 € de la modalidad con
descendientes a cargo. -/
theorem importeViudedad_le_trescientos (viudo : Bool) (ejerciciosDesdeElFallecimiento : Nat)
    (descendientesACargo : Bool) :
    importeViudedad viudo ejerciciosDesdeElFallecimiento descendientesACargo ≤ euros 300 := by
  unfold importeViudedad
  split
  · split <;> decide
  · exact Nat.zero_le _

/-- [Cataluña 612-2.1] Agotados el ejercicio de la viudedad y los dos inmediatamente posteriores, la
deducción se extingue. -/
theorem viudedadFueraDePlazo (viudo : Bool) (ejerciciosDesdeElFallecimiento : Nat)
    (descendientesACargo : Bool) (h : 2 < ejerciciosDesdeElFallecimiento) :
    importeViudedad viudo ejerciciosDesdeElFallecimiento descendientesACargo = 0 := by
  unfold importeViudedad
  have hd : decide (ejerciciosDesdeElFallecimiento ≤ 2) = false := by
    rw [decide_eq_false_iff_not]
    exact Nat.not_le.mpr h
  rw [hd]
  cases viudo <;> rfl

/-- [Cataluña 612-2.2] Los descendientes a cargo duplican el importe de la deducción por viudedad, que
pasa de 150 € a 300 €. -/
theorem viudedadConDescendientesDobla :
    importeViudedad true 0 true = 2 * importeViudedad true 0 false := by
  decide

/-! ## Rehabilitación de la vivienda habitual (art. 612-4) -/

/-- [Cataluña 612-4.2] Base máxima de la deducción por rehabilitación de la vivienda habitual:
9.040 € anuales. -/
def baseMaximaRehabilitacion : Centimos := euros 9040

/-- [Cataluña 612-4.1] Deducción por rehabilitación de la vivienda habitual: el 1,5 % de las
cantidades satisfechas en el período impositivo, sin perjuicio del tramo autonómico de la deducción
por inversión en la vivienda habitual del art. 613-1. -/
def importeRehabilitacion (satisfechas : Centimos) : Centimos :=
  aplicarPB (minCentimos satisfechas baseMaximaRehabilitacion) 150

example : importeRehabilitacion (euros 6000) = euros 90 := by decide
example : importeRehabilitacion (euros 9040) = eurosConCentimos 135 60 := by decide
example : importeRehabilitacion (euros 20000) = eurosConCentimos 135 60 := by decide
example : baseMaximaRehabilitacion = 904000 := by decide

/-- [Cataluña 612-4] La deducción por rehabilitación nunca supera el 1,5 % de la base máxima, es
decir, 135,60 € anuales. -/
theorem importeRehabilitacion_le (satisfechas : Centimos) :
    importeRehabilitacion satisfechas ≤ eurosConCentimos 135 60 := by
  unfold importeRehabilitacion baseMaximaRehabilitacion
  refine Nat.le_trans (aplicarPB_monoBase 150 (minCentimos_le_der satisfechas (euros 9040))) ?_
  decide

/-- [Cataluña 612-4.2] Cuando las cantidades satisfechas alcanzan la base máxima, la deducción es la
de 135,60 € y no crece más. -/
theorem importeRehabilitacion_tope (satisfechas : Centimos) (h : baseMaximaRehabilitacion ≤ satisfechas) :
    importeRehabilitacion satisfechas = eurosConCentimos 135 60 := by
  unfold importeRehabilitacion baseMaximaRehabilitacion at *
  rw [minCentimos_der satisfechas (euros 9040) h]
  decide

/-- [Cataluña 612-4] La deducción por rehabilitación crece con las cantidades satisfechas. -/
theorem importeRehabilitacion_monotona {a b : Centimos} (h : a ≤ b) :
    importeRehabilitacion a ≤ importeRehabilitacion b := by
  unfold importeRehabilitacion baseMaximaRehabilitacion
  exact aplicarPB_monoBase 150 (minCentimos_mono h (euros 9040))

/-! ## Intereses de préstamos para máster y doctorado (art. 612-5) -/

/-- Datos de la deducción por intereses de préstamos para estudios de máster y de doctorado del
art. 612-5. -/
structure DatosIntereses where
  /-- [Cataluña 612-5.1] Intereses satisfechos en el período impositivo, en céntimos. -/
  intereses : Centimos := 0
  /-- [Cataluña 612-5.1] El préstamo lo concedió la Agencia de Gestión de Ayudas Universitarias e
  Investigación para la financiación de esos estudios. -/
  prestamoAGAUR : Bool := false
  deriving Repr, DecidableEq

/-- [Cataluña 612-5.1] Deducción por los intereses de los préstamos concedidos por la Agencia de
Gestión de Ayudas Universitarias e Investigación para la financiación de estudios de máster y de
doctorado: se deduce el importe de los intereses pagados, sin porcentaje y sin tope, y solo si el
préstamo es de esa Agencia. -/
def importeInteresesMasterDoctorado (d : DatosIntereses) : Centimos :=
  if d.prestamoAGAUR then d.intereses else 0

example : importeInteresesMasterDoctorado { intereses := euros 250, prestamoAGAUR := true } = euros 250 :=
  by decide
example : importeInteresesMasterDoctorado { intereses := euros 250 } = 0 := by decide
example : importeInteresesMasterDoctorado { intereses := euros 1200, prestamoAGAUR := true } = euros 1200 :=
  by decide

/-- [Cataluña 612-5.1] La deducción por intereses nunca supera los intereses satisfechos. -/
theorem importeInteresesMasterDoctorado_le (d : DatosIntereses) :
    importeInteresesMasterDoctorado d ≤ d.intereses := by
  unfold importeInteresesMasterDoctorado
  split
  · exact Nat.le_refl _
  · exact Nat.zero_le _

/-- [Cataluña 612-5.1] Sin préstamo de la Agencia de Gestión de Ayudas Universitarias e Investigación
no hay deducción, sea cual sea el importe de los intereses. -/
theorem interesesSinPrestamoAGAUR (d : DatosIntereses) (h : d.prestamoAGAUR = false) :
    importeInteresesMasterDoctorado d = 0 := by
  simp [importeInteresesMasterDoctorado, h]

/-! ## Donativos (arts. 612-6 a 612-8) -/

/-- [Cataluña 612-6], [Cataluña 612-7], [Cataluña 612-8] Destinos del donativo con deducción en la
cuota íntegra autonómica. -/
inductive EntidadDonataria where
  /-- Entidades que fomentan el uso de la lengua catalana o de la occitana (art. 612-6). -/
  | lenguaCatalanaOOccitana
  /-- [Cataluña 612-7.1] Universidades catalanas, institutos universitarios y otros centros de
  investigación integrados o adscritos a universidades catalanas, y centros de investigación
  promovidos o participados por la Generalitat, que tengan por objeto el fomento de la investigación
  científica y el desarrollo y la innovación tecnológicos. Un centro de investigación que no esté ni
  integrado o adscrito a una universidad catalana ni promovido o participado por la Generalitat queda
  fuera del precepto, por mucho que investigue. -/
  | investigacionCientifica
  /-- Fundaciones y asociaciones del censo de entidades ambientales (art. 612-8). -/
  | medioAmbiente
  deriving Repr, DecidableEq

/-- [Cataluña 612-6.1] 15 % de los donativos para el fomento de la lengua catalana u occitana;
[Cataluña 612-7.1] 30 % de los destinados a la investigación científica y el desarrollo y la
innovación tecnológicos; [Cataluña 612-8.1] 15 % de los destinados al medio ambiente, la conservación
del patrimonio natural y la custodia del territorio. -/
def porcentajeDonativo : EntidadDonataria → PuntosBasicos
  | .lenguaCatalanaOOccitana => 1500
  | .investigacionCientifica => 3000
  | .medioAmbiente => 1500

/-- [Cataluña 612-6.1], [Cataluña 612-7.1], [Cataluña 612-8.1] Límite de la deducción en porcentaje
de la cuota íntegra autonómica: el 10 % para la lengua y la investigación y el 5 % para el medio
ambiente. -/
def limiteCuotaDonativo : EntidadDonataria → PuntosBasicos
  | .lenguaCatalanaOOccitana => 1000
  | .investigacionCientifica => 1000
  | .medioAmbiente => 500

/-- [Cataluña 612-6], [Cataluña 612-7], [Cataluña 612-8] Deducción por donativos: el porcentaje del
precepto sobre la cantidad donada, sin rebasar el límite en porcentaje de la cuota íntegra
autonómica. -/
def importeDonativo (e : EntidadDonataria) (donativo cuotaIntegraAutonomica : Centimos) : Centimos :=
  minCentimos (aplicarPB donativo (porcentajeDonativo e))
    (aplicarPB cuotaIntegraAutonomica (limiteCuotaDonativo e))

/-- [Cataluña 612-7.1] «La suma de esta deducción junto con la deducción por donativos a favor de
entidades sin finalidad de lucro establecida por la normativa del Estado no puede superar en ningún
caso el porcentaje de deducción del 100 %»: ¿el 30 % autonómico más el porcentaje estatal de la
Ley 49/2002 cabe en el 100 %? -/
def sumaDonativosConElEstadoAdmisible (porcentajeEstatal : PuntosBasicos) : Bool :=
  3000 + porcentajeEstatal ≤ 10000

example : importeDonativo .lenguaCatalanaOOccitana (euros 1000) (euros 6000) = euros 150 := by decide
example : importeDonativo .investigacionCientifica (euros 1000) (euros 6000) = euros 300 := by decide
example : importeDonativo .medioAmbiente (euros 1000) (euros 6000) = euros 150 := by decide
example : importeDonativo .lenguaCatalanaOOccitana (euros 8000) (euros 6000) = euros 600 := by decide
example : importeDonativo .medioAmbiente (euros 5000) (euros 6000) = euros 300 := by decide
example : importeDonativo .investigacionCientifica (euros 1000) (euros 1000) = euros 100 := by decide
example : importeDonativo .medioAmbiente 0 (euros 6000) = 0 := by decide
example : sumaDonativosConElEstadoAdmisible 5000 = true := by decide
example : sumaDonativosConElEstadoAdmisible 8000 = false := by decide

/-- [Cataluña 612-7.1] El 30 % autonómico deja un margen del 70 % a la deducción estatal por donativos
antes de agotar el tope del 100 %. -/
example : sumaDonativosConElEstadoAdmisible 7000 = true := by decide
example : sumaDonativosConElEstadoAdmisible 7001 = false := by decide

/-- [Cataluña 612-6.1], [Cataluña 612-7.1], [Cataluña 612-8.1] La deducción por donativos nunca
supera el límite en porcentaje de la cuota íntegra autonómica. -/
theorem importeDonativo_le_limite (e : EntidadDonataria) (donativo cuotaIntegraAutonomica : Centimos) :
    importeDonativo e donativo cuotaIntegraAutonomica ≤
      aplicarPB cuotaIntegraAutonomica (limiteCuotaDonativo e) := by
  unfold importeDonativo
  exact minCentimos_le_der _ _

/-- [Cataluña 612-7.1], [Cataluña 612-6.1] Con la misma cantidad donada y la misma cuota íntegra
autonómica, la deducción por investigación científica es al menos la de fomento de la lengua, porque
el porcentaje del 30 % supera al del 15 % y el límite de cuota es el mismo. -/
theorem donativoDeInvestigacionAlMenosElDeLengua (donativo cuotaIntegraAutonomica : Centimos) :
    importeDonativo .lenguaCatalanaOOccitana donativo cuotaIntegraAutonomica ≤
      importeDonativo .investigacionCientifica donativo cuotaIntegraAutonomica := by
  unfold importeDonativo porcentajeDonativo limiteCuotaDonativo
  exact minCentimos_mono (aplicarPB_mono donativo (by decide : 1500 ≤ 3000))
    (aplicarPB cuotaIntegraAutonomica 1000)

/-- [Cataluña 612-8.1], [Cataluña 612-7.1] El límite de la deducción por donativos al medio ambiente
es la mitad del de la investigación científica: el 5 % frente al 10 % de la cuota íntegra
autonómica. -/
theorem limiteDelMedioAmbienteEsLaMitad :
    limiteCuotaDonativo .medioAmbiente * 2 = limiteCuotaDonativo .investigacionCientifica := by
  decide

/-- [Cataluña 612-7.1] La suma del 30 % autonómico con la deducción estatal de donativos de la
Ley 49/2002 solo cabe en el 100 % mientras el porcentaje estatal no pase del 70 %. -/
theorem margenParaLaDeduccionEstatal (porcentajeEstatal : PuntosBasicos) :
    sumaDonativosConElEstadoAdmisible porcentajeEstatal = true ↔ porcentajeEstatal ≤ 7000 := by
  unfold sumaDonativosConElEstadoAdmisible
  constructor
  · intro h
    have h' : 3000 + porcentajeEstatal ≤ 10000 := of_decide_eq_true h
    have h2 : 3000 + porcentajeEstatal ≤ 3000 + 7000 := by
      rw [show (3000 : PuntosBasicos) + 7000 = 10000 by decide]
      exact h'
    exact Nat.le_of_add_le_add_left h2
  · intro h
    refine decide_eq_true ?_
    have h2 : 3000 + porcentajeEstatal ≤ 3000 + 7000 := Nat.add_le_add_left h 3000
    rwa [show (3000 : PuntosBasicos) + 7000 = 10000 by decide] at h2

/-! ## Inversión de un ángel inversor (art. 612-9) -/

/-- [Cataluña 612-9.2.a)] Participación máxima del contribuyente, computada junto con la de su cónyuge
o personas unidas por razón de parentesco en línea directa o colateral por consanguinidad o afinidad
hasta el tercer grado: 35 % del capital social o de los derechos de voto. -/
def participacionMaximaPB : PuntosBasicos := 3500

/-- [Cataluña 612-9.2.b).6.º] Volumen máximo de facturación anual de la entidad: un millón de euros. -/
def facturacionMaxima : Centimos := euros 1000000

/-- [Cataluña 612-9.1] Importe máximo de la deducción por inversión de un ángel inversor: 12.000 € por
persona contribuyente. El precepto añade que «en caso de declaración conjunta estos límites se aplican
a cada una de las personas contribuyentes», de modo que el tope no se reparte entre los cónyuges; este
módulo liquida a un solo sujeto, como `totalDeduccionesCataluna`, y el tope de una declaración
conjunta se obtiene de `limiteAngelInversorConjunta`. -/
def limiteAngelInversor : Centimos := euros 12000

/-- [Cataluña 612-9.1] Tope de la deducción por ángel inversor de una declaración conjunta: los
12.000 € se aplican «a cada una de las personas contribuyentes», de modo que dos declarantes alcanzan
24.000 €. -/
def limiteAngelInversorConjunta (numeroDeContribuyentes : Nat) : Centimos :=
  limiteAngelInversor * numeroDeContribuyentes

example : limiteAngelInversorConjunta 0 = 0 := by decide
example : limiteAngelInversorConjunta 1 = euros 12000 := by decide
example : limiteAngelInversorConjunta 2 = euros 24000 := by decide

/-- [Cataluña 612-9.1], [Cataluña 612-9.4] Porcentaje de la deducción: el 40 % de las cantidades
invertidas y el 50 % cuando la sociedad ha sido creada o participada por universidades o centros de
investigación. -/
def porcentajeAngelInversor : Bool → PuntosBasicos
  | true => 5000
  | false => 4000

/-- Datos de la inversión y de la entidad a efectos de la deducción por ángel inversor del
art. 612-9. -/
structure DatosAngelInversor where
  /-- [Cataluña 612-9.1] Cantidades invertidas en el ejercicio, en céntimos. -/
  inversion : Centimos := 0
  /-- [Cataluña 612-9.2.a)] Participación del contribuyente con su cónyuge y parientes hasta el
  tercer grado, en puntos básicos del capital social o de los derechos de voto. -/
  participacionPB : PuntosBasicos := 0
  /-- [Cataluña 612-9.2.b).1.º] La entidad es sociedad anónima, limitada, anónima laboral o limitada
  laboral. -/
  formaAdmitida : Bool := true
  /-- [Cataluña 612-9.2.b).2.º] Domicilio social y fiscal en Cataluña. -/
  domicilioEnCataluna : Bool := true
  /-- [Cataluña 612-9.2.b).3.º] Desempeña una actividad económica y no tiene por actividad principal la
  gestión de un patrimonio mobiliario o inmobiliario. -/
  actividadEconomica : Bool := true
  /-- [Cataluña 612-9.2.b).4.º] Cuenta con una persona ocupada con contrato laboral a jornada completa
  en el régimen general de la Seguridad Social. -/
  personaOcupada : Bool := true
  /-- [Cataluña 612-9.2.b).5.º] En las ampliaciones de capital, la sociedad se constituyó en los tres
  años anteriores y no cotiza en el mercado nacional de valores ni en el mercado alternativo
  bursátil. -/
  ampliacionEnPlazoSinCotizacion : Bool := true
  /-- [Cataluña 612-9.2.b).6.º] Volumen de facturación anual, en céntimos. -/
  facturacion : Centimos := 0
  /-- [Cataluña 612-9.2.c)] No desempeña funciones ejecutivas o de dirección ni mantiene una relación
  laboral con la entidad. -/
  sinFuncionesEjecutivas : Bool := true
  /-- [Cataluña 612-9.2.d)] La operación consta en escritura pública con la identidad de los inversores
  y el importe de cada inversión. -/
  escrituraPublica : Bool := true
  /-- [Cataluña 612-9.2.e)] Las participaciones se mantienen en el patrimonio del contribuyente un
  período mínimo de tres años. -/
  mantenimientoTresAnios : Bool := true
  /-- [Cataluña 612-9.2.f)] Los requisitos de los apartados segundo, tercero y cuarto del apartado 2.b)
  —domicilio social y fiscal en Cataluña, actividad económica y persona ocupada a jornada completa— y
  el límite del 35 % del apartado 2.a) se cumplen durante un período mínimo de tres años a partir de la
  fecha de efectividad del acuerdo de ampliación de capital o de constitución. -/
  requisitosMantenidosTresAnios : Bool := true
  /-- [Cataluña 612-9.4] La sociedad ha sido creada o participada por universidades o centros de
  investigación. -/
  creadaOParticipadaPorUniversidad : Bool := false
  deriving Repr, DecidableEq

/-- [Cataluña 612-9.2] ¿Se cumplen los requisitos de la participación, de la entidad y de la operación
que condicionan la deducción, incluidos los dos mantenimientos de tres años: el de las participaciones
del apartado 2.e) y el de los requisitos de los apartados 2.b).2.º a 2.b).4.º y del límite del 35 % del
apartado 2.a) que exige el apartado 2.f)? -/
def DatosAngelInversor.cumpleRequisitos (d : DatosAngelInversor) : Bool :=
  decide (d.participacionPB ≤ participacionMaximaPB) && d.formaAdmitida && d.domicilioEnCataluna &&
    d.actividadEconomica && d.personaOcupada && d.ampliacionEnPlazoSinCotizacion &&
    decide (d.facturacion ≤ facturacionMaxima) && d.sinFuncionesEjecutivas && d.escrituraPublica &&
    d.mantenimientoTresAnios && d.requisitosMantenidosTresAnios

/-- [Cataluña 612-9.1], [Cataluña 612-9.4] Deducción por inversión de un ángel inversor: el 40 % —el
50 % si la sociedad la han creado o participan universidades o centros de investigación— de las
cantidades invertidas, con el tope de 12.000 €, y solo si se cumplen los requisitos del apartado 2.

Simplificación: el modelo liquida la deducción con el período de tres años de los apartados 2.e) y 2.f)
ya resuelto, recibiendo los dos mantenimientos como hechos, de modo que no hay un momento distinto para
la deducción concedida en el ejercicio de la inversión y perdida después: ese supuesto se liquida con
`importeARecuperarPorIncumplimiento`.
Caso: inversión de 10.000 € en una sociedad que traslada su domicilio social fuera de Cataluña al
segundo año: con `requisitosMantenidosTresAnios := false` el modelo no reconoce los 4.000 € del 40 % y,
si se hubieran practicado, la regularización del apartado 3 añade los intereses de demora.
Fuente: [Cataluña 612-9.2.f)] y [Cataluña 612-9.3] (BOE-A-2024-6951). -/
def importeAngelInversor (d : DatosAngelInversor) : Centimos :=
  if d.cumpleRequisitos then
    minCentimos (aplicarPB d.inversion (porcentajeAngelInversor d.creadaOParticipadaPorUniversidad))
      limiteAngelInversor
  else 0

/-- [Cataluña 612-9.3] Regularización por incumplimiento de los requisitos de los apartados 2.a), 2.e)
y 2.f): el contribuyente incluye en la declaración del ejercicio del incumplimiento la parte del
impuesto que dejó de pagar y los intereses de demora devengados. Son los tres requisitos que el
precepto somete a comprobación posterior, y `DatosAngelInversor.cumpleRequisitos` los exige ya como
hechos del período de tres años (simplificación de `importeAngelInversor`); esta función los cuantifica
sin encadenarse automáticamente, recibiendo la deducción practicada y el importe de los intereses de
demora, que el texto no cuantifica. -/
def importeARecuperarPorIncumplimiento (deduccionPracticada interesesDemora : Centimos) : Centimos :=
  deduccionPracticada + interesesDemora

example : importeAngelInversor { inversion := euros 10000 } = euros 4000 := by decide
example : importeAngelInversor { inversion := euros 40000 } = euros 12000 := by decide
example : importeAngelInversor { inversion := euros 30000 } = euros 12000 := by decide
example : importeAngelInversor { inversion := euros 29000 } = eurosConCentimos 11600 0 := by decide
example :
    importeAngelInversor { inversion := euros 10000, creadaOParticipadaPorUniversidad := true } =
      euros 5000 := by decide
example :
    importeAngelInversor { inversion := euros 23000, creadaOParticipadaPorUniversidad := true } =
      eurosConCentimos 11500 0 := by decide
example :
    importeAngelInversor { inversion := euros 24000, creadaOParticipadaPorUniversidad := true } =
      euros 12000 := by decide
example : importeAngelInversor { inversion := euros 10000, participacionPB := 3500 } = euros 4000 :=
  by decide
example : importeAngelInversor { inversion := euros 10000, participacionPB := 3501 } = 0 := by decide
example : importeAngelInversor { inversion := euros 10000, facturacion := euros 1000000 } = euros 4000 :=
  by decide
example : importeAngelInversor { inversion := euros 10000, facturacion := euros 1000001 } = 0 := by decide
example : importeAngelInversor { inversion := euros 10000, domicilioEnCataluna := false } = 0 := by decide
example : importeAngelInversor { inversion := euros 10000, escrituraPublica := false } = 0 := by decide
example : importeAngelInversor { inversion := euros 10000, mantenimientoTresAnios := false } = 0 :=
  by decide
example : importeAngelInversor { inversion := euros 10000, requisitosMantenidosTresAnios := false } = 0 :=
  by decide
example : importeAngelInversor { inversion := euros 10000, requisitosMantenidosTresAnios := true } =
  euros 4000 := by decide
example : importeARecuperarPorIncumplimiento (euros 4000) (euros 120) = euros 4120 := by decide

/-- [Cataluña 612-9.1] La deducción por ángel inversor nunca supera los 12.000 €. -/
theorem importeAngelInversor_le_limite (d : DatosAngelInversor) :
    importeAngelInversor d ≤ limiteAngelInversor := by
  unfold importeAngelInversor
  split
  · exact minCentimos_le_der _ _
  · exact Nat.zero_le _

/-- [Cataluña 612-9.1] La deducción por ángel inversor nunca supera el porcentaje de la inversión que
corresponde al precepto. -/
theorem importeAngelInversor_le_porcentaje (d : DatosAngelInversor) :
    importeAngelInversor d ≤ aplicarPB d.inversion (porcentajeAngelInversor d.creadaOParticipadaPorUniversidad) := by
  unfold importeAngelInversor
  split
  · exact minCentimos_le_izq _ _
  · exact Nat.zero_le _

/-- [Cataluña 612-9.1], [Cataluña 612-9.4] La participación de universidades o centros de
investigación en la sociedad eleva la deducción: un 50 % frente a un 40 %. -/
theorem laUniversidadElevaElPorcentaje :
    porcentajeAngelInversor false ≤ porcentajeAngelInversor true := by
  decide

/-- [Cataluña 612-9.1] Con un solo contribuyente, el tope de la declaración conjunta coincide con el
individual de 12.000 €. -/
theorem limiteAngelInversorConjunta_individual :
    limiteAngelInversorConjunta 1 = limiteAngelInversor := by decide

/-- [Cataluña 612-9.1] En la declaración conjunta los 12.000 € se aplican «a cada una de las personas
contribuyentes», de modo que el tope de la unidad familiar no disminuye al añadir declarantes: la
declaración conjunta no reparte el límite, lo multiplica. -/
theorem limiteAngelInversorConjunta_monotona {m n : Nat} (h : m ≤ n) :
    limiteAngelInversorConjunta m ≤ limiteAngelInversorConjunta n := by
  unfold limiteAngelInversorConjunta
  exact Nat.mul_le_mul_left _ h

/-- [Cataluña 612-9.2.f)] Si los requisitos de los apartados 2.b).2.º a 2.b).4.º y el límite del 35 %
del apartado 2.a) no se mantienen los tres años que exige el apartado 2.f), no hay deducción por ángel
inversor aunque la inversión y las demás condiciones se cumplan. -/
theorem sinMantenimientoDeLosRequisitosNoHayDeduccion (d : DatosAngelInversor)
    (h : d.requisitosMantenidosTresAnios = false) : importeAngelInversor d = 0 := by
  simp [importeAngelInversor, DatosAngelInversor.cumpleRequisitos, h]

/-- [Cataluña 612-9.2] Sin los requisitos del apartado 2 no hay deducción, aunque la inversión sea
elevada. -/
theorem sinRequisitosNoHayDeduccion (d : DatosAngelInversor) (h : d.cumpleRequisitos = false) :
    importeAngelInversor d = 0 := by
  simp [importeAngelInversor, h]

/-- [Cataluña 612-9.3] Lo que se recupera por incumplimiento nunca es menos que la deducción
practicada, porque a ella se suman los intereses de demora. -/
theorem deduccionPracticada_le_recuperacion (deduccionPracticada interesesDemora : Centimos) :
    deduccionPracticada ≤ importeARecuperarPorIncumplimiento deduccionPracticada interesesDemora := by
  unfold importeARecuperarPorIncumplimiento
  exact Nat.le_add_right _ _

/-- [LIRPF 68.1.1.º], [Cataluña 612-9] Las cantidades invertidas por las que se practica la deducción
autonómica del ángel inversor no forman parte de la base estatal de la deducción por inversión en
empresas de nueva o reciente creación: la misma aportación no se deduce dos veces. -/
theorem angelInversorExcluyeLaBaseEstatal
    (i : LeyEspanola.IRPF.Deducciones.InversionNuevaEmpresa) (h : i.deduccionAutonomica = true) :
    LeyEspanola.IRPF.Deducciones.baseNuevaEmpresa i = 0 :=
  LeyEspanola.IRPF.Deducciones.baseNuevaEmpresa_deduccionAutonomica i h

/-! ## Total de las deducciones autonómicas de Cataluña -/

/-- Datos del contribuyente para las siete deducciones autonómicas que este módulo formaliza. -/
structure DatosCataluna where
  /-- [Cataluña 612-3] Datos del alquiler de la vivienda habitual. -/
  alquiler : DatosAlquiler := {}
  /-- [Cataluña 612-1] Clase de declaración a efectos del nacimiento, la adopción o el acogimiento. -/
  claseDeclaracion : ClaseDeclaracion := .individualProgenitor
  /-- [Cataluña 612-2] El contribuyente ha quedado viudo en el ejercicio o en los dos anteriores. -/
  viudo : Bool := false
  /-- [Cataluña 612-2] Ejercicios transcurridos desde el fallecimiento: 0 en el del fallecimiento. -/
  ejerciciosDesdeElFallecimiento : Nat := 0
  /-- [Cataluña 612-2] Tiene a su cargo descendientes que computan a efectos del mínimo por
  descendientes. -/
  descendientesACargo : Bool := false
  /-- [Cataluña 612-1] Hijos nacidos en el período impositivo. -/
  hijosPorNacimiento : Nat := 0
  /-- [Cataluña 612-1] Hijos adoptados en el período impositivo. -/
  hijosPorAdopcion : Nat := 0
  /-- [Cataluña 612-1] Menores acogidos en el período impositivo. -/
  hijosPorAcogimiento : Nat := 0
  /-- [Cataluña 612-5] Datos de los préstamos para estudios de máster y de doctorado. -/
  intereses : DatosIntereses := {}
  /-- [Cataluña 612-6] Donativos para el fomento de la lengua catalana u occitana, en céntimos. -/
  donativoLengua : Centimos := 0
  /-- [Cataluña 612-7] Donativos para la investigación científica y la innovación, en céntimos. -/
  donativoInvestigacion : Centimos := 0
  /-- [Cataluña 612-8] Donativos en beneficio del medio ambiente, en céntimos. -/
  donativoMedioAmbiente : Centimos := 0
  /-- Cuota íntegra autonómica del ejercicio, base de los límites de los arts. 612-6 a 612-8. -/
  cuotaIntegraAutonomica : Centimos := 0
  /-- [Cataluña 612-9] Datos de la inversión como ángel inversor. -/
  angelInversor : DatosAngelInversor := {}
  /-- [Cataluña 612-4] Cantidades satisfechas por la rehabilitación de la vivienda habitual. -/
  rehabilitacion : Centimos := 0
  deriving Repr, DecidableEq

/-- [Cataluña 612-6.1], [Cataluña 612-7.1], [Cataluña 612-8.1] Suma de las tres deducciones por
donativos del libro sexto. Cada sumando lleva su propio límite en porcentaje de la cuota íntegra
autonómica; el tope del 100 % del art. 612-7.1 —la suma de la deducción autonómica con la deducción
estatal por donativos de la Ley 49/2002— y la cláusula común de los tres apartados 1, que permite
aplicar la deducción «junto con la reducción porcentual que corresponda sobre el importe total de las
deducciones de la cuota establecidas por la Ley del Estado», no se restan aquí: se comprueban fuera del
módulo con `sumaDonativosConElEstadoAdmisible`, como declara la simplificación de la cabecera. Por eso
la suma puede rebasar el 100 % del art. 612-7.1 si la deducción estatal es alta. -/
def importeDonativosCataluna (d : DatosCataluna) : Centimos :=
  importeDonativo .lenguaCatalanaOOccitana d.donativoLengua d.cuotaIntegraAutonomica +
    importeDonativo .investigacionCientifica d.donativoInvestigacion d.cuotaIntegraAutonomica +
      importeDonativo .medioAmbiente d.donativoMedioAmbiente d.cuotaIntegraAutonomica

/-- [Cataluña 612-1], [Cataluña 612-3], [Cataluña 612-4], [Cataluña 612-5], [Cataluña 612-6],
[Cataluña 612-7], [Cataluña 612-8], [Cataluña 612-9] Total de las deducciones de la cuota íntegra
autonómica de Cataluña: la suma de las siete deducciones del capítulo II del título I que este módulo
formaliza, aplicadas a un mismo contribuyente y a un mismo ejercicio. -/
def totalDeduccionesCataluna (d : DatosCataluna) (c : Criterios := {})
    (p : ParametrosAlquiler := parametrosAlquiler2025) : Centimos :=
  importeAlquiler d.alquiler c p +
    importeNacimientoAdopcionAcogimiento d.claseDeclaracion d.hijosPorNacimiento d.hijosPorAdopcion
        d.hijosPorAcogimiento c +
      importeViudedad d.viudo d.ejerciciosDesdeElFallecimiento d.descendientesACargo +
        importeInteresesMasterDoctorado d.intereses + importeDonativosCataluna d +
          importeAngelInversor d.angelInversor + importeRehabilitacion d.rehabilitacion

example : totalDeduccionesCataluna {} = 0 := by decide
example : totalDeduccionesCataluna { viudo := true, descendientesACargo := true } = euros 300 :=
  by decide
example : totalDeduccionesCataluna { viudo := true, ejerciciosDesdeElFallecimiento := 3 } = 0 :=
  by decide

/-- [Cataluña 612-1], [Cataluña 612-3], [Cataluña 612-4], [Cataluña 612-6], [Cataluña 612-7],
[Cataluña 612-9] Caso completo: declaración conjunta con familia numerosa, dos hijos nacidos,
8.400 € de alquiler, una base imponible menos el mínimo de 38.000 €, 250 € de intereses de un préstamo
de la Agencia de Gestión de Ayudas Universitarias e Investigación, 1.000 € de donativo a la
investigación con una cuota íntegra autonómica de 6.000 €, 5.000 € invertidos como ángel inversor y
12.000 € satisfechos por la rehabilitación de la vivienda. La deducción es de 4.125,60 €. -/
example :
    totalDeduccionesCataluna
      { alquiler :=
          { edad := 45, familiaNumerosaOMonoparental := true, tributacionConjunta := true,
            baseImponibleMenosMinimo := euros 38000, gastoAlquiler := euros 8400 }
        claseDeclaracion := .conjuntaProgenitores
        hijosPorNacimiento := 2
        intereses := { intereses := euros 250, prestamoAGAUR := true }
        donativoInvestigacion := euros 1000
        cuotaIntegraAutonomica := euros 6000
        angelInversor := { inversion := euros 5000 }
        rehabilitacion := euros 12000 } = eurosConCentimos 4125 60 := by decide

example :
    importeDonativosCataluna
      { donativoLengua := euros 1000, donativoInvestigacion := euros 1000,
        donativoMedioAmbiente := euros 1000, cuotaIntegraAutonomica := euros 6000 } = euros 600 :=
  by decide

/-- [Cataluña 612-7.1] La suma de los donativos no resta el tope del 100 %: con 1.000 € a la
investigación y una cuota íntegra autonómica de 6.000 € da los 300 € del 30 % aunque una deducción
estatal del 80 % de la misma aportación lleve la suma al 110 %, que `sumaDonativosConElEstadoAdmisible`
rechaza. -/
example :
    importeDonativosCataluna
      { donativoInvestigacion := euros 1000, cuotaIntegraAutonomica := euros 6000 } = euros 300 := by
  decide

example :
    totalDeduccionesCataluna
      { alquiler := { edad := 34, gastoAlquiler := euros 4500 }
        claseDeclaracion := .individualProgenitor
        hijosPorNacimiento := 1 } = euros 600 := by decide

example :
    totalDeduccionesCataluna
      { alquiler := { edad := 34, gastoAlquiler := euros 4500 }
        claseDeclaracion := .individualProgenitor
        hijosPorNacimiento := 1 } {} (p := parametrosAlquiler2024) = euros 150 := by decide

/-- [Cataluña 612-6], [Cataluña 612-7], [Cataluña 612-8] Tope conjunto de las tres deducciones por
donativos: el 10 %, el 10 % y el 5 % de la cuota íntegra autonómica. -/
def topeDonativos (cuotaIntegraAutonomica : Centimos) : Centimos :=
  aplicarPB cuotaIntegraAutonomica 1000 + aplicarPB cuotaIntegraAutonomica 1000 +
    aplicarPB cuotaIntegraAutonomica 500

/-- [Cataluña 612-6], [Cataluña 612-7], [Cataluña 612-8] La suma de las tres deducciones por donativos
no rebasa su tope conjunto. -/
theorem importeDonativosCataluna_le_tope (d : DatosCataluna) :
    importeDonativosCataluna d ≤ topeDonativos d.cuotaIntegraAutonomica := by
  unfold importeDonativosCataluna topeDonativos importeDonativo porcentajeDonativo limiteCuotaDonativo
  exact Nat.add_le_add (Nat.add_le_add (minCentimos_le_der _ _) (minCentimos_le_der _ _))
    (minCentimos_le_der _ _)

/-- El primer sumando de una suma de siete importes no la supera. -/
theorem primeroDeSiete_le_suma (a b c d e f g : Centimos) : a ≤ a + b + c + d + e + f + g := by
  refine Nat.le_trans (Nat.le_add_right a b) ?_
  refine Nat.le_trans (Nat.le_add_right (a + b) c) ?_
  refine Nat.le_trans (Nat.le_add_right (a + b + c) d) ?_
  refine Nat.le_trans (Nat.le_add_right (a + b + c + d) e) ?_
  refine Nat.le_trans (Nat.le_add_right (a + b + c + d + e) f) ?_
  exact Nat.le_add_right (a + b + c + d + e + f) g

/-- El tercer sumando de una suma de siete importes no la supera. -/
theorem terceroDeSiete_le_suma (a b c d e f g : Centimos) : c ≤ a + b + c + d + e + f + g := by
  refine Nat.le_trans (Nat.le_add_left c (a + b)) ?_
  refine Nat.le_trans (Nat.le_add_right (a + b + c) d) ?_
  refine Nat.le_trans (Nat.le_add_right (a + b + c + d) e) ?_
  refine Nat.le_trans (Nat.le_add_right (a + b + c + d + e) f) ?_
  exact Nat.le_add_right (a + b + c + d + e + f) g

/-- El sexto sumando de una suma de siete importes no la supera. -/
theorem sextoDeSiete_le_suma (a b c d e f g : Centimos) : f ≤ a + b + c + d + e + f + g := by
  refine Nat.le_trans (Nat.le_add_left f (a + b + c + d + e)) ?_
  exact Nat.le_add_right (a + b + c + d + e + f) g

/-- El séptimo sumando de una suma de siete importes no la supera. -/
theorem septimoDeSiete_le_suma (a b c d e f g : Centimos) : g ≤ a + b + c + d + e + f + g := by
  exact Nat.le_add_left g (a + b + c + d + e + f)

/-- La suma de siete importes acotados por otros siete no supera la suma de las cotas. -/
theorem sumaDeSieteAcotada {a b c d e f g a' b' c' d' e' f' g' : Centimos}
    (h1 : a ≤ a') (h2 : b ≤ b') (h3 : c ≤ c') (h4 : d ≤ d') (h5 : e ≤ e') (h6 : f ≤ f')
    (h7 : g ≤ g') : a + b + c + d + e + f + g ≤ a' + b' + c' + d' + e' + f' + g' := by
  exact Nat.add_le_add
    (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add h1 h2) h3) h4) h5)
      h6) h7

/-- [Cataluña 612-3], [Cataluña 612-1], [Cataluña 612-6], [Cataluña 612-7], [Cataluña 612-8],
[Cataluña 612-9], [Cataluña 612-4] El total nunca baja de la deducción por alquiler, que es el primer
sumando. -/
theorem totalDeduccionesCataluna_ge_alquiler (d : DatosCataluna) (c : Criterios)
    (p : ParametrosAlquiler) :
    importeAlquiler d.alquiler c p ≤ totalDeduccionesCataluna d c p := by
  unfold totalDeduccionesCataluna
  exact primeroDeSiete_le_suma _ _ _ _ _ _ _

/-- [Cataluña 612-2] El total nunca baja de la deducción por viudedad. -/
theorem totalDeduccionesCataluna_ge_viudedad (d : DatosCataluna) (c : Criterios)
    (p : ParametrosAlquiler) :
    importeViudedad d.viudo d.ejerciciosDesdeElFallecimiento d.descendientesACargo ≤
      totalDeduccionesCataluna d c p := by
  unfold totalDeduccionesCataluna
  exact terceroDeSiete_le_suma _ _ _ _ _ _ _

/-- [Cataluña 612-3], [Cataluña 612-4] El total nunca baja de la deducción por rehabilitación de la
vivienda habitual, que es el último sumando. -/
theorem totalDeduccionesCataluna_ge_rehabilitacion (d : DatosCataluna) (c : Criterios)
    (p : ParametrosAlquiler) :
    importeRehabilitacion d.rehabilitacion ≤ totalDeduccionesCataluna d c p := by
  unfold totalDeduccionesCataluna
  exact septimoDeSiete_le_suma _ _ _ _ _ _ _

/-- [Cataluña 612-9] El total nunca baja de la deducción por inversión de un ángel inversor. -/
theorem totalDeduccionesCataluna_ge_angel (d : DatosCataluna) (c : Criterios)
    (p : ParametrosAlquiler) :
    importeAngelInversor d.angelInversor ≤ totalDeduccionesCataluna d c p := by
  unfold totalDeduccionesCataluna
  exact sextoDeSiete_le_suma _ _ _ _ _ _ _

/-- [Cataluña 612-1], [Cataluña 612-3], [Cataluña 612-5], [Cataluña 612-6], [Cataluña 612-7],
[Cataluña 612-8], [Cataluña 612-9] El total de las deducciones autonómicas catalanas nunca rebasa la
suma de las cotas de sus sumandos: la propia deducción por alquiler y por nacimiento, adopción o
acogimiento —que ya llevan sus topes—, los 300 € de la viudedad con descendientes a cargo, los
intereses de los préstamos —que se deducen íntegros y sin límite—, el 10 %, el 10 % y el 5 % de la
cuota íntegra autonómica en los donativos, los 12.000 € del ángel inversor y los 135,60 € de la
rehabilitación de la vivienda habitual. -/
theorem totalDeduccionesCataluna_acotado (d : DatosCataluna) (c : Criterios)
    (p : ParametrosAlquiler) :
    totalDeduccionesCataluna d c p ≤
      importeAlquiler d.alquiler c p +
        importeNacimientoAdopcionAcogimiento d.claseDeclaracion d.hijosPorNacimiento
            d.hijosPorAdopcion d.hijosPorAcogimiento c +
          euros 300 + importeInteresesMasterDoctorado d.intereses +
            topeDonativos d.cuotaIntegraAutonomica + limiteAngelInversor + eurosConCentimos 135 60 := by
  unfold totalDeduccionesCataluna
  exact sumaDeSieteAcotada (Nat.le_refl _) (Nat.le_refl _)
    (importeViudedad_le_trescientos d.viudo d.ejerciciosDesdeElFallecimiento d.descendientesACargo)
    (Nat.le_refl _) (importeDonativosCataluna_le_tope d) (importeAngelInversor_le_limite d.angelInversor)
    (importeRehabilitacion_le d.rehabilitacion)

end LeyEspanola.Territorial.DeduccionesIRPFCataluna
