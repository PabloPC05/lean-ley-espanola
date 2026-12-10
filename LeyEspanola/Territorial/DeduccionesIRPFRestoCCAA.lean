import LeyEspanola.IRPF.Tipos
import LeyEspanola.FinanciacionCCAA.Tipos

/-!
# IRPF: deducciones autonómicas de las diez comunidades de régimen común que faltaban

El art. 46.1.c) de la Ley 22/2009, de 18 de diciembre, deja a cada comunidad autónoma de régimen
común la competencia para establecer deducciones sobre la cuota íntegra autonómica del IRPF, y cada
comunidad las regula en su norma de tributos cedidos. `LeyEspanola.Territorial.IRPFAutonomico`
parametriza las escalas, los mínimos y las deducciones de Madrid, Galicia, Cataluña, Andalucía y la
Comunitat Valenciana. Este módulo formaliza **la misma capa para las diez comunidades que faltaban**
—Aragón, Principado de Asturias, Illes Balears, Canarias, Cantabria, Castilla-La Mancha, Castilla y
León, Extremadura, Región de Murcia y La Rioja—, con una estructura común y **cuatro familias de
deducción**, que son las que este módulo formaliza: el arrendamiento de la vivienda habitual, el
nacimiento o la adopción de hijos, los gastos de guardería y la familia numerosa. No son las cuatro
familias que las diez regulan con los mismos requisitos: cada comunidad regula además otras y alguna
de estas cuatro falta en su norma o tiene un supuesto distinto, como se anota en cada instancia.

Citas que se abrevian en los docstrings:

* [Aragón] Decreto Legislativo 1/2005, de 26 de septiembre, del Gobierno de Aragón, por el que se
  aprueba el texto refundido de las disposiciones dictadas por la Comunidad Autónoma de Aragón en
  materia de tributos cedidos.
* [Asturias] Decreto Legislativo 2/2014, de 22 de octubre, por el que se aprueba el texto refundido de
  las disposiciones legales del Principado de Asturias en materia de tributos cedidos por el Estado
  (`BOE-A-2015-945`), art. 7 (arrendamiento de vivienda habitual).
* [Illes Balears] Decreto Legislativo 1/2014, de 6 de junio, por el que se aprueba el Texto Refundido
  de las disposiciones legales de la Comunidad Autónoma de las Illes Balears en materia de tributos
  cedidos por el Estado (`BOE-A-2014-6925`).
* [Canarias] Decreto Legislativo 1/2009, de 21 de abril, por el que se aprueba el texto refundido de
  las disposiciones legales vigentes dictadas por la Comunidad Autónoma de Canarias en materia de
  tributos cedidos por el Estado, arts. 10 (nacimiento o adopción), 12 (gastos de custodia en
  guarderías), 13 (familia numerosa) y 15 (alquiler de vivienda habitual).
* [Cantabria] Decreto Legislativo 62/2008, de 19 de junio, por el que se aprueba el texto refundido de
  las disposiciones legales de la Comunidad Autónoma de Cantabria en materia de tributos cedidos por
  el Estado.
* [Castilla-La Mancha] Ley 8/2013, de 21 de noviembre, de Medidas Tributarias de Castilla-La Mancha
  (`BOE-A-2014-1368`), que recoge las deducciones autonómicas del IRPF de la Comunidad.
* [Castilla y León] Decreto Legislativo 1/2013, de 21 de marzo, por el que se aprueba el texto
  refundido de las disposiciones legales de la Comunidad de Castilla y León en materia de tributos
  propios y cedidos.
* [Extremadura] Decreto Legislativo 1/2018, de 10 de abril, por el que se aprueba el texto refundido de
  las disposiciones legales de la Comunidad Autónoma de Extremadura en materia de tributos cedidos por
  el Estado (`BOE-A-2018-8159`).
* [Región de Murcia] Decreto Legislativo 1/2010, de 5 de noviembre, por el que se aprueba el Texto
  Refundido de las disposiciones legales vigentes en la Región de Murcia en materia de tributos
  cedidos (`BOE-A-2011-10542`).
* [La Rioja] Ley 10/2017, de 27 de octubre, por la que se consolidan las disposiciones legales de la
  Comunidad Autónoma de La Rioja en materia de impuestos propios y tributos cedidos
  (`BOE-A-2017-13750`).

Formalizado:

* el vocabulario común de la capa autonómica de deducciones: la clase de deducción
  (`ClaseDeduccion`), la categoría de familia numerosa (`CategoriaFamiliaNumerosa`), los datos del
  contribuyente que las normas comprueban (`Sujeto`, con los contribuyentes que comparten la deducción
  cuando el tope es de la unidad familiar) y la **variante** de una deducción (`Variante`): el
  porcentaje sobre el gasto acreditado, la cuantía por unidad, el tope anual —con el tope propio de la
  tributación conjunta y la marca de si es un tope por unidad familiar—, la edad mínima y máxima, los
  límites de base imponible total, de base imponible general y de base imponible del ahorro, el mínimo
  de gasto sobre la base, la categoría de familia numerosa exigida y las demás condiciones subjetivas
  (residencia en municipio pequeño o en concejo en riesgo de despoblamiento, progenitores que trabajan,
  grado de discapacidad, ausencia de actividad laboral y edad de los descendientes a cargo);
* la aplicabilidad de una variante (`Variante.cumple`, con su predicado `Variante.Cumple` y su
  instancia `Decidable`) y su importe (`Variante.importe`), con el tope aplicado sobre el bruto
  —cuantía por unidad más porcentaje del gasto—;
* la regla de preferencia de las normas que escalonan la deducción en varios tramos según la edad, la
  categoría de familia numerosa o la residencia: se aplica el **primer** tramo que cumple sus
  requisitos (`importeDeVariantes`), con el teorema de que toda deducción procede de un tramo que
  cumple sus requisitos;
* la tabla de cuantías por orden del hijo nacido o adoptado (`TablaNacimiento`), que distingue las
  comunidades que pagan **por hijo según el orden** de las que pagan **por parto o adopción** según el
  número de hijos del mismo parto (Castilla-La Mancha), con el tramo reforzado por renta de Aragón,
  los límites de base imponible de Canarias, Illes Balears y Murcia y la reducción al 50 por 100 que
  Illes Balears aplica cuando el contribuyente supera su límite de renta;
* el registro `ParametrosDeduccionesCCAA` —comunidad, ejercicio, norma y las cuatro familias de
  deducciones— y la función `totalDeduccionesCCAA`, que suma el arrendamiento, el nacimiento, la
  guardería y la familia numerosa, más `importeDeLaClase` para consultar una sola familia y
  `cuotaTrasDeducciones` para restarlas de la cuota íntegra autonómica;
* las diez parametrizaciones verificadas: Aragón, Asturias, Illes Balears, Canarias, Cantabria,
  Castilla-La Mancha, Castilla y León, Extremadura, Región de Murcia y La Rioja, cada una con su norma
  citada en el docstring de su declaración y con el ejercicio 2025;
* la consulta `parametrosDe` y la lista `lasDiezComunidades`.

Simplificaciones:

* Las deducciones se reciben ya parametrizadas y **no se comprueban los requisitos documentales**
  (empadronamiento, contrato de arrendamiento, inscripción en guardería autorizada, título de familia
  numerosa expedido por la autoridad competente, reparto del gasto entre los dos progenitores cuando
  los hijos conviven con ambos; el tope que se fija por unidad familiar sí se reparte, como explica la
  simplificación de los topes).
  Caso: la deducción canaria por gastos de custodia del art. 12 exige guardería «autorizada para su
  apertura y funcionamiento»; el modelo aplica el 18 por 100 sobre el gasto que se le pasa en
  `gastosGuarderia` sin comprobar la autorización.
  Fuente: [Canarias] arts. 10 a 15 y las demás normas autonómicas citadas en cada instancia.
* El tope anual que la norma fija **por hijo** se aplica a la **deducción entera del contribuyente** y
  no por cada hijo, porque el sujeto lleva un único importe de gasto; el que la norma fija **por unidad
  familiar** se reparte entre los contribuyentes con derecho a la deducción
  (`Variante.topePorUnidadFamiliar` y `Sujeto.contribuyentesConDerecho`), porque el sujeto representa a
  uno solo de ellos, y no se reparte en tributación conjunta, que es una sola declaración.
  Caso: dos hijos en guardería con 1.000 € de gasto cada uno en La Rioja dan 400 € con el tope
  modelado —el 20 por 100 de los 2.000 €— y 800 € si el tope de 600 € se aplicara a cada hijo; los dos
  progenitores extremeños que declaran por separado con 3.000 € de guardería deducen 200 € cada uno y
  400 € entre los dos, no 400 € cada uno.
  Fuente: [La Rioja] (deducción por gastos en escuelas infantiles de hijos de 0 a 3 años, con el límite
  de 600 € anuales por hijo) y [Extremadura 6] (límite de 400 € «por unidad familiar», prorrateado
  entre los contribuyentes con derecho a la deducción por los mismos descendientes).
* La edad que comprueban las normas es la del **devengo** (31 de diciembre) y el modelo la recibe en
  `Sujeto.edad`; el campo `Variante.edadMaxima` es la edad máxima **cumplida** —35 para «menores de 36
  años», 29 para «menores de 30»—, y `Variante.edadMinima` la mínima cumplida.
  Caso: un contribuyente que cumple 36 años el 2 de enero de 2026 tiene 35 años a 31 de diciembre de
  2025 y sí deduce el alquiler riojano; el que los cumple el 30 de diciembre de 2025 no.
  Fuente: art. 12 de la LIRPF, que fija el devengo el 31 de diciembre, y las normas autonómicas que
  condicionan la deducción a la edad del contribuyente «a la fecha de devengo».
  En tributación conjunta varias normas —[Cantabria] art. 2.1.a), [Extremadura] art. 9.1.a) y [Región
  de Murcia] art. 1.Trece.3— piden que el requisito de edad lo cumpla al menos uno de los cónyuges; el
  modelo comprueba la edad de `Sujeto.edad`, que representa al declarante.
  Caso: un matrimonio de Santander en tributación conjunta con 45 y 34 años deduce el alquiler por el
  art. 2.1.a) porque uno de los cónyuges es menor de 36; el modelo no lo deduce si `Sujeto.edad` es 45.
  Fuente: [Cantabria] art. 2.1.a), [Extremadura] art. 9.1.a) y [Región de Murcia] art. 1.Trece.3.
* La base imponible que comprueban los límites de renta es la **suma de la base imponible general y de
  la del ahorro** (`Sujeto.baseImponible`), que es la división que establece el art. 47.2 de la LIRPF y
  que calculan sus arts. 48 a 50, sin restar los mínimos personales y familiares ni la reducción por
  tributación conjunta. Donde la norma parte de la **base liquidable** —Aragón, La Rioja y Murcia— el
  modelo toma la base imponible del mismo sujeto (`Sujeto.baseImponibleGeneral` y
  `Sujeto.baseImponibleAhorro`), porque el sujeto no lleva las reducciones que separan una de otra.
  Caso: un contribuyente asturiano con 20.000 € de base general y 6.000 € de base del ahorro tiene
  26.000 € de base imponible y sí deduce el alquiler del art. 7, que exige no pasar de 35.000 €; con
  30.000 € de base general y 6.000 € del ahorro, 36.000 €, no lo deduce.
  Fuente: [Asturias] art. 7.1 («siempre que la base imponible no exceda de 35.000 euros en tributación
  individual ni de 45.000 euros en tributación conjunta»), LIRPF arts. 47.2 y 48 a 50, y [La Rioja]
  art. 32.6 («cuya base liquidable general sometida a tributación, definida en el artículo 50 de la Ley
  35/2006 … no exceda de 18.030 euros»).
* Los límites de renta que la norma enuncia como **inferiores a** una cifra se modelan como **no
  superiores a** ella, porque el modelo compara importes en céntimos enteros y la diferencia solo se
  produce en el céntimo exacto del umbral.
  Caso: un contribuyente aragonés con 35.000 € exactos de base liquidable general y del ahorro deduce
  la guardería del art. 110-17.1.b), que la norma reserva a quien no llegue a 35.000 €.
  Fuente: [Aragón] art. 110-17.1.b) («sea inferior a 35.000 euros en declaraciones individuales»).
* El campo `Sujeto.resideEnMunicipioPequeno` es una **bandera**: significa que el contribuyente reside
  en un municipio que la norma de su comunidad considera pequeño, y cada instancia precisa en su
  docstring el umbral y la distancia que la norma aplica, porque difieren entre comunidades y el sujeto
  no lleva la población del padrón ni la distancia a la capital.
  Caso: la deducción por alquiler de Castilla-La Mancha exige hasta 2.500 habitantes —o hasta 10.000 si
  el municipio dista más de 30 km de uno de más de 50.000—, la de Castilla y León hasta 10.000 —o 3.000
  a menos de 30 km de la capital— y la de Extremadura menos de 3.000.
  Fuente: [Castilla-La Mancha] art. 9.2, [Castilla y León] art. 7.5 y [Extremadura] art. 9.2.
* Las normas que escalonan la deducción **en el tiempo** no se modelan, porque el sujeto no lleva el
  ejercicio de cada hecho: la deducción cántabra por nacimiento o adopción del art. 2.10 se aplica en el
  ejercicio del nacimiento y en los dos siguientes, la aragonesa por guardería rebaja el tope a 125 € en
  el ejercicio en que el hijo cumple tres años (art. 110-17.3), la de Castilla-La Mancha lo rebaja a
  250 € en ese mismo ejercicio (art. 3 bis.3) y la canaria prorratea la deducción y el tope por los meses
  en que se cumplen los requisitos (art. 12.3). La instancia parametriza el ejercicio del hecho y su
  importe íntegro.
  Caso: un hijo nacido en 2023 da derecho a la deducción cántabra de 1.400 € en 2023, 2024 y 2025; el
  modelo devuelve 1.400 € para el sujeto de cualquier ejercicio en que se le pase `hijosNacidos := 1`.
  Fuente: [Cantabria] art. 2.10, [Aragón] art. 110-17.3, [Castilla-La Mancha] art. 3 bis.3 y [Canarias]
  art. 12.3.
* Las cuantías y los topes se transcriben de la norma consolidada de cada comunidad en la redacción
  vigente para el ejercicio 2025; el modelo comprueba la aritmética y los requisitos, no la vigencia
  temporal de cada cifra ni las reformas anuales de las leyes de medidas fiscales.
  Caso: la deducción extremeña por nacimiento o adopción, con cuantías de 500, 1.000 y 1.200 €, se
  incorporó con efectos de 2026 y por eso no se parametriza en `extremadura`; el modelo no la aplica en
  2025. En cambio la elevación a 500 € del tope del alquiler de Castilla-La Mancha, aprobada por la Ley
  1/2026, sí rige en 2025, porque su disposición final 6 la aplica «a hechos imponibles producidos a
  partir del periodo impositivo iniciado el 1 de enero de 2025».
  Fuente: [Extremadura] en la redacción de la ley de medidas fiscales que la crea, [Castilla-La Mancha]
  art. 9.1 en la redacción del art. 18.1 de la Ley 1/2026, de 26 de marzo (`BOE-A-2026-23387`), y el
  resto de normas citadas en cada instancia.

Interpretaciones:

* Cuando la norma escalona la deducción en tramos alternativos (por edad, por categoría de familia
  numerosa o por residencia en concejos en riesgo de despoblamiento), el modelo entiende que **solo se
  aplica un tramo**: el primero de la lista que cumple sus requisitos, y nunca la suma de varios,
  porque la norma enuncia cuantías alternativas para el mismo gasto y no cuantías acumulables.
  Caso: un contribuyente de 28 años en Illes Balears con 4.000 € de alquiler deduce 650 € —el tramo del
  20 por 100 de los menores de 30 años— y no 650 € más los 530 € del tramo general.
  Fuente: [Illes Balears] (deducción por arrendamiento de la vivienda habitual, con un tramo general y
  otro para los menores de 30 años, familias numerosas y otros colectivos).
* La cuantía por nacimiento se aplica a **cada hijo** de los nacidos o adoptados en el ejercicio,
  tomando el orden que ocupa en la familia (`Sujeto.ordenDelPrimerNacido` y `Sujeto.hijosNacidos`),
  salvo en las normas que la fijan por parto o adopción, que se marcan con `TablaNacimiento.porParto` y
  aplican una sola cuantía al conjunto.
  Caso: en Castilla-La Mancha un parto de mellizos deduce 500 € —la cuantía del parto de dos hijos— y no
  100 € más 500 €; en La Rioja los mismos mellizos, primeros hijos, deducen 600 € más 750 €.
  Fuente: [Castilla-La Mancha] («100 euros en el caso de partos o adopciones de un hijo, 500 euros en el
  de dos hijos y 900 euros en el de tres o más») y [La Rioja] (600, 750 y 900 € según el orden del
  hijo).

Duda:

* [Asturias] escalona el arrendamiento de vivienda habitual en tres tramos —el 10 por 100 con el tope de
  500 € del art. 7.1, el 30 por 100 con el tope de 1.500 € para los concejos en riesgo de despoblamiento
  del art. 7.2 y el 30 por 100 con el tope de 1.500 € para los jóvenes de hasta 35 años, las familias
  numerosas, las monoparentales y las mujeres víctimas de violencia de género del art. 7.3— sin decir si
  son acumulables. El modelo aplica **solo el primero que cumple sus requisitos** y nunca la suma.
  Caso: un contribuyente de 30 años que reside en un concejo en riesgo de despoblamiento con 6.000 € de
  alquiler cumple el art. 7.2 y el 7.3, que dan el mismo importe: 1.500 €; el modelo no los suma.
  Fuente: [Asturias] art. 7.1, 7.2 y 7.3.

No formalizado:

- Los requisitos no cuantitativos de las deducciones (empadronamiento, contrato de arrendamiento,
  guardería autorizada, título de familia numerosa, reparto del gasto entre los dos progenitores) no
  formalizados: se citan en la primera simplificación y el modelo recibe el sujeto ya calificado.
- Las deducciones autonómicas de estas diez comunidades distintas de las cuatro familias modeladas
  (vivienda habitual, material escolar, libros de texto, donativos, obras de rehabilitación,
  discapacidad, acogimiento, cuidados de ascendientes, traslado de residencia, municipios en riesgo de
  despoblación y otras) no formalizadas: cada norma las regula en artículos propios que este módulo no
  recoge y su cuantía no cabe en el vocabulario de `Variante`.
- La deducción asturiana por nacimiento o adopción del segundo y sucesivos hijos en concejos en riesgo
  de despoblamiento no formalizada: [Asturias] no la configura como una deducción general por nacimiento
  y su cuantía depende del concejo de residencia, de modo que la instancia asturiana deja
  `nacimiento := none` y modela en su lugar la deducción por familia numerosa.
- La deducción extremeña por nacimiento o adopción no formalizada en el ejercicio 2025: se incorporó con
  efectos de 2026, según la simplificación correspondiente, y la instancia extremeña deja
  `nacimiento := none`.
- Las cuantías de [Castilla y León] por nacimiento en el medio rural (1.420, 2.070 y 3.300 € del art.
  4.2), su duplicación por discapacidad del hijo del art. 4.3 (2.020, 2.950 y 4.702 €, o el doble de las
  rurales), los porcentajes del 50 y del 100 por 100 de los partos o adopciones múltiples más los 901 €
  de los dos ejercicios siguientes del art. 4.4 y los 784 y 3.625 € por gastos de adopción del art. 4.5
  no formalizadas: la tabla `TablaNacimiento` solo lleva una escala por orden del hijo, de modo que la
  instancia de Castilla y León parametriza la escala general del art. 4.1.
  Caso: un parto de gemelos, primeros hijos, en un municipio de 4.000 habitantes de Soria deduce 1.710 €
  —las cuantías rurales del 1.º y del 2.º hijo más el 50 por 100 del art. 4.4—, y el modelo devuelve
  2.485 €, la suma de las dos cuantías generales sin el incremento por parto múltiple ni el tramo rural.
  Fuente: [Castilla y León] art. 4.2, 4.3, 4.4 y 4.5.
- La deducción de [La Rioja] de 100 € mensuales por cada hijo de 0 a 3 años para los contribuyentes que
  residan o trasladen su residencia a los pequeños municipios del anexo I, con la obligación de mantener
  la residencia tres años, no formalizada: la cuantía es mensual y el modelo no tiene eje temporal, de
  modo que la instancia riojana modela las deducciones del apartado 12 y del apartado 6.
  Caso: un riojano de un municipio del anexo I con un hijo de 2 años deduce 1.200 € al año por el
  apartado 5, además de los 600 € del apartado 6; el modelo solo devuelve los 600 €.
  Fuente: [La Rioja] art. 32.5.
- El incremento del 20 por 100 —y del 30 por 100 para las familias numerosas de categoría especial— de
  los límites de renta que [Illes Balears] reconoce a las familias numerosas y monoparentales en las
  deducciones por arrendamiento (art. 3 bis.3, párrafo segundo) y por nacimiento (art. 6 ter.3.b),
  párrafo segundo), no formalizado: `Variante` lleva un solo par de umbrales por tramo y el sujeto no
  distingue los tipos de familia monoparental.
  Caso: una familia numerosa de categoría general con 60.000 € de base imponible deduce el 50 por 100 de
  la deducción por nacimiento —el art. 6 ter.3.b) eleva su límite al 20 por 100, hasta 63.360 €—, y el
  modelo le aplica también el 50 por 100 porque compara con los 52.800 € sin incremento.
  Fuente: [Illes Balears] art. 3 bis.3 y art. 6 ter.3.b).
- La incompatibilidad de la deducción balear por nacimiento con las ayudas y prestaciones públicas por
  nacimiento de la Comunidad (art. 6 ter.8) no formalizada: el modelo no recibe el importe de esas
  ayudas y por eso no puede minorar la deducción.
  Caso: quien percibe la ayuda autonómica por nacimiento no puede deducir el art. 6 ter; el modelo se la
  concede igualmente porque el sujeto no declara la ayuda.
  Fuente: [Illes Balears] art. 6 ter.8.
- Los colectivos de las deducciones por arrendamiento que no se reducen a la edad ni a la categoría de
  familia numerosa —la familia monoparental de [Extremadura] art. 9.1.a) 2.ª, las familias monoparentales y
  las mujeres víctimas de violencia de género en [Asturias] art. 7.3, personas con discapacidad y
  trabajadores autónomos en [Illes Balears] arts. 3 bis.3 y 6 bis.6, y «menos de cuarenta años y con dos o
  más hijos incluidos en su mínimo familiar» en [Cantabria] art. 2.1.a)— no formalizados: `Sujeto` no lleva
  esas condiciones y añadirlas exigiría un campo por colectivo en cada instancia.
  Caso: una familia monoparental asturiana de 45 años no residente en concejo en riesgo de
  despoblamiento deduce 1.500 € por el art. 7.3; el modelo le concede 500 €, el tramo general del 7.1.
  Fuente: [Extremadura] art. 9.1.a) 2.ª, [Asturias] art. 7.3, [Illes Balears] art. 3 bis.3 y [Cantabria]
  art. 2.1.a).
- El reparto del importe de la deducción entre los contribuyentes con derecho sobre los mismos bienes
  ([Extremadura 9.3]: «su importe se prorrateará entre ellos por partes iguales») no formalizado más allá
  del tope por unidad familiar del art. 6: el modelo reparte el tope (`Variante.topePorUnidadFamiliar`) y
  recibe en `Sujeto.gastoAlquiler` el alquiler que acredita cada declarante.
  Caso: dos hermanos extremeños que alquilan juntos su vivienda habitual por 5.000 € y declaran por
  separado se reparten el tope de 1.000 € y deducen 500 € cada uno; el modelo da 1.000 € a quien declara
  el gasto y 0 al otro.
  Fuente: [Extremadura 9.3].
- La aplicación de las deducciones sobre la cuota íntegra autonómica en el orden y con los límites del
  art. 77.1.b) y 77.2 de la LIRPF no formalizada más allá de `cuotaTrasDeducciones`: la comprobación del
  límite conjunto de las deducciones de los arts. 68 y 69 corresponde a `LeyEspanola.IRPF.Deducciones`.
- Las deducciones de las comunidades forales no formalizadas: el IRPF del País Vasco y de Navarra no es
  un tributo cedido con cuota autonómica sobre la base estatal, sino un impuesto propio regulado por el
  Concierto Económico y el Convenio Económico, ya formalizados en `LeyEspanola.FinanciacionCCAA`, de
  modo que `parametrosDe` devuelve `none` para ellas.
-/

namespace LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA

open LeyEspanola.IRPF

/-! ## Vocabulario de la capa autonómica -/

/-- Importe de `e` euros y `c` céntimos, en céntimos de euro: la forma en que las normas publican las
cuantías («1.400 euros», «459 euros», «1.237,20 euros»). -/
def eurosConCentimos (e c : Nat) : Centimos := e * 100 + c

/-- Categoría del título de familia numerosa a efectos de las deducciones autonómicas. La relación
`noEs < general < especial` es la que usan las normas que escalonan la cuantía por categoría. -/
inductive CategoriaFamiliaNumerosa where
  /-- El contribuyente no tiene título de familia numerosa. -/
  | noEs
  /-- Familia numerosa de categoría general (tres hijos, o cuatro si alguno es mayor de dieciocho años
  con rentas propias). -/
  | general
  /-- Familia numerosa de categoría especial (cinco hijos o más, o cuatro si al menos tres son de parto
  múltiple). -/
  | especial
  deriving Repr, DecidableEq

/-- Orden de las categorías de familia numerosa, de menor a mayor cobertura. -/
def CategoriaFamiliaNumerosa.indice : CategoriaFamiliaNumerosa → Nat
  | .noEs => 0
  | .general => 1
  | .especial => 2

/-- ¿La categoría `a` alcanza al menos la categoría `b`? -/
def CategoriaFamiliaNumerosa.le (a b : CategoriaFamiliaNumerosa) : Bool :=
  a.indice ≤ b.indice

/-- Datos del contribuyente que las normas autonómicas comprueban para reconocer sus deducciones. Los
importes de gasto son anuales y en céntimos, la edad es la del devengo (31 de diciembre) y las
circunstancias subjetivas —municipio pequeño, concejo en riesgo de despoblamiento, progenitores que
trabajan, grado de discapacidad, ausencia de actividad laboral y edad de los descendientes a cargo— se
reciben ya calificadas. -/
structure Sujeto where
  /-- Edad del contribuyente a la fecha de devengo. -/
  edad : Nat := 40
  /-- Base imponible general del período, en céntimos. -/
  baseImponibleGeneral : Centimos := 0
  /-- Base imponible del ahorro del período, en céntimos. -/
  baseImponibleAhorro : Centimos := 0
  /-- El contribuyente tributa conjuntamente con su unidad familiar (art. 82 LIRPF). -/
  tributacionConjunta : Bool := false
  /-- Contribuyentes de la misma unidad familiar que tienen derecho a la deducción por los mismos
  descendientes y que la aplican cada uno en su declaración: `2` cuando los dos progenitores declaran
  por separado el gasto de los mismos hijos, `1` cuando la unidad familiar presenta una sola declaración.
  Reparte los topes que la norma fija por unidad familiar ([Extremadura 6]: 400 €); el reparto del
  importe entre los cotitulares de los mismos bienes ([Extremadura 9.3]) no se modela. -/
  contribuyentesConDerecho : Nat := 1
  /-- Cantidades satisfechas en el período por el arrendamiento de la vivienda habitual. -/
  gastoAlquiler : Centimos := 0
  /-- Cantidades satisfechas en el período por la custodia del hijo en guardería o centro infantil. -/
  gastosGuarderia : Centimos := 0
  /-- Hijos nacidos o adoptados en el período impositivo. -/
  hijosNacidos : Nat := 0
  /-- Orden que ocupa en la familia el primero de los hijos nacidos o adoptados en el período: 1 si es
  el primer hijo, 2 si es el segundo, y así sucesivamente. -/
  ordenDelPrimerNacido : Nat := 1
  /-- Descendientes menores de tres años a cargo del contribuyente. -/
  hijosMenoresDeTres : Nat := 0
  /-- Descendientes menores de cuatro años a cargo del contribuyente ([Castilla y León] art. 5.1.a). -/
  hijosMenoresDeCuatro : Nat := 0
  /-- Descendientes menores de seis años a cargo del contribuyente ([Illes Balears] art. 6 bis.1). -/
  hijosMenoresDeSeis : Nat := 0
  /-- Descendientes de catorce años o menos a cargo del contribuyente ([Extremadura] art. 6.a). -/
  hijosHastaCatorce : Nat := 0
  /-- Categoría del título de familia numerosa que ostenta el contribuyente al devengo. -/
  categoriaFamiliaNumerosa : CategoriaFamiliaNumerosa := .noEs
  /-- El contribuyente reside en un municipio que la norma de su comunidad considera pequeño; el umbral
  y la distancia a la capital de cada norma se precisan en el docstring de cada instancia. -/
  resideEnMunicipioPequeno : Bool := false
  /-- El contribuyente reside en un concejo o municipio en riesgo de despoblamiento. -/
  resideEnRiesgoDeDespoblamiento : Bool := false
  /-- Ambos progenitores trabajan por cuenta ajena o propia. -/
  ambosProgenitoresTrabajan : Bool := false
  /-- El contribuyente tiene reconocido un grado de discapacidad igual o superior al 65 por 100, o al
  33 por 100 cuando la norma que la exige lo fija en esa cifra. -/
  gradoDiscapacidadAlto : Bool := false
  /-- El contribuyente no ejerce ninguna actividad laboral o profesional ([Illes Balears] art. 3 bis.1). -/
  sinActividadLaboral : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 47.2] Base imponible del período: la general más la del ahorro, que son las dos partes en
que el art. 47.2 divide la base imponible y que calculan sus arts. 48 a 50. Es la magnitud sobre la que
las normas autonómicas fijan sus límites de renta. -/
def Sujeto.baseImponible (s : Sujeto) : Centimos :=
  s.baseImponibleGeneral + s.baseImponibleAhorro

/-- Una variante de una deducción autonómica: el tramo que la norma enuncia para un supuesto. El
importe bruto es la cuantía por unidad más el porcentaje sobre el gasto acreditado, y el tope lo
recorta. Los campos sin fijar (`none`, `0`, `false`) son las condiciones que la variante no exige. -/
structure Variante where
  /-- Cuantía fija por unidad (por hijo, por unidad familiar), en céntimos. -/
  importePorUnidad : Centimos := 0
  /-- Porcentaje sobre el gasto acreditado, en puntos básicos (`15 % = 1500`). -/
  porcentajePB : PuntosBasicos := 0
  /-- Tope anual de la deducción en tributación individual, en céntimos. -/
  limite : Option Centimos := none
  /-- Tope anual propio de la tributación conjunta, si la norma lo eleva; `none` = rige `limite`. -/
  limiteConjunta : Option Centimos := none
  /-- El tope se fija por unidad familiar y no por contribuyente: cuando más de un contribuyente tiene
  derecho a la deducción por los mismos descendientes o bienes, el tope se reparte entre ellos
  ([Extremadura 6]: 400 € por unidad familiar). -/
  topePorUnidadFamiliar : Bool := false
  /-- Edad máxima cumplida del contribuyente al devengo; `none` = sin límite de edad. -/
  edadMaxima : Option Nat := none
  /-- Edad mínima cumplida del contribuyente al devengo; `none` = sin mínimo de edad. -/
  edadMinima : Option Nat := none
  /-- Base imponible máxima en tributación individual, en céntimos. -/
  baseMaximaIndividual : Option Centimos := none
  /-- Base imponible máxima en tributación conjunta, en céntimos. -/
  baseMaximaConjunta : Option Centimos := none
  /-- Base imponible general máxima en tributación individual, en céntimos. -/
  baseGeneralMaxima : Option Centimos := none
  /-- Base imponible general máxima en tributación conjunta, en céntimos. -/
  baseGeneralMaximaConjunta : Option Centimos := none
  /-- Base imponible del ahorro máxima, en cualquier modalidad de declaración, en céntimos. -/
  baseAhorroMaxima : Option Centimos := none
  /-- El gasto acreditado debe superar este porcentaje de la base imponible (`10 % = 1000`). -/
  gastoSobreBaseMinimoPB : PuntosBasicos := 0
  /-- Categoría de familia numerosa que la variante exige como mínimo. -/
  categoriaMinima : CategoriaFamiliaNumerosa := .noEs
  /-- La variante exige acreditar un gasto positivo (alquiler, guardería). -/
  exigeGasto : Bool := false
  /-- La variante exige descendientes menores de tres años a cargo. -/
  exigeHijosMenoresDeTres : Bool := false
  /-- La variante exige descendientes menores de cuatro años a cargo. -/
  exigeHijosMenoresDeCuatro : Bool := false
  /-- La variante exige descendientes menores de seis años a cargo. -/
  exigeHijosMenoresDeSeis : Bool := false
  /-- La variante exige descendientes de catorce años o menos a cargo. -/
  exigeHijosHastaCatorce : Bool := false
  /-- La variante se reserva a los concejos o municipios en riesgo de despoblamiento. -/
  exigeRiesgoDeDespoblamiento : Bool := false
  /-- La variante se reserva a los municipios que la norma considera pequeños. -/
  exigeMunicipioPequeno : Bool := false
  /-- La variante se reserva a los hogares en que trabajan los dos progenitores. -/
  exigeAmbosProgenitoresTrabajan : Bool := false
  /-- La variante se reserva a los contribuyentes con un grado de discapacidad alto. -/
  exigeDiscapacidad : Bool := false
  /-- La variante se reserva a los contribuyentes sin actividad laboral o profesional. -/
  exigeSinActividadLaboral : Bool := false
  deriving Repr, DecidableEq

example : eurosConCentimos 1400 0 = 140000 := by decide
example : eurosConCentimos 459 0 = 45900 := by decide
example : CategoriaFamiliaNumerosa.general.le .especial = true := by decide
example : CategoriaFamiliaNumerosa.especial.le .general = false := by decide
example : Sujeto.baseImponible
    { baseImponibleGeneral := euros 20000, baseImponibleAhorro := euros 6000 } =
      euros 26000 := by decide

/-! ## Aritmética de los topes -/

/-- El mínimo de dos importes nunca supera el segundo. -/
theorem minCentimos_le_derecha (a b : Centimos) : minCentimos a b ≤ b := by
  unfold minCentimos
  split
  · assumption
  · exact Nat.le_refl b

/-- El mínimo de dos importes nunca supera el primero. -/
theorem minCentimos_le_izquierda (a b : Centimos) : minCentimos a b ≤ a := by
  unfold minCentimos
  split
  · exact Nat.le_refl a
  · rename_i h
    exact Nat.le_of_lt (Nat.lt_of_not_le h)

/-- El mínimo es el primer importe cuando el primero no lo supera. -/
theorem minCentimos_izq (a b : Centimos) (h : a ≤ b) : minCentimos a b = a := by
  simp [minCentimos, h]

/-- El mínimo es el segundo importe cuando el segundo no supera al primero. -/
theorem minCentimos_der (a b : Centimos) (h : b ≤ a) : minCentimos a b = b := by
  unfold minCentimos
  split
  · rename_i hle
    rw [Nat.le_antisymm hle h]
  · rfl

/-- El mínimo es monótono en los dos argumentos: subir cualquiera de los dos no lo rebaja. -/
theorem minCentimos_mono {a a' b b' : Centimos} (ha : a ≤ a') (hb : b ≤ b') :
    minCentimos a b ≤ minCentimos a' b' := by
  by_cases h : a' ≤ b'
  · rw [minCentimos_izq a' b' h]
    exact Nat.le_trans (minCentimos_le_izquierda a b) ha
  · have h' : b' ≤ a' := Nat.le_of_lt (Nat.lt_of_not_le h)
    rw [minCentimos_der a' b' h']
    exact Nat.le_trans (minCentimos_le_derecha a b) hb

/-- Subir la base no rebaja el importe de un porcentaje en puntos básicos. -/
theorem aplicarPB_monoBase (pb : PuntosBasicos) {a b : Centimos} (h : a ≤ b) :
    aplicarPB a pb ≤ aplicarPB b pb := by
  unfold aplicarPB
  exact Nat.div_le_div_right (Nat.mul_le_mul_right pb h)

example : aplicarPB (euros 4000) 1000 = euros 400 := by decide
example : minCentimos (euros 600) (euros 459) = euros 459 := by decide

/-! ## Aplicabilidad e importe de una variante -/

/-- ¿Cumple la variante sus requisitos para este gasto y este contribuyente? Se comprueban el gasto
acreditado, la edad, la base imponible —con su límite propio en tributación conjunta, y por separado su
parte general y su parte del ahorro cuando la norma las limita por separado—, el mínimo de gasto sobre la
base, la categoría de familia numerosa y las demás condiciones subjetivas. El límite de base imponible
individual solo rige en declaración individual: en conjunta rige el que la norma fija para esa
modalidad, aunque la base supere el individual, como hace `TablaNacimiento.cumpleBaseMaxima`. La
conjunción se ordena de modo que la primera condición sea la del gasto, para que un alquiler o una
guardería no acreditados descarten la variante sin mirar el resto. -/
def Variante.cumple (v : Variante) (gasto : Centimos) (s : Sujeto) : Bool :=
  (!v.exigeGasto || decide (0 < gasto)) &&
    (match v.edadMaxima with
     | some m => decide (s.edad ≤ m)
     | none => true) &&
    (match v.edadMinima with
     | some m => decide (m ≤ s.edad)
     | none => true) &&
    (match v.baseMaximaIndividual with
     | some b => if s.tributacionConjunta then true else decide (s.baseImponible ≤ b)
     | none => true) &&
    (match v.baseMaximaConjunta with
     | some b => if s.tributacionConjunta then decide (s.baseImponible ≤ b) else true
     | none => true) &&
    (match v.baseGeneralMaxima with
     | some b => decide (s.baseImponibleGeneral ≤ b)
     | none => true) &&
    (match v.baseGeneralMaximaConjunta with
     | some b => if s.tributacionConjunta then decide (s.baseImponibleGeneral ≤ b) else true
     | none => true) &&
    (match v.baseAhorroMaxima with
     | some b => decide (s.baseImponibleAhorro ≤ b)
     | none => true) &&
    (v.gastoSobreBaseMinimoPB == 0 ||
      decide (aplicarPB s.baseImponible v.gastoSobreBaseMinimoPB < gasto)) &&
    v.categoriaMinima.le s.categoriaFamiliaNumerosa &&
    (!v.exigeHijosMenoresDeTres || decide (0 < s.hijosMenoresDeTres)) &&
    (!v.exigeHijosMenoresDeCuatro || decide (0 < s.hijosMenoresDeCuatro)) &&
    (!v.exigeHijosMenoresDeSeis || decide (0 < s.hijosMenoresDeSeis)) &&
    (!v.exigeHijosHastaCatorce || decide (0 < s.hijosHastaCatorce)) &&
    (!v.exigeRiesgoDeDespoblamiento || s.resideEnRiesgoDeDespoblamiento) &&
    (!v.exigeMunicipioPequeno || s.resideEnMunicipioPequeno) &&
    (!v.exigeAmbosProgenitoresTrabajan || s.ambosProgenitoresTrabajan) &&
    (!v.exigeDiscapacidad || s.gradoDiscapacidadAlto) &&
    (!v.exigeSinActividadLaboral || s.sinActividadLaboral)

/-- Predicado de aplicación de una variante, con la misma lectura que `Variante.cumple`. -/
def Variante.Cumple (v : Variante) (gasto : Centimos) (s : Sujeto) : Prop :=
  v.cumple gasto s = true

/-- La aplicación de una variante es decidible: sus condiciones son comparaciones de naturales y
banderas booleanas. -/
instance Variante.instDecidableCumple (v : Variante) (gasto : Centimos) (s : Sujeto) :
    Decidable (v.Cumple gasto s) :=
  inferInstanceAs (Decidable (v.cumple gasto s = true))

/-- Tope anual que corresponde al contribuyente: el de la tributación conjunta cuando la norma lo eleva
y el contribuyente tributa conjuntamente, y el individual en otro caso. -/
def Variante.limiteAplicable (v : Variante) (s : Sujeto) : Option Centimos :=
  if s.tributacionConjunta then
    match v.limiteConjunta with
    | some l => some l
    | none => v.limite
  else v.limite

/-- Contribuyentes entre los que se reparte un tope fijado por unidad familiar: los que declaran el
sujeto, nunca menos de uno, y uno solo en tributación conjunta, que es una sola declaración y no reparte
el tope aunque el sujeto declare varios contribuyentes con derecho. -/
def Sujeto.contribuyentesQueCompartenElTope (s : Sujeto) : Nat :=
  if s.tributacionConjunta then 1 else max 1 s.contribuyentesConDerecho

/-- Tope que corresponde a este contribuyente: el que la norma fija para su modalidad de declaración
—`Variante.limiteAplicable`— y, si es un tope por unidad familiar, la parte que le toca cuando son
varios los contribuyentes con derecho a la deducción ([Extremadura 6]: 400 € por unidad familiar,
prorrateados entre los contribuyentes con derecho por los mismos descendientes). La parte se trunca al
céntimo: con 400 € entre tres, cada uno deduce 133,33 € y el céntimo que sobra no se reparte. -/
def Variante.limitePorContribuyente (v : Variante) (s : Sujeto) : Option Centimos :=
  match v.limiteAplicable s with
  | some l =>
      some (if v.topePorUnidadFamiliar then l / s.contribuyentesQueCompartenElTope else l)
  | none => none

/-- Repartir por unidad familiar no aumenta el tope: la parte del contribuyente no supera el que la
norma fija para su modalidad de declaración. -/
theorem Variante.limitePorContribuyente_le_limiteAplicable (v : Variante) (s : Sujeto)
    {l m : Centimos} (h : v.limiteAplicable s = some l)
    (hm : v.limitePorContribuyente s = some m) : m ≤ l := by
  have hm' : (if v.topePorUnidadFamiliar then l / s.contribuyentesQueCompartenElTope else l) = m := by
    simpa only [Variante.limitePorContribuyente, h, Option.some.injEq] using hm
  rw [← hm']
  split
  · exact Nat.div_le_self l _
  · exact Nat.le_refl l

/-- En tributación conjunta el tope por unidad familiar no se reparte: la unidad familiar presenta una
sola declaración, de modo que el tope entero queda para ella aunque el sujeto declare varios
contribuyentes con derecho. -/
theorem Variante.limitePorContribuyente_conjunta (v : Variante) (s : Sujeto)
    (h : s.tributacionConjunta = true) : v.limitePorContribuyente s = v.limiteAplicable s := by
  have hn : s.contribuyentesQueCompartenElTope = 1 := by
    simp only [Sujeto.contribuyentesQueCompartenElTope, h, ite_true]
  unfold Variante.limitePorContribuyente
  rw [hn]
  cases v.limiteAplicable s with
  | none => rfl
  | some l => simp only [Nat.div_one, ite_self]

/-- Importe de la variante: la cuantía por unidad más el porcentaje sobre el gasto acreditado, sin
rebasar el tope que corresponde al contribuyente. No comprueba la aplicabilidad: la decide
`Variante.cumple`. -/
def Variante.importe (v : Variante) (gasto : Centimos) (s : Sujeto) : Centimos :=
  let bruto := v.importePorUnidad + aplicarPB gasto v.porcentajePB
  match v.limitePorContribuyente s with
  | some l => minCentimos bruto l
  | none => bruto

/-- Una variante con tope nunca deduce por encima del tope que corresponde al contribuyente. -/
theorem Variante.importe_le_limite (v : Variante) (gasto : Centimos) (s : Sujeto) (l : Centimos)
    (h : v.limitePorContribuyente s = some l) : v.importe gasto s ≤ l := by
  simp only [Variante.importe, h]
  exact minCentimos_le_derecha _ l

/-- Un porcentaje nulo no descuenta nada del gasto: la deducción se queda en la cuantía por unidad. -/
theorem Variante.importe_sinPorcentaje (v : Variante) (gasto : Centimos) (s : Sujeto)
    (h : v.porcentajePB = 0) :
    v.importe gasto s = (match v.limitePorContribuyente s with
      | some l => minCentimos v.importePorUnidad l
      | none => v.importePorUnidad) := by
  simp only [Variante.importe, h, aplicarPB, Nat.mul_zero, Nat.zero_div, Nat.add_zero]

/-- Un tope por unidad familiar no se multiplica al repartirse: las partes de los contribuyentes con
derecho, sumadas, no superan el tope que la norma fija a la familia, sea cual sea el gasto de cada uno.
-/
theorem Variante.importe_repartido_noSuperaElTope (v : Variante) (gasto : Centimos) (s : Sujeto)
    (l : Centimos) (h : v.limiteAplicable s = some l) (ht : v.topePorUnidadFamiliar = true) :
    s.contribuyentesQueCompartenElTope * v.importe gasto s ≤ l := by
  have hparte : v.limitePorContribuyente s =
      some (l / s.contribuyentesQueCompartenElTope) := by
    unfold Variante.limitePorContribuyente
    rw [h, ht]
    simp only [ite_true]
  have hle : v.importe gasto s ≤ l / s.contribuyentesQueCompartenElTope :=
    Variante.importe_le_limite v gasto s _ hparte
  calc s.contribuyentesQueCompartenElTope * v.importe gasto s
      ≤ s.contribuyentesQueCompartenElTope * (l / s.contribuyentesQueCompartenElTope) :=
        Nat.mul_le_mul_left _ hle
    _ = (l / s.contribuyentesQueCompartenElTope) * s.contribuyentesQueCompartenElTope :=
        Nat.mul_comm _ _
    _ ≤ l := Nat.div_mul_le_self l _

/-- Aumentar el gasto acreditado no rebaja el importe de la deducción: el porcentaje crece con la base
y el tope amortigua el exceso sin recortarlo. -/
theorem Variante.importe_monotono (v : Variante) (s : Sujeto) {g h : Centimos} (hgh : g ≤ h) :
    v.importe g s ≤ v.importe h s := by
  have hbr : v.importePorUnidad + aplicarPB g v.porcentajePB ≤
      v.importePorUnidad + aplicarPB h v.porcentajePB :=
    Nat.add_le_add_left (aplicarPB_monoBase v.porcentajePB hgh) _
  unfold Variante.importe
  split
  · next l _ => exact minCentimos_mono hbr (Nat.le_refl l)
  · exact hbr

example : Variante.cumple
    ({ porcentajePB := 1500, limite := some (euros 250), exigeGasto := true } : Variante)
    (euros 1000) ({ } : Sujeto) = true := by decide
example : Variante.cumple
    ({ porcentajePB := 1500, limite := some (euros 250), exigeGasto := true } : Variante)
    0 ({ } : Sujeto) = false := by decide
example : Variante.importe
    ({ porcentajePB := 1500, limite := some (euros 250), exigeGasto := true } : Variante)
    (euros 1000) ({ } : Sujeto) = euros 150 := by decide
example : Variante.importe
    ({ porcentajePB := 1500, limite := some (euros 250), exigeGasto := true } : Variante)
    (euros 4000) ({ } : Sujeto) = euros 250 := by decide
example : Variante.limiteAplicable
    ({ porcentajePB := 1000, limite := some (euros 300), limiteConjunta := some (euros 600),
       exigeGasto := true } : Variante) ({ tributacionConjunta := true } : Sujeto) =
      some (euros 600) := by decide
example : Variante.limiteAplicable
    ({ porcentajePB := 1000, limite := some (euros 300), limiteConjunta := some (euros 600),
       exigeGasto := true } : Variante) ({ } : Sujeto) = some (euros 300) := by decide
example : Variante.Cumple ({ exigeGasto := true } : Variante) (euros 100) ({ } : Sujeto) :=
  by decide
example : Variante.importe
    ({ porcentajePB := 1000, limite := some (euros 400), topePorUnidadFamiliar := true } : Variante)
    (euros 3000) ({ contribuyentesConDerecho := 2 } : Sujeto) = euros 200 := by decide
example : Variante.importe
    ({ porcentajePB := 1000, limite := some (euros 400), topePorUnidadFamiliar := true } : Variante)
    (euros 3000) ({ } : Sujeto) = euros 300 := by decide
example : Variante.importe
    ({ porcentajePB := 1000, limite := some (euros 400) } : Variante)
    (euros 3000) ({ contribuyentesConDerecho := 2 } : Sujeto) = euros 300 := by decide
example : Variante.importe
    ({ porcentajePB := 1000, limite := some (euros 400), topePorUnidadFamiliar := true } : Variante)
    (euros 6000) ({ tributacionConjunta := true, contribuyentesConDerecho := 2 } : Sujeto) =
      euros 400 := by decide
example : Variante.importe
    ({ porcentajePB := 1000, limite := some (euros 400), topePorUnidadFamiliar := true } : Variante)
    (euros 6000) ({ contribuyentesConDerecho := 0 } : Sujeto) = euros 400 := by decide
example : Variante.importe
    ({ porcentajePB := 1000, limite := some (euros 400), topePorUnidadFamiliar := true } : Variante)
    (euros 6000) ({ contribuyentesConDerecho := 3 } : Sujeto) = eurosConCentimos 133 33 := by decide

/-! ## Preferencia entre variantes -/

/-- Importe de la primera variante de la lista que cumple sus requisitos; `0` si no cumple ninguna. Es
la regla de las normas que enuncian cuantías alternativas —por edad, por categoría de familia numerosa
o por residencia— para el mismo gasto. -/
def importeDeVariantes : List Variante → Centimos → Sujeto → Centimos
  | [], _, _ => 0
  | v :: vs, gasto, s =>
      match v.cumple gasto s with
      | true => v.importe gasto s
      | false => importeDeVariantes vs gasto s

/-- Si la primera variante cumple sus requisitos, es la que se aplica. -/
theorem importeDeVariantes_cabeza (v : Variante) (vs : List Variante) (gasto : Centimos)
    (s : Sujeto) (h : v.cumple gasto s = true) :
    importeDeVariantes (v :: vs) gasto s = v.importe gasto s := by
  simp only [importeDeVariantes, h]

/-- Cuando ninguna variante cumple sus requisitos, la deducción es cero: la norma no la concede. -/
theorem importeDeVariantes_ninguna :
    ∀ (vs : List Variante) (gasto : Centimos) (s : Sujeto),
      (∀ v ∈ vs, v.cumple gasto s = false) → importeDeVariantes vs gasto s = 0
  | [], _, _, _ => rfl
  | v :: vs, gasto, s, h => by
      have hv : v.cumple gasto s = false := h v List.mem_cons_self
      have hvs : ∀ w ∈ vs, w.cumple gasto s = false :=
        fun w hw => h w (List.mem_cons_of_mem v hw)
      simp only [importeDeVariantes, hv]
      exact importeDeVariantes_ninguna vs gasto s hvs

/-- Si hay deducción, alguna variante de la lista cumple sus requisitos: el modelo no concede importes
que no vengan de un tramo aplicable. -/
theorem importeDeVariantes_positivo :
    ∀ (vs : List Variante) (gasto : Centimos) (s : Sujeto),
      importeDeVariantes vs gasto s ≠ 0 → ∃ v ∈ vs, v.cumple gasto s = true
  | [], _, _, h => by
      exact absurd rfl h
  | v :: vs, gasto, s, h => by
      cases hc : v.cumple gasto s with
      | true => exact ⟨v, List.mem_cons_self, hc⟩
      | false =>
          have h' : importeDeVariantes vs gasto s ≠ 0 := by
            simpa only [importeDeVariantes, hc] using h
          obtain ⟨w, hw, hwc⟩ := importeDeVariantes_positivo vs gasto s h'
          exact ⟨w, List.mem_cons_of_mem v hw, hwc⟩

example : importeDeVariantes [] (euros 1000) ({ } : Sujeto) = 0 := by decide
example : importeDeVariantes
    [{ exigeGasto := true, porcentajePB := 3000, limite := some (euros 1500),
       exigeRiesgoDeDespoblamiento := true },
     { exigeGasto := true, porcentajePB := 1000, limite := some (euros 500) }]
    (euros 6000) ({ resideEnRiesgoDeDespoblamiento := true } : Sujeto) = euros 1500 := by decide
example : importeDeVariantes
    [{ exigeGasto := true, porcentajePB := 3000, limite := some (euros 1500),
       exigeRiesgoDeDespoblamiento := true },
     { exigeGasto := true, porcentajePB := 1000, limite := some (euros 500) }]
    (euros 6000) ({ } : Sujeto) = euros 500 := by decide

/-! ## Nacimiento o adopción: cuantías por orden del hijo -/

/-- Tabla de cuantías por nacimiento o adopción. `cuantiasPorOrden` da la cuantía del primer hijo, del
segundo, etc., y la última se repite para los órdenes superiores. `porParto` distingue las normas que
pagan por cada hijo según su orden de las que pagan una sola cuantía por el conjunto de los hijos del
mismo parto o adopción. `exigeMunicipioPequenoHastaOrden` recoge las normas que reservan las primeras
cuantías a los municipios pequeños.

`cuantiasReforzadasPorOrden` con sus dos umbrales recoge las normas que **elevan** la cuantía cuando la
base no supera una cifra —[Aragón] arts. 110-16.1.a) y 110-2.b)—, y `baseMaximaIndividual` y
`baseMaximaConjunta` las que **exigen** no superar otra: superarla suprime la deducción, salvo que
`reduceSiSuperaBase` esté marcado, en cuyo caso la deja en `porcentajeSiSuperaBase` —[Illes Balears]
art. 6 ter.3.b), que la reduce al 50 por 100—. Los umbrales de base se declaran por pares: si solo se fija
uno de los dos, la tabla no comprueba la base. -/
structure TablaNacimiento where
  /-- Cuantía del hijo de orden 1, 2, …; la última se aplica a los órdenes superiores. -/
  cuantiasPorOrden : List Centimos
  /-- La cuantía se fija por parto o adopción según el número de hijos, y no por hijo. -/
  porParto : Bool := false
  /-- Órdenes hasta los que la cuantía exige residir en un municipio pequeño; `0` = nunca. -/
  exigeMunicipioPequenoHastaOrden : Nat := 0
  /-- Cuantías que sustituyen a las generales cuando la base no supera el umbral reforzado. -/
  cuantiasReforzadasPorOrden : List Centimos := []
  /-- Base imponible máxima en tributación individual para el tramo reforzado, en céntimos. -/
  baseReforzadaIndividual : Option Centimos := none
  /-- Base imponible máxima en tributación conjunta para el tramo reforzado, en céntimos. -/
  baseReforzadaConjunta : Option Centimos := none
  /-- Base imponible máxima en tributación individual para la cuantía íntegra, en céntimos. -/
  baseMaximaIndividual : Option Centimos := none
  /-- Base imponible máxima en tributación conjunta para la cuantía íntegra, en céntimos. -/
  baseMaximaConjunta : Option Centimos := none
  /-- `true` si superar esos límites reduce la cuantía al porcentaje de `porcentajeSiSuperaBase` en
  lugar de suprimirla. -/
  reduceSiSuperaBase : Bool := false
  /-- Porcentaje que se aplica a la cuantía cuando se superan esos límites y `reduceSiSuperaBase`. -/
  porcentajeSiSuperaBase : PuntosBasicos := 10000
  deriving Repr, DecidableEq

/-- Cuantía que ocupa el lugar `orden` de una lista de cuantías: la del primer hijo es la del índice
cero, la última se repite para los órdenes superiores y el orden cero no cobra. -/
def cuantiaDeOrdenEn (cs : List Centimos) (orden : Nat) : Centimos :=
  match orden with
  | 0 => 0
  | n + 1 => cs.getD (min n (cs.length - 1)) 0

/-- Cuantía que la escala general de la tabla fija para el hijo de orden `orden`; `0` si el orden es
cero. -/
def TablaNacimiento.cuantiaDeOrden (t : TablaNacimiento) (orden : Nat) : Centimos :=
  cuantiaDeOrdenEn t.cuantiasPorOrden orden

/-- ¿Cumple el hijo de orden `orden` el requisito de residencia en municipio pequeño que la tabla fija
para los primeros órdenes? -/
def TablaNacimiento.cumpleOrden (t : TablaNacimiento) (s : Sujeto) (orden : Nat) : Bool :=
  decide (orden = 0) || decide (t.exigeMunicipioPequenoHastaOrden < orden) ||
    s.resideEnMunicipioPequeno

/-- ¿Está la base imponible del contribuyente dentro del umbral reforzado de la tabla? -/
def TablaNacimiento.cumpleBaseReforzada (t : TablaNacimiento) (s : Sujeto) : Bool :=
  match t.baseReforzadaIndividual, t.baseReforzadaConjunta with
  | some bi, some bc =>
      if s.tributacionConjunta then decide (s.baseImponible ≤ bc) else decide (s.baseImponible ≤ bi)
  | _, _ => false

/-- ¿Está la base imponible del contribuyente dentro del límite que la tabla fija para cobrar la cuantía
íntegra? -/
def TablaNacimiento.cumpleBaseMaxima (t : TablaNacimiento) (s : Sujeto) : Bool :=
  match t.baseMaximaIndividual, t.baseMaximaConjunta with
  | some bi, some bc =>
      if s.tributacionConjunta then decide (s.baseImponible ≤ bc) else decide (s.baseImponible ≤ bi)
  | _, _ => true

/-- Escala que rige para este contribuyente: la reforzada cuando su base no supera el umbral que la
norma fija para el tramo reforzado, y la general en otro caso. -/
def TablaNacimiento.cuantias (t : TablaNacimiento) (s : Sujeto) : List Centimos :=
  if t.cumpleBaseReforzada s then t.cuantiasReforzadasPorOrden else t.cuantiasPorOrden

/-- Porcentaje que la norma aplica a la cuantía: el íntegro mientras la base no supere su límite y el
reducido cuando lo supera. -/
def TablaNacimiento.porcentajeAplicable (t : TablaNacimiento) (s : Sujeto) : PuntosBasicos :=
  if t.cumpleBaseMaxima s then 10000 else t.porcentajeSiSuperaBase

/-- Suma de las cuantías de los `n` primeros hijos nacidos o adoptados, contando desde el orden que
ocupa el primero de ellos, tomadas de la escala `cs`. -/
def TablaNacimiento.importeHastaCon (t : TablaNacimiento) (cs : List Centimos) (s : Sujeto) :
    Nat → Centimos
  | 0 => 0
  | n + 1 =>
      let orden := s.ordenDelPrimerNacido + n
      (if t.cumpleOrden s orden then cuantiaDeOrdenEn cs orden else 0) +
        t.importeHastaCon cs s n

/-- Suma de las cuantías de la escala general de la tabla de los `n` primeros hijos nacidos o adoptados,
contando desde el orden que ocupa el primero de ellos. -/
def TablaNacimiento.importeHasta (t : TablaNacimiento) (s : Sujeto) : Nat → Centimos :=
  t.importeHastaCon t.cuantiasPorOrden s

/-- Importe de la deducción por nacimiento o adopción: por cada hijo según su orden o, en las normas que
pagan por parto, una sola cuantía según el número de hijos, con el porcentaje que corresponda a la base
del contribuyente. Superar el límite de base imponible suprime la deducción, salvo en las normas que la
reducen a un porcentaje. -/
def TablaNacimiento.importe (t : TablaNacimiento) (s : Sujeto) : Centimos :=
  if t.cumpleBaseMaxima s || t.reduceSiSuperaBase then
    aplicarPB
      (if t.porParto then cuantiaDeOrdenEn (t.cuantias s) s.hijosNacidos
       else t.importeHastaCon (t.cuantias s) s s.hijosNacidos)
      (t.porcentajeAplicable s)
  else 0

/-- Sin hijos nacidos o adoptados en el período no hay deducción por nacimiento. -/
theorem TablaNacimiento.importe_sinHijos (t : TablaNacimiento) (s : Sujeto)
    (h : s.hijosNacidos = 0) : t.importe s = 0 := by
  unfold TablaNacimiento.importe
  rw [h]
  split
  · split
    · simp only [cuantiaDeOrdenEn]
      exact aplicarPB_base_cero _
    · simp only [TablaNacimiento.importeHastaCon]
      exact aplicarPB_base_cero _
  · rfl

example : TablaNacimiento.cuantiaDeOrden
    ({ cuantiasPorOrden := [euros 600, euros 750, euros 900] } : TablaNacimiento) 1 =
      euros 600 := by decide
example : TablaNacimiento.cuantiaDeOrden
    ({ cuantiasPorOrden := [euros 600, euros 750, euros 900] } : TablaNacimiento) 5 =
      euros 900 := by decide
example : TablaNacimiento.importe
    ({ cuantiasPorOrden := [euros 100, euros 500, euros 900], porParto := true } :
      TablaNacimiento) ({ hijosNacidos := 2, ordenDelPrimerNacido := 1 } : Sujeto) =
        euros 500 := by decide
example : TablaNacimiento.importe
    ({ cuantiasPorOrden := [euros 100, euros 150, euros 500],
       exigeMunicipioPequenoHastaOrden := 2 } : TablaNacimiento)
    ({ hijosNacidos := 1, ordenDelPrimerNacido := 1 } : Sujeto) = 0 := by decide
example : TablaNacimiento.importe
    ({ cuantiasPorOrden := [euros 100, euros 150, euros 500],
       exigeMunicipioPequenoHastaOrden := 2 } : TablaNacimiento)
    ({ hijosNacidos := 1, ordenDelPrimerNacido := 1, resideEnMunicipioPequeno := true } :
      Sujeto) = euros 100 := by decide

/-! ## Registro de deducciones por comunidad autónoma -/

/-- Clases de deducción autonómica que este módulo formaliza. No es una lista cerrada de las leyes: cada
comunidad regula muchas más, pero estas cuatro son las que comparten las diez que aquí se parametrizan. -/
inductive ClaseDeduccion where
  /-- Deducción por el arrendamiento de la vivienda habitual ([Asturias] art. 7, [Canarias] art. 15 y
  las dedicadas a los jóvenes en Illes Balears, Castilla-La Mancha, Castilla y León, Extremadura,
  Región de Murcia y La Rioja). -/
  | alquiler
  /-- Deducción por nacimiento o adopción de hijos ([Canarias] art. 10 y las de Aragón, Illes Balears,
  Cantabria, Castilla-La Mancha, Castilla y León, Región de Murcia y La Rioja). -/
  | nacimientoOAdopcion
  /-- Deducción por gastos de custodia en guardería o centro de educación infantil ([Canarias] art. 12 y
  las de Aragón, Illes Balears, Cantabria, Castilla-La Mancha, Castilla y León, Región de Murcia y La
  Rioja), que en [Extremadura] es la deducción más amplia por cuidado de hijos de hasta catorce años del
  art. 6. -/
  | guarderia
  /-- Deducción por familia numerosa ([Asturias] y [Canarias] art. 13). -/
  | familiaNumerosa
  deriving Repr, DecidableEq

/-- Parámetros de deducciones autonómicas de una comunidad y un ejercicio: su norma y las cuatro
familias de deducciones, cada una con los tramos que la norma enuncia en orden de preferencia. Una lista
vacía significa que el módulo no formaliza esa deducción en esa comunidad; no afirma que la norma no la
regule. -/
structure ParametrosDeduccionesCCAA where
  /-- Comunidad autónoma cuyas deducciones se recogen. -/
  comunidad : LeyEspanola.FinanciacionCCAA.ComunidadAutonoma
  /-- Ejercicio a que se refieren las cuantías (período impositivo). -/
  ejercicio : Nat
  /-- Norma autonómica que las regula, en referencia abreviada. -/
  norma : String
  /-- Tramos de la deducción por arrendamiento de la vivienda habitual. -/
  alquiler : List Variante := []
  /-- Tabla de la deducción por nacimiento o adopción, si la comunidad la tiene. -/
  nacimiento : Option TablaNacimiento := none
  /-- Tramos de la deducción por gastos de guardería. -/
  guarderia : List Variante := []
  /-- Tramos de la deducción por familia numerosa. -/
  familiaNumerosa : List Variante := []
  deriving Repr, DecidableEq

/-- Importe de la deducción por arrendamiento de la vivienda habitual. -/
def ParametrosDeduccionesCCAA.importeAlquiler (p : ParametrosDeduccionesCCAA) (s : Sujeto) :
    Centimos :=
  importeDeVariantes p.alquiler s.gastoAlquiler s

/-- Importe de la deducción por gastos de guardería. -/
def ParametrosDeduccionesCCAA.importeGuarderia (p : ParametrosDeduccionesCCAA) (s : Sujeto) :
    Centimos :=
  importeDeVariantes p.guarderia s.gastosGuarderia s

/-- Importe de la deducción por familia numerosa, que no se minora por un gasto acreditado. -/
def ParametrosDeduccionesCCAA.importeFamiliaNumerosa (p : ParametrosDeduccionesCCAA) (s : Sujeto) :
    Centimos :=
  importeDeVariantes p.familiaNumerosa 0 s

/-- Importe de la deducción por nacimiento o adopción. -/
def ParametrosDeduccionesCCAA.importeNacimiento (p : ParametrosDeduccionesCCAA) (s : Sujeto) :
    Centimos :=
  match p.nacimiento with
  | some t => t.importe s
  | none => 0

/-- Importe de una sola clase de deducción: la consulta que necesita quien aplica una deducción concreta
y no la cuota entera. -/
def ParametrosDeduccionesCCAA.importeDeLaClase (p : ParametrosDeduccionesCCAA)
    (clase : ClaseDeduccion) (s : Sujeto) : Centimos :=
  match clase with
  | .alquiler => p.importeAlquiler s
  | .nacimientoOAdopcion => p.importeNacimiento s
  | .guarderia => p.importeGuarderia s
  | .familiaNumerosa => p.importeFamiliaNumerosa s

/-- [Ley22/2009 46.1.c)] **Total de deducciones autonómicas**: la suma de las cuatro familias que la
comunidad reconoce al contribuyente en el período, en céntimos. -/
def totalDeduccionesCCAA (p : ParametrosDeduccionesCCAA) (s : Sujeto) : Centimos :=
  p.importeAlquiler s + p.importeNacimiento s + p.importeGuarderia s + p.importeFamiliaNumerosa s

/-- [LIRPF 77.1.b)] Cuota íntegra autonómica una vez restadas las deducciones autonómicas, con la
resta truncada en cero del motor estatal. -/
def cuotaTrasDeducciones (cuotaIntegraAutonomica : Centimos) (p : ParametrosDeduccionesCCAA)
    (s : Sujeto) : Centimos :=
  restarSinNegativo cuotaIntegraAutonomica (totalDeduccionesCCAA p s)

/-- [Ley22/2009 46.1.c)] Una comunidad sin tramos en ninguna de las cuatro familias no concede ninguna
deducción, sea cual sea el contribuyente. -/
theorem totalDeduccionesCCAA_sinDeducciones (p : ParametrosDeduccionesCCAA) (s : Sujeto)
    (ha : p.alquiler = []) (hn : p.nacimiento = none) (hg : p.guarderia = [])
    (hf : p.familiaNumerosa = []) : totalDeduccionesCCAA p s = 0 := by
  simp only [totalDeduccionesCCAA, ParametrosDeduccionesCCAA.importeAlquiler,
    ParametrosDeduccionesCCAA.importeGuarderia, ParametrosDeduccionesCCAA.importeFamiliaNumerosa,
    ParametrosDeduccionesCCAA.importeNacimiento, importeDeVariantes, ha, hn, hg, hf]

/-- [LIRPF 77.2] Las deducciones autonómicas nunca dejan la cuota líquida por debajo de cero; a lo sumo
la reducen a cero. -/
theorem cuotaTrasDeducciones_le_cuota (c : Centimos) (p : ParametrosDeduccionesCCAA) (s : Sujeto) :
    cuotaTrasDeducciones c p s ≤ c :=
  Nat.sub_le c (totalDeduccionesCCAA p s)

/-- [LIRPF 77.2] La cuota líquida autonómica es cero exactamente cuando las deducciones alcanzan la
cuota íntegra. -/
theorem cuotaTrasDeducciones_eq_cero_iff (c : Centimos) (p : ParametrosDeduccionesCCAA)
    (s : Sujeto) : cuotaTrasDeducciones c p s = 0 ↔ c ≤ totalDeduccionesCCAA p s :=
  ⟨Nat.le_of_sub_eq_zero, Nat.sub_eq_zero_of_le⟩

/-! ## Las diez parametrizaciones

Cada instancia lleva en su docstring la norma autonómica de la que salen las cuantías, el precepto
cuando el módulo lo ha contrastado con el texto consolidado y la lectura que se adopta en las cuantías
que la norma escalona. Todas se refieren al ejercicio 2025. -/

/-- **Aragón**: 15 por 100 de los gastos de guardería de los hijos menores de tres años con el tope de
250 € por hijo, y deducción por nacimiento o adopción de 100 € por el primer hijo, 150 € por el segundo y
500 € por el tercero y sucesivos, que suben a 200, 300 y 600 € cuando la base imponible no supera el
umbral de renta que la norma fija.

Norma: [Aragón] arts. 110-16 (nacimiento o adopción del primer y del segundo hijo), 110-2 (del tercero y
sucesivos) y 110-17 (gastos de guardería).

Interpretación: Aragón **no regula** una deducción por el arrendamiento de la vivienda habitual del
inquilino; solo deduce el arrendamiento vinculado a operaciones de dación en pago y el arrendamiento de
vivienda social, que son deducciones del arrendador y de supuesto distinto. La instancia deja
`alquiler := []`, y `aragon_no_deduce_alquiler` lo comprueba.
Caso: un aragonés con 6.000 € de alquiler no deduce nada por ese gasto, a diferencia de un riojano, que
deduce 300 €.
Fuente: [Aragón] arts. 110-12, 110-13, 110-16, 110-2 y 110-17.

Simplificación: la deducción por nacimiento o adopción del primer y del segundo hijo se reserva a las
poblaciones de menos de 10.000 habitantes —de ahí `exigeMunicipioPequenoHastaOrden := 2`—, mientras que
la del tercer hijo y sucesivos se aplica con carácter general (art. 110-16.2 y 110-2, que no repite el
requisito). El tramo reforzado lleva un solo par de umbrales: 23.000 € individuales y 35.000 € conjuntos,
que son los del art. 110-16.1.a), aunque el art. 110-2.b) fija 21.000 € individuales y calcula la renta
**después** de restar el mínimo del contribuyente y el mínimo por descendientes, resta que el sujeto no
lleva.
Caso: un matrimonio de Teruel con dos hijos, el segundo nacido en el ejercicio, y 30.000 € de base
imponible conjunta deduce 150 € por el segundo hijo —el umbral reforzado de 35.000 € no se alcanza—; con
40.000 € deduce 300 €.
Fuente: [Aragón] art. 110-16.1.a) («esta deducción será de 200 y 300 euros, respectivamente, cuando la
cantidad resultante de la suma de la base imponible general y la base imponible del ahorro no sea
superior a 35.000 euros en declaración conjunta y 23.000 euros en declaración individual») y art.
110-2.b).

Simplificación: la deducción por guardería exige que la suma de la base liquidable general y de la del
ahorro sea inferior a 35.000 € en declaración individual y a 50.000 € en conjunta, con una base
imponible del ahorro que no supere 4.000 € en cualquier modalidad (art. 110-17.1.b); el modelo compara
con la base imponible, según la simplificación del módulo, y toma los 4.000 € sobre la base imponible
del ahorro.
Caso: un aragonés con 30.000 € de base general y 5.000 € de base del ahorro no deduce la guardería,
porque su base del ahorro supera los 4.000 €.
Fuente: [Aragón] art. 110-17.1.b). -/
def aragon : ParametrosDeduccionesCCAA where
  comunidad := .aragon
  ejercicio := 2025
  norma := "[Aragón] Decreto Legislativo 1/2005"
  nacimiento := some { cuantiasPorOrden := [euros 100, euros 150, euros 500],
                       cuantiasReforzadasPorOrden := [euros 200, euros 300, euros 600],
                       baseReforzadaIndividual := some (euros 23000),
                       baseReforzadaConjunta := some (euros 35000),
                       exigeMunicipioPequenoHastaOrden := 2 }
  guarderia := [{ porcentajePB := 1500, limite := some (euros 250), exigeGasto := true,
                  exigeHijosMenoresDeTres := true,
                  baseMaximaIndividual := some (euros 35000),
                  baseMaximaConjunta := some (euros 50000),
                  baseAhorroMaxima := some (euros 4000) }]

/-- **Principado de Asturias**: arrendamiento de vivienda habitual del art. 7 —10 por 100 con el tope de
500 € en el tramo general, y 30 por 100 con el tope de 1.500 € para los concejos en riesgo de
despoblamiento o crisis demográfica y para los jóvenes de hasta 35 años—, para bases imponibles de hasta
35.000 € en tributación individual y 45.000 € en conjunta, y deducción por familia numerosa de 1.000 € en
categoría general y 2.000 € en especial.

Norma: [Asturias] art. 7.1, 7.2 y 7.3, y art. 11.1 para la deducción por familia numerosa.

Interpretación: el art. 7 no dice si sus tres tramos son acumulables; la instancia los ordena del más
específico al general —concejo en riesgo de despoblamiento (7.2), colectivo del 7.3 y tramo general del
7.1— y el modelo aplica solo el primero que cumple sus requisitos.
Caso: con 6.000 € de alquiler y 20.000 € de base imponible, un asturiano de 30 años deduce 1.500 € —el
7.3—, y uno de 50 años que no es familia numerosa ni reside en concejo en riesgo de despoblamiento,
500 €.
Fuente: [Asturias] art. 7.1 («el 10 por ciento … con un máximo de 500 euros»), 7.2 y 7.3 («el 30 por
ciento con el límite de 1.500 euros»).

Simplificación: el art. 7.3 alcanza a los jóvenes de hasta 35 años, a las familias numerosas, a las
familias monoparentales y a las mujeres víctimas de violencia de género. La instancia solo puede
comprobar la edad, porque `Sujeto` no lleva la condición de familia monoparental ni la de víctima de
violencia de género; las familias numerosas quedan cubiertas por el tramo del 7.3 solo cuando además
tienen 35 años o menos.
Caso: una familia numerosa asturiana de 45 años que no reside en concejo en riesgo de despoblamiento
deduce 1.500 € por el art. 7.3 y el modelo le concede 500 €, el tramo general del 7.1.
Fuente: [Asturias] art. 7.3.

Simplificación: el art. 7.1 no exige que el alquiler supere un porcentaje de la base imponible; ese
requisito figuraba en la redacción anterior a la Ley 10/2022 y ya no está en el texto vigente, de modo
que la variante general no lleva `gastoSobreBaseMinimoPB`.
Caso: un asturiano de 50 años con 20.000 € de base imponible y 1.000 € de alquiler —el 5 por 100 de su
base— deduce 100 € con el texto vigente y no deducía nada con el requisito derogado.
Fuente: [Asturias] art. 7.1, en la redacción del art. 39.1 de la Ley 8/2024, de 27 de diciembre
(`BOE-A-2025-3124`). -/
def asturias : ParametrosDeduccionesCCAA where
  comunidad := .asturias
  ejercicio := 2025
  norma := "[Asturias] Decreto Legislativo 2/2014, art. 7"
  alquiler :=
    [{ porcentajePB := 3000, limite := some (euros 1500), exigeGasto := true,
       exigeRiesgoDeDespoblamiento := true,
       baseMaximaIndividual := some (euros 35000),
       baseMaximaConjunta := some (euros 45000) },
     { porcentajePB := 3000, limite := some (euros 1500), exigeGasto := true,
       edadMaxima := some 35,
       baseMaximaIndividual := some (euros 35000),
       baseMaximaConjunta := some (euros 45000) },
     { porcentajePB := 1000, limite := some (euros 500), exigeGasto := true,
       baseMaximaIndividual := some (euros 35000),
       baseMaximaConjunta := some (euros 45000) }]
  familiaNumerosa :=
    [{ categoriaMinima := .especial, importePorUnidad := euros 2000 },
     { categoriaMinima := .general, importePorUnidad := euros 1000 }]

/-- **Illes Balears**: 15 por 100 de las cantidades satisfechas por el arrendamiento de la vivienda
habitual con el tope de 530 € para los menores de 36 años y para los mayores de 65 sin actividad laboral
—y un tramo del 20 por 100 con el tope de 650 € para los menores de 30 años y otros colectivos—, con el
límite de base imponible de 33.000 € individual y 52.800 € conjunta (art. 3 bis); deducción por nacimiento
o adopción de 900, 1.200, 1.500 y 1.800 € según el orden del hijo, con el límite de 52.800 € individual y
84.480 € conjunta y la reducción al 50 por 100 cuando se superan (art. 6 ter); y 40 por 100 de los gastos
de guardería con el tope de 660 € y el límite de 33.000 € individual y 52.800 € conjunta (art. 6 bis).

Norma: [Illes Balears] arts. 3 bis.1 a 3 bis.3, 6 bis.1 y 6 bis.2 y 6 ter.1 a 6 ter.3.

Interpretación: el tramo del 20 por 100 y 650 € del art. 3 bis.3 se reserva a los menores de 30 años, las
personas con discapacidad, las familias numerosas y monoparentales y los trabajadores autónomos; la
instancia lo condiciona solo a la edad y deja los demás colectivos fuera, porque el sujeto no los lleva.
Caso: con 4.000 € de alquiler, un balear de 28 años deduce 650 € y uno de 40 años nada.
Fuente: [Illes Balears] art. 3 bis.1 («el 15 % de los importes satisfechos …, con un máximo de 530 euros
anuales»), 3 bis.2 y 3 bis.3 («el 20 % … con un máximo de 650 euros anuales»).

Interpretación: el art. 3 bis.1 llama a la deducción del 15 por 100 a los menores de 36 años «y también»
a los mayores de 65 que no ejerzan ninguna actividad laboral o profesional. La instancia la desdobla en
dos variantes con el mismo tipo y el mismo tope, la segunda condicionada a `sinActividadLaboral`, para no
excluir a los mayores de 65.
Caso: un balear de 70 años sin actividad laboral con 4.000 € de alquiler y 30.000 € de base imponible
deduce 530 €; sin la segunda variante el modelo le negaría la deducción.
Fuente: [Illes Balears] art. 3 bis.1.

Simplificación: el art. 6 ter.3.b) eleva sus límites de renta un 20 por 100 —un 30 por 100 para las
familias numerosas de categoría especial— a favor de las familias numerosas y monoparentales, incremento
que la tabla no recoge porque lleva un solo par de umbrales; la instancia aplica, por tanto, los límites
sin incremento y el 50 por 100 a quien los supera.
Caso: una familia numerosa de categoría general con 60.000 € de base imponible deduce el 50 por 100 de la
deducción por nacimiento; con los límites sin incremento el modelo también le aplica el 50 por 100, y con
el incremento del 20 por 100 —hasta 63.360 €— le correspondería el importe íntegro.
Fuente: [Illes Balears] art. 6 ter.3.b) («los límites de renta a los que hace referencia la letra b)
anterior se incrementarán un 20 %» y «los contribuyentes que superen los límites de renta mencionados en
esta letra b) tendrán derecho a aplicar el 50 % de la deducción correspondiente»).

Simplificación: el art. 6 bis.1 cubre los servicios prestados a descendientes o acogidos **menores de seis
años** —estancias de cero a tres años en escuelas infantiles, custodia, comedor y actividades
extraescolares de tres a seis años y contratación de una persona para cuidar del menor—, y el art. 6 bis.2
exige que los contribuyentes desarrollen actividades por cuenta ajena o propia. La instancia los reduce a
la existencia de un descendiente menor de seis años y no comprueba la actividad del contribuyente.
Caso: una familia balear con un hijo de 5 años en comedor escolar con 1.000 € de gasto deduce 400 € por el
art. 6 bis.1.b) y el modelo le concede 400 € con `hijosMenoresDeSeis := 1`.
Fuente: [Illes Balears] art. 6 bis.1 y 6 bis.2.a). -/
def illesBalears : ParametrosDeduccionesCCAA where
  comunidad := .illesBalears
  ejercicio := 2025
  norma := "[Illes Balears] Decreto Legislativo 1/2014"
  alquiler :=
    [{ porcentajePB := 2000, limite := some (euros 650), edadMaxima := some 29, exigeGasto := true,
       baseMaximaIndividual := some (euros 33000),
       baseMaximaConjunta := some (euros 52800) },
     { porcentajePB := 1500, limite := some (euros 530), edadMaxima := some 35, exigeGasto := true,
       baseMaximaIndividual := some (euros 33000),
       baseMaximaConjunta := some (euros 52800) },
     { porcentajePB := 1500, limite := some (euros 530), edadMinima := some 65, exigeGasto := true,
       exigeSinActividadLaboral := true,
       baseMaximaIndividual := some (euros 33000),
       baseMaximaConjunta := some (euros 52800) }]
  nacimiento := some { cuantiasPorOrden := [euros 900, euros 1200, euros 1500, euros 1800],
                       baseMaximaIndividual := some (euros 52800),
                       baseMaximaConjunta := some (euros 84480),
                       reduceSiSuperaBase := true,
                       porcentajeSiSuperaBase := 5000 }
  guarderia := [{ porcentajePB := 4000, limite := some (euros 660), exigeGasto := true,
                  exigeHijosMenoresDeSeis := true,
                  baseMaximaIndividual := some (euros 33000),
                  baseMaximaConjunta := some (euros 52800) }]

/-- **Canarias**: 24 por 100 del alquiler de la vivienda habitual con el tope de 740 € —760 € para los
menores de 40 años y los mayores de 75—, límite de rentas de 46.455 € en tributación individual y
61.770 € en conjunta y la exigencia de que el alquiler supere el 10 por 100 de las rentas (art. 15);
265 € por el primer y segundo hijo, 530 € por el tercero, 796 € por el cuarto y 928 € por el quinto y
siguientes (art. 10), con el límite de rentas del art. 10.2; 18 por 100 de los gastos de custodia en
guardería con el tope de 530 € por hijo y el límite de rentas del art. 12.2 (art. 12); y 597 € por familia
numerosa de categoría general y 796 € de categoría especial (art. 13).

Norma: [Canarias] arts. 10, 12, 13 y 15.

Interpretación: los tramos del art. 15 se escalonan por edad sobre el mismo 24 por 100, de modo que la
instancia repite el porcentaje en las tres variantes y solo cambia el tope. El art. 15.1.b) exige que las
cantidades satisfechas por el alquiler excedan del 10 por 100 de las rentas obtenidas; el modelo toma como
rentas la base imponible, que es la magnitud que el sujeto lleva, y de ahí `gastoSobreBaseMinimoPB := 1000`
en las tres variantes. La deducción del art. 13 se modela con sus dos categorías y la del art. 12 con el
tope por hijo simplificado a la deducción entera.
Caso: con 3.200 € de alquiler, un canario de 35 años deduce 760 € y uno de 45 años 740 €; con 3.000 € de
alquiler y 50.000 € de base imponible, ninguno de los dos deduce. Con 1.000 € de alquiler y 30.000 € de
base imponible no deduce nada, porque el alquiler no supera el 10 por 100 de las rentas.
Fuente: [Canarias] art. 15.1 («el 24% de las cantidades satisfechas …, con un máximo de 740 euros anuales
o de 760 euros anuales si el contribuyente tiene una edad inferior a 40 años o igual o superior a 75
años»), 15.1.a) y 15.1.b) («que las cantidades satisfechas en concepto de alquiler excedan del 10% de las
rentas obtenidas en el periodo impositivo»), art. 10.1.a) («928 euros, cuando se trate del quinto o
sucesivos»), art. 10.2, art. 12.1, art. 12.2 y art. 13.1 («597 euros … categoría general» y «796 euros …
categoría especial»). -/
def canarias : ParametrosDeduccionesCCAA where
  comunidad := .canarias
  ejercicio := 2025
  norma := "[Canarias] Decreto Legislativo 1/2009, arts. 10, 12, 13 y 15"
  alquiler :=
    [{ porcentajePB := 2400, limite := some (euros 760), edadMaxima := some 39, exigeGasto := true,
       gastoSobreBaseMinimoPB := 1000,
       baseMaximaIndividual := some (eurosConCentimos 46455 0),
       baseMaximaConjunta := some (eurosConCentimos 61770 0) },
     { porcentajePB := 2400, limite := some (euros 760), edadMinima := some 75, exigeGasto := true,
       gastoSobreBaseMinimoPB := 1000,
       baseMaximaIndividual := some (eurosConCentimos 46455 0),
       baseMaximaConjunta := some (eurosConCentimos 61770 0) },
     { porcentajePB := 2400, limite := some (euros 740), exigeGasto := true,
       gastoSobreBaseMinimoPB := 1000,
       baseMaximaIndividual := some (eurosConCentimos 46455 0),
       baseMaximaConjunta := some (eurosConCentimos 61770 0) }]
  nacimiento := some { cuantiasPorOrden := [euros 265, euros 265, euros 530, euros 796, euros 928],
                       baseMaximaIndividual := some (eurosConCentimos 46455 0),
                       baseMaximaConjunta := some (eurosConCentimos 61770 0) }
  guarderia := [{ porcentajePB := 1800, limite := some (euros 530), exigeGasto := true,
                  exigeHijosMenoresDeTres := true,
                  baseMaximaIndividual := some (eurosConCentimos 46455 0),
                  baseMaximaConjunta := some (eurosConCentimos 61770 0) }]
  familiaNumerosa :=
    [{ categoriaMinima := .especial, importePorUnidad := euros 796 },
     { categoriaMinima := .general, importePorUnidad := euros 597 }]

/-- **Cantabria**: 20 por 100 del arrendamiento de vivienda habitual en municipios en riesgo de
despoblamiento con el tope de 600 € individual y 1.200 € conjunta (art. 2.11.1); 10 por 100 del
arrendamiento de vivienda habitual con el tope de 300 € en tributación individual y 600 € en conjunta,
para los menores de 36 años, los mayores de 65 y los contribuyentes con discapacidad, siempre que el
alquiler supere el 10 por 100 de la renta (art. 2.1); 1.400 € por cada hijo nacido o adoptado, aplicables
en el ejercicio del nacimiento y en los dos siguientes (art. 2.10); y 15 por 100 de los gastos de guardería
con el tope de 300 € por hijo menor de tres años (art. 2.8).

Norma: [Cantabria] arts. 2.1, 2.8, 2.10 y 2.11.1.

Interpretación: la norma condiciona la deducción del alquiler a que las cantidades satisfechas superen el
10 por 100 de la renta del contribuyente; el modelo toma como renta la base imponible
(`gastoSobreBaseMinimoPB := 1000`) porque es la magnitud que el sujeto lleva.
Caso: con 4.000 € de alquiler y 20.000 € de base imponible, un cántabro que tributa individualmente
deduce 300 € y uno que tributa conjuntamente 400 €.
Fuente: [Cantabria] art. 2.1.b) («que las cantidades satisfechas en concepto de alquiler excedan del 10
por ciento de la renta del contribuyente»).

Interpretación: el art. 2.1.a) exige «tener menos de treinta y seis años, o menos de cuarenta años y tener
dos o más hijos incluidos en su mínimo familiar, o tener sesenta y cinco o más años», y exonera del
requisito al contribuyente con un grado de discapacidad igual o superior al 65 por 100. El modelo lo
desdobla en tres variantes —menor de 36, mayor de 64 y con discapacidad— y la cuarta («menos de cuarenta
años y con dos o más hijos incluidos en su mínimo familiar») queda fuera, porque `Sujeto` no lleva los
hijos que computan en el mínimo familiar.
Caso: un cántabro de 38 años con dos hijos y 4.000 € de alquiler deduce 300 € por el art. 2.1.a); el
modelo le concede 0 porque no es menor de 36 ni mayor de 64.
Fuente: [Cantabria] art. 2.1.a).

Interpretación: el art. 2.11.1 da el 20 por 100 con el tope de 600 € individuales y 1.200 € conjuntos a
los arrendatarios de vivienda habitual en municipios afectados por riesgo de despoblamiento, supuesto
distinto del art. 2.1, que la instancia pone delante para aplicar un solo tramo.
Caso: un cántabro de 40 años sin discapacidad que reside en un municipio en riesgo de despoblamiento con
5.000 € de alquiler deduce 600 € por el art. 2.11.1 y no los 300 € del art. 2.1.
Fuente: [Cantabria] art. 2.11.1.

No formalizado: el art. 2.11 contiene otros dos tramos para los municipios afectados por riesgo de
despoblamiento que este módulo no recoge —el 30 por 100 de los gastos de guardería con el tope de 600 €
por hijo menor de tres años del art. 2.11.2 y los 500 € por traslado de la residencia habitual del
art. 2.11.3—, porque el primero exige un medio de prueba del municipio que el sujeto no lleva y el
segundo depende del ejercicio del traslado.

Simplificación: el art. 2.10 concede los 1.400 € «en el ejercicio en que se produzca y los dos siguientes»,
pero el sujeto no lleva el ejercicio de cada nacimiento, de modo que la instancia parametriza el importe
íntegro del ejercicio del hecho sin comprobar en cuál de los tres está.
Caso: un hijo nacido en 2023 da derecho a 1.400 € en 2023, 2024 y 2025; el modelo devuelve 1.400 € para
cualquier sujeto con `hijosNacidos := 1`.
Fuente: [Cantabria] art. 2.10. -/
def cantabria : ParametrosDeduccionesCCAA where
  comunidad := .cantabria
  ejercicio := 2025
  norma := "[Cantabria] Decreto Legislativo 62/2008"
  alquiler :=
    [{ porcentajePB := 2000, limite := some (euros 600), limiteConjunta := some (euros 1200),
       exigeGasto := true, exigeRiesgoDeDespoblamiento := true },
     { porcentajePB := 1000, limite := some (euros 300), limiteConjunta := some (euros 600),
       gastoSobreBaseMinimoPB := 1000, exigeGasto := true, edadMaxima := some 35 },
     { porcentajePB := 1000, limite := some (euros 300), limiteConjunta := some (euros 600),
       gastoSobreBaseMinimoPB := 1000, exigeGasto := true, edadMinima := some 65 },
     { porcentajePB := 1000, limite := some (euros 300), limiteConjunta := some (euros 600),
       gastoSobreBaseMinimoPB := 1000, exigeGasto := true, exigeDiscapacidad := true }]
  nacimiento := some { cuantiasPorOrden := [euros 1400] }
  guarderia := [{ porcentajePB := 1500, limite := some (euros 300), exigeGasto := true,
                  exigeHijosMenoresDeTres := true }]

/-- **Castilla-La Mancha**: 20 por 100 del arrendamiento de vivienda habitual de los menores de 36 años con
el tope de 612 € en los municipios pequeños (art. 9.2) y 15 por 100 con el tope de 500 € en el resto
(art. 9.1), en ambos casos con el límite de base imponible de 12.500 € individual y 25.000 € conjunta del
art. 9.3.b); 100 € por el parto o la adopción de un hijo, 500 € por el de dos y 900 € por el de tres o más
(art. 1); 30 por 100 de los gastos de guardería de los hijos menores de tres años con el tope de 500 €
(art. 3 bis); y 200 € por familia numerosa de categoría general y 400 € de categoría especial, que suben a
300 € y 900 € con discapacidad (art. 2).

Norma: [Castilla-La Mancha] arts. 1, 2, 3 bis y 9.

Interpretación: la deducción por nacimiento o adopción se fija por **parto o adopción** y no por hijo —de
ahí `porParto := true`—, de modo que un parto de mellizos deduce 500 € y no 100 € más 500 €.
Caso: un matrimonio de Toledo con dos mellizos, primeros hijos, y 4.000 € de alquiler deduce 500 € por el
parto y 500 € por el alquiler.
Fuente: [Castilla-La Mancha] art. 1 («100 euros en el caso de partos o adopciones de un hijo, 500 euros en
el caso de partos o adopciones de dos hijos y 900 euros en el caso de partos o adopciones de tres o más
hijos»).

Interpretación: el tope del alquiler es de 500 €, elevado desde los 450 € del texto de 2013 por el art.
18.1 de la Ley 1/2026, de 26 de marzo (`BOE-A-2026-23387`), cuyas deducciones sobre el IRPF se aplican «a
hechos imponibles producidos a partir del periodo impositivo iniciado el 1 de enero de 2025» según su
disposición final 6. Los 500 € rigen, por tanto, en el ejercicio 2025.
Caso: 4.000 € de alquiler en Castilla-La Mancha por un menor de 36 años: el 15 por 100 son 600 €, que el
tope deja en 500 €.
Fuente: [Castilla-La Mancha] art. 9.1 en la redacción del art. 18.1 de la Ley 1/2026 y disposición final 6
de la misma ley.

Simplificación: el art. 9.3.b) calcula el límite de renta sobre la base imponible general y la del ahorro
**menos el mínimo por descendientes**, resta que el sujeto no lleva; la instancia compara con la base
imponible sin restar, según la simplificación del módulo. El art. 9.2 reserva el tramo del 20 por 100 a
los municipios de hasta 2.500 habitantes y a los de hasta 10.000 que disten más de 30 km de uno de más de
50.000, umbrales que la instancia reduce a la bandera `resideEnMunicipioPequeno`.
Caso: un contribuyente de un municipio de 2.000 habitantes con 4.000 € de alquiler y 12.000 € de base
imponible deduce 612 €; en el mismo municipio y con 13.000 € de base no deduce nada.
Fuente: [Castilla-La Mancha] art. 9.2 y 9.3.b).

Interpretación: el art. 2.2 eleva la deducción por familia numerosa a 300 € y 900 € «cuando alguno de los
cónyuges o descendientes … tenga acreditado un grado de discapacidad igual o superior al 65 por ciento», de
modo que la instancia pone delante esas dos variantes y detrás las del art. 2.1.
Caso: una familia numerosa de categoría general con un descendiente con discapacidad del 65 por 100 deduce
300 € y no 200 €.
Fuente: [Castilla-La Mancha] art. 2.1.a) («familias numerosas de categoría general: 200 euros») y art. 2.2
(«300 y 900 euros, respectivamente»).

Simplificación: el art. 3 bis.3 rebaja el tope de la guardería a 250 € en el ejercicio en que el hijo
cumple tres años, rebaja que el modelo no recoge porque el sujeto no lleva el ejercicio del hecho.
Caso: un hijo que cumple tres años en el ejercicio da derecho a 250 € como máximo; el modelo concede
hasta 500 €.
Fuente: [Castilla-La Mancha] art. 3 bis.3. -/
def castillaLaMancha : ParametrosDeduccionesCCAA where
  comunidad := .castillaLaMancha
  ejercicio := 2025
  norma := "[Castilla-La Mancha] Ley 8/2013"
  alquiler :=
    [{ porcentajePB := 2000, limite := some (euros 612), edadMaxima := some 35, exigeGasto := true,
       exigeMunicipioPequeno := true,
       baseMaximaIndividual := some (euros 12500),
       baseMaximaConjunta := some (euros 25000) },
     { porcentajePB := 1500, limite := some (euros 500), edadMaxima := some 35, exigeGasto := true,
       baseMaximaIndividual := some (euros 12500),
       baseMaximaConjunta := some (euros 25000) }]
  nacimiento := some { cuantiasPorOrden := [euros 100, euros 500, euros 900], porParto := true }
  guarderia := [{ porcentajePB := 3000, limite := some (euros 500), exigeGasto := true,
                  exigeHijosMenoresDeTres := true }]
  familiaNumerosa :=
    [{ categoriaMinima := .especial, importePorUnidad := euros 900, exigeDiscapacidad := true },
     { categoriaMinima := .general, importePorUnidad := euros 300, exigeDiscapacidad := true },
     { categoriaMinima := .especial, importePorUnidad := euros 400 },
     { categoriaMinima := .general, importePorUnidad := euros 200 }]

/-- **Castilla y León**: 25 por 100 del alquiler de la vivienda habitual de los menores de 36 años en el
medio rural con el tope de 612 € (art. 7.5) y 20 por 100 con el tope de 459 € en el resto (art. 7.4);
1.010 € por el primer hijo, 1.475 € por el segundo y 2.351 € por el tercero y sucesivos (art. 4.1); y el
100 por 100 de los gastos de guardería con el tope de 1.320 € (art. 5.1.b).

Norma: [Castilla y León] arts. 4.1, 5.1.b) y 7.4 y 7.5.

Interpretación: la deducción por guardería es del 100 por 100 del gasto con un único tope de 1.320 €: el
texto no contiene ninguna duplicación del tope ni un tope de 2.640 €, y el importe se minora, además, en
la deducción estatal por maternidad y en las ayudas públicas percibidas por el mismo concepto.
Caso: con 3.000 € de gasto de guardería, una familia de Valladolid deduce 1.320 €, trabajen uno o los dos
progenitores.
Fuente: [Castilla y León] art. 5.1.b) («el 100 por 100 de los gastos satisfechos … con el límite máximo de
1.320 euros») y su párrafo tercero.

Interpretación: el art. 5.1 exige que los hijos «tuvieran menos de 4 años de edad» —no menos de tres— y
que «los progenitores que tienen derecho a la aplicación del mínimo por descendiente respecto a los hijos
que cumplen los requisitos de la letra a) realicen una actividad por cuenta propia o ajena», de modo que
la variante lleva `exigeHijosMenoresDeCuatro` y `exigeAmbosProgenitoresTrabajan`.
Caso: un matrimonio de Segovia con un hijo de 3 años en guardería y 1.000 € de gasto deduce 1.000 €
—menos de cuatro años y trabajan los dos—; si solo trabaja uno, no deduce nada.
Fuente: [Castilla y León] art. 5.1.a) y 5.1.b).

Simplificación: el art. 4.2 eleva las cuantías por nacimiento en el medio rural a 1.420, 2.070 y 3.300 €, el
art. 4.3 las duplica cuando el hijo tiene reconocida una discapacidad igual o superior al 33 por 100, el
art. 4.4 suma el 50 o el 100 por 100 en los partos o adopciones múltiples más 901 € durante los dos
ejercicios siguientes y el art. 4.5 da 784 y 3.625 € por gastos de adopción; la tabla de cuantías solo
lleva una escala por orden del hijo, de modo que la instancia parametriza la escala general del art. 4.1.
Caso: un parto de gemelos, primeros hijos, en un municipio de 4.000 habitantes de Soria deduce 1.710 €
—las cuantías rurales del 1.º y del 2.º hijo más el 50 por 100 del art. 4.4—, y el modelo devuelve 2.485 €.
Fuente: [Castilla y León] arts. 4.2, 4.3, 4.4 y 4.5.

Simplificación: el art. 7.5 reserva el 25 por 100 y el tope de 612 € a los municipios que no excedan de
10.000 habitantes, o de 3.000 si distan menos de 30 km de la capital de la provincia, umbrales que la
instancia reduce a la bandera `resideEnMunicipioPequeno`.
Caso: un menor de 36 años de un municipio de 9.000 habitantes con 4.000 € de alquiler deduce 612 €; en la
ciudad de Valladolid deduce 459 €.
Fuente: [Castilla y León] art. 7.5. -/
def castillaYLeon : ParametrosDeduccionesCCAA where
  comunidad := .castillaYLeon
  ejercicio := 2025
  norma := "[Castilla y León] Decreto Legislativo 1/2013"
  alquiler :=
    [{ porcentajePB := 2500, limite := some (euros 612), edadMaxima := some 35, exigeGasto := true,
       exigeMunicipioPequeno := true },
     { porcentajePB := 2000, limite := some (euros 459), edadMaxima := some 35, exigeGasto := true }]
  nacimiento := some { cuantiasPorOrden := [euros 1010, euros 1475, euros 2351] }
  guarderia := [{ porcentajePB := 10000, limite := some (euros 1320), exigeGasto := true,
                  exigeHijosMenoresDeCuatro := true, exigeAmbosProgenitoresTrabajan := true }]

/-- **Extremadura**: 30 por 100 del alquiler de la vivienda habitual en el medio rural con el tope de
1.500 € ([Extremadura 9.2]) y 30 por 100 con el tope de 1.000 € anuales en el resto ([Extremadura 9.1]),
en ambos casos para los menores de 36 años, las familias numerosas y los contribuyentes con discapacidad
—la familia monoparental del art. 9.1.a) 2.ª no se comprueba, como explica la simplificación—, con la
suma de las bases imponibles general y del ahorro sin superar 28.000 € individuales ni 45.000 € conjuntas
([Extremadura 9.1.a) y 9.1.f)]); y 10 por 100 de los gastos de cuidado de los hijos de catorce años o
menos en guardería o al cuidado de una persona empleada del hogar, con el tope de 400 € por unidad
familiar, cuando ambos padres trabajan y con el mismo límite de base imponible ([Extremadura 6] y
[Extremadura 6.f)]).

Norma: [Extremadura] arts. 6 y 9.

Interpretación: el art. 6 se titula «por cuidado de hijos menores de hasta 14 años inclusive» y su letra a)
exige que a la fecha de devengo los hijos tengan 14 o menos años; no es, por tanto, una deducción de
guardería limitada a los menores de tres años, y su base es el gasto en guarderías, centros de ocio,
campamentos urbanos, centros deportivos, ludotecas o similares y en una persona empleada del hogar.
Caso: una familia extremeña en la que trabajan los dos padres y que presenta una sola declaración deduce
300 € por 3.000 € de campamento urbano de un hijo de 10 años; el modelo se lo concede con
`hijosHastaCatorce := 1`.
Fuente: [Extremadura 6] y [Extremadura 6.a)] («que en la fecha de devengo del impuesto los hijos tengan 14
o menos años de edad»).

Interpretación: el art. 9.1.a) exige que concurra alguna de tres circunstancias —tener menos de treinta y
seis años cumplidos, formar parte de una familia numerosa o ser ascendiente separado legalmente con dos
hijos, o padecer una discapacidad de grado igual o superior al 65 por 100—, que la instancia desdobla en
tres variantes con el mismo tipo y el mismo tope; el art. 9.2 eleva el tope a 1.500 € para el alquiler en
el medio rural, de modo que las tres circunstancias se repiten para ese tramo.
Caso: un extremeño de 50 años sin familia numerosa ni discapacidad, con 5.000 € de alquiler, no deduce
nada; de 30 años, deduce 1.000 €.
Fuente: [Extremadura 9.1.a)] y [Extremadura 9.2] («el porcentaje de deducción será también del 30 % con el
límite de 1.500 euros, en caso de alquiler de vivienda habitual en el medio rural»).

Interpretación: el art. 9.1.f) y el art. 6.f) fijan el límite de renta en 28.000 € en tributación
individual y 45.000 € en conjunta en la redacción vigente en 2025 —la del art. 3 del Decreto-ley 11/2020,
de 29 de mayo (`BOE-A-2020-7442`), para el art. 6.f), y la del art. 1.2 del Decreto-ley 4/2023, de 12 de
septiembre (`BOE-A-2023-21669`), para el 9.1.f)—, y los apartados 5 y 8 de la disposición final 2 de la
Ley 2/2026, de 3 de agosto (`BOE-A-2026-17839`), los **elevan** a 30.000 € y 55.000 € con efectos desde el
1 de enero de 2026: esas cifras no rigen en el ejercicio 2025 que este módulo parametriza.
Caso: un matrimonio extremeño con 48.000 € de base imponible conjunta no deduce el alquiler en 2025
—supera los 45.000 €— y sí lo deducirá en 2026, cuando el límite suba a 55.000 €; con 40.000 € lo deduce
en los dos ejercicios.
Fuente: [Extremadura 6.f)] y [Extremadura 9.1.f)] en la redacción vigente en 2025, y los apartados 5 y 8
de la disposición final 2 de la Ley 2/2026, de 3 de agosto (`BOE-A-2026-17839`), con efectos desde el 1 de
enero de 2026 según su disposición final 7.

Interpretación: el art. 6 fija el tope en 400 € «por unidad familiar» y su último párrafo prorratea entre
los contribuyentes con derecho a la deducción por los mismos descendientes; el modelo reparte el tope
—cada contribuyente se queda con su parte— y `Sujeto.gastosGuarderia` es el gasto que acredita el
declarante, de modo que los dos progenitores que declaran por separado se reparten esos 400 € en lugar de
cobrarlos cada uno. Para ello la variante lleva `topePorUnidadFamiliar := true` y
`Sujeto.contribuyentesConDerecho` dice entre cuántos se reparte: `2` cuando los dos progenitores presentan
declaración individual y `1` en tributación conjunta, que es una sola unidad familiar.
Caso: dos progenitores extremeños que trabajan y acreditan 3.000 € de guardería cada uno en declaraciones
individuales deducen 200 € cada uno —400 € entre los dos—, mientras que el mismo progenitor solo deduce
300 €.
Fuente: [Extremadura 6] («con el límite máximo de 400 euros por unidad familiar» y «cuando más de un
contribuyente tenga derecho a la aplicación de esa deducción con respecto a los mismos descendientes, su
importe será prorrateado entre ellos»).

Simplificación: la letra a) del art. 9.1 admite como segunda circunstancia formar parte de una familia
numerosa **o** ser ascendiente separado legalmente, o sin vínculo matrimonial, con dos hijos sin derecho a
percibir anualidades por alimentos y por los que se tenga la totalidad del mínimo por descendientes; la
instancia modela solo la primera, con `categoriaMinima := .general` en el tramo general y en el del medio
rural, porque `Sujeto` no lleva la condición de familia monoparental.
Caso: un extremeño separado legalmente con dos hijos a su cargo, de 50 años y sin título de familia
numerosa, con 5.000 € de alquiler y 20.000 € de base imponible deduce 1.000 € por el art. 9.1.a) 2.ª y el
modelo le concede 0.
Fuente: [Extremadura 9.1.a) 2.ª] («o sea ascendiente separado legalmente, o sin vínculo matrimonial, con
dos hijos sin derecho a percibir anualidades por alimentos y por los que tenga derecho a la totalidad del
mínimo por descendientes»).

Simplificación: el art. 9.2 considera vivienda en el medio rural la situada en municipios y entidades
locales menores con población inferior a 3.000 habitantes, umbral que la instancia reduce a la bandera
`resideEnMunicipioPequeno`.
Caso: un extremeño de 30 años de un municipio de 2.000 habitantes con 5.000 € de alquiler deduce 1.500 € y
uno de Badajoz 1.000 €.
Fuente: [Extremadura 9.2]. -/
def extremadura : ParametrosDeduccionesCCAA where
  comunidad := .extremadura
  ejercicio := 2025
  norma := "[Extremadura] Decreto Legislativo 1/2018"
  alquiler :=
    [{ porcentajePB := 3000, limite := some (euros 1500), exigeGasto := true,
       exigeMunicipioPequeno := true, edadMaxima := some 35,
       baseMaximaIndividual := some (euros 28000),
       baseMaximaConjunta := some (euros 45000) },
     { porcentajePB := 3000, limite := some (euros 1500), exigeGasto := true,
       exigeMunicipioPequeno := true, categoriaMinima := .general,
       baseMaximaIndividual := some (euros 28000),
       baseMaximaConjunta := some (euros 45000) },
     { porcentajePB := 3000, limite := some (euros 1500), exigeGasto := true,
       exigeMunicipioPequeno := true, exigeDiscapacidad := true,
       baseMaximaIndividual := some (euros 28000),
       baseMaximaConjunta := some (euros 45000) },
     { porcentajePB := 3000, limite := some (euros 1000), exigeGasto := true, edadMaxima := some 35,
       baseMaximaIndividual := some (euros 28000),
       baseMaximaConjunta := some (euros 45000) },
     { porcentajePB := 3000, limite := some (euros 1000), exigeGasto := true,
       categoriaMinima := .general,
       baseMaximaIndividual := some (euros 28000),
       baseMaximaConjunta := some (euros 45000) },
     { porcentajePB := 3000, limite := some (euros 1000), exigeGasto := true,
       exigeDiscapacidad := true,
       baseMaximaIndividual := some (euros 28000),
       baseMaximaConjunta := some (euros 45000) }]
  guarderia := [{ porcentajePB := 1000, limite := some (euros 400), topePorUnidadFamiliar := true,
                  exigeGasto := true, exigeHijosHastaCatorce := true,
                  exigeAmbosProgenitoresTrabajan := true,
                  baseMaximaIndividual := some (euros 28000),
                  baseMaximaConjunta := some (euros 45000) }]

/-- **Región de Murcia**: 10 por 100 del alquiler de la vivienda habitual con el tope de 300 € anuales por
contrato, para los menores de 41 años, las familias numerosas y los contribuyentes con discapacidad, y con
una base imponible general inferior a 40.000 € y una base del ahorro de 1.800 € como máximo
(art. 1.Trece.1 y 1.Trece.3); 100 € por el primer hijo, 200 € por el segundo y 300 € por el tercero y
siguientes (art. 1.Nueve.1); y 20 por 100 de los gastos de guardería de los hijos de 0 a 3 años con el tope
de 1.000 € por hijo (art. 1.Tres.1 y 1.Tres.3). Las deducciones por nacimiento y por guardería exigen que
la suma de la base imponible general y la del ahorro no supere 30.000 € individuales ni 50.000 € conjuntas
(art. 1.Nueve.2 y 1.Tres.4).

Norma: [Región de Murcia] art. 1.Tres, 1.Nueve y 1.Trece.

Interpretación: el tope de la deducción por alquiler se fija por contrato de arrendamiento y no por
contribuyente; el modelo aplica el tope a la deducción del sujeto, que se supone con un solo contrato.
Caso: dos inquilinos del mismo piso de 2.000 € de alquiler se reparten los 200 € del 10 por 100 —100 €
cada uno— sin superar los 300 € del contrato.
Fuente: [Región de Murcia] art. 1.Trece.1.

Interpretación: el art. 1.Trece.3.1) exige que concurra alguna de tres circunstancias —tener cuarenta años
o menos a la fecha de devengo, formar parte de una familia numerosa o padecer una discapacidad de grado
igual o superior al 65 por 100—, que la instancia desdobla en tres variantes con el mismo tipo, el mismo
tope y los mismos límites de renta.
Caso: una murciana de 38 años con 2.000 € de alquiler y 30.000 € de base general deduce 200 €; con 45 años
no deduce nada.
Fuente: [Región de Murcia] art. 1.Trece.3.1).

Simplificación: el art. 1.Trece.3.4) limita la deducción del alquiler a quien tenga una base imponible
general **menos el mínimo personal y familiar** inferior a 40.000 € y una base imponible del ahorro que no
supere 1.800 €; el sujeto no lleva esos mínimos, de modo que la instancia compara la base imponible
general sin restarlos.
Caso: un murciano de 30 años con 41.000 € de base general, dos hijos que le dan los 5.100 € del mínimo por
descendientes de los arts. 58.1 y 58.2 de la LIRPF y 1.000 € de base del ahorro cumple el art.
1.Trece.3.4) —35.900 € netos— y deduce; el modelo le concede 0 porque compara 41.000 € con el umbral.
Fuente: [Región de Murcia] art. 1.Trece.3.4). -/
def murcia : ParametrosDeduccionesCCAA where
  comunidad := .murcia
  ejercicio := 2025
  norma := "[Región de Murcia] Decreto Legislativo 1/2010"
  alquiler :=
    [{ porcentajePB := 1000, limite := some (euros 300), exigeGasto := true, edadMaxima := some 40,
       baseGeneralMaxima := some (euros 40000),
       baseAhorroMaxima := some (euros 1800) },
     { porcentajePB := 1000, limite := some (euros 300), exigeGasto := true,
       categoriaMinima := .general,
       baseGeneralMaxima := some (euros 40000),
       baseAhorroMaxima := some (euros 1800) },
     { porcentajePB := 1000, limite := some (euros 300), exigeGasto := true,
       exigeDiscapacidad := true,
       baseGeneralMaxima := some (euros 40000),
       baseAhorroMaxima := some (euros 1800) }]
  nacimiento := some { cuantiasPorOrden := [euros 100, euros 200, euros 300],
                       baseMaximaIndividual := some (euros 30000),
                       baseMaximaConjunta := some (euros 50000) }
  guarderia := [{ porcentajePB := 2000, limite := some (euros 1000), exigeGasto := true,
                  exigeHijosMenoresDeTres := true,
                  baseMaximaIndividual := some (euros 30000),
                  baseMaximaConjunta := some (euros 50000) }]

/-- **La Rioja**: 20 por 100 de las cantidades no subvencionadas satisfechas por el alquiler de la vivienda
habitual de los menores de 36 años en los pequeños municipios del anexo I con el tope de 400 € por contrato
y 10 por 100 con el tope de 300 € en el resto (art. 32.12); 600 € por el primer hijo, 750 € por el segundo y
900 € por el tercero y siguientes, con 60 € más por hijo en los partos o adopciones múltiples (art. 32.1);
30 por 100 de los gastos en escuelas infantiles en los pequeños municipios del anexo I con el tope de 600 €
por menor (art. 32.3) y 20 por 100 con el mismo tope en el resto (art. 32.6). Las deducciones por alquiler y
por guardería exigen que la base liquidable general no exceda de 18.030 € individuales ni 30.050 € conjuntas
y que la base liquidable del ahorro no supere 1.800 € (art. 32.12, requisito 5), y 32.6, párrafo cuarto).

Norma: [La Rioja] Ley 10/2017, art. 32.

Interpretación: el incremento de 60 € por hijo en los partos o adopciones múltiples no se modela, porque
depende de que el parto sea múltiple y la tabla de cuantías solo lleva el orden del hijo; el documento lo
registra aquí en lugar de inventar una columna.
Caso: un riojano de 30 años con 5.000 € de alquiler deduce 300 € —el 10 por 100 son 500 € y el tope los
recorta—; el mismo contribuyente de 40 años no deduce nada por alquiler.
Fuente: [La Rioja] art. 32.1, párrafo cuarto («en caso de nacimientos o adopciones múltiples, la deducción
que corresponde a cada hijo se incrementará en 60 euros») y art. 32.12.

Simplificación: el art. 32.12 y el art. 32.6 hablan de la base **liquidable** general y del ahorro
«sometida a tributación, definida en el artículo 50 de la Ley 35/2006»; el sujeto no lleva las reducciones
que separan la base liquidable de la imponible, de modo que la instancia compara con la base imponible
general y con la base imponible del ahorro.
Caso: un riojano de 30 años con 18.000 € de base general y 2.000 € de ahorro no deduce el alquiler, porque
su base del ahorro supera los 1.800 €.
Fuente: [La Rioja] art. 32.12, requisito 5 y art. 32.6, párrafo cuarto.

Simplificación: los «pequeños municipios» son los que enumera el anexo I de la ley, que la instancia reduce
a la bandera `resideEnMunicipioPequeno`; el art. 32.3 exige además que el o los progenitores ejerzan una
actividad laboral, por cuenta propia o ajena, fuera del domicilio familiar, requisito que la instancia no
comprueba.
Caso: un riojano de un municipio del anexo I con un hijo de 2 años y 3.000 € de gasto de escuela infantil
deduce 600 € por el art. 32.3; en Logroño deduce 600 € por el art. 32.6, porque el 20 por 100 de 3.000 €
también alcanza el tope.
Fuente: [La Rioja] art. 32.3 y anexo I. -/
def laRioja : ParametrosDeduccionesCCAA where
  comunidad := .laRioja
  ejercicio := 2025
  norma := "[La Rioja] Ley 10/2017"
  alquiler :=
    [{ porcentajePB := 2000, limite := some (euros 400), edadMaxima := some 35, exigeGasto := true,
       exigeMunicipioPequeno := true,
       baseGeneralMaxima := some (euros 18030),
       baseGeneralMaximaConjunta := some (euros 30050),
       baseAhorroMaxima := some (euros 1800) },
     { porcentajePB := 1000, limite := some (euros 300), edadMaxima := some 35, exigeGasto := true,
       baseGeneralMaxima := some (euros 18030),
       baseGeneralMaximaConjunta := some (euros 30050),
       baseAhorroMaxima := some (euros 1800) }]
  nacimiento := some { cuantiasPorOrden := [euros 600, euros 750, euros 900] }
  guarderia :=
    [{ porcentajePB := 3000, limite := some (euros 600), exigeGasto := true,
       exigeHijosMenoresDeTres := true, exigeMunicipioPequeno := true,
       baseGeneralMaxima := some (euros 18030),
       baseGeneralMaximaConjunta := some (euros 30050),
       baseAhorroMaxima := some (euros 1800) },
     { porcentajePB := 2000, limite := some (euros 600), exigeGasto := true,
       exigeHijosMenoresDeTres := true,
       baseGeneralMaxima := some (euros 18030),
       baseGeneralMaximaConjunta := some (euros 30050),
       baseAhorroMaxima := some (euros 1800) }]

/-- Las diez parametrizaciones de este módulo, en el mismo orden en que las enumera la lista de
comunidades autónomas de `LeyEspanola.FinanciacionCCAA`. -/
def lasDiezComunidades : List ParametrosDeduccionesCCAA :=
  [aragon, asturias, illesBalears, canarias, cantabria, castillaLaMancha, castillaYLeon, extremadura,
   murcia, laRioja]

/-- Parámetros de deducciones de una comunidad autónoma: los de este módulo para las diez que parametriza
y `none` para las demás, incluidas las forales, cuya capacidad normativa no alcanza a la cuota autonómica
del IRPF estatal. -/
def parametrosDe : LeyEspanola.FinanciacionCCAA.ComunidadAutonoma →
    Option ParametrosDeduccionesCCAA
  | .aragon => some aragon
  | .asturias => some asturias
  | .illesBalears => some illesBalears
  | .canarias => some canarias
  | .cantabria => some cantabria
  | .castillaLaMancha => some castillaLaMancha
  | .castillaYLeon => some castillaYLeon
  | .extremadura => some extremadura
  | .murcia => some murcia
  | .laRioja => some laRioja
  | _ => none


/-! ### Aragón -/

example : aragon.importeGuarderia { gastosGuarderia := euros 1000, hijosMenoresDeTres := 1 } =
    euros 150 := by decide
example : aragon.importeGuarderia { gastosGuarderia := euros 4000, hijosMenoresDeTres := 1 } =
    euros 250 := by decide
example : aragon.importeGuarderia { gastosGuarderia := euros 4000 } = 0 := by decide
example : aragon.importeGuarderia
    { gastosGuarderia := euros 1000, hijosMenoresDeTres := 1,
      baseImponibleAhorro := euros 5000 } = 0 := by decide
example : aragon.importeNacimiento
    { hijosNacidos := 1, ordenDelPrimerNacido := 1, resideEnMunicipioPequeno := true,
      baseImponibleGeneral := euros 30000 } = euros 100 := by decide
example : aragon.importeNacimiento
    { hijosNacidos := 1, ordenDelPrimerNacido := 1, resideEnMunicipioPequeno := true } =
      euros 200 := by decide
example : aragon.importeNacimiento
    { hijosNacidos := 2, ordenDelPrimerNacido := 1, resideEnMunicipioPequeno := true,
      tributacionConjunta := true, baseImponibleGeneral := euros 30000 } =
      euros 500 := by decide
example : aragon.importeNacimiento { hijosNacidos := 1, ordenDelPrimerNacido := 1 } = 0 := by decide
example : aragon.importeNacimiento { hijosNacidos := 1, ordenDelPrimerNacido := 3 } = euros 600 :=
  by decide
example : aragon.importeAlquiler { gastoAlquiler := euros 6000 } = 0 := by decide

/-- [Aragón] La comunidad no concede deducción por el arrendamiento de la vivienda habitual del
inquilino: el importe es cero para cualquier contribuyente, sin necesidad de mirar sus datos. -/
theorem aragon_no_deduce_alquiler (s : Sujeto) : aragon.importeAlquiler s = 0 := by
  simp [aragon, ParametrosDeduccionesCCAA.importeAlquiler, importeDeVariantes]

/-- [Aragón] art. 110-16.2 La cuantía del primer y del segundo hijo se reserva a los municipios de menos
de 10.000 habitantes: con el mismo primer hijo, un residente en Zaragoza no deduce nada y uno de un
municipio pequeño deduce los 200 € del tramo reforzado. -/
theorem aragon_primerHijoExigeMunicipioPequeno :
    aragon.importeNacimiento { hijosNacidos := 1, ordenDelPrimerNacido := 1 } = 0 ∧
      aragon.importeNacimiento
          { hijosNacidos := 1, ordenDelPrimerNacido := 1, resideEnMunicipioPequeno := true } =
        euros 200 :=
  by decide

/-- [Aragón] art. 110-16.1.a) El tramo reforzado de 200 y 300 € solo alcanza a quien no supera los
35.000 € en declaración conjunta y los 23.000 € en individual: con el primer hijo y un municipio
pequeño, 20.000 € de base dan 200 € y 24.000 € dan 100 €. -/
theorem aragon_elTramoReforzadoExigeBaseBaja :
    aragon.importeNacimiento
        { hijosNacidos := 1, ordenDelPrimerNacido := 1, resideEnMunicipioPequeno := true,
          baseImponibleGeneral := euros 20000 } = euros 200 ∧
      aragon.importeNacimiento
        { hijosNacidos := 1, ordenDelPrimerNacido := 1, resideEnMunicipioPequeno := true,
          baseImponibleGeneral := euros 24000 } = euros 100 := by decide

/-! ### Principado de Asturias -/

example : asturias.importeAlquiler
    { gastoAlquiler := euros 4000, baseImponibleGeneral := euros 20000, edad := 30 } =
      euros 1200 := by decide
example : asturias.importeAlquiler
    { gastoAlquiler := euros 6000, baseImponibleGeneral := euros 20000, edad := 30,
      resideEnRiesgoDeDespoblamiento := true } = euros 1500 := by decide
example : asturias.importeAlquiler
    { gastoAlquiler := euros 6000, baseImponibleGeneral := euros 20000, edad := 50 } = euros 500 :=
  by decide
example : asturias.importeAlquiler
    { gastoAlquiler := euros 6000, baseImponibleGeneral := euros 45000, edad := 30 } = 0 := by decide
example : asturias.importeAlquiler
    { gastoAlquiler := euros 1000, baseImponibleGeneral := euros 20000, edad := 50 } = euros 100 :=
  by decide
example : asturias.importeAlquiler
    { gastoAlquiler := euros 6000, baseImponibleGeneral := euros 40000, edad := 50,
      tributacionConjunta := true } = euros 500 := by decide
example : asturias.importeFamiliaNumerosa { categoriaFamiliaNumerosa := .especial } = euros 2000 :=
  by decide
example : asturias.importeFamiliaNumerosa { categoriaFamiliaNumerosa := .general } = euros 1000 :=
  by decide
example : asturias.importeFamiliaNumerosa {} = 0 := by decide

/-- [Asturias] art. 7.1 El límite de base imponible de 35.000 € es un requisito general del art. 7 en la
declaración individual: con los mismos 6.000 € de alquiler, quien no pasa del límite deduce 500 € y quien
lo supera no deduce nada, aunque no resida en un concejo en riesgo de despoblamiento. En conjunta rige el
de 45.000 €, de modo que una unidad familiar con 40.000 € sí deduce. -/
theorem asturias_alquiler_superaLaBaseMaxima :
    asturias.importeAlquiler
        { gastoAlquiler := euros 6000, baseImponibleGeneral := euros 20000, edad := 50 } =
        euros 500 ∧
      asturias.importeAlquiler
        { gastoAlquiler := euros 6000, baseImponibleGeneral := euros 36000, edad := 50 } = 0 :=
  by decide

/-- [Asturias] art. 7.3 El tramo del 30 por 100 con el tope de 1.500 € alcanza a los jóvenes de hasta 35
años «cualquiera que sea la ubicación del inmueble»: los mismos 6.000 € de alquiler dan 1.500 € a los 30
años y 500 € a los 50 fuera de los concejos en riesgo de despoblamiento. -/
theorem asturias_jovenDeduceElTramoDelTreintaPorCiento :
    asturias.importeAlquiler
        { gastoAlquiler := euros 6000, baseImponibleGeneral := euros 20000, edad := 30 } =
        euros 1500 ∧
      asturias.importeAlquiler
        { gastoAlquiler := euros 6000, baseImponibleGeneral := euros 20000, edad := 50 } =
        euros 500 :=
  by decide

/-- [Asturias] art. 7.1 La redacción vigente no exige que el alquiler supere un porcentaje de la base
imponible: 1.000 € de alquiler sobre 20.000 € de base —el 5 por 100— siguen dando el 10 por 100. -/
theorem asturias_alquiler_noExigePorcentajeSobreLaBase :
    asturias.importeAlquiler
        { gastoAlquiler := euros 1000, baseImponibleGeneral := euros 20000, edad := 50 } =
      euros 100 :=
  by decide

/-! ### Illes Balears -/

example : illesBalears.importeAlquiler { gastoAlquiler := euros 4000, edad := 28 } = euros 650 :=
  by decide
example : illesBalears.importeAlquiler { gastoAlquiler := euros 4000, edad := 30 } = euros 530 :=
  by decide
example : illesBalears.importeAlquiler { gastoAlquiler := euros 4000, edad := 40 } = 0 := by decide
example : illesBalears.importeAlquiler
    { gastoAlquiler := euros 4000, edad := 70, sinActividadLaboral := true } = euros 530 := by decide
example : illesBalears.importeAlquiler
    { gastoAlquiler := euros 4000, edad := 40, baseImponibleGeneral := euros 60000 } = 0 := by decide
example : illesBalears.importeNacimiento { hijosNacidos := 1, ordenDelPrimerNacido := 3 } =
    euros 1500 := by decide
example : illesBalears.importeNacimiento { hijosNacidos := 1, ordenDelPrimerNacido := 5 } =
    euros 1800 := by decide
example : illesBalears.importeNacimiento
    { hijosNacidos := 1, ordenDelPrimerNacido := 1, baseImponibleGeneral := euros 60000 } =
      euros 450 := by decide
example : illesBalears.importeGuarderia { gastosGuarderia := euros 2000, hijosMenoresDeSeis := 1 } =
    euros 660 := by decide
example : illesBalears.importeGuarderia
    { gastosGuarderia := euros 2000, hijosMenoresDeSeis := 1,
      baseImponibleGeneral := euros 60000 } = 0 := by decide

/-- [Illes Balears] art. 6 bis.1 La guardería se deduce al 40 por 100 con el tope de 660 €: 1.000 € de
gasto dan 400 € y 2.000 € dan 660 €, porque el 40 por 100 son 800 € y el tope los recorta. -/
theorem illesBalears_guarderia_cuarentaPorCiento :
    illesBalears.importeGuarderia { gastosGuarderia := euros 1000, hijosMenoresDeSeis := 1 } =
        euros 400 ∧
      illesBalears.importeGuarderia { gastosGuarderia := euros 2000, hijosMenoresDeSeis := 1 } =
        euros 660 :=
  by decide

/-- [Illes Balears] art. 3 bis.1 El tramo del 15 por 100 y 530 € alcanza a los menores de 36 años y
también a los mayores de 65 sin actividad laboral, que no lo obtienen si ejercen esa actividad. -/
theorem illesBalears_alquiler_mayoresDe65SinActividad :
    illesBalears.importeAlquiler
        { gastoAlquiler := euros 4000, edad := 70, sinActividadLaboral := true } = euros 530 ∧
      illesBalears.importeAlquiler { gastoAlquiler := euros 4000, edad := 70 } = 0 :=
  by decide

/-- [Illes Balears] art. 6 ter.3.b) Quien supera el límite de renta de 52.800 € en declaración
individual no pierde la deducción por nacimiento: la aplica al 50 por 100. -/
theorem illesBalears_nacimiento_reduceAlCincuentaPorCiento :
    illesBalears.importeNacimiento { hijosNacidos := 1, ordenDelPrimerNacido := 1 } = euros 900 ∧
      illesBalears.importeNacimiento
        { hijosNacidos := 1, ordenDelPrimerNacido := 1, baseImponibleGeneral := euros 52801 } =
        euros 450 :=
  by decide

/-! ### Canarias -/

example : canarias.importeAlquiler
    { gastoAlquiler := euros 3000, edad := 45, baseImponibleGeneral := euros 20000 } = euros 720 :=
  by decide
example : canarias.importeAlquiler
    { gastoAlquiler := euros 3200, edad := 35, baseImponibleGeneral := euros 20000 } = euros 760 :=
  by decide
example : canarias.importeAlquiler
    { gastoAlquiler := euros 3200, edad := 45, baseImponibleGeneral := euros 20000 } = euros 740 :=
  by decide
example : canarias.importeAlquiler
    { gastoAlquiler := euros 3200, edad := 80, baseImponibleGeneral := euros 20000 } = euros 760 :=
  by decide
example : canarias.importeAlquiler
    { gastoAlquiler := euros 6000, edad := 45, baseImponibleGeneral := euros 50000 } = 0 := by decide
example : canarias.importeNacimiento { hijosNacidos := 1, ordenDelPrimerNacido := 3 } = euros 530 :=
  by decide
example : canarias.importeNacimiento { hijosNacidos := 1, ordenDelPrimerNacido := 4 } = euros 796 :=
  by decide
example : canarias.importeNacimiento { hijosNacidos := 1, ordenDelPrimerNacido := 5 } = euros 928 :=
  by decide
example : canarias.importeNacimiento
    { hijosNacidos := 1, ordenDelPrimerNacido := 1, baseImponibleGeneral := euros 50000 } = 0 :=
  by decide
example : canarias.importeGuarderia { gastosGuarderia := euros 2000, hijosMenoresDeTres := 1 } =
    euros 360 := by decide
example : canarias.importeGuarderia
    { gastosGuarderia := euros 2000, hijosMenoresDeTres := 1,
      baseImponibleGeneral := euros 50000 } = 0 := by decide
example : canarias.importeFamiliaNumerosa { categoriaFamiliaNumerosa := .especial } = euros 796 :=
  by decide
example : canarias.importeFamiliaNumerosa { categoriaFamiliaNumerosa := .general } = euros 597 :=
  by decide

/-- [Canarias] art. 15.1.b) La deducción por alquiler exige que las cantidades satisfechas excedan del
10 por 100 de las rentas: 1.000 € de alquiler sobre 20.000 € de base —el 5 por 100— no dan deducción,
mientras que 3.000 € sí la dan. -/
theorem canarias_alquiler_exigeElDiezPorCientoDeLasRentas :
    canarias.importeAlquiler
        { gastoAlquiler := euros 1000, edad := 45, baseImponibleGeneral := euros 20000 } = 0 ∧
      canarias.importeAlquiler
        { gastoAlquiler := euros 3000, edad := 45, baseImponibleGeneral := euros 20000 } =
        euros 720 :=
  by decide

/-! ### Cantabria -/

example : cantabria.importeAlquiler
    { gastoAlquiler := euros 4000, baseImponibleGeneral := euros 20000, edad := 30 } = euros 300 :=
  by decide
example : cantabria.importeAlquiler
    { gastoAlquiler := euros 4000, baseImponibleGeneral := euros 20000, edad := 30,
      tributacionConjunta := true } = euros 400 := by decide
example : cantabria.importeAlquiler
    { gastoAlquiler := euros 1000, baseImponibleGeneral := euros 20000, edad := 30 } = 0 := by decide
example : cantabria.importeAlquiler
    { gastoAlquiler := euros 4000, baseImponibleGeneral := euros 20000, edad := 40 } = 0 := by decide
example : cantabria.importeNacimiento { hijosNacidos := 2, ordenDelPrimerNacido := 1 } =
    euros 2800 := by decide
example : cantabria.importeGuarderia { gastosGuarderia := euros 1000, hijosMenoresDeTres := 1 } =
    euros 150 := by decide

/-- [Cantabria] art. 2.1.a) La deducción por alquiler exige tener menos de 36 años o 65 o más, o un grado
de discapacidad igual o superior al 65 por 100: con los mismos 4.000 € de alquiler, 30 años dan 300 €,
40 años sin discapacidad ninguno, y 40 años con discapacidad 300 €. -/
theorem cantabria_alquiler_exigeLaEdadOlaDiscapacidad :
    cantabria.importeAlquiler
        { gastoAlquiler := euros 4000, baseImponibleGeneral := euros 20000, edad := 30 } =
        euros 300 ∧
      cantabria.importeAlquiler
          { gastoAlquiler := euros 4000, baseImponibleGeneral := euros 20000, edad := 40 } = 0 ∧
        cantabria.importeAlquiler
            { gastoAlquiler := euros 4000, baseImponibleGeneral := euros 20000, edad := 40,
              gradoDiscapacidadAlto := true } = euros 300 :=
  by decide

/-- [Cantabria] art. 2.11.1 El arrendamiento en un municipio afectado por riesgo de despoblamiento se
deduce al 20 por 100 con el tope de 600 €, y ese tramo desplaza al del art. 2.1: los mismos 5.000 € de
alquiler dan 600 € en el municipio en riesgo de despoblamiento y 300 € fuera de él. -/
theorem cantabria_despoblamiento_pagaElDoble :
    cantabria.importeAlquiler
        { gastoAlquiler := euros 5000, baseImponibleGeneral := euros 20000, edad := 30,
          resideEnRiesgoDeDespoblamiento := true } = euros 600 ∧
      cantabria.importeAlquiler
        { gastoAlquiler := euros 5000, baseImponibleGeneral := euros 20000, edad := 30 } =
        euros 300 :=
  by decide

/-! ### Castilla-La Mancha -/

example : castillaLaMancha.importeNacimiento { hijosNacidos := 1, ordenDelPrimerNacido := 1 } =
    euros 100 := by decide
example : castillaLaMancha.importeNacimiento { hijosNacidos := 2, ordenDelPrimerNacido := 1 } =
    euros 500 := by decide
example : castillaLaMancha.importeNacimiento { hijosNacidos := 3, ordenDelPrimerNacido := 1 } =
    euros 900 := by decide
example : castillaLaMancha.importeAlquiler { gastoAlquiler := euros 4000, edad := 30 } =
    euros 500 := by decide
example : castillaLaMancha.importeAlquiler
    { gastoAlquiler := euros 4000, edad := 30, resideEnMunicipioPequeno := true } = euros 612 :=
  by decide
example : castillaLaMancha.importeAlquiler { gastoAlquiler := euros 4000, edad := 40 } = 0 :=
  by decide
example : castillaLaMancha.importeAlquiler
    { gastoAlquiler := euros 4000, edad := 30, baseImponibleGeneral := euros 12501 } = 0 :=
  by decide
example : castillaLaMancha.importeGuarderia
    { gastosGuarderia := euros 1000, hijosMenoresDeTres := 1 } = euros 300 := by decide
example : castillaLaMancha.importeFamiliaNumerosa { categoriaFamiliaNumerosa := .general } =
    euros 200 := by decide
example : castillaLaMancha.importeFamiliaNumerosa { categoriaFamiliaNumerosa := .especial } =
    euros 400 := by decide
example : castillaLaMancha.importeFamiliaNumerosa
    { categoriaFamiliaNumerosa := .general, gradoDiscapacidadAlto := true } = euros 300 := by decide

/-- [Castilla-La Mancha] La deducción por nacimiento se fija por parto: dos mellizos deducen 500 € y no
la suma de la cuantía del primer y del segundo hijo, que serían 600 €. -/
theorem castillaLaMancha_mellizosDeducenPorParto :
    castillaLaMancha.importeNacimiento { hijosNacidos := 2, ordenDelPrimerNacido := 1 } =
      euros 500 := by decide

/-- [Castilla-La Mancha] arts. 9.2 y 9.3.b) El tramo del 20 por 100 con el tope de 612 € se reserva a los
municipios pequeños y la deducción exige una base imponible de 12.500 € como máximo: el mismo alquiler de
4.000 € da 612 € en un municipio pequeño con 12.000 € de base, 500 € fuera de él y nada con 12.501 €. -/
theorem castillaLaMancha_alquiler_tramoYLimiteDeBase :
    castillaLaMancha.importeAlquiler
        { gastoAlquiler := euros 4000, edad := 30, resideEnMunicipioPequeno := true,
          baseImponibleGeneral := euros 12000 } = euros 612 ∧
      castillaLaMancha.importeAlquiler
          { gastoAlquiler := euros 4000, edad := 30, baseImponibleGeneral := euros 12000 } =
          euros 500 ∧
        castillaLaMancha.importeAlquiler
            { gastoAlquiler := euros 4000, edad := 30, baseImponibleGeneral := euros 12501 } = 0 :=
  by decide

/-- [Castilla-La Mancha] art. 2.2 La familia numerosa de categoría general deduce 200 € y 300 € si algún
miembro tiene un grado de discapacidad igual o superior al 65 por 100. -/
theorem castillaLaMancha_familiaNumerosa_conDiscapacidad :
    castillaLaMancha.importeFamiliaNumerosa { categoriaFamiliaNumerosa := .general } = euros 200 ∧
      castillaLaMancha.importeFamiliaNumerosa
        { categoriaFamiliaNumerosa := .general, gradoDiscapacidadAlto := true } = euros 300 :=
  by decide

/-! ### Castilla y León -/

example : castillaYLeon.importeAlquiler { gastoAlquiler := euros 2000, edad := 30 } = euros 400 :=
  by decide
example : castillaYLeon.importeAlquiler
    { gastoAlquiler := euros 4000, edad := 30, resideEnMunicipioPequeno := true } = euros 612 :=
  by decide
example : castillaYLeon.importeAlquiler { gastoAlquiler := euros 2000, edad := 40 } = 0 := by decide
example : castillaYLeon.importeNacimiento { hijosNacidos := 1, ordenDelPrimerNacido := 1 } =
    euros 1010 := by decide
example : castillaYLeon.importeNacimiento { hijosNacidos := 1, ordenDelPrimerNacido := 2 } =
    euros 1475 := by decide
example : castillaYLeon.importeNacimiento { hijosNacidos := 1, ordenDelPrimerNacido := 3 } =
    euros 2351 := by decide
example : castillaYLeon.importeGuarderia
    { gastosGuarderia := euros 1500, hijosMenoresDeCuatro := 1,
      ambosProgenitoresTrabajan := true } = euros 1320 := by decide
example : castillaYLeon.importeGuarderia
    { gastosGuarderia := euros 3000, hijosMenoresDeCuatro := 1,
      ambosProgenitoresTrabajan := true } = euros 1320 := by decide
example : castillaYLeon.importeGuarderia
    { gastosGuarderia := euros 1500, hijosMenoresDeCuatro := 1 } = 0 := by decide
example : castillaYLeon.importeGuarderia
    { gastosGuarderia := euros 1500, hijosMenoresDeTres := 1,
      ambosProgenitoresTrabajan := true } = 0 := by decide

/-- [Castilla y León] art. 5.1.b) El tope de la deducción por guardería es de 1.320 € y no se duplica
cuando trabajan los dos progenitores: el art. 5 no contiene ninguna cuantía de 2.640 €. -/
theorem castillaYLeon_guarderia_topeDeMilTrescientosVeinte :
    castillaYLeon.importeGuarderia
        { gastosGuarderia := euros 3000, hijosMenoresDeCuatro := 1,
          ambosProgenitoresTrabajan := true } = euros 1320 ∧
      castillaYLeon.importeGuarderia
        { gastosGuarderia := euros 3000, hijosMenoresDeCuatro := 1,
          ambosProgenitoresTrabajan := true } ≤ euros 1320 :=
  by decide

/-- [Castilla y León] art. 5.1 La deducción por guardería exige que los hijos tengan menos de cuatro años
y que trabajen los dos progenitores: sin actividad de ambos no hay deducción, por alto que sea el gasto. -/
theorem castillaYLeon_guarderia_exigeQueTrabajenLosDos :
    castillaYLeon.importeGuarderia
        { gastosGuarderia := euros 1500, hijosMenoresDeCuatro := 1,
          ambosProgenitoresTrabajan := true } = euros 1320 ∧
      castillaYLeon.importeGuarderia { gastosGuarderia := euros 1500, hijosMenoresDeCuatro := 1 } =
        0 :=
  by decide

/-! ### Extremadura -/

example : extremadura.importeAlquiler { gastoAlquiler := euros 5000, edad := 30 } = euros 1000 :=
  by decide
example : extremadura.importeAlquiler { gastoAlquiler := euros 3000, edad := 30 } = euros 900 :=
  by decide
example : extremadura.importeAlquiler { gastoAlquiler := euros 5000, edad := 50 } = 0 := by decide
example : extremadura.importeGuarderia
    { gastosGuarderia := euros 2000, hijosHastaCatorce := 1,
      ambosProgenitoresTrabajan := true } = euros 200 := by decide
example : extremadura.importeGuarderia
    { gastosGuarderia := euros 6000, hijosHastaCatorce := 1,
      ambosProgenitoresTrabajan := true } = euros 400 := by decide
example : extremadura.importeNacimiento { hijosNacidos := 1, ordenDelPrimerNacido := 1 } = 0 :=
  by decide

/-- [Extremadura 9.1.a)] La deducción por alquiler exige una de tres circunstancias —menos de 36
años, familia numerosa o discapacidad igual o superior al 65 por 100—: con los mismos 5.000 € de
alquiler, 30 años dan 1.000 €, 50 años ninguno y 50 años con familia numerosa 1.000 €. -/
theorem extremadura_alquiler_exigeLaCircunstanciaSubjetiva :
    extremadura.importeAlquiler { gastoAlquiler := euros 5000, edad := 30 } = euros 1000 ∧
      extremadura.importeAlquiler { gastoAlquiler := euros 5000, edad := 50 } = 0 ∧
        extremadura.importeAlquiler
            { gastoAlquiler := euros 5000, edad := 50, categoriaFamiliaNumerosa := .general } =
          euros 1000 :=
  by decide

/-- [Extremadura 9.1.f)] El límite de base imponible es el de la redacción vigente en 2025 —28.000 € en
declaración individual y 45.000 € en conjunta—, no el de 30.000 € y 55.000 € que fija la Ley 2/2026 con
efectos de 2026: con 5.000 € de alquiler y 30 años, 28.000 € individuales dan 1.000 € y 28.001 € nada, y
45.000 € conjuntos dan 1.000 € y 45.001 € nada. -/
theorem extremadura_alquiler_limiteDeBaseDe2025 :
    extremadura.importeAlquiler
        { gastoAlquiler := euros 5000, edad := 30, baseImponibleGeneral := euros 28000 } =
        euros 1000 ∧
      extremadura.importeAlquiler
          { gastoAlquiler := euros 5000, edad := 30, baseImponibleGeneral := euros 28001 } = 0 ∧
        extremadura.importeAlquiler
            { gastoAlquiler := euros 5000, edad := 30, tributacionConjunta := true,
              baseImponibleGeneral := euros 45000 } = euros 1000 ∧
          extremadura.importeAlquiler
              { gastoAlquiler := euros 5000, edad := 30, tributacionConjunta := true,
                baseImponibleGeneral := euros 45001 } = 0 :=
  by decide

/-- [Extremadura 9.1.f)] El límite individual no rige en tributación conjunta, que tiene el suyo: un
matrimonio con 40.000 € de base imponible conjunta —por encima de los 28.000 € individuales y por debajo
de los 45.000 € conjuntos— deduce el alquiler, mientras que con 55.000 € conjuntos no lo deduce porque el
límite de 2025 es de 45.000 € y no el de 2026. -/
theorem extremadura_alquiler_limiteIndividualNoRigeEnConjunta :
    extremadura.importeAlquiler
        { gastoAlquiler := euros 5000, edad := 30, tributacionConjunta := true,
          baseImponibleGeneral := euros 40000 } = euros 1000 ∧
      extremadura.importeAlquiler
          { gastoAlquiler := euros 5000, edad := 30, tributacionConjunta := true,
            baseImponibleGeneral := euros 55000 } = 0 :=
  by decide

/-- [Extremadura 9.2] El tramo del medio rural eleva el tope a 1.500 € y comparte el límite de base
imponible del apartado 1: el mismo extremeño de 30 años de un municipio de menos de 3.000 habitantes
deduce 1.500 € con 28.000 € de base y nada con 28.001 €. -/
theorem extremadura_alquiler_tramoRuralYLimiteDeBase :
    extremadura.importeAlquiler
        { gastoAlquiler := euros 5000, edad := 30, resideEnMunicipioPequeno := true,
          baseImponibleGeneral := euros 28000 } = euros 1500 ∧
      extremadura.importeAlquiler
          { gastoAlquiler := euros 5000, edad := 30, resideEnMunicipioPequeno := true,
            baseImponibleGeneral := euros 28001 } = 0 :=
  by decide

/-- [Extremadura 6.f)] La deducción por cuidado de hijos lleva el mismo límite de base imponible que la
del alquiler: 28.000 € en declaración individual y 45.000 € en conjunta, con el tope de 400 € de la
unidad familiar. -/
theorem extremadura_guarderia_limiteDeBase :
    extremadura.importeGuarderia
        { gastosGuarderia := euros 3000, hijosHastaCatorce := 1,
          ambosProgenitoresTrabajan := true, baseImponibleGeneral := euros 28000 } = euros 300 ∧
      extremadura.importeGuarderia
          { gastosGuarderia := euros 3000, hijosHastaCatorce := 1,
            ambosProgenitoresTrabajan := true, baseImponibleGeneral := euros 28001 } = 0 ∧
        extremadura.importeGuarderia
            { gastosGuarderia := euros 3000, hijosHastaCatorce := 1,
              ambosProgenitoresTrabajan := true, tributacionConjunta := true,
              baseImponibleGeneral := euros 45000 } = euros 300 ∧
          extremadura.importeGuarderia
              { gastosGuarderia := euros 3000, hijosHastaCatorce := 1,
                ambosProgenitoresTrabajan := true, tributacionConjunta := true,
                baseImponibleGeneral := euros 45001 } = 0 :=
  by decide

/-- [Extremadura 6] El tope de 400 € es por unidad familiar: dos progenitores que declaran por separado
con 3.000 € de guardería deducen 200 € cada uno —400 € entre los dos— y no 400 € cada uno. -/
theorem extremadura_guarderia_elTopeEsDeLaUnidadFamiliar :
    extremadura.importeGuarderia
        { gastosGuarderia := euros 3000, hijosHastaCatorce := 1,
          ambosProgenitoresTrabajan := true, contribuyentesConDerecho := 2 } = euros 200 ∧
      extremadura.importeGuarderia
          { gastosGuarderia := euros 3000, hijosHastaCatorce := 1,
            ambosProgenitoresTrabajan := true, contribuyentesConDerecho := 2 } +
        extremadura.importeGuarderia
          { gastosGuarderia := euros 3000, hijosHastaCatorce := 1,
            ambosProgenitoresTrabajan := true, contribuyentesConDerecho := 2 } = euros 400 ∧
        extremadura.importeGuarderia
            { gastosGuarderia := euros 3000, hijosHastaCatorce := 1,
              ambosProgenitoresTrabajan := true } = euros 300 :=
  by decide

/-- [Extremadura 6] El tope por unidad familiar no se duplica por el número de contribuyentes: cada
progenitor que declara por separado se queda en su parte de 200 € con 2.000, 3.000 o 6.000 € de
guardería. -/
theorem extremadura_guarderia_elTopeNoSeDuplica :
    extremadura.importeGuarderia
        { gastosGuarderia := euros 2000, hijosHastaCatorce := 1,
          ambosProgenitoresTrabajan := true, contribuyentesConDerecho := 2 } = euros 200 ∧
      extremadura.importeGuarderia
          { gastosGuarderia := euros 3000, hijosHastaCatorce := 1,
            ambosProgenitoresTrabajan := true, contribuyentesConDerecho := 2 } = euros 200 ∧
        extremadura.importeGuarderia
            { gastosGuarderia := euros 6000, hijosHastaCatorce := 1,
              ambosProgenitoresTrabajan := true, contribuyentesConDerecho := 2 } = euros 200 :=
  by decide

/-- [Extremadura 6] La deducción por cuidado de hijos alcanza a los hijos de catorce años o menos y
exige que trabajen los dos padres: no es una deducción de guardería limitada a los menores de tres años. -/
theorem extremadura_cuidadoDeHijos_hastaCatorceAnios :
    extremadura.importeGuarderia
        { gastosGuarderia := euros 2000, hijosHastaCatorce := 1,
          ambosProgenitoresTrabajan := true } = euros 200 ∧
      extremadura.importeGuarderia
          { gastosGuarderia := euros 2000, hijosMenoresDeTres := 1,
            ambosProgenitoresTrabajan := true } = 0 ∧
        extremadura.importeGuarderia
            { gastosGuarderia := euros 2000, hijosHastaCatorce := 1 } = 0 :=
  by decide

/-! ### Región de Murcia -/

example : murcia.importeAlquiler { gastoAlquiler := euros 2000, edad := 30 } = euros 200 := by decide
example : murcia.importeAlquiler { gastoAlquiler := euros 5000, edad := 30 } = euros 300 := by decide
example : murcia.importeNacimiento { hijosNacidos := 1, ordenDelPrimerNacido := 2 } = euros 200 :=
  by decide
example : murcia.importeNacimiento { hijosNacidos := 1, ordenDelPrimerNacido := 4 } = euros 300 :=
  by decide
example : murcia.importeGuarderia { gastosGuarderia := euros 3000, hijosMenoresDeTres := 1 } =
    euros 600 := by decide

/-- [Murcia] art. 1.Trece.3.1) La deducción por alquiler exige tener cuarenta años o menos, o ser familia
numerosa, o padecer una discapacidad igual o superior al 65 por 100: los mismos 2.000 € de alquiler dan
200 € a los 30 años y nada a los 50 sin ninguna de las otras circunstancias. -/
theorem murcia_alquiler_exigeLaCircunstanciaSubjetiva :
    murcia.importeAlquiler { gastoAlquiler := euros 2000, edad := 30 } = euros 200 ∧
      murcia.importeAlquiler { gastoAlquiler := euros 2000, edad := 50 } = 0 ∧
        murcia.importeAlquiler
            { gastoAlquiler := euros 2000, edad := 50, gradoDiscapacidadAlto := true } = euros 200 :=
  by decide

/-- [Murcia] art. 1.Trece.3.4) La deducción por alquiler exige una base imponible general inferior a
40.000 € y una base imponible del ahorro que no supere 1.800 €. -/
theorem murcia_alquiler_limitaLaBaseGeneralYLaDelAhorro :
    murcia.importeAlquiler
        { gastoAlquiler := euros 2000, edad := 30, baseImponibleGeneral := euros 39999 } =
        euros 200 ∧
      murcia.importeAlquiler
          { gastoAlquiler := euros 2000, edad := 30, baseImponibleGeneral := euros 40001 } = 0 ∧
        murcia.importeAlquiler
            { gastoAlquiler := euros 2000, edad := 30, baseImponibleAhorro := euros 1801 } = 0 :=
  by decide

/-- [Murcia] arts. 1.Nueve.2 y 1.Tres.4 Las deducciones por nacimiento y por guardería exigen que la suma
de las bases imponibles no supere 30.000 € en declaración individual: con 31.000 € no se concede ninguna
de las dos. -/
theorem murcia_nacimientoYGuarderia_limitanLaBase :
    murcia.importeNacimiento { hijosNacidos := 1, ordenDelPrimerNacido := 1 } = euros 100 ∧
      murcia.importeNacimiento
          { hijosNacidos := 1, ordenDelPrimerNacido := 1, baseImponibleGeneral := euros 31000 } = 0 ∧
        murcia.importeGuarderia
            { gastosGuarderia := euros 3000, hijosMenoresDeTres := 1,
              baseImponibleGeneral := euros 31000 } = 0 :=
  by decide

/-! ### La Rioja -/

example : laRioja.importeAlquiler { gastoAlquiler := euros 5000, edad := 30 } = euros 300 :=
  by decide
example : laRioja.importeAlquiler
    { gastoAlquiler := euros 5000, edad := 30, resideEnMunicipioPequeno := true } = euros 400 :=
  by decide
example : laRioja.importeAlquiler { gastoAlquiler := euros 5000, edad := 40 } = 0 := by decide
example : laRioja.importeNacimiento { hijosNacidos := 1, ordenDelPrimerNacido := 1 } = euros 600 :=
  by decide
example : laRioja.importeNacimiento { hijosNacidos := 1, ordenDelPrimerNacido := 3 } = euros 900 :=
  by decide
example : laRioja.importeGuarderia { gastosGuarderia := euros 2000, hijosMenoresDeTres := 1 } =
    euros 400 := by decide
example : laRioja.importeGuarderia
    { gastosGuarderia := euros 3000, hijosMenoresDeTres := 1, resideEnMunicipioPequeno := true } =
      euros 600 := by decide

/-- [La Rioja] art. 32.12, requisito 5, y art. 32.6, párrafo cuarto La deducción por alquiler y la de
guardería exigen que la base liquidable general no exceda de 18.030 € y que la del ahorro no supere
1.800 €: con 19.000 € de base general o 2.000 € de ahorro no se concede ninguna de las dos. -/
theorem laRioja_alquilerYGuarderia_limitanLasBases :
    laRioja.importeAlquiler { gastoAlquiler := euros 5000, edad := 30 } = euros 300 ∧
      laRioja.importeAlquiler
          { gastoAlquiler := euros 5000, edad := 30, baseImponibleGeneral := euros 19000 } = 0 ∧
        laRioja.importeAlquiler
            { gastoAlquiler := euros 5000, edad := 30, baseImponibleAhorro := euros 2000 } = 0 ∧
          laRioja.importeGuarderia
              { gastosGuarderia := euros 2000, hijosMenoresDeTres := 1,
                baseImponibleGeneral := euros 19000 } = 0 :=
  by decide

/-- [La Rioja] arts. 32.12 y 32.3 Los tramos de los pequeños municipios del anexo I elevan el alquiler al
20 por 100 con el tope de 400 € y la guardería al 30 por 100 con el tope de 600 €. -/
theorem laRioja_pequeniosMunicipios_tramosReforzados :
    laRioja.importeAlquiler
        { gastoAlquiler := euros 5000, edad := 30, resideEnMunicipioPequeno := true } = euros 400 ∧
      laRioja.importeGuarderia
          { gastosGuarderia := euros 3000, hijosMenoresDeTres := 1,
            resideEnMunicipioPequeno := true } = euros 600 :=
  by decide

/-! ### Totales y comparaciones entre comunidades -/

example : totalDeduccionesCCAA laRioja
    { gastoAlquiler := euros 5000, gastosGuarderia := euros 2000, edad := 30,
      hijosNacidos := 1, ordenDelPrimerNacido := 1, hijosMenoresDeTres := 1 } = euros 1300 :=
  by decide
example : totalDeduccionesCCAA castillaYLeon
    { gastoAlquiler := euros 2000, gastosGuarderia := euros 1500, edad := 30,
      hijosNacidos := 1, ordenDelPrimerNacido := 1, hijosMenoresDeCuatro := 1,
      ambosProgenitoresTrabajan := true } = euros 2730 :=
  by decide
example : totalDeduccionesCCAA aragon
    { gastoAlquiler := euros 6000, gastosGuarderia := euros 1000,
      hijosNacidos := 1, ordenDelPrimerNacido := 3, hijosMenoresDeTres := 1 } = euros 750 :=
  by decide
example : laRioja.importeDeLaClase .alquiler { gastoAlquiler := euros 5000, edad := 30 } =
    euros 300 := by decide
example : laRioja.importeDeLaClase .guarderia { gastosGuarderia := euros 2000 } = 0 := by decide
example : asturias.importeDeLaClase .familiaNumerosa
    { categoriaFamiliaNumerosa := .especial } = euros 2000 := by decide
example : parametrosDe .laRioja = some laRioja := by decide
example : parametrosDe .paisVasco = none := by decide
example : (parametrosDe .cataluna).isNone = true := by decide
example : lasDiezComunidades.length = 10 := by decide
example : cuotaTrasDeducciones (euros 1000) laRioja
    { gastoAlquiler := euros 5000, gastosGuarderia := euros 2000, edad := 30,
      hijosNacidos := 1, ordenDelPrimerNacido := 1, hijosMenoresDeTres := 1 } = 0 := by decide
example : cuotaTrasDeducciones (euros 2000) laRioja
    { gastoAlquiler := euros 5000, gastosGuarderia := euros 2000, edad := 30,
      hijosNacidos := 1, ordenDelPrimerNacido := 1, hijosMenoresDeTres := 1 } = euros 700 :=
  by decide

/-- [Ley22/2009 46.1.c)] Con el mismo alquiler de 5.000 € y 30 años, La Rioja deduce 300 € —el 10 por
100 de lo satisfecho, que su tope de 300 € deja igual— y Extremadura 1.000 €, el mínimo entre el 30 por
100 y su tope de 1.000 €. -/
theorem extremaduraDeduceMasQueLaRiojaPorElMismoAlquiler :
    laRioja.importeAlquiler { gastoAlquiler := euros 5000, edad := 30 } = euros 300 ∧
      extremadura.importeAlquiler { gastoAlquiler := euros 5000, edad := 30 } = euros 1000 :=
  by decide

/-- [Ley22/2009 46.1.c)] La deducción por guardería exige descendientes a cargo de edad muy baja —menores
de tres, de cuatro o de seis años según la comunidad, o de catorce en Extremadura—: sin descendientes,
ninguna de las diez comunidades la concede, por alto que sea el gasto. -/
theorem lasDiezComunidades_noDeducenGuarderiaSinDescendientes :
    (lasDiezComunidades.map (fun p => p.importeGuarderia { gastosGuarderia := euros 5000 })).all
      (· == 0) = true := by decide

/-! ## Propuestas para el núcleo

`LeyEspanola.FinanciacionCCAA.ComunidadAutonoma` sigue viviendo en `FinanciacionCCAA/Tipos.lean`, igual
que ya ocurría en `LeyEspanola.Territorial.IRPFAutonomico`: lo usan los tres módulos de `Territorial/` y
la propia `FinanciacionCCAA`, de modo que su sitio según la regla 7 de `AGENTS.md` es `Nucleo/`. Este
módulo mantiene la dependencia porque no duplicar la lista de comunidades es lo que permite comparar
entre módulos.

El vocabulario de la capa autonómica de deducciones —`Sujeto`, `Variante` y `CategoriaFamiliaNumerosa`—
lo comparten ya `IRPFAutonomico` en su versión mínima (`DeduccionAutonomica`) y este módulo en la suya.
Conviene unificarlo en un `Territorial/Tipos.lean` del que importen los dos, con el tope propio de la
tributación conjunta, los límites separados de base imponible total, general y del ahorro, las banderas
de colectivo y la tabla de cuantías por orden del hijo que aquí se introducen, y dejar
`DeduccionAutonomica` como el caso particular de una `Variante` con un solo tramo.
-/

end LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA
