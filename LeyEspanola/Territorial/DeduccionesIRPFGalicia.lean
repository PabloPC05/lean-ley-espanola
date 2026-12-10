import LeyEspanola.IRPF.Tipos
import LeyEspanola.Territorial.IRPFAutonomico

/-!
# IRPF de Galicia: deducciones de la cuota íntegra autonómica (art. 5 del DLeg 1/2011)

Catálogo formalizado de las principales deducciones autonómicas del IRPF de Galicia: por nacimiento o
adopción de hijos, por familias con hijos e hijas, por cuidado de hijos menores, por alquiler de
vivienda habitual, por gastos de nuevas tecnologías en los hogares, por donativos con finalidad en
investigación y desarrollo y por obras de mejora de la eficiencia energética. Cada deducción es una
función decidible sobre los datos del contribuyente y el módulo las agrega en
`totalDeduccionesGalicia`, de modo que un caso concreto se comprueba con `decide`.

Citas ([Galicia 5] abrevia el precepto):

* [Galicia 5] Decreto Legislativo 1/2011, de 28 de julio, por el que se aprueba el texto refundido de
  las disposiciones legales de la Comunidad Autónoma de Galicia en materia de tributos cedidos por el
  Estado (`BOE-A-2011-18161`), art. 5, «Deducciones en la cuota íntegra autonómica del impuesto sobre
  la renta de las personas físicas», transcrito en `fuentes/es/BOE-A-2011-18161.md` y consultado en la
  API de legislación consolidada del BOE el 9 de diciembre de 2026
  (https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2011-18161/texto/bloque/a5,
  consolidación de 4 de mayo de 2026). La redacción aplicable al ejercicio 2025 es la que el BOE consolida
  con vigencia de 1 de enero de 2025 (`BOE-A-2025-2145`, con el art. 2 de la Ley 5/2024, de 27 de
  diciembre), y los apartados Dos, Cinco y Ocho que este módulo formaliza son idénticos, letra por letra,
  a los que introdujo la Ley 12/2014, de 22 de diciembre (`BOE-A-2015-2606`), en vigor desde el 1 de
  enero de 2015; tampoco cambian en la consolidación de 2026.
* [AEAT] Agencia Tributaria, Manual práctico de Renta 2025, parte 2, «Deducciones autonómicas»,
  Comunidad Autónoma de Galicia
  (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia.html),
  consultado el 9 de diciembre de 2026, que fija el criterio administrativo sobre el alcance del
  incremento del 20 % y sobre el tope de 600 € del art. 5.Cinco.
* [ATRIGA] Axencia Tributaria de Galicia, «Deducciones» de la guía del IRPF
  (https://www.atriga.gal/es_ES/informacion-tributaria/tributos/imposto-sobre-a-renda-das-persoas-fisicas/informacion-do-tributo/guia-do-imposto-sobre-a-renda-das-persoas-fisicas/deducions),
  consultada el 9 de diciembre de 2026, que cuantifica las deducciones del art. 5.

La escala autonómica del art. 4 y los mínimos del art. 4 bis —sobre los que se calcula la cuota de la
que estas deducciones se restan— están formalizados en `LeyEspanola.Territorial.IRPFAutonomico`
(`escalaAutonomicaGalicia`, `parametrosGalicia`); este módulo formaliza solo las deducciones del
art. 5.

Formalizado:

* los tres umbrales de renta que el artículo reitera en su redacción de 2025 —22.000 €, 22.000,01 € y
  31.000 €, sin que la cifra 22.001 € aparezca en ninguna de las dos letras a) del apartado Dos— y la
  comprobación de que los dos primeros no dejan hueco (`tramosDeRenta_sinHueco`,
  `umbralVeintidosMilUnCentimo`);
* la deducción por nacimiento o adopción ([Galicia 5.Dos]) con sus cuatro cuantías —360 €, 1.200 € y
  2.400 € según el orden del hijo, y 300 € por encima de 22.000 €, con 360 € por cada hijo en el parto
  múltiple—, el incremento del 20 % por residencia en municipios de menos de 5.000 habitantes —que el
  criterio de la AEAT limita al período del nacimiento—, la extensión a los dos períodos impositivos
  siguientes con su límite de 31.000 €, la duplicación por discapacidad del hijo y el prorrateo entre
  progenitores (`deduccionNacimientoOAdopcion`);
* la deducción por dos descendientes ([Galicia 5.Tres.1]), de 250 €, que se duplica a 500 € cuando el
  contribuyente o un descendiente tiene una discapacidad del 65 % (`deduccionDosDescendientes`);
* la deducción por familia numerosa ([Galicia 5.Tres.2]), de 250 € —400 € con el título de categoría
  especial— para las familias de hasta dos hijos y de 250 € adicionales por cada hijo en el resto de
  los casos, duplicada a 500 € y 800 € con discapacidad del 65 % y prorrateada entre titulares
  (`deduccionFamiliaNumerosa`);
* la incompatibilidad entre las dos deducciones del apartado Tres ([Galicia 5.Tres.4]), que el
  agregado resuelve aplicando la mayor y no la suma (`deduccionFamiliasConHijos`,
  `familiasConHijos_noSuma`);
* la deducción por cuidado de hijos menores ([Galicia 5.Cinco]): el 30 % de lo satisfecho con el tope
  de 400 €, o de 600 € con dos o más hijos, con los requisitos de alta de los progenitores y de la
  persona empleada del hogar y el límite de renta de 22.000 € individual y 31.000 € conjunta
  (`deduccionCuidadoHijosMenores`);
* la deducción por alquiler de vivienda habitual ([Galicia 5.Siete]): el 10 % con tope de 300 €, o el
  20 % con tope de 600 € si hay dos o más hijos menores de edad, con la edad de 35 años, la fecha del
  contrato, la fianza y la base imponible como requisitos, la duplicación por discapacidad y el
  prorrateo entre titulares (`deduccionAlquilerVivienda`);
* la deducción por nuevas tecnologías en los hogares ([Galicia 5.Ocho]): el 30 % de las cuotas de alta
  y mensuales de una línea de alta velocidad, con el tope de 100 € y los requisitos de la contratación
  (`deduccionNuevasTecnologias`);
* la deducción por donativos con finalidad en I+D+i ([Galicia 5.Doce]): el 25 % del donativo hasta el
  10 % de la cuota íntegra autonómica (`deduccionDonativosIDi`);
* la deducción por obras de mejora de la eficiencia energética ([Galicia 5.Dieciocho]): el 15 % de la
  inversión con base máxima de 9.000 € y el coste de honorarios y tasas con el límite único de 150 €
  prorrateado por la titularidad (`deduccionEficienciaEnergetica`);
* el catálogo en `catalogo` y su total en `totalDeduccionesGalicia`, con los teoremas de que el total
  no omite ninguna deducción (`cadaParte_le_total`) y de que cada deducción respeta su tope
  (`cuidadoHijosMenores_le_tope`, `nuevasTecnologias_le_tope`, `alquilerVivienda_le_tope`,
  `donativosIDi_le_decimaParteDeLaCuota`, `eficienciaEnergetica_le_topes`), la invariancia de la
  deducción sin datos (`totalDeduccionesGalicia_deSolicitudVacia`) y el efecto de la duplicación por
  discapacidad sobre el tope del alquiler (`minCentimos_doble`).

Interpretación: el incremento del 20 % del art. 5.Dos no alcanza a los dos períodos impositivos
siguientes al nacimiento o adopción. El párrafo del incremento es el último del apartado 1 —el del
período del nacimiento— y se refiere a «la cuantía» de ese apartado; el apartado 2, el de la prórroga,
enumera sus propias «cuantías y límites de renta» y reproduce incluso la escala por orden del hijo de
la letra b) sin reproducir el incremento, de modo que el legislador lo excluyó a sabiendas. La AEAT lo
publica así: su manual desarrolla el incremento en el bloque del período del nacimiento y, en la tabla
de los dos períodos siguientes, solo da las cuantías de 360/1.200/2.400 € y 300 €, con 0 € por encima
de 31.000 €, sin incremento alguno. El criterio `incrementoMunicipioPequenoEnPeriodosPosteriores`
conserva las dos lecturas y vale `false` por defecto.
Caso: municipio de 4.000 habitantes, primer hijo y base menos mínimos de 20.000 €: 432 € el año del
nacimiento y 360 € en cada uno de los dos siguientes; con la lectura extensiva serían 432 € los tres
años, 144 € de más.
Fuente: [Galicia 5.Dos.1], párrafo final, y [Galicia 5.Dos.2], frente a [AEAT], «Por nacimiento o
adopción de hijos» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html),
cuya tabla «Aplicación de la deducción en los dos períodos impositivos siguientes» no recoge el
incremento.

Interpretación: las deducciones del apartado Tres son incompatibles entre sí ([Galicia 5.Tres.4]) y el
texto no dice cuál se aplica cuando el contribuyente cumple los requisitos de las dos; se aplica la
mayor, que es la que el contribuyente elegiría.
Caso: familia numerosa de tres hijos con título de categoría general (1.000 €) que además tiene dos
descendientes con derecho al mínimo por descendientes (250 €) deduce 1.000 € y no 1.250 €.
Fuente: [Galicia 5.Tres.4] («Las deducciones previstas en este apartado son incompatibles entre sí») y
[ATRIGA].

Interpretación: el título de categoría especial solo eleva la cuantía de las familias de hasta dos
hijos, porque el apartado 2.b) —el del resto de los casos— no lo menciona.
Caso: familia numerosa de categoría especial con tres hijos deduce 1.000 € (250 € más 250 € por cada
hijo) y no 1.150 € (400 € más 250 € por cada hijo).
Fuente: [Galicia 5.Tres.2.a)] frente a [Galicia 5.Tres.2.b)].

Interpretación: la duplicación de la deducción por alquiler cuando el arrendatario tiene una
discapacidad del 33 % o más se aplica sobre el importe resultante, lo que equivale a duplicar a la vez
el porcentaje y el tope (así lo demuestra `minCentimos_doble`).
Caso: alquiler de 5.000 € con dos hijos menores: 600 €, y 1.200 € con discapacidad del arrendatario;
doblar el 20 % y el tope de 600 € daría lo mismo.
Fuente: [Galicia 5.Siete], párrafo segundo («Las cuantías fijadas por esta deducción se duplicarán»).

Interpretación: el tope de 600 € del art. 5.Cinco solo computa los hijos de tres años o menos. El
párrafo primero describe a los contribuyentes que dejan «a sus hijos menores ... en escuelas infantiles
de 0-3 años» y la letra a) exige que los hijos tengan tres o menos años, de modo que los hijos que
cuentan son los que generan el derecho; la AEAT lo dice expresamente: el tope es de «600 euros si se
tienen dos o más hijos de 3 o menos años de edad» y la edad «se exige tanto para generar el derecho a
la deducción como para hacer cómputo para la deducción incrementada». El criterio
`topeCuidadoCuentaTodosLosHijos` conserva las dos lecturas y vale `false` por defecto, igual que el del
20 % del apartado Dos: las dos deducciones se leen con el mismo criterio, el que publica la AEAT.
Caso: dos hijos de 2 y 6 años con 2.000 € de escuela infantil: 400 €, porque solo el de 2 años cumple
la letra a) del art. 5.Cinco, y 600 € con el criterio contrario, que cuenta los dos;
`cuidadoHijos_topeDosLecturas` exhibe los dos importes.
Fuente: [Galicia 5.Cinco], párrafo primero y letra a), y [AEAT], «Por cuidado de hijos menores»
(https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/cuidado-hijos-menores.html).

Simplificaciones:

* Los importes van en céntimos y las operaciones porcentuales truncan al céntimo inferior, como en
  `LeyEspanola.IRPF.Tipos`.
  Caso: el 30 % de 1.001 céntimos son 300 céntimos y no 300,3.
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11, y el docstring de
  `LeyEspanola.IRPF.Tipos`.
* La base imponible y la base imponible menos los mínimos personal y familiar se reciben ya
  calculadas en `Renta`, sin recalcularlas: los arts. 48 a 61 de la LIRPF las regulan y este módulo no
  las duplica.
  Caso: una base imponible general de 25.000 € y unos mínimos de 5.555 € llegan como 25.000 € y
  19.445 €, y el límite de 22.000 € del art. 5.Siete se compara con la primera.
  Fuente: LIRPF arts. 48 a 61 (`BOE-A-2006-20764`) y [Galicia 5.Siete.d)].
* Los requisitos no cuantitativos —la fecha del contrato de arrendamiento, el depósito de la fianza,
  el alta en la Seguridad Social, el uso exclusivo de la línea, el salto de letra del certificado
  energético o la inscripción en el registro— se reciben como datos booleanos que el contribuyente
  aporta ya resueltos, sin comprobarlos.
  Caso: un contrato firmado en 2002 llega con `contratoPosteriorA2003 := false` y la deducción por
  alquiler es cero.
  Fuente: [Galicia 5.Siete.b)], [Galicia 5.Siete.c)], [Galicia 5.Cinco.b)] y [Galicia 5.Cinco.c)],
  [Galicia 5.Ocho.c)] y [Galicia 5.Dieciocho.3)] y [Galicia 5.Dieciocho.4)].
* El prorrateo entre dos o más contribuyentes con derecho a la misma deducción se modela con división
  entera entre dos, porque el texto solo regula el caso de dos titulares.
  Caso: 250 € de familia numerosa entre dos titulares son 125 € cada uno.
  Fuente: [Galicia 5.Dos.3], [Galicia 5.Tres.3], [Galicia 5.Cinco], párrafo segundo, y
  [Galicia 5.Siete], párrafo tercero.

No formalizado:

- [Galicia 5.Uno] no formalizado: la exigencia de justificación documental adecuada y suficiente es un
  requisito de prueba sin cuantía ni umbral; el módulo recibe los datos ya acreditados.
- [Galicia 5.Cuatro] no formalizado: la deducción por acogimiento (300 € por menor) exige el
  vocabulario de las modalidades de acogimiento familiar y de su incompatibilidad con la adopción, que
  este módulo no modela.
- [Galicia 5.Seis] no formalizado: la deducción del 10 % con límite de 600 € por la ayuda de terceras
  personas a mayores de 65 años con discapacidad del 65 % queda fuera del catálogo de familia,
  vivienda, tecnologías y mecenazgo que este módulo cuantifica.
- [Galicia 5.Nueve], [Galicia 5.Diez], [Galicia 5.Once] y [Galicia 5.Veintiuno] no formalizados: las
  deducciones por inversión en acciones y participaciones dependen de requisitos societarios
  —constitución o ampliación de capital, permanencia de la participación, registro de la entidad— que
  no son cuantías del contribuyente.
- [Galicia 5.Trece] no formalizado: la deducción del 5 % con límite de 280 € por instalaciones de
  climatización y agua caliente sanitaria con energías renovables es incompatible con la del apartado
  Dieciocho, que sí se formaliza ([Galicia 5.Dieciocho.5]).
- [Galicia 5.Catorce], [Galicia 5.Quince], [Galicia 5.Veinte], [Galicia 5.Veintidós] y
  [Galicia 5.Veintitrés] no formalizados: las deducciones por rehabilitación en centros históricos,
  inversión en empresas agrarias, aldeas modelo y viviendas vacías dependen de requisitos urbanísticos
  y registrales y de bases que se fijan con valores catastrales y de referencia.
- [Galicia 5.Dieciséis] no formalizado: la deducción por las subvenciones y ayudas de los incendios
  forestales de 2025 se cuantifica aplicando «los tipos medios de gravamen» al importe de la
  subvención integrada en la base liquidable, sin un porcentaje ni un tope propios, de modo que su
  importe depende de la escala y de la base del contribuyente y no de una cuantía del artículo. El
  apartado está vigente y es aplicable al ejercicio 2025: el art. 2.Dos de la Ley 5/2024, de 27 de
  diciembre, lo suprimió con efectos desde el 1 de enero de 2025, y el art. 2.Uno de la Ley 5/2025, de
  23 de diciembre (`BOE-A-2026-3385`), lo volvió a añadir con la subvención del Decreto 76/2025 y su
  disposición final tercera.2.a) le da efectos desde el 1 de enero de 2025 —el texto consolidado del
  BOE lo advierte en nota al pie del artículo—, de manera que la declaración de 2025 lo incluye. El
  manual de la AEAT de Renta 2025 le dedica página
  (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/subvenciones-ayudas-obtenidas-x-danos-forestales.html).
- [Galicia 5.Diecisiete] no formalizado: el apartado está suprimido por el art. 2.Dos de la Ley
  5/2024, de 27 de diciembre, y el texto consolidado sigue sin darle contenido.
- [Galicia 5.Diecinueve], [Galicia 5.Veinticuatro], [Galicia 5.Veinticinco] y [Galicia 5.Veintiséis]
  no formalizados: las deducciones por ayudas a deportistas de alto nivel, por ayudas a personas con
  ELA, por libros de texto y material escolar y por la talidomida dependen del importe de la ayuda o
  subvención recibida y de su integración en la base imponible.
-/

namespace LeyEspanola.Territorial.DeduccionesIRPFGalicia

open LeyEspanola.IRPF
open LeyEspanola.Territorial.IRPFAutonomico (eurosConCentimos minCentimos_le_derecha)

/-! ## Criterios interpretativos

Las tres bifurcaciones del art. 5 que el texto no resuelve. -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [Galicia 5.Dos.1], párrafo final, y [Galicia 5.Dos.2]: ¿el incremento del 20 % por residir en un
  municipio de menos de 5.000 habitantes alcanza a la deducción de los dos períodos impositivos
  siguientes al nacimiento o adopción? `false` = solo el período del nacimiento (lectura adoptada por
  defecto: el párrafo del incremento es el último del apartado 1 y se refiere a «la cuantía» de ese
  apartado, mientras que el apartado 2 fija sus propias cuantías sin reproducirlo; así lo publica la
  AEAT); `true` = también los dos siguientes, porque el apartado 2 extiende «la deducción» del
  apartado 1 con todos sus elementos.
  Caso: municipio de 4.000 habitantes, primer hijo y base menos mínimos de 20.000 €: con `false` se
  deducen 432 € el año del nacimiento y 360 € cada uno de los dos siguientes; con `true`, 432 € los
  tres.
  Fuente: [Galicia 5.Dos.1], párrafo final, [Galicia 5.Dos.2] y [AEAT], «Por nacimiento o adopción de
  hijos»
  (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html),
  cuya tabla de los dos períodos siguientes no recoge el incremento. -/
  incrementoMunicipioPequenoEnPeriodosPosteriores : Bool := false
  /-- [Galicia 5.Tres.2.b)]: para las familias numerosas de más de dos hijos, ¿la deducción es 250 €
  adicionales por cada hijo sobre los 250 € de la letra a) o 250 € por cada hijo sin cuantía inicial?
  `true` = 250 € más 250 € por cada hijo (lectura adoptada por defecto y la de la Axencia Tributaria
  de Galicia: tres hijos, 1.000 €); `false` = 250 € por cada hijo (tres hijos, 750 €).
  Caso: familia numerosa de tres hijos: 1.000 € con `true` y 750 € con `false`.
  Fuente: [Galicia 5.Tres.2.b)] y [ATRIGA] («Familias con más de dos hijos, 250 euros adicionales por
  cada descendiente»). -/
  familiaNumerosaRestoSumaCuantiaInicial : Bool := true
  /-- [Galicia 5.Cinco]: ¿el tope de 600 € exige dos o más hijos de tres años o menos —los que la
  letra a) exige para tener derecho a la deducción— o basta con que el contribuyente tenga dos o más
  hijos? `false` = cuenta solo los de tres años o menos (lectura adoptada por defecto, que es la de la
  AEAT: el tope es de «600 euros si se tienen dos o más hijos de 3 o menos años de edad», con la edad
  exigida «tanto para generar el derecho a la deducción como para hacer cómputo para la deducción
  incrementada»); `true` = cuenta todos los hijos, que es la lectura literal de «600 euros si tienen
  dos o más hijos».
  Caso: hijos de 2 y 6 años con 2.000 € de escuela infantil: 400 € con `false` y 600 € con `true`.
  Fuente: [Galicia 5.Cinco], párrafo primero y letra a), y [AEAT], «Por cuidado de hijos menores»
  (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/cuidado-hijos-menores.html). -/
  topeCuidadoCuentaTodosLosHijos : Bool := false
  deriving Repr, DecidableEq

/-! ## Los umbrales de renta del artículo -/

/-- [Galicia 5.Dos.1.b)], [Galicia 5.Cinco.d)] y [Galicia 5.Siete.d)] Límite de 22.000 € de la base
imponible total menos los mínimos personal y familiar (y de la base imponible en el alquiler). -/
def limiteVeintidosMil : Centimos := euros 22000

/-- [Galicia 5.Dos.1.a)] y [Galicia 5.Dos.2.a)] El tramo siguiente del art. 5.Dos empieza en
22.000,01 €, un céntimo por encima del límite anterior. Las dos letras dicen literalmente lo mismo en
la redacción vigente en 2025: la 1.a) exige que la base imponible total menos los mínimos «sea mayor o
igual de 22.000,01 euros» y la 2.a) que «esté comprendida entre 22.000,01 y 31.000 euros»; ninguna de
las dos habla de 22.001 €, y la AEAT transcribe en su manual la misma frontera («mayor o igual a
22.000,01 euros» frente a «menor o igual a 22.000 euros»), sin hueco: al expresarse los importes en
céntimos, 22.000 € y 22.000,01 € son cantidades contiguas y no existe renta intermedia.
Fuente: `fuentes/es/BOE-A-2011-18161.md`, art. 5.Dos.1.a) y 5.Dos.2.a), y
https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2011-18161/texto/bloque/a5
(versión de 1 de enero de 2025, `BOE-A-2025-2145`), con [AEAT], «Por nacimiento o adopción de hijos»
(https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html). -/
def umbralVeintidosMilUnCentimo : Centimos := eurosConCentimos 22000 1

/-- [Galicia 5.Dos.2.a)] y [Galicia 5.Cinco.d)] Límite superior de 31.000 €, que es el de la
deducción por nacimiento en los dos períodos siguientes y el de la base menos los mínimos en
tributación conjunta. -/
def limiteTreintaYUnMil : Centimos := euros 31000

/-- Los 22.000,01 € del art. 5.Dos.1.a) son exactamente un céntimo más que los 22.000 € del
art. 5.Dos.1.b). -/
theorem umbralVeintidosMilUnCentimo_eq : umbralVeintidosMilUnCentimo = limiteVeintidosMil + 1 := by
  decide

/-- El límite de 22.000 € es inferior al de 31.000 €. -/
theorem limiteVeintidosMil_lt_treintaYUnMil :
    limiteVeintidosMil < limiteTreintaYUnMil := by
  decide

/-- [Galicia 5.Dos.1] Los dos tramos de renta de la deducción por nacimiento no dejan hueco: cualquier
base imponible menos los mínimos o no pasa de 22.000 € —y la deducción es de 360 € o más— o alcanza
los 22.000,01 € —y la deducción es de 300 € o de 360 € por parto múltiple—. -/
theorem tramosDeRenta_sinHueco (renta : Centimos) :
    renta ≤ limiteVeintidosMil ∨ umbralVeintidosMilUnCentimo ≤ renta := by
  by_cases h : renta ≤ limiteVeintidosMil
  · exact Or.inl h
  · right
    rw [umbralVeintidosMilUnCentimo_eq]
    exact Nat.succ_le_of_lt (Nat.lt_of_not_ge h)

/-! ## Contexto de renta -/

/-- Datos de renta del contribuyente que el artículo usa como requisito cuantitativo de varias
deducciones. -/
structure Renta where
  /-- Base imponible total menos los mínimos personal y familiar a efectos del IRPF
  ([Galicia 5.Dos.1], [Galicia 5.Cinco.d)]). -/
  baseMenosMinimos : Centimos := 0
  /-- Base imponible del período antes de la aplicación de las reducciones por mínimo personal o
  familiar ([Galicia 5.Siete.d)]). -/
  baseImponible : Centimos := 0
  /-- Declaración conjunta, que eleva de 22.000 € a 31.000 € el límite de renta del art. 5.Cinco.d)
  y el del art. 5.Seis.a). -/
  conjunta : Bool := false
  deriving Repr, DecidableEq

/-! ## Deducción por nacimiento o adopción de hijos (art. 5.Dos) -/

/-- Datos del art. 5.Dos por un hijo nacido o adoptado en el período impositivo. -/
structure NacimientoOAdopcion where
  /-- Orden del hijo en la familia: 1 el primero, 2 el segundo, 3 o más el tercero y siguientes
  ([Galicia 5.Dos.1.b)]). -/
  orden : Nat := 1
  /-- El hijo nace en un parto múltiple ([Galicia 5.Dos.1.a)]). -/
  partoMultiple : Bool := false
  /-- La deducción corresponde a uno de los dos períodos impositivos siguientes al nacimiento o
  adopción ([Galicia 5.Dos.2]). -/
  periodoPosterior : Bool := false
  /-- El hijo tiene reconocido un grado de discapacidad igual o superior al 33 %
  ([Galicia 5.Dos.4]). -/
  discapacidad33 : Bool := false
  /-- El contribuyente reside en un municipio de menos de 5.000 habitantes o en uno resultante de un
  procedimiento de fusión o incorporación ([Galicia 5.Dos.1], párrafo final). -/
  municipioPequeno : Bool := false
  /-- El hijo convive con ambos progenitores, de modo que cada uno practica la mitad
  ([Galicia 5.Dos.3]). -/
  ambosProgenitores : Bool := false
  deriving Repr, DecidableEq

/-- [Galicia 5.Dos.1] y [Galicia 5.Dos.2] Cuantía por hijo nacido o adoptado, antes del incremento del
20 % por municipio pequeño, de la duplicación por discapacidad y del prorrateo entre progenitores.

| Base imponible menos mínimos | Período del nacimiento | Los dos períodos siguientes |
| --- | --- | --- |
| Hasta 22.000 € | 360 €, 1.200 € el segundo hijo y 2.400 € el tercero y siguientes | lo mismo |
| De 22.000,01 € a 31.000 € | 300 €, o 360 € por cada hijo si el parto es múltiple | 300 € |
| Más de 31.000 € | 300 €, o 360 € por cada hijo si el parto es múltiple | 0 € |

La escalada por orden del hijo de la letra b) solo alcanza al tramo de hasta 22.000 €, y la extensión
del apartado 2 no pasa de 31.000 €. -/
def cuantiaNacimiento (n : NacimientoOAdopcion) (renta : Centimos) : Centimos :=
  if renta ≤ limiteVeintidosMil then
    match n.orden with
    | 1 => euros 360
    | 2 => euros 1200
    | _ => euros 2400
  else if n.periodoPosterior then
    if renta ≤ limiteTreintaYUnMil then euros 300 else 0
  else if n.partoMultiple then euros 360
  else euros 300

/-- [Galicia 5.Dos.1], párrafo final: cuantía con el incremento del 20 % por residencia en un municipio
de menos de 5.000 habitantes, antes de la duplicación por discapacidad y del prorrateo entre
progenitores. El criterio `incrementoMunicipioPequenoEnPeriodosPosteriores` decide si el incremento
alcanza a los dos períodos siguientes al nacimiento. -/
def cuantiaConIncremento (n : NacimientoOAdopcion) (r : Renta) (c : Criterios := {}) : Centimos :=
  if n.municipioPequeno &&
      (!n.periodoPosterior || c.incrementoMunicipioPequenoEnPeriodosPosteriores) then
    aplicarPB (cuantiaNacimiento n r.baseMenosMinimos) 12000
  else cuantiaNacimiento n r.baseMenosMinimos

/-- [Galicia 5.Dos] Deducción por cada hijo nacido o adoptado: la cuantía del apartado 1 o 2, con el
incremento del 20 % por municipio pequeño, duplicada si el hijo tiene una discapacidad del 33 % o más
([Galicia 5.Dos.4]) y practicada por partes iguales si convive con ambos progenitores
([Galicia 5.Dos.3]). -/
def deduccionNacimientoOAdopcion (n : NacimientoOAdopcion) (r : Renta)
    (c : Criterios := {}) : Centimos :=
  if n.ambosProgenitores then
    (if n.discapacidad33 then 2 * cuantiaConIncremento n r c else cuantiaConIncremento n r c) / 2
  else if n.discapacidad33 then 2 * cuantiaConIncremento n r c else cuantiaConIncremento n r c

/-- [Galicia 5.Dos.2] Por encima de 31.000 € de base imponible menos los mínimos la cuantía por
nacimiento o adopción es cero, tanto en el período del nacimiento como en los dos siguientes. -/
theorem cuantiaNacimiento_cero_sobreElLimite (n : NacimientoOAdopcion) (renta : Centimos)
    (hPeriodo : n.periodoPosterior = true) (hRenta : limiteTreintaYUnMil < renta) :
    cuantiaNacimiento n renta = 0 := by
  have h22 : ¬ renta ≤ limiteVeintidosMil :=
    Nat.not_le.mpr (Nat.lt_trans limiteVeintidosMil_lt_treintaYUnMil hRenta)
  have h31 : ¬ renta ≤ limiteTreintaYUnMil := Nat.not_le.mpr hRenta
  unfold cuantiaNacimiento
  simp [h22, h31, hPeriodo]

/-- [Galicia 5.Dos.2] Por encima de 31.000 € de base imponible menos los mínimos no hay deducción en
los dos períodos impositivos siguientes al nacimiento o adopción. -/
theorem nacimiento_periodoPosterior_sobreElLimite (n : NacimientoOAdopcion) (r : Renta)
    (c : Criterios) (hPeriodo : n.periodoPosterior = true)
    (hRenta : limiteTreintaYUnMil < r.baseMenosMinimos) :
    deduccionNacimientoOAdopcion n r c = 0 := by
  have hCuantia : cuantiaNacimiento n r.baseMenosMinimos = 0 :=
    cuantiaNacimiento_cero_sobreElLimite n r.baseMenosMinimos hPeriodo hRenta
  unfold deduccionNacimientoOAdopcion
  simp [cuantiaConIncremento, hCuantia, aplicarPB_base_cero]

/-! ## Deducciones para familias con hijos e hijas (art. 5.Tres) -/

/-- Datos del art. 5.Tres.1: dos descendientes que generan el derecho al mínimo por descendientes. -/
structure DosDescendientes where
  /-- El contribuyente tiene dos descendientes con derecho al mínimo por descendientes
  ([Galicia 5.Tres.1]). -/
  tieneDosDescendientes : Bool := true
  /-- El contribuyente o alguno de esos descendientes tiene un grado de discapacidad del 65 % o más
  ([Galicia 5.Tres.1]). -/
  discapacidad65 : Bool := false
  deriving Repr, DecidableEq

/-- [Galicia 5.Tres.1] Deducción de 250 € por dos descendientes con derecho al mínimo por
descendientes, que se duplica a 500 € si el contribuyente o alguno de ellos tiene una discapacidad del
65 % o más. -/
def deduccionDosDescendientes (d : DosDescendientes) : Centimos :=
  if d.tieneDosDescendientes then (if d.discapacidad65 then euros 500 else euros 250) else 0

/-- Datos del art. 5.Tres.2: título de familia numerosa. -/
structure FamiliaNumerosa where
  /-- Número de hijos que dan derecho a la deducción. -/
  hijos : Nat := 0
  /-- El título de familia numerosa es de categoría especial ([Galicia 5.Tres.2.a)]). -/
  categoriaEspecial : Bool := false
  /-- El contribuyente o alguno de los descendientes que dan derecho a la deducción tiene un grado de
  discapacidad del 65 % o más ([Galicia 5.Tres.2]). -/
  discapacidad65 : Bool := false
  /-- Más de un contribuyente tiene derecho a la deducción respecto de los mismos descendientes, de
  modo que el importe se prorratea ([Galicia 5.Tres.3]). -/
  variosTitulares : Bool := false
  deriving Repr, DecidableEq

/-- [Galicia 5.Tres.2] Cuantía por familia numerosa antes de la duplicación por discapacidad y del
prorrateo: 250 € para las familias de hasta dos hijos —400 € si el título es de categoría especial— y,
en el resto de los casos, 250 € adicionales por cada hijo sobre la cuantía de la letra a) o 250 € por
cada hijo, según el criterio `familiaNumerosaRestoSumaCuantiaInicial`. -/
def cuantiaFamiliaNumerosa (f : FamiliaNumerosa) (c : Criterios := {}) : Centimos :=
  if f.hijos ≤ 2 then (if f.categoriaEspecial then euros 400 else euros 250)
  else if c.familiaNumerosaRestoSumaCuantiaInicial then euros 250 + euros 250 * f.hijos
  else euros 250 * f.hijos

/-- [Galicia 5.Tres.2] Deducción por familia numerosa: la cuantía de la letra a) o de la letra b),
duplicada a 500 € y 800 € si el contribuyente o un descendiente tiene una discapacidad del 65 % o más,
y prorrateada por partes iguales entre los titulares. -/
def deduccionFamiliaNumerosa (f : FamiliaNumerosa) (c : Criterios := {}) : Centimos :=
  if f.variosTitulares then
    (if f.discapacidad65 then 2 * cuantiaFamiliaNumerosa f c else cuantiaFamiliaNumerosa f c) / 2
  else if f.discapacidad65 then 2 * cuantiaFamiliaNumerosa f c else cuantiaFamiliaNumerosa f c

/-- [Galicia 5.Tres.2] La duplicación por discapacidad del 65 % lleva la cuantía de 250 € a 500 € y la
del título de categoría especial de 400 € a 800 €. -/
theorem familiaNumerosa_discapacidad_duplica_lasCuantias :
    deduccionFamiliaNumerosa { hijos := 2, discapacidad65 := true } = euros 500
      ∧ deduccionFamiliaNumerosa { hijos := 2, categoriaEspecial := true, discapacidad65 := true }
          = euros 800 := by
  decide

/-! ## Deducción por cuidado de hijos menores (art. 5.Cinco) -/

/-- Datos del art. 5.Cinco: gastos de persona empleada del hogar o de escuela infantil de 0 a 3 años. -/
structure CuidadoHijosMenores where
  /-- Cantidades satisfechas en el período a la persona empleada del hogar o a la escuela infantil. -/
  gasto : Centimos := 0
  /-- Número de hijos de tres años o menos que dan derecho a la deducción ([Galicia 5.Cinco.a)]), que
  es también el que fija el tope mientras no se active `topeCuidadoCuentaTodosLosHijos`. -/
  hijos : Nat := 0
  /-- Número de hijos del contribuyente en la fecha de devengo, que solo cuenta para el tope cuando el
  criterio `topeCuidadoCuentaTodosLosHijos` lo activa ([Galicia 5.Cinco]). -/
  hijosDelContribuyente : Nat := 0
  /-- Ambos progenitores realizan una actividad por cuenta propia o ajena y están de alta
  ([Galicia 5.Cinco.b)]). -/
  ambosProgenitoresDeAlta : Bool := true
  /-- La persona empleada del hogar está de alta en la Seguridad Social ([Galicia 5.Cinco.c)]); es
  irrelevante —y se recibe como `true`— cuando el gasto es de escuela infantil. -/
  empleadaDeAlta : Bool := true
  /-- Más de un contribuyente tiene derecho a la deducción respecto de los mismos descendientes
  ([Galicia 5.Cinco], párrafo segundo). -/
  variosTitulares : Bool := false
  deriving Repr, DecidableEq

/-- [Galicia 5.Cinco] Requisitos que el módulo comprueba: alta de ambos progenitores, alta de la
persona empleada del hogar, al menos un hijo de tres años o menos y base imponible menos los mínimos
que no exceda de 22.000 € en tributación individual o de 31.000 € en conjunta. -/
def cumpleRequisitosCuidado (d : CuidadoHijosMenores) (r : Renta) : Prop :=
  d.ambosProgenitoresDeAlta = true ∧ d.empleadaDeAlta = true ∧ 1 ≤ d.hijos ∧
    r.baseMenosMinimos ≤ (if r.conjunta then limiteTreintaYUnMil else limiteVeintidosMil)

instance (d : CuidadoHijosMenores) (r : Renta) : Decidable (cumpleRequisitosCuidado d r) := by
  unfold cumpleRequisitosCuidado
  infer_instance

/-- [Galicia 5.Cinco] Hijos que fijan el tope de la deducción por cuidado de hijos menores: los de
tres años o menos, que son los que dan derecho a ella, o todos los del contribuyente bajo el criterio
`topeCuidadoCuentaTodosLosHijos`. -/
def hijosParaElTope (d : CuidadoHijosMenores) (c : Criterios := {}) : Nat :=
  if c.topeCuidadoCuentaTodosLosHijos then d.hijosDelContribuyente else d.hijos

/-- [Galicia 5.Cinco] Tope de la deducción por cuidado de hijos menores: 400 €, o 600 € con dos o más
hijos. -/
def topeCuidadoHijos (d : CuidadoHijosMenores) (c : Criterios := {}) : Centimos :=
  if 2 ≤ hijosParaElTope d c then euros 600 else euros 400

/-- [Galicia 5.Cinco] El tope de la deducción por cuidado de hijos menores nunca pasa de 600 €. -/
theorem topeCuidadoHijos_le_seiscientos (d : CuidadoHijosMenores) (c : Criterios) :
    topeCuidadoHijos d c ≤ euros 600 := by
  unfold topeCuidadoHijos
  split <;> decide

/-- [Galicia 5.Cinco] Deducción por cuidado de hijos menores: el 30 % de las cantidades satisfechas,
con el tope de 400 € —600 € con dos o más hijos—, prorrateada entre los contribuyentes con derecho a
ella y sin aplicación si falta alguno de los requisitos. -/
def deduccionCuidadoHijosMenores (d : CuidadoHijosMenores) (r : Renta)
    (c : Criterios := {}) : Centimos :=
  if cumpleRequisitosCuidado d r then
    if d.variosTitulares then
      minCentimos (aplicarPB d.gasto 3000) (topeCuidadoHijos d c) / 2
    else minCentimos (aplicarPB d.gasto 3000) (topeCuidadoHijos d c)
  else 0

/-- [Galicia 5.Cinco] La deducción por cuidado de hijos menores nunca supera el tope de 600 €. -/
theorem cuidadoHijosMenores_le_tope (d : CuidadoHijosMenores) (r : Renta) (c : Criterios) :
    deduccionCuidadoHijosMenores d r c ≤ euros 600 := by
  unfold deduccionCuidadoHijosMenores
  split
  · split
    · exact Nat.le_trans (Nat.div_le_self _ 2)
        (Nat.le_trans (minCentimos_le_derecha _ _) (topeCuidadoHijos_le_seiscientos d c))
    · exact Nat.le_trans (minCentimos_le_derecha _ _) (topeCuidadoHijos_le_seiscientos d c)
  · decide

/-- [Galicia 5.Cinco.d)] Sin derecho a la deducción —renta por encima del límite, hijos mayores de
tres años o progenitores sin alta— la deducción por cuidado de hijos menores es cero. -/
theorem cuidadoHijosMenores_sinRequisitos (d : CuidadoHijosMenores) (r : Renta) (c : Criterios)
    (h : ¬ cumpleRequisitosCuidado d r) : deduccionCuidadoHijosMenores d r c = 0 := by
  unfold deduccionCuidadoHijosMenores
  simp [h]

/-- [Galicia 5.Cinco] Las dos lecturas del tope: con hijos de 2 y 6 años y 2.000 € de escuela
infantil, contar todos los hijos del contribuyente da 600 € y contar solo los de tres años o menos
—el único que cumple la letra a)— da 400 €. -/
theorem cuidadoHijos_topeDosLecturas :
    deduccionCuidadoHijosMenores
          { gasto := euros 2000, hijos := 1, hijosDelContribuyente := 2 } {}
          { topeCuidadoCuentaTodosLosHijos := true } = euros 600
      ∧ deduccionCuidadoHijosMenores
          { gasto := euros 2000, hijos := 1, hijosDelContribuyente := 2 } {} = euros 400 := by
  decide

/-! ## Deducción por alquiler de vivienda habitual (art. 5.Siete) -/

/-- Datos del art. 5.Siete: alquiler de la vivienda habitual satisfecho en el período impositivo. -/
structure AlquilerVivienda where
  /-- Cantidades satisfechas en concepto de alquiler de la vivienda habitual. -/
  alquiler : Centimos := 0
  /-- El contribuyente tiene dos o más hijos menores de edad ([Galicia 5.Siete]). -/
  dosOMasHijosMenores : Bool := false
  /-- El contribuyente tiene 35 años o menos en la fecha de devengo ([Galicia 5.Siete.a)]). -/
  edadHasta35 : Bool := true
  /-- El contrato de arrendamiento es posterior al 1 de enero de 2003 ([Galicia 5.Siete.b)]). -/
  contratoPosteriorA2003 : Bool := true
  /-- Se constituyó el depósito de la fianza o se denunció su falta ante el Instituto Gallego de la
  Vivienda y Suelo ([Galicia 5.Siete.c)]). -/
  fianzaDepositada : Bool := true
  /-- El arrendatario tiene reconocido un grado de discapacidad igual o superior al 33 %
  ([Galicia 5.Siete], párrafo segundo). -/
  discapacidad33 : Bool := false
  /-- Dos contribuyentes tienen derecho a la deducción por el mismo contrato, de modo que el importe se
  prorratea ([Galicia 5.Siete], párrafo tercero). -/
  dosTitulares : Bool := false
  deriving Repr, DecidableEq

/-- [Galicia 5.Siete] Requisitos que el módulo comprueba: edad de 35 años o menos, contrato posterior
al 1 de enero de 2003, fianza depositada y base imponible del período que no supere 22.000 €. -/
def cumpleRequisitosAlquiler (a : AlquilerVivienda) (r : Renta) : Prop :=
  a.edadHasta35 = true ∧ a.contratoPosteriorA2003 = true ∧ a.fianzaDepositada = true ∧
    r.baseImponible ≤ limiteVeintidosMil

instance (a : AlquilerVivienda) (r : Renta) : Decidable (cumpleRequisitosAlquiler a r) := by
  unfold cumpleRequisitosAlquiler
  infer_instance

/-- [Galicia 5.Siete] Porcentaje de deducción sobre el alquiler satisfecho: el 10 %, o el 20 % si el
contribuyente tiene dos o más hijos menores de edad. -/
def porcentajeAlquiler (a : AlquilerVivienda) : PuntosBasicos :=
  if a.dosOMasHijosMenores then 2000 else 1000

/-- [Galicia 5.Siete] Tope por contrato de arrendamiento: 300 €, o 600 € con dos o más hijos menores de
edad. -/
def topeAlquiler (a : AlquilerVivienda) : Centimos :=
  if a.dosOMasHijosMenores then euros 600 else euros 300

/-- [Galicia 5.Siete] Importe antes de la duplicación por discapacidad y del prorrateo: el porcentaje
del alquiler satisfecho sin rebasar el tope por contrato. -/
def importeBaseAlquiler (a : AlquilerVivienda) : Centimos :=
  minCentimos (aplicarPB a.alquiler (porcentajeAlquiler a)) (topeAlquiler a)

/-- [Galicia 5.Siete] Deducción por alquiler de vivienda habitual: el 10 % con tope de 300 €, o el 20 %
con tope de 600 € con dos o más hijos menores, duplicada si el arrendatario tiene una discapacidad del
33 % o más y prorrateada cuando dos contribuyentes tienen derecho por el mismo contrato. -/
def deduccionAlquilerVivienda (a : AlquilerVivienda) (r : Renta) : Centimos :=
  if cumpleRequisitosAlquiler a r then
    if a.dosTitulares then
      (if a.discapacidad33 then 2 * importeBaseAlquiler a else importeBaseAlquiler a) / 2
    else if a.discapacidad33 then 2 * importeBaseAlquiler a else importeBaseAlquiler a
  else 0

/-- [Galicia 5.Siete] El tope de la deducción por alquiler nunca pasa de 600 € antes de la duplicación
por discapacidad. -/
theorem importeBaseAlquiler_le_tope (a : AlquilerVivienda) : importeBaseAlquiler a ≤ euros 600 := by
  unfold importeBaseAlquiler topeAlquiler
  split
  · exact minCentimos_le_derecha _ _
  · exact Nat.le_trans (minCentimos_le_derecha _ _) (by decide)

/-- [Galicia 5.Siete] La deducción por alquiler no supera el doble del tope de 600 €, que es el límite
del que resulta la duplicación por discapacidad. -/
theorem alquilerVivienda_le_tope (a : AlquilerVivienda) (r : Renta) :
    deduccionAlquilerVivienda a r ≤ 2 * euros 600 := by
  have hBase : importeBaseAlquiler a ≤ euros 600 := importeBaseAlquiler_le_tope a
  have hDoble : 2 * importeBaseAlquiler a ≤ 2 * euros 600 := Nat.mul_le_mul_left 2 hBase
  have hSimple : importeBaseAlquiler a ≤ 2 * euros 600 := Nat.le_trans hBase (by decide)
  unfold deduccionAlquilerVivienda
  split
  · split
    · exact Nat.le_trans (Nat.div_le_self _ 2) (by
        split
        · exact hDoble
        · exact hSimple)
    · split
      · exact hDoble
      · exact hSimple
  · exact Nat.zero_le _

/-- [Galicia 5.Siete.a)] Sin los 35 años de edad no hay deducción por alquiler de vivienda habitual,
por alta que sea la renta del contribuyente. -/
theorem alquilerVivienda_sinLaEdad (a : AlquilerVivienda) (r : Renta) (h : a.edadHasta35 = false) :
    deduccionAlquilerVivienda a r = 0 := by
  have hReq : ¬ cumpleRequisitosAlquiler a r := by
    unfold cumpleRequisitosAlquiler
    simp [h]
  unfold deduccionAlquilerVivienda
  simp [hReq]

/-- [Galicia 5.Siete] Duplicar un importe con un tope es duplicar a la vez el tope: la duplicación por
discapacidad del art. 5.Siete puede modelarse sobre el importe resultante o sobre el porcentaje y el
tope, y las dos lecturas coinciden. -/
theorem minCentimos_doble (importe tope : Centimos) :
    2 * minCentimos importe tope = minCentimos (2 * importe) (2 * tope) := by
  unfold minCentimos
  by_cases h : importe ≤ tope
  · have h2 : 2 * importe ≤ 2 * tope := Nat.mul_le_mul_left 2 h
    simp [h, h2]
  · have h2 : ¬ 2 * importe ≤ 2 * tope := by
      intro hc
      exact h (Nat.le_of_mul_le_mul_left hc (by decide : 0 < 2))
    simp [h, h2]

/-! ## Deducción por nuevas tecnologías en los hogares (art. 5.Ocho) -/

/-- Datos del art. 5.Ocho: contratación de una línea de alta velocidad para el hogar. -/
structure NuevasTecnologias where
  /-- Cuota de alta y cuotas mensuales satisfechas en el ejercicio. -/
  gasto : Centimos := 0
  /-- El contrato de conexión se suscribe en este ejercicio ([Galicia 5.Ocho.a)]). -/
  contratoEnElEjercicio : Bool := true
  /-- La línea se destina al uso exclusivo del hogar y no está vinculada a una actividad económica
  ([Galicia 5.Ocho.b)]). -/
  usoExclusivoDelHogar : Bool := true
  /-- Las dos prohibiciones de la letra [Galicia 5.Ocho.c)] en un solo dato: la contratación no es un
  simple cambio de compañía prestadora del servicio con el contrato anterior en otro ejercicio y el
  contribuyente no mantiene otras líneas contratadas en ejercicios anteriores. -/
  sinOtrasLineas : Bool := true
  deriving Repr, DecidableEq

/-- [Galicia 5.Ocho.a)] a [Galicia 5.Ocho.c)] Requisitos que el módulo comprueba de la deducción por
nuevas tecnologías: contrato suscrito en el ejercicio, uso exclusivo del hogar y ausencia de cambio de
compañía o de otras líneas anteriores. -/
def cumpleRequisitosTecnologias (t : NuevasTecnologias) : Prop :=
  t.contratoEnElEjercicio = true ∧ t.usoExclusivoDelHogar = true ∧ t.sinOtrasLineas = true

instance (t : NuevasTecnologias) : Decidable (cumpleRequisitosTecnologias t) := by
  unfold cumpleRequisitosTecnologias
  infer_instance

/-- [Galicia 5.Ocho] y [Galicia 5.Ocho.d)] Deducción del 30 % de las cantidades satisfechas por la
conexión a una línea de alta velocidad, con el límite máximo de 100 € respecto de todas las cantidades
del ejercicio, ya correspondan a un solo contrato de conexión o a varios que se mantengan
simultáneamente. -/
def deduccionNuevasTecnologias (t : NuevasTecnologias) : Centimos :=
  if cumpleRequisitosTecnologias t then minCentimos (aplicarPB t.gasto 3000) (euros 100) else 0

/-- [Galicia 5.Ocho] La deducción por nuevas tecnologías no supera el tope de 100 €. -/
theorem nuevasTecnologias_le_tope (t : NuevasTecnologias) :
    deduccionNuevasTecnologias t ≤ euros 100 := by
  unfold deduccionNuevasTecnologias
  split
  · exact minCentimos_le_derecha _ _
  · decide

/-! ## Deducción por donativos con finalidad en I+D+i (art. 5.Doce) -/

/-- [Galicia 5.Doce.1] Deducción del 25 % de los donativos monetarios a centros de investigación
adscritos a universidades gallegas o promovidos por la Comunidad y a entidades sin ánimo de lucro
acogidas a la Ley 49/2002 que sean organismos de investigación, hasta el límite del 10 % de la cuota
íntegra autonómica. -/
def deduccionDonativosIDi (donativo cuotaIntegraAutonomica : Centimos) : Centimos :=
  minCentimos (aplicarPB donativo 2500) (aplicarPB cuotaIntegraAutonomica 1000)

/-- [Galicia 5.Doce.1] La deducción por donativos para I+D+i nunca pasa del 10 % de la cuota íntegra
autonómica. -/
theorem donativosIDi_le_decimaParteDeLaCuota (donativo cuota : Centimos) :
    deduccionDonativosIDi donativo cuota ≤ aplicarPB cuota 1000 :=
  minCentimos_le_derecha _ _

/-- El mínimo de dos importes nunca supera el primero. -/
theorem minCentimos_le_izquierda (a b : Centimos) : minCentimos a b ≤ a := by
  unfold minCentimos
  split
  · exact Nat.le_refl a
  · next h => exact Nat.le_of_lt (Nat.lt_of_not_ge h)

/-- [Galicia 5.Doce.1] La deducción por donativos para I+D+i nunca pasa del 25 % del donativo. -/
theorem donativosIDi_le_cuartoDelDonativo (donativo cuota : Centimos) :
    deduccionDonativosIDi donativo cuota ≤ aplicarPB donativo 2500 := by
  unfold deduccionDonativosIDi
  exact minCentimos_le_izquierda _ _

/-! ## Deducción por obras de mejora de la eficiencia energética (art. 5.Dieciocho) -/

/-- Datos del art. 5.Dieciocho: obras de mejora de la eficiencia energética de la vivienda. -/
structure EficienciaEnergetica where
  /-- Cantidades efectivamente satisfechas en las obras, sin las que se pagaron en efectivo
  ([Galicia 5.Dieciocho.2]). -/
  inversion : Centimos := 0
  /-- Honorarios del certificado de eficiencia energética y tasas de inscripción
  ([Galicia 5.Dieciocho.1.b)]). -/
  honorariosYTasas : Centimos := 0
  /-- Porcentaje de titularidad de la vivienda, en puntos básicos ([Galicia 5.Dieciocho.1.b)]). -/
  titularidadPB : PuntosBasicos := 10000
  deriving Repr, DecidableEq

/-- [Galicia 5.Dieciocho.1.a)] Base máxima de la deducción por eficiencia energética: 9.000 € por
sujeto pasivo. -/
def baseMaximaEficienciaEnergetica : Centimos := euros 9000

/-- [Galicia 5.Dieciocho.1.b)] Límite único de los honorarios del certificado y de las tasas de
inscripción: 150 €, prorrateados por el porcentaje de titularidad de la vivienda. -/
def limiteHonorariosEficienciaEnergetica : Centimos := euros 150

/-- [Galicia 5.Dieciocho] Deducción por obras de mejora de la eficiencia energética: el 15 % de las
cantidades invertidas con la base máxima de 9.000 €, más el coste de los honorarios del certificado y
de las tasas con el límite único de 150 € prorrateado por la titularidad. -/
def deduccionEficienciaEnergetica (e : EficienciaEnergetica) : Centimos :=
  minCentimos (aplicarPB e.inversion 1500) (aplicarPB baseMaximaEficienciaEnergetica 1500) +
    minCentimos e.honorariosYTasas
      (aplicarPB limiteHonorariosEficienciaEnergetica e.titularidadPB)

/-- [Galicia 5.Dieciocho] Los dos tramos de la deducción por eficiencia energética no superan el 15 % de
la base máxima —1.350 €— más el límite de honorarios y tasas prorrateado. -/
theorem eficienciaEnergetica_le_topes (e : EficienciaEnergetica) :
    deduccionEficienciaEnergetica e ≤
      aplicarPB baseMaximaEficienciaEnergetica 1500 +
        aplicarPB limiteHonorariosEficienciaEnergetica e.titularidadPB := by
  unfold deduccionEficienciaEnergetica
  exact Nat.add_le_add (minCentimos_le_derecha _ _) (minCentimos_le_derecha _ _)

/-! ## El catálogo de deducciones y su total -/

/-- Importe de una deducción que el contribuyente puede no aplicar: cero cuando no hay datos. -/
def importeDe {α : Type} (datos : Option α) (f : α → Centimos) : Centimos :=
  match datos with
  | none => 0
  | some d => f d

/-- Suma de una lista de importes en céntimos. -/
def sumaCentimos : List Centimos → Centimos
  | [] => 0
  | x :: xs => x + sumaCentimos xs

/-- Cualquier importe de la lista no supera su suma. -/
theorem le_sumaCentimos_de_miembro : ∀ (l : List Centimos) (x : Centimos), x ∈ l →
    x ≤ sumaCentimos l
  | [], _, h => by cases h
  | y :: ys, x, h => by
    have hRec : sumaCentimos (y :: ys) = y + sumaCentimos ys := rfl
    rw [hRec]
    cases h with
    | head => exact Nat.le_add_right y (sumaCentimos ys)
    | tail _ hCola =>
      exact Nat.le_trans (le_sumaCentimos_de_miembro ys x hCola)
        (Nat.le_add_left (sumaCentimos ys) y)

/-- Datos de todas las deducciones del art. 5 que este módulo cuantifica; `none` significa que el
contribuyente no se acoge a esa deducción. -/
structure Solicitud where
  /-- Deducción por nacimiento o adopción de hijos ([Galicia 5.Dos]). -/
  nacimiento : Option NacimientoOAdopcion := none
  /-- Deducción por dos descendientes ([Galicia 5.Tres.1]). -/
  dosDescendientes : Option DosDescendientes := none
  /-- Deducción por familia numerosa ([Galicia 5.Tres.2]). -/
  familiaNumerosa : Option FamiliaNumerosa := none
  /-- Deducción por cuidado de hijos menores ([Galicia 5.Cinco]). -/
  cuidadoHijos : Option CuidadoHijosMenores := none
  /-- Deducción por alquiler de vivienda habitual ([Galicia 5.Siete]). -/
  alquiler : Option AlquilerVivienda := none
  /-- Deducción por nuevas tecnologías en los hogares ([Galicia 5.Ocho]). -/
  nuevasTecnologias : Option NuevasTecnologias := none
  /-- Donativos con finalidad en I+D+i satisfechos en el período ([Galicia 5.Doce]). -/
  donativoIDi : Centimos := 0
  /-- Deducción por obras de mejora de la eficiencia energética ([Galicia 5.Dieciocho]). -/
  eficienciaEnergetica : Option EficienciaEnergetica := none
  deriving Repr, DecidableEq

/-- [Galicia 5.Tres] Deducción por hijos e hijas del apartado Tres: las dos deducciones de ese
apartado son incompatibles entre sí, de modo que se aplica la mayor y no la suma. -/
def deduccionFamiliasConHijos (s : Solicitud) (c : Criterios := {}) : Centimos :=
  max (importeDe s.dosDescendientes (fun d => deduccionDosDescendientes d))
    (importeDe s.familiaNumerosa (fun f => deduccionFamiliaNumerosa f c))

/-- El catálogo de deducciones del art. 5, en el orden del artículo: nacimiento o adopción (Dos),
familias con hijos (Tres), cuidado de hijos menores (Cinco), alquiler (Siete), nuevas tecnologías
(Ocho), donativos para I+D+i (Doce) y eficiencia energética (Dieciocho). -/
def catalogo (s : Solicitud) (r : Renta) (cuotaIntegraAutonomica : Centimos)
    (c : Criterios := {}) : List Centimos :=
  [ importeDe s.nacimiento (fun n => deduccionNacimientoOAdopcion n r c)
  , deduccionFamiliasConHijos s c
  , importeDe s.cuidadoHijos (fun d => deduccionCuidadoHijosMenores d r c)
  , importeDe s.alquiler (fun a => deduccionAlquilerVivienda a r)
  , importeDe s.nuevasTecnologias (fun t => deduccionNuevasTecnologias t)
  , deduccionDonativosIDi s.donativoIDi cuotaIntegraAutonomica
  , importeDe s.eficienciaEnergetica (fun e => deduccionEficienciaEnergetica e)
  ]

/-- [Galicia 5] Total de las deducciones autonómicas del art. 5 que el contribuyente aplica sobre la
cuota íntegra autonómica, suma de las siete partidas de `catalogo`. -/
def totalDeduccionesGalicia (s : Solicitud) (r : Renta) (cuotaIntegraAutonomica : Centimos)
    (c : Criterios := {}) : Centimos :=
  sumaCentimos (catalogo s r cuotaIntegraAutonomica c)

/-- [Galicia 5] El total de deducciones no omite ninguna de las partidas del catálogo: cualquiera de
ellas es menor o igual que el total. -/
theorem cadaParte_le_total (s : Solicitud) (r : Renta) (cuotaIntegraAutonomica : Centimos)
    (c : Criterios) {x : Centimos} (h : x ∈ catalogo s r cuotaIntegraAutonomica c) :
    x ≤ totalDeduccionesGalicia s r cuotaIntegraAutonomica c :=
  le_sumaCentimos_de_miembro _ _ h

/-- [Galicia 5.Dos] La deducción por nacimiento o adopción entra íntegra en el total. -/
theorem total_ge_nacimiento (s : Solicitud) (r : Renta) (cuota : Centimos) (c : Criterios) :
    importeDe s.nacimiento (fun n => deduccionNacimientoOAdopcion n r c) ≤
      totalDeduccionesGalicia s r cuota c :=
  cadaParte_le_total s r cuota c (by simp [catalogo])

/-- [Galicia 5.Dieciocho] La deducción por eficiencia energética entra íntegra en el total. -/
theorem total_ge_eficienciaEnergetica (s : Solicitud) (r : Renta) (cuota : Centimos)
    (c : Criterios) :
    importeDe s.eficienciaEnergetica (fun e => deduccionEficienciaEnergetica e) ≤
      totalDeduccionesGalicia s r cuota c :=
  cadaParte_le_total s r cuota c (by simp [catalogo])

/-- [Galicia 5] Sin datos de ninguna deducción el total es cero: el catálogo no presupone deducciones
que el contribuyente no haya acreditado. -/
theorem totalDeduccionesGalicia_deSolicitudVacia :
    totalDeduccionesGalicia {} {} 0 = 0 := by
  decide

/-- [Galicia 5.Tres.4] Las dos deducciones por hijos del apartado Tres son incompatibles: con derecho a
las dos se aplica la mayor —1.000 € por la familia numerosa de tres hijos— y no su suma, que sería
1.250 €. -/
theorem familiasConHijos_noSuma :
    deduccionFamiliasConHijos
        { dosDescendientes := some { tieneDosDescendientes := true }
          familiaNumerosa := some { hijos := 3 } } ≠
      deduccionDosDescendientes { tieneDosDescendientes := true } +
        deduccionFamiliaNumerosa { hijos := 3 } := by
  decide

/-! ## Comprobaciones del art. 5.Dos: nacimiento o adopción -/

example : deduccionNacimientoOAdopcion { orden := 1 } { baseMenosMinimos := euros 20000 } =
    euros 360 := by decide
example : deduccionNacimientoOAdopcion { orden := 2 } { baseMenosMinimos := euros 20000 } =
    euros 1200 := by decide
example : deduccionNacimientoOAdopcion { orden := 3 } { baseMenosMinimos := euros 20000 } =
    euros 2400 := by decide
example : deduccionNacimientoOAdopcion { orden := 1 } { baseMenosMinimos := euros 25000 } =
    euros 300 := by decide
example : deduccionNacimientoOAdopcion { orden := 1, partoMultiple := true }
    { baseMenosMinimos := euros 25000 } = euros 360 := by decide
example : deduccionNacimientoOAdopcion { orden := 2, partoMultiple := true }
    { baseMenosMinimos := euros 25000 } = euros 360 := by decide
example : deduccionNacimientoOAdopcion { orden := 1 } { baseMenosMinimos := euros 22000 } =
    euros 360 := by decide
example : deduccionNacimientoOAdopcion { orden := 1 } { baseMenosMinimos := euros 22000 + 1 } =
    euros 300 := by decide
example : deduccionNacimientoOAdopcion { orden := 1, periodoPosterior := true }
    { baseMenosMinimos := euros 22000 } = euros 360 := by decide
example : deduccionNacimientoOAdopcion { orden := 1 } { baseMenosMinimos := euros 22001 } =
    euros 300 := by decide
example : deduccionNacimientoOAdopcion { orden := 1, periodoPosterior := true }
    { baseMenosMinimos := euros 31000 } = euros 300 := by decide
example : deduccionNacimientoOAdopcion { orden := 1, periodoPosterior := true }
    { baseMenosMinimos := euros 31000 + 1 } = 0 := by decide
example : deduccionNacimientoOAdopcion { orden := 1, periodoPosterior := true }
    { baseMenosMinimos := euros 22000 + 50 } = euros 300 := by decide
example : deduccionNacimientoOAdopcion { orden := 1, periodoPosterior := true }
    { baseMenosMinimos := euros 25000 } = euros 300 := by decide
example : deduccionNacimientoOAdopcion { orden := 2, periodoPosterior := true }
    { baseMenosMinimos := euros 25000 } = euros 300 := by decide
example : deduccionNacimientoOAdopcion { orden := 1, periodoPosterior := true }
    { baseMenosMinimos := euros 32000 } = 0 := by decide
example : deduccionNacimientoOAdopcion { orden := 1, municipioPequeno := true }
    { baseMenosMinimos := euros 20000 } = euros 432 := by decide
example : deduccionNacimientoOAdopcion { orden := 1, discapacidad33 := true }
    { baseMenosMinimos := euros 20000 } = euros 720 := by decide
example : deduccionNacimientoOAdopcion { orden := 1, discapacidad33 := true, ambosProgenitores := true }
    { baseMenosMinimos := euros 20000 } = euros 360 := by decide

/-- [Galicia 5.Dos.1] La frontera del tramo está en el céntimo 2.200.001: con 22.000 € la deducción es
de 360 €, con 22.000,01 € de 300 € y con 22.001 € sigue siendo de 300 €, de modo que la cifra de
22.001 € no desplaza la frontera ni abre un tramo intermedio. -/
theorem fronteraDeLosVeintidosMil :
    deduccionNacimientoOAdopcion { orden := 1 } { baseMenosMinimos := euros 22000 } = euros 360
      ∧ deduccionNacimientoOAdopcion { orden := 1 }
          { baseMenosMinimos := eurosConCentimos 22000 1 } = euros 300
      ∧ deduccionNacimientoOAdopcion { orden := 1 } { baseMenosMinimos := euros 22001 } =
          euros 300 := by
  decide

/-- [Galicia 5.Dos.1], párrafo final: en un municipio de menos de 5.000 habitantes el primer hijo pasa
de 360 € a 432 €. -/
theorem nacimiento_incrementoMunicipioPequeno :
    deduccionNacimientoOAdopcion { orden := 1, municipioPequeno := true }
        { baseMenosMinimos := euros 20000 } =
      euros 432 := by
  decide

/-- [Galicia 5.Dos.4] La discapacidad del hijo del 33 % duplica la deducción: 360 € pasan a 720 €. -/
theorem nacimiento_discapacidad_duplica :
    deduccionNacimientoOAdopcion { orden := 1, discapacidad33 := true }
        { baseMenosMinimos := euros 20000 } =
      2 * deduccionNacimientoOAdopcion { orden := 1 } { baseMenosMinimos := euros 20000 } := by
  decide

/-- [Galicia 5.Dos.2] Las dos lecturas del alcance del incremento del 20 % por municipio de menos de
5.000 habitantes: en el segundo período impositivo el primer hijo de una base menos mínimos de
20.000 € deduce 360 € —la lectura adoptada— y 432 € si el incremento alcanza a la prórroga, que es lo
que sigue valiendo en el período del nacimiento. -/
theorem nacimiento_incremento_enPeriodosPosteriores_dosLecturas :
    deduccionNacimientoOAdopcion { orden := 1, municipioPequeno := true, periodoPosterior := true }
        { baseMenosMinimos := euros 20000 } = euros 360
      ∧ deduccionNacimientoOAdopcion
          { orden := 1, municipioPequeno := true, periodoPosterior := true }
          { baseMenosMinimos := euros 20000 }
          { incrementoMunicipioPequenoEnPeriodosPosteriores := true } = euros 432
      ∧ deduccionNacimientoOAdopcion { orden := 1, municipioPequeno := true }
          { baseMenosMinimos := euros 20000 } = euros 432 := by
  decide

/-! ## El criterio de la AEAT en las dos deducciones

Los dos parámetros del módulo que restringen una lectura extensiva —el incremento del 20 % en la
prórroga del art. 5.Dos y el cómputo de los hijos mayores de tres años en el tope del art. 5.Cinco— se
resuelven con el mismo criterio: el que la AEAT publica en su manual de Renta 2025. -/

/-- [Galicia 5.Dos.2] y [Galicia 5.Cinco] El criterio por defecto del módulo es el de la AEAT en las
dos deducciones: el incremento del 20 % no alcanza a los dos períodos siguientes al nacimiento y el
tope de 600 € no computa los hijos de más de tres años. -/
theorem criterioDeLaAEATPorDefecto :
    ({} : Criterios).incrementoMunicipioPequenoEnPeriodosPosteriores = false
      ∧ ({} : Criterios).topeCuidadoCuentaTodosLosHijos = false := by
  decide

/-- [Galicia 5.Dos.2] y [Galicia 5.Cinco] Con el criterio de la AEAT, un contribuyente de un municipio
de 4.000 habitantes con un hijo nacido el año anterior y dos hijos —de 5 y de 2 años— deduce 360 € por
el nacimiento y 400 € por el cuidado del menor, y no los 432 € y 600 € de las lecturas extensivas:
272 € menos en el mismo ejercicio. -/
theorem criterioDeLaAEAT_frenteALasLecturasExtensivas :
    deduccionNacimientoOAdopcion { orden := 1, municipioPequeno := true, periodoPosterior := true }
          { baseMenosMinimos := euros 20000 } +
        deduccionCuidadoHijosMenores
          { gasto := euros 2000, hijos := 1, hijosDelContribuyente := 2 } {} =
      euros 760
      ∧ deduccionNacimientoOAdopcion
          { orden := 1, municipioPequeno := true, periodoPosterior := true }
          { baseMenosMinimos := euros 20000 }
          { incrementoMunicipioPequenoEnPeriodosPosteriores := true } +
        deduccionCuidadoHijosMenores
          { gasto := euros 2000, hijos := 1, hijosDelContribuyente := 2 } {}
          { topeCuidadoCuentaTodosLosHijos := true } =
        euros 1032 := by
  decide

/-! ## Comprobaciones del art. 5.Tres: familias con hijos e hijas -/

example : deduccionDosDescendientes { tieneDosDescendientes := true } = euros 250 := by decide
example : deduccionDosDescendientes { tieneDosDescendientes := false } = 0 := by decide
example : deduccionDosDescendientes { tieneDosDescendientes := true, discapacidad65 := true } =
    euros 500 := by decide
example : deduccionFamiliaNumerosa { hijos := 2 } = euros 250 := by decide
example : deduccionFamiliaNumerosa { hijos := 2, categoriaEspecial := true } = euros 400 := by decide
example : deduccionFamiliaNumerosa { hijos := 2, discapacidad65 := true } = euros 500 := by decide
example : deduccionFamiliaNumerosa { hijos := 2, categoriaEspecial := true, discapacidad65 := true } =
    euros 800 := by decide
example : deduccionFamiliaNumerosa { hijos := 3 } = euros 1000 := by decide
example : deduccionFamiliaNumerosa { hijos := 3 }
    { familiaNumerosaRestoSumaCuantiaInicial := false } = euros 750 := by decide
example : deduccionFamiliaNumerosa { hijos := 2, variosTitulares := true } = euros 125 := by decide
example : deduccionFamiliasConHijos
    { dosDescendientes := some { tieneDosDescendientes := true }
      familiaNumerosa := some { hijos := 3 } } = euros 1000 := by decide
example : deduccionFamiliasConHijos { dosDescendientes := some { tieneDosDescendientes := true } } =
    euros 250 := by decide

/-- [Galicia 5.Tres.2.b)] Sin el criterio de la cuantía inicial, la familia numerosa de tres hijos
pasa de 1.000 € a 750 €. -/
theorem familiaNumerosa_tresHijos_dosLecturas :
    deduccionFamiliaNumerosa { hijos := 3 } = euros 1000
      ∧ deduccionFamiliaNumerosa { hijos := 3 }
          { familiaNumerosaRestoSumaCuantiaInicial := false } = euros 750 := by
  decide

/-! ## Comprobaciones del art. 5.Cinco: cuidado de hijos menores -/

example : deduccionCuidadoHijosMenores { gasto := euros 1000, hijos := 1 } {} = euros 300 := by decide
example : deduccionCuidadoHijosMenores { gasto := euros 2000, hijos := 1 } {} = euros 400 := by decide
example : deduccionCuidadoHijosMenores { gasto := euros 2000, hijos := 2 } {} = euros 600 := by decide
example : deduccionCuidadoHijosMenores { gasto := euros 1000, hijos := 2 } {} = euros 300 := by decide
example : deduccionCuidadoHijosMenores { gasto := euros 1000, hijos := 1 }
    { baseMenosMinimos := euros 23000 } = 0 := by decide
example : deduccionCuidadoHijosMenores { gasto := euros 1000, hijos := 1 }
    { baseMenosMinimos := euros 30000, conjunta := true } = euros 300 := by decide
example : deduccionCuidadoHijosMenores { gasto := euros 1000, hijos := 1, variosTitulares := true } {} =
    euros 150 := by decide
example : deduccionCuidadoHijosMenores { gasto := euros 1000, hijos := 0 } {} = 0 := by decide
example : deduccionCuidadoHijosMenores { gasto := euros 1000, hijos := 1, empleadaDeAlta := false } {} =
    0 := by decide
example : cumpleRequisitosCuidado { gasto := euros 1000, hijos := 1 } {} := by decide

/-- [Galicia 5.Cinco.d)] Con 30.000 € de base menos los mínimos, en tributación conjunta la deducción
por cuidado de hijos sigue aplicándose, pero en individual no. -/
theorem cuidadoHijos_limiteConjunta :
    deduccionCuidadoHijosMenores { gasto := euros 1000, hijos := 1 }
        { baseMenosMinimos := euros 30000, conjunta := true } = euros 300
      ∧ deduccionCuidadoHijosMenores { gasto := euros 1000, hijos := 1 }
          { baseMenosMinimos := euros 30000 } = 0 := by
  decide

/-! ## Comprobaciones del art. 5.Siete: alquiler de vivienda habitual -/

example : deduccionAlquilerVivienda { alquiler := euros 2000 } {} = euros 200 := by decide
example : deduccionAlquilerVivienda { alquiler := euros 5000 } {} = euros 300 := by decide
example : deduccionAlquilerVivienda { alquiler := euros 5000, dosOMasHijosMenores := true } {} =
    euros 600 := by decide
example : deduccionAlquilerVivienda { alquiler := euros 2000, dosOMasHijosMenores := true } {} =
    euros 400 := by decide
example : deduccionAlquilerVivienda { alquiler := euros 2000, discapacidad33 := true } {} =
    euros 400 := by decide
example : deduccionAlquilerVivienda { alquiler := euros 2000, edadHasta35 := false } {} = 0 := by decide
example : deduccionAlquilerVivienda { alquiler := euros 2000 } { baseImponible := euros 23000 } =
    0 := by decide
example : deduccionAlquilerVivienda
    { alquiler := euros 5000, dosOMasHijosMenores := true, discapacidad33 := true } {} =
    euros 1200 := by decide
example : deduccionAlquilerVivienda { alquiler := euros 500, dosTitulares := true } {} =
    euros 25 := by decide
example : cumpleRequisitosAlquiler { alquiler := euros 2000 } {} := by decide

/-- [Galicia 5.Siete] Con dos hijos menores el alquiler de 5.000 € pasa del tope de 300 € al de 600 €,
y la discapacidad del arrendatario lo duplica a 1.200 €. -/
theorem alquiler_topes :
    deduccionAlquilerVivienda { alquiler := euros 5000 } {} = euros 300
      ∧ deduccionAlquilerVivienda { alquiler := euros 5000, dosOMasHijosMenores := true } {} =
          euros 600
      ∧ deduccionAlquilerVivienda
          { alquiler := euros 5000, dosOMasHijosMenores := true, discapacidad33 := true } {} =
          euros 1200 := by
  decide

/-! ## Comprobaciones del art. 5.Ocho: nuevas tecnologías -/

example : deduccionNuevasTecnologias { gasto := euros 200 } = euros 60 := by decide
example : deduccionNuevasTecnologias { gasto := euros 500 } = euros 100 := by decide
example : deduccionNuevasTecnologias { gasto := euros 500, sinOtrasLineas := false } = 0 := by decide
example : deduccionNuevasTecnologias { gasto := euros 500, contratoEnElEjercicio := false } =
    0 := by decide

/-- [Galicia 5.Ocho.c)] El cambio de compañía con una línea anterior no da derecho a la deducción. -/
theorem nuevasTecnologias_cambioDeCompania :
    deduccionNuevasTecnologias { gasto := euros 500, sinOtrasLineas := false } = 0
      ∧ deduccionNuevasTecnologias { gasto := euros 500 } = euros 100 := by
  decide

/-- [Galicia 5.Ocho.d)] El límite de 100 € es único para todas las cantidades del ejercicio: dos
contratos de 500 € satisfechos y mantenidos simultáneamente deducen 100 € —y no 200 €, que es la suma
de aplicar el tope a cada uno— porque el tope se aplica al conjunto y no por contrato. -/
theorem nuevasTecnologias_topeUnico :
    deduccionNuevasTecnologias { gasto := euros 500 + euros 500 } = euros 100
      ∧ deduccionNuevasTecnologias { gasto := euros 500 } +
          deduccionNuevasTecnologias { gasto := euros 500 } = euros 200 := by
  decide

/-! ## Comprobaciones del art. 5.Doce: donativos para I+D+i -/

example : deduccionDonativosIDi (euros 1000) (euros 5000) = euros 250 := by decide
example : deduccionDonativosIDi (euros 1000) (euros 2000) = euros 200 := by decide
example : deduccionDonativosIDi (euros 100) (euros 5000) = euros 25 := by decide
example : deduccionDonativosIDi 0 (euros 5000) = 0 := by decide

/-- [Galicia 5.Doce.1] El límite del 10 % de la cuota muerde antes que el 25 % del donativo cuando el
donativo es de 4.000 € y la cuota de 5.000 €: se deducen 500 € y no 1.000 €. -/
theorem donativos_limiteDeLaCuota :
    deduccionDonativosIDi (euros 4000) (euros 5000) = euros 500
      ∧ deduccionDonativosIDi (euros 4000) (euros 50000) = euros 1000 := by
  decide

/-! ## Comprobaciones del art. 5.Dieciocho: eficiencia energética -/

example : deduccionEficienciaEnergetica { inversion := euros 20000 } = euros 1350 := by decide
example : deduccionEficienciaEnergetica { inversion := euros 4000 } = euros 600 := by decide
example : deduccionEficienciaEnergetica { inversion := euros 4000, honorariosYTasas := euros 500 } =
    euros 750 := by decide
example : deduccionEficienciaEnergetica
    { inversion := euros 4000, honorariosYTasas := euros 500, titularidadPB := 5000 } =
    euros 675 := by decide
example : deduccionEficienciaEnergetica { honorariosYTasas := euros 400 } = euros 150 := by decide

/-- [Galicia 5.Dieciocho.1.a)] La base de 9.000 € topa la deducción en 1.350 €: invertir 20.000 € no
deduce el 15 % de 20.000 €, que serían 3.000 €. -/
theorem eficienciaEnergetica_baseMaxima :
    deduccionEficienciaEnergetica { inversion := euros 20000 } = euros 1350
      ∧ deduccionEficienciaEnergetica { inversion := euros 9000 } = euros 1350 := by
  decide

/-- [Galicia 5.Dieciocho.1.b)] El límite de 150 € de honorarios y tasas se prorratea por la
titularidad: al 50 % son 75 €. -/
theorem eficienciaEnergetica_honorariosProrrateados :
    deduccionEficienciaEnergetica { honorariosYTasas := euros 400, titularidadPB := 5000 } =
      euros 75 := by
  decide

/-! ## Comprobaciones del total del art. 5 -/

example : totalDeduccionesGalicia {} {} 0 = 0 := by decide

example :
    totalDeduccionesGalicia
        { nacimiento := some { orden := 1 }
          familiaNumerosa := some { hijos := 2 }
          cuidadoHijos := some { gasto := euros 1000, hijos := 1 }
          alquiler := some { alquiler := euros 2000 }
          nuevasTecnologias := some { gasto := euros 500 }
          donativoIDi := euros 1000
          eficienciaEnergetica := some { inversion := euros 4000 } }
        { baseMenosMinimos := euros 20000, baseImponible := euros 20000 }
        (euros 5000) = euros 2060 := by decide

example :
    totalDeduccionesGalicia
        { dosDescendientes := some { tieneDosDescendientes := true }
          familiaNumerosa := some { hijos := 3 } } {} 0 = euros 1000 := by decide

/-- [Galicia 5] Un contribuyente con un hijo, dos descendientes, cuidado de hijos, alquiler, línea de
alta velocidad, un donativo para I+D+i y obras de eficiencia energética acumula 2.060 € de deducciones
autonómicas. -/
theorem total_contribuyenteCompleto :
    totalDeduccionesGalicia
        { nacimiento := some { orden := 1 }
          familiaNumerosa := some { hijos := 2 }
          cuidadoHijos := some { gasto := euros 1000, hijos := 1 }
          alquiler := some { alquiler := euros 2000 }
          nuevasTecnologias := some { gasto := euros 500 }
          donativoIDi := euros 1000
          eficienciaEnergetica := some { inversion := euros 4000 } }
        { baseMenosMinimos := euros 20000, baseImponible := euros 20000 }
        (euros 5000) = euros 2060 := by
  decide

end LeyEspanola.Territorial.DeduccionesIRPFGalicia

/-! ## Propuestas para el núcleo

* `sumaCentimos` y `le_sumaCentimos_de_miembro` sirven a cualquier módulo que agregue una lista de
  importes; `LeyEspanola/IRPF/Tipos.lean` es su sitio natural, junto a `minCentimos` y `aplicarPB`,
  porque al menos `LGT`, `IRNR`, `ITPAJD`, `HaciendasLocales` y `Subvenciones` repiten una
  `sumaCentimos` propia en su `Tipos.lean`.
* `importeDe`, el importe de una deducción que el contribuyente puede no aplicar, es el mismo patrón
  que necesitan las deducciones de los demás impuestos cedidos (`ISDyIPAutonomico`,
  `ITPAJDAutonomico`).
-/
