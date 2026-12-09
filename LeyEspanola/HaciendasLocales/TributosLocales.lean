import LeyEspanola.HaciendasLocales.Tipos

/-!
# Tributos locales: los cinco impuestos municipales del Título II del TRLRHL (arts. 59 a 110)

Formaliza los impuestos municipales del texto refundido de la Ley Reguladora de las Haciendas
Locales (Real Decreto Legislativo 2/2004, de 5 de marzo, `BOE-A-2004-4214`, texto consolidado a
07/10/2026): el Impuesto sobre Bienes Inmuebles (arts. 60-77), el Impuesto sobre Actividades
Económicas (arts. 78-91), el Impuesto sobre Vehículos de Tracción Mecánica (arts. 92-99), el
Impuesto sobre Construcciones, Instalaciones y Obras (arts. 100-103) y el Impuesto sobre el
Incremento de Valor de los Terrenos de Naturaleza Urbana (arts. 104-110).

Se formaliza:

* qué impuestos son obligatorios —IBI, IAE e IVTM— y cuáles potestativos —ICIO e IIVTNU—
  ([TRLRHL 59.1], [TRLRHL 59.2]), y que el ICIO es el único tributo indirecto de los cinco
  ([TRLRHL 100.1]) mientras el IBI y el IAE son además «de carácter real» ([TRLRHL 60],
  [TRLRHL 78.1]);
* IBI: el hecho imponible por titularidad de derechos ([TRLRHL 61.1]) con el orden excluyente
  concesión → superficie → usufructo → propiedad y su consecuencia de no sujeción ([TRLRHL 61.2]),
  la salvedad de la concesión que no agota la superficie de los bienes de características especiales
  ([TRLRHL 61.2]) y las no sujeciones del apartado 5 ([TRLRHL 61.5]); las exenciones de oficio
  ([TRLRHL 62.1]), las rogadas o «previa solicitud» ([TRLRHL 62.2]) con la excepción de los bienes
  declarados de interés cultural afectos a explotación económica ([TRLRHL 62.2, último párrafo]) y
  las que la ordenanza puede regular ([TRLRHL 62.3], [TRLRHL 62.4]); el contribuyente y la cuota
  de cada concesionario de un BICE ([TRLRHL 63.1]) con el sustituto que no puede repercutir
  ([TRLRHL 63.1, párrafo 3.º]); la responsabilidad solidaria de los cotitulares, proporcional a sus
  participaciones si figuran inscritos en el Catastro y por partes iguales si no ([TRLRHL 64.2]); la
  base imponible como valor catastral ([TRLRHL 65]) y la base liquidable como resultado de la
  reducción ([TRLRHL 66.1]); la reducción de la ponencia de valores: sus dos situaciones
  ([TRLRHL 67.1]), su exclusión cuando el incremento proviene de la actualización por coeficientes de
  las leyes de presupuestos ([TRLRHL 67.4]), que en los BICE la reducción solo proceda si el nuevo
  valor catastral supera el doble del anterior —y, en su defecto, se tome el 40 % del nuevo como valor
  previo— ([TRLRHL 67.2]), su duración de nueve años ([TRLRHL 68.1]), el coeficiente reductor que
  empieza en 0,9 y baja 0,1 al año hasta desaparecer ([TRLRHL 68.3]), el componente individual —con
  el doble del valor base para los BICE— ([TRLRHL 68.4]), el valor base ([TRLRHL 69]) y el cómputo
  del período en los supuestos especiales ([TRLRHL 70.1], [TRLRHL 70.2]); la cuota íntegra y líquida
  ([TRLRHL 71.1], [TRLRHL 71.2]); los tipos mínimos, supletorios y máximos de urbanos, rústicos y
  BICE ([TRLRHL 72.1], [TRLRHL 72.2]); los incrementos por capitalidad, transporte público, más
  servicios y rusticidad ([TRLRHL 72.3]); los tipos diferenciados por uso con su tope del 10 % de
  los inmuebles de mayor valor ([TRLRHL 72.4]); los tipos reducidos de los municipios con nuevos
  valores catastrales, con sus mínimos de 0,1 % y 0,075 % y su tope de seis años ([TRLRHL 72.5]);
  el plazo de aprobación provisional ([TRLRHL 72.6]) y la regla de los municipios que reciben
  inmuebles de otro término ([TRLRHL 72.7]); el recargo por vivienda desocupada con carácter
  permanente, distinguiendo los municipios en zona de mercado residencial tensionado, con sus
  tramos del 50 %, 100 % y 50 puntos adicionales ([TRLRHL 72.4 bis]) y el recargo de los alojamientos
  de uso turístico, con sus tramos del 50 %, 100 % y 150 % ([TRLRHL 72.4 ter]); las bonificaciones
  obligatorias de promotoras —entre el 50 % y el 90 %, con el 90 % en defecto de acuerdo y un tope
  de tres períodos—, de viviendas de protección oficial al 50 % durante tres períodos y de las
  cooperativas agrarias al 95 % ([TRLRHL 73.1], [TRLRHL 73.2], [TRLRHL 73.3]); las bonificaciones
  potestativas del art. 74 con sus topes del 90 %, 95 % y 50 % ([TRLRHL 74]); el devengo el 1 de
  enero y el período impositivo anual ([TRLRHL 75.1], [TRLRHL 75.2]);
* IAE: el hecho imponible por el mero ejercicio de actividades empresariales, profesionales o
  artísticas ([TRLRHL 78.1]), la exclusión de las agrícolas, ganaderas dependientes, forestales y
  pesqueras ([TRLRHL 78.2]) y los cuatro casos de ganadería independiente ([TRLRHL 78.2]); los
  supuestos de no sujeción ([TRLRHL 81]); las exenciones: el Estado y las entidades públicas
  ([TRLRHL 82.1.a)]), los dos primeros períodos impositivos de inicio de la actividad con la
  exclusión del inicio bajo otra titularidad ([TRLRHL 82.1.b)]), las personas físicas —siempre, sin
  límite de cifra de negocios— ([TRLRHL 82.1.c)]), las sociedades y entidades del art. 35.4 de la
  LGT con importe neto de la cifra de negocios inferior a 1.000.000 de euros ([TRLRHL 82.1.c)]), los
  no residentes con establecimiento permanente por debajo de esa cifra ([TRLRHL 82.1.c)]), las
  entidades gestoras y mutualidades ([TRLRHL 82.1.d)]), los organismos públicos de investigación y
  los centros de enseñanza ([TRLRHL 82.1.e)]), las asociaciones de personas con discapacidad
  ([TRLRHL 82.1.f)]), la Cruz Roja ([TRLRHL 82.1.g)]) y los convenios internacionales
  ([TRLRHL 82.1.h)]), con el carácter rogado de las letras e) y f) ([TRLRHL 82.4]) y la dispensa de
  declaración de alta en la matrícula de los sujetos del apartado 2 ([TRLRHL 82.2]); quién es sujeto
  pasivo ([TRLRHL 83]); la cuota tributaria como resultado de las tarifas y de los coeficientes
  ([TRLRHL 84]); el coeficiente de ponderación por tramos de cifra de negocios, con el 1,31 de quien
  no tiene cifra neta de negocio ([TRLRHL 86]); el coeficiente de situación entre 0,4 y 3,8, con sus
  dos a nueve categorías de calle
  ([TRLRHL 87.1] a [TRLRHL 87.5]); las bonificaciones obligatorias y potestativas ([TRLRHL 88.1],
  [TRLRHL 88.2]); el período impositivo y el prorrateo por trimestres naturales, con el trimestre de
  comienzo incluido y el del cese excluido ([TRLRHL 89.1], [TRLRHL 89.2]); y el recargo provincial de
  hasta el 40 % sobre las cuotas corregidas por el coeficiente de ponderación ([TRLRHL 134.2]);
* IVTM: el hecho imponible por titularidad de vehículos aptos para circular ([TRLRHL 92.1],
  [TRLRHL 92.2]), las no sujeciones ([TRLRHL 92.3]), las siete exenciones ([TRLRHL 93.1]) con el
  grado de discapacidad del 33 %, el límite de un vehículo exento por titular, las nueve plazas del
  transporte público y el carácter rogado de las letras e) y g) ([TRLRHL 93.2]); el sujeto pasivo
  ([TRLRHL 94]); el cuadro de tarifas del apartado 1 y el coeficiente municipal que no puede pasar de
  2 ([TRLRHL 95.1], [TRLRHL 95.4]) y las bonificaciones del 75 % y del 100 % ([TRLRHL 95.6]); el
  período impositivo y el prorrateo por trimestres naturales en la primera adquisición y en la baja
  definitiva, con la baja temporal por robo ([TRLRHL 96.1] a [TRLRHL 96.3]);
* ICIO: el hecho imponible aunque no se haya obtenido la licencia ([TRLRHL 100.1]), la exención de
  las obras públicas ([TRLRHL 100.2]), el contribuyente —dueño de la obra, quien soporta su coste— y
  el sustituto que puede repercutir ([TRLRHL 101.1], [TRLRHL 101.2]); la base imponible como coste de
  ejecución material con las exclusiones del IVA, las tasas, los honorarios y el beneficio
  industrial ([TRLRHL 102.1]); el tipo que no puede exceder del 4 % ([TRLRHL 102.2], [TRLRHL 102.3]);
  el devengo al iniciarse la obra ([TRLRHL 102.4]); la liquidación provisional y definitiva
  ([TRLRHL 103.1]) y las seis bonificaciones potestativas ([TRLRHL 103.2]);
* IIVTNU: el hecho imponible ([TRLRHL 104.1]), la no sujeción de los terrenos rústicos
  ([TRLRHL 104.2]), las no sujeciones familiares ([TRLRHL 104.3]), la del SAREB ([TRLRHL 104.4]) y,
  sobre todo, la **no sujeción por inexistencia de incremento de valor** ([TRLRHL 104.5]) con la
  regla de tomar el mayor de los valores del título o comprobados y la proporción del suelo; las
  exenciones ([TRLRHL 105.1], [TRLRHL 105.2]); el sujeto pasivo según el título —adquirente en el
  lucrativo, transmitente en el oneroso— y el sustituto cuando el contribuyente es una persona
  física no residente ([TRLRHL 106.1], [TRLRHL 106.2]); la base imponible: el **método objetivo** de
  los apartados 1 a 4 con la tabla de coeficientes máximos por período de generación, el prorrateo
  del período inferior al año por meses completos, el coeficiente reductor del 15 % y la reducción
  del 60 % ([TRLRHL 107.1], [TRLRHL 107.2], [TRLRHL 107.3], [TRLRHL 107.4]) frente al **método
  real** del apartado 5, que toma el incremento real cuando el sujeto pasivo lo insta y resulta
  inferior ([TRLRHL 107.5]); el tipo que no puede exceder del 30 % y las bonificaciones del 95 %
  mortis causa y del 95 % por actividad de interés municipal ([TRLRHL 108.1] a [TRLRHL 108.5]); el
  devengo y las reglas de devolución y condición ([TRLRHL 109.1] a [TRLRHL 109.4]); y los plazos de
  declaración de treinta días hábiles y de seis meses prorrogables a un año ([TRLRHL 110.2]).

Simplificaciones:

* Todos los importes van en céntimos (`Centimos`) y los porcentajes en puntos básicos
  (`PuntosBasicos`), con el truncamiento de `aplicarPuntosBasicos`. Los coeficientes de ponderación
  del IAE (1,29 a 1,35) se expresan en la misma escala (12900 = 1,29), de modo que multiplican la
  cuota por `pb / 10000`.
  Caso: una cuota de tarifa de 1.000 euros con coeficiente 1,29 da 129.000 céntimos, 1.290 euros.
  Fuente: TRLRHL art. 86, cuadro de coeficientes, texto consolidado BOE-A-2004-4214.
* Los tipos del art. 72.5 (0,1 % urbano y 0,075 % rústico) se expresan en milésimas de punto
  porcentual, porque 0,075 % no tiene expresión entera en puntos básicos: 0,1 % son 100 milésimas y
  0,075 % son 75.
  Caso: el mínimo rústico de 0,075 % se escribe 75 milésimas y el urbano de 0,1 % 100 milésimas; en
  puntos básicos serían 7,5 y 10.
  Fuente: TRLRHL art. 72.5, texto consolidado BOE-A-2004-4214.
* La tabla de tarifas del IVTM ([TRLRHL 95.1]) se indexa por una sola magnitud numérica por clase de
  vehículo: centésimas de caballo fiscal en turismos y tractores, plazas en autobuses, kilogramos de
  carga útil en camiones y remolques y centímetros cúbicos en motocicletas. Los límites del cuadro
  («de 8 hasta 11,99») se comprueban en esa escala, de modo que 11,99 caballos fiscales son 1199 y
  entran en el tramo de 8 a 11,99.
  Caso: un turismo de 11,99 caballos fiscales tributa 34,08 euros y uno de 12,00 tributa 71,94.
  Fuente: TRLRHL art. 95.1, cuadro de tarifas, texto consolidado BOE-A-2004-4214.
* La proporción del suelo sobre el inmueble del art. 104.5 y del art. 107.2 se calcula en puntos
  básicos con división entera (`valorCatastralSuelo * 10000 / valorCatastralTotal`); si el valor
  catastral total es cero la proporción es cero, porque la división de `Nat` por cero da cero.
  Caso: un suelo de 60.000 euros sobre un valor catastral total de 200.000 da 3.000 puntos básicos,
  el 30 %, y se aplica igual al valor de transmisión y al de adquisición.
  Fuente: TRLRHL art. 104.5, párrafo cuarto, texto consolidado BOE-A-2004-4214.
* La plusvalía real del art. 107.5 se mide como diferencia truncada a cero del valor del suelo
  transmitido menos el adquirido (`restarTruncado`), de modo que la inexistencia de incremento es
  exactamente que la diferencia sea nula ([TRLRHL 104.5]) y no hace falta aritmética con signo.
  Caso: un suelo adquirido por 50.000 euros y transmitido por 45.000 da una plusvalía real de cero y
  la cuota es cero; transmitido por 53.000 da 3.000 euros de base real si se insta el método.
  Fuente: TRLRHL arts. 104.5 y 107.5, texto consolidado BOE-A-2004-4214.
* El art. 107.2.a) permite a la ordenanza un coeficiente reductor de hasta el 15 % sobre el valor del
  terreno y el art. 107.3 una reducción de hasta el 60 % durante cinco años; se reciben como
  parámetros del cálculo (`ValorTerrenoIIVTNU`) y no como cifras fijas.
  Caso: con un valor catastral del suelo de 100.000 euros, un coeficiente reductor del 15 % lo deja
  en 85.000 y el coeficiente de 20 años (0,30) da 25.500 euros de base objetiva.
  Fuente: TRLRHL arts. 107.2.a), párrafo cuarto, y 107.3, texto consolidado BOE-A-2004-4214.
* Los plazos del art. 110.2 se modelan como cantidad y unidad (días hábiles o meses), sin calendario:
  el módulo no decide qué días son hábiles ni computa de fecha a fecha.
  Caso: una transmisión ínter vivos tiene 30 días hábiles y una mortis causa 6 meses prorrogables a
  12 a solicitud del sujeto pasivo.
  Fuente: TRLRHL art. 110.2, texto consolidado BOE-A-2004-4214.

Interpretaciones:

* El art. 107.4 manda prorratear «el coeficiente anual» cuando el período de generación es inferior a
  un año, pero la tabla tiene una fila propia para el período inferior a un año (0,17); se adopta que
  el coeficiente anual que se prorratea es el de un año (0,17 se reserva a la lectura alternativa), en
  la bifurcación `Criterios.prorrateoMenosDeUnAnioSobreElCoeficienteDeUnAnio`.
  Caso: siete meses completos de tenencia: con la lectura adoptada el coeficiente es 0,16 × 7 / 12 =
  0,09 (933 puntos básicos) y con la otra es el 0,17 de la fila «inferior a 1 año».
  Fuente: TRLRHL art. 107.4, párrafos tercero y cuarto y cuadro de coeficientes, texto consolidado
  BOE-A-2004-4214.
* El art. 72.4 bis exige, fuera de las zonas de mercado residencial tensionado, que el titular del inmueble
  desocupado tenga cuatro o más inmuebles de uso residencial; se modela como condición de la consideración
  de «desocupado con carácter permanente» (`DesocupadoPermanente`) y no como requisito del cálculo del
  porcentaje, que es `recargoDesocupacion`.
  Caso: un titular con tres inmuebles desocupados durante cinco años en un municipio no tensionado no tiene
  la consideración de permanente y no se le gira el recargo.
  Fuente: TRLRHL art. 72.4 bis, párrafo segundo, texto consolidado BOE-A-2004-4214.
* El art. 72.4 bis permite «aumentar el porcentaje de recargo que corresponda ... en hasta 50 puntos
  porcentuales adicionales» a los titulares de varios inmuebles desocupados; se adopta que los 50
  puntos se suman al tramo que corresponda, de modo que el máximo es el 150 %, en la bifurcación
  `Criterios.recargoDesocupadosAcumulaLosCincuentaPuntos`.
  Caso: un titular de cuatro inmuebles desocupados más de tres años en un municipio no tensionado:
  con la lectura adoptada el recargo máximo es el 150 % de la cuota líquida y con la otra el 100 %.
  Fuente: TRLRHL art. 72.4 bis, párrafos tercero y cuarto, texto consolidado BOE-A-2004-4214.
* El art. 96.3 prorratea la cuota del IVTM «por trimestres naturales» en la primera adquisición sin
  decir si cuenta el trimestre en que se adquiere; se adopta que sí cuenta, como en el art. 89.2 para
  el alta del IAE («incluido el del comienzo del ejercicio»), en la bifurcación
  `Criterios.prorrateoIVTMIncluyeElTrimestreDeLaPrimeraAdquisicion`.
  Caso: un vehículo adquirido el 10 de mayo de 2026 (segundo trimestre) con una cuota anual de 100
  euros: con la lectura adoptada se prorratean 3 trimestres (75 euros) y con la otra 2 (50 euros).
  Fuente: TRLRHL arts. 96.3 y 89.2, texto consolidado BOE-A-2004-4214.

Vigencia: el texto consolidado a 07/10/2026 recoge los coeficientes máximos del art. 107.4 fijados por
la Ley 31/2022 (de 0,17 el período inferior al año a 0,30 el de veinte años o más) y advierte de que el
art. 10 del Real Decreto-ley 29/2026 modifica esos importes máximos con efectos desde el 1 de diciembre
de 2026, sin reproducir la nueva tabla; el módulo formaliza la tabla vigente a la fecha de
consolidación y no la modificación anunciada. El art. 72.4 bis y el 4 ter proceden del art. 8 del Real
Decreto-ley 29/2026 (antes, del Real Decreto-ley 26/2026, derogado), con efectos para los períodos que
se inicien a partir del 8 de octubre de 2026.

No formalizado:

- [TRLRHL 61.3] no formalizado: la consideración de rústico, urbano y de características especiales se
  remite a las normas reguladoras del Catastro Inmobiliario y se recibe como `ClaseInmueble`.
- [TRLRHL 61.4] no formalizado: la pertenencia de un inmueble a varios términos municipales por la
  superficie que ocupe en cada uno es un reparto geográfico sin regla de cálculo propia; se modela solo
  la proporción de superficies del art. 63.1 para los BICE.
- [TRLRHL 62.2.b)] no formalizado en parte: se formaliza la excepción de los bienes afectos a
  explotación económica y sus tres salvedades; los requisitos de la declaración como monumento o jardín
  histórico y las condiciones de las zonas arqueológicas se remiten a la Ley 16/1985 del Patrimonio
  Histórico Español.
- [TRLRHL 62.1.c)] no formalizado: los términos del Acuerdo con la Santa Sede y de los acuerdos de
  cooperación se remiten a esos tratados; se formaliza solo que la exención es de oficio.
- [TRLRHL 63.1, párrafo 2.º] no formalizado en parte: se formaliza la cuota de cada concesionario de un
  BICE en proporción al valor catastral de la superficie concedida; el deber de información al
  Ministerio y la forma de determinarlo por orden quedan fuera.
- [TRLRHL 63.2] no formalizado: la facultad del sujeto pasivo de repercutir la carga soportada conforme
  al derecho común y la repercusión en quienes usan bienes demaniales o patrimoniales sin ser sujetos
  pasivos son reglas de traslación de la carga tributaria, no de determinación de la cuota.
- [TRLRHL 64.1] no formalizado: la afección real de los inmuebles transmitidos al pago de la cuota en
  régimen de responsabilidad subsidiaria y las advertencias notariales a los comparecientes son reglas
  de garantía y deberes formales.
- [TRLRHL 66.2] no formalizado: la notificación conjunta de base imponible y liquidable y la motivación
  de la reducción son deberes de procedimiento.
- [TRLRHL 66.3] no formalizado: el mantenimiento del régimen de bases en las alteraciones de términos
  municipales mientras no se apruebe nueva ponencia es una regla de transición catastral.
- [TRLRHL 66.4] no formalizado: la competencia de la Dirección General del Catastro y el recurso ante
  los Tribunales Económico-Administrativos son reglas orgánicas.
- [TRLRHL 67.3] no formalizado: que la reducción se aplique de oficio y no dé lugar a la compensación
  del art. 9 es una regla de gestión, no de cálculo.
- [TRLRHL 69.a)] no formalizado: la regla del valor base para inmuebles con alteraciones catastrales
  previas a la modificación del planeamiento exige recomponer la ponencia anterior.
- [TRLRHL 69.b)] no formalizado: el cociente de valores catastrales medios lo determina la Dirección
  General del Catastro.
- [TRLRHL 72.6] no formalizado en parte: se formaliza el plazo —antes del 1 de julio del año anterior—
  y no el traslado del acuerdo a la Dirección General del Catastro.
- [TRLRHL 76] no formalizado: las declaraciones y comunicaciones ante el Catastro Inmobiliario se
  remiten al texto refundido de la Ley del Catastro Inmobiliario.
- [TRLRHL 77] no formalizado: la gestión tributaria del IBI, la agrupación de cuotas y el padrón son
  reglas de procedimiento.
- [TRLRHL 79] no formalizado: el concepto material de actividad económica y el contenido de las tarifas
  se remiten al real decreto legislativo que las aprueba.
- [TRLRHL 80] no formalizado: la prueba del ejercicio de la actividad por cualquier medio admisible en
  derecho no establece una regla de cálculo.
- [TRLRHL 85] no formalizado en parte: se formaliza que las cuotas provinciales y nacionales no
  soportan el coeficiente de situación ni el recargo provincial ([TRLRHL 85.3]); las bases de las
  tarifas —incluido el tope del 15 % del beneficio medio presunto— las fija el real decreto
  legislativo que aprueba las tarifas, que no es la norma de este módulo, y tampoco se formaliza el
  reparto de cuotas entre municipios.
- [TRLRHL 88.1.a)] no formalizado: la bonificación de las cooperativas se remite a la Ley 20/1990 sobre
  Régimen Fiscal de las Cooperativas.
- [TRLRHL 89.3] no formalizado: el devengo por cada actuación aislada en los espectáculos con cuotas
  establecidas así, y las declaraciones que hay que presentar, se remiten a la forma reglamentaria.
- [TRLRHL 90] no formalizado en parte: se formaliza que el IAE admite autoliquidación ([TRLRHL 90.4]);
  la matrícula, las declaraciones censales y las variaciones son reglas de gestión censal.
- [TRLRHL 91] no formalizado: la competencia de la Administración tributaria del Estado para la gestión
  censal y la inspección son reglas orgánicas.
- [TRLRHL 95.2] no formalizado: la habilitación a la Ley de Presupuestos Generales del Estado para
  modificar el cuadro de cuotas es una regla de competencia normativa; el módulo fija las cuantías
  vigentes ([TRLRHL 95.1]).
- [TRLRHL 95.3] no formalizado: el concepto de las diversas clases de vehículos y las reglas de
  aplicación de las tarifas se remiten al reglamento; se reciben como la clase `ClaseVehiculo` y la
  magnitud de [TRLRHL 95.1].
- [TRLRHL 95.5] no formalizado: que sin coeficiente municipal el impuesto se exija con arreglo a las
  cuotas del cuadro es el caso por defecto de la ordenanza; el coeficiente se recibe como parámetro de
  `cuotaIVTMConCoeficiente` ([TRLRHL 95.4]), de modo que el supuesto no añade una regla de cálculo
  propia.
- [TRLRHL 97] no formalizado: la atribución de la gestión al ayuntamiento del domicilio del permiso de
  circulación es una regla de competencia.
- [TRLRHL 98] no formalizado en parte: se formaliza que el IVTM admite autoliquidación ([TRLRHL 98.1]);
  el instrumento acreditativo del pago se remite a la ordenanza.
- [TRLRHL 99] no formalizado: la justificación del pago ante la Administración es un deber formal.
- [TRLRHL 103.3] no formalizado: la deducción de la tasa por licencia urbanística se remite a la
  ordenanza y se recibe como parámetro.
- [TRLRHL 103.4] no formalizado en parte: se formaliza que el ICIO admite autoliquidación
  ([TRLRHL 103.4], y lo mismo el IAE en el art. 90.4, el IVTM en el art. 98.1 y el IIVTNU en el art.
  110.4, frente al IBI); los requisitos del régimen se remiten a la ordenanza.
- [TRLRHL 103.5] no formalizado: la gestión conjunta con la tasa por licencia es una regla de
  organización administrativa.
- [TRLRHL 105.1.c)] no formalizado en parte: se formaliza la exención de la dación en pago y de las
  ejecuciones hipotecarias de la vivienda habitual; el concepto de unidad familiar se remite a la Ley
  35/2006 del IRPF.
- [TRLRHL 108.6] no formalizado: los restantes aspectos sustantivos y formales de las bonificaciones se
  remiten a la ordenanza fiscal.
- [TRLRHL 109.2] no formalizado en parte: se formaliza el derecho a la devolución y su plazo de cinco
  años; la remisión al art. 1.295 del Código Civil sobre efectos lucrativos no se modela.
- [TRLRHL 110.1] no formalizado: el contenido de la declaración se remite a la ordenanza.
- [TRLRHL 110.3] no formalizado: el deber de acompañar el documento del acto o contrato es formal.
- [TRLRHL 110.4] no formalizado en parte: se formaliza que el IIVTNU admite autoliquidación
  ([TRLRHL 110.4]); las facultades de comprobación se remiten a la Ley 58/2003 General Tributaria.
- [TRLRHL 110.5] no formalizado: la notificación íntegra de las liquidaciones es un deber de
  procedimiento.
- [TRLRHL 110.6] no formalizado: el deber de comunicación del donante o del adquirente en los supuestos
  del art. 106 es formal.
- [TRLRHL 110.7] no formalizado: la remisión trimestral de los índices notariales y la advertencia a los
  comparecientes son deberes de colaboración.
- [TRLRHL 110.8] no formalizado: la colaboración entre administraciones tributarias para aplicar los
  arts. 104.5 y 107.5 se remite al art. 8 y a convenios.
-/

namespace LeyEspanola.HaciendasLocales.TributosLocales

open LeyEspanola.HaciendasLocales

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Arts. 107.4: ¿el «coeficiente anual» que se prorratea cuando el período de generación es inferior
  a un año es el de la fila de un año (0,16)? `true` = sí, y por tanto el prorrateo es 0,16 × meses /
  12 (lectura adoptada); `false` = se aplica directamente el 0,17 de la fila «inferior a 1 año».
  Caso: siete meses completos de tenencia: con `true` el coeficiente son 933 puntos básicos y con
  `false` 1700.
  Fuente: TRLRHL art. 107.4, párrafos tercero y cuarto y cuadro de coeficientes, texto consolidado
  BOE-A-2004-4214. -/
  prorrateoMenosDeUnAnioSobreElCoeficienteDeUnAnio : Bool := true
  /-- Art. 72.4 bis: ¿los «hasta 50 puntos porcentuales adicionales» de los titulares de varios
  inmuebles desocupados se suman al tramo que corresponda? `true` = sí, con un máximo del 150 % de la
  cuota líquida (lectura adoptada); `false` = el máximo es el tramo del 100 %.
  Caso: titular de cuatro inmuebles desocupados más de tres años en un municipio no tensionado: con
  `true` el recargo máximo es 15000 puntos básicos y con `false` 10000.
  Fuente: TRLRHL art. 72.4 bis, párrafos tercero y cuarto, texto consolidado BOE-A-2004-4214. -/
  recargoDesocupadosAcumulaLosCincuentaPuntos : Bool := true
  /-- Art. 96.3: ¿el trimestre natural en que se produce la primera adquisición del vehículo cuenta
  para el prorrateo de la cuota? `true` = sí, como en el alta del IAE (lectura adoptada); `false` = no
  cuenta y se prorratean solo los trimestres restantes.
  Caso: vehículo adquirido en el segundo trimestre y cuota anual de 100 euros: con `true` se prorratean
  3 trimestres (75 euros) y con `false` 2 (50 euros).
  Fuente: TRLRHL arts. 96.3 y 89.2, texto consolidado BOE-A-2004-4214. -/
  prorrateoIVTMIncluyeElTrimestreDeLaPrimeraAdquisicion : Bool := true

/-! ## Auxiliares aritméticos y de fechas -/

/-- Un porcentaje que no pasa del 100 % nunca excede la base sobre la que se aplica. -/
theorem aplicarPuntosBasicos_le_base (x pb : PuntosBasicos) (h : pb ≤ 10000) :
    aplicarPuntosBasicos x pb ≤ x := by
  unfold aplicarPuntosBasicos
  have h1 : x * pb ≤ x * 10000 := Nat.mul_le_mul_left x h
  have h2 : x * pb / 10000 ≤ x * 10000 / 10000 := Nat.div_le_div_right h1
  have h3 : x * 10000 / 10000 = x := by
    rw [Nat.mul_comm x 10000]
    exact Nat.mul_div_cancel_left x (by decide : 0 < 10000)
  rwa [h3] at h2

/-- Aplicar un porcentaje crece con la base. -/
theorem aplicarPuntosBasicos_mono (a b pb : PuntosBasicos) (h : a ≤ b) :
    aplicarPuntosBasicos a pb ≤ aplicarPuntosBasicos b pb := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_right pb h)

/-- Aplicar el 100 % devuelve la base: no hay merma. -/
theorem aplicarPuntosBasicos_cien (x : Centimos) : aplicarPuntosBasicos x 10000 = x := by
  unfold aplicarPuntosBasicos
  rw [Nat.mul_comm]
  exact Nat.mul_div_cancel_left x (by decide : 0 < 10000)

/-- Restar truncando a cero da cero exactamente cuando el sustraendo no baja del minuendo. -/
theorem restarTruncado_eq_zero {a b : Centimos} (h : a ≤ b) : restarTruncado a b = 0 :=
  Nat.sub_eq_zero_of_le h

/-- Restar truncando a cero nunca aumenta el importe. -/
theorem restarTruncado_le (a b : Centimos) : restarTruncado a b ≤ a :=
  Nat.sub_le a b

/-- Importe de una fecha a efectos de plazos del articulado (mes y día). -/
structure Fecha where
  /-- Mes del año, de 1 a 12. -/
  mes : Nat
  /-- Día del mes. -/
  dia : Nat
  deriving Repr, DecidableEq

/-- ¿Es la fecha `a` anterior a la fecha `b` comparando primero el mes y luego el día? -/
def Fecha.antesDe (a b : Fecha) : Bool :=
  if a.mes = b.mes then a.dia < b.dia else a.mes < b.mes

/-- [TRLRHL 72.6] Los tipos de gravamen del IBI se aprueban provisionalmente antes del 1 de julio del
año anterior a aquel en que han de surtir efecto. -/
def fechaLimiteTiposIBI : Fecha := { mes := 7, dia := 1 }

example : Fecha.antesDe { mes := 6, dia := 30 } fechaLimiteTiposIBI = true := by decide
example : Fecha.antesDe { mes := 7, dia := 1 } fechaLimiteTiposIBI = false := by decide

/-! ## Art. 59: los cinco impuestos municipales -/

/-- [TRLRHL 59.1] [TRLRHL 59.2] Los cinco impuestos municipales del Título II. -/
inductive ImpuestoMunicipal where
  /-- [TRLRHL 59.1.a)] Impuesto sobre Bienes Inmuebles. -/
  | ibi
  /-- [TRLRHL 59.1.b)] Impuesto sobre Actividades Económicas. -/
  | iae
  /-- [TRLRHL 59.1.c)] Impuesto sobre Vehículos de Tracción Mecánica. -/
  | ivtm
  /-- [TRLRHL 59.2] Impuesto sobre Construcciones, Instalaciones y Obras. -/
  | icio
  /-- [TRLRHL 59.2] Impuesto sobre el Incremento de Valor de los Terrenos de Naturaleza Urbana. -/
  | iivtnu
  deriving Repr, DecidableEq

/-- [TRLRHL 59.1] [TRLRHL 59.2] ¿Está el ayuntamiento obligado a exigir el impuesto? Los del apartado
1 se exigen («exigirán»); los del apartado 2 solo si el ayuntamiento los establece («podrán establecer
y exigir»). -/
def Obligatorio : ImpuestoMunicipal → Prop
  | .ibi | .iae | .ivtm => True
  | .icio | .iivtnu => False

instance : DecidablePred Obligatorio := fun i => by
  cases i <;> simp only [Obligatorio] <;> infer_instance

/-- [TRLRHL 59.2] [TRLRHL 15.1] ¿Hace falta acuerdo de imposición y ordenanza fiscal para exigirlo?
Solo para los potestativos. -/
def RequiereAcuerdoDeEstablecimiento : ImpuestoMunicipal → Bool
  | .ibi | .iae | .ivtm => false
  | .icio | .iivtnu => true

/-- [TRLRHL 60] [TRLRHL 78.1] [TRLRHL 92.1] [TRLRHL 100.1] [TRLRHL 104.1] ¿Es un tributo directo? El
ICIO es el único indirecto de los cinco. -/
def Directo : ImpuestoMunicipal → Bool
  | .icio => false
  | .ibi | .iae | .ivtm | .iivtnu => true

/-- [TRLRHL 60] [TRLRHL 78.1] El carácter real solo lo predica el texto del IBI y del IAE; de los demás
no se pronuncia, y el modelo no afirma lo que la ley no dice (`none`). -/
def CaracterReal : ImpuestoMunicipal → Option Bool
  | .ibi => some true
  | .iae => some true
  | .ivtm => none
  | .icio => none
  | .iivtnu => none

/-- [TRLRHL 59] Primer artículo de la subsección que regula cada impuesto. -/
def primerArticulo : ImpuestoMunicipal → Nat
  | .ibi => 60
  | .iae => 78
  | .ivtm => 92
  | .icio => 100
  | .iivtnu => 104

/-- [TRLRHL 59] Último artículo de la subsección que regula cada impuesto. -/
def ultimoArticulo : ImpuestoMunicipal → Nat
  | .ibi => 77
  | .iae => 91
  | .ivtm => 99
  | .icio => 103
  | .iivtnu => 110

example : Obligatorio .ibi := by decide
example : ¬ Obligatorio .icio := by decide
example : ¬ Obligatorio .iivtnu := by decide
example : RequiereAcuerdoDeEstablecimiento .ivtm = false := by decide
example : RequiereAcuerdoDeEstablecimiento .iivtnu = true := by decide
example : Directo .icio = false := by decide
example : CaracterReal .ibi = some true := by decide
example : CaracterReal .ivtm = none := by decide
example : primerArticulo .iivtnu = 104 := by decide
example : ultimoArticulo .ibi = 77 := by decide

/-- [TRLRHL 59.1] [TRLRHL 59.2] El acuerdo de establecimiento solo hace falta para los impuestos
potestativos: ninguno de los obligatorios lo requiere. -/
theorem el_acuerdo_solo_hace_falta_para_los_potestativos (i : ImpuestoMunicipal)
    (h : RequiereAcuerdoDeEstablecimiento i = true) : ¬ Obligatorio i := by
  cases i <;> simp_all [RequiereAcuerdoDeEstablecimiento, Obligatorio]

/-- [TRLRHL 59.1] Los tres impuestos que los ayuntamientos exigirán. -/
def obligatorios : List ImpuestoMunicipal := [.ibi, .iae, .ivtm]

/-- [TRLRHL 59.2] Los impuestos que el ayuntamiento puede establecer y exigir. -/
def potestativos : List ImpuestoMunicipal := [.icio, .iivtnu]

/-- [TRLRHL 59.1] [TRLRHL 59.2] Son tres los impuestos obligatorios y dos los potestativos, y ninguno
está en las dos listas. -/
theorem los_obligatorios_son_tres_y_los_potestativos_dos :
    obligatorios.length = 3 ∧ potestativos.length = 2 ∧
      ∀ i ∈ obligatorios, ∀ j ∈ potestativos, i ≠ j := by
  refine ⟨by decide, by decide, ?_⟩
  intro i hi j hj
  simp only [obligatorios, List.mem_cons, List.not_mem_nil, or_false] at hi
  simp only [potestativos, List.mem_cons, List.not_mem_nil, or_false] at hj
  rcases hi with rfl | rfl | rfl <;> rcases hj with rfl | rfl <;> simp

/-- [TRLRHL 100.1] El ICIO es el único de los cinco tributos que la ley califica de indirecto. -/
theorem el_icio_es_el_unico_indirecto (i : ImpuestoMunicipal) (h : Directo i = false) :
    i = .icio := by
  cases i <;> simp_all [Directo]

/-- [TRLRHL 59] Las cinco subsecciones del Título II no se solapan: cada impuesto tiene su arco de
artículos y ninguno invade el de otro. -/
theorem las_subsecciones_no_se_solapan (i j : ImpuestoMunicipal) (h : i ≠ j) :
    ultimoArticulo i < primerArticulo j ∨ ultimoArticulo j < primerArticulo i := by
  rcases i <;> rcases j <;> simp_all [primerArticulo, ultimoArticulo]

/-! ## Arts. 60-61: naturaleza, hecho imponible y no sujeciones del IBI -/

/-- [TRLRHL 61.3] Las tres clases de bienes inmuebles a efectos del IBI, según las normas reguladoras
del Catastro Inmobiliario. -/
inductive ClaseInmueble where
  /-- Inmueble urbano. -/
  | urbano
  /-- Inmueble rústico. -/
  | rustico
  /-- Inmueble de características especiales. -/
  | caracteristicasEspeciales
  deriving Repr, DecidableEq

/-- [TRLRHL 61.1] Los derechos sobre el inmueble cuyo título constituye el hecho imponible, en el orden
en que los enumera el apartado 1. -/
inductive DerechoTitularidad where
  /-- [TRLRHL 61.1.a)] Concesión administrativa sobre el inmueble o sobre los servicios públicos a que
  esté afecto. -/
  | concesionAdministrativa
  /-- [TRLRHL 61.1.b)] Derecho real de superficie. -/
  | derechoRealDeSuperficie
  /-- [TRLRHL 61.1.c)] Derecho real de usufructo. -/
  | derechoRealDeUsufructo
  /-- [TRLRHL 61.1.d)] Derecho de propiedad. -/
  | derechoDePropiedad
  deriving Repr, DecidableEq

/-- [TRLRHL 61.1] El orden de prelación del apartado 1, que es el de su enumeración. -/
def prelacionDerechos : List DerechoTitularidad :=
  [.concesionAdministrativa, .derechoRealDeSuperficie, .derechoRealDeUsufructo, .derechoDePropiedad]

/-- [TRLRHL 61.1] Posición de cada derecho en el orden legal: 1 es el preferente. -/
def rangoDerecho : DerechoTitularidad → Nat
  | .concesionAdministrativa => 1
  | .derechoRealDeSuperficie => 2
  | .derechoRealDeUsufructo => 3
  | .derechoDePropiedad => 4

/-- [TRLRHL 61.1] Los derechos que un mismo sujeto ostenta sobre el inmueble. -/
structure Titularidades where
  /-- Ostenta una concesión administrativa ([TRLRHL 61.1.a)]). -/
  concesionAdministrativa : Bool := false
  /-- Ostenta un derecho real de superficie ([TRLRHL 61.1.b)]). -/
  derechoRealDeSuperficie : Bool := false
  /-- Ostenta un derecho real de usufructo ([TRLRHL 61.1.c)]). -/
  derechoRealDeUsufructo : Bool := false
  /-- Ostenta el derecho de propiedad ([TRLRHL 61.1.d)]). -/
  derechoDePropiedad : Bool := false
  /-- [TRLRHL 61.2] En los bienes de características especiales, la concesión no agota la extensión
  superficial del inmueble: también se realiza el hecho imponible por la propiedad de la parte no
  afectada. -/
  concesionNoAgotaLaSuperficie : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 61.1] [TRLRHL 61.2] El derecho por el que se realiza el hecho imponible: el primero de los
concurrentes en el orden del apartado 1. `none` = el inmueble no está sujeto. -/
def DerechoGravado (t : Titularidades) : Option DerechoTitularidad :=
  if t.concesionAdministrativa then some .concesionAdministrativa
  else if t.derechoRealDeSuperficie then some .derechoRealDeSuperficie
  else if t.derechoRealDeUsufructo then some .derechoRealDeUsufructo
  else if t.derechoDePropiedad then some .derechoDePropiedad
  else none

/-- [TRLRHL 61.2] ¿Está el inmueble sujeto al IBI por ostentar el sujeto algún derecho de los del
apartado 1? -/
def SujetoIBI (t : Titularidades) : Prop := (DerechoGravado t).isSome = true

instance (t : Titularidades) : Decidable (SujetoIBI t) := by
  unfold SujetoIBI
  infer_instance

/-- [TRLRHL 61.2] Los derechos por los que se grava el inmueble: la regla general es que solo uno, el
preferente; en los BICE cuya concesión no agota la superficie, la concesión y la propiedad sobre la
parte no afectada. -/
def DerechosGravados (clase : ClaseInmueble) (t : Titularidades) : List DerechoTitularidad :=
  match DerechoGravado t with
  | none => []
  | some d =>
      if clase = .caracteristicasEspeciales ∧ d = .concesionAdministrativa ∧
        t.concesionNoAgotaLaSuperficie then
        [.concesionAdministrativa, .derechoDePropiedad]
      else [d]

example : DerechoGravado ⟨true, false, false, true, false⟩ =
    some .concesionAdministrativa := by decide
example : DerechoGravado ⟨false, true, true, true, false⟩ = some .derechoRealDeSuperficie := by decide
example : DerechoGravado ⟨false, false, true, true, false⟩ = some .derechoRealDeUsufructo := by decide
example : DerechoGravado ⟨false, false, false, true, false⟩ = some .derechoDePropiedad := by decide
example : DerechoGravado ⟨false, false, false, false, false⟩ = none := by decide
example : SujetoIBI ⟨false, false, false, true, false⟩ := by decide
example : ¬ SujetoIBI ⟨false, false, false, false, false⟩ := by decide
example : DerechosGravados .caracteristicasEspeciales ⟨true, false, false, true, true⟩ =
    [.concesionAdministrativa, .derechoDePropiedad] := by decide
example : DerechosGravados .urbano ⟨true, false, false, true, false⟩ =
    [.concesionAdministrativa] := by decide

/-- [TRLRHL 61.2] La concesión desplaza a los demás derechos: quien es concesionario no lo es por el
derecho de propiedad, y por eso el inmueble no vuelve a gravarse por las restantes modalidades. -/
theorem la_concesion_desplaza_a_la_propiedad (t : Titularidades)
    (h : t.concesionAdministrativa = true) :
    DerechoGravado t = some .concesionAdministrativa := by
  unfold DerechoGravado
  rw [ite_eq_left (by simp [h])]

/-- [TRLRHL 61.2] Sin concesión, el derecho real de superficie se impone al usufructo y a la
propiedad. -/
theorem la_superficie_se_impone_al_usufructo_y_a_la_propiedad (t : Titularidades)
    (hc : t.concesionAdministrativa = false) (h : t.derechoRealDeSuperficie = true) :
    DerechoGravado t = some .derechoRealDeSuperficie := by
  unfold DerechoGravado
  rw [ite_eq_right (by simp [hc]), ite_eq_left (by simp [h])]

/-- [TRLRHL 61.2] Ostentando solo el derecho de propiedad, el hecho imponible se realiza por él. -/
theorem solo_la_propiedad_grava_por_la_propiedad (t : Titularidades)
    (hc : t.concesionAdministrativa = false) (hs : t.derechoRealDeSuperficie = false)
    (hu : t.derechoRealDeUsufructo = false) (h : t.derechoDePropiedad = true) :
    DerechoGravado t = some .derechoDePropiedad := by
  unfold DerechoGravado
  rw [ite_eq_right (by simp [hc]), ite_eq_right (by simp [hs]), ite_eq_right (by simp [hu]),
    ite_eq_left (by simp [h])]

/-- [TRLRHL 61.2] La prelación es excluyente: realizado el hecho imponible por la concesión, no se
realiza además por el derecho de superficie. -/
theorem la_prelacion_es_excluyente (t : Titularidades) (h : t.concesionAdministrativa = true) :
    DerechoGravado t ≠ some .derechoRealDeSuperficie := by
  rw [la_concesion_desplaza_a_la_propiedad t h]
  simp

/-- [TRLRHL 61.2] En los BICE con concesión que no agota la superficie se gravan dos derechos: la
concesión por lo concedido y la propiedad por la parte no afectada. -/
theorem la_concesion_que_no_agota_la_superficie_grava_tambien_la_propiedad (t : Titularidades)
    (hc : t.concesionAdministrativa = true) (hn : t.concesionNoAgotaLaSuperficie = true) :
    DerechosGravados .caracteristicasEspeciales t =
      [.concesionAdministrativa, .derechoDePropiedad] := by
  unfold DerechosGravados
  rw [la_concesion_desplaza_a_la_propiedad t hc]
  simp [hn]

/-- [TRLRHL 61.2] En los inmuebles urbanos y rústicos la prelación no admite excepción: solo grava un
derecho aunque la concesión no agote la superficie. -/
theorem en_los_urbanos_grava_solo_el_derecho_preferente (t : Titularidades)
    (hc : t.concesionAdministrativa = true) :
    (DerechosGravados .urbano t).length = 1 := by
  unfold DerechosGravados
  rw [la_concesion_desplaza_a_la_propiedad t hc]
  simp

/-- [TRLRHL 61.1] El rango de la concesión es el primero de los cuatro. -/
theorem la_concesion_es_el_primero : ∀ d ∈ prelacionDerechos, rangoDerecho d ≤ 4 := by
  intro d hd
  rcases d <;> simp_all [prelacionDerechos, rangoDerecho]

/-! ### Arts. 61.5 y 62: no sujeciones y exenciones del IBI -/

/-- [TRLRHL 61.5.a)] Las carreteras, caminos, demás vías terrestres y bienes del dominio público
marítimo-terrestre e hidráulico no están sujetos si son de aprovechamiento público y gratuito; si no lo
son, el inmueble queda sujeto. -/
def NoSujetoPorViaTerrestre (aprovechamientoPublicoYGratuito : Bool) : Prop :=
  aprovechamientoPublicoYGratuito = true

instance (b : Bool) : Decidable (NoSujetoPorViaTerrestre b) := by
  unfold NoSujetoPorViaTerrestre
  infer_instance

/-- [TRLRHL 61.5.b)] Los tres bienes inmuebles del municipio en que estén enclavados a los que alcanza
la no sujeción. -/
inductive BienMunicipalNoSujeto where
  /-- Bien de dominio público afecto a uso público. -/
  | dominioPublicoAfectoAUsoPublico
  /-- Bien de dominio público afecto a un servicio público gestionado directamente por el
  ayuntamiento. -/
  | dominioPublicoServicioPublicoDirecto
  /-- Bien patrimonial del municipio. -/
  | patrimonial
  deriving Repr, DecidableEq

/-- [TRLRHL 61.5.b)] Los tres bienes municipales están no sujetos, pero la excepción común es la
cesión a terceros mediante contraprestación: entonces sí están sujetos. -/
def NoSujetoBienMunicipal (_b : BienMunicipalNoSujeto)
    (cedidoATercerosConContraprestacion : Bool) : Prop :=
  cedidoATercerosConContraprestacion = false

instance (b : BienMunicipalNoSujeto) (c : Bool) : Decidable (NoSujetoBienMunicipal b c) := by
  unfold NoSujetoBienMunicipal
  infer_instance

/-- [TRLRHL 62.1] [TRLRHL 62.2] Las exenciones del IBI. -/
inductive ExencionIBI where
  /-- [TRLRHL 62.1.a)] Inmuebles del Estado, comunidades autónomas o entidades locales afectos
  directamente a la seguridad ciudadana y a los servicios educativos y penitenciarios, y los del
  Estado afectos a la defensa nacional. -/
  | estadoAfectoAServiciosPublicos
  /-- [TRLRHL 62.1.b)] Bienes comunales y montes vecinales en mano común. -/
  | bienesComunales
  /-- [TRLRHL 62.1.c)] Inmuebles de la Iglesia Católica y de las confesiones no católicas legalmente
  reconocidas. -/
  | confesionales
  /-- [TRLRHL 62.1.d)] Inmuebles de la Cruz Roja Española. -/
  | cruzRoja
  /-- [TRLRHL 62.1.e)] Inmuebles de convenios internacionales y, con reciprocidad, de Gobiernos
  extranjeros. -/
  | conveniosInternacionales
  /-- [TRLRHL 62.1.f)] Montes poblados con especies de crecimiento lento cuyo principal
  aprovechamiento sea la madera o el corcho. -/
  | montesCrecimientoLento
  /-- [TRLRHL 62.1.g)] Terrenos ocupados por líneas de ferrocarril y los edificios enclavados en ellos
  dedicados al servicio de la explotación. -/
  | terrenosFerrocarril
  /-- [TRLRHL 62.2.a)] Bienes destinados a la enseñanza por centros acogidos al régimen de concierto
  educativo, en cuanto a la superficie afectada. -/
  | ensenanzaConcertada
  /-- [TRLRHL 62.2.b)] Monumento o jardín histórico declarado e inscrito en el registro general del
  Patrimonio Histórico Español. -/
  | bienInteresCultural
  /-- [TRLRHL 62.2.c)] Superficie de montes con repoblaciones forestales o regeneración de masas
  arboladas sujetas a proyecto de ordenación. -/
  | repoblacionForestal
  deriving Repr, DecidableEq

/-- [TRLRHL 62.2] ¿La exención es de las que se conceden «previa solicitud»? Las del apartado 1 son de
oficio; las del apartado 2, rogadas. -/
def ExencionRogadaIBI : ExencionIBI → Bool
  | .ensenanzaConcertada | .bienInteresCultural | .repoblacionForestal => true
  | .estadoAfectoAServiciosPublicos | .bienesComunales | .confesionales | .cruzRoja
  | .conveniosInternacionales | .montesCrecimientoLento | .terrenosFerrocarril => false

/-- [TRLRHL 62.1] [TRLRHL 62.2] ¿Está exento el inmueble? `supuesto` es la exención que concurre (o
`none`) y `solicitada` indica si el interesado ha instado la de los supuestos rogados. -/
def ExentoIBI (supuesto : Option ExencionIBI) (solicitada : Bool) : Prop :=
  match supuesto with
  | none => False
  | some e => ExencionRogadaIBI e = false ∨ solicitada = true

instance (s : Option ExencionIBI) (r : Bool) : Decidable (ExentoIBI s r) := by
  unfold ExentoIBI
  split <;> infer_instance

example : ExentoIBI (some .cruzRoja) false := by decide
example : ¬ ExentoIBI (some .bienInteresCultural) false := by decide
example : ExentoIBI (some .bienInteresCultural) true := by decide
example : ¬ ExentoIBI (none : Option ExencionIBI) true := by decide
example : ExencionRogadaIBI .bienesComunales = false := by decide

/-- [TRLRHL 62.2, párrafo final] Los bienes declarados de interés cultural que estén afectos a una
explotación económica solo quedan exentos si les alcanza la exención del régimen fiscal de las
entidades sin fines lucrativos o si la sujeción recae sobre el Estado, las comunidades autónomas o las
entidades locales y sus organismos autónomos. -/
structure BienInteresCultural where
  /-- El inmueble está afecto a una explotación económica. -/
  afectoAExplotacionEconomica : Bool := false
  /-- Le resulta de aplicación alguno de los supuestos de exención de la Ley 49/2002. -/
  exencionLey492002 : Bool := false
  /-- La sujeción a título de contribuyente recae sobre el Estado, las comunidades autónomas, las
  entidades locales o sus organismos autónomos. -/
  contribuyentePublico : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 62.2, párrafo final] ¿Queda exento el bien de interés cultural pese a estar afecto a
explotación económica? -/
def BienInteresCulturalExento (b : BienInteresCultural) : Prop :=
  b.afectoAExplotacionEconomica = false ∨ b.exencionLey492002 = true ∨ b.contribuyentePublico = true

instance (b : BienInteresCultural) : Decidable (BienInteresCulturalExento b) := by
  unfold BienInteresCulturalExento
  infer_instance

example : BienInteresCulturalExento ⟨false, false, false⟩ := by decide
example : BienInteresCulturalExento ⟨true, true, false⟩ := by decide
example : ¬ BienInteresCulturalExento ⟨true, false, false⟩ := by decide

/-- [TRLRHL 62.2, párrafo final] Un bien de interés cultural afecto a explotación económica y sin
ninguna de las dos salvedades no está exento: la afectación económica levanta la exención. -/
theorem el_bic_afecto_a_explotacion_sin_salvedad_no_esta_exento (b : BienInteresCultural)
    (h : b.afectoAExplotacionEconomica = true) (h2 : b.exencionLey492002 = false)
    (h3 : b.contribuyentePublico = false) : ¬ BienInteresCulturalExento b := by
  unfold BienInteresCulturalExento
  simp [h, h2, h3]

/-- [TRLRHL 62.2] La exención rogada no se aplica de oficio: sin solicitud del interesado el inmueble
de interés cultural sigue sujeto. -/
theorem la_exencion_rogada_exige_solicitud (e : ExencionIBI) (h : ExencionRogadaIBI e = true) :
    ¬ ExentoIBI (some e) false := by
  unfold ExentoIBI
  simp [h]

/-- [TRLRHL 62.1] Las exenciones de oficio no dependen de solicitud alguna. -/
theorem las_exenciones_de_oficio_no_necesitan_solicitud (e : ExencionIBI)
    (h : ExencionRogadaIBI e = false) : ExentoIBI (some e) false := by
  unfold ExentoIBI
  simp [h]

/-- [TRLRHL 61.5.a)] Un vial de aprovechamiento público y gratuito no está sujeto; el que no lo es
—porque se explota con contraprestación— sí queda sujeto. -/
theorem el_vial_que_no_es_gratuito_queda_sujeto :
    NoSujetoPorViaTerrestre true ∧ ¬ NoSujetoPorViaTerrestre false := by
  refine ⟨by decide, by decide⟩

/-- [TRLRHL 61.5.b)] La cesión a terceros mediante contraprestación retira la no sujeción de los tres
bienes municipales de la letra b): sin cesión no hay sujeción, con cesión sí. -/
theorem el_bien_municipal_cedido_con_contraprestacion_queda_sujeto (b : BienMunicipalNoSujeto) :
    NoSujetoBienMunicipal b false ∧ ¬ NoSujetoBienMunicipal b true := by
  simp [NoSujetoBienMunicipal]

/-! ### Arts. 63-64: sujeto pasivo, concesionarios de BICE y cotitulares -/

/-- [TRLRHL 62.3] [TRLRHL 62.4] Las exenciones que pueden regular las ordenanzas fiscales: la de los bienes
de los centros sanitarios de titularidad pública y la de los inmuebles rústicos y urbanos cuya cuota líquida
no supere la cuantía que la ordenanza determine por razones de eficiencia y economía en la gestión
recaudatoria. -/
inductive ExencionPotestativaIBI where
  /-- [TRLRHL 62.3] Bienes de los centros sanitarios de titularidad pública afectados a sus fines
  específicos. -/
  | centrosSanitariosPublicos
  /-- [TRLRHL 62.4] Inmuebles cuya cuota líquida no supere la cuantía fijada por la ordenanza. -/
  | cuotaLiquidaInferiorALaDelimitada
  deriving Repr, DecidableEq

/-- [TRLRHL 62.3] [TRLRHL 62.4] ¿Está exento el inmueble por una de las exenciones que regula la
ordenanza? -/
def ExentoPorLaOrdenanza : Option ExencionPotestativaIBI → Prop
  | none => False
  | some _ => True

instance (e : Option ExencionPotestativaIBI) : Decidable (ExentoPorLaOrdenanza e) := by
  unfold ExentoPorLaOrdenanza
  split <;> infer_instance

example : ExentoPorLaOrdenanza (some .centrosSanitariosPublicos) := by decide
example : ¬ ExentoPorLaOrdenanza (none : Option ExencionPotestativaIBI) := by decide

/-- [TRLRHL 63.1, párrafo 2.º] Cuota de cada concesionario de un bien de características especiales: la
parte del valor catastral que corresponda a la superficie concedida, aplicada a la cuota del
inmueble. -/
def cuotaDelConcesionario (cuotaInmueble valorCatastralSuperficie valorCatastralTotal : Centimos) :
    Centimos :=
  aplicarPuntosBasicos cuotaInmueble (valorCatastralSuperficie * 10000 / valorCatastralTotal)

/-- [TRLRHL 63.1, párrafo 3.º] [TRLRHL 101.2] ¿Puede el sustituto repercutir en el contribuyente la
cuota satisfecha? En el IBI el ente público sustituto de los BICE no puede; en el ICIO el sustituto
sí. -/
def PuedeRepercutir : ImpuestoMunicipal → Bool
  | .ibi => false
  | .iae | .ivtm | .icio | .iivtnu => true

/-- [TRLRHL 64.2] Situación de un cotitular de una entidad del art. 35.4 de la LGT: si figura inscrito
en el Catastro Inmobiliario y su participación. -/
structure Cotitular where
  /-- Figura inscrito como cotitular en el Catastro Inmobiliario. -/
  inscritoEnElCatastro : Bool := false
  /-- Participación en la titularidad, en puntos básicos del total. -/
  participacion : PuntosBasicos := 0
  deriving Repr, DecidableEq

/-- [TRLRHL 64.2] Responsabilidad solidaria de cada cotitular: en proporción a su participación si
figura inscrito y, de no figurar, por partes iguales en todo caso. -/
def ResponsabilidadCotitular (c : Cotitular) (cuota numCotitulares : Centimos) : Centimos :=
  if c.inscritoEnElCatastro then aplicarPuntosBasicos cuota c.participacion
  else cuota / numCotitulares

example : cuotaDelConcesionario 1000000 6000000 20000000 = 300000 := by decide
example : PuedeRepercutir .ibi = false := by decide
example : PuedeRepercutir .icio = true := by decide
example :
    ResponsabilidadCotitular ⟨true, 5000⟩ 1000000 2 = 500000 := by decide
example :
    ResponsabilidadCotitular ⟨false, 9000⟩ 1000000 3 = 333333 := by decide

/-- [TRLRHL 63.1, párrafo 3.º] [TRLRHL 101.2] El sustituto del IBI de los BICE no puede repercutir la
cuota, a diferencia del sustituto del ICIO. -/
theorem el_sustituto_del_ibi_no_repercute_y_el_del_icio_si :
    PuedeRepercutir .ibi = false ∧ PuedeRepercutir .icio = true := by decide

/-- [TRLRHL 64.2] El cotitular no inscrito responde por partes iguales aunque su participación sea del
90 %: la falta de inscripción desplaza la regla de la proporción. -/
theorem el_cotitular_no_inscrito_responde_por_partes_iguales (c : Cotitular)
    (cuota numCotitulares : Centimos) (h : c.inscritoEnElCatastro = false) :
    ResponsabilidadCotitular c cuota numCotitulares = cuota / numCotitulares := by
  unfold ResponsabilidadCotitular
  rw [ite_eq_right (by simp [h])]

/-- [TRLRHL 64.2] El cotitular inscrito responde en proporción a su participación y no por partes
iguales. -/
theorem el_cotitular_inscrito_responde_en_proporcion (c : Cotitular) (cuota numCotitulares : Centimos)
    (h : c.inscritoEnElCatastro = true) :
    ResponsabilidadCotitular c cuota numCotitulares = aplicarPuntosBasicos cuota c.participacion := by
  unfold ResponsabilidadCotitular
  rw [ite_eq_left (by simp [h])]

/-! ### Arts. 65-66: base imponible y base liquidable -/

/-- [TRLRHL 65] La base imponible del IBI es el valor catastral del inmueble. -/
def baseImponibleIBI (valorCatastral : Centimos) : Centimos := valorCatastral

/-- [TRLRHL 66.1] La base liquidable es el resultado de practicar en la base imponible la reducción de
los arts. 67 a 70. -/
def baseLiquidableIBI (valorCatastral reduccion : Centimos) : Centimos :=
  restarTruncado valorCatastral reduccion

example : baseImponibleIBI 20000000 = 20000000 := by decide
example : baseLiquidableIBI 20000000 5000000 = 15000000 := by decide
example : baseLiquidableIBI 20000000 25000000 = 0 := by decide

/-- [TRLRHL 66.1] La reducción nunca hace negativa la base liquidable. -/
theorem la_base_liquidable_no_es_negativa (valorCatastral reduccion : Centimos) :
    baseLiquidableIBI valorCatastral reduccion ≤ valorCatastral :=
  restarTruncado_le valorCatastral reduccion

/-- [TRLRHL 66.1] Sin reducción, la base liquidable coincide con la base imponible. -/
theorem sin_reduccion_la_base_liquidable_es_el_valor_catastral (valorCatastral : Centimos) :
    baseLiquidableIBI valorCatastral 0 = valorCatastral := by
  unfold baseLiquidableIBI restarTruncado
  exact Nat.sub_zero valorCatastral

/-- [TRLRHL 66.1] Cuando la reducción alcanza el valor catastral, la base liquidable es cero: no hay
cuota que girar. -/
theorem la_reduccion_que_agota_el_valor_deja_la_base_en_cero (valorCatastral reduccion : Centimos)
    (h : valorCatastral ≤ reduccion) : baseLiquidableIBI valorCatastral reduccion = 0 := by
  unfold baseLiquidableIBI
  exact restarTruncado_eq_zero h

/-! ### Arts. 67-70: reducción de la base imponible por procedimientos de valoración colectiva -/

/-- [TRLRHL 67.1] [TRLRHL 67.4] Las causas por las que se altera el valor catastral de un inmueble a
efectos de la reducción. -/
inductive CausaAlteracionCatastral where
  /-- [TRLRHL 67.1.a).1.º] Primera ponencia total de valores aprobada tras el 1 de enero de 1997. -/
  | primeraPonenciaTotal
  /-- [TRLRHL 67.1.a).2.º] Sucesivas ponencias totales aprobadas una vez transcurrido el período de
  reducción. -/
  | sucesivaPonenciaTotal
  /-- [TRLRHL 67.1.b).1.º] Procedimiento de valoración colectiva de carácter general. -/
  | valoracionColectivaGeneral
  /-- [TRLRHL 67.1.b).2.º] Procedimiento de valoración colectiva de carácter parcial. -/
  | valoracionColectivaParcial
  /-- [TRLRHL 67.1.b).3.º] Procedimiento simplificado de valoración colectiva. -/
  | valoracionColectivaSimplificada
  /-- [TRLRHL 67.1.b).4.º] Inscripción mediante declaraciones, comunicaciones, solicitudes, subsanación
  de discrepancias e inspección catastral. -/
  | inscripcionPorDeclaracion
  /-- [TRLRHL 67.4] Actualización de valores catastrales por los coeficientes de las leyes de
  presupuestos generales del Estado. -/
  | actualizacionPorCoeficientes
  deriving Repr, DecidableEq

/-- [TRLRHL 67.1] [TRLRHL 67.4] ¿Procede la reducción con esta causa? La actualización por coeficientes
de las leyes de presupuestos queda fuera ([TRLRHL 67.4]); las demás causas del apartado 1, dentro. -/
def ProcedeReduccion : CausaAlteracionCatastral → Bool
  | .actualizacionPorCoeficientes => false
  | .primeraPonenciaTotal | .sucesivaPonenciaTotal | .valoracionColectivaGeneral
  | .valoracionColectivaParcial | .valoracionColectivaSimplificada
  | .inscripcionPorDeclaracion => true

/-- [TRLRHL 70.1] [TRLRHL 70.2] ¿Se inicia un nuevo período de reducción y se extingue el resto del que
se viniera aplicando? Las ponencias nuevas abren período y, entre las alteraciones del art. 67.1.b),
solo la valoración colectiva de carácter general lo reinicia; en las demás el coeficiente reductor
toma el valor del resto del municipio. -/
def IniciaNuevoPeriodo : CausaAlteracionCatastral → Bool
  | .primeraPonenciaTotal | .sucesivaPonenciaTotal | .valoracionColectivaGeneral => true
  | .valoracionColectivaParcial | .valoracionColectivaSimplificada | .inscripcionPorDeclaracion
  | .actualizacionPorCoeficientes => false

example : ProcedeReduccion .valoracionColectivaParcial = true := by decide
example : ProcedeReduccion .actualizacionPorCoeficientes = false := by decide
example : IniciaNuevoPeriodo .valoracionColectivaGeneral = true := by decide
example : IniciaNuevoPeriodo .valoracionColectivaParcial = false := by decide
example : IniciaNuevoPeriodo .inscripcionPorDeclaracion = false := by decide

/-- [TRLRHL 68.1] La reducción se aplica durante nueve años desde la entrada en vigor de los nuevos
valores catastrales. -/
def duracionReduccionIBI : Nat := 9

/-- [TRLRHL 68.3] Coeficiente reductor: 0,9 el primer año y 0,1 menos cada año hasta desaparecer.
`indice` cuenta los años de reducción desde cero —0 es el primer año de aplicación, 8 el noveno y 9 el
primero sin reducción—, de modo que el coeficiente es siempre `10000 - 1000 * (indice + 1)`. -/
def coeficienteReductorDelAnioDeReduccion (indice : Nat) : PuntosBasicos :=
  10000 - 1000 * (indice + 1)

/-- [TRLRHL 68.4] Componente individual de la reducción: la diferencia positiva entre el nuevo valor
catastral del primer ejercicio de su vigencia y el valor base. -/
def componenteIndividualIBI (valorCatastralNuevo valorBase : Centimos) : Centimos :=
  restarTruncado valorCatastralNuevo valorBase

/-- [TRLRHL 68.4, párrafo 3.º] Para los bienes de características especiales el componente individual se
mide contra el doble del valor base. -/
def componenteIndividualBICE (valorCatastralNuevo valorBase : Centimos) : Centimos :=
  restarTruncado valorCatastralNuevo (2 * valorBase)

/-- [TRLRHL 68.2] [TRLRHL 68.4] Cuantía de la reducción: el coeficiente reductor del año sobre el
componente individual del inmueble. -/
def reduccionIBI (indice : Nat) (valorCatastralNuevo valorBase : Centimos) : Centimos :=
  aplicarPuntosBasicos (componenteIndividualIBI valorCatastralNuevo valorBase)
    (coeficienteReductorDelAnioDeReduccion indice)

/-- [TRLRHL 69] El valor base de la reducción es la base liquidable del ejercicio inmediato anterior a
la entrada en vigor del nuevo valor catastral, salvo las reglas especiales de las letras a) y b). -/
def valorBaseIBI (baseLiquidableAnterior : Centimos) : Centimos := baseLiquidableAnterior

/-- [TRLRHL 67.2] En los bienes de características especiales la reducción solo procede cuando el valor
catastral de la nueva ponencia especial supera el doble del que tuviera previamente asignado. -/
def ProcedeReduccionBICE (valorCatastralNuevo valorCatastralPrevio : Centimos) : Prop :=
  2 * valorCatastralPrevio < valorCatastralNuevo

instance (n p : Centimos) : Decidable (ProcedeReduccionBICE n p) := by
  unfold ProcedeReduccionBICE
  infer_instance

/-- [TRLRHL 67.2] A falta de valor previo asignado se toma como tal el 40 % del que resulte de la nueva
ponencia. -/
def valorPrevioPorDefectoBICE (valorCatastralNuevo : Centimos) : Centimos :=
  aplicarPuntosBasicos valorCatastralNuevo 4000

example : coeficienteReductorDelAnioDeReduccion 0 = 9000 := by decide
example : coeficienteReductorDelAnioDeReduccion 1 = 8000 := by decide
example : coeficienteReductorDelAnioDeReduccion 8 = 1000 := by decide
example : coeficienteReductorDelAnioDeReduccion 9 = 0 := by decide
example : componenteIndividualIBI 20000000 15000000 = 5000000 := by decide
example : componenteIndividualIBI 15000000 20000000 = 0 := by decide
example : componenteIndividualBICE 20000000 8000000 = 4000000 := by decide
example : reduccionIBI 0 20000000 15000000 = 4500000 := by decide
example : reduccionIBI 8 20000000 15000000 = 500000 := by decide
example : reduccionIBI 9 20000000 15000000 = 0 := by decide
example : ProcedeReduccionBICE 20000000 9000000 := by decide
example : ¬ ProcedeReduccionBICE 18000000 9000000 := by decide
example : valorPrevioPorDefectoBICE 10000000 = 4000000 := by decide

/-- [TRLRHL 68.3] El coeficiente del primer año de la reducción es 0,9. -/
theorem el_primer_anio_el_coeficiente_es_nueve_decimas :
    coeficienteReductorDelAnioDeReduccion 0 = 9000 := by decide

/-- [TRLRHL 68.1] [TRLRHL 68.3] En el noveno año —el último del período de nueve— el coeficiente
reductor es 0,1: la reducción se extingue al año siguiente. -/
theorem el_ultimo_anio_del_periodo_el_coeficiente_es_una_decima (indice : Nat)
    (h : indice + 1 = duracionReduccionIBI) : coeficienteReductorDelAnioDeReduccion indice = 1000 := by
  have hd : duracionReduccionIBI = 9 := by decide
  have hi : indice = 8 := by omega
  subst hi
  decide

/-- [TRLRHL 68.3] El coeficiente reductor desaparece a partir del décimo año, porque baja 0,1 cada año
desde el 0,9 inicial. -/
theorem la_reduccion_desaparece_a_partir_del_decimo_anio (indice : Nat) (h : 9 ≤ indice) :
    coeficienteReductorDelAnioDeReduccion indice = 0 := by
  unfold coeficienteReductorDelAnioDeReduccion
  have hmul : 10000 ≤ 1000 * (indice + 1) := by
    have h1 : 1000 * 10 ≤ 1000 * (indice + 1) := Nat.mul_le_mul_left 1000 (Nat.succ_le_succ h)
    simpa using h1
  exact Nat.sub_eq_zero_of_le hmul

/-- [TRLRHL 68.3] El coeficiente reductor nunca pasa del 100 %. -/
theorem el_coeficiente_reductor_no_pasa_del_cien_por_cien (indice : Nat) :
    coeficienteReductorDelAnioDeReduccion indice ≤ 10000 :=
  Nat.sub_le 10000 (1000 * (indice + 1))

/-- [TRLRHL 68.3] El coeficiente reductor no crece con los años: es decreciente mientras dura la
reducción. -/
theorem el_coeficiente_reductor_decrece (a b : Nat) (h : a ≤ b) :
    coeficienteReductorDelAnioDeReduccion b ≤ coeficienteReductorDelAnioDeReduccion a := by
  unfold coeficienteReductorDelAnioDeReduccion
  exact Nat.sub_le_sub_left (Nat.mul_le_mul_left 1000 (Nat.succ_le_succ h)) 10000

/-- [TRLRHL 68.2] [TRLRHL 68.4] La reducción nunca supera la diferencia positiva entre el nuevo valor
catastral y el valor base: el coeficiente reductor es un porcentaje de esa diferencia. -/
theorem la_reduccion_no_supera_la_diferencia_positiva (anio : Nat)
    (valorCatastralNuevo valorBase : Centimos) :
    reduccionIBI anio valorCatastralNuevo valorBase ≤
      componenteIndividualIBI valorCatastralNuevo valorBase :=
  aplicarPuntosBasicos_le_base _ _ (el_coeficiente_reductor_no_pasa_del_cien_por_cien anio)

/-- [TRLRHL 68.1] [TRLRHL 68.3] Con el coeficiente del noveno año, la reducción es la décima parte del
componente individual. -/
theorem el_noveno_anio_la_reduccion_es_la_decima_parte (valorCatastralNuevo valorBase : Centimos)
    (h : valorCatastralNuevo = valorBase + 1000000) :
    reduccionIBI (duracionReduccionIBI - 1) valorCatastralNuevo valorBase = 100000 := by
  rw [h]
  unfold reduccionIBI componenteIndividualIBI restarTruncado
    coeficienteReductorDelAnioDeReduccion duracionReduccionIBI
  rw [Nat.add_sub_cancel_left]
  decide

/-- [TRLRHL 67.2] Un bien de características especiales cuyo nuevo valor catastral no llega al doble del
anterior no tiene reducción. -/
theorem el_bice_que_no_duplica_su_valor_no_tiene_reduccion (valorCatastralNuevo valorCatastralPrevio :
    Centimos) (h : valorCatastralNuevo ≤ 2 * valorCatastralPrevio) :
    ¬ ProcedeReduccionBICE valorCatastralNuevo valorCatastralPrevio := by
  unfold ProcedeReduccionBICE
  simp [h]

/-- [TRLRHL 70.2] Las alteraciones del art. 67.1.b).2.º a 4.º no reinician el período de reducción: el
coeficiente pasa a tomar el valor del resto del municipio. -/
theorem las_alteraciones_parciales_no_reinician_el_periodo (c : CausaAlteracionCatastral)
    (h : c = .valoracionColectivaParcial ∨ c = .valoracionColectivaSimplificada ∨
      c = .inscripcionPorDeclaracion) : IniciaNuevoPeriodo c = false := by
  rcases h with rfl | rfl | rfl <;> decide

/-! ### Arts. 71-72: cuota y tipos de gravamen del IBI -/

/-- [TRLRHL 71.1] La cuota íntegra es el resultado de aplicar a la base liquidable el tipo de
gravamen. -/
def cuotaIntegraIBI (baseLiquidable : Centimos) (tipo : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos baseLiquidable tipo

/-- [TRLRHL 71.2] La cuota líquida es la cuota íntegra minorada en las bonificaciones legalmente
previstas. -/
def cuotaLiquidaIBI (cuotaIntegra bonificaciones : Centimos) : Centimos :=
  restarTruncado cuotaIntegra bonificaciones

/-- [TRLRHL 71.1] [TRLRHL 72.1] [TRLRHL 72.2] Tipos mínimos de gravamen en puntos básicos: 0,4 % para
los urbanos, 0,3 % para los rústicos y 0,4 % para los de características especiales. -/
def tipoMinimoIBI : ClaseInmueble → PuntosBasicos
  | .urbano => 40
  | .rustico => 30
  | .caracteristicasEspeciales => 40

/-- [TRLRHL 72.1] [TRLRHL 72.2] Tipos máximos: 1,10 % para los urbanos, 0,90 % para los rústicos y
1,30 % para los de características especiales. -/
def tipoMaximoIBI : ClaseInmueble → PuntosBasicos
  | .urbano => 110
  | .rustico => 90
  | .caracteristicasEspeciales => 130

/-- [TRLRHL 72.1] [TRLRHL 72.2] Tipos supletorios —los que se aplican si el ayuntamiento no acuerda
otro—: 0,4 % para los urbanos, 0,3 % para los rústicos y 0,6 % para los de características especiales.
-/
def tipoSupletorioIBI : ClaseInmueble → PuntosBasicos
  | .urbano => 40
  | .rustico => 30
  | .caracteristicasEspeciales => 60

/-- [TRLRHL 72.1] [TRLRHL 72.2] ¿Está el tipo dentro de los límites legales para esa clase de inmueble?
-/
def TipoValido (clase : ClaseInmueble) (tipo : PuntosBasicos) : Prop :=
  tipoMinimoIBI clase ≤ tipo ∧ tipo ≤ tipoMaximoIBI clase

instance (clase : ClaseInmueble) (tipo : PuntosBasicos) : Decidable (TipoValido clase tipo) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [TRLRHL 72.3] Las circunstancias que permiten incrementar los tipos del apartado 1. -/
structure CircunstanciasArt723 where
  /-- El municipio es capital de provincia o de comunidad autónoma. -/
  capitalDeProvinciaOComunidadAutonoma : Bool := false
  /-- El municipio presta servicio de transporte público colectivo de superficie. -/
  transportePublicoColectivoDeSuperficie : Bool := false
  /-- El ayuntamiento presta más servicios de los que le impone el art. 26 de la Ley 7/1985. -/
  masServiciosQueLosObligatorios : Bool := false
  /-- Los terrenos de naturaleza rústica son más del 80 % de la superficie del término. -/
  rusticoMasDelOchentaPorCiento : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 72.3] Puntos porcentuales en que puede incrementarse el tipo según las circunstancias
concurrentes: 0,07 y 0,06 por capitalidad, 0,07 y 0,05 por transporte público, 0,06 por más servicios y
0,15 para los rústicos del municipio con más del 80 % de suelo rústico. -/
def incrementoArt723 : ClaseInmueble → CircunstanciasArt723 → PuntosBasicos
  | .urbano, c =>
      (if c.capitalDeProvinciaOComunidadAutonoma then 7 else 0) +
        (if c.transportePublicoColectivoDeSuperficie then 7 else 0) +
        (if c.masServiciosQueLosObligatorios then 6 else 0)
  | .rustico, c =>
      (if c.capitalDeProvinciaOComunidadAutonoma then 6 else 0) +
        (if c.transportePublicoColectivoDeSuperficie then 5 else 0) +
        (if c.masServiciosQueLosObligatorios then 6 else 0) +
        (if c.rusticoMasDelOchentaPorCiento then 15 else 0)
  | .caracteristicasEspeciales, _ => 0

/-- [TRLRHL 72.3] Tipo máximo aplicable a un municipio con esas circunstancias: el máximo del apartado
1 más los puntos del apartado 3. -/
def tipoMaximoConIncrementos (clase : ClaseInmueble) (c : CircunstanciasArt723) : PuntosBasicos :=
  tipoMaximoIBI clase + incrementoArt723 clase c

/-- [TRLRHL 72.4] Los tipos diferenciados por uso solo pueden aplicarse, como máximo, al 10 % de los
bienes inmuebles urbanos del término municipal de cada uso de mayor valor catastral. -/
def DentroDelDiezPorCiento (afectados total : Nat) : Prop := afectados * 10 ≤ total

instance (afectados total : Nat) : Decidable (DentroDelDiezPorCiento afectados total) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [TRLRHL 72.5] Tipos reducidos de los municipios con nuevos valores catastrales, en milésimas de
punto porcentual: 0,1 % (100) para los urbanos y 0,075 % (75) para los rústicos. No hay tipo reducido
para los bienes de características especiales. -/
def tipoReducidoMinimoEnMilesimas : ClaseInmueble → Option Nat
  | .urbano => some 100
  | .rustico => some 75
  | .caracteristicasEspeciales => none

/-- [TRLRHL 72.5] El período máximo durante el que pueden establecerse tipos reducidos. -/
def duracionMaximaTiposReducidos : Nat := 6

/-- [TRLRHL 72.5] ¿Es admisible un tipo reducido de esas milésimas para esa clase de inmueble? -/
def TipoReducidoValido (clase : ClaseInmueble) (milesimas : Nat) : Prop :=
  match tipoReducidoMinimoEnMilesimas clase with
  | some minimo => minimo ≤ milesimas
  | none => False

instance (clase : ClaseInmueble) (milesimas : Nat) : Decidable (TipoReducidoValido clase milesimas) := by
  unfold TipoReducidoValido
  split <;> infer_instance

/-- [TRLRHL 72.6] ¿Se ha aprobado provisionalmente el tipo dentro del plazo, antes del 1 de julio del
año anterior a aquel en que ha de surtir efecto? -/
def AprobadoEnPlazoTiposIBI (f : Fecha) : Prop := Fecha.antesDe f fechaLimiteTiposIBI = true

instance (f : Fecha) : Decidable (AprobadoEnPlazoTiposIBI f) := by
  unfold AprobadoEnPlazoTiposIBI
  infer_instance

/-- [TRLRHL 72.7] Tipo aplicable a los inmuebles rústicos y urbanos que pasan a formar parte de otro término
municipal por alteración de términos: el vigente en el municipio de origen, salvo que el ayuntamiento
acuerde otro distinto. -/
def tipoAplicableAlInmuebleRecibido (tipoDelMunicipioDeOrigen : PuntosBasicos)
    (tipoAcordadoPorElNuevoAyuntamiento : Option PuntosBasicos) : PuntosBasicos :=
  tipoAcordadoPorElNuevoAyuntamiento.getD tipoDelMunicipioDeOrigen

example : tipoAplicableAlInmuebleRecibido 60 none = 60 := by decide
example : tipoAplicableAlInmuebleRecibido 60 (some 90) = 90 := by decide

/-- [TRLRHL 72.7] Sin acuerdo del nuevo ayuntamiento el inmueble recibido mantiene el tipo del municipio de
origen. -/
theorem sin_acuerdo_el_inmueble_recibido_mantiene_el_tipo_de_origen (tipoDeOrigen : PuntosBasicos)
    (acuerdo : Option PuntosBasicos) (h : acuerdo = none) :
    tipoAplicableAlInmuebleRecibido tipoDeOrigen acuerdo = tipoDeOrigen := by
  rw [h]
  rfl

/-- [TRLRHL 72.7] Si el nuevo ayuntamiento acuerda otro tipo, se aplica el suyo y no el de origen. -/
theorem con_acuerdo_se_aplica_el_tipo_del_nuevo_ayuntamiento (tipoDeOrigen tipoNuevo : PuntosBasicos) :
    tipoAplicableAlInmuebleRecibido tipoDeOrigen (some tipoNuevo) = tipoNuevo := rfl

/-- [TRLRHL 72.4 bis] Datos del inmueble desocupado y de su titular a efectos del recargo. -/
structure RecargoDesocupacion where
  /-- El municipio está en zona de mercado residencial tensionado según la Ley 12/2023. -/
  zonaDeMercadoResidencialTensionado : Bool := false
  /-- Años completos de desocupación continuada y sin causa justificada. -/
  aniosDeDesocupacion : Nat := 0
  /-- Inmuebles de uso residencial desocupados del mismo titular en el término municipal. -/
  inmueblesDesocupadosDelTitular : Nat := 0
  deriving Repr, DecidableEq

/-- [TRLRHL 72.4 bis] ¿Es el inmueble un inmueble desocupado con carácter permanente? Lo es el que permanece
desocupado de forma continuada y sin causa justificada por más de dos años y, fuera de las zonas de mercado
residencial tensionado, además ha de pertenecer a titulares de cuatro o más inmuebles de uso residencial. -/
def DesocupadoPermanente (zonaDeMercadoResidencialTensionado : Bool) (aniosDeDesocupacion
    inmueblesDelTitular : Nat) : Prop :=
  2 < aniosDeDesocupacion ∧ (zonaDeMercadoResidencialTensionado = true ∨ 4 ≤ inmueblesDelTitular)

instance (z : Bool) (a n : Nat) : Decidable (DesocupadoPermanente z a n) := by
  unfold DesocupadoPermanente
  infer_instance

/-- [TRLRHL 72.4 bis] Recargo máximo por desocupación, en puntos básicos sobre la cuota líquida. Fuera
de las zonas de mercado residencial tensionado: 50 % y hasta el 100 % si la desocupación pasa de tres
años, más 50 puntos si el titular tiene dos o más inmuebles desocupados en el término. En las zonas
tensionadas: 50 % y hasta el 100 % para titulares de cuatro o más inmuebles, más 50 puntos si además la
desocupación pasa de tres años. -/
def recargoDesocupacion (c : Criterios) (r : RecargoDesocupacion) : PuntosBasicos :=
  if r.zonaDeMercadoResidencialTensionado then
    (if 4 ≤ r.inmueblesDesocupadosDelTitular then 10000 else 5000) +
      (if 3 < r.aniosDeDesocupacion ∧ 4 ≤ r.inmueblesDesocupadosDelTitular then 5000 else 0)
  else
    (if 3 < r.aniosDeDesocupacion then 10000 else 5000) +
      (if c.recargoDesocupadosAcumulaLosCincuentaPuntos ∧ 2 ≤ r.inmueblesDesocupadosDelTitular
        then 5000 else 0)

/-- [TRLRHL 72.4 ter] Recargo máximo por alojamiento de uso turístico en zona de mercado residencial
tensionado: 50 %, 100 % para titulares de dos o más inmuebles y 150 % para titulares de cuatro o más.
-/
def recargoAlojamientoTuristico (inmueblesDelTitular : Nat) : PuntosBasicos :=
  if 4 ≤ inmueblesDelTitular then 15000
  else if 2 ≤ inmueblesDelTitular then 10000
  else 5000

/-- [TRLRHL 72.4 bis] El recargo por desocupación se devenga el 31 de diciembre, no el 1 de enero como el
impuesto. -/
def devengoRecargoDesocupacion : Fecha := { mes := 12, dia := 31 }

/-- [TRLRHL 75.1] [TRLRHL 89.2] [TRLRHL 96.2] El devengo del IBI, del IAE y del IVTM es el 1 de enero. -/
def fechaDevengoIBI : Fecha := { mes := 1, dia := 1 }

example : TipoValido .urbano 40 := by decide
example : TipoValido .urbano 110 := by decide
example : ¬ TipoValido .urbano 111 := by decide
example : ¬ TipoValido .urbano 39 := by decide
example : TipoValido .rustico 30 := by decide
example : TipoValido .rustico 90 := by decide
example : ¬ TipoValido .rustico 91 := by decide
example : TipoValido .caracteristicasEspeciales 60 := by decide
example : TipoValido .caracteristicasEspeciales 130 := by decide
example : ¬ TipoValido .caracteristicasEspeciales 131 := by decide
example : tipoSupletorioIBI .caracteristicasEspeciales = 60 := by decide
example : incrementoArt723 .urbano ⟨true, true, true, false⟩ = 20 := by decide
example : incrementoArt723 .rustico ⟨true, true, true, true⟩ = 32 := by decide
example : incrementoArt723 .caracteristicasEspeciales ⟨true, true, true, true⟩ = 0 := by decide
example : tipoMaximoConIncrementos .urbano ⟨true, true, true, false⟩ = 130 := by decide
example : DentroDelDiezPorCiento 100 1000 := by decide
example : ¬ DentroDelDiezPorCiento 101 1000 := by decide
example : TipoReducidoValido .urbano 100 := by decide
example : ¬ TipoReducidoValido .urbano 99 := by decide
example : TipoReducidoValido .rustico 75 := by decide
example : ¬ TipoReducidoValido .rustico 74 := by decide
example : ¬ TipoReducidoValido .caracteristicasEspeciales 1000 := by decide
example : AprobadoEnPlazoTiposIBI { mes := 6, dia := 30 } := by decide
example : ¬ AprobadoEnPlazoTiposIBI { mes := 7, dia := 1 } := by decide
example : DesocupadoPermanente true 3 1 := by decide
example : DesocupadoPermanente false 3 4 := by decide
example : ¬ DesocupadoPermanente true 2 6 := by decide
example : ¬ DesocupadoPermanente false 3 3 := by decide
example : recargoDesocupacion {} ⟨false, 4, 4⟩ = 15000 := by decide
example : recargoDesocupacion {} ⟨false, 2, 1⟩ = 5000 := by decide
example : recargoDesocupacion {} ⟨false, 3, 4⟩ = 10000 := by decide
example : recargoDesocupacion { recargoDesocupadosAcumulaLosCincuentaPuntos := false }
    ⟨false, 4, 4⟩ = 10000 := by decide
example : recargoDesocupacion {} ⟨true, 3, 4⟩ = 10000 := by decide
example : recargoDesocupacion {} ⟨true, 4, 4⟩ = 15000 := by decide
example : recargoDesocupacion {} ⟨true, 1, 2⟩ = 5000 := by decide
example : recargoAlojamientoTuristico 4 = 15000 := by decide
example : recargoAlojamientoTuristico 2 = 10000 := by decide
example : recargoAlojamientoTuristico 1 = 5000 := by decide
example : Fecha.antesDe fechaLimiteTiposIBI devengoRecargoDesocupacion = true := by decide

/-- [TRLRHL 71.2] La cuota líquida no supera la cuota íntegra: las bonificaciones la minoran. -/
theorem la_cuota_liquida_no_supera_la_integra (cuotaIntegra bonificaciones : Centimos) :
    cuotaLiquidaIBI cuotaIntegra bonificaciones ≤ cuotaIntegra :=
  restarTruncado_le cuotaIntegra bonificaciones

/-- [TRLRHL 71.1] [TRLRHL 71.2] Una bonificación del 100 % deja la cuota líquida en cero. -/
theorem una_bonificacion_del_cien_por_cien_anula_la_cuota (cuotaIntegra : Centimos) :
    cuotaLiquidaIBI cuotaIntegra (aplicarPuntosBasicos cuotaIntegra 10000) = 0 := by
  unfold cuotaLiquidaIBI
  rw [aplicarPuntosBasicos_cien]
  exact restarTruncado_eq_zero (Nat.le_refl cuotaIntegra)

/-- [TRLRHL 72.1] El tipo mínimo es supletorio: si el ayuntamiento no acuerda otro, el de los urbanos es
el mismo 0,4 %. -/
theorem el_tipo_supletorio_urbano_es_el_minimo :
    tipoSupletorioIBI .urbano = tipoMinimoIBI .urbano := by decide

/-- [TRLRHL 72.1] [TRLRHL 72.2] Los tipos supletorios son válidos para todas las clases. -/
theorem el_tipo_supletorio_es_valido (clase : ClaseInmueble) :
    TipoValido clase (tipoSupletorioIBI clase) := by
  rcases clase <;> decide

/-- [TRLRHL 72.3] Sin ninguna de las cuatro circunstancias no hay incremento: el tipo máximo es el del
apartado 1. -/
theorem sin_circunstancias_no_hay_incremento (c : CircunstanciasArt723)
    (h1 : c.capitalDeProvinciaOComunidadAutonoma = false)
    (h2 : c.transportePublicoColectivoDeSuperficie = false)
    (h3 : c.masServiciosQueLosObligatorios = false) (h4 : c.rusticoMasDelOchentaPorCiento = false) :
    incrementoArt723 .urbano c = 0 ∧ incrementoArt723 .rustico c = 0 := by
  unfold incrementoArt723
  simp [h1, h2, h3, h4]

/-- [TRLRHL 72.3] La circunstancia de la letra D) —más del 80 % de suelo rústico— solo incrementa el
tipo de los rústicos y no el de los urbanos. -/
theorem el_suelo_rustico_solo_incrementa_el_tipo_rustico (c : CircunstanciasArt723)
    (h : c.rusticoMasDelOchentaPorCiento = true) (h1 : c.capitalDeProvinciaOComunidadAutonoma = false)
    (h2 : c.transportePublicoColectivoDeSuperficie = false)
    (h3 : c.masServiciosQueLosObligatorios = false) :
    incrementoArt723 .urbano c = 0 ∧ incrementoArt723 .rustico c = 15 := by
  unfold incrementoArt723
  simp [h, h1, h2, h3]

/-- [TRLRHL 72.3] Con las tres primeras circunstancias el máximo urbano llega al 1,30 %: 1,10 % del
apartado 1 más 0,20 de puntos. -/
theorem el_maximo_urbano_con_todas_las_circunstancias_es_ciento_treinta (c : CircunstanciasArt723)
    (h1 : c.capitalDeProvinciaOComunidadAutonoma = true)
    (h2 : c.transportePublicoColectivoDeSuperficie = true)
    (h3 : c.masServiciosQueLosObligatorios = true) :
    tipoMaximoConIncrementos .urbano c = 130 := by
  unfold tipoMaximoConIncrementos incrementoArt723 tipoMaximoIBI
  simp [h1, h2, h3]

/-- [TRLRHL 72.4] El límite del 10 % no se cumple aplicando los tipos incrementados a 101 de cada 1.000
inmuebles del uso de mayor valor. -/
theorem los_tipos_por_uso_no_alcanzan_a_mas_del_diez_por_cien (afectados total : Nat)
    (h : total < afectados * 10) : ¬ DentroDelDiezPorCiento afectados total := by
  unfold DentroDelDiezPorCiento
  simp [h]

/-- [TRLRHL 72.4 bis] Fuera de las zonas tensionadas, la condición de inmueble desocupado con carácter
permanente exige además que el titular tenga cuatro o más inmuebles de uso residencial: con tres no la tiene
aunque pasen los años. -/
theorem el_titular_de_tres_inmuebles_no_tiene_la_consideracion_de_permanente (anios : Nat)
    (h : 2 < anios) : ¬ DesocupadoPermanente false anios 3 := by
  unfold DesocupadoPermanente
  simp [h]

/-- [TRLRHL 72.4 bis] En las zonas de mercado residencial tensionado basta la desocupación de más de dos años,
sin exigir un número mínimo de inmuebles del titular. -/
theorem en_zona_tensionada_basta_la_desocupacion_de_dos_anios (anios inmuebles : Nat) (h : 2 < anios) :
    DesocupadoPermanente true anios inmuebles := by
  unfold DesocupadoPermanente
  simp [h]

/-- [TRLRHL 72.4 bis] El recargo por desocupación de un municipio no tensionado con un solo inmueble y
sin pasar de tres años es del 50 %, en cualquiera de las dos lecturas del criterio. -/
theorem el_recargo_base_de_un_solo_inmueble_es_del_cincuenta_por_cien (c : Criterios)
    (r : RecargoDesocupacion) (hz : r.zonaDeMercadoResidencialTensionado = false)
    (ha : r.aniosDeDesocupacion ≤ 3) (hn : r.inmueblesDesocupadosDelTitular < 2) :
    recargoDesocupacion c r = 5000 := by
  unfold recargoDesocupacion
  rw [ite_eq_right (by simp [hz])]
  split <;> split <;> simp_all <;> omega

/-- [TRLRHL 72.4 bis] En las zonas de mercado residencial tensionado el recargo del 100 % exige cuatro o
más inmuebles del titular: con dos o tres, el máximo es el 50 %. -/
theorem en_zona_tensionada_el_ciento_por_cien_exige_cuatro_inmuebles (c : Criterios)
    (r : RecargoDesocupacion) (ht : r.zonaDeMercadoResidencialTensionado = true)
    (h : r.inmueblesDesocupadosDelTitular < 4) :
    recargoDesocupacion c r = 5000 := by
  unfold recargoDesocupacion
  rw [ite_eq_left (by simp [ht])]
  split <;> split <;> simp_all <;> omega

/-- [TRLRHL 72.4 bis] Los cincuenta puntos adicionales de los titulares de varios inmuebles desocupados
solo operan en la lectura que los acumula: con la otra, el recargo se queda en el 100 %. -/
theorem sin_acumulacion_el_recargo_no_pasa_del_cien_por_cien (r : RecargoDesocupacion)
    (hz : r.zonaDeMercadoResidencialTensionado = false)
    (ha : 3 < r.aniosDeDesocupacion) (hn : 2 ≤ r.inmueblesDesocupadosDelTitular) :
    recargoDesocupacion { recargoDesocupadosAcumulaLosCincuentaPuntos := false } r = 10000 ∧
      recargoDesocupacion {} r = 15000 := by
  have key : ∀ c : Criterios, recargoDesocupacion c r =
      (if 3 < r.aniosDeDesocupacion then 10000 else 5000) +
        (if c.recargoDesocupadosAcumulaLosCincuentaPuntos ∧
          2 ≤ r.inmueblesDesocupadosDelTitular then 5000 else 0) := by
    intro c
    unfold recargoDesocupacion
    rw [ite_eq_right (by simp [hz])]
  constructor
  · rw [key]
    simp [ha, hn]
  · rw [key]
    simp [ha, hn]

/-- [TRLRHL 72.4 bis] El recargo por desocupación se devenga al final del año, después del devengo del
impuesto del 1 de enero. -/
theorem el_recargo_se_devenga_despues_del_impuesto :
    Fecha.antesDe fechaDevengoIBI devengoRecargoDesocupacion = true := by decide

/-- [TRLRHL 72.4 ter] Con cuatro o más inmuebles destinados a alojamiento turístico el recargo llega al
150 % de la cuota líquida. -/
theorem el_recargo_por_alojamiento_turistico_llega_al_ciento_cincuenta (inmuebles : Nat)
    (h : 4 ≤ inmuebles) : recargoAlojamientoTuristico inmuebles = 15000 := by
  unfold recargoAlojamientoTuristico
  rw [ite_eq_left (by simp [h])]

/-- [TRLRHL 72.4 ter] Con dos o tres inmuebles el recargo por alojamiento turístico se queda en el
100 %. -/
theorem el_recargo_por_alojamiento_turistico_baja_al_cien_por_cien (inmuebles : Nat)
    (h2 : 2 ≤ inmuebles) (h4 : inmuebles < 4) : recargoAlojamientoTuristico inmuebles = 10000 := by
  unfold recargoAlojamientoTuristico
  rw [ite_eq_right (by simp [Nat.not_le.mpr h4]), ite_eq_left (by simp [h2])]

/-! ### Arts. 73-75: bonificaciones y devengo del IBI -/

/-- [TRLRHL 73] Las bonificaciones obligatorias de la cuota íntegra del IBI. -/
inductive BonificacionObligatoriaIBI where
  /-- [TRLRHL 73.1] Inmuebles objeto de la actividad de empresas de urbanización, construcción y
  promoción inmobiliaria que no figuren en su inmovilizado. -/
  | promotoras
  /-- [TRLRHL 73.2] Viviendas de protección oficial y las equiparables. -/
  | viviendaDeProteccionOficial
  /-- [TRLRHL 73.3] Bienes rústicos de las cooperativas agrarias y de explotación comunitaria de la
  tierra. -/
  | cooperativaAgraria
  deriving Repr, DecidableEq

/-- [TRLRHL 73.1] [TRLRHL 73.2] [TRLRHL 73.3] Porcentajes máximos: 90 % para las promotoras, 50 % para
las viviendas de protección oficial y 95 % para las cooperativas agrarias. -/
def bonificacionMaximaObligatoria : BonificacionObligatoriaIBI → PuntosBasicos
  | .promotoras => 9000
  | .viviendaDeProteccionOficial => 5000
  | .cooperativaAgraria => 9500

/-- [TRLRHL 73.1] La bonificación de las promotoras es de «entre el 50 y el 90 por ciento»: el 50 % es su
suelo legal. -/
def bonificacionMinimaPromotoras : PuntosBasicos := 5000

/-- [TRLRHL 73.1] [TRLRHL 73.2] [TRLRHL 73.3] ¿Es admisible el porcentaje acordado para esa
bonificación obligatoria? En las promotoras, entre el 50 % y el 90 %; en las demás, hasta su máximo. -/
def BonificacionObligatoriaAdmisible (b : BonificacionObligatoriaIBI) (p : PuntosBasicos) : Prop :=
  match b with
  | .promotoras => bonificacionMinimaPromotoras ≤ p ∧ p ≤ bonificacionMaximaObligatoria b
  | _ => p ≤ bonificacionMaximaObligatoria b

instance (b : BonificacionObligatoriaIBI) (p : PuntosBasicos) :
    Decidable (BonificacionObligatoriaAdmisible b p) := by
  unfold BonificacionObligatoriaAdmisible
  split <;> infer_instance

/-- [TRLRHL 73.1] En defecto de acuerdo municipal se aplica la bonificación máxima de las promotoras, el
90 %. -/
def bonificacionPromotorasEnDefectoDeAcuerdo : PuntosBasicos :=
  bonificacionMaximaObligatoria .promotoras

/-- [TRLRHL 73.1] El plazo de la bonificación de las promotoras no puede exceder de tres períodos
impositivos. -/
def periodosMaximosPromotoras : Nat := 3

/-- [TRLRHL 73.2] La bonificación de las viviendas de protección oficial dura los tres períodos
impositivos siguientes al del otorgamiento de la calificación definitiva. -/
def periodosViviendaProteccionOficial : Nat := 3

/-- [TRLRHL 73.1] Datos de la promotora a efectos de la bonificación. -/
structure DatosPromotora where
  /-- El interesado solicita la bonificación antes del inicio de las obras. -/
  solicitaAntesDeLasObras : Bool := false
  /-- Durante el plazo se realizan obras de urbanización o construcción efectiva. -/
  obrasDeUrbanizacionOConstruccionEfectiva : Bool := false
  /-- Los inmuebles figuran entre los bienes del inmovilizado de la empresa. -/
  figuraEnElInmovilizado : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 73.1] ¿Tiene derecho a la bonificación de promotoras? Hace falta solicitarla antes del inicio
de las obras, que no figure entre los bienes del inmovilizado y que se ejecuten obras efectivas. -/
def TieneDerechoBonificacionPromotoras (d : DatosPromotora) : Prop :=
  d.solicitaAntesDeLasObras = true ∧ d.figuraEnElInmovilizado = false ∧
    d.obrasDeUrbanizacionOConstruccionEfectiva = true

instance (d : DatosPromotora) : Decidable (TieneDerechoBonificacionPromotoras d) := by
  unfold TieneDerechoBonificacionPromotoras
  infer_instance

/-- [TRLRHL 74] Las bonificaciones potestativas de la cuota íntegra del IBI. -/
inductive BonificacionPotestativaIBI where
  /-- [TRLRHL 74.1] Bienes urbanos de núcleos con preeminencia de actividades primarias y servicios
  inferiores a los de las zonas consolidadas. -/
  | zonasRurales
  /-- [TRLRHL 74.2] Bonificación de la diferencia entre la cuota íntegra del ejercicio y la cuota líquida
  del anterior incrementada en el coeficiente máximo anual: no es un porcentaje, sino una fórmula. -/
  | limiteIncrementoCuotaLiquida
  /-- [TRLRHL 74.2 bis] Inmuebles de organismos públicos de investigación y de enseñanza universitaria. -/
  | organismosPublicosDeInvestigacion
  /-- [TRLRHL 74.2 ter] Bienes excluidos de la exención del art. 62.2.b). -/
  | bienesExcluidosDeLaExencion
  /-- [TRLRHL 74.2 quáter] Inmuebles con actividades declaradas de especial interés o utilidad
  municipal. -/
  | actividadDeInteresMunicipal
  /-- [TRLRHL 74.3] Bienes de características especiales, por grupos. -/
  | bienesDeCaracteristicasEspeciales
  /-- [TRLRHL 74.4] Sujetos pasivos titulares de familia numerosa. -/
  | familiaNumerosa
  /-- [TRLRHL 74.5] Inmuebles con sistemas de aprovechamiento térmico o eléctrico de la energía solar o
  de la energía ambiente. -/
  | energiaSolar
  /-- [TRLRHL 74.6] Bienes de uso residencial destinados a alquiler de vivienda con renta limitada por
  norma jurídica. -/
  | alquilerDeRentaLimitada
  /-- [TRLRHL 74.7] Inmuebles con puntos de recarga para vehículos eléctricos. -/
  | puntosDeRecargaElectricos
  deriving Repr, DecidableEq

/-- [TRLRHL 74] El porcentaje máximo de cada bonificación potestativa. La del art. 74.2 no tiene
porcentaje —se calcula por su fórmula—, de modo que aquí es `none`. -/
def maximoBonificacionPotestativa : BonificacionPotestativaIBI → Option PuntosBasicos
  | .zonasRurales => some 9000
  | .limiteIncrementoCuotaLiquida => none
  | .organismosPublicosDeInvestigacion => some 9500
  | .bienesExcluidosDeLaExencion => some 9500
  | .actividadDeInteresMunicipal => some 9500
  | .bienesDeCaracteristicasEspeciales => some 9000
  | .familiaNumerosa => some 9000
  | .energiaSolar => some 5000
  | .alquilerDeRentaLimitada => some 9500
  | .puntosDeRecargaElectricos => some 5000

/-- [TRLRHL 74] ¿Es admisible el porcentaje que la ordenanza regula para esa bonificación potestativa?
-/
def BonificacionPotestativaAdmisible (b : BonificacionPotestativaIBI) (p : PuntosBasicos) : Prop :=
  match maximoBonificacionPotestativa b with
  | some maximo => p ≤ maximo
  | none => False

instance (b : BonificacionPotestativaIBI) (p : PuntosBasicos) :
    Decidable (BonificacionPotestativaAdmisible b p) := by
  unfold BonificacionPotestativaAdmisible
  split <;> infer_instance

/-- [TRLRHL 74.2] Bonificación del límite de incremento de la cuota líquida: la diferencia positiva entre
la cuota íntegra del ejercicio y la cuota líquida del anterior incrementada en el coeficiente de
incremento máximo anual que fije la ordenanza. -/
def bonificacionLimiteIncremento (cuotaIntegra cuotaLiquidaAnterior : Centimos)
    (coeficienteDeIncrementoMaximo : PuntosBasicos) : Centimos :=
  restarTruncado cuotaIntegra
    (aplicarPuntosBasicos cuotaLiquidaAnterior (10000 + coeficienteDeIncrementoMaximo))

/-- [TRLRHL 74.2] La bonificación del límite de incremento dura como máximo tres períodos impositivos.
-/
def periodosMaximosBonificacionLimite : Nat := 3

/-- [TRLRHL 75.1] [TRLRHL 89.2] [TRLRHL 96.2] [TRLRHL 102.4] [TRLRHL 109.1] El momento del devengo de
cada uno de los cinco impuestos. -/
inductive MomentoDevengo where
  /-- El impuesto se devenga el primer día del período impositivo, que empieza el 1 de enero. -/
  | primeroDeEnero
  /-- El impuesto se devenga en la fecha de la transmisión o de la constitución del derecho. -/
  | fechaDeLaTransmision
  /-- El impuesto se devenga al iniciarse la construcción, instalación u obra. -/
  | inicioDeLaObra
  deriving Repr, DecidableEq

/-- [TRLRHL 75.1] [TRLRHL 89.2] [TRLRHL 96.2] [TRLRHL 102.4] [TRLRHL 109.1] El devengo de cada
impuesto. -/
def momentoDevengo : ImpuestoMunicipal → MomentoDevengo
  | .ibi | .iae | .ivtm => .primeroDeEnero
  | .icio => .inicioDeLaObra
  | .iivtnu => .fechaDeLaTransmision

/-- [TRLRHL 75.3] La efectividad en el IBI de los hechos con efectos catastrales se produce en el
devengo inmediatamente posterior. -/
def ejercicioDeEfectividad (anioDeLosEfectosCatastrales : Nat) : Nat :=
  anioDeLosEfectosCatastrales + 1

/-- [TRLRHL 75.2] El período impositivo del IBI coincide con el año natural. -/
def periodosImpositivosPorAnioIBI : Nat := 1

example : BonificacionObligatoriaAdmisible .promotoras 5000 := by decide
example : BonificacionObligatoriaAdmisible .promotoras 9000 := by decide
example : ¬ BonificacionObligatoriaAdmisible .promotoras 4999 := by decide
example : ¬ BonificacionObligatoriaAdmisible .promotoras 9001 := by decide
example : BonificacionObligatoriaAdmisible .viviendaDeProteccionOficial 5000 := by decide
example : ¬ BonificacionObligatoriaAdmisible .viviendaDeProteccionOficial 5001 := by decide
example : BonificacionObligatoriaAdmisible .cooperativaAgraria 9500 := by decide
example : bonificacionPromotorasEnDefectoDeAcuerdo = 9000 := by decide
example : BonificacionPotestativaAdmisible .familiaNumerosa 9000 := by decide
example : ¬ BonificacionPotestativaAdmisible .familiaNumerosa 9001 := by decide
example : BonificacionPotestativaAdmisible .energiaSolar 5000 := by decide
example : ¬ BonificacionPotestativaAdmisible .energiaSolar 5001 := by decide
example : BonificacionPotestativaAdmisible .alquilerDeRentaLimitada 9500 := by decide
example : ¬ BonificacionPotestativaAdmisible .limiteIncrementoCuotaLiquida 1 := by decide
example : TieneDerechoBonificacionPromotoras ⟨true, true, false⟩ := by decide
example : ¬ TieneDerechoBonificacionPromotoras ⟨false, true, false⟩ := by decide
example : ¬ TieneDerechoBonificacionPromotoras ⟨true, true, true⟩ := by decide
example : momentoDevengo .ibi = .primeroDeEnero := by decide
example : momentoDevengo .iivtnu = .fechaDeLaTransmision := by decide
example : momentoDevengo .icio = .inicioDeLaObra := by decide
example : ejercicioDeEfectividad 2025 = 2026 := by decide
example : bonificacionLimiteIncremento 1200000 1000000 1000 = 100000 := by decide
example : bonificacionLimiteIncremento 1000000 1000000 1000 = 0 := by decide

/-- [TRLRHL 73.1] La bonificación de las promotoras es rogada: sin solicitud antes del inicio de las
obras no hay derecho a ella. -/
theorem la_bonificacion_de_promotoras_es_rogada (d : DatosPromotora)
    (h : d.solicitaAntesDeLasObras = false) : ¬ TieneDerechoBonificacionPromotoras d := by
  unfold TieneDerechoBonificacionPromotoras
  simp [h]

/-- [TRLRHL 73.1] Los inmuebles que figuran en el inmovilizado de la empresa no gozan de la bonificación
de promotoras. -/
theorem el_inmovilizado_no_tiene_bonificacion_de_promotoras (d : DatosPromotora)
    (h : d.figuraEnElInmovilizado = true) : ¬ TieneDerechoBonificacionPromotoras d := by
  unfold TieneDerechoBonificacionPromotoras
  simp [h]

/-- [TRLRHL 73.1] En defecto de acuerdo municipal la bonificación de promotoras es la máxima: el 90 %.
-/
theorem en_defecto_de_acuerdo_la_bonificacion_de_promotoras_es_la_maxima :
    bonificacionPromotorasEnDefectoDeAcuerdo = bonificacionMaximaObligatoria .promotoras := by decide

/-- [TRLRHL 73.2] La bonificación de las viviendas de protección oficial es del 50 % y dura tres
períodos impositivos: no es de las que la ordenanza puede ampliar por encima de ese tope. -/
theorem la_bonificacion_de_vpo_es_del_cincuenta_por_cien (p : PuntosBasicos)
    (h : BonificacionObligatoriaAdmisible .viviendaDeProteccionOficial p) : p ≤ 5000 := by
  unfold BonificacionObligatoriaAdmisible bonificacionMaximaObligatoria at h
  exact h

/-- [TRLRHL 73.3] La bonificación de las cooperativas agrarias es la mayor de las tres obligatorias. -/
theorem la_bonificacion_de_las_cooperativas_es_la_mayor :
    bonificacionMaximaObligatoria .viviendaDeProteccionOficial <
        bonificacionMaximaObligatoria .promotoras ∧
      bonificacionMaximaObligatoria .promotoras <
        bonificacionMaximaObligatoria .cooperativaAgraria := by decide

/-- [TRLRHL 74.4] La bonificación por familia numerosa no puede pasar del 90 %: el 91 % no es
admisible. -/
theorem la_bonificacion_por_familia_numerosa_no_pasa_del_noventa (p : PuntosBasicos)
    (h : 9000 < p) : ¬ BonificacionPotestativaAdmisible .familiaNumerosa p := by
  unfold BonificacionPotestativaAdmisible maximoBonificacionPotestativa
  simp [Nat.not_le.mpr h]

/-- [TRLRHL 74.5] La bonificación por energía solar no puede pasar del 50 %, y la ordenanza puede fijar
porcentajes distintos dentro de ese límite. -/
theorem la_bonificacion_por_energia_solar_no_pasa_del_cincuenta (p : PuntosBasicos)
    (h : 5000 < p) : ¬ BonificacionPotestativaAdmisible .energiaSolar p := by
  unfold BonificacionPotestativaAdmisible maximoBonificacionPotestativa
  simp [Nat.not_le.mpr h]

/-- [TRLRHL 74.2] La bonificación del límite de incremento es cero si la cuota íntegra no supera la cuota
líquida del año anterior incrementada: solo corrige las subidas por encima del coeficiente. -/
theorem no_hay_bonificacion_si_la_cuota_no_sube_por_encima_del_coeficiente
    (cuotaIntegra cuotaLiquidaAnterior : Centimos) (coef : PuntosBasicos)
    (h : cuotaIntegra ≤ aplicarPuntosBasicos cuotaLiquidaAnterior (10000 + coef)) :
    bonificacionLimiteIncremento cuotaIntegra cuotaLiquidaAnterior coef = 0 := by
  unfold bonificacionLimiteIncremento
  exact restarTruncado_eq_zero h

/-- [TRLRHL 75.1] [TRLRHL 75.2] Los impuestos de período impositivo anual —IBI, IAE e IVTM— se devengan
el 1 de enero. -/
theorem los_impuestos_de_periodo_anual_devengan_el_primero_de_enero (i : ImpuestoMunicipal)
    (h : i = .ibi ∨ i = .iae ∨ i = .ivtm) : momentoDevengo i = .primeroDeEnero := by
  rcases h with rfl | rfl | rfl <;> rfl

/-- [TRLRHL 75.3] La efectividad del hecho en el IBI es siempre la del ejercicio siguiente al de sus
efectos catastrales. -/
theorem la_efectividad_catastral_es_siempre_posterior (anio : Nat) :
    anio < ejercicioDeEfectividad anio := by
  unfold ejercicioDeEfectividad
  exact Nat.lt_succ_self anio

/-! ## Arts. 78-83: hecho imponible, no sujeciones y exenciones del IAE -/

/-- [TRLRHL 78.1] [TRLRHL 78.2] Las actividades que pueden constituir el hecho imponible del IAE. -/
inductive ActividadEconomica where
  /-- [TRLRHL 78.2] Actividad ganadera con carácter independiente. -/
  | ganaderaIndependiente
  /-- [TRLRHL 78.2] Actividad minera. -/
  | minera
  /-- [TRLRHL 78.2] Actividad industrial. -/
  | industrial
  /-- [TRLRHL 78.2] Actividad comercial. -/
  | comercial
  /-- [TRLRHL 78.2] Actividad de servicios. -/
  | deServicios
  /-- [TRLRHL 78.1] Actividad profesional. -/
  | profesional
  /-- [TRLRHL 78.1] Actividad artística. -/
  | artistica
  /-- [TRLRHL 78.2] Actividad agrícola: no constituye hecho imponible. -/
  | agricola
  /-- [TRLRHL 78.2] Actividad ganadera dependiente: no constituye hecho imponible. -/
  | ganaderaDependiente
  /-- [TRLRHL 78.2] Actividad forestal: no constituye hecho imponible. -/
  | forestal
  /-- [TRLRHL 78.2] Actividad pesquera: no constituye hecho imponible. -/
  | pesquera
  deriving Repr, DecidableEq

/-- [TRLRHL 78.1] [TRLRHL 78.2] ¿Constituye hecho imponible del IAE? Las agrícolas, ganaderas
dependientes, forestales y pesqueras no lo constituyen. -/
def SujetaIAE : ActividadEconomica → Prop
  | .agricola | .ganaderaDependiente | .forestal | .pesquera => False
  | .ganaderaIndependiente | .minera | .industrial | .comercial | .deServicios | .profesional
  | .artistica => True

instance : DecidablePred SujetaIAE := fun a => by
  cases a <;> simp only [SujetaIAE] <;> infer_instance

/-- [TRLRHL 78.2] ¿Es la actividad empresarial a efectos del impuesto? Lo son las ganaderas
independientes, las mineras, las industriales, las comerciales y las de servicios. -/
def EsEmpresarial : ActividadEconomica → Bool
  | .ganaderaIndependiente | .minera | .industrial | .comercial | .deServicios => true
  | .profesional | .artistica | .agricola | .ganaderaDependiente | .forestal | .pesquera => false

/-- [TRLRHL 78.2] Los cuatro casos en que la ganadería tiene carácter independiente. -/
structure Ganaderia where
  /-- [TRLRHL 78.2.a)] Pasta o se alimenta fundamentalmente en tierras que no explota agrícola o
  forestalmente el dueño del ganado. -/
  pastaEnTierrasNoExplotadasPorElDuenio : Bool := false
  /-- [TRLRHL 78.2.b)] Estabulada fuera de las fincas rústicas. -/
  estabuladaFueraDeLasFincasRusticas : Bool := false
  /-- [TRLRHL 78.2.c)] Trashumante o trasterminante. -/
  trashumante : Bool := false
  /-- [TRLRHL 78.2.d)] Se alimenta fundamentalmente con piensos no producidos en la finca en que se
  cría. -/
  seAlimentaConPiensosNoProducidosEnLaFinca : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 78.2] ¿Es independiente la ganadería? Basta uno de los cuatro casos. -/
def GanaderiaIndependiente (g : Ganaderia) : Prop :=
  g.pastaEnTierrasNoExplotadasPorElDuenio = true ∨ g.estabuladaFueraDeLasFincasRusticas = true ∨
    g.trashumante = true ∨ g.seAlimentaConPiensosNoProducidosEnLaFinca = true

instance (g : Ganaderia) : Decidable (GanaderiaIndependiente g) := by
  unfold GanaderiaIndependiente
  infer_instance

example : SujetaIAE .profesional := by decide
example : ¬ SujetaIAE .agricola := by decide
example : ¬ SujetaIAE .ganaderaDependiente := by decide
example : ¬ SujetaIAE .pesquera := by decide
example : EsEmpresarial .ganaderaIndependiente = true := by decide
example : EsEmpresarial .profesional = false := by decide
example : GanaderiaIndependiente ⟨false, false, false, true⟩ := by decide
example : ¬ GanaderiaIndependiente ⟨false, false, false, false⟩ := by decide

/-- [TRLRHL 78.2] La ganadería estabulada fuera de las fincas rústicas tiene carácter independiente y
por tanto es actividad empresarial sujeta. -/
theorem la_ganaderia_estabulada_fuera_de_la_finca_es_independiente (g : Ganaderia)
    (h : g.estabuladaFueraDeLasFincasRusticas = true) : GanaderiaIndependiente g := by
  unfold GanaderiaIndependiente
  simp [h]

/-- [TRLRHL 78.2] La ganadería dependiente no constituye hecho imponible, mientras la independiente sí. -/
theorem la_ganaderia_dependiente_no_es_hecho_imponible :
    SujetaIAE .ganaderaIndependiente ∧ ¬ SujetaIAE .ganaderaDependiente := by
  refine ⟨by decide, by decide⟩

/-- [TRLRHL 78.2] Las actividades agrícolas, forestales y pesqueras quedan fuera del hecho imponible
aunque se ejerzan con ordenación de medios. -/
theorem las_actividades_primarias_no_son_hecho_imponible :
    ¬ SujetaIAE .agricola ∧ ¬ SujetaIAE .forestal ∧ ¬ SujetaIAE .pesquera := by
  refine ⟨by decide, by decide, by decide⟩

/-- [TRLRHL 81] Los supuestos de no sujeción del IAE. -/
inductive NoSujecionIAE where
  /-- [TRLRHL 81.1] Enajenación de bienes integrados en el activo fijo inventariados como inmovilizado
  con más de dos años de antelación, y venta de bienes de uso particular del vendedor. -/
  | enajenacionDeActivoFijo
  /-- [TRLRHL 81.2] Venta de los productos que se reciben en pago de trabajos personales o servicios
  profesionales. -/
  | ventaDeProductosRecibidosEnPago
  /-- [TRLRHL 81.3] Exposición de artículos con el fin exclusivo de decoración o adorno del
  establecimiento. -/
  | exposicionConFinDecorativo
  /-- [TRLRHL 81.4] Venta al por menor de un solo acto u operación aislada. -/
  | ventaAlPorMenorAislada
  deriving Repr, DecidableEq

/-- [TRLRHL 81] Datos de la operación a efectos de las no sujeciones del art. 81. -/
structure DatosNoSujecionIAE where
  /-- Años que el bien llevaba inventariado como inmovilizado antes de transmitirse. -/
  aniosInventariado : Nat := 0
  /-- La exposición de artículos tiene fin exclusivamente decorativo. -/
  finExclusivamenteDecorativo : Bool := false
  /-- Se trata de un solo acto u operación aislada de venta al por menor. -/
  actoAisladoDeVentaAlPorMenor : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 81.1] ¿Está no sujeta la enajenación del activo fijo? Hace falta que el bien hubiera
figurado inventariado como inmovilizado con más de dos años de antelación. -/
def NoSujetoActivoFijo (d : DatosNoSujecionIAE) : Prop := 2 < d.aniosInventariado

instance (d : DatosNoSujecionIAE) : Decidable (NoSujetoActivoFijo d) :=
  inferInstanceAs (Decidable (_ < _))

/-- [TRLRHL 81.3] [TRLRHL 81.4] ¿Está no sujeta la exposición o la venta aislada? -/
def NoSujetoPorExposicionOVentaAislada (d : DatosNoSujecionIAE) : Prop :=
  d.finExclusivamenteDecorativo = true ∨ d.actoAisladoDeVentaAlPorMenor = true

instance (d : DatosNoSujecionIAE) : Decidable (NoSujetoPorExposicionOVentaAislada d) := by
  unfold NoSujetoPorExposicionOVentaAislada
  infer_instance

example : NoSujetoActivoFijo ⟨3, false, false⟩ := by decide
example : ¬ NoSujetoActivoFijo ⟨2, false, false⟩ := by decide
example : NoSujetoPorExposicionOVentaAislada ⟨0, true, false⟩ := by decide
example : NoSujetoPorExposicionOVentaAislada ⟨0, false, true⟩ := by decide
example : ¬ NoSujetoPorExposicionOVentaAislada ⟨0, false, false⟩ := by decide

/-- [TRLRHL 81.1] Un bien inventariado como inmovilizado solo dos años antes no está en el supuesto de
no sujeción: el texto exige «más de dos años». -/
theorem el_activo_fijo_necesita_mas_de_dos_anios (d : DatosNoSujecionIAE)
    (h : d.aniosInventariado ≤ 2) : ¬ NoSujetoActivoFijo d := by
  unfold NoSujetoActivoFijo
  simp [Nat.not_lt.mpr h]

/-- [TRLRHL 81.3] La exposición de artículos para regalo a los clientes no es no sujeta: la no sujeción
solo alcanza a la exposición con fin decorativo o de adorno. -/
theorem la_exposicion_para_regalo_esta_sujeta (d : DatosNoSujecionIAE)
    (h : d.finExclusivamenteDecorativo = false) (h2 : d.actoAisladoDeVentaAlPorMenor = false) :
    ¬ NoSujetoPorExposicionOVentaAislada d := by
  unfold NoSujetoPorExposicionOVentaAislada
  simp [h, h2]

/-- [TRLRHL 83] Es sujeto pasivo del IAE quien realiza en territorio nacional cualquiera de las actividades
que originan el hecho imponible, sea persona física, jurídica o entidad del art. 35.4 de la LGT. -/
def EsSujetoPasivoIAE (realizaLaActividadSujeta : Bool) : Prop := realizaLaActividadSujeta = true

instance (b : Bool) : Decidable (EsSujetoPasivoIAE b) := by
  unfold EsSujetoPasivoIAE
  infer_instance

example : EsSujetoPasivoIAE true := by decide
example : ¬ EsSujetoPasivoIAE false := by decide

/-- [TRLRHL 82.1] Las clases de sujeto pasivo del IAE a efectos de las exenciones. -/
inductive ClaseSujetoIAE where
  /-- [TRLRHL 82.1.a)] El Estado, las comunidades autónomas y las entidades locales. -/
  | estadoOComunidadAutonoma
  /-- [TRLRHL 82.1.a)] Las entidades locales. -/
  | entidadLocal
  /-- [TRLRHL 82.1.a)] Los organismos autónomos del Estado y las entidades de derecho público análogas.
  -/
  | organismoAutonomoOEntidadPublica
  /-- [TRLRHL 82.1.c), primer guion] Las personas físicas, sean o no residentes. -/
  | personaFisica
  /-- [TRLRHL 82.1.c), segundo guion] Los sujetos pasivos del Impuesto sobre Sociedades, las sociedades
  civiles y las entidades del art. 35.4 de la LGT. -/
  | sociedadCivilOEntidad354
  /-- [TRLRHL 82.1.c), tercer párrafo] Los contribuyentes del Impuesto sobre la Renta de no Residentes
  que operen mediante establecimiento permanente. -/
  | noResidenteConEstablecimientoPermanente
  /-- [TRLRHL 82.1.d)] Las entidades gestoras de la Seguridad Social. -/
  | entidadGestoraDeLaSeguridadSocial
  /-- [TRLRHL 82.1.d)] Las mutualidades de previsión social. -/
  | mutualidadDePrevisionSocial
  /-- [TRLRHL 82.1.e)] Los organismos públicos de investigación. -/
  | organismoPublicoDeInvestigacion
  /-- [TRLRHL 82.1.e)] Los establecimientos de enseñanza costeados con fondos públicos o en concierto.
  -/
  | centroDeEnsenanza
  /-- [TRLRHL 82.1.f)] Las asociaciones y fundaciones de personas con discapacidad sin ánimo de lucro.
  -/
  | asociacionDePersonasConDiscapacidad
  /-- [TRLRHL 82.1.g)] La Cruz Roja Española. -/
  | cruzRoja
  /-- [TRLRHL 82.1.h)] Los sujetos a los que alcance una exención de tratado o convenio internacional. -/
  | convenioInternacional
  deriving Repr, DecidableEq

/-- [TRLRHL 82.1] ¿Está exenta esta clase de sujeto por su propia naturaleza, sin mirar la cifra de
negocios? Las sociedades y los no residentes con establecimiento permanente dependen del umbral del
millón de euros. -/
def ExentoPorClase : ClaseSujetoIAE → Bool
  | .sociedadCivilOEntidad354 | .noResidenteConEstablecimientoPermanente => false
  | .estadoOComunidadAutonoma | .entidadLocal | .organismoAutonomoOEntidadPublica | .personaFisica
  | .entidadGestoraDeLaSeguridadSocial | .mutualidadDePrevisionSocial
  | .organismoPublicoDeInvestigacion | .centroDeEnsenanza | .asociacionDePersonasConDiscapacidad
  | .cruzRoja | .convenioInternacional => true

/-- [TRLRHL 82.4] La exención de los párrafos e) y f) tiene carácter rogado: se concede a instancia de
parte. -/
def ExencionRogadaIAE : ClaseSujetoIAE → Bool
  | .organismoPublicoDeInvestigacion | .centroDeEnsenanza
  | .asociacionDePersonasConDiscapacidad => true
  | .estadoOComunidadAutonoma | .entidadLocal | .organismoAutonomoOEntidadPublica | .personaFisica
  | .sociedadCivilOEntidad354 | .noResidenteConEstablecimientoPermanente
  | .entidadGestoraDeLaSeguridadSocial | .mutualidadDePrevisionSocial | .cruzRoja
  | .convenioInternacional => false

/-- [TRLRHL 82.2] ¿Está el sujeto obligado a presentar declaración de alta en la matrícula? La dispensa
alcanza solo a los párrafos a), d), g) y h) del art. 82.1: no están obligados los del Estado y las
comunidades autónomas, las entidades locales y sus entidades públicas análogas, las entidades gestoras
de la Seguridad Social y las mutualidades de previsión social —los dos sujetos de la letra d)—, la Cruz
Roja y los sujetos de convenio internacional; los demás sí lo están. -/
def ObligadoADeclaracionDeAlta : ClaseSujetoIAE → Bool
  | .estadoOComunidadAutonoma | .entidadLocal | .organismoAutonomoOEntidadPublica
  | .entidadGestoraDeLaSeguridadSocial | .mutualidadDePrevisionSocial | .cruzRoja
  | .convenioInternacional => false
  | .personaFisica | .sociedadCivilOEntidad354 | .noResidenteConEstablecimientoPermanente
  | .organismoPublicoDeInvestigacion | .centroDeEnsenanza
  | .asociacionDePersonasConDiscapacidad => true

example : ObligadoADeclaracionDeAlta .mutualidadDePrevisionSocial = false := by decide

/-- [TRLRHL 82.1] Datos del sujeto pasivo del IAE a efectos de la exención. -/
structure DatosSujetoIAE where
  /-- Clase de sujeto del art. 82.1. -/
  clase : ClaseSujetoIAE := .personaFisica
  /-- Importe neto de la cifra de negocios, en céntimos. -/
  incn : Centimos := 0
  /-- Períodos impositivos en que se ha desarrollado la actividad. -/
  periodosDeActividad : Nat := 0
  /-- La actividad se desarrolló antes bajo otra titularidad (fusión, escisión, aportación de ramas). -/
  inicioBajoOtraTitularidad : Bool := false
  /-- El contribuyente de no residentes opera mediante establecimiento permanente. -/
  operaMedianteEstablecimientoPermanente : Bool := false
  /-- El interesado ha instado la exención rogada. -/
  solicitada : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 82.1.b)] Los dos primeros períodos impositivos de desarrollo de la actividad, contados solo
si la actividad no se ha ejercido antes bajo otra titularidad. -/
def ExentoPorInicioDeActividad (d : DatosSujetoIAE) : Prop :=
  d.inicioBajoOtraTitularidad = false ∧ d.periodosDeActividad < 2

instance (d : DatosSujetoIAE) : Decidable (ExentoPorInicioDeActividad d) := by
  unfold ExentoPorInicioDeActividad
  infer_instance

/-- [TRLRHL 82.1.c)] La exención del millón de euros: alcanza a las sociedades civiles y entidades del
art. 35.4 de la LGT y a los no residentes que operen mediante establecimiento permanente, con un importe
neto de la cifra de negocios inferior a 1.000.000 de euros. -/
def ExentoPorCifraDeNegocios (d : DatosSujetoIAE) : Prop :=
  d.incn < euros 1000000 ∧
    (d.clase = .sociedadCivilOEntidad354 ∨
      (d.clase = .noResidenteConEstablecimientoPermanente ∧
        d.operaMedianteEstablecimientoPermanente = true))

instance (d : DatosSujetoIAE) : Decidable (ExentoPorCifraDeNegocios d) := by
  unfold ExentoPorCifraDeNegocios
  infer_instance

/-- [TRLRHL 82.1] ¿Está exento el sujeto pasivo del IAE? Por la clase de sujeto —con la solicitud de las
exenciones rogadas—, por estar en los dos primeros períodos de actividad o por no llegar al millón de
euros de cifra de negocios. -/
def ExentoIAE (d : DatosSujetoIAE) : Prop :=
  (ExentoPorClase d.clase = true ∧ (ExencionRogadaIAE d.clase = false ∨ d.solicitada = true)) ∨
    ExentoPorInicioDeActividad d ∨ ExentoPorCifraDeNegocios d

instance (d : DatosSujetoIAE) : Decidable (ExentoIAE d) := by
  unfold ExentoIAE
  infer_instance

example : ExentoIAE ({ } : DatosSujetoIAE) := by decide
example : ExentoIAE ({ clase := .personaFisica, incn := euros 5000000 } : DatosSujetoIAE) := by decide
example : ExentoIAE ({ clase := .sociedadCivilOEntidad354, incn := euros 999999 } : DatosSujetoIAE) := by decide
example : ¬ ExentoIAE ({ clase := .sociedadCivilOEntidad354, incn := euros 1000000, periodosDeActividad := 5 } : DatosSujetoIAE) := by decide
example : ExentoIAE ({ clase := .sociedadCivilOEntidad354, incn := euros 2000000, periodosDeActividad := 1 } : DatosSujetoIAE) := by decide
example : ¬ ExentoIAE ({ clase := .centroDeEnsenanza, incn := euros 2000000, periodosDeActividad := 5 } : DatosSujetoIAE) := by decide
example : ExentoIAE ({ clase := .centroDeEnsenanza, incn := euros 2000000, periodosDeActividad := 5, solicitada := true } : DatosSujetoIAE) := by decide
example : ¬ ExentoIAE ({ clase := .noResidenteConEstablecimientoPermanente, incn := euros 500000, periodosDeActividad := 5 } : DatosSujetoIAE) := by decide
example : ExentoIAE ({ clase := .noResidenteConEstablecimientoPermanente, incn := euros 500000, periodosDeActividad := 5, operaMedianteEstablecimientoPermanente := true } : DatosSujetoIAE) := by decide

/-- [TRLRHL 82.1.c), primer guion] La persona física está exenta siempre, sin límite de cifra de
negocios: es la diferencia con las sociedades del segundo guion. -/
theorem la_persona_fisica_esta_exenta_sin_limite_de_cifra (d : DatosSujetoIAE)
    (hc : d.clase = .personaFisica) : ExentoIAE d := by
  unfold ExentoIAE ExentoPorClase ExencionRogadaIAE
  rw [hc]
  simp

/-- [TRLRHL 82.1.c), segundo guion] La exención del millón de euros no alcanza a quien factura
1.000.000 de euros o más: el texto exige una cifra «inferior». -/
theorem la_sociedad_que_llega_al_millon_no_esta_exenta_por_la_cifra (d : DatosSujetoIAE)
    (h : euros 1000000 ≤ d.incn) : ¬ ExentoPorCifraDeNegocios d := by
  unfold ExentoPorCifraDeNegocios
  simp [Nat.not_lt.mpr h]

/-- [TRLRHL 82.1.b)] La exención de los dos primeros períodos no alcanza al tercero. -/
theorem la_exencion_de_inicio_dura_dos_periodos (d : DatosSujetoIAE)
    (h : 2 ≤ d.periodosDeActividad) : ¬ ExentoPorInicioDeActividad d := by
  unfold ExentoPorInicioDeActividad
  simp [Nat.not_lt.mpr h]

/-- [TRLRHL 82.1.b)] Quien ya ejerció la actividad bajo otra titularidad no está en el primer inicio: la
fusión, la escisión o la aportación de ramas no reabren la exención. -/
theorem el_inicio_bajo_otra_titularidad_no_abre_la_exencion (d : DatosSujetoIAE)
    (h : d.inicioBajoOtraTitularidad = true) : ¬ ExentoPorInicioDeActividad d := by
  unfold ExentoPorInicioDeActividad
  simp [h]

/-- [TRLRHL 82.4] La exención de los organismos públicos de investigación y de los centros de enseñanza es
rogada: sin solicitud no se aplica. -/
theorem la_exencion_de_los_centros_de_ensenanza_es_rogada (d : DatosSujetoIAE)
    (hc : d.clase = .centroDeEnsenanza) (hs : d.solicitada = false)
    (hincn : euros 1000000 ≤ d.incn) (hper : 2 ≤ d.periodosDeActividad) : ¬ ExentoIAE d := by
  unfold ExentoIAE ExentoPorClase ExencionRogadaIAE ExentoPorInicioDeActividad
    ExentoPorCifraDeNegocios
  rw [hc]
  simp [hs, Nat.not_lt.mpr hincn, Nat.not_lt.mpr hper]

/-- [TRLRHL 82.2] Los sujetos del art. 82.1.a) no están obligados a presentar declaración de alta en la
matrícula, pero los centros de enseñanza exentos del 82.1.e) sí. -/
theorem la_dispensa_de_alta_no_alcanza_a_los_centros_de_ensenanza :
    ObligadoADeclaracionDeAlta .estadoOComunidadAutonoma = false ∧
      ObligadoADeclaracionDeAlta .centroDeEnsenanza = true := by decide

/-! ## Arts. 84-88: cuota, coeficientes y bonificaciones del IAE -/

/-- [TRLRHL 84] [TRLRHL 88.2.a)] La cuota tributaria del IAE resulta de aplicar las tarifas y los
coeficientes de ponderación y de situación. -/
def cuotaTributariaIAE (cuotaDeTarifa : Centimos) (coeficienteDePonderacion
    coeficienteDeSituacion : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos (aplicarPuntosBasicos cuotaDeTarifa coeficienteDePonderacion)
    coeficienteDeSituacion

/-- [TRLRHL 86] Coeficiente de ponderación por tramos del importe neto de la cifra de negocios: 1,29 de
1 a 5 millones, 1,30 de 5 a 10, 1,32 de 10 a 50, 1,33 de 50 a 100 y 1,35 por encima de 100 millones de
euros. -/
def coeficienteDePonderacion (incn : Centimos) : PuntosBasicos :=
  if incn ≤ euros 5000000 then 12900
  else if incn ≤ euros 10000000 then 13000
  else if incn ≤ euros 50000000 then 13200
  else if incn ≤ euros 100000000 then 13300
  else 13500

/-- [TRLRHL 86] Coeficiente de ponderación de quien no tiene cifra neta de negocio: 1,31. -/
def coeficienteDePonderacionSinCifraDeNegocios : PuntosBasicos := 13100

/-- [TRLRHL 86] El coeficiente de ponderación aplicable, que es el de la tabla o el 1,31 de quien no
tiene cifra neta de negocio. -/
def coeficienteAplicableIAE (sinCifraDeNegocios : Bool) (incn : Centimos) : PuntosBasicos :=
  if sinCifraDeNegocios then coeficienteDePonderacionSinCifraDeNegocios
  else coeficienteDePonderacion incn

/-- [TRLRHL 87.1] La escala de coeficientes que pondera la situación física del local dentro del término
municipal, por categorías de calle. -/
def escalaDeSituacionValida (escala : List PuntosBasicos) : Bool :=
  escala.all (fun c => 4000 ≤ c && c ≤ 38000)

example : escalaDeSituacionValida [4000, 5000, 6000] = true := by decide
example : escalaDeSituacionValida [4000, 39000] = false := by decide

/-- [TRLRHL 87.2] El coeficiente de situación no puede ser inferior a 0,4 ni superior a 3,8. -/
def coeficienteDeSituacionMinimo : PuntosBasicos := 4000

/-- [TRLRHL 87.2] Tope superior del coeficiente de situación: 3,8. -/
def coeficienteDeSituacionMaximo : PuntosBasicos := 38000

/-- [TRLRHL 87.2] ¿Está el coeficiente de situación dentro de sus límites? -/
def CoeficienteDeSituacionValido (c : PuntosBasicos) : Prop :=
  coeficienteDeSituacionMinimo ≤ c ∧ c ≤ coeficienteDeSituacionMaximo

instance (c : PuntosBasicos) : Decidable (CoeficienteDeSituacionValido c) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [TRLRHL 87.3] El número de categorías de calle de cada municipio no puede ser inferior a dos ni
superior a nueve. -/
def CategoriasDeCalleValidas (categorias : Nat) : Prop := 2 ≤ categorias ∧ categorias ≤ 9

instance (categorias : Nat) : Decidable (CategoriasDeCalleValidas categorias) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [TRLRHL 87.5] La diferencia entre el coeficiente de una calle y el de la categoría superior o
inferior no puede ser menor de 0,10. -/
def diferenciaMinimaEntreCategorias : PuntosBasicos := 1000

/-- [TRLRHL 87.5] ¿Guardan dos categorías contiguas la diferencia mínima de 0,10? -/
def DiferenciaSuficiente (inferior superior : PuntosBasicos) : Prop :=
  diferenciaMinimaEntreCategorias ≤ superior - inferior

instance (inferior superior : PuntosBasicos) : Decidable (DiferenciaSuficiente inferior superior) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [TRLRHL 88] Las bonificaciones de la cuota del IAE. -/
inductive BonificacionIAE where
  /-- [TRLRHL 88.1.a)] La de las cooperativas, uniones, federaciones y sociedades agrarias de
  transformación, en los términos de la Ley 20/1990. -/
  | cooperativas
  /-- [TRLRHL 88.1.b)] El 50 % para quienes inician una actividad profesional, durante los cinco años
  siguientes al segundo período impositivo. -/
  | inicioDeActividadProfesional
  /-- [TRLRHL 88.2.a)] Hasta el 50 % para quienes inician una actividad empresarial. -/
  | inicioDeActividadEmpresarial
  /-- [TRLRHL 88.2.b)] Hasta el 50 % por creación de empleo con contrato indefinido. -/
  | creacionDeEmpleo
  /-- [TRLRHL 88.2.c)] Hasta el 50 % por energías renovables, cogeneración, alejamiento de zonas
  pobladas o plan de transporte de trabajadores. -/
  | energiasRenovablesOPlanDeTransporte
  /-- [TRLRHL 88.2.d)] Hasta el 50 % con renta o rendimiento neto de la actividad negativos o
  inferiores al que fije la ordenanza. -/
  | rentaNegativa
  /-- [TRLRHL 88.2.e)] Hasta el 95 % por actividades declaradas de especial interés o utilidad
  municipal. -/
  | actividadDeInteresMunicipal
  /-- [TRLRHL 88.2.f)] Hasta el 50 % por puntos de recarga para vehículos eléctricos. -/
  | puntosDeRecarga
  deriving Repr, DecidableEq

/-- [TRLRHL 88.1] ¿Es obligatoria la bonificación? Lo son la de las cooperativas y la del 50 % por
inicio de actividad profesional; las demás solo si la ordenanza las establece. -/
def BonificacionObligatoriaIAE : BonificacionIAE → Bool
  | .cooperativas | .inicioDeActividadProfesional => true
  | .inicioDeActividadEmpresarial | .creacionDeEmpleo | .energiasRenovablesOPlanDeTransporte
  | .rentaNegativa | .actividadDeInteresMunicipal | .puntosDeRecarga => false

/-- [TRLRHL 88] El porcentaje máximo de cada bonificación del IAE. La de las cooperativas se remite a la
Ley 20/1990 y no tiene tope propio en este texto (`none`). -/
def maximoBonificacionIAE : BonificacionIAE → Option PuntosBasicos
  | .cooperativas => none
  | .inicioDeActividadProfesional => some 5000
  | .inicioDeActividadEmpresarial => some 5000
  | .creacionDeEmpleo => some 5000
  | .energiasRenovablesOPlanDeTransporte => some 5000
  | .rentaNegativa => some 5000
  | .actividadDeInteresMunicipal => some 9500
  | .puntosDeRecarga => some 5000

/-- [TRLRHL 88] ¿Es admisible el porcentaje de esa bonificación del IAE? -/
def BonificacionIAEAdmisible (b : BonificacionIAE) (p : PuntosBasicos) : Prop :=
  match maximoBonificacionIAE b with
  | some maximo => p ≤ maximo
  | none => False

instance (b : BonificacionIAE) (p : PuntosBasicos) : Decidable (BonificacionIAEAdmisible b p) := by
  unfold BonificacionIAEAdmisible
  split <;> infer_instance

/-- [TRLRHL 88.1.b)] [TRLRHL 88.2.a)] Los años de bonificación por inicio de actividad: cinco. -/
def aniosBonificacionPorInicioIAE : Nat := 5

example : coeficienteDePonderacion (euros 1000000) = 12900 := by decide
example : coeficienteDePonderacion (euros 5000000) = 12900 := by decide
example : coeficienteDePonderacion (euros 5000001) = 13000 := by decide
example : coeficienteDePonderacion (euros 10000000) = 13000 := by decide
example : coeficienteDePonderacion (euros 10000001) = 13200 := by decide
example : coeficienteDePonderacion (euros 50000000) = 13200 := by decide
example : coeficienteDePonderacion (euros 50000001) = 13300 := by decide
example : coeficienteDePonderacion (euros 100000000) = 13300 := by decide
example : coeficienteDePonderacion (euros 100000001) = 13500 := by decide
example : coeficienteAplicableIAE true 0 = 13100 := by decide
example : coeficienteAplicableIAE false (euros 2000000) = 12900 := by decide
example : CoeficienteDeSituacionValido 4000 := by decide
example : CoeficienteDeSituacionValido 38000 := by decide
example : ¬ CoeficienteDeSituacionValido 3999 := by decide
example : ¬ CoeficienteDeSituacionValido 38001 := by decide
example : CategoriasDeCalleValidas 2 := by decide
example : CategoriasDeCalleValidas 9 := by decide
example : ¬ CategoriasDeCalleValidas 1 := by decide
example : ¬ CategoriasDeCalleValidas 10 := by decide
example : DiferenciaSuficiente 1000 2000 := by decide
example : ¬ DiferenciaSuficiente 1000 1999 := by decide
example : BonificacionIAEAdmisible .inicioDeActividadEmpresarial 5000 := by decide
example : ¬ BonificacionIAEAdmisible .inicioDeActividadEmpresarial 5001 := by decide
example : BonificacionIAEAdmisible .actividadDeInteresMunicipal 9500 := by decide
example : ¬ BonificacionIAEAdmisible .actividadDeInteresMunicipal 9501 := by decide
example : ¬ BonificacionIAEAdmisible .cooperativas 1 := by decide
example : cuotaTributariaIAE (euros 1000) 12900 10000 = euros 1290 := by decide

/-- [TRLRHL 86] Los cinco coeficientes de la tabla, del tramo más bajo al más alto. -/
def coeficientesDePonderacion : List PuntosBasicos := [12900, 13000, 13200, 13300, 13500]

/-- [TRLRHL 86] ¿Están todos los coeficientes de una tabla entre el 1,29 y el 1,35? -/
def CoeficientesDePonderacionEnElRango (cs : List PuntosBasicos) : Bool :=
  cs.all (fun c => 12900 ≤ c && c ≤ 13500)

example : CoeficientesDePonderacionEnElRango coeficientesDePonderacion = true := by decide
example : CoeficientesDePonderacionEnElRango [12800, 13000] = false := by decide
example : coeficientesDePonderacion.length = 5 := by decide

/-- [TRLRHL 86] Sin cifra neta de negocio el coeficiente es el 1,31, no el 1,29 del primer tramo. -/
theorem sin_cifra_de_negocio_el_coeficiente_es_el_treinta_y_uno :
    coeficienteDePonderacionSinCifraDeNegocios = 13100 := by decide

/-- [TRLRHL 87.3] [TRLRHL 87.4] Con una sola categoría de calle no puede establecerse el coeficiente de
situación: el texto exige entre dos y nueve categorías. -/
theorem con_una_sola_categoria_no_cabe_coeficiente_de_situacion (categorias : Nat)
    (h : categorias = 1) : ¬ CategoriasDeCalleValidas categorias := by
  unfold CategoriasDeCalleValidas
  omega

/-- [TRLRHL 88.2.a)] La bonificación por inicio de actividad empresarial se aplica a la cuota ya
ponderada y modificada por el coeficiente de situación, no a la cuota de tarifa. -/
theorem la_bonificacion_por_inicio_se_aplica_a_la_cuota_ponderada (cuotaDeTarifa : Centimos)
    (coeficienteDePonderacion coeficienteDeSituacion : PuntosBasicos) (p : PuntosBasicos)
    (hp : BonificacionIAEAdmisible .inicioDeActividadEmpresarial p) :
    aplicarPuntosBasicos
        (cuotaTributariaIAE cuotaDeTarifa coeficienteDePonderacion coeficienteDeSituacion) p ≤
      cuotaTributariaIAE cuotaDeTarifa coeficienteDePonderacion coeficienteDeSituacion := by
  unfold BonificacionIAEAdmisible maximoBonificacionIAE at hp
  have hmax : p ≤ 10000 := Nat.le_trans hp (by decide)
  exact aplicarPuntosBasicos_le_base _ _ hmax

/-- [TRLRHL 88.1.a)] La bonificación de las cooperativas no tiene tope propio porque se remite a la Ley
20/1990, de modo que este módulo no puede admitir ningún porcentaje suyo. -/
theorem la_bonificacion_de_las_cooperativas_se_remite_a_la_ley_20_1990 (p : PuntosBasicos) :
    ¬ BonificacionIAEAdmisible .cooperativas p := by
  unfold BonificacionIAEAdmisible maximoBonificacionIAE
  simp

/-- [TRLRHL 88.1.b)] Las bonificaciones obligatorias del IAE son dos y las potestativas seis. -/
theorem las_bonificaciones_obligatorias_del_iae_son_dos :
    BonificacionObligatoriaIAE .cooperativas = true ∧
      BonificacionObligatoriaIAE .inicioDeActividadProfesional = true ∧
      BonificacionObligatoriaIAE .creacionDeEmpleo = false := by
  refine ⟨by decide, by decide, by decide⟩

/-! ## Arts. 89-91 y 134: período impositivo, prorrateo y recargo provincial del IAE -/

/-- [TRLRHL 89.2] Trimestres naturales que se prorratean en el alta: los que restan hasta final del año,
incluido el del comienzo. -/
def trimestresQueRestanDelAlta (trimestreDeComienzo : Nat) : Nat := 5 - trimestreDeComienzo

/-- [TRLRHL 89.2] Trimestres naturales que se prorratean en la baja: los transcurridos hasta el cese,
excluido aquel en que se produce. -/
def trimestresHastaLaBaja (trimestreDelCese : Nat) : Nat := trimestreDelCese - 1

/-- [TRLRHL 89.2] Cuota prorrateada por trimestres naturales sobre la cuota anual. -/
def cuotaProrrateadaIAE (cuotaAnual : Centimos) (trimestres : Nat) : Centimos :=
  cuotaAnual * trimestres / 4

/-- [TRLRHL 85.3] ¿Soporta la cuota el coeficiente de situación del art. 87 y el recargo provincial del
art. 134? Solo las cuotas municipales: las provinciales y nacionales no los soportan. -/
inductive CuotaIAE where
  /-- Cuota mínima municipal. -/
  | municipal
  /-- Cuota provincial fijada por las tarifas. -/
  | provincial
  /-- Cuota nacional fijada por las tarifas. -/
  | nacional
  deriving Repr, DecidableEq

/-- [TRLRHL 85.3] ¿Se le aplican el coeficiente de situación y el recargo provincial? -/
def SoportaCoeficienteYRecargo : CuotaIAE → Bool
  | .municipal => true
  | .provincial | .nacional => false

/-- [TRLRHL 134.2] El recargo provincial no puede ser superior al 40 % de las cuotas municipales
modificadas por el coeficiente de ponderación. -/
def recargoProvincialMaximo : PuntosBasicos := 4000

/-- [TRLRHL 134.2] ¿Es admisible el tipo del recargo provincial? -/
def RecargoProvincialValido (tipo : PuntosBasicos) : Prop := tipo ≤ recargoProvincialMaximo

instance (tipo : PuntosBasicos) : Decidable (RecargoProvincialValido tipo) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [TRLRHL 134.2] Base del recargo provincial: las cuotas municipales modificadas por el coeficiente de
ponderación, sin el coeficiente de situación. -/
def baseDelRecargoProvincial (cuotaDeTarifa : Centimos) (coeficienteDePonderacion : PuntosBasicos) :
    Centimos :=
  aplicarPuntosBasicos cuotaDeTarifa coeficienteDePonderacion

/-- [TRLRHL 134.2] Cuota municipal con el recargo provincial. -/
def cuotaConRecargoProvincial (cuotaMunicipal : Centimos) (tipoDelRecargo : PuntosBasicos) : Centimos :=
  cuotaMunicipal + aplicarPuntosBasicos cuotaMunicipal tipoDelRecargo

example : trimestresQueRestanDelAlta 1 = 4 := by decide
example : trimestresQueRestanDelAlta 2 = 3 := by decide
example : trimestresQueRestanDelAlta 4 = 1 := by decide
example : trimestresHastaLaBaja 1 = 0 := by decide
example : trimestresHastaLaBaja 2 = 1 := by decide
example : trimestresHastaLaBaja 4 = 3 := by decide
example : cuotaProrrateadaIAE (euros 1000) 3 = euros 750 := by decide
example : cuotaProrrateadaIAE (euros 1000) 0 = 0 := by decide
example : SoportaCoeficienteYRecargo .municipal = true := by decide
example : SoportaCoeficienteYRecargo .nacional = false := by decide
example : RecargoProvincialValido 4000 := by decide
example : ¬ RecargoProvincialValido 4001 := by decide
example : cuotaConRecargoProvincial (euros 1000) 4000 = euros 1400 := by decide

/-- [TRLRHL 89.2] En el alta, la cuota se prorratea incluyendo el trimestre en que comienza la actividad:
cuatro trimestres si empieza en el primero y uno si empieza en el cuarto. -/
theorem el_alta_prorratea_incluido_el_trimestre_de_comienzo (trimestre : Nat)
    (h : trimestre = 1) : trimestresQueRestanDelAlta trimestre = 4 := by
  subst h
  decide

/-- [TRLRHL 89.2] En la baja, el trimestre del cese queda excluido del prorrateo: cesando en el segundo
trimestre se prorratea un solo trimestre. -/
theorem la_baja_excluye_el_trimestre_del_cese (trimestre : Nat) (h : trimestre = 2) :
    trimestresHastaLaBaja trimestre = 1 := by
  subst h
  decide

/-- [TRLRHL 89.2] El alta en el cuarto trimestre prorratea un solo trimestre y no cuatro: la cuota no es
irreducible cuando el comienzo no coincide con el año natural. -/
theorem el_alta_en_el_cuarto_trimestre_prorratea_un_trimestre :
    trimestresQueRestanDelAlta 4 = 1 := by decide

/-- [TRLRHL 89.2] La cuota prorrateada no supera la cuota anual. -/
theorem la_cuota_prorrateada_no_supera_la_anual (cuotaAnual : Centimos) (trimestres : Nat)
    (h : trimestres ≤ 4) : cuotaProrrateadaIAE cuotaAnual trimestres ≤ cuotaAnual := by
  unfold cuotaProrrateadaIAE
  have hmul : cuotaAnual * trimestres ≤ cuotaAnual * 4 := Nat.mul_le_mul_left cuotaAnual h
  have hdiv : cuotaAnual * trimestres / 4 ≤ cuotaAnual * 4 / 4 := Nat.div_le_div_right hmul
  have h4 : cuotaAnual * 4 / 4 = cuotaAnual := by
    rw [Nat.mul_comm cuotaAnual 4]
    exact Nat.mul_div_cancel_left cuotaAnual (by decide : 0 < 4)
  rwa [h4] at hdiv

/-- [TRLRHL 85.3] Las cuotas nacionales y provinciales no soportan ni el coeficiente de situación ni el
recargo provincial. -/
theorem las_cuotas_no_municipales_no_soportan_recargo (c : CuotaIAE)
    (h : c = .nacional ∨ c = .provincial) : SoportaCoeficienteYRecargo c = false := by
  rcases h with rfl | rfl <;> decide

/-- [TRLRHL 86] [TRLRHL 134.2] La base del recargo provincial es la cuota municipal sin el coeficiente
de situación: con el coeficiente neutro ambas coinciden, y el recargo nunca se gira sobre el coeficiente
de situación. -/
theorem la_base_del_recargo_provincial_no_lleva_el_coeficiente_de_situacion
    (cuotaDeTarifa : Centimos) (coeficienteDePonderacion : PuntosBasicos) :
    cuotaTributariaIAE cuotaDeTarifa coeficienteDePonderacion 10000 =
      baseDelRecargoProvincial cuotaDeTarifa coeficienteDePonderacion := by
  unfold cuotaTributariaIAE baseDelRecargoProvincial
  exact aplicarPuntosBasicos_cien _

/-- [TRLRHL 134.2] El recargo provincial se suma a la cuota municipal: con el tipo máximo del 40 % una
cuota de 1.000 euros se gira por 1.400. -/
theorem el_recargo_provincial_maximo_del_cuarenta_por_cien (cuotaMunicipal : Centimos)
    (h : cuotaMunicipal = euros 1000) :
    cuotaConRecargoProvincial cuotaMunicipal recargoProvincialMaximo = euros 1400 := by
  subst h
  decide

/-! ## Arts. 92-99: Impuesto sobre Vehículos de Tracción Mecánica -/

/-- [TRLRHL 95.1] Las clases de vehículo del cuadro de tarifas. -/
inductive ClaseVehiculo where
  /-- Turismo. -/
  | turismo
  /-- Autobús. -/
  | autobus
  /-- Camión. -/
  | camion
  /-- Tractor. -/
  | tractor
  /-- Remolque o semirremolque arrastrado por vehículo de tracción mecánica. -/
  | remolque
  /-- Ciclomotor. -/
  | ciclomotor
  /-- Motocicleta. -/
  | motocicleta
  deriving Repr, DecidableEq

/-- [TRLRHL 92.1] [TRLRHL 92.2] [TRLRHL 92.3] Datos del vehículo a efectos del impuesto. -/
structure Vehiculo where
  /-- Está matriculado en los registros públicos. -/
  matriculado : Bool := false
  /-- Ha causado baja en el registro público. -/
  bajaEnElRegistro : Bool := false
  /-- Tiene permisos temporales o matrícula turística. -/
  permisoTemporalOMatriculaTuristica : Bool := false
  /-- Ha sido dado de baja por antigüedad de su modelo. -/
  bajaPorAntiguedadDelModelo : Bool := false
  /-- Clase del vehículo. -/
  clase : ClaseVehiculo := .turismo
  /-- Carga útil en kilogramos (solo remolques y camiones). -/
  cargaUtilKg : Nat := 0
  deriving Repr, DecidableEq

/-- [TRLRHL 92.2] ¿Es el vehículo apto para circular? Lo es el matriculado que no ha causado baja y
también el provisto de permisos temporales y matrícula turística. -/
def AptoParaCircular (v : Vehiculo) : Prop :=
  v.permisoTemporalOMatriculaTuristica = true ∨ (v.matriculado = true ∧ v.bajaEnElRegistro = false)

instance (v : Vehiculo) : Decidable (AptoParaCircular v) := by
  unfold AptoParaCircular
  infer_instance

/-- [TRLRHL 92.3.a)] Los vehículos dados de baja por antigüedad del modelo que puedan autorizarse para
circular en exhibiciones, certámenes o carreras no están sujetos. -/
def NoSujetoPorExhibicion (v : Vehiculo) : Prop :=
  v.bajaEnElRegistro = true ∧ v.bajaPorAntiguedadDelModelo = true

instance (v : Vehiculo) : Decidable (NoSujetoPorExhibicion v) := by
  unfold NoSujetoPorExhibicion
  infer_instance

/-- [TRLRHL 92.3.b)] Los remolques y semirremolques arrastrados por vehículos de tracción mecánica cuya
carga útil no supere los 750 kilogramos no están sujetos. -/
def NoSujetoRemolqueLigero (clase : ClaseVehiculo) (cargaUtilKg : Nat) : Prop :=
  clase = .remolque ∧ cargaUtilKg ≤ 750

instance (clase : ClaseVehiculo) (cargaUtilKg : Nat) :
    Decidable (NoSujetoRemolqueLigero clase cargaUtilKg) := by
  unfold NoSujetoRemolqueLigero
  infer_instance

/-- [TRLRHL 92.1] [TRLRHL 92.3] ¿Está el vehículo sujeto al impuesto? Apto para circular y fuera de
las dos no sujeciones del apartado 3. -/
def SujetoIVTM (v : Vehiculo) : Prop :=
  AptoParaCircular v ∧ ¬ NoSujetoPorExhibicion v ∧ ¬ NoSujetoRemolqueLigero v.clase v.cargaUtilKg

instance (v : Vehiculo) : Decidable (SujetoIVTM v) := by
  unfold SujetoIVTM AptoParaCircular NoSujetoPorExhibicion NoSujetoRemolqueLigero
  infer_instance

/-- [TRLRHL 93.1] Las exenciones del IVTM. -/
inductive ExencionIVTM where
  /-- [TRLRHL 93.1.a)] Vehículos oficiales del Estado, comunidades autónomas y entidades locales
  adscritos a la defensa nacional o a la seguridad ciudadana. -/
  | oficialDeDefensaOSeguridad
  /-- [TRLRHL 93.1.b)] Vehículos de representaciones diplomáticas y consulares, con reciprocidad. -/
  | diplomatico
  /-- [TRLRHL 93.1.c)] Exención que se derive de tratados o convenios internacionales. -/
  | tratadoInternacional
  /-- [TRLRHL 93.1.d)] Ambulancias y demás vehículos destinados a la asistencia sanitaria o al traslado
  de heridos o enfermos. -/
  | ambulancia
  /-- [TRLRHL 93.1.e)] Vehículos para personas de movilidad reducida y los matriculados a nombre de
  personas con minusvalía para su uso exclusivo. -/
  | movilidadReducida
  /-- [TRLRHL 93.1.f)] Autobuses y demás vehículos de transporte público urbano con capacidad superior a
  nueve plazas, incluida la del conductor. -/
  | transportePublicoUrbano
  /-- [TRLRHL 93.1.g)] Tractores, remolques, semirremolques y maquinaria provistos de Cartilla de
  Inspección Agrícola. -/
  | agricola
  deriving Repr, DecidableEq

/-- [TRLRHL 93.2] ¿Es rogada la exención? Lo son la de movilidad reducida y la agrícola. -/
def ExencionRogadaIVTM : ExencionIVTM → Bool
  | .movilidadReducida | .agricola => true
  | .oficialDeDefensaOSeguridad | .diplomatico | .tratadoInternacional | .ambulancia
  | .transportePublicoUrbano => false

/-- [TRLRHL 93.1.e), párrafo final] Se consideran personas con minusvalía quienes tengan esa condición
legal en grado igual o superior al 33 %. -/
def GradoDeDiscapacidadSuficiente (grado : Option Nat) : Bool :=
  grado.any (fun g => 33 ≤ g)

/-- [TRLRHL 93.1] [TRLRHL 93.2] Datos del vehículo y de su titular a efectos de la exención. -/
structure DatosExencionIVTM where
  /-- Exención que se invoca, si alguna. -/
  exencion : Option ExencionIVTM := none
  /-- Plazas del vehículo, incluida la del conductor. -/
  plazas : Nat := 0
  /-- Grado de discapacidad reconocido al titular. -/
  gradoDeDiscapacidad : Option Nat := none
  /-- Vehículos del mismo titular que ya disfrutan de la exención por movilidad reducida. -/
  vehiculosYaExentosDelTitular : Nat := 0
  /-- El vehículo tiene Cartilla de Inspección Agrícola. -/
  cartillaDeInspeccionAgricola : Bool := false
  /-- El interesado ha instado la exención rogada. -/
  solicitada : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 93.1] [TRLRHL 93.2] ¿Está exento el vehículo? La exención por movilidad reducida exige un
grado del 33 % o superior y no alcanza a más de un vehículo por titular; la del transporte público
urbano, más de nueve plazas; la agrícola, la cartilla; y las rogadas, la solicitud. -/
def ExentoIVTM (d : DatosExencionIVTM) : Prop :=
  match d.exencion with
  | none => False
  | some e =>
      (ExencionRogadaIVTM e = false ∨ d.solicitada = true) ∧
        (e ≠ .movilidadReducida ∨
          (GradoDeDiscapacidadSuficiente d.gradoDeDiscapacidad = true ∧
            d.vehiculosYaExentosDelTitular = 0)) ∧
        (e ≠ .transportePublicoUrbano ∨ 9 < d.plazas) ∧
        (e ≠ .agricola ∨ d.cartillaDeInspeccionAgricola = true)

instance (d : DatosExencionIVTM) : Decidable (ExentoIVTM d) := by
  unfold ExentoIVTM
  split <;> infer_instance

/-- [TRLRHL 94] Es sujeto pasivo quien consta como titular en el permiso de circulación del vehículo. -/
def EsSujetoPasivoIVTM (constaEnElPermisoDeCirculacion : Bool) : Prop :=
  constaEnElPermisoDeCirculacion = true

instance (b : Bool) : Decidable (EsSujetoPasivoIVTM b) := by
  unfold EsSujetoPasivoIVTM
  infer_instance

/-- [TRLRHL 96.1] En la primera adquisición el período impositivo comienza el día en que se produce, y no el
1 de enero. -/
def ElPeriodoEmpiezaElDiaDeLaAdquisicion (primeraAdquisicion : Bool) : Prop :=
  primeraAdquisicion = true

instance (b : Bool) : Decidable (ElPeriodoEmpiezaElDiaDeLaAdquisicion b) := by
  unfold ElPeriodoEmpiezaElDiaDeLaAdquisicion
  infer_instance

/-- [TRLRHL 95.1] Tarifa del impuesto en céntimos. La magnitud es, según la clase: centésimas de caballo
fiscal en turismos y tractores, plazas en autobuses, kilogramos de carga útil en camiones y remolques y
centímetros cúbicos en motocicletas. -/
def tarifaIVTM : ClaseVehiculo → Nat → Centimos
  | .turismo, potenciaEnCentesimas =>
      if potenciaEnCentesimas < 800 then 1262
      else if potenciaEnCentesimas < 1200 then 3408
      else if potenciaEnCentesimas < 1600 then 7194
      else if potenciaEnCentesimas < 2000 then 8961
      else 11200
  | .autobus, plazas =>
      if plazas < 21 then 8330 else if plazas ≤ 50 then 11864 else 14830
  | .camion, cargaUtilKg =>
      if cargaUtilKg < 1000 then 4228
      else if cargaUtilKg < 3000 then 8330
      else if cargaUtilKg < 10000 then 11864
      else 14830
  | .tractor, potenciaEnCentesimas =>
      if potenciaEnCentesimas < 1600 then 1767
      else if potenciaEnCentesimas ≤ 2500 then 2777
      else 8330
  | .remolque, cargaUtilKg =>
      if cargaUtilKg < 1000 then 1767 else if cargaUtilKg < 3000 then 2777 else 8330
  | .ciclomotor, _ => 442
  | .motocicleta, cilindrada =>
      if cilindrada ≤ 125 then 442
      else if cilindrada ≤ 250 then 757
      else if cilindrada ≤ 500 then 1515
      else if cilindrada ≤ 1000 then 3029
      else 6058

/-- [TRLRHL 95.4] El coeficiente municipal que incrementa las cuotas no puede ser superior a 2. -/
def coeficienteIVTMMaximo : PuntosBasicos := 20000

/-- [TRLRHL 95.4] ¿Es admisible el coeficiente que aplica el ayuntamiento? -/
def CoeficienteIVTMValido (c : PuntosBasicos) : Prop := c ≤ coeficienteIVTMMaximo

instance (c : PuntosBasicos) : Decidable (CoeficienteIVTMValido c) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [TRLRHL 95.4] Cuota del impuesto con el coeficiente municipal aplicado sobre la tarifa. -/
def cuotaIVTMConCoeficiente (cuotaDeTarifa : Centimos) (coeficiente : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos cuotaDeTarifa coeficiente

/-- [TRLRHL 95.6] Las bonificaciones potestativas de la cuota del IVTM. -/
inductive BonificacionIVTM where
  /-- [TRLRHL 95.6.a)] Hasta el 75 % en función de la clase de carburante. -/
  | porClaseDeCarburante
  /-- [TRLRHL 95.6.b)] Hasta el 75 % en función de las características de los motores. -/
  | porCaracteristicasDelMotor
  /-- [TRLRHL 95.6.c)] Hasta el 100 % para los vehículos históricos o con veinticinco años de
  antigüedad. -/
  | vehiculoHistorico
  deriving Repr, DecidableEq

/-- [TRLRHL 95.6] Porcentaje máximo de cada bonificación del IVTM. -/
def maximoBonificacionIVTM : BonificacionIVTM → PuntosBasicos
  | .porClaseDeCarburante => 7500
  | .porCaracteristicasDelMotor => 7500
  | .vehiculoHistorico => 10000

/-- [TRLRHL 95.6] ¿Es admisible el porcentaje de esa bonificación del IVTM? -/
def BonificacionIVTMAdmisible (b : BonificacionIVTM) (p : PuntosBasicos) : Prop :=
  p ≤ maximoBonificacionIVTM b

instance (b : BonificacionIVTM) (p : PuntosBasicos) : Decidable (BonificacionIVTMAdmisible b p) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [TRLRHL 95.6.c)] Antigüedad mínima para considerar histórico un vehículo a efectos de la
bonificación: veinticinco años. -/
def antiguedadMinimaVehiculoHistorico : Nat := 25

/-- [TRLRHL 95.6.c)] ¿Es histórico el vehículo a efectos de la bonificación del art. 95.6.c)? -/
def EsVehiculoHistorico (aniosDeAntiguedad : Nat) : Prop :=
  antiguedadMinimaVehiculoHistorico ≤ aniosDeAntiguedad

instance (anios : Nat) : Decidable (EsVehiculoHistorico anios) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [TRLRHL 96.3] Trimestres naturales que se prorratean en la primera adquisición del vehículo. La
lectura adoptada cuenta el trimestre en que se adquiere. -/
def trimestresDeLaPrimeraAdquisicion (c : Criterios) (trimestre : Nat) : Nat :=
  if c.prorrateoIVTMIncluyeElTrimestreDeLaPrimeraAdquisicion then 5 - trimestre
  else 4 - trimestre

/-- [TRLRHL 96.3] Trimestres naturales que se prorratean en la baja definitiva del vehículo: se excluye
el trimestre en que se produce la baja. -/
def trimestresDeLaBajaDefinitiva (trimestre : Nat) : Nat := trimestre - 1

/-- [TRLRHL 96.3] Cuota prorrateada por trimestres naturales. -/
def cuotaProrrateadaIVTM (cuotaAnual : Centimos) (trimestres : Nat) : Centimos :=
  cuotaAnual * trimestres / 4

/-- [TRLRHL 90.4] [TRLRHL 98.1] [TRLRHL 103.4] [TRLRHL 110.4] ¿Puede exigirse el impuesto en régimen de
autoliquidación? Lo prevén el IAE, el IVTM, el ICIO y el IIVTNU; el IBI no. -/
def AdmiteAutoliquidacion : ImpuestoMunicipal → Bool
  | .ibi => false
  | .iae | .ivtm | .icio | .iivtnu => true

example : AptoParaCircular ⟨true, false, false, false, .turismo, 0⟩ := by decide
example : AptoParaCircular ⟨false, true, true, false, .turismo, 0⟩ := by decide
example : ¬ AptoParaCircular ⟨true, true, false, false, .turismo, 0⟩ := by decide
example : ¬ AptoParaCircular ⟨false, false, false, false, .turismo, 0⟩ := by decide
example : SujetoIVTM ⟨true, false, false, false, .turismo, 0⟩ := by decide
example : ¬ SujetoIVTM ⟨true, false, false, false, .remolque, 750⟩ := by decide
example : SujetoIVTM ⟨true, false, false, false, .remolque, 751⟩ := by decide
example : NoSujetoPorExhibicion ⟨true, true, false, true, .turismo, 0⟩ := by decide
example : ¬ NoSujetoPorExhibicion ⟨true, true, false, false, .turismo, 0⟩ := by decide
example : ExentoIVTM { exencion := some .ambulancia } := by decide
example : ExentoIVTM { exencion := some .movilidadReducida, gradoDeDiscapacidad := some 33, solicitada := true } := by decide
example : ¬ ExentoIVTM { exencion := some .movilidadReducida, gradoDeDiscapacidad := some 32, solicitada := true } := by decide
example : ¬ ExentoIVTM { exencion := some .movilidadReducida, gradoDeDiscapacidad := some 33, vehiculosYaExentosDelTitular := 1, solicitada := true } := by decide
example : ¬ ExentoIVTM { exencion := some .movilidadReducida, gradoDeDiscapacidad := some 33 } := by decide
example : ExentoIVTM { exencion := some .transportePublicoUrbano, plazas := 10 } := by decide
example : ¬ ExentoIVTM { exencion := some .transportePublicoUrbano, plazas := 9 } := by decide
example : ¬ ExentoIVTM { exencion := some .agricola } := by decide
example : ExentoIVTM { exencion := some .agricola, cartillaDeInspeccionAgricola := true, solicitada := true } := by decide
example : tarifaIVTM .turismo 799 = 1262 := by decide
example : tarifaIVTM .turismo 800 = 3408 := by decide
example : tarifaIVTM .turismo 1199 = 3408 := by decide
example : tarifaIVTM .turismo 1200 = 7194 := by decide
example : tarifaIVTM .turismo 1599 = 7194 := by decide
example : tarifaIVTM .turismo 1600 = 8961 := by decide
example : tarifaIVTM .turismo 1999 = 8961 := by decide
example : tarifaIVTM .turismo 2000 = 11200 := by decide
example : tarifaIVTM .autobus 20 = 8330 := by decide
example : tarifaIVTM .autobus 21 = 11864 := by decide
example : tarifaIVTM .autobus 51 = 14830 := by decide
example : tarifaIVTM .camion 999 = 4228 := by decide
example : tarifaIVTM .camion 1000 = 8330 := by decide
example : tarifaIVTM .camion 3000 = 11864 := by decide
example : tarifaIVTM .camion 10000 = 14830 := by decide
example : tarifaIVTM .tractor 1599 = 1767 := by decide
example : tarifaIVTM .tractor 1600 = 2777 := by decide
example : tarifaIVTM .tractor 2500 = 2777 := by decide
example : tarifaIVTM .tractor 2501 = 8330 := by decide
example : tarifaIVTM .remolque 999 = 1767 := by decide
example : tarifaIVTM .remolque 3000 = 8330 := by decide
example : tarifaIVTM .ciclomotor 0 = 442 := by decide
example : tarifaIVTM .motocicleta 125 = 442 := by decide
example : tarifaIVTM .motocicleta 126 = 757 := by decide
example : tarifaIVTM .motocicleta 1000 = 3029 := by decide
example : tarifaIVTM .motocicleta 1001 = 6058 := by decide
example : CoeficienteIVTMValido 20000 := by decide
example : CoeficienteIVTMValido 10000 := by decide
example : ¬ CoeficienteIVTMValido 20001 := by decide
example : cuotaIVTMConCoeficiente 1262 20000 = 2524 := by decide
example : BonificacionIVTMAdmisible .vehiculoHistorico 10000 := by decide
example : ¬ BonificacionIVTMAdmisible .vehiculoHistorico 10001 := by decide
example : BonificacionIVTMAdmisible .porClaseDeCarburante 7500 := by decide
example : ¬ BonificacionIVTMAdmisible .porClaseDeCarburante 7501 := by decide
example : EsVehiculoHistorico 25 := by decide
example : ¬ EsVehiculoHistorico 24 := by decide
example : trimestresDeLaPrimeraAdquisicion {} 2 = 3 := by decide
example : trimestresDeLaPrimeraAdquisicion { prorrateoIVTMIncluyeElTrimestreDeLaPrimeraAdquisicion := false } 2 = 2 := by decide
example : trimestresDeLaBajaDefinitiva 2 = 1 := by decide
example : cuotaProrrateadaIVTM (euros 100) 3 = euros 75 := by decide
example : EsSujetoPasivoIVTM true := by decide
example : ¬ EsSujetoPasivoIVTM false := by decide
example : ElPeriodoEmpiezaElDiaDeLaAdquisicion true := by decide
example : AdmiteAutoliquidacion .ibi = false := by decide
example : AdmiteAutoliquidacion .iivtnu = true := by decide

/-- [TRLRHL 92.3.b)] Un remolque de 750 kilogramos de carga útil no está sujeto, pero uno de 751 sí. -/
theorem el_remolque_de_mas_de_setecientos_cincuenta_kilos_esta_sujeto
    (v : Vehiculo) (h : 750 < v.cargaUtilKg) :
    ¬ NoSujetoRemolqueLigero v.clase v.cargaUtilKg := by
  unfold NoSujetoRemolqueLigero
  simp [Nat.not_le.mpr h]

/-- [TRLRHL 92.2] Un vehículo que ha causado baja en el registro y no tiene permiso temporal no es apto
para circular y por tanto no está sujeto. -/
theorem el_vehiculo_dado_de_baja_no_es_apto (v : Vehiculo) (h : v.bajaEnElRegistro = true)
    (h2 : v.permisoTemporalOMatriculaTuristica = false) : ¬ AptoParaCircular v := by
  unfold AptoParaCircular
  simp [h, h2]

/-- [TRLRHL 93.1.e)] La exención por movilidad reducida exige un grado de discapacidad del 33 % o
superior: con el 32 % no hay exención aunque se solicite. -/
theorem la_exencion_por_discapacidad_exige_el_treinta_y_tres (d : DatosExencionIVTM)
    (he : d.exencion = some .movilidadReducida) (hg : d.gradoDeDiscapacidad = some 32) :
    ¬ ExentoIVTM d := by
  unfold ExentoIVTM GradoDeDiscapacidadSuficiente
  rw [he]
  simp [hg]

/-- [TRLRHL 93.1.e), párrafo segundo] La exención por movilidad reducida no alcanza a más de un vehículo
del mismo titular simultáneamente. -/
theorem la_exencion_por_movilidad_reducida_es_de_un_solo_vehiculo (d : DatosExencionIVTM)
    (he : d.exencion = some .movilidadReducida) (h : 0 < d.vehiculosYaExentosDelTitular) :
    ¬ ExentoIVTM d := by
  unfold ExentoIVTM
  rw [he]
  simp [Nat.ne_of_gt h]

/-- [TRLRHL 93.1.f)] El transporte público urbano solo está exento si el vehículo tiene más de nueve
plazas, incluida la del conductor. -/
theorem el_transporte_publico_exige_mas_de_nueve_plazas (d : DatosExencionIVTM)
    (he : d.exencion = some .transportePublicoUrbano) (h : d.plazas ≤ 9) : ¬ ExentoIVTM d := by
  unfold ExentoIVTM
  rw [he]
  simp [Nat.not_lt.mpr h]

/-- [TRLRHL 93.2] La exención por movilidad reducida es rogada: sin solicitud no se aplica. -/
theorem la_exencion_por_movilidad_reducida_es_rogada (d : DatosExencionIVTM)
    (he : d.exencion = some .movilidadReducida) (hg : d.gradoDeDiscapacidad = some 33)
    (hs : d.solicitada = false) : ¬ ExentoIVTM d := by
  unfold ExentoIVTM ExencionRogadaIVTM
  rw [he]
  simp [hg, hs]

/-- [TRLRHL 95.4] El coeficiente máximo del 2 duplica la tarifa y nunca la reduce: aplicarlo a la cuota
de un turismo de menos de ocho caballos fiscales da 25,24 euros. -/
theorem el_coeficiente_maximo_duplica_la_tarifa :
    cuotaIVTMConCoeficiente (tarifaIVTM .turismo 799) coeficienteIVTMMaximo = 2524 := by decide

/-- [TRLRHL 95.4] Un coeficiente superior a 2 no es admisible. -/
theorem el_coeficiente_del_ivtm_no_pasa_de_dos (c : PuntosBasicos) (h : 20000 < c) :
    ¬ CoeficienteIVTMValido c := by
  unfold CoeficienteIVTMValido coeficienteIVTMMaximo
  simp [Nat.not_le.mpr h]

/-- [TRLRHL 95.6.c)] La bonificación del vehículo histórico puede anular la cuota: con el 100 % la cuota
bonificada es cero. -/
theorem la_bonificacion_del_vehiculo_historico_puede_anular_la_cuota (cuota : Centimos) :
    cuota - aplicarPuntosBasicos cuota (maximoBonificacionIVTM .vehiculoHistorico) = 0 := by
  unfold maximoBonificacionIVTM
  rw [aplicarPuntosBasicos_cien]
  exact Nat.sub_self cuota

/-- [TRLRHL 96.3] En la lectura adoptada, la primera adquisición en el segundo trimestre prorratea tres
trimestres; en la otra, dos: la diferencia es la mitad de la cuota anual. -/
theorem el_prorrateo_de_la_primera_adquisicion_depende_de_la_lectura (trimestre : Nat)
    (h : trimestre = 2) :
    trimestresDeLaPrimeraAdquisicion {} trimestre = 3 ∧
      trimestresDeLaPrimeraAdquisicion
        { prorrateoIVTMIncluyeElTrimestreDeLaPrimeraAdquisicion := false } trimestre = 2 := by
  subst h
  refine ⟨by decide, by decide⟩

/-- [TRLRHL 96.3] La baja definitiva en el primer trimestre no prorratea ningún trimestre: el del cese
queda excluido. -/
theorem la_baja_en_el_primer_trimestre_no_prorratea (trimestre : Nat) (h : trimestre = 1) :
    trimestresDeLaBajaDefinitiva trimestre = 0 := by
  subst h
  decide

/-- [TRLRHL 96.3] La cuota prorrateada del IVTM no supera la cuota anual. -/
theorem la_cuota_prorrateada_del_ivtm_no_supera_la_anual (cuotaAnual : Centimos) (trimestres : Nat)
    (h : trimestres ≤ 4) : cuotaProrrateadaIVTM cuotaAnual trimestres ≤ cuotaAnual := by
  unfold cuotaProrrateadaIVTM
  have hmul : cuotaAnual * trimestres ≤ cuotaAnual * 4 := Nat.mul_le_mul_left cuotaAnual h
  have hdiv : cuotaAnual * trimestres / 4 ≤ cuotaAnual * 4 / 4 := Nat.div_le_div_right hmul
  have h4 : cuotaAnual * 4 / 4 = cuotaAnual := by
    rw [Nat.mul_comm cuotaAnual 4]
    exact Nat.mul_div_cancel_left cuotaAnual (by decide : 0 < 4)
  rwa [h4] at hdiv

/-! ## Arts. 100-103: Impuesto sobre Construcciones, Instalaciones y Obras -/

/-- [TRLRHL 100.1] Está sujeto el hecho consistente en realizar cualquier construcción, instalación u obra
dentro del término municipal para la que se exija licencia de obras o urbanística, se haya obtenido o no,
o declaración responsable o comunicación previa, siempre que la expedición o el control correspondan al
ayuntamiento. -/
structure Obra where
  /-- La obra exige licencia de obras o urbanística, declaración responsable o comunicación previa. -/
  exigeLicenciaODeclaracionResponsable : Bool := false
  /-- La licencia se ha obtenido. -/
  licenciaObtenida : Bool := false
  /-- La expedición de la licencia o la actividad de control corresponde al ayuntamiento. -/
  competenciaMunicipal : Bool := false
  /-- Es dueño el Estado, una comunidad autónoma o una entidad local. -/
  titularidadPublica : Bool := false
  /-- Está directamente destinada a las infraestructuras del apartado 2. -/
  destinadaAInfraestructuraPublica : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 100.1] ¿Está sujeta la obra al ICIO? La falta de licencia no excluye la sujeción. -/
def SujetaICIO (o : Obra) : Prop :=
  o.exigeLicenciaODeclaracionResponsable = true ∧ o.competenciaMunicipal = true

instance (o : Obra) : Decidable (SujetaICIO o) := by
  unfold SujetaICIO
  infer_instance

/-- [TRLRHL 100.2] Los destinos de las obras públicas cuya realización está exenta. -/
inductive DestinoObraPublica where
  /-- Carreteras. -/
  | carreteras
  /-- Ferrocarriles. -/
  | ferrocarriles
  /-- Puertos. -/
  | puertos
  /-- Aeropuertos. -/
  | aeropuertos
  /-- Obras hidráulicas. -/
  | obrasHidraulicas
  /-- Saneamiento de poblaciones y de sus aguas residuales. -/
  | saneamientoDePoblaciones
  deriving Repr, DecidableEq

/-- [TRLRHL 100.2] ¿Está exenta la obra? Hace falta que esté sujeta, que su dueño sea el Estado, una
comunidad autónoma o una entidad local y que se destine directamente a una de las infraestructuras
enumeradas, aunque su gestión la lleve un organismo autónomo y tanto si es inversión nueva como
conservación. -/
def ExentaICIO (o : Obra) : Prop :=
  SujetaICIO o ∧ o.titularidadPublica = true ∧ o.destinadaAInfraestructuraPublica = true

instance (o : Obra) : Decidable (ExentaICIO o) := by
  unfold ExentaICIO SujetaICIO
  infer_instance

/-- [TRLRHL 101.1] ¿Es contribuyente? El dueño de la construcción, instalación u obra —quien soporta los
gastos o el coste—, sea o no propietario del inmueble. -/
def EsContribuyenteICIO (soportaElCoste : Bool) : Prop := soportaElCoste = true

instance (s : Bool) : Decidable (EsContribuyenteICIO s) := by
  unfold EsContribuyenteICIO
  infer_instance

/-- [TRLRHL 101.2] Son sustitutos del contribuyente quienes solicitan las licencias o presentan las
declaraciones responsables o comunicaciones previas, o quienes realizan las obras, cuando la obra no la
realiza el contribuyente. -/
def EsSustitutoICIO (obraLaRealizaElContribuyente : Bool)
    (solicitaLaLicenciaORealizaLaObra : Bool) : Prop :=
  obraLaRealizaElContribuyente = false ∧ solicitaLaLicenciaORealizaLaObra = true

instance (a b : Bool) : Decidable (EsSustitutoICIO a b) := by
  unfold EsSustitutoICIO
  infer_instance

/-- [TRLRHL 102.1] Los conceptos que pueden figurar en el coste de una obra. -/
inductive ConceptoCosteICIO where
  /-- Coste de ejecución material. -/
  | ejecucionMaterial
  /-- Impuesto sobre el Valor Añadido y demás impuestos análogos de regímenes especiales. -/
  | iva
  /-- Tasas, precios públicos y demás prestaciones patrimoniales de carácter público local. -/
  | tasasYPrestacionesPublicas
  /-- Honorarios de profesionales. -/
  | honorariosDeProfesionales
  /-- Beneficio empresarial del contratista. -/
  | beneficioEmpresarialDelContratista
  deriving Repr, DecidableEq

/-- [TRLRHL 102.1] ¿Integra el concepto la base imponible? Solo el coste de ejecución material: ni el IVA,
ni las tasas, ni los honorarios, ni el beneficio industrial forman parte de ella. -/
def IntegraLaBaseICIO : ConceptoCosteICIO → Prop
  | .ejecucionMaterial => True
  | .iva | .tasasYPrestacionesPublicas | .honorariosDeProfesionales
  | .beneficioEmpresarialDelContratista => False

instance : DecidablePred IntegraLaBaseICIO := fun c => by
  cases c <;> simp only [IntegraLaBaseICIO] <;> infer_instance

/-- [TRLRHL 102.1] Los conceptos que integran el coste de una obra. -/
structure CosteObra where
  /-- Coste de ejecución material. -/
  ejecucionMaterial : Centimos := 0
  /-- Cuota del IVA. -/
  iva : Centimos := 0
  /-- Tasas y prestaciones patrimoniales públicas locales relacionadas con la obra. -/
  tasasYPrestacionesPublicas : Centimos := 0
  /-- Honorarios de profesionales. -/
  honorariosDeProfesionales : Centimos := 0
  /-- Beneficio empresarial del contratista. -/
  beneficioEmpresarialDelContratista : Centimos := 0
  deriving Repr, DecidableEq

/-- [TRLRHL 102.1] La base imponible es el coste real y efectivo de la obra, entendido como su coste de
ejecución material. -/
def baseImponibleICIO (c : CosteObra) : Centimos := c.ejecucionMaterial

/-- [TRLRHL 102.1] La suma de los conceptos que la ley excluye de la base imponible: el IVA, las tasas y
prestaciones patrimoniales públicas locales, los honorarios de profesionales y el beneficio empresarial
del contratista. -/
def sumaCostesExcluidosDeLaBase (c : CosteObra) : Centimos :=
  c.iva + c.tasasYPrestacionesPublicas + c.honorariosDeProfesionales +
    c.beneficioEmpresarialDelContratista

/-- [TRLRHL 102.1] El coste total de la obra: el coste de ejecución material más los conceptos excluidos
de la base. -/
def costeTotalDeLaObra (c : CosteObra) : Centimos :=
  c.ejecucionMaterial + sumaCostesExcluidosDeLaBase c

/-- [TRLRHL 102.3] El tipo de gravamen no puede exceder del cuatro por cien. -/
def tipoMaximoICIO : PuntosBasicos := 400

/-- [TRLRHL 102.3] ¿Es admisible el tipo que fija el ayuntamiento? -/
def TipoICIOValido (tipo : PuntosBasicos) : Prop := tipo ≤ tipoMaximoICIO

instance (tipo : PuntosBasicos) : Decidable (TipoICIOValido tipo) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [TRLRHL 102.2] La cuota del ICIO es el resultado de aplicar a la base imponible el tipo de
gravamen. -/
def cuotaICIO (base : Centimos) (tipo : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos base tipo

/-- [TRLRHL 103.2] Las bonificaciones potestativas de la cuota del ICIO. -/
inductive BonificacionICIO where
  /-- [TRLRHL 103.2.a)] Hasta el 95 % por obras declaradas de especial interés o utilidad municipal. -/
  | especialInteresOUtilidadMunicipal
  /-- [TRLRHL 103.2.b)] Hasta el 95 % por sistemas de aprovechamiento térmico o eléctrico de la energía
  solar o de la energía ambiente. -/
  | energiaSolar
  /-- [TRLRHL 103.2.c)] Hasta el 50 % por obras vinculadas a planes de fomento de inversiones privadas en
  infraestructuras. -/
  | planesDeFomentoDeInfraestructuras
  /-- [TRLRHL 103.2.d)] Hasta el 50 % por obras referentes a viviendas de protección oficial. -/
  | viviendaDeProteccionOficial
  /-- [TRLRHL 103.2.e)] Hasta el 90 % por obras que favorezcan las condiciones de acceso y habitabilidad
  de las personas con discapacidad. -/
  | accesibilidadDePersonasConDiscapacidad
  /-- [TRLRHL 103.2.f)] Hasta el 90 % por las obras necesarias para instalar puntos de recarga de
  vehículos eléctricos. -/
  | puntosDeRecargaDeVehiculosElectricos
  deriving Repr, DecidableEq

/-- [TRLRHL 103.2] Porcentaje máximo de cada bonificación del ICIO. -/
def maximoBonificacionICIO : BonificacionICIO → PuntosBasicos
  | .especialInteresOUtilidadMunicipal => 9500
  | .energiaSolar => 9500
  | .planesDeFomentoDeInfraestructuras => 5000
  | .viviendaDeProteccionOficial => 5000
  | .accesibilidadDePersonasConDiscapacidad => 9000
  | .puntosDeRecargaDeVehiculosElectricos => 9000

/-- [TRLRHL 103.2] ¿Es admisible el porcentaje de esa bonificación del ICIO? -/
def BonificacionICIOAdmisible (b : BonificacionICIO) (p : PuntosBasicos) : Prop :=
  p ≤ maximoBonificacionICIO b

instance (b : BonificacionICIO) (p : PuntosBasicos) : Decidable (BonificacionICIOAdmisible b p) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [TRLRHL 103.2] Una bonificación aplicada sobre la cuota: la minora en su porcentaje. -/
def aplicarBonificacionICIO (cuota : Centimos) (p : PuntosBasicos) : Centimos :=
  restarTruncado cuota (aplicarPuntosBasicos cuota p)

/-- [TRLRHL 103.2] Aplicación sucesiva de las bonificaciones: cada una opera sobre la cuota resultante de
la anterior, en el orden que fija el apartado 2. -/
def cuotaTrasLasBonificaciones (cuota : Centimos) (bonificaciones : List PuntosBasicos) : Centimos :=
  bonificaciones.foldl aplicarBonificacionICIO cuota

/-- [TRLRHL 103.1] Resultado de la liquidación definitiva: si el coste real supera la base provisional se
exige la diferencia; si es inferior, se reintegra. -/
inductive ResultadoLiquidacionDefinitiva where
  /-- Se exige al sujeto pasivo la diferencia. -/
  | seExige
  /-- Se reintegra al sujeto pasivo la diferencia. -/
  | seReintegra
  /-- No hay diferencia que girar. -/
  | sinDiferencia
  deriving Repr, DecidableEq

/-- [TRLRHL 103.1] Resultado de comparar la base de la liquidación provisional con la definitiva. -/
def resultadoDeLaLiquidacion (baseProvisional baseDefinitiva : Centimos) :
    ResultadoLiquidacionDefinitiva :=
  if baseProvisional < baseDefinitiva then .seExige
  else if baseDefinitiva < baseProvisional then .seReintegra
  else .sinDiferencia

example : SujetaICIO ⟨true, false, true, false, false⟩ := by decide
example : ¬ SujetaICIO ⟨true, true, false, false, false⟩ := by decide
example : ¬ SujetaICIO ⟨false, true, true, false, false⟩ := by decide
example : ExentaICIO ⟨true, false, true, true, true⟩ := by decide
example : ¬ ExentaICIO ⟨true, true, true, true, false⟩ := by decide
example : ¬ ExentaICIO ⟨true, true, true, false, true⟩ := by decide
example : EsContribuyenteICIO true := by decide
example : ¬ EsContribuyenteICIO false := by decide
example : EsSustitutoICIO false true := by decide
example : ¬ EsSustitutoICIO true true := by decide
example : IntegraLaBaseICIO .ejecucionMaterial := by decide
example : ¬ IntegraLaBaseICIO .iva := by decide
example : ¬ IntegraLaBaseICIO .honorariosDeProfesionales := by decide
example : ¬ IntegraLaBaseICIO .beneficioEmpresarialDelContratista := by decide
example : baseImponibleICIO ⟨euros 10000, euros 2100, euros 300, euros 800, euros 1200⟩ = euros 10000 := by decide
example : costeTotalDeLaObra ⟨euros 10000, euros 2100, euros 300, euros 800, euros 1200⟩ = euros 14400 := by decide
example : TipoICIOValido 400 := by decide
example : TipoICIOValido 0 := by decide
example : ¬ TipoICIOValido 401 := by decide
example : cuotaICIO (euros 10000) 400 = euros 400 := by decide
example : BonificacionICIOAdmisible .especialInteresOUtilidadMunicipal 9500 := by decide
example : ¬ BonificacionICIOAdmisible .especialInteresOUtilidadMunicipal 9501 := by decide
example : BonificacionICIOAdmisible .accesibilidadDePersonasConDiscapacidad 9000 := by decide
example : ¬ BonificacionICIOAdmisible .accesibilidadDePersonasConDiscapacidad 9001 := by decide
example : BonificacionICIOAdmisible .viviendaDeProteccionOficial 5000 := by decide
example : ¬ BonificacionICIOAdmisible .viviendaDeProteccionOficial 5001 := by decide
example : cuotaTrasLasBonificaciones (euros 10000) [9500] = euros 500 := by decide
example : cuotaTrasLasBonificaciones (euros 10000) [9500, 9500] = euros 25 := by decide
example : cuotaTrasLasBonificaciones (euros 10000) [] = euros 10000 := by decide
example : resultadoDeLaLiquidacion (euros 10000) (euros 12000) = .seExige := by decide
example : resultadoDeLaLiquidacion (euros 10000) (euros 9000) = .seReintegra := by decide
example : resultadoDeLaLiquidacion (euros 10000) (euros 10000) = .sinDiferencia := by decide

/-- [TRLRHL 100.1] La falta de licencia no excluye la sujeción: la obra sujeta lo está aunque no se haya
obtenido la licencia. -/
theorem la_sujecion_no_depende_de_haber_obtenido_la_licencia (o : Obra)
    (he : o.exigeLicenciaODeclaracionResponsable = true) (hc : o.competenciaMunicipal = true) :
    SujetaICIO o := by
  unfold SujetaICIO
  simp [he, hc]

/-- [TRLRHL 100.2] La exención de las obras públicas exige el destino a las infraestructuras enumeradas:
una obra pública no destinada a ellas está sujeta. -/
theorem la_obra_publica_no_destinada_a_infraestructura_esta_sujeta (o : Obra)
    (h : o.destinadaAInfraestructuraPublica = false) : ¬ ExentaICIO o := by
  unfold ExentaICIO
  simp [h]

/-- [TRLRHL 101.2] El sustituto solo lo es si la obra no la realiza el contribuyente. -/
theorem el_sustituto_exige_que_la_obra_no_la_realice_el_contribuyente
    (obraLaRealizaElContribuyente solicitaLaLicenciaORealizaLaObra : Bool)
    (h : obraLaRealizaElContribuyente = true) :
    ¬ EsSustitutoICIO obraLaRealizaElContribuyente solicitaLaLicenciaORealizaLaObra := by
  unfold EsSustitutoICIO
  simp [h]

/-- [TRLRHL 102.1] La base imponible no incluye el IVA: con una cuota de IVA positiva, el coste total de
la obra supera siempre la base. -/
theorem el_iva_queda_fuera_de_la_base (c : CosteObra) (h : 0 < c.iva) :
    baseImponibleICIO c < costeTotalDeLaObra c := by
  have hpos : 0 < sumaCostesExcluidosDeLaBase c := by
    unfold sumaCostesExcluidosDeLaBase
    have h1 : c.iva ≤ c.iva + c.tasasYPrestacionesPublicas :=
      Nat.le_add_right c.iva c.tasasYPrestacionesPublicas
    have h2 : c.iva + c.tasasYPrestacionesPublicas ≤
        c.iva + c.tasasYPrestacionesPublicas + c.honorariosDeProfesionales :=
      Nat.le_add_right (c.iva + c.tasasYPrestacionesPublicas) c.honorariosDeProfesionales
    have h3 : c.iva + c.tasasYPrestacionesPublicas + c.honorariosDeProfesionales ≤
        c.iva + c.tasasYPrestacionesPublicas + c.honorariosDeProfesionales +
          c.beneficioEmpresarialDelContratista :=
      Nat.le_add_right (c.iva + c.tasasYPrestacionesPublicas + c.honorariosDeProfesionales)
        c.beneficioEmpresarialDelContratista
    exact Nat.lt_of_lt_of_le h (Nat.le_trans h1 (Nat.le_trans h2 h3))
  unfold baseImponibleICIO costeTotalDeLaObra
  exact Nat.lt_add_of_pos_right hpos

/-- [TRLRHL 102.1] Los honorarios de profesionales tampoco integran la base: una obra con honorarios y sin
IVA sigue teniendo una base menor que su coste total. -/
theorem los_honorarios_quedan_fuera_de_la_base (c : CosteObra) (h : 0 < c.honorariosDeProfesionales) :
    baseImponibleICIO c < costeTotalDeLaObra c := by
  have hpos : 0 < sumaCostesExcluidosDeLaBase c := by
    unfold sumaCostesExcluidosDeLaBase
    have h1 : c.honorariosDeProfesionales ≤ c.iva + c.tasasYPrestacionesPublicas +
        c.honorariosDeProfesionales :=
      Nat.le_add_left c.honorariosDeProfesionales (c.iva + c.tasasYPrestacionesPublicas)
    have h2 : c.iva + c.tasasYPrestacionesPublicas + c.honorariosDeProfesionales ≤
        c.iva + c.tasasYPrestacionesPublicas + c.honorariosDeProfesionales +
          c.beneficioEmpresarialDelContratista :=
      Nat.le_add_right (c.iva + c.tasasYPrestacionesPublicas + c.honorariosDeProfesionales)
        c.beneficioEmpresarialDelContratista
    exact Nat.lt_of_lt_of_le h (Nat.le_trans h1 h2)
  unfold baseImponibleICIO costeTotalDeLaObra
  exact Nat.lt_add_of_pos_right hpos

/-- [TRLRHL 102.2] [TRLRHL 102.3] El tipo máximo del 4 % sobre una base de 10.000 euros da una cuota de
400 euros. -/
theorem el_tipo_maximo_del_cuatro_por_cien (base : Centimos) (h : base = euros 10000) :
    cuotaICIO base tipoMaximoICIO = euros 400 := by
  subst h
  decide

/-- [TRLRHL 102.3] Un tipo superior al 4 % no es admisible. -/
theorem el_tipo_del_icio_no_pasa_del_cuatro_por_cien (tipo : PuntosBasicos) (h : 400 < tipo) :
    ¬ TipoICIOValido tipo := by
  unfold TipoICIOValido tipoMaximoICIO
  simp [Nat.not_le.mpr h]

/-- [TRLRHL 103.2.b)] La bonificación por energía solar se aplica sobre la cuota resultante de la del
interés municipal: dos bonificaciones del 95 % dejan la cuota en el 0,25 %. -/
theorem dos_bonificaciones_del_noventa_y_cinco_dejan_el_cero_coma_veinticinco (c : Centimos)
    (h : c = euros 10000) : cuotaTrasLasBonificaciones c [9500, 9500] = euros 25 := by
  subst h
  decide

/-- [TRLRHL 103.2] Una bonificación del 100 % anula la cuota del ICIO. -/
theorem una_bonificacion_del_cien_por_cien_anula_la_cuota_del_icio (cuota : Centimos) :
    cuotaTrasLasBonificaciones cuota [10000] = 0 := by
  unfold cuotaTrasLasBonificaciones aplicarBonificacionICIO
  simp only [List.foldl_cons, List.foldl_nil]
  rw [aplicarPuntosBasicos_cien]
  exact Nat.sub_self cuota

/-- [TRLRHL 103.1] Si el coste real supera la base provisional, la liquidación definitiva exige la
diferencia. -/
theorem la_liquidacion_definitiva_exige_la_diferencia (baseProvisional baseDefinitiva : Centimos)
    (h : baseProvisional < baseDefinitiva) :
    resultadoDeLaLiquidacion baseProvisional baseDefinitiva = .seExige := by
  unfold resultadoDeLaLiquidacion
  rw [ite_eq_left (by simp [h])]

/-- [TRLRHL 103.1] Si el coste real es inferior a la base provisional, la liquidación definitiva reintegra
la diferencia. -/
theorem la_liquidacion_definitiva_reintegra_si_el_coste_baja (baseProvisional baseDefinitiva : Centimos)
    (h : baseDefinitiva < baseProvisional) :
    resultadoDeLaLiquidacion baseProvisional baseDefinitiva = .seReintegra := by
  unfold resultadoDeLaLiquidacion
  rw [ite_eq_right (by simp [Nat.not_lt.mpr (Nat.le_of_lt h)]),
    ite_eq_left (by simp [h])]

/-! ## Arts. 104-110: Impuesto sobre el Incremento de Valor de los Terrenos de Naturaleza Urbana -/

/-- [TRLRHL 104.1] [TRLRHL 104.2] El hecho imponible: el incremento de valor de los terrenos de naturaleza
urbana puesto de manifiesto por la transmisión de su propiedad por cualquier título o por la constitución o
transmisión de un derecho real de goce limitativo del dominio. -/
def HechoImponibleIIVTNU (incrementoPuestoDeManifiesto : Bool) (terrenoUrbano : Bool) : Prop :=
  incrementoPuestoDeManifiesto = true ∧ terrenoUrbano = true

instance (a b : Bool) : Decidable (HechoImponibleIIVTNU a b) := by
  unfold HechoImponibleIIVTNU
  infer_instance

/-- [TRLRHL 105.1] Los incrementos de valor exentos por el acto que los pone de manifiesto. -/
inductive ExencionIIVTNU where
  /-- [TRLRHL 105.1.a)] Constitución y transmisión de derechos de servidumbre. -/
  | constitucionYTransmisionDeServidumbres
  /-- [TRLRHL 105.1.b)] Transmisiones de bienes en conjuntos histórico-artísticos o declarados de interés
  cultural, cuando el titular acredite obras de conservación, mejora o rehabilitación a su cargo. -/
  | conjuntosHistoricosConObrasDeConservacion
  /-- [TRLRHL 105.1.c)] Dación en pago de la vivienda habitual del deudor hipotecario o garante y
  transmisiones en ejecuciones hipotecarias. -/
  | dacionEnPagoDeLaViviendaHabitual
  deriving Repr, DecidableEq

/-- [TRLRHL 105.2] Los sujetos cuya obligación de satisfacer el impuesto está exenta. -/
inductive SujetoExentoIIVTNU where
  /-- [TRLRHL 105.2.a)] El Estado, las comunidades autónomas y las entidades locales a las que pertenezca el
  municipio, y sus organismos autónomos y entidades públicas análogas. -/
  | estadoOComunidadAutonomaOEntidadLocal
  /-- [TRLRHL 105.2.b)] El municipio de la imposición y las entidades locales en las que se integre. -/
  | municipioDeLaImposicion
  /-- [TRLRHL 105.2.c)] Las instituciones calificadas de benéficas o benéfico-docentes. -/
  | institucionesBeneficasOBeneficoDocentes
  /-- [TRLRHL 105.2.d)] Las entidades gestoras de la Seguridad Social y las mutualidades de previsión
  social. -/
  | entidadGestoraDeLaSeguridadSocialOMutualidad
  /-- [TRLRHL 105.2.e)] Los titulares de concesiones administrativas revertibles respecto de los terrenos
  afectos a éstas. -/
  | titularDeConcesionAdministrativaRevertible
  /-- [TRLRHL 105.2.f)] La Cruz Roja Española. -/
  | cruzRoja
  /-- [TRLRHL 105.2.g)] Las personas o entidades a cuyo favor se haya reconocido la exención en tratados o
  convenios internacionales. -/
  | sujetoDeTratadoOConvenioInternacional
  deriving Repr, DecidableEq

/-- [TRLRHL 105.1] [TRLRHL 105.2] ¿Está exenta la operación? Basta con que concurra una exención por el acto
o una exención por el sujeto. -/
def ExentoIIVTNU (acto : Option ExencionIIVTNU) (sujeto : Option SujetoExentoIIVTNU) : Prop :=
  acto.isSome = true ∨ sujeto.isSome = true

instance (a : Option ExencionIIVTNU) (b : Option SujetoExentoIIVTNU) : Decidable (ExentoIIVTNU a b) := by
  unfold ExentoIIVTNU
  infer_instance

/-- [TRLRHL 106.1] El título de la transmisión: onerosa o lucrativa. -/
inductive TituloTransmision where
  /-- Transmisión a título oneroso. -/
  | onerosa
  /-- Transmisión a título lucrativo. -/
  | lucrativa
  deriving Repr, DecidableEq

/-- [TRLRHL 106.1] El papel del sujeto en la transmisión. -/
inductive RolIIVTNU where
  /-- Quien adquiere el terreno o a cuyo favor se constituye o transmite el derecho. -/
  | adquirente
  /-- Quien transmite el terreno o constituye o transmite el derecho. -/
  | transmitente
  deriving Repr, DecidableEq

/-- [TRLRHL 106.1] Es contribuyente el adquirente en las transmisiones lucrativas y el transmitente en
las onerosas. -/
def contribuyenteIIVTNU : TituloTransmision → RolIIVTNU
  | .lucrativa => .adquirente
  | .onerosa => .transmitente

/-- [TRLRHL 106.2] ¿Es sustituto el adquirente? Solo cuando el contribuyente —el transmitente— es una
persona física no residente en España. -/
def EsSustitutoElAdquirente (titulo : TituloTransmision) (transmitentePersonaFisicaNoResidente : Bool) :
    Prop :=
  titulo = .onerosa ∧ transmitentePersonaFisicaNoResidente = true

instance (t : TituloTransmision) (b : Bool) : Decidable (EsSustitutoElAdquirente t b) := by
  unfold EsSustitutoElAdquirente
  infer_instance

/-- [TRLRHL 104.2] ¿Está sujeto el incremento por la naturaleza del terreno? Los rústicos, no; los urbanos
y los integrados en bienes de características especiales, sí, con independencia de que figuren así en el
Catastro. -/
def SujetoPorLaNaturalezaDelTerreno : ClaseInmueble → Prop
  | .rustico => False
  | .urbano | .caracteristicasEspeciales => True

instance : DecidablePred SujetoPorLaNaturalezaDelTerreno := fun c => by
  cases c <;> simp only [SujetoPorLaNaturalezaDelTerreno] <;> infer_instance

/-- [TRLRHL 104.3] [TRLRHL 104.4] Los supuestos de no sujeción por el título de la operación. -/
inductive NoSujecionIIVTNU where
  /-- [TRLRHL 104.3, párrafo 1.º] Aportaciones de bienes y derechos de los cónyuges a la sociedad
  conyugal. -/
  | aportacionALaSociedadConyugal
  /-- [TRLRHL 104.3, párrafo 1.º] Adjudicaciones a favor de los cónyuges en pago de sus aportaciones. -/
  | adjudicacionEnPagoDeAportaciones
  /-- [TRLRHL 104.3, párrafo 1.º] Transmisiones a los cónyuges en pago de sus haberes comunes. -/
  | transmisionAlConyugeEnPagoDeHaberesComunes
  /-- [TRLRHL 104.3, párrafo 2.º] Transmisiones entre cónyuges por sentencia de nulidad, separación o
  divorcio. -/
  | transmisionEntreConyugesPorSentencia
  /-- [TRLRHL 104.3, párrafo 2.º] Transmisiones a favor de los hijos por sentencia de nulidad, separación o
  divorcio. -/
  | transmisionALosHijosPorSentencia
  /-- [TRLRHL 104.3, párrafo 2.º] Transmisiones lucrativas a favor de hijas, hijos, menores o personas con
  discapacidad sujetas a patria potestad, tutela o medidas de apoyo, cuando traigan causa del fallecimiento
  de la mujer por violencia contra la mujer. -/
  | transmisionLucrativaPorViolenciaContraLaMujer
  /-- [TRLRHL 104.4] Aportaciones o transmisiones a la Sociedad de Gestión de Activos Procedentes de la
  Reestructuración Bancaria. -/
  | aportacionOSAREB
  /-- [TRLRHL 104.4] Aportaciones o transmisiones realizadas por la SAREB a sus entidades participadas o a
  los fondos de activos bancarios. -/
  | transmisionPorLaSAREB
  deriving Repr, DecidableEq

/-- [TRLRHL 104.3] [TRLRHL 104.4] ¿Está no sujeta la operación por su título? Basta con que concurra uno de
los supuestos. -/
def NoSujetaPorElTitulo : Option NoSujecionIIVTNU → Prop
  | none => False
  | some _ => True

instance (s : Option NoSujecionIIVTNU) : Decidable (NoSujetaPorElTitulo s) := by
  unfold NoSujetaPorElTitulo
  split <;> infer_instance

/-- [TRLRHL 104.5] [TRLRHL 107.2] Los valores del terreno que sirven para constatar el incremento: se toma
en cada caso el mayor entre el que consta en el título y el comprobado por la Administración, sin computar
gastos ni tributos. La proporción del suelo es la que representa el valor catastral del terreno respecto
del valor catastral total en la fecha de devengo. -/
structure ValoresDelTerreno where
  /-- Valor de transmisión que consta en el título. -/
  valorDelTituloDeTransmision : Centimos := 0
  /-- Valor de transmisión comprobado por la Administración tributaria. -/
  valorComprobadoDeTransmision : Centimos := 0
  /-- Valor de adquisición que consta en el título. -/
  valorDelTituloDeAdquisicion : Centimos := 0
  /-- Valor de adquisición comprobado por la Administración tributaria. -/
  valorComprobadoDeAdquisicion : Centimos := 0
  /-- Valor catastral del terreno en la fecha de devengo. -/
  valorCatastralDelTerreno : Centimos := 0
  /-- Valor catastral total del inmueble en la fecha de devengo. -/
  valorCatastralTotal : Centimos := 0
  deriving Repr, DecidableEq

/-- [TRLRHL 104.5] Valor de transmisión del terreno: el mayor entre el del título y el comprobado. -/
def valorDeTransmision (v : ValoresDelTerreno) : Centimos :=
  maxCentimos v.valorDelTituloDeTransmision v.valorComprobadoDeTransmision

/-- [TRLRHL 104.5] Valor de adquisición del terreno: el mayor entre el del título y el comprobado. -/
def valorDeAdquisicion (v : ValoresDelTerreno) : Centimos :=
  maxCentimos v.valorDelTituloDeAdquisicion v.valorComprobadoDeAdquisicion

/-- [TRLRHL 104.5] La proporción que representa el valor catastral del terreno respecto del valor catastral
total del inmueble, en puntos básicos. -/
def proporcionDelTerreno (v : ValoresDelTerreno) : PuntosBasicos :=
  v.valorCatastralDelTerreno * 10000 / v.valorCatastralTotal

/-- [TRLRHL 104.5] Valor del suelo transmitido: la proporción del suelo aplicada al valor de transmisión. -/
def valorDelSueloTransmitido (v : ValoresDelTerreno) : Centimos :=
  aplicarPuntosBasicos (valorDeTransmision v) (proporcionDelTerreno v)

/-- [TRLRHL 104.5] Valor del suelo adquirido: la misma proporción aplicada al valor de adquisición. -/
def valorDelSueloAdquirido (v : ValoresDelTerreno) : Centimos :=
  aplicarPuntosBasicos (valorDeAdquisicion v) (proporcionDelTerreno v)

/-- [TRLRHL 104.5] [TRLRHL 107.5] El incremento real de valor del suelo: la diferencia entre lo transmitido
y lo adquirido, truncada a cero. -/
def incrementoRealDelSuelo (v : ValoresDelTerreno) : Centimos :=
  restarTruncado (valorDelSueloTransmitido v) (valorDelSueloAdquirido v)

/-- [TRLRHL 104.5] ¿Se constata un incremento de valor? Sin incremento no hay sujeción al impuesto. -/
def ExisteIncremento (v : ValoresDelTerreno) : Prop := 0 < incrementoRealDelSuelo v

instance (v : ValoresDelTerreno) : Decidable (ExisteIncremento v) :=
  inferInstanceAs (Decidable (_ < _))

/-- [TRLRHL 107.1] El incremento se experimenta a lo largo de un período máximo de veinte años: los años
computables se recortan a ese tope. -/
def aniosComputables (aniosDeTenencia : Nat) : Nat := min aniosDeTenencia 20

/-- [TRLRHL 107.4] Coeficientes máximos por período de generación, en años completos. La clave `0` es el
período inferior a un año y su coeficiente máximo es 0,17. -/
def coeficientesMaximosPorAnios : List (Nat × PuntosBasicos) :=
  [(0, 1700), (1, 1600), (2, 1600), (3, 1700), (4, 1700), (5, 1900), (6, 2100), (7, 2300),
   (8, 2400), (9, 2500), (10, 2200), (11, 1800), (12, 1400), (13, 1200), (14, 1100), (15, 1100),
   (16, 1100), (17, 1100), (18, 1300), (19, 2000)]

/-- [TRLRHL 107.4] Coeficiente máximo del período de veinte años o más: 0,30. -/
def coeficienteMaximoDeVeinteAniosOMas : PuntosBasicos := 3000

/-- [TRLRHL 107.4] Coeficiente máximo que corresponde a un período de generación de esos años completos. A
partir de veinte años se aplica el techo del 0,30. -/
def coeficienteMaximoPorAnios (aniosCompletos : Nat) : PuntosBasicos :=
  if 20 ≤ aniosCompletos then coeficienteMaximoDeVeinteAniosOMas
  else ((coeficientesMaximosPorAnios.find? (fun p => p.1 = aniosCompletos)).map (fun p => p.2)).getD
    coeficienteMaximoDeVeinteAniosOMas

/-- [TRLRHL 107.4, párrafo 3.º] Coeficiente del período inferior a un año: se prorratea el coeficiente anual
por los meses completos. Con la lectura adoptada se prorratea el coeficiente de un año (0,16); con la otra
se aplica el 0,17 de la fila «inferior a 1 año». -/
def coeficienteInferiorAUnAnio (c : Criterios) (mesesCompletos : Nat) : PuntosBasicos :=
  if c.prorrateoMenosDeUnAnioSobreElCoeficienteDeUnAnio then
    coeficienteMaximoPorAnios 1 * mesesCompletos / 12
  else coeficienteMaximoPorAnios 0

/-- [TRLRHL 107.4] Coeficiente aplicable: el del período inferior a un año si no se completa ninguno, y el
de la tabla si se completa al menos uno. -/
def coeficienteAplicable (c : Criterios) (aniosCompletos mesesCompletos : Nat) : PuntosBasicos :=
  if aniosCompletos = 0 then coeficienteInferiorAUnAnio c mesesCompletos
  else coeficienteMaximoPorAnios aniosCompletos

/-- [TRLRHL 107.2] Valor del terreno en el momento del devengo: el valor catastral corregido, en su caso,
por el coeficiente reductor de actualización que la ordenanza puede fijar —con el máximo del 15 %— y por la
reducción del art. 107.3 —con el máximo del 60 % durante los cinco primeros años de los nuevos valores—.
-/
def valorDelTerrenoEnElDevengo (valorCatastralDelTerreno : Centimos)
    (coeficienteReductorDeActualizacion reduccionPorValoracionColectiva : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos
    (aplicarPuntosBasicos valorCatastralDelTerreno (10000 - coeficienteReductorDeActualizacion))
    (10000 - reduccionPorValoracionColectiva)

/-- [TRLRHL 107.2.a)] Máximo del coeficiente reductor que pondera el grado de actualización del valor del
terreno: el 15 %. -/
def coeficienteReductorDeActualizacionMaximo : PuntosBasicos := 1500

/-- [TRLRHL 107.2.a)] ¿Es admisible el coeficiente reductor de actualización que fija la ordenanza? No
puede pasar del 15 %. -/
def CoeficienteReductorDeActualizacionAdmisible (c : PuntosBasicos) : Prop :=
  c ≤ coeficienteReductorDeActualizacionMaximo

instance (c : PuntosBasicos) : Decidable (CoeficienteReductorDeActualizacionAdmisible c) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [TRLRHL 107.3] Máximo de la reducción de los nuevos valores catastrales: el 60 %, durante los cinco
primeros años de su efectividad. -/
def reduccionPorValoracionColectivaMaxima : PuntosBasicos := 6000

/-- [TRLRHL 107.3] ¿Es admisible la reducción por valoración colectiva que fija la ordenanza? No puede
pasar del 60 %. -/
def ReduccionPorValoracionColectivaAdmisible (r : PuntosBasicos) : Prop :=
  r ≤ reduccionPorValoracionColectivaMaxima

instance (r : PuntosBasicos) : Decidable (ReduccionPorValoracionColectivaAdmisible r) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [TRLRHL 107.3.a)] Años de efectividad de los nuevos valores catastrales durante los que puede aplicarse
la reducción del art. 107.3. -/
def aniosDeLaReduccionPorValoracionColectiva : Nat := 5

/-- [TRLRHL 104.5] [TRLRHL 107] Los datos de la transmisión a efectos de la base imponible. -/
structure DatosIIVTNU where
  /-- Valores del terreno de la transmisión. -/
  valores : ValoresDelTerreno := {}
  /-- [TRLRHL 107.2.a)] Coeficiente reductor de actualización que fija la ordenanza (máximo 15 %). -/
  coeficienteReductorDeActualizacion : PuntosBasicos := 0
  /-- [TRLRHL 107.3] Reducción por nuevos valores catastrales (máximo 60 %). -/
  reduccionPorValoracionColectiva : PuntosBasicos := 0
  /-- [TRLRHL 107.4] Años completos del período de generación. -/
  aniosCompletosDeGeneracion : Nat := 0
  /-- [TRLRHL 107.4] Meses completos del período de generación cuando no llega a un año. -/
  mesesCompletosDeGeneracion : Nat := 0
  /-- [TRLRHL 107.5] El sujeto pasivo ha instado la aplicación del incremento real. -/
  instadaLaBaseReal : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 107.2] Valor del terreno de los datos de la transmisión. -/
def valorDelTerreno (d : DatosIIVTNU) : Centimos :=
  valorDelTerrenoEnElDevengo d.valores.valorCatastralDelTerreno d.coeficienteReductorDeActualizacion
    d.reduccionPorValoracionColectiva

/-- [TRLRHL 107.1] Base imponible objetiva: el valor del terreno multiplicado por el coeficiente del período
de generación. -/
def baseObjetiva (c : Criterios) (d : DatosIIVTNU) : Centimos :=
  aplicarPuntosBasicos (valorDelTerreno d)
    (coeficienteAplicable c d.aniosCompletosDeGeneracion d.mesesCompletosDeGeneracion)

/-- [TRLRHL 107.5] ¿Procede tomar como base el incremento real? Solo si el sujeto pasivo lo ha instado y el
incremento real resulta inferior a la base objetiva. -/
def ProcedeLaBaseReal (c : Criterios) (d : DatosIIVTNU) : Prop :=
  d.instadaLaBaseReal = true ∧ incrementoRealDelSuelo d.valores < baseObjetiva c d

instance (c : Criterios) (d : DatosIIVTNU) : Decidable (ProcedeLaBaseReal c d) := by
  unfold ProcedeLaBaseReal
  infer_instance

/-- [TRLRHL 107.1] [TRLRHL 107.5] Base imponible del impuesto: la objetiva, salvo que el sujeto pasivo inste
la real y esta resulte inferior, en cuyo caso se toma el incremento real de valor. -/
def baseImponibleIIVTNU (c : Criterios) (d : DatosIIVTNU) : Centimos :=
  if ProcedeLaBaseReal c d then incrementoRealDelSuelo d.valores else baseObjetiva c d

/-- [TRLRHL 108.1] El tipo de gravamen no puede exceder del 30 %. -/
def tipoMaximoIIVTNU : PuntosBasicos := 3000

/-- [TRLRHL 108.1] ¿Es admisible el tipo que fija el ayuntamiento? -/
def TipoIIVTNUValido (tipo : PuntosBasicos) : Prop := tipo ≤ tipoMaximoIIVTNU

instance (tipo : PuntosBasicos) : Decidable (TipoIIVTNUValido tipo) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [TRLRHL 108.2] La cuota íntegra es el resultado de aplicar a la base imponible el tipo de gravamen. -/
def cuotaIntegraIIVTNU (base : Centimos) (tipo : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos base tipo

/-- [TRLRHL 108.4] Parentesco del adquirente mortis causa a efectos de la bonificación. -/
inductive ParentescoMortisCausa where
  /-- Descendiente o adoptado. -/
  | descendienteOAdoptado
  /-- Cónyuge. -/
  | conyuge
  /-- Ascendiente o adoptante. -/
  | ascendienteOAdoptante
  /-- Cualquier otro parentesco o ausencia de él. -/
  | otro
  deriving Repr, DecidableEq

/-- [TRLRHL 108.4] ¿Alcanza la bonificación mortis causa a este parentesco? Solo a descendientes y
adoptados, cónyuges y ascendientes y adoptantes. -/
def BonificableMortisCausa : ParentescoMortisCausa → Prop
  | .descendienteOAdoptado | .conyuge | .ascendienteOAdoptante => True
  | .otro => False

instance : DecidablePred BonificableMortisCausa := fun p => by
  cases p <;> simp only [BonificableMortisCausa] <;> infer_instance

/-- [TRLRHL 108.4] La bonificación mortis causa es de hasta el 95 % de la cuota íntegra. -/
def maximoBonificacionMortisCausa : PuntosBasicos := 9500

/-- [TRLRHL 108.5] La bonificación por actividades de especial interés o utilidad municipal es de hasta el
95 % de la cuota íntegra. -/
def maximoBonificacionPorInteresMunicipal : PuntosBasicos := 9500

/-- [TRLRHL 108.3] La cuota líquida es el resultado de aplicar sobre la cuota íntegra las bonificaciones de
los apartados 4 y 5. -/
def cuotaLiquidaIIVTNU (base : Centimos) (tipo bonificacion : PuntosBasicos) : Centimos :=
  restarTruncado (cuotaIntegraIIVTNU base tipo)
    (aplicarPuntosBasicos (cuotaIntegraIIVTNU base tipo) bonificacion)

/-- [TRLRHL 104.5] [TRLRHL 108.2] Cuota del impuesto: cero si se constata la inexistencia de incremento de
valor —no hay sujeción— y, en otro caso, la cuota líquida sobre la base imponible. -/
def cuotaIIVTNU (c : Criterios) (d : DatosIIVTNU) (tipo bonificacion : PuntosBasicos) : Centimos :=
  if ExisteIncremento d.valores then cuotaLiquidaIIVTNU (baseImponibleIIVTNU c d) tipo bonificacion
  else 0

/-- [TRLRHL 109.2] Plazo para reclamar la devolución cuando se declara la nulidad, rescisión o resolución del
acto o contrato: cinco años desde que la resolución queda firme. -/
def plazoDeDevolucionIIVTNU : Nat := 5

/-- [TRLRHL 109.3] El contrato que queda sin efecto por mutuo acuerdo no da derecho a devolución: se
considera acto nuevo sujeto a tributación. -/
def ElMutuoAcuerdoEsActoNuevoSujeto : Bool := true

/-- [TRLRHL 109.4] Clase de la condición que afecta al acto o contrato. -/
inductive ClaseDeCondicion where
  /-- Condición suspensiva. -/
  | suspensiva
  /-- Condición resolutoria. -/
  | resolutoria
  deriving Repr, DecidableEq

/-- [TRLRHL 109.4] ¿Se liquida el impuesto desde luego? Con condición suspensiva no se liquida hasta que se
cumpla; con resolutoria se exige desde luego, a reserva de la devolución. -/
def SeLiquidaDesdeLuego : ClaseDeCondicion → Bool
  | .suspensiva => false
  | .resolutoria => true

/-- [TRLRHL 110.2] Unidad en que se mide el plazo de declaración. -/
inductive UnidadDePlazo where
  /-- Días hábiles. -/
  | diasHabiles
  /-- Meses. -/
  | meses
  deriving Repr, DecidableEq

/-- [TRLRHL 110.2] Plazo de declaración: cantidad y unidad. -/
structure PlazoDeDeclaracion where
  /-- Cantidad de unidades del plazo. -/
  cantidad : Nat
  /-- Unidad del plazo. -/
  unidad : UnidadDePlazo
  deriving Repr, DecidableEq

/-- [TRLRHL 110.2.a)] Plazo de declaración de los actos ínter vivos: treinta días hábiles desde el devengo.
-/
def plazoInterVivosIIVTNU : PlazoDeDeclaracion := { cantidad := 30, unidad := .diasHabiles }

/-- [TRLRHL 110.2.b)] Plazo de declaración de los actos por causa de muerte: seis meses desde el devengo. -/
def plazoMortisCausaIIVTNU : PlazoDeDeclaracion := { cantidad := 6, unidad := .meses }

/-- [TRLRHL 110.2.b)] Prórroga del plazo mortis causa a solicitud del sujeto pasivo: hasta seis meses más. -/
def prorrogaMortisCausaIIVTNU : PlazoDeDeclaracion := { cantidad := 6, unidad := .meses }

/-- [TRLRHL 110.2.b)] Plazo mortis causa prorrogado: un año. -/
def plazoMortisCausaProrrogadoIIVTNU : PlazoDeDeclaracion := { cantidad := 12, unidad := .meses }

example : HechoImponibleIIVTNU true true := by decide
example : ¬ HechoImponibleIIVTNU true false := by decide
example : ¬ HechoImponibleIIVTNU false true := by decide
example : ExentoIIVTNU (some .dacionEnPagoDeLaViviendaHabitual) none := by decide
example : ExentoIIVTNU none (some .cruzRoja) := by decide
example : ¬ ExentoIIVTNU (none : Option ExencionIIVTNU) (none : Option SujetoExentoIIVTNU) := by decide
example : contribuyenteIIVTNU .onerosa = .transmitente := by decide
example : contribuyenteIIVTNU .lucrativa = .adquirente := by decide
example : EsSustitutoElAdquirente .onerosa true := by decide
example : ¬ EsSustitutoElAdquirente .onerosa false := by decide
example : ¬ EsSustitutoElAdquirente .lucrativa true := by decide
example : SujetoPorLaNaturalezaDelTerreno .urbano := by decide
example : ¬ SujetoPorLaNaturalezaDelTerreno .rustico := by decide
example : SujetoPorLaNaturalezaDelTerreno .caracteristicasEspeciales := by decide
example : NoSujetaPorElTitulo (some .aportacionALaSociedadConyugal) := by decide
example : ¬ NoSujetaPorElTitulo (none : Option NoSujecionIIVTNU) := by decide
example : valorDeTransmision ⟨euros 200000, euros 210000, 0, 0, 0, 0⟩ = euros 210000 := by decide
example : valorDeAdquisicion ⟨0, 0, euros 100000, euros 90000, 0, 0⟩ = euros 100000 := by decide
example : proporcionDelTerreno ⟨0, 0, 0, 0, euros 60000, euros 200000⟩ = 3000 := by decide
example : valorDelSueloTransmitido ⟨euros 200000, 0, 0, 0, euros 60000, euros 200000⟩ = euros 60000 := by decide
example : valorDelSueloAdquirido ⟨0, 0, euros 150000, 0, euros 60000, euros 200000⟩ = euros 45000 := by decide
example : incrementoRealDelSuelo ⟨euros 200000, 0, euros 150000, 0, euros 60000, euros 200000⟩ = euros 15000 := by decide
example : incrementoRealDelSuelo ⟨euros 140000, 0, euros 150000, 0, euros 60000, euros 200000⟩ = 0 := by decide
example : ExisteIncremento ⟨euros 200000, 0, euros 150000, 0, euros 60000, euros 200000⟩ := by decide
example : ¬ ExisteIncremento ⟨euros 140000, 0, euros 150000, 0, euros 60000, euros 200000⟩ := by decide
example : aniosComputables 25 = 20 := by decide
example : aniosComputables 8 = 8 := by decide
example : coeficienteMaximoPorAnios 0 = 1700 := by decide
example : coeficienteMaximoPorAnios 1 = 1600 := by decide
example : coeficienteMaximoPorAnios 2 = 1600 := by decide
example : coeficienteMaximoPorAnios 3 = 1700 := by decide
example : coeficienteMaximoPorAnios 4 = 1700 := by decide
example : coeficienteMaximoPorAnios 5 = 1900 := by decide
example : coeficienteMaximoPorAnios 6 = 2100 := by decide
example : coeficienteMaximoPorAnios 7 = 2300 := by decide
example : coeficienteMaximoPorAnios 8 = 2400 := by decide
example : coeficienteMaximoPorAnios 9 = 2500 := by decide
example : coeficienteMaximoPorAnios 10 = 2200 := by decide
example : coeficienteMaximoPorAnios 11 = 1800 := by decide
example : coeficienteMaximoPorAnios 12 = 1400 := by decide
example : coeficienteMaximoPorAnios 13 = 1200 := by decide
example : coeficienteMaximoPorAnios 14 = 1100 := by decide
example : coeficienteMaximoPorAnios 15 = 1100 := by decide
example : coeficienteMaximoPorAnios 16 = 1100 := by decide
example : coeficienteMaximoPorAnios 17 = 1100 := by decide
example : coeficienteMaximoPorAnios 18 = 1300 := by decide
example : coeficienteMaximoPorAnios 19 = 2000 := by decide
example : coeficienteMaximoPorAnios 20 = 3000 := by decide
example : coeficienteMaximoPorAnios 35 = 3000 := by decide
example : coeficienteInferiorAUnAnio {} 7 = 933 := by decide
example : coeficienteInferiorAUnAnio { prorrateoMenosDeUnAnioSobreElCoeficienteDeUnAnio := false } 7 = 1700 := by decide
example : coeficienteAplicable {} 0 7 = 933 := by decide
example : coeficienteAplicable {} 9 0 = 2500 := by decide
example : valorDelTerrenoEnElDevengo (euros 100000) 1500 0 = euros 85000 := by decide
example : valorDelTerrenoEnElDevengo (euros 100000) 0 0 = euros 100000 := by decide
example : valorDelTerrenoEnElDevengo (euros 100000) 0 6000 = euros 40000 := by decide
example : baseObjetiva {} { valores := { valorCatastralDelTerreno := euros 100000, valorCatastralTotal := euros 100000 }, aniosCompletosDeGeneracion := 20 } = euros 30000 := by decide
example : baseObjetiva {} { valores := { valorCatastralDelTerreno := euros 100000, valorCatastralTotal := euros 100000 }, aniosCompletosDeGeneracion := 9 } = euros 25000 := by decide
example : TipoIIVTNUValido 3000 := by decide
example : TipoIIVTNUValido 0 := by decide
example : ¬ TipoIIVTNUValido 3001 := by decide
example : cuotaIntegraIIVTNU (euros 25000) 3000 = euros 7500 := by decide
example : BonificableMortisCausa .descendienteOAdoptado := by decide
example : BonificableMortisCausa .conyuge := by decide
example : ¬ BonificableMortisCausa .otro := by decide
example : cuotaLiquidaIIVTNU (euros 25000) 3000 9500 = euros 375 := by decide
example : cuotaLiquidaIIVTNU (euros 25000) 3000 0 = euros 7500 := by decide
example : cuotaIIVTNU {} { valores := { valorDelTituloDeTransmision := euros 140000, valorDelTituloDeAdquisicion := euros 150000, valorCatastralDelTerreno := euros 60000, valorCatastralTotal := euros 200000 }, aniosCompletosDeGeneracion := 10 } 3000 0 = 0 := by decide
example : SeLiquidaDesdeLuego .suspensiva = false := by decide
example : SeLiquidaDesdeLuego .resolutoria = true := by decide
example : plazoInterVivosIIVTNU = { cantidad := 30, unidad := .diasHabiles } := by decide
example : plazoMortisCausaProrrogadoIIVTNU.cantidad = 2 * plazoMortisCausaIIVTNU.cantidad := by decide
example : aniosDeLaReduccionPorValoracionColectiva = 5 := by decide
example : coeficienteReductorDeActualizacionMaximo = 1500 := by decide
example : reduccionPorValoracionColectivaMaxima = 6000 := by decide
example : maximoBonificacionMortisCausa = 9500 := by decide
example : maximoBonificacionPorInteresMunicipal = 9500 := by decide
example : plazoDeDevolucionIIVTNU = 5 := by decide
example : ElMutuoAcuerdoEsActoNuevoSujeto = true := by decide

/-- [TRLRHL 104.5] Si el valor de transmisión no supera el de adquisición no hay incremento de valor y, por
tanto, no se produce la sujeción al impuesto. -/
theorem sin_incremento_no_hay_sujecion (v : ValoresDelTerreno)
    (h : valorDeTransmision v ≤ valorDeAdquisicion v) : ¬ ExisteIncremento v := by
  have hmono : valorDelSueloTransmitido v ≤ valorDelSueloAdquirido v :=
    aplicarPuntosBasicos_mono _ _ _ h
  unfold ExisteIncremento incrementoRealDelSuelo
  rw [restarTruncado_eq_zero hmono]
  exact Nat.lt_irrefl 0

/-- [TRLRHL 104.5] [TRLRHL 108.2] Sin incremento de valor la cuota del impuesto es cero. -/
theorem sin_incremento_la_cuota_es_cero (c : Criterios) (d : DatosIIVTNU) (tipo bonificacion : PuntosBasicos)
    (h : ¬ ExisteIncremento d.valores) : cuotaIIVTNU c d tipo bonificacion = 0 := by
  unfold cuotaIIVTNU
  rw [ite_eq_right (by simp [h])]

/-- [TRLRHL 107.1] Los años computables del período de generación no pasan de veinte. -/
theorem los_anios_computables_no_pasan_de_veinte (anios : Nat) : aniosComputables anios ≤ 20 := by
  unfold aniosComputables
  exact Nat.min_le_right anios 20

/-- [TRLRHL 107.1] Con más de veinte años de tenencia se computan exactamente veinte. -/
theorem con_mas_de_veinte_anios_se_computan_veinte (anios : Nat) (h : 20 ≤ anios) :
    aniosComputables anios = 20 := by
  unfold aniosComputables
  exact Nat.min_eq_right h

/-- [TRLRHL 107.4] El coeficiente máximo del período inferior a un año es 0,17. -/
theorem el_coeficiente_de_menos_de_un_anio_es_el_diecisiete :
    coeficienteMaximoPorAnios 0 = 1700 := by decide

/-- [TRLRHL 107.4] El techo de la tabla es el 30 % y corresponde al período de veinte años o más. -/
theorem el_techo_del_treinta_por_cien_es_el_de_veinte_anios (anios : Nat) (h : 20 ≤ anios) :
    coeficienteMaximoPorAnios anios = 3000 := by
  unfold coeficienteMaximoPorAnios coeficienteMaximoDeVeinteAniosOMas
  rw [ite_eq_left (by simp [h])]

/-- [TRLRHL 107.4] El coeficiente del noveno año (0,25) es el mayor de los períodos inferiores a veinte
años. -/
theorem el_noveno_anio_tiene_el_coeficiente_mas_alto_bajo_veinte :
    coeficienteMaximoPorAnios 9 = 2500 ∧ coeficienteMaximoPorAnios 9 < coeficienteMaximoPorAnios 20 := by
  decide

/-- [TRLRHL 107.4] A partir de los diez años el coeficiente de la tabla baja hasta el 0,11 del período de
catorce a diecisiete años, y solo repunta en los dos últimos tramos. -/
theorem el_coeficiente_baja_despues_de_los_nueve_anios :
    coeficienteMaximoPorAnios 10 < coeficienteMaximoPorAnios 9 ∧
      coeficienteMaximoPorAnios 14 < coeficienteMaximoPorAnios 10 := by
  decide

/-- [TRLRHL 107.4] [TRLRHL 107.5] Con siete meses completos de tenencia, el coeficiente prorrateado de la
lectura adoptada son 0,0933 (933 puntos básicos) y no el 0,17 de la fila del período inferior al año. -/
theorem el_prorrateo_de_siete_meses (c : Criterios)
    (h : c.prorrateoMenosDeUnAnioSobreElCoeficienteDeUnAnio = true) :
    coeficienteInferiorAUnAnio c 7 = 933 := by
  unfold coeficienteInferiorAUnAnio
  rw [ite_eq_left (by simp [h])]
  decide

/-- [TRLRHL 107.4] Con la lectura alternativa, el período inferior al año toma directamente el 0,17 de la
tabla. -/
theorem el_periodo_inferior_a_un_anio_sin_prorrateo (c : Criterios)
    (h : c.prorrateoMenosDeUnAnioSobreElCoeficienteDeUnAnio = false) :
    coeficienteInferiorAUnAnio c 7 = 1700 := by
  unfold coeficienteInferiorAUnAnio
  rw [ite_eq_right (by simp [h])]
  decide

/-- [TRLRHL 107.2.a)] El coeficiente reductor de actualización no puede pasar del 15 %. -/
theorem el_coeficiente_reductor_de_actualizacion_no_pasa_del_quince (coeficiente : PuntosBasicos)
    (h : coeficienteReductorDeActualizacionMaximo < coeficiente) :
    ¬ CoeficienteReductorDeActualizacionAdmisible coeficiente := by
  unfold CoeficienteReductorDeActualizacionAdmisible
  simp [Nat.not_le.mpr h]

/-- [TRLRHL 107.2.a)] El coeficiente reductor máximo del 15 % deja el valor del terreno en el 85 % de su
valor catastral. -/
theorem el_coeficiente_reductor_del_quince_deja_el_ochenta_y_cinco (valorCatastral : Centimos)
    (h : valorCatastral = euros 100000) :
    valorDelTerrenoEnElDevengo valorCatastral coeficienteReductorDeActualizacionMaximo 0 = euros 85000 := by
  subst h
  decide

/-- [TRLRHL 107.3] La reducción por valoración colectiva no puede pasar del 60 %: aplicada sobre 100.000
euros deja el valor del terreno en 40.000. -/
theorem la_reduccion_por_valoracion_colectiva_no_pasa_del_sesenta (valorCatastral : Centimos)
    (h : valorCatastral = euros 100000) :
    valorDelTerrenoEnElDevengo valorCatastral 0 reduccionPorValoracionColectivaMaxima = euros 40000 := by
  subst h
  decide

/-- [TRLRHL 107.5] Si el sujeto pasivo insta la base real y el incremento real es inferior, la base imponible
es el incremento real. -/
theorem la_base_real_se_toma_cuando_es_inferior (c : Criterios) (d : DatosIIVTNU)
    (h : ProcedeLaBaseReal c d) : baseImponibleIIVTNU c d = incrementoRealDelSuelo d.valores := by
  unfold baseImponibleIIVTNU
  rw [ite_eq_left (by simp [h])]

/-- [TRLRHL 107.5] Sin instancia del sujeto pasivo la base imponible es siempre la objetiva. -/
theorem sin_instancia_la_base_es_la_objetiva (c : Criterios) (d : DatosIIVTNU)
    (h : d.instadaLaBaseReal = false) : baseImponibleIIVTNU c d = baseObjetiva c d := by
  unfold baseImponibleIIVTNU
  rw [ite_eq_right (by simp [ProcedeLaBaseReal, h])]

/-- [TRLRHL 107.5] La base real, cuando se aplica, nunca supera la objetiva: solo se toma si es inferior. -/
theorem la_base_real_no_supera_la_objetiva (c : Criterios) (d : DatosIIVTNU)
    (h : ProcedeLaBaseReal c d) : baseImponibleIIVTNU c d ≤ baseObjetiva c d := by
  rw [la_base_real_se_toma_cuando_es_inferior c d h]
  exact Nat.le_of_lt h.2

/-- [TRLRHL 107.5] La instancia del sujeto pasivo no basta: si el incremento real no es inferior a la base
objetiva, sigue aplicándose la objetiva. -/
theorem la_instancia_sin_incremento_menor_no_cambia_la_base (c : Criterios) (d : DatosIIVTNU)
    (h : baseObjetiva c d ≤ incrementoRealDelSuelo d.valores) :
    baseImponibleIIVTNU c d = baseObjetiva c d := by
  unfold baseImponibleIIVTNU
  rw [ite_eq_right (by simp [ProcedeLaBaseReal, h])]

/-- [TRLRHL 108.1] El tipo del 30 % aplicado a la base objetiva de veinte años da la cuota máxima: 9.000
euros sobre un valor de terreno de 100.000. -/
theorem el_tipo_maximo_del_treinta_por_cien (base : Centimos) (h : base = euros 30000) :
    cuotaIntegraIIVTNU base tipoMaximoIIVTNU = euros 9000 := by
  subst h
  decide

/-- [TRLRHL 108.1] Un tipo superior al 30 % no es admisible. -/
theorem el_tipo_del_iivtnu_no_pasa_del_treinta_por_cien (tipo : PuntosBasicos) (h : 3000 < tipo) :
    ¬ TipoIIVTNUValido tipo := by
  unfold TipoIIVTNUValido tipoMaximoIIVTNU
  simp [Nat.not_le.mpr h]

/-- [TRLRHL 108.4] La bonificación mortis causa solo alcanza a descendientes y adoptados, cónyuges y
ascendientes y adoptantes: un hermano del causante no la tiene. -/
theorem la_bonificacion_mortis_causa_no_alcanza_a_los_hermanos :
    ¬ BonificableMortisCausa .otro ∧ BonificableMortisCausa .conyuge := by
  refine ⟨by decide, by decide⟩

/-- [TRLRHL 108.4] Con la bonificación máxima del 95 % la cuota líquida de una transmisión mortis causa a
favor de un descendiente es el 5 % de la íntegra. -/
theorem la_bonificacion_mortis_causa_del_noventa_y_cinco (base : Centimos) (h : base = euros 25000) :
    cuotaLiquidaIIVTNU base tipoMaximoIIVTNU maximoBonificacionMortisCausa = euros 375 := by
  subst h
  decide

/-- [TRLRHL 110.2.b)] La prórroga mortis causa duplica el plazo: de seis meses a un año. -/
theorem la_prorroga_mortis_causa_duplica_el_plazo :
    plazoMortisCausaProrrogadoIIVTNU.cantidad = plazoMortisCausaIIVTNU.cantidad +
      prorrogaMortisCausaIIVTNU.cantidad := by decide

/-- [TRLRHL 110.2.a)] El plazo de los actos ínter vivos se mide en días hábiles y el de los mortis causa en
meses: no son plazos homogéneos. -/
theorem los_plazos_no_son_homogeneos (h : plazoInterVivosIIVTNU.unidad = .diasHabiles) :
    plazoMortisCausaIIVTNU.unidad ≠ plazoInterVivosIIVTNU.unidad := by
  rw [h]
  decide

/-- [TRLRHL 104.2] Los terrenos rústicos no están sujetos al impuesto; los urbanos y los de características
especiales, sí. -/
theorem los_terrenos_rusticos_no_estan_sujetos :
    ¬ SujetoPorLaNaturalezaDelTerreno .rustico ∧
      SujetoPorLaNaturalezaDelTerreno .urbano := by
  refine ⟨by decide, by decide⟩

/-- [TRLRHL 104.3] [TRLRHL 104.4] Los supuestos de no sujeción por el título cubren las operaciones
familiares y las de la SAREB, pero no una compraventa ordinaria. -/
theorem la_compraventa_ordinaria_no_es_no_sujeta :
    NoSujetaPorElTitulo (some .aportacionALaSociedadConyugal) ∧
      ¬ NoSujetaPorElTitulo (none : Option NoSujecionIIVTNU) := by
  refine ⟨by decide, by decide⟩

/-- [TRLRHL 106.1] En la transmisión onerosa es contribuyente el transmitente y en la lucrativa el
adquirente. -/
theorem quien_es_contribuyente_segun_el_titulo (t : TituloTransmision) :
    contribuyenteIIVTNU t = .transmitente ↔ t = .onerosa := by
  cases t <;> decide

/-- [TRLRHL 106.2] El adquirente solo es sustituto en las transmisiones onerosas y si el transmitente es una
persona física no residente. -/
theorem el_adquirente_no_es_sustituto_si_el_transmitente_reside (t : TituloTransmision) :
    ¬ EsSustitutoElAdquirente t false := by
  unfold EsSustitutoElAdquirente
  simp
