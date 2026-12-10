import LeyEspanola.IS.Tipos

/-! # Impuesto sobre Sociedades: reglas de valoración y exención en valores representativos de los
fondos propios (arts. 17 a 22 LIS)

Formaliza los capítulos III y IV del título IV de la **Ley 27/2014, de 27 de noviembre, del Impuesto
sobre Sociedades** (LIS), sobre el texto consolidado de `fuentes/es/BOE-A-2014-12328.md`
(BOE-A-2014-12328, texto consolidado a 21/11/2026).

Se formaliza:

* la regla general de valoración por los criterios del Código de Comercio corregidos por esta Ley,
  con la falta de efectos fiscales de las variaciones de valor razonable y de las revalorizaciones
  contables ([LIS 17.1]); la valoración del aumento de capital o fondos propios por compensación de
  créditos por su importe mercantil ([LIS 17.2]); el desplazamiento al capítulo VII del título VII
  en fusiones, escisiones, aportaciones y canjes ([LIS 17.3]); el catálogo de supuestos que se
  valoran por el valor de mercado, con la exclusión de las subvenciones ([LIS 17.4]);
* la integración en la base imponible: la diferencia entre valor de mercado y valor fiscal en sede
  de la entidad transmitente, la diferencia entre lo adquirido y lo entregado en la permuta y el
  canje, y el valor de mercado en la adquisición a título lucrativo ([LIS 17.5]);
* las rentas del socio en la reducción de capital con devolución de aportaciones y en el reparto de
  la prima de emisión, con las especialidades de las sociedades de inversión de capital variable y
  la ausencia de derecho a deducción en la cuota íntegra ([LIS 17.6]); la distribución de beneficios
  ([LIS 17.7]); la disolución y separación de socios ([LIS 17.8]); la fusión, absorción y escisión
  ([LIS 17.9]); la reducción de capital con finalidad distinta a la devolución de aportaciones ([LIS
  17.10]); y el efecto de las coberturas contables sobre las partidas cubiertas ([LIS 17.11]);
* el valor de mercado de las operaciones vinculadas ([LIS 18.1]); el catálogo de personas o
  entidades vinculadas, con la participación igual o superior al 25 por ciento cuando la vinculación
  se define en función de la relación de los socios con la entidad, el parentesco hasta el tercer
  grado, el grupo del art. 42 del Código de Comercio y el establecimiento permanente en el
  extranjero ([LIS 18.2]);
* el deber de documentación específica, con el contenido simplificado por debajo de 45 millones de
  euros de cifra de negocios, las cinco operaciones que nunca lo admiten y los cuatro supuestos en
  que la documentación no es exigible, entre ellos el conjunto de operaciones que no supera 250.000
  euros ([LIS 18.3]);
* los cinco métodos de determinación del valor de mercado y el recurso a otros métodos generalmente
  aceptados cuando no resulte posible aplicar los anteriores ([LIS 18.4]); la exigencia de ventaja o
  utilidad del destinatario en las prestaciones de servicios y el reparto de los servicios conjuntos
  ([LIS 18.5]); los requisitos del socio profesional —más del 75 por ciento de los ingresos, al
  menos el 75 por ciento del resultado previo, 1,5 veces el salario medio análogo o 5 veces el
  IPREM, con la subsistencia para los restantes socios— ([LIS 18.6]); los acuerdos de reparto de
  costes ([LIS 18.7]); las rentas internas del establecimiento permanente ([LIS 18.8]);
* los acuerdos previos de valoración, con su límite de cuatro períodos impositivos y su alcance a
  períodos anteriores ([LIS 18.9]); el límite de la corrección al importe de la renta efectivamente
  derivada para el conjunto ([LIS 18.10]); el ajuste secundario y sus dos repartos —parte
  proporcional a la participación y resto— con la exclusión por restitución patrimonial ([LIS
  18.11]);
* la comprobación de las operaciones vinculadas en el seno del procedimiento del obligado
  tributario, la notificación a las demás partes, la interrupción de la prescripción y la firmeza
  ([LIS 18.12]); el régimen sancionador específico: 1.000 euros por dato, 10.000 euros por conjunto
  de datos, con el límite máximo de la menor entre el 10 por ciento del conjunto de operaciones y el
  1 por ciento de la cifra de negocios, y el 15 por ciento sobre las correcciones ([LIS 18.13]); y
  la falta de efectos del valor de mercado respecto de otros impuestos ([LIS 18.14]);
* la tributación del cambio de residencia: la diferencia entre valor de mercado y valor fiscal, la
  exclusión de los elementos afectos a un establecimiento permanente en España y de los vinculados a
  financiación o garantías que hayan de volver en el plazo de un año, el fraccionamiento en cinco
  anualidades iguales cuando el traslado es a un Estado miembro de la Unión Europea o del Espacio
  Económico Europeo con acuerdo de asistencia mutua, los cinco supuestos de pérdida de vigencia y el
  reconocimiento del valor fijado por el Estado de salida ([LIS 19.1]); las operaciones con
  residentes en paraísos fiscales ([LIS 19.2]); el cómputo de la contraprestación íntegra y de la
  retención deducible ([LIS 19.3]); la no sujeción de la renta del rescate de seguros colectivos
  ([LIS 19.4]); la no integración de las rentas del pago de deudas tributarias y de las subvenciones
  a fincas forestales con período de producción medio igual o superior a 20 años ([LIS 19.5], [LIS
  19.6]);
* el período de integración de la diferencia entre la valoración contable y la fiscal ([LIS 20]);
* la exención sobre dividendos y rentas de la transmisión de participaciones: el porcentaje del 5
  por ciento —con la comprobación de que el texto vigente ya no admite el umbral alternativo de 20
  millones de euros de valor de adquisición, que solo sobrevive en la disposición transitoria
  cuadragésima—, el plazo de un año, la regla del 70 por ciento de ingresos de la participada, el
  requisito de tributación extranjera al 10 por ciento nominal y la cláusula de intercambio de
  información ([LIS 21.1]); el concepto de dividendo, los préstamos participativos del grupo y la
  exención del receptor de los dividendos entregados bajo contrato ([LIS 21.2]); la exención de la
  renta positiva en los ocho supuestos del apartado 3 y el prorrateo cuando el requisito de la letra
  b) solo se cumple en algunos ejercicios ([LIS 21.3]); las especialidades del régimen del capítulo
  VII ([LIS 21.4]); la exclusión de las entidades patrimoniales, de las agrupaciones de interés
  económico y de las entidades del art. 100 ([LIS 21.5]); la no integración de las rentas negativas
  ([LIS 21.6]); sus minoraciones ([LIS 21.7]); la deducibilidad de las rentas negativas por
  extinción ([LIS 21.8]); las rentas excluidas ([LIS 21.9]); la reducción del 5 por ciento en
  concepto de gastos de gestión, que deja la exención efectiva en el 95 por ciento ([LIS 21.10]); y
  la excepción del apartado 11, que la deja en el 100 por ciento ([LIS 21.11]);
* la exención de las rentas del establecimiento permanente: el tipo nominal del 10 por ciento, la no
  integración de las rentas negativas salvo transmisión o cese, la exención de la renta de la
  transmisión y su minoración ([LIS 22.1], [LIS 22.2]); el concepto de establecimiento permanente,
  con la obra de construcción, instalación o montaje de duración superior a 6 meses y la remisión al
  convenio ([LIS 22.3]); los establecimientos permanentes distintos ([LIS 22.4]); la regla de la
  entidad distinta e independiente ([LIS 22.5]); la remisión del apartado 6 y la exclusión de los
  paraísos fiscales ([LIS 22.6], [LIS 22.7]).

El orden de las secciones sigue el de los artículos. Los porcentajes van en puntos básicos y los
importes en céntimos, como en `LeyEspanola.IS.Tipos`: el 25 por ciento son 2.500 puntos básicos, el
5 por ciento 500 y 250.000 euros son 25.000.000 de céntimos.

No formalizado:

- [LIS 17.1] no formalizado en parte: se formaliza que la valoración sigue los criterios del Código
  de Comercio corregidos por esta Ley y cuándo las variaciones de valor razonable y las
  revalorizaciones tienen efectos fiscales; el contenido de esos criterios mercantiles llega como
  dato, porque el Código de Comercio no se formaliza en este módulo. Tampoco se formaliza la
  remisión de la letra l) del art. 15, que queda fuera de este rango.
- [LIS 17.2] no formalizado en parte: el «importe del aumento desde el punto de vista mercantil» se
  recibe como dato; lo que el precepto fija —que se prescinde de la valoración contable— sí se
  formaliza.
- [LIS 17.3] no formalizado: el contenido del régimen del capítulo VII del título VII (arts. 76 a
  89) no se formaliza aquí; se modela que su aplicación desplaza a las reglas de los apartados 4 y
  5, que es lo que fija el precepto.
- [LIS 17.5] no formalizado en parte: se formaliza que la renta se integra en el período impositivo
  en que se realizan las operaciones; el calendario de períodos impositivos del art. 27 no se
  formaliza aquí, de modo que los períodos llegan como datos.
- [LIS 17.6] no formalizado en parte: la referencia a la Ley 35/2003, de instituciones de inversión
  colectiva, y a la Directiva 2009/65/CE identifica las sociedades de inversión de capital variable
  por su norma; se modelan como dato booleano y se formaliza la consecuencia (límite del aumento del
  valor liquidativo y ausencia de deducción).
- [LIS 18.2] no formalizado en parte: el grupo se determina «según los criterios establecidos en el
  artículo 42 del Código de Comercio», que este módulo no formaliza; llega como dato
  (`existeGrupoSegunElCodigoDeComercio`). Tampoco se formaliza qué sean los administradores «de
  derecho y de hecho» más allá de su irrelevancia (véase el teorema correspondiente).
- [LIS 18.3] no formalizado en parte: el contenido concreto de la documentación específica se
  establece reglamentariamente; se formalizan el umbral de la cifra de negocios, las cinco
  operaciones excluidas y los cuatro supuestos de no exigibilidad, que es lo que fija la Ley.
- [LIS 18.4] no formalizado en parte: se formaliza el catálogo de métodos y la regla de que los
  otros métodos generalmente aceptados solo caben cuando no resulte posible aplicar los anteriores;
  el cálculo de los ajustes de comparabilidad de cada método se recibe como dato.
- [LIS 18.9] no formalizado en parte: el procedimiento y sus prórrogas se fijan reglamentariamente;
  se formalizan el límite de cuatro períodos impositivos, el alcance a períodos anteriores y la
  modificación por variación significativa de las circunstancias económicas.
- [LIS 18.12] no formalizado en parte: se formalizan la notificación a las demás partes, la
  interrupción de la prescripción, la firmeza y la inaplicación de los arts. 57.2 y 135 de la Ley
  58/2003; los números 1.º —la comprobación se lleva a cabo en el seno del procedimiento del
  obligado tributario—, 4.º —se aplica a los vinculados que sean contribuyentes de este Impuesto,
  del Impuesto sobre la Renta de las Personas Físicas o del Impuesto sobre la Renta de no
  Residentes— y 5.º —sin perjuicio de los tratados y convenios internacionales— se recogen en el
  docstring de la declaración sin generar un predicado propio, y los plazos procesales concretos son
  los de la Ley General Tributaria, que no se formaliza aquí.
- [LIS 18.13] no formalizado en parte: se formalizan las cuantías, el límite máximo y el tipo de la
  multa proporcional; la incompatibilidad con los arts. 191, 192, 193 y 195 de la Ley 58/2003 se
  enuncia como regla sin cuantificarla, porque esos preceptos no se formalizan aquí.
- [LIS 19.1] no formalizado en parte: los intereses de demora y la constitución de garantías se
  rigen por la Ley 58/2003 y su normativa de desarrollo; se formalizan los plazos que la propia LIS
  fija (seis meses, diez días, un mes), el número de fracciones y de fracciones restantes, y los
  cinco supuestos de pérdida de vigencia. El ejercicio de la opción «exclusivamente en la propia
  declaración del impuesto» se recoge en el docstring de `puedeFraccionarElPago`, y la remisión al
  art. 78 en caso de afectación a un establecimiento permanente queda fuera de este rango.
- [LIS 19.2] no formalizado en parte: la calificación de un país o territorio como paraíso fiscal se
  debe a la disposición adicional primera de la Ley 36/2006, que no se formaliza; llega como dato.
  Las especialidades reglamentarias de la documentación tampoco se formalizan.
- [LIS 19.3] no formalizado en parte: la retención procedente se recibe como dato; se formaliza cuál
  es deducible de la cuota en cada uno de los tres supuestos del apartado y el cálculo del importe
  íntegro cuando no pueda probarse la contraprestación devengada.
- [LIS 19.4] no formalizado en parte: los requisitos de la disposición adicional primera del texto
  refundido de la Ley de Regulación de los Planes y Fondos de Pensiones no se formalizan; se modelan
  los dos supuestos de no sujeción y la conservación de la naturaleza de las primas.
- [LIS 19.5] no formalizado en parte: las deudas tributarias del art. 125.2 de esta Ley y del art.
  73 de la Ley 16/1985, del Patrimonio Histórico Español, se identifican por su norma; se formaliza
  la no integración en la base imponible, que es lo que fija el apartado.
- [LIS 21.1.b), párrafo 5.º] no formalizado en parte: se formaliza el requisito de tributación de la
  entidad participada; cuando esta obtenga a su vez dividendos o rentas de la transmisión de
  valores, el precepto exige que el requisito se cumpla «al menos en la entidad indirectamente
  participada», extremo que el modelo resuelve aportando los datos de tributación de la entidad que
  los cumple, sin reconstruir la cadena de participaciones.
- [LIS 21.3, párrafos 5.º y 6.º] no formalizado en parte: se formaliza el prorrateo por ejercicios
  de tenencia del párrafo 4.º; cuando la participación transmitida lo sea en una entidad que a su
  vez participa en dos o más entidades respecto de las que solo en alguna se cumplen los requisitos,
  el reparto de la renta entre ellas (números 1.º y 2.º) y el derecho a la deducción del art. 31 por
  la parte no exenta se recogen aquí y no se computan, porque el art. 31 queda fuera de este rango.
- [LIS 21.2] no formalizado en parte: el contrato que versa sobre los valores y el registro contable
  se reciben como datos; se formalizan los tres requisitos que el precepto exige al receptor del
  importe.
- [LIS 21.4] no formalizado en parte: la renta diferida en la entidad transmitente y el valor de
  mercado en el momento de la adquisición se reciben como datos; se formaliza la regla de que la
  exención no alcanza a esa renta mientras no se acredite la integración.
- [LIS 21.5] no formalizado en parte: el concepto de entidad patrimonial es el del art. 5.2,
  formalizado en `LeyEspanola.IS.HechoImponibleYContribuyentes`; aquí llega como dato booleano para
  no duplicar el concepto. El régimen de transparencia fiscal internacional del art. 100 se recibe
  como porcentaje de rentas.
- [LIS 21.6] no formalizado en parte: el reparto de la renta entre la parte que corresponde a
  beneficios no distribuidos y la que se entiende generada linealmente se formaliza en el apartado
  3; en el 6 solo se formaliza la regla de no integración y su aplicación parcial.
- [LIS 21.8] no formalizado en parte: qué sea «operación de reestructuración» se remite al capítulo
  VII del título VII, que no se formaliza; llega como dato.
- [LIS 21.9] no formalizado en parte: el fondo de regulación de carácter público del mercado
  hipotecario se identifica por su denominación legal, y la opción por las deducciones de los arts.
  31 y 32 se recibe como dato; se formaliza la exclusión.
- [LIS 22.3] no formalizado en parte: se formaliza la cláusula de la obra de construcción,
  instalación o montaje de duración superior a 6 meses y la remisión al convenio; el catálogo de
  lugares (minas, pozos, canteras, explotaciones) se agrupa en la categoría de instalaciones o
  lugares de trabajo, porque el precepto no añade requisitos distintos para cada uno.
- [LIS 22.5] no formalizado en parte: las funciones desarrolladas, los activos utilizados y los
  riesgos asumidos determinan una renta que se recibe como dato; se formaliza la regla de la entidad
  distinta e independiente y la adición de las rentas internas cuando el convenio lo establece.
- [LIS 22.6] no formalizado en parte: véase la interpretación sobre el apartado al que remite y sobre
  el alcance de la remisión a las circunstancias de las rentas obtenidas en el extranjero; el
  ejercicio de la opción por cada establecimiento permanente se formaliza como regla de
  individualización.
- [LIS DT40] no formalizado en parte: se formaliza el régimen transitorio de las participaciones
  adquiridas antes de 2021 con valor de adquisición superior a 20 millones de euros, pero no su
  interacción con el art. 32, que queda fuera de este rango.

Simplificaciones:

* El «año» de posesión del art. 21.1.a) se mide en meses (`12`), como el plazo mínimo del art.
  5.2.d) en `LeyEspanola.IS.HechoImponibleYContribuyentes`: la Ley no da una cifra de días y el
  cómputo de un año de fecha a fecha no altera ningún umbral del precepto. Caso: una participación
  poseída once meses antes del día en que es exigible el beneficio y un mes más después completa el
  plazo; poseída once meses y ningún día más, no lo completa. Fuente: art. 21.1.a) LIS
  (BOE-A-2014-12328): «La participación correspondiente se deberá poseer de manera ininterrumpida
  durante el año anterior al día en que sea exigible el beneficio que se distribuya o, en su
  defecto, se deberá mantener posteriormente durante el tiempo necesario para completar dicho
  plazo».
* Los porcentajes se comparan en puntos básicos con multiplicación entera, de modo que el 75 por
  ciento del art. 18.6 se comprueba como `total * 75 < parte * 100` y el 70 por ciento del art.
  21.1.a) como `ingresos * 70 < dividendos * 100`: la comparación es exacta y no pierde precisión
  por truncamiento. Caso: unos ingresos de 1.000.000 de céntimos con 700.000 de dividendos no
  superan el 70 por ciento (700.000 × 100 = 70.000.000 no es mayor que 1.000.000 × 70 = 70.000.000)
  y no exigen participación indirecta; con 700.001 sí. Fuente: art. 21.1.a) LIS: «en más del 70 por
  ciento de sus ingresos».
* La retribución mínima del socio profesional del art. 18.6.c).2.º se calcula como `salarioMedio * 3
  / 2`, es decir 1,5 veces el salario medio; cuando no hay asalariados con funciones análogas, como
  `iprem * 5`. Caso: con un salario medio de 20.000 euros la retribución mínima es 30.000 euros; sin
  asalariados análogos y un IPREM de 8.400 euros, la mínima es 42.000 euros. Fuente: art.
  18.6.c).2.º LIS: «No sea inferior a 1,5 veces el salario medio de los asalariados de la entidad
  que cumplan funciones análogas... En ausencia de estos últimos, la cuantía... no podrá ser
  inferior a 5 veces el Indicador Público de Renta de Efectos Múltiples».
* La reducción del 5 por ciento del art. 21.10 se aplica restando el 5 por ciento del importe, no
  multiplicando por el 95 por ciento: el precepto dice que el importe «se reducirá... en un 5 por
  ciento», de modo que la exención efectiva es del 95 por ciento del importe y la suma de la parte
  exenta y la reducida reproduce el importe íntegro. Caso: un dividendo de 10.000 euros deja exentos
  9.500 euros y 500 euros de gastos de gestión; con la multiplicación por 95 por ciento el resultado
  es el mismo salvo en los importes en que el 5 por ciento no es entero. Fuente: art. 21.10 LIS: «se
  reducirá, a efectos de la aplicación de dicha exención, en un 5 por ciento en concepto de gastos
  de gestión referidos a dichas participaciones».
* El «mes» del art. 19.1 se mide en meses (`1`, `6`) y no en días, porque el precepto habla de un
  mes y de seis meses y no fija una cifra de días; los diez días del requerimiento de garantías sí
  son días. Caso: el contribuyente que ha trasladado su residencia dispone de un mes, contado desde
  la pérdida de vigencia del fraccionamiento, para ingresar las cantidades afectadas. Fuente: art.
  19.1 LIS: «deberán ser ingresadas en el plazo de un mes contado a partir de que se produzca la
  pérdida de vigencia del fraccionamiento» y «en el plazo de 10 días contados a partir del siguiente
  a la notificación del mismo».
* La división de la deuda tributaria del art. 19.1 en cinco anualidades iguales se calcula con
  división entera, de modo que la suma de las cinco fracciones puede quedar por debajo de la deuda
  en los céntimos no divisibles; el módulo no reparte el resto. Caso: una deuda de 100.003 céntimos
  da cinco fracciones de 20.000 céntimos y deja 3 céntimos sin asignar. Fuente: art. 19.1 LIS:
  «podrá optar por fraccionar el pago de la deuda tributaria resultante de la aplicación de lo
  dispuesto en el párrafo anterior por quintas partes anuales iguales».

Interpretaciones:

* El art. 22.6 remite a «las circunstancias previstas en el apartado 8 del artículo anterior» y a
  «la letra c) de dicho apartado», pero el apartado 8 del art. 21 regula la deducibilidad de las
  rentas negativas por extinción y no tiene letras: la única letra c) que trata de la opción por las
  deducciones de los arts. 31 y 32 es la del apartado 9. Se modela la remisión referida al apartado
  9. La remisión se limita además a las circunstancias que se den «respecto de las rentas obtenidas
  en el extranjero», de modo que solo alcanza a la letra c) de ese apartado —rentas de fuente
  extranjera con opción por la deducción— y no a las letras a) y b), que versan sobre las rentas del
  fondo de regulación del mercado hipotecario y sobre las de las agrupaciones de interés económico y
  uniones temporales, rentas que no son rentas obtenidas en el extranjero. Caso: una entidad con un
  establecimiento permanente en un país con convenio que opta por la deducción del art. 31 en lugar
  de la exención: con la remisión al apartado 9 el régimen del art. 22 no se aplica y la entidad
  deduce; con la remisión literal al apartado 8, la opción no tendría encaje y el régimen se
  aplicaría igual. Y una entidad que obtiene por medio de su establecimiento permanente rentas
  distribuidas por el fondo de regulación del mercado hipotecario: la letra a) no le cierra el
  régimen del art. 22, que se aplica si se cumplen sus requisitos. Fuente: art. 22.6 LIS
  (BOE-A-2014-12328): «No se aplicará el régimen previsto en este artículo cuando se den, respecto de
  las rentas obtenidas en el extranjero, las circunstancias previstas en el apartado 8 del artículo
  anterior. La opción a que se refiere la letra c) de dicho apartado se ejercerá por cada
  establecimiento permanente fuera del territorio español», frente al art. 21.9 LIS, cuyas letras a)
  y b) se refieren al fondo de regulación del mercado hipotecario y a las agrupaciones de interés
  económico y uniones temporales y cuya letra c) es la de las rentas de fuente extranjera con opción
  por los arts. 31 o 32.
* El art. 21.1.a) se lee sin umbral alternativo de valor de adquisición: el texto vigente exige solo
  el 5 por ciento de participación, y el umbral de 20 millones de euros que la redacción original
  admitía («o bien que su valor de adquisición sea superior a 20 millones de euros») fue suprimido
  por la Ley 11/2020, de 30 de diciembre; solo sobrevive, para las participaciones adquiridas en
  períodos iniciados antes de 2021, en la disposición transitoria cuadragésima. Caso: una
  participación del 3 por ciento adquirida en 2022 por 30 millones de euros no abre la exención; la
  misma participación adquirida en 2019 por 30 millones sí, y solo en los períodos 2021 a 2025.
  Fuente: art. 21.1.a), párrafo 1.º, LIS (BOE-A-2014-12328), en la redacción del art. 65.2 de la Ley
  11/2020, y disposición transitoria cuadragésima LIS: «Las participaciones adquiridas en los
  períodos impositivos iniciados con anterioridad al 1 de enero de 2021 que tuvieran un valor de
  adquisición superior a 20 millones de euros sin alcanzar el porcentaje establecido en el primer
  párrafo de la letra a) del apartado 1 del artículo 21... aplicarán el régimen fiscal establecido
  en dichos artículos... durante los períodos impositivos que se inicien dentro de los años 2021,
  2022, 2023, 2024 y 2025».
* El art. 18.3.b) exige la documentación a las uniones temporales de empresas «que se acojan al
  régimen establecido en el artículo 22 de esta Ley»; pero el art. 22 regula la exención de las
  rentas obtenidas a través de un establecimiento permanente y el régimen de las uniones temporales
  es el de los arts. 45 a 47. La fricción no cambia el resultado del modelo, que se limita a recibir
  como dato si la unión se acoge al régimen mencionado. Caso: una unión temporal acogida al régimen
  del capítulo II del título VII debe documentar sus operaciones con sus miembros aunque esté exenta
  del deber general por la letra b). Fuente: art. 18.3.b), último inciso, LIS: «No obstante, la
  documentación específica será exigible en el caso de uniones temporales de empresas o fórmulas de
  colaboración análogas a las uniones temporales, que se acojan al régimen establecido en el
  artículo 22 de esta Ley», frente al art. 45 LIS, que es el que regula el régimen de las uniones
  temporales.

Criterios:

* Dos bifurcaciones del texto quedan parametrizadas en `Criterios`, cada una con su caso y su fuente
  en el campo correspondiente: el porcentaje del 25 por ciento aplicado a los parientes de los
  consejeros ([LIS 18.2.c]) y el alcance de la relajación del requisito de participación del art.
  21.6.a) a las rentas positivas del art. 21.3 ([LIS 21.6]). -/

open LeyEspanola.IS

namespace LeyEspanola.IS.ValoracionYExencionParticipaciones

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 18.2, párrafo 2.º: la participación «igual o superior al 25 por ciento» se exige «en los
  supuestos en los que la vinculación se defina en función de la relación de los socios o partícipes
  con la entidad», y la letra c) alcanza tanto a los parientes de los socios como a los de los
  consejeros o administradores. `false` = el porcentaje solo se exige cuando el pariente lo es de un
  socio o partícipe, porque la relación del consejero con la entidad no se define por una
  participación (lectura adoptada); `true` = se exige también al pariente del consejero o
  administrador. Caso: el cónyuge de un consejero sin participación alguna en el capital; con
  `false` está vinculado y sus operaciones se valoran por el valor de mercado; con `true` no hay
  vinculación y la operación queda fuera del art. 18. Fuente: art. 18.2, párrafo 2.º, LIS
  (BOE-A-2014-12328): «En los supuestos en los que la vinculación se defina en función de la
  relación de los socios o partícipes con la entidad, la participación deberá ser igual o superior
  al 25 por ciento», frente a la letra c), que menciona a los parientes «de los socios o partícipes,
  consejeros o administradores». -/
  elParentescoDeUnConsejeroExigeEl25PorCiento : Bool := false
  /-- Art. 21.6.a): el requisito del porcentaje de participación del art. 21.1.a) «se entenderá cumplido
  cuando el mismo se haya alcanzado en algún momento durante el año anterior al día en que se
  produzca la transmisión». El apartado 6 regula las rentas negativas y el apartado 3 exige el
  porcentaje «el día en que se produzca la transmisión». `false` = la relajación vale solo para las
  rentas negativas, que es donde el texto la sitúa (lectura adoptada); `true` = vale también para la
  renta positiva exenta del apartado 3. Caso: se transmite el 4 por ciento de una entidad que se
  tuvo el 6 por ciento durante seis meses del año anterior; con `false` la renta positiva no está
  exenta (aunque la negativa no se integraría) y con `true` la renta positiva también queda exenta.
  Fuente: art. 21.3, párrafo 2.º, LIS: «El requisito previsto en la letra a) del apartado 1 de este
  artículo deberá cumplirse el día en que se produzca la transmisión», frente al art. 21.6.a) LIS:
  «No obstante, el requisito relativo al porcentaje de participación se entenderá cumplido cuando el
  mismo se haya alcanzado en algún momento durante el año anterior al día en que se produzca la
  transmisión». -/
  laRelajacionDel21_6TambienEximeLaRentaPositiva : Bool := false
  deriving Repr, DecidableEq

/-! ## Art. 17. Regla general y reglas especiales de valoración en las transmisiones lucrativas y
societarias -/

/-- [LIS 17.1] Criterio de valoración fiscal de un elemento patrimonial. -/
inductive CriterioDeValoracion where
  /-- [LIS 17.1] Los criterios del Código de Comercio, corregidos por los preceptos de esta Ley. -/
  | delCodigoDeComercioCorregido
  /-- [LIS 17.4] El valor de mercado. -/
  | valorDeMercado
  /-- [LIS 17.2] El importe del aumento desde el punto de vista mercantil. -/
  | importeMercantilDelAumento
  /-- [LIS 17.3] El que resulte del capítulo VII del título VII. -/
  | delRegimenFiscalEspecial
  deriving Repr, DecidableEq

/-- [LIS 17.1, párrafo 2.º] ¿Produce efectos fiscales una variación de valor originada por la aplicación
del criterio del valor razonable? No mientras no deba imputarse a la cuenta de pérdidas y ganancias,
o a una cuenta de reservas si así lo establece una norma legal o reglamentaria. -/
def laVariacionPorValorRazonableProduceEfectosFiscales
    (imputableALaCuentaDePerdidasYGanancias : Bool)
    (imputableAUnaCuentaDeReservasPorNormaLegalOReglamentaria : Bool) : Bool :=
  imputableALaCuentaDePerdidasYGanancias || imputableAUnaCuentaDeReservasPorNormaLegalOReglamentaria

/-- [LIS 17.1, párrafo 2.º] Importe de la revalorización contable que se integra en la base imponible:
solo cuando una norma legal o reglamentaria obligue a incluir su importe en la cuenta de pérdidas y
ganancias. -/
def revalorizacionIntegrable (importeDeLaRevalorizacion : Centimos)
    (normaLegalOReglamentariaQueObligaAIncluirla : Bool) : Centimos :=
  if normaLegalOReglamentariaQueObligaAIncluirla then importeDeLaRevalorizacion else 0

/-- [LIS 17.1, párrafo 2.º] Valor fiscal de un elemento revalorizado contablemente: la revalorización no
integrada en la base imponible no determina un mayor valor a efectos fiscales. -/
def valorFiscalTrasLaRevalorizacion (valorFiscalPrevio revalorizacion : Centimos)
    (laRevalorizacionSeIntegra : Bool) : Centimos :=
  if laRevalorizacionSeIntegra then valorFiscalPrevio + revalorizacion else valorFiscalPrevio

example : laVariacionPorValorRazonableProduceEfectosFiscales false false = false := by decide
example : laVariacionPorValorRazonableProduceEfectosFiscales false true = true := by decide
example : laVariacionPorValorRazonableProduceEfectosFiscales true false = true := by decide
example : revalorizacionIntegrable (euros 5000) false = 0 := by decide
example : revalorizacionIntegrable (euros 5000) true = euros 5000 := by decide
example : valorFiscalTrasLaRevalorizacion (euros 10000) (euros 2000) true = euros 12000 := by decide
example : valorFiscalTrasLaRevalorizacion (euros 10000) (euros 2000) false = euros 10000 := by decide

/-- [LIS 17.1, párrafo 2.º] Una revalorización que no se integra en la base imponible no aumenta el
valor fiscal del elemento revalorizado. -/
theorem laRevalorizacionNoIntegradaNoDeterminaUnMayorValor (valorFiscalPrevio revalorizacion : Centimos) :
    valorFiscalTrasLaRevalorizacion valorFiscalPrevio revalorizacion false = valorFiscalPrevio := rfl

/-- [LIS 17.1, párrafo 2.º] Mientras la variación de valor razonable no haya de imputarse a la cuenta de
pérdidas y ganancias ni a una cuenta de reservas por norma legal o reglamentaria, carece de efectos
fiscales. -/
theorem laVariacionNoImputableCareceDeEfectosFiscales (a b : Bool) (ha : a = false) (hb : b = false) :
    laVariacionPorValorRazonableProduceEfectosFiscales a b = false := by
  simp [laVariacionPorValorRazonableProduceEfectosFiscales, ha, hb]

/-- [LIS 17.2] Valoración fiscal de las operaciones de aumento de capital o fondos propios por
compensación de créditos: el importe del aumento desde el punto de vista mercantil, con
independencia de cuál sea la valoración contable (por eso el segundo argumento se ignora). -/
def valorFiscalDelAumentoPorCompensacionDeCreditos (importeMercantilDelAumento : Centimos)
    (_valoracionContable : Centimos) : Centimos :=
  importeMercantilDelAumento

example : valorFiscalDelAumentoPorCompensacionDeCreditos (euros 1000) (euros 400) = euros 1000 := by decide
example :
    valorFiscalDelAumentoPorCompensacionDeCreditos (euros 1000) (euros 9000) = euros 1000 := by decide

/-- [LIS 17.2] La valoración contable del aumento por compensación de créditos no altera su valor
fiscal: el apartado 2 lo fija «con independencia de cuál sea la valoración contable». -/
theorem laValoracionContableNoAlteraElValorFiscalDelAumento (importeMercantil contableA contableB : Centimos) :
    valorFiscalDelAumentoPorCompensacionDeCreditos importeMercantil contableA =
      valorFiscalDelAumentoPorCompensacionDeCreditos importeMercantil contableB := rfl

/-- [LIS 17.4] Supuestos en que el artículo somete el elemento patrimonial a una regla de valoración.
-/
inductive SupuestoDeValoracion where
  /-- [LIS 17.1] Regla general: los criterios del Código de Comercio corregidos por esta Ley. -/
  | reglaGeneral
  /-- [LIS 17.4.a] Transmisión o adquisición a título lucrativo. -/
  | transmisionOAdquisicionATituloLucrativo
  /-- [LIS 17.4.b] Aportación a entidades y valores recibidos en contraprestación. -/
  | aportacionAEntidades
  /-- [LIS 17.4.c] Transmisión a los socios por disolución, separación, reducción del capital con
  devolución de aportaciones, reparto de la prima de emisión y distribución de beneficios. -/
  | transmisionAlSocio
  /-- [LIS 17.4.d] Transmisión en virtud de fusión y escisión total o parcial. -/
  | fusionOEscision
  /-- [LIS 17.4.e] Adquisición por permuta. -/
  | permuta
  /-- [LIS 17.4.f] Adquisición por canje o conversión. -/
  | canjeOConversion
  deriving Repr, DecidableEq

/-- Datos de una operación de las que el art. 17 somete a una regla de valoración. -/
structure Operacion where
  /-- [LIS 17.4] Supuesto en que se subsume la operación. -/
  supuesto : SupuestoDeValoracion := .reglaGeneral
  /-- [LIS 17.4.a] Se trata de una subvención, que el precepto excluye de la consideración de
  adquisición a título lucrativo. -/
  esSubvencion : Bool := false
  /-- [LIS 17.3, párrafo 3.º] Resulta de aplicación el régimen del capítulo VII del título VII, de modo
  que no se acude al valor de mercado del apartado 4. -/
  aplicaElRegimenDelCapituloVII : Bool := false
  /-- [LIS 17.2 y 17.4.b)] La operación es un aumento de capital o fondos propios por compensación de
  créditos, que la letra b) excluye expresamente. -/
  esAumentoPorCompensacionDeCreditos : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 17.4] ¿Se valora el elemento patrimonial por su valor de mercado? Se exige en las letras a), c)
y e) sin excepción —salvo que la letra a) no alcanza a las subvenciones— y en las letras b), d) y f)
«salvo que resulte de aplicación el régimen previsto en el Capítulo VII del Título VII», exclusión
que la letra b) extiende al aumento por compensación de créditos del apartado 2. -/
def seValoraPorValorDeMercado (o : Operacion) : Bool :=
  match o.supuesto with
  | .reglaGeneral => false
  | .transmisionOAdquisicionATituloLucrativo => !o.esSubvencion
  | .transmisionAlSocio => true
  | .permuta => true
  | .aportacionAEntidades => !o.aplicaElRegimenDelCapituloVII && !o.esAumentoPorCompensacionDeCreditos
  | .fusionOEscision => !o.aplicaElRegimenDelCapituloVII
  | .canjeOConversion => !o.aplicaElRegimenDelCapituloVII

/-- [LIS 17.1, 17.2, 17.3 y 17.4] Criterio de valoración que corresponde a la operación. El aumento por
compensación de créditos se rige por el apartado 2; la aportación, la fusión o escisión y el canje,
por el régimen del capítulo VII cuando resulte de aplicación; y en los demás casos, por el valor de
mercado si el supuesto lo impone y, si no, por la regla general del apartado 1. -/
def criterioDeValoracion (o : Operacion) : CriterioDeValoracion :=
  if o.esAumentoPorCompensacionDeCreditos then .importeMercantilDelAumento
  else if o.aplicaElRegimenDelCapituloVII &&
      (o.supuesto == .aportacionAEntidades || o.supuesto == .fusionOEscision ||
        o.supuesto == .canjeOConversion) then
    .delRegimenFiscalEspecial
  else if seValoraPorValorDeMercado o then .valorDeMercado
  else .delCodigoDeComercioCorregido

example : seValoraPorValorDeMercado { supuesto := .reglaGeneral } = false := by decide
example : seValoraPorValorDeMercado { supuesto := .permuta } = true := by decide
example : seValoraPorValorDeMercado { supuesto := .transmisionAlSocio } = true := by decide
example :
    seValoraPorValorDeMercado { supuesto := .transmisionOAdquisicionATituloLucrativo } = true := by decide
example :
    seValoraPorValorDeMercado
      { supuesto := .transmisionOAdquisicionATituloLucrativo, esSubvencion := true } = false := by decide
example :
    seValoraPorValorDeMercado { supuesto := .aportacionAEntidades } = true := by decide
example :
    seValoraPorValorDeMercado
      { supuesto := .aportacionAEntidades, aplicaElRegimenDelCapituloVII := true } = false := by decide
example :
    seValoraPorValorDeMercado
      { supuesto := .aportacionAEntidades, esAumentoPorCompensacionDeCreditos := true } = false := by decide
example :
    seValoraPorValorDeMercado
      { supuesto := .fusionOEscision, aplicaElRegimenDelCapituloVII := true } = false := by decide
example :
    seValoraPorValorDeMercado
      { supuesto := .canjeOConversion, aplicaElRegimenDelCapituloVII := true } = false := by decide
example : criterioDeValoracion { supuesto := .reglaGeneral } = .delCodigoDeComercioCorregido := by decide
example : criterioDeValoracion { supuesto := .permuta } = .valorDeMercado := by decide
example :
    criterioDeValoracion { supuesto := .fusionOEscision, aplicaElRegimenDelCapituloVII := true } =
      .delRegimenFiscalEspecial := by decide
example :
    criterioDeValoracion
      { supuesto := .transmisionOAdquisicionATituloLucrativo, aplicaElRegimenDelCapituloVII := true } =
      .valorDeMercado := by decide
example :
    criterioDeValoracion
      { supuesto := .aportacionAEntidades, esAumentoPorCompensacionDeCreditos := true } =
      .importeMercantilDelAumento := by decide

/-- [LIS 17.4.a] Una subvención no se valora por su valor de mercado: el precepto la excluye de la
consideración de transmisión o adquisición a título lucrativo. -/
theorem laSubvencionNoSeValoraPorSuValorDeMercado (esAumentoPorCompensacionDeCreditos : Bool) :
    seValoraPorValorDeMercado
        { supuesto := .transmisionOAdquisicionATituloLucrativo, esSubvencion := true,
          esAumentoPorCompensacionDeCreditos := esAumentoPorCompensacionDeCreditos } = false := by
  simp [seValoraPorValorDeMercado]

/-- [LIS 17.4.e] La permuta se valora por el valor de mercado sin excepción: la letra e) no admite el
régimen del capítulo VII del título VII, a diferencia de las letras b), d) y f). -/
theorem laPermutaSeValoraSiemprePorSuValorDeMercado (esSubvencion aplicaElRegimenDelCapituloVII : Bool) :
    seValoraPorValorDeMercado
        { supuesto := .permuta, esSubvencion := esSubvencion,
          aplicaElRegimenDelCapituloVII := aplicaElRegimenDelCapituloVII } = true := rfl

/-- [LIS 17.3, párrafo 3.º, y 17.4.b), d) y f)] Bajo el régimen del capítulo VII del título VII la
aportación, la fusión o escisión y el canje no se valoran por el valor de mercado. -/
theorem elRegimenDelCapituloVIIDesplazaElValorDeMercado (s : SupuestoDeValoracion)
    (hs : s = .aportacionAEntidades ∨ s = .fusionOEscision ∨ s = .canjeOConversion) :
    seValoraPorValorDeMercado { supuesto := s, aplicaElRegimenDelCapituloVII := true } = false := by
  rcases hs with h | h | h <;> simp [seValoraPorValorDeMercado, h]

/-- [LIS 17.2] El aumento de capital por compensación de créditos se rige por el apartado 2 y no por el
valor de mercado, aunque se haya instrumentado como aportación a la entidad. -/
theorem elAumentoPorCompensacionDeCreditosNoSeValoraPorValorDeMercado :
    criterioDeValoracion
        { supuesto := .aportacionAEntidades, esAumentoPorCompensacionDeCreditos := true } =
      .importeMercantilDelAumento := rfl

/-- [LIS 17.5] Importes de la operación que sirven para cuantificar la renta integrable en la base
imponible. -/
structure Importes where
  valorDeMercadoDeLoTransmitido : Saldo := 0
  valorFiscalDeLoTransmitido : Saldo := 0
  valorDeMercadoDeLoAdquirido : Saldo := 0
  valorFiscalDeLoEntregado : Saldo := 0
  importeDelAumentoEnLaProporcionQueCorresponda : Saldo := 0
  valorFiscalDelCreditoCapitalizado : Saldo := 0
  deriving Repr, DecidableEq

/-- [LIS 17.5] Renta que integra en su base imponible la entidad transmitente. En las letras a), b), c)
y d) del apartado 4, la diferencia entre el valor de mercado de los elementos transmitidos y su
valor fiscal; en las letras e) y f), la diferencia entre el valor de mercado de los elementos
adquiridos y el valor fiscal de los entregados; en el aumento por compensación de créditos, la
diferencia entre el importe del aumento en la proporción que le corresponda y el valor fiscal del
crédito capitalizado. Devuelve cero cuando el supuesto no genera renta por este apartado, porque la
operación no se ha realizado a valor de mercado o porque su régimen es el del capítulo VII del
título VII. -/
def rentaIntegrablePorLaEntidadTransmitente (o : Operacion) (i : Importes) : Saldo :=
  if o.esAumentoPorCompensacionDeCreditos then
    i.importeDelAumentoEnLaProporcionQueCorresponda - i.valorFiscalDelCreditoCapitalizado
  else if o.aplicaElRegimenDelCapituloVII &&
      (o.supuesto == .aportacionAEntidades || o.supuesto == .fusionOEscision ||
        o.supuesto == .canjeOConversion) then
    0
  else
    match o.supuesto with
    | .reglaGeneral => 0
    | .permuta => i.valorDeMercadoDeLoAdquirido - i.valorFiscalDeLoEntregado
    | .canjeOConversion => i.valorDeMercadoDeLoAdquirido - i.valorFiscalDeLoEntregado
    | .transmisionOAdquisicionATituloLucrativo =>
        i.valorDeMercadoDeLoTransmitido - i.valorFiscalDeLoTransmitido
    | .aportacionAEntidades => i.valorDeMercadoDeLoTransmitido - i.valorFiscalDeLoTransmitido
    | .transmisionAlSocio => i.valorDeMercadoDeLoTransmitido - i.valorFiscalDeLoTransmitido
    | .fusionOEscision => i.valorDeMercadoDeLoTransmitido - i.valorFiscalDeLoTransmitido

/-- [LIS 17.5, párrafo 3.º] En la adquisición a título lucrativo la entidad adquirente integra en su
base imponible el valor de mercado del elemento patrimonial adquirido, y no una diferencia. -/
def importeIntegrablePorLaEntidadAdquirenteLucrativa (o : Operacion) (i : Importes) : Saldo :=
  match o.supuesto with
  | .transmisionOAdquisicionATituloLucrativo => if o.esSubvencion then 0 else i.valorDeMercadoDeLoAdquirido
  | _ => 0

example :
    rentaIntegrablePorLaEntidadTransmitente { supuesto := .transmisionAlSocio }
        { valorDeMercadoDeLoTransmitido := euros 1000, valorFiscalDeLoTransmitido := euros 400 } =
      euros 600 := by decide
example :
    rentaIntegrablePorLaEntidadTransmitente { supuesto := .permuta }
        { valorDeMercadoDeLoAdquirido := euros 1000, valorFiscalDeLoEntregado := euros 400 } =
      euros 600 := by decide
example :
    rentaIntegrablePorLaEntidadTransmitente
        { supuesto := .permuta }
        { valorDeMercadoDeLoTransmitido := euros 9000, valorFiscalDeLoTransmitido := euros 100 } =
      euros 0 := by decide
example :
    rentaIntegrablePorLaEntidadTransmitente
        { supuesto := .aportacionAEntidades, esAumentoPorCompensacionDeCreditos := true }
        { importeDelAumentoEnLaProporcionQueCorresponda := euros 500,
          valorFiscalDelCreditoCapitalizado := euros 200 } = euros 300 := by decide
example :
    rentaIntegrablePorLaEntidadTransmitente
        { supuesto := .fusionOEscision, aplicaElRegimenDelCapituloVII := true }
        { valorDeMercadoDeLoTransmitido := euros 1000, valorFiscalDeLoTransmitido := euros 400 } =
      euros 0 := by decide
example :
    importeIntegrablePorLaEntidadAdquirenteLucrativa
        { supuesto := .transmisionOAdquisicionATituloLucrativo }
        { valorDeMercadoDeLoAdquirido := euros 700 } = euros 700 := by decide
example :
    importeIntegrablePorLaEntidadAdquirenteLucrativa
        { supuesto := .transmisionOAdquisicionATituloLucrativo, esSubvencion := true }
        { valorDeMercadoDeLoAdquirido := euros 700 } = euros 0 := by decide

/-- [LIS 17.5, párrafo 2.º] En la permuta y en el canje la renta no mira el valor de mercado ni el valor
fiscal de lo transmitido: se mide por el valor de mercado de lo adquirido y por el valor fiscal de
lo entregado. -/
theorem laPermutaNoMiraLoTransmitido (i j : Importes)
    (hadquirido : i.valorDeMercadoDeLoAdquirido = j.valorDeMercadoDeLoAdquirido)
    (hentregado : i.valorFiscalDeLoEntregado = j.valorFiscalDeLoEntregado) :
    rentaIntegrablePorLaEntidadTransmitente { supuesto := .permuta } i =
      rentaIntegrablePorLaEntidadTransmitente { supuesto := .permuta } j := by
  simp [rentaIntegrablePorLaEntidadTransmitente, hadquirido, hentregado]

/-- [LIS 17.5, párrafo 1.º] Sin diferencia entre el valor de mercado y el valor fiscal del elemento
transmitido no hay renta que integrar en las letras a), b), c) y d) del apartado 4. -/
theorem sinDiferenciaNoHayRentaQueIntegrar (s : SupuestoDeValoracion) (v : Saldo)
    (hs : s = .transmisionOAdquisicionATituloLucrativo ∨ s = .aportacionAEntidades ∨
      s = .transmisionAlSocio ∨ s = .fusionOEscision) :
    rentaIntegrablePorLaEntidadTransmitente { supuesto := s }
        { valorDeMercadoDeLoTransmitido := v, valorFiscalDeLoTransmitido := v } = 0 := by
  rcases hs with h | h | h | h <;> simp [rentaIntegrablePorLaEntidadTransmitente, h]

/-- [LIS 17.5, párrafo 3.º] La entidad que adquiere a título lucrativo integra el valor de mercado del
elemento adquirido: no hay diferencia que restar. -/
theorem laAdquisicionLucrativaIntegraElValorDeMercado (adquirido : Saldo) :
    importeIntegrablePorLaEntidadAdquirenteLucrativa { supuesto := .transmisionOAdquisicionATituloLucrativo }
        { valorDeMercadoDeLoAdquirido := adquirido } = adquirido := rfl

/-- [LIS 17.5, párrafo 4.º] ¿Se integra la renta en el período impositivo en que se realiza la operación
de la que deriva, y no en otro? -/
def seIntegraEnElPeriodoEnQueSeRealizaLaOperacion (periodoImpositivoDeLaOperacion
    periodoImpositivoDeLaIntegracion : Nat) : Bool :=
  periodoImpositivoDeLaOperacion == periodoImpositivoDeLaIntegracion

example : seIntegraEnElPeriodoEnQueSeRealizaLaOperacion 2026 2026 = true := by decide
example : seIntegraEnElPeriodoEnQueSeRealizaLaOperacion 2026 2027 = false := by decide

/-- [LIS 17.5, párrafo 4.º] La renta del artículo se integra en el período impositivo en que se realizan
las operaciones de las que deriva: integrarla en un período posterior incumple la regla. -/
theorem laRentaSeIntegraEnElPeriodoDeLaOperacion (periodo posterior : Nat) (h : posterior ≠ periodo) :
    seIntegraEnElPeriodoEnQueSeRealizaLaOperacion periodo posterior = false := by
  unfold seIntegraEnElPeriodoEnQueSeRealizaLaOperacion
  exact beq_eq_false_iff_ne.mpr (Ne.symm h)

/-- [LIS 17.4.c y 17.6 a 17.10] Supuestos en que la renta se determina en sede del socio o partícipe.
-/
inductive SupuestoDelSocio where
  /-- Ninguno de los supuestos del artículo. -/
  | ninguno
  /-- [LIS 17.6, párrafo 1.º] Reducción del capital con devolución de aportaciones. -/
  | reduccionDeCapitalConDevolucionDeAportaciones
  /-- [LIS 17.6, párrafo 2.º] Distribución de la prima de emisión de acciones o participaciones. -/
  | distribucionDeLaPrimaDeEmision
  /-- [LIS 17.7] Distribución de beneficios. -/
  | distribucionDeBeneficios
  /-- [LIS 17.8] Disolución de entidades y separación de socios. -/
  | disolucionYSeparacionDeSocios
  /-- [LIS 17.9] Fusión, absorción o escisión total o parcial. -/
  | fusionAbsorcionOEscision
  /-- [LIS 17.10] Reducción de capital cuya finalidad sea diferente a la devolución de aportaciones.
  -/
  | reduccionDeCapitalConOtraFinalidad
  /-- [LIS 17.6, párrafo 3.º] Reducción de capital de una sociedad de inversión de capital variable no
  sometida al tipo general de gravamen. -/
  | reduccionDeCapitalDeUnaSociedadDeInversionDeCapitalVariable
  /-- [LIS 17.6, párrafo 4.º] Distribución de la prima de emisión de una sociedad de inversión de
  capital variable. -/
  | distribucionDeLaPrimaDeEmisionDeUnaSociedadDeInversionDeCapitalVariable
  deriving Repr, DecidableEq

/-- [LIS 17.6 a 17.10] Importe que integra en su base imponible el socio o partícipe. En la distribución
de beneficios se integra el valor de mercado de lo recibido; en la reducción con devolución de
aportaciones, en la prima de emisión, en la disolución y separación de socios y en la fusión o
escisión, la diferencia entre el valor de mercado de lo recibido y el valor fiscal de la
participación; en la reducción de capital con otra finalidad, ninguna renta. En las sociedades de
inversión de capital variable, el importe percibido con el límite del aumento del valor liquidativo,
y en la prima, la totalidad de lo percibido. -/
def importeIntegrablePorElSocio (s : SupuestoDelSocio) (aplicaElRegimenDelCapituloVII : Bool)
    (valorDeMercadoDeLoRecibido valorFiscalDeLaParticipacion : Saldo)
    (aumentoDelValorLiquidativoDesdeSuAdquisicion : Saldo) : Saldo :=
  match s with
  | .ninguno => 0
  | .reduccionDeCapitalConDevolucionDeAportaciones =>
      valorDeMercadoDeLoRecibido - valorFiscalDeLaParticipacion
  | .distribucionDeLaPrimaDeEmision => valorDeMercadoDeLoRecibido - valorFiscalDeLaParticipacion
  | .distribucionDeBeneficios => valorDeMercadoDeLoRecibido
  | .disolucionYSeparacionDeSocios => valorDeMercadoDeLoRecibido - valorFiscalDeLaParticipacion
  | .fusionAbsorcionOEscision =>
      if aplicaElRegimenDelCapituloVII then 0
      else valorDeMercadoDeLoRecibido - valorFiscalDeLaParticipacion
  | .reduccionDeCapitalConOtraFinalidad => 0
  | .reduccionDeCapitalDeUnaSociedadDeInversionDeCapitalVariable =>
      if valorDeMercadoDeLoRecibido ≤ aumentoDelValorLiquidativoDesdeSuAdquisicion then
        valorDeMercadoDeLoRecibido
      else aumentoDelValorLiquidativoDesdeSuAdquisicion
  | .distribucionDeLaPrimaDeEmisionDeUnaSociedadDeInversionDeCapitalVariable => valorDeMercadoDeLoRecibido

/-- [LIS 17.6, párrafos 3.º y 4.º] ¿Da derecho a alguna deducción en la cuota íntegra la renta percibida
de una sociedad de inversión de capital variable no sometida al tipo general de gravamen? No: el
precepto la integra «sin derecho a ninguna deducción en la cuota íntegra». -/
def hayDerechoADeduccionEnLaCuotaIntegra
    (esSociedadDeInversionDeCapitalVariableNoSometidaAlTipoGeneral : Bool) : Bool :=
  !esSociedadDeInversionDeCapitalVariableNoSometidaAlTipoGeneral

example :
    importeIntegrablePorElSocio .reduccionDeCapitalConDevolucionDeAportaciones false
        (euros 1000) (euros 400) 0 = euros 600 := by decide
example :
    importeIntegrablePorElSocio .distribucionDeBeneficios false (euros 1000) (euros 400) 0 =
      euros 1000 := by decide
example :
    importeIntegrablePorElSocio .disolucionYSeparacionDeSocios false (euros 1000) (euros 400) 0 =
      euros 600 := by decide
example :
    importeIntegrablePorElSocio .fusionAbsorcionOEscision true (euros 1000) (euros 400) 0 = euros 0 := by decide
example :
    importeIntegrablePorElSocio .fusionAbsorcionOEscision false (euros 1000) (euros 400) 0 = euros 600 := by
  decide
example :
    importeIntegrablePorElSocio .reduccionDeCapitalConOtraFinalidad false (euros 1000) (euros 400) 0 =
      euros 0 := by decide
example :
    importeIntegrablePorElSocio .reduccionDeCapitalDeUnaSociedadDeInversionDeCapitalVariable false
        (euros 1000) (euros 400) (euros 300) = euros 300 := by decide
example :
    importeIntegrablePorElSocio .distribucionDeLaPrimaDeEmisionDeUnaSociedadDeInversionDeCapitalVariable
        false (euros 1000) (euros 400) (euros 300) = euros 1000 := by decide
example : hayDerechoADeduccionEnLaCuotaIntegra true = false := by decide
example : hayDerechoADeduccionEnLaCuotaIntegra false = true := by decide

/-- [LIS 17.10] La reducción de capital cuya finalidad sea diferente a la devolución de aportaciones no
determina para los socios rentas, positivas ni negativas, cualquiera que sea el importe percibido.
-/
theorem laReduccionDeCapitalConOtraFinalidadNoDeterminaRentas (aplicaElRegimenDelCapituloVII : Bool)
    (recibido participacion aumento : Saldo) :
    importeIntegrablePorElSocio .reduccionDeCapitalConOtraFinalidad aplicaElRegimenDelCapituloVII recibido
        participacion aumento = 0 := rfl

/-- [LIS 17.7] En la distribución de beneficios el socio integra el valor de mercado de los elementos
recibidos: no se resta el valor fiscal de la participación. -/
theorem laDistribucionDeBeneficiosNoRestaElValorFiscalDeLaParticipacion
    (aplicaElRegimenDelCapituloVII : Bool) (recibido a b aumento : Saldo) :
    importeIntegrablePorElSocio .distribucionDeBeneficios aplicaElRegimenDelCapituloVII recibido a aumento =
      importeIntegrablePorElSocio .distribucionDeBeneficios aplicaElRegimenDelCapituloVII recibido b aumento :=
  rfl

/-- [LIS 17.9] Bajo el régimen del capítulo VII del título VII el socio no integra renta alguna por la
fusión, absorción o escisión. -/
theorem elRegimenDelCapituloVIIExcluyeLaRentaDelSocioEnLaFusion (recibido participacion aumento : Saldo) :
    importeIntegrablePorElSocio .fusionAbsorcionOEscision true recibido participacion aumento = 0 := rfl

/-- [LIS 17.6, párrafo 3.º] En las sociedades de inversión de capital variable no sometidas al tipo
general, la renta del socio en la reducción de capital no excede del aumento del valor liquidativo
de las acciones desde su adquisición o suscripción. -/
theorem laRentaDeLaSociedadDeInversionNoExcedeElAumentoDelValorLiquidativo (recibido participacion
    aumento : Saldo) :
    importeIntegrablePorElSocio .reduccionDeCapitalDeUnaSociedadDeInversionDeCapitalVariable false recibido
        participacion aumento ≤ aumento := by
  simp only [importeIntegrablePorElSocio]
  split
  · next h => exact h
  · exact Int.le_refl aumento

/-- [LIS 17.6, párrafos 3.º y 4.º] La renta percibida de una sociedad de inversión de capital variable
no sometida al tipo general no da derecho a deducción alguna en la cuota íntegra. -/
theorem laSicavNoDaDerechoADeduccionEnLaCuotaIntegra :
    hayDerechoADeduccionEnLaCuotaIntegra true = false := rfl

/-- [LIS 17.11] Valor de la partida cubierta a efectos de determinar el tratamiento fiscal de la renta
obtenida: las coberturas contables con cambios de valor reconocidos en la cuenta de pérdidas y
ganancias minoran el valor de las partidas cubiertas. -/
def valorDeLaPartidaCubierta (valorDeLaPartida menoracionPorLaCobertura : Centimos) : Centimos :=
  valorDeLaPartida - menoracionPorLaCobertura

example : valorDeLaPartidaCubierta (euros 1000) (euros 250) = euros 750 := by decide

/-- [LIS 17.11] Una cobertura con cambio de valor positivo y no superior al valor de la partida minora
el valor de esta. -/
theorem laCoberturaMinoraElValorDeLaPartidaCubierta (valor cobertura : Centimos) (hvalor : 0 < valor)
    (hcobertura : 0 < cobertura) :
    valorDeLaPartidaCubierta valor cobertura < valor := by
  unfold valorDeLaPartidaCubierta
  exact Nat.sub_lt hvalor hcobertura

/-! ## Art. 18. Operaciones vinculadas -/

/-- [LIS 18.1] ¿Se valora la operación por su valor de mercado? Las efectuadas entre personas o
entidades vinculadas se valoran por su valor de mercado. -/
def seValoraPorSuValorDeMercado (esOperacionEntrePersonasOEntidadesVinculadas : Bool) : Bool :=
  esOperacionEntrePersonasOEntidadesVinculadas

/-- [LIS 18.1] ¿Responde el valor convenido al principio de libre competencia, que es el que define el
valor de mercado? Solo puede faltar en una operación entre vinculadas. -/
def respetaElPrincipioDeLibreCompetencia (esOperacionEntrePersonasOEntidadesVinculadas : Bool)
    (seHabriaAcordadoEntreIndependientesEnLibreCompetencia : Bool) : Bool :=
  !esOperacionEntrePersonasOEntidadesVinculadas || seHabriaAcordadoEntreIndependientesEnLibreCompetencia

example : seValoraPorSuValorDeMercado true = true := by decide
example : seValoraPorSuValorDeMercado false = false := by decide
example : respetaElPrincipioDeLibreCompetencia false false = true := by decide
example : respetaElPrincipioDeLibreCompetencia true false = false := by decide

/-- [LIS 18.1] La operación entre personas o entidades independientes no se rige por el art. 18: no hay
valor de mercado que sustituya al convenido. -/
theorem laOperacionEntreIndependientesNoSeRigePorElValorDeMercado :
    seValoraPorSuValorDeMercado false = false := rfl

/-- [LIS 18.1] En una operación entre vinculadas, el valor convenido solo se respeta si coincide con el
que habrían acordado personas o entidades independientes en libre competencia. -/
theorem entreVinculadasElValorConvenidoPuedeNoRespetarLaLibreCompetencia :
    respetaElPrincipioDeLibreCompetencia true false = false := rfl

/-- [LIS 18.2, párrafo 2.º] Participación mínima —igual o superior al 25 por ciento— exigida cuando la
vinculación se define en función de la relación de los socios o partícipes con la entidad. -/
def participacionMinimaDeVinculacion : PuntosBasicos := 2500

/-- [LIS 18.2] Vínculo que liga a la entidad con la otra persona o entidad. -/
inductive Vinculo where
  /-- Ningún vínculo de los del apartado 2. -/
  | ninguno
  /-- [LIS 18.2.a] Una entidad y sus socios o partícipes. -/
  | socioOParticipe
  /-- [LIS 18.2.b] Una entidad y sus consejeros o administradores. -/
  | consejeroOAdministrador
  /-- [LIS 18.2.c] Una entidad y los cónyuges o personas unidas por relaciones de parentesco, en línea
  directa o colateral, por consanguinidad o afinidad hasta el tercer grado, de los socios,
  partícipes, consejeros o administradores. -/
  | conyugeOPariente
  /-- [LIS 18.2.d) y e)] Dos entidades que pertenecen a un grupo, y una entidad y los consejeros o
  administradores de otra entidad del mismo grupo. -/
  | grupo
  /-- [LIS 18.2.f)] Una entidad y otra participada por la primera indirectamente en, al menos, el 25 por
  ciento del capital social o de los fondos propios. -/
  | participacionIndirecta
  /-- [LIS 18.2.g)] Dos entidades en las que los mismos socios, partícipes o sus cónyuges o parientes
  hasta el tercer grado participan, directa o indirectamente, en al menos el 25 por ciento del
  capital social o de los fondos propios. -/
  | sociosComunes
  /-- [LIS 18.2.h)] Una entidad residente en territorio español y sus establecimientos permanentes en el
  extranjero. -/
  | establecimientoPermanenteEnElExtranjero
  deriving Repr, DecidableEq

/-- [LIS 18.2.c] Persona de la que es cónyuge o pariente: la letra c) alcanza tanto a los parientes de
los socios o partícipes como a los de los consejeros o administradores. -/
inductive OrigenDelParentesco where
  /-- [LIS 18.2.c] Pariente de un socio o partícipe. -/
  | deUnSocioOParticipe
  /-- [LIS 18.2.c] Pariente de un consejero o administrador. -/
  | deUnConsejeroOAdministrador
  deriving Repr, DecidableEq

/-- [LIS 18.2] Datos de la relación entre la entidad y la otra persona o entidad. -/
structure Relacion where
  /-- [LIS 18.2] Vínculo alegado. -/
  vinculo : Vinculo := .ninguno
  /-- [LIS 18.2, párrafo 2.º] Participación en el capital social o en los fondos propios, en puntos
  básicos. -/
  participacionEnElCapitalOEnLosFondosPropios : PuntosBasicos := 0
  /-- [LIS 18.2.c] Grado de parentesco en línea directa o colateral, por consanguinidad o afinidad.
  -/
  gradoDeParentesco : Nat := 1
  /-- [LIS 18.2.c] Persona de la que se es cónyuge o pariente. -/
  origenDelParentesco : OrigenDelParentesco := .deUnSocioOParticipe
  /-- [LIS 18.2.b] La operación retribuye el ejercicio de las funciones de consejero o administrador.
  -/
  retribucionPorElEjercicioDeSusFunciones : Bool := false
  /-- [LIS 18.2, párrafo 3.º] Las dos entidades pertenecen a un grupo según los criterios del art. 42
  del Código de Comercio. -/
  existeGrupoSegunElCodigoDeComercio : Bool := true
  /-- [LIS 18.2, párrafo 2.º] El administrador es de hecho y no de derecho: la mención a los
  administradores incluye a los de derecho y a los de hecho. -/
  esAdministradorDeHecho : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 18.2] ¿Están vinculadas las personas o entidades? La letra b) excluye la retribución por el
ejercicio de las funciones de consejero o administrador; la letra c) exige parentesco hasta el
tercer grado; las letras a) y c) —cuando el pariente lo es de un socio— y las letras f) y g) exigen
la participación igual o superior al 25 por ciento; la letra d) y e) exigen grupo según el art. 42
del Código de Comercio; y la letra h) no exige requisito alguno. -/
def hayVinculacion (r : Relacion) (c : Criterios := {}) : Bool :=
  match r.vinculo with
  | .ninguno => false
  | .socioOParticipe => participacionMinimaDeVinculacion ≤ r.participacionEnElCapitalOEnLosFondosPropios
  | .consejeroOAdministrador => !r.retribucionPorElEjercicioDeSusFunciones
  | .conyugeOPariente =>
      r.gradoDeParentesco ≤ 3 &&
        (match r.origenDelParentesco with
         | .deUnSocioOParticipe =>
             participacionMinimaDeVinculacion ≤ r.participacionEnElCapitalOEnLosFondosPropios
         | .deUnConsejeroOAdministrador => !c.elParentescoDeUnConsejeroExigeEl25PorCiento ||
             participacionMinimaDeVinculacion ≤ r.participacionEnElCapitalOEnLosFondosPropios)
  | .grupo => r.existeGrupoSegunElCodigoDeComercio
  | .participacionIndirecta =>
      participacionMinimaDeVinculacion ≤ r.participacionEnElCapitalOEnLosFondosPropios
  | .sociosComunes =>
      participacionMinimaDeVinculacion ≤ r.participacionEnElCapitalOEnLosFondosPropios
  | .establecimientoPermanenteEnElExtranjero => true

example : hayVinculacion {} = false := by decide
example : hayVinculacion { vinculo := .socioOParticipe } = false := by decide
example :
    hayVinculacion { vinculo := .socioOParticipe, participacionEnElCapitalOEnLosFondosPropios := 2400 } =
      false := by decide
example :
    hayVinculacion { vinculo := .socioOParticipe, participacionEnElCapitalOEnLosFondosPropios := 2500 } =
      true := by decide
example : hayVinculacion { vinculo := .consejeroOAdministrador } = true := by decide
example :
    hayVinculacion { vinculo := .consejeroOAdministrador, retribucionPorElEjercicioDeSusFunciones := true } =
      false := by decide
example :
    hayVinculacion
      { vinculo := .conyugeOPariente, gradoDeParentesco := 3,
        origenDelParentesco := .deUnSocioOParticipe,
        participacionEnElCapitalOEnLosFondosPropios := 2500 } = true := by decide
example :
    hayVinculacion
      { vinculo := .conyugeOPariente, gradoDeParentesco := 4,
        origenDelParentesco := .deUnSocioOParticipe,
        participacionEnElCapitalOEnLosFondosPropios := 2500 } = false := by decide
example : hayVinculacion { vinculo := .grupo, existeGrupoSegunElCodigoDeComercio := false } = false := by decide
example :
    hayVinculacion
      { vinculo := .participacionIndirecta,
        participacionEnElCapitalOEnLosFondosPropios := 2500 } = true := by decide
example : hayVinculacion { vinculo := .establecimientoPermanenteEnElExtranjero } = true := by decide
example :
    hayVinculacion
      { vinculo := .conyugeOPariente, gradoDeParentesco := 2,
        origenDelParentesco := .deUnConsejeroOAdministrador }
      { elParentescoDeUnConsejeroExigeEl25PorCiento := true } = false := by decide

/-- [LIS 18.2, párrafo 2.º] Un socio o partícipe con menos del 25 por ciento del capital o de los fondos
propios no está vinculado con la entidad. -/
theorem elSocioConMenosDel25PorCientoNoEstaVinculado (c : Criterios) (p : PuntosBasicos) (h : p < 2500) :
    hayVinculacion { vinculo := .socioOParticipe, participacionEnElCapitalOEnLosFondosPropios := p } c =
      false := by
  have hp : ¬ (participacionMinimaDeVinculacion ≤ p) := by
    unfold participacionMinimaDeVinculacion
    exact Nat.not_le.mpr h
  simp [hayVinculacion, hp]

/-- [LIS 18.2.a) y párrafo 2.º] El 25 por ciento exacto basta: la participación ha de ser «igual o
superior» a ese porcentaje. -/
theorem elSocioConEl25PorCientoEstaVinculado (c : Criterios) :
    hayVinculacion { vinculo := .socioOParticipe, participacionEnElCapitalOEnLosFondosPropios := 2500 } c =
      true := by
  simp [hayVinculacion, participacionMinimaDeVinculacion]

/-- [LIS 18.2.b) y 18.2, párrafo 2.º] La retribución por el ejercicio de las funciones de consejero o
administrador no es operación vinculada, aunque su perceptor sea consejero: la letra b) la exceptúa.
-/
theorem laRetribucionPorElEjercicioDeLasFuncionesNoEstaVinculada (c : Criterios) :
    hayVinculacion { vinculo := .consejeroOAdministrador, retribucionPorElEjercicioDeSusFunciones := true } c =
      false := by
  simp [hayVinculacion]

/-- [LIS 18.2.c) y párrafo 2.º] El parentesco alcanza hasta el tercer grado: el cuarto grado no vincula,
cualquiera que sea el origen del parentesco. -/
theorem elParienteDeCuartoGradoNoEstaVinculado (c : Criterios) (o : OrigenDelParentesco) :
    hayVinculacion { vinculo := .conyugeOPariente, gradoDeParentesco := 4, origenDelParentesco := o } c =
      false := by
  cases o <;> simp [hayVinculacion, participacionMinimaDeVinculacion]

/-- [LIS 18.2.c)] El pariente de tercer grado de un socio con el 25 por ciento sí está vinculado: el
límite del precepto es «hasta el tercer grado». -/
theorem elParienteDeTercerGradoDeUnSocioConEl25PorCientoEstaVinculado (c : Criterios) :
    hayVinculacion
      { vinculo := .conyugeOPariente, gradoDeParentesco := 3,
        origenDelParentesco := .deUnSocioOParticipe,
        participacionEnElCapitalOEnLosFondosPropios := 2500 } c = true := by
  simp [hayVinculacion, participacionMinimaDeVinculacion]

/-- [LIS 18.2, párrafo 3.º] Sin grupo según los criterios del art. 42 del Código de Comercio no hay
vinculación entre las dos entidades. -/
theorem sinGrupoDelCodigoDeComercioNoHayVinculacion (c : Criterios) :
    hayVinculacion { vinculo := .grupo, existeGrupoSegunElCodigoDeComercio := false } c = false := by
  simp [hayVinculacion]

/-- [LIS 18.2, párrafo 2.º] La mención a los administradores incluye a los de derecho y a los de hecho:
ser administrador de hecho no altera la vinculación. -/
theorem elAdministradorDeHechoEstaVinculadoIgualQueElDeDerecho (c : Criterios) (deHecho : Bool) :
    hayVinculacion { vinculo := .consejeroOAdministrador, esAdministradorDeHecho := deHecho } c = true := rfl

/-- [LIS 18.2.c)] Con la lectura por defecto, el pariente de segundo grado de un consejero está
vinculado aunque no ostente participación alguna: la letra c) no le exige porcentaje. -/
theorem porDefectoElParienteDelConsejeroEstaVinculado :
    hayVinculacion
        { vinculo := .conyugeOPariente, gradoDeParentesco := 2,
          origenDelParentesco := .deUnConsejeroOAdministrador } = true := by
  simp [hayVinculacion]

/-- [LIS 18.2.c)] Si el criterio adoptado exige el 25 por ciento también al pariente del consejero, ese
mismo pariente de segundo grado sin participación no queda vinculado: la bifurcación cambia el
resultado. -/
theorem conElCriterioDel25PorCientoElParienteDelConsejeroNoEstaVinculado :
    hayVinculacion
        { vinculo := .conyugeOPariente, gradoDeParentesco := 2,
          origenDelParentesco := .deUnConsejeroOAdministrador }
        { elParentescoDeUnConsejeroExigeEl25PorCiento := true } = false := by
  simp [hayVinculacion, participacionMinimaDeVinculacion]

/-- [LIS 18.3] Importe neto de la cifra de negocios por debajo del cual la documentación específica
tiene contenido simplificado: 45 millones de euros, en los términos del art. 101. -/
def cifraDeNegociosMaximaParaLaDocumentacionSimplificada : Centimos := euros 45000000

/-- [LIS 18.3.d)] Importe máximo del conjunto de operaciones con la misma persona o entidad vinculada
que no obliga a documentar: 250.000 euros, de acuerdo con el valor de mercado. -/
def importeMaximoQueNoExigeDocumentacion : Centimos := euros 250000

/-- [LIS 18.3, párrafos 3.º y 4.º, números 1.º a 5.º] Operaciones a las que en ningún caso se aplica el
contenido simplificado de la documentación. -/
inductive OperacionSinDocumentacionSimplificada where
  /-- Ninguna de las cinco. -/
  | ninguna
  /-- [LIS 18.3, número 1.º] Las realizadas por contribuyentes del Impuesto sobre la Renta de las
  Personas Físicas en estimación objetiva con entidades en las que ellos o sus cónyuges,
  ascendientes o descendientes tengan un porcentaje igual o superior al 25 por ciento del capital
  social o de los fondos propios. -/
  | deContribuyentesDelIRPFEnEstimacionObjetiva
  /-- [LIS 18.3, número 2.º] Las operaciones de transmisión de negocios. -/
  | transmisionDeNegocios
  /-- [LIS 18.3, número 3.º] Las operaciones de transmisión de valores o participaciones representativos
  de la participación en los fondos propios de entidades no admitidas a negociación en un mercado
  regulado, o admitidas en mercados regulados situados en paraísos fiscales. -/
  | transmisionDeValoresNoAdmitidosANegociacion
  /-- [LIS 18.3, número 4.º] Las operaciones sobre inmuebles. -/
  | sobreInmuebles
  /-- [LIS 18.3, número 5.º] Las operaciones sobre activos intangibles. -/
  | sobreActivosIntangibles
  deriving Repr, DecidableEq

/-- [LIS 18.3.a) a d)] Supuestos en que la documentación específica no es exigible. -/
inductive ExencionDeLaDocumentacion where
  /-- Ninguno de los cuatro. -/
  | ninguna
  /-- [LIS 18.3.a)] Operaciones realizadas entre entidades del mismo grupo de consolidación fiscal.
  -/
  | entidadesDelMismoGrupoDeConsolidacionFiscal
  /-- [LIS 18.3.b)] Operaciones realizadas con sus miembros o con otras entidades del mismo grupo de
  consolidación fiscal por las agrupaciones de interés económico y las uniones temporales de
  empresas. -/
  | agrupacionDeInteresEconomicoOUnionTemporalDeEmpresas
  /-- [LIS 18.3.c)] Operaciones realizadas en el ámbito de ofertas públicas de venta o de adquisición de
  valores. -/
  | ofertaPublicaDeVentaODeAdquisicionDeValores
  /-- [LIS 18.3.d)] Operaciones realizadas con la misma persona o entidad vinculada cuyo conjunto de
  contraprestaciones no supera 250.000 euros. -/
  | conjuntoDeOperacionesQueNoSuperaElUmbral
  deriving Repr, DecidableEq

/-- Datos del deber de documentación del art. 18.3. -/
structure DatosDeLaDocumentacion where
  /-- [LIS 18.3.a) a d)] Supuesto de no exigibilidad en que se encuentra la operación. -/
  exencion : ExencionDeLaDocumentacion := .ninguna
  /-- [LIS 18.3.d)] Importe de la contraprestación del conjunto de operaciones con la misma persona o
  entidad vinculada, de acuerdo con el valor de mercado. -/
  importeDelConjuntoDeOperaciones : Centimos := 0
  /-- [LIS 18.3.b), último inciso] La unión temporal se acoge al régimen que el precepto menciona, de
  modo que la documentación le es exigible pese a la letra b). -/
  unionTemporalAcogidaAlRegimenMencionadoEnLaLetraB : Bool := false
  /-- [LIS 18.3, párrafo 2.º] Importe neto de la cifra de negocios del período impositivo anterior.
  -/
  cifraDeNegociosDelPeriodoImpositivoAnterior : Centimos := 0
  /-- [LIS 18.3, párrafos 3.º y 4.º] Operación que nunca admite el contenido simplificado. -/
  operacionSinDocumentacionSimplificada : OperacionSinDocumentacionSimplificada := .ninguna
  deriving Repr, DecidableEq

/-- [LIS 18.3] ¿Es exigible la documentación específica? No en los supuestos de las letras a) y c), ni
en el de la letra d) cuando el conjunto de operaciones con la misma vinculada no supera 250.000
euros; la letra b) deja de eximir cuando la unión temporal se acoge al régimen que el precepto
menciona. -/
def seExigeLaDocumentacion (d : DatosDeLaDocumentacion) : Bool :=
  match d.exencion with
  | .ninguna => true
  | .entidadesDelMismoGrupoDeConsolidacionFiscal => false
  | .agrupacionDeInteresEconomicoOUnionTemporalDeEmpresas => d.unionTemporalAcogidaAlRegimenMencionadoEnLaLetraB
  | .ofertaPublicaDeVentaODeAdquisicionDeValores => false
  | .conjuntoDeOperacionesQueNoSuperaElUmbral =>
      importeMaximoQueNoExigeDocumentacion < d.importeDelConjuntoDeOperaciones

/-- [LIS 18.3, párrafo 2.º] ¿Tiene la documentación contenido simplificado? Se exige la documentación,
que la cifra de negocios sea inferior a 45 millones de euros y que la operación no sea de las que
nunca admiten la simplificación. -/
def tieneContenidoSimplificado (d : DatosDeLaDocumentacion) : Bool :=
  seExigeLaDocumentacion d &&
    (d.cifraDeNegociosDelPeriodoImpositivoAnterior < cifraDeNegociosMaximaParaLaDocumentacionSimplificada) &&
      (d.operacionSinDocumentacionSimplificada == .ninguna)

example : seExigeLaDocumentacion {} = true := by decide
example :
    seExigeLaDocumentacion { exencion := .entidadesDelMismoGrupoDeConsolidacionFiscal } = false := by decide
example :
    seExigeLaDocumentacion { exencion := .agrupacionDeInteresEconomicoOUnionTemporalDeEmpresas } = false := by
  decide
example :
    seExigeLaDocumentacion
      { exencion := .agrupacionDeInteresEconomicoOUnionTemporalDeEmpresas,
        unionTemporalAcogidaAlRegimenMencionadoEnLaLetraB := true } = true := by decide
example :
    seExigeLaDocumentacion
      { exencion := .conjuntoDeOperacionesQueNoSuperaElUmbral,
        importeDelConjuntoDeOperaciones := euros 250000 } = false := by decide
example :
    seExigeLaDocumentacion
      { exencion := .conjuntoDeOperacionesQueNoSuperaElUmbral,
        importeDelConjuntoDeOperaciones := euros 250001 } = true := by decide
example : tieneContenidoSimplificado { cifraDeNegociosDelPeriodoImpositivoAnterior := euros 44000000 } = true :=
  by decide
example : tieneContenidoSimplificado { cifraDeNegociosDelPeriodoImpositivoAnterior := euros 45000000 } = false :=
  by decide
example :
    tieneContenidoSimplificado
      { cifraDeNegociosDelPeriodoImpositivoAnterior := euros 1000000,
        operacionSinDocumentacionSimplificada := .sobreInmuebles } = false := by decide

/-- [LIS 18.3.d)] Un conjunto de operaciones con la misma persona o entidad vinculada que no supera
250.000 euros no exige documentación: el precepto dice «no supere», de modo que el importe exacto
queda dentro. -/
theorem elConjuntoQueNoSuperaLos250000EurosNoExigeDocumentacion :
    seExigeLaDocumentacion
      { exencion := .conjuntoDeOperacionesQueNoSuperaElUmbral,
        importeDelConjuntoDeOperaciones := importeMaximoQueNoExigeDocumentacion } = false := by
  simp [seExigeLaDocumentacion, importeMaximoQueNoExigeDocumentacion]

/-- [LIS 18.3, párrafo 2.º] La cifra de negocios ha de ser «inferior» a 45 millones de euros: el importe
exacto ya no da derecho al contenido simplificado. -/
theorem elContenidoSimplificadoExigeCifraInferiorA45Millones (a : Centimos)
    (c : OperacionSinDocumentacionSimplificada) :
    tieneContenidoSimplificado
      { cifraDeNegociosDelPeriodoImpositivoAnterior := a,
        operacionSinDocumentacionSimplificada := c, exencion := .ninguna } =
      (a < cifraDeNegociosMaximaParaLaDocumentacionSimplificada && c == .ninguna) := by
  simp [tieneContenidoSimplificado, seExigeLaDocumentacion]

/-- [LIS 18.3, párrafo 3.º] Una operación sobre inmuebles no admite nunca el contenido simplificado,
aunque la cifra de negocios sea muy reducida. -/
theorem laOperacionSobreInmueblesNoAdmiteDocumentacionSimplificada (a : Centimos) :
    tieneContenidoSimplificado
      { cifraDeNegociosDelPeriodoImpositivoAnterior := a,
        operacionSinDocumentacionSimplificada := .sobreInmuebles } = false := by
  simp [tieneContenidoSimplificado]

/-- [LIS 18.3.b)] La unión temporal acogida al régimen que el precepto menciona debe documentar aunque
la letra b) exima con carácter general a las uniones temporales. -/
theorem laUnionTemporalAcogidaDebeDocumentar (resto : DatosDeLaDocumentacion) :
    seExigeLaDocumentacion { resto with
        exencion := .agrupacionDeInteresEconomicoOUnionTemporalDeEmpresas,
        unionTemporalAcogidaAlRegimenMencionadoEnLaLetraB := true } = true := by
  simp [seExigeLaDocumentacion]

/-- [LIS 18.4] Métodos de determinación del valor de mercado. -/
inductive MetodoDeValoracion where
  /-- [LIS 18.4.a)] Método del precio libre comparable. -/
  | precioLibreComparable
  /-- [LIS 18.4.b)] Método del coste incrementado. -/
  | costeIncrementado
  /-- [LIS 18.4.c)] Método del precio de reventa. -/
  | precioDeReventa
  /-- [LIS 18.4.d)] Método de la distribución del resultado. -/
  | distribucionDelResultado
  /-- [LIS 18.4.e)] Método del margen neto operacional. -/
  | margenNetoOperacional
  /-- [LIS 18.4, párrafo 3.º] Otros métodos y técnicas de valoración generalmente aceptados que respeten
  el principio de libre competencia. -/
  | otroGeneralmenteAceptado
  deriving Repr, DecidableEq

/-- [LIS 18.4] ¿Es aplicable el método? Los cinco del apartado se aplican «cualquiera de los
siguientes»; los otros métodos y técnicas generalmente aceptados, solo cuando no resulte posible
aplicar los anteriores. -/
def esAplicableElMetodo (m : MetodoDeValoracion) (resultaPosibleAplicarLosCinco : Bool) : Bool :=
  match m with
  | .otroGeneralmenteAceptado => !resultaPosibleAplicarLosCinco
  | _ => true

example : esAplicableElMetodo .precioLibreComparable false = true := by decide
example : esAplicableElMetodo .margenNetoOperacional false = true := by decide
example : esAplicableElMetodo .otroGeneralmenteAceptado false = true := by decide
example : esAplicableElMetodo .otroGeneralmenteAceptado true = false := by decide

/-- [LIS 18.4] Mientras resulte posible aplicar alguno de los cinco métodos del apartado, no cabe acudir
a otros métodos y técnicas de valoración. -/
theorem elOtroMetodoSoloCabeCuandoNoSePuedeAplicarNingunoDeLosCinco :
    esAplicableElMetodo .otroGeneralmenteAceptado true = false := rfl

/-- [LIS 18.4] Cualquiera de los cinco métodos del apartado puede elegirse: el precepto los ofrece
alternativamente y la elección atiende a la naturaleza de la operación, a la disponibilidad de
información fiable y al grado de comparabilidad. -/
theorem cualquieraDeLosCincoMetodosEsAplicable (m : MetodoDeValoracion)
    (hm : m = .precioLibreComparable ∨ m = .costeIncrementado ∨ m = .precioDeReventa ∨
      m = .distribucionDelResultado ∨ m = .margenNetoOperacional) :
    esAplicableElMetodo m true = true := by
  rcases hm with h | h | h | h | h <;> simp [esAplicableElMetodo, h]

/-- Datos de una prestación de servicios entre personas o entidades vinculadas. -/
structure DatosDelServicio where
  /-- [LIS 18.5, párrafo 1.º] Los servicios prestados producen o pueden producir una ventaja o utilidad
  a su destinatario. -/
  produceOPuedeProducirVentajaOUtilidadAlDestinatario : Bool := true
  /-- [LIS 18.5, párrafo 2.º] El servicio se presta conjuntamente en favor de varias personas o
  entidades vinculadas. -/
  prestadoConjuntamenteAVariasVinculadas : Bool := false
  /-- [LIS 18.5, párrafo 2.º] Es posible la individualización del servicio recibido o la cuantificación
  de los elementos determinantes de su remuneración. -/
  posibleLaIndividualizacionOCuantificacion : Bool := true
  /-- [LIS 18.5, párrafo 2.º] Las reglas de reparto atienden a los beneficios obtenidos o susceptibles
  de ser obtenidos por las destinatarias. -/
  lasReglasDeRepartoAtiendenALosBeneficiosObtenidos : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 18.5, párrafo 1.º] ¿Es valorable el servicio prestado entre vinculadas? Se requiere que
produzca o pueda producir una ventaja o utilidad a su destinatario. -/
def esValorableElServicio (d : DatosDelServicio) : Bool :=
  d.produceOPuedeProducirVentajaOUtilidadAlDestinatario

/-- [LIS 18.5, párrafo 2.º] ¿Procede distribuir la contraprestación total del servicio conjunto entre
las beneficiarias? Solo cuando no sea posible la individualización del servicio recibido o la
cuantificación de los elementos determinantes de su remuneración y las reglas de reparto atiendan a
los beneficios obtenidos. -/
def procedeDistribuirLaContraprestacionTotal (d : DatosDelServicio) : Bool :=
  d.prestadoConjuntamenteAVariasVinculadas && !d.posibleLaIndividualizacionOCuantificacion &&
    d.lasReglasDeRepartoAtiendenALosBeneficiosObtenidos

example : esValorableElServicio { produceOPuedeProducirVentajaOUtilidadAlDestinatario := false } = false := by
  decide
example : esValorableElServicio {} = true := by decide
example :
    procedeDistribuirLaContraprestacionTotal
      { prestadoConjuntamenteAVariasVinculadas := true, posibleLaIndividualizacionOCuantificacion := false,
        lasReglasDeRepartoAtiendenALosBeneficiosObtenidos := true } = true := by decide
example :
    procedeDistribuirLaContraprestacionTotal
      { prestadoConjuntamenteAVariasVinculadas := true, posibleLaIndividualizacionOCuantificacion := true,
        lasReglasDeRepartoAtiendenALosBeneficiosObtenidos := true } = false := by decide

/-- [LIS 18.5, párrafo 1.º] Sin ventaja o utilidad para el destinatario, el servicio no es valorable por
el apartado 4. -/
theorem sinVentajaOUtilidadElServicioNoEsValorable :
    esValorableElServicio { produceOPuedeProducirVentajaOUtilidadAlDestinatario := false } = false := by
  simp [esValorableElServicio]

/-- [LIS 18.5, párrafo 2.º] Si el servicio puede individualizarse o cuantificarse, no se distribuye la
contraprestación total aunque se preste a varias vinculadas. -/
theorem elServicioIndividualizableNoSeReparteEntreLasBeneficiarias (vinculadas : Bool) :
    procedeDistribuirLaContraprestacionTotal
        { prestadoConjuntamenteAVariasVinculadas := vinculadas, posibleLaIndividualizacionOCuantificacion := true,
          lasReglasDeRepartoAtiendenALosBeneficiosObtenidos := true } = false := by
  simp [procedeDistribuirLaContraprestacionTotal]

/-- [LIS 18.6] Porcentaje de ingresos de la entidad que han de proceder del ejercicio de actividades
profesionales: más del 75 por ciento. -/
def porcentajeDeIngresosProfesionales : Porcentaje := 75

/-- [LIS 18.6.b)] Porcentaje mínimo de las retribuciones de todos los socios-profesionales sobre el
resultado previo a su deducción: el 75 por ciento. -/
def porcentajeMinimoDeRetribucionesSobreElResultadoPrevio : Porcentaje := 75

/-- [LIS 18.6.a)] Los dos umbrales del apartado son del 75 por ciento: el de los ingresos procedentes
del ejercicio de actividades profesionales y el de las retribuciones de todos los
socios-profesionales sobre el resultado previo. -/
theorem losDosUmbralesDelApartado6SonEl75PorCiento :
    porcentajeDeIngresosProfesionales = 75 ∧ porcentajeMinimoDeRetribucionesSobreElResultadoPrevio = 75 :=
  ⟨rfl, rfl⟩

/-- [LIS 18.6.a)] ¿Más del 75 por ciento de los ingresos procede del ejercicio de actividades
profesionales? La comparación se hace sin truncamiento: `parte * 100 > total * 75`. -/
def superaEl75PorCientoDeLosIngresos (parte total : Centimos) : Bool :=
  total * 75 < parte * 100

/-- [LIS 18.6.b)] ¿Alcanza el 75 por ciento del resultado previo? Aquí el precepto exige que no sea
«inferior», de modo que el porcentaje exacto basta. -/
def alcanzaEl75PorCiento (parte total : Centimos) : Bool :=
  total * 75 ≤ parte * 100

example : superaEl75PorCientoDeLosIngresos 750000 1000000 = false := by decide
example : superaEl75PorCientoDeLosIngresos 750100 1000000 = true := by decide
example : alcanzaEl75PorCiento 750000 1000000 = true := by decide
example : alcanzaEl75PorCiento 749999 1000000 = false := by decide

/-- [LIS 18.6.a)] El 75 por ciento exacto de los ingresos no supera el umbral: la letra a) exige «más
del 75 por ciento». -/
theorem el75PorCientoExactoDeIngresosNoSuperaElUmbral :
    superaEl75PorCientoDeLosIngresos 750000 1000000 = false := by
  simp [superaEl75PorCientoDeLosIngresos]

/-- [LIS 18.6.b)] El 75 por ciento exacto del resultado previo sí basta para la letra b), que exige que
la retribución «no sea inferior» a ese porcentaje. -/
theorem el75PorCientoExactoDelResultadoPrevioBasta :
    alcanzaEl75PorCiento 750000 1000000 = true := by
  simp [alcanzaEl75PorCiento]

/-- [LIS 18.6.c).2.º] Datos de cada socio profesional. -/
structure SocioProfesional where
  /-- Retribución que le corresponde por la prestación de sus servicios a la entidad. -/
  retribucion : Centimos := 0
  /-- Salario medio de los asalariados de la entidad que cumplan funciones análogas a las suyas; `none`
  si no hay ninguno. -/
  salarioMedioDeLosAsalariadosConFuncionesAnaIlogas : Option Centimos := none
  /-- Indicador Público de Renta de Efectos Múltiples aplicable. -/
  iprem : Centimos := 0
  /-- [LIS 18.6.c).1.º] La retribución se determina en función de la contribución efectuada a la buena
  marcha de la entidad y constan por escrito los criterios cualitativos o cuantitativos aplicables.
  -/
  criteriosPorEscrito : Bool := true
  deriving Repr, DecidableEq

/-- [LIS 18.6.c).2.º] Retribución mínima de cada socio profesional: 1,5 veces el salario medio de los
asalariados que cumplan funciones análogas y, en su ausencia, 5 veces el Indicador Público de Renta
de Efectos Múltiples. -/
def retribucionMinimaDelSocioProfesional (s : SocioProfesional) : Centimos :=
  match s.salarioMedioDeLosAsalariadosConFuncionesAnaIlogas with
  | some salario => salario * 3 / 2
  | none => s.iprem * 5

/-- [LIS 18.6.c)] ¿Cumple el socio profesional los dos requisitos de la letra c): criterios por escrito
y retribución no inferior a la mínima? -/
def cumpleLaLetraCDelSocioProfesional (s : SocioProfesional) : Bool :=
  s.criteriosPorEscrito && retribucionMinimaDelSocioProfesional s ≤ s.retribucion

example : retribucionMinimaDelSocioProfesional { salarioMedioDeLosAsalariadosConFuncionesAnaIlogas := some (euros 20000) } =
    euros 30000 := by decide
example : retribucionMinimaDelSocioProfesional { iprem := euros 8400 } = euros 42000 := by decide
example :
    cumpleLaLetraCDelSocioProfesional
      { retribucion := euros 30000,
        salarioMedioDeLosAsalariadosConFuncionesAnaIlogas := some (euros 20000) } = true := by decide
example :
    cumpleLaLetraCDelSocioProfesional
      { retribucion := euros 29999,
        salarioMedioDeLosAsalariadosConFuncionesAnaIlogas := some (euros 20000) } = false := by decide
example :
    cumpleLaLetraCDelSocioProfesional
      { retribucion := euros 30000, criteriosPorEscrito := false,
        salarioMedioDeLosAsalariadosConFuncionesAnaIlogas := some (euros 20000) } = false := by decide

/-- [LIS 18.6.c).2.º] En ausencia de asalariados con funciones análogas la retribución mínima es cinco
veces el Indicador Público de Renta de Efectos Múltiples. -/
theorem sinAsalariadosAnaIlogosLaMinimaEsCincoVecesElIprem (i : Centimos) :
    retribucionMinimaDelSocioProfesional { iprem := i } = i * 5 := rfl

/-- [LIS 18.6.c).2.º] El incumplimiento del número 2.º por un socio profesional no impide aplicar el
apartado a los restantes: los que cumplen siguen en la lista y el que incumple sale de ella. -/
def sociosQueCumplenLaLetraC (ss : List SocioProfesional) : List SocioProfesional :=
  ss.filter cumpleLaLetraCDelSocioProfesional

example :
    sociosQueCumplenLaLetraC
        [{ retribucion := euros 30000,
           salarioMedioDeLosAsalariadosConFuncionesAnaIlogas := some (euros 20000) },
         { retribucion := euros 1000,
           salarioMedioDeLosAsalariadosConFuncionesAnaIlogas := some (euros 20000) }] =
      [{ retribucion := euros 30000,
         salarioMedioDeLosAsalariadosConFuncionesAnaIlogas := some (euros 20000) }] := by decide

/-- [LIS 18.6.c).2.º, párrafo 2.º] El socio profesional que cumple la letra c) sigue en la lista de
destinatarios del régimen, aunque otro socio no la cumpla. -/
theorem elSocioQueCumpleSigueEnLaLista (a : SocioProfesional) (resto : List SocioProfesional)
    (ha : cumpleLaLetraCDelSocioProfesional a = true) : a ∈ sociosQueCumplenLaLetraC (a :: resto) := by
  simp [sociosQueCumplenLaLetraC, ha]

/-- [LIS 18.6.c).2.º, párrafo 2.º] El incumplimiento del número 2.º por un socio profesional lo excluye
a él, y solo a él. -/
theorem elSocioQueIncumpleSaleDeLaLista (a : SocioProfesional) (resto : List SocioProfesional)
    (ha : cumpleLaLetraCDelSocioProfesional a = false) : a ∉ sociosQueCumplenLaLetraC (a :: resto) := by
  simp [sociosQueCumplenLaLetraC, ha]

/-- Datos de la entidad que presta servicios a través de sus socios profesionales. -/
structure DatosDelSocioProfesional where
  /-- [LIS 18.6.a)] Ingresos procedentes del ejercicio de actividades profesionales. -/
  ingresosDeActividadesProfesionales : Centimos := 0
  /-- [LIS 18.6.a)] Ingresos totales de la entidad. -/
  ingresosTotales : Centimos := 0
  /-- [LIS 18.6.a)] La entidad cuenta con los medios materiales y humanos adecuados para el desarrollo
  de la actividad. -/
  cuentaConMediosMaterialesYHumanos : Bool := true
  /-- [LIS 18.6.b)] Retribuciones correspondientes a la totalidad de los socios-profesionales. -/
  retribucionesDeTodosLosSociosProfesionales : Centimos := 0
  /-- [LIS 18.6.b)] Resultado previo a la deducción de esas retribuciones. -/
  resultadoPrevioALasRetribuciones : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIS 18.6.a) y b)] ¿Puede el contribuyente considerar que el valor convenido coincide con el de
mercado en la prestación de servicios de un socio profesional a una entidad vinculada? Se exigen
conjuntamente más del 75 por ciento de ingresos profesionales, los medios materiales y humanos
adecuados y que las retribuciones de todos los socios-profesionales no sean inferiores al 75 por
ciento del resultado previo. La letra c) se comprueba socio a socio con
`cumpleLaLetraCDelSocioProfesional`. -/
def seConsideraValorDeMercadoElValorConvenido (d : DatosDelSocioProfesional) : Bool :=
  superaEl75PorCientoDeLosIngresos d.ingresosDeActividadesProfesionales d.ingresosTotales &&
    d.cuentaConMediosMaterialesYHumanos &&
      alcanzaEl75PorCiento d.retribucionesDeTodosLosSociosProfesionales d.resultadoPrevioALasRetribuciones

example :
    seConsideraValorDeMercadoElValorConvenido
      { ingresosTotales := 1000000, ingresosDeActividadesProfesionales := 800000,
        retribucionesDeTodosLosSociosProfesionales := 800000, resultadoPrevioALasRetribuciones := 1000000 } =
      true := by decide
example :
    seConsideraValorDeMercadoElValorConvenido
      { ingresosTotales := 1000000, ingresosDeActividadesProfesionales := 750000,
        retribucionesDeTodosLosSociosProfesionales := 800000, resultadoPrevioALasRetribuciones := 1000000 } =
      false := by decide
example :
    seConsideraValorDeMercadoElValorConvenido
      { ingresosTotales := 1000000, ingresosDeActividadesProfesionales := 800000,
        cuentaConMediosMaterialesYHumanos := false,
        retribucionesDeTodosLosSociosProfesionales := 800000, resultadoPrevioALasRetribuciones := 1000000 } =
      false := by decide
example :
    seConsideraValorDeMercadoElValorConvenido
      { ingresosTotales := 1000000, ingresosDeActividadesProfesionales := 800000,
        retribucionesDeTodosLosSociosProfesionales := 700000, resultadoPrevioALasRetribuciones := 1000000 } =
      false := by decide

/-- [LIS 18.6.a)] Sin los medios materiales y humanos adecuados no se puede considerar que el valor
convenido coincida con el de mercado, aunque los ingresos profesionales superen el 75 por ciento y
las retribuciones alcancen el porcentaje del resultado previo. -/
theorem sinMediosMaterialesYHumanosNoSeAplicaElApartado6 (a t r p : Centimos) :
    seConsideraValorDeMercadoElValorConvenido
        { ingresosDeActividadesProfesionales := a, ingresosTotales := t,
          cuentaConMediosMaterialesYHumanos := false, retribucionesDeTodosLosSociosProfesionales := r,
          resultadoPrevioALasRetribuciones := p } = false := by
  simp [seConsideraValorDeMercadoElValorConvenido]

/-- Datos de un acuerdo de reparto de costes de bienes o servicios entre personas o entidades
vinculadas. -/
structure AcuerdoDeRepartoDeCostes where
  /-- [LIS 18.7.a)] Los participantes acceden a la propiedad u otro derecho de similares consecuencias
  económicas sobre los activos o derechos objeto del acuerdo. -/
  accesoALaPropiedadOSimilaresConsecuenciasEconomicas : Bool := true
  /-- [LIS 18.7.b)] La aportación de cada participante tiene en cuenta la previsión de utilidades o
  ventajas que espera obtener del acuerdo. -/
  aportacionSegunLaPrevisionDeUtilidades : Bool := true
  /-- [LIS 18.7.c)] El acuerdo contempla la variación de sus circunstancias o participantes, con los
  pagos compensatorios y ajustes necesarios. -/
  contemplaLaVariacionDeCircunstanciasConPagosCompensatorios : Bool := true
  deriving Repr, DecidableEq

/-- [LIS 18.7] ¿Cumple el acuerdo de reparto de costes los tres requisitos del apartado? -/
def cumpleElAcuerdoDeRepartoDeCostes (a : AcuerdoDeRepartoDeCostes) : Bool :=
  a.accesoALaPropiedadOSimilaresConsecuenciasEconomicas && a.aportacionSegunLaPrevisionDeUtilidades &&
    a.contemplaLaVariacionDeCircunstanciasConPagosCompensatorios

example : cumpleElAcuerdoDeRepartoDeCostes {} = true := by decide
example : cumpleElAcuerdoDeRepartoDeCostes { aportacionSegunLaPrevisionDeUtilidades := false } = false := by decide
example :
    cumpleElAcuerdoDeRepartoDeCostes { contemplaLaVariacionDeCircunstanciasConPagosCompensatorios := false } =
      false := by decide

/-- [LIS 18.7] Los tres requisitos del acuerdo de reparto de costes se exigen conjuntamente: basta que
falte uno para que el acuerdo no los cumpla. -/
theorem sinPrevisionDeUtilidadesElAcuerdoNoCumple (a c : Bool) :
    cumpleElAcuerdoDeRepartoDeCostes
        { accesoALaPropiedadOSimilaresConsecuenciasEconomicas := a, aportacionSegunLaPrevisionDeUtilidades := false,
          contemplaLaVariacionDeCircunstanciasConPagosCompensatorios := c } = false := by
  simp [cumpleElAcuerdoDeRepartoDeCostes]

/-- [LIS 18.8] ¿Se incluyen en la base imponible las rentas estimadas por operaciones internas
realizadas con el establecimiento permanente? Solo cuando así esté establecido en el convenio para
evitar la doble imposición que resulte de aplicación. -/
def seIncluyenLasRentasInternasDelEstablecimientoPermanente (elConvenioLoEstablece : Bool) : Bool :=
  elConvenioLoEstablece

example : seIncluyenLasRentasInternasDelEstablecimientoPermanente true = true := by decide
example : seIncluyenLasRentasInternasDelEstablecimientoPermanente false = false := by decide

/-- [LIS 18.8] Sin convenio que lo establezca, las operaciones internas con el establecimiento
permanente no generan renta imputable. -/
theorem sinConvenioNoSeIncluyenLasRentasInternas :
    seIncluyenLasRentasInternasDelEstablecimientoPermanente false = false := rfl

/-- [LIS 18.9] Número máximo de períodos impositivos siguientes al de la fecha de aprobación durante los
que el acuerdo de valoración tiene validez. -/
def periodosImpositivosMaximosDelAcuerdoDeValoracion : Nat := 4

/-- [LIS 18.9] Datos del acuerdo previo de valoración. -/
structure AcuerdoDeValoracion where
  /-- Períodos impositivos concretados en el propio acuerdo. -/
  periodosImpositivosConcretadosEnElAcuerdo : Nat := 0
  /-- El acuerdo extiende sus efectos a operaciones de períodos impositivos anteriores. -/
  alcanzaAPeriodosImpositivosAnteriores : Bool := false
  /-- No ha prescrito el derecho de la Administración a determinar la deuda tributaria mediante la
  oportuna liquidación. -/
  derechoADeterminarLaDeudaNoPrescrito : Bool := true
  /-- No hay liquidación firme que recaiga sobre las operaciones objeto de la solicitud. -/
  liquidacionFirmeSobreLasOperacionesObjetoDeSolicitud : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 18.9] Períodos impositivos de validez del acuerdo: los concretados en él, sin exceder de los
cuatro siguientes al de la fecha en que se apruebe. -/
def periodosImpositivosDeValidez (a : AcuerdoDeValoracion) : Nat :=
  if a.periodosImpositivosConcretadosEnElAcuerdo ≤ periodosImpositivosMaximosDelAcuerdoDeValoracion then
    a.periodosImpositivosConcretadosEnElAcuerdo
  else periodosImpositivosMaximosDelAcuerdoDeValoracion

/-- [LIS 18.9] ¿Alcanzan los efectos del acuerdo a operaciones de períodos impositivos anteriores? Solo
si el acuerdo lo determina, no ha prescrito el derecho a liquidar y no hay liquidación firme sobre
esas operaciones. -/
def alcanzaAPeriodosAnteriores (a : AcuerdoDeValoracion) : Bool :=
  a.alcanzaAPeriodosImpositivosAnteriores && a.derechoADeterminarLaDeudaNoPrescrito &&
    !a.liquidacionFirmeSobreLasOperacionesObjetoDeSolicitud

example : periodosImpositivosDeValidez { periodosImpositivosConcretadosEnElAcuerdo := 3 } = 3 := by decide
example : periodosImpositivosDeValidez { periodosImpositivosConcretadosEnElAcuerdo := 9 } = 4 := by decide
example : alcanzaAPeriodosAnteriores { alcanzaAPeriodosImpositivosAnteriores := true } = true := by decide
example :
    alcanzaAPeriodosAnteriores
      { alcanzaAPeriodosImpositivosAnteriores := true, liquidacionFirmeSobreLasOperacionesObjetoDeSolicitud := true } =
      false := by decide

/-- [LIS 18.9] El acuerdo de valoración no puede exceder de los cuatro períodos impositivos siguientes
al de la fecha en que se apruebe, sea cual sea la cifra que concrete. -/
theorem elAcuerdoNoExcedeDeCuatroPeriodosImpositivos (a : AcuerdoDeValoracion) :
    periodosImpositivosDeValidez a ≤ 4 := by
  unfold periodosImpositivosDeValidez
  split
  · next h => exact h
  · exact Nat.le_refl 4

/-- [LIS 18.9] Con liquidación firme sobre las operaciones objeto de la solicitud, los efectos del
acuerdo no alcanzan a los períodos anteriores aunque el acuerdo lo prevea y el derecho no haya
prescrito. -/
theorem conLiquidacionFirmeElAcuerdoNoAlcanzaPeriodosAnteriores (a : AcuerdoDeValoracion)
    (h : a.liquidacionFirmeSobreLasOperacionesObjetoDeSolicitud = true) :
    alcanzaAPeriodosAnteriores a = false := by
  simp [alcanzaAPeriodosAnteriores, h]

/-- [LIS 18.10] Límite de la corrección: no puede determinar una renta superior a la efectivamente
derivada de la operación para el conjunto de las personas o entidades que la hubieran realizado. -/
def correccionLimitadaALaRentaEfectivamenteDerivada (correccion rentaEfectivaDelConjunto : Saldo) : Saldo :=
  if correccion ≤ rentaEfectivaDelConjunto then correccion else rentaEfectivaDelConjunto

example : correccionLimitadaALaRentaEfectivamenteDerivada (euros 1000) (euros 600) = euros 600 := by decide
example : correccionLimitadaALaRentaEfectivamenteDerivada (euros 400) (euros 600) = euros 400 := by decide

/-- [LIS 18.10] La corrección no puede exceder de la renta efectivamente derivada de la operación para
el conjunto de las personas o entidades que la realizaron. -/
theorem laCorreccionNoExcedeLaRentaDelConjunto (c r : Saldo) :
    correccionLimitadaALaRentaEfectivamenteDerivada c r ≤ r := by
  unfold correccionLimitadaALaRentaEfectivamenteDerivada
  split
  · next h => exact h
  · exact Int.le_refl r

/-- [LIS 18.11] Sentido de la diferencia entre el valor convenido y el valor de mercado. -/
inductive SentidoDeLaDiferencia where
  /-- [LIS 18.11.a)] La diferencia es a favor del socio o partícipe. -/
  | aFavorDelSocio
  /-- [LIS 18.11.b)] La diferencia es a favor de la entidad. -/
  | aFavorDeLaEntidad
  deriving Repr, DecidableEq

/-- [LIS 18.11] Datos del ajuste secundario en los supuestos en que la vinculación se define en función
de la relación socios o partícipes-entidad. -/
structure AjusteSecundario where
  /-- Diferencia entre el valor convenido y el valor de mercado. -/
  diferencia : Centimos := 0
  /-- Porcentaje de participación del socio en la entidad, en puntos básicos. -/
  participacionEnLaEntidad : PuntosBasicos := 0
  /-- [LIS 18.11.a) y b)] Sentido de la diferencia. -/
  sentido : SentidoDeLaDiferencia := .aFavorDelSocio
  /-- [LIS 18.11, último párrafo] Se procede a la restitución patrimonial entre las personas o entidades
  vinculadas en los términos que reglamentariamente se establezcan. -/
  hayRestitucionPatrimonial : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 18.11] Parte de la diferencia que se corresponde con el porcentaje de participación en la
entidad. -/
def parteProporcionalALaParticipacion (a : AjusteSecundario) : Centimos :=
  aplicarPuntosBasicos a.diferencia a.participacionEnLaEntidad

/-- [LIS 18.11] Parte de la diferencia que no se corresponde con aquel porcentaje. -/
def parteQueNoSeCorrespondeConLaParticipacion (a : AjusteSecundario) : Centimos :=
  a.diferencia - parteProporcionalALaParticipacion a

/-- [LIS 18.11, último párrafo] ¿Procede el ajuste secundario? No cuando se ha procedido a la
restitución patrimonial, que no determina la existencia de renta en las partes afectadas. -/
def procedeElAjusteSecundario (a : AjusteSecundario) : Bool :=
  !a.hayRestitucionPatrimonial

example : parteProporcionalALaParticipacion { diferencia := euros 1000, participacionEnLaEntidad := 2500 } =
    euros 250 := by decide
example :
    parteQueNoSeCorrespondeConLaParticipacion { diferencia := euros 1000, participacionEnLaEntidad := 2500 } =
      euros 750 := by decide
example : procedeElAjusteSecundario {} = true := by decide
example : procedeElAjusteSecundario { hayRestitucionPatrimonial := true } = false := by decide

/-- [LIS 18.11] Las dos partes de la diferencia suman la diferencia íntegra: la que se corresponde con
el porcentaje de participación y la que no. -/
theorem lasDosPartesSumanLaDiferencia (a : AjusteSecundario) (h : a.participacionEnLaEntidad ≤ 10000) :
    parteProporcionalALaParticipacion a + parteQueNoSeCorrespondeConLaParticipacion a = a.diferencia := by
  have hle : parteProporcionalALaParticipacion a ≤ a.diferencia :=
    aplicarPuntosBasicos_le_importe a.diferencia a.participacionEnLaEntidad h
  unfold parteQueNoSeCorrespondeConLaParticipacion
  exact Nat.add_sub_of_le hle

/-- [LIS 18.11, último párrafo] La restitución patrimonial excluye el ajuste secundario: no hay renta
que reclasificar. -/
theorem laRestitucionPatrimonialExcluyeElAjusteSecundario (a : AjusteSecundario)
    (h : a.hayRestitucionPatrimonial = true) : procedeElAjusteSecundario a = false := by
  simp [procedeElAjusteSecundario, h]

/-- [LIS 18.12] Datos de la comprobación de las operaciones vinculadas. -/
structure ComprobacionDeOperacionesVinculadas where
  /-- [LIS 18.12, número 2.º] El obligado tributario interpuso recurso o reclamación contra la
  liquidación provisional. -/
  elObligadoInterpusoRecursoOReclamacion : Bool := false
  /-- [LIS 18.12, número 2.º] Han transcurrido los plazos oportunos sin que el obligado haya interpuesto
  recurso o reclamación. -/
  transcurridosLosPlazosSinRecursoOReclamacion : Bool := false
  /-- [LIS 18.12, número 3.º] La liquidación practicada ha adquirido firmeza. -/
  laLiquidacionHaAdquiridoFirmeza : Bool := false
  /-- [LIS 18.12, número 6.º] En el seno de la comprobación se efectúa la comprobación del valor de la
  operación. -/
  seCompruebaElValorDeLaOperacion : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 18.12, número 2.º] ¿Se notifica la circunstancia a las demás personas o entidades vinculadas
para que puedan personarse o, en su caso, optar conjuntamente por recurrir? Se notifica tanto si el
obligado recurrió como si transcurrieron los plazos sin recurso. -/
def seNotificaALasDemasPersonasOEntidadesVinculadas (c : ComprobacionDeOperacionesVinculadas) : Bool :=
  c.elObligadoInterpusoRecursoOReclamacion || c.transcurridosLosPlazosSinRecursoOReclamacion

/-- [LIS 18.12, número 2.º] La interposición de recurso o reclamación interrumpe el plazo de
prescripción del derecho de la Administración a efectuar las liquidaciones. -/
def seInterrumpeLaPrescripcion (c : ComprobacionDeOperacionesVinculadas) : Bool :=
  c.elObligadoInterpusoRecursoOReclamacion

/-- [LIS 18.12, número 3.º] ¿La firmeza de la liquidación determina su eficacia frente a las demás
personas o entidades vinculadas? -/
def laFirmezaAlcanzaALasDemasVinculadas (c : ComprobacionDeOperacionesVinculadas) : Bool :=
  c.laLiquidacionHaAdquiridoFirmeza

/-- [LIS 18.12, número 6.º] ¿Se aplican el apartado 2 del art. 57 y el art. 135 de la Ley 58/2003? No
cuando en el seno de la comprobación se efectúa la comprobación del valor de la operación. -/
def seAplicanLosArticulos57Punto2Y135DeLaLeyGeneralTributaria
    (seCompruebaElValorEnElSenoDeLaComprobacion : Bool) : Bool :=
  !seCompruebaElValorEnElSenoDeLaComprobacion

example : seNotificaALasDemasPersonasOEntidadesVinculadas {} = false := by decide
example :
    seNotificaALasDemasPersonasOEntidadesVinculadas { transcurridosLosPlazosSinRecursoOReclamacion := true } =
      true := by decide
example : seInterrumpeLaPrescripcion { elObligadoInterpusoRecursoOReclamacion := true } = true := by decide
example : laFirmezaAlcanzaALasDemasVinculadas { laLiquidacionHaAdquiridoFirmeza := true } = true := by decide
example : seAplicanLosArticulos57Punto2Y135DeLaLeyGeneralTributaria false = true := by decide
example : seAplicanLosArticulos57Punto2Y135DeLaLeyGeneralTributaria true = false := by decide

/-- [LIS 18.12, número 2.º] Sin recurso del obligado ni transcurso de los plazos no hay nada que
notificar a las demás personas o entidades vinculadas. -/
theorem sinRecursoNiTranscursoDePlazosNoHayNotificacion :
    seNotificaALasDemasPersonasOEntidadesVinculadas {} = false := rfl

/-- [LIS 18.12, número 6.º] Comprobado el valor de la operación en el seno de la comprobación de las
operaciones vinculadas, no se aplican el art. 57.2 ni el art. 135 de la Ley General Tributaria. -/
theorem comprobadoElValorNoSeAplicanLosArticulosDeLaLeyGeneralTributaria :
    seAplicanLosArticulos57Punto2Y135DeLaLeyGeneralTributaria true = false := rfl

/-- [LIS 18.13.1.º.a)] Sanción por cada dato omitido o falso: 1.000 euros. -/
def sancionPorDato : Centimos := euros 1000

/-- [LIS 18.13.1.º.a)] Sanción por cada conjunto de datos omitido o falso: 10.000 euros. -/
def sancionPorConjuntoDeDatos : Centimos := euros 10000

/-- [LIS 18.13.1.º.b)] Límite máximo de la sanción: el 10 por ciento del importe conjunto de las
operaciones sujetas realizadas en el período impositivo. -/
def limiteSobreElImporteConjuntoDeOperaciones : PuntosBasicos := 1000

/-- [LIS 18.13.1.º.b)] Límite máximo alternativo de la sanción: el 1 por ciento del importe neto de la
cifra de negocios. -/
def limiteSobreElImporteNetoDeLaCifraDeNegocios : PuntosBasicos := 100

/-- [LIS 18.13.2.º] Multa pecuniaria proporcional del 15 por ciento sobre el importe de las cantidades
que resulten de las correcciones que correspondan a cada operación. -/
def tipoDeLaMultaProporcional : PuntosBasicos := 1500

/-- Datos de la infracción por falta de aportación o aportación incompleta o con datos falsos de la
documentación del art. 18.3. -/
structure DatosDeLaSancionPorDocumentacion where
  /-- Número de datos omitidos o falsos. -/
  datosOmitidosOFalsos : Nat := 0
  /-- Número de conjuntos de datos omitidos o falsos. -/
  conjuntosDeDatosOmitidosOFalsos : Nat := 0
  /-- Importe conjunto de las operaciones sujetas realizadas en el período impositivo. -/
  importeConjuntoDeLasOperaciones : Centimos := 0
  /-- Importe neto de la cifra de negocios. -/
  importeNetoDeLaCifraDeNegocios : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIS 18.13.1.º.a)] Multa pecuniaria fija: 1.000 euros por cada dato y 10.000 euros por conjunto de
datos omitido o falso. -/
def multaFija (d : DatosDeLaSancionPorDocumentacion) : Centimos :=
  d.datosOmitidosOFalsos * sancionPorDato + d.conjuntosDeDatosOmitidosOFalsos * sancionPorConjuntoDeDatos

/-- [LIS 18.13.1.º.b)] Límite máximo de la multa: la menor de las dos cuantías, el 10 por ciento del
importe conjunto de las operaciones o el 1 por ciento del importe neto de la cifra de negocios. -/
def limiteMaximoDeLaMulta (d : DatosDeLaSancionPorDocumentacion) : Centimos :=
  minCentimos
    (aplicarPuntosBasicos d.importeConjuntoDeLasOperaciones limiteSobreElImporteConjuntoDeOperaciones)
    (aplicarPuntosBasicos d.importeNetoDeLaCifraDeNegocios limiteSobreElImporteNetoDeLaCifraDeNegocios)

/-- [LIS 18.13.1.º] Sanción por la falta de aportación o la aportación incompleta o con datos falsos de
la documentación: la multa fija de la letra a) con el límite máximo de la letra b). -/
def sancionPorFaltaDeDocumentacion (d : DatosDeLaSancionPorDocumentacion) : Centimos :=
  minCentimos (multaFija d) (limiteMaximoDeLaMulta d)

/-- [LIS 18.13.2.º] Multa proporcional del 15 por ciento sobre el importe de las cantidades que resulten
de las correcciones. -/
def multaProporcional (importeDeLasCorrecciones : Centimos) : Centimos :=
  aplicarPuntosBasicos importeDeLasCorrecciones tipoDeLaMultaProporcional

/-- [LIS 18.13.1.º y 2.º] ¿Procede la multa fija? Solo cuando la Administración no realice correcciones;
con correcciones procede la multa proporcional del número 2.º. -/
def procedeLaMultaFija (laAdministracionRealizaCorrecciones : Bool) : Bool :=
  !laAdministracionRealizaCorrecciones

example : multaFija { datosOmitidosOFalsos := 3 } = euros 3000 := by decide
example : multaFija { conjuntosDeDatosOmitidosOFalsos := 2 } = euros 20000 := by decide
example : multaFija { datosOmitidosOFalsos := 1, conjuntosDeDatosOmitidosOFalsos := 1 } = euros 11000 := by
  decide
example :
    limiteMaximoDeLaMulta
      { importeConjuntoDeLasOperaciones := euros 1000000, importeNetoDeLaCifraDeNegocios := euros 50000000 } =
      euros 100000 := by decide
example :
    limiteMaximoDeLaMulta
      { importeConjuntoDeLasOperaciones := euros 1000000, importeNetoDeLaCifraDeNegocios := euros 5000000 } =
      euros 50000 := by decide
example :
    sancionPorFaltaDeDocumentacion
      { datosOmitidosOFalsos := 1000, importeConjuntoDeLasOperaciones := euros 1000000,
        importeNetoDeLaCifraDeNegocios := euros 50000000 } = euros 100000 := by decide
example : multaProporcional (euros 100000) = euros 15000 := by decide
example : procedeLaMultaFija false = true := by decide
example : procedeLaMultaFija true = false := by decide

/-- [LIS 18.13.1.º.b)] El límite máximo es la menor de las dos cuantías: no supera ninguna de ellas.
-/
theorem elLimiteMaximoNoSuperaNingunaDeLasDosCuantias (d : DatosDeLaSancionPorDocumentacion) :
    limiteMaximoDeLaMulta d ≤
        aplicarPuntosBasicos d.importeConjuntoDeLasOperaciones limiteSobreElImporteConjuntoDeOperaciones ∧
      limiteMaximoDeLaMulta d ≤
        aplicarPuntosBasicos d.importeNetoDeLaCifraDeNegocios limiteSobreElImporteNetoDeLaCifraDeNegocios :=
  ⟨minCentimos_le_izq _ _, minCentimos_le_der _ _⟩

/-- [LIS 18.13.1.º] La sanción por falta de documentación no puede exceder del límite máximo de la letra
b). -/
theorem laSancionNoExcedeDelLimiteMaximo (d : DatosDeLaSancionPorDocumentacion) :
    sancionPorFaltaDeDocumentacion d ≤ limiteMaximoDeLaMulta d :=
  minCentimos_le_der _ _

/-- [LIS 18.13.2.º] La multa proporcional es del 15 por ciento del importe de las correcciones. -/
theorem laMultaProporcionalEsEl15PorCiento (importe : Centimos) :
    multaProporcional importe = importe * 1500 / 10000 := rfl

/-- [LIS 18.13.1.º y 2.º] Las dos sanciones del apartado son alternativas: la fija presupone que no hay
correcciones y la proporcional que las hay. -/
theorem lasDosSancionesDelApartado13SonAlternativas (hayCorrecciones : Bool) :
    procedeLaMultaFija hayCorrecciones = true → hayCorrecciones = false := by
  intro h
  unfold procedeLaMultaFija at h
  cases hayCorrecciones with
  | false => rfl
  | true => simp at h

/-- [LIS 18.14] ¿Produce el valor de mercado efectos respecto de otros impuestos? Solo si hay
disposición expresa en contrario, y la regla es simétrica: el valor a efectos de otros impuestos
tampoco produce efectos sobre el valor de mercado de las operaciones vinculadas. -/
def produceEfectosEnOtrosImpuestos (hayDisposicionExpresaEnContrario : Bool) : Bool :=
  hayDisposicionExpresaEnContrario

example : produceEfectosEnOtrosImpuestos false = false := by decide
example : produceEfectosEnOtrosImpuestos true = true := by decide

/-- [LIS 18.14] Sin disposición expresa en contrario, el valor de mercado de las operaciones vinculadas
no produce efectos respecto de otros impuestos; y la recíproca vale en el mismo sentido. -/
theorem sinDisposicionExpresaElValorDeMercadoNoTrasciendeAOtrosImpuestos :
    produceEfectosEnOtrosImpuestos false = false := rfl

/-! ## Art. 19. Cambios de residencia, operaciones con paraísos fiscales y cantidades sujetas a
retención -/

/-- [LIS 19.1, párrafo 8.º] Plazo máximo, en meses, para volver a afectar a un establecimiento
permanente situado en España los elementos relacionados con la financiación o entrega de garantías,
con el cumplimiento de requisitos prudenciales de capital o con la gestión de liquidez. -/
def plazoMaximoParaVolverAAfectarseEnMeses : Nat := 12

/-- [LIS 19.1] Datos del cambio de residencia de una entidad residente en territorio español. -/
structure DatosDelCambioDeResidencia where
  /-- [LIS 19.1, párrafo 1.º] Los elementos patrimoniales quedan afectados a un establecimiento
  permanente situado en territorio español. -/
  quedanAfectosAUnEstablecimientoPermanenteEnEspana : Bool := false
  /-- [LIS 19.1, párrafo 8.º] Los elementos están relacionados con la financiación o entrega de
  garantías, con el cumplimiento de requisitos prudenciales de capital o con la gestión de liquidez.
  -/
  relacionadosConFinanciacionGarantiasOCapitalPrudencial : Bool := false
  /-- [LIS 19.1, párrafo 8.º] Meses previstos para volver a afectarse a un establecimiento permanente
  situado en España. -/
  mesesPrevistosParaVolverAAfectarse : Nat := 0
  deriving Repr, DecidableEq

/-- [LIS 19.1] ¿Se integra en la base imponible la diferencia entre el valor de mercado y el valor
fiscal? No cuando los elementos quedan afectos a un establecimiento permanente en España, ni cuando
están relacionados con la financiación o entrega de garantías o con requisitos prudenciales de
capital o gestión de liquidez y se prevé que vuelvan a afectarse en el plazo máximo de un año. -/
def seIntegraLaDiferenciaDelCambioDeResidencia (d : DatosDelCambioDeResidencia) : Bool :=
  if d.quedanAfectosAUnEstablecimientoPermanenteEnEspana then false
  else if d.relacionadosConFinanciacionGarantiasOCapitalPrudencial &&
      d.mesesPrevistosParaVolverAAfectarse ≤ plazoMaximoParaVolverAAfectarseEnMeses then false
  else true

/-- [LIS 19.1, párrafo 1.º] Renta que integra la entidad que traslada su residencia fuera de España: la
diferencia entre el valor de mercado y el valor fiscal de los elementos patrimoniales. -/
def rentaDelCambioDeResidencia (d : DatosDelCambioDeResidencia) (valorDeMercado valorFiscal : Saldo) : Saldo :=
  if seIntegraLaDiferenciaDelCambioDeResidencia d then valorDeMercado - valorFiscal else 0

/-- [LIS 19.1] Estado al que se traslada la residencia o al que se transfieren los elementos
patrimoniales. -/
inductive DestinoDelTraslado where
  /-- [LIS 19.1, párrafo 2.º] Estado miembro de la Unión Europea. -/
  | estadoMiembroDeLaUnionEuropea
  /-- [LIS 19.1, párrafo 2.º] Estado del Espacio Económico Europeo que ha celebrado con España o con la
  Unión Europea un acuerdo sobre asistencia mutua en materia de cobro equivalente al de la Directiva
  2010/24/UE. -/
  | estadoDelEspacioEconomicoEuropeoConAcuerdoDeAsistenciaMutua
  /-- Cualquier otro Estado. -/
  | otroEstado
  deriving Repr, DecidableEq

/-- [LIS 19.1, párrafo 2.º] ¿Puede el contribuyente optar por fraccionar el pago de la deuda tributaria
en quintas partes anuales iguales? Solo si los elementos se transfieren a un Estado miembro de la
Unión Europea o del Espacio Económico Europeo con acuerdo de asistencia mutua en el cobro. La opción
se ejerce exclusivamente en la propia declaración del período impositivo concluido con ocasión del
cambio de residencia, con el pago de la primera fracción en su plazo voluntario; esos dos extremos
procedimentales se recogen aquí y no se computan. -/
def puedeFraccionarElPago (destino : DestinoDelTraslado) : Bool :=
  match destino with
  | .estadoMiembroDeLaUnionEuropea => true
  | .estadoDelEspacioEconomicoEuropeoConAcuerdoDeAsistenciaMutua => true
  | .otroEstado => false

/-- [LIS 19.1, párrafo 2.º] Número de fracciones anuales iguales del pago de la deuda tributaria. -/
def numeroDeFraccionesDelFraccionamiento : Nat := 5

/-- [LIS 19.1, párrafo 2.º] Importe de cada una de las quintas partes anuales iguales, con división
entera. -/
def importeDeCadaFraccion (deudaTributaria : Centimos) : Centimos :=
  deudaTributaria / numeroDeFraccionesDelFraccionamiento

/-- [LIS 19.1, párrafo 4.º] Número de fracciones anuales restantes, cuyo vencimiento y exigibilidad se
produce de forma sucesiva transcurrido un año desde la finalización del plazo voluntario de
declaración correspondiente al último período impositivo. -/
def numeroDeFraccionesRestantes : Nat := 4

/-- [LIS 19.1, párrafos 2.º y 4.º] La primera fracción se paga en el plazo voluntario de declaración del
período impositivo del cambio de residencia y las cuatro restantes vencen de forma sucesiva, de modo
que las cinco completan el fraccionamiento. -/
theorem laPrimeraFraccionYLasCuatroRestantesCompletanLasCinco :
    numeroDeFraccionesRestantes + 1 = numeroDeFraccionesDelFraccionamiento := rfl

/-- [LIS 19.1, párrafo 5.º] ¿Se aprecian los indicios racionales de que el cobro podría frustrarse o
dificultarse gravemente dentro de los seis meses siguientes a la finalización del plazo voluntario
de pago de la primera fracción? -/
def seApreciaElIndicioDentroDelPlazo (mesesTranscurridos : Nat) : Bool :=
  mesesTranscurridos ≤ 6

/-- [LIS 19.1, párrafo 5.º] ¿Se aportan garantías suficientes en los diez días siguientes a la
notificación del requerimiento? -/
def seAportanLasGarantiasEnPlazo (diasTranscurridos : Nat) : Bool :=
  diasTranscurridos ≤ 10

/-- [LIS 19.1, párrafos 6.º y 7.º] Plazo para ingresar las cantidades cuyo fraccionamiento ha perdido
vigencia, en meses. -/
def plazoDeIngresoTrasLaPerdidaDeVigenciaEnMeses : Nat := 1

/-- [LIS 19.1, párrafos 6.º y 7.º] ¿Se ingresa dentro del mes siguiente a la pérdida de vigencia del
fraccionamiento? -/
def seIngresaEnElPlazoTrasLaPerdidaDeVigencia (mesesTranscurridos : Nat) : Bool :=
  mesesTranscurridos ≤ plazoDeIngresoTrasLaPerdidaDeVigenciaEnMeses

/-- [LIS 19.1, párrafo 7.º] Causas de pérdida de vigencia del fraccionamiento. -/
inductive CausaDePerdidaDeVigencia where
  /-- El fraccionamiento sigue vigente. -/
  | ninguna
  /-- [LIS 19.1, letra a)] Los elementos patrimoniales afectados son objeto de transmisión a terceros.
  -/
  | transmisionALosTerceros
  /-- [LIS 19.1, letra b)] Los elementos se trasladan con posterioridad a un tercer Estado distinto de
  los señalados en el párrafo 2.º -/
  | trasladoDeLosElementosAUnTercerEstado
  /-- [LIS 19.1, letra c)] El contribuyente traslada con posterioridad su residencia fiscal a un tercer
  Estado distinto de los señalados en el párrafo 2.º -/
  | trasladoDeLaResidenciaAUnTercerEstado
  /-- [LIS 19.1, letra d)] El contribuyente se encuentra en liquidación o incurso en un procedimiento de
  ejecución colectiva, como concurso, o cualquier procedimiento equivalente. -/
  | liquidacionOProcedimientoDeEjecucionColectiva
  /-- [LIS 19.1, letra e)] El contribuyente no efectúa el ingreso en el plazo previsto. -/
  | faltaDeIngreso
  deriving Repr, DecidableEq

/-- [LIS 19.1, párrafos 6.º y 7.º] ¿Pierde el fraccionamiento su vigencia? -/
def pierdeVigenciaElFraccionamiento (c : CausaDePerdidaDeVigencia) : Bool :=
  c != .ninguna

/-- [LIS 19.1, párrafos 6.º y 7.º] Alcance de la pérdida de vigencia del fraccionamiento. -/
inductive AlcanceDeLaPerdidaDeVigencia where
  /-- El fraccionamiento no ha perdido su vigencia: no hay cantidad alguna que vencer. -/
  | ninguno
  /-- [LIS 19.1, párrafos 6.º y 7.º] Solo las cantidades para las que ha perdido vigencia, que se
  ingresan en el plazo de un mes. -/
  | soloLasCantidadesAfectadas
  /-- [LIS 19.1, párrafo 6.º, letra d)] La totalidad de la deuda pendiente, que vence en el plazo de un
  mes. -/
  | laTotalidadDeLaDeudaPendiente
  /-- [LIS 19.1, párrafo 7.º, letra e)] Solo la fracción incumplida, con sus intereses de demora y el
  recargo del período ejecutivo. -/
  | soloLaFraccionIncumplida
  deriving Repr, DecidableEq

/-- [LIS 19.1, párrafos 6.º y 7.º] ¿Qué alcanza la pérdida de vigencia del fraccionamiento? Las letras
a), b) y c) solo afectan a las cantidades correspondientes a los elementos transmitidos o
trasladados, y en su caso a la parte proporcional; la letra d) hace vencer la totalidad de la deuda
pendiente; y la letra e) solo la fracción incumplida, exigiendo el resto únicamente si no se ingresa
lo exigido. -/
def alcanceDeLaPerdidaDeVigencia (c : CausaDePerdidaDeVigencia) : AlcanceDeLaPerdidaDeVigencia :=
  match c with
  | .ninguna => .ninguno
  | .transmisionALosTerceros => .soloLasCantidadesAfectadas
  | .trasladoDeLosElementosAUnTercerEstado => .soloLasCantidadesAfectadas
  | .trasladoDeLaResidenciaAUnTercerEstado => .soloLasCantidadesAfectadas
  | .liquidacionOProcedimientoDeEjecucionColectiva => .laTotalidadDeLaDeudaPendiente
  | .faltaDeIngreso => .soloLaFraccionIncumplida

/-- [LIS 19.1, párrafo 6.º] En la transmisión o el traslado parcial, el fraccionamiento pierde su
vigencia solo respecto de la parte proporcional de la deuda correspondiente a la diferencia positiva
entre el valor de mercado y el valor fiscal de los elementos afectados. -/
def deudaAfectadaPorLaPerdidaDeVigenciaParcial (deudaTributaria : Centimos)
    (porcentajeDeLosElementosTransmitidos : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos deudaTributaria porcentajeDeLosElementosTransmitidos

/-- [LIS 19.1, párrafo 9.º] Valor fiscal en España de los elementos que han sido objeto de una
imposición de salida en un Estado miembro de la Unión Europea: el valor determinado por ese Estado,
salvo que no refleje el valor de mercado. -/
def valorFiscalEnEspanaTrasLaImposicionDeSalida (valorDeterminadoPorElEstadoDeSalida valorDeMercado : Saldo)
    (elValorDeterminadoReflejaElValorDeMercado : Bool) : Saldo :=
  if elValorDeterminadoReflejaElValorDeMercado then valorDeterminadoPorElEstadoDeSalida else valorDeMercado

example : seIntegraLaDiferenciaDelCambioDeResidencia {} = true := by decide
example :
    seIntegraLaDiferenciaDelCambioDeResidencia { quedanAfectosAUnEstablecimientoPermanenteEnEspana := true } =
      false := by decide
example :
    seIntegraLaDiferenciaDelCambioDeResidencia
      { relacionadosConFinanciacionGarantiasOCapitalPrudencial := true, mesesPrevistosParaVolverAAfectarse := 12 } =
      false := by decide
example :
    seIntegraLaDiferenciaDelCambioDeResidencia
      { relacionadosConFinanciacionGarantiasOCapitalPrudencial := true, mesesPrevistosParaVolverAAfectarse := 13 } =
      true := by decide
example : rentaDelCambioDeResidencia {} (euros 1000) (euros 400) = euros 600 := by decide
example :
    rentaDelCambioDeResidencia { quedanAfectosAUnEstablecimientoPermanenteEnEspana := true } (euros 1000)
      (euros 400) = 0 := by decide
example : puedeFraccionarElPago .estadoMiembroDeLaUnionEuropea = true := by decide
example : puedeFraccionarElPago .estadoDelEspacioEconomicoEuropeoConAcuerdoDeAsistenciaMutua = true := by decide
example : puedeFraccionarElPago .otroEstado = false := by decide
example : importeDeCadaFraccion (euros 1000) = euros 200 := by decide
example : seApreciaElIndicioDentroDelPlazo 6 = true := by decide
example : seApreciaElIndicioDentroDelPlazo 7 = false := by decide
example : seAportanLasGarantiasEnPlazo 10 = true := by decide
example : seAportanLasGarantiasEnPlazo 11 = false := by decide
example : seIngresaEnElPlazoTrasLaPerdidaDeVigencia 1 = true := by decide
example : seIngresaEnElPlazoTrasLaPerdidaDeVigencia 2 = false := by decide
example : pierdeVigenciaElFraccionamiento .ninguna = false := by decide
example : pierdeVigenciaElFraccionamiento .faltaDeIngreso = true := by decide
example :
    alcanceDeLaPerdidaDeVigencia .liquidacionOProcedimientoDeEjecucionColectiva =
      .laTotalidadDeLaDeudaPendiente := by decide
example : alcanceDeLaPerdidaDeVigencia .faltaDeIngreso = .soloLaFraccionIncumplida := by decide
example : alcanceDeLaPerdidaDeVigencia .transmisionALosTerceros = .soloLasCantidadesAfectadas := by decide
example : alcanceDeLaPerdidaDeVigencia .ninguna = .ninguno := by decide
example : deudaAfectadaPorLaPerdidaDeVigenciaParcial (euros 1000) 5000 = euros 500 := by decide
example :
    valorFiscalEnEspanaTrasLaImposicionDeSalida (euros 1000) (euros 1200) false = euros 1200 := by decide
example :
    valorFiscalEnEspanaTrasLaImposicionDeSalida (euros 1000) (euros 1200) true = euros 1000 := by decide

/-- [LIS 19.1, párrafo 2.º] Fuera de los Estados miembros de la Unión Europea y de los Estados del
Espacio Económico Europeo con acuerdo de asistencia mutua en el cobro no cabe fraccionar el pago. -/
theorem enUnTercerEstadoNoCabeFraccionarElPago : puedeFraccionarElPago .otroEstado = false := rfl

/-- [LIS 19.1, párrafo 2.º] La suma de las cinco fracciones no excede de la deuda tributaria: el reparto
por quintas partes se hace con división entera. -/
theorem laSumaDeLasCincoFraccionesNoExcedeLaDeuda (deuda : Centimos) :
    numeroDeFraccionesDelFraccionamiento * importeDeCadaFraccion deuda ≤ deuda := by
  have h : importeDeCadaFraccion deuda * numeroDeFraccionesDelFraccionamiento ≤ deuda := by
    unfold importeDeCadaFraccion numeroDeFraccionesDelFraccionamiento
    exact Nat.div_mul_le_self deuda 5
  calc numeroDeFraccionesDelFraccionamiento * importeDeCadaFraccion deuda
      = importeDeCadaFraccion deuda * numeroDeFraccionesDelFraccionamiento := Nat.mul_comm _ _
    _ ≤ deuda := h

/-- [LIS 19.1, párrafo 1.º] Los elementos que quedan afectos a un establecimiento permanente en España
no generan renta por el cambio de residencia, cualquiera que sea la diferencia de valor. -/
theorem laAfectacionAUnEstablecimientoPermanenteEliminaLaRenta (valorDeMercado valorFiscal : Saldo) :
    rentaDelCambioDeResidencia { quedanAfectosAUnEstablecimientoPermanenteEnEspana := true } valorDeMercado
        valorFiscal = 0 := by
  simp [rentaDelCambioDeResidencia, seIntegraLaDiferenciaDelCambioDeResidencia]

/-- [LIS 19.1, párrafo 8.º] Los elementos relacionados con la financiación o garantías que se prevé
volver a afectar en España en el plazo máximo de un año no se integran en la base imponible. -/
theorem losElementosQueVuelvenEnElPlazoDeUnAnioNoSeIntegran (r : DatosDelCambioDeResidencia)
    (h : r.relacionadosConFinanciacionGarantiasOCapitalPrudencial = true)
    (hm : r.mesesPrevistosParaVolverAAfectarse ≤ plazoMaximoParaVolverAAfectarseEnMeses)
    (ha : r.quedanAfectosAUnEstablecimientoPermanenteEnEspana = false) :
    seIntegraLaDiferenciaDelCambioDeResidencia r = false := by
  simp [seIntegraLaDiferenciaDelCambioDeResidencia, h, hm, ha]

/-- [LIS 19.1, párrafo 8.º] Si el plazo previsto para volver a afectar los elementos excede de un año,
la diferencia se integra. -/
theorem losElementosQueVuelvenFueraDelPlazoDeUnAnioSeIntegran (r : DatosDelCambioDeResidencia)
    (h : r.relacionadosConFinanciacionGarantiasOCapitalPrudencial = true)
    (hm : ¬ r.mesesPrevistosParaVolverAAfectarse ≤ plazoMaximoParaVolverAAfectarseEnMeses)
    (ha : r.quedanAfectosAUnEstablecimientoPermanenteEnEspana = false) :
    seIntegraLaDiferenciaDelCambioDeResidencia r = true := by
  simp [seIntegraLaDiferenciaDelCambioDeResidencia, h, hm, ha]

/-- [LIS 19.1, párrafo 6.º, letra d)] La liquidación o el procedimiento de ejecución colectiva es la
única causa que hace vencer la totalidad de la deuda pendiente: las demás solo alcanzan a las
cantidades afectadas o a la fracción incumplida. -/
theorem soloLaEjecucionColectivaAceleraLaTotalidadDeLaDeuda (c : CausaDePerdidaDeVigencia)
    (h : alcanceDeLaPerdidaDeVigencia c = .laTotalidadDeLaDeudaPendiente) :
    c = .liquidacionOProcedimientoDeEjecucionColectiva := by
  cases c <;> simp_all [alcanceDeLaPerdidaDeVigencia]

/-- [LIS 19.1, párrafo 9.º] Si el valor determinado por el Estado de salida no refleja el valor de
mercado, el valor fiscal en España es el de mercado. -/
theorem elValorQueNoReflejaElMercadoSeSustituyePorElDeMercado (v m : Saldo) :
    valorFiscalEnEspanaTrasLaImposicionDeSalida v m false = m := rfl

/-- [LIS 19.1, párrafo 9.º] Si el valor determinado por el Estado de salida refleja el valor de mercado,
ese es el valor fiscal en España. -/
theorem elValorQueReflejaElMercadoSeAceptaComoValorFiscal (v m : Saldo) :
    valorFiscalEnEspanaTrasLaImposicionDeSalida v m true = v := rfl

/-- [LIS 19.2] Consecuencias de efectuar operaciones con personas o entidades residentes en países o
territorios calificados como paraísos fiscales. -/
structure ConsecuenciasDeOperarConParaisoFiscal where
  /-- [LIS 19.2, párrafo 1.º] La operación se valora por su valor de mercado. -/
  seValoraPorValorDeMercado : Bool := false
  /-- [LIS 19.2, párrafo 2.º] Se aplica la obligación de documentación del art. 18.3, con las
  especialidades reglamentarias. -/
  seExigeLaDocumentacionDelArticulo18Punto3 : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 19.2] Las dos consecuencias del apartado se anudan al hecho de que la persona o entidad sea
residente en un país o territorio calificado como paraíso fiscal. -/
def consecuenciasDeLaOperacionConParaisoFiscal (resideEnParaisoFiscal : Bool) :
    ConsecuenciasDeOperarConParaisoFiscal :=
  if resideEnParaisoFiscal then ⟨true, true⟩ else ⟨false, false⟩

/-- [LIS 19.3] Datos de la retención a cuenta de este Impuesto. -/
structure DatosDeLaRetencion where
  /-- Retención efectivamente practicada, en céntimos. -/
  retencionPracticada : Centimos := 0
  /-- Retención que debió practicarse, en céntimos. -/
  retencionQueDeberiaHaberSidoPracticada : Centimos := 0
  /-- [LIS 19.3, párrafo 2.º] La falta de retención o la retención inferior a la debida se debe
  exclusivamente al retenedor. -/
  laFaltaEsImputableExclusivamenteAlRetenedor : Bool := false
  /-- [LIS 19.3, párrafo 3.º] Retribución legalmente establecida satisfecha por el sector público.
  -/
  esRetribucionLegalmenteEstablecidaSatisfechaPorElSectorPublico : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 19.3] Retención deducible de la cuota. En las retribuciones legalmente establecidas satisfechas
por el sector público, solo las efectivamente retenidas; cuando la retención no se practicó o lo fue
por importe inferior por causa imputable exclusivamente al retenedor, la que debió ser retenida. -/
def retencionDeducibleDeLaCuota (d : DatosDeLaRetencion) : Centimos :=
  if d.esRetribucionLegalmenteEstablecidaSatisfechaPorElSectorPublico then d.retencionPracticada
  else if d.laFaltaEsImputableExclusivamenteAlRetenedor then d.retencionQueDeberiaHaberSidoPracticada
  else d.retencionPracticada

/-- [LIS 19.3, párrafo 4.º] Importe íntegro que la Administración tributaria puede computar cuando no
pueda probarse la contraprestación íntegra devengada: una cantidad que, restada la retención
procedente, arroje la efectivamente percibida. -/
def importeIntegroEstimado (cantidadEfectivamentePercibida retencionProcedente : Centimos) : Centimos :=
  cantidadEfectivamentePercibida + retencionProcedente

/-- [LIS 19.4] Supuestos en que la renta puesta de manifiesto por el rescate de contratos de seguro
colectivo que instrumentan compromisos por pensiones no está sujeta al Impuesto del titular de los
recursos. -/
inductive SupuestoDeNoSujecionDelRescate where
  /-- Ninguno de los supuestos: la renta está sujeta. -/
  | ninguno
  /-- [LIS 19.4.a)] Integración total o parcial de los compromisos instrumentados en la póliza en otro
  contrato de seguro que cumpla los requisitos de la disposición adicional primera del texto
  refundido de la Ley de Regulación de los Planes y Fondos de Pensiones. -/
  | integracionDeLosCompromisosEnOtroContratoDeSeguro
  /-- [LIS 19.4.b)] Integración en otro contrato de seguro colectivo de los derechos que correspondan al
  trabajador en caso de cese de la relación laboral. -/
  | integracionDeLosDerechosDelTrabajadorEnOtroContrato
  /-- [LIS 19.4, último párrafo] Participación en beneficios destinada al aumento de las prestaciones
  aseguradas en los propios contratos. -/
  | participacionEnBeneficiosDestinadaAAumentarLasPrestaciones
  deriving Repr, DecidableEq

/-- [LIS 19.4] ¿Está no sujeta la renta del rescate del contrato de seguro colectivo? -/
def estaNoSujetaLaRentaDelRescate (s : SupuestoDeNoSujecionDelRescate) : Bool :=
  s != .ninguno

/-- [LIS 19.4, párrafo 2.º] ¿Se altera la naturaleza de las primas respecto de su imputación fiscal por
parte de la empresa y el cómputo de la antigüedad de las satisfechas en el contrato original? No en
los dos supuestos de las letras a) y b). -/
def seAlteraLaNaturalezaDeLasPrimas (s : SupuestoDeNoSujecionDelRescate) : Bool :=
  s == .participacionEnBeneficiosDestinadaAAumentarLasPrestaciones

/-- [LIS 19.5] ¿Se integran en la base imponible las rentas positivas o negativas puestas de manifiesto
con ocasión del pago de las deudas tributarias del art. 125.2 de esta Ley y del art. 73 de la Ley
16/1985, del Patrimonio Histórico Español? No. -/
def seIntegranLasRentasDelPagoDeDeudasTributarias
    (esDeudaDelArticulo125Punto2ODelArticulo73DeLaLeyDelPatrimonioHistorico : Bool) : Bool :=
  !esDeudaDelArticulo125Punto2ODelArticulo73DeLaLeyDelPatrimonioHistorico

/-- [LIS 19.6] Período de producción medio mínimo, en años, para que la subvención a fincas forestales
no se integre en la base imponible. -/
def periodoDeProduccionMedioMinimoEnAnios : Nat := 20

/-- [LIS 19.6] ¿Se integra en la base imponible la subvención concedida a quien explota fincas
forestales gestionadas de acuerdo con planes técnicos aprobados por la Administración forestal
competente? No cuando el período de producción medio sea igual o superior a 20 años. -/
def seIntegraLaSubvencionAFincasForestales
    (esSubvencionAExplotacionesDeFincasForestalesConPlanAprobado : Bool)
    (periodoDeProduccionMedioEnAnios : Nat) : Bool :=
  !(esSubvencionAExplotacionesDeFincasForestalesConPlanAprobado &&
    periodoDeProduccionMedioMinimoEnAnios ≤ periodoDeProduccionMedioEnAnios)

example : consecuenciasDeLaOperacionConParaisoFiscal false = ⟨false, false⟩ := by decide
example : consecuenciasDeLaOperacionConParaisoFiscal true = ⟨true, true⟩ := by decide
example :
    retencionDeducibleDeLaCuota
      { retencionPracticada := euros 100, retencionQueDeberiaHaberSidoPracticada := euros 150 } =
      euros 100 := by decide
example :
    retencionDeducibleDeLaCuota
      { retencionPracticada := euros 100, retencionQueDeberiaHaberSidoPracticada := euros 150,
        laFaltaEsImputableExclusivamenteAlRetenedor := true } = euros 150 := by decide
example :
    retencionDeducibleDeLaCuota
      { retencionPracticada := euros 100, retencionQueDeberiaHaberSidoPracticada := euros 150,
        laFaltaEsImputableExclusivamenteAlRetenedor := true,
        esRetribucionLegalmenteEstablecidaSatisfechaPorElSectorPublico := true } = euros 100 := by decide
example : importeIntegroEstimado (euros 850) (euros 150) = euros 1000 := by decide
example : estaNoSujetaLaRentaDelRescate .ninguno = false := by decide
example : estaNoSujetaLaRentaDelRescate .integracionDeLosCompromisosEnOtroContratoDeSeguro = true := by decide
example : seAlteraLaNaturalezaDeLasPrimas .integracionDeLosCompromisosEnOtroContratoDeSeguro = false := by decide
example : seIntegranLasRentasDelPagoDeDeudasTributarias true = false := by decide
example :
    seIntegraLaSubvencionAFincasForestales true 20 = false := by decide
example : seIntegraLaSubvencionAFincasForestales true 19 = true := by decide
example : seIntegraLaSubvencionAFincasForestales false 30 = true := by decide

/-- [LIS 19.2] Las operaciones con residentes en paraísos fiscales se valoran por su valor de mercado y
quedan sujetas a la documentación del art. 18.3. -/
theorem laOperacionConParaisoFiscalSeValoraPorElValorDeMercado :
    (consecuenciasDeLaOperacionConParaisoFiscal true).seValoraPorValorDeMercado = true ∧
      (consecuenciasDeLaOperacionConParaisoFiscal true).seExigeLaDocumentacionDelArticulo18Punto3 = true :=
  ⟨rfl, rfl⟩

/-- [LIS 19.2] Sin residencia en paraíso fiscal no se activa ninguna de las dos consecuencias del
apartado. -/
theorem sinParaisoFiscalNoHayConsecuencias :
    consecuenciasDeLaOperacionConParaisoFiscal false = ⟨false, false⟩ := rfl

/-- [LIS 19.3, párrafo 3.º] En las retribuciones legalmente establecidas satisfechas por el sector
público solo se deduce lo efectivamente retenido, aunque la retención debida fuera superior y la
falta fuera imputable al retenedor. -/
theorem enElSectorPublicoSoloSeDeduceLoEfectivamenteRetenido (d : DatosDeLaRetencion)
    (h : d.esRetribucionLegalmenteEstablecidaSatisfechaPorElSectorPublico = true) :
    retencionDeducibleDeLaCuota d = d.retencionPracticada := by
  simp [retencionDeducibleDeLaCuota, h]

/-- [LIS 19.3, párrafo 2.º] Cuando la retención no se practicó o lo fue por importe inferior por causa
imputable exclusivamente al retenedor, el perceptor deduce de la cuota la cantidad que debió ser
retenida. -/
theorem laRetencionDebidaSeDeduceSiLaFaltaEsImputableAlRetenedor (d : DatosDeLaRetencion)
    (h : d.laFaltaEsImputableExclusivamenteAlRetenedor = true)
    (hp : d.esRetribucionLegalmenteEstablecidaSatisfechaPorElSectorPublico = false) :
    retencionDeducibleDeLaCuota d = d.retencionQueDeberiaHaberSidoPracticada := by
  simp [retencionDeducibleDeLaCuota, h, hp]

/-- [LIS 19.3, párrafo 4.º] El importe íntegro estimado, una vez restada la retención procedente, arroja
la cantidad efectivamente percibida. -/
theorem elImporteIntegroEstimadoArrojaLoEfectivamentePercibido (percibido retencion : Centimos) :
    importeIntegroEstimado percibido retencion - retencion = percibido := by
  unfold importeIntegroEstimado
  exact Nat.add_sub_cancel percibido retencion

/-- [LIS 19.4] Ninguno de los supuestos de no sujeción deja la renta del rescate sujeta al Impuesto.
-/
theorem elRescateIntegradoEnOtroContratoNoEstaSujeto :
    estaNoSujetaLaRentaDelRescate .integracionDeLosCompromisosEnOtroContratoDeSeguro = true := rfl

/-- [LIS 19.4, párrafo 2.º] Los dos supuestos de las letras a) y b) no alteran la naturaleza de las
primas ni el cómputo de su antigüedad; solo la participación en beneficios destinada a aumentar las
prestaciones no es uno de esos dos supuestos. -/
theorem losDosSupuestosDelRescateNoAlteranLaNaturalezaDeLasPrimas :
    seAlteraLaNaturalezaDeLasPrimas .integracionDeLosCompromisosEnOtroContratoDeSeguro = false ∧
      seAlteraLaNaturalezaDeLasPrimas .integracionDeLosDerechosDelTrabajadorEnOtroContrato = false :=
  ⟨rfl, rfl⟩

/-- [LIS 19.5] Las rentas puestas de manifiesto con ocasión del pago de las deudas tributarias del art.
125.2 de esta Ley y del art. 73 de la Ley 16/1985 no se integran en la base imponible. -/
theorem lasRentasDelPagoDeDeudasTributariasNoSeIntegran :
    seIntegranLasRentasDelPagoDeDeudasTributarias true = false := rfl

/-- [LIS 19.6] La subvención a fincas forestales con un período de producción medio de al menos 20 años
no se integra en la base imponible. -/
theorem laSubvencionForestalDeVeinteAniosNoSeIntegra :
    seIntegraLaSubvencionAFincasForestales true periodoDeProduccionMedioMinimoEnAnios = false := by
  simp [seIntegraLaSubvencionAFincasForestales, periodoDeProduccionMedioMinimoEnAnios]

/-- [LIS 19.6] La subvención a fincas forestales con un período de producción medio inferior a 20 años
se integra en la base imponible. -/
theorem laSubvencionForestalConPeriodoInferiorASeIntegra (p : Nat)
    (h : p < periodoDeProduccionMedioMinimoEnAnios) :
    seIntegraLaSubvencionAFincasForestales true p = true := by
  have hp : ¬ (periodoDeProduccionMedioMinimoEnAnios ≤ p) := Nat.not_le.mpr h
  simp [seIntegraLaSubvencionAFincasForestales, hp]

/-! ## Art. 20. Efectos de la valoración contable diferente a la fiscal -/

/-- [LIS 20] Clase del elemento patrimonial o del servicio cuya valoración contable difiere de la
fiscal. -/
inductive ClaseDeElemento where
  /-- [LIS 20.a)] Elemento patrimonial integrante del activo circulante. -/
  | activoCirculante
  /-- [LIS 20.b)] Elemento patrimonial no amortizable integrante del inmovilizado. -/
  | inmovilizadoNoAmortizable
  /-- [LIS 20.c)] Elemento patrimonial amortizable integrante del inmovilizado. -/
  | inmovilizadoAmortizable
  /-- [LIS 20.d)] Servicio. -/
  | servicio
  deriving Repr, DecidableEq

/-- [LIS 20] Período impositivo en que la entidad adquirente integra en su base imponible la diferencia
entre la valoración contable y la fiscal. -/
inductive PeriodoDeIntegracionDeLaDiferencia where
  /-- [LIS 20.a)] El período en que el elemento motive el devengo de un ingreso o un gasto. -/
  | enElQueSeDevengaElIngresoOElGasto
  /-- [LIS 20.b) y c)] El período en que el elemento se transmita o se dé de baja. -/
  | enElQueSeTransmiteOSeDaDeBaja
  /-- [LIS 20.c)] Los períodos impositivos que resten de vida útil, aplicando a la diferencia el método
  de amortización utilizado respecto del elemento. -/
  | enLosPeriodosImpositivosQueRestenDeVidaUtil
  /-- [LIS 20.d)] El período en que se reciba el servicio. -/
  | enElQueSeRecibeElServicio
  deriving Repr, DecidableEq

/-- [LIS 20.a) a c)] Período de integración de la diferencia de valoración de un elemento patrimonial
del activo circulante o del inmovilizado: en el activo circulante, cuando motive el devengo de un
ingreso o un gasto; en el inmovilizado no amortizable, cuando se transmita o se dé de baja; y en el
amortizable, los períodos que resten de vida útil, salvo transmisión o baja anterior. -/
def periodoDeIntegracionDeUnElemento (c : ClaseDeElemento) (seTransmiteOSeDaDeBajaAntes : Bool) :
    PeriodoDeIntegracionDeLaDiferencia :=
  match c with
  | .activoCirculante => .enElQueSeDevengaElIngresoOElGasto
  | .inmovilizadoNoAmortizable => .enElQueSeTransmiteOSeDaDeBaja
  | .inmovilizadoAmortizable =>
      if seTransmiteOSeDaDeBajaAntes then .enElQueSeTransmiteOSeDaDeBaja
      else .enLosPeriodosImpositivosQueRestenDeVidaUtil
  | .servicio => .enElQueSeRecibeElServicio

/-- [LIS 20] Período en que la entidad adquirente integra la diferencia entre la valoración contable y
la fiscal. En los servicios, el período en que se reciban, excepto que su importe deba incorporarse
a un elemento patrimonial, en cuyo caso se está a las reglas de las letras a) a c) según la clase
del elemento. -/
def periodoDeIntegracionDeLaDiferencia (c : ClaseDeElemento) (seTransmiteOSeDaDeBajaAntes : Bool)
    (elImporteDelServicioSeIncorporaAUnElementoPatrimonial : Bool)
    (claseDelElementoEnElQueSeIncorpora : ClaseDeElemento) : PeriodoDeIntegracionDeLaDiferencia :=
  match c with
  | .servicio =>
      if elImporteDelServicioSeIncorporaAUnElementoPatrimonial then
        periodoDeIntegracionDeUnElemento claseDelElementoEnElQueSeIncorpora seTransmiteOSeDaDeBajaAntes
      else .enElQueSeRecibeElServicio
  | _ => periodoDeIntegracionDeUnElemento c seTransmiteOSeDaDeBajaAntes

/-- [LIS 20] Diferencia entre la valoración contable y la fiscal que la entidad adquirente integra en su
base imponible. -/
def diferenciaEntreLaValoracionContableYLaFiscal (valoracionContable valoracionFiscal : Saldo) : Saldo :=
  valoracionContable - valoracionFiscal

/-- [LIS 20.c)] Cuota anual de la diferencia de valoración de un elemento amortizable, aplicando el
método de amortización utilizado respecto del elemento. -/
def amortizacionAnualDeLaDiferencia (diferencia : Centimos) (porcentajeDeAmortizacion : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos diferencia porcentajeDeAmortizacion

example : periodoDeIntegracionDeLaDiferencia .activoCirculante false false .activoCirculante =
    .enElQueSeDevengaElIngresoOElGasto := by decide
example : periodoDeIntegracionDeLaDiferencia .inmovilizadoNoAmortizable false false .activoCirculante =
    .enElQueSeTransmiteOSeDaDeBaja := by decide
example : periodoDeIntegracionDeLaDiferencia .inmovilizadoAmortizable false false .activoCirculante =
    .enLosPeriodosImpositivosQueRestenDeVidaUtil := by decide
example : periodoDeIntegracionDeLaDiferencia .inmovilizadoAmortizable true false .activoCirculante =
    .enElQueSeTransmiteOSeDaDeBaja := by decide
example : periodoDeIntegracionDeLaDiferencia .servicio false false .activoCirculante =
    .enElQueSeRecibeElServicio := by decide
example : periodoDeIntegracionDeLaDiferencia .servicio false true .inmovilizadoNoAmortizable =
    .enElQueSeTransmiteOSeDaDeBaja := by decide
example : diferenciaEntreLaValoracionContableYLaFiscal (euros 1000) (euros 600) = euros 400 := by decide
example : amortizacionAnualDeLaDiferencia (euros 1000) 2500 = euros 250 := by decide

/-- [LIS 20.c)] El elemento amortizable cuya diferencia de valoración se integra en los períodos que
resten de vida útil pasa a integrarse cuando se transmite o se da de baja antes. -/
theorem laTransmisionAnticipadaAdelantaLaIntegracionDeLaDiferencia (claseDelElementoEnElQueSeIncorpora :
    ClaseDeElemento) :
    periodoDeIntegracionDeLaDiferencia .inmovilizadoAmortizable true false
        claseDelElementoEnElQueSeIncorpora = .enElQueSeTransmiteOSeDaDeBaja := rfl

/-- [LIS 20] Si la valoración contable coincide con la fiscal no hay diferencia que integrar. -/
theorem sinDiferenciaDeValoracionNoHayNadaQueIntegrar (v : Saldo) :
    diferenciaEntreLaValoracionContableYLaFiscal v v = 0 := by
  unfold diferenciaEntreLaValoracionContableYLaFiscal
  exact Int.sub_self v

/-- [LIS 20.d)] El servicio cuyo importe no se incorpora a un elemento patrimonial se integra en el
período en que se recibe, sea cual sea la clase de elemento que se indique. -/
theorem elServicioNoIncorporadoSeIntegraAlRecibirse (c : ClaseDeElemento) (t : Bool) :
    periodoDeIntegracionDeLaDiferencia .servicio t false c = .enElQueSeRecibeElServicio := rfl

/-- [LIS 20.d)] El servicio cuyo importe debe incorporarse a un elemento patrimonial se integra en el
período que corresponda a ese elemento. -/
theorem elServicioIncorporadoSeIntegraConElElemento (t : Bool) :
    periodoDeIntegracionDeLaDiferencia .servicio t true .inmovilizadoNoAmortizable =
      .enElQueSeTransmiteOSeDaDeBaja := rfl

/-! ## Art. 21. Exención sobre dividendos y rentas derivadas de la transmisión de valores
representativos de los fondos propios -/

/-- [LIS 21.1.a)] Porcentaje de participación, directa o indirecta, en el capital o en los fondos
propios de la entidad: el 5 por ciento. -/
def participacionMinimaDelApartado1 : PuntosBasicos := 500

/-- [LIS 21.1.a)] Plazo de posesión ininterrumpida de la participación: un año, medido en meses. -/
def mesesDePosesionExigidos : Nat := 12

/-- [LIS 21.1.a)] ¿Se cumple el requisito de posesión? La participación ha de poseerse de manera
ininterrumpida durante el año anterior al día en que sea exigible el beneficio que se distribuya o,
en su defecto, mantenerse posteriormente durante el tiempo necesario para completar el plazo; el
período de posesión por otras entidades del mismo grupo del art. 42 del Código de Comercio computa
igualmente, por lo que el primer sumando lo comprende. -/
def cumpleElRequisitoDePosesion (mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio : Nat)
    (mesesQueSeMantieneConPosterioridad : Nat) : Bool :=
  mesesDePosesionExigidos ≤
    mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio + mesesQueSeMantieneConPosterioridad

/-- [LIS 21.1.a), párrafo 3.º] Porcentaje de ingresos de la entidad participada procedentes de
dividendos, participaciones en beneficios o rentas de la transmisión de valores a partir del cual la
exención exige que la participación indirecta cumpla el requisito: más del 70 por ciento. -/
def porcentajeDeIngresosQueExigeParticipacionIndirecta : Porcentaje := 70

/-- [LIS 21.1.a), párrafo 3.º] ¿Obtiene la entidad participada dividendos, participaciones en beneficios
o rentas de la transmisión de valores en más del 70 por ciento de sus ingresos? La comparación se
hace sin truncamiento. -/
def seExigeParticipacionIndirecta (rentasDeValores ingresosTotales : Centimos) : Bool :=
  ingresosTotales * porcentajeDeIngresosQueExigeParticipacionIndirecta < rentasDeValores * 100

/-- [LIS 21.1.b)] Tipo nominal mínimo del impuesto extranjero de naturaleza idéntica o análoga a este
Impuesto: el 10 por ciento, con independencia de la aplicación de exenciones, bonificaciones,
reducciones o deducciones. -/
def tipoNominalMinimoDelImpuestoExtranjero : PuntosBasicos := 1000

/-- [LIS 21.1.b) y 22.1] Datos de la tributación en el extranjero de la entidad participada o del
establecimiento permanente. -/
structure DatosDeTributacionEnElExtranjero where
  /-- [LIS 21.1.b)] La entidad ha estado sujeta y no exenta por un impuesto extranjero de naturaleza
  idéntica o análoga a este Impuesto. -/
  sujetaYNoExenta : Bool := true
  /-- [LIS 21.1.b)] Tipo nominal de ese impuesto extranjero, en puntos básicos. -/
  tipoNominalDelImpuesto : PuntosBasicos := 0
  /-- [LIS 21.1.b), párrafo 3.º] La entidad participada es residente en un país con el que España tiene
  suscrito un convenio para evitar la doble imposición que le sea de aplicación y que contenga
  cláusula de intercambio de información. -/
  residenteEnUnPaisConConvenioConClausulaDeIntercambioDeInformacion : Bool := false
  /-- [LIS 21.1.b), párrafo 4.º, y 22.7] La entidad o el establecimiento permanente se encuentra en un
  país o territorio calificado como paraíso fiscal. -/
  situadaEnUnPaisOTerritorioCalificadoComoParaisoFiscal : Bool := false
  /-- [LIS 21.1.b), párrafo 4.º, y 22.7] Se trata de un Estado miembro de la Unión Europea. -/
  esEstadoMiembroDeLaUnionEuropea : Bool := false
  /-- [LIS 21.1.b), párrafo 4.º, y 22.7] Se acredita que su constitución y operativa responde a motivos
  económicos válidos y que realiza actividades económicas. -/
  acreditaMotivosEconomicosValidosYRealizaActividadesEconomicas : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 21.1.b)] ¿Se cumple el requisito de tributación de la letra b)? La entidad no residente ha de
haber estado sujeta y no exenta a un impuesto de naturaleza idéntica o análoga con un tipo nominal
de al menos el 10 por ciento; se entiende cumplido cuando es residente en un país con convenio que
contenga cláusula de intercambio de información; y no se entiende cumplido nunca cuando es residente
en un paraíso fiscal, salvo que sea un Estado miembro de la Unión Europea y se acrediten los motivos
económicos válidos y la realización de actividades económicas. -/
def cumpleElRequisitoDeTributacion (d : DatosDeTributacionEnElExtranjero) : Bool :=
  if d.situadaEnUnPaisOTerritorioCalificadoComoParaisoFiscal then
    d.esEstadoMiembroDeLaUnionEuropea && d.acreditaMotivosEconomicosValidosYRealizaActividadesEconomicas
  else if d.residenteEnUnPaisConConvenioConClausulaDeIntercambioDeInformacion then true
  else d.sujetaYNoExenta && tipoNominalMinimoDelImpuestoExtranjero ≤ d.tipoNominalDelImpuesto

/-- [LIS 21.1, párrafo final] ¿Está exento el dividendo? No lo está el importe de aquellos dividendos o
participaciones en beneficios cuya distribución genere un gasto fiscalmente deducible en la entidad
pagadora. -/
def esExentoElDividendo (laDistribucionGeneraUnGastoFiscalmenteDeducibleEnLaEntidadPagadora : Bool) : Bool :=
  !laDistribucionGeneraUnGastoFiscalmenteDeducibleEnLaEntidadPagadora

/-- [LIS 21.1, párrafo final] Reserva a la que se imputa la distribución: la designada en el acuerdo
social y, en su defecto, las últimas cantidades abonadas a las reservas. -/
inductive ReservaAfectada where
  /-- [LIS 21.1, párrafo final] La designada en el acuerdo social. -/
  | laDesignadaEnElAcuerdoSocial
  /-- [LIS 21.1, párrafo final] Las últimas cantidades abonadas a las reservas. -/
  | lasUltimasCantidadesAbonadasALasReservas
  deriving Repr, DecidableEq

/-- [LIS 21.1, párrafo final] Reserva a la que se entiende aplicada la distribución de reservas. -/
def reservaAfectada (hayDesignacionEnElAcuerdoSocial : Bool) : ReservaAfectada :=
  if hayDesignacionEnElAcuerdoSocial then .laDesignadaEnElAcuerdoSocial
  else .lasUltimasCantidadesAbonadasALasReservas

/-- [LIS DT40] Datos del régimen transitorio de las participaciones con un valor de adquisición superior
a 20 millones de euros. -/
structure DatosDeLaDisposicionTransitoriaCuadragesima where
  /-- La participación se adquirió en un período impositivo iniciado con anterioridad al 1 de enero de
  2021. -/
  adquiridaEnUnPeriodoIniciadoAntesDel1DeEneroDe2021 : Bool := false
  /-- Valor de adquisición de la participación, en céntimos. -/
  valorDeAdquisicion : Centimos := 0
  /-- Año en que se inicia el período impositivo en curso. -/
  anioDeInicioDelPeriodoImpositivo : Nat := 2021
  deriving Repr, DecidableEq

/-- [LIS DT40] ¿Se aplica el régimen transitorio de las participaciones con valor de adquisición
superior a 20 millones de euros? Solo si se adquirieron en un período iniciado antes del 1 de enero
de 2021, su valor de adquisición supera 20 millones de euros y el período impositivo se inicia
dentro de los años 2021 a 2025. -/
def seAplicaElRegimenDeLaDisposicionTransitoriaCuadragesima
    (d : DatosDeLaDisposicionTransitoriaCuadragesima) : Bool :=
  d.adquiridaEnUnPeriodoIniciadoAntesDel1DeEneroDe2021 && (euros 20000000 < d.valorDeAdquisicion) &&
    2021 ≤ d.anioDeInicioDelPeriodoImpositivo && d.anioDeInicioDelPeriodoImpositivo ≤ 2025

/-- [LIS 21.1.a) y DT40] ¿Se cumple el requisito del porcentaje de participación? El 5 por ciento del
texto vigente, o el valor de adquisición superior a 20 millones de euros del régimen transitorio de
la disposición transitoria cuadragésima. -/
def cumpleElRequisitoDeParticipacion (participacion : PuntosBasicos)
    (datosTransitorios : DatosDeLaDisposicionTransitoriaCuadragesima := {}) : Bool :=
  participacionMinimaDelApartado1 ≤ participacion ||
    seAplicaElRegimenDeLaDisposicionTransitoriaCuadragesima datosTransitorios

/-- [LIS 21.1] Datos para comprobar los requisitos de la exención de dividendos y participaciones en
beneficios. -/
structure DatosDelDividendo where
  /-- [LIS 21.1.a)] Porcentaje de participación, directa o indirecta, en el capital o en los fondos
  propios. -/
  participacion : PuntosBasicos := 0
  /-- [LIS DT40] Datos del régimen transitorio. -/
  datosTransitorios : DatosDeLaDisposicionTransitoriaCuadragesima := {}
  /-- [LIS 21.1.a)] Meses de posesión ininterrumpida antes del día en que es exigible el beneficio.
  -/
  mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio : Nat := 0
  /-- [LIS 21.1.a)] Meses que se mantiene la participación con posterioridad a ese día. -/
  mesesQueSeMantieneConPosterioridad : Nat := 0
  /-- [LIS 21.1.a), párrafo 3.º] Ingresos de la participada procedentes de dividendos y de rentas de la
  transmisión de valores. -/
  rentasDeValoresDeLaParticipada : Centimos := 0
  /-- [LIS 21.1.a), párrafo 3.º] Ingresos totales de la participada. -/
  ingresosTotalesDeLaParticipada : Centimos := 0
  /-- [LIS 21.1.a), párrafo 3.º] Participación indirecta del contribuyente en las entidades que generan
  esas rentas. -/
  participacionIndirecta : PuntosBasicos := 10000
  /-- [LIS 21.1.a), párrafo 3.º] Las filiales de segundo o ulterior nivel reúnen las circunstancias del
  art. 42 del Código de Comercio con la entidad directamente participada y formulan estados
  contables consolidados. -/
  lasFilialesEstanEnElGrupoYConsolidan : Bool := false
  /-- [LIS 21.1.a), párrafo 4.º] Se acredita que los dividendos percibidos se han integrado en la base
  imponible de la entidad participada sin tener derecho a un régimen de exención o de deducción por
  doble imposición. -/
  seAcreditaQueLasRentasSeIntegraronSinExencionEnLaParticipada : Bool := false
  /-- [LIS 21.1.b)] La entidad participada no es residente en territorio español. -/
  esEntidadNoResidente : Bool := false
  /-- [LIS 21.1.b)] Datos de la tributación en el extranjero. -/
  tributacionEnElExtranjero : DatosDeTributacionEnElExtranjero := {}
  /-- [LIS 21.1, párrafo final] La distribución genera un gasto fiscalmente deducible en la entidad
  pagadora. -/
  laDistribucionGeneraUnGastoFiscalmenteDeducibleEnLaEntidadPagadora : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 21.1] ¿Está exento el dividendo o la participación en beneficios? Se exige el porcentaje de
participación —directa o indirecta— del 5 por ciento, o el valor de adquisición del régimen
transitorio; la posesión ininterrumpida durante el año anterior o el tiempo posterior que complete
el plazo; en las entidades no residentes, la tributación mínima del 10 por ciento nominal o el
convenio con cláusula de intercambio de información; y, cuando la participada obtiene más del 70 por
ciento de sus ingresos de dividendos o rentas de la transmisión de valores, que la participación
indirecta cumpla el porcentaje, salvo que las filiales estén en el grupo y consoliden o que se
acredite la integración sin exención en la participada. No hay exención cuando la distribución
genera un gasto fiscalmente deducible en la entidad pagadora. -/
def estaExentoElDividendo (d : DatosDelDividendo) : Bool :=
  cumpleElRequisitoDeParticipacion d.participacion d.datosTransitorios &&
    cumpleElRequisitoDePosesion d.mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio
      d.mesesQueSeMantieneConPosterioridad &&
    (!d.esEntidadNoResidente || cumpleElRequisitoDeTributacion d.tributacionEnElExtranjero) &&
    (!seExigeParticipacionIndirecta d.rentasDeValoresDeLaParticipada d.ingresosTotalesDeLaParticipada ||
      participacionMinimaDelApartado1 ≤ d.participacionIndirecta || d.lasFilialesEstanEnElGrupoYConsolidan ||
        d.seAcreditaQueLasRentasSeIntegraronSinExencionEnLaParticipada) &&
    esExentoElDividendo d.laDistribucionGeneraUnGastoFiscalmenteDeducibleEnLaEntidadPagadora

example : cumpleElRequisitoDePosesion 12 0 = true := by decide
example : cumpleElRequisitoDePosesion 11 1 = true := by decide
example : cumpleElRequisitoDePosesion 11 0 = false := by decide
example : cumpleElRequisitoDeParticipacion 500 = true := by decide
example : cumpleElRequisitoDeParticipacion 499 = false := by decide
example : seExigeParticipacionIndirecta 700000 1000000 = false := by decide
example : seExigeParticipacionIndirecta 700001 1000000 = true := by decide
example : cumpleElRequisitoDeTributacion { tipoNominalDelImpuesto := 1000 } = true := by decide
example : cumpleElRequisitoDeTributacion { tipoNominalDelImpuesto := 999 } = false := by decide
example :
    cumpleElRequisitoDeTributacion
      { tipoNominalDelImpuesto := 0,
        residenteEnUnPaisConConvenioConClausulaDeIntercambioDeInformacion := true } = true := by decide
example :
    cumpleElRequisitoDeTributacion
      { tipoNominalDelImpuesto := 1000,
        situadaEnUnPaisOTerritorioCalificadoComoParaisoFiscal := true } = false := by decide
example :
    cumpleElRequisitoDeTributacion
      { tipoNominalDelImpuesto := 1000, situadaEnUnPaisOTerritorioCalificadoComoParaisoFiscal := true,
        esEstadoMiembroDeLaUnionEuropea := true,
        acreditaMotivosEconomicosValidosYRealizaActividadesEconomicas := true } = true := by decide
example : reservaAfectada true = .laDesignadaEnElAcuerdoSocial := by decide
example : reservaAfectada false = .lasUltimasCantidadesAbonadasALasReservas := by decide
example :
    estaExentoElDividendo
      { participacion := 500, mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12 } = true := by decide
example :
    estaExentoElDividendo
      { participacion := 499, mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12 } = false := by decide
example :
    estaExentoElDividendo
      { participacion := 500, mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 6,
        mesesQueSeMantieneConPosterioridad := 6 } = true := by decide
example :
    estaExentoElDividendo
      { participacion := 500, mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12,
        laDistribucionGeneraUnGastoFiscalmenteDeducibleEnLaEntidadPagadora := true } = false := by decide
example :
    estaExentoElDividendo
      { participacion := 500, mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12,
        esEntidadNoResidente := true, tributacionEnElExtranjero := { tipoNominalDelImpuesto := 999 } } =
      false := by decide
example :
    estaExentoElDividendo
      { participacion := 500, mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12,
        esEntidadNoResidente := true, tributacionEnElExtranjero := { tipoNominalDelImpuesto := 1000 } } =
      true := by decide

/-- [LIS 21.1.a)] El 5 por ciento exacto abre la exención: el precepto exige una participación «al
menos» de ese porcentaje. -/
theorem el5PorCientoBasta (m : Nat) :
    cumpleElRequisitoDeParticipacion 500
      { adquiridaEnUnPeriodoIniciadoAntesDel1DeEneroDe2021 := false, valorDeAdquisicion := 0,
        anioDeInicioDelPeriodoImpositivo := m } = true := by
  simp [cumpleElRequisitoDeParticipacion, participacionMinimaDelApartado1]

/-- [LIS 21.1.a)] Por debajo del 5 por ciento y sin el régimen transitorio no hay exención, por alto que
sea el valor de adquisición: el umbral alternativo de 20 millones de euros ya no está en el apartado
1. -/
theorem elValorDeAdquisicionNoSustituyeAl5PorCientoFueraDelRegimenTransitorio :
    cumpleElRequisitoDeParticipacion 300
        { adquiridaEnUnPeriodoIniciadoAntesDel1DeEneroDe2021 := false, valorDeAdquisicion := euros 30000000,
          anioDeInicioDelPeriodoImpositivo := 2022 } = false := by
  simp [cumpleElRequisitoDeParticipacion, participacionMinimaDelApartado1,
    seAplicaElRegimenDeLaDisposicionTransitoriaCuadragesima]

/-- [LIS DT40] El régimen transitorio exige que la participación se adquiriera antes de 2021, que su
valor de adquisición supere 20 millones de euros y que el período impositivo se inicie dentro de los
años 2021 a 2025. -/
theorem elRegimenTransitorioSoloAlcanzaA2021a2025 :
    seAplicaElRegimenDeLaDisposicionTransitoriaCuadragesima
        { adquiridaEnUnPeriodoIniciadoAntesDel1DeEneroDe2021 := true, valorDeAdquisicion := euros 30000000,
          anioDeInicioDelPeriodoImpositivo := 2026 } = false := by
  simp [seAplicaElRegimenDeLaDisposicionTransitoriaCuadragesima]

/-- [LIS 21.1.a)] La posesión de once meses antes del día en que es exigible el beneficio y uno después
completa el plazo de un año. -/
theorem losOnceMasUnoCompletanElAnio : cumpleElRequisitoDePosesion 11 1 = true := rfl

/-- [LIS 21.1.a)] Once meses de posesión sin completar después el plazo no bastan. -/
theorem losOnceMesesSinCompletarNoBastan : cumpleElRequisitoDePosesion 11 0 = false := rfl

/-- [LIS 21.1, párrafo final] El dividendo cuya distribución genera un gasto fiscalmente deducible en la
entidad pagadora no está exento, aunque se cumplan todos los demás requisitos. -/
theorem elDividendoConGastoDeducibleEnLaPagadoraNoEstaExento (d : DatosDelDividendo)
    (h : d.laDistribucionGeneraUnGastoFiscalmenteDeducibleEnLaEntidadPagadora = true) :
    estaExentoElDividendo d = false := by
  simp [estaExentoElDividendo, esExentoElDividendo, h]

/-- [LIS 21.1.b)] La entidad no residente que no alcanza el tipo nominal del 10 por ciento ni reside en
un país con convenio dotado de cláusula de intercambio de información no cumple el requisito de
tributación. -/
theorem laNoResidenteSinEl10PorCientoNiConvenioNoCumple (d : DatosDeTributacionEnElExtranjero)
    (hp : d.situadaEnUnPaisOTerritorioCalificadoComoParaisoFiscal = false)
    (hc : d.residenteEnUnPaisConConvenioConClausulaDeIntercambioDeInformacion = false)
    (ht : d.tipoNominalDelImpuesto < tipoNominalMinimoDelImpuestoExtranjero) :
    cumpleElRequisitoDeTributacion d = false := by
  have h10 : ¬ (tipoNominalMinimoDelImpuestoExtranjero ≤ d.tipoNominalDelImpuesto) := Nat.not_le.mpr ht
  simp [cumpleElRequisitoDeTributacion, hp, hc, h10]

/-- [LIS 21.1.b)] El convenio con cláusula de intercambio de información hace innecesario comprobar el
tipo nominal: el requisito se entiende cumplido. -/
theorem elConvenioConIntercambioCumpleElRequisito :
    cumpleElRequisitoDeTributacion
        { sujetaYNoExenta := false, tipoNominalDelImpuesto := 0,
          residenteEnUnPaisConConvenioConClausulaDeIntercambioDeInformacion := true } = true := rfl

/-- [LIS 21.1.b), párrafo 4.º] El paraíso fiscal excluye el requisito en todo caso, salvo que sea un
Estado miembro de la Unión Europea y se acrediten los motivos económicos válidos y la realización de
actividades económicas. -/
theorem elParaisoFiscalNoCumpleElRequisito (d : DatosDeTributacionEnElExtranjero)
    (hp : d.situadaEnUnPaisOTerritorioCalificadoComoParaisoFiscal = true)
    (he : d.esEstadoMiembroDeLaUnionEuropea = false ∨
      d.acreditaMotivosEconomicosValidosYRealizaActividadesEconomicas = false) :
    cumpleElRequisitoDeTributacion d = false := by
  rcases he with he | ha
  · simp [cumpleElRequisitoDeTributacion, hp, he]
  · simp [cumpleElRequisitoDeTributacion, hp, ha]

/-- [LIS 21.1.a), párrafo 3.º] El 70 por ciento exacto de ingresos de la participada no exige
participación indirecta: el precepto dice «en más del 70 por ciento». -/
theorem el70PorCientoExactoNoExigeParticipacionIndirecta :
    seExigeParticipacionIndirecta 700000 1000000 = false := rfl

/-- [LIS 21.1, párrafo final] La distribución de reservas se imputa a la reserva designada en el acuerdo
social y, en su defecto, a las últimas cantidades abonadas a las reservas. -/
theorem sinDesignacionSocialSeAplicanLasUltimasCantidadesAbonadas :
    reservaAfectada false = .lasUltimasCantidadesAbonadasALasReservas := rfl

/-- [LIS 21.2.2.º] ¿Están exentos los intereses de un préstamo participativo otorgado por una entidad
del mismo grupo? Sí, salvo que generen un gasto fiscalmente deducible en la entidad pagadora. -/
def estanExentosLosInteresesDelPrestamoParticipativo (otorgadoPorUnaEntidadDelMismoGrupo : Bool)
    (generaUnGastoFiscalmenteDeducibleEnLaEntidadPagadora : Bool) : Bool :=
  otorgadoPorUnaEntidadDelMismoGrupo && !generaUnGastoFiscalmenteDeducibleEnLaEntidadPagadora

/-- [LIS 21.2.1.º] Tienen la consideración de dividendos o participaciones en beneficios los derivados
de los valores representativos del capital o de los fondos propios de entidades, con independencia
de su consideración contable: la consideración contable no altera la calificación. -/
def esDividendoConIndependenciaDeSuConsideracionContable (derivaDeValoresRepresentativosDelCapitalOFondosPropios :
    Bool) (_seRegistraComoDividendo : Bool) : Bool :=
  derivaDeValoresRepresentativosDelCapitalOFondosPropios

example : esDividendoConIndependenciaDeSuConsideracionContable true false = true := by decide
example : esDividendoConIndependenciaDeSuConsideracionContable true true = true := by decide
example : esDividendoConIndependenciaDeSuConsideracionContable false true = false := by decide

/-- [LIS 21.2.1.º] Los dividendos se califican por derivar de valores representativos del capital o de
los fondos propios, con independencia de su consideración contable: el registro contable no altera
la calificación. -/
theorem laConsideracionContableNoAlteraLaCalificacionDelDividendo (registro : Bool) :
    esDividendoConIndependenciaDeSuConsideracionContable true registro =
      esDividendoConIndependenciaDeSuConsideracionContable true (!registro) := rfl

/-- [LIS 21.2.3.º] Datos de la entidad receptora del importe que debe entregarse a otra entidad con
ocasión de un contrato que verse sobre los valores de los que procede el dividendo. -/
structure DatosDelReceptorDelDividendo where
  /-- [LIS 21.2.3.º.a)] Conserva el registro contable de dichos valores. -/
  conservaElRegistroContableDeLosValores : Bool := false
  /-- [LIS 21.2.3.º.b)] Prueba que el dividendo ha sido percibido por la otra entidad contratante o por
  una entidad del mismo grupo. -/
  pruebaQueElDividendoLoPercibioLaOtraEntidadOtraDelGrupo : Bool := false
  /-- [LIS 21.2.3.º.c)] Se cumplen las condiciones establecidas en el párrafo anterior para la
  aplicación de la exención. -/
  seCumplenLasCondicionesDelParrafoAnterior : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 21.2.3.º] ¿Puede la entidad receptora aplicar la exención del apartado 1? Se exigen
conjuntamente los tres requisitos de las letras a), b) y c). -/
def puedeAplicarLaExencionLaEntidadReceptora (d : DatosDelReceptorDelDividendo) : Bool :=
  d.conservaElRegistroContableDeLosValores && d.pruebaQueElDividendoLoPercibioLaOtraEntidadOtraDelGrupo &&
    d.seCumplenLasCondicionesDelParrafoAnterior

/-- [LIS 21.2.3.º] ¿Está exento el dividendo percibido por la entidad que debe entregar su importe a
otra con ocasión de un contrato que verse sobre los valores de los que procede, registrando un gasto
al efecto? No: la exención se traslada a la entidad receptora del importe. -/
def estaExentoElDividendoQueDebeEntregarse
    (debeEntregarseAOtraEntidadConOcasionDeUnContratoSobreLosValores : Bool) : Bool :=
  !debeEntregarseAOtraEntidadConOcasionDeUnContratoSobreLosValores

example : estanExentosLosInteresesDelPrestamoParticipativo true false = true := by decide
example : estanExentosLosInteresesDelPrestamoParticipativo true true = false := by decide
example : estanExentosLosInteresesDelPrestamoParticipativo false false = false := by decide
example : estaExentoElDividendoQueDebeEntregarse true = false := by decide
example :
    puedeAplicarLaExencionLaEntidadReceptora
      { conservaElRegistroContableDeLosValores := true,
        pruebaQueElDividendoLoPercibioLaOtraEntidadOtraDelGrupo := true,
        seCumplenLasCondicionesDelParrafoAnterior := true } = true := by decide
example :
    puedeAplicarLaExencionLaEntidadReceptora
      { conservaElRegistroContableDeLosValores := true,
        pruebaQueElDividendoLoPercibioLaOtraEntidadOtraDelGrupo := false,
        seCumplenLasCondicionesDelParrafoAnterior := true } = false := by decide

/-- [LIS 21.2.2.º] Los intereses de préstamos participativos de entidades del mismo grupo están exentos,
salvo que generen un gasto fiscalmente deducible en la pagadora. -/
theorem losInteresesDelPrestamoParticipativoDelGrupoEstanExentos :
    estanExentosLosInteresesDelPrestamoParticipativo true false = true := rfl

/-- [LIS 21.2.3.º] Faltando uno de los tres requisitos, la entidad receptora del importe no puede
aplicar la exención. -/
theorem sinPruebaDeLaPercepcionNoHayExencionParaElReceptor (a c : Bool) :
    puedeAplicarLaExencionLaEntidadReceptora
        { conservaElRegistroContableDeLosValores := a,
          pruebaQueElDividendoLoPercibioLaOtraEntidadOtraDelGrupo := false,
          seCumplenLasCondicionesDelParrafoAnterior := c } = false := by
  simp [puedeAplicarLaExencionLaEntidadReceptora]

/-- [LIS 21.3] Supuestos a los que se aplica el mismo régimen que a la renta positiva obtenida en la
transmisión de la participación. -/
inductive SupuestoDelApartado3 where
  /-- [LIS 21.3, párrafo 1.º] Transmisión de la participación en una entidad. -/
  | transmisionDeLaParticipacion
  /-- [LIS 21.3, párrafo 1.º] Liquidación de la entidad. -/
  | liquidacionDeLaEntidad
  /-- [LIS 21.3, párrafo 1.º] Separación del socio. -/
  | separacionDelSocio
  /-- [LIS 21.3, párrafo 1.º] Fusión. -/
  | fusion
  /-- [LIS 21.3, párrafo 1.º] Escisión total o parcial. -/
  | escisionTotalOParcial
  /-- [LIS 21.3, párrafo 1.º] Reducción de capital. -/
  | reduccionDeCapital
  /-- [LIS 21.3, párrafo 1.º] Aportación no dineraria. -/
  | aportacionNoDineraria
  /-- [LIS 21.3, párrafo 1.º] Cesión global de activo y pasivo. -/
  | cesionGlobalDeActivoYPasivo
  deriving Repr, DecidableEq

/-- [LIS 21.3, párrafo 1.º] ¿Se aplica a este supuesto el régimen de la renta positiva obtenida en la
transmisión? El precepto lo extiende expresamente a los ocho supuestos. -/
def tieneElMismoRegimenQueLaTransmision : SupuestoDelApartado3 → Bool
  | .transmisionDeLaParticipacion => true
  | .liquidacionDeLaEntidad => true
  | .separacionDelSocio => true
  | .fusion => true
  | .escisionTotalOParcial => true
  | .reduccionDeCapital => true
  | .aportacionNoDineraria => true
  | .cesionGlobalDeActivoYPasivo => true

/-- [LIS 21.3] Renta positiva exenta en los supuestos del apartado 3: la renta positiva obtenida queda
exenta cuando se cumplen los requisitos del apartado 1. -/
def rentaExentaDelApartado3 (s : SupuestoDelApartado3) (rentaPositiva : Centimos)
    (cumpleLosRequisitosDelApartado1 : Bool) : Centimos :=
  if tieneElMismoRegimenQueLaTransmision s && cumpleLosRequisitosDelApartado1 then rentaPositiva else 0

/-- [LIS 21.3, párrafo 2.º, y 21.6.a)] ¿Se cumple el requisito del porcentaje de participación en la
transmisión? El apartado 3 lo exige el día en que se produzca la transmisión; el art. 21.6.a) lo
entiende cumplido cuando se alcanzó en algún momento durante el año anterior, relajación que el
criterio del módulo extiende o no a la renta positiva. -/
def cumpleElRequisitoDelPorcentajeEnLaTransmision (participacionElDiaDeLaTransmision : PuntosBasicos)
    (alcanzadaEnAlgunMomentoDelAnioAnterior esRentaNegativa : Bool) (c : Criterios := {}) : Bool :=
  participacionMinimaDelApartado1 ≤ participacionElDiaDeLaTransmision ||
    ((esRentaNegativa || c.laRelajacionDel21_6TambienEximeLaRentaPositiva) &&
      alcanzadaEnAlgunMomentoDelAnioAnterior)

/-- [LIS 21.3] Renta positiva exenta de la transmisión de la participación: la comprobación del
porcentaje en el momento de la transmisión, según el criterio del módulo, y la de los demás
requisitos del apartado 1. -/
def rentaExentaDeLaTransmision (rentaPositiva : Centimos) (participacionElDiaDeLaTransmision : PuntosBasicos)
    (alcanzadaEnAlgunMomentoDelAnioAnterior cumpleLosDemasRequisitosDelApartado1 : Bool)
    (c : Criterios := {}) : Centimos :=
  if cumpleElRequisitoDelPorcentajeEnLaTransmision participacionElDiaDeLaTransmision
        alcanzadaEnAlgunMomentoDelAnioAnterior false c && cumpleLosDemasRequisitosDelApartado1 then
    rentaPositiva
  else 0

/-- [LIS 21.3, párrafo 4.º, letra b)] Parte de la renta exenta cuando el requisito de la letra b) del
apartado 1 solo se cumple en algunos ejercicios: la que proporcionalmente se corresponda con la
tenencia en los ejercicios en que se cumplió, entendiéndose la renta generada de forma lineal salvo
prueba en contrario. -/
def rentaExentaProporcionalAlTiempoDeTenencia (renta : Centimos) (ejerciciosEnQueSeCumple : Nat)
    (ejerciciosDeTenencia : Nat) : Centimos :=
  renta * ejerciciosEnQueSeCumple / ejerciciosDeTenencia

/-- [LIS 21.3, párrafo 3.º] ¿Procede prorratear la exención? Solo cuando el requisito de la letra b) del
apartado 1 no se haya cumplido en alguno o algunos de los ejercicios de tenencia de la
participación. -/
def procedeElProrrateo (seCumpleElRequisitoDeLaLetraBEnTodosLosEjercicios : Bool) : Bool :=
  !seCumpleElRequisitoDeLaLetraBEnTodosLosEjercicios

example : tieneElMismoRegimenQueLaTransmision .cesionGlobalDeActivoYPasivo = true := by decide
example : tieneElMismoRegimenQueLaTransmision .liquidacionDeLaEntidad = true := by decide
example :
    rentaExentaDelApartado3 .transmisionDeLaParticipacion (euros 1000) true = euros 1000 := by decide
example : rentaExentaDelApartado3 .separacionDelSocio (euros 1000) false = 0 := by decide
example : cumpleElRequisitoDelPorcentajeEnLaTransmision 500 false false = true := by decide
example : cumpleElRequisitoDelPorcentajeEnLaTransmision 400 false false = false := by decide
example : cumpleElRequisitoDelPorcentajeEnLaTransmision 400 true true = true := by decide
example : cumpleElRequisitoDelPorcentajeEnLaTransmision 400 true false = false := by decide
example : rentaExentaDeLaTransmision (euros 1000) 500 false true = euros 1000 := by decide
example : rentaExentaDeLaTransmision (euros 1000) 400 false true = 0 := by decide
example : rentaExentaProporcionalAlTiempoDeTenencia (euros 1000) 2 4 = euros 500 := by decide
example : procedeElProrrateo false = true := by decide
example : procedeElProrrateo true = false := by decide

/-- [LIS 21.3, párrafo 1.º] El régimen de la renta positiva de la transmisión se aplica a todos y cada
uno de los supuestos del apartado 3, sin excepción. -/
theorem todosLosSupuestosDelApartado3TienenElMismoRegimen (s : SupuestoDelApartado3) :
    tieneElMismoRegimenQueLaTransmision s = true := by
  cases s <;> rfl

/-- [LIS 21.6.a)] La relajación del porcentaje rige en todo caso para la renta negativa: alcanzado el
porcentaje en algún momento del año anterior, el requisito se entiende cumplido con cualquier
criterio del módulo. -/
theorem laRelajacionDelPorcentajeValeSiempreParaLaRentaNegativa (c : Criterios) (p : PuntosBasicos) :
    cumpleElRequisitoDelPorcentajeEnLaTransmision p true true c = true := by
  simp [cumpleElRequisitoDelPorcentajeEnLaTransmision]

/-- [LIS 21.3, párrafo 2.º] Con la lectura por defecto, el porcentaje alcanzado solo durante el año
anterior no exime la renta positiva: el apartado 3 lo exige el día de la transmisión. -/
theorem porDefectoElPorcentajeDelAnioAnteriorNoEximeLaRentaPositiva :
    rentaExentaDeLaTransmision (euros 1000) 400 true true = 0 := by
  simp [rentaExentaDeLaTransmision, cumpleElRequisitoDelPorcentajeEnLaTransmision,
    participacionMinimaDelApartado1]

/-- [LIS 21.6.a)] Si se lee que la relajación del apartado 6 alcanza también a la renta positiva, el
mismo supuesto queda exento: la bifurcación del módulo cambia el resultado. -/
theorem conLaRelajacionLaRentaPositivaTambienEstaExenta :
    rentaExentaDeLaTransmision (euros 1000) 400 true true
        { laRelajacionDel21_6TambienEximeLaRentaPositiva := true } = euros 1000 := by
  simp [rentaExentaDeLaTransmision, cumpleElRequisitoDelPorcentajeEnLaTransmision]

/-- [LIS 21.3] Sin cumplir los requisitos del apartado 1 no hay renta exenta en ninguno de los supuestos
del apartado 3. -/
theorem sinLosRequisitosDelApartado1NoHayRentaExenta (s : SupuestoDelApartado3) (r : Centimos) :
    rentaExentaDelApartado3 s r false = 0 := by
  simp [rentaExentaDelApartado3]

/-- [LIS 21.3, párrafo 4.º, letra b)] Si el requisito de la letra b) del apartado 1 se cumple en todos
los ejercicios de tenencia, la renta exenta es la totalidad. -/
theorem conTodosLosEjerciciosCumpliendoLaRentaEsIntegra (r n : Nat) (hn : 0 < n) :
    rentaExentaProporcionalAlTiempoDeTenencia r n n = r := by
  unfold rentaExentaProporcionalAlTiempoDeTenencia
  exact Nat.mul_div_cancel r hn

/-- [LIS 21.3, párrafo 4.º, letra b)] Si el requisito no se cumple en ningún ejercicio, no hay parte
exenta. -/
theorem sinNingunEjercicioCumpliendoNoHayRentaExenta (r n : Nat) :
    rentaExentaProporcionalAlTiempoDeTenencia r 0 n = 0 := by
  simp [rentaExentaProporcionalAlTiempoDeTenencia]

/-- [LIS 21.4.a)] ¿Se aplica la exención del apartado 3 a la renta diferida en la entidad transmitente
como consecuencia de la operación de aportación? No, salvo que se acredite que la entidad adquirente
ha integrado esa renta en su base imponible. -/
def seAplicaLaExencionALaRentaDiferida (seAcreditaQueLaEntidadAdquirenteIntegroLaRenta : Bool) : Bool :=
  seAcreditaQueLaEntidadAdquirenteIntegroLaRenta

/-- [LIS 21.4.b)] Años posteriores a la aportación durante los que la transmisión de las participaciones
recibidas impide la exención de la diferencia. -/
def aniosDelPlazoDelApartado4 : Nat := 2

/-- [LIS 21.4.b)] ¿Se transmite la participación dentro de los dos años posteriores a la fecha en que se
realizó la aportación? -/
def seTransmiteDentroDelPlazoDelApartado4 (aniosTranscurridosDesdeLaAportacion : Nat) : Bool :=
  aniosTranscurridosDesdeLaAportacion ≤ aniosDelPlazoDelApartado4

/-- [LIS 21.4.b)] ¿Se aplica la exención a la diferencia positiva entre el valor fiscal de las
participaciones recibidas y el valor de mercado en el momento de su adquisición? No cuando las
participaciones se transmiten en los dos años posteriores a la aportación, salvo que se acredite que
las personas físicas han transmitido su participación en la entidad durante ese plazo. -/
def seAplicaLaExencionALaDiferenciaDeLaAportacionNoDineraria
    (seTransmiteEnLosDosAniosPosterioresALaAportacion : Bool)
    (lasPersonasFisicasHanTransmitidoSuParticipacionEnElPlazo : Bool) : Bool :=
  !seTransmiteEnLosDosAniosPosterioresALaAportacion || lasPersonasFisicasHanTransmitidoSuParticipacionEnElPlazo

example : seTransmiteDentroDelPlazoDelApartado4 2 = true := by decide
example : seTransmiteDentroDelPlazoDelApartado4 3 = false := by decide
example : seAplicaLaExencionALaRentaDiferida false = false := by decide
example : seAplicaLaExencionALaRentaDiferida true = true := by decide
example : seAplicaLaExencionALaDiferenciaDeLaAportacionNoDineraria false false = true := by decide
example : seAplicaLaExencionALaDiferenciaDeLaAportacionNoDineraria true false = false := by decide
example : seAplicaLaExencionALaDiferenciaDeLaAportacionNoDineraria true true = true := by decide

/-- [LIS 21.4.a)] La renta diferida en la transmitente como consecuencia de la aportación no está exenta
mientras no se acredite su integración por la adquirente. -/
theorem laRentaDiferidaNoEstaExentaSinAcreditarLaIntegracion :
    seAplicaLaExencionALaRentaDiferida false = false := rfl

/-- [LIS 21.4.b)] La transmisión de las participaciones en los dos años posteriores a la aportación
impide la exención de la diferencia, salvo que las personas físicas hayan transmitido su
participación en ese plazo. -/
theorem laTransmisionEnLosDosAniosImpedeLaExencionSalvoTransmisionDeLaPersonaFisica :
    seAplicaLaExencionALaDiferenciaDeLaAportacionNoDineraria true false = false := rfl

/-- [LIS 21.5] Causas por las que no se aplica la exención del apartado 3. -/
inductive CausaDeExclusionDeLaExencion where
  /-- Ninguna de las causas del apartado 5. -/
  | ninguna
  /-- [LIS 21.5.a)] La participación es en una entidad patrimonial en los términos del art. 5.2. -/
  | entidadPatrimonial
  /-- [LIS 21.5.b)] La participación es en una agrupación de interés económico española o europea.
  -/
  | agrupacionDeInteresEconomico
  /-- [LIS 21.5.c)] La participación es en una entidad del art. 100 en la que al menos el 15 por ciento
  de sus rentas queda sometido al régimen de transparencia fiscal internacional. -/
  | entidadDelArticulo100
  deriving Repr, DecidableEq

/-- [LIS 21.5.c)] Porcentaje de rentas sometidas al régimen de transparencia fiscal internacional a
partir del cual no se aplica la exención: al menos el 15 por ciento. -/
def porcentajeDeRentasEnTransparenciaQueExcluyeLaExencion : Porcentaje := 15

/-- [LIS 21.5] ¿Queda excluida la renta de la exención del apartado 3? La entidad patrimonial y la
agrupación de interés económico quedan excluidas siempre; la entidad del art. 100, solo si al menos
el 15 por ciento de sus rentas queda sometido al régimen de transparencia fiscal internacional. -/
def estaExcluidaDelApartado3 (c : CausaDeExclusionDeLaExencion)
    (porcentajeDeRentasEnTransparencia : Porcentaje) : Bool :=
  match c with
  | .ninguna => false
  | .entidadPatrimonial => true
  | .agrupacionDeInteresEconomico => true
  | .entidadDelArticulo100 => porcentajeDeRentasEnTransparenciaQueExcluyeLaExencion ≤ porcentajeDeRentasEnTransparencia

/-- [LIS 21.5.a) y b)] Renta exenta de una entidad patrimonial o de una agrupación de interés económico:
la parte que se corresponda con un incremento de beneficios no distribuidos generados por la entidad
participada durante el tiempo de tenencia de la participación. -/
def rentaExentaDeLaEntidadExcluida (renta incrementoDeBeneficiosNoDistribuidos : Centimos) : Centimos :=
  minCentimos renta incrementoDeBeneficiosNoDistribuidos

/-- [LIS 21.5, párrafo 3.º] ¿Se prorratea la exclusión cuando las circunstancias de las letras a) o c)
solo se cumplen en algunos períodos impositivos de tenencia? Sí, en la parte proporcional a esos
períodos. -/
def rentaExcluidaProporcionalALosPeriodos (renta : Centimos) (periodosConLaCircunstancia : Nat)
    (periodosDeTenencia : Nat) : Centimos :=
  renta * periodosConLaCircunstancia / periodosDeTenencia

example : estaExcluidaDelApartado3 .ninguna 0 = false := by decide
example : estaExcluidaDelApartado3 .entidadPatrimonial 0 = true := by decide
example : estaExcluidaDelApartado3 .agrupacionDeInteresEconomico 0 = true := by decide
example : estaExcluidaDelApartado3 .entidadDelArticulo100 15 = true := by decide
example : estaExcluidaDelApartado3 .entidadDelArticulo100 14 = false := by decide
example : rentaExentaDeLaEntidadExcluida (euros 1000) (euros 400) = euros 400 := by decide
example : rentaExentaDeLaEntidadExcluida (euros 400) (euros 1000) = euros 400 := by decide
example : rentaExcluidaProporcionalALosPeriodos (euros 1000) 1 4 = euros 250 := by decide

/-- [LIS 21.5.a) y b)] De una entidad patrimonial o de una agrupación de interés económico solo está
exenta la parte de la renta que se corresponda con el incremento de beneficios no distribuidos: la
exención nunca supera ese incremento. -/
theorem laExencionDeLaEntidadExcluidaNoSuperaElIncremento (renta incremento : Centimos) :
    rentaExentaDeLaEntidadExcluida renta incremento ≤ incremento :=
  minCentimos_le_der renta incremento

/-- [LIS 21.5.c)] La entidad del art. 100 queda excluida de la exención cuando al menos el 15 por ciento
de sus rentas queda sometido al régimen de transparencia fiscal internacional. -/
theorem el15PorCientoDeRentasEnTransparenciaExcluyeLaExencion :
    estaExcluidaDelApartado3 .entidadDelArticulo100 15 = true := rfl

/-- [LIS 21.6] Datos de la renta negativa derivada de la transmisión de una participación. -/
structure DatosDeLaRentaNegativa where
  /-- [LIS 21.6.a)] Se cumplen los requisitos del apartado 3. -/
  cumpleLosRequisitosDelApartado3 : Bool := false
  /-- [LIS 21.6.a)] El porcentaje de participación se alcanzó en algún momento durante el año anterior
  al día en que se produce la transmisión. -/
  porcentajeAlcanzadoEnAlgunMomentoDelAnioAnterior : Bool := false
  /-- [LIS 21.6.b)] Participación en el capital o en los fondos propios de entidades no residentes que
  no cumple el requisito de la letra b) del apartado 1. -/
  esEntidadNoResidenteSinElRequisitoDeLaLetraB : Bool := false
  /-- [LIS 21.6, párrafo 2.º] Los requisitos se cumplen parcialmente. -/
  seCumplenParcialmenteLosRequisitos : Bool := false
  /-- [LIS 21.6, párrafo 2.º] Porcentaje en que se cumplen, en puntos básicos. -/
  porcentajeDeCumplimiento : PuntosBasicos := 0
  deriving Repr, DecidableEq

/-- [LIS 21.6] ¿Hay renta negativa que no se integra en la base imponible? Sí cuando se cumplen los
requisitos del apartado 3 —con el porcentaje de participación alcanzado en algún momento del año
anterior— o cuando la participación es en una entidad no residente que no cumple el requisito de la
letra b) del apartado 1. -/
def noSeIntegraLaRentaNegativa (d : DatosDeLaRentaNegativa) : Bool :=
  d.cumpleLosRequisitosDelApartado3 || d.porcentajeAlcanzadoEnAlgunMomentoDelAnioAnterior ||
    d.esEntidadNoResidenteSinElRequisitoDeLaLetraB

/-- [LIS 21.6] Importe de la renta negativa que no se integra en la base imponible: la totalidad cuando
concurre alguna de las circunstancias del apartado, la parte proporcional cuando los requisitos se
cumplen parcialmente y nada cuando no concurre ninguna. -/
def rentaNegativaNoIntegrada (d : DatosDeLaRentaNegativa) (rentaNegativa : Centimos) : Centimos :=
  if noSeIntegraLaRentaNegativa d then rentaNegativa
  else if d.seCumplenParcialmenteLosRequisitos then
    aplicarPuntosBasicos rentaNegativa d.porcentajeDeCumplimiento
  else 0

example :
    noSeIntegraLaRentaNegativa { cumpleLosRequisitosDelApartado3 := true } = true := by decide
example : noSeIntegraLaRentaNegativa {} = false := by decide
example :
    noSeIntegraLaRentaNegativa { porcentajeAlcanzadoEnAlgunMomentoDelAnioAnterior := true } = true := by decide
example :
    noSeIntegraLaRentaNegativa { esEntidadNoResidenteSinElRequisitoDeLaLetraB := true } = true := by decide
example : rentaNegativaNoIntegrada {} (euros 1000) = 0 := by decide
example :
    rentaNegativaNoIntegrada { cumpleLosRequisitosDelApartado3 := true } (euros 1000) = euros 1000 := by decide
example :
    rentaNegativaNoIntegrada { seCumplenParcialmenteLosRequisitos := true, porcentajeDeCumplimiento := 4000 }
        (euros 1000) = euros 400 := by decide

/-- [LIS 21.6.a)] El porcentaje de participación alcanzado en algún momento del año anterior basta para
que la renta negativa no se integre, aunque no se ostente el día de la transmisión: la relajación es
propia del apartado 6. -/
theorem elPorcentajeAlcanzadoDuranteElAnioEvitaLaIntegracion :
    noSeIntegraLaRentaNegativa { porcentajeAlcanzadoEnAlgunMomentoDelAnioAnterior := true } = true := rfl

/-- [LIS 21.6, párrafo 2.º] Con cumplimiento parcial de los requisitos, la renta negativa no integrada
es la parte proporcional. -/
theorem conCumplimientoParcialLaRentaNoIntegradaEsProporcional (r : Centimos) (p : PuntosBasicos) :
    rentaNegativaNoIntegrada { seCumplenParcialmenteLosRequisitos := true, porcentajeDeCumplimiento := p } r =
      aplicarPuntosBasicos r p := by
  have h : noSeIntegraLaRentaNegativa
      { seCumplenParcialmenteLosRequisitos := true, porcentajeDeCumplimiento := p } = false := by
    simp [noSeIntegraLaRentaNegativa]
  simp [rentaNegativaNoIntegrada, h]

/-- [LIS 21.7] Minoración de la renta negativa que se integra: en el importe de la renta positiva
generada en la transmisión precedente a la que se aplicó un régimen de exención o de deducción y en
el de los dividendos recibidos de la participada a partir de 2009 que no minoraron el valor de
adquisición y tuvieron derecho a la exención. -/
def rentaNegativaMinorada (rentaNegativa rentaPositivaDeLaTransmisionPrecedenteConExencion
    dividendosPreviosConDerechoAExencionQueNoMinoraronElValorDeAdquisicion : Centimos) : Centimos :=
  restarTruncado
    (restarTruncado rentaNegativa rentaPositivaDeLaTransmisionPrecedenteConExencion)
    dividendosPreviosConDerechoAExencionQueNoMinoraronElValorDeAdquisicion

example : rentaNegativaMinorada (euros 1000) (euros 300) (euros 200) = euros 500 := by decide
example : rentaNegativaMinorada (euros 1000) (euros 800) (euros 400) = 0 := by decide

/-- [LIS 21.7] Las dos minoraciones del apartado no pueden dejar la renta negativa por debajo de cero:
se aplican con resta truncada. -/
theorem laRentaNegativaMinoradaNoEsNegativa (r a b : Centimos) :
    rentaNegativaMinorada r a b ≤ r := by
  unfold rentaNegativaMinorada restarTruncado
  exact Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-- [LIS 21.7] Cuando la renta positiva precedente y los dividendos previos cubren la renta negativa, no
queda nada que integrar. -/
theorem laMinoracionPuedeAnularLaRentaNegativa (r a b : Centimos) (h : r ≤ a + b) :
    rentaNegativaMinorada r a b = 0 := by
  unfold rentaNegativaMinorada restarTruncado
  have h1 : r - a ≤ b := by
    have : r - a ≤ a + b - a := Nat.sub_le_sub_right h a
    simpa using this
  exact Nat.sub_eq_zero_of_le h1

/-- [LIS 21.8] Años anteriores a la extinción cuyos dividendos minoran la renta negativa deducible.
-/
def aniosDeDividendosQueMinoranLaRentaNegativaPorExtincion : Nat := 10

/-- [LIS 21.8] ¿Se recibió el dividendo dentro de los diez años anteriores a la fecha de la extinción?
-/
def estaDentroDeLosDiezAniosAnteriores (aniosTranscurridosDesdeElDividendo : Nat) : Bool :=
  aniosTranscurridosDesdeElDividendo ≤ aniosDeDividendosQueMinoranLaRentaNegativaPorExtincion

/-- [LIS 21.8] ¿Es fiscalmente deducible la renta negativa generada en caso de extinción de la entidad
participada? No cuando la extinción es consecuencia de una operación de reestructuración. -/
def esDeducibleLaRentaNegativaPorExtincion
    (laExtincionEsConsecuenciaDeUnaOperacionDeReestructuracion : Bool) : Bool :=
  !laExtincionEsConsecuenciaDeUnaOperacionDeReestructuracion

/-- [LIS 21.8] Importe de la renta negativa deducible por extinción, minorado en el importe de los
dividendos recibidos de la participada en los diez años anteriores que no minoraron el valor de
adquisición y tuvieron derecho a la exención o a la deducción por doble imposición. -/
def rentaNegativaDeduciblePorExtincion (rentaNegativa dividendosDeLosDiezAniosAnteriores : Centimos)
    (laExtincionEsConsecuenciaDeUnaOperacionDeReestructuracion : Bool) : Centimos :=
  if laExtincionEsConsecuenciaDeUnaOperacionDeReestructuracion then 0
  else restarTruncado rentaNegativa dividendosDeLosDiezAniosAnteriores

example : estaDentroDeLosDiezAniosAnteriores 10 = true := by decide
example : estaDentroDeLosDiezAniosAnteriores 11 = false := by decide
example : esDeducibleLaRentaNegativaPorExtincion false = true := by decide
example : esDeducibleLaRentaNegativaPorExtincion true = false := by decide
example : rentaNegativaDeduciblePorExtincion (euros 1000) (euros 300) false = euros 700 := by decide
example : rentaNegativaDeduciblePorExtincion (euros 1000) (euros 300) true = 0 := by decide

/-- [LIS 21.8] La renta negativa por extinción no es deducible cuando la extinción es consecuencia de
una operación de reestructuración. -/
theorem laExtincionPorReestructuracionNoEsDeducible (r d : Centimos) :
    rentaNegativaDeduciblePorExtincion r d true = 0 := rfl

/-- [LIS 21.8] Los dividendos de los diez años anteriores minoran la renta negativa deducible por
extinción. -/
theorem losDividendosPreviosMinoranLaRentaNegativaPorExtincion (r d : Centimos) :
    rentaNegativaDeduciblePorExtincion r d false = r - d := by
  simp [rentaNegativaDeduciblePorExtincion, restarTruncado]

/-- [LIS 21.9] Causas por las que no se aplica la exención del artículo. -/
inductive CausaDeNoAplicacionDeLaExencion where
  /-- Ninguna de las del apartado 9. -/
  | ninguna
  /-- [LIS 21.9.a)] Rentas distribuidas por el fondo de regulación de carácter público del mercado
  hipotecario. -/
  | rentasDelFondoDeRegulacionDelMercadoHipotecario
  /-- [LIS 21.9.b)] Rentas obtenidas por agrupaciones de interés económico españolas y europeas y por
  uniones temporales de empresas cuando al menos uno de sus socios tenga la condición de persona
  física. -/
  | rentasDeAgrupacionDeInteresEconomicoOUnionTemporal
  /-- [LIS 21.9.c)] Rentas de fuente extranjera que la entidad integre en su base imponible y por las
  que opte por aplicar la deducción de los arts. 31 o 32. -/
  | rentasDeFuenteExtranjeraConOpcionPorLaDeduccion
  deriving Repr, DecidableEq

/-- [LIS 21.9] Datos del apartado 9. -/
structure DatosDelApartado9 where
  /-- [LIS 21.9] Causa por la que podría no aplicarse la exención. -/
  clase : CausaDeNoAplicacionDeLaExencion := .ninguna
  /-- [LIS 21.9.b)] Al menos uno de los socios de la agrupación o unión temporal tiene la condición de
  persona física. -/
  alMenosUnSocioEsPersonaFisica : Bool := false
  /-- [LIS 21.9.c)] La entidad opta por aplicar la deducción de los arts. 31 o 32. -/
  seOptaPorLaDeduccionDeLosArticulos31o32 : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 21.9] ¿Se aplica la exención del artículo? No a las rentas del fondo de regulación del mercado
hipotecario; no a las de las agrupaciones de interés económico y uniones temporales cuando al menos
un socio sea persona física; y no a las rentas de fuente extranjera por las que se opte por la
deducción de los arts. 31 o 32. -/
def seAplicaLaExencionDelArticulo21 (d : DatosDelApartado9) : Bool :=
  match d.clase with
  | .ninguna => true
  | .rentasDelFondoDeRegulacionDelMercadoHipotecario => false
  | .rentasDeAgrupacionDeInteresEconomicoOUnionTemporal => !d.alMenosUnSocioEsPersonaFisica
  | .rentasDeFuenteExtranjeraConOpcionPorLaDeduccion => !d.seOptaPorLaDeduccionDeLosArticulos31o32

example : seAplicaLaExencionDelArticulo21 {} = true := by decide
example :
    seAplicaLaExencionDelArticulo21 { clase := .rentasDelFondoDeRegulacionDelMercadoHipotecario } = false := by
  decide
example :
    seAplicaLaExencionDelArticulo21
      { clase := .rentasDeAgrupacionDeInteresEconomicoOUnionTemporal } = true := by decide
example :
    seAplicaLaExencionDelArticulo21
      { clase := .rentasDeAgrupacionDeInteresEconomicoOUnionTemporal, alMenosUnSocioEsPersonaFisica := true } =
      false := by decide
example :
    seAplicaLaExencionDelArticulo21
      { clase := .rentasDeFuenteExtranjeraConOpcionPorLaDeduccion,
        seOptaPorLaDeduccionDeLosArticulos31o32 := true } = false := by decide

/-- [LIS 21.9.a)] Las rentas distribuidas por el fondo de regulación de carácter público del mercado
hipotecario no están exentas. -/
theorem lasRentasDelFondoDeRegulacionNoEstanExentas :
    seAplicaLaExencionDelArticulo21 { clase := .rentasDelFondoDeRegulacionDelMercadoHipotecario } = false := rfl

/-- [LIS 21.9.b)] Las rentas de la agrupación de interés económico están exentas solo si ninguno de sus
socios es persona física. -/
theorem laAgrupacionConSocioPersonaFisicaNoEstaExenta (s : List Bool) :
    seAplicaLaExencionDelArticulo21
        { clase := .rentasDeAgrupacionDeInteresEconomicoOUnionTemporal,
          alMenosUnSocioEsPersonaFisica := !s.isEmpty } = !(!s.isEmpty) := by
  simp [seAplicaLaExencionDelArticulo21]

/-- [LIS 21.10] Porcentaje de reducción del importe exento en concepto de gastos de gestión referidos a
las participaciones: el 5 por ciento. -/
def porcentajeDeGastosDeGestion : PuntosBasicos := 500

/-- [LIS 21.10] Importe exento de un dividendo o de una renta positiva: el importe íntegro reducido en
un 5 por ciento en concepto de gastos de gestión, de modo que la exención efectiva es del 95 por
ciento. -/
def importeExentoConGastosDeGestion (renta : Centimos) : Centimos :=
  renta - aplicarPuntosBasicos renta porcentajeDeGastosDeGestion

/-- [LIS 21.11.a)] Cifra de negocios, en el período impositivo inmediato anterior, por debajo de la cual
no se aplica la reducción del apartado 10: 40 millones de euros. -/
def cifraDeNegociosMaximaDeLaEntidadBeneficiaria : Centimos := euros 40000000

/-- [LIS 21.11.b)] Fecha a partir de la cual ha de haberse constituido la entidad que distribuye: el 1
de enero de 2021, con posterioridad. -/
def fechaDeConstitucionMinimaDeLaEntidadQueDistribuye : Fecha := ⟨2021, 1, 1⟩

/-- [LIS 21.11.c)] Número de años inmediatos y sucesivos al de constitución durante los que pueden
percibirse los dividendos. -/
def aniosInmediatosYSucesivosAlDeConstitucion : Nat := 3

/-- [LIS 21.11.a).iii)] Porcentaje de participación previo en otra entidad a partir del cual no se
aplica la excepción: igual o superior al 5 por ciento. -/
def participacionPreviaQueImpideLaExcepcion : PuntosBasicos := 500

/-- [LIS 21.11] Datos de la excepción a la reducción del 5 por ciento. -/
structure DatosDeLaExcepcionDelApartado11 where
  /-- [LIS 21.11.a)] Importe neto de la cifra de negocios del período impositivo inmediato anterior.
  -/
  cifraDeNegociosDelPeriodoImpositivoInmediatoAnterior : Centimos := 0
  /-- [LIS 21.11.a).i)] La entidad beneficiaria tiene la consideración de entidad patrimonial. -/
  esEntidadPatrimonial : Bool := false
  /-- [LIS 21.11.a).ii)] La entidad beneficiaria formaba parte, antes de la constitución de la entidad
  que distribuye, de un grupo de sociedades en el sentido del art. 42 del Código de Comercio. -/
  formabaParteDeUnGrupoAntesDeLaConstitucion : Bool := false
  /-- [LIS 21.11.a).iii)] Porcentaje de participación, directo o indirecto, en otra entidad antes de la
  constitución de la entidad que distribuye. -/
  participacionPreviaEnOtraEntidad : PuntosBasicos := 0
  /-- [LIS 21.11.b)] Fecha de constitución de la entidad que distribuye los dividendos. -/
  fechaDeConstitucionDeLaEntidadQueDistribuye : Fecha := ⟨2021, 1, 1⟩
  /-- [LIS 21.11.b)] Porcentaje del capital o de los fondos propios ostentado de forma directa y desde
  la constitución. -/
  participacionDirectaYDesdeLaConstitucion : PuntosBasicos := 10000
  /-- [LIS 21.11.c)] Año de constitución de la entidad que distribuye. -/
  anioDeConstitucion : Nat := 2021
  /-- [LIS 21.11.c)] Año en que concluye el período impositivo en que se perciben los dividendos. -/
  anioDeConclusionDelPeriodoImpositivo : Nat := 2021
  deriving Repr, DecidableEq

/-- [LIS 21.11] ¿Concurren las tres circunstancias de la excepción a la reducción del 5 por ciento? La
cifra de negocios del período inmediato anterior ha de ser inferior a 40 millones de euros, la
entidad beneficiaria no puede ser patrimonial ni haber formado parte de un grupo antes de la
constitución de la que distribuye ni tener una participación previa del 5 por ciento o superior; los
dividendos han de proceder de una entidad constituida con posterioridad al 1 de enero de 2021 cuyo
capital o fondos propios se ostente de forma directa y desde su constitución; y han de percibirse en
los períodos impositivos que concluyan en los tres años inmediatos y sucesivos al de constitución.
-/
def concurrenLasCircunstanciasDelApartado11 (d : DatosDeLaExcepcionDelApartado11) : Bool :=
  (d.cifraDeNegociosDelPeriodoImpositivoInmediatoAnterior < cifraDeNegociosMaximaDeLaEntidadBeneficiaria) &&
    (!d.esEntidadPatrimonial) && (!d.formabaParteDeUnGrupoAntesDeLaConstitucion) &&
    (d.participacionPreviaEnOtraEntidad < participacionPreviaQueImpideLaExcepcion) &&
    (fechaDeConstitucionMinimaDeLaEntidadQueDistribuye.esAnterior d.fechaDeConstitucionDeLaEntidadQueDistribuye) &&
    (d.participacionDirectaYDesdeLaConstitucion = 10000) &&
    (d.anioDeConstitucion < d.anioDeConclusionDelPeriodoImpositivo) &&
    (d.anioDeConclusionDelPeriodoImpositivo ≤ d.anioDeConstitucion + aniosInmediatosYSucesivosAlDeConstitucion)

/-- [LIS 21.10 y 21.11] Importe exento de un dividendo o participación en beneficios: el íntegro cuando
concurren las circunstancias del apartado 11, y reducido en el 5 por ciento en concepto de gastos de
gestión en los demás casos. -/
def importeExentoDelDividendo (renta : Centimos) (d : DatosDeLaExcepcionDelApartado11) : Centimos :=
  if concurrenLasCircunstanciasDelApartado11 d then renta else importeExentoConGastosDeGestion renta

example : importeExentoConGastosDeGestion (euros 10000) = euros 9500 := by decide
example : importeExentoDelDividendo (euros 10000) {} = euros 9500 := by decide
example :
    importeExentoDelDividendo (euros 10000)
      { fechaDeConstitucionDeLaEntidadQueDistribuye := ⟨2022, 3, 1⟩, anioDeConstitucion := 2022,
        anioDeConclusionDelPeriodoImpositivo := 2023 } = euros 10000 := by decide
example :
    importeExentoDelDividendo (euros 10000)
      { cifraDeNegociosDelPeriodoImpositivoInmediatoAnterior := euros 40000000,
        fechaDeConstitucionDeLaEntidadQueDistribuye := ⟨2022, 3, 1⟩, anioDeConstitucion := 2022,
        anioDeConclusionDelPeriodoImpositivo := 2023 } = euros 9500 := by decide
example :
    importeExentoDelDividendo (euros 10000)
      { fechaDeConstitucionDeLaEntidadQueDistribuye := ⟨2022, 3, 1⟩, anioDeConstitucion := 2022,
        anioDeConclusionDelPeriodoImpositivo := 2025 } = euros 10000 := by decide
example :
    importeExentoDelDividendo (euros 10000)
      { fechaDeConstitucionDeLaEntidadQueDistribuye := ⟨2022, 3, 1⟩, anioDeConstitucion := 2022,
        anioDeConclusionDelPeriodoImpositivo := 2026 } = euros 9500 := by decide

/-- [LIS 21.10] La parte exenta más la reducción por gastos de gestión reproducen el importe íntegro del
dividendo. -/
theorem loExentoMasLosGastosDeGestionSonElImporteIntegro (renta : Centimos) :
    importeExentoConGastosDeGestion renta + aplicarPuntosBasicos renta porcentajeDeGastosDeGestion = renta := by
  unfold importeExentoConGastosDeGestion
  exact Nat.sub_add_cancel (aplicarPuntosBasicos_le_importe renta porcentajeDeGastosDeGestion (by decide))

/-- [LIS 21.10] La reducción del 5 por ciento deja la exención efectiva por debajo del importe íntegro
del dividendo siempre que el 5 por ciento sea una cantidad entera de céntimos, es decir, a partir de
20 céntimos. -/
theorem laReduccionDejaLaExencionPorDebajoDelImporteIntegro (renta : Centimos) (h : 20 ≤ renta) :
    importeExentoConGastosDeGestion renta < renta := by
  have hmul : 10000 ≤ renta * 500 := by
    have := Nat.mul_le_mul_right 500 h
    simpa using this
  have hpos : 0 < aplicarPuntosBasicos renta porcentajeDeGastosDeGestion := by
    unfold aplicarPuntosBasicos porcentajeDeGastosDeGestion
    exact Nat.div_pos hmul (by decide)
  unfold importeExentoConGastosDeGestion
  exact Nat.sub_lt (Nat.lt_of_lt_of_le (by decide : 0 < 20) h) hpos

/-- [LIS 21.11] Cuando concurren las circunstancias del apartado 11, el dividendo está exento
íntegramente: la reducción del 5 por ciento no se aplica. -/
theorem conLaExcepcionDelApartado11ElDividendoEstaExentoIntegramente (renta : Centimos) (d : DatosDeLaExcepcionDelApartado11)
    (h : concurrenLasCircunstanciasDelApartado11 d = true) : importeExentoDelDividendo renta d = renta := by
  simp [importeExentoDelDividendo, h]

/-- [LIS 21.11.a)] La cifra de negocios ha de ser inferior a 40 millones de euros: el importe exacto no
abre la excepción. -/
theorem laCifraDeNegociosDeCuarentaMillonesNoAbreLaExcepcion :
    concurrenLasCircunstanciasDelApartado11
        { cifraDeNegociosDelPeriodoImpositivoInmediatoAnterior := euros 40000000,
          fechaDeConstitucionDeLaEntidadQueDistribuye := ⟨2022, 1, 1⟩, anioDeConstitucion := 2022,
          anioDeConclusionDelPeriodoImpositivo := 2022 } = false := by decide

/-- [LIS 21.11.b)] La entidad que distribuye ha de estar constituida con posterioridad al 1 de enero de
2021: la constituida exactamente ese día no abre la excepción. -/
theorem laConstitucionElPrimeroDeEneroDe2021NoAbreLaExcepcion :
    concurrenLasCircunstanciasDelApartado11
        { fechaDeConstitucionDeLaEntidadQueDistribuye := ⟨2021, 1, 1⟩, anioDeConstitucion := 2021,
          anioDeConclusionDelPeriodoImpositivo := 2022 } = false := by decide

/-- [LIS 21.11.c)] Los dividendos han de percibirse en los tres años inmediatos y sucesivos al de
constitución: el cuarto año ya no abre la excepción. -/
theorem elCuartoAnioYaNoAbreLaExcepcion :
    concurrenLasCircunstanciasDelApartado11
        { fechaDeConstitucionDeLaEntidadQueDistribuye := ⟨2021, 6, 1⟩, anioDeConstitucion := 2021,
          anioDeConclusionDelPeriodoImpositivo := 2025 } = false := by decide

/-! ## Art. 22. Exención de las rentas obtenidas en el extranjero a través de un establecimiento
permanente -/

/-- [LIS 22.1] Tipo nominal mínimo del impuesto de naturaleza idéntica o análoga al que ha de haber
estado sujeta y no exenta la renta del establecimiento permanente: el 10 por ciento, «en los
términos del apartado 1 del artículo anterior». -/
def tipoNominalMinimoDelEstablecimientoPermanente : PuntosBasicos := 1000

/-- [LIS 22.1] ¿Está exenta la renta positiva obtenida en el extranjero a través de un establecimiento
permanente situado fuera del territorio español? Se aplica el requisito de tributación de la letra
b) del apartado 1 del art. 21, al que el apartado remite: sujeción y no exención por un impuesto de
naturaleza idéntica o análoga con tipo nominal de al menos el 10 por ciento, con el convenio dotado
de cláusula de intercambio de información y la exclusión de los paraísos fiscales. -/
def estaExentaLaRentaPositivaDelEstablecimientoPermanente
    (d : DatosDeTributacionEnElExtranjero) : Bool :=
  cumpleElRequisitoDeTributacion d

/-- [LIS 22.1, párrafo 2.º] ¿Se integra en la base imponible la renta negativa obtenida en el extranjero
a través de un establecimiento permanente? No, excepto en el caso de transmisión del mismo o de cese
de su actividad. -/
def seIntegraLaRentaNegativaDelEstablecimientoPermanente
    (hayTransmisionDelEstablecimientoPermanenteOCeseDeSuActividad : Bool) : Bool :=
  hayTransmisionDelEstablecimientoPermanenteOCeseDeSuActividad

/-- [LIS 22.2, párrafo 1.º] ¿Está exenta la renta positiva derivada de la transmisión de un
establecimiento permanente? Sí, cuando respecto del mismo se cumpla el requisito de tributación en
los términos del artículo anterior. -/
def estaExentaLaRentaPositivaDeLaTransmisionDelEstablecimientoPermanente
    (d : DatosDeTributacionEnElExtranjero) : Bool :=
  cumpleElRequisitoDeTributacion d

/-- [LIS 22.2] Importe de la renta negativa derivada de la transmisión de un establecimiento permanente
o del cese de su actividad, minorado en el importe de las rentas positivas netas obtenidas con
anterioridad que hayan tenido derecho a la exención de este artículo o a la deducción del art. 31
procedentes del mismo establecimiento. -/
def rentaNegativaDeLaTransmisionDelEstablecimientoPermanente (rentaNegativa
    rentasPositivasNetasPreviasConExencionODeduccion : Centimos) : Centimos :=
  restarTruncado rentaNegativa rentasPositivasNetasPreviasConExencionODeduccion

/-- [LIS 22.3] Meses que ha de exceder la duración de una obra de construcción, instalación o montaje
para constituir establecimiento permanente. -/
def mesesQueHaDeExcederUnaObraParaSerEstablecimientoPermanente : Nat := 6

/-- [LIS 22.3] Formas de operar mediante establecimiento permanente en el extranjero. -/
inductive ClaseDePresenciaEnElExtranjero where
  /-- Ninguna de las formas del apartado 3. -/
  | ninguna
  /-- [LIS 22.3] Disponer, por cualquier título, de forma continuada o habitual, de instalaciones o
  lugares de trabajo en los que se realice toda o parte de la actividad. -/
  | instalacionesOLugaresDeTrabajo
  /-- [LIS 22.3] Actuar por medio de un agente autorizado para contratar, en nombre y por cuenta del
  contribuyente, que ejerza con habitualidad dichos poderes. -/
  | agenteAutorizadoParaContratar
  /-- [LIS 22.3] Obra de construcción, instalación o montaje cuya duración exceda de seis meses. -/
  | obraDeConstruccionInstalacionOMontaje
  deriving Repr, DecidableEq

/-- [LIS 22.3] ¿Opera la entidad mediante establecimiento permanente en el extranjero? Por disponer de
forma continuada o habitual de instalaciones o lugares de trabajo en los que realice toda o parte de
su actividad, por actuar mediante un agente autorizado para contratar en su nombre y por su cuenta
que ejerza con habitualidad esos poderes, o por una obra de construcción, instalación o montaje cuya
duración exceda de seis meses. -/
def hayEstablecimientoPermanente (clase : ClaseDePresenciaEnElExtranjero)
    (mesesDeDuracionDeLaObra : Nat) : Bool :=
  match clase with
  | .ninguna => false
  | .instalacionesOLugaresDeTrabajo => true
  | .agenteAutorizadoParaContratar => true
  | .obraDeConstruccionInstalacionOMontaje =>
      mesesQueHaDeExcederUnaObraParaSerEstablecimientoPermanente < mesesDeDuracionDeLaObra

/-- [LIS 22.3, párrafo 2.º] Si el establecimiento permanente se encuentra situado en un país con el que
España tiene suscrito un convenio para evitar la doble imposición internacional que le sea de
aplicación, se está a lo que del convenio resulte; en su defecto, rige la definición legal. -/
def hayEstablecimientoPermanenteSegunElConvenio (hayConvenioAplicable : Bool)
    (segunElConvenio segunLaLey : Bool) : Bool :=
  if hayConvenioAplicable then segunElConvenio else segunLaLey

/-- [LIS 22.4] ¿Opera el contribuyente mediante establecimientos permanentes distintos en un determinado
país? Solo cuando realicen actividades claramente diferenciables y la gestión de estas se lleve de
modo separado. -/
def hayEstablecimientosPermanentesDistintos (realizanActividadesClaramenteDiferenciables gestionSeparada : Bool) :
    Bool :=
  realizanActividadesClaramenteDiferenciables && gestionSeparada

/-- [LIS 22.5] Renta del establecimiento permanente: la que el mismo hubiera podido obtener si fuera una
entidad distinta e independiente, teniendo en cuenta las funciones desarrolladas, los activos
utilizados y los riesgos asumidos, más las rentas estimadas por operaciones internas en aquellos
supuestos en que así esté establecido en el convenio. -/
def rentaDelEstablecimientoPermanente (rentaComoEntidadDistintaEIndependiente rentasEstimadasPorOperacionesInternas :
    Saldo) (elConvenioLoEstablece : Bool) : Saldo :=
  if elConvenioLoEstablece then rentaComoEntidadDistintaEIndependiente + rentasEstimadasPorOperacionesInternas
  else rentaComoEntidadDistintaEIndependiente

/-- [LIS 22.6 e interpretación del módulo] ¿Faltan las circunstancias que impiden aplicar el régimen del
artículo? El apartado remite a las circunstancias del apartado 9 del art. 21 —el único que tiene una
letra c) sobre la opción por las deducciones de los arts. 31 y 32—, pero solo cuando se den «respecto
de las rentas obtenidas en el extranjero»: de sus tres letras, solo la c) versa sobre rentas de
fuente extranjera, de modo que las letras a) —rentas del fondo de regulación del mercado
hipotecario— y b) —rentas de las agrupaciones de interés económico y uniones temporales— no impiden
aplicar el régimen de este artículo. -/
def noConcurrenLasCircunstanciasDelApartado9DelArticulo21 (d : DatosDelApartado9) : Bool :=
  !(d.clase == .rentasDeFuenteExtranjeraConOpcionPorLaDeduccion &&
    d.seOptaPorLaDeduccionDeLosArticulos31o32)

/-- [LIS 22.6] ¿Queda este establecimiento permanente en la exención? La opción por las deducciones de
los arts. 31 o 32 se ejerce por cada establecimiento permanente fuera del territorio español,
incluso cuando existan varios en el territorio de un solo país: uno puede quedar en la exención y
otro en la deducción. -/
def seEjerceLaOpcionPorCadaEstablecimientoPermanente
    (seOptaPorLaDeduccionEnEsteEstablecimientoPermanente : Bool) : Bool :=
  !seOptaPorLaDeduccionEnEsteEstablecimientoPermanente

/-- [LIS 22.7] ¿Se aplica el régimen del artículo cuando el establecimiento permanente está situado en
un país o territorio calificado como paraíso fiscal? En ningún caso, salvo que se trate de un Estado
miembro de la Unión Europea y el contribuyente acredite que su constitución y operativa responde a
motivos económicos válidos y que realiza actividades económicas. -/
def seAplicaElRegimenEnParaisoFiscal (esEstadoMiembroDeLaUnionEuropea : Bool)
    (acreditaMotivosEconomicosValidosYRealizaActividadesEconomicas : Bool) : Bool :=
  esEstadoMiembroDeLaUnionEuropea && acreditaMotivosEconomicosValidosYRealizaActividadesEconomicas

/-- [LIS 22.1, 22.6 y 22.7] ¿Está exenta la renta positiva del establecimiento permanente, con todas las
condiciones del artículo? No ha de concurrir la circunstancia del art. 21.9.c) —la opción por la
deducción de los arts. 31 o 32 respecto de las rentas obtenidas en el extranjero—, no ha de haberse
optado por la deducción en ese establecimiento permanente y ha de cumplirse el requisito de
tributación del art. 21.1.b), que incorpora la exclusión de los paraísos fiscales con la salvedad
del Estado miembro de la Unión Europea que acredite los motivos económicos válidos y la realización
de actividades económicas. -/
def estaExentaLaRentaDelEstablecimientoPermanenteConTodasLasCondiciones
    (d : DatosDeTributacionEnElExtranjero) (circunstancias : DatosDelApartado9)
    (seOptaPorLaDeduccionEnEsteEstablecimientoPermanente : Bool) : Bool :=
  noConcurrenLasCircunstanciasDelApartado9DelArticulo21 circunstancias &&
    seEjerceLaOpcionPorCadaEstablecimientoPermanente seOptaPorLaDeduccionEnEsteEstablecimientoPermanente &&
      cumpleElRequisitoDeTributacion d

example :
    hayEstablecimientoPermanente .obraDeConstruccionInstalacionOMontaje 6 = false := by decide
example : hayEstablecimientoPermanente .obraDeConstruccionInstalacionOMontaje 7 = true := by decide
example : hayEstablecimientoPermanente .instalacionesOLugaresDeTrabajo 0 = true := by decide
example : hayEstablecimientoPermanente .ninguna 24 = false := by decide
example : hayEstablecimientoPermanenteSegunElConvenio true false true = false := by decide
example : hayEstablecimientoPermanenteSegunElConvenio false false true = true := by decide
example : hayEstablecimientosPermanentesDistintos true true = true := by decide
example : hayEstablecimientosPermanentesDistintos true false = false := by decide
example : rentaDelEstablecimientoPermanente (euros 1000) (euros 200) true = euros 1200 := by decide
example : rentaDelEstablecimientoPermanente (euros 1000) (euros 200) false = euros 1000 := by decide
example : seIntegraLaRentaNegativaDelEstablecimientoPermanente false = false := by decide
example :
    estaExentaLaRentaPositivaDeLaTransmisionDelEstablecimientoPermanente
      { tipoNominalDelImpuesto := 1000 } = true := by decide
example :
    estaExentaLaRentaPositivaDeLaTransmisionDelEstablecimientoPermanente
      { tipoNominalDelImpuesto := 900 } = false := by decide
example : seIntegraLaRentaNegativaDelEstablecimientoPermanente true = true := by decide
example :
    rentaNegativaDeLaTransmisionDelEstablecimientoPermanente (euros 1000) (euros 300) = euros 700 := by decide
example : seAplicaElRegimenEnParaisoFiscal false false = false := by decide
example : seAplicaElRegimenEnParaisoFiscal true true = true := by decide
example : seAplicaElRegimenEnParaisoFiscal true false = false := by decide
example : seEjerceLaOpcionPorCadaEstablecimientoPermanente false = true := by decide
example : seEjerceLaOpcionPorCadaEstablecimientoPermanente true = false := by decide
example : noConcurrenLasCircunstanciasDelApartado9DelArticulo21 {} = true := by decide
example :
    noConcurrenLasCircunstanciasDelApartado9DelArticulo21
      { clase := .rentasDeFuenteExtranjeraConOpcionPorLaDeduccion,
        seOptaPorLaDeduccionDeLosArticulos31o32 := true } = false := by decide
example :
    noConcurrenLasCircunstanciasDelApartado9DelArticulo21
      { clase := .rentasDelFondoDeRegulacionDelMercadoHipotecario } = true := by decide
example :
    estaExentaLaRentaDelEstablecimientoPermanenteConTodasLasCondiciones
      { tipoNominalDelImpuesto := 1000 } {} false = true := by decide
example :
    estaExentaLaRentaDelEstablecimientoPermanenteConTodasLasCondiciones
      { tipoNominalDelImpuesto := 1000 } {} true = false := by decide
example :
    estaExentaLaRentaDelEstablecimientoPermanenteConTodasLasCondiciones
      { tipoNominalDelImpuesto := 1000 }
      { clase := .rentasDeFuenteExtranjeraConOpcionPorLaDeduccion,
        seOptaPorLaDeduccionDeLosArticulos31o32 := true } false = false := by decide
example :
    estaExentaLaRentaDelEstablecimientoPermanenteConTodasLasCondiciones
      { tipoNominalDelImpuesto := 1000 }
      { clase := .rentasDelFondoDeRegulacionDelMercadoHipotecario } false = true := by decide
example :
    estaExentaLaRentaPositivaDelEstablecimientoPermanente { tipoNominalDelImpuesto := 1000 } = true := by decide
example :
    estaExentaLaRentaPositivaDelEstablecimientoPermanente { tipoNominalDelImpuesto := 999 } = false := by decide

/-- [LIS 22.1] El tipo nominal exigido al establecimiento permanente es el mismo que el del art.
21.1.b), al que el apartado remite: el 10 por ciento. -/
theorem elTipoNominalDelEstablecimientoPermanenteEsElMismoQueElDeLaParticipada :
    tipoNominalMinimoDelEstablecimientoPermanente = tipoNominalMinimoDelImpuestoExtranjero := rfl

/-- [LIS 22.3] La obra de construcción, instalación o montaje ha de exceder de seis meses: la de seis
meses exactos no constituye establecimiento permanente y la de siete sí. -/
theorem laObraHaDeExcederDeSeisMeses :
    hayEstablecimientoPermanente .obraDeConstruccionInstalacionOMontaje
        mesesQueHaDeExcederUnaObraParaSerEstablecimientoPermanente = false := by
  simp [hayEstablecimientoPermanente, mesesQueHaDeExcederUnaObraParaSerEstablecimientoPermanente]

/-- [LIS 22.3, párrafo 2.º] El convenio aplicable desplaza la definición legal de establecimiento
permanente. -/
theorem elConvenioDesplazaLaDefinicionLegal (s t : Bool) :
    hayEstablecimientoPermanenteSegunElConvenio true s t = s := by
  simp [hayEstablecimientoPermanenteSegunElConvenio]

/-- [LIS 22.4] Los establecimientos permanentes de un mismo país son distintos solo si concurren las dos
circunstancias: actividades claramente diferenciables y gestión separada. -/
theorem sinGestionSeparadaNoHayEstablecimientosPermanentesDistintos (a : Bool) :
    hayEstablecimientosPermanentesDistintos a false = false := by
  simp [hayEstablecimientosPermanentesDistintos]

/-- [LIS 22.1, párrafo 2.º] La renta negativa del establecimiento permanente no se integra en la base
imponible salvo transmisión del mismo o cese de su actividad. -/
theorem laRentaNegativaSoloSeIntegraEnLaTransmisionOElCese :
    seIntegraLaRentaNegativaDelEstablecimientoPermanente false = false := rfl

/-- [LIS 22.2, párrafo 1.º] La renta positiva de la transmisión del establecimiento permanente se exime
con el mismo requisito de tributación que la renta ordinaria del apartado 1: el precepto remite al
artículo anterior. -/
theorem laRentaDeLaTransmisionSeEximeConElMismoRequisito (d : DatosDeTributacionEnElExtranjero) :
    estaExentaLaRentaPositivaDeLaTransmisionDelEstablecimientoPermanente d =
      estaExentaLaRentaPositivaDelEstablecimientoPermanente d := rfl

/-- [LIS 22.2] Las rentas positivas netas previas con derecho a la exención o a la deducción minoran la
renta negativa de la transmisión del establecimiento permanente. -/
theorem lasRentasPositivasPreviasMinoranLaRentaNegativaDeLaTransmision (r p : Centimos) :
    rentaNegativaDeLaTransmisionDelEstablecimientoPermanente r p = restarTruncado r p := rfl

/-- [LIS 22.5] Las rentas estimadas por operaciones internas solo se añaden cuando el convenio para
evitar la doble imposición así lo establece. -/
theorem sinConvenioNoSeAniadenLasRentasInternas (r i : Saldo) :
    rentaDelEstablecimientoPermanente r i false = r := rfl

/-- [LIS 22.6] La opción por la deducción se ejerce por cada establecimiento permanente: dos
establecimientos en un mismo país pueden quedar uno en la exención y otro en la deducción. -/
theorem laOpcionSeEjercePorCadaEstablecimientoPermanente :
    seEjerceLaOpcionPorCadaEstablecimientoPermanente false = true ∧
      seEjerceLaOpcionPorCadaEstablecimientoPermanente true = false :=
  ⟨rfl, rfl⟩

/-- [LIS 22.6] La remisión del apartado 6 es a la circunstancia del art. 21.9.c) —la de las rentas de
fuente extranjera por las que se opta por la deducción de los arts. 31 o 32—: cuando concurre, el
régimen del artículo no se aplica a la renta del establecimiento permanente. -/
theorem lasCircunstanciasDelApartado9ImpidenLaExencion (d : DatosDeTributacionEnElExtranjero) (opt : Bool) :
    estaExentaLaRentaDelEstablecimientoPermanenteConTodasLasCondiciones d
        { clase := .rentasDeFuenteExtranjeraConOpcionPorLaDeduccion,
          seOptaPorLaDeduccionDeLosArticulos31o32 := true } opt = false := by
  simp [estaExentaLaRentaDelEstablecimientoPermanenteConTodasLasCondiciones,
    noConcurrenLasCircunstanciasDelApartado9DelArticulo21]

/-- [LIS 22.7] El establecimiento permanente situado en un paraíso fiscal no queda amparado por la
exención, salvo que sea un Estado miembro de la Unión Europea y se acrediten los motivos económicos
válidos y la realización de actividades económicas. -/
theorem elEstablecimientoPermanenteEnParaisoFiscalNoEstaExento :
    seAplicaElRegimenEnParaisoFiscal false false = false := rfl

end LeyEspanola.IS.ValoracionYExencionParticipaciones
