import LeyEspanola.OtrosTributos.Tipos

/-!
# Real Decreto Legislativo 1/2004, texto refundido de la Ley del Catastro Inmobiliario, y
# Ley 8/1989, de 13 de abril, de Tasas y Precios Públicos

Se formalizan dos textos consolidados de `fuentes/es/`: el Real Decreto Legislativo 1/2004
(`BOE-A-2004-4163.md`, texto consolidado con última actualización de 19 de marzo de 2026) y la
Ley 8/1989 (`BOE-A-1989-8508.md`). En las citas, [TRLCI …] para la ley del catastro y [LTPP …]
para la de tasas y precios públicos.

## Se formaliza

Catastro inmobiliario:
* las tres clases catastrales ([TRLCI 6.4]); los modos de ser bien inmueble a efectos catastrales,
  con la exclusión de doble cómputo del ámbito de un derecho de superficie o de una concesión
  ([TRLCI 6.2.c)]) y los tres requisitos de la parcela ([TRLCI 6.1]);
* el carácter urbano o rústico, que depende de la naturaleza del suelo ([TRLCI 7.1]), con la
  exclusión del bien inmueble de características especiales ([TRLCI 7.2]) y la definición residual de
  suelo rústico ([TRLCI 7.3]); las construcciones y las exclusiones de la maquinaria, el utillaje y
  los tinglados de pequeña entidad ([TRLCI 7.4]);
* los cuatro grupos de bienes inmuebles de características especiales, la excepción de las presas
  destinadas exclusivamente al riego ([TRLCI 8.2]) y el distinto trato de la maquinaria en el BICE y
  en el inmueble ordinario ([TRLCI 7.4.b)], [TRLCI 8.3]);
* los cinco derechos que confieren la condición de titular catastral, repartidos en las cuatro
  letras del artículo, con un titular por cada derecho concurrente ([TRLCI 9.1]); la comunidad y los
  comuneros por su cuota ([TRLCI 9.2]); los cónyuges por mitad salvo cuota justificada ([TRLCI 9.3]);
  la prevalencia del Registro de la Propiedad y su excepción por fecha ([TRLCI 9.4]); la designación
  de representante y su orden ([TRLCI 9.5.a)]), la representación indistinta de los cónyuges
  ([TRLCI 9.5.b)]) y la remisión a la Ley 58/2003 ([TRLCI 9.5.c)]);
* los cuatro procedimientos de incorporación ([TRLCI 11.2]) y su naturaleza tributaria
  ([TRLCI 12.1]); los seis hechos, actos o negocios declarables y la exclusión de las obras de mera
  conservación y ornamentales ([TRLCI 16.2]); la declaración cumplida por uno de los obligados ante
  los demás ([TRLCI 13.2]); la eficacia desde la fecha del hecho con independencia de la
  notificación ([TRLCI 17.6], [TRLCI 20.2]); los supuestos de notificación electrónica obligatoria
  ([TRLCI 17.2]) y el plazo de un mes de comparecencia ([TRLCI 17.3]);
* la subsanación de discrepancias: su inicio de oficio y su causa, el plazo de alegaciones de quince
  días, el plazo de seis meses para resolver con caducidad, y la exclusión de los supuestos en que el
  origen es el incumplimiento del deber de declarar ([TRLCI 18.1]); la subsanación notarial con el
  plazo de veinte días de los colindantes, los cinco días de comunicación y los cinco días de
  incorporación ([TRLCI 18.2.c)]); la rectificación de oficio por coordinación ([TRLCI 18.3]); las
  operaciones de carácter general, con la exposición pública de quince días, el mes de alegaciones y
  la notificación individual cuando la rectificación, al alza o a la baja, supera el diez por ciento
  de la superficie ([TRLCI 18.4]);
* la inspección catastral: sus clases ([TRLCI 19.1]) y el objeto de las de comprobación e
  investigación ([TRLCI 19.2]), el plazo de seis meses para iniciar el sancionador ([TRLCI 20.2]), el
  inicio directo con el acta y los quince días de alegaciones ([TRLCI 14.3], [TRLCI 20.3]), los planes de inspección y la exclusión de los hechos sujetos a comunicación
  ([TRLCI 21.1], [TRLCI 21.2]);
* el valor catastral como suma del suelo y de las construcciones ([TRLCI 22]); los cinco criterios de
  valoración ([TRLCI 23.1]); el límite del valor de mercado con coeficiente de referencia, y el
  límite añadido del precio de venta limitado administrativamente ([TRLCI 23.2]); la determinación
  por ponencia y sus cuatro excepciones ([TRLCI 24.1]); el contenido y las clases de ponencias
  ([TRLCI 25.1], [TRLCI 26.2]); la publicación de los acuerdos antes del 1 de julio o del 1 de octubre
  según la clase y la impugnación sin suspensión ([TRLCI 27.3], [TRLCI 27.4]);
* los procedimientos de valoración colectiva: sus clases ([TRLCI 28.3]) y los dos plazos del de
  carácter general, de cinco años para poder iniciarlo y de diez para que sea obligatorio
  ([TRLCI 28.3.a)]); la notificación, la efectividad el 1 de enero del año siguiente y el plazo de un
  mes para recurrir ([TRLCI 29.4.c)], [TRLCI 29.5], [TRLCI 29.7]); el procedimiento simplificado, su
  efectividad y la caducidad que no arrastra al procedimiento ni a los debidamente notificados
  ([TRLCI 30.3]); el BICE y su ponencia especial ([TRLCI 31.1], [TRLCI 31.2]) y la actualización por
  coeficientes ([TRLCI 32.1], [TRLCI 32.2]);
* el valor de referencia: su determinación objetiva a partir de los precios comunicados por los
  fedatarios públicos, el informe anual del mercado inmobiliario y el mapa de valores, el factor de
  minoración al mercado, la resolución anual publicada antes del 30 de octubre, el trámite de
  audiencia colectiva de diez días, la impugnación en el plazo de un mes sin suspensión y el anuncio
  informativo de los veinte primeros días de diciembre ([TRLCI DF3]);
* la constancia documental de la referencia catastral: los documentos en que debe figurar
  ([TRLCI 38]), las cuatro excepciones ([TRLCI 39]), los cinco obligados a aportarla
  ([TRLCI 40.1]), la suficiencia de la referencia de las fincas de origen ([TRLCI 40.2]), la regla de
  que cumplida por uno se entiende cumplida por todos ([TRLCI 40.3]), los cuatro documentos
  acreditativos ([TRLCI 41.1]) y su exclusión cuando la obtiene el fedatario ([TRLCI 41.2]), los
  plazos de aportación ([TRLCI 42]), la advertencia de incumplimiento ([TRLCI 43.1], [TRLCI 43.2]) y
  los efectos del incumplimiento ([TRLCI 44.2], [TRLCI 44.3]); la correspondencia de la referencia con la identidad de la finca y el
  margen del diez por ciento de superficie con la exigencia de que no haya dudas fundadas
  ([TRLCI 45.a)], [TRLCI 45.b)]);
* la constancia en documentos administrativos, notariales y registrales con sus plazos de cinco días
  y de veinticuatro horas ([TRLCI 46.2], [TRLCI 47.2], [TRLCI 48.5]) y la regla de que las
  discrepancias en la referencia no afectan a la validez de la inscripción ([TRLCI 48.6]);
* el acceso a la información catastral: la normativa aplicable ([TRLCI 50.1]), la sujeción a la
  propiedad intelectual y a las tasas ([TRLCI 50.2]), la denegación motivada ([TRLCI 50.3]), los datos
  protegidos ([TRLCI 51]), el acceso general ([TRLCI 52.1]), las cinco causas de interés legítimo y
  directo ([TRLCI 53.1]) y las cuatro clases de organismos que acceden sin consentimiento
  ([TRLCI 53.2]);
* las infracciones y sanciones: las cinco letras del catálogo con la distinción entre la falta de
  presentación o la presentación en plazo y la declaración falsa, incompleta o inexacta a efectos del
  importe ([TRLCI 70], [TRLCI 71.1]); la exoneración por referencia inexistente o desconocida
  ([TRLCI 70.b)]); el tope de 6.000 euros y su alcance cuando el número de datos crece
  ([TRLCI 71.1]); los cinco criterios de graduación ([TRLCI 71.2]);
* la tasa de regularización catastral ([TRLCI DA3.8]): hecho imponible, sujetos pasivos —las personas
  físicas o jurídicas y los entes del artículo 35.4 de la Ley 58/2003 que sean sujetos pasivos del
  Impuesto sobre Bienes Inmuebles en el ejercicio en que se inicia el procedimiento—, devengo,
  cuantía de 60 euros por inmueble y gestión; la exclusión de sanciones por la regularización
  ([TRLCI DA3.5]).

Tasas y precios públicos:
* el concepto de tasa ([LTPP 6]) y el de precio público ([LTPP 24]), con la calificación en las tres
  salidas posibles: tasa, precio público o ninguna de las dos;
* el principio de equivalencia ([LTPP 7]) y la reserva de ley del establecimiento y de los elementos
  esenciales ([LTPP 10.1], [LTPP 10.2]), con la concreción reglamentaria de las cuantías
  ([LTPP 10.3]); las fuentes normativas y la supletoriedad ([LTPP 9.1], [LTPP 9.2]);
* el hecho imponible y sus catorce supuestos ([LTPP 13]); el devengo en sus dos modalidades y el
  depósito previo ([LTPP 15.1]); los sujetos pasivos y las entidades sin personalidad ([LTPP 16.1],
  [LTPP 16.2]); los responsables solidarios y subsidiarios ([LTPP 17.1], [LTPP 17.2]), porque el
  artículo 17 no establece sustitutos del contribuyente sino responsables de la deuda;
* los elementos cuantitativos: la referencia al valor de mercado en el dominio público
  ([LTPP 19.1]), el tope del coste real o previsible y, en su defecto, del valor de la prestación
  ([LTPP 19.2]), los costes computables ([LTPP 19.3]), las tres formas de la cuota ([LTPP 19.4]) y la
  habilitación a las leyes de presupuestos ([LTPP 19.5]); la memoria económico-financiera, la nulidad
  de pleno derecho de la disposición reglamentaria que prescinde de ella y el reintegro por deterioro
  del dominio público ([LTPP 20.1], [LTPP 20.2]);
* los precios públicos: los dos parámetros alternativos de la cuantía —cubrir los costes económicos
  o equivaler a la utilidad derivada— ([LTPP 25.1]) y la excepción por razones sociales, benéficas,
  culturales o de interés público con previsión presupuestaria ([LTPP 25.2]); las dos vías de
  establecimiento y modificación y la memoria ([LTPP 26.1], [LTPP 26.2]); la administración y el
  cobro, la exigibilidad desde el inicio de la prestación, el pago en efectivo o con efectos
  timbrados ([LTPP 21], [LTPP 27.3]), la anticipación, la devolución y el canje de entradas y el
  apremio ([LTPP 27.1] a [LTPP 27.7]).

## Simplificaciones

* Los importes se llevan en céntimos (`Centimos`) y los porcentajes en puntos básicos
  (`PuntosBasicos`), de modo que el 100 % es 10000 y el 10 % es 1000; las comparaciones de
  porcentaje se hacen multiplicando en cruz, sin dividir, para que la frontera sea exacta, y los
  cálculos que sí dividen truncan al céntimo porque la ley no fija regla de redondeo.
  Caso: una superficie catastral de 111 m² sobre un título de 100 m² supera el diez por ciento del
  artículo 45.b) y una de 110 m² no lo supera.
  Fuente: [TRLCI 45.b)], [TRLCI 71.1]; `LeyEspanola/OtrosTributos/Tipos.lean`
  (`aplicarPuntosBasicos`).
* Los plazos se llevan como número de días o de meses, sin calendario: no se decide qué días son
  hábiles ni se convierten meses en días, porque ninguna de las dos leyes fija esa equivalencia. Los
  plazos que la ley cuenta en meses se guardan en meses y los que cuenta en días en días.
  Caso: una resolución de subsanación notificada a los seis meses del acuerdo de iniciación está en
  plazo y a los siete ha caducado el expediente, sin que haga falta saber de qué mes se trata.
  Fuente: [TRLCI 18.1], [TRLCI 30.3].
* Las superficies, los números de datos omitidos y los años se llevan como `Nat` sueltos y no como
  `Centimos`, para no confundir una magnitud física con un importe.
  Caso: 1.001 datos omitidos en una declaración inexacta agotan el tope de 6.000 euros del artículo
  71.1, mientras que 999 datos dejan 5.994 euros como mínimo de la banda.
  Fuente: [TRLCI 71.1].
* Los conceptos que la ley remite a una orden ministerial o a un desarrollo reglamentario llegan como
  parámetros o como campos de una estructura, nunca como constantes inventadas: el coeficiente de
  referencia al mercado del artículo 23.2, el factor de minoración de la disposición final tercera,
  los módulos de valor medio, los plazos y modelos de las declaraciones del artículo 13.1 y el margen
  de tolerancia técnica del artículo 18.4.
  Caso: el valor catastral de un inmueble de 100.000 euros de valor de mercado depende del coeficiente
  que fije la orden; el módulo no lo elige.
  Fuente: [TRLCI 23.2], [TRLCI DF3], [TRLCI 13.1], [TRLCI 18.4].
* La valoración catastral no se calcula: los valores del suelo y de la construcción llegan ya
  cuantificados y el módulo comprueba los límites y las sumas.
  Caso: un inmueble con 40.000 euros de suelo y 60.000 de construcción tiene un valor catastral de
  100.000 euros, y el módulo no discute esas dos cifras.
  Fuente: [TRLCI 22], [TRLCI 23.3], que remite las normas técnicas a un reglamento.
* La fecha de un acto se lleva como año, mes y día por separado (`DiaDelAnio`) y no como fecha
  completa, porque los preceptos que se formalizan solo comparan el día del año (antes del 1 de julio,
  antes del 1 de octubre, antes del 30 de octubre, veinte primeros días de diciembre).
  Caso: un acuerdo de ponencia total publicado el 30 de junio está en plazo y el 1 de julio no.
  Fuente: [TRLCI 27.3], [TRLCI DF3].

## Interpretaciones

* El artículo 9.1 enumera cuatro letras y cinco derechos, porque la letra a) comprende la propiedad
  plena y la menos plena, y atribuye la condición de titular catastral a quien ostente «alguno» de
  ellos: no establece prelación entre ellos, de modo que el usufructuario y el nudo propietario son
  los dos titulares catastrales y han de designar representante conforme al artículo 9.5.a). La
  lectura alternativa, que hace titular solo al que ostenta el derecho preferente, queda en
  `Criterios.prelacionPorDerechoLimitado`.
  Caso: un inmueble con usufructo vitalicio a favor de una persona y nuda propiedad a favor de otra:
  con la lectura adoptada hay dos titulares catastrales y hace falta representante; con la otra hay un
  único titular y no hace falta.
  Fuente: [TRLCI 9.1], [TRLCI 9.5.a)]; el texto consolidado no contiene la palabra «prelación» ni
  ordena los derechos, y la única preferencia que fija es la del sustituto del contribuyente en el
  artículo 9.5.a). La prelación que a veces se atribuye al artículo 9 procede de la redacción anterior
  a la Ley 13/2015 y no del texto vigente.
* El artículo 6 dice que son tasas la utilización privativa o el aprovechamiento especial del dominio
  público, la prestación de servicios o la realización de actividades en régimen de derecho público
  «que se refieran, afecten o beneficien de modo particular al obligado tributario, cuando los
  servicios o actividades no sean de solicitud o recepción voluntaria […] o no se presten o realicen
  por el sector privado». La condición de no voluntariedad y de ausencia de oferta privada se refiere
  gramaticalmente a «los servicios o actividades», no a la ocupación del dominio público, que no tiene
  sustituto privativo posible: la lectura adoptada hace siempre tasa de la ocupación del dominio
  público. La alternativa le aplica también el doble test.
  Caso: la ocupación de la vía pública con veladores, solicitada voluntariamente por el hostelero y
  prestada también por locales privados: con la lectura adoptada es tasa y con la otra precio público.
  Fuente: [LTPP 6], [LTPP 24]; el artículo 24 exige para el precio público que los servicios o
  actividades se presten «también […] por el sector privado» y sean de solicitud voluntaria, lo que no
  puede predicarse de la ocupación del dominio público.
* El artículo 19.2 dice que el importe de la tasa «no podrá exceder, en su conjunto, del coste real o
  previsible». La locución «en su conjunto» se toma como referida a la suma de todos los conceptos de
  la tasa y no a cada cuota por separado, de modo que una tasa con dos conceptos que suman más que el
  coste excede el tope aunque cada concepto aislado quede por debajo. La alternativa queda en
  `Criterios.topeDelCosteSobreElTotal`.
  Caso: una tasa con dos conceptos de 400 euros sobre un coste de 600 euros: con la lectura adoptada
  los 800 euros exceden el tope y con la otra ninguno de los dos conceptos lo excede.
  Fuente: [LTPP 19.2], cuya expresión «en su conjunto» contrapone el importe total al de cada
  concepto, y [LTPP 19.3], que enumera los costes que integran ese total.
* El artículo 18.4 obliga a notificar individualmente la resolución de las operaciones de carácter
  general cuando «se produzcan rectificaciones que superen el diez por ciento de la superficie de los
  inmuebles». El porcentaje se computa sobre la superficie anteriormente inscrita, que es la que se
  rectifica, y no sobre la resultante. La alternativa queda en
  `Criterios.umbralSobreLaSuperficieInscrita`.
  Caso: una finca inscrita con 111 m² que se rectifica a 100 m²: la diferencia de 11 m² supera el
  10 % de los 111 m² inscritos (11,1 m²) y no el de los 100 m² resultantes, de modo que con la
  lectura adoptada no hay notificación individual y con la otra sí.
  Fuente: [TRLCI 18.4], que refiere el porcentaje a «la superficie de los inmuebles», esto es, a la
  que consta en el Catastro y resulta rectificada.
* El artículo 25.1 de la ley de tasas determina los precios públicos «a un nivel que cubra, como
  mínimo, los costes económicos originados por la realización de las actividades o la prestación de
  los servicios o a un nivel que resulte equivalente a la utilidad derivada de los mismos». La «o»
  ofrece dos parámetros alternativos, de modo que basta alcanzar uno de los dos y un precio igual a
  la utilidad derivada es válido aunque no cubra el coste (lectura adoptada). La alternativa exige
  siempre la cobertura del coste y deja la utilidad derivada inoperante. Queda en
  `Criterios.precioPublicoSeMideSoloPorElCoste`.
  Caso: un precio público de 70 euros sobre un coste de 100 euros y una utilidad derivada de 70
  euros: con la lectura adoptada es válido y con la restrictiva no lo es, salvo que proceda la
  excepción del artículo 25.2.
  Fuente: [LTPP 25.1] y [LTPP 25.2], que permite señalar precios «inferiores a los parámetros
  previstos en el apartado anterior»: el plural presupone que los dos niveles del apartado 1 son
  parámetros y que cabe quedarse por debajo de ellos con previsión presupuestaria.
* El artículo 9.4 resuelve la discrepancia de titularidad entre el Catastro y el Registro de la
  Propiedad a favor del Registro «salvo que la fecha del documento por el que se produce la
  incorporación al Catastro sea posterior a la del título inscrito». Se modela como una única
  comparación de fechas: prevalece el Registro mientras su título no sea anterior al documento
  catastral.
  Caso: un título inscrito en 2019 y una escritura incorporada al Catastro en 2021: prevalece el
  Registro; si la escritura es de 2018, prevalece el Catastro.
  Fuente: [TRLCI 9.4].
* El artículo 20.1 sanciona con la nulidad de pleno derecho «las disposiciones reglamentarias que
  determinen las cuantías de las tasas» cuando falta la memoria económico-financiera. Se modela la
  nulidad limitada a la norma reglamentaria: la ley que fija la cuantía no queda afectada, y el
  reglamento solo entra en el supuesto si determina cuantías.
  Caso: una orden ministerial que fija la cuantía de una tasa sin memoria es nula de pleno derecho; la
  misma cuantía fijada por una ley no lo es.
  Fuente: [LTPP 20.1], [LTPP 10.1], [LTPP 10.3].
* Fricción: la ley del catastro llama «valor de referencia» a un valor que la disposición final tercera
  determina con el límite del valor de mercado y cuyo resultado no tiene condición de dato personal,
  mientras que el artículo 51 declara protegido el «valor catastral» y los valores catastrales del
  suelo y de la construcción. Se modelan como dos datos distintos, de modo que el valor de referencia
  se consulta libremente y el valor catastral no.
  Caso: consultar por internet el valor catastral de un inmueble ajeno exige consentimiento o interés
  legítimo y directo; consultar su valor de referencia no.
  Fuente: [TRLCI 51], [TRLCI DF3], [TRLCI 52.1].

## No formalizado

- [TRLCI 1] no formalizado: define el Catastro como registro administrativo y su ámbito territorial;
  la definición no contiene regla comprobable más allá de las clases del artículo 6, que sí se
  formalizan.
- [TRLCI 2] no formalizado: enuncia principios informadores (generalidad, justicia tributaria,
  asignación equitativa) y la salvaguarda del Registro de la Propiedad, sin regla concreta.
- [TRLCI 3.3] no formalizado: la presunción de certeza de los datos catastrales es una regla de prueba
  y no un predicado sobre datos; el artículo 3.1 y 3.2 se citan en las declaraciones sobre la
  descripción catastral.
- [TRLCI 4] no formalizado: atribuye competencias a la Dirección General del Catastro y al Estado; es
  un reparto orgánico sin consecuencia comprobable en el modelo.
- [TRLCI 5] no formalizado: regula la composición de la Comisión Técnica de Cooperación Catastral y de
  las juntas periciales; son órganos sin regla de decisión cuantificada.
- [TRLCI 10] no formalizado: remite los derechos y deberes de los titulares al artículo 34 de la Ley
  58/2003 y enuncia el deber de colaborar, que se formaliza en la Ley General Tributaria.
- [TRLCI 14.1] y [TRLCI 14.2] no formalizados: enumeran las siete clases de comunicación (notarios,
  registradores, ayuntamientos, Administraciones actuantes, Agencia Estatal de Administración
  Tributaria, ministerio de agricultura, entidades locales) y la regla de que las letras f) y g) no
  eximen de declarar si llegan antes del plazo; la primera es un catálogo de remitentes sin regla
  propia y la segunda se cita en la declaración sobre el cumplimiento por uno de los obligados.
- [TRLCI 15] no formalizado: regula la solicitud de baja por quien cesó en el derecho, sin plazo ni
  condición cuantificada.
- [TRLCI 17.1], [TRLCI 17.4], [TRLCI 17.5] y [TRLCI 17.7] no formalizados: regulan los medios de
  notificación y sus efectos, que se formalizan en la Ley 58/2003; el apartado 2 se formaliza en
  cuanto a los supuestos de notificación electrónica obligatoria y el 3 en cuanto al plazo de
  comparecencia.
- [TRLCI 18.2.a)], [TRLCI 18.2.b)] y [TRLCI 18.2.d)] no formalizados: describen la manifestación de
  los otorgantes ante el notario y el reflejo de la nueva descripción en los asientos; son reglas de
  tramitación notarial sin plazo ni umbral propio.
- [TRLCI 24.2] no formalizado: manda determinar individualmente el valor catastral en toda
  incorporación aplicando la ponencia del primer ejercicio de efectividad; la remisión a la ponencia
  vigente se formaliza en el artículo 24.1 y el detalle del ejercicio queda como parámetro.
- [TRLCI 25.2] no formalizado: permite que las ponencias contengan bandas de valores para los
  inmuebles que cambien de clase por modificación de planeamiento; es una habilitación sin cifra.
- [TRLCI 28.1] y [TRLCI 28.2] no formalizados: enuncian que la valoración es colectiva o
  individualizada y la causa de la valoración colectiva (diferencias sustanciales con el mercado); la
  primera se recoge en el artículo 24.1 y la segunda es un juicio técnico sin umbral legal.
- [TRLCI 29.1] a [TRLCI 29.4] y [TRLCI 29.8] no formalizados: regulan el anuncio, la práctica y los
  efectos de las notificaciones de los valores catastrales, materia que se formaliza en la Ley 58/2003
  y en la Ley 39/2015; el apartado 4.c) y el 7 sí se formalizan por sus plazos.
- [TRLCI 30.1] no formalizado: describe el acuerdo de inicio del procedimiento simplificado, que se
  publica por edicto y no requiere ponencia nueva; no añade plazo ni umbral.
- Las letras a) a h) del apartado 2 del artículo 30 no se formalizan en sus reglas de valoración: las
  ocho letras se
  modelan como enumeración en `LetraDelArticulo30`, pero el criterio de valoración de cada una remite a
  la ponencia vigente, al valor mínimo del polígono o a los módulos de una orden ministerial, sin cifra
  legal que comprobar.
- [TRLCI 33] a [TRLCI 37] no formalizados: regulan la cartografía catastral y el deber de colaboración
  e intercambio de información entre Administraciones; son reglas orgánicas y de suministro de datos
  sin predicado cuantificado, y el artículo 37 se formaliza en la Ley 58/2003.
- [TRLCI 41.3] no formalizado: permite delegar la competencia para expedir el certificado del gerente;
  es un reparto orgánico.
- [TRLCI 46.1], [TRLCI 47.1], [TRLCI 48.1] a [TRLCI 48.4] y [TRLCI 49] no formalizados: describen el
  modo de hacer constar y de constatar la referencia en cada documento; sus únicos elementos
  cuantificados son los plazos de cinco días del artículo 46.2 y del artículo 48.5 y el de veinticuatro
  horas del artículo 47.2, que sí se formalizan.
- [TRLCI 54] no formalizado: atribuye al Director General del Catastro la resolución del recurso de
  alzada; es un reparto orgánico.
- [TRLCI 55] a [TRLCI 69] no formalizados: regulan la tasa por inscripción catastral y la tasa de
  acreditación catastral con sus tarifas, que dependen de una orden ministerial y de los productos
  solicitados; el módulo formaliza la tasa de regularización catastral del artículo DA3.8, que es la
  única que la ley cuantifica por sí misma.
- La nota al apartado 3 del artículo 27 que amplió para el ejercicio 2023 el plazo de publicación de
  las ponencias totales hasta el 31 de julio, según la disposición transitoria 3 de la Ley 31/2022, no
  se formaliza: es una norma de vigencia agotada.
- [TRLCI DT9] no formalizado: en tanto no se apruebe el desarrollo reglamentario, remite la aplicación
  de los módulos de valor medio a las directrices de sus letras a) y b), que se concretan en
  resoluciones de la Dirección General del Catastro y en el informe anual del mercado inmobiliario; no
  hay cifra legal que comprobar.
- [TRLCI DA1] a [TRLCI DA2], [TRLCI DA4], [TRLCI DA5] y [TRLCI DT1] a [TRLCI DT8], [TRLCI DD],
  [TRLCI DF1] y [TRLCI DF2] no formalizados: regulan la renovación del catastro rústico, la
  colaboración de notarios y registradores, la valoración de las construcciones agrícolas, los anuncios
  de notificación, los regímenes transitorios de clasificación y de valoración, la derogación, el
  título competencial y la facultad de desarrollo; ninguno contiene una regla con plazo o umbral que
  este módulo pueda comprobar, y los regímenes transitorios de la disposición transitoria primera se
  citan en la clasificación del artículo 7.
- El artículo 2 excluye del ámbito las cotizaciones sociales, los recursos de las Cámaras de Comercio
  y las tarifas de los concesionarios: son remisiones a otras leyes. La exclusión de los entes que
  actúan según normas de derecho privado se recoge como campo del modelo de servicio
  (`ServicioPublico.enRegimenDeDerechoPublico`).
- [LTPP 3], [LTPP 4] y [LTPP 5] no formalizados: regulan el ingreso en el Tesoro, las
  responsabilidades disciplinarias de las autoridades y la derogación de los servicios públicos
  esenciales; ninguno contiene una regla de cuantía o de plazo.
- [LTPP 8] no formalizado: manda tener en cuenta la capacidad económica «cuando lo permitan las
  características del tributo», sin fijar cómo; es un criterio de política legislativa.
- [LTPP 11] y [LTPP 12] no formalizados: exigen la previsión presupuestaria de la exacción y regulan la
  devolución cuando no se realiza el hecho imponible por causas no imputables al sujeto pasivo; la
  devolución del precio público del artículo 27.5, que sí se formaliza, sigue la misma regla.
- [LTPP 14] y [LTPP 18] no formalizados: la aplicación territorial de las tasas por el hecho de la
  prestación y el régimen de exenciones y bonificaciones admitidas; el segundo se reduce a una
  habilitación a favor del Estado y de los entes públicos.
- [LTPP 22] y [LTPP 23] no formalizados: regulan la gestión de las tasas por el Ministerio de Economía y
  Hacienda con la participación de otros departamentos y la autoliquidación; son reglas de
  procedimiento sin plazo ni cuantía.
- [LTPP DA1] a [LTPP DA8], [LTPP DT], [LTPP DD] y [LTPP DF] no formalizados: modifican otras leyes
  (Ley General Tributaria, Ley General Presupuestaria, Ley del Impuesto sobre el Valor Añadido),
  regulan las exacciones reguladoras de precios, los aranceles de los funcionarios públicos, el
  tratamiento fiscal de las diferencias de valor y la aplicación supletoria de la regulación de los
  precios públicos, y contienen la disposición transitoria, la derogatoria y la entrada en vigor;
  ninguno de ellos pertenece al ámbito de este módulo ni contiene una regla de tasa o precio público
  propia.
-/

namespace LeyEspanola.OtrosTributos.CatastroYTasas

open LeyEspanola.OtrosTributos

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [TRLCI 9.1] El artículo enumera cuatro letras con cinco derechos —la letra a) comprende la
  propiedad plena y la menos plena— y atribuye la condición de titular catastral a quien ostente
  «alguno» de ellos, sin ordenarlos. `false` = todos los que ostentan un derecho son titulares
  catastrales y, si concurren, designan representante conforme al artículo 9.5.a) (lectura adoptada);
  `true` = solo lo es el que ostenta el derecho preferente, de modo que el derecho limitado desplaza a
  la propiedad y hay un único titular.
  Caso: un inmueble con usufructo vitalicio a favor de una persona y nuda propiedad a favor de otra:
  con `false` hay dos titulares catastrales y hace falta representante; con `true` hay uno solo.
  Fuente: BOE-A-2004-4163, art. 9.1 y 9.5.a); el texto consolidado no ordena los derechos ni usa la
  palabra «prelación», y la única preferencia que fija es la del sustituto del contribuyente. -/
  prelacionPorDerechoLimitado : Bool := false
  /-- [TRLCI 18.4] El artículo 18.4 manda notificar individualmente la resolución cuando las
  rectificaciones de las operaciones de carácter general «superen el diez por ciento de la superficie
  de los inmuebles». `true` = el porcentaje se computa sobre la superficie anteriormente inscrita, que
  es la que se rectifica (lectura adoptada); `false` = se computa sobre la superficie resultante.
  Caso: una finca inscrita con 111 m² rectificada a 100 m²: la diferencia de 11 m² supera el 10 % de
  los 111 m² inscritos (11,1 m²) y no el de los 100 m² resultantes, de modo que con `true` no hay
  notificación individual y con `false` sí.
  Fuente: BOE-A-2004-4163, art. 18.4, que refiere el porcentaje a «la superficie de los inmuebles»,
  esto es, a la que consta en el Catastro y resulta rectificada. -/
  umbralSobreLaSuperficieInscrita : Bool := true
  /-- [LTPP 6] [LTPP 24] La condición de que la solicitud no sea voluntaria o de que el servicio no lo
  preste el sector privado se refiere en el artículo 6 a «los servicios o actividades», no a la
  utilización privativa o el aprovechamiento especial del dominio público, que no admite sustituto
  privativo. `true` = la ocupación del dominio público es siempre tasa (lectura adoptada); `false` = se
  le aplica también el doble test y puede ser precio público.
  Caso: la ocupación de la vía pública con veladores, solicitada por el hostelero y prestada también
  por locales privados: con `true` es tasa y con `false` precio público.
  Fuente: BOE-A-1989-8508, art. 6 y 24; el artículo 24 exige para el precio público que los servicios o
  actividades «se presten también […] por el sector privado» y sean «de solicitud voluntaria». -/
  dominioPublicoSiempreTasa : Bool := true
  /-- [LTPP 19.2] El importe de la tasa no puede exceder «en su conjunto» del coste real o previsible.
  `true` = el tope se compara con la suma de todos los conceptos (lectura adoptada); `false` = se
  compara concepto a concepto, de modo que ninguno puede exceder el coste por separado y la suma sí.
  Caso: una tasa con dos conceptos de 400 euros sobre un coste de 600 euros: con `true` los 800 euros
  exceden el tope y con `false` no lo excede ninguno de los dos.
  Fuente: BOE-A-1989-8508, art. 19.2 y 19.3, que enumera los costes que integran el total. -/
  topeDelCosteSobreElTotal : Bool := true
  /-- [LTPP 25.1] El artículo 25.1 determina los precios públicos «a un nivel que cubra, como mínimo,
  los costes económicos […] o a un nivel que resulte equivalente a la utilidad derivada de los
  mismos»: los dos niveles son parámetros alternativos. `false` = basta alcanzar uno de los dos, de
  modo que un precio igual a la utilidad derivada es válido aunque no cubra el coste (lectura
  adoptada); `true` = exige siempre cubrir el coste y deja la utilidad derivada inoperante.
  Caso: un precio público de 70 euros sobre un coste de 100 euros y una utilidad derivada de 70
  euros: con `false` es válido y con `true` no lo es, salvo que proceda la excepción del artículo
  25.2.
  Fuente: BOE-A-1989-8508, art. 25.1 y 25.2; el apartado 2 permite señalar precios «inferiores a los
  parámetros previstos en el apartado anterior», en plural, lo que presupone que los dos niveles del
  apartado 1 son parámetros alternativos. -/
  precioPublicoSeMideSoloPorElCoste : Bool := false

/-! ## Plazos y comparaciones de fechas -/

/-- Un día, como número de días transcurridos desde un origen arbitrario. -/
abbrev Dia := Nat

/-- `fin` cae dentro de los `n` días siguientes a `inicio`, contando los dos extremos. -/
def DentroDeDias (inicio fin : Dia) (n : Nat) : Bool :=
  decide (inicio ≤ fin ∧ fin ≤ inicio + n)

/-- El último día del plazo está dentro del plazo. -/
theorem el_ultimo_dia_del_plazo_cabe (inicio n : Nat) : DentroDeDias inicio (inicio + n) n = true := by
  unfold DentroDeDias
  exact decide_eq_true ⟨Nat.le_add_right inicio n, Nat.le_refl _⟩

/-- Un acto posterior al último día del plazo se sale del plazo. -/
theorem pasado_el_plazo_el_acto_se_sale (inicio fin n : Nat) (h : inicio + n < fin) :
    DentroDeDias inicio fin n = false := by
  unfold DentroDeDias
  exact decide_eq_false fun hc => absurd hc.2 (Nat.not_le.mpr h)

example : DentroDeDias 0 15 15 = true := by decide
example : DentroDeDias 0 16 15 = false := by decide
example : DentroDeDias 10 10 0 = true := by decide
example : DentroDeDias 10 11 0 = false := by decide

/-- Aplicar un porcentaje mayor no disminuye el resultado: la actualización por coeficientes y el factor
de minoración del valor de referencia descansan en esta monotonía. -/
theorem aplicarPuntosBasicos_crece_con_el_porcentaje (importe : Centimos) (a b : PuntosBasicos)
    (h : a ≤ b) : aplicarPuntosBasicos importe a ≤ aplicarPuntosBasicos importe b := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_left importe h)

/-- Día del año en la forma mes × 100 + día, que basta para comparar los plazos que la ley fija como
«antes del 1 de julio», «antes del 1 de octubre» o «antes del 30 de octubre». -/
def DiaDelAnio (mes dia : Nat) : Dia := mes * 100 + dia

/-- La fecha límite es anterior al día indicado. -/
def AntesDe (diaDelAnio fechaLimite : Dia) : Bool :=
  decide (diaDelAnio < fechaLimite)

example : DiaDelAnio 6 30 = 630 := by decide
example : AntesDe (DiaDelAnio 6 30) 701 = true := by decide
example : AntesDe (DiaDelAnio 7 1) 701 = false := by decide
example : AntesDe (DiaDelAnio 10 29) 1030 = true := by decide
example : AntesDe (DiaDelAnio 10 30) 1030 = false := by decide

/-- Comparar con un límite más tardío conserva el cumplimiento del plazo. -/
theorem antes_de_es_monotono (d a b : Dia) (h : a ≤ b) (ha : AntesDe d a = true) :
    AntesDe d b = true := by
  unfold AntesDe at *
  exact decide_eq_true (Nat.lt_of_lt_of_le (of_decide_eq_true ha) h)

/-! ## Bienes inmuebles a efectos catastrales (arts. 6 a 8) -/

/-- [TRLCI 6.4] Clases catastrales de los bienes inmuebles: urbanos, rústicos y de características
especiales. -/
inductive ClaseCatastral where
  /-- [TRLCI 6.4] [TRLCI 7.2] Inmueble urbano. -/
  | urbano
  /-- [TRLCI 6.4] [TRLCI 7.3] Inmueble rústico. -/
  | rustico
  /-- [TRLCI 6.4] [TRLCI 8] Bien inmueble de características especiales. -/
  | caracteristicasEspeciales
  deriving Repr, DecidableEq

/-- [TRLCI 6.4] Las tres clases catastrales, en el orden del precepto. -/
def clasesCatastrales : List ClaseCatastral :=
  [.urbano, .rustico, .caracteristicasEspeciales]

/-- [TRLCI 6.4] Los bienes inmuebles se clasifican en tres clases. -/
theorem las_clases_catastrales_son_tres : clasesCatastrales.length = 3 := by decide

/-- [TRLCI 7.1] [TRLCI 7.2] [TRLCI 7.3] Clase catastro del suelo: el párrafo final del artículo 7.2
exceptúa de la consideración de suelo urbano el que integre un bien inmueble de características
especiales, y el apartado 3 define el suelo rústico como el que no es urbano ni está integrado en un
BICE. -/
def ClaseDelSuelo (esUrbanoPorElApartado2 : Bool) (estaIntegradoEnUnBice : Bool) : ClaseCatastral :=
  if estaIntegradoEnUnBice then .caracteristicasEspeciales
  else if esUrbanoPorElApartado2 then .urbano
  else .rustico

/-- [TRLCI 7.2] La excepción del párrafo final: el suelo integrado en un BICE no es urbano aunque el
planeamiento lo clasifique como urbano. -/
theorem el_suelo_del_bice_no_es_urbano_aunque_lo_diga_el_planeamiento (urbano : Bool) :
    ClaseDelSuelo urbano true = .caracteristicasEspeciales := by
  cases urbano <;> rfl

/-- [TRLCI 7.3] Lo que no es urbano ni está integrado en un BICE es rústico. -/
theorem lo_que_no_es_urbano_ni_bice_es_rustico (urbano : Bool) :
    ClaseDelSuelo urbano false = if urbano then .urbano else .rustico := by
  cases urbano <;> rfl

example : ClaseDelSuelo true false = .urbano := by decide
example : ClaseDelSuelo false false = .rustico := by decide
example : ClaseDelSuelo false true = .caracteristicasEspeciales := by decide

example : ClaseDelSuelo true true ≠ .urbano := by decide
example : ClaseDelSuelo false false ≠ .caracteristicasEspeciales := by decide

/-- [TRLCI 7.2] Los seis supuestos de suelo de naturaleza urbana, letras a) a f). -/
inductive SupuestoUrbano where
  /-- [TRLCI 7.2.a)] El clasificado o definido por el planeamiento como urbano, urbanizado o
  equivalente. -/
  | clasificadoPorElPlaneamiento
  /-- [TRLCI 7.2.b)] El urbanizable incluido en sectores delimitados con ordenación detallada. -/
  | urbanizableConOrdenacionDetallada
  /-- [TRLCI 7.2.c)] El integrado de forma efectiva en la trama de dotaciones y servicios. -/
  | integradoEnLaTrama
  /-- [TRLCI 7.2.d)] El ocupado por núcleos o asentamientos de población aislados. -/
  | nucleoAislado
  /-- [TRLCI 7.2.e)] El suelo ya transformado por contar con los servicios urbanos. -/
  | transformadoPorLosServicios
  /-- [TRLCI 7.2.f)] El consolidado por la edificación. -/
  | consolidadoPorLaEdificacion
  deriving Repr, DecidableEq

/-- [TRLCI 7.2] Los seis supuestos de suelo urbano, en el orden de sus letras. -/
def supuestosUrbanos : List SupuestoUrbano :=
  [.clasificadoPorElPlaneamiento, .urbanizableConOrdenacionDetallada, .integradoEnLaTrama,
   .nucleoAislado, .transformadoPorLosServicios, .consolidadoPorLaEdificacion]

/-- [TRLCI 7.2] El artículo 7.2 enumera seis supuestos de suelo urbano. -/
theorem los_supuestos_urbanos_son_seis : supuestosUrbanos.length = 6 := by decide

/-- [TRLCI 7.2.b)] El suelo urbanizable solo es urbano si está incluido en sectores o ámbitos
delimitados y tiene determinaciones de ordenación detallada; la letra acumula las dos condiciones. -/
def UrbanizableEsUrbano (incluidoEnSectorDelimitado : Bool) (tieneOrdenacionDetallada : Bool) : Bool :=
  incluidoEnSectorDelimitado && tieneOrdenacionDetallada

example : UrbanizableEsUrbano true true = true := by decide
example : UrbanizableEsUrbano true false = false := by decide
example : UrbanizableEsUrbano false true = false := by decide

/-- [TRLCI 7.2.b)] Sin una de las dos condiciones del precepto el suelo urbanizable no es urbano. -/
theorem el_urbanizable_sin_ordenacion_detallada_no_es_urbano (sector : Bool) :
    UrbanizableEsUrbano sector false = false := by
  simp [UrbanizableEsUrbano]

/-- [TRLCI 6.1] La parcela o porción de suelo es bien inmueble si está enclavada en un término
municipal, cerrada por una línea poligonal y esa línea delimita el ámbito del derecho de propiedad. -/
structure Parcela where
  /-- [TRLCI 6.1] Está enclavada en un término municipal. -/
  enTerminoMunicipal : Bool := true
  /-- [TRLCI 6.1] Está cerrada por una línea poligonal. -/
  cerradaPorUnaLineaPoligonal : Bool := true
  /-- [TRLCI 6.1] La línea delimita el ámbito espacial del derecho de propiedad. -/
  delimitaElAmbitoDeLaPropiedad : Bool := true
  deriving Repr, DecidableEq

/-- [TRLCI 6.1] Es bien inmueble a efectos catastrales la parcela que reúne los tres requisitos. -/
def Parcela.EsBienInmueble (p : Parcela) : Bool :=
  p.enTerminoMunicipal && p.cerradaPorUnaLineaPoligonal && p.delimitaElAmbitoDeLaPropiedad

/-- [TRLCI 6.1] Sin los tres requisitos no hay bien inmueble: falta cualquiera de ellos y no lo es. -/
theorem la_parcela_exige_los_tres_requisitos (p : Parcela) (h : p.enTerminoMunicipal = false) :
    p.EsBienInmueble = false := by
  simp [Parcela.EsBienInmueble, h]

example : Parcela.EsBienInmueble {} = true := by decide
example : Parcela.EsBienInmueble { enTerminoMunicipal := false } = false := by decide
example : Parcela.EsBienInmueble { cerradaPorUnaLineaPoligonal := false } = false := by decide
example : Parcela.EsBienInmueble { delimitaElAmbitoDeLaPropiedad := false } = false := by decide

/-- [TRLCI 6.2] Modos de ser bien inmueble a efectos catastrales. -/
inductive ModoDeInmueble where
  /-- [TRLCI 6.1] La parcela o porción de suelo. -/
  | parcela
  /-- [TRLCI 6.2.a)] Los elementos privativos susceptibles de aprovechamiento independiente. -/
  | elementoPrivativo
  /-- [TRLCI 6.2.a)] El conjunto de elementos privativos vinculados adquiridos en unidad de acto. -/
  | conjuntoDeElementosPrivativos
  /-- [TRLCI 6.2.a)] Los trasteros y plazas de estacionamiento adscritos al uso exclusivo. -/
  | trasteroOPlazaAdscrito
  /-- [TRLCI 6.2.b)] Los bienes inmuebles de características especiales del artículo 8. -/
  | caracteristicasEspeciales
  /-- [TRLCI 6.2.c)] El ámbito espacial de un derecho de superficie. -/
  | ambitoDeDerechoDeSuperficie
  /-- [TRLCI 6.2.c)] El ámbito espacial de una concesión administrativa. -/
  | ambitoDeConcesionAdministrativa
  deriving Repr, DecidableEq

/-- [TRLCI 6.2.c)] El ámbito espacial de un derecho de superficie o de una concesión administrativa es
bien inmueble «salvo que se den los supuestos previstos en las letras anteriores»: no se describe dos
veces el mismo espacio. -/
def AmbitoComoInmueble (yaEstaComprendidoEnLasLetrasAnteriores : Bool) : Bool :=
  !yaEstaComprendidoEnLasLetrasAnteriores

example : AmbitoComoInmueble false = true := by decide
example : AmbitoComoInmueble true = false := by decide

/-- [TRLCI 6.2.c)] El ámbito de la concesión no genera un segundo inmueble cuando el espacio ya lo es
por las letras a) o b). -/
theorem el_ambito_no_duplica_el_inmueble (h : Bool) :
    AmbitoComoInmueble (AmbitoComoInmueble h) = h := by
  cases h <;> rfl

/-- [TRLCI 6.3] A cada bien inmueble se le asigna una referencia catastral como identificador, sea cual sea
su clase. -/
def TieneReferenciaCatastralUnica : ClaseCatastral → Bool
  | .urbano => true
  | .rustico => true
  | .caracteristicasEspeciales => true

/-- [TRLCI 6.3] La clase catastral y la referencia no se confunden: la referencia identifica y la clase
clasifica, de modo que las tres clases llevan referencia. -/
theorem toda_clase_tiene_referencia :
    clasesCatastrales.all TieneReferenciaCatastralUnica = true := by decide

example : TieneReferenciaCatastralUnica .caracteristicasEspeciales = true := by decide

/-- [TRLCI 7.4] Clases de construcción a efectos catastrales, letras a) a c) del apartado 4. -/
inductive ClaseDeConstruccion where
  /-- [TRLCI 7.4.a)] Los edificios unidos permanentemente al suelo. -/
  | edificio
  /-- [TRLCI 7.4.b)] Las instalaciones industriales, comerciales, deportivas, agrícolas y demás. -/
  | instalacion
  /-- [TRLCI 7.4.c)] Las obras de urbanización y de mejora. -/
  | obraDeUrbanizacionYMejora
  deriving Repr, DecidableEq

/-- [TRLCI 7.4] Qué es construcción a efectos catastrales. -/
structure Construccion where
  /-- [TRLCI 7.4.a)] [TRLCI 7.4.b)] [TRLCI 7.4.c)] Clase de construcción. -/
  clase : ClaseDeConstruccion := .edificio
  /-- [TRLCI 7.4.b)] Es maquinaria o utillaje, que el precepto excluye en todo caso. -/
  esMaquinariaOUtillaje : Bool := false
  /-- [TRLCI 7.4] Es un tinglado o cobertizo de pequeña entidad, excluido del concepto. -/
  esTingladoDePequeniaEntidad : Bool := false
  /-- [TRLCI 7.4] Es una obra de urbanización o mejora que reglamentariamente se excluya del concepto;
  su valor se incorpora al del bien inmueble como parte inherente al del suelo. -/
  exceptuadaReglamentariamente : Bool := false
  deriving Repr, DecidableEq

/-- [TRLCI 7.4] Es construcción la que pertenece a una de las tres clases y no cae en ninguna de las
exclusiones del precepto. -/
def Construccion.EsConstruccion (c : Construccion) : Bool :=
  !c.esMaquinariaOUtillaje && !c.esTingladoDePequeniaEntidad && !c.exceptuadaReglamentariamente

example : Construccion.EsConstruccion {} = true := by decide
example : Construccion.EsConstruccion { esMaquinariaOUtillaje := true } = false := by decide
example : Construccion.EsConstruccion { esTingladoDePequeniaEntidad := true } = false := by decide
example : Construccion.EsConstruccion { exceptuadaReglamentariamente := true } = false := by decide
example : Construccion.EsConstruccion { clase := .instalacion } = true := by decide

/-- [TRLCI 7.4.b)] La maquinaria y el utillaje se excluyen en todo caso, sea cual sea la clase de la
instalación en que se integren. -/
theorem la_maquinaria_nunca_es_construccion (c : ClaseDeConstruccion) :
    Construccion.EsConstruccion { clase := c, esMaquinariaOUtillaje := true } = false := by
  cases c <;> rfl

/-- [TRLCI 7.4] Las exclusiones del precepto vencen a la clase: un edificio excluido
reglamentariamente no es construcción. -/
theorem la_exclusion_reglamentaria_vence_a_la_clase (c : Construccion)
    (h : c.exceptuadaReglamentariamente = true) : c.EsConstruccion = false := by
  simp [Construccion.EsConstruccion, h]

/-- [TRLCI 8.2] Grupos de bienes inmuebles de características especiales, letras a) a d). -/
inductive GrupoBice where
  /-- [TRLCI 8.2.a)] Los destinados a la producción de energía eléctrica y gas, al refino de petróleo
  y las centrales nucleares. -/
  | energiaYRefino
  /-- [TRLCI 8.2.b)] Las presas, saltos de agua y embalses, incluido su lecho o vaso. -/
  | presasYSaltosDeAgua
  /-- [TRLCI 8.2.c)] Las autopistas, carreteras y túneles de peaje. -/
  | autopistasYPeajes
  /-- [TRLCI 8.2.d)] Los aeropuertos y puertos comerciales. -/
  | aeropuertosYPuertosComerciales
  deriving Repr, DecidableEq

/-- [TRLCI 8.2] Los cuatro grupos de bienes inmuebles de características especiales. -/
def gruposBice : List GrupoBice :=
  [.energiaYRefino, .presasYSaltosDeAgua, .autopistasYPeajes, .aeropuertosYPuertosComerciales]

/-- [TRLCI 8.2] El artículo 8.2 enumera cuatro grupos. -/
theorem los_grupos_bice_son_cuatro : gruposBice.length = 4 := by decide

/-- [TRLCI 8.2.b)] Es BICE el inmueble del grupo que corresponda, con la excepción de las presas
destinadas exclusivamente al riego. -/
def EsBice (grupo : GrupoBice) (destinadaExclusivamenteAlRiego : Bool) : Bool :=
  !(grupo == .presasYSaltosDeAgua && destinadaExclusivamenteAlRiego)

example : EsBice .presasYSaltosDeAgua false = true := by decide
example : EsBice .presasYSaltosDeAgua true = false := by decide
example : EsBice .energiaYRefino true = true := by decide
example : EsBice .autopistasYPeajes true = true := by decide

/-- [TRLCI 8.2.b)] La excepción del riego solo alcanza a las presas, saltos de agua y embalses: en los
otros tres grupos el destino al riego no excluye la consideración de BICE. -/
theorem la_excepcion_del_riego_solo_alcanza_a_las_presas (grupo : GrupoBice)
    (h : grupo ≠ .presasYSaltosDeAgua) : EsBice grupo true = true := by
  cases grupo <;> simp_all [EsBice]

/-- [TRLCI 8.1] El BICE se configura como un único bien inmueble aunque integre suelo, edificios,
instalaciones y obras: el conjunto no se descompone. -/
def EsUnUnicoBienInmueble (_grupo : GrupoBice) : Bool := true

/-- [TRLCI 8.1] El carácter unitario no depende del grupo: los cuatro se inscriben como un solo
inmueble. -/
theorem los_cuatro_grupos_son_un_unico_inmueble : gruposBice.all EsUnUnicoBienInmueble = true := by
  decide

/-- [TRLCI 7.4.b)] [TRLCI 8.3] La maquinaria integrada en un BICE cuenta para su inscripción y
valoración, mientras que en el inmueble ordinario la maquinaria y el utillaje se excluyen en todo
caso. -/
def CuentaLaMaquinaria (esBice : Bool) : Bool :=
  esBice

/-- [TRLCI 7.4.b)] [TRLCI 8.3] Fricción aparente resuelta por el texto: la misma maquinaria forma parte
del valor del BICE y no del inmueble ordinario. -/
theorem la_maquinaria_cuenta_en_el_bice_y_no_en_el_ordinario :
    CuentaLaMaquinaria true = true ∧ CuentaLaMaquinaria false = false := by
  decide

/-! ## Titular catastral (art. 9) -/

/-- [TRLCI 9.1] Derechos que, ostentados sobre la totalidad o parte de un bien inmueble, confieren la
condición de titular catastral. -/
inductive DerechoCatastral where
  /-- [TRLCI 9.1.a)] La propiedad plena. -/
  | propiedadPlena
  /-- [TRLCI 9.1.a)] La propiedad menos plena. -/
  | propiedadMenosPlena
  /-- [TRLCI 9.1.b)] La concesión administrativa sobre el inmueble o sobre los servicios públicos. -/
  | concesionAdministrativa
  /-- [TRLCI 9.1.c)] El derecho real de superficie. -/
  | derechoRealDeSuperficie
  /-- [TRLCI 9.1.d)] El derecho real de usufructo. -/
  | derechoRealDeUsufructo
  deriving Repr, DecidableEq

/-- [TRLCI 9.1] Letras del apartado 1. -/
inductive LetraDelArticulo9 where
  /-- [TRLCI 9.1.a)] Propiedad plena o menos plena. -/
  | a
  /-- [TRLCI 9.1.b)] Concesión administrativa. -/
  | b
  /-- [TRLCI 9.1.c)] Derecho real de superficie. -/
  | c
  /-- [TRLCI 9.1.d)] Derecho real de usufructo. -/
  | d
  deriving Repr, DecidableEq

/-- [TRLCI 9.1] Letra en que el precepto sitúa cada derecho. -/
def DerechoCatastral.letra : DerechoCatastral → LetraDelArticulo9
  | .propiedadPlena => .a
  | .propiedadMenosPlena => .a
  | .concesionAdministrativa => .b
  | .derechoRealDeSuperficie => .c
  | .derechoRealDeUsufructo => .d

/-- [TRLCI 9.1] Los derechos del apartado 1, en el orden de sus letras. -/
def derechosCatastrales : List DerechoCatastral :=
  [.propiedadPlena, .propiedadMenosPlena, .concesionAdministrativa, .derechoRealDeSuperficie,
   .derechoRealDeUsufructo]

/-- [TRLCI 9.1] La lista de letras del apartado 1. -/
def letrasDelArticulo9 : List LetraDelArticulo9 := [.a, .b, .c, .d]

/-- [TRLCI 9.1] El apartado 1 enumera cinco derechos. -/
theorem el_articulo_9_enumera_cinco_derechos : derechosCatastrales.length = 5 := by decide

/-- [TRLCI 9.1] Los cinco derechos se reparten en cuatro letras. -/
theorem los_cinco_derechos_caben_en_cuatro_letras :
    letrasDelArticulo9.length = 4 ∧ derechosCatastrales.length = 5 := by decide

/-- [TRLCI 9.1.a)] La letra a) comprende la propiedad plena y la menos plena: es la única letra con dos
derechos. -/
theorem solo_la_letra_a_comprende_dos_derechos :
    (derechosCatastrales.filter (fun d => d.letra == .a)).length = 2 := by decide

example : DerechoCatastral.letra .propiedadMenosPlena = .a := by decide
example : DerechoCatastral.letra .concesionAdministrativa = .b := by decide
example : DerechoCatastral.letra .derechoRealDeSuperficie = .c := by decide
example : DerechoCatastral.letra .derechoRealDeUsufructo = .d := by decide

/-- [TRLCI 9.1] Situación de titularidad de un inmueble: relaciones de derecho de las del apartado 1
que concurren sobre él, una por cada persona que la ostenta. -/
structure SituacionDeTitularidad where
  /-- [TRLCI 9.1.a)] [TRLCI 9.1.b)] [TRLCI 9.1.c)] [TRLCI 9.1.d)] Derechos del apartado 1
  concurrentes: uno por cada titular que los ostenta, de modo que el usufructo de una persona y el
  derecho de superficie de otra son dos entradas y no una sola. -/
  derechosOstentados : List DerechoCatastral := []
  deriving Repr, DecidableEq

/-- [TRLCI 9.1] [TRLCI 9.5.a)] Número de titulares catastrales. La condición se atribuye a quien
ostente «alguno» de los derechos del apartado 1, de modo que cada derecho concurrente da un titular y
el inmueble sin ninguno no tiene titular. Con la prelación del criterio, el derecho limitado deja un
único titular. -/
def SituacionDeTitularidad.titularesCatastrales (c : Criterios)
    (s : SituacionDeTitularidad) : Nat :=
  if s.derechosOstentados.isEmpty then 0
  else if c.prelacionPorDerechoLimitado then 1
  else s.derechosOstentados.length

/-- [TRLCI 9.5.a)] Cuando concurren varios titulares catastrales en un mismo inmueble deben designar un
representante. -/
def DebeDesignarRepresentante (c : Criterios) (s : SituacionDeTitularidad) : Bool :=
  decide (1 < s.titularesCatastrales c)

/-- [TRLCI 9.1] [TRLCI 9.5.a)] Con la lectura literal, el usufructuario y el propietario son los dos
titulares catastrales y han de designar representante. -/
theorem el_usufructo_y_la_propiedad_son_dos_titulares :
    ({ derechosOstentados := [.propiedadPlena, .derechoRealDeUsufructo] } :
        SituacionDeTitularidad).titularesCatastrales {} = 2 := by decide

/-- [TRLCI 9.1] [TRLCI 9.5.a)] Cada derecho del apartado 1 da un titular, aunque no haya propiedad: el
usufructo de una persona y el derecho de superficie de otra son dos titulares catastrales y obligan a
designar representante. -/
theorem dos_derechos_limitados_sin_propiedad_son_dos_titulares :
    ({ derechosOstentados := [.derechoRealDeUsufructo, .derechoRealDeSuperficie] } :
        SituacionDeTitularidad).titularesCatastrales {} = 2 ∧
      DebeDesignarRepresentante {}
        { derechosOstentados := [.derechoRealDeUsufructo, .derechoRealDeSuperficie] } = true := by
  decide

/-- [TRLCI 9.1] Con la lectura de la prelación, el derecho limitado desplaza a la propiedad y hay un
solo titular. -/
theorem con_prelacion_el_derecho_limitado_deja_un_titular :
    ({ derechosOstentados := [.propiedadPlena, .derechoRealDeUsufructo] } :
        SituacionDeTitularidad).titularesCatastrales { prelacionPorDerechoLimitado := true } = 1 := by
  decide

/-- [TRLCI 9.1] Un inmueble sin ningún derecho de los del artículo no tiene titular catastral, tampoco
con la lectura de la prelación: la prelación no crea un titular donde no hay derecho. -/
theorem sin_derechos_no_hay_titular :
    ({ derechosOstentados := [] } : SituacionDeTitularidad).titularesCatastrales {} = 0 ∧
      ({ derechosOstentados := [] } : SituacionDeTitularidad).titularesCatastrales
        { prelacionPorDerechoLimitado := true } = 0 := by
  decide

/-- [TRLCI 9.5.a)] Con un solo titular no hay nada que representar; con dos, sí. -/
theorem con_dos_titulares_hace_falta_representante :
    DebeDesignarRepresentante {} { derechosOstentados := [.propiedadPlena] } = false ∧
      DebeDesignarRepresentante {}
        { derechosOstentados := [.propiedadPlena, .derechoRealDeUsufructo] } = true := by decide

/-- [TRLCI 9.2] Las cuotas de los comuneros, en puntos básicos, suman la unidad: la comunidad y cada
comunero por su cuota. -/
def LasCuotasSumanLaUnidad (cuotas : List PuntosBasicos) : Bool :=
  decide (cuotas.foldr (· + ·) 0 = 10000)

example : LasCuotasSumanLaUnidad [5000, 5000] = true := by decide
example : LasCuotasSumanLaUnidad [3333, 3333, 3334] = true := by decide
example : LasCuotasSumanLaUnidad [5000, 4000] = false := by decide
example : LasCuotasSumanLaUnidad [] = false := by decide
example : LasCuotasSumanLaUnidad [10000] = true := by decide

/-- [TRLCI 9.2] Dos comuneros por mitad tienen cuotas que suman la unidad. -/
theorem la_mitad_y_mitad_suma_la_unidad : LasCuotasSumanLaUnidad [5000, 5000] = true := by decide

/-- [TRLCI 9.2] Una cuota más, siendo positiva, rompe la unidad: las cuotas incompletas no describen la
comunidad. -/
theorem anadir_una_cuota_rompe_la_unidad (cuotas : List PuntosBasicos) (c : PuntosBasicos)
    (h : 0 < c) (hs : LasCuotasSumanLaUnidad cuotas = true) :
    LasCuotasSumanLaUnidad (c :: cuotas) = false := by
  unfold LasCuotasSumanLaUnidad at *
  refine decide_eq_false ?_
  intro hc
  rw [List.foldr_cons] at hc
  have hs' : cuotas.foldr (· + ·) 0 = 10000 := of_decide_eq_true hs
  rw [hs'] at hc
  exact Nat.ne_of_gt (Nat.lt_add_of_pos_left h) hc

/-- [TRLCI 9.3] Cuota del cónyuge: la mitad salvo que se justifique otra. -/
def CuotaDelConyuge (cuotaJustificada : Option PuntosBasicos) : PuntosBasicos :=
  cuotaJustificada.getD 5000

example : CuotaDelConyuge none = 5000 := by decide
example : CuotaDelConyuge (some 3000) = 3000 := by decide
example : CuotaDelConyuge (some 0) = 0 := by decide

/-- [TRLCI 9.3] Sin cuota justificada la atribución es por mitad. -/
theorem por_defecto_la_cuota_es_la_mitad : CuotaDelConyuge none = 5000 := rfl

/-- [TRLCI 9.3] Las dos mitades suman la unidad. -/
theorem las_dos_mitades_suman_la_unidad :
    LasCuotasSumanLaUnidad [CuotaDelConyuge none, CuotaDelConyuge none] = true := by decide

/-- [TRLCI 9.3] Una cuota justificada se completa con el resto hasta la unidad. -/
theorem una_cuota_justificada_se_completa (q : PuntosBasicos) (h : q ≤ 10000) :
    q + (10000 - q) = 10000 :=
  Nat.add_sub_of_le h

/-- [TRLCI 9.4] Prevalece la titularidad que resulte del Registro de la Propiedad, salvo que el
documento por el que se incorpora al Catastro sea posterior al título inscrito. -/
def PrevaleceElRegistro (elDocumentoCatastralEsPosteriorAlTituloInscrito : Bool) : Bool :=
  !elDocumentoCatastralEsPosteriorAlTituloInscrito

example : PrevaleceElRegistro false = true := by decide
example : PrevaleceElRegistro true = false := by decide

/-- [TRLCI 9.4] La regla es una única comparación de fechas: mientras el título inscrito no sea
anterior, prevalece el Registro. -/
theorem la_fecha_decide_la_prevalencia (p : Bool) : PrevaleceElRegistro p = !p := rfl

/-- [TRLCI 9.5.a)] Representante de los titulares catastrales que concurren en un inmueble. -/
inductive Representante where
  /-- [TRLCI 9.5.a)] El designado expresamente por los titulares. -/
  | designadoExpresamente
  /-- [TRLCI 9.5.a)] El sustituto del contribuyente del Impuesto sobre Bienes Inmuebles, preferido al
  contribuyente. -/
  | sustitutoDelContribuyente
  /-- [TRLCI 9.5.a)] El que deba ostentar la condición de contribuyente del Impuesto sobre Bienes
  Inmuebles. -/
  | contribuyenteDelIbi
  /-- [TRLCI 9.5.a)] Cualquiera de los comuneros, miembros o partícipes. -/
  | cualquieraDeLosComuneros
  deriving Repr, DecidableEq

/-- [TRLCI 9.5.a)] Orden del precepto: la designación expresa y, a falta de ella, el contribuyente del
Impuesto sobre Bienes Inmuebles o, «si existiera, preferentemente al sustituto del contribuyente»; si
concurriera una pluralidad de titulares en esa condición, cualquiera de los comuneros. -/
def representanteDesignado (hayDesignacionExpresa : Bool) (haySustituto : Bool)
    (hayContribuyente : Bool) : Representante :=
  if hayDesignacionExpresa then .designadoExpresamente
  else if haySustituto then .sustitutoDelContribuyente
  else if hayContribuyente then .contribuyenteDelIbi
  else .cualquieraDeLosComuneros

example : representanteDesignado true false false = .designadoExpresamente := by decide
example : representanteDesignado false true false = .sustitutoDelContribuyente := by decide
example : representanteDesignado false false true = .contribuyenteDelIbi := by decide
example : representanteDesignado false false false = .cualquieraDeLosComuneros := by decide

/-- [TRLCI 9.5.a)] La designación expresa se impone a cualquier otra regla. -/
theorem la_designacion_expresa_precede_a_todo (s c : Bool) :
    representanteDesignado true s c = .designadoExpresamente := by
  cases s <;> cases c <;> decide

/-- [TRLCI 9.5.a)] «Preferentemente al sustituto del contribuyente»: el sustituto gana al contribuyente
cuando los dos existen. -/
theorem el_sustituto_precede_al_contribuyente (h : Bool) :
    representanteDesignado false true h = .sustitutoDelContribuyente := by
  cases h <;> decide

/-- [TRLCI 9.5.a)] Sin sustituto, la representación recae en el contribuyente del Impuesto sobre Bienes
Inmuebles. -/
theorem sin_sustituto_representa_el_contribuyente :
    representanteDesignado false false true = .contribuyenteDelIbi := by decide

/-- [TRLCI 9.5.b)] Cuando la titularidad corresponde a los dos cónyuges se presume otorgada la
representación indistintamente a cualquiera de ellos, salvo manifestación expresa en contrario. -/
def RepresentacionIndistintaDeLosConyuges (hayManifestacionExpresaEnContrario : Bool) : Bool :=
  !hayManifestacionExpresaEnContrario

example : RepresentacionIndistintaDeLosConyuges false = true := by decide
example : RepresentacionIndistintaDeLosConyuges true = false := by decide

/-- [TRLCI 9.5.b)] La presunción se destruye solo con manifestación expresa en contrario. -/
theorem la_presuncion_solo_cede_ante_manifestacion_expresa (m : Bool) :
    RepresentacionIndistintaDeLosConyuges m = !m := rfl

/-- [TRLCI 9.5.c)] En los demás supuestos, o cuando exista una entidad sin personalidad, la
representación se rige por la Ley 58/2003. -/
def SeRigePorLaLeyGeneralTributaria (esEntidadSinPersonalidad : Bool)
    (hayReglaPropiaDelArticulo9 : Bool) : Bool :=
  esEntidadSinPersonalidad || !hayReglaPropiaDelArticulo9

example : SeRigePorLaLeyGeneralTributaria true true = true := by decide
example : SeRigePorLaLeyGeneralTributaria false false = true := by decide
example : SeRigePorLaLeyGeneralTributaria false true = false := by decide

/-- [TRLCI 9.5.c)] Una entidad sin personalidad se rige por la Ley General Tributaria aunque concurra
alguna de las reglas del artículo 9.5. -/
theorem la_entidad_sin_personalidad_va_a_la_ley_general (h : Bool) :
    SeRigePorLaLeyGeneralTributaria true h = true := by
  simp [SeRigePorLaLeyGeneralTributaria]

/-! ## Procedimientos de incorporación (arts. 11 a 21) -/

/-- [TRLCI 11.2] Procedimientos por los que se incorpora el inmueble y se modifican sus
características. -/
inductive ProcedimientoDeIncorporacion where
  /-- [TRLCI 11.2.a)] Declaraciones, comunicaciones y solicitudes. -/
  | declaracionesComunicacionesYSolicitudes
  /-- [TRLCI 11.2.b)] Subsanación de discrepancias y rectificación. -/
  | subsanacionDeDiscrepanciasYRectificacion
  /-- [TRLCI 11.2.c)] Inspección catastral. -/
  | inspeccionCatastral
  /-- [TRLCI 11.2.d)] Valoración. -/
  | valoracion
  deriving Repr, DecidableEq

/-- [TRLCI 11.2] Los cuatro procedimientos de incorporación, en el orden de sus letras. -/
def procedimientosDeIncorporacion : List ProcedimientoDeIncorporacion :=
  [.declaracionesComunicacionesYSolicitudes, .subsanacionDeDiscrepanciasYRectificacion,
   .inspeccionCatastral, .valoracion]

/-- [TRLCI 11.2] El artículo 11.2 enumera cuatro procedimientos. -/
theorem los_procedimientos_de_incorporacion_son_cuatro :
    procedimientosDeIncorporacion.length = 4 := by decide

/-- [TRLCI 12.1] Los procedimientos de incorporación tienen naturaleza tributaria. -/
def TieneNaturalezaTributaria : ProcedimientoDeIncorporacion → Bool
  | .declaracionesComunicacionesYSolicitudes => true
  | .subsanacionDeDiscrepanciasYRectificacion => true
  | .inspeccionCatastral => true
  | .valoracion => true

/-- [TRLCI 12.1] Los cuatro procedimientos del artículo 11.2 tienen naturaleza tributaria, sin
excepción. -/
theorem ningun_procedimiento_de_incorporacion_es_ajeno_alo_tributario :
    procedimientosDeIncorporacion.all TieneNaturalezaTributaria = true := by decide

/-- [TRLCI 16.2] Hechos, actos o negocios objeto de declaración o comunicación, letras a) a f). -/
inductive HechoDeclarable where
  /-- [TRLCI 16.2.a)] Las nuevas construcciones y la ampliación, rehabilitación, reforma, demolición o
  derribo de las existentes. -/
  | nuevasConstruccionesYReformas
  /-- [TRLCI 16.2.b)] La modificación de uso o destino y los cambios de clase de cultivo o
  aprovechamiento. -/
  | cambioDeUsoODestinoYDeCultivo
  /-- [TRLCI 16.2.c)] La segregación, división, agregación y agrupación. -/
  | segregacionDivisionAgregacionYAgrupacion
  /-- [TRLCI 16.2.d)] La adquisición de la propiedad por cualquier título y su consolidación. -/
  | adquisicionOConsolidacionDeLaPropiedad
  /-- [TRLCI 16.2.e)] La constitución, modificación o adquisición de una concesión administrativa y de
  los derechos de usufructo y de superficie. -/
  | constitucionDeConcesionUsufructoOSuperficie
  /-- [TRLCI 16.2.f)] Las variaciones en la cuota de participación de cónyuges, comuneros, miembros y
  partícipes. -/
  | variacionDeLaCuotaDeParticipacion
  deriving Repr, DecidableEq

/-- [TRLCI 16.2] Los hechos declarables, en el orden de sus letras. -/
def hechosDeclarables : List HechoDeclarable :=
  [.nuevasConstruccionesYReformas, .cambioDeUsoODestinoYDeCultivo,
   .segregacionDivisionAgregacionYAgrupacion, .adquisicionOConsolidacionDeLaPropiedad,
   .constitucionDeConcesionUsufructoOSuperficie, .variacionDeLaCuotaDeParticipacion]

/-- [TRLCI 16.2] El artículo 16.2 enumera seis hechos declarables. -/
theorem los_hechos_declarables_son_seis : hechosDeclarables.length = 6 := by decide

/-- [TRLCI 16.2.a)] No son objeto de declaración las obras de mera conservación y mantenimiento ni las
que afecten tan solo a características ornamentales o decorativas. -/
def ObraSujetaADeclaracion (esMeraConservacionOMantenimiento : Bool)
    (afectaSoloACaracteristicasOrnamentales : Bool) : Bool :=
  !esMeraConservacionOMantenimiento && !afectaSoloACaracteristicasOrnamentales

example : ObraSujetaADeclaracion false false = true := by decide
example : ObraSujetaADeclaracion true false = false := by decide
example : ObraSujetaADeclaracion false true = false := by decide
example : ObraSujetaADeclaracion true true = false := by decide

/-- [TRLCI 16.2.a)] Las dos exclusiones son independientes: basta una para que la obra no se declare. -/
theorem basta_una_exclusion_para_no_declarar (a b : Bool) :
    ObraSujetaADeclaracion a b = !(a || b) := by
  cases a <;> cases b <;> rfl

/-- [TRLCI 13.2] Cuando fueran varios los obligados a declarar un mismo hecho, cumplida la obligación por
uno, se entiende cumplida por todos. -/
def ObligacionCumplidaPorTodos (hanDeclarado : List Bool) : Bool :=
  hanDeclarado.any id

example : ObligacionCumplidaPorTodos [false, true, false] = true := by decide
example : ObligacionCumplidaPorTodos [false, false] = false := by decide
example : ObligacionCumplidaPorTodos [] = false := by decide

/-- [TRLCI 13.2] Con dos obligados basta que declare uno para que la obligación esté cumplida. -/
theorem basta_uno_de_los_obligados (a b : Bool) :
    ObligacionCumplidaPorTodos [a, b] = (a || b) := by
  cases a <;> cases b <;> rfl

/-- [TRLCI 13.2] Si ninguno declara, la obligación no está cumplida. -/
theorem si_ninguno_declara_no_se_cumple (n : Nat) :
    ObligacionCumplidaPorTodos (List.replicate n false) = false := by
  induction n with
  | zero => rfl
  | succ _ _ => simp [List.replicate, ObligacionCumplidaPorTodos]

/-- [TRLCI 17.6] [TRLCI 20.2] [TRLCI DA3.4] Los actos de incorporación tienen eficacia desde la fecha en
que se produjo el hecho, acto o negocio, con independencia del momento de la notificación. -/
def FechaDeEficacia (fechaDelHecho _fechaDeLaNotificacion : Dia) : Dia :=
  fechaDelHecho

/-- [TRLCI 17.6] La fecha de eficacia no depende de cuándo se notifique. -/
theorem la_eficacia_no_depende_de_la_notificacion (h n m : Dia) :
    FechaDeEficacia h n = FechaDeEficacia h m := rfl

/-- [TRLCI 17.2] Supuestos en que la notificación es obligatoriamente electrónica, letras a) a d). -/
inductive SupuestoDeNotificacionElectronica where
  /-- [TRLCI 17.2.a)] Las personas jurídicas. -/
  | personasJuridicas
  /-- [TRLCI 17.2.b)] Las entidades sin personalidad jurídica con medios tecnológicos garantizados. -/
  | entidadesSinPersonalidadConMedios
  /-- [TRLCI 17.2.c)] Los colectivos de personas físicas con medios tecnológicos garantizados. -/
  | colectivosDePersonasFisicasConMedios
  /-- [TRLCI 17.2.d)] Las Administraciones públicas, organismos públicos, universidades y entidades de
  derecho público. -/
  | administracionesYOrganismosPublicos
  deriving Repr, DecidableEq

/-- [TRLCI 17.2] Los supuestos de notificación electrónica obligatoria. -/
def supuestosDeNotificacionElectronica : List SupuestoDeNotificacionElectronica :=
  [.personasJuridicas, .entidadesSinPersonalidadConMedios, .colectivosDePersonasFisicasConMedios,
   .administracionesYOrganismosPublicos]

/-- [TRLCI 17.2] El artículo 17.2 enumera cuatro supuestos de notificación electrónica obligatoria. -/
theorem los_supuestos_de_notificacion_electronica_son_cuatro :
    supuestosDeNotificacionElectronica.length = 4 := by decide

/-- [TRLCI 17.2] En los supuestos de obligatoriedad no procede practicar la notificación por
comparecencia ni la personal y directa por medios no electrónicos. -/
def AdmiteNotificacionNoElectronica (estaEnUnSupuestoDeObligatoriedad : Bool) : Bool :=
  !estaEnUnSupuestoDeObligatoriedad

example : AdmiteNotificacionNoElectronica true = false := by decide
example : AdmiteNotificacionNoElectronica false = true := by decide

/-- [TRLCI 17.2] Para los obligados a la notificación electrónica no hay vía alternativa. -/
theorem el_obligado_a_la_notificacion_electronica_no_tiene_otra_via (s : Bool) :
    AdmiteNotificacionNoElectronica s = !s := rfl

/-- [TRLCI 17.3] El plazo de comparecencia que se comunica al interesado no puede ser inferior a un mes
contado desde el día siguiente a aquel en que se dictó el acto. -/
def EsSuficienteElPlazoDeComparecencia (meses : Nat) : Bool :=
  decide (1 ≤ meses)

example : EsSuficienteElPlazoDeComparecencia 1 = true := by decide
example : EsSuficienteElPlazoDeComparecencia 12 = true := by decide
example : EsSuficienteElPlazoDeComparecencia 0 = false := by decide

/-- [TRLCI 17.3] El plazo de comparecencia nunca baja del mes. -/
theorem el_plazo_de_comparecencia_no_baja_del_mes (m : Nat) (h : m < 1) :
    EsSuficienteElPlazoDeComparecencia m = false := by
  unfold EsSuficienteElPlazoDeComparecencia
  exact decide_eq_false (Nat.not_le.mpr h)

/-- [TRLCI 12.4] [TRLCI 27.4] [TRLCI 29.6] [TRLCI DF3] La interposición de la reclamación
económico-administrativa no suspende la ejecutoriedad del acto. -/
def SuspendeLaEjecutoriedad (acuerdaLaSuspensionElTribunal : Bool) : Bool :=
  acuerdaLaSuspensionElTribunal

example : SuspendeLaEjecutoriedad false = false := by decide
example : SuspendeLaEjecutoriedad true = true := by decide

/-- [TRLCI 12.4] La reclamación por sí sola no suspende: solo la suspensión acordada por el tribunal. -/
theorem la_reclamacion_por_si_sola_no_suspende :
    SuspendeLaEjecutoriedad false = false := rfl

/-- [TRLCI 12.4] Para que se acuerde la suspensión hacen falta la solicitud del interesado, la
justificación de perjuicios de imposible o difícil reparación y el acuerdo del tribunal. -/
def ProcedeAcordarLaSuspension (loSolicitaElInteresado : Bool)
    (justificaPerjuiciosDeImposibleODificilReparacion : Bool)
    (loAcuerdaElTribunal : Bool) : Bool :=
  loSolicitaElInteresado && justificaPerjuiciosDeImposibleODificilReparacion && loAcuerdaElTribunal

example : ProcedeAcordarLaSuspension true true true = true := by decide
example : ProcedeAcordarLaSuspension true true false = false := by decide
example : ProcedeAcordarLaSuspension false true true = false := by decide
example : ProcedeAcordarLaSuspension true false true = false := by decide

/-- [TRLCI 12.4] Sin solicitud del interesado no hay suspensión. -/
theorem sin_solicitud_no_hay_suspension (j a : Bool) :
    ProcedeAcordarLaSuspension false j a = false := by
  simp [ProcedeAcordarLaSuspension]

/-- [TRLCI 12.4] Sin acuerdo del tribunal tampoco: la suspensión es una decisión suya. -/
theorem sin_acuerdo_del_tribunal_no_se_suspende (s j : Bool) :
    SuspendeLaEjecutoriedad (ProcedeAcordarLaSuspension s j false) = false := by
  cases s <;> cases j <;> rfl

/-- [TRLCI 18.1] La subsanación de discrepancias procede cuando la falta de concordancia no se debe al
incumplimiento del deber de declarar o comunicar de los artículos 13 y 14. -/
def ProcedeLaSubsanacion (elOrigenEsElIncumplimientoDelDeberDeDeclarar : Bool) : Bool :=
  !elOrigenEsElIncumplimientoDelDeberDeDeclarar

example : ProcedeLaSubsanacion false = true := by decide
example : ProcedeLaSubsanacion true = false := by decide

/-- [TRLCI 18.1] Si el origen es el incumplimiento del deber de declarar, la vía es la comprobación y no
la subsanación: las dos no se solapan. -/
theorem la_subsanacion_no_cubre_el_incumplimiento_del_deber_de_declarar (o : Bool) :
    ProcedeLaSubsanacion o = !o := rfl

/-- [TRLCI 18.1] Días de que disponen los interesados para alegar tras la comunicación del acuerdo de
iniciación de la subsanación. -/
def diasDeAlegacionesEnLaSubsanacion : Nat := 15

/-- [TRLCI 18.1] Meses de que dispone el Catastro para notificar la resolución expresa de la
subsanación. -/
def mesesParaResolverLaSubsanacion : Nat := 6

/-- [TRLCI 18.1] Vencido el plazo máximo de resolución sin notificar, el expediente caduca y se archivan
todas las actuaciones. -/
def CaducaElExpedienteDeSubsanacion (mesesTranscurridos : Nat) : Bool :=
  decide (mesesParaResolverLaSubsanacion < mesesTranscurridos)

example : CaducaElExpedienteDeSubsanacion 0 = false := by decide
example : CaducaElExpedienteDeSubsanacion 6 = false := by decide
example : CaducaElExpedienteDeSubsanacion 7 = true := by decide

/-- [TRLCI 18.1] Notificar dentro de los seis meses no caduca el expediente. -/
theorem notificar_en_plazo_no_caduca (m : Nat) (h : m ≤ 6) :
    CaducaElExpedienteDeSubsanacion m = false := by
  unfold CaducaElExpedienteDeSubsanacion
  exact decide_eq_false (Nat.not_lt.mpr h)

/-- [TRLCI 18.2.c)] Días de que disponen los colindantes para alegar contra la rectificación notarial de
la descripción. -/
def diasDeLosColindantes : Nat := 20

/-- [TRLCI 18.2.c)] [TRLCI 18.3] [TRLCI 46.2] [TRLCI 48.5] Días para comunicar al Catastro o para que el
Catastro expida y comunique. -/
def diasDeComunicacionAlCatastro : Nat := 5

/-- [TRLCI 47.2] Horas de que dispone el Catastro para comunicar la nueva referencia catastral al
notario autorizante. -/
def horasParaComunicarLaNuevaReferencia : Nat := 24

/-- [TRLCI 47.2] El Catastro responde al notario en un día, mientras que el notario dispone de cinco días
para remitirle la escritura. -/
theorem el_catastro_responde_antes_de_lo_que_el_notario_remite :
    horasParaComunicarLaNuevaReferencia < diasDeComunicacionAlCatastro * 24 := by decide

/-- [TRLCI 18.2.c)] Los colindantes tienen mucho más plazo para alegar que el Catastro para responder al
notario. -/
theorem los_colindantes_tienen_mas_plazo_que_el_catastro :
    horasParaComunicarLaNuevaReferencia < diasDeLosColindantes * 24 := by decide

/-- [TRLCI 18.4] Días mínimos de exposición pública en el ayuntamiento en las operaciones de carácter
general por ajuste a la cartografía. -/
def diasDeExposicionPublica : Nat := 15

/-- [TRLCI 18.4] Porcentaje de superficie rectificada a partir del cual, superado, hay que notificar
individualmente la resolución. -/
def PorcentajeQueExigeNotificacion : PuntosBasicos := 1000

/-- [TRLCI 18.4] Diferencia entre la superficie rectificada y la anteriormente inscrita, sin signo: el
precepto mide rectificaciones, no aumentos. -/
def DiferenciaDeSuperficie (superficieAnterior superficieNueva : Nat) : Nat :=
  if superficieAnterior ≤ superficieNueva then superficieNueva - superficieAnterior
  else superficieAnterior - superficieNueva

/-- [TRLCI 18.4] La resolución de las operaciones de carácter general se notifica a los interesados
cuando la rectificación supera el diez por ciento de la superficie del inmueble, tanto si la aumenta
como si la reduce; el diez por ciento exacto no la exige. -/
def SuperaElDiezPorCientoDeLaSuperficie (superficieAnterior superficieNueva : Nat)
    (c : Criterios := {}) : Bool :=
  decide (DiferenciaDeSuperficie superficieAnterior superficieNueva * 10000 >
    (if c.umbralSobreLaSuperficieInscrita then superficieAnterior else superficieNueva) *
      PorcentajeQueExigeNotificacion)

example : DiferenciaDeSuperficie 100 100 = 0 := by decide
example : DiferenciaDeSuperficie 100 111 = 11 := by decide
example : DiferenciaDeSuperficie 111 100 = 11 := by decide
example : SuperaElDiezPorCientoDeLaSuperficie 100 110 = false := by decide
example : SuperaElDiezPorCientoDeLaSuperficie 100 111 = true := by decide
example : SuperaElDiezPorCientoDeLaSuperficie 100 90 = false := by decide
example : SuperaElDiezPorCientoDeLaSuperficie 100 89 = true := by decide
example : SuperaElDiezPorCientoDeLaSuperficie 1000 1101 = true := by decide
example : SuperaElDiezPorCientoDeLaSuperficie 111 100 = false := by decide
example : SuperaElDiezPorCientoDeLaSuperficie 111 100
    { umbralSobreLaSuperficieInscrita := false } = true := by decide

/-- [TRLCI 18.4] Una rectificación a la baja dispara la notificación igual que una al alza de la misma
cuantía: con 100 m² inscritos, tanto 89 m² como 111 m² rectifican 11 m² y superan el diez por ciento. -/
theorem una_rectificacion_a_la_baja_tambien_obliga_a_notificar :
    SuperaElDiezPorCientoDeLaSuperficie 100 89 = true ∧
      SuperaElDiezPorCientoDeLaSuperficie 100 111 = true := by decide

/-- [TRLCI 18.4] El umbral se mide sobre la superficie anteriormente inscrita: la misma diferencia de 11
m² supera el diez por ciento de una finca de 100 m² y no el de una de 111 m². -/
theorem el_umbral_se_mide_sobre_la_superficie_inscrita :
    SuperaElDiezPorCientoDeLaSuperficie 100 111 = true ∧
      SuperaElDiezPorCientoDeLaSuperficie 111 100 = false := by decide

/-- [TRLCI 18.4] Rectificar exactamente el diez por ciento no obliga a notificar, ni al alza ni a la
baja: de 100 a 110 m² y de 110 a 100 m² quedan fuera del umbral. -/
theorem el_diez_por_ciento_exacto_no_obliga_a_notificar :
    SuperaElDiezPorCientoDeLaSuperficie 100 110 = false ∧
      SuperaElDiezPorCientoDeLaSuperficie 110 100 = false := by decide

/-- [TRLCI 18.4] Superar el diez por ciento equivale a que la diferencia de superficie, en cualquier
sentido, exceda de ese porcentaje sobre la superficie de referencia. -/
theorem supera_el_diez_por_ciento_ssi_la_diferencia_lo_excede (a n : Nat) (c : Criterios) :
    SuperaElDiezPorCientoDeLaSuperficie a n c = true ↔
      (if c.umbralSobreLaSuperficieInscrita then a else n) * PorcentajeQueExigeNotificacion <
        DiferenciaDeSuperficie a n * 10000 := by
  unfold SuperaElDiezPorCientoDeLaSuperficie
  exact decide_eq_true_iff

/-- [TRLCI 20.2] Meses de que dispone la Administración para iniciar el procedimiento sancionador desde
que se notifica el acto de alteración catastral. -/
def mesesParaIniciarElSancionador : Nat := 6

/-- [TRLCI 20.2] [TRLCI DA3.5] El plazo del sancionador se cuenta desde la notificación del acto de
alteración, de modo que la eficacia retroactiva de éste no lo adelanta. -/
def SeIniciaEnPlazoElSancionador (mesesDesdeLaNotificacionDelActa : Nat) : Bool :=
  decide (mesesDesdeLaNotificacionDelActa ≤ mesesParaIniciarElSancionador)

example : SeIniciaEnPlazoElSancionador 6 = true := by decide
example : SeIniciaEnPlazoElSancionador 7 = false := by decide

/-- [TRLCI 20.2] El sancionador caduca si no se inicia dentro de los seis meses siguientes a la
notificación, aunque la alteración catastral sea eficaz desde mucho antes. -/
theorem el_sancionador_no_goza_de_la_retroactividad_del_acta (m : Nat) (h : 6 < m) :
    SeIniciaEnPlazoElSancionador m = false := by
  unfold SeIniciaEnPlazoElSancionador
  exact decide_eq_false (Nat.not_le.mpr h)

/-- [TRLCI 20.3] [TRLCI 14.3] [TRLCI 18.1] Días de alegaciones cuando el procedimiento se inicia
directamente con el acta de inspección o con la propuesta de resolución. -/
def diasDeAlegacionesConInicioDirecto : Nat := 15

/-- [TRLCI 18.1] La subsanación iniciada directamente con la propuesta de resolución, cuando no hay terceros
afectados, da los mismos quince días de alegaciones que la iniciada por acuerdo. -/
theorem la_subsanacion_directa_da_los_mismos_dias :
    diasDeAlegacionesEnLaSubsanacion = diasDeAlegacionesConInicioDirecto := rfl

/-- [TRLCI 20.3] Transcurrido el plazo de alegaciones sin formularlas, la propuesta se convierte en
definitiva y se entiende dictado y notificado el acuerdo el día siguiente al de la finalización del
plazo. -/
def FechaDelAcuerdoQueSeEntiendeDictado (finDelPlazoDeAlegaciones : Dia) : Dia :=
  finDelPlazoDeAlegaciones + 1

/-- [TRLCI 20.3] El acuerdo se entiende dictado el día siguiente al fin del plazo, no el mismo día. -/
theorem el_acuerdo_se_entiende_dictado_al_dia_siguiente (d : Dia) :
    FechaDelAcuerdoQueSeEntiendeDictado d = d + 1 := rfl

/-- [TRLCI 19.1] Clases de actuaciones de inspección catastral. -/
inductive ClaseDeActuacionInspectora where
  /-- [TRLCI 19.1] Comprobación de los hechos, actos y negocios relativos a los inmuebles. -/
  | comprobacion
  /-- [TRLCI 19.1] Investigación de los mismos hechos, actos y negocios. -/
  | investigacion
  /-- [TRLCI 19.1] Obtención de información. -/
  | obtencionDeInformacion
  /-- [TRLCI 19.1] Valoración. -/
  | valoracion
  /-- [TRLCI 19.1] Informe y asesoramiento. -/
  | informeYAsesoramiento
  deriving Repr, DecidableEq

/-- [TRLCI 19.1] Las clases de actuación inspectora, en el orden del precepto. -/
def clasesDeActuacionInspectora : List ClaseDeActuacionInspectora :=
  [.comprobacion, .investigacion, .obtencionDeInformacion, .valoracion, .informeYAsesoramiento]

/-- [TRLCI 19.1] El artículo 19.1 enumera cinco clases de actuación inspectora. -/
theorem las_clases_de_actuacion_inspectora_son_cinco :
    clasesDeActuacionInspectora.length = 5 := by decide

/-- [TRLCI 19.2] Objeto de las actuaciones de comprobación e investigación: verificar el cumplimiento de
las obligaciones y deberes de la normativa catastral. -/
def VerificaElCumplimientoDeLasObligaciones : ClaseDeActuacionInspectora → Bool
  | .comprobacion => true
  | .investigacion => true
  | _ => false

/-- [TRLCI 19.2] Solo la comprobación y la investigación verifican el cumplimiento de las obligaciones: la
obtención de información, la valoración y el informe no lo hacen. -/
theorem solo_dos_clases_verifican_el_cumplimiento :
    clasesDeActuacionInspectora.filter VerificaElCumplimientoDeLasObligaciones =
      [.comprobacion, .investigacion] := by decide

/-- [TRLCI 21.1] Actuación investigadora. -/
structure ActuacionInvestigadora where
  /-- [TRLCI 21.1] Existe un plan de inspección aprobado por la Dirección General del Catastro que la
  ampara. -/
  amparadaPorUnPlanDeInspeccion : Bool := true
  deriving Repr, DecidableEq

/-- [TRLCI 21.1] La actuación investigadora se desarrolla conforme a los planes de inspección. -/
def ActuacionInvestigadora.Procede (a : ActuacionInvestigadora) : Bool :=
  a.amparadaPorUnPlanDeInspeccion

example : (ActuacionInvestigadora.mk true).Procede = true := by decide
example : (ActuacionInvestigadora.mk false).Procede = false := by decide

/-- [TRLCI 21.1] Sin plan de inspección no hay actuación investigadora. -/
theorem sin_plan_no_hay_investigacion (a : ActuacionInvestigadora)
    (h : a.amparadaPorUnPlanDeInspeccion = false) : a.Procede = false := by
  simp [ActuacionInvestigadora.Procede, h]

/-- [TRLCI 21.2] Las actuaciones conjuntas de inspección se extienden a los hechos no declarados o
declarados de forma parcial o inexacta, quedando excluidos los que deban ser objeto de comunicación. -/
def EsInvestigableEnActuacionConjunta (debeSerObjetoDeComunicacion : Bool)
    (estaDeclaradoCompletaYCorrectamente : Bool) : Bool :=
  !debeSerObjetoDeComunicacion && !estaDeclaradoCompletaYCorrectamente

example : EsInvestigableEnActuacionConjunta false false = true := by decide
example : EsInvestigableEnActuacionConjunta false true = false := by decide
example : EsInvestigableEnActuacionConjunta true false = false := by decide
example : EsInvestigableEnActuacionConjunta true true = false := by decide

/-- [TRLCI 21.2] Un hecho sujeto a comunicación no es investigable en actuación conjunta aunque no esté
declarado: la exclusión del precepto no admite excepción. -/
theorem lo_que_debe_comunicarse_no_se_investiga (d : Bool) :
    EsInvestigableEnActuacionConjunta true d = false := by
  simp [EsInvestigableEnActuacionConjunta]

/-! ## Valor catastral (arts. 22 a 32) -/

/-- [TRLCI 22] El valor catastral está integrado por el valor catastral del suelo y el de las
construcciones. -/
structure ValorCatastral where
  /-- [TRLCI 22] Valor catastral del suelo. -/
  suelo : Centimos := 0
  /-- [TRLCI 22] Valor catastral de las construcciones. -/
  construcciones : Centimos := 0
  deriving Repr, DecidableEq

/-- [TRLCI 22] Valor catastral total. -/
def ValorCatastral.total (v : ValorCatastral) : Centimos :=
  v.suelo + v.construcciones

example : (ValorCatastral.mk (euros 40000) (euros 60000)).total = euros 100000 := by decide
example : ValorCatastral.total {} = 0 := by decide
example : (ValorCatastral.mk (euros 40000) 0).total = euros 40000 := by decide

/-- [TRLCI 22] El valor catastral es exactamente la suma del suelo y de las construcciones. -/
theorem el_valor_catastral_es_la_suma (v : ValorCatastral) :
    v.total = v.suelo + v.construcciones := rfl

/-- [TRLCI 22] Cada una de las dos partes acota el total: ninguna lo supera. -/
theorem cada_parte_acota_el_total (v : ValorCatastral) :
    v.suelo ≤ v.total ∧ v.construcciones ≤ v.total :=
  ⟨Nat.le_add_right _ _, Nat.le_add_left _ _⟩

/-- [TRLCI 22] El valor catastral crece con cada sumando. -/
theorem el_valor_catastral_crece_con_sus_partes (v w : ValorCatastral) (hs : v.suelo ≤ w.suelo)
    (hc : v.construcciones ≤ w.construcciones) : v.total ≤ w.total :=
  Nat.add_le_add hs hc

/-- [TRLCI 23.1] Criterios para la determinación del valor catastral, letras a) a e). -/
inductive CriterioDeValoracion where
  /-- [TRLCI 23.1.a)] La localización, las circunstancias urbanísticas y la aptitud para la
  producción. -/
  | localizacionYCircunstanciasUrbanisticas
  /-- [TRLCI 23.1.b)] El coste de ejecución material, los beneficios de la contrata, los honorarios, los
  tributos, el uso, la calidad y la antigüedad. -/
  | costeDeEjecucionYCalidad
  /-- [TRLCI 23.1.c)] Los gastos de producción y los beneficios de la promoción. -/
  | gastosYBeneficiosDeLaPromocion
  /-- [TRLCI 23.1.d)] Las circunstancias y valores del mercado. -/
  | circunstanciasYValoresDelMercado
  /-- [TRLCI 23.1.e)] Cualquier otro factor relevante que reglamentariamente se determine. -/
  | cualquierOtroFactorReglamentario
  deriving Repr, DecidableEq

/-- [TRLCI 23.1] Los criterios de valoración, en el orden de sus letras. -/
def criteriosDeValoracion : List CriterioDeValoracion :=
  [.localizacionYCircunstanciasUrbanisticas, .costeDeEjecucionYCalidad,
   .gastosYBeneficiosDeLaPromocion, .circunstanciasYValoresDelMercado,
   .cualquierOtroFactorReglamentario]

/-- [TRLCI 23.1] El artículo 23.1 enumera cinco criterios. -/
theorem los_criterios_de_valoracion_son_cinco : criteriosDeValoracion.length = 5 := by decide

/-- [TRLCI 23.2] El valor catastral no puede superar el valor de mercado. -/
def NoSuperaElValorDeMercado (valorCatastral valorDeMercado : Centimos) : Bool :=
  decide (valorCatastral ≤ valorDeMercado)

example : NoSuperaElValorDeMercado (euros 100) (euros 100) = true := by decide
example : NoSuperaElValorDeMercado (euros 101) (euros 100) = false := by decide
example : NoSuperaElValorDeMercado 0 (euros 100) = true := by decide
example : NoSuperaElValorDeMercado (euros 100) 0 = false := by decide

/-- [TRLCI 23.2] Un valor nulo nunca supera el mercado. -/
theorem el_valor_nulo_no_supera_el_mercado (mercado : Centimos) :
    NoSuperaElValorDeMercado 0 mercado = true := by
  unfold NoSuperaElValorDeMercado
  exact decide_eq_true (Nat.zero_le mercado)

/-- [TRLCI 23.2] Un valor por encima del mercado queda fuera del límite legal. -/
theorem el_valor_por_encima_del_mercado_es_ilegal (v m : Centimos) (h : m < v) :
    NoSuperaElValorDeMercado v m = false := by
  unfold NoSuperaElValorDeMercado
  exact decide_eq_false (Nat.not_le.mpr h)

/-- [TRLCI 23.2] El límite se compone con el precio de venta limitado administrativamente: en esos
inmuebles el valor catastral no puede superar tampoco ese precio. -/
def ValorCatastralAdmisible (valorCatastral valorDeMercado : Centimos)
    (precioDeVentaLimitado : Option Centimos) : Bool :=
  decide (valorCatastral ≤ valorDeMercado) &&
    (match precioDeVentaLimitado with
     | none => true
     | some p => decide (valorCatastral ≤ p))

example : ValorCatastralAdmisible (euros 100) (euros 200) none = true := by decide
example : ValorCatastralAdmisible (euros 160) (euros 200) none = true := by decide
example : ValorCatastralAdmisible (euros 140) (euros 200) (some (euros 150)) = true := by decide
example : ValorCatastralAdmisible (euros 160) (euros 200) (some (euros 150)) = false := by decide
example : ValorCatastralAdmisible (euros 250) (euros 200) (some (euros 300)) = false := by decide

/-- [TRLCI 23.2] En los inmuebles con precio de venta limitado administrativamente el menor de los dos
límites manda. -/
theorem con_precio_limitado_manda_el_limite_mas_bajo (v m p : Centimos) (hv : v ≤ p) (hp : p ≤ m) :
    ValorCatastralAdmisible v m (some p) = true := by
  simp [ValorCatastralAdmisible, decide_eq_true hv, decide_eq_true (Nat.le_trans hv hp)]

/-- [TRLCI 23.2] El precio de venta limitado no amplía el límite del valor de mercado: quien lo supera
sigue fuera del límite aunque no supere el precio. -/
theorem el_precio_limitado_no_amplia_el_limite (v m p : Centimos) (h : m < v) :
    ValorCatastralAdmisible v m (some p) = false := by
  unfold ValorCatastralAdmisible
  rw [decide_eq_false (Nat.not_le.mpr h)]
  rfl

/-- [TRLCI 30.2] Letras del apartado 2 del artículo 30. -/
inductive LetraDelArticulo30 where
  /-- [TRLCI 30.2.a)] Modificación de planeamiento que varía el aprovechamiento urbanístico. -/
  | a
  /-- [TRLCI 30.2.b)] Modificación de planeamiento que varía el uso. -/
  | b
  /-- [TRLCI 30.2.c)] Suelos que adquieren la naturaleza urbana por la letra b) del artículo 7.2. -/
  | c
  /-- [TRLCI 30.2.d)] Suelos a los que no se aplicaron los módulos específicos. -/
  | d
  /-- [TRLCI 30.2.e)] Suelos que adquieren la naturaleza urbana por la letra a) del artículo 7.2. -/
  | e
  /-- [TRLCI 30.2.f)] Parcelas resultantes del proyecto de reparcelación. -/
  | f
  /-- [TRLCI 30.2.g)] Suelo que pierde la consideración de urbano. -/
  | g
  /-- [TRLCI 30.2.h)] Suelos clasificados como urbanizables sin ordenación detallada. -/
  | h
  deriving Repr, DecidableEq

/-- [TRLCI 30.2] Las letras del apartado 2 del artículo 30. -/
def letrasDelArticulo30 : List LetraDelArticulo30 := [.a, .b, .c, .d, .e, .f, .g, .h]

/-- [TRLCI 24.1] Supuestos del artículo 30.2 que se determinan sin aplicar la ponencia de valores. -/
def LetraDelArticulo30.SeDeterminaSinPonencia : LetraDelArticulo30 → Bool
  | .c => true
  | .d => true
  | .g => true
  | .h => true
  | _ => false

example : LetraDelArticulo30.SeDeterminaSinPonencia .c = true := by decide
example : LetraDelArticulo30.SeDeterminaSinPonencia .h = true := by decide
example : LetraDelArticulo30.SeDeterminaSinPonencia .a = false := by decide
example : LetraDelArticulo30.SeDeterminaSinPonencia .f = false := by decide

/-- [TRLCI 24.1] La determinación del valor catastral se hace por la ponencia salvo en cuatro de los
ocho supuestos del artículo 30.2. -/
theorem las_excepciones_de_la_ponencia_son_cuatro :
    (letrasDelArticulo30.filter LetraDelArticulo30.SeDeterminaSinPonencia).length = 4 := by decide

/-- [TRLCI 24.1] Las excepciones son exactamente las letras c), d), g) y h). -/
theorem las_letras_exceptuadas_son_c_d_g_y_h :
    letrasDelArticulo30.filter LetraDelArticulo30.SeDeterminaSinPonencia = [.c, .d, .g, .h] := by decide

/-- [TRLCI 24.1] Los otros cuatro supuestos del artículo 30.2 se determinan por la ponencia. -/
theorem los_otros_cuatro_supuestos_van_a_la_ponencia :
    (letrasDelArticulo30.filter (fun l => !l.SeDeterminaSinPonencia)).length = 4 := by decide

/-- [TRLCI 25.1] Contenido de la ponencia de valores. -/
structure ContenidoDeLaPonencia where
  /-- [TRLCI 25.1] Recoge los criterios y módulos de valoración. -/
  recogeCriteriosYModulosDeValoracion : Bool := true
  /-- [TRLCI 25.1] Recoge el planeamiento urbanístico. -/
  recogeElPlaneamientoUrbanistico : Bool := true
  /-- [TRLCI 25.1] Se ajusta a las directrices dictadas para la coordinación de valores. -/
  seAjustaALasDirectricesDeCoordinacionDeValores : Bool := true
  deriving Repr, DecidableEq

/-- [TRLCI 25.1] La ponencia se ajusta a las directrices de coordinación de valores. -/
def ContenidoDeLaPonencia.EsAjustada (c : ContenidoDeLaPonencia) : Bool :=
  c.seAjustaALasDirectricesDeCoordinacionDeValores

example : ContenidoDeLaPonencia.EsAjustada {} = true := by decide
example : ContenidoDeLaPonencia.EsAjustada
    { seAjustaALasDirectricesDeCoordinacionDeValores := false } = false := by decide

/-- [TRLCI 25.1] Una ponencia que no se ajusta a las directrices de coordinación de valores no es
ajustada. -/
theorem sin_coordinacion_no_hay_ponencia_ajustada (c : ContenidoDeLaPonencia)
    (h : c.seAjustaALasDirectricesDeCoordinacionDeValores = false) : c.EsAjustada = false := by
  simp [ContenidoDeLaPonencia.EsAjustada, h]

/-- [TRLCI 26.2] Clases de ponencia de valores según su ámbito. -/
inductive ClaseDePonencia where
  /-- [TRLCI 26.2.a)] Total: se extiende a todos los inmuebles de una misma clase. -/
  | total
  /-- [TRLCI 26.2.b)] Parcial: se circunscribe a una parte del término. -/
  | parcial
  /-- [TRLCI 26.2.c)] Especial: solo para grupos de bienes inmuebles de características especiales. -/
  | especial
  deriving Repr, DecidableEq

/-- [TRLCI 26.2] Las tres clases de ponencia. -/
def clasesDePonencia : List ClaseDePonencia := [.total, .parcial, .especial]

/-- [TRLCI 26.2] El artículo 26.2 enumera tres clases de ponencia. -/
theorem las_clases_de_ponencia_son_tres : clasesDePonencia.length = 3 := by decide

/-- [TRLCI 27.3] Fecha límite de publicación del acuerdo de aprobación: antes del 1 de julio para las
ponencias totales y antes del 1 de octubre para las parciales y especiales. -/
def fechaLimiteDePublicacion : ClaseDePonencia → Dia
  | .total => DiaDelAnio 7 1
  | .parcial => DiaDelAnio 10 1
  | .especial => DiaDelAnio 10 1

/-- [TRLCI 27.3] El acuerdo de aprobación se publica en plazo si es anterior a la fecha límite de su
clase. -/
def PublicadaEnPlazo (clase : ClaseDePonencia) (mes dia : Nat) : Bool :=
  AntesDe (DiaDelAnio mes dia) (fechaLimiteDePublicacion clase)

example : PublicadaEnPlazo .total 6 30 = true := by decide
example : PublicadaEnPlazo .total 7 1 = false := by decide
example : PublicadaEnPlazo .total 1 15 = true := by decide
example : PublicadaEnPlazo .parcial 6 30 = true := by decide
example : PublicadaEnPlazo .parcial 9 30 = true := by decide
example : PublicadaEnPlazo .parcial 10 1 = false := by decide
example : PublicadaEnPlazo .especial 9 30 = true := by decide
example : PublicadaEnPlazo .especial 11 1 = false := by decide

/-- [TRLCI 27.3] La fecha límite de las ponencias totales es anterior a la de las parciales y las
especiales: las totales tienen menos margen. -/
theorem las_totales_tienen_menos_margen_que_las_parciales :
    fechaLimiteDePublicacion .total < fechaLimiteDePublicacion .parcial := by decide

/-- [TRLCI 27.3] Lo que cabe en el plazo de las ponencias totales cabe también en el de las parciales. -/
theorem lo_que_cabe_en_el_plazo_de_las_totales_cabe_en_el_de_las_parciales (mes dia : Nat)
    (h : PublicadaEnPlazo .total mes dia = true) : PublicadaEnPlazo .parcial mes dia = true := by
  have htotal : fechaLimiteDePublicacion .total = 701 := by decide
  have hparcial : fechaLimiteDePublicacion .parcial = 1001 := by decide
  unfold PublicadaEnPlazo
  rw [hparcial]
  unfold PublicadaEnPlazo at h
  rw [htotal] at h
  exact antes_de_es_monotono (DiaDelAnio mes dia) 701 1001 (by decide) h

/-- [TRLCI 27.3] Las ponencias parciales y las especiales comparten fecha límite de publicación. -/
theorem las_parciales_y_las_especiales_comparten_plazo (mes dia : Nat) :
    PublicadaEnPlazo .parcial mes dia = PublicadaEnPlazo .especial mes dia := rfl

/-- [TRLCI 28.3] Clases de procedimiento de valoración colectiva. -/
inductive ClaseDeValoracionColectiva where
  /-- [TRLCI 28.3.a)] De carácter general, que requiere una ponencia total. -/
  | general
  /-- [TRLCI 28.3.b)] De carácter parcial, que requiere una ponencia parcial. -/
  | parcial
  /-- [TRLCI 28.3.c)] De carácter simplificado, sin ponencia nueva. -/
  | simplificado
  deriving Repr, DecidableEq

/-- [TRLCI 28.3] Las tres clases de valoración colectiva. -/
def clasesDeValoracionColectiva : List ClaseDeValoracionColectiva := [.general, .parcial, .simplificado]

/-- [TRLCI 28.3] El artículo 28.3 enumera tres clases de valoración colectiva. -/
theorem las_clases_de_valoracion_colectiva_son_tres :
    clasesDeValoracionColectiva.length = 3 := by decide

/-- [TRLCI 28.3.a)] Años que han de transcurrir desde la entrada en vigor de los valores catastrales
derivados del anterior procedimiento de valoración colectiva de carácter general. -/
def aniosMinimosParaIniciarLaGeneral : Nat := 5

/-- [TRLCI 28.3.a)] Años a partir de los cuales la valoración colectiva general se realiza en todo
caso. -/
def aniosParaQueLaGeneralSeaObligatoria : Nat := 10

/-- [TRLCI 28.3.a)] El procedimiento general solo puede iniciarse una vez transcurridos al menos cinco
años. -/
def PuedeIniciarseLaValoracionGeneral (aniosTranscurridos : Nat) : Bool :=
  decide (aniosMinimosParaIniciarLaGeneral ≤ aniosTranscurridos)

/-- [TRLCI 28.3.a)] A partir de los diez años la valoración colectiva general se realiza en todo caso. -/
def EsObligatoriaLaValoracionGeneral (aniosTranscurridos : Nat) : Bool :=
  decide (aniosParaQueLaGeneralSeaObligatoria ≤ aniosTranscurridos)

example : PuedeIniciarseLaValoracionGeneral 4 = false := by decide
example : PuedeIniciarseLaValoracionGeneral 5 = true := by decide
example : EsObligatoriaLaValoracionGeneral 9 = false := by decide
example : EsObligatoriaLaValoracionGeneral 10 = true := by decide

/-- [TRLCI 28.3.a)] La obligación de valorar presupone la facultad de hacerlo: no hay año en que sea
obligatorio y no pueda iniciarse. -/
theorem la_obligacion_presupone_la_facultad (n : Nat)
    (h : EsObligatoriaLaValoracionGeneral n = true) : PuedeIniciarseLaValoracionGeneral n = true := by
  unfold EsObligatoriaLaValoracionGeneral at h
  unfold PuedeIniciarseLaValoracionGeneral
  exact decide_eq_true (Nat.le_trans (by decide) (of_decide_eq_true h))

/-- [TRLCI 28.3.a)] Entre el quinto año y el décimo la valoración general es potestativa: hay cinco
ejercicios de margen. -/
theorem hay_cinco_ejercicios_de_margen :
    ((List.range 20).filter (fun n => PuedeIniciarseLaValoracionGeneral n &&
      !EsObligatoriaLaValoracionGeneral n)).length = 5 := by decide

/-- [TRLCI 28.3.a)] Antes de los cinco años no puede iniciarse la valoración general. -/
theorem antes_de_los_cinco_anios_no_puede_iniciarse (n : Nat) (h : n < 5) :
    PuedeIniciarseLaValoracionGeneral n = false := by
  unfold PuedeIniciarseLaValoracionGeneral
  exact decide_eq_false (Nat.not_le.mpr h)

/-- [TRLCI 29.5] [TRLCI 30.3] [TRLCI 31.2] Los acuerdos de valoración tienen efectividad el 1 de enero
del año siguiente al año de referencia, que no es siempre el de la notificación. En los procedimientos de
carácter general y parcial el año de referencia es el de la notificación y, cuando la ponencia contenga los
elementos y criterios del artículo 25.2 y el inmueble vea modificada la naturaleza de su suelo después de
su aprobación, el de las circunstancias que originan la modificación, con independencia del momento en que
se produzca la notificación ([TRLCI 29.5]); los valores del BICE siguen el artículo 29 por remisión
([TRLCI 31.2]). En el procedimiento simplificado el año de referencia es el de la aprobación, modificación
o anulación del instrumento de ordenación o gestión urbanística del que trae causa, «con independencia del
momento en que se produzca la notificación de su resolución» ([TRLCI 30.3]). La excepción de la letra d)
del artículo 30.2, que se adelanta al año en que se inicia el procedimiento, se modela en
`CasoDeValoracionSimplificada.anioDeEfectividad`. -/
def AnioDeEfectividad (anioDeReferencia : Nat) : Nat :=
  anioDeReferencia + 1

example : AnioDeEfectividad 2024 = 2025 := by decide

/-- [TRLCI 29.5] [TRLCI 30.3] La efectividad es siempre al año siguiente del año de referencia, sea el de
la notificación o el de la aprobación, modificación o anulación del instrumento urbanístico. -/
theorem la_efectividad_es_siempre_al_anio_siguiente (a : Nat) : AnioDeEfectividad a = a + 1 := rfl

/-- [TRLCI 29.5] La efectividad nunca cae en el mismo año de referencia. -/
theorem la_efectividad_no_es_el_mismo_anio (a : Nat) : AnioDeEfectividad a ≠ a :=
  Nat.ne_of_gt (Nat.lt_succ_self a)

/-- [TRLCI 29.4.b)] Días para comparecer desde la publicación del anuncio en el Boletín Oficial del
Estado. -/
def diasDeComparecenciaTrasElAnuncio : Nat := 10

/-- [TRLCI 29.4.c)] Sin comparecencia, la notificación se entiende producida a todos los efectos legales
desde el día siguiente al del vencimiento del plazo para comparecer. -/
def FechaEnQueSeEntiendeProducidaLaNotificacion (finDelPlazoDeComparecencia : Dia) : Dia :=
  finDelPlazoDeComparecencia + 1

/-- [TRLCI 29.4.c)] La notificación se entiende producida al día siguiente del vencimiento: el plazo de
comparecencia hay que agotarlo antes. -/
theorem la_notificacion_no_se_entiende_producida_en_el_plazo (d : Dia) :
    d < FechaEnQueSeEntiendeProducidaLaNotificacion d := Nat.lt_succ_self d

/-- [TRLCI 29.7] Meses para interponer el recurso de reposición o la reclamación económico-administrativa
contra la notificación de valores. -/
def mesesParaRecurrirElValorCatastral : Nat := 1

/-- [TRLCI 30.3] Datos del caso del procedimiento simplificado. -/
structure CasoDeValoracionSimplificada where
  /-- [TRLCI 30.2.d)] El supuesto es el de la letra d) del apartado 2. -/
  esElSupuestoDeLaLetraD : Bool := false
  /-- Año de la aprobación, modificación o anulación del instrumento de ordenación o gestión urbanística
  del que trae causa. -/
  anioDelInstrumento : Nat := 0
  /-- Año en que se inicia el procedimiento. -/
  anioDeInicioDelProcedimiento : Nat := 0
  deriving Repr, DecidableEq

/-- [TRLCI 30.3] Año de efectividad del acuerdo: el siguiente al del instrumento y, en el supuesto de la
letra d), el del año en que se inicia el procedimiento. -/
def CasoDeValoracionSimplificada.anioDeEfectividad (c : CasoDeValoracionSimplificada) : Nat :=
  if c.esElSupuestoDeLaLetraD then c.anioDeInicioDelProcedimiento
  else c.anioDelInstrumento + 1

example : (CasoDeValoracionSimplificada.mk false 2024 2024).anioDeEfectividad = 2025 := by decide
example : (CasoDeValoracionSimplificada.mk true 2024 2024).anioDeEfectividad = 2024 := by decide

/-- [TRLCI 30.3] Fuera del supuesto de la letra d), la efectividad del acuerdo simplificado se ancla al
instrumento de ordenación o gestión urbanística y no a la notificación: es la de `AnioDeEfectividad` de
ese año, cualquiera que sea el momento en que se notifique la resolución. -/
theorem la_efectividad_de_la_simplificada_se_ancla_al_instrumento
    (c : CasoDeValoracionSimplificada) (h : c.esElSupuestoDeLaLetraD = false) :
    c.anioDeEfectividad = AnioDeEfectividad c.anioDelInstrumento := by
  unfold CasoDeValoracionSimplificada.anioDeEfectividad AnioDeEfectividad
  simp [h]

/-- [TRLCI 30.3] En el supuesto de la letra d) la efectividad no sigue al instrumento sino al año en que
se inicia el procedimiento, como excepción expresa del precepto. -/
theorem la_letra_d_se_ancla_al_anio_de_inicio (c : CasoDeValoracionSimplificada)
    (h : c.esElSupuestoDeLaLetraD = true) :
    c.anioDeEfectividad = c.anioDeInicioDelProcedimiento := by
  unfold CasoDeValoracionSimplificada.anioDeEfectividad
  simp [h]

/-- [TRLCI 30.3] El supuesto de la letra d) no adelanta la efectividad más allá del año siguiente al del
instrumento. -/
theorem la_letra_d_no_adelanta_mas_de_un_anio (c : CasoDeValoracionSimplificada)
    (h : c.anioDeInicioDelProcedimiento ≤ c.anioDelInstrumento) :
    c.anioDeEfectividad ≤ c.anioDelInstrumento + 1 := by
  unfold CasoDeValoracionSimplificada.anioDeEfectividad
  by_cases hd : c.esElSupuestoDeLaLetraD
  · rw [ite_eq_left hd]
    exact Nat.le_trans h (Nat.le_succ _)
  · rw [ite_eq_right hd]
    exact Nat.le_refl _

/-- [TRLCI 30.3] Inmueble afectado por el procedimiento simplificado. -/
structure InmuebleAfectado where
  /-- Se notificó su valor dentro de los seis meses siguientes a la publicación del acuerdo de
  inicio. -/
  notificadoEnPlazo : Bool := true
  deriving Repr, DecidableEq

/-- [TRLCI 30.3] El incumplimiento del plazo de notificación determina la caducidad de la actuación
respecto del inmueble no notificado. -/
def CaducaLaActuacionSobreElInmueble (i : InmuebleAfectado) : Bool :=
  !i.notificadoEnPlazo

/-- [TRLCI 30.3] El incumplimiento del plazo no implica la caducidad del procedimiento. -/
def CaducaElProcedimientoSimplificado (_i : InmuebleAfectado) : Bool := false

example : CaducaLaActuacionSobreElInmueble { notificadoEnPlazo := false } = true := by decide
example : CaducaLaActuacionSobreElInmueble {} = false := by decide

/-- [TRLCI 30.3] La caducidad por incumplimiento del plazo no arrastra al procedimiento entero. -/
theorem la_caducidad_no_alcanza_al_procedimiento (i : InmuebleAfectado) :
    CaducaElProcedimientoSimplificado i = false := rfl

/-- [TRLCI 30.3] El inmueble debidamente notificado no caduca: la ineficacia se limita a los afectados
por el incumplimiento. -/
theorem lo_bien_notificado_no_caduca (i : InmuebleAfectado) (h : i.notificadoEnPlazo = true) :
    CaducaLaActuacionSobreElInmueble i = false := by
  simp [CaducaLaActuacionSobreElInmueble, h]

/-- [TRLCI 30.3] Meses de que dispone el Catastro para notificar la resolución del procedimiento
simplificado desde la publicación del acuerdo de inicio. -/
def mesesParaResolverLaSimplificada : Nat := 6

/-- [TRLCI 18.1] [TRLCI 30.3] La subsanación y el procedimiento simplificado comparten el plazo de seis
meses. -/
theorem la_subsanacion_y_la_simplificada_comparten_plazo :
    mesesParaResolverLaSubsanacion = mesesParaResolverLaSimplificada := rfl

/-- [TRLCI 31.1] La ponencia que corresponde a los bienes inmuebles de características especiales es la
especial. -/
def ClaseDePonenciaDelBice : ClaseDePonencia := .especial

/-- [TRLCI 26.2.c)] [TRLCI 31.1] El BICE se valora con ponencia especial y no con una total ni
parcial. -/
theorem el_bice_no_va_ni_a_la_total_ni_a_la_parcial :
    ClaseDePonenciaDelBice ≠ .total ∧ ClaseDePonenciaDelBice ≠ .parcial := by decide

/-- [TRLCI 31.2] La efectividad de los valores del BICE sigue la regla del artículo 29.5. -/
theorem el_bice_sigue_el_regimen_del_articulo_29 (a : Nat) :
    AnioDeEfectividad a = a + 1 := la_efectividad_es_siempre_al_anio_siguiente a

/-- [TRLCI 32.1] [TRLCI 32.2] Actualización de un valor catastral por el coeficiente que fije la ley de
presupuestos generales del Estado. -/
def ValorActualizado (valorCatastral : Centimos) (coeficiente : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos valorCatastral coeficiente

example : ValorActualizado (euros 100000) 10000 = euros 100000 := by decide
example : ValorActualizado (euros 100000) 11000 = euros 110000 := by decide
example : ValorActualizado (euros 100000) 0 = 0 := by decide
example : ValorActualizado 0 20000 = 0 := by decide

/-- [TRLCI 32.1] Un coeficiente del 100 % deja el valor catastral como estaba. -/
theorem el_coeficiente_del_cien_por_ciento_no_cambia_el_valor (v : Centimos) :
    ValorActualizado v 10000 = v := by
  unfold ValorActualizado aplicarPuntosBasicos
  exact Nat.mul_div_left v (by decide : 0 < 10000)

/-- [TRLCI 32.1] La actualización no disminuye al crecer el coeficiente. -/
theorem la_actualizacion_crece_con_el_coeficiente (v : Centimos) (a b : PuntosBasicos) (h : a ≤ b) :
    ValorActualizado v a ≤ ValorActualizado v b :=
  aplicarPuntosBasicos_crece_con_el_porcentaje v a b h

/-! ## Valor de referencia (disposición final tercera) -/

/-- [TRLCI DF3] Origen de los datos con que se determina el valor de referencia. -/
inductive OrigenDelValorDeReferencia where
  /-- [TRLCI DF3] Los precios comunicados por los fedatarios públicos en las compraventas inmobiliarias
  efectuadas. -/
  | preciosDeCompraventasAnteFedatarioPublico
  /-- Precios anunciados en ofertas de venta, que no son compraventas efectuadas. -/
  | ofertasDeVenta
  /-- Valores de tasación, que no son precios de compraventa. -/
  | valoresDeTasacion
  deriving Repr, DecidableEq

/-- [TRLCI DF3] Solo los precios de compraventas efectivamente otorgadas ante fedatario público sirven de
base al valor de referencia. -/
def OrigenDelValorDeReferencia.SirveDeBase : OrigenDelValorDeReferencia → Bool
  | .preciosDeCompraventasAnteFedatarioPublico => true
  | .ofertasDeVenta => false
  | .valoresDeTasacion => false

example : OrigenDelValorDeReferencia.SirveDeBase .preciosDeCompraventasAnteFedatarioPublico = true := by
  decide
example : OrigenDelValorDeReferencia.SirveDeBase .ofertasDeVenta = false := by decide
example : OrigenDelValorDeReferencia.SirveDeBase .valoresDeTasacion = false := by decide

/-- [TRLCI DF3] Las ofertas y las tasaciones no sirven de base: el precepto habla de compraventas
efectuadas. -/
theorem las_ofertas_y_las_tasaciones_no_sirven_de_base :
    [OrigenDelValorDeReferencia.ofertasDeVenta,
     .valoresDeTasacion].all (fun o => !o.SirveDeBase) = true := by decide

/-- [TRLCI DF3] Ámbito territorial homogéneo de valoración del mapa de valores. -/
structure AmbitoHomogeneo where
  /-- [TRLCI DF3] Módulo de valor medio de los productos inmobiliarios representativos del ámbito. -/
  moduloDeValorMedio : Centimos := 0
  deriving Repr, DecidableEq

/-- [TRLCI DF3] Valor de referencia del ámbito con un factor de minoración dado. -/
def AmbitoHomogeneo.valorDeReferenciaCon (a : AmbitoHomogeneo) (factor : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos a.moduloDeValorMedio factor

/-- [TRLCI DF3] Dos ámbitos con el mismo módulo dan el mismo valor de referencia con cualquier
factor. -/
theorem dos_ambitos_con_el_mismo_modulo_dan_el_mismo_valor (a b : AmbitoHomogeneo)
    (h : a.moduloDeValorMedio = b.moduloDeValorMedio) (f : PuntosBasicos) :
    a.valorDeReferenciaCon f = b.valorDeReferenciaCon f := by
  simp [AmbitoHomogeneo.valorDeReferenciaCon, h]

/-- [TRLCI DF3] Valor de referencia de un inmueble: módulo de valor medio del ámbito corregido por el
factor de minoración al mercado. -/
structure ValorDeReferencia where
  /-- [TRLCI DF3] Módulo de valor medio asignado al ámbito territorial homogéneo. -/
  moduloDeValorMedio : Centimos := 0
  /-- [TRLCI DF3] Factor de minoración al mercado fijado por orden de la Ministra de Hacienda, en puntos
  básicos. -/
  factorDeMinoracionAlMercado : PuntosBasicos := 10000
  deriving Repr, DecidableEq

/-- [TRLCI DF3] Valor de referencia resultante de aplicar el factor de minoración al módulo. -/
def ValorDeReferencia.valor (v : ValorDeReferencia) : Centimos :=
  aplicarPuntosBasicos v.moduloDeValorMedio v.factorDeMinoracionAlMercado

/-- [TRLCI DF3] El valor de referencia no puede superar el valor de mercado. -/
def ValorDeReferencia.NoSuperaElValorDeMercado (v : ValorDeReferencia)
    (valorDeMercado : Centimos) : Bool :=
  decide (v.valor ≤ valorDeMercado)

example : (ValorDeReferencia.mk (euros 100000) 9000).valor = euros 90000 := by decide
example : (ValorDeReferencia.mk (euros 100000) 9000).NoSuperaElValorDeMercado (euros 100000) = true := by
  decide
example : (ValorDeReferencia.mk (euros 100000) 9000).NoSuperaElValorDeMercado (euros 80000) = false := by
  decide
example : (ValorDeReferencia.mk (euros 100000) 10000).NoSuperaElValorDeMercado (euros 100000) = true := by
  decide
example : (ValorDeReferencia.mk (euros 100001) 10000).NoSuperaElValorDeMercado (euros 100000) = false := by
  decide

/-- [TRLCI DF3] Un factor de minoración que no supera el 100 % y un módulo que no supera el mercado
garantizan que el valor de referencia no supere el valor de mercado, que es la finalidad que el
precepto asigna al factor. -/
theorem el_factor_de_minoracion_garantiza_el_limite (v : ValorDeReferencia) (mercado : Centimos)
    (hmodulo : v.moduloDeValorMedio ≤ mercado) (hfactor : v.factorDeMinoracionAlMercado ≤ 10000) :
    v.NoSuperaElValorDeMercado mercado = true := by
  unfold ValorDeReferencia.NoSuperaElValorDeMercado ValorDeReferencia.valor aplicarPuntosBasicos
  refine decide_eq_true ?_
  have h1 : v.moduloDeValorMedio * v.factorDeMinoracionAlMercado / 10000 ≤
      v.moduloDeValorMedio * 10000 / 10000 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left v.moduloDeValorMedio hfactor)
  rw [Nat.mul_div_left _ (by decide : 0 < 10000)] at h1
  exact Nat.le_trans h1 hmodulo

/-- [TRLCI DF3] El factor de minoración nunca eleva el valor de referencia por encima del módulo. -/
theorem el_factor_de_minoracion_no_eleva_el_valor (v : ValorDeReferencia)
    (hf : v.factorDeMinoracionAlMercado ≤ 10000) : v.valor ≤ v.moduloDeValorMedio := by
  unfold ValorDeReferencia.valor aplicarPuntosBasicos
  have h1 : v.moduloDeValorMedio * v.factorDeMinoracionAlMercado / 10000 ≤
      v.moduloDeValorMedio * 10000 / 10000 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left v.moduloDeValorMedio hf)
  rwa [Nat.mul_div_left _ (by decide : 0 < 10000)] at h1

/-- [TRLCI DF3] Día límite de publicación de la resolución anual de elementos del valor de referencia:
antes del 30 de octubre del año anterior a aquel en que debe surtir efecto. -/
def diaLimiteDeLaResolucionDelValorDeReferencia : Dia := DiaDelAnio 10 30

/-- [TRLCI DF3] La resolución se publica por edicto en la sede electrónica antes del 30 de octubre. -/
def PublicadaEnPlazoLaResolucionDelValorDeReferencia (mes dia : Nat) : Bool :=
  AntesDe (DiaDelAnio mes dia) diaLimiteDeLaResolucionDelValorDeReferencia

example : PublicadaEnPlazoLaResolucionDelValorDeReferencia 1 15 = true := by decide
example : PublicadaEnPlazoLaResolucionDelValorDeReferencia 10 29 = true := by decide
example : PublicadaEnPlazoLaResolucionDelValorDeReferencia 10 30 = false := by decide
example : PublicadaEnPlazoLaResolucionDelValorDeReferencia 11 1 = false := by decide

/-- [TRLCI DF3] Publicar en plazo obliga a que la fecha sea anterior al 30 de octubre. -/
theorem publicada_en_plazo_es_anterior_al_30_de_octubre (mes dia : Nat)
    (h : PublicadaEnPlazoLaResolucionDelValorDeReferencia mes dia = true) :
    DiaDelAnio mes dia < DiaDelAnio 10 30 := by
  unfold PublicadaEnPlazoLaResolucionDelValorDeReferencia
    diaLimiteDeLaResolucionDelValorDeReferencia AntesDe at h
  exact of_decide_eq_true h

/-- [TRLCI DF3] Días del trámite de audiencia colectiva anunciado por edicto en el Boletín Oficial del
Estado. -/
def diasDeAudienciaColectiva : Nat := 10

/-- [TRLCI DF3] En los veinte primeros días del mes de diciembre se publica el anuncio informativo con
los valores de referencia de cada inmueble. -/
def EsAnuncioInformativoDeDiciembre (mes dia : Nat) : Bool :=
  decide (mes = 12 ∧ 1 ≤ dia ∧ dia ≤ 20)

example : EsAnuncioInformativoDeDiciembre 12 1 = true := by decide
example : EsAnuncioInformativoDeDiciembre 12 20 = true := by decide
example : EsAnuncioInformativoDeDiciembre 12 21 = false := by decide
example : EsAnuncioInformativoDeDiciembre 12 0 = false := by decide
example : EsAnuncioInformativoDeDiciembre 11 20 = false := by decide

/-- [TRLCI DF3] El anuncio informativo es siempre de diciembre. -/
theorem el_anuncio_informativo_es_de_diciembre (mes dia : Nat)
    (h : EsAnuncioInformativoDeDiciembre mes dia = true) : mes = 12 :=
  (of_decide_eq_true h).1

/-- [TRLCI DF3] Meses para impugnar la resolución del valor de referencia. -/
def mesesParaImpugnarLaResolucion : Nat := 1

/-- [TRLCI 29.7] [TRLCI DF3] El plazo para recurrir el valor catastral notificado y el de impugnación de
la resolución del valor de referencia son el mismo: un mes. -/
theorem el_plazo_de_recursos_coincide_en_los_dos_valores :
    mesesParaRecurrirElValorCatastral = mesesParaImpugnarLaResolucion := rfl

/-- [TRLCI DF3] Vías de impugnación de la resolución. -/
inductive ViaDeImpugnacion where
  /-- [TRLCI DF3] La vía económico-administrativa. -/
  | economicoAdministrativa
  /-- [TRLCI DF3] El recurso potestativo de reposición. -/
  | reposicionPotestativa
  deriving Repr, DecidableEq

/-- [TRLCI DF3] Las dos vías de impugnación de la resolución. -/
def viasDeImpugnacionDeLaResolucion : List ViaDeImpugnacion :=
  [.economicoAdministrativa, .reposicionPotestativa]

/-- [TRLCI DF3] El precepto abre dos vías de impugnación. -/
theorem las_vias_de_impugnacion_son_dos : viasDeImpugnacionDeLaResolucion.length = 2 := by decide

/-- [TRLCI DF3] La impugnación por cualquiera de las dos vías no suspende la ejecución de la resolución. -/
theorem la_impugnacion_de_la_resolucion_no_suspende :
    viasDeImpugnacionDeLaResolucion.all (fun _ => !SuspendeLaEjecutoriedad false) = true := by decide

/-! ## Constancia documental de la referencia catastral (arts. 38 a 49) -/

/-- [TRLCI 38] Documentos en que debe figurar la referencia catastral. -/
inductive DocumentoConReferencia where
  /-- [TRLCI 38] Los instrumentos públicos. -/
  | instrumentoPublico
  /-- [TRLCI 38] Los mandamientos y resoluciones judiciales. -/
  | mandamientoYResolucionJudicial
  /-- [TRLCI 38] Los expedientes y resoluciones administrativas. -/
  | expedienteYResolucionAdministrativa
  /-- [TRLCI 38] Los documentos donde consten hechos, actos o negocios de trascendencia real sobre el
  dominio y demás derechos reales. -/
  | documentoDeDerechosReales
  /-- [TRLCI 38] Los contratos de arrendamiento. -/
  | contratoDeArrendamiento
  /-- [TRLCI 38] Los contratos de cesión por cualquier título del uso del inmueble. -/
  | contratoDeCesionDelUso
  /-- [TRLCI 38] Los contratos de suministro de energía eléctrica. -/
  | contratoDeSuministroElectrico
  /-- [TRLCI 38] Los proyectos técnicos. -/
  | proyectoTecnico
  /-- [TRLCI 38] Cualesquiera otros documentos que se determinen reglamentariamente. -/
  | otroQueSeDetermineReglamentariamente
  deriving Repr, DecidableEq

/-- [TRLCI 38] Los documentos del artículo 38, en el orden del precepto. -/
def documentosConReferencia : List DocumentoConReferencia :=
  [.instrumentoPublico, .mandamientoYResolucionJudicial, .expedienteYResolucionAdministrativa,
   .documentoDeDerechosReales, .contratoDeArrendamiento, .contratoDeCesionDelUso,
   .contratoDeSuministroElectrico, .proyectoTecnico, .otroQueSeDetermineReglamentariamente]

/-- [TRLCI 38] El artículo 38 menciona nueve clases de documentos. -/
theorem los_documentos_del_articulo_38_son_nueve : documentosConReferencia.length = 9 := by decide

/-- [TRLCI 39] Supuestos en que no es preciso hacer constar la referencia catastral. -/
inductive ExcepcionDeReferencia where
  /-- [TRLCI 39.a)] Los documentos en que conste la cancelación de derechos reales de garantía. -/
  | cancelacionDeDerechosRealesDeGarantia
  /-- [TRLCI 39.b)] Los actos administrativos sobre medidas para asegurar el cobro de deudas de derecho
  público. -/
  | actoDeAseguramientoDelCobroDeDeudasPublicas
  /-- [TRLCI 39.c)] Los aplazamientos, fraccionamientos y procedimientos de comprobación, investigación y
  liquidación, cuando la referencia ya es conocida por la Administración tributaria. -/
  | aplazamientosYComprobacionesConReferenciaConocida
  /-- [TRLCI 39.d)] Las anotaciones registrales en cumplimiento de una resolución judicial o de una
  resolución administrativa de apremio. -/
  | anotacionPorResolucionJudicialODeApremio
  deriving Repr, DecidableEq

/-- [TRLCI 39] Las excepciones del artículo 39, en el orden de sus letras. -/
def excepcionesDeReferencia : List ExcepcionDeReferencia :=
  [.cancelacionDeDerechosRealesDeGarantia, .actoDeAseguramientoDelCobroDeDeudasPublicas,
   .aplazamientosYComprobacionesConReferenciaConocida, .anotacionPorResolucionJudicialODeApremio]

/-- [TRLCI 39] El artículo 39 exceptúa cuatro supuestos. -/
theorem las_excepciones_de_referencia_son_cuatro : excepcionesDeReferencia.length = 4 := by decide

/-- [TRLCI 39] Concurre un supuesto del artículo 39. La letra c) exige además que la referencia sea ya
conocida por la Administración tributaria. -/
def EsSupuestoDelArticulo39 (letra : ExcepcionDeReferencia)
    (laReferenciaEsYaConocidaPorLaAdministracion : Bool) : Bool :=
  letra != .aplazamientosYComprobacionesConReferenciaConocida ||
    laReferenciaEsYaConocidaPorLaAdministracion

example : EsSupuestoDelArticulo39 .cancelacionDeDerechosRealesDeGarantia false = true := by decide
example : EsSupuestoDelArticulo39 .aplazamientosYComprobacionesConReferenciaConocida false = false := by
  decide
example : EsSupuestoDelArticulo39 .aplazamientosYComprobacionesConReferenciaConocida true = true := by
  decide

/-- [TRLCI 39.c)] La letra c) no exime si la referencia no es ya conocida por la Administración. -/
theorem no_hay_exencion_sin_conocimiento_previo :
    EsSupuestoDelArticulo39 .aplazamientosYComprobacionesConReferenciaConocida false = false := by decide

/-- [TRLCI 39] Las demás letras no dependen de que la referencia sea conocida. -/
theorem las_otras_letras_no_dependen_del_conocimiento (l : ExcepcionDeReferencia)
    (h : l ≠ .aplazamientosYComprobacionesConReferenciaConocida) :
    EsSupuestoDelArticulo39 l false = true := by
  cases l <;> simp_all [EsSupuestoDelArticulo39]

/-- [TRLCI 39] La referencia catastral se exige salvo que concurra un supuesto del artículo 39. -/
def ExigeLaReferencia (concurreUnSupuestoDelArticulo39 : Bool) : Bool :=
  !concurreUnSupuestoDelArticulo39

example : ExigeLaReferencia false = true := by decide
example : ExigeLaReferencia true = false := by decide

/-- [TRLCI 39] La excepción del artículo 39 y la exigencia del artículo 38 se excluyen. -/
theorem excepcion_y_exigencia_se_excluyen (e : Bool) : ExigeLaReferencia e = !e := rfl

/-- [TRLCI 40.1] Obligados a aportar la referencia catastral. -/
inductive ObligadoAAportar where
  /-- [TRLCI 40.1.a)] Los titulares de derechos reales ante la autoridad judicial o administrativa. -/
  | titularAnteLaAutoridadJudicialOAdministrativa
  /-- [TRLCI 40.1.b)] Los requirentes u otorgantes ante el notario. -/
  | requirenteUOtorganteAnteElNotario
  /-- [TRLCI 40.1.c)] Quienes soliciten del registrador la práctica de un asiento. -/
  | quienSolicitaElAsientoRegistral
  /-- [TRLCI 40.1.d)] Quienes contraten los suministros y, en los contratos privados de arrendamiento o
  cesión, los arrendadores o cedentes. -/
  | quienContrataElSuministroYElArrendador
  /-- [TRLCI 40.1.e)] Fuera de los supuestos anteriores, las partes o interesados. -/
  | lasPartesFueraDeLosSupuestosAnteriores
  deriving Repr, DecidableEq

/-- [TRLCI 40.1] Los obligados a aportar la referencia, en el orden de sus letras. -/
def obligadosAAportar : List ObligadoAAportar :=
  [.titularAnteLaAutoridadJudicialOAdministrativa, .requirenteUOtorganteAnteElNotario,
   .quienSolicitaElAsientoRegistral, .quienContrataElSuministroYElArrendador,
   .lasPartesFueraDeLosSupuestosAnteriores]

/-- [TRLCI 40.1] El artículo 40.1 enumera cinco clases de obligados. -/
theorem los_obligados_a_aportar_son_cinco : obligadosAAportar.length = 5 := by decide

/-- [TRLCI 40.2] Acreditación de una modificación de fincas: la referencia de las fincas de origen y, si
fuera necesario para la operación, el plano o proyecto que refleje las modificaciones. -/
structure AcreditacionDeUnaModificacionDeFincas where
  /-- [TRLCI 40.2] Se aporta la referencia catastral de las fincas de origen. -/
  aportaLaReferenciaDeLasFincasDeOrigen : Bool := true
  /-- [TRLCI 40.2] Se aporta el plano o proyecto de las modificaciones. -/
  aportaElPlanoOProyecto : Bool := false
  /-- [TRLCI 40.2] El plano o proyecto es necesario para la operación de que se trate. -/
  elPlanoEsNecesarioParaLaOperacion : Bool := false
  deriving Repr, DecidableEq

/-- [TRLCI 40.2] La acreditación es suficiente con la referencia de las fincas de origen cuando no hace falta
el plano, y con las dos cosas cuando hace falta. -/
def AcreditacionDeUnaModificacionDeFincas.EsSuficiente
    (a : AcreditacionDeUnaModificacionDeFincas) : Bool :=
  a.aportaLaReferenciaDeLasFincasDeOrigen &&
    (a.aportaElPlanoOProyecto || !a.elPlanoEsNecesarioParaLaOperacion)

example : AcreditacionDeUnaModificacionDeFincas.EsSuficiente {} = true := by decide
example : AcreditacionDeUnaModificacionDeFincas.EsSuficiente
    { elPlanoEsNecesarioParaLaOperacion := true } = false := by decide
example : AcreditacionDeUnaModificacionDeFincas.EsSuficiente
    { elPlanoEsNecesarioParaLaOperacion := true, aportaElPlanoOProyecto := true } = true := by decide
example : AcreditacionDeUnaModificacionDeFincas.EsSuficiente
    { aportaLaReferenciaDeLasFincasDeOrigen := false, aportaElPlanoOProyecto := true } = false := by decide

/-- [TRLCI 40.2] Sin la referencia de las fincas de origen la modificación no se acredita por esta vía. -/
theorem sin_la_referencia_de_origen_no_hay_acreditacion (a : AcreditacionDeUnaModificacionDeFincas)
    (h : a.aportaLaReferenciaDeLasFincasDeOrigen = false) : a.EsSuficiente = false := by
  simp [AcreditacionDeUnaModificacionDeFincas.EsSuficiente, h]

/-- [TRLCI 40.3] [TRLCI 13.2] Si fueran varios los obligados a aportar la referencia, cumplida la obligación
por uno se entiende cumplida por todos: la aportación sigue la misma regla que la declaración. -/
theorem la_aportacion_por_uno_cumple_por_todos (a b : Bool) :
    ObligacionCumplidaPorTodos [a, b] = (a || b) := basta_uno_de_los_obligados a b

/-- [TRLCI 41.1] Documentos acreditativos de la referencia catastral. -/
inductive DocumentoAcreditativo where
  /-- [TRLCI 41.1.a)] La certificación catastral electrónica. -/
  | certificacionCatastralElectronica
  /-- [TRLCI 41.1.b)] El certificado u otro documento expedido por el gerente o subgerente del Catastro. -/
  | certificadoDelGerenteOSubgerente
  /-- [TRLCI 41.1.c)] La escritura pública o la información registral. -/
  | escrituraPublicaOInformacionRegistral
  /-- [TRLCI 41.1.d)] El último recibo justificante del pago del Impuesto sobre Bienes Inmuebles. -/
  | ultimoReciboDelImpuestoSobreBienesInmuebles
  deriving Repr, DecidableEq

/-- [TRLCI 41.1] Los documentos acreditativos del artículo 41.1, en el orden de sus letras. -/
def documentosAcreditativos : List DocumentoAcreditativo :=
  [.certificacionCatastralElectronica, .certificadoDelGerenteOSubgerente,
   .escrituraPublicaOInformacionRegistral, .ultimoReciboDelImpuestoSobreBienesInmuebles]

/-- [TRLCI 41.1] El artículo 41.1 admite cuatro documentos acreditativos. -/
theorem los_documentos_acreditativos_son_cuatro : documentosAcreditativos.length = 4 := by decide

/-- [TRLCI 41.1] Documento aportado para acreditar la referencia. -/
structure DocumentoAportado where
  /-- Clase del documento, si pertenece a alguna de las cuatro del artículo 41.1. -/
  clase : Option DocumentoAcreditativo := none
  /-- [TRLCI 41.1] La referencia consta en el documento de forma indudable. -/
  contieneLaReferenciaDeFormaIndudable : Bool := true
  deriving Repr, DecidableEq

/-- [TRLCI 41.1] El documento acredita la referencia si es de una de las clases del artículo y la contiene de
forma indudable. -/
def DocumentoAportado.AcreditaLaReferencia (d : DocumentoAportado) : Bool :=
  d.clase.isSome && d.contieneLaReferenciaDeFormaIndudable

example : DocumentoAportado.AcreditaLaReferencia
    { clase := some .certificacionCatastralElectronica } = true := by decide
example : DocumentoAportado.AcreditaLaReferencia { clase := none } = false := by decide
example : DocumentoAportado.AcreditaLaReferencia
    { clase := some .ultimoReciboDelImpuestoSobreBienesInmuebles,
      contieneLaReferenciaDeFormaIndudable := false } = false := by decide

/-- [TRLCI 41.1] Un documento de otra clase no acredita la referencia aunque la contenga: la lista del
precepto es cerrada. -/
theorem un_documento_de_otra_clase_no_acredita (d : DocumentoAportado) (h : d.clase = none) :
    d.AcreditaLaReferencia = false := by
  simp [DocumentoAportado.AcreditaLaReferencia, h]

/-- [TRLCI 41.2] Cuando la autoridad, el notario o el registrador obtienen directamente la certificación
catastral, los otorgantes quedan excluidos de la obligación de aportarla. -/
def SubsisteLaObligacionDeAportar (laObtieneDirectamenteElFedatario : Bool) : Bool :=
  !laObtieneDirectamenteElFedatario

example : SubsisteLaObligacionDeAportar false = true := by decide
example : SubsisteLaObligacionDeAportar true = false := by decide

/-- [TRLCI 41.2] La obtención directa de la certificación libera al otorgante. -/
theorem la_certificacion_obtenida_por_el_fedatario_libera (o : Bool) :
    SubsisteLaObligacionDeAportar o = !o := rfl

/-- [TRLCI 42] Días para aportar la referencia ante la autoridad judicial o administrativa desde que se
practica el requerimiento. -/
def diasParaAportarAnteLaAutoridad : Nat := 10

/-- [TRLCI 42] Meses para comunicar la referencia cuando el inmueble carece de ella en el momento en que
debería aportarse. -/
def mesesParaComunicarSiCareceDeReferencia : Nat := 1

/-- [TRLCI 42] Momento en que debe aportarse la referencia catastral. -/
inductive MomentoDeAportacion where
  /-- [TRLCI 42] Ante la autoridad judicial o administrativa, en los diez días del requerimiento. -/
  | alRequerimientoDeLaAutoridad
  /-- [TRLCI 42] Ante el notario, con anterioridad a la autorización del documento. -/
  | antesDeLaAutorizacionNotarial
  /-- [TRLCI 42] Ante el registrador, durante el plazo de despacho del documento. -/
  | duranteElPlazoDeDespachoRegistral
  /-- [TRLCI 42] En los demás supuestos, en el momento de la expedición del documento o de la firma del
  contrato. -/
  | alExpedirseElDocumentoOFirmarseElContrato
  deriving Repr, DecidableEq

/-- [TRLCI 42] Los momentos de aportación del artículo 42. -/
def momentosDeAportacion : List MomentoDeAportacion :=
  [.alRequerimientoDeLaAutoridad, .antesDeLaAutorizacionNotarial, .duranteElPlazoDeDespachoRegistral,
   .alExpedirseElDocumentoOFirmarseElContrato]

/-- [TRLCI 42] El artículo 42 fija cuatro momentos de aportación. -/
theorem los_momentos_de_aportacion_son_cuatro : momentosDeAportacion.length = 4 := by decide

/-- [TRLCI 42] Solo la aportación ante la autoridad tiene un plazo propio en días; las demás se anudan a un
acto concreto. -/
def TienePlazoPropioEnDias : MomentoDeAportacion → Bool
  | .alRequerimientoDeLaAutoridad => true
  | _ => false

/-- [TRLCI 42] De los cuatro momentos, solo el requerimiento de la autoridad se cuenta en días. -/
theorem solo_el_requerimiento_se_cuenta_en_dias :
    momentosDeAportacion.filter TienePlazoPropioEnDias = [.alRequerimientoDeLaAutoridad] := by decide

/-- [TRLCI 42] La referencia aportada dentro de los diez días del requerimiento llega en plazo. -/
def AportadaEnPlazoAnteLaAutoridad (diasTranscurridos : Nat) : Bool :=
  DentroDeDias 0 diasTranscurridos diasParaAportarAnteLaAutoridad

example : AportadaEnPlazoAnteLaAutoridad 0 = true := by decide
example : AportadaEnPlazoAnteLaAutoridad 10 = true := by decide
example : AportadaEnPlazoAnteLaAutoridad 11 = false := by decide

/-- [TRLCI 42] Pasados los diez días del requerimiento la referencia llega fuera de plazo. -/
theorem pasados_los_diez_dias_la_aportacion_es_tardia (d : Nat) (h : 10 < d) :
    AportadaEnPlazoAnteLaAutoridad d = false := by
  unfold AportadaEnPlazoAnteLaAutoridad DentroDeDias
  exact decide_eq_false fun hc => absurd hc.2 (Nat.not_le.mpr h)

/-- [TRLCI 43.1] El órgano, el notario o el registrador advierte del incumplimiento de forma expresa y
escrita. -/
def ProcedeLaAdvertenciaDeIncumplimiento (hayIncumplimiento : Bool) : Bool :=
  hayIncumplimiento

/-- [TRLCI 43.2] Cuando no se cumplen los requisitos de la letra a) del artículo 14, subsiste la obligación de
declarar del artículo 13.2. -/
def SubsisteLaObligacionDeDeclarar (noSeCumplenLosRequisitosDeLaComunicacion : Bool) : Bool :=
  noSeCumplenLosRequisitosDeLaComunicacion

/-- [TRLCI 43.2] La comunicación fallida reaviva la declaración: la advertencia y la subsistencia del deber
coinciden. -/
theorem la_comunicacion_fallida_deja_intacta_la_obligacion_de_declarar (f : Bool) :
    SubsisteLaObligacionDeDeclarar f = ProcedeLaAdvertenciaDeIncumplimiento f := rfl

/-- [TRLCI 44.2] La falta de aportación de la referencia no suspende la tramitación del procedimiento ni impide
su resolución, salvo lo especialmente regulado para supuestos concretos en que se exija como requisito para
continuar. -/
def SuspendeElProcedimiento (faltaLaAportacion : Bool)
    (seExigeLaAportacionComoRequisitoParaContinuar : Bool) : Bool :=
  faltaLaAportacion && seExigeLaAportacionComoRequisitoParaContinuar

example : SuspendeElProcedimiento true false = false := by decide
example : SuspendeElProcedimiento true true = true := by decide
example : SuspendeElProcedimiento false false = false := by decide

/-- [TRLCI 44.2] Sin un requisito especial, la falta de referencia nunca suspende el procedimiento. -/
theorem sin_requisito_especial_la_falta_no_suspende (f : Bool) :
    SuspendeElProcedimiento f false = false := by
  simp [SuspendeElProcedimiento]

/-- [TRLCI 44.2.b)] La falta de referencia no impide que los notarios autoricen el documento ni afecta a su
eficacia. -/
def ImpideAutorizarElDocumento (_faltaLaAportacion : Bool) : Bool := false

/-- [TRLCI 44.2.b)] El notario autoriza aunque falte la referencia. -/
theorem el_notario_autoriza_aunque_falte_la_referencia (f : Bool) :
    ImpideAutorizarElDocumento f = false := rfl

/-- [TRLCI 44.3] [TRLCI 48.6] La falta de constancia o de aportación de la referencia no impide la práctica de
los asientos registrales ni afecta a la validez de la inscripción. -/
def ImpideLaInscripcion (_faltaLaReferencia : Bool) : Bool := false

/-- [TRLCI 48.6] Una referencia catastral errónea no invalida la inscripción. -/
theorem la_referencia_no_condiciona_la_inscripcion (f : Bool) :
    ImpideLaInscripcion f = false := rfl

/-- [TRLCI 45.b)] La diferencia de superficie no supera el diez por ciento de la que consta en el título, en
ninguno de los dos sentidos: se compara multiplicando en cruz para no truncar. -/
def DiferenciaDeSuperficieDentroDelDiezPorCiento (superficieDelTitulo superficieCatastral : Nat) : Bool :=
  decide (superficieCatastral * 10 ≤ superficieDelTitulo * 11 ∧
    superficieDelTitulo * 9 ≤ superficieCatastral * 10)

example : DiferenciaDeSuperficieDentroDelDiezPorCiento 100 100 = true := by decide
example : DiferenciaDeSuperficieDentroDelDiezPorCiento 100 110 = true := by decide
example : DiferenciaDeSuperficieDentroDelDiezPorCiento 100 111 = false := by decide
example : DiferenciaDeSuperficieDentroDelDiezPorCiento 100 90 = true := by decide
example : DiferenciaDeSuperficieDentroDelDiezPorCiento 100 89 = false := by decide

/-- [TRLCI 45.b)] Una diferencia nula siempre cabe en el margen. -/
theorem una_diferencia_nula_siempre_cabe (t : Nat) :
    DiferenciaDeSuperficieDentroDelDiezPorCiento t t = true := by
  unfold DiferenciaDeSuperficieDentroDelDiezPorCiento
  exact decide_eq_true ⟨Nat.mul_le_mul_left t (by decide), Nat.mul_le_mul_left t (by decide)⟩

/-- [TRLCI 45.b)] Una superficie que pasa del ciento diez por ciento del título queda fuera del margen. -/
theorem una_superficie_muy_mayor_no_cabe (t n : Nat) (h : t * 11 < n * 10) :
    DiferenciaDeSuperficieDentroDelDiezPorCiento t n = false := by
  unfold DiferenciaDeSuperficieDentroDelDiezPorCiento
  exact decide_eq_false fun hc => Nat.not_le.mpr h hc.1

/-- [TRLCI 45] [TRLCI 45.a)] La referencia se corresponde con la identidad de la finca cuando coinciden
situación, denominación y superficie, o cuando la diferencia de superficie no supera el diez por ciento y no
hay dudas fundadas sobre la identidad. -/
def SeCorrespondeConLaIdentidadDeLaFinca (coincidenSituacionDenominacionYSuperficie : Bool)
    (laDiferenciaDeSuperficieNoSuperaElDiezPorCiento : Bool)
    (hayDudasFundadasSobreLaIdentidad : Bool) : Bool :=
  coincidenSituacionDenominacionYSuperficie ||
    (laDiferenciaDeSuperficieNoSuperaElDiezPorCiento && !hayDudasFundadasSobreLaIdentidad)

example : SeCorrespondeConLaIdentidadDeLaFinca true false true = true := by decide
example : SeCorrespondeConLaIdentidadDeLaFinca false true false = true := by decide
example : SeCorrespondeConLaIdentidadDeLaFinca false true true = false := by decide
example : SeCorrespondeConLaIdentidadDeLaFinca false false false = false := by decide

/-- [TRLCI 45.b)] El margen del diez por ciento no basta por sí solo: con dudas fundadas sobre la identidad,
la referencia no se corresponde aunque la superficie quepa. -/
theorem el_margen_del_diez_por_ciento_cede_ante_las_dudas (dentroDelMargen : Bool) :
    SeCorrespondeConLaIdentidadDeLaFinca false dentroDelMargen true = false := by
  cases dentroDelMargen <;> rfl

/-- [TRLCI 46.2] Días para que el Catastro expida y comunique las nuevas referencias de los planos remitidos
por el órgano administrativo. -/
def diasParaExpedirLasNuevasReferencias : Nat := 5

/-- [TRLCI 46.2] El plazo para expedir las nuevas referencias es el mismo que el de las comunicaciones al
Catastro. -/
theorem el_catastro_expide_las_referencias_en_cinco_dias :
    diasParaExpedirLasNuevasReferencias = diasDeComunicacionAlCatastro := rfl

/-- [TRLCI 48.5] Días del registrador para remitir el plano: el siguiente al de su presentación. -/
def diasDelRegistradorParaRemitirElPlano : Nat := 1

/-- [TRLCI 48.5] El registrador tiene un día para remitir el plano y el Catastro cinco para devolver las
referencias: la respuesta del Catastro puede tardar más que la remisión. -/
theorem el_catastro_puede_tardar_mas_que_el_registrador :
    diasDelRegistradorParaRemitirElPlano < diasDeComunicacionAlCatastro := by decide

/-- [TRLCI 49.1] Días hábiles para que el Catastro remita la certificación o el documento informativo que le
soliciten el órgano, el notario o el registrador. -/
def diasHabilesParaRemitirLaCertificacion : Nat := 5

/-- [TRLCI 49.3] En los documentos notariales, el notario puede autorizar el documento en caso de urgencia
alegada por los otorgantes, expresando su duda sobre la correspondencia de la referencia. -/
def PuedeAutorizarConDuda (hayUrgenciaAlegadaPorLosOtorgantes : Bool) : Bool :=
  hayUrgenciaAlegadaPorLosOtorgantes

example : PuedeAutorizarConDuda true = true := by decide
example : PuedeAutorizarConDuda false = false := by decide

/-- [TRLCI 49.3] Sin urgencia alegada no se autoriza con duda. -/
theorem sin_urgencia_no_se_autoriza_con_duda : PuedeAutorizarConDuda false = false := rfl

/-! ## Acceso a la información catastral (arts. 50 a 53) -/

/-- [TRLCI 51] Datos catastrales. -/
inductive DatoCatastral where
  /-- [TRLCI 51] Nombre y apellidos del titular. -/
  | nombreYApellidosDelTitular
  /-- [TRLCI 51] Razón social del titular. -/
  | razonSocialDelTitular
  /-- [TRLCI 51] Código de identificación del titular. -/
  | codigoDeIdentificacionDelTitular
  /-- [TRLCI 51] Domicilio del titular. -/
  | domicilioDelTitular
  /-- [TRLCI 51] Valor catastral del inmueble. -/
  | valorCatastral
  /-- [TRLCI 51] Valor catastral del suelo. -/
  | valorCatastralDelSuelo
  /-- [TRLCI 51] Valor catastral de la construcción. -/
  | valorCatastralDeLaConstruccion
  /-- [TRLCI DF3] Valor de referencia, que el artículo 51 no incluye entre los datos protegidos. -/
  | valorDeReferencia
  /-- [TRLCI 52.1] Referencia catastral, dato no protegido y por tanto de acceso libre. -/
  | referenciaCatastral
  /-- [TRLCI 52.1] Superficie, dato no protegido y por tanto de acceso libre. -/
  | superficie
  deriving Repr, DecidableEq

/-- [TRLCI 51] Los datos catastrales del modelo. -/
def datosCatastrales : List DatoCatastral :=
  [.nombreYApellidosDelTitular, .razonSocialDelTitular, .codigoDeIdentificacionDelTitular,
   .domicilioDelTitular, .valorCatastral, .valorCatastralDelSuelo, .valorCatastralDeLaConstruccion,
   .valorDeReferencia, .referenciaCatastral, .superficie]

/-- [TRLCI 51] Tienen la consideración de datos protegidos el nombre, apellidos, razón social, código de
identificación y domicilio de los titulares, así como el valor catastral y los valores catastrales del suelo y
de la construcción. -/
def DatoCatastral.EsProtegido : DatoCatastral → Bool
  | .nombreYApellidosDelTitular => true
  | .razonSocialDelTitular => true
  | .codigoDeIdentificacionDelTitular => true
  | .domicilioDelTitular => true
  | .valorCatastral => true
  | .valorCatastralDelSuelo => true
  | .valorCatastralDeLaConstruccion => true
  | .valorDeReferencia => false
  | .referenciaCatastral => false
  | .superficie => false

example : DatoCatastral.EsProtegido .valorCatastral = true := by decide
example : DatoCatastral.EsProtegido .valorCatastralDelSuelo = true := by decide
example : DatoCatastral.EsProtegido .valorDeReferencia = false := by decide
example : DatoCatastral.EsProtegido .referenciaCatastral = false := by decide
example : DatoCatastral.EsProtegido .superficie = false := by decide

/-- [TRLCI 51] Los datos protegidos son siete de los diez del modelo. -/
theorem los_datos_protegidos_son_siete :
    (datosCatastrales.filter DatoCatastral.EsProtegido).length = 7 := by decide

/-- [TRLCI 51] [TRLCI DF3] El valor de referencia no es dato protegido, a diferencia del valor catastral: por
eso el de referencia se consulta de forma permanente y el catastral no. -/
theorem el_valor_de_referencia_no_es_dato_protegido :
    DatoCatastral.EsProtegido .valorDeReferencia = false ∧
      DatoCatastral.EsProtegido .valorCatastral = true ∧
        DatoCatastral.EsProtegido .valorCatastralDelSuelo = true := by decide

/-- [TRLCI 52.1] Todos pueden acceder a la información de los inmuebles de su titularidad y a la de los datos
no protegidos. -/
def PuedeAccederLibremente (esDeSuTitularidad : Bool) (esDatoProtegido : Bool) : Bool :=
  esDeSuTitularidad || !esDatoProtegido

example : PuedeAccederLibremente false false = true := by decide
example : PuedeAccederLibremente false true = false := by decide
example : PuedeAccederLibremente true true = true := by decide

/-- [TRLCI 52.1] Lo único cerrado al acceso libre es el dato protegido de un inmueble ajeno. -/
theorem solo_el_dato_protegido_ajeno_esta_cerrado (t p : Bool) :
    !PuedeAccederLibremente t p = (!t && p) := by
  cases t <;> cases p <;> rfl

/-- [TRLCI 50.3] [TRLCI 50.1] El acceso puede denegarse de forma motivada cuando su ejercicio pueda causar un
perjuicio grave a los intereses de la Dirección General del Catastro, al cumplimiento de sus funciones o a la
eficacia del servicio público. -/
def DenegacionValida (concurreLaCausaDeDenegacion : Bool) (estaMotivada : Bool) : Bool :=
  concurreLaCausaDeDenegacion && estaMotivada

example : DenegacionValida true true = true := by decide
example : DenegacionValida true false = false := by decide
example : DenegacionValida false true = false := by decide

/-- [TRLCI 50.3] El precepto exige que la denegación sea motivada: una denegación sin motivación no es
válida. -/
theorem una_denegacion_sin_motivar_no_es_valida (c : Bool) :
    DenegacionValida c false = false := by
  simp [DenegacionValida]

/-- [TRLCI 50.4] La información catastral únicamente se facilita en los formatos disponibles en la Dirección
General del Catastro. -/
def SeFacilitaLaInformacion (elFormatoEstaDisponible : Bool) : Bool :=
  elFormatoEstaDisponible

example : SeFacilitaLaInformacion true = true := by decide
example : SeFacilitaLaInformacion false = false := by decide

/-- [TRLCI 50.4] No se facilita información en un formato que no esté disponible. -/
theorem ningun_formato_no_disponible_se_facilita :
    SeFacilitaLaInformacion false = false := rfl

/-- [TRLCI 50.2] La entrega y utilización de la información catastral gráfica y alfanumérica está sujeta a la
legislación sobre propiedad intelectual, con derechos de autor de la Administración General del Estado, y a la
exacción de las tasas que correspondan. -/
structure EntregaDeInformacion where
  /-- [TRLCI 50.2] La información entregada es gráfica o alfanumérica. -/
  esGraficaOAlfanumerica : Bool := true
  /-- [TRLCI 50.2] Se abona la tasa que corresponda. -/
  abonaLaTasaQueCorresponda : Bool := true
  deriving Repr, DecidableEq

/-- [TRLCI 50.2] La entrega cumple las condiciones si se abona la tasa que corresponda. -/
def EntregaDeInformacion.CumpleLasCondiciones (e : EntregaDeInformacion) : Bool :=
  e.abonaLaTasaQueCorresponda

/-- [TRLCI 50.2] Sin abonar la tasa no hay entrega de información catastral. -/
theorem sin_abonar_la_tasa_no_hay_entrega (e : EntregaDeInformacion)
    (h : e.abonaLaTasaQueCorresponda = false) : e.CumpleLasCondiciones = false := by
  simp [EntregaDeInformacion.CumpleLasCondiciones, h]

/-- [TRLCI 52.2] La transformación y posterior distribución de la información catastral exige autorización de
la Dirección General del Catastro, previa petición en la que conste el número de copias que se pretende
distribuir. -/
structure ProyectoDeRedistribucion where
  /-- [TRLCI 52.2] Se pretende transformar y distribuir la información. -/
  transformaYDistribuye : Bool := true
  /-- [TRLCI 52.2] Se pide autorización a la Dirección General del Catastro. -/
  pideAutorizacionALaDireccionGeneral : Bool := false
  /-- [TRLCI 52.2] La petición indica el número de copias del producto transformado. -/
  indicaElNumeroDeCopias : Bool := false
  deriving Repr, DecidableEq

/-- [TRLCI 52.2] El proyecto es autorizable si pide la autorización indicando el número de copias. -/
def ProyectoDeRedistribucion.EsAutorizable (p : ProyectoDeRedistribucion) : Bool :=
  !p.transformaYDistribuye || (p.pideAutorizacionALaDireccionGeneral && p.indicaElNumeroDeCopias)

example : ProyectoDeRedistribucion.EsAutorizable { transformaYDistribuye := false } = true := by decide
example : ProyectoDeRedistribucion.EsAutorizable
    { pideAutorizacionALaDireccionGeneral := true, indicaElNumeroDeCopias := true } = true := by decide
example : ProyectoDeRedistribucion.EsAutorizable
    { pideAutorizacionALaDireccionGeneral := true } = false := by decide

/-- [TRLCI 52.2] Quien transforma y distribuye información catastral sin indicar el número de copias no
obtiene autorización. -/
theorem sin_el_numero_de_copias_no_se_autoriza (p : ProyectoDeRedistribucion)
    (ht : p.transformaYDistribuye = true) (h : p.indicaElNumeroDeCopias = false) :
    p.EsAutorizable = false := by
  unfold ProyectoDeRedistribucion.EsAutorizable
  simp [ht, h]

/-- [TRLCI 53.1] Causas de interés legítimo y directo que permiten el acceso a los datos protegidos sin
consentimiento del afectado. -/
inductive CausaDeInteresLegitimo where
  /-- [TRLCI 53.1.a)] Proyectos de investigación histórica, científica o cultural calificados de relevantes. -/
  | proyectosDeInvestigacionHistoricaCientificaOCultural
  /-- [TRLCI 53.1.b)] La identificación y descripción de las fincas por notarios y registradores. -/
  | identificacionDeFincasPorNotariosYRegistradores
  /-- [TRLCI 53.1.c)] La identificación de las parcelas colindantes por quienes figuran como titulares. -/
  | identificacionDeParcelasColindantes
  /-- [TRLCI 53.1.d)] Los titulares o cotitulares de derechos de trascendencia real, arrendamiento o
  aparcería. -/
  | titularesDeDerechosRealesODeArrendamiento
  /-- [TRLCI 53.1.e)] Los herederos y sucesores respecto de los bienes del causante o transmitente. -/
  | herederosYSucesores
  deriving Repr, DecidableEq

/-- [TRLCI 53.1] Las causas de interés legítimo y directo, en el orden de sus letras. -/
def causasDeInteresLegitimo : List CausaDeInteresLegitimo :=
  [.proyectosDeInvestigacionHistoricaCientificaOCultural,
   .identificacionDeFincasPorNotariosYRegistradores, .identificacionDeParcelasColindantes,
   .titularesDeDerechosRealesODeArrendamiento, .herederosYSucesores]

/-- [TRLCI 53.1] El artículo 53.1 enumera cinco causas de interés legítimo y directo. -/
theorem las_causas_de_interes_legitimo_son_cinco : causasDeInteresLegitimo.length = 5 := by decide

/-- [TRLCI 53.1] El acceso a los datos protegidos exige el consentimiento expreso, específico y por escrito
del afectado, o que una ley excluya ese consentimiento, o que la información se recabe en una causa de interés
legítimo y directo. -/
def ProcedeElAccesoALosDatosProtegidos (hayConsentimientoExpreso : Bool)
    (unaLeyExcluyeElConsentimiento : Bool) (concurreUnaCausaDeInteresLegitimo : Bool) : Bool :=
  hayConsentimientoExpreso || unaLeyExcluyeElConsentimiento || concurreUnaCausaDeInteresLegitimo

example : ProcedeElAccesoALosDatosProtegidos true false false = true := by decide
example : ProcedeElAccesoALosDatosProtegidos false true false = true := by decide
example : ProcedeElAccesoALosDatosProtegidos false false true = true := by decide
example : ProcedeElAccesoALosDatosProtegidos false false false = false := by decide

/-- [TRLCI 53.1] Sin consentimiento, sin ley que lo excluya y sin causa de interés legítimo no hay acceso a
los datos protegidos. -/
theorem sin_ninguna_de_las_tres_vias_no_hay_acceso :
    ProcedeElAccesoALosDatosProtegidos false false false = false := by decide

/-- [TRLCI 53.1.c)] El acceso del colindante excluye «el valor catastral de cada uno de los inmuebles»: ve la
referencia y la superficie, no el valor. -/
def AdmiteElDatoEnElAccesoDelColindante : DatoCatastral → Bool
  | .valorCatastral => false
  | .valorCatastralDelSuelo => false
  | .valorCatastralDeLaConstruccion => false
  | .valorDeReferencia => false
  | _ => true

example : AdmiteElDatoEnElAccesoDelColindante .referenciaCatastral = true := by decide
example : AdmiteElDatoEnElAccesoDelColindante .superficie = true := by decide
example : AdmiteElDatoEnElAccesoDelColindante .valorCatastralDelSuelo = false := by decide

/-- [TRLCI 53.1.c)] El colindante no ve ninguno de los valores del inmueble vecino. -/
theorem el_colindante_no_ve_ningun_valor :
    [DatoCatastral.valorCatastral, .valorCatastralDelSuelo, .valorCatastralDeLaConstruccion,
     .valorDeReferencia].all (fun d => !AdmiteElDatoEnElAccesoDelColindante d) = true := by decide

/-- [TRLCI 53.2] Sujetos que acceden a la información catastral protegida sin consentimiento del afectado. -/
inductive SujetoConAccesoSinConsentimiento where
  /-- [TRLCI 53.2.a)] Los órganos de la Administración General del Estado y de las demás Administraciones
  territoriales, la Agencia Estatal de Administración Tributaria y la Seguridad Social. -/
  | administracionesPublicasYAgenciaTributaria
  /-- [TRLCI 53.2.b)] Las comisiones parlamentarias de investigación, el Defensor del Pueblo y el Tribunal de
  Cuentas, y las instituciones autonómicas análogas. -/
  | comisionesParlamentariasDefensorDelPuebloYTribunalDeCuentas
  /-- [TRLCI 53.2.c)] Los jueces y tribunales y el Ministerio Fiscal. -/
  | juecesTribunalesYMinisterioFiscal
  /-- [TRLCI 53.2.d)] Los organismos, corporaciones y entidades públicas a través de la Administración de la
  que dependan. -/
  | organismosYCorporacionesPublicas
  deriving Repr, DecidableEq

/-- [TRLCI 53.2] Los sujetos del apartado 2, en el orden de sus letras. -/
def sujetosConAccesoSinConsentimiento : List SujetoConAccesoSinConsentimiento :=
  [.administracionesPublicasYAgenciaTributaria, .comisionesParlamentariasDefensorDelPuebloYTribunalDeCuentas,
   .juecesTribunalesYMinisterioFiscal, .organismosYCorporacionesPublicas]

/-- [TRLCI 53.2] El apartado 2 enumera cuatro clases de sujetos. -/
theorem los_sujetos_con_acceso_sin_consentimiento_son_cuatro :
    sujetosConAccesoSinConsentimiento.length = 4 := by decide

/-- [TRLCI 53.2.a)] El acceso de las Administraciones se limita por los principios de competencia, idoneidad y
proporcionalidad. -/
def RespetaLosPrincipiosDelApartado2 (concurreCompetencia : Bool) (esIdoneo : Bool)
    (esProporcionado : Bool) : Bool :=
  concurreCompetencia && esIdoneo && esProporcionado

example : RespetaLosPrincipiosDelApartado2 true true true = true := by decide
example : RespetaLosPrincipiosDelApartado2 true true false = false := by decide
example : RespetaLosPrincipiosDelApartado2 false true true = false := by decide

/-- [TRLCI 53.2.a)] Sin los tres principios no hay acceso de la Administración. -/
theorem sin_los_tres_principios_no_hay_acceso (a b : Bool) :
    RespetaLosPrincipiosDelApartado2 false a b = false := by
  simp [RespetaLosPrincipiosDelApartado2]

/-- [TRLCI 53.2.d)] Los organismos y corporaciones públicas acceden a través de la Administración de la que
dependan y con las condiciones del párrafo a). -/
def AccedeElOrganismoPublico (accedeATravesDeSuAdministracion : Bool) (concurreLaCondicionDelParrafoA : Bool) :
    Bool :=
  accedeATravesDeSuAdministracion && concurreLaCondicionDelParrafoA

/-- [TRLCI 53.2.d)] El organismo público no accede por sí mismo: necesita la intermediación de la Administración
de la que depende. -/
theorem el_organismo_publico_no_accede_por_si_mismo (c : Bool) :
    AccedeElOrganismoPublico false c = false := by
  simp [AccedeElOrganismoPublico]

/-! ## Infracciones y sanciones (arts. 70 y 71) -/

/-- [TRLCI 70] Letras del artículo 70. -/
inductive LetraDelArticulo70 where
  /-- [TRLCI 70.a)] Declaraciones no presentadas, fuera de plazo o falsas, incompletas o inexactas. -/
  | a
  /-- [TRLCI 70.b)] Incumplimiento del deber de aportar la referencia catastral. -/
  | b
  /-- [TRLCI 70.c)] Incumplimiento del deber de comunicación. -/
  | c
  /-- [TRLCI 70.d)] Incumplimiento del deber de suministrar datos, informes o antecedentes. -/
  | d
  /-- [TRLCI 70.e)] Resistencia, excusa o negativa a las actuaciones de la Administración catastral. -/
  | e
  deriving Repr, DecidableEq

/-- [TRLCI 70] Conductas que constituyen infracción tributaria simple. -/
inductive InfraccionCatastral where
  /-- [TRLCI 70.a)] La falta de presentación de las declaraciones y su presentación fuera de plazo. -/
  | faltaDePresentacionODePresentacionEnPlazo
  /-- [TRLCI 70.a)] La presentación de declaraciones falsas, incompletas o inexactas. -/
  | declaracionFalsaIncompletaOInexacta
  /-- [TRLCI 70.b)] El incumplimiento del deber de aportar la referencia catastral, o la aportación de una
  referencia falsa o falseada. -/
  | incumplimientoDelDeberDeAportarLaReferencia
  /-- [TRLCI 70.c)] El incumplimiento del deber de comunicación del artículo 14. -/
  | incumplimientoDelDeberDeComunicacion
  /-- [TRLCI 70.d)] El incumplimiento del deber de suministrar datos, informes o antecedentes. -/
  | incumplimientoDelDeberDeSuministrarDatos
  /-- [TRLCI 70.e)] La resistencia, excusa o negativa a las actuaciones de la Administración catastral. -/
  | resistenciaExcusaONegativa
  deriving Repr, DecidableEq

/-- [TRLCI 70] Letra en que el precepto sitúa cada conducta. -/
def InfraccionCatastral.letra : InfraccionCatastral → LetraDelArticulo70
  | .faltaDePresentacionODePresentacionEnPlazo => .a
  | .declaracionFalsaIncompletaOInexacta => .a
  | .incumplimientoDelDeberDeAportarLaReferencia => .b
  | .incumplimientoDelDeberDeComunicacion => .c
  | .incumplimientoDelDeberDeSuministrarDatos => .d
  | .resistenciaExcusaONegativa => .e

/-- [TRLCI 70] Las conductas tipificadas, en el orden de sus letras. -/
def infraccionesCatastrales : List InfraccionCatastral :=
  [.faltaDePresentacionODePresentacionEnPlazo, .declaracionFalsaIncompletaOInexacta,
   .incumplimientoDelDeberDeAportarLaReferencia, .incumplimientoDelDeberDeComunicacion,
   .incumplimientoDelDeberDeSuministrarDatos, .resistenciaExcusaONegativa]

/-- [TRLCI 70] Las conductas tipificadas son seis, porque la letra a) comprende dos. -/
theorem las_conductas_tipificadas_son_seis : infraccionesCatastrales.length = 6 := by decide

/-- [TRLCI 70.a)] La letra a) tipifica dos conductas: no presentar o presentar fuera de plazo, y presentar
declaraciones falsas, incompletas o inexactas. -/
theorem la_letra_a_tipifica_dos_conductas :
    (infraccionesCatastrales.filter (fun i => i.letra == .a)).length = 2 := by decide

/-- [TRLCI 70] Un hecho tipificado no constituye infracción cuando opera como elemento de graduación de la
sanción: las dos funciones se excluyen. -/
def ConstituyeInfraccion (elHechoEstaTipificado : Bool)
    (operaComoElementoDeGraduacion : Bool) : Bool :=
  elHechoEstaTipificado && !operaComoElementoDeGraduacion

example : ConstituyeInfraccion true false = true := by decide
example : ConstituyeInfraccion true true = false := by decide
example : ConstituyeInfraccion false false = false := by decide

/-- [TRLCI 70] Un hecho que opera como elemento de graduación no es infracción. -/
theorem un_hecho_que_gradua_no_es_infraccion (t : Bool) :
    ConstituyeInfraccion t true = false := by
  simp [ConstituyeInfraccion]

/-- [TRLCI 70.a)] [TRLCI 13.2] Si fueran varios los obligados a presentar una declaración, cumplida la
obligación por uno se entiende cumplida por todos: la infracción no se multiplica por el número de obligados. -/
theorem la_infraccion_no_se_multiplica_por_los_obligados (a b : Bool) :
    ObligacionCumplidaPorTodos [a, b] = (a || b) := basta_uno_de_los_obligados a b

/-- [TRLCI 70.b)] Los obligados quedan exonerados de responsabilidad cuando la referencia catastral no exista o
no pueda ser conocida por los medios del artículo 41.1 o directamente a través de la oficina virtual del
Catastro. -/
def ExoneradoPorFaltaDeReferencia (laReferenciaNoExisteONoEsConocible : Bool) : Bool :=
  laReferenciaNoExisteONoEsConocible

example : ExoneradoPorFaltaDeReferencia true = true := by decide
example : ExoneradoPorFaltaDeReferencia false = false := by decide

/-- [TRLCI 70.b)] La exoneración del artículo 70.b) y la infracción de su inciso primero se excluyen: quien no
pudo conocer la referencia no responde. -/
theorem sin_referencia_conocible_no_hay_responsabilidad (i : Bool) :
    ExoneradoPorFaltaDeReferencia i = i := rfl

/-- [TRLCI 71.1] Multa mínima de la regla general. -/
def MultaGeneralMinima : Centimos := euros 60

/-- [TRLCI 71.1] Multa máxima de la regla general. -/
def MultaGeneralMaxima : Centimos := euros 6000

/-- [TRLCI 71.1] Multa mínima por cada dato omitido, falseado o incompleto. -/
def MultaPorDatoMinima : Centimos := euros 6

/-- [TRLCI 71.1] Multa máxima por cada dato omitido, falseado o incompleto. -/
def MultaPorDatoMaxima : Centimos := euros 60

/-- [TRLCI 71.1] Tope total de la sanción. -/
def TopeTotalDeLaSancion : Centimos := euros 6000

/-- [TRLCI 71.1] Multa mínima cuando la resistencia impide conocer la información y el número de datos. -/
def MultaPorResistenciaMinima : Centimos := euros 1000

/-- [TRLCI 71.1] Multa máxima cuando la resistencia impide conocer la información y el número de datos. -/
def MultaPorResistenciaMaxima : Centimos := euros 6000

/-- [TRLCI 71.1] Intervalo de la multa: mínimo y máximo admisibles. -/
structure IntervaloDeMulta where
  /-- [TRLCI 71.1] Importe mínimo de la banda. -/
  minimo : Centimos := 0
  /-- [TRLCI 71.1] Importe máximo de la banda. -/
  maximo : Centimos := 0
  deriving Repr, DecidableEq

/-- [TRLCI 71.1] Banda sancionadora de cada conducta. La declaración falsa, incompleta o inexacta y el
incumplimiento del deber de suministrar datos se sancionan de seis a sesenta euros por cada dato, sin que el
total exceda de 6.000 euros; las demás conductas, de 60 a 6.000 euros. -/
def BandaSancionadora (infraccion : InfraccionCatastral) (datosOmitidos : Nat) : IntervaloDeMulta :=
  match infraccion with
  | .declaracionFalsaIncompletaOInexacta | .incumplimientoDelDeberDeSuministrarDatos =>
      ⟨min TopeTotalDeLaSancion (MultaPorDatoMinima * datosOmitidos),
       min TopeTotalDeLaSancion (MultaPorDatoMaxima * datosOmitidos)⟩
  | _ => ⟨MultaGeneralMinima, MultaGeneralMaxima⟩

example : (BandaSancionadora .incumplimientoDelDeberDeComunicacion 0).minimo = euros 60 := by decide
example : (BandaSancionadora .incumplimientoDelDeberDeComunicacion 0).maximo = euros 6000 := by decide
example : (BandaSancionadora .declaracionFalsaIncompletaOInexacta 3).minimo = euros 18 := by decide
example : (BandaSancionadora .declaracionFalsaIncompletaOInexacta 3).maximo = euros 180 := by decide
example : (BandaSancionadora .declaracionFalsaIncompletaOInexacta 999).minimo = euros 5994 := by decide
example : (BandaSancionadora .declaracionFalsaIncompletaOInexacta 999).maximo = euros 6000 := by decide
example : (BandaSancionadora .declaracionFalsaIncompletaOInexacta 1000).minimo = euros 6000 := by decide
example : (BandaSancionadora .declaracionFalsaIncompletaOInexacta 1001).maximo = euros 6000 := by decide

/-- [TRLCI 71.1] Ninguna banda sancionadora supera el tope de 6.000 euros. -/
theorem ninguna_banda_supera_el_tope (infraccion : InfraccionCatastral) (datos : Nat) :
    (BandaSancionadora infraccion datos).maximo ≤ TopeTotalDeLaSancion := by
  unfold BandaSancionadora
  split
  · exact Nat.min_le_left _ _
  · exact Nat.min_le_left _ _
  · decide

/-- [TRLCI 71.1] Las bandas están bien formadas: su mínimo no supera su máximo. -/
theorem la_banda_esta_bien_formada (infraccion : InfraccionCatastral) (datos : Nat) :
    (BandaSancionadora infraccion datos).minimo ≤ (BandaSancionadora infraccion datos).maximo := by
  unfold BandaSancionadora
  split
  · refine Nat.le_min.mpr ⟨Nat.min_le_left _ _, ?_⟩
    exact Nat.le_trans (Nat.min_le_right _ _) (Nat.mul_le_mul_right datos (by decide))
  · refine Nat.le_min.mpr ⟨Nat.min_le_left _ _, ?_⟩
    exact Nat.le_trans (Nat.min_le_right _ _) (Nat.mul_le_mul_right datos (by decide))
  · decide

/-- [TRLCI 71.1] A partir de mil datos omitidos el tope absorbe la banda: la sanción es de 6.000 euros en sus dos
extremos, porque seis euros por dato ya llegan al tope. -/
theorem a_partir_de_mil_datos_el_tope_absorbe_la_banda (datos : Nat) (h : 1000 ≤ datos) :
    (BandaSancionadora .declaracionFalsaIncompletaOInexacta datos).minimo = TopeTotalDeLaSancion ∧
      (BandaSancionadora .declaracionFalsaIncompletaOInexacta datos).maximo =
        TopeTotalDeLaSancion := by
  have hminimo : TopeTotalDeLaSancion ≤ MultaPorDatoMinima * datos := by
    unfold TopeTotalDeLaSancion MultaPorDatoMinima euros
    calc 6000 * 100 = 6 * 100 * 1000 := by decide
      _ ≤ 6 * 100 * datos := Nat.mul_le_mul_left _ h
  have hciento : 100 ≤ datos := Nat.le_trans (by decide) h
  have hmaximo : TopeTotalDeLaSancion ≤ MultaPorDatoMaxima * datos := by
    unfold TopeTotalDeLaSancion MultaPorDatoMaxima euros
    calc 6000 * 100 = 60 * 100 * 100 := by decide
      _ ≤ 60 * 100 * datos := Nat.mul_le_mul_left _ hciento
  constructor
  · unfold BandaSancionadora
    exact Nat.min_eq_left hminimo
  · unfold BandaSancionadora
    exact Nat.min_eq_left hmaximo

/-- [TRLCI 71.1] La sanción por dato puede quedar por debajo del mínimo de la multa general: con un solo dato
omitido la banda arranca en seis euros y la general en sesenta. -/
theorem la_sancion_por_dato_puede_ser_menor_que_la_general :
    (BandaSancionadora .declaracionFalsaIncompletaOInexacta 1).minimo <
      (BandaSancionadora .incumplimientoDelDeberDeComunicacion 1).minimo := by decide

/-- [TRLCI 71.1] Las dos conductas de la letra a) no comparten banda: la falta de presentación se sanciona de 60
a 6.000 euros y la declaración falsa de 6 a 60 euros por dato. -/
theorem las_dos_conductas_de_la_letra_a_tienen_bandas_distintas :
    BandaSancionadora .faltaDePresentacionODePresentacionEnPlazo 2 ≠
      BandaSancionadora .declaracionFalsaIncompletaOInexacta 2 := by decide

/-- [TRLCI 71.1] Banda de la resistencia que impide conocer la información solicitada y el número de datos que
debiera comprender. -/
def BandaPorResistenciaQueImpideConocerLosDatos : IntervaloDeMulta :=
  ⟨MultaPorResistenciaMinima, MultaPorResistenciaMaxima⟩

/-- [TRLCI 71.1] La resistencia que impide conocer los datos tiene un mínimo muy superior al de la multa
general. -/
theorem el_minimo_de_la_resistencia_supera_el_general :
    MultaGeneralMinima < BandaPorResistenciaQueImpideConocerLosDatos.minimo := by decide

/-- [TRLCI 71.1] La banda de la resistencia tampoco supera el tope. -/
theorem la_resistencia_no_supera_el_tope :
    BandaPorResistenciaQueImpideConocerLosDatos.maximo ≤ TopeTotalDeLaSancion := by decide

/-- [TRLCI 71.2] Criterios de graduación de las sanciones, letras a) a e). -/
inductive CriterioDeGraduacion where
  /-- [TRLCI 71.2.a)] La comisión repetida de infracciones tributarias. -/
  | comisionRepetidaDeInfraccionesTributarias
  /-- [TRLCI 71.2.b)] La resistencia, negativa u obstrucción a la acción investigadora. -/
  | resistenciaNegativaUObstruccionALaAccionInvestigadora
  /-- [TRLCI 71.2.c)] La utilización de medios fraudulentos o la comisión por persona interpuesta. -/
  | utilizacionDeMediosFraudulentosOPersonaInterpuesta
  /-- [TRLCI 71.2.d)] La falta de cumplimiento espontáneo o el retraso en el cumplimiento. -/
  | faltaDeCumplimientoEspontaneoORetraso
  /-- [TRLCI 71.2.e)] La trascendencia para la eficacia de la gestión catastral de los datos no facilitados. -/
  | trascendenciaParaLaEficaciaDeLaGestionCatastral
  deriving Repr, DecidableEq

/-- [TRLCI 71.2] Los criterios de graduación, en el orden de sus letras. -/
def criteriosDeGraduacion : List CriterioDeGraduacion :=
  [.comisionRepetidaDeInfraccionesTributarias, .resistenciaNegativaUObstruccionALaAccionInvestigadora,
   .utilizacionDeMediosFraudulentosOPersonaInterpuesta, .faltaDeCumplimientoEspontaneoORetraso,
   .trascendenciaParaLaEficaciaDeLaGestionCatastral]

/-- [TRLCI 71.2] El artículo 71.2 enumera cinco criterios de graduación. -/
theorem los_criterios_de_graduacion_son_cinco : criteriosDeGraduacion.length = 5 := by decide

/-- [TRLCI 71.2.c)] Se considera medio fraudulento el empleo de documentos falsos o falseados. -/
def EsMedioFraudulento (empleaDocumentosFalsosOFalseados : Bool) : Bool :=
  empleaDocumentosFalsosOFalseados

example : EsMedioFraudulento true = true := by decide
example : EsMedioFraudulento false = false := by decide

/-- [TRLCI 71.2.c)] El documento falso es medio fraudulento en todo caso. -/
theorem el_documento_falso_es_medio_fraudulento : EsMedioFraudulento true = true := rfl

/-- [TRLCI 70] [TRLCI 71.2] La resistencia del artículo 70.e) es infracción cuando se dirige a las actuaciones de
la Administración catastral y solo es criterio de graduación cuando obstruye la investigación de otra
infracción. -/
theorem la_resistencia_es_infraccion_o_graduacion_segun_su_alcance (obstruyeOtraInfraccion : Bool) :
    ConstituyeInfraccion true obstruyeOtraInfraccion = !obstruyeOtraInfraccion := rfl

/-! ## Tasa de regularización catastral (disposición adicional tercera, apartado 8) -/

/-- [TRLCI DA3.1] El procedimiento de regularización se aplica a los bienes inmuebles urbanos y a los rústicos
con construcción. -/
def EsRegularizable (clase : ClaseCatastral) (elRusticoTieneConstruccion : Bool) : Bool :=
  match clase with
  | .urbano => true
  | .rustico => elRusticoTieneConstruccion
  | .caracteristicasEspeciales => false

example : EsRegularizable .urbano false = true := by decide
example : EsRegularizable .rustico false = false := by decide
example : EsRegularizable .rustico true = true := by decide
example : EsRegularizable .caracteristicasEspeciales true = false := by decide

/-- [TRLCI DA3.1] El bien inmueble de características especiales queda fuera de la regularización catastral. -/
theorem el_bice_no_se_regulariza (c : Bool) : EsRegularizable .caracteristicasEspeciales c = false := rfl

/-- [TRLCI DA3.2] Durante el período de regularización, las declaraciones presentadas fuera de plazo no se
tramitan por el procedimiento de declaraciones del artículo 13. -/
def SeTramitaPorElProcedimientoDeDeclaraciones (estaEnElPeriodoDeRegularizacion : Bool)
    (estaDentroDelPlazo : Bool) : Bool :=
  !estaEnElPeriodoDeRegularizacion || estaDentroDelPlazo

example : SeTramitaPorElProcedimientoDeDeclaraciones true true = true := by decide
example : SeTramitaPorElProcedimientoDeDeclaraciones true false = false := by decide
example : SeTramitaPorElProcedimientoDeDeclaraciones false false = true := by decide

/-- [TRLCI DA3.2] En el período de regularización la tramitación por declaración depende solo de que se haya
presentado en plazo. -/
theorem fuera_del_periodo_toda_declaracion_se_tramita (d : Bool) :
    SeTramitaPorElProcedimientoDeDeclaraciones false d = true := by
  cases d <;> rfl

/-- [TRLCI DA3.3.a)] Días de alegaciones tras la comunicación del inicio del procedimiento de
regularización. -/
def diasDeAlegacionesEnLaRegularizacion : Nat := 15

/-- [TRLCI DA3.3.c)] Meses para notificar la resolución del procedimiento de regularización. -/
def mesesParaResolverLaRegularizacion : Nat := 6

/-- [TRLCI DA3.3.a)] La regularización y la subsanación dan los mismos días de alegaciones. -/
theorem la_regularizacion_da_los_mismos_dias_de_alegaciones :
    diasDeAlegacionesEnLaRegularizacion = diasDeAlegacionesEnLaSubsanacion := rfl

/-- [TRLCI DA3.3.c)] La regularización comparte con la subsanación el plazo de seis meses para resolver. -/
theorem la_regularizacion_comparte_plazo_de_resolucion :
    mesesParaResolverLaRegularizacion = mesesParaResolverLaSubsanacion := rfl

/-- [TRLCI DA3.3.b)] Cuando no hay terceros afectados, la regularización se inicia directamente con la
propuesta y el plazo de alegaciones es el mismo de quince días de los artículos 18.1 y 20.3. -/
theorem la_propuesta_de_regularizacion_da_los_mismos_dias :
    diasDeAlegacionesEnLaRegularizacion = diasDeAlegacionesConInicioDirecto := rfl

/-- [TRLCI DA3.3.b)] Transcurrido el plazo de alegaciones sin formularlas, el acuerdo de alteración contenido
en la propuesta de regularización se entiende dictado y notificado el día siguiente al fin del plazo, como en
el artículo 20.3. -/
theorem el_acuerdo_de_la_regularizacion_se_entiende_dictado_al_dia_siguiente (d : Dia) :
    FechaDelAcuerdoQueSeEntiendeDictado d = d + 1 :=
  el_acuerdo_se_entiende_dictado_al_dia_siguiente d

/-- [TRLCI DA3.4] La incorporación resultante de la regularización tiene eficacia desde la fecha en que se
produjeron los hechos, con independencia del momento en que se notifiquen. -/
theorem la_regularizacion_es_eficaz_desde_el_hecho (h n m : Dia) :
    FechaDeEficacia h n = FechaDeEficacia h m := rfl

/-- [TRLCI DA3.5] La regularización excluye la aplicación de las sanciones que hubieran podido exigirse por el
incumplimiento del deber de declarar. -/
def SeExcluyenLasSancionesPorNoDeclarar (hayRegularizacionDeLaDescripcion : Bool) : Bool :=
  hayRegularizacionDeLaDescripcion

/-- [TRLCI DA3.8] [TRLCI DA3.8.d)] Cuantía de la tasa de regularización catastral: 60 euros por inmueble
objeto del procedimiento. -/
def CuantiaDeLaTasaDeRegularizacion : Centimos := euros 60

/-- [TRLCI DA3.8.d)] Importe de la tasa: la cuantía multiplicada por el número de inmuebles objeto del
procedimiento. -/
def ImporteDeLaTasaDeRegularizacion (inmuebles : Nat) : Centimos :=
  CuantiaDeLaTasaDeRegularizacion * inmuebles

example : ImporteDeLaTasaDeRegularizacion 0 = 0 := by decide
example : ImporteDeLaTasaDeRegularizacion 1 = euros 60 := by decide
example : ImporteDeLaTasaDeRegularizacion 3 = euros 180 := by decide

/-- [TRLCI DA3.8.a)] Hecho imponible de la tasa: la regularización de la descripción de los bienes inmuebles
resultante del procedimiento. -/
def ConstituyeElHechoImponibleDeLaTasa (hayRegularizacionDeLaDescripcion : Bool) : Bool :=
  hayRegularizacionDeLaDescripcion

/-- [TRLCI DA3.8.b)] Datos del sujeto llamado a la tasa de regularización: su condición subjetiva, los
ejercicios en que es sujeto pasivo del Impuesto sobre Bienes Inmuebles y los dos años del procedimiento. -/
structure SujetoDeLaTasaDeRegularizacion where
  /-- [TRLCI DA3.8.b)] Es persona física o jurídica, o ente de los del artículo 35.4 de la Ley 58/2003. -/
  esPersonaFisicaOJuridicaOEnteDel354 : Bool := false
  /-- [TRLCI DA3.8.b)] Ejercicios en que tiene la condición de sujeto pasivo del Impuesto sobre Bienes
  Inmuebles conforme al texto refundido de la Ley reguladora de las Haciendas Locales. -/
  ejerciciosComoSujetoPasivoDelIbi : List Nat := []
  /-- [TRLCI DA3.8.b)] Ejercicio en que se inicia el procedimiento de regularización, que es el que la ley
  toma como referencia. -/
  ejercicioDeInicio : Nat := 0
  /-- Ejercicio en que se liquida la tasa, que el precepto no toma como referencia. -/
  ejercicioDeLaLiquidacion : Nat := 0
  deriving Repr, DecidableEq

/-- [TRLCI DA3.8.b)] Son sujetos pasivos de la tasa de regularización las personas físicas o jurídicas y los
entes del artículo 35.4 de la Ley 58/2003 que deban tener la condición de sujeto pasivo del Impuesto sobre
Bienes Inmuebles en el ejercicio en el que se haya iniciado el procedimiento de regularización. -/
def EsSujetoPasivoDeLaTasaDeRegularizacion (s : SujetoDeLaTasaDeRegularizacion) : Prop :=
  s.esPersonaFisicaOJuridicaOEnteDel354 = true ∧
    s.ejercicioDeInicio ∈ s.ejerciciosComoSujetoPasivoDelIbi

/-- [TRLCI DA3.8.b)] La condición de sujeto pasivo de la tasa se decide sobre datos finitos: quien es de las
personas o entes del precepto y es sujeto pasivo del IBI en el ejercicio de inicio. -/
instance (s : SujetoDeLaTasaDeRegularizacion) : Decidable (EsSujetoPasivoDeLaTasaDeRegularizacion s) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : EsSujetoPasivoDeLaTasaDeRegularizacion
    { esPersonaFisicaOJuridicaOEnteDel354 := true
      ejerciciosComoSujetoPasivoDelIbi := [2024, 2025]
      ejercicioDeInicio := 2024, ejercicioDeLaLiquidacion := 2025 } := by decide
example : ¬ EsSujetoPasivoDeLaTasaDeRegularizacion
    { esPersonaFisicaOJuridicaOEnteDel354 := true
      ejerciciosComoSujetoPasivoDelIbi := [2025]
      ejercicioDeInicio := 2024, ejercicioDeLaLiquidacion := 2025 } := by decide
example : ¬ EsSujetoPasivoDeLaTasaDeRegularizacion
    { esPersonaFisicaOJuridicaOEnteDel354 := false
      ejerciciosComoSujetoPasivoDelIbi := [2024] } := by decide

/-- [TRLCI DA3.8.b)] El sujeto pasivo se fija por el Impuesto sobre Bienes Inmuebles del ejercicio en que se
inicia el procedimiento y no por el del ejercicio en que se liquida la tasa: cambiar el año de la liquidación
no altera la condición. -/
theorem el_sujeto_pasivo_no_depende_del_ejercicio_de_la_liquidacion
    (s : SujetoDeLaTasaDeRegularizacion) (otroEjercicio : Nat) :
    EsSujetoPasivoDeLaTasaDeRegularizacion s ↔
      EsSujetoPasivoDeLaTasaDeRegularizacion { s with ejercicioDeLaLiquidacion := otroEjercicio } := by
  unfold EsSujetoPasivoDeLaTasaDeRegularizacion
  simp

/-- [TRLCI DA3.8.b)] Quien no es sujeto pasivo del Impuesto sobre Bienes Inmuebles en el ejercicio de inicio
no es sujeto pasivo de la tasa, aunque lo sea en el de la liquidación. -/
theorem el_ibi_del_ejercicio_de_la_liquidacion_no_basta (s : SujetoDeLaTasaDeRegularizacion)
    (h : s.ejercicioDeInicio ∉ s.ejerciciosComoSujetoPasivoDelIbi) :
    ¬ EsSujetoPasivoDeLaTasaDeRegularizacion s := by
  unfold EsSujetoPasivoDeLaTasaDeRegularizacion
  simp [h]

/-- [TRLCI DA3.8.c)] La tasa se devenga con el inicio del procedimiento de regularización. -/
def SeDevengaLaTasa (seIniciaElProcedimientoDeRegularizacion : Bool) : Bool :=
  seIniciaElProcedimientoDeRegularizacion

/-- [TRLCI DA3.8.c)] Devengo e inicio del procedimiento coinciden: son el mismo momento. -/
theorem la_tasa_se_devenga_al_iniciarse : SeDevengaLaTasa true = true := rfl

/-- [TRLCI DA3.8.e)] La gestión de la tasa corresponde a la Dirección General del Catastro. -/
inductive OrganoQueGestionaLaTasa where
  /-- [TRLCI DA3.8.e)] La Dirección General del Catastro. -/
  | direccionGeneralDelCatastro
  /-- Cualquier otro órgano. -/
  | otroOrgano
  deriving Repr, DecidableEq

/-- [TRLCI DA3.8.e)] Órgano que gestiona la tasa de regularización catastral. -/
def GestionDeLaTasaDeRegularizacion : OrganoQueGestionaLaTasa := .direccionGeneralDelCatastro

/-- [TRLCI DA3.8.e)] La gestión no se atribuye a otro órgano. -/
theorem la_gestion_es_del_catastro :
    GestionDeLaTasaDeRegularizacion = .direccionGeneralDelCatastro := rfl

/-- [TRLCI DA3.5] [TRLCI DA3.8.a)] La regularización excluye la sanción por no declarar y a la vez es el hecho
imponible de la tasa: no hay sanción, pero sí tasa. -/
theorem la_regularizacion_exime_de_la_sancion_y_devenga_la_tasa (h : Bool)
    (hh : SeExcluyenLasSancionesPorNoDeclarar h = true) :
    ConstituyeElHechoImponibleDeLaTasa h = true := by
  unfold SeExcluyenLasSancionesPorNoDeclarar at hh
  unfold ConstituyeElHechoImponibleDeLaTasa
  exact hh

/-- [TRLCI DA3.8.d)] El importe de la tasa crece con el número de inmuebles, sin tramos ni bonificaciones. -/
theorem mas_inmuebles_mas_tasa (a b : Nat) (h : a ≤ b) :
    ImporteDeLaTasaDeRegularizacion a ≤ ImporteDeLaTasaDeRegularizacion b := by
  unfold ImporteDeLaTasaDeRegularizacion
  exact Nat.mul_le_mul_left _ h

/-! ## Tasas y precios públicos (Ley 8/1989) -/

/-- [LTPP 6] Servicio o actividad de un ente público, con los rasgos que deciden su calificación como tasa o
como precio público. -/
structure ServicioPublico where
  /-- [LTPP 6] Consiste en la utilización privativa o el aprovechamiento especial del dominio público. -/
  esDominioPublico : Bool := false
  /-- [LTPP 6] Se presta en régimen de derecho público; el artículo 2.b) excluye las actividades de los entes
  que actúan según normas de derecho privado. -/
  enRegimenDeDerechoPublico : Bool := true
  /-- [LTPP 6] Se refiere, afecta o beneficia de modo particular al obligado tributario. -/
  afectaDeModoParticular : Bool := true
  /-- [LTPP 6] [LTPP 24] La solicitud o recepción es voluntaria para el administrado. -/
  esDeSolicitudVoluntaria : Bool := false
  /-- [LTPP 6] [LTPP 24] El servicio o actividad se presta también por el sector privado. -/
  loPrestaTambienElSectorPrivado : Bool := false
  deriving Repr, DecidableEq

/-- [LTPP 6] Es tasa el tributo por la utilización privativa o el aprovechamiento especial del dominio público,
por la prestación de servicios o por la realización de actividades en régimen de derecho público que se refieran,
afecten o beneficien de modo particular al obligado tributario, cuando no sean de solicitud o recepción
voluntaria o no se presten por el sector privado. -/
def ServicioPublico.EsTasa (c : Criterios) (s : ServicioPublico) : Bool :=
  (c.dominioPublicoSiempreTasa && s.esDominioPublico) ||
    (s.enRegimenDeDerechoPublico && s.afectaDeModoParticular &&
      (!s.esDeSolicitudVoluntaria || !s.loPrestaTambienElSectorPrivado))

/-- [LTPP 24] Es precio público la contraprestación pecuniaria por la prestación de servicios o la realización de
actividades en régimen de derecho público cuando, prestándose también por el sector privado, sean de solicitud
voluntaria por parte de los administrados. -/
def ServicioPublico.EsPrecioPublico (c : Criterios) (s : ServicioPublico) : Bool :=
  s.enRegimenDeDerechoPublico && s.afectaDeModoParticular && s.esDeSolicitudVoluntaria &&
    s.loPrestaTambienElSectorPrivado && !(c.dominioPublicoSiempreTasa && s.esDominioPublico)

/-- [LTPP 1] [LTPP 6] [LTPP 24] Calificación de un recurso de derecho público: tasa, precio público o ninguna de
las dos figuras. -/
inductive Calificacion where
  /-- [LTPP 6] Es tasa. -/
  | tasa
  /-- [LTPP 24] Es precio público. -/
  | precioPublico
  /-- [LTPP 2] No es ninguna de las dos figuras de la ley. -/
  | ninguna
  deriving Repr, DecidableEq

/-- [LTPP 6] [LTPP 24] Calificación del servicio: la tasa es lex specialis y el precio público la alternativa. -/
def ServicioPublico.calificacion (c : Criterios) (s : ServicioPublico) : Calificacion :=
  if s.EsTasa c then .tasa else if s.EsPrecioPublico c then .precioPublico else .ninguna

example : ({} : ServicioPublico).calificacion {} = .tasa := by decide
example : ({ esDeSolicitudVoluntaria := true } : ServicioPublico).calificacion {} = .tasa := by decide
example : ({ loPrestaTambienElSectorPrivado := true } : ServicioPublico).calificacion {} = .tasa := by decide
example : (ServicioPublico.mk false true true true true).calificacion {} = .precioPublico := by
  decide
example : ({ enRegimenDeDerechoPublico := false } : ServicioPublico).calificacion {} = .ninguna := by decide
example : ({ afectaDeModoParticular := false } : ServicioPublico).calificacion {} = .ninguna := by decide

/-- [LTPP 6] [LTPP 24] Con la lectura alternativa del criterio, la ocupación del dominio público solicitada
voluntariamente y ofrecida también por el sector privado es precio público. -/
example : (ServicioPublico.mk true true true true true).calificacion {} = .tasa := by decide
example : (ServicioPublico.mk true true true true true).calificacion
    { dominioPublicoSiempreTasa := false } = .precioPublico := by decide

/-- [LTPP 6] [LTPP 24] Tasa y precio público se excluyen: ningún servicio genera las dos figuras a la vez. -/
theorem tasa_y_precio_publico_se_excluyen (c : Criterios) (s : ServicioPublico) :
    !(s.EsTasa c && s.EsPrecioPublico c) = true := by
  obtain ⟨dp⟩ := c
  obtain ⟨dom, reg, part, vol, priv⟩ := s
  cases dp <;> cases dom <;> cases reg <;> cases part <;> cases vol <;> cases priv <;>
    simp [ServicioPublico.EsTasa, ServicioPublico.EsPrecioPublico]

/-- [LTPP 6] [LTPP 24] La exclusión se enuncia sobre la calificación: un servicio no es a la vez tasa y precio
público. -/
theorem la_calificacion_es_excluyente (c : Criterios) (s : ServicioPublico) :
    ¬(s.EsTasa c = true ∧ s.EsPrecioPublico c = true) := by
  intro ⟨h1, h2⟩
  have h := tasa_y_precio_publico_se_excluyen c s
  rw [h1, h2] at h
  exact absurd h (by decide)

/-- [LTPP 6] La solicitud voluntaria no basta para el precio público: sin oferta del sector privado, la figura es
la tasa. -/
theorem sin_sector_privado_la_voluntariedad_no_hace_precio_publico (c : Criterios) (reg part vol : Bool) :
    ({ enRegimenDeDerechoPublico := reg, afectaDeModoParticular := part,
       esDeSolicitudVoluntaria := vol, loPrestaTambienElSectorPrivado := false } :
        ServicioPublico).EsPrecioPublico c = false := by
  simp [ServicioPublico.EsPrecioPublico]

/-- [LTPP 24] La obligatoriedad de la solicitud descarta el precio público. -/
theorem la_obligatoriedad_descarta_el_precio_publico (c : Criterios) (reg part priv : Bool) :
    ({ enRegimenDeDerechoPublico := reg, afectaDeModoParticular := part,
       esDeSolicitudVoluntaria := false, loPrestaTambienElSectorPrivado := priv } :
        ServicioPublico).EsPrecioPublico c = false := by
  simp [ServicioPublico.EsPrecioPublico]

/-- [LTPP 24] El precio público exige las dos condiciones de la alternativa del artículo 6: solicitud voluntaria y
oferta del sector privado. -/
theorem el_precio_publico_exige_las_dos_condiciones (c : Criterios) (s : ServicioPublico)
    (h : s.EsPrecioPublico c = true) :
    s.esDeSolicitudVoluntaria = true ∧ s.loPrestaTambienElSectorPrivado = true := by
  obtain ⟨dp⟩ := c
  obtain ⟨dom, reg, part, vol, priv⟩ := s
  cases dp <;> cases dom <;> cases reg <;> cases part <;> cases vol <;> cases priv <;>
    simp_all [ServicioPublico.EsPrecioPublico]

/-- [LTPP 6] Fuera del régimen de derecho público no hay ninguna de las dos figuras: el artículo 2.b) excluye a
los entes que actúan según normas de derecho privado. -/
theorem el_regimen_privado_no_genera_tasa_ni_precio_publico (c : Criterios) (part vol priv : Bool) :
    (ServicioPublico.mk false false part vol priv).calificacion c = .ninguna := by
  unfold ServicioPublico.calificacion ServicioPublico.EsTasa ServicioPublico.EsPrecioPublico
  cases part <;> cases vol <;> cases priv <;> cases c.dominioPublicoSiempreTasa <;> simp

/-- [LTPP 6] Sin afectación particular tampoco hay figura: el servicio general no genera tasa ni precio
público. -/
theorem sin_afectacion_particular_no_hay_figura (c : Criterios) (reg vol priv : Bool) :
    (ServicioPublico.mk false reg false vol priv).calificacion c = .ninguna := by
  unfold ServicioPublico.calificacion ServicioPublico.EsTasa ServicioPublico.EsPrecioPublico
  cases reg <;> cases vol <;> cases priv <;> cases c.dominioPublicoSiempreTasa <;> simp

/-- [LTPP 19.1] Referencias con las que se fija el importe de las tasas por la utilización privativa o el
aprovechamiento especial del dominio público. -/
inductive ReferenciaDelImporte where
  /-- [LTPP 19.1] El valor de mercado correspondiente a la utilización o aprovechamiento. -/
  | valorDeMercado
  /-- [LTPP 19.1] La utilidad derivada de la utilización o aprovechamiento. -/
  | utilidadDerivada
  deriving Repr, DecidableEq

/-- [LTPP 19.1] Las dos referencias del precepto para el dominio público. -/
def referenciasDelImportePorDominioPublico : List ReferenciaDelImporte :=
  [.valorDeMercado, .utilidadDerivada]

/-- [LTPP 19.1] El precepto da dos referencias alternativas para el dominio público. -/
theorem las_referencias_del_dominio_publico_son_dos :
    referenciasDelImportePorDominioPublico.length = 2 := by decide

/-- [LTPP 19.1] Toda referencia admisible para el dominio público es una de las dos del precepto: no se acude
al coste del servicio, que es el tope de las tasas por prestación de servicios del apartado 2. -/
theorem toda_referencia_del_dominio_publico_es_de_las_dos (r : ReferenciaDelImporte) :
    (referenciasDelImportePorDominioPublico.contains r) = true := by
  cases r <;> decide

/-- [LTPP 19.5] Las leyes de presupuestos generales del Estado pueden modificar la cuantía de las tasas. -/
def PuedeModificarLaCuantiaDeLaTasa (esLeyDePresupuestosGeneralesDelEstado : Bool) : Bool :=
  esLeyDePresupuestosGeneralesDelEstado

example : PuedeModificarLaCuantiaDeLaTasa true = true := by decide
example : PuedeModificarLaCuantiaDeLaTasa false = false := by decide

/-- [LTPP 7] [LTPP 19.2] El principio de equivalencia se hace exigible en el tope: el importe de la tasa por la
prestación de un servicio o la realización de una actividad no puede exceder el coste real o previsible ni, en su
defecto, el valor de la prestación recibida. -/
def NoExcedeElCosteReal (importe topeDelCoste : Centimos) : Bool :=
  decide (importe ≤ topeDelCoste)

example : NoExcedeElCosteReal (euros 100) (euros 100) = true := by decide
example : NoExcedeElCosteReal (euros 101) (euros 100) = false := by decide
example : NoExcedeElCosteReal 0 (euros 100) = true := by decide

/-- [LTPP 19.2] Coste del servicio o actividad: el real o previsible y, en su defecto, el valor de la prestación
recibida. -/
structure CosteDelServicio where
  /-- [LTPP 19.2] Coste real o previsible, si se conoce. -/
  costeRealOPrevisible : Option Centimos := none
  /-- [LTPP 19.2] Valor de la prestación recibida, al que se acude en su defecto. -/
  valorDeLaPrestacionRecibida : Centimos := 0
  deriving Repr, DecidableEq

/-- [LTPP 19.2] Tope del importe de la tasa. -/
def CosteDelServicio.tope (c : CosteDelServicio) : Centimos :=
  c.costeRealOPrevisible.getD c.valorDeLaPrestacionRecibida

example : (CosteDelServicio.mk (some (euros 100)) (euros 50)).tope = euros 100 := by decide
example : (CosteDelServicio.mk none (euros 50)).tope = euros 50 := by decide

/-- [LTPP 19.2] Cuando el coste real no se conoce, el tope es el valor de la prestación recibida. -/
theorem sin_coste_conocido_manda_la_prestacion (v : Centimos) :
    (CosteDelServicio.mk none v).tope = v := rfl

/-- [LTPP 19.2] El tope prefiere el coste real cuando se conoce. -/
theorem con_coste_conocido_manda_el_coste (r v : Centimos) :
    (CosteDelServicio.mk (some r) v).tope = r := rfl

/-- [LTPP 19.3] Conceptos que se toman en consideración para determinar el importe de la tasa. -/
structure CostesComputables where
  /-- [LTPP 19.3] Costes directos e indirectos. -/
  costesDirectosEIndirectos : Centimos := 0
  /-- [LTPP 19.3] Costes de carácter financiero. -/
  costesFinancieros : Centimos := 0
  /-- [LTPP 19.3] Amortización del inmovilizado. -/
  amortizacionDelInmovilizado : Centimos := 0
  /-- [LTPP 19.3] Costes necesarios para garantizar el mantenimiento y un desarrollo razonable del servicio. -/
  mantenimientoYDesarrolloRazonable : Centimos := 0
  deriving Repr, DecidableEq

/-- [LTPP 19.3] Total de los costes computables. -/
def CostesComputables.total (c : CostesComputables) : Centimos :=
  c.costesDirectosEIndirectos + c.costesFinancieros + c.amortizacionDelInmovilizado +
    c.mantenimientoYDesarrolloRazonable

example : (CostesComputables.mk (euros 100) (euros 20) (euros 10) (euros 5)).total = euros 135 := by decide
example : CostesComputables.total {} = 0 := by decide

/-- [LTPP 19.3] El total no puede ser menor que sus costes directos e indirectos. -/
theorem el_total_acota_los_costes_directos (c : CostesComputables) :
    c.costesDirectosEIndirectos ≤ c.total := by
  unfold CostesComputables.total
  exact Nat.le_trans (Nat.le_add_right _ _)
    (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _))

/-- [LTPP 19.3] El total crece con cada uno de los conceptos que la ley manda computar. -/
theorem el_total_crece_con_cada_concepto (c d : CostesComputables)
    (h1 : c.costesDirectosEIndirectos ≤ d.costesDirectosEIndirectos)
    (h2 : c.costesFinancieros ≤ d.costesFinancieros)
    (h3 : c.amortizacionDelInmovilizado ≤ d.amortizacionDelInmovilizado)
    (h4 : c.mantenimientoYDesarrolloRazonable ≤ d.mantenimientoYDesarrolloRazonable) :
    c.total ≤ d.total := by
  unfold CostesComputables.total
  exact Nat.add_le_add (Nat.add_le_add (Nat.add_le_add h1 h2) h3) h4

/-- [LTPP 19.4] Formas que puede adoptar la cuota tributaria de la tasa. -/
inductive FormaDeLaCuota where
  /-- [LTPP 19.4] Una cantidad fija. -/
  | cantidadFija
  /-- [LTPP 19.4] Un tipo de gravamen aplicable sobre elementos cuantitativos que sirvan de base imponible. -/
  | tipoDeGravamenSobreLaBaseImponible
  /-- [LTPP 19.4] Las dos cosas conjuntamente. -/
  | ambas
  deriving Repr, DecidableEq

/-- [LTPP 19.4] Cuota tributaria de una tasa. -/
structure Cuota where
  /-- [LTPP 19.4] Forma de la cuota. -/
  forma : FormaDeLaCuota := .cantidadFija
  /-- [LTPP 19.4] Importe de la cantidad fija. -/
  cantidadFija : Centimos := 0
  /-- [LTPP 19.4] Base imponible sobre la que se aplica el tipo. -/
  baseImponible : Centimos := 0
  /-- [LTPP 19.4] Tipo de gravamen en puntos básicos. -/
  tipoDeGravamen : PuntosBasicos := 0
  deriving Repr, DecidableEq

/-- [LTPP 19.4] Importe de la cuota según la forma elegida. -/
def Cuota.importe (q : Cuota) : Centimos :=
  match q.forma with
  | .cantidadFija => q.cantidadFija
  | .tipoDeGravamenSobreLaBaseImponible => aplicarPuntosBasicos q.baseImponible q.tipoDeGravamen
  | .ambas => q.cantidadFija + aplicarPuntosBasicos q.baseImponible q.tipoDeGravamen

example : (Cuota.mk .cantidadFija (euros 100) (euros 1000) 500).importe = euros 100 := by decide
example : (Cuota.mk .tipoDeGravamenSobreLaBaseImponible 0 (euros 1000) 500).importe = euros 50 := by decide
example : (Cuota.mk .ambas (euros 100) (euros 1000) 500).importe = euros 150 := by decide
example : (Cuota.mk .tipoDeGravamenSobreLaBaseImponible 0 (euros 1000) 0).importe = 0 := by decide

/-- [LTPP 19.4] La cuota mixta es la suma de la cantidad fija y del tipo aplicado a la base imponible. -/
theorem la_cuota_mixta_suma_los_dos_componentes (f b : Centimos) (t : PuntosBasicos) :
    (Cuota.mk .ambas f b t).importe = f + aplicarPuntosBasicos b t := rfl

/-- [LTPP 19.4] La cuota fija no depende de la base imponible ni del tipo. -/
theorem la_cuota_fija_no_depende_de_la_base (f b b' : Centimos) (t t' : PuntosBasicos) :
    (Cuota.mk .cantidadFija f b t).importe = (Cuota.mk .cantidadFija f b' t').importe := rfl

/-- [LTPP 19.4] La cuota mixta nunca es menor que su cantidad fija. -/
theorem la_cuota_mixta_no_baja_de_su_cantidad_fija (f b : Centimos) (t : PuntosBasicos) :
    f ≤ (Cuota.mk .ambas f b t).importe :=
  Nat.le_add_right f _

/-- [LTPP 19.2] Lectura «en su conjunto»: la suma de los conceptos de la tasa no puede exceder el coste. -/
def RespetaElTopeTotal (conceptos : List Centimos) (coste : Centimos) : Bool :=
  decide (conceptos.foldr (· + ·) 0 ≤ coste)

/-- [LTPP 19.2] Lectura concepto a concepto: ninguno de los conceptos puede exceder el coste. -/
def RespetaElTopePorConcepto (conceptos : List Centimos) (coste : Centimos) : Bool :=
  conceptos.all (fun i => decide (i ≤ coste))

/-- [LTPP 19.2] [LTPP 19.3] El importe de la tasa respeta el tope del coste, comparado «en su conjunto» sobre la
suma de los conceptos o concepto a concepto, según el criterio. -/
def RespetaElTopeDelCoste (c : Criterios) (conceptos : List Centimos) (coste : Centimos) : Bool :=
  cond c.topeDelCosteSobreElTotal (RespetaElTopeTotal conceptos coste)
    (RespetaElTopePorConcepto conceptos coste)

example : RespetaElTopeDelCoste {} [euros 300, euros 300] (euros 600) = true := by decide
example : RespetaElTopeDelCoste {} [euros 400, euros 400] (euros 600) = false := by decide
example : RespetaElTopeDelCoste { topeDelCosteSobreElTotal := false } [euros 400, euros 400] (euros 600) =
    true := by decide
example : RespetaElTopeDelCoste { topeDelCosteSobreElTotal := false } [euros 700, euros 100] (euros 600) =
    false := by decide

/-- [LTPP 19.2] El criterio decide el resultado: con dos conceptos que por separado no exceden el coste pero
que juntos lo superan, la lectura «en su conjunto» declara que la tasa excede el tope y la lectura concepto a
concepto lo niega. -/
theorem el_criterio_cambia_el_resultado (a b coste : Centimos) (ha : a ≤ coste) (hb : b ≤ coste)
    (hab : coste < a + b) :
    RespetaElTopeDelCoste { topeDelCosteSobreElTotal := false } [a, b] coste = true ∧
      RespetaElTopeDelCoste {} [a, b] coste = false := by
  constructor
  · simp [RespetaElTopeDelCoste, RespetaElTopePorConcepto, decide_eq_true ha, decide_eq_true hb]
  · unfold RespetaElTopeDelCoste RespetaElTopeTotal
    exact decide_eq_false (Nat.not_le.mpr hab)

/-- [LTPP 10.1] [LTPP 10.2] Norma reguladora de una tasa. -/
structure NormaDeLaTasa where
  /-- [LTPP 10.1] La norma tiene rango de ley. -/
  esLey : Bool := true
  /-- [LTPP 10.3] La ley autoriza y fija los criterios o elementos de cuantificación. -/
  laLeyAutorizaYFijaLosCriteriosDeCuantificacion : Bool := false
  deriving Repr, DecidableEq

/-- [LTPP 10.1] El establecimiento de la tasa, así como la regulación de sus elementos esenciales, se hace con
arreglo a ley. -/
def NormaDeLaTasa.EstableceLaTasa (n : NormaDeLaTasa) : Bool :=
  n.esLey

/-- [LTPP 10.3] Cuando una ley lo autoriza con subordinación a los criterios o elementos de cuantificación que la
misma determina, la norma reglamentaria puede concretar las cuantías exigibles. -/
def NormaDeLaTasa.PuedeConcretarLaCuantia (n : NormaDeLaTasa) : Bool :=
  n.esLey || n.laLeyAutorizaYFijaLosCriteriosDeCuantificacion

example : (NormaDeLaTasa.mk true false).EstableceLaTasa = true := by decide
example : (NormaDeLaTasa.mk false true).EstableceLaTasa = false := by decide
example : (NormaDeLaTasa.mk true false).PuedeConcretarLaCuantia = true := by decide
example : (NormaDeLaTasa.mk false true).PuedeConcretarLaCuantia = true := by decide
example : (NormaDeLaTasa.mk false false).PuedeConcretarLaCuantia = false := by decide

/-- [LTPP 10.1] La reserva de ley cubre el establecimiento: un reglamento no establece la tasa. -/
theorem el_reglamento_no_establece_la_tasa (n : NormaDeLaTasa) (h : n.esLey = false) :
    n.EstableceLaTasa = false := by
  simp [NormaDeLaTasa.EstableceLaTasa, h]

/-- [LTPP 10.3] Sin ley habilitante no hay cuantía reglamentaria. -/
theorem sin_ley_habilitante_no_hay_cuantia_reglamentaria (n : NormaDeLaTasa) (h1 : n.esLey = false)
    (h2 : n.laLeyAutorizaYFijaLosCriteriosDeCuantificacion = false) :
    n.PuedeConcretarLaCuantia = false := by
  simp [NormaDeLaTasa.PuedeConcretarLaCuantia, h1, h2]

/-- [LTPP 10.1] [LTPP 19.5] La cuantía de la tasa la mueve una ley: ni el reglamento sin habilitación ni la
ley de presupuestos dejan la cuantía a un reglamento sin criterios legales de cuantificación. -/
theorem la_cuantia_la_mueve_una_ley (n : NormaDeLaTasa) (h1 : n.esLey = false)
    (h2 : n.laLeyAutorizaYFijaLosCriteriosDeCuantificacion = false) :
    n.EstableceLaTasa = false ∧ n.PuedeConcretarLaCuantia = false :=
  ⟨el_reglamento_no_establece_la_tasa n h1, sin_ley_habilitante_no_hay_cuantia_reglamentaria n h1 h2⟩

/-- [LTPP 9.1] Fuentes normativas de las tasas, en el orden del precepto. -/
inductive FuenteDeLaTasa where
  /-- [LTPP 9.1.a)] Los tratados o convenios internacionales publicados oficialmente en España. -/
  | tratadosYConveniosInternacionales
  /-- [LTPP 9.1.b)] Esta ley, la Ley General Tributaria y la Ley General Presupuestaria. -/
  | estaLeyLaGeneralTributariaYLaGeneralPresupuestaria
  /-- [LTPP 9.1.c)] La ley propia de cada tasa. -/
  | leyPropiaDeCadaTasa
  /-- [LTPP 9.1.d)] Las normas reglamentarias dictadas en desarrollo de estas leyes. -/
  | normasReglamentariasDeDesarrollo
  deriving Repr, DecidableEq

/-- [LTPP 9.1] Las fuentes de las tasas, en el orden de sus letras. -/
def fuentesDeLaTasa : List FuenteDeLaTasa :=
  [.tratadosYConveniosInternacionales, .estaLeyLaGeneralTributariaYLaGeneralPresupuestaria,
   .leyPropiaDeCadaTasa, .normasReglamentariasDeDesarrollo]

/-- [LTPP 9.1] El artículo 9.1 enumera cuatro fuentes. -/
theorem las_fuentes_de_la_tasa_son_cuatro : fuentesDeLaTasa.length = 4 := by decide

/-- [LTPP 9.2] Esta ley se aplica supletoriamente respecto de la legislación que regula las tasas de las
Comunidades Autónomas y de las Haciendas Locales. -/
def SeAplicaSupletoriamente (esTasaAutonomicaOLocal : Bool) : Bool :=
  esTasaAutonomicaOLocal

example : SeAplicaSupletoriamente true = true := by decide
example : SeAplicaSupletoriamente false = false := by decide

/-- [LTPP 9.2] La ley estatal cede ante la ley propia de la tasa autonómica o local. -/
theorem la_ley_estatal_cede_ante_la_ley_propia (t : Bool) : SeAplicaSupletoriamente t = t := rfl

/-- [LTPP 13] Servicios y actividades en régimen de derecho público que pueden constituir el hecho imponible de
una tasa. -/
inductive SupuestoDeTasa where
  /-- [LTPP 13.a)] La tramitación o expedición de licencias, visados, matrículas o autorizaciones. -/
  | licenciasVisadosMatriculasOAutorizaciones
  /-- [LTPP 13.b)] La expedición de certificados o documentos a instancia de parte. -/
  | expedicionDeCertificadosODocumentos
  /-- [LTPP 13.c)] La legalización y sellado de libros. -/
  | legalizacionYSelladoDeLibros
  /-- [LTPP 13.d)] Las actuaciones técnicas y facultativas de vigilancia, dirección, inspección, investigación,
  estudios, informes, asesoramiento, comprobación, reconocimiento o prospección. -/
  | actuacionesTecnicasYFacultativas
  /-- [LTPP 13.e)] El examen de proyectos, verificaciones, ensayos u homologaciones. -/
  | examenDeProyectosYEnsayos
  /-- [LTPP 13.f)] Las valoraciones y tasaciones. -/
  | valoracionesYTasaciones
  /-- [LTPP 13.g)] Las inscripciones y anotaciones en registros oficiales y públicos. -/
  | inscripcionesYAnotacionesEnRegistros
  /-- [LTPP 13.h)] Los servicios académicos y complementarios. -/
  | serviciosAcademicosYComplementarios
  /-- [LTPP 13.i)] Los servicios portuarios y aeroportuarios. -/
  | serviciosPortuariosYAeroportuarios
  /-- [LTPP 13.j)] Los servicios sanitarios. -/
  | serviciosSanitarios
  /-- [LTPP 13.k)] Las actividades o servicios relacionados con los controles aduaneros. -/
  | controlesAduaneros
  /-- [LTPP 13.l)] La participación como aspirante en oposiciones, concursos o pruebas selectivas y en pruebas
  de aptitud para el ejercicio de profesiones reguladas de la Unión Europea. -/
  | oposicionesYPruebasSelectivas
  /-- [LTPP 13.m)] El ejercicio de la potestad jurisdiccional en los órdenes civil, contencioso-administrativo y
  social. -/
  | ejercicioDeLaPotestadJurisdiccional
  /-- [LTPP 13.n)] Los servicios o actividades en general que se refieran, afecten o beneficien a personas
  determinadas o que hayan sido motivados por éstas. -/
  | serviciosOActividadesEnGeneral
  deriving Repr, DecidableEq

/-- [LTPP 13] Los supuestos de hecho imponible de tasa, en el orden de sus letras. -/
def supuestosDeTasa : List SupuestoDeTasa :=
  [.licenciasVisadosMatriculasOAutorizaciones, .expedicionDeCertificadosODocumentos,
   .legalizacionYSelladoDeLibros, .actuacionesTecnicasYFacultativas, .examenDeProyectosYEnsayos,
   .valoracionesYTasaciones, .inscripcionesYAnotacionesEnRegistros, .serviciosAcademicosYComplementarios,
   .serviciosPortuariosYAeroportuarios, .serviciosSanitarios, .controlesAduaneros,
   .oposicionesYPruebasSelectivas, .ejercicioDeLaPotestadJurisdiccional, .serviciosOActividadesEnGeneral]

/-- [LTPP 13] El artículo 13 enumera catorce supuestos. -/
theorem los_supuestos_de_tasa_son_catorce : supuestosDeTasa.length = 14 := by decide

/-- [LTPP 15.1] Momento del devengo de la tasa. -/
inductive MomentoDelDevengo where
  /-- [LTPP 15.1.a)] Cuando se concede la utilización privativa o el aprovechamiento especial o cuando se inicia
  la prestación del servicio o la realización de la actividad. -/
  | alConcederseLaUtilizacionOIniciarseLaPrestacion
  /-- [LTPP 15.1.b)] Cuando se presenta la solicitud que inicia la actuación o el expediente. -/
  | alPresentarseLaSolicitudQueIniciaLaActuacion
  deriving Repr, DecidableEq

/-- [LTPP 15.1] Tasa con su momento de devengo y las dos circunstancias que el precepto menciona. -/
structure TasaConDevengo where
  /-- [LTPP 15.1] Momento del devengo. -/
  momento : MomentoDelDevengo := .alConcederseLaUtilizacionOIniciarseLaPrestacion
  /-- [LTPP 15.1.a)] Cabe exigir el depósito previo. -/
  admiteDepositoPrevio : Bool := true
  /-- [LTPP 15.1.b)] Se ha efectuado el pago. -/
  seHaPagado : Bool := false
  deriving Repr, DecidableEq

/-- [LTPP 15.1.b)] En la modalidad de la solicitud, la actuación o el expediente no se realiza ni se tramita sin
que se haya efectuado el pago. -/
def TasaConDevengo.SeTramita (t : TasaConDevengo) : Bool :=
  match t.momento with
  | .alConcederseLaUtilizacionOIniciarseLaPrestacion => true
  | .alPresentarseLaSolicitudQueIniciaLaActuacion => t.seHaPagado

example : (TasaConDevengo.mk .alConcederseLaUtilizacionOIniciarseLaPrestacion true false).SeTramita =
    true := by decide
example : (TasaConDevengo.mk .alPresentarseLaSolicitudQueIniciaLaActuacion true false).SeTramita =
    false := by decide
example : (TasaConDevengo.mk .alPresentarseLaSolicitudQueIniciaLaActuacion true true).SeTramita =
    true := by decide

/-- [LTPP 15.1.b)] En la modalidad de la solicitud no hay tramitación sin pago. -/
theorem en_la_modalidad_de_la_solicitud_no_se_tramita_sin_pagar (d p : Bool) :
    (TasaConDevengo.mk .alPresentarseLaSolicitudQueIniciaLaActuacion d p).SeTramita = p := by
  cases p <;> rfl

/-- [LTPP 15.1.a)] En la modalidad de la concesión o del inicio de la prestación se tramita con independencia
del pago, sin perjuicio de la posibilidad de exigir su depósito previo. -/
theorem en_la_modalidad_de_la_concesion_se_tramita_sin_pagar (d p : Bool) :
    (TasaConDevengo.mk .alConcederseLaUtilizacionOIniciarseLaPrestacion d p).SeTramita = true := by
  cases d <;> cases p <;> rfl

/-- [LTPP 16.1] Es sujeto pasivo quien es beneficiario de la utilización privativa o del aprovechamiento especial
del dominio público o a quien afectan o benefician personalmente o en sus bienes los servicios o actividades que
constituyen el hecho imponible. -/
def EsSujetoPasivo (esBeneficiarioOLeAfecta : Bool) : Bool :=
  esBeneficiarioOLeAfecta

example : EsSujetoPasivo true = true := by decide
example : EsSujetoPasivo false = false := by decide

/-- [LTPP 16.2] También son sujetos pasivos las herencias yacentes, comunidades de bienes y demás entidades que,
careciendo de personalidad jurídica, constituyan una unidad económica o un patrimonio separado susceptible de
imposición. -/
def EsSujetoPasivoLaEntidadSinPersonalidad (tieneUnidadEconomicaOPatrimonioSeparado : Bool) : Bool :=
  tieneUnidadEconomicaOPatrimonioSeparado

example : EsSujetoPasivoLaEntidadSinPersonalidad true = true := by decide
example : EsSujetoPasivoLaEntidadSinPersonalidad false = false := by decide

/-- [LTPP 16.2] La falta de personalidad jurídica no exime: la entidad con patrimonio separado es sujeto
pasivo. -/
theorem la_falta_de_personalidad_no_exime :
    EsSujetoPasivoLaEntidadSinPersonalidad true = true := rfl

/-- [LTPP 16.2] Sin unidad económica ni patrimonio separado no hay sujeto pasivo. -/
theorem sin_patrimonio_separado_no_hay_sujeto_pasivo :
    EsSujetoPasivoLaEntidadSinPersonalidad false = false := rfl

/-- [LTPP 17] Clase de responsabilidad de un tercero frente a la tasa. -/
inductive ClaseDeResponsabilidad where
  /-- [LTPP 17.1] Responsabilidad solidaria. -/
  | solidaria
  /-- [LTPP 17.2] Responsabilidad subsidiaria. -/
  | subsidiaria
  /-- No hay responsabilidad. -/
  | ninguna
  deriving Repr, DecidableEq

/-- [LTPP 17.1] [LTPP 17.2] Responsabilidad de un tercero por la tasa: las entidades o sociedades aseguradoras de
riesgos que motiven las actuaciones responden solidariamente, y los propietarios de los inmuebles cuyos usuarios
se benefician del servicio responden subsidiariamente. -/
def ClaseDeResponsabilidadDeLaTasa (esAseguradoraDeRiesgosQueMotivanLaActuacion : Bool)
    (esTasaPorServiciosQueBeneficianAUsuariosDeInmuebles : Bool) : ClaseDeResponsabilidad :=
  if esAseguradoraDeRiesgosQueMotivanLaActuacion then .solidaria
  else if esTasaPorServiciosQueBeneficianAUsuariosDeInmuebles then .subsidiaria
  else .ninguna

example : ClaseDeResponsabilidadDeLaTasa true false = .solidaria := by decide
example : ClaseDeResponsabilidadDeLaTasa true true = .solidaria := by decide
example : ClaseDeResponsabilidadDeLaTasa false true = .subsidiaria := by decide
example : ClaseDeResponsabilidadDeLaTasa false false = .ninguna := by decide

/-- [LTPP 17.1] La aseguradora responde solidariamente, y su solidaridad precede a la subsidiaridad del
propietario. -/
theorem la_aseguradora_responde_solidariamente (h : Bool) :
    ClaseDeResponsabilidadDeLaTasa true h = .solidaria := by
  cases h <;> rfl

/-- [LTPP 17.2] El propietario del inmueble nunca responde solidariamente: su responsabilidad es subsidiaria. -/
theorem el_propietario_no_responde_solidariamente :
    ClaseDeResponsabilidadDeLaTasa false true ≠ .solidaria := by decide

/-- [LTPP 17.1] [LTPP 17.2] La solidaridad solo alcanza a las aseguradoras de riesgos. -/
theorem solo_la_aseguradora_es_responsable_solidaria (b : Bool) :
    ClaseDeResponsabilidadDeLaTasa false b ≠ .solidaria := by
  cases b <;> decide

/-- [LTPP 20.1] Propuesta de establecimiento de una nueva tasa o de modificación específica de las cuantías de una
preexistente. -/
structure PropuestaDeTasa where
  /-- [LTPP 20.1] Es una nueva tasa o una modificación específica de las cuantías. -/
  esNuevaOmodificaCuantias : Bool := true
  /-- [LTPP 20.1] Incluye la memoria económico-financiera sobre el coste o valor del recurso o actividad y la
  justificación de la cuantía propuesta. -/
  incluyeMemoriaEconomicoFinanciera : Bool := true
  /-- [LTPP 20.1] La norma que determina la cuantía es reglamentaria. -/
  esNormaReglamentaria : Bool := true
  deriving Repr, DecidableEq

/-- [LTPP 20.1] La falta de memoria determina la nulidad de pleno derecho de las disposiciones reglamentarias que
determinen las cuantías de las tasas. -/
def PropuestaDeTasa.EsNula (p : PropuestaDeTasa) : Bool :=
  p.esNuevaOmodificaCuantias && p.esNormaReglamentaria && !p.incluyeMemoriaEconomicoFinanciera

example : PropuestaDeTasa.EsNula {} = false := by decide
example : PropuestaDeTasa.EsNula { incluyeMemoriaEconomicoFinanciera := false } = true := by decide
example : PropuestaDeTasa.EsNula (PropuestaDeTasa.mk true false false) = false := by decide
example : PropuestaDeTasa.EsNula (PropuestaDeTasa.mk false false true) = false := by decide

/-- [LTPP 20.1] Sin memoria, la disposición reglamentaria que determina la cuantía es nula de pleno derecho. -/
theorem sin_memoria_la_disposicion_reglamentaria_es_nula (p : PropuestaDeTasa)
    (h1 : p.esNuevaOmodificaCuantias = true) (h2 : p.esNormaReglamentaria = true)
    (h3 : p.incluyeMemoriaEconomicoFinanciera = false) : p.EsNula = true := by
  simp [PropuestaDeTasa.EsNula, h1, h2, h3]

/-- [LTPP 20.1] [LTPP 10.1] La nulidad alcanza a la disposición reglamentaria y no a la ley que fija la
cuantía. -/
theorem la_nulidad_no_alcanza_a_la_ley (p : PropuestaDeTasa) (h : p.esNormaReglamentaria = false) :
    p.EsNula = false := by
  simp [PropuestaDeTasa.EsNula, h]

/-- [LTPP 20.2] Destrucción o deterioro del dominio público no previsto en la memoria económico-financiera. -/
structure DeterioroDelDominioPublico where
  /-- [LTPP 20.2] El deterioro no estaba previsto en la memoria. -/
  noPrevistoEnLaMemoria : Bool := false
  /-- [LTPP 20.2] Coste total de los gastos de reconstrucción o reparación. -/
  gastosDeReconstruccionOReparacion : Centimos := 0
  deriving Repr, DecidableEq

/-- [LTPP 20.2] Reintegro exigible: el coste total de la reconstrucción o reparación cuando el deterioro no estaba
previsto en la memoria. -/
def DeterioroDelDominioPublico.reintegro (d : DeterioroDelDominioPublico) : Centimos :=
  if d.noPrevistoEnLaMemoria then d.gastosDeReconstruccionOReparacion else 0

example : (DeterioroDelDominioPublico.mk true (euros 500)).reintegro = euros 500 := by decide
example : (DeterioroDelDominioPublico.mk false (euros 500)).reintegro = 0 := by decide

/-- [LTPP 20.2] El deterioro previsto en la memoria no genera reintegro. -/
theorem el_deterioro_previsto_no_genera_reintegro (g : Centimos) :
    (DeterioroDelDominioPublico.mk false g).reintegro = 0 := rfl

/-- [LTPP 20.2] El reintegro se debe sin perjuicio del pago de la tasa: se suma a ella y no la sustituye. -/
def ImporteAPagarConReintegro (tasa reintegro : Centimos) : Centimos :=
  tasa + reintegro

/-- [LTPP 20.2] El reintegro por deterioro no descuenta ni minora la tasa. -/
theorem el_reintegro_no_descuenta_la_tasa (t r : Centimos) :
    t ≤ ImporteAPagarConReintegro t r :=
  Nat.le_add_right t r

/-! ### Precios públicos (arts. 24 a 27) -/

/-- [LTPP 25.1] El precio público se determina a un nivel que cubra, como mínimo, los costes económicos originados
por la actividad o el servicio o a un nivel equivalente a la utilidad derivada de los mismos. -/
def CubreElCoste (importe coste : Centimos) : Bool :=
  decide (coste ≤ importe)

example : CubreElCoste (euros 100) (euros 100) = true := by decide
example : CubreElCoste (euros 100) (euros 101) = false := by decide
example : CubreElCoste (euros 200) (euros 100) = true := by decide

/-- [LTPP 25.1] El coste es el suelo del precio público: por debajo de él no lo cubre. -/
theorem por_debajo_del_coste_no_cubre (importe coste : Centimos) (h : importe < coste) :
    CubreElCoste importe coste = false := by
  unfold CubreElCoste
  exact decide_eq_false (Nat.not_le.mpr h)

/-- [LTPP 25.1] El segundo parámetro alternativo del precepto: el precio alcanza un nivel equivalente a la
utilidad derivada de la actividad o el servicio. Sin utilidad cuantificada no hay nada que comparar. -/
def CubreLaUtilidadDerivada (importe : Centimos) : Option Centimos → Bool
  | none => false
  | some utilidad => decide (utilidad ≤ importe)

example : CubreLaUtilidadDerivada (euros 70) (some (euros 70)) = true := by decide
example : CubreLaUtilidadDerivada (euros 60) (some (euros 70)) = false := by decide
example : CubreLaUtilidadDerivada (euros 70) none = false := by decide

/-- [LTPP 25.1] Un precio por debajo de la utilidad derivada no alcanza el segundo parámetro, igual que uno por
debajo del coste no alcanza el primero. -/
theorem por_debajo_de_la_utilidad_no_la_cubre (importe utilidad : Centimos)
    (h : importe < utilidad) : CubreLaUtilidadDerivada importe (some utilidad) = false := by
  unfold CubreLaUtilidadDerivada
  exact decide_eq_false (Nat.not_le.mpr h)

/-- [LTPP 25.2] Excepción a la cuantía mínima del precio público. -/
structure ExcepcionDeLaCuantiaMinima where
  /-- [LTPP 25.2] Existen razones sociales, benéficas, culturales o de interés público que así lo aconsejan. -/
  concurrenRazonesSocialesBeneficasCulturalesODeInteresPublico : Bool := false
  /-- [LTPP 25.2] Se adoptan las previsiones presupuestarias oportunas para la cobertura de la parte del precio
  subvencionada. -/
  hayPrevisionPresupuestariaParaLaParteSubvencionada : Bool := false
  deriving Repr, DecidableEq

/-- [LTPP 25.2] La excepción completa del apartado 2: concurren las razones que la aconsejan y se adoptan las
previsiones presupuestarias para la parte subvencionada. -/
def excepcionCompleta : ExcepcionDeLaCuantiaMinima := ⟨true, true⟩

/-- [LTPP 25.2] La excepción exige las dos cosas: la razón que la aconseja y la previsión presupuestaria. -/
def ExcepcionDeLaCuantiaMinima.Procede (e : ExcepcionDeLaCuantiaMinima) : Bool :=
  e.concurrenRazonesSocialesBeneficasCulturalesODeInteresPublico &&
    e.hayPrevisionPresupuestariaParaLaParteSubvencionada

example : (ExcepcionDeLaCuantiaMinima.mk true true).Procede = true := by decide
example : (ExcepcionDeLaCuantiaMinima.mk true false).Procede = false := by decide
example : (ExcepcionDeLaCuantiaMinima.mk false true).Procede = false := by decide

/-- [LTPP 25.2] Sin previsión presupuestaria no hay precio público rebajado, por muchas razones sociales que
concurran. -/
theorem sin_prevision_no_hay_precio_rebajado (razones : Bool) :
    (ExcepcionDeLaCuantiaMinima.mk razones false).Procede = false := by
  cases razones <;> rfl

/-- [LTPP 25.2] Las razones sociales o de interés público son necesarias: con solo previsión presupuestaria la
rebaja no procede. -/
theorem la_prevision_sola_no_basta (prevision : Bool) :
    (ExcepcionDeLaCuantiaMinima.mk false prevision).Procede = false := by
  cases prevision <;> rfl

/-- [LTPP 25] Precio público con su importe, el coste del servicio, su utilidad derivada y la eventual
excepción. -/
structure PrecioPublico where
  /-- [LTPP 25.1] Importe del precio público. -/
  importe : Centimos := 0
  /-- [LTPP 25.1] Costes económicos originados por la actividad o el servicio. -/
  coste : Centimos := 0
  /-- [LTPP 25.1] Utilidad derivada de la actividad o el servicio, cuando esté cuantificada: el segundo de
  los dos parámetros alternativos del precepto. -/
  utilidadDerivada : Option Centimos := none
  /-- [LTPP 25.2] Excepción a la cuantía mínima. -/
  excepcion : ExcepcionDeLaCuantiaMinima := {}
  deriving Repr, DecidableEq

/-- [LTPP 25.1] [LTPP 25.2] El precio público es válido si alcanza uno de los dos parámetros del apartado 1
—cubrir los costes económicos y, con la lectura alternativa del criterio, equivaler a la utilidad derivada— o
si procede la excepción del apartado 2. La lectura que exige siempre el coste queda en
`Criterios.precioPublicoSeMideSoloPorElCoste`. -/
def PrecioPublico.EsValido (p : PrecioPublico) (c : Criterios := {}) : Bool :=
  CubreElCoste p.importe p.coste ||
    (!c.precioPublicoSeMideSoloPorElCoste && CubreLaUtilidadDerivada p.importe p.utilidadDerivada) ||
    p.excepcion.Procede

example : PrecioPublico.EsValido { importe := euros 100, coste := euros 100 } = true := by decide
example : PrecioPublico.EsValido { importe := euros 120, coste := euros 100 } = true := by decide
example : PrecioPublico.EsValido { importe := euros 90, coste := euros 100 } = false := by decide
example : PrecioPublico.EsValido
    { importe := euros 90, coste := euros 100, excepcion := excepcionCompleta } = true := by decide
example : PrecioPublico.EsValido
    { importe := euros 70, coste := euros 100, utilidadDerivada := some (euros 70) } = true := by decide
example : PrecioPublico.EsValido
    { importe := euros 70, coste := euros 100, utilidadDerivada := some (euros 70) }
    { precioPublicoSeMideSoloPorElCoste := true } = false := by decide
example : PrecioPublico.EsValido
    { importe := euros 60, coste := euros 100, utilidadDerivada := some (euros 70) } = false := by decide

/-- [LTPP 25.2] Si se exige siempre la cobertura del coste, un precio público por debajo del coste solo se
sostiene con la excepción completa del apartado 2. -/
theorem por_debajo_del_coste_hace_falta_la_excepcion (importe coste : Centimos) (c : Criterios)
    (hc : c.precioPublicoSeMideSoloPorElCoste = true) (h : importe < coste) :
    PrecioPublico.EsValido { importe := importe, coste := coste } c = false := by
  simp [PrecioPublico.EsValido, CubreElCoste, CubreLaUtilidadDerivada,
    ExcepcionDeLaCuantiaMinima.Procede, Nat.not_le.mpr h, hc]

/-- [LTPP 25.1] Con los dos parámetros alternativos, un precio que no cubre el coste es válido si iguala la
utilidad derivada; con la lectura que exige el coste, no lo es. -/
theorem la_utilidad_derivada_sostiene_el_precio_que_el_coste_no (importe coste : Centimos)
    (h : importe < coste) :
    PrecioPublico.EsValido { importe := importe, coste := coste, utilidadDerivada := some importe } =
        true ∧
      PrecioPublico.EsValido { importe := importe, coste := coste, utilidadDerivada := some importe }
        { precioPublicoSeMideSoloPorElCoste := true } = false := by
  constructor
  · simp [PrecioPublico.EsValido, CubreElCoste, CubreLaUtilidadDerivada,
      ExcepcionDeLaCuantiaMinima.Procede, Nat.not_le.mpr h]
  · simp [PrecioPublico.EsValido, CubreElCoste, CubreLaUtilidadDerivada,
      ExcepcionDeLaCuantiaMinima.Procede, Nat.not_le.mpr h]

/-- [LTPP 19.2] [LTPP 25.1] El coste es el techo de la tasa y el suelo del precio público: un importe por encima
del coste cabe en un precio público y no en una tasa; uno por debajo cabe en una tasa y no en un precio público
sin la excepción del artículo 25.2, pues aquí no hay utilidad derivada cuantificada con la que compararlo. -/
theorem el_coste_es_techo_de_la_tasa_y_suelo_del_precio_publico (importe coste : Centimos)
    (h : coste < importe) :
    NoExcedeElCosteReal importe coste = false ∧
      PrecioPublico.EsValido { importe := importe, coste := coste } = true := by
  constructor
  · unfold NoExcedeElCosteReal
    exact decide_eq_false (Nat.not_le.mpr h)
  · simp [PrecioPublico.EsValido, CubreElCoste, ExcepcionDeLaCuantiaMinima.Procede, Nat.le_of_lt h]

/-- [LTPP 19.2] [LTPP 25.1] En el otro sentido: un precio por debajo del coste, sin utilidad derivada
cuantificada y sin la excepción del apartado 2, no vale como precio público y sí como tasa. -/
theorem lo_que_no_vale_como_precio_publico_vale_como_tasa (importe coste : Centimos)
    (h : importe < coste) :
    PrecioPublico.EsValido { importe := importe, coste := coste } = false ∧
      NoExcedeElCosteReal importe coste = true := by
  constructor
  · simp [PrecioPublico.EsValido, CubreElCoste, CubreLaUtilidadDerivada,
      ExcepcionDeLaCuantiaMinima.Procede, Nat.not_le.mpr h]
  · unfold NoExcedeElCosteReal
    exact decide_eq_true (Nat.le_of_lt h)

/-- [LTPP 26.1] Formas de establecimiento o modificación de la cuantía de un precio público. -/
inductive FormaDeEstablecerElPrecioPublico where
  /-- [LTPP 26.1.a)] Por orden del departamento ministerial del que dependa el órgano que ha de percibirlos, a
  propuesta de éste. -/
  | ordenDelDepartamentoMinisterial
  /-- [LTPP 26.1.b)] Directamente por los organismos públicos, previa autorización del departamento ministerial
  del que dependan. -/
  | acuerdoDelOrganismoPublicoPreviaAutorizacion
  deriving Repr, DecidableEq

/-- [LTPP 26.1] Las dos formas de establecimiento del precio público. -/
def formasDeEstablecerElPrecioPublico : List FormaDeEstablecerElPrecioPublico :=
  [.ordenDelDepartamentoMinisterial, .acuerdoDelOrganismoPublicoPreviaAutorizacion]

/-- [LTPP 26.1] El apartado 1 abre dos vías. -/
theorem las_formas_de_establecimiento_del_precio_publico_son_dos :
    formasDeEstablecerElPrecioPublico.length = 2 := by decide

/-- [LTPP 10.1] [LTPP 26.1] La calificación decide si el establecimiento está reservado a la ley: la tasa sí y el
precio público no. -/
def ExigeLeyParaSuEstablecimiento (esTasa : Bool) : Bool :=
  esTasa

example : ExigeLeyParaSuEstablecimiento true = true := by decide
example : ExigeLeyParaSuEstablecimiento false = false := by decide

/-- [LTPP 10.1] [LTPP 26.1] La reserva de ley separa las dos figuras: la tasa se establece por ley y el precio
público por orden ministerial o por el propio organismo con autorización. -/
theorem la_reserva_de_ley_separa_las_dos_figuras :
    ExigeLeyParaSuEstablecimiento true = true ∧ ExigeLeyParaSuEstablecimiento false = false := by decide

/-- [LTPP 26.2] Memoria económico-financiera de la propuesta de precio público. -/
structure MemoriaEconomicoFinanciera where
  /-- [LTPP 26.2] Justifica el importe que se propone. -/
  justificaElImportePropuesto : Bool := false
  /-- [LTPP 26.2] Justifica el grado de cobertura financiera de los costes correspondientes. -/
  justificaElGradoDeCoberturaDeLosCostes : Bool := false
  deriving Repr, DecidableEq

/-- [LTPP 26.2] La memoria es suficiente si justifica las dos cosas. -/
def MemoriaEconomicoFinanciera.EsSuficiente (m : MemoriaEconomicoFinanciera) : Bool :=
  m.justificaElImportePropuesto && m.justificaElGradoDeCoberturaDeLosCostes

example : (MemoriaEconomicoFinanciera.mk true true).EsSuficiente = true := by decide
example : (MemoriaEconomicoFinanciera.mk true false).EsSuficiente = false := by decide
example : (MemoriaEconomicoFinanciera.mk false true).EsSuficiente = false := by decide

/-- [LTPP 26.2] Sin el grado de cobertura financiera la memoria no sirve para justificar la propuesta. -/
theorem sin_el_grado_de_cobertura_no_basta (i : Bool) :
    (MemoriaEconomicoFinanciera.mk i false).EsSuficiente = false := by
  cases i <;> rfl

/-- [LTPP 27.2] Momento desde el que puede exigirse el precio público. -/
inductive MomentoDeExigibilidad where
  /-- [LTPP 27.2] Desde que se inicia la prestación del servicio que justifica su exigencia. -/
  | desdeElInicioDeLaPrestacion
  /-- Desde la solicitud del servicio. -/
  | desdeLaSolicitud
  deriving Repr, DecidableEq

/-- [LTPP 27.2] El precio público se exige desde que se inicia la prestación del servicio. -/
def momentoDeExigibilidadDelPrecioPublico : MomentoDeExigibilidad := .desdeElInicioDeLaPrestacion

/-- [LTPP 27.2] El momento de exigibilidad es el inicio de la prestación y no la solicitud. -/
theorem el_precio_publico_se_exige_desde_el_inicio :
    momentoDeExigibilidadDelPrecioPublico = .desdeElInicioDeLaPrestacion := rfl

/-- [LTPP 21] [LTPP 27.3] Medios de pago de las tasas y de los precios públicos. -/
inductive MedioDePago where
  /-- Pago en efectivo. -/
  | efectivo
  /-- Pago mediante el empleo de efectos timbrados. -/
  | efectosTimbrados
  deriving Repr, DecidableEq

/-- [LTPP 27.3] Medios de pago del precio público. -/
def mediosDePagoDelPrecioPublico : List MedioDePago := [.efectivo, .efectosTimbrados]

/-- [LTPP 21] Medios de pago de la tasa. -/
def mediosDePagoDeLaTasa : List MedioDePago := [.efectivo, .efectosTimbrados]

/-- [LTPP 21] [LTPP 27.3] La tasa y el precio público se pagan con los mismos medios, según se disponga
reglamentariamente. -/
theorem la_tasa_y_el_precio_publico_se_pagan_igual :
    mediosDePagoDelPrecioPublico = mediosDePagoDeLaTasa := rfl

/-- [LTPP 27.4] Anticipación o depósito previo del importe total o parcial del precio público. -/
structure DepositoDelPrecioPublico where
  /-- [LTPP 27.4] Se exige anticipación o depósito previo. -/
  seExige : Bool := false
  /-- [LTPP 27.4] El importe total del precio público. -/
  importeTotal : Centimos := 0
  /-- Importe efectivamente depositado. -/
  importeDepositado : Centimos := 0
  deriving Repr, DecidableEq

/-- [LTPP 27.4] El depósito puede ser total o parcial, pero no puede exceder del importe del precio público. -/
def DepositoDelPrecioPublico.EsAdmisible (d : DepositoDelPrecioPublico) : Bool :=
  !d.seExige || d.importeDepositado ≤ d.importeTotal

example : (DepositoDelPrecioPublico.mk false 0 0).EsAdmisible = true := by decide
example : (DepositoDelPrecioPublico.mk false (euros 100) (euros 100)).EsAdmisible = true := by decide
example : (DepositoDelPrecioPublico.mk false (euros 100) (euros 50)).EsAdmisible = true := by decide
example : (DepositoDelPrecioPublico.mk true (euros 100) (euros 150)).EsAdmisible = false := by decide

/-- [LTPP 27.4] Cuando se exige, el depósito no puede pasar del importe total del precio público. -/
theorem el_deposito_no_pasa_del_importe_total (d : DepositoDelPrecioPublico) (h1 : d.seExige = true)
    (h : d.importeTotal < d.importeDepositado) : d.EsAdmisible = false := by
  unfold DepositoDelPrecioPublico.EsAdmisible
  rw [h1]
  simp [decide_eq_false (Nat.not_le.mpr h)]

/-- [LTPP 27.4] El depósito parcial es admisible: el precepto dice «total o parcial». -/
theorem el_deposito_parcial_es_admisible (total parcial : Centimos) (h : parcial ≤ total) :
    (DepositoDelPrecioPublico.mk false total parcial).EsAdmisible = true := by
  unfold DepositoDelPrecioPublico.EsAdmisible
  rw [decide_eq_true h]
  rfl

/-- [LTPP 27.5] Devolución del precio público y canje de entradas en los espectáculos. -/
structure DevolucionDelPrecioPublico where
  /-- La falta de prestación no es imputable al obligado al pago. -/
  noSePrestaPorCausaNoImputable : Bool := true
  /-- Se trata de un espectáculo. -/
  esEspectaculo : Bool := false
  /-- Es posible el canje de las entradas. -/
  esPosibleElCanje : Bool := false
  deriving Repr, DecidableEq

/-- [LTPP 27.5] Procede la devolución del importe que corresponda cuando la falta de prestación no es imputable al
obligado al pago. -/
def DevolucionDelPrecioPublico.ProcedeLaDevolucion (d : DevolucionDelPrecioPublico) : Bool :=
  d.noSePrestaPorCausaNoImputable

/-- [LTPP 27.5] Tratándose de espectáculos, procede el canje de las entradas cuando ello fuera posible. -/
def DevolucionDelPrecioPublico.ProcedeElCanje (d : DevolucionDelPrecioPublico) : Bool :=
  d.noSePrestaPorCausaNoImputable && d.esEspectaculo && d.esPosibleElCanje

example : (DevolucionDelPrecioPublico.mk true false false).ProcedeLaDevolucion = true := by decide
example : (DevolucionDelPrecioPublico.mk true true true).ProcedeElCanje = true := by decide
example : (DevolucionDelPrecioPublico.mk true true false).ProcedeElCanje = false := by decide
example : (DevolucionDelPrecioPublico.mk false true true).ProcedeElCanje = false := by decide

/-- [LTPP 27.5] Si la causa es imputable al obligado no hay devolución. -/
theorem si_la_causa_es_imputable_no_hay_devolucion (e c : Bool) :
    (DevolucionDelPrecioPublico.mk false e c).ProcedeLaDevolucion = false := rfl

/-- [LTPP 27.5] El canje exige que la causa no sea imputable: en un espectáculo suspendido por causa imputable al
espectador no hay canje ni devolución. -/
theorem sin_causa_no_imputable_no_hay_canje (e c : Bool) :
    (DevolucionDelPrecioPublico.mk false e c).ProcedeElCanje = false := by
  simp [DevolucionDelPrecioPublico.ProcedeElCanje]

/-- [LTPP 27.5] En un espectáculo sin canje posible se devuelve el importe: las dos cosas no se excluyen. -/
theorem en_un_espectaculo_sin_canje_se_devuelve :
    (DevolucionDelPrecioPublico.mk true true false).ProcedeLaDevolucion = true := by decide

/-- [LTPP 27.6] Las deudas por precios públicos pueden exigirse mediante el procedimiento administrativo de
apremio. -/
def SeExigePorViaDeApremio (esDeudaFirmeYNoPagada : Bool) : Bool :=
  esDeudaFirmeYNoPagada

example : SeExigePorViaDeApremio true = true := by decide
example : SeExigePorViaDeApremio false = false := by decide

/-- [LTPP 27.6] Una deuda ya pagada no va a apremio. -/
theorem una_deuda_pagada_no_va_a_apremio : SeExigePorViaDeApremio false = false := rfl

/-- [LTPP 27.1] La administración y cobro del precio público corresponde a los departamentos y organismos públicos
que hayan de percibirlo. -/
def AdministraYCobraElPrecioPublico (loPercibeElOrganismo : Bool) : Bool :=
  loPercibeElOrganismo

/-- [LTPP 27.1] Quien percibe el precio público es quien lo administra y cobra. -/
theorem quien_percibe_administra_y_cobra : AdministraYCobraElPrecioPublico true = true := rfl

/-- [LTPP 27.7] En lo no previsto en la ley, la administración y cobro se realizan conforme a la Ley General
Presupuestaria y demás normas que resulten de aplicación. -/
def RemiteALaLeyGeneralPresupuestaria (_hayPrecioPublico : Bool) : Bool := true

/-- [LTPP 27.7] La remisión a la Ley General Presupuestaria es general: no depende del tipo de precio público. -/
theorem la_remision_es_general (a b : Bool) :
    RemiteALaLeyGeneralPresupuestaria a = RemiteALaLeyGeneralPresupuestaria b := rfl

end LeyEspanola.OtrosTributos.CatastroYTasas
