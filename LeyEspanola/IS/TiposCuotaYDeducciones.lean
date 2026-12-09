import LeyEspanola.IS.Tipos

/-!
# Impuesto sobre Sociedades: tipos, cuota, bonificaciones, deducciones y pagos fraccionados

Formaliza el **Título VI completo** de la **Ley 27/2014, de 27 de noviembre, del Impuesto sobre
Sociedades** (LIS) —la determinación de la deuda tributaria—, junto con la **disposición transitoria
cuadragésima cuarta** (aplicación transitoria de los tipos de gravamen de la Ley 7/2024) y la
**disposición adicional decimocuarta** (pagos fraccionados mínimos), sobre el texto consolidado de
`fuentes/es/BOE-A-2014-12328.md` (BOE-A-2014-12328, texto consolidado a 21/11/2026).

Se formaliza:
* el tipo de gravamen ([LIS 29.1]): el tipo general del **25 por ciento**, la **escala de la
  microempresa** con cifra de negocios inferior a 1 millón de euros (0 a 50.000 euros y resto), su
  proporcionalidad cuando el período impositivo dura menos de un año, el **20 por ciento** de la
  entidad de reducida dimensión del art. 101 y el **15 por ciento** de la entidad de nueva creación
  en el primer período con base imponible positiva y en el siguiente, con las dos reglas que
  excluyen entender iniciada la actividad y la exclusión de las entidades patrimoniales;
* los tipos especiales: el de las cooperativas fiscalmente protegidas y el de los resultados
  extracooperativos de las cooperativas de crédito y cajas rurales ([LIS 29.2]), el 10 por ciento de
  las entidades de la Ley 49/2002 ([LIS 29.3]), el 1 por ciento de las instituciones de inversión
  colectiva y del fondo de regulación del mercado hipotecario con sus requisitos de accionistas
  ([LIS 29.4]), el 0 por ciento de los fondos de pensiones ([LIS 29.5]), el 30 por ciento de las
  entidades de crédito y de hidrocarburos ([LIS 29.6]) y el tipo especial de la Zona Especial
  Canaria ([LIS 29.7]);
* la aplicación transitoria de la Ley 7/2024 ([LIS DT44.1], [LIS DT44.2], [LIS DT44.3],
  [LIS DT44.4]): las escalas de 2025 (21 y 22 por ciento) y de 2026 (19 y 21 por ciento) y los
  tipos de la entidad de reducida dimensión de 2025 a 2028 (24, 23, 22 y 21 por ciento) hasta
  converger en los del art. 29.1;
* la cuota íntegra como aplicación del tipo a la base imponible, con los ajustes del art. 105
  ([LIS 30.1]), y la cuota líquida como cuota íntegra minorada en bonificaciones y deducciones,
  que «en ningún caso podrá ser negativa» ([LIS 30.2]);
* la **tributación mínima** ([LIS 30bis.1]): el 15 por ciento de la base imponible —minorada en la
  parte de las operaciones de la Zona Especial Canaria y en la Reserva por Inversiones del art. 27
  de la Ley 19/1994— para los contribuyentes con cifra de negocios de al menos 20 millones de
  euros o que tributen en consolidación fiscal, el 10 por ciento de las entidades de nueva
  creación, el 18 por ciento de las del art. 29.6, la escala de la microempresa multiplicada por
  quince veinticincoavos redondeada por exceso, el tipo de la entidad de reducida dimensión
  multiplicado por la misma fracción, el 60 por ciento de la cuota íntegra de las cooperativas del
  art. 20 de la Ley 20/1990 y las exclusiones de los apartados 3, 4 y 5 del art. 29 y de las
  SOCIMI, con las reglas de orden del apartado 2 ([LIS 30bis.2]) y el arrastre del apartado 3
  ([LIS 30bis.3]);
* la deducción para evitar la doble imposición jurídica internacional ([LIS 31.1]) como la menor
  entre lo satisfecho en el extranjero y la cuota íntegra española de esas rentas, con el tope del
  convenio, la exclusión de los impuestos no pagados por beneficio fiscal, la agrupación por país
  —salvo los establecimientos permanentes, que se computan aisladamente— ([LIS 31.2], [LIS 31.3],
  [LIS 31.4]), el arrastre ([LIS 31.6]) y la prescripción decenal ([LIS 31.7]); y la deducción por
  doble imposición económica internacional de dividendos ([LIS 32.1]) con el 5 por ciento de
  participación y el año de posesión ([LIS 32.1.a], [LIS 32.1.b]), el concepto de dividendo y la
  exclusión del que debe entregarse a otra entidad ([LIS 32.2]), los impuestos de las participadas
  indirectas ([LIS 32.3]), el límite conjunto con el art. 31 y la reducción del 5 por ciento por
  gastos de gestión ([LIS 32.4]), el arrastre ([LIS 32.5]) y la prescripción decenal ([LIS 32.8]);
* la bonificación por rentas de Ceuta y Melilla ([LIS 33.1]) con sus sujetos ([LIS 33.1.a] a
  [LIS 33.1.c]), el concepto de renta obtenida allí ([LIS 33.2]), la presunción por lugar fijo de
  negocios y persona empleada con sus dos importes ([LIS 33.3]), la imputación de las entidades
  pesqueras ([LIS 33.4]) y de navegación marítima y aérea ([LIS 33.5]) y la extensión a las rentas
  obtenidas fuera ([LIS 33.6]); y la bonificación del 99 por ciento por prestación de servicios
  públicos locales ([LIS 34]);
* las deducciones para incentivar determinadas actividades: I+D e innovación tecnológica
  ([LIS 35.1] y [LIS 35.2]) con el 25, 42, 17 y 8 por ciento y el 12 y 15 por ciento, el límite de
  1 millón de euros de la adquisición de tecnología ([LIS 35.2.a]), las exclusiones ([LIS 35.3]),
  los informes motivados vinculantes ([LIS 35.4]) y el desarrollo reglamentario ([LIS 35.5]);
  las producciones cinematográficas, series audiovisuales y espectáculos en vivo ([LIS 36.1],
  [LIS 36.2] y [LIS 36.3]); la creación de empleo ([LIS 37.1] a [LIS 37.4]); la creación de empleo
  para trabajadores con discapacidad ([LIS 38.1] a [LIS 38.3]); las inversiones de las autoridades
  portuarias ([LIS 38bis.1] a [LIS 38bis.6]); y las contribuciones empresariales a sistemas de
  previsión social empresarial ([LIS 38ter]);
* las normas comunes del art. 39: orden de práctica y plazo de 15 años —18 para el art. 35—
  ([LIS 39.1]), el límite conjunto del 25 por ciento elevado al 50 por ciento ([LIS 39.1]), la
  monetización con descuento del 20 por ciento y su tope de 3 millones de euros más 2 millones
  adicionales ([LIS 39.2]), el abono de la deducción del art. 36.2 ([LIS 39.3]), la regla de una
  inversión y una deducción ([LIS 39.4]), la permanencia de los elementos ([LIS 39.5]), la
  prescripción decenal ([LIS 39.6]) y la financiación por terceros con el límite del 1,20
  ([LIS 39.7]);
* los pagos fraccionados ([LIS 40.1]): los plazos de abril, octubre y diciembre, las dos
  modalidades —el 18 por ciento de la cuota íntegra del último período ([LIS 40.2]) y el cinco
  séptimos del tipo de gravamen redondeado por defecto sobre la base del período ([LIS 40.3])—, la
  opción por esa modalidad con su ejercicio en la declaración censal durante el mes de febrero, la
  vinculación a ella y la renuncia en los mismos plazos ([LIS 40.3, párrafos 3.º y 4.º]), su
  obligatoriedad por encima de 6 millones de euros, la habilitación a la Ley de Presupuestos
  ([LIS 40.4]) y su carácter de deuda tributaria ([LIS 40.5]); el pago fraccionado mínimo de la
  disposición adicional decimocuarta (23 y 25 por ciento del resultado positivo, diecinueve
  veinteavos del tipo redondeado por exceso —que sustituyen al cinco séptimos cuando la entidad
  está sujeta al mínimo—) con su régimen transitorio ([LIS DA14.2]) y la deducción de retenciones,
  ingresos a cuenta y pagos fraccionados de la cuota líquida con devolución de oficio del exceso
  ([LIS 41]).

El orden de las secciones sigue el de los artículos.

No formalizado:
- [LIS 29.1] no formalizado en parte: el importe neto de la cifra de negocios se determina «con
  arreglo a lo dispuesto en los apartados 2 y 3 del artículo 101»; el módulo recibe la cifra ya
  referida al grupo (`incnDelPeriodoAnterior`) y no reconstruye las eliminaciones e
  incorporaciones de la normativa contable.
- [LIS 29.4] no formalizado en parte: el número mínimo de accionistas y de partícipes lo fijan los
  arts. 9.4 y 5.4 de la Ley 35/2003 y el Reglamento de desarrollo de esa Ley, que no se formalizan;
  llegan como dato (`numeroMinimoExigido`), y el cómputo de los accionistas con acciones de 2.500 y
  de 12.500 euros se recibe ya hecho (`numeroDeAccionistasComputables`).
- [LIS 29.4.d] no formalizado en parte: el certificado final de obra del art. 6 de la Ley 38/1999 y
  la comunicación a la Administración tributaria se reciben como datos; se formalizan el límite del
  20 por ciento, el plazo de 7 años y la enajenación anticipada.
- [LIS 29.7] no formalizado: el tipo de la Zona Especial Canaria es el que resulte del art. 43 de
  la Ley 19/1994, que no forma parte de este texto; llega como dato
  (`tipoDeLaZonaEspecialCanaria`).
- [LIS 31.2] no formalizado en parte: la inclusión del impuesto satisfecho en la renta y en la base
  imponible del contribuyente se recibe como dato (la renta llega ya integrada en la base); se
  formaliza la parte no deducida como gasto deducible.
- [LIS 31.4] no formalizado: la determinación de las rentas del establecimiento permanente se
  remite al art. 22.5 de la Ley, que no se formaliza aquí; la renta llega como dato.
- [LIS 31.5] no formalizado: el apartado está derogado y no contiene regla.
- [LIS 32.1] no formalizado en parte: el impuesto «efectivamente pagado» por la entidad no
  residente, en la cuantía correspondiente a los dividendos, es un dato de la entidad participada
  (`impuestoAtribuibleAlDividendo`): el módulo no reconstruye la liquidación de la no residente.
- [LIS 32.2] no formalizado en parte: la regla de imputación de las reservas distribuidas al
  acuerdo social se recibe como dato; se formalizan el concepto de dividendo y la exclusión del
  importe que debe entregarse a otra entidad.
- [LIS 32.6] y [LIS 32.7] no formalizado: los apartados están derogados y no contienen regla.
- [LIS 33.2] no formalizado en parte: el «cierre de un ciclo mercantil con resultados económicos»
  es un concepto jurídico que se recibe como dato (`cierraUnCicloMercantil`); se formalizan el
  arrendamiento de inmuebles situados en Ceuta y Melilla y la exclusión de las operaciones
  aisladas.
- [LIS 33.3] no formalizado en parte: la determinación de las cantidades «a nivel del grupo de
  sociedades» llega ya agregada en el número de personas empleadas.
- [LIS 33.6] no formalizado en parte: el requisito de que «al menos la mitad de sus activos estén
  situados» en Ceuta o Melilla se recibe como dato (`laMitadDeLosActivosEstaAlli`).
- [LIS 35.1.a], [LIS 35.1.b] y [LIS 35.2.a] no formalizado en parte: la calificación de una
  actividad como investigación, desarrollo o innovación tecnológica es un juicio técnico que llega
  como dato; el módulo formaliza la base, los porcentajes, los límites y las exclusiones del
  apartado 3.
- [LIS 35.4] no formalizado en parte: el informe motivado del Ministerio y los acuerdos previos de
  valoración se modelan como vías de calificación con el efecto que el precepto les atribuye —ser
  vinculantes para la Administración tributaria—; su procedimiento no se formaliza.
- [LIS 36.1.a')] y [LIS 36.2.a')] no formalizado: los certificados de nacionalidad y de carácter
  cultural del Instituto de la Cinematografía y de las Artes Audiovisuales y la entrega de copia a
  la Filmoteca se reciben como datos (`certificadoDeNacionalidad`, `certificadoCultural`,
  `copiaEnLaFilmoteca`).
- [LIS 36.2.b)] no formalizado en parte: el importe máximo de la ayuda de *minimis* lo fija el
  Reglamento (UE) 1407/2013, que no se formaliza; llega como dato.
- [LIS 36.3] no formalizado en parte: el certificado del Instituto Nacional de las Artes Escénicas
  y de la Música y el destino del 50 por ciento de los beneficios se reciben como datos.
- [LIS 37.1] y [LIS 37.2] no formalizado en parte: el contrato por tiempo indefinido de apoyo a
  los emprendedores se define en el art. 4 de la Ley 3/2012 y el certificado del Servicio Público
  de Empleo Estatal aporta el importe de la prestación; ambas cosas llegan como datos.
- [LIS 37.3] no formalizado en parte: la regularización se remite al art. 125.3 de la Ley; se
  formalizan el período de aplicación y las causas que no incumplen el mantenimiento del empleo.
- [LIS 38.3] no formalizado: es una exclusión del cómputo del art. 102, que este módulo no
  formaliza; se registra como dato del cálculo de la libertad de amortización.
- [LIS 38bis.1.a)] no formalizado en parte: los dieciocho supuestos de inversión y gasto de las
  autoridades portuarias se enumeran como un catálogo cerrado de conceptos, sin cuantificar cada
  uno: el porcentaje es el de la intensidad máxima de ayuda del Reglamento (UE) 651/2014.
- [LIS 38bis.1.c)] y [LIS 38bis.2] no formalizado en parte: la declaración de compatibilidad de la
  Comisión Europea llega como dato (`declaradaCompatiblePorLaComision`); se formaliza que la
  deducción no se aplica antes del período en que se declara.
- [LIS 38bis.4] y [LIS 38bis.6] no formalizado: son obligaciones de registro contable y una
  habilitación reglamentaria, sin regla cuantificable.
- [LIS 39.2] no formalizado en parte: el informe motivado y el acuerdo previo de valoración llegan
  como datos; se formalizan el descuento del 20 por ciento, los topes, el plazo de un año, la
  plantilla y el destino del 80 por ciento de la deducción.
- [LIS 39.7] no formalizado en parte: el contrato de financiación y la comunicación a la
  Administración tributaria llegan como datos; se formalizan el límite del 1,20, la exclusión de
  los vinculados y la incompatibilidad con la deducción del productor.
- [LIS 40.4] no formalizado: la habilitación a la Ley de Presupuestos Generales del Estado para
  modificar los porcentajes se registra como parámetro (`porcentajeDel40_2`), sin fijar cifras de
  presupuestos que este texto no contiene.

Simplificaciones:
* Los importes van en céntimos de euro y los porcentajes en puntos básicos, como en
  `LeyEspanola.IS.Tipos`: el 25 por ciento son 2500 puntos básicos y 50.000 euros son 5.000.000
  céntimos.
  Caso: una base imponible de 100.000 euros de una microempresa tributa 8.500 euros por el primer
  tramo y 10.000 por el resto (18.500 euros), y no 25.000.
  Fuente: art. 29.1.a) y b) LIS (BOE-A-2014-12328): «Por la parte de base imponible comprendida
  entre 0 y 50.000 euros, al tipo del 17 por ciento» y «Por la parte de base imponible restante, al
  tipo del 20 por ciento».
* El módulo cubre los períodos impositivos que se inicien a partir de 2025, que es el ámbito en el
  que el texto consolidado fija la escala de la microempresa y los tipos de la entidad de reducida
  dimensión: `escalaDeMicroempresas` devuelve la escala de 2025 para cualquier año anterior a 2026
  porque la redacción anterior del art. 29.1 no forma parte de este texto.
  Caso: un período que se inicie en 2026 aplica 19 y 21 por ciento; uno de 2027 aplica 17 y 20.
  Fuente: art. 29.1 LIS y DT 44.ª, apartados 1 y 2, añadida por la disposición final 8.8 de la Ley
  7/2024, de 20 de diciembre.
* La escala se aplica por tramos de base imponible con la división entera truncada al céntimo, y el
  primer tramo se reduce proporcionalmente por días naturales del período (`diasDelPeriodo`), no
  por meses.
  Caso: un período de 182 días tiene un primer tramo de 50.000 × 182 / 365 = 24.931,50 euros, de
  modo que una base de 100.000 euros tributa 19.252,05 euros.
  Fuente: art. 29.1, párrafo 3.º, LIS: «la parte de la base imponible que tributará al tipo del 17
  por ciento será la resultante de aplicar a 50.000 euros la proporción en la que se hallen el
  número de días del período impositivo entre 365 días».
* Los tipos que la Ley remite a otra norma llegan como datos: el de la Zona Especial Canaria
  ([LIS 29.7]), la intensidad máxima de ayuda de las autoridades portuarias ([LIS 38bis.1.b)]) y
  el importe máximo de la ayuda de *minimis* ([LIS 36.2.b)]).
  Caso: dos autoridades portuarias con la misma inversión deducen cantidades distintas si la
  intensidad máxima de ayuda autorizada difiere; el módulo no la fija.
  Fuente: arts. 29.7, 36.2.b) y 38bis.1.b) LIS, que se remiten a la Ley 19/1994, al Reglamento (UE)
  1407/2013 y al Reglamento (UE) 651/2014.
* La calificación de las actividades como investigación, desarrollo o innovación tecnológica y el
  «cierre de un ciclo mercantil» de Ceuta y Melilla se reciben como datos, porque son juicios
  técnicos o jurídicos que el texto no reduce a una cifra.
  Caso: dos proyectos con los mismos gastos deducen lo mismo si ambos están calificados como I+D, y
  nada si el informe los excluye por el apartado 3.
  Fuente: arts. 35.1.a), 35.2.a) y 33.2 LIS.

Interpretaciones:
* La bonificación por rentas de Ceuta y Melilla es del **60 por ciento** en el texto consolidado
  que se formaliza, no del 50 por ciento: el apartado 1 fue modificado por el art. 3.1 del Real
  Decreto-ley 22/2026, con efectos para los períodos iniciados a partir de 1 de enero de 2026. El
  modelo fija el 60 por ciento desde 2026 y deja el porcentaje anterior como parámetro
  (`bonificacionAnteriorA2026`), porque la redacción derogada no forma parte de este texto.
  Caso: una entidad con 100 euros de cuota íntegra imputable a rentas de Melilla bonifica 60 euros
  en un período iniciado en 2026 y 50 si se toma el parámetro por defecto para un período anterior.
  Fuente: art. 33.1 LIS y su nota de consolidación («Se modifican los apartados 1 y 3 por el art.
  3.1 y 2 del Real Decreto-ley 22/2026, de 1 de septiembre, con efectos para los períodos
  impositivos iniciados a partir del 1 de enero de 2026»).
* La monetización del art. 39.2 tiene un tope de **3 millones de euros anuales** y otro adicional
  de **2 millones** cuando los gastos de I+D superan el 10 por ciento de la cifra de negocios: el
  texto consolidado no contiene topes de 1 ni de 5 millones de euros, y la cifra de 1 millón que
  aparece en el capítulo es la base máxima de la adquisición de tecnología del art. 35.2.a).3.º.
  Caso: una entidad con 10 millones de deducción del art. 35 y gastos de I+D del 12 por ciento de su
  cifra de negocios aplica o cobra como máximo 5 millones (3 + 2); sin superar el 10 por ciento, 3.
  Fuente: art. 39.2, párrafos 2.º y 4.º, LIS: «no podrá superar conjuntamente el importe de 3
  millones de euros anuales» y «hasta un importe adicional de 2 millones de euros».
* El art. 29.1 enumera primero la escala de la microempresa y después el tipo del 20 por ciento de
  la entidad de reducida dimensión. Se lee que la escala prevalece cuando la entidad reúne las dos
  condiciones, porque el propio art. 29.1 remite a «un tipo diferente del general» y el tipo de la
  entidad de reducida dimensión también lo es: sin esa lectura, la escala de la microempresa no se
  aplicaría nunca, ya que toda microempresa con cifra de negocios inferior a 1 millón de euros
  cumple el art. 101. La lectura contraria queda en `Criterios`.
  Caso: una sociedad con 500.000 euros de cifra de negocios y un período iniciado en 2029 tributa
  al 17 y 20 por ciento si prevalece la escala y al 20 por ciento si prevalece el tipo de la
  entidad de reducida dimensión.
  Fuente: art. 29.1, párrafos 1.º y 4.º, LIS: «aplicarán los tipos que se indican en la siguiente
  escala, salvo que de acuerdo con lo previsto en este artículo deban tributar a un tipo diferente
  del general» y «las entidades que cumplan las previsiones previstas en el artículo 101 de esta
  ley tributarán al tipo del 20 por ciento».
* La concurrencia de la escala de la microempresa con el tipo de la entidad de reducida dimensión no
  se plantea en 2025 ni en 2026: la DT 44.ª, apartados 1.a) y 2.a), sustituye la escala del art.
  29.1 por una escala propia para esos dos ejercicios, con la misma cláusula de salvedad («salvo
  que deban tributar a un tipo diferente del general»), de modo que la escala transitoria se aplica
  siempre a la microempresa y la bifurcación de `Criterios` solo decide desde 2027, primer ejercicio
  sin escala transitoria propia.
  Caso: una microempresa con 500.000 euros de cifra de negocios tributa al 21 y 22 por ciento en
  2025 aunque se tome la lectura favorable al tipo de la entidad de reducida dimensión (24 por
  ciento), y en 2027 el resultado depende de la lectura: 17 y 20 por ciento frente al 22 por ciento
  de la entidad de reducida dimensión.
  Fuente: DT 44.ª, apartados 1.a) y 2.a), LIS: «Con efectos para los períodos impositivos que se
  inicien dentro del año 2025, a efectos de lo dispuesto en el artículo 29.1 de la LIS, se aplicarán
  las siguientes especialidades: a) Las entidades cuyo importe neto de la cifra de negocios del
  período impositivo inmediato anterior sea inferior a 1 millón de euros, aplicarán la siguiente
  escala, salvo que deban tributar a un tipo diferente del general».
* El art. 40.3 manda multiplicar «por cinco séptimos el tipo de gravamen redondeado por defecto».
  Se lee que el redondeo por defecto alcanza al porcentaje resultante del producto —17 por ciento
  para el tipo general del 25, en lugar de 17,85—, porque los tipos del art. 29 son enteros y, con
  la otra lectura, la expresión «redondeado por defecto» no tendría efecto. La lectura contraria
  queda en `Criterios`.
  Caso: con un tipo del 25 por ciento el pago fraccionado del art. 40.3 es el 17 por ciento de la
  base, o el 17,85 por ciento si el redondeo no alcanza al producto.
  Fuente: art. 40.3, párrafo 9.º, LIS: «el porcentaje que resulte de multiplicar por cinco séptimos
  el tipo de gravamen redondeado por defecto».

Criterios:
* Dos bifurcaciones del texto quedan parametrizadas en `Criterios`, cada una con su caso y su
  fuente en el docstring del campo: la preferencia de la escala de la microempresa sobre el tipo de
  la entidad de reducida dimensión en los ejercicios sin escala transitoria propia, es decir desde
  2027 (art. 29.1 y DT 44.ª), y el alcance del redondeo del porcentaje del pago fraccionado
  (art. 40.3 y DA 14.1.b)).

Fricción:
* El art. 29.1 excluye del 20, 17 y 15 por ciento a las entidades patrimoniales y el art. 101.1
  excluye los incentivos de la entidad de reducida dimensión cuando es patrimonial: la misma
  entidad queda fuera de los dos regímenes y tributa al tipo general. No es contradicción, sino
  concurrencia de exclusiones, y lo comprueba
  `laEntidadPatrimonial_noAplicaLaEscala`.
-/

set_option maxRecDepth 4000

namespace LeyEspanola.IS.TiposCuotaYDeducciones

open LeyEspanola.IS

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 29.1 y DT 44.ª: la escala de la microempresa (17 y 20 por ciento) y el tipo de la entidad
  de reducida dimensión (20 por ciento) pueden concurrir en la misma entidad, porque toda entidad
  con cifra de negocios inferior a 1 millón de euros cumple el art. 101. `true` = prevalece
  la escala, por ser la regla específica que el párrafo 1.º enumera antes y porque el párrafo 4.º se
  abre con «No obstante» (lectura adoptada); `false` = prevalece el tipo del art. 101, por ser un
  tipo «diferente del general» al que el párrafo 1.º se remite. La bifurcación solo decide en los
  ejercicios sin escala transitoria propia: en 2025 y 2026 la escala de la DT 44.ª, apartados 1.a) y
  2.a), se aplica siempre (`hayEscalaTransitoriaDeMicroempresas`).
  Caso: una sociedad con 500.000 euros de cifra de negocios y base de 100.000 euros paga 18.500
  euros con `true` (17 y 20 por ciento por tramos) y 20.000 euros con `false` (20 por ciento del
  art. 29.1) si el período se inicia en 2029; en un período iniciado en 2025 paga 21.500 euros
  (escala de 2025) con las dos lecturas, y en uno de 2027, 22.000 euros con `false` (22 por ciento)
  frente a 18.500 con `true`.
  Fuente: art. 29.1, párrafos 1.º y 4.º, LIS (BOE-A-2014-12328): «...aplicarán los tipos que se
  indican en la siguiente escala, salvo que de acuerdo con lo previsto en este artículo deban
  tributar a un tipo diferente del general» y «No obstante, las entidades que cumplan las
  previsiones previstas en el artículo 101 de esta ley tributarán al tipo del 20 por ciento»; DT
  44.ª, apartados 1.a) y 2.a): «a efectos de lo dispuesto en el artículo 29.1 de la LIS, se aplicarán
  las siguientes especialidades: a) Las entidades cuyo importe neto de la cifra de negocios del
  período impositivo inmediato anterior sea inferior a 1 millón de euros, aplicarán la siguiente
  escala, salvo que deban tributar a un tipo diferente del general». -/
  laEscalaDeMicroempresasPrevaleceSobreElTipoDeReducidaDimension : Bool := true
  /-- Art. 40.3 y DA 14.1.b): el porcentaje del pago fraccionado es el producto del tipo por cinco
  séptimos (art. 40.3) o por diecinueve veinteavos (DA 14.1.b)), y el precepto añade «redondeado
  por defecto» y «redondeado por exceso», respectivamente. `true` = el redondeo alcanza al
  porcentaje resultante del producto, que se lleva al punto entero (lectura adoptada); `false` =
  el redondeo alcanza solo al tipo de gravamen, que ya es entero, y el porcentaje conserva sus
  centésimas.
  Caso: con un tipo del 25 por ciento, la base del pago fraccionado del art. 40.3 se multiplica por
  el 17 por ciento con `true` (2.500 × 5 / 7 = 1.785,7 puntos básicos, redondeado a 1.700) y por el
  17,85 por ciento con `false`; si la entidad está sujeta al pago fraccionado mínimo de la DA 14.ª,
  el porcentaje es el 24 por ciento con `true` (2.500 × 19 / 20 = 2.375, redondeado por exceso a
  2.400) y el 23,75 por ciento con `false`.
  Fuente: art. 40.3, párrafo 9.º, LIS: «el porcentaje que resulte de multiplicar por cinco séptimos
  el tipo de gravamen redondeado por defecto», y DA 14.1.b): «el resultado de multiplicar por
  diecinueve veinteavos el tipo de gravamen redondeado por exceso». -/
  elRedondeoDelPorcentajeDelPagoFraccionadoAlcanzaAlProducto : Bool := true
  deriving Repr, DecidableEq

/-! ## Aritmética de tipos y redondeos -/

/-- Mínimo de dos porcentajes en puntos básicos. -/
def minPuntos (a b : PuntosBasicos) : PuntosBasicos := if a ≤ b then a else b

/-- [LIS 30bis.1, párrafo 4.º] Redondeo por exceso al punto porcentual entero. -/
def redondeoPorExcesoAlPuntoEntero (pb : PuntosBasicos) : PuntosBasicos := (pb + 99) / 100 * 100

/-- [LIS 40.3] Redondeo por defecto al punto porcentual entero. -/
def redondeoPorDefectoAlPuntoEntero (pb : PuntosBasicos) : PuntosBasicos := pb / 100 * 100

/-- Importe resultante de aplicar la fracción `num / den` a un importe, truncado al céntimo. -/
def aplicarFraccion (importe : Centimos) (num den : Nat) : Centimos := importe * num / den

/-- El mínimo de dos porcentajes no supera el primero. -/
theorem minPuntos_le_izquierda (a b : PuntosBasicos) : minPuntos a b ≤ a := by
  unfold minPuntos
  split
  · exact Nat.le_refl a
  · next h => exact Nat.le_of_lt (Nat.lt_of_not_ge h)

/-- El mínimo de dos porcentajes no supera el segundo. -/
theorem minPuntos_le_derecha (a b : PuntosBasicos) : minPuntos a b ≤ b := by
  unfold minPuntos
  split
  · next h => exact h
  · exact Nat.le_refl b

/-- El máximo de dos importes no supera a un tercero que los supera a los dos. -/
theorem maxCentimos_le (a b c : Centimos) (ha : a ≤ c) (hb : b ≤ c) : maxCentimos a b ≤ c := by
  unfold maxCentimos
  split
  · next _ => exact hb
  · exact ha

/-- El mínimo de dos importes es monótono en los dos argumentos. -/
theorem minCentimos_le_minCentimos (a b a' b' : Centimos) (ha : a ≤ a') (hb : b ≤ b') :
    minCentimos a b ≤ minCentimos a' b' := by
  have h1 : minCentimos a b ≤ a := minCentimos_le_izq a b
  have h2 : minCentimos a b ≤ b := minCentimos_le_der a b
  by_cases h : a' ≤ b'
  · rw [show minCentimos a' b' = a' from ite_eq_left (by simpa using h)]
    exact Nat.le_trans h1 ha
  · rw [show minCentimos a' b' = b' from ite_eq_right (by simp [h])]
    exact Nat.le_trans h2 hb

/-- El redondeo por defecto al punto entero no supera al porcentaje de partida. -/
theorem redondeoPorDefecto_noSuperaAlPorcentaje (pb : PuntosBasicos) :
    redondeoPorDefectoAlPuntoEntero pb ≤ pb := by
  unfold redondeoPorDefectoAlPuntoEntero
  exact Nat.div_mul_le_self pb 100

/-! ## El tipo de gravamen (art. 29) -/

/-- [LIS 29.1] Escala del tipo de gravamen por tramos de base imponible: el tipo del primer tramo
y el del resto. -/
structure Escala where
  /-- [LIS 29.1] Límite del primer tramo de la base imponible: 50.000 euros. -/
  limiteDelPrimerTramo : Centimos := euros 50000
  /-- [LIS 29.1.a)] Tipo del primer tramo. -/
  tipoDelPrimerTramo : PuntosBasicos := 1700
  /-- [LIS 29.1.b)] Tipo del resto de la base imponible. -/
  tipoDelResto : PuntosBasicos := 2000
  deriving Repr, DecidableEq

/-- [LIS 29.1, párrafo 3.º] Límite del primer tramo cuando el período impositivo dura menos de un
año: la proporción entre los días del período y 365 aplicada a 50.000 euros. -/
def Escala.limiteDelPrimerTramoDelPeriodo (e : Escala) (diasDelPeriodo : Nat) : Centimos :=
  if diasDelPeriodo < 365 then e.limiteDelPrimerTramo * diasDelPeriodo / 365
  else e.limiteDelPrimerTramo

/-- [LIS 29.1, párrafo 3.º] Parte de la base imponible que tributa al tipo del primer tramo: la que
cabe en el límite del período o, si es inferior, la propia base imponible. -/
def Escala.primerTramoDeLaBase (e : Escala) (diasDelPeriodo : Nat) (base : Centimos) : Centimos :=
  minCentimos (e.limiteDelPrimerTramoDelPeriodo diasDelPeriodo) base

/-- [LIS 29.1] Cuota que resulta de la escala: el tipo del primer tramo sobre la parte de base que
cabe en el límite del período y el tipo del resto sobre el exceso. -/
def Escala.cuota (e : Escala) (diasDelPeriodo : Nat) (base : Centimos) : Centimos :=
  aplicarTipo (e.primerTramoDeLaBase diasDelPeriodo base) e.tipoDelPrimerTramo +
    aplicarTipo (base - e.primerTramoDeLaBase diasDelPeriodo base) e.tipoDelResto

/-- [LIS 29] Tipo de gravamen aplicable: una escala de dos tramos o un tipo único. -/
inductive TipoAplicable where
  /-- [LIS 29.1] Escala de la microempresa. -/
  | escala (e : Escala)
  /-- [LIS 29 a 29.7] Tipo único. -/
  | unico (tipo : PuntosBasicos)
  deriving Repr, DecidableEq

/-- [LIS 30.1] Cuota que resulta de aplicar el tipo a una base imponible. -/
def TipoAplicable.cuotaSobre (t : TipoAplicable) (diasDelPeriodo : Nat) (base : Centimos) : Centimos :=
  match t with
  | .escala e => e.cuota diasDelPeriodo base
  | .unico pb => aplicarTipo base pb

/-- [LIS 29] Tipo máximo del aplicable: el del último tramo en la escala y el único en el tipo
único. Sirve para comprobar los topes que la Ley impone a las clases de entidades. -/
def TipoAplicable.tipoMaximo : TipoAplicable → PuntosBasicos
  | .escala e => maxCentimos e.tipoDelPrimerTramo e.tipoDelResto
  | .unico pb => pb

/-- [LIS 29.1, párrafo 1.º] Tipo general de gravamen: 25 por ciento. -/
def tipoGeneral : PuntosBasicos := 2500

/-- [LIS 29.1, párrafo 5.º] Tipo de las entidades de nueva creación que realizan actividades
económicas: 15 por ciento. -/
def tipoDeNuevaCreacion : PuntosBasicos := 1500

/-- [LIS 29.1, párrafo 4.º y art. 101.1] Tipo de la entidad de reducida dimensión: 20 por ciento. -/
def tipoDeReducidaDimension : PuntosBasicos := 2000

/-- [LIS 29.1, párrafo 1.º] Umbral de la cifra de negocios de la microempresa: inferior a 1 millón
de euros. -/
def umbralDeMicroempresa : Centimos := euros 1000000

/-- [LIS 29.1, párrafo 4.º y art. 101.1] Umbral de la cifra de negocios de la entidad de reducida
dimensión: inferior a 10 millones de euros. -/
def umbralDeReducidaDimension : Centimos := euros 10000000

/-- [LIS DT44.1.a] Escala de la microempresa para los períodos impositivos que se inicien dentro
del año 2025: 21 por ciento hasta 50.000 euros y 22 por ciento el resto. -/
def escalaDe2025 : Escala := { tipoDelPrimerTramo := 2100, tipoDelResto := 2200 }

/-- [LIS DT44.2.a] Escala de la microempresa para los períodos impositivos que se inicien dentro
del año 2026: 19 por ciento hasta 50.000 euros y 21 por ciento el resto. -/
def escalaDe2026 : Escala := { tipoDelPrimerTramo := 1900, tipoDelResto := 2100 }

/-- [LIS 29.1.a) y b)] Escala de la microempresa a partir de los períodos que se inicien en 2027:
17 por ciento hasta 50.000 euros y 20 por ciento el resto. -/
def escalaDelArt29 : Escala := { tipoDelPrimerTramo := 1700, tipoDelResto := 2000 }

/-- [LIS 29.1 y DT44.1.a), 2.a)] Escala de la microempresa según el año de inicio del período
impositivo. El modelo cubre los períodos iniciados a partir de 2025, que es el ámbito del texto
consolidado en esta materia. -/
def escalaDeMicroempresas (anioDeInicio : Nat) : Escala :=
  if anioDeInicio ≤ 2025 then escalaDe2025
  else if anioDeInicio = 2026 then escalaDe2026
  else escalaDelArt29

/-- [LIS DT44.1.a) y 2.a)] ¿Tiene el año de inicio del período una escala de microempresas propia de
la DT 44.ª? La tienen 2025 y 2026, los dos ejercicios para los que los apartados 1.a) y 2.a)
sustituyen la escala del art. 29.1; desde 2027 no hay escala transitoria y rige la del art. 29.1. -/
def hayEscalaTransitoriaDeMicroempresas (anioDeInicio : Nat) : Bool :=
  anioDeInicio ≤ 2026

/-- [LIS DT44.1.b), 2.b), 3 y 4] Tipo de la entidad de reducida dimensión según el año de inicio
del período impositivo: 24 por ciento en 2025, 23 en 2026, 22 en 2027, 21 en 2028 y el del
art. 29.1 desde 2029. -/
def tipoDeReducidaDimensionEn (anioDeInicio : Nat) : PuntosBasicos :=
  if anioDeInicio ≤ 2025 then 2400
  else if anioDeInicio = 2026 then 2300
  else if anioDeInicio = 2027 then 2200
  else if anioDeInicio = 2028 then 2100
  else 2000

/-- [LIS 29.2] Minoración de tres puntos porcentuales, con el límite de que el tipo resultante no
supere el 20 por ciento. -/
def tipoMinoradoEnTresPuntos (pb : PuntosBasicos) : PuntosBasicos := minPuntos (pb - 300) 2000

/-- [LIS 29.2] Escala de la cooperativa fiscalmente protegida: los dos tramos minorados en tres
puntos porcentuales, sin superar el 20 por ciento. -/
def Escala.minoradaEnTresPuntos (e : Escala) : Escala :=
  { limiteDelPrimerTramo := e.limiteDelPrimerTramo,
    tipoDelPrimerTramo := tipoMinoradoEnTresPuntos e.tipoDelPrimerTramo,
    tipoDelResto := tipoMinoradoEnTresPuntos e.tipoDelResto }

/-- [LIS 29.2] Tipo de la cooperativa fiscalmente protegida, aplicado a la escala o al tipo único. -/
def TipoAplicable.minoradoEnTresPuntos (t : TipoAplicable) : TipoAplicable :=
  match t with
  | .escala e => .escala e.minoradaEnTresPuntos
  | .unico pb => .unico (tipoMinoradoEnTresPuntos pb)

/-- [LIS 29.3] Tipo de las entidades a las que se aplica el régimen de la Ley 49/2002: 10 por
ciento. -/
def tipoDeLasEntidadesSinFinesLucrativos : PuntosBasicos := 1000

/-- [LIS 29.4] Tipo de las instituciones de inversión colectiva y del fondo de regulación del
mercado hipotecario: 1 por ciento. -/
def tipoDeLasInstitucionesDeInversionColectiva : PuntosBasicos := 100

/-- [LIS 29.5] Tipo de los fondos de pensiones: cero por ciento. -/
def tipoDeLosFondosDePensiones : PuntosBasicos := 0

/-- [LIS 29.6] Tipo de las entidades de crédito y de las que se dedican a la exploración,
investigación y explotación de hidrocarburos: 30 por ciento. -/
def tipoDeLasEntidadesDeCreditoYDeHidrocarburos : PuntosBasicos := 3000

/-- [LIS 29.6, párrafo 3.º] Tipo de las entidades que desarrollan exclusivamente el almacenamiento
de hidrocarburos propiedad de terceros: 25 por ciento. -/
def tipoDelAlmacenamientoDeHidrocarburosDeTerceros : PuntosBasicos := 2500

/-- [LIS 29.2, párrafo 2.º] Tipo de los resultados extracooperativos de las cooperativas de crédito
y cajas rurales: 30 por ciento. -/
def tipoDeLosResultadosExtracooperativos : PuntosBasicos := 3000

/-- [LIS 29] Clase de entidad a los efectos del tipo de gravamen. -/
inductive Clase where
  /-- [LIS 29.1] Contribuyente ordinario: sociedad o entidad distinta de las enumeradas. -/
  | sociedadOrdinaria
  /-- [LIS 29.2] Sociedad cooperativa fiscalmente protegida. -/
  | cooperativaFiscalmenteProtegida
  /-- [LIS 29.2] Cooperativa de crédito. -/
  | cooperativaDeCredito
  /-- [LIS 29.2] Caja rural. -/
  | cajaRural
  /-- [LIS 29.3] Entidad a la que se aplica el régimen fiscal de la Ley 49/2002. -/
  | entidadSinFinesLucrativosLey49
  /-- [LIS 29.4.a)] Sociedad de inversión de capital variable. -/
  | sociedadDeInversionDeCapitalVariable
  /-- [LIS 29.4.b)] Fondo de inversión de carácter financiero. -/
  | fondoDeInversionFinanciero
  /-- [LIS 29.4.c)] Sociedad o fondo de inversión inmobiliaria. -/
  | institucionDeInversionInmobiliaria
  /-- [LIS 29.4.d)] Sociedad o fondo de inversión inmobiliaria que promueve viviendas para
  arrendarlas. -/
  | institucionDeInversionInmobiliariaConPromocion
  /-- [LIS 29.4.e)] Fondo de regulación del mercado hipotecario. -/
  | fondoDeRegulacionDelMercadoHipotecario
  /-- [LIS 29.5] Fondo de pensiones. -/
  | fondoDePensiones
  /-- [LIS 29.6] Entidad de crédito. -/
  | entidadDeCredito
  /-- [LIS 29.6] Entidad que se dedica a la exploración, investigación y explotación de yacimientos
  y almacenamientos subterráneos de hidrocarburos. -/
  | entidadDeExploracionDeHidrocarburos
  /-- [LIS 29.6, párrafo 3.º] Entidad que desarrolla exclusivamente el almacenamiento de
  hidrocarburos propiedad de terceros. -/
  | entidadDeAlmacenamientoDeHidrocarburosDeTerceros
  /-- [LIS 29.7] Entidad de la Zona Especial Canaria. -/
  | entidadDeLaZonaEspecialCanaria
  /-- [LIS 30bis.1] Sociedad anónima cotizada de inversión en el mercado inmobiliario (Ley
  11/2009). -/
  | sociedadAnonimaCotizadaDeInversionInmobiliaria
  /-- [LIS DA14.1.a)] Entidad de capital-riesgo (Ley 22/2014). -/
  | entidadDeCapitalRiesgo
  deriving Repr, DecidableEq

/-- [LIS 29.4.a)] Datos del número mínimo de accionistas de la sociedad de inversión de capital
variable: los que exige el art. 9.4 de la Ley 35/2003, computados por los titulares de acciones de
2.500 euros —12.500 por compartimento— durante, al menos, las tres cuartas partes del período. -/
structure RequisitosDeAccionistas where
  /-- [LIS 29.4.a)] Número mínimo de accionistas exigido por el art. 9.4 de la Ley 35/2003. -/
  numeroMinimoExigido : Nat := 100
  /-- [LIS 29.4.a).1.º] Accionistas computables, con acciones de al menos 2.500 euros —12.500 por
  compartimento— según el valor liquidativo de la fecha de adquisición. -/
  numeroDeAccionistasComputables : Nat := 0
  /-- [LIS 29.4.a).2.º] Días del período en que concurre el número mínimo. -/
  diasEnQueConcurreElNumeroMinimo : Nat := 0
  /-- Duración del período impositivo en días. -/
  diasDelPeriodoImpositivo : Nat := 365
  /-- [LIS 29.4.a), párrafo 4.º] Sociedad de inversión libre. -/
  esSociedadDeInversionLibre : Bool := false
  /-- [LIS 29.4.a), párrafo 4.º] Sociedad cuyos accionistas son exclusivamente otras instituciones
  de inversión colectiva. -/
  accionistasSonExclusivamenteInstitucionesDeInversionColectiva : Bool := false
  /-- [LIS 29.4.a), párrafo 4.º] Sociedad de inversión de capital variable índice cotizada. -/
  esSociedadDeInversionDeCapitalVariableIndiceCotizada : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 29.4.a)] ¿Se cumple el requisito de número mínimo de accionistas? Las tres clases del
párrafo 4.º quedan fuera de las reglas de cómputo; en las demás, el número mínimo ha de concurrir
durante, al menos, las tres cuartas partes del período impositivo. -/
def RequisitosDeAccionistas.cumple (r : RequisitosDeAccionistas) : Bool :=
  r.esSociedadDeInversionLibre || r.accionistasSonExclusivamenteInstitucionesDeInversionColectiva ||
    r.esSociedadDeInversionDeCapitalVariableIndiceCotizada ||
      (r.numeroMinimoExigido ≤ r.numeroDeAccionistasComputables &&
        3 * r.diasDelPeriodoImpositivo ≤ 4 * r.diasEnQueConcurreElNumeroMinimo)

/-- [LIS 29.4.c) y d)] Datos de la institución de inversión inmobiliaria: el plazo mínimo de
tenencia de los inmuebles, la autorización de la Comisión Nacional del Mercado de Valores, el
porcentaje del activo afecto a la promoción y el plazo de arrendamiento de las viviendas
promovidas. -/
structure InstitucionInmobiliaria where
  /-- [LIS 29.4.c)] Años transcurridos desde la adquisición del inmueble. -/
  aniosDesdeLaAdquisicion : Nat := 4
  /-- [LIS 29.4.c)] Autorización expresa de la Comisión Nacional del Mercado de Valores para
  enajenar antes del plazo mínimo. -/
  autorizacionExpresaDeLaComisionNacionalDelMercadoDeValores : Bool := false
  /-- [LIS 29.4.d).1.ª] Porcentaje del total del activo invertido en bienes afectos a la promoción
  inmobiliaria. -/
  porcentajeDelActivoEnPromocion : PuntosBasicos := 1500
  /-- [LIS 29.4.d).3.ª] Años transcurridos desde la terminación de la construcción de las viviendas
  promovidas. -/
  aniosDesdeLaTerminacionDeLaConstruccion : Nat := 8
  deriving Repr, DecidableEq

/-- [LIS 29.4.c)] ¿Se ha respetado el plazo mínimo de tres años desde la adquisición? -/
def InstitucionInmobiliaria.cumpleElPlazoDeTresAnios (i : InstitucionInmobiliaria) : Bool :=
  3 ≤ i.aniosDesdeLaAdquisicion ||
    i.autorizacionExpresaDeLaComisionNacionalDelMercadoDeValores

/-- [LIS 29.4.d).1.ª] ¿Las inversiones en promoción no superan el 20 por ciento del activo? -/
def InstitucionInmobiliaria.cumpleElLimiteDelVeintePorCiento (i : InstitucionInmobiliaria) : Bool :=
  i.porcentajeDelActivoEnPromocion ≤ 2000

/-- [LIS 29.4.d).3.ª] ¿Los inmuebles promovidos llevan arrendados u ofrecidos en arrendamiento al
menos siete años desde la terminación de la construcción? -/
def InstitucionInmobiliaria.cumpleElPlazoDeSieteAnios (i : InstitucionInmobiliaria) : Bool :=
  7 ≤ i.aniosDesdeLaTerminacionDeLaConstruccion

/-- [LIS 29.4.c) y d)] Ingreso complementario por enajenación de un inmueble antes del plazo
mínimo: la diferencia entre el tipo general vigente en cada período y el 1 por ciento, aplicada a
las rentas del inmueble en cada período en que se aplicó el tipo reducido. -/
def ingresoComplementarioPorEnajenacionAnticipada
    (rentasPorPeriodo : List (PuntosBasicos × Centimos)) : Centimos :=
  sumaCentimos (rentasPorPeriodo.map (fun par => aplicarTipo par.2 (par.1 - 100)))

/-- [LIS 29] Datos del contribuyente que determinan el tipo de gravamen. -/
structure Contribuyente where
  /-- [LIS 29] Clase de entidad. -/
  clase : Clase := .sociedadOrdinaria
  /-- Año de inicio del período impositivo. -/
  anioDeInicioDelPeriodo : Nat := 2026
  /-- Duración del período impositivo en días. -/
  diasDelPeriodo : Nat := 365
  /-- [LIS 29.1, párrafo 1.º] Importe neto de la cifra de negocios del período impositivo
  inmediato anterior, referido al grupo según el art. 101.3. -/
  incnDelPeriodoAnterior : Centimos := 0
  /-- [LIS 30bis.1] Importe neto de la cifra de negocios de los 12 meses anteriores al inicio del
  período impositivo. -/
  incnDeLosDoceMesesAnteriores : Centimos := 0
  /-- [LIS 29.1, último párrafo y art. 101.1] Entidad patrimonial en los términos del art. 5.2. -/
  esEntidadPatrimonial : Bool := false
  /-- [LIS 101.4] La entidad mantiene los incentivos en los tres períodos siguientes a aquel en que
  alcanzó la cifra de negocios de 10 millones de euros. -/
  cumpleLaContinuidadDelArt101_4 : Bool := false
  /-- [LIS 29.1, párrafo 5.º] Entidad de nueva creación. -/
  esDeNuevaCreacion : Bool := false
  /-- [LIS 29.1, párrafo 5.º] Realiza actividades económicas. -/
  realizaActividadesEconomicas : Bool := true
  /-- [LIS 29.1, párrafo 6.º, letra a)] La actividad se había realizado antes por personas o
  entidades vinculadas y se transmitió a la entidad de nueva creación. -/
  laActividadSeHabiaRealizadoAntesPorEntidadesVinculadas : Bool := false
  /-- [LIS 29.1, párrafo 6.º, letra b)] La actividad la ejerció durante el año anterior a la
  constitución una persona física con participación superior al 50 por ciento. -/
  laActividadSeHabiaEjercidoAntesPorPersonaFisicaConParticipacionMayoritaria : Bool := false
  /-- [LIS 29.1, párrafo 7.º] Forma parte de un grupo en los términos del art. 42 del Código de
  Comercio. -/
  formaParteDeUnGrupo : Bool := false
  /-- [LIS 29.1, párrafo 5.º] Períodos impositivos anteriores, contados desde la constitución, en
  que la base imponible resultó positiva. -/
  periodosAnterioresConBaseImponiblePositiva : Nat := 5
  /-- [LIS 29.1, párrafo 5.º] La base imponible de este período es positiva. -/
  baseImponibleDelPeriodoEsPositiva : Bool := true
  /-- [LIS 29.2] Los resultados son extracooperativos. -/
  esResultadoExtracooperativo : Bool := false
  /-- [LIS 30bis.1] Tributa en el régimen de consolidación fiscal del capítulo VI del título VII. -/
  tributaEnElRegimenDeConsolidacionFiscal : Bool := false
  /-- [LIS 29.4.a)] Requisitos de número mínimo de accionistas de la sociedad de inversión de
  capital variable. -/
  accionistas : RequisitosDeAccionistas := {}
  /-- [LIS 29.4.c) y d)] Datos de la institución de inversión inmobiliaria. -/
  inmobiliaria : InstitucionInmobiliaria := {}
  /-- [LIS 29.7] Tipo de gravamen especial de la Zona Especial Canaria, que fija el art. 43 de la
  Ley 19/1994. El cero por defecto es el marcador de «no aportado» y no un tipo de este texto. -/
  tipoDeLaZonaEspecialCanaria : PuntosBasicos := 0
  deriving Repr, DecidableEq

/-- [LIS 29.1, párrafo 1.º] ¿Es microempresa? Cifra de negocios del período inmediato anterior
inferior a 1 millón de euros y no ser entidad patrimonial. -/
def Contribuyente.esMicroempresa (c : Contribuyente) : Bool :=
  c.incnDelPeriodoAnterior < umbralDeMicroempresa && !c.esEntidadPatrimonial

/-- [LIS 29.1, párrafo 4.º y art. 101.1] ¿Es entidad de reducida dimensión? Cifra de negocios
inferior a 10 millones de euros —o continuidad del art. 101.4— y no ser entidad patrimonial. -/
def Contribuyente.esDeReducidaDimension (c : Contribuyente) : Bool :=
  (c.incnDelPeriodoAnterior < umbralDeReducidaDimension || c.cumpleLaContinuidadDelArt101_4) &&
    !c.esEntidadPatrimonial

/-- [LIS 29.1, párrafos 5.º a 7.º] ¿Tributa al 15 por ciento como entidad de nueva creación? Se
exige ser de nueva creación, realizar actividades económicas —no entendida iniciada en los dos
supuestos de las letras a) y b)—, no formar parte de un grupo, que la base imponible del período sea
positiva, que sea el primero o el segundo período con base positiva y no ser entidad patrimonial. -/
def Contribuyente.esDeNuevaCreacionAlQuince (c : Contribuyente) : Bool :=
  c.esDeNuevaCreacion && c.realizaActividadesEconomicas &&
    !c.laActividadSeHabiaRealizadoAntesPorEntidadesVinculadas &&
      !c.laActividadSeHabiaEjercidoAntesPorPersonaFisicaConParticipacionMayoritaria &&
        !c.formaParteDeUnGrupo && !c.esEntidadPatrimonial && c.baseImponibleDelPeriodoEsPositiva &&
          c.periodosAnterioresConBaseImponiblePositiva ≤ 1

/-- [LIS 29.1 y DT44.1.a), 2.a)] Tipo del contribuyente ordinario: el 15 por ciento de la entidad de
nueva creación, la escala de la microempresa, el tipo de la entidad de reducida dimensión o el tipo
general. En 2025 y 2026 la microempresa aplica siempre la escala transitoria de la DT 44.ª; desde
2027 la escala del art. 29.1 solo prevalece sobre el tipo de la entidad de reducida dimensión en la
lectura que fija `Criterios`. -/
def tipoDelContribuyenteOrdinario (cr : Criterios) (c : Contribuyente) : TipoAplicable :=
  if c.esDeNuevaCreacionAlQuince then .unico tipoDeNuevaCreacion
  else if c.esMicroempresa &&
      (hayEscalaTransitoriaDeMicroempresas c.anioDeInicioDelPeriodo ||
        cr.laEscalaDeMicroempresasPrevaleceSobreElTipoDeReducidaDimension ||
          !c.esDeReducidaDimension) then
    .escala (escalaDeMicroempresas c.anioDeInicioDelPeriodo)
  else if c.esDeReducidaDimension then .unico (tipoDeReducidaDimensionEn c.anioDeInicioDelPeriodo)
  else .unico tipoGeneral

/-- [LIS 29.4] Tipo del 1 por ciento de la institución de inversión colectiva: exige el número
mínimo de accionistas o partícipes y, en las sociedades y fondos inmobiliarios, los plazos y
límites de las letras c) y d); en otro caso la entidad vuelve al régimen del apartado 1. -/
def tipoDeLaInstitucionDeInversionColectiva (cr : Criterios) (c : Contribuyente) : TipoAplicable :=
  match c.clase with
  | .sociedadDeInversionDeCapitalVariable | .fondoDeInversionFinanciero |
    .fondoDeRegulacionDelMercadoHipotecario =>
    if c.accionistas.cumple then .unico tipoDeLasInstitucionesDeInversionColectiva
    else tipoDelContribuyenteOrdinario cr c
  | .institucionDeInversionInmobiliaria =>
    if c.accionistas.cumple && c.inmobiliaria.cumpleElPlazoDeTresAnios then
      .unico tipoDeLasInstitucionesDeInversionColectiva
    else tipoDelContribuyenteOrdinario cr c
  | .institucionDeInversionInmobiliariaConPromocion =>
    if c.accionistas.cumple && c.inmobiliaria.cumpleElPlazoDeTresAnios &&
        c.inmobiliaria.cumpleElLimiteDelVeintePorCiento && c.inmobiliaria.cumpleElPlazoDeSieteAnios
    then .unico tipoDeLasInstitucionesDeInversionColectiva
    else tipoDelContribuyenteOrdinario cr c
  | _ => tipoDelContribuyenteOrdinario cr c

/-- [LIS 29] Tipo de gravamen que corresponde a una clase de entidad, según su cifra de negocios y
el año de inicio del período impositivo. -/
def tipoDeGravamenDe (cr : Criterios) (clase : Clase) (c : Contribuyente) : TipoAplicable :=
  match clase with
  | .sociedadOrdinaria => tipoDelContribuyenteOrdinario cr c
  | .cooperativaFiscalmenteProtegida =>
    if c.esResultadoExtracooperativo then tipoDelContribuyenteOrdinario cr c
    else (tipoDelContribuyenteOrdinario cr c).minoradoEnTresPuntos
  | .cooperativaDeCredito | .cajaRural =>
    if c.esResultadoExtracooperativo then .unico tipoDeLosResultadosExtracooperativos
    else tipoDelContribuyenteOrdinario cr c
  | .entidadSinFinesLucrativosLey49 => .unico tipoDeLasEntidadesSinFinesLucrativos
  | .sociedadDeInversionDeCapitalVariable | .fondoDeInversionFinanciero |
    .institucionDeInversionInmobiliaria | .institucionDeInversionInmobiliariaConPromocion |
    .fondoDeRegulacionDelMercadoHipotecario => tipoDeLaInstitucionDeInversionColectiva cr c
  | .fondoDePensiones => .unico tipoDeLosFondosDePensiones
  | .entidadDeCredito | .entidadDeExploracionDeHidrocarburos =>
    .unico tipoDeLasEntidadesDeCreditoYDeHidrocarburos
  | .entidadDeAlmacenamientoDeHidrocarburosDeTerceros =>
    .unico tipoDelAlmacenamientoDeHidrocarburosDeTerceros
  | .entidadDeLaZonaEspecialCanaria => .unico c.tipoDeLaZonaEspecialCanaria
  | .sociedadAnonimaCotizadaDeInversionInmobiliaria | .entidadDeCapitalRiesgo =>
    tipoDelContribuyenteOrdinario cr c

/-- [LIS 29] Tipo de gravamen del contribuyente según su clase. -/
def tipoDeGravamen (cr : Criterios) (c : Contribuyente) : TipoAplicable :=
  tipoDeGravamenDe cr c.clase c

example : tipoGeneral = 2500 := by decide
example : tipoDeNuevaCreacion = 1500 := by decide
example : (escalaDeMicroempresas 2025).tipoDelPrimerTramo = 2100 := by decide
example : (escalaDeMicroempresas 2026).tipoDelResto = 2100 := by decide
example : (escalaDeMicroempresas 2027).tipoDelPrimerTramo = 1700 := by decide
example : tipoDeReducidaDimensionEn 2025 = 2400 := by decide
example : tipoDeReducidaDimensionEn 2028 = 2100 := by decide
example : tipoDeReducidaDimensionEn 2029 = 2000 := by decide
example : aplicarTipo (euros 100000) tipoGeneral = euros 25000 := by decide
example : (escalaDelArt29).cuota 365 (euros 100000) = euros 18500 := by decide
example : (escalaDe2025).cuota 365 (euros 100000) = euros 21500 := by decide
example : (escalaDe2026).cuota 365 (euros 100000) = euros 20000 := by decide
example : (escalaDelArt29).cuota 365 (euros 40000) = euros 6800 := by decide
example : (escalaDelArt29).cuota 182 (euros 100000) = eurosC 19252 5 := by decide
example : tipoMinoradoEnTresPuntos 2500 = 2000 := by decide
example : tipoMinoradoEnTresPuntos 1700 = 1400 := by decide
example : (TipoAplicable.unico 2500).minoradoEnTresPuntos = .unico 2000 := rfl

def cooperativaAlVeinte : Contribuyente :=
  { clase := .cooperativaFiscalmenteProtegida, incnDelPeriodoAnterior := euros 5000000 }
def cooperativaDeNuevaCreacion : Contribuyente :=
  { clase := .cooperativaFiscalmenteProtegida, esDeNuevaCreacion := true,
    periodosAnterioresConBaseImponiblePositiva := 0, incnDelPeriodoAnterior := euros 5000000 }
def microempresaDe2026 : Contribuyente :=
  { clase := .sociedadOrdinaria, incnDelPeriodoAnterior := euros 500000 }
def reducidaDimensionDe2027 : Contribuyente :=
  { clase := .sociedadOrdinaria, incnDelPeriodoAnterior := euros 2000000,
    anioDeInicioDelPeriodo := 2027 }
def reducidaDimensionDe2029 : Contribuyente :=
  { clase := .sociedadOrdinaria, incnDelPeriodoAnterior := euros 2000000,
    anioDeInicioDelPeriodo := 2029 }
def granEmpresa : Contribuyente :=
  { clase := .sociedadOrdinaria, incnDelPeriodoAnterior := euros 20000000 }
def nuevaCreacionDePrimerPeriodo : Contribuyente :=
  { clase := .sociedadOrdinaria, esDeNuevaCreacion := true,
    periodosAnterioresConBaseImponiblePositiva := 0, incnDelPeriodoAnterior := euros 200000 }
def nuevaCreacionDeTercerPeriodo : Contribuyente :=
  { clase := .sociedadOrdinaria, esDeNuevaCreacion := true,
    periodosAnterioresConBaseImponiblePositiva := 2 }
def sicavConAccionistas : Contribuyente :=
  { clase := .sociedadDeInversionDeCapitalVariable, incnDelPeriodoAnterior := euros 50000000,
    accionistas := { numeroDeAccionistasComputables := 500, diasEnQueConcurreElNumeroMinimo := 300 } }
def sicavSinAccionistasSuficientes : Contribuyente :=
  { clase := .sociedadDeInversionDeCapitalVariable, incnDelPeriodoAnterior := euros 50000000,
    accionistas := { numeroDeAccionistasComputables := 500, diasEnQueConcurreElNumeroMinimo := 100 } }
def inmobiliariaQueEnajenaAntes : Contribuyente :=
  { clase := .institucionDeInversionInmobiliaria, incnDelPeriodoAnterior := euros 50000000,
    accionistas := { numeroDeAccionistasComputables := 500, diasEnQueConcurreElNumeroMinimo := 300 },
    inmobiliaria := { aniosDesdeLaAdquisicion := 2 } }
def inmobiliariaAutorizada : Contribuyente :=
  { clase := .institucionDeInversionInmobiliaria, incnDelPeriodoAnterior := euros 50000000,
    accionistas := { numeroDeAccionistasComputables := 500, diasEnQueConcurreElNumeroMinimo := 300 },
    inmobiliaria := { aniosDesdeLaAdquisicion := 2, autorizacionExpresaDeLaComisionNacionalDelMercadoDeValores := true } }
def inmobiliariaConPromocionExcesiva : Contribuyente :=
  { clase := .institucionDeInversionInmobiliariaConPromocion, incnDelPeriodoAnterior := euros 50000000,
    accionistas := { numeroDeAccionistasComputables := 500, diasEnQueConcurreElNumeroMinimo := 300 },
    inmobiliaria := { porcentajeDelActivoEnPromocion := 2500 } }

example : tipoDeGravamen {} cooperativaAlVeinte = .unico 2000 := rfl
example : tipoDeGravamen {} cooperativaDeNuevaCreacion = .unico 1200 := rfl
example : tipoDeGravamen {} microempresaDe2026 = .escala escalaDe2026 := rfl
example : tipoDeGravamen {} reducidaDimensionDe2027 = .unico 2200 := rfl
example : tipoDeGravamen {} reducidaDimensionDe2029 = .unico 2000 := rfl
example : tipoDeGravamen {} granEmpresa = .unico 2500 := rfl
example : (tipoDeGravamen {} nuevaCreacionDePrimerPeriodo).tipoMaximo = 1500 := by decide
example : tipoDeGravamen {} nuevaCreacionDeTercerPeriodo = tipoDeGravamen {} {} := rfl
example : (tipoDeGravamen {} { clase := .entidadSinFinesLucrativosLey49 }).tipoMaximo = 1000 := by decide
example : (tipoDeGravamen {} { clase := .fondoDePensiones }).tipoMaximo = 0 := by decide
example : (tipoDeGravamen {} { clase := .entidadDeCredito }).tipoMaximo = 3000 := by decide
example : (tipoDeGravamen {} { clase := .entidadDeAlmacenamientoDeHidrocarburosDeTerceros }).tipoMaximo = 2500 := by decide
example : (tipoDeGravamen {} { clase := .cooperativaDeCredito, esResultadoExtracooperativo := true }).tipoMaximo = 3000 := by decide
example : (tipoDeGravamen {} { clase := .cooperativaDeCredito, incnDelPeriodoAnterior := euros 20000000 }).tipoMaximo = 2500 := by decide
example : (tipoDeGravamen {} sicavConAccionistas).tipoMaximo = 100 := by decide
example : (tipoDeGravamen {} sicavSinAccionistasSuficientes).tipoMaximo = 2500 := by decide
example : RequisitosDeAccionistas.cumple { numeroDeAccionistasComputables := 500, diasEnQueConcurreElNumeroMinimo := 274 } = true := by decide
example : RequisitosDeAccionistas.cumple { numeroDeAccionistasComputables := 500, diasEnQueConcurreElNumeroMinimo := 273 } = false := by decide
example : RequisitosDeAccionistas.cumple { esSociedadDeInversionLibre := true } = true := by decide
example : (tipoDeGravamen {} inmobiliariaQueEnajenaAntes).tipoMaximo = 2500 := by decide
example : (tipoDeGravamen {} inmobiliariaAutorizada).tipoMaximo = 100 := by decide
example : (tipoDeGravamen {} inmobiliariaConPromocionExcesiva).tipoMaximo = 2500 := by decide
example : ingresoComplementarioPorEnajenacionAnticipada [(2500, euros 1000), (2000, euros 2000)] = euros 620 := by decide
example : (tipoDeGravamen {} { clase := .entidadDeLaZonaEspecialCanaria, tipoDeLaZonaEspecialCanaria := 400 }).tipoMaximo = 400 := by decide
example : escalaDeMicroempresas 2024 = escalaDe2025 := by decide
example : hayEscalaTransitoriaDeMicroempresas 2025 = true := by decide
example : hayEscalaTransitoriaDeMicroempresas 2026 = true := by decide
example : hayEscalaTransitoriaDeMicroempresas 2027 = false := by decide
example : tipoDelContribuyenteOrdinario
    { laEscalaDeMicroempresasPrevaleceSobreElTipoDeReducidaDimension := false }
    { incnDelPeriodoAnterior := euros 500000, anioDeInicioDelPeriodo := 2025 } =
    .escala escalaDe2025 := by decide
example : tipoDelContribuyenteOrdinario
    { laEscalaDeMicroempresasPrevaleceSobreElTipoDeReducidaDimension := false }
    { incnDelPeriodoAnterior := euros 500000, anioDeInicioDelPeriodo := 2026 } =
    .escala escalaDe2026 := by decide
example : tipoDelContribuyenteOrdinario
    { laEscalaDeMicroempresasPrevaleceSobreElTipoDeReducidaDimension := false }
    { incnDelPeriodoAnterior := euros 500000, anioDeInicioDelPeriodo := 2027 } =
    .unico 2200 := by decide
example : Contribuyente.esMicroempresa { incnDelPeriodoAnterior := euros 1500000, esEntidadPatrimonial := false } = false := by decide
example : Contribuyente.esDeReducidaDimension { incnDelPeriodoAnterior := euros 9500000 } = true := by decide
example : Contribuyente.esDeReducidaDimension { incnDelPeriodoAnterior := euros 12000000, cumpleLaContinuidadDelArt101_4 := true } = true := by decide
example : Contribuyente.esDeReducidaDimension { incnDelPeriodoAnterior := euros 12000000, cumpleLaContinuidadDelArt101_4 := false } = false := by decide

/-- [LIS 29.1, último párrafo] La entidad patrimonial no aplica ni el 20, ni el 17, ni el 15 por
ciento: no es microempresa ni entidad de nueva creación al quince. -/
theorem laEntidadPatrimonial_noAplicaLaEscala (c : Contribuyente)
    (h : c.esEntidadPatrimonial = true) : c.esMicroempresa = false := by
  simp [Contribuyente.esMicroempresa, h]

/-- [LIS 29.1, párrafo 7.º] La entidad patrimonial que forma parte de un grupo no aplica el 15 por
ciento de las entidades de nueva creación, aunque se haya constituido y realice actividades. -/
theorem laEntidadPatrimonialDeUnGrupo_noAplicaElQuince (c : Contribuyente)
    (h : c.esEntidadPatrimonial = true) (hg : c.formaParteDeUnGrupo = true) :
    c.esDeNuevaCreacionAlQuince = false := by
  simp [Contribuyente.esDeNuevaCreacionAlQuince, h, hg]

/-- [LIS 29.1, párrafo 1.º] Una cifra de negocios de exactamente 1 millón de euros ya no es
microempresa: el precepto exige que sea «inferior». -/
theorem conCifraDeNegociosDeUnMillon_noEsMicroempresa :
    Contribuyente.esMicroempresa {incnDelPeriodoAnterior := euros 1000000} = false := by decide

/-- [LIS 29.1, párrafo 1.º] Una cifra de negocios de 999.999 euros sí es microempresa. -/
theorem conCifraDeNegociosMenorQueUnMillon_esMicroempresa :
    Contribuyente.esMicroempresa {incnDelPeriodoAnterior := euros 999999} = true := by decide

/-- [LIS 29.1, párrafo 4.º y art. 101.1] Una cifra de negocios de exactamente 10 millones de euros
no da el tipo reducido si no concurre la continuidad del art. 101.4. -/
theorem conCifraDeNegociosDeDiezMillones_noEsDeReducidaDimension :
    Contribuyente.esDeReducidaDimension {incnDelPeriodoAnterior := euros 10000000} = false := by
  decide

/-- [LIS 29.1, párrafo 5.º] La entidad de nueva creación tributa al 15 por ciento en el primer
período con base imponible positiva y en el siguiente. -/
theorem laEntidadDeNuevaCreacion_tributaAlQuince (cr : Criterios) (c : Contribuyente)
    (h : c.esDeNuevaCreacionAlQuince = true) :
    tipoDelContribuyenteOrdinario cr c = .unico tipoDeNuevaCreacion := by
  unfold tipoDelContribuyenteOrdinario
  exact ite_eq_left (by simp [h])

/-- [LIS 29.1, párrafo 5.º] Pasados los dos períodos, la entidad de nueva creación deja de tributar
al 15 por ciento: el tipo del precepto alcanza solo al primer período con base positiva y al
siguiente. -/
theorem pasadoElSegundoPeriodo_yaNoSeAplicaElQuince :
    Contribuyente.esDeNuevaCreacionAlQuince
      {esDeNuevaCreacion := true, periodosAnterioresConBaseImponiblePositiva := 2} = false := by
  decide

/-- [LIS 29.1, párrafos 1.º y 4.º] Sin ser de nueva creación, ni microempresa, ni entidad de
reducida dimensión, el contribuyente tributa al tipo general del 25 por ciento. -/
theorem sinLosRegimenesReducidos_tributaAlTipoGeneral (cr : Criterios) (c : Contribuyente)
    (h : c.esDeNuevaCreacionAlQuince = false) (hm : c.esMicroempresa = false)
    (hr : c.esDeReducidaDimension = false) :
    tipoDelContribuyenteOrdinario cr c = .unico tipoGeneral := by
  unfold tipoDelContribuyenteOrdinario
  rw [ite_eq_right (by simp [h]), ite_eq_right (by simp [hm]), ite_eq_right (by simp [hr])]

/-- [LIS 29.1, párrafos 1.º y 4.º] Con la lectura adoptada, la microempresa aplica la escala de su
año de inicio aunque su cifra de negocios la haga también entidad de reducida dimensión: la escala
es la regla específica del párrafo 1.º -/
theorem laMicroempresa_aplicaLaEscalaDeSuAnio (c : Contribuyente)
    (h : c.esDeNuevaCreacionAlQuince = false) (hm : c.esMicroempresa = true) :
    tipoDelContribuyenteOrdinario {} c = .escala (escalaDeMicroempresas c.anioDeInicioDelPeriodo) := by
  unfold tipoDelContribuyenteOrdinario
  rw [ite_eq_right (by simp [h]), ite_eq_left (by simp [hm])]

/-- [LIS DT44.1.a) y 2.a)] En 2025 y 2026 la microempresa aplica siempre la escala transitoria de la
DT 44.ª: la concurrencia con el tipo de la entidad de reducida dimensión no se plantea y la
bifurcación de `Criterios` no altera el resultado. -/
theorem laEscalaTransitoria_prevaleceSiempreEn2025Y2026 (cr : Criterios) (c : Contribuyente)
    (h : c.esDeNuevaCreacionAlQuince = false) (hm : c.esMicroempresa = true)
    (ha : hayEscalaTransitoriaDeMicroempresas c.anioDeInicioDelPeriodo = true) :
    tipoDelContribuyenteOrdinario cr c = .escala (escalaDeMicroempresas c.anioDeInicioDelPeriodo) := by
  unfold tipoDelContribuyenteOrdinario
  rw [ite_eq_right (by simp [h]), ite_eq_left (by simp [hm, ha])]

/-- [LIS 29.1, párrafo 4.º] La entidad de reducida dimensión que no es microempresa aplica el tipo
transitorio de su año de inicio. -/
theorem laEntidadDeReducidaDimension_aplicaSuTipoTransitorio (cr : Criterios) (c : Contribuyente)
    (h : c.esDeNuevaCreacionAlQuince = false) (hm : c.esMicroempresa = false)
    (hr : c.esDeReducidaDimension = true) :
    tipoDelContribuyenteOrdinario cr c = .unico (tipoDeReducidaDimensionEn c.anioDeInicioDelPeriodo) := by
  unfold tipoDelContribuyenteOrdinario
  rw [ite_eq_right (by simp [h]), ite_eq_right (by simp [hm]), ite_eq_left (by simp [hr])]

/-- [LIS 29.2] El tipo minorado en tres puntos no supera el 20 por ciento. -/
theorem tipoMinoradoEnTresPuntos_le_2000 (pb : PuntosBasicos) :
    tipoMinoradoEnTresPuntos pb ≤ 2000 := minPuntos_le_derecha _ _

/-- [LIS 29.2] Un tipo aplicable minorado en tres puntos no supera el 20 por ciento, sea escala o
tipo único. -/
theorem elTipoMinorado_noSuperaElVeintePorCiento (t : TipoAplicable) :
    t.minoradoEnTresPuntos.tipoMaximo ≤ 2000 := by
  match t with
  | .escala e =>
    show maxCentimos (tipoMinoradoEnTresPuntos e.tipoDelPrimerTramo)
        (tipoMinoradoEnTresPuntos e.tipoDelResto) ≤ 2000
    exact maxCentimos_le _ _ 2000 (tipoMinoradoEnTresPuntos_le_2000 _)
      (tipoMinoradoEnTresPuntos_le_2000 _)
  | .unico pb =>
    show tipoMinoradoEnTresPuntos pb ≤ 2000
    exact tipoMinoradoEnTresPuntos_le_2000 pb

/-- [LIS 29.2] El tipo de la cooperativa fiscalmente protegida no supera el 20 por ciento: la
minoración de tres puntos se aplica con ese tope. -/
theorem elTipoDeLaCooperativa_noSuperaElVeintePorCiento (cr : Criterios) (c : Contribuyente)
    (he : c.esResultadoExtracooperativo = false) :
    (tipoDeGravamenDe cr .cooperativaFiscalmenteProtegida c).tipoMaximo ≤ 2000 := by
  unfold tipoDeGravamenDe
  rw [ite_eq_right (by simp [he])]
  exact elTipoMinorado_noSuperaElVeintePorCiento _

/-- [LIS 29.2] Los resultados extracooperativos de la cooperativa fiscalmente protegida no gozan de
la minoración: tributan a los tipos del apartado 1. -/
theorem losResultadosExtracooperativos_no_seMinoran (cr : Criterios) (c : Contribuyente)
    (he : c.esResultadoExtracooperativo = true) :
    tipoDeGravamenDe cr .cooperativaFiscalmenteProtegida c = tipoDelContribuyenteOrdinario cr c := by
  unfold tipoDeGravamenDe
  exact ite_eq_left (by simp [he])

/-- [LIS 29.2, párrafo 2.º] Los resultados extracooperativos de las cooperativas de crédito y cajas
rurales tributan al 30 por ciento. -/
theorem losResultadosExtracooperativosDeLasCooperativasDeCredito_tributanAlTreinta
    (c : Contribuyente) (h : c.esResultadoExtracooperativo = true) :
    tipoDeGravamenDe {} .cooperativaDeCredito c = .unico tipoDeLosResultadosExtracooperativos := by
  unfold tipoDeGravamenDe
  exact ite_eq_left (by simp [h])

/-- [LIS 29.3] Las entidades de la Ley 49/2002 tributan al 10 por ciento. -/
theorem lasEntidadesDeLaLey49_2002_tributanAlDiez (c : Contribuyente) :
    tipoDeGravamenDe {} .entidadSinFinesLucrativosLey49 c =
      .unico tipoDeLasEntidadesSinFinesLucrativos := rfl

/-- [LIS 29.5] Los fondos de pensiones tributan al cero por ciento. -/
theorem losFondosDePensiones_tributanAlCero (c : Contribuyente) :
    tipoDeGravamenDe {} .fondoDePensiones c = .unico tipoDeLosFondosDePensiones := rfl

/-- [LIS 29.6] Las entidades de crédito tributan al 30 por ciento cualquiera que sea su cifra de
negocios: el tipo del apartado 6 no se reduce por el tamaño. -/
theorem lasEntidadesDeCredito_tributanAlTreintaSinMirarLaCifraDeNegocios (c : Contribuyente) :
    tipoDeGravamenDe {} .entidadDeCredito c =
      .unico tipoDeLasEntidadesDeCreditoYDeHidrocarburos := rfl

/-- La parte de la base que excede del primer tramo es la base menos el límite del período: tanto
si el límite se alcanza como si la base es inferior, la resta coincide con `base - límite`. -/
theorem sub_primerTramo (L x : Centimos) : x - minCentimos L x = x - L := by
  by_cases h : L ≤ x
  · rw [show minCentimos L x = L from ite_eq_left h]
  · have hx : x ≤ L := Nat.le_of_lt (Nat.lt_of_not_ge h)
    rw [show minCentimos L x = x from ite_eq_right (by simp [h])]
    rw [Nat.sub_self]
    exact (Nat.sub_eq_zero_of_le hx).symm

/-- [LIS 29.1, párrafo 1.º] La escala es monótona en la base imponible: dos bases ordenadas del
mismo período dan cuotas ordenadas. -/
theorem laEscala_esMonotona (e : Escala) (dias : Nat) (a b : Centimos) (h : a ≤ b) :
    e.cuota dias a ≤ e.cuota dias b := by
  unfold Escala.cuota
  have h1 : e.primerTramoDeLaBase dias a ≤ e.primerTramoDeLaBase dias b :=
    minCentimos_le_minCentimos _ _ _ _ (Nat.le_refl _) h
  have h2 : a - e.primerTramoDeLaBase dias a = a - e.limiteDelPrimerTramoDelPeriodo dias :=
    sub_primerTramo _ _
  have h3 : b - e.primerTramoDeLaBase dias b = b - e.limiteDelPrimerTramoDelPeriodo dias :=
    sub_primerTramo _ _
  rw [h2, h3]
  exact Nat.add_le_add (Nat.div_le_div_right (Nat.mul_le_mul_right _ h1))
    (Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.sub_le_sub_right h _)))

/-- [LIS 29.1, párrafo 3.º] Si el período impositivo dura un año completo, el primer tramo es el
límite de 50.000 euros. -/
theorem elPrimerTramoDeUnAnioCompleto_esElLimite (e : Escala) (base : Centimos) :
    e.primerTramoDeLaBase 365 base = minCentimos e.limiteDelPrimerTramo base := by
  unfold Escala.primerTramoDeLaBase Escala.limiteDelPrimerTramoDelPeriodo
  rw [ite_eq_right (by simp)]

/-- [LIS 29.1, párrafo 3.º] Con un período más corto, el límite del primer tramo se reduce en
proporción a los días. -/
theorem elPrimerTramoSeReduce_enProporcionALosDias (e : Escala) (dias : Nat) (h : dias < 365)
    (base : Centimos) :
    e.primerTramoDeLaBase dias base =
      minCentimos (e.limiteDelPrimerTramo * dias / 365) base := by
  unfold Escala.primerTramoDeLaBase Escala.limiteDelPrimerTramoDelPeriodo
  rw [ite_eq_left (by simp [h])]

/-- [LIS DT44.1.a) y 2.a)] Las escalas de 2025 y de 2026 no son todavía la del art. 29.1: la
convergencia es gradual. -/
theorem lasEscalasTransitorias_no_sonLaDelArt29 :
    escalaDe2025 ≠ escalaDelArt29 ∧ escalaDe2026 ≠ escalaDelArt29 := by
  constructor <;> decide

/-- [LIS DT44.1.b) a 4] El tipo de la entidad de reducida dimensión desciende un punto cada año
desde 2025 y alcanza el del art. 29.1 en 2029. -/
theorem elTipoDeReducidaDimension_desciendeCadaAnio :
    tipoDeReducidaDimensionEn 2025 = 2400 ∧ tipoDeReducidaDimensionEn 2026 = 2300 ∧
      tipoDeReducidaDimensionEn 2027 = 2200 ∧ tipoDeReducidaDimensionEn 2028 = 2100 ∧
        tipoDeReducidaDimensionEn 2029 = tipoDeReducidaDimension ∧
          tipoDeReducidaDimensionEn 2030 = tipoDeReducidaDimension := by
  decide

/-- [LIS 29.1 y DT44] La escala de la microempresa ya no cambia desde 2027: los períodos iniciados
en 2027 o después aplican la del art. 29.1. -/
theorem laEscalaDeLaMicroempresa_seEstabiliza (n : Nat) (h : 2027 ≤ n) :
    escalaDeMicroempresas n = escalaDelArt29 := by
  unfold escalaDeMicroempresas
  have h1 : ¬ n ≤ 2025 := Nat.not_le_of_gt (Nat.lt_of_lt_of_le (by decide : 2025 < 2027) h)
  have h2 : ¬ n = 2026 := by
    intro hh
    rw [hh] at h
    exact absurd h (by decide)
  rw [ite_eq_right (by simp [h1]), ite_eq_right (by simp [h2])]

/-! ## La cuota íntegra y la cuota líquida (art. 30) -/

/-- [LIS 30.1] Datos de la cuota íntegra: la base imponible, las cantidades derivadas del art. 105
que la minoran o incrementan y el tipo de gravamen. -/
structure CuotaIntegra where
  /-- [LIS 30.1] Base imponible. -/
  baseImponible : Centimos := 0
  /-- [LIS 30.1] Cantidades derivadas del art. 105 que minoran o incrementan la base imponible. -/
  ajustesDelArt105 : Saldo := 0
  /-- [LIS 30.1] Tipo de gravamen aplicable. -/
  tipo : TipoAplicable := .unico tipoGeneral
  /-- Duración del período impositivo en días. -/
  diasDelPeriodo : Nat := 365
  deriving Repr, DecidableEq

/-- [LIS 30.1] Base imponible minorada o incrementada por las cantidades del art. 105. -/
def CuotaIntegra.baseConAjustes (q : CuotaIntegra) : Centimos :=
  partePositiva ((q.baseImponible : Saldo) + q.ajustesDelArt105)

/-- [LIS 30.1] Cuota íntegra: la cantidad resultante de aplicar a la base imponible el tipo de
gravamen, con los ajustes del art. 105. -/
def CuotaIntegra.cuotaIntegra (q : CuotaIntegra) : Centimos :=
  q.tipo.cuotaSobre q.diasDelPeriodo q.baseConAjustes

/-- [LIS 30.2] Bonificaciones y deducciones que se practican sobre la cuota íntegra. -/
structure BonificacionesYDeducciones where
  /-- [LIS 33 y 34] Bonificaciones del capítulo III. -/
  bonificaciones : Centimos := 0
  /-- [LIS 31 y 32] Deducciones para evitar la doble imposición. -/
  deduccionesPorDobleImposicion : Centimos := 0
  /-- [LIS 35 a 39] Deducciones para incentivar determinadas actividades. -/
  deduccionesPorActividades : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIS 30.2] Total de las bonificaciones y deducciones que procedan. -/
def BonificacionesYDeducciones.total (b : BonificacionesYDeducciones) : Centimos :=
  b.bonificaciones + b.deduccionesPorDobleImposicion + b.deduccionesPorActividades

/-- [LIS 30.2] Cuota líquida: la cuota íntegra minorada en las bonificaciones y deducciones que
procedan, que en ningún caso podrá ser negativa. -/
def CuotaIntegra.cuotaLiquida (q : CuotaIntegra) (b : BonificacionesYDeducciones) : Centimos :=
  restarTruncado q.cuotaIntegra b.total

example : CuotaIntegra.cuotaIntegra { baseImponible := euros 100000 } = euros 25000 := by decide
example :
    CuotaIntegra.cuotaIntegra { baseImponible := euros 100000, ajustesDelArt105 := saldoEuros 20000 } =
      euros 30000 := by decide
example :
    CuotaIntegra.cuotaIntegra { baseImponible := euros 100000, ajustesDelArt105 := -(saldoEuros 40000) } =
      euros 15000 := by decide
example : (CuotaIntegra.cuotaIntegra { tipo := .escala escalaDelArt29, baseImponible := euros 100000 }) =
    euros 18500 := by decide
example :
    CuotaIntegra.cuotaLiquida { baseImponible := euros 100000 }
      { bonificaciones := euros 5000, deduccionesPorActividades := euros 3000 } = euros 17000 := by decide
example :
    CuotaIntegra.cuotaLiquida { baseImponible := euros 1000 } { bonificaciones := euros 500 } = 0 := by
  decide
example :
    CuotaIntegra.cuotaIntegra { baseImponible := euros 100000, ajustesDelArt105 := -(saldoEuros 200000) } =
      0 := by decide

/-- [LIS 30.2] La cuota líquida no supera la cuota íntegra: las bonificaciones y deducciones solo
minoran. -/
theorem laCuotaLiquida_noSuperaLaCuotaIntegra (q : CuotaIntegra) (b : BonificacionesYDeducciones) :
    q.cuotaLiquida b ≤ q.cuotaIntegra := by
  unfold CuotaIntegra.cuotaLiquida restarTruncado
  exact Nat.sub_le _ _

/-- [LIS 30.2] Cuando las bonificaciones y deducciones superan la cuota íntegra, la cuota líquida es
cero: «en ningún caso podrá ser negativa». -/
theorem elExcesoDeDeducciones_noGeneraCuotaNegativa (q : CuotaIntegra)
    (b : BonificacionesYDeducciones) (h : q.cuotaIntegra ≤ b.total) : q.cuotaLiquida b = 0 := by
  unfold CuotaIntegra.cuotaLiquida restarTruncado
  exact Nat.sub_eq_zero_of_le h

/-- [LIS 30.1] Una base imponible con ajustes negativos del art. 105 que la superan da base cero: la
base imponible no puede ser negativa. -/
theorem losAjustesNegativosQueSuperanLaBase_dejanLaBaseEnCero (base : Centimos) (a : Saldo)
    (ha : (base : Saldo) + a ≤ 0) : partePositiva ((base : Saldo) + a) = 0 :=
  Int.toNat_of_nonpos ha

/-! ## La tributación mínima (art. 30 bis) -/

/-- [LIS 30bis.1, párrafo 1.º] Umbral de la cifra de negocios de la tributación mínima: 20 millones
de euros en los 12 meses anteriores al inicio del período impositivo. -/
def umbralDeLaCuotaLiquidaMinima : Centimos := euros 20000000

/-- [LIS 30bis.1, párrafo 1.º] Porcentaje general de la cuota líquida mínima: 15 por ciento. -/
def porcentajeGeneralDeLaCuotaLiquidaMinima : PuntosBasicos := 1500

/-- [LIS 30bis.1, párrafo 3.º] Porcentaje de las entidades de nueva creación que tributan al 15 por
ciento: 10 por ciento. -/
def porcentajeDeLaCuotaLiquidaMinimaDeNuevaCreacion : PuntosBasicos := 1000

/-- [LIS 30bis.1, párrafo 3.º] Porcentaje de las entidades del primer párrafo del apartado 6 del
art. 29: 18 por ciento. -/
def porcentajeDeLaCuotaLiquidaMinimaDel29_6 : PuntosBasicos := 1800

/-- [LIS 30bis.1, párrafo 5.º] Porcentaje que se aplica a la cuota íntegra de la Ley 20/1990 en las
cooperativas: 60 por ciento. -/
def porcentajeDeLaCuotaLiquidaMinimaDeLasCooperativas : PuntosBasicos := 6000

/-- [LIS 30bis.1, párrafo 4.º] Quince veinticincoavos del tipo de gravamen, redondeado por exceso y
llevado al punto porcentual entero. -/
def quinceVeinticincoavosDelTipo (pb : PuntosBasicos) : PuntosBasicos :=
  redondeoPorExcesoAlPuntoEntero (pb * 15 / 25)

/-- [LIS 30bis.1, párrafo 4.º] Escala de la microempresa multiplicada por quince veinticincoavos: los
porcentajes de la cuota líquida mínima de sus dos tramos. -/
def Escala.deQuinceVeinticincoavos (e : Escala) : Escala :=
  { limiteDelPrimerTramo := e.limiteDelPrimerTramo,
    tipoDelPrimerTramo := quinceVeinticincoavosDelTipo e.tipoDelPrimerTramo,
    tipoDelResto := quinceVeinticincoavosDelTipo e.tipoDelResto }

/-- [LIS 30bis.1, párrafo 2.º] ¿Tributa la clase de entidad a los tipos de los apartados 3, 4 y 5 del
art. 29 —10, 1 y 0 por ciento—? Queda entonces fuera de la tributación mínima. -/
def Clase.esDeLosApartadosTresCuatroYCinco : Clase → Bool
  | .entidadSinFinesLucrativosLey49 => true
  | .sociedadDeInversionDeCapitalVariable => true
  | .fondoDeInversionFinanciero => true
  | .institucionDeInversionInmobiliaria => true
  | .institucionDeInversionInmobiliariaConPromocion => true
  | .fondoDeRegulacionDelMercadoHipotecario => true
  | .fondoDePensiones => true
  | .sociedadOrdinaria => false
  | .cooperativaFiscalmenteProtegida => false
  | .cooperativaDeCredito => false
  | .cajaRural => false
  | .entidadDeCredito => false
  | .entidadDeExploracionDeHidrocarburos => false
  | .entidadDeAlmacenamientoDeHidrocarburosDeTerceros => false
  | .entidadDeLaZonaEspecialCanaria => false
  | .sociedadAnonimaCotizadaDeInversionInmobiliaria => false
  | .entidadDeCapitalRiesgo => false

/-- [LIS 30bis.1, párrafo 3.º] ¿Es una entidad del primer párrafo del apartado 6 del art. 29 —de
crédito o de hidrocarburos—, a la que se aplica el 18 por ciento? -/
def Clase.esDelPrimerParrafoDelApartadoSeis : Clase → Bool
  | .entidadDeCredito => true
  | .entidadDeExploracionDeHidrocarburos => true
  | .sociedadOrdinaria => false
  | .cooperativaFiscalmenteProtegida => false
  | .cooperativaDeCredito => false
  | .cajaRural => false
  | .entidadSinFinesLucrativosLey49 => false
  | .sociedadDeInversionDeCapitalVariable => false
  | .fondoDeInversionFinanciero => false
  | .institucionDeInversionInmobiliaria => false
  | .institucionDeInversionInmobiliariaConPromocion => false
  | .fondoDeRegulacionDelMercadoHipotecario => false
  | .fondoDePensiones => false
  | .entidadDeAlmacenamientoDeHidrocarburosDeTerceros => false
  | .entidadDeLaZonaEspecialCanaria => false
  | .sociedadAnonimaCotizadaDeInversionInmobiliaria => false
  | .entidadDeCapitalRiesgo => false

/-- [LIS 30bis.1] Datos de la tributación mínima. -/
structure TributacionMinima where
  /-- [LIS 30bis.1] Base imponible, minorada o incrementada por las cantidades del art. 105. -/
  baseImponible : Centimos := 0
  /-- [LIS 30bis.1, párrafo 6.º] Parte de la base imponible correspondiente a las operaciones
  realizadas material y efectivamente en la Zona Especial Canaria que tributan al tipo especial del
  art. 43 de la Ley 19/1994. -/
  baseImponibleDeLaZonaEspecialCanaria : Centimos := 0
  /-- [LIS 30bis.1, párrafo 1.º] Reserva por Inversiones regulada en el art. 27 de la Ley 19/1994,
  de 6 de julio, de modificación del Régimen Económico y Fiscal de Canarias, que minora la base
  imponible sobre la que se aplica el porcentaje. -/
  reservaPorInversiones : Centimos := 0
  /-- [LIS 30bis.1, párrafo 5.º] Cuota íntegra calculada de acuerdo con la Ley 20/1990, en las
  cooperativas. -/
  cuotaIntegraDeLaLey201990 : Centimos := 0
  /-- Datos del contribuyente. -/
  contribuyente : Contribuyente := {}
  deriving Repr, DecidableEq

/-- [LIS 30bis.1, párrafo 1.º] ¿Queda el contribuyente sujeto a la tributación mínima? Se exige una
cifra de negocios de al menos 20 millones de euros en los 12 meses anteriores o tributar en
consolidación fiscal, y no pertenecer a las clases excluidas —los apartados 3, 4 y 5 del art. 29 y
las SOCIMI—. -/
def TributacionMinima.sujetoALaCuotaLiquidaMinima (t : TributacionMinima) : Bool :=
  (umbralDeLaCuotaLiquidaMinima ≤ t.contribuyente.incnDeLosDoceMesesAnteriores ||
      t.contribuyente.tributaEnElRegimenDeConsolidacionFiscal) &&
    !t.contribuyente.clase.esDeLosApartadosTresCuatroYCinco &&
      !(t.contribuyente.clase == .sociedadAnonimaCotizadaDeInversionInmobiliaria)

/-- [LIS 30bis.1, párrafo 1.º y 6.º] Base sobre la que se aplica el porcentaje: la base imponible
minorada en la Reserva por Inversiones del art. 27 de la Ley 19/1994 y sin la parte de las
operaciones de la Zona Especial Canaria. -/
def TributacionMinima.baseDeLaCuotaLiquidaMinima (t : TributacionMinima) : Centimos :=
  restarTruncado
    (restarTruncado t.baseImponible t.baseImponibleDeLaZonaEspecialCanaria) t.reservaPorInversiones

/-- [LIS 30bis.1] Cuota líquida mínima: el 15 por ciento de la base imponible, con los porcentajes
especiales de las entidades de nueva creación, de las del art. 29.6, de la escala de la
microempresa y del tipo de la entidad de reducida dimensión multiplicados por quince
veinticincoavos, y el 60 por ciento de la cuota íntegra de la Ley 20/1990 en las cooperativas. -/
def TributacionMinima.cuotaLiquidaMinima (t : TributacionMinima) : Centimos :=
  if t.contribuyente.clase == .cooperativaFiscalmenteProtegida then
    aplicarPuntosBasicos t.cuotaIntegraDeLaLey201990
      porcentajeDeLaCuotaLiquidaMinimaDeLasCooperativas
  else if t.contribuyente.esDeNuevaCreacionAlQuince then
    aplicarTipo t.baseDeLaCuotaLiquidaMinima porcentajeDeLaCuotaLiquidaMinimaDeNuevaCreacion
  else if t.contribuyente.clase.esDelPrimerParrafoDelApartadoSeis then
    aplicarTipo t.baseDeLaCuotaLiquidaMinima porcentajeDeLaCuotaLiquidaMinimaDel29_6
  else if t.contribuyente.esMicroempresa then
    (escalaDeMicroempresas t.contribuyente.anioDeInicioDelPeriodo).deQuinceVeinticincoavos.cuota
      t.contribuyente.diasDelPeriodo t.baseDeLaCuotaLiquidaMinima
  else if t.contribuyente.esDeReducidaDimension then
    aplicarTipo t.baseDeLaCuotaLiquidaMinima
      (quinceVeinticincoavosDelTipo (tipoDeReducidaDimensionEn t.contribuyente.anioDeInicioDelPeriodo))
  else aplicarTipo t.baseDeLaCuotaLiquidaMinima porcentajeGeneralDeLaCuotaLiquidaMinima

/-- [LIS 30bis.1, párrafo 1.º] La cuota líquida no puede ser inferior al resultado de aplicar el
porcentaje a la base imponible: si lo es, la cuota líquida mínima es ese resultado. -/
def cuotaLiquidaConMinimoDelApartado1 (t : TributacionMinima) (cuotaLiquida : Centimos) : Centimos :=
  if t.sujetoALaCuotaLiquidaMinima then maxCentimos cuotaLiquida t.cuotaLiquidaMinima
  else cuotaLiquida

/-- [LIS 30bis.2] Datos de la liquidación con el orden de aplicación del apartado 2. -/
structure LiquidacionDelApartado2 where
  /-- [LIS 30bis.2] Cuota íntegra. -/
  cuotaIntegra : Centimos := 0
  /-- [LIS 30bis.2.a)] Bonificaciones que sean de aplicación, incluidas las de la Ley 19/1994. -/
  bonificaciones : Centimos := 0
  /-- [LIS 30bis.2.a)] Deducción prevista en el art. 38 bis. -/
  deduccionDelArt38bis : Centimos := 0
  /-- [LIS 30bis.2.a)] Deducciones por doble imposición de los arts. 31 y 32, 100 y disposición
  transitoria vigésima tercera. -/
  deduccionesPorDobleImposicion : Centimos := 0
  /-- [LIS 30bis.2.b)] Restantes deducciones que resulten procedentes. -/
  restantesDeducciones : Centimos := 0
  /-- [LIS 30bis.2, párrafo final] Deducciones de la Ley 20/1991 y de la Ley 19/1994. -/
  deduccionesCanarias : Centimos := 0
  /-- [LIS 30bis.1] Cuota líquida mínima calculada según el apartado 1. -/
  cuotaLiquidaMinima : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIS 30bis.2.a)] Cuota íntegra minorada en las bonificaciones y en la deducción del art. 38 bis:
el primer paso del orden del apartado 2. -/
def LiquidacionDelApartado2.cuotaTrasBonificaciones (l : LiquidacionDelApartado2) : Centimos :=
  restarTruncado (restarTruncado l.cuotaIntegra l.bonificaciones) l.deduccionDelArt38bis

/-- [LIS 30bis.2.a)] Cuota resultante de aplicar después las deducciones por doble imposición. -/
def LiquidacionDelApartado2.cuotaTrasDobleImposicion (l : LiquidacionDelApartado2) : Centimos :=
  restarTruncado l.cuotaTrasBonificaciones l.deduccionesPorDobleImposicion

/-- [LIS 30bis.2.a), párrafo 3.º] Cuota líquida mínima efectiva: si tras las bonificaciones y la
doble imposición la cuantía es inferior a la calculada según el apartado 1, esa cuantía tiene, como
excepción, la consideración de cuota líquida mínima. -/
def LiquidacionDelApartado2.cuotaLiquidaMinimaEfectiva (l : LiquidacionDelApartado2) : Centimos :=
  minCentimos l.cuotaTrasDobleImposicion l.cuotaLiquidaMinima

/-- [LIS 30bis.2, letra b)] Cuota líquida: si tras las bonificaciones y la doble imposición la
cuantía supera el mínimo, se aplican las restantes deducciones con sus límites hasta el importe de
la cuota líquida mínima. -/
def LiquidacionDelApartado2.cuotaLiquida (l : LiquidacionDelApartado2) : Centimos :=
  if l.cuotaLiquidaMinima < l.cuotaTrasDobleImposicion then
    maxCentimos (restarTruncado l.cuotaTrasDobleImposicion l.restantesDeducciones)
      l.cuotaLiquidaMinima
  else l.cuotaTrasDobleImposicion

/-- [LIS 30bis.2, párrafo final] Las deducciones de la Ley 20/1991 y de la Ley 19/1994 se aplican
respetando sus propios límites aunque la cuota líquida resultante sea inferior a la mínima. -/
def LiquidacionDelApartado2.cuotaLiquidaConDeduccionesCanarias
    (l : LiquidacionDelApartado2) : Centimos :=
  restarTruncado l.cuotaLiquida l.deduccionesCanarias

example : umbralDeLaCuotaLiquidaMinima = euros 20000000 := by decide
example : quinceVeinticincoavosDelTipo 1700 = 1100 := by decide
example : quinceVeinticincoavosDelTipo 2000 = 1200 := by decide
example : quinceVeinticincoavosDelTipo 2100 = 1300 := by decide
example : quinceVeinticincoavosDelTipo 2200 = 1400 := by decide
example : quinceVeinticincoavosDelTipo 2400 = 1500 := by decide
example : quinceVeinticincoavosDelTipo 1900 = 1200 := by decide
example : quinceVeinticincoavosDelTipo 3000 = 1800 := by decide
example : (escalaDelArt29).deQuinceVeinticincoavos.tipoDelResto = 1200 := by decide
example : TributacionMinima.sujetoALaCuotaLiquidaMinima
    { contribuyente := { incnDeLosDoceMesesAnteriores := euros 20000000 } } = true := by decide
example : TributacionMinima.sujetoALaCuotaLiquidaMinima
    { contribuyente := { incnDeLosDoceMesesAnteriores := euros 19999999 } } = false := by decide
example : TributacionMinima.sujetoALaCuotaLiquidaMinima
    { contribuyente := { incnDeLosDoceMesesAnteriores := euros 100, tributaEnElRegimenDeConsolidacionFiscal := true } } =
      true := by decide
example : TributacionMinima.sujetoALaCuotaLiquidaMinima
    { contribuyente := { incnDeLosDoceMesesAnteriores := euros 50000000, clase := .fondoDePensiones } } =
      false := by decide
example : TributacionMinima.sujetoALaCuotaLiquidaMinima
    { contribuyente := { incnDeLosDoceMesesAnteriores := euros 50000000, clase := .entidadSinFinesLucrativosLey49 } } =
      false := by decide
example : TributacionMinima.sujetoALaCuotaLiquidaMinima
    { contribuyente := { incnDeLosDoceMesesAnteriores := euros 50000000, clase := .sociedadAnonimaCotizadaDeInversionInmobiliaria } } =
      false := by decide
example : TributacionMinima.cuotaLiquidaMinima
    { baseImponible := euros 1000000, contribuyente := { incnDelPeriodoAnterior := euros 20000000, incnDeLosDoceMesesAnteriores := euros 20000000 } } =
      euros 150000 := by decide
example : TributacionMinima.cuotaLiquidaMinima
    { baseImponible := euros 1000000, contribuyente := { clase := .entidadDeCredito } } = euros 180000 := by
  decide
example : TributacionMinima.cuotaLiquidaMinima
    { baseImponible := euros 1000000, contribuyente := { clase := .cooperativaFiscalmenteProtegida },
      cuotaIntegraDeLaLey201990 := euros 100000 } = euros 60000 := by decide
example : TributacionMinima.cuotaLiquidaMinima
    { baseImponible := euros 1000000, baseImponibleDeLaZonaEspecialCanaria := euros 400000,
      contribuyente := { incnDelPeriodoAnterior := euros 20000000, incnDeLosDoceMesesAnteriores := euros 20000000 } } =
      euros 90000 := by decide
example : TributacionMinima.cuotaLiquidaMinima
    { baseImponible := euros 2000000, reservaPorInversiones := euros 100000,
      contribuyente := { incnDelPeriodoAnterior := euros 20000000, incnDeLosDoceMesesAnteriores := euros 20000000 } } =
      euros 285000 := by decide
example : TributacionMinima.baseDeLaCuotaLiquidaMinima
    { baseImponible := euros 2000000, baseImponibleDeLaZonaEspecialCanaria := euros 300000,
      reservaPorInversiones := euros 100000 } = euros 1600000 := by decide
example : TributacionMinima.cuotaLiquidaMinima
    { baseImponible := euros 40000, contribuyente := { incnDelPeriodoAnterior := euros 500000 } } =
      euros 4800 := by decide
example : cuotaLiquidaConMinimoDelApartado1
    { baseImponible := euros 1000000, contribuyente := { incnDelPeriodoAnterior := euros 20000000, incnDeLosDoceMesesAnteriores := euros 20000000 } }
    (euros 100000) = euros 150000 := by decide
example : cuotaLiquidaConMinimoDelApartado1
    { baseImponible := euros 1000000, contribuyente := { incnDelPeriodoAnterior := euros 20000000, incnDeLosDoceMesesAnteriores := euros 20000000 } }
    (euros 200000) = euros 200000 := by decide
example : cuotaLiquidaConMinimoDelApartado1
    { baseImponible := euros 1000000, contribuyente := { incnDeLosDoceMesesAnteriores := euros 1000 } }
    (euros 100000) = euros 100000 := by decide
example : cuotaLiquidaConMinimoDelApartado1
    { baseImponible := euros 2000000, reservaPorInversiones := euros 100000,
      contribuyente := { incnDelPeriodoAnterior := euros 20000000, incnDeLosDoceMesesAnteriores := euros 20000000 } }
    (euros 200000) = euros 285000 := by decide
example : LiquidacionDelApartado2.cuotaLiquida
    { cuotaIntegra := euros 100000, bonificaciones := euros 10000, deduccionDelArt38bis := euros 5000,
      deduccionesPorDobleImposicion := euros 5000, restantesDeducciones := euros 90000,
      cuotaLiquidaMinima := euros 15000 } = euros 15000 := by decide
example : LiquidacionDelApartado2.cuotaLiquida
    { cuotaIntegra := euros 100000, bonificaciones := euros 10000, deduccionDelArt38bis := euros 5000,
      deduccionesPorDobleImposicion := euros 75000, restantesDeducciones := euros 0,
      cuotaLiquidaMinima := euros 15000 } = euros 10000 := by decide
example : LiquidacionDelApartado2.cuotaLiquidaMinimaEfectiva { cuotaLiquidaMinima := euros 15000 } = 0 := by
  decide

/-- [LIS 30bis.1, párrafo 1.º] La cuota líquida mínima no puede ser inferior a la cuota líquida
efectiva: se toma la mayor de las dos cuando el contribuyente está sujeto. -/
theorem elMinimoDelApartado1_no_reduceLaCuotaLiquida (t : TributacionMinima) (cuotaLiquida : Centimos)
    (h : t.sujetoALaCuotaLiquidaMinima = true) :
    cuotaLiquida ≤ cuotaLiquidaConMinimoDelApartado1 t cuotaLiquida := by
  unfold cuotaLiquidaConMinimoDelApartado1
  rw [ite_eq_left (by simp [h])]
  exact le_maxCentimos_izq _ _

/-- [LIS 30bis.1, párrafo 1.º] Sin cifra de negocios de 20 millones de euros ni consolidación fiscal
no hay tributación mínima: la cuota líquida no se eleva. -/
theorem sinLosVeinteMillonesNiConsolidacion_noHayTributacionMinima (t : TributacionMinima)
    (h : t.contribuyente.incnDeLosDoceMesesAnteriores < umbralDeLaCuotaLiquidaMinima)
    (hc : t.contribuyente.tributaEnElRegimenDeConsolidacionFiscal = false) :
    t.sujetoALaCuotaLiquidaMinima = false := by
  unfold TributacionMinima.sujetoALaCuotaLiquidaMinima
  simp [Nat.not_le.mpr h, hc]

/-- [LIS 30bis.1, párrafo 1.º] La tributación en el régimen de consolidación fiscal sujeta a la
cuota líquida mínima «con independencia de su importe neto de la cifra de negocios». -/
theorem laConsolidacionFiscal_sujetaSinMirarLaCifraDeNegocios (t : TributacionMinima)
    (h : t.contribuyente.tributaEnElRegimenDeConsolidacionFiscal = true)
    (hc : t.contribuyente.clase = .sociedadOrdinaria) :
    t.sujetoALaCuotaLiquidaMinima = true := by
  unfold TributacionMinima.sujetoALaCuotaLiquidaMinima
  rw [hc]
  simp [h, Clase.esDeLosApartadosTresCuatroYCinco]

/-- [LIS 30bis.1, párrafo 2.º] Las entidades que tributan al 10 por ciento de la Ley 49/2002 no están
sujetas a la tributación mínima. -/
theorem lasEntidadesDeLaLey49_2002_noEstanSujetas (t : TributacionMinima)
    (h : t.contribuyente.clase = .entidadSinFinesLucrativosLey49) :
    t.sujetoALaCuotaLiquidaMinima = false := by
  unfold TributacionMinima.sujetoALaCuotaLiquidaMinima
  rw [h]
  simp [Clase.esDeLosApartadosTresCuatroYCinco]

/-- [LIS 30bis.1, párrafo 2.º] Las SOCIMI de la Ley 11/2009 no están sujetas a la tributación
mínima. -/
theorem lasSocimis_noEstanSujetas (t : TributacionMinima)
    (h : t.contribuyente.clase = .sociedadAnonimaCotizadaDeInversionInmobiliaria) :
    t.sujetoALaCuotaLiquidaMinima = false := by
  unfold TributacionMinima.sujetoALaCuotaLiquidaMinima
  rw [h]
  simp [Clase.esDeLosApartadosTresCuatroYCinco]

/-- [LIS 30bis.1, párrafo 4.º] La cuota líquida mínima de la microempresa no baja del 11 por ciento:
el 17 por ciento multiplicado por quince veinticincoavos da 10,2 y se redondea por exceso. -/
theorem laMicroempresa_noBajaDelOncePorCiento :
    quinceVeinticincoavosDelTipo (escalaDelArt29.tipoDelPrimerTramo) = 1100 := by decide

/-- [LIS 30bis.1, párrafo 5.º] La cuota líquida mínima de las cooperativas es el 60 por ciento de la
cuota íntegra de la Ley 20/1990, no un porcentaje de la base imponible. -/
theorem laCooperativa_tributaAlSesentaPorCientoDeLaCuotaIntegra (t : TributacionMinima)
    (h : t.contribuyente.clase = .cooperativaFiscalmenteProtegida) :
    t.cuotaLiquidaMinima =
      aplicarPuntosBasicos t.cuotaIntegraDeLaLey201990
        porcentajeDeLaCuotaLiquidaMinimaDeLasCooperativas := by
  unfold TributacionMinima.cuotaLiquidaMinima
  exact ite_eq_left (by simp [h])

/-- [LIS 30bis.2, letra b)] Las restantes deducciones no pueden llevar la cuota líquida por debajo de
la cuota líquida mínima. -/
theorem lasRestantesDeducciones_noBajanDelMinimo (l : LiquidacionDelApartado2)
    (h : l.cuotaLiquidaMinima < l.cuotaTrasDobleImposicion) :
    l.cuotaLiquidaMinima ≤ l.cuotaLiquida := by
  unfold LiquidacionDelApartado2.cuotaLiquida
  rw [ite_eq_left (by simp [h])]
  exact le_maxCentimos_der _ _

/-- [LIS 30bis.2, letra a), párrafo 3.º] Si las bonificaciones y las deducciones por doble
imposición dejan la cuantía por debajo del mínimo, esa cuantía es la cuota líquida: la excepción del
apartado 2 prevalece sobre el mínimo del apartado 1. -/
theorem laExcepcionDelApartado2 (l : LiquidacionDelApartado2)
    (h : l.cuotaTrasDobleImposicion ≤ l.cuotaLiquidaMinima) :
    l.cuotaLiquida = l.cuotaTrasDobleImposicion := by
  unfold LiquidacionDelApartado2.cuotaLiquida
  exact ite_eq_right (Nat.not_lt.mpr h)

/-- [LIS 30bis.2, letra b)] Deducción efectivamente aplicada sobre la cuota resultante de la doble
imposición: la diferencia entre esa cuota y la cuota líquida. -/
def LiquidacionDelApartado2.deduccionAplicada (l : LiquidacionDelApartado2) : Centimos :=
  l.cuotaTrasDobleImposicion - l.cuotaLiquida

/-- [LIS 30bis.3] Cantidad de las restantes deducciones que no se aplica por insuficiencia de cuota y
que puede deducirse en los períodos impositivos siguientes. -/
def LiquidacionDelApartado2.cantidadPendiente (l : LiquidacionDelApartado2) : Centimos :=
  l.restantesDeducciones - l.deduccionAplicada

/-- [LIS 30bis.2, letra b)] La deducción aplicada no supera la cuota resultante de la doble
imposición. -/
theorem laDeduccionAplicada_noSuperaLaCuotaTrasLaDobleImposicion (l : LiquidacionDelApartado2) :
    l.deduccionAplicada ≤ l.cuotaTrasDobleImposicion :=
  Nat.sub_le _ _

/-- [LIS 30bis.3] Lo que queda pendiente no supera las deducciones que se pretendían aplicar. -/
theorem laCantidadPendiente_noSuperaLasDeducciones (l : LiquidacionDelApartado2) :
    l.cantidadPendiente ≤ l.restantesDeducciones :=
  Nat.sub_le _ _

/-- [LIS 30bis.3] Si se aplican todas las restantes deducciones no queda cantidad pendiente para los
períodos impositivos siguientes. -/
theorem siSeAplicanTodasLasDeducciones_noQuedaNadaPendiente (l : LiquidacionDelApartado2)
    (h : l.deduccionAplicada = l.restantesDeducciones) : l.cantidadPendiente = 0 := by
  unfold LiquidacionDelApartado2.cantidadPendiente
  rw [h]
  exact Nat.sub_self _
/-! ## La doble imposición internacional (arts. 31 y 32) -/

/-- [LIS 31.1] Renta positiva obtenida y gravada en el extranjero. -/
structure RentaDelExtranjero where
  /-- [LIS 31.3] País de procedencia. -/
  pais : Nat := 0
  /-- [LIS 31.3] Establecimiento permanente del que procede la renta: sus rentas se computan
  aisladamente de las demás del mismo país. -/
  establecimientoPermanente : Option Nat := none
  /-- [LIS 31.1] Renta positiva integrada en la base imponible. -/
  rentaPositiva : Centimos := 0
  /-- [LIS 31.1.a)] Importe efectivo de lo satisfecho en el extranjero por el gravamen de naturaleza
  idéntica o análoga a este Impuesto. -/
  impuestoSatisfecho : Centimos := 0
  /-- [LIS 31.1.a)] El impuesto se dejó de pagar en virtud de exención, bonificación o cualquier otro
  beneficio fiscal. -/
  impuestoNoPagadoPorBeneficioFiscal : Bool := false
  /-- [LIS 31.1.a)] Impuesto que corresponde según el convenio para evitar la doble imposición, que
  actúa como tope de la deducción. -/
  topeSegunElConvenio : Option Centimos := none
  deriving Repr, DecidableEq

/-- [LIS 31.1.a)] Impuesto deducible de la renta: no se deducen los impuestos no pagados en virtud
de exención, bonificación o cualquier otro beneficio fiscal. -/
def RentaDelExtranjero.impuestoDeducible (r : RentaDelExtranjero) : Centimos :=
  if r.impuestoNoPagadoPorBeneficioFiscal then 0 else r.impuestoSatisfecho

/-- [LIS 31.1.a)] Tope de la deducción según el convenio; sin convenio, el propio impuesto
satisfecho, que no limita. -/
def RentaDelExtranjero.topeDelConvenio (r : RentaDelExtranjero) : Centimos :=
  match r.topeSegunElConvenio with
  | some t => t
  | none => r.impuestoSatisfecho

/-- [LIS 31.1.b)] Cuota íntegra que en España correspondería pagar por la renta si se hubiera
obtenido en territorio español. -/
def RentaDelExtranjero.cuotaIntegraEspanola (r : RentaDelExtranjero) (tipo : PuntosBasicos) : Centimos :=
  aplicarTipo r.rentaPositiva tipo

/-- [LIS 31.3] ¿Proceden las dos rentas de la misma unidad de cómputo —el mismo país o el mismo
establecimiento permanente—? -/
def RentaDelExtranjero.mismaUnidadDeComputo (a b : RentaDelExtranjero) : Bool :=
  a.pais == b.pais && a.establecimientoPermanente == b.establecimientoPermanente

/-- [LIS 31.3] Una renta representativa de cada unidad de cómputo: los países y, aisladamente, cada
establecimiento permanente. -/
def unidadesDeComputo (rs : List RentaDelExtranjero) : List RentaDelExtranjero :=
  rs.foldl
    (fun acc r => if acc.any (fun x => RentaDelExtranjero.mismaUnidadDeComputo x r) then acc
      else acc ++ [r]) []

/-- [LIS 31.3] Rentas de la unidad de cómputo de `r`: las del mismo país, salvo las de los
establecimientos permanentes, que se computan aisladamente por cada uno de ellos. -/
def rentasDeLaUnidadDeComputo (r : RentaDelExtranjero) (rs : List RentaDelExtranjero) :
    List RentaDelExtranjero :=
  rs.filter (fun x => RentaDelExtranjero.mismaUnidadDeComputo x r)

/-- [LIS 31.1] Deducción de una unidad de cómputo: la menor entre el impuesto deducible satisfecho
en el extranjero por las rentas agrupadas y la cuota íntegra española de esas mismas rentas, sin
superar el tope del convenio. -/
def deduccionDeLaUnidadDeComputo (grupo : List RentaDelExtranjero) (tipo : PuntosBasicos) : Centimos :=
  let satisfecho := sumaCentimos (grupo.map RentaDelExtranjero.impuestoDeducible)
  let rentas := sumaCentimos (grupo.map RentaDelExtranjero.rentaPositiva)
  let tope := sumaCentimos (grupo.map RentaDelExtranjero.topeDelConvenio)
  minCentimos (minCentimos satisfecho (aplicarTipo rentas tipo)) tope

/-- [LIS 31.1] Deducción para evitar la doble imposición jurídica: la suma de las deducciones de
cada unidad de cómputo. -/
def deduccionPorDobleImposicionJuridica (rs : List RentaDelExtranjero) (tipo : PuntosBasicos) : Centimos :=
  sumaCentimos ((unidadesDeComputo rs).map (fun r => deduccionDeLaUnidadDeComputo (rentasDeLaUnidadDeComputo r rs) tipo))

/-- [LIS 31.1] Deducción de una renta aislada, sin agrupar con otras del mismo país. -/
def RentaDelExtranjero.deduccion (r : RentaDelExtranjero) (tipo : PuntosBasicos) : Centimos :=
  deduccionDeLaUnidadDeComputo [r] tipo

/-- [LIS 31.2] Parte del impuesto satisfecho en el extranjero que no resulta deducible en la cuota
íntegra y tiene la consideración de gasto deducible cuando se corresponde con la realización de
actividades económicas en el extranjero. -/
def RentaDelExtranjero.gastoDeduciblePorElImpuestoNoDeducido (r : RentaDelExtranjero)
    (tipo : PuntosBasicos) (correspondeAActividadesEconomicasEnElExtranjero : Bool) : Centimos :=
  if correspondeAActividadesEconomicasEnElExtranjero then r.impuestoSatisfecho - r.deduccion tipo
  else 0

example : RentaDelExtranjero.impuestoDeducible { impuestoSatisfecho := euros 1000 } = euros 1000 := by
  decide
example : RentaDelExtranjero.impuestoDeducible { impuestoNoPagadoPorBeneficioFiscal := true } = 0 := by
  decide
example : RentaDelExtranjero.deduccion { rentaPositiva := euros 1000, impuestoSatisfecho := euros 400 }
    2500 = euros 250 := by decide
example : RentaDelExtranjero.deduccion { rentaPositiva := euros 1000, impuestoSatisfecho := euros 400 }
    1500 = euros 150 := by decide
example : RentaDelExtranjero.deduccion
    { rentaPositiva := euros 1000, impuestoSatisfecho := euros 400, topeSegunElConvenio := some (euros 200) }
    2500 = euros 200 := by decide
example : RentaDelExtranjero.deduccion
    { rentaPositiva := euros 1000, impuestoSatisfecho := euros 400, impuestoNoPagadoPorBeneficioFiscal := true }
    2500 = 0 := by decide
example : RentaDelExtranjero.mismaUnidadDeComputo { pais := 1 } { pais := 1, rentaPositiva := euros 5 } =
    true := by decide
example : RentaDelExtranjero.mismaUnidadDeComputo { pais := 1, establecimientoPermanente := some 0 }
    { pais := 1 } = false := by decide
example : (unidadesDeComputo [{ pais := 1 }, { pais := 1 }, { pais := 2 }]).length = 2 := by decide
example : (rentasDeLaUnidadDeComputo { pais := 1 } [{ pais := 1 }, { pais := 2 }, { pais := 1 }]).length =
    2 := by decide
example : deduccionPorDobleImposicionJuridica [{ pais := 1, rentaPositiva := euros 1000, impuestoSatisfecho := euros 400 }] 2500 =
    euros 250 := by decide
example : deduccionPorDobleImposicionJuridica
    [{ pais := 1, rentaPositiva := euros 1000, impuestoSatisfecho := euros 400 },
     { pais := 2, rentaPositiva := euros 1000, impuestoSatisfecho := euros 100 }] 2500 = euros 350 := by decide
example : RentaDelExtranjero.gastoDeduciblePorElImpuestoNoDeducido
    { rentaPositiva := euros 1000, impuestoSatisfecho := euros 400 } 1500 true = euros 250 := by decide
example : RentaDelExtranjero.gastoDeduciblePorElImpuestoNoDeducido
    { rentaPositiva := euros 1000, impuestoSatisfecho := euros 400 } 1500 false = 0 := by decide

/-- [LIS 31.1.a)] La deducción de una unidad de cómputo no excede de los impuestos deducibles
satisfechos en el extranjero. -/
theorem laDeduccionDeLaUnidad_noExcedeLosImpuestosSatisfechos (grupo : List RentaDelExtranjero)
    (tipo : PuntosBasicos) :
    deduccionDeLaUnidadDeComputo grupo tipo ≤
      sumaCentimos (grupo.map RentaDelExtranjero.impuestoDeducible) := by
  unfold deduccionDeLaUnidadDeComputo
  exact Nat.le_trans (minCentimos_le_izq _ _) (minCentimos_le_izq _ _)

/-- [LIS 31.1.a)] La deducción no excede del impuesto que corresponda según el convenio. -/
theorem laDeduccion_noExcedeElTopeDelConvenio (grupo : List RentaDelExtranjero)
    (tipo : PuntosBasicos) :
    deduccionDeLaUnidadDeComputo grupo tipo ≤
      sumaCentimos (grupo.map RentaDelExtranjero.topeDelConvenio) := by
  unfold deduccionDeLaUnidadDeComputo
  exact minCentimos_le_der _ _

/-- [LIS 31.1.a)] Los impuestos no pagados en virtud de exención, bonificación o cualquier otro
beneficio fiscal no se deducen. -/
theorem elImpuestoNoPagado_noEsDeducible (r : RentaDelExtranjero)
    (h : r.impuestoNoPagadoPorBeneficioFiscal = true) : r.impuestoDeducible = 0 := by
  unfold RentaDelExtranjero.impuestoDeducible
  exact ite_eq_left (by simp [h])

/-- [LIS 31.2] La parte no deducida del impuesto extranjero sólo es gasto deducible si corresponde a
actividades económicas en el extranjero. -/
theorem sinActividadesEconomicasEnElExtranjero_noHayGastoDeducible (r : RentaDelExtranjero)
    (tipo : PuntosBasicos) :
    r.gastoDeduciblePorElImpuestoNoDeducido tipo false = 0 := by
  unfold RentaDelExtranjero.gastoDeduciblePorElImpuestoNoDeducido
  exact ite_eq_right (by simp)

/-- [LIS 31.2] El gasto deducible por el impuesto no deducido no supera el impuesto satisfecho. -/
theorem elGastoDeducible_noSuperaElImpuestoSatisfecho (r : RentaDelExtranjero)
    (tipo : PuntosBasicos) (b : Bool) :
    r.gastoDeduciblePorElImpuestoNoDeducido tipo b ≤ r.impuestoSatisfecho := by
  unfold RentaDelExtranjero.gastoDeduciblePorElImpuestoNoDeducido
  split
  · exact Nat.sub_le _ _
  · exact Nat.zero_le _

/-- [LIS 31.6 y 32.5] Cantidad de la deducción por doble imposición que no se aplica por insuficiencia
de cuota íntegra y puede deducirse en los períodos impositivos siguientes. -/
def deduccionPendienteDeDobleImposicion (deduccion : Centimos) (cuotaIntegraDisponible : Centimos) :
    Centimos :=
  restarTruncado deduccion (minCentimos deduccion cuotaIntegraDisponible)

/-- [LIS 31.7 y 32.8] Plazo de prescripción del derecho de la Administración a comprobar las
deducciones por doble imposición: 10 años desde el día siguiente a la finalización del plazo para
presentar la declaración del período en que se generó el derecho. -/
def aniosDePrescripcionDeLaDobleImposicion : Nat := 10

example : deduccionPendienteDeDobleImposicion (euros 1000) (euros 600) = euros 400 := by decide
example : deduccionPendienteDeDobleImposicion (euros 1000) (euros 1500) = 0 := by decide
example : aniosDePrescripcionDeLaDobleImposicion = 10 := by decide

/-- [LIS 31.6 y 32.5] Si la cuota íntegra cubre la deducción, no queda cantidad pendiente para los
períodos impositivos siguientes. -/
theorem conCuotaSuficiente_noQuedaDeduccionPendiente (d c : Centimos) (h : d ≤ c) :
    deduccionPendienteDeDobleImposicion d c = 0 := by
  unfold deduccionPendienteDeDobleImposicion restarTruncado minCentimos
  rw [ite_eq_left (by simp [h])]
  exact Nat.sub_self _

/-- [LIS 31.6 y 32.5] Lo que queda pendiente no supera la deducción que se pretendía aplicar. -/
theorem laDeduccionPendiente_noSuperaLaDeduccion (d c : Centimos) :
    deduccionPendienteDeDobleImposicion d c ≤ d := by
  unfold deduccionPendienteDeDobleImposicion restarTruncado
  exact Nat.sub_le _ _

/-- [LIS 31.3] Las rentas de un mismo país se agrupan para calcular la deducción: dos rentas del
mismo país con impuestos distintos no se computan por separado. -/
theorem lasRentasDeUnMismoPais_formanUnaSolaUnidadDeComputo (a b : RentaDelExtranjero)
    (h : a.pais = b.pais) (he : a.establecimientoPermanente = b.establecimientoPermanente) :
    RentaDelExtranjero.mismaUnidadDeComputo a b = true := by
  unfold RentaDelExtranjero.mismaUnidadDeComputo
  simp [h, he]

/-- [LIS 31.3] Las rentas de un establecimiento permanente no se agrupan con las demás del mismo
país: se computan aisladamente por cada uno de ellos. -/
theorem lasRentasDelEstablecimientoPermanente_seComputanAisladamente (p ep : Nat) :
    RentaDelExtranjero.mismaUnidadDeComputo
      { pais := p, establecimientoPermanente := some ep } { pais := p } = false := by
  unfold RentaDelExtranjero.mismaUnidadDeComputo
  simp

/-- [LIS 32.1] Dividendo o participación en beneficios pagado por una entidad no residente. -/
structure DividendoDelExtranjero where
  /-- [LIS 32.1] Importe del dividendo computado en la base imponible. -/
  importe : Centimos := 0
  /-- [LIS 32.1] Impuesto efectivamente pagado por la entidad no residente respecto de los beneficios
  con cargo a los cuales se abona el dividendo, en la cuantía correspondiente a éste. -/
  impuestoAtribuibleAlDividendo : Centimos := 0
  /-- [LIS 32.1.a)] Porcentaje de participación, directa o indirecta, en el capital o en los fondos
  propios de la entidad no residente. -/
  porcentajeDeParticipacion : PuntosBasicos := 0
  /-- [LIS 32.1.b)] Meses de posesión ininterrumpida de la participación antes del día en que es
  exigible el beneficio. -/
  mesesDePosesion : Nat := 0
  /-- [LIS 32.1] La cuantía del dividendo se incluye en la base imponible del contribuyente. -/
  seIncluyeEnLaBaseImponible : Bool := true
  /-- [LIS 32.2.2.º] El importe debe entregarse a otra entidad con ocasión de un contrato que verse
  sobre los valores de los que procede. -/
  debeEntregarseAOtraEntidad : Bool := false
  /-- [LIS 32.2.1.º] El dividendo deriva de valores representativos del capital o de los fondos
  propios de entidades. -/
  derivaDeValoresRepresentativosDelCapital : Bool := true
  deriving Repr, DecidableEq

/-- [LIS 32.1] ¿Cumple el dividendo los requisitos de la deducción: valores representativos del
capital, cuantía incluida en la base imponible, 5 por ciento de participación y año de posesión? -/
def DividendoDelExtranjero.cumpleLosRequisitos (d : DividendoDelExtranjero) : Bool :=
  d.derivaDeValoresRepresentativosDelCapital && d.seIncluyeEnLaBaseImponible &&
    !d.debeEntregarseAOtraEntidad && 500 ≤ d.porcentajeDeParticipacion && 12 ≤ d.mesesDePosesion

/-- [LIS 32.1] Deducción para evitar la doble imposición económica internacional: el impuesto
efectivamente pagado por la entidad no residente, si se cumplen los requisitos. -/
def DividendoDelExtranjero.deduccion (d : DividendoDelExtranjero) : Centimos :=
  if d.cumpleLosRequisitos then d.impuestoAtribuibleAlDividendo else 0

/-- [LIS 32.4] Límite conjunto de las deducciones de los arts. 31 y 32: la cuota íntegra que
correspondería pagar en España por los dividendos, reducidos en un 5 por ciento en concepto de
gastos de gestión salvo que concurran las circunstancias del art. 21.11. -/
def limiteConjuntoDeLaDobleImposicionEconomica (dividendos : Centimos) (tipo : PuntosBasicos)
    (concurreElArt21_11 : Bool) : Centimos :=
  aplicarTipo (if concurreElArt21_11 then dividendos else aplicarPorcentaje dividendos 95) tipo

/-- [LIS 32.1 y 32.4] Deducción económica aplicable, con el límite conjunto del apartado 4. -/
def DividendoDelExtranjero.deduccionConLimite (d : DividendoDelExtranjero) (tipo : PuntosBasicos)
    (concurreElArt21_11 : Bool) : Centimos :=
  minCentimos d.deduccion (limiteConjuntoDeLaDobleImposicionEconomica d.importe tipo concurreElArt21_11)

example : DividendoDelExtranjero.deduccion
    { importe := euros 1000, impuestoAtribuibleAlDividendo := euros 300,
      porcentajeDeParticipacion := 500, mesesDePosesion := 12 } = euros 300 := by decide
example : DividendoDelExtranjero.deduccion
    { importe := euros 1000, impuestoAtribuibleAlDividendo := euros 300,
      porcentajeDeParticipacion := 499, mesesDePosesion := 12 } = 0 := by decide
example : DividendoDelExtranjero.deduccion
    { importe := euros 1000, impuestoAtribuibleAlDividendo := euros 300,
      porcentajeDeParticipacion := 500, mesesDePosesion := 11 } = 0 := by decide
example : limiteConjuntoDeLaDobleImposicionEconomica (euros 1000) 2500 false = eurosC 237 50 := by
  decide
example : limiteConjuntoDeLaDobleImposicionEconomica (euros 1000) 2500 true = euros 250 := by decide
example : DividendoDelExtranjero.deduccionConLimite
    { importe := euros 1000, impuestoAtribuibleAlDividendo := euros 300,
      porcentajeDeParticipacion := 500, mesesDePosesion := 12 } 2500 false = eurosC 237 50 := by
  decide

/-- [LIS 32.1.a)] Sin el 5 por ciento de participación no hay deducción por doble imposición
económica. -/
theorem sinElCincoPorCiento_noHayDeduccionEconomica (d : DividendoDelExtranjero)
    (h : d.porcentajeDeParticipacion < 500) : d.deduccion = 0 := by
  unfold DividendoDelExtranjero.deduccion DividendoDelExtranjero.cumpleLosRequisitos
  simp [Nat.not_le.mpr h]

/-- [LIS 32.1.b)] Sin el año de posesión de la participación no hay deducción. -/
theorem sinElAnioDePosesion_noHayDeduccionEconomica (d : DividendoDelExtranjero)
    (h : d.mesesDePosesion < 12) : d.deduccion = 0 := by
  unfold DividendoDelExtranjero.deduccion DividendoDelExtranjero.cumpleLosRequisitos
  simp [Nat.not_le.mpr h]

/-- [LIS 32.2.2.º] El dividendo cuyo importe debe entregarse a otra entidad con ocasión de un
contrato sobre los valores no da derecho a la deducción. -/
theorem elDividendoQueSeEntregaAOtraEntidad_noSeDeduce (d : DividendoDelExtranjero)
    (h : d.debeEntregarseAOtraEntidad = true) : d.deduccion = 0 := by
  unfold DividendoDelExtranjero.deduccion DividendoDelExtranjero.cumpleLosRequisitos
  simp [h]

/-- [LIS 32.1] El dividendo cuya cuantía no se incluye en la base imponible no da derecho a la
deducción. -/
theorem elDividendoNoIncluidoEnLaBase_noSeDeduce (d : DividendoDelExtranjero)
    (h : d.seIncluyeEnLaBaseImponible = false) : d.deduccion = 0 := by
  unfold DividendoDelExtranjero.deduccion DividendoDelExtranjero.cumpleLosRequisitos
  simp [h]

/-- [LIS 32.4] El límite conjunto reduce el dividendo en un 5 por ciento en concepto de gastos de
gestión cuando no concurren las circunstancias del art. 21.11. -/
theorem elLimiteConjunto_reduceEnElCincoPorCiento (dividendos : Centimos) (tipo : PuntosBasicos) :
    limiteConjuntoDeLaDobleImposicionEconomica dividendos tipo false =
      aplicarTipo (aplicarPorcentaje dividendos 95) tipo := rfl

/-- [LIS 32.4] Concurriendo las circunstancias del art. 21.11 no se practica la reducción del 5 por
ciento por gastos de gestión. -/
theorem conElArt21_11_noSeReduceElDividendo (dividendos : Centimos) (tipo : PuntosBasicos) :
    limiteConjuntoDeLaDobleImposicionEconomica dividendos tipo true = aplicarTipo dividendos tipo := rfl

/-! ## Las bonificaciones (arts. 33 y 34) -/

/-- [LIS 33.1, párrafo 2.º] Sujetos que pueden aplicar la bonificación por rentas obtenidas en Ceuta
o Melilla. -/
inductive FormaDeOperarEnCeutaOMelilla where
  /-- [LIS 33.1.a)] Entidad española domiciliada fiscalmente en Ceuta o Melilla. -/
  | entidadEspanolaDomiciliadaAlli
  /-- [LIS 33.1.b)] Entidad española domiciliada fuera que opera mediante establecimiento o
  sucursal. -/
  | entidadEspanolaConEstablecimientoOSucursal
  /-- [LIS 33.1.c)] Entidad extranjera no residente que opera mediante establecimiento
  permanente. -/
  | entidadExtranjeraConEstablecimientoPermanente
  deriving Repr, DecidableEq

/-- [LIS 33.1] Porcentaje de la bonificación por rentas obtenidas en Ceuta o Melilla para los
períodos impositivos iniciados antes de 2026, que la redacción vigente sustituyó: la cifra no forma
parte del texto consolidado y se recibe como parámetro. -/
def bonificacionAnteriorA2026 : PuntosBasicos := 5000

/-- [LIS 33.1] Porcentaje de la bonificación por rentas obtenidas en Ceuta o Melilla según el año de
inicio del período impositivo: el 60 por ciento desde 2026 y el anterior como parámetro. -/
def porcentajeDeLaBonificacionDeCeutaYMelilla (anioDeInicioDelPeriodo : Nat) : PuntosBasicos :=
  if 2026 ≤ anioDeInicioDelPeriodo then 6000 else bonificacionAnteriorA2026

/-- [LIS 33.1 y 33.2] Datos de la entidad que opera en Ceuta o Melilla. -/
structure EntidadEnCeutaOMelilla where
  /-- [LIS 33.1] Forma de operar en Ceuta o Melilla. -/
  formaDeOperar : FormaDeOperarEnCeutaOMelilla := .entidadEspanolaDomiciliadaAlli
  /-- [LIS 33.1] Opera efectiva y materialmente en Ceuta o Melilla. -/
  operaEfectivaYMaterialmente : Bool := true
  /-- [LIS 33.2] Las rentas corresponden a actividades que determinan allí el cierre de un ciclo
  mercantil con resultados económicos. -/
  cierraUnCicloMercantil : Bool := true
  /-- [LIS 33.2, párrafo 2.º] Se trata de arrendamiento de inmuebles situados en Ceuta o Melilla. -/
  esArrendamientoDeInmueblesSituadosAlli : Bool := false
  /-- [LIS 33.2, párrafo 3.º] Se trata de operaciones aisladas de extracción, fabricación, compra,
  transporte, entrada y salida de géneros o efectos. -/
  esOperacionAislada : Bool := false
  /-- [LIS 33.3] Posee un lugar fijo de negocios en Ceuta o Melilla. -/
  tieneLugarFijoDeNegocios : Bool := true
  /-- [LIS 33.3] Personas empleadas con contrato laboral y a jornada completa que ejercen sus
  funciones en Ceuta o Melilla, computadas a nivel del grupo. -/
  personasEmpleadasAJornadaCompleta : Nat := 0
  /-- [LIS 33.3] Períodos impositivos transcurridos desde el establecimiento del lugar fijo de
  negocios. -/
  periodosDesdeElEstablecimientoDelLugarFijo : Nat := 3
  /-- [LIS 33.3] Rentas obtenidas en Ceuta o Melilla. -/
  rentasObtenidasAlli : Centimos := 0
  /-- [LIS 33.3, párrafo 4.º] Rentas del comercio al por mayor organizado, dirigido, contratado y
  facturado a través de un lugar fijo de negocios situado allí. -/
  derivaDeComercioAlPorMayorOrganizadoAlli : Bool := false
  /-- [LIS 33.6] Años operando efectiva y materialmente en Ceuta o Melilla. -/
  aniosOperandoEfectivaYMaterialmente : Nat := 0
  /-- [LIS 33.6] Al menos la mitad de sus activos están situados en Ceuta o Melilla. -/
  laMitadDeLosActivosEstaAlli : Bool := false
  /-- [LIS 33.6] Las rentas obtenidas fuera proceden del arrendamiento de bienes inmuebles situados
  fuera de Ceuta y Melilla. -/
  procedeDeArrendamientoDeInmueblesFuera : Bool := false
  /-- [LIS 33.6] Rentas obtenidas fuera de Ceuta y Melilla. -/
  rentasObtenidasFuera : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIS 33.3] Importe presumido por persona empleada con contrato laboral y a jornada completa:
60.000 euros, o 120.000 durante los dos primeros períodos desde el establecimiento del lugar fijo de
negocios. -/
def EntidadEnCeutaOMelilla.importePresuntoPorPersonaEmpleada (e : EntidadEnCeutaOMelilla) : Centimos :=
  if e.periodosDesdeElEstablecimientoDelLugarFijo < 2 then euros 120000 else euros 60000

/-- [LIS 33.3] Límite máximo total de la presunción: 1.200.000 euros, o 2.400.000 durante los dos
primeros períodos. -/
def EntidadEnCeutaOMelilla.topeTotalDeLaPresuncion (e : EntidadEnCeutaOMelilla) : Centimos :=
  if e.periodosDesdeElEstablecimientoDelLugarFijo < 2 then euros 2400000 else euros 1200000

/-- [LIS 33.3] Rentas que se presumen obtenidas en Ceuta o Melilla por el lugar fijo de negocios y
las personas empleadas, con el doble límite del importe por persona y del total. -/
def EntidadEnCeutaOMelilla.rentasPresuntas (e : EntidadEnCeutaOMelilla) : Centimos :=
  minCentimos
    (minCentimos (e.personasEmpleadasAJornadaCompleta * e.importePresuntoPorPersonaEmpleada)
      e.topeTotalDeLaPresuncion)
    e.rentasObtenidasAlli

/-- [LIS 33.2 y 33.3] Rentas que se entienden obtenidas en Ceuta o Melilla: las que cierran allí un
ciclo mercantil —o proceden del arrendamiento de inmuebles situados allí— y, en su defecto, las
presuntas por el lugar fijo de negocios; las operaciones aisladas no lo determinan. -/
def EntidadEnCeutaOMelilla.rentasObtenidasEnCeutaOMelilla (e : EntidadEnCeutaOMelilla) : Centimos :=
  if e.esOperacionAislada then 0
  else if e.cierraUnCicloMercantil || e.esArrendamientoDeInmueblesSituadosAlli ||
      e.derivaDeComercioAlPorMayorOrganizadoAlli then e.rentasObtenidasAlli
  else if e.tieneLugarFijoDeNegocios then minCentimos e.rentasPresuntas e.rentasObtenidasAlli
  else 0

/-- [LIS 33.1] ¿Opera la entidad efectiva y materialmente en Ceuta o Melilla? -/
def EntidadEnCeutaOMelilla.cumpleLosRequisitosSubjetivos (e : EntidadEnCeutaOMelilla) : Bool :=
  e.operaEfectivaYMaterialmente

/-- [LIS 33.1] Bonificación por rentas obtenidas en Ceuta o Melilla: el porcentaje del artículo
aplicado a la parte de cuota íntegra que corresponde a esas rentas. -/
def bonificacionPorRentasDeCeutaYMelilla (e : EntidadEnCeutaOMelilla) (tipo : PuntosBasicos)
    (anioDeInicioDelPeriodo : Nat) : Centimos :=
  if e.cumpleLosRequisitosSubjetivos then
    aplicarPuntosBasicos (aplicarTipo (e.rentasObtenidasEnCeutaOMelilla) tipo)
      (porcentajeDeLaBonificacionDeCeutaYMelilla anioDeInicioDelPeriodo)
  else 0

/-- [LIS 33.4] Rentas imputables a Ceuta o Melilla por las entidades pesqueras: el 20 por ciento a la
sede de dirección efectiva, el 40 en proporción a los desembarcos de capturas y el 40 restante en
proporción al valor contable de los buques matriculados allí, que acrece el de los desembarcos si la
sede no está en Ceuta o Melilla. Las exportaciones se imputan al territorio de la sede y por eso no
entran en ninguna de las dos proporciones, que llegan como datos. -/
def rentaImputableDeEntidadPesquera (rentaTotal : Centimos) (sedeDeDireccionEfectivaAlli : Bool)
    (proporcionDeDesembarcos : Porcentaje) (proporcionDeBuquesMatriculadosAlli : Porcentaje) : Centimos :=
  aplicarPorcentaje rentaTotal 20 +
    aplicarPorcentaje rentaTotal
      (if sedeDeDireccionEfectivaAlli then 40 * proporcionDeDesembarcos / 100
        else 80 * proporcionDeDesembarcos / 100) +
      (if sedeDeDireccionEfectivaAlli then aplicarPorcentaje rentaTotal
          (40 * proporcionDeBuquesMatriculadosAlli / 100)
        else 0)

/-- [LIS 33.6] ¿Puede la entidad aplicar la bonificación a las rentas obtenidas fuera de Ceuta y
Melilla? Exige tres años operando allí, que al menos la mitad de sus activos esté situada allí y que
las rentas no procedan del arrendamiento de inmuebles de fuera. -/
def EntidadEnCeutaOMelilla.puedeBonificarRentasObtenidasFuera (e : EntidadEnCeutaOMelilla) : Bool :=
  3 ≤ e.aniosOperandoEfectivaYMaterialmente && e.laMitadDeLosActivosEstaAlli &&
    !e.procedeDeArrendamientoDeInmueblesFuera

/-- [LIS 33.6] Rentas con derecho a bonificación, incluidas las obtenidas fuera cuando se cumple el
apartado 6; el importe máximo es el de las rentas obtenidas en Ceuta o Melilla. -/
def EntidadEnCeutaOMelilla.rentasConDerechoABonificacion (e : EntidadEnCeutaOMelilla) : Centimos :=
  if e.puedeBonificarRentasObtenidasFuera then
    minCentimos (e.rentasObtenidasEnCeutaOMelilla + e.rentasObtenidasFuera) e.rentasObtenidasAlli
  else e.rentasObtenidasEnCeutaOMelilla

example : porcentajeDeLaBonificacionDeCeutaYMelilla 2026 = 6000 := by decide
example : porcentajeDeLaBonificacionDeCeutaYMelilla 2025 = bonificacionAnteriorA2026 := by decide
example : EntidadEnCeutaOMelilla.rentasPresuntas
    { personasEmpleadasAJornadaCompleta := 10, periodosDesdeElEstablecimientoDelLugarFijo := 5,
      rentasObtenidasAlli := euros 1000000 } = euros 600000 := by decide
example : EntidadEnCeutaOMelilla.rentasPresuntas
    { personasEmpleadasAJornadaCompleta := 30, periodosDesdeElEstablecimientoDelLugarFijo := 5,
      rentasObtenidasAlli := euros 3000000 } = euros 1200000 := by decide
example : EntidadEnCeutaOMelilla.rentasPresuntas
    { personasEmpleadasAJornadaCompleta := 10, periodosDesdeElEstablecimientoDelLugarFijo := 1,
      rentasObtenidasAlli := euros 3000000 } = euros 1200000 := by decide
example : EntidadEnCeutaOMelilla.rentasObtenidasEnCeutaOMelilla
    { personasEmpleadasAJornadaCompleta := 0, cierraUnCicloMercantil := false,
      rentasObtenidasAlli := euros 1000000 } = 0 := by decide
example : EntidadEnCeutaOMelilla.rentasObtenidasEnCeutaOMelilla
    { esArrendamientoDeInmueblesSituadosAlli := true, rentasObtenidasAlli := euros 1000 } =
      euros 1000 := by decide
example : EntidadEnCeutaOMelilla.rentasObtenidasEnCeutaOMelilla
    { esOperacionAislada := true, rentasObtenidasAlli := euros 1000 } = 0 := by decide
example : bonificacionPorRentasDeCeutaYMelilla
    { rentasObtenidasAlli := euros 1000 } 2500 2026 = euros 150 := by decide
example : bonificacionPorRentasDeCeutaYMelilla
    { rentasObtenidasAlli := euros 1000, operaEfectivaYMaterialmente := false } 2500 2026 = 0 := by
  decide
example : rentaImputableDeEntidadPesquera (euros 1000000) true 50 50 = euros 600000 := by decide
example : rentaImputableDeEntidadPesquera (euros 1000000) true 50 100 = euros 800000 := by decide
example : rentaImputableDeEntidadPesquera (euros 1000000) false 50 100 = euros 600000 := by decide
example : EntidadEnCeutaOMelilla.puedeBonificarRentasObtenidasFuera
    { aniosOperandoEfectivaYMaterialmente := 2, laMitadDeLosActivosEstaAlli := true } = false := by
  decide
example : EntidadEnCeutaOMelilla.puedeBonificarRentasObtenidasFuera
    { aniosOperandoEfectivaYMaterialmente := 3, laMitadDeLosActivosEstaAlli := true } = true := by
  decide

/-- [LIS 33.1] La bonificación de Ceuta y Melilla es del 60 por ciento para los períodos iniciados a
partir de 2026. -/
theorem laBonificacionDeCeutaYMelilla_esDelSesentaPorCiento (anio : Nat) (h : 2026 ≤ anio) :
    porcentajeDeLaBonificacionDeCeutaYMelilla anio = 6000 := by
  unfold porcentajeDeLaBonificacionDeCeutaYMelilla
  exact ite_eq_left (by simp [h])

/-- [LIS 33.1] Sin operar efectiva y materialmente en Ceuta o Melilla no hay bonificación. -/
theorem sinOperarEfectivaYMaterialmente_noHayBonificacion (e : EntidadEnCeutaOMelilla)
    (tipo : PuntosBasicos) (anio : Nat) (h : e.operaEfectivaYMaterialmente = false) :
    bonificacionPorRentasDeCeutaYMelilla e tipo anio = 0 := by
  unfold bonificacionPorRentasDeCeutaYMelilla EntidadEnCeutaOMelilla.cumpleLosRequisitosSubjetivos
  exact ite_eq_right (by simp [h])

/-- [LIS 33.2, párrafo 3.º] Las operaciones aisladas no determinan rentas obtenidas en Ceuta o
Melilla y, por tanto, no se bonifican. -/
theorem lasOperacionesAisladas_no_seBonifican (e : EntidadEnCeutaOMelilla)
    (h : e.esOperacionAislada = true) : e.rentasObtenidasEnCeutaOMelilla = 0 := by
  unfold EntidadEnCeutaOMelilla.rentasObtenidasEnCeutaOMelilla
  exact ite_eq_left (by simp [h])

/-- [LIS 33.3] La presunción no supera el límite máximo total de 1.200.000 euros —2.400.000 en los
dos primeros períodos—. -/
theorem laPresuncion_noSuperaElTopeTotal (e : EntidadEnCeutaOMelilla) :
    e.rentasPresuntas ≤ e.topeTotalDeLaPresuncion := by
  unfold EntidadEnCeutaOMelilla.rentasPresuntas
  exact Nat.le_trans (minCentimos_le_izq _ _) (minCentimos_le_der _ _)

/-- [LIS 33.3] En los dos primeros períodos el importe por persona empleada y el tope total se
duplican. -/
theorem enLosDosPrimerosPeriodos_seDuplicaLaPresuncion :
    EntidadEnCeutaOMelilla.importePresuntoPorPersonaEmpleada
        { periodosDesdeElEstablecimientoDelLugarFijo := 1 } = 2 * (euros 60000) ∧
      EntidadEnCeutaOMelilla.topeTotalDeLaPresuncion
        { periodosDesdeElEstablecimientoDelLugarFijo := 1 } = 2 * (euros 1200000) := by
  decide

/-- [LIS 33.6] La extensión de la bonificación a las rentas obtenidas fuera exige tres años
operando en Ceuta o Melilla. -/
theorem laExtension_aLasRentasDeFuera_exigeTresAnios (e : EntidadEnCeutaOMelilla)
    (h : e.aniosOperandoEfectivaYMaterialmente < 3) :
    e.puedeBonificarRentasObtenidasFuera = false := by
  unfold EntidadEnCeutaOMelilla.puedeBonificarRentasObtenidasFuera
  simp [Nat.not_le.mpr h]

/-- [LIS 34] Bonificación por prestación de servicios públicos locales: el 99 por ciento de la parte
de cuota íntegra correspondiente a las rentas de esos servicios, salvo que se exploten por el sistema
de empresa mixta o de capital íntegramente privado. -/
def bonificacionPorServiciosPublicosLocales (cuotaIntegraCorrespondiente : Centimos)
    (seExplotaPorEmpresaMixtaOCapitalIntegramentePrivado : Bool) : Centimos :=
  if seExplotaPorEmpresaMixtaOCapitalIntegramentePrivado then 0
  else aplicarPuntosBasicos cuotaIntegraCorrespondiente 9900

example : bonificacionPorServiciosPublicosLocales (euros 1000) false = euros 990 := by decide
example : bonificacionPorServiciosPublicosLocales (euros 1000) true = 0 := by decide

/-- [LIS 34] La bonificación del 99 por ciento no puede superar la cuota íntegra correspondiente a
las rentas de los servicios. -/
theorem laBonificacionDeServiciosLocales_noSuperaLaCuotaIntegra (c : Centimos) (b : Bool) :
    bonificacionPorServiciosPublicosLocales c b ≤ c := by
  unfold bonificacionPorServiciosPublicosLocales
  split
  · exact Nat.zero_le _
  · exact aplicarPuntosBasicos_le_importe c 9900 (by decide)

/-- [LIS 34] La explotación por empresa mixta o de capital íntegramente privado excluye la
bonificación de los servicios públicos locales. -/
theorem laEmpresaMixta_noTieneBonificacion (c : Centimos) :
    bonificacionPorServiciosPublicosLocales c true = 0 := by
  unfold bonificacionPorServiciosPublicosLocales
  exact ite_eq_left (by simp)
/-! ## La deducción por investigación, desarrollo e innovación tecnológica (art. 35) -/

/-- [LIS 35.1 y 35.2] Datos de las actividades de investigación y desarrollo. -/
structure ActividadDeID where
  /-- [LIS 35.1.b)] Gastos de investigación y desarrollo del período, individualizados por
  proyectos. -/
  gastosDelPeriodo : Centimos := 0
  /-- [LIS 35.1.c).1.º] Media de los gastos de los dos años anteriores, que separa el 25 del 42 por
  ciento. -/
  mediaDeLosDosAniosAnteriores : Centimos := 0
  /-- [LIS 35.1.c).1.º, párrafo 2.º] Gastos de personal correspondientes a investigadores
  cualificados adscritos en exclusiva a actividades de investigación y desarrollo. -/
  gastosDePersonalInvestigadorExclusivo : Centimos := 0
  /-- [LIS 35.1.c).2.º] Inversiones en elementos de inmovilizado material e intangible, excluidos
  edificios y terrenos, afectos exclusivamente a las actividades. -/
  inversionesEnInmovilizadoAfecto : Centimos := 0
  /-- [LIS 35.1.b)] Subvenciones recibidas para el fomento de las actividades e imputables como
  ingreso en el período impositivo. -/
  subvencionesImputablesAlPeriodo : Centimos := 0
  /-- [LIS 35.3] La actividad incurre en alguno de los supuestos que el apartado 3 excluye. -/
  esActividadExcluida : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 35.1.b)] Base de la deducción por gastos: los gastos del período minorados en las
subvenciones. -/
def ActividadDeID.baseDeLosGastos (a : ActividadDeID) : Centimos :=
  restarTruncado a.gastosDelPeriodo a.subvencionesImputablesAlPeriodo

/-- [LIS 35.1.c).1.º] Parte de la base que no supera la media de los dos años anteriores: la que
tributa al 25 por ciento. -/
def ActividadDeID.gastosHastaLaMedia (a : ActividadDeID) : Centimos :=
  minCentimos a.baseDeLosGastos a.mediaDeLosDosAniosAnteriores

/-- [LIS 35.1.c).1.º] Exceso de la base sobre la media de los dos años anteriores: la que tributa al
42 por ciento. -/
def ActividadDeID.gastosQueExcedenLaMedia (a : ActividadDeID) : Centimos :=
  a.baseDeLosGastos - a.mediaDeLosDosAniosAnteriores

/-- [LIS 35.1.c).1.º] Deducción por gastos: el 25 por ciento hasta la media y el 42 por ciento sobre
el exceso. -/
def ActividadDeID.deduccionPorGastos (a : ActividadDeID) : Centimos :=
  if a.esActividadExcluida then 0
  else aplicarPorcentaje a.gastosHastaLaMedia 25 + aplicarPorcentaje a.gastosQueExcedenLaMedia 42

/-- [LIS 35.1.c).1.º, párrafo 2.º] Deducción adicional del 17 por ciento de los gastos de personal de
los investigadores cualificados adscritos en exclusiva. -/
def ActividadDeID.deduccionPorPersonalInvestigador (a : ActividadDeID) : Centimos :=
  if a.esActividadExcluida then 0 else aplicarPorcentaje a.gastosDePersonalInvestigadorExclusivo 17

/-- [LIS 35.1.c).2.º] Deducción del 8 por ciento de las inversiones en inmovilizado afecto
exclusivamente. -/
def ActividadDeID.deduccionPorInversiones (a : ActividadDeID) : Centimos :=
  if a.esActividadExcluida then 0 else aplicarPorcentaje a.inversionesEnInmovilizadoAfecto 8

/-- [LIS 35.1] Deducción por actividades de investigación y desarrollo. -/
def ActividadDeID.deduccion (a : ActividadDeID) : Centimos :=
  a.deduccionPorGastos + a.deduccionPorPersonalInvestigador + a.deduccionPorInversiones

/-- [LIS 35.3] Actividades que no se consideran de investigación y desarrollo ni de innovación
tecnológica. -/
inductive ExclusionDelArt35_3 where
  /-- [LIS 35.3.a)] Actividades que no impliquen una novedad científica o tecnológica
  significativa. -/
  | sinNovedadCientificaOTecnologica
  /-- [LIS 35.3.b)] Actividades de producción industrial, provisión de servicios o distribución de
  bienes y servicios. -/
  | produccionIndustrialYDistribucion
  /-- [LIS 35.3.c)] Exploración, sondeo o prospección de minerales e hidrocarburos. -/
  | exploracionDeMineralesEHidrocarburos
  deriving Repr, DecidableEq

/-- [LIS 35.3] ¿Excluye la actividad la consideración como investigación, desarrollo o innovación? -/
def ExclusionDelArt35_3.excluye : ExclusionDelArt35_3 → Bool
  | .sinNovedadCientificaOTecnologica => true
  | .produccionIndustrialYDistribucion => true
  | .exploracionDeMineralesEHidrocarburos => true

/-- [LIS 35.4] Vías de aplicación e interpretación de la deducción: el informe motivado del
Ministerio, la consulta y el acuerdo previo de valoración. -/
inductive ViaDeCalificacion where
  /-- [LIS 35.4] Sin informe ni consulta: la calificación se discute en la comprobación. -/
  | sinInforme
  /-- [LIS 35.4.a)] Informe motivado del Ministerio de Economía y Competitividad o de un organismo
  adscrito. -/
  | informeMotivado
  /-- [LIS 35.4.b)] Consulta sobre la interpretación y aplicación de la deducción. -/
  | consultaTributaria
  /-- [LIS 35.4.c)] Acuerdo previo de valoración de los gastos e inversiones. -/
  | acuerdoPrevioDeValoracion
  deriving Repr, DecidableEq

/-- [LIS 35.4] ¿Vincula la vía a la Administración tributaria? El informe motivado, la contestación
a la consulta y el acuerdo previo de valoración tienen carácter vinculante; la ausencia de informe,
no. -/
def ViaDeCalificacion.esVinculanteParaLaAdministracion : ViaDeCalificacion → Bool
  | .sinInforme => false
  | .informeMotivado => true
  | .consultaTributaria => true
  | .acuerdoPrevioDeValoracion => true

/-- [LIS 35.2.c)] Datos de las actividades de innovación tecnológica. -/
structure ActividadDeInnovacion where
  /-- [LIS 35.2.b)] Gastos del período en actividades de innovación tecnológica. -/
  gastosDelPeriodo : Centimos := 0
  /-- [LIS 35.2.b)] Subvenciones recibidas para el fomento de las actividades. -/
  subvencionesImputablesAlPeriodo : Centimos := 0
  /-- [LIS 35.2.c), párrafo 2.º] Es uno de los dos primeros períodos en que se efectúan gastos que
  integran la base. -/
  esDeLosDosPrimerosPeriodos : Bool := false
  /-- [LIS 35.2.c), párrafo 2.º] Incremento porcentual de los gastos respecto del período
  impositivo anterior. -/
  incrementoRespectoAlPeriodoAnterior : Porcentaje := 0
  /-- [LIS 35.2.c), párrafo 3.º] Media de los gastos de los dos períodos inmediatamente
  anteriores. -/
  mediaDeLosDosPeriodosAnteriores : Centimos := 0
  /-- [LIS 35.2.a).3.º] Adquisición de tecnología avanzada en forma de patentes, licencias,
  «know-how» y diseños. -/
  adquisicionDeTecnologiaAvanzada : Centimos := 0
  /-- [LIS 35.3] La actividad incurre en alguno de los supuestos que el apartado 3 excluye. -/
  esActividadExcluida : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 35.2.b)] Base de la deducción por innovación tecnológica: los gastos del período minorados
en las subvenciones. -/
def ActividadDeInnovacion.baseDeLosGastos (a : ActividadDeInnovacion) : Centimos :=
  restarTruncado a.gastosDelPeriodo a.subvencionesImputablesAlPeriodo

/-- [LIS 35.2.c), párrafo 2.º] ¿Se incrementan los gastos al menos un 20 por ciento respecto del
período impositivo anterior? -/
def ActividadDeInnovacion.seIncrementaAlMenosUnVeintePorCiento (a : ActividadDeInnovacion) : Bool :=
  20 ≤ a.incrementoRespectoAlPeriodoAnterior

/-- [LIS 35.2.c)] Porcentaje de la deducción por innovación tecnológica: el 12 por ciento, elevado al
15 en los dos primeros períodos, cuando los gastos se incrementan al menos un 20 por ciento y cuando
no son inferiores a la media de los dos períodos anteriores. -/
def ActividadDeInnovacion.porcentajeDeDeduccion (a : ActividadDeInnovacion) : Porcentaje :=
  if a.esDeLosDosPrimerosPeriodos || a.seIncrementaAlMenosUnVeintePorCiento ||
      a.mediaDeLosDosPeriodosAnteriores ≤ a.baseDeLosGastos then 15
  else 12

/-- [LIS 35.2.a).3.º] Límite de la base correspondiente a la adquisición de tecnología avanzada: 1
millón de euros. -/
def limiteDeLaAdquisicionDeTecnologiaAvanzada : Centimos := euros 1000000

/-- [LIS 35.2.c)] Deducción por los gastos de innovación tecnológica. -/
def ActividadDeInnovacion.deduccionPorGastos (a : ActividadDeInnovacion) : Centimos :=
  if a.esActividadExcluida then 0
  else aplicarPorcentaje a.baseDeLosGastos a.porcentajeDeDeduccion

/-- [LIS 35.2.a).3.º y 35.2.c)] Deducción por la adquisición de tecnología avanzada, con la base
limitada a 1 millón de euros. -/
def ActividadDeInnovacion.deduccionPorAdquisicionDeTecnologia (a : ActividadDeInnovacion) : Centimos :=
  if a.esActividadExcluida then 0
  else aplicarPorcentaje
    (minCentimos a.adquisicionDeTecnologiaAvanzada limiteDeLaAdquisicionDeTecnologiaAvanzada)
    a.porcentajeDeDeduccion

/-- [LIS 35.2] Deducción por actividades de innovación tecnológica. -/
def ActividadDeInnovacion.deduccion (a : ActividadDeInnovacion) : Centimos :=
  a.deduccionPorGastos + a.deduccionPorAdquisicionDeTecnologia

example : ActividadDeID.deduccionPorGastos
    { gastosDelPeriodo := euros 100000, mediaDeLosDosAniosAnteriores := euros 100000 } = euros 25000 := by
  decide
example : ActividadDeID.deduccionPorGastos
    { gastosDelPeriodo := euros 200000, mediaDeLosDosAniosAnteriores := euros 100000 } = euros 67000 := by
  decide
example : ActividadDeID.deduccionPorGastos
    { gastosDelPeriodo := euros 200000, mediaDeLosDosAniosAnteriores := euros 100000,
      subvencionesImputablesAlPeriodo := euros 50000 } = euros 46000 := by decide
example : ActividadDeID.deduccionPorPersonalInvestigador
    { gastosDePersonalInvestigadorExclusivo := euros 100000 } = euros 17000 := by decide
example : ActividadDeID.deduccionPorInversiones
    { inversionesEnInmovilizadoAfecto := euros 100000 } = euros 8000 := by decide
example : ActividadDeID.deduccion
    { gastosDelPeriodo := euros 100000, mediaDeLosDosAniosAnteriores := euros 100000,
      gastosDePersonalInvestigadorExclusivo := euros 100000,
      inversionesEnInmovilizadoAfecto := euros 100000 } = euros 50000 := by decide
example : ActividadDeID.deduccion
    { gastosDelPeriodo := euros 100000, mediaDeLosDosAniosAnteriores := euros 100000,
      gastosDePersonalInvestigadorExclusivo := euros 100000,
      inversionesEnInmovilizadoAfecto := euros 100000, esActividadExcluida := true } = 0 := by decide
example : ActividadDeInnovacion.deduccionPorGastos
    { gastosDelPeriodo := euros 100000, mediaDeLosDosPeriodosAnteriores := euros 200000 } = euros 12000 := by
  decide
example : ActividadDeInnovacion.deduccionPorGastos
    { gastosDelPeriodo := euros 100000, esDeLosDosPrimerosPeriodos := true } = euros 15000 := by decide
example : ActividadDeInnovacion.deduccionPorGastos
    { gastosDelPeriodo := euros 100000, incrementoRespectoAlPeriodoAnterior := 25 } = euros 15000 := by
  decide
example : ActividadDeInnovacion.deduccionPorGastos
    { gastosDelPeriodo := euros 100000, mediaDeLosDosPeriodosAnteriores := euros 100000 } = euros 15000 := by
  decide
example : ActividadDeInnovacion.deduccionPorAdquisicionDeTecnologia
    { adquisicionDeTecnologiaAvanzada := euros 2000000,
      mediaDeLosDosPeriodosAnteriores := euros 2000000 } = euros 120000 := by decide
example : ActividadDeInnovacion.deduccionPorAdquisicionDeTecnologia
    { adquisicionDeTecnologiaAvanzada := euros 2000000 } = euros 150000 := by decide
example : ExclusionDelArt35_3.exploracionDeMineralesEHidrocarburos.excluye = true := by decide
example : ViaDeCalificacion.informeMotivado.esVinculanteParaLaAdministracion = true := by decide
example : ViaDeCalificacion.sinInforme.esVinculanteParaLaAdministracion = false := by decide

/-- [LIS 35.1.c).1.º] Si los gastos del período no superan la media de los dos años anteriores, no hay
exceso que aplicar al 42 por ciento. -/
theorem sinIncrementoRespectoALaMedia_noHayExceso (a : ActividadDeID)
    (h : a.baseDeLosGastos ≤ a.mediaDeLosDosAniosAnteriores) : a.gastosQueExcedenLaMedia = 0 := by
  unfold ActividadDeID.gastosQueExcedenLaMedia
  exact Nat.sub_eq_zero_of_le h

/-- [LIS 35.1.c).1.º] Si los gastos superan la media, el exceso es la diferencia entre la base y la
media. -/
theorem elExcesoVaAlCuarentaYDos (a : ActividadDeID)
    (h : a.mediaDeLosDosAniosAnteriores < a.baseDeLosGastos) :
    a.gastosHastaLaMedia = a.mediaDeLosDosAniosAnteriores ∧
      a.gastosQueExcedenLaMedia = a.baseDeLosGastos - a.mediaDeLosDosAniosAnteriores := by
  constructor
  · unfold ActividadDeID.gastosHastaLaMedia
    exact ite_eq_right (Nat.not_le.mpr h)
  · rfl

/-- [LIS 35.3] Una actividad excluida no da derecho a ninguna de las tres deducciones del art. 35. -/
theorem laActividadExcluida_noDeduce (a : ActividadDeID) (h : a.esActividadExcluida = true) :
    a.deduccion = 0 := by
  unfold ActividadDeID.deduccion ActividadDeID.deduccionPorGastos
    ActividadDeID.deduccionPorPersonalInvestigador ActividadDeID.deduccionPorInversiones
  simp [h]

/-- [LIS 35.2.a).3.º] La base de la deducción por adquisición de tecnología avanzada no supera el
millón de euros. -/
theorem laAdquisicionDeTecnologia_seLimitaAUnMillon (a : ActividadDeInnovacion) :
    minCentimos a.adquisicionDeTecnologiaAvanzada limiteDeLaAdquisicionDeTecnologiaAvanzada ≤
      euros 1000000 :=
  minCentimos_le_der _ _

/-- [LIS 35.2.c)] El porcentaje de la deducción por innovación tecnológica es el 12 o el 15 por
ciento, nunca otro. -/
theorem elPorcentajeDeInnovacion_esDoce_oQuince (a : ActividadDeInnovacion) :
    a.porcentajeDeDeduccion = 12 ∨ a.porcentajeDeDeduccion = 15 := by
  unfold ActividadDeInnovacion.porcentajeDeDeduccion
  split
  · exact Or.inr rfl
  · exact Or.inl rfl

/-- [LIS 35.4] El informe motivado vincula a la Administración y su ausencia no. -/
theorem elInformeMotivado_vinculaALaAdministracion :
    ViaDeCalificacion.informeMotivado.esVinculanteParaLaAdministracion = true ∧
      ViaDeCalificacion.sinInforme.esVinculanteParaLaAdministracion = false := by
  decide

/-- [LIS 35.3] Las tres actividades del apartado 3 quedan excluidas de la consideración como
investigación, desarrollo o innovación. -/
theorem lasTresExclusiones_del35_3_excluyen :
    ExclusionDelArt35_3.sinNovedadCientificaOTecnologica.excluye = true ∧
      ExclusionDelArt35_3.produccionIndustrialYDistribucion.excluye = true ∧
        ExclusionDelArt35_3.exploracionDeMineralesEHidrocarburos.excluye = true := by
  decide

/-! ## Las producciones cinematográficas y los espectáculos en vivo (art. 36) -/

/-- [LIS 36.1] Producción española de largometraje, cortometraje cinematográfico o serie
audiovisual. -/
structure ProduccionEspanola where
  /-- [LIS 36.1, párrafo 2.º] Coste total de la producción. -/
  costeTotalDeLaProduccion : Centimos := 0
  /-- [LIS 36.1, párrafo 2.º] Gastos para la obtención de copias y de publicidad y promoción a cargo
  del productor. -/
  gastosDeCopiasPublicidadYPromocion : Centimos := 0
  /-- [LIS 36.1, párrafo 3.º] Gastos realizados en territorio español. -/
  gastosEnTerritorioEspanol : Centimos := 0
  /-- [LIS 36.1, párrafo 6.º] Subvenciones recibidas para financiar las inversiones. -/
  subvenciones : Centimos := 0
  /-- [LIS 36.1, párrafo 4.º] Es una serie audiovisual: la deducción se determina por episodio. -/
  esSerieAudiovisual : Bool := false
  /-- [LIS 36.1, párrafo 4.º] Episodios producidos. -/
  episodiosProducidos : Nat := 1
  /-- [LIS 36.1, párrafo 4.º] Porcentaje de participación del coproductor. -/
  porcentajeDeParticipacion : PuntosBasicos := 10000
  /-- [LIS 36.1.a')] Certificado de nacionalidad de la producción. -/
  certificadoDeNacionalidad : Bool := true
  /-- [LIS 36.1.a')] Certificado que acredita el carácter cultural. -/
  certificadoCultural : Bool := true
  /-- [LIS 36.1.b')] Copia nueva y en perfecto estado entregada a la Filmoteca. -/
  copiaEnLaFilmoteca : Bool := true
  deriving Repr, DecidableEq

/-- [LIS 36.1, párrafo 2.º] Gastos de copias, publicidad y promoción, con el límite del 40 por
ciento del coste de producción. -/
def ProduccionEspanola.gastosDeCopiasConLimite (p : ProduccionEspanola) : Centimos :=
  minCentimos p.gastosDeCopiasPublicidadYPromocion (aplicarPorcentaje p.costeTotalDeLaProduccion 40)

/-- [LIS 36.1, párrafos 2.º y 6.º] Base de la deducción: el coste total de la producción más los
gastos de copias, publicidad y promoción, minorada en las subvenciones. -/
def ProduccionEspanola.base (p : ProduccionEspanola) : Centimos :=
  restarTruncado (p.costeTotalDeLaProduccion + p.gastosDeCopiasConLimite) p.subvenciones

/-- [LIS 36.1, párrafo 3.º] Al menos el 50 por ciento de la base ha de corresponderse con gastos
realizados en territorio español. -/
def ProduccionEspanola.cumpleElRequisitoDeGastosEnTerritorioEspanol (p : ProduccionEspanola) : Bool :=
  p.base ≤ 2 * p.gastosEnTerritorioEspanol

/-- [LIS 36.1, párrafo 4.º] Límite de la deducción: 20 millones de euros, o 10 millones por cada
episodio en las series audiovisuales. -/
def ProduccionEspanola.limiteDeLaDeduccion (p : ProduccionEspanola) : Centimos :=
  if p.esSerieAudiovisual then euros 10000000 * p.episodiosProducidos else euros 20000000

/-- [LIS 36.1] Deducción por inversiones en producciones españolas: el 30 por ciento del primer
millón de base y el 25 por ciento del exceso, con el límite de 20 millones de euros —10 por
episodio—, la proporción del coproductor y los requisitos de los certificados y de la copia. -/
def ProduccionEspanola.deduccion (p : ProduccionEspanola) : Centimos :=
  if !p.cumpleElRequisitoDeGastosEnTerritorioEspanol || !p.certificadoDeNacionalidad ||
      !p.certificadoCultural || !p.copiaEnLaFilmoteca then 0
  else
    let deduccion :=
      aplicarPorcentaje (minCentimos p.base (euros 1000000)) 30 +
        aplicarPorcentaje (p.base - minCentimos p.base (euros 1000000)) 25
    minCentimos
      (aplicarPuntosBasicos (minCentimos deduccion p.limiteDeLaDeduccion) p.porcentajeDeParticipacion)
      p.limiteDeLaDeduccion

/-- [LIS 36.2] Producción extranjera ejecutada por un productor registrado en España. -/
structure ProduccionExtranjera where
  /-- [LIS 36.2] Gastos realizados en territorio español directamente relacionados con la
  producción. -/
  gastosRealizadosEnTerritorioEspanol : Centimos := 0
  /-- [LIS 36.2, párrafo 5.º] La producción es de animación: el gasto mínimo es de 200.000 euros. -/
  esDeAnimacion : Bool := false
  /-- [LIS 36.2, párrafo 4.º] Es una serie audiovisual: el límite es por episodio. -/
  esSerieAudiovisual : Bool := false
  /-- [LIS 36.2, párrafo 4.º] Episodios producidos. -/
  episodiosProducidos : Nat := 1
  /-- [LIS 36.2.b)] El productor ejecuta servicios de efectos visuales. -/
  ejecutaServiciosDeEfectosVisuales : Bool := false
  /-- [LIS 36.2.b)] Importe máximo de la ayuda de *minimis* del Reglamento (UE) 1407/2013. -/
  importeMaximoDeMinimis : Option Centimos := none
  /-- [LIS 36.2.a')] Certificado que acredita el carácter cultural o la vinculación con la realidad
  cultural española o europea, que no se exige para la deducción de la letra b). -/
  certificadoCultural : Bool := true
  deriving Repr, DecidableEq

/-- [LIS 36.2, párrafo 4.º] Límite de la deducción por producción extranjera: 20 millones de euros
por producción, o 10 millones por episodio en las series. -/
def ProduccionExtranjera.limiteDeLaDeduccion (p : ProduccionExtranjera) : Centimos :=
  if p.esSerieAudiovisual then euros 10000000 * p.episodiosProducidos else euros 20000000

/-- [LIS 36.2, párrafo 5.º] Gasto mínimo en territorio español: 1 millón de euros, o 200.000 en las
producciones de animación. -/
def ProduccionExtranjera.gastoMinimoEnTerritorioEspanol (p : ProduccionExtranjera) : Centimos :=
  if p.esDeAnimacion then euros 200000 else euros 1000000

/-- [LIS 36.2.b)] Tope de la deducción cuando se ejecutan servicios de efectos visuales: el importe
máximo de la ayuda de *minimis*. -/
def ProduccionExtranjera.topeDeMinimis (p : ProduccionExtranjera) : Centimos :=
  match p.importeMaximoDeMinimis with
  | some t => t
  | none => p.gastosRealizadosEnTerritorioEspanol

/-- [LIS 36.2] Deducción por producción extranjera: el 30 por ciento del primer millón de base y el
25 por ciento del exceso, con el gasto mínimo en territorio español, el límite por producción o
episodio y, para los servicios de efectos visuales con menos de 1 millón de euros de gasto, el 30 por
ciento de la base con el tope de *minimis*. -/
def ProduccionExtranjera.deduccion (p : ProduccionExtranjera) : Centimos :=
  if p.ejecutaServiciosDeEfectosVisuales && p.gastosRealizadosEnTerritorioEspanol < euros 1000000 then
    minCentimos (aplicarPorcentaje p.gastosRealizadosEnTerritorioEspanol 30) p.topeDeMinimis
  else if !p.certificadoCultural then 0
  else if p.gastosRealizadosEnTerritorioEspanol < p.gastoMinimoEnTerritorioEspanol then 0
  else
    let deduccion :=
      aplicarPorcentaje (minCentimos p.gastosRealizadosEnTerritorioEspanol (euros 1000000)) 30 +
        aplicarPorcentaje (p.gastosRealizadosEnTerritorioEspanol -
          minCentimos p.gastosRealizadosEnTerritorioEspanol (euros 1000000)) 25
    minCentimos deduccion p.limiteDeLaDeduccion

/-- [LIS 36.3] Producción y exhibición de espectáculos en vivo de artes escénicas y musicales. -/
structure EspectaculoEnVivo where
  /-- [LIS 36.3] Costes directos de carácter artístico, técnico y promocional. -/
  costesDirectosArtisticosTecnicosYPromocionales : Centimos := 0
  /-- [LIS 36.3, párrafo 6.º] Subvenciones recibidas para financiar los gastos. -/
  subvenciones : Centimos := 0
  /-- [LIS 36.3.a)] Certificado del Instituto Nacional de las Artes Escénicas y de la Música. -/
  certificadoDelInaem : Bool := true
  /-- [LIS 36.3.b)] Destina al menos el 50 por ciento de los beneficios a actividades que dan derecho
  a la deducción. -/
  destinaLaMitadDeLosBeneficiosAActividadesQueDeducen : Bool := true
  deriving Repr, DecidableEq

/-- [LIS 36.3, párrafo 6.º] Base de la deducción por espectáculos en vivo, minorada en las
subvenciones. -/
def EspectaculoEnVivo.base (e : EspectaculoEnVivo) : Centimos :=
  restarTruncado e.costesDirectosArtisticosTecnicosYPromocionales e.subvenciones

/-- [LIS 36.3] Límite de la deducción por espectáculos en vivo: 500.000 euros por contribuyente y
período impositivo. -/
def limiteDeLaDeduccionPorEspectaculos : Centimos := euros 500000

/-- [LIS 36.3] Deducción por espectáculos en vivo: el 20 por ciento de los costes directos, con el
límite de 500.000 euros y el tope conjunto del 80 por ciento de los gastos junto con las
subvenciones. -/
def EspectaculoEnVivo.deduccion (e : EspectaculoEnVivo) : Centimos :=
  if !e.certificadoDelInaem || !e.destinaLaMitadDeLosBeneficiosAActividadesQueDeducen then 0
  else
    minCentimos (minCentimos (aplicarPorcentaje e.base 20) limiteDeLaDeduccionPorEspectaculos)
      (restarTruncado (aplicarPorcentaje e.costesDirectosArtisticosTecnicosYPromocionales 80)
        e.subvenciones)

example : ProduccionEspanola.deduccion
    { costeTotalDeLaProduccion := euros 2000000, gastosEnTerritorioEspanol := euros 1000000 } =
      euros 550000 := by decide
example : ProduccionEspanola.deduccion
    { costeTotalDeLaProduccion := euros 2000000, gastosEnTerritorioEspanol := euros 500 } = 0 := by
  decide
example : ProduccionEspanola.deduccion
    { costeTotalDeLaProduccion := euros 2000000, gastosEnTerritorioEspanol := euros 1000000,
      copiaEnLaFilmoteca := false } = 0 := by decide
example : ProduccionEspanola.deduccion
    { costeTotalDeLaProduccion := euros 20000000, gastosEnTerritorioEspanol := euros 10000000 } =
      euros 5050000 := by decide
example : ProduccionEspanola.deduccion
    { costeTotalDeLaProduccion := euros 100000000, gastosEnTerritorioEspanol := euros 50000000 } =
      euros 20000000 := by decide
example : ProduccionEspanola.deduccion
    { costeTotalDeLaProduccion := euros 100000000, gastosEnTerritorioEspanol := euros 50000000,
      porcentajeDeParticipacion := 5000 } = euros 10000000 := by decide
example : ProduccionEspanola.limiteDeLaDeduccion
    { esSerieAudiovisual := true, episodiosProducidos := 6 } = euros 60000000 := by decide
example : ProduccionExtranjera.deduccion { gastosRealizadosEnTerritorioEspanol := euros 2000000 } =
    euros 550000 := by decide
example : ProduccionExtranjera.deduccion { gastosRealizadosEnTerritorioEspanol := euros 500000 } = 0 := by
  decide
example : ProduccionExtranjera.deduccion
    { gastosRealizadosEnTerritorioEspanol := euros 300000, esDeAnimacion := true } = euros 90000 := by
  decide
example : ProduccionExtranjera.deduccion
    { gastosRealizadosEnTerritorioEspanol := euros 300000, ejecutaServiciosDeEfectosVisuales := true } =
      euros 90000 := by decide
example : ProduccionExtranjera.deduccion
    { gastosRealizadosEnTerritorioEspanol := euros 300000, ejecutaServiciosDeEfectosVisuales := true,
      importeMaximoDeMinimis := some (euros 50000) } = euros 50000 := by decide
example : ProduccionExtranjera.deduccion
    { gastosRealizadosEnTerritorioEspanol := euros 2000000, certificadoCultural := false } = 0 := by decide
example : EspectaculoEnVivo.deduccion
    { costesDirectosArtisticosTecnicosYPromocionales := euros 1000000 } = euros 200000 := by decide
example : EspectaculoEnVivo.deduccion
    { costesDirectosArtisticosTecnicosYPromocionales := euros 10000000 } = euros 500000 := by decide
example : EspectaculoEnVivo.deduccion
    { costesDirectosArtisticosTecnicosYPromocionales := euros 1000000, certificadoDelInaem := false } =
      0 := by decide

/-- [LIS 36.1, párrafo 3.º] Sin el 50 por ciento de la base en gastos realizados en territorio
español no hay deducción por producción española. -/
theorem sinGastosSuficientesEnTerritorioEspanol_noHayDeduccion (p : ProduccionEspanola)
    (h : 2 * p.gastosEnTerritorioEspanol < p.base) : p.deduccion = 0 := by
  unfold ProduccionEspanola.deduccion ProduccionEspanola.cumpleElRequisitoDeGastosEnTerritorioEspanol
  simp [Nat.not_le.mpr h]

/-- [LIS 36.1, párrafo 4.º] La deducción por producción española no supera el límite de 20 millones
de euros —10 por episodio—. -/
theorem laDeduccionPorProduccionEspanola_noSuperaSuLimite (p : ProduccionEspanola) :
    p.deduccion ≤ p.limiteDeLaDeduccion := by
  unfold ProduccionEspanola.deduccion
  split
  · exact Nat.zero_le _
  · exact minCentimos_le_der _ _

/-- [LIS 36.2, párrafo 5.º] Sin alcanzar el gasto mínimo en territorio español no hay deducción por
producción extranjera. -/
theorem sinElGastoMinimo_noHayDeduccionExtranjera (p : ProduccionExtranjera)
    (h : p.gastosRealizadosEnTerritorioEspanol < p.gastoMinimoEnTerritorioEspanol)
    (hv : p.ejecutaServiciosDeEfectosVisuales = false) : p.deduccion = 0 := by
  unfold ProduccionExtranjera.deduccion
  simp [hv, h]

/-- [LIS 36.3] La deducción por espectáculos en vivo no supera los 500.000 euros por contribuyente y
período impositivo. -/
theorem laDeduccionPorEspectaculos_noSuperaElLimite (e : EspectaculoEnVivo) :
    e.deduccion ≤ limiteDeLaDeduccionPorEspectaculos := by
  unfold EspectaculoEnVivo.deduccion
  split
  · exact Nat.zero_le _
  · exact Nat.le_trans (minCentimos_le_izq _ _) (minCentimos_le_der _ _)

/-! ## Las deducciones por creación de empleo (arts. 37 y 38) -/

/-- [LIS 37] Datos de la contratación que da derecho a las deducciones por creación de empleo. -/
structure ContratacionDeEmpleo where
  /-- [LIS 37.1] Es el primer trabajador contratado por la entidad. -/
  esElPrimerTrabajador : Bool := false
  /-- [LIS 37.1] Edad del trabajador contratado. -/
  edadDelTrabajador : Nat := 40
  /-- [LIS 37.1 y 37.2] Contrato por tiempo indefinido de apoyo a los emprendedores. -/
  contratoDeApoyoAEmprendedores : Bool := true
  /-- [LIS 37.2] Plantilla de la entidad en el momento de concertar el contrato. -/
  plantillaAntesDelContrato : Nat := 100
  /-- [LIS 37.2.a)] Importe de la prestación por desempleo pendiente de percibir. -/
  prestacionPendienteDePercibir : Centimos := 0
  /-- [LIS 37.2.b)] Importe de doce mensualidades de la prestación reconocida. -/
  doceMensualidadesDeLaPrestacion : Centimos := 0
  /-- [LIS 37.2] Meses durante los que el trabajador percibió la prestación antes del inicio de la
  relación laboral. -/
  mesesPercibiendoLaPrestacion : Nat := 0
  /-- [LIS 37.2] En los 12 meses siguientes se incrementa la plantilla media total en al menos una
  unidad. -/
  seIncrementaLaPlantillaMediaEnUnaUnidad : Bool := false
  /-- [LIS 37.4] Porcentaje de la jornada pactada en el contrato. -/
  porcentajeDeJornada : PuntosBasicos := 10000
  deriving Repr, DecidableEq

/-- [LIS 37.1] Deducción por contratar al primer trabajador menor de 30 años con contrato por tiempo
indefinido de apoyo a los emprendedores: 3.000 euros. -/
def ContratacionDeEmpleo.deduccionPorElPrimerTrabajador (c : ContratacionDeEmpleo) : Centimos :=
  if c.esElPrimerTrabajador && c.contratoDeApoyoAEmprendedores && c.edadDelTrabajador < 30 then
    euros 3000
  else 0

/-- [LIS 37.2] Deducción por contratar desempleados con prestación: el 50 por ciento del menor entre
la prestación pendiente de percibir y doce mensualidades, con plantilla inferior a 50 trabajadores,
incremento de la plantilla media e inicio de la prestación al menos tres meses antes. -/
def ContratacionDeEmpleo.deduccionPorDesempleadosConPrestacion (c : ContratacionDeEmpleo) : Centimos :=
  if c.plantillaAntesDelContrato < 50 && c.contratoDeApoyoAEmprendedores &&
      c.seIncrementaLaPlantillaMediaEnUnaUnidad && 3 ≤ c.mesesPercibiendoLaPrestacion then
    aplicarPuntosBasicos
      (minCentimos c.prestacionPendienteDePercibir c.doceMensualidadesDeLaPrestacion) 5000
  else 0

/-- [LIS 37.4] Deducciones por creación de empleo, aplicadas de manera proporcional a la jornada
pactada en el contrato. -/
def ContratacionDeEmpleo.deduccion (c : ContratacionDeEmpleo) : Centimos :=
  aplicarPuntosBasicos
    (c.deduccionPorElPrimerTrabajador + c.deduccionPorDesempleadosConPrestacion)
    c.porcentajeDeJornada

/-- [LIS 37.3, párrafo 2.º] Causas de extinción del contrato que no incumplen la obligación de
mantener el empleo durante tres años. -/
inductive CausaDeExtincion where
  /-- [LIS 37.3, párrafo 2.º] Extinción por causas objetivas o despido disciplinario declarado o
  reconocido procedente. -/
  | causasObjetivasODespidoProcedente
  /-- [LIS 37.3, párrafo 2.º] Dimisión del trabajador. -/
  | dimision
  /-- [LIS 37.3, párrafo 2.º] Muerte del trabajador. -/
  | muerte
  /-- [LIS 37.3, párrafo 2.º] Jubilación del trabajador. -/
  | jubilacion
  /-- [LIS 37.3, párrafo 2.º] Incapacidad permanente total, absoluta o gran invalidez. -/
  | incapacidadPermanente
  /-- Otra causa, que no exonera del mantenimiento. -/
  | otraCausa
  deriving Repr, DecidableEq

/-- [LIS 37.3, párrafo 2.º] ¿Exonera la causa de extinción del mantenimiento del empleo? -/
def CausaDeExtincion.noIncumpleElMantenimiento : CausaDeExtincion → Bool
  | .causasObjetivasODespidoProcedente => true
  | .dimision => true
  | .muerte => true
  | .jubilacion => true
  | .incapacidadPermanente => true
  | .otraCausa => false

/-- [LIS 37.3, párrafo 1.º] ¿Se pierde la deducción? Solo si el contrato se extingue antes de los tres
años por una causa que no exonera del mantenimiento. -/
def sePierdeLaDeduccion (aniosDeMantenimientoDelEmpleo : Nat) (causa : CausaDeExtincion) : Bool :=
  aniosDeMantenimientoDelEmpleo < 3 && !causa.noIncumpleElMantenimiento

example : ContratacionDeEmpleo.deduccion
    { esElPrimerTrabajador := true, edadDelTrabajador := 25 } = euros 3000 := by decide
example : ContratacionDeEmpleo.deduccion
    { esElPrimerTrabajador := true, edadDelTrabajador := 30 } = 0 := by decide
example : ContratacionDeEmpleo.deduccion
    { esElPrimerTrabajador := true, edadDelTrabajador := 25, porcentajeDeJornada := 5000 } =
      euros 1500 := by decide
example : ContratacionDeEmpleo.deduccion
    { plantillaAntesDelContrato := 40, prestacionPendienteDePercibir := euros 4000,
      doceMensualidadesDeLaPrestacion := euros 6000, mesesPercibiendoLaPrestacion := 6,
      seIncrementaLaPlantillaMediaEnUnaUnidad := true } = euros 2000 := by decide
example : ContratacionDeEmpleo.deduccion
    { plantillaAntesDelContrato := 60, prestacionPendienteDePercibir := euros 4000,
      doceMensualidadesDeLaPrestacion := euros 6000, mesesPercibiendoLaPrestacion := 6,
      seIncrementaLaPlantillaMediaEnUnaUnidad := true } = 0 := by decide
example : ContratacionDeEmpleo.deduccion
    { plantillaAntesDelContrato := 40, prestacionPendienteDePercibir := euros 4000,
      doceMensualidadesDeLaPrestacion := euros 6000, mesesPercibiendoLaPrestacion := 2,
      seIncrementaLaPlantillaMediaEnUnaUnidad := true } = 0 := by decide
example : sePierdeLaDeduccion 1 CausaDeExtincion.dimision = false := by decide
example : sePierdeLaDeduccion 1 CausaDeExtincion.otraCausa = true := by decide
example : sePierdeLaDeduccion 3 CausaDeExtincion.otraCausa = false := by decide

/-- [LIS 37.1] La deducción por el primer trabajador exige que sea menor de 30 años: con 30 años
cumplidos no se deduce. -/
theorem elPrimerTrabajadorDeTreintaAnios_noDeduce (c : ContratacionDeEmpleo)
    (h : c.edadDelTrabajador = 30) : c.deduccionPorElPrimerTrabajador = 0 := by
  unfold ContratacionDeEmpleo.deduccionPorElPrimerTrabajador
  simp [h]

/-- [LIS 37.2] La deducción por desempleados exige una plantilla inferior a 50 trabajadores: con 50 o
más, no se deduce. -/
theorem conPlantillaDeCincuentaOMas_noHayDeduccionPorDesempleados (c : ContratacionDeEmpleo)
    (h : 50 ≤ c.plantillaAntesDelContrato) : c.deduccionPorDesempleadosConPrestacion = 0 := by
  unfold ContratacionDeEmpleo.deduccionPorDesempleadosConPrestacion
  simp [Nat.not_lt.mpr h]

/-- [LIS 37.4] A media jornada se deduce la mitad de la deducción por creación de empleo. -/
theorem aMediaJornada_seDeduceLaMitad (c : ContratacionDeEmpleo)
    (h : c.porcentajeDeJornada = 5000) :
    c.deduccion = aplicarPuntosBasicos
      (c.deduccionPorElPrimerTrabajador + c.deduccionPorDesempleadosConPrestacion) 5000 := by
  unfold ContratacionDeEmpleo.deduccion
  rw [h]

/-- [LIS 37.3, párrafo 2.º] La dimisión del trabajador no hace perder la deducción aunque no se
mantenga el empleo tres años. -/
theorem laDimision_noHacePerderLaDeduccion :
    sePierdeLaDeduccion 1 CausaDeExtincion.dimision = false := by decide

/-- [LIS 37.3, párrafo 1.º] Superados los tres años de mantenimiento, ninguna causa de extinción hace
perder la deducción. -/
theorem pasadosTresAnios_noSePierdeLaDeduccion (causa : CausaDeExtincion) :
    sePierdeLaDeduccion 3 causa = false := by
  unfold sePierdeLaDeduccion
  simp

/-- [LIS 38] Incremento del promedio de la plantilla de trabajadores con discapacidad. -/
structure EmpleoConDiscapacidad where
  /-- [LIS 38.1] Personas/año de incremento de la plantilla con discapacidad de grado igual o
  superior al 33 por ciento e inferior al 65 por ciento. -/
  incrementoDeGradoTreintaYTresASesentaYCuatro : Nat := 0
  /-- [LIS 38.2] Personas/año de incremento de la plantilla con discapacidad de grado igual o
  superior al 65 por ciento. -/
  incrementoDeGradoSesentaYCincoOMas : Nat := 0
  deriving Repr, DecidableEq

/-- [LIS 38.1 y 38.2] Deducción por creación de empleo para trabajadores con discapacidad: 9.000
euros por persona/año de grado entre el 33 y el 64 por ciento y 12.000 euros por persona/año de grado
igual o superior al 65 por ciento. -/
def EmpleoConDiscapacidad.deduccion (e : EmpleoConDiscapacidad) : Centimos :=
  euros 9000 * e.incrementoDeGradoTreintaYTresASesentaYCuatro +
    euros 12000 * e.incrementoDeGradoSesentaYCincoOMas

example : EmpleoConDiscapacidad.deduccion { incrementoDeGradoTreintaYTresASesentaYCuatro := 1 } =
    euros 9000 := by decide
example : EmpleoConDiscapacidad.deduccion { incrementoDeGradoSesentaYCincoOMas := 1 } = euros 12000 := by
  decide
example : EmpleoConDiscapacidad.deduccion {} = 0 := by decide

/-- [LIS 38.2] El incremento de plantilla con discapacidad de grado igual o superior al 65 por ciento
se deduce a razón de 12.000 euros por persona/año y el de grado inferior a razón de 9.000: la misma
persona/año del grado superior deduce más. -/
theorem elGradoSuperiorDeduceMasPorPersonaAnio :
    EmpleoConDiscapacidad.deduccion { incrementoDeGradoSesentaYCincoOMas := 1 } >
      EmpleoConDiscapacidad.deduccion { incrementoDeGradoTreintaYTresASesentaYCuatro := 1 } := by
  decide

/-- [LIS 38.1 y 38.2] Sin incremento de la plantilla con discapacidad no hay deducción. -/
theorem sinIncrementoDePlantillaConDiscapacidad_noHayDeduccion :
    EmpleoConDiscapacidad.deduccion {} = 0 := by decide
/-! ## Las inversiones de las autoridades portuarias (art. 38 bis) -/

/-- [LIS 38bis.1.a)] Inversiones y gastos de las autoridades portuarias que dan derecho a la
deducción. -/
inductive ConceptoDeAutoridadPortuaria where
  /-- [LIS 38bis.1.a).1.º] Infraestructura y servicios de control del tráfico marítimo. -/
  | controlDelTraficoMaritimo
  /-- [LIS 38bis.1.a).2.º] Servicios e infraestructuras de seguridad de la navegación y señalización
  marítima. -/
  | seguridadDeLaNavegacion
  /-- [LIS 38bis.1.a).3.º] Accesos terrestres viarios y ferroviarios, accesos marítimos, dragados e
  infraestructuras de las redes generales de transporte. -/
  | accesosYDragados
  /-- [LIS 38bis.1.a).4.º] Infraestructuras de protección frente a condiciones climáticas extremas. -/
  | proteccionFrenteAlClimaExtremo
  /-- [LIS 38bis.1.a).5.º] Servicios e infraestructuras de salvamento marítimo. -/
  | salvamentoMaritimo
  /-- [LIS 38bis.1.a).6.º] Planes de seguridad y protección y emergencias de protección civil. -/
  | planesDeSeguridadYProteccion
  /-- [LIS 38bis.1.a).7.º] Servicios e infraestructuras de defensa contra incendios y otros
  riesgos. -/
  | defensaContraIncendios
  /-- [LIS 38bis.1.a).8.º] Servicios e infraestructuras de las Fuerzas y Cuerpos de Seguridad y de la
  policía portuaria. -/
  | fuerzasYCuerposDeSeguridad
  /-- [LIS 38bis.1.a).9.º] Servicios e infraestructuras sanitarias para personas en situación de
  vulnerabilidad. -/
  | infraestructurasSanitarias
  /-- [LIS 38bis.1.a).10.º] Infraestructuras y servicios de control aduanero e inspección en
  frontera. -/
  | controlAduanero
  /-- [LIS 38bis.1.a).11.º] Vigilancia de la contaminación y emergencias medioambientales. -/
  | vigilanciaDeLaContaminacion
  /-- [LIS 38bis.1.a).12.º] Servicios e infraestructuras para organismos internacionales. -/
  | organismosInternacionales
  /-- [LIS 38bis.1.a).13.º] Servicios e infraestructuras dedicadas a la Defensa Nacional. -/
  | defensaNacional
  /-- [LIS 38bis.1.a).14.º] Actividades científicas y monitorización del medio físico. -/
  | actividadesCientificas
  /-- [LIS 38bis.1.a).15.º] Alumbrado de zonas comunes de uso público. -/
  | alumbradoDeZonasComunes
  /-- [LIS 38bis.1.a).16.º] Protección o corrección de la deriva litoral. -/
  | correccionDeLaDerivaLitoral
  /-- [LIS 38bis.1.a).17.º] Fomento de la cultura y del patrimonio histórico y cultural. -/
  | patrimonioHistoricoYCultural
  /-- [LIS 38bis.1.a).18.º] Urbanización y revitalización de suelo público sin explotación
  comercial. -/
  | urbanizacionDeSueloPublico
  deriving Repr, DecidableEq

/-- [LIS 38bis.1] Datos de la inversión o gasto de la autoridad portuaria. -/
structure InversionDeAutoridadPortuaria where
  /-- [LIS 38bis.1.a)] Concepto de la inversión o gasto. -/
  concepto : ConceptoDeAutoridadPortuaria := .controlDelTraficoMaritimo
  /-- [LIS 38bis.1.a) y b)] Importe de la inversión o gasto. -/
  importe : Centimos := 0
  /-- [LIS 38bis.3] Subvenciones recibidas, que minoran la inversión. -/
  subvenciones : Centimos := 0
  /-- [LIS 38bis.1.b)] Intensidad máxima de ayuda permitida calculada con arreglo a los arts. 56 ter
  y 56 quater del Reglamento (UE) 651/2014. -/
  intensidadMaximaDeAyuda : PuntosBasicos := 0
  /-- [LIS 38bis.1.c)] La inversión supera los umbrales de las letras ee) y ff) del art. 4.1 del
  Reglamento (UE) 651/2014. -/
  superaLosUmbralesDelReglamento : Bool := false
  /-- [LIS 38bis.1.c) y 38bis.2] La Comisión Europea ha declarado la compatibilidad con el mercado
  interior. -/
  declaradaCompatiblePorLaComision : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 38bis.1.a) y b) y 38bis.3] Deducción por las inversiones y gastos de las autoridades
portuarias: la intensidad máxima de ayuda aplicada al importe minorado en las subvenciones. -/
def InversionDeAutoridadPortuaria.deduccion (i : InversionDeAutoridadPortuaria) : Centimos :=
  if i.superaLosUmbralesDelReglamento && !i.declaradaCompatiblePorLaComision then 0
  else aplicarTipo (restarTruncado i.importe i.subvenciones) i.intensidadMaximaDeAyuda

/-- [LIS 38bis.5] La deducción de las autoridades portuarias queda excluida del límite conjunto del
art. 39.1: a efectos de ese límite no se computa. -/
def computaParaElLimiteDelArt39_1 : Bool := false

example : InversionDeAutoridadPortuaria.deduccion
    { importe := euros 1000000, intensidadMaximaDeAyuda := 4000 } = euros 400000 := by decide
example : InversionDeAutoridadPortuaria.deduccion
    { importe := euros 1000000, subvenciones := euros 200000, intensidadMaximaDeAyuda := 4000 } =
      euros 320000 := by decide
example : InversionDeAutoridadPortuaria.deduccion
    { importe := euros 1000000, intensidadMaximaDeAyuda := 4000, superaLosUmbralesDelReglamento := true } =
      0 := by decide
example : computaParaElLimiteDelArt39_1 = false := by decide

/-- [LIS 38bis.2] La deducción de las inversiones que superan los umbrales del Reglamento solo puede
aplicarse desde el período en que la Comisión Europea declara su compatibilidad. -/
theorem laDeduccionQueSuperaLosUmbrales_exigeLaDeclaracionDeLaComision
    (i : InversionDeAutoridadPortuaria) (h : i.superaLosUmbralesDelReglamento = true)
    (hc : i.declaradaCompatiblePorLaComision = false) : i.deduccion = 0 := by
  unfold InversionDeAutoridadPortuaria.deduccion
  simp [h, hc]

/-- [LIS 38bis.3] Las subvenciones recibidas minoran la inversión objeto de la deducción. -/
theorem lasSubvenciones_minoranLaInversion (i : InversionDeAutoridadPortuaria)
    (h : i.superaLosUmbralesDelReglamento = false) :
    i.deduccion = aplicarTipo (i.importe - i.subvenciones) i.intensidadMaximaDeAyuda := by
  unfold InversionDeAutoridadPortuaria.deduccion restarTruncado
  exact ite_eq_right (by simp [h])

/-! ## Las contribuciones a sistemas de previsión social empresarial (art. 38 ter) -/

/-- [LIS 38ter] Retribución bruta anual a la que se refiere la deducción: 27.000 euros. -/
def limiteDeRetribucionParaLaPrevisionSocialEmpresarial : Centimos := euros 27000

/-- [LIS 38ter] Deducción del 10 por ciento de las contribuciones empresariales imputadas a favor de
los trabajadores con retribuciones brutas anuales inferiores a 27.000 euros; con retribuciones
iguales o superiores, la deducción se aplica sobre la parte proporcional de las contribuciones
correspondiente a esos 27.000 euros. -/
def deduccionPorPrevisionSocialEmpresarial (contribuciones : Centimos)
    (retribucionBrutaAnual : Centimos) : Centimos :=
  if retribucionBrutaAnual < limiteDeRetribucionParaLaPrevisionSocialEmpresarial then
    aplicarPorcentaje contribuciones 10
  else
    aplicarPorcentaje
      (contribuciones * limiteDeRetribucionParaLaPrevisionSocialEmpresarial / retribucionBrutaAnual) 10

example : deduccionPorPrevisionSocialEmpresarial (euros 10000) (euros 20000) = euros 1000 := by decide
example : deduccionPorPrevisionSocialEmpresarial (euros 10000) (euros 27000) = euros 1000 := by decide
example : deduccionPorPrevisionSocialEmpresarial (euros 10000) (euros 54000) = euros 500 := by decide
example : deduccionPorPrevisionSocialEmpresarial (euros 10000) (euros 27001) = eurosC 999 96 := by decide

/-- [LIS 38ter] Con retribuciones inferiores a 27.000 euros la deducción es el 10 por ciento de todas
las contribuciones imputadas. -/
theorem conRetribucionInferiorAVeintisieteMil_seDeduceElDiezPorCiento (c : Centimos)
    (r : Centimos) (h : r < limiteDeRetribucionParaLaPrevisionSocialEmpresarial) :
    deduccionPorPrevisionSocialEmpresarial c r = aplicarPorcentaje c 10 := by
  unfold deduccionPorPrevisionSocialEmpresarial
  exact ite_eq_left (by simp [h])

/-! ## Las normas comunes a las deducciones (art. 39) -/

/-- [LIS 39.1] Porcentaje del límite conjunto de las deducciones del capítulo IV: el 25 por ciento de
la cuota íntegra minorada en las deducciones por doble imposición y las bonificaciones, elevado al 50
por ciento cuando las deducciones de los arts. 35 y 36 del propio período exceden del 10 por ciento
de esa cuota. -/
def porcentajeDelLimiteConjunto (cuotaIntegraMinorada : Centimos)
    (deduccionesDeLosArts35y36DelPeriodo : Centimos) : Porcentaje :=
  if aplicarPorcentaje cuotaIntegraMinorada 10 < deduccionesDeLosArts35y36DelPeriodo then 50 else 25

/-- [LIS 39.1] Límite conjunto de las deducciones del capítulo IV. -/
def limiteConjuntoDeLasDeducciones (cuotaIntegraMinorada : Centimos)
    (deduccionesDeLosArts35y36DelPeriodo : Centimos) : Centimos :=
  aplicarPorcentaje cuotaIntegraMinorada
    (porcentajeDelLimiteConjunto cuotaIntegraMinorada deduccionesDeLosArts35y36DelPeriodo)

/-- [LIS 39.1] Deducciones que se aplican en el período una vez considerado el límite conjunto. -/
def deduccionesAplicablesEnElPeriodo (importe : Centimos) (cuotaIntegraMinorada : Centimos)
    (deduccionesDeLosArts35y36DelPeriodo : Centimos) : Centimos :=
  minCentimos importe
    (limiteConjuntoDeLasDeducciones cuotaIntegraMinorada deduccionesDeLosArts35y36DelPeriodo)

/-- [LIS 39.1] Plazo de aplicación de las deducciones: 15 años, o 18 para la deducción del art. 35. -/
def aniosDeAplicacionDeLasDeducciones (esDelArt35 : Bool) : Nat := if esDelArt35 then 18 else 15

/-- [LIS 39.1] Entidades en las que el cómputo del plazo puede diferirse hasta el primer ejercicio con
resultados positivos. -/
inductive EntidadConPlazoDiferido where
  /-- [LIS 39.1.a)] Entidad de nueva creación. -/
  | nuevaCreacion
  /-- [LIS 39.1.b)] Entidad que saneó pérdidas de ejercicios anteriores mediante la aportación
  efectiva de nuevos recursos. -/
  | saneamientoDePerdidasConNuevosRecursos
  /-- Ninguna de las dos circunstancias. -/
  | ninguna
  deriving Repr, DecidableEq

/-- [LIS 39.1] ¿Puede diferirse el cómputo del plazo hasta el primer ejercicio con resultados
positivos? -/
def EntidadConPlazoDiferido.difiereElComputo : EntidadConPlazoDiferido → Bool
  | .nuevaCreacion => true
  | .saneamientoDePerdidasConNuevosRecursos => true
  | .ninguna => false

/-- [LIS 39.2] Descuento del 20 por ciento de su importe que se aplica a las deducciones de I+D e
innovación tecnológica cuando se opta por excluirlas del límite conjunto. -/
def deduccionConDescuentoDelVeintePorCiento (importe : Centimos) : Centimos :=
  aplicarPorcentaje importe 80

/-- [LIS 39.2, párrafo 4.º] Topes de la deducción aplicada o abonada: 3 millones de euros anuales, con
2 millones adicionales cuando los gastos de investigación y desarrollo superan el 10 por ciento de la
cifra de negocios. -/
def topeDeLaMonetizacion (esDeduccionDelArt35_1 : Bool)
    (gastosDeIDSuperanElDiezPorCientoDeLaCifraDeNegocios : Bool) : Centimos :=
  if esDeduccionDelArt35_1 && gastosDeIDSuperanElDiezPorCientoDeLaCifraDeNegocios then euros 5000000
  else euros 3000000

/-- [LIS 39.2] Importe que puede aplicarse o abonarse con el descuento del 20 por ciento, dentro del
tope que corresponda. -/
def importeAplicableOAbonable (importe : Centimos) (esDeduccionDelArt35_1 : Bool)
    (gastosDeIDSuperanElDiezPorCientoDeLaCifraDeNegocios : Bool) : Centimos :=
  minCentimos (deduccionConDescuentoDelVeintePorCiento importe)
    (topeDeLaMonetizacion esDeduccionDelArt35_1 gastosDeIDSuperanElDiezPorCientoDeLaCifraDeNegocios)

/-- [LIS 39.2.a) a d)] Requisitos del abono de la deducción por insuficiencia de cuota. -/
structure RequisitosDelAbono where
  /-- [LIS 39.2.a)] Ha transcurrido al menos un año desde la finalización del período impositivo en
  que se generó la deducción sin que se haya aplicado. -/
  haTranscurridoUnAnio : Bool := false
  /-- [LIS 39.2.b)] La plantilla media no se ha reducido. -/
  laPlantillaMediaNoSeHaReducido : Bool := false
  /-- [LIS 39.2.c)] Se destina al menos el 80 por ciento de la deducción a gastos e inversiones de
  I+D e innovación tecnológica en los 24 meses siguientes. -/
  seDestinaElOchentaPorCiento : Bool := false
  /-- [LIS 39.2.d)] Se ha obtenido informe motivado o acuerdo previo de valoración. -/
  tieneInformeMotivado : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 39.2] ¿Se cumplen los cuatro requisitos del abono? -/
def RequisitosDelAbono.cumple (r : RequisitosDelAbono) : Bool :=
  r.haTranscurridoUnAnio && r.laPlantillaMediaNoSeHaReducido && r.seDestinaElOchentaPorCiento &&
    r.tieneInformeMotivado

/-- [LIS 39.4] Una misma inversión no puede dar lugar a más de una deducción en la misma entidad ni
a una deducción en más de una entidad. -/
def unaMismaInversionDaDerechoA (deduccionesEnLaMismaEntidad : Nat) (entidades : Nat) : Bool :=
  deduccionesEnLaMismaEntidad ≤ 1 && entidades ≤ 1

/-- [LIS 39.5] Años que los elementos patrimoniales afectos deben permanecer en funcionamiento: 5, o 3
si son bienes muebles, salvo que su vida útil sea inferior. -/
def aniosDePermanenciaExigidos (esBienMueble : Bool) (vidaUtilInferior : Bool) : Nat :=
  if vidaUtilInferior then 0 else if esBienMueble then 3 else 5

/-- [LIS 39.5] Plazo durante el que la productora ha de mantener el mismo porcentaje de titularidad de
la obra cinematográfica o audiovisual. -/
def aniosDeTitularidadDeLaObra : Nat := 3

/-- [LIS 39.6] Plazo de prescripción del derecho de la Administración a comprobar las deducciones: 10
años. -/
def aniosDePrescripcionDeLasDeducciones : Nat := 10

/-- [LIS 39.7] Importe máximo de la deducción que puede aplicar el contribuyente que financia la
producción: 1,20 veces las cantidades aportadas. -/
def limiteDeLaDeduccionDelFinanciador (aportacion : Centimos) : Centimos :=
  aportacion * 120 / 100

/-- [LIS 39.7] Deducción aplicable por el contribuyente que participa en la financiación: la menor
entre 1,20 veces su aportación y la deducción generada por el productor. -/
def deduccionAplicablePorElFinanciador (aportacion : Centimos)
    (deduccionGeneradaPorElProductor : Centimos) : Centimos :=
  minCentimos (limiteDeLaDeduccionDelFinanciador aportacion) deduccionGeneradaPorElProductor

/-- [LIS 39.7, párrafos 2.º y 3.º] ¿Puede aplicarla el contribuyente que participa en la
financiación? No si está vinculado con el productor ni si la deducción la aplica el propio
productor, porque la aplicación por el financiador es incompatible con la del productor. -/
def puedeAplicarlaElFinanciador (estaVinculadoConElProductor : Bool)
    (laAplicaElProductor : Bool) : Bool :=
  !estaVinculadoConElProductor && !laAplicaElProductor

example : porcentajeDelLimiteConjunto (euros 100000) (euros 15000) = 50 := by decide
example : porcentajeDelLimiteConjunto (euros 100000) (euros 10000) = 25 := by decide
example : porcentajeDelLimiteConjunto (euros 100000) (euros 9999) = 25 := by decide
example : limiteConjuntoDeLasDeducciones (euros 100000) (euros 15000) = euros 50000 := by decide
example : deduccionesAplicablesEnElPeriodo (euros 60000) (euros 100000) (euros 15000) = euros 50000 := by
  decide
example : deduccionesAplicablesEnElPeriodo (euros 60000) (euros 100000) (euros 1000) = euros 25000 := by
  decide
example : aniosDeAplicacionDeLasDeducciones true = 18 := by decide
example : aniosDeAplicacionDeLasDeducciones false = 15 := by decide
example : deduccionConDescuentoDelVeintePorCiento (euros 1000) = euros 800 := by decide
example : importeAplicableOAbonable (euros 10000000) false false = euros 3000000 := by decide
example : importeAplicableOAbonable (euros 10000000) true true = euros 5000000 := by decide
example : importeAplicableOAbonable (euros 10000000) true false = euros 3000000 := by decide
example : unaMismaInversionDaDerechoA 2 1 = false := by decide
example : unaMismaInversionDaDerechoA 1 1 = true := by decide
example : aniosDePermanenciaExigidos false false = 5 := by decide
example : aniosDePermanenciaExigidos true false = 3 := by decide
example : aniosDePermanenciaExigidos true true = 0 := by decide
example : deduccionAplicablePorElFinanciador (euros 1000) (euros 2000) = euros 1200 := by decide
example : deduccionAplicablePorElFinanciador (euros 1000) (euros 1000) = euros 1000 := by decide
example : puedeAplicarlaElFinanciador false false = true := by decide
example : puedeAplicarlaElFinanciador false true = false := by decide
example : puedeAplicarlaElFinanciador true false = false := by decide
example : puedeAplicarlaElFinanciador true true = false := by decide
example : EntidadConPlazoDiferido.nuevaCreacion.difiereElComputo = true := by decide
example : EntidadConPlazoDiferido.ninguna.difiereElComputo = false := by decide

/-- [LIS 39.1] Las deducciones aplicadas en el período no superan el límite conjunto. -/
theorem lasDeduccionesAplicadas_noSuperanElLimite (importe cuota : Centimos)
    (deduccionesDelPeriodo : Centimos) :
    deduccionesAplicablesEnElPeriodo importe cuota deduccionesDelPeriodo ≤
      limiteConjuntoDeLasDeducciones cuota deduccionesDelPeriodo :=
  minCentimos_le_der _ _

/-- [LIS 39.1] El límite se eleva del 25 al 50 por ciento cuando las deducciones de los arts. 35 y 36
del propio período exceden del 10 por ciento de la cuota íntegra minorada. -/
theorem elLimiteSeElevaAlCincuentaPorCiento (cuota : Centimos) (deduccionesDelPeriodo : Centimos)
    (h : aplicarPorcentaje cuota 10 < deduccionesDelPeriodo) :
    porcentajeDelLimiteConjunto cuota deduccionesDelPeriodo = 50 := by
  unfold porcentajeDelLimiteConjunto
  exact ite_eq_left (by simp [h])

/-- [LIS 39.1] Si las deducciones de los arts. 35 y 36 no exceden del 10 por ciento, el límite conjunto
es el 25 por ciento. -/
theorem sinExcesoDelDiezPorCiento_elLimiteEsElVeinticinco (cuota : Centimos)
    (deduccionesDelPeriodo : Centimos) (h : deduccionesDelPeriodo ≤ aplicarPorcentaje cuota 10) :
    porcentajeDelLimiteConjunto cuota deduccionesDelPeriodo = 25 := by
  unfold porcentajeDelLimiteConjunto
  exact ite_eq_right (Nat.not_lt.mpr h)

/-- [LIS 39.2] La deducción aplicada o abonada con descuento no supera los 3 millones de euros
anuales, ni los 5 cuando los gastos de I+D superan el 10 por ciento de la cifra de negocios. -/
theorem laMonetizacion_noSuperaSuTope (importe : Centimos) (esDel35 : Bool) (superaElDiez : Bool) :
    importeAplicableOAbonable importe esDel35 superaElDiez ≤
      topeDeLaMonetizacion esDel35 superaElDiez :=
  minCentimos_le_der _ _

/-- [LIS 39.2] El descuento del 20 por ciento deja la deducción en el 80 por ciento de su importe. -/
theorem elDescuentoDelVeintePorCiento (importe : Centimos) :
    deduccionConDescuentoDelVeintePorCiento importe = importe * 80 / 100 := rfl

/-- [LIS 39.2] Sin el requisito del año transcurrido no puede aplicarse la deducción con descuento ni
solicitarse su abono. -/
theorem sinElAnioTranscurrido_noHayAbono (r : RequisitosDelAbono)
    (h : r.haTranscurridoUnAnio = false) : r.cumple = false := by
  unfold RequisitosDelAbono.cumple
  simp [h]

/-- [LIS 39.4] Una misma inversión no puede dar lugar a dos deducciones en la misma entidad. -/
theorem dosDeduccionesPorLaMismaInversion_noSonPosibles (entidades : Nat) :
    unaMismaInversionDaDerechoA 2 entidades = false := by
  unfold unaMismaInversionDaDerechoA
  simp

/-- [LIS 39.5] Los bienes muebles exigen tres años de permanencia y los inmuebles cinco. -/
theorem laPermanenciaExigida_segunElBien :
    aniosDePermanenciaExigidos true false = 3 ∧ aniosDePermanenciaExigidos false false = 5 := by
  decide

/-- [LIS 39.7] El financiador aplica como máximo 1,20 veces su aportación. -/
theorem elFinanciador_noSuperaElUnoVeinte (aportacion : Centimos)
    (deduccionGeneradaPorElProductor : Centimos) :
    deduccionAplicablePorElFinanciador aportacion deduccionGeneradaPorElProductor ≤
      aportacion * 120 / 100 :=
  minCentimos_le_izq _ _

/-- [LIS 39.7, párrafo 3.º] El financiador vinculado con el productor no puede aplicar la deducción. -/
theorem elFinanciadorVinculado_noAplicaLaDeduccion (laAplicaElProductor : Bool) :
    puedeAplicarlaElFinanciador true laAplicaElProductor = false := by
  unfold puedeAplicarlaElFinanciador
  simp

/-- [LIS 39.7, párrafo 3.º] La deducción del financiador es incompatible con la que aplica el
productor: si el productor la aplica, el financiador no puede aplicarla, esté o no vinculado. -/
theorem elFinanciador_noAplicaLaDeduccionSiLaAplicaElProductor (estaVinculadoConElProductor : Bool) :
    puedeAplicarlaElFinanciador estaVinculadoConElProductor true = false := by
  unfold puedeAplicarlaElFinanciador
  cases estaVinculadoConElProductor <;> simp

/-- [LIS 39.7, párrafos 2.º y 3.º] Solo el financiador no vinculado aplica la deducción cuando el
productor no la aplica. -/
theorem elFinanciadorNoVinculado_aplicaLaDeduccionSiElProductorNo :
    puedeAplicarlaElFinanciador false false = true := by
  unfold puedeAplicarlaElFinanciador
  rfl

/-! ## Los pagos fraccionados (art. 40 y DA 14.ª) -/

/-- [LIS 40.1] Meses en que debe efectuarse el pago fraccionado: abril, octubre y diciembre. -/
def mesesDelPagoFraccionado : List Nat := [4, 10, 12]

/-- [LIS 40.1] Día natural límite del pago fraccionado: los 20 primeros días naturales. -/
def diaLimiteDelPagoFraccionado : Nat := 20

/-- [LIS 40.1] Fecha límite del pago fraccionado de un mes de un año. -/
def fechaLimiteDelPagoFraccionado (anio mes : Nat) : Fecha := ⟨anio, mes, 20⟩

/-- [LIS 40.1] ¿Es un día de los veinte primeros naturales de abril, octubre o diciembre? -/
def esDiaDePagoFraccionado (f : Fecha) : Bool :=
  mesesDelPagoFraccionado.contains f.mes && f.dia ≤ 20 && 1 ≤ f.dia

/-- [LIS 40.3] Modalidad del pago fraccionado. -/
inductive ModalidadDelPagoFraccionado where
  /-- [LIS 40.2] El 18 por ciento de la cuota íntegra del último período impositivo. -/
  | cuotaIntegraDelUltimoPeriodo
  /-- [LIS 40.3] El cinco séptimos del tipo de gravamen sobre la base del período. -/
  | baseImponibleDelPeriodo
  deriving Repr, DecidableEq

/-- [LIS 40.3] Cinco séptimos del tipo de gravamen. -/
def cincoSeptimosDelTipo (pb : PuntosBasicos) : PuntosBasicos := pb * 5 / 7

/-- [LIS 40.3] Porcentaje del pago fraccionado sobre la base del período: cinco séptimos del tipo de
gravamen redondeado por defecto, con el alcance del redondeo que fija `Criterios`. -/
def porcentajeDel40_3 (cr : Criterios) (tipo : PuntosBasicos) : PuntosBasicos :=
  if cr.elRedondeoDelPorcentajeDelPagoFraccionadoAlcanzaAlProducto then
    redondeoPorDefectoAlPuntoEntero (cincoSeptimosDelTipo tipo)
  else cincoSeptimosDelTipo tipo

/-- [LIS DA14.1.b)] Porcentaje del apartado 3 para las entidades sujetas al pago fraccionado mínimo:
diecinueve veinteavos del tipo de gravamen redondeado por exceso, con el alcance del redondeo que fija
`Criterios`. -/
def porcentajeDel40_3ConMinimo (cr : Criterios) (tipo : PuntosBasicos) : PuntosBasicos :=
  if cr.elRedondeoDelPorcentajeDelPagoFraccionadoAlcanzaAlProducto then
    redondeoPorExcesoAlPuntoEntero (tipo * 19 / 20)
  else tipo * 19 / 20

/-- [LIS 40.1] Clase de entidad exenta de efectuar el pago fraccionado: las de los apartados 4 y 5 del
art. 29, instituciones de inversión colectiva y fondos de pensiones. -/
def Clase.esDeLosApartadosCuatroYCinco : Clase → Bool
  | .sociedadDeInversionDeCapitalVariable => true
  | .fondoDeInversionFinanciero => true
  | .institucionDeInversionInmobiliaria => true
  | .institucionDeInversionInmobiliariaConPromocion => true
  | .fondoDeRegulacionDelMercadoHipotecario => true
  | .fondoDePensiones => true
  | .sociedadOrdinaria => false
  | .cooperativaFiscalmenteProtegida => false
  | .cooperativaDeCredito => false
  | .cajaRural => false
  | .entidadSinFinesLucrativosLey49 => false
  | .entidadDeCredito => false
  | .entidadDeExploracionDeHidrocarburos => false
  | .entidadDeAlmacenamientoDeHidrocarburosDeTerceros => false
  | .entidadDeLaZonaEspecialCanaria => false
  | .sociedadAnonimaCotizadaDeInversionInmobiliaria => false
  | .entidadDeCapitalRiesgo => false

/-- [LIS 40] Datos del pago fraccionado. -/
structure PagoFraccionado where
  /-- [LIS 40.2 y 40.3] Modalidad aplicada. -/
  modalidad : ModalidadDelPagoFraccionado := .cuotaIntegraDelUltimoPeriodo
  /-- [LIS 40.2] Cuota íntegra del último período impositivo cuyo plazo de declaración estaba vencido
  el primer día de los 20 naturales. -/
  cuotaIntegraDelUltimoPeriodo : Centimos := 0
  /-- [LIS 40.2] Deducciones y bonificaciones aplicables al último período impositivo. -/
  deduccionesYBonificacionesDelUltimoPeriodo : Centimos := 0
  /-- [LIS 40.2] Retenciones e ingresos a cuenta correspondientes al último período impositivo. -/
  retencionesEIngresosACuentaDelUltimoPeriodo : Centimos := 0
  /-- [LIS 40.3] Base imponible del período de los 3, 9 u 11 primeros meses. -/
  baseImponibleDelPeriodo : Centimos := 0
  /-- [LIS 40.3] Tipo de gravamen de la entidad. -/
  tipoDeGravamen : PuntosBasicos := tipoGeneral
  /-- [LIS 40.3] Bonificaciones del capítulo III aplicables. -/
  bonificacionesDelCapituloIII : Centimos := 0
  /-- [LIS 40.3] Otras bonificaciones aplicables. -/
  otrasBonificaciones : Centimos := 0
  /-- [LIS 40.3] Retenciones e ingresos a cuenta practicados sobre los ingresos del contribuyente. -/
  retencionesEIngresosACuentaDelPeriodo : Centimos := 0
  /-- [LIS 40.3] Pagos fraccionados efectuados correspondientes al período impositivo. -/
  pagosFraccionadosAnteriores : Centimos := 0
  /-- [LIS 40.3] Importe neto de la cifra de negocios de los 12 meses anteriores al inicio del
  período impositivo. -/
  incnDeLosDoceMesesAnteriores : Centimos := 0
  /-- [LIS DA14.1.a)] Resultado positivo de la cuenta de pérdidas y ganancias del período. -/
  resultadoPositivoDeLaCuentaDePerdidasYGanancias : Centimos := 0
  /-- [LIS DA14.1.a)] La entidad aplica el tipo del primer párrafo del apartado 6 del art. 29. -/
  esEntidadDelApartado6DelArt29 : Bool := false
  /-- Clase de la entidad. -/
  clase : Clase := .sociedadOrdinaria
  deriving Repr, DecidableEq

/-- [LIS 40.2] Base del pago fraccionado: la cuota íntegra del último período minorada en las
deducciones y bonificaciones y en las retenciones e ingresos a cuenta. -/
def PagoFraccionado.baseDel40_2 (p : PagoFraccionado) : Centimos :=
  restarTruncado
    (restarTruncado p.cuotaIntegraDelUltimoPeriodo p.deduccionesYBonificacionesDelUltimoPeriodo)
    p.retencionesEIngresosACuentaDelUltimoPeriodo

/-- [LIS 40.2 y 40.4] Porcentaje del pago fraccionado del apartado 2: el 18 por ciento, que la Ley de
Presupuestos Generales del Estado puede modificar. -/
def porcentajeDel40_2 : Porcentaje := 18

/-- [LIS 40.2] Cuantía del pago fraccionado del apartado 2: el 18 por ciento de la base. -/
def PagoFraccionado.importeDel40_2 (p : PagoFraccionado) : Centimos :=
  aplicarPorcentaje p.baseDel40_2 porcentajeDel40_2

/-- [LIS DA14.1] Umbral de la cifra de negocios del pago fraccionado mínimo: 10 millones de euros en
los 12 meses anteriores al inicio del período impositivo. -/
def umbralDelPagoFraccionadoMinimo : Centimos := euros 10000000

/-- [LIS DA14.1.a)] Porcentaje del pago fraccionado mínimo sobre el resultado positivo: el 23 por
ciento, o el 25 para las entidades del primer párrafo del apartado 6 del art. 29. -/
def porcentajeDelPagoFraccionadoMinimo (esEntidadDelApartado6 : Bool) : Porcentaje :=
  if esEntidadDelApartado6 then 25 else 23

/-- [LIS DA14.1] ¿Está la entidad sujeta al pago fraccionado mínimo? Se exigen los 10 millones de euros
y no pertenecer a las clases excluidas —apartados 3, 4 y 5 del art. 29, SOCIMI y capital-riesgo—. -/
def PagoFraccionado.sujetoAlPagoFraccionadoMinimo (p : PagoFraccionado) : Bool :=
  umbralDelPagoFraccionadoMinimo ≤ p.incnDeLosDoceMesesAnteriores &&
    !p.clase.esDeLosApartadosTresCuatroYCinco &&
      !(p.clase == .sociedadAnonimaCotizadaDeInversionInmobiliaria) &&
        !(p.clase == .entidadDeCapitalRiesgo)

/-- [LIS 40.3 y DA14.1.b)] Cuantía del pago fraccionado del apartado 3: el porcentaje sobre la base
del período —cinco séptimos del tipo redondeado por defecto y, en las entidades sujetas al pago
fraccionado mínimo, diecinueve veinteavos del tipo redondeado por exceso—, minorado en las
bonificaciones, las retenciones e ingresos a cuenta y los pagos anteriores. -/
def PagoFraccionado.importeDel40_3 (cr : Criterios) (p : PagoFraccionado) : Centimos :=
  restarTruncado
    (restarTruncado
      (restarTruncado
        (restarTruncado
          (aplicarPuntosBasicos p.baseImponibleDelPeriodo
            (if p.sujetoAlPagoFraccionadoMinimo then
              porcentajeDel40_3ConMinimo cr p.tipoDeGravamen
            else porcentajeDel40_3 cr p.tipoDeGravamen))
          p.bonificacionesDelCapituloIII)
        p.otrasBonificaciones)
      p.retencionesEIngresosACuentaDelPeriodo)
    p.pagosFraccionadosAnteriores

/-- [LIS 40.1] ¿Está la entidad obligada a efectuar el pago fraccionado? Las entidades de los apartados
4 y 5 del art. 29 —instituciones de inversión colectiva y fondos de pensiones— no lo están. -/
def PagoFraccionado.estaObligadaARealizarlo (p : PagoFraccionado) : Bool :=
  !p.clase.esDeLosApartadosCuatroYCinco

/-- [LIS 40.3, párrafo 6.º] ¿Es obligatoria la modalidad del apartado 3? Lo es cuando la cifra de
negocios supera 6 millones de euros en los 12 meses anteriores. -/
def PagoFraccionado.esObligatoriaLaModalidadDel40_3 (p : PagoFraccionado) : Bool :=
  euros 6000000 < p.incnDeLosDoceMesesAnteriores

/-- [LIS 40.3, párrafo 3.º] Mes de la declaración censal en que debe ejercerse la opción por la
modalidad del apartado 3 cuando el período impositivo coincide con el año natural: febrero del año
natural a partir del cual debe surtir efectos. -/
def mesDeLaOpcionPorLaModalidadDel40_3 : Nat := 2

/-- [LIS 40.3, párrafos 3.º y 4.º] Datos del ejercicio de la opción por la modalidad del apartado 3 y
de su renuncia. -/
structure OpcionPorLaModalidadDel40_3 where
  /-- [LIS 40.3, párrafo 3.º] Se ha ejercido en la correspondiente declaración censal. -/
  ejercidaEnLaDeclaracionCensal : Bool := false
  /-- [LIS 40.3, párrafo 3.º] Mes de la declaración censal en que se ejercita. -/
  mesDeLaDeclaracionCensal : Nat := mesDeLaOpcionPorLaModalidadDel40_3
  /-- [LIS 40.3, párrafo 3.º] El período impositivo a que se refiere la opción coincide con el año
  natural. -/
  elPeriodoCoincideConElAnioNatural : Bool := true
  /-- [LIS 40.3, párrafo 3.º] Meses transcurridos desde el inicio del período impositivo hasta la
  declaración censal, cuando el período no coincide con el año natural. -/
  mesesDesdeElInicioDelPeriodo : Nat := 2
  deriving Repr, DecidableEq

/-- [LIS 40.3, párrafo 3.º] ¿Es válida y produce efectos la opción? Se exige ejercerla en la
declaración censal durante el mes de febrero del año natural a partir del cual surte efectos cuando
el período impositivo coincide con el año natural y, en otro caso, durante los dos meses siguientes a
su inicio; el plazo alternativo del primer pago fraccionado, que el precepto admite para cuando sea
inferior a dos meses, queda dentro de esos dos meses y no los amplía. -/
def OpcionPorLaModalidadDel40_3.esValida (o : OpcionPorLaModalidadDel40_3) : Bool :=
  o.ejercidaEnLaDeclaracionCensal &&
    if o.elPeriodoCoincideConElAnioNatural then
      o.mesDeLaDeclaracionCensal = mesDeLaOpcionPorLaModalidadDel40_3
    else o.mesesDesdeElInicioDelPeriodo ≤ 2

/-- [LIS 40.3, párrafo 4.º] ¿Queda el contribuyente vinculado a la modalidad del apartado 3? Sí,
respecto de los pagos del mismo período impositivo y de los siguientes, en tanto no renuncie a su
aplicación en la declaración censal dentro de los mismos plazos. -/
def OpcionPorLaModalidadDel40_3.vincula (o : OpcionPorLaModalidadDel40_3)
    (haRenunciadoEnLaDeclaracionCensal : Bool) : Bool :=
  o.esValida && !haRenunciadoEnLaDeclaracionCensal

/-- [LIS 40.3, párrafos 1.º, 3.º y 6.º] Modalidad del pago fraccionado que corresponde: la del apartado
3 cuando es obligatoria por superar los 6 millones de euros de cifra de negocios o cuando el
contribuyente ha optado válidamente por ella y no ha renunciado; en otro caso, la del apartado 2. -/
def PagoFraccionado.modalidadQueCorresponde (p : PagoFraccionado)
    (o : OpcionPorLaModalidadDel40_3) (haRenunciadoEnLaDeclaracionCensal : Bool) :
    ModalidadDelPagoFraccionado :=
  if p.esObligatoriaLaModalidadDel40_3 || o.vincula haRenunciadoEnLaDeclaracionCensal then
    .baseImponibleDelPeriodo
  else .cuotaIntegraDelUltimoPeriodo

/-- [LIS 40] Importe del pago fraccionado según la modalidad. -/
def PagoFraccionado.importeDelPagoFraccionado (cr : Criterios) (p : PagoFraccionado) : Centimos :=
  match p.modalidad with
  | .cuotaIntegraDelUltimoPeriodo => p.importeDel40_2
  | .baseImponibleDelPeriodo => p.importeDel40_3 cr

/-- [LIS DA14.1.a)] Resultado positivo computable: el de la cuenta de pérdidas y ganancias minorado
exclusivamente en los pagos fraccionados realizados con anterioridad. -/
def PagoFraccionado.resultadoPositivoComputable (p : PagoFraccionado) : Centimos :=
  restarTruncado p.resultadoPositivoDeLaCuentaDePerdidasYGanancias p.pagosFraccionadosAnteriores

/-- [LIS DA14.1.a)] Cuantía mínima del pago fraccionado del apartado 3: el porcentaje del resultado
positivo computable. -/
def PagoFraccionado.importeDelPagoFraccionadoMinimo (p : PagoFraccionado) : Centimos :=
  aplicarPorcentaje p.resultadoPositivoComputable
    (porcentajeDelPagoFraccionadoMinimo p.esEntidadDelApartado6DelArt29)

/-- [LIS DA14.1] Importe del pago fraccionado del apartado 3 con el mínimo de la disposición adicional
decimocuarta: la cantidad a ingresar no puede ser inferior al porcentaje del resultado positivo. -/
def PagoFraccionado.importeDelPagoFraccionadoConMinimo (cr : Criterios) (p : PagoFraccionado) :
    Centimos :=
  if p.sujetoAlPagoFraccionadoMinimo && p.modalidad == .baseImponibleDelPeriodo then
    maxCentimos (p.importeDel40_3 cr) p.importeDelPagoFraccionadoMinimo
  else p.importeDelPagoFraccionado cr

/-- [LIS DA14.2, párrafo 1.º] ¿Alcanza el régimen del pago fraccionado mínimo a un pago cuyo plazo de
declaración comenzó antes de la entrada en vigor del Real Decreto-ley 2/2016? No: la disposición no se
aplica a esos pagos. -/
def alcanzaElPagoFraccionadoMinimo
    (elPlazoComenzoAntesDeLaEntradaEnVigorDelRdl2_2016 : Bool) : Bool :=
  !elPlazoComenzoAntesDeLaEntradaEnVigorDelRdl2_2016

/-- [LIS DA14.2, párrafo 2.º] ¿Se aplica la excepción de las entidades de capital-riesgo? No a los pagos
cuyo plazo de declaración comenzó antes de la entrada en vigor de la Ley 6/2018. -/
def seAplicaLaExcepcionDeCapitalRiesgo
    (elPlazoComenzoAntesDeLaEntradaEnVigorDeLaLey6_2018 : Bool) : Bool :=
  !elPlazoComenzoAntesDeLaEntradaEnVigorDeLaLey6_2018

example : alcanzaElPagoFraccionadoMinimo true = false := by decide
example : alcanzaElPagoFraccionadoMinimo false = true := by decide
example : seAplicaLaExcepcionDeCapitalRiesgo true = false := by decide

example : esDiaDePagoFraccionado (fechaLimiteDelPagoFraccionado 2026 4) = true := by decide
example : esDiaDePagoFraccionado ⟨2026, 4, 21⟩ = false := by decide
example : esDiaDePagoFraccionado ⟨2026, 5, 20⟩ = false := by decide
example : esDiaDePagoFraccionado ⟨2026, 10, 1⟩ = true := by decide
example : mesesDelPagoFraccionado.length = 3 := by decide
example : PagoFraccionado.importeDel40_2
    { cuotaIntegraDelUltimoPeriodo := euros 100000,
      deduccionesYBonificacionesDelUltimoPeriodo := euros 20000,
      retencionesEIngresosACuentaDelUltimoPeriodo := euros 10000 } = euros 12600 := by decide
example : PagoFraccionado.importeDel40_3 {}
    { baseImponibleDelPeriodo := euros 100000 } = euros 17000 := by decide
example : PagoFraccionado.importeDel40_3 {}
    { baseImponibleDelPeriodo := euros 100000, tipoDeGravamen := 2000 } = euros 14000 := by decide
example : porcentajeDel40_3 {} 2500 = 1700 := by decide
example : porcentajeDel40_3
    { elRedondeoDelPorcentajeDelPagoFraccionadoAlcanzaAlProducto := false } 2500 = 1785 := by decide
example : porcentajeDel40_3ConMinimo {} 2500 = 2400 := by decide
example : porcentajeDel40_3ConMinimo
    { elRedondeoDelPorcentajeDelPagoFraccionadoAlcanzaAlProducto := false } 2500 = 2375 := by decide
example : PagoFraccionado.esObligatoriaLaModalidadDel40_3
    { incnDeLosDoceMesesAnteriores := euros 6000000 } = false := by decide
example : PagoFraccionado.esObligatoriaLaModalidadDel40_3
    { incnDeLosDoceMesesAnteriores := euros 6000001 } = true := by decide
example : mesDeLaOpcionPorLaModalidadDel40_3 = 2 := by decide
example : (OpcionPorLaModalidadDel40_3.esValida
    { ejercidaEnLaDeclaracionCensal := true }) = true := by decide
example : (OpcionPorLaModalidadDel40_3.esValida
    { ejercidaEnLaDeclaracionCensal := true, mesDeLaDeclaracionCensal := 3 }) = false := by decide
example : (OpcionPorLaModalidadDel40_3.esValida { ejercidaEnLaDeclaracionCensal := false }) = false := by
  decide
example : (OpcionPorLaModalidadDel40_3.esValida
    { ejercidaEnLaDeclaracionCensal := true, elPeriodoCoincideConElAnioNatural := false,
      mesesDesdeElInicioDelPeriodo := 2 }) = true := by decide
example : (OpcionPorLaModalidadDel40_3.esValida
    { ejercidaEnLaDeclaracionCensal := true, elPeriodoCoincideConElAnioNatural := false,
      mesesDesdeElInicioDelPeriodo := 3 }) = false := by decide
example : (OpcionPorLaModalidadDel40_3.vincula
    { ejercidaEnLaDeclaracionCensal := true } false) = true := by decide
example : (OpcionPorLaModalidadDel40_3.vincula
    { ejercidaEnLaDeclaracionCensal := true } true) = false := by decide
example : PagoFraccionado.modalidadQueCorresponde
    { incnDeLosDoceMesesAnteriores := euros 500000 } {} false =
      .cuotaIntegraDelUltimoPeriodo := by decide
example : PagoFraccionado.modalidadQueCorresponde
    { incnDeLosDoceMesesAnteriores := euros 500000 }
    { ejercidaEnLaDeclaracionCensal := true } false = .baseImponibleDelPeriodo := by decide
example : PagoFraccionado.modalidadQueCorresponde
    { incnDeLosDoceMesesAnteriores := euros 7000000 } {} true =
      .baseImponibleDelPeriodo := by decide
example : PagoFraccionado.importeDel40_3 {}
    { baseImponibleDelPeriodo := euros 1500000, tipoDeGravamen := 2500,
      incnDeLosDoceMesesAnteriores := euros 25000000 } = euros 360000 := by decide
example : PagoFraccionado.importeDel40_3 {}
    { baseImponibleDelPeriodo := euros 1500000, tipoDeGravamen := 2500,
      incnDeLosDoceMesesAnteriores := euros 9999999 } = euros 255000 := by decide
example : PagoFraccionado.estaObligadaARealizarlo { clase := .fondoDePensiones } = false := by decide
example : PagoFraccionado.estaObligadaARealizarlo { clase := .entidadSinFinesLucrativosLey49 } = true := by
  decide
example : porcentajeDelPagoFraccionadoMinimo false = 23 := by decide
example : porcentajeDelPagoFraccionadoMinimo true = 25 := by decide
example : PagoFraccionado.sujetoAlPagoFraccionadoMinimo
    { incnDeLosDoceMesesAnteriores := euros 10000000 } = true := by decide
example : PagoFraccionado.sujetoAlPagoFraccionadoMinimo
    { incnDeLosDoceMesesAnteriores := euros 9999999 } = false := by decide
example : PagoFraccionado.sujetoAlPagoFraccionadoMinimo
    { incnDeLosDoceMesesAnteriores := euros 50000000, clase := .entidadDeCapitalRiesgo } = false := by
  decide
example : PagoFraccionado.importeDelPagoFraccionadoMinimo
    { resultadoPositivoDeLaCuentaDePerdidasYGanancias := euros 100000 } = euros 23000 := by decide
example : PagoFraccionado.importeDelPagoFraccionadoMinimo
    { resultadoPositivoDeLaCuentaDePerdidasYGanancias := euros 100000,
      pagosFraccionadosAnteriores := euros 20000 } = euros 18400 := by decide
example : PagoFraccionado.importeDelPagoFraccionadoConMinimo {}
    { modalidad := .baseImponibleDelPeriodo, baseImponibleDelPeriodo := euros 1000,
      incnDeLosDoceMesesAnteriores := euros 20000000,
      resultadoPositivoDeLaCuentaDePerdidasYGanancias := euros 100000 } = euros 23000 := by decide
example : PagoFraccionado.importeDelPagoFraccionadoConMinimo {}
    { modalidad := .baseImponibleDelPeriodo, baseImponibleDelPeriodo := euros 100000,
      incnDeLosDoceMesesAnteriores := euros 20000000,
      resultadoPositivoDeLaCuentaDePerdidasYGanancias := euros 10000 } = euros 24000 := by decide
example : PagoFraccionado.importeDelPagoFraccionado {}
    { modalidad := .baseImponibleDelPeriodo, baseImponibleDelPeriodo := euros 100000,
      bonificacionesDelCapituloIII := euros 2000 } = euros 15000 := by decide

/-- [LIS 40.3] El porcentaje del pago fraccionado sobre la base es inferior al tipo de gravamen: cinco
séptimos del tipo son menos que el tipo. -/
theorem elPorcentajeDel40_3_esInferiorAlTipo (tipo : PuntosBasicos) :
    cincoSeptimosDelTipo tipo ≤ tipo := by
  unfold cincoSeptimosDelTipo
  have h1 : tipo * 5 ≤ tipo * 7 := Nat.mul_le_mul_left tipo (by decide)
  have h2 : tipo * 5 / 7 ≤ tipo * 7 / 7 := Nat.div_le_div_right h1
  simp [Nat.mul_div_cancel _ (by decide : 0 < 7)] at h2 ⊢
  exact h2

/-- [LIS 40.3, párrafo 6.º] La modalidad del apartado 3 solo es voluntaria por debajo de 6 millones de
euros de cifra de negocios: por encima es obligatoria. -/
theorem conMasDeSeisMillones_laModalidadEsObligatoria (p : PagoFraccionado)
    (h : euros 6000000 < p.incnDeLosDoceMesesAnteriores) :
    p.esObligatoriaLaModalidadDel40_3 = true := by
  unfold PagoFraccionado.esObligatoriaLaModalidadDel40_3
  exact decide_eq_true h

/-- [LIS 40.3, párrafo 6.º] Por encima de 6 millones de euros no hace falta opción: la modalidad del
apartado 3 se aplica aunque el contribuyente no la haya ejercido y aunque haya renunciado a ella. -/
theorem conMasDeSeisMillones_noSeNecesitaLaOpcion (p : PagoFraccionado)
    (o : OpcionPorLaModalidadDel40_3) (h : euros 6000000 < p.incnDeLosDoceMesesAnteriores) :
    p.modalidadQueCorresponde o true = .baseImponibleDelPeriodo := by
  have hb : p.esObligatoriaLaModalidadDel40_3 = true := conMasDeSeisMillones_laModalidadEsObligatoria p h
  unfold PagoFraccionado.modalidadQueCorresponde
  rw [ite_eq_left (by simp [hb])]

/-- [LIS 40.3, párrafo 3.º] La opción ejercida fuera del mes de febrero no es válida cuando el período
impositivo coincide con el año natural. -/
theorem laOpcionFueraDeFebrero_noEsValida (o : OpcionPorLaModalidadDel40_3)
    (hea : o.ejercidaEnLaDeclaracionCensal = true)
    (han : o.elPeriodoCoincideConElAnioNatural = true)
    (hm : o.mesDeLaDeclaracionCensal ≠ mesDeLaOpcionPorLaModalidadDel40_3) : o.esValida = false := by
  unfold OpcionPorLaModalidadDel40_3.esValida
  rw [hea]
  simp [han, hm]

/-- [LIS 40.3, párrafo 4.º] La renuncia en la declaración censal deshace la vinculación a la modalidad
del apartado 3: sin obligación por razón de la cifra de negocios, el contribuyente vuelve a la
modalidad del apartado 2. -/
theorem laRenuncia_deshaceLaVinculacion (p : PagoFraccionado) (o : OpcionPorLaModalidadDel40_3)
    (h : p.esObligatoriaLaModalidadDel40_3 = false) :
    p.modalidadQueCorresponde o true = .cuotaIntegraDelUltimoPeriodo := by
  unfold PagoFraccionado.modalidadQueCorresponde OpcionPorLaModalidadDel40_3.vincula
  simp [h]

/-- [LIS 40.2] La base del pago fraccionado del apartado 2 no supera la cuota íntegra del último
período: las deducciones y retenciones solo minoran. -/
theorem laBaseDel40_2_noSuperaLaCuotaIntegra (p : PagoFraccionado) :
    p.baseDel40_2 ≤ p.cuotaIntegraDelUltimoPeriodo := by
  unfold PagoFraccionado.baseDel40_2 restarTruncado
  exact Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-- [LIS DA14.1.a)] El pago fraccionado mínimo se calcula sobre el resultado positivo minorado en los
pagos fraccionados realizados con anterioridad. -/
theorem elMinimoSeCalculaSobreElResultadoMinorado (p : PagoFraccionado) :
    p.importeDelPagoFraccionadoMinimo =
      aplicarPorcentaje
        (p.resultadoPositivoDeLaCuentaDePerdidasYGanancias - p.pagosFraccionadosAnteriores)
        (porcentajeDelPagoFraccionadoMinimo p.esEntidadDelApartado6DelArt29) := rfl

/-- [LIS DA14.1.a)] Las entidades del primer párrafo del apartado 6 del art. 29 aplican el 25 por
ciento y las demás el 23. -/
theorem elPorcentajeDelMinimo_segunLaEntidad :
    porcentajeDelPagoFraccionadoMinimo true = 25 ∧
      porcentajeDelPagoFraccionadoMinimo false = 23 := by
  decide

/-- [LIS DA14.1.b)] El porcentaje del apartado 3 para las entidades sujetas al mínimo es inferior al
tipo de gravamen: diecinueve veinteavos del tipo. -/
theorem elPorcentajeConMinimo_esInferiorAlTipo (tipo : PuntosBasicos) :
    tipo * 19 / 20 ≤ tipo := by
  have h1 : tipo * 19 ≤ tipo * 20 := Nat.mul_le_mul_left tipo (by decide)
  have h2 : tipo * 19 / 20 ≤ tipo * 20 / 20 := Nat.div_le_div_right h1
  simp [Nat.mul_div_cancel _ (by decide : 0 < 20)] at h2 ⊢
  exact h2

/-- [LIS DA14.2] El régimen del pago fraccionado mínimo no alcanza a los pagos cuyo plazo de
declaración comenzó antes de la entrada en vigor del Real Decreto-ley 2/2016. -/
theorem losPagosAnterioresAlRdl2_2016_noEstanSujetosAlMinimo :
    alcanzaElPagoFraccionadoMinimo true = false := by decide

/-- [LIS DA14.2] La excepción de las entidades de capital-riesgo no se aplica a los pagos cuyo plazo
comenzó antes de la entrada en vigor de la Ley 6/2018. -/
theorem laExcepcionDeCapitalRiesgo_noAlcanzaALosPagosAnterioresALaLey6_2018 :
    seAplicaLaExcepcionDeCapitalRiesgo true = false := by decide

/-- [LIS DA14.1] Con el mínimo, el importe a ingresar no baja del 23 por ciento del resultado positivo
computable. -/
theorem elPagoFraccionadoConMinimo_noBajaDelMinimo (cr : Criterios) (p : PagoFraccionado)
    (h : p.sujetoAlPagoFraccionadoMinimo = true) (hm : p.modalidad = .baseImponibleDelPeriodo) :
    p.importeDelPagoFraccionadoMinimo ≤ p.importeDelPagoFraccionadoConMinimo cr := by
  unfold PagoFraccionado.importeDelPagoFraccionadoConMinimo
  rw [show (p.sujetoAlPagoFraccionadoMinimo && p.modalidad == .baseImponibleDelPeriodo) = true from by
    simp [h, hm]]
  exact le_maxCentimos_der _ _

/-! ## La deducción de los pagos a cuenta (art. 41) -/

/-- [LIS 41] Retenciones a cuenta, ingresos a cuenta y pagos fraccionados. -/
structure PagosACuenta where
  /-- [LIS 41.a)] Retenciones a cuenta. -/
  retencionesACuenta : Centimos := 0
  /-- [LIS 41.b)] Ingresos a cuenta. -/
  ingresosACuenta : Centimos := 0
  /-- [LIS 41.c)] Pagos fraccionados. -/
  pagosFraccionados : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIS 41] Total de los pagos a cuenta deducibles. -/
def PagosACuenta.total (p : PagosACuenta) : Centimos :=
  p.retencionesACuenta + p.ingresosACuenta + p.pagosFraccionados

/-- [LIS 41] Cuota diferencial que se ingresa: la cuota líquida o la cuota líquida mínima minorada en
los pagos a cuenta. -/
def cuotaDiferencial (cuotaLiquida : Centimos) (p : PagosACuenta) : Centimos :=
  restarTruncado cuotaLiquida p.total

/-- [LIS 41, párrafo 2.º] Exceso que la Administración tributaria devuelve de oficio cuando los pagos a
cuenta superan la cuota líquida. -/
def importeADevolver (cuotaLiquida : Centimos) (p : PagosACuenta) : Centimos :=
  restarTruncado p.total cuotaLiquida

example : PagosACuenta.total
    { retencionesACuenta := euros 1000, ingresosACuenta := euros 2000, pagosFraccionados := euros 3000 } =
      euros 6000 := by decide
example : cuotaDiferencial (euros 10000) { pagosFraccionados := euros 6000 } = euros 4000 := by decide
example : cuotaDiferencial (euros 10000) { pagosFraccionados := euros 12000 } = 0 := by decide
example : importeADevolver (euros 10000) { pagosFraccionados := euros 12000 } = euros 2000 := by decide
example : importeADevolver (euros 10000) { pagosFraccionados := euros 6000 } = 0 := by decide

/-- [LIS 41] Cuando los pagos a cuenta superan la cuota líquida, no hay nada que ingresar: la cuota
diferencial es cero. -/
theorem conPagosQueSuperanLaCuota_noHayIngreso (c : Centimos) (p : PagosACuenta)
    (h : c ≤ p.total) : cuotaDiferencial c p = 0 := by
  unfold cuotaDiferencial restarTruncado
  exact Nat.sub_eq_zero_of_le h

/-- [LIS 41, párrafo 2.º] El exceso de los pagos a cuenta sobre la cuota líquida se devuelve de
oficio. -/
theorem elExcesoSeDevuelveDeOficio (c : Centimos) (p : PagosACuenta) (h : c ≤ p.total) :
    importeADevolver c p = p.total - c ∧ cuotaDiferencial c p = 0 := by
  constructor
  · unfold importeADevolver restarTruncado
    rfl
  · unfold cuotaDiferencial restarTruncado
    exact Nat.sub_eq_zero_of_le h

/-- [LIS 41] No se ingresa y se devuelve a la vez: la cuota diferencial o la devolución, pero no las
dos. -/
theorem noSeIngresaYSeDevuelveALaVez (c : Centimos) (p : PagosACuenta) :
    cuotaDiferencial c p = 0 ∨ importeADevolver c p = 0 := by
  unfold cuotaDiferencial importeADevolver restarTruncado
  rcases Nat.le_total c p.total with h | h
  · exact Or.inl (Nat.sub_eq_zero_of_le h)
  · exact Or.inr (Nat.sub_eq_zero_of_le h)

/-- [LIS 40.5] El pago fraccionado tiene la consideración de deuda tributaria. -/
inductive NaturalezaDelPagoFraccionado where
  /-- [LIS 40.5] Deuda tributaria. -/
  | deudaTributaria
  deriving Repr, DecidableEq

/-- [LIS 40.5] El pago fraccionado es deuda tributaria y, por ello, se deduce de la cuota líquida como
pago a cuenta. -/
def naturalezaDelPagoFraccionado : NaturalezaDelPagoFraccionado := .deudaTributaria

example : naturalezaDelPagoFraccionado = .deudaTributaria := by decide

end LeyEspanola.IS.TiposCuotaYDeducciones
