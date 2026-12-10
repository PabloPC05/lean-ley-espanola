import LeyEspanola.IS.Tipos

/-!
# Regímenes tributarios especiales del Impuesto sobre Sociedades (Título VII, caps. I a V y XI a XVI)

Formaliza los Capítulos I a V y XI a XVI del Título VII de la **Ley 27/2014, de 27 de noviembre, del Impuesto
sobre Sociedades** (arts. 42 a 54 y 101 a 117), sobre el texto consolidado de
`fuentes/es/BOE-A-2014-12328.md` (BOE-A-2014-12328, texto consolidado a 21/11/2026).

Se formaliza:
* la calificación de régimen tributario especial por la pertenencia al Título VII y por alguna de las dos razones
  del artículo, y la aplicación preferente del régimen especial sobre las normas de los demás títulos, que son
  supletorias ([LIS 42.1], [LIS 42.2]);
* las agrupaciones de interés económico españolas: las cinco partidas que se imputan a los socios y el círculo de
  estos —residentes y no residentes con establecimiento permanente— ([LIS 43.1.a], [LIS 43.1.b]); la tributación
  por el Impuesto sobre la Renta de no Residentes de los dividendos de los socios no residentes ([LIS 43.2]); la
  no sujeción de los dividendos imputados y el juego del valor de adquisición ([LIS 43.3], [LIS 43.4]); y las tres
  circunstancias que excluyen el régimen ([LIS 43.5]);
* las agrupaciones europeas de interés económico: la sujeción sin pago de la deuda tributaria, la ausencia de pagos
  fraccionados y de devolución, la integración por los socios residentes, la sujeción de los socios no residentes
  solo si hay establecimiento permanente y la no sujeción por la distribución ([LIS 44.1]), y la exclusión del
  régimen por actividades distintas o prohibidas ([LIS 44.2]);
* las uniones temporales de empresas: la sumisión al art. 43 salvo la regla de valoración del segundo párrafo de
  su apartado 4, la minoración del valor de adquisición por las pérdidas imputadas, los beneficios por rentas del
  extranjero y la exclusión por actividades distintas del objeto social ([LIS 45.1], [LIS 45.2], [LIS 45.3]);
* los criterios de imputación: la titularidad de los derechos económicos el día de conclusión del período y la
  proporción de los estatutos ([LIS 46.1]), la fecha de la imputación y la opción por la imputación continuada,
  manifestada en la primera declaración y mantenida tres años ([LIS 46.2]), y la relación de socios que acompaña a
  la declaración ([LIS 47]);
* las entidades dedicadas al arrendamiento de vivienda: el concepto de arrendamiento de vivienda y la asimilación
  del mobiliario, los trasteros, las plazas de garaje con el máximo de dos y otras dependencias, excluidos los
  locales de negocio ([LIS 48.1]); los requisitos del apartado 2 —ocho viviendas arrendadas u ofrecidas, permanencia
  de tres años con sus dos reglas de cómputo y la consecuencia de su incumplimiento, contabilización separada y el
  doble 55 por ciento de rentas o de valor del activo— ([LIS 48.2.a], [LIS 48.2.b], [LIS 48.2.c], [LIS 48.2.d]);
  la comunicación de la opción y de la renuncia ([LIS 48.3]); las incompatibilidades y la opción entre los
  incentivos de reducida dimensión y este capítulo ([LIS 48.4]); la **bonificación del 40 por ciento** de la cuota
  íntegra de las rentas bonificables ([LIS 49.1]), la renta que se bonifica ([LIS 49.2]) y la exención del art. 21
  sobre el 50 por ciento de los dividendos distribuidos con cargo a rentas bonificadas ([LIS 49.3]);
* las entidades de capital-riesgo: la exención del **99 por ciento** de las rentas positivas de la transmisión
  entre el segundo y el decimoquinto año, con la ampliación reglamentaria hasta el vigésimo, la afectación del 85
  por ciento de los inmuebles y el plazo de tres años desde la cotización ([LIS 50.1]); la dispensa del requisito de
  participación y los dividendos (art. 50.2 a 50.4); las causas de exclusión del apartado 5, que alcanzan a todo el
  artículo, y las del apartado 6, que solo privan de la exención del apartado 1; y la
  exención de los dividendos de las participadas por las sociedades de desarrollo industrial regional ([LIS 51]);
* las instituciones de inversión colectiva: la falta de derecho a la exención del art. 21 y a las deducciones de los
  arts. 31 y 32 ([LIS 52.1]), la devolución de oficio del exceso de pagos a cuenta sobre la cuota íntegra
  ([LIS 52.2]), el régimen de los socios y su extensión a las instituciones de la Directiva 2009/65/CE inscritas en
  el registro especial ([LIS 53.1], [LIS 53.2]) y la integración de la diferencia positiva del valor liquidativo en
  las instituciones de paraísos fiscales, con la presunción del 15 por ciento ([LIS 54.1], [LIS 54.2], [LIS 54.3]);
* las entidades de reducida dimensión: el umbral de **10 millones de euros** de cifra de negocios del período
  inmediato anterior, con la elevación al año, el cómputo del grupo del art. 42 del Código de Comercio y la
  exclusión de las entidades patrimoniales ([LIS 101.1], [LIS 101.2], [LIS 101.3]) y la **prórroga de los 3
  períodos** siguientes cuando se alcanza el umbral tras haber sido de reducida dimensión los tres períodos
  ([LIS 101.4]); la libertad de amortización con incremento de plantilla, con el límite de **120.000 euros** por
  persona/año y las consecuencias de su incumplimiento ([LIS 102.1] a [LIS 102.5]); la amortización acelerada con
  el coeficiente máximo **multiplicado por 2** y la deducción del 150 por ciento del intangible ([LIS 103.1] a
  [LIS 103.5]); la pérdida por deterioro global de créditos con el límite del **1 por ciento** ([LIS 104.1] a
  [LIS 104.4]); y la reserva de nivelación: minoración del **10 por ciento** con el tope de **1.000.000 de euros**,
  solo a cargo de la entidad que cumpla las condiciones del art. 101 y aplique el tipo del primer párrafo del
  apartado 1 del art. 29, adición en los **5 años** siguientes, indisponibilidad y régimen de incumplimiento
  ([LIS 105.1] a [LIS 105.6]);
* los contratos de arrendamiento financiero: el arrendador cualificado, la duración mínima de **2 años** para bienes
  muebles y **10 años** para inmuebles o establecimientos industriales, la recuperación del coste igual o creciente,
  la deducibilidad de la carga financiera y el límite del **duplo** del coeficiente lineal máximo —**triple** para
  las entidades de reducida dimensión— ([LIS 106.1] a [LIS 106.7]) y la opción por el inicio efectivo de la
  construcción con sus tres requisitos ([LIS 106.8]);
* las entidades de tenencia de valores extranjeros: el ámbito del artículo y sus exclusiones ([LIS 107.1]), la
  comunicación y la renuncia ([LIS 107.2]), el tratamiento de los beneficios distribuidos y de la transmisión de la
  participación, el deber de información y la salvedad del paraíso fiscal ([LIS 108.1], [LIS 108.2], [LIS 108.3],
  [LIS 108.4]);
* las entidades parcialmente exentas: su ámbito ([LIS 109]), las cuatro clases de rentas exentas y las tres no
  exentas ([LIS 110.1], [LIS 110.2]), con la reinversión del producto de la transmisión onerosa y su plazo
  ([LIS 110.1.c]); la determinación de la base imponible y los gastos no deducibles ([LIS 111.1], [LIS 111.2]); y la
  obligación de declarar del art. 124.3 con los umbrales de **75.000** y **2.000 euros** ([LIS 124.3]);
* las comunidades titulares de montes vecinales en mano común: la reducción por los beneficios aplicados a las tres
  finalidades y su plazo de **4 años**, el plan especial, la incompatibilidad con las reservas, el tipo general, la
  dispensa de declarar y la integración por los partícipes ([LIS 112.1] a [LIS 112.5]);
* las entidades navieras en función del tonelaje: las dos vías de acceso ([LIS 113.1]), los requisitos de los
  buques —con los porcentajes del remolque y del dragado y la exigencia de registro en España o en otro Estado
  miembro para esos buques— ([LIS 113.2]), la condición del 60 por ciento ([LIS 113.3]) y las exclusiones
  ([LIS 113.4], [LIS 113.5]); la escala por tramos de toneladas de registro neto con el importe
  diario por cada 100 toneladas ([LIS 114.1]), la reserva por la diferencia entre valor de mercado y valor neto
  contable y su sanción del 5 por ciento ([LIS 114.2]), la incompatibilidad con las bases negativas del resto de
  actividades ([LIS 114.3]); el tipo general y la ausencia de deducciones ([LIS 115.1], [LIS 115.2]); los pagos
  fraccionados ([LIS 116]); y la autorización por 10 años, prorrogable por otros 10, con silencio desestimatorio a
  los 3 meses y nueva solicitud tras 5 años ([LIS 117.1]), el cese de los efectos de la autorización y la
  regularización de las cuotas de todos los períodos a los que alcanzó por incumplimiento ([LIS 117.2]) y la
  incompatibilidad con la disposición adicional cuarta para un mismo buque ([LIS 117.3]).

El orden de las secciones sigue el de los capítulos. Los datos que la Ley remite a otras normas llegan como campos
de las estructuras, para que cada regla sea comprobable con los datos del caso.

No formalizado:
- [LIS 42.1] no formalizado en parte: se formaliza la calificación por la pertenencia al Título VII y las dos
  razones como anotación; qué régimen concreto responde a cada razón no lo dice el precepto y no se atribuye.
- [LIS 43.1.b.2.º] no formalizado en parte: la salvedad «salvo que el socio sea contribuyente del Impuesto sobre la
  Renta de las Personas Físicas» respecto de la reserva de capitalización imputada se modela como la partida y no
  como el ulterior uso de la reserva por el socio, que depende del art. 25.
- [LIS 43.1.b] no formalizado en parte: el importe de cada partida imputada llega como dato (`parteImputableAlSocio`);
  el módulo no reconstruye los gastos financieros del art. 16, la reserva de capitalización del art. 25 ni las bases
  de las deducciones, que se formalizan en otros módulos.
- [LIS 44.1.b] no formalizado en parte: la corrección de los beneficios o pérdidas «por la aplicación de las normas
  para determinar la base imponible» llega como dato (`correccionPorLasNormasDeLaLey`), porque exige el Título IV
  entero.
- [LIS 45.2] no formalizado en parte: los requisitos de la exención del art. 22 y de la deducción del art. 31 llegan
  como un solo dato booleano; el módulo no los reconstruye.
- [LIS 48.1] no formalizado en parte: el concepto de arrendamiento de vivienda se remite al art. 2.1 de la Ley
  29/1994, de Arrendamientos Urbanos, que no se formaliza; llega como dato (`esArrendamientoDeViviendaDelArt2_1DeLaLAU`).
  Lo mismo ocurre con la exigencia de que la vivienda esté arrendada u ofrecida «en todo momento» de la letra a).
- [LIS 48.2.d] no formalizado en parte: la exclusión de las rentas de transmisión se aplica al denominador y al
  numerador con una sola resta; el precepto no detalla cómo se desglosan las rentas de cada vivienda.
- [LIS 50.1] no formalizado en parte: la ampliación del plazo hasta el vigésimo año se remite a lo que determine el
  reglamento y llega como dato; la condición de la letra a) del apartado 2 del art. 9 de la Ley 22/2014 llega como
  dato, y la afectación del 85 por ciento se comprueba solo con los valores contables que se aportan.
- [LIS 52.1] no formalizado en parte: la sujeción al tipo general de gravamen se remite al art. 29, que no se
  formaliza aquí; llega como dato. La Ley 35/2003, de Instituciones de Inversión Colectiva, tampoco se formaliza.
- [LIS 53.2] no formalizado en parte: la regulación por la Directiva 2009/65/CE y la inscripción en el registro
  especial de la Comisión Nacional del Mercado de Valores llegan como datos.
- [LIS 54.1] no formalizado en parte: la calificación reglamentaria de un país o territorio como paraíso fiscal no
  la fija esta Ley; llega como dato.
- [LIS 101.1] no formalizado en parte: la consideración de entidad patrimonial se remite al art. 5.2, formalizado en
  `LeyEspanola.IS.HechoImponibleYContribuyentes`; aquí llega como dato.
- [LIS 101.3] no formalizado en parte: el grupo del art. 42 del Código de Comercio y las eliminaciones e
  incorporaciones de la normativa contable llegan como datos; el módulo no reconstruye el grupo ni consolida.
- [LIS 102.1] no formalizado en parte: la plantilla media total y su incremento se reciben calculados; el módulo no
  lleva el cómputo de las personas empleadas ni la jornada contratada.
- [LIS 103.1] no formalizado en parte: las tablas de amortización oficialmente aprobadas no se formalizan; el
  coeficiente lineal máximo llega como dato.
- [LIS 104.1] no formalizado en parte: la pérdida por deterioro del art. 13.1 y las pérdidas no deducibles llegan
  como importes de los deudores excluidos.
- [LIS 106.1] no formalizado en parte: la condición de entidad de crédito o de establecimiento financiero de crédito
  del arrendador llega como dato; el módulo no comprueba la autorización administrativa.
- [LIS 107.1] no formalizado en parte: la organización de medios materiales y personales y la condición de entidad
  patrimonial del art. 5.2 llegan como datos.
- [LIS 109] no formalizado en parte: el catálogo del art. 9.3, formalizado en
  `LeyEspanola.IS.HechoImponibleYContribuyentes`, llega aquí como dato.
- [LIS 110.1.a] no formalizado en parte: la frontera entre actividad y actividad económica se remite al art. 5.1,
  formalizado en el módulo citado; la cuota del asociado llega con el dato de si da derecho a una prestación.
- [LIS 110.1.c] no formalizado en parte: los métodos de amortización del art. 12.1 llegan como dato de vida útil.
- [LIS 111.1] no formalizado: la determinación de la base imponible por las normas del Título IV se enuncia como
  regla, pero el cálculo se formaliza en los módulos de ese Título.
- [LIS 113.1] no formalizado en parte: la inscripción en los registros de empresas navieras del texto refundido de la
  Ley de Puertos del Estado y de la Marina Mercante y la Recomendación 2003/361/CE llegan como datos.
- [LIS 113.2.c] no formalizado en parte, párrafo 2.º: el requisito de ingresos de las entidades que ceden el uso de
  buques de remolque o de dragado se entiende cumplido cuando justifican que los ingresos de la entidad que
  desarrolla la actividad cumplen los porcentajes en cada período impositivo; la justificación llega como dato y el
  módulo no reconstruye los ingresos de esa tercera entidad.
- [LIS 114.1] no formalizado en parte: la exigencia de que el régimen abarque a la totalidad de los buques del
  solicitante y del grupo fiscal llega como dato de la flota que se aporta.
- [LIS 114.1] no formalizado en parte, párrafo 3.º: las rentas de los servicios de practicaje, remolque, amarre y
  desamarre y los de carga, descarga, estiba y desestiba que la base del tonelaje comprende llegan como dato; el
  módulo no comprueba que se facturen al usuario del transporte ni que los preste la propia entidad o un tercero no
  vinculado a ella.
- [LIS 117.1] no formalizado en parte: la autorización del Ministerio de Hacienda y Administraciones Públicas y los
  informes de los organismos competentes llegan como datos; el módulo formaliza la duración, el plazo de resolución,
  el sentido del silencio y el plazo para una nueva solicitud.

Simplificaciones:
* Los importes van en céntimos de euro y los porcentajes en puntos básicos, como en `LeyEspanola.IS.Tipos`.
  Caso: la cifra de negocios de 10 millones de euros son 1.000.000.000 de céntimos, y el 40 por ciento de la
  bonificación del art. 49.1 son 4000 puntos básicos.
  Fuente: art. 49.1 LIS (BOE-A-2014-12328): «una bonificación del 40 por ciento»; art. 101.1: «inferior a 10
  millones de euros».
* Los porcentajes que el texto enuncia como umbral («al menos el 55 por ciento», «al menos el 85 por ciento») se
  comprueban sin dividir, multiplicando en cruz, para no truncar el cociente.
  Caso: unas rentas bonificables de 54 euros sobre 100 no alcanzan el 55 por ciento del art. 48.2.d); con 55 sí.
  Fuente: art. 48.2.d) LIS: «al menos el 55 por ciento de las rentas del período impositivo»; art. 50.1: «los
  inmuebles que representen el 85 por ciento del valor contable total».
* El incremento de plantilla del art. 102.1 se recibe «calculado con dos decimales» en centésimas de persona, y el
  límite se obtiene multiplicando 120.000 euros por ese incremento y dividiendo por 100.
  Caso: un incremento de 2,50 personas (250 centésimas) permite amortizar libremente hasta 300.000 euros; uno de
  0,50 personas (50 centésimas), hasta 60.000 euros.
  Fuente: art. 102.1 LIS: «multiplicar la cifra de 120.000 euros por el referido incremento calculado con dos
  decimales».
* La cifra de negocios de un período inferior al año «se eleva al año» multiplicándola por 10.000 y dividiendo por
  la proporción que el período representa respecto del año, en puntos básicos.
  Caso: 5 millones de euros obtenidos en medio año computan como 10 millones y no dan acceso a los incentivos.
  Fuente: art. 101.2 LIS: «el importe neto de la cifra de negocios se elevará al año».
* La permanencia de las viviendas del art. 48.2.b) y el mantenimiento de las inversiones del art. 110.1.c) se miden
  en años, porque el texto no da cifras de días y su cómputo de fecha a fecha no altera ningún umbral.
  Caso: una vivienda arrendada dos años y once meses pierde la bonificación; a los tres años la conserva.
  Fuente: art. 48.2.b) LIS: «durante al menos 3 años»; art. 110.1.c): «mantenerse en el patrimonio de la entidad
  durante 7 años».
* La escala del tonelaje se aplica sobre las toneladas de cada tramo con el importe diario por cada 100 toneladas en
  céntimos, truncando al céntimo el producto de las toneladas por el importe y por los días.
  Caso: 1.000 toneladas durante un día dan 900 céntimos (9 euros) con la tarifa de 0,90 euros por cada 100
  toneladas; 500 toneladas dan 450 céntimos.
  Fuente: art. 114.1 LIS: «Importe diario por cada 100 toneladas – Euros» con los valores 0,90, 0,70, 0,40 y 0,20.
* El «duplo del coeficiente de amortización lineal máximo multiplicado por 1,5» del art. 106.6 se calcula como
  `coef * 2 * 3 / 2`, que es exactamente el triple del coeficiente, y así se demuestra.
  Caso: con un coeficiente de tablas del 20 por ciento, el límite de la recuperación del coste es del 40 por ciento
  para cualquier entidad y del 60 por ciento para una entidad de reducida dimensión.
  Fuente: art. 106.6 LIS: «el duplo del coeficiente de amortización lineal ... multiplicado por 1,5».
* La reserva de nivelación del art. 105.2 se modela sobre la lista de las bases imponibles de los cinco años: se
  consume en las negativas hasta su importe y el resto se adiciona al concluir el plazo.
  Caso: una minoración de 1.000 euros con bases de −400 y −300 euros consume 700 euros y adiciona los 300 restantes
  al finalizar el quinto año; con bases positivas, los 1.000 euros se adicionan íntegros al concluir el plazo.
  Fuente: art. 105.2 LIS: «se adicionarán a la base imponible de los períodos impositivos que concluyan en los 5
  años inmediatos y sucesivos ..., siempre que el contribuyente tenga una base imponible negativa, y hasta el
  importe de la misma».
* El plazo de reinversión del art. 110.1.c) se mide en años desde la entrega, con −1 para el año anterior y 3 para
  el tercer año posterior.
  Caso: una inversión realizada el año anterior a la entrega está en plazo; la del cuarto año posterior, no.
  Fuente: art. 110.1.c) LIS: «dentro del plazo comprendido entre el año anterior a la fecha de entrega o puesta a
  disposición del elemento patrimonial y los 3 años posteriores».

Interpretaciones:
* Art. 48.2.b): la permanencia de tres años se hace valer vivienda a vivienda y no como requisito previo de la
  entidad, porque el propio párrafo 2.º de la letra b) dispone que su incumplimiento implica «para cada vivienda, la
  pérdida de la bonificación que hubiera correspondido» y obliga a ingresar las bonificaciones aplicadas.
  Caso: una entidad con ocho viviendas en la que una lleva solo dos años arrendada conserva la bonificación de las
  otras siete y debe ingresar la de la incumplidora, en lugar de perder el régimen entero.
  Fuente: art. 48.2.b), párrafo 2.º, LIS (BOE-A-2014-12328).
* Art. 101.4: el período impositivo en que se alcanza la cifra de 10 millones ya está cubierto por el apartado 1
  —la entidad fue de reducida dimensión en él, que es la condición de la prórroga—, de modo que la prórroga opera en
  los 3 períodos siguientes y no en el propio.
  Caso: una entidad que alcanza los 12 millones en 2026 aplica los incentivos en 2027, 2028 y 2029, y no en 2030.
  Fuente: art. 101.4 LIS: «en los 3 períodos impositivos inmediatos y siguientes a aquel período impositivo en que
  ... alcancen la referida cifra de negocios».
* Art. 117.1.c): el silencio desestimatorio opera «transcurrido» el plazo máximo de 3 meses, es decir desde que
  los 3 meses se han cumplido, y no solo a partir del mes siguiente.
  Caso: una solicitud que lleva 3 meses sin resolverse se entiende desestimada; con 2 meses, todavía no.
  Fuente: art. 117.1.c) LIS (BOE-A-2014-12328): «La solicitud deberá resolverse en el plazo máximo de 3 meses,
  transcurrido el cual podrá entenderse desestimada».
* Art. 50.1: el año decimoquinto de tenencia y la progresividad de la escala del art. 114.1 son las dos cuestiones
  que el texto no resuelve; quedan en `Criterios`, con la lectura adoptada por defecto. Todas las definiciones
  afectadas reciben el criterio como último argumento.
  Caso: la transmisión en el año decimoquinto y la de un buque de 30.000 toneladas cambian de resultado según el
  criterio, como comprueban los teoremas `el_decimoquintoAnioDependeDelCriterio` y `el_criterio_deLaEscala_cambiaLaBase`.
  Fuente: art. 50.1, párrafos 1.º y 3.º, y art. 114.1 LIS (BOE-A-2014-12328), en los términos que recoge cada campo
  de `Criterios`.

La bonificación del art. 49.1 se formaliza en el **40 por ciento**, que es el porcentaje vigente tras la reforma
del art. 61.4 de la Ley 22/2021, de 28 de diciembre, con efectos para los períodos impositivos iniciados a partir de
1 de enero de 2022, tal como figura en el texto consolidado.
-/

namespace LeyEspanola.IS.RegimenesEspecialesEmpresas

open LeyEspanola.IS

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 50.1: el párrafo 1.º concede la exención a las rentas de la transmisión producida «a partir
  del inicio del segundo año de tenencia ... y hasta el decimoquinto, inclusive», y el párrafo 3.º dice
  que «no se aplicará la exención en el primer año y a partir del decimoquinto», que leída al pie de la
  letra excluiría el año decimoquinto. `true` = el año decimoquinto está exento porque el párrafo 1.º lo
  dice con «inclusive» y el 3.º se refiere a los años posteriores (lectura adoptada); `false` = el año
  decimoquinto queda fuera, como dice el párrafo 3.º al pie de la letra.
  Caso: una entidad de capital-riesgo transmite en el año decimoquinto de tenencia con una renta positiva
  de 1.000.000 de euros: con `true` declara exentos 990.000 euros (el 99 por ciento) y con `false` nada.
  Fuente: art. 50.1, párrafos 1.º y 3.º, LIS (BOE-A-2014-12328): «hasta el decimoquinto, inclusive» y «no
  se aplicará la exención en el primer año y a partir del decimoquinto». -/
  inclusionDelDecimoquintoAnioEnLaExencionDelCapitalRiesgo : Bool := true
  /-- Art. 114.1: la escala del tonelaje se enuncia como una tabla de cuatro tramos («Entre 0 y hasta
  1.000», «Entre 1.001 y hasta 10.000», «Entre 10.001 y hasta 25.000», «Desde 25.001»), sin decir si cada
  tramo se aplica solo a sus toneladas o si la tarifa del tramo alcanzado se aplica a toda la tonelada
  del buque. `true` = escala progresiva por tramos, cada uno con su tarifa sobre sus propias toneladas
  (lectura adoptada); `false` = la tarifa del tramo en que se sitúa el buque se aplica a todas sus
  toneladas de registro neto.
  Caso: un buque de 30.000 toneladas de registro neto y un día: con `true` la base es de 142 euros y con
  `false` de 60 euros.
  Fuente: art. 114.1 LIS (BOE-A-2014-12328): «aplicando a las toneladas de registro neto de cada uno de
  dichos buques la siguiente escala», con los cuatro tramos de la tabla. -/
  escalaDelTonelajeProgresivaPorTramos : Bool := true
  deriving Repr, DecidableEq

/-- [LIS 42.1] Razón por la que la Ley establece un régimen tributario especial. El apartado enuncia dos,
como alternativa: la naturaleza de los contribuyentes afectados o la naturaleza de los hechos, actos u
operaciones de que se trate. -/
inductive RazonDelRegimen where
  /-- [LIS 42.1] Por razón de la naturaleza de los contribuyentes afectados. -/
  | naturalezaDeLosContribuyentes
  /-- [LIS 42.1] Por razón de la naturaleza de los hechos, actos u operaciones de que se trate. -/
  | naturalezaDeLosHechosActosUOperaciones
  deriving Repr, DecidableEq

/-- [LIS 42.1] Procedencia de un régimen: de los regulados en el Título VII —que el apartado 1 califica
de especiales— o de fuera de él. -/
inductive Procedencia where
  /-- [LIS 42.1] El régimen está regulado en el Título VII de esta Ley. -/
  | delTituloVII
  /-- El régimen no está regulado en el Título VII (otra ley, otro título de esta Ley o el desarrollo
  reglamentario). -/
  | fueraDelTituloVII
  deriving Repr, DecidableEq

/-- [LIS 42.1] Régimen tributario con su procedencia y la razón o razones que el apartado 1 le asigna. -/
structure Regimen where
  /-- [LIS 42.1] Procedencia del régimen. -/
  procedencia : Procedencia := .delTituloVII
  /-- [LIS 42.1] Razones por las que la Ley lo establece; el apartado las enuncia con «sea ... o ...». -/
  razones : List RazonDelRegimen := []
  deriving Repr, DecidableEq

/-- [LIS 42.1] ¿Es el régimen un régimen tributario especial? El apartado 1 define por remisión: «los
regulados en este título». La razón no califica —explica por qué la Ley lo establece—, de modo que es
indiferente cuál de las dos concurra e incluso que no se haya hecho constar ninguna. -/
def Regimen.esTributarioEspecial (r : Regimen) : Bool :=
  decide (r.procedencia = Procedencia.delTituloVII)

example : ({ razones := [.naturalezaDeLosContribuyentes] } : Regimen).esTributarioEspecial = true := by
  decide
example : ({ razones := [.naturalezaDeLosHechosActosUOperaciones] } : Regimen).esTributarioEspecial =
    true := by decide
example : ({ procedencia := .fueraDelTituloVII, razones := [.naturalezaDeLosContribuyentes] } :
    Regimen).esTributarioEspecial = false := by decide

/-- [LIS 42.1] La razón que el apartado alega no altera la calificación de régimen especial: es la
pertenencia al Título VII la que la determina, y el apartado enuncia las dos razones con «sea ... o ...»
como explicación y no como requisito alternativo que haya que comprobar. -/
theorem la_razon_noAlteraLaCalificacion (r : Regimen) (rs : List RazonDelRegimen) :
    ({ r with razones := rs } : Regimen).esTributarioEspecial = r.esTributarioEspecial := by
  simp [Regimen.esTributarioEspecial]

/-- [LIS 42.2] Norma que rige cuando concurren un régimen tributario especial del Título VII y las normas
de los demás títulos de la Ley. -/
inductive NormaQueRige where
  /-- [LIS 42.2] La norma del régimen especial, que se aplica «con carácter preferente». -/
  | delRegimenEspecial
  /-- [LIS 42.2] La norma de los demás títulos, supletoria. -/
  | deLosDemasTitulos
  deriving Repr, DecidableEq

/-- [LIS 42.2] ¿Qué norma rige? La del régimen especial, con carácter preferente, cuando el régimen es
aplicable y contiene la norma del caso; las de los demás títulos solo cuando el régimen especial guarda
silencio, porque el apartado les da carácter supletorio. -/
def normaQueRige (regimenEspecialAplicable : Bool) (elRegimenEspecialRegulaElCaso : Bool) : NormaQueRige :=
  if regimenEspecialAplicable && elRegimenEspecialRegulaElCaso then .delRegimenEspecial
  else .deLosDemasTitulos

example : normaQueRige true true = .delRegimenEspecial := by decide
example : normaQueRige true false = .deLosDemasTitulos := by decide
example : normaQueRige false true = .deLosDemasTitulos := by decide

/-- [LIS 42.2] Cuando el régimen especial es aplicable y regula el caso, se aplica con carácter
preferente: las normas de los demás títulos quedan desplazadas. -/
theorem el_regimenEspecial_prevalece (h : regimenEspecialAplicable = true)
    (hc : elRegimenEspecialRegulaElCaso = true) :
    normaQueRige regimenEspecialAplicable elRegimenEspecialRegulaElCaso = .delRegimenEspecial := by
  simp [normaQueRige, h, hc]

/-- [LIS 42.2] Las normas de los demás títulos solo rigen con carácter supletorio: si el régimen especial
es aplicable y regula el caso, no desplazan al régimen especial. -/
theorem los_demasTitulos_sonSupletorios (h : regimenEspecialAplicable = true)
    (hc : elRegimenEspecialRegulaElCaso = true) :
    normaQueRige regimenEspecialAplicable elRegimenEspecialRegulaElCaso ≠ .deLosDemasTitulos := by
  simp [normaQueRige, h, hc]

/-! ## Capítulo II. Agrupaciones de interés económico, españolas y europeas, y uniones temporales de
empresas (arts. 43 a 47) -/

/-- [LIS 43.1.b] Partidas de la agrupación de interés económico que se imputan a sus socios: las cinco
que enumera el apartado 1.b) en sus ordinales 1.º a 5.º. -/
inductive PartidaImputable where
  /-- [LIS 43.1.b.1.º] Gastos financieros netos que, conforme al art. 16, no han sido objeto de deducción
  en la agrupación en el período impositivo. -/
  | gastosFinancierosNetosNoDeducidos
  /-- [LIS 43.1.b.2.º] Reserva de capitalización del art. 25 no aplicada por la agrupación. -/
  | reservaDeCapitalizacionNoAplicada
  /-- [LIS 43.1.b.3.º] Bases imponibles positivas —minoradas o incrementadas en su caso en la reserva de
  nivelación del art. 105— o negativas obtenidas por la agrupación. -/
  | basesImponibles
  /-- [LIS 43.1.b.4.º] Bases de las deducciones y de las bonificaciones en la cuota. -/
  | basesDeDeduccionesYBonificaciones
  /-- [LIS 43.1.b.5.º] Retenciones e ingresos a cuenta correspondientes a la agrupación. -/
  | retencionesEIngresosACuenta
  deriving Repr, DecidableEq

/-- [LIS 43.1.b] Las cinco partidas del apartado 1.b) se imputan a los socios: el precepto no permite
elegir. -/
def partidasQueSeImputan : List PartidaImputable :=
  [.gastosFinancierosNetosNoDeducidos, .reservaDeCapitalizacionNoAplicada, .basesImponibles,
   .basesDeDeduccionesYBonificaciones, .retencionesEIngresosACuenta]

example : partidasQueSeImputan.length = 5 := by decide
example : PartidaImputable.basesImponibles ∈ partidasQueSeImputan := by decide

/-- [LIS 43.1.b y 46.1] Socio o empresa miembro de la entidad sometida al régimen. -/
structure Socio where
  /-- [LIS 43.1.b] El socio es residente en territorio español. -/
  esResidenteEnTerritorioEspanol : Bool := true
  /-- [LIS 43.1.b] El socio, no residente, tiene establecimiento permanente en territorio español. -/
  tieneEstablecimientoPermanenteEnEspana : Bool := false
  /-- [LIS 46.1] Ostenta los derechos económicos inherentes a la cualidad de socio el día de la
  conclusión del período impositivo de la entidad sometida al régimen. -/
  ostentaLosDerechosEconomicosAlConcluirElPeriodo : Bool := true
  /-- [LIS 46.1] Proporción que resulta de los estatutos de la entidad. -/
  proporcionSegunEstatutos : PuntosBasicos := 0
  /-- [LIS 43.3, párrafo 2.º] Adquirió las participaciones con posterioridad a la imputación. -/
  adquirioLasParticipacionesTrasLaImputacion : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 43.1.b] ¿Está el socio en el círculo de los que soportan la imputación? El apartado la ordena
respecto de «sus socios residentes en territorio español o no residentes con establecimiento permanente
en el mismo». -/
def Socio.perteneceAlCirculoDeLaImputacion (s : Socio) : Bool :=
  s.esResidenteEnTerritorioEspanol || s.tieneEstablecimientoPermanenteEnEspana

/-- [LIS 46.1] ¿Soporta el socio la imputación? Solo si además ostenta los derechos económicos inherentes
a la cualidad de socio el día de la conclusión del período impositivo de la entidad. -/
def Socio.soportaLaImputacion (s : Socio) : Bool :=
  s.perteneceAlCirculoDeLaImputacion && s.ostentaLosDerechosEconomicosAlConcluirElPeriodo

example : ({} : Socio).soportaLaImputacion = true := by decide
example : (Socio.perteneceAlCirculoDeLaImputacion
    { esResidenteEnTerritorioEspanol := false }) = false := by decide
example : (Socio.perteneceAlCirculoDeLaImputacion
    { esResidenteEnTerritorioEspanol := false, tieneEstablecimientoPermanenteEnEspana := true }) = true := by
  decide
example : (Socio.soportaLaImputacion
    { ostentaLosDerechosEconomicosAlConcluirElPeriodo := false }) = false := by decide

/-- [LIS 46.1] Parte de una magnitud que se imputa al socio: la que resulta de los estatutos de la entidad
y solo si el socio soporta la imputación. -/
def parteImputableAlSocio (magnitud : Centimos) (s : Socio) : Centimos :=
  if s.soportaLaImputacion then aplicarPuntosBasicos magnitud s.proporcionSegunEstatutos else 0

/-- [LIS 43.1.a] Base imponible que queda gravada en la agrupación: de la base se descuenta la parte
imputable a cada socio, porque el apartado excluye del pago de la deuda tributaria «la parte de base
imponible imputable a los socios residentes en territorio español». -/
def baseImponibleGravadaEnLaAgrupacion (base : Centimos) (socios : List Socio) : Centimos :=
  base - (socios.map (parteImputableAlSocio base)).sum

example : parteImputableAlSocio (euros 100000) { proporcionSegunEstatutos := 5000 } = euros 50000 := by
  decide
example : parteImputableAlSocio (euros 100000)
    { esResidenteEnTerritorioEspanol := false, proporcionSegunEstatutos := 5000 } = 0 := by decide
example : baseImponibleGravadaEnLaAgrupacion (euros 100000)
    [{ proporcionSegunEstatutos := 10000 }] = 0 := by decide
example : baseImponibleGravadaEnLaAgrupacion (euros 100000)
    [{ esResidenteEnTerritorioEspanol := false, proporcionSegunEstatutos := 10000 }] = euros 100000 := by
  decide

/-- [LIS 46.1] Un socio que no ostenta los derechos económicos al concluir el período impositivo no
soporta la imputación, aunque sea residente: la cualidad se mide el día del cierre. -/
theorem sin_derechosEconomicosAlCierre_noHayImputacion (magnitud : Centimos) (s : Socio)
    (h : s.ostentaLosDerechosEconomicosAlConcluirElPeriodo = false) :
    parteImputableAlSocio magnitud s = 0 := by
  simp [parteImputableAlSocio, Socio.soportaLaImputacion, h]

/-- [LIS 43.1.b] El socio no residente sin establecimiento permanente en territorio español queda fuera de
la imputación: no hay parte de base que se le impute. -/
theorem el_socioNoResidenteSinEstablecimiento_noSoportaLaImputacion (magnitud : Centimos) (s : Socio)
    (h1 : s.esResidenteEnTerritorioEspanol = false)
    (h2 : s.tieneEstablecimientoPermanenteEnEspana = false) :
    parteImputableAlSocio magnitud s = 0 := by
  simp [parteImputableAlSocio, Socio.soportaLaImputacion, Socio.perteneceAlCirculoDeLaImputacion, h1, h2]

/-- [LIS 43.1.a] La parte de base imputable al socio no se grava en la agrupación: se descuenta de la base
imponible de esta. -/
theorem la_parteImputable_noSeGravaEnLaAgrupacion (base : Centimos) (s : Socio)
    (h : s.soportaLaImputacion = true) :
    baseImponibleGravadaEnLaAgrupacion base [s] =
      base - aplicarPuntosBasicos base s.proporcionSegunEstatutos := by
  simp [baseImponibleGravadaEnLaAgrupacion, parteImputableAlSocio, h]

/-- [LIS 43.1.a, párrafo 2.º] Base de cálculo de la modalidad de pagos fraccionados del art. 40.3: no
incluye la parte de base imponible atribuible a los socios que deban soportar la imputación. -/
def baseDelPagoFraccionado (base : Centimos) (parteAtribuibleALosSociosQueSoportanLaImputacion : Centimos) :
    Centimos :=
  base - parteAtribuibleALosSociosQueSoportanLaImputacion

/-- [LIS 43.1.a, párrafo 2.º] ¿Procede la devolución del art. 41 respecto de la parte de base imputable a
los socios? «En ningún caso». -/
def procedeLaDevolucionDelArt41
    (_parteAtribuibleALosSociosQueSoportanLaImputacion : Centimos) : Bool :=
  false

example : baseDelPagoFraccionado (euros 100000) (euros 40000) = euros 60000 := by decide
example : procedeLaDevolucionDelArt41 (euros 40000) = false := by decide

/-- [LIS 43.1.a, párrafo 2.º] La base de los pagos fraccionados excluye la parte imputable a los socios, y
la devolución del art. 41 no procede en ningún caso respecto de esa misma parte. -/
theorem la_parteImputable_noGeneraDevolucion (parte : Centimos) :
    procedeLaDevolucionDelArt41 parte = false := by
  simp [procedeLaDevolucionDelArt41]

/-- [LIS 43.2 y 43.3] Suerte del dividendo o participación en beneficios que percibe el socio. -/
inductive SujecionDelDividendo where
  /-- [LIS 43.3] No tributa ni por este Impuesto ni por el Impuesto sobre la Renta de las Personas
  Físicas. -/
  | noTributa
  /-- [LIS 43.2] Tributa por el Impuesto sobre la Renta de no Residentes en tal concepto. -/
  | tributaPorElImpuestoSobreLaRentaDeNoResidentes
  /-- La regla general de este Impuesto o del Impuesto sobre la Renta de las Personas Físicas. -/
  | reglaGeneral
  deriving Repr, DecidableEq

/-- [LIS 43.2 y 43.3] ¿Cómo tributa el dividendo o participación en beneficios? No tributa cuando
corresponde a un socio que soporta la imputación y procede de períodos impositivos en que la entidad
estuvo en el régimen (apartado 3); si no, cuando el socio no es residente en territorio español, tributa
por el Impuesto sobre la Renta de no Residentes en tal concepto (apartado 2), y en los demás casos por la
regla general. -/
def sujecionDelDividendo (s : Socio) (procedeDePeriodosEnElRegimen : Bool) : SujecionDelDividendo :=
  if s.soportaLaImputacion && procedeDePeriodosEnElRegimen then .noTributa
  else if !s.esResidenteEnTerritorioEspanol then .tributaPorElImpuestoSobreLaRentaDeNoResidentes
  else .reglaGeneral

example : sujecionDelDividendo {} true = .noTributa := by decide
example : sujecionDelDividendo { ostentaLosDerechosEconomicosAlConcluirElPeriodo := false } true =
    .reglaGeneral := by decide
example : sujecionDelDividendo {} false = .reglaGeneral := by decide
example : sujecionDelDividendo
    { esResidenteEnTerritorioEspanol := false, ostentaLosDerechosEconomicosAlConcluirElPeriodo := false }
    true = .tributaPorElImpuestoSobreLaRentaDeNoResidentes := by decide

/-- [LIS 43.3] El dividendo imputado a un socio que soporta la imputación y que procede de períodos en el
régimen no tributa ni por este Impuesto ni por el Impuesto sobre la Renta de las Personas Físicas. -/
theorem el_dividendoImputado_noTributa (s : Socio)
    (h : procedeDePeriodosEnElRegimen = true) (hs : s.soportaLaImputacion = true) :
    sujecionDelDividendo s procedeDePeriodosEnElRegimen = .noTributa := by
  simp [sujecionDelDividendo, h, hs]

/-- [LIS 43.2] El dividendo del socio no residente en territorio español que no soporta la imputación (por
no tener establecimiento permanente en España) tributa por el Impuesto sobre la Renta de no Residentes en
tal concepto. -/
theorem el_dividendoDelNoResidente_tributaPorIRNR (s : Socio)
    (h : s.esResidenteEnTerritorioEspanol = false) (hn : s.soportaLaImputacion = false) :
    sujecionDelDividendo s procedeDePeriodosEnElRegimen =
      .tributaPorElImpuestoSobreLaRentaDeNoResidentes := by
  simp [sujecionDelDividendo, h, hn]

/-- [LIS 43.3, párrafo 2.º] Valor de adquisición de las participaciones después del reparto: el importe del
dividendo imputado no se integra en el valor, y para el socio que adquirió las participaciones con
posterioridad a la imputación se disminuye en dicho importe. -/
def valorDeAdquisicionTrasElDividendo (valor : Saldo) (dividendoImputado : Centimos)
    (adquirioTrasLaImputacion : Bool) : Saldo :=
  if adquirioTrasLaImputacion then valor - (dividendoImputado : Int) else valor

example : valorDeAdquisicionTrasElDividendo 100000 30000 false = 100000 := by decide
example : valorDeAdquisicionTrasElDividendo 100000 30000 true = 70000 := by decide

/-- [LIS 43.3, párrafo 2.º] Para el socio que ya tenía las participaciones al imputársele el dividendo, el
importe no se integra en el valor de adquisición: el valor no se mueve. -/
theorem para_el_socioAnterior_elValorNoSeMueve (valor : Saldo) (dividendo : Centimos) :
    valorDeAdquisicionTrasElDividendo valor dividendo false = valor := by
  unfold valorDeAdquisicionTrasElDividendo
  exact ite_eq_right (by decide : ¬ (false = true))

/-- [LIS 43.3, párrafo 2.º] Para el socio que adquirió las participaciones después de la imputación, el
valor de adquisición se disminuye en el importe del dividendo imputado. -/
theorem para_el_socioPosterior_elValorSeDisminuye (valor : Saldo) (dividendo : Centimos) :
    valorDeAdquisicionTrasElDividendo valor dividendo true = valor - (dividendo : Int) := by
  unfold valorDeAdquisicionTrasElDividendo
  exact ite_eq_left (by decide : (true = true))

/-- [LIS 43.4] Ajustes al valor de adquisición de las participaciones en la entidad acogida al régimen. -/
structure AjustesAlValorDeAdquisicion where
  /-- [LIS 43.4, párrafo 1.º] Beneficios sociales que, sin efectiva distribución, han sido imputados al
  socio como rentas de sus participaciones. -/
  beneficiosImputadosSinDistribuir : Centimos := 0
  /-- [LIS 43.4, párrafo 2.º] Pérdidas sociales imputadas al socio. -/
  perdidasImputadas : Centimos := 0
  /-- [LIS 43.4, párrafo 2.º] Gastos financieros imputados, cuando así lo establezcan los criterios
  contables. -/
  gastosFinancierosImputados : Centimos := 0
  /-- [LIS 43.4, párrafo 2.º] Bases imponibles negativas imputadas, cuando así lo establezcan los criterios
  contables. -/
  basesImponiblesNegativasImputadas : Centimos := 0
  /-- [LIS 43.4, párrafo 2.º] Reserva de capitalización imputada, cuando así lo establezcan los criterios
  contables. -/
  reservaDeCapitalizacionImputada : Centimos := 0
  /-- [LIS 43.4, párrafo 2.º] Deducciones y bonificaciones imputadas, cuando así lo establezcan los
  criterios contables. -/
  deduccionesYBonificacionesImputadas : Centimos := 0
  /-- [LIS 43.4, párrafo 2.º] Los criterios contables establecen la minoración por gastos financieros,
  bases imponibles negativas, reserva de capitalización, deducciones y bonificaciones. -/
  losCriteriosContablesLoEstablecen : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 43.4, párrafo 2.º] Minoración del valor de adquisición hasta que se anule: no puede dejarlo en
negativo, y lo que exceda del valor no se minora. -/
def minorarHastaAnular (valor : Saldo) (importe : Centimos) : Saldo :=
  if (importe : Int) ≤ valor then valor - (importe : Int) else 0

/-- [LIS 43.4, párrafo 2.º] Importe que, cuando los criterios contables lo establecen, minora el valor de
adquisición hasta anularlo. -/
def AjustesAlValorDeAdquisicion.minoracionHastaAnular (a : AjustesAlValorDeAdquisicion) : Centimos :=
  a.gastosFinancierosImputados + a.basesImponiblesNegativasImputadas +
    a.reservaDeCapitalizacionImputada + a.deduccionesYBonificacionesImputadas

example : minorarHastaAnular 100000 30000 = 70000 := by decide
example : minorarHastaAnular 100000 300000 = 0 := by decide

/-- [LIS 43.4] Valor de adquisición de las participaciones: se incrementa en los beneficios sociales
imputados sin distribución efectiva y se minora en las pérdidas sociales imputadas; cuando los criterios
contables lo establecen, se minora además en los gastos financieros, bases imponibles negativas, reserva
de capitalización y deducciones y bonificaciones imputados, hasta que se anule, integrándose el
correspondiente ingreso financiero. -/
def valorDeAdquisicionAjustado (inicial : Saldo) (a : AjustesAlValorDeAdquisicion) : Saldo :=
  let ajustado := inicial + (a.beneficiosImputadosSinDistribuir : Int) - (a.perdidasImputadas : Int)
  if a.losCriteriosContablesLoEstablecen then minorarHastaAnular ajustado a.minoracionHastaAnular
  else ajustado

example : valorDeAdquisicionAjustado 100000
    { beneficiosImputadosSinDistribuir := 50000, perdidasImputadas := 20000 } = 130000 := by decide
example : valorDeAdquisicionAjustado 100000
    { beneficiosImputadosSinDistribuir := 50000, perdidasImputadas := 20000,
      gastosFinancierosImputados := 10000, losCriteriosContablesLoEstablecen := true } = 120000 := by
  decide
example : valorDeAdquisicionAjustado 100000
    { perdidasImputadas := 10000, gastosFinancierosImputados := 200000,
      losCriteriosContablesLoEstablecen := true } = 0 := by decide

/-- [LIS 43.4, párrafos 1.º y 2.º] Sin la regla contable del párrafo 2.º, el valor de adquisición solo se
incrementa en los beneficios imputados sin distribuir y se minora en las pérdidas imputadas: los gastos
financieros, las bases imponibles negativas, la reserva de capitalización y las deducciones y
bonificaciones imputados no lo tocan. -/
theorem sin_laReglaContable_soloBeneficiosYPerdidas (inicial : Saldo) (a : AjustesAlValorDeAdquisicion)
    (h : a.losCriteriosContablesLoEstablecen = false) :
    valorDeAdquisicionAjustado inicial a =
      inicial + (a.beneficiosImputadosSinDistribuir : Int) - (a.perdidasImputadas : Int) := by
  simp [valorDeAdquisicionAjustado, h]

/-- [LIS 43.4, párrafo 2.º] La minoración por la regla contable nunca deja el valor de adquisición por
debajo de cero: «hasta que se anule el referido valor». -/
theorem la_minoracion_noDejaElValorEnNegativo (valor : Saldo) (importe : Centimos) :
    0 ≤ minorarHastaAnular valor importe := by
  unfold minorarHastaAnular
  split
  · next h => exact Int.sub_nonneg.mpr h
  · exact Int.le_refl 0

/-- [LIS 43.5] Circunstancias que excluyen la aplicación del régimen a la agrupación en el período
impositivo. -/
structure CircunstanciasExcluyentes where
  /-- [LIS 43.5] Realiza actividades distintas de las adecuadas a su objeto. -/
  realizaActividadesDistintasDeLasAdecuadasASuObjeto : Bool := false
  /-- [LIS 43.5] Posee, directa o indirectamente, participaciones en sociedades que sean socios suyos. -/
  poseeParticipacionesEnSociedadesQueSeanSociosSuyos : Bool := false
  /-- [LIS 43.5] Dirige o controla, directa o indirectamente, las actividades de sus socios o de
  terceros. -/
  dirigeOControlaActividadesDeSusSociosODeTerceros : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 43.5] ¿Es aplicable el régimen en el período impositivo? No lo es en aquellos en que se realice
cualquiera de las tres circunstancias del apartado, que el precepto enuncia como alternativa. -/
def elRegimenEsAplicableALAagrupacion (c : CircunstanciasExcluyentes) : Bool :=
  !(c.realizaActividadesDistintasDeLasAdecuadasASuObjeto ||
    c.poseeParticipacionesEnSociedadesQueSeanSociosSuyos ||
    c.dirigeOControlaActividadesDeSusSociosODeTerceros)

example : elRegimenEsAplicableALAagrupacion {} = true := by decide
example : elRegimenEsAplicableALAagrupacion
    { poseeParticipacionesEnSociedadesQueSeanSociosSuyos := true } = false := by decide

/-- [LIS 43.5] Basta con realizar actividades distintas de las adecuadas al objeto para que el régimen no
sea aplicable en el período impositivo. -/
theorem actividadDistinta_excluyeElRegimen (c : CircunstanciasExcluyentes)
    (h : c.realizaActividadesDistintasDeLasAdecuadasASuObjeto = true) :
    elRegimenEsAplicableALAagrupacion c = false := by
  simp [elRegimenEsAplicableALAagrupacion, h]

/-- [LIS 43.5] Basta con poseer participaciones en sociedades que sean socios suyos para que el régimen no
sea aplicable en el período impositivo. -/
theorem participacionesEnSocios_excluyenElRegimen (c : CircunstanciasExcluyentes)
    (h : c.poseeParticipacionesEnSociedadesQueSeanSociosSuyos = true) :
    elRegimenEsAplicableALAagrupacion c = false := by
  simp [elRegimenEsAplicableALAagrupacion, h]

/-- [LIS 43.5] Basta con dirigir o controlar las actividades de socios o terceros para que el régimen no
sea aplicable en el período impositivo. -/
theorem dirigirOControlar_excluyeElRegimen (c : CircunstanciasExcluyentes)
    (h : c.dirigeOControlaActividadesDeSusSociosODeTerceros = true) :
    elRegimenEsAplicableALAagrupacion c = false := by
  simp [elRegimenEsAplicableALAagrupacion, h]

/-- [LIS 44.1.a] ¿Soporta la agrupación europea de interés económico el pago de la deuda tributaria? No:
está sujeta a las obligaciones tributarias «a excepción del pago de la deuda tributaria». Tampoco efectúa
pagos fraccionados del art. 40 ni procede para ella la devolución del art. 41. -/
def laAgrupacionEuropeaSoportaElPagoDeLaDeuda (_baseImponible : Centimos) : Centimos := 0

/-- [LIS 44.1.a] ¿Efectúa la agrupación europea de interés económico los pagos fraccionados del art. 40? -/
def laAgrupacionEuropeaEfectuaPagosFraccionados : Bool := false

/-- [LIS 44.1.a] ¿Procede para la agrupación europea de interés económico la devolución del art. 41? -/
def procedeLaDevolucionALaAgrupacionEuropea : Bool := false

example : laAgrupacionEuropeaSoportaElPagoDeLaDeuda (euros 100000) = 0 := by decide
example : laAgrupacionEuropeaEfectuaPagosFraccionados = false := by decide
example : procedeLaDevolucionALaAgrupacionEuropea = false := by decide

/-- [LIS 44.1.b] Parte de los beneficios o pérdidas de la agrupación europea que el socio residente integra
en la base imponible del Impuesto sobre Sociedades o del Impuesto sobre la Renta de las Personas Físicas:
se corrigen aplicando las normas de esta Ley para determinar la base imponible. -/
def parteQueIntegraElSocioResidente (beneficiosOPerdidasDeterminadosEnLaAgrupacion : Saldo)
    (correccionPorLasNormasDeLaLey : Saldo) (s : Socio) : Saldo :=
  if s.esResidenteEnTerritorioEspanol then
    beneficiosOPerdidasDeterminadosEnLaAgrupacion + correccionPorLasNormasDeLaLey
  else 0

example : parteQueIntegraElSocioResidente 100000 5000 {} = 105000 := by decide
example : parteQueIntegraElSocioResidente 100000 5000
    { esResidenteEnTerritorioEspanol := false } = 0 := by decide

/-- [LIS 44.1.b] El socio residente integra la parte que le corresponde de los beneficios o pérdidas de la
agrupación, corregida por las normas de esta Ley, aunque la agrupación no sea residente en territorio
español. -/
theorem el_socioResidente_integraSuParte (b c : Saldo) (s : Socio)
    (h : s.esResidenteEnTerritorioEspanol = true) :
    parteQueIntegraElSocioResidente b c s = b + c := by
  simp [parteQueIntegraElSocioResidente, h]

/-- [LIS 44.1.c] ¿Está sujeto el socio no residente por el Impuesto sobre la Renta de no Residentes? Solo si
la actividad realizada a través de la agrupación da lugar a la existencia de un establecimiento permanente
en territorio español, conforme al art. 13 del texto refundido de dicho Impuesto o al convenio de doble
imposición. -/
def el_socioNoResidenteEstaSujetoPorIRNR (actividadDaEstablecimientoPermanenteEnEspana : Bool) : Bool :=
  actividadDaEstablecimientoPermanenteEnEspana

example : el_socioNoResidenteEstaSujetoPorIRNR false = false := by decide
example : el_socioNoResidenteEstaSujetoPorIRNR true = true := by decide

/-- [LIS 44.1.c] Sin establecimiento permanente en territorio español, la actividad del socio no residente
a través de la agrupación no queda sujeta al Impuesto sobre la Renta de no Residentes. -/
theorem sin_establecimientoPermanente_noHaySujecionPorIRNR :
    el_socioNoResidenteEstaSujetoPorIRNR false = false := by
  simp [el_socioNoResidenteEstaSujetoPorIRNR]

/-- [LIS 44.1.d] ¿Están sujetos a tributación por razón de su distribución los beneficios imputados a los
socios no residentes que ya han sido sometidos a tributación por el Impuesto sobre la Renta de no
Residentes? No. -/
def seSujetaPorLaDistribucion (yaSometidoAlIRNR : Bool) : Bool := !yaSometidoAlIRNR

example : seSujetaPorLaDistribucion true = false := by decide
example : seSujetaPorLaDistribucion false = true := by decide

/-- [LIS 44.1.d] El beneficio imputado al socio no residente que ya ha tributado por el Impuesto sobre la
Renta de no Residentes no vuelve a gravarse por razón de su distribución. -/
theorem el_beneficioYaGravado_noSeGravaAlDistribuirse (h : yaSometidoAlIRNR = true) :
    seSujetaPorLaDistribucion yaSometidoAlIRNR = false := by
  simp [seSujetaPorLaDistribucion, h]

/-- [LIS 44.2] ¿Es aplicable el régimen en el período impositivo? No en aquel en que la agrupación europea
realice actividades distintas a las propias de su objeto o las prohibidas en el apartado 2 del art. 3 del
Reglamento CEE 2137/1985. -/
def elRegimenEsAplicableALaAgrupacionEuropea (realizaActividadesDistintasOProhibidas : Bool) : Bool :=
  !realizaActividadesDistintasOProhibidas

example : elRegimenEsAplicableALaAgrupacionEuropea false = true := by decide
example : elRegimenEsAplicableALaAgrupacionEuropea true = false := by decide

/-- [LIS 44.2] Realizar actividades distintas de las propias del objeto o las prohibidas por el Reglamento
CEE 2137/1985 impide aplicar el régimen en ese período impositivo. -/
theorem actividadesProhibidas_excluyenElRegimenDeLaAgrupacionEuropea
    (h : realizaActividadesDistintasOProhibidas = true) :
    elRegimenEsAplicableALaAgrupacionEuropea realizaActividadesDistintasOProhibidas = false := by
  simp [elRegimenEsAplicableALaAgrupacionEuropea, h]

/-- [LIS 45.1] Regla de valoración del art. 43.4 que la unión temporal de empresas no aplica. -/
inductive ReglaDeValoracionDelArt43 where
  /-- [LIS 45.1] La regla general del art. 43.4: el valor de adquisición se incrementa en los beneficios
  imputados sin distribución y se minora en las pérdidas imputadas. -/
  | general
  /-- [LIS 45.1] La regla del segundo párrafo del art. 43.4, que la unión temporal de empresas no aplica. -/
  | delSegundoParrafoDelArt43_4
  deriving Repr, DecidableEq

/-- [LIS 45.1] ¿Aplica la unión temporal de empresas la regla de valoración del segundo párrafo del
art. 43.4? No: tributa con arreglo al art. 43 «excepto en relación con la regla de valoración establecida
en el segundo párrafo del apartado 4 del citado artículo». -/
def laUnionTemporalAplicaLaReglaDelSegundoParrafo (_r : ReglaDeValoracionDelArt43) : Bool := false

example : laUnionTemporalAplicaLaReglaDelSegundoParrafo .delSegundoParrafoDelArt43_4 = false := by decide
example : laUnionTemporalAplicaLaReglaDelSegundoParrafo .general = false := by decide

/-- [LIS 45.1] La unión temporal de empresas se rige por el art. 43, salvo la regla de valoración del
segundo párrafo de su apartado 4, que no le es aplicable. -/
theorem la_unionTemporal_noAplicaLaReglaDelSegundoParrafo (r : ReglaDeValoracionDelArt43) :
    laUnionTemporalAplicaLaReglaDelSegundoParrafo r = false := by
  simp [laUnionTemporalAplicaLaReglaDelSegundoParrafo]

/-- [LIS 45.1, párrafo 2.º] En las participaciones en uniones temporales de empresas, el valor de adquisición
se minora en el importe de las pérdidas sociales imputadas a los socios. -/
def valorDeAdquisicionEnLaUnionTemporal (valor : Saldo) (perdidasImputadas : Centimos) : Saldo :=
  valor - (perdidasImputadas : Int)

example : valorDeAdquisicionEnLaUnionTemporal 100000 25000 = 75000 := by decide

/-- [LIS 45.2] Beneficios fiscales por las rentas procedentes del extranjero a los que pueden acogerse las
empresas miembros de una unión temporal de empresas que opere en el extranjero. -/
inductive BeneficioPorRentasDelExtranjero where
  /-- [LIS 45.2] Exención para evitar la doble imposición del art. 22. -/
  | exencionDelArt22
  /-- [LIS 45.2] Deducción para evitar la doble imposición del art. 31. -/
  | deduccionDelArt31
  deriving Repr, DecidableEq

/-- [LIS 45.2] ¿Puede acogerse la empresa miembro a alguno de los beneficios por las rentas procedentes del
extranjero? Solo si opera en el extranjero y se cumplen los requisitos del art. 22 o del art. 31. -/
def beneficiosPorRentasDelExtranjero (operaEnElExtranjero : Bool) (cumpleLosRequisitos : Bool) :
    List BeneficioPorRentasDelExtranjero :=
  if operaEnElExtranjero && cumpleLosRequisitos then [.exencionDelArt22, .deduccionDelArt31] else []

example : beneficiosPorRentasDelExtranjero true true = [.exencionDelArt22, .deduccionDelArt31] := by
  decide
example : beneficiosPorRentasDelExtranjero true false = [] := by decide
example : beneficiosPorRentasDelExtranjero false true = [] := by decide

/-- [LIS 45.2] Sin cumplir los requisitos del art. 22 o del art. 31 no hay beneficio por las rentas
procedentes del extranjero, aunque la unión temporal opere en el extranjero. -/
theorem sin_requisitos_noHayBeneficio (h : cumpleLosRequisitos = false) :
    beneficiosPorRentasDelExtranjero operaEnElExtranjero cumpleLosRequisitos = [] := by
  simp [beneficiosPorRentasDelExtranjero, h]

/-- [LIS 45.3] ¿Es aplicable el régimen de la unión temporal de empresas? No en los períodos impositivos en
los que el contribuyente realice actividades distintas a aquellas en que debe consistir su objeto social. -/
def elRegimenEsAplicableALaUnionTemporal (realizaActividadesDistintasDeSuObjetoSocial : Bool) : Bool :=
  !realizaActividadesDistintasDeSuObjetoSocial

example : elRegimenEsAplicableALaUnionTemporal false = true := by decide
example : elRegimenEsAplicableALaUnionTemporal true = false := by decide

/-- [LIS 45.3] Realizar actividades distintas de las del objeto social impide aplicar el régimen en ese
período impositivo. -/
theorem actividadesDistintas_excluyenElRegimenDeLaUnionTemporal
    (h : realizaActividadesDistintasDeSuObjetoSocial = true) :
    elRegimenEsAplicableALaUnionTemporal realizaActividadesDistintasDeSuObjetoSocial = false := by
  simp [elRegimenEsAplicableALaUnionTemporal, h]

/-- [LIS 46.2] Período en que se efectúa la imputación. -/
inductive PeriodoDeLaImputacion where
  /-- [LIS 46.2.a] Cuando el socio o empresa miembro es una entidad sometida a este régimen, en la fecha de
  finalización del período impositivo de la entidad sometida al régimen. -/
  | enLaFechaDeFinalizacionDelPeriodoDeLaEntidad
  /-- [LIS 46.2.b] En los demás supuestos, en el período impositivo siguiente. -/
  | enElPeriodoImpositivoSiguiente
  deriving Repr, DecidableEq

/-- [LIS 46.2] Opción por hacer la imputación de manera continuada en la misma fecha de finalización del
período impositivo de la entidad. -/
structure OpcionDeImputacionContinuada where
  /-- [LIS 46.2.b] Concurre el supuesto de la letra b), que es el único en que cabe optar. -/
  concurreElSupuestoDeLaLetraB : Bool := true
  /-- [LIS 46.2.b] La opción se ha manifestado en la primera declaración del impuesto en que ha de surtir
  efecto. -/
  manifestadaEnLaPrimeraDeclaracion : Bool := false
  /-- [LIS 46.2.b] La opción se mantiene durante tres años. -/
  mantenidaDuranteTresAnios : Bool := true
  /-- [LIS 46.2.b] El contribuyente quiere la imputación continuada en la misma fecha de finalización del
  período impositivo de la entidad. -/
  eligeLaImputacionContinuada : Bool := true
  deriving Repr, DecidableEq

/-- [LIS 46.2.b] ¿Produce efectos la opción por la imputación continuada? Solo si concurre el supuesto de
la letra b), la opción se manifestó en la primera declaración y se mantiene durante tres años. -/
def laOpcionProduceEfectos (o : OpcionDeImputacionContinuada) : Bool :=
  o.concurreElSupuestoDeLaLetraB && o.manifestadaEnLaPrimeraDeclaracion && o.mantenidaDuranteTresAnios

/-- [LIS 46.2] Período de la imputación cuando el socio no es entidad sometida a este régimen. -/
def periodoDeLaImputacion (o : OpcionDeImputacionContinuada) :
    PeriodoDeLaImputacion :=
  if laOpcionProduceEfectos o && o.eligeLaImputacionContinuada then
    .enLaFechaDeFinalizacionDelPeriodoDeLaEntidad
  else .enElPeriodoImpositivoSiguiente

example : periodoDeLaImputacion {} = .enElPeriodoImpositivoSiguiente := by decide
example : periodoDeLaImputacion { manifestadaEnLaPrimeraDeclaracion := true } =
    .enLaFechaDeFinalizacionDelPeriodoDeLaEntidad := by decide
example : periodoDeLaImputacion
    { manifestadaEnLaPrimeraDeclaracion := true, mantenidaDuranteTresAnios := false } =
    .enElPeriodoImpositivoSiguiente := by decide

/-- [LIS 46.2.b] La opción no manifestada en la primera declaración del impuesto en que ha de surtir efecto
no desplaza la imputación al período impositivo siguiente. -/
theorem la_opcionNoManifestada_noDesplazaLaImputacion (o : OpcionDeImputacionContinuada)
    (h : o.manifestadaEnLaPrimeraDeclaracion = false) :
    periodoDeLaImputacion o = .enElPeriodoImpositivoSiguiente := by
  simp [periodoDeLaImputacion, laOpcionProduceEfectos, h]

/-- [LIS 46.2.b] La opción que no se mantiene durante tres años no produce la imputación continuada: el
precepto exige mantenerla «durante tres años». -/
theorem la_opcionNoMantenida_noProduceEfectos (o : OpcionDeImputacionContinuada)
    (h : o.mantenidaDuranteTresAnios = false) : laOpcionProduceEfectos o = false := by
  simp [laOpcionProduceEfectos, h]

/-- [LIS 47] Relación de socios o empresas miembros que debe acompañar a la declaración del Impuesto. -/
structure RelacionDeSocios where
  /-- [LIS 47] Se presenta conjuntamente con la declaración del Impuesto sobre Sociedades. -/
  sePresentaConLaDeclaracion : Bool := true
  /-- [LIS 47] Comprende las personas que ostentan los derechos inherentes o la cualidad de socio o empresa
  miembro el último día del período impositivo de la entidad. -/
  comprendeALosSociosDelUltimoDia : Bool := true
  /-- [LIS 47] Expresa la proporción en la que cada uno participa en los resultados de la entidad. -/
  expresaLaProporcionDeCadaUno : Bool := true
  deriving Repr, DecidableEq

/-- [LIS 47] ¿Cumple la entidad la obligación de identificar a sus socios o empresas miembros? -/
def RelacionDeSocios.cumpleElArt47 (r : RelacionDeSocios) : Bool :=
  r.sePresentaConLaDeclaracion && r.comprendeALosSociosDelUltimoDia && r.expresaLaProporcionDeCadaUno

example : ({} : RelacionDeSocios).cumpleElArt47 = true := by decide
example : ({ expresaLaProporcionDeCadaUno := false } : RelacionDeSocios).cumpleElArt47 = false := by decide

/-- [LIS 47] La relación que no expresa la proporción en que cada socio participa en los resultados no
cumple la obligación del artículo. -/
theorem sin_laProporcion_noSeCumpleElArt47 (r : RelacionDeSocios)
    (h : r.expresaLaProporcionDeCadaUno = false) : r.cumpleElArt47 = false := by
  simp [RelacionDeSocios.cumpleElArt47, h]

/-! ## Capítulo III. Entidades dedicadas al arrendamiento de vivienda (arts. 48 y 49) -/

/-- [LIS 48.1] Dependencias, espacios y servicios que se asimilan a la vivienda arrendada: el mobiliario,
los trasteros, las plazas de garaje con el máximo de dos, y cualesquiera otras dependencias, espacios
arrendados o servicios cedidos como accesorios de la finca por el mismo arrendador. -/
structure AnexosDeLaVivienda where
  /-- [LIS 48.1] Se arrienda mobiliario como accesorio de la finca. -/
  mobiliario : Bool := true
  /-- [LIS 48.1] Se arriendan trasteros como accesorios de la finca. -/
  trasteros : Bool := true
  /-- [LIS 48.1] Número de plazas de garaje arrendadas como accesorias de la finca; el precepto asimila «las
  plazas de garaje con el máximo de dos». -/
  plazasDeGaraje : Nat := 0
  /-- [LIS 48.1] Otras dependencias o espacios arrendados como accesorios. -/
  otrasDependencias : Bool := false
  /-- [LIS 48.1] Se arrienda algún local de negocio, que el precepto excluye de la asimilación. -/
  localesDeNegocio : Bool := false
  /-- [LIS 48.1] Unos y otros se arriendan conjuntamente con la vivienda. -/
  seArriendanConjuntamenteConLaVivienda : Bool := true
  deriving Repr, DecidableEq

/-- [LIS 48.1] ¿Se asimilan a la vivienda los anexos? Se exige que se arrienden conjuntamente con ella, que
no haya locales de negocio y que las plazas de garaje no pasen de dos. -/
def AnexosDeLaVivienda.seAsimilanAVivienda (a : AnexosDeLaVivienda) : Bool :=
  a.seArriendanConjuntamenteConLaVivienda && !a.localesDeNegocio && decide (a.plazasDeGaraje ≤ 2)

example : ({} : AnexosDeLaVivienda).seAsimilanAVivienda = true := by decide
example : ({ plazasDeGaraje := 2 } : AnexosDeLaVivienda).seAsimilanAVivienda = true := by decide
example : ({ plazasDeGaraje := 3 } : AnexosDeLaVivienda).seAsimilanAVivienda = false := by decide
example : ({ localesDeNegocio := true } : AnexosDeLaVivienda).seAsimilanAVivienda = false := by decide
example : ({ seArriendanConjuntamenteConLaVivienda := false } : AnexosDeLaVivienda).seAsimilanAVivienda =
    false := by decide

/-- [LIS 48.1] La tercera plaza de garaje no se asimila a la vivienda: el precepto pone «el máximo de dos». -/
theorem la_terceraPlazaDeGaraje_noSeAsimila (a : AnexosDeLaVivienda) (h : a.plazasDeGaraje = 3) :
    a.seAsimilanAVivienda = false := by
  simp [AnexosDeLaVivienda.seAsimilanAVivienda, h]

/-- [LIS 48.1] Un local de negocio no se asimila a la vivienda aunque se arriende con ella: el precepto los
excluye expresamente. -/
theorem el_localDeNegocio_noSeAsimila (a : AnexosDeLaVivienda) (h : a.localesDeNegocio = true) :
    a.seAsimilanAVivienda = false := by
  simp [AnexosDeLaVivienda.seAsimilanAVivienda, h]

/-- [LIS 48.1] Los anexos que no se arriendan conjuntamente con la vivienda no se asimilan a ella. -/
theorem los_anexosSueltos_noSeAsimilan (a : AnexosDeLaVivienda)
    (h : a.seArriendanConjuntamenteConLaVivienda = false) : a.seAsimilanAVivienda = false := by
  simp [AnexosDeLaVivienda.seAsimilanAVivienda, h]

/-- [LIS 48 y 49] Vivienda arrendada por la entidad, con los datos que el capítulo necesita. -/
structure Vivienda where
  /-- [LIS 48.1] El contrato es de arrendamiento de vivienda de los del art. 2.1 de la Ley 29/1994 y cumple
  sus requisitos; si no, no es «arrendamiento de vivienda» a efectos del régimen. -/
  esArrendamientoDeViviendaDelArt2_1DeLaLAU : Bool := true
  /-- [LIS 48.2.a] La vivienda está arrendada u ofrecida en arrendamiento «en todo momento» del período
  impositivo. -/
  arrendadaUOfrecidaEnTodoMomento : Bool := true
  /-- [LIS 48.2.b] Años de permanencia computables desde el momento que fija la letra b). -/
  aniosDePermanenciaComputables : Nat := 3
  /-- [LIS 48.2.c] La actividad de arrendamiento está contabilizada separadamente para este inmueble. -/
  contabilizadaSeparadamente : Bool := true
  /-- [LIS 48.1] Anexos arrendados con la vivienda. -/
  anexos : AnexosDeLaVivienda := {}
  /-- [LIS 49.2] Ingreso íntegro obtenido con la vivienda. -/
  ingresoIntegro : Centimos := 0
  /-- [LIS 49.2] Gastos fiscalmente deducibles directamente relacionados con la obtención de ese ingreso. -/
  gastosDeduciblesDirectamenteRelacionados : Centimos := 0
  /-- [LIS 49.2] Parte de los gastos generales que corresponda proporcionalmente al citado ingreso. -/
  gastosGeneralesProporcionales : Centimos := 0
  /-- [LIS 49.2, párrafo 2.º] Correcciones derivadas de la aplicación del régimen de los contratos de
  arrendamiento financiero del Capítulo XII, que no se tienen en cuenta para calcular la renta bonificada. -/
  correccionesDelRegimenDeArrendamientoFinanciero : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIS 48.2.b] ¿Cumple la vivienda la permanencia de tres años? -/
def Vivienda.cumpleLaPermanencia (v : Vivienda) : Bool :=
  decide (3 ≤ v.aniosDePermanenciaComputables)

/-- [LIS 49.2] Renta que se bonifica de cada vivienda: el ingreso íntegro, minorado en los gastos
fiscalmente deducibles directamente relacionados y en la parte proporcional de los gastos generales. -/
def Vivienda.rentaBonificable (v : Vivienda) : Centimos :=
  v.ingresoIntegro - v.gastosDeduciblesDirectamenteRelacionados - v.gastosGeneralesProporcionales

/-- [LIS 49.1] ¿Tiene la vivienda derecho a la bonificación? Ha de ser arrendamiento de vivienda del art. 2.1
de la Ley 29/1994, permanecer arrendada u ofrecida los tres años y estar contabilizada separadamente. -/
def Vivienda.tieneDerechoALaBonificacion (v : Vivienda) : Bool :=
  v.esArrendamientoDeViviendaDelArt2_1DeLaLAU && v.cumpleLaPermanencia && v.contabilizadaSeparadamente

example : ({} : Vivienda).cumpleLaPermanencia = true := by decide
example : ({ aniosDePermanenciaComputables := 2 } : Vivienda).cumpleLaPermanencia = false := by decide
/-- [LIS 49.2] Vivienda con 1.000 euros de ingreso íntegro, 200 euros de gastos fiscalmente deducibles
directamente relacionados y 100 euros de gastos generales imputables. -/
def viviendaDeEjemplo : Vivienda :=
  { ingresoIntegro := euros 1000, gastosDeduciblesDirectamenteRelacionados := euros 200,
    gastosGeneralesProporcionales := euros 100 }

example : viviendaDeEjemplo.rentaBonificable = euros 700 := by decide
example : ({ aniosDePermanenciaComputables := 2 } : Vivienda).tieneDerechoALaBonificacion = false := by
  decide

/-- [LIS 48.2.b] La vivienda que no permanece arrendada u ofrecida los tres años pierde la bonificación que
le hubiera correspondido. -/
theorem sin_permanenciaDeTresAnios_noHayBonificacion (v : Vivienda)
    (h : v.cumpleLaPermanencia = false) : v.tieneDerechoALaBonificacion = false := by
  simp [Vivienda.tieneDerechoALaBonificacion, h]

/-- [LIS 49.2, párrafo 2.º] Las correcciones del régimen de los contratos de arrendamiento financiero no se
tienen en cuenta al calcular la renta que se bonifica. -/
theorem las_correccionesDelArrendamientoFinanciero_noAlteranLaRenta (v : Vivienda) (c : Centimos) :
    ({ v with correccionesDelRegimenDeArrendamientoFinanciero := c } : Vivienda).rentaBonificable =
      v.rentaBonificable := by
  simp [Vivienda.rentaBonificable]

/-- [LIS 48.2] Sociedad que desarrolla la actividad de arrendamiento de viviendas. -/
structure EntidadArrendadoraDeVivienda where
  /-- [LIS 48.1] La actividad económica principal es el arrendamiento de viviendas situadas en territorio
  español que ha construido, promovido o adquirido. -/
  actividadEconomicaPrincipalEsElArrendamientoDeViviendas : Bool := true
  /-- [LIS 48.1] Las viviendas están situadas en territorio español. -/
  viviendasSituadasEnTerritorioEspanol : Bool := true
  /-- [LIS 48] Viviendas de la entidad. -/
  viviendas : List Vivienda := []
  /-- [LIS 48.2.d] Rentas del período impositivo. -/
  rentasDelPeriodo : Centimos := 0
  /-- [LIS 48.2.d] Rentas derivadas de la transmisión de los inmuebles arrendados una vez transcurrido el
  período mínimo de mantenimiento, que se excluyen del cómputo. -/
  rentasDeTransmisionTrasElPeriodoMinimo : Centimos := 0
  /-- [LIS 48.2.d] Rentas del período susceptibles de generar rentas con derecho a la bonificación. -/
  rentasSusceptiblesDeBonificacion : Centimos := 0
  /-- [LIS 48.2.d] Valor del activo de la entidad. -/
  valorDelActivo : Centimos := 0
  /-- [LIS 48.2.d] Parte del valor del activo susceptible de generar rentas con derecho a la bonificación. -/
  valorDelActivoSusceptibleDeGenerarRentasBonificadas : Centimos := 0
  /-- [LIS 48.4] Le resulta de aplicación alguno de los restantes regímenes especiales del Título VII
  —excepto los cuatro que el apartado exceptúa—, lo que le impide optar por este capítulo. -/
  leResultaDeAplicacionOtroRegimenEspecialIncompatible : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 48.2.a] Número de viviendas arrendadas u ofrecidas en arrendamiento por la entidad en el período
impositivo. -/
def EntidadArrendadoraDeVivienda.numeroDeViviendas (e : EntidadArrendadoraDeVivienda) : Nat :=
  sumaCentimos (e.viviendas.map fun v => if v.arrendadaUOfrecidaEnTodoMomento then 1 else 0)

/-- [LIS 48.2.a] ¿Se alcanza el número mínimo de ocho viviendas? -/
def EntidadArrendadoraDeVivienda.cumpleElNumeroMinimo (e : EntidadArrendadoraDeVivienda) : Bool :=
  decide (8 ≤ e.numeroDeViviendas)

/-- [LIS 48.2] ¿Son todas las viviendas arrendamientos de vivienda del art. 2.1 de la Ley 29/1994? -/
def EntidadArrendadoraDeVivienda.todasSonArrendamientosDeVivienda
    (e : EntidadArrendadoraDeVivienda) : Bool :=
  e.viviendas.all fun v => v.esArrendamientoDeViviendaDelArt2_1DeLaLAU

/-- [LIS 48.2.c] ¿Están todas las viviendas contabilizadas separadamente? -/
def EntidadArrendadoraDeVivienda.todasEstanContabilizadasSeparadamente
    (e : EntidadArrendadoraDeVivienda) : Bool :=
  e.viviendas.all fun v => v.contabilizadaSeparadamente

/-- [LIS 48.2.d] ¿Representa la parte al menos el 55 por ciento del total? Se comprueba sin dividir, para no
truncar: `parte * 100 ≥ 55 * total`. -/
def representaAlMenosEl55PorCiento (parte total : Centimos) : Bool :=
  decide (55 * total ≤ parte * 100)

/-- [LIS 48.2.d] ¿Se cumple el requisito de porcentajes cuando hay actividades complementarias? Basta con una
de las dos magnitudes: el 55 por ciento de las rentas —excluidas las de transmisión una vez transcurrido el
período mínimo— o el 55 por ciento del valor del activo susceptible de generar rentas bonificables. -/
def EntidadArrendadoraDeVivienda.cumpleElRequisitoDeLosPorcentajes
    (e : EntidadArrendadoraDeVivienda) : Bool :=
  representaAlMenosEl55PorCiento e.rentasSusceptiblesDeBonificacion
      (e.rentasDelPeriodo - e.rentasDeTransmisionTrasElPeriodoMinimo) ||
    representaAlMenosEl55PorCiento e.valorDelActivoSusceptibleDeGenerarRentasBonificadas e.valorDelActivo

/-- [LIS 48.2] ¿Cumple la entidad los requisitos del apartado 2 —salvo la permanencia de la letra b), que el
propio precepto hace valer vivienda a vivienda— para acogerse al régimen? Se exigen la actividad económica
principal, la situación de las viviendas en territorio español, el mínimo de ocho, la contabilización
separada y el doble porcentaje del 55 por ciento. -/
def EntidadArrendadoraDeVivienda.cumpleLosRequisitosDelArt48
    (e : EntidadArrendadoraDeVivienda) : Bool :=
  e.actividadEconomicaPrincipalEsElArrendamientoDeViviendas && e.viviendasSituadasEnTerritorioEspanol &&
    e.cumpleElNumeroMinimo && e.todasSonArrendamientosDeVivienda &&
    e.todasEstanContabilizadasSeparadamente && e.cumpleElRequisitoDeLosPorcentajes &&
    !e.leResultaDeAplicacionOtroRegimenEspecialIncompatible

example : EntidadArrendadoraDeVivienda.cumpleElNumeroMinimo { viviendas := List.replicate 8 {} } = true := by
  decide
example : EntidadArrendadoraDeVivienda.cumpleElNumeroMinimo { viviendas := List.replicate 7 {} } = false := by
  decide
example : representaAlMenosEl55PorCiento 55 100 = true := by decide
example : representaAlMenosEl55PorCiento 54 100 = false := by decide

/-- [LIS 48.2] Con siete viviendas no se cumple el mínimo de ocho del apartado 2.a). -/
theorem con_sieteViviendas_noSeCumpleElMinimo (e : EntidadArrendadoraDeVivienda)
    (h : e.numeroDeViviendas = 7) : e.cumpleElNumeroMinimo = false := by
  simp [EntidadArrendadoraDeVivienda.cumpleElNumeroMinimo, h]

/-- [LIS 48.4] Otro régimen especial del Título VII que concurre con el de arrendamiento de vivienda. -/
inductive OtroRegimenEspecial where
  /-- No concurre ningún otro régimen especial. -/
  | ninguno
  /-- [LIS 48.4] Régimen de consolidación fiscal, que no impide optar. -/
  | consolidacionFiscal
  /-- [LIS 48.4] Régimen de transparencia fiscal internacional, que no impide optar. -/
  | transparenciaFiscalInternacional
  /-- [LIS 48.4] Régimen de las fusiones, escisiones, aportaciones de activo y canje de valores, que no
  impide optar. -/
  | reestructuraciones
  /-- [LIS 48.4] Régimen de determinados contratos de arrendamiento financiero, que no impide optar. -/
  | arrendamientoFinanciero
  /-- [LIS 48.4] Cualquier otro régimen especial del Título VII, que sí impide optar. -/
  | otroDeLosDelTituloVII
  deriving Repr, DecidableEq

/-- [LIS 48.4] ¿Impide el régimen concurrente optar por el régimen de las entidades dedicadas al
arrendamiento de vivienda? Solo los que el apartado no exceptúa. -/
def impideOptarPorElArrendamientoDeVivienda : OtroRegimenEspecial → Bool
  | .ninguno => false
  | .consolidacionFiscal => false
  | .transparenciaFiscalInternacional => false
  | .reestructuraciones => false
  | .arrendamientoFinanciero => false
  | .otroDeLosDelTituloVII => true

example : impideOptarPorElArrendamientoDeVivienda .consolidacionFiscal = false := by decide
example : impideOptarPorElArrendamientoDeVivienda .arrendamientoFinanciero = false := by decide
example : impideOptarPorElArrendamientoDeVivienda .otroDeLosDelTituloVII = true := by decide

/-- [LIS 48.4] El régimen de consolidación fiscal no impide optar por el de las entidades dedicadas al
arrendamiento de vivienda: el apartado lo exceptúa expresamente. -/
theorem la_consolidacionFiscal_noImpideOptar :
    impideOptarPorElArrendamientoDeVivienda .consolidacionFiscal = false := by
  simp [impideOptarPorElArrendamientoDeVivienda]

/-- [LIS 48.4] Un régimen especial del Título VII distinto de los cuatro exceptuados impide optar por el
régimen del arrendamiento de vivienda. -/
theorem otroRegimenEspecial_siImpideOptar (r : OtroRegimenEspecial)
    (h : r = .otroDeLosDelTituloVII) : impideOptarPorElArrendamientoDeVivienda r = true := by
  simp [impideOptarPorElArrendamientoDeVivienda, h]

/-- [LIS 48.4, párrafo 2.º] Régimen por el que puede optar la entidad a la que le resultan de aplicación los
incentivos fiscales para las empresas de reducida dimensión del Capítulo XI. -/
inductive RegimenPorElQueOpta where
  /-- [LIS 48.4, párrafo 2.º] Los incentivos fiscales del Capítulo XI. -/
  | incentivosDeReducidaDimension
  /-- [LIS 48.4, párrafo 2.º] El régimen del capítulo de las entidades dedicadas al arrendamiento de
  vivienda. -/
  | arrendamientoDeVivienda
  deriving Repr, DecidableEq

/-- [LIS 48.4, párrafo 2.º] ¿Qué régimen aplica la entidad? La que puede acogerse a los incentivos del
Capítulo XI puede optar entre ellos y este capítulo; las demás solo pueden aplicar este. -/
def regimenPorElQuePuedeOptar (leEsAplicableElCapituloXI : Bool)
    (optaPorLosIncentivosDelCapituloXI : Bool) : RegimenPorElQueOpta :=
  if leEsAplicableElCapituloXI && optaPorLosIncentivosDelCapituloXI then
    .incentivosDeReducidaDimension
  else .arrendamientoDeVivienda

example : regimenPorElQuePuedeOptar true true = .incentivosDeReducidaDimension := by decide
example : regimenPorElQuePuedeOptar true false = .arrendamientoDeVivienda := by decide
example : regimenPorElQuePuedeOptar false true = .arrendamientoDeVivienda := by decide

/-- [LIS 48.4, párrafo 2.º] La entidad a la que no le resultan de aplicación los incentivos del Capítulo XI
no puede optar por ellos: le queda el régimen de este capítulo. -/
theorem sin_incentivosDeReducidaDimension_noHayOpcion (leEsAplicableElCapituloXI
    optaPorLosIncentivosDelCapituloXI : Bool) (h : leEsAplicableElCapituloXI = false) :
    regimenPorElQuePuedeOptar leEsAplicableElCapituloXI optaPorLosIncentivosDelCapituloXI =
      .arrendamientoDeVivienda := by
  simp [regimenPorElQuePuedeOptar, h]

/-- [LIS 48.3] Comunicación de la opción y de la renuncia al régimen. -/
structure OpcionYRenuncia where
  /-- [LIS 48.3] La opción se ha comunicado a la Administración tributaria. -/
  seHaComunicadoLaOpcion : Bool := true
  /-- [LIS 48.3] El período impositivo finaliza con posterioridad a la comunicación. -/
  elPeriodoFinalizaConPosterioridadALaComunicacion : Bool := true
  /-- [LIS 48.3] Se ha comunicado a la Administración tributaria la renuncia al régimen antes de la conclusión
  del período impositivo. -/
  seHaComunicadoLaRenuncia : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 48.3] ¿Se aplica el régimen en el período impositivo? Sí en el que finalice con posterioridad a la
comunicación de la opción y en los sucesivos que concluyan antes de que se comunique la renuncia. -/
def seAplicaElRegimenDeArrendamientoDeVivienda (o : OpcionYRenuncia) : Bool :=
  o.seHaComunicadoLaOpcion && o.elPeriodoFinalizaConPosterioridadALaComunicacion &&
    !o.seHaComunicadoLaRenuncia

example : seAplicaElRegimenDeArrendamientoDeVivienda {} = true := by decide
example : seAplicaElRegimenDeArrendamientoDeVivienda { seHaComunicadoLaRenuncia := true } = false := by
  decide
example : seAplicaElRegimenDeArrendamientoDeVivienda
    { elPeriodoFinalizaConPosterioridadALaComunicacion := false } = false := by decide

/-- [LIS 48.3] La renuncia comunicada impide aplicar el régimen en el período impositivo. -/
theorem la_renuncia_impideAplicarElRegimen (o : OpcionYRenuncia)
    (h : o.seHaComunicadoLaRenuncia = true) : seAplicaElRegimenDeArrendamientoDeVivienda o = false := by
  simp [seAplicaElRegimenDeArrendamientoDeVivienda, h]

/-- [LIS 48.3] Sin comunicación de la opción no hay régimen: el período impositivo no puede ser el que finalice
con posterioridad a una comunicación que no existe. -/
theorem sin_comunicacionDeLaOpcion_noHayRegimen (o : OpcionYRenuncia)
    (h : o.seHaComunicadoLaOpcion = false) : seAplicaElRegimenDeArrendamientoDeVivienda o = false := by
  simp [seAplicaElRegimenDeArrendamientoDeVivienda, h]

/-- [LIS 49.1] Cuota íntegra correspondiente a las rentas de las viviendas que tienen derecho a la
bonificación, calculada al tipo de gravamen que se aplique. -/
def cuotaIntegraDeLasViviendasBonificables (tipo : PuntosBasicos)
    (e : EntidadArrendadoraDeVivienda) : Centimos :=
  sumaCentimos (e.viviendas.map fun v =>
    if v.tieneDerechoALaBonificacion then aplicarTipo (v.rentaBonificable) tipo else 0)

/-- [LIS 49.1] Bonificación del 40 por ciento de la parte de cuota íntegra que corresponda a las rentas
derivadas del arrendamiento de viviendas que cumplan los requisitos del artículo anterior. -/
def bonificacionDelPeriodo (tipo : PuntosBasicos) (e : EntidadArrendadoraDeVivienda) : Centimos :=
  if e.cumpleLosRequisitosDelArt48 then
    aplicarPorcentaje (cuotaIntegraDeLasViviendasBonificables tipo e) 40
  else 0

/-- [LIS 48] Ocho viviendas arrendadas, cada una con un ingreso íntegro de 1.000 euros y 200 euros de gastos
directamente relacionados. -/
def ochoViviendas : List Vivienda :=
  [ { ingresoIntegro := euros 1000, gastosDeduciblesDirectamenteRelacionados := euros 200 },
    { ingresoIntegro := euros 1000, gastosDeduciblesDirectamenteRelacionados := euros 200 },
    { ingresoIntegro := euros 1000, gastosDeduciblesDirectamenteRelacionados := euros 200 },
    { ingresoIntegro := euros 1000, gastosDeduciblesDirectamenteRelacionados := euros 200 },
    { ingresoIntegro := euros 1000, gastosDeduciblesDirectamenteRelacionados := euros 200 },
    { ingresoIntegro := euros 1000, gastosDeduciblesDirectamenteRelacionados := euros 200 },
    { ingresoIntegro := euros 1000, gastosDeduciblesDirectamenteRelacionados := euros 200 },
    { ingresoIntegro := euros 1000, gastosDeduciblesDirectamenteRelacionados := euros 200 } ]

/-- [LIS 48.1 y 48.2] Sociedad con ocho viviendas arrendadas en las condiciones del capítulo. -/
def entidadConOchoViviendas : EntidadArrendadoraDeVivienda :=
  { viviendas := ochoViviendas, rentasDelPeriodo := euros 8000,
    rentasSusceptiblesDeBonificacion := euros 8000, valorDelActivo := euros 2000000,
    valorDelActivoSusceptibleDeGenerarRentasBonificadas := euros 1600000 }

example : entidadConOchoViviendas.cumpleLosRequisitosDelArt48 = true := by decide
example : bonificacionDelPeriodo 2500 entidadConOchoViviendas = euros 640 := by decide
example : bonificacionDelPeriodo 2500 { entidadConOchoViviendas with viviendas := ochoViviendas.drop 1 } =
    0 := by decide

/-- [LIS 49.1] Con ocho viviendas de 800 euros de renta bonificable cada una y un tipo del 25 por ciento, la
cuota íntegra bonificable es de 1.600 euros y la bonificación del 40 por ciento, de 640 euros. -/
theorem la_bonificacion_esElCuarentaPorCiento :
    bonificacionDelPeriodo 2500 entidadConOchoViviendas = euros 640 := by decide

/-- [LIS 49.1] Sin cumplir los requisitos del art. 48 no hay bonificación, por mucha cuota que corresponda a
las rentas de las viviendas. -/
theorem sin_requisitos_noHayBonificacion (tipo : PuntosBasicos) (e : EntidadArrendadoraDeVivienda)
    (h : e.cumpleLosRequisitosDelArt48 = false) : bonificacionDelPeriodo tipo e = 0 := by
  simp [bonificacionDelPeriodo, h]

/-- [LIS 49.1, párrafo 2.º] ¿Cabe aplicar la reserva de capitalización del art. 25 sobre una renta bonificada?
No: la bonificación es incompatible con ella «en relación con las rentas bonificadas». -/
def reservaDeCapitalizacionSobreLaRenta (esRentaBonificada : Bool) (importe : Centimos) : Centimos :=
  if esRentaBonificada then 0 else importe

example : reservaDeCapitalizacionSobreLaRenta true (euros 10000) = 0 := by decide
example : reservaDeCapitalizacionSobreLaRenta false (euros 10000) = euros 10000 := by decide

/-- [LIS 49.1, párrafo 2.º] La renta bonificada no puede ser base de la reserva de capitalización. -/
theorem la_rentaBonificada_noEsBaseDeLaReservaDeCapitalizacion (importe : Centimos) :
    reservaDeCapitalizacionSobreLaRenta true importe = 0 := by
  simp [reservaDeCapitalizacionSobreLaRenta]

/-- [LIS 49.3] Exención del art. 21 aplicable a los dividendos o participaciones en beneficios distribuidos con
cargo a rentas bonificadas: sobre el 50 por ciento de su importe. El primer beneficio distribuido se considera
procedente de rentas no bonificadas, de modo que se rige por la regla general. -/
def exencionDelDividendo (esElPrimerBeneficioDistribuido : Bool) (importe : Centimos) : Centimos :=
  if esElPrimerBeneficioDistribuido then importe else aplicarPorcentaje importe 50

example : exencionDelDividendo true (euros 10000) = euros 10000 := by decide
example : exencionDelDividendo false (euros 10000) = euros 5000 := by decide

/-- [LIS 49.3] El dividendo distribuido con cargo a rentas bonificadas solo goza de la exención del art. 21
sobre el 50 por ciento de su importe. -/
theorem el_dividendoConCargoARentasBonificadas_seEximeALaMitad (importe : Centimos) :
    exencionDelDividendo false importe = importe * 50 / 100 := by
  simp [exencionDelDividendo, aplicarPorcentaje]

/-- [LIS 49.3, párrafo 1.º] El primer beneficio distribuido se considera procedente de rentas no bonificadas: no
se le aplica la regla del 50 por ciento. -/
theorem el_primerBeneficio_noEsBonificado (importe : Centimos) :
    exencionDelDividendo true importe = importe := by
  simp [exencionDelDividendo]

/-- [LIS 48.2.b] Importe de las bonificaciones que deben ingresarse cuando una vivienda incumple la
permanencia: las aplicadas en la totalidad de los períodos impositivos en que resultó de aplicación el
régimen, sin perjuicio de intereses de demora, recargos y sanciones. -/
def importeAIngresarPorIncumplimientoDeLaPermanencia
    (bonificacionesAplicadasEnTodosLosPeriodos : Centimos) : Centimos :=
  bonificacionesAplicadasEnTodosLosPeriodos

example : importeAIngresarPorIncumplimientoDeLaPermanencia (euros 640) = euros 640 := by decide

/-! ## Capítulo IV. Sociedades y fondos de capital-riesgo y sociedades de desarrollo industrial regional
(arts. 50 y 51) -/

/-- [LIS 21.1, 50.2 y 51] Requisito de participación del art. 21.1: un porcentaje mínimo de participación y un
tiempo mínimo de tenencia. -/
structure RequisitoDeParticipacion where
  /-- Porcentaje de participación en el capital o en los fondos propios. -/
  porcentajeDeParticipacion : PuntosBasicos := 0
  /-- Meses de tenencia de la participación. -/
  mesesDeTenencia : Nat := 0
  deriving Repr, DecidableEq

/-- [LIS 21.1] ¿Se cumple el requisito de participación del art. 21.1? Se exige el 5 por ciento y un año de
tenencia, que son los mínimos que el art. 21.1 fija con carácter general. -/
def RequisitoDeParticipacion.cumpleElArt21_1 (r : RequisitoDeParticipacion) : Bool :=
  decide (500 ≤ r.porcentajeDeParticipacion) && decide (12 ≤ r.mesesDeTenencia)

/-- [LIS 50.2, 50.5 y 51] ¿Cabe aplicar la exención del art. 21.1 sin mirar el porcentaje de participación ni el
tiempo de tenencia? Solo en los supuestos en que el precepto lo dispensa: los dividendos y participaciones en
beneficios procedentes de las sociedades que las entidades de capital-riesgo promuevan o fomenten (art. 50.2) y
los percibidos de las sociedades participadas por las sociedades de desarrollo industrial regional (art. 51). La
dispensa no opera, sin embargo, cuando concurre alguna de las causas del art. 50.5, que excluye «lo dispuesto en
este artículo». -/
def aplicaLaExencionDelArt21_1 (laDispensaDelRequisitoConcurre : Bool)
    (r : RequisitoDeParticipacion) (concurreCausaDeExclusionDelApartado5 : Bool := false) : Bool :=
  !concurreCausaDeExclusionDelApartado5 && (laDispensaDelRequisitoConcurre || r.cumpleElArt21_1)

example : aplicaLaExencionDelArt21_1 true { porcentajeDeParticipacion := 0, mesesDeTenencia := 0 } = true := by
  decide
example : aplicaLaExencionDelArt21_1 false { porcentajeDeParticipacion := 0, mesesDeTenencia := 0 } =
    false := by decide
example : aplicaLaExencionDelArt21_1 false { porcentajeDeParticipacion := 500, mesesDeTenencia := 12 } =
    true := by decide
example : aplicaLaExencionDelArt21_1 true { porcentajeDeParticipacion := 0, mesesDeTenencia := 0 } true =
    false := by decide

/-- [LIS 50.2 y 51] Cuando la dispensa concurre, el porcentaje de participación y el tiempo de tenencia son
indiferentes: dos percepciones con participaciones distintas gozan de la misma exención. -/
theorem la_dispensa_haceIndiferenteLaParticipacion (laDispensaDelRequisitoConcurre : Bool)
    (h : laDispensaDelRequisitoConcurre = true) (r r' : RequisitoDeParticipacion) :
    aplicaLaExencionDelArt21_1 laDispensaDelRequisitoConcurre r =
      aplicaLaExencionDelArt21_1 laDispensaDelRequisitoConcurre r' := by
  simp [aplicaLaExencionDelArt21_1, h]

/-- [LIS 50.5] La causa de exclusión del apartado 5 —renta obtenida a través de un paraíso fiscal o adquirente
residente en él— alcanza a todo el artículo: deja sin efecto también la dispensa del requisito de participación a
los dividendos del apartado 2. -/
theorem la_exclusion_delApartado5_alcanzaALosDividendosDelApartado2
    (laDispensaDelRequisitoConcurre : Bool) (r : RequisitoDeParticipacion) :
    aplicaLaExencionDelArt21_1 laDispensaDelRequisitoConcurre r true = false := by
  simp [aplicaLaExencionDelArt21_1]

/-- [LIS 51] ¿Gozan de la exención del art. 21.1 los dividendos o participaciones en beneficios percibidos de las
sociedades participadas por las sociedades de desarrollo industrial regional reguladas en la Ley 18/1982? Sí,
cualquiera que sea el porcentaje de participación y el tiempo de tenencia. -/
def exencionDeLosDividendosDeLasParticipadasPorLasSociedadesDeDesarrolloIndustrialRegional
    (r : RequisitoDeParticipacion) : Bool :=
  aplicaLaExencionDelArt21_1 true r

example : exencionDeLosDividendosDeLasParticipadasPorLasSociedadesDeDesarrolloIndustrialRegional
    { porcentajeDeParticipacion := 100, mesesDeTenencia := 0 } = true := by decide
example : aplicaLaExencionDelArt21_1 false { porcentajeDeParticipacion := 100, mesesDeTenencia := 0 } =
    false := by decide

/-- [LIS 51] La sociedad de desarrollo industrial regional no necesita cumplir el 5 por ciento de participación ni
el año de tenencia del art. 21.1: sin la dispensa esas participaciones no gozarían de la exención. -/
theorem el_socioDeLaSociedadDeDesarrolloIndustrialRegional_noNecesitaParticipacion
    (r : RequisitoDeParticipacion) (h : r.cumpleElArt21_1 = false) :
    aplicaLaExencionDelArt21_1 false r = false ∧
      exencionDeLosDividendosDeLasParticipadasPorLasSociedadesDeDesarrolloIndustrialRegional r = true := by
  constructor
  · simp [aplicaLaExencionDelArt21_1, h]
  · simp [exencionDeLosDividendosDeLasParticipadasPorLasSociedadesDeDesarrolloIndustrialRegional,
      aplicaLaExencionDelArt21_1]

/-- [LIS 50.3.a y 50.4.a)] El socio o partícipe contribuyente de este Impuesto, o del Impuesto sobre la Renta
de no Residentes con establecimiento permanente en España, goza de la exención del art. 21 cualquiera que sea
el porcentaje de participación y el tiempo de tenencia, porque la dispensa del requisito concurre. -/
theorem el_contribuyente_gozaDeLaExencionCualquieraQueSeaSuParticipacion :
    aplicaLaExencionDelArt21_1 true { porcentajeDeParticipacion := 0, mesesDeTenencia := 0 } = true ∧
      aplicaLaExencionDelArt21_1 true { porcentajeDeParticipacion := 10000, mesesDeTenencia := 600 } =
        true := by
  constructor <;> decide

/-- [LIS 50.1] Transmisión de valores representativos de la participación en el capital o en los fondos propios
de las entidades de capital-riesgo, y condiciones de las que depende la exención del 99 por ciento de las
rentas positivas. -/
structure TransmisionDeValores where
  /-- [LIS 50.1] Año de tenencia en que se produce la transmisión; 1 es el primer año. -/
  anioDeTenencia : Nat := 1
  /-- Renta puesta de manifiesto en la transmisión, en céntimos con signo. -/
  renta : Saldo := 0
  /-- [LIS 50.1] La renta cumple los requisitos del art. 21; si los cumple, no es la exención del art. 50.1 la
  que se aplica, sino la del propio art. 21. -/
  cumpleLosRequisitosDelArt21 : Bool := false
  /-- [LIS 50.1, párrafo 2.º] Se admite la ampliación del plazo hasta el vigésimo año inclusive, en los
  supuestos y condiciones que determine el reglamento. -/
  seAdmiteLaAmpliacionHastaElVigesimoAnio : Bool := false
  /-- [LIS 50.1, párrafo 4.º] La entidad participada es una de las de la letra a) del apartado 2 del art. 9 de
  la Ley 22/2014, de modo que se exige la afectación de sus inmuebles. -/
  entidadParticipadaDeLaLetraADelArt9_2DeLaLey22_2014 : Bool := false
  /-- [LIS 50.1, párrafo 4.º] Valor contable de los inmuebles de la entidad participada. -/
  valorContableTotalDeLosInmuebles : Centimos := 0
  /-- [LIS 50.1, párrafo 4.º] Valor contable de los inmuebles afectos a la actividad económica distinta de la
  financiera durante el tiempo de tenencia. -/
  valorContableDeLosInmueblesAfectos : Centimos := 0
  /-- [LIS 50.1, párrafo 5.º] La entidad participada ha accedido a la cotización en un mercado de valores
  regulado. -/
  laParticipadaHaAccedidoACotizacion : Bool := false
  /-- [LIS 50.1, párrafo 5.º] La entidad de capital-riesgo transmite su participación dentro de los tres años
  desde la admisión a cotización. -/
  seTransmiteDentroDeLosTresAniosDesdeLaCotizacion : Bool := true
  /-- [LIS 50.5] La renta se obtiene a través de un país o territorio calificado como paraíso fiscal. -/
  laRentaSeObtieneATravesDeUnParaisoFiscal : Bool := false
  /-- [LIS 50.5 y 50.6.a)] El adquirente reside en un país o territorio calificado como paraíso fiscal. -/
  elAdquirenteResideEnUnParaisoFiscal : Bool := false
  /-- [LIS 50.6.b)] La persona o entidad adquirente está vinculada con la entidad de capital-riesgo. -/
  elAdquirenteEstaVinculado : Bool := false
  /-- [LIS 50.6.b)] El adquirente vinculado es otra entidad de capital-riesgo, que se subroga en el valor y la
  fecha de adquisición de la transmitente. -/
  elAdquirenteEsOtraEntidadDeCapitalRiesgo : Bool := false
  /-- [LIS 50.6.c)] Los valores transmitidos fueron adquiridos a una persona o entidad vinculada. -/
  losValoresSeAdquirieronDeUnaPersonaVinculada : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 50.1] Último año de tenencia en que la transmisión entra en el plazo: el vigésimo si se admite la
ampliación y, si no, el decimoquinto o el decimocuarto según el criterio sobre la inclusión del año
decimoquinto. -/
def TransmisionDeValores.ultimoAnioDelPlazo (c : Criterios) (t : TransmisionDeValores) : Nat :=
  if t.seAdmiteLaAmpliacionHastaElVigesimoAnio then 20
  else if c.inclusionDelDecimoquintoAnioEnLaExencionDelCapitalRiesgo then 15
  else 14

/-- [LIS 50.1] ¿Se produce la transmisión dentro del plazo de tenencia? Entre el inicio del segundo año y el
último año del plazo, ambos inclusive. -/
def TransmisionDeValores.estaDentroDelPlazoDeTenencia (c : Criterios) (t : TransmisionDeValores) : Bool :=
  decide (2 ≤ t.anioDeTenencia && t.anioDeTenencia ≤ t.ultimoAnioDelPlazo c)

/-- [LIS 50.1, párrafo 4.º] ¿Están afectos a una actividad económica distinta de la financiera, durante el
tiempo de tenencia, los inmuebles que representan al menos el 85 por ciento del valor contable total de los
inmuebles de la entidad participada? Se comprueba sin dividir: `afectos * 100 ≥ 85 * total`. -/
def TransmisionDeValores.cumpleLaAfectacionDeLosInmuebles (t : TransmisionDeValores) : Bool :=
  decide (85 * t.valorContableTotalDeLosInmuebles ≤ t.valorContableDeLosInmueblesAfectos * 100)

/-- [LIS 50.1, párrafo 5.º] ¿Se transmite la participación en el plazo no superior a tres años desde la admisión
a cotización de la entidad participada? -/
def TransmisionDeValores.cumpleElPlazoDeTransmisionTrasLaCotizacion (t : TransmisionDeValores) : Bool :=
  !t.laParticipadaHaAccedidoACotizacion || t.seTransmiteDentroDeLosTresAniosDesdeLaCotizacion

/-- [LIS 50.5] ¿Concurre alguna de las dos causas del apartado 5, que excluyen «lo dispuesto en este artículo»?
La renta obtenida a través de un país o territorio calificado como paraíso fiscal y el adquirente residente en él. -/
def TransmisionDeValores.concurreCausaDeExclusionDelApartado5 (t : TransmisionDeValores) : Bool :=
  t.laRentaSeObtieneATravesDeUnParaisoFiscal || t.elAdquirenteResideEnUnParaisoFiscal

/-- [LIS 50.6] ¿Concurre alguna de las causas que excluyen la exención del apartado 1? El adquirente residente en
un paraíso fiscal, el adquirente vinculado —salvo que sea otra entidad de capital-riesgo, que se subroga— y los
valores adquiridos de una persona vinculada. -/
def TransmisionDeValores.concurreCausaDeExclusionDelApartado6 (t : TransmisionDeValores) : Bool :=
  t.elAdquirenteResideEnUnParaisoFiscal ||
    (t.elAdquirenteEstaVinculado && !t.elAdquirenteEsOtraEntidadDeCapitalRiesgo) ||
    t.losValoresSeAdquirieronDeUnaPersonaVinculada

/-- [LIS 50.5 y 50.6] ¿Concurre alguna de las causas que excluyen la exención del apartado 1? Las del apartado 5
—que alcanzan a todo el artículo— y las del apartado 6. -/
def TransmisionDeValores.concurreCausaDeExclusion (t : TransmisionDeValores) : Bool :=
  t.concurreCausaDeExclusionDelApartado5 || t.concurreCausaDeExclusionDelApartado6

/-- [LIS 50.1] ¿Se aplica la exención del 99 por ciento? Solo a las rentas positivas que no cumplan los
requisitos del art. 21 —para las que los cumplan rige ese artículo—, transmitidas dentro del plazo, con la
afectación de inmuebles exigida y sin causa de exclusión. -/
def TransmisionDeValores.seAplicaLaExencionDel99PorCiento (c : Criterios)
    (t : TransmisionDeValores) : Bool :=
  decide (0 < t.renta) && !t.cumpleLosRequisitosDelArt21 && t.estaDentroDelPlazoDeTenencia c &&
    (!t.entidadParticipadaDeLaLetraADelArt9_2DeLaLey22_2014 || t.cumpleLaAfectacionDeLosInmuebles) &&
    t.cumpleElPlazoDeTransmisionTrasLaCotizacion && !t.concurreCausaDeExclusion

/-- [LIS 50.1] Renta exenta: el 99 por ciento de la renta positiva cuando la exención se aplica, y nada en los
demás casos. -/
def TransmisionDeValores.rentaExenta (c : Criterios) (t : TransmisionDeValores) : Saldo :=
  if t.seAplicaLaExencionDel99PorCiento c then
    aplicarPuntosBasicosSaldo (partePositiva t.renta : Saldo) 9900
  else 0

/-- [LIS 50.1] Transmisión en el quinto año de tenencia, con una renta positiva de un millón de euros. -/
def transmisionEnElQuintoAnio : TransmisionDeValores :=
  { anioDeTenencia := 5, renta := euros 1000000 }

/-- [LIS 50.1] La misma transmisión en el año decimoquinto de tenencia. -/
def transmisionEnElDecimoquintoAnio : TransmisionDeValores :=
  { anioDeTenencia := 15, renta := euros 1000000 }

/-- [LIS 50.1] Transmisión en el primer año de tenencia. -/
def transmisionEnElPrimerAnio : TransmisionDeValores :=
  { anioDeTenencia := 1, renta := euros 1000000 }

/-- [LIS 50.1] Transmisión en el año decimosexto de tenencia. -/
def transmisionEnElDecimosextoAnio : TransmisionDeValores :=
  { anioDeTenencia := 16, renta := euros 1000000 }

/-- [LIS 50.1] Transmisión en el vigésimo año, con la ampliación admitida. -/
def transmisionConAmpliacionEnElVigesimoAnio : TransmisionDeValores :=
  { anioDeTenencia := 20, renta := euros 1000000, seAdmiteLaAmpliacionHastaElVigesimoAnio := true }

/-- [LIS 50.1] Transmisión con renta negativa. -/
def transmisionConRentaNegativa : TransmisionDeValores :=
  { anioDeTenencia := 5, renta := -euros 1000000 }

/-- [LIS 50.6.b)] Transmisión a un adquirente vinculado que no es otra entidad de capital-riesgo. -/
def transmisionAUnVinculado : TransmisionDeValores :=
  { anioDeTenencia := 5, renta := euros 1000000, elAdquirenteEstaVinculado := true }

/-- [LIS 50.5 y 50.6.a)] Transmisión con el adquirente residente en un país o territorio calificado como paraíso
fiscal. -/
def transmisionConAdquirenteResidenteEnUnParaisoFiscal : TransmisionDeValores :=
  { anioDeTenencia := 5, renta := euros 1000000, elAdquirenteResideEnUnParaisoFiscal := true }

/-- [LIS 50.6.b)] Transmisión a un adquirente vinculado que es otra entidad de capital-riesgo. -/
def transmisionAOtraEntidadDeCapitalRiesgo : TransmisionDeValores :=
  { anioDeTenencia := 5, renta := euros 1000000, elAdquirenteEstaVinculado := true,
    elAdquirenteEsOtraEntidadDeCapitalRiesgo := true }

/-- [LIS 50.1] Transmisión cuya renta sí cumple los requisitos del art. 21. -/
def transmisionQueCumpleElArt21 : TransmisionDeValores :=
  { anioDeTenencia := 5, renta := euros 1000000, cumpleLosRequisitosDelArt21 := true }

/-- [LIS 50.1, párrafo 4.º] Transmisión de la participación en una entidad de la letra a) del apartado 2 del
art. 9 de la Ley 22/2014 con el 85 por ciento de sus inmuebles afectos. -/
def transmisionConInmueblesAfectos : TransmisionDeValores :=
  { anioDeTenencia := 5, renta := euros 1000000,
    entidadParticipadaDeLaLetraADelArt9_2DeLaLey22_2014 := true,
    valorContableTotalDeLosInmuebles := euros 2000000,
    valorContableDeLosInmueblesAfectos := euros 1700000 }

/-- [LIS 50.1, párrafo 4.º] La misma transmisión con el 80 por ciento de los inmuebles afectos. -/
def transmisionConInmueblesInsuficientementeAfectos : TransmisionDeValores :=
  { anioDeTenencia := 5, renta := euros 1000000,
    entidadParticipadaDeLaLetraADelArt9_2DeLaLey22_2014 := true,
    valorContableTotalDeLosInmuebles := euros 2000000,
    valorContableDeLosInmueblesAfectos := euros 1600000 }

/-- [LIS 50.1, párrafo 5.º] Transmisión fuera de los tres años desde la admisión a cotización de la entidad
participada. -/
def transmisionFueraDelPlazoDeCotizacion : TransmisionDeValores :=
  { anioDeTenencia := 5, renta := euros 1000000, laParticipadaHaAccedidoACotizacion := true,
    seTransmiteDentroDeLosTresAniosDesdeLaCotizacion := false }

example : transmisionEnElQuintoAnio.rentaExenta {} = euros 990000 := by decide
example : transmisionEnElDecimoquintoAnio.rentaExenta {} = euros 990000 := by decide
example : transmisionEnElQuintoAnio.rentaExenta {} = euros 990000 := by decide
example : transmisionEnElDecimoquintoAnio.rentaExenta {} = euros 990000 := by decide
example : transmisionEnElDecimoquintoAnio.rentaExenta
    { inclusionDelDecimoquintoAnioEnLaExencionDelCapitalRiesgo := false } = 0 := by decide
example : transmisionEnElQuintoAnio.rentaExenta
    { inclusionDelDecimoquintoAnioEnLaExencionDelCapitalRiesgo := false } = euros 990000 := by decide
example : transmisionEnElPrimerAnio.rentaExenta {} = 0 := by decide
example : transmisionEnElDecimosextoAnio.rentaExenta {} = 0 := by decide
example : transmisionConAmpliacionEnElVigesimoAnio.rentaExenta {} = euros 990000 := by decide
example : transmisionConRentaNegativa.rentaExenta {} = 0 := by decide
example : transmisionAUnVinculado.rentaExenta {} = 0 := by decide
example : transmisionAOtraEntidadDeCapitalRiesgo.rentaExenta {} = euros 990000 := by decide
example : transmisionQueCumpleElArt21.rentaExenta {} = 0 := by decide
example : transmisionConInmueblesAfectos.rentaExenta {} = euros 990000 := by decide
example : transmisionConInmueblesInsuficientementeAfectos.rentaExenta {} = 0 := by decide
example : transmisionFueraDelPlazoDeCotizacion.rentaExenta {} = 0 := by decide

/-- [LIS 50.1] La renta negativa no es objeto de la exención: el precepto la concede a «las rentas
positivas». -/
theorem rentaNegativa_noExenta (c : Criterios) (t : TransmisionDeValores) (h : t.renta ≤ 0) :
    t.rentaExenta c = 0 := by
  have hpos : decide (0 < t.renta) = false := by
    simp [Int.not_lt.mpr h]
  simp [TransmisionDeValores.rentaExenta, TransmisionDeValores.seAplicaLaExencionDel99PorCiento, hpos]

/-- [LIS 50.1] La exención no alcanza a la renta de la transmisión en el primer año de tenencia. -/
theorem primerAnio_noExento (c : Criterios) (t : TransmisionDeValores) (h : t.anioDeTenencia = 1) :
    t.rentaExenta c = 0 := by
  have hp : t.estaDentroDelPlazoDeTenencia c = false := by
    simp [TransmisionDeValores.estaDentroDelPlazoDeTenencia, h]
  simp [TransmisionDeValores.rentaExenta, TransmisionDeValores.seAplicaLaExencionDel99PorCiento, hp]

/-- [LIS 50.1] Con el criterio adoptado, la transmisión en el año decimoquinto está exenta; sin él, no lo está:
el criterio decide el resultado. -/
theorem el_decimoquintoAnioDependeDelCriterio :
    transmisionEnElDecimoquintoAnio.rentaExenta
        { inclusionDelDecimoquintoAnioEnLaExencionDelCapitalRiesgo := false } = 0 ∧
      transmisionEnElDecimoquintoAnio.rentaExenta {} = euros 990000 := by
  constructor <;> decide

/-- [LIS 50.1, párrafo 2.º] La ampliación admitida lleva el plazo hasta el vigésimo año inclusive. -/
theorem la_ampliacion_alcanzaElVigesimoAnio (t : TransmisionDeValores)
    (h : t.seAdmiteLaAmpliacionHastaElVigesimoAnio = true) (ha : t.anioDeTenencia = 20) :
    t.estaDentroDelPlazoDeTenencia {} = true := by
  simp [TransmisionDeValores.estaDentroDelPlazoDeTenencia, TransmisionDeValores.ultimoAnioDelPlazo, h, ha]

/-- [LIS 50.1, párrafo 4.º] La afectación exigida es del 85 por ciento del valor contable total de los inmuebles:
con 1.700.000 euros sobre 2.000.000 se cumple y con 1.600.000, no. -/
theorem la_afectacion_exigeElOchentaYCincoPorCiento :
    transmisionConInmueblesAfectos.cumpleLaAfectacionDeLosInmuebles = true ∧
      transmisionConInmueblesInsuficientementeAfectos.cumpleLaAfectacionDeLosInmuebles = false := by
  constructor <;> decide

/-- [LIS 50.6.b)] El adquirente vinculado que no es otra entidad de capital-riesgo excluye la exención. -/
theorem el_adquirenteVinculado_excluyeLaExencion (c : Criterios) (t : TransmisionDeValores)
    (h : t.elAdquirenteEstaVinculado = true) (hn : t.elAdquirenteEsOtraEntidadDeCapitalRiesgo = false) :
    t.rentaExenta c = 0 := by
  have h6 : t.concurreCausaDeExclusionDelApartado6 = true := by
    simp [TransmisionDeValores.concurreCausaDeExclusionDelApartado6, h, hn]
  have hx : t.concurreCausaDeExclusion = true := by
    simp [TransmisionDeValores.concurreCausaDeExclusion, h6]
  simp [TransmisionDeValores.rentaExenta, TransmisionDeValores.seAplicaLaExencionDel99PorCiento, hx]

/-- [LIS 50.5] La renta obtenida a través de un paraíso fiscal queda fuera de la exención. -/
theorem la_rentaATravesDeParaisoFiscal_noEstaExenta (c : Criterios) (t : TransmisionDeValores)
    (h : t.laRentaSeObtieneATravesDeUnParaisoFiscal = true) : t.rentaExenta c = 0 := by
  have h5 : t.concurreCausaDeExclusionDelApartado5 = true := by
    simp [TransmisionDeValores.concurreCausaDeExclusionDelApartado5, h]
  have hx : t.concurreCausaDeExclusion = true := by
    simp [TransmisionDeValores.concurreCausaDeExclusion, h5]
  simp [TransmisionDeValores.rentaExenta, TransmisionDeValores.seAplicaLaExencionDel99PorCiento, hx]

example : transmisionConAdquirenteResidenteEnUnParaisoFiscal.rentaExenta {} = 0 := by decide
example : transmisionConAdquirenteResidenteEnUnParaisoFiscal.concurreCausaDeExclusionDelApartado5 = true := by
  decide
example : transmisionAUnVinculado.concurreCausaDeExclusionDelApartado5 = false := by decide
example : transmisionAUnVinculado.concurreCausaDeExclusionDelApartado6 = true := by decide
example : aplicaLaExencionDelArt21_1 true { porcentajeDeParticipacion := 0, mesesDeTenencia := 0 }
    transmisionConAdquirenteResidenteEnUnParaisoFiscal.concurreCausaDeExclusionDelApartado5 = false := by
  decide
example : aplicaLaExencionDelArt21_1 true { porcentajeDeParticipacion := 0, mesesDeTenencia := 0 }
    transmisionAUnVinculado.concurreCausaDeExclusionDelApartado5 = true := by decide

/-- [LIS 50.5] El adquirente residente en un paraíso fiscal priva de la exención del apartado 1 por la causa del
apartado 5, que alcanza a todo el artículo, y no solo por la letra a) del apartado 6. -/
theorem el_adquirenteEnParaisoFiscal_concurreLaCausaDelApartado5 (t : TransmisionDeValores)
    (h : t.elAdquirenteResideEnUnParaisoFiscal = true) :
    t.concurreCausaDeExclusionDelApartado5 = true := by
  simp [TransmisionDeValores.concurreCausaDeExclusionDelApartado5, h]

/-- [LIS 50.5 y 50.6] Las causas del apartado 6 solo privan de la exención del apartado 1 —«no será aplicable la
exención prevista en el apartado 1 de este artículo»—, mientras que las del apartado 5 se extienden a todo el
artículo: el adquirente vinculado del apartado 6.b) no impide la dispensa del requisito del art. 21.1 a los
dividendos del apartado 2, pero el adquirente residente en un paraíso fiscal sí. -/
theorem las_causasDelApartado6_noAlcanzanALosDividendosDelApartado2 (r : RequisitoDeParticipacion) :
    aplicaLaExencionDelArt21_1 true r
        transmisionAUnVinculado.concurreCausaDeExclusionDelApartado5 = true ∧
      aplicaLaExencionDelArt21_1 true r
        transmisionConAdquirenteResidenteEnUnParaisoFiscal.concurreCausaDeExclusionDelApartado5 = false := by
  constructor <;>
    simp [aplicaLaExencionDelArt21_1, TransmisionDeValores.concurreCausaDeExclusionDelApartado5,
      transmisionAUnVinculado, transmisionConAdquirenteResidenteEnUnParaisoFiscal]

/-- [LIS 50.3 y 50.4] Perceptor de los dividendos o de la renta de la transmisión o reembolso de las acciones o
participaciones representativas del capital o los fondos propios de las entidades de capital-riesgo. -/
inductive PerceptorDeLaRenta where
  /-- [LIS 50.3.a y 50.4.a)] Contribuyente de este Impuesto. -/
  | contribuyenteDelImpuesto
  /-- [LIS 50.3.a y 50.4.a)] Contribuyente del Impuesto sobre la Renta de no Residentes con establecimiento
  permanente en España. -/
  | contribuyenteDelIRNRConEstablecimientoPermanente
  /-- [LIS 50.3.b y 50.4.b)] Persona física o entidad contribuyente del Impuesto sobre la Renta de no
  Residentes sin establecimiento permanente en España. -/
  | noResidenteSinEstablecimientoPermanente
  deriving Repr, DecidableEq

/-- [LIS 50.3.b y 50.4.b)] ¿Se entiende obtenida en territorio español la renta del perceptor? No cuando es
persona física o entidad contribuyente del Impuesto sobre la Renta de no Residentes sin establecimiento
permanente en España. -/
def laRentaSeEntiendeObtenidaEnTerritorioEspanol : PerceptorDeLaRenta → Bool
  | .contribuyenteDelImpuesto => true
  | .contribuyenteDelIRNRConEstablecimientoPermanente => true
  | .noResidenteSinEstablecimientoPermanente => false

example : laRentaSeEntiendeObtenidaEnTerritorioEspanol .noResidenteSinEstablecimientoPermanente = false := by
  decide
example : laRentaSeEntiendeObtenidaEnTerritorioEspanol .contribuyenteDelIRNRConEstablecimientoPermanente =
    true := by decide

/-- [LIS 50.3.b y 50.4.b)] El dividendo y la renta de la transmisión o reembolso del no residente sin
establecimiento permanente no se entienden obtenidos en territorio español. -/
theorem el_noResidenteSinEstablecimiento_noObtieneRentaEnEspana :
    laRentaSeEntiendeObtenidaEnTerritorioEspanol .noResidenteSinEstablecimientoPermanente = false := by
  simp [laRentaSeEntiendeObtenidaEnTerritorioEspanol]

/-- [LIS 50.3.a y 50.4.a)] El contribuyente de este Impuesto sí obtiene en territorio español la renta del
dividendo o de la transmisión de las participaciones en la entidad de capital-riesgo. -/
theorem el_contribuyente_siObtieneRentaEnEspana :
    laRentaSeEntiendeObtenidaEnTerritorioEspanol .contribuyenteDelImpuesto = true := by
  simp [laRentaSeEntiendeObtenidaEnTerritorioEspanol]

/-- [LIS 50.4] ¿Gozan de la exención del art. 21.3 las rentas positivas puestas de manifiesto en la transmisión o
reembolso de acciones o participaciones representativas del capital o los fondos propios de las entidades de
capital-riesgo? Sí, cualquiera que sea el porcentaje de participación y el tiempo de tenencia, cuando el perceptor
es contribuyente de este Impuesto o del Impuesto sobre la Renta de no Residentes con establecimiento permanente, y
no se entienden obtenidas en territorio español cuando es persona física o entidad no residente sin
establecimiento permanente. -/
def rentasDeLaTransmisionDeLaParticipacionEnLaEntidadDeCapitalRiesgo
    (p : PerceptorDeLaRenta) : Bool :=
  laRentaSeEntiendeObtenidaEnTerritorioEspanol p

example : rentasDeLaTransmisionDeLaParticipacionEnLaEntidadDeCapitalRiesgo .contribuyenteDelImpuesto = true := by
  decide
example : rentasDeLaTransmisionDeLaParticipacionEnLaEntidadDeCapitalRiesgo
    .contribuyenteDelIRNRConEstablecimientoPermanente = true := by decide
example : rentasDeLaTransmisionDeLaParticipacionEnLaEntidadDeCapitalRiesgo
    .noResidenteSinEstablecimientoPermanente = false := by decide

/-- [LIS 50.4.b)] La renta de la transmisión o reembolso de las participaciones en la entidad de capital-riesgo no
se entiende obtenida en territorio español cuando su perceptor es una persona física o entidad no residente sin
establecimiento permanente. -/
theorem el_noResidenteSinEstablecimiento_noObtieneLaRentaDeLaTransmision :
    rentasDeLaTransmisionDeLaParticipacionEnLaEntidadDeCapitalRiesgo
      .noResidenteSinEstablecimientoPermanente = false := by
  simp [rentasDeLaTransmisionDeLaParticipacionEnLaEntidadDeCapitalRiesgo,
    laRentaSeEntiendeObtenidaEnTerritorioEspanol]

/-- [LIS 50.4.a)] El contribuyente de este Impuesto goza de la exención del art. 21.3 en la transmisión o reembolso
de las participaciones en la entidad de capital-riesgo. -/
theorem el_contribuyente_gozaDeLaExencionEnElReembolso :
    rentasDeLaTransmisionDeLaParticipacionEnLaEntidadDeCapitalRiesgo .contribuyenteDelImpuesto = true := by
  simp [rentasDeLaTransmisionDeLaParticipacionEnLaEntidadDeCapitalRiesgo,
    laRentaSeEntiendeObtenidaEnTerritorioEspanol]


/-! ## Capítulo V. Instituciones de Inversión Colectiva (arts. 52 a 54) -/

/-- [LIS 52.1] ¿Tiene la institución de inversión colectiva derecho a la exención del art. 21 y a las
deducciones para evitar la doble imposición de los arts. 31 y 32? No, salvo que esté sometida al tipo general
de gravamen, que es la excepción que el apartado abre. -/
def tieneDerechoALaExencionYALasDeducciones (sometidaAlTipoGeneralDeGravamen : Bool) : Bool :=
  sometidaAlTipoGeneralDeGravamen

example : tieneDerechoALaExencionYALasDeducciones true = true := by decide
example : tieneDerechoALaExencionYALasDeducciones false = false := by decide

/-- [LIS 52.1] La institución de inversión colectiva no sometida al tipo general de gravamen no tiene derecho a
la exención del art. 21 ni a las deducciones de los arts. 31 y 32. -/
theorem la_iic_noTieneDerechoALaExencion : tieneDerechoALaExencionYALasDeducciones false = false := by
  simp [tieneDerechoALaExencionYALasDeducciones]

/-- [LIS 52.2] Exceso que la Administración tributaria devuelve de oficio cuando el importe de los pagos
fraccionados, retenciones e ingresos a cuenta practicados sobre los ingresos supera la cuota íntegra. -/
def excesoADevolverDeOficio (pagosFraccionadosRetencionesEIngresosACuenta cuotaIntegra : Centimos) : Centimos :=
  pagosFraccionadosRetencionesEIngresosACuenta - cuotaIntegra

example : excesoADevolverDeOficio (euros 5000) (euros 3000) = euros 2000 := by decide
example : excesoADevolverDeOficio (euros 3000) (euros 5000) = 0 := by decide

/-- [LIS 52.2] Si los pagos a cuenta no superan la cuota íntegra no hay exceso que devolver. -/
theorem sin_exceso_noHayDevolucion (pagos cuota : Centimos) (h : pagos ≤ cuota) :
    excesoADevolverDeOficio pagos cuota = 0 :=
  Nat.sub_eq_zero_of_le h

/-- [LIS 53.1] ¿Puede el socio o partícipe aplicar la exención del art. 21 y las deducciones de los arts. 31 y
32 a los dividendos y a las rentas de la transmisión o el reembolso de las participaciones en las
instituciones de inversión colectiva del art. 52? No: los integra en la base imponible sin esas salvedades. -/
def el_socioPuedeAplicarLaExencionDelArt21 (esSocioDeUnaIICDelArt52 : Bool)
    (laReglaGeneralLePermitiriaAplicarla : Bool) : Bool :=
  !esSocioDeUnaIICDelArt52 && laReglaGeneralLePermitiriaAplicarla

example : el_socioPuedeAplicarLaExencionDelArt21 true true = false := by decide
example : el_socioPuedeAplicarLaExencionDelArt21 false true = true := by decide

/-- [LIS 53.1] El socio o partícipe de una institución de las del art. 52 integra en la base imponible los
dividendos y las rentas de la transmisión o el reembolso sin poder aplicar la exención del art. 21 ni las
deducciones de los arts. 31 y 32. -/
theorem el_socio_noPuedeAplicarLaExencion (esSocioDeUnaIICDelArt52
    laReglaGeneralLePermitiriaAplicarla : Bool) (h : esSocioDeUnaIICDelArt52 = true) :
    el_socioPuedeAplicarLaExencionDelArt21 esSocioDeUnaIICDelArt52 laReglaGeneralLePermitiriaAplicarla =
      false := by
  simp [el_socioPuedeAplicarLaExencionDelArt21, h]

/-- [LIS 53.2] Institución de inversión colectiva regulada por la Directiva 2009/65/CE, constituida y
domiciliada en un Estado miembro de la Unión Europea e inscrita en el registro especial de la Comisión
Nacional del Mercado de Valores a efectos de su comercialización por entidades residentes en España. -/
structure IICEuropea where
  /-- [LIS 53.2] Regulada por la Directiva 2009/65/CE. -/
  reguladaPorLaDirectiva2009_65_CE : Bool := true
  /-- [LIS 53.2] Constituida y domiciliada en un Estado miembro de la Unión Europea. -/
  constituidaYDomiciliadaEnLaUnionEuropea : Bool := true
  /-- [LIS 53.2] Inscrita en el registro especial de la Comisión Nacional del Mercado de Valores a efectos de
  su comercialización por entidades residentes en España. -/
  inscritaEnElRegistroEspecialDeLaCNMV : Bool := true
  /-- [LIS 53.2] Es una de las instituciones distintas de las previstas en el art. 54; las constituidas en
  paraísos fiscales quedan fuera del apartado. -/
  esDistintaDeLasDelArt54 : Bool := true
  deriving Repr, DecidableEq

/-- [LIS 53.2] ¿Se aplica a sus socios el régimen del art. 53? -/
def IICEuropea.seAplicaElRegimenDelArt53 (i : IICEuropea) : Bool :=
  i.reguladaPorLaDirectiva2009_65_CE && i.constituidaYDomiciliadaEnLaUnionEuropea &&
    i.inscritaEnElRegistroEspecialDeLaCNMV && i.esDistintaDeLasDelArt54

example : ({} : IICEuropea).seAplicaElRegimenDelArt53 = true := by decide
example : ({ inscritaEnElRegistroEspecialDeLaCNMV := false } : IICEuropea).seAplicaElRegimenDelArt53 =
    false := by decide

/-- [LIS 53.2] Sin inscripción en el registro especial de la Comisión Nacional del Mercado de Valores no se
aplica el régimen a los socios de la institución europea. -/
theorem sin_inscripcionEnLaCNMV_noSeAplica (i : IICEuropea)
    (h : i.inscritaEnElRegistroEspecialDeLaCNMV = false) : i.seAplicaElRegimenDelArt53 = false := by
  simp [IICEuropea.seAplicaElRegimenDelArt53, h]

/-- [LIS 54.1 y 54.2] Participación en una institución de inversión colectiva constituida en un país o
territorio calificado reglamentariamente como paraíso fiscal. -/
structure ParticipacionEnIICDeParaisoFiscal where
  /-- [LIS 54.1] Valor liquidativo de la participación al día del cierre del período impositivo. -/
  valorLiquidativoAlCierreDelPeriodo : Centimos := 0
  /-- [LIS 54.1] Valor de adquisición de la participación. -/
  valorDeAdquisicion : Centimos := 0
  /-- [LIS 54.1, párrafo 2.º] Mayor valor de adquisición acumulado por las cantidades ya integradas en la base
  imponible. -/
  mayorValorAcumulado : Centimos := 0
  /-- [LIS 54.2] Beneficios distribuidos por la institución, que minoran el valor de adquisición. -/
  beneficiosDistribuidos : Centimos := 0
  /-- [LIS 54.3] Se ha desvirtuado la presunción del 15 por ciento del valor de adquisición. -/
  seHaDesvirtuadoLaPresuncion : Bool := false
  /-- [LIS 54.3] Diferencia efectiva entre el valor liquidativo y el valor de adquisición, cuando la presunción
  se desvirtúa. -/
  diferenciaEfectiva : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIS 54.1] Diferencia positiva entre el valor liquidativo de la participación al cierre del período
impositivo y su valor de adquisición, que se integra en la base imponible. -/
def ParticipacionEnIICDeParaisoFiscal.diferenciaPositiva (p : ParticipacionEnIICDeParaisoFiscal) : Centimos :=
  p.valorLiquidativoAlCierreDelPeriodo - p.valorDeAdquisicion - p.mayorValorAcumulado

/-- [LIS 54.3] Diferencia que se integra en la base imponible: la efectiva si se ha desvirtuado la presunción,
y el 15 por ciento del valor de adquisición en otro caso. -/
def ParticipacionEnIICDeParaisoFiscal.diferenciaAIntegrar (p : ParticipacionEnIICDeParaisoFiscal) : Centimos :=
  if p.seHaDesvirtuadoLaPresuncion then p.diferenciaEfectiva
  else aplicarPorcentaje p.valorDeAdquisicion 15

/-- [LIS 54.1 y 54.2] Valor de adquisición actualizado: la cantidad integrada en la base imponible se considera
mayor valor de adquisición, y los beneficios distribuidos no se integran y minoran el valor de adquisición de la
participación. -/
def ParticipacionEnIICDeParaisoFiscal.valorDeAdquisicionActualizado
    (p : ParticipacionEnIICDeParaisoFiscal) : Centimos :=
  (p.valorDeAdquisicion + p.mayorValorAcumulado - p.beneficiosDistribuidos) + p.diferenciaAIntegrar

/-- [LIS 54.3] Participación adquirida por 10.000 euros cuyo valor liquidativo al cierre es de 11.500. -/
def participacionDeEjemplo : ParticipacionEnIICDeParaisoFiscal :=
  { valorLiquidativoAlCierreDelPeriodo := euros 11500, valorDeAdquisicion := euros 10000 }

/-- [LIS 54.3] La misma participación con la presunción desvirtuada y una diferencia efectiva de 2.000
euros. -/
def participacionConPresuncionDesvirtuada : ParticipacionEnIICDeParaisoFiscal :=
  { valorLiquidativoAlCierreDelPeriodo := euros 12000, valorDeAdquisicion := euros 10000,
    seHaDesvirtuadoLaPresuncion := true, diferenciaEfectiva := euros 2000 }

example : participacionDeEjemplo.diferenciaAIntegrar = euros 1500 := by decide
example : participacionConPresuncionDesvirtuada.diferenciaAIntegrar = euros 2000 := by decide
example : ({ participacionDeEjemplo with beneficiosDistribuidos := euros 500 } :
    ParticipacionEnIICDeParaisoFiscal).diferenciaPositiva = euros 1500 := by decide
example : ({ participacionDeEjemplo with beneficiosDistribuidos := euros 500 } :
    ParticipacionEnIICDeParaisoFiscal).valorDeAdquisicionActualizado = euros 11000 := by decide

/-- [LIS 54.3] Mientras no se desvirtúe, la diferencia que se integra es el 15 por ciento del valor de
adquisición de la acción o participación, y no la que resulte de los valores. -/
theorem la_presuncion_delQuincePorCiento (p : ParticipacionEnIICDeParaisoFiscal)
    (h : p.seHaDesvirtuadoLaPresuncion = false) :
    p.diferenciaAIntegrar = p.valorDeAdquisicion * 15 / 100 := by
  simp [ParticipacionEnIICDeParaisoFiscal.diferenciaAIntegrar, aplicarPorcentaje, h]

/-- [LIS 54.3] Desvirtuada la presunción, se integra la diferencia efectiva y no el 15 por ciento. -/
theorem desvirtuadaLaPresuncion_seIntegraLaDiferenciaEfectiva (p : ParticipacionEnIICDeParaisoFiscal)
    (h : p.seHaDesvirtuadoLaPresuncion = true) :
    p.diferenciaAIntegrar = p.diferenciaEfectiva := by
  simp [ParticipacionEnIICDeParaisoFiscal.diferenciaAIntegrar, h]

/-- [LIS 54.2] Los beneficios distribuidos por la institución no se integran en la base imponible: minoran el
valor de adquisición de la participación. -/
theorem los_beneficiosDistribuidos_minoranElValorDeAdquisicion (p : ParticipacionEnIICDeParaisoFiscal) :
    p.valorDeAdquisicionActualizado =
      p.valorDeAdquisicion + p.mayorValorAcumulado - p.beneficiosDistribuidos +
        p.diferenciaAIntegrar := by
  simp [ParticipacionEnIICDeParaisoFiscal.valorDeAdquisicionActualizado]

/-! ## Capítulo XI. Incentivos fiscales para las entidades de reducida dimensión (arts. 101 a 105) -/

/-- [LIS 101.1] Umbral de la cifra de negocios: el importe neto de la cifra de negocios ha de ser inferior a
10 millones de euros, que en céntimos son 1.000 millones. -/
def umbralDeLaCifraDeNegocios : Centimos := euros 10000000

/-- [LIS 101.1 a 101.3] Datos del período impositivo con los que se decide si la entidad es de reducida
dimensión. -/
structure DatosDeLaCifraDeNegocios where
  /-- [LIS 101.1] Importe neto de la cifra de negocios de la entidad en el período impositivo inmediato
  anterior. -/
  incnPropio : Centimos := 0
  /-- [LIS 101.3] La entidad forma parte de un grupo de sociedades en el sentido del art. 42 del Código de
  Comercio, con independencia de la residencia y de la obligación de formular cuentas anuales consolidadas. -/
  formaParteDeUnGrupoDelArt42 : Bool := false
  /-- [LIS 101.3] Importe neto de la cifra de negocios del conjunto de entidades del grupo, teniendo en cuenta
  las eliminaciones e incorporaciones que correspondan por aplicación de la normativa contable. -/
  incnDelConjuntoDelGrupo : Centimos := 0
  /-- [LIS 101.3, párrafo 2.º] Una persona física, por sí sola o con el cónyuge u otras personas físicas unidas
  por vínculos de parentesco en línea directa o colateral, consanguínea o por afinidad, hasta el segundo grado
  inclusive, se encuentra con relación a otras entidades de las que es socio en alguna de las situaciones del
  art. 42 del Código de Comercio. -/
  personaFisicaConVinculosDelArt42 : Bool := false
  /-- [LIS 101.2] La entidad es de nueva creación: la cifra de negocios se refiere al primer período
  impositivo en que se desarrolle efectivamente la actividad. -/
  esDeNuevaCreacion : Bool := false
  /-- [LIS 101.2] El período impositivo inmediato anterior tuvo una duración inferior al año, o la actividad se
  desarrolló durante un plazo también inferior, de modo que la cifra se eleva al año. -/
  elPeriodoOlaActividadFueInferiorAlAnio : Bool := false
  /-- [LIS 101.2] Proporción que la duración del período o de la actividad representa respecto del año, en
  puntos básicos (10.000 = el año entero). -/
  proporcionDelPeriodoRespectoDelAnio : PuntosBasicos := 10000
  /-- [LIS 101.1, párrafo 2.º] La entidad tiene la consideración de patrimonial en los términos del art.
  5.2. -/
  esEntidadPatrimonial : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 101.2] Cifra de negocios elevada al año cuando el período impositivo o la actividad duraron menos de
un año: se multiplica por la inversa de la proporción que el período representa respecto del año. -/
def elevarAlAnioLaCifraDeNegocios (incn : Centimos) (proporcion : PuntosBasicos) : Centimos :=
  if proporcion = 0 then incn else incn * 10000 / proporcion

/-- [LIS 101.1 y 101.3] Cifra de negocios que se computa: la del conjunto de entidades del grupo —o la de las
entidades ligadas a la persona física con los vínculos del art. 42 del Código de Comercio— cuando la entidad
forma parte de un grupo, y la propia en otro caso; elevada al año si el período fue inferior. -/
def DatosDeLaCifraDeNegocios.cifraDeNegociosComputable (d : DatosDeLaCifraDeNegocios) : Centimos :=
  let bruta :=
    if d.formaParteDeUnGrupoDelArt42 || d.personaFisicaConVinculosDelArt42 then d.incnDelConjuntoDelGrupo
    else d.incnPropio
  if d.elPeriodoOlaActividadFueInferiorAlAnio then
    elevarAlAnioLaCifraDeNegocios bruta d.proporcionDelPeriodoRespectoDelAnio
  else bruta

/-- [LIS 101.1] ¿Es la cifra de negocios inferior a 10 millones de euros? El precepto exige que sea
«inferior», de modo que el umbral exacto no da acceso. -/
def DatosDeLaCifraDeNegocios.cumpleElUmbral (d : DatosDeLaCifraDeNegocios) : Bool :=
  decide (d.cifraDeNegociosComputable < umbralDeLaCifraDeNegocios)

/-- [LIS 101.1] Entidad con una cifra de negocios de 9.999.999 euros en el período inmediato anterior. -/
def entidadBajoElUmbral : DatosDeLaCifraDeNegocios :=
  { incnPropio := euros 9999999 }

/-- [LIS 101.1] Entidad con una cifra de negocios de exactamente 10 millones de euros. -/
def entidadEnElUmbral : DatosDeLaCifraDeNegocios :=
  { incnPropio := euros 10000000 }

/-- [LIS 101.3] Entidad con una cifra propia de 1 millón de euros que forma parte de un grupo con 12 millones. -/
def entidadDeUnGrupoGrande : DatosDeLaCifraDeNegocios :=
  { incnPropio := euros 1000000, formaParteDeUnGrupoDelArt42 := true,
    incnDelConjuntoDelGrupo := euros 12000000 }

/-- [LIS 101.3] La misma entidad en un grupo con 9 millones de euros. -/
def entidadDeUnGrupoPequenio : DatosDeLaCifraDeNegocios :=
  { incnPropio := euros 1000000, formaParteDeUnGrupoDelArt42 := true,
    incnDelConjuntoDelGrupo := euros 9000000 }

/-- [LIS 101.2] Entidad con 5 millones de euros obtenidos en medio año. -/
def entidadConMedioAnioDeActividad : DatosDeLaCifraDeNegocios :=
  { incnPropio := euros 5000000, elPeriodoOlaActividadFueInferiorAlAnio := true,
    proporcionDelPeriodoRespectoDelAnio := 5000 }

/-- [LIS 101.3, párrafo 2.º] Entidad ligada a una persona física con los vínculos del art. 42 del Código de
Comercio, con un conjunto que alcanza 15 millones de euros. -/
def entidadLigadaAUnaPersonaFisica : DatosDeLaCifraDeNegocios :=
  { incnPropio := euros 9000000, personaFisicaConVinculosDelArt42 := true,
    incnDelConjuntoDelGrupo := euros 15000000 }

example : entidadBajoElUmbral.cumpleElUmbral = true := by decide
example : entidadEnElUmbral.cumpleElUmbral = false := by decide
example : entidadDeUnGrupoGrande.cumpleElUmbral = false := by decide
example : entidadDeUnGrupoPequenio.cumpleElUmbral = true := by decide
example : entidadConMedioAnioDeActividad.cumpleElUmbral = false := by decide
example : entidadLigadaAUnaPersonaFisica.cumpleElUmbral = false := by decide

/-- [LIS 101.1] El umbral es estricto: una cifra de negocios de exactamente 10 millones de euros no da acceso a
los incentivos. -/
theorem el_umbral_deLosDiezMillones_esEstricto (d : DatosDeLaCifraDeNegocios)
    (h : d.cifraDeNegociosComputable = euros 10000000) : d.cumpleElUmbral = false := by
  simp [DatosDeLaCifraDeNegocios.cumpleElUmbral, h, umbralDeLaCifraDeNegocios]

/-- [LIS 101.3] Dentro de un grupo del art. 42 del Código de Comercio se computa la cifra del conjunto, no la
de la entidad: dos entidades del mismo grupo con cifras propias distintas se miden por la misma magnitud. -/
theorem en_el_grupo_noSeMiraLaCifraPropia (d : DatosDeLaCifraDeNegocios)
    (h : d.formaParteDeUnGrupoDelArt42 = true) (propia : Centimos) :
    ({ d with incnPropio := propia } : DatosDeLaCifraDeNegocios).cifraDeNegociosComputable =
      d.cifraDeNegociosComputable := by
  simp [DatosDeLaCifraDeNegocios.cifraDeNegociosComputable, h]

/-- [LIS 101.2] Elevar al año una cifra obtenida en medio año la duplica: 5 millones en medio año computan
como 10 millones y no dan acceso al régimen. -/
theorem medioAnio_seElevaAlDoble :
    elevarAlAnioLaCifraDeNegocios (euros 5000000) 5000 = euros 10000000 := by decide

/-- [LIS 101.2] Si el período duró el año entero la cifra no se altera: la proporción es de 10.000 puntos
básicos. -/
theorem el_anioCompleto_noAlteraLaCifra (incn : Centimos) :
    elevarAlAnioLaCifraDeNegocios incn 10000 = incn := by
  unfold elevarAlAnioLaCifraDeNegocios
  rw [ite_eq_right (by decide : ¬ ((10000 : PuntosBasicos) = 0))]
  rw [Nat.mul_comm incn 10000]
  exact Nat.mul_div_right incn (by decide : 0 < 10000)

/-- [LIS 101.4] Situación de la entidad o del conjunto de entidades respecto de la cifra de negocios de 10
millones de euros. -/
inductive SituacionRespectoDelUmbral where
  /-- [LIS 101.4] No se ha alcanzado la cifra de negocios de 10 millones de euros. -/
  | noSeHaAlcanzado
  /-- [LIS 101.4] Se alcanza la cifra de negocios de 10 millones, habiendo cumplido la entidad o el conjunto
  las condiciones para ser considerada de reducida dimensión en aquel período y en los dos inmediatos
  anteriores. -/
  | seAlcanzaHabiendoCumplidoLasCondicionesEnLosTresPeriodos
  /-- [LIS 101.4] Se alcanza la cifra de negocios sin cumplir esas condiciones. -/
  | seAlcanzaSinCumplirlasCondiciones
  deriving Repr, DecidableEq

/-- [LIS 101.4] Situación de la entidad en el período impositivo, con la cifra de negocios y la antigüedad del
momento en que se alcanzó el umbral. -/
structure SituacionDeLaEntidad where
  /-- [LIS 101.1 a 101.3] Datos de la cifra de negocios del período. -/
  datos : DatosDeLaCifraDeNegocios := {}
  /-- [LIS 101.4] Situación respecto del umbral de los 10 millones. -/
  situacionRespectoDelUmbral : SituacionRespectoDelUmbral := .noSeHaAlcanzado
  /-- [LIS 101.4] Períodos impositivos transcurridos desde aquel en que se alcanzó la cifra de 10 millones;
  `0` es el propio período en que se alcanza. -/
  periodosDesdeQueSeAlcanzoElUmbral : Nat := 0
  deriving Repr, DecidableEq

/-- [LIS 101.4] ¿Se aplica la prórroga? En los 3 períodos impositivos inmediatos y siguientes a aquel en que
se alcanza la cifra de 10 millones, siempre que se hayan cumplido las condiciones para ser de reducida
dimensión tanto en aquel período como en los 2 anteriores. -/
def SituacionDeLaEntidad.seAplicaLaProrroga (s : SituacionDeLaEntidad) : Bool :=
  decide (s.situacionRespectoDelUmbral = .seAlcanzaHabiendoCumplidoLasCondicionesEnLosTresPeriodos) &&
    decide (1 ≤ s.periodosDesdeQueSeAlcanzoElUmbral ∧ s.periodosDesdeQueSeAlcanzoElUmbral ≤ 3)

/-- [LIS 101] ¿Es la entidad una entidad de reducida dimensión a efectos de este capítulo? Se exige no ser
patrimonial y que la cifra de negocios sea inferior a 10 millones o que se esté dentro de la prórroga de los 3
períodos siguientes. -/
def SituacionDeLaEntidad.esEntidadDeReducidaDimension (s : SituacionDeLaEntidad) : Bool :=
  !s.datos.esEntidadPatrimonial && (s.datos.cumpleElUmbral || s.seAplicaLaProrroga)

/-- [LIS 101] Entidad con 5 millones de euros de cifra de negocios. -/
def entidadDeReducidaDimension : SituacionDeLaEntidad :=
  { datos := { incnPropio := euros 5000000 } }

/-- [LIS 101.4] Entidad que en el período anterior alcanzó los 12 millones tras haber sido de reducida
dimensión en ese período y en los dos anteriores, y que está en el segundo período siguiente. -/
def entidadEnLaProrroga : SituacionDeLaEntidad :=
  { datos := { incnPropio := euros 12000000 },
    situacionRespectoDelUmbral := .seAlcanzaHabiendoCumplidoLasCondicionesEnLosTresPeriodos,
    periodosDesdeQueSeAlcanzoElUmbral := 2 }

/-- [LIS 101.4] La misma entidad en el cuarto período siguiente a aquel en que alcanzó el umbral. -/
def entidadFueraDeLaProrroga : SituacionDeLaEntidad :=
  { datos := { incnPropio := euros 12000000 },
    situacionRespectoDelUmbral := .seAlcanzaHabiendoCumplidoLasCondicionesEnLosTresPeriodos,
    periodosDesdeQueSeAlcanzoElUmbral := 4 }

/-- [LIS 101.1, párrafo 2.º] Entidad patrimonial con 5 millones de euros de cifra de negocios. -/
def entidadPatrimonial : SituacionDeLaEntidad :=
  { datos := { incnPropio := euros 5000000, esEntidadPatrimonial := true } }

example : entidadDeReducidaDimension.esEntidadDeReducidaDimension = true := by decide
example : entidadEnLaProrroga.esEntidadDeReducidaDimension = true := by decide
example : entidadFueraDeLaProrroga.esEntidadDeReducidaDimension = false := by decide
example : entidadPatrimonial.esEntidadDeReducidaDimension = false := by decide
example : ({ datos := { incnPropio := euros 12000000 } } :
    SituacionDeLaEntidad).esEntidadDeReducidaDimension = false := by decide

/-- [LIS 101.1, párrafo 2.º] La entidad patrimonial no puede acogerse a los incentivos aunque su cifra de
negocios sea inferior a 10 millones de euros. -/
theorem la_entidadPatrimonial_noEsDeReducidaDimension (s : SituacionDeLaEntidad)
    (h : s.datos.esEntidadPatrimonial = true) : s.esEntidadDeReducidaDimension = false := by
  simp [SituacionDeLaEntidad.esEntidadDeReducidaDimension, h]

/-- [LIS 101.4] La prórroga exige haber cumplido las condiciones en el período en que se alcanzó la cifra y en
los dos anteriores: si entonces no se cumplieron, no hay prórroga aunque se alcance el umbral. -/
theorem sin_cumplirLasCondiciones_noHayProrroga (s : SituacionDeLaEntidad)
    (h : s.situacionRespectoDelUmbral = .seAlcanzaSinCumplirlasCondiciones) :
    s.seAplicaLaProrroga = false := by
  simp [SituacionDeLaEntidad.seAplicaLaProrroga, h]

/-- [LIS 101.4] La prórroga alcanza a los 3 períodos impositivos inmediatos y siguientes a aquel en que se
alcanza la cifra: en el cuarto ya no se aplica. -/
theorem la_prorroga_noAlcanzaAlCuartoPeriodo (s : SituacionDeLaEntidad)
    (h : s.situacionRespectoDelUmbral = .seAlcanzaHabiendoCumplidoLasCondicionesEnLosTresPeriodos)
    (hc : s.periodosDesdeQueSeAlcanzoElUmbral = 4) : s.seAplicaLaProrroga = false := by
  simp [SituacionDeLaEntidad.seAplicaLaProrroga, h, hc]

/-- [LIS 101.4] En el propio período en que se alcanza la cifra la prórroga no es la que opera —la entidad es de
reducida dimensión por la cifra de aquel período—, y en el tercer período siguiente todavía sí. -/
theorem la_prorroga_cubreDelPrimeroAlTercerPeriodo (s : SituacionDeLaEntidad)
    (h : s.situacionRespectoDelUmbral = .seAlcanzaHabiendoCumplidoLasCondicionesEnLosTresPeriodos)
    (hc : s.periodosDesdeQueSeAlcanzoElUmbral = 3) : s.seAplicaLaProrroga = true := by
  simp [SituacionDeLaEntidad.seAplicaLaProrroga, h, hc]

/-- [LIS 102.1] Elementos que pueden acogerse a la libertad de amortización y requisitos de plantilla. -/
structure LibertadDeAmortizacion where
  /-- [LIS 102.1] Se trata de elementos nuevos del inmovilizado material y de las inversiones inmobiliarias. -/
  elementosNuevosDelInmovilizadoMaterialOInversionesInmobiliarias : Bool := true
  /-- [LIS 102.1] Los elementos están afectos a actividades económicas. -/
  afectosAActividadesEconomicas : Bool := true
  /-- [LIS 102.1] Los elementos se ponen a disposición del contribuyente en el período impositivo en que se
  cumplen las condiciones del art. 101. -/
  puestosADisposicionEnElPeriodoEnQueSeCumplenLasCondiciones : Bool := true
  /-- [LIS 102.1] Durante los 24 meses siguientes al inicio del período impositivo en que los bienes entran en
  funcionamiento, la plantilla media total se incrementa respecto de la de los 12 meses anteriores. -/
  seIncrementaLaPlantillaMediaEnLosVeinticuatroMesesSiguientes : Bool := true
  /-- [LIS 102.1] El incremento se mantiene durante un período adicional de otros 24 meses. -/
  elIncrementoSeMantieneDuranteOtrosVeinticuatroMeses : Bool := true
  /-- [LIS 102.1] Incremento de la plantilla media calculado con dos decimales, expresado en centésimas de
  persona: 250 son 2,50 personas. -/
  incrementoDeLaPlantillaMediaEnCentesimas : Nat := 0
  /-- [LIS 102.2] Los elementos se encargan en virtud de un contrato de ejecución de obra suscrito en el
  período impositivo. -/
  encargadoEnVirtudDeUnContratoDeEjecucionDeObra : Bool := false
  /-- [LIS 102.2] La puesta a disposición se produce dentro de los 12 meses siguientes a la conclusión del
  contrato. -/
  sePoneADisposicionDentroDeLosDoceMesesSiguientesALaConclusion : Bool := true
  /-- [LIS 102.3] Los elementos del inmovilizado material y de las inversiones inmobiliarias los ha construido
  la propia empresa. -/
  construidoPorLaPropiaEmpresa : Bool := false
  /-- [LIS 102.5] Los elementos son objeto de un contrato de arrendamiento financiero. -/
  esObjetoDeUnContratoDeArrendamientoFinanciero : Bool := false
  /-- [LIS 102.5] Se ejercita la opción de compra del contrato de arrendamiento financiero. -/
  seEjercitaLaOpcionDeCompra : Bool := true
  deriving Repr, DecidableEq

/-- [LIS 102.2] ¿Se cumple el requisito de la puesta a disposición cuando los elementos se encargan por
contrato de ejecución de obra? Ha de producirse dentro de los 12 meses siguientes a la conclusión del
contrato; en los demás casos el requisito no opera. -/
def LibertadDeAmortizacion.cumpleElRequisitoDeLaPuestaADisposicion
    (l : LibertadDeAmortizacion) : Bool :=
  !l.encargadoEnVirtudDeUnContratoDeEjecucionDeObra ||
    l.sePoneADisposicionDentroDeLosDoceMesesSiguientesALaConclusion

/-- [LIS 102.5] ¿Se cumple el requisito del arrendamiento financiero? Cuando los elementos son objeto de uno de
estos contratos, la libertad de amortización exige que se ejercite la opción de compra. -/
def LibertadDeAmortizacion.cumpleElRequisitoDelArrendamientoFinanciero
    (l : LibertadDeAmortizacion) : Bool :=
  !l.esObjetoDeUnContratoDeArrendamientoFinanciero || l.seEjercitaLaOpcionDeCompra

/-- [LIS 102.1] ¿Se aplica la libertad de amortización? Se exigen los elementos del ámbito, la afectación, la
puesta a disposición en el período, el incremento de la plantilla media en los 24 meses siguientes y su
mantenimiento otros 24 meses; además han de cumplirse los requisitos de los apartados 2 y 5 cuando
concurran. -/
def LibertadDeAmortizacion.seAplicaLaLibertadDeAmortizacion (l : LibertadDeAmortizacion) : Bool :=
  l.elementosNuevosDelInmovilizadoMaterialOInversionesInmobiliarias && l.afectosAActividadesEconomicas &&
    l.puestosADisposicionEnElPeriodoEnQueSeCumplenLasCondiciones &&
    l.seIncrementaLaPlantillaMediaEnLosVeinticuatroMesesSiguientes &&
    l.elIncrementoSeMantieneDuranteOtrosVeinticuatroMeses &&
    l.cumpleElRequisitoDeLaPuestaADisposicion && l.cumpleElRequisitoDelArrendamientoFinanciero

/-- [LIS 102.1, párrafo 2.º] Cuantía de la inversión que puede beneficiarse de la libertad de amortización:
120.000 euros por cada persona/año de incremento de la plantilla media, calculado el incremento con dos
decimales. -/
def limiteDeLaLibertadDeAmortizacion (incrementoEnCentesimasDePersona : Nat) : Centimos :=
  euros 120000 * incrementoEnCentesimasDePersona / 100

/-- [LIS 102.1] Datos de una libertad de amortización con un incremento de plantilla de 2,50 personas. -/
def libertadesDeEjemplo : LibertadDeAmortizacion :=
  { incrementoDeLaPlantillaMediaEnCentesimas := 250 }

/-- [LIS 102.5] Los mismos elementos, objeto de un contrato de arrendamiento financiero sin opción de compra
ejercitada. -/
def libertadesDeEjemploEnArrendamientoFinanciero : LibertadDeAmortizacion :=
  { incrementoDeLaPlantillaMediaEnCentesimas := 250,
    esObjetoDeUnContratoDeArrendamientoFinanciero := true, seEjercitaLaOpcionDeCompra := false }

example : limiteDeLaLibertadDeAmortizacion 100 = euros 120000 := by decide
example : limiteDeLaLibertadDeAmortizacion 250 = euros 300000 := by decide
example : limiteDeLaLibertadDeAmortizacion 0 = 0 := by decide
example : libertadesDeEjemplo.seAplicaLaLibertadDeAmortizacion = true := by decide
example : ({ libertadesDeEjemplo with
    elIncrementoSeMantieneDuranteOtrosVeinticuatroMeses := false } :
    LibertadDeAmortizacion).seAplicaLaLibertadDeAmortizacion = false := by decide
example : libertadesDeEjemploEnArrendamientoFinanciero.seAplicaLaLibertadDeAmortizacion = false := by decide
example : ({ libertadesDeEjemplo with esObjetoDeUnContratoDeArrendamientoFinanciero := true } :
    LibertadDeAmortizacion).seAplicaLaLibertadDeAmortizacion = true := by decide

/-- [LIS 102.1] Sin incremento de la plantilla media no hay libertad de amortización, por muchos elementos
nuevos que se pongan a disposición. -/
theorem sin_incrementoDePlantilla_noHayLibertadDeAmortizacion (l : LibertadDeAmortizacion)
    (h : l.seIncrementaLaPlantillaMediaEnLosVeinticuatroMesesSiguientes = false) :
    l.seAplicaLaLibertadDeAmortizacion = false := by
  simp [LibertadDeAmortizacion.seAplicaLaLibertadDeAmortizacion, h]

/-- [LIS 102.1] El incremento de plantilla ha de mantenerse otros 24 meses: el que no se mantiene no da derecho a
la libertad de amortización. -/
theorem sin_mantenerElIncremento_noHayLibertadDeAmortizacion (l : LibertadDeAmortizacion)
    (h : l.elIncrementoSeMantieneDuranteOtrosVeinticuatroMeses = false) :
    l.seAplicaLaLibertadDeAmortizacion = false := by
  simp [LibertadDeAmortizacion.seAplicaLaLibertadDeAmortizacion, h]

/-- [LIS 102.5] El arrendamiento financiero sin ejercicio de la opción de compra no da derecho a la libertad de
amortización. -/
theorem arrendamientoFinancieroSinOpcionDeCompra_noHayLibertad (l : LibertadDeAmortizacion)
    (h1 : l.esObjetoDeUnContratoDeArrendamientoFinanciero = true) (h2 : l.seEjercitaLaOpcionDeCompra = false) :
    l.seAplicaLaLibertadDeAmortizacion = false := by
  simp [LibertadDeAmortizacion.seAplicaLaLibertadDeAmortizacion,
    LibertadDeAmortizacion.cumpleElRequisitoDelArrendamientoFinanciero, h1, h2]

/-- [LIS 102.3] Los elementos construidos por la propia empresa no quedan fuera: el apartado 3 extiende la
libertad de amortización a ellos sin exigencia adicional. -/
theorem lo_construidoPorLaPropiaEmpresa_noSeExcluye (l : LibertadDeAmortizacion) :
    ({ l with construidoPorLaPropiaEmpresa := true } :
      LibertadDeAmortizacion).seAplicaLaLibertadDeAmortizacion =
        l.seAplicaLaLibertadDeAmortizacion := by
  simp [LibertadDeAmortizacion.seAplicaLaLibertadDeAmortizacion,
    LibertadDeAmortizacion.cumpleElRequisitoDeLaPuestaADisposicion,
    LibertadDeAmortizacion.cumpleElRequisitoDelArrendamientoFinanciero]

/-- [LIS 102.1, párrafo 2.º] El límite crece con el incremento de plantilla: 120.000 euros por cada persona y
año, y el incremento se computa con dos decimales. -/
theorem el_limite_creceConElIncremento (a b : Nat) (h : a ≤ b) :
    limiteDeLaLibertadDeAmortizacion a ≤ limiteDeLaLibertadDeAmortizacion b := by
  unfold limiteDeLaLibertadDeAmortizacion
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- [LIS 102.4] Cuota íntegra e intereses que deben ingresarse cuando se incumple la obligación de incrementar o
mantener la plantilla. -/
def importeAIngresarPorIncumplimientoDeLaPlantilla (cuotaIntegraDeLaCantidadDeducidaEnExceso
    interesesDeDemora : Centimos) : Centimos :=
  cuotaIntegraDeLaCantidadDeducidaEnExceso + interesesDeDemora

example : importeAIngresarPorIncumplimientoDeLaPlantilla (euros 1000) (euros 50) = euros 1050 := by decide

/-- [LIS 102.4] El incumplimiento obliga a ingresar, además de la cuota íntegra, los intereses de demora: el
importe a ingresar supera la cuota si hay intereses. -/
theorem el_incumplimiento_obligaAingresarLosIntereses (cuota intereses : Centimos) (h : 0 < intereses) :
    cuota < importeAIngresarPorIncumplimientoDeLaPlantilla cuota intereses := by
  unfold importeAIngresarPorIncumplimientoDeLaPlantilla
  exact Nat.lt_add_of_pos_right h

/-- [LIS 103.1] Coeficiente de amortización de los elementos nuevos del inmovilizado material, de las
inversiones inmobiliarias y del inmovilizado intangible: el resultado de multiplicar por 2 el coeficiente de
amortización lineal máximo de las tablas oficialmente aprobadas. -/
def coeficienteDeAmortizacionAcelerada (coeficienteLinealMaximo : PuntosBasicos) : PuntosBasicos :=
  coeficienteLinealMaximo * 2

/-- [LIS 103.1] Cuota de amortización del período aplicando el coeficiente acelerado al valor del elemento. -/
def amortizacionAcelerada (valorDelElemento : Centimos) (coeficienteLinealMaximo : PuntosBasicos) :
    Centimos :=
  aplicarPuntosBasicos valorDelElemento (coeficienteDeAmortizacionAcelerada coeficienteLinealMaximo)

example : coeficienteDeAmortizacionAcelerada 2000 = 4000 := by decide
example : amortizacionAcelerada (euros 10000) 2000 = euros 4000 := by decide
example : amortizacionAcelerada (euros 10000) 1000 = euros 2000 := by decide

/-- [LIS 103.1] El coeficiente acelerado es exactamente el doble del coeficiente lineal máximo de las
tablas. -/
theorem la_amortizacionAcelerada_duplicaElCoeficiente (coef : PuntosBasicos) :
    coeficienteDeAmortizacionAcelerada coef = coef * 2 := by
  simp [coeficienteDeAmortizacionAcelerada]

/-- [LIS 103.1] La cuota acelerada de un elemento es el doble de la que resultaría del coeficiente lineal
máximo. -/
theorem la_cuotaAcelerada_esElDoble (valor : Centimos) (coef : PuntosBasicos) :
    amortizacionAcelerada valor coef = valor * (coef * 2) / 10000 := by
  simp [amortizacionAcelerada, coeficienteDeAmortizacionAcelerada, aplicarPuntosBasicos]

/-- [LIS 103.1 y 103.3] ¿Entra el elemento en el ámbito de la amortización acelerada? Los elementos nuevos puestos
a disposición en el período en que se cumplen las condiciones del art. 101 y también los construidos o producidos
por la propia empresa, que el apartado 3 extiende sin exigencia adicional. -/
def estaEnElAmbitoDeLaAmortizacionAcelerada (esNuevo : Bool)
    (construidoOProducidoPorLaPropiaEmpresa : Bool) : Bool :=
  esNuevo || construidoOProducidoPorLaPropiaEmpresa

/-- [LIS 103.2] ¿Se cumple el requisito de la puesta a disposición cuando los elementos se encargan en virtud de un
contrato de ejecución de obra suscrito en el período impositivo? Ha de producirse dentro de los 12 meses
siguientes a su conclusión. -/
def cumpleElRequisitoDeLaPuestaADisposicionDeLaAmortizacionAcelerada
    (encargadoPorContratoDeEjecucionDeObra sePoneADisposicionEnLosDoceMesesSiguientes : Bool) : Bool :=
  !encargadoPorContratoDeEjecucionDeObra || sePoneADisposicionEnLosDoceMesesSiguientes

example : estaEnElAmbitoDeLaAmortizacionAcelerada true false = true := by decide
example : estaEnElAmbitoDeLaAmortizacionAcelerada false true = true := by decide
example : estaEnElAmbitoDeLaAmortizacionAcelerada false false = false := by decide
example : cumpleElRequisitoDeLaPuestaADisposicionDeLaAmortizacionAcelerada true true = true := by decide
example : cumpleElRequisitoDeLaPuestaADisposicionDeLaAmortizacionAcelerada true false = false := by decide
example : cumpleElRequisitoDeLaPuestaADisposicionDeLaAmortizacionAcelerada false false = true := by decide

/-- [LIS 103.3] Los elementos construidos o producidos por la propia empresa no quedan fuera de la amortización
acelerada: el apartado 3 los incluye en el régimen. -/
theorem lo_construidoPorLaPropiaEmpresa_entraEnElAmbito :
    estaEnElAmbitoDeLaAmortizacionAcelerada false true = true := by
  simp [estaEnElAmbitoDeLaAmortizacionAcelerada]

/-- [LIS 103.2] El elemento encargado por contrato de ejecución de obra que se pone a disposición más tarde de los
12 meses siguientes a la conclusión del contrato no cumple el requisito del apartado 2. -/
theorem la_puestaADisposicionTardia_noCumple (encargado sePoneADisposicion : Bool)
    (hc : encargado = true) (h : sePoneADisposicion = false) :
    cumpleElRequisitoDeLaPuestaADisposicionDeLaAmortizacionAcelerada encargado sePoneADisposicion =
      false := by
  simp [cumpleElRequisitoDeLaPuestaADisposicionDeLaAmortizacionAcelerada, hc, h]

/-- [LIS 103.4] ¿Es la amortización acelerada compatible con cualquier beneficio fiscal que pudiera proceder por
razón de los elementos patrimoniales sujetos a la misma? Sí, el apartado 4 la declara compatible. -/
def esCompatibleConCualquierBeneficioFiscal (procedeOtroBeneficioPorElMismoElemento : Bool) : Bool :=
  procedeOtroBeneficioPorElMismoElemento

example : esCompatibleConCualquierBeneficioFiscal true = true := by decide

/-- [LIS 103.4] La amortización acelerada no excluye el beneficio fiscal que proceda por razón del mismo
elemento: siguen siendo compatibles. -/
theorem la_amortizacionAcelerada_noExcluyeElOtroBeneficio (h : procedeOtroBeneficioPorElMismoElemento = true) :
    esCompatibleConCualquierBeneficioFiscal procedeOtroBeneficioPorElMismoElemento = true := by
  simp [esCompatibleConCualquierBeneficioFiscal, h]

/-- [LIS 103.5] Los elementos del inmovilizado intangible del art. 13.3 adquiridos en el período en que se
cumplen las condiciones del art. 101 se deducen en el 150 por ciento del importe que resulte de aplicar dicho
apartado. -/
def deduccionDelIntangibleDelArt13_3 (importeQueResultaDeAplicarElApartado : Centimos) : Centimos :=
  aplicarPorcentaje importeQueResultaDeAplicarElApartado 150

example : deduccionDelIntangibleDelArt13_3 (euros 1000) = euros 1500 := by decide
example : deduccionDelIntangibleDelArt13_3 (euros 200) = euros 300 := by decide

/-- [LIS 103.5] La deducción del intangible es el 150 por ciento del importe del art. 13.3, es decir, un 50 por
ciento más de ese importe. -/
theorem el_intangible_seDeduceEnElCientoCincuentaPorCiento (importe : Centimos) :
    deduccionDelIntangibleDelArt13_3 importe = importe * 150 / 100 := by
  simp [deduccionDelIntangibleDelArt13_3, aplicarPorcentaje]

/-- [LIS 104.2] Deudores sobre los que se calcula la pérdida por deterioro global: se excluyen los que ya tienen
reconocida la pérdida por insolvencias del art. 13.1 y aquellos cuyas pérdidas por deterioro no son deducibles. -/
structure DeudoresDelPeriodo where
  /-- [LIS 104.1] Saldo de los deudores existentes a la conclusión del período impositivo. -/
  saldoTotalAlCierre : Centimos := 0
  /-- [LIS 104.2] Saldo de los deudores sobre los que se ha reconocido la pérdida por deterioro del art.
  13.1. -/
  conPerdidaReconocidaDelArt13_1 : Centimos := 0
  /-- [LIS 104.2] Saldo de los deudores cuyas pérdidas por deterioro no tienen carácter deducible según el
  art. 13.1. -/
  conPerdidasNoDeducibles : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIS 104.2] Deudores que se computan: los existentes al cierre, excluidos los ya dotados individualmente y
los no deducibles. -/
def DeudoresDelPeriodo.computables (d : DeudoresDelPeriodo) : Centimos :=
  d.saldoTotalAlCierre - d.conPerdidaReconocidaDelArt13_1 - d.conPerdidasNoDeducibles

/-- [LIS 104.1] Límite de la pérdida por deterioro global de los créditos por posibles insolvencias: el 1 por
ciento sobre los deudores computables. -/
def limiteDeLaPerdidaPorDeterioroGlobal (d : DeudoresDelPeriodo) : Centimos :=
  aplicarPorcentaje d.computables 1

example : limiteDeLaPerdidaPorDeterioroGlobal { saldoTotalAlCierre := euros 1000000 } = euros 10000 := by
  decide
example : limiteDeLaPerdidaPorDeterioroGlobal
    { saldoTotalAlCierre := euros 1000000, conPerdidaReconocidaDelArt13_1 := euros 200000 } = euros 8000 := by
  decide
example : limiteDeLaPerdidaPorDeterioroGlobal
    { saldoTotalAlCierre := euros 1000000, conPerdidasNoDeducibles := euros 500000 } = euros 5000 := by
  decide

/-- [LIS 104.2] Los deudores con pérdida ya reconocida del art. 13.1 no se incluyen en el cómputo: el límite se
calcula sobre el saldo restante. -/
theorem los_deudoresYaDotados_noComputan (d : DeudoresDelPeriodo)
    (h : d.conPerdidaReconocidaDelArt13_1 = 0) :
    limiteDeLaPerdidaPorDeterioroGlobal d =
      (d.saldoTotalAlCierre - d.conPerdidasNoDeducibles) * 1 / 100 := by
  simp [limiteDeLaPerdidaPorDeterioroGlobal, DeudoresDelPeriodo.computables, aplicarPorcentaje, h]

/-- [LIS 104.3] Saldo de la pérdida por deterioro deducible: no puede exceder del límite del apartado 1. -/
def saldoDeLaPerdidaPorDeterioroGlobal (dotada limite : Centimos) : Centimos :=
  minCentimos dotada limite

example : saldoDeLaPerdidaPorDeterioroGlobal (euros 15000) (euros 10000) = euros 10000 := by decide
example : saldoDeLaPerdidaPorDeterioroGlobal (euros 8000) (euros 10000) = euros 8000 := by decide

/-- [LIS 104.3] El saldo de la pérdida por deterioro efectuada no puede exceder del 1 por ciento de los deudores
computables. -/
theorem el_saldo_noExcedeElLimite (dotada limite : Centimos) :
    saldoDeLaPerdidaPorDeterioroGlobal dotada limite ≤ limite :=
  minCentimos_le_der dotada limite

/-- [LIS 104.4] ¿Es deducible la pérdida dotada en un período en que han dejado de cumplirse las condiciones del
art. 101? Solo hasta el importe del saldo de la pérdida por deterioro del apartado 1. -/
def perdidaDeducibleTrasDejarDeCumplirLasCondiciones (dotadaEnElPeriodo saldoDelApartado1 : Centimos) :
    Centimos :=
  minCentimos dotadaEnElPeriodo saldoDelApartado1

example : perdidaDeducibleTrasDejarDeCumplirLasCondiciones (euros 20000) (euros 5000) = euros 5000 := by decide
example : perdidaDeducibleTrasDejarDeCumplirLasCondiciones (euros 3000) (euros 5000) = euros 3000 := by decide

/-- [LIS 104.4] Dejadas de cumplir las condiciones del art. 101, la pérdida del período solo es deducible hasta
el saldo de la del apartado 1. -/
theorem tras_dejarDeCumplirLasCondiciones_laPerdidaSeLimitaAlSaldo (dotada saldo : Centimos) :
    perdidaDeducibleTrasDejarDeCumplirLasCondiciones dotada saldo ≤ saldo :=
  minCentimos_le_der dotada saldo

/-- [LIS 105.1] Minoración de la base imponible positiva por la reserva de nivelación: hasta el 10 por ciento de
su importe. -/
def minoracionPorLaReservaDeNivelacion (baseImponiblePositiva : Centimos) : Centimos :=
  aplicarPorcentaje baseImponiblePositiva 10

/-- [LIS 105.1, párrafo 2.º] Tope de la minoración: 1 millón de euros y, si el período impositivo dura menos de
un año, 1 millón multiplicado por la proporción entre su duración y el año. -/
def topeDeLaMinoracion (proporcionDelPeriodoRespectoDelAnio : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos (euros 1000000) proporcionDelPeriodoRespectoDelAnio

/-- [LIS 105.1] Minoración efectiva de la base imponible: la menor entre el 10 por ciento de la base positiva y
el tope de 1 millón de euros, y solo a cargo de la entidad que cumpla las condiciones del art. 101 y aplique el
tipo de gravamen del primer párrafo del apartado 1 del art. 29, que son los dos requisitos del apartado. -/
def minoracionEfectiva (baseImponiblePositiva : Centimos)
    (proporcionDelPeriodoRespectoDelAnio : PuntosBasicos)
    (esEntidadDeReducidaDimension : Bool := true) (aplicaElTipoDelArt29_1 : Bool := true) : Centimos :=
  if esEntidadDeReducidaDimension && aplicaElTipoDelArt29_1 then
    minCentimos (minoracionPorLaReservaDeNivelacion baseImponiblePositiva)
      (topeDeLaMinoracion proporcionDelPeriodoRespectoDelAnio)
  else 0

example : minoracionEfectiva (euros 1000000) 10000 = euros 100000 := by decide
example : minoracionEfectiva (euros 20000000) 10000 = euros 1000000 := by decide
example : minoracionEfectiva (euros 20000000) 5000 = euros 500000 := by decide
example : minoracionEfectiva (euros 1000000) 10000 (aplicaElTipoDelArt29_1 := false) = 0 := by decide
example : minoracionEfectiva (euros 1000000) 10000 (esEntidadDeReducidaDimension := false) = 0 := by decide
example : topeDeLaMinoracion 10000 = euros 1000000 := by decide

/-- [LIS 105.1] La minoración no puede superar el 10 por ciento de la base imponible positiva. -/
theorem la_minoracion_noSuperaElDiezPorCiento (base : Centimos) (proporcion : PuntosBasicos)
    (esEntidadDeReducidaDimension aplicaElTipoDelArt29_1 : Bool) :
    minoracionEfectiva base proporcion esEntidadDeReducidaDimension aplicaElTipoDelArt29_1 ≤
      base * 10 / 100 := by
  have h := minCentimos_le_izq (aplicarPorcentaje base 10) (topeDeLaMinoracion proporcion)
  simp only [minoracionEfectiva, minoracionPorLaReservaDeNivelacion, aplicarPorcentaje]
  split
  · assumption
  · exact Nat.zero_le _

/-- [LIS 105.1, párrafo 2.º] La minoración no puede superar el tope de 1 millón de euros, reducido en proporción
a la duración del período impositivo. -/
theorem la_minoracion_noSuperaElTope (base : Centimos) (proporcion : PuntosBasicos)
    (esEntidadDeReducidaDimension aplicaElTipoDelArt29_1 : Bool) :
    minoracionEfectiva base proporcion esEntidadDeReducidaDimension aplicaElTipoDelArt29_1 ≤
      topeDeLaMinoracion proporcion := by
  have h := minCentimos_le_der (aplicarPorcentaje base 10) (topeDeLaMinoracion proporcion)
  simp only [minoracionEfectiva, minoracionPorLaReservaDeNivelacion]
  split
  · assumption
  · exact Nat.zero_le _

/-- [LIS 105.1] La entidad de nueva creación, que aplica el tipo del 15 por ciento del segundo párrafo del
apartado 1 del art. 29, no aplica el del primer párrafo y no puede minorar su base imponible. -/
theorem la_entidadDeNuevaCreacion_noMinoraLaBase (base : Centimos) (proporcion : PuntosBasicos)
    (esEntidadDeReducidaDimension : Bool) :
    minoracionEfectiva base proporcion esEntidadDeReducidaDimension false = 0 := by
  simp [minoracionEfectiva]

/-- [LIS 105.1] La entidad que no cumple las condiciones del art. 101 no puede minorar su base imponible aunque
aplique el tipo del primer párrafo del apartado 1 del art. 29. -/
theorem la_entidadQueNoEsDeReducidaDimension_noMinoraLaBase (base : Centimos)
    (proporcion : PuntosBasicos) (aplicaElTipoDelArt29_1 : Bool) :
    minoracionEfectiva base proporcion false aplicaElTipoDelArt29_1 = 0 := by
  simp [minoracionEfectiva]

/-- [LIS 105.2] Cantidad de la reserva de nivelación que se adiciona a las bases imponibles negativas de los
períodos que concluyan en los 5 años inmediatos y sucesivos, consumiéndose en cada uno hasta el importe de la
base negativa. -/
def consumoEnBasesNegativas (pendiente : Centimos) : List Saldo → Centimos
  | [] => 0
  | b :: r =>
    if b < 0 then
      let consumido := minCentimos pendiente (parteNegativa b)
      consumido + consumoEnBasesNegativas (pendiente - consumido) r
    else consumoEnBasesNegativas pendiente r

/-- [LIS 105.2] Importe restante que se adiciona a la base imponible del período impositivo correspondiente a la
fecha de conclusión del plazo de los 5 años. -/
def adicionAlConcluirElPlazo (cantidadMinorada : Centimos) (basesDeLosCincoAnios : List Saldo) : Centimos :=
  cantidadMinorada - consumoEnBasesNegativas cantidadMinorada basesDeLosCincoAnios

example : consumoEnBasesNegativas (euros 100000) [0, -euros 60000, -euros 80000] = euros 100000 := by decide
example : consumoEnBasesNegativas (euros 100000) [-euros 40000, -euros 30000] = euros 70000 := by decide
example : adicionAlConcluirElPlazo (euros 100000) [-euros 40000, -euros 30000] = euros 30000 := by decide
example : consumoEnBasesNegativas (euros 100000) [euros 50000, euros 40000] = 0 := by decide
example : adicionAlConcluirElPlazo (euros 100000) [euros 50000, euros 40000] = euros 100000 := by decide

/-- [LIS 105.2] La reserva de nivelación solo se consume en las bases imponibles negativas: en los períodos con
base positiva no se adiciona nada. -/
theorem en_lasBasesPositivas_noSeConsume (pendiente : Centimos) (bases : List Saldo)
    (h : ∀ b ∈ bases, 0 ≤ b) : consumoEnBasesNegativas pendiente bases = 0 := by
  induction bases with
  | nil => rfl
  | cons b r ih =>
    have hb : ¬ b < 0 := Int.not_lt.mpr (h b List.mem_cons_self)
    have hr : ∀ x ∈ r, 0 ≤ x := fun x hx => h x (List.mem_cons_of_mem b hx)
    simp only [consumoEnBasesNegativas, hb, ite_false]
    exact ih hr

/-- [LIS 105.2] La cantidad consumida en los 5 años nunca supera la minorada: no se adiciona más de lo que se
minoró. -/
theorem el_consumo_noSuperaLaMinoracion (cantidad : Centimos) (bases : List Saldo) :
    consumoEnBasesNegativas cantidad bases ≤ cantidad := by
  induction bases generalizing cantidad with
  | nil => exact Nat.zero_le cantidad
  | cons b r ih =>
    by_cases hb : b < 0
    · simp only [consumoEnBasesNegativas, hb, ite_true]
      have h1 : minCentimos cantidad (parteNegativa b) ≤ cantidad := minCentimos_le_izq _ _
      have h2 := ih (cantidad - minCentimos cantidad (parteNegativa b))
      calc minCentimos cantidad (parteNegativa b) + consumoEnBasesNegativas
              (cantidad - minCentimos cantidad (parteNegativa b)) r
          ≤ minCentimos cantidad (parteNegativa b) + (cantidad - minCentimos cantidad (parteNegativa b)) :=
            Nat.add_le_add_left h2 _
        _ = cantidad := Nat.add_sub_cancel' h1
    · simp only [consumoEnBasesNegativas, hb, ite_false]
      exact ih cantidad

/-- [LIS 105.2] Lo que se adiciona al concluir el plazo, sumado a lo consumido en los 5 años, es exactamente la
minoración: la reserva no se pierde. -/
theorem la_reserva_seAdicionaIntegramente (cantidad : Centimos) (bases : List Saldo) :
    consumoEnBasesNegativas cantidad bases + adicionAlConcluirElPlazo cantidad bases = cantidad := by
  unfold adicionAlConcluirElPlazo
  exact Nat.add_sub_cancel' (el_consumo_noSuperaLaMinoracion cantidad bases)

/-- [LIS 105.3] ¿Se entiende dispuesta la reserva de nivelación? No en los tres supuestos que el apartado
enumera: separación del socio, eliminación por operaciones del régimen del Capítulo VII y aplicación en virtud
de una obligación legal. -/
inductive SupuestoDeDisposicion where
  /-- [LIS 105.3] No concurre ninguno de los supuestos. -/
  | ninguno
  /-- [LIS 105.3.a)] El socio o accionista ejerce su derecho a separarse de la entidad. -/
  | separacionDelSocio
  /-- [LIS 105.3.b)] La reserva se elimina, total o parcialmente, como consecuencia de operaciones a las que
  resulta de aplicación el régimen del Capítulo VII del Título VII. -/
  | eliminacionPorOperacionesDelCapituloVII
  /-- [LIS 105.3.c)] La entidad debe aplicar la reserva en virtud de una obligación de carácter legal. -/
  | obligacionLegal
  deriving Repr, DecidableEq

/-- [LIS 105.3] ¿Se entiende dispuesta la reserva? Solo fuera de los tres supuestos del apartado. -/
def seEntiendeDispuestaLaReserva : SupuestoDeDisposicion → Bool
  | .ninguno => true
  | .separacionDelSocio => false
  | .eliminacionPorOperacionesDelCapituloVII => false
  | .obligacionLegal => false

example : seEntiendeDispuestaLaReserva .ninguno = true := by decide
example : seEntiendeDispuestaLaReserva .separacionDelSocio = false := by decide
example : seEntiendeDispuestaLaReserva .eliminacionPorOperacionesDelCapituloVII = false := by decide
example : seEntiendeDispuestaLaReserva .obligacionLegal = false := by decide

/-- [LIS 105.3.a)] La separación del socio no se entiende disposición de la reserva de nivelación. -/
theorem la_separacionDelSocio_noEsDisposicion :
    seEntiendeDispuestaLaReserva .separacionDelSocio = false := by
  simp [seEntiendeDispuestaLaReserva]

/-- [LIS 105.3.c)] Aplicar la reserva en virtud de una obligación legal no se entiende disposición. -/
theorem la_obligacionLegal_noEsDisposicion :
    seEntiendeDispuestaLaReserva .obligacionLegal = false := by
  simp [seEntiendeDispuestaLaReserva]

/-- [LIS 105.4] Base de cálculo de los pagos fraccionados del art. 40.3 cuando la entidad ha minorado su base
imponible por la reserva de nivelación: la minoración se tiene en cuenta, de modo que la base del pago fraccionado
es la base imponible positiva una vez minorada. -/
def baseDelPagoFraccionadoConReservaDeNivelacion (baseImponiblePositiva minoracion : Centimos) : Centimos :=
  baseImponiblePositiva - minoracion

example : baseDelPagoFraccionadoConReservaDeNivelacion (euros 1000000) (euros 100000) = euros 900000 := by
  decide
example : baseDelPagoFraccionadoConReservaDeNivelacion (euros 1000000) 0 = euros 1000000 := by decide

/-- [LIS 105.4] La minoración por la reserva de nivelación reduce la base de los pagos fraccionados del art. 40.3:
no se calculan sobre la base imponible positiva sin minorar. -/
theorem la_minoracion_reduceLaBaseDelPagoFraccionado (base minoracion : Centimos) (hb : 0 < base)
    (hm : 0 < minoracion) : baseDelPagoFraccionadoConReservaDeNivelacion base minoracion < base := by
  unfold baseDelPagoFraccionadoConReservaDeNivelacion
  exact Nat.sub_lt hb hm

/-- [LIS 105.5 y 105.6] ¿Cabe destinar las mismas cantidades a la reserva de nivelación y a la de capitalización
del art. 25 o a la Reserva para Inversiones en Canarias del art. 27 de la Ley 19/1994? No, y el incumplimiento
obliga a integrar en la cuota íntegra la correspondiente a las cantidades minoradas incrementada en un 5 por
ciento, además de los intereses de demora. -/
def cuotaAIngresarPorIncumplimientoDeLaReserva (cuotaIntegraDeLasCantidadesMinoradas
    interesesDeDemora : Centimos) : Centimos :=
  aplicarPorcentaje cuotaIntegraDeLasCantidadesMinoradas 105 + interesesDeDemora

example : cuotaAIngresarPorIncumplimientoDeLaReserva (euros 10000) (euros 200) = euros 10700 := by decide

/-- [LIS 105.6] El incumplimiento no se salda con la cuota íntegra de las cantidades minoradas: se incrementa en
un 5 por ciento y se le añaden los intereses de demora. -/
theorem el_incumplimiento_incrementaLaCuotaEnElCincoPorCiento (cuota intereses : Centimos) :
    cuotaAIngresarPorIncumplimientoDeLaReserva cuota intereses = cuota * 105 / 100 + intereses := by
  simp [cuotaAIngresarPorIncumplimientoDeLaReserva, aplicarPorcentaje]

/-! ## Capítulo XII. Régimen fiscal de determinados contratos de arrendamiento financiero (art. 106) -/

/-- [LIS 106.1] Arrendador del contrato de arrendamiento financiero, que ha de ser una entidad de crédito o un
establecimiento financiero de crédito. -/
inductive ArrendadorFinanciero where
  /-- [LIS 106.1] Entidad de crédito. -/
  | entidadDeCredito
  /-- [LIS 106.1] Establecimiento financiero de crédito. -/
  | establecimientoFinancieroDeCredito
  /-- Arrendador que no es ni entidad de crédito ni establecimiento financiero de crédito. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIS 106.1] ¿Es el arrendador uno de los que el apartado 1 exige? -/
def esArrendadorDelArt106_1 : ArrendadorFinanciero → Bool
  | .entidadDeCredito => true
  | .establecimientoFinancieroDeCredito => true
  | .otro => false

example : esArrendadorDelArt106_1 .entidadDeCredito = true := by decide
example : esArrendadorDelArt106_1 .establecimientoFinancieroDeCredito = true := by decide
example : esArrendadorDelArt106_1 .otro = false := by decide

/-- [LIS 106.1] Un arrendador que no sea entidad de crédito ni establecimiento financiero de crédito deja el
contrato fuera del régimen del artículo. -/
theorem el_arrendadorQueNoEsEntidadDeCredito_quedaFuera :
    esArrendadorDelArt106_1 .otro = false := by
  simp [esArrendadorDelArt106_1]

/-- [LIS 106.2] Bienes que pueden ser objeto del contrato, a efectos de la duración mínima. -/
inductive BienObjetoDelContrato where
  /-- [LIS 106.2] Bien mueble. -/
  | bienMueble
  /-- [LIS 106.2] Bien inmueble o establecimiento industrial. -/
  | bienInmuebleOEstablecimientoIndustrial
  deriving Repr, DecidableEq

/-- [LIS 106.2] Duración mínima del contrato: 2 años cuando tiene por objeto bienes muebles y 10 años cuando
tiene por objeto bienes inmuebles o establecimientos industriales. -/
def duracionMinimaEnAnios : BienObjetoDelContrato → Nat
  | .bienMueble => 2
  | .bienInmuebleOEstablecimientoIndustrial => 10

/-- [LIS 106.2] ¿Cumple el contrato la duración mínima? -/
def cumpleLaDuracionMinima (b : BienObjetoDelContrato) (aniosDeDuracion : Nat) : Bool :=
  decide (duracionMinimaEnAnios b ≤ aniosDeDuracion)

example : cumpleLaDuracionMinima .bienMueble 2 = true := by decide
example : cumpleLaDuracionMinima .bienMueble 1 = false := by decide
example : cumpleLaDuracionMinima .bienInmuebleOEstablecimientoIndustrial 9 = false := by decide
example : cumpleLaDuracionMinima .bienInmuebleOEstablecimientoIndustrial 10 = true := by decide

/-- [LIS 106.2] Un contrato sobre bien inmueble de nueve años no alcanza la duración mínima de diez, aunque
supere con creces la de los bienes muebles. -/
theorem el_inmuebleNecesitaDiezAnios (h : aniosDeDuracion = 9) :
    cumpleLaDuracionMinima .bienInmuebleOEstablecimientoIndustrial aniosDeDuracion = false := by
  simp [cumpleLaDuracionMinima, duracionMinimaEnAnios, h]

/-- [LIS 106.3] ¿Aparecen las cuotas del contrato expresadas diferenciando la parte que corresponde a la
recuperación del coste del bien por la entidad arrendadora, excluidos el valor de la opción de compra y la carga
financiera exigida por ella? -/
def lasCuotasDiferencianLaRecuperacionDelCoste (cuotaTotal recuperacionDelCoste valorDeLaOpcionDeCompra
    cargaFinanciera : Centimos) : Bool :=
  decide (cuotaTotal = recuperacionDelCoste + valorDeLaOpcionDeCompra + cargaFinanciera)

example : lasCuotasDiferencianLaRecuperacionDelCoste (euros 1000) (euros 700) (euros 100) (euros 200) = true := by
  decide
example : lasCuotasDiferencianLaRecuperacionDelCoste (euros 1000) (euros 700) (euros 100) (euros 100) = false := by
  decide
example : lasCuotasDiferencianLaRecuperacionDelCoste (euros 1000) (euros 1000) 0 0 = true := by decide

/-- [LIS 106.3] La cuota que no cuadra con la suma de la recuperación del coste, el valor de la opción de compra y
la carga financiera no está expresada como el apartado 3 exige. -/
theorem la_cuotaQueNoDesglosa_noCumpleElApartado3 (cuota recuperacion opcion carga : Centimos)
    (h : cuota ≠ recuperacion + opcion + carga) :
    lasCuotasDiferencianLaRecuperacionDelCoste cuota recuperacion opcion carga = false := by
  simp [lasCuotasDiferencianLaRecuperacionDelCoste, h]

/-- [LIS 106.4] ¿Es el importe anual de la parte de las cuotas correspondiente a la recuperación del coste igual o
creciente a lo largo del período contractual? -/
def recuperacionesIgualesOCrecientes : List Centimos → Bool
  | [] => true
  | [_] => true
  | a :: b :: r => decide (a ≤ b) && recuperacionesIgualesOCrecientes (b :: r)

example : recuperacionesIgualesOCrecientes [100, 100, 120] = true := by decide
example : recuperacionesIgualesOCrecientes [100, 120, 110] = false := by decide
example : recuperacionesIgualesOCrecientes [] = true := by decide

/-- [LIS 106.4] Una recuperación del coste que decrece de un año al siguiente incumple el apartado 4. -/
theorem una_recuperacionDecreciente_incumple (a b : Centimos) (r : List Centimos) (h : b < a) :
    recuperacionesIgualesOCrecientes (a :: b :: r) = false := by
  have hle : ¬ a ≤ b := Nat.not_le.mpr h
  simp [recuperacionesIgualesOCrecientes, hle]

/-- [LIS 106.6] Límite de la cantidad deducible por la recuperación del coste del bien: el duplo del coeficiente
de amortización lineal máximo según tablas oficialmente aprobadas y, para los contribuyentes del Capítulo XI, el
duplo multiplicado por 1,5. -/
def coeficienteLimiteDeLaRecuperacion (coeficienteLinealMaximo : PuntosBasicos)
    (esEntidadDeReducidaDimension : Bool) : PuntosBasicos :=
  if esEntidadDeReducidaDimension then coeficienteLinealMaximo * 2 * 3 / 2
  else coeficienteLinealMaximo * 2

/-- [LIS 106.6] Cantidad máxima deducible en el período por la recuperación del coste del bien. -/
def limiteDeLaRecuperacionDelCoste (coste : Centimos) (coeficienteLinealMaximo : PuntosBasicos)
    (esEntidadDeReducidaDimension : Bool) : Centimos :=
  aplicarPuntosBasicos coste
    (coeficienteLimiteDeLaRecuperacion coeficienteLinealMaximo esEntidadDeReducidaDimension)

/-- [LIS 106.6] El duplo del coeficiente lineal máximo multiplicado por 1,5 es el triple del coeficiente: el
límite de las entidades de reducida dimensión es el triple del coeficiente de tablas. -/
theorem el_duploPorUnoComaCinco_esElTriple (coef : PuntosBasicos) : coef * 2 * 3 / 2 = coef * 3 := by
  rw [Nat.mul_right_comm coef 2 3, Nat.mul_comm (coef * 3) 2]
  exact Nat.mul_div_right (coef * 3) (by decide : 0 < 2)

example : coeficienteLimiteDeLaRecuperacion 2000 false = 4000 := by decide
example : coeficienteLimiteDeLaRecuperacion 2000 true = 6000 := by decide
example : limiteDeLaRecuperacionDelCoste (euros 10000) 2000 false = euros 4000 := by decide
example : limiteDeLaRecuperacionDelCoste (euros 10000) 2000 true = euros 6000 := by decide

/-- [LIS 106.6] La entidad de reducida dimensión puede deducir hasta el triple del coeficiente lineal máximo, y
no solo el duplo. -/
theorem la_entidadDeReducidaDimension_deduceElTriple (coef : PuntosBasicos) :
    coeficienteLimiteDeLaRecuperacion coef true = coef * 3 := by
  simp [coeficienteLimiteDeLaRecuperacion, el_duploPorUnoComaCinco_esElTriple]

/-- [LIS 106.6] La cantidad deducible en el período por la recuperación del coste no puede superar el límite. -/
def recuperacionDeducibleEnElPeriodo (recuperacionDelAnio limite : Centimos) : Centimos :=
  minCentimos recuperacionDelAnio limite

/-- [LIS 106.6] Exceso que será deducible en los períodos impositivos sucesivos, respetando el mismo límite. -/
def excesoPendienteDeDeduccion (recuperacionDelAnio limite : Centimos) : Centimos :=
  recuperacionDelAnio - minCentimos recuperacionDelAnio limite

example : recuperacionDeducibleEnElPeriodo (euros 6000) (euros 4000) = euros 4000 := by decide
example : excesoPendienteDeDeduccion (euros 6000) (euros 4000) = euros 2000 := by decide
example : excesoPendienteDeDeduccion (euros 3000) (euros 4000) = 0 := by decide

/-- [LIS 106.6] Lo deducido en el período más el exceso arrastrado es exactamente la recuperación del coste: el
exceso no se pierde, se traslada. -/
theorem el_exceso_seArrastraSinPerdida (recuperacion limite : Centimos) :
    recuperacionDeducibleEnElPeriodo recuperacion limite +
      excesoPendienteDeDeduccion recuperacion limite = recuperacion := by
  unfold recuperacionDeducibleEnElPeriodo excesoPendienteDeDeduccion
  exact Nat.add_sub_cancel' (minCentimos_le_izq recuperacion limite)

/-- [LIS 106.6, párrafo 1.º] ¿Es deducible la parte de las cuotas correspondiente a la recuperación del coste?
No cuando el contrato tiene por objeto terrenos, solares y otros activos no amortizables; si tal condición
concurre solo en una parte del bien, se deduce únicamente la proporción de los elementos amortizables. -/
def recuperacionDeducibleSegunLaNaturalezaDelBien (esTerrenoSolarOActivoNoAmortizable : Bool)
    (proporcionAmortizable : Centimos) (recuperacionDelAnio : Centimos) : Centimos :=
  if esTerrenoSolarOActivoNoAmortizable then 0
  else if proporcionAmortizable = 10000 then recuperacionDelAnio
  else recuperacionDelAnio * proporcionAmortizable / 10000

example : recuperacionDeducibleSegunLaNaturalezaDelBien true 10000 (euros 1000) = 0 := by decide
example : recuperacionDeducibleSegunLaNaturalezaDelBien false 10000 (euros 1000) = euros 1000 := by decide
example : recuperacionDeducibleSegunLaNaturalezaDelBien false 5000 (euros 1000) = euros 500 := by decide

/-- [LIS 106.6, párrafo 1.º] La recuperación del coste de terrenos, solares y otros activos no amortizables no
es deducible. -/
theorem el_terreno_noEsDeducible (proporcion recuperacion : Centimos) :
    recuperacionDeducibleSegunLaNaturalezaDelBien true proporcion recuperacion = 0 := by
  simp [recuperacionDeducibleSegunLaNaturalezaDelBien]

/-- [LIS 106.5] ¿Es deducible la carga financiera satisfecha a la entidad arrendadora? Lo es en todo caso,
también cuando no se imputa contablemente en la cuenta de pérdidas y ganancias. -/
def esDeducibleLaCargaFinanciera (_seImputaEnLaCuentaDePerdidasYGanancias : Bool) : Bool := true

/-- [LIS 106.7] ¿Está condicionada a su imputación contable en la cuenta de pérdidas y ganancias la deducción de
la recuperación del coste del bien? No lo está. -/
def seCondicionaLaDeduccionALaImputacionContable : Bool := false

example : esDeducibleLaCargaFinanciera true = true := by decide
example : esDeducibleLaCargaFinanciera false = true := by decide
example : seCondicionaLaDeduccionALaImputacionContable = false := by decide

/-- [LIS 106.5] La carga financiera es deducible en todo caso, se impute o no contablemente. -/
theorem la_cargaFinanciera_esDeducibleEnTodoCaso (seImputa : Bool) :
    esDeducibleLaCargaFinanciera seImputa = true := by
  simp [esDeducibleLaCargaFinanciera]

/-- [LIS 106.7] La deducción de la recuperación del coste no está condicionada a su imputación contable. -/
theorem no_seExigeImputacionContable : seCondicionaLaDeduccionALaImputacionContable = false := by
  simp [seCondicionaLaDeduccionALaImputacionContable]

/-- [LIS 106.8] Opción del arrendatario por entender que el momento temporal del apartado 6 es el del inicio
efectivo de la construcción del activo, con los tres requisitos del apartado. -/
structure OpcionDeInicioDeLaConstruccion where
  /-- [LIS 106.8.a)] Los activos son elementos del inmovilizado material objeto de un contrato de arrendamiento
  financiero cuyas cuotas se satisfacen de forma significativa antes de la finalización de la construcción. -/
  cuotasSatisfechasDeFormaSignificativaAntesDeLaFinalizacion : Bool := true
  /-- [LIS 106.8.b)] La construcción implica un período mínimo de 12 meses. -/
  laConstruccionImplicaUnPeriodoMinimoDeDoceMeses : Bool := true
  /-- [LIS 106.8.c)] Los activos reúnen requisitos técnicos y de diseño singulares y no se corresponden con
  producciones en serie. -/
  requisitosTecnicosYDeDisenoSingularesSinProduccionEnSerie : Bool := true
  deriving Repr, DecidableEq

/-- [LIS 106.8] ¿Puede el arrendatario optar por el inicio efectivo de la construcción? Han de cumplirse
simultáneamente los tres requisitos. -/
def OpcionDeInicioDeLaConstruccion.procede (o : OpcionDeInicioDeLaConstruccion) : Bool :=
  o.cuotasSatisfechasDeFormaSignificativaAntesDeLaFinalizacion &&
    o.laConstruccionImplicaUnPeriodoMinimoDeDoceMeses &&
    o.requisitosTecnicosYDeDisenoSingularesSinProduccionEnSerie

example : ({} : OpcionDeInicioDeLaConstruccion).procede = true := by decide
example : ({ laConstruccionImplicaUnPeriodoMinimoDeDoceMeses := false } :
    OpcionDeInicioDeLaConstruccion).procede = false := by decide

/-- [LIS 106.8] Sin el período mínimo de doce meses de construcción no procede la opción por el inicio efectivo
de la construcción. -/
theorem sin_doceMesesDeConstruccion_noProcedeLaOpcion (o : OpcionDeInicioDeLaConstruccion)
    (h : o.laConstruccionImplicaUnPeriodoMinimoDeDoceMeses = false) : o.procede = false := by
  simp [OpcionDeInicioDeLaConstruccion.procede, h]

/-- [LIS 106.8, párrafo 2.º] Diferencia que no se integra en la base imponible del arrendatario cuando el bien
se pierde o queda inutilizado definitivamente por causa no imputable a él y debidamente justificada: la
diferencia positiva entre la cantidad deducida por recuperación del coste y su amortización contable. -/
def diferenciaNoImputablePorPerdidaDelBien (deducidoPorRecuperacionDelCoste amortizacionContable : Centimos)
    (perdidaPorCausaNoImputableYJustificada : Bool) : Centimos :=
  if perdidaPorCausaNoImputableYJustificada then 0
  else deducidoPorRecuperacionDelCoste - amortizacionContable

example : diferenciaNoImputablePorPerdidaDelBien (euros 5000) (euros 2000) true = 0 := by decide
example : diferenciaNoImputablePorPerdidaDelBien (euros 5000) (euros 2000) false = euros 3000 := by decide

/-- [LIS 106.8, párrafo 2.º] La pérdida o inutilización definitiva del bien por causa no imputable y justificada
no obliga a integrar la diferencia entre lo deducido y la amortización contable. -/
theorem la_perdidaDelBien_noSeIntegra (deducido amortizacion : Centimos) :
    diferenciaNoImputablePorPerdidaDelBien deducido amortizacion true = 0 := by
  simp [diferenciaNoImputablePorPerdidaDelBien]

/-! ## Capítulo XIII. Régimen de las entidades de tenencia de valores extranjeros (arts. 107 y 108) -/

/-- [LIS 107.1] Entidad que pretende acogerse al régimen de las entidades de tenencia de valores
extranjeros. -/
structure EntidadDeTenenciaDeValores where
  /-- [LIS 107.1] El objeto social comprende la actividad de gestión y administración de valores
  representativos de los fondos propios de entidades no residentes en territorio español. -/
  elObjetoSocialComprendeLaGestionYAdministracionDeValoresDeEntidadesNoResidentes : Bool := true
  /-- [LIS 107.1] Cuenta con la correspondiente organización de medios materiales y personales. -/
  cuentaConOrganizacionDeMediosMaterialesYPersonales : Bool := true
  /-- [LIS 107.1, párrafo 2.º] Los valores o participaciones representativos de su capital son
  nominativos. -/
  losValoresRepresentativosDeSuCapitalSonNominativos : Bool := true
  /-- [LIS 107.1, párrafo 3.º] Está sometida a los regímenes especiales de las agrupaciones de interés
  económico, españolas y europeas, o de las uniones temporales de empresas. -/
  estaSometidaAlRegimenDeAgrupacionesOUnionesTemporales : Bool := false
  /-- [LIS 107.1, párrafo 4.º] Tiene la consideración de entidad patrimonial en los términos del art. 5.2. -/
  esEntidadPatrimonial : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 107.1] ¿Puede acogerse la entidad al régimen? Se exige el objeto social, la organización de medios, el
carácter nominativo de los valores y no estar sometida a los regímenes de agrupaciones y uniones temporales ni
ser patrimonial. -/
def EntidadDeTenenciaDeValores.puedeAcogerse (e : EntidadDeTenenciaDeValores) : Bool :=
  e.elObjetoSocialComprendeLaGestionYAdministracionDeValoresDeEntidadesNoResidentes &&
    e.cuentaConOrganizacionDeMediosMaterialesYPersonales &&
    e.losValoresRepresentativosDeSuCapitalSonNominativos &&
    !e.estaSometidaAlRegimenDeAgrupacionesOUnionesTemporales && !e.esEntidadPatrimonial

example : ({} : EntidadDeTenenciaDeValores).puedeAcogerse = true := by decide
example : ({ esEntidadPatrimonial := true } : EntidadDeTenenciaDeValores).puedeAcogerse = false := by decide
example : ({ estaSometidaAlRegimenDeAgrupacionesOUnionesTemporales := true } :
    EntidadDeTenenciaDeValores).puedeAcogerse = false := by decide
example : ({ cuentaConOrganizacionDeMediosMaterialesYPersonales := false } :
    EntidadDeTenenciaDeValores).puedeAcogerse = false := by decide

/-- [LIS 107.1, párrafo 4.º] La entidad patrimonial no puede acogerse al régimen de las entidades de tenencia de
valores extranjeros. -/
theorem la_entidadPatrimonial_noPuedeAcogerse (e : EntidadDeTenenciaDeValores)
    (h : e.esEntidadPatrimonial = true) : e.puedeAcogerse = false := by
  simp [EntidadDeTenenciaDeValores.puedeAcogerse, h]

/-- [LIS 107.1, párrafo 3.º] La entidad sometida al régimen de las agrupaciones de interés económico o de las
uniones temporales de empresas no puede acogerse al de tenencia de valores extranjeros. -/
theorem la_agrupacion_noPuedeAcogerse (e : EntidadDeTenenciaDeValores)
    (h : e.estaSometidaAlRegimenDeAgrupacionesOUnionesTemporales = true) : e.puedeAcogerse = false := by
  simp [EntidadDeTenenciaDeValores.puedeAcogerse, h]

/-- [LIS 107.1, párrafo 2.º] Sin valores nominativos no hay régimen: el párrafo 2.º lo exige. -/
theorem sin_valoresNominativos_noHayRegimen (e : EntidadDeTenenciaDeValores)
    (h : e.losValoresRepresentativosDeSuCapitalSonNominativos = false) : e.puedeAcogerse = false := by
  simp [EntidadDeTenenciaDeValores.puedeAcogerse, h]

/-- [LIS 107.2] Comunicación de la opción y de la renuncia al régimen de las entidades de tenencia de valores
extranjeros. -/
structure OpcionDeTenenciaDeValores where
  /-- [LIS 107.2] La opción se comunica al Ministerio de Hacienda y Administraciones Públicas. -/
  seComunicaLaOpcionAlMinisterio : Bool := true
  /-- [LIS 107.2] El período impositivo finaliza con posterioridad a la comunicación. -/
  elPeriodoFinalizaConPosterioridadALaComunicacion : Bool := true
  /-- [LIS 107.2] Se ha comunicado al Ministerio la renuncia al régimen antes de la conclusión del período. -/
  seComunicaLaRenunciaAlMinisterio : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 107.2] ¿Se aplica el régimen en el período impositivo? -/
def OpcionDeTenenciaDeValores.seAplicaElRegimen (o : OpcionDeTenenciaDeValores) : Bool :=
  o.seComunicaLaOpcionAlMinisterio && o.elPeriodoFinalizaConPosterioridadALaComunicacion &&
    !o.seComunicaLaRenunciaAlMinisterio

example : ({} : OpcionDeTenenciaDeValores).seAplicaElRegimen = true := by decide
example : ({ seComunicaLaRenunciaAlMinisterio := true } :
    OpcionDeTenenciaDeValores).seAplicaElRegimen = false := by decide

/-- [LIS 107.2] La renuncia comunicada al Ministerio impide aplicar el régimen en el período impositivo. -/
theorem la_renunciaAlMinisterio_impideAplicarElRegimen (o : OpcionDeTenenciaDeValores)
    (h : o.seComunicaLaRenunciaAlMinisterio = true) : o.seAplicaElRegimen = false := by
  simp [OpcionDeTenenciaDeValores.seAplicaElRegimen, h]

/-- [LIS 108.1 y 108.2] Perceptor de los beneficios distribuidos o de la renta de la transmisión de la
participación en la entidad de tenencia de valores extranjeros. -/
inductive PerceptorDeLaRentaDeLaETVE where
  /-- [LIS 108.1.a y 108.2.a)] Contribuyente de este Impuesto o del Impuesto sobre la Renta de no Residentes con
  establecimiento permanente en territorio español. -/
  | contribuyenteDelImpuestoOConEstablecimientoPermanente
  /-- [LIS 108.1.b)] Contribuyente del Impuesto sobre la Renta de las Personas Físicas. -/
  | contribuyenteDelIRPF
  /-- [LIS 108.1.c y 108.2.b)] Entidad o persona física no residente en territorio español sin establecimiento
  permanente. -/
  | noResidenteSinEstablecimientoPermanente
  deriving Repr, DecidableEq

/-- [LIS 108.1] Tratamiento del beneficio distribuido con cargo a rentas exentas de los arts. 21 y 22. -/
inductive TratamientoDelBeneficio where
  /-- [LIS 108.1.a)] El que corresponda de acuerdo con esta Ley. -/
  | elQueCorrespondaSegunEstaLey
  /-- [LIS 108.1.b)] Renta del ahorro. -/
  | rentaDelAhorro
  /-- [LIS 108.1.c)] El beneficio no se entiende obtenido en territorio español. -/
  | noSeEntiendeObtenidoEnTerritorioEspanol
  deriving Repr, DecidableEq

/-- [LIS 108.1 y 108.4] ¿Qué tratamiento recibe el beneficio distribuido? El de las letras a) a c) del apartado
1, salvo que el perceptor resida en un país o territorio calificado como paraíso fiscal, en cuyo caso no se le
aplica la letra c) y el beneficio se rige por lo dispuesto en esta Ley. -/
def tratamientoDelBeneficioDistribuido (p : PerceptorDeLaRentaDeLaETVE)
    (resideEnParaisoFiscal : Bool) : TratamientoDelBeneficio :=
  if resideEnParaisoFiscal && decide (p = .noResidenteSinEstablecimientoPermanente) then
    .elQueCorrespondaSegunEstaLey
  else
    match p with
    | .contribuyenteDelImpuestoOConEstablecimientoPermanente => .elQueCorrespondaSegunEstaLey
    | .contribuyenteDelIRPF => .rentaDelAhorro
    | .noResidenteSinEstablecimientoPermanente => .noSeEntiendeObtenidoEnTerritorioEspanol

example : tratamientoDelBeneficioDistribuido .contribuyenteDelIRPF false = .rentaDelAhorro := by decide
example : tratamientoDelBeneficioDistribuido .noResidenteSinEstablecimientoPermanente false =
    .noSeEntiendeObtenidoEnTerritorioEspanol := by decide
example : tratamientoDelBeneficioDistribuido .noResidenteSinEstablecimientoPermanente true =
    .elQueCorrespondaSegunEstaLey := by decide
example : tratamientoDelBeneficioDistribuido .contribuyenteDelIRPF true = .rentaDelAhorro := by decide

/-- [LIS 108.1.b)] El beneficio distribuido al contribuyente del Impuesto sobre la Renta de las Personas Físicas
se considera renta del ahorro. -/
theorem para_laPersonaFisica_esRentaDelAhorro (h : resideEnParaisoFiscal = false) :
    tratamientoDelBeneficioDistribuido .contribuyenteDelIRPF resideEnParaisoFiscal = .rentaDelAhorro := by
  simp [tratamientoDelBeneficioDistribuido, h]

/-- [LIS 108.1.c)] El beneficio distribuido al no residente sin establecimiento permanente no se entiende
obtenido en territorio español. -/
theorem para_el_noResidenteSinEstablecimiento_noSeObtieneEnEspana :
    tratamientoDelBeneficioDistribuido .noResidenteSinEstablecimientoPermanente false =
      .noSeEntiendeObtenidoEnTerritorioEspanol := by
  simp [tratamientoDelBeneficioDistribuido]

/-- [LIS 108.4] Si el perceptor reside en un paraíso fiscal no se aplica la letra c) del apartado 1: el beneficio
no queda excluido de la sujeción en territorio español por esa regla. -/
theorem el_perceptorEnParaisoFiscal_noGozaDeLaExclusion :
    tratamientoDelBeneficioDistribuido .noResidenteSinEstablecimientoPermanente true =
      .elQueCorrespondaSegunEstaLey := by
  simp [tratamientoDelBeneficioDistribuido]

/-- [LIS 108.1, párrafo 2.º] La distribución de la prima de emisión recibe el tratamiento previsto para la
distribución de beneficios, y se entiende que el primer beneficio distribuido procede de rentas exentas. -/
def esLaPrimeraDistribucionDeRentasExentas (esLaPrimeraDistribucion : Bool) : Bool :=
  esLaPrimeraDistribucion

example : esLaPrimeraDistribucionDeRentasExentas true = true := by decide
example : esLaPrimeraDistribucionDeRentasExentas false = false := by decide

/-- [LIS 108.1, párrafo 2.º] El primer beneficio distribuido se entiende procedente de rentas exentas. -/
theorem el_primerBeneficio_procedeDeRentasExentas :
    esLaPrimeraDistribucionDeRentasExentas true = true := by
  simp [esLaPrimeraDistribucionDeRentasExentas]

/-- [LIS 108.2.a)] ¿Puede el contribuyente aplicar el régimen de exención del art. 21 a las rentas de la
transmisión de la participación? Solo si cumple el requisito de participación del apartado 1 de ese
artículo. -/
def seAplicaLaExencionEnLaTransmision (cumpleElRequisitoDeParticipacionDelArt21_1 : Bool) : Bool :=
  cumpleElRequisitoDeParticipacionDelArt21_1

example : seAplicaLaExencionEnLaTransmision true = true := by decide
example : seAplicaLaExencionEnLaTransmision false = false := by decide

/-- [LIS 108.2.a)] Sin el requisito de participación del art. 21.1 no hay exención en la transmisión de la
participación en la entidad de tenencia de valores. -/
theorem sin_requisitoDeParticipacion_noHayExencionEnLaTransmision :
    seAplicaLaExencionEnLaTransmision false = false := by
  simp [seAplicaLaExencionEnLaTransmision]

/-- [LIS 108.3] ¿Cumple la entidad el deber de información del apartado 3? Ha de mencionar en la memoria el
importe de las rentas exentas y los impuestos pagados en el extranjero y facilitar a sus socios la información
necesaria. -/
structure DeberDeInformacion where
  /-- [LIS 108.3] Menciona en la memoria el importe de las rentas exentas y los impuestos pagados en el
  extranjero. -/
  mencionaEnLaMemoriaLasRentasExentasYLosImpuestosPagados : Bool := true
  /-- [LIS 108.3] Facilita a sus socios la información necesaria para cumplir los apartados anteriores. -/
  facilitaLaInformacionASusSocios : Bool := true
  deriving Repr, DecidableEq

/-- [LIS 108.3] ¿Cumple la entidad el deber de información? -/
def DeberDeInformacion.cumpleElApartado3 (d : DeberDeInformacion) : Bool :=
  d.mencionaEnLaMemoriaLasRentasExentasYLosImpuestosPagados && d.facilitaLaInformacionASusSocios

example : ({} : DeberDeInformacion).cumpleElApartado3 = true := by decide
example : ({ facilitaLaInformacionASusSocios := false } : DeberDeInformacion).cumpleElApartado3 = false := by
  decide

/-- [LIS 108.3] La entidad que no facilita a sus socios la información necesaria incumple el apartado 3. -/
theorem sin_informacionASusSocios_noSeCumpleElApartado3 (d : DeberDeInformacion)
    (h : d.facilitaLaInformacionASusSocios = false) : d.cumpleElApartado3 = false := by
  simp [DeberDeInformacion.cumpleElApartado3, h]

/-! ## Capítulo XIV. Régimen de entidades parcialmente exentas (arts. 109 a 111) -/

/-- [LIS 109] ¿Se aplica el régimen de las entidades parcialmente exentas? Se aplica a las entidades a que se
refiere el apartado 3 del art. 9. -/
def seAplicaElRegimenDeParcialmenteExentas (esEntidadDelApartado3DelArt9 : Bool) : Bool :=
  esEntidadDelApartado3DelArt9

example : seAplicaElRegimenDeParcialmenteExentas true = true := by decide
example : seAplicaElRegimenDeParcialmenteExentas false = false := by decide

/-- [LIS 109] La entidad que no es de las del art. 9.3 no se rige por este capítulo. -/
theorem fueraDelArt9_3_noHayRegimen : seAplicaElRegimenDeParcialmenteExentas false = false := by
  simp [seAplicaElRegimenDeParcialmenteExentas]

/-- [LIS 110.1 y 110.2] Clases de renta de la entidad parcialmente exenta, según que el apartado 1 las declare
exentas o que el apartado 2 las excluya de la exención. -/
inductive RentaDeEntidadParcialmenteExenta where
  /-- [LIS 110.1.a)] Renta procedente de la realización de actividades que constituyen su objeto o finalidad
  específica, siempre que no tengan la consideración de actividades económicas. -/
  | deActividadesDelObjetoOFinalidadEspecificaSinSerEconomicas
  /-- [LIS 110.1.a)] Cuotas satisfechas por los asociados, colaboradores o benefactores, siempre que no se
  correspondan con el derecho a percibir una prestación derivada de una actividad económica. -/
  | cuotasDeAsociadosColaboradoresOBenefactores
  /-- [LIS 110.1.b)] Renta derivada de adquisiciones y de transmisiones a título lucrativo obtenidas o
  realizadas en cumplimiento de su objeto o finalidad específica. -/
  | derivadaDeAdquisicionesYTransmisionesATituloLucrativo
  /-- [LIS 110.1.c)] Renta puesta de manifiesto en la transmisión onerosa de bienes afectos, cuando el total
  producto obtenido se destine a nuevas inversiones. -/
  | deTransmisionOnerosaDeBienesAfectosConReinversion
  /-- [LIS 110.2] Rendimientos de actividades económicas. -/
  | rendimientosDeActividadesEconomicas
  /-- [LIS 110.2] Rentas derivadas del patrimonio. -/
  | rentasDerivadasDelPatrimonio
  /-- [LIS 110.2] Rentas obtenidas en transmisiones distintas de las señaladas en el apartado 1. -/
  | rentasDeOtrasTransmisiones
  deriving Repr, DecidableEq

/-- [LIS 110.1 y 110.2] ¿Está exenta la renta? Las del apartado 1, sí; las del apartado 2, no. -/
def RentaDeEntidadParcialmenteExenta.estaExenta : RentaDeEntidadParcialmenteExenta → Bool
  | .deActividadesDelObjetoOFinalidadEspecificaSinSerEconomicas => true
  | .cuotasDeAsociadosColaboradoresOBenefactores => true
  | .derivadaDeAdquisicionesYTransmisionesATituloLucrativo => true
  | .deTransmisionOnerosaDeBienesAfectosConReinversion => true
  | .rendimientosDeActividadesEconomicas => false
  | .rentasDerivadasDelPatrimonio => false
  | .rentasDeOtrasTransmisiones => false

example : RentaDeEntidadParcialmenteExenta.cuotasDeAsociadosColaboradoresOBenefactores.estaExenta = true := by
  decide
example : RentaDeEntidadParcialmenteExenta.rendimientosDeActividadesEconomicas.estaExenta = false := by
  decide
example : RentaDeEntidadParcialmenteExenta.rentasDerivadasDelPatrimonio.estaExenta = false := by decide

/-- [LIS 110.2] La exención no alcanza a los rendimientos de actividades económicas: son renta no exenta. -/
theorem los_rendimientosDeActividadesEconomicas_noEstanExentos :
    RentaDeEntidadParcialmenteExenta.rendimientosDeActividadesEconomicas.estaExenta = false := by
  simp [RentaDeEntidadParcialmenteExenta.estaExenta]

/-- [LIS 110.2] La exención no alcanza a las rentas derivadas del patrimonio. -/
theorem las_rentasDelPatrimonio_noEstanExentas :
    RentaDeEntidadParcialmenteExenta.rentasDerivadasDelPatrimonio.estaExenta = false := by
  simp [RentaDeEntidadParcialmenteExenta.estaExenta]

/-- [LIS 110.1.a)] Las cuotas de los asociados están exentas si no se corresponden con el derecho a percibir una
prestación derivada de una actividad económica. -/
def cuotaDeAsociado (daDerechoAUnaPrestacionDeUnaActividadEconomica : Bool) : Bool :=
  !daDerechoAUnaPrestacionDeUnaActividadEconomica

example : cuotaDeAsociado false = true := by decide
example : cuotaDeAsociado true = false := by decide

/-- [LIS 110.1.a)] La cuota que da derecho a una prestación derivada de una actividad económica no está
exenta. -/
theorem la_cuotaConPrestacionEconomica_noEstaExenta :
    cuotaDeAsociado true = false := by
  simp [cuotaDeAsociado]

/-- [LIS 110.1.c)] Requisitos de la reinversión del producto de la transmisión onerosa: la inversión ha de
realizarse dentro del plazo comprendido entre el año anterior a la fecha de entrega o puesta a disposición y
los 3 años posteriores, y mantenerse en el patrimonio durante 7 años, salvo que su vida útil sea inferior. -/
def estaDentroDelPlazoDeReinversion (aniosDesdeLaEntrega : Int) : Bool :=
  decide (-1 ≤ aniosDesdeLaEntrega ∧ aniosDesdeLaEntrega ≤ 3)

/-- [LIS 110.1.c)] Años de mantenimiento exigidos: 7, y la vida útil del elemento cuando es inferior. -/
def aniosDeMantenimientoExigidos (vidaUtilEnAnios : Nat) : Nat :=
  minCentimos 7 vidaUtilEnAnios

/-- [LIS 110.1.c)] ¿Se cumple el mantenimiento de la inversión? -/
def cumpleElMantenimiento (aniosMantenidos vidaUtilEnAnios : Nat) : Bool :=
  decide (aniosDeMantenimientoExigidos vidaUtilEnAnios ≤ aniosMantenidos)

example : estaDentroDelPlazoDeReinversion (-1) = true := by decide
example : estaDentroDelPlazoDeReinversion 3 = true := by decide
example : estaDentroDelPlazoDeReinversion 4 = false := by decide
example : estaDentroDelPlazoDeReinversion (-2) = false := by decide
example : aniosDeMantenimientoExigidos 10 = 7 := by decide
example : aniosDeMantenimientoExigidos 4 = 4 := by decide
example : cumpleElMantenimiento 4 4 = true := by decide
example : cumpleElMantenimiento 6 10 = false := by decide

/-- [LIS 110.1.c)] La inversión posterior al tercer año siguiente a la entrega queda fuera del plazo, aunque se
haga pronto. -/
theorem la_inversionDelCuartoAnio_quedaFuera : estaDentroDelPlazoDeReinversion 4 = false := by
  simp [estaDentroDelPlazoDeReinversion]

/-- [LIS 110.1.c)] La inversión hecha el año anterior a la entrega está dentro del plazo. -/
theorem la_inversionDelAnioAnterior_estaDentro : estaDentroDelPlazoDeReinversion (-1) = true := by
  simp [estaDentroDelPlazoDeReinversion]

/-- [LIS 110.1.c)] Con una vida útil de cuatro años el mantenimiento exigido son cuatro años, y no siete: el
precepto exceptúa el plazo cuando la vida útil conforme al método de amortización es inferior. -/
theorem la_vidaUtilInferior_reduceElMantenimiento : aniosDeMantenimientoExigidos 4 = 4 := by
  simp [aniosDeMantenimientoExigidos, minCentimos]

/-- [LIS 110.1.c), párrafo 3.º] Cuota íntegra que debe ingresarse, además de los intereses de demora, cuando no
se realiza la inversión dentro del plazo. -/
def cuotaAIngresarPorNoReinvertir (cuotaIntegraCorrespondienteALaRenta interesesDeDemora : Centimos) :
    Centimos :=
  cuotaIntegraCorrespondienteALaRenta + interesesDeDemora

example : cuotaAIngresarPorNoReinvertir (euros 1000) (euros 100) = euros 1100 := by decide

/-- [LIS 110.1.c), párrafo 3.º] No reinvertir en plazo obliga a ingresar la cuota íntegra de la renta, además de
los intereses de demora. -/
theorem la_faltaDeReinversion_obligaAingresarLosIntereses (cuota intereses : Centimos) (h : 0 < intereses) :
    cuota < cuotaAIngresarPorNoReinvertir cuota intereses := by
  unfold cuotaAIngresarPorNoReinvertir
  exact Nat.lt_add_of_pos_right h

/-- [LIS 110.1.c), párrafo 4.º] Renta que se integra en la base imponible cuando los elementos se transmiten
antes del término del plazo: la parte de renta no gravada, salvo que el importe obtenido sea objeto de una nueva
reinversión. -/
def rentaQueSeIntegraPorTransmisionAnticipada (rentaNoGravada : Centimos)
    (seReinvierteElImporteObtenido : Bool) : Centimos :=
  if seReinvierteElImporteObtenido then 0 else rentaNoGravada

example : rentaQueSeIntegraPorTransmisionAnticipada (euros 1000) false = euros 1000 := by decide
example : rentaQueSeIntegraPorTransmisionAnticipada (euros 1000) true = 0 := by decide

/-- [LIS 110.1.c), párrafo 4.º] La nueva reinversión del importe obtenido evita la integración de la renta no
gravada. -/
theorem la_nuevaReinversion_evitaLaIntegracion (renta : Centimos) :
    rentaQueSeIntegraPorTransmisionAnticipada renta true = 0 := by
  simp [rentaQueSeIntegraPorTransmisionAnticipada]

/-- [LIS 111.1] ¿Se determina la base imponible aplicando las normas del Título IV de la Ley? Sí, es la regla
del apartado 1. -/
def seDeterminaLaBaseImponibleSegunElTituloIV : Bool := true

example : seDeterminaLaBaseImponibleSegunElTituloIV = true := by decide

/-- [LIS 111.2.a)] ¿Es deducible el gasto? Los imputables exclusivamente a rentas exentas no lo son; los
parcialmente imputables se deducen en el porcentaje que representen los ingresos de actividades económicas
respecto de los ingresos totales. -/
def gastoDeducibleEnEntidadParcialmenteExenta (esImputableExclusivamenteARentasExentas : Bool)
    (gasto ingresosDeActividadesEconomicas ingresosTotales : Centimos) : Centimos :=
  if esImputableExclusivamenteARentasExentas then 0
  else if ingresosTotales = 0 then 0
  else gasto * ingresosDeActividadesEconomicas / ingresosTotales

example : gastoDeducibleEnEntidadParcialmenteExenta true (euros 1000) (euros 5000) (euros 10000) = 0 := by
  decide
example : gastoDeducibleEnEntidadParcialmenteExenta false (euros 1000) (euros 5000) (euros 10000) =
    euros 500 := by decide
example : gastoDeducibleEnEntidadParcialmenteExenta false (euros 1000) (euros 10000) (euros 10000) =
    euros 1000 := by decide

/-- [LIS 111.2.a)] El gasto imputable exclusivamente a rentas exentas no es fiscalmente deducible. -/
theorem el_gastoDeLasRentasExentas_noEsDeducible (gasto ingresosEconomicos ingresosTotales : Centimos) :
    gastoDeducibleEnEntidadParcialmenteExenta true gasto ingresosEconomicos ingresosTotales = 0 := by
  simp [gastoDeducibleEnEntidadParcialmenteExenta]

/-- [LIS 111.2.a)] Cuando todos los ingresos proceden de actividades económicas, el gasto parcialmente imputable
es deducible íntegramente. -/
theorem con_soloIngresosEconomicos_elGastoEsDeducibleIntegro (gasto : Centimos) :
    gastoDeducibleEnEntidadParcialmenteExenta false gasto gasto gasto = gasto := by
  unfold gastoDeducibleEnEntidadParcialmenteExenta
  rw [ite_eq_right (by decide : ¬ (false = true))]
  by_cases h : gasto = 0
  · simp [h]
  · rw [ite_eq_right (by simpa using h)]
    exact Nat.mul_div_right gasto (Nat.pos_of_ne_zero h)

/-- [LIS 111.2.b)] ¿Es deducible la cantidad que constituye aplicación de resultados? No lo es. -/
def esDeducibleLaAplicacionDeResultados : Bool := false

example : esDeducibleLaAplicacionDeResultados = false := by decide

/-- [LIS 111.2.b)] Las cantidades que constituyen aplicación de resultados y, en particular, las destinadas al
sostenimiento de las actividades exentas no son gasto deducible. -/
theorem la_aplicacionDeResultados_noEsDeducible : esDeducibleLaAplicacionDeResultados = false := by
  simp [esDeducibleLaAplicacionDeResultados]

/-- [LIS 124.3] Datos de la entidad del art. 9.3 para decidir si está obligada a presentar declaración. -/
structure DatosParaLaObligacionDeDeclarar where
  /-- [LIS 124.3] Ingresos totales del período impositivo. -/
  ingresosTotales : Centimos := 0
  /-- [LIS 124.3] Ingresos correspondientes a rentas no exentas. -/
  ingresosPorRentasNoExentas : Centimos := 0
  /-- [LIS 124.3] Todas las rentas no exentas que obtiene están sometidas a retención. -/
  todasLasRentasNoExentasEstanSometidasARetencion : Bool := true
  deriving Repr, DecidableEq

/-- [LIS 124.3] ¿Está la entidad del art. 9.3 exenta de presentar declaración? Sí cuando sus ingresos totales no
superan 75.000 euros, los correspondientes a rentas no exentas no superan 2.000 euros y todas las rentas no
exentas están sometidas a retención. -/
def DatosParaLaObligacionDeDeclarar.noEstaObligadaADeclarar
    (d : DatosParaLaObligacionDeDeclarar) : Bool :=
  decide (d.ingresosTotales ≤ euros 75000) && decide (d.ingresosPorRentasNoExentas ≤ euros 2000) &&
    d.todasLasRentasNoExentasEstanSometidasARetencion

/-- [LIS 124.3] ¿Está la entidad del art. 9.3 obligada a presentar declaración por la totalidad de sus rentas,
exentas y no exentas? -/
def DatosParaLaObligacionDeDeclarar.estaObligadaADeclarar
    (d : DatosParaLaObligacionDeDeclarar) : Bool :=
  !d.noEstaObligadaADeclarar

example : ({ ingresosTotales := euros 75000, ingresosPorRentasNoExentas := euros 2000 } :
    DatosParaLaObligacionDeDeclarar).noEstaObligadaADeclarar = true := by decide
example : ({ ingresosTotales := euros 75001 } : DatosParaLaObligacionDeDeclarar).estaObligadaADeclarar =
    true := by decide
example : ({ ingresosTotales := euros 40000, ingresosPorRentasNoExentas := euros 2001 } :
    DatosParaLaObligacionDeDeclarar).estaObligadaADeclarar = true := by decide
example : ({ ingresosTotales := euros 40000, todasLasRentasNoExentasEstanSometidasARetencion := false } :
    DatosParaLaObligacionDeDeclarar).estaObligadaADeclarar = true := by decide
example : ({ ingresosTotales := euros 40000, ingresosPorRentasNoExentas := euros 1000 } :
    DatosParaLaObligacionDeDeclarar).noEstaObligadaADeclarar = true := by decide

/-- [LIS 124.3] Superar los 75.000 euros de ingresos totales obliga a declarar aunque las rentas no exentas sean
mínimas y estén sometidas a retención. -/
theorem superarLosSetentaYCincoMil_obligaADeclarar (d : DatosParaLaObligacionDeDeclarar)
    (h : euros 75000 < d.ingresosTotales) : d.estaObligadaADeclarar = true := by
  have hno : d.noEstaObligadaADeclarar = false := by
    simp [DatosParaLaObligacionDeDeclarar.noEstaObligadaADeclarar, Nat.not_le.mpr h]
  simp [DatosParaLaObligacionDeDeclarar.estaObligadaADeclarar, hno]

/-- [LIS 124.3] Que alguna renta no exenta no esté sometida a retención obliga a declarar, aunque los ingresos
sean pequeños. -/
theorem rentaNoExentaSinRetencion_obligaADeclarar (d : DatosParaLaObligacionDeDeclarar)
    (h : d.todasLasRentasNoExentasEstanSometidasARetencion = false) :
    d.estaObligadaADeclarar = true := by
  have hno : d.noEstaObligadaADeclarar = false := by
    simp [DatosParaLaObligacionDeDeclarar.noEstaObligadaADeclarar, h]
  simp [DatosParaLaObligacionDeDeclarar.estaObligadaADeclarar, hno]

/-! ## Capítulo XV. Régimen de las comunidades titulares de montes vecinales en mano común (art. 112) -/

/-- [LIS 112.1] Finalidades a las que pueden aplicarse los beneficios del ejercicio para reducir la base
imponible de la comunidad titular de montes vecinales en mano común. -/
inductive FinalidadDeLosBeneficios where
  /-- [LIS 112.1.a)] Inversiones para la conservación, mejora, protección, acceso y servicios destinados al uso
  social al que el monte esté destinado. -/
  | inversionesParaLaConservacionMejoraProteccionAccesoYServiciosDelUsoSocial
  /-- [LIS 112.1.b)] Gastos de conservación y mantenimiento del monte. -/
  | gastosDeConservacionYMantenimientoDelMonte
  /-- [LIS 112.1.c)] Financiación de obras de infraestructura y servicios públicos, de interés social. -/
  | financiacionDeObrasDeInfraestructuraYServiciosPublicosDeInteresSocial
  deriving Repr, DecidableEq

/-- [LIS 112.1] ¿Reduce la base imponible la aplicación del beneficio a esa finalidad? Las tres letras del
apartado 1 la reducen. -/
def reduceLaBaseImponible : FinalidadDeLosBeneficios → Bool
  | .inversionesParaLaConservacionMejoraProteccionAccesoYServiciosDelUsoSocial => true
  | .gastosDeConservacionYMantenimientoDelMonte => true
  | .financiacionDeObrasDeInfraestructuraYServiciosPublicosDeInteresSocial => true

example : reduceLaBaseImponible .gastosDeConservacionYMantenimientoDelMonte = true := by decide
example : reduceLaBaseImponible
    .financiacionDeObrasDeInfraestructuraYServiciosPublicosDeInteresSocial = true := by decide

/-- [LIS 112.1] La reducción de la base imponible comprende las tres finalidades del apartado 1: no hay ninguna
que no reduzca la base. -/
theorem todas_lasFinalidades_reducenLaBase (f : FinalidadDeLosBeneficios) :
    reduceLaBaseImponible f = true := by
  cases f <;> rfl

/-- [LIS 112.1] Reducción de la base imponible: el importe de los beneficios del ejercicio aplicados a las
finalidades del apartado, sin que pueda exceder de los beneficios disponibles. -/
def reduccionDeLaBaseImponible (beneficiosDelEjercicio beneficiosAplicadosALasFinalidades : Centimos) :
    Centimos :=
  minCentimos beneficiosAplicadosALasFinalidades beneficiosDelEjercicio

/-- [LIS 112.1, párrafo 2.º] ¿Está dentro del plazo la aplicación del beneficio? Ha de efectuarse en el propio
período impositivo o en los 4 siguientes. -/
def estaDentroDelPlazoDelArt112_1 (aniosDesdeLaConclusionDelPeriodo : Nat) : Bool :=
  decide (aniosDesdeLaConclusionDelPeriodo ≤ 4)

example : reduccionDeLaBaseImponible (euros 10000) (euros 4000) = euros 4000 := by decide
example : reduccionDeLaBaseImponible (euros 10000) (euros 14000) = euros 10000 := by decide
example : estaDentroDelPlazoDelArt112_1 0 = true := by decide
example : estaDentroDelPlazoDelArt112_1 4 = true := by decide
example : estaDentroDelPlazoDelArt112_1 5 = false := by decide

/-- [LIS 112.1] La reducción no puede exceder de los beneficios del ejercicio: se reduce la base en el importe
efectivamente aplicado a las finalidades. -/
theorem la_reduccion_noExcedeLosBeneficios (beneficios aplicados : Centimos) :
    reduccionDeLaBaseImponible beneficios aplicados ≤ beneficios :=
  minCentimos_le_der aplicados beneficios

/-- [LIS 112.1, párrafo 2.º] La aplicación en el quinto año siguiente al del período impositivo queda fuera del
plazo: solo alcanza al propio período y a los 4 siguientes. -/
theorem el_quintoAnio_quedaFueraDelPlazo : estaDentroDelPlazoDelArt112_1 5 = false := by
  simp [estaDentroDelPlazoDelArt112_1]

/-- [LIS 112.2] ¿Cabe aplicar los beneficios en un plazo superior al del apartado 1? Solo si en dicho plazo se
formula un plan especial de inversiones y gastos y la Administración tributaria lo acepta. -/
def seAplicaEnPlazoSuperior (seFormulaElPlanEspecial : Bool) (seAceptaPorLaAdministracion : Bool) : Bool :=
  seFormulaElPlanEspecial && seAceptaPorLaAdministracion

example : seAplicaEnPlazoSuperior true true = true := by decide
example : seAplicaEnPlazoSuperior true false = false := by decide
example : seAplicaEnPlazoSuperior false true = false := by decide

/-- [LIS 112.2] Sin plan especial de inversiones y gastos no cabe aplicar los beneficios en un plazo superior al
del apartado 1, aunque la Administración lo acepte. -/
theorem sin_planEspecial_noHayPlazoSuperior (h : seFormulaElPlanEspecial = false) :
    seAplicaEnPlazoSuperior seFormulaElPlanEspecial seAceptaPorLaAdministracion = false := by
  simp [seAplicaEnPlazoSuperior, h]

/-- [LIS 112.1, párrafo 3.º] ¿Es la reducción compatible con la reserva de capitalización del art. 25 y con la
reserva de nivelación del art. 105? No: es incompatible con las dos. -/
def esCompatibleLaReduccionConLasReservas (aplicaLaReservaDeCapitalizacion
    aplicaLaReservaDeNivelacion : Bool) : Bool :=
  !aplicaLaReservaDeCapitalizacion && !aplicaLaReservaDeNivelacion

example : esCompatibleLaReduccionConLasReservas false false = true := by decide
example : esCompatibleLaReduccionConLasReservas true false = false := by decide
example : esCompatibleLaReduccionConLasReservas false true = false := by decide

/-- [LIS 112.1, párrafo 3.º] La reducción es incompatible con la reserva de nivelación del art. 105: aplicada
esta, no cabe aquella. -/
theorem incompatible_conLaReservaDeNivelacion (h : aplicaLaReservaDeNivelacion = true) :
    esCompatibleLaReduccionConLasReservas aplicaLaReservaDeCapitalizacion aplicaLaReservaDeNivelacion =
      false := by
  simp [esCompatibleLaReduccionConLasReservas, h]

/-- [LIS 112.3] ¿A qué tipo tributan las comunidades titulares de montes vecinales en mano común? Al tipo
general de gravamen. -/
inductive TipoAplicableALaComunidad where
  /-- [LIS 112.3] El tipo general de gravamen. -/
  | tipoGeneralDeGravamen
  /-- Cualquier otro tipo. -/
  | otroTipo
  deriving Repr, DecidableEq

/-- [LIS 112.3] Tipo que se aplica a la comunidad: el general de gravamen. -/
def tipoDeLaComunidadTitularDeMontes : TipoAplicableALaComunidad :=
  .tipoGeneralDeGravamen

example : tipoDeLaComunidadTitularDeMontes = .tipoGeneralDeGravamen := by decide

/-- [LIS 112.3] Las comunidades titulares de montes vecinales en mano común tributan al tipo general de
gravamen. -/
theorem la_comunidad_tributaAlTipoGeneral :
    tipoDeLaComunidadTitularDeMontes = TipoAplicableALaComunidad.tipoGeneralDeGravamen := by
  simp [tipoDeLaComunidadTitularDeMontes]

/-- [LIS 112.4] Datos de la comunidad para decidir si está obligada a presentar declaración. -/
structure DatosDeLaComunidadTitular where
  /-- [LIS 112.4] Obtiene ingresos sometidos al Impuesto en el período impositivo. -/
  obtieneIngresosSometidosAlImpuesto : Bool := false
  /-- [LIS 112.4] Incurre en gasto alguno. -/
  incurreEnGastoAlguno : Bool := false
  /-- [LIS 112.4] Realiza las inversiones y gastos a que se refiere el apartado 1. -/
  realizaLasInversionesYGastosDelApartado1 : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 112.4] ¿Está obligada la comunidad a presentar declaración? No en los períodos en que no obtenga
ingresos sometidos al Impuesto, ni incurra en gasto alguno, ni realice las inversiones y gastos del apartado
1. -/
def DatosDeLaComunidadTitular.estaObligadaADeclarar (d : DatosDeLaComunidadTitular) : Bool :=
  d.obtieneIngresosSometidosAlImpuesto || d.incurreEnGastoAlguno ||
    d.realizaLasInversionesYGastosDelApartado1

example : ({} : DatosDeLaComunidadTitular).estaObligadaADeclarar = false := by decide
example : ({ incurreEnGastoAlguno := true } : DatosDeLaComunidadTitular).estaObligadaADeclarar = true := by
  decide
example : ({ obtieneIngresosSometidosAlImpuesto := true } :
    DatosDeLaComunidadTitular).estaObligadaADeclarar = true := by decide

/-- [LIS 112.4] Un solo ingreso sometido al Impuesto basta para que la comunidad esté obligada a declarar. -/
theorem un_ingresoSometido_obligaADeclarar (d : DatosDeLaComunidadTitular)
    (h : d.obtieneIngresosSometidosAlImpuesto = true) : d.estaObligadaADeclarar = true := by
  simp [DatosDeLaComunidadTitular.estaObligadaADeclarar, h]

/-- [LIS 112.5] ¿Qué integran los partícipes o miembros de la comunidad en la base del Impuesto sobre la Renta
de las Personas Físicas? Las cantidades que les sean efectivamente distribuidas por la comunidad. -/
def cantidadesQueIntegranLosParticipes (cantidadesEfectivamenteDistribuidas : Centimos) : Centimos :=
  cantidadesEfectivamenteDistribuidas

example : cantidadesQueIntegranLosParticipes (euros 1500) = euros 1500 := by decide

/-! ## Capítulo XVI. Régimen de las entidades navieras en función del tonelaje (arts. 113 a 117) -/

/-- [LIS 113.1] Vías por las que una entidad puede acogerse al régimen de las entidades navieras en función del
tonelaje. -/
structure EntidadNaviera where
  /-- [LIS 113.1.a)] Está inscrita en alguno de los registros de empresas navieras referidos en el texto refundido
  de la Ley de Puertos del Estado y de la Marina Mercante. -/
  inscritaEnUnRegistroDeEmpresasNavieras : Bool := true
  /-- [LIS 113.1.a)] Su actividad comprende la explotación de buques propios o arrendados. -/
  suActividadComprendeLaExplotacionDeBuquesPropiosOArrendados : Bool := true
  /-- [LIS 113.1.b)] Realiza, en su totalidad, la gestión técnica y de tripulación de buques, entendida como la
  asunción de la completa responsabilidad de la explotación náutica del buque y de los deberes del Código
  Internacional de Gestión para la Seguridad de la Explotación de los buques. -/
  realizaEnSuTotalidadLaGestionTecnicaYDeTripulacion : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 113.1] ¿Puede acogerse la entidad al régimen? Por estar inscrita en el registro y explotar buques
propios o arrendados, o por realizar en su totalidad la gestión técnica y de tripulación. -/
def EntidadNaviera.puedeAcogerseAlRegimen (e : EntidadNaviera) : Bool :=
  (e.inscritaEnUnRegistroDeEmpresasNavieras &&
      e.suActividadComprendeLaExplotacionDeBuquesPropiosOArrendados) ||
    e.realizaEnSuTotalidadLaGestionTecnicaYDeTripulacion

/-- [LIS 113.2] Buque cuya explotación posibilita la aplicación del régimen. -/
structure Buque where
  /-- [LIS 113.2.a)] Está gestionado estratégica y comercialmente desde España o desde el resto de la Unión
  Europea o del Espacio Económico Europeo. -/
  gestionadoEstrategicaYComercialmenteDesdeEspanaOElEspacioEconomicoEuropeo : Bool := true
  /-- [LIS 113.2.b)] Es apto para la navegación marítima. -/
  aptoParaLaNavegacionMaritima : Bool := true
  /-- [LIS 113.2.b)] Está destinado exclusivamente a actividades de transporte de mercancías, pasajeros,
  salvamento y otros servicios prestados necesariamente en el mar. -/
  destinadoAlTransporteDeMercanciasPasajerosOSalvamento : Bool := true
  /-- [LIS 113.2.c)] Se destina a la actividad de remolque. -/
  actividadDeRemolque : Bool := false
  /-- [LIS 113.2.c)] Porcentaje de los ingresos del período impositivo que procede de actividades realizadas en
  los puertos y de la prestación de ayuda a un buque autopropulsado para llegar a puerto. -/
  porcentajeDeIngresosPorActividadesEnPuertos : Porcentaje := 0
  /-- [LIS 113.2.c)] Se destina a la actividad de dragado. -/
  actividadDeDragado : Bool := false
  /-- [LIS 113.2.c)] Porcentaje de los ingresos del período impositivo que procede de la actividad de transporte
  y depósito en el fondo del mar de materiales extraídos. -/
  porcentajeDeIngresosPorTransporteYDeposito : Porcentaje := 100
  /-- [LIS 113.2.c)] Está registrado en España o en otro Estado miembro de la Unión Europea o del Espacio
  Económico Europeo. -/
  registradoEnEspanaOEnUnEstadoMiembro : Bool := true
  /-- [LIS 113.4] Se destina, directa o indirectamente, a actividades pesqueras o deportivas, o es un buque de
  recreo. -/
  destinadoAActividadesPesquerasDeportivasODeRecreo : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 113.2.c)] ¿Cumple el buque de remolque el requisito de ingresos? Ha de obtener menos del 50 por ciento de
sus ingresos de actividades realizadas en los puertos y de la ayuda a un buque autopropulsado para llegar a
puerto. -/
def Buque.cumpleElRequisitoDeRemolque (b : Buque) : Bool :=
  !b.actividadDeRemolque || decide (b.porcentajeDeIngresosPorActividadesEnPuertos < 50)

/-- [LIS 113.2.c)] ¿Cumple el buque de dragado el requisito de ingresos? Ha de obtener más del 50 por ciento de
sus ingresos de la actividad de transporte y depósito en el fondo del mar de materiales extraídos. -/
def Buque.cumpleElRequisitoDeDragado (b : Buque) : Bool :=
  !b.actividadDeDragado || decide (50 < b.porcentajeDeIngresosPorTransporteYDeposito)

/-- [LIS 113.2 y 113.4] ¿Reúne el buque los requisitos del apartado 2 y no incurre en las exclusiones del
apartado 4? Los buques destinados a remolque o a dragado han de estar, además, registrados en España o en otro
Estado miembro de la Unión Europea o del Espacio Económico Europeo. -/
def Buque.cumpleLosRequisitos (b : Buque) : Bool :=
  b.gestionadoEstrategicaYComercialmenteDesdeEspanaOElEspacioEconomicoEuropeo &&
    b.aptoParaLaNavegacionMaritima && b.destinadoAlTransporteDeMercanciasPasajerosOSalvamento &&
    b.cumpleElRequisitoDeRemolque && b.cumpleElRequisitoDeDragado &&
    (!(b.actividadDeRemolque || b.actividadDeDragado) || b.registradoEnEspanaOEnUnEstadoMiembro) &&
    !b.destinadoAActividadesPesquerasDeportivasODeRecreo

/-- [LIS 113.2] Buque de 30.000 toneladas de registro neto destinado al transporte de mercancías. -/
def buqueDeTreintaMilToneladas : Buque := {}

/-- [LIS 113.2.c)] Buque destinado al remolque con el 60 por ciento de sus ingresos procedentes de actividades en
puertos. -/
def buqueDeRemolqueConDemasiadosIngresosPortuarios : Buque :=
  { actividadDeRemolque := true, porcentajeDeIngresosPorActividadesEnPuertos := 60 }

/-- [LIS 113.2.c)] Buque destinado al remolque registrado en Panamá: el párrafo que exige el registro lo sitúa
fuera de España y de otro Estado miembro de la Unión Europea o del Espacio Económico Europeo. -/
def buqueDeRemolqueRegistradoEnPanama : Buque :=
  { actividadDeRemolque := true, registradoEnEspanaOEnUnEstadoMiembro := false }

example : ({} : EntidadNaviera).puedeAcogerseAlRegimen = true := by decide
example : ({ realizaEnSuTotalidadLaGestionTecnicaYDeTripulacion := true } :
    EntidadNaviera).puedeAcogerseAlRegimen = true := by decide
example : ({ inscritaEnUnRegistroDeEmpresasNavieras := false } :
    EntidadNaviera).puedeAcogerseAlRegimen = false := by decide
example : buqueDeTreintaMilToneladas.cumpleLosRequisitos = true := by decide
example : buqueDeRemolqueConDemasiadosIngresosPortuarios.cumpleLosRequisitos = false := by decide
example : ({ buqueDeRemolqueConDemasiadosIngresosPortuarios with
    porcentajeDeIngresosPorActividadesEnPuertos := 49 } : Buque).cumpleLosRequisitos = true := by decide
example : ({ actividadDeDragado := true, porcentajeDeIngresosPorTransporteYDeposito := 50 } :
    Buque).cumpleLosRequisitos = false := by decide
example : ({ actividadDeDragado := true, porcentajeDeIngresosPorTransporteYDeposito := 51 } :
    Buque).cumpleLosRequisitos = true := by decide
example : buqueDeRemolqueRegistradoEnPanama.cumpleLosRequisitos = false := by decide
example : ({ actividadDeDragado := true, registradoEnEspanaOEnUnEstadoMiembro := false } :
    Buque).cumpleLosRequisitos = false := by decide
example : ({ destinadoAActividadesPesquerasDeportivasODeRecreo := true } : Buque).cumpleLosRequisitos =
    false := by decide

/-- [LIS 113.1] La entidad que no está inscrita en el registro ni explota buques no puede acogerse al régimen por
esa vía, pero sí por la de la gestión técnica y de tripulación en su totalidad. -/
theorem la_gestionTecnicaYDeTripulacion_esViaDeAcceso (e : EntidadNaviera)
    (h : e.realizaEnSuTotalidadLaGestionTecnicaYDeTripulacion = true) : e.puedeAcogerseAlRegimen = true := by
  simp [EntidadNaviera.puedeAcogerseAlRegimen, h]

/-- [LIS 113.2.c)] El buque de remolque con el 50 por ciento o más de ingresos portuarios no reúne los
requisitos: el precepto exige «menos del 50 por ciento». -/
theorem el_remolque_conCincuentaPorCiento_noCumple (b : Buque) (h : b.actividadDeRemolque = true)
    (hp : 50 ≤ b.porcentajeDeIngresosPorActividadesEnPuertos) :
    b.cumpleElRequisitoDeRemolque = false := by
  simp [Buque.cumpleElRequisitoDeRemolque, h, Nat.not_lt.mpr hp]

/-- [LIS 113.2.c)] El buque de dragado con el 50 por ciento de ingresos de transporte y depósito no cumple: el
precepto exige «más del 50 por ciento». -/
theorem el_dragado_conCincuentaPorCiento_noCumple (b : Buque) (h : b.actividadDeDragado = true)
    (hp : b.porcentajeDeIngresosPorTransporteYDeposito ≤ 50) :
    b.cumpleElRequisitoDeDragado = false := by
  simp [Buque.cumpleElRequisitoDeDragado, h, Nat.not_lt.mpr hp]

/-- [LIS 113.2.c)] El buque destinado a remolque o a dragado ha de estar registrado en España o en otro Estado
miembro de la Unión Europea o del Espacio Económico Europeo: registrado fuera, no reúne los requisitos aunque
cumpla los porcentajes de ingresos. -/
theorem el_buqueDeRemolqueODragadoRegistradoFuera_noCumple (b : Buque)
    (ha : (b.actividadDeRemolque || b.actividadDeDragado) = true)
    (hr : b.registradoEnEspanaOEnUnEstadoMiembro = false) : b.cumpleLosRequisitos = false := by
  have h : (!(b.actividadDeRemolque || b.actividadDeDragado) ||
      b.registradoEnEspanaOEnUnEstadoMiembro) = false := by
    simp [ha, hr]
  simp only [Buque.cumpleLosRequisitos, h, Bool.and_false, Bool.false_and]

/-- [LIS 113.4] Los buques destinados a actividades pesqueras o deportivas y los de recreo no pueden acogerse al
régimen. -/
theorem el_buquePesqueroODeportivo_quedaFuera (b : Buque)
    (h : b.destinadoAActividadesPesquerasDeportivasODeRecreo = true) : b.cumpleLosRequisitos = false := by
  simp [Buque.cumpleLosRequisitos, h]

/-- [LIS 113.4] ¿Puede aplicarse el régimen a la flota? No cuando la totalidad de los buques está fuera de los
registros de España o de otro Estado miembro de la Unión Europea o del Espacio Económico Europeo. -/
def puedeAplicarseElRegimenALaFlota (buques : List Buque) : Bool :=
  !(buques.all fun b => !b.registradoEnEspanaOEnUnEstadoMiembro)

example : puedeAplicarseElRegimenALaFlota [buqueDeTreintaMilToneladas] = true := by decide
example : puedeAplicarseElRegimenALaFlota
    [{ buqueDeTreintaMilToneladas with registradoEnEspanaOEnUnEstadoMiembro := false }] = false := by decide
example : puedeAplicarseElRegimenALaFlota
    [{ buqueDeTreintaMilToneladas with registradoEnEspanaOEnUnEstadoMiembro := false },
     buqueDeTreintaMilToneladas] = true := by decide

/-- [LIS 113.4] Con toda la flota sin registrar en España ni en otro Estado miembro de la Unión Europea o del
Espacio Económico Europeo no se aplica el régimen. -/
theorem toda_laFlotaSinRegistrar_impideElRegimen (b : Buque)
    (h : b.registradoEnEspanaOEnUnEstadoMiembro = false) :
    puedeAplicarseElRegimenALaFlota [b] = false := by
  simp [puedeAplicarseElRegimenALaFlota, h]

/-- [LIS 113.3] ¿Se mantiene la aplicación del régimen cuando se incrementa el porcentaje del tonelaje neto de
buques no registrados en España o en otro Estado miembro? Se mantiene si el porcentaje medio del tonelaje neto
de buques registrados, referido al año anterior al incremento, se mantiene durante los 3 años posteriores; la
condición no se exige cuando ese porcentaje es al menos del 60 por ciento. -/
def seMantieneElRegimenPeseAlIncremento (porcentajeMedioDeTonelajeRegistradoEnElAnioAnterior : Porcentaje)
    (seMantieneEsePorcentajeDuranteLosTresAniosPosteriores : Bool) : Bool :=
  decide (60 ≤ porcentajeMedioDeTonelajeRegistradoEnElAnioAnterior) ||
    seMantieneEsePorcentajeDuranteLosTresAniosPosteriores

example : seMantieneElRegimenPeseAlIncremento 70 false = true := by decide
example : seMantieneElRegimenPeseAlIncremento 59 false = false := by decide
example : seMantieneElRegimenPeseAlIncremento 59 true = true := by decide

/-- [LIS 113.3] Con un porcentaje medio de tonelaje registrado de al menos el 60 por ciento no se exige
mantenerlo durante los 3 años posteriores: el incremento no impide aplicar el régimen. -/
theorem con_elSesentaPorCiento_noSeExigeMantenerlo (h : 60 ≤ porcentajeMedioDeTonelajeRegistradoEnElAnioAnterior) :
    seMantieneElRegimenPeseAlIncremento porcentajeMedioDeTonelajeRegistradoEnElAnioAnterior
      seMantieneEsePorcentajeDuranteLosTresAniosPosteriores = true := by
  simp [seMantieneElRegimenPeseAlIncremento, h]

/-- [LIS 113.3] Por debajo del 60 por ciento, el incremento impide aplicar el régimen si el porcentaje no se
mantiene durante los 3 años posteriores. -/
theorem sin_mantenerElPorcentaje_impideElRegimen (h : porcentajeMedioDeTonelajeRegistradoEnElAnioAnterior < 60)
    (hm : seMantieneEsePorcentajeDuranteLosTresAniosPosteriores = false) :
    seMantieneElRegimenPeseAlIncremento porcentajeMedioDeTonelajeRegistradoEnElAnioAnterior
      seMantieneEsePorcentajeDuranteLosTresAniosPosteriores = false := by
  simp [seMantieneElRegimenPeseAlIncremento, Nat.not_le.mpr h, hm]

/-- [LIS 113.5] Circunstancias que, concurriendo simultáneamente, impiden aplicar el régimen. -/
structure CircunstanciasDelArt113_5 where
  /-- [LIS 113.5.a)] La entidad tiene la condición de mediana o gran empresa de acuerdo con la Recomendación
  2003/361/CE de la Comisión Europea. -/
  esMedianaOGranEmpresaSegunLaRecomendacion2003_361_CE : Bool := false
  /-- [LIS 113.5.b)] Percibe una ayuda de Estado de reestructuración concedida al amparo de la Comunicación
  2004/C244/02 de la Comisión Europea. -/
  percibeUnaAyudaDeEstadoDeReestructuracion : Bool := false
  /-- [LIS 113.5.c)] La Comisión Europea no hubiera tenido en cuenta los beneficios fiscales derivados de la
  aplicación de este régimen cuando tomó la decisión sobre la ayuda de reestructuración. -/
  laComisionEuropeaNoTuvoEnCuentaLosBeneficiosFiscalesDelRegimen : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 113.5] ¿Se excluye el régimen por las circunstancias del apartado 5? Solo si concurren simultáneamente
las tres. -/
def CircunstanciasDelArt113_5.excluyenElRegimen (c : CircunstanciasDelArt113_5) : Bool :=
  c.esMedianaOGranEmpresaSegunLaRecomendacion2003_361_CE && c.percibeUnaAyudaDeEstadoDeReestructuracion &&
    c.laComisionEuropeaNoTuvoEnCuentaLosBeneficiosFiscalesDelRegimen

/-- [LIS 113.5] Entidad mediana o gran empresa que percibe una ayuda de Estado de reestructuración. -/
def entidadConDosCircunstancias : CircunstanciasDelArt113_5 :=
  { esMedianaOGranEmpresaSegunLaRecomendacion2003_361_CE := true,
    percibeUnaAyudaDeEstadoDeReestructuracion := true }

/-- [LIS 113.5] La misma entidad, además, con una ayuda de reestructuración en cuya decisión la Comisión Europea
no tuvo en cuenta los beneficios fiscales del régimen. -/
def entidadConLasTresCircunstancias : CircunstanciasDelArt113_5 :=
  { esMedianaOGranEmpresaSegunLaRecomendacion2003_361_CE := true,
    percibeUnaAyudaDeEstadoDeReestructuracion := true,
    laComisionEuropeaNoTuvoEnCuentaLosBeneficiosFiscalesDelRegimen := true }

example : ({} : CircunstanciasDelArt113_5).excluyenElRegimen = false := by decide
example : entidadConDosCircunstancias.excluyenElRegimen = false := by decide
example : entidadConLasTresCircunstancias.excluyenElRegimen = true := by decide

/-- [LIS 113.5] Dos de las tres circunstancias no excluyen el régimen: el apartado exige que concurran
«simultáneamente». -/
theorem dos_circunstancias_noBastan (c : CircunstanciasDelArt113_5)
    (h : c.laComisionEuropeaNoTuvoEnCuentaLosBeneficiosFiscalesDelRegimen = false) :
    c.excluyenElRegimen = false := by
  simp [CircunstanciasDelArt113_5.excluyenElRegimen, h]

/-! ## Capítulo XVI. Base imponible por el método de estimación objetiva (art. 114) -/

/-- [LIS 114.1] Tramos de la escala de las toneladas de registro neto. -/
inductive TramoDeTonelaje where
  /-- [LIS 114.1] Entre 0 y hasta 1.000 toneladas de registro neto. -/
  | hasta1000
  /-- [LIS 114.1] Entre 1.001 y hasta 10.000 toneladas de registro neto. -/
  | de1001A10000
  /-- [LIS 114.1] Entre 10.001 y hasta 25.000 toneladas de registro neto. -/
  | de10001A25000
  /-- [LIS 114.1] Desde 25.001 toneladas de registro neto. -/
  | desde25001
  deriving Repr, DecidableEq

/-- [LIS 114.1] Importe diario por cada 100 toneladas de registro neto, en céntimos de euro: 0,90 euros en el
primer tramo, 0,70 en el segundo, 0,40 en el tercero y 0,20 desde 25.001 toneladas. -/
def importeDiarioPorCienToneladas : TramoDeTonelaje → Centimos
  | .hasta1000 => 90
  | .de1001A10000 => 70
  | .de10001A25000 => 40
  | .desde25001 => 20

/-- [LIS 114.1] Toneladas de registro neto que caen en cada tramo de la escala, computada de forma progresiva. -/
def toneladasEnElTramo : TramoDeTonelaje → Nat → Nat
  | .hasta1000, trn => minCentimos trn 1000
  | .de1001A10000, trn => minCentimos trn 10000 - 1000
  | .de10001A25000, trn => minCentimos trn 25000 - 10000
  | .desde25001, trn => trn - 25000

/-- [LIS 114.1] Tramo en que se sitúa el buque según sus toneladas de registro neto. -/
def tramoEnElQueSeSitua (trn : Nat) : TramoDeTonelaje :=
  if trn ≤ 1000 then .hasta1000
  else if trn ≤ 10000 then .de1001A10000
  else if trn ≤ 25000 then .de10001A25000
  else .desde25001

/-- [LIS 114.1] Base imponible que corresponde a un buque: se aplica a sus toneladas de registro neto la escala
del artículo, con los días del período impositivo en que el buque está a disposición del contribuyente o en que
se realiza la gestión técnica y de tripulación, excluidos los días en que no está operativo por reparaciones
ordinarias o extraordinarias. El criterio decide si la escala se aplica por tramos o si la tarifa del tramo
alcanzado se aplica a todas las toneladas del buque. -/
def baseImponibleDeUnBuque (trn dias : Nat) (c : Criterios) : Centimos :=
  if c.escalaDelTonelajeProgresivaPorTramos then
    toneladasEnElTramo .hasta1000 trn * importeDiarioPorCienToneladas .hasta1000 * dias / 100 +
      toneladasEnElTramo .de1001A10000 trn * importeDiarioPorCienToneladas .de1001A10000 * dias / 100 +
      toneladasEnElTramo .de10001A25000 trn * importeDiarioPorCienToneladas .de10001A25000 * dias / 100 +
      toneladasEnElTramo .desde25001 trn * importeDiarioPorCienToneladas .desde25001 * dias / 100
  else trn * importeDiarioPorCienToneladas (tramoEnElQueSeSitua trn) * dias / 100

/-- [LIS 114.1] Base imponible del tonelaje de una flota: la suma de la base de cada buque. -/
def baseImponibleDelTonelaje (buques : List (Nat × Nat)) (c : Criterios) : Centimos :=
  sumaCentimos (buques.map fun b => baseImponibleDeUnBuque b.1 b.2 c)

example : baseImponibleDeUnBuque 1000 1 {} = 900 := by decide
example : baseImponibleDeUnBuque 30000 1 {} = 14200 := by decide
example : baseImponibleDeUnBuque 30000 1 { escalaDelTonelajeProgresivaPorTramos := false } = 6000 := by decide
example : baseImponibleDeUnBuque 500 1 {} = 450 := by decide
example : baseImponibleDeUnBuque 500 1 { escalaDelTonelajeProgresivaPorTramos := false } = 450 := by decide
example : baseImponibleDeUnBuque 1000 365 {} = 328500 := by decide
example : baseImponibleDelTonelaje [(1000, 1), (30000, 1)] {} = 15100 := by decide

/-- [LIS 114.1] Con la escala progresiva, la base del buque es la suma de lo que corresponde a cada uno de los
cuatro tramos de la tabla. -/
theorem la_escala_progresiva_sumaLosTramos (trn dias : Nat) :
    baseImponibleDeUnBuque trn dias { escalaDelTonelajeProgresivaPorTramos := true } =
      toneladasEnElTramo .hasta1000 trn * importeDiarioPorCienToneladas .hasta1000 * dias / 100 +
        toneladasEnElTramo .de1001A10000 trn * importeDiarioPorCienToneladas .de1001A10000 * dias / 100 +
        toneladasEnElTramo .de10001A25000 trn * importeDiarioPorCienToneladas .de10001A25000 * dias / 100 +
        toneladasEnElTramo .desde25001 trn * importeDiarioPorCienToneladas .desde25001 * dias / 100 := by
  simp [baseImponibleDeUnBuque]

/-- [LIS 114.1] El criterio sobre la escala cambia la base de un buque grande: 30.000 toneladas durante un día
dan 142 euros con la escala progresiva y 60 euros aplicando la tarifa del tramo a todas las toneladas. -/
theorem el_criterio_deLaEscala_cambiaLaBase :
    baseImponibleDeUnBuque 30000 1 {} = 14200 ∧
      baseImponibleDeUnBuque 30000 1 { escalaDelTonelajeProgresivaPorTramos := false } = 6000 := by
  constructor <;> decide

/-- [LIS 114.1] En el primer tramo las dos lecturas de la escala coinciden: hasta 1.000 toneladas solo hay un
tramo y no hay escalones que aplicar. -/
theorem en_el_primerTramo_noHayDiferencia :
    baseImponibleDeUnBuque 1000 1 {} = baseImponibleDeUnBuque 1000 1
      { escalaDelTonelajeProgresivaPorTramos := false } := by decide

/-- [LIS 114.1] Los días en que el buque no está operativo por reparaciones ordinarias o extraordinarias se
excluyen del cómputo. -/
def diasComputables (diasDelPeriodo diasNoOperativoPorReparaciones : Nat) : Nat :=
  diasDelPeriodo - diasNoOperativoPorReparaciones

example : diasComputables 365 20 = 345 := by decide
example : diasComputables 365 400 = 0 := by decide

/-- [LIS 114.1] Los días no operativos por reparaciones se descuentan del cómputo y la base del buque baja con
ellos: 365 días dan 328.500 céntimos y 345 días, 310.500. -/
theorem los_diasNoOperativos_reducenLaBase :
    diasComputables 365 20 = 345 ∧
      baseImponibleDeUnBuque 1000 345 {} < baseImponibleDeUnBuque 1000 365 {} := by
  constructor <;> decide

/-- [LIS 114.1] ¿Cabe acogerse al régimen por los buques tomados en fletamento? Solo si la suma de su tonelaje
neto no supera el 75 por ciento del total de la flota. -/
def elFletamentoEstaDentroDelLimite (tonelajeNetoFletado tonelajeNetoTotalDeLaFlota : Centimos) : Bool :=
  decide (tonelajeNetoFletado * 100 ≤ 75 * tonelajeNetoTotalDeLaFlota)

example : elFletamentoEstaDentroDelLimite 7500 10000 = true := by decide
example : elFletamentoEstaDentroDelLimite 7501 10000 = false := by decide

/-- [LIS 114.1] El fletamento que supera el 75 por ciento del tonelaje de la flota queda fuera del régimen. -/
theorem el_fletamentoExcesivo_quedaFuera (fletado total : Centimos)
    (h : 75 * total < fletado * 100) : elFletamentoEstaDentroDelLimite fletado total = false := by
  simp [elFletamentoEstaDentroDelLimite, Nat.not_le.mpr h]

/-- [LIS 114.2] Reserva indisponible que se dota, en el primer ejercicio de aplicación del régimen o en el de
adquisición de los buques usados, por la diferencia positiva entre el valor normal de mercado y el valor neto
contable de cada buque, o mención separada de esa diferencia en la memoria. -/
def diferenciaAPrecisarEnReservaOMemoria (valorNormalDeMercado valorNetoContable : Centimos) : Centimos :=
  valorNormalDeMercado - valorNetoContable

example : diferenciaAPrecisarEnReservaOMemoria (euros 1200000) (euros 1000000) = euros 200000 := by decide

/-- [LIS 114.2] La multa por incumplir la obligación de no disposición de la reserva o de mención en la memoria
es del 5 por ciento de la diferencia, y se reduce conforme al art. 188.3 de la Ley General Tributaria. -/
def multaPorIncumplirLaReserva (diferencia : Centimos) : Centimos :=
  aplicarPorcentaje diferencia 5

example : multaPorIncumplirLaReserva (euros 200000) = euros 10000 := by decide

/-- [LIS 114.2] La multa es del 5 por ciento del importe de la diferencia, no del importe de la reserva. -/
theorem la_multa_esElCincoPorCientoDeLaDiferencia (diferencia : Centimos) :
    multaPorIncumplirLaReserva diferencia = diferencia * 5 / 100 := by
  simp [multaPorIncumplirLaReserva, aplicarPorcentaje]

/-- [LIS 114.2] Importe que se añade a la base imponible del régimen cuando se transmite el buque: la reserva
dotada más la diferencia entre la amortización fiscal y la contable a la fecha de la transmisión. -/
def importeQueSeAnadeAlTransmitirElBuque (reservaDotada diferenciaEntreAmortizaciones : Centimos) : Centimos :=
  reservaDotada + diferenciaEntreAmortizaciones

example : importeQueSeAnadeAlTransmitirElBuque (euros 200000) (euros 30000) = euros 230000 := by decide

/-- [LIS 114.2] La renta de la transmisión del buque se considera integrada en la base imponible calculada por el
método de estimación objetiva. -/
def laRentaDeLaTransmisionSeIntegraEnLaBaseDelTonelaje : Bool := true

example : laRentaDeLaTransmisionSeIntegraEnLaBaseDelTonelaje = true := by decide

/-- [LIS 114.3] ¿Puede la parte de base imponible determinada por el método de estimación objetiva compensarse con
bases imponibles negativas del resto de actividades de la entidad naviera? No, ni del ejercicio en curso ni de
los anteriores, ni con las pendientes de compensar al aplicar el régimen. -/
def seCompensaConLasBasesNegativasDelRestoDeActividades
    (_basesImponiblesNegativasDelRestoDeActividades : Saldo) : Bool := false

example : seCompensaConLasBasesNegativasDelRestoDeActividades (-euros 100000) = false := by decide

/-- [LIS 114.3] La base del tonelaje no se compensa con las bases imponibles negativas del resto de
actividades. -/
theorem la_baseDelTonelaje_noSeCompensa (bases : Saldo) :
    seCompensaConLasBasesNegativasDelRestoDeActividades bases = false := by
  simp [seCompensaConLasBasesNegativasDelRestoDeActividades]

/-- [LIS 114.4] Base imponible del resto de actividades de la entidad naviera: todos los ingresos que no proceden
de actividades acogidas al régimen, minorados en los gastos directamente relacionados con su obtención y en la
parte de los gastos generales de administración que proporcionalmente les corresponda. -/
def baseImponibleDelRestoDeActividades (ingresosQueNoProcedenDeLasActividadesAcogidas
    gastosDirectamenteRelacionados parteProporcionalDeGastosGeneralesDeAdministracion : Saldo) : Saldo :=
  ingresosQueNoProcedenDeLasActividadesAcogidas - gastosDirectamenteRelacionados -
    parteProporcionalDeGastosGeneralesDeAdministracion

example : baseImponibleDelRestoDeActividades 100000 30000 10000 = 60000 := by decide
example : baseImponibleDelRestoDeActividades 10000 30000 5000 = -25000 := by decide

/-- [LIS 114.4] La base del resto de actividades no incorpora las rentas acogidas al régimen: es la de sus propios
ingresos minorados en los gastos directos y en la parte proporcional de los generales. -/
theorem la_baseDelResto_noIncorporaLasRentasAcogidas
    (ingresos gastosDirectos gastosGenerales : Saldo) :
    baseImponibleDelRestoDeActividades ingresos gastosDirectos gastosGenerales =
      ingresos - (gastosDirectos + gastosGenerales) := by
  unfold baseImponibleDelRestoDeActividades
  exact Int.sub_sub ingresos gastosDirectos gastosGenerales

/-! ## Capítulo XVI. Tipo de gravamen, pagos fraccionados y aplicación del régimen (arts. 115 a 117) -/

/-- [LIS 115.1] ¿Se aplica a la entidad naviera el tipo general de gravamen del art. 29.1? «En todo caso». -/
def seAplicaElTipoGeneralDeGravamen (_esEntidadNaviera : Bool) : Bool := true

example : seAplicaElTipoGeneralDeGravamen true = true := by decide

/-- [LIS 115.2] ¿Puede reducirse la parte de cuota íntegra atribuible a la base del tonelaje por algún tipo de
deducción o bonificación? No. -/
def seReduceLaCuotaDelTonelajePorDeduccionesOBonificaciones : Bool := false

/-- [LIS 115.2] ¿Supone la adquisición de los buques afectos al régimen la aplicación de algún incentivo o
deducción fiscal? No. -/
def laAdquisicionDeLosBuquesSuponeIncentivoODeduccion : Bool := false

example : seReduceLaCuotaDelTonelajePorDeduccionesOBonificaciones = false := by decide
example : laAdquisicionDeLosBuquesSuponeIncentivoODeduccion = false := by decide

/-- [LIS 115.2] La cuota íntegra de la base del tonelaje no se reduce por deducción ni bonificación alguna. -/
theorem la_cuotaDelTonelaje_noSeReduce : seReduceLaCuotaDelTonelajePorDeduccionesOBonificaciones = false := by
  simp [seReduceLaCuotaDelTonelajePorDeduccionesOBonificaciones]

/-- [LIS 115.2, párrafo 2.º] ¿Puede minorarse la cuota del resto de la base imponible con deducciones generadas por
la adquisición de los buques antes de su afectación al régimen? No. -/
def seMinoraLaCuotaDelRestoConDeduccionesDeLosBuques : Bool := false

example : seMinoraLaCuotaDelRestoConDeduccionesDeLosBuques = false := by decide

/-- [LIS 115.2, párrafo 2.º] Las deducciones generadas por la adquisición de los buques antes de su afectación al
régimen no minoran la cuota del resto de la base imponible. -/
theorem las_deduccionesPreviasALaAfectacion_noMinoranLaCuotaDelResto :
    seMinoraLaCuotaDelRestoConDeduccionesDeLosBuques = false := by
  simp [seMinoraLaCuotaDelRestoConDeduccionesDeLosBuques]

/-- [LIS 116] ¿Sobre qué base se calculan los pagos fraccionados de la entidad acogida al régimen? Sobre la base
imponible calculada conforme a las reglas del art. 114, sin computar deducción alguna sobre la parte de cuota
derivada de ella. -/
def baseDelPagoFraccionadoDeLaEntidadNaviera (trn dias : Nat) (c : Criterios) : Centimos :=
  baseImponibleDeUnBuque trn dias c

/-- [LIS 116] ¿Se computan deducciones sobre la parte de cuota derivada de la base del tonelaje al calcular los
pagos fraccionados? No. -/
def elPagoFraccionadoComputaDeduccionesSobreLaCuotaDelTonelaje : Bool := false

example : elPagoFraccionadoComputaDeduccionesSobreLaCuotaDelTonelaje = false := by decide
example : baseDelPagoFraccionadoDeLaEntidadNaviera 1000 1 {} = 900 := by decide

/-- [LIS 116] El pago fraccionado se calcula sobre la base del art. 114 sin deducción alguna sobre esa parte de
cuota. -/
theorem el_pagoFraccionado_noComputaDeducciones :
    elPagoFraccionadoComputaDeduccionesSobreLaCuotaDelTonelaje = false := by
  simp [elPagoFraccionadoComputaDeduccionesSobreLaCuotaDelTonelaje]

/-- [LIS 117.1.a)] ¿Cuántos años dura la autorización del régimen concedida por el Ministerio de Hacienda y
Administraciones Públicas, y por cuántos puede prorrogarse? -/
def aniosDeLaAutorizacionDelRegimen : Nat := 10

/-- [LIS 117.1.a)] Duración de cada prórroga de la autorización. -/
def aniosDeCadaProrrogaDeLaAutorizacion : Nat := 10

/-- [LIS 117.1.b)] ¿Se presenta la solicitud con anterioridad al inicio del período impositivo a partir del cual
ha de surtir efectos? -/
def sePresentaLaSolicitudEnPlazo (sePresentaAntesDelInicioDelPeriodo : Bool) : Bool :=
  sePresentaAntesDelInicioDelPeriodo

/-- [LIS 117.1.c)] ¿Se entiende desestimada la solicitud por silencio? Sí, transcurrido el plazo máximo de 3
meses sin resolverse, de modo que el silencio desestimatorio opera desde el momento en que los 3 meses se han
cumplido. -/
def seEntiendeDesestimadaLaSolicitud (mesesTranscurridosSinResolver : Nat) : Bool :=
  decide (3 ≤ mesesTranscurridosSinResolver)

/-- [LIS 117.1.d)] ¿Puede formularse una nueva solicitud tras el incumplimiento de las condiciones o la renuncia?
No hasta que transcurra un mínimo de 5 años. -/
def puedeFormularNuevaSolicitud (aniosTranscurridosDesdeElIncumplimientoOLaRenuncia : Nat) : Bool :=
  decide (5 ≤ aniosTranscurridosDesdeElIncumplimientoOLaRenuncia)

example : aniosDeLaAutorizacionDelRegimen = 10 := by decide
example : aniosDeCadaProrrogaDeLaAutorizacion = 10 := by decide
example : sePresentaLaSolicitudEnPlazo true = true := by decide
example : seEntiendeDesestimadaLaSolicitud 2 = false := by decide
example : seEntiendeDesestimadaLaSolicitud 3 = true := by decide
example : puedeFormularNuevaSolicitud 4 = false := by decide
example : puedeFormularNuevaSolicitud 5 = true := by decide

/-- [LIS 117.1.a)] La autorización se concede por 10 años y puede prorrogarse por períodos adicionales de otros
10, de modo que la prórroga tiene la misma duración que la autorización inicial. -/
theorem la_prorroga_duraLoMismoQueLaAutorizacion :
    aniosDeCadaProrrogaDeLaAutorizacion = aniosDeLaAutorizacionDelRegimen := by decide

/-- [LIS 117.1.c)] La solicitud se entiende desestimada transcurrido el plazo máximo de 3 meses sin resolverse: el
silencio es negativo. -/
theorem el_silencio_esDesestimatorio (h : 3 ≤ mesesTranscurridosSinResolver) :
    seEntiendeDesestimadaLaSolicitud mesesTranscurridosSinResolver = true := by
  simp [seEntiendeDesestimadaLaSolicitud, h]

/-- [LIS 117.1.d)] Antes de transcurridos 5 años no cabe formular una nueva solicitud tras el incumplimiento o la
renuncia. -/
theorem antes_deLosCincoAnios_noCabeNuevaSolicitud (h : aniosTranscurridosDesdeElIncumplimientoOLaRenuncia < 5) :
    puedeFormularNuevaSolicitud aniosTranscurridosDesdeElIncumplimientoOLaRenuncia = false := by
  simp [puedeFormularNuevaSolicitud, Nat.not_le.mpr h]

/-- [LIS 117.1.b)] La solicitud presentada después del inicio del período impositivo no surte efectos en él. -/
theorem la_solicitudTardia_noSurtEfectos :
    sePresentaLaSolicitudEnPlazo false = false := by
  simp [sePresentaLaSolicitudEnPlazo]

/-- [LIS 117.1.c)] Antes de transcurrir los 3 meses la solicitud no se entiende desestimada: el silencio negativo
solo opera una vez agotado el plazo máximo de resolución. -/
theorem antes_deLosTresMeses_noHaySilencioDesestimatorio (h : mesesTranscurridosSinResolver < 3) :
    seEntiendeDesestimadaLaSolicitud mesesTranscurridosSinResolver = false := by
  simp [seEntiendeDesestimadaLaSolicitud, Nat.not_le.mpr h]

/-- [LIS 117.2] ¿Qué determina el incumplimiento de los requisitos del régimen? El cese de los efectos de la
autorización correspondiente y la pérdida de la totalidad de los beneficios fiscales derivados de ella. -/
def cesanLosEfectosDeLaAutorizacion (incumpleLosRequisitosDelRegimen : Bool) : Bool :=
  incumpleLosRequisitosDelRegimen

/-- [LIS 117.2] Cuotas íntegras que deben ingresarse junto a la cuota del período impositivo en que se produjo el
incumplimiento: las que hubieran debido ingresarse aplicando el régimen general del Impuesto en la totalidad de
los períodos a los que resultó de aplicación la autorización. -/
def cuotasAIngresarPorElIncumplimiento (cuotaDelPeriodoDelIncumplimiento : Centimos)
    (cuotasDeLosPeriodosAnteriores : List Centimos) : Centimos :=
  cuotaDelPeriodoDelIncumplimiento + sumaCentimos cuotasDeLosPeriodosAnteriores

/-- [LIS 117.2, párrafos 2.º y 3.º] Causa del incremento del porcentaje del tonelaje neto de buques no registrados
en España o en otro Estado miembro de la Unión Europea o del Espacio Económico Europeo del art. 113.3, que decide
a qué buques alcanza la regularización. -/
inductive CausaDelIncrementoDelTonelaje where
  /-- [LIS 117.2, párrafo 2.º] El incremento se produce por la incorporación de buques adicionales. -/
  | altaDeBuquesAdicionales
  /-- [LIS 117.2, párrafo 3.º] El incremento se produce por la baja de buques registrados en España o en otro
  Estado miembro de la Unión Europea o del Espacio Económico Europeo. -/
  | bajaDeBuquesRegistrados
  deriving Repr, DecidableEq

/-- [LIS 117.2, párrafos 2.º y 3.º] Buques a los que corresponde la regularización cuando se incumple la condición
del apartado 3 del art. 113: los buques adicionales que motivaron el incremento del tonelaje neto de buques no
registrados y, si ese incremento se produjo por la baja de buques registrados en España o en otro Estado miembro,
esos mismos buques dados de baja. Los períodos regularizados son, en ambos casos, todos los de la autorización
(`cuotasAIngresarPorElIncumplimiento`). -/
def buquesAQueAlcanzaLaRegularizacion (causa : CausaDelIncrementoDelTonelaje)
    (buquesAdicionales buquesDadosDeBaja : List Buque) : List Buque :=
  match causa with
  | .altaDeBuquesAdicionales => buquesAdicionales
  | .bajaDeBuquesRegistrados => buquesDadosDeBaja

/-- [LIS 117.2, párrafo 2.º] ¿Alcanza la pérdida del régimen a todos los buques acogidos? No: si el incumplimiento
es el de la condición del art. 113.3, se limita a los buques adicionales que motivaron el incremento. -/
def laPerdidaDelRegimenAlcanzaATodosLosBuques
    (elIncumplimientoEsElDeLaCondicionDelArt113_3 : Bool) : Bool :=
  !elIncumplimientoEsElDeLaCondicionDelArt113_3

/-- [LIS 117.3] ¿Es compatible, para un mismo buque, la aplicación de este régimen con la de la disposición
adicional cuarta de la Ley? No. -/
def esCompatibleConLaDisposicionAdicionalCuarta
    (_seAplicaLaDisposicionAdicionalCuartaAlMismoBuque : Bool) : Bool :=
  false

example : cesanLosEfectosDeLaAutorizacion true = true := by decide
example : cesanLosEfectosDeLaAutorizacion false = false := by decide
example : cuotasAIngresarPorElIncumplimiento (euros 1000) [euros 3000, euros 2000] = euros 6000 := by decide
example : buquesAQueAlcanzaLaRegularizacion .bajaDeBuquesRegistrados
    [buqueDeTreintaMilToneladas] [buqueDeRemolqueRegistradoEnPanama] = [buqueDeRemolqueRegistradoEnPanama] := by
  decide
example : laPerdidaDelRegimenAlcanzaATodosLosBuques true = false := by decide
example : laPerdidaDelRegimenAlcanzaATodosLosBuques false = true := by decide
example : esCompatibleConLaDisposicionAdicionalCuarta true = false := by decide

/-- [LIS 117.2] El incumplimiento de los requisitos del régimen hace cesar los efectos de la autorización. -/
theorem el_incumplimiento_haceCesarLaAutorizacion
    (h : incumpleLosRequisitosDelRegimen = true) :
    cesanLosEfectosDeLaAutorizacion incumpleLosRequisitosDelRegimen = true := by
  simp [cesanLosEfectosDeLaAutorizacion, h]

/-- [LIS 117.2] La regularización no se limita a la cuota del período impositivo en que se produjo el
incumplimiento: se ingresan también las cuotas íntegras de todos los períodos a los que alcanzó la autorización,
de modo que el importe a ingresar supera esa cuota en cuanto algún período anterior devengó cuota. -/
theorem la_regularizacion_comprendeLosPeriodosAnteriores (cuota : Centimos)
    (anteriores : List Centimos) (h : 0 < sumaCentimos anteriores) :
    cuota < cuotasAIngresarPorElIncumplimiento cuota anteriores := by
  unfold cuotasAIngresarPorElIncumplimiento
  exact Nat.lt_add_of_pos_right h

/-- [LIS 117.2, párrafo 2.º] El incumplimiento de la condición del art. 113.3 no priva del régimen a toda la flota:
la pérdida alcanza solo a los buques adicionales que motivaron el incremento del tonelaje. -/
theorem el_incumplimientoDelArt113_3_seLimitaALosBuquesAdicionales
    (buquesAdicionales buquesDadosDeBaja : List Buque) :
    buquesAQueAlcanzaLaRegularizacion .altaDeBuquesAdicionales buquesAdicionales buquesDadosDeBaja =
        buquesAdicionales ∧
      laPerdidaDelRegimenAlcanzaATodosLosBuques true = false := by
  refine ⟨rfl, ?_⟩
  simp [laPerdidaDelRegimenAlcanzaATodosLosBuques]

/-- [LIS 117.2, párrafos 2.º y 3.º] La causa del incremento decide a qué buques alcanza la regularización del
apartado 3 del art. 113: a los adicionales si el incremento se produjo por su incorporación y a los dados de baja
si se produjo por la baja de buques registrados en España o en otro Estado miembro. -/
theorem la_causaDelIncremento_decideLosBuquesQueSeRegularizan
    (buquesAdicionales buquesDadosDeBaja : List Buque) :
    buquesAQueAlcanzaLaRegularizacion .altaDeBuquesAdicionales buquesAdicionales buquesDadosDeBaja =
        buquesAdicionales ∧
      buquesAQueAlcanzaLaRegularizacion .bajaDeBuquesRegistrados buquesAdicionales buquesDadosDeBaja =
        buquesDadosDeBaja := by
  exact ⟨rfl, rfl⟩

/-- [LIS 117.3] La aplicación del régimen es incompatible, para un mismo buque, con la de la disposición adicional
cuarta de la Ley. -/
theorem el_regimen_esIncompatibleConLaDisposicionAdicionalCuarta :
    esCompatibleConLaDisposicionAdicionalCuarta true = false := by
  simp [esCompatibleConLaDisposicionAdicionalCuarta]

end LeyEspanola.IS.RegimenesEspecialesEmpresas
