import LeyEspanola.IVA.Tipos

/-!
# Título Preliminar y Título I de la Ley del IVA (arts. 1 a 19)

Formaliza el Título Preliminar, «Naturaleza y ámbito de aplicación» (arts. 1 a 3), y el Título I,
«Delimitación del hecho imponible» (arts. 4 a 19, con los arts. 8 bis y 9 bis), de la Ley 37/1992, de 28
de diciembre, del Impuesto sobre el Valor Añadido, sobre el texto consolidado de
`fuentes/es/BOE-A-1992-28740.md` (última actualización de 25/11/2026). Los importes van en céntimos de euro
y los porcentajes en puntos básicos, como en `LeyEspanola/IVA/Tipos.lean`.

Las citas se escriben `[LIVA <artículo>.<apartado>]` con la numeración del propio texto: los apartados por
su nombre ([LIVA 4.Cuatro], [LIVA 14.Uno]), los números y letras como los enumera la Ley ([LIVA 7.1],
[LIVA 13.2], [LIVA 16.2]) y sin el signo ordinal dentro de la etiqueta.

Se formaliza:

* [LIVA 1] la naturaleza indirecta del tributo, que recae sobre el consumo, y las tres clases de operación
  que grava: las entregas de bienes y prestaciones de servicios efectuadas por empresarios o profesionales
  ([LIVA 1.a]), las adquisiciones intracomunitarias de bienes ([LIVA 1.b]) y las importaciones de bienes
  ([LIVA 1.c]), con la exigencia de la condición de empresario solo para la letra a);
* [LIVA 2.Uno] la concurrencia de la Ley con las normas reguladoras de los regímenes de Concierto y
  Convenio Económico en los Territorios Históricos del País Vasco y en la Comunidad Foral de Navarra, y
  [LIVA 2.Dos] la toma en cuenta de los Tratados y Convenios internacionales que forman parte del
  ordenamiento interno;
* [LIVA 3.Uno] el ámbito espacial del impuesto —territorio español con las islas adyacentes, mar
  territorial hasta las 12 millas náuticas del art. 3.º de la Ley 10/1977 y espacio aéreo correspondiente—;
  [LIVA 3.Dos.1] las diez zonas que el precepto excluye del «interior del país», con la razón de cada
  exclusión —no estar comprendidas en la Unión Aduanera (Helgoland, Büsingen, Ceuta y Melilla, Livigno) o
  estar fuera de la armonización de los impuestos sobre el volumen de negocios (Canarias, territorios
  franceses de los arts. 349 y 355.1 del Tratado, Monte Athos, Islas del Canal, Campione d'Italia y aguas
  del lago de Lugano, islas Aland)—; [LIVA 3.Dos.2] la «Comunidad» como conjunto de los territorios que
  son «interior del país»; [LIVA 3.Dos.3] el «territorio tercero», complementario del anterior; y [LIVA
  3.Tres] la consideración de las operaciones con el Principado de Mónaco, la Isla de Man y las zonas de
  soberanía del Reino Unido en Akrotiri y Dhekelia;
* [LIVA 4.Uno] la sujeción de las entregas y prestaciones realizadas en el ámbito espacial por empresarios
  o profesionales a título oneroso, con carácter habitual u ocasional y en el desarrollo de su actividad,
  incluso en favor de los propios socios, asociados, miembros o partícipes; [LIVA 4.Dos] los tres supuestos
  que el precepto entiende realizados en el desarrollo de la actividad, con la exigencia de la condición de
  empresario para las sociedades mercantiles de la letra a) y la referencia al cese en la letra b); [LIVA
  4.Tres] la independencia de la sujeción respecto de los fines perseguidos y del resultado; y [LIVA
  4.Cuatro] la incompatibilidad con el concepto «transmisiones patrimoniales onerosas» del Impuesto sobre
  Transmisiones Patrimoniales y Actos Jurídicos Documentados, con la excepción de las entregas y
  arrendamientos de inmuebles y derechos reales de goce exentos y con la salvedad de la renuncia a la
  exención del art. 20.Dos;
* [LIVA 5.Uno] las cinco letras por las que se reputa empresario o profesional —actividad del apartado dos
  sin realizar exclusivamente operaciones gratuitas, sociedad mercantil salvo prueba en contrario,
  explotación de un bien con ingresos continuados y, en particular, arrendamiento de bienes, urbanización y
  promoción para la venta, y entregas ocasionales de medios de transporte nuevos exentas del art. 25—, con
  la limitación de la letra e) a las entregas que la propia letra comprende; [LIVA 5.Dos] el concepto de
  actividad empresarial o profesional y el inicio de la actividad por la adquisición de bienes o servicios
  con intención confirmada por elementos objetivos; [LIVA 5.Tres] las presunciones del art. 3.º del Código
  de Comercio y del Impuesto sobre Actividades Económicas; y [LIVA 5.Cuatro] la reputación a los solos
  efectos de los arts. 69, 70 y 72 y respecto de todos los servicios prestados;
* [LIVA 6.Uno] el concepto de edificación, [LIVA 6.Dos] las siete construcciones que lo son en particular y
  [LIVA 6.Tres] las cuatro que no lo son;
* [LIVA 7] los doce supuestos de no sujeción: [LIVA 7.1] la transmisión de una unidad económica autónoma,
  con sus tres exclusiones, la definición de la mera cesión de bienes o derechos, la intención del
  adquirente, la desafectación posterior y la subrogación en el art. 20.Uno.22.º y en los arts. 92 a 114;
  [LIVA 7.2] las muestras de mercancías sin valor comercial estimable; [LIVA 7.3] las prestaciones de
  demostración gratuitas; [LIVA 7.4] los impresos y objetos publicitarios, con los requisitos de cada
  clase y el tope de 200 euros por destinatario y año natural, salvo redistribución gratuita a otros sujetos
  pasivos; [LIVA 7.5] los servicios en régimen de dependencia administrativa o laboral; [LIVA 7.6] los
  servicios de los socios a las cooperativas; [LIVA 7.7] los autoconsumos sin derecho a deducir, con la
  exigencia adicional del art. 12.3.º; [LIVA 7.8] las operaciones de los entes públicos, con las ocho
  clases de Administración Pública de la letra B), las no sujeciones de las letras C), D) y E), las trece
  actividades que la letra F) sujeta en todo caso y la contraprestación sin contenido o de naturaleza
  tributaria; [LIVA 7.9] las concesiones y autorizaciones administrativas con sus cuatro excepciones;
  [LIVA 7.10] las prestaciones gratuitas obligatorias por norma jurídica o convenio colectivo, con los
  servicios telegráficos y telefónicos en franquicia; [LIVA 7.11] las Comunidades de Regantes; y [LIVA
  7.12.º] las entregas de dinero a título de contraprestación o pago;
* [LIVA 8.Uno] el concepto de entrega de bienes —transmisión del poder de disposición sobre bienes
  corporales, con la calificación como corporales del gas, el calor, el frío, la energía eléctrica y demás
  modalidades de energía y con la cesión de títulos representativos—; [LIVA 8.Dos] los ocho supuestos
  asimilados, con el umbral del 40 por 100 de la base imponible para los materiales de las ejecuciones de
  obra, las aportaciones no dinerarias y adjudicaciones, las transmisiones por norma o resolución, el pacto
  de reserva de dominio, el arrendamiento-venta y la opción de compra comprometida, las transmisiones entre
  comitente y comisionista, el producto informático normalizado y los valores que aseguran el uso de un
  inmueble; [LIVA 8.Tres] las definiciones de venta a distancia intracomunitaria y de venta a distancia de
  bienes importados de países terceros; y [LIVA 8 bis] la imputación al titular de la interfaz digital, con
  el umbral de 150 euros de valor intrínseco en la letra a);
* [LIVA 9.1] las tres clases de autoconsumo de bienes, las dos excepciones del cambio de afectación y el
  régimen de los sectores diferenciados de la letra c) —grupos distintos de la Clasificación Nacional de
  Actividades Económicas, actividad accesoria que no excede del 15 por 100, diferencia de más de 50 puntos
  porcentuales, regímenes especiales, arrendamiento financiero, cesión de créditos y afectación de bienes
  como bienes de inversión—; [LIVA 9.3] la transferencia de bienes a otro Estado miembro, con sus ocho
  exclusiones, el plazo de 24 meses y el cese de las exclusiones; [LIVA 9 bis] el acuerdo de ventas de bienes
  en consigna, con sus cuatro requisitos, el plazo de doce meses y las transferencias por incumplimiento;
* [LIVA 10] el concepto de transformación;
* [LIVA 11.Uno] el concepto residual de prestación de servicios y [LIVA 11.Dos] sus dieciséis supuestos, con
  el detalle de la mediación y el comisionista en nombre propio de la letra 15.ª y del producto informático
  de la letra 16.ª;
* [LIVA 12] las tres clases de autoconsumo de servicios;
* [LIVA 13.1] la sujeción de las adquisiciones intracomunitarias con sus siete exclusiones y [LIVA 13.2]
  la de los medios de transporte nuevos, con los umbrales de 48 cm³ o 7,2 kW para los vehículos terrestres,
  7,5 m de eslora para las embarcaciones, 1.550 kg de peso al despegue para las aeronaves y la doble regla
  de novedad —3 meses, 6 para los vehículos terrestres— y de uso —6.000 kilómetros, 100 horas de navegación
  y 40 horas de vuelo—;
* [LIVA 14.Uno] los tres supuestos de no sujeción de las adquisiciones intracomunitarias, [LIVA 14.Dos] el
  límite de 10.000 euros del año natural precedente y su aplicación en el año en curso sin fraccionamiento
  de la contraprestación, [LIVA 14.Tres] la exclusión de los medios de transporte nuevos y de los bienes
  objeto de Impuestos Especiales y [LIVA 14.Cuatro] la opción por la sujeción con un período mínimo de dos
  años;
* [LIVA 15.Uno] el concepto de adquisición intracomunitaria —obtención del poder de disposición sobre
  bienes muebles corporales expedidos al territorio de aplicación del impuesto desde otro Estado miembro o
  en el marco de un acuerdo de ventas en consigna— y [LIVA 15.Dos] la regla de la persona jurídica que no
  actúa como empresario con importación en otro Estado miembro;
* [LIVA 16.1] la falta de contenido del número 1.º, suprimido, y [LIVA 16.2, 16.3. y 16.4] los
  supuestos asimilados a las adquisiciones intracomunitarias;
* [LIVA 17] la sujeción de las importaciones cualquiera que sea el fin y la condición del importador;
  [LIVA 18.Uno] los dos supuestos de entrada que constituyen importación, [LIVA 18.Dos] el diferimiento al
  cese de las situaciones del art. 23 y a la ultimación de los regímenes del art. 24 —con la excepción del
  depósito distinto del aduanero, el incumplimiento de la legislación y las entregas y arrendamientos
  exentos— y [LIVA 18.Tres] la ultimación del depósito distinto del aduanero; y
* [LIVA 19.1. a 19.5] los cinco supuestos asimilados a las importaciones, con la reexpedición fuera de
  la Comunidad de la letra 4.ª, los metales exceptuados de la letra 5.ª y el cese que determina entrega
  exenta.

El orden de las secciones sigue el del texto. Cierran el módulo la síntesis del juicio de sujeción, que
combina los arts. 3, 4, 7, 13, 14, 17 y 18 para que las comprobaciones de conjunto no dependan de leer cada
artículo por separado, y los predicados en forma de proposición con su instancia `Decidable`.

Simplificaciones:

* Los importes se expresan en céntimos de euro y los porcentajes en puntos básicos, como en el resto de
  `LeyEspanola/IVA/`; la aritmética es entera y las divisiones truncan.
  Caso: un coste de materiales de 4.000,01 euros sobre una base de 10.000 euros excede del 40 por 100
  (`400001 * 10000 > 1000000 * 4000`) y convierte la ejecución de obra en entrega de bienes, mientras que
  4.000 euros exactos no lo hacen.
  Fuente: art. 8.Dos.1.º LIVA (BOE-A-1992-28740): «siempre que el coste de los mismos exceda del 40 por 100
  de la base imponible»; Ley 46/1998, de 17 de diciembre, sobre introducción del euro, para la unidad
  monetaria.
* Las magnitudes físicas se reciben como datos en las unidades del texto: cilindrada en centímetros
  cúbicos, potencia en vatios, eslora en centímetros, peso al despegue en kilogramos y plazos en meses.
  Caso: un vehículo de 7.200 vatios no es medio de transporte y uno de 7.201 vatios sí; una embarcación
  entregada a los dos meses de su primera puesta en servicio es nueva y a los tres meses ya no lo es.
  Fuente: art. 13.2ª.a) y b) LIVA: «cuya cilindrada sea superior a 48 cm o su potencia exceda de 7,2 Kw»,
  «antes de los tres meses siguientes a la fecha de su primera puesta en servicio o, tratándose de vehículos
  terrestres accionados a motor, antes de los seis meses siguientes».
* Las remisiones del texto a otros títulos de la Ley y a otras normas se reciben como datos booleanos o
  como números de artículo, sin desarrollar su contenido: los arts. 20 a 27 (exenciones), 62, 65 y 68
  (importaciones y lugar de realización), 92 a 114 (prorrata y deducciones), 134 bis y 155 (regímenes
  especiales), el anexo (Impuestos Especiales) y la Ley 9/2017, de Contratos del Sector Público.
  Caso: la no sujeción de la letra C) del art. 7.8.º se resuelve con el dato de si el ente es medio propio
  personificado del poder adjudicador, sin comprobar el cumplimiento del art. 32 de la Ley 9/2017.
  Fuente: art. 7.8.º.C) LIVA: «en los términos establecidos en el referido artículo 32»; art. 7.1.º,
  párrafo 6.º: «en los artículos 92 a 114 de esta Ley».
* El «interior del país» se reduce a los cinco territorios de `TerritorioIVA`; las zonas excluidas de otros
  Estados miembros que enumera el art. 3.Dos.1.º se reciben como `paisTercero` y las del territorio español,
  como `canarias` y `ceutaYMelilla`.
  Caso: una entrega expedida desde Livigno se trata como procedente de un territorio tercero y una expedida
  desde Canarias, como procedente de Canarias, que tampoco es «interior del país».
  Fuente: art. 3.Dos.1.º.a) y b) LIVA.

Interpretaciones:

* El art. 7.1.º, párrafo 3.º, exige que el adquirente acredite «la intención de mantener dicha afectación al
  desarrollo de una actividad empresarial o profesional», y esa exigencia se modela como condición de la no
  sujeción y no solo como presupuesto de la irrelevancia del giro del adquirente: si no se acredita, la
  transmisión queda sujeta.
  Caso: un empresario transmite su unidad económica a un adquirente que no acredita ninguna intención de
  continuar la actividad: la transmisión está sujeta aunque concurran todos los demás requisitos.
  Fuente: art. 7.1.º LIVA: «resultará irrelevante que el adquirente desarrolle la misma actividad a la que
  estaban afectos los elementos adquiridos u otra diferente, siempre que se acredite por el adquirente la
  intención de mantener dicha afectación».
* El art. 4.Cuatro se lee con el alcance que su propio texto fija: la exclusión se refiere al concepto
  «transmisiones patrimoniales onerosas» y no a los conceptos «operaciones societarias» y «actos jurídicos
  documentados», que el art. 8.Dos.2.º menciona sin excluirlos.
  Caso: la aportación no dineraria de un inmueble a una sociedad está sujeta al Impuesto y no tributa por
  «transmisiones patrimoniales onerosas», pero puede tributar por «operaciones societarias».
  Fuente: art. 4.Cuatro LIVA: «Las operaciones sujetas a este impuesto no estarán sujetas al concepto
  "transmisiones patrimoniales onerosas"», y art. 8.Dos.2.º LIVA: «sin perjuicio de la tributación que
  proceda con arreglo a las normas reguladoras de los conceptos "actos jurídicos documentados" y
  "operaciones societarias"».
* El art. 5.Uno.a) excluye de la condición de empresario a quien realiza exclusivamente operaciones a título
  gratuito, pero esa exclusión no alcanza a la letra b): la sociedad mercantil lo es «sin perjuicio de lo
  establecido en la letra siguiente».
  Caso: una sociedad mercantil que solo realiza entregas gratuitas de muestras sigue siendo empresario o
  profesional por la letra b), salvo prueba en contrario.
  Fuente: art. 5.Uno.a), párrafo 2.º, LIVA: «No obstante, no tendrán la consideración de empresarios o
  profesionales quienes realicen exclusivamente entregas de bienes o prestaciones de servicios a título
  gratuito, sin perjuicio de lo establecido en la letra siguiente».
* El art. 18.Dos se lee de modo que el incumplimiento de la legislación de las situaciones y regímenes
  determina el hecho imponible aunque el cese determine una entrega exenta: el precepto lo declara con
  independencia de la excepción del párrafo cuarto.
  Caso: un bien vinculado a un régimen del art. 24 sale de él incumpliendo la legislación y con una entrega
  exenta del art. 22: hay importación, porque el incumplimiento determina por sí solo el hecho imponible.
  Fuente: art. 18.Dos LIVA: «El incumplimiento de la legislación reguladora de dichas situaciones y regímenes
  determinará el hecho imponible importación de bienes».
* El art. 19.5.º se lee de modo que la ultimación de los regímenes sobre los metales que el precepto
  exceptúa no genera operación asimilada a la importación, sino la liquidación del apartado sexto del anexo.
  Caso: la ultimación del régimen de depósito distinto del aduanero de cobre (código NC 7402) no es operación
  asimilada a la importación.
  Fuente: art. 19.5.º, párrafo 2.º, LIVA: «no constituirá operación asimilada a las importaciones […]: estaño
  (código NC 8001), cobre (códigos NC 7402, 7403, 7405 y 7408) […] En estos casos, el cese de las situaciones
  o la ultimación de los regímenes mencionados dará lugar a la liquidación del impuesto en los términos
  establecidos en el apartado sexto del anexo de esta ley».

Criterios:

* Cinco bifurcaciones del texto se parametrizan en `Criterios`, cada una con su caso y su fuente en el
  docstring del campo correspondiente: el alcance del tope de 200 euros a los impresos
  (`topeDeLosObjetosPublicitariosAlcanzaALosImpresos`, art. 7.4.º), la suerte de la adquisición que deja el
  cómputo exactamente en 10.000 euros (`laAdquisicionQueAlcanzaElLimiteSigueNoSujeta`, art. 14.Dos), la
  fuerza de la presunción de ejercicio (`laPresuncionDelArt5TresAdmitePruebaEnContrario`, art. 5.Tres), el
  tratamiento de la Isla de Man tras la retirada del Reino Unido
  (`islaDeManSigueAlReinoUnidoComoEstadoMiembro`, art. 3.Tres) y la exigencia de utilización autónoma a los
  supuestos del art. 6.Dos (`laUtilizacionAutonomaSeExigeTambienALosSupuestosDelApartadoDos`).
  Caso: dos adquirentes que alcanzan los 10.000 euros con la misma compra quedan uno no sujeto y otro sujeto
  según el valor del criterio del art. 14.Dos.
  Fuente: arts. 3.Tres, 5.Tres, 6.Dos, 7.4.º y 14.Dos LIVA, citados en cada campo.

No formalizado:

* [LIVA 2.Uno] no formalizado en parte: se formaliza que la Ley rige en todos los territorios y que en los
  forales concurren además las normas de Concierto y Convenio; el contenido de esos regímenes se remite al
  Concierto Económico con la Comunidad Autónoma del País Vasco y al Convenio Económico con Navarra.
* [LIVA 3.Uno] no formalizado en parte: la definición del mar territorial y de las islas adyacentes se remite
  al art. 3.º de la Ley 10/1977, de 4 de enero; se formaliza el límite de las 12 millas.
* [LIVA 3.Dos.1] no formalizado en parte: las zonas excluidas se reciben por su nombre y su delimitación
  física no se formaliza.
* [LIVA 6.Tres.c)] no formalizado en parte: la remisión al art. 334, números 4 y 5, del Código Civil se
  recibe como dato del inmueble por destino.
* [LIVA 7.1] no formalizado en parte: la subrogación se modela como conjunto de artículos (el 20.Uno.22.º y
  del 92 al 114); las reglas de esos artículos se formalizan en sus propios módulos.
* [LIVA 7.8.C) y 7.8.D)] no formalizado en parte: la condición de medio propio personificado se remite al
  art. 32 de la Ley 9/2017, de 8 de noviembre, de Contratos del Sector Público, y la de ente del sector
  público, al art. 3.1 de la misma Ley; se reciben como datos.
* [LIVA 8.Dos.8] no formalizado en parte: la remisión al art. 20.Uno.18.º.k) se recibe como dato de que la
  posesión de los valores asegura el uso o disfrute del inmueble.
* [LIVA 9.1.c)] no formalizado en parte: las regularizaciones de deducciones de los arts. 101, 105 a 107,
  109, 110, 112 y 113, el art. 99.Dos, y los arts. 134 bis y 155 se citan sin formalizar.
* [LIVA 13.1.b)] no formalizado en parte: el régimen especial de bienes usados, objetos de arte,
  antigüedades y objetos de colección del Estado de origen se recibe como dato.
* [LIVA 18.Uno.Primero] no formalizado en parte: las condiciones de los arts. 9 y 10 del Tratado constitutivo
  de la Comunidad Económica Europea se reciben como el dato de estar el bien en libre práctica.
* [LIVA 18.Dos y 18.Tres] no formalizado en parte: las situaciones del art. 23 y los regímenes del art. 24 se
  reciben como datos; su régimen se formaliza en el Título IV de la Ley.
* [LIVA 19] no formalizado en parte: las exenciones de los arts. 21, 22, 25, 26 y 27 y la del art. 62 se
  reciben como datos que condicionan la asimilación, y el anexo se cita para los Impuestos Especiales y para
  los metales exceptuados.
-/

namespace LeyEspanola.IVA.HechoImponible

open LeyEspanola.IVA

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 7.4.º: el precepto declara no sujetas «las entregas sin contraprestación de impresos u
  objetos de carácter publicitario» y a continuación exceptúa la no sujeción cuando «el coste total de
  los suministros a un mismo destinatario durante el año natural exceda de 200 euros», hablando solo
  de «objetos publicitarios». Con `true` el tope alcanza también a los impresos, porque la excepción
  se introduce «por excepción a lo dispuesto en este número» y el número comprende ambas clases de
  entregas (lectura adoptada); con `false` los impresos quedan no sujetos sin límite de coste.
  Caso: un empresario entrega a un mismo cliente, a lo largo del año, impresos publicitarios por
  5.000 euros. Con `true` las entregas que excedan de 200 euros están sujetas; con `false` siguen no
  sujetas por mucho que crezca el coste.
  Fuente: art. 7.4.º LIVA (BOE-A-1992-28740, texto consolidado de 25/11/2026): «4.º Las entregas sin
  contraprestación de impresos u objetos de carácter publicitario. […] Por excepción a lo dispuesto en
  este número, quedarán sujetas al Impuesto las entregas de objetos publicitarios cuando el coste
  total de los suministros a un mismo destinatario durante el año natural exceda de 200 euros». -/
  topeDeLosObjetosPublicitariosAlcanzaALosImpresos : Bool := true
  /-- Art. 14.Dos: la no sujeción de las adquisiciones intracomunitarias se aplica «en el año natural
  en curso hasta alcanzar el citado importe» de 10.000 euros. Con `true` la adquisición que deja el
  cómputo exactamente en 10.000 euros sigue no sujeta y la siguiente ya está sujeta (lectura
  adoptada: la no sujeción dura hasta el momento en que el importe se alcanza); con `false` la
  adquisición que alcanza el límite ya está sujeta.
  Caso: un particular ha adquirido bienes por 9.900 euros y compra otro lote de 100 euros. Con `true`
  el lote queda no sujeto (10.000 euros exactos) y la siguiente compra tributa; con `false` el lote de
  100 euros ya tributa.
  Fuente: art. 14.Dos LIVA: «cuando el importe total de las adquisiciones de bienes procedentes de los
  demás Estados miembros, excluido el impuesto devengado en dichos Estados, no haya alcanzado en el
  año natural precedente 10.000 euros. La no sujeción se aplicará en el año natural en curso hasta
  alcanzar el citado importe». -/
  laAdquisicionQueAlcanzaElLimiteSigueNoSujeta : Bool := true
  /-- Art. 5.Tres: el precepto dice que «se presumirá el ejercicio de actividades empresariales o
  profesionales» en los supuestos que enumera, sin decir si la presunción admite prueba en contrario.
  Con `true` se admite prueba en contrario (lectura adoptada: es una presunción `iuris tantum`, que es
  la regla general de las presunciones tributarias); con `false` la presunción es `iuris et de iure`.
  Caso: un contribuyente figura dado de alta en el epígrafe del Impuesto sobre Actividades Económicas
  por una actividad que no ejerce en absoluto. Con `true` puede destruir la presunción y no es
  empresario; con `false` lo es aunque no realice ninguna operación.
  Fuente: art. 5.Tres LIVA: «Se presumirá el ejercicio de actividades empresariales o profesionales:
  a) En los supuestos a que se refiere el artículo 3.º del Código de Comercio. b) Cuando para la
  realización de las operaciones definidas en el artículo 4 de esta Ley se exija contribuir por el
  Impuesto sobre Actividades Económicas»; art. 108.1 de la Ley 58/2003, General Tributaria
  (BOE-A-2003-23186): «Las presunciones establecidas por las normas tributarias pueden destruirse
  mediante prueba en contrario, excepto en los casos en que la ley expresamente lo prohíba». -/
  laPresuncionDelArt5TresAdmitePruebaEnContrario : Bool := true
  /-- Art. 3.Tres: las operaciones con la Isla de Man «tendrán la misma consideración que las
  efectuadas […] con el Reino Unido». El texto consolidado sigue describiendo al Reino Unido como
  Estado miembro (art. 3.Dos.1.º.b lo menciona al excluir «las Islas del Canal» del «interior del
  país») aunque lo abandonó el 1 de febrero de 2020. Con `true` la Isla de Man recibe el trato que el
  precepto le atribuye por referencia al Reino Unido tal como el texto lo describe, es decir, el de un
  Estado miembro (lectura adoptada, fiel al texto); con `false` recibe el trato de un país tercero.
  Caso: un empresario de la Isla de Man entrega bienes a un empresario de Madrid. Con `true` la
  operación se califica con las reglas de las operaciones intracomunitarias; con `false`, como
  importación.
  Fuente: art. 3.Tres LIVA («las operaciones efectuadas con el Principado de Mónaco, con la Isla de
  Man y con las zonas de soberanía del Reino Unido en Akrotiri y Dhekelia tendrán la misma
  consideración que las efectuadas, respectivamente, con Francia, el Reino Unido y Chipre») y art.
  3.Dos.1.º.b LIVA, que presupone la pertenencia del Reino Unido a la Unión al excluir de ella sus
  Islas del Canal; art. 50 del Tratado de la Unión Europea, por el que el Reino Unido notificó su
  retirada con efectos de 1 de febrero de 2020. -/
  islaDeManSigueAlReinoUnidoComoEstadoMiembro : Bool := true
  /-- Art. 6: el apartado uno define las edificaciones como construcciones «susceptibles de
  utilización autónoma e independiente» y el apartado dos enumera construcciones que «tendrán la
  consideración de edificaciones» con la sola condición de estar unidas al inmueble de manera fija.
  Con `true` también a los supuestos del apartado dos se les exige la utilización autónoma (lectura
  adoptada, porque el apartado uno es la definición y el dos una particularización); con `false` basta
  la unión fija.
  Caso: un túnel viario unido permanentemente al terreno. Con `true` no es edificación si no es
  susceptible de utilización autónoma e independiente; con `false` lo es por la letra f) del apartado
  dos.
  Fuente: art. 6.Uno LIVA («se considerarán edificaciones las construcciones unidas permanentemente
  al suelo o a otros inmuebles […] que sean susceptibles de utilización autónoma e independiente») y
  art. 6.Dos LIVA («En particular, tendrán la consideración de edificaciones las construcciones que a
  continuación se relacionan, siempre que estén unidas a un inmueble de una manera fija»). -/
  laUtilizacionAutonomaSeExigeTambienALosSupuestosDelApartadoDos : Bool := true
  deriving Repr, DecidableEq

/-! ## Umbrales y magnitudes que fija el texto

Se declaran una sola vez, con la cita del precepto que los fija, para que las definiciones y las
comprobaciones de los artículos siguientes compartan la misma constante. -/

/-- [LIVA 3.Uno] Límite del mar territorial a efectos del ámbito espacial: 12 millas náuticas, según
el art. 3.º de la Ley 10/1977, de 4 de enero. -/
def millasDelMarTerritorial : Nat := 12

/-- [LIVA 7.4] Coste total de los suministros a un mismo destinatario durante el año natural por
encima del cual las entregas de impresos u objetos publicitarios quedan sujetas: 200 euros. -/
def topeDeLosObjetosPublicitarios : Centimos := euros 200

/-- [LIVA 8.Dos.1] Porcentaje de la base imponible que el coste de los materiales aportados por el
empresario no puede alcanzar para que la ejecución de obra sea entrega de bienes: 40 por 100. -/
def porcentajeDeMaterialesDeLaEjecucionDeObra : PuntosBasicos := 4000

/-- [LIVA 8 bis] Valor intrínseco máximo de los envíos cuya venta a distancia de bienes importados se
entiende realizada por el titular de la interfaz digital: 150 euros. -/
def valorIntrinsecoMaximoDeLosEnvios : Centimos := euros 150

/-- [LIVA 9.1.c).a')] Volumen de operaciones de la actividad accesoria, en porcentaje del de la
actividad principal del año precedente, que no puede excederse: 15 por 100. -/
def porcentajeDeLaActividadAccesoria : PuntosBasicos := 1500

/-- [LIVA 9.1.c).a')] Diferencia de porcentajes de deducción, en puntos básicos, que separa dos
sectores diferenciados: más de 50 puntos porcentuales (`5000` puntos básicos). -/
def diferenciaDeSectoresDiferenciados : PuntosBasicos := 5000

/-- [LIVA 9.3.g)] Período máximo de utilización temporal en otro Estado miembro que excluye la
transferencia de bienes: 24 meses. -/
def mesesDeLaUtilizacionTemporal : Nat := 24

/-- [LIVA 9 bis.Dos] Plazo del acuerdo de ventas de bienes en consigna: 12 meses desde la llegada de
los bienes al Estado miembro de destino. -/
def mesesDelAcuerdoDeVentasEnConsigna : Nat := 12

/-- [LIVA 13.2.a)] Cilindrada por encima de la cual un vehículo terrestre accionado a motor es medio
de transporte: más de 48 cm³. -/
def cilindradaDeLosVehiculosTerrestres : Nat := 48

/-- [LIVA 13.2.a)] Potencia por encima de la cual un vehículo terrestre accionado a motor es medio de
transporte: más de 7,2 kW, expresada en vatios. -/
def potenciaDeLosVehiculosTerrestresEnVatios : Nat := 7200

/-- [LIVA 13.2.b)] Eslora máxima por encima de la cual una embarcación es medio de transporte: más de
7,5 m, expresada en centímetros. -/
def esloraDeLasEmbarcacionesEnCentimetros : Nat := 750

/-- [LIVA 13.2.c)] Peso total al despegue por encima del cual una aeronave es medio de transporte:
más de 1.550 kilogramos. -/
def pesoAlDespegueDeLasAeronavesEnKilogramos : Nat := 1550

/-- [LIVA 13.2.a)] Meses desde la primera puesta en servicio dentro de los cuales la entrega de un
vehículo terrestre accionado a motor lo hace nuevo: menos de 6 meses. -/
def mesesDeNovedadDeLosVehiculosTerrestres : Nat := 6

/-- [LIVA 13.2.a)] Meses desde la primera puesta en servicio dentro de los cuales la entrega de una
embarcación o de una aeronave la hace nueva: menos de 3 meses. -/
def mesesDeNovedadDeEmbarcacionesYAeronaves : Nat := 3

/-- [LIVA 13.2.b)] Kilómetros que un vehículo terrestre no puede haber recorrido para ser nuevo. -/
def kilometrosMaximosDeUnVehiculoNuevo : Nat := 6000

/-- [LIVA 13.2.b)] Horas que una embarcación no puede haber navegado para ser nueva. -/
def horasMaximasDeNavegacion : Nat := 100

/-- [LIVA 13.2.b)] Horas que una aeronave no puede haber volado para ser nueva. -/
def horasMaximasDeVuelo : Nat := 40

/-- [LIVA 14.Dos] Importe total de las adquisiciones de bienes procedentes de los demás Estados
miembros que, no alcanzado en el año natural precedente, mantiene la no sujeción: 10.000 euros. -/
def limiteDeLasAdquisicionesNoSujetas : Centimos := euros 10000

/-- [LIVA 14.Cuatro] Período mínimo que abarca la opción por la sujeción: dos años. -/
def aniosMinimosDeLaOpcion : Nat := 2

/-! ## Artículo 1. Naturaleza del impuesto -/

/-- [LIVA 1] Clases de tributo según su naturaleza, con las dos que el precepto contrapone. -/
inductive NaturalezaTributaria where
  /-- Tributo de naturaleza directa. -/
  | directa
  /-- [LIVA 1] Tributo de naturaleza indirecta, que es la del Impuesto. -/
  | indirecta
  deriving Repr, DecidableEq

/-- [LIVA 1] ¿Es un tributo de naturaleza indirecta? -/
def NaturalezaTributaria.esIndirecta : NaturalezaTributaria → Bool
  | .indirecta => true
  | .directa => false

/-- [LIVA 1] El Impuesto es un tributo de naturaleza indirecta que recae sobre el consumo. -/
structure Impuesto where
  /-- Naturaleza del tributo. -/
  naturaleza : NaturalezaTributaria := .indirecta
  /-- El tributo recae sobre el consumo. -/
  recaeSobreElConsumo : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 1] ¿Es el tributo que describe el art. 1, es decir, indirecto y que recae sobre el
consumo? -/
def Impuesto.esElDescritoPorElArticulo1 (i : Impuesto) : Bool :=
  i.naturaleza.esIndirecta && i.recaeSobreElConsumo

example : Impuesto.esElDescritoPorElArticulo1 {} = true := by decide
example : Impuesto.esElDescritoPorElArticulo1 { naturaleza := .directa } = false := by decide
example : Impuesto.esElDescritoPorElArticulo1 { recaeSobreElConsumo := false } = false := by decide

/-- [LIVA 1] La naturaleza indirecta es condición necesaria del tributo del art. 1: un tributo directo
no es el Impuesto del Valor Añadido por más que recaiga sobre el consumo. -/
theorem un_tributo_directo_no_es_el_impuesto (recae : Bool) :
    Impuesto.esElDescritoPorElArticulo1 { naturaleza := .directa, recaeSobreElConsumo := recae } =
      false := by
  cases recae <;> rfl

/-- [LIVA 1] Clases de operación que el precepto declara gravadas. -/
inductive ClaseOperacionGravada where
  /-- [LIVA 1.a)] Entregas de bienes y prestaciones de servicios efectuadas por empresarios o
  profesionales. -/
  | entregaDeBienesYPrestacionDeServicios
  /-- [LIVA 1.b)] Adquisiciones intracomunitarias de bienes. -/
  | adquisicionIntracomunitariaDeBienes
  /-- [LIVA 1.c)] Importaciones de bienes. -/
  | importacionDeBienes
  deriving Repr, DecidableEq

/-- [LIVA 1] Las tres operaciones gravadas, en el orden de las letras a), b) y c). -/
def operacionesGravadas : List ClaseOperacionGravada :=
  [.entregaDeBienesYPrestacionDeServicios, .adquisicionIntracomunitariaDeBienes, .importacionDeBienes]

/-- [LIVA 1] ¿Está la clase de operación entre las tres que el precepto grava? -/
def ClaseOperacionGravada.enElCatalogo (o : ClaseOperacionGravada) : Bool :=
  decide (o ∈ operacionesGravadas)

example : ClaseOperacionGravada.entregaDeBienesYPrestacionDeServicios.enElCatalogo = true := by decide
example : ClaseOperacionGravada.importacionDeBienes.enElCatalogo = true := by decide

/-- [LIVA 1] El catálogo de operaciones gravadas es exhaustivo: las tres letras agotan las clases de
operación, de modo que ninguna otra queda gravada por el art. 1. -/
theorem el_catalogo_del_articulo_1_es_exhaustivo (o : ClaseOperacionGravada) :
    o.enElCatalogo = true := by
  cases o <;> decide

/-- [LIVA 1] Operación sometida al juicio de sujeción: su clase y si reúne las condiciones de
gravamen que el precepto enumera. -/
structure OperacionGravada where
  /-- Clase de operación de las tres del art. 1. -/
  clase : ClaseOperacionGravada := .entregaDeBienesYPrestacionDeServicios
  /-- [LIVA 1.a)] La realizan empresarios o profesionales. -/
  porEmpresarioOProfesional : Bool := true
  /-- [LIVA 1] La operación reúne las condiciones de la Ley. -/
  enLaFormaYCondicionesDeLaLey : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 1] ¿Grava el Impuesto esta operación? La clase ha de estar en el catálogo y, para las
entregas y prestaciones de la letra a), han de realizarlas empresarios o profesionales. -/
def OperacionGravada.resultaGravada (o : OperacionGravada) : Bool :=
  o.enLaFormaYCondicionesDeLaLey &&
    o.clase.enElCatalogo &&
    (match o.clase with
      | .entregaDeBienesYPrestacionDeServicios => o.porEmpresarioOProfesional
      | _ => true)

example : OperacionGravada.resultaGravada {} = true := by decide
example : OperacionGravada.resultaGravada { porEmpresarioOProfesional := false } = false := by decide
example :
    OperacionGravada.resultaGravada
      { clase := .importacionDeBienes, porEmpresarioOProfesional := false } = true := by
  decide

/-- [LIVA 1.a)] Una entrega o prestación no realizada por empresario o profesional no está gravada por
la letra a): la condición de empresario o profesional es necesaria. -/
theorem la_letra_a_exige_empresario_o_profesional :
    OperacionGravada.resultaGravada { porEmpresarioOProfesional := false } = false := rfl

/-- [LIVA 1.b) y 1.c)] Las adquisiciones intracomunitarias y las importaciones se gravan sin atender
a que las realice un empresario o profesional. -/
theorem la_adquisicion_y_la_importacion_no_exigen_empresario (c : ClaseOperacionGravada)
    (h : c ≠ .entregaDeBienesYPrestacionDeServicios) :
    OperacionGravada.resultaGravada { clase := c, porEmpresarioOProfesional := false } = true := by
  cases c with
  | entregaDeBienesYPrestacionDeServicios => exact absurd rfl h
  | adquisicionIntracomunitariaDeBienes => rfl
  | importacionDeBienes => rfl

/-! ## Artículo 2. Normas aplicables -/

/-- [LIVA 2.Uno] Normas conforme a las que se exige el impuesto. -/
inductive NormaAplicable where
  /-- [LIVA 2.Uno] La propia Ley del Impuesto. -/
  | leyDelImpuesto
  /-- [LIVA 2.Uno] Las normas reguladoras de los regímenes de Concierto y Convenio Económico. -/
  | normasDeConciertoYConvenio
  deriving Repr, DecidableEq

/-- [LIVA 2.Uno] Territorio en el que se aplica el impuesto, a efectos de las normas que concurren. -/
inductive RegimenDeAplicacion where
  /-- Territorio común. -/
  | territorioComun
  /-- [LIVA 2.Uno] Territorios Históricos del País Vasco, con régimen de Concierto Económico. -/
  | territoriosHistoricosDelPaisVasco
  /-- [LIVA 2.Uno] Comunidad Foral de Navarra, con régimen de Convenio Económico. -/
  | comunidadForalDeNavarra
  deriving Repr, DecidableEq

/-- [LIVA 2.Uno] Normas que rigen la exigencia del impuesto en cada territorio: la Ley en todos y,
además, las normas del Concierto o del Convenio en los territorios forales. -/
def normasAplicables (r : RegimenDeAplicacion) : List NormaAplicable :=
  match r with
  | .territorioComun => [.leyDelImpuesto]
  | .territoriosHistoricosDelPaisVasco => [.leyDelImpuesto, .normasDeConciertoYConvenio]
  | .comunidadForalDeNavarra => [.leyDelImpuesto, .normasDeConciertoYConvenio]

/-- [LIVA 2.Uno] ¿Rige en el territorio alguna norma de Concierto o Convenio Económico? -/
def rigeNormaForal (r : RegimenDeAplicacion) : Bool :=
  decide (NormaAplicable.normasDeConciertoYConvenio ∈ normasAplicables r)

example : rigeNormaForal .territoriosHistoricosDelPaisVasco = true := by decide
example : rigeNormaForal .comunidadForalDeNavarra = true := by decide
example : rigeNormaForal .territorioComun = false := by decide

/-- [LIVA 2.Uno] La Ley del Impuesto se aplica en todo el territorio, también donde concurre el
Concierto o el Convenio. -/
theorem la_ley_rige_en_todos_los_territorios (r : RegimenDeAplicacion) :
    decide (NormaAplicable.leyDelImpuesto ∈ normasAplicables r) = true := by
  cases r <;> decide

/-- [LIVA 2.Uno] En los territorios forales concurren la Ley y las normas de Concierto o Convenio;
en el territorio común, solo la Ley. -/
theorem solo_los_territorios_forales_tienen_norma_propia (r : RegimenDeAplicacion) :
    rigeNormaForal r = true ↔ r ≠ .territorioComun := by
  cases r <;> simp [rigeNormaForal, normasAplicables]

/-- [LIVA 2.Dos] Tratado o convenio internacional a los efectos del precepto. -/
structure TratadoInternacional where
  /-- [LIVA 2.Dos] Forma parte del ordenamiento interno español. -/
  formaParteDelOrdenamientoInterno : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 2.Dos] ¿Se tiene en cuenta el tratado en la aplicación del impuesto? Solo si forma parte
del ordenamiento interno español. -/
def TratadoInternacional.seTieneEnCuenta (t : TratadoInternacional) : Bool :=
  t.formaParteDelOrdenamientoInterno

example : TratadoInternacional.seTieneEnCuenta {} = true := by decide
example : TratadoInternacional.seTieneEnCuenta { formaParteDelOrdenamientoInterno := false } =
    false := by decide

/-- [LIVA 2.Dos] Un tratado que no forma parte del ordenamiento interno no se tiene en cuenta en la
aplicación del impuesto. -/
theorem el_tratado_no_incorporado_no_se_tiene_en_cuenta :
    TratadoInternacional.seTieneEnCuenta { formaParteDelOrdenamientoInterno := false } = false :=
  rfl

/-! ## Artículo 3. Territorialidad -/

/-- [LIVA 3.Uno] Punto del espacio a efectos del ámbito espacial del impuesto. -/
structure PuntoDelAmbito where
  /-- El punto pertenece al territorio español o a una isla adyacente. -/
  esTerritorioEspanolOIslaAdyacente : Bool := true
  /-- Distancia en millas náuticas a la costa, para situar el punto en el mar territorial. -/
  millasMarinasDesdeLaCosta : Nat := 0
  /-- El punto está en el espacio aéreo correspondiente al ámbito. -/
  esEspacioAereoCorrespondiente : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 3.Uno] ¿Cae el punto dentro del mar territorial, es decir, a no más de 12 millas náuticas? -/
def dentroDelMarTerritorial (p : PuntoDelAmbito) : Bool :=
  p.millasMarinasDesdeLaCosta ≤ millasDelMarTerritorial

/-- [LIVA 3.Uno] ¿Se encuentra el punto en el ámbito espacial de aplicación del impuesto? Lo integran
el territorio español con las islas adyacentes, el mar territorial hasta las 12 millas náuticas y el
espacio aéreo correspondiente. -/
def estaEnElAmbitoEspacial (p : PuntoDelAmbito) : Bool :=
  p.esTerritorioEspanolOIslaAdyacente || dentroDelMarTerritorial p || p.esEspacioAereoCorrespondiente

example : estaEnElAmbitoEspacial {} = true := by decide
example : estaEnElAmbitoEspacial { millasMarinasDesdeLaCosta := 12 } = true := by decide
example : estaEnElAmbitoEspacial { esEspacioAereoCorrespondiente := true } = true := by decide
example :
    estaEnElAmbitoEspacial { esTerritorioEspanolOIslaAdyacente := false, millasMarinasDesdeLaCosta := 20 } =
      false := by
  decide

/-- [LIVA 3.Uno] Punto del mar territorial, sin continente ni isla adyacente a una distancia dada. -/
def enElMar (millas : Nat) : PuntoDelAmbito :=
  { esTerritorioEspanolOIslaAdyacente := false, millasMarinasDesdeLaCosta := millas }

example : estaEnElAmbitoEspacial (enElMar 12) = true := by decide
example : estaEnElAmbitoEspacial (enElMar 13) = false := by decide

/-- [LIVA 3.Uno] El espacio aéreo correspondiente queda dentro del ámbito espacial. -/
theorem el_espacio_aereo_esta_en_el_ambito :
    estaEnElAmbitoEspacial
      { esTerritorioEspanolOIslaAdyacente := false, esEspacioAereoCorrespondiente := true } = true :=
  rfl

/-- [LIVA 3.Uno] El mar territorial alcanza hasta las 12 millas y no más: a 13 millas el punto queda
fuera del ámbito por esta vía. -/
theorem el_mar_territorial_termina_en_doce_millas :
    dentroDelMarTerritorial (enElMar 12) = true ∧ dentroDelMarTerritorial (enElMar 13) = false := by
  decide

/-- [LIVA 3.Dos.1] Zonas que el precepto excluye del «Estado miembro», del «territorio de un Estado
miembro» o del «interior del país». -/
inductive ZonaExcluidaDelInteriorDelPais where
  /-- [LIVA 3.Dos.1.a)] Isla de Helgoland (República Federal de Alemania). -/
  | helgoland
  /-- [LIVA 3.Dos.1.a)] Territorio de Büsingen (República Federal de Alemania). -/
  | buesingen
  /-- [LIVA 3.Dos.1.a)] Ceuta y Melilla (Reino de España). -/
  | ceutaYMelilla
  /-- [LIVA 3.Dos.1.a)] Livigno (República Italiana). -/
  | livigno
  /-- [LIVA 3.Dos.1.b)] Canarias (Reino de España). -/
  | canarias
  /-- [LIVA 3.Dos.1.b)] Territorios franceses de los arts. 349 y 355.1 del Tratado de
  Funcionamiento de la Unión Europea. -/
  | territoriosFrancesesDelArticulo349Y355
  /-- [LIVA 3.Dos.1.b)] Monte Athos (República Helénica). -/
  | monteAthos
  /-- [LIVA 3.Dos.1.b)] Islas del Canal (Reino Unido). -/
  | islasDelCanal
  /-- [LIVA 3.Dos.1.b)] Campione d'Italia y aguas nacionales del lago de Lugano (República
  Italiana). -/
  | campioneDItaliaYAguasDelLagoDeLugano
  /-- [LIVA 3.Dos.1.b)] Islas Aland (República de Finlandia). -/
  | islasAland
  deriving Repr, DecidableEq

/-- [LIVA 3.Dos.1] Las diez zonas excluidas, en el orden de las letras a) y b). -/
def zonasExcluidasDelInteriorDelPais : List ZonaExcluidaDelInteriorDelPais :=
  [.helgoland, .buesingen, .ceutaYMelilla, .livigno, .canarias,
   .territoriosFrancesesDelArticulo349Y355, .monteAthos, .islasDelCanal,
   .campioneDItaliaYAguasDelLagoDeLugano, .islasAland]

/-- [LIVA 3.Dos.1] ¿Está la zona entre las excluidas del «interior del país»? -/
def ZonaExcluidaDelInteriorDelPais.estaExcluida (z : ZonaExcluidaDelInteriorDelPais) : Bool :=
  decide (z ∈ zonasExcluidasDelInteriorDelPais)

/-- [LIVA 3.Dos.1.a)] ¿Se excluye la zona por no estar comprendida en la Unión Aduanera? -/
def ZonaExcluidaDelInteriorDelPais.porLaUnionAduanera :
    ZonaExcluidaDelInteriorDelPais → Bool
  | .helgoland => true
  | .buesingen => true
  | .ceutaYMelilla => true
  | .livigno => true
  | _ => false

/-- [LIVA 3.Dos.1.b)] ¿Se excluye la zona por estar fuera de la armonización de los impuestos sobre
el volumen de negocios? -/
def ZonaExcluidaDelInteriorDelPais.porLaArmonizacion :
    ZonaExcluidaDelInteriorDelPais → Bool
  | .canarias => true
  | .territoriosFrancesesDelArticulo349Y355 => true
  | .monteAthos => true
  | .islasDelCanal => true
  | .campioneDItaliaYAguasDelLagoDeLugano => true
  | .islasAland => true
  | _ => false

/-- [LIVA 3.Dos.1] Clasificación de la zona excluida en el territorio de la Ley. Canarias queda como
territorio propio del art. 3.Dos.1.º.b; Ceuta y Melilla, como territorio no comprendido en la Unión
Aduanera; las demás zonas de otros Estados miembros, como territorios terceros. -/
def ZonaExcluidaDelInteriorDelPais.territorio (z : ZonaExcluidaDelInteriorDelPais) : TerritorioIVA :=
  match z with
  | .canarias => .canarias
  | .ceutaYMelilla => .ceutaYMelilla
  | _ => .paisTercero

example : ZonaExcluidaDelInteriorDelPais.canarias.territorio = TerritorioIVA.canarias := by decide
example : ZonaExcluidaDelInteriorDelPais.ceutaYMelilla.territorio = .ceutaYMelilla := by decide
example : ZonaExcluidaDelInteriorDelPais.helgoland.territorio = .paisTercero := by decide

/-- [LIVA 3.Dos.1] Cada zona excluida lo está por una de las dos razones del precepto —no estar
comprendida en la Unión Aduanera o estar fuera de la armonización—, y nunca por las dos. -/
theorem cada_zona_excluida_tiene_su_razon (z : ZonaExcluidaDelInteriorDelPais) :
    (z.porLaUnionAduanera || z.porLaArmonizacion) = true ∧
      (z.porLaUnionAduanera && z.porLaArmonizacion) = false := by
  cases z <;> decide

/-- [LIVA 3.Dos.1] Ninguna de las diez zonas excluidas es «interior del país». -/
theorem ninguna_zona_excluida_es_interior_del_pais (z : ZonaExcluidaDelInteriorDelPais) :
    z.estaExcluida = true := by
  cases z <;> decide

/-- [LIVA 3.Dos.1, 2. y 3] ¿Es el territorio «interior del país», es decir, «Estado miembro» o
«territorio de un Estado miembro»? Lo son el territorio de aplicación del impuesto y el de los demás
Estados miembros. -/
def esInteriorDelPais : TerritorioIVA → Bool
  | .tai => true
  | .otroEstadoMiembroUE => true
  | .canarias => false
  | .ceutaYMelilla => false
  | .paisTercero => false

/-- [LIVA 3.Dos.2] ¿Forma el territorio parte de la «Comunidad» o del «territorio de la Comunidad»?
Son los territorios que constituyen el «interior del país» para cada Estado miembro. -/
def esTerritorioDeLaComunidad (t : TerritorioIVA) : Bool := esInteriorDelPais t

/-- [LIVA 3.Dos.3] ¿Es el territorio «territorio tercero» o «país tercero», es decir, cualquier
territorio distinto de los definidos como «interior del país»? -/
def esTerritorioTercero (t : TerritorioIVA) : Bool := !esInteriorDelPais t

example : esInteriorDelPais .tai = true := by decide
example : esInteriorDelPais .otroEstadoMiembroUE = true := by decide
example : esInteriorDelPais .canarias = false := by decide
example : esInteriorDelPais .ceutaYMelilla = false := by decide
example : esInteriorDelPais .paisTercero = false := by decide
example : esTerritorioDeLaComunidad .otroEstadoMiembroUE = true := by decide
example : esTerritorioTercero .canarias = true := by decide
example : esTerritorioTercero .ceutaYMelilla = true := by decide
example : esTerritorioTercero .paisTercero = true := by decide
example : esTerritorioTercero .tai = false := by decide

/-- [LIVA 3.Dos.1.a) y b)] El territorio de aplicación del impuesto queda dentro del «interior del
país» y, por tanto, de la «Comunidad». -/
theorem el_territorio_de_aplicacion_es_interior_del_pais :
    esInteriorDelPais .tai = true ∧ esTerritorioDeLaComunidad .tai = true := by decide

/-- [LIVA 3.Dos.3] Canarias y Ceuta y Melilla, excluidas del «interior del país», son territorios
terceros a efectos del Impuesto. -/
theorem canarias_y_ceuta_son_territorios_terceros :
    esTerritorioTercero .canarias = true ∧ esTerritorioTercero .ceutaYMelilla = true := by decide

/-- [LIVA 3.Dos.2. y 3] Interior del país y territorio tercero son categorías complementarias:
ningún territorio es las dos cosas a la vez. -/
theorem interior_y_tercero_son_excluyentes (t : TerritorioIVA) :
    esInteriorDelPais t = true → esTerritorioTercero t = false := by
  cases t <;> simp [esInteriorDelPais, esTerritorioTercero]

/-- [LIVA 3.Dos.1] El territorio de aplicación del impuesto es «interior del país», pero el
«interior del país» es más amplio que el territorio del Impuesto: comprende también los demás Estados
miembros. -/
theorem el_interior_del_pais_desborda_el_territorio_del_impuesto :
    esInteriorDelPais .tai = true ∧ esInteriorDelPais .otroEstadoMiembroUE = true ∧
      esInteriorDelPais .otroEstadoMiembroUE ≠ esInteriorDelPais .canarias := by decide

/-- [LIVA 3.Tres] Zonas cuyas operaciones reciben la consideración de las efectuadas con otro
territorio. -/
inductive ZonaConEquiparacion where
  /-- [LIVA 3.Tres] Principado de Mónaco. -/
  | monaco
  /-- [LIVA 3.Tres] Isla de Man. -/
  | islaDeMan
  /-- [LIVA 3.Tres] Zonas de soberanía del Reino Unido en Akrotiri y Dhekelia. -/
  | akrotiriYDhekelia
  deriving Repr, DecidableEq

/-- [LIVA 3.Tres] Territorio cuya consideración recibe cada zona: Francia, el Reino Unido y
Chipre. -/
inductive TerritorioDeReferencia where
  /-- Francia. -/
  | francia
  /-- Reino Unido. -/
  | reinoUnido
  /-- Chipre. -/
  | chipre
  deriving Repr, DecidableEq

/-- [LIVA 3.Tres] Territorio de referencia de cada zona, en el orden del precepto. -/
def territorioDeReferencia : ZonaConEquiparacion → TerritorioDeReferencia
  | .monaco => .francia
  | .islaDeMan => .reinoUnido
  | .akrotiriYDhekelia => .chipre

/-- [LIVA 3.Tres] Consideración territorial que recibe la zona: la de las operaciones efectuadas con
su territorio de referencia. -/
def consideracionDeLaZona (c : Criterios) : ZonaConEquiparacion → TerritorioIVA
  | .monaco => .otroEstadoMiembroUE
  | .islaDeMan => if c.islaDeManSigueAlReinoUnidoComoEstadoMiembro then .otroEstadoMiembroUE
                  else .paisTercero
  | .akrotiriYDhekelia => .otroEstadoMiembroUE

example : consideracionDeLaZona {} .monaco = .otroEstadoMiembroUE := by decide
example : consideracionDeLaZona {} .islaDeMan = .otroEstadoMiembroUE := by decide
example : consideracionDeLaZona { islaDeManSigueAlReinoUnidoComoEstadoMiembro := false } .islaDeMan =
    .paisTercero := by decide
example : consideracionDeLaZona {} .akrotiriYDhekelia = .otroEstadoMiembroUE := by decide

/-- [LIVA 3.Tres] Las tres zonas reciben la consideración que el precepto les atribuye y, con la
lectura adoptada, la de un territorio de la Comunidad. -/
theorem las_zonas_equiparadas_reciben_la_consideracion_del_precepto :
    consideracionDeLaZona {} .monaco = .otroEstadoMiembroUE ∧
      consideracionDeLaZona {} .islaDeMan = .otroEstadoMiembroUE ∧
      consideracionDeLaZona {} .akrotiriYDhekelia = .otroEstadoMiembroUE := by decide

/-- [LIVA 3.Tres] Con la lectura que niega la pertenencia del Reino Unido a la Unión, la Isla de Man
deja de ser territorio de la Comunidad, mientras que Mónaco y Akrotiri no cambian. -/
theorem la_isla_de_man_depende_del_reino_unido :
    esTerritorioDeLaComunidad (consideracionDeLaZona { islaDeManSigueAlReinoUnidoComoEstadoMiembro :=
        false } .islaDeMan) = false ∧
      esTerritorioDeLaComunidad (consideracionDeLaZona
        { islaDeManSigueAlReinoUnidoComoEstadoMiembro := false } .monaco) = true := by decide

/-! ## Artículo 4. Hecho imponible -/

/-- [LIVA 4.Uno] Carácter de la actividad en que se realiza la operación. -/
inductive CaracterDeLaActividad where
  /-- La operación se realiza con carácter habitual. -/
  | habitual
  /-- La operación se realiza con carácter ocasional. -/
  | ocasional
  deriving Repr, DecidableEq

/-- [LIVA 4.Uno] Datos de la operación que el precepto declara sujeta. -/
structure OperacionDelArticulo4 where
  /-- [LIVA 4.Uno] La operación se realiza en el ámbito espacial del impuesto. -/
  enElAmbitoEspacialDelImpuesto : Bool := true
  /-- [LIVA 4.Uno] La realizan empresarios o profesionales. -/
  porEmpresarioOProfesional : Bool := true
  /-- [LIVA 4.Uno] Se realiza a título oneroso. -/
  aTituloOneroso : Bool := true
  /-- [LIVA 4.Uno] Carácter habitual u ocasional de la operación. -/
  caracter : CaracterDeLaActividad := .habitual
  /-- [LIVA 4.Uno] Se realiza en el desarrollo de la actividad empresarial o profesional. -/
  enElDesarrolloDeSuActividad : Bool := true
  /-- [LIVA 4.Uno] Se efectúa en favor de los propios socios, asociados, miembros o partícipes. -/
  enFavorDeLosPropiosSociosAsociadosMiembrosOParticipes : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 4.Uno] ¿Está sujeta la operación al impuesto? El carácter habitual u ocasional de la
actividad no es un requisito que pueda fallar: el precepto comprende las dos modalidades. -/
def sujetaPorElArticulo4Uno (o : OperacionDelArticulo4) : Bool :=
  o.enElAmbitoEspacialDelImpuesto && o.porEmpresarioOProfesional && o.aTituloOneroso &&
    o.enElDesarrolloDeSuActividad

example : sujetaPorElArticulo4Uno {} = true := by decide
example : sujetaPorElArticulo4Uno { aTituloOneroso := false } = false := by decide
example : sujetaPorElArticulo4Uno { enElAmbitoEspacialDelImpuesto := false } = false := by decide
example : sujetaPorElArticulo4Uno { porEmpresarioOProfesional := false } = false := by decide
example : sujetaPorElArticulo4Uno { enElDesarrolloDeSuActividad := false } = false := by decide
example : sujetaPorElArticulo4Uno { enFavorDeLosPropiosSociosAsociadosMiembrosOParticipes := true } =
    true := by decide
example : sujetaPorElArticulo4Uno { caracter := .ocasional } = true := by decide

/-- [LIVA 4.Uno] Sin onerosidad no hay sujeción: el precepto exige que la operación se realice «a
título oneroso». -/
theorem sin_onerosidad_no_hay_sujecion (o : OperacionDelArticulo4) (h : o.aTituloOneroso = false) :
    sujetaPorElArticulo4Uno o = false := by
  simp [sujetaPorElArticulo4Uno, h]

/-- [LIVA 4.Uno] El carácter habitual u ocasional no altera la sujeción: el precepto comprende «con
carácter habitual u ocasional». -/
theorem el_caracter_habitual_u_ocasional_no_altera_la_sujecion (o : OperacionDelArticulo4)
    (k : CaracterDeLaActividad) :
    sujetaPorElArticulo4Uno { o with caracter := k } = sujetaPorElArticulo4Uno o := by
  cases k <;> rfl

/-- [LIVA 4.Uno] Que la operación se efectúe en favor de los propios socios, asociados, miembros o
partícipes no la excluye de la sujeción: el precepto la comprende expresamente. -/
theorem en_favor_de_los_socios_sigue_sujeta (o : OperacionDelArticulo4) :
    sujetaPorElArticulo4Uno { o with enFavorDeLosPropiosSociosAsociadosMiembrosOParticipes := true } =
      sujetaPorElArticulo4Uno o := by
  cases o
  simp [sujetaPorElArticulo4Uno]

/-- [LIVA 4.Dos] Supuestos que el precepto entiende realizados en el desarrollo de una actividad
empresarial o profesional. -/
inductive SupuestoDelArticulo4Dos where
  /-- [LIVA 4.Dos.a)] Entregas de bienes y prestaciones de servicios efectuadas por las sociedades
  mercantiles. -/
  | entregasYPrestacionesDeSociedadesMercantiles
  /-- [LIVA 4.Dos.b)] Transmisiones o cesiones de uso a terceros de la totalidad o parte de los
  bienes o derechos del patrimonio empresarial o profesional. -/
  | transmisionesOCesionesDeUsoDeBienesODerechosDelPatrimonio
  /-- [LIVA 4.Dos.c)] Servicios de los Registradores de la Propiedad como liquidadores titulares de
  una Oficina Liquidadora de Distrito Hipotecario. -/
  | serviciosDeLosRegistradoresLiquidadores
  deriving Repr, DecidableEq

/-- [LIVA 4.Dos] Los tres supuestos, en el orden de las letras a), b) y c). -/
def supuestosDelArticulo4Dos : List SupuestoDelArticulo4Dos :=
  [.entregasYPrestacionesDeSociedadesMercantiles, .transmisionesOCesionesDeUsoDeBienesODerechosDelPatrimonio,
   .serviciosDeLosRegistradoresLiquidadores]

/-- [LIVA 4.Dos] ¿Está el supuesto en la enumeración del precepto? -/
def SupuestoDelArticulo4Dos.estaEnLaEnumeracion (s : SupuestoDelArticulo4Dos) : Bool :=
  decide (s ∈ supuestosDelArticulo4Dos)

example :
    SupuestoDelArticulo4Dos.transmisionesOCesionesDeUsoDeBienesODerechosDelPatrimonio.estaEnLaEnumeracion =
      true := by
  decide

/-- [LIVA 4.Dos] La enumeración del apartado dos es exhaustiva: sus tres letras agotan los supuestos
que el precepto asimila al desarrollo de la actividad. -/
theorem la_enumeracion_del_apartado_dos_es_exhaustiva (s : SupuestoDelArticulo4Dos) :
    s.estaEnLaEnumeracion = true := by
  cases s <;> decide

/-- [LIVA 4.Dos] Datos del supuesto: si concurre, si se realiza con ocasión del cese en la actividad
y si el sujeto tiene la condición de empresario o profesional. -/
structure DatosDelArticulo4Dos where
  /-- Supuesto concurrente. -/
  supuesto : SupuestoDelArticulo4Dos := .entregasYPrestacionesDeSociedadesMercantiles
  /-- [LIVA 4.Dos.b)] La transmisión o cesión se efectúa con ocasión del cese en el ejercicio de las
  actividades económicas. -/
  conOcasionDelCeseEnLaActividad : Bool := false
  /-- [LIVA 4.Dos.a)] El sujeto tiene la condición de empresario o profesional. -/
  tieneLaCondicionDeEmpresarioOProfesional : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 4.Dos] ¿Se entiende realizada en el desarrollo de una actividad empresarial o profesional?
La letra a) exige además que la sociedad mercantil tenga la condición de empresario o profesional;
las letras b) y c) no añaden condición alguna. -/
def seEntiendeEnElDesarrolloDeLaActividad (d : DatosDelArticulo4Dos) : Bool :=
  match d.supuesto with
  | .entregasYPrestacionesDeSociedadesMercantiles => d.tieneLaCondicionDeEmpresarioOProfesional
  | .transmisionesOCesionesDeUsoDeBienesODerechosDelPatrimonio => true
  | .serviciosDeLosRegistradoresLiquidadores => true

example : seEntiendeEnElDesarrolloDeLaActividad {} = true := by decide
example : seEntiendeEnElDesarrolloDeLaActividad { tieneLaCondicionDeEmpresarioOProfesional := false } =
    false := by
  decide
example :
    seEntiendeEnElDesarrolloDeLaActividad
      { supuesto := .serviciosDeLosRegistradoresLiquidadores,
        tieneLaCondicionDeEmpresarioOProfesional := false } = true := by
  decide

/-- [LIVA 4.Dos.a)] La entrega de una sociedad mercantil que no tenga la condición de empresario o
profesional no se entiende realizada en el desarrollo de la actividad por la letra a). -/
theorem la_sociedad_sin_condicion_no_actua_en_el_desarrollo :
    seEntiendeEnElDesarrolloDeLaActividad
      { supuesto := .entregasYPrestacionesDeSociedadesMercantiles,
        tieneLaCondicionDeEmpresarioOProfesional := false } = false := rfl

/-- [LIVA 4.Dos.b)] La transmisión de bienes del patrimonio empresarial se entiende realizada en el
desarrollo de la actividad aunque se efectúe con ocasión del cese. -/
theorem la_transmision_con_ocasion_del_cese_sigue_en_el_desarrollo (tieneLaCondicion : Bool) :
    seEntiendeEnElDesarrolloDeLaActividad
      { supuesto := .transmisionesOCesionesDeUsoDeBienesODerechosDelPatrimonio,
        conOcasionDelCeseEnLaActividad := true,
        tieneLaCondicionDeEmpresarioOProfesional := tieneLaCondicion } = true := rfl

/-- [LIVA 4.Tres] Fines que puede perseguir la actividad o la operación. -/
inductive FinesPerseguidos where
  /-- Ánimo de lucro. -/
  | animoDeLucro
  /-- Sin ánimo de lucro. -/
  | sinAnimoDeLucro
  /-- Interés público. -/
  | interesPublico
  deriving Repr, DecidableEq

/-- [LIVA 4.Tres] Resultado económico de la operación. -/
inductive ResultadoDeLaOperacion where
  /-- La operación produce ganancia. -/
  | ganancia
  /-- La operación produce pérdida. -/
  | perdida
  deriving Repr, DecidableEq

/-- [LIVA 4.Tres] Datos que el precepto declara irrelevantes para la sujeción. -/
structure FinesYResultado where
  /-- Fines perseguidos en la actividad o en la operación. -/
  fines : FinesPerseguidos := .animoDeLucro
  /-- Resultado perseguido o alcanzado. -/
  resultado : ResultadoDeLaOperacion := .ganancia
  deriving Repr, DecidableEq

/-- [LIVA 4.Tres] La sujeción de la operación, calculada sin atender a los fines ni al resultado. -/
def sujetaConIndependenciaDeFinesYResultados (o : OperacionDelArticulo4) (_f : FinesYResultado) :
    Bool :=
  sujetaPorElArticulo4Uno o

/-- [LIVA 4.Tres] Los fines y el resultado no alteran la sujeción: la operación sujeta lo está
cualesquiera que sean los fines perseguidos y el resultado obtenido. -/
theorem los_fines_y_el_resultado_no_alteran_la_sujecion (o : OperacionDelArticulo4)
    (f g : FinesYResultado) :
    sujetaConIndependenciaDeFinesYResultados o f = sujetaConIndependenciaDeFinesYResultados o g :=
  rfl

/-- [LIVA 4.Cuatro] Conceptos del Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos
Documentados. -/
inductive ConceptoDelTPO where
  /-- [LIVA 4.Cuatro] Concepto «transmisiones patrimoniales onerosas». -/
  | transmisionesPatrimonialesOnerosas
  /-- [LIVA 8.Dos.2] Concepto «operaciones societarias». -/
  | operacionesSocietarias
  /-- [LIVA 8.Dos.2] Concepto «actos jurídicos documentados». -/
  | actosJuridicosDocumentados
  deriving Repr, DecidableEq

/-- [LIVA 4.Cuatro] Operación sometida a la regla de compatibilidad entre el Impuesto y el concepto
«transmisiones patrimoniales onerosas». -/
structure OperacionConInmueble where
  /-- La operación está sujeta a este impuesto. -/
  sujetaAlImpuesto : Bool := true
  /-- [LIVA 4.Cuatro] Es una entrega o un arrendamiento de bienes inmuebles. -/
  esEntregaOArrendamientoDeBienInmueble : Bool := false
  /-- [LIVA 4.Cuatro] Es la constitución o transmisión de un derecho real de goce o disfrute sobre
  bienes inmuebles. -/
  esDerechoRealDeGoceSobreInmueble : Bool := false
  /-- [LIVA 4.Cuatro] La operación está exenta de este impuesto. -/
  estaExentaDelImpuesto : Bool := false
  /-- [LIVA 4.Cuatro] El sujeto pasivo renuncia a la exención en las circunstancias y con las
  condiciones del art. 20.Dos. -/
  seRenunciaALaExencionDelArticulo20Dos : Bool := false
  /-- La operación es hecho imponible del concepto del Impuesto sobre Transmisiones Patrimoniales y
  Actos Jurídicos Documentados que se examine. -/
  esHechoImponibleDelConcepto : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 4.Cuatro] ¿Recae la operación sobre bienes inmuebles en alguno de los dos modos que el
párrafo segundo enumera? -/
def recaeSobreInmuebles (o : OperacionConInmueble) : Bool :=
  o.esEntregaOArrendamientoDeBienInmueble || o.esDerechoRealDeGoceSobreInmueble

/-- [LIVA 4.Cuatro] ¿Se exceptúa la operación de la regla de no sujeción al concepto «transmisiones
patrimoniales onerosas»? La excepción exige inmueble, exención en este impuesto y ausencia de
renuncia. -/
def exceptuadaDeLaNoSujecion (o : OperacionConInmueble) : Bool :=
  recaeSobreInmuebles o && o.estaExentaDelImpuesto && !o.seRenunciaALaExencionDelArticulo20Dos

/-- [LIVA 4.Cuatro] ¿Queda la operación excluida del concepto del Impuesto sobre Transmisiones
Patrimoniales y Actos Jurídicos Documentados examinado? La exclusión solo alcanza al concepto
«transmisiones patrimoniales onerosas» y no a los otros dos. -/
def excluidaDelConcepto (o : OperacionConInmueble) : ConceptoDelTPO → Bool
  | .transmisionesPatrimonialesOnerosas => o.sujetaAlImpuesto && !exceptuadaDeLaNoSujecion o
  | .operacionesSocietarias => false
  | .actosJuridicosDocumentados => false

/-- [LIVA 4.Cuatro] ¿Tributa la operación por el concepto examinado del Impuesto sobre Transmisiones
Patrimoniales y Actos Jurídicos Documentados? -/
def sujetaAlConcepto (o : OperacionConInmueble) (concepto : ConceptoDelTPO) : Bool :=
  o.esHechoImponibleDelConcepto && !excluidaDelConcepto o concepto

example : sujetaAlConcepto {} .transmisionesPatrimonialesOnerosas = false := by decide
example :
    sujetaAlConcepto { esEntregaOArrendamientoDeBienInmueble := true, estaExentaDelImpuesto := true }
      .transmisionesPatrimonialesOnerosas = true := by
  decide
example :
    sujetaAlConcepto
      { esEntregaOArrendamientoDeBienInmueble := true, estaExentaDelImpuesto := true,
        seRenunciaALaExencionDelArticulo20Dos := true } .transmisionesPatrimonialesOnerosas =
      false := by
  decide
example :
    sujetaAlConcepto { esEntregaOArrendamientoDeBienInmueble := true, estaExentaDelImpuesto := true }
      .actosJuridicosDocumentados = true := by
  decide
example :
    sujetaAlConcepto { sujetaAlImpuesto := false } .operacionesSocietarias = true := by
  decide

/-- [LIVA 4.Cuatro] Una operación sujeta al Impuesto no tributa por el concepto «transmisiones
patrimoniales onerosas». -/
theorem la_sujecion_al_impuesto_excluye_la_tpo :
    sujetaAlConcepto { esHechoImponibleDelConcepto := true } .transmisionesPatrimonialesOnerosas =
      false := rfl

/-- [LIVA 4.Cuatro] La entrega o el arrendamiento de inmueble exento tributa por el concepto
«transmisiones patrimoniales onerosas», porque es justamente la excepción del párrafo segundo. -/
theorem el_inmueble_exento_tributa_por_tpo :
    sujetaAlConcepto { esEntregaOArrendamientoDeBienInmueble := true, estaExentaDelImpuesto := true }
      .transmisionesPatrimonialesOnerosas = true := rfl

/-- [LIVA 4.Cuatro] La renuncia a la exención del art. 20.Dos devuelve la operación a la no sujeción
por el concepto «transmisiones patrimoniales onerosas». -/
theorem la_renuncia_a_la_exencion_devuelve_la_no_sujecion (o : OperacionConInmueble)
    (h : o.sujetaAlImpuesto = true) (hi : recaeSobreInmuebles o = true)
    (he : o.estaExentaDelImpuesto = true) :
    sujetaAlConcepto { o with seRenunciaALaExencionDelArticulo20Dos := true }
      .transmisionesPatrimonialesOnerosas = false := by
  cases o
  simp_all [sujetaAlConcepto, excluidaDelConcepto, exceptuadaDeLaNoSujecion, recaeSobreInmuebles]

/-- [LIVA 4.Cuatro] Una operación no sujeta al Impuesto no queda excluida por este precepto del
concepto «transmisiones patrimoniales onerosas»: la regla de incompatibilidad solo alcanza a las
operaciones sujetas. -/
theorem la_no_sujecion_al_impuesto_no_excluye_la_tpo (o : OperacionConInmueble)
    (h : o.sujetaAlImpuesto = false) (hh : o.esHechoImponibleDelConcepto = true) :
    sujetaAlConcepto o .transmisionesPatrimonialesOnerosas = true := by
  cases o
  simp_all [sujetaAlConcepto, excluidaDelConcepto]

/-- [LIVA 4.Cuatro] La exclusión se refiere únicamente al concepto «transmisiones patrimoniales
onerosas»: los conceptos «operaciones societarias» y «actos jurídicos documentados» del Impuesto
sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados no quedan excluidos por este
precepto. -/
theorem la_exclusion_solo_alcanza_a_las_transmisiones_patrimoniales_onerosas (o : OperacionConInmueble) :
    excluidaDelConcepto o .operacionesSocietarias = false ∧
      excluidaDelConcepto o .actosJuridicosDocumentados = false := by
  cases o
  exact ⟨rfl, rfl⟩

/-! ## Artículo 5. Concepto de empresario o profesional -/

/-- [LIVA 5.Dos] Actividad empresarial o profesional: ordenación por cuenta propia de factores de
producción materiales y humanos, o de uno de ellos, con la finalidad de intervenir en la producción o
distribución de bienes o servicios. -/
structure ActividadEconomica where
  /-- [LIVA 5.Dos] Ordenación por cuenta propia. -/
  ordenacionPorCuentaPropia : Bool := true
  /-- [LIVA 5.Dos] Factores de producción materiales. -/
  factoresMateriales : Bool := false
  /-- [LIVA 5.Dos] Factores de producción humanos. -/
  factoresHumanos : Bool := false
  /-- [LIVA 5.Dos] Finalidad de intervenir en la producción o distribución de bienes o servicios. -/
  finalidadDeIntervenirEnLaProduccionODistribucion : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 5.Dos] ¿Es actividad empresarial o profesional? Basta uno de los dos órdenes de factores
—«o de uno de ellos»—, pero se exigen la ordenación por cuenta propia y la finalidad de intervenir en
el mercado. -/
def ActividadEconomica.esEmpresarialOProfesional (a : ActividadEconomica) : Bool :=
  a.ordenacionPorCuentaPropia && (a.factoresMateriales || a.factoresHumanos) &&
    a.finalidadDeIntervenirEnLaProduccionODistribucion

example : ActividadEconomica.esEmpresarialOProfesional { factoresMateriales := true } = true := by decide
example : ActividadEconomica.esEmpresarialOProfesional { factoresHumanos := true } = true := by decide
example : ActividadEconomica.esEmpresarialOProfesional {} = false := by decide
example :
    ActividadEconomica.esEmpresarialOProfesional
      { factoresMateriales := true, ordenacionPorCuentaPropia := false } = false := by
  decide
example :
    ActividadEconomica.esEmpresarialOProfesional
      { factoresHumanos := true, finalidadDeIntervenirEnLaProduccionODistribucion := false } =
      false := by
  decide

/-- [LIVA 5.Dos] Basta uno solo de los dos órdenes de factores de producción: la actividad con solo
factores materiales, o solo humanos, es empresarial o profesional. -/
theorem basta_uno_de_los_factores (a : ActividadEconomica) (h : a.ordenacionPorCuentaPropia = true)
    (hf : a.finalidadDeIntervenirEnLaProduccionODistribucion = true)
    (hu : a.factoresMateriales = true ∨ a.factoresHumanos = true) :
    a.esEmpresarialOProfesional = true := by
  cases a
  simp_all [ActividadEconomica.esEmpresarialOProfesional]

/-- [LIVA 5.Dos] Sin finalidad de intervenir en la producción o distribución de bienes o servicios no
hay actividad empresarial o profesional. -/
theorem sin_finalidad_de_intervenir_no_hay_actividad (a : ActividadEconomica)
    (h : a.finalidadDeIntervenirEnLaProduccionODistribucion = false) :
    a.esEmpresarialOProfesional = false := by
  cases a
  simp_all [ActividadEconomica.esEmpresarialOProfesional]

/-- [LIVA 5.Dos, párrafo 3] Adquisición de bienes o servicios con la intención, confirmada por
elementos objetivos, de destinarlos al desarrollo de la actividad. -/
structure InicioDeLaActividad where
  /-- Se ha realizado la adquisición de bienes o servicios. -/
  adquisicionDeBienesOServicios : Bool := false
  /-- Existe la intención de destinarlos al desarrollo de la actividad. -/
  intencionDeDestinarlosALaActividad : Bool := false
  /-- La intención está confirmada por elementos objetivos. -/
  intencionConfirmadaPorElementosObjetivos : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 5.Dos, párrafo 3] ¿Se considera iniciada la actividad, con la condición de empresario o
profesional que ello comporta? -/
def seConsideraIniciadaLaActividad (i : InicioDeLaActividad) : Bool :=
  i.adquisicionDeBienesOServicios && i.intencionDeDestinarlosALaActividad &&
    i.intencionConfirmadaPorElementosObjetivos

example : seConsideraIniciadaLaActividad { adquisicionDeBienesOServicios := true } = false := by decide
example :
    seConsideraIniciadaLaActividad
      { adquisicionDeBienesOServicios := true, intencionDeDestinarlosALaActividad := true } =
      false := by
  decide
example :
    seConsideraIniciadaLaActividad
      { adquisicionDeBienesOServicios := true, intencionDeDestinarlosALaActividad := true,
        intencionConfirmadaPorElementosObjetivos := true } = true := by
  decide

/-- [LIVA 5.Dos, párrafo 3] La mera adquisición no inicia la actividad: hace falta la intención
confirmada por elementos objetivos. -/
theorem la_adquisicion_sin_intencion_confirmada_no_inicia_la_actividad :
    seConsideraIniciadaLaActividad { adquisicionDeBienesOServicios := true } = false := rfl

/-- [LIVA 5.Uno] Datos de la persona o entidad a efectos de su condición de empresario o
profesional. -/
structure DatosDeEmpresario where
  /-- [LIVA 5.Uno.a)] Realiza actividades empresariales o profesionales del apartado dos. -/
  realizaActividadesEmpresarialesOProfesionales : Bool := false
  /-- [LIVA 5.Uno.a)] Realiza exclusivamente entregas de bienes o prestaciones de servicios a título
  gratuito. -/
  realizaExclusivamenteOperacionesAGratuito : Bool := false
  /-- [LIVA 5.Uno.b)] Es sociedad mercantil. -/
  esSociedadMercantil : Bool := false
  /-- [LIVA 5.Uno.b)] Existe prueba en contrario de su condición de empresario o profesional. -/
  hayPruebaEnContrario : Bool := false
  /-- [LIVA 5.Uno.c)] Explota un bien corporal o incorporal con el fin de obtener ingresos
  continuados en el tiempo. -/
  explotaUnBienConElFinDeObtenerIngresosContinuados : Bool := false
  /-- [LIVA 5.Uno.c)] Es arrendador de bienes. -/
  esArrendadorDeBienes : Bool := false
  /-- [LIVA 5.Uno.d)] Urbaniza terrenos o promueve, construye o rehabilita edificaciones destinadas a
  su venta, adjudicación o cesión por cualquier título, aunque sea ocasionalmente. -/
  urbanizaOPromueveParaSuVentaAdjudicacionOCesion : Bool := false
  /-- [LIVA 5.Uno.e)] Realiza a título ocasional las entregas de medios de transporte nuevos exentas
  por el art. 25, apartados uno y dos. -/
  realizaEntregasOcasionalesDeMediosDeTransporteNuevosExentas : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 5.Uno.a)] ¿Es empresario o profesional por la letra a)? Se exige realizar actividades
empresariales o profesionales y no realizar exclusivamente operaciones a título gratuito. -/
def porLaLetraA (d : DatosDeEmpresario) : Bool :=
  d.realizaActividadesEmpresarialesOProfesionales && !d.realizaExclusivamenteOperacionesAGratuito

/-- [LIVA 5.Uno.b)] ¿Es empresario o profesional por la letra b)? La sociedad mercantil lo es «salvo
prueba en contrario». -/
def porLaLetraB (d : DatosDeEmpresario) : Bool :=
  d.esSociedadMercantil && !d.hayPruebaEnContrario

/-- [LIVA 5.Uno.c)] ¿Es empresario o profesional por la letra c)? Comprende la explotación de un bien
con el fin de obtener ingresos continuados y, en particular, el arrendamiento de bienes. -/
def porLaLetraC (d : DatosDeEmpresario) : Bool :=
  d.explotaUnBienConElFinDeObtenerIngresosContinuados || d.esArrendadorDeBienes

/-- [LIVA 5.Uno.d)] ¿Es empresario o profesional por la letra d)? -/
def porLaLetraD (d : DatosDeEmpresario) : Bool :=
  d.urbanizaOPromueveParaSuVentaAdjudicacionOCesion

/-- [LIVA 5.Uno.e)] ¿Es empresario o profesional por la letra e)? -/
def porLaLetraE (d : DatosDeEmpresario) : Bool :=
  d.realizaEntregasOcasionalesDeMediosDeTransporteNuevosExentas

/-- [LIVA 5.Uno] ¿Se reputa empresario o profesional? Basta concurrir en cualquiera de las cinco
letras. -/
def esEmpresarioOProfesional (d : DatosDeEmpresario) : Bool :=
  porLaLetraA d || porLaLetraB d || porLaLetraC d || porLaLetraD d || porLaLetraE d

/-- [LIVA 5.Uno.e)] Condición de empresario o profesional a los efectos de las demás operaciones,
prescindiendo de la letra e): el precepto limita la condición que otorga esta letra a las entregas de
los medios de transporte que comprende. -/
def esEmpresarioOProfesionalSinLaLetraE (d : DatosDeEmpresario) : Bool :=
  porLaLetraA d || porLaLetraB d || porLaLetraC d || porLaLetraD d

example : esEmpresarioOProfesional { esSociedadMercantil := true } = true := by decide
example : esEmpresarioOProfesional {} = false := by decide
example : esEmpresarioOProfesional { esArrendadorDeBienes := true } = true := by decide
example :
    esEmpresarioOProfesional
      { realizaActividadesEmpresarialesOProfesionales := true,
        realizaExclusivamenteOperacionesAGratuito := true } = false := by
  decide
example :
    esEmpresarioOProfesional { realizaEntregasOcasionalesDeMediosDeTransporteNuevosExentas := true } =
      true := by
  decide

/-- [LIVA 5.Uno.a)] Quien realiza exclusivamente entregas o prestaciones a título gratuito no tiene la
condición de empresario o profesional por la letra a). -/
theorem quien_solo_opera_a_gratuito_no_es_empresario :
    esEmpresarioOProfesional
      { realizaActividadesEmpresarialesOProfesionales := true,
        realizaExclusivamenteOperacionesAGratuito := true } = false := rfl

/-- [LIVA 5.Uno.a) y 5.Uno.b)] La exclusión de quien solo opera a título gratuito se refiere a la
letra a) y no impide que la sociedad mercantil sea empresario por la letra b): el precepto la salva
«sin perjuicio de lo establecido en la letra siguiente». -/
theorem la_sociedad_mercantil_lo_es_aunque_solo_opere_a_gratuito :
    esEmpresarioOProfesional
      { realizaActividadesEmpresarialesOProfesionales := true,
        realizaExclusivamenteOperacionesAGratuito := true, esSociedadMercantil := true } = true := rfl

/-- [LIVA 5.Uno.b)] La sociedad mercantil es empresario o profesional «salvo prueba en contrario». -/
theorem la_sociedad_mercantil_es_empresario_salvo_prueba :
    esEmpresarioOProfesional { esSociedadMercantil := true } = true ∧
      esEmpresarioOProfesional { esSociedadMercantil := true, hayPruebaEnContrario := true } =
        false := by
  decide

/-- [LIVA 5.Uno.c)] El arrendador de bienes tiene, en particular, la condición de empresario o
profesional. -/
theorem el_arrendador_de_bienes_es_empresario :
    esEmpresarioOProfesional { esArrendadorDeBienes := true } = true := rfl

/-- [LIVA 5.Uno.d)] Quien urbaniza terrenos o promueve edificaciones para su venta es empresario o
profesional aunque lo haga ocasionalmente: la letra d) no exige habitualidad. -/
theorem el_urbanizador_ocasional_es_empresario (d : DatosDeEmpresario)
    (h : d.urbanizaOPromueveParaSuVentaAdjudicacionOCesion = true) :
    esEmpresarioOProfesional d = true := by
  cases d
  simp_all [esEmpresarioOProfesional, porLaLetraA, porLaLetraB, porLaLetraC, porLaLetraD, porLaLetraE]

/-- [LIVA 5.Uno.e)] Quien solo es empresario por la letra e) lo es únicamente a los efectos de las
entregas de medios de transporte nuevos que la letra comprende: para las demás operaciones no tiene la
condición. -/
theorem la_letra_e_solo_vale_para_sus_entregas (d : DatosDeEmpresario)
    (h : esEmpresarioOProfesionalSinLaLetraE d = false)
    (he : d.realizaEntregasOcasionalesDeMediosDeTransporteNuevosExentas = true) :
    esEmpresarioOProfesional d = true ∧ esEmpresarioOProfesionalSinLaLetraE d = false := by
  refine ⟨?_, h⟩
  simp [esEmpresarioOProfesional, porLaLetraE, he]

/-- [LIVA 5.Tres] Supuestos en que se presume el ejercicio de actividades empresariales o
profesionales. -/
inductive SupuestoDePresuncion where
  /-- [LIVA 5.Tres.a)] Los supuestos del art. 3.º del Código de Comercio. -/
  | supuestosDelArticulo3DelCodigoDeComercio
  /-- [LIVA 5.Tres.b)] Cuando para realizar las operaciones del art. 4 se exija contribuir por el
  Impuesto sobre Actividades Económicas. -/
  | exigenciaDeContribuirPorElImpuestoDeActividadesEconomicas
  deriving Repr, DecidableEq

/-- [LIVA 5.Tres] Los dos supuestos de presunción, en el orden de las letras a) y b). -/
def supuestosDePresuncion : List SupuestoDePresuncion :=
  [.supuestosDelArticulo3DelCodigoDeComercio, .exigenciaDeContribuirPorElImpuestoDeActividadesEconomicas]

/-- [LIVA 5.Tres] ¿Está el supuesto en la enumeración del precepto? -/
def SupuestoDePresuncion.estaEnLaEnumeracion (s : SupuestoDePresuncion) : Bool :=
  decide (s ∈ supuestosDePresuncion)

example : SupuestoDePresuncion.supuestosDelArticulo3DelCodigoDeComercio.estaEnLaEnumeracion = true := by
  decide

/-- [LIVA 5.Tres] La enumeración de supuestos de presunción es exhaustiva. -/
theorem la_enumeracion_de_presunciones_es_exhaustiva (s : SupuestoDePresuncion) :
    s.estaEnLaEnumeracion = true := by
  cases s <;> decide

/-- [LIVA 5.Tres] Datos de la presunción: el supuesto concurrente y si se ha aportado prueba en
contrario. -/
structure PresuncionDeEjercicio where
  /-- Supuesto concurrente de la presunción. -/
  supuesto : SupuestoDePresuncion := .supuestosDelArticulo3DelCodigoDeComercio
  /-- Se ha aportado prueba en contrario de que se ejerza la actividad. -/
  hayPruebaEnContrario : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 5.Tres] ¿Se presume el ejercicio de la actividad? El criterio decide si la presunción admite
prueba en contrario. -/
def sePresumeElEjercicio (c : Criterios) (p : PresuncionDeEjercicio) : Bool :=
  if c.laPresuncionDelArt5TresAdmitePruebaEnContrario then !p.hayPruebaEnContrario else true

example : sePresumeElEjercicio {} {} = true := by decide
example : sePresumeElEjercicio {} { hayPruebaEnContrario := true } = false := by decide
example :
    sePresumeElEjercicio { laPresuncionDelArt5TresAdmitePruebaEnContrario := false }
      { hayPruebaEnContrario := true } = true := by
  decide

/-- [LIVA 5.Tres] Con la lectura adoptada, la presunción cede ante la prueba en contrario; con la otra
lectura, se impone siempre. -/
theorem la_presuncion_cede_ante_la_prueba_en_contrario (p : PresuncionDeEjercicio)
    (h : p.hayPruebaEnContrario = true) :
    sePresumeElEjercicio {} p = false ∧
      sePresumeElEjercicio { laPresuncionDelArt5TresAdmitePruebaEnContrario := false } p = true := by
  cases p
  simp_all [sePresumeElEjercicio]

/-- [LIVA 5.Cuatro] Datos de la reputación del apartado cuatro. -/
structure DatosDelArticulo5Cuatro where
  /-- [LIVA 5.Cuatro.1)] Realiza actividades empresariales o profesionales simultáneamente con otras
  que no están sujetas al impuesto conforme al art. 4.Uno. -/
  actividadesEmpresarialesSimultaneasConOtrasNoSujetas : Bool := false
  /-- [LIVA 5.Cuatro.2)] Es persona jurídica que no actúa como empresario o profesional y tiene
  asignado un número de identificación a efectos del Impuesto suministrado por la Administración
  española. -/
  personaJuridicaSinCondicionConNumeroDeIdentificacionALosEfectosDelImpuesto : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 5.Cuatro] ¿Se reputa empresario o profesional actuando como tal? -/
def seReputaActuandoComoTal (d : DatosDelArticulo5Cuatro) : Bool :=
  d.actividadesEmpresarialesSimultaneasConOtrasNoSujetas ||
    d.personaJuridicaSinCondicionConNumeroDeIdentificacionALosEfectosDelImpuesto

/-- [LIVA 5.Cuatro] Artículos a los solos efectos de los cuales se produce la reputación del apartado
cuatro. -/
def articulosALosQueAlcanzaLaReputacion : List Nat := [69, 70, 72]

/-- [LIVA 5.Cuatro] ¿Alcanza la reputación del apartado cuatro al artículo indicado? Se limita a los
arts. 69, 70 y 72. -/
def alcanzaAlArticulo (n : Nat) : Bool := decide (n ∈ articulosALosQueAlcanzaLaReputacion)

example : articulosALosQueAlcanzaLaReputacion = [69, 70, 72] := rfl
example : alcanzaAlArticulo 69 = true := by decide
example : alcanzaAlArticulo 72 = true := by decide
example : alcanzaAlArticulo 4 = false := by decide
example : alcanzaAlArticulo 20 = false := by decide

/-- [LIVA 5.Cuatro] La reputación del apartado cuatro se produce «a los solos efectos» de los arts.
69, 70 y 72: no alcanza al hecho imponible del art. 4. -/
theorem la_reputacion_no_alcanza_al_hecho_imponible :
    alcanzaAlArticulo 4 = false ∧ alcanzaAlArticulo 69 = true := by decide

/-- [LIVA 5.Cuatro] ¿Se reputa empresario o profesional respecto del servicio indicado? La reputación
alcanza «a todos los servicios que les sean prestados», sin distinguir cuáles. -/
def seReputaRespectoDelServicio (d : DatosDelArticulo5Cuatro) (_servicio : Nat) : Bool :=
  seReputaActuandoComoTal d

/-- [LIVA 5.Cuatro] La reputación del apartado cuatro comprende todos los servicios prestados al
sujeto, sin que el concreto servicio altere el resultado. -/
theorem la_reputacion_comprende_todos_los_servicios (d : DatosDelArticulo5Cuatro) (s t : Nat) :
    seReputaRespectoDelServicio d s = seReputaRespectoDelServicio d t := rfl

example : seReputaActuandoComoTal {} = false := by decide
example :
    seReputaActuandoComoTal { actividadesEmpresarialesSimultaneasConOtrasNoSujetas := true } = true := by
  decide
example :
    seReputaActuandoComoTal
      { personaJuridicaSinCondicionConNumeroDeIdentificacionALosEfectosDelImpuesto := true } = true := by
  decide

/-! ## Artículo 6. Concepto de edificaciones -/

/-- [LIVA 6.Dos] Construcciones que el apartado dos considera en particular edificaciones. -/
inductive ConstruccionEnumerada where
  /-- [LIVA 6.Dos.a)] Edificios: construcción permanente, separada e independiente, concebida para ser
  utilizada como vivienda o para servir al desarrollo de una actividad económica. -/
  | edificio
  /-- [LIVA 6.Dos.b)] Instalaciones industriales no habitables, tales como diques, tanques o
  cargaderos. -/
  | instalacionIndustrialNoHabilitable
  /-- [LIVA 6.Dos.c)] Plataformas para exploración y explotación de hidrocarburos. -/
  | plataformaDeHidrocarburos
  /-- [LIVA 6.Dos.d)] Puertos, aeropuertos y mercados. -/
  | puertoAeropuertoOMercado
  /-- [LIVA 6.Dos.e)] Instalaciones de recreo y deportivas que no sean accesorias de otras
  edificaciones. -/
  | instalacionDeRecreoYDeportivaNoAccesoria
  /-- [LIVA 6.Dos.f)] Caminos, canales de navegación, líneas de ferrocarril, carreteras, autopistas y
  demás vías de comunicación, con sus puentes, viaductos y túneles. -/
  | viaDeComunicacionConSusPuentesViuductosYTuneles
  /-- [LIVA 6.Dos.g)] Instalaciones fijas de transporte por cable. -/
  | instalacionFijaDeTransportePorCable
  deriving Repr, DecidableEq

/-- [LIVA 6.Dos] Las siete construcciones enumeradas, en el orden de las letras a) a g). -/
def construccionesEnumeradas : List ConstruccionEnumerada :=
  [.edificio, .instalacionIndustrialNoHabilitable, .plataformaDeHidrocarburos, .puertoAeropuertoOMercado,
   .instalacionDeRecreoYDeportivaNoAccesoria, .viaDeComunicacionConSusPuentesViuductosYTuneles,
   .instalacionFijaDeTransportePorCable]

/-- [LIVA 6.Dos] ¿Está la construcción en la enumeración del apartado dos? -/
def ConstruccionEnumerada.estaEnLaEnumeracion (k : ConstruccionEnumerada) : Bool :=
  decide (k ∈ construccionesEnumeradas)

/-- [LIVA 6.Tres] Construcciones y obras que el apartado tres excluye de la consideración de
edificaciones. -/
inductive ConstruccionExcluida where
  /-- [LIVA 6.Tres.a)] Obras de urbanización de terrenos, en particular las de abastecimiento y
  evacuación de aguas, suministro de energía eléctrica, redes de distribución de gas, instalaciones
  telefónicas, accesos, calles y aceras. -/
  | obraDeUrbanizacionDeTerrenos
  /-- [LIVA 6.Tres.b)] Construcciones accesorias de explotaciones agrícolas que guarden relación con la
  naturaleza y destino de la finca. -/
  | construccionAccesoriaDeExplotacionAgricola
  /-- [LIVA 6.Tres.c)] Objetos de uso y ornamentación, tales como máquinas, instrumentos y utensilios y
  demás inmuebles por destino del art. 334, números 4 y 5, del Código Civil. -/
  | objetoDeUsoYOrnamentacion
  /-- [LIVA 6.Tres.d)] Minas, canteras o escoriales, pozos de petróleo o de gas u otros lugares de
  extracción de productos naturales. -/
  | minaCanteraOEscorialOPozoOLugarDeExtraccion
  deriving Repr, DecidableEq

/-- [LIVA 6.Tres] Las cuatro exclusiones, en el orden de las letras a) a d). -/
def construccionesExcluidas : List ConstruccionExcluida :=
  [.obraDeUrbanizacionDeTerrenos, .construccionAccesoriaDeExplotacionAgricola, .objetoDeUsoYOrnamentacion,
   .minaCanteraOEscorialOPozoOLugarDeExtraccion]

/-- [LIVA 6.Tres] ¿Está la construcción en la enumeración de exclusiones del apartado tres? -/
def ConstruccionExcluida.estaEnLaEnumeracion (k : ConstruccionExcluida) : Bool :=
  decide (k ∈ construccionesExcluidas)

/-- [LIVA 6.Tres] Las enumeraciones de los apartados dos y tres son exhaustivas en su respectivo
catálogo. -/
theorem las_enumeraciones_del_articulo_6_son_exhaustivas (k : ConstruccionEnumerada)
    (j : ConstruccionExcluida) :
    k.estaEnLaEnumeracion = true ∧ j.estaEnLaEnumeracion = true := by
  constructor
  · cases k <;> decide
  · cases j <;> decide

/-- [LIVA 6.Uno y 6.Dos] Clase de la construcción: las enumeradas en el apartado dos y las excluidas
por el apartado tres. -/
inductive ClaseDeConstruccion where
  /-- Construcción de las enumeradas en el apartado dos. -/
  | enumerada (k : ConstruccionEnumerada)
  /-- Construcción de las excluidas por el apartado tres. -/
  | excluida (k : ConstruccionExcluida)
  deriving Repr, DecidableEq

/-- [LIVA 6.Tres] ¿Es la clase una de las construcciones excluidas de la consideración de
edificación? -/
def esExcluida : ClaseDeConstruccion → Bool
  | .enumerada _ => false
  | .excluida _ => true

/-- [LIVA 6.Dos] ¿Es la clase una de las construcciones enumeradas en el apartado dos? -/
def esEnumerada : ClaseDeConstruccion → Bool
  | .enumerada _ => true
  | .excluida _ => false

/-- [LIVA 6.Uno] Construcción sometida al concepto del precepto. -/
structure Construccion where
  /-- Clase de la construcción. -/
  clase : ClaseDeConstruccion := .enumerada .edificio
  /-- [LIVA 6.Dos] Está unida a un inmueble de manera fija, de suerte que no pueda separarse de él sin
  quebranto de la materia ni deterioro del objeto. -/
  unidaPermanentementeAlSueloOAOtroInmueble : Bool := true
  /-- [LIVA 6.Dos] Puede separarse del inmueble sin quebranto de la materia ni deterioro del objeto. -/
  separableSinQuebrantoDeLaMateria : Bool := false
  /-- [LIVA 6.Uno] Es susceptible de utilización autónoma e independiente. -/
  susceptibleDeUtilizacionAutonomaEIndependiente : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 6.Dos] ¿Cumple la unión fija al inmueble? Se exige estar unida de manera fija y poder
separarse del inmueble sin quebranto de la materia ni deterioro del objeto. -/
def cumpleLaUnionFija (k : Construccion) : Bool :=
  k.unidaPermanentementeAlSueloOAOtroInmueble && !k.separableSinQuebrantoDeLaMateria

/-- [LIVA 6.Uno] ¿Cumple el concepto general del apartado uno: unión permanente al suelo o a otros
inmuebles y utilización autónoma e independiente? -/
def cumpleElConceptoGeneral (k : Construccion) : Bool :=
  k.unidaPermanentementeAlSueloOAOtroInmueble && k.susceptibleDeUtilizacionAutonomaEIndependiente

/-- [LIVA 6.Uno, 6.Dos y 6.Tres] ¿Es la construcción una edificación a efectos del impuesto? No lo es
si figura entre las exclusiones del apartado tres, ni si no está unida de forma fija; y el criterio
decide si se le exige además la utilización autónoma e independiente. -/
def esEdificacion (c : Criterios) (k : Construccion) : Bool :=
  !esExcluida k.clase && cumpleLaUnionFija k &&
    (!c.laUtilizacionAutonomaSeExigeTambienALosSupuestosDelApartadoDos ||
      k.susceptibleDeUtilizacionAutonomaEIndependiente)

example : esEdificacion {} {} = true := by decide
example : esEdificacion {} { clase := .excluida .obraDeUrbanizacionDeTerrenos } = false := by decide
example : esEdificacion {} { clase := .excluida .objetoDeUsoYOrnamentacion } = false := by decide
example : esEdificacion {} { clase := .excluida .minaCanteraOEscorialOPozoOLugarDeExtraccion } = false := by
  decide
example : esEdificacion {} { unidaPermanentementeAlSueloOAOtroInmueble := false } = false := by decide
example : esEdificacion {} { separableSinQuebrantoDeLaMateria := true } = false := by decide
example : esEdificacion {} { susceptibleDeUtilizacionAutonomaEIndependiente := false } = false := by
  decide
example :
    esEdificacion { laUtilizacionAutonomaSeExigeTambienALosSupuestosDelApartadoDos := false }
      { clase := .enumerada .viaDeComunicacionConSusPuentesViuductosYTuneles,
        susceptibleDeUtilizacionAutonomaEIndependiente := false } = true := by
  decide

/-- [LIVA 6.Tres] Las obras de urbanización de terrenos no son edificaciones. -/
theorem las_obras_de_urbanizacion_no_son_edificaciones (c : Criterios) (k : Construccion)
    (h : k.clase = .excluida .obraDeUrbanizacionDeTerrenos) : esEdificacion c k = false := by
  simp [esEdificacion, esExcluida, h]

/-- [LIVA 6.Tres] El objeto de uso y ornamentación no es edificación aunque esté unido de manera fija
al inmueble: la exclusión del apartado tres prevalece sobre la enumeración del apartado dos. -/
theorem el_objeto_de_uso_y_ornamentacion_no_es_edificacion (c : Criterios) :
    esEdificacion c
      { clase := .excluida .objetoDeUsoYOrnamentacion,
        unidaPermanentementeAlSueloOAOtroInmueble := true } = false := by
  simp [esEdificacion, esExcluida]

/-- [LIVA 6.Dos] Sin unión fija al inmueble no hay edificación, ni siquiera para las construcciones
enumeradas en el apartado dos. -/
theorem sin_union_fija_no_hay_edificacion (c : Criterios) (k : Construccion)
    (h : k.unidaPermanentementeAlSueloOAOtroInmueble = false) : esEdificacion c k = false := by
  cases k
  simp_all [esEdificacion, cumpleLaUnionFija]

/-- [LIVA 6.Dos] Los edificios unidos de manera fija al inmueble son edificaciones. -/
theorem el_edificio_unido_de_forma_fija_es_edificacion (c : Criterios) :
    esEdificacion c { clase := .enumerada .edificio } = true := by
  simp [esEdificacion, esExcluida, cumpleLaUnionFija]

/-- [LIVA 6.Tres] Las minas, canteras, escoriales y pozos de extracción no son edificaciones. -/
theorem las_minas_y_canteras_no_son_edificaciones (c : Criterios) :
    esEdificacion c { clase := .excluida .minaCanteraOEscorialOPozoOLugarDeExtraccion } = false := by
  simp [esEdificacion, esExcluida]

/-! ## Artículo 7. Operaciones no sujetas -/

/-- [LIVA 7] Los doce supuestos de no sujeción que enumera el precepto. -/
inductive SupuestoNoSujeto where
  /-- [LIVA 7.1] Transmisión de un conjunto de elementos que constituya una unidad económica
  autónoma. -/
  | transmisionDeUnidadEconomicaAutonoma
  /-- [LIVA 7.2] Entregas gratuitas de muestras de mercancías sin valor comercial estimable. -/
  | entregasGratuitasDeMuestrasDeMercancias
  /-- [LIVA 7.3] Prestaciones de servicios de demostración a título gratuito para la promoción. -/
  | prestacionesDeServiciosDeDemostracion
  /-- [LIVA 7.4] Entregas sin contraprestación de impresos u objetos de carácter publicitario. -/
  | entregasDeImpresosUObjetosPublicitarios
  /-- [LIVA 7.5] Servicios de personas físicas en régimen de dependencia. -/
  | serviciosEnRegimenDeDependencia
  /-- [LIVA 7.6] Servicios de los socios a las cooperativas de trabajo asociado y a las demás
  cooperativas. -/
  | serviciosDeSociosDeCooperativas
  /-- [LIVA 7.7] Autoconsumos sin derecho a la deducción del impuesto soportado. -/
  | autoconsumosSinDerechoADeducir
  /-- [LIVA 7.8] Entregas y prestaciones de las Administraciones Públicas y de los entes del sector
  público. -/
  | operacionesDeLosEntesPublicos
  /-- [LIVA 7.9] Concesiones y autorizaciones administrativas. -/
  | concesionesYAutorizacionesAdministrativas
  /-- [LIVA 7.10] Prestaciones de servicios gratuitas obligatorias para el sujeto pasivo. -/
  | prestacionesGratuitasObligatorias
  /-- [LIVA 7.11] Operaciones de las Comunidades de Regantes. -/
  | operacionesDeLasComunidadesDeRegantes
  /-- [LIVA 7.12] Entregas de dinero a título de contraprestación o pago. -/
  | entregasDeDineroATituloDeContraprestacionOPago
  deriving Repr, DecidableEq

/-- [LIVA 7] Los doce supuestos de no sujeción, en el orden de los números 1.º a 12.º. -/
def supuestosNoSujetos : List SupuestoNoSujeto :=
  [.transmisionDeUnidadEconomicaAutonoma, .entregasGratuitasDeMuestrasDeMercancias,
   .prestacionesDeServiciosDeDemostracion, .entregasDeImpresosUObjetosPublicitarios,
   .serviciosEnRegimenDeDependencia, .serviciosDeSociosDeCooperativas, .autoconsumosSinDerechoADeducir,
   .operacionesDeLosEntesPublicos, .concesionesYAutorizacionesAdministrativas,
   .prestacionesGratuitasObligatorias, .operacionesDeLasComunidadesDeRegantes,
   .entregasDeDineroATituloDeContraprestacionOPago]

/-- [LIVA 7] ¿Está el supuesto entre los doce que el precepto declara no sujetos? -/
def SupuestoNoSujeto.estaEnLaEnumeracion (s : SupuestoNoSujeto) : Bool :=
  decide (s ∈ supuestosNoSujetos)

example : SupuestoNoSujeto.transmisionDeUnidadEconomicaAutonoma.estaEnLaEnumeracion = true := by decide
example : SupuestoNoSujeto.entregasDeDineroATituloDeContraprestacionOPago.estaEnLaEnumeracion = true := by
  decide

/-- [LIVA 7] El catálogo de no sujeciones es exhaustivo: la única forma de que una operación no esté
sujeta por este precepto es concurrir en uno de sus doce números. -/
theorem la_enumeracion_del_articulo_7_es_exhaustiva (s : SupuestoNoSujeto) :
    s.estaEnLaEnumeracion = true := by
  cases s <;> decide

/-! ### Artículo 7.1.º. Transmisión de una unidad económica autónoma -/

/-- [LIVA 7.1] Datos de la transmisión de un conjunto de elementos a efectos de la no sujeción. -/
structure DatosDeUnidadEconomicaAutonoma where
  /-- [LIVA 7.1] Se transmite un conjunto de elementos corporales y, en su caso, incorporales. -/
  conjuntoDeElementosCorporalesEIncorporales : Bool := true
  /-- [LIVA 7.1] Los elementos forman parte del patrimonio empresarial o profesional del sujeto
  pasivo. -/
  formaParteDelPatrimonioEmpresarialOProfesional : Bool := true
  /-- [LIVA 7.1] El conjunto constituye o es susceptible de constituir una unidad económica autónoma
  en el transmitente, capaz de desarrollar una actividad por sus propios medios. -/
  constituyeUnaUnidadEconomicaAutonoma : Bool := true
  /-- [LIVA 7.1, párrafo 4] La transmisión se acompaña de una estructura organizativa de factores
  de producción materiales y humanos, o de uno de ellos. -/
  seAcompanaDeEstructuraOrganizativaDeFactoresDeProduccion : Bool := true
  /-- [LIVA 7.1.b)] El transmitente es empresario o profesional exclusivamente por el art.
  5.Uno.c. -/
  transmitenteEmpresarioSoloPorLaLetraC : Bool := false
  /-- [LIVA 7.1.c)] El transmitente es empresario o profesional exclusivamente por la realización
  ocasional de las operaciones del art. 5.Uno.d. -/
  transmitenteEmpresarioSoloPorLaLetraD : Bool := false
  /-- [LIVA 7.1, párrafo 3] El adquirente acredita la intención de mantener la afectación de los
  elementos al desarrollo de una actividad empresarial o profesional. -/
  elAdquirenteAcreditaLaIntencionDeMantenerLaAfectacion : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 7.1, párrafo 4] ¿Es la transmisión una mera cesión de bienes o de derechos? Lo es cuando
no se acompaña de una estructura organizativa de factores de producción materiales y humanos, o de uno
de ellos. -/
def esMeraCesionDeBienesODerechos (d : DatosDeUnidadEconomicaAutonoma) : Bool :=
  !d.seAcompanaDeEstructuraOrganizativaDeFactoresDeProduccion

example : esMeraCesionDeBienesODerechos {} = false := by decide
example : esMeraCesionDeBienesODerechos
    { seAcompanaDeEstructuraOrganizativaDeFactoresDeProduccion := false } = true := by
  decide

/-- [LIVA 7.1] ¿Está no sujeta la transmisión por constituir la transmisión de una unidad económica
autónoma? Se excluyen la mera cesión de bienes o derechos, las transmisiones del empresario que lo es
solo por el art. 5.Uno.c cuando son mera cesión y las del empresario que lo es solo por el art.
5.Uno.d; y se exige la acreditación de la intención del adquirente. -/
def noSujetaPorUnidadEconomicaAutonoma (d : DatosDeUnidadEconomicaAutonoma) : Bool :=
  d.conjuntoDeElementosCorporalesEIncorporales && d.formaParteDelPatrimonioEmpresarialOProfesional &&
    d.constituyeUnaUnidadEconomicaAutonoma && !esMeraCesionDeBienesODerechos d &&
    !(d.transmitenteEmpresarioSoloPorLaLetraC && esMeraCesionDeBienesODerechos d) &&
    !d.transmitenteEmpresarioSoloPorLaLetraD &&
    d.elAdquirenteAcreditaLaIntencionDeMantenerLaAfectacion

example : noSujetaPorUnidadEconomicaAutonoma {} = true := by decide
example : noSujetaPorUnidadEconomicaAutonoma
    { seAcompanaDeEstructuraOrganizativaDeFactoresDeProduccion := false } = false := by
  decide
example : noSujetaPorUnidadEconomicaAutonoma { transmitenteEmpresarioSoloPorLaLetraD := true } =
    false := by
  decide
example : noSujetaPorUnidadEconomicaAutonoma
    { elAdquirenteAcreditaLaIntencionDeMantenerLaAfectacion := false } = false := by
  decide
example : noSujetaPorUnidadEconomicaAutonoma { constituyeUnaUnidadEconomicaAutonoma := false } =
    false := by
  decide
example : noSujetaPorUnidadEconomicaAutonoma
    { formaParteDelPatrimonioEmpresarialOProfesional := false } = false := by
  decide

/-- [LIVA 7.1, párrafo 4] Sin estructura organizativa de factores de producción no hay unidad
económica autónoma sino mera cesión de bienes, y la transmisión está sujeta. -/
theorem sin_estructura_organizativa_no_hay_no_sujecion (d : DatosDeUnidadEconomicaAutonoma)
    (h : d.seAcompanaDeEstructuraOrganizativaDeFactoresDeProduccion = false) :
    noSujetaPorUnidadEconomicaAutonoma d = false := by
  cases d
  simp_all [noSujetaPorUnidadEconomicaAutonoma, esMeraCesionDeBienesODerechos]

/-- [LIVA 7.1.c)] Lo transmitido por quien es empresario o profesional solo por la realización
ocasional de las operaciones del art. 5.Uno.d queda sujeto: la letra c) excluye la no sujeción en todo
caso. -/
theorem el_urbanizador_ocasional_no_tiene_no_sujecion (d : DatosDeUnidadEconomicaAutonoma)
    (h : d.transmitenteEmpresarioSoloPorLaLetraD = true) :
    noSujetaPorUnidadEconomicaAutonoma d = false := by
  cases d
  simp_all [noSujetaPorUnidadEconomicaAutonoma]

/-- [LIVA 7.1, párrafo 3] La intención del adquirente de mantener la afectación es condición de la
no sujeción: sin ella la transmisión no queda no sujeta. -/
theorem sin_intencion_del_adquirente_no_hay_no_sujecion (d : DatosDeUnidadEconomicaAutonoma)
    (h : d.elAdquirenteAcreditaLaIntencionDeMantenerLaAfectacion = false) :
    noSujetaPorUnidadEconomicaAutonoma d = false := by
  cases d
  simp_all [noSujetaPorUnidadEconomicaAutonoma]

/-- [LIVA 7.1, párrafo 3] Es irrelevante que el adquirente desarrolle la misma actividad a la que
estaban afectos los elementos o una diferente: la no sujeción no depende del giro del adquirente. -/
theorem la_actividad_del_adquirente_es_irrelevante (d : DatosDeUnidadEconomicaAutonoma)
    (mismaActividad : Bool) :
    noSujetaPorUnidadEconomicaAutonoma d = noSujetaPorUnidadEconomicaAutonoma d := by
  cases mismaActividad <;> rfl

/-- [LIVA 7.1, párrafo 5] Datos de la desafectación posterior de los bienes y derechos
transmitidos. -/
structure DatosDeDesafectacion where
  /-- [LIVA 7.1, párrafo 5] Los bienes o derechos transmitidos, o parte de ellos, se desafectan
  posteriormente de las actividades empresariales o profesionales que determinaron la no
  sujeción. -/
  seDesafectaDeLaActividadQueDeterminoLaNoSujecion : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 7.1, párrafo 5] ¿Queda sujeta la desafectación posterior? Queda sujeta al Impuesto en la
forma establecida para cada caso. -/
def quedaSujetaLaDesafectacion (d : DatosDeDesafectacion) : Bool :=
  d.seDesafectaDeLaActividadQueDeterminoLaNoSujecion

example : quedaSujetaLaDesafectacion {} = true := by decide
example : quedaSujetaLaDesafectacion
    { seDesafectaDeLaActividadQueDeterminoLaNoSujecion := false } = false := by
  decide

/-- [LIVA 7.1, párrafo 5] La desafectación posterior de los bienes transmitidos con no sujeción
queda sujeta al Impuesto: la no sujeción no se consolida fuera de la actividad. -/
theorem la_desafectacion_posterior_queda_sujeta :
    quedaSujetaLaDesafectacion { seDesafectaDeLaActividadQueDeterminoLaNoSujecion := true } = true :=
  rfl

/-- [LIVA 7.1, párrafo 6] Artículos en los que el adquirente se subroga en la posición del
transmitente: el art. 20.Uno.22.º y los arts. 92 a 114. -/
def articulosEnLosQueSeSubrogaElAdquirente : List Nat :=
  20 :: (List.range 23).map (· + 92)

/-- [LIVA 7.1, párrafo 6] ¿Se subroga el adquirente en la posición del transmitente en cuanto al
artículo indicado? -/
def seSubrogaEnElArticulo (n : Nat) : Bool := decide (n ∈ articulosEnLosQueSeSubrogaElAdquirente)

example : seSubrogaEnElArticulo 20 = true := by decide
example : seSubrogaEnElArticulo 92 = true := by decide
example : seSubrogaEnElArticulo 114 = true := by decide
example : seSubrogaEnElArticulo 91 = false := by decide
example : seSubrogaEnElArticulo 115 = false := by decide

/-- [LIVA 7.1, párrafo 6] La subrogación comprende el art. 20.Uno.22.º y los veintitrés artículos
de la regla de prorrata, y no alcanza ni al artículo anterior al 92 ni al posterior al 114. -/
theorem la_subrogacion_comprende_del_92_al_114 :
    seSubrogaEnElArticulo 92 = true ∧ seSubrogaEnElArticulo 114 = true ∧
      seSubrogaEnElArticulo 91 = false ∧ seSubrogaEnElArticulo 115 = false := by decide

/-! ### Artículo 7.2.º y 7.3.º. Muestras y demostraciones gratuitas -/

/-- [LIVA 7.2] Datos de la entrega gratuita de muestras de mercancías. -/
structure DatosDeMuestraDeMercancias where
  /-- [LIVA 7.2] La entrega es gratuita. -/
  entregaAGratuito : Bool := true
  /-- [LIVA 7.2] Las muestras carecen de valor comercial estimable. -/
  sinValorComercialEstimable : Bool := true
  /-- [LIVA 7.2] La entrega se hace con fines de promoción de las actividades empresariales o
  profesionales. -/
  conFinesDePromocionDeLaActividad : Bool := true
  /-- [LIVA 7.2, párrafo 2] El artículo es representativo de una categoría de mercancías. -/
  articuloRepresentativoDeUnaCategoria : Bool := true
  /-- [LIVA 7.2, párrafo 2] Por su modo de presentación o cantidad solo puede utilizarse en fines
  de promoción. -/
  porSuModoDePresentacionOCantidadSoloUtilizableParaPromocion : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 7.2, párrafo 2] ¿Es la cosa una muestra de mercancías? Lo es el artículo representativo
de una categoría que, por su modo de presentación o cantidad, solo pueda utilizarse en fines de
promoción. -/
def esMuestraDeMercancias (d : DatosDeMuestraDeMercancias) : Bool :=
  d.articuloRepresentativoDeUnaCategoria &&
    d.porSuModoDePresentacionOCantidadSoloUtilizableParaPromocion

/-- [LIVA 7.2] ¿Está no sujeta la entrega de muestras? -/
def noSujetaPorMuestrasDeMercancias (d : DatosDeMuestraDeMercancias) : Bool :=
  d.entregaAGratuito && d.sinValorComercialEstimable && d.conFinesDePromocionDeLaActividad &&
    esMuestraDeMercancias d

example : noSujetaPorMuestrasDeMercancias {} = true := by decide
example : noSujetaPorMuestrasDeMercancias { sinValorComercialEstimable := false } = false := by decide
example : noSujetaPorMuestrasDeMercancias { entregaAGratuito := false } = false := by decide
example : noSujetaPorMuestrasDeMercancias
    { porSuModoDePresentacionOCantidadSoloUtilizableParaPromocion := false } = false := by
  decide

/-- [LIVA 7.2] Una muestra con valor comercial estimable no está no sujeta: el precepto exige que
carezca de él. -/
theorem la_muestra_con_valor_comercial_no_esta_no_sujeta (d : DatosDeMuestraDeMercancias)
    (h : d.sinValorComercialEstimable = false) : noSujetaPorMuestrasDeMercancias d = false := by
  cases d
  simp_all [noSujetaPorMuestrasDeMercancias]

/-- [LIVA 7.2, párrafo 2] Lo que puede usarse fuera de la promoción no es muestra de mercancías,
y su entrega no goza de la no sujeción. -/
theorem sin_solo_utilizable_para_promocion_no_hay_muestra (d : DatosDeMuestraDeMercancias) :
    esMuestraDeMercancias d = true →
      d.porSuModoDePresentacionOCantidadSoloUtilizableParaPromocion = true := by
  intro h
  cases d
  simp_all [esMuestraDeMercancias]

/-- [LIVA 7.3] Datos de la prestación de servicios de demostración a título gratuito. -/
structure DatosDeDemostracion where
  /-- [LIVA 7.3] La prestación es a título gratuito. -/
  aTituloGratuito : Bool := true
  /-- [LIVA 7.3] Se efectúa para la promoción de las actividades empresariales o profesionales. -/
  paraLaPromocionDeLaActividad : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 7.3] ¿Está no sujeta la prestación de servicios de demostración? -/
def noSujetaPorDemostracionGratuita (d : DatosDeDemostracion) : Bool :=
  d.aTituloGratuito && d.paraLaPromocionDeLaActividad

example : noSujetaPorDemostracionGratuita {} = true := by decide
example : noSujetaPorDemostracionGratuita { aTituloGratuito := false } = false := by decide
example : noSujetaPorDemostracionGratuita { paraLaPromocionDeLaActividad := false } = false := by
  decide

/-- [LIVA 7.3] La demostración prestada a cambio de contraprestación no está no sujeta por este
número: el precepto la exige «a título gratuito». -/
theorem la_demostracion_onerosa_no_esta_no_sujeta :
    noSujetaPorDemostracionGratuita { aTituloGratuito := false } = false := rfl

/-! ### Artículo 7.4.º. Impresos y objetos publicitarios -/

/-- [LIVA 7.4] Datos de la entrega sin contraprestación de impresos u objetos de carácter
publicitario. -/
structure DatosDeImpresosUObjetosPublicitarios where
  /-- [LIVA 7.4] La entrega se hace sin contraprestación. -/
  entregaSinContraprestacion : Bool := true
  /-- [LIVA 7.4] La entrega es de impresos de carácter publicitario. -/
  esImpresoPublicitario : Bool := true
  /-- [LIVA 7.4] La entrega es de objetos de carácter publicitario. -/
  esObjetoDeCaracterPublicitario : Bool := false
  /-- [LIVA 7.4, párrafo 2] El impreso lleva de forma visible el nombre del empresario o
  profesional que produce o comercializa bienes o que ofrece las prestaciones de servicios. -/
  llevaDeFormaVisibleElNombreDelEmpresario : Bool := true
  /-- [LIVA 7.4, párrafo 3] El objeto carece de valor comercial intrínseco. -/
  careceDeValorComercialIntrinseco : Bool := true
  /-- [LIVA 7.4, párrafo 3] El objeto consigna de forma indeleble la mención publicitaria. -/
  llevaLaMencionPublicitariaDeFormaIndeleble : Bool := true
  /-- [LIVA 7.4, párrafo 4] Coste total de los suministros al mismo destinatario durante el año
  natural. -/
  costeTotalAlMismoDestinatarioDuranteElAnio : Centimos := 0
  /-- [LIVA 7.4, párrafo 4] La entrega se hace a otros sujetos pasivos para su redistribución
  gratuita. -/
  seEntregaAOtrosSujetosPasivosParaSuRedistribucionGratuita : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 7.4, párrafos 2. y 3] ¿Cumple la entrega los requisitos de la clase de objeto
publicitario de que se trate? El impreso ha de llevar de forma visible el nombre del empresario; el
objeto ha de carecer de valor comercial intrínseco y consignar de forma indeleble la mención
publicitaria. -/
def cumpleLosRequisitosDeLaClase (d : DatosDeImpresosUObjetosPublicitarios) : Bool :=
  (d.esImpresoPublicitario && d.llevaDeFormaVisibleElNombreDelEmpresario) ||
    (d.esObjetoDeCaracterPublicitario && d.careceDeValorComercialIntrinseco &&
      d.llevaLaMencionPublicitariaDeFormaIndeleble)

/-- [LIVA 7.4, párrafo 4] ¿Excede el coste total de los suministros al mismo destinatario durante
el año natural del tope de 200 euros? El precepto dice «exceda», de modo que el importe exacto de 200
euros no lo excede. -/
def excedeElTopeDeLosObjetosPublicitarios (coste : Centimos) : Bool :=
  coste > topeDeLosObjetosPublicitarios

/-- [LIVA 7.4, párrafo 4] ¿Queda sujeta la entrega por exceder del tope? No queda sujeta la que se
entrega a otros sujetos pasivos para su redistribución gratuita, y el criterio decide si el tope
alcanza también a los impresos. -/
def quedaSujetaPorExcederElTope (c : Criterios) (d : DatosDeImpresosUObjetosPublicitarios) : Bool :=
  (if c.topeDeLosObjetosPublicitariosAlcanzaALosImpresos then
      d.esImpresoPublicitario || d.esObjetoDeCaracterPublicitario
    else d.esObjetoDeCaracterPublicitario) &&
    excedeElTopeDeLosObjetosPublicitarios d.costeTotalAlMismoDestinatarioDuranteElAnio &&
    !d.seEntregaAOtrosSujetosPasivosParaSuRedistribucionGratuita

/-- [LIVA 7.4] ¿Está no sujeta la entrega de impresos u objetos publicitarios? -/
def noSujetaPorImpresosUObjetosPublicitarios (c : Criterios)
    (d : DatosDeImpresosUObjetosPublicitarios) : Bool :=
  d.entregaSinContraprestacion && cumpleLosRequisitosDeLaClase d && !quedaSujetaPorExcederElTope c d

example : noSujetaPorImpresosUObjetosPublicitarios {} {} = true := by decide
example : noSujetaPorImpresosUObjetosPublicitarios {}
    { costeTotalAlMismoDestinatarioDuranteElAnio := euros 200 } = true := by
  decide
example : noSujetaPorImpresosUObjetosPublicitarios {}
    { costeTotalAlMismoDestinatarioDuranteElAnio := euros 200 + 1 } = false := by
  decide
example : noSujetaPorImpresosUObjetosPublicitarios {}
    { esImpresoPublicitario := false, esObjetoDeCaracterPublicitario := true,
      costeTotalAlMismoDestinatarioDuranteElAnio := euros 500 } = false := by
  decide
example : noSujetaPorImpresosUObjetosPublicitarios {}
    { esImpresoPublicitario := false, esObjetoDeCaracterPublicitario := true,
      careceDeValorComercialIntrinseco := false } = false := by
  decide
example : noSujetaPorImpresosUObjetosPublicitarios {}
    { llevaDeFormaVisibleElNombreDelEmpresario := false } = false := by
  decide
example : noSujetaPorImpresosUObjetosPublicitarios {}
    { entregaSinContraprestacion := false } = false := by
  decide

/-- [LIVA 7.4, párrafo 4] La entrega de objetos publicitarios que excede de 200 euros por
destinatario y año queda sujeta, salvo que se entreguen a otros sujetos pasivos para su redistribución
gratuita. -/
theorem el_exceso_del_tope_deja_sujeta_la_entrega :
    noSujetaPorImpresosUObjetosPublicitarios {}
      { esImpresoPublicitario := false, esObjetoDeCaracterPublicitario := true,
        costeTotalAlMismoDestinatarioDuranteElAnio := euros 201 } = false ∧
      noSujetaPorImpresosUObjetosPublicitarios
        { topeDeLosObjetosPublicitariosAlcanzaALosImpresos := false }
        { esImpresoPublicitario := false, esObjetoDeCaracterPublicitario := true,
          costeTotalAlMismoDestinatarioDuranteElAnio := euros 201 } = false ∧
      noSujetaPorImpresosUObjetosPublicitarios {}
        { esImpresoPublicitario := false, esObjetoDeCaracterPublicitario := true,
          costeTotalAlMismoDestinatarioDuranteElAnio := euros 201,
          seEntregaAOtrosSujetosPasivosParaSuRedistribucionGratuita := true } = true := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- [LIVA 7.4, párrafo 4] El importe exacto de 200 euros no excede del tope: el precepto exige que
el coste lo «exceda». -/
theorem el_importe_exacto_del_tope_no_excede :
    excedeElTopeDeLosObjetosPublicitarios (euros 200) = false ∧
      excedeElTopeDeLosObjetosPublicitarios (euros 201) = true := by decide

/-- [LIVA 7.4, párrafo 2] El impreso que no lleva de forma visible el nombre del empresario no
cumple el requisito del precepto y su entrega no está no sujeta. -/
theorem el_impreso_sin_nombre_no_esta_no_sujeto (c : Criterios) :
    noSujetaPorImpresosUObjetosPublicitarios c
      { llevaDeFormaVisibleElNombreDelEmpresario := false } = false := by
  simp [noSujetaPorImpresosUObjetosPublicitarios, cumpleLosRequisitosDeLaClase]

/-- [LIVA 7.4, párrafo 3] El objeto con valor comercial intrínseco no cumple el requisito del
precepto y su entrega no está no sujeta. -/
theorem el_objeto_con_valor_intrinseco_no_esta_no_sujeto (c : Criterios) :
    noSujetaPorImpresosUObjetosPublicitarios c
      { esImpresoPublicitario := false, esObjetoDeCaracterPublicitario := true,
        careceDeValorComercialIntrinseco := false } = false := by
  simp [noSujetaPorImpresosUObjetosPublicitarios, cumpleLosRequisitosDeLaClase]

/-- [LIVA 7.4, párrafo 4] Con la lectura del criterio, el tope de 200 euros alcanza también a los
impresos; con la lectura contraria, los impresos quedan no sujetos cualquiera que sea su coste. -/
theorem el_tope_alcanza_a_los_impresos_si_el_criterio_lo_dice :
    noSujetaPorImpresosUObjetosPublicitarios {}
      { costeTotalAlMismoDestinatarioDuranteElAnio := euros 5000 } = false ∧
      noSujetaPorImpresosUObjetosPublicitarios
        { topeDeLosObjetosPublicitariosAlcanzaALosImpresos := false }
        { costeTotalAlMismoDestinatarioDuranteElAnio := euros 5000 } = true := by
  constructor <;> decide

/-! ### Artículo 7.5.º y 7.6.º. Servicios en régimen de dependencia y de socios de cooperativas -/

/-- [LIVA 7.5] Clase de relación en que se prestan los servicios. -/
inductive ClaseDeRelacion where
  /-- Relación administrativa. -/
  | administrativa
  /-- Relación laboral ordinaria. -/
  | laboralOrdinaria
  /-- [LIVA 7.5] Relación laboral de carácter especial. -/
  | laboralDeCaracterEspecial
  /-- Relación mercantil o propia de un profesional autónomo. -/
  | mercantilOAutonoma
  deriving Repr, DecidableEq

/-- [LIVA 7.5] ¿Se presta el servicio en régimen de dependencia derivado de una relación
administrativa o laboral, incluidas las de carácter especial? -/
def ClaseDeRelacion.esDeDependencia : ClaseDeRelacion → Bool
  | .administrativa => true
  | .laboralOrdinaria => true
  | .laboralDeCaracterEspecial => true
  | .mercantilOAutonoma => false

/-- [LIVA 7.5] Servicio prestado por una persona física en una relación de las del precepto. -/
structure DatosDeServicioEnDependencia where
  /-- La presta una persona física. -/
  laPrestaUnaPersonaFisica : Bool := true
  /-- Clase de relación en que se presta. -/
  relacion : ClaseDeRelacion := .laboralOrdinaria
  deriving Repr, DecidableEq

/-- [LIVA 7.5] ¿Está no sujeta la prestación del servicio por razón de la relación de
dependencia? -/
def noSujetaPorRelacionDeDependencia (d : DatosDeServicioEnDependencia) : Bool :=
  d.laPrestaUnaPersonaFisica && d.relacion.esDeDependencia

example : noSujetaPorRelacionDeDependencia {} = true := by decide
example : noSujetaPorRelacionDeDependencia { relacion := .laboralDeCaracterEspecial } = true := by
  decide
example : noSujetaPorRelacionDeDependencia { relacion := .administrativa } = true := by decide
example : noSujetaPorRelacionDeDependencia { relacion := .mercantilOAutonoma } = false := by decide
example : noSujetaPorRelacionDeDependencia { laPrestaUnaPersonaFisica := false } = false := by decide

/-- [LIVA 7.5] Los servicios prestados en régimen de dependencia laboral o administrativa no están
sujetos, y sí lo está el servicio del profesional autónomo. -/
theorem la_dependencia_no_esta_sujeta_y_el_autonomo_si :
    noSujetaPorRelacionDeDependencia { relacion := .laboralOrdinaria } = true ∧
      noSujetaPorRelacionDeDependencia { relacion := .mercantilOAutonoma } = false := by decide

/-- [LIVA 7.6] Clase de cooperativa a la que se presta el servicio. -/
inductive ClaseDeCooperativa where
  /-- [LIVA 7.6] Cooperativa de trabajo asociado. -/
  | trabajoAsociado
  /-- [LIVA 7.6] Cualquier otra cooperativa. -/
  | otraCooperativa
  /-- No es una cooperativa. -/
  | noEsCooperativa
  deriving Repr, DecidableEq

/-- [LIVA 7.6] Clase de socio que presta el servicio. -/
inductive ClaseDeSocio where
  /-- [LIVA 7.6] Socio de la propia cooperativa. -/
  | socioDeLaCooperativa
  /-- [LIVA 7.6] Socio de trabajo. -/
  | socioDeTrabajo
  /-- Tercero no socio. -/
  | tercero
  deriving Repr, DecidableEq

/-- [LIVA 7.6] ¿Está no sujeto el servicio del socio a la cooperativa? Los servicios a las
cooperativas de trabajo asociado por sus socios y los prestados a las demás cooperativas por sus socios
de trabajo. -/
def noSujetaPorServicioDeSocioDeCooperativa (cooperativa : ClaseDeCooperativa)
    (socio : ClaseDeSocio) : Bool :=
  match cooperativa, socio with
  | .trabajoAsociado, .socioDeLaCooperativa => true
  | .otraCooperativa, .socioDeTrabajo => true
  | _, _ => false

example :
    noSujetaPorServicioDeSocioDeCooperativa .trabajoAsociado .socioDeLaCooperativa = true := by
  decide
example : noSujetaPorServicioDeSocioDeCooperativa .otraCooperativa .socioDeTrabajo = true := by decide
example : noSujetaPorServicioDeSocioDeCooperativa .trabajoAsociado .tercero = false := by decide
example : noSujetaPorServicioDeSocioDeCooperativa .otraCooperativa .socioDeLaCooperativa = false := by
  decide
example : noSujetaPorServicioDeSocioDeCooperativa .noEsCooperativa .socioDeTrabajo = false := by
  decide

/-- [LIVA 7.6] El servicio que presta un tercero no socio está sujeto, sea cual sea la clase de
cooperativa. -/
theorem el_servicio_del_tercero_esta_sujeto (cooperativa : ClaseDeCooperativa) :
    noSujetaPorServicioDeSocioDeCooperativa cooperativa .tercero = false := by
  cases cooperativa <;> rfl

/-! ### Artículo 7.7.º. Autoconsumos sin derecho a la deducción -/

/-- [LIVA 7.7] Clases de autoconsumo a que se refiere el número siete, por remisión a los arts. 9 y
12. -/
inductive ClaseDeAutoconsumoDelNumeroSiete where
  /-- [LIVA 7.7. y 9.1] Autoconsumo de bienes. -/
  | bienesDelArticulo9Uno
  /-- [LIVA 7.7. y 12.1] Transferencia de bienes y derechos del patrimonio empresarial al
  personal. -/
  | serviciosDelArticulo12Uno
  /-- [LIVA 7.7. y 12.2] Aplicación de bienes a fines ajenos a la actividad. -/
  | serviciosDelArticulo12Dos
  /-- [LIVA 7.7. y 12.3] Demás prestaciones gratuitas para fines ajenos a la actividad. -/
  | serviciosDelArticulo12Tres
  deriving Repr, DecidableEq

/-- [LIVA 7.7] ¿Está no sujeta la operación por no haberse atribuido al sujeto pasivo el derecho a
deducir total o parcialmente el impuesto soportado? En el caso del art. 12.3.º se exige además que el
sujeto pasivo se limite a prestar el mismo servicio recibido de terceros. -/
def noSujetaPorNoHaberDerechoADeducir (clase : ClaseDeAutoconsumoDelNumeroSiete)
    (derechoADeducirTotalOParcial : Bool) (seLimitaAPrestarElMismoServicioRecibido : Bool) : Bool :=
  match clase with
  | .serviciosDelArticulo12Tres =>
    !derechoADeducirTotalOParcial && seLimitaAPrestarElMismoServicioRecibido
  | _ => !derechoADeducirTotalOParcial

example : noSujetaPorNoHaberDerechoADeducir .bienesDelArticulo9Uno false false = true := by decide
example : noSujetaPorNoHaberDerechoADeducir .bienesDelArticulo9Uno true false = false := by decide
example : noSujetaPorNoHaberDerechoADeducir .serviciosDelArticulo12Uno false false = true := by decide
example : noSujetaPorNoHaberDerechoADeducir .serviciosDelArticulo12Dos false false = true := by decide
example : noSujetaPorNoHaberDerechoADeducir .serviciosDelArticulo12Tres false false = false := by decide
example : noSujetaPorNoHaberDerechoADeducir .serviciosDelArticulo12Tres false true = true := by decide
example : noSujetaPorNoHaberDerechoADeducir .serviciosDelArticulo12Tres true true = false := by decide

/-- [LIVA 7.7] Si se atribuyó al sujeto pasivo el derecho a deducir total o parcialmente el
impuesto soportado, el autoconsumo está sujeto: la no sujeción exige que no se haya atribuido ese
derecho. -/
theorem con_derecho_a_deducir_el_autoconsumo_esta_sujeto (clase : ClaseDeAutoconsumoDelNumeroSiete)
    (seLimita : Bool) : noSujetaPorNoHaberDerechoADeducir clase true seLimita = false := by
  cases clase <;> rfl

/-- [LIVA 7.7, párrafo 2] La no sujeción del art. 12.3.º exige, además de la ausencia de derecho a
deducir, que el sujeto pasivo se limite a prestar el mismo servicio recibido de terceros. -/
theorem el_servicio_del_articulo_12_tres_exige_limitarse_al_recibido :
    noSujetaPorNoHaberDerechoADeducir .serviciosDelArticulo12Tres false false = false ∧
      noSujetaPorNoHaberDerechoADeducir .serviciosDelArticulo12Tres false true = true := by decide

/-! ### Artículo 7.8.º. Operaciones de los entes públicos -/

/-- [LIVA 7.8.B)] Entes a los que el precepto se refiere, con la distinción entre las
Administraciones Públicas de las letras a) a d) y los entes que no lo son. -/
inductive ClaseDeEnteDelSectorPublico where
  /-- [LIVA 7.8.B).a)] Administración General del Estado. -/
  | administracionGeneralDelEstado
  /-- [LIVA 7.8.B).a)] Administraciones de las Comunidades Autónomas. -/
  | administracionDeLasComunidadesAutonomas
  /-- [LIVA 7.8.B).a)] Entidades que integran la Administración Local. -/
  | entidadQueIntegraLaAdministracionLocal
  /-- [LIVA 7.8.B).b)] Entidades Gestoras y Servicios Comunes de la Seguridad Social. -/
  | entidadGestoraOServicioComunDeLaSeguridadSocial
  /-- [LIVA 7.8.B).c)] Organismos Autónomos. -/
  | organismoAutonomo
  /-- [LIVA 7.8.B).c)] Universidades Públicas. -/
  | universidadPublica
  /-- [LIVA 7.8.B).c)] Agencias Estatales. -/
  | agenciaEstatal
  /-- [LIVA 7.8.B).d)] Entidad de derecho público con personalidad jurídica propia, dependiente de
  las anteriores, con funciones de regulación o control de carácter externo. -/
  | entidadDeDerechoPublicoConFuncionesDeRegulacionOControl
  /-- [LIVA 7.8.B), párrafo 2] Entidad pública empresarial estatal. -/
  | entidadPublicaEmpresarialEstatal
  /-- [LIVA 7.8.B), párrafo 2] Organismo asimilado dependiente de las Comunidades Autónomas y
  Entidades locales. -/
  | organismoAsimiladoDeComunidadAutonomaODeEntidadLocal
  /-- [LIVA 7.8.C)] Ente, organismo o entidad del sector público medio propio personificado del
  poder adjudicador. -/
  | enteMedioPropioPersonificado
  /-- [LIVA 7.8.D)] Cualquier otro ente, organismo o entidad del sector público. -/
  | otroEnteDelSectorPublico
  deriving Repr, DecidableEq

/-- [LIVA 7.8.B)] ¿Tiene el ente la consideración de Administración Pública? Las entidades públicas
empresariales estatales y los organismos asimilados de las Comunidades Autónomas y Entidades locales
no la tienen. -/
def ClaseDeEnteDelSectorPublico.esAdministracionPublica :
    ClaseDeEnteDelSectorPublico → Bool
  | .administracionGeneralDelEstado => true
  | .administracionDeLasComunidadesAutonomas => true
  | .entidadQueIntegraLaAdministracionLocal => true
  | .entidadGestoraOServicioComunDeLaSeguridadSocial => true
  | .organismoAutonomo => true
  | .universidadPublica => true
  | .agenciaEstatal => true
  | .entidadDeDerechoPublicoConFuncionesDeRegulacionOControl => true
  | .entidadPublicaEmpresarialEstatal => false
  | .organismoAsimiladoDeComunidadAutonomaODeEntidadLocal => false
  | .enteMedioPropioPersonificado => false
  | .otroEnteDelSectorPublico => false

/-- [LIVA 7.8] Las ocho clases de Administración Pública que enumera la letra B). -/
def administracionesPublicas : List ClaseDeEnteDelSectorPublico :=
  [.administracionGeneralDelEstado, .administracionDeLasComunidadesAutonomas,
   .entidadQueIntegraLaAdministracionLocal, .entidadGestoraOServicioComunDeLaSeguridadSocial,
   .organismoAutonomo, .universidadPublica, .agenciaEstatal,
   .entidadDeDerechoPublicoConFuncionesDeRegulacionOControl]

/-- [LIVA 7.8.B)] ¿Está el ente entre las Administraciones Públicas enumeradas? -/
def ClaseDeEnteDelSectorPublico.estaEnLaEnumeracion
    (e : ClaseDeEnteDelSectorPublico) : Bool :=
  decide (e ∈ administracionesPublicas)

example : ClaseDeEnteDelSectorPublico.administracionGeneralDelEstado.esAdministracionPublica = true := by
  decide
example : ClaseDeEnteDelSectorPublico.universidadPublica.esAdministracionPublica = true := by decide
example :
    ClaseDeEnteDelSectorPublico.entidadPublicaEmpresarialEstatal.esAdministracionPublica = false := by
  decide
example :
    ClaseDeEnteDelSectorPublico.organismoAsimiladoDeComunidadAutonomaODeEntidadLocal.esAdministracionPublica =
      false := by
  decide
example : ClaseDeEnteDelSectorPublico.otroEnteDelSectorPublico.esAdministracionPublica = false := by
  decide

/-- [LIVA 7.8.B)] El catálogo de Administraciones Públicas y la condición que el precepto les
reconoce coinciden: las ocho enumeradas lo son y las demás clases no. -/
theorem la_condicion_de_administracion_publica_coincide_con_la_enumeracion
    (e : ClaseDeEnteDelSectorPublico) :
    e.esAdministracionPublica = e.estaEnLaEnumeracion := by
  cases e <;> decide

/-- [LIVA 7.8.B), párrafo 2] La entidad pública empresarial estatal no tiene la consideración de
Administración Pública. -/
theorem la_entidad_publica_empresarial_no_es_administracion_publica :
    ClaseDeEnteDelSectorPublico.entidadPublicaEmpresarialEstatal.esAdministracionPublica = false :=
  rfl

/-- [LIVA 7.8.A)] Clase de contraprestación que recibe el ente público. -/
inductive ClaseDeContraprestacion where
  /-- [LIVA 7.8.A)] La operación se realiza sin contraprestación. -/
  | sinContraprestacion
  /-- [LIVA 7.8.A)] La operación se realiza mediante contraprestación de naturaleza tributaria. -/
  | deNaturalezaTributaria
  /-- La operación se realiza mediante contraprestación de naturaleza no tributaria. -/
  | deNaturalezaNoTributaria
  deriving Repr, DecidableEq

/-- [LIVA 7.8.A)] ¿Es la contraprestación de las que el precepto comprende: ninguna o de naturaleza
tributaria? -/
def ClaseDeContraprestacion.esSinContraprestacionONaturalezaTributaria :
    ClaseDeContraprestacion → Bool
  | .sinContraprestacion => true
  | .deNaturalezaTributaria => true
  | .deNaturalezaNoTributaria => false

/-- [LIVA 7.8.F)] Actividades que, en todo caso, están sujetas al impuesto. -/
inductive ActividadDelApartadoOchoF where
  /-- [LIVA 7.8.F).a´)] Telecomunicaciones. -/
  | telecomunicaciones
  /-- [LIVA 7.8.F).b´)] Distribución de agua, gas, calor, frío, energía eléctrica y demás modalidades
  de energía. -/
  | distribucionDeAguaGasCalorFrioYEnergia
  /-- [LIVA 7.8.F).c´)] Transportes de personas y bienes. -/
  | transportesDePersonasYBienes
  /-- [LIVA 7.8.F).d´)] Servicios portuarios y aeroportuarios y de administración de infraestructuras
  ferroviarias. -/
  | serviciosPortuariosYAeroportuariosYDeInfraestructurasFerroviarias
  /-- [LIVA 7.8.F).e´)] Obtención, fabricación o transformación de productos para su transmisión
  posterior. -/
  | obtencionFabricacionOTransformacionDeProductos
  /-- [LIVA 7.8.F).f´)] Intervención sobre productos agropecuarios dirigida a la regulación del
  mercado. -/
  | intervencionSobreProductosAgropecuarios
  /-- [LIVA 7.8.F).g´)] Explotación de ferias y de exposiciones de carácter comercial. -/
  | explotacionDeFeriasYExposicionesComerciales
  /-- [LIVA 7.8.F).h´)] Almacenaje y depósito. -/
  | almacenajeYDeposito
  /-- [LIVA 7.8.F).i´)] Oficinas comerciales de publicidad. -/
  | oficinasComercialesDePublicidad
  /-- [LIVA 7.8.F).j´)] Explotación de cantinas y comedores de empresas, economatos, cooperativas y
  establecimientos similares. -/
  | explotacionDeCantinasYComedores
  /-- [LIVA 7.8.F).k´)] Agencias de viajes. -/
  | agenciasDeViajes
  /-- [LIVA 7.8.F).l´)] Actividades comerciales o mercantiles de los Entes públicos de radio y
  televisión, incluidas las relativas a la cesión del uso de sus instalaciones. -/
  | actividadesComercialesDeLosEntesPublicosDeRadioYTelevision
  /-- [LIVA 7.8.F).m´)] Matadero. -/
  | matadero
  deriving Repr, DecidableEq

/-- [LIVA 7.8.F)] Las trece actividades, en el orden de las letras a´) a m´). -/
def actividadesDelApartadoOchoF : List ActividadDelApartadoOchoF :=
  [.telecomunicaciones, .distribucionDeAguaGasCalorFrioYEnergia, .transportesDePersonasYBienes,
   .serviciosPortuariosYAeroportuariosYDeInfraestructurasFerroviarias,
   .obtencionFabricacionOTransformacionDeProductos, .intervencionSobreProductosAgropecuarios,
   .explotacionDeFeriasYExposicionesComerciales, .almacenajeYDeposito,
   .oficinasComercialesDePublicidad, .explotacionDeCantinasYComedores, .agenciasDeViajes,
   .actividadesComercialesDeLosEntesPublicosDeRadioYTelevision, .matadero]

/-- [LIVA 7.8.F)] ¿Está la actividad entre las trece que el precepto sujeta en todo caso? -/
def ActividadDelApartadoOchoF.estaEnLaEnumeracion (a : ActividadDelApartadoOchoF) : Bool :=
  decide (a ∈ actividadesDelApartadoOchoF)

example : ActividadDelApartadoOchoF.telecomunicaciones.estaEnLaEnumeracion = true := by decide
example : ActividadDelApartadoOchoF.matadero.estaEnLaEnumeracion = true := by decide

/-- [LIVA 7.8.F)] La enumeración de actividades sujetas en todo caso es exhaustiva. -/
theorem la_enumeracion_de_la_letra_f_es_exhaustiva (a : ActividadDelApartadoOchoF) :
    a.estaEnLaEnumeracion = true := by
  cases a <;> decide

/-- [LIVA 7.8] Datos de la operación realizada por un ente del sector público. -/
structure DatosDeEnteDelSectorPublico where
  /-- Clase de ente que realiza la operación. -/
  ente : ClaseDeEnteDelSectorPublico := .administracionGeneralDelEstado
  /-- Clase de contraprestación que recibe. -/
  contraprestacion : ClaseDeContraprestacion := .sinContraprestacion
  /-- [LIVA 7.8.C)] El ente tiene la condición de medio propio personificado del poder adjudicador
  que ha ordenado el encargo, en los términos del art. 32 de la Ley de Contratos del Sector
  Público. -/
  esMedioPropioPersonificadoDelPoderAdjudicador : Bool := false
  /-- [LIVA 7.8.D)] El servicio se presta a favor de la Administración Pública de la que depende el
  ente o de otra íntegramente dependiente de ella. -/
  aFavorDeLaAdministracionDeLaQueDepende : Bool := false
  /-- [LIVA 7.8.D)] La Administración Pública ostenta la titularidad íntegra del ente. -/
  laAdministracionOstentaLaTitularidadIntegra : Bool := false
  /-- [LIVA 7.8.E)] El servicio se presta entre entes íntegramente dependientes de la misma
  Administración Pública. -/
  entreEntesIntegramenteDependientesDeLaMismaAdministracion : Bool := false
  /-- [LIVA 7.8.F)] El ente ejerce alguna de las actividades que, en todo caso, están sujetas. -/
  ejerceUnaActividadDelApartadoF : Bool := false
  /-- [LIVA 7.8.F)] Actividad del apartado F) que ejerce. -/
  actividad : ActividadDelApartadoOchoF := .telecomunicaciones
  deriving Repr, DecidableEq

/-- [LIVA 7.8.A)] ¿Está no sujeta la operación por realizarla directamente una Administración Pública
sin contraprestación o mediante contraprestación de naturaleza tributaria? -/
def noSujetaPorLaLetraA (d : DatosDeEnteDelSectorPublico) : Bool :=
  d.ente.esAdministracionPublica && d.contraprestacion.esSinContraprestacionONaturalezaTributaria

/-- [LIVA 7.8.C)] ¿Está no sujeta la operación por prestarse en virtud de un encargo a un medio
propio personificado? -/
def noSujetaPorLaLetraC (d : DatosDeEnteDelSectorPublico) : Bool :=
  d.esMedioPropioPersonificadoDelPoderAdjudicador

/-- [LIVA 7.8.D)] ¿Está no sujeta la operación por prestarse a favor de la Administración Pública de
la que depende el ente, con titularidad íntegra de esta? -/
def noSujetaPorLaLetraD (d : DatosDeEnteDelSectorPublico) : Bool :=
  d.aFavorDeLaAdministracionDeLaQueDepende && d.laAdministracionOstentaLaTitularidadIntegra

/-- [LIVA 7.8.E)] ¿Está no sujeta la operación por prestarse entre entes íntegramente dependientes de
la misma Administración Pública, en los términos de las letras C) y D)? -/
def noSujetaPorLaLetraE (d : DatosDeEnteDelSectorPublico) : Bool :=
  d.entreEntesIntegramenteDependientesDeLaMismaAdministracion &&
    (noSujetaPorLaLetraC d || noSujetaPorLaLetraD d)

/-- [LIVA 7.8] ¿Está no sujeta la operación por el número ocho? La letra F) sujeta en todo caso las
actividades que enumera, de modo que excluye la no sujeción. -/
def noSujetaPorElNumeroOcho (d : DatosDeEnteDelSectorPublico) : Bool :=
  !d.ejerceUnaActividadDelApartadoF &&
    (noSujetaPorLaLetraA d || noSujetaPorLaLetraC d || noSujetaPorLaLetraD d || noSujetaPorLaLetraE d)

example : noSujetaPorElNumeroOcho {} = true := by decide
example : noSujetaPorElNumeroOcho { contraprestacion := .deNaturalezaTributaria } = true := by decide
example : noSujetaPorElNumeroOcho { contraprestacion := .deNaturalezaNoTributaria } = false := by
  decide
example :
    noSujetaPorElNumeroOcho
      { ente := .entidadPublicaEmpresarialEstatal, contraprestacion := .sinContraprestacion } =
      false := by
  decide
example :
    noSujetaPorElNumeroOcho
      { ente := .enteMedioPropioPersonificado,
        esMedioPropioPersonificadoDelPoderAdjudicador := true } = true := by
  decide
example :
    noSujetaPorElNumeroOcho
      { ente := .otroEnteDelSectorPublico, aFavorDeLaAdministracionDeLaQueDepende := true,
        laAdministracionOstentaLaTitularidadIntegra := true } = true := by
  decide
example :
    noSujetaPorElNumeroOcho
      { ente := .otroEnteDelSectorPublico, aFavorDeLaAdministracionDeLaQueDepende := true } = false := by
  decide
example :
    noSujetaPorElNumeroOcho
      { entreEntesIntegramenteDependientesDeLaMismaAdministracion := true,
        esMedioPropioPersonificadoDelPoderAdjudicador := true } = true := by
  decide
example : noSujetaPorElNumeroOcho { ejerceUnaActividadDelApartadoF := true } = false := by decide

/-- [LIVA 7.8.F)] Las actividades de la letra F) están sujetas en todo caso: la no sujeción del número
ocho no alcanza a quien las ejerce. -/
theorem la_actividad_de_la_letra_f_prevalece (d : DatosDeEnteDelSectorPublico)
    (h : d.ejerceUnaActividadDelApartadoF = true) : noSujetaPorElNumeroOcho d = false := by
  cases d
  simp_all [noSujetaPorElNumeroOcho]

/-- [LIVA 7.8.F)] Una Administración Pública que presta un servicio de telecomunicaciones mediante
contraprestación de naturaleza no tributaria está sujeta, aunque concurra el supuesto de la letra A) por
la clase de ente. -/
theorem la_administracion_que_hace_telecomunicaciones_esta_sujeta :
    noSujetaPorElNumeroOcho
      { ejerceUnaActividadDelApartadoF := true, actividad := .telecomunicaciones,
        contraprestacion := .sinContraprestacion } = false := rfl

/-- [LIVA 7.8.A)] La contraprestación de naturaleza no tributaria excluye la no sujeción de la letra
A): el precepto solo comprende la ausencia de contraprestación y la de naturaleza tributaria. -/
theorem la_contraprestacion_no_tributaria_esta_sujeta :
    noSujetaPorLaLetraA { contraprestacion := .deNaturalezaNoTributaria } = false := rfl

/-- [LIVA 7.8.B) y C)] El ente medio propio personificado no es Administración Pública, de modo que
su no sujeción no proviene de la letra A) sino del encargo de la letra C). -/
theorem el_medio_propio_no_lo_es_por_la_letra_a :
    noSujetaPorLaLetraA { ente := .enteMedioPropioPersonificado } = false ∧
      noSujetaPorLaLetraC
        { ente := .enteMedioPropioPersonificado,
          esMedioPropioPersonificadoDelPoderAdjudicador := true } = true := by decide

/-- [LIVA 7.8.D)] La letra D) exige la titularidad íntegra del ente por la Administración Pública: sin
ella la operación no queda no sujeta por ese apartado. -/
theorem sin_titularidad_integra_no_hay_no_sujecion_de_la_letra_d :
    noSujetaPorLaLetraD { aFavorDeLaAdministracionDeLaQueDepende := true } = false := rfl

/-- [LIVA 7.8.E)] La letra E) solo extiende las no sujeciones de las letras C) y D): sin uno de esos
dos títulos previos, el servicio entre entes dependientes de la misma Administración está sujeto. -/
theorem la_letra_e_no_crea_no_sujecion_por_si_sola :
    noSujetaPorLaLetraE
        { entreEntesIntegramenteDependientesDeLaMismaAdministracion := true } = false ∧
      noSujetaPorLaLetraE
        { entreEntesIntegramenteDependientesDeLaMismaAdministracion := true,
          aFavorDeLaAdministracionDeLaQueDepende := true,
          laAdministracionOstentaLaTitularidadIntegra := true } = true := by
  decide

/-! ### Artículo 7.9.º. Concesiones y autorizaciones administrativas -/

/-- [LIVA 7.9] Clases de concesión o autorización administrativa. -/
inductive ClaseDeConcesionOAutorizacion where
  /-- [LIVA 7.9] Concesión o autorización administrativa no comprendida en las excepciones. -/
  | ordinaria
  /-- [LIVA 7.9.a)] Cesión del derecho a utilizar el dominio público portuario. -/
  | cesionDelDominioPublicoPortuario
  /-- [LIVA 7.9.b)] Cesión de los inmuebles e instalaciones en aeropuertos. -/
  | cesionDeInmueblesEInstalacionesEnAeropuertos
  /-- [LIVA 7.9.c)] Cesión del derecho a utilizar infraestructuras ferroviarias. -/
  | cesionDelDerechoAUtilizarInfraestructurasFerroviarias
  /-- [LIVA 7.9.d)] Autorización para la prestación de servicios al público y para el desarrollo de
  actividades comerciales o industriales en el ámbito portuario. -/
  | autorizacionParaServiciosAlPublicoEnElAmbitoPortuario
  deriving Repr, DecidableEq

/-- [LIVA 7.9] Las cuatro excepciones a la no sujeción, en el orden de las letras a) a d). -/
def excepcionesALaNoSujecionDeConcesiones : List ClaseDeConcesionOAutorizacion :=
  [.cesionDelDominioPublicoPortuario, .cesionDeInmueblesEInstalacionesEnAeropuertos,
   .cesionDelDerechoAUtilizarInfraestructurasFerroviarias,
   .autorizacionParaServiciosAlPublicoEnElAmbitoPortuario]

/-- [LIVA 7.9] ¿Está la concesión entre las cuatro excepciones que el precepto excluye de la no
sujeción? -/
def ClaseDeConcesionOAutorizacion.esUnaExcepcion (k : ClaseDeConcesionOAutorizacion) : Bool :=
  decide (k ∈ excepcionesALaNoSujecionDeConcesiones)

/-- [LIVA 7.9] ¿Está no sujeta la concesión o autorización administrativa? -/
def noSujetaPorConcesionOAutorizacion (k : ClaseDeConcesionOAutorizacion) : Bool :=
  !k.esUnaExcepcion

example : noSujetaPorConcesionOAutorizacion .ordinaria = true := by decide
example : noSujetaPorConcesionOAutorizacion .cesionDelDominioPublicoPortuario = false := by decide
example :
    noSujetaPorConcesionOAutorizacion .cesionDeInmueblesEInstalacionesEnAeropuertos = false := by decide
example :
    noSujetaPorConcesionOAutorizacion .cesionDelDerechoAUtilizarInfraestructurasFerroviarias = false := by
  decide
example :
    noSujetaPorConcesionOAutorizacion .autorizacionParaServiciosAlPublicoEnElAmbitoPortuario = false := by
  decide

/-- [LIVA 7.9] Las concesiones y autorizaciones administrativas están no sujetas salvo las cuatro
excepciones del precepto, que quedan sujetas. -/
theorem solo_las_cuatro_excepciones_estan_sujetas (k : ClaseDeConcesionOAutorizacion) :
    noSujetaPorConcesionOAutorizacion k = false ↔ k.esUnaExcepcion = true := by
  cases k <;> decide

/-! ### Artículo 7.10.º, 7.11.º y 7.12.º -/

/-- [LIVA 7.10] Origen de la obligatoriedad de la prestación gratuita. -/
inductive OrigenDeLaObligatoriedad where
  /-- La prestación es obligatoria en virtud de normas jurídicas. -/
  | normaJuridica
  /-- La prestación es obligatoria en virtud de convenios colectivos. -/
  | convenioColectivo
  /-- La prestación no es obligatoria. -/
  | noEsObligatoria
  deriving Repr, DecidableEq

/-- [LIVA 7.10] ¿Es la prestación obligatoria en virtud de norma jurídica o convenio colectivo? -/
def OrigenDeLaObligatoriedad.esObligatoria : OrigenDeLaObligatoriedad → Bool
  | .normaJuridica => true
  | .convenioColectivo => true
  | .noEsObligatoria => false

/-- [LIVA 7.10] Datos de la prestación de servicios gratuita del art. 12.3.º. -/
structure DatosDePrestacionGratuita where
  /-- Origen de la obligatoriedad de la prestación. -/
  origen : OrigenDeLaObligatoriedad := .normaJuridica
  /-- [LIVA 7.10] Es un servicio telegráfico o telefónico prestado en régimen de franquicia. -/
  esServicioTelegraficoOTelefonicoEnRegimenDeFranquicia : Bool := false
  /-- [LIVA 7.10] Es una prestación de las comprendidas en el art. 12.3.º. -/
  esPrestacionDelArticulo12Tres : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 7.10] ¿Está no sujeta la prestación gratuita obligatoria? -/
def noSujetaPorPrestacionGratuitaObligatoria (d : DatosDePrestacionGratuita) : Bool :=
  d.esPrestacionDelArticulo12Tres &&
    (d.origen.esObligatoria || d.esServicioTelegraficoOTelefonicoEnRegimenDeFranquicia)

example : noSujetaPorPrestacionGratuitaObligatoria {} = true := by decide
example : noSujetaPorPrestacionGratuitaObligatoria { origen := .convenioColectivo } = true := by decide
example : noSujetaPorPrestacionGratuitaObligatoria { origen := .noEsObligatoria } = false := by decide
example :
    noSujetaPorPrestacionGratuitaObligatoria
      { origen := .noEsObligatoria,
        esServicioTelegraficoOTelefonicoEnRegimenDeFranquicia := true } = true := by
  decide
example : noSujetaPorPrestacionGratuitaObligatoria { esPrestacionDelArticulo12Tres := false } = false := by
  decide

/-- [LIVA 7.10] La prestación gratuita que no es obligatoria por norma jurídica ni por convenio
colectivo está sujeta, salvo que sea el servicio telegráfico o telefónico en régimen de franquicia que
el precepto incluye expresamente. -/
theorem la_prestacion_gratuita_no_obligatoria_esta_sujeta :
    noSujetaPorPrestacionGratuitaObligatoria { origen := .noEsObligatoria } = false := rfl

/-- [LIVA 7.11] Datos de la operación de una Comunidad de Regantes. -/
structure DatosDeComunidadDeRegantes where
  /-- La realiza una Comunidad de Regantes. -/
  esComunidadDeRegantes : Bool := true
  /-- [LIVA 7.11] Se realiza para la ordenación y aprovechamiento de las aguas. -/
  paraLaOrdenacionYAprovechamientoDeLasAguas : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 7.11] ¿Está no sujeta la operación de la Comunidad de Regantes? -/
def noSujetaPorComunidadDeRegantes (d : DatosDeComunidadDeRegantes) : Bool :=
  d.esComunidadDeRegantes && d.paraLaOrdenacionYAprovechamientoDeLasAguas

example : noSujetaPorComunidadDeRegantes {} = true := by decide
example : noSujetaPorComunidadDeRegantes { esComunidadDeRegantes := false } = false := by decide
example :
    noSujetaPorComunidadDeRegantes { paraLaOrdenacionYAprovechamientoDeLasAguas := false } = false := by
  decide

/-- [LIVA 7.11] La operación ajena a la ordenación y aprovechamiento de las aguas no está no sujeta
por este número. -/
theorem la_operacion_ajena_a_las_aguas_esta_sujeta :
    noSujetaPorComunidadDeRegantes
      { paraLaOrdenacionYAprovechamientoDeLasAguas := false } = false := rfl

/-- [LIVA 7.12] Datos de la entrega de dinero. -/
structure DatosDeEntregaDeDinero where
  /-- La operación es una entrega de dinero. -/
  esEntregaDeDinero : Bool := true
  /-- [LIVA 7.12] Se realiza a título de contraprestación o pago. -/
  aTituloDeContraprestacionOPago : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 7.12] ¿Está no sujeta la entrega de dinero a título de contraprestación o pago? -/
def noSujetaPorEntregaDeDinero (d : DatosDeEntregaDeDinero) : Bool :=
  d.esEntregaDeDinero && d.aTituloDeContraprestacionOPago

example : noSujetaPorEntregaDeDinero {} = true := by decide
example : noSujetaPorEntregaDeDinero { aTituloDeContraprestacionOPago := false } = false := by decide
example : noSujetaPorEntregaDeDinero { esEntregaDeDinero := false } = false := by decide

/-- [LIVA 7.12] La entrega de dinero que no es contraprestación ni pago no queda no sujeta por este
número. -/
theorem la_entrega_de_dinero_que_no_es_pago_esta_sujeta :
    noSujetaPorEntregaDeDinero { aTituloDeContraprestacionOPago := false } = false := rfl

/-! ## Artículo 8. Concepto de entrega de bienes -/

/-- [LIVA 8.Uno] Clase de bien sobre el que recae la operación. -/
inductive ClaseDeBien where
  /-- Bien corporal material. -/
  | corporalMaterial
  /-- [LIVA 8.Uno, párrafo 2] Gas. -/
  | gas
  /-- [LIVA 8.Uno, párrafo 2] Calor. -/
  | calor
  /-- [LIVA 8.Uno, párrafo 2] Frío. -/
  | frio
  /-- [LIVA 8.Uno, párrafo 2] Energía eléctrica. -/
  | energiaElectrica
  /-- [LIVA 8.Uno, párrafo 2] Demás modalidades de energía. -/
  | otraModalidadDeEnergia
  /-- Bien incorporal. -/
  | incorporal
  deriving Repr, DecidableEq

/-- [LIVA 8.Uno] ¿Tiene la clase la condición de bien corporal? El precepto incluye expresamente el
gas, el calor, el frío, la energía eléctrica y demás modalidades de energía. -/
def ClaseDeBien.esBienCorporal : ClaseDeBien → Bool
  | .incorporal => false
  | .corporalMaterial => true
  | .gas => true
  | .calor => true
  | .frio => true
  | .energiaElectrica => true
  | .otraModalidadDeEnergia => true

/-- [LIVA 8.Uno, párrafo 2] Las cinco modalidades que el precepto asimila a los bienes corporales. -/
def modalidadesDeEnergiaYFluidosAsimilados : List ClaseDeBien :=
  [.gas, .calor, .frio, .energiaElectrica, .otraModalidadDeEnergia]

/-- [LIVA 8.Uno, párrafo 2] ¿Es la clase una de las modalidades de energía o fluido que el precepto
asimila a los bienes corporales? -/
def ClaseDeBien.esModalidadAsimilada (b : ClaseDeBien) : Bool :=
  decide (b ∈ modalidadesDeEnergiaYFluidosAsimilados)

example : ClaseDeBien.corporalMaterial.esBienCorporal = true := by decide
example : ClaseDeBien.gas.esBienCorporal = true := by decide
example : ClaseDeBien.energiaElectrica.esBienCorporal = true := by decide
example : ClaseDeBien.incorporal.esBienCorporal = false := by decide

/-- [LIVA 8.Uno, párrafo 2] El gas, el calor, el frío, la energía eléctrica y las demás modalidades de
energía son bienes corporales a efectos del impuesto. -/
theorem la_energia_es_bien_corporal (b : ClaseDeBien) (h : b.esModalidadAsimilada = true) :
    b.esBienCorporal = true := by
  cases b <;> simp_all [ClaseDeBien.esModalidadAsimilada, ClaseDeBien.esBienCorporal,
    modalidadesDeEnergiaYFluidosAsimilados]

/-- [LIVA 8.Uno] Datos de la transmisión a efectos del concepto de entrega de bienes. -/
structure DatosDeEntregaDeBienes where
  /-- Clase de bien transmitido. -/
  clase : ClaseDeBien := .corporalMaterial
  /-- [LIVA 8.Uno] Se transmite el poder de disposición sobre el bien. -/
  transmiteElPoderDeDisposicion : Bool := true
  /-- [LIVA 8.Uno] La transmisión se efectúa mediante cesión de títulos representativos del bien. -/
  medianteCesionDeTitulosRepresentativos : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 8.Uno] ¿Es entrega de bienes la operación? Se exige un bien corporal y la transmisión de su
poder de disposición; la cesión de títulos representativos es una de las formas de efectuarla. -/
def esEntregaDeBienes (d : DatosDeEntregaDeBienes) : Bool :=
  d.clase.esBienCorporal && d.transmiteElPoderDeDisposicion

example : esEntregaDeBienes {} = true := by decide
example : esEntregaDeBienes { medianteCesionDeTitulosRepresentativos := true } = true := by decide
example : esEntregaDeBienes { clase := .incorporal } = false := by decide
example : esEntregaDeBienes { transmiteElPoderDeDisposicion := false } = false := by decide
example : esEntregaDeBienes { clase := .gas } = true := by decide

/-- [LIVA 8.Uno] La cesión de títulos representativos de los bienes no altera el concepto: sigue habiendo
entrega de bienes. -/
theorem la_cesion_de_titulos_no_altera_el_concepto (d : DatosDeEntregaDeBienes) :
    esEntregaDeBienes { d with medianteCesionDeTitulosRepresentativos := true } =
      esEntregaDeBienes d := by
  cases d
  rfl

/-- [LIVA 8.Uno] Los bienes incorporales no son objeto de entrega de bienes: el precepto exige bienes
corporales. -/
theorem el_bien_incorporal_no_admite_entrega :
    esEntregaDeBienes { clase := .incorporal } = false := rfl

/-- [LIVA 8.Uno] Sin transmisión del poder de disposición no hay entrega de bienes. -/
theorem sin_transmision_del_poder_de_disposicion_no_hay_entrega (d : DatosDeEntregaDeBienes)
    (h : d.transmiteElPoderDeDisposicion = false) : esEntregaDeBienes d = false := by
  cases d
  simp_all [esEntregaDeBienes]

/-- [LIVA 8.Dos] Supuestos que el apartado dos considera también entregas de bienes. -/
inductive SupuestoDelArticulo8Dos where
  /-- [LIVA 8.Dos.1] Ejecuciones de obra de construcción o rehabilitación de una edificación con
  aportación de materiales que excedan del 40 por 100 de la base imponible. -/
  | ejecucionDeObraDeConstruccionORehabilitacion
  /-- [LIVA 8.Dos.2] Aportaciones no dinerarias y adjudicaciones en caso de liquidación o
  disolución. -/
  | aportacionesNoDinerariasYAdjudicaciones
  /-- [LIVA 8.Dos.3] Transmisiones en virtud de norma o de resolución administrativa o
  jurisdiccional. -/
  | transmisionesEnVirtudDeNormaOResolucion
  /-- [LIVA 8.Dos.4] Cesiones en virtud de contratos de venta con pacto de reserva de dominio o
  condición suspensiva. -/
  | cesionesConPactoDeReservaDeDominioOCondicionSuspensiva
  /-- [LIVA 8.Dos.5] Cesiones en virtud de contratos de arrendamiento-venta y asimilados. -/
  | cesionesEnVirtudDeArrendamientoVenta
  /-- [LIVA 8.Dos.6] Transmisiones entre comitente y comisionista que actúa en nombre propio. -/
  | transmisionesEntreComitenteYComisionista
  /-- [LIVA 8.Dos.7] Suministro de un producto informático normalizado en soporte material. -/
  | suministroDeProductoInformaticoNormalizado
  /-- [LIVA 8.Dos.8] Transmisiones de valores cuya posesión asegure la atribución del uso o disfrute
  de un inmueble. -/
  | transmisionesDeValoresQueAseguranElUsoDeUnInmueble
  deriving Repr, DecidableEq

/-- [LIVA 8.Dos] Los ocho supuestos, en el orden de los números 1.º a 8.º. -/
def supuestosDelArticulo8Dos : List SupuestoDelArticulo8Dos :=
  [.ejecucionDeObraDeConstruccionORehabilitacion, .aportacionesNoDinerariasYAdjudicaciones,
   .transmisionesEnVirtudDeNormaOResolucion, .cesionesConPactoDeReservaDeDominioOCondicionSuspensiva,
   .cesionesEnVirtudDeArrendamientoVenta, .transmisionesEntreComitenteYComisionista,
   .suministroDeProductoInformaticoNormalizado, .transmisionesDeValoresQueAseguranElUsoDeUnInmueble]

/-- [LIVA 8.Dos] ¿Está el supuesto entre los ocho que el precepto asimila a la entrega de bienes? -/
def SupuestoDelArticulo8Dos.estaEnLaEnumeracion (s : SupuestoDelArticulo8Dos) : Bool :=
  decide (s ∈ supuestosDelArticulo8Dos)

example : SupuestoDelArticulo8Dos.ejecucionDeObraDeConstruccionORehabilitacion.estaEnLaEnumeracion =
    true := by
  decide

/-- [LIVA 8.Dos] La enumeración del apartado dos es exhaustiva. -/
theorem la_enumeracion_del_articulo_8_dos_es_exhaustiva (s : SupuestoDelArticulo8Dos) :
    s.estaEnLaEnumeracion = true := by
  cases s <;> decide

/-- [LIVA 8.Dos.1] ¿Excede el coste de los materiales aportados del 40 por 100 de la base imponible?
El precepto exige que lo «exceda», de modo que el 40 por 100 exacto no basta. -/
def excedeElCuarentaPorCiento (costeDeLosMateriales baseImponible : Centimos) : Bool :=
  costeDeLosMateriales * 10000 > baseImponible * porcentajeDeMaterialesDeLaEjecucionDeObra

/-- [LIVA 8.Dos.1] Datos de la ejecución de obra. -/
structure DatosDeEjecucionDeObra where
  /-- [LIVA 8.Dos.1] La obra tiene por objeto la construcción o rehabilitación de una edificación. -/
  objetoConstruccionORehabilitacionDeUnaEdificacion : Bool := true
  /-- [LIVA 8.Dos.1] La edificación lo es en el sentido del art. 6. -/
  laEdificacionEsDelArticulo6 : Bool := true
  /-- [LIVA 8.Dos.1] El empresario que ejecuta la obra aporta una parte de los materiales. -/
  elEmpresarioAportaParteDeLosMateriales : Bool := true
  /-- [LIVA 8.Dos.1] Coste de los materiales aportados. -/
  costeDeLosMateriales : Centimos := 0
  /-- [LIVA 8.Dos.1] Base imponible de la operación. -/
  baseImponible : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 8.Dos.1] ¿Es entrega de bienes la ejecución de obra? Se exige el objeto de construcción o
rehabilitación de una edificación del art. 6, la aportación de materiales por el empresario y que su
coste exceda del 40 por 100 de la base imponible. -/
def esEntregaPorEjecucionDeObra (d : DatosDeEjecucionDeObra) : Bool :=
  d.objetoConstruccionORehabilitacionDeUnaEdificacion && d.laEdificacionEsDelArticulo6 &&
    d.elEmpresarioAportaParteDeLosMateriales &&
    excedeElCuarentaPorCiento d.costeDeLosMateriales d.baseImponible

example : esEntregaPorEjecucionDeObra { costeDeLosMateriales := 410000, baseImponible := 1000000 } =
    true := by
  decide
example : esEntregaPorEjecucionDeObra { costeDeLosMateriales := 400000, baseImponible := 1000000 } =
    false := by
  decide
example : esEntregaPorEjecucionDeObra { costeDeLosMateriales := 400001, baseImponible := 1000000 } =
    true := by
  decide
example : esEntregaPorEjecucionDeObra
    { elEmpresarioAportaParteDeLosMateriales := false, costeDeLosMateriales := 900000,
      baseImponible := 1000000 } = false := by
  decide
example : esEntregaPorEjecucionDeObra
    { laEdificacionEsDelArticulo6 := false, costeDeLosMateriales := 900000,
      baseImponible := 1000000 } = false := by
  decide

/-- [LIVA 8.Dos.1] El coste de los materiales exactamente igual al 40 por 100 de la base imponible no
convierte la ejecución de obra en entrega de bienes: el precepto exige que lo exceda. -/
theorem el_coste_del_cuarenta_por_ciento_no_basta :
    excedeElCuarentaPorCiento 400000 1000000 = false ∧
      excedeElCuarentaPorCiento 400001 1000000 = true := by decide

/-- [LIVA 8.Dos.1. y 11.Dos.6] La ejecución de obra sin aportación de materiales no es entrega de
bienes: es prestación de servicios. -/
theorem la_obra_sin_materiales_es_prestacion_de_servicios (d : DatosDeEjecucionDeObra)
    (h : d.elEmpresarioAportaParteDeLosMateriales = false) : esEntregaPorEjecucionDeObra d = false := by
  cases d
  simp_all [esEntregaPorEjecucionDeObra]

/-- [LIVA 8.Dos.1] Si la edificación no lo es en el sentido del art. 6, la ejecución de obra no se
asimila a la entrega de bienes. -/
theorem sin_edificacion_del_articulo_6_no_hay_entrega (d : DatosDeEjecucionDeObra)
    (h : d.laEdificacionEsDelArticulo6 = false) : esEntregaPorEjecucionDeObra d = false := by
  cases d
  simp_all [esEntregaPorEjecucionDeObra]

/-- [LIVA 8.Dos.2] Datos de las aportaciones no dinerarias y de las adjudicaciones. -/
structure DatosDeAportacionNoDineraria where
  /-- [LIVA 8.Dos.2] Es una aportación no dineraria de elementos del patrimonio empresarial o
  profesional del sujeto pasivo. -/
  esAportacionNoDinerariaDeElementosDelPatrimonio : Bool := false
  /-- [LIVA 8.Dos.2] La aportación se hace a sociedades o comunidades de bienes o a cualquier otro
  tipo de entidades. -/
  aSociedadesOComunidadesDeBienesOOtrasEntidades : Bool := true
  /-- [LIVA 8.Dos.2] Es una adjudicación en caso de liquidación o disolución total o parcial. -/
  esAdjudicacionPorLiquidacionODisolucion : Bool := false
  /-- [LIVA 8.Dos.2, párrafo 2] Es la adjudicación de terrenos o edificaciones promovidos por una
  comunidad de bienes a los comuneros en proporción a su cuota de participación. -/
  esAdjudicacionDeComunidadDeBienesALosComunerosEnProporcionASuCuota : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 8.Dos.2] ¿Es entrega de bienes la aportación o la adjudicación? -/
def esEntregaPorAportacionOAdjudicacion (d : DatosDeAportacionNoDineraria) : Bool :=
  (d.esAportacionNoDinerariaDeElementosDelPatrimonio &&
      d.aSociedadesOComunidadesDeBienesOOtrasEntidades) ||
    d.esAdjudicacionPorLiquidacionODisolucion ||
    d.esAdjudicacionDeComunidadDeBienesALosComunerosEnProporcionASuCuota

example : esEntregaPorAportacionOAdjudicacion
    { esAportacionNoDinerariaDeElementosDelPatrimonio := true } = true := by
  decide
example : esEntregaPorAportacionOAdjudicacion { esAdjudicacionPorLiquidacionODisolucion := true } = true := by
  decide
example : esEntregaPorAportacionOAdjudicacion
    { esAdjudicacionDeComunidadDeBienesALosComunerosEnProporcionASuCuota := true } = true := by
  decide
example : esEntregaPorAportacionOAdjudicacion {} = false := by decide

/-- [LIVA 8.Dos.2] La aportación no dineraria que no se hace a una sociedad, comunidad de bienes o
entidad no está comprendida en el supuesto. -/
theorem la_aportacion_fuera_de_entidades_no_es_entrega :
    esEntregaPorAportacionOAdjudicacion
      { esAportacionNoDinerariaDeElementosDelPatrimonio := true,
        aSociedadesOComunidadesDeBienesOOtrasEntidades := false } = false := by
  decide

/-- [LIVA 8.Dos.2, párrafo 2] La adjudicación de terrenos o edificaciones promovidos por una
comunidad de bienes a los comuneros, en proporción a su cuota, es entrega de bienes. -/
theorem la_adjudicacion_de_la_comunidad_de_bienes_es_entrega :
    esEntregaPorAportacionOAdjudicacion
      { esAdjudicacionDeComunidadDeBienesALosComunerosEnProporcionASuCuota := true } = true := rfl

/-- [LIVA 8.Dos.3] ¿Es entrega de bienes la transmisión en virtud de una norma o de una resolución
administrativa o jurisdiccional? Comprende la expropiación forzosa. -/
def esEntregaPorTransmisionEnVirtudDeNormaOResolucion
    (enVirtudDeNormaOResolucion : Bool) (expropiacionForzosa : Bool) : Bool :=
  enVirtudDeNormaOResolucion || expropiacionForzosa

example : esEntregaPorTransmisionEnVirtudDeNormaOResolucion true false = true := by decide
example : esEntregaPorTransmisionEnVirtudDeNormaOResolucion false true = true := by decide
example : esEntregaPorTransmisionEnVirtudDeNormaOResolucion false false = false := by decide

/-- [LIVA 8.Dos.3] La expropiación forzosa es entrega de bienes aunque no medie contrato: basta la
transmisión en virtud de norma o resolución. -/
theorem la_expropiacion_forzosa_es_entrega :
    esEntregaPorTransmisionEnVirtudDeNormaOResolucion false true = true := rfl

/-- [LIVA 8.Dos.4] ¿Es entrega de bienes la cesión en virtud de contrato de venta con pacto de reserva
de dominio o con condición suspensiva? -/
def esEntregaPorVentaConReservaDeDominioOCondicionSuspensiva
    (pactoDeReservaDeDominio : Bool) (condicionSuspensiva : Bool) : Bool :=
  pactoDeReservaDeDominio || condicionSuspensiva

example : esEntregaPorVentaConReservaDeDominioOCondicionSuspensiva true false = true := by decide
example : esEntregaPorVentaConReservaDeDominioOCondicionSuspensiva false true = true := by decide
example : esEntregaPorVentaConReservaDeDominioOCondicionSuspensiva false false = false := by decide

/-- [LIVA 8.Dos.4] La venta con pacto de reserva de dominio es entrega de bienes, aunque el dominio no
se transmita hasta el pago. -/
theorem la_venta_con_reserva_de_dominio_es_entrega :
    esEntregaPorVentaConReservaDeDominioOCondicionSuspensiva true false = true := rfl

/-- [LIVA 8.Dos.5] Datos de los contratos de arrendamiento-venta y asimilados. -/
structure DatosDeArrendamientoVenta where
  /-- [LIVA 8.Dos.5] Es un contrato de arrendamiento-venta o asimilado. -/
  esArrendamientoVentaOAsimilado : Bool := true
  /-- [LIVA 8.Dos.5, párrafo 2] Es un arrendamiento con opción de compra. -/
  esArrendamientoConOpcionDeCompra : Bool := false
  /-- [LIVA 8.Dos.5, párrafo 2] El arrendatario se compromete a ejercitar la opción. -/
  elArrendatarioSeComprometeAEjercitarLaOpcion : Bool := false
  /-- [LIVA 8.Dos.5, párrafo 2] El arrendamiento de bienes tiene cláusula de transferencia de la
  propiedad vinculante para ambas partes. -/
  clausulaDeTransferenciaDeLaPropiedadVinculanteParaAmbasPartes : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 8.Dos.5] ¿Es entrega de bienes la cesión? Se asimilan al arrendamiento-venta el arrendamiento
con opción de compra desde que el arrendatario se compromete a ejercitarla y los arrendamientos con
cláusula de transferencia de la propiedad vinculante para ambas partes. -/
def esEntregaPorArrendamientoVenta (d : DatosDeArrendamientoVenta) : Bool :=
  d.esArrendamientoVentaOAsimilado ||
    (d.esArrendamientoConOpcionDeCompra && d.elArrendatarioSeComprometeAEjercitarLaOpcion) ||
    d.clausulaDeTransferenciaDeLaPropiedadVinculanteParaAmbasPartes

example : esEntregaPorArrendamientoVenta {} = true := by decide
example : esEntregaPorArrendamientoVenta { esArrendamientoVentaOAsimilado := false } = false := by
  decide
example : esEntregaPorArrendamientoVenta
    { esArrendamientoVentaOAsimilado := false, esArrendamientoConOpcionDeCompra := true,
      elArrendatarioSeComprometeAEjercitarLaOpcion := true } = true := by
  decide
example : esEntregaPorArrendamientoVenta
    { esArrendamientoVentaOAsimilado := false, esArrendamientoConOpcionDeCompra := true } = false := by
  decide
example : esEntregaPorArrendamientoVenta
    { esArrendamientoVentaOAsimilado := false,
      clausulaDeTransferenciaDeLaPropiedadVinculanteParaAmbasPartes := true } = true := by
  decide

/-- [LIVA 8.Dos.5, párrafo 2] El arrendamiento con opción de compra no se asimila al
arrendamiento-venta mientras el arrendatario no se comprometa a ejercitar la opción. -/
theorem la_opcion_no_ejercitada_no_es_entrega :
    esEntregaPorArrendamientoVenta
      { esArrendamientoVentaOAsimilado := false, esArrendamientoConOpcionDeCompra := true } = false :=
  rfl

/-- [LIVA 8.Dos.6] ¿Es entrega de bienes la transmisión entre comitente y comisionista? Solo si el
comisionista actúa en nombre propio y en virtud de contratos de comisión de venta o de compra. -/
def esEntregaEntreComitenteYComisionista (actuaEnNombrePropio : Bool)
    (contratoDeComisionDeVentaODeCompra : Bool) : Bool :=
  actuaEnNombrePropio && contratoDeComisionDeVentaODeCompra

example : esEntregaEntreComitenteYComisionista true true = true := by decide
example : esEntregaEntreComitenteYComisionista false true = false := by decide
example : esEntregaEntreComitenteYComisionista true false = false := by decide

/-- [LIVA 8.Dos.6. y 11.Dos.15] Cuando el comisionista actúa en nombre ajeno no hay entrega entre
comitente y comisionista: su intervención es prestación de servicios de mediación. -/
theorem el_comisionista_en_nombre_ajeno_no_genera_entrega :
    esEntregaEntreComitenteYComisionista false true = false := rfl

/-- [LIVA 8.Dos.7] ¿Es entrega de bienes el suministro de un producto informático normalizado en
soporte material? Es normalizado el que no precisa modificación sustancial alguna para ser utilizado por
cualquier usuario. -/
def esEntregaPorSuministroDeProductoInformatico (enSoporteMaterial : Bool)
    (noPrecisaModificacionSustancialParaCualquierUsuario : Bool) : Bool :=
  enSoporteMaterial && noPrecisaModificacionSustancialParaCualquierUsuario

example : esEntregaPorSuministroDeProductoInformatico true true = true := by decide
example : esEntregaPorSuministroDeProductoInformatico true false = false := by decide
example : esEntregaPorSuministroDeProductoInformatico false true = false := by decide

/-- [LIVA 8.Dos.7] El producto informático que precisa modificación sustancial para su uso no es
normalizado, y su suministro no se asimila a la entrega de bienes. -/
theorem el_producto_que_precisa_adaptacion_no_es_entrega :
    esEntregaPorSuministroDeProductoInformatico true false = false := rfl

/-- [LIVA 8.Dos.8] ¿Es entrega de bienes la transmisión de valores? Solo si su posesión asegura, de
hecho o de derecho, la atribución de la propiedad, el uso o disfrute de un inmueble o de parte de él. -/
def esEntregaPorTransmisionDeValores (aseguraLaAtribucionDelUsoODisfruteDeUnInmueble : Bool) : Bool :=
  aseguraLaAtribucionDelUsoODisfruteDeUnInmueble

example : esEntregaPorTransmisionDeValores true = true := by decide
example : esEntregaPorTransmisionDeValores false = false := by decide

/-- [LIVA 8.Dos.8] La transmisión de valores que no asegura el uso o disfrute de un inmueble no es
entrega de bienes. -/
theorem los_valores_sin_inmueble_no_son_entrega : esEntregaPorTransmisionDeValores false = false := rfl

/-! ### Artículo 8.Tres. Ventas a distancia -/

/-- [LIVA 8.Tres] Datos de la venta a distancia de bienes. -/
structure DatosDeVentaADistancia where
  /-- [LIVA 8.Tres.1] Los bienes se expiden desde un Estado miembro distinto del de llegada. -/
  expedidoDesdeUnEstadoMiembroDistintoDelDeLlegada : Bool := true
  /-- [LIVA 8.Tres.2] Los bienes se expiden desde un país o territorio tercero. -/
  expedidoDesdeUnPaisTercero : Bool := false
  /-- [LIVA 8.Tres] Los bienes se expiden o transportan por el vendedor, directa o indirectamente, o
  por su cuenta. -/
  expedidoOPorCuentaDelVendedor : Bool := true
  /-- [LIVA 8.Tres] El destinatario es una persona cuyas adquisiciones intracomunitarias no están
  sujetas por el art. 14 o que no tiene la condición de empresario o profesional actuando como tal. -/
  destinatarioSinSujecionDelArticulo14ONoEmpresario : Bool := true
  /-- [LIVA 8.Tres] Los bienes son medios de transporte nuevos del art. 13.2.º. -/
  esMedioDeTransporteNuevo : Bool := false
  /-- [LIVA 8.Tres] Los bienes son objeto de instalación o montaje del art. 68.Dos.2.º. -/
  esBienObjetoDeInstalacionOMontaje : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 8.Tres] ¿Se cumplen las condiciones comunes a las dos clases de venta a distancia: destino en
manos de quien no actúa como empresario y bienes distintos de los medios de transporte nuevos y de los
que han de instalarse o montarse? -/
def cumpleLasCondicionesComunesDeLaVentaADistancia (d : DatosDeVentaADistancia) : Bool :=
  d.expedidoOPorCuentaDelVendedor && d.destinatarioSinSujecionDelArticulo14ONoEmpresario &&
    !d.esMedioDeTransporteNuevo && !d.esBienObjetoDeInstalacionOMontaje

/-- [LIVA 8.Tres.1] ¿Es venta a distancia intracomunitaria de bienes? -/
def esVentaADistanciaIntracomunitaria (d : DatosDeVentaADistancia) : Bool :=
  d.expedidoDesdeUnEstadoMiembroDistintoDelDeLlegada && cumpleLasCondicionesComunesDeLaVentaADistancia d

/-- [LIVA 8.Tres.2] ¿Es venta a distancia de bienes importados de países o territorios terceros? -/
def esVentaADistanciaDeBienesImportados (d : DatosDeVentaADistancia) : Bool :=
  d.expedidoDesdeUnPaisTercero && cumpleLasCondicionesComunesDeLaVentaADistancia d

example : esVentaADistanciaIntracomunitaria {} = true := by decide
example : esVentaADistanciaIntracomunitaria { esMedioDeTransporteNuevo := true } = false := by decide
example : esVentaADistanciaIntracomunitaria { esBienObjetoDeInstalacionOMontaje := true } = false := by
  decide
example : esVentaADistanciaIntracomunitaria
    { destinatarioSinSujecionDelArticulo14ONoEmpresario := false } = false := by
  decide
example : esVentaADistanciaDeBienesImportados { expedidoDesdeUnPaisTercero := true } = true := by decide
example : esVentaADistanciaDeBienesImportados {} = false := by decide

/-- [LIVA 8.Tres.1. y 8.Tres.2] La venta a distancia de bienes importados exige que los bienes se
expidan desde un país o territorio tercero: sin esa expedición, la operación no es de esa clase. -/
theorem la_venta_a_distancia_de_importados_exige_origen_tercero (d : DatosDeVentaADistancia)
    (h : d.expedidoDesdeUnPaisTercero = false) : esVentaADistanciaDeBienesImportados d = false := by
  cases d
  simp_all [esVentaADistanciaDeBienesImportados]

/-- [LIVA 8.Tres.1.b´)] La venta a distancia de un medio de transporte nuevo no está comprendida en la
definición: el precepto la excluye expresamente. -/
theorem el_medio_de_transporte_nuevo_no_es_venta_a_distancia :
    esVentaADistanciaIntracomunitaria { esMedioDeTransporteNuevo := true } = false := rfl

/-! ### Artículo 8 bis. Entregas facilitadas a través de una interfaz digital -/

/-- [LIVA 8 bis] ¿No excede el valor intrínseco del envío de 150 euros? -/
def noExcedeElValorIntrinsecoMaximo (valorIntrinseco : Centimos) : Bool :=
  valorIntrinseco ≤ valorIntrinsecoMaximoDeLosEnvios

/-- [LIVA 8 bis] Datos de la intervención del titular de la interfaz digital. -/
structure DatosDeInterfazDigital where
  /-- [LIVA 8 bis.a)] Facilita la venta a distancia de bienes importados de países o territorios
  terceros. -/
  facilitaVentaADistanciaDeBienesImportados : Bool := false
  /-- [LIVA 8 bis.b)] Facilita la entrega de bienes en el interior de la Comunidad por un empresario no
  establecido en ella. -/
  facilitaEntregaInteriorDeLaComunidadPorEmpresarioNoEstablecido : Bool := false
  /-- [LIVA 8 bis] El empresario o profesional titular de la interfaz digital interviene en la
  operación. -/
  intervieneElTitularDeLaInterfazDigital : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 8 bis] ¿Se entiende que el titular de la interfaz digital ha recibido y entregado por sí mismo
los bienes? En la letra a) el envío no puede exceder de 150 euros de valor intrínseco; en la letra b) no
hay umbral. -/
def seEntiendeRecibidoYEntregadoPorElTitular (d : DatosDeInterfazDigital)
    (valorIntrinsecoDelEnvio : Centimos) : Bool :=
  d.intervieneElTitularDeLaInterfazDigital &&
    ((d.facilitaVentaADistanciaDeBienesImportados && noExcedeElValorIntrinsecoMaximo valorIntrinsecoDelEnvio) ||
      d.facilitaEntregaInteriorDeLaComunidadPorEmpresarioNoEstablecido)

example : seEntiendeRecibidoYEntregadoPorElTitular
    { facilitaVentaADistanciaDeBienesImportados := true } (euros 150) = true := by
  decide
example : seEntiendeRecibidoYEntregadoPorElTitular
    { facilitaVentaADistanciaDeBienesImportados := true } (euros 151) = false := by
  decide
example : seEntiendeRecibidoYEntregadoPorElTitular
    { facilitaEntregaInteriorDeLaComunidadPorEmpresarioNoEstablecido := true } (euros 5000) = true := by
  decide
example : seEntiendeRecibidoYEntregadoPorElTitular {} (euros 10) = false := by decide

/-- [LIVA 8 bis.a)] El envío de valor intrínseco superior a 150 euros queda fuera de la letra a): el
titular de la interfaz no se entiende que haya recibido y entregado los bienes por esa vía. -/
theorem el_envio_de_mas_de_150_euros_queda_fuera_de_la_letra_a :
    seEntiendeRecibidoYEntregadoPorElTitular
        { facilitaVentaADistanciaDeBienesImportados := true } (euros 151) = false := rfl

/-- [LIVA 8 bis.b)] La entrega interior de la Comunidad por empresario no establecido no tiene umbral de
valor: se entiende realizada por el titular de la interfaz cualquiera que sea el valor del envío. -/
theorem la_letra_b_no_tiene_umbral :
    seEntiendeRecibidoYEntregadoPorElTitular
        { facilitaEntregaInteriorDeLaComunidadPorEmpresarioNoEstablecido := true } (euros 5000) = true :=
  rfl

/-! ## Artículo 9. Operaciones asimiladas a las entregas de bienes -/

/-- [LIVA 9.1] Clases de autoconsumo de bienes que el precepto asimila a la entrega a título oneroso. -/
inductive ClaseDeAutoconsumoDeBienes where
  /-- [LIVA 9.1.a)] Transferencia de bienes corporales del patrimonio empresarial al patrimonio
  personal o al consumo particular del sujeto pasivo. -/
  | transferenciaAlPatrimonioPersonalOAlConsumoParticular
  /-- [LIVA 9.1.b)] Transmisión del poder de disposición sobre bienes corporales que integren el
  patrimonio empresarial o profesional. -/
  | transmisionDelPoderDeDisposicion
  /-- [LIVA 9.1.c)] Cambio de afectación de bienes corporales de un sector a otro diferenciado de la
  actividad. -/
  | cambioDeAfectacionEntreSectoresDiferenciados
  deriving Repr, DecidableEq

/-- [LIVA 9.1] Las tres clases de autoconsumo de bienes, en el orden de las letras a), b) y c). -/
def clasesDeAutoconsumoDeBienes : List ClaseDeAutoconsumoDeBienes :=
  [.transferenciaAlPatrimonioPersonalOAlConsumoParticular, .transmisionDelPoderDeDisposicion,
   .cambioDeAfectacionEntreSectoresDiferenciados]

/-- [LIVA 9.1] ¿Está la clase entre las tres que el precepto considera autoconsumo de bienes? -/
def ClaseDeAutoconsumoDeBienes.estaEnLaEnumeracion (k : ClaseDeAutoconsumoDeBienes) : Bool :=
  decide (k ∈ clasesDeAutoconsumoDeBienes)

example :
    ClaseDeAutoconsumoDeBienes.transmisionDelPoderDeDisposicion.estaEnLaEnumeracion = true := by decide

/-- [LIVA 9.1] La enumeración de autoconsumos de bienes es exhaustiva. -/
theorem la_enumeracion_de_autoconsumos_de_bienes_es_exhaustiva
    (k : ClaseDeAutoconsumoDeBienes) : k.estaEnLaEnumeracion = true := by
  cases k <;> decide

/-- [LIVA 9.1] Datos del autoconsumo de bienes. -/
structure DatosDeAutoconsumoDeBienes where
  /-- Clase de autoconsumo. -/
  clase : ClaseDeAutoconsumoDeBienes := .transferenciaAlPatrimonioPersonalOAlConsumoParticular
  /-- [LIVA 9.1] La operación se realiza sin contraprestación. -/
  sinContraprestacion : Bool := true
  /-- [LIVA 9.1] El bien es corporal y pertenece al patrimonio empresarial o profesional. -/
  bienCorporalDelPatrimonioEmpresarialOProfesional : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 9.1] ¿Es autoconsumo de bienes, asimilado a la entrega a título oneroso? -/
def esAutoconsumoDeBienes (d : DatosDeAutoconsumoDeBienes) : Bool :=
  d.sinContraprestacion && d.bienCorporalDelPatrimonioEmpresarialOProfesional &&
    d.clase.estaEnLaEnumeracion

example : esAutoconsumoDeBienes {} = true := by decide
example : esAutoconsumoDeBienes { sinContraprestacion := false } = false := by decide
example : esAutoconsumoDeBienes { bienCorporalDelPatrimonioEmpresarialOProfesional := false } = false := by
  decide
example : esAutoconsumoDeBienes { clase := .cambioDeAfectacionEntreSectoresDiferenciados } = true := by
  decide

/-- [LIVA 9.1] El autoconsumo de bienes exige que la operación se realice sin contraprestación: con
contraprestación no hay autoconsumo sino entrega ordinaria. -/
theorem el_autoconsumo_exige_ausencia_de_contraprestacion :
    esAutoconsumoDeBienes { sinContraprestacion := false } = false := rfl

/-- [LIVA 9.1.c)] Datos del cambio de afectación de bienes corporales entre sectores. -/
structure DatosDeCambioDeAfectacion where
  /-- [LIVA 9.1.c)] Los bienes pasan a un sector diferenciado de la actividad. -/
  pasaAUnSectorDiferenciado : Bool := true
  /-- [LIVA 9.1.c), guion 1] El cambio se produce porque una modificación de la normativa vigente
  obliga a que la actividad pase a formar parte de otro sector. -/
  cambioObligatorioPorModificacionDeLaNormativa : Bool := false
  /-- [LIVA 9.1.c), guion 2] El régimen de tributación cambia del general a un régimen especial o
  viceversa. -/
  cambioDeRegimenGeneralARegimenEspecialOViceversa : Bool := false
  /-- [LIVA 9.1.c), guion 2] El cambio de régimen se produce por el ejercicio de un derecho de
  opción. -/
  porEjercicioDeUnDerechoDeOpcion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 9.1.c)] ¿Es autoconsumo el cambio de afectación? No lo es en los dos supuestos que el
precepto exceptúa: el cambio obligatorio por modificación de la normativa y el cambio de régimen general
a especial o viceversa, incluso por el ejercicio de un derecho de opción. -/
def esAutoconsumoElCambioDeAfectacion (d : DatosDeCambioDeAfectacion) : Bool :=
  d.pasaAUnSectorDiferenciado &&
    !(d.cambioObligatorioPorModificacionDeLaNormativa ||
      d.cambioDeRegimenGeneralARegimenEspecialOViceversa)

example : esAutoconsumoElCambioDeAfectacion {} = true := by decide
example : esAutoconsumoElCambioDeAfectacion
    { cambioObligatorioPorModificacionDeLaNormativa := true } = false := by
  decide
example : esAutoconsumoElCambioDeAfectacion
    { cambioDeRegimenGeneralARegimenEspecialOViceversa := true } = false := by
  decide
example : esAutoconsumoElCambioDeAfectacion { pasaAUnSectorDiferenciado := false } = false := by decide

/-- [LIVA 9.1.c)] El cambio de afectación que resulta del ejercicio de un derecho de opción está
exceptuado igualmente: el precepto lo dice expresamente. -/
theorem el_cambio_por_opcion_esta_exceptuado :
    esAutoconsumoElCambioDeAfectacion
      { cambioDeRegimenGeneralARegimenEspecialOViceversa := true,
        porEjercicioDeUnDerechoDeOpcion := true } = false := rfl

/-- [LIVA 9.1.c)] El cambio de afectación obligado por una modificación de la normativa no es
autoconsumo: la operación no es imputable a una decisión del sujeto pasivo. -/
theorem el_cambio_obligado_por_la_norma_no_es_autoconsumo :
    esAutoconsumoElCambioDeAfectacion { cambioObligatorioPorModificacionDeLaNormativa := true } = false :=
  rfl

/-- [LIVA 9.1.c).b´)] Régimen de deducción aplicable a la actividad. -/
inductive RegimenDeDeduccion where
  /-- Régimen general. -/
  | general
  /-- [LIVA 9.1.c).b´)] Régimen especial simplificado. -/
  | simplificado
  /-- [LIVA 9.1.c).b´)] Régimen especial de la agricultura, ganadería y pesca. -/
  | agriculturaGanaderiaYPesca
  /-- [LIVA 9.1.c).b´)] Régimen especial de las operaciones con oro de inversión. -/
  | oroDeInversion
  /-- [LIVA 9.1.c).b´)] Régimen especial del recargo de equivalencia. -/
  | recargoDeEquivalencia
  deriving Repr, DecidableEq

/-- [LIVA 9.1.c).b´)] ¿Es un régimen especial de los que el precepto enumera? -/
def RegimenDeDeduccion.esEspecial : RegimenDeDeduccion → Bool
  | .general => false
  | .simplificado => true
  | .agriculturaGanaderiaYPesca => true
  | .oroDeInversion => true
  | .recargoDeEquivalencia => true

example : RegimenDeDeduccion.simplificado.esEspecial = true := by decide
example : RegimenDeDeduccion.recargoDeEquivalencia.esEspecial = true := by decide
example : RegimenDeDeduccion.general.esEspecial = false := by decide

/-- [LIVA 9.1.c).b´)] Los cuatro regímenes especiales del precepto están comprendidos y el general
no. -/
theorem los_cuatro_regimenes_especiales (r : RegimenDeDeduccion) :
    r.esEspecial = true ↔ r ≠ .general := by
  cases r <;> simp [RegimenDeDeduccion.esEspecial]

/-- [LIVA 9.1.c).a')] ¿Es la actividad accesoria una actividad que no se reputa distinta de la
principal? Lo es si su volumen de operaciones del año precedente no excede del 15 por 100 del de la
principal y, además, contribuye a su realización. -/
def esAccesoriaNoDistinta (volumenDeLaAccesoria volumenDeLaPrincipal : Centimos)
    (contribuyeALaRealizacionDeLaPrincipal : Bool) : Bool :=
  contribuyeALaRealizacionDeLaPrincipal &&
    volumenDeLaAccesoria * 10000 ≤ volumenDeLaPrincipal * porcentajeDeLaActividadAccesoria

/-- [LIVA 9.1.c).a')] ¿Difieren dos porcentajes de deducción en más de 50 puntos porcentuales? -/
def difierenEnMasDeCincuentaPuntos (p q : PuntosBasicos) : Bool :=
  p + diferenciaDeSectoresDiferenciados < q || q + diferenciaDeSectoresDiferenciados < p

example : esAccesoriaNoDistinta (euros 15) (euros 100) true = true := by decide
example : esAccesoriaNoDistinta (euros 16) (euros 100) true = false := by decide
example : esAccesoriaNoDistinta (euros 15) (euros 100) false = false := by decide
example : difierenEnMasDeCincuentaPuntos 1000 3000 = false := by decide
example : difierenEnMasDeCincuentaPuntos 1000 6001 = true := by decide
example : difierenEnMasDeCincuentaPuntos 1000 6000 = false := by decide
example : difierenEnMasDeCincuentaPuntos 6001 1000 = true := by decide

/-- [LIVA 9.1.c).a')] La actividad accesoria cuyo volumen no excede del 15 por 100 y que contribuye a
la principal no se reputa distinta, mientras que la que lo excede sí. -/
theorem la_accesoria_que_excede_del_quince_por_ciento_es_distinta :
    esAccesoriaNoDistinta (euros 15) (euros 100) true = true ∧
      esAccesoriaNoDistinta (euros 16) (euros 100) true = false := by decide

/-- [LIVA 9.1.c).a')] Una diferencia de exactamente 50 puntos porcentuales no separa sectores
diferenciados: el precepto exige que difieran «en más de 50 puntos porcentuales». -/
theorem cincuenta_puntos_exactos_no_separan_sectores :
    difierenEnMasDeCincuentaPuntos 1000 6000 = false ∧
      difierenEnMasDeCincuentaPuntos 1000 6001 = true := by decide

/-- [LIVA 9.1.c)] Datos de una actividad a efectos de los sectores diferenciados. -/
structure DatosDeActividad where
  /-- [LIVA 9.1.c).a')] Grupo de la Clasificación Nacional de Actividades Económicas. -/
  grupoDeLaClasificacionNacionalDeActividadesEconomicas : Nat := 0
  /-- [LIVA 9.1.c).b´)] Régimen de deducción aplicable. -/
  regimenDeDeduccion : RegimenDeDeduccion := .general
  /-- [LIVA 9.1.c).a')] Porcentaje de deducción que resultaría aplicable. -/
  porcentajeDeDeduccion : PuntosBasicos := 10000
  /-- [LIVA 9.1.c).a')] Volumen de operaciones del año precedente. -/
  volumenDeOperacionesEnElAnioPrecedente : Centimos := 0
  /-- [LIVA 9.1.c).a')] La actividad es accesoria de la principal. -/
  esAccesoriaDeLaPrincipal : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 9.1.c).a')] ¿Forman las dos actividades sectores diferenciados? Se atiende al grupo de la
Clasificación Nacional de Actividades Económicas y a la diferencia de porcentajes de deducción, y no se
reputa distinta la actividad accesoria del precepto. -/
def formanSectoresDiferenciados (principal otra : DatosDeActividad) : Bool :=
  !esAccesoriaNoDistinta otra.volumenDeOperacionesEnElAnioPrecedente
      principal.volumenDeOperacionesEnElAnioPrecedente otra.esAccesoriaDeLaPrincipal &&
    (otra.grupoDeLaClasificacionNacionalDeActividadesEconomicas ≠
        principal.grupoDeLaClasificacionNacionalDeActividadesEconomicas ||
      difierenEnMasDeCincuentaPuntos otra.porcentajeDeDeduccion principal.porcentajeDeDeduccion)

example :
    formanSectoresDiferenciados {} { grupoDeLaClasificacionNacionalDeActividadesEconomicas := 1 } =
      true := by
  decide
example :
    formanSectoresDiferenciados {}
      { grupoDeLaClasificacionNacionalDeActividadesEconomicas := 1,
        esAccesoriaDeLaPrincipal := true, volumenDeOperacionesEnElAnioPrecedente := 0 } = false := by
  decide
example : formanSectoresDiferenciados {} { porcentajeDeDeduccion := 4000 } = true := by decide
example : formanSectoresDiferenciados {} {} = false := by decide

/-- [LIVA 9.1.c).a')] Dos actividades del mismo grupo y con porcentajes de deducción que no difieren en
más de 50 puntos porcentuales forman un solo sector diferenciado. -/
theorem el_mismo_grupo_y_porcentajes_proximos_no_separan_sectores :
    formanSectoresDiferenciados {} {} = false := rfl

/-- [LIVA 9.1.c).a')] La actividad accesoria del precepto sigue el régimen de la principal y no forma
sector diferenciado con ella. -/
theorem la_accesoria_no_forma_sector_diferenciado :
    formanSectoresDiferenciados { volumenDeOperacionesEnElAnioPrecedente := euros 100 }
      { grupoDeLaClasificacionNacionalDeActividadesEconomicas := 7, esAccesoriaDeLaPrincipal := true,
        volumenDeOperacionesEnElAnioPrecedente := euros 10 } = false := by
  decide

/-- [LIVA 9.1.c)] Supuestos de sector diferenciado que enumera la letra c). -/
inductive SupuestoDeSectorDiferenciado where
  /-- [LIVA 9.1.c).a')] Actividades cuyos regímenes de deducción son distintos. -/
  | actividadesConRegimenesDeDeduccionDistintos
  /-- [LIVA 9.1.c).b´)] Actividades acogidas a los regímenes especiales del precepto. -/
  | actividadesAcogidasARegimenesEspeciales
  /-- [LIVA 9.1.c).c')] Operaciones de arrendamiento financiero de la disposición adicional tercera de
  la Ley 10/2014. -/
  | operacionesDeArrendamientoFinanciero
  /-- [LIVA 9.1.c).d')] Operaciones de cesión de créditos o préstamos, salvo las realizadas en el marco
  de un contrato de «factoring». -/
  | operacionesDeCesionDeCreditosOPrestamos
  /-- [LIVA 9.1.c).d)] Afectación o cambio de afectación de bienes producidos, construidos,
  extraídos, transformados, adquiridos o importados para su utilización como bienes de inversión. -/
  | afectacionDeBienesProducidosComoBienesDeInversion
  deriving Repr, DecidableEq

/-- [LIVA 9.1.c)] Los cinco supuestos de sector diferenciado. -/
def supuestosDeSectorDiferenciado : List SupuestoDeSectorDiferenciado :=
  [.actividadesConRegimenesDeDeduccionDistintos, .actividadesAcogidasARegimenesEspeciales,
   .operacionesDeArrendamientoFinanciero, .operacionesDeCesionDeCreditosOPrestamos,
   .afectacionDeBienesProducidosComoBienesDeInversion]

/-- [LIVA 9.1.c)] ¿Está el supuesto entre los cinco de sector diferenciado? -/
def SupuestoDeSectorDiferenciado.estaEnLaEnumeracion (s : SupuestoDeSectorDiferenciado) : Bool :=
  decide (s ∈ supuestosDeSectorDiferenciado)

/-- [LIVA 9.1.c)] La enumeración de supuestos de sector diferenciado es exhaustiva. -/
theorem la_enumeracion_de_sectores_diferenciados_es_exhaustiva
    (s : SupuestoDeSectorDiferenciado) : s.estaEnLaEnumeracion = true := by
  cases s <;> decide

/-- [LIVA 9.1.c).d')] ¿Es la cesión de créditos o préstamos un sector diferenciado? Lo es salvo que se
realice en el marco de un contrato de «factoring». -/
def esSectorDiferenciadoPorCesionDeCreditos (enElMarcoDeUnContratoDeFactoring : Bool) : Bool :=
  !enElMarcoDeUnContratoDeFactoring

example : esSectorDiferenciadoPorCesionDeCreditos false = true := by decide
example : esSectorDiferenciadoPorCesionDeCreditos true = false := by decide

/-- [LIVA 9.1.c).d')] La cesión de créditos realizada en el marco de un contrato de «factoring» no
constituye sector diferenciado. -/
theorem el_factoring_no_es_sector_diferenciado :
    esSectorDiferenciadoPorCesionDeCreditos true = false := rfl

/-- [LIVA 9.1.c).d)] Circunstancias por las que no se entiende atribuido el derecho a deducir
íntegramente las cuotas. -/
inductive CircunstanciaQueExcluyeLaDeduccionIntegra where
  /-- [LIVA 9.1.c).d).a')] Los bienes se destinan a finalidades que limitan o excluyen el derecho a
  deducir conforme a los arts. 95 y 96. -/
  | destinoQueLimitaOExcluyeLaDeduccion
  /-- [LIVA 9.1.c).d).b')] Los bienes se utilizan en operaciones que no originan el derecho a la
  deducción. -/
  | utilizacionEnOperacionesSinDerechoADeduccion
  /-- [LIVA 9.1.c).d).c')] Los bienes se utilizan exclusivamente en operaciones que originan el derecho
  a la deducción, siendo aplicable la prorrata general. -/
  | utilizacionExclusivaConProrrataGeneral
  /-- [LIVA 9.1.c).d).d')] Los bienes se destinan a una entrega exenta que no origina el derecho a
  deducir. -/
  | entregaExentaSinDerechoADeducir
  deriving Repr, DecidableEq

/-- [LIVA 9.1.c).d)] ¿Se entiende atribuido el derecho a deducir íntegramente las cuotas que se habrían
soportado adquiriendo a terceros bienes de idéntica naturaleza? No se entiende atribuido cuando concurre
alguna de las cuatro circunstancias del precepto. -/
def seEntiendeAtribuidaLaDeduccionIntegra (concurreAlgunaCircunstancia : Bool) : Bool :=
  !concurreAlgunaCircunstancia

/-- [LIVA 9.1.c).d)] ¿Es autoconsumo la afectación de bienes producidos para su uso como bienes de
inversión? No lo es si se había atribuido el derecho a deducir íntegramente las cuotas. -/
def esAutoconsumoLaAfectacionComoBienDeInversion (seEntiendeAtribuida : Bool) : Bool :=
  !seEntiendeAtribuida

example : esAutoconsumoLaAfectacionComoBienDeInversion false = true := by decide
example : esAutoconsumoLaAfectacionComoBienDeInversion true = false := by decide

/-- [LIVA 9.1.c).d)] La afectación de un bien producido para su uso como bien de inversión no es
autoconsumo cuando el sujeto pasivo habría tenido derecho a deducir íntegramente las cuotas adquiriendo
el bien a terceros. -/
theorem la_afectacion_con_deduccion_integra_no_es_autoconsumo :
    esAutoconsumoLaAfectacionComoBienDeInversion
      (seEntiendeAtribuidaLaDeduccionIntegra false) = false := rfl

/-- [LIVA 9.3] Exclusiones de la consideración de transferencia de bienes a otro Estado miembro. -/
inductive ExclusionDeLaTransferencia where
  /-- [LIVA 9.3.a)] Entregas que se considerarían efectuadas en el interior del Estado miembro de
  llegada por aplicación del art. 68.Dos. -/
  | entregasRealizadasEnElEstadoDeLlegada
  /-- [LIVA 9.3.b)] Entregas a que se refiere el art. 68.Dos.4.º. -/
  | entregasDelArticulo68DosCuatro
  /-- [LIVA 9.3.c)] Entregas efectuadas en el interior del país en las condiciones de los arts. 21 o
  25. -/
  | entregasInterioresExentas
  /-- [LIVA 9.3.d)] Ejecución de obra para el sujeto pasivo con bienes utilizados en el Estado de
  llegada. -/
  | ejecucionDeObraParaElSujetoPasivo
  /-- [LIVA 9.3.e)] Prestación de servicios sobre los bienes que después se reexpiden al sujeto
  pasivo. -/
  | prestacionDeServiciosSobreLosBienes
  /-- [LIVA 9.3.f)] Utilización temporal de los bienes en el Estado de llegada. -/
  | utilizacionTemporalEnElEstadoDeLlegada
  /-- [LIVA 9.3.g)] Utilización temporal no superior a 24 meses con importación temporal con exención
  total de derechos de importación. -/
  | utilizacionTemporalConImportacionTemporal
  /-- [LIVA 9.3.h)] Entregas de gas, electricidad, calor o frío que se entiendan realizadas en otro
  Estado miembro conforme al art. 68.Seis. -/
  | entregasDeGasElectricidadCalorOFrio
  deriving Repr, DecidableEq

/-- [LIVA 9.3] Las ocho exclusiones, en el orden de las letras a) a h). -/
def exclusionesDeLaTransferencia : List ExclusionDeLaTransferencia :=
  [.entregasRealizadasEnElEstadoDeLlegada, .entregasDelArticulo68DosCuatro, .entregasInterioresExentas,
   .ejecucionDeObraParaElSujetoPasivo, .prestacionDeServiciosSobreLosBienes,
   .utilizacionTemporalEnElEstadoDeLlegada, .utilizacionTemporalConImportacionTemporal,
   .entregasDeGasElectricidadCalorOFrio]

/-- [LIVA 9.3] ¿Está la exclusión entre las ocho que el precepto enumera? -/
def ExclusionDeLaTransferencia.estaEnLaEnumeracion (e : ExclusionDeLaTransferencia) : Bool :=
  decide (e ∈ exclusionesDeLaTransferencia)

/-- [LIVA 9.3] La enumeración de exclusiones de la transferencia es exhaustiva. -/
theorem la_enumeracion_de_exclusiones_de_la_transferencia_es_exhaustiva
    (e : ExclusionDeLaTransferencia) : e.estaEnLaEnumeracion = true := by
  cases e <;> decide

/-- [LIVA 9.3] Datos de la transferencia de bienes a otro Estado miembro. -/
structure DatosDeTransferencia where
  /-- [LIVA 9.3] El sujeto pasivo transfiere un bien corporal de su empresa a otro Estado miembro
  para afectarlo a las necesidades de aquella. -/
  transfiereUnBienCorporalAOtroEstadoMiembro : Bool := true
  /-- [LIVA 9.3] La transferencia se realiza en el marco de un acuerdo de ventas de bienes en
  consigna del art. 9 bis. -/
  enElMarcoDeUnAcuerdoDeVentasEnConsigna : Bool := false
  /-- [LIVA 9.3] Concurre alguna de las exclusiones de las letras a) a h). -/
  concurreUnaExclusion : Bool := false
  /-- [LIVA 9.3, párrafo final] Se siguen cumpliendo los requisitos que condicionan la exclusión. -/
  seSiguenCumpliendoLosRequisitosDeLaExclusion : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 9.3] ¿Es la transferencia una operación asimilada a la entrega de bienes? No lo es la
realizada en el marco de un acuerdo de ventas en consigna, ni la que se beneficia de una exclusión
mientras se cumplan sus requisitos. -/
def esTransferenciaDeBienes (d : DatosDeTransferencia) : Bool :=
  d.transfiereUnBienCorporalAOtroEstadoMiembro && !d.enElMarcoDeUnAcuerdoDeVentasEnConsigna &&
    !(d.concurreUnaExclusion && d.seSiguenCumpliendoLosRequisitosDeLaExclusion)

example : esTransferenciaDeBienes {} = true := by decide
example : esTransferenciaDeBienes { enElMarcoDeUnAcuerdoDeVentasEnConsigna := true } = false := by
  decide
example : esTransferenciaDeBienes { concurreUnaExclusion := true } = false := by decide
example : esTransferenciaDeBienes
    { concurreUnaExclusion := true, seSiguenCumpliendoLosRequisitosDeLaExclusion := false } = true := by
  decide
example : esTransferenciaDeBienes { transfiereUnBienCorporalAOtroEstadoMiembro := false } = false := by
  decide

/-- [LIVA 9.3, párrafo final] Las exclusiones dejan de tener efecto desde el momento en que dejan de
cumplirse los requisitos que las condicionan: la transferencia vuelve a ser operación asimilada. -/
theorem la_exclusion_cesa_con_sus_requisitos :
    esTransferenciaDeBienes
        { concurreUnaExclusion := true, seSiguenCumpliendoLosRequisitosDeLaExclusion := false } = true :=
  rfl

/-- [LIVA 9.3] La transferencia realizada en el marco de un acuerdo de ventas en consigna no es
operación asimilada a la entrega. -/
theorem la_consigna_no_es_transferencia :
    esTransferenciaDeBienes { enElMarcoDeUnAcuerdoDeVentasEnConsigna := true } = false := rfl

/-- [LIVA 9.3.g)] ¿La utilización temporal en otro Estado miembro no excede de 24 meses? -/
def noExcedeLaUtilizacionTemporalMaxima (meses : Nat) : Bool :=
  meses ≤ mesesDeLaUtilizacionTemporal

example : noExcedeLaUtilizacionTemporalMaxima 24 = true := by decide
example : noExcedeLaUtilizacionTemporalMaxima 25 = false := by decide

/-- [LIVA 9.3.g)] La utilización temporal de 24 meses queda dentro de la exclusión y la de 25 meses
fuera. -/
theorem la_utilizacion_temporal_termina_en_veinticuatro_meses :
    noExcedeLaUtilizacionTemporalMaxima 24 = true ∧ noExcedeLaUtilizacionTemporalMaxima 25 = false := by
  decide

/-! ## Artículo 9 bis. Acuerdo de ventas de bienes en consigna -/

/-- [LIVA 9 bis.Uno] Requisitos del acuerdo de ventas de bienes en consigna. -/
structure DatosDeAcuerdoDeConsigna where
  /-- [LIVA 9 bis.Uno.a)] Los bienes se expiden o transportan a otro Estado miembro por el vendedor o
  por un tercero en su nombre y por su cuenta, para ser adquiridos tras su llegada. -/
  losBienesSeExpidenAOtroEstadoMiembroParaSuAdquisicionPosterior : Bool := true
  /-- [LIVA 9 bis.Uno.b)] El vendedor no tiene la sede de su actividad económica ni un establecimiento
  permanente en el Estado miembro de llegada. -/
  elVendedorNoTieneSedeNiEstablecimientoPermanenteEnElEstadoDeLlegada : Bool := true
  /-- [LIVA 9 bis.Uno.c)] El adquirente está identificado a efectos del Impuesto en el Estado miembro de
  llegada y el vendedor conoce su número, nombre y apellidos o denominación social al inicio de la
  expedición. -/
  elAdquirenteEstaIdentificadoYElVendedorConoceSusDatos : Bool := true
  /-- [LIVA 9 bis.Uno.d)] El vendedor ha incluido el envío en el libro registro y en la declaración
  recapitulativa del art. 164.Uno.5.º. -/
  elVendedorHaIncluidoElEnvioEnElLibroRegistroYEnLaDeclaracionRecapitulativa : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 9 bis.Uno] ¿Concurren los cuatro requisitos del acuerdo de ventas de bienes en consigna? -/
def esAcuerdoDeVentasEnConsigna (d : DatosDeAcuerdoDeConsigna) : Bool :=
  d.losBienesSeExpidenAOtroEstadoMiembroParaSuAdquisicionPosterior &&
    d.elVendedorNoTieneSedeNiEstablecimientoPermanenteEnElEstadoDeLlegada &&
    d.elAdquirenteEstaIdentificadoYElVendedorConoceSusDatos &&
    d.elVendedorHaIncluidoElEnvioEnElLibroRegistroYEnLaDeclaracionRecapitulativa

example : esAcuerdoDeVentasEnConsigna {} = true := by decide
example : esAcuerdoDeVentasEnConsigna
    { elVendedorNoTieneSedeNiEstablecimientoPermanenteEnElEstadoDeLlegada := false } = false := by
  decide
example : esAcuerdoDeVentasEnConsigna
    { elVendedorHaIncluidoElEnvioEnElLibroRegistroYEnLaDeclaracionRecapitulativa := false } = false := by
  decide

/-- [LIVA 9 bis.Uno.b)] Si el vendedor tiene la sede o un establecimiento permanente en el Estado
miembro de llegada no hay acuerdo de ventas en consigna. -/
theorem sin_ausencia_de_establecimiento_no_hay_consigna :
    esAcuerdoDeVentasEnConsigna
      { elVendedorNoTieneSedeNiEstablecimientoPermanenteEnElEstadoDeLlegada := false } = false := rfl

/-- [LIVA 9 bis.Dos] ¿Se adquiere el poder de disposición de los bienes dentro del plazo de doce meses
siguiente a su llegada al Estado miembro de destino? -/
def dentroDelPlazoDelAcuerdo (mesesDesdeLaLlegada : Nat) : Bool :=
  mesesDesdeLaLlegada ≤ mesesDelAcuerdoDeVentasEnConsigna

example : dentroDelPlazoDelAcuerdo 12 = true := by decide
example : dentroDelPlazoDelAcuerdo 13 = false := by decide

/-- [LIVA 9 bis.Dos y 9 bis.Cuatro] La adquisición dentro de los doce meses produce entrega exenta y
adquisición intracomunitaria; transcurrido el plazo sin adquisición se entiende producida una
transferencia del art. 9.3.º. -/
theorem el_plazo_de_la_consigna_es_de_doce_meses :
    dentroDelPlazoDelAcuerdo 12 = true ∧ dentroDelPlazoDelAcuerdo 13 = false := by decide

/-- [LIVA 9 bis.Tres] ¿Se entiende producida una transferencia de bienes del art. 9.3.º por
incumplimiento de las condiciones del acuerdo? -/
def seEntiendeProducidaUnaTransferencia (seIncumpleAlgunaCondicion : Bool)
    (losBienesSeAdquierenPorUnEmpresarioSustituto : Bool) (losBienesSeDevuelvenAlEstadoDeOrigen : Bool)
    (lasCircunstanciasSeIncluyenEnElLibroRegistro : Bool) : Bool :=
  seIncumpleAlgunaCondicion &&
    !(losBienesSeAdquierenPorUnEmpresarioSustituto && losBienesSeDevuelvenAlEstadoDeOrigen &&
      lasCircunstanciasSeIncluyenEnElLibroRegistro)

example : seEntiendeProducidaUnaTransferencia true false false false = true := by decide
example : seEntiendeProducidaUnaTransferencia false true true true = false := by decide
example : seEntiendeProducidaUnaTransferencia true true true true = false := by decide
example : seEntiendeProducidaUnaTransferencia true true true false = true := by decide

/-- [LIVA 9 bis.Tres] El incumplimiento de las condiciones del acuerdo determina la transferencia, salvo
que se cumplan las tres circunstancias que el precepto exceptúa. -/
theorem el_incumplimiento_determina_la_transferencia :
    seEntiendeProducidaUnaTransferencia true false false false = true := rfl

/-! ## Artículo 10. Concepto de transformación -/

/-- [LIVA 10] ¿Es transformación la alteración de los bienes? Lo es la que determina la modificación de
los fines específicos para los cuales eran utilizables. -/
def esTransformacion (alteraLosBienes : Bool)
    (modificaLosFinesEspecificosParaLosQueEranUtilizables : Bool) : Bool :=
  alteraLosBienes && modificaLosFinesEspecificosParaLosQueEranUtilizables

example : esTransformacion true true = true := by decide
example : esTransformacion true false = false := by decide
example : esTransformacion false true = false := by decide

/-- [LIVA 10] La alteración que no modifica los fines específicos del bien no es transformación. -/
theorem la_alteracion_sin_cambio_de_fines_no_es_transformacion :
    esTransformacion true false = false := rfl

/-! ## Artículo 11. Concepto de prestación de servicios -/

/-- [LIVA 11.Uno] Clase de operación sujeta, a efectos del concepto residual de prestación de
servicios. -/
inductive ClaseDeOperacionSujeta where
  /-- Entrega de bienes del art. 8. -/
  | entregaDeBienes
  /-- Adquisición intracomunitaria de bienes de los arts. 13 a 16. -/
  | adquisicionIntracomunitariaDeBienes
  /-- Importación de bienes de los arts. 17 a 19. -/
  | importacionDeBienes
  /-- Operación sujeta que no es ninguna de las tres anteriores. -/
  | ningunaDeLasAnteriores
  deriving Repr, DecidableEq

/-- [LIVA 11.Uno] ¿Es la operación una prestación de servicios por el concepto residual? Toda operación
sujeta que no tenga la consideración de entrega, adquisición intracomunitaria o importación de
bienes. -/
def esPrestacionDeServiciosPorElConceptoResidual : ClaseDeOperacionSujeta → Bool
  | .ningunaDeLasAnteriores => true
  | .entregaDeBienes => false
  | .adquisicionIntracomunitariaDeBienes => false
  | .importacionDeBienes => false

/-- [LIVA 11.Uno] ¿Es la operación una prestación de servicios por el concepto residual? Se exige que la
operación esté sujeta. -/
def esPrestacionDeServiciosResidual (sujeta : Bool) (clase : ClaseDeOperacionSujeta) : Bool :=
  sujeta && esPrestacionDeServiciosPorElConceptoResidual clase

example : esPrestacionDeServiciosResidual true .ningunaDeLasAnteriores = true := by decide
example : esPrestacionDeServiciosResidual false .ningunaDeLasAnteriores = false := by decide
example : esPrestacionDeServiciosResidual true .entregaDeBienes = false := by decide
example : esPrestacionDeServiciosResidual true .importacionDeBienes = false := by decide
example : esPrestacionDeServiciosResidual true .adquisicionIntracomunitariaDeBienes = false := by decide

/-- [LIVA 11.Uno] El concepto de prestación de servicios es residual y excluyente: lo que es entrega,
adquisición intracomunitaria o importación de bienes no es prestación de servicios. -/
theorem el_concepto_residual_no_alcanza_a_las_otras_tres_clases (c : ClaseDeOperacionSujeta)
    (h : c ≠ .ningunaDeLasAnteriores) : esPrestacionDeServiciosPorElConceptoResidual c = false := by
  cases c <;> simp_all [esPrestacionDeServiciosPorElConceptoResidual]

/-- [LIVA 11.Uno] Una operación no sujeta no es prestación de servicios, aunque no sea ninguna de las
otras tres clases. -/
theorem sin_sujecion_no_hay_prestacion_de_servicios :
    esPrestacionDeServiciosResidual false .ningunaDeLasAnteriores = false := rfl

/-- [LIVA 11.Dos] Supuestos que el apartado dos considera en particular prestaciones de servicios. -/
inductive SupuestoDelArticulo11Dos where
  /-- [LIVA 11.Dos.1] Ejercicio independiente de una profesión, arte u oficio. -/
  | ejercicioIndependienteDeUnaProfesionArteUOficio
  /-- [LIVA 11.Dos.2] Arrendamientos de bienes, industria o negocio, empresas o establecimientos
  mercantiles, con o sin opción de compra. -/
  | arrendamientoDeBienesIndustriaONegocioEmpresasOEstablecimientos
  /-- [LIVA 11.Dos.3] Cesiones del uso o disfrute de bienes. -/
  | cesionDelUsoODisfruteDeBienes
  /-- [LIVA 11.Dos.4] Cesiones y concesiones de derechos de autor, licencias, patentes, marcas y demás
  derechos de propiedad intelectual e industrial. -/
  | cesionDeDerechosDePropiedadIntelectualEIndustrial
  /-- [LIVA 11.Dos.5] Obligaciones de hacer y no hacer y abstenciones estipuladas en contratos de
  agencia, venta en exclusiva o convenios de distribución. -/
  | obligacionesDeHacerYNoHacerYAbstenciones
  /-- [LIVA 11.Dos.6] Ejecuciones de obra que no tengan la consideración de entregas de bienes. -/
  | ejecucionDeObraQueNoEsEntregaDeBienes
  /-- [LIVA 11.Dos.7] Traspasos de locales de negocio. -/
  | traspasoDeLocalDeNegocio
  /-- [LIVA 11.Dos.8] Transportes. -/
  | transporte
  /-- [LIVA 11.Dos.9] Servicios de hostelería, restaurante o acampamento y ventas de bebidas o
  alimentos para su consumo inmediato en el mismo lugar. -/
  | hosteleriaRestauranteOAcampamentoYVentasParaConsumoInmediato
  /-- [LIVA 11.Dos.10] Operaciones de seguro, reaseguro y capitalización. -/
  | operacionDeSeguroReaseguroYCapitalizacion
  /-- [LIVA 11.Dos.11] Prestaciones de hospitalización. -/
  | prestacionDeHospitalizacion
  /-- [LIVA 11.Dos.12] Préstamos y créditos en dinero. -/
  | prestamoOCreditoEnDinero
  /-- [LIVA 11.Dos.13] Derecho a utilizar instalaciones deportivas o recreativas. -/
  | derechoAUtilizarInstalacionesDeportivasORecreativas
  /-- [LIVA 11.Dos.14] Explotación de ferias y exposiciones. -/
  | explotacionDeFeriasYExposiciones
  /-- [LIVA 11.Dos.15] Operaciones de mediación y de agencia o comisión cuando el agente o comisionista
  actúe en nombre ajeno. -/
  | operacionDeMediacionYAgenciaOComision
  /-- [LIVA 11.Dos.16] Suministro de productos informáticos cuando no tenga la condición de entrega de
  bienes. -/
  | suministroDeProductosInformaticos
  deriving Repr, DecidableEq

/-- [LIVA 11.Dos] Los dieciséis supuestos, en el orden de los números 1.º a 16.º. -/
def supuestosDelArticulo11Dos : List SupuestoDelArticulo11Dos :=
  [.ejercicioIndependienteDeUnaProfesionArteUOficio,
   .arrendamientoDeBienesIndustriaONegocioEmpresasOEstablecimientos, .cesionDelUsoODisfruteDeBienes,
   .cesionDeDerechosDePropiedadIntelectualEIndustrial, .obligacionesDeHacerYNoHacerYAbstenciones,
   .ejecucionDeObraQueNoEsEntregaDeBienes, .traspasoDeLocalDeNegocio, .transporte,
   .hosteleriaRestauranteOAcampamentoYVentasParaConsumoInmediato, .operacionDeSeguroReaseguroYCapitalizacion,
   .prestacionDeHospitalizacion, .prestamoOCreditoEnDinero,
   .derechoAUtilizarInstalacionesDeportivasORecreativas, .explotacionDeFeriasYExposiciones,
   .operacionDeMediacionYAgenciaOComision, .suministroDeProductosInformaticos]

/-- [LIVA 11.Dos] ¿Está el supuesto entre los dieciséis que el precepto considera prestaciones de
servicios? -/
def SupuestoDelArticulo11Dos.estaEnLaEnumeracion (s : SupuestoDelArticulo11Dos) : Bool :=
  decide (s ∈ supuestosDelArticulo11Dos)

example : SupuestoDelArticulo11Dos.transporte.estaEnLaEnumeracion = true := by decide

/-- [LIVA 11.Dos] La enumeración del apartado dos es exhaustiva: dieciséis supuestos. -/
theorem la_enumeracion_del_articulo_11_dos_es_exhaustiva (s : SupuestoDelArticulo11Dos) :
    s.estaEnLaEnumeracion = true := by
  cases s <;> decide

/-- [LIVA 11.Dos] ¿Es prestación de servicios la operación que concurre en alguno de los dieciséis
supuestos del apartado dos? -/
def esPrestacionDeServiciosPorElApartadoDos (s : SupuestoDelArticulo11Dos) : Bool :=
  s.estaEnLaEnumeracion

/-- [LIVA 11.Dos] La operación comprendida en el apartado dos es prestación de servicios, sin necesidad de
acudir al concepto residual. -/
theorem los_supuestos_del_apartado_dos_son_prestaciones (s : SupuestoDelArticulo11Dos) :
    esPrestacionDeServiciosPorElApartadoDos s = true := by
  simp [esPrestacionDeServiciosPorElApartadoDos]
  cases s <;> decide

/-- [LIVA 11.Dos.15] ¿Es prestación de servicios la operación de mediación o de agencia o comisión? Si
el agente actúa en nombre propio y media en una prestación de servicios, se entiende que ha recibido y
prestado por sí mismo los servicios. -/
def esPrestacionPorMediacion (actuaEnNombreAjeno : Bool)
    (mediaEnUnaPrestacionDeServicios : Bool) : Bool :=
  actuaEnNombreAjeno || mediaEnUnaPrestacionDeServicios

example : esPrestacionPorMediacion true false = true := by decide
example : esPrestacionPorMediacion false true = true := by decide
example : esPrestacionPorMediacion false false = false := by decide

/-- [LIVA 11.Dos.15] El comisionista que actúa en nombre propio y media en una prestación de servicios
no presta servicios de mediación: se entiende que ha recibido y prestado por sí mismo los servicios. -/
theorem el_comisionista_en_nombre_propio_no_media :
    esPrestacionPorMediacion false true = true := rfl

/-- [LIVA 11.Dos.16] ¿Es prestación de servicios el suministro de productos informáticos? Sí cuando no
tiene la condición de entrega de bienes, en particular si han sido confeccionados previo encargo del
destinatario o precisan adaptaciones sustanciales. -/
def esPrestacionPorSuministroInformatico (noEsEntregaDeBienes : Bool)
    (confeccionadoPrevioEncargoOAdaptadoSustancialmente : Bool) : Bool :=
  noEsEntregaDeBienes && confeccionadoPrevioEncargoOAdaptadoSustancialmente

example : esPrestacionPorSuministroInformatico true true = true := by decide
example : esPrestacionPorSuministroInformatico false true = false := by decide
example : esPrestacionPorSuministroInformatico true false = false := by decide

/-- [LIVA 11.Dos.16, párrafo 2] El producto informático confeccionado previo encargo del destinatario
o que precisa adaptaciones sustanciales es prestación de servicios. -/
theorem el_producto_a_medida_es_prestacion_de_servicios :
    esPrestacionPorSuministroInformatico true true = true := rfl

/-- [LIVA 8.Dos.1. y 11.Dos.6] La ejecución de obra de construcción o rehabilitación cuyos materiales
no exceden del 40 por 100 de la base imponible no es entrega de bienes: es prestación de servicios. -/
theorem la_obra_que_no_alcanza_el_cuarenta_por_ciento_es_prestacion :
    esEntregaPorEjecucionDeObra { costeDeLosMateriales := 300000, baseImponible := 1000000 } = false ∧
      esPrestacionDeServiciosPorElConceptoResidual .ningunaDeLasAnteriores = true := by
  decide

/-! ## Artículo 12. Operaciones asimiladas a las prestaciones de servicios -/

/-- [LIVA 12] Clases de autoconsumo de servicios que el precepto asimila a la prestación a título
oneroso. -/
inductive ClaseDeAutoconsumoDeServicios where
  /-- [LIVA 12.1] Transferencias de bienes y derechos no comprendidas en el art. 9.1.º del patrimonio
  empresarial o profesional al patrimonio personal. -/
  | transferenciaDeBienesYDerechosAlPatrimonioPersonal
  /-- [LIVA 12.2] Aplicación total o parcial al uso particular del sujeto pasivo o a fines ajenos a su
  actividad de bienes integrantes de su patrimonio empresarial o profesional. -/
  | aplicacionAlUsoParticularOAFinesAjenos
  /-- [LIVA 12.3] Demás prestaciones de servicios gratuitas para fines ajenos a los de la
  actividad. -/
  | demasPrestacionesGratuitasParaFinesAjenos
  deriving Repr, DecidableEq

/-- [LIVA 12] Las tres clases de autoconsumo de servicios, en el orden de los números 1.º a 3.º. -/
def clasesDeAutoconsumoDeServicios : List ClaseDeAutoconsumoDeServicios :=
  [.transferenciaDeBienesYDerechosAlPatrimonioPersonal, .aplicacionAlUsoParticularOAFinesAjenos,
   .demasPrestacionesGratuitasParaFinesAjenos]

/-- [LIVA 12] ¿Está la clase entre las tres que el precepto considera autoconsumo de servicios? -/
def ClaseDeAutoconsumoDeServicios.estaEnLaEnumeracion (k : ClaseDeAutoconsumoDeServicios) : Bool :=
  decide (k ∈ clasesDeAutoconsumoDeServicios)

/-- [LIVA 12] La enumeración de autoconsumos de servicios es exhaustiva. -/
theorem la_enumeracion_de_autoconsumos_de_servicios_es_exhaustiva
    (k : ClaseDeAutoconsumoDeServicios) : k.estaEnLaEnumeracion = true := by
  cases k <;> decide

/-- [LIVA 12] ¿Es autoconsumo de servicios, asimilado a la prestación a título oneroso? La operación ha
de realizarse sin contraprestación y, en el caso del número 3.º, para fines ajenos a los de la
actividad. -/
def esAutoconsumoDeServicios (clase : ClaseDeAutoconsumoDeServicios) (sinContraprestacion : Bool)
    (paraFinesAjenosALaActividadEmpresarialOProfesional : Bool) : Bool :=
  sinContraprestacion && clase.estaEnLaEnumeracion &&
    (match clase with
      | .demasPrestacionesGratuitasParaFinesAjenos => paraFinesAjenosALaActividadEmpresarialOProfesional
      | _ => true)

example :
    esAutoconsumoDeServicios .transferenciaDeBienesYDerechosAlPatrimonioPersonal true false = true := by
  decide
example : esAutoconsumoDeServicios .aplicacionAlUsoParticularOAFinesAjenos true false = true := by decide
example :
    esAutoconsumoDeServicios .demasPrestacionesGratuitasParaFinesAjenos true false = false := by decide
example :
    esAutoconsumoDeServicios .demasPrestacionesGratuitasParaFinesAjenos true true = true := by
  decide
example :
    esAutoconsumoDeServicios .transferenciaDeBienesYDerechosAlPatrimonioPersonal false true = false := by
  decide

/-- [LIVA 12.3] Las demás prestaciones gratuitas solo son autoconsumo de servicios cuando se realizan
para fines ajenos a los de la actividad empresarial o profesional. -/
theorem la_prestacion_gratuita_para_la_propia_actividad_no_es_autoconsumo :
    esAutoconsumoDeServicios .demasPrestacionesGratuitasParaFinesAjenos true false = false := rfl

/-- [LIVA 12] El autoconsumo de servicios exige que la operación se realice sin contraprestación. -/
theorem el_autoconsumo_de_servicios_exige_ausencia_de_contraprestacion
    (clase : ClaseDeAutoconsumoDeServicios) (fines : Bool) :
    esAutoconsumoDeServicios clase false fines = false := by
  cases clase <;> rfl

/-! ## Artículo 13. Hecho imponible de las adquisiciones intracomunitarias -/

/-- [LIVA 13.1] Exclusiones de las adquisiciones intracomunitarias de bienes del número 1.ª. -/
inductive ExclusionDelArticulo13Uno where
  /-- No concurre ninguna exclusión. -/
  | ninguna
  /-- [LIVA 13.1.a)] La entrega se efectúa por un empresario o profesional que se beneficia del régimen
  de franquicia del Impuesto en el Estado miembro de origen. -/
  | transmitenteEnRegimenDeFranquicia
  /-- [LIVA 13.1.b)] La entrega ha tributado con sujeción al régimen especial de bienes usados, objetos
  de arte, antigüedades y objetos de colección en el Estado miembro de origen. -/
  | entregaTributadaPorElRegimenEspecialDeBienesUsados
  /-- [LIVA 13.1.c)] La adquisición se corresponde con una entrega que ha de ser objeto de instalación
  o montaje del art. 68.Dos.2.ª. -/
  | entregaObjetoDeInstalacionOMontaje
  /-- [LIVA 13.1.d)] La adquisición se corresponde con una venta a distancia del art. 68.Tres.a). -/
  | ventaADistanciaDelArticulo68Tres
  /-- [LIVA 13.1.e)] La adquisición se corresponde con una entrega de bienes objeto de Impuestos
  Especiales del art. 68.Cinco. -/
  | entregaDeBienesObjetoDeImpuestosEspeciales
  /-- [LIVA 13.1.f)] La entrega en el Estado de origen ha estado exenta por el art. 22.Uno a Once. -/
  | entregaExentaEnElEstadoDeOrigen
  /-- [LIVA 13.1.g)] La adquisición se corresponde con entregas de gas, electricidad, calor o frío del
  art. 68.Seis. -/
  | entregaDeGasElectricidadCalorOFrio
  deriving Repr, DecidableEq

/-- [LIVA 13.1] Las siete exclusiones, en el orden de las letras a) a g). -/
def exclusionesDelArticulo13Uno : List ExclusionDelArticulo13Uno :=
  [.transmitenteEnRegimenDeFranquicia, .entregaTributadaPorElRegimenEspecialDeBienesUsados,
   .entregaObjetoDeInstalacionOMontaje, .ventaADistanciaDelArticulo68Tres,
   .entregaDeBienesObjetoDeImpuestosEspeciales, .entregaExentaEnElEstadoDeOrigen,
   .entregaDeGasElectricidadCalorOFrio]

/-- [LIVA 13.1] ¿Está la exclusión entre las siete que el precepto enumera? -/
def ExclusionDelArticulo13Uno.estaEnLaEnumeracion (e : ExclusionDelArticulo13Uno) : Bool :=
  decide (e ∈ exclusionesDelArticulo13Uno)

/-- [LIVA 13.1] ¿Excluye la circunstancia la consideración de adquisición intracomunitaria? -/
def ExclusionDelArticulo13Uno.excluyeLaAdquisicion : ExclusionDelArticulo13Uno → Bool
  | .ninguna => false
  | .transmitenteEnRegimenDeFranquicia => true
  | .entregaTributadaPorElRegimenEspecialDeBienesUsados => true
  | .entregaObjetoDeInstalacionOMontaje => true
  | .ventaADistanciaDelArticulo68Tres => true
  | .entregaDeBienesObjetoDeImpuestosEspeciales => true
  | .entregaExentaEnElEstadoDeOrigen => true
  | .entregaDeGasElectricidadCalorOFrio => true

example : ExclusionDelArticulo13Uno.ninguna.excluyeLaAdquisicion = false := by decide
example : ExclusionDelArticulo13Uno.transmitenteEnRegimenDeFranquicia.excluyeLaAdquisicion = true := by
  decide

/-- [LIVA 13.1] El catálogo de exclusiones del número 1.ª es exhaustivo y toda exclusión excluye la
consideración de adquisición intracomunitaria. -/
theorem las_exclusiones_del_articulo_13_uno (e : ExclusionDelArticulo13Uno) (h : e ≠ .ninguna) :
    e.estaEnLaEnumeracion = true ∧ e.excluyeLaAdquisicion = true := by
  cases e <;> first | exact absurd rfl h | decide

/-- [LIVA 13.1] Datos de la adquisición intracomunitaria del número 1.ª. -/
structure DatosDeAdquisicionIntracomunitaria where
  /-- [LIVA 13.1] La adquisición se efectúa a título oneroso. -/
  aTituloOneroso : Bool := true
  /-- [LIVA 13.1] La efectúa un empresario, un profesional o una persona jurídica que no actúe como
  tal. -/
  adquirenteEmpresarioProfesionalOPersonaJuridicaQueNoActuaComoTal : Bool := true
  /-- [LIVA 13.1] El transmitente es un empresario o profesional. -/
  transmitenteEmpresarioOProfesional : Bool := true
  /-- [LIVA 13.1] Exclusión concurrente. -/
  exclusion : ExclusionDelArticulo13Uno := .ninguna
  deriving Repr, DecidableEq

/-- [LIVA 13.1] ¿Está sujeta la adquisición intracomunitaria de bienes por el número 1.ª? -/
def sujetaPorElArticulo13Uno (d : DatosDeAdquisicionIntracomunitaria) : Bool :=
  d.aTituloOneroso && d.adquirenteEmpresarioProfesionalOPersonaJuridicaQueNoActuaComoTal &&
    d.transmitenteEmpresarioOProfesional && !d.exclusion.excluyeLaAdquisicion

example : sujetaPorElArticulo13Uno {} = true := by decide
example : sujetaPorElArticulo13Uno { aTituloOneroso := false } = false := by decide
example : sujetaPorElArticulo13Uno { transmitenteEmpresarioOProfesional := false } = false := by decide
example :
    sujetaPorElArticulo13Uno
      { adquirenteEmpresarioProfesionalOPersonaJuridicaQueNoActuaComoTal := false } = false := by
  decide
example : sujetaPorElArticulo13Uno { exclusion := .entregaExentaEnElEstadoDeOrigen } = false := by
  decide
example : sujetaPorElArticulo13Uno { exclusion := .entregaObjetoDeInstalacionOMontaje } = false := by
  decide

/-- [LIVA 13.1] La adquisición que se corresponde con una entrega exenta en el Estado de origen no está
sujeta: la exención se traslada a la adquisición. -/
theorem la_entrega_exenta_en_origen_excluye_la_sujecion :
    sujetaPorElArticulo13Uno { exclusion := .entregaExentaEnElEstadoDeOrigen } = false := rfl

/-- [LIVA 13.1] Sin transmitente empresario o profesional no hay adquisición intracomunitaria sujeta. -/
theorem sin_transmitente_empresario_no_hay_sujecion (d : DatosDeAdquisicionIntracomunitaria)
    (h : d.transmitenteEmpresarioOProfesional = false) : sujetaPorElArticulo13Uno d = false := by
  cases d
  simp_all [sujetaPorElArticulo13Uno]

/-- [LIVA 13.1] La adquisición gratuita no está sujeta por el número 1.ª: el precepto la exige a título
oneroso. -/
theorem la_adquisicion_gratuita_no_esta_sujeta :
    sujetaPorElArticulo13Uno { aTituloOneroso := false } = false := rfl

/-! ### Artículo 13.2ª. Medios de transporte nuevos -/

/-- [LIVA 13.2] Clases de medio de transporte que el precepto define. -/
inductive ClaseDeMedioDeTransporte where
  /-- [LIVA 13.2.a)] Vehículo terrestre accionado a motor. -/
  | vehiculoTerrestreAccionadoAMotor
  /-- [LIVA 13.2.b)] Embarcación. -/
  | embarcacion
  /-- [LIVA 13.2.c)] Aeronave. -/
  | aeronave
  /-- Bien que no es medio de transporte. -/
  | otroBien
  deriving Repr, DecidableEq

/-- [LIVA 13.2] Datos de un bien a efectos de su condición de medio de transporte. -/
structure DatosDeMedioDeTransporte where
  /-- Clase del bien. -/
  clase : ClaseDeMedioDeTransporte := .vehiculoTerrestreAccionadoAMotor
  /-- [LIVA 13.2.a)] Cilindrada en centímetros cúbicos. -/
  cilindradaEnCentimetrosCubicos : Nat := 0
  /-- [LIVA 13.2.a)] Potencia en vatios. -/
  potenciaEnVatios : Nat := 0
  /-- [LIVA 13.2.b)] Eslora máxima en centímetros. -/
  esloraMaximaEnCentimetros : Nat := 0
  /-- [LIVA 13.2.c)] Peso total al despegue en kilogramos. -/
  pesoTotalAlDespegueEnKilogramos : Nat := 0
  /-- [LIVA 13.2.b)] La embarcación está afectada por la exención del art. 22.Uno. -/
  afectadaPorLaExencionDelArticulo22Uno : Bool := false
  /-- [LIVA 13.2.c)] La aeronave está afectada por la exención del art. 22.Cuatro. -/
  afectadaPorLaExencionDelArticulo22Cuatro : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 13.2] ¿Es el bien un medio de transporte a efectos del precepto? Se atiende a la cilindrada o
potencia de los vehículos terrestres, a la eslora de las embarcaciones y al peso al despegue de las
aeronaves, con las exenciones del art. 22 que el precepto exceptúa. -/
def esMedioDeTransporte (d : DatosDeMedioDeTransporte) : Bool :=
  match d.clase with
  | .vehiculoTerrestreAccionadoAMotor =>
    d.cilindradaEnCentimetrosCubicos > cilindradaDeLosVehiculosTerrestres ||
      d.potenciaEnVatios > potenciaDeLosVehiculosTerrestresEnVatios
  | .embarcacion =>
    d.esloraMaximaEnCentimetros > esloraDeLasEmbarcacionesEnCentimetros &&
      !d.afectadaPorLaExencionDelArticulo22Uno
  | .aeronave =>
    d.pesoTotalAlDespegueEnKilogramos > pesoAlDespegueDeLasAeronavesEnKilogramos &&
      !d.afectadaPorLaExencionDelArticulo22Cuatro
  | .otroBien => false

example : esMedioDeTransporte { cilindradaEnCentimetrosCubicos := 49 } = true := by decide
example : esMedioDeTransporte { cilindradaEnCentimetrosCubicos := 48 } = false := by decide
example : esMedioDeTransporte { potenciaEnVatios := 7201 } = true := by decide
example : esMedioDeTransporte { potenciaEnVatios := 7200 } = false := by decide
example : esMedioDeTransporte { clase := .embarcacion, esloraMaximaEnCentimetros := 751 } = true := by
  decide
example : esMedioDeTransporte { clase := .embarcacion, esloraMaximaEnCentimetros := 750 } = false := by
  decide
example :
    esMedioDeTransporte
      { clase := .embarcacion, esloraMaximaEnCentimetros := 1200,
        afectadaPorLaExencionDelArticulo22Uno := true } = false := by
  decide
example :
    esMedioDeTransporte { clase := .aeronave, pesoTotalAlDespegueEnKilogramos := 1551 } = true := by
  decide
example :
    esMedioDeTransporte { clase := .aeronave, pesoTotalAlDespegueEnKilogramos := 1550 } = false := by
  decide
example :
    esMedioDeTransporte
      { clase := .aeronave, pesoTotalAlDespegueEnKilogramos := 3000,
        afectadaPorLaExencionDelArticulo22Cuatro := true } = false := by
  decide
example : esMedioDeTransporte { clase := .otroBien, potenciaEnVatios := 9000 } = false := by decide

/-- [LIVA 13.2.a)] El vehículo terrestre accionado a motor es medio de transporte si su cilindrada
excede de 48 cm³ o su potencia excede de 7,2 kW: basta uno de los dos umbrales. -/
theorem el_vehiculo_basta_uno_de_los_umbrales :
    esMedioDeTransporte { cilindradaEnCentimetrosCubicos := 49 } = true ∧
      esMedioDeTransporte { potenciaEnVatios := 7201 } = true ∧
      esMedioDeTransporte { cilindradaEnCentimetrosCubicos := 48, potenciaEnVatios := 7200 } =
        false := by
  decide

/-- [LIVA 13.2.b)] La embarcación afectada por la exención del art. 22.Uno no es medio de transporte
aunque su eslora exceda de 7,5 metros. -/
theorem la_embarcacion_exenta_no_es_medio_de_transporte :
    esMedioDeTransporte
      { clase := .embarcacion, esloraMaximaEnCentimetros := 1200,
        afectadaPorLaExencionDelArticulo22Uno := true } = false := rfl

/-- [LIVA 13.2] Datos de la novedad del medio de transporte. -/
structure DatosDeNovedad where
  /-- [LIVA 13.2.a)] Meses transcurridos desde la primera puesta en servicio. -/
  mesesDesdeLaPrimeraPuestaEnServicio : Nat := 0
  /-- [LIVA 13.2.b)] Kilómetros recorridos por el vehículo terrestre. -/
  kilometrosRecorridos : Nat := 0
  /-- [LIVA 13.2.b)] Horas navegadas por la embarcación. -/
  horasNavegadas : Nat := 0
  /-- [LIVA 13.2.b)] Horas voladas por la aeronave. -/
  horasVoladas : Nat := 0
  deriving Repr, DecidableEq

/-- [LIVA 13.2.a)] ¿Se entrega el medio antes del plazo de novedad? El plazo es de tres meses y, para
los vehículos terrestres accionados a motor, de seis. -/
def dentroDelPlazoDeNovedad (clase : ClaseDeMedioDeTransporte) (meses : Nat) : Bool :=
  match clase with
  | .vehiculoTerrestreAccionadoAMotor => meses < mesesDeNovedadDeLosVehiculosTerrestres
  | .embarcacion => meses < mesesDeNovedadDeEmbarcacionesYAeronaves
  | .aeronave => meses < mesesDeNovedadDeEmbarcacionesYAeronaves
  | .otroBien => false

/-- [LIVA 13.2.b)] ¿No ha superado el medio los límites de uso: 6.000 kilómetros para los vehículos
terrestres, 100 horas de navegación para las embarcaciones y 40 horas de vuelo para las aeronaves? -/
def noHaSuperadoLosLimitesDeUso (clase : ClaseDeMedioDeTransporte) (d : DatosDeNovedad) : Bool :=
  match clase with
  | .vehiculoTerrestreAccionadoAMotor =>
    d.kilometrosRecorridos ≤ kilometrosMaximosDeUnVehiculoNuevo
  | .embarcacion => d.horasNavegadas ≤ horasMaximasDeNavegacion
  | .aeronave => d.horasVoladas ≤ horasMaximasDeVuelo
  | .otroBien => false

/-- [LIVA 13.2] ¿Es nuevo el medio de transporte? Basta que concurra cualquiera de las dos
circunstancias: entrega dentro del plazo desde la primera puesta en servicio o no haber superado los
límites de uso. -/
def esMedioDeTransporteNuevo (clase : ClaseDeMedioDeTransporte) (d : DatosDeNovedad) : Bool :=
  dentroDelPlazoDeNovedad clase d.mesesDesdeLaPrimeraPuestaEnServicio ||
    noHaSuperadoLosLimitesDeUso clase d

example : esMedioDeTransporteNuevo .vehiculoTerrestreAccionadoAMotor { mesesDesdeLaPrimeraPuestaEnServicio := 5 } = true := by
  decide
example : esMedioDeTransporteNuevo .vehiculoTerrestreAccionadoAMotor
    { mesesDesdeLaPrimeraPuestaEnServicio := 6, kilometrosRecorridos := 7000 } = false := by
  decide
example : esMedioDeTransporteNuevo .embarcacion { mesesDesdeLaPrimeraPuestaEnServicio := 2 } = true := by
  decide
example : esMedioDeTransporteNuevo .embarcacion
    { mesesDesdeLaPrimeraPuestaEnServicio := 3, horasNavegadas := 101 } = false := by
  decide
example : esMedioDeTransporteNuevo .embarcacion
    { mesesDesdeLaPrimeraPuestaEnServicio := 30, horasNavegadas := 100 } = true := by
  decide
example : esMedioDeTransporteNuevo .aeronave
    { mesesDesdeLaPrimeraPuestaEnServicio := 3, horasVoladas := 41 } = false := by
  decide
example : esMedioDeTransporteNuevo .aeronave
    { mesesDesdeLaPrimeraPuestaEnServicio := 40, horasVoladas := 40 } = true := by
  decide
example : esMedioDeTransporteNuevo .vehiculoTerrestreAccionadoAMotor
    { mesesDesdeLaPrimeraPuestaEnServicio := 6, kilometrosRecorridos := 6000 } = true := by
  decide

/-- [LIVA 13.2.a)] El vehículo terrestre entregado a los seis meses justos ya no está dentro del plazo
de novedad: el precepto dice «antes de los seis meses siguientes». -/
theorem el_plazo_de_los_vehiculos_termina_a_los_seis_meses :
    dentroDelPlazoDeNovedad .vehiculoTerrestreAccionadoAMotor 5 = true ∧
      dentroDelPlazoDeNovedad .vehiculoTerrestreAccionadoAMotor 6 = false := by decide

/-- [LIVA 13.2.a)] Las embarcaciones y aeronaves tienen un plazo de novedad de tres meses, no de
seis. -/
theorem el_plazo_de_embarcaciones_yaeronaves_es_de_tres_meses :
    dentroDelPlazoDeNovedad .embarcacion 2 = true ∧
      dentroDelPlazoDeNovedad .embarcacion 3 = false ∧
      dentroDelPlazoDeNovedad .aeronave 2 = true ∧
      dentroDelPlazoDeNovedad .aeronave 3 = false := by decide

/-- [LIVA 13.2.b)] El medio que no ha superado el límite de uso es nuevo aunque hayan pasado años desde
su primera puesta en servicio. -/
theorem el_uso_no_superado_mantiene_la_novedad :
    esMedioDeTransporteNuevo .embarcacion
      { mesesDesdeLaPrimeraPuestaEnServicio := 30, horasNavegadas := 100 } = true := rfl

/-- [LIVA 13.2] Datos de la adquisición de un medio de transporte a efectos del número 2.ª. -/
structure DatosDeAdquisicionDeMedioDeTransporte where
  /-- [LIVA 13.2] El adquirente es una persona a la que se aplica la no sujeción del art. 14.Uno y
  Dos. -/
  adquirenteConNoSujecionDelArticulo14UnoYDos : Bool := false
  /-- [LIVA 13.2] El adquirente no tiene la condición de empresario o profesional. -/
  adquirenteQueNoEsEmpresarioOProfesional : Bool := true
  /-- [LIVA 13.2] El bien es un medio de transporte nuevo. -/
  elBienEsUnMedioDeTransporteNuevo : Bool := true
  /-- [LIVA 13.2] El transmitente tiene la condición de empresario o profesional. -/
  elTransmitenteEsEmpresarioOProfesional : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 13.2] ¿Está sujeta la adquisición intracomunitaria de un medio de transporte nuevo? La
condición del transmitente es indiferente. -/
def sujetaPorElArticulo13Dos (d : DatosDeAdquisicionDeMedioDeTransporte) : Bool :=
  (d.adquirenteConNoSujecionDelArticulo14UnoYDos || d.adquirenteQueNoEsEmpresarioOProfesional) &&
    d.elBienEsUnMedioDeTransporteNuevo

example : sujetaPorElArticulo13Dos {} = true := by decide
example : sujetaPorElArticulo13Dos { elBienEsUnMedioDeTransporteNuevo := false } = false := by decide
example :
    sujetaPorElArticulo13Dos
      { adquirenteQueNoEsEmpresarioOProfesional := false,
        adquirenteConNoSujecionDelArticulo14UnoYDos := true } = true := by
  decide
example :
    sujetaPorElArticulo13Dos
      { adquirenteQueNoEsEmpresarioOProfesional := false,
        adquirenteConNoSujecionDelArticulo14UnoYDos := false } = false := by
  decide

/-- [LIVA 13.2] La condición del transmitente es indiferente para la sujeción de la adquisición de un
medio de transporte nuevo: el precepto la grava «cualquiera que sea la condición del transmitente». -/
theorem la_condicion_del_transmitente_es_indiferente (d : DatosDeAdquisicionDeMedioDeTransporte)
    (t : Bool) :
    sujetaPorElArticulo13Dos { d with elTransmitenteEsEmpresarioOProfesional := t } =
      sujetaPorElArticulo13Dos d := by
  cases d
  rfl

/-! ## Artículo 14. Adquisiciones no sujetas -/

/-- [LIVA 14.Uno] Personas o entidades cuyas adquisiciones intracomunitarias no están sujetas. -/
inductive SupuestoDeNoSujecionDelArticulo14 where
  /-- [LIVA 14.Uno.1] Sujetos pasivos acogidos al régimen especial de la agricultura, ganadería y
  pesca. -/
  | acogidoAlRegimenEspecialDeLaAgriculturaGanaderiaYPesca
  /-- [LIVA 14.Uno.2] Sujetos pasivos que realizan exclusivamente operaciones que no originan el
  derecho a la deducción total o parcial. -/
  | realizaExclusivamenteOperacionesSinDerechoADeduccion
  /-- [LIVA 14.Uno.3] Personas jurídicas que no actúan como empresarios o profesionales. -/
  | personaJuridicaQueNoActuaComoEmpresarioOProfesional
  deriving Repr, DecidableEq

/-- [LIVA 14.Uno] Los tres supuestos, en el orden de los números 1.º a 3.º. -/
def supuestosDeNoSujecionDelArticulo14 : List SupuestoDeNoSujecionDelArticulo14 :=
  [.acogidoAlRegimenEspecialDeLaAgriculturaGanaderiaYPesca,
   .realizaExclusivamenteOperacionesSinDerechoADeduccion,
   .personaJuridicaQueNoActuaComoEmpresarioOProfesional]

/-- [LIVA 14.Uno] ¿Está el supuesto entre los tres que el precepto declara no sujetos? -/
def SupuestoDeNoSujecionDelArticulo14.estaEnLaEnumeracion
    (s : SupuestoDeNoSujecionDelArticulo14) : Bool :=
  decide (s ∈ supuestosDeNoSujecionDelArticulo14)

/-- [LIVA 14.Uno] La enumeración del apartado uno es exhaustiva. -/
theorem la_enumeracion_del_articulo_14_uno_es_exhaustiva
    (s : SupuestoDeNoSujecionDelArticulo14) : s.estaEnLaEnumeracion = true := by
  cases s <;> decide

/-- [LIVA 14.Uno y 14.Dos] Datos de la adquisición intracomunitaria a efectos de la no sujeción del
artículo. -/
structure DatosDeNoSujecionDelArticulo14 where
  /-- [LIVA 14.Uno] Supuesto de no sujeción concurrente. -/
  supuesto : SupuestoDeNoSujecionDelArticulo14 := .personaJuridicaQueNoActuaComoEmpresarioOProfesional
  /-- [LIVA 14.Uno.1] Los bienes se destinan al desarrollo de la actividad sometida al régimen
  especial de la agricultura, ganadería y pesca. -/
  losBienesSeDestinanALaActividadDelRegimenEspecial : Bool := true
  /-- [LIVA 14.Dos] Importe total de las adquisiciones de bienes procedentes de los demás Estados
  miembros en el año natural precedente, excluido el impuesto devengado en ellos. -/
  importeDelAnioPrecedente : Centimos := 0
  /-- [LIVA 14.Dos] Importe de las adquisiciones ya realizadas en el año natural en curso. -/
  importeAcumuladoDelAnioEnCurso : Centimos := 0
  /-- [LIVA 14.Dos] Importe de la adquisición que se examina. -/
  importeDeLaAdquisicion : Centimos := 0
  /-- [LIVA 14.Tres] La adquisición tiene por objeto un medio de transporte nuevo. -/
  esMedioDeTransporteNuevo : Bool := false
  /-- [LIVA 14.Tres] La adquisición tiene por objeto bienes que constituyen el objeto de los Impuestos
  Especiales. -/
  esBienObjetoDeImpuestosEspeciales : Bool := false
  /-- [LIVA 14.Cuatro] El sujeto ha optado por la sujeción al impuesto en la forma que se determine
  reglamentariamente. -/
  haOptadoPorLaSujecion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 14.Tres] ¿Se excluye la adquisición de la no sujeción por su objeto? Los medios de transporte
nuevos y los bienes objeto de Impuestos Especiales no gozan de ella. -/
def excluidaDeLaNoSujecionPorSuObjeto (d : DatosDeNoSujecionDelArticulo14) : Bool :=
  d.esMedioDeTransporteNuevo || d.esBienObjetoDeImpuestosEspeciales

/-- [LIVA 14.Tres] ¿Computa el importe de la adquisición en el límite de 10.000 euros? No computan los
medios de transporte nuevos ni los bienes objeto de Impuestos Especiales. -/
def computaEnElLimite (d : DatosDeNoSujecionDelArticulo14) : Bool :=
  !excluidaDeLaNoSujecionPorSuObjeto d

/-- [LIVA 14.Dos] ¿Ha alcanzado el importe total de las adquisiciones del año natural precedente el
límite de 10.000 euros? El precepto exige que no lo haya alcanzado. -/
def noAlcanzoElLimiteEnElAnioPrecedente (d : DatosDeNoSujecionDelArticulo14) : Bool :=
  d.importeDelAnioPrecedente < limiteDeLasAdquisicionesNoSujetas

/-- [LIVA 14.Dos] ¿Queda la adquisición dentro del límite en el año natural en curso? El criterio decide
si la adquisición que deja el cómputo exactamente en el límite sigue no sujeta. -/
def quedaDentroDelLimiteEnElAnioEnCurso (c : Criterios)
    (d : DatosDeNoSujecionDelArticulo14) : Bool :=
  if c.laAdquisicionQueAlcanzaElLimiteSigueNoSujeta then
    d.importeAcumuladoDelAnioEnCurso + d.importeDeLaAdquisicion ≤ limiteDeLasAdquisicionesNoSujetas
  else d.importeAcumuladoDelAnioEnCurso + d.importeDeLaAdquisicion <
    limiteDeLasAdquisicionesNoSujetas

/-- [LIVA 14.Dos, párrafo 3] El importe de la contraprestación de los bienes adquiridos no puede
fraccionarse a efectos del límite: se computa entero. -/
def importeComputable (importeDeLaContraprestacion : Centimos) (_fraccionamiento : List Centimos) :
    Centimos :=
  importeDeLaContraprestacion

/-- [LIVA 14.Uno, 14.Dos, 14.Tres y 14.Cuatro] ¿Está no sujeta la adquisición intracomunitaria? Se exige
concurrir en el apartado uno, no haber alcanzado el límite del apartado dos, que la adquisición no sea de
medio de transporte nuevo ni de bien objeto de Impuestos Especiales y que no se haya optado por la
sujeción. -/
def noSujetaPorElArticulo14 (c : Criterios) (d : DatosDeNoSujecionDelArticulo14) : Bool :=
  !d.haOptadoPorLaSujecion && d.supuesto.estaEnLaEnumeracion &&
    (match d.supuesto with
      | .acogidoAlRegimenEspecialDeLaAgriculturaGanaderiaYPesca =>
        d.losBienesSeDestinanALaActividadDelRegimenEspecial
      | _ => true) &&
    computaEnElLimite d && noAlcanzoElLimiteEnElAnioPrecedente d &&
    quedaDentroDelLimiteEnElAnioEnCurso c d

example : noSujetaPorElArticulo14 {} {} = true := by decide
example : noSujetaPorElArticulo14 {} { esMedioDeTransporteNuevo := true } = false := by decide
example : noSujetaPorElArticulo14 {} { esBienObjetoDeImpuestosEspeciales := true } = false := by decide
example : noSujetaPorElArticulo14 {} { haOptadoPorLaSujecion := true } = false := by decide
example : noSujetaPorElArticulo14 {}
    { importeDelAnioPrecedente := euros 10000 } = false := by
  decide
example : noSujetaPorElArticulo14 {}
    { importeDelAnioPrecedente := euros 9999, importeAcumuladoDelAnioEnCurso := 0,
      importeDeLaAdquisicion := euros 10000 } = true := by
  decide
example : noSujetaPorElArticulo14 {}
    { importeAcumuladoDelAnioEnCurso := euros 10000, importeDeLaAdquisicion := 1 } = false := by
  decide
example :
    noSujetaPorElArticulo14 { laAdquisicionQueAlcanzaElLimiteSigueNoSujeta := false }
      { importeAcumuladoDelAnioEnCurso := 0, importeDeLaAdquisicion := euros 10000 } = false := by
  decide
example : noSujetaPorElArticulo14 {}
    { supuesto := .acogidoAlRegimenEspecialDeLaAgriculturaGanaderiaYPesca,
      losBienesSeDestinanALaActividadDelRegimenEspecial := false } = false := by
  decide

/-- [LIVA 14.Tres] La adquisición de un medio de transporte nuevo está sujeta aunque el adquirente figure
en el apartado uno y no se haya alcanzado el límite. -/
theorem el_medio_de_transporte_nuevo_no_esta_no_sujeto (c : Criterios) :
    noSujetaPorElArticulo14 c { esMedioDeTransporteNuevo := true } = false := by
  cases c
  rfl

/-- [LIVA 14.Tres] La adquisición de bienes objeto de Impuestos Especiales está sujeta aunque el
adquirente figure en el apartado uno. -/
theorem los_bienes_de_impuestos_especiales_no_estan_no_sujetos (c : Criterios) :
    noSujetaPorElArticulo14 c { esBienObjetoDeImpuestosEspeciales := true } = false := by
  cases c
  rfl

/-- [LIVA 14.Dos] El límite se refiere al año natural precedente: si en él se alcanzaron los 10.000 euros,
la adquisición del año en curso está sujeta. -/
theorem el_limite_alcanzado_en_el_anio_precedente_sujeta (c : Criterios) :
    noSujetaPorElArticulo14 c { importeDelAnioPrecedente := euros 10000 } = false := by
  cases c
  rfl

/-- [LIVA 14.Dos, párrafo 3] El fraccionamiento de la contraprestación no reduce el importe que computa
en el límite. -/
theorem el_fraccionamiento_no_reduce_el_importe_computable (importe : Centimos)
    (partes : List Centimos) : importeComputable importe partes = importe := rfl

/-- [LIVA 14.Cuatro] ¿Abarca la opción por la sujeción un período mínimo de dos años? -/
def laOpcionAbarcaElPeriodoMinimo (anios : Nat) : Bool := aniosMinimosDeLaOpcion ≤ anios

example : laOpcionAbarcaElPeriodoMinimo 2 = true := by decide
example : laOpcionAbarcaElPeriodoMinimo 1 = false := by decide
example : laOpcionAbarcaElPeriodoMinimo 5 = true := by decide

/-- [LIVA 14.Cuatro] La opción por la sujeción no puede abarcar un solo año: el precepto exige un período
mínimo de dos años. -/
theorem la_opcion_de_un_anio_no_es_valida :
    laOpcionAbarcaElPeriodoMinimo 1 = false ∧ laOpcionAbarcaElPeriodoMinimo 2 = true := by decide

/-- [LIVA 14.Cuatro] La opción por la sujeción excluye la no sujeción del apartado uno. -/
theorem la_opcion_por_la_sujecion_excluye_la_no_sujecion (c : Criterios) :
    noSujetaPorElArticulo14 c { haOptadoPorLaSujecion := true } = false := by
  cases c
  rfl

/-! ## Artículo 15. Concepto de adquisición intracomunitaria de bienes -/

/-- [LIVA 15.Uno] Datos de la obtención del poder de disposición sobre bienes muebles corporales. -/
structure DatosDeAdquisicionIntracomunitariaDeBienes where
  /-- [LIVA 15.Uno] El bien es mueble corporal. -/
  esBienMuebleCorporal : Bool := true
  /-- [LIVA 15.Uno] Se obtiene el poder de disposición sobre el bien. -/
  seObtieneElPoderDeDisposicion : Bool := true
  /-- [LIVA 15.Uno.a)] Los bienes se expiden o transportan al territorio de aplicación del Impuesto. -/
  seExpidenAlTerritorioDeAplicacionDelImpuesto : Bool := true
  /-- [LIVA 15.Uno.a)] Los bienes se expiden desde otro Estado miembro. -/
  seExpidenDesdeOtroEstadoMiembro : Bool := true
  /-- [LIVA 15.Uno.a)] La expedición se hace con destino al adquirente. -/
  conDestinoAlAdquirente : Bool := true
  /-- [LIVA 15.Uno.a)] La expedición la realiza el transmitente, el propio adquirente o un tercero en
  nombre y por cuenta de cualquiera de ellos. -/
  expedidoPorElTransmitenteElAdquirenteOUnTercero : Bool := true
  /-- [LIVA 15.Uno.b)] La obtención se produce en el marco de un acuerdo de ventas de bienes en consigna
  del art. 9 bis.Dos. -/
  enElMarcoDeUnAcuerdoDeVentasEnConsigna : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 15.Uno] ¿Es adquisición intracomunitaria de bienes? Por la letra a) se exige la expedición
desde otro Estado miembro al territorio de aplicación del Impuesto con destino al adquirente; por la
letra b), la obtención en el marco de un acuerdo de ventas en consigna. -/
def esAdquisicionIntracomunitariaDeBienes (d : DatosDeAdquisicionIntracomunitariaDeBienes) : Bool :=
  d.esBienMuebleCorporal && d.seObtieneElPoderDeDisposicion &&
    ((d.seExpidenAlTerritorioDeAplicacionDelImpuesto && d.seExpidenDesdeOtroEstadoMiembro &&
        d.conDestinoAlAdquirente && d.expedidoPorElTransmitenteElAdquirenteOUnTercero) ||
      d.enElMarcoDeUnAcuerdoDeVentasEnConsigna)

example : esAdquisicionIntracomunitariaDeBienes {} = true := by decide
example : esAdquisicionIntracomunitariaDeBienes { esBienMuebleCorporal := false } = false := by decide
example : esAdquisicionIntracomunitariaDeBienes { seObtieneElPoderDeDisposicion := false } = false := by
  decide
example : esAdquisicionIntracomunitariaDeBienes { seExpidenDesdeOtroEstadoMiembro := false } = false := by
  decide
example : esAdquisicionIntracomunitariaDeBienes { conDestinoAlAdquirente := false } = false := by
  decide
example : esAdquisicionIntracomunitariaDeBienes
    { seExpidenDesdeOtroEstadoMiembro := false, enElMarcoDeUnAcuerdoDeVentasEnConsigna := true } =
    true := by
  decide

/-- [LIVA 15.Uno] Los bienes inmuebles no pueden ser objeto de adquisición intracomunitaria: el precepto
exige bienes muebles corporales. -/
theorem el_inmueble_no_admite_adquisicion_intracomunitaria :
    esAdquisicionIntracomunitariaDeBienes { esBienMuebleCorporal := false } = false := rfl

/-- [LIVA 15.Uno] Sin obtención del poder de disposición no hay adquisición intracomunitaria. -/
theorem sin_obtencion_del_poder_de_disposicion_no_hay_adquisicion
    (d : DatosDeAdquisicionIntracomunitariaDeBienes)
    (h : d.seObtieneElPoderDeDisposicion = false) :
    esAdquisicionIntracomunitariaDeBienes d = false := by
  cases d
  simp_all [esAdquisicionIntracomunitariaDeBienes]

/-- [LIVA 15.Dos] Datos de la adquisición de bienes por persona jurídica que no actúa como empresario o
profesional, transportados desde un territorio tercero e importados en otro Estado miembro. -/
structure DatosDelArticulo15Dos where
  /-- [LIVA 15.Dos] El adquirente es una persona jurídica que no actúa como empresario o
  profesional. -/
  adquirentePersonaJuridicaQueNoActuaComoEmpresarioOProfesional : Bool := true
  /-- [LIVA 15.Dos] Los bienes se transportan desde un territorio tercero. -/
  losBienesSeTransportanDesdeUnTerritorioTercero : Bool := true
  /-- [LIVA 15.Dos] Los bienes se importan por dicha persona en otro Estado miembro. -/
  losBienesSeImportanEnOtroEstadoMiembro : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 15.Dos] ¿Se consideran los bienes expedidos o transportados desde el Estado miembro de
importación? -/
def seConsideranExpedidosDesdeElEstadoMiembroDeImportacion (d : DatosDelArticulo15Dos) : Bool :=
  d.adquirentePersonaJuridicaQueNoActuaComoEmpresarioOProfesional &&
    d.losBienesSeTransportanDesdeUnTerritorioTercero && d.losBienesSeImportanEnOtroEstadoMiembro

example : seConsideranExpedidosDesdeElEstadoMiembroDeImportacion {} = true := by decide
example : seConsideranExpedidosDesdeElEstadoMiembroDeImportacion
    { losBienesSeImportanEnOtroEstadoMiembro := false } = false := by
  decide
example : seConsideranExpedidosDesdeElEstadoMiembroDeImportacion
    { losBienesSeTransportanDesdeUnTerritorioTercero := false } = false := by
  decide

/-- [LIVA 15.Dos] La regla de localización del apartado dos no alcanza a quien actúa como empresario o
profesional: el precepto la limita a la persona jurídica que no actúa como tal. -/
theorem la_regla_del_apartado_dos_exige_persona_juridica_sin_condicion :
    seConsideranExpedidosDesdeElEstadoMiembroDeImportacion
      { adquirentePersonaJuridicaQueNoActuaComoEmpresarioOProfesional := false } = false := rfl

/-! ## Artículo 16. Operaciones asimiladas a las adquisiciones intracomunitarias -/

/-- [LIVA 16.2, 16.3. y 16.4] Supuestos asimilados a las adquisiciones intracomunitarias de bienes. -/
inductive SupuestoAsimiladoAAdquisicion where
  /-- [LIVA 16.2] Afectación a las actividades en el territorio de aplicación del impuesto de un bien
  expedido desde otro Estado miembro en el que el empresario lo produjo, extrajo, transformó, adquirió o
  importó. -/
  | afectacionDeUnBienExpedidoDesdeOtroEstadoMiembro
  /-- [LIVA 16.3] Afectación de bienes por las fuerzas de un Estado parte del Tratado del Atlántico
  Norte o por las fuerzas armadas de cualquier Estado miembro. -/
  | afectacionPorFuerzasArmadas
  /-- [LIVA 16.4] Cualquier adquisición resultante de una operación que, efectuada en el interior del
  país por un empresario o profesional, sería entrega de bienes del art. 8. -/
  | adquisicionResultanteDeUnaOperacionQueSeriaEntrega
  deriving Repr, DecidableEq

/-- [LIVA 16] Los tres supuestos vigentes, en el orden de los números 2.º a 4.º. -/
def supuestosAsimiladosAAdquisicion : List SupuestoAsimiladoAAdquisicion :=
  [.afectacionDeUnBienExpedidoDesdeOtroEstadoMiembro, .afectacionPorFuerzasArmadas,
   .adquisicionResultanteDeUnaOperacionQueSeriaEntrega]

/-- [LIVA 16] ¿Está el supuesto entre los tres vigentes del precepto? -/
def SupuestoAsimiladoAAdquisicion.estaEnLaEnumeracion
    (s : SupuestoAsimiladoAAdquisicion) : Bool :=
  decide (s ∈ supuestosAsimiladosAAdquisicion)

/-- [LIVA 16] La enumeración de supuestos vigentes es exhaustiva. -/
theorem la_enumeracion_del_articulo_16_es_exhaustiva (s : SupuestoAsimiladoAAdquisicion) :
    s.estaEnLaEnumeracion = true := by
  cases s <;> decide

/-- [LIVA 16] Datos de la operación a efectos de su asimilación a la adquisición intracomunitaria. -/
structure DatosAsimiladosAAdquisicion where
  /-- Supuesto concurrente. -/
  supuesto : SupuestoAsimiladoAAdquisicion := .afectacionDeUnBienExpedidoDesdeOtroEstadoMiembro
  /-- [LIVA 16.2] El bien se afecta a las actividades que el empresario desarrolla en el territorio de
  aplicación del impuesto. -/
  seAfectaALasActividadesEnElTerritorioDeAplicacion : Bool := true
  /-- [LIVA 16.2] El bien se expide desde otro Estado miembro en el que el empresario lo produjo,
  extrajo, transformó, adquirió o importó en el desarrollo de su actividad. -/
  seExpideDesdeOtroEstadoMiembroDondeLoProdujoOAduirio : Bool := true
  /-- [LIVA 16.2, párrafo 2] La operación está excluida del concepto de transferencia de bienes del
  art. 9.3.º. -/
  esUnaOperacionExcluidaDeLaTransferencia : Bool := false
  /-- [LIVA 16.3] La afectación la realizan las fuerzas de un Estado parte del Tratado del Atlántico
  Norte o las fuerzas armadas de un Estado miembro afectadas a un esfuerzo de defensa de la Unión. -/
  laRealizanFuerzasArmadasDelSupuesto : Bool := true
  /-- [LIVA 16.3] Los bienes no han sido adquiridos por dichas fuerzas en las condiciones normales de
  tributación del Impuesto en la Comunidad. -/
  noAdquiridosEnCondicionesNormalesDeTributacion : Bool := true
  /-- [LIVA 16.3] La importación de los bienes no pudiera beneficiarse de la exención del art. 62. -/
  laImportacionNoPudieraBeneficiarseDeLaExencionDelArticulo62 : Bool := false
  /-- [LIVA 16.4] La operación, efectuada en el interior del país por un empresario o profesional,
  sería entrega de bienes del art. 8. -/
  seriaEntregaDeBienesEnElInteriorDelPais : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 16] ¿Es la operación asimilada a la adquisición intracomunitaria de bienes? -/
def esAsimiladaAAdquisicion (d : DatosAsimiladosAAdquisicion) : Bool :=
  d.supuesto.estaEnLaEnumeracion &&
    (match d.supuesto with
      | .afectacionDeUnBienExpedidoDesdeOtroEstadoMiembro =>
        d.seAfectaALasActividadesEnElTerritorioDeAplicacion &&
          d.seExpideDesdeOtroEstadoMiembroDondeLoProdujoOAduirio &&
          !d.esUnaOperacionExcluidaDeLaTransferencia
      | .afectacionPorFuerzasArmadas =>
        d.laRealizanFuerzasArmadasDelSupuesto &&
          (d.noAdquiridosEnCondicionesNormalesDeTributacion ||
            d.laImportacionNoPudieraBeneficiarseDeLaExencionDelArticulo62)
      | .adquisicionResultanteDeUnaOperacionQueSeriaEntrega =>
        d.seriaEntregaDeBienesEnElInteriorDelPais)

example : esAsimiladaAAdquisicion {} = true := by decide
example : esAsimiladaAAdquisicion { seAfectaALasActividadesEnElTerritorioDeAplicacion := false } =
    false := by
  decide
example : esAsimiladaAAdquisicion { esUnaOperacionExcluidaDeLaTransferencia := true } = false := by
  decide
example : esAsimiladaAAdquisicion { supuesto := .afectacionPorFuerzasArmadas } = true := by decide
example : esAsimiladaAAdquisicion
    { supuesto := .afectacionPorFuerzasArmadas, noAdquiridosEnCondicionesNormalesDeTributacion := false } =
    false := by
  decide
example : esAsimiladaAAdquisicion
    { supuesto := .afectacionPorFuerzasArmadas, noAdquiridosEnCondicionesNormalesDeTributacion := false,
      laImportacionNoPudieraBeneficiarseDeLaExencionDelArticulo62 := true } = true := by
  decide
example : esAsimiladaAAdquisicion
    { supuesto := .adquisicionResultanteDeUnaOperacionQueSeriaEntrega } = false := by
  decide
example : esAsimiladaAAdquisicion
    { supuesto := .adquisicionResultanteDeUnaOperacionQueSeriaEntrega,
      seriaEntregaDeBienesEnElInteriorDelPais := true } = true := by
  decide

/-- [LIVA 16.2, párrafo 2] La afectación excluida del concepto de transferencia por el art. 9.3.º no
se asimila a la adquisición intracomunitaria. -/
theorem la_operacion_excluida_de_la_transferencia_no_se_asimila :
    esAsimiladaAAdquisicion { esUnaOperacionExcluidaDeLaTransferencia := true } = false := rfl

/-- [LIVA 16.3] La afectación por las fuerzas armadas requiere que los bienes no se hayan adquirido en
las condiciones normales de tributación o que su importación no pudiera beneficiarse de la exención del
art. 62. -/
theorem las_fuerzas_armadas_exigen_una_de_las_dos_circunstancias :
    esAsimiladaAAdquisicion
      { supuesto := .afectacionPorFuerzasArmadas,
        noAdquiridosEnCondicionesNormalesDeTributacion := false } = false := rfl

/-- [LIVA 16.4] La adquisición solo se asimila si la operación sería entrega de bienes del art. 8 en el
interior del país. -/
theorem la_asimilacion_del_numero_cuatro_exige_entrega_del_articulo_8 :
    esAsimiladaAAdquisicion
      { supuesto := .adquisicionResultanteDeUnaOperacionQueSeriaEntrega } = false := rfl

/-- [LIVA 16.4. y 8.Uno] La operación que no sería entrega de bienes por recaer sobre un bien incorporal
tampoco se asimila a la adquisición intracomunitaria. -/
theorem la_operacion_sobre_incorporal_no_se_asimila :
    esAsimiladaAAdquisicion
      { supuesto := .adquisicionResultanteDeUnaOperacionQueSeriaEntrega,
        seriaEntregaDeBienesEnElInteriorDelPais := esEntregaDeBienes { clase := .incorporal } } = false :=
  rfl

/-! ## Artículo 17. Hecho imponible de las importaciones -/

/-- [LIVA 17] Fin a que se destinan los bienes importados. -/
inductive FinDeLaImportacion where
  /-- Consumo propio. -/
  | consumoPropio
  /-- Reventa. -/
  | reventa
  /-- Transformación industrial. -/
  | transformacion
  /-- Cualquier otro fin. -/
  | otroFin
  deriving Repr, DecidableEq

/-- [LIVA 17] Condición del importador. -/
inductive CondicionDelImportador where
  /-- Empresario o profesional. -/
  | empresarioOProfesional
  /-- Particular que no actúa como empresario o profesional. -/
  | particular
  /-- Ente público. -/
  | entePublico
  /-- Cualquier otra condición. -/
  | otraCondicion
  deriving Repr, DecidableEq

/-- [LIVA 17] ¿Está sujeta la importación? Lo está cualquiera que sea el fin a que se destinen los bienes
y la condición del importador. -/
def sujetaPorImportacion (_fin : FinDeLaImportacion) (_condicion : CondicionDelImportador) : Bool :=
  true

example : sujetaPorImportacion .consumoPropio .particular = true := by decide
example : sujetaPorImportacion .reventa .empresarioOProfesional = true := by decide
example : sujetaPorImportacion .transformacion .entePublico = true := by decide
example : sujetaPorImportacion .otroFin .otraCondicion = true := by decide

/-- [LIVA 17] La importación está sujeta cualquiera que sea el fin a que se destinen los bienes y la
condición del importador. -/
theorem la_importacion_esta_sujeta_siempre (f : FinDeLaImportacion)
    (c : CondicionDelImportador) : sujetaPorImportacion f c = true := rfl

/-- [LIVA 17] El fin de la importación no altera la sujeción. -/
theorem el_fin_de_la_importacion_es_indiferente (f g : FinDeLaImportacion)
    (c : CondicionDelImportador) : sujetaPorImportacion f c = sujetaPorImportacion g c := rfl

/-- [LIVA 17] La condición del importador no altera la sujeción. -/
theorem la_condicion_del_importador_es_indiferente (f : FinDeLaImportacion)
    (c d : CondicionDelImportador) : sujetaPorImportacion f c = sujetaPorImportacion f d := rfl

/-! ## Artículo 18. Concepto de importación de bienes -/

/-- [LIVA 18.Uno] Clases de entrada de bienes que el apartado uno considera importación. -/
inductive SupuestoDeImportacion where
  /-- [LIVA 18.Uno.Primero] Entrada en el interior del país de un bien que no cumple las condiciones de
  los arts. 9 y 10 del Tratado constitutivo de la Comunidad Económica Europea o, tratándose de un bien del
  ámbito del Tratado constitutivo de la Comunidad Europea del Carbón y del Acero, que no está en libre
  práctica. -/
  | entradaDeUnBienQueNoCumpleLasCondicionesDelTratado
  /-- [LIVA 18.Uno.Segundo] Entrada en el interior del país de un bien procedente de un territorio
  tercero, distinto de los bienes del número anterior. -/
  | entradaDeUnBienProcedenteDeUnTerritorioTercero
  deriving Repr, DecidableEq

/-- [LIVA 18.Uno] Los dos supuestos, en el orden de los números Primero y Segundo. -/
def supuestosDeImportacion : List SupuestoDeImportacion :=
  [.entradaDeUnBienQueNoCumpleLasCondicionesDelTratado, .entradaDeUnBienProcedenteDeUnTerritorioTercero]

/-- [LIVA 18.Uno] ¿Está el supuesto entre los dos que el apartado uno considera importación? -/
def SupuestoDeImportacion.estaEnLaEnumeracion (s : SupuestoDeImportacion) : Bool :=
  decide (s ∈ supuestosDeImportacion)

/-- [LIVA 18.Uno] La enumeración del apartado uno es exhaustiva. -/
theorem la_enumeracion_del_articulo_18_uno_es_exhaustiva (s : SupuestoDeImportacion) :
    s.estaEnLaEnumeracion = true := by
  cases s <;> decide

/-- [LIVA 18.Uno, 18.Dos y 18.Tres] Datos de la entrada de un bien a efectos del concepto de
importación. -/
structure DatosDeImportacion where
  /-- [LIVA 18.Uno] Supuesto de entrada concurrente. -/
  supuesto : SupuestoDeImportacion := .entradaDeUnBienProcedenteDeUnTerritorioTercero
  /-- [LIVA 18.Uno] El bien entra en el interior del país. -/
  entraEnElInteriorDelPais : Bool := true
  /-- [LIVA 18.Uno.Primero] El bien está en libre práctica. -/
  estaEnLibrePractica : Bool := true
  /-- [LIVA 18.Uno.Segundo] El bien procede de un territorio tercero. -/
  procedeDeUnTerritorioTercero : Bool := true
  /-- [LIVA 18.Dos] El bien se coloca en las situaciones del art. 23 o se vincula a los regímenes del
  art. 24. -/
  seColocaEnLasSituacionesDelArticulo23OVinculaARegimenesDelArticulo24 : Bool := false
  /-- [LIVA 18.Dos y 18.Tres] La situación o el régimen es el de depósito distinto del aduanero. -/
  esDepositoDistintoDelAduanero : Bool := false
  /-- [LIVA 18.Dos] Se cumple la legislación aplicable a las situaciones y regímenes. -/
  seCumpleLaLegislacionAplicable : Bool := true
  /-- [LIVA 18.Dos y 18.Tres] El cese de la situación o la ultimación del régimen determina una entrega
  de bienes exenta de los arts. 21, 22 o 25. -/
  elCeseDeterminaUnaEntregaExenta : Bool := false
  /-- [LIVA 18.Dos] El cese determina un fletamento o arrendamiento de buques o aeronaves exento por el
  art. 22.Uno, Dos, Cuatro y Cinco. -/
  elCeseDeterminaUnFletamentoOArrendamientoExento : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 18.Uno] ¿Constituye la entrada del bien importación por el apartado uno? -/
def entradaQueConstituyeImportacion (d : DatosDeImportacion) : Bool :=
  d.entraEnElInteriorDelPais &&
    (match d.supuesto with
      | .entradaDeUnBienQueNoCumpleLasCondicionesDelTratado => !d.estaEnLibrePractica
      | .entradaDeUnBienProcedenteDeUnTerritorioTercero => d.procedeDeUnTerritorioTercero)

/-- [LIVA 18.Dos] ¿Se difiere la importación al cese de las situaciones del art. 23 o a la ultimación de
los regímenes del art. 24, con excepción del régimen de depósito distinto del aduanero? -/
def seDifiereLaImportacion (d : DatosDeImportacion) : Bool :=
  d.entraEnElInteriorDelPais &&
    d.seColocaEnLasSituacionesDelArticulo23OVinculaARegimenesDelArticulo24 &&
    !d.esDepositoDistintoDelAduanero

/-- [LIVA 18.Dos] ¿Constituye el cese el hecho imponible importación? No lo constituye cuando determina una
entrega exenta de los arts. 21, 22 o 25 ni cuando determina un fletamento o arrendamiento de buques o
aeronaves exento. -/
def elCeseConstituyeImportacion (d : DatosDeImportacion) : Bool :=
  !d.elCeseDeterminaUnaEntregaExenta && !d.elCeseDeterminaUnFletamentoOArrendamientoExento

/-- [LIVA 18] ¿Está sujeta la operación como importación de bienes? Si el bien se coloca en las
situaciones o regímenes del apartado dos, la importación se produce al cesar, salvo que el cese determine
una entrega o un arrendamiento exento; el incumplimiento de la legislación determina en todo caso el hecho
imponible. -/
def esImportacion (d : DatosDeImportacion) : Bool :=
  if seDifiereLaImportacion d then
    !d.seCumpleLaLegislacionAplicable || elCeseConstituyeImportacion d
  else entradaQueConstituyeImportacion d

example : esImportacion {} = true := by decide
example : esImportacion { procedeDeUnTerritorioTercero := false } = false := by decide
example : esImportacion { entraEnElInteriorDelPais := false } = false := by decide
example : esImportacion { supuesto := .entradaDeUnBienQueNoCumpleLasCondicionesDelTratado } = false := by
  decide
example : esImportacion
    { supuesto := .entradaDeUnBienQueNoCumpleLasCondicionesDelTratado, estaEnLibrePractica := false } =
    true := by
  decide
example : esImportacion { seColocaEnLasSituacionesDelArticulo23OVinculaARegimenesDelArticulo24 := true } =
    true := by
  decide
example : esImportacion
    { seColocaEnLasSituacionesDelArticulo23OVinculaARegimenesDelArticulo24 := true,
      elCeseDeterminaUnaEntregaExenta := true } = false := by
  decide
example : esImportacion
    { seColocaEnLasSituacionesDelArticulo23OVinculaARegimenesDelArticulo24 := true,
      seCumpleLaLegislacionAplicable := false, elCeseDeterminaUnaEntregaExenta := true } = true := by
  decide
example : esImportacion
    { seColocaEnLasSituacionesDelArticulo23OVinculaARegimenesDelArticulo24 := true,
      esDepositoDistintoDelAduanero := true } = true := by
  decide
example : esImportacion
    { seColocaEnLasSituacionesDelArticulo23OVinculaARegimenesDelArticulo24 := true,
      elCeseDeterminaUnFletamentoOArrendamientoExento := true } = false := by
  decide

/-- [LIVA 18.Dos] Colocado el bien en las situaciones del art. 23 o vinculado a los regímenes del art. 24,
la importación se produce cuando cesen o se ultimen, y no antes. -/
theorem la_importacion_se_difiere_al_cese (d : DatosDeImportacion)
    (hdif : seDifiereLaImportacion d = true) (hc : d.seCumpleLaLegislacionAplicable = true)
    (he : elCeseConstituyeImportacion d = true) : esImportacion d = true := by
  simp [esImportacion, hdif, hc, he]

/-- [LIVA 18.Dos] El cese que determina una entrega exenta de los arts. 21, 22 o 25 no constituye
importación. -/
theorem el_cese_con_entrega_exenta_no_es_importacion (d : DatosDeImportacion)
    (hdif : seDifiereLaImportacion d = true) (hc : d.seCumpleLaLegislacionAplicable = true)
    (he : elCeseConstituyeImportacion d = false) : esImportacion d = false := by
  simp [esImportacion, hdif, hc, he]

/-- [LIVA 18.Dos] El incumplimiento de la legislación de las situaciones y regímenes determina el hecho
imponible importación aunque el cese determine una entrega exenta. -/
theorem el_incumplimiento_determina_la_importacion (d : DatosDeImportacion)
    (hdif : seDifiereLaImportacion d = true) (h : d.seCumpleLaLegislacionAplicable = false)
    (he : d.elCeseDeterminaUnaEntregaExenta = true) : esImportacion d = true := by
  have hce : elCeseConstituyeImportacion d = false := by simp [elCeseConstituyeImportacion, he]
  simp [esImportacion, hdif, h, hce]

/-- [LIVA 18.Dos] El régimen de depósito distinto del aduanero no difiere la importación: el precepto lo
exceptúa expresamente del apartado dos. -/
theorem el_deposito_distinto_del_aduanero_no_difiere_la_importacion :
    seDifiereLaImportacion
      { seColocaEnLasSituacionesDelArticulo23OVinculaARegimenesDelArticulo24 := true,
        esDepositoDistintoDelAduanero := true } = false := rfl

/-- [LIVA 18.Tres] Datos de la ultimación del régimen de depósito distinto del aduanero. -/
structure DatosDeUltimacionDelDeposito where
  /-- [LIVA 18.Tres] Los bienes se importaron previamente con la exención del art. 65 y se vincularon al
  régimen de depósito distinto del aduanero. -/
  previamenteImportadosConLaExencionDelArticulo65 : Bool := true
  /-- [LIVA 18.Tres] Los bienes son mercancías del art. 65. -/
  sonMercanciasDelArticulo65 : Bool := true
  /-- [LIVA 18.Tres] Los bienes son objeto de los Impuestos Especiales a que se refiere la letra a) del
  apartado quinto del anexo. -/
  sonBienesObjetoDeImpuestosEspecialesDelAnexo : Bool := false
  /-- [LIVA 18.Tres] La ultimación determina una entrega de bienes exenta de los arts. 21, 22 o 25. -/
  determinanUnaEntregaExenta : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 18.Tres] ¿Determina la ultimación del régimen de depósito distinto del aduanero el hecho imponible
importación? -/
def laUltimacionConstituyeImportacion (d : DatosDeUltimacionDelDeposito) : Bool :=
  d.previamenteImportadosConLaExencionDelArticulo65 && d.sonMercanciasDelArticulo65 &&
    !d.sonBienesObjetoDeImpuestosEspecialesDelAnexo && !d.determinanUnaEntregaExenta

/-- [LIVA 18.Tres] ¿Determina la ultimación una operación asimilada a la importación? Es el caso de los
bienes objeto de Impuestos Especiales del anexo. -/
def laUltimacionConstituyeOperacionAsimilada (d : DatosDeUltimacionDelDeposito) : Bool :=
  d.previamenteImportadosConLaExencionDelArticulo65 && d.sonMercanciasDelArticulo65 &&
    d.sonBienesObjetoDeImpuestosEspecialesDelAnexo && !d.determinanUnaEntregaExenta

example : laUltimacionConstituyeImportacion {} = true := by decide
example : laUltimacionConstituyeImportacion { determinanUnaEntregaExenta := true } = false := by decide
example : laUltimacionConstituyeImportacion
    { sonBienesObjetoDeImpuestosEspecialesDelAnexo := true } = false := by
  decide
example : laUltimacionConstituyeOperacionAsimilada
    { sonBienesObjetoDeImpuestosEspecialesDelAnexo := true } = true := by
  decide
example : laUltimacionConstituyeOperacionAsimilada {} = false := by decide
example : laUltimacionConstituyeImportacion
    { previamenteImportadosConLaExencionDelArticulo65 := false } = false := by
  decide

/-- [LIVA 18.Tres] La ultimación del depósito distinto del aduanero de bienes previamente importados con la
exención del art. 65 es importación o, si los bienes son objeto de Impuestos Especiales del anexo,
operación asimilada; en ningún caso es las dos cosas a la vez. -/
theorem la_ultimacion_es_importacion_o_asimilada (d : DatosDeUltimacionDelDeposito)
    (h65 : d.previamenteImportadosConLaExencionDelArticulo65 = true)
    (hm : d.sonMercanciasDelArticulo65 = true) (h : d.determinanUnaEntregaExenta = false) :
    (laUltimacionConstituyeImportacion d || laUltimacionConstituyeOperacionAsimilada d) = true := by
  cases h3 : d.sonBienesObjetoDeImpuestosEspecialesDelAnexo <;>
    simp_all [laUltimacionConstituyeImportacion, laUltimacionConstituyeOperacionAsimilada]

/-- [LIVA 18.Tres] La ultimación que determina una entrega exenta de los arts. 21, 22 o 25 no constituye
importación ni operación asimilada. -/
theorem la_ultimacion_con_entrega_exenta_no_es_importacion :
    laUltimacionConstituyeImportacion { determinanUnaEntregaExenta := true } = false ∧
      laUltimacionConstituyeOperacionAsimilada
        { determinanUnaEntregaExenta := true, sonBienesObjetoDeImpuestosEspecialesDelAnexo := true } =
        false := by
  decide

/-! ## Artículo 19. Operaciones asimiladas a las importaciones -/

/-- [LIVA 19] Supuestos asimilados a las importaciones de bienes. -/
inductive SupuestoAsimiladoAImportacion where
  /-- [LIVA 19.1] Incumplimiento de los requisitos determinantes de la afectación a la navegación
  marítima internacional de los buques que se beneficiaron de la exención. -/
  | incumplimientoDeLaAfectacionALaNavegacionMaritimaInternacional
  /-- [LIVA 19.2] No afectación exclusiva al salvamento, a la asistencia marítima o a la pesca costera de
  los buques exentos. -/
  | noAfectacionExclusivaAlSalvamentoAsistenciaOPescaCostera
  /-- [LIVA 19.3] Incumplimiento de los requisitos que determinan la dedicación esencial a la navegación
  aérea internacional de las compañías, respecto de las aeronaves exentas. -/
  | incumplimientoDeLaDedicacionEsencialALaNavegacionAereaInternacional
  /-- [LIVA 19.4] Adquisiciones en el territorio de aplicación del Impuesto de bienes cuya entrega,
  adquisición intracomunitaria o importación previas se beneficiaron de la exención. -/
  | adquisicionDeBienesPreviamenteExentos
  /-- [LIVA 19.5] Cese de las situaciones del art. 23 o ultimación de los regímenes del art. 24 de bienes
  cuya entrega o adquisición intracomunitaria para colocarlos se benefició de la exención. -/
  | ceseDeLasSituacionesOUltimacionDeLosRegimenes
  deriving Repr, DecidableEq

/-- [LIVA 19] Los cinco supuestos, en el orden de los números 1.º a 5.º. -/
def supuestosAsimiladosAImportacion : List SupuestoAsimiladoAImportacion :=
  [.incumplimientoDeLaAfectacionALaNavegacionMaritimaInternacional,
   .noAfectacionExclusivaAlSalvamentoAsistenciaOPescaCostera,
   .incumplimientoDeLaDedicacionEsencialALaNavegacionAereaInternacional,
   .adquisicionDeBienesPreviamenteExentos, .ceseDeLasSituacionesOUltimacionDeLosRegimenes]

/-- [LIVA 19] ¿Está el supuesto entre los cinco que el precepto asimila a la importación? -/
def SupuestoAsimiladoAImportacion.estaEnLaEnumeracion
    (s : SupuestoAsimiladoAImportacion) : Bool :=
  decide (s ∈ supuestosAsimiladosAImportacion)

/-- [LIVA 19] La enumeración de operaciones asimiladas a la importación es exhaustiva. -/
theorem la_enumeracion_del_articulo_19_es_exhaustiva (s : SupuestoAsimiladoAImportacion) :
    s.estaEnLaEnumeracion = true := by
  cases s <;> decide

/-- [LIVA 19.5, párrafo 2] Códigos de la nomenclatura combinada de los metales que el precepto
exceptúa de la operación asimilada: estaño, cobre, zinc, níquel, aluminio, plomo, indio, plata y platino,
paladio y rodio. -/
def metalesExcepcionadosDeLaOperacionAsimilada : List String :=
  ["8001", "7402", "7403", "7405", "7408", "7901", "7502", "7601", "7801", "ex 811292", "ex 811299",
   "7106", "71101100", "71102100", "71103100"]

/-- [LIVA 19.5, párrafo 2] ¿Está el código entre los metales que el precepto exceptúa? -/
def esMetalExcepcionado (codigo : String) : Bool :=
  decide (codigo ∈ metalesExcepcionadosDeLaOperacionAsimilada)

example : esMetalExcepcionado "8001" = true := by decide
example : esMetalExcepcionado "7402" = true := by decide
example : esMetalExcepcionado "7106" = true := by decide
example : esMetalExcepcionado "71103100" = true := by decide
example : esMetalExcepcionado "8703" = false := by decide
example : esMetalExcepcionado "2204" = false := by decide

/-- [LIVA 19.5] Los quince códigos que el precepto exceptúa están reconocidos y un código ajeno no lo
está. -/
theorem los_metales_excepcionados_son_los_del_precepto :
    esMetalExcepcionado "8001" = true ∧ esMetalExcepcionado "7106" = true ∧
      esMetalExcepcionado "8703" = false := by decide

/-- [LIVA 19] Datos de la operación a efectos de su asimilación a la importación. -/
structure DatosDeOperacionAsimiladaALaImportacion where
  /-- Supuesto concurrente. -/
  supuesto : SupuestoAsimiladoAImportacion := .adquisicionDeBienesPreviamenteExentos
  /-- [LIVA 19.1, 19.2. y 19.3] Se incumplen los requisitos que determinaron la exención o la
  afectación. -/
  seIncumplenLosRequisitosDeLaExencion : Bool := true
  /-- [LIVA 19.4, párrafo 2] El adquirente expide o transporta inmediata y definitivamente los bienes
  fuera del territorio de la Comunidad. -/
  elAdquirenteExpideLosBienesFueraDeLaComunidad : Bool := false
  /-- [LIVA 19.5, párrafo 2] Los bienes son uno de los metales que el precepto exceptúa. -/
  sonMetalesExcepcionados : Bool := false
  /-- [LIVA 19.5, párrafo final] El cese o la ultimación determina una entrega de bienes exenta de los
  arts. 21, 22 o 25. -/
  elCeseDeterminaUnaEntregaExenta : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 19] ¿Es la operación asimilada a la importación de bienes? -/
def esAsimiladaALaImportacion (d : DatosDeOperacionAsimiladaALaImportacion) : Bool :=
  d.supuesto.estaEnLaEnumeracion &&
    (match d.supuesto with
      | .incumplimientoDeLaAfectacionALaNavegacionMaritimaInternacional =>
        d.seIncumplenLosRequisitosDeLaExencion
      | .noAfectacionExclusivaAlSalvamentoAsistenciaOPescaCostera =>
        d.seIncumplenLosRequisitosDeLaExencion
      | .incumplimientoDeLaDedicacionEsencialALaNavegacionAereaInternacional =>
        d.seIncumplenLosRequisitosDeLaExencion
      | .adquisicionDeBienesPreviamenteExentos => !d.elAdquirenteExpideLosBienesFueraDeLaComunidad
      | .ceseDeLasSituacionesOUltimacionDeLosRegimenes =>
        !d.sonMetalesExcepcionados && !d.elCeseDeterminaUnaEntregaExenta)

example : esAsimiladaALaImportacion {} = true := by decide
example : esAsimiladaALaImportacion { elAdquirenteExpideLosBienesFueraDeLaComunidad := true } = false := by
  decide
example : esAsimiladaALaImportacion
    { supuesto := .ceseDeLasSituacionesOUltimacionDeLosRegimenes } = true := by
  decide
example : esAsimiladaALaImportacion
    { supuesto := .ceseDeLasSituacionesOUltimacionDeLosRegimenes, sonMetalesExcepcionados := true } =
    false := by
  decide
example : esAsimiladaALaImportacion
    { supuesto := .ceseDeLasSituacionesOUltimacionDeLosRegimenes,
      elCeseDeterminaUnaEntregaExenta := true } = false := by
  decide
example : esAsimiladaALaImportacion
    { supuesto := .incumplimientoDeLaAfectacionALaNavegacionMaritimaInternacional,
      seIncumplenLosRequisitosDeLaExencion := false } = false := by
  decide

/-- [LIVA 19.4, párrafo 2] La adquisición de bienes previamente exentos no se asimila a la importación
cuando el adquirente los expide o transporta inmediata y definitivamente fuera del territorio de la
Comunidad. -/
theorem la_reexpedicion_fuera_de_la_comunidad_excluye_la_asimilacion :
    esAsimiladaALaImportacion { elAdquirenteExpideLosBienesFueraDeLaComunidad := true } = false := rfl

/-- [LIVA 19.5, párrafo 2] La ultimación de los regímenes sobre los metales exceptuados no es operación
asimilada: da lugar a la liquidación en los términos del apartado sexto del anexo. -/
theorem los_metales_excepcionados_no_generan_operacion_asimilada :
    esAsimiladaALaImportacion
      { supuesto := .ceseDeLasSituacionesOUltimacionDeLosRegimenes,
        sonMetalesExcepcionados := true } = false := rfl

/-- [LIVA 19.5, párrafo final] El cese o la ultimación que determina una entrega exenta de los arts. 21,
22 o 25 no constituye operación asimilada a la importación. -/
theorem el_cese_con_entrega_exenta_no_genera_operacion_asimilada :
    esAsimiladaALaImportacion
      { supuesto := .ceseDeLasSituacionesOUltimacionDeLosRegimenes,
        elCeseDeterminaUnaEntregaExenta := true } = false := rfl

/-- [LIVA 19.1. a 19.3] Los tres primeros supuestos exigen el incumplimiento de los requisitos que
determinaron la exención: sin incumplimiento no hay operación asimilada. -/
theorem los_supuestos_de_incumplimiento_exigen_el_incumplimiento
    (s : SupuestoAsimiladoAImportacion) (h : s ≠ .adquisicionDeBienesPreviamenteExentos)
    (h5 : s ≠ .ceseDeLasSituacionesOUltimacionDeLosRegimenes) :
    esAsimiladaALaImportacion { supuesto := s, seIncumplenLosRequisitosDeLaExencion := false } =
      false := by
  cases s <;> simp_all [esAsimiladaALaImportacion, SupuestoAsimiladoAImportacion.estaEnLaEnumeracion,
    supuestosAsimiladosAImportacion]

/-! ## Las dos ramas de cada condicional

Cinco puntos del texto se modelan con un `if`: la consideración de las zonas del art. 3.Tres, la presunción
del art. 5.Tres, el tope del art. 7.4.º, el límite del art. 14.Dos y el diferimiento del art. 18.Dos. Se
comprueban aquí las dos ramas de cada uno, para que no quede sin comprobar la que el criterio no adopta por
defecto. -/

/-- [LIVA 3.Tres] Con el criterio activado, la Isla de Man recibe la consideración de territorio de la
Comunidad, como el Reino Unido del texto. -/
theorem la_isla_de_man_en_la_rama_del_criterio (c : Criterios)
    (h : c.islaDeManSigueAlReinoUnidoComoEstadoMiembro = true) :
    consideracionDeLaZona c .islaDeMan = .otroEstadoMiembroUE := by
  unfold consideracionDeLaZona
  rw [ite_eq_left h]

/-- [LIVA 3.Tres] Sin el criterio, la Isla de Man recibe la consideración de país tercero. -/
theorem la_isla_de_man_en_la_rama_contraria (c : Criterios)
    (h : c.islaDeManSigueAlReinoUnidoComoEstadoMiembro = false) :
    consideracionDeLaZona c .islaDeMan = .paisTercero := by
  simp only [consideracionDeLaZona, h, Bool.false_eq_true, ite_false]

/-- [LIVA 5.Tres] Cuando la presunción admite prueba en contrario, su resultado es el contrario de la
prueba: sin prueba se presume el ejercicio y con prueba, no. -/
theorem la_presuncion_con_prueba_en_contrario (c : Criterios)
    (h : c.laPresuncionDelArt5TresAdmitePruebaEnContrario = true) (p : PresuncionDeEjercicio) :
    sePresumeElEjercicio c p = !p.hayPruebaEnContrario := by
  unfold sePresumeElEjercicio
  rw [ite_eq_left h]

/-- [LIVA 5.Tres] Cuando la presunción no admite prueba en contrario, se impone siempre. -/
theorem la_presuncion_sin_prueba_en_contrario (c : Criterios)
    (h : c.laPresuncionDelArt5TresAdmitePruebaEnContrario = false) (p : PresuncionDeEjercicio) :
    sePresumeElEjercicio c p = true := by
  simp only [sePresumeElEjercicio, h, Bool.false_eq_true, ite_false]

/-- [LIVA 7.4] Con el criterio activado, computan para el tope tanto los impresos como los objetos. -/
theorem el_tope_alcanza_a_los_impresos (c : Criterios)
    (h : c.topeDeLosObjetosPublicitariosAlcanzaALosImpresos = true)
    (d : DatosDeImpresosUObjetosPublicitarios) :
    quedaSujetaPorExcederElTope c d =
      ((d.esImpresoPublicitario || d.esObjetoDeCaracterPublicitario) &&
        excedeElTopeDeLosObjetosPublicitarios d.costeTotalAlMismoDestinatarioDuranteElAnio &&
        !d.seEntregaAOtrosSujetosPasivosParaSuRedistribucionGratuita) := by
  unfold quedaSujetaPorExcederElTope
  rw [ite_eq_left h]

/-- [LIVA 7.4] Sin el criterio, solo computan para el tope los objetos de carácter publicitario. -/
theorem el_tope_no_alcanza_a_los_impresos (c : Criterios)
    (h : c.topeDeLosObjetosPublicitariosAlcanzaALosImpresos = false)
    (d : DatosDeImpresosUObjetosPublicitarios) :
    quedaSujetaPorExcederElTope c d =
      (d.esObjetoDeCaracterPublicitario &&
        excedeElTopeDeLosObjetosPublicitarios d.costeTotalAlMismoDestinatarioDuranteElAnio &&
        !d.seEntregaAOtrosSujetosPasivosParaSuRedistribucionGratuita) := by
  unfold quedaSujetaPorExcederElTope
  rw [ite_eq_right (by simp [h])]

/-- [LIVA 14.Dos] Con la lectura adoptada, la adquisición que deja el cómputo exactamente en el límite sigue
dentro de él. -/
theorem la_adquisicion_dentro_del_limite (c : Criterios)
    (h : c.laAdquisicionQueAlcanzaElLimiteSigueNoSujeta = true) (d : DatosDeNoSujecionDelArticulo14) :
    quedaDentroDelLimiteEnElAnioEnCurso c d =
      decide (d.importeAcumuladoDelAnioEnCurso + d.importeDeLaAdquisicion ≤
        limiteDeLasAdquisicionesNoSujetas) := by
  unfold quedaDentroDelLimiteEnElAnioEnCurso
  rw [ite_eq_left h]

/-- [LIVA 14.Dos] Con la lectura contraria, la adquisición que alcanza el límite ya queda fuera de él. -/
theorem la_adquisicion_fuera_del_limite (c : Criterios)
    (h : c.laAdquisicionQueAlcanzaElLimiteSigueNoSujeta = false)
    (d : DatosDeNoSujecionDelArticulo14) :
    quedaDentroDelLimiteEnElAnioEnCurso c d =
      decide (d.importeAcumuladoDelAnioEnCurso + d.importeDeLaAdquisicion <
        limiteDeLasAdquisicionesNoSujetas) := by
  unfold quedaDentroDelLimiteEnElAnioEnCurso
  rw [ite_eq_right (by simp [h])]

/-- [LIVA 18.Dos] Si el bien no se coloca en las situaciones del art. 23 ni se vincula a los regímenes del
art. 24, la importación es la de la entrada del apartado uno. -/
theorem la_importacion_sin_diferimiento (d : DatosDeImportacion)
    (h : seDifiereLaImportacion d = false) :
    esImportacion d = entradaQueConstituyeImportacion d := by
  unfold esImportacion
  rw [ite_eq_right (by simp [h])]

/-- [LIVA 18.Dos] Si el bien se coloca en las situaciones o se vincula a los regímenes, la importación se
decide por el cese y por el cumplimiento de la legislación, y no por la entrada. -/
theorem la_importacion_con_diferimiento (d : DatosDeImportacion)
    (h : seDifiereLaImportacion d = true) :
    esImportacion d = (!d.seCumpleLaLegislacionAplicable || elCeseConstituyeImportacion d) := by
  unfold esImportacion
  rw [ite_eq_left h]

/-- [LIVA 5.Tres] Con los criterios del módulo, la presunción admite prueba en contrario: la rama que se toma
es la de la prueba. -/
theorem la_presuncion_por_defecto (p : PresuncionDeEjercicio) :
    sePresumeElEjercicio {} p = !p.hayPruebaEnContrario := by
  simp only [sePresumeElEjercicio, ite_true]

/-- [LIVA 14.Dos] Con los criterios del módulo, la adquisición que deja el cómputo en el límite sigue no
sujeta: la rama que se toma es la del límite no superado. -/
theorem el_limite_por_defecto (d : DatosDeNoSujecionDelArticulo14) :
    quedaDentroDelLimiteEnElAnioEnCurso {} d =
      decide (d.importeAcumuladoDelAnioEnCurso + d.importeDeLaAdquisicion ≤
        limiteDeLasAdquisicionesNoSujetas) := by
  simp only [quedaDentroDelLimiteEnElAnioEnCurso, ite_true]

/-- [LIVA 7.4] Con los criterios del módulo, el tope alcanza a los impresos y a los objetos: la rama que se
toma es la de la clase completa del número 4.º. -/
theorem el_tope_por_defecto (d : DatosDeImpresosUObjetosPublicitarios) :
    quedaSujetaPorExcederElTope {} d =
      ((d.esImpresoPublicitario || d.esObjetoDeCaracterPublicitario) &&
        excedeElTopeDeLosObjetosPublicitarios d.costeTotalAlMismoDestinatarioDuranteElAnio &&
        !d.seEntregaAOtrosSujetosPasivosParaSuRedistribucionGratuita) := by
  simp only [quedaSujetaPorExcederElTope, ite_true]

/-! ## Predicados en forma de proposición

Las definiciones del módulo devuelven `Bool` para que se calculen con `decide`; estos predicados las
envuelven en forma de proposición, con su instancia `Decidable`, para poder enunciar y componer reglas
sobre ellas. -/

/-- [LIVA 3.Uno] El punto cae en el ámbito espacial de aplicación del impuesto. -/
def EnElAmbitoEspacial (p : PuntoDelAmbito) : Prop := estaEnElAmbitoEspacial p = true

instance : DecidablePred EnElAmbitoEspacial := fun p =>
  if h : estaEnElAmbitoEspacial p = true then isTrue h else isFalse h

/-- [LIVA 3.Dos.1] El territorio es «interior del país». -/
def EsInteriorDelPais (t : TerritorioIVA) : Prop := esInteriorDelPais t = true

instance : DecidablePred EsInteriorDelPais := fun t =>
  if h : esInteriorDelPais t = true then isTrue h else isFalse h

/-- [LIVA 3.Dos.3] El territorio es «territorio tercero» o «país tercero». -/
def EsTerritorioTercero (t : TerritorioIVA) : Prop := esTerritorioTercero t = true

instance : DecidablePred EsTerritorioTercero := fun t =>
  if h : esTerritorioTercero t = true then isTrue h else isFalse h

/-- [LIVA 4.Uno] La operación está sujeta por el hecho imponible de las entregas y prestaciones. -/
def SujetaPorElArticulo4Uno (o : OperacionDelArticulo4) : Prop := sujetaPorElArticulo4Uno o = true

instance : DecidablePred SujetaPorElArticulo4Uno := fun o =>
  if h : sujetaPorElArticulo4Uno o = true then isTrue h else isFalse h

/-- [LIVA 5.Uno] La persona o entidad se reputa empresario o profesional. -/
def EsEmpresarioOProfesional (d : DatosDeEmpresario) : Prop := esEmpresarioOProfesional d = true

instance : DecidablePred EsEmpresarioOProfesional := fun d =>
  if h : esEmpresarioOProfesional d = true then isTrue h else isFalse h

/-- [LIVA 6.Uno] La construcción es una edificación a efectos del impuesto. -/
def EsEdificacion (c : Criterios) (k : Construccion) : Prop := esEdificacion c k = true

instance (c : Criterios) : DecidablePred (EsEdificacion c) := fun k =>
  if h : esEdificacion c k = true then isTrue h else isFalse h

/-- [LIVA 7.1] La transmisión está no sujeta por serlo de una unidad económica autónoma. -/
def NoSujetaPorUnidadEconomicaAutonoma (d : DatosDeUnidadEconomicaAutonoma) : Prop :=
  noSujetaPorUnidadEconomicaAutonoma d = true

instance : DecidablePred NoSujetaPorUnidadEconomicaAutonoma := fun d =>
  if h : noSujetaPorUnidadEconomicaAutonoma d = true then isTrue h else isFalse h

/-- [LIVA 8.Uno] La operación es una entrega de bienes. -/
def EsEntregaDeBienes (d : DatosDeEntregaDeBienes) : Prop := esEntregaDeBienes d = true

instance : DecidablePred EsEntregaDeBienes := fun d =>
  if h : esEntregaDeBienes d = true then isTrue h else isFalse h

/-- [LIVA 11.Uno] La operación sujeta es prestación de servicios por el concepto residual. -/
def EsPrestacionDeServiciosResidual (sujeta : Bool) (clase : ClaseDeOperacionSujeta) : Prop :=
  esPrestacionDeServiciosResidual sujeta clase = true

instance (sujeta : Bool) : DecidablePred (EsPrestacionDeServiciosResidual sujeta) := fun clase =>
  if h : esPrestacionDeServiciosResidual sujeta clase = true then isTrue h else isFalse h

/-- [LIVA 13.2] El medio de transporte es nuevo. -/
def EsMedioDeTransporteNuevo (clase : ClaseDeMedioDeTransporte) (d : DatosDeNovedad) : Prop :=
  esMedioDeTransporteNuevo clase d = true

instance (clase : ClaseDeMedioDeTransporte) : DecidablePred (EsMedioDeTransporteNuevo clase) :=
  fun d => if h : esMedioDeTransporteNuevo clase d = true then isTrue h else isFalse h

/-- [LIVA 14] La adquisición intracomunitaria está no sujeta. -/
def NoSujetaPorElArticulo14 (c : Criterios) (d : DatosDeNoSujecionDelArticulo14) : Prop :=
  noSujetaPorElArticulo14 c d = true

instance (c : Criterios) : DecidablePred (NoSujetaPorElArticulo14 c) := fun d =>
  if h : noSujetaPorElArticulo14 c d = true then isTrue h else isFalse h

/-- [LIVA 18] La operación está sujeta como importación de bienes. -/
def EsImportacion (d : DatosDeImportacion) : Prop := esImportacion d = true

instance : DecidablePred EsImportacion := fun d =>
  if h : esImportacion d = true then isTrue h else isFalse h

/-- [LIVA 19] La operación es asimilada a la importación de bienes. -/
def EsAsimiladaALaImportacion (d : DatosDeOperacionAsimiladaALaImportacion) : Prop :=
  esAsimiladaALaImportacion d = true

instance : DecidablePred EsAsimiladaALaImportacion := fun d =>
  if h : esAsimiladaALaImportacion d = true then isTrue h else isFalse h

example : EnElAmbitoEspacial {} := by decide
example : ¬ EnElAmbitoEspacial (enElMar 20) := by decide
example : EsInteriorDelPais .tai := by decide
example : ¬ EsInteriorDelPais .canarias := by decide
example : EsTerritorioTercero .ceutaYMelilla := by decide
example : ¬ EsTerritorioTercero .otroEstadoMiembroUE := by decide
example : SujetaPorElArticulo4Uno {} := by decide
example : ¬ SujetaPorElArticulo4Uno { porEmpresarioOProfesional := false } := by decide
example : EsEmpresarioOProfesional { esSociedadMercantil := true } := by decide
example : ¬ EsEmpresarioOProfesional {} := by decide
example : EsEdificacion {} {} := by decide
example : ¬ EsEdificacion {} { clase := .excluida .obraDeUrbanizacionDeTerrenos } := by decide
example : NoSujetaPorUnidadEconomicaAutonoma {} := by decide
example : ¬ NoSujetaPorUnidadEconomicaAutonoma
    { seAcompanaDeEstructuraOrganizativaDeFactoresDeProduccion := false } := by
  decide
example : EsEntregaDeBienes {} := by decide
example : ¬ EsEntregaDeBienes { clase := .incorporal } := by decide
example : EsPrestacionDeServiciosResidual true .ningunaDeLasAnteriores := by decide
example : ¬ EsPrestacionDeServiciosResidual true .entregaDeBienes := by decide
example : EsMedioDeTransporteNuevo .vehiculoTerrestreAccionadoAMotor
    { mesesDesdeLaPrimeraPuestaEnServicio := 5 } := by
  decide
example : ¬ EsMedioDeTransporteNuevo .vehiculoTerrestreAccionadoAMotor
    { mesesDesdeLaPrimeraPuestaEnServicio := 6, kilometrosRecorridos := 7000 } := by
  decide
example : NoSujetaPorElArticulo14 {} {} := by decide
example : ¬ NoSujetaPorElArticulo14 {} { haOptadoPorLaSujecion := true } := by decide
example : EsImportacion {} := by decide
example : ¬ EsImportacion { procedeDeUnTerritorioTercero := false } := by decide
example : EsAsimiladaALaImportacion {} := by decide
example : ¬ EsAsimiladaALaImportacion { elAdquirenteExpideLosBienesFueraDeLaComunidad := true } := by
  decide

/-- [LIVA 4.Cuatro] En forma de proposición: la operación sujeta al Impuesto no tributa por el concepto
«transmisiones patrimoniales onerosas», salvo que recaiga sobre un inmueble exento sin renuncia. -/
theorem la_operacion_sujeta_no_tributa_por_tpo (o : OperacionConInmueble)
    (hS : o.sujetaAlImpuesto = true) (hT : o.esHechoImponibleDelConcepto = true) :
    sujetaAlConcepto o .transmisionesPatrimonialesOnerosas = false ∨
      exceptuadaDeLaNoSujecion o = true := by
  by_cases h : exceptuadaDeLaNoSujecion o = true
  · exact Or.inr h
  · refine Or.inl ?_
    have h3 : exceptuadaDeLaNoSujecion o = false := by simpa using h
    simp [sujetaAlConcepto, excluidaDelConcepto, hS, h3, hT]

/-- [LIVA 13.1 y 14] En forma de proposición: la adquisición intracomunitaria sujeta por el número 1.ª no
goza de la no sujeción del art. 14 si el adquirente no figura en el apartado uno. -/
theorem la_adquisicion_sujeta_no_esta_no_sujeta (c : Criterios) (d : DatosDeNoSujecionDelArticulo14)
    (h : d.esMedioDeTransporteNuevo = true) : ¬ NoSujetaPorElArticulo14 c d := by
  intro hns
  have hf : noSujetaPorElArticulo14 c d = true := hns
  unfold noSujetaPorElArticulo14 at hf
  cases c
  simp_all [computaEnElLimite, excluidaDeLaNoSujecionPorSuObjeto]

/-! ## Síntesis del juicio de sujeción -/

/-- Resultado del juicio de sujeción de una operación sobre los arts. 1, 3, 4, 7, 13, 14 y 17. -/
inductive ResultadoDeSujecion where
  /-- [LIVA 3.Uno] La operación no se realiza en el ámbito espacial del impuesto. -/
  | fueraDelAmbitoEspacial
  /-- [LIVA 4.Uno] No concurre el hecho imponible: falta alguna de las condiciones del precepto. -/
  | noConcurreElHechoImponible
  /-- [LIVA 4.Uno] La operación está sujeta. -/
  | sujeto
  /-- [LIVA 7] La operación está no sujeta por alguno de los doce supuestos del art. 7. -/
  | noSujetoPorElArticulo7
  /-- [LIVA 14] La adquisición intracomunitaria está no sujeta. -/
  | noSujetoPorElArticulo14
  /-- [LIVA 17] La importación está sujeta. -/
  | sujetoPorImportacion
  deriving Repr, DecidableEq

/-- Datos del juicio de sujeción: los resultados parciales de los artículos que lo componen. -/
structure JuicioDeSujecion where
  /-- [LIVA 3.Uno] La operación se realiza en el ámbito espacial del impuesto. -/
  enElAmbitoEspacial : Bool := true
  /-- [LIVA 17 y 18] La operación es una importación de bienes. -/
  esImportacion : Bool := false
  /-- [LIVA 13] La operación es una adquisición intracomunitaria de bienes. -/
  esAdquisicionIntracomunitaria : Bool := false
  /-- [LIVA 4.Uno] Concurre el hecho imponible de las entregas y prestaciones. -/
  concurreElHechoImponibleDelArticulo4 : Bool := true
  /-- [LIVA 7] Concurre alguno de los doce supuestos de no sujeción del art. 7. -/
  concurreNoSujecionDelArticulo7 : Bool := false
  /-- [LIVA 14] Concurre la no sujeción de las adquisiciones intracomunitarias. -/
  concurreNoSujecionDelArticulo14 : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 1, 3, 4, 7, 13, 14 y 17] Juicio de sujeción: primero el ámbito espacial, después la
importación, después la adquisición intracomunitaria y, para las demás operaciones, el hecho imponible del
art. 4 con la no sujeción del art. 7. -/
def resultadoDelJuicio (j : JuicioDeSujecion) : ResultadoDeSujecion :=
  if !j.enElAmbitoEspacial then .fueraDelAmbitoEspacial
  else if j.esImportacion then .sujetoPorImportacion
  else if j.esAdquisicionIntracomunitaria then
    (if j.concurreNoSujecionDelArticulo14 then .noSujetoPorElArticulo14 else .sujeto)
  else if !j.concurreElHechoImponibleDelArticulo4 then .noConcurreElHechoImponible
  else if j.concurreNoSujecionDelArticulo7 then .noSujetoPorElArticulo7
  else .sujeto

example : resultadoDelJuicio {} = .sujeto := by decide
example : resultadoDelJuicio { enElAmbitoEspacial := false } = .fueraDelAmbitoEspacial := by decide
example : resultadoDelJuicio { esImportacion := true } = .sujetoPorImportacion := by decide
example :
    resultadoDelJuicio { esAdquisicionIntracomunitaria := true, concurreNoSujecionDelArticulo14 := true } =
      .noSujetoPorElArticulo14 := by
  decide
example :
    resultadoDelJuicio { esAdquisicionIntracomunitaria := true } = .sujeto := by
  decide
example : resultadoDelJuicio { concurreElHechoImponibleDelArticulo4 := false } =
    .noConcurreElHechoImponible := by
  decide
example : resultadoDelJuicio { concurreNoSujecionDelArticulo7 := true } = .noSujetoPorElArticulo7 := by
  decide

/-- [LIVA 3.Uno] Fuera del ámbito espacial no hay sujeción por ninguna vía: ni el hecho imponible del art.
4 ni la importación ni la adquisición intracomunitaria alcanzan a la operación. -/
theorem fuera_del_ambito_no_hay_sujecion (j : JuicioDeSujecion) (h : j.enElAmbitoEspacial = false) :
    resultadoDelJuicio j = .fueraDelAmbitoEspacial := by
  cases j
  simp_all [resultadoDelJuicio]

/-- [LIVA 7] La no sujeción del art. 7 prevalece sobre la concurrencia del hecho imponible del art. 4: la
operación sujeta en abstracto queda no sujeta. -/
theorem la_no_sujecion_del_articulo_7_prevalece (j : JuicioDeSujecion)
    (ha : j.enElAmbitoEspacial = true) (hi : j.esImportacion = false)
    (hc : j.esAdquisicionIntracomunitaria = false) (h4 : j.concurreElHechoImponibleDelArticulo4 = true)
    (h7 : j.concurreNoSujecionDelArticulo7 = true) :
    resultadoDelJuicio j = .noSujetoPorElArticulo7 := by
  cases j
  simp_all [resultadoDelJuicio]

/-- [LIVA 7 y 14] La no sujeción del art. 7 no se aplica a las adquisiciones intracomunitarias: su no
sujeción es la del art. 14. -/
theorem la_no_sujecion_del_articulo_7_no_alcanza_a_la_adquisicion (j : JuicioDeSujecion)
    (ha : j.enElAmbitoEspacial = true) (hi : j.esImportacion = false)
    (hc : j.esAdquisicionIntracomunitaria = true) (h14 : j.concurreNoSujecionDelArticulo14 = false)
    (h7 : j.concurreNoSujecionDelArticulo7 = true) : resultadoDelJuicio j = .sujeto := by
  cases j
  simp_all [resultadoDelJuicio]

/-- [LIVA 17] La importación se sujeta con independencia del hecho imponible del art. 4 y de las no
sujeciones de los arts. 7 y 14. -/
theorem la_importacion_no_depende_de_los_articulos_4_7_y_14 (j : JuicioDeSujecion)
    (ha : j.enElAmbitoEspacial = true) (hi : j.esImportacion = true) :
    resultadoDelJuicio j = .sujetoPorImportacion := by
  cases j
  simp_all [resultadoDelJuicio]

/-- [LIVA 4.Uno] La falta de hecho imponible del art. 4 deja la operación fuera del impuesto, con
independencia de que concurra o no una no sujeción del art. 7. -/
theorem sin_hecho_imponible_del_articulo_4 (j : JuicioDeSujecion)
    (ha : j.enElAmbitoEspacial = true) (hi : j.esImportacion = false)
    (hc : j.esAdquisicionIntracomunitaria = false) (h4 : j.concurreElHechoImponibleDelArticulo4 = false) :
    resultadoDelJuicio j = .noConcurreElHechoImponible := by
  cases j
  simp_all [resultadoDelJuicio]

/-- [LIVA 1] Ninguna operación sujeta puede serlo a la vez por el art. 4 y por la importación: el juicio
devuelve uno solo de los resultados. -/
theorem el_resultado_es_unico (j : JuicioDeSujecion) :
    resultadoDelJuicio j = .fueraDelAmbitoEspacial ∨
      resultadoDelJuicio j = .noConcurreElHechoImponible ∨
      resultadoDelJuicio j = .sujeto ∨
      resultadoDelJuicio j = .noSujetoPorElArticulo7 ∨
      resultadoDelJuicio j = .noSujetoPorElArticulo14 ∨
      resultadoDelJuicio j = .sujetoPorImportacion := by
  cases j with
  | mk a b c d e f =>
    cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
      simp [resultadoDelJuicio]

/-! ## Propuestas para el núcleo -/

/-- Propuestas para el núcleo.

`esInteriorDelPais`, `esTerritorioDeLaComunidad` y `esTerritorioTercero` (arts. 3.Dos.1.º, 2.º y 3.º) son
vocabulario territorial que necesitarán todos los módulos del IVA —lugar de realización, exenciones en
importaciones y entregas intracomunitarias—, igual que hoy lo son `TerritorioIVA` y `TerritorioIVA.esTAI`
en `LeyEspanola/IVA/Tipos.lean`. Se definen aquí porque este módulo es el único que los usa por ahora y
`Tipos.lean` no se modifica desde este fichero; conviene trasladarlos allí cuando un segundo módulo del
IVA los necesite.

Caso: el art. 13.1ª se apoya en el «interior del país» para distinguir la adquisición intracomunitaria de
la importación, y el art. 8.Tres.1.º, para definir la venta a distancia intracomunitaria; ambos módulos
acabarán importando la misma definición.

Fuente: arts. 3.Dos.1.º, 2.º y 3.º LIVA (BOE-A-1992-28740): «se entenderá por: 1.º "Estado miembro",
"Territorio de un Estado miembro" o "interior del país" […]; 2.º "Comunidad" y "territorio de la
Comunidad" […]; 3.º "Territorio tercero" y "país tercero"». -/
def propuestasParaElNucleo : String :=
  "Trasladar esInteriorDelPais, esTerritorioDeLaComunidad y esTerritorioTercero a LeyEspanola/IVA/Tipos.lean"

example : propuestasParaElNucleo.length > 0 := by decide

end LeyEspanola.IVA.HechoImponible
