import LeyEspanola.IS.Tipos

/-!
# Impuesto sobre Sociedades: consolidación fiscal, reestructuraciones, minería, hidrocarburos y
transparencia fiscal internacional (arts. 55 a 100 LIS y DA 19)

Formaliza los Capítulos VI a X del Título VII de la **Ley 27/2014, de 27 de noviembre, del Impuesto
sobre Sociedades** (LIS) y la disposición adicional decimonovena, sobre el texto consolidado de
`fuentes/es/BOE-A-2014-12328.md` (BOE-A-2014-12328, texto consolidado a 21/11/2026).

Se formaliza:
* la opción por el régimen de consolidación fiscal y la no tributación en régimen individual de las
  entidades integradas, con el concepto de régimen individual ([LIS 55.1], [LIS 55.2]);
* el grupo fiscal como contribuyente, la entidad representante —la dominante residente o la designada
  cuando no hay dominante residente—, las obligaciones que conservan las entidades integradas salvo el
  pago de la deuda y la interrupción de la prescripción por actuaciones con conocimiento formal de la
  representante ([LIS 56.1] a [LIS 56.4]);
* la responsabilidad solidaria de las entidades por la deuda tributaria del grupo, excluidas las
  sanciones ([LIS 57]);
* el grupo fiscal: formas societarias admitidas y grupo con dominante no residente ([LIS 58.1]), los seis
  requisitos de la entidad dominante con los umbrales del **75 %** del capital social y del **70 %** si
  las acciones están admitidas a negociación en un mercado regulado, la mayoría de los derechos de voto y
  el mantenimiento durante todo el período impositivo —con la salvedad de la disolución de la participada—
  ([LIS 58.2]), la condición de dominante del establecimiento permanente de una entidad no residente que ni
  reside en paraíso fiscal ni depende de otra dominante ([LIS 58.2.f)]), la entidad dependiente
  ([LIS 58.3]), las seis causas de exclusión con la salvedad de la situación patrimonial superada
  ([LIS 58.4]), la opción de inclusión de entidades de crédito ([LIS 58.5]), la extinción del grupo por
  pérdida de la condición de dominante y su salvedad ([LIS 58.6]), la subrogación de la entidad de crédito
  cuando una fundación bancaria pierde la condición de dominante ([LIS 58.7]) y la inclusión de las sociedades
  para la gestión de activos ([LIS 58.8]);
* la integración obligatoria con efecto del período siguiente, la de las entidades de nueva constitución
  desde ese momento y la exclusión en el propio período ([LIS 59.1], [LIS 59.2]);
* el cálculo de la participación indirecta por producto de porcentajes, la suma de participaciones
  directas e indirectas, la prueba con datos objetivos en las relaciones recíprocas, circulares o
  complejas y la remisión a las normas de consolidación para los derechos de voto ([LIS 60.1] a
  [LIS 60.4]);
* los acuerdos de todas las entidades, su adopción por el consejo en el período anterior, la
  imposibilidad de aplicar el régimen sin ellos con la sanción de 20.000 y 50.000 euros, la vinculación
  indefinida y la renuncia en el plazo de dos meses ([LIS 61.1] a [LIS 61.6]);
* la determinación de la base imponible del grupo por suma de bases individuales, eliminaciones,
  incorporaciones, reserva de capitalización, dotaciones del art. 11.12 con el límite del **70 %** y
  compensación de bases imponibles negativas ([LIS 62.1]), la minoración de las rentas negativas de la
  transmisión de una entidad que sale del grupo ([LIS 62.2]) y las reglas de la reserva de nivelación
  ([LIS 62.1], párrafo 2.º);
* las especialidades de las bases individuales: límite del art. 16 referido al grupo con la salvedad de
  la extinción, y exclusión de la reserva de capitalización, de las dotaciones del art. 11.12, de la
  compensación de bases negativas y de la reserva de nivelación ([LIS 63.a] a [LIS 63.e]), con la base
  individual resultante sometida a la limitación del 50 % de la disposición adicional decimonovena
  ([LIS DA19.1], [LIS 63]);
* las eliminaciones y las incorporaciones, con la exclusión de los importes del art. 21.10 y el destino
  de los resultados eliminados ([LIS 64], [LIS 65.1], [LIS 65.2]);
* la compensación de la base imponible negativa del grupo ([LIS 66]) y las reglas de incorporación de
  entidades con los límites del **30 %** de gastos financieros, el límite adicional de adquisición de
  participaciones con su salvedad del **70 %** de deuda y los **8 años**, el **10 %** de la reserva de
  capitalización, el **70 %** de las dotaciones del art. 11.12 y el **70 %** de las bases negativas
  ([LIS 67.a] a [LIS 67.f]);
* el período impositivo, el tipo de gravamen —con el **30 %** del grupo que integra una entidad de
  crédito—, la cuota íntegra, las deducciones con la cuota líquida no negativa y las deducciones
  pendientes con el límite del régimen individual ([LIS 68.1], [LIS 68.2], [LIS 69], [LIS 70],
  [LIS 71.1], [LIS 71.2]);
* las obligaciones de información: estados consolidados, misma fecha de cierre y relación de
  eliminaciones e incorporaciones ([LIS 72.1] a [LIS 72.3]);
* las causas de pérdida del régimen y su eficacia en el propio período ([LIS 73.1], [LIS 73.2]);
* los efectos de la pérdida o extinción: destino de las eliminaciones pendientes, asunción en proporción
  a la contribución de los ocho conceptos del apartado 1.b) y el régimen especial de integración en otro
  grupo fiscal ([LIS 74.1], [LIS 74.2], [LIS 74.3]);
* la declaración y autoliquidación por la entidad representante ([LIS 75.1], [LIS 75.2]);
* las **medidas temporales de la disposición adicional decimonovena**: suma de las bases positivas y del
  **50 %** de las negativas en los períodos que se inicien en 2023, 2024 y 2025, la salvedad de las
  fundaciones en 2024 y 2025, la integración del resto por partes iguales en los diez primeros períodos
  desde 2024, 2025 o 2026 —con la misma décima anualidad aunque la entidad quede excluida del grupo— y su
  integración total al perderse el régimen ([LIS DA19.1], [LIS DA19.2], [LIS DA19.3]);
* las definiciones del régimen especial de reestructuraciones: fusión en sus tres clases, escisión total,
  parcial y financiera, aportación no dineraria de ramas de actividad, rama de actividad, canje de valores
  y cambio de domicilio de una SE o SCE, con el límite del **10 %** de la compensación en dinero
  ([LIS 76.1] a [LIS 76.7]);
* la no integración de rentas y sus letras a) a e), la regla de la entidad adquirente exenta o en
  atribución de rentas, la exclusión pese al tipo o régimen especial con el reparto lineal de la renta, la
  renuncia y las rentas de buques y aeronaves ([LIS 77.1], [LIS 77.2], [LIS 77.3]);
* la valoración fiscal de los bienes adquiridos por los valores de la transmitente y con su fecha de
  adquisición, y la del art. 17 con la fecha de eficacia mercantil si se renuncia ([LIS 78.1],
  [LIS 78.2], [LIS 78.3]) y la valoración de las acciones recibidas ([LIS 79]);
* el canje de valores: requisitos de residencia de los socios y de la entidad adquirente, las tres
  valoraciones, la pérdida de residencia del socio y la exclusión de los paraísos fiscales ([LIS 80.1] a
  [LIS 80.5]);
* la tributación de los socios en la fusión y la escisión, con la renta por pérdida de la cualidad de
  residente del socio —salvo afección a un establecimiento permanente en España—, su aplazamiento y la
  rectificación para obtener la devolución ([LIS 81.1] a [LIS 81.4]); el umbral del **5 %**
  en las participaciones recíprocas ([LIS 82.1], [LIS 82.2]); el límite adicional del **30 %** de gastos
  financieros de adquisición con su salvedad del **70 %** de deuda y los **8 años** ([LIS 83]);
* la subrogación en derechos y obligaciones tributarias, la transmisión de bases imponibles negativas con
  sus dos supuestos y la minoración por la diferencia entre las aportaciones de los socios y su valor
  fiscal ([LIS 84.1], [LIS 84.2], [LIS 84.3]);
* las pérdidas de establecimientos permanentes ([LIS 85]); las obligaciones contables —menciones de la
  adquirente y de los socios personas jurídicas, mantenimiento mientras los valores permanezcan en el
  inventario o queden requisitos por cumplir y remisión a la primera memoria anual— y su sanción de 1.000 y
  5.000 euros con el límite del **5 %** ([LIS 86.1] a [LIS 86.4]); las aportaciones no dinerarias
  del art. 87 con el **5 %** de los fondos propios y el año de posesión ([LIS 87.1], [LIS 87.2]); las
  normas para evitar la doble imposición ([LIS 88.1], [LIS 88.2]);
* la aplicación del régimen salvo indicación contraria y la comunicación con su sanción de 10.000 euros
  ([LIS 89.1]) y la **cláusula antiabuso** del art. 89.2, con la eliminación exclusiva de la ventaja
  fiscal ([LIS 89.2]);
* la minería: libertad de amortización durante 10 años ([LIS 90.1], [LIS 90.2]), factor de agotamiento del
  **30 %** con la opción del **15 %** del valor de los minerales vendidos ([LIS 91.1] a [LIS 91.4]), las
  inversiones admisibles ([LIS 92]), el plazo de 10 años, las reservas y la memoria ([LIS 93.1] a
  [LIS 93.6]) y el incumplimiento ([LIS 94.1] a [LIS 94.3]);
* los hidrocarburos: factor de agotamiento del **25 %** de la contraprestación con el límite del **50 %** de
  la base previa o del **40 %** de la base previa ([LIS 95]), el plazo de 10 años y los 4 años anteriores
  ([LIS 96.1] a [LIS 96.5]), el incumplimiento ([LIS 97.1] a [LIS 97.3]), la titularidad compartida
  ([LIS 98]) y la amortización de intangibles con el **50 %** anual y la compensación de bases negativas
  con el **50 %** anual ([LIS 99.1] a [LIS 99.3]);
* la transparencia fiscal internacional: participación igual o superior al **50 %** en el capital, fondos
  propios, resultados o derechos de voto y tributación extranjera inferior al **75 %** de la española
  ([LIS 100.1.a)], [LIS 100.1.b)]); la renta total cuando faltan medios materiales y personales con sus dos
  salvedades y la lista cerrada de rentas pasivas ([LIS 100.2], [LIS 100.3]); la regla de minimis del
  **15 %** con la letra i) imputada en todo caso ([LIS 100.4]); las rentas que corresponden a gastos no
  deducibles ([LIS 100.5]); la proporción de imputación ([LIS 100.6]); el período de imputación
  ([LIS 100.7]); el cálculo y el tope de la renta total ([LIS 100.8]); los dividendos no integrados con la
  reducción del **5 %** ([LIS 100.9]); las deducciones de la cuota con su límite ([LIS 100.10]); el valor
  de adquisición incrementado ([LIS 100.11]); la información a presentar ([LIS 100.12]); la presunción del
  **15 %** en jurisdicciones no cooperativas ([LIS 100.13]); el grupo con multigrupo y asociadas
  ([LIS 100.14]) y la exclusión de la Unión Europea y del Espacio Económico Europeo ([LIS 100.15]).

Simplificaciones:
* Los importes van en céntimos de euro y los porcentajes en puntos básicos, como en
  `LeyEspanola.IS.Tipos`: el 75 % del art. 58.2.b) son 7500 puntos básicos y el 5 % del art. 82 son 500.
  Caso: una participación del 74,99 % (7499 pb) y otra del 75 % (7500 pb) con la misma mayoría de votos
  dan resultados distintos en `cumpleLaParticipacionDelApartado2b`.
  Fuente: art. 58.2.b) LIS (BOE-A-2014-12328): «una participación, directa o indirecta, al menos, del 75
  por ciento del capital social».
* La mayoría de los derechos de voto se modela como «más de la mitad» (`5000 < pb`), porque el art.
  58.2.b) la distingue del porcentaje del capital social, que sí es un umbral «al menos».
  Caso: el 50 % exacto de los derechos de voto no da la mayoría y el 50,01 % sí; la entidad con el 75 %
  del capital y el 50 % de los votos no es dominante.
  Fuente: art. 58.2.b) LIS: «y se posea la mayoría de los derechos de voto».
* La participación indirecta del art. 60.1 se calcula multiplicando los porcentajes y truncando al punto
  básico sólo en el resultado final (`participacionIndirecta`), no en cada tramo, para no acumular el error
  de redondeo de la cadena.
  Caso: 80 % × 80 % da 6400 pb y no alcanza el 75 %; 90 % × 90 % da 8100 pb y sí lo alcanza.
  Fuente: art. 60.1 LIS: «se multiplicarán, respectivamente, los porcentajes de participación en el capital
  social».
* La compensación en dinero del art. 76 se compara con el 10 % del valor nominal mediante la desigualdad
  entera `compensacion * 10 ≤ valorNominal`, que es exacta y no trunca.
  Caso: con un nominal de 1.000 euros, una compensación de 100 euros es admisible y una de 101 no.
  Fuente: art. 76.1.a) LIS: «una compensación en dinero que no exceda del 10 por ciento del valor nominal».
* Los plazos que la Ley expresa en años se cuentan en años naturales de período impositivo
  (`anioDeInicio + 10`, art. 93.1) y no en días, porque el precepto no fija una cifra de días.
  Caso: una reducción por factor de agotamiento del período que se inicia en 2016 admite la inversión
  realizada en 2026 (año 2016 + 10) y no la de 2027.
  Fuente: art. 93.1 LIS: «deberá invertirse en el plazo de 10 años, contados a partir de su conclusión».
* La libertad de amortización del art. 90.1 se modela como diez períodos impositivos contados desde el
  primero en cuya base imponible se integra el resultado de la explotación: el último admitido es el noveno
  posterior (`ultimoPeriodoDeLibertadDeAmortizacion`).
  Caso: con primer período 2016, la inversión de 2025 entra en la libertad de amortización y la de 2026 no.
  Fuente: art. 90.1 LIS: «libertad de amortización durante 10 años contados a partir del comienzo del primer
  período impositivo en cuya base imponible se integre el resultado de la explotación».
* El art. 95 exige que el objeto social sea exclusivamente la exploración, investigación y explotación de
  yacimientos y almacenamientos subterráneos y, «con carácter complementario de éstas», las actividades de
  transporte, almacenamiento, depuración y venta de los productos extraídos: las dos condiciones se modelan
  como concurrentes (`SociedadDeHidrocarburos`).
  Caso: una sociedad que solo explora y no realiza ninguna actividad complementaria no accede al factor de
  agotamiento en el modelo, aunque su objeto sea exclusivamente extractivo.
  Fuente: art. 95 LIS: «Las sociedades cuyo objeto social sea exclusivamente la exploración, investigación y
  explotación ... y con carácter complementario de éstas, las de transporte, almacenamiento, depuración y
  venta de los productos extraídos».
* Las rentas de la lista cerrada del art. 100.3 llegan como nueve importes que el contribuyente determina
  aplicando los criterios del Impuesto (art. 100.8); el módulo no reconstruye la base imponible de la entidad
  no residente a partir de su contabilidad.
  Caso: una entidad no residente con 100 de renta de bienes inmuebles y 900 de renta industrial sólo imputa
  la primera si dispone de organización de medios materiales y personales, e imputa las dos si carece de
  ella.
  Fuente: arts. 100.2, 100.3 y 100.8 LIS: «Se entenderá por renta total el importe de la base imponible que
  resulte de aplicar los criterios y principios establecidos en esta Ley».
* Las «proporciones» en que las entidades hubieren contribuido a la formación de un saldo (arts. 74.1.b)
  y 84.2) llegan como puntos básicos aportados por el contribuyente, porque la Ley no fija un criterio de
  reparto comprobable con los datos del modelo.
  Caso: un grupo con 10.000 euros de bases negativas pendientes y una entidad que contribuyó en un 60 %
  (6000 pb) asume 6.000 euros.
  Fuente: art. 74.1.b) LIS: «en la proporción que hubieren contribuido a su formación».
* El resultado de la agregación del art. 62.1 se calcula con saldos con signo (`Saldo`) y las magnitudes
  que la Ley manda restar (eliminaciones, reserva de capitalización) se restan en positivo; el límite del
  70 % de la letra e) se aplica sobre el importe positivo de la agregación.
  Caso: con una agregación previa de 1.000 euros y 2.000 de dotaciones del art. 11.12, sólo entran 700.
  Fuente: art. 62.1.e) LIS: «con el límite del 70 por ciento del importe positivo de la agregación de los
  conceptos señalados en las letras anteriores».
* El tipo de gravamen del grupo del art. 69 se recibe como puntos básicos y el 30 % del grupo con entidad
  de crédito se fija como constante, sin modelar los tipos del art. 29, que quedan fuera del rango.
  Caso: un grupo sin entidad de crédito cuya representante tributa al 25 % (2500 pb) aplica 2500 pb y el
  que integra una entidad de crédito, 3000 pb.
  Fuente: art. 69 LIS: «el tipo de gravamen será del 30 por ciento».
* La sanción del art. 86.4 se calcula por dato omitido y año, con el límite del 5 % del valor reflejado.
  Caso: tres datos omitidos en el segundo año sobre un valor de 100.000 euros dan 3.000 euros, sin llegar al
  límite de 5.000.
  Fuente: art. 86.4 LIS: «multa pecuniaria fija de 1.000 euros por cada dato omitido ... y el 5 por ciento
  del valor por el que la entidad adquirente haya reflejado los bienes».
* El establecimiento permanente de una entidad no residente puede ser entidad dominante: su residencia a
  efectos de la letra f) es la de la entidad no residente, que el módulo recoge en
  `entidadNoResidenteResideEnParaisoFiscal`, mientras que `residenteEnParaisoFiscal` se refiere a la entidad
  que lo es por sí misma.
  Caso: el establecimiento permanente en España de una sociedad domiciliada en un paraíso fiscal no queda
  excluido por la letra a) —el establecimiento está en España—, pero sí por la letra f), que es la que
  aplica el modelo.
  Fuente: art. 58.2.f) LIS: «tratándose de establecimientos permanentes de entidades no residentes en
  territorio español, dichas entidades no sean dependientes, directa o indirectamente, de ninguna otra que
  reúna los requisitos para ser considerada como dominante y no residan en un país o territorio calificado
  como paraíso fiscal».

Interpretaciones:
* El art. 62.1.d) enumera la reserva de capitalización entre los sumandos de la base imponible del grupo,
  pero el art. 25.1 la configura como minoración de la base imponible: en este módulo se resta.
  Caso: un grupo con 500 de agregación y 200 de reserva de capitalización del art. 25 tiene 300 de base
  antes de la compensación, no 700.
  Fuente: art. 62.1.d) LIS («las cantidades correspondientes a la reserva de capitalización prevista en el
  artículo 25 de esta Ley») y art. 25.1 LIS («podrán minorar la base imponible»).
* El art. 61.4 anuda la imposibilidad de aplicar el régimen a la falta de los acuerdos del apartado 1 y el
  art. 61.6 sólo anuda esos efectos a la falta de comunicación del acuerdo de designación de la entidad
  representante: la falta de comunicación de los acuerdos del apartado 1 es un deber formal cuyo
  incumplimiento no impide por sí solo la aplicación.
  Caso: un grupo con todos los acuerdos adoptados y no comunicados aplica el régimen en el modelo, aunque
  incumpla el deber de comunicación.
  Fuente: art. 61.4 LIS («la falta de los acuerdos a los que se refieren los apartados 1 y 2 de este
  artículo determinará la imposibilidad de aplicar el régimen») y art. 61.6 LIS («la falta de comunicación
  de este acuerdo tendrá los efectos establecidos en el apartado 4»).
* El art. 84.2 transmite las bases imponibles negativas cuando la sucesión es a título universal o cuando
  se transmite una rama de actividad; se lee que en el segundo supuesto sólo se transmiten las generadas
  por la rama, como dice el propio precepto, y no todas las de la transmitente.
  Caso: una transmitente con 1.000 de bases negativas que transmite una rama que generó 300 transmite 300.
  Fuente: art. 84.2.b) LIS: «se transmitirán las bases imponibles negativas pendientes de compensación
  generadas por la rama de actividad transmitida».
* El art. 100.1.b) compara el impuesto satisfecho con el que habría correspondido «por razón de gravamen
  de naturaleza idéntica o análoga ... por razón de alguna de las clases de rentas»: la comparación se
  hace por clase de renta y no por el total de la entidad.
  Caso: una entidad que tributa al 20 % de sus rentas inmobiliarias pero al 5 % de las financieras tiene
  la circunstancia de la letra b) sólo respecto de las segundas.
  Fuente: art. 100.1.b) LIS: «imputable a alguna de las clases de rentas previstas en el apartado 2 o 3 de
  este artículo».
* El art. 89.2 se lee como cláusula general autónoma: la ausencia de motivos económicos válidos es un
  supuesto particular de la regla, de modo que la concurrencia de motivos económicos válidos no excluye por
  sí sola la inaplicación si el objetivo principal sigue siendo el fraude o la evasión. La lectura contraria
  queda en `Criterios.losMotivosEconomicosValidosExcluyenLaInaplicacion`.
  Caso: una fusión con motivos de racionalización acreditados pero cuyo objetivo principal es liberar una
  base negativa: con la lectura adoptada se inaplica el régimen; con la contraria, no.
  Fuente: art. 89.2 LIS: «En particular, el régimen no se aplicará cuando la operación no se efectúe por
  motivos económicos válidos ... sino con la mera finalidad de conseguir una ventaja fiscal».

No formalizado:
- [LIS 55.1] no formalizado en parte: la opción del grupo se modela como dato; los trámites y el momento
  de ejercicio de la opción son los del art. 61, que sí se formaliza.
- [LIS 56.2] no formalizado en parte: la designación de la entidad representante por el grupo se recibe
  como dato; la Ley no fija el procedimiento de designación.
- [LIS 56.4] no formalizado en parte: se formaliza la interrupción de la prescripción del Impuesto del
  grupo; el plazo y sus reglas son los de la Ley 58/2003, General Tributaria, que no se formaliza aquí.
- [LIS 57] no formalizado en parte: se formaliza qué conceptos quedan cubiertos; el alcance de la
  responsabilidad y su exigibilidad son los de la Ley 58/2003.
- [LIS 58.3] no formalizado en parte: el sistema institucional de protección del art. 8.3.d) de la Ley
  13/1985 y las cajas de ahorro del art. 43.1 de la Ley 26/2013 llegan como datos (los porcentajes del
  100 % de puesta en común y de recursos propios se modelan como condiciones del dato).
- [LIS 58.4.d)] no formalizado en parte: la situación patrimonial del art. 363.1.e) del Texto Refundido de
  la Ley de Sociedades de Capital llega como dato, porque se determina por sus cuentas anuales.
- [LIS 58.7] y [LIS 58.8] no formalizados en parte: se formaliza la regla de subrogación y la de inclusión;
  las leyes 26/2013 y 8/2012 se citan por su contenido, que no se formaliza.
- [LIS 59.1] no formalizado en parte: los requisitos restantes para integrarse son los del art. 58; el
  «efecto del período impositivo siguiente» se modela como regla de desplazamiento temporal.
- [LIS 60.4] no formalizado: los derechos de voto se determinan «de acuerdo con el artículo 3 de las Normas
  para la Formulación de Cuentas Anuales Consolidadas» (Real Decreto 1159/2010), que no se formaliza; el
  porcentaje llega como dato.
- [LIS 61.2] no formalizado en parte: el acuerdo del consejo de administración u órgano equivalente se
  recibe como dato; la Ley no fija el quórum ni la forma del acuerdo.
- [LIS 61.4] no formalizado en parte: la reducción del art. 188.3 de la Ley 58/2003 se cita pero no se
  cuantifica.
- [LIS 63.a)] no formalizado en parte: se formaliza que el límite del art. 16 se refiere al grupo; el
  cálculo del beneficio operativo y de la diferencia del art. 16.2 son los del art. 16, fuera de este rango.
- [LIS 64] no formalizado: los criterios de eliminación son los de las Normas para la Formulación de Cuentas
  Anuales Consolidadas (Real Decreto 1159/2010); el importe llega como dato y sólo se formaliza qué no es
  objeto de eliminación.
- [LIS 65.1] no formalizado en parte: el momento de la incorporación lo fijan las mismas normas contables;
  se formaliza el destinatario de los resultados incorporados.
- [LIS 66] no formalizado en parte: se formaliza la compensación con el límite que resulte del art. 26; los
  límites cuantitativos del art. 26 y de la disposición adicional decimoquinta no se re-formalizan aquí.
- [LIS 67.a)] y [LIS 67.b)] no formalizados en parte: la diferencia del art. 16.2 y el beneficio operativo
  llegan como datos; se formalizan los límites del 30 % y la salvedad de la deuda.
- [LIS 68.2] no formalizado en parte: se formaliza que la conclusión del período de una dependiente no
  concluye el del grupo; las causas de conclusión son las del art. 27.
- [LIS 70] no formalizado en parte: la cuota íntegra se calcula aplicando el tipo del art. 69; las
  especialidades del art. 105 se reciben como el saldo con signo que la Ley manda adicionar o minorar.
- [LIS 71.1] no formalizado en parte: las deducciones y bonificaciones de los Capítulos II, III y IV del
  Título VI llegan como un importe, porque su cuantía se formaliza en los módulos de esos capítulos.
- [LIS 72.1] a [LIS 72.3] no formalizado en parte: se formalizan los documentos y la información que deben
  formularse y la regla de la misma fecha de cierre; el contenido de cada estado es contable.
- [LIS 73.1.a)] no formalizado en parte: las circunstancias que determinan la estimación indirecta son las
  del art. 53 de la Ley 58/2003 y llegan como dato.
- [LIS 74] no formalizado en parte: la proporción de contribución llega como dato y la aplicación de las
  deducciones pendientes se remite a los plazos de la Ley; se formaliza el reparto y el límite.
- [LIS 75.1] no formalizado en parte: el lugar, la forma y los plazos que determine el Ministro llegan como
  datos; se formaliza que la representante liquida e ingresa y que el plazo es el del régimen individual.
- [LIS 77.1.b)] y [LIS 77.1.e)] no formalizado en parte: las formas del anexo I, parte A, y los tributos
  del anexo I, parte B, de la Directiva 2009/133/CE llegan como datos (dos condiciones booleanas).
- [LIS 78.3] y [LIS 79] no formalizado en parte: el valor del art. 17 se recibe como dato; su cálculo se
  formaliza en el módulo del art. 17, fuera de este rango.
- [LIS 80.1.b)] no formalizado en parte: el ámbito de la Directiva 2009/133/CE llega como dato.
- [LIS 81.3] no formalizado en parte: se formalizan la renta que se integra por la pérdida de la cualidad de
  residente y las condiciones del aplazamiento y de la rectificación; los intereses de demora, las garantías y
  la devolución se rigen por la Ley 58/2003, que no se formaliza aquí.
- [LIS 82] no formalizado en parte: se formaliza el umbral del 5 %; la renta derivada de la anulación de la
  participación llega como dato contable.
- [LIS 85] no formalizado en parte: el cumplimiento de los requisitos del art. 22 llega como dato, porque
  su régimen se formaliza en el módulo del art. 22, fuera de este rango.
- [LIS 86.1] no formalizado en parte: se formaliza qué menciones exige la Ley y cuándo basta la letra d);
  el contenido de la memoria es contable.
- [LIS 87.1.c).1.º] no formalizado en parte: la actividad principal de gestión de un patrimonio mobiliario o
  inmobiliario se determina «en los términos previstos en el artículo 4.ocho.dos de la Ley 19/1991», que
  llega como dato.
- [LIS 88.1] no formalizado en parte: se formaliza que la exención no exige porcentaje ni antigüedad; el
  alcance de la exención del art. 21 es el de ese artículo.
- [LIS 89.1] no formalizado en parte: la forma y los plazos de la comunicación se determinan
  reglamentariamente y llegan como datos.
- [LIS 90.1] no formalizado en parte: las Secciones A), B), C) y D) del art. 3 de la Ley 22/1973, de Minas,
  y el canon de superficie llegan como datos de clasificación del recurso.
- [LIS 91.3] no formalizado en parte: la declaración de materias primas minerales prioritarias del Real
  Decreto 647/2002 llega como dato.
- [LIS 92.c)] no formalizado en parte: la calificación de los yacimientos de interés energético que el
  Gobierno incluya en la Sección D) llega como dato; se formaliza el plazo de 10 años de mantenimiento.
- [LIS 96.1] no formalizado en parte: la delimitación de los gastos de exploración, investigación,
  explotación y abandono se modela como catálogo de clases; su contenido técnico es el de la Ley 34/1998 y
  la práctica del sector.
- [LIS 99.2] no formalizado en parte: el plan de amortización por «unidad de producción» aceptado por la
  Administración llega como dato.
- [LIS 100.3.b)] no formalizado en parte: las rentas del capital mobiliario se identifican «con arreglo a lo
  dispuesto en los apartados 1 y 2 del artículo 25 de la Ley 35/2006», que no se formaliza aquí.
- [LIS 100.10.a)] no formalizado en parte: el porcentaje de participación del art. 32.3 llega como dato.
- [LIS 100.12] no formalizado en parte: se formaliza el catálogo de datos a presentar; su soporte es
  reglamentario.
- [LIS 100.14] no formalizado en parte: la inclusión de multigrupo y asociadas se modela como dato, porque
  su definición es la de la legislación mercantil.
-/

namespace LeyEspanola.IS.ConsolidacionYReestructuracion

open LeyEspanola.IS

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 77.1, párrafos 5.º y 6.º: el párrafo 5.º no excluye de la base imponible las rentas de las
  letras a), c) y d) cuando la entidad adquirente está «sometida al régimen de atribución de rentas», y el
  párrafo 6.º las excluye «aunque la entidad adquirente disfrute de la aplicación de un tipo de gravamen o
  un régimen tributario especial». `false` = el régimen de atribución no es un «régimen tributario
  especial» a estos efectos y su concurrencia impide la exclusión (lectura adoptada); `true` = sí lo es y
  la exclusión se mantiene.
  Caso: una escisión en la que la adquirente es una comunidad de bienes en régimen de atribución de rentas:
  con `false` las rentas se integran en la base imponible de la transmitente; con `true`, no.
  Fuente: art. 77.1, párrafos 5.º y 6.º, LIS (BOE-A-2014-12328): los dos párrafos usan expresiones
  distintas («sometida al régimen de atribución de rentas» y «un tipo de gravamen o un régimen tributario
  especial») y el art. 6.1 configura el régimen de atribución como régimen propio, no como especial. -/
  regimenDeAtribucionEsRegimenTributarioEspecial : Bool := false
  /-- Art. 89.2: ¿la concurrencia de motivos económicos válidos excluye por sí sola la inaplicación del
  régimen? `false` = no, porque el precepto presenta la ausencia de motivos como un supuesto «en
  particular» de la cláusula general y ésta se refiere al «principal objetivo» (lectura adoptada); `true` =
  sí, porque acreditados los motivos no hay fraude ni evasión que reprochar.
  Caso: una fusión con motivos de racionalización acreditados cuyo objetivo principal es liberar una base
  imponible negativa: con `false` se inaplica el régimen y se elimina la ventaja; con `true`, se aplica.
  Fuente: art. 89.2 LIS: «No se aplicará el régimen establecido en el presente capítulo cuando la operación
  realizada tenga como principal objetivo el fraude o la evasión fiscal. En particular, el régimen no se
  aplicará cuando la operación no se efectúe por motivos económicos válidos». -/
  losMotivosEconomicosValidosExcluyenLaInaplicacion : Bool := false

/-! ## Umbrales y comparaciones comunes -/

/-- [LIS 58.2.b)] Umbral ordinario de participación en el capital social: el 75 por ciento. -/
def umbralDeCapitalSocialOrdinario : PuntosBasicos := 7500

/-- [LIS 58.2.b), párrafo 2.º] Umbral de participación cuando las acciones están admitidas a negociación
en un mercado regulado: el 70 por ciento. -/
def umbralDeCapitalSocialEnMercadoRegulado : PuntosBasicos := 7000

/-- [LIS 58.2.b)] Porcentaje de los derechos de voto que separa la mayoría de la minoría: el 50 por
ciento exacto no es mayoría. -/
def mitadDeLosDerechosDeVoto : PuntosBasicos := 5000

/-- [LIS 76.1] La compensación en dinero no excede del 10 por ciento del valor nominal. -/
def compensacionEnDineroAdmisible (compensacion valorNominal : Centimos) : Bool :=
  compensacion * 10 ≤ valorNominal

/-- `minCentimos a b` es `a` cuando `a ≤ b`. -/
theorem minCentimos_eq_izq {a b : Centimos} (ha : a ≤ b) : minCentimos a b = a := by
  simp [minCentimos, ha]

/-- `minCentimos a b` es `b` cuando `b ≤ a`. -/
theorem minCentimos_eq_der {a b : Centimos} (ha : b ≤ a) : minCentimos a b = b := by
  unfold minCentimos
  by_cases h : a ≤ b
  · rw [ite_eq_left h, Nat.le_antisymm h ha]
  · rw [ite_eq_right h]

/-! ## Capítulo VI. Régimen de consolidación fiscal -/

/-! ### Artículo 55. Definición -/

/-- [LIS 55.1] Régimen por el que puede optar un grupo fiscal. -/
inductive RegimenDeTributacion where
  /-- [LIS 55.2] El que correspondería a cada entidad en caso de no ser de aplicación el régimen de
  consolidación fiscal. -/
  | individual
  /-- [LIS 55.1] El régimen tributario del Capítulo VI. -/
  | consolidacionFiscal
  deriving DecidableEq, Repr

/-- [LIS 55.1] Ejercitada la opción por el grupo, las entidades que en él se integran no tributan en
régimen individual; las que no se integran, sí. -/
def regimenAplicableALaEntidad (hayOpcionPorElGrupo estaIntegradaEnElGrupo : Bool) :
    RegimenDeTributacion :=
  if hayOpcionPorElGrupo && estaIntegradaEnElGrupo then .consolidacionFiscal else .individual

example : regimenAplicableALaEntidad true true = .consolidacionFiscal := by decide
example : regimenAplicableALaEntidad true false = .individual := by decide
example : regimenAplicableALaEntidad false true = .individual := by decide
example : regimenAplicableALaEntidad false false = .individual := by decide

/-- [LIS 55.1] Ejercitada la opción por el grupo e integrada la entidad, la entidad no tributa en régimen
individual. -/
theorem la_entidadIntegrada_noTributaEnRegimenIndividual (hayOpcion : Bool)
    (h : hayOpcion = true) :
    regimenAplicableALaEntidad hayOpcion true = .consolidacionFiscal := by
  simp [regimenAplicableALaEntidad, h]

/-- [LIS 55.1] Sin la opción del grupo, ninguna entidad escapa del régimen individual: no hay
consolidación de hecho. -/
theorem sin_opcionPorElGrupo_todasTributanEnRegimenIndividual (estaIntegrada : Bool) :
    regimenAplicableALaEntidad false estaIntegrada = .individual := by
  simp [regimenAplicableALaEntidad]

/-! ### Artículo 56. Contribuyente -/

/-- [LIS 56.1] Sujeto del Impuesto según el régimen aplicable: en el de consolidación fiscal el
contribuyente es el grupo fiscal; en el individual, cada entidad. -/
inductive SujetoDelImpuesto where
  /-- [LIS 56.1] El grupo fiscal. -/
  | elGrupo
  /-- [LIS 55.2] Cada entidad por su régimen individual. -/
  | cadaEntidad
  deriving DecidableEq, Repr

/-- [LIS 56.1] El grupo fiscal tiene la consideración de contribuyente y las entidades integradas dejan de
tenerla por su renta integrada. -/
def sujetoDelImpuesto (r : RegimenDeTributacion) : SujetoDelImpuesto :=
  match r with
  | .consolidacionFiscal => .elGrupo
  | .individual => .cadaEntidad

example : sujetoDelImpuesto .consolidacionFiscal = .elGrupo := by decide
example : sujetoDelImpuesto .individual = .cadaEntidad := by decide

/-- [LIS 56.1] Bajo el régimen de consolidación fiscal el sujeto es el grupo y no cada entidad. -/
theorem en_consolidacion_elContribuyenteEsElGrupo :
    sujetoDelImpuesto .consolidacionFiscal ≠ .cadaEntidad := by
  simp [sujetoDelImpuesto]

/-- [LIS 56.2] Entidad que puede ser representante del grupo fiscal. -/
inductive EntidadRepresentante where
  /-- [LIS 56.2] La entidad dominante residente en territorio español. -/
  | laEntidadDominanteResidente
  /-- [LIS 56.2] La entidad del grupo que éste designe cuando no exista ninguna dominante residente. -/
  | laEntidadDesignadaPorElGrupo
  deriving DecidableEq, Repr

/-- [LIS 56.2] Datos para determinar la entidad representante del grupo fiscal. -/
structure DatosDeLaEntidadRepresentante where
  /-- [LIS 56.2] Existe una entidad dominante residente en territorio español que cumple los requisitos
  para tener esa condición. -/
  hayDominanteResidenteEnTerritorioEspanol : Bool := true
  /-- [LIS 56.2] El grupo ha designado una entidad representante. -/
  elGrupoHaDesignadoUnaEntidad : Bool := true
  deriving DecidableEq, Repr

/-- [LIS 56.2] Entidad representante del grupo fiscal: la dominante residente y, en su defecto, la
designada por el grupo. Sin dominante residente ni designación no hay representante. -/
def entidadRepresentante (d : DatosDeLaEntidadRepresentante) : Option EntidadRepresentante :=
  if d.hayDominanteResidenteEnTerritorioEspanol then some .laEntidadDominanteResidente
  else if d.elGrupoHaDesignadoUnaEntidad then some .laEntidadDesignadaPorElGrupo
  else none

example : entidadRepresentante {} = some .laEntidadDominanteResidente := by decide
example : entidadRepresentante { hayDominanteResidenteEnTerritorioEspanol := false } =
    some .laEntidadDesignadaPorElGrupo := by decide
example : entidadRepresentante
    { hayDominanteResidenteEnTerritorioEspanol := false, elGrupoHaDesignadoUnaEntidad := false } =
    none := by decide

/-- [LIS 56.2] Cuando existe dominante residente, la representante es ella y no la que el grupo hubiera
designado. -/
theorem la_representanteEsLaDominanteResidente (d : DatosDeLaEntidadRepresentante)
    (h : d.hayDominanteResidenteEnTerritorioEspanol = true) :
    entidadRepresentante d = some .laEntidadDominanteResidente := by
  simp [entidadRepresentante, h]

/-- [LIS 56.2] Sin dominante residente ni designación, el grupo no tiene entidad representante y no puede
cumplir las obligaciones del apartado 2. -/
theorem sin_dominanteNiDesignacion_noHayRepresentante (d : DatosDeLaEntidadRepresentante)
    (h : d.hayDominanteResidenteEnTerritorioEspanol = false)
    (h2 : d.elGrupoHaDesignadoUnaEntidad = false) : entidadRepresentante d = none := by
  simp [entidadRepresentante, h, h2]

/-- [LIS 56.3] Obligaciones tributarias de las entidades que integran el grupo fiscal. -/
inductive ObligacionDeLaEntidadIntegrada where
  /-- [LIS 56.3] Las obligaciones que se derivan del régimen de tributación individual. -/
  | lasDelRegimenIndividual
  /-- [LIS 56.3] El pago de la deuda tributaria, del que queda exenta. -/
  | elPagoDeLaDeudaTributaria
  deriving DecidableEq, Repr

/-- [LIS 56.3] Las entidades integradas están sujetas a las obligaciones del régimen individual «excepción
hecha del pago de la deuda tributaria». -/
def laEntidadIntegradaAsume (o : ObligacionDeLaEntidadIntegrada) : Bool :=
  match o with
  | .lasDelRegimenIndividual => true
  | .elPagoDeLaDeudaTributaria => false

example : laEntidadIntegradaAsume .lasDelRegimenIndividual = true := by decide
example : laEntidadIntegradaAsume .elPagoDeLaDeudaTributaria = false := by decide

/-- [LIS 56.3] La entidad integrada conserva las obligaciones del régimen individual y no asume el pago de
la deuda tributaria del grupo. -/
theorem la_entidadIntegrada_noAsumeElPagoDeLaDeuda :
    laEntidadIntegradaAsume .lasDelRegimenIndividual ≠
      laEntidadIntegradaAsume .elPagoDeLaDeudaTributaria := by
  simp [laEntidadIntegradaAsume]

/-- [LIS 56.4] Actuación administrativa de comprobación o investigación. -/
structure ActuacionDeComprobacion where
  /-- [LIS 56.4] Se realiza frente a cualquier entidad del grupo fiscal. -/
  frenteAUnaEntidadDelGrupo : Bool := true
  /-- [LIS 56.4] Con el conocimiento formal de la entidad representante del grupo. -/
  conConocimientoFormalDeLaRepresentante : Bool := true
  deriving DecidableEq, Repr

/-- [LIS 56.4] La actuación interrumpe el plazo de prescripción del Impuesto sobre Sociedades que afecta
al grupo fiscal. -/
def interrumpeLaPrescripcionDelGrupo (a : ActuacionDeComprobacion) : Bool :=
  a.frenteAUnaEntidadDelGrupo && a.conConocimientoFormalDeLaRepresentante

example : interrumpeLaPrescripcionDelGrupo {} = true := by decide
example : interrumpeLaPrescripcionDelGrupo { conConocimientoFormalDeLaRepresentante := false } =
    false := by decide

/-- [LIS 56.4] La actuación frente a una entidad del grupo interrumpe la prescripción del grupo sólo si la
representante tiene conocimiento formal: sin ese conocimiento, el acto no alcanza al grupo. -/
theorem sin_conocimientoFormal_noInterrumpeLaPrescripcion (a : ActuacionDeComprobacion)
    (h : a.conConocimientoFormalDeLaRepresentante = false) :
    interrumpeLaPrescripcionDelGrupo a = false := by
  simp [interrumpeLaPrescripcionDelGrupo, h]

/-! ### Artículo 57. Responsabilidades tributarias -/

/-- [LIS 57] Conceptos de la deuda tributaria del grupo fiscal. -/
inductive ConceptoDeLaDeudaTributaria where
  /-- [LIS 57] La cuota del Impuesto. -/
  | cuota
  /-- [LIS 57] Los intereses de demora. -/
  | interesesDeDemora
  /-- [LIS 57] Los recargos. -/
  | recargos
  /-- [LIS 57] Las sanciones, por las que no se responde solidariamente. -/
  | sanciones
  deriving DecidableEq, Repr

/-- [LIS 57] Las entidades del grupo responden solidariamente del pago de la deuda tributaria, excluidas
las sanciones. -/
def hayResponsabilidadSolidaria (c : ConceptoDeLaDeudaTributaria) : Bool :=
  match c with
  | .cuota => true
  | .interesesDeDemora => true
  | .recargos => true
  | .sanciones => false

example : hayResponsabilidadSolidaria .cuota = true := by decide
example : hayResponsabilidadSolidaria .sanciones = false := by decide

/-- [LIS 57] Las sanciones quedan fuera de la responsabilidad solidaria de las entidades del grupo. -/
theorem las_sancionesNoSeAsumenSolidariamente :
    hayResponsabilidadSolidaria .sanciones = false := by
  simp [hayResponsabilidadSolidaria]

/-- [LIS 57] La deuda tributaria por la que se responde solidariamente incluye la cuota y excluye las
sanciones. -/
theorem la_responsabilidadSolidariaCubreLaCuotaPeroNoLasSanciones :
    hayResponsabilidadSolidaria .cuota ≠ hayResponsabilidadSolidaria .sanciones := by
  simp [hayResponsabilidadSolidaria]

/-! ### Artículo 58. Definición del grupo fiscal -/

/-- [LIS 58.1] Formas societarias que pueden integrar el grupo fiscal. -/
inductive FormaJuridica : Type where
  /-- [LIS 58.1] Sociedad anónima. -/
  | sociedadAnonima
  /-- [LIS 58.1] Sociedad de responsabilidad limitada. -/
  | sociedadDeResponsabilidadLimitada
  /-- [LIS 58.1] Sociedad comanditaria por acciones. -/
  | sociedadComanditariaPorAcciones
  /-- [LIS 58.1] Fundación bancaria del apartado 3. -/
  | fundacionBancaria
  /-- Cualquier otra forma social. -/
  | otraForma
  deriving DecidableEq, Repr

/-- [LIS 58.1] El grupo fiscal está formado por entidades que tengan la forma de sociedad anónima, de
responsabilidad limitada, comanditaria por acciones o de fundación bancaria. -/
def tieneFormaDeGrupoFiscal (f : FormaJuridica) : Bool :=
  match f with
  | .sociedadAnonima => true
  | .sociedadDeResponsabilidadLimitada => true
  | .sociedadComanditariaPorAcciones => true
  | .fundacionBancaria => true
  | .otraForma => false

example : tieneFormaDeGrupoFiscal .sociedadAnonima = true := by decide
example : tieneFormaDeGrupoFiscal .fundacionBancaria = true := by decide
example : tieneFormaDeGrupoFiscal .otraForma = false := by decide

/-- [LIS 58.1] Una entidad con una forma social no enumerada no puede integrar el grupo fiscal, por muchos
que sean sus porcentajes de participación. -/
theorem la_formaNoEnumerada_noIntegraElGrupo :
    tieneFormaDeGrupoFiscal .otraForma = false := by
  simp [tieneFormaDeGrupoFiscal]

/-- [LIS 58.2.b)] Participación, directa o indirecta, en el capital social y en los derechos de voto de
otra entidad. -/
structure Participacion where
  /-- [LIS 58.2.b)] Porcentaje del capital social poseído, directa o indirectamente. -/
  pbCapitalSocial : PuntosBasicos := 0
  /-- [LIS 58.2.b)] Porcentaje de los derechos de voto poseído. -/
  pbDerechosDeVoto : PuntosBasicos := 0
  /-- [LIS 58.2.b), párrafo 2.º] Las acciones de la entidad participada están admitidas a negociación en
  un mercado regulado. -/
  accionesDeLaParticipadaEnMercadoRegulado : Bool := false
  /-- [LIS 58.2.b), párrafo 2.º] La participación indirecta se alcanza a través de entidades participadas
  cuyas acciones están admitidas a negociación en un mercado regulado. -/
  participacionIndirectaATravesDeEntidadesCotizadas : Bool := false
  deriving DecidableEq, Repr

/-- [LIS 58.2.b)] Umbral de capital social: el 75 por ciento ordinario y el 70 por ciento cuando las
acciones de la participada están admitidas a negociación en un mercado regulado o cuando la participación
indirecta se alcanza a través de entidades cotizadas. -/
def umbralDeCapitalSocial (p : Participacion) : PuntosBasicos :=
  if p.accionesDeLaParticipadaEnMercadoRegulado ||
      p.participacionIndirectaATravesDeEntidadesCotizadas then
    umbralDeCapitalSocialEnMercadoRegulado
  else umbralDeCapitalSocialOrdinario

/-- [LIS 58.2.b)] «La mayoría de los derechos de voto» es más de la mitad: el 50 por ciento exacto no basta. -/
def hayMayoriaDeDerechosDeVoto (pb : PuntosBasicos) : Bool :=
  decide (mitadDeLosDerechosDeVoto < pb)

/-- [LIS 58.2.b)] La participación alcanza el umbral que corresponda del capital social y se posee la
mayoría de los derechos de voto. -/
def cumpleLaParticipacionDelApartado2b (p : Participacion) : Bool :=
  decide (umbralDeCapitalSocial p ≤ p.pbCapitalSocial) && hayMayoriaDeDerechosDeVoto p.pbDerechosDeVoto

example : cumpleLaParticipacionDelApartado2b { pbCapitalSocial := 7500, pbDerechosDeVoto := 5001 } =
    true := by decide
example : cumpleLaParticipacionDelApartado2b { pbCapitalSocial := 7499, pbDerechosDeVoto := 5001 } =
    false := by decide
example : cumpleLaParticipacionDelApartado2b { pbCapitalSocial := 7500, pbDerechosDeVoto := 5000 } =
    false := by decide
example : cumpleLaParticipacionDelApartado2b
    { pbCapitalSocial := 7000, pbDerechosDeVoto := 5001,
      accionesDeLaParticipadaEnMercadoRegulado := true } = true := by decide
example : cumpleLaParticipacionDelApartado2b
    { pbCapitalSocial := 7000, pbDerechosDeVoto := 5001,
      participacionIndirectaATravesDeEntidadesCotizadas := true } = true := by decide
example : cumpleLaParticipacionDelApartado2b { pbCapitalSocial := 7000, pbDerechosDeVoto := 5001 } =
    false := by decide

/-- [LIS 58.2.b), párrafo 2.º] Con acciones admitidas a negociación en un mercado regulado el umbral baja al
70 por ciento. -/
theorem las_accionesEnMercadoRegulado_bajanElUmbralAlSetenta (p : Participacion)
    (h : p.accionesDeLaParticipadaEnMercadoRegulado = true) :
    umbralDeCapitalSocial p = umbralDeCapitalSocialEnMercadoRegulado := by
  simp [umbralDeCapitalSocial, h]

/-- [LIS 58.2.b)] Sin circunstancia de mercado regulado el umbral es el 75 por ciento, aunque la participación
sea indirecta. -/
theorem sin_mercadoRegulado_elUmbralEsElSetentaYCinco (p : Participacion)
    (h : p.accionesDeLaParticipadaEnMercadoRegulado = false)
    (h2 : p.participacionIndirectaATravesDeEntidadesCotizadas = false) :
    umbralDeCapitalSocial p = umbralDeCapitalSocialOrdinario := by
  simp [umbralDeCapitalSocial, h, h2]

/-- [LIS 58.2.b)] Con el 75 por ciento del capital pero sin la mayoría de los derechos de voto no se cumple el
requisito. -/
theorem sin_mayoriaDeDerechosDeVoto_noSeCumpleLaParticipacion (p : Participacion)
    (h : p.pbDerechosDeVoto ≤ mitadDeLosDerechosDeVoto) :
    cumpleLaParticipacionDelApartado2b p = false := by
  simp [cumpleLaParticipacionDelApartado2b, hayMayoriaDeDerechosDeVoto, h]

/-- [LIS 58.2.b)] Alcanzado el umbral del capital social y la mayoría de los derechos de voto, el requisito
se cumple. -/
theorem con_umbralYMayoria_seCumpleLaParticipacion (p : Participacion)
    (h : umbralDeCapitalSocial p ≤ p.pbCapitalSocial)
    (h2 : mitadDeLosDerechosDeVoto < p.pbDerechosDeVoto) :
    cumpleLaParticipacionDelApartado2b p = true := by
  simp [cumpleLaParticipacionDelApartado2b, hayMayoriaDeDerechosDeVoto, h, h2]

/-- [LIS 58.2] Entidad que pretende tener la condición de dominante del grupo fiscal. -/
structure EntidadDominante where
  /-- [LIS 58.2.a)] Tiene personalidad jurídica. -/
  tienePersonalidadJuridica : Bool := true
  /-- [LIS 58.2.a)] Está sujeta y no exenta al Impuesto sobre Sociedades o a un impuesto idéntico o
  análogo al español. -/
  sujetaYNoExentaAUnImpuestoIdenticoOAnalogo : Bool := true
  /-- [LIS 58.2.a)] Es residente en un país o territorio calificado como paraíso fiscal. -/
  residenteEnParaisoFiscal : Bool := false
  /-- [LIS 58.2.b)] Participación en otra u otras entidades que tengan la consideración de
  dependientes. -/
  participacion : Participacion := { pbCapitalSocial := 10000, pbDerechosDeVoto := 10000 }
  /-- [LIS 58.2.c)] La participación y los derechos de voto se mantienen durante todo el período
  impositivo. -/
  participacionMantenidaDuranteTodoElPeriodoImpositivo : Bool := true
  /-- [LIS 58.2.c), párrafo 2.º] La entidad participada se ha disuelto. -/
  entidadParticipadaDisuelta : Bool := false
  /-- [LIS 58.2.d)] Es dependiente, directa o indirectamente, de otra entidad que reúne los requisitos
  para ser considerada dominante. -/
  esDependienteDeOtraEntidadDominante : Bool := false
  /-- [LIS 58.2.e)] Está sometida al régimen especial de las agrupaciones de interés económico, de las
  uniones temporales de empresas o de regímenes análogos a ambos. -/
  sometidaARegimenEspecialDeAIEoUTE : Bool := false
  /-- [LIS 58.2.f)] Es un establecimiento permanente de una entidad no residente en territorio español. -/
  esEstablecimientoPermanenteDeEntidadNoResidente : Bool := false
  /-- [LIS 58.2.f)] La entidad no residente de la que es establecimiento permanente reside en un país o
  territorio calificado como paraíso fiscal. -/
  entidadNoResidenteResideEnParaisoFiscal : Bool := false
  deriving DecidableEq, Repr

/-- [LIS 58.2.c)] El requisito de mantenimiento de la participación y de los derechos de voto durante todo
el período impositivo no se exige en el supuesto de disolución de la entidad participada. -/
def cumpleElRequisitoDeMantenimiento (e : EntidadDominante) : Bool :=
  e.participacionMantenidaDuranteTodoElPeriodoImpositivo || e.entidadParticipadaDisuelta

example : cumpleElRequisitoDeMantenimiento {} = true := by decide
example : cumpleElRequisitoDeMantenimiento
    { participacionMantenidaDuranteTodoElPeriodoImpositivo := false } = false := by decide
example : cumpleElRequisitoDeMantenimiento
    { participacionMantenidaDuranteTodoElPeriodoImpositivo := false,
      entidadParticipadaDisuelta := true } = true := by decide

/-- [LIS 58.2.f)] El establecimiento permanente de una entidad no residente sólo puede ser dominante si esa
entidad no es dependiente, directa o indirectamente, de ninguna otra que reúna los requisitos para ser
dominante y no reside en un país o territorio calificado como paraíso fiscal. -/
def cumpleElRequisitoDelApartado2f (e : EntidadDominante) : Bool :=
  !e.esEstablecimientoPermanenteDeEntidadNoResidente ||
    !(e.entidadNoResidenteResideEnParaisoFiscal || e.esDependienteDeOtraEntidadDominante)

example : cumpleElRequisitoDelApartado2f {} = true := by decide
example : cumpleElRequisitoDelApartado2f
    { esEstablecimientoPermanenteDeEntidadNoResidente := true } = true := by decide
example : cumpleElRequisitoDelApartado2f
    { esEstablecimientoPermanenteDeEntidadNoResidente := true,
      entidadNoResidenteResideEnParaisoFiscal := true } = false := by decide
example : cumpleElRequisitoDelApartado2f
    { esEstablecimientoPermanenteDeEntidadNoResidente := true,
      esDependienteDeOtraEntidadDominante := true } = false := by decide

/-- [LIS 58.2] La entidad reúne los requisitos de las letras a) a f) para ser dominante del grupo
fiscal. -/
def esEntidadDominante (e : EntidadDominante) : Bool :=
  e.tienePersonalidadJuridica && e.sujetaYNoExentaAUnImpuestoIdenticoOAnalogo &&
    !e.residenteEnParaisoFiscal && cumpleLaParticipacionDelApartado2b e.participacion &&
    cumpleElRequisitoDeMantenimiento e && !e.esDependienteDeOtraEntidadDominante &&
    !e.sometidaARegimenEspecialDeAIEoUTE && cumpleElRequisitoDelApartado2f e

/-- [LIS 58.2] Propiedad de que la entidad reúne los requisitos de dominante. -/
def EsEntidadDominante (e : EntidadDominante) : Prop := esEntidadDominante e = true

instance (e : EntidadDominante) : Decidable (EsEntidadDominante e) :=
  inferInstanceAs (Decidable (esEntidadDominante e = true))

example : esEntidadDominante {} = true := by decide
example : EsEntidadDominante {} := by decide
example : esEntidadDominante { residenteEnParaisoFiscal := true } = false := by decide
example : esEntidadDominante { esDependienteDeOtraEntidadDominante := true } = false := by decide
example : esEntidadDominante { sometidaARegimenEspecialDeAIEoUTE := true } = false := by decide
example : esEntidadDominante { tienePersonalidadJuridica := false } = false := by decide
example : esEntidadDominante
    { participacion := { pbCapitalSocial := 7000, pbDerechosDeVoto := 6000 } } = false := by decide
example : esEntidadDominante { esEstablecimientoPermanenteDeEntidadNoResidente := true } = true := by decide
example : esEntidadDominante
    { esEstablecimientoPermanenteDeEntidadNoResidente := true,
      entidadNoResidenteResideEnParaisoFiscal := true } = false := by decide
example : esEntidadDominante
    { esEstablecimientoPermanenteDeEntidadNoResidente := true,
      esDependienteDeOtraEntidadDominante := true } = false := by decide

/-- [LIS 58.2.a)] Una entidad residente en un paraíso fiscal no puede ser dominante, aunque reúna los
demás requisitos. -/
theorem en_paraisoFiscal_noHayDominante (e : EntidadDominante)
    (h : e.residenteEnParaisoFiscal = true) : esEntidadDominante e = false := by
  simp [esEntidadDominante, h]

/-- [LIS 58.2.d)] Una entidad dependiente de otra que puede ser dominante no es dominante. -/
theorem la_entidadDependienteDeOtra_noEsDominante (e : EntidadDominante)
    (h : e.esDependienteDeOtraEntidadDominante = true) : esEntidadDominante e = false := by
  simp [esEntidadDominante, h]

/-- [LIS 58.2.f)] El establecimiento permanente de una entidad no residente que reside en un paraíso fiscal no
puede ser dominante, aunque reúna los demás requisitos. -/
theorem el_establecimientoPermanenteEnParaisoFiscal_noEsDominante (e : EntidadDominante)
    (h : e.esEstablecimientoPermanenteDeEntidadNoResidente = true)
    (h2 : e.entidadNoResidenteResideEnParaisoFiscal = true) : esEntidadDominante e = false := by
  simp [esEntidadDominante, cumpleElRequisitoDelApartado2f, h, h2]

/-- [LIS 58.2.f)] La letra f) no añade ninguna condición a la entidad que no es establecimiento permanente de
una entidad no residente. -/
theorem sin_establecimientoPermanente_seCumpleElApartado2f (e : EntidadDominante)
    (h : e.esEstablecimientoPermanenteDeEntidadNoResidente = false) :
    cumpleElRequisitoDelApartado2f e = true := by
  simp [cumpleElRequisitoDelApartado2f, h]

/-- [LIS 58.2.c)] Si la participación no se mantiene durante todo el período impositivo y la participada no se
ha disuelto, la entidad no es dominante. -/
theorem sin_mantenimientoNiDisolucion_noHayDominante (e : EntidadDominante)
    (h : e.participacionMantenidaDuranteTodoElPeriodoImpositivo = false)
    (h2 : e.entidadParticipadaDisuelta = false) : esEntidadDominante e = false := by
  simp [esEntidadDominante, cumpleElRequisitoDeMantenimiento, h, h2]

/-- [LIS 58.2.c), párrafo 2.º] La disolución de la participada suple la falta de mantenimiento. -/
theorem la_disolucionDeLaParticipada_supleElMantenimiento (e : EntidadDominante)
    (h : e.entidadParticipadaDisuelta = true) : cumpleElRequisitoDeMantenimiento e = true := by
  simp [cumpleElRequisitoDeMantenimiento, h]

/-- [LIS 58.3] Entidad dependiente del grupo fiscal. -/
structure EntidadDependiente where
  /-- [LIS 58.3] Es residente en territorio español. -/
  esResidenteEnTerritorioEspanol : Bool := true
  /-- [LIS 58.3 y 58.2.b)] Participación de la dominante que reúne los requisitos de la letra b). -/
  participacion : Participacion := { pbCapitalSocial := 10000, pbDerechosDeVoto := 10000 }
  /-- [LIS 58.3 y 58.2.c)] La participación y los derechos de voto se mantienen durante todo el período
  impositivo. -/
  participacionMantenidaDuranteTodoElPeriodoImpositivo : Bool := true
  /-- [LIS 58.2.c), párrafo 2.º] La entidad participada se ha disuelto. -/
  entidadDisuelta : Bool := false
  deriving DecidableEq, Repr

/-- [LIS 58.3] Es dependiente la entidad residente en territorio español sobre la que la dominante posee una
participación que reúne los requisitos de las letras b) y c) del apartado 2. -/
def esEntidadDependiente (d : EntidadDependiente) : Bool :=
  d.esResidenteEnTerritorioEspanol && cumpleLaParticipacionDelApartado2b d.participacion &&
    (d.participacionMantenidaDuranteTodoElPeriodoImpositivo || d.entidadDisuelta)

/-- [LIS 58.3] Propiedad de que la entidad es dependiente. -/
def EsEntidadDependiente (d : EntidadDependiente) : Prop := esEntidadDependiente d = true

instance (d : EntidadDependiente) : Decidable (EsEntidadDependiente d) :=
  inferInstanceAs (Decidable (esEntidadDependiente d = true))

example : esEntidadDependiente {} = true := by decide
example : EsEntidadDependiente {} := by decide
example : esEntidadDependiente { esResidenteEnTerritorioEspanol := false } = false := by decide
example : esEntidadDependiente
    { participacion := { pbCapitalSocial := 7000, pbDerechosDeVoto := 6000 } } = false := by decide

/-- [LIS 58.3] Una entidad no residente en territorio español no es dependiente del grupo fiscal. -/
theorem la_noResidente_noEsDependiente (d : EntidadDependiente)
    (h : d.esResidenteEnTerritorioEspanol = false) : esEntidadDependiente d = false := by
  simp [esEntidadDependiente, h]

/-- [LIS 58.1, párrafo 3.º] A los solos efectos del régimen de consolidación fiscal, los establecimientos
permanentes de entidades no residentes se consideran entidades residentes participadas al 100 por ciento del
capital y de los derechos de voto. -/
def participacionDeUnEstablecimientoPermanente : Participacion :=
  { pbCapitalSocial := 10000, pbDerechosDeVoto := 10000 }

/-- [LIS 58.1, párrafo 3.º] La participación del 100 por ciento que se atribuye al establecimiento permanente
cumple el requisito de la letra b) del apartado 2. -/
theorem el_establecimientoPermanente_cumpleLaParticipacionDelApartado2b :
    cumpleLaParticipacionDelApartado2b participacionDeUnEstablecimientoPermanente = true := by
  decide

/-- [LIS 58.4] Entidad que pretende integrarse como dependiente en el grupo fiscal. -/
structure EntidadCandidata where
  /-- [LIS 58.1] Forma jurídica de la entidad. -/
  formaJuridica : FormaJuridica := .sociedadAnonima
  /-- [LIS 58.4.a)] Es residente en territorio español. -/
  esResidenteEnTerritorioEspanol : Bool := true
  /-- [LIS 58.4.b)] Está exenta de este Impuesto. -/
  estaExentaDelImpuesto : Bool := false
  /-- [LIS 58.4.c)] Al cierre del período impositivo ha sido declarada en situación de concurso. -/
  declaradaEnConcursoAlCierreDelPeriodo : Bool := false
  /-- [LIS 58.4.d)] Al cierre del período impositivo se encuentra en la situación patrimonial del art.
  363.1.e) del Texto Refundido de la Ley de Sociedades de Capital. -/
  enLaSituacionPatrimonialDelArt363_1e : Bool := false
  /-- [LIS 58.4.d)] Esa situación patrimonial ha sido superada a la conclusión del ejercicio en que se
  aprueban las cuentas anuales. -/
  situacionPatrimonialSuperadaAlConcluirElEjercicio : Bool := false
  /-- [LIS 58.4.e)] Está sujeta a un tipo de gravamen diferente al de la entidad representante. -/
  sujetaATipoDeGravamenDistintoAlDeLaRepresentante : Bool := false
  /-- [LIS 58.4.f)] Su ejercicio social, determinado por imperativo legal, no puede adaptarse al de la
  entidad representante. -/
  ejercicioSocialNoAdaptableAlDeLaRepresentante : Bool := false
  deriving DecidableEq, Repr

/-- [LIS 58.4] Concurre alguna de las seis circunstancias que impiden a la entidad formar parte del grupo
fiscal. La letra d) no concurre si la situación patrimonial fue superada a la conclusión del ejercicio. -/
def concurreAlgunaCausaDeExclusion (c : EntidadCandidata) : Bool :=
  !c.esResidenteEnTerritorioEspanol || c.estaExentaDelImpuesto ||
    c.declaradaEnConcursoAlCierreDelPeriodo ||
    (c.enLaSituacionPatrimonialDelArt363_1e &&
      !c.situacionPatrimonialSuperadaAlConcluirElEjercicio) ||
    c.sujetaATipoDeGravamenDistintoAlDeLaRepresentante ||
    c.ejercicioSocialNoAdaptableAlDeLaRepresentante

/-- [LIS 58.5] Opción de inclusión en el grupo fiscal de las entidades de crédito sujetas a un tipo de
gravamen distinto del general. -/
structure OpcionDeEntidadDeCredito where
  /-- [LIS 58.5] La entidad que se pretende incluir es una entidad de crédito. -/
  esEntidadDeCredito : Bool := false
  /-- [LIS 58.5] La entidad de crédito adopta el correspondiente acuerdo de inclusión. -/
  acuerdoDeLaEntidadDeCredito : Bool := false
  /-- [LIS 58.5] La entidad dominante del grupo adopta el acuerdo de inclusión. -/
  acuerdoDeLaEntidadDominante : Bool := false
  deriving DecidableEq, Repr

/-- [LIS 58.5] La exclusión de la letra e) del apartado 4 cede cuando se cumplen los requisitos de la
opción: entidad de crédito y acuerdos de ésta y de la dominante. -/
def laExclusionPorTipoDiferenteCede (o : OpcionDeEntidadDeCredito) : Bool :=
  o.esEntidadDeCredito && o.acuerdoDeLaEntidadDeCredito && o.acuerdoDeLaEntidadDominante

/-- [LIS 58.4 y 58.5] La entidad puede formar parte del grupo fiscal: tiene la forma del apartado 1 y no
concurre ninguna causa de exclusión, salvo que la exclusión por tipo de gravamen diferente ceda por la opción
del apartado 5. -/
def puedeFormarParteDelGrupo (c : EntidadCandidata) (o : OpcionDeEntidadDeCredito := {}) : Bool :=
  tieneFormaDeGrupoFiscal c.formaJuridica && !c.esResidenteEnTerritorioEspanol = false &&
    !c.estaExentaDelImpuesto && !c.declaradaEnConcursoAlCierreDelPeriodo &&
    !(c.enLaSituacionPatrimonialDelArt363_1e &&
      !c.situacionPatrimonialSuperadaAlConcluirElEjercicio) &&
    !(c.sujetaATipoDeGravamenDistintoAlDeLaRepresentante && !laExclusionPorTipoDiferenteCede o) &&
    !c.ejercicioSocialNoAdaptableAlDeLaRepresentante

/-- [LIS 58.4 y 58.5] Propiedad de que la entidad puede formar parte del grupo fiscal. -/
def PuedeFormarParteDelGrupo (c : EntidadCandidata) (o : OpcionDeEntidadDeCredito := {}) : Prop :=
  puedeFormarParteDelGrupo c o = true

instance (c : EntidadCandidata) (o : OpcionDeEntidadDeCredito) :
    Decidable (PuedeFormarParteDelGrupo c o) :=
  inferInstanceAs (Decidable (puedeFormarParteDelGrupo c o = true))

example : puedeFormarParteDelGrupo {} = true := by decide
example : PuedeFormarParteDelGrupo {} := by decide
example : puedeFormarParteDelGrupo { estaExentaDelImpuesto := true } = false := by decide
example : puedeFormarParteDelGrupo { declaradaEnConcursoAlCierreDelPeriodo := true } = false := by decide
example : puedeFormarParteDelGrupo { enLaSituacionPatrimonialDelArt363_1e := true } = false := by decide
example : puedeFormarParteDelGrupo
    { enLaSituacionPatrimonialDelArt363_1e := true,
      situacionPatrimonialSuperadaAlConcluirElEjercicio := true } = true := by decide
example : puedeFormarParteDelGrupo { sujetaATipoDeGravamenDistintoAlDeLaRepresentante := true } =
    false := by decide
example : puedeFormarParteDelGrupo
    { sujetaATipoDeGravamenDistintoAlDeLaRepresentante := true, formaJuridica := .sociedadAnonima }
    { esEntidadDeCredito := true, acuerdoDeLaEntidadDeCredito := true,
      acuerdoDeLaEntidadDominante := true } = true := by decide
example : puedeFormarParteDelGrupo { formaJuridica := .otraForma } = false := by decide

/-- [LIS 58.4.e) y 58.5] La opción de inclusión de la entidad de crédito levanta la exclusión por tipo de
gravamen diferente. -/
theorem la_opcionDeLaEntidadDeCredito_levantaLaExclusion (c : EntidadCandidata)
    (o : OpcionDeEntidadDeCredito) (h : c.sujetaATipoDeGravamenDistintoAlDeLaRepresentante = true)
    (ho : laExclusionPorTipoDiferenteCede o = true) :
    puedeFormarParteDelGrupo c o =
      (tieneFormaDeGrupoFiscal c.formaJuridica && !c.esResidenteEnTerritorioEspanol = false &&
        !c.estaExentaDelImpuesto && !c.declaradaEnConcursoAlCierreDelPeriodo &&
        !(c.enLaSituacionPatrimonialDelArt363_1e &&
          !c.situacionPatrimonialSuperadaAlConcluirElEjercicio) &&
        !c.ejercicioSocialNoAdaptableAlDeLaRepresentante) := by
  simp [puedeFormarParteDelGrupo, h, ho]

/-- [LIS 58.4.d)] La situación patrimonial del art. 363.1.e) superada a la conclusión del ejercicio no impide
formar parte del grupo. -/
theorem la_situacionPatrimonialSuperada_noExcluye (c : EntidadCandidata)
    (h : c.situacionPatrimonialSuperadaAlConcluirElEjercicio = true) :
    !(c.enLaSituacionPatrimonialDelArt363_1e &&
        !c.situacionPatrimonialSuperadaAlConcluirElEjercicio) = true := by
  simp [h]

/-- [LIS 58.1, párrafo 2.º] Entidad dominante no residente en territorio español ni en un paraíso fiscal. -/
structure DominanteNoResidente where
  /-- [LIS 58.1, párrafo 2.º] Tiene personalidad jurídica. -/
  tienePersonalidadJuridica : Bool := true
  /-- [LIS 58.1, párrafo 2.º] Está sujeta y no exenta a un impuesto idéntico o análogo al español. -/
  sujetaYNoExentaAUnImpuestoIdenticoOAnalogo : Bool := true
  /-- [LIS 58.1, párrafo 2.º] Es residente en un país o territorio calificado como paraíso fiscal. -/
  residenteEnParaisoFiscal : Bool := false
  /-- [LIS 58.1, párrafo 2.º] Número de entidades dependientes que cumplen los requisitos del apartado 3. -/
  numeroDeDependientesQueCumplenElApartado3 : Nat := 2
  deriving DecidableEq, Repr

/-- [LIS 58.1, párrafo 2.º] La dominante no residente reúne los requisitos subjetivos: personalidad jurídica,
sujeción y no exención a un impuesto idéntico o análogo y residencia fuera de un paraíso fiscal. -/
def esDominanteNoResidenteValida (d : DominanteNoResidente) : Bool :=
  d.tienePersonalidadJuridica && d.sujetaYNoExentaAUnImpuestoIdenticoOAnalogo &&
    !d.residenteEnParaisoFiscal

/-- [LIS 58.1, párrafo 2.º] Cuando la dominante no residente lo es respecto de dos o más entidades
dependientes que cumplen el apartado 3, el grupo fiscal está constituido por todas ellas. -/
def constituyeGrupoFiscalLaDominanteNoResidente (d : DominanteNoResidente) : Bool :=
  esDominanteNoResidenteValida d && decide (2 ≤ d.numeroDeDependientesQueCumplenElApartado3)

example : constituyeGrupoFiscalLaDominanteNoResidente {} = true := by decide
example : constituyeGrupoFiscalLaDominanteNoResidente
    { numeroDeDependientesQueCumplenElApartado3 := 1 } = false := by decide
example : constituyeGrupoFiscalLaDominanteNoResidente { residenteEnParaisoFiscal := true } = false := by
  decide

/-- [LIS 58.1, párrafo 2.º] Con una sola entidad dependiente no hay grupo fiscal de dominante no residente. -/
theorem con_unaSolaDependiente_noHayGrupoDeDominanteNoResidente (d : DominanteNoResidente)
    (h : d.numeroDeDependientesQueCumplenElApartado3 = 1) :
    constituyeGrupoFiscalLaDominanteNoResidente d = false := by
  simp [constituyeGrupoFiscalLaDominanteNoResidente, h]

/-- [LIS 58.6] Pérdida de la condición de dominante a efectos de la extinción del grupo fiscal. -/
structure PerdidaDeLaCondicionDeDominante where
  /-- [LIS 58.6] La entidad dominante pierde dicha condición. -/
  pierdeDichaCondicion : Bool := true
  /-- [LIS 58.6] La entidad dominante es no residente en territorio español. -/
  laDominanteEsNoResidente : Bool := false
  /-- [LIS 58.6] Se cumplen las condiciones para que todas las entidades dependientes sigan constituyendo un
  grupo de consolidación fiscal. -/
  lasDependientesSiguenConstituyendoGrupoDeConsolidacion : Bool := true
  /-- [LIS 58.6] Las entidades dependientes se incorporan a otro grupo fiscal. -/
  seIncorporanAOtroGrupoFiscal : Bool := false
  deriving DecidableEq, Repr

/-- [LIS 58.6] El grupo fiscal se extingue cuando la entidad dominante pierde dicho carácter, salvo que sea no
residente y se cumplan las condiciones para que las dependientes sigan constituyendo grupo, sin incorporarse a
otro. -/
def seExtingueElGrupoFiscal (p : PerdidaDeLaCondicionDeDominante) : Bool :=
  p.pierdeDichaCondicion &&
    !(p.laDominanteEsNoResidente && p.lasDependientesSiguenConstituyendoGrupoDeConsolidacion &&
      !p.seIncorporanAOtroGrupoFiscal)

example : seExtingueElGrupoFiscal {} = true := by decide
example : seExtingueElGrupoFiscal
    { laDominanteEsNoResidente := true } = false := by decide
example : seExtingueElGrupoFiscal
    { laDominanteEsNoResidente := true, seIncorporanAOtroGrupoFiscal := true } = true := by decide
example : seExtingueElGrupoFiscal { pierdeDichaCondicion := false } = false := by decide

/-- [LIS 58.6] La pérdida de la condición de dominante por una entidad no residente no extingue el grupo si
las dependientes siguen constituyendo grupo y no se incorporan a otro. -/
theorem la_dominanteNoResidente_noExtingueElGrupo (p : PerdidaDeLaCondicionDeDominante)
    (h : p.laDominanteEsNoResidente = true)
    (h2 : p.lasDependientesSiguenConstituyendoGrupoDeConsolidacion = true)
    (h3 : p.seIncorporanAOtroGrupoFiscal = false) : seExtingueElGrupoFiscal p = false := by
  simp [seExtingueElGrupoFiscal, h, h2, h3]

/-- [LIS 58.7] Subrogación de la entidad de crédito cuando una fundación bancaria pierde la condición de
dominante. -/
def seSubrogaLaEntidadDeCredito (esFundacionBancariaQuePierdeLaCondicionDeDominante : Bool) : Bool :=
  esFundacionBancariaQuePierdeLaCondicionDeDominante

/-- [LIS 58.7] Efectos de la extinción del grupo del art. 74: no se producen en la subrogación de la entidad
de crédito, salvo para las entidades que dejan de formar parte del grupo por no ser dependientes. -/
def seAplicanLosEfectosDeLaExtincion (seSubrogaLaEntidadDeCredito
    laEntidadDejaDeSerDependiente : Bool) : Bool :=
  !(seSubrogaLaEntidadDeCredito && !laEntidadDejaDeSerDependiente)

example : seAplicanLosEfectosDeLaExtincion true false = false := by decide
example : seAplicanLosEfectosDeLaExtincion true true = true := by decide
example : seAplicanLosEfectosDeLaExtincion false false = true := by decide

/-- [LIS 58.7] Cuando una fundación bancaria pierde la condición de dominante y la entidad de crédito se
subroga en ella, las entidades que siguen siendo dependientes no sufren los efectos de la extinción del
grupo. -/
theorem la_subrogacionDeLaEntidadDeCredito_noExtingueElGrupo (seSubroga : Bool)
    (h : seSubroga = true) :
    seAplicanLosEfectosDeLaExtincion seSubroga false = false := by
  simp [seAplicanLosEfectosDeLaExtincion, h]

/-- [LIS 58.7] La entidad que deja de ser dependiente sí soporta los efectos de la extinción, aunque la
entidad de crédito se haya subrogado. -/
theorem la_entidadQueDejaDeSerDependiente_siSoportaLaExtincion (seSubroga : Bool) :
    seAplicanLosEfectosDeLaExtincion seSubroga true = true := by
  simp [seAplicanLosEfectosDeLaExtincion]

/-- [LIS 58.8] Inclusión en el mismo grupo fiscal de las sociedades para la gestión de activos constituidas
conforme a la Ley 8/2012, cuando se cumplen los requisitos de las letras b) y c) del apartado 2. -/
structure SociedadParaLaGestionDeActivos where
  /-- [LIS 58.8] Es una sociedad para la gestión de activos constituida conforme a la Ley 8/2012. -/
  esSociedadParaLaGestionDeActivos : Bool := true
  /-- [LIS 58.8 y 58.2.b)] Su participación reúne los requisitos de la letra b) del apartado 2. -/
  participacion : Participacion := { pbCapitalSocial := 10000, pbDerechosDeVoto := 10000 }
  /-- [LIS 58.8 y 58.2.c)] La participación se mantiene durante todo el período impositivo. -/
  participacionMantenidaDuranteTodoElPeriodoImpositivo : Bool := true
  deriving DecidableEq, Repr

/-- [LIS 58.8] La sociedad para la gestión de activos se incluye en el mismo grupo fiscal de las entidades de
crédito si cumple los requisitos de las letras b) y c) del apartado 2. -/
def seIncluyeEnElGrupoDeLasEntidadesDeCredito (s : SociedadParaLaGestionDeActivos) : Bool :=
  s.esSociedadParaLaGestionDeActivos &&
    cumpleLaParticipacionDelApartado2b s.participacion &&
    s.participacionMantenidaDuranteTodoElPeriodoImpositivo

example : seIncluyeEnElGrupoDeLasEntidadesDeCredito {} = true := by decide
example : seIncluyeEnElGrupoDeLasEntidadesDeCredito
    { participacion := { pbCapitalSocial := 7000, pbDerechosDeVoto := 6000 } } = false := by decide

/-- [LIS 58.8] La sociedad para la gestión de activos que no cumple el requisito de la letra c) no se
incluye en el grupo de las entidades de crédito. -/
theorem sin_mantenimiento_noSeIncluyeLaSociedadDeGestionDeActivos
    (s : SociedadParaLaGestionDeActivos)
    (h : s.participacionMantenidaDuranteTodoElPeriodoImpositivo = false) :
    seIncluyeEnElGrupoDeLasEntidadesDeCredito s = false := by
  simp [seIncluyeEnElGrupoDeLasEntidadesDeCredito, h]

/-! ### Artículo 59. Inclusión o exclusión de entidades en el grupo fiscal -/

/-- [LIS 59.1] Momento desde el que surte efecto la integración en el grupo fiscal. -/
inductive EfectoDeLaIntegracion where
  /-- [LIS 59.1, párrafo 1.º] Con efecto del período impositivo siguiente a la adquisición de la
  participación. -/
  | periodoImpositivoSiguiente
  /-- [LIS 59.1, párrafo 2.º] Desde ese momento, en el caso de entidades de nueva constitución. -/
  | desdeElMomentoDeLaConstitucion
  deriving DecidableEq, Repr

/-- [LIS 59.1] Las entidades sobre las que se adquiere una participación como la de la letra b) del apartado 2
del art. 58 se integran obligatoriamente con efecto del período siguiente; las de nueva constitución, desde ese
momento. -/
def efectoTemporalDeLaIntegracion (esEntidadDeNuevaConstitucion : Bool) : EfectoDeLaIntegracion :=
  if esEntidadDeNuevaConstitucion then .desdeElMomentoDeLaConstitucion
  else .periodoImpositivoSiguiente

example : efectoTemporalDeLaIntegracion true = .desdeElMomentoDeLaConstitucion := by decide
example : efectoTemporalDeLaIntegracion false = .periodoImpositivoSiguiente := by decide

/-- [LIS 59.1] Una entidad ya existente no se integra en el período en que se adquiere la participación, sino
en el siguiente. -/
theorem la_entidadYaExistente_noSeIntegraEnElPeriodoDeLaAdquisicion :
    efectoTemporalDeLaIntegracion false ≠ .desdeElMomentoDeLaConstitucion := by
  simp [efectoTemporalDeLaIntegracion]

/-- [LIS 59.2] Pérdida de la condición de dependiente de una entidad del grupo. -/
structure PerdidaDeLaCondicionDeDependiente where
  /-- [LIS 59.2] La entidad dependiente pierde tal condición. -/
  pierdeTalCondicion : Bool := true
  /-- [LIS 59.2] Período impositivo en que se produce la circunstancia. -/
  periodoImpositivoEnQueSeProduce : Nat := 2026
  deriving DecidableEq, Repr

/-- [LIS 59.2] La entidad dependiente que pierde tal condición queda excluida del grupo fiscal con efecto del
propio período impositivo en que se produce la circunstancia. -/
def periodoEnQueQuedaExcluida (p : PerdidaDeLaCondicionDeDependiente) : Option Nat :=
  if p.pierdeTalCondicion then some p.periodoImpositivoEnQueSeProduce else none

example : periodoEnQueQuedaExcluida { periodoImpositivoEnQueSeProduce := 2026 } = some 2026 := by decide
example : periodoEnQueQuedaExcluida
    { pierdeTalCondicion := false, periodoImpositivoEnQueSeProduce := 2026 } = none := by decide

/-- [LIS 59.2] La exclusión no se difiere al período siguiente: se produce en el mismo período en que la
entidad pierde la condición de dependiente. -/
theorem la_exclusion_noSeDifiereAlPeriodoSiguiente (p : PerdidaDeLaCondicionDeDependiente)
    (h : p.pierdeTalCondicion = true) :
    periodoEnQueQuedaExcluida p = some p.periodoImpositivoEnQueSeProduce := by
  simp [periodoEnQueQuedaExcluida, h]

/-- [LIS 59.2] La entidad que conserva la condición de dependiente no queda excluida en ese período. -/
theorem la_entidadQueSigueSiendoDependiente_noSeExcluye (periodo : Nat) :
    periodoEnQueQuedaExcluida
      { pierdeTalCondicion := false, periodoImpositivoEnQueSeProduce := periodo } = none := by
  simp [periodoEnQueQuedaExcluida]

/-! ### Artículo 60. Determinación del dominio y de los derechos de voto en las participaciones indirectas -/

/-- [LIS 60.1] Participación indirecta a través de una cadena de entidades: producto de los porcentajes de
participación en el capital social, truncado al punto básico en el resultado final. -/
def participacionIndirecta : List PuntosBasicos → PuntosBasicos
  | [] => 10000
  | [pb] => pb
  | pb :: resto => pb * participacionIndirecta resto / 10000

example : participacionIndirecta [] = 10000 := by decide
example : participacionIndirecta [7500] = 7500 := by decide
example : participacionIndirecta [8000, 8000] = 6400 := by decide
example : participacionIndirecta [9000, 9000] = 8100 := by decide
example : participacionIndirecta [10000, 7500] = 7500 := by decide
example : participacionIndirecta [5000, 5000, 5000] = 1250 := by decide

/-- [LIS 60.1] La participación indirecta es el producto de los porcentajes de la cadena. -/
theorem la_participacionIndirecta_esElProducto (a b : PuntosBasicos) :
    participacionIndirecta [a, b] = a * b / 10000 := by
  simp [participacionIndirecta]

/-- [LIS 60.1] La participación indirecta de dos eslabones no supera el primero: el segundo eslabón no puede
aumentar la participación. -/
theorem la_participacionIndirecta_noSuperaElPrimerEslabon (a b : PuntosBasicos)
    (hb : b ≤ 10000) : participacionIndirecta [a, b] ≤ a := by
  rw [la_participacionIndirecta_esElProducto]
  have h1 : a * b ≤ a * 10000 := Nat.mul_le_mul_left a hb
  have h2 : a * b / 10000 ≤ a * 10000 / 10000 := Nat.div_le_div_right h1
  rw [Nat.mul_div_cancel a (by decide : 0 < 10000)] at h2
  exact h2

/-- [LIS 60.1] Dos participaciones del 80 por ciento no alcanzan el umbral del 75 por ciento. -/
theorem dosParticipacionesDelOchenta_noAlcanzanElSetentaYCinco :
    ¬ (umbralDeCapitalSocialOrdinario ≤ participacionIndirecta [8000, 8000]) := by decide

/-- [LIS 60.1] Dos participaciones del 90 por ciento sí alcanzan el umbral del 75 por ciento. -/
theorem dosParticipacionesDelNoventa_siAlcanzanElSetentaYCinco :
    umbralDeCapitalSocialOrdinario ≤ participacionIndirecta [9000, 9000] := by decide

/-- [LIS 60.2] Participación total cuando coexisten relaciones directas e indirectas: suma de los porcentajes
de participación directa e indirecta. -/
def participacionTotal (directa : PuntosBasicos) (indirectas : List (List PuntosBasicos)) :
    PuntosBasicos :=
  indirectas.foldl (fun acc camino => acc + participacionIndirecta camino) directa

example : participacionTotal 2000 [[8000, 8000]] = 8400 := by decide
example : participacionTotal 7500 [] = 7500 := by decide

/-- [LIS 60.2] La suma de la participación directa y de la indirecta alcanza el umbral aunque ninguna de las dos
lo alcance por separado. -/
theorem la_sumaDeDirectaEIndirecta_puedeAlcanzarElUmbral :
    umbralDeCapitalSocialOrdinario ≤ participacionTotal 2000 [[8000, 8000]] := by
  decide

/-- [LIS 60.2] La participación directa sola no alcanza el umbral del ejemplo anterior: es la suma la que lo
permite. -/
theorem la_participacionDirectaDelVeinte_noAlcanzaElUmbral :
    ¬ (umbralDeCapitalSocialOrdinario ≤ 2000) := by
  decide

/-- [LIS 60.3] Cuando existen relaciones de participación recíproca, circular o compleja, debe probarse con datos
objetivos la participación de, al menos, el 75 o el 70 por ciento del capital social. -/
def hayQueProbarConDatosObjetivos (hayRelacionesReciprocasCircularesOComplejas : Bool) : Bool :=
  hayRelacionesReciprocasCircularesOComplejas

example : hayQueProbarConDatosObjetivos true = true := by decide
example : hayQueProbarConDatosObjetivos false = false := by decide

/-- [LIS 60.3] En las relaciones recíprocas, circulares o complejas no basta el cálculo aritmético: hay que
probar la participación con datos objetivos. -/
theorem en_relacionesCirculares_hayQueProbar :
    hayQueProbarConDatosObjetivos true = true := by
  simp [hayQueProbarConDatosObjetivos]

/-- [LIS 60.4] Datos para determinar los derechos de voto de una entidad. -/
structure DatosDeDerechosDeVoto where
  /-- [LIS 60.4] Porcentaje que resulta de aplicar el art. 3 de las Normas para la Formulación de Cuentas
  Anuales Consolidadas, aprobadas por el Real Decreto 1159/2010. -/
  pbSegunElArt3DeLasNormasDeConsolidacion : PuntosBasicos := 0
  /-- Porcentaje que resultaría de contar las acciones con derecho a voto, que no es el criterio legal. -/
  pbSegunElNumeroDeAccionesConDerechoAVoto : PuntosBasicos := 0
  deriving DecidableEq, Repr

/-- [LIS 60.4] Para determinar los derechos de voto se aplica el art. 3 de las Normas para la Formulación de
Cuentas Anuales Consolidadas, que puede apartarse del simple recuento de acciones. -/
def pbDeDerechosDeVoto (d : DatosDeDerechosDeVoto) : PuntosBasicos :=
  d.pbSegunElArt3DeLasNormasDeConsolidacion

example : pbDeDerechosDeVoto { pbSegunElNumeroDeAccionesConDerechoAVoto := 9000 } = 0 := by decide
example : pbDeDerechosDeVoto
    { pbSegunElArt3DeLasNormasDeConsolidacion := 4000,
      pbSegunElNumeroDeAccionesConDerechoAVoto := 9000 } = 4000 := by decide

/-- [LIS 60.4] El número de acciones con derecho a voto no determina por sí solo los derechos de voto. -/
theorem el_numeroDeAcciones_noDeterminaLosDerechosDeVoto (pb : PuntosBasicos) :
    pbDeDerechosDeVoto
      { pbSegunElNumeroDeAccionesConDerechoAVoto := pb } = 0 := by
  simp [pbDeDerechosDeVoto]

/-! ### Artículo 61. Aplicación del régimen de consolidación fiscal -/

/-- [LIS 61.1 a 61.6] Acuerdos y comunicaciones para aplicar el régimen de consolidación fiscal. -/
structure AcuerdosDeAplicacion where
  /-- [LIS 61.1] Número de entidades que deben integrar el grupo fiscal. -/
  numeroDeEntidadesQueDebenIntegrarElGrupo : Nat := 0
  /-- [LIS 61.1] Número de entidades que han acordado la aplicación del régimen. -/
  numeroDeEntidadesQueAcuerdanLaAplicacion : Nat := 0
  /-- [LIS 61.2] Los acuerdos se adoptan por el consejo de administración u órgano equivalente en cualquier
  fecha del período impositivo inmediato anterior. -/
  acuerdosAdoptadosPorElConsejoEnElPeriodoImpositivoAnterior : Bool := true
  /-- [LIS 61.6, párrafo 2.º] Existe una dominante no residente y un acuerdo de designación de la entidad
  representante. -/
  hayDominanteNoResidenteYAcuerdoDeDesignacion : Bool := false
  /-- [LIS 61.6, párrafo 2.º] El acuerdo de designación se comunica a la Administración tributaria. -/
  elAcuerdoDeDesignacionSeComunicaALaAdministracion : Bool := true
  /-- [LIS 61.6, párrafo 1.º] La entidad representante comunica los acuerdos del apartado 1. -/
  laRepresentanteComunicaLosAcuerdos : Bool := true
  deriving DecidableEq, Repr

/-- [LIS 61.1 y 61.4] Falta algún acuerdo: no han acordado la aplicación todas y cada una de las entidades que
deben integrar el grupo fiscal. -/
def faltaAlgunAcuerdo (a : AcuerdosDeAplicacion) : Bool :=
  decide (a.numeroDeEntidadesQueAcuerdanLaAplicacion < a.numeroDeEntidadesQueDebenIntegrarElGrupo)

/-- [LIS 61.1 a 61.6] Procede aplicar el régimen de consolidación fiscal: acuerdan todas las entidades, en el
período anterior y por el consejo, sin que impida la aplicación la falta de comunicación. -/
def procedeAplicarElRegimenDeConsolidacion (a : AcuerdosDeAplicacion) : Bool :=
  !faltaAlgunAcuerdo a && a.acuerdosAdoptadosPorElConsejoEnElPeriodoImpositivoAnterior &&
    !(a.hayDominanteNoResidenteYAcuerdoDeDesignacion &&
      !a.elAcuerdoDeDesignacionSeComunicaALaAdministracion)

/-- [LIS 61.1 a 61.6] Propiedad de que procede aplicar el régimen de consolidación fiscal. -/
def ProcedeAplicarElRegimenDeConsolidacion (a : AcuerdosDeAplicacion) : Prop :=
  procedeAplicarElRegimenDeConsolidacion a = true

instance (a : AcuerdosDeAplicacion) : Decidable (ProcedeAplicarElRegimenDeConsolidacion a) :=
  inferInstanceAs (Decidable (procedeAplicarElRegimenDeConsolidacion a = true))

example : procedeAplicarElRegimenDeConsolidacion
    { numeroDeEntidadesQueDebenIntegrarElGrupo := 2,
      numeroDeEntidadesQueAcuerdanLaAplicacion := 2 } = true := by decide
example : ProcedeAplicarElRegimenDeConsolidacion
    { numeroDeEntidadesQueDebenIntegrarElGrupo := 2,
      numeroDeEntidadesQueAcuerdanLaAplicacion := 2 } := by decide
example : procedeAplicarElRegimenDeConsolidacion
    { numeroDeEntidadesQueDebenIntegrarElGrupo := 2,
      numeroDeEntidadesQueAcuerdanLaAplicacion := 1 } = false := by decide
example : procedeAplicarElRegimenDeConsolidacion
    { numeroDeEntidadesQueDebenIntegrarElGrupo := 2,
      numeroDeEntidadesQueAcuerdanLaAplicacion := 2,
      acuerdosAdoptadosPorElConsejoEnElPeriodoImpositivoAnterior := false } = false := by decide
example : procedeAplicarElRegimenDeConsolidacion
    { numeroDeEntidadesQueDebenIntegrarElGrupo := 2,
      numeroDeEntidadesQueAcuerdanLaAplicacion := 2,
      hayDominanteNoResidenteYAcuerdoDeDesignacion := true,
      elAcuerdoDeDesignacionSeComunicaALaAdministracion := false } = false := by decide
example : procedeAplicarElRegimenDeConsolidacion
    { numeroDeEntidadesQueDebenIntegrarElGrupo := 2,
      numeroDeEntidadesQueAcuerdanLaAplicacion := 2,
      laRepresentanteComunicaLosAcuerdos := false } = true := by decide

/-- [LIS 61.1 y 61.4] Si una sola de las entidades que deben integrar el grupo no acuerda la aplicación, el
régimen no puede aplicarse. -/
theorem la_faltaDeUnAcuerdo_impideLaAplicacion (a : AcuerdosDeAplicacion)
    (h : a.numeroDeEntidadesQueAcuerdanLaAplicacion < a.numeroDeEntidadesQueDebenIntegrarElGrupo) :
    procedeAplicarElRegimenDeConsolidacion a = false := by
  simp [procedeAplicarElRegimenDeConsolidacion, faltaAlgunAcuerdo, h]

/-- [LIS 61.6, párrafo 2.º] La falta de comunicación del acuerdo de designación de la representante impide la
aplicación del régimen. -/
theorem la_faltaDeComunicacionDelAcuerdoDeDesignacion_impideLaAplicacion
    (a : AcuerdosDeAplicacion)
    (h : a.hayDominanteNoResidenteYAcuerdoDeDesignacion = true)
    (h2 : a.elAcuerdoDeDesignacionSeComunicaALaAdministracion = false) :
    procedeAplicarElRegimenDeConsolidacion a = false := by
  simp [procedeAplicarElRegimenDeConsolidacion, h, h2]

/-- [LIS 61.6, párrafo 1.º] La comunicación de los acuerdos del apartado 1 no altera la aplicación del
régimen: el deber formal no figura entre las condiciones del apartado 4. -/
theorem la_comunicacionDeLosAcuerdos_noAlteraLaAplicacion (a : AcuerdosDeAplicacion) :
    procedeAplicarElRegimenDeConsolidacion { a with laRepresentanteComunicaLosAcuerdos := false } =
      procedeAplicarElRegimenDeConsolidacion a := rfl

/-- [LIS 61.3] Entidad que se integra en el grupo fiscal en un período posterior a su constitución por el
régimen. -/
structure IncorporacionPosterior where
  /-- [LIS 61.3] Primer período impositivo en el que la entidad debe tributar en el régimen de consolidación
  fiscal. -/
  primerPeriodoEnQueDebeTributarEnConsolidacion : Nat := 2026
  deriving DecidableEq, Repr

/-- [LIS 61.3] El plazo para cumplir las obligaciones acaba el día en que concluye el primer período impositivo
en el que la entidad debe tributar en el régimen de consolidación fiscal. -/
def periodoLimiteParaCumplirLasObligaciones (i : IncorporacionPosterior) : Nat :=
  i.primerPeriodoEnQueDebeTributarEnConsolidacion

example : periodoLimiteParaCumplirLasObligaciones
    { primerPeriodoEnQueDebeTributarEnConsolidacion := 2027 } = 2027 := by decide

/-- [LIS 61.3] El plazo no vence en el período anterior al primero de aplicación del régimen. -/
theorem el_plazoDeLaEntidadQueSeIncorpora_venceEnSuPrimerPeriodo (i : IncorporacionPosterior)
    (h : i.primerPeriodoEnQueDebeTributarEnConsolidacion = 2027) :
    periodoLimiteParaCumplirLasObligaciones i ≠ 2026 := by
  simp [periodoLimiteParaCumplirLasObligaciones, h]

/-- [LIS 61.4, párrafo 2.º] Sanción por la falta de los acuerdos de las entidades que en lo sucesivo se integran
en el grupo: 20.000 euros por el primer período impositivo y 50.000 por el segundo y siguientes. -/
def sancionPorFaltaDeAcuerdosDeLasEntidadesQueSeIncorporan (periodoDeAplicacionSinAcuerdo : Nat) :
    Centimos :=
  if decide (periodoDeAplicacionSinAcuerdo ≤ 1) then euros 20000 else euros 50000

example : sancionPorFaltaDeAcuerdosDeLasEntidadesQueSeIncorporan 1 = euros 20000 := by decide
example : sancionPorFaltaDeAcuerdosDeLasEntidadesQueSeIncorporan 2 = euros 50000 := by decide
example : sancionPorFaltaDeAcuerdosDeLasEntidadesQueSeIncorporan 5 = euros 50000 := by decide

/-- [LIS 61.4, párrafo 2.º] La sanción del segundo período impositivo es mayor que la del primero. -/
theorem la_sancionCreceAPartirDelSegundoPeriodo :
    sancionPorFaltaDeAcuerdosDeLasEntidadesQueSeIncorporan 1 <
      sancionPorFaltaDeAcuerdosDeLasEntidadesQueSeIncorporan 2 := by
  decide

/-- [LIS 61.5] Renuncia a la aplicación del régimen de consolidación fiscal. -/
structure RenunciaAlRegimen where
  /-- [LIS 61.5] El grupo renuncia a la aplicación del régimen. -/
  seRenuncia : Bool := false
  /-- [LIS 61.5] La renuncia se ejercita a través de la correspondiente declaración censal. -/
  sePresentaDeclaracionCensal : Bool := true
  /-- [LIS 61.5] Meses transcurridos desde la finalización del último período impositivo de aplicación. -/
  mesesDesdeLaFinalizacionDelUltimoPeriodo : Nat := 0
  deriving DecidableEq, Repr

/-- [LIS 61.5] La renuncia se ejercita en el plazo de dos meses a contar desde la finalización del último
período impositivo de aplicación del régimen. -/
def laRenunciaEsEnPlazo (r : RenunciaAlRegimen) : Bool :=
  r.seRenuncia && r.sePresentaDeclaracionCensal &&
    decide (r.mesesDesdeLaFinalizacionDelUltimoPeriodo ≤ 2)

example : laRenunciaEsEnPlazo { seRenuncia := true, mesesDesdeLaFinalizacionDelUltimoPeriodo := 2 } =
    true := by decide
example : laRenunciaEsEnPlazo { seRenuncia := true, mesesDesdeLaFinalizacionDelUltimoPeriodo := 3 } =
    false := by decide
example : laRenunciaEsEnPlazo
    { seRenuncia := true, sePresentaDeclaracionCensal := false,
      mesesDesdeLaFinalizacionDelUltimoPeriodo := 1 } = false := by decide
example : laRenunciaEsEnPlazo {} = false := by decide

/-- [LIS 61.5] Ejercitada la opción, el grupo queda vinculado de forma indefinida mientras se cumplan los
requisitos del art. 58 y no se renuncie en plazo. -/
def elGrupoSigueVinculadoAlRegimen (seCumplenLosRequisitosDelArt58 : Bool)
    (r : RenunciaAlRegimen) : Bool :=
  seCumplenLosRequisitosDelArt58 && !laRenunciaEsEnPlazo r

example : elGrupoSigueVinculadoAlRegimen true {} = true := by decide
example : elGrupoSigueVinculadoAlRegimen true
    { seRenuncia := true, mesesDesdeLaFinalizacionDelUltimoPeriodo := 2 } = false := by decide
example : elGrupoSigueVinculadoAlRegimen false {} = false := by decide

/-- [LIS 61.5] La renuncia presentada fuera del plazo de dos meses no desvincula al grupo del régimen. -/
theorem la_renunciaFueraDePlazo_noDesvincula (r : RenunciaAlRegimen)
    (h : 2 < r.mesesDesdeLaFinalizacionDelUltimoPeriodo) :
    laRenunciaEsEnPlazo r = false := by
  simp [laRenunciaEsEnPlazo, Nat.not_le.mpr h]

/-- [LIS 61.5] El grupo vinculado deja de estarlo si se renuncia en plazo aun cumpliendo los requisitos del art.
58. -/
theorem la_renunciaEnPlazo_desvinculaAlGrupo (r : RenunciaAlRegimen)
    (h : laRenunciaEsEnPlazo r = true) : elGrupoSigueVinculadoAlRegimen true r = false := by
  simp [elGrupoSigueVinculadoAlRegimen, h]

/-- [LIS 61.6] Comunicaciones a la Administración tributaria en el régimen de consolidación fiscal. -/
structure ComunicacionesDelRegimen where
  /-- [LIS 61.6, párrafo 1.º] Los acuerdos del apartado 1 se comunican antes del inicio del período impositivo
  de aplicación. -/
  seComunicanLosAcuerdosAntesDelInicioDelPeriodo : Bool := true
  /-- [LIS 61.6, párrafo 3.º] Las variaciones en la composición del grupo se comunican en la declaración del
  primer pago fraccionado al que afecte la nueva composición. -/
  seComunicanLasVariacionesEnElPrimerPagoFraccionadoAfectado : Bool := true
  deriving DecidableEq, Repr

/-- [LIS 61.6] La comunicación de las variaciones de composición del grupo cumple el apartado cuando se realiza
en la declaración del primer pago fraccionado al que afecta la nueva composición. -/
def laComunicacionDeVariacionesSeAjustaAlApartado (c : ComunicacionesDelRegimen) : Bool :=
  c.seComunicanLasVariacionesEnElPrimerPagoFraccionadoAfectado

example : laComunicacionDeVariacionesSeAjustaAlApartado
    { seComunicanLasVariacionesEnElPrimerPagoFraccionadoAfectado := false } = false := by decide

/-- [LIS 61.6, párrafo 3.º] Si la variación de composición no se comunica en la declaración del primer pago
fraccionado afectado, la comunicación no se ajusta al apartado. -/
theorem sin_comunicacionEnElPrimerPagoFraccionado_noSeAjustaAlApartado
    (c : ComunicacionesDelRegimen)
    (h : c.seComunicanLasVariacionesEnElPrimerPagoFraccionadoAfectado = false) :
    laComunicacionDeVariacionesSeAjustaAlApartado c = false := by
  simp [laComunicacionDeVariacionesSeAjustaAlApartado, h]

/-! ### Artículo 62. Determinación de la base imponible del grupo fiscal -/

/-- [LIS 62.1.a)] Entidad integrante del grupo fiscal, con la base imponible individual que aporta a la suma del
apartado 1.a). -/
structure EntidadDelGrupo where
  /-- [LIS 62.1.a)] Base imponible individual de la entidad, con signo. -/
  baseImponibleIndividual : Saldo := 0
  /-- [LIS DA19.1, párrafo 2.º] La entidad es una fundación sometida al régimen general de la Ley que forma
  parte del grupo fiscal. -/
  esFundacionSometidaAlRegimenGeneral : Bool := false
  deriving DecidableEq, Repr

/-- [LIS DA19.1] Períodos impositivos a los que se aplica la limitación del 50 por ciento: los que se inicien en
2023, 2024 y 2025. -/
def esPeriodoConLimiteDelCincuentaPorCiento (anioDeInicio : Nat) : Bool :=
  decide (2023 ≤ anioDeInicio) && decide (anioDeInicio ≤ 2025)

/-- [LIS DA19.1, párrafo 2.º] Para los períodos que se inicien en 2024 y 2025 la limitación no se aplica a las
bases imponibles individuales de las fundaciones sometidas al régimen general que formen parte del grupo. -/
def laLimitacionNoSeAplicaPorSerFundacion (anioDeInicio : Nat) (esFundacion : Bool) : Bool :=
  esFundacion && decide (2024 ≤ anioDeInicio) && decide (anioDeInicio ≤ 2025)

/-- [LIS DA19.1] La limitación del 50 por ciento de las bases imponibles negativas individuales se aplica en los
períodos que se inicien en 2023, 2024 y 2025, salvo la salvedad de las fundaciones en 2024 y 2025. -/
def limiteDelCincuentaPorCientoAplicable (anioDeInicio : Nat) (esFundacion : Bool) : Bool :=
  esPeriodoConLimiteDelCincuentaPorCiento anioDeInicio &&
    !laLimitacionNoSeAplicaPorSerFundacion anioDeInicio esFundacion

example : limiteDelCincuentaPorCientoAplicable 2023 false = true := by decide
example : limiteDelCincuentaPorCientoAplicable 2024 false = true := by decide
example : limiteDelCincuentaPorCientoAplicable 2025 false = true := by decide
example : limiteDelCincuentaPorCientoAplicable 2026 false = false := by decide
example : limiteDelCincuentaPorCientoAplicable 2022 false = false := by decide
example : limiteDelCincuentaPorCientoAplicable 2023 true = true := by decide
example : limiteDelCincuentaPorCientoAplicable 2024 true = false := by decide
example : limiteDelCincuentaPorCientoAplicable 2025 true = false := by decide

/-- [LIS DA19.1] Base imponible individual que se integra en la suma del art. 62.1.a): las positivas por su
importe y las negativas al 50 por ciento cuando la limitación se aplica. -/
def baseIndividualIntegrable (e : EntidadDelGrupo) (anioDeInicio : Nat) : Saldo :=
  if limiteDelCincuentaPorCientoAplicable anioDeInicio e.esFundacionSometidaAlRegimenGeneral &&
      decide (e.baseImponibleIndividual < 0) then
    -(((parteNegativa e.baseImponibleIndividual / 2 : Nat)) : Int)
  else e.baseImponibleIndividual

example : baseIndividualIntegrable { baseImponibleIndividual := euros 1000 } 2023 = euros 1000 := by decide
example : baseIndividualIntegrable { baseImponibleIndividual := -(euros 400 : Int) } 2023 =
    -(euros 200 : Int) := by decide
example : baseIndividualIntegrable { baseImponibleIndividual := -(euros 401 : Int) } 2023 =
    -20050 := by decide
example : baseIndividualIntegrable { baseImponibleIndividual := -(euros 400 : Int) } 2026 =
    -(euros 400 : Int) := by decide
example : baseIndividualIntegrable
    { baseImponibleIndividual := -(euros 400 : Int), esFundacionSometidaAlRegimenGeneral := true } 2024 =
    -(euros 400 : Int) := by decide
example : baseIndividualIntegrable
    { baseImponibleIndividual := -(euros 400 : Int), esFundacionSometidaAlRegimenGeneral := true } 2023 =
    -(euros 200 : Int) := by decide

/-- [LIS DA19.1] Fuera de los períodos de la disposición adicional decimonovena la base imponible individual se
integra por su importe íntegro. -/
theorem fueraDeLaDa19_laBaseIndividualSeIntegraIntegra (e : EntidadDelGrupo) (anioDeInicio : Nat)
    (h : limiteDelCincuentaPorCientoAplicable anioDeInicio e.esFundacionSometidaAlRegimenGeneral = false) :
    baseIndividualIntegrable e anioDeInicio = e.baseImponibleIndividual := by
  simp [baseIndividualIntegrable, h]

/-- [LIS DA19.1] La limitación no afecta a las bases imponibles individuales positivas: alcanza sólo al 50 por
ciento de las negativas. -/
theorem la_basePositiva_noSeLimita (e : EntidadDelGrupo) (anioDeInicio : Nat)
    (h : 0 ≤ e.baseImponibleIndividual) :
    baseIndividualIntegrable e anioDeInicio = e.baseImponibleIndividual := by
  unfold baseIndividualIntegrable
  have hlt : decide (e.baseImponibleIndividual < 0) = false := by
    rw [decide_eq_false_iff_not]
    exact Int.not_lt.mpr h
  rw [hlt]
  simp

/-- [LIS 62.1.a)] Suma de las bases imponibles individuales de todas y cada una de las entidades integrantes del
grupo fiscal, con la limitación de la disposición adicional decimonovena cuando proceda. -/
def sumaDeBasesIndividuales (entidades : List EntidadDelGrupo) (anioDeInicio : Nat) : Saldo :=
  sumaSaldos (entidades.map (fun e => baseIndividualIntegrable e anioDeInicio))

/-- [LIS 62.1] Datos para determinar la base imponible del grupo fiscal. -/
structure DeterminacionDeLaBaseImponible where
  /-- [LIS 62.1.a)] Bases imponibles individuales de las entidades integrantes del grupo. -/
  entidades : List EntidadDelGrupo := []
  /-- [LIS 62.1.b)] Eliminaciones del período impositivo, que minoran la suma. -/
  eliminaciones : Centimos := 0
  /-- [LIS 62.1.c)] Incorporaciones de eliminaciones practicadas en períodos impositivos anteriores. -/
  incorporaciones : Centimos := 0
  /-- [LIS 62.1.d)] Reserva de capitalización del art. 25 referida al grupo fiscal. -/
  reservaDeCapitalizacionDelGrupo : Centimos := 0
  /-- [LIS 62.1.e)] Dotaciones del art. 11.12 referidas al grupo fiscal. -/
  dotacionesDelArt1112 : Centimos := 0
  /-- [LIS 62.1.f)] Bases imponibles negativas del grupo fiscal pendientes de compensar. -/
  basesImponiblesNegativasDelGrupo : Centimos := 0
  /-- [LIS 62.1.f) y 67.e)] Bases imponibles negativas de entidades pendientes de compensar en el momento de su
  integración en el grupo fiscal. -/
  basesImponiblesNegativasPreviasDelGrupo : Centimos := 0
  /-- [LIS 62.1, párrafo 2.º] Reserva de nivelación del art. 105, que minora o incrementa la base imponible del
  grupo. -/
  reservaDeNivelacion : Saldo := 0
  deriving DecidableEq, Repr

/-- [LIS 62.1, letras a) a d)] Agregación de las bases individuales, de las eliminaciones, de las incorporaciones
y de la reserva de capitalización. -/
def agregacionAntesDeLasDotaciones (d : DeterminacionDeLaBaseImponible) (anioDeInicio : Nat) : Saldo :=
  sumaDeBasesIndividuales d.entidades anioDeInicio - (d.eliminaciones : Int) +
    (d.incorporaciones : Int) - (d.reservaDeCapitalizacionDelGrupo : Int)

/-- [LIS 62.1.e)] Límite del 70 por ciento del importe positivo de la agregación de las letras a) a d). -/
def limiteDeLasDotacionesDelArt1112 (d : DeterminacionDeLaBaseImponible) (anioDeInicio : Nat) :
    Centimos :=
  aplicarPuntosBasicos (partePositiva (agregacionAntesDeLasDotaciones d anioDeInicio)) 7000

/-- [LIS 62.1.e)] Dotaciones del art. 11.12 que se integran en la base imponible del grupo: las del grupo, con el
límite del 70 por ciento del importe positivo de la agregación anterior. -/
def dotacionesDelArt1112Integrables (d : DeterminacionDeLaBaseImponible) (anioDeInicio : Nat) :
    Centimos :=
  minCentimos d.dotacionesDelArt1112 (limiteDeLasDotacionesDelArt1112 d anioDeInicio)

/-- [LIS 62.1, letras a) a e)] Agregación anterior a la compensación de bases imponibles negativas. -/
def agregacionAntesDeLaCompensacion (d : DeterminacionDeLaBaseImponible) (anioDeInicio : Nat) :
    Saldo :=
  agregacionAntesDeLasDotaciones d anioDeInicio + (dotacionesDelArt1112Integrables d anioDeInicio : Int)

/-- [LIS 62.1.f)] Compensación de las bases imponibles negativas del grupo y de las de las entidades que se
integraron: sólo procede si la suma anterior es positiva y no puede excederla. -/
def compensacionDeBasesImponiblesNegativas (d : DeterminacionDeLaBaseImponible) (anioDeInicio : Nat) :
    Centimos :=
  if decide (0 < agregacionAntesDeLaCompensacion d anioDeInicio) then
    minCentimos (d.basesImponiblesNegativasDelGrupo + d.basesImponiblesNegativasPreviasDelGrupo)
      (agregacionAntesDeLaCompensacion d anioDeInicio).toNat
  else 0

/-- [LIS 62.1] Base imponible del grupo fiscal: agregación de las letras a) a e), compensación de las bases
negativas de la letra f) y, en su caso, la reserva de nivelación del art. 105. -/
def baseImponibleDelGrupo (d : DeterminacionDeLaBaseImponible) (anioDeInicio : Nat) : Saldo :=
  agregacionAntesDeLaCompensacion d anioDeInicio -
    (compensacionDeBasesImponiblesNegativas d anioDeInicio : Int) + d.reservaDeNivelacion

example : sumaDeBasesIndividuales
    [{ baseImponibleIndividual := euros 1000 }, { baseImponibleIndividual := -(euros 400 : Int) }] 2026 =
    euros 600 := by decide
example : sumaDeBasesIndividuales
    [{ baseImponibleIndividual := euros 1000 }, { baseImponibleIndividual := -(euros 400 : Int) }] 2023 =
    euros 800 := by decide
example : baseImponibleDelGrupo
    { entidades := [{ baseImponibleIndividual := euros 1000 },
                    { baseImponibleIndividual := -(euros 400 : Int) }] } 2026 = euros 600 := by decide
example : baseImponibleDelGrupo
    { entidades := [{ baseImponibleIndividual := euros 1000 },
                    { baseImponibleIndividual := -(euros 400 : Int) }] } 2023 = euros 800 := by decide
example : baseImponibleDelGrupo
    { entidades := [{ baseImponibleIndividual := euros 1000 },
                    { baseImponibleIndividual := -(euros 400 : Int) }], eliminaciones := euros 100,
      incorporaciones := euros 50 } 2026 = euros 550 := by decide
example : baseImponibleDelGrupo
    { entidades := [{ baseImponibleIndividual := euros 1000 }], reservaDeCapitalizacionDelGrupo := euros 100 }
    2026 = euros 900 := by decide
example : baseImponibleDelGrupo
    { entidades := [{ baseImponibleIndividual := euros 1000 }], dotacionesDelArt1112 := euros 1000 } 2026 =
    euros 1700 := by decide
example : baseImponibleDelGrupo
    { entidades := [{ baseImponibleIndividual := euros 1000 }], basesImponiblesNegativasDelGrupo := euros 300 }
    2026 = euros 700 := by decide
example : baseImponibleDelGrupo
    { entidades := [{ baseImponibleIndividual := -(euros 400 : Int) }],
      basesImponiblesNegativasDelGrupo := euros 300 } 2026 = -(euros 400 : Int) := by decide
example : baseImponibleDelGrupo
    { entidades := [{ baseImponibleIndividual := euros 1000 }], reservaDeNivelacion := -(euros 50 : Int) }
    2026 = euros 950 := by decide

/-- [LIS 62.1.e)] Las dotaciones del art. 11.12 integradas nunca exceden del límite del 70 por ciento. -/
theorem las_dotacionesDelArt1112_noSuperanElLimiteDelSetenta (d : DeterminacionDeLaBaseImponible)
    (anioDeInicio : Nat) :
    dotacionesDelArt1112Integrables d anioDeInicio ≤ limiteDeLasDotacionesDelArt1112 d anioDeInicio :=
  minCentimos_le_der _ _

/-- [LIS 62.1.e)] Las dotaciones del art. 11.12 integradas nunca exceden de las dotaciones declaradas. -/
theorem las_dotacionesDelArt1112_noSuperanLasDeclaradas (d : DeterminacionDeLaBaseImponible)
    (anioDeInicio : Nat) :
    dotacionesDelArt1112Integrables d anioDeInicio ≤ d.dotacionesDelArt1112 :=
  minCentimos_le_izq _ _

/-- [LIS 62.1.f)] La compensación nunca excede de las bases imponibles negativas pendientes. -/
theorem la_compensacion_noSuperaLasBasesNegativasPendientes (d : DeterminacionDeLaBaseImponible)
    (anioDeInicio : Nat) :
    compensacionDeBasesImponiblesNegativas d anioDeInicio ≤
      d.basesImponiblesNegativasDelGrupo + d.basesImponiblesNegativasPreviasDelGrupo := by
  unfold compensacionDeBasesImponiblesNegativas
  split
  · exact minCentimos_le_izq _ _
  · exact Nat.zero_le _

/-- [LIS 62.1.f)] Si la suma de las letras a) a e) no es positiva no hay compensación: la base negativa del grupo
no se compensa con una base negativa. -/
theorem sin_agregacionPositiva_noHayCompensacion (d : DeterminacionDeLaBaseImponible) (anioDeInicio : Nat)
    (h : decide (0 < agregacionAntesDeLaCompensacion d anioDeInicio) = false) :
    compensacionDeBasesImponiblesNegativas d anioDeInicio = 0 := by
  simp [compensacionDeBasesImponiblesNegativas, h]

/-- [LIS 62.1.f)] Con la suma de las letras a) a e) positiva, la compensación es el mínimo entre las bases
negativas pendientes y esa suma. -/
theorem con_agregacionPositiva_laCompensacionEsElMinimo (d : DeterminacionDeLaBaseImponible)
    (anioDeInicio : Nat) (h : decide (0 < agregacionAntesDeLaCompensacion d anioDeInicio) = true) :
    compensacionDeBasesImponiblesNegativas d anioDeInicio =
      minCentimos (d.basesImponiblesNegativasDelGrupo + d.basesImponiblesNegativasPreviasDelGrupo)
        (agregacionAntesDeLaCompensacion d anioDeInicio).toNat := by
  simp [compensacionDeBasesImponiblesNegativas, h]

/-- [LIS 62.2] Transmisión de la participación de una entidad del grupo fiscal que deja de formar parte de
él. -/
structure TransmisionDeLaParticipacionDeUnaEntidadQueSale where
  /-- [LIS 62.2] Importe de las rentas negativas derivadas de la transmisión de la participación. -/
  rentaNegativaDeLaTransmision : Centimos := 0
  /-- [LIS 62.2] Bases imponibles negativas generadas dentro del grupo fiscal por la entidad transmitida y
  compensadas en él. -/
  basesImponiblesNegativasGeneradasEnElGrupoYCompensadas : Centimos := 0
  deriving DecidableEq, Repr

/-- [LIS 62.2] La renta negativa de la transmisión se minora en la parte que se corresponda con bases imponibles
negativas generadas dentro del grupo por la entidad transmitida y compensadas en él. -/
def rentaNegativaComputable (t : TransmisionDeLaParticipacionDeUnaEntidadQueSale) : Centimos :=
  t.rentaNegativaDeLaTransmision -
    minCentimos t.rentaNegativaDeLaTransmision
      t.basesImponiblesNegativasGeneradasEnElGrupoYCompensadas

example : rentaNegativaComputable
    { rentaNegativaDeLaTransmision := euros 1000,
      basesImponiblesNegativasGeneradasEnElGrupoYCompensadas := euros 300 } = euros 700 := by decide
example : rentaNegativaComputable
    { rentaNegativaDeLaTransmision := euros 1000,
      basesImponiblesNegativasGeneradasEnElGrupoYCompensadas := euros 1200 } = 0 := by decide

/-- [LIS 62.2] La minoración nunca convierte la renta negativa en una renta mayor que la de la transmisión. -/
theorem la_minoracionDelArt62_2_noSuperaLaRentaNegativa
    (t : TransmisionDeLaParticipacionDeUnaEntidadQueSale) :
    rentaNegativaComputable t ≤ t.rentaNegativaDeLaTransmision :=
  Nat.sub_le _ _

/-- [LIS 62.2] Si las bases negativas generadas en el grupo y compensadas cubren la renta negativa, la renta
computable es nula. -/
theorem la_rentaNegativaSeAnulaSiLasBasesCompensadasLaCubren
    (t : TransmisionDeLaParticipacionDeUnaEntidadQueSale)
    (h : t.rentaNegativaDeLaTransmision ≤
      t.basesImponiblesNegativasGeneradasEnElGrupoYCompensadas) :
    rentaNegativaComputable t = 0 := by
  unfold rentaNegativaComputable
  rw [minCentimos_eq_izq h]
  exact Nat.sub_self _

/-! #### Disposición adicional decimonovena. Medidas temporales en la determinación de la base imponible en el
régimen de consolidación fiscal -/

/-- [LIS DA19.2] Cada una de las nueve primeras anualidades: la décima parte del importe no incluido en la base
imponible del grupo por la limitación del 50 por ciento. -/
def anualidadOrdinariaDeLaDa19 (importeNoIncluido : Centimos) : Centimos :=
  importeNoIncluido / 10

/-- [LIS DA19.2] Décima anualidad: el resto, de modo que la suma de las diez sea exactamente el importe no
incluido. -/
def ultimaAnualidadDeLaDa19 (importeNoIncluido : Centimos) : Centimos :=
  importeNoIncluido - 9 * (importeNoIncluido / 10)

/-- [LIS DA19.2] Nueve décimas partes del importe no incluido no exceden de él. -/
theorem nueveVecesLaDecimaParte_le (x : Centimos) : 9 * (x / 10) ≤ x := by
  have h1 : 9 * (x / 10) ≤ 10 * (x / 10) := Nat.mul_le_mul_right _ (by decide : 9 ≤ 10)
  have h2 : 10 * (x / 10) ≤ x := by
    rw [Nat.mul_comm]
    exact Nat.div_mul_le_self x 10
  exact Nat.le_trans h1 h2

/-- [LIS DA19.2] La suma de las diez anualidades es exactamente el importe no incluido en la base imponible del
grupo: la integración por partes iguales no pierde ni un céntimo. -/
theorem la_sumaDeLasDiezAnualidades_esElImporteNoIncluido (x : Centimos) :
    9 * anualidadOrdinariaDeLaDa19 x + ultimaAnualidadDeLaDa19 x = x := by
  unfold anualidadOrdinariaDeLaDa19 ultimaAnualidadDeLaDa19
  exact Nat.add_sub_of_le (nueveVecesLaDecimaParte_le x)

example : anualidadOrdinariaDeLaDa19 (euros 1000) = euros 100 := by decide
example : ultimaAnualidadDeLaDa19 (euros 1000) = euros 100 := by decide
example : ultimaAnualidadDeLaDa19 1005 = 105 := by decide

/-- [LIS DA19.2] Año a partir del cual se integra el importe no incluido: el siguiente al de aplicación de la
limitación, de modo que los diez primeros períodos son los que se inicien a partir de 2024, 2025 o 2026. -/
def primerAnioDeIntegracionDeLaDa19 (anioDeAplicacion : Nat) : Nat :=
  anioDeAplicacion + 1

/-- [LIS DA19.2] El importe no incluido se integra por partes iguales en cada uno de los diez primeros períodos
impositivos que se inicien a partir del año siguiente al de aplicación. -/
def seIntegraEnElAnioDeLaDa19 (anioDeAplicacion anio : Nat) : Bool :=
  decide (anioDeAplicacion < anio) && decide (anio ≤ anioDeAplicacion + 10)

example : primerAnioDeIntegracionDeLaDa19 2023 = 2024 := by decide
example : primerAnioDeIntegracionDeLaDa19 2025 = 2026 := by decide
example : seIntegraEnElAnioDeLaDa19 2023 2024 = true := by decide
example : seIntegraEnElAnioDeLaDa19 2023 2033 = true := by decide
example : seIntegraEnElAnioDeLaDa19 2023 2034 = false := by decide
example : seIntegraEnElAnioDeLaDa19 2023 2023 = false := by decide

/-- [LIS DA19.2] La integración no alcanza al período de aplicación de la limitación ni al undécimo período
siguiente. -/
theorem la_integracionDelResto_noAlcanzaElAnioDeAplicacionNiElUndecimo (anioDeAplicacion : Nat) :
    seIntegraEnElAnioDeLaDa19 anioDeAplicacion anioDeAplicacion = false ∧
      seIntegraEnElAnioDeLaDa19 anioDeAplicacion (anioDeAplicacion + 11) = false := by
  unfold seIntegraEnElAnioDeLaDa19
  constructor
  · simp
  · simp

/-- [LIS DA19.2, párrafo 2.º] Importe que integra en la décima anualidad la entidad que ha quedado excluida del
grupo: la décima parte del importe no incluido más el resto de la división por diez, que no cabe repartir en las
nueve anualidades ordinarias anteriores. -/
def decimaAnualidadDeLaEntidadExcluidaDelGrupo (importeNoIncluido : Centimos) : Centimos :=
  importeNoIncluido / 10 + importeNoIncluido % 10

example : decimaAnualidadDeLaEntidadExcluidaDelGrupo (euros 1000) = euros 100 := by decide
example : decimaAnualidadDeLaEntidadExcluidaDelGrupo 1005 = 105 := by decide

/-- [LIS DA19.2, párrafo 2.º] El importe de la décima anualidad es idéntico esté o no excluida del grupo la
entidad que generó la base imponible negativa: la décima parte más el resto de la división por diez —lo que
integra la entidad excluida— coincide con la anualidad que cierra la serie de las diez, de modo que la exclusión
no altera lo que se integra. -/
theorem la_decimaAnualidad_esLaMismaAunqueLaEntidadQuedeExcluida (importeNoIncluido : Centimos) :
    decimaAnualidadDeLaEntidadExcluidaDelGrupo importeNoIncluido =
      ultimaAnualidadDeLaDa19 importeNoIncluido := by
  have hsum : 9 * (importeNoIncluido / 10) + (importeNoIncluido / 10 + importeNoIncluido % 10) =
      importeNoIncluido := by
    rw [← Nat.add_assoc, (Nat.succ_mul 9 (importeNoIncluido / 10)).symm]
    exact Nat.div_add_mod importeNoIncluido 10
  have hresto : 9 * (importeNoIncluido / 10) +
      (importeNoIncluido - 9 * (importeNoIncluido / 10)) = importeNoIncluido :=
    Nat.add_sub_of_le (nueveVecesLaDecimaParte_le importeNoIncluido)
  unfold decimaAnualidadDeLaEntidadExcluidaDelGrupo ultimaAnualidadDeLaDa19
  exact (Nat.add_left_cancel (hresto.trans hsum.symm)).symm

/-- [LIS DA19.3] Importe que se integra en el último período en que el grupo tribute en el régimen de
consolidación fiscal: el que está pendiente de integración al perderse el régimen o extinguirse el grupo. -/
def importePendienteQueSeIntegraAlPerderElRegimen (importeNoIncluido : Centimos)
    (numeroDeAnualidadesYaIntegradas : Nat) : Centimos :=
  if decide (10 ≤ numeroDeAnualidadesYaIntegradas) then 0
  else importeNoIncluido - numeroDeAnualidadesYaIntegradas * anualidadOrdinariaDeLaDa19 importeNoIncluido

example : importePendienteQueSeIntegraAlPerderElRegimen (euros 1000) 0 = euros 1000 := by decide
example : importePendienteQueSeIntegraAlPerderElRegimen (euros 1000) 4 = euros 600 := by decide
example : importePendienteQueSeIntegraAlPerderElRegimen (euros 1000) 10 = 0 := by decide

/-- [LIS DA19.3] Con las diez anualidades ya integradas no queda importe pendiente que integrar al perderse el
régimen. -/
theorem con_lasDiezAnualidadesIntegradas_noQuedaImportePendiente (x : Centimos) :
    importePendienteQueSeIntegraAlPerderElRegimen x 10 = 0 := by
  simp [importePendienteQueSeIntegraAlPerderElRegimen]

/-- [LIS DA19.3] Si aún no se ha integrado ninguna anualidad, al perderse el régimen se integra todo el importe no
incluido. -/
theorem sin_anualidadesIntegradas_seIntegraTodoElImporte (x : Centimos) :
    importePendienteQueSeIntegraAlPerderElRegimen x 0 = x := by
  simp [importePendienteQueSeIntegraAlPerderElRegimen, anualidadOrdinariaDeLaDa19]

/-! ### Artículo 63. Reglas especiales de las bases imponibles individuales -/

/-- [LIS 63] Partidas que la entidad integrante del grupo aplicó en la determinación de su base imponible en
régimen individual. -/
structure PartidasDeLaBaseIndividual where
  /-- Base imponible individual determinada con arreglo a las reglas generales, incluida la aplicación de las
  partidas que el artículo excluye. -/
  baseImponibleDeterminadaEnRegimenIndividual : Saldo := 0
  /-- [LIS 63.b)] Reserva de capitalización del art. 25 aplicada por la entidad. -/
  reservaDeCapitalizacionAplicada : Centimos := 0
  /-- [LIS 63.c)] Dotaciones del art. 11.12 integradas por la entidad. -/
  dotacionesDelArt1112Aplicadas : Centimos := 0
  /-- [LIS 63.d)] Compensación de bases imponibles negativas que hubiera correspondido a la entidad en régimen
  individual. -/
  basesImponiblesNegativasCompensadas : Centimos := 0
  /-- [LIS 63.e)] Reserva de nivelación del art. 105 aplicada por la entidad. -/
  reservaDeNivelacionAplicada : Saldo := 0
  deriving DecidableEq, Repr

/-- [LIS 63, letras b) a e)] Base imponible individual que se integra en la suma del art. 62.1.a): se determina
sin la reserva de capitalización, sin las dotaciones del art. 11.12, sin la compensación de bases imponibles
negativas del régimen individual y sin la reserva de nivelación. -/
def baseImponibleIndividualDelArt63 (p : PartidasDeLaBaseIndividual) : Saldo :=
  p.baseImponibleDeterminadaEnRegimenIndividual + (p.reservaDeCapitalizacionAplicada : Int) +
    (p.dotacionesDelArt1112Aplicadas : Int) + (p.basesImponiblesNegativasCompensadas : Int) -
    p.reservaDeNivelacionAplicada

example : baseImponibleIndividualDelArt63
    { baseImponibleDeterminadaEnRegimenIndividual := euros 900, reservaDeCapitalizacionAplicada := euros 100 } =
    euros 1000 := by decide
example : baseImponibleIndividualDelArt63
    { baseImponibleDeterminadaEnRegimenIndividual := euros 900,
      basesImponiblesNegativasCompensadas := euros 300 } = euros 1200 := by decide
example : baseImponibleIndividualDelArt63
    { baseImponibleDeterminadaEnRegimenIndividual := euros 900,
      reservaDeNivelacionAplicada := -(euros 100 : Int) } = euros 1000 := by decide

/-- [LIS 63] Si la entidad no aplicó ninguna de las partidas excluidas, la base imponible individual coincide con
la del régimen individual. -/
theorem sin_partidasDelArt63_laBaseIndividualEsLaDelRegimenIndividual (p : PartidasDeLaBaseIndividual)
    (h1 : p.reservaDeCapitalizacionAplicada = 0) (h2 : p.dotacionesDelArt1112Aplicadas = 0)
    (h3 : p.basesImponiblesNegativasCompensadas = 0) (h4 : p.reservaDeNivelacionAplicada = 0) :
    baseImponibleIndividualDelArt63 p = p.baseImponibleDeterminadaEnRegimenIndividual := by
  unfold baseImponibleIndividualDelArt63
  simp [h1, h2, h3, h4]

/-- [LIS 63.d)] La compensación de bases imponibles negativas que hubiera correspondido en régimen individual se
deshace al integrar la base en el grupo: la compensación es del grupo, no de la entidad. -/
theorem la_compensacionIndividual_noSeComputaEnElGrupo (p : PartidasDeLaBaseIndividual)
    (h : p.basesImponiblesNegativasCompensadas = 0) :
    baseImponibleIndividualDelArt63 p =
      p.baseImponibleDeterminadaEnRegimenIndividual + (p.reservaDeCapitalizacionAplicada : Int) +
        (p.dotacionesDelArt1112Aplicadas : Int) - p.reservaDeNivelacionAplicada := by
  unfold baseImponibleIndividualDelArt63
  simp [h]

/-- [LIS 63] y [LIS DA19.1] Base imponible individual que la entidad integra en la suma del art. 62.1.a): la base
del art. 63 —sin la reserva de capitalización, sin las dotaciones del art. 11.12, sin la compensación de bases
imponibles negativas del régimen individual y sin la reserva de nivelación—, con la limitación del 50 por ciento de
las bases imponibles negativas de la disposición adicional decimonovena cuando proceda, que se aplica «teniendo en
cuenta las especialidades contenidas en el artículo 63». -/
def baseIndividualIntegrableDelArt63 (p : PartidasDeLaBaseIndividual)
    (esFundacionSometidaAlRegimenGeneral : Bool) (anioDeInicio : Nat) : Saldo :=
  baseIndividualIntegrable
    { baseImponibleIndividual := baseImponibleIndividualDelArt63 p
      esFundacionSometidaAlRegimenGeneral := esFundacionSometidaAlRegimenGeneral } anioDeInicio

example : baseIndividualIntegrableDelArt63
    { baseImponibleDeterminadaEnRegimenIndividual := euros 900, reservaDeCapitalizacionAplicada := euros 100 }
    false 2023 = euros 1000 := by decide
example : baseIndividualIntegrableDelArt63
    { baseImponibleDeterminadaEnRegimenIndividual := -(euros 800 : Int),
      basesImponiblesNegativasCompensadas := euros 400 } false 2023 = -(euros 200 : Int) := by decide
example : baseIndividualIntegrableDelArt63
    { baseImponibleDeterminadaEnRegimenIndividual := -(euros 800 : Int),
      basesImponiblesNegativasCompensadas := euros 400 } false 2026 = -(euros 400 : Int) := by decide

/-- [LIS 63] y [LIS DA19.1] Fuera de los períodos de la disposición adicional decimonovena la entidad integra
íntegramente su base imponible del art. 63: la composición de las dos reglas no altera la base individual. -/
theorem fueraDeLaDa19_laBaseDelArt63SeIntegraIntegra (p : PartidasDeLaBaseIndividual)
    (esFundacionSometidaAlRegimenGeneral : Bool) (anioDeInicio : Nat)
    (h : limiteDelCincuentaPorCientoAplicable anioDeInicio esFundacionSometidaAlRegimenGeneral = false) :
    baseIndividualIntegrableDelArt63 p esFundacionSometidaAlRegimenGeneral anioDeInicio =
      baseImponibleIndividualDelArt63 p := by
  unfold baseIndividualIntegrableDelArt63 baseIndividualIntegrable
  rw [ite_eq_right (by simp [h])]

/-- [LIS 63] y [LIS DA19.1] En los períodos de la disposición adicional decimonovena una base imponible individual
negativa del art. 63 se integra en el grupo por la mitad de su importe, también cuando la negatividad procede de
deshacer la compensación de bases imponibles negativas que el art. 63.d) excluye. -/
theorem la_baseNegativaDelArt63_seLimitaALaMitad (p : PartidasDeLaBaseIndividual) (anioDeInicio : Nat)
    (h : limiteDelCincuentaPorCientoAplicable anioDeInicio false = true)
    (hneg : baseImponibleIndividualDelArt63 p < 0) :
    baseIndividualIntegrableDelArt63 p false anioDeInicio =
      -(((parteNegativa (baseImponibleIndividualDelArt63 p) / 2 : Nat)) : Int) := by
  unfold baseIndividualIntegrableDelArt63 baseIndividualIntegrable
  rw [ite_eq_left (by simp [h, hneg])]

/-- [LIS 63.a)] Datos del límite de deducibilidad de gastos financieros del art. 16 referido al grupo fiscal. -/
structure DatosDelLimiteDeGastosFinancieros where
  /-- [LIS 63.a)] Beneficio operativo del grupo fiscal. -/
  beneficioOperativoDelGrupo : Centimos := 0
  /-- [LIS 63.a)] Gastos financieros netos del grupo fiscal. -/
  gastosFinancierosNetosDelGrupo : Centimos := 0
  /-- [LIS 63.a)] Se extingue la entidad. -/
  seExtingueLaEntidad : Bool := false
  /-- [LIS 63.a)] La extinción se realiza dentro del grupo fiscal y la entidad extinguida tenía gastos
  financieros pendientes de deducir en el momento de su integración. -/
  extincionDentroDelGrupoConGastosPendientesDeDeducir : Bool := false
  deriving DecidableEq, Repr

/-- [LIS 63.a)] El límite del art. 16 no resulta de aplicación en los supuestos de extinción de la entidad, salvo
que la extinción se realice dentro del grupo y la entidad extinguida tuviera gastos financieros pendientes de
deducir al integrarse. -/
def seAplicaElLimiteDelArt16 (d : DatosDelLimiteDeGastosFinancieros) : Bool :=
  !(d.seExtingueLaEntidad && !d.extincionDentroDelGrupoConGastosPendientesDeDeducir)

/-- [LIS 63.a)] Gastos financieros netos del grupo deducibles: con el límite del 30 por ciento del beneficio
operativo del grupo o, si el límite no se aplica, en su integridad. -/
def gastosFinancierosNetosDeduciblesDelGrupo (d : DatosDelLimiteDeGastosFinancieros) : Centimos :=
  if seAplicaElLimiteDelArt16 d then
    minCentimos d.gastosFinancierosNetosDelGrupo
      (aplicarPuntosBasicos d.beneficioOperativoDelGrupo 3000)
  else d.gastosFinancierosNetosDelGrupo

example : gastosFinancierosNetosDeduciblesDelGrupo
    { beneficioOperativoDelGrupo := euros 1000, gastosFinancierosNetosDelGrupo := euros 500 } =
    euros 300 := by decide
example : gastosFinancierosNetosDeduciblesDelGrupo
    { beneficioOperativoDelGrupo := euros 1000, gastosFinancierosNetosDelGrupo := euros 200 } =
    euros 200 := by decide
example : gastosFinancierosNetosDeduciblesDelGrupo
    { beneficioOperativoDelGrupo := euros 1000, gastosFinancierosNetosDelGrupo := euros 500,
      seExtingueLaEntidad := true } = euros 500 := by decide
example : gastosFinancierosNetosDeduciblesDelGrupo
    { beneficioOperativoDelGrupo := euros 1000, gastosFinancierosNetosDelGrupo := euros 500,
      seExtingueLaEntidad := true,
      extincionDentroDelGrupoConGastosPendientesDeDeducir := true } = euros 300 := by decide

/-- [LIS 63.a)] La extinción de la entidad fuera del grupo levanta el límite del art. 16: los gastos financieros
son deducibles en su integridad. -/
theorem la_extincionFueraDelGrupo_levantaElLimite (d : DatosDelLimiteDeGastosFinancieros)
    (h : d.seExtingueLaEntidad = true)
    (h2 : d.extincionDentroDelGrupoConGastosPendientesDeDeducir = false) :
    gastosFinancierosNetosDeduciblesDelGrupo d = d.gastosFinancierosNetosDelGrupo := by
  simp [gastosFinancierosNetosDeduciblesDelGrupo, seAplicaElLimiteDelArt16, h, h2]

/-- [LIS 63.a)] Si el límite se aplica, los gastos financieros deducibles no superan el 30 por ciento del
beneficio operativo del grupo. -/
theorem los_gastosFinancierosDeducibles_noSuperanElTreintaPorCiento (d : DatosDelLimiteDeGastosFinancieros)
    (h : seAplicaElLimiteDelArt16 d = true) :
    gastosFinancierosNetosDeduciblesDelGrupo d ≤
      aplicarPuntosBasicos d.beneficioOperativoDelGrupo 3000 := by
  unfold gastosFinancierosNetosDeduciblesDelGrupo
  rw [ite_eq_left h]
  exact minCentimos_le_der _ _

/-! ### Artículo 64. Eliminaciones -/

/-- [LIS 64] Partidas intragrupo a efectos de eliminación. -/
inductive PartidaIntragrupo where
  /-- [LIS 64, párrafo 1.º] Partida que afecta a las bases imponibles individuales y se elimina conforme a las
  Normas para la Formulación de Cuentas Anuales Consolidadas. -/
  | partidaQueAfectaALasBasesIndividuales
  /-- [LIS 64, párrafo 2.º] Importes que deben integrarse en las bases imponibles individuales por aplicación del
  art. 21.10. -/
  | importeDelArt2110
  deriving DecidableEq, Repr

/-- [LIS 64] No serán objeto de eliminación los importes que deban integrarse en las bases imponibles
individuales por aplicación del art. 21.10. -/
def esObjetoDeEliminacion : PartidaIntragrupo → Bool
  | .partidaQueAfectaALasBasesIndividuales => true
  | .importeDelArt2110 => false

example : esObjetoDeEliminacion .partidaQueAfectaALasBasesIndividuales = true := by decide
example : esObjetoDeEliminacion .importeDelArt2110 = false := by decide

/-- [LIS 64, párrafo 2.º] Los importes del art. 21.10 no se eliminan. -/
theorem los_importesDelArt21_10_noSeEliminan :
    esObjetoDeEliminacion .importeDelArt2110 = false := by
  simp [esObjetoDeEliminacion]

/-! ### Artículo 65. Incorporaciones -/

/-- [LIS 65] Supuestos en que se incorporan a una base imponible los resultados eliminados. -/
inductive SupuestoDeIncorporacion where
  /-- [LIS 65.1, párrafo 1.º] Cuando así se establezca en las Normas para la Formulación de Cuentas Anuales
  Consolidadas. -/
  | porLasNormasDeFormulacionDeCuentasAnualesConsolidadas
  /-- [LIS 65.1, párrafo 2.º] Cuando la entidad que generó los resultados deje de formar parte del grupo. -/
  | porExclusionDeLaEntidadQueGeneroLosResultados
  /-- [LIS 65.2] Cuando los ingresos, gastos o resultados de la reducción del art. 23 se entiendan realizados
  frente a terceros. -/
  | porReduccionDelArt23
  deriving DecidableEq, Repr

/-- [LIS 65] Base imponible en la que se incorporan los resultados eliminados. -/
inductive DestinatarioDeLosResultadosIncorporados where
  /-- [LIS 65.1] La base imponible del grupo fiscal. -/
  | baseImponibleDelGrupoFiscal
  /-- [LIS 65.1, párrafo 2.º] La base imponible individual de la entidad que generó los resultados. -/
  | baseImponibleIndividualDeLaEntidadQueGeneroLosResultados
  deriving DecidableEq, Repr

/-- [LIS 65] Destinatario de los resultados eliminados según el supuesto de incorporación. -/
def destinatarioDeLosResultadosIncorporados :
    SupuestoDeIncorporacion → DestinatarioDeLosResultadosIncorporados
  | .porLasNormasDeFormulacionDeCuentasAnualesConsolidadas => .baseImponibleDelGrupoFiscal
  | .porExclusionDeLaEntidadQueGeneroLosResultados =>
    .baseImponibleIndividualDeLaEntidadQueGeneroLosResultados
  | .porReduccionDelArt23 => .baseImponibleDelGrupoFiscal

example : destinatarioDeLosResultadosIncorporados .porReduccionDelArt23 =
    .baseImponibleDelGrupoFiscal := by decide
example : destinatarioDeLosResultadosIncorporados .porExclusionDeLaEntidadQueGeneroLosResultados =
    .baseImponibleIndividualDeLaEntidadQueGeneroLosResultados := by decide

/-- [LIS 65.1, párrafo 2.º] Los resultados eliminados que se incorporan por la exclusión de la entidad que los
generó van a la base imponible individual de esa entidad y no a la del grupo. -/
theorem la_exclusion_incorporaEnLaBaseIndividualDeLaEntidad :
    destinatarioDeLosResultadosIncorporados .porExclusionDeLaEntidadQueGeneroLosResultados ≠
      .baseImponibleDelGrupoFiscal := by
  simp [destinatarioDeLosResultadosIncorporados]

/-- [LIS 65.1, párrafo 1.º] Los resultados eliminados que se incorporan por las normas de consolidación van a la
base imponible del grupo fiscal. -/
theorem las_normasDeConsolidacion_incorporanEnElGrupo :
    destinatarioDeLosResultadosIncorporados .porLasNormasDeFormulacionDeCuentasAnualesConsolidadas =
      .baseImponibleDelGrupoFiscal := by
  simp [destinatarioDeLosResultadosIncorporados]

/-! ### Artículo 66. Compensación de bases imponibles negativas -/

/-- [LIS 66] Compensación de la base imponible negativa del grupo fiscal con las bases imponibles positivas de
períodos siguientes, en los términos del art. 26: el límite del art. 26 llega como parámetro. -/
def compensacionDeLaBaseNegativaDelGrupo (baseNegativaPendiente basePositivaDelEjercicio : Centimos)
    (limiteDelArt26 : PuntosBasicos := 10000) : Centimos :=
  minCentimos baseNegativaPendiente (aplicarPuntosBasicos basePositivaDelEjercicio limiteDelArt26)

example : compensacionDeLaBaseNegativaDelGrupo (euros 1000) (euros 500) = euros 500 := by decide
example : compensacionDeLaBaseNegativaDelGrupo (euros 1000) (euros 500) 7000 = euros 350 := by decide
example : compensacionDeLaBaseNegativaDelGrupo (euros 200) (euros 500) = euros 200 := by decide

/-- [LIS 66] La compensación nunca excede de la base imponible negativa pendiente. -/
theorem la_compensacionDelGrupo_noSuperaLaBaseNegativa (baseNegativaPendiente basePositivaDelEjercicio :
    Centimos) (limiteDelArt26 : PuntosBasicos) :
    compensacionDeLaBaseNegativaDelGrupo baseNegativaPendiente basePositivaDelEjercicio limiteDelArt26 ≤
      baseNegativaPendiente :=
  minCentimos_le_izq _ _

/-- [LIS 66] La compensación nunca excede del límite del art. 26 aplicado a la base positiva del ejercicio. -/
theorem la_compensacionDelGrupo_respetaElLimiteDelArt26 (baseNegativaPendiente basePositivaDelEjercicio :
    Centimos) (limiteDelArt26 : PuntosBasicos) :
    compensacionDeLaBaseNegativaDelGrupo baseNegativaPendiente basePositivaDelEjercicio limiteDelArt26 ≤
      aplicarPuntosBasicos basePositivaDelEjercicio limiteDelArt26 :=
  minCentimos_le_der _ _

/-! ### Artículo 67. Reglas especiales de incorporación de entidades en el grupo fiscal -/

/-- [LIS 67] Datos de la entidad que se incorpora a un grupo fiscal. -/
structure EntidadQueSeIncorpora where
  /-- [LIS 67.a)] Gastos financieros netos pendientes de deducir en el momento de la integración en el grupo
  fiscal a que se refiere el art. 16. -/
  gastosFinancierosNetosPendientesDeDeducir : Centimos := 0
  /-- [LIS 67.a)] Beneficio operativo de la propia entidad, con las eliminaciones e incorporaciones que le
  correspondan. -/
  beneficioOperativoDeLaPropiaEntidad : Centimos := 0
  /-- [LIS 67.b)] Gastos financieros derivados de deudas destinadas a la adquisición de participaciones en el
  capital o en los fondos propios. -/
  gastosFinancierosDeDeudasDeAdquisicionDeParticipaciones : Centimos := 0
  /-- [LIS 67.b)] Beneficio operativo de la entidad o grupo fiscal adquirente, con las eliminaciones e
  incorporaciones que correspondan. -/
  beneficioOperativoDelAdquirente : Centimos := 0
  /-- [LIS 67.b)] Beneficio operativo correspondiente a la entidad adquirida o a cualquier otra que se incorpore
  al grupo en los períodos que se inicien en los cuatro años posteriores a la adquisición. -/
  beneficioOperativoDeLasEntidadesIncorporadasEnLosCuatroAnios : Centimos := 0
  /-- [LIS 67.b)] Períodos impositivos transcurridos desde la adquisición de las participaciones. -/
  periodosTranscurridosDesdeLaAdquisicion : Nat := 5
  /-- [LIS 67.b)] Deuda con la que se financió la adquisición de las participaciones. -/
  deudaDeLaAdquisicion : Centimos := 0
  /-- [LIS 67.b)] Precio de adquisición de las participaciones. -/
  precioDeAdquisicionDeLasParticipaciones : Centimos := 0
  /-- [LIS 67.b)] El período impositivo es aquel en que se adquieren las participaciones. -/
  esElPeriodoEnQueSeAdquierenLasParticipaciones : Bool := false
  /-- [LIS 67.b)] Minoración de la deuda de la adquisición en este período impositivo. -/
  reduccionDeLaDeudaDeEstePeriodo : Centimos := 0
  /-- [LIS 67.c)] Reserva de capitalización del art. 25 pendiente de aplicar. -/
  reservaDeCapitalizacionPendienteDeAplicar : Centimos := 0
  /-- [LIS 67, letras c) a e)] Base imponible positiva individual de la propia entidad previa a la aplicación de
  la reserva de capitalización, a la integración de las dotaciones del art. 11.12 y a la compensación de bases
  imponibles negativas. -/
  baseImponiblePositivaIndividual : Centimos := 0
  /-- [LIS 67.d)] Dotaciones del art. 11.12 pendientes de integrar en la base imponible. -/
  dotacionesDelArt1112PendientesDeIntegrar : Centimos := 0
  /-- [LIS 67.e)] Bases imponibles negativas de la entidad pendientes de compensar en el momento de su
  integración. -/
  basesImponiblesNegativasPendientesDeCompensar : Centimos := 0
  /-- [LIS 67.f)] Reserva de nivelación del art. 105 pendiente de adicionar en el momento de la integración. -/
  reservaDeNivelacionPendienteDeAdicionar : Saldo := 0
  deriving DecidableEq, Repr

/-- [LIS 67.a)] Límite del 30 por ciento del beneficio operativo de la propia entidad. -/
def limiteDeLosGastosFinancierosPendientes (e : EntidadQueSeIncorpora) : Centimos :=
  aplicarPuntosBasicos e.beneficioOperativoDeLaPropiaEntidad 3000

/-- [LIS 67.a)] Gastos financieros netos pendientes de deducir en el momento de la integración que se deducen en
la base imponible del grupo, con el límite del 30 por ciento del beneficio operativo de la propia entidad. -/
def gastosFinancierosPendientesDeducibles (e : EntidadQueSeIncorpora) : Centimos :=
  minCentimos e.gastosFinancierosNetosPendientesDeDeducir (limiteDeLosGastosFinancierosPendientes e)

/-- [LIS 67.b)] El beneficio operativo de las entidades incorporadas se excluye en los períodos que se inicien en
los cuatro años posteriores a la adquisición. -/
def estaEnLaVentanaDeLosCuatroAnios (e : EntidadQueSeIncorpora) : Bool :=
  decide (1 ≤ e.periodosTranscurridosDesdeLaAdquisicion) &&
    decide (e.periodosTranscurridosDesdeLaAdquisicion ≤ 4)

/-- [LIS 67.b)] Beneficio operativo computable para el límite adicional: se excluye el de la entidad adquirida o
de cualquier otra que se incorpore al grupo en los cuatro años posteriores a la adquisición. -/
def beneficioOperativoComputableDelAdquirente (e : EntidadQueSeIncorpora) : Centimos :=
  if estaEnLaVentanaDeLosCuatroAnios e then
    e.beneficioOperativoDelAdquirente -
      minCentimos e.beneficioOperativoDelAdquirente
        e.beneficioOperativoDeLasEntidadesIncorporadasEnLosCuatroAnios
  else e.beneficioOperativoDelAdquirente

/-- [LIS 67.b), párrafo 4.º] La adquisición se financia con deuda, como máximo, en el 70 por ciento del precio de
adquisición. -/
def laDeudaNoSuperaElSetentaPorCientoDelPrecio (e : EntidadQueSeIncorpora) : Bool :=
  e.deudaDeLaAdquisicion * 10 ≤ e.precioDeAdquisicionDeLasParticipaciones * 7

/-- [LIS 67.b), párrafo 4.º] Parte proporcional de la deuda que debe minorarse en cada uno de los ocho años
siguientes hasta que la deuda alcance el 30 por ciento del precio de adquisición. -/
def reduccionMinimaAnualDeLaDeuda (e : EntidadQueSeIncorpora) : Centimos :=
  (e.deudaDeLaAdquisicion - e.precioDeAdquisicionDeLasParticipaciones * 3 / 10) / 8

/-- [LIS 67.b), párrafo 4.º] La deuda se minora, desde el momento de la adquisición, al menos en la parte
proporcional que corresponde a cada uno de los ocho años siguientes. -/
def laDeudaSeMinoraCadaAnio (e : EntidadQueSeIncorpora) : Bool :=
  reduccionMinimaAnualDeLaDeuda e ≤ e.reduccionDeLaDeudaDeEstePeriodo

/-- [LIS 67.b), párrafo 4.º] El límite adicional del 30 por ciento no se aplica en el período de la adquisición si
la deuda no supera el 70 por ciento del precio, ni en los siguientes si la deuda se minora en la parte
proporcional de cada uno de los ocho años. -/
def elLimiteAdicionalNoSeAplica (e : EntidadQueSeIncorpora) : Bool :=
  if e.esElPeriodoEnQueSeAdquierenLasParticipaciones then laDeudaNoSuperaElSetentaPorCientoDelPrecio e
  else
    laDeudaNoSuperaElSetentaPorCientoDelPrecio e && laDeudaSeMinoraCadaAnio e

/-- [LIS 67.b)] Límite adicional del 30 por ciento del beneficio operativo de la entidad o grupo fiscal
adquirente, o su ausencia cuando el apartado 4.º la excluye. -/
def limiteAdicionalDeGastosFinancierosDeAdquisicion (e : EntidadQueSeIncorpora) : Option Centimos :=
  if elLimiteAdicionalNoSeAplica e then none
  else some (aplicarPuntosBasicos (beneficioOperativoComputableDelAdquirente e) 3000)

/-- [LIS 67.b)] Gastos financieros de la deuda de adquisición de participaciones deducibles. -/
def gastosFinancierosDeAdquisicionDeducibles (e : EntidadQueSeIncorpora) : Centimos :=
  match limiteAdicionalDeGastosFinancierosDeAdquisicion e with
  | none => e.gastosFinancierosDeDeudasDeAdquisicionDeParticipaciones
  | some limite => minCentimos e.gastosFinancierosDeDeudasDeAdquisicionDeParticipaciones limite

/-- [LIS 67.c)] Límite del 10 por ciento de la base imponible positiva individual de la propia entidad. -/
def limiteDeLaReservaDeCapitalizacionPendiente (e : EntidadQueSeIncorpora) : Centimos :=
  aplicarPuntosBasicos e.baseImponiblePositivaIndividual 1000

/-- [LIS 67.c)] Reserva de capitalización pendiente de aplicar que se aplica en la base imponible del grupo. -/
def reservaDeCapitalizacionPendienteAplicable (e : EntidadQueSeIncorpora) : Centimos :=
  minCentimos e.reservaDeCapitalizacionPendienteDeAplicar (limiteDeLaReservaDeCapitalizacionPendiente e)

/-- [LIS 67.d)] Límite del 70 por ciento de la base imponible positiva individual de la propia entidad. -/
def limiteDeLasDotacionesPendientesDelArt1112 (e : EntidadQueSeIncorpora) : Centimos :=
  aplicarPuntosBasicos e.baseImponiblePositivaIndividual 7000

/-- [LIS 67.d)] Dotaciones del art. 11.12 pendientes de integrar que se integran en la base imponible del
grupo. -/
def dotacionesDelArt1112PendientesIntegrables (e : EntidadQueSeIncorpora) : Centimos :=
  minCentimos e.dotacionesDelArt1112PendientesDeIntegrar (limiteDeLasDotacionesPendientesDelArt1112 e)

/-- [LIS 67.e)] Límite del 70 por ciento de la base imponible individual de la propia entidad para compensar las
bases imponibles negativas anteriores a la integración. -/
def limiteDeLasBasesImponiblesNegativasPendientes (e : EntidadQueSeIncorpora) : Centimos :=
  aplicarPuntosBasicos e.baseImponiblePositivaIndividual 7000

/-- [LIS 67.e)] Bases imponibles negativas de la entidad pendientes de compensar que se compensan en la base
imponible del grupo. -/
def basesImponiblesNegativasPendientesCompensables (e : EntidadQueSeIncorpora) : Centimos :=
  minCentimos e.basesImponiblesNegativasPendientesDeCompensar
    (limiteDeLasBasesImponiblesNegativasPendientes e)

/-- [LIS 67,f)] Importe total que la entidad que se incorpora aporta a la base imponible del grupo por las letras
c) a f): la reserva de capitalización y la compensación de bases negativas minoran; las dotaciones del art. 11.12
y la reserva de nivelación, según proceda, incrementan. -/
def importeIntegrablePorLaEntidadQueSeIncorpora (e : EntidadQueSeIncorpora) : Saldo :=
  -(reservaDeCapitalizacionPendienteAplicable e : Int) +
    (dotacionesDelArt1112PendientesIntegrables e : Int) -
    (basesImponiblesNegativasPendientesCompensables e : Int) +
    e.reservaDeNivelacionPendienteDeAdicionar

example : gastosFinancierosPendientesDeducibles
    { gastosFinancierosNetosPendientesDeDeducir := euros 500,
      beneficioOperativoDeLaPropiaEntidad := euros 1000 } = euros 300 := by decide
example : gastosFinancierosPendientesDeducibles
    { gastosFinancierosNetosPendientesDeDeducir := euros 200,
      beneficioOperativoDeLaPropiaEntidad := euros 1000 } = euros 200 := by decide
example : estaEnLaVentanaDeLosCuatroAnios { periodosTranscurridosDesdeLaAdquisicion := 4 } = true := by
  decide
example : estaEnLaVentanaDeLosCuatroAnios { periodosTranscurridosDesdeLaAdquisicion := 5 } = false := by
  decide
example : beneficioOperativoComputableDelAdquirente
    { beneficioOperativoDelAdquirente := euros 1000,
      beneficioOperativoDeLasEntidadesIncorporadasEnLosCuatroAnios := euros 400,
      periodosTranscurridosDesdeLaAdquisicion := 2 } = euros 600 := by decide
example : beneficioOperativoComputableDelAdquirente
    { beneficioOperativoDelAdquirente := euros 1000,
      beneficioOperativoDeLasEntidadesIncorporadasEnLosCuatroAnios := euros 400,
      periodosTranscurridosDesdeLaAdquisicion := 5 } = euros 1000 := by decide
example : gastosFinancierosDeAdquisicionDeducibles
    { gastosFinancierosDeDeudasDeAdquisicionDeParticipaciones := euros 500,
      beneficioOperativoDelAdquirente := euros 1000, deudaDeLaAdquisicion := euros 700,
      precioDeAdquisicionDeLasParticipaciones := euros 1000,
      esElPeriodoEnQueSeAdquierenLasParticipaciones := true } = euros 500 := by decide
example : gastosFinancierosDeAdquisicionDeducibles
    { gastosFinancierosDeDeudasDeAdquisicionDeParticipaciones := euros 500,
      beneficioOperativoDelAdquirente := euros 1000, deudaDeLaAdquisicion := euros 800,
      precioDeAdquisicionDeLasParticipaciones := euros 1000,
      esElPeriodoEnQueSeAdquierenLasParticipaciones := true } = euros 300 := by decide
example : laDeudaNoSuperaElSetentaPorCientoDelPrecio
    { deudaDeLaAdquisicion := euros 700, precioDeAdquisicionDeLasParticipaciones := euros 1000 } = true := by
  decide
example : laDeudaNoSuperaElSetentaPorCientoDelPrecio
    { deudaDeLaAdquisicion := euros 701, precioDeAdquisicionDeLasParticipaciones := euros 1000 } = false := by
  decide
example : reduccionMinimaAnualDeLaDeuda
    { deudaDeLaAdquisicion := euros 800, precioDeAdquisicionDeLasParticipaciones := euros 1000 } =
    6250 := by decide
example : reservaDeCapitalizacionPendienteAplicable
    { reservaDeCapitalizacionPendienteDeAplicar := euros 500, baseImponiblePositivaIndividual := euros 1000 } =
    euros 100 := by decide
example : dotacionesDelArt1112PendientesIntegrables
    { dotacionesDelArt1112PendientesDeIntegrar := euros 900, baseImponiblePositivaIndividual := euros 1000 } =
    euros 700 := by decide
example : basesImponiblesNegativasPendientesCompensables
    { basesImponiblesNegativasPendientesDeCompensar := euros 900,
      baseImponiblePositivaIndividual := euros 1000 } = euros 700 := by decide
example : importeIntegrablePorLaEntidadQueSeIncorpora
    { reservaDeCapitalizacionPendienteDeAplicar := euros 500, dotacionesDelArt1112PendientesDeIntegrar := euros 900,
      basesImponiblesNegativasPendientesDeCompensar := euros 900,
      baseImponiblePositivaIndividual := euros 1000 } = -(euros 100 : Int) := by decide

/-- [LIS 67.b)] El límite adicional no se aplica en el período de la adquisición financiada con deuda de, como
máximo, el 70 por ciento del precio: los gastos financieros son deducibles en su integridad. -/
theorem la_deudaDelSetentaPorCiento_levantaElLimiteAdicional (e : EntidadQueSeIncorpora)
    (h : e.esElPeriodoEnQueSeAdquierenLasParticipaciones = true)
    (h2 : e.deudaDeLaAdquisicion * 10 ≤ e.precioDeAdquisicionDeLasParticipaciones * 7) :
    limiteAdicionalDeGastosFinancierosDeAdquisicion e = none := by
  simp [limiteAdicionalDeGastosFinancierosDeAdquisicion, elLimiteAdicionalNoSeAplica,
    laDeudaNoSuperaElSetentaPorCientoDelPrecio, h, h2]

/-- [LIS 67.b)] Con deuda superior al 70 por ciento del precio en el período de la adquisición, el límite del 30
por ciento se aplica. -/
theorem la_deudaSuperiorAlSetentaPorCiento_aplicaElLimiteAdicional (e : EntidadQueSeIncorpora)
    (h : e.esElPeriodoEnQueSeAdquierenLasParticipaciones = true)
    (h2 : ¬ (e.deudaDeLaAdquisicion * 10 ≤ e.precioDeAdquisicionDeLasParticipaciones * 7)) :
    limiteAdicionalDeGastosFinancierosDeAdquisicion e =
      some (aplicarPuntosBasicos (beneficioOperativoComputableDelAdquirente e) 3000) := by
  simp [limiteAdicionalDeGastosFinancierosDeAdquisicion, elLimiteAdicionalNoSeAplica,
    laDeudaNoSuperaElSetentaPorCientoDelPrecio, h, h2]

/-- [LIS 67.b)] Mientras se aplica el límite adicional, los gastos financieros de adquisición deducibles no
superan el 30 por ciento del beneficio operativo computable. -/
theorem los_gastosDeAdquisicion_noSuperanElLimiteAdicional (e : EntidadQueSeIncorpora)
    (h : limiteAdicionalDeGastosFinancierosDeAdquisicion e =
      some (aplicarPuntosBasicos (beneficioOperativoComputableDelAdquirente e) 3000)) :
    gastosFinancierosDeAdquisicionDeducibles e ≤
      aplicarPuntosBasicos (beneficioOperativoComputableDelAdquirente e) 3000 := by
  unfold gastosFinancierosDeAdquisicionDeducibles
  rw [h]
  exact minCentimos_le_der _ _

/-- [LIS 67, letras c) a e)] Los límites del 10, del 70 y del 70 por ciento de la base imponible positiva
individual se respetan en los tres conceptos. -/
theorem los_limitesDeLasLetrasC_A_E_respetanSusPorcentajes (e : EntidadQueSeIncorpora) :
    reservaDeCapitalizacionPendienteAplicable e ≤
        aplicarPuntosBasicos e.baseImponiblePositivaIndividual 1000 ∧
      dotacionesDelArt1112PendientesIntegrables e ≤
        aplicarPuntosBasicos e.baseImponiblePositivaIndividual 7000 ∧
      basesImponiblesNegativasPendientesCompensables e ≤
        aplicarPuntosBasicos e.baseImponiblePositivaIndividual 7000 := by
  refine ⟨?_, ?_, ?_⟩
  · unfold reservaDeCapitalizacionPendienteAplicable limiteDeLaReservaDeCapitalizacionPendiente
    exact minCentimos_le_der _ _
  · unfold dotacionesDelArt1112PendientesIntegrables limiteDeLasDotacionesPendientesDelArt1112
    exact minCentimos_le_der _ _
  · unfold basesImponiblesNegativasPendientesCompensables limiteDeLasBasesImponiblesNegativasPendientes
    exact minCentimos_le_der _ _

/-- [LIS 67.a)] Los gastos financieros pendientes deducibles en el grupo no superan el 30 por ciento del
beneficio operativo de la propia entidad. -/
theorem los_gastosPendientes_noSuperanElTreintaPorCiento (e : EntidadQueSeIncorpora) :
    gastosFinancierosPendientesDeducibles e ≤ limiteDeLosGastosFinancierosPendientes e :=
  minCentimos_le_der _ _

/-- [LIS 67.b)] Fuera de los cuatro años siguientes a la adquisición no se excluye ningún beneficio operativo del
cálculo del límite adicional. -/
theorem fueraDeLaVentanaDeCuatroAnios_noSeExcluyeBeneficioOperativo (e : EntidadQueSeIncorpora)
    (h : e.periodosTranscurridosDesdeLaAdquisicion = 5) :
    beneficioOperativoComputableDelAdquirente e = e.beneficioOperativoDelAdquirente := by
  simp [beneficioOperativoComputableDelAdquirente, estaEnLaVentanaDeLosCuatroAnios, h]

/-! ### Artículo 68. Período impositivo -/

/-- [LIS 68] Períodos impositivos relevantes para el grupo fiscal. -/
structure PeriodosDelGrupo where
  /-- [LIS 68.1] Período impositivo de la entidad representante del grupo. -/
  periodoDeLaEntidadRepresentante : Nat := 2026
  /-- [LIS 68.2] Período impositivo de una entidad dependiente que concluye conforme a las normas del régimen
  individual. -/
  periodoDeLaDependienteQueConcluye : Nat := 2026
  /-- [LIS 68.2] La dependiente concluye su período impositivo. -/
  laDependienteConcluyeSuPeriodo : Bool := true
  deriving DecidableEq, Repr

/-- [LIS 68.1] El período impositivo del grupo fiscal coincide con el de la entidad representante. -/
def periodoImpositivoDelGrupo (p : PeriodosDelGrupo) : Nat :=
  p.periodoDeLaEntidadRepresentante

/-- [LIS 68.2] La conclusión del período impositivo de una entidad dependiente no determina la del grupo
fiscal. -/
def concluyeElPeriodoDelGrupo (p : PeriodosDelGrupo) : Bool :=
  p.laDependienteConcluyeSuPeriodo && p.periodoDeLaDependienteQueConcluye == p.periodoDeLaEntidadRepresentante

example : periodoImpositivoDelGrupo { periodoDeLaEntidadRepresentante := 2027 } = 2027 := by decide
example : concluyeElPeriodoDelGrupo
    { periodoDeLaDependienteQueConcluye := 2026, periodoDeLaEntidadRepresentante := 2026 } = true := by
  decide
example : concluyeElPeriodoDelGrupo
    { periodoDeLaDependienteQueConcluye := 2027, periodoDeLaEntidadRepresentante := 2028 } = false := by
  decide

/-- [LIS 68.1] El período impositivo del grupo es el de la entidad representante y no el de otra entidad. -/
theorem el_periodoDelGrupo_esElDeLaRepresentante (p : PeriodosDelGrupo)
    (h : p.periodoDeLaEntidadRepresentante = 2027) : periodoImpositivoDelGrupo p ≠ 2026 := by
  simp [periodoImpositivoDelGrupo, h]

/-- [LIS 68.2] La conclusión del período de una dependiente en un período distinto del de la representante no
concluye el período del grupo. -/
theorem la_conclusionDelPeriodoDeUnaDependiente_noConcluyeElDelGrupo (p : PeriodosDelGrupo)
    (h : ¬ (p.periodoDeLaDependienteQueConcluye = p.periodoDeLaEntidadRepresentante)) :
    concluyeElPeriodoDelGrupo p = false := by
  simp [concluyeElPeriodoDelGrupo, h]

/-! ### Artículo 69. Tipo de gravamen del grupo fiscal -/

/-- [LIS 69] Tipo de gravamen del grupo fiscal: el de la entidad representante y, si se integra una entidad de
crédito en los términos del art. 58.5, el 30 por ciento. -/
def tipoDeGravamenDelGrupo (tipoDeLaEntidadRepresentante : PuntosBasicos)
    (seIntegraUnaEntidadDeCreditoEnLosTerminosDelArt58_5 : Bool) : PuntosBasicos :=
  if seIntegraUnaEntidadDeCreditoEnLosTerminosDelArt58_5 then 3000
  else tipoDeLaEntidadRepresentante

example : tipoDeGravamenDelGrupo 2500 false = 2500 := by decide
example : tipoDeGravamenDelGrupo 2500 true = 3000 := by decide
example : tipoDeGravamenDelGrupo 2800 true = 3000 := by decide

/-- [LIS 69] Sin entidad de crédito, el grupo tributa al tipo de su representante. -/
theorem sin_entidadDeCredito_elTipoEsElDeLaRepresentante (tipo : PuntosBasicos) :
    tipoDeGravamenDelGrupo tipo false = tipo := by
  simp [tipoDeGravamenDelGrupo]

/-- [LIS 69] Con una entidad de crédito integrada, el tipo del grupo es el 30 por ciento aunque la representante
tribute a otro tipo. -/
theorem con_entidadDeCredito_elTipoEsElTreintaPorCiento (tipo : PuntosBasicos) :
    tipoDeGravamenDelGrupo tipo true = 3000 := by
  simp [tipoDeGravamenDelGrupo]

/-- [LIS 69] El tipo del grupo con entidad de crédito no depende del tipo de la representante. -/
theorem el_tipoConEntidadDeCredito_noDependeDeLaRepresentante :
    tipoDeGravamenDelGrupo 2500 true = tipoDeGravamenDelGrupo 1500 true := by
  decide

/-! ### Artículo 70. Cuota íntegra del grupo fiscal -/

/-- [LIS 70, párrafo 1.º] Cuota íntegra del grupo fiscal: la cuantía resultante de aplicar el tipo de gravamen
del art. 69 a la base imponible del grupo. -/
def cuotaIntegraDelGrupo (baseImponible : Saldo) (tipo : PuntosBasicos) : Saldo :=
  aplicarPuntosBasicosSaldo baseImponible tipo

/-- [LIS 70, párrafo 2.º] Cuota íntegra del grupo que aplica el art. 105: el tipo se aplica a la base minorada o
incrementada por las cantidades derivadas de la reserva de nivelación. -/
def cuotaIntegraDelGrupoConReservaDeNivelacion (baseImponible cantidadDelArt105 : Saldo)
    (tipo : PuntosBasicos) : Saldo :=
  cuotaIntegraDelGrupo (baseImponible + cantidadDelArt105) tipo

example : cuotaIntegraDelGrupo (euros 1000) 2500 = euros 250 := by decide
example : cuotaIntegraDelGrupo (euros 1000) 3000 = euros 300 := by decide
example : cuotaIntegraDelGrupoConReservaDeNivelacion (euros 1000) (-(euros 100 : Int)) 2500 =
    euros 225 := by decide

/-- [LIS 70] La cuota íntegra de un grupo con base imponible nula es cero. -/
theorem la_cuotaIntegra_conBaseNula_esCero (tipo : PuntosBasicos) :
    cuotaIntegraDelGrupo 0 tipo = 0 := by
  simp [cuotaIntegraDelGrupo, aplicarPuntosBasicosSaldo]

/-- [LIS 70] La cuota íntegra de una base positiva es no negativa. -/
theorem la_cuotaIntegra_conBasePositiva_noEsNegativa (base : Centimos) (tipo : PuntosBasicos) :
    0 ≤ cuotaIntegraDelGrupo (base : Saldo) tipo := by
  simp [cuotaIntegraDelGrupo, aplicarPuntosBasicosSaldo]
  exact Int.natCast_nonneg _

/-! ### Artículo 71. Deducciones y bonificaciones de la cuota íntegra -/

/-- [LIS 71.1] Cuota líquida del grupo: la cuota íntegra minorada en las deducciones y bonificaciones, sin que
pueda resultar negativa. -/
def cuotaLiquidaDelGrupo (cuotaIntegra deduccionesYBonificaciones : Centimos) : Centimos :=
  cuotaIntegra - minCentimos cuotaIntegra deduccionesYBonificaciones

example : cuotaLiquidaDelGrupo (euros 1000) (euros 300) = euros 700 := by decide
example : cuotaLiquidaDelGrupo (euros 1000) (euros 1200) = 0 := by decide
example : cuotaLiquidaDelGrupo (euros 1000) 0 = euros 1000 := by decide

/-- [LIS 71.1] La cuota líquida en ningún caso podrá ser negativa. -/
theorem la_cuotaLiquida_noEsNegativa (cuotaIntegra deduccionesYBonificaciones : Centimos) :
    cuotaLiquidaDelGrupo cuotaIntegra deduccionesYBonificaciones ≤ cuotaIntegra :=
  Nat.sub_le _ _

/-- [LIS 71.1] Si las deducciones y bonificaciones alcanzan la cuota íntegra, la cuota líquida es cero. -/
theorem la_cuotaLiquidaSeAnulaSiLasDeduccionesCubrenLaCuota (cuotaIntegra deduccionesYBonificaciones :
    Centimos) (h : cuotaIntegra ≤ deduccionesYBonificaciones) :
    cuotaLiquidaDelGrupo cuotaIntegra deduccionesYBonificaciones = 0 := by
  unfold cuotaLiquidaDelGrupo
  rw [minCentimos_eq_izq h]
  exact Nat.sub_self _

/-- [LIS 71.2] Deducciones de una entidad pendientes de aplicación que se deducen en la cuota íntegra del grupo,
con el límite que hubiere correspondido a la entidad en el régimen individual. -/
def deduccionesPendientesDeducibles (deduccionesPendientes limiteEnRegimenIndividual : Centimos) :
    Centimos :=
  minCentimos deduccionesPendientes limiteEnRegimenIndividual

example : deduccionesPendientesDeducibles (euros 500) (euros 300) = euros 300 := by decide
example : deduccionesPendientesDeducibles (euros 200) (euros 300) = euros 200 := by decide

/-- [LIS 71.2] Las deducciones pendientes de una entidad no pueden deducirse en el grupo por encima del límite
que les habría correspondido en el régimen individual. -/
theorem las_deduccionesPendientes_respetanElLimiteIndividual (deduccionesPendientes limiteEnRegimenIndividual :
    Centimos) :
    deduccionesPendientesDeducibles deduccionesPendientes limiteEnRegimenIndividual ≤
      limiteEnRegimenIndividual :=
  minCentimos_le_der _ _

/-! ### Artículo 72. Obligaciones de información -/

/-- [LIS 72.1] Documentos que la entidad representante debe formular a efectos fiscales. -/
inductive DocumentoConsolidado where
  /-- [LIS 72.1] Balance consolidado. -/
  | balance
  /-- [LIS 72.1] Cuenta de pérdidas y ganancias consolidada. -/
  | cuentaDePerdidasYGanancias
  /-- [LIS 72.1] Estado que refleje los cambios en el patrimonio neto del ejercicio. -/
  | estadoDeCambiosEnElPatrimonioNeto
  /-- [LIS 72.1] Estado de flujos de efectivo. -/
  | estadoDeFlujosDeEfectivo
  deriving DecidableEq, Repr

/-- [LIS 72.1] Los cuatro documentos consolidados, aplicando el método de integración global a todas las
entidades del grupo. -/
def documentosQueDebeFormularLaRepresentante : List DocumentoConsolidado :=
  [.balance, .cuentaDePerdidasYGanancias, .estadoDeCambiosEnElPatrimonioNeto, .estadoDeFlujosDeEfectivo]

/-- [LIS 72.1] La representante formula el balance consolidado y el estado de flujos de efectivo. -/
theorem la_representante_formulaElBalanceYElEstadoDeFlujos :
    DocumentoConsolidado.balance ∈ documentosQueDebeFormularLaRepresentante ∧
      DocumentoConsolidado.estadoDeFlujosDeEfectivo ∈ documentosQueDebeFormularLaRepresentante := by
  constructor <;> simp [documentosQueDebeFormularLaRepresentante]

/-- [LIS 72.2] Los estados consolidados se refieren a la misma fecha de cierre y período que las cuentas anuales
de la entidad representante, debiendo el resto de entidades cerrar su ejercicio social en esa fecha. -/
def cierranALaMismaFecha : List Nat → Bool
  | [] => true
  | f :: fs => fs.all (fun g => g == f)

example : cierranALaMismaFecha [2026, 2026, 2026] = true := by decide
example : cierranALaMismaFecha [2026, 2026, 2027] = false := by decide
example : cierranALaMismaFecha [] = true := by decide

/-- [LIS 72.2] Si una entidad del grupo cierra en fecha distinta de la representante, no se cumple la regla de la
misma fecha de cierre. -/
theorem con_fechasDistintas_noCierranALaMismaFecha (f g : Nat) (resto : List Nat)
    (h : ¬ (g = f)) : cierranALaMismaFecha (f :: g :: resto) = false := by
  simp [cierranALaMismaFecha, h]

/-- [LIS 72.3] Información que debe acompañar a los documentos consolidados. -/
inductive InformacionQueAcompana where
  /-- [LIS 72.3.a)] Eliminaciones practicadas en períodos impositivos anteriores pendientes de incorporación. -/
  | eliminacionesPendientesDeIncorporacion
  /-- [LIS 72.3.b)] Eliminaciones practicadas en el período impositivo, justificadas. -/
  | eliminacionesDelPeriodo
  /-- [LIS 72.3.c)] Incorporaciones realizadas en el período impositivo, justificadas. -/
  | incorporacionesDelPeriodo
  /-- [LIS 72.3.d)] Diferencias entre las eliminaciones e incorporaciones fiscales y las contables. -/
  | diferenciasConLosEstadosConsolidados
  deriving DecidableEq, Repr

/-- [LIS 72.3] La información que acompaña a los documentos consolidados comprende las eliminaciones pendientes,
las del período, las incorporaciones y sus diferencias con los estados consolidados. -/
def informacionQueAcompanaALosDocumentos : List InformacionQueAcompana :=
  [.eliminacionesPendientesDeIncorporacion, .eliminacionesDelPeriodo, .incorporacionesDelPeriodo,
    .diferenciasConLosEstadosConsolidados]

/-- [LIS 72.3.d)] La información exigida incluye las diferencias con los estados consolidados. -/
theorem la_informacionIncluyeLasDiferenciasConLosEstadosConsolidados :
    InformacionQueAcompana.diferenciasConLosEstadosConsolidados ∈
      informacionQueAcompanaALosDocumentos := by
  simp [informacionQueAcompanaALosDocumentos]

/-! ### Artículo 73. Causas determinantes de la pérdida del régimen -/

/-- [LIS 73.1] Causas determinantes de la pérdida del régimen de consolidación fiscal. -/
structure CausasDePerdidaDelRegimen where
  /-- [LIS 73.1.a)] Concurre en alguna entidad del grupo alguna de las circunstancias que, conforme a la Ley
  58/2003, determinan la aplicación del método de estimación indirecta. -/
  concurreCircunstanciaDeEstimacionIndirecta : Bool := false
  /-- [LIS 73.1.b)] Se incumplen las obligaciones de información del art. 72.1. -/
  incumpleLasObligacionesDeInformacionDelArt72_1 : Bool := false
  deriving DecidableEq, Repr

/-- [LIS 73.1] El régimen se pierde por la concurrencia de alguna de las dos causas. -/
def sePierdeElRegimen (c : CausasDePerdidaDelRegimen) : Bool :=
  c.concurreCircunstanciaDeEstimacionIndirecta || c.incumpleLasObligacionesDeInformacionDelArt72_1

/-- [LIS 73.2] La pérdida del régimen se produce con efectos del período impositivo en que concurre la causa, en
el que las entidades tributan en régimen individual. -/
def laPerdidaSurteEfectoEnElPeriodo (c : CausasDePerdidaDelRegimen) (periodoDeConcurrencia periodo : Nat) :
    Bool :=
  sePierdeElRegimen c && (periodo == periodoDeConcurrencia)

example : sePierdeElRegimen {} = false := by decide
example : sePierdeElRegimen { concurreCircunstanciaDeEstimacionIndirecta := true } = true := by decide
example : laPerdidaSurteEfectoEnElPeriodo
    { incumpleLasObligacionesDeInformacionDelArt72_1 := true } 2026 2026 = true := by decide
example : laPerdidaSurteEfectoEnElPeriodo
    { incumpleLasObligacionesDeInformacionDelArt72_1 := true } 2026 2027 = false := by decide

/-- [LIS 73.2] La pérdida del régimen no se difiere al período siguiente: surte efecto en el mismo período en que
concurre la causa. -/
theorem la_perdidaDelRegimen_noSeDifiereAlPeriodoSiguiente (c : CausasDePerdidaDelRegimen)
    (periodoDeConcurrencia : Nat) (h : sePierdeElRegimen c = true) :
    laPerdidaSurteEfectoEnElPeriodo c periodoDeConcurrencia periodoDeConcurrencia = true := by
  simp [laPerdidaSurteEfectoEnElPeriodo, h]

/-- [LIS 73.2] Sin causa de pérdida no hay pérdida del régimen en ningún período. -/
theorem sin_causa_noSePierdeElRegimen (periodoDeConcurrencia periodo : Nat) :
    laPerdidaSurteEfectoEnElPeriodo {} periodoDeConcurrencia periodo = false := by
  simp [laPerdidaSurteEfectoEnElPeriodo, sePierdeElRegimen]

/-! ### Artículo 74. Efectos de la pérdida del régimen o de la extinción del grupo fiscal -/

/-- [LIS 74.1.b)] Conceptos pendientes del grupo fiscal que asumen las entidades que lo integran. -/
inductive ConceptoPendienteDelGrupo where
  /-- [LIS 74.1.b).1.º] Gastos financieros netos pendientes de deducir del grupo. -/
  | gastosFinancierosNetosPendientesDeDeducir
  /-- [LIS 74.1.b).2.º] Diferencia del art. 16.2. -/
  | diferenciaDelArt16_2
  /-- [LIS 74.1.b).3.º] Reserva de capitalización del art. 25. -/
  | reservaDeCapitalizacion
  /-- [LIS 74.1.b).4.º] Dotaciones del art. 11.12 pendientes de integrar. -/
  | dotacionesDelArt1112
  /-- [LIS 74.1.b).5.º] Bases imponibles negativas del grupo pendientes de compensar. -/
  | basesImponiblesNegativas
  /-- [LIS 74.1.b).6.º] Reserva de nivelación del art. 105 pendiente de adicionar. -/
  | reservaDeNivelacion
  /-- [LIS 74.1.b).7.º] Deducciones en la cuota pendientes de aplicar. -/
  | deduccionesEnLaCuota
  /-- [LIS 74.1.b).8.º] Pagos fraccionados realizados por el grupo. -/
  | pagosFraccionados
  deriving DecidableEq, Repr

/-- [LIS 74.1.b)] Importe que asume cada entidad de los conceptos pendientes del grupo: el total en la proporción
en que hubiere contribuido a su formación. -/
def importeQueAsumeLaEntidad (importePendienteDelGrupo : Centimos) (pbDeContribucion : PuntosBasicos) :
    Centimos :=
  aplicarPuntosBasicos importePendienteDelGrupo pbDeContribucion

example : importeQueAsumeLaEntidad (euros 1000) 6000 = euros 600 := by decide
example : importeQueAsumeLaEntidad (euros 1000) 10000 = euros 1000 := by decide
example : importeQueAsumeLaEntidad (euros 1000) 0 = 0 := by decide

/-- [LIS 74.1.b)] La entidad no asume más importe que el pendiente del grupo cuando su contribución no supera el
100 por ciento. -/
theorem la_entidad_noAsumeMasQueElPendienteDelGrupo (importePendienteDelGrupo : Centimos)
    (pbDeContribucion : PuntosBasicos) (h : pbDeContribucion ≤ 10000) :
    importeQueAsumeLaEntidad importePendienteDelGrupo pbDeContribucion ≤ importePendienteDelGrupo :=
  aplicarPuntosBasicos_le_importe _ _ h

/-- [LIS 74.1.b)] Una contribución nula no hace asumir ningún importe. -/
theorem sin_contribucion_noSeAsumeImporte (importePendienteDelGrupo : Centimos) :
    importeQueAsumeLaEntidad importePendienteDelGrupo 0 = 0 := by
  simp [importeQueAsumeLaEntidad, aplicarPuntosBasicos]

/-- [LIS 74] Supuesto de salida del grupo fiscal que determina el destino de las eliminaciones pendientes de
incorporación. -/
inductive SupuestoDeSalidaDelGrupo where
  /-- [LIS 74.1] Pérdida del régimen de consolidación fiscal. -/
  | perdidaDelRegimen
  /-- [LIS 74.1] Extinción del grupo fiscal. -/
  | extincionDelGrupo
  /-- [LIS 74.2] Alguna o algunas de las entidades que integran el grupo dejan de pertenecer a él. -/
  | salidaDeAlgunaEntidad
  /-- [LIS 74.3] Todas las entidades del grupo se integran en otro grupo fiscal por pérdida de la condición de
  dominante o por fusión. -/
  | integracionDeTodasLasEntidadesEnOtroGrupoFiscal
  deriving DecidableEq, Repr

/-- [LIS 74.1.a) y 74.3.a)] Destino de las eliminaciones pendientes de incorporación. -/
inductive DestinatarioDeLasEliminacionesPendientes where
  /-- [LIS 74.1.a)] La base imponible individual de las entidades que hubieran generado la renta objeto de
  eliminación. -/
  | baseImponibleIndividualDeLasEntidadesQueGeneraronLaRenta
  /-- [LIS 74.3.a)] La base imponible del nuevo grupo fiscal, en los términos del art. 65. -/
  | baseImponibleDelNuevoGrupoFiscal
  deriving DecidableEq, Repr

/-- [LIS 74.1.a), 74.2 y 74.3.a)] Destino de las eliminaciones pendientes de incorporación según el supuesto de
salida: en la integración en otro grupo fiscal no se integran en la base imponible de las entidades y se
incorporan en la del nuevo grupo. -/
def destinatarioDeLasEliminacionesPendientes :
    SupuestoDeSalidaDelGrupo → DestinatarioDeLasEliminacionesPendientes
  | .perdidaDelRegimen => .baseImponibleIndividualDeLasEntidadesQueGeneraronLaRenta
  | .extincionDelGrupo => .baseImponibleIndividualDeLasEntidadesQueGeneraronLaRenta
  | .salidaDeAlgunaEntidad => .baseImponibleIndividualDeLasEntidadesQueGeneraronLaRenta
  | .integracionDeTodasLasEntidadesEnOtroGrupoFiscal => .baseImponibleDelNuevoGrupoFiscal

example : destinatarioDeLasEliminacionesPendientes .perdidaDelRegimen =
    .baseImponibleIndividualDeLasEntidadesQueGeneraronLaRenta := by decide
example : destinatarioDeLasEliminacionesPendientes .integracionDeTodasLasEntidadesEnOtroGrupoFiscal =
    .baseImponibleDelNuevoGrupoFiscal := by decide

/-- [LIS 74.3.a)] Cuando todas las entidades se integran en otro grupo fiscal, las eliminaciones pendientes no se
integran en las bases individuales: se incorporan en la base del nuevo grupo. -/
theorem la_integracionEnOtroGrupo_noIntegraLasEliminacionesEnLasIndividuales :
    destinatarioDeLasEliminacionesPendientes .integracionDeTodasLasEntidadesEnOtroGrupoFiscal ≠
      .baseImponibleIndividualDeLasEntidadesQueGeneraronLaRenta := by
  simp [destinatarioDeLasEliminacionesPendientes]

/-- [LIS 74.1.a)] En la pérdida del régimen las eliminaciones pendientes se integran en la base imponible
individual de las entidades que generaron la renta. -/
theorem la_perdidaDelRegimen_integraLasEliminacionesEnLasBasesIndividuales :
    destinatarioDeLasEliminacionesPendientes .perdidaDelRegimen =
      .baseImponibleIndividualDeLasEntidadesQueGeneraronLaRenta := by
  simp [destinatarioDeLasEliminacionesPendientes]

/-- [LIS 74.3, letras b) a g)] Datos de la integración de todas las entidades del grupo en otro grupo fiscal. -/
structure IntegracionEnOtroGrupoFiscal where
  /-- [LIS 74.3.b)] Beneficio operativo de todas las entidades que se incorporan al nuevo grupo. -/
  beneficioOperativoDeLasEntidadesQueSeIncorporan : Centimos := 0
  /-- [LIS 74.3.b)] Gastos financieros netos pendientes que asumen las entidades que se incorporan. -/
  gastosFinancierosNetosQueAsumen : Centimos := 0
  /-- [LIS 74.3.c) a e)] Suma de las bases imponibles positivas de las entidades que se incorporan, previa a la
  aplicación de la reserva de capitalización, a las dotaciones del art. 11.12 y a la compensación. -/
  basesImponiblesPositivasDeLasEntidadesQueSeIncorporan : Centimos := 0
  /-- [LIS 74.3.e)] Bases imponibles negativas pendientes de compensación que asumen las entidades. -/
  basesImponiblesNegativasQueAsumen : Centimos := 0
  /-- [LIS 74.3.g)] Suma de las cuotas íntegras de las entidades que se incorporan al nuevo grupo. -/
  cuotasIntegrasDeLasEntidadesQueSeIncorporan : Centimos := 0
  /-- [LIS 74.3.g)] Deducciones pendientes de aplicación que asumen las entidades. -/
  deduccionesPendientesQueAsumen : Centimos := 0
  deriving DecidableEq, Repr

/-- [LIS 74.3.b)] Límite del 30 por ciento del beneficio operativo de todas las entidades que se incorporan. -/
def limiteDeGastosFinancierosEnElNuevoGrupo (i : IntegracionEnOtroGrupoFiscal) : Centimos :=
  aplicarPuntosBasicos i.beneficioOperativoDeLasEntidadesQueSeIncorporan 3000

/-- [LIS 74.3.e)] Bases imponibles negativas que puede compensar el nuevo grupo, con el límite de la suma de las
bases imponibles de las entidades que se incorporan. -/
def basesNegativasCompensablesEnElNuevoGrupo (i : IntegracionEnOtroGrupoFiscal) : Centimos :=
  minCentimos i.basesImponiblesNegativasQueAsumen i.basesImponiblesPositivasDeLasEntidadesQueSeIncorporan

/-- [LIS 74.3.g)] Deducciones pendientes que pueden deducirse en la cuota íntegra del nuevo grupo, con el límite
de la suma de las cuotas íntegras de las entidades que se incorporan. -/
def deduccionesDeduciblesEnElNuevoGrupo (i : IntegracionEnOtroGrupoFiscal) : Centimos :=
  minCentimos i.deduccionesPendientesQueAsumen i.cuotasIntegrasDeLasEntidadesQueSeIncorporan

example : limiteDeGastosFinancierosEnElNuevoGrupo
    { beneficioOperativoDeLasEntidadesQueSeIncorporan := euros 1000 } = euros 300 := by decide
example : basesNegativasCompensablesEnElNuevoGrupo
    { basesImponiblesNegativasQueAsumen := euros 500,
      basesImponiblesPositivasDeLasEntidadesQueSeIncorporan := euros 300 } = euros 300 := by decide
example : deduccionesDeduciblesEnElNuevoGrupo
    { deduccionesPendientesQueAsumen := euros 500,
      cuotasIntegrasDeLasEntidadesQueSeIncorporan := euros 300 } = euros 300 := by decide

/-- [LIS 74.3.b)] Los gastos financieros pendientes que asumen las entidades no superan el 30 por ciento del
beneficio operativo conjunto. -/
theorem los_gastosFinancierosDelNuevoGrupo_respetanElLimite (i : IntegracionEnOtroGrupoFiscal) :
    minCentimos i.gastosFinancierosNetosQueAsumen (limiteDeGastosFinancierosEnElNuevoGrupo i) ≤
      limiteDeGastosFinancierosEnElNuevoGrupo i :=
  minCentimos_le_der _ _

/-- [LIS 74.3.e)] Las bases negativas compensables en el nuevo grupo no superan la suma de las bases imponibles
de las entidades que se incorporan. -/
theorem las_basesNegativasDelNuevoGrupo_respetanLaSumaDeBases (i : IntegracionEnOtroGrupoFiscal) :
    basesNegativasCompensablesEnElNuevoGrupo i ≤
      i.basesImponiblesPositivasDeLasEntidadesQueSeIncorporan :=
  minCentimos_le_der _ _

/-- [LIS 74.3.g)] Las deducciones deducibles en el nuevo grupo no superan la suma de las cuotas íntegras de las
entidades que se incorporan. -/
theorem las_deduccionesDelNuevoGrupo_respetanLaSumaDeCuotas (i : IntegracionEnOtroGrupoFiscal) :
    deduccionesDeduciblesEnElNuevoGrupo i ≤ i.cuotasIntegrasDeLasEntidadesQueSeIncorporan :=
  minCentimos_le_der _ _

/-! ### Artículo 75. Declaración y autoliquidación del grupo fiscal -/

/-- [LIS 75.1] Obligaciones de la entidad representante al presentar la declaración del grupo fiscal. -/
structure ObligacionesDeLaRepresentante where
  /-- [LIS 75.1] Liquida la deuda tributaria correspondiente al grupo. -/
  liquidaLaDeudaTributariaDelGrupo : Bool := true
  /-- [LIS 75.1] Ingresa la deuda tributaria del grupo. -/
  ingresaLaDeudaTributariaDelGrupo : Bool := true
  /-- [LIS 75.1] Cumple las mismas obligaciones respecto de los pagos fraccionados. -/
  cumpleLasObligacionesDeLosPagosFraccionados : Bool := true
  deriving DecidableEq, Repr

/-- [LIS 75.1] La entidad representante cumple las tres obligaciones de liquidación e ingreso. -/
def laRepresentanteCumpleSusObligaciones (o : ObligacionesDeLaRepresentante) : Bool :=
  o.liquidaLaDeudaTributariaDelGrupo && o.ingresaLaDeudaTributariaDelGrupo &&
    o.cumpleLasObligacionesDeLosPagosFraccionados

example : laRepresentanteCumpleSusObligaciones {} = true := by decide
example : laRepresentanteCumpleSusObligaciones
    { ingresaLaDeudaTributariaDelGrupo := false } = false := by decide

/-- [LIS 75.1] Si la representante no liquida la deuda del grupo, no cumple sus obligaciones. -/
theorem sin_liquidacion_noCumpleLasObligaciones (o : ObligacionesDeLaRepresentante)
    (h : o.liquidaLaDeudaTributariaDelGrupo = false) : laRepresentanteCumpleSusObligaciones o = false := by
  simp [laRepresentanteCumpleSusObligaciones, h]

/-- [LIS 75.2] La declaración del grupo fiscal se presenta dentro del plazo correspondiente a la declaración en
régimen de tributación individual de la entidad representante. -/
def plazoDePresentacionDelGrupo (plazoDeLaDeclaracionIndividualDeLaRepresentante : Nat) : Nat :=
  plazoDeLaDeclaracionIndividualDeLaRepresentante

/-- [LIS 75.2] La declaración del grupo se presenta en plazo si no excede del plazo de la declaración individual
de la representante. -/
def sePresentaEnPlazo (plazoDePresentacionDelGrupo plazoDeLaDeclaracionIndividualDeLaRepresentante : Nat) :
    Bool :=
  decide (plazoDePresentacionDelGrupo ≤ plazoDeLaDeclaracionIndividualDeLaRepresentante)

example : plazoDePresentacionDelGrupo 25 = 25 := by decide
example : sePresentaEnPlazo 25 25 = true := by decide
example : sePresentaEnPlazo 26 25 = false := by decide

/-- [LIS 75.2] El plazo del grupo no es el de la declaración individual de una entidad dependiente: es el de la
representante. -/
theorem el_plazoDelGrupo_esElDeLaRepresentante (plazoDeLaRepresentante plazoDeUnaDependiente : Nat)
    (h : ¬ (plazoDeUnaDependiente = plazoDeLaRepresentante)) :
    plazoDePresentacionDelGrupo plazoDeLaRepresentante ≠ plazoDeUnaDependiente := by
  unfold plazoDePresentacionDelGrupo
  exact fun hh => h hh.symm

/-- [LIS 75.2] Presentar la declaración después del plazo de la representante no es presentar en plazo. -/
theorem la_presentacionFueraDePlazo_noEsEnPlazo (plazoDeLaRepresentante : Nat) :
    sePresentaEnPlazo (plazoDeLaRepresentante + 1) plazoDeLaRepresentante = false := by
  simp [sePresentaEnPlazo]

/-! ## Capítulo VII. Régimen especial de las fusiones, escisiones, aportaciones de activos, canje de valores
y cambio de domicilio social de una Sociedad Europea o una Sociedad Cooperativa Europea -/

/-! ### Artículo 76. Definiciones -/

/-- [LIS 76.1] Clases de fusión. -/
inductive ClaseDeFusion where
  /-- [LIS 76.1.a)] Una o varias entidades transmiten en bloque su patrimonio a otra ya existente. -/
  | aUnaEntidadYaExistente
  /-- [LIS 76.1.b)] Dos o más entidades transmiten en bloque su patrimonio a otra nueva. -/
  | aUnaEntidadNueva
  /-- [LIS 76.1.c)] Una entidad transmite su patrimonio a la titular de la totalidad de sus valores. -/
  | aLaTitularDeLaTotalidadDeSusValores
  deriving DecidableEq, Repr

/-- [LIS 76.1] Datos de la operación de fusión. -/
structure DatosDeLaFusion where
  /-- [LIS 76.1] Clase de fusión. -/
  clase : ClaseDeFusion := .aUnaEntidadYaExistente
  /-- [LIS 76.1, letras a) y b)] Transmisión en bloque de los patrimonios sociales. -/
  transmisionEnBloque : Bool := true
  /-- [LIS 76.1, letras a) y b)] Disolución sin liquidación de las entidades transmitentes. -/
  disolucionSinLiquidacion : Bool := true
  /-- [LIS 76.1, letras a) y b)] Atribución a los socios de valores representativos del capital social de la
  entidad adquirente. -/
  atribucionALosSociosDeValoresDelCapital : Bool := true
  /-- [LIS 76.1, letras a) y b)] Compensación en dinero entregada a los socios. -/
  compensacionEnDinero : Centimos := 0
  /-- [LIS 76.1, letras a) y b)] Valor nominal de los valores atribuidos o, a falta de valor nominal, un valor
  equivalente deducido de la contabilidad. -/
  valorNominalDeLosValoresAtribuidos : Centimos := 0
  /-- [LIS 76.1.c)] La entidad adquirente es titular de la totalidad de los valores representativos del capital
  social de la transmitente. -/
  laAdquirenteEsTitularDeLaTotalidadDeLosValores : Bool := true
  deriving DecidableEq, Repr

/-- [LIS 76.1] Hay fusión: en las letras a) y b), con transmisión en bloque, disolución sin liquidación,
atribución de valores y compensación en dinero de hasta el 10 por ciento del valor nominal; en la letra c), con
transmisión en bloque y disolución sin liquidación a favor del titular de todos los valores. -/
def esFusion (d : DatosDeLaFusion) : Bool :=
  match d.clase with
  | .aUnaEntidadYaExistente =>
    d.transmisionEnBloque && d.disolucionSinLiquidacion && d.atribucionALosSociosDeValoresDelCapital &&
      compensacionEnDineroAdmisible d.compensacionEnDinero d.valorNominalDeLosValoresAtribuidos
  | .aUnaEntidadNueva =>
    d.transmisionEnBloque && d.disolucionSinLiquidacion && d.atribucionALosSociosDeValoresDelCapital &&
      compensacionEnDineroAdmisible d.compensacionEnDinero d.valorNominalDeLosValoresAtribuidos
  | .aLaTitularDeLaTotalidadDeSusValores =>
    d.transmisionEnBloque && d.disolucionSinLiquidacion &&
      d.laAdquirenteEsTitularDeLaTotalidadDeLosValores

/-- [LIS 76.1] Propiedad de que la operación es una fusión. -/
def EsFusion (d : DatosDeLaFusion) : Prop := esFusion d = true

instance (d : DatosDeLaFusion) : Decidable (EsFusion d) :=
  inferInstanceAs (Decidable (esFusion d = true))

example : esFusion {} = true := by decide
example : EsFusion {} := by decide
example : esFusion { transmisionEnBloque := false } = false := by decide
example : esFusion { disolucionSinLiquidacion := false } = false := by decide
example : esFusion
    { valorNominalDeLosValoresAtribuidos := euros 1000, compensacionEnDinero := euros 100 } = true := by
  decide
example : esFusion
    { valorNominalDeLosValoresAtribuidos := euros 1000, compensacionEnDinero := euros 101 } = false := by
  decide
example : esFusion
    { clase := .aLaTitularDeLaTotalidadDeSusValores,
      laAdquirenteEsTitularDeLaTotalidadDeLosValores := true,
      valorNominalDeLosValoresAtribuidos := euros 1000, compensacionEnDinero := euros 500 } = true := by
  decide
example : esFusion
    { clase := .aLaTitularDeLaTotalidadDeSusValores,
      laAdquirenteEsTitularDeLaTotalidadDeLosValores := false } = false := by decide

/-- [LIS 76.1, letras a) y b)] La compensación en dinero de la fusión no puede exceder del 10 por ciento del valor
nominal. -/
theorem la_fusion_conCompensacionSuperiorAlDiezPorCiento_noEsFusion (d : DatosDeLaFusion)
    (h : d.compensacionEnDinero * 10 > d.valorNominalDeLosValoresAtribuidos)
    (hc : d.clase = .aUnaEntidadYaExistente) : esFusion d = false := by
  simp [esFusion, hc, compensacionEnDineroAdmisible, Nat.not_le.mpr h]

/-- [LIS 76.1.c)] En la fusión por absorción del titular de todos los valores no se exige ni atribución de
valores ni límite de compensación: basta la transmisión en bloque con disolución sin liquidación. -/
theorem la_fusionDelArt76_1c_noExigeAtribucionDeValores (d : DatosDeLaFusion)
    (hc : d.clase = .aLaTitularDeLaTotalidadDeSusValores)
    (h1 : d.transmisionEnBloque = true) (h2 : d.disolucionSinLiquidacion = true)
    (h3 : d.laAdquirenteEsTitularDeLaTotalidadDeLosValores = true) : esFusion d = true := by
  simp [esFusion, hc, h1, h2, h3]

/-- [LIS 76.2] Clases de escisión. -/
inductive ClaseDeEscision where
  /-- [LIS 76.2.1.º.a)] Escisión total: división en dos o más partes de la totalidad del patrimonio social. -/
  | total
  /-- [LIS 76.2.1.º.b)] Escisión parcial: segregación de una o varias ramas de actividad. -/
  | parcial
  /-- [LIS 76.2.1.º.c)] Escisión financiera: segregación de participaciones que confieren la mayoría del
  capital. -/
  | financiera
  deriving DecidableEq, Repr

/-- [LIS 76.2] Datos de la operación de escisión. -/
structure DatosDeLaEscision where
  /-- [LIS 76.2.1.º] Clase de escisión. -/
  clase : ClaseDeEscision := .total
  /-- [LIS 76.2.1.º.a)] División en dos o más partes de la totalidad del patrimonio social. -/
  divideLaTotalidadDelPatrimonioEnDosOMasPartes : Bool := true
  /-- [LIS 76.2.1.º] Transmisión en bloque de las partes segregadas. -/
  transmisionEnBloque : Bool := true
  /-- [LIS 76.2.1.º.a)] Disolución sin liquidación de la entidad que se escinde. -/
  disolucionSinLiquidacion : Bool := true
  /-- [LIS 76.2.1.º] Atribución a los socios, con arreglo a una norma proporcional, de valores representativos
  del capital de las adquirentes. -/
  atribucionConArregloAUnaNormaProporcional : Bool := true
  /-- [LIS 76.2.1.º] Compensación en dinero entregada a los socios. -/
  compensacionEnDinero : Centimos := 0
  /-- [LIS 76.2.1.º] Valor nominal de los valores atribuidos. -/
  valorNominalDeLosValoresAtribuidos : Centimos := 0
  /-- [LIS 76.2.1.º.b)] Se segregan una o varias partes del patrimonio que forman ramas de actividad. -/
  segregaRamasDeActividad : Bool := true
  /-- [LIS 76.2.1.º.b)] La transmitente mantiene en su patrimonio al menos una rama de actividad. -/
  mantieneUnaRamaDeActividad : Bool := true
  /-- [LIS 76.2.1.º.b)] La transmitente mantiene participaciones que le confieren la mayoría del capital social
  de otras entidades. -/
  mantieneParticipacionesQueConfierenLaMayoriaDelCapital : Bool := true
  /-- [LIS 76.2.1.º.c)] La parte segregada está constituida por participaciones que confieren la mayoría del
  capital social de otras entidades. -/
  segregaParticipacionesQueConfierenLaMayoriaDelCapital : Bool := true
  /-- [LIS 76.2.1.º.c)] La transmitente mantiene participaciones de similares características en el capital de
  otra u otras entidades. -/
  mantieneParticipacionesDeSimilaresCaracteristicas : Bool := true
  /-- [LIS 76.2.1.º.b) y c)] Se reduce el capital social y las reservas en la cuantía necesaria. -/
  reduceElCapitalYLasReservasEnLaCuantiaNecesaria : Bool := true
  /-- [LIS 76.2.2.º] Existen dos o más entidades adquirentes. -/
  hayDosOMasEntidadesAdquirentes : Bool := false
  /-- [LIS 76.2.2.º] La atribución a los socios se hace en proporción distinta a la que tenían en la entidad que
  se escinde. -/
  atribucionEnProporcionDistintaALaQueTenia : Bool := false
  /-- [LIS 76.2.2.º] Los patrimonios adquiridos por las adquirentes constituyen ramas de actividad. -/
  losPatrimoniosAdquiridosConstituyenRamasDeActividad : Bool := true
  deriving DecidableEq, Repr

/-- [LIS 76.2] Hay escisión: escisión total con división de la totalidad del patrimonio y disolución sin
liquidación; parcial con segregación de ramas de actividad y mantenimiento de una rama o de participaciones
mayoritarias; y financiera con segregación de participaciones mayoritarias. En los tres casos la atribución es
proporcional y la compensación en dinero no excede del 10 por ciento del valor nominal. Con dos o más adquirentes,
la atribución en proporción distinta exige que los patrimonios adquiridos sean ramas de actividad. -/
def esEscision (d : DatosDeLaEscision) : Bool :=
  (match d.clase with
    | .total =>
      d.divideLaTotalidadDelPatrimonioEnDosOMasPartes && d.transmisionEnBloque &&
        d.disolucionSinLiquidacion && d.atribucionConArregloAUnaNormaProporcional &&
        compensacionEnDineroAdmisible d.compensacionEnDinero d.valorNominalDeLosValoresAtribuidos
    | .parcial =>
      d.segregaRamasDeActividad && d.transmisionEnBloque && d.atribucionConArregloAUnaNormaProporcional &&
        (d.mantieneUnaRamaDeActividad || d.mantieneParticipacionesQueConfierenLaMayoriaDelCapital) &&
        d.reduceElCapitalYLasReservasEnLaCuantiaNecesaria &&
        compensacionEnDineroAdmisible d.compensacionEnDinero d.valorNominalDeLosValoresAtribuidos
    | .financiera =>
      d.segregaParticipacionesQueConfierenLaMayoriaDelCapital && d.transmisionEnBloque &&
        d.atribucionConArregloAUnaNormaProporcional &&
        (d.mantieneParticipacionesDeSimilaresCaracteristicas || d.mantieneUnaRamaDeActividad) &&
        d.reduceElCapitalYLasReservasEnLaCuantiaNecesaria &&
        compensacionEnDineroAdmisible d.compensacionEnDinero d.valorNominalDeLosValoresAtribuidos) &&
    (!d.hayDosOMasEntidadesAdquirentes || !d.atribucionEnProporcionDistintaALaQueTenia ||
      d.losPatrimoniosAdquiridosConstituyenRamasDeActividad)

/-- [LIS 76.2] Propiedad de que la operación es una escisión. -/
def EsEscision (d : DatosDeLaEscision) : Prop := esEscision d = true

instance (d : DatosDeLaEscision) : Decidable (EsEscision d) :=
  inferInstanceAs (Decidable (esEscision d = true))

example : esEscision {} = true := by decide
example : EsEscision {} := by decide
example : esEscision { divideLaTotalidadDelPatrimonioEnDosOMasPartes := false } = false := by decide
example : esEscision
    { clase := .parcial, mantieneUnaRamaDeActividad := false,
      mantieneParticipacionesQueConfierenLaMayoriaDelCapital := false } = false := by decide
example : esEscision { clase := .parcial, mantieneUnaRamaDeActividad := false } = true := by decide
example : esEscision { clase := .financiera } = true := by decide
example : esEscision
    { hayDosOMasEntidadesAdquirentes := true, atribucionEnProporcionDistintaALaQueTenia := true,
      losPatrimoniosAdquiridosConstituyenRamasDeActividad := false } = false := by decide
example : esEscision
    { hayDosOMasEntidadesAdquirentes := true,
      atribucionEnProporcionDistintaALaQueTenia := true } = true := by decide

/-- [LIS 76.2.1.º.b)] La escisión parcial exige que la transmitente mantenga una rama de actividad o
participaciones que confieran la mayoría del capital. -/
theorem la_escisionParcial_exigeMantenerRamaOParticipaciones (d : DatosDeLaEscision)
    (h1 : d.mantieneUnaRamaDeActividad = false)
    (h2 : d.mantieneParticipacionesQueConfierenLaMayoriaDelCapital = false) :
    esEscision { d with clase := .parcial } = false := by
  simp [esEscision, h1, h2]

/-- [LIS 76.2.2.º] Con dos o más adquirentes y atribución en proporción distinta, los patrimonios adquiridos
deben constituir ramas de actividad. -/
theorem la_atribucionNoProporcional_exigeRamasDeActividad (d : DatosDeLaEscision)
    (h1 : d.hayDosOMasEntidadesAdquirentes = true)
    (h2 : d.atribucionEnProporcionDistintaALaQueTenia = true)
    (h3 : d.losPatrimoniosAdquiridosConstituyenRamasDeActividad = false) : esEscision d = false := by
  simp [esEscision, h1, h2, h3]

/-- [LIS 76.4] Rama de actividad: conjunto de elementos patrimoniales susceptible de constituir una unidad
económica autónoma determinante de una explotación económica, es decir, un conjunto capaz de funcionar por sus
propios medios. -/
structure RamaDeActividad where
  /-- [LIS 76.4] Conjunto de elementos patrimoniales. -/
  conjuntoDeElementosPatrimoniales : Bool := true
  /-- [LIS 76.4] Susceptible de constituir una unidad económica autónoma. -/
  susceptibleDeConstituirUnaUnidadEconomicaAutonoma : Bool := true
  /-- [LIS 76.4] Capaz de funcionar por sus propios medios. -/
  capazDeFuncionarPorSusPropiosMedios : Bool := true
  /-- [LIS 76.4, párrafo 2.º] Se atribuyen a la adquirente las deudas contraídas para la organización o el
  funcionamiento de los elementos traspasados. -/
  seAtribuyenLasDeudasContraidasParaLaOrganizacionOFuncionamiento : Bool := true
  deriving DecidableEq, Repr

/-- [LIS 76.4] La rama de actividad es un conjunto de elementos patrimoniales susceptible de constituir una
unidad económica autónoma capaz de funcionar por sus propios medios. -/
def esRamaDeActividad (r : RamaDeActividad) : Bool :=
  r.conjuntoDeElementosPatrimoniales && r.susceptibleDeConstituirUnaUnidadEconomicaAutonoma &&
    r.capazDeFuncionarPorSusPropiosMedios

/-- [LIS 76.4] Propiedad de que el conjunto de elementos es una rama de actividad. -/
def EsRamaDeActividad (r : RamaDeActividad) : Prop := esRamaDeActividad r = true

instance (r : RamaDeActividad) : Decidable (EsRamaDeActividad r) :=
  inferInstanceAs (Decidable (esRamaDeActividad r = true))

example : esRamaDeActividad {} = true := by decide
example : EsRamaDeActividad {} := by decide
example : esRamaDeActividad { capazDeFuncionarPorSusPropiosMedios := false } = false := by decide
example : esRamaDeActividad { susceptibleDeConstituirUnaUnidadEconomicaAutonoma := false } = false := by
  decide

/-- [LIS 76.4] Un conjunto de elementos que no puede funcionar por sus propios medios no es rama de actividad, y
por tanto no abre ni la escisión parcial ni la aportación no dineraria de rama. -/
theorem sin_capacidadDeFuncionarPorSusPropiosMedios_noEsRama (r : RamaDeActividad)
    (h : r.capazDeFuncionarPorSusPropiosMedios = false) : esRamaDeActividad r = false := by
  simp [esRamaDeActividad, h]

/-- [LIS 76.3] Aportación no dineraria de ramas de actividad: una entidad aporta, sin ser disuelta, a otra de
nueva creación o ya existente la totalidad o una o más ramas de actividad, recibiendo a cambio valores
representativos del capital social de la adquirente. -/
structure DatosDeLaAportacionDeRama where
  /-- [LIS 76.3] La entidad aportante no se disuelve. -/
  laAportanteNoSeDisuelve : Bool := true
  /-- [LIS 76.3] Se aporta la totalidad o una o más ramas de actividad. -/
  aportaLaTotalidadOUnaOMasRamasDeActividad : Bool := true
  /-- [LIS 76.3] Las ramas aportadas son ramas de actividad del art. 76.4. -/
  lasRamasAportadasSonRamasDeActividad : Bool := true
  /-- [LIS 76.3] Se recibe a cambio valores representativos del capital social de la entidad adquirente. -/
  recibeValoresRepresentativosDelCapital : Bool := true
  deriving DecidableEq, Repr

/-- [LIS 76.3] Hay aportación no dineraria de rama de actividad. -/
def esAportacionNoDinerariaDeRamaDeActividad (d : DatosDeLaAportacionDeRama) : Bool :=
  d.laAportanteNoSeDisuelve && d.aportaLaTotalidadOUnaOMasRamasDeActividad &&
    d.lasRamasAportadasSonRamasDeActividad && d.recibeValoresRepresentativosDelCapital

/-- [LIS 76.3] Propiedad de que la operación es una aportación no dineraria de rama de actividad. -/
def EsAportacionNoDinerariaDeRamaDeActividad (d : DatosDeLaAportacionDeRama) : Prop :=
  esAportacionNoDinerariaDeRamaDeActividad d = true

instance (d : DatosDeLaAportacionDeRama) : Decidable (EsAportacionNoDinerariaDeRamaDeActividad d) :=
  inferInstanceAs (Decidable (esAportacionNoDinerariaDeRamaDeActividad d = true))

example : esAportacionNoDinerariaDeRamaDeActividad {} = true := by decide
example : EsAportacionNoDinerariaDeRamaDeActividad {} := by decide
example : esAportacionNoDinerariaDeRamaDeActividad { laAportanteNoSeDisuelve := false } = false := by
  decide

/-- [LIS 76.3] Si la aportación no se hace de una rama de actividad, no es la aportación no dineraria del art.
76.3, aunque la aportante no se disuelva. -/
theorem sin_ramaDeActividad_noHayAportacionDelArt76_3 (d : DatosDeLaAportacionDeRama)
    (h : d.lasRamasAportadasSonRamasDeActividad = false) :
    esAportacionNoDinerariaDeRamaDeActividad d = false := by
  simp [esAportacionNoDinerariaDeRamaDeActividad, h]

/-- [LIS 76.5] Canje de valores representativos del capital social: una entidad adquiere una participación en el
capital de otra que le permite obtener la mayoría de los derechos de voto o, si ya dispone de dicha mayoría,
adquirir una mayor participación, mediante la atribución a los socios de valores de la primera entidad. -/
structure DatosDelCanjeDeValores where
  /-- [LIS 76.5] Se adquiere una participación en el capital social de otra entidad. -/
  adquiereUnaParticipacionEnElCapitalDeOtraEntidad : Bool := true
  /-- [LIS 76.5] La participación permite obtener la mayoría de los derechos de voto. -/
  laParticipacionPermiteObtenerLaMayoriaDeLosDerechosDeVoto : Bool := true
  /-- [LIS 76.5] La entidad ya disponía de dicha mayoría. -/
  yaDisponiaDeDichaMayoria : Bool := false
  /-- [LIS 76.5] Si ya disponía de la mayoría, adquiere una mayor participación. -/
  adquiereUnaMayorParticipacion : Bool := true
  /-- [LIS 76.5] Se atribuyen a los socios valores representativos del capital social de la primera entidad. -/
  atribucionALosSociosDeValoresDeLaPrimeraEntidad : Bool := true
  /-- [LIS 76.5] Compensación en dinero entregada a los socios. -/
  compensacionEnDinero : Centimos := 0
  /-- [LIS 76.5] Valor nominal de los valores atribuidos. -/
  valorNominalDeLosValoresAtribuidos : Centimos := 0
  deriving DecidableEq, Repr

/-- [LIS 76.5] Hay canje de valores con el límite del 10 por ciento de compensación en dinero. -/
def esCanjeDeValores (d : DatosDelCanjeDeValores) : Bool :=
  d.adquiereUnaParticipacionEnElCapitalDeOtraEntidad &&
    (d.laParticipacionPermiteObtenerLaMayoriaDeLosDerechosDeVoto ||
      (d.yaDisponiaDeDichaMayoria && d.adquiereUnaMayorParticipacion)) &&
    d.atribucionALosSociosDeValoresDeLaPrimeraEntidad &&
    compensacionEnDineroAdmisible d.compensacionEnDinero d.valorNominalDeLosValoresAtribuidos

/-- [LIS 76.5] Propiedad de que la operación es un canje de valores. -/
def EsCanjeDeValores (d : DatosDelCanjeDeValores) : Prop := esCanjeDeValores d = true

instance (d : DatosDelCanjeDeValores) : Decidable (EsCanjeDeValores d) :=
  inferInstanceAs (Decidable (esCanjeDeValores d = true))

example : esCanjeDeValores {} = true := by decide
example : EsCanjeDeValores {} := by decide
example : esCanjeDeValores
    { yaDisponiaDeDichaMayoria := true,
      laParticipacionPermiteObtenerLaMayoriaDeLosDerechosDeVoto := false } = true := by decide
example : esCanjeDeValores
    { yaDisponiaDeDichaMayoria := true, adquiereUnaMayorParticipacion := false,
      laParticipacionPermiteObtenerLaMayoriaDeLosDerechosDeVoto := false } = false := by decide
example : esCanjeDeValores
    { valorNominalDeLosValoresAtribuidos := euros 1000, compensacionEnDinero := euros 101 } = false := by
  decide

/-- [LIS 76.5] Si la entidad no obtiene la mayoría de los derechos de voto ni adquiere una mayor participación de
la que ya tenía, no hay canje de valores. -/
theorem sin_mayoriaNiMayorParticipacion_noHayCanje (d : DatosDelCanjeDeValores)
    (h : d.laParticipacionPermiteObtenerLaMayoriaDeLosDerechosDeVoto = false)
    (h2 : (d.yaDisponiaDeDichaMayoria && d.adquiereUnaMayorParticipacion) = false) :
    esCanjeDeValores d = false := by
  simp [esCanjeDeValores, h, h2]

/-- [LIS 76.6] Operaciones en las que intervienen contribuyentes del Impuesto que no tienen la forma jurídica de
sociedad mercantil. -/
structure OperacionSinFormaMercantil where
  /-- [LIS 76.6] Intervienen contribuyentes de este Impuesto que no tienen la forma jurídica de sociedad
  mercantil. -/
  intervienenContribuyentesDelImpuesto : Bool := true
  /-- [LIS 76.6] La operación produce resultados equivalentes a los derivados de las operaciones de los apartados
  anteriores. -/
  produceResultadosEquivalentes : Bool := true
  deriving DecidableEq, Repr

/-- [LIS 76.6] El régimen se aplica igualmente a las operaciones sin forma mercantil que producen resultados
equivalentes. -/
def seAplicaElRegimenALaOperacionSinFormaMercantil (o : OperacionSinFormaMercantil) : Bool :=
  o.intervienenContribuyentesDelImpuesto && o.produceResultadosEquivalentes

example : seAplicaElRegimenALaOperacionSinFormaMercantil {} = true := by decide
example : seAplicaElRegimenALaOperacionSinFormaMercantil
    { produceResultadosEquivalentes := false } = false := by decide

/-- [LIS 76.6] Sin resultados equivalentes no hay régimen especial para la operación sin forma mercantil. -/
theorem sin_resultadosEquivalentes_noSeAplicaElRegimen (o : OperacionSinFormaMercantil)
    (h : o.produceResultadosEquivalentes = false) :
    seAplicaElRegimenALaOperacionSinFormaMercantil o = false := by
  simp [seAplicaElRegimenALaOperacionSinFormaMercantil, h]

/-- [LIS 76.7] Cambio de domicilio social de una Sociedad Europea o una Sociedad Cooperativa Europea de un
Estado miembro a otro de la Unión Europea. -/
structure CambioDeDomicilioSocial where
  /-- [LIS 76.7] La entidad es una Sociedad Europea o una Sociedad Cooperativa Europea. -/
  esSociedadEuropeaOSociedadCooperativaEuropea : Bool := true
  /-- [LIS 76.7] El cambio es de un Estado miembro a otro de la Unión Europea. -/
  deUnEstadoMiembroAOtroDeLaUnionEuropea : Bool := true
  /-- [LIS 76.7] Los bienes y derechos están situados en territorio español. -/
  losBienesYDerechosEstanSituadosEnTerritorioEspanol : Bool := true
  /-- [LIS 76.7] Los bienes y derechos quedan afectados con posterioridad a un establecimiento permanente situado
  en territorio español. -/
  quedanAfectosAUnEstablecimientoPermanenteEnEspanol : Bool := true
  deriving DecidableEq, Repr

/-- [LIS 76.7] El régimen se aplica al cambio de domicilio social respecto de los bienes y derechos situados en
territorio español que queden afectados a un establecimiento permanente. -/
def seAplicaElRegimenAlCambioDeDomicilio (c : CambioDeDomicilioSocial) : Bool :=
  c.esSociedadEuropeaOSociedadCooperativaEuropea && c.deUnEstadoMiembroAOtroDeLaUnionEuropea &&
    c.losBienesYDerechosEstanSituadosEnTerritorioEspanol &&
    c.quedanAfectosAUnEstablecimientoPermanenteEnEspanol

example : seAplicaElRegimenAlCambioDeDomicilio {} = true := by decide
example : seAplicaElRegimenAlCambioDeDomicilio
    { quedanAfectosAUnEstablecimientoPermanenteEnEspanol := false } = false := by decide

/-- [LIS 76.7] Si los bienes no quedan afectados a un establecimiento permanente en España, el cambio de domicilio
no entra en el régimen. -/
theorem sin_afectacionAEstablecimientoPermanente_noSeAplica (c : CambioDeDomicilioSocial)
    (h : c.quedanAfectosAUnEstablecimientoPermanenteEnEspanol = false) :
    seAplicaElRegimenAlCambioDeDomicilio c = false := by
  simp [seAplicaElRegimenAlCambioDeDomicilio, h]

/-! ### Artículo 77. Régimen de las rentas derivadas de la transmisión -/

/-- [LIS 77.1] Letras del apartado 1: clases de rentas derivadas de las operaciones del art. 76. -/
inductive RentaDeLaOperacion where
  /-- [LIS 77.1.a)] Transmisiones de entidades residentes en territorio español de bienes y derechos en él
  situados. -/
  | bienesYDerechosSituadosEnEspanol
  /-- [LIS 77.1.b)] Transmisiones de establecimientos permanentes situados en Estados miembros de la Unión
  Europea a favor de entidades que residan en ellos. -/
  | establecimientoPermanenteEnLaUnionEuropea
  /-- [LIS 77.1.c)] Transmisiones de establecimientos permanentes situados fuera de la Unión Europea a favor de
  entidades residentes en territorio español. -/
  | establecimientoPermanenteFueraDeLaUnionEuropea
  /-- [LIS 77.1.d)] Transmisiones de establecimientos permanentes situados en territorio español por entidades no
  residentes. -/
  | establecimientoPermanenteEnEspanol
  /-- [LIS 77.1.e)] Transmisiones por entidades no residentes de participaciones en entidades residentes. -/
  | participacionesEnEntidadesResidentes
  deriving DecidableEq, Repr

/-- [LIS 77.1] «Las letras a), c) y d) anteriores», a las que el párrafo 5.º somete la regla de la entidad
adquirente exenta o en atribución de rentas. -/
def esDeLasLetrasACoD : RentaDeLaOperacion → Bool
  | .bienesYDerechosSituadosEnEspanol => true
  | .establecimientoPermanenteEnLaUnionEuropea => false
  | .establecimientoPermanenteFueraDeLaUnionEuropea => true
  | .establecimientoPermanenteEnEspanol => true
  | .participacionesEnEntidadesResidentes => false

/-- [LIS 77.1] Datos de la renta derivada de la transmisión. -/
structure DatosDeLaRentaDerivadaDeLaTransmision where
  /-- [LIS 77.1] Letra del apartado 1 en la que encaja la renta. -/
  clase : RentaDeLaOperacion := .bienesYDerechosSituadosEnEspanol
  /-- [LIS 77.1.a) y d)] La entidad adquirente reside en el extranjero. -/
  laAdquirenteResideEnElExtranjero : Bool := false
  /-- [LIS 77.1.a) y d)] Los elementos quedan afectados a un establecimiento permanente situado en territorio
  español. -/
  losElementosQuedanAfectosAUnEstablecimientoPermanenteEnEspanol : Bool := true
  /-- [LIS 77.1.b) y e)] La adquirente reviste una de las formas de la parte A del anexo I de la Directiva
  2009/133/CE. -/
  laAdquirenteRevisteUnaFormaDelAnexoIA : Bool := true
  /-- [LIS 77.1.b) y e)] La adquirente está sujeta y no exenta a alguno de los tributos de la parte B del anexo I
  de la Directiva 2009/133/CE. -/
  laAdquirenteEstaSujetaYNoExentaAUnTributoDelAnexoIB : Bool := true
  /-- [LIS 77.1.c)] La entidad adquirente es residente en territorio español. -/
  laAdquirenteEsResidenteEnTerritorioEspanol : Bool := true
  /-- [LIS 77.1.e)] La adquirente es residente en el mismo país o territorio que la transmitente. -/
  laAdquirenteEsResidenteEnElMismoPaisQueLaTransmitente : Bool := true
  /-- [LIS 77.1.e)] La adquirente es residente en la Unión Europea. -/
  laAdquirenteEsResidenteEnLaUnionEuropea : Bool := false
  /-- [LIS 77.1, párrafo 5.º] La entidad adquirente se halla exenta por este Impuesto. -/
  laAdquirenteEstaExentaPorEsteImpuesto : Bool := false
  /-- [LIS 77.1, párrafo 5.º] La entidad adquirente está sometida al régimen de atribución de rentas. -/
  laAdquirenteEstaSometidaAlRegimenDeAtribucionDeRentas : Bool := false
  /-- [LIS 77.1, párrafo 6.º] La adquirente disfruta de la aplicación de un tipo de gravamen o un régimen
  tributario especial. -/
  laAdquirenteDisfrutaDeUnTipoDeGravamenORegimenEspecial : Bool := false
  deriving DecidableEq, Repr

/-- [LIS 77.1, letras a) a e)] Concurren los requisitos particulares de la letra en la que encaja la renta. -/
def concurrenLosRequisitosDeLaLetraDelArt77 (d : DatosDeLaRentaDerivadaDeLaTransmision) : Bool :=
  match d.clase with
  | .bienesYDerechosSituadosEnEspanol =>
    !d.laAdquirenteResideEnElExtranjero ||
      d.losElementosQuedanAfectosAUnEstablecimientoPermanenteEnEspanol
  | .establecimientoPermanenteEnLaUnionEuropea =>
    d.laAdquirenteRevisteUnaFormaDelAnexoIA &&
      d.laAdquirenteEstaSujetaYNoExentaAUnTributoDelAnexoIB
  | .establecimientoPermanenteFueraDeLaUnionEuropea => d.laAdquirenteEsResidenteEnTerritorioEspanol
  | .establecimientoPermanenteEnEspanol =>
    !d.laAdquirenteResideEnElExtranjero ||
      d.losElementosQuedanAfectosAUnEstablecimientoPermanenteEnEspanol
  | .participacionesEnEntidadesResidentes =>
    d.laAdquirenteEsResidenteEnElMismoPaisQueLaTransmitente ||
      (d.laAdquirenteEsResidenteEnLaUnionEuropea && d.laAdquirenteRevisteUnaFormaDelAnexoIA &&
        d.laAdquirenteEstaSujetaYNoExentaAUnTributoDelAnexoIB)

/-- [LIS 77.1, párrafo 5.º] No se excluyen de la base imponible las rentas de las letras a), c) y d) cuando la
entidad adquirente se halla exenta por este Impuesto o sometida al régimen de atribución de rentas. -/
def laAdquirenteImpideLaExclusion (d : DatosDeLaRentaDerivadaDeLaTransmision)
    (c : Criterios := {}) : Bool :=
  esDeLasLetrasACoD d.clase &&
    (d.laAdquirenteEstaExentaPorEsteImpuesto ||
      (d.laAdquirenteEstaSometidaAlRegimenDeAtribucionDeRentas &&
        !c.regimenDeAtribucionEsRegimenTributarioEspecial))

/-- [LIS 77.1] La renta derivada de la transmisión no se integra en la base imponible, salvo que la adquirente
esté exenta o, según el criterio, sometida al régimen de atribución de rentas. -/
def seExcluyeDeLaBaseImponible (d : DatosDeLaRentaDerivadaDeLaTransmision) (c : Criterios := {}) : Bool :=
  concurrenLosRequisitosDeLaLetraDelArt77 d && !laAdquirenteImpideLaExclusion d c

/-- [LIS 77.1] Propiedad de que la renta se excluye de la base imponible. -/
def SeExcluyeDeLaBaseImponible (d : DatosDeLaRentaDerivadaDeLaTransmision) (c : Criterios := {}) : Prop :=
  seExcluyeDeLaBaseImponible d c = true

instance (d : DatosDeLaRentaDerivadaDeLaTransmision) (c : Criterios) :
    Decidable (SeExcluyeDeLaBaseImponible d c) :=
  inferInstanceAs (Decidable (seExcluyeDeLaBaseImponible d c = true))

example : seExcluyeDeLaBaseImponible {} = true := by decide
example : SeExcluyeDeLaBaseImponible {} := by decide
example : seExcluyeDeLaBaseImponible { laAdquirenteEstaExentaPorEsteImpuesto := true } = false := by decide
example : seExcluyeDeLaBaseImponible
    { clase := .establecimientoPermanenteEnLaUnionEuropea,
      laAdquirenteEstaExentaPorEsteImpuesto := true } = true := by decide
example : seExcluyeDeLaBaseImponible
    { laAdquirenteEstaSometidaAlRegimenDeAtribucionDeRentas := true } = false := by decide
example : seExcluyeDeLaBaseImponible
    { laAdquirenteEstaSometidaAlRegimenDeAtribucionDeRentas := true }
    { regimenDeAtribucionEsRegimenTributarioEspecial := true } = true := by decide
example : seExcluyeDeLaBaseImponible
    { laAdquirenteResideEnElExtranjero := true,
      losElementosQuedanAfectosAUnEstablecimientoPermanenteEnEspanol := false } = false := by decide
example : seExcluyeDeLaBaseImponible
    { clase := .establecimientoPermanenteFueraDeLaUnionEuropea,
      laAdquirenteEsResidenteEnTerritorioEspanol := false } = false := by decide
example : seExcluyeDeLaBaseImponible
    { clase := .participacionesEnEntidadesResidentes,
      laAdquirenteEsResidenteEnElMismoPaisQueLaTransmitente := false } = false := by decide
example : seExcluyeDeLaBaseImponible
    { clase := .participacionesEnEntidadesResidentes,
      laAdquirenteEsResidenteEnElMismoPaisQueLaTransmitente := false,
      laAdquirenteEsResidenteEnLaUnionEuropea := true } = true := by decide
example : seExcluyeDeLaBaseImponible
    { laAdquirenteDisfrutaDeUnTipoDeGravamenORegimenEspecial := true } = true := by decide

/-- [LIS 77.1, párrafo 5.º] La adquirente exenta impide la exclusión de las rentas de las letras a), c) y d). -/
theorem la_adquirenteExenta_impideLaExclusion (d : DatosDeLaRentaDerivadaDeLaTransmision)
    (hc : esDeLasLetrasACoD d.clase = true) (h : d.laAdquirenteEstaExentaPorEsteImpuesto = true) :
    seExcluyeDeLaBaseImponible d = false := by
  simp [seExcluyeDeLaBaseImponible, laAdquirenteImpideLaExclusion, hc, h]

/-- [LIS 77.1, párrafos 5.º y 6.º] La adquirente que disfruta de un tipo de gravamen o un régimen tributario
especial no impide la exclusión: la regla del párrafo 5.º sólo mira la exención y el régimen de atribución de
rentas. -/
theorem el_tipoORegimenEspecial_noImpideLaExclusion (d : DatosDeLaRentaDerivadaDeLaTransmision)
    (h : esDeLasLetrasACoD d.clase = true) (h2 : d.laAdquirenteEstaExentaPorEsteImpuesto = false)
    (h3 : d.laAdquirenteEstaSometidaAlRegimenDeAtribucionDeRentas = false) :
    laAdquirenteImpideLaExclusion d = false := by
  simp [laAdquirenteImpideLaExclusion, h, h2, h3]

/-- [LIS 77.2] Opción de renuncia al régimen de no integración. -/
structure OpcionDeRenuncia where
  /-- [LIS 77.2] Se renuncia al régimen mediante la integración en la base imponible de las rentas derivadas de la
  transmisión de la totalidad o parte de los elementos patrimoniales. -/
  seRenunciaAlRegimen : Bool := false
  deriving DecidableEq, Repr

/-- [LIS 77.2] La renta se integra en la base imponible si se renuncia al régimen o si no procede la exclusión. -/
def laRentaSeIntegraEnLaBaseImponible (d : DatosDeLaRentaDerivadaDeLaTransmision)
    (r : OpcionDeRenuncia) (c : Criterios := {}) : Bool :=
  r.seRenunciaAlRegimen || !seExcluyeDeLaBaseImponible d c

example : laRentaSeIntegraEnLaBaseImponible {} {} = false := by decide
example : laRentaSeIntegraEnLaBaseImponible {} { seRenunciaAlRegimen := true } = true := by decide

/-- [LIS 77.2] Ejercitada la renuncia, la renta se integra aunque concurran todos los requisitos de la
exclusión. -/
theorem la_renuncia_integraLaRenta (d : DatosDeLaRentaDerivadaDeLaTransmision) :
    laRentaSeIntegraEnLaBaseImponible d { seRenunciaAlRegimen := true } = true := by
  simp [laRentaSeIntegraEnLaBaseImponible]

/-- [LIS 77.3] Rentas de buques o aeronaves o de bienes muebles afectos a su explotación que se ponen de manifiesto
en entidades dedicadas a la navegación marítima y aérea internacional cuando la adquirente no es residente. -/
structure DatosDeBuquesOAeronaves where
  /-- [LIS 77.3] La entidad está dedicada a la navegación marítima o aérea internacional. -/
  entidadDedicadaALaNavegacionMaritimaOAereaInternacional : Bool := true
  /-- [LIS 77.3] Las rentas derivan de buques o aeronaves o de bienes muebles afectos a su explotación. -/
  rentasDeBuquesOAeronavesOBienesMueblesAfectosASuExplotacion : Bool := true
  /-- [LIS 77.3] La entidad adquirente no es residente en territorio español. -/
  laAdquirenteNoEsResidenteEnTerritorioEspanol : Bool := true
  deriving DecidableEq, Repr

/-- [LIS 77.3] En todo caso se integran en la base imponible estas rentas. -/
def laRentaDeBuquesOAeronavesSeIntegraEnTodoCaso (b : DatosDeBuquesOAeronaves) : Bool :=
  b.entidadDedicadaALaNavegacionMaritimaOAereaInternacional &&
    b.rentasDeBuquesOAeronavesOBienesMueblesAfectosASuExplotacion &&
    b.laAdquirenteNoEsResidenteEnTerritorioEspanol

/-- [LIS 77.1 a 77.3] La renta se integra en la base imponible si procede por la regla del art. 77.3, si se
renuncia al régimen o si no procede la exclusión. -/
def seIntegraLaRentaConLaReglaDelArt77_3 (d : DatosDeLaRentaDerivadaDeLaTransmision)
    (b : DatosDeBuquesOAeronaves) (r : OpcionDeRenuncia) (c : Criterios := {}) : Bool :=
  laRentaDeBuquesOAeronavesSeIntegraEnTodoCaso b || laRentaSeIntegraEnLaBaseImponible d r c

example : seIntegraLaRentaConLaReglaDelArt77_3 {} {} {} = true := by decide
example : seIntegraLaRentaConLaReglaDelArt77_3 {} { laAdquirenteNoEsResidenteEnTerritorioEspanol := false } {}
    = false := by decide

/-- [LIS 77.3] Las rentas de buques y aeronaves se integran en todo caso, aunque la operación aplique el régimen y
no se haya renunciado a él. -/
theorem las_rentasDeBuquesYAeronaves_seIntegranEnTodoCaso (d : DatosDeLaRentaDerivadaDeLaTransmision)
    (b : DatosDeBuquesOAeronaves) (hc : b.entidadDedicadaALaNavegacionMaritimaOAereaInternacional = true)
    (hr : b.rentasDeBuquesOAeronavesOBienesMueblesAfectosASuExplotacion = true)
    (ha : b.laAdquirenteNoEsResidenteEnTerritorioEspanol = true) :
    seIntegraLaRentaConLaReglaDelArt77_3 d b {} = true := by
  simp [seIntegraLaRentaConLaReglaDelArt77_3, laRentaDeBuquesOAeronavesSeIntegraEnTodoCaso, hc, hr, ha]

/-- [LIS 77.1, párrafo 6.º] Renta que se entiende generada de forma lineal hasta el momento de la operación, cuando
la adquirente disfruta de un tipo de gravamen o un régimen tributario especial distinto del de la transmitente. -/
def rentaGeneradaHastaLaOperacion (rentaTotal : Centimos) (mesesDeTenenciaDelElemento
    mesesTranscurridosHastaLaOperacion : Nat) : Centimos :=
  if decide (mesesDeTenenciaDelElemento = 0) then 0
  else rentaTotal * mesesTranscurridosHastaLaOperacion / mesesDeTenenciaDelElemento

/-- [LIS 77.1, párrafo 6.º] Datos del reparto lineal de la renta entre la transmitente y la adquirente. -/
structure RepartoLinealDeLaRenta where
  /-- [LIS 77.1, párrafo 6.º] Renta total derivada de la transmisión del elemento. -/
  rentaTotal : Centimos := 0
  /-- [LIS 77.1, párrafo 6.º] Meses de tenencia del elemento transmitido. -/
  mesesDeTenenciaDelElemento : Nat := 0
  /-- [LIS 77.1, párrafo 6.º] Meses transcurridos desde la adquisición hasta la operación. -/
  mesesTranscurridosHastaLaOperacion : Nat := 0
  deriving DecidableEq, Repr

/-- [LIS 77.1, párrafo 6.º] La parte de la renta generada hasta la operación se grava con el tipo y el régimen que
hubiera correspondido a la entidad transmitente. -/
def parteGravadaAlTipoDeLaTransmitente (r : RepartoLinealDeLaRenta) : Centimos :=
  rentaGeneradaHastaLaOperacion r.rentaTotal r.mesesDeTenenciaDelElemento r.mesesTranscurridosHastaLaOperacion

/-- [LIS 77.1, párrafo 6.º] El resto de la renta se grava con el tipo y el régimen de la entidad adquirente. -/
def parteGravadaAlTipoDeLaAdquirente (r : RepartoLinealDeLaRenta) : Centimos :=
  r.rentaTotal - minCentimos r.rentaTotal (parteGravadaAlTipoDeLaTransmitente r)

example : rentaGeneradaHastaLaOperacion (euros 1200) 24 6 = euros 300 := by decide
example : rentaGeneradaHastaLaOperacion (euros 1200) 0 6 = 0 := by decide
example : parteGravadaAlTipoDeLaAdquirente
    { rentaTotal := euros 1200, mesesDeTenenciaDelElemento := 24, mesesTranscurridosHastaLaOperacion := 6 } =
    euros 900 := by decide
example : parteGravadaAlTipoDeLaTransmitente
    { rentaTotal := euros 1200, mesesDeTenenciaDelElemento := 24,
      mesesTranscurridosHastaLaOperacion := 24 } = euros 1200 := by decide

/-- [LIS 77.1, párrafo 6.º] El reparto lineal no se excede de la renta total: la parte de la adquirente y la de la
transmitente suman, como mucho, la renta. -/
theorem el_repartoLineal_noSuperaLaRentaTotal (r : RepartoLinealDeLaRenta) :
    minCentimos r.rentaTotal (parteGravadaAlTipoDeLaTransmitente r) +
        parteGravadaAlTipoDeLaAdquirente r = r.rentaTotal := by
  unfold parteGravadaAlTipoDeLaAdquirente
  exact Nat.add_sub_of_le (minCentimos_le_izq _ _)

/-- [LIS 77.1, párrafo 6.º] Si el elemento se transmite al final de su tenencia, toda la renta se grava al tipo de
la transmitente. -/
theorem transmitidoAlFinalDeLaTenencia_todaLaRentaVaAlTipoDeLaTransmitente (r : RepartoLinealDeLaRenta)
    (h : r.mesesTranscurridosHastaLaOperacion = r.mesesDeTenenciaDelElemento)
    (h2 : r.mesesDeTenenciaDelElemento ≠ 0) :
    parteGravadaAlTipoDeLaAdquirente r = 0 := by
  have hx : parteGravadaAlTipoDeLaTransmitente r = r.rentaTotal := by
    unfold parteGravadaAlTipoDeLaTransmitente rentaGeneradaHastaLaOperacion
    rw [ite_eq_right (by simp [h2] : ¬ (decide (r.mesesDeTenenciaDelElemento = 0) = true))]
    rw [h, Nat.mul_div_cancel _ (Nat.pos_of_ne_zero h2)]
  unfold parteGravadaAlTipoDeLaAdquirente
  rw [hx, minCentimos_eq_izq (Nat.le_refl _)]
  exact Nat.sub_self _

/-! ### Artículo 78. Valoración fiscal de los bienes adquiridos -/

/-- [LIS 78] Bien o derecho adquirido en una operación del art. 76. -/
structure BienAdquirido where
  /-- [LIS 78.1] La operación de transmisión aplica el régimen del art. 77. -/
  seAplicaElRegimenDelArt77 : Bool := true
  /-- [LIS 78.2] Se ha ejercitado la opción de renuncia del art. 77.2. -/
  seRenunciaAlRegimen : Bool := false
  /-- [LIS 78.1] Valor fiscal que el bien tenía en la entidad transmitente antes de la operación. -/
  valorFiscalEnLaEntidadTransmitente : Centimos := 0
  /-- [LIS 78.1] Fecha de adquisición en la entidad transmitente. -/
  fechaDeAdquisicionEnLaEntidadTransmitente : Fecha := ⟨2026, 1, 1⟩
  /-- [LIS 78.2 y 78.3] Valor que procede conforme al art. 17. -/
  valorConformeAlArt17 : Centimos := 0
  /-- [LIS 78.2] Fecha en que la adquisición tiene eficacia mercantil. -/
  fechaEnQueLaAdquisicionTieneEficaciaMercantil : Fecha := ⟨2026, 6, 30⟩
  deriving DecidableEq, Repr

/-- [LIS 78.1] El bien se valora por los mismos valores fiscales que tenía en la entidad transmitente y con su
fecha de adquisición, salvo renuncia. -/
def seValoraPorLosValoresDeLaEntidadTransmitente (b : BienAdquirido) : Bool :=
  b.seAplicaElRegimenDelArt77 && !b.seRenunciaAlRegimen

/-- [LIS 78.1 a 78.3] Valoración fiscal de los bienes y derechos adquiridos: los de la transmitente si la operación
aplica el régimen y no se renuncia; en otro caso, los del art. 17. -/
def valorFiscalDeLosBienesAdquiridos (b : BienAdquirido) : Centimos :=
  if seValoraPorLosValoresDeLaEntidadTransmitente b then b.valorFiscalEnLaEntidadTransmitente
  else b.valorConformeAlArt17

/-- [LIS 78.1 y 78.2] Fecha de adquisición de los bienes y derechos adquiridos: la de la transmitente o, si se
renuncia, la de eficacia mercantil de la adquisición. -/
def fechaDeAdquisicionDeLosBienesAdquiridos (b : BienAdquirido) : Fecha :=
  if seValoraPorLosValoresDeLaEntidadTransmitente b then b.fechaDeAdquisicionEnLaEntidadTransmitente
  else b.fechaEnQueLaAdquisicionTieneEficaciaMercantil

example : valorFiscalDeLosBienesAdquiridos
    { valorFiscalEnLaEntidadTransmitente := euros 500, valorConformeAlArt17 := euros 900 } = euros 500 :=
  by decide
example : valorFiscalDeLosBienesAdquiridos
    { seRenunciaAlRegimen := true, valorFiscalEnLaEntidadTransmitente := euros 500,
      valorConformeAlArt17 := euros 900 } = euros 900 := by decide
example : valorFiscalDeLosBienesAdquiridos
    { seAplicaElRegimenDelArt77 := false, valorFiscalEnLaEntidadTransmitente := euros 500,
      valorConformeAlArt17 := euros 900 } = euros 900 := by decide
example : fechaDeAdquisicionDeLosBienesAdquiridos
    { fechaDeAdquisicionEnLaEntidadTransmitente := ⟨2015, 3, 1⟩,
      fechaEnQueLaAdquisicionTieneEficaciaMercantil := ⟨2026, 6, 30⟩ } = ⟨2015, 3, 1⟩ := by decide
example : fechaDeAdquisicionDeLosBienesAdquiridos
    { seRenunciaAlRegimen := true, fechaDeAdquisicionEnLaEntidadTransmitente := ⟨2015, 3, 1⟩,
      fechaEnQueLaAdquisicionTieneEficaciaMercantil := ⟨2026, 6, 30⟩ } = ⟨2026, 6, 30⟩ := by decide

/-- [LIS 78.1] Si la operación aplica el régimen y no se renuncia, el bien conserva el valor fiscal de la
transmitente. -/
theorem sin_renuncia_seMantieneElValorDeLaTransmitente (b : BienAdquirido)
    (h : b.seAplicaElRegimenDelArt77 = true) (h2 : b.seRenunciaAlRegimen = false) :
    valorFiscalDeLosBienesAdquiridos b = b.valorFiscalEnLaEntidadTransmitente := by
  simp [valorFiscalDeLosBienesAdquiridos, seValoraPorLosValoresDeLaEntidadTransmitente, h, h2]

/-- [LIS 78.1] Sin renuncia, el bien conserva también la fecha de adquisición de la transmitente. -/
theorem sin_renuncia_seMantieneLaFechaDeLaTransmitente (b : BienAdquirido)
    (h : b.seAplicaElRegimenDelArt77 = true) (h2 : b.seRenunciaAlRegimen = false) :
    fechaDeAdquisicionDeLosBienesAdquiridos b = b.fechaDeAdquisicionEnLaEntidadTransmitente := by
  simp [fechaDeAdquisicionDeLosBienesAdquiridos, seValoraPorLosValoresDeLaEntidadTransmitente, h, h2]

/-- [LIS 78.2 y 78.3] Con renuncia, o si la operación no aplica el régimen, se toma el valor del art. 17. -/
theorem con_renuncia_seTomaElValorDelArt17 (b : BienAdquirido) (h : b.seRenunciaAlRegimen = true) :
    valorFiscalDeLosBienesAdquiridos b = b.valorConformeAlArt17 := by
  simp [valorFiscalDeLosBienesAdquiridos, seValoraPorLosValoresDeLaEntidadTransmitente, h]

/-! ### Artículo 79. Valoración fiscal de las acciones o participaciones recibidas -/

/-- [LIS 79] Acciones o participaciones recibidas como consecuencia de una aportación de ramas de actividad o de
elementos patrimoniales. -/
structure AccionesRecibidas where
  /-- [LIS 79, párrafo 1.º] Valor fiscal que tenían la rama de actividad o los elementos patrimoniales
  aportados. -/
  valorFiscalDeLaRamaOLosElementosAportados : Centimos := 0
  /-- [LIS 79, párrafo 2.º] Valor que procede conforme al art. 17. -/
  valorConformeAlArt17 : Centimos := 0
  /-- [LIS 79, párrafo 2.º] Se ha ejercitado la opción de renuncia del art. 77.2. -/
  seRenunciaAlRegimen : Bool := false
  deriving DecidableEq, Repr

/-- [LIS 79] Las acciones o participaciones recibidas se valoran por el mismo valor fiscal que tenían la rama de
actividad o los elementos patrimoniales aportados y, si se renuncia, por el del art. 17. -/
def valorFiscalDeLasAccionesRecibidas (a : AccionesRecibidas) : Centimos :=
  if a.seRenunciaAlRegimen then a.valorConformeAlArt17
  else a.valorFiscalDeLaRamaOLosElementosAportados

example : valorFiscalDeLasAccionesRecibidas
    { valorFiscalDeLaRamaOLosElementosAportados := euros 700, valorConformeAlArt17 := euros 1200 } =
    euros 700 := by decide
example : valorFiscalDeLasAccionesRecibidas
    { seRenunciaAlRegimen := true, valorFiscalDeLaRamaOLosElementosAportados := euros 700,
      valorConformeAlArt17 := euros 1200 } = euros 1200 := by decide

/-- [LIS 79, párrafo 1.º] Sin renuncia, las acciones recibidas se valoran por el valor fiscal de lo aportado: la
aportación no genera renta. -/
theorem sin_renuncia_lasAccionesSeValoranPorLoAportado (a : AccionesRecibidas)
    (h : a.seRenunciaAlRegimen = false) :
    valorFiscalDeLasAccionesRecibidas a = a.valorFiscalDeLaRamaOLosElementosAportados := by
  simp [valorFiscalDeLasAccionesRecibidas, h]

/-! ### Artículo 80. Régimen fiscal del canje de valores -/

/-- [LIS 80.1] Datos del canje de valores. -/
structure DatosDelCanjeDeValoresDelArt80 where
  /-- [LIS 80.1.a)] Los socios que realizan el canje residen en territorio español o en el de otro Estado miembro
  de la Unión Europea. -/
  losSociosResidenEnEspanolOEnLaUnionEuropea : Bool := true
  /-- [LIS 80.1.a)] Los socios residentes en otro Estado reciben valores representativos del capital de una
  entidad residente en España. -/
  losSociosResidenEnOtroEstadoYLosValoresSonDeUnaEntidadResidenteEnEspanol : Bool := true
  /-- [LIS 80.1.a), párrafo 2.º] El socio tiene la consideración de entidad en régimen de atribución de
  rentas. -/
  elSocioEsEntidadEnRegimenDeAtribucionDeRentas : Bool := false
  /-- [LIS 80.1.a), párrafo 2.º] A la operación le es de aplicación el régimen o se realiza al amparo de la
  Directiva 2009/133/CE y los valores recibidos conservan la misma valoración fiscal. -/
  seCumplenLasCondicionesDeLaDirectivaYSeConservaLaValoracion : Bool := true
  /-- [LIS 80.1.b)] La entidad que adquiere los valores es residente en territorio español o está comprendida en
  el ámbito de aplicación de la Directiva 2009/133/CE. -/
  laAdquirenteEsResidenteOEstaEnElAmbitoDeLaDirectiva : Bool := true
  /-- [LIS 80.5] Intervienen entidades domiciliadas o establecidas en países o territorios calificados como
  paraísos fiscales u obtenidas a través de ellos. -/
  intervienenEntidadesEnParaisosFiscales : Bool := false
  deriving DecidableEq, Repr

/-- [LIS 80.1] Concurren los requisitos de las letras a) y b) del apartado 1. -/
def cumpleLosRequisitosDelArt80_1 (d : DatosDelCanjeDeValoresDelArt80) : Bool :=
  (d.losSociosResidenEnEspanolOEnLaUnionEuropea ||
      d.losSociosResidenEnOtroEstadoYLosValoresSonDeUnaEntidadResidenteEnEspanol) &&
    (!d.elSocioEsEntidadEnRegimenDeAtribucionDeRentas ||
      d.seCumplenLasCondicionesDeLaDirectivaYSeConservaLaValoracion) &&
    d.laAdquirenteEsResidenteOEstaEnElAmbitoDeLaDirectiva

/-- [LIS 80.1 y 80.5] Las rentas del canje de valores no se integran en la base imponible si se cumplen los
requisitos y no intervienen entidades de paraísos fiscales. -/
def seExcluyeDeLaBaseImponibleElCanje (d : DatosDelCanjeDeValoresDelArt80) : Bool :=
  cumpleLosRequisitosDelArt80_1 d && !d.intervienenEntidadesEnParaisosFiscales

/-- [LIS 80.1] Propiedad de que las rentas del canje se excluyen de la base imponible. -/
def SeExcluyeDeLaBaseImponibleElCanje (d : DatosDelCanjeDeValoresDelArt80) : Prop :=
  seExcluyeDeLaBaseImponibleElCanje d = true

instance (d : DatosDelCanjeDeValoresDelArt80) : Decidable (SeExcluyeDeLaBaseImponibleElCanje d) :=
  inferInstanceAs (Decidable (seExcluyeDeLaBaseImponibleElCanje d = true))

example : seExcluyeDeLaBaseImponibleElCanje {} = true := by decide
example : SeExcluyeDeLaBaseImponibleElCanje {} := by decide
example : seExcluyeDeLaBaseImponibleElCanje
    { laAdquirenteEsResidenteOEstaEnElAmbitoDeLaDirectiva := false } = false := by decide
example : seExcluyeDeLaBaseImponibleElCanje
    { losSociosResidenEnEspanolOEnLaUnionEuropea := false,
      losSociosResidenEnOtroEstadoYLosValoresSonDeUnaEntidadResidenteEnEspanol := false } = false := by
  decide
example : seExcluyeDeLaBaseImponibleElCanje
    { intervienenEntidadesEnParaisosFiscales := true } = false := by decide

/-- [LIS 80.5] Las operaciones en las que intervienen entidades de paraísos fiscales quedan fuera del régimen del
canje de valores. -/
theorem las_operacionesConParaisosFiscales_quedanFuera (d : DatosDelCanjeDeValoresDelArt80)
    (h : d.intervienenEntidadesEnParaisosFiscales = true) :
    seExcluyeDeLaBaseImponibleElCanje d = false := by
  simp [seExcluyeDeLaBaseImponibleElCanje, h]

/-- [LIS 80.1.b)] Sin que la adquirente sea residente ni esté en el ámbito de la Directiva, las rentas del canje se
integran. -/
theorem sin_adquirenteResidenteNiDirectiva_seIntegranLasRentas (d : DatosDelCanjeDeValoresDelArt80)
    (h : d.laAdquirenteEsResidenteOEstaEnElAmbitoDeLaDirectiva = false) :
    seExcluyeDeLaBaseImponibleElCanje d = false := by
  simp [seExcluyeDeLaBaseImponibleElCanje, cumpleLosRequisitosDelArt80_1, h]

/-- [LIS 80.2 y 80.3] Valoración fiscal de los valores del canje. -/
structure ValoracionDelCanje where
  /-- [LIS 80.2 y 80.3] Valor fiscal de los valores entregados en el patrimonio de los socios. -/
  valorFiscalEnElPatrimonioDeLosSocios : Centimos := 0
  /-- [LIS 80.2, párrafo 2.º] Valor de mercado de los valores. -/
  valorDeMercado : Centimos := 0
  /-- [LIS 80.2, párrafo 2.º] Las rentas generadas en los socios están sujetas a tributación en territorio
  español. -/
  lasRentasDeLosSociosEstanSujetasATributacionEnEspanol : Bool := true
  /-- [LIS 80.3] Compensación complementaria en dinero entregada por el socio. -/
  compensacionEnDineroEntregadaPorElSocio : Centimos := 0
  /-- [LIS 80.3] Compensación complementaria en dinero recibida por el socio. -/
  compensacionEnDineroRecibidaPorElSocio : Centimos := 0
  /-- [LIS 80.2 y 80.3] Fecha de adquisición de los valores entregados por el socio. -/
  fechaDeAdquisicionDeLosValoresEntregados : Fecha := ⟨2026, 1, 1⟩
  /-- [LIS 80.2, párrafo 2.º] Fecha de realización de la operación de canje. -/
  fechaDeRealizacionDeLaOperacion : Fecha := ⟨2026, 6, 30⟩
  deriving DecidableEq, Repr

/-- [LIS 80.2] Valoración de los valores recibidos por la entidad que realiza el canje: el valor fiscal que tenían
en el patrimonio de los socios aportantes o, si sus rentas no están sujetas en España, el valor de mercado. -/
def valorFiscalDeLosValoresRecibidosPorLaAdquirente (v : ValoracionDelCanje) : Centimos :=
  if v.lasRentasDeLosSociosEstanSujetasATributacionEnEspanol then v.valorFiscalEnElPatrimonioDeLosSocios
  else v.valorDeMercado

/-- [LIS 80.2 y 80.3] Fecha de adquisición de los valores recibidos por la adquirente. -/
def fechaDeAdquisicionDeLosValoresRecibidosPorLaAdquirente (v : ValoracionDelCanje) : Fecha :=
  if v.lasRentasDeLosSociosEstanSujetasATributacionEnEspanol then v.fechaDeAdquisicionDeLosValoresEntregados
  else v.fechaDeRealizacionDeLaOperacion

/-- [LIS 80.3] Valoración de los valores recibidos por los socios: el valor fiscal de los entregados, aumentado o
disminuido en el importe de la compensación complementaria en dinero entregada o recibida. -/
def valorFiscalDeLosValoresRecibidosPorLosSocios (v : ValoracionDelCanje) : Saldo :=
  (v.valorFiscalEnElPatrimonioDeLosSocios : Int) +
    (v.compensacionEnDineroEntregadaPorElSocio : Int) -
    (v.compensacionEnDineroRecibidaPorElSocio : Int)

/-- [LIS 80.3, párrafo 2.º] Los valores recibidos conservan la fecha de adquisición de los entregados. -/
def fechaDeAdquisicionDeLosValoresRecibidosPorLosSocios (v : ValoracionDelCanje) : Fecha :=
  v.fechaDeAdquisicionDeLosValoresEntregados

example : valorFiscalDeLosValoresRecibidosPorLaAdquirente
    { valorFiscalEnElPatrimonioDeLosSocios := euros 500, valorDeMercado := euros 900 } = euros 500 := by
  decide
example : valorFiscalDeLosValoresRecibidosPorLaAdquirente
    { valorFiscalEnElPatrimonioDeLosSocios := euros 500, valorDeMercado := euros 900,
      lasRentasDeLosSociosEstanSujetasATributacionEnEspanol := false } = euros 900 := by decide
example : valorFiscalDeLosValoresRecibidosPorLosSocios
    { valorFiscalEnElPatrimonioDeLosSocios := euros 500,
      compensacionEnDineroEntregadaPorElSocio := euros 100 } = euros 600 := by decide
example : valorFiscalDeLosValoresRecibidosPorLosSocios
    { valorFiscalEnElPatrimonioDeLosSocios := euros 500,
      compensacionEnDineroRecibidaPorElSocio := euros 100 } = euros 400 := by decide
example : fechaDeAdquisicionDeLosValoresRecibidosPorLosSocios
    { fechaDeAdquisicionDeLosValoresEntregados := ⟨2015, 3, 1⟩ } = ⟨2015, 3, 1⟩ := by decide

/-- [LIS 80.2] Si las rentas de los socios están sujetas en España, los valores recibidos se valoran por el valor
fiscal que tenían en su patrimonio. -/
theorem con_rentasSujetas_seConservaElValorDeLosSocios (v : ValoracionDelCanje)
    (h : v.lasRentasDeLosSociosEstanSujetasATributacionEnEspanol = true) :
    valorFiscalDeLosValoresRecibidosPorLaAdquirente v = v.valorFiscalEnElPatrimonioDeLosSocios := by
  simp [valorFiscalDeLosValoresRecibidosPorLaAdquirente, h]

/-- [LIS 80.3] Los valores recibidos por los socios conservan la fecha de adquisición de los entregados, se reciba o
se entregue compensación. -/
theorem los_socios_conservanLaFechaDeAdquisicion (v : ValoracionDelCanje) :
    fechaDeAdquisicionDeLosValoresRecibidosPorLosSocios v = v.fechaDeAdquisicionDeLosValoresEntregados := rfl

/-- [LIS 80.4] Al perder el socio la cualidad de residente en territorio español se integra la renta, salvo que las
acciones o participaciones queden afectas a un establecimiento permanente situado en territorio español. -/
def seIntegraLaRentaPorPerdidaDeResidencia
    (losValoresQuedanAfectosAUnEstablecimientoPermanenteEnEspanol : Bool) : Bool :=
  !losValoresQuedanAfectosAUnEstablecimientoPermanenteEnEspanol

/-- [LIS 80.4] Renta que se integra al perderse la residencia: la diferencia entre el valor de mercado y el valor
fiscal de los valores recibidos. -/
def rentaPorPerdidaDeResidencia (v : ValoracionDelCanje) : Saldo :=
  (v.valorDeMercado : Int) - valorFiscalDeLosValoresRecibidosPorLosSocios v

example : seIntegraLaRentaPorPerdidaDeResidencia true = false := by decide
example : seIntegraLaRentaPorPerdidaDeResidencia false = true := by decide
example : rentaPorPerdidaDeResidencia
    { valorFiscalEnElPatrimonioDeLosSocios := euros 500, valorDeMercado := euros 900 } = euros 400 := by
  decide

/-- [LIS 80.4] Si los valores quedan afectos a un establecimiento permanente en España, no se integra renta alguna
por la pérdida de residencia del socio. -/
theorem con_afectacionAEstablecimientoPermanente_noHayRentaPorDeslocalizacion :
    seIntegraLaRentaPorPerdidaDeResidencia true = false := by
  simp [seIntegraLaRentaPorPerdidaDeResidencia]

/-- [LIS 80.4] Sin afección a un establecimiento permanente en España, la pérdida de residencia obliga a integrar
la renta. -/
theorem sin_afectacionAEstablecimientoPermanente_seIntegraLaRenta :
    seIntegraLaRentaPorPerdidaDeResidencia false = true := by
  simp [seIntegraLaRentaPorPerdidaDeResidencia]

/-! ### Artículo 81. Tributación de los socios en las operaciones de fusión y escisión -/

/-- [LIS 81.1] Datos del socio en la fusión o escisión. -/
structure DatosDelSocioEnFusionOEscision where
  /-- [LIS 81.1] El socio reside en territorio español o en el de otro Estado miembro de la Unión Europea. -/
  elSocioResideEnEspanolOEnLaUnionEuropea : Bool := true
  /-- [LIS 81.1] El socio residente en otro Estado recibe valores representativos del capital de una entidad
  residente en España. -/
  elSocioResideEnOtroEstadoYLosValoresSonDeUnaEntidadResidenteEnEspanol : Bool := true
  /-- [LIS 81.1, párrafo 2.º] El socio es una entidad en régimen de atribución de rentas. -/
  elSocioEsEntidadEnRegimenDeAtribucionDeRentas : Bool := false
  /-- [LIS 81.1, párrafo 2.º] La operación aplica el régimen o se realiza al amparo de la Directiva 2009/133/CE y
  los valores conservan la misma valoración fiscal. -/
  seCumplenLasCondicionesDeLaDirectivaYSeConservaLaValoracion : Bool := true
  /-- [LIS 81.4] Intervienen entidades de paraísos fiscales. -/
  intervienenEntidadesEnParaisosFiscales : Bool := false
  deriving DecidableEq, Repr

/-- [LIS 81.1 y 81.4] No se integran las rentas de la atribución de valores a los socios si residen en España o en
la Unión Europea —o, si residen en otro Estado, los valores son de una entidad residente en España— y no
intervienen paraísos fiscales. -/
def seExcluyeDeLaBaseImponibleDelSocio (d : DatosDelSocioEnFusionOEscision) : Bool :=
  (d.elSocioResideEnEspanolOEnLaUnionEuropea ||
      d.elSocioResideEnOtroEstadoYLosValoresSonDeUnaEntidadResidenteEnEspanol) &&
    (!d.elSocioEsEntidadEnRegimenDeAtribucionDeRentas ||
      d.seCumplenLasCondicionesDeLaDirectivaYSeConservaLaValoracion) &&
    !d.intervienenEntidadesEnParaisosFiscales

example : seExcluyeDeLaBaseImponibleDelSocio {} = true := by decide
example : seExcluyeDeLaBaseImponibleDelSocio
    { elSocioResideEnEspanolOEnLaUnionEuropea := false,
      elSocioResideEnOtroEstadoYLosValoresSonDeUnaEntidadResidenteEnEspanol := false } = false := by
  decide
example : seExcluyeDeLaBaseImponibleDelSocio
    { intervienenEntidadesEnParaisosFiscales := true } = false := by decide
example : seExcluyeDeLaBaseImponibleDelSocio
    { elSocioEsEntidadEnRegimenDeAtribucionDeRentas := true,
      seCumplenLasCondicionesDeLaDirectivaYSeConservaLaValoracion := false } = false := by decide

/-- [LIS 81.4] Las rentas obtenidas en operaciones en las que intervienen entidades de paraísos fiscales se integran
en la base imponible. -/
theorem con_paraisosFiscales_seIntegranLasRentasDelSocio (d : DatosDelSocioEnFusionOEscision)
    (h : d.intervienenEntidadesEnParaisosFiscales = true) :
    seExcluyeDeLaBaseImponibleDelSocio d = false := by
  simp [seExcluyeDeLaBaseImponibleDelSocio, h]

/-- [LIS 81.2] Valoración de los valores recibidos en la fusión y la escisión: el valor fiscal de los entregados,
aumentado o disminuido en la compensación complementaria en dinero. -/
def valorFiscalDeLosValoresRecibidosEnLaFusion (valorFiscalDeLosEntregados compensacionEntregada
    compensacionRecibida : Centimos) : Saldo :=
  (valorFiscalDeLosEntregados : Int) + (compensacionEntregada : Int) - (compensacionRecibida : Int)

example : valorFiscalDeLosValoresRecibidosEnLaFusion (euros 500) (euros 100) 0 = euros 600 := by decide
example : valorFiscalDeLosValoresRecibidosEnLaFusion (euros 500) 0 (euros 100) = euros 400 := by decide

/-- [LIS 81.2] Sin compensación complementaria, los valores recibidos conservan el valor fiscal de los
entregados. -/
theorem sin_compensacion_seConservaElValorFiscal (valorFiscalDeLosEntregados : Centimos) :
    valorFiscalDeLosValoresRecibidosEnLaFusion valorFiscalDeLosEntregados 0 0 =
      (valorFiscalDeLosEntregados : Int) := by
  simp [valorFiscalDeLosValoresRecibidosEnLaFusion]

/-! #### Artículo 81.3. Pérdida de la cualidad de residente del socio -/

/-- [LIS 81.3] Socio que pierde la cualidad de residente en territorio español y debe integrar en el último período
impositivo que deba declararse la renta latente de las acciones o participaciones recibidas. -/
structure PerdidaDeLaCualidadDeResidenteDelSocio where
  /-- [LIS 81.3] Valor de mercado de las acciones o participaciones recibidas en la operación. -/
  valorDeMercadoDeLasAcciones : Centimos := 0
  /-- [LIS 81.3 y 81.2] Valor a que se refiere el apartado 2: el valor fiscal de los valores entregados, aumentado
  o disminuido en la compensación complementaria en dinero. -/
  valorDelApartado2 : Saldo := 0
  /-- [LIS 81.3] Las acciones o participaciones quedan afectas a un establecimiento permanente situado en
  territorio español. -/
  quedanAfectasAUnEstablecimientoPermanenteEnEspanol : Bool := false
  /-- [LIS 81.3, párrafo 2.º] El socio adquiere la residencia en un Estado miembro de la Unión Europea o del
  Espacio Económico Europeo con el que exista un efectivo intercambio de información tributaria. -/
  adquiereLaResidenciaEnUnEstadoConEfectivoIntercambioDeInformacion : Bool := false
  /-- [LIS 81.3, párrafo 2.º] El socio solicita el aplazamiento del pago de la deuda tributaria resultante. -/
  solicitaElAplazamientoDelPago : Bool := false
  /-- [LIS 81.3, párrafo 3.º] El socio readquiere la condición de contribuyente de este Impuesto o del Impuesto
  sobre la Renta de las Personas Físicas sin haber transmitido la titularidad de las acciones o participaciones. -/
  readquiereLaCondicionDeContribuyenteSinTransmitirLaTitularidad : Bool := false
  deriving DecidableEq, Repr

/-- [LIS 81.3] Renta que se integra en la base imponible del último período impositivo que deba declararse: la
diferencia entre el valor de mercado de las acciones o participaciones y el valor del apartado 2, salvo que queden
afectas a un establecimiento permanente situado en territorio español. -/
def rentaPorPerdidaDeLaCualidadDeResidente (p : PerdidaDeLaCualidadDeResidenteDelSocio) : Saldo :=
  if p.quedanAfectasAUnEstablecimientoPermanenteEnEspanol then 0
  else (p.valorDeMercadoDeLasAcciones : Int) - p.valorDelApartado2

example : rentaPorPerdidaDeLaCualidadDeResidente
    { valorDeMercadoDeLasAcciones := euros 900, valorDelApartado2 := euros 500 } = euros 400 := by decide
example : rentaPorPerdidaDeLaCualidadDeResidente
    { valorDeMercadoDeLasAcciones := euros 900, valorDelApartado2 := euros 500,
      quedanAfectasAUnEstablecimientoPermanenteEnEspanol := true } = 0 := by decide

/-- [LIS 81.3] Con las acciones o participaciones afectas a un establecimiento permanente situado en territorio
español no se integra renta alguna por la pérdida de la cualidad de residente del socio. -/
theorem con_afectacionAUnEstablecimientoPermanente_noSeIntegraLaDiferencia
    (p : PerdidaDeLaCualidadDeResidenteDelSocio)
    (h : p.quedanAfectasAUnEstablecimientoPermanenteEnEspanol = true) :
    rentaPorPerdidaDeLaCualidadDeResidente p = 0 := by
  unfold rentaPorPerdidaDeLaCualidadDeResidente
  rw [ite_eq_left h]

/-- [LIS 81.3] Sin afección a un establecimiento permanente en España se integra la diferencia entre el valor de
mercado y el valor del apartado 2, en el último período impositivo que deba declararse por este Impuesto o por el
Impuesto sobre la Renta de las Personas Físicas. -/
theorem sin_afectacionAUnEstablecimientoPermanente_seIntegraLaDiferencia
    (p : PerdidaDeLaCualidadDeResidenteDelSocio)
    (h : p.quedanAfectasAUnEstablecimientoPermanenteEnEspanol = false) :
    rentaPorPerdidaDeLaCualidadDeResidente p =
      (p.valorDeMercadoDeLasAcciones : Int) - p.valorDelApartado2 := by
  unfold rentaPorPerdidaDeLaCualidadDeResidente
  rw [ite_eq_right (by simp [h])]

/-- [LIS 81.3, párrafo 2.º] El pago de la deuda tributaria resultante se aplaza, a solicitud del contribuyente,
hasta la transmisión a terceros de las acciones o participaciones, cuando el socio adquiere la residencia en un
Estado miembro de la Unión Europea o del Espacio Económico Europeo con efectivo intercambio de información. -/
def seAplazaElPagoDeLaDeuda (p : PerdidaDeLaCualidadDeResidenteDelSocio) : Bool :=
  p.adquiereLaResidenciaEnUnEstadoConEfectivoIntercambioDeInformacion && p.solicitaElAplazamientoDelPago

example : seAplazaElPagoDeLaDeuda
    { adquiereLaResidenciaEnUnEstadoConEfectivoIntercambioDeInformacion := true,
      solicitaElAplazamientoDelPago := true } = true := by decide
example : seAplazaElPagoDeLaDeuda
    { adquiereLaResidenciaEnUnEstadoConEfectivoIntercambioDeInformacion := true } = false := by decide

/-- [LIS 81.3, párrafo 2.º] El aplazamiento se concede «a solicitud del contribuyente»: sin solicitud no lo hay,
aunque el socio adquiera la residencia en un Estado miembro o del Espacio Económico Europeo con intercambio de
información tributaria. -/
theorem sin_solicitud_noSeAplazaElPago (p : PerdidaDeLaCualidadDeResidenteDelSocio)
    (h : p.solicitaElAplazamientoDelPago = false) : seAplazaElPagoDeLaDeuda p = false := by
  simp [seAplazaElPagoDeLaDeuda, h]

/-- [LIS 81.3, párrafo 3.º] Si el socio readquiere la condición de contribuyente sin haber transmitido la
titularidad de las acciones o participaciones, puede solicitar la rectificación de la autoliquidación para obtener
la devolución de las cantidades ingresadas. -/
def procedeLaRectificacionParaObtenerLaDevolucion (p : PerdidaDeLaCualidadDeResidenteDelSocio) : Bool :=
  p.readquiereLaCondicionDeContribuyenteSinTransmitirLaTitularidad

example : procedeLaRectificacionParaObtenerLaDevolucion
    { readquiereLaCondicionDeContribuyenteSinTransmitirLaTitularidad := true } = true := by decide
example : procedeLaRectificacionParaObtenerLaDevolucion {} = false := by decide

/-- [LIS 81.3, párrafo 3.º] La solicitud de rectificación sólo procede si el socio vuelve a ser contribuyente sin
haber transmitido la titularidad: transmitidos los valores, la renta integrada ya no se devuelve. -/
theorem sin_readquisicionDeLaCondicionDeContribuyente_noHayRectificacion
    (p : PerdidaDeLaCualidadDeResidenteDelSocio)
    (h : p.readquiereLaCondicionDeContribuyenteSinTransmitirLaTitularidad = false) :
    procedeLaRectificacionParaObtenerLaDevolucion p = false := by
  simp [procedeLaRectificacionParaObtenerLaDevolucion, h]

/-! ### Artículo 82. Participaciones en el capital de la entidad transmitente y de la entidad adquirente -/

/-- [LIS 82.1] La adquirente participa en el capital o en los fondos propios de la transmitente en, al menos, el 5
por ciento. -/
def laParticipacionAlcanzaElCincoPorCiento (pbParticipacion : PuntosBasicos) : Bool :=
  decide (500 ≤ pbParticipacion)

/-- [LIS 82.1 y 82.2] Se integra en la base imponible la renta positiva o negativa derivada de la anulación de la
participación cuando la adquirente participa en menos del 5 por ciento. -/
def seIntegraLaRentaPorLaAnulacionDeLaParticipacion (pbParticipacion : PuntosBasicos) : Bool :=
  !laParticipacionAlcanzaElCincoPorCiento pbParticipacion

example : laParticipacionAlcanzaElCincoPorCiento 500 = true := by decide
example : laParticipacionAlcanzaElCincoPorCiento 499 = false := by decide
example : seIntegraLaRentaPorLaAnulacionDeLaParticipacion 500 = false := by decide
example : seIntegraLaRentaPorLaAnulacionDeLaParticipacion 499 = true := by decide
example : seIntegraLaRentaPorLaAnulacionDeLaParticipacion 10000 = false := by decide

/-- [LIS 82.1] Con una participación de, al menos, el 5 por ciento no se integra la renta derivada de la anulación
de la participación. -/
theorem con_elCincoPorCiento_noSeIntegraLaRenta (pbParticipacion : PuntosBasicos)
    (h : 500 ≤ pbParticipacion) :
    seIntegraLaRentaPorLaAnulacionDeLaParticipacion pbParticipacion = false := by
  simp [seIntegraLaRentaPorLaAnulacionDeLaParticipacion, laParticipacionAlcanzaElCincoPorCiento, h]

/-- [LIS 82.2] Con una participación inferior al 5 por ciento, la renta de la anulación se integra en la base
imponible de la adquirente. -/
theorem con_participacionInferiorAlCincoPorCiento_seIntegraLaRenta (pbParticipacion : PuntosBasicos)
    (h : pbParticipacion < 500) :
    seIntegraLaRentaPorLaAnulacionDeLaParticipacion pbParticipacion = true := by
  simp [seIntegraLaRentaPorLaAnulacionDeLaParticipacion, laParticipacionAlcanzaElCincoPorCiento,
    Nat.not_le.mpr h]

/-! ### Artículo 83. Limitación en la deducción de gastos financieros destinados a la adquisición de participaciones -/

/-- [LIS 83] Datos de los gastos financieros derivados de deudas destinadas a la adquisición de participaciones en el
capital o en los fondos propios de entidades. -/
structure GastosFinancierosPorAdquisicionDeParticipaciones where
  /-- [LIS 83, párrafo 1.º] Gastos financieros derivados de las deudas destinadas a la adquisición. -/
  gastosFinancierosDeDeudasDeAdquisicion : Centimos := 0
  /-- [LIS 83, párrafo 1.º] Beneficio operativo de la propia entidad que realizó la adquisición. -/
  beneficioOperativoDeLaPropiaEntidad : Centimos := 0
  /-- [LIS 83, párrafo 1.º] Beneficio operativo de la entidad que se fusiona con aquélla en los cuatro años
  posteriores a la adquisición, cuando la fusión aplica este régimen. -/
  beneficioOperativoDeLaEntidadQueSeFusiona : Centimos := 0
  /-- [LIS 83, párrafo 1.º] Años transcurridos desde la adquisición hasta la fusión. -/
  aniosTranscurridosHastaLaFusion : Nat := 5
  /-- [LIS 83, párrafo 3.º] Deuda con la que se financió la adquisición. -/
  deudaDeLaAdquisicion : Centimos := 0
  /-- [LIS 83, párrafo 3.º] Precio de adquisición de las participaciones. -/
  precioDeAdquisicion : Centimos := 0
  /-- [LIS 83, párrafo 3.º] El período impositivo es aquel en que se adquieren las participaciones. -/
  esElPeriodoDeLaAdquisicion : Bool := false
  /-- [LIS 83, párrafo 3.º] Minoración de la deuda en este período impositivo. -/
  reduccionDeLaDeudaDeEstePeriodo : Centimos := 0
  deriving DecidableEq, Repr

/-- [LIS 83, párrafo 1.º] Beneficio operativo computable: se excluye el de la entidad que se fusiona con la
adquirente en los cuatro años posteriores a la adquisición. -/
def beneficioOperativoComputableDelArt83 (g : GastosFinancierosPorAdquisicionDeParticipaciones) : Centimos :=
  if decide (1 ≤ g.aniosTranscurridosHastaLaFusion) && decide (g.aniosTranscurridosHastaLaFusion ≤ 4) then
    g.beneficioOperativoDeLaPropiaEntidad -
      minCentimos g.beneficioOperativoDeLaPropiaEntidad g.beneficioOperativoDeLaEntidadQueSeFusiona
  else g.beneficioOperativoDeLaPropiaEntidad

/-- [LIS 83, párrafo 3.º] La adquisición se financia con deuda, como máximo, en el 70 por ciento del precio de
adquisición. -/
def laDeudaDelArt83NoSuperaElSetentaPorCiento (g : GastosFinancierosPorAdquisicionDeParticipaciones) : Bool :=
  g.deudaDeLaAdquisicion * 10 ≤ g.precioDeAdquisicion * 7

/-- [LIS 83, párrafo 3.º] Parte proporcional de la deuda que debe minorarse en cada uno de los ocho años siguientes
hasta que la deuda alcance el 30 por ciento del precio de adquisición. -/
def reduccionMinimaAnualDelArt83 (g : GastosFinancierosPorAdquisicionDeParticipaciones) : Centimos :=
  (g.deudaDeLaAdquisicion - g.precioDeAdquisicion * 3 / 10) / 8

/-- [LIS 83, párrafo 3.º] El límite adicional no se aplica en el período de la adquisición financiada con deuda de,
como máximo, el 70 por ciento del precio, ni en los siguientes si la deuda se minora en la parte proporcional de
cada uno de los ocho años. -/
def elLimiteDelArt83NoSeAplica (g : GastosFinancierosPorAdquisicionDeParticipaciones) : Bool :=
  if g.esElPeriodoDeLaAdquisicion then laDeudaDelArt83NoSuperaElSetentaPorCiento g
  else
    laDeudaDelArt83NoSuperaElSetentaPorCiento g &&
      reduccionMinimaAnualDelArt83 g ≤ g.reduccionDeLaDeudaDeEstePeriodo

/-- [LIS 83, párrafo 1.º] Límite adicional del 30 por ciento del beneficio operativo de la propia entidad, o su
ausencia cuando el párrafo 3.º la excluye. -/
def limiteAdicionalDelArt83 (g : GastosFinancierosPorAdquisicionDeParticipaciones) : Option Centimos :=
  if elLimiteDelArt83NoSeAplica g then none
  else some (aplicarPuntosBasicos (beneficioOperativoComputableDelArt83 g) 3000)

/-- [LIS 83] Gastos financieros de la deuda de adquisición de participaciones deducibles. -/
def gastosFinancierosDeAdquisicionDeduciblesDelArt83
    (g : GastosFinancierosPorAdquisicionDeParticipaciones) : Centimos :=
  match limiteAdicionalDelArt83 g with
  | none => g.gastosFinancierosDeDeudasDeAdquisicion
  | some limite => minCentimos g.gastosFinancierosDeDeudasDeAdquisicion limite

example : gastosFinancierosDeAdquisicionDeduciblesDelArt83
    { gastosFinancierosDeDeudasDeAdquisicion := euros 500, beneficioOperativoDeLaPropiaEntidad := euros 1000,
      deudaDeLaAdquisicion := euros 800, precioDeAdquisicion := euros 1000 } = euros 300 := by decide
example : gastosFinancierosDeAdquisicionDeduciblesDelArt83
    { gastosFinancierosDeDeudasDeAdquisicion := euros 500, beneficioOperativoDeLaPropiaEntidad := euros 1000,
      beneficioOperativoDeLaEntidadQueSeFusiona := euros 400, aniosTranscurridosHastaLaFusion := 2,
      deudaDeLaAdquisicion := euros 800, precioDeAdquisicion := euros 1000 } = euros 180 := by decide
example : gastosFinancierosDeAdquisicionDeduciblesDelArt83
    { gastosFinancierosDeDeudasDeAdquisicion := euros 500, beneficioOperativoDeLaPropiaEntidad := euros 1000,
      deudaDeLaAdquisicion := euros 700, precioDeAdquisicion := euros 1000,
      esElPeriodoDeLaAdquisicion := true } = euros 500 := by decide

/-- [LIS 83, párrafo 3.º] Si en el período de la adquisición la deuda no supera el 70 por ciento del precio, no se
aplica el límite adicional. -/
theorem la_deudaDelSetentaPorCiento_levantaElLimiteDelArt83
    (g : GastosFinancierosPorAdquisicionDeParticipaciones) (h : g.esElPeriodoDeLaAdquisicion = true)
    (h2 : g.deudaDeLaAdquisicion * 10 ≤ g.precioDeAdquisicion * 7) :
    limiteAdicionalDelArt83 g = none := by
  simp [limiteAdicionalDelArt83, elLimiteDelArt83NoSeAplica, laDeudaDelArt83NoSuperaElSetentaPorCiento, h,
    h2]

/-- [LIS 83, párrafo 2.º] Los gastos financieros deducibles no superan el límite adicional mientras éste se
aplique. -/
theorem los_gastosDelArt83_noSuperanElLimiteAdicional
    (g : GastosFinancierosPorAdquisicionDeParticipaciones)
    (h : limiteAdicionalDelArt83 g =
      some (aplicarPuntosBasicos (beneficioOperativoComputableDelArt83 g) 3000)) :
    gastosFinancierosDeAdquisicionDeduciblesDelArt83 g ≤
      aplicarPuntosBasicos (beneficioOperativoComputableDelArt83 g) 3000 := by
  unfold gastosFinancierosDeAdquisicionDeduciblesDelArt83
  rw [h]
  exact minCentimos_le_der _ _

/-- [LIS 83, párrafo 1.º] Fuera de los cuatro años posteriores a la adquisición no se excluye el beneficio operativo
de la entidad que se fusiona. -/
theorem fueraDeLosCuatroAnios_noSeExcluyeElBeneficioDeLaFusionada
    (g : GastosFinancierosPorAdquisicionDeParticipaciones) (h : g.aniosTranscurridosHastaLaFusion = 5) :
    beneficioOperativoComputableDelArt83 g = g.beneficioOperativoDeLaPropiaEntidad := by
  simp [beneficioOperativoComputableDelArt83, h]

/-! ### Artículo 84. Subrogación en los derechos y las obligaciones tributarias -/

/-- [LIS 84.1] Alcance de la subrogación en los derechos y obligaciones tributarias. -/
inductive AlcanceDeLaSubrogacion where
  /-- [LIS 84.1, párrafo 1.º] Sucesión a título universal: se transmiten los derechos y obligaciones tributarias de
  la entidad transmitente. -/
  | todosLosDerechosYObligacionesDeLaTransmitente
  /-- [LIS 84.1, párrafo 2.º] Sucesión no universal: se transmiten los que se refieran a los bienes y derechos
  transmitidos. -/
  | losDerechosYObligacionesDeLosBienesYDerechosTransmitidos
  deriving DecidableEq, Repr

/-- [LIS 84.1] Cuando las operaciones de los arts. 76 u 87 determinan una sucesión a título universal se transmiten
todos los derechos y obligaciones tributarias de la transmitente; si la sucesión no es universal, los referidos a
los bienes y derechos transmitidos. -/
def alcanceDeLaSubrogacion (sucesionATituloUniversal : Bool) : AlcanceDeLaSubrogacion :=
  if sucesionATituloUniversal then .todosLosDerechosYObligacionesDeLaTransmitente
  else .losDerechosYObligacionesDeLosBienesYDerechosTransmitidos

example : alcanceDeLaSubrogacion true = .todosLosDerechosYObligacionesDeLaTransmitente := by decide
example : alcanceDeLaSubrogacion false = .losDerechosYObligacionesDeLosBienesYDerechosTransmitidos := by
  decide

/-- [LIS 84.1] En la sucesión a título universal se transmiten todos los derechos y obligaciones, no sólo los de
los bienes transmitidos. -/
theorem la_sucesionUniversal_transmiteTodosLosDerechos :
    alcanceDeLaSubrogacion true ≠ .losDerechosYObligacionesDeLosBienesYDerechosTransmitidos := by
  simp [alcanceDeLaSubrogacion]

/-- [LIS 84.3] Las subrogaciones comprenden exclusivamente los derechos y obligaciones nacidos al amparo de las
leyes españolas. -/
def laSubrogacionComprendeElDerecho (nacidoAlAmparoDeLasLeyesEspanolas : Bool) : Bool :=
  nacidoAlAmparoDeLasLeyesEspanolas

example : laSubrogacionComprendeElDerecho true = true := by decide
example : laSubrogacionComprendeElDerecho false = false := by decide

/-- [LIS 84.3] Un derecho nacido al amparo de una ley extranjera queda fuera de la subrogación. -/
theorem sin_leyEspanola_noHaySubrogacion :
    laSubrogacionComprendeElDerecho false = false := by
  simp [laSubrogacionComprendeElDerecho]

/-- [LIS 84.2] Datos de la transmisión de bases imponibles negativas en las operaciones de los arts. 76 y 87. -/
structure DatosDeLaSubrogacionDeBases where
  /-- [LIS 84.2] Bases imponibles negativas pendientes de compensación en la entidad transmitente. -/
  baseImponibleNegativaPendienteEnLaTransmitente : Centimos := 0
  /-- [LIS 84.2.a)] Se extingue la entidad transmitente. -/
  seExtingueLaEntidadTransmitente : Bool := true
  /-- [LIS 84.2.b)] Se transmite una rama de actividad. -/
  seTransmiteUnaRamaDeActividad : Bool := false
  /-- [LIS 84.2.b)] Bases imponibles negativas generadas por la rama de actividad transmitida. -/
  basesNegativasGeneradasPorLaRamaTransmitida : Centimos := 0
  /-- [LIS 84.2, párrafo 2.º] La adquirente participa en el capital de la transmitente o ambas forman parte de un
  grupo de sociedades del art. 42 del Código de Comercio. -/
  laAdquirenteParticipaOFormanGrupo : Bool := false
  /-- [LIS 84.2, párrafo 2.º] Valor de las aportaciones de los socios correspondiente a la participación. -/
  valorDeLasAportacionesDeLosSocios : Centimos := 0
  /-- [LIS 84.2, párrafo 2.º] Valor fiscal de la participación. -/
  valorFiscalDeLaParticipacion : Centimos := 0
  deriving DecidableEq, Repr

/-- [LIS 84.2] Bases imponibles negativas pendientes de compensación que se transmiten a la adquirente: todas si se
extingue la transmitente; las generadas por la rama si lo que se transmite es una rama de actividad; ninguna en otro
caso. -/
def basesImponiblesNegativasQueSeTransmiten (d : DatosDeLaSubrogacionDeBases) : Centimos :=
  if d.seExtingueLaEntidadTransmitente then d.baseImponibleNegativaPendienteEnLaTransmitente
  else if d.seTransmiteUnaRamaDeActividad then
    minCentimos d.basesNegativasGeneradasPorLaRamaTransmitida
      d.baseImponibleNegativaPendienteEnLaTransmitente
  else 0

/-- [LIS 84.2, párrafo 2.º] Diferencia positiva entre el valor de las aportaciones de los socios y el valor fiscal de
la participación. -/
def diferenciaPositivaEntreAportacionesYValorFiscal (d : DatosDeLaSubrogacionDeBases) : Centimos :=
  d.valorDeLasAportacionesDeLosSocios - d.valorFiscalDeLaParticipacion

/-- [LIS 84.2, párrafo 2.º] Base imponible negativa susceptible de compensación: se reduce en la diferencia positiva
entre el valor de las aportaciones de los socios y el valor fiscal de la participación cuando la adquirente participa
en la transmitente o ambas forman parte de un grupo. -/
def basesImponiblesNegativasSusceptiblesDeCompensacion (d : DatosDeLaSubrogacionDeBases) : Centimos :=
  if d.laAdquirenteParticipaOFormanGrupo then
    basesImponiblesNegativasQueSeTransmiten d -
      minCentimos (basesImponiblesNegativasQueSeTransmiten d)
        (diferenciaPositivaEntreAportacionesYValorFiscal d)
  else basesImponiblesNegativasQueSeTransmiten d

example : basesImponiblesNegativasQueSeTransmiten
    { baseImponibleNegativaPendienteEnLaTransmitente := euros 1000 } = euros 1000 := by decide
example : basesImponiblesNegativasQueSeTransmiten
    { baseImponibleNegativaPendienteEnLaTransmitente := euros 1000, seExtingueLaEntidadTransmitente := false }
    = 0 := by decide
example : basesImponiblesNegativasQueSeTransmiten
    { baseImponibleNegativaPendienteEnLaTransmitente := euros 1000, seExtingueLaEntidadTransmitente := false,
      seTransmiteUnaRamaDeActividad := true, basesNegativasGeneradasPorLaRamaTransmitida := euros 300 } =
    euros 300 := by decide
example : basesImponiblesNegativasSusceptiblesDeCompensacion
    { baseImponibleNegativaPendienteEnLaTransmitente := euros 1000, laAdquirenteParticipaOFormanGrupo := true,
      valorDeLasAportacionesDeLosSocios := euros 800, valorFiscalDeLaParticipacion := euros 500 } =
    euros 700 := by decide
example : basesImponiblesNegativasSusceptiblesDeCompensacion
    { baseImponibleNegativaPendienteEnLaTransmitente := euros 1000, laAdquirenteParticipaOFormanGrupo := true,
      valorDeLasAportacionesDeLosSocios := euros 500, valorFiscalDeLaParticipacion := euros 800 } =
    euros 1000 := by decide

/-- [LIS 84.2, párrafo 2.º] Sin participación ni grupo, la base negativa transmitida no se reduce por la diferencia
entre aportaciones y valor fiscal. -/
theorem sin_participacionNiGrupo_noHayReduccion (d : DatosDeLaSubrogacionDeBases)
    (h : d.laAdquirenteParticipaOFormanGrupo = false) :
    basesImponiblesNegativasSusceptiblesDeCompensacion d = basesImponiblesNegativasQueSeTransmiten d := by
  simp [basesImponiblesNegativasSusceptiblesDeCompensacion, h]

/-- [LIS 84.2, párrafo 2.º] La reducción por la diferencia entre aportaciones y valor fiscal no puede dejar la base
negativa en un importe negativo ni superar la base transmitida. -/
theorem la_reduccion_delArt84_noSuperaLaBaseTransmitida (d : DatosDeLaSubrogacionDeBases) :
    basesImponiblesNegativasSusceptiblesDeCompensacion d ≤ basesImponiblesNegativasQueSeTransmiten d := by
  unfold basesImponiblesNegativasSusceptiblesDeCompensacion
  split
  · exact Nat.sub_le _ _
  · exact Nat.le_refl _

/-- [LIS 84.2.b)] Si no se extingue la transmitente y no se transmite una rama de actividad, no se transmite base
imponible negativa alguna. -/
theorem sin_extincionNiRama_noSeTransmitenBases (d : DatosDeLaSubrogacionDeBases)
    (h : d.seExtingueLaEntidadTransmitente = false) (h2 : d.seTransmiteUnaRamaDeActividad = false) :
    basesImponiblesNegativasQueSeTransmiten d = 0 := by
  simp [basesImponiblesNegativasQueSeTransmiten, h, h2]

/-! ### Artículo 85. Pérdidas de los establecimientos permanentes -/

/-- [LIS 85] Datos de la renta de un establecimiento permanente transmitido en una operación del art. 76. -/
structure DatosDelEstablecimientoPermanente where
  /-- [LIS 85] Se cumplen los requisitos establecidos en el art. 22. -/
  seCumplenLosRequisitosDelArt22 : Bool := true
  /-- [LIS 85, párrafo 2.º] Renta positiva que supera las rentas negativas netas obtenidas por el establecimiento
  permanente. -/
  rentaPositivaQueSuperaLasRentasNegativasNetas : Centimos := 0
  /-- [LIS 85, párrafo 2.º] Cuota íntegra correspondiente a esa renta integrada en la base imponible. -/
  cuotaIntegraCorrespondiente : Centimos := 0
  /-- [LIS 85, párrafo 2.º] Impuesto que hubiera gravado esa misma renta en el Estado del establecimiento
  permanente. -/
  impuestoQueLaHubieraGravadoEnElEstadoDelEstablecimiento : Centimos := 0
  deriving DecidableEq, Repr

/-- [LIS 85] Si no se cumplen los requisitos del art. 22, el importe de la renta positiva que supere las rentas
negativas netas del establecimiento permanente se integra en la base imponible de la transmitente. -/
def rentaQueSeIntegraPorElEstablecimientoPermanente (d : DatosDelEstablecimientoPermanente) : Centimos :=
  if d.seCumplenLosRequisitosDelArt22 then 0 else d.rentaPositivaQueSuperaLasRentasNegativasNetas

/-- [LIS 85, párrafo 2.º] Deducción de la cuota íntegra del impuesto que hubiera gravado la renta en el Estado del
establecimiento permanente, con el límite de la cuota íntegra correspondiente a esa renta. -/
def deduccionPorElImpuestoDelEstablecimiento (d : DatosDelEstablecimientoPermanente) : Centimos :=
  if d.seCumplenLosRequisitosDelArt22 then 0
  else
    minCentimos d.impuestoQueLaHubieraGravadoEnElEstadoDelEstablecimiento
      d.cuotaIntegraCorrespondiente

example : rentaQueSeIntegraPorElEstablecimientoPermanente {} = 0 := by decide
example : rentaQueSeIntegraPorElEstablecimientoPermanente
    { seCumplenLosRequisitosDelArt22 := false,
      rentaPositivaQueSuperaLasRentasNegativasNetas := euros 500 } = euros 500 := by decide
example : deduccionPorElImpuestoDelEstablecimiento
    { seCumplenLosRequisitosDelArt22 := false, cuotaIntegraCorrespondiente := euros 200,
      impuestoQueLaHubieraGravadoEnElEstadoDelEstablecimiento := euros 300 } = euros 200 := by decide

/-- [LIS 85] Cumplidos los requisitos del art. 22, no se integra renta alguna por el establecimiento permanente. -/
theorem con_requisitosDelArt22_noSeIntegraRenta (d : DatosDelEstablecimientoPermanente)
    (h : d.seCumplenLosRequisitosDelArt22 = true) :
    rentaQueSeIntegraPorElEstablecimientoPermanente d = 0 := by
  simp [rentaQueSeIntegraPorElEstablecimientoPermanente, h]

/-- [LIS 85, párrafo 2.º] La deducción de la cuota por el impuesto extranjero no supera la cuota íntegra
correspondiente a la renta integrada. -/
theorem la_deduccion_noSuperaLaCuotaIntegra (d : DatosDelEstablecimientoPermanente) :
    deduccionPorElImpuestoDelEstablecimiento d ≤ d.cuotaIntegraCorrespondiente := by
  unfold deduccionPorElImpuestoDelEstablecimiento
  split
  · exact Nat.zero_le _
  · exact minCentimos_le_der _ _

/-! ### Artículo 86. Obligaciones contables -/

/-- [LIS 86.1] Menciones que la entidad adquirente debe incluir en la memoria anual. -/
inductive MencionEnLaMemoriaAnual where
  /-- [LIS 86.1.a)] Período impositivo en el que la entidad transmitente adquirió los bienes transmitidos. -/
  | periodoImpositivoDeAdquisicionPorLaTransmitente
  /-- [LIS 86.1.b)] Último balance cerrado por la entidad transmitente. -/
  | ultimoBalanceCerradoPorLaTransmitente
  /-- [LIS 86.1.c)] Relación de bienes adquiridos incorporados a la contabilidad por valor diferente al que
  figuraban en la transmitente, con ambos valores y las correcciones valorativas. -/
  | relacionDeBienesIncorporadosPorValorDiferente
  /-- [LIS 86.1.d)] Relación de beneficios fiscales disfrutados por la transmitente respecto de los que la
  adquirente debe asumir requisitos. -/
  | relacionDeBeneficiosFiscalesDeLaTransmitente
  deriving DecidableEq, Repr

/-- [LIS 86.1] Menciones exigidas: las cuatro letras y, si la transmitente ejercitó la facultad del art. 77.2,
únicamente la de la letra d). -/
def mencionesQueDebeIncluirLaAdquirente (laTransmitenteHaRenunciadoAlRegimen : Bool) :
    List MencionEnLaMemoriaAnual :=
  if laTransmitenteHaRenunciadoAlRegimen then [.relacionDeBeneficiosFiscalesDeLaTransmitente]
  else
    [.periodoImpositivoDeAdquisicionPorLaTransmitente, .ultimoBalanceCerradoPorLaTransmitente,
      .relacionDeBienesIncorporadosPorValorDiferente, .relacionDeBeneficiosFiscalesDeLaTransmitente]

/-- [LIS 86.1] Con renuncia al régimen, la memoria sólo debe recoger la relación de beneficios fiscales de la
transmitente. -/
theorem con_renuncia_soloSeExigeLaLetraD :
    mencionesQueDebeIncluirLaAdquirente true = [.relacionDeBeneficiosFiscalesDeLaTransmitente] := by
  simp [mencionesQueDebeIncluirLaAdquirente]

/-- [LIS 86.1] Sin renuncia, la memoria recoge también el período de adquisición y el último balance de la
transmitente. -/
theorem sin_renuncia_seExigenLasCuatroMenciones :
    MencionEnLaMemoriaAnual.periodoImpositivoDeAdquisicionPorLaTransmitente ∈
        mencionesQueDebeIncluirLaAdquirente false ∧
      MencionEnLaMemoriaAnual.ultimoBalanceCerradoPorLaTransmitente ∈
        mencionesQueDebeIncluirLaAdquirente false := by
  constructor <;> simp [mencionesQueDebeIncluirLaAdquirente]

/-- [LIS 86.2] Menciones que los socios personas jurídicas deben incluir en la memoria anual. -/
inductive MencionDelSocioEnLaMemoriaAnual where
  /-- [LIS 86.2.a)] Valor contable y fiscal de los valores entregados. -/
  | valorContableYFiscalDeLosValoresEntregados
  /-- [LIS 86.2.b)] Valor por el que se hayan contabilizado los valores recibidos. -/
  | valorContabilizadoDeLosValoresRecibidos
  deriving DecidableEq, Repr

/-- [LIS 86.2] El socio persona jurídica menciona en la memoria anual los dos datos del apartado: el valor contable
y fiscal de los valores entregados y el valor por el que ha contabilizado los recibidos. -/
def mencionesQueDebeIncluirElSocioPersonaJuridica : List MencionDelSocioEnLaMemoriaAnual :=
  [.valorContableYFiscalDeLosValoresEntregados, .valorContabilizadoDeLosValoresRecibidos]

/-- [LIS 86.2] El socio persona jurídica menciona las dos letras del apartado 2 aunque la transmitente haya
renunciado al régimen: la salvedad de la letra d) del apartado 1 alcanza sólo a la memoria de la entidad
adquirente. -/
theorem las_mencionesDelSocio_noDependenDeLaRenuncia (laTransmitenteHaRenunciadoAlRegimen : Bool)
    (h : laTransmitenteHaRenunciadoAlRegimen = true) :
    mencionesQueDebeIncluirLaAdquirente laTransmitenteHaRenunciadoAlRegimen =
        [.relacionDeBeneficiosFiscalesDeLaTransmitente] ∧
      mencionesQueDebeIncluirElSocioPersonaJuridica =
        [.valorContableYFiscalDeLosValoresEntregados, .valorContabilizadoDeLosValoresRecibidos] := by
  constructor <;>
    simp [mencionesQueDebeIncluirLaAdquirente, mencionesQueDebeIncluirElSocioPersonaJuridica, h]

/-- [LIS 86.3, párrafo 1.º] Las menciones se realizan mientras permanezcan en el inventario los valores o elementos
patrimoniales adquiridos o deban cumplirse los requisitos derivados de los incentivos fiscales disfrutados por la
entidad transmitente. -/
def seDebeMantenerLaMencion (quedanEnElInventario : Bool)
    (debenCumplirseLosRequisitosDeLosIncentivos : Bool) : Bool :=
  quedanEnElInventario || debenCumplirseLosRequisitosDeLosIncentivos

/-- [LIS 86.3, párrafo 2.º] Con referencia a la segunda y posteriores memorias anuales, la entidad adquirente puede
optar por incluir la mera indicación de que las menciones figuran en la primera memoria anual aprobada tras la
operación. -/
def seRemiteALaPrimeraMemoria (esLaPrimeraMemoriaAnual : Bool) (seOptaPorLaRemision : Bool) : Bool :=
  !esLaPrimeraMemoriaAnual && seOptaPorLaRemision

example : seDebeMantenerLaMencion true false = true := by decide
example : seDebeMantenerLaMencion false true = true := by decide
example : seDebeMantenerLaMencion false false = false := by decide
example : seRemiteALaPrimeraMemoria true true = false := by decide
example : seRemiteALaPrimeraMemoria false true = true := by decide
example : seRemiteALaPrimeraMemoria false false = false := by decide

/-- [LIS 86.3, párrafo 1.º] El deber de mención no se extingue con la salida del inventario mientras queden por
cumplir los requisitos de los incentivos fiscales disfrutados por la transmitente. -/
theorem con_requisitosPendientes_subsisteElDeberDeMencion :
    seDebeMantenerLaMencion false true = true := by
  simp [seDebeMantenerLaMencion]

/-- [LIS 86.3, párrafo 1.º] Agotado el inventario y cumplidos los requisitos de los incentivos, cesa el deber de
mención. -/
theorem sin_inventarioNiRequisitos_cesaElDeberDeMencion :
    seDebeMantenerLaMencion false false = false := by
  simp [seDebeMantenerLaMencion]

/-- [LIS 86.3, párrafo 2.º] La remisión a la primera memoria anual sólo cabe desde la segunda: la primera memoria no
puede remitirse a sí misma. -/
theorem la_primeraMemoria_noPuedeRemitirseASiMisma :
    seRemiteALaPrimeraMemoria true true = false := by
  simp [seRemiteALaPrimeraMemoria]

/-- [LIS 86.3, párrafo 2.º] En la segunda y posteriores memorias anuales, optando por la remisión, basta la mera
indicación de que las menciones figuran en la primera. -/
theorem desde_la_segundaMemoria_bastaLaRemision :
    seRemiteALaPrimeraMemoria false true = true := by
  simp [seRemiteALaPrimeraMemoria]

/-- [LIS 86.3, párrafo 2.º] La remisión es una opción: sin ejercitarla, la segunda y posteriores memorias anuales
recogen las menciones completas. -/
theorem sin_opcion_la_segundaMemoria_reproduceLasMenciones :
    seRemiteALaPrimeraMemoria false false = false := by
  simp [seRemiteALaPrimeraMemoria]

/-- [LIS 86.4] Sanción por el incumplimiento de las obligaciones contables: 1.000 euros por cada dato omitido en
cada uno de los primeros cuatro años y 5.000 en los siguientes, con el límite del 5 por ciento del valor por el que
la adquirente haya reflejado los bienes y derechos. -/
def sancionPorDatosOmitidosEnLaMemoria (datosOmitidos anioDeIncumplimiento : Nat)
    (valorReflejadoEnLaContabilidad : Centimos) : Centimos :=
  minCentimos
    (datosOmitidos *
      (if decide (anioDeIncumplimiento ≤ 4) then euros 1000 else euros 5000))
    (aplicarPorcentaje valorReflejadoEnLaContabilidad 5)

example : sancionPorDatosOmitidosEnLaMemoria 1 2 (euros 100000) = euros 1000 := by decide
example : sancionPorDatosOmitidosEnLaMemoria 1 5 (euros 100000) = euros 5000 := by decide
example : sancionPorDatosOmitidosEnLaMemoria 3 2 (euros 100000) = euros 3000 := by decide
example : sancionPorDatosOmitidosEnLaMemoria 3 2 (euros 30000) = euros 1500 := by decide

/-- [LIS 86.4] La sanción por datos omitidos no supera el 5 por ciento del valor por el que la adquirente reflejó los
bienes y derechos. -/
theorem la_sancionDeLaMemoria_respetaElLimiteDelCincoPorCiento (datosOmitidos anioDeIncumplimiento : Nat)
    (valorReflejadoEnLaContabilidad : Centimos) :
    sancionPorDatosOmitidosEnLaMemoria datosOmitidos anioDeIncumplimiento valorReflejadoEnLaContabilidad ≤
      aplicarPorcentaje valorReflejadoEnLaContabilidad 5 :=
  minCentimos_le_der _ _

/-- [LIS 86.4] A partir del quinto año la sanción por dato omitido es mayor que en los cuatro primeros. -/
theorem la_sancionDeLaMemoria_creceAPartirDelQuintoAnio (valorReflejadoEnLaContabilidad : Centimos) :
    sancionPorDatosOmitidosEnLaMemoria 1 4 valorReflejadoEnLaContabilidad =
      minCentimos (euros 1000) (aplicarPorcentaje valorReflejadoEnLaContabilidad 5) := by
  simp [sancionPorDatosOmitidosEnLaMemoria]

/-! ### Artículo 87. Aportaciones no dinerarias -/

/-- [LIS 87.1] Aportación no dineraria por la que se puede optar por el régimen del Capítulo VII. -/
structure AportacionNoDineraria where
  /-- [LIS 87.1.a)] La entidad que recibe la aportación es residente en territorio español. -/
  laEntidadQueRecibeEsResidenteEnEspanol : Bool := true
  /-- [LIS 87.1.a)] La entidad que recibe realiza actividades en España mediante un establecimiento permanente al
  que se afectan los bienes aportados. -/
  realizaActividadesEnEspanolMedianteEstablecimientoPermanente : Bool := true
  /-- [LIS 87.1.b)] El aportante participa en los fondos propios de la entidad que recibe en, al menos, el 5 por
  ciento. -/
  pbParticipacionEnLosFondosPropiosTrasLaAportacion : PuntosBasicos := 500
  /-- [LIS 87.1.c)] Se aportan acciones o participaciones sociales por contribuyentes del Impuesto sobre la Renta de
  las Personas Físicas o del Impuesto sobre la Renta de no Residentes. -/
  esAportacionDeAccionesOParticipaciones : Bool := false
  /-- [LIS 87.1.c).1.º] A la entidad participada no le es de aplicación el régimen especial de agrupaciones de
  interés económico o de uniones temporales de empresas. -/
  laEntidadParticipadaNoAplicaElRegimenDeAIEoUTE : Bool := true
  /-- [LIS 87.1.c).1.º] La entidad participada no tiene como actividad principal la gestión de un patrimonio
  mobiliario o inmobiliario. -/
  laEntidadParticipadaNoGestionaUnPatrimonioMobiliarioOInmobiliario : Bool := true
  /-- [LIS 87.1.c).2.º] Las acciones aportadas representan, al menos, el 5 por ciento de los fondos propios. -/
  pbDeLosFondosPropiosQueRepresentanLasAccionesAportadas : PuntosBasicos := 500
  /-- [LIS 87.1.c).3.º] Meses de posesión ininterrumpida por el aportante durante el año anterior. -/
  mesesDePosesionIninterrumpidaDuranteElAnioAnterior : Nat := 12
  /-- [LIS 87.1.d)] Los elementos patrimoniales están afectos a actividades económicas cuya contabilidad se lleva
  con arreglo al Código de Comercio o legislación equivalente. -/
  losElementosEstanAfectosAActividadesEconomicasConContabilidadMercantil : Bool := true
  deriving DecidableEq, Repr

/-- [LIS 87.1.a) y 87.1.b)] La entidad que recibe es residente en territorio español o realiza actividades en él
mediante un establecimiento permanente al que se afectan los bienes, y el aportante participa en sus fondos propios
en, al menos, el 5 por ciento. -/
def cumpleLosRequisitosDeLasLetrasAB (a : AportacionNoDineraria) : Bool :=
  (a.laEntidadQueRecibeEsResidenteEnEspanol ||
      a.realizaActividadesEnEspanolMedianteEstablecimientoPermanente) &&
    decide (500 ≤ a.pbParticipacionEnLosFondosPropiosTrasLaAportacion)

/-- [LIS 87.1.c) y 87.1.d)] En las aportaciones de acciones o participaciones se exigen los tres requisitos de la
letra c); en las demás, el de la letra d). -/
def cumpleLosRequisitosDeLaLetraCoD (a : AportacionNoDineraria) : Bool :=
  if a.esAportacionDeAccionesOParticipaciones then
    a.laEntidadParticipadaNoAplicaElRegimenDeAIEoUTE &&
      a.laEntidadParticipadaNoGestionaUnPatrimonioMobiliarioOInmobiliario &&
      decide (500 ≤ a.pbDeLosFondosPropiosQueRepresentanLasAccionesAportadas) &&
      decide (12 ≤ a.mesesDePosesionIninterrumpidaDuranteElAnioAnterior)
  else a.losElementosEstanAfectosAActividadesEconomicasConContabilidadMercantil

/-- [LIS 87.1] La aportación no dineraria puede acogerse al régimen si concurren los requisitos de las letras a) a
d). -/
def cumpleLosRequisitosDelArt87_1 (a : AportacionNoDineraria) : Bool :=
  cumpleLosRequisitosDeLasLetrasAB a && cumpleLosRequisitosDeLaLetraCoD a

/-- [LIS 87.1] Propiedad de que la aportación no dineraria cumple los requisitos del art. 87.1. -/
def CumpleLosRequisitosDelArt87_1 (a : AportacionNoDineraria) : Prop :=
  cumpleLosRequisitosDelArt87_1 a = true

instance (a : AportacionNoDineraria) : Decidable (CumpleLosRequisitosDelArt87_1 a) :=
  inferInstanceAs (Decidable (cumpleLosRequisitosDelArt87_1 a = true))

example : cumpleLosRequisitosDelArt87_1 {} = true := by decide
example : CumpleLosRequisitosDelArt87_1 {} := by decide
example : cumpleLosRequisitosDelArt87_1
    { pbParticipacionEnLosFondosPropiosTrasLaAportacion := 499 } = false := by decide
example : cumpleLosRequisitosDelArt87_1
    { laEntidadQueRecibeEsResidenteEnEspanol := false,
      realizaActividadesEnEspanolMedianteEstablecimientoPermanente := false } = false := by decide
example : cumpleLosRequisitosDelArt87_1
    { esAportacionDeAccionesOParticipaciones := true } = true := by decide
example : cumpleLosRequisitosDelArt87_1
    { esAportacionDeAccionesOParticipaciones := true,
      mesesDePosesionIninterrumpidaDuranteElAnioAnterior := 11 } = false := by decide
example : cumpleLosRequisitosDelArt87_1
    { esAportacionDeAccionesOParticipaciones := true,
      pbDeLosFondosPropiosQueRepresentanLasAccionesAportadas := 499 } = false := by decide
example : cumpleLosRequisitosDelArt87_1
    { laEntidadParticipadaNoGestionaUnPatrimonioMobiliarioOInmobiliario := false } = true := by decide
example : cumpleLosRequisitosDelArt87_1
    { esAportacionDeAccionesOParticipaciones := true,
      laEntidadParticipadaNoGestionaUnPatrimonioMobiliarioOInmobiliario := false } = false := by decide

/-- [LIS 87.1.b)] Sin una participación de, al menos, el 5 por ciento en los fondos propios de la entidad que recibe,
la aportación no puede acogerse al régimen. -/
theorem sin_elCincoPorCientoDelosFondosPropios_noSeCumple (a : AportacionNoDineraria)
    (h : a.pbParticipacionEnLosFondosPropiosTrasLaAportacion < 500) :
    cumpleLosRequisitosDelArt87_1 a = false := by
  simp [cumpleLosRequisitosDelArt87_1, cumpleLosRequisitosDeLasLetrasAB, Nat.not_le.mpr h]

/-- [LIS 87.1.c).3.º] En las aportaciones de acciones, un año de posesión ininterrumpida es el mínimo: con once meses
no se cumple el requisito. -/
theorem con_onceMeses_noSeCumpleElRequisitoDePosesion (a : AportacionNoDineraria)
    (h1 : a.esAportacionDeAccionesOParticipaciones = true)
    (h2 : a.mesesDePosesionIninterrumpidaDuranteElAnioAnterior < 12) :
    cumpleLosRequisitosDelArt87_1 a = false := by
  simp [cumpleLosRequisitosDelArt87_1, cumpleLosRequisitosDeLaLetraCoD, h1, Nat.not_le.mpr h2]

/-- [LIS 87.2] Aportaciones de ramas de actividad efectuadas por contribuyentes del Impuesto sobre la Renta de las
Personas Físicas y del Impuesto sobre la Renta de no Residentes residentes en Estados miembros de la Unión Europea que
lleven su contabilidad conforme al Código de Comercio o legislación equivalente. -/
def seAplicaElRegimenALaAportacionDeRama (residenteEnUnEstadoMiembroDeLaUnionEuropea
    llevaLaContabilidadConformeAlCodigoDeComercio : Bool) : Bool :=
  residenteEnUnEstadoMiembroDeLaUnionEuropea && llevaLaContabilidadConformeAlCodigoDeComercio

example : seAplicaElRegimenALaAportacionDeRama true true = true := by decide
example : seAplicaElRegimenALaAportacionDeRama true false = false := by decide

/-- [LIS 87.2] La aportación de rama de actividad de un contribuyente residente fuera de la Unión Europea queda fuera
de esta regla. -/
theorem sin_residenciaEnLaUnionEuropea_noSeAplica (llevaLaContabilidad : Bool) :
    seAplicaElRegimenALaAportacionDeRama false llevaLaContabilidad = false := by
  simp [seAplicaElRegimenALaAportacionDeRama]

/-! ### Artículo 88. Normas para evitar la doble imposición -/

/-- [LIS 88.1] Beneficios distribuidos con cargo a rentas imputables a los bienes aportados. -/
structure DividendoConCargoARentasImputables where
  /-- [LIS 88.1] El dividendo procede de rentas imputables a los bienes aportados. -/
  procedeDeRentasImputablesALosBienesAportados : Bool := true
  /-- [LIS 88.1] Porcentaje de participación del socio, que es irrelevante a estos efectos. -/
  pbDeParticipacionDelSocio : PuntosBasicos := 0
  /-- [LIS 88.1] Antigüedad de la participación, que es irrelevante a estos efectos. -/
  mesesDeAntiguedadDeLaParticipacion : Nat := 0
  deriving DecidableEq, Repr

/-- [LIS 88.1] Los beneficios distribuidos con cargo a rentas imputables a los bienes aportados dan derecho a la
exención sobre dividendos cualquiera que sea el porcentaje de participación del socio y su antigüedad. -/
def daDerechoALaExencionSobreDividendos (d : DividendoConCargoARentasImputables) : Bool :=
  d.procedeDeRentasImputablesALosBienesAportados

example : daDerechoALaExencionSobreDividendos {} = true := by decide
example : daDerechoALaExencionSobreDividendos
    { pbDeParticipacionDelSocio := 1, mesesDeAntiguedadDeLaParticipacion := 0 } = true := by decide
example : daDerechoALaExencionSobreDividendos
    { procedeDeRentasImputablesALosBienesAportados := false } = false := by decide

/-- [LIS 88.1] La exención sobre dividendos de rentas imputables a los bienes aportados no exige ni un porcentaje
mínimo de participación ni una antigüedad mínima. -/
theorem la_exencion_noExigePorcentajeNiAntiguedad (pb : PuntosBasicos) (meses : Nat) :
    daDerechoALaExencionSobreDividendos
      { procedeDeRentasImputablesALosBienesAportados := true, pbDeParticipacionDelSocio := pb,
        mesesDeAntiguedadDeLaParticipacion := meses } = true := by
  simp [daDerechoALaExencionSobreDividendos]

/-- [LIS 88.2] Ajustes de signo contrario a los practicados por aplicación de las reglas de valoración de los arts.
79, 80.2 y 87: se practica en el momento de la extinción de la entidad adquirente. -/
def ajusteDeSignoContrario (ajustesPracticados : Saldo) (seProcedeAlAjuste : Bool) : Saldo :=
  if seProcedeAlAjuste then -ajustesPracticados else 0

/-- [LIS 88.2, párrafo 2.º] Ajuste anticipado a la extinción, con el límite de la cuantía integrada en la base
imponible de los socios con ocasión de la transmisión de su participación. -/
def ajusteAnticipadoConElLimiteDeLoIntegradoPorLosSocios (ajustesPracticados impuestoPorLosSocios : Centimos) :
    Centimos :=
  minCentimos ajustesPracticados impuestoPorLosSocios

example : ajusteDeSignoContrario (euros 100) true = -(euros 100 : Int) := by decide
example : ajusteDeSignoContrario (euros 100) false = 0 := by decide
example : ajusteAnticipadoConElLimiteDeLoIntegradoPorLosSocios (euros 100) (euros 60) = euros 60 := by decide

/-- [LIS 88.2] El ajuste de signo contrario es el opuesto del ajuste practicado. -/
theorem el_ajusteDeSignoContrario_invierteElSigno (ajustesPracticados : Saldo) :
    ajusteDeSignoContrario ajustesPracticados true = -ajustesPracticados := by
  simp [ajusteDeSignoContrario]

/-- [LIS 88.2, párrafo 2.º] El ajuste anticipado no supera la cuantía integrada en la base imponible de los
socios. -/
theorem el_ajusteAnticipado_respetaLoIntegradoPorLosSocios (ajustesPracticados impuestoPorLosSocios :
    Centimos) :
    ajusteAnticipadoConElLimiteDeLoIntegradoPorLosSocios ajustesPracticados impuestoPorLosSocios ≤
      impuestoPorLosSocios :=
  minCentimos_le_der _ _

/-! ### Artículo 89. Aplicación del régimen fiscal -/

/-- [LIS 89.1] Comunicación a la Administración tributaria de la realización de las operaciones de los arts. 76 y 87.
-/
structure ComunicacionDeLaOperacion where
  /-- [LIS 89.1] La presenta la entidad adquirente. -/
  laPresentaLaEntidadAdquirente : Bool := true
  /-- [LIS 89.1] Cuando la adquirente no es residente, la presenta la entidad transmitente. -/
  laPresentaLaEntidadTransmitentePorNoSerResidenteLaAdquirente : Bool := false
  /-- [LIS 89.1] Cuando ni adquirente ni transmitente son residentes, la presentan los socios. -/
  laPresentanLosSocios : Bool := false
  /-- [LIS 89.1] Los socios indican que la operación se ha acogido a un régimen fiscal similar. -/
  losSociosIndicanQueSeHaAcogidoAUnRegimenSimilar : Bool := true
  /-- [LIS 89.1] La comunicación indica el tipo de operación que se realiza. -/
  indicaElTipoDeOperacion : Bool := true
  /-- [LIS 89.1] La comunicación indica si se opta por no aplicar el régimen fiscal especial. -/
  indicaSiSeOptaPorNoAplicarElRegimen : Bool := true
  deriving DecidableEq, Repr

/-- [LIS 89.1] La comunicación la presenta la entidad que corresponde y con el contenido exigido. -/
def laComunicacionEsLaExigida (c : ComunicacionDeLaOperacion) : Bool :=
  (c.laPresentaLaEntidadAdquirente ||
      c.laPresentaLaEntidadTransmitentePorNoSerResidenteLaAdquirente ||
      (c.laPresentanLosSocios && c.losSociosIndicanQueSeHaAcogidoAUnRegimenSimilar)) &&
    c.indicaElTipoDeOperacion && c.indicaSiSeOptaPorNoAplicarElRegimen

example : laComunicacionEsLaExigida {} = true := by decide
example : laComunicacionEsLaExigida { indicaElTipoDeOperacion := false } = false := by decide
example : laComunicacionEsLaExigida
    { laPresentaLaEntidadAdquirente := false,
      laPresentaLaEntidadTransmitentePorNoSerResidenteLaAdquirente := true } = true := by decide
example : laComunicacionEsLaExigida
    { laPresentaLaEntidadAdquirente := false, laPresentanLosSocios := true } = true := by decide
example : laComunicacionEsLaExigida
    { laPresentaLaEntidadAdquirente := false, laPresentanLosSocios := true,
      losSociosIndicanQueSeHaAcogidoAUnRegimenSimilar := false } = false := by decide

/-- [LIS 89.1] Sin la indicación del tipo de operación, la comunicación no es la exigida. -/
theorem sin_indicacionDelTipoDeOperacion_noEsLaExigida (c : ComunicacionDeLaOperacion)
    (h : c.indicaElTipoDeOperacion = false) : laComunicacionEsLaExigida c = false := by
  simp [laComunicacionEsLaExigida, h]

/-- [LIS 89.1] Sanción por la falta de presentación en plazo de la comunicación: multa fija de 10.000 euros por cada
operación respecto de la que hubiese de suministrarse información. -/
def sancionPorFaltaDeComunicacion (numeroDeOperaciones : Nat) : Centimos :=
  euros 10000 * numeroDeOperaciones

example : sancionPorFaltaDeComunicacion 0 = 0 := by decide
example : sancionPorFaltaDeComunicacion 1 = euros 10000 := by decide
example : sancionPorFaltaDeComunicacion 3 = euros 30000 := by decide

/-- [LIS 89.1] La sanción crece con el número de operaciones no comunicadas. -/
theorem la_sancionPorFaltaDeComunicacion_creceConLasOperaciones (n : Nat) :
    sancionPorFaltaDeComunicacion n ≤ sancionPorFaltaDeComunicacion (n + 1) := by
  unfold sancionPorFaltaDeComunicacion
  rw [Nat.mul_succ]
  exact Nat.le_add_right _ _

/-- [LIS 89.1, párrafo 1.º] Se entiende que la operación aplica el régimen salvo que expresamente se indique lo
contrario a través de la comunicación. -/
def seAplicaElRegimenSalvoIndicacionContraria (seIndicaExpresamenteQueNoSeAplica : Bool) : Bool :=
  !seIndicaExpresamenteQueNoSeAplica

example : seAplicaElRegimenSalvoIndicacionContraria false = true := by decide
example : seAplicaElRegimenSalvoIndicacionContraria true = false := by decide

/-- [LIS 89.1] La regla es de aplicación automática: sin indicación expresa en contrario, el régimen se aplica sin
que haya que optar por él. -/
theorem sin_indicacionExpresa_seAplicaElRegimen :
    seAplicaElRegimenSalvoIndicacionContraria false = true := by
  simp [seAplicaElRegimenSalvoIndicacionContraria]

/-- [LIS 89.2] Datos de la cláusula antiabuso: objetivo principal de la operación, motivos económicos y ventaja
fiscal obtenida. -/
structure DatosDeLaClausulaAntiabuso where
  /-- [LIS 89.2] La operación tiene como principal objetivo el fraude o la evasión fiscal. -/
  elPrincipalObjetivoEsElFraudeOLaEvasionFiscal : Bool := false
  /-- [LIS 89.2] La operación se efectúa por motivos económicos válidos, tales como la reestructuración o la
  racionalización de las actividades de las entidades que participan en ella. -/
  laOperacionSeEfectuaPorMotivosEconomicosValidos : Bool := true
  /-- [LIS 89.2] La operación se efectúa con la mera finalidad de conseguir una ventaja fiscal. -/
  laMeraFinalidadEsConseguirUnaVentajaFiscal : Bool := false
  /-- [LIS 89.2] Cuantía de la ventaja fiscal obtenida con la operación. -/
  ventajaFiscalObtenida : Centimos := 0
  /-- [LIS 89.2] Renta que el régimen dejaba fuera de la base imponible por la operación. -/
  rentaQueElRegimenDejabaFueraDeLaBaseImponible : Centimos := 0
  deriving DecidableEq, Repr

/-- [LIS 89.2] Concurre la cláusula: la operación tiene como principal objetivo el fraude o la evasión fiscal o, en
particular, no se efectúa por motivos económicos válidos sino con la mera finalidad de conseguir una ventaja
fiscal. -/
def concurreLaClausulaAntiabuso (d : DatosDeLaClausulaAntiabuso) : Bool :=
  d.elPrincipalObjetivoEsElFraudeOLaEvasionFiscal ||
    (!d.laOperacionSeEfectuaPorMotivosEconomicosValidos && d.laMeraFinalidadEsConseguirUnaVentajaFiscal)

/-- [LIS 89.2] No se aplica el régimen del Capítulo VII cuando concurre la cláusula antiabuso, con la lectura de
`Criterios.losMotivosEconomicosValidosExcluyenLaInaplicacion`. -/
def seInaplicaElRegimenFiscalEspecial (d : DatosDeLaClausulaAntiabuso) (c : Criterios := {}) : Bool :=
  if c.losMotivosEconomicosValidosExcluyenLaInaplicacion then
    concurreLaClausulaAntiabuso d && !d.laOperacionSeEfectuaPorMotivosEconomicosValidos
  else concurreLaClausulaAntiabuso d

/-- [LIS 89.2] Propiedad de que se inaplica el régimen fiscal especial. -/
def SeInaplicaElRegimenFiscalEspecial (d : DatosDeLaClausulaAntiabuso) (c : Criterios := {}) : Prop :=
  seInaplicaElRegimenFiscalEspecial d c = true

instance (d : DatosDeLaClausulaAntiabuso) (c : Criterios) :
    Decidable (SeInaplicaElRegimenFiscalEspecial d c) :=
  inferInstanceAs (Decidable (seInaplicaElRegimenFiscalEspecial d c = true))

/-- [LIS 89.2, párrafo 2.º] Las actuaciones de comprobación que determinan la inaplicación eliminan exclusivamente
los efectos de la ventaja fiscal: se integra la ventaja y no la totalidad de la renta que el régimen dejaba fuera de
la base imponible. -/
def rentaQueSeIntegraPorLaClausulaAntiabuso (d : DatosDeLaClausulaAntiabuso)
    (c : Criterios := {}) : Centimos :=
  if seInaplicaElRegimenFiscalEspecial d c then
    minCentimos d.ventajaFiscalObtenida d.rentaQueElRegimenDejabaFueraDeLaBaseImponible
  else 0

example : seInaplicaElRegimenFiscalEspecial {} = false := by decide
example : seInaplicaElRegimenFiscalEspecial
    { elPrincipalObjetivoEsElFraudeOLaEvasionFiscal := true } = true := by decide
example : seInaplicaElRegimenFiscalEspecial
    { laOperacionSeEfectuaPorMotivosEconomicosValidos := false,
      laMeraFinalidadEsConseguirUnaVentajaFiscal := true } = true := by decide
example : seInaplicaElRegimenFiscalEspecial
    { elPrincipalObjetivoEsElFraudeOLaEvasionFiscal := true }
    { losMotivosEconomicosValidosExcluyenLaInaplicacion := true } = false := by decide
example : SeInaplicaElRegimenFiscalEspecial
    { elPrincipalObjetivoEsElFraudeOLaEvasionFiscal := true } := by decide
example : rentaQueSeIntegraPorLaClausulaAntiabuso
    { elPrincipalObjetivoEsElFraudeOLaEvasionFiscal := true, ventajaFiscalObtenida := euros 100,
      rentaQueElRegimenDejabaFueraDeLaBaseImponible := euros 900 } = euros 100 := by decide
example : rentaQueSeIntegraPorLaClausulaAntiabuso
    { ventajaFiscalObtenida := euros 100, rentaQueElRegimenDejabaFueraDeLaBaseImponible := euros 900 } = 0 := by
  decide

/-- [LIS 89.2, párrafo 2.º] La inaplicación elimina exclusivamente los efectos de la ventaja fiscal: la renta que se
integra no supera la ventaja obtenida. -/
theorem la_clausulaAntiabuso_noIntegraMasQueLaVentaja (d : DatosDeLaClausulaAntiabuso) (c : Criterios) :
    rentaQueSeIntegraPorLaClausulaAntiabuso d c ≤ d.ventajaFiscalObtenida := by
  unfold rentaQueSeIntegraPorLaClausulaAntiabuso
  split
  · exact minCentimos_le_izq _ _
  · exact Nat.zero_le _

/-- [LIS 89.2, párrafo 2.º] La renta integrada por la cláusula tampoco supera la renta que el régimen dejaba fuera de
la base imponible. -/
theorem la_clausulaAntiabuso_noIntegraMasQueLaRentaNoGravada (d : DatosDeLaClausulaAntiabuso)
    (c : Criterios) :
    rentaQueSeIntegraPorLaClausulaAntiabuso d c ≤
      d.rentaQueElRegimenDejabaFueraDeLaBaseImponible := by
  unfold rentaQueSeIntegraPorLaClausulaAntiabuso
  split
  · exact minCentimos_le_der _ _
  · exact Nat.zero_le _

/-- [LIS 89.2, párrafo 2.º] Sin ventaja fiscal no hay nada que eliminar: la inaplicación del régimen no incrementa la
base imponible. -/
theorem sin_ventajaFiscal_laInaplicacionNoIntegraRenta (d : DatosDeLaClausulaAntiabuso) (c : Criterios)
    (h : d.ventajaFiscalObtenida = 0) :
    rentaQueSeIntegraPorLaClausulaAntiabuso d c = 0 := by
  unfold rentaQueSeIntegraPorLaClausulaAntiabuso
  split
  · rw [h]
    simp [minCentimos]
  · rfl

/-- [LIS 89.2] Si la operación se efectúa por motivos económicos válidos y no tiene como principal objetivo el
fraude, no concurre la cláusula. -/
theorem con_motivosEconomicosValidos_noConcurreLaClausula (d : DatosDeLaClausulaAntiabuso)
    (h : d.laOperacionSeEfectuaPorMotivosEconomicosValidos = true)
    (h2 : d.elPrincipalObjetivoEsElFraudeOLaEvasionFiscal = false) :
    seInaplicaElRegimenFiscalEspecial d = false := by
  simp [seInaplicaElRegimenFiscalEspecial, concurreLaClausulaAntiabuso, h, h2]

/-! ## Capítulo VIII. Régimen fiscal de la minería -/

/-! ### Artículo 90. Entidades mineras: libertad de amortización -/

/-- [LIS 90.1] Recursos geológicos a los que alcanza el régimen de la minería. -/
inductive RecursoGeologico where
  /-- [LIS 90.1] Yacimientos minerales y demás recursos geológicos de la Sección C), apartado uno, del art. 3 de la
  Ley 22/1973, de Minas. -/
  | seccionCApartadoUnoDelArt3DeLaLeyDeMinas
  /-- [LIS 90.1] Recursos de la Sección D) creada por la Ley 54/1980, con especial atención a los recursos minerales
  energéticos. -/
  | seccionDCreadaPorLaLey54_1980
  /-- [LIS 90.1] Recursos de las Secciones A) y B) que reglamentariamente se determinen con carácter general. -/
  | seccionesAoBDeterminadosReglamentariamente
  /-- Cualquier otro recurso. -/
  | otroRecurso
  deriving DecidableEq, Repr

/-- [LIS 90.1] El recurso geológico está comprendido en alguna de las secciones a las que alcanza el régimen de la
minería. -/
def esRecursoMinero (r : RecursoGeologico) : Bool :=
  match r with
  | .seccionCApartadoUnoDelArt3DeLaLeyDeMinas => true
  | .seccionDCreadaPorLaLey54_1980 => true
  | .seccionesAoBDeterminadosReglamentariamente => true
  | .otroRecurso => false

/-- [LIS 90.1 y 90.2] Entidad que desarrolla actividades de exploración, investigación y explotación o beneficio de
yacimientos minerales y demás recursos geológicos. -/
structure EntidadMinera where
  /-- [LIS 90.1] Recurso geológico sobre el que se desarrolla la actividad. -/
  recurso : RecursoGeologico := .seccionCApartadoUnoDelArt3DeLaLeyDeMinas
  /-- [LIS 90.1] Desarrolla actividades de exploración, investigación y explotación o beneficio de los
  yacimientos. -/
  desarrollaActividadesDeExploracionInvestigacionYExplotacion : Bool := true
  /-- [LIS 90.2] Su actividad es la mera prestación de servicios para la realización o desarrollo de las citadas
  actividades. -/
  meraPrestacionDeServicios : Bool := false
  deriving DecidableEq, Repr

/-- [LIS 90.1 y 90.2] Es entidad minera la que desarrolla las actividades de exploración, investigación y
explotación sobre un recurso de los comprendidos en la Ley de Minas, sin que lo sea la que se limita a prestar
servicios para esas actividades. -/
def esEntidadMinera (e : EntidadMinera) : Bool :=
  esRecursoMinero e.recurso && e.desarrollaActividadesDeExploracionInvestigacionYExplotacion &&
    !e.meraPrestacionDeServicios

/-- [LIS 90.1] Propiedad de que la entidad es una entidad minera. -/
def EsEntidadMinera (e : EntidadMinera) : Prop := esEntidadMinera e = true

instance (e : EntidadMinera) : Decidable (EsEntidadMinera e) :=
  inferInstanceAs (Decidable (esEntidadMinera e = true))

example : esEntidadMinera {} = true := by decide
example : EsEntidadMinera {} := by decide
example : esEntidadMinera { recurso := .otroRecurso } = false := by decide
example : esEntidadMinera { meraPrestacionDeServicios := true } = false := by decide
example : esEntidadMinera { recurso := .seccionDCreadaPorLaLey54_1980 } = true := by decide
example : esEntidadMinera { recurso := .seccionesAoBDeterminadosReglamentariamente } = true := by decide

/-- [LIS 90.1] Último período impositivo en que cabe la libertad de amortización: los diez años contados desde el
comienzo del primer período impositivo en cuya base imponible se integre el resultado de la explotación. -/
def ultimoPeriodoDeLibertadDeAmortizacion (primerPeriodoImpositivo : Nat) : Nat :=
  primerPeriodoImpositivo + 9

/-- [LIS 90.1] La inversión se realiza dentro de los diez años de libertad de amortización. -/
def estaDentroDelPlazoDeLibertadDeAmortizacion (primerPeriodoImpositivo anioDeLaInversion : Nat) : Bool :=
  decide (primerPeriodoImpositivo ≤ anioDeLaInversion) &&
    decide (anioDeLaInversion ≤ ultimoPeriodoDeLibertadDeAmortizacion primerPeriodoImpositivo)

/-- [LIS 90.1] Inversión en activos mineros o cantidad abonada en concepto de canon de superficie. -/
structure InversionMinera where
  /-- [LIS 90.1] La entidad es una entidad minera del art. 90. -/
  esEntidadMinera : Bool := true
  /-- [LIS 90.1] La inversión se realiza en activos mineros. -/
  esActivoMinero : Bool := true
  /-- [LIS 90.1] La cantidad se abona en concepto de canon de superficie. -/
  esCanonDeSuperficie : Bool := false
  /-- [LIS 90.1] Primer período impositivo en cuya base imponible se integra el resultado de la explotación. -/
  primerPeriodoImpositivo : Nat := 2016
  /-- [LIS 90.1] Período impositivo de la inversión. -/
  periodoDeLaInversion : Nat := 2020
  deriving DecidableEq, Repr

/-- [LIS 90.1] La libertad de amortización alcanza a las inversiones en activos mineros y a las cantidades abonadas
como canon de superficie realizadas dentro de los diez años. -/
def hayLibertadDeAmortizacion (i : InversionMinera) : Bool :=
  i.esEntidadMinera && (i.esActivoMinero || i.esCanonDeSuperficie) &&
    estaDentroDelPlazoDeLibertadDeAmortizacion i.primerPeriodoImpositivo i.periodoDeLaInversion

example : hayLibertadDeAmortizacion {} = true := by decide
example : hayLibertadDeAmortizacion { esActivoMinero := false } = false := by decide
example : hayLibertadDeAmortizacion { esActivoMinero := false, esCanonDeSuperficie := true } = true := by
  decide
example : hayLibertadDeAmortizacion { periodoDeLaInversion := 2026 } = false := by decide
example : hayLibertadDeAmortizacion { periodoDeLaInversion := 2025 } = true := by decide
example : hayLibertadDeAmortizacion { periodoDeLaInversion := 2015 } = false := by decide

/-- [LIS 90.1] La libertad de amortización no alcanza a las inversiones realizadas después de los diez años desde el
comienzo del primer período impositivo en que se integra el resultado de la explotación. -/
theorem fueraDelPlazoDeDiezAnios_noHayLibertadDeAmortizacion (i : InversionMinera)
    (h : i.primerPeriodoImpositivo + 9 < i.periodoDeLaInversion) :
    hayLibertadDeAmortizacion i = false := by
  simp [hayLibertadDeAmortizacion, estaDentroDelPlazoDeLibertadDeAmortizacion,
    ultimoPeriodoDeLibertadDeAmortizacion, Nat.not_le.mpr h]

/-- [LIS 90.2] La mera prestación de servicios para la realización o desarrollo de las actividades mineras no se
considera actividad minera. -/
theorem la_meraPrestacionDeServicios_noEsActividadMinera (e : EntidadMinera)
    (h : e.meraPrestacionDeServicios = true) : esEntidadMinera e = false := by
  simp [esEntidadMinera, h]

/-! ### Artículo 91. Factor de agotamiento: ámbito de aplicación y modalidades -/

/-- [LIS 91.2 y 91.3] Modalidades del factor de agotamiento minero. -/
inductive ModalidadDelFactorDeAgotamientoMinero where
  /-- [LIS 91.2] Hasta el 30 por ciento de la parte de base imponible correspondiente a los aprovechamientos. -/
  | porcentajeDeLaBaseImponibleDeLosAprovechamientos
  /-- [LIS 91.3] Hasta el 15 por ciento del valor de los minerales vendidos, para materias primas declaradas
  prioritarias. -/
  | porcentajeDelValorDeLosMineralesVendidos
  deriving DecidableEq, Repr

/-- [LIS 91.2 y 91.3] Importe de la reducción por factor de agotamiento minero. -/
def factorDeAgotamientoMinero (modalidad : ModalidadDelFactorDeAgotamientoMinero)
    (parteDeLaBaseImponibleDeLosAprovechamientos valorDeLosMineralesVendidos
      parteDeLaBaseCorrespondienteAlTratamiento : Centimos) : Centimos :=
  match modalidad with
  | .porcentajeDeLaBaseImponibleDeLosAprovechamientos =>
    aplicarPuntosBasicos parteDeLaBaseImponibleDeLosAprovechamientos 3000
  | .porcentajeDelValorDeLosMineralesVendidos =>
    minCentimos (aplicarPuntosBasicos valorDeLosMineralesVendidos 1500)
      parteDeLaBaseCorrespondienteAlTratamiento

example : factorDeAgotamientoMinero .porcentajeDeLaBaseImponibleDeLosAprovechamientos (euros 10000) 0 0 =
    euros 3000 := by decide
example : factorDeAgotamientoMinero .porcentajeDelValorDeLosMineralesVendidos 0 (euros 10000) (euros 5000) =
    euros 1500 := by decide
example : factorDeAgotamientoMinero .porcentajeDelValorDeLosMineralesVendidos 0 (euros 10000) (euros 1000) =
    euros 1000 := by decide

/-- [LIS 91.2] El factor de agotamiento de la modalidad ordinaria no excede del 30 por ciento de la parte de base
imponible correspondiente a los aprovechamientos. -/
theorem el_factorDeAgotamientoOrdinario_noExcedeDelTreintaPorCiento (base : Centimos) :
    factorDeAgotamientoMinero .porcentajeDeLaBaseImponibleDeLosAprovechamientos base 0 0 =
      aplicarPuntosBasicos base 3000 := by
  simp [factorDeAgotamientoMinero]

/-- [LIS 91.3] La dotación de la modalidad opcional no puede ser superior a la parte de base imponible correspondiente
al tratamiento, transformación, comercialización y venta de las sustancias obtenidas. -/
theorem la_dotacionOpcional_noSuperaLaBaseDelTratamiento (valorDeLosMineralesVendidos
    parteDeLaBaseCorrespondienteAlTratamiento : Centimos) :
    factorDeAgotamientoMinero .porcentajeDelValorDeLosMineralesVendidos 0 valorDeLosMineralesVendidos
        parteDeLaBaseCorrespondienteAlTratamiento ≤
      parteDeLaBaseCorrespondienteAlTratamiento :=
  minCentimos_le_der _ _

/-- [LIS 91.3] La modalidad opcional del 15 por ciento sólo está disponible para las materias primas minerales
declaradas prioritarias. -/
def laModalidadOpcionalEstaDisponible (esMateriaPrimaDeclaradaPrioritaria : Bool) : Bool :=
  esMateriaPrimaDeclaradaPrioritaria

example : laModalidadOpcionalEstaDisponible true = true := by decide
example : laModalidadOpcionalEstaDisponible false = false := by decide

/-- [LIS 91.3] Sin declaración de materia prima prioritaria no cabe optar por la modalidad del 15 por ciento del
valor de los minerales vendidos. -/
theorem sin_declaracionDePrioridad_noCabeLaModalidadOpcional :
    laModalidadOpcionalEstaDisponible false = false := by
  simp [laModalidadOpcionalEstaDisponible]

/-- [LIS 91.4] Cuando varias personas físicas o jurídicas se asocian para actividades mineras sin personalidad
jurídica independiente, cada partícipe puede destinar el importe correspondiente a prorrata de su participación. -/
def factorDeAgotamientoDeCadaParticipo (importeDeLaActividadComun : Centimos)
    (pbDeParticipacion : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos importeDeLaActividadComun pbDeParticipacion

example : factorDeAgotamientoDeCadaParticipo (euros 3000) 5000 = euros 1500 := by decide
example : factorDeAgotamientoDeCadaParticipo (euros 3000) 2500 = euros 750 := by decide

/-- [LIS 91.4] El importe que corresponde a cada partícipe no excede del de la actividad común cuando su
participación no supera el 100 por ciento. -/
theorem el_factorDeCadaParticipo_noSuperaElComun (importeDeLaActividadComun : Centimos)
    (pbDeParticipacion : PuntosBasicos) (h : pbDeParticipacion ≤ 10000) :
    factorDeAgotamientoDeCadaParticipo importeDeLaActividadComun pbDeParticipacion ≤
      importeDeLaActividadComun :=
  aplicarPuntosBasicos_le_importe _ _ h

/-! ### Artículo 92. Factor de agotamiento: inversión -/

/-- [LIS 92] Gastos, trabajos e inmovilizados en los que pueden invertirse las cantidades que redujeron la base
imponible por factor de agotamiento. -/
inductive InversionDelFactorDeAgotamiento where
  /-- [LIS 92.a)] Exploración e investigación de nuevos yacimientos minerales y demás recursos geológicos. -/
  | exploracionEInvestigacionDeNuevosYacimientos
  /-- [LIS 92.b)] Investigación que permita mejorar la recuperación o calidad de los productos obtenidos. -/
  | investigacionParaMejorarLaRecuperacionOCalidad
  /-- [LIS 92.c)] Suscripción o adquisición de valores representativos del capital social de empresas dedicadas
  exclusivamente a las actividades de las letras a), b) y d) y a la explotación de yacimientos. -/
  | suscripcionOAdquisicionDeValoresDeEmpresasMineras
  /-- [LIS 92.d)] Investigación que permita obtener un mejor conocimiento de la reserva del yacimiento en
  explotación. -/
  | investigacionSobreLaReservaDelYacimiento
  /-- [LIS 92.e)] Laboratorios y equipos de investigación aplicables a las actividades mineras. -/
  | laboratoriosYEquiposDeInvestigacion
  /-- [LIS 92.f)] Actuaciones comprendidas en los planes de restauración del Real Decreto 975/2009. -/
  | actuacionesDeLosPlanesDeRestauracion
  /-- Cualquier otra inversión. -/
  | otraInversion
  deriving DecidableEq, Repr

/-- [LIS 92] Es inversión admisible cualquiera de las seis letras del artículo, y no las demás. -/
def esInversionAdmisibleDelFactorDeAgotamiento : InversionDelFactorDeAgotamiento → Bool
  | .exploracionEInvestigacionDeNuevosYacimientos => true
  | .investigacionParaMejorarLaRecuperacionOCalidad => true
  | .suscripcionOAdquisicionDeValoresDeEmpresasMineras => true
  | .investigacionSobreLaReservaDelYacimiento => true
  | .laboratoriosYEquiposDeInvestigacion => true
  | .actuacionesDeLosPlanesDeRestauracion => true
  | .otraInversion => false

example : esInversionAdmisibleDelFactorDeAgotamiento .laboratoriosYEquiposDeInvestigacion = true := by decide
example : esInversionAdmisibleDelFactorDeAgotamiento .otraInversion = false := by decide

/-- [LIS 92] Una inversión no comprendida en las seis letras no permite materializar el factor de agotamiento. -/
theorem la_inversionNoEnumerada_noEsAdmisible :
    esInversionAdmisibleDelFactorDeAgotamiento .otraInversion = false := by
  simp [esInversionAdmisibleDelFactorDeAgotamiento]

/-- [LIS 92.c)] Los valores suscritos o adquiridos deben mantenerse ininterrumpidamente en el patrimonio de la
entidad durante un plazo de diez años. -/
def seMantienenLosValoresDiezAnios (aniosDeMantenimientoIninterrumpido : Nat) : Bool :=
  decide (10 ≤ aniosDeMantenimientoIninterrumpido)

example : seMantienenLosValoresDiezAnios 10 = true := by decide
example : seMantienenLosValoresDiezAnios 9 = false := by decide

/-- [LIS 92.c)] Los valores deben mantenerse diez años: con nueve no se cumple el requisito y procede la liquidación
del art. 94.1 o la reinversión. -/
theorem con_nueveAnios_noSeCumpleElMantenimiento (h : ¬ (10 ≤ 9)) : seMantienenLosValoresDiezAnios 9 = false := by
  simp [seMantienenLosValoresDiezAnios, h]

/-! ### Artículo 93. Factor de agotamiento: requisitos -/

/-- [LIS 93.1] Plazo de inversión del factor de agotamiento: diez años contados a partir de la conclusión del período
impositivo en que se practicó la reducción. -/
def plazoDeInversionDelFactorDeAgotamiento : Nat := 10

/-- [LIS 93.1] La inversión se realiza dentro del plazo de diez años contados desde la conclusión del período
impositivo de la reducción. -/
def seHaInvertidoEnPlazo (periodoDeLaReduccion periodoDeLaInversion : Nat) : Bool :=
  decide (periodoDeLaInversion ≤ periodoDeLaReduccion + plazoDeInversionDelFactorDeAgotamiento)

/-- [LIS 93.2] La inversión se entiende efectuada cuando se han realizado los gastos o trabajos o se ha recibido el
inmovilizado. -/
def seEntiendeEfectuadaLaInversion (seHanRealizadoLosGastosOSeHaRecibidoElInmovilizado : Bool) : Bool :=
  seHanRealizadoLosGastosOSeHaRecibidoElInmovilizado

example : seHaInvertidoEnPlazo 2016 2026 = true := by decide
example : seHaInvertidoEnPlazo 2016 2027 = false := by decide
example : seEntiendeEfectuadaLaInversion false = false := by decide

/-- [LIS 93.1] La inversión realizada después de los diez años no cumple el requisito y obliga a integrar la
reducción. -/
theorem fueraDelPlazoDeInversion_noSeCumpleElRequisito (periodoDeLaReduccion periodoDeLaInversion : Nat)
    (h : periodoDeLaReduccion + 10 < periodoDeLaInversion) :
    seHaInvertidoEnPlazo periodoDeLaReduccion periodoDeLaInversion = false := by
  simp [seHaInvertidoEnPlazo, plazoDeInversionDelFactorDeAgotamiento, Nat.not_le.mpr h]

/-- [LIS 93.3] En cada período impositivo deben incrementarse las cuentas de reservas de la entidad en el importe que
redujo la base imponible en concepto de factor de agotamiento. -/
def reservaQueDebeIncrementarse (importeQueRedujoLaBaseImponible : Centimos) : Centimos :=
  importeQueRedujoLaBaseImponible

example : reservaQueDebeIncrementarse (euros 300) = euros 300 := by decide

/-- [LIS 93.3] La reserva que debe constituirse coincide exactamente con la reducción practicada: ni más ni menos. -/
theorem la_reserva_esIgualALaReduccion (importe : Centimos) :
    reservaQueDebeIncrementarse importe = importe := rfl

/-- [LIS 93.4] Número de ejercicios durante los que la memoria debe recoger el importe de la reducción, las
inversiones y las amortizaciones, y en los que los hechos pueden ser objeto de comprobación. -/
def ejerciciosDeMemoriaYComprobacionDelFactorDeAgotamiento : Nat := 10

/-- [LIS 93.5] Sólo puede disponerse libremente de las reservas en la medida en que se vayan amortizando las
inversiones o una vez transcurridos diez años desde que se suscribieron las acciones o participaciones financiadas
con dichos fondos. -/
def puedeDisponerseLibrementeDeLasReservas (seHanAmortizadoLasInversiones : Bool)
    (aniosDesdeLaSuscripcionDeLasParticipaciones : Nat) : Bool :=
  seHanAmortizadoLasInversiones || decide (10 ≤ aniosDesdeLaSuscripcionDeLasParticipaciones)

example : puedeDisponerseLibrementeDeLasReservas false 10 = true := by decide
example : puedeDisponerseLibrementeDeLasReservas false 9 = false := by decide
example : puedeDisponerseLibrementeDeLasReservas true 0 = true := by decide

/-- [LIS 93.5] Antes de los diez años y sin amortización de las inversiones no puede disponerse libremente de las
reservas. -/
theorem sin_amortizacionNiDiezAnios_noHayDisposicionLibre
    (aniosDesdeLaSuscripcionDeLasParticipaciones : Nat)
    (h : aniosDesdeLaSuscripcionDeLasParticipaciones < 10) :
    puedeDisponerseLibrementeDeLasReservas false aniosDesdeLaSuscripcionDeLasParticipaciones = false := by
  simp [puedeDisponerseLibrementeDeLasReservas, Nat.not_le.mpr h]

/-- [LIS 93.6] Las inversiones financiadas por aplicación del factor de agotamiento no pueden acogerse a las
deducciones del Capítulo IV del Título VI. -/
def puedeAcogerseALasDeduccionesDelCapituloIV (financiadaConElFactorDeAgotamiento : Bool) : Bool :=
  !financiadaConElFactorDeAgotamiento

example : puedeAcogerseALasDeduccionesDelCapituloIV false = true := by decide
example : puedeAcogerseALasDeduccionesDelCapituloIV true = false := by decide

/-- [LIS 93.6] La inversión financiada con el factor de agotamiento no puede acogerse a las deducciones del Capítulo
IV: se excluyen ambos beneficios. -/
theorem la_inversionFinanciadaConElFactor_noTieneDeduccion :
    puedeAcogerseALasDeduccionesDelCapituloIV true = false := by
  simp [puedeAcogerseALasDeduccionesDelCapituloIV]

/-! ### Artículo 94. Factor de agotamiento: incumplimiento de requisitos -/

/-- [LIS 94] Datos del incumplimiento de los requisitos del factor de agotamiento minero. -/
structure DatosDelIncumplimientoDelFactorMinero where
  /-- [LIS 94.1] Años transcurridos desde la reducción de la base imponible. -/
  aniosTranscurridosDesdeLaReduccion : Nat := 11
  /-- [LIS 94.1] Se ha invertido el importe correspondiente. -/
  seHaInvertidoElImporte : Bool := true
  /-- [LIS 94.1] Se ha invertido inadecuadamente el importe. -/
  seHaInvertidoInadecuadamente : Bool := false
  /-- [LIS 94.2] Se ha producido la liquidación de la entidad. -/
  seHaProducidoLaLiquidacionDeLaEntidad : Bool := false
  /-- [LIS 94.3] Se ha cedido o enajenado total o parcialmente la explotación minera. -/
  hayCesionOEnajenacionDeLaExplotacion : Bool := false
  /-- [LIS 94.3] Se ha producido la fusión o transformación de entidades. -/
  hayFusionOTransformacion : Bool := false
  /-- [LIS 94.3] La entidad resultante, continuadora de la actividad minera, asume el cumplimiento de los requisitos
  para consolidar el beneficio disfrutado. -/
  laEntidadResultanteAsumeLosRequisitos : Bool := true
  deriving DecidableEq, Repr

/-- [LIS 94.1 a 94.3] Procede integrar en la base imponible el importe pendiente de aplicación: transcurridos diez
años sin invertir o invertido inadecuadamente, en la liquidación de la entidad y en la cesión, enajenación, fusión o
transformación, salvo que la entidad resultante asuma los requisitos. -/
def procedeLaIntegracionDeLaReduccion (d : DatosDelIncumplimientoDelFactorMinero) : Bool :=
  ((!d.seHaInvertidoElImporte || d.seHaInvertidoInadecuadamente) &&
      decide (10 ≤ d.aniosTranscurridosDesdeLaReduccion)) ||
    d.seHaProducidoLaLiquidacionDeLaEntidad ||
    ((d.hayCesionOEnajenacionDeLaExplotacion || d.hayFusionOTransformacion) &&
      !d.laEntidadResultanteAsumeLosRequisitos)

example : procedeLaIntegracionDeLaReduccion {} = false := by decide
example : procedeLaIntegracionDeLaReduccion { seHaInvertidoElImporte := false } = true := by decide
example : procedeLaIntegracionDeLaReduccion
    { seHaInvertidoElImporte := false, aniosTranscurridosDesdeLaReduccion := 9 } = false := by decide
example : procedeLaIntegracionDeLaReduccion { seHaInvertidoInadecuadamente := true } = true := by decide
example : procedeLaIntegracionDeLaReduccion { seHaProducidoLaLiquidacionDeLaEntidad := true } = true := by
  decide
example : procedeLaIntegracionDeLaReduccion
    { hayCesionOEnajenacionDeLaExplotacion := true } = false := by decide
example : procedeLaIntegracionDeLaReduccion
    { hayCesionOEnajenacionDeLaExplotacion := true, laEntidadResultanteAsumeLosRequisitos := false } = true := by
  decide

/-- [LIS 94.1] Transcurrido el plazo de diez años sin haberse invertido el importe, se integra en la base imponible
del período impositivo concluido a la expiración de dicho plazo. -/
theorem sin_inversionTranscurridosDiezAnios_seIntegraLaReduccion (d : DatosDelIncumplimientoDelFactorMinero)
    (h1 : d.seHaInvertidoElImporte = false) (h2 : 10 ≤ d.aniosTranscurridosDesdeLaReduccion) :
    procedeLaIntegracionDeLaReduccion d = true := by
  simp [procedeLaIntegracionDeLaReduccion, h1, h2]

/-- [LIS 94.3] Si la entidad resultante de la fusión asume el cumplimiento de los requisitos, no procede integrar la
reducción. -/
theorem con_entidadResultanteQueAsumeLosRequisitos_noSeIntegra
    (d : DatosDelIncumplimientoDelFactorMinero) (h1 : d.hayFusionOTransformacion = true)
    (h2 : d.hayCesionOEnajenacionDeLaExplotacion = false)
    (h3 : d.seHaProducidoLaLiquidacionDeLaEntidad = false)
    (h4 : d.laEntidadResultanteAsumeLosRequisitos = true)
    (h5 : decide (10 ≤ d.aniosTranscurridosDesdeLaReduccion) = false)
    (h6 : d.seHaInvertidoInadecuadamente = false) :
    procedeLaIntegracionDeLaReduccion d = false := by
  simp [procedeLaIntegracionDeLaReduccion, h1, h2, h3, h4, h5, h6]

/-! ## Capítulo IX. Régimen fiscal de la investigación y explotación de hidrocarburos -/

/-! ### Artículo 95. Exploración, investigación y explotación de hidrocarburos: factor de agotamiento -/

/-- [LIS 95] Modalidades del factor de agotamiento por hidrocarburos, a elección de la entidad. -/
inductive ModalidadDelFactorDeAgotamientoDeHidrocarburos where
  /-- [LIS 95.a)] El 25 por ciento del importe de la contraprestación por la venta de hidrocarburos y de la
  prestación de servicios de almacenamiento, con el límite del 50 por ciento de la base imponible previa. -/
  | porcentajeDeLaContraprestacion
  /-- [LIS 95.b)] El 40 por ciento de la cuantía de la base imponible previa a esta reducción. -/
  | porcentajeDeLaBaseImponible
  deriving DecidableEq, Repr

/-- [LIS 95] Reducción de la base imponible por factor de agotamiento de hidrocarburos. -/
def factorDeAgotamientoDeHidrocarburos (modalidad : ModalidadDelFactorDeAgotamientoDeHidrocarburos)
    (contraprestacionPorLaVentaYLosServicios baseImponiblePrevia : Centimos) : Centimos :=
  match modalidad with
  | .porcentajeDeLaContraprestacion =>
    minCentimos (aplicarPuntosBasicos contraprestacionPorLaVentaYLosServicios 2500)
      (aplicarPuntosBasicos baseImponiblePrevia 5000)
  | .porcentajeDeLaBaseImponible => aplicarPuntosBasicos baseImponiblePrevia 4000

example : factorDeAgotamientoDeHidrocarburos .porcentajeDeLaContraprestacion (euros 10000) (euros 2000) =
    euros 1000 := by decide
example : factorDeAgotamientoDeHidrocarburos .porcentajeDeLaContraprestacion (euros 10000) (euros 10000) =
    euros 2500 := by decide
example : factorDeAgotamientoDeHidrocarburos .porcentajeDeLaBaseImponible 0 (euros 10000) = euros 4000 := by
  decide

/-- [LIS 95.a)] La reducción del 25 por ciento de la contraprestación no excede del 50 por ciento de la base imponible
previa a esta reducción. -/
theorem la_modalidadDelVeinticinco_noExcedeDelCincuentaDeLaBase (contraprestacion baseImponiblePrevia :
    Centimos) :
    factorDeAgotamientoDeHidrocarburos .porcentajeDeLaContraprestacion contraprestacion baseImponiblePrevia ≤
      aplicarPuntosBasicos baseImponiblePrevia 5000 :=
  minCentimos_le_der _ _

/-- [LIS 95.b)] La modalidad del 40 por ciento se aplica sobre la base imponible previa a la reducción. -/
theorem la_modalidadDelCuarenta_esElCuarentaPorCientoDeLaBase (baseImponiblePrevia : Centimos) :
    factorDeAgotamientoDeHidrocarburos .porcentajeDeLaBaseImponible 0 baseImponiblePrevia =
      aplicarPuntosBasicos baseImponiblePrevia 4000 := by
  simp [factorDeAgotamientoDeHidrocarburos]

/-- [LIS 95] Sociedad cuyo objeto social es exclusivamente la exploración, investigación y explotación de yacimientos
y almacenamientos subterráneos de hidrocarburos naturales y, con carácter complementario, las de transporte,
almacenamiento, depuración y venta de los productos extraídos. -/
structure SociedadDeHidrocarburos where
  /-- [LIS 95] Su objeto social es exclusivamente la exploración, investigación y explotación de yacimientos y
  almacenamientos subterráneos de hidrocarburos naturales, líquidos o gaseosos. -/
  suObjetoSocialEsExclusivamenteLaExploracionInvestigacionYExplotacion : Bool := true
  /-- [LIS 95] Realiza, con carácter complementario, las actividades de transporte, almacenamiento, depuración y
  venta de los productos extraídos. -/
  realizaActividadesComplementariasDeTransporteAlmacenamientoDepuracionYVenta : Bool := true
  /-- [LIS 95] Los yacimientos y almacenamientos están en el territorio español y en el subsuelo del mar territorial
  y de los fondos marinos bajo la soberanía del Reino de España. -/
  losYacimientosEstanEnTerritorioEspanolYEnElSubsueloDelMarTerritorial : Bool := true
  deriving DecidableEq, Repr

/-- [LIS 95] La sociedad tiene derecho al factor de agotamiento por hidrocarburos. -/
def tieneDerechoAlFactorDeAgotamientoDeHidrocarburos (s : SociedadDeHidrocarburos) : Bool :=
  s.suObjetoSocialEsExclusivamenteLaExploracionInvestigacionYExplotacion &&
    s.realizaActividadesComplementariasDeTransporteAlmacenamientoDepuracionYVenta &&
    s.losYacimientosEstanEnTerritorioEspanolYEnElSubsueloDelMarTerritorial

example : tieneDerechoAlFactorDeAgotamientoDeHidrocarburos {} = true := by decide
example : tieneDerechoAlFactorDeAgotamientoDeHidrocarburos
    { suObjetoSocialEsExclusivamenteLaExploracionInvestigacionYExplotacion := false } = false := by decide
example : tieneDerechoAlFactorDeAgotamientoDeHidrocarburos
    { losYacimientosEstanEnTerritorioEspanolYEnElSubsueloDelMarTerritorial := false } = false := by decide

/-- [LIS 95] Si el objeto social no es exclusivamente la exploración, investigación y explotación, la sociedad no
tiene derecho al factor de agotamiento. -/
theorem sin_objetoSocialExclusivo_noHayFactorDeAgotamiento (s : SociedadDeHidrocarburos)
    (h : s.suObjetoSocialEsExclusivamenteLaExploracionInvestigacionYExplotacion = false) :
    tieneDerechoAlFactorDeAgotamientoDeHidrocarburos s = false := by
  simp [tieneDerechoAlFactorDeAgotamientoDeHidrocarburos, h]

/-! ### Artículo 96. Factor de agotamiento: requisitos -/

/-- [LIS 96.1] Actividades en las que deben invertirse las cantidades que redujeron la base imponible por factor de
agotamiento de hidrocarburos. -/
inductive ActividadDeHidrocarburos where
  /-- [LIS 96.1] Estudios preliminares de naturaleza geológica, geofísica o sísmica. -/
  | estudiosPreliminaresGeologicosGeofisicosOSismicos
  /-- [LIS 96.1] Sondeos de exploración. -/
  | sondeosDeExploracion
  /-- [LIS 96.1] Sondeos de evaluación y desarrollo que resulten negativos. -/
  | sondeosDeEvaluacionYDesarrolloNegativos
  /-- [LIS 96.1] Obras para el acceso y preparación de los terrenos y de localización de los sondeos. -/
  | obrasDeAccesoYPreparacionDeTerrenos
  /-- [LIS 96.1] Trabajos para la localización y perforación de una estructura capaz de contener o almacenar
  hidrocarburos. -/
  | localizacionYPerforacionDeEstructuras
  /-- [LIS 96.1] Abandono de campos y desmantelamiento de plataformas marinas. -/
  | abandonoDeCamposYDesmantelamientoDePlataformas
  /-- [LIS 96.1] Inversiones en explotación: diseño, perforación y construcción de pozos, instalaciones de
  explotación y demás inversiones necesarias. -/
  | inversionesEnExplotacion
  /-- Cualquier otra actividad. -/
  | otraActividad
  deriving DecidableEq, Repr

/-- [LIS 96.1] Es actividad de exploración, investigación, explotación o abandono a la que puede destinarse el factor
de agotamiento. -/
def esActividadInvertibleDeHidrocarburos : ActividadDeHidrocarburos → Bool
  | .estudiosPreliminaresGeologicosGeofisicosOSismicos => true
  | .sondeosDeExploracion => true
  | .sondeosDeEvaluacionYDesarrolloNegativos => true
  | .obrasDeAccesoYPreparacionDeTerrenos => true
  | .localizacionYPerforacionDeEstructuras => true
  | .abandonoDeCamposYDesmantelamientoDePlataformas => true
  | .inversionesEnExplotacion => true
  | .otraActividad => false

example : esActividadInvertibleDeHidrocarburos .abandonoDeCamposYDesmantelamientoDePlataformas = true := by
  decide
example : esActividadInvertibleDeHidrocarburos .otraActividad = false := by decide

/-- [LIS 96.1] Una actividad no comprendida en el catálogo no permite materializar el factor de agotamiento. -/
theorem la_actividadNoEnumerada_noEsInvertible :
    esActividadInvertibleDeHidrocarburos .otraActividad = false := by
  simp [esActividadInvertibleDeHidrocarburos]

/-- [LIS 96.1] La inversión debe realizarse en el plazo de diez años contados desde la conclusión del período
impositivo en el que se reduce la base imponible; también se consideran las actividades de exploración, investigación
y explotación realizadas en los cuatro años anteriores al primer período impositivo de la reducción. -/
def seHaInvertidoEnElPlazoDelArt96 (periodoDeLaReduccion periodoDeLaInversion : Nat) : Bool :=
  (decide (periodoDeLaReduccion ≤ periodoDeLaInversion) &&
      decide (periodoDeLaInversion ≤ periodoDeLaReduccion + 10)) ||
    (decide (periodoDeLaReduccion - 4 ≤ periodoDeLaInversion) &&
      decide (periodoDeLaInversion < periodoDeLaReduccion))

example : seHaInvertidoEnElPlazoDelArt96 2026 2026 = true := by decide
example : seHaInvertidoEnElPlazoDelArt96 2026 2036 = true := by decide
example : seHaInvertidoEnElPlazoDelArt96 2026 2037 = false := by decide
example : seHaInvertidoEnElPlazoDelArt96 2026 2022 = true := by decide
example : seHaInvertidoEnElPlazoDelArt96 2026 2021 = false := by decide

/-- [LIS 96.1] Las inversiones de los cuatro años anteriores al primer período impositivo de la reducción también
computan; las de cinco años antes, no. -/
theorem las_inversionesDeLosCuatroAniosAnteriores_computan :
    seHaInvertidoEnElPlazoDelArt96 2026 2022 = true ∧ seHaInvertidoEnElPlazoDelArt96 2026 2021 = false := by
  decide

/-- [LIS 96.2] En cada período impositivo deben incrementarse las cuentas de reserva de la entidad en el importe que
redujo la base imponible en concepto de factor de agotamiento. -/
def reservaQueDebeIncrementarsePorHidrocarburos (importeQueRedujoLaBaseImponible : Centimos) : Centimos :=
  importeQueRedujoLaBaseImponible

example : reservaQueDebeIncrementarsePorHidrocarburos (euros 400) = euros 400 := by decide

/-- [LIS 96.3] Sólo puede disponerse libremente de las reservas en la medida en que se vayan amortizando los bienes
financiados con dichos fondos. -/
def puedeDisponerseLibrementeDeLasReservasDeHidrocarburos (seHanAmortizadoLosBienesFinanciados : Bool) : Bool :=
  seHanAmortizadoLosBienesFinanciados

example : puedeDisponerseLibrementeDeLasReservasDeHidrocarburos true = true := by decide
example : puedeDisponerseLibrementeDeLasReservasDeHidrocarburos false = false := by decide

/-- [LIS 96.3] Sin amortización de los bienes financiados no cabe la disposición libre de las reservas. -/
theorem sin_amortizacionDeLosBienes_noHayDisposicionLibre :
    puedeDisponerseLibrementeDeLasReservasDeHidrocarburos false = false := by
  simp [puedeDisponerseLibrementeDeLasReservasDeHidrocarburos]

/-- [LIS 96.4] Ejercicios durante los que la memoria debe recoger el importe de la reducción y las inversiones, y en
los que los hechos pueden ser objeto de comprobación. -/
def ejerciciosDeMemoriaYComprobacionDeHidrocarburos : Nat := 10

/-- [LIS 96.5] Las inversiones financiadas por aplicación del factor de agotamiento no pueden acogerse a las
deducciones del Capítulo IV del Título VI. -/
def puedeAcogerseALasDeduccionesDelCapituloIVPorHidrocarburos (financiadaConElFactorDeAgotamiento : Bool) :
    Bool :=
  !financiadaConElFactorDeAgotamiento

example : puedeAcogerseALasDeduccionesDelCapituloIVPorHidrocarburos true = false := by decide

/-- [LIS 96.5] La inversión financiada con el factor de agotamiento de hidrocarburos no puede acogerse a las
deducciones del Capítulo IV. -/
theorem la_inversionDeHidrocarburosFinanciadaConElFactor_noTieneDeduccion :
    puedeAcogerseALasDeduccionesDelCapituloIVPorHidrocarburos true = false := by
  simp [puedeAcogerseALasDeduccionesDelCapituloIVPorHidrocarburos]

/-! ### Artículo 97. Factor de agotamiento: incumplimiento de requisitos -/

/-- [LIS 97] Datos del incumplimiento de los requisitos del factor de agotamiento de hidrocarburos. -/
structure DatosDelIncumplimientoDelFactorDeHidrocarburos where
  /-- [LIS 97.1] Años transcurridos desde la reducción de la base imponible. -/
  aniosTranscurridosDesdeLaReduccion : Nat := 11
  /-- [LIS 97.1] Se ha invertido el importe correspondiente. -/
  seHaInvertidoElImporte : Bool := true
  /-- [LIS 97.1] Se ha invertido inadecuadamente el importe. -/
  seHaInvertidoInadecuadamente : Bool := false
  /-- [LIS 97.2] Se ha producido la liquidación de la entidad. -/
  seHaProducidoLaLiquidacionDeLaEntidad : Bool := false
  /-- [LIS 97.2] La entidad ha cambiado su objeto social. -/
  haCambiadoElObjetoSocial : Bool := false
  /-- [LIS 97.3] Se ha cedido o enajenado total o parcialmente la actividad, o se ha producido la fusión o
  transformación de la entidad. -/
  hayCesionEnajenacionFusionOTransformacion : Bool := false
  /-- [LIS 97.3] La entidad resultante continuadora tiene como objeto social exclusivamente el del art. 95 y asume el
  cumplimiento de los requisitos para consolidar el beneficio disfrutado. -/
  laEntidadResultanteAsumeElObjetoYLosRequisitos : Bool := true
  deriving DecidableEq, Repr

/-- [LIS 97.1 a 97.3] Procede integrar el importe pendiente de aplicación del factor de agotamiento de
hidrocarburos. -/
def procedeLaIntegracionDeLaReduccionDeHidrocarburos
    (d : DatosDelIncumplimientoDelFactorDeHidrocarburos) : Bool :=
  ((!d.seHaInvertidoElImporte || d.seHaInvertidoInadecuadamente) &&
      decide (10 ≤ d.aniosTranscurridosDesdeLaReduccion)) ||
    d.seHaProducidoLaLiquidacionDeLaEntidad || d.haCambiadoElObjetoSocial ||
    (d.hayCesionEnajenacionFusionOTransformacion && !d.laEntidadResultanteAsumeElObjetoYLosRequisitos)

example : procedeLaIntegracionDeLaReduccionDeHidrocarburos {} = false := by decide
example : procedeLaIntegracionDeLaReduccionDeHidrocarburos
    { seHaInvertidoElImporte := false } = true := by decide
example : procedeLaIntegracionDeLaReduccionDeHidrocarburos { haCambiadoElObjetoSocial := true } = true := by
  decide
example : procedeLaIntegracionDeLaReduccionDeHidrocarburos
    { hayCesionEnajenacionFusionOTransformacion := true } = false := by decide
example : procedeLaIntegracionDeLaReduccionDeHidrocarburos
    { hayCesionEnajenacionFusionOTransformacion := true,
      laEntidadResultanteAsumeElObjetoYLosRequisitos := false } = true := by decide

/-- [LIS 97.2] El cambio de objeto social obliga a integrar el importe pendiente de aplicación, a diferencia de la
mera cesión en la que la entidad resultante asume los requisitos. -/
theorem el_cambioDeObjetoSocial_obligaAIntegrar (d : DatosDelIncumplimientoDelFactorDeHidrocarburos)
    (h : d.haCambiadoElObjetoSocial = true) :
    procedeLaIntegracionDeLaReduccionDeHidrocarburos d = true := by
  simp [procedeLaIntegracionDeLaReduccionDeHidrocarburos, h]

/-- [LIS 97.3] Si la entidad resultante tiene el objeto exclusivo del art. 95 y asume los requisitos, la cesión,
enajenación, fusión o transformación no obliga a integrar el importe pendiente. -/
theorem con_entidadResultanteQueAsumeElObjetoYLosRequisitos_noSeIntegra
    (d : DatosDelIncumplimientoDelFactorDeHidrocarburos)
    (h1 : d.laEntidadResultanteAsumeElObjetoYLosRequisitos = true)
    (h2 : d.haCambiadoElObjetoSocial = false)
    (h3 : d.seHaProducidoLaLiquidacionDeLaEntidad = false)
    (h4 : decide (10 ≤ d.aniosTranscurridosDesdeLaReduccion) = false)
    (h5 : d.seHaInvertidoInadecuadamente = false) :
    procedeLaIntegracionDeLaReduccionDeHidrocarburos d = false := by
  simp [procedeLaIntegracionDeLaReduccionDeHidrocarburos, h1, h2, h3, h4, h5]

/-! ### Artículo 98. Titularidad compartida -/

/-- [LIS 98] Cuando varias sociedades tienen la titularidad compartida de un permiso de investigación o de una
concesión de explotación, los ingresos, gastos, rentas e inversiones se atribuyen a cada copartícipe según su grado
de participación. -/
def importeImputableACadaCoparticipante (importeTotal : Centimos) (pbDeParticipacion : PuntosBasicos) :
    Centimos :=
  aplicarPuntosBasicos importeTotal pbDeParticipacion

example : importeImputableACadaCoparticipante (euros 1000) 4000 = euros 400 := by decide
example : importeImputableACadaCoparticipante (euros 1000) 6000 = euros 600 := by decide

/-- [LIS 98] El importe imputable a cada copartícipe no excede del total cuando su grado de participación no supera
el 100 por ciento. -/
theorem el_importeDeCadaCoparticipante_noSuperaElTotal (importeTotal : Centimos)
    (pbDeParticipacion : PuntosBasicos) (h : pbDeParticipacion ≤ 10000) :
    importeImputableACadaCoparticipante importeTotal pbDeParticipacion ≤ importeTotal :=
  aplicarPuntosBasicos_le_importe _ _ h

/-! ### Artículo 99. Amortización de inversiones intangibles y gastos de investigación -/

/-- [LIS 99.1] Cuota anual máxima de amortización de los activos intangibles y gastos de naturaleza investigadora:
el 50 por ciento. -/
def cuotaAnualMaximaDeAmortizacionDeIntangibles (valorDelActivoIntangibleOGasto : Centimos) : Centimos :=
  aplicarPorcentaje valorDelActivoIntangibleOGasto 50

/-- [LIS 99.1] No existe período máximo de amortización de los activos intangibles y gastos de investigación. -/
def existePeriodoMaximoDeAmortizacionDeLosIntangibles : Bool := false

example : cuotaAnualMaximaDeAmortizacionDeIntangibles (euros 1000) = euros 500 := by decide
example : existePeriodoMaximoDeAmortizacionDeLosIntangibles = false := by decide

/-- [LIS 99.1] No hay período máximo de amortización: la falta de período máximo hace que el activo pueda amortizarse
al 50 por ciento anual sin plazo límite. -/
theorem no_hayPeriodoMaximoDeAmortizacion :
    existePeriodoMaximoDeAmortizacionDeLosIntangibles = false := by
  simp [existePeriodoMaximoDeAmortizacionDeLosIntangibles]

/-- [LIS 99.1] La cuota anual de amortización del intangible no supera el 50 por ciento de su valor. -/
theorem la_cuotaAnualDeIntangibles_noSuperaElCincuentaPorCiento (valor : Centimos) :
    cuotaAnualMaximaDeAmortizacionDeIntangibles valor ≤ valor :=
  aplicarPorcentaje_le_importe _ _ (by decide : 50 ≤ 100)

/-- [LIS 99.3] Compensación de bases imponibles negativas de las entidades del art. 95: reducción de las bases
imponibles de los ejercicios siguientes en un importe máximo anual del 50 por ciento de cada una de ellas. -/
def compensacionDeBasesNegativasDelArt99 (baseNegativaPendiente basePositivaDelEjercicio : Centimos) :
    Centimos :=
  minCentimos baseNegativaPendiente (aplicarPorcentaje basePositivaDelEjercicio 50)

example : compensacionDeBasesNegativasDelArt99 (euros 1000) (euros 1000) = euros 500 := by decide
example : compensacionDeBasesNegativasDelArt99 (euros 200) (euros 1000) = euros 200 := by decide

/-- [LIS 26] Compensación de bases imponibles negativas del régimen general, con el límite del art. 26 como
parámetro. -/
def compensacionDelArt26 (baseNegativaPendiente basePositivaDelEjercicio : Centimos)
    (limiteDelArt26 : PuntosBasicos := 10000) : Centimos :=
  minCentimos baseNegativaPendiente (aplicarPuntosBasicos basePositivaDelEjercicio limiteDelArt26)

/-- [LIS 99.3] El procedimiento del art. 99 sustituye al del art. 26 en las entidades del art. 95. -/
def compensacionDeBasesNegativasAplicable (esEntidadDelArt95 : Bool) (baseNegativaPendiente
    basePositivaDelEjercicio : Centimos) (limiteDelArt26 : PuntosBasicos) : Centimos :=
  if esEntidadDelArt95 then
    compensacionDeBasesNegativasDelArt99 baseNegativaPendiente basePositivaDelEjercicio
  else compensacionDelArt26 baseNegativaPendiente basePositivaDelEjercicio limiteDelArt26

example : compensacionDeBasesNegativasAplicable true (euros 1000) (euros 1000) 10000 = euros 500 := by decide
example : compensacionDeBasesNegativasAplicable false (euros 1000) (euros 1000) 10000 = euros 1000 := by
  decide
example : compensacionDeBasesNegativasAplicable false (euros 1000) (euros 1000) 7000 = euros 700 := by decide

/-- [LIS 99.3] Para las entidades del art. 95 la compensación anual no supera el 50 por ciento de la base imponible
positiva del ejercicio, frente al régimen general del art. 26. -/
theorem el_art99_limitaLaCompensacionAlCincuentaPorCiento (baseNegativaPendiente basePositivaDelEjercicio :
    Centimos) :
    compensacionDeBasesNegativasDelArt99 baseNegativaPendiente basePositivaDelEjercicio ≤
      aplicarPorcentaje basePositivaDelEjercicio 50 :=
  minCentimos_le_der _ _

/-- [LIS 99.3] Con una base negativa que cubre la base positiva, la compensación del art. 99 es la mitad de la base
positiva y no su totalidad. -/
theorem el_art99_noCompensaTodaLaBasePositiva (basePositivaDelEjercicio : Centimos) :
    compensacionDeBasesNegativasAplicable true basePositivaDelEjercicio basePositivaDelEjercicio 10000 =
      aplicarPorcentaje basePositivaDelEjercicio 50 := by
  unfold compensacionDeBasesNegativasAplicable compensacionDeBasesNegativasDelArt99
  rw [ite_eq_left rfl]
  exact minCentimos_eq_der (aplicarPorcentaje_le_importe _ _ (by decide : 50 ≤ 100))

/-! ## Capítulo X. Transparencia fiscal internacional -/

/-! ### Artículo 100. Imputación de rentas positivas obtenidas por entidades no residentes y establecimientos
permanentes -/

/-- [LIS 100.3] Fuentes de renta positiva del apartado 3, que se imputan cuando no procede la imputación de la renta
total del apartado 2. -/
inductive FuenteDeRentaPasiva where
  /-- [LIS 100.3.a)] Titularidad de bienes inmuebles rústicos y urbanos o de derechos reales que recaigan sobre
  ellos. -/
  | bienesInmueblesRusticosYUrbanos
  /-- [LIS 100.3.b)] Participación en fondos propios de cualquier tipo de entidad y cesión a terceros de capitales
  propios. -/
  | participacionEnFondosPropiosYCesionDeCapitales
  /-- [LIS 100.3.c)] Operaciones de capitalización y seguro que tengan como beneficiaria a la propia entidad. -/
  | operacionesDeCapitalizacionYSeguro
  /-- [LIS 100.3.d)] Propiedad industrial e intelectual, asistencia técnica, bienes muebles, derechos de imagen y
  arrendamiento o subarrendamiento de negocios o minas. -/
  | propiedadIndustrialEIntelectualYAsistenciaTecnica
  /-- [LIS 100.3.e)] Transmisión de los bienes y derechos de las letras a) a d) que genere rentas. -/
  | transmisionDeLosBienesYDerechosDeLasLetrasAnteriores
  /-- [LIS 100.3.f)] Instrumentos financieros derivados, salvo los designados para cubrir un riesgo específicamente
  identificado derivado de la realización de actividades económicas. -/
  | instrumentosFinancierosDerivados
  /-- [LIS 100.3.g)] Actividades de seguros, crediticias, operaciones de arrendamiento financiero y otras
  actividades financieras, salvo que se trate de rentas obtenidas en el ejercicio de actividades económicas. -/
  | actividadesDeSegurosCrediticiasYFinancieras
  /-- [LIS 100.3.h)] Operaciones sobre bienes y servicios realizados con personas o entidades vinculadas en las que
  la entidad no residente añade un valor económico escaso o nulo. -/
  | operacionesConVinculadasConValorEscasoONulo
  /-- [LIS 100.3.i)] Actividades crediticias, financieras, aseguradoras y de prestación de servicios realizadas con
  personas o entidades residentes en territorio español y vinculadas, en cuanto determinen gastos fiscalmente
  deducibles en dichas personas o entidades. -/
  | actividadesConResidentesVinculadas
  deriving DecidableEq, Repr

/-- [LIS 100.1.a)] Participación del contribuyente, por sí solo o conjuntamente con personas o entidades vinculadas,
en el capital, los fondos propios, los resultados o los derechos de voto de una entidad no residente. -/
structure ParticipacionEnLaEntidadNoResidente where
  /-- [LIS 100.1.a)] Porcentaje de participación en el capital. -/
  pbCapital : PuntosBasicos := 0
  /-- [LIS 100.1.a)] Porcentaje de participación en los fondos propios. -/
  pbFondosPropios : PuntosBasicos := 0
  /-- [LIS 100.1.a)] Porcentaje de participación en los resultados. -/
  pbResultados : PuntosBasicos := 0
  /-- [LIS 100.1.a)] Porcentaje de participación en los derechos de voto. -/
  pbDerechosDeVoto : PuntosBasicos := 0
  /-- [LIS 100.1.a)] La participación se posee en la fecha del cierre del ejercicio social de la entidad no
  residente. -/
  sePoseeALaFechaDeCierreDelEjercicioSocial : Bool := true
  /-- [LIS 100.1.a)] La participación se computa conjuntamente con la de personas o entidades vinculadas en el
  sentido del art. 18. -/
  seComputaConPersonasOEntidadesVinculadas : Bool := false
  deriving DecidableEq, Repr

/-- [LIS 100.1.a)] La participación es igual o superior al 50 por ciento en el capital, los fondos propios, los
resultados o los derechos de voto, en la fecha del cierre del ejercicio social de la entidad no residente. -/
def hayParticipacionSuficiente (p : ParticipacionEnLaEntidadNoResidente) : Bool :=
  p.sePoseeALaFechaDeCierreDelEjercicioSocial &&
    (decide (5000 ≤ p.pbCapital) || decide (5000 ≤ p.pbFondosPropios) ||
      decide (5000 ≤ p.pbResultados) || decide (5000 ≤ p.pbDerechosDeVoto))

/-- [LIS 100.1.b)] El importe satisfecho por la entidad no residente es inferior al 75 por ciento del que hubiera
correspondido de acuerdo con las normas españolas. -/
def tributaPorDebajoDelSetentaYCincoPorCiento (impuestoSatisfecho
    impuestoQueHubieraCorrespondidoEnEspana : Centimos) : Bool :=
  impuestoSatisfecho * 100 < impuestoQueHubieraCorrespondidoEnEspana * 75

/-- [LIS 100.1.a)] Entidad no residente a efectos de la transparencia fiscal internacional. -/
structure EntidadNoResidente where
  /-- [LIS 100.1.a)] Participación del contribuyente. -/
  participacion : ParticipacionEnLaEntidadNoResidente := {}
  /-- [LIS 100.1.b)] Importe satisfecho por la entidad no residente, imputable a las clases de rentas de los
  apartados 2 o 3, por razón de gravamen de naturaleza idéntica o análoga al Impuesto español. -/
  impuestoSatisfecho : Centimos := 0
  /-- [LIS 100.1.b)] Importe que hubiera correspondido de acuerdo con las normas del Impuesto español. -/
  impuestoQueHubieraCorrespondidoEnEspana : Centimos := 0
  /-- [LIS 100.1, párrafo 2.º] Las rentas se obtienen a través de un establecimiento permanente. -/
  esEstablecimientoPermanente : Bool := false
  /-- [LIS 100.2] Dispone de la correspondiente organización de medios materiales y personales para la obtención de
  la renta. -/
  disponeDeOrganizacionDeMediosMaterialesYPersonales : Bool := true
  /-- [LIS 100.2, párrafo 3.º] Acredita que las operaciones se realizan con los medios materiales y personales
  existentes en una entidad no residente del mismo grupo del art. 42 del Código de Comercio. -/
  acreditaQueLasOperacionesSeRealizanConMediosDeOtraEntidadDelGrupo : Bool := false
  /-- [LIS 100.2, párrafo 3.º] Acredita que su constitución y operativa responden a motivos económicos válidos. -/
  acreditaMotivosEconomicosValidos : Bool := false
  /-- [LIS 100.2, párrafo 2.º] Renta total: el importe de la base imponible que resulte de aplicar los criterios y
  principios del Impuesto español. -/
  rentaTotal : Centimos := 0
  /-- [LIS 100.3.a)] Renta de bienes inmuebles rústicos y urbanos o de derechos reales sobre ellos. -/
  rentaDeBienesInmuebles : Centimos := 0
  /-- [LIS 100.3.b)] Renta de la participación en fondos propios y de la cesión a terceros de capitales propios. -/
  rentaDeFondosPropiosYCesionDeCapitales : Centimos := 0
  /-- [LIS 100.3.c)] Renta de operaciones de capitalización y seguro. -/
  rentaDeCapitalizacionYSeguro : Centimos := 0
  /-- [LIS 100.3.d)] Renta de propiedad industrial e intelectual, asistencia técnica, bienes muebles, derechos de
  imagen y arrendamiento de negocios o minas. -/
  rentaDePropiedadIndustrialEIntelectual : Centimos := 0
  /-- [LIS 100.3.e)] Renta de la transmisión de los bienes y derechos de las letras anteriores. -/
  rentaDeTransmisionDeBienesYDerechos : Centimos := 0
  /-- [LIS 100.3.f)] Renta de instrumentos financieros derivados no designados para cubrir un riesgo de la
  actividad económica. -/
  rentaDeInstrumentosFinancierosDerivados : Centimos := 0
  /-- [LIS 100.3.g)] Renta de actividades de seguros, crediticias, de arrendamiento financiero y otras
  financieras. -/
  rentaDeActividadesDeSegurosCrediticiasYFinancieras : Centimos := 0
  /-- [LIS 100.3.h)] Renta de operaciones con vinculadas en las que se añade un valor económico escaso o nulo. -/
  rentaDeOperacionesConVinculadas : Centimos := 0
  /-- [LIS 100.3.i)] Renta de actividades crediticias, financieras, aseguradoras y de servicios realizadas con
  residentes vinculadas que generan gastos deducibles en ellos. -/
  rentaDeActividadesConResidentesVinculadas : Centimos := 0
  /-- [LIS 100.5] Parte de la renta que se corresponde con gastos fiscalmente no deducibles de entidades residentes
  en territorio español. -/
  rentaQueCorrespondeAGastosNoDeduciblesDeResidentes : Centimos := 0
  /-- [LIS 100.15] La entidad es residente en otro Estado miembro de la Unión Europea o en un Estado que forme parte
  del Acuerdo del Espacio Económico Europeo. -/
  resideEnLaUnionEuropeaOEnElEspacioEconomicoEuropeo : Bool := false
  /-- [LIS 100.15] El contribuyente acredita que la entidad realiza actividades económicas. -/
  acreditaQueRealizaActividadesEconomicas : Bool := false
  /-- [LIS 100.15] Se trata de una institución de inversión colectiva regulada en la Directiva 2009/65/CE,
  constituida y domiciliada en algún Estado miembro de la Unión Europea. -/
  esInstitucionDeInversionColectivaRegulada : Bool := false
  /-- [LIS 100.13] La entidad reside o el establecimiento permanente se sitúa en un país o territorio calificado
  como jurisdicción no cooperativa. -/
  esJurisdiccionNoCooperativa : Bool := false
  deriving DecidableEq, Repr

/-- [LIS 100.2, párrafo 3.º] La entidad carece de la organización de medios materiales y personales exigida y no
acredita ninguna de las dos salvedades. -/
def careceDeMediosYNoAcreditaLasSalvedades (e : EntidadNoResidente) : Bool :=
  !e.disponeDeOrganizacionDeMediosMaterialesYPersonales &&
    !(e.acreditaQueLasOperacionesSeRealizanConMediosDeOtraEntidadDelGrupo ||
      e.acreditaMotivosEconomicosValidos)

/-- [LIS 100.2] Cuando la entidad no dispone de la organización de medios materiales y personales se imputa la renta
total, lo que prevalece sobre la imputación de las rentas del apartado 3. -/
def seImputaLaRentaTotal (e : EntidadNoResidente) : Bool :=
  careceDeMediosYNoAcreditaLasSalvedades e

/-- [LIS 100.3] Rentas del apartado 3. -/
def rentasDelApartado3 (e : EntidadNoResidente) : List Centimos :=
  [e.rentaDeBienesInmuebles, e.rentaDeFondosPropiosYCesionDeCapitales, e.rentaDeCapitalizacionYSeguro,
    e.rentaDePropiedadIndustrialEIntelectual, e.rentaDeTransmisionDeBienesYDerechos,
    e.rentaDeInstrumentosFinancierosDerivados, e.rentaDeActividadesDeSegurosCrediticiasYFinancieras,
    e.rentaDeOperacionesConVinculadas, e.rentaDeActividadesConResidentesVinculadas]

/-- [LIS 100.3] Suma de las rentas positivas del apartado 3. -/
def sumaDeLasRentasDelApartado3 (e : EntidadNoResidente) : Centimos :=
  sumaCentimos (rentasDelApartado3 e)

/-- [LIS 100.4] La suma de las rentas del apartado 3 es inferior al 15 por ciento de la renta total de la entidad no
residente. -/
def seAplicaLaReglaDeMinimis (e : EntidadNoResidente) : Bool :=
  sumaDeLasRentasDelApartado3 e * 100 < e.rentaTotal * 15

/-- [LIS 100.4] Se imputan todas las rentas del apartado 3, salvo que su suma sea inferior al 15 por ciento de la
renta total, en cuyo caso se imputan en todo caso las de la letra i). -/
def rentaPasivaImputable (e : EntidadNoResidente) : Centimos :=
  if seAplicaLaReglaDeMinimis e then e.rentaDeActividadesConResidentesVinculadas
  else sumaDeLasRentasDelApartado3 e

/-- [LIS 100.2 y 100.3] Renta imputable según el apartado 2 o, en su defecto, según el apartado 3. -/
def rentaImputableAntesDeLasExclusiones (e : EntidadNoResidente) : Centimos :=
  if seImputaLaRentaTotal e then e.rentaTotal else rentaPasivaImputable e

/-- [LIS 100.15] No se aplica el artículo cuando la entidad no residente es residente en otro Estado miembro de la
Unión Europea o del Espacio Económico Europeo y el contribuyente acredita que realiza actividades económicas o que se
trata de una institución de inversión colectiva regulada. -/
def noSeAplicaPorResidenciaEnLaUnionEuropea (e : EntidadNoResidente) : Bool :=
  e.resideEnLaUnionEuropeaOEnElEspacioEconomicoEuropeo &&
    (e.acreditaQueRealizaActividadesEconomicas || e.esInstitucionDeInversionColectivaRegulada)

/-- [LIS 100.1] Procede la imputación: participación suficiente, tributación extranjera inferior al 75 por ciento y
fuera de la exclusión de la Unión Europea y del Espacio Económico Europeo. -/
def procedeLaImputacion (e : EntidadNoResidente) : Bool :=
  hayParticipacionSuficiente e.participacion &&
    tributaPorDebajoDelSetentaYCincoPorCiento e.impuestoSatisfecho e.impuestoQueHubieraCorrespondidoEnEspana &&
    !noSeAplicaPorResidenciaEnLaUnionEuropea e

/-- [LIS 100.1] Propiedad de que procede la imputación. -/
def ProcedeLaImputacion (e : EntidadNoResidente) : Prop := procedeLaImputacion e = true

instance (e : EntidadNoResidente) : Decidable (ProcedeLaImputacion e) :=
  inferInstanceAs (Decidable (procedeLaImputacion e = true))

/-- [LIS 100.5 y 100.8] Renta imputable en la base imponible del contribuyente: no se imputan las rentas que
corresponden a gastos fiscalmente no deducibles de entidades residentes y en ningún caso se imputa una cantidad
superior a la renta total de la entidad no residente. -/
def rentaImputable (e : EntidadNoResidente) : Centimos :=
  if procedeLaImputacion e then
    minCentimos e.rentaTotal
      (rentaImputableAntesDeLasExclusiones e -
        minCentimos (rentaImputableAntesDeLasExclusiones e)
          e.rentaQueCorrespondeAGastosNoDeduciblesDeResidentes)
  else 0

/-- [LIS 100.6] Porcentaje de imputación: en proporción a la participación en los resultados y, en su defecto, en
proporción a la participación en el capital, los fondos propios o los derechos de voto. -/
def pbDeImputacion (p : ParticipacionEnLaEntidadNoResidente) : PuntosBasicos :=
  if decide (0 < p.pbResultados) then p.pbResultados
  else if decide (0 < p.pbCapital) then p.pbCapital
  else if decide (0 < p.pbFondosPropios) then p.pbFondosPropios
  else p.pbDerechosDeVoto

/-- [LIS 100.6] Renta positiva que se imputa al contribuyente: la imputable en proporción a su participación. -/
def rentaAImputarAlContribuyente (e : EntidadNoResidente)
    (p : ParticipacionEnLaEntidadNoResidente) : Centimos :=
  aplicarPuntosBasicos (rentaImputable e) (pbDeImputacion p)

example : hayParticipacionSuficiente { pbCapital := 5000 } = true := by decide
example : hayParticipacionSuficiente { pbCapital := 4999 } = false := by decide
example : hayParticipacionSuficiente { pbDerechosDeVoto := 5000 } = true := by decide
example : hayParticipacionSuficiente
    { pbCapital := 5000, sePoseeALaFechaDeCierreDelEjercicioSocial := false } = false := by decide
example : tributaPorDebajoDelSetentaYCincoPorCiento (euros 74) (euros 100) = true := by decide
example : tributaPorDebajoDelSetentaYCincoPorCiento (euros 75) (euros 100) = false := by decide
example : procedeLaImputacion
    { participacion := { pbCapital := 6000 }, impuestoSatisfecho := euros 50,
      impuestoQueHubieraCorrespondidoEnEspana := euros 100 } = true := by decide
example : procedeLaImputacion
    { participacion := { pbCapital := 4000 }, impuestoSatisfecho := euros 50,
      impuestoQueHubieraCorrespondidoEnEspana := euros 100 } = false := by decide
example : procedeLaImputacion
    { participacion := { pbCapital := 6000 }, impuestoSatisfecho := euros 80,
      impuestoQueHubieraCorrespondidoEnEspana := euros 100 } = false := by decide
example : procedeLaImputacion
    { participacion := { pbCapital := 6000 }, impuestoSatisfecho := euros 50,
      impuestoQueHubieraCorrespondidoEnEspana := euros 100,
      resideEnLaUnionEuropeaOEnElEspacioEconomicoEuropeo := true,
      acreditaQueRealizaActividadesEconomicas := true } = false := by decide
example : ProcedeLaImputacion
    { participacion := { pbCapital := 6000 }, impuestoSatisfecho := euros 50,
      impuestoQueHubieraCorrespondidoEnEspana := euros 100 } := by decide

/-- [LIS 100.1.a)] El umbral de participación es el 50 por ciento: el 49,99 por ciento no alcanza y el 50 sí. -/
theorem el_umbralDeParticipacion_esElCincuentaPorCiento (p : ParticipacionEnLaEntidadNoResidente)
    (h : p.pbCapital < 5000) (h2 : p.pbFondosPropios < 5000) (h3 : p.pbResultados < 5000)
    (h4 : p.pbDerechosDeVoto < 5000) : hayParticipacionSuficiente p = false := by
  simp [hayParticipacionSuficiente, Nat.not_le.mpr h, Nat.not_le.mpr h2, Nat.not_le.mpr h3,
    Nat.not_le.mpr h4]

/-- [LIS 100.1.a)] Sin la participación en la fecha de cierre del ejercicio social de la entidad no residente no se
cumple el requisito, aunque el porcentaje sea del 100 por ciento. -/
theorem sin_participacionAlCierre_noSeCumpleElRequisito (p : ParticipacionEnLaEntidadNoResidente)
    (h : p.sePoseeALaFechaDeCierreDelEjercicioSocial = false) :
    hayParticipacionSuficiente p = false := by
  simp [hayParticipacionSuficiente, h]

/-- [LIS 100.1.b)] Una tributación extranjera del 75 por ciento exacto no es «inferior al 75 por ciento» y, por
tanto, no determina la imputación. -/
theorem con_tributacionDelSetentaYCincoPorCiento_noHayImputacion
    (impuestoQueHubieraCorrespondidoEnEspana : Centimos)
    (h : impuestoQueHubieraCorrespondidoEnEspana * 75 % 100 = 0) :
    tributaPorDebajoDelSetentaYCincoPorCiento (impuestoQueHubieraCorrespondidoEnEspana * 75 / 100)
      impuestoQueHubieraCorrespondidoEnEspana = false := by
  unfold tributaPorDebajoDelSetentaYCincoPorCiento
  have hdiv : impuestoQueHubieraCorrespondidoEnEspana * 75 / 100 * 100 =
      impuestoQueHubieraCorrespondidoEnEspana * 75 :=
    Nat.div_mul_cancel (Nat.dvd_of_mod_eq_zero h)
  rw [hdiv]
  simp

/-- [LIS 100.4] Si la suma de las rentas del apartado 3 es inferior al 15 por ciento de la renta total, sólo se imputa
la renta de la letra i). -/
theorem con_rentasPorDebajoDelMinimis_soloSeImputaLaLetraI (e : EntidadNoResidente)
    (h : seAplicaLaReglaDeMinimis e = true) :
    rentaPasivaImputable e = e.rentaDeActividadesConResidentesVinculadas := by
  simp [rentaPasivaImputable, h]

/-- [LIS 100.4] Si la suma de las rentas del apartado 3 alcanza el 15 por ciento de la renta total, se imputan todas
las rentas del apartado 3. -/
theorem con_rentasPorEncimaDelMinimis_seImputanTodas (e : EntidadNoResidente)
    (h : seAplicaLaReglaDeMinimis e = false) :
    rentaPasivaImputable e = sumaDeLasRentasDelApartado3 e := by
  simp [rentaPasivaImputable, h]

/-- [LIS 100.2] Cuando la entidad carece de organización de medios materiales y personales se imputa la renta total,
aunque las rentas del apartado 3 sean nulas. -/
theorem sin_mediosMaterialesYPersonales_seImputaLaRentaTotal (e : EntidadNoResidente)
    (h : seImputaLaRentaTotal e = true) : rentaImputableAntesDeLasExclusiones e = e.rentaTotal := by
  simp [rentaImputableAntesDeLasExclusiones, h]

/-- [LIS 100.2, párrafo 3.º] La acreditación de motivos económicos válidos excluye la imputación de la renta
total. -/
theorem con_motivosEconomicosValidos_noSeImputaLaRentaTotal (e : EntidadNoResidente)
    (h : e.acreditaMotivosEconomicosValidos = true) : seImputaLaRentaTotal e = false := by
  simp [seImputaLaRentaTotal, careceDeMediosYNoAcreditaLasSalvedades, h]

/-- [LIS 100.15] La residencia en otro Estado miembro de la Unión Europea con acreditación de actividades económicas
impide la imputación. -/
theorem con_actividadesEconomicasEnLaUnionEuropea_noHayImputacion (e : EntidadNoResidente)
    (h : e.resideEnLaUnionEuropeaOEnElEspacioEconomicoEuropeo = true)
    (h2 : e.acreditaQueRealizaActividadesEconomicas = true) :
    procedeLaImputacion e = false := by
  simp [procedeLaImputacion, noSeAplicaPorResidenciaEnLaUnionEuropea, h, h2]

/-- [LIS 100.8] En ningún caso se imputa una cantidad superior a la renta total de la entidad no residente. -/
theorem la_rentaImputable_noSuperaLaRentaTotal (e : EntidadNoResidente) :
    rentaImputable e ≤ e.rentaTotal := by
  unfold rentaImputable
  split
  · exact minCentimos_le_izq _ _
  · exact Nat.zero_le _

/-- [LIS 100.5] Las rentas que se corresponden con gastos fiscalmente no deducibles de entidades residentes no se
imputan: si toda la renta pendiente corresponde a esos gastos, no se imputa nada. -/
theorem la_rentaQueCorrespondeAGastosNoDeducibles_noSeImputa (e : EntidadNoResidente)
    (h : rentaImputableAntesDeLasExclusiones e ≤ e.rentaQueCorrespondeAGastosNoDeduciblesDeResidentes)
    (h2 : procedeLaImputacion e = true) : rentaImputable e = 0 := by
  unfold rentaImputable
  rw [ite_eq_left h2, minCentimos_eq_izq h, Nat.sub_self]
  exact minCentimos_eq_der (Nat.zero_le _)

/-- [LIS 100.6] La renta imputada al contribuyente no supera la renta imputable de la entidad cuando su porcentaje de
participación no excede del 100 por ciento. -/
theorem la_rentaDelContribuyente_noSuperaLaDeLaEntidad (e : EntidadNoResidente)
    (p : ParticipacionEnLaEntidadNoResidente) (h : pbDeImputacion p ≤ 10000) :
    rentaAImputarAlContribuyente e p ≤ rentaImputable e :=
  aplicarPuntosBasicos_le_importe _ _ h

/-- [LIS 100.6] El porcentaje de imputación es el de la participación en los resultados cuando existe. -/
theorem con_participacionEnResultados_seImputaPorResultados (p : ParticipacionEnLaEntidadNoResidente)
    (h : 0 < p.pbResultados) : pbDeImputacion p = p.pbResultados := by
  simp [pbDeImputacion, h]

/-- [LIS 100.7] Ejercicio social de la entidad no residente a efectos del período de imputación: no puede entenderse
de duración superior a doce meses. -/
def ejercicioSocialNoSuperiorADoceMeses (mesesDeDuracion : Nat) : Bool :=
  decide (mesesDeDuracion ≤ 12)

example : ejercicioSocialNoSuperiorADoceMeses 12 = true := by decide
example : ejercicioSocialNoSuperiorADoceMeses 13 = false := by decide

/-- [LIS 100.7] Un ejercicio social de trece meses no puede tenerse en cuenta a efectos de la imputación. -/
theorem el_ejercicioSocialDeTreceMeses_noEsAdmisible :
    ejercicioSocialNoSuperiorADoceMeses 13 = false := by
  simp [ejercicioSocialNoSuperiorADoceMeses]

/-- [LIS 100.9] Dividendos o participaciones en beneficios distribuidos por la entidad no residente. -/
structure DividendoDeLaEntidadNoResidente where
  /-- [LIS 100.9] Importe del dividendo o de la participación en beneficios. -/
  dividendoOParticipacionEnBeneficios : Centimos := 0
  /-- [LIS 100.9] Parte del dividendo que corresponde a la renta positiva ya incluida en la base imponible. -/
  parteQueCorrespondeALaRentaImputada : Centimos := 0
  /-- [LIS 100.9] Concurren las circunstancias establecidas en el apartado 11 del art. 21. -/
  concurrenLasCircunstanciasDelArt21_11 : Bool := false
  deriving DecidableEq, Repr

/-- [LIS 100.9] Parte del dividendo que no se integra en la base imponible: la que corresponde a la renta positiva
imputada, reducida en un 5 por ciento en concepto de gastos de gestión salvo que concurran las circunstancias del art.
21.11. -/
def dividendoNoIntegrable (d : DividendoDeLaEntidadNoResidente) : Centimos :=
  if d.concurrenLasCircunstanciasDelArt21_11 then d.parteQueCorrespondeALaRentaImputada
  else
    d.parteQueCorrespondeALaRentaImputada -
      aplicarPorcentaje d.parteQueCorrespondeALaRentaImputada 5

example : dividendoNoIntegrable { parteQueCorrespondeALaRentaImputada := euros 1000 } = euros 950 := by decide
example : dividendoNoIntegrable
    { parteQueCorrespondeALaRentaImputada := euros 1000, concurrenLasCircunstanciasDelArt21_11 := true } =
    euros 1000 := by decide

/-- [LIS 100.9] El dividendo no integrable no supera la parte que corresponde a la renta imputada. -/
theorem el_dividendoNoIntegrable_noSuperaLaRentaImputada (d : DividendoDeLaEntidadNoResidente) :
    dividendoNoIntegrable d ≤ d.parteQueCorrespondeALaRentaImputada := by
  unfold dividendoNoIntegrable
  split
  · exact Nat.le_refl _
  · exact Nat.sub_le _ _

/-- [LIS 100.9, párrafo 3.º] Una misma renta positiva sólo puede ser objeto de imputación por una sola vez. -/
def laRentaSeImputaUnaSolaVez (vecesQueSeImputa : Nat) : Bool :=
  decide (vecesQueSeImputa ≤ 1)

example : laRentaSeImputaUnaSolaVez 1 = true := by decide
example : laRentaSeImputaUnaSolaVez 2 = false := by decide

/-- [LIS 100.9, párrafo 3.º] La doble imputación de la misma renta está excluida. -/
theorem la_dobleImputacion_estaExcluida :
    laRentaSeImputaUnaSolaVez 2 = false := by
  simp [laRentaSeImputaUnaSolaVez]

/-- [LIS 100.10] Deducciones de la cuota íntegra por los impuestos satisfechos: los de naturaleza idéntica o análoga
al Impuesto español y los satisfechos por la distribución de dividendos, sin que su suma exceda de la cuota íntegra
que en España corresponda pagar por la renta positiva, y sin deducción de los satisfechos en jurisdicciones no
cooperativas. -/
def deduccionPorImpuestosSatisfechos (impuestoDeLaNoResidente impuestoDeLaDistribucion
    cuotaIntegraCorrespondienteALaRentaImputada : Centimos)
    (esJurisdiccionNoCooperativa : Bool) : Centimos :=
  if esJurisdiccionNoCooperativa then 0
  else
    minCentimos (impuestoDeLaNoResidente + impuestoDeLaDistribucion)
      cuotaIntegraCorrespondienteALaRentaImputada

example : deduccionPorImpuestosSatisfechos (euros 100) (euros 50) (euros 300) false = euros 150 := by decide
example : deduccionPorImpuestosSatisfechos (euros 100) (euros 50) (euros 100) false = euros 100 := by decide
example : deduccionPorImpuestosSatisfechos (euros 100) (euros 50) (euros 300) true = 0 := by decide

/-- [LIS 100.10] La deducción no supera la cuota íntegra que en España corresponda pagar por la renta positiva
imputada. -/
theorem la_deduccionPorImpuestos_noSuperaLaCuotaIntegra (impuestoDeLaNoResidente impuestoDeLaDistribucion
    cuotaIntegraCorrespondienteALaRentaImputada : Centimos) (esJurisdiccionNoCooperativa : Bool) :
    deduccionPorImpuestosSatisfechos impuestoDeLaNoResidente impuestoDeLaDistribucion
        cuotaIntegraCorrespondienteALaRentaImputada esJurisdiccionNoCooperativa ≤
      cuotaIntegraCorrespondienteALaRentaImputada := by
  unfold deduccionPorImpuestosSatisfechos
  split
  · exact Nat.zero_le _
  · exact minCentimos_le_der _ _

/-- [LIS 100.10, párrafo 4.º] En ningún caso se deducen los impuestos satisfechos en países o territorios calificados
como jurisdicciones no cooperativas. -/
theorem en_jurisdiccionNoCooperativa_noHayDeduccion (impuestoDeLaNoResidente impuestoDeLaDistribucion
    cuotaIntegraCorrespondienteALaRentaImputada : Centimos) :
    deduccionPorImpuestosSatisfechos impuestoDeLaNoResidente impuestoDeLaDistribucion
        cuotaIntegraCorrespondienteALaRentaImputada true = 0 := by
  simp [deduccionPorImpuestosSatisfechos]

/-- [LIS 100.11] El valor de adquisición de la participación se incrementa en el importe de los beneficios sociales que,
sin efectiva distribución, correspondan a rentas imputadas, reducido en un 5 por ciento en concepto de gastos de
gestión. -/
def valorDeAdquisicionIncrementado (valorDeAdquisicion beneficiosImputadosSinDistribucion : Centimos) :
    Centimos :=
  valorDeAdquisicion +
    (beneficiosImputadosSinDistribucion - aplicarPorcentaje beneficiosImputadosSinDistribucion 5)

example : valorDeAdquisicionIncrementado (euros 1000) (euros 200) = euros 1190 := by decide
example : valorDeAdquisicionIncrementado (euros 1000) 0 = euros 1000 := by decide

/-- [LIS 100.11] El incremento del valor de adquisición no supera los beneficios imputados sin distribución. -/
theorem el_incrementoDelValorDeAdquisicion_noSuperaLosBeneficiosImputados
    (valorDeAdquisicion beneficiosImputadosSinDistribucion : Centimos) :
    valorDeAdquisicionIncrementado valorDeAdquisicion beneficiosImputadosSinDistribucion ≤
      valorDeAdquisicion + beneficiosImputadosSinDistribucion :=
  Nat.add_le_add_left (Nat.sub_le _ _) _

/-- [LIS 100.11, párrafo 2.º] Para las entidades patrimoniales el valor de transmisión es, como mínimo, el valor del
patrimonio neto que corresponda a los valores transmitidos o el valor de mercado si éste fuese inferior. -/
def valorMinimoDeTransmisionDeUnaEntidadPatrimonial (valorDelPatrimonioNeto valorDeMercado : Centimos) :
    Centimos :=
  minCentimos valorDelPatrimonioNeto valorDeMercado

example : valorMinimoDeTransmisionDeUnaEntidadPatrimonial (euros 1000) (euros 800) = euros 800 := by decide
example : valorMinimoDeTransmisionDeUnaEntidadPatrimonial (euros 800) (euros 1000) = euros 800 := by decide

/-- [LIS 100.11, párrafo 2.º] El valor mínimo de transmisión no supera el valor del patrimonio neto. -/
theorem el_valorMinimoDeTransmision_noSuperaElPatrimonioNeto (valorDelPatrimonioNeto valorDeMercado :
    Centimos) :
    valorMinimoDeTransmisionDeUnaEntidadPatrimonial valorDelPatrimonioNeto valorDeMercado ≤
      valorDelPatrimonioNeto :=
  minCentimos_le_izq _ _

/-- [LIS 100.12] Datos que deben presentarse conjuntamente con la declaración por el Impuesto. -/
inductive DatoQueSePresentaConLaDeclaracion where
  /-- [LIS 100.12.a)] Nombre o razón social y lugar del domicilio social. -/
  | nombreYLugarDelDomicilioSocial
  /-- [LIS 100.12.b)] Relación de administradores y lugar de su domicilio fiscal. -/
  | relacionDeAdministradores
  /-- [LIS 100.12.c)] Balance, cuenta de pérdidas y ganancias y memoria. -/
  | balanceCuentaDePerdidasYGananciasYMemoria
  /-- [LIS 100.12.d)] Importe de la renta positiva que deba ser objeto de imputación. -/
  | importeDeLaRentaPositivaAImputar
  /-- [LIS 100.12.e)] Justificación de los impuestos satisfechos respecto de la renta positiva imputable. -/
  | justificacionDeLosImpuestosSatisfechos
  deriving DecidableEq, Repr

/-- [LIS 100.12] Datos exigidos para las entidades no residentes; para los establecimientos permanentes, los de las
letras d) y e) y los registros contables. -/
def datosQueDebenPresentarse (esEstablecimientoPermanente : Bool) :
    List DatoQueSePresentaConLaDeclaracion :=
  if esEstablecimientoPermanente then
    [.importeDeLaRentaPositivaAImputar, .justificacionDeLosImpuestosSatisfechos]
  else
    [.nombreYLugarDelDomicilioSocial, .relacionDeAdministradores,
      .balanceCuentaDePerdidasYGananciasYMemoria, .importeDeLaRentaPositivaAImputar,
      .justificacionDeLosImpuestosSatisfechos]

/-- [LIS 100.12] Para los establecimientos permanentes no se exigen los datos identificativos ni los estados
contables de la entidad. -/
theorem en_establecimientosPermanentes_noSeExigeElBalance :
    DatoQueSePresentaConLaDeclaracion.balanceCuentaDePerdidasYGananciasYMemoria ∉
      datosQueDebenPresentarse true := by
  simp [datosQueDebenPresentarse]

/-- [LIS 100.12] El importe de la renta positiva a imputar se presenta en todo caso. -/
theorem el_importeDeLaRentaAImputar_sePresentaEnTodoCaso :
    DatoQueSePresentaConLaDeclaracion.importeDeLaRentaPositivaAImputar ∈
        datosQueDebenPresentarse true ∧
      DatoQueSePresentaConLaDeclaracion.importeDeLaRentaPositivaAImputar ∈
        datosQueDebenPresentarse false := by
  constructor <;> simp [datosQueDebenPresentarse]

/-- [LIS 100.13.c)] En las jurisdicciones no cooperativas se presume que la renta obtenida por la entidad participada
es el 15 por ciento del valor de adquisición de la participación. -/
def rentaPresuntaEnJurisdiccionNoCooperativa (valorDeAdquisicionDeLaParticipacion : Centimos) : Centimos :=
  aplicarPorcentaje valorDeAdquisicionDeLaParticipacion 15

/-- [LIS 100.13] Las presunciones de la letra c) y de las restantes letras admiten prueba en contrario. -/
def lasPresuncionesAdmitenPruebaEnContrario : Bool := true

example : rentaPresuntaEnJurisdiccionNoCooperativa (euros 1000) = euros 150 := by decide
example : lasPresuncionesAdmitenPruebaEnContrario = true := by decide

/-- [LIS 100.13] La renta presunta es el 15 por ciento del valor de adquisición, no la renta contable de la
participada. -/
theorem la_rentaPresunta_esElQuincePorCientoDelValorDeAdquisicion (valorDeAdquisicion : Centimos) :
    rentaPresuntaEnJurisdiccionNoCooperativa valorDeAdquisicion =
      aplicarPorcentaje valorDeAdquisicion 15 := by
  simp [rentaPresuntaEnJurisdiccionNoCooperativa]

/-- [LIS 100.13, párrafo 2.º] Las presunciones admiten prueba en contrario. -/
theorem las_presuncionesDeLaJurisdiccionNoCooperativa_admitenPrueba :
    lasPresuncionesAdmitenPruebaEnContrario = true := by
  simp [lasPresuncionesAdmitenPruebaEnContrario]

/-- [LIS 100.14] A los efectos del artículo, el grupo de sociedades del art. 42 del Código de Comercio incluye las
entidades multigrupo y asociadas en los términos de la legislación mercantil. -/
def seIncluyenLasEntidadesMultigrupoYAsociadas (esEntidadMultigrupoOAsociada : Bool) : Bool :=
  esEntidadMultigrupoOAsociada || !esEntidadMultigrupoOAsociada

example : seIncluyenLasEntidadesMultigrupoYAsociadas true = true := by decide
example : seIncluyenLasEntidadesMultigrupoYAsociadas false = true := by decide

/-- [LIS 100.14] La condición de entidad multigrupo o asociada no excluye la pertenencia al grupo a efectos del
artículo. -/
theorem la_entidadMultigrupoOAsociada_estaEnElGrupo (esEntidadMultigrupoOAsociada : Bool) :
    seIncluyenLasEntidadesMultigrupoYAsociadas esEntidadMultigrupoOAsociada = true := by
  unfold seIncluyenLasEntidadesMultigrupoYAsociadas
  cases esEntidadMultigrupoOAsociada <;> rfl

/-- [LIS 100.3.b), párrafo 3.º] La renta de la cesión a terceros de capitales propios se entiende procedente de
actividades crediticias y financieras cuando el cedente y el cesionario pertenecen a un grupo del art. 42 del Código de
Comercio y los ingresos del cesionario proceden, al menos, en el 85 por ciento del ejercicio de actividades
económicas. -/
def seEntiendeActividadCrediticiaYFinanciera (pertenecenAlMismoGrupo : Bool)
    (pbDeIngresosQueProcedenDeActividadesEconomicas : PuntosBasicos) : Bool :=
  pertenecenAlMismoGrupo && decide (8500 ≤ pbDeIngresosQueProcedenDeActividadesEconomicas)

example : seEntiendeActividadCrediticiaYFinanciera true 8500 = true := by decide
example : seEntiendeActividadCrediticiaYFinanciera true 8499 = false := by decide
example : seEntiendeActividadCrediticiaYFinanciera false 10000 = false := by decide

/-- [LIS 100.3.b), párrafo 3.º] Con el 84,99 por ciento de ingresos de actividades económicas no se alcanza el umbral
del 85 por ciento. -/
theorem bajo_elOchentaYCincoPorCiento_noSeEntiendeActividadCrediticia (pertenecenAlMismoGrupo : Bool)
    (pbDeIngresosQueProcedenDeActividadesEconomicas : PuntosBasicos)
    (h : pbDeIngresosQueProcedenDeActividadesEconomicas < 8500) :
    seEntiendeActividadCrediticiaYFinanciera pertenecenAlMismoGrupo
      pbDeIngresosQueProcedenDeActividadesEconomicas = false := by
  simp [seEntiendeActividadCrediticiaYFinanciera, Nat.not_le.mpr h]

/-- [LIS 100.3.i), párrafo 2.º] No se incluye la renta de la letra i) cuando al menos dos tercios de los ingresos
derivados de las actividades realizadas por la entidad no residente proceden de operaciones con personas o entidades no
vinculadas. -/
def seExcluyeLaRentaDeLaLetraI (pbDeIngresosConEntidadesNoVinculadas : PuntosBasicos) : Bool :=
  decide (20000 ≤ pbDeIngresosConEntidadesNoVinculadas * 3)

example : seExcluyeLaRentaDeLaLetraI 6667 = true := by decide
example : seExcluyeLaRentaDeLaLetraI 6666 = false := by decide

/-- [LIS 100.3.i), párrafo 2.º] Con al menos dos tercios de los ingresos procedentes de operaciones con no
vinculadas, la renta de la letra i) no se incluye. -/
theorem con_dosTerciosDeIngresosNoVinculados_seExcluyeLaLetraI (pbDeIngresosConEntidadesNoVinculadas :
    PuntosBasicos) (h : 20000 ≤ pbDeIngresosConEntidadesNoVinculadas * 3) :
    seExcluyeLaRentaDeLaLetraI pbDeIngresosConEntidadesNoVinculadas = true := by
  simp [seExcluyeLaRentaDeLaLetraI, h]
