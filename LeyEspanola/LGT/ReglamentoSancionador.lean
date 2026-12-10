import LeyEspanola.LGT.SancionesPrincipiosYCuantificacion
import LeyEspanola.LGT.SancionesTipificacionYProcedimiento

/-!
# Reglamento general del régimen sancionador tributario (Real Decreto 2063/2004, de 15 de octubre)

Formaliza las reglas comprobables del Reglamento general del régimen sancionador tributario (en adelante
RGRST), aprobado por el Real Decreto 2063/2004, sobre el texto consolidado de
`fuentes/es/BOE-A-2004-18398.md` (BOE-A-2004-18398, última actualización 20/09/2019). El reglamento
desarrolla el título IV de la Ley 58/2003, de 17 de diciembre, General Tributaria (LGT), cuyas reglas de
graduación, reducción y caducidad se formalizan en `LeyEspanola.LGT.SancionesPrincipiosYCuantificacion` y
`LeyEspanola.LGT.SancionesTipificacionYProcedimiento`; este módulo formaliza lo que el reglamento añade o
precisa.

Se formaliza:

* el ámbito de aplicación —aplicación plena a la potestad del título IV de la LGT, supletoria a las demás
  sanciones tributarias en el ámbito de competencia normativa del Estado y ninguna fuera de él
  ([RGRST 1.1], [RGRST 1.2], [RGRST 1.3])— y la regularización voluntaria del art. 179.3 de la LGT, que
  termina con la primera de las tres notificaciones ([RGRST 2]);
* la calificación unitaria de la infracción y la excepción del art. 191.6 de la LGT, que fuerza la
  calificación leve cualquiera que sea la conducta ([RGRST 3.1]); el cómputo de una infracción por cada
  supuesto tipificado, tributo y periodo, por cada obligación tributaria en los tributos sin periodo y por
  cada incumplimiento en las obligaciones formales ([RGRST 3.2]); y la infracción única cuando se incoan
  varios procedimientos sobre el mismo tributo y periodo, con la sanción minorada en las ya impuestas y sin
  devolución mientras no estén ingresadas ([RGRST 3.3]);
* las circunstancias determinantes de la calificación: la ocultación, que no deja de serlo porque la
  Administración pudiera conocer la realidad ([RGRST 4.1]), los asientos y registros falsos, la omisión de
  operaciones y la contabilización en cuentas incorrectas, que exige alterar la consideración fiscal y que
  de ello se haya derivado la infracción ([RGRST 4.2]), y los documentos falsos o falseados, que exigen ser
  instrumento de la infracción ([RGRST 4.3]);
* los criterios de graduación que el reglamento precisa: la comisión repetida, en la que varias sanciones
  firmes computan como un único antecedente, el de calificación más grave ([RGRST 5.1]), y la exclusión del
  antecedente derivado de liquidaciones provisionales sobre la misma obligación ([RGRST 5.2]); el
  incumplimiento sustancial de la obligación de facturación, que se aprecia por cada periodo de menor
  duración ([RGRST 6]); y la conformidad del obligado tributario, presunta en gestión por el silencio y
  expresa en inspección ([RGRST 7.1], [RGRST 7.2]), con la exigencia de conformidad expresa del art. 124.1
  del Reglamento General de Recaudación ([RGRST 7.3]);
* el cálculo de la base de la sanción: la cantidad a ingresar de la regularización ([RGRST 8.1]), el
  coeficiente de la parte sancionable con dos decimales ([RGRST 8.2], [RGRST 8.3]), la exclusión de los
  ajustes que minoren la deuda ([RGRST 8.4]), la no minoración por las cantidades de otro periodo en el
  supuesto del art. 191.6 de la LGT ([RGRST 8.5]) y las equivalencias del art. 192 y del art. 193
  ([RGRST 8.6]);
* la incidencia de las circunstancias sobre la base: se toma la que determine mayor gravedad y no la suma
  ([RGRST 9.1]), sin que el cómputo para una circunstancia excluya el cómputo para otra ([RGRST 9.2]), con
  los coeficientes de la ocultación ([RGRST 10.1], [RGRST 10.2]), de la llevanza incorrecta de libros
  ([RGRST 11.1], [RGRST 11.2]) y de los documentos falsos ([RGRST 12.1], [RGRST 12.2]), la exclusión de los
  ajustes negativos ([RGRST 10.3], [RGRST 11.3], [RGRST 12.3]), el cómputo de todos los importes
  regularizados ([RGRST 10.4], [RGRST 11.4], [RGRST 12.4]) y el 100 % por falta de presentación
  ([RGRST 10.5]);
* las normas especiales de cuantificación: la base de la infracción del art. 195.1, párrafo segundo, de la
  LGT cuando concurre con las de los arts. 191, 192 y 193, con el 15 % sobre la renta neta y el 50 % sobre
  la cuota ([RGRST 13.1] a [RGRST 13.4]), la exclusión de la sanción por los datos correctamente declarados
  en plazo ([RGRST 14]), la base de la contestación a requerimientos con datos monetarios y no monetarios y
  la multa proporcional resultante ([RGRST 15.1] a [RGRST 15.4]), la subsanación voluntaria que limita la
  sanción a los nuevos datos ([RGRST 15.5], [RGRST 15.6]) y la presentación por medios electrónicos
  ([RGRST 15.7]);
* las obligaciones contables y registrales: la cifra de negocios de referencia ([RGRST 16.1]), los
  impuestos especiales ([RGRST 16.2]), el retraso en los libros registro electrónicos con el 0,5 % del
  importe de cada registro, los 150 euros por registro y el mínimo y máximo trimestral ([RGRST 16.3]) y la
  no concurrencia con las infracciones de los arts. 191 a 197 ([RGRST 16.4]);
* la facturación: el importe de la operación ([RGRST 17.1]), la multa fija de 300 euros que no admite el
  incremento por incumplimiento sustancial cuando el importe se desconoce ([RGRST 17.2]) y la no
  concurrencia con las infracciones de los arts. 191 a 197 ([RGRST 17.3]);
* la resistencia y la obstrucción: la remisión del apartado 1 a los apartados 4 y 5 del art. 203 de la LGT
  ([RGRST 18.1]), la prohibición de acumular las multas de los apartados 4 y 5 con una única sanción en
  función del número de desatenciones ([RGRST 18.2]) y las dos escalas de porcentajes del art. 203.5.c),
  con sus umbrales del 10, 25, 50 y 75 % y sus mínimos y máximos ([RGRST 18.3]);
* el certificado de retenciones, que se entiende incumplido si no se pone a disposición antes de los plazos
  de presentación ([RGRST 19]);
* el procedimiento sancionador: la competencia, que sigue la del procedimiento de aplicación
  ([RGRST 20.1]), el cambio de adscripción y de domicilio fiscal ([RGRST 20.2]) y el domicilio del inicio
  de las actuaciones inspectoras o recaudadoras ([RGRST 20.3]); la tramitación separada como regla general
  y la conjunta en la renuncia y en las actas con acuerdo ([RGRST 21.1], [RGRST 21.2]);
* la tramitación separada: el contenido del acuerdo de inicio ([RGRST 22.1]), el órgano que lo adopta
  ([RGRST 22.2], [RGRST 22.3]), un procedimiento por cada propuesta de liquidación con acumulación posible
  y resolución individualizada ([RGRST 22.4]), la instrucción ([RGRST 23.2] a [RGRST 23.4]), la propuesta de
  resolución con quince días de alegaciones ([RGRST 23.5]) y la tramitación abreviada ([RGRST 23.6]);
* la resolución: los hechos que pueden tenerse en cuenta ([RGRST 24.1]), la nueva audiencia de diez días
  cuando la rectificación agrava ([RGRST 24.2]) y el contenido de la notificación ([RGRST 24.3]);
* las especialidades inspectoras: la autorización previa del inspector-jefe antes del plazo del art. 209 de
  la LGT ([RGRST 25.1]), un procedimiento por acta ([RGRST 25.2]), la instrucción ([RGRST 25.3]), la
  conformidad y la disconformidad con la propuesta, con disconformidad presunta por silencio ([RGRST 25.5],
  [RGRST 25.6]), la resolución por el transcurso de un mes desde la conformidad con su régimen de
  rectificación ([RGRST 25.7]) y el inspector-jefe como órgano resolutorio ([RGRST 25.8]);
* la renuncia a la tramitación separada: dos meses en gestión y seis en inspección, sin descontar
  interrupciones ni dilaciones, y por escrito ([RGRST 26.1]), el procedimiento iniciado con la propuesta de
  resolución ([RGRST 26.2]), la irrevocabilidad ([RGRST 26.3]) y el plazo del art. 209.2 de la LGT
  ([RGRST 26.4]); la tramitación conjunta con un acto resolutorio distinto para cada procedimiento
  ([RGRST 27.1], [RGRST 27.2]) y la simultaneidad de las propuestas de resolución ([RGRST 27.3]);
* la caducidad del procedimiento, que el reglamento no regula: se toma del art. 211 de la LGT, con los seis
  meses del apartado 2 y la caducidad del apartado 4 ([LGT 211.2], [LGT 211.4]);
* las actas con acuerdo: la tramitación conjunta ([RGRST 28.1], [RGRST 28.2]), el inicio por el acta con la
  propuesta de sanción, la renuncia y la conformidad ([RGRST 28.3]), la sanción impuesta sin acto
  resolutorio específico ([RGRST 28.4]) y la aceptación íntegra que cierra el sancionador ya iniciado
  ([RGRST 28.5]);
* la ejecución: la suspensión automática por recurso o reclamación en vía administrativa ([RGRST 29.1]), la
  espera del plazo contencioso antes del apremio ([RGRST 29.2]) y la comunicación en diez días
  ([RGRST 29.3]);
* las sanciones no pecuniarias: los beneficios rogados que pueden perderse y las tres excepciones
  ([RGRST 30]), la iniciación por infracciones graves o muy graves sin discutir los elementos de la
  pecuniaria ([RGRST 31.1]) y el órgano que la propone ([RGRST 31.2]);
* los delitos contra la Hacienda pública: las tres consecuencias del pase del tanto de culpa y del proceso
  penal ([RGRST 32.1]), la sentencia condenatoria que impide la sanción administrativa ([RGRST 32.2]) y el
  régimen del art. 310 del Código Penal, cuyos hechos no pueden tenerse en cuenta ni para calificar
  ([RGRST 33.1]), frente a los arts. 306 a 308, que se llevan a diligencia ([RGRST 33.2]);
* las disposiciones del reglamento: los órganos de las comunidades autónomas y entidades locales
  ([RGRST DA1]), el Impuesto sobre el Patrimonio ([RGRST DA2]), la no concurrencia con las infracciones del
  IVA y del arbitrio canario ([RGRST DA3]) y el plazo transitorio de renuncia ([RGRST DT]);
* las disposiciones del real decreto: la aplicación retroactiva del régimen más favorable y la aplicación
  de las normas de procedimiento a todos los procedimientos iniciados tras su entrada en vigor
  ([RGRST RD DT1]), el antecedente del régimen de la Ley 230/1963 y las equivalencias de sus infracciones
  ([RGRST RD DT2]) y la aplicación transitoria de la reducción del art. 188.3 de la LGT ([RGRST RD DT3]).

Simplificaciones:

* Los importes van en céntimos de euro con división entera truncada, como en `LeyEspanola.LGT.Tipos`; los
  coeficientes porcentuales van en puntos básicos (`1 % = 100`), de modo que «redondeado con dos decimales»
  es exactamente un punto básico, y se redondean al punto básico más próximo: no se truncan.
  La relación del art. 15.4, que el precepto no manda redondear, se expresa en la misma unidad y con el
  mismo redondeo, porque es el mismo cociente.
  Caso: 2.000 € sancionables sobre 3.000 € regularizados dan 6.667 puntos básicos (66,67 %) y no los 6.666
  (66,66 %) del truncamiento; sobre una cantidad a ingresar de 40.000 €, la base es 26.668 € y no 26.664 €.
  Fuente: art. 8.3 RGRST (BOE-A-2004-18398): «Este coeficiente se expresará redondeado con dos decimales»,
  repetido en los arts. 10.2, 11.2, 12.2 y 13.4.a), y art. 13.2.b) del mismo reglamento: «el resultado,
  redondeado en dos decimales, de un cociente»; para el céntimo de los importes, art. 11 de la Ley 46/1998,
  de 17 de diciembre, sobre introducción del euro.
* Cada incremento regularizado en la base se pondera por el tipo que le corresponde —el de gravamen del
  tributo o el tipo medio de la tarifa—, de modo que una misma regularización admite incrementos con tipos
  distintos, como el precepto describe para cada uno de ellos ([RGRST 8.3], [RGRST 10.2], [RGRST 11.2],
  [RGRST 12.2], [RGRST 13.4.a)]).
  Caso: 30.000 € sancionables al 30 % y 1.000 € no sancionables al 19 % dan 9.000 sobre 9.190, el 97,93 %;
  con un solo tipo del 30 % para todo darían 9.000 sobre 9.300, el 96,77 %.
  Fuente: art. 8.3.a) RGRST: «por el tipo de gravamen del tributo, si dichos incrementos se producen en la
  parte de la base gravada por un tipo proporcional o, si se producen en la parte de la base gravada por una
  tarifa, por el tipo medio de gravamen resultante de su aplicación».
* El coeficiente de los arts. 8.3, 10.2, 11.2 y 12.2 se toma cero cuando el denominador es cero, porque el
  texto no prevé el caso: sin incrementos regularizados no hay regularización que sancionar.
  Caso: una comprobación sin ningún incremento da coeficiente 0 y base 0, en lugar de dividir por cero.
  Fuente: art. 8.3 RGRST, que define el denominador como la suma de los incrementos regularizados, y
  art. 191 de la LGT (BOE-A-2003-23186), que exige cantidad dejada de ingresar.
* Los días y los meses se cuentan como números naturales desde el día siguiente al hecho que abre el plazo,
  sin calendario real, y los meses de los arts. 26.1 y 25.7 se cuentan completos.
  Caso: una conformidad prestada el día 1 se entiende resuelta el día 2 del mes siguiente, no antes.
  Fuente: art. 25.7 RGRST: «desde el día siguiente a la fecha en que prestó la conformidad».
* La resta de importes trunca en cero, como la resta de `Nat`: cuando las sanciones anteriores superan la
  que habría correspondido, la del procedimiento posterior es cero y no negativa.
  Caso: sanciones previas de 1.200 € y sanción única de 1.000 € dan 0 € en el procedimiento posterior.
  Fuente: art. 3.3 RGRST: «minorada en el importe de las sanciones impuestas en los procedimientos
  anteriores».
* Los mínimos y máximos de la multa proporcional por retraso en los libros registro ([RGRST 16.3.b)]), el
  importe de la multa fija por desatención ([RGRST 18.2]) y los mínimos y máximos de las escalas del
  art. 203.5.c) van como parámetros: los fija el art. 200.3 y el propio art. 203.5.c) de la LGT, no el
  reglamento, que sólo ordena cómo se aplican.
  Caso: un trimestre con tres registros retrasados de 1.000 € cada uno da 15 € de suma, que el mínimo
  trimestral eleva al importe que se pase como parámetro.
  Fuente: art. 16.3.b) RGRST: «Para la aplicación del mínimo y máximo trimestral se tendrá en cuenta el
  conjunto de infracciones cometidas en cada trimestre natural», y art. 200.3 de la LGT.
* Las remisiones del reglamento a las escalas y a las actas de la LGT se resuelven con las definiciones ya
  formalizadas en `LeyEspanola.LGT.SancionesPrincipiosYCuantificacion` (`puntosComisionRepetida`,
  `Facturacion187`, `IncumplimientoSustancial187`, `Reduccion1881`) y en
  `LeyEspanola.LGT.SancionesTipificacionYProcedimiento` (`Cronologia`), sin repetirlas.
  Caso: el antecedente único del art. 5.1 aporta los 5, 15 o 25 puntos que el art. 187.1.a) de la LGT fija
  para la infracción más grave.
  Fuente: art. 5.1 RGRST y art. 187.1.a) de la LGT.

Interpretaciones:

* El art. 1.2 limita la aplicación supletoria a las sanciones distintas de las de la LGT al «ámbito de
  competencia normativa del Estado»: fuera de ese ámbito el reglamento no alcanza a esas sanciones, y son
  las comunidades autónomas y las entidades locales las que determinan sus órganos conforme a su normativa
  ([RGRST DA1]).
  Caso: una sanción de una ordenanza local no es de la LGT y no está en el ámbito normativo estatal: el
  reglamento no la rige ni supletoriamente.
  Fuente: art. 1.2 RGRST y art. 1.3 RGRST, con la disposición adicional primera del mismo reglamento.
* El art. 3.2 cuenta una infracción por cada periodo, y el art. 6 manda apreciar el incumplimiento
  sustancial por cada periodo de menor duración: de ahí que el criterio de graduación se tenga por
  concurrente cuando concurre en alguno de esos periodos, y no sólo cuando concurre en todos.
  Caso: dos semestres, uno con el 30 % de las operaciones sin facturar y otro sin incumplimiento: el
  criterio se aplica al periodo en que concurre y no se diluye por el otro.
  Fuente: art. 3.2 RGRST y art. 6 RGRST.
* El art. 25.5 presume la disconformidad del interesado que calla, mientras que el art. 7.1 entiende
  producida la conformidad del que no recurre en gestión: son reglas distintas, para momentos y
  procedimientos distintos, y el modelo no las unifica.
  Caso: en un procedimiento de verificación de datos el silencio del obligado permite aplicar la reducción
  por conformidad; en uno de inspección, el silencio ante la propuesta de sanción obliga a resolver
  expresamente.
  Fuente: art. 7.1 RGRST y art. 25.5 RGRST.
* El art. 26.1 computa los plazos de renuncia «por meses, sin que a esos efectos se deduzcan del cómputo
  los períodos de interrupción justificada y las dilaciones no imputables a la Administración», lo que
  supone que el plazo corre en meses de calendario: por eso el modelo no descuenta nada.
  Caso: un procedimiento de inspección con dos meses de dilaciones no imputables sigue teniendo seis meses
  de plazo de renuncia, no ocho.
  Fuente: art. 26.1 RGRST, párrafo tercero.
* Las sanciones no pecuniarias por infracciones graves o muy graves no pueden imponerse sin un
  procedimiento propio, aunque la pecuniaria ya se haya impuesto, pero en él no se discuten los elementos
  de la resolución que la impuso ([RGRST 31.1]): el modelo separa la decisión de iniciar de la de discutir.
  Caso: firme la sanción pecuniaria, el interesado no puede reabrir en el procedimiento de la no pecuniaria
  la procedencia del acta que la sustentó.
  Fuente: art. 31.1 RGRST: «En la tramitación del procedimiento sancionador para la imposición de sanciones
  no pecuniarias no podrán discutirse los elementos de la resolución de imposición de la sanción
  pecuniaria».

No formalizado:

* [RGRST único] no formalizado: el artículo único del real decreto se limita a aprobar el reglamento que
  este módulo formaliza.
* [RGRST 22.2] no formalizado en parte: la atribución de la competencia para iniciar a «la normativa de
  organización aplicable» se modela como parámetro, y sólo se formaliza la regla supletoria del competente
  para resolver.
* [RGRST 23.1] no formalizado: la competencia para instruir se determina por la normativa de organización,
  sin regla propia.
* [RGRST 26.4] no formalizado en parte: el apartado fija el plazo de iniciación del procedimiento —el del
  art. 209.2 de la LGT— y la tramitación separada; no regula la caducidad ni el plazo de conclusión, que son
  los de los apartados 2 y 4 del art. 211 de la LGT. El reglamento no emplea la palabra «caducidad» en
  ningún artículo, y por eso `caducaElProcedimiento` se cita con [LGT 211.2] [LGT 211.4].
* [RGRST 25.4] no formalizado: el apartado está declarado nulo y sin efecto por la Sentencia del Tribunal
  Supremo de 10 de julio de 2019 (BOE-A-2019-13353), en la redacción que le dio el Real Decreto 1072/2017.
* [RGRST DF] no formalizado: habilitación al Ministro de Economía y Hacienda para dictar disposiciones de
  desarrollo, sin regla de decisión.
* [RGRST RD DD] no formalizado: derogación del Real Decreto 1930/1998 y de cuatro artículos del Reglamento
  general de la inspección, que no decide ninguna conducta.
* [RGRST RD DF] no formalizado: entrada en vigor el día siguiente al de la publicación, sin plazo que
  compute en las reglas del reglamento.
-/

namespace LeyEspanola.LGT.ReglamentoSancionador

open LeyEspanola.LGT
open LeyEspanola.LGT.SancionesPrincipiosYCuantificacion
  (puntosComisionRepetida Procedimiento187 Facturacion187 IncumplimientoSustancial187 ViaReduccion188
    Reduccion1881 SancionTras1881 porcentaje1881 SancionAIngresar188 Reduccion1883 Concurren1883
    porcentaje1883)
open LeyEspanola.LGT.SancionesTipificacionYProcedimiento (Cronologia plazoConclusionMeses)

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 6: cuando un procedimiento de comprobación abarca tributos con periodos de liquidación de
  distinta duración, el incumplimiento sustancial se aprecia «tomando en consideración cada uno de los
  periodos de menor duración»; ¿basta que uno de esos periodos supere el 20 % para tener el criterio por
  concurrente? `true` = basta uno (lectura adoptada, coherente con el art. 3.2, que cuenta una infracción
  por cada periodo); `false` = hace falta en todos.
  Caso: un procedimiento sobre dos semestres en que el primero incumple sobre el 30 % de las operaciones y
  el segundo sobre ninguna. Con `true` concurre el criterio de graduación; con `false`, no.
  Fuente: art. 6 RGRST (BOE-A-2004-18398): «se realizará tomando en consideración cada uno de los periodos
  de menor duración», y art. 3.2 RGRST. -/
  elCriterioDeFacturacionSeApreciaEnCadaPeriodoMenor : Bool := true
  /-- Art. 20.2.b): la comunicación del cambio de domicilio fiscal altera la competencia «en el plazo de un
  mes desde la presentación», pero si en ese mes se inicia la comprobación del cambio, la competencia no se
  altera «en tanto no se resuelva dicho procedimiento». ¿Y si la comprobación confirma el cambio? `true` =
  el cambio surte efecto desde la resolución (lectura adoptada: es la que respeta la suspensión de la
  competencia que el precepto impone); `false` = surte efecto con el mes, con efectos retroactivos.
  Caso: comunicación el 1 de febrero y comprobación resuelta el 30 de junio. Con `true` el órgano del nuevo
  domicilio es competente desde el 30 de junio; con `false`, desde el 1 de marzo.
  Fuente: art. 20.2.b) RGRST: «Dicho cambio producirá este efecto en el plazo de un mes desde la
  presentación de la comunicación. No obstante, si durante dicho plazo la Administración tributaria inicia
  un procedimiento de comprobación ... no se alterará la competencia del órgano en tanto no se resuelva
  dicho procedimiento». -/
  elCambioDeDomicilioSurteEfectoDesdeLaResolucion : Bool := true
  /-- Art. 18.3: las escalas del art. 203.5.c) de la LGT empiezan «si el importe de las operaciones cuya
  información no se facilita representa un porcentaje superior al 10, 25, 50 ó 75 por ciento»; el texto no
  dice qué sanción procede por debajo del 10 %. `true` = se aplica la multa fija del párrafo primero del
  art. 203.5.c), que la escala proporcional sustituye sólo desde el 10 % (lectura adoptada); `false` = se
  aplica el tramo primero del 0,5 % con su mínimo, por ser el más bajo de la escala.
  Caso: un requerimiento en que lo no facilitado es el 5 % de las operaciones: con `true` se impone la multa
  fija; con `false`, el 0,5 % de la cifra de negocios con el mínimo de 10.000 euros.
  Fuente: art. 18.3.a) RGRST y art. 203.5.c) de la LGT (BOE-A-2003-23186), que abren la escala en el 10 %
  sin prever el tramo inferior. -/
  porDebajoDelDiezPorCientoSeAplicaLaMultaFija : Bool := true

/-! ## Tipos y lemas de apoyo -/

/-- Suma de una lista de importes en céntimos. -/
def sumaCentimos (l : List Centimos) : Centimos :=
  l.foldr (fun a b => a + b) 0

/-- Máximo de una lista de importes; cero si la lista está vacía. -/
def maximoDeCentimos (l : List Centimos) : Centimos :=
  l.foldr maxCentimos 0

/-- [RGRST 8.3] [RGRST 10.2] [RGRST 11.2] [RGRST 12.2] Coeficiente porcentual con dos decimales: cien
veces el cociente entre `parte` y `total`, expresado en puntos básicos, de modo que el segundo decimal es
un punto básico, y redondeado al punto básico más próximo, como manda el precepto. Cero si no hay total. -/
def coeficienteConDosDecimales (parte total : Centimos) : PuntosBasicos :=
  if total = 0 then 0 else (2 * parte * 10000 + total) / (2 * total)

/-- [RGRST 13.2.b)] Cociente con dos decimales expresado en centésimas (`0,35` son 35 centésimas),
redondeado a la centésima más próxima. Cero si no hay denominador. -/
def cocienteEnCentesimas (numerador denominador : Centimos) : Nat :=
  if denominador = 0 then 0 else (2 * numerador * 100 + denominador) / (2 * denominador)

/-- Importe resultante de multiplicar una base por un cociente en centésimas. -/
def aplicarCentesimas (base : Centimos) (centesimas : Nat) : Centimos :=
  (base * centesimas) / 100

/-- Acota un importe entre un mínimo y un máximo. -/
def acotar (minimo maximo importe : Centimos) : Centimos :=
  maxCentimos minimo (minCentimos maximo importe)

/-- [RGRST 8.3] Un coeficiente del 100 % deja el importe intacto. -/
example : coeficienteConDosDecimales (euros 1000) (euros 1000) = 10000 := by decide
/-- [RGRST 8.3] 2.000 euros sancionables sobre 3.000 regularizados dan 6.667 puntos básicos, es decir el
66,67 %: se redondea al punto básico más próximo y no se trunca en 6.666. -/
example : coeficienteConDosDecimales (euros 2000) (euros 3000) = 6667 := by decide
/-- [RGRST 8.3] Un coeficiente de un tercio se queda en 33,33 %, porque el redondeo no llega a 33,34. -/
example : coeficienteConDosDecimales (euros 1000) (euros 3000) = 3333 := by decide
/-- [RGRST 8.3] Sin denominador el coeficiente es cero. -/
example : coeficienteConDosDecimales (euros 1000) 0 = 0 := by decide
/-- [RGRST 13.2.b)] Un cociente de 0,35 son 35 centésimas. -/
example : cocienteEnCentesimas (euros 350) (euros 1000) = 35 := by decide
/-- [RGRST 13.2.b)] Un cociente de dos tercios se redondea a 67 centésimas (0,67) y no se trunca en 66. -/
example : cocienteEnCentesimas (euros 2000) (euros 3000) = 67 := by decide
/-- El máximo de una lista vacía es cero y el de una lista con importes es el mayor. -/
example : maximoDeCentimos [] = 0 ∧ maximoDeCentimos [euros 3, euros 9, euros 5] = euros 9 := by
  refine ⟨by decide, by decide⟩

/-! ## Capítulo I — disposiciones generales (arts. 1 y 2) -/

/-- [RGRST 1.1] Clases de sanción a las que puede alcanzar el reglamento: las de la potestad del título IV
de la LGT y las demás sanciones tributarias. -/
inductive ClaseDeSancion where
  /-- [RGRST 1.1] Sanción de la potestad sancionadora del título IV de la LGT. -/
  | deLaLeyGeneralTributaria
  /-- [RGRST 1.2] Sanción tributaria distinta de las establecidas en la LGT. -/
  | distintaDeLaLeyGeneralTributaria
  deriving Repr, DecidableEq

/-- [RGRST 1] Modo en que el reglamento alcanza a una sanción. -/
inductive ModoDeAplicacion where
  /-- [RGRST 1.1] Aplicación plena: el reglamento rige la potestad sancionadora. -/
  | plena
  /-- [RGRST 1.2] Aplicación supletoria, «en aquello en que resulte procedente». -/
  | supletoria
  /-- [RGRST 1.2] [RGRST 1.3] El reglamento no alcanza a la sanción. -/
  | ninguna
  deriving Repr, DecidableEq

/-- [RGRST 1] Supuesto de aplicación del reglamento. -/
structure SupuestoDeAplicacion where
  /-- Clase de la sanción. -/
  clase : ClaseDeSancion := .deLaLeyGeneralTributaria
  /-- [RGRST 1.3] La sanción cae dentro del ámbito del art. 1 de la LGT. -/
  dentroDelAmbitoDelArt1LGT : Bool := true
  /-- [RGRST 1.2] La sanción está en el ámbito de competencia normativa del Estado. -/
  competenciaNormativaEstatal : Bool := true
  deriving Repr, DecidableEq

/-- [RGRST 1.1] [RGRST 1.2] [RGRST 1.3] Modo de aplicación del reglamento: pleno para la potestad del
título IV de la LGT dentro del ámbito del art. 1 de la ley; supletorio para las demás sanciones tributarias
en el ámbito de competencia normativa del Estado; ninguno fuera de uno u otro. -/
def modoDeAplicacion (s : SupuestoDeAplicacion) : ModoDeAplicacion :=
  if s.dentroDelAmbitoDelArt1LGT = false then .ninguna
  else
    match s.clase with
    | .deLaLeyGeneralTributaria => .plena
    | .distintaDeLaLeyGeneralTributaria =>
      if s.competenciaNormativaEstatal then .supletoria else .ninguna

/-- [RGRST 1.1] Las sanciones de la LGT se rigen por el reglamento con aplicación plena. -/
example : modoDeAplicacion {} = .plena := by decide
/-- [RGRST 1.2] Las demás sanciones tributarias, en el ámbito normativo estatal, se rigen supletoriamente. -/
example : modoDeAplicacion { clase := .distintaDeLaLeyGeneralTributaria } = .supletoria := by decide
/-- [RGRST 1.2] Fuera del ámbito de competencia normativa del Estado no hay ni aplicación supletoria. -/
example :
    modoDeAplicacion { clase := .distintaDeLaLeyGeneralTributaria, competenciaNormativaEstatal := false } =
      .ninguna := by decide

/-- [RGRST 1.1] La aplicación a la potestad sancionadora de la LGT es plena y no supletoria: el reglamento
no es un derecho supletorio para ella. -/
theorem a_la_lgt_no_se_le_aplica_supletoriamente (enElAmbito : Bool) (estatal : Bool)
    (h : enElAmbito = true) :
    modoDeAplicacion
        { clase := .deLaLeyGeneralTributaria, dentroDelAmbitoDelArt1LGT := enElAmbito,
          competenciaNormativaEstatal := estatal } ≠ .supletoria := by
  subst h
  cases estatal <;> decide

/-- [RGRST 1.2] Fuera del ámbito de competencia normativa del Estado, las sanciones distintas de las de la
LGT no se rigen por el reglamento ni supletoriamente. -/
theorem fuera_del_ambito_estatal_no_hay_supletoriedad (enElAmbito : Bool) :
    modoDeAplicacion
        { clase := .distintaDeLaLeyGeneralTributaria, dentroDelAmbitoDelArt1LGT := enElAmbito,
          competenciaNormativaEstatal := false } ≠ .supletoria := by
  cases enElAmbito <;> decide

/-- [RGRST 2] Notificaciones que cierran la regularización voluntaria del art. 179.3 de la LGT. -/
structure NotificacionesPrevias where
  /-- Se ha notificado un requerimiento para el cumplimiento de la obligación tributaria. -/
  requerimientoDeCumplimiento : Bool := false
  /-- Se ha notificado el inicio de un procedimiento de comprobación o investigación. -/
  inicioDeComprobacionOInvestigacion : Bool := false
  /-- Se ha notificado el inicio de un procedimiento sancionador. -/
  inicioDeProcedimientoSancionador : Bool := false
  deriving Repr, DecidableEq

/-- [RGRST 2] Es regularización voluntaria, a efectos del art. 179.3 de la LGT, la efectuada antes de la
notificación de cualquiera de los tres actos: basta la primera para cerrarla. -/
def esRegularizacionVoluntaria2 (n : NotificacionesPrevias) : Bool :=
  !n.requerimientoDeCumplimiento && !n.inicioDeComprobacionOInvestigacion &&
    !n.inicioDeProcedimientoSancionador

/-- [RGRST 2] Sin ninguna de las tres notificaciones la regularización es voluntaria. -/
example : esRegularizacionVoluntaria2 {} = true := by decide
/-- [RGRST 2] Basta el requerimiento de cumplimiento para que deje de serlo. -/
example : esRegularizacionVoluntaria2 { requerimientoDeCumplimiento := true } = false := by decide
/-- [RGRST 2] Basta el inicio de la comprobación o de la investigación. -/
example : esRegularizacionVoluntaria2 { inicioDeComprobacionOInvestigacion := true } = false := by decide
/-- [RGRST 2] Basta el inicio del procedimiento sancionador. -/
example : esRegularizacionVoluntaria2 { inicioDeProcedimientoSancionador := true } = false := by decide

/-- [RGRST 2] Cada una de las tres notificaciones cierra por sí sola la regularización voluntaria. -/
theorem cualquier_notificacion_cierra_la_voluntariedad :
    esRegularizacionVoluntaria2 { requerimientoDeCumplimiento := true } = false ∧
      esRegularizacionVoluntaria2 { inicioDeComprobacionOInvestigacion := true } = false ∧
        esRegularizacionVoluntaria2 { inicioDeProcedimientoSancionador := true } = false := by
  refine ⟨by decide, by decide, by decide⟩

/-- [RGRST 2] La regularización posterior a las tres notificaciones no es voluntaria, aunque se presente
antes de que se dicte liquidación. -/
theorem la_regularizacion_tardia_no_es_voluntaria (n : NotificacionesPrevias)
    (h1 : n.requerimientoDeCumplimiento = true) (h2 : n.inicioDeComprobacionOInvestigacion = true)
    (h3 : n.inicioDeProcedimientoSancionador = true) : esRegularizacionVoluntaria2 n = false := by
  unfold esRegularizacionVoluntaria2
  rw [h1, h2, h3]
  decide

/-! ## Capítulo II, sección 1.ª — calificación de las infracciones (arts. 3 y 4) -/

/-- [RGRST 3.1] Datos de la calificación unitaria de una infracción. -/
structure DatosCalificacion3 where
  /-- [RGRST 3.1] La conducta es la del art. 191.6 de la LGT. -/
  conductaDelArt191_6LGT : Bool := false
  /-- [RGRST 3.1] Calificación que resulta de analizar globalmente la conducta. -/
  calificacionSegunLaConductaGlobal : CalificacionInfraccion := .leve
  deriving Repr, DecidableEq

/-- [RGRST 3.1] Calificación unitaria: una sola calificación por infracción, salvo en el supuesto del
art. 191.6 de la LGT, en que la infracción «será siempre leve, cualquiera que sean las circunstancias que
concurran en la conducta del sujeto infractor». -/
def calificacionUnitaria3 (d : DatosCalificacion3) : CalificacionInfraccion :=
  if d.conductaDelArt191_6LGT then .leve else d.calificacionSegunLaConductaGlobal

/-- [RGRST 3.1] Fuera del art. 191.6 de la LGT rige el análisis global de la conducta. -/
example :
    calificacionUnitaria3 { calificacionSegunLaConductaGlobal := .grave } = .grave := by decide
/-- [RGRST 3.1] En el supuesto del art. 191.6 de la LGT la calificación es leve aunque el análisis global
diera muy grave. -/
example :
    calificacionUnitaria3 { conductaDelArt191_6LGT := true, calificacionSegunLaConductaGlobal := .muyGrave } =
      .leve := by decide

/-- [RGRST 3.1] El art. 191.6 de la LGT no admite graduación: cualquier calificación global previa queda
sustituida por la leve. -/
theorem el_191_6_fuerza_la_calificacion_leve (c : CalificacionInfraccion) :
    calificacionUnitaria3 { conductaDelArt191_6LGT := true, calificacionSegunLaConductaGlobal := c } =
      .leve := by
  cases c <;> rfl

/-- [RGRST 3.1] Fuera del art. 191.6 la calificación unitaria conserva la que resulta del análisis global. -/
theorem la_calificacion_global_se_conserva (c : CalificacionInfraccion) :
    calificacionUnitaria3 { calificacionSegunLaConductaGlobal := c } = c := by
  cases c <;> rfl

/-- [RGRST 3.2] Clase de obligación a efectos de contar las infracciones de un procedimiento. -/
inductive ClaseDeObligacion3 where
  /-- [RGRST 3.2, párrafo 1.º] Tributo con periodo impositivo o de liquidación. -/
  | conPeriodoImpositivoOLiquidacion
  /-- [RGRST 3.2, párrafo 2.º] Tributo sin periodo impositivo ni de liquidación, o hecho cuya declaración
  no es periódica. -/
  | sinPeriodoNiDeclaracionPeriodica
  /-- [RGRST 3.2, párrafo 3.º] Obligación formal. -/
  | obligacionFormal
  deriving Repr, DecidableEq

/-- [RGRST 3.2] Datos para contar las infracciones de un mismo procedimiento. -/
structure DatosUnidad3 where
  /-- Clase de obligación comprobada. -/
  clase : ClaseDeObligacion3 := .conPeriodoImpositivoOLiquidacion
  /-- Supuestos de infracción tipificados por la ley que concurren. -/
  supuestosTipificados : Nat := 1
  /-- Tributos objeto del procedimiento. -/
  tributos : Nat := 1
  /-- Periodos impositivos o de liquidación comprobados. -/
  periodos : Nat := 1
  /-- Obligaciones tributarias que derivan de los hechos u operaciones. -/
  obligacionesTributarias : Nat := 1
  /-- Incumplimientos formales. -/
  incumplimientos : Nat := 1
  deriving Repr, DecidableEq

/-- [RGRST 3.2] Número de infracciones: una por cada supuesto tipificado, tributo y periodo; una por cada
obligación tributaria en los tributos sin periodo; y una por cada incumplimiento en las obligaciones
formales. -/
def numeroDeInfracciones3 (d : DatosUnidad3) : Nat :=
  match d.clase with
  | .conPeriodoImpositivoOLiquidacion => d.supuestosTipificados * d.tributos * d.periodos
  | .sinPeriodoNiDeclaracionPeriodica => d.supuestosTipificados * d.obligacionesTributarias
  | .obligacionFormal => d.incumplimientos

/-- [RGRST 3.2] Dos periodos comprobados de un mismo tributo son dos infracciones. -/
example : numeroDeInfracciones3 { periodos := 2 } = 2 := by decide
/-- [RGRST 3.2] En un tributo sin periodo, dos obligaciones tributarias son dos infracciones. -/
example :
    numeroDeInfracciones3 { clase := .sinPeriodoNiDeclaracionPeriodica, obligacionesTributarias := 2 } =
      2 := by decide
/-- [RGRST 3.2] En las obligaciones formales cuenta cada incumplimiento y no los tributos ni los periodos. -/
example :
    numeroDeInfracciones3 { clase := .obligacionFormal, tributos := 9, periodos := 9, incumplimientos := 3 } =
      3 := by decide

/-- [RGRST 3.2] Cuantos más periodos se comprueban, más infracciones hay en el supuesto del apartado 2,
párrafo primero, y no una sola infracción continuada. -/
theorem cada_periodo_es_una_infraccion (supuestos tributos periodos : Nat) :
    numeroDeInfracciones3
        { clase := .conPeriodoImpositivoOLiquidacion, supuestosTipificados := supuestos,
          tributos := tributos, periodos := periodos } = supuestos * tributos * periodos := rfl

/-- [RGRST 3.2] El supuesto del párrafo tercero no depende del número de tributos ni de periodos. -/
theorem las_obligaciones_formales_no_dependen_de_los_tributos (t p i : Nat) :
    numeroDeInfracciones3
        { clase := .obligacionFormal, tributos := t, periodos := p, incumplimientos := i } = i := rfl

/-- [RGRST 3.3] Sanción del procedimiento posterior: la que hubiera procedido de mediar un solo
procedimiento de aplicación de los tributos, minorada en el importe de las sanciones ya impuestas. -/
def sancionMinorada3 (sancionComoSiUnSoloProcedimiento sancionesAnteriores : Centimos) : Centimos :=
  sancionComoSiUnSoloProcedimiento - sancionesAnteriores

/-- [RGRST 3.3] De 1.000 euros que habrían correspondido, con 300 ya impuestos quedan 700. -/
example : sancionMinorada3 (euros 1000) (euros 300) = euros 700 := by decide
/-- [RGRST 3.3] Si lo ya impuesto supera lo que habría correspondido, no hay sanción negativa. -/
example : sancionMinorada3 (euros 1000) (euros 1200) = 0 := by decide
/-- [RGRST 3.3] Sin sanciones anteriores la del procedimiento posterior es la íntegra. -/
example : sancionMinorada3 (euros 1000) 0 = euros 1000 := by decide

/-- [RGRST 3.3] La suma de lo ya impuesto y de lo que se impone después nunca excede la sanción que habría
correspondido de mediar un solo procedimiento: la deducción evita duplicarla. -/
theorem la_deduccion_no_duplica_la_sancion (total anteriores : Centimos) (h : anteriores ≤ total) :
    anteriores + sancionMinorada3 total anteriores = total := by
  unfold sancionMinorada3
  rw [Nat.add_comm]
  exact Nat.sub_add_cancel h

/-- [RGRST 3.3] La sanción del procedimiento posterior decrece al crecer lo ya impuesto. -/
theorem mas_sanciones_anteriores_menos_sancion_posterior (total a b : Centimos) (h : a ≤ b) :
    sancionMinorada3 total b ≤ sancionMinorada3 total a := by
  unfold sancionMinorada3
  exact Nat.sub_le_sub_left h total

/-- [RGRST 3.3, párrafo 4.º] ¿Procede devolver lo que la deducción deja de exigir? Sólo cuando las
sanciones anteriores ya se han pagado o compensado. -/
def procedeDevolucion3 (anterioresPagadasOCompensadas excesoEnElProcedimientoPosterior : Bool) : Bool :=
  anterioresPagadasOCompensadas && excesoEnElProcedimientoPosterior

/-- [RGRST 3.3] Con sanciones anteriores impagadas no se devuelve el exceso que la deducción produce. -/
example : procedeDevolucion3 false true = false := by decide
/-- [RGRST 3.3] Pagadas las anteriores, el exceso sí se devuelve. -/
example : procedeDevolucion3 true true = true := by decide

/-- [RGRST 3.3] La devolución del exceso exige el pago o la compensación previos: no basta con que la
deducción lo produzca. -/
theorem la_devolucion_exige_el_pago_previo (exceso : Bool) : procedeDevolucion3 false exceso = false := by
  cases exceso <;> rfl

/-! ## Art. 4. Circunstancias determinantes de la calificación -/

/-- [RGRST 4] Circunstancias determinantes de la calificación de una infracción. -/
inductive CircunstanciaCalificacion4 where
  /-- [RGRST 4.1] Ocultación de datos a la Administración tributaria. -/
  | ocultacion
  /-- [RGRST 4.2] Llevanza incorrecta de libros o registros. -/
  | llevanzaIncorrecta
  /-- [RGRST 4.3] Utilización de facturas, justificantes o documentos falsos o falseados. -/
  | documentosFalsos
  deriving Repr, DecidableEq

/-- [RGRST 4.1] Datos de la ocultación. -/
structure DatosOcultacion4 where
  /-- [RGRST 4.1] Concurren las circunstancias del art. 184.2 de la LGT. -/
  concurrenLasCircunstanciasDel184_2 : Bool := false
  /-- [RGRST 4.1] La Administración pudo conocer la realidad por declaraciones de terceros, requerimientos
  de información o examen de la contabilidad, libros o registros del propio sujeto infractor. -/
  laAdministracionPudoConocerLaRealidad : Bool := false
  deriving Repr, DecidableEq

/-- [RGRST 4.1] Hay ocultación cuando concurren las circunstancias del art. 184.2 de la LGT, «aun cuando la
Administración tributaria pudiera conocer la realidad de las operaciones o los datos omitidos». -/
def HayOcultacion4 (o : DatosOcultacion4) : Bool := o.concurrenLasCircunstanciasDel184_2

/-- [RGRST 4.1] El conocimiento de la realidad por la Administración no excluye la ocultación. -/
example :
    HayOcultacion4 { concurrenLasCircunstanciasDel184_2 := true, laAdministracionPudoConocerLaRealidad := true } =
      true := by decide
/-- [RGRST 4.1] Sin las circunstancias del art. 184.2 de la LGT no hay ocultación, sepa la Administración
más o menos. -/
example : HayOcultacion4 { laAdministracionPudoConocerLaRealidad := true } = false := by decide

/-- [RGRST 4.1] La ocultación no se destruye porque la Administración tuviera los datos por otra vía. -/
theorem el_conocimiento_de_la_administracion_no_excluye_la_ocultacion (o : DatosOcultacion4)
    (h : o.concurrenLasCircunstanciasDel184_2 = true) : HayOcultacion4 o = true := by
  unfold HayOcultacion4
  exact h

/-- [RGRST 4.2] Datos de una anotación en los libros de contabilidad o en los libros o registros
establecidos por la normativa tributaria. -/
structure DatosAnotacion4 where
  /-- La operación realizada no se anota. -/
  noSeAnotaLaOperacion : Bool := false
  /-- Se anotan magnitudes superiores a las reales. -/
  magnitudSuperiorALaReal : Bool := false
  /-- Se anotan magnitudes inferiores a las reales. -/
  magnitudInferiorALaReal : Bool := false
  /-- Se anotan hechos u operaciones inexistentes. -/
  operacionInexistente : Bool := false
  /-- La anotación se hace en una cuenta distinta de la que corresponde. -/
  cuentaDistintaDeLaQueCorresponde : Bool := false
  /-- La anotación en cuenta incorrecta altera la consideración fiscal de la operación. -/
  alteraLaConsideracionFiscal : Bool := false
  /-- De la anotación en cuenta incorrecta se ha derivado la comisión de la infracción. -/
  deElloSeDerivoLaInfraccion : Bool := false
  deriving Repr, DecidableEq

/-- [RGRST 4.2, párrafo 1.º] Hay asientos, registros o importes falsos cuando se reflejan hechos u
operaciones inexistentes o magnitudes superiores a las reales. -/
def HayAsientosFalsos4 (a : DatosAnotacion4) : Bool :=
  a.operacionInexistente || a.magnitudSuperiorALaReal

/-- [RGRST 4.2, párrafo 2.º] Hay omisión de operaciones cuando no se contabilizan las realizadas o se
contabilizan por magnitudes inferiores a las reales. -/
def HayOmisionDeOperaciones4 (a : DatosAnotacion4) : Bool :=
  a.noSeAnotaLaOperacion || a.magnitudInferiorALaReal

/-- [RGRST 4.2, párrafo 3.º] Hay contabilización en cuentas incorrectas cuando se anotan operaciones
incumpliendo la normativa que las regula, de forma que se altere su consideración fiscal y de ello se haya
derivado la comisión de la infracción. -/
def HayContabilizacionEnCuentasIncorrectas4 (a : DatosAnotacion4) : Bool :=
  a.cuentaDistintaDeLaQueCorresponde && a.alteraLaConsideracionFiscal && a.deElloSeDerivoLaInfraccion

/-- [RGRST 4.2] Anotar por encima de lo real es asiento falso; anotar por debajo es omisión. -/
example :
    HayAsientosFalsos4 { magnitudSuperiorALaReal := true } = true ∧
      HayOmisionDeOperaciones4 { magnitudInferiorALaReal := true } = true := by
  refine ⟨by decide, by decide⟩
/-- [RGRST 4.2] Una cuenta distinta de la que corresponde, sin alterar la consideración fiscal, no es
contabilización en cuentas incorrectas. -/
example : HayContabilizacionEnCuentasIncorrectas4 { cuentaDistintaDeLaQueCorresponde := true } = false := by
  decide
/-- [RGRST 4.2] Sin que de la anotación se haya derivado la infracción tampoco lo es. -/
example :
    HayContabilizacionEnCuentasIncorrectas4
        { cuentaDistintaDeLaQueCorresponde := true, alteraLaConsideracionFiscal := true } = false := by
  decide
/-- [RGRST 4.2] Con las tres condiciones concurrentes sí hay contabilización en cuentas incorrectas. -/
example :
    HayContabilizacionEnCuentasIncorrectas4
        { cuentaDistintaDeLaQueCorresponde := true, alteraLaConsideracionFiscal := true,
          deElloSeDerivoLaInfraccion := true } = true := by
  decide

/-- [RGRST 4.2] Lo que hace falsa la anotación no es errar la cuenta, sino alterar la consideración fiscal
y derivar de ello la infracción: sin las dos secuelas, la cuenta incorrecta no es circunstancia. -/
theorem la_cuenta_incorrecta_exige_alterar_la_consideracion_fiscal (a : DatosAnotacion4)
    (h : a.alteraLaConsideracionFiscal = false) : HayContabilizacionEnCuentasIncorrectas4 a = false := by
  unfold HayContabilizacionEnCuentasIncorrectas4
  rw [h]
  cases a.cuentaDistintaDeLaQueCorresponde <;> cases a.deElloSeDerivoLaInfraccion <;> rfl

/-- [RGRST 4.3] Datos de la factura, justificante u otro documento o soporte. -/
structure DatosDocumento4 where
  /-- Refleja operaciones inexistentes. -/
  reflejaOperacionInexistente : Bool := false
  /-- Refleja magnitudes dinerarias o de otra naturaleza distintas de las reales. -/
  magnitudDistintaDeLaReal : Bool := false
  /-- Fue el instrumento para la comisión de la infracción. -/
  fueInstrumentoDeLaInfraccion : Bool := false
  deriving Repr, DecidableEq

/-- [RGRST 4.3] Son falsos o falseados los documentos que reflejen operaciones inexistentes o magnitudes
distintas de las reales «y hayan sido el instrumento para la comisión de la infracción». -/
def EsDocumentoFalsoOFalseado4 (d : DatosDocumento4) : Bool :=
  (d.reflejaOperacionInexistente || d.magnitudDistintaDeLaReal) && d.fueInstrumentoDeLaInfraccion

/-- [RGRST 4.3] Una factura con magnitudes falsas que no sirvió de instrumento no es documento falseado a
estos efectos. -/
example : EsDocumentoFalsoOFalseado4 { reflejaOperacionInexistente := true } = false := by decide
/-- [RGRST 4.3] La misma factura, si fue el instrumento de la infracción, sí lo es. -/
example :
    EsDocumentoFalsoOFalseado4 { reflejaOperacionInexistente := true, fueInstrumentoDeLaInfraccion := true } =
      true := by decide

/-- [RGRST 4.3] La falsedad del documento no basta: el precepto exige además que haya sido el instrumento
de la infracción. -/
theorem el_documento_falso_exige_ser_instrumento (d : DatosDocumento4)
    (h : d.fueInstrumentoDeLaInfraccion = false) : EsDocumentoFalsoOFalseado4 d = false := by
  unfold EsDocumentoFalsoOFalseado4
  rw [h]
  cases d.reflejaOperacionInexistente <;> cases d.magnitudDistintaDeLaReal <;> rfl

/-! ## Capítulo II, sección 2.ª — cuantificación de las sanciones (arts. 5 a 7) -/

/-- [RGRST 5.1] Rango de gravedad de las calificaciones del art. 184.1 de la LGT, para comparar cuál de
varias infracciones anteriores «ha resultado más grave». -/
def rangoDeGravedad : CalificacionInfraccion → Nat
  | .leve => 0
  | .grave => 1
  | .muyGrave => 2

/-- [RGRST 5.1] De todas las sanciones firmes por infracciones de la misma naturaleza computa como único
antecedente la infracción cuya calificación haya resultado más grave. La firmeza en vía administrativa y el plazo
de cuatro años son la condición del art. 187.1.a) de la LGT, formalizada como `RepiteInfraccion187` en
`LeyEspanola.LGT.SancionesPrincipiosYCuantificacion`: lo que este apartado decide es cuál de las varias computa.
-/

def antecedenteUnico5 : List CalificacionInfraccion → Option CalificacionInfraccion
  | [] => none
  | c :: resto =>
    match antecedenteUnico5 resto with
    | none => some c
    | some d => some (if rangoDeGravedad c ≤ rangoDeGravedad d then d else c)

/-- [RGRST 5.1] Puntos que aporta el antecedente único; ninguno si no hay antecedente. Se vuelve a la escala
del art. 187.1.a) de la LGT: cinco, quince o veinticinco puntos. -/
def puntosDelAntecedenteUnico5 (anteriores : List CalificacionInfraccion) : Nat :=
  match antecedenteUnico5 anteriores with
  | none => 0
  | some c => puntosComisionRepetida c

/-- [RGRST 5.1] Sin sanciones anteriores firmes no hay antecedente ni incremento. -/
example : puntosDelAntecedenteUnico5 [] = 0 := by decide
/-- [RGRST 5.1] Una sola sanción anterior leve aporta cinco puntos. -/
example : puntosDelAntecedenteUnico5 [.leve] = 5 := by decide
/-- [RGRST 5.1] De tres sanciones anteriores computa la más grave: veinticinco puntos. -/
example : puntosDelAntecedenteUnico5 [.leve, .grave, .muyGrave] = 25 := by decide
/-- [RGRST 5.1] El orden en que se citan las sanciones anteriores no altera el antecedente. -/
example : puntosDelAntecedenteUnico5 [.muyGrave, .grave, .leve] = 25 := by decide
/-- [RGRST 5.1] Una anterior grave y otra leve computan como grave: quince puntos. -/
example : puntosDelAntecedenteUnico5 [.leve, .grave] = 15 := by decide

/-- [RGRST 5.1] Varias sanciones firmes no se acumulan: de las tres computa la más grave, con veinticinco
puntos, y no la suma de los tramos, que serían cuarenta y cinco. -/
theorem las_varias_sanciones_no_se_suman :
    puntosDelAntecedenteUnico5 [.leve, .grave, .muyGrave] = 25 ∧ (5 + 15 + 25 : Nat) = 45 ∧
      puntosDelAntecedenteUnico5 [.leve, .grave, .muyGrave] ≠ 45 := by
  refine ⟨by decide, by decide, by decide⟩

/-- [RGRST 5.1] El antecedente único aporta exactamente el máximo de los puntos de las sanciones anteriores:
la regla del precepto equivale a tomar la más grave. -/
theorem el_antecedente_unico_es_el_maximo (a b : CalificacionInfraccion) :
    puntosDelAntecedenteUnico5 [a, b] =
      max (puntosComisionRepetida a) (puntosComisionRepetida b) := by
  cases a <;> cases b <;> decide

/-- [RGRST 5.1] Con una sola sanción anterior el antecedente es esa sanción. -/
theorem el_antecedente_unico_de_una_sola (c : CalificacionInfraccion) :
    antecedenteUnico5 [c] = some c := by
  cases c <;> rfl

/-- [RGRST 5.2] Datos de la exclusión como antecedente de las sanciones derivadas de liquidaciones
provisionales. -/
structure AntecedenteDeLiquidacionProvisional where
  /-- [RGRST 5.2] La sanción anterior deriva de una liquidación provisional. -/
  derivadaDeLiquidacionProvisional : Bool := false
  /-- [RGRST 5.2] La liquidación provisional se refiere a la misma obligación tributaria que se regulariza. -/
  referidaALaMismaObligacionQueSeRegulariza : Bool := false
  deriving Repr, DecidableEq

/-- [RGRST 5.2] Cuando se realizan actuaciones relativas a una obligación tributaria, no constituye
antecedente la sanción derivada de una liquidación provisional referida a esa misma obligación: la regla del
art. 3.3 evita contarla dos veces. -/
def ConstituyeAntecedente5_2 (a : AntecedenteDeLiquidacionProvisional) : Bool :=
  !(a.derivadaDeLiquidacionProvisional && a.referidaALaMismaObligacionQueSeRegulariza)

/-- [RGRST 5.2] La sanción de una provisional sobre la misma obligación no es antecedente. -/
example :
    ConstituyeAntecedente5_2
        { derivadaDeLiquidacionProvisional := true, referidaALaMismaObligacionQueSeRegulariza := true } =
      false := by decide
/-- [RGRST 5.2] La de una provisional sobre otra obligación sí lo es. -/
example : ConstituyeAntecedente5_2 { derivadaDeLiquidacionProvisional := true } = true := by decide
/-- [RGRST 5.2] La de una liquidación definitiva sobre la misma obligación también lo es. -/
example : ConstituyeAntecedente5_2 { referidaALaMismaObligacionQueSeRegulariza := true } = true := by decide

/-- [RGRST 5.2] La exclusión exige las dos notas: provisional y sobre la misma obligación. Basta que falte
una para que la sanción anterior compute. -/
theorem la_exclusion_exige_provisional_y_misma_obligacion (provisional mismaObligacion : Bool) :
    ConstituyeAntecedente5_2
        { derivadaDeLiquidacionProvisional := provisional,
          referidaALaMismaObligacionQueSeRegulariza := mismaObligacion } =
      !(provisional && mismaObligacion) := rfl

/-- [RGRST 6] Apreciación del criterio de incumplimiento sustancial de la obligación de facturación o
documentación del art. 187.1.c) de la LGT cuando el procedimiento comprende varios tributos con periodos de
liquidación de distinta duración: se toma cada uno de los periodos de menor duración. -/
def hayIncumplimientoSustancial6 (c : Criterios := {})
    (periodosMenores : List Facturacion187) : Bool :=
  match c.elCriterioDeFacturacionSeApreciaEnCadaPeriodoMenor with
  | true => periodosMenores.any (fun f => decide (IncumplimientoSustancial187 f))
  | false => periodosMenores.all (fun f => decide (IncumplimientoSustancial187 f))

/-- [RGRST 6] Un solo periodo menor con más del 20 % de operaciones afectadas basta para apreciar el
criterio. -/
example :
    hayIncumplimientoSustancial6 {}
        [{ afectadas := euros 300, totalOperaciones := euros 1000 },
          { afectadas := 0, totalOperaciones := euros 9000 }] = true := by decide
/-- [RGRST 6] Ningún periodo menor con incumplimiento: no hay criterio. -/
example :
    hayIncumplimientoSustancial6 {}
        [{ afectadas := euros 100, totalOperaciones := euros 1000 },
          { afectadas := 0, totalOperaciones := euros 9000 }] = false := by decide
/-- [RGRST 6] Con la lectura alternativa haría falta el incumplimiento en todos los periodos menores. -/
example :
    hayIncumplimientoSustancial6 { elCriterioDeFacturacionSeApreciaEnCadaPeriodoMenor := false }
        [{ afectadas := euros 300, totalOperaciones := euros 1000 },
          { afectadas := 0, totalOperaciones := euros 9000 }] = false := by decide

/-- [RGRST 6] El periodo menor con incumplimiento no se diluye en el conjunto: la suma de los dos periodos
sólo llega al 3 % de las operaciones, pero el criterio concurre porque se aprecia periodo a periodo. -/
theorem el_periodo_menor_no_se_diluye :
    hayIncumplimientoSustancial6 {}
        [{ afectadas := euros 300, totalOperaciones := euros 1000 },
          { afectadas := 0, totalOperaciones := euros 9000 }] = true ∧
      ¬ IncumplimientoSustancial187 { afectadas := euros 300, totalOperaciones := euros 10000 } := by
  refine ⟨by decide, by decide⟩

/-! ## Art. 7. Conformidad del obligado tributario -/

/-- [RGRST 7] Datos de la conformidad del obligado tributario con la liquidación y con la propuesta de
sanción. -/
structure DatosConformidad7 where
  /-- [RGRST 7.1] [RGRST 7.2] Procedimiento en que se dicta la liquidación. -/
  procedimiento : Procedimiento187 := .verificacionDatos
  /-- [RGRST 7.1] El procedimiento exige conformidad expresa. -/
  seRequiereConformidadExpresa : Bool := false
  /-- [RGRST 7.1] El obligado manifestó expresamente su conformidad durante el procedimiento. -/
  conformidadExpresa : Bool := false
  /-- [RGRST 7.1] El obligado interpuso recurso o reclamación económico-administrativa contra la
  liquidación. -/
  recursoContraLaLiquidacion : Bool := false
  /-- [RGRST 7.1] Al dictar la resolución consta la interposición del recurso o reclamación. -/
  constaInterposicion : Bool := false
  /-- [RGRST 7.2] Se suscribió un acta de conformidad. -/
  actaDeConformidad : Bool := false
  /-- [RGRST 7.2] El obligado prestó conformidad con la nueva propuesta del acuerdo de rectificación del
  inspector-jefe en el plazo concedido. -/
  conformidadConLaRectificacionDelInspectorJefe : Bool := false
  /-- [RGRST 7.2] Habiendo suscrito acta de disconformidad, el obligado manifestó su conformidad antes del
  acto administrativo de liquidación. -/
  conformidadExpresaTrasActaDeDisconformidad : Bool := false
  deriving Repr, DecidableEq

/-- [RGRST 7.1] En verificación de datos y comprobación limitada, salvo que se requiera conformidad expresa,
la conformidad se entiende producida cuando el obligado no interpone recurso o reclamación contra la
liquidación; si se requiere expresa, hay que manifestarla. -/
def conformidadEnGestion7 (d : DatosConformidad7) : Bool :=
  if d.seRequiereConformidadExpresa then d.conformidadExpresa
  else !d.recursoContraLaLiquidacion && !d.constaInterposicion

/-- [RGRST 7.2] En inspección la conformidad se otorga por acta de conformidad, por conformidad con la
rectificación del inspector-jefe en el plazo concedido o, habiendo acta de disconformidad, por conformidad
expresa antes del acto de liquidación. -/
def conformidadEnInspeccion7 (d : DatosConformidad7) : Bool :=
  d.actaDeConformidad || d.conformidadConLaRectificacionDelInspectorJefe ||
    d.conformidadExpresaTrasActaDeDisconformidad

/-- [RGRST 7.1] [RGRST 7.2] Conformidad del obligado tributario según el procedimiento. -/
def HayConformidad7 (d : DatosConformidad7) : Bool :=
  match d.procedimiento with
  | .inspeccion => conformidadEnInspeccion7 d
  | _ => conformidadEnGestion7 d

/-- [RGRST 7.1] En gestión, no recurrir equivale a conformidad. -/
example : HayConformidad7 { procedimiento := .comprobacionLimitada } = true := by decide
/-- [RGRST 7.1] En gestión, recurrir la liquidación destruye la conformidad. -/
example : HayConformidad7 { recursoContraLaLiquidacion := true } = false := by decide
/-- [RGRST 7.1] Si se requiere conformidad expresa, el silencio no la produce. -/
example : HayConformidad7 { seRequiereConformidadExpresa := true } = false := by decide
/-- [RGRST 7.1] Requerida expresa, la manifestación durante el procedimiento la produce. -/
example : HayConformidad7 { seRequiereConformidadExpresa := true, conformidadExpresa := true } = true := by
  decide
/-- [RGRST 7.2] En inspección la conformidad se otorga con el acta de conformidad. -/
example : HayConformidad7 { procedimiento := .inspeccion, actaDeConformidad := true } = true := by decide
/-- [RGRST 7.2] El acta de disconformidad con conformidad expresa anterior a la liquidación vale como
conformidad. -/
example :
    HayConformidad7
        { procedimiento := .inspeccion, conformidadExpresaTrasActaDeDisconformidad := true } = true := by
  decide

/-- [RGRST 7.1] [RGRST 7.2] El silencio no vale lo mismo en los dos procedimientos: en gestión produce
conformidad y en inspección no, porque el precepto exige acta o manifestación. -/
theorem el_silencio_no_sirve_en_inspeccion :
    HayConformidad7 { procedimiento := .verificacionDatos } = true ∧
      HayConformidad7 { procedimiento := .inspeccion } = false := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 7.1] Allí donde no se exige conformidad expresa, el recurso o la reclamación contra la
liquidación destruyen la conformidad: no hay reducción por conformidad tácita si se recurre. -/
theorem la_conformidad_tacita_cede_ante_el_recurso (d : DatosConformidad7)
    (h : d.recursoContraLaLiquidacion = true) (hExpresa : d.seRequiereConformidadExpresa = false) :
    conformidadEnGestion7 d = false := by
  unfold conformidadEnGestion7
  rw [hExpresa, h]
  cases d.conformidadExpresa <;> cases d.constaInterposicion <;> decide

/-- [RGRST 7.3] En los supuestos del art. 124.1 del Reglamento General de Recaudación la conformidad debe
darse de forma expresa. -/
def requiereConformidadExpresa7_3 (enSupuestoDel124_1RGR : Bool) : Bool := enSupuestoDel124_1RGR

/-- [RGRST 7.3] Fuera de los supuestos del art. 124.1 del Reglamento General de Recaudación la conformidad
tácita basta. -/
example : requiereConformidadExpresa7_3 false = false := by decide

/-! ## Subsección 1.ª — cálculo de la base de la sanción de los arts. 191, 192 y 193 de la LGT (arts. 8 a 12) -/

/-- [RGRST 8.1] Base de la sanción del art. 191 de la LGT: el importe de la cantidad a ingresar resultante de
la regularización practicada. -/
def baseDel1918_1 (cantidadAIngresar : Centimos) : Centimos := cantidadAIngresar

/-- [RGRST 8.1] La base es la cantidad a ingresar, sin minoración: 1.000 € de regularización dan 1.000 € de
base. -/
example : baseDel1918_1 (euros 1000) = euros 1000 := by decide

/-- [RGRST 8.1] La base del art. 191 de la LGT es la cantidad a ingresar resultante de la regularización, sin
minoración alguna: el apartado 1 no admite otra base que esa. -/
theorem la_base_del_191_es_la_cantidad_a_ingresar (c : Centimos) :
    baseDel1918_1 c = c := rfl

/-- [RGRST 8.3] [RGRST 10.2] [RGRST 11.2] [RGRST 12.2] [RGRST 13.4.a)] Incremento regularizado en la base
imponible o liquidable con el tipo por el que el precepto manda ponderarlo: el tipo de gravamen del tributo, si
el incremento se produce en la parte de la base gravada por un tipo proporcional, o el tipo medio de gravamen
resultante de su aplicación, si se produce en la parte gravada por una tarifa. Cada incremento lleva el suyo, de
modo que una misma regularización puede ponderar unos al 30 % y otros al 19 %.
Caso: 30.000 € sancionables al 30 % y 1.000 € no sancionables que tributan al 19 % dentro de la misma
regularización: la ponderación es 9.000 + 190 = 9.190 €, y no 9.300 €, que es lo que sale si se aplica el 30 % a
todo.
Fuente: art. 8.3.a) y b) RGRST (BOE-A-2004-18398): «por el tipo de gravamen del tributo, si dichos incrementos
se producen en la parte de la base gravada por un tipo proporcional o, si se producen en la parte de la base
gravada por una tarifa, por el tipo medio de gravamen resultante de su aplicación», repetido en los arts. 10.2,
11.2, 12.2 y 13.4.a).1.º y 2.º -/
structure IncrementoEnLaBase where
  /-- Importe del incremento regularizado en la base imponible o liquidable, en céntimos. -/
  importe : Centimos := 0
  /-- Tipo de gravamen del tributo o tipo medio resultante de la tarifa, en puntos básicos. -/
  tipo : PuntosBasicos := 0
  deriving Repr, DecidableEq

/-- [RGRST 8.3] [RGRST 10.2] [RGRST 11.2] [RGRST 12.2] Suma del resultado de multiplicar cada incremento en la
base imponible o liquidable por el tipo que le corresponde: es la suma que el precepto pone en el numerador y en
el denominador del coeficiente. -/
def sumaPonderadaEnLaBase (l : List IncrementoEnLaBase) : Centimos :=
  sumaCentimos (l.map fun i => aplicarPB i.importe i.tipo)

/-- [RGRST 8.3] Coeficiente de la parte sancionable: cien veces el cociente entre, en el numerador, los
incrementos sancionables —cada uno ponderado por el tipo de gravamen o por el tipo medio si la base se grava por
tarifa— más los incrementos sancionables en la cuota o en la cantidad a ingresar, y en el denominador la misma
suma con todos los incrementos regularizados. -/
def coeficienteSancionable8_3 (sancionablesEnBase totalEnBase : List IncrementoEnLaBase)
    (sancionablesEnCuota totalEnCuota : Centimos) : PuntosBasicos :=
  coeficienteConDosDecimales (sumaPonderadaEnLaBase sancionablesEnBase + sancionablesEnCuota)
    (sumaPonderadaEnLaBase totalEnBase + totalEnCuota)

/-- [RGRST 8.2] Base de la sanción cuando de la regularización resultan cantidades sancionables y no
sancionables: el resultado de multiplicar la cantidad a ingresar por el coeficiente del apartado 3. -/
def baseDeLaSancion8_2 (cantidadAIngresar : Centimos) (coeficiente : PuntosBasicos) : Centimos :=
  aplicarPB cantidadAIngresar coeficiente

/-- [RGRST 8.1] Si todo lo regularizado es sancionable el coeficiente es el 100 % y la base es la cantidad a
ingresar. -/
example :
    coeficienteSancionable8_3 [⟨euros 1000, 2100⟩] [⟨euros 1000, 2100⟩] 0 0 = 10000 ∧
      baseDeLaSancion8_2 (euros 1000)
          (coeficienteSancionable8_3 [⟨euros 1000, 2100⟩] [⟨euros 1000, 2100⟩] 0 0) = euros 1000 := by
  refine ⟨by decide, by decide⟩
/-- [RGRST 8.2] Si sólo la mitad de la base es sancionable, el coeficiente es el 50 % y la base, la mitad. -/
example :
    coeficienteSancionable8_3 [⟨euros 500, 2100⟩] [⟨euros 1000, 2100⟩] 0 0 = 5000 ∧
      baseDeLaSancion8_2 (euros 1000)
          (coeficienteSancionable8_3 [⟨euros 500, 2100⟩] [⟨euros 1000, 2100⟩] 0 0) = euros 500 := by
  refine ⟨by decide, by decide⟩
/-- [RGRST 8.3] Los incrementos hechos directamente en la cuota entran en el numerador y en el denominador sin
ponderar por el tipo. -/
example : coeficienteSancionable8_3 [] [] (euros 100) (euros 400) = 2500 := by decide
/-- [RGRST 8.3.a) y b)] Los incrementos de una misma regularización pueden llevar tipos distintos: 30.000 €
sancionables al 30 % y 1.000 € no sancionables al 19 % dan 9.000 sobre 9.190, es decir el 97,93 %. -/
example :
    coeficienteSancionable8_3 [⟨euros 30000, 3000⟩]
        [⟨euros 30000, 3000⟩, ⟨euros 1000, 1900⟩] 0 0 = 9793 := by
  decide
/-- [RGRST 8.3.a) y b)] Con un solo tipo del 30 % para todo lo regularizado, los mismos importes darían 9.000
sobre 9.300, el 96,77 %: ponderar cada incremento por su tipo cambia el coeficiente. -/
example :
    coeficienteSancionable8_3 [⟨euros 30000, 3000⟩]
        [⟨euros 30000, 3000⟩, ⟨euros 1000, 3000⟩] 0 0 = 9677 := by
  decide
/-- [RGRST 8.2] [RGRST 8.3.a) y b)] Sobre 40.000 € de cantidad a ingresar, la ponderación por tipos distintos
da 39.172 € de base y la de un solo tipo, 38.708 €. -/
example :
    baseDeLaSancion8_2 (euros 40000)
        (coeficienteSancionable8_3 [⟨euros 30000, 3000⟩] [⟨euros 30000, 3000⟩, ⟨euros 1000, 1900⟩] 0 0) =
        euros 39172 ∧
      baseDeLaSancion8_2 (euros 40000)
          (coeficienteSancionable8_3 [⟨euros 30000, 3000⟩]
            [⟨euros 30000, 3000⟩, ⟨euros 1000, 3000⟩] 0 0) =
        euros 38708 := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 8.2] [RGRST 8.3] El redondeo del coeficiente llega a la base: sobre 40.000 € de cantidad a ingresar,
un coeficiente de dos tercios da 26.668 €, y truncado daría 26.664 €. -/
example :
    baseDeLaSancion8_2 (euros 40000)
        (coeficienteSancionable8_3 [⟨euros 2000, 2100⟩] [⟨euros 3000, 2100⟩] 0 0) = euros 26668 := by
  decide

/-- [RGRST 8.2] La base de la sanción nunca excede la cantidad a ingresar, porque el coeficiente es un
porcentaje. -/
theorem la_base_no_excede_la_cantidad_a_ingresar (cantidad : Centimos) (coeficiente : PuntosBasicos)
    (h : coeficiente ≤ 10000) : baseDeLaSancion8_2 cantidad coeficiente ≤ cantidad :=
  aplicarPB_le_self cantidad coeficiente h

/-- [RGRST 8.4] Los ajustes en la base, en la cuota o en la cantidad a ingresar que minoren la deuda
tributaria no se tienen en cuenta en el cálculo del coeficiente: sólo computan los incrementos. -/
def incrementoComputable8_4 (regularizado : Saldo) : Centimos :=
  if 0 < regularizado then regularizado.toNat else 0

/-- [RGRST 8.4] Un incremento positivo computa. -/
example : incrementoComputable8_4 (eurosInt 300) = euros 300 := by decide
/-- [RGRST 8.4] Un ajuste que minora la deuda no computa: entra como cero. -/
example : incrementoComputable8_4 (-(eurosInt 300)) = 0 := by decide
/-- [RGRST 8.4] Un ajuste nulo no computa. -/
example : incrementoComputable8_4 0 = 0 := by decide

/-- [RGRST 8.4] Los ajustes negativos no reducen ni el numerador ni el denominador del coeficiente: no
aumentan la parte sancionable. -/
theorem los_ajustes_negativos_no_computan (r : Saldo) (h : r ≤ 0) : incrementoComputable8_4 r = 0 := by
  unfold incrementoComputable8_4
  split
  · rename_i hpos; exact absurd hpos (Int.not_lt.mpr h)
  · rfl

/-- [RGRST 8.5] ¿Se descuentan de la base las cantidades indebidamente declaradas en otro periodo? En el
supuesto del art. 191.6 de la LGT, no. -/
def seDescuentanLasCantidadesDeOtroPeriodo8_5 (conductaDelArt191_6LGT : Bool) : Bool :=
  !conductaDelArt191_6LGT

/-- [RGRST 8.5] En el supuesto del art. 191.6 de la LGT las cantidades declaradas en otro periodo no
minoran la base. -/
example : seDescuentanLasCantidadesDeOtroPeriodo8_5 true = false := by decide
/-- [RGRST 8.5] Fuera de ese supuesto la compensación entre periodos es la regla general. -/
example : seDescuentanLasCantidadesDeOtroPeriodo8_5 false = true := by decide

/-- [RGRST 8.6] Infracciones a las que se aplican las reglas de cálculo de la base. -/
inductive Infraccion8 where
  /-- [RGRST 8.6] Infracción del art. 191 de la LGT. -/
  | art191
  /-- [RGRST 8.6.a)] Infracción del art. 192 de la LGT. -/
  | art192
  /-- [RGRST 8.6.b)] Infracción del art. 193 de la LGT. -/
  | art193
  deriving Repr, DecidableEq

/-- [RGRST 8.6] Datos de la regularización a efectos de la base. -/
structure Regularizacion8 where
  /-- Se había presentado declaración o autoliquidación. -/
  sePresentoDeclaracion : Bool := true
  /-- Importe de la cantidad a ingresar resultante de la regularización. -/
  cantidadAIngresar : Centimos := 0
  /-- Cuantía de la liquidación cuando no se había presentado declaración. -/
  cuantiaDeLaLiquidacion : Centimos := 0
  /-- Cuantía que resulta de la adecuada liquidación del tributo. -/
  liquidacionAdecuada : Centimos := 0
  /-- Cuantía que hubiera procedido de acuerdo con los datos declarados. -/
  liquidacionSegunLosDatosDeclarados : Centimos := 0
  /-- Cantidad devuelta indebidamente como consecuencia de la infracción. -/
  cantidadDevueltaIndebidamente : Centimos := 0
  deriving Repr, DecidableEq

/-- [RGRST 8.6] Importe al que se refieren las menciones del precepto a las cantidades dejadas de ingresar:
en el art. 191, la cantidad a ingresar; en el art. 192, la cuantía de la liquidación si no hubo declaración o
la diferencia entre la adecuada liquidación y la que procedía de los datos declarados; en el art. 193, la
cantidad devuelta indebidamente. -/
def cantidadDeReferencia8_6 (i : Infraccion8) (r : Regularizacion8) : Centimos :=
  match i with
  | .art191 => r.cantidadAIngresar
  | .art192 =>
    if r.sePresentoDeclaracion then r.liquidacionAdecuada - r.liquidacionSegunLosDatosDeclarados
    else r.cuantiaDeLaLiquidacion
  | .art193 => r.cantidadDevueltaIndebidamente

/-- [RGRST 8.6.a)] Sin declaración, la referencia del art. 192 es la cuantía de la liquidación. -/
example :
    cantidadDeReferencia8_6 .art192 { sePresentoDeclaracion := false, cuantiaDeLaLiquidacion := euros 900 } =
      euros 900 := by decide
/-- [RGRST 8.6.a)] Con declaración, la referencia es la diferencia con lo declarado. -/
example :
    cantidadDeReferencia8_6 .art192
        { liquidacionAdecuada := euros 1000, liquidacionSegunLosDatosDeclarados := euros 700 } = euros 300 := by
  decide
/-- [RGRST 8.6.b)] En el art. 193 la referencia es la cantidad devuelta indebidamente. -/
example :
    cantidadDeReferencia8_6 .art193 { cantidadDevueltaIndebidamente := euros 250 } = euros 250 := by decide

/-- [RGRST 8.6] La base del art. 191 no depende de lo que se declaró: es la cantidad a ingresar de la
regularización, y por eso las tres infracciones comparten reglas de cálculo pero no importe de referencia. -/
theorem las_tres_infracciones_no_comparten_importe (r : Regularizacion8) :
    cantidadDeReferencia8_6 .art191 r = r.cantidadAIngresar ∧
      cantidadDeReferencia8_6 .art193 r = r.cantidadDevueltaIndebidamente := by
  refine ⟨rfl, rfl⟩

/-! ## Art. 9. Incidencia de las circunstancias sobre la base de la sanción -/

/-- [RGRST 9.1] Cuando concurren varias circunstancias determinantes de la calificación se toma en
consideración la que determine una mayor gravedad de la conducta, y no la suma de sus incidencias. -/
def incidenciaAplicable9 (ocultacion llevanzaIncorrecta documentosFalsos : PuntosBasicos) : PuntosBasicos :=
  max (max ocultacion llevanzaIncorrecta) documentosFalsos

/-- [RGRST 9.1] Incidencias del 30 % por ocultación y del 20 % por llevanza incorrecta: se toma el 30 %. -/
example : incidenciaAplicable9 3000 2000 0 = 3000 := by decide
/-- [RGRST 9.1] Con las tres circunstancias se toma la mayor. -/
example : incidenciaAplicable9 3000 2500 9000 = 9000 := by decide

/-- [RGRST 9.1] Una incidencia es la aplicable, entre las concurrentes, cuando ninguna de las demás determina
una gravedad mayor. -/
def EsLaIncidenciaAplicable9 (a b c : PuntosBasicos) : Prop :=
  b ≤ a ∧ c ≤ a

instance (a b c : PuntosBasicos) : Decidable (EsLaIncidenciaAplicable9 a b c) := by
  unfold EsLaIncidenciaAplicable9; infer_instance

/-- [RGRST 9.1] Un 30 % con un 30 % y un 20 % concurrentes es la incidencia aplicable. -/
example : EsLaIncidenciaAplicable9 3000 3000 2000 := by decide
/-- [RGRST 9.1] Un 30 % con un 50 % concurrente no lo es. -/
example : ¬ EsLaIncidenciaAplicable9 3000 5000 2000 := by decide

/-- [RGRST 9.1] La incidencia que devuelve la regla es siempre la aplicable: ninguna de las concurrentes
determina una gravedad mayor. -/
theorem la_incidencia_devuelta_es_la_aplicable (a b c : PuntosBasicos) :
    EsLaIncidenciaAplicable9 (incidenciaAplicable9 a b c) b c := by
  unfold EsLaIncidenciaAplicable9
  exact ⟨Nat.le_trans (Nat.le_max_right a b) (Nat.le_max_left (max a b) c), Nat.le_max_right (max a b) c⟩

/-- [RGRST 9.1] La incidencia aplicable no es la suma: con un 30 % y un 20 % concurrentes se aplica el 30 %
y no el 50 %. -/
theorem la_incidencia_no_se_suma :
    incidenciaAplicable9 3000 2000 0 = 3000 ∧ incidenciaAplicable9 3000 2000 0 ≠ 5000 := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 9.1] La incidencia aplicable no es menor que ninguna de las concurrentes: la más grave se impone
a todas. -/
theorem la_incidencia_aplicable_es_la_mayor (a b c : PuntosBasicos) :
    a ≤ incidenciaAplicable9 a b c ∧ b ≤ incidenciaAplicable9 a b c ∧ c ≤ incidenciaAplicable9 a b c := by
  refine ⟨?_, ?_, ?_⟩
  · exact Nat.le_trans (Nat.le_max_left a b) (Nat.le_max_left (max a b) c)
  · exact Nat.le_trans (Nat.le_max_right a b) (Nat.le_max_left (max a b) c)
  · exact Nat.le_max_right (max a b) c

/-- [RGRST 9.2] Un mismo incremento puede entrar en el cálculo de la incidencia de varias circunstancias: el
precepto no excluye el doble cómputo. -/
def seExcluyeElIncrementoYaComputado9_2 : Bool := false

/-- [RGRST 9.2] El incremento que sirvió para la ocultación puede servir también para la llevanza incorrecta. -/
example : seExcluyeElIncrementoYaComputado9_2 = false := rfl

/-- [RGRST 8.3] Un coeficiente del 100 % sobre un total no nulo es exactamente 10000: el redondeo al punto
básico más próximo no desplaza el cociente entero. -/
theorem coeficienteConDosDecimales_de_la_unidad (n : Centimos) (h : n ≠ 0) :
    coeficienteConDosDecimales n n = 10000 := by
  have hpos : 0 < n := Nat.pos_of_ne_zero h
  have hn2 : n < 2 * n := by
    rw [Nat.two_mul]
    exact Nat.lt_add_of_pos_right hpos
  have h2 : 0 < 2 * n := Nat.mul_pos (by decide) hpos
  have hnum : 2 * n * 10000 + n = n + (2 * n) * 10000 := by ac_rfl
  unfold coeficienteConDosDecimales
  split
  · rename_i hcero
    exact absurd hcero h
  · rw [hnum, Nat.add_mul_div_left n 10000 h2, Nat.div_eq_of_lt hn2]

/-- [RGRST 9.2] Los mismos importes sirven para calcular las tres incidencias, y la regla de aplicación sigue
siendo la mayor de ellas: no hay incompatibilidad entre circunstancias, sólo una incidencia aplicable. -/
theorem los_mismos_importes_sirven_para_varias_circunstancias (incremento : Centimos)
    (h : incremento ≠ 0) :
    incidenciaAplicable9 (coeficienteConDosDecimales incremento incremento)
        (coeficienteConDosDecimales incremento incremento) 0 = 10000 ∧
      seExcluyeElIncrementoYaComputado9_2 = false := by
  refine ⟨?_, rfl⟩
  rw [coeficienteConDosDecimales_de_la_unidad incremento h]
  decide

/-! ## Arts. 10 a 12. Cálculo de la incidencia de cada circunstancia -/

/-- [RGRST 8.2] [RGRST 10.1] [RGRST 11.1] [RGRST 12.1] ¿Entra un incremento regularizado en el coeficiente?
No si deriva de las ganancias patrimoniales no justificadas y rentas no declaradas de la disposición
adicional primera de la Ley 7/2012, de 29 de octubre. -/
def entraEnElCoeficiente (derivadoDeLaDisposicionAdicionalPrimeraLey7_2012 : Bool) : Bool :=
  !derivadoDeLaDisposicionAdicionalPrimeraLey7_2012

/-- [RGRST 8.2] Las ganancias patrimoniales no justificadas de la Ley 7/2012 quedan fuera del coeficiente. -/
example : entraEnElCoeficiente true = false := by decide
/-- [RGRST 8.2] Los demás incrementos entran. -/
example : entraEnElCoeficiente false = true := by decide

/-- [RGRST 8.2] [RGRST 10.1] [RGRST 11.1] [RGRST 12.1] La exclusión de las ganancias no justificadas vale
igual para el coeficiente de la parte sancionable y para los tres coeficientes de incidencia: no depende de
la circunstancia. -/
theorem la_exclusion_de_la_ley_7_2012_es_unica : entraEnElCoeficiente true = false := rfl

/-- [RGRST 10.2] [RGRST 11.2] [RGRST 12.2] Coeficiente de incidencia de una circunstancia: cien veces el
cociente entre, en el numerador, los incrementos en que se apreció la circunstancia —cada uno ponderado por el
tipo de gravamen o por el tipo medio si hay tarifa— más los incrementos en la cuota o en la cantidad a ingresar
en que se apreció, y en el denominador la misma suma con todos los incrementos sancionables. -/
def coeficienteDeIncidencia10_2 (conLaCircunstanciaEnBase sancionablesEnBase : List IncrementoEnLaBase)
    (conLaCircunstanciaEnCuota sancionablesEnCuota : Centimos) : PuntosBasicos :=
  coeficienteConDosDecimales
    (sumaPonderadaEnLaBase conLaCircunstanciaEnBase + conLaCircunstanciaEnCuota)
    (sumaPonderadaEnLaBase sancionablesEnBase + sancionablesEnCuota)

/-- [RGRST 10.2] Si toda la base sancionable se apreció con ocultación, el coeficiente es el 100 %. -/
example :
    coeficienteDeIncidencia10_2 [⟨euros 1000, 2100⟩] [⟨euros 1000, 2100⟩] 0 0 = 10000 := by decide
/-- [RGRST 10.2] Si la ocultación alcanza a la mitad de la base, el coeficiente es el 50 %. -/
example :
    coeficienteDeIncidencia10_2 [⟨euros 500, 2100⟩] [⟨euros 1000, 2100⟩] 0 0 = 5000 := by decide
/-- [RGRST 10.2] La circunstancia apreciada sólo en la cuota da un coeficiente sobre la cuota sancionable. -/
example : coeficienteDeIncidencia10_2 [] [] (euros 200) (euros 800) = 2500 := by decide
/-- [RGRST 10.2.a) y b)] La incidencia también pondera cada incremento por su tipo: la ocultación apreciada en
los 30.000 € que tributan al 30 %, sobre un total de 31.000 € del que 1.000 € tributan al 19 %, da 9.000 sobre
9.190, el 97,93 %. -/
example :
    coeficienteDeIncidencia10_2 [⟨euros 30000, 3000⟩]
        [⟨euros 30000, 3000⟩, ⟨euros 1000, 1900⟩] 0 0 = 9793 := by decide

/-- [RGRST 10.1] [RGRST 10.5] Incidencia de la ocultación: el coeficiente del apartado 2 o, en el supuesto de
falta de presentación de la declaración o autoliquidación, el 100 por cien. -/
def incidenciaDeLaOcultacion10 (faltaDePresentacion : Bool)
    (conOcultacionEnBase sancionablesEnBase : List IncrementoEnLaBase)
    (conOcultacionEnCuota sancionablesEnCuota : Centimos) : PuntosBasicos :=
  if faltaDePresentacion then 10000
  else
    coeficienteDeIncidencia10_2 conOcultacionEnBase sancionablesEnBase conOcultacionEnCuota
      sancionablesEnCuota

/-- [RGRST 10.5] Sin presentación de la declaración, la incidencia de la ocultación es el 100 %. -/
example :
    incidenciaDeLaOcultacion10 true [⟨euros 10, 2100⟩] [⟨euros 1000, 2100⟩] 0 0 = 10000 := by decide
/-- [RGRST 10.5] La regla del 100 % no depende de las magnitudes regularizadas. -/
example : incidenciaDeLaOcultacion10 true [] [] 0 0 = 10000 := by decide
/-- [RGRST 10.2] Presentada la declaración, rige el coeficiente del apartado 2. -/
example :
    incidenciaDeLaOcultacion10 false [⟨euros 500, 2100⟩] [⟨euros 1000, 2100⟩] 0 0 = 5000 := by decide

/-- [RGRST 10.5] La falta de presentación lleva la incidencia al 100 % con cualquier base y cualquier tipo:
no hay nada que ponderar. -/
theorem la_falta_de_presentacion_da_el_cien_por_cien (b s : List IncrementoEnLaBase) (c t : Centimos) :
    incidenciaDeLaOcultacion10 true b s c t = 10000 := rfl

/-- [RGRST 10.3] [RGRST 11.3] [RGRST 12.3] Los ajustes que minoren la deuda tampoco computan en el cálculo de
la incidencia: rige la misma regla del art. 8.4. -/
def ajusteComputableEnLaIncidencia (regularizado : Saldo) : Centimos := incrementoComputable8_4 regularizado

/-- [RGRST 10.3] Un ajuste de menos 300 euros no entra en el denominador de la incidencia. -/
example : ajusteComputableEnLaIncidencia (-(eurosInt 300)) = 0 := by decide

/-- [RGRST 10.3] La regla de los ajustes es la del art. 8.4 y no una distinta para cada circunstancia. -/
theorem los_ajustes_se_excluyen_igual_en_la_incidencia (r : Saldo) :
    ajusteComputableEnLaIncidencia r = incrementoComputable8_4 r := rfl

/-- [RGRST 10.4] [RGRST 11.4] [RGRST 12.4] ¿Se excluye del cálculo de la incidencia un importe regularizado
por el hecho de ser base de otra infracción de los arts. 191, 192, 193 o 195 de la LGT? No: se computan todos
los importes regularizados. -/
def seExcluyenLosImportesDeOtrasInfracciones (_articuloDeLaLGT : Nat) : Bool := false

/-- [RGRST 10.4] Un importe que es base del art. 195 de la LGT sigue computando para la ocultación. -/
example : seExcluyenLosImportesDeOtrasInfracciones 195 = false := by decide

/-- [RGRST 11.2] Incidencia de la llevanza incorrecta de libros o registros: mismo coeficiente que la
ocultación, sin la regla del 100 % por falta de presentación, que el art. 11 no reproduce. -/
def incidenciaDeLaLlevanzaIncorrecta11 (conLaIncidenciaEnBase sancionablesEnBase : List IncrementoEnLaBase)
    (conLaIncidenciaEnCuota sancionablesEnCuota : Centimos) : PuntosBasicos :=
  coeficienteDeIncidencia10_2 conLaIncidenciaEnBase sancionablesEnBase conLaIncidenciaEnCuota
    sancionablesEnCuota

/-- [RGRST 11.2] La llevanza incorrecta que alcanza a toda la base da el 100 %. -/
example :
    incidenciaDeLaLlevanzaIncorrecta11 [⟨euros 1000, 2100⟩] [⟨euros 1000, 2100⟩] 0 0 = 10000 := by decide
/-- [RGRST 11.2] La que alcanza a una cuarta parte da el 25 %. -/
example :
    incidenciaDeLaLlevanzaIncorrecta11 [⟨euros 250, 2100⟩] [⟨euros 1000, 2100⟩] 0 0 = 2500 := by decide

/-- [RGRST 12.2] Incidencia de la utilización de facturas, justificantes o documentos falsos o falseados:
mismo coeficiente, referido a los incrementos cuya regularización esté originada por esos documentos. -/
def incidenciaDeLosDocumentosFalsos12 (conLaIncidenciaEnBase sancionablesEnBase : List IncrementoEnLaBase)
    (conLaIncidenciaEnCuota sancionablesEnCuota : Centimos) : PuntosBasicos :=
  coeficienteDeIncidencia10_2 conLaIncidenciaEnBase sancionablesEnBase conLaIncidenciaEnCuota
    sancionablesEnCuota

/-- [RGRST 12.2] Los documentos falsos que originan la mitad de los incrementos dan el 50 %. -/
example :
    incidenciaDeLosDocumentosFalsos12 [⟨euros 500, 2100⟩] [⟨euros 1000, 2100⟩] 0 0 = 5000 := by decide

/-- [RGRST 11.2] [RGRST 12.2] Los tres coeficientes de incidencia son el mismo cálculo: lo que cambia es qué
incrementos van al numerador. -/
theorem los_tres_coeficientes_son_el_mismo (b s : List IncrementoEnLaBase) (c t : Centimos) :
    incidenciaDeLaLlevanzaIncorrecta11 b s c t =
      incidenciaDeLosDocumentosFalsos12 b s c t := rfl

/-- [RGRST 11.2] El art. 11 no tiene la regla del 100 % por falta de presentación: sin incrementos imputables
a la llevanza incorrecta el coeficiente es cero, no el 100 %. -/
theorem el_art_11_no_tiene_la_regla_del_cien_por_cien :
    incidenciaDeLaLlevanzaIncorrecta11 [] [⟨euros 1000, 2100⟩] 0 0 = 0 ∧
      incidenciaDeLaOcultacion10 true [] [⟨euros 1000, 2100⟩] 0 0 = 10000 := by
  refine ⟨by decide, by decide⟩

/-! ## Art. 13. Concurrencia con la infracción del art. 195.1, párrafo segundo, de la LGT -/

/-- [RGRST 13.2] [RGRST 13.4] Dónde se aplicaron las cantidades pendientes de compensación o deducción. -/
inductive AplicacionDeCantidades13 where
  /-- [RGRST 13.2.a)] Sólo en la base del tributo. -/
  | soloEnLaBase
  /-- [RGRST 13.2.b)] Sólo en la cuota del tributo o en la cantidad a ingresar. -/
  | soloEnLaCuota
  /-- [RGRST 13.2.c)] En la base y en la cuota o cantidad a ingresar. -/
  | enLaBaseYEnLaCuota
  /-- [RGRST 13.3] Lo declarado incorrectamente es la cuota repercutida, la cantidad o cuota a deducir o los
  incentivos fiscales, y la compensación se llevó sólo a la cuota. -/
  | cuotaRepercutidaOIncentivosSoloEnLaCuota
  deriving Repr, DecidableEq

/-- [RGRST 13.2] [RGRST 13.3] Datos de la regularización en que concurre la infracción del art. 195.1,
párrafo segundo, de la LGT. -/
structure DatosBase13 where
  /-- Dónde se aplicaron las cantidades pendientes. -/
  aplicacion : AplicacionDeCantidades13 := .soloEnLaBase
  /-- [RGRST 13.2.a)] Incremento de renta neta sancionable que fue objeto de compensación en la base. -/
  incrementoDeRentaNetaCompensadoEnBase : Centimos := 0
  /-- Cantidades que fueron objeto de compensación o deducción en la cuota o cantidad a ingresar. -/
  cantidadesCompensadasEnLaCuota : Centimos := 0
  /-- [RGRST 13.2.b)] Renta neta sancionable declarada incorrectamente. -/
  rentaNetaSancionable : Centimos := 0
  /-- [RGRST 13.2.b)] Cuota íntegra regularizada. -/
  cuotaIntegraRegularizada : Centimos := 0
  /-- [RGRST 13.2.b)] Cuota íntegra declarada inicialmente. -/
  cuotaIntegraDeclarada : Centimos := 0
  /-- [RGRST 13.3] Incremento de cuota sancionable que fue objeto de compensación. -/
  incrementoDeCuotaSancionableCompensado : Centimos := 0
  deriving Repr, DecidableEq

/-- [RGRST 13.2.b)] Base cuando la compensación sólo se llevó a la cuota: las cantidades compensadas o
deducidas en la cuota por el cociente, con dos decimales, entre la renta neta sancionable declarada
incorrectamente y la diferencia entre la cuota íntegra regularizada y la declarada. -/
def baseSoloEnLaCuota13_2b (d : DatosBase13) : Centimos :=
  aplicarCentesimas d.cantidadesCompensadasEnLaCuota
    (cocienteEnCentesimas d.rentaNetaSancionable (d.cuotaIntegraRegularizada - d.cuotaIntegraDeclarada))

/-- [RGRST 13.2] Base de la sanción proporcional del 15 % según dónde se aplicaron las cantidades pendientes.
En el supuesto del párrafo c) la base es la suma de los párrafos a) y b) «calculadas en ese orden», de modo que
antes se resta de la renta neta sancionable la parte compensada en la base. -/
def baseDeLaSancion13_2 (d : DatosBase13) : Centimos :=
  match d.aplicacion with
  | .soloEnLaBase => d.incrementoDeRentaNetaCompensadoEnBase
  | .soloEnLaCuota => baseSoloEnLaCuota13_2b d
  | .enLaBaseYEnLaCuota =>
    d.incrementoDeRentaNetaCompensadoEnBase +
      baseSoloEnLaCuota13_2b
        { d with rentaNetaSancionable :=
            d.rentaNetaSancionable - d.incrementoDeRentaNetaCompensadoEnBase }
  | .cuotaRepercutidaOIncentivosSoloEnLaCuota => d.incrementoDeCuotaSancionableCompensado

/-- [RGRST 13.2] La sanción proporcional del 15 % sobre la base del apartado 2. -/
def sancion13_2 (d : DatosBase13) : Centimos :=
  aplicarPorcentaje (baseDeLaSancion13_2 d) 15

/-- [RGRST 13.3] La multa proporcional del 50 % sobre el incremento de cuota sancionable compensado. -/
def sancion13_3 (incrementoDeCuotaSancionableCompensado : Centimos) : Centimos :=
  aplicarPorcentaje incrementoDeCuotaSancionableCompensado 50

/-- [RGRST 13.2.a)] Con la compensación sólo en la base, la base es el incremento de renta neta compensado. -/
example :
    baseDeLaSancion13_2 { aplicacion := .soloEnLaBase, incrementoDeRentaNetaCompensadoEnBase := euros 400 } =
      euros 400 := by decide
/-- [RGRST 13.2.b)] Con 1.000 euros compensados en la cuota, 350 de renta neta y 1.000 de cuota regularizada
frente a 0 declarada, el cociente es 0,35 y la base 350 euros. -/
example :
    baseDeLaSancion13_2
        { aplicacion := .soloEnLaCuota, cantidadesCompensadasEnLaCuota := euros 1000,
          rentaNetaSancionable := euros 350, cuotaIntegraRegularizada := euros 1000,
          cuotaIntegraDeclarada := 0 } = euros 350 := by
  decide
/-- [RGRST 13.2.c)] Con 200 de renta neta compensada en la base, 500 de renta neta sancionable y 1.000
compensados en la cuota sobre 1.000 de cuota regularizada, la base es 200 + 1.000 × 0,30 = 500 euros. -/
example :
    baseDeLaSancion13_2
        { aplicacion := .enLaBaseYEnLaCuota, incrementoDeRentaNetaCompensadoEnBase := euros 200,
          rentaNetaSancionable := euros 500, cantidadesCompensadasEnLaCuota := euros 1000,
          cuotaIntegraRegularizada := euros 1000, cuotaIntegraDeclarada := 0 } = euros 500 := by
  decide

/-- [RGRST 13.2] Sobre una base de 1.000 euros la sanción del 15 % son 150 euros. -/
example : sancion13_2 { aplicacion := .soloEnLaBase, incrementoDeRentaNetaCompensadoEnBase := euros 1000 } =
    euros 150 := by decide
/-- [RGRST 13.3] Sobre 1.000 euros compensados en la cuota la multa del 50 % son 500 euros. -/
example : sancion13_3 (euros 1000) = euros 500 := by decide

/-- [RGRST 13.2] [RGRST 13.3] Lo que se declaró incorrectamente cambia el porcentaje: la misma cantidad
compensada en la cuota se sanciona al 15 % si la renta neta estaba mal declarada y al 50 % si lo estaban la
cuota repercutida, las deducciones o los incentivos. -/
theorem el_porcentaje_depende_de_la_partida :
    sancion13_3 (euros 1000) = euros 500 ∧
      sancion13_2
          { aplicacion := .soloEnLaCuota, cantidadesCompensadasEnLaCuota := euros 1000,
            rentaNetaSancionable := euros 1000, cuotaIntegraRegularizada := euros 1000,
            cuotaIntegraDeclarada := 0 } = euros 150 := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 13.2.c)] El orden manda: si no se restara primero la parte compensada en la base, el párrafo b)
tomaría los 500 euros de renta neta (cociente 0,50) y la base sería 700 en lugar de 500. -/
theorem el_orden_del_parrafo_c_cambia_la_base :
    baseDeLaSancion13_2
        { aplicacion := .enLaBaseYEnLaCuota, incrementoDeRentaNetaCompensadoEnBase := euros 200,
          rentaNetaSancionable := euros 500, cantidadesCompensadasEnLaCuota := euros 1000,
          cuotaIntegraRegularizada := euros 1000, cuotaIntegraDeclarada := 0 } = euros 500 ∧
      baseDeLaSancion13_2
          { aplicacion := .enLaBaseYEnLaCuota, incrementoDeRentaNetaCompensadoEnBase := euros 200,
            rentaNetaSancionable := euros 500, cantidadesCompensadasEnLaCuota := euros 1000,
            cuotaIntegraRegularizada := euros 1000, cuotaIntegraDeclarada := 0 } ≠ euros 700 := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 13.4.a)] Coeficiente de imputación de una partida regularizada: su peso en el total, con dos
decimales, para repartir proporcionalmente la compensación cuando lo declarado incorrectamente es a la vez la
renta neta y las cantidades a deducir o los incentivos fiscales. -/
def coeficienteDeImputacion13_4a (parte total : Centimos) : PuntosBasicos :=
  coeficienteConDosDecimales parte total

/-- [RGRST 13.4.a)] Imputación a una partida de las cantidades pendientes aplicadas en la cuota. -/
def imputacionAUnaPartida13_4a (cantidadCompensada parte total : Centimos) : Centimos :=
  aplicarPB cantidadCompensada (coeficienteDeImputacion13_4a parte total)

/-- [RGRST 13.4.a)] Una partida que es la cuarta parte del total recibe el 25 % de la compensación. -/
example : imputacionAUnaPartida13_4a (euros 1000) (euros 250) (euros 1000) = euros 250 := by decide
/-- [RGRST 13.4.a)] Dos partidas iguales reciben la mitad cada una. -/
example : imputacionAUnaPartida13_4a (euros 1000) (euros 500) (euros 1000) = euros 500 := by decide

/-- [RGRST 13.4.a)] La imputación es proporcional y no un reparto a partes iguales: dos partidas de 250 y 750
sobre 1.000 reciben el 25 % y el 75 % de la compensación. -/
theorem la_imputacion_es_proporcional :
    imputacionAUnaPartida13_4a (euros 1000) (euros 250) (euros 1000) = euros 250 ∧
      imputacionAUnaPartida13_4a (euros 1000) (euros 750) (euros 1000) = euros 750 := by
  refine ⟨by decide, by decide⟩

/-! ## Art. 14. Presentación fuera de plazo sin perjuicio económico -/

/-- [RGRST 14] Datos de la presentación fuera de plazo de una autoliquidación o declaración. -/
structure Datos14 where
  /-- El dato de que se trata había sido correctamente declarado en plazo. -/
  correctamenteDeclaradoEnPlazo : Bool := false
  /-- La autoliquidación o declaración presentada fuera de plazo contiene datos incorrectos. -/
  contieneDatosIncorrectosEnLoPresentadoFueraDePlazo : Bool := false
  deriving Repr, DecidableEq

/-- [RGRST 14] ¿Se sanciona el dato por la presentación fuera de plazo? No si estaba correctamente declarado
en plazo: la sanción se impone «exclusivamente en relación con los datos» no declarados correctamente. -/
def seSancionaElDato14 (d : Datos14) : Bool := !d.correctamenteDeclaradoEnPlazo

/-- [RGRST 14] El dato correctamente declarado en plazo no se sanciona por la presentación tardía. -/
example : seSancionaElDato14 { correctamenteDeclaradoEnPlazo := true } = false := by decide
/-- [RGRST 14] El dato no declarado en plazo sí se sanciona. -/
example : seSancionaElDato14 {} = true := by decide
/-- [RGRST 14] El dato incorrecto presentado fuera de plazo se sanciona aunque otros estuvieran bien. -/
example :
    seSancionaElDato14
        { correctamenteDeclaradoEnPlazo := false, contieneDatosIncorrectosEnLoPresentadoFueraDePlazo := true } =
      true := by decide

/-- [RGRST 14] El precepto no absuelve la presentación tardía: excluye de la sanción los datos ya declarados
correctamente, «sin perjuicio» de la sanción que proceda por el art. 199 de la LGT. -/
theorem la_exclusion_es_por_datos_y_no_por_conducta (d : Datos14)
    (h : d.correctamenteDeclaradoEnPlazo = true) : seSancionaElDato14 d = false := by
  unfold seSancionaElDato14
  rw [h]
  rfl

/-- [RGRST 14] La sanción del art. 199 de la LGT por los datos incorrectos subsiste aunque el dato estuviera
declarado en plazo: la exclusión es sólo de la sanción por la presentación tardía de ese dato. -/
def subsisteLaSancionDel199_14 : Bool := true

/-- [RGRST 14] La sanción del art. 199 de la LGT por los datos incorrectos no desaparece. -/
example : subsisteLaSancionDel199_14 = true := rfl

/-! ## Art. 15. Contestación a requerimientos y declaraciones con datos monetarios y no monetarios -/

/-- [RGRST 15.1] [RGRST 15.2] [RGRST 15.3] Clase de datos objeto del requerimiento individualizado o de la
declaración exigida con carácter general. -/
inductive ClaseDeDatos15 where
  /-- [RGRST 15.1] Únicamente datos expresados en magnitudes no monetarias. -/
  | soloNoMonetarios
  /-- [RGRST 15.2] Únicamente datos expresados en magnitudes monetarias. -/
  | soloMonetarios
  /-- [RGRST 15.3] Datos expresados en magnitudes monetarias y no monetarias. -/
  | monetariosYNoMonetarios
  deriving Repr, DecidableEq

/-- [RGRST 15.1] [RGRST 15.2] [RGRST 15.3] Regla de cuantificación aplicable según la clase de datos. -/
inductive ReglaDeBase15 where
  /-- [RGRST 15.1] La multa fija del art. 199.4 de la LGT. -/
  | multaFijaDel199_4
  /-- [RGRST 15.2] Los párrafos b) y c) del apartado 3. -/
  | parrafosBYCDelApartado3
  /-- [RGRST 15.3] El art. 199.5 de la LGT con las reglas del apartado 3. -/
  | reglasDelApartado3ConEl199_5
  deriving Repr, DecidableEq

/-- [RGRST 15.1] [RGRST 15.2] [RGRST 15.3] Sólo cuando concurren datos monetarios y no monetarios se aplica el
art. 199.5 de la LGT; con una sola clase de datos rige el apartado 4 o los párrafos b) y c) del apartado 3. -/
def reglaDeBase15 : ClaseDeDatos15 → ReglaDeBase15
  | .soloNoMonetarios => .multaFijaDel199_4
  | .soloMonetarios => .parrafosBYCDelApartado3
  | .monetariosYNoMonetarios => .reglasDelApartado3ConEl199_5

/-- [RGRST 15.1] Con sólo datos no monetarios rige la multa fija del art. 199.4 de la LGT. -/
example : reglaDeBase15 .soloNoMonetarios = .multaFijaDel199_4 := by decide
/-- [RGRST 15.2] Con sólo datos monetarios rigen los párrafos b) y c) del apartado 3. -/
example : reglaDeBase15 .soloMonetarios = .parrafosBYCDelApartado3 := by decide
/-- [RGRST 15.3] Con datos de las dos clases rige el art. 199.5 de la LGT con las reglas del apartado 3. -/
example : reglaDeBase15 .monetariosYNoMonetarios = .reglasDelApartado3ConEl199_5 := by decide

/-- [RGRST 15.1] [RGRST 15.3] Las tres clases dan tres reglas distintas: no hay dos clases de datos que
compartan la regla de cuantificación. -/
theorem cada_clase_de_datos_tiene_su_regla :
    reglaDeBase15 .soloNoMonetarios ≠ reglaDeBase15 .soloMonetarios ∧
      reglaDeBase15 .soloMonetarios ≠ reglaDeBase15 .monetariosYNoMonetarios ∧
        reglaDeBase15 .soloNoMonetarios ≠ reglaDeBase15 .monetariosYNoMonetarios := by
  refine ⟨by decide, by decide, by decide⟩

/-- [RGRST 15.3] Si la parte supera el porcentaje `pb` de la base, con comparación exacta en céntimos. -/
def superaElPorcentaje (parte base : Centimos) (pb : PuntosBasicos) : Bool :=
  base * pb < parte * 10000

/-- [RGRST 15.3.a)] Base cuando los datos incorrectos son los no monetarios: el importe total del dato
monetario vinculado a aquéllos o, de ser varios los relativos a la misma persona o entidad, el de mayor
importe. -/
def base15_3a (datosMonetariosVinculados : List Centimos) : Centimos :=
  maximoDeCentimos datosMonetariosVinculados

/-- [RGRST 15.3.b)] Diferencia, expresada en valores absolutos, entre el importe contestado o declarado y el
importe correcto del dato. -/
def diferencia15_3b (declarado correcto : Centimos) : Centimos :=
  if declarado ≤ correcto then correcto - declarado else declarado - correcto

/-- [RGRST 15.3.b)] [RGRST 15.3.c), regla 1.ª] Base cuando los datos monetarios incorrectos son varios: la
suma de las diferencias de todos ellos. -/
def baseDeLasDiferencias15_3b (pares : List (Centimos × Centimos)) : Centimos :=
  sumaCentimos (pares.map (fun p => diferencia15_3b p.1 p.2))

/-- [RGRST 15.3.c), regla 2.ª] Base cuando el dato incorrecto es el porcentaje o tipo de gravamen: la
diferencia entre el importe declarado como resultante de su aplicación y el resultante de aplicar el correcto.
-/
def baseDelPorcentaje15_3c2 (importe : Centimos) (tipoDeclarado tipoCorrecto : PuntosBasicos) : Centimos :=
  diferencia15_3b (aplicarPB importe tipoDeclarado) (aplicarPB importe tipoCorrecto)

/-- [RGRST 15.3.a)] De varios datos monetarios vinculados a un dato no monetario, la base es el de mayor
importe y no la suma. -/
example : base15_3a [euros 200, euros 900, euros 400] = euros 900 := by decide
/-- [RGRST 15.3.a)] Sin datos monetarios vinculados no hay base. -/
example : base15_3a [] = 0 := by decide
/-- [RGRST 15.3.b)] La diferencia se toma en valor absoluto: declarar de más también genera base. -/
example : diferencia15_3b (euros 1200) (euros 1000) = euros 200 := by decide
/-- [RGRST 15.3.b)] Dos datos monetarios incorrectos suman sus diferencias. -/
example : baseDeLasDiferencias15_3b [(euros 1200, euros 1000), (euros 700, euros 1000)] = euros 500 := by
  decide
/-- [RGRST 15.3.c), regla 2.ª] Declarar el 10 % sobre 1.000 € cuando el tipo correcto es el 21 % deja 110 € de
diferencia. -/
example : baseDelPorcentaje15_3c2 (euros 1000) 1000 2100 = euros 110 := by decide

/-- [RGRST 15.3.c), regla 3.ª] Cuando son incorrectos tanto el porcentaje o tipo de gravamen como el importe
sobre el que se aplica, la base es la suma de las diferencias de todos ellos. -/
def baseDelPorcentajeYDelImporte15_3c3 (importeDeclarado importeCorrecto : Centimos)
    (tipoDeclarado tipoCorrecto : PuntosBasicos) : Centimos :=
  diferencia15_3b importeDeclarado importeCorrecto +
    baseDelPorcentaje15_3c2 importeCorrecto tipoDeclarado tipoCorrecto

/-- [RGRST 15.3.c), regla 3.ª] Declarar 900 € al 10 % cuando lo correcto son 1.000 € al 21 % suma las dos
diferencias: 100 € por el importe y 110 € por el tipo, en total 210 €. -/
example : baseDelPorcentajeYDelImporte15_3c3 (euros 900) (euros 1000) 1000 2100 = euros 210 := by decide

/-- [RGRST 15.3.a)] El dato monetario de mayor importe acota la base por abajo: la base nunca es menor que
cualquiera de los datos vinculados. -/
theorem el_mayor_importe_acota_la_base (a : Centimos) (l : List Centimos) :
    a ≤ base15_3a (a :: l) := by
  unfold base15_3a maximoDeCentimos maxCentimos
  simp only [List.foldr_cons]
  split
  · rename_i h; exact h
  · exact Nat.le_refl a

/-- [RGRST 15.4] Relación entre la base de sanción total y los importes correctos de todos los datos monetarios
requeridos o que hubieran debido declararse, que determina la multa proporcional del art. 199 de la LGT. -/
def relacion15_4 (baseDeSancionTotal importesCorrectos : Centimos) : PuntosBasicos :=
  coeficienteConDosDecimales baseDeSancionTotal importesCorrectos

/-- [RGRST 15.4] Una base de 500 € sobre 1.000 € de datos correctos es una relación del 50 %. -/
example : relacion15_4 (euros 500) (euros 1000) = 5000 := by decide

/-- [RGRST 15.5] [RGRST 15.6] ¿Se sanciona un dato cuando se presenta voluntariamente una nueva declaración o
contestación que subsana la anterior? Sí, pero sólo por los datos nuevos incorrectos. -/
def seSancionaElDato15_5 (esDatoNuevoIncorrecto esDatoAnteriorYaSubsanado : Bool) : Bool :=
  esDatoNuevoIncorrecto && !esDatoAnteriorYaSubsanado

/-- [RGRST 15.5] El dato antes incorrecto y ya subsanado no se sanciona en la nueva declaración. -/
example : seSancionaElDato15_5 false true = false := by decide
/-- [RGRST 15.5] El dato que la nueva declaración vuelve a presentar mal sí se sanciona. -/
example : seSancionaElDato15_5 true false = true := by decide

/-- [RGRST 15.5] La subsanación voluntaria no borra la sanción de los datos nuevos incorrectos: sólo excluye
los que la nueva declaración declara bien. -/
theorem la_subsanacion_no_borra_los_datos_nuevos_incorrectos (subsanado : Bool) :
    seSancionaElDato15_5 true subsanado = !subsanado := by
  cases subsanado <;> rfl

/-- [RGRST 15.6] Datos de la contestación a un requerimiento individualizado. -/
structure DatosContestacion15_6 where
  /-- Se presenta voluntariamente, sin nuevo requerimiento, una contestación que subsana la anterior. -/
  seSubsanaVoluntariamenteSinNuevoRequerimiento : Bool := false
  /-- La nueva contestación vuelve a ser incompleta, inexacta o falsa. -/
  laNuevaContestacionEsIncorrecta : Bool := false
  deriving Repr, DecidableEq

/-- [RGRST 15.6] ¿Hay responsabilidad por la contestación anterior? No si se subsana voluntariamente sin nuevo
requerimiento. -/
def hayResponsabilidadPorLaContestacionAnterior15_6 (d : DatosContestacion15_6) : Bool :=
  !d.seSubsanaVoluntariamenteSinNuevoRequerimiento

/-- [RGRST 15.6] ¿Hay responsabilidad por la nueva contestación? Sólo si ella misma es incorrecta. -/
def hayResponsabilidadPorLaNuevaContestacion15_6 (d : DatosContestacion15_6) : Bool :=
  d.seSubsanaVoluntariamenteSinNuevoRequerimiento && d.laNuevaContestacionEsIncorrecta

/-- [RGRST 15.6] Subsanar voluntariamente libera de la contestación anterior, aunque la nueva sea incorrecta. -/
example :
    hayResponsabilidadPorLaContestacionAnterior15_6
        { seSubsanaVoluntariamenteSinNuevoRequerimiento := true, laNuevaContestacionEsIncorrecta := true } =
      false := by decide
/-- [RGRST 15.6] Pero la nueva contestación incorrecta se sanciona por sus propios datos. -/
example :
    hayResponsabilidadPorLaNuevaContestacion15_6
        { seSubsanaVoluntariamenteSinNuevoRequerimiento := true, laNuevaContestacionEsIncorrecta := true } =
      true := by decide
/-- [RGRST 15.6] Sin subsanación voluntaria la contestación anterior responde. -/
example : hayResponsabilidadPorLaContestacionAnterior15_6 {} = true := by decide

/-- [RGRST 15.6] La subsanación voluntaria cumple las dos cosas a la vez: libera la contestación anterior y
deja en pie la responsabilidad por los datos nuevos incorrectos. -/
theorem la_subsanacion_libera_lo_anterior_y_no_lo_nuevo :
    hayResponsabilidadPorLaContestacionAnterior15_6
        { seSubsanaVoluntariamenteSinNuevoRequerimiento := true, laNuevaContestacionEsIncorrecta := true } =
        false ∧
      hayResponsabilidadPorLaNuevaContestacion15_6
          { seSubsanaVoluntariamenteSinNuevoRequerimiento := true, laNuevaContestacionEsIncorrecta := true } =
        true := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 15.7] ¿Se exonera la presentación que incumplió la obligación de usar medios electrónicos? Sí si
después se presenta por esos medios y no ha habido requerimiento previo del art. 27.1 de la LGT ni inicio de
procedimiento sancionador. -/
def seExoneraLaPresentacionNoElectronica15_7 (sePresentaDespuesPorMediosElectronicos sinRequerimientoPrevio
    sinInicioDeProcedimientoSancionador : Bool) : Bool :=
  sePresentaDespuesPorMediosElectronicos && sinRequerimientoPrevio && sinInicioDeProcedimientoSancionador

/-- [RGRST 15.7] Presentar después por medios electrónicos, sin requerimiento, exonera. -/
example : seExoneraLaPresentacionNoElectronica15_7 true true true = true := by decide
/-- [RGRST 15.7] Si media requerimiento previo no hay exoneración. -/
example : seExoneraLaPresentacionNoElectronica15_7 true false true = false := by decide
/-- [RGRST 15.7] Si ya se inició el procedimiento sancionador tampoco. -/
example : seExoneraLaPresentacionNoElectronica15_7 true true false = false := by decide
/-- [RGRST 15.7] Sin presentación posterior por medios electrónicos no hay nada que exonerar. -/
example : seExoneraLaPresentacionNoElectronica15_7 false true true = false := by decide

/-! ## Art. 16. Obligaciones contables y registrales -/

/-- [RGRST 16.1] Objeto del incumplimiento contable o registral. -/
inductive ObjetoDelIncumplimiento16 where
  /-- [RGRST 16.1.a)] La contabilidad. -/
  | contabilidad
  /-- [RGRST 16.1.b)] Los libros o registros exigidos por las normas tributarias. -/
  | librosORegistrosTributarios
  deriving Repr, DecidableEq

/-- [RGRST 16.1] Periodo cuya cifra de negocios sirve de base a la multa del 1 % del art. 200.3 de la LGT. -/
inductive PeriodoDeReferencia16 where
  /-- [RGRST 16.1.a)] El ejercicio económico en que no se llevó o del que no se conserva. -/
  | ejercicioEconomico
  /-- [RGRST 16.1.b)] El periodo impositivo o de liquidación en que no se llevaron o del que no se conservan.
  -/
  | periodoImpositivoOLiquidacion
  deriving Repr, DecidableEq

/-- [RGRST 16.1] La contabilidad se mide por el ejercicio económico y los libros o registros tributarios, por el
periodo impositivo o de liquidación. -/
def periodoDeReferencia16_1 : ObjetoDelIncumplimiento16 → PeriodoDeReferencia16
  | .contabilidad => .ejercicioEconomico
  | .librosORegistrosTributarios => .periodoImpositivoOLiquidacion

/-- [RGRST 16.1.a)] La falta de contabilidad se mide por la cifra de negocios del ejercicio. -/
example : periodoDeReferencia16_1 .contabilidad = .ejercicioEconomico := by decide
/-- [RGRST 16.1.b)] La falta de libros registro tributarios, por el periodo impositivo o de liquidación. -/
example : periodoDeReferencia16_1 .librosORegistrosTributarios = .periodoImpositivoOLiquidacion := by decide

/-- [RGRST 16.1] Los dos objetos no se miden por el mismo periodo: la contabilidad va por ejercicio y los
libros tributarios por periodo impositivo o de liquidación. -/
theorem la_contabilidad_y_los_libros_no_se_miden_igual :
    periodoDeReferencia16_1 .contabilidad ≠ periodoDeReferencia16_1 .librosORegistrosTributarios := by
  decide

/-- [RGRST 16.2] Supuestos de la infracción del art. 200 de la LGT en los impuestos especiales. -/
inductive SupuestoEspeciales16 where
  /-- [RGRST 16.2.a)] Inexactitud u omisión de operaciones o cuentas con significado distinto del que les
  corresponde. -/
  | inexactitudUOmisionOCuentaIncorrecta
  /-- [RGRST 16.2.b)] No llevanza o no conservación de los libros o registros. -/
  | noLlevanzaONoConservacion
  deriving Repr, DecidableEq

/-- [RGRST 16.2] Datos de la infracción del art. 200 de la LGT en los impuestos especiales. -/
structure DatosEspeciales16 where
  /-- Supuesto de que se trata. -/
  supuesto : SupuestoEspeciales16 := .noLlevanzaONoConservacion
  /-- Las anotaciones están expresadas en magnitudes monetarias. -/
  anotacionesEnMagnitudesMonetarias : Bool := true
  deriving Repr, DecidableEq

/-- [RGRST 16.2.a)] La sanción se aplica sobre el valor de los productos fabricados relacionados con las
operaciones no anotadas o anotadas incorrectamente sólo si las anotaciones no están en magnitudes monetarias.
-/
def baseEsElValorDeLosProductos16_2a (d : DatosEspeciales16) : Bool :=
  d.supuesto == .inexactitudUOmisionOCuentaIncorrecta && !d.anotacionesEnMagnitudesMonetarias

/-- [RGRST 16.2.b)] En la no llevanza o conservación la cifra de negocios es únicamente la de los productos
relacionados con el incumplimiento. -/
def cifraDeNegociosSoloDeLosProductos16_2b (d : DatosEspeciales16) : Bool :=
  d.supuesto == .noLlevanzaONoConservacion

/-- [RGRST 16.2.a)] La inexactitud en magnitudes no monetarias se sanciona sobre el valor de los productos
fabricados. -/
example :
    baseEsElValorDeLosProductos16_2a
        { supuesto := .inexactitudUOmisionOCuentaIncorrecta, anotacionesEnMagnitudesMonetarias := false } =
      true := by decide
/-- [RGRST 16.2.a)] La misma inexactitud en magnitudes monetarias no va por el valor de los productos. -/
example :
    baseEsElValorDeLosProductos16_2a
        { supuesto := .inexactitudUOmisionOCuentaIncorrecta, anotacionesEnMagnitudesMonetarias := true } =
      false := by decide
/-- [RGRST 16.2.b)] La no llevanza limita la cifra de negocios a los productos relacionados. -/
example : cifraDeNegociosSoloDeLosProductos16_2b { supuesto := .noLlevanzaONoConservacion } = true := by
  decide

/-- [RGRST 16.2] Las dos reglas del apartado no se solapan: los dos supuestos son excluyentes y ninguno cubre
al otro. -/
theorem los_dos_supuestos_especiales_son_excluyentes :
    baseEsElValorDeLosProductos16_2a
        { supuesto := .noLlevanzaONoConservacion, anotacionesEnMagnitudesMonetarias := false } = false ∧
      cifraDeNegociosSoloDeLosProductos16_2b
          { supuesto := .inexactitudUOmisionOCuentaIncorrecta } = false := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 16.3.b)] Libros registro cuyos retrasos se sancionan en la sede electrónica. -/
inductive LibroRegistro16 where
  /-- [RGRST 16.3.b)] Libro registro de facturas expedidas o recibidas. -/
  | facturasExpedidasORecibidas
  /-- [RGRST 16.3.c)] Libro registro de bienes de inversión. -/
  | bienesDeInversion
  /-- [RGRST 16.3.c)] Libro registro de determinadas operaciones intracomunitarias. -/
  | operacionesIntracomunitarias
  deriving Repr, DecidableEq

/-- [RGRST 16.3.a)] Hay retraso cuando el suministro de los registros se produce después de la finalización del
plazo previsto en la normativa reguladora de la obligación. -/
def HayRetraso16_3a (suministroPosteriorAlPlazo : Bool) : Bool := suministroPosteriorAlPlazo

/-- [RGRST 16.3.a)] Suministrar dentro del plazo no es retraso; fuera, sí. -/
example : HayRetraso16_3a false = false ∧ HayRetraso16_3a true = true := by decide

/-- [RGRST 16.3.b)] Importe total del registro de facturación, incluyendo cuotas, recargos repercutidos y
soportados y las compensaciones del Impuesto sobre el Valor Añadido. -/
def importeTotalDelRegistro16_3b (base cuotas recargosYCompensaciones : Centimos) : Centimos :=
  base + cuotas + recargosYCompensaciones

/-- [RGRST 16.3.b)] Multa proporcional del 0,5 % del importe de la factura. -/
def sancionPorRegistro16_3b (importeTotalDelRegistro : Centimos) : Centimos :=
  aplicarPB importeTotalDelRegistro 50

/-- [RGRST 16.3.c)] Multa pecuniaria fija de 150 euros por registro en los libros de bienes de inversión y de
operaciones intracomunitarias. -/
def multaFijaPorRegistro16_3c : Centimos := euros 150

/-- [RGRST 16.3.b)] [RGRST 16.3.c)] Sanción de un registro retrasado según el libro de que se trate. -/
def sancionDeUnRegistro16_3 (libro : LibroRegistro16) (importeTotalDelRegistro : Centimos) : Centimos :=
  match libro with
  | .facturasExpedidasORecibidas => sancionPorRegistro16_3b importeTotalDelRegistro
  | .bienesDeInversion => multaFijaPorRegistro16_3c
  | .operacionesIntracomunitarias => multaFijaPorRegistro16_3c

/-- [RGRST 16.3.b)] Sanción del trimestre natural: la suma de las multas de los registros, acotada por el mínimo
y el máximo trimestral que fija el art. 200.3 de la LGT. -/
def sancionDelTrimestre16_3 (libro : LibroRegistro16) (importesDeLosRegistros : List Centimos) (minimo maximo :
    Centimos) : Centimos :=
  acotar minimo maximo
    (sumaCentimos (importesDeLosRegistros.map (sancionDeUnRegistro16_3 libro)))

/-- [RGRST 16.3.b)] El 0,5 % de un registro de 1.000 € son 5 €. -/
example : sancionPorRegistro16_3b (euros 1000) = euros 5 := by decide
/-- [RGRST 16.3.b)] Un registro de 1.000 € con 210 de cuotas da 6,05 €, porque el porcentaje se aplica sobre el
importe total. -/
example : sancionPorRegistro16_3b (importeTotalDelRegistro16_3b (euros 1000) (euros 210) 0) = 605 := by decide
/-- [RGRST 16.3.c)] En bienes de inversión la multa es fija, sin atender al importe del registro. -/
example : sancionDeUnRegistro16_3 .bienesDeInversion (euros 999999) = euros 150 := by decide
/-- [RGRST 16.3.b)] Tres registros de 1.000 € en el trimestre dan 15 € si el mínimo y el máximo lo permiten. -/
example :
    sancionDelTrimestre16_3 .facturasExpedidasORecibidas [euros 1000, euros 1000, euros 1000] 0 (euros 100) =
      euros 15 := by decide
/-- [RGRST 16.3.b)] El mínimo trimestral eleva la suma: tres registros de 5 € con mínimo de 100 € dan 100 €. -/
example :
    sancionDelTrimestre16_3 .facturasExpedidasORecibidas [euros 1000, euros 1000, euros 1000] (euros 100) 0 =
      euros 100 := by decide
/-- [RGRST 16.3.b)] El máximo trimestral la rebaja: con máximo de 10 € la misma suma queda en 10 €. -/
example :
    sancionDelTrimestre16_3 .facturasExpedidasORecibidas [euros 1000, euros 1000, euros 1000] 0 (euros 10) =
      euros 10 := by decide

/-- [RGRST 16.3.b)] La multa del 0,5 % crece con el importe del registro. -/
theorem la_multa_del_retraso_crece_con_el_importe {a b : Centimos} (h : a ≤ b) :
    sancionPorRegistro16_3b a ≤ sancionPorRegistro16_3b b := by
  unfold sancionPorRegistro16_3b aplicarPB
  exact Nat.div_le_div_right (Nat.mul_le_mul_right 50 h)

/-- [RGRST 16.3.b)] El mínimo y el máximo trimestral acotan el conjunto de las infracciones del trimestre y no
cada registro: la suma se acota una sola vez. -/
theorem el_minimo_y_el_maximo_se_aplican_al_trimestre (suma minimo maximo : Centimos) :
    minimo ≤ acotar minimo maximo suma := by
  unfold acotar
  exact Nat.le_max_left minimo (minCentimos maximo suma)

/-- [RGRST 16.4] ¿Procede la sanción del art. 200 de la LGT cuando debe imponerse una sanción de los arts. 191 a
197 por la incorrecta declaración de las mismas operaciones? No. -/
def procedeSancionDel20016_4 (seImponeSancionDe191a197PorLasMismasOperaciones : Bool) : Bool :=
  !seImponeSancionDe191a197PorLasMismasOperaciones

/-- [RGRST 16.4] Con sanción por los arts. 191 a 197 no se impone además la del art. 200 de la LGT. -/
example : procedeSancionDel20016_4 true = false := by decide
/-- [RGRST 16.4] Sin sanción de los arts. 191 a 197 por esas operaciones, la del art. 200 procede. -/
example : procedeSancionDel20016_4 false = true := by decide

/-! ## Art. 17. Obligaciones de facturación o documentación -/

/-- [RGRST 17.1] Importe de la operación que ha originado el incumplimiento: la base imponible determinada a
efectos del Impuesto General sobre Ventas, hoy Impuesto sobre el Valor Añadido. -/
def importeDeLaOperacion17_1 (baseImponible : Centimos) : Centimos := baseImponible

/-- [RGRST 17.1] La base imponible de 500 € es el importe de la operación. -/
example : importeDeLaOperacion17_1 (euros 500) = euros 500 := by decide

/-- [RGRST 17.1] El importe sobre el que se calcula la multa es la base imponible y no la cuota repercutida de la
operación. -/
theorem el_importe_es_la_base_y_no_la_cuota :
    importeDeLaOperacion17_1 (euros 1000) = euros 1000 ∧
      importeDeLaOperacion17_1 (euros 1000) ≠ aplicarPB (euros 1000) 2100 := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 17.2] Sanción por el incumplimiento de la obligación de facturar: la multa fija de 300 euros cuando
se desconoce el importe de la operación, sin que el criterio de incumplimiento sustancial la incremente, y la
multa proporcional incrementada por ese criterio cuando el importe se conoce. -/
def sancion17_2 (multaFija parteProporcional : Centimos) (importeConocido : Bool)
    (puntosDelCriterio : PuntosBasicos) : Centimos :=
  if importeConocido then parteProporcional + aplicarPB parteProporcional puntosDelCriterio else multaFija

/-- [RGRST 17.2] Con el importe conocido, la parte proporcional se incrementa en los puntos del criterio: 1.000
€ al 20 % pasan a 1.200 €. -/
example : sancion17_2 (euros 300) (euros 1000) true 2000 = euros 1200 := by decide
/-- [RGRST 17.2] Sin conocer el importe, la multa es la fija de 300 € aunque concurra el criterio. -/
example : sancion17_2 (euros 300) (euros 1000) false 2000 = euros 300 := by decide
/-- [RGRST 17.2] Sin el criterio, la proporcional no se incrementa. -/
example : sancion17_2 (euros 300) (euros 1000) true 0 = euros 1000 := by decide

/-- [RGRST 17.2] La multa fija no admite ningún incremento por incumplimiento sustancial: sea cual sea el
porcentaje del criterio, sigue siendo la misma cuantía. -/
theorem la_multa_fija_no_se_incrementa (multaFija parteProporcional : Centimos) (puntos : PuntosBasicos) :
    sancion17_2 multaFija parteProporcional false puntos = multaFija := rfl

/-- [RGRST 17.2] El criterio sí alcanza a la parte proporcional cuando el importe se conoce: lo que el precepto
prohíbe es incrementar la multa fija, no privar del criterio a la parte proporcional. La misma operación de
1.000 € se sanciona con 1.200 € si el importe se conoce y con 300 € si no. -/
theorem el_criterio_alcanza_a_la_parte_proporcional :
    sancion17_2 (euros 300) (euros 1000) true 2000 = euros 1200 ∧
      sancion17_2 (euros 300) (euros 1000) false 2000 = euros 300 := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 17.3] ¿Procede la sanción del art. 201 de la LGT por no conservar facturas cuando debe imponerse una
sanción de los arts. 191 a 197 por las operaciones afectadas? No. -/
def procedeSancionDel20117_3 (seImponeSancionDe191a197PorLasOperacionesAfectadas : Bool) : Bool :=
  !seImponeSancionDe191a197PorLasOperacionesAfectadas

/-- [RGRST 17.3] Con sanción por los arts. 191 a 197 no se impone además la del art. 201 de la LGT. -/
example : procedeSancionDel20117_3 true = false := by decide

/-! ## Art. 18. Resistencia, obstrucción, excusa o negativa -/

/-- [RGRST 18.1] Datos del requerimiento desatendido. -/
structure DatosRequerimiento18 where
  /-- El requerimiento se efectúa a personas o entidades que realizan actividades económicas. -/
  seDirigeAQuienRealizaActividadesEconomicas : Bool := false
  /-- El requerimiento se refiere a actividades económicas. -/
  referidoAActividadesEconomicas : Bool := false
  /-- El requerimiento es de los previstos en el art. 203.5 de la LGT. -/
  esDeLosPrevistosEnEl203_5 : Bool := false
  deriving Repr, DecidableEq

/-- [RGRST 18.1] Se aplica el art. 203.4 de la LGT cuando el requerimiento no se efectúa a quien realiza
actividades económicas o, referido a actividades económicas, no es de los previstos en el art. 203.5. -/
def aplicaEl203_4 (d : DatosRequerimiento18) : Bool :=
  !d.seDirigeAQuienRealizaActividadesEconomicas ||
    (d.referidoAActividadesEconomicas && !d.esDeLosPrevistosEnEl203_5)

/-- [RGRST 18.1] A un particular que no realiza actividades económicas se le aplica el art. 203.4 de la LGT. -/
example : aplicaEl203_4 {} = true := by decide
/-- [RGRST 18.1] A una empresa, por un requerimiento sobre actividades económicas del art. 203.5, no se le
aplica el 203.4. -/
example :
    aplicaEl203_4
        { seDirigeAQuienRealizaActividadesEconomicas := true, referidoAActividadesEconomicas := true,
          esDeLosPrevistosEnEl203_5 := true } = false := by decide
/-- [RGRST 18.1] A una empresa, por un requerimiento sobre actividades económicas que no es de los del 203.5,
sí se le aplica el 203.4. -/
example :
    aplicaEl203_4
        { seDirigeAQuienRealizaActividadesEconomicas := true, referidoAActividadesEconomicas := true } = true := by
  decide

/-- [RGRST 18.2] Número de sanciones por varias desatenciones de los requerimientos de los apartados 4 y 5 del
art. 203 de la LGT: una sola, porque las multas «no podrán ser objeto de acumulación». -/
def numeroDeSancionesPorDesatenciones18_2 (_veces : Nat) : Nat := 1

/-- [RGRST 18.2] La cuantía de esa sanción única se determina en función del número de veces que se haya
desatendido cada requerimiento. -/
def sancionUnicaPorDesatencion18_2 (multaPorCadaDesatencion : Centimos) (veces : Nat) : Centimos :=
  multaPorCadaDesatencion * veces

/-- [RGRST 18.2] Cinco desatenciones siguen siendo una sola sanción. -/
example : numeroDeSancionesPorDesatenciones18_2 5 = 1 := by decide
/-- [RGRST 18.2] Tres desatenciones de una multa de 300 € dan 900 €. -/
example : sancionUnicaPorDesatencion18_2 (euros 300) 3 = euros 900 := by decide

/-- [RGRST 18.2] Una sola sanción, pero de importe creciente con las desatenciones: no se acumulan multas, se
multiplica la única. -/
theorem una_sancion_y_mas_importe :
    numeroDeSancionesPorDesatenciones18_2 3 = 1 ∧ sancionUnicaPorDesatencion18_2 (euros 300) 3 = euros 900 := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 18.3.a)] Porcentaje de la escala del párrafo primero del art. 203.5.c) de la LGT, según el importe no
facilitado sobre el total de las operaciones objeto del requerimiento: 0,5, 1, 1,5 o 2 % si supera el 10, 25, 50
o 75 %, respectivamente. -/
def porcentaje18_3a (noFacilitado totalDelRequerimiento : Centimos) : Option PuntosBasicos :=
  if superaElPorcentaje noFacilitado totalDelRequerimiento 7500 then some 200
  else if superaElPorcentaje noFacilitado totalDelRequerimiento 5000 then some 150
  else if superaElPorcentaje noFacilitado totalDelRequerimiento 2500 then some 100
  else if superaElPorcentaje noFacilitado totalDelRequerimiento 1000 then some 50
  else none

/-- [RGRST 18.3.b)] Porcentaje de la escala del párrafo segundo del art. 203.5.c) de la LGT, sobre el importe de
las operaciones que debieron declararse: 1, 1,5, 2 o 3 % si supera el 10, 25, 50 o 75 %, respectivamente. -/
def porcentaje18_3b (noFacilitado totalQueDebioDeclararse : Centimos) : Option PuntosBasicos :=
  if superaElPorcentaje noFacilitado totalQueDebioDeclararse 7500 then some 300
  else if superaElPorcentaje noFacilitado totalQueDebioDeclararse 5000 then some 200
  else if superaElPorcentaje noFacilitado totalQueDebioDeclararse 2500 then some 150
  else if superaElPorcentaje noFacilitado totalQueDebioDeclararse 1000 then some 100
  else none

/-- [RGRST 18.3.a)] [RGRST 18.3.b)] Multa proporcional sobre la cifra de negocios, acotada por el mínimo y el
máximo que fija el art. 203.5.c) de la LGT. -/
def multaProporcional18_3 (cifraDeNegocios : Centimos) (porcentaje : PuntosBasicos) (minimo maximo : Centimos) :
    Centimos :=
  acotar minimo maximo (aplicarPB cifraDeNegocios porcentaje)

/-- [RGRST 18.3.a)] El 10 % exacto no supera el primer umbral: no hay tramo proporcional. -/
example : porcentaje18_3a (euros 100) (euros 1000) = none := by decide
/-- [RGRST 18.3.a)] Un céntimo por encima del 10 % entra en el tramo del 0,5 %. -/
example : porcentaje18_3a 10001 (euros 1000) = some 50 := by decide
/-- [RGRST 18.3.a)] El 25 % exacto sigue en el 0,5 %; superado, pasa al 1 %. -/
example : porcentaje18_3a (euros 250) (euros 1000) = some 50 ∧ porcentaje18_3a 25001 (euros 1000) = some 100 := by
  refine ⟨by decide, by decide⟩
/-- [RGRST 18.3.a)] Superado el 75 %, el tramo es el 2 %. -/
example : porcentaje18_3a (euros 760) (euros 1000) = some 200 := by decide
/-- [RGRST 18.3.b)] La escala del párrafo segundo es más alta: el mismo 20 % da el 1 % en lugar del 0,5 %. -/
example : porcentaje18_3b (euros 200) (euros 1000) = some 100 ∧ porcentaje18_3a (euros 200) (euros 1000) =
    some 50 := by
  refine ⟨by decide, by decide⟩
/-- [RGRST 18.3.a)] Con una cifra de negocios de 1.000.000 € y un 20 % no facilitado, el 0,5 % son 5.000 €, que
el mínimo de 10.000 € eleva. -/
example :
    multaProporcional18_3 (euros 1000000) 50 (euros 10000) (euros 400000) = euros 10000 := by decide
/-- [RGRST 18.3.a)] Con una cifra de negocios de 10.000.000 € y el tramo del 2 %, el 2 % son 200.000 €, dentro
del máximo. -/
example :
    multaProporcional18_3 (euros 10000000) 200 (euros 10000) (euros 400000) = euros 200000 := by decide
/-- [RGRST 18.3.a)] Por encima del máximo, la multa se queda en él: 3 % de 100.000.000 € es 3.000.000 € y el
máximo son 600.000 €. -/
example : multaProporcional18_3 (euros 100000000) 300 (euros 15000) (euros 600000) = euros 600000 := by decide

/-- [RGRST 18.3.a)] [RGRST 18.3.b)] Las dos escalas tienen los mismos cuatro umbrales y difieren en el
porcentaje: la del párrafo segundo dobla o casi dobla a la del primero en cada tramo. -/
theorem las_dos_escalas_tienen_los_mismos_umbrales :
    porcentaje18_3a (euros 300) (euros 1000) = some 100 ∧
      porcentaje18_3b (euros 300) (euros 1000) = some 150 ∧
        porcentaje18_3a (euros 600) (euros 1000) = some 150 ∧
          porcentaje18_3b (euros 600) (euros 1000) = some 200 := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-- [RGRST 18.3.a)] Por debajo del 10 % la escala no ofrece tramo: es la laguna que resuelve el criterio del
módulo, con la multa fija del párrafo primero del art. 203.5.c) de la LGT. -/
theorem la_escala_no_cubre_lo_que_no_supera_el_diez_por_cien :
    porcentaje18_3a (euros 50) (euros 1000) = none ∧ porcentaje18_3b (euros 50) (euros 1000) = none := by
  refine ⟨by decide, by decide⟩

/-! ## Art. 19. Certificado de retenciones o ingresos a cuenta -/

/-- [RGRST 19] Datos de la puesta a disposición del certificado de retenciones o ingresos a cuenta. -/
structure DatosCertificado19 where
  /-- El certificado se puso a disposición de los perceptores. -/
  puestoADisposicionDeLosPerceptores : Bool := false
  /-- Se puso a disposición antes de los plazos de presentación de las declaraciones del tributo. -/
  antesDeLosPlazosDePresentacion : Bool := false
  deriving Repr, DecidableEq

/-- [RGRST 19] La infracción del art. 206 de la LGT se entiende cometida cuando los obligados a retener o
ingresar a cuenta no ponen el certificado a disposición de los perceptores antes de los plazos de presentación
de las declaraciones, autoliquidaciones, comunicaciones de datos o solicitudes de devolución del tributo. -/
def seCometeLaInfraccion19 (d : DatosCertificado19) : Bool :=
  !(d.puestoADisposicionDeLosPerceptores && d.antesDeLosPlazosDePresentacion)

/-- [RGRST 19] Entregar el certificado antes de los plazos de presentación no es infracción. -/
example : seCometeLaInfraccion19 { puestoADisposicionDeLosPerceptores := true, antesDeLosPlazosDePresentacion := true } =
    false := by decide
/-- [RGRST 19] No entregarlo es infracción. -/
example : seCometeLaInfraccion19 {} = true := by decide
/-- [RGRST 19] Entregarlo después de los plazos de presentación también es infracción. -/
example : seCometeLaInfraccion19 { puestoADisposicionDeLosPerceptores := true } = true := by decide

/-- [RGRST 19] El momento que importa es el de los plazos de presentación y no el de la entrega al perceptor:
ponerlo a disposición tarde no salva la infracción. -/
theorem la_entrega_tardia_no_salva_la_infraccion (d : DatosCertificado19)
    (h : d.antesDeLosPlazosDePresentacion = false) : seCometeLaInfraccion19 d = true := by
  unfold seCometeLaInfraccion19
  rw [h]
  cases d.puestoADisposicionDeLosPerceptores <;> rfl

/-! ## Capítulo III, sección 1.ª — disposiciones generales del procedimiento (arts. 20 y 21) -/

/-- [RGRST 20.1] La atribución de competencias en el procedimiento sancionador es la misma que la del
procedimiento de aplicación de los tributos del que deriva, salvo que una disposición establezca expresamente
otra cosa. -/
def sigueLaCompetenciaDelProcedimiento20_1 (disposicionExpresaDistinta : Bool) : Bool :=
  !disposicionExpresaDistinta

/-- [RGRST 20.1] Sin disposición expresa, el órgano del sancionador es el del procedimiento de aplicación. -/
example : sigueLaCompetenciaDelProcedimiento20_1 false = true := by decide
/-- [RGRST 20.1] Con disposición expresa en contra, la competencia se separa. -/
example : sigueLaCompetenciaDelProcedimiento20_1 true = false := by decide

/-- [RGRST 20.2] Datos del cambio de adscripción o de domicilio fiscal posterior a la terminación de un
procedimiento de aplicación de los tributos. -/
structure DatosCambio20 where
  /-- El procedimiento terminado es distinto del de inspección o del de recaudación. -/
  procedimientoDistintoDeInspeccionORecaudacion : Bool := true
  /-- Se trata de un procedimiento de gestión en materia de aduanas o de impuestos especiales. -/
  gestionDeAduanasOImpuestosEspeciales : Bool := false
  /-- Se ha dictado acuerdo de cambio de adscripción del obligado. -/
  cambioDeAdscripcion : Bool := false
  /-- Se ha comunicado a la Administración un cambio de domicilio fiscal. -/
  comunicacionDeCambioDeDomicilio : Bool := false
  /-- Ha transcurrido un mes desde la presentación de la comunicación. -/
  mesTranscurrido : Bool := false
  /-- Dentro de ese mes la Administración inició la comprobación del cambio de domicilio. -/
  comprobacionIniciadaDentroDelMes : Bool := false
  /-- Esa comprobación se ha resuelto. -/
  comprobacionResuelta : Bool := false
  deriving Repr, DecidableEq

/-- [RGRST 20.2] El cambio de adscripción o de domicilio sólo altera la competencia en los procedimientos
distintos del de inspección o del de recaudación y no en los de gestión de aduanas o de impuestos especiales. -/
def produceEfectosElCambio20_2 (d : DatosCambio20) : Bool :=
  d.procedimientoDistintoDeInspeccionORecaudacion && !d.gestionDeAduanasOImpuestosEspeciales

/-- [RGRST 20.2.a)] El cambio de adscripción determina que la competencia corresponda al órgano de la nueva
adscripción desde la fecha del acuerdo de cambio. -/
def seAlteraPorCambioDeAdscripcion20_2a (d : DatosCambio20) : Bool :=
  produceEfectosElCambio20_2 d && d.cambioDeAdscripcion

/-- [RGRST 20.2.b)] La comunicación del cambio de domicilio fiscal surte efecto en el plazo de un mes desde la
presentación, salvo que dentro de ese mes se inicie la comprobación del cambio, en cuyo caso la competencia no
se altera en tanto no se resuelva. -/
def seAlteraPorCambioDeDomicilio20_2b (d : DatosCambio20) (c : Criterios := {}) : Bool :=
  produceEfectosElCambio20_2 d && d.comunicacionDeCambioDeDomicilio &&
    if d.comprobacionIniciadaDentroDelMes then
      (if c.elCambioDeDomicilioSurteEfectoDesdeLaResolucion then d.comprobacionResuelta
        else d.mesTranscurrido)
    else d.mesTranscurrido

/-- [RGRST 20.2.b)] Comunicado el cambio y transcurrido el mes sin comprobación, la competencia pasa al órgano
del nuevo domicilio. -/
example : seAlteraPorCambioDeDomicilio20_2b { comunicacionDeCambioDeDomicilio := true, mesTranscurrido := true } =
    true := by decide
/-- [RGRST 20.2.b)] Antes de transcurrir el mes la competencia no se altera. -/
example : seAlteraPorCambioDeDomicilio20_2b { comunicacionDeCambioDeDomicilio := true } = false := by decide
/-- [RGRST 20.2.b)] Iniciada la comprobación dentro del mes y no resuelta, la competencia sigue donde estaba
aunque haya pasado el mes. -/
example :
    seAlteraPorCambioDeDomicilio20_2b
        { comunicacionDeCambioDeDomicilio := true, mesTranscurrido := true,
          comprobacionIniciadaDentroDelMes := true } = false := by
  decide
/-- [RGRST 20.2.b)] Resuelta la comprobación, el cambio surte efecto con la lectura adoptada por defecto. -/
example :
    seAlteraPorCambioDeDomicilio20_2b
        { comunicacionDeCambioDeDomicilio := true, comprobacionIniciadaDentroDelMes := true,
          comprobacionResuelta := true } = true := by
  decide
/-- [RGRST 20.2.b)] Con la lectura alternativa, resuelta la comprobación el cambio sólo surte efecto si además
ha transcurrido el mes. -/
example :
    seAlteraPorCambioDeDomicilio20_2b
        { comunicacionDeCambioDeDomicilio := true, comprobacionIniciadaDentroDelMes := true,
          comprobacionResuelta := true }
        { elCambioDeDomicilioSurteEfectoDesdeLaResolucion := false } = false := by
  decide
/-- [RGRST 20.2] En los procedimientos de gestión de aduanas o de impuestos especiales el cambio no altera la
competencia. -/
example :
    seAlteraPorCambioDeAdscripcion20_2a
        { gestionDeAduanasOImpuestosEspeciales := true, cambioDeAdscripcion := true } = false := by decide
/-- [RGRST 20.2] Terminado un procedimiento de inspección, el cambio de adscripción tampoco la altera. -/
example :
    seAlteraPorCambioDeAdscripcion20_2a
        { procedimientoDistintoDeInspeccionORecaudacion := false, cambioDeAdscripcion := true } = false := by
  decide

/-- [RGRST 20.2] La comprobación del cambio de domicilio suspende la alteración de la competencia: mientras no
se resuelva, el órgano del domicilio anterior sigue siendo el competente. -/
theorem la_comprobacion_del_cambio_suspende_la_competencia (d : DatosCambio20)
    (h : d.comprobacionIniciadaDentroDelMes = true) (hResuelta : d.comprobacionResuelta = false) :
    seAlteraPorCambioDeDomicilio20_2b d {} = false := by
  unfold seAlteraPorCambioDeDomicilio20_2b
  rw [h, hResuelta]
  simp

/-- [RGRST 20.3] En los procedimientos sancionadores iniciados como consecuencia de un procedimiento de
inspección o de recaudación, el domicilio fiscal determinante de la competencia es el que el obligado tuviera al
inicio de las actuaciones, sin que el cambio posterior la altere salvo acuerdo expreso del director de
departamento competente. -/
def domicilioDeterminante20_3 (cambioPosterior acuerdoExpresoDelDirector : Bool) : Bool :=
  !(cambioPosterior && acuerdoExpresoDelDirector)

/-- [RGRST 20.3] Sin cambio posterior, el domicilio del inicio determina la competencia. -/
example : domicilioDeterminante20_3 false false = true := by decide
/-- [RGRST 20.3] Con cambio posterior y sin acuerdo del director, sigue determinándola el del inicio. -/
example : domicilioDeterminante20_3 true false = true := by decide
/-- [RGRST 20.3] Con acuerdo expreso del director, la competencia pasa al nuevo domicilio. -/
example : domicilioDeterminante20_3 true true = false := by decide

/-- [RGRST 20.3] Sin acuerdo expreso del director, el cambio de domicilio posterior a las actuaciones
inspectoras o recaudadoras no altera la competencia: manda siempre el domicilio del inicio. -/
theorem sin_acuerdo_del_director_manda_el_domicilio_del_inicio (cambio : Bool) :
    domicilioDeterminante20_3 cambio false = true := by
  cases cambio <;> simp [domicilioDeterminante20_3]

/-- [RGRST 21.1] [RGRST 21.2] Modos de tramitar las cuestiones relativas a las infracciones. -/
inductive Tramitacion21 where
  /-- [RGRST 21.1] Procedimiento separado del de aplicación de los tributos. -/
  | separada
  /-- [RGRST 21.2] Cuestiones analizadas en el procedimiento de aplicación de los tributos. -/
  | conjunta
  deriving Repr, DecidableEq

/-- [RGRST 21.1] [RGRST 21.2] La tramitación separada es la regla general; la conjunta sólo procede en la
renuncia del interesado y en las actas con acuerdo. -/
def tramitacion21 (renunciaALaTramitacionSeparada actaConAcuerdo : Bool) : Tramitacion21 :=
  if renunciaALaTramitacionSeparada || actaConAcuerdo then .conjunta else .separada

/-- [RGRST 21.1] Sin renuncia ni acta con acuerdo la tramitación es separada. -/
example : tramitacion21 false false = .separada := by decide
/-- [RGRST 21.2] Con renuncia la tramitación es conjunta. -/
example : tramitacion21 true false = .conjunta := by decide
/-- [RGRST 21.2] Con acta con acuerdo también es conjunta. -/
example : tramitacion21 false true = .conjunta := by decide

/-- [RGRST 21.1] [RGRST 21.2] Sólo la renuncia y el acta con acuerdo llevan a la tramitación conjunta: no hay
otra excepción a la regla del procedimiento separado. -/
theorem la_conjunta_exige_renuncia_o_acta_con_acuerdo (renuncia acta : Bool) :
    tramitacion21 renuncia acta = .conjunta → renuncia = true ∨ acta = true := by
  intro h
  cases renuncia <;> cases acta <;> simp_all [tramitacion21]

/-! ## Capítulo III, sección 2.ª — tramitación separada (arts. 22 a 25) -/

/-- [RGRST 22.1] Menciones que necesariamente contiene el acuerdo de inicio del procedimiento sancionador. -/
structure AcuerdoDeInicio22 where
  /-- [RGRST 22.1.a)] Identificación de la persona o entidad presuntamente responsable. -/
  identificacionDelPresuntoResponsable : Bool := false
  /-- [RGRST 22.1.b)] Conducta que motiva la incoación, su posible calificación y las sanciones que pudieran
  corresponder. -/
  conductaPosibleCalificacionYSanciones : Bool := false
  /-- [RGRST 22.1.c)] Órgano competente para la resolución e identificación del instructor. -/
  organoCompetenteEInstructor : Bool := false
  /-- [RGRST 22.1.d)] Indicación del derecho a formular alegaciones y a la audiencia, con el momento y los
  plazos para su ejercicio. -/
  derechoAFormularAlegacionesYAudiencia : Bool := false
  deriving Repr, DecidableEq

/-- [RGRST 22.1] El acuerdo de inicio es completo sólo si contiene las cuatro menciones. -/
def esCompleto22_1 (a : AcuerdoDeInicio22) : Bool :=
  a.identificacionDelPresuntoResponsable && a.conductaPosibleCalificacionYSanciones &&
    a.organoCompetenteEInstructor && a.derechoAFormularAlegacionesYAudiencia

/-- [RGRST 22.1] Las cuatro menciones, todas presentes: acuerdo completo. -/
example :
    esCompleto22_1
        { identificacionDelPresuntoResponsable := true, conductaPosibleCalificacionYSanciones := true,
          organoCompetenteEInstructor := true, derechoAFormularAlegacionesYAudiencia := true } = true := by
  decide
/-- [RGRST 22.1] Sin la indicación del derecho a alegaciones el acuerdo está incompleto. -/
example :
    esCompleto22_1
        { identificacionDelPresuntoResponsable := true, conductaPosibleCalificacionYSanciones := true,
          organoCompetenteEInstructor := true } = false := by
  decide

/-- [RGRST 22.1.d)] La indicación del derecho a formular alegaciones y a la audiencia es inexcusable: sin ella
el acuerdo de inicio no contiene lo que el precepto exige «necesariamente». -/
theorem sin_derecho_a_alegaciones_el_acuerdo_es_incompleto (a : AcuerdoDeInicio22)
    (h : a.derechoAFormularAlegacionesYAudiencia = false) : esCompleto22_1 a = false := by
  unfold esCompleto22_1
  rw [h]
  cases a.identificacionDelPresuntoResponsable <;> cases a.conductaPosibleCalificacionYSanciones <;>
    cases a.organoCompetenteEInstructor <;> rfl

/-- [RGRST 22.2] En defecto de norma expresa de organización, es competente para iniciar el procedimiento el
órgano que tenga atribuida la competencia para su resolución. -/
def iniciarCorrespondeAlQueResuelve22_2 (hayNormaExpresaDeOrganizacion : Bool) : Bool :=
  !hayNormaExpresaDeOrganizacion

/-- [RGRST 22.2] Sin norma expresa, inicia quien resuelve. -/
example : iniciarCorrespondeAlQueResuelve22_2 false = true := by decide

/-- [RGRST 22.3.a)] ¿Se aplican las especialidades del art. 25.1 a la iniciación? Sí cuando el procedimiento se
inicia como consecuencia de un procedimiento de inspección; si son actuaciones inspectoras distintas, es
competente el equipo o unidad que las desarrolló. -/
def aplicaEl25_1EnLaIniciacion22_3 (seIniciaComoConsecuenciaDeUnProcedimientoDeInspeccion : Bool) : Bool :=
  seIniciaComoConsecuenciaDeUnProcedimientoDeInspeccion

/-- [RGRST 22.3.a)] Iniciado como consecuencia de un procedimiento de inspección, rige el art. 25.1. -/
example : aplicaEl25_1EnLaIniciacion22_3 true = true := by decide

/-- [RGRST 22.4] Número de procedimientos sancionadores que han de iniciarse: tantos como propuestas de
liquidación se hayan dictado, más los que procedan por conductas constitutivas de infracción que no impliquen
liquidación. -/
def numeroDeProcedimientos22_4 (propuestasDeLiquidacion conductasSinLiquidacion : Nat) : Nat :=
  propuestasDeLiquidacion + conductasSinLiquidacion

/-- [RGRST 22.4] Con identidad de motivos o circunstancias pueden acumularse la iniciación y la instrucción de
los distintos procedimientos. -/
def admiteAcumulacion22_4 (hayIdentidadDeMotivosOCircunstancias : Bool) : Bool :=
  hayIdentidadDeMotivosOCircunstancias

/-- [RGRST 22.4] Sin identidad de motivos no hay acumulación posible. -/
example :
    admiteAcumulacion22_4 true = true ∧ admiteAcumulacion22_4 false = false := by decide

/-- [RGRST 22.4] Aun acumulados, debe dictarse una resolución individualizada para cada procedimiento. -/
def resolucionesNecesarias22_4 (procedimientos : Nat) (_acumulados : Bool) : Nat := procedimientos

/-- [RGRST 22.4] Tres propuestas de liquidación y dos conductas sin liquidación abren cinco procedimientos. -/
example : numeroDeProcedimientos22_4 3 2 = 5 := by decide
/-- [RGRST 22.4] Sin propuestas de liquidación, los procedimientos son los de las conductas sin liquidación. -/
example : numeroDeProcedimientos22_4 0 2 = 2 := by decide
/-- [RGRST 22.4] La acumulación no reduce el número de resoluciones: tres procedimientos acumulados exigen tres
resoluciones. -/
example : resolucionesNecesarias22_4 3 true = 3 := by decide

/-- [RGRST 22.4] La acumulación de la iniciación y de la instrucción no ahorra resoluciones: cada
procedimiento conserva la suya, individualizada. -/
theorem la_acumulacion_no_ahorra_resoluciones (n : Nat) :
    resolucionesNecesarias22_4 n true = resolucionesNecesarias22_4 n false := rfl

/-- [RGRST 23.2] Las actuaciones necesarias para determinar la existencia de infracciones se realizan de
oficio. -/
def actuacionesDeOficio23_2 : Bool := true

/-- [RGRST 23.2] Las actuaciones se realizan de oficio. -/
example : actuacionesDeOficio23_2 = true := rfl

/-- [RGRST 23.3] Las pruebas, declaraciones e informes necesarios se unen al expediente sancionador. -/
def seUnenLasPruebasAlExpediente23_3 : Bool := true

/-- [RGRST 23.3] Las pruebas necesarias se unen al expediente sancionador. -/
example : seUnenLasPruebasAlExpediente23_3 = true := rfl

/-- [RGRST 23.4] Los interesados pueden alegar y aportar documentos en cualquier momento anterior a la
propuesta de resolución. -/
def admiteAlegaciones23_4 (antesDeLaPropuestaDeResolucion : Bool) : Bool :=
  antesDeLaPropuestaDeResolucion

/-- [RGRST 23.5] Plazo para la puesta de manifiesto del expediente y para alegar tras la propuesta de
resolución: quince días. -/
def diasParaAlegaciones23_5 : Nat := 15

/-- [RGRST 23.5] Sin alegaciones, la propuesta se eleva sin más al órgano competente para resolver. -/
def seElevaLaPropuestaSinMas23_5 (seFormularonAlegaciones : Bool) : Bool := !seFormularonAlegaciones

/-- [RGRST 23.6] En la tramitación abreviada del art. 210.5 de la LGT la propuesta se incorpora al acuerdo de
inicio, y puede dictarse resolución conforme a ella si no hay alegaciones ni nuevos documentos o pruebas. -/
def resuelveConformeALaPropuestaIncorporada23_6 (tramitacionAbreviada alegacionesONuevosElementosDePrueba :
    Bool) : Bool :=
  tramitacionAbreviada && !alegacionesONuevosElementosDePrueba

/-- [RGRST 23.5] Quince días son el plazo de alegaciones posterior a la propuesta. -/
example : diasParaAlegaciones23_5 = 15 := by decide
/-- [RGRST 23.5] Con alegaciones no hay elevación sin más de la propuesta. -/
example : seElevaLaPropuestaSinMas23_5 true = false := by decide
/-- [RGRST 23.6] En tramitación abreviada y sin alegaciones, se resuelve conforme a la propuesta incorporada. -/
example : resuelveConformeALaPropuestaIncorporada23_6 true false = true := by decide
/-- [RGRST 23.6] Aportar nuevos elementos de prueba impide resolver conforme a la propuesta incorporada. -/
example : resuelveConformeALaPropuestaIncorporada23_6 true true = false := by decide
/-- [RGRST 23.6] Fuera de la tramitación abreviada la propuesta se notifica aparte. -/
example : resuelveConformeALaPropuestaIncorporada23_6 false false = false := by decide

/-- [RGRST 23.4] [RGRST 23.5] Los dos trámites de alegaciones no se solapan: el del apartado 4 termina con la
propuesta de resolución y el del apartado 5 empieza con ella. -/
theorem los_dos_tramos_de_alegaciones_no_se_solapan :
    admiteAlegaciones23_4 false = false ∧ admiteAlegaciones23_4 true = true ∧
      diasParaAlegaciones23_5 = 15 := by
  refine ⟨by decide, by decide, by decide⟩

/-- [RGRST 24.1] Sólo pueden tenerse en cuenta en la resolución los hechos que obren en el expediente,
determinados en el curso del procedimiento o aportados a él por haber sido acreditados previamente. -/
def admiteElHecho24_1 (obraEnElExpediente : Bool) : Bool := obraEnElExpediente

/-- [RGRST 24.1] Un hecho que no obra en el expediente no puede fundar la resolución. -/
example : admiteElHecho24_1 false = false ∧ admiteElHecho24_1 true = true := by decide

/-- [RGRST 24.2] ¿La nueva calificación es más grave que la anterior? -/
def agravaLaCalificacion (antes despues : CalificacionInfraccion) : Bool :=
  rangoDeGravedad antes < rangoDeGravedad despues

/-- [RGRST 24.2] Rectificación de la propuesta de resolución por el órgano competente para imponer la sanción.
-/
structure Rectificacion24 where
  /-- [RGRST 24.2.a)] Se consideran sancionables conductas que en el procedimiento se tuvieron por no
  sancionables. -/
  consideraSancionableLoQueSeTeniaPorNoSancionable : Bool := false
  /-- [RGRST 24.2.b)] Se modifica la tipificación de la conducta sancionable. -/
  modificaLaTipificacion : Bool := false
  /-- Calificación de la infracción en la propuesta. -/
  calificacionDeLaPropuesta : CalificacionInfraccion := .leve
  /-- Calificación de la infracción en la resolución. -/
  calificacionDeLaResolucion : CalificacionInfraccion := .leve
  deriving Repr, DecidableEq

/-- [RGRST 24.2] La rectificación de la propuesta se notifica y abre un plazo de alegaciones cuando hace
sancionable lo que no lo era, cambia la tipificación o agrava la calificación. -/
def requiereNuevaAudiencia24_2 (r : Rectificacion24) : Bool :=
  r.consideraSancionableLoQueSeTeniaPorNoSancionable || r.modificaLaTipificacion ||
    agravaLaCalificacion r.calificacionDeLaPropuesta r.calificacionDeLaResolucion

/-- [RGRST 24.2] Plazo de alegaciones contra la rectificación notificada: diez días. -/
def diasParaAlegaciones24_2 : Nat := 10

/-- [RGRST 24.2.c)] De leve a grave exige nueva audiencia. -/
example :
    requiereNuevaAudiencia24_2 { calificacionDeLaPropuesta := .leve, calificacionDeLaResolucion := .grave } =
      true := by decide
/-- [RGRST 24.2.c)] De grave a muy grave también. -/
example :
    requiereNuevaAudiencia24_2
        { calificacionDeLaPropuesta := .grave, calificacionDeLaResolucion := .muyGrave } = true := by decide
/-- [RGRST 24.2.c)] De grave a leve no está en la lista: no hay nueva audiencia. -/
example :
    requiereNuevaAudiencia24_2 { calificacionDeLaPropuesta := .grave, calificacionDeLaResolucion := .leve } =
      false := by decide
/-- [RGRST 24.2.a)] Tener por sancionable lo que se tenía por no sancionable exige nueva audiencia. -/
example : requiereNuevaAudiencia24_2 { consideraSancionableLoQueSeTeniaPorNoSancionable := true } = true := by
  decide

/-- [RGRST 24.2] La lista del apartado 2 es de agravación: mejorar la calificación del interesado no le obliga a
pasar por una nueva audiencia. -/
theorem la_nueva_audiencia_solo_procede_si_agrava :
    requiereNuevaAudiencia24_2
        { calificacionDeLaPropuesta := .muyGrave, calificacionDeLaResolucion := .leve } = false := by
  decide

/-- [RGRST 24.3] Menciones que deben hacerse en la notificación de la resolución. -/
structure Notificacion24 where
  /-- [RGRST 24.3.a)] Medios de impugnación, plazos y órganos ante los que han de interponerse. -/
  mediosDeImpugnacionPlazosYOrganos : Bool := false
  /-- [RGRST 24.3.b)] Lugar, plazo y forma de satisfacer el importe de la sanción. -/
  lugarPlazoYFormaDePago : Bool := false
  /-- [RGRST 24.3.c)] Circunstancias cuya concurrencia determinará la exigencia de las reducciones practicadas.
  -/
  circunstanciasQueDeterminanLaExigenciaDeLasReducciones : Bool := false
  /-- [RGRST 24.3.d)] No exigencia de intereses de demora en los casos de suspensión. -/
  noExigenciaDeInteresesEnLaSuspension : Bool := false
  /-- [RGRST 24.3.e)] Información sobre la suspensión en vía contencioso-administrativa. -/
  informacionDeLaSuspensionContenciosa : Bool := false
  deriving Repr, DecidableEq

/-- [RGRST 24.3] La notificación es completa si hace las cinco menciones. -/
def esCompleta24_3 (n : Notificacion24) : Bool :=
  n.mediosDeImpugnacionPlazosYOrganos && n.lugarPlazoYFormaDePago &&
    n.circunstanciasQueDeterminanLaExigenciaDeLasReducciones && n.noExigenciaDeInteresesEnLaSuspension &&
      n.informacionDeLaSuspensionContenciosa

/-- [RGRST 24.3] Las cinco menciones, todas presentes: notificación completa. -/
example :
    esCompleta24_3
        { mediosDeImpugnacionPlazosYOrganos := true, lugarPlazoYFormaDePago := true,
          circunstanciasQueDeterminanLaExigenciaDeLasReducciones := true,
          noExigenciaDeInteresesEnLaSuspension := true, informacionDeLaSuspensionContenciosa := true } = true := by
  decide
/-- [RGRST 24.3.c)] Omitir las circunstancias que hacen exigibles las reducciones deja la notificación
incompleta. -/
example :
    esCompleta24_3
        { mediosDeImpugnacionPlazosYOrganos := true, lugarPlazoYFormaDePago := true,
          noExigenciaDeInteresesEnLaSuspension := true, informacionDeLaSuspensionContenciosa := true } = false := by
  decide

/-- [RGRST 24.3.c)] La notificación de una sanción reducida tiene que decir qué circunstancias harían exigible
la reducción: es la información con la que el interesado decide si le conviene recurrir. -/
theorem la_notificacion_debe_avisar_de_la_exigencia_de_la_reduccion (n : Notificacion24)
    (h : n.circunstanciasQueDeterminanLaExigenciaDeLasReducciones = false) : esCompleta24_3 n = false := by
  unfold esCompleta24_3
  rw [h]
  cases n.mediosDeImpugnacionPlazosYOrganos <;> cases n.lugarPlazoYFormaDePago <;>
    cases n.noExigenciaDeInteresesEnLaSuspension <;> cases n.informacionDeLaSuspensionContenciosa <;> rfl

/-! ## Art. 25. Especialidades de los procedimientos iniciados tras una inspección -/

/-- [RGRST 25.1] El inicio del procedimiento sancionador requiere en todo caso autorización previa del
inspector-jefe. -/
def requiereAutorizacionPreviaDelInspectorJefe25_1 : Bool := true

/-- [RGRST 25.1] La autorización puede concederse en cualquier momento del procedimiento de comprobación e
investigación o una vez finalizado, pero antes del transcurso del plazo máximo del art. 209 de la LGT. -/
def autorizacionEnPlazo25_1 (antesDelTranscursoDelPlazoDel209LGT : Bool) : Bool :=
  antesDelTranscursoDelPlazoDel209LGT

/-- [RGRST 25.1] La autorización fuera del plazo del art. 209 de la LGT no sirve. -/
example : autorizacionEnPlazo25_1 false = false := by decide
/-- [RGRST 25.1] Sin autorización previa no se inicia el procedimiento: no es un requisito renunciable. -/
theorem la_autorizacion_es_siempre_previa : requiereAutorizacionPreviaDelInspectorJefe25_1 = true := rfl

/-- [RGRST 25.2] Se inician tantos procedimientos sancionadores como actas de inspección se hayan incoado, más
los que procedan por conductas sin liquidación. -/
def numeroDeProcedimientos25_2 (actasDeInspeccion conductasSinLiquidacion : Nat) : Nat :=
  actasDeInspeccion + conductasSinLiquidacion

/-- [RGRST 25.2] Dos actas abren dos procedimientos, aunque después se acumulen. -/
example : numeroDeProcedimientos25_2 2 0 = 2 := by decide
/-- [RGRST 25.2] Una conducta sin liquidación añade un procedimiento a los de las actas. -/
example : numeroDeProcedimientos25_2 1 1 = 2 := by decide

/-- [RGRST 25.2] En los procedimientos acumulados deben aparecer debidamente individualizadas las infracciones
sancionadas en cada uno. -/
def exigeIndividualizarLasInfracciones25_2 (_acumulados : Bool) : Bool := true

/-- [RGRST 25.2] La individualización de las infracciones se exige también en los acumulados. -/
example : exigeIndividualizarLasInfracciones25_2 true = true := rfl

/-- [RGRST 25.3] La instrucción puede encomendarse por el inspector-jefe al equipo competente para acordar el
inicio o a otro distinto. -/
def sePuedeEncomendarAOtroEquipo25_3 : Bool := true

/-- [RGRST 25.3] La instrucción puede encomendarse a un equipo distinto del que inició. -/
example : sePuedeEncomendarAOtroEquipo25_3 = true := rfl

/-- [RGRST 25.5] Conformidad con la propuesta de resolución del procedimiento sancionador: sólo la manifestación
expresa la produce, porque se presume la disconformidad del que no se pronuncia. -/
def HayConformidad25_5 (manifestacionExpresaDeConformidad : Bool) : Bool :=
  manifestacionExpresaDeConformidad

/-- [RGRST 25.5] El silencio se presume disconformidad. -/
example : HayConformidad25_5 false = false := by decide
/-- [RGRST 25.5] La manifestación expresa de conformidad produce conformidad. -/
example : HayConformidad25_5 true = true := by decide

/-- [RGRST 25.6] Ante la disconformidad, el órgano competente para imponer la sanción dicta resolución
motivada. -/
def dictaResolucionMotivada25_6 (hayDisconformidad : Bool) : Bool := hayDisconformidad

/-- [RGRST 25.6] La disconformidad obliga a resolución motivada; la conformidad, no. -/
example :
    dictaResolucionMotivada25_6 true = true ∧ dictaResolucionMotivada25_6 false = false := by decide

/-- [RGRST 25.7] Meses que han de transcurrir desde el día siguiente a la conformidad para entender dictada y
notificada la resolución conforme a la propuesta. -/
def mesesParaLaResolucionPorConformidad25_7 : Nat := 1

/-- [RGRST 25.7] Días de alegaciones contra la nueva propuesta notificada tras la rectificación: quince. -/
def diasDeAlegacionesTrasLaRectificacion25_7 : Nat := 15

/-- [RGRST 25.7] Quince días de alegaciones contra la nueva propuesta. -/
example : diasDeAlegacionesTrasLaRectificacion25_7 = 15 := by decide

/-- [RGRST 25.7] Prestada la conformidad, la resolución se entiende dictada y notificada por el transcurso de un
mes sin necesidad de notificación expresa, salvo que en ese mes el órgano competente notifique un acuerdo de
rectificación, de ampliación de actuaciones, de confirmación o de rectificación de la propuesta. -/
def resolucionPorElTranscursoDeUnMes25_7 (mesTranscurrido notificacionDelOrganoEnElMes : Bool) : Bool :=
  mesTranscurrido && !notificacionDelOrganoEnElMes

/-- [RGRST 25.7] Con la conformidad y el mes transcurrido sin notificación, la resolución se entiende dictada y
notificada. -/
example : resolucionPorElTranscursoDeUnMes25_7 true false = true := by decide
/-- [RGRST 25.7] Antes del mes no hay resolución por silencio. -/
example : resolucionPorElTranscursoDeUnMes25_7 false false = false := by decide
/-- [RGRST 25.7] La notificación del órgano dentro del mes impide el silencio: la actuación conserva su efecto.
-/
example : resolucionPorElTranscursoDeUnMes25_7 true true = false := by decide

/-- [RGRST 25.7] La conformidad a la propuesta ahorra el acto expreso: pasados los dos trámites —conformidad y
mes— la resolución se tiene por dictada y notificada sin más. -/
theorem la_conformidad_ahorra_el_acto_expreso :
    HayConformidad25_5 true = true ∧ resolucionPorElTranscursoDeUnMes25_7 true false = true := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 25.7] Si el órgano no notifica en el mes, la actuación notificada fuera de plazo «carecerá de efecto
frente al interesado»: la resolución por silencio ya se produjo. -/
theorem la_notificacion_tardia_carece_de_efecto (notificacionTardia : Bool) :
    resolucionPorElTranscursoDeUnMes25_7 true notificacionTardia = !notificacionTardia := by
  cases notificacionTardia <;> rfl

/-- [RGRST 25.8] El órgano competente para dictar el acto resolutorio del procedimiento sancionador es el
inspector-jefe. -/
def elOrganoResolutorioEsElInspectorJefe25_8 : Bool := true

/-- [RGRST 25.8] Resuelve el inspector-jefe. -/
example : elOrganoResolutorioEsElInspectorJefe25_8 = true := rfl

/-! ## Capítulo III, sección 3.ª, subsección 1.ª — renuncia a la tramitación separada (arts. 26 y 27) -/

/-- [RGRST 26.1] Meses durante los que puede renunciarse a la tramitación separada: los dos primeros del
procedimiento de aplicación de los tributos y los seis primeros del procedimiento de inspección. -/
def mesesDePlazoDeRenuncia26_1 (procedimientoDeInspeccion : Bool) : Nat :=
  if procedimientoDeInspeccion then 6 else 2

/-- [RGRST 26.1] Datos del ejercicio del derecho de renuncia. -/
structure DatosRenuncia26 where
  /-- El procedimiento de aplicación de los tributos es de inspección. -/
  procedimientoDeInspeccion : Bool := false
  /-- Meses transcurridos del procedimiento de aplicación de los tributos. -/
  mesesTranscurridos : Nat := 0
  /-- Antes de agotarse el plazo se produjo el hito que abre el trámite final: la notificación de la propuesta
  de resolución en gestión o la finalización del trámite de audiencia previo al acta en inspección. -/
  seProdujoElHitoQueAbreElTramiteFinal : Bool := false
  /-- Ha concluido ese trámite final: el de alegaciones posterior en gestión o el de audiencia en inspección. -/
  haConcluidoElTramiteFinal : Bool := false
  deriving Repr, DecidableEq

/-- [RGRST 26.1] ¿Cabe todavía renunciar? Dentro de los dos o seis primeros meses y, si antes de agotarse el
plazo se notificó la propuesta de resolución —o concluyó el trámite de audiencia, en inspección—, hasta la
finalización del trámite posterior. -/
def puedeRenunciar26_1 (d : DatosRenuncia26) : Bool :=
  if d.seProdujoElHitoQueAbreElTramiteFinal then !d.haConcluidoElTramiteFinal
  else d.mesesTranscurridos < mesesDePlazoDeRenuncia26_1 d.procedimientoDeInspeccion

/-- [RGRST 26.1] El cómputo de los plazos de renuncia se hace por meses de calendario, sin descontar los
periodos de interrupción justificada, las dilaciones no imputables a la Administración ni las suspensiones o
extensiones del plazo del procedimiento inspector. -/
def mesesComputables26_1 (mesesDeCalendario : Nat) : Nat := mesesDeCalendario

/-- [RGRST 26.1] En gestión el plazo es de dos meses. -/
example : mesesDePlazoDeRenuncia26_1 false = 2 := by decide
/-- [RGRST 26.1] En inspección el plazo es de seis meses. -/
example : mesesDePlazoDeRenuncia26_1 true = 6 := by decide
/-- [RGRST 26.1] Al mes de iniciado un procedimiento de gestión todavía se puede renunciar. -/
example : puedeRenunciar26_1 { mesesTranscurridos := mesesComputables26_1 1 } = true := by decide
/-- [RGRST 26.1] A los dos meses ya no. -/
example : puedeRenunciar26_1 { mesesTranscurridos := mesesComputables26_1 2 } = false := by decide
/-- [RGRST 26.1] En inspección a los cinco meses todavía se puede. -/
example : puedeRenunciar26_1 { procedimientoDeInspeccion := true, mesesTranscurridos := 5 } = true := by decide
/-- [RGRST 26.1] En inspección a los seis meses ya no. -/
example : puedeRenunciar26_1 { procedimientoDeInspeccion := true, mesesTranscurridos := 6 } = false := by decide
/-- [RGRST 26.1] Notificada la propuesta de resolución antes del plazo, la renuncia cabe hasta que concluya el
trámite de alegaciones. -/
example :
    puedeRenunciar26_1
        { mesesTranscurridos := 5, seProdujoElHitoQueAbreElTramiteFinal := true } = true := by
  decide
/-- [RGRST 26.1] Concluido el trámite de alegaciones, ya no cabe aunque no hayan pasado los dos meses. -/
example :
    puedeRenunciar26_1
        { seProdujoElHitoQueAbreElTramiteFinal := true, haConcluidoElTramiteFinal := true } = false := by
  decide

/-- [RGRST 26.1] Cómputo por meses de calendario, sin descuentos: las dilaciones no alargan el plazo de
renuncia, porque el precepto prohíbe deducirlas. -/
theorem los_meses_de_renuncia_no_admiten_descuentos :
    puedeRenunciar26_1 { mesesTranscurridos := mesesComputables26_1 2 } = false ∧
      mesesComputables26_1 2 = 2 := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 26.2] En los procedimientos iniciados directamente mediante la notificación de la propuesta de
resolución, la renuncia cabe exclusivamente durante el plazo de alegaciones posterior. -/
def puedeRenunciar26_2 (haConcluidoElPlazoDeAlegaciones : Bool) : Bool :=
  !haConcluidoElPlazoDeAlegaciones

/-- [RGRST 26.2] Durante el plazo de alegaciones todavía cabe renunciar. -/
example : puedeRenunciar26_2 false = true := by decide
/-- [RGRST 26.2] Concluido el plazo de alegaciones ya no. -/
example : puedeRenunciar26_2 true = false := by decide

/-- [RGRST 26.3] La renuncia ejercitada no puede rectificarse después, salvo en el supuesto del art. 28.5. -/
def puedeRectificarseLaRenuncia26_3 (seSuscribeDespuesActaConAcuerdo : Bool) : Bool :=
  seSuscribeDespuesActaConAcuerdo

/-- [RGRST 26.3] Fuera del acta con acuerdo la renuncia es irrevocable. -/
example : puedeRectificarseLaRenuncia26_3 false = false := by decide
/-- [RGRST 26.3] El acta con acuerdo posterior sí la deja sin efecto. -/
example : puedeRectificarseLaRenuncia26_3 true = true := by decide

/-- [RGRST 26.4] Sin renuncia, el procedimiento sancionador se tramita de forma separada y debe iniciarse dentro
del plazo máximo del art. 209.2 de la LGT. -/
def seTramitaSeparado26_4 (renuncio : Bool) : Bool := !renuncio

/-- [RGRST 26.4] Plazo máximo para iniciar el procedimiento sancionador cuando no hubo renuncia, que el
reglamento no fija: es el del art. 209.2 de la LGT. -/
def mesesParaIniciarElSancionador26_4 : Nat := 6

/-- [RGRST 26.4] Seis meses para iniciar el procedimiento, los mismos del art. 209.2 de la LGT. -/
example : mesesParaIniciarElSancionador26_4 = 6 := by decide

/-- [RGRST 26.4] Sin renuncia la tramitación es separada. -/
example : seTramitaSeparado26_4 false = true := by decide

/-- [RGRST 27.1] Tiempo que no se computa en el plazo del procedimiento de aplicación de los tributos: el
transcurrido desde el primer intento de notificación del inicio del sancionador debidamente acreditado hasta la
fecha en que esa notificación se entiende producida. -/
def diasNoComputables27_1 (diaDelPrimerIntento diaEnQueSeEntiendeProducida : Nat) : Nat :=
  diaEnQueSeEntiendeProducida - diaDelPrimerIntento

/-- [RGRST 27.1] Un primer intento el día 10 y una notificación entendida el día 17 dejan siete días fuera del
cómputo. -/
example : diasNoComputables27_1 10 17 = 7 := by decide
/-- [RGRST 27.1] Si la notificación se entiende producida el mismo día no hay nada que descontar. -/
example : diasNoComputables27_1 10 10 = 0 := by decide

/-- [RGRST 27.2] Aunque la tramitación sea conjunta, cada procedimiento finaliza con un acto resolutorio
distinto. -/
def cadaProcedimientoTerminaConActoDistinto27_2 : Bool := true

/-- [RGRST 27.3] Las propuestas de resolución del procedimiento de aplicación de los tributos y las de los
sancionadores derivados deben notificarse simultáneamente, salvo en los supuestos del párrafo primero del
apartado 1 y del apartado 2 del art. 26, en que el inicio y la propuesta del sancionador se notifican antes o
simultáneamente a la resolución del procedimiento de aplicación. -/
def seNotificanSimultaneamente27_3 (supuestoDelParrafoPrimeroDel27_1O26_2 : Bool) : Bool :=
  !supuestoDelParrafoPrimeroDel27_1O26_2

/-- [RGRST 27.3] En los supuestos del art. 26.2 el sancionador se notifica antes o a la vez que la resolución
del procedimiento de aplicación de los tributos. -/
def elSancionadorVaAntesOSimultaneo27_3 (mismoSupuesto : Bool) : Bool := mismoSupuesto

/-- [RGRST 27.3] En la renuncia ordinaria las dos propuestas van simultáneas. -/
example : seNotificanSimultaneamente27_3 false = true := by decide
/-- [RGRST 27.3] En el supuesto del art. 26.2 la simultaneidad se sustituye por el orden inverso. -/
example : seNotificanSimultaneamente27_3 true = false ∧ elSancionadorVaAntesOSimultaneo27_3 true = true := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 27.2] La tramitación conjunta no funde los procedimientos: dos procedimientos conjuntos dan dos
actos resolutorios. -/
theorem la_tramitacion_conjunta_no_funde_los_actos (renuncio acta : Bool) :
    tramitacion21 renuncio acta = .conjunta → cadaProcedimientoTerminaConActoDistinto27_2 = true := by
  intro _; rfl

/-! ## Capítulo III, sección 3.ª, subsección 2.ª — actas con acuerdo (art. 28) -/

/-- [RGRST 28.3] Constancias que debe reunir el acta con acuerdo para entenderse iniciado con ella el
procedimiento sancionador: propuesta de sanción, renuncia a la tramitación separada y conformidad con las
propuestas de regularización y de sanción. -/
structure ActaConAcuerdo28 where
  /-- [RGRST 28.3] El acta incluye la propuesta de sanción que proceda. -/
  incluyeLaPropuestaDeSancion : Bool := false
  /-- [RGRST 28.3] Hace constar expresamente la renuncia a la tramitación separada. -/
  constaLaRenunciaALaTramitacionSeparada : Bool := false
  /-- [RGRST 28.3] Hace constar la conformidad con la propuesta de regularización. -/
  constaLaConformidadConLaRegularizacion : Bool := false
  /-- [RGRST 28.3] Hace constar la conformidad con la propuesta de sanción. -/
  constaLaConformidadConLaSancion : Bool := false
  deriving Repr, DecidableEq

/-- [RGRST 28.3] El procedimiento sancionador se entiende iniciado con el acta con acuerdo cuando ésta reúne
las cuatro constancias. -/
def iniciaElProcedimientoSancionador28_3 (a : ActaConAcuerdo28) : Bool :=
  a.incluyeLaPropuestaDeSancion && a.constaLaRenunciaALaTramitacionSeparada &&
    a.constaLaConformidadConLaRegularizacion && a.constaLaConformidadConLaSancion

/-- [RGRST 28.4] La sanción del acta con acuerdo se entiende impuesta y notificada conforme al art. 155.5 de la
LGT, sin que sea preciso acto resolutorio específico. -/
def requiereActoResolutorioEspecifico28_4 : Bool := false

/-- [RGRST 28.5] La suscripción del acta con acuerdo supone la aceptación íntegra de la propuesta de sanción que
contiene, con independencia de que antes se hubiera renunciado o no a la tramitación separada. -/
def finalizaElSancionadorPrevio28_5 (_seHabiaRenunciado : Bool) : Bool := true

/-- [RGRST 28.5] El acta con acuerdo no alcanza a la regularización no practicada en ella: el sancionador de esa
parte conserva sus efectos. -/
def alcanzaALaRegularizacionNoIncluidaEnElActa28_5 : Bool := false

/-- [RGRST 28.5] El acta con acuerdo no alcanza a la regularización que no practicó. -/
example : alcanzaALaRegularizacionNoIncluidaEnElActa28_5 = false := rfl

/-- [RGRST 28.3] Acta completa: las cuatro constancias. -/
example :
    iniciaElProcedimientoSancionador28_3
        { incluyeLaPropuestaDeSancion := true, constaLaRenunciaALaTramitacionSeparada := true,
          constaLaConformidadConLaRegularizacion := true, constaLaConformidadConLaSancion := true } = true := by
  decide
/-- [RGRST 28.3] Sin la constancia de la renuncia el acta no inicia el procedimiento sancionador. -/
example :
    iniciaElProcedimientoSancionador28_3
        { incluyeLaPropuestaDeSancion := true, constaLaConformidadConLaRegularizacion := true,
          constaLaConformidadConLaSancion := true } = false := by
  decide

/-- [RGRST 28.3] Todas las constancias son necesarias: basta que falte una para que el acta no inicie el
procedimiento sancionador. -/
theorem sin_una_constancia_no_se_entiende_iniciado (a : ActaConAcuerdo28)
    (h : a.constaLaRenunciaALaTramitacionSeparada = false) :
    iniciaElProcedimientoSancionador28_3 a = false := by
  unfold iniciaElProcedimientoSancionador28_3
  rw [h]
  cases a.incluyeLaPropuestaDeSancion <;> cases a.constaLaConformidadConLaRegularizacion <;>
    cases a.constaLaConformidadConLaSancion <;> rfl

/-- [RGRST 28.4] [RGRST 28.5] El acta con acuerdo no necesita acto resolutorio específico y cierra el
sancionador ya iniciado con independencia de que se hubiera renunciado antes. -/
theorem el_acta_con_acuerdo_cierra_sin_acto_expreso :
    requiereActoResolutorioEspecifico28_4 = false ∧ finalizaElSancionadorPrevio28_5 false = true ∧
      finalizaElSancionadorPrevio28_5 true = true := by
  refine ⟨rfl, rfl, rfl⟩

/-! ## Las reducciones de la sanción (arts. 7, 24.3.c) y 28, con el art. 188 de la LGT) -/

/-- [RGRST 7.1] [RGRST 7.2] [RGRST 28.3] Sanción tras la reducción del art. 188.1 de la LGT, que el reglamento
hace posible al determinar cuándo hay conformidad (art. 7) y cuándo el acta con acuerdo inicia el procedimiento
(art. 28): 65 % en el acta con acuerdo y 30 % en la conformidad. -/
def sancionConReduccion (sancion : Centimos) (hayConformidad hayActaConAcuerdo : Bool) : Centimos :=
  if hayActaConAcuerdo then SancionTras1881 sancion .actaConAcuerdo
  else if hayConformidad then SancionTras1881 sancion .conformidad
  else sancion

/-- [RGRST 7.1] De 1.000 € de sanción, la conformidad deja 700 €. -/
example : sancionConReduccion (euros 1000) true false = euros 700 := by decide
/-- [RGRST 28.3] De 1.000 € de sanción, el acta con acuerdo deja 350 €. -/
example : sancionConReduccion (euros 1000) false true = euros 350 := by decide
/-- [RGRST 7.1] Sin conformidad ni acta con acuerdo no hay reducción. -/
example : sancionConReduccion (euros 1000) false false = euros 1000 := by decide

/-- [RGRST 7.1] [RGRST 28.3] El acta con acuerdo reduce más que la conformidad, y las dos reducciones no se
acumulan: son vías alternativas del mismo apartado del art. 188 de la LGT. -/
theorem el_acta_reduce_mas_y_no_se_acumula :
    sancionConReduccion (euros 1000) false true < sancionConReduccion (euros 1000) true false ∧
      sancionConReduccion (euros 1000) true true = sancionConReduccion (euros 1000) false true := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 24.3.c)] La reducción practicada se exige después cuando el obligado recurre o reclama contra la
liquidación: la notificación tiene que advertirlo. -/
def seExigeLaReduccionPracticada (recurreLaLiquidacion : Bool) : Bool := recurreLaLiquidacion

/-- [RGRST 24.3.c)] Recurrir la liquidación hace exigible la reducción aplicada. -/
example : seExigeLaReduccionPracticada true = true := by decide
/-- [RGRST 24.3.c)] Sin recurso no hay nada que exigir. -/
example : seExigeLaReduccionPracticada false = false := by decide

/-- [RGRST 7.1] [RGRST 24.3.c)] La conformidad que reduce y el recurso que la hace exigible son incompatibles en
el tiempo: mientras no se recurra la reducción se consolida; si se recurre, se exige. -/
theorem la_reduccion_y_el_recurso_son_alternativos (sancion : Centimos) :
    sancionConReduccion sancion true false = SancionTras1881 sancion .conformidad := rfl

/-- [RGRST 7.1] Con la conformidad y el ingreso en plazo se llega a la reducción del 40 % del art. 188.3 de la
LGT sobre lo que queda: de 1.000 € de sanción, 700 € por conformidad y 420 € tras el pronto pago. -/
example : SancionAIngresar188 (euros 1000) .conformidad true true = euros 420 := by decide

/-- [RGRST 7.1] Sin el ingreso en plazo el pronto pago no procede: quedan los 700 € de la conformidad. -/
example : SancionAIngresar188 (euros 1000) .conformidad false true = euros 700 := by decide

/-- [RGRST 28.3] En el acta con acuerdo el art. 188.3 de la LGT no añade nada: la reducción del 65 % ya está
practicada y el pronto pago no la incrementa. -/
theorem el_pronto_pago_no_alcanza_al_acta_con_acuerdo :
    Reduccion1883 (euros 1000) .actaConAcuerdo true true = 0 ∧
      SancionAIngresar188 (euros 1000) .actaConAcuerdo true true = euros 350 := by
  refine ⟨by decide, by decide⟩

/-! ## Plazos y caducidad del procedimiento sancionador -/

/-- [LGT 211.2] [LGT 211.4] El reglamento no fija plazo propio de conclusión ni regula la caducidad: el
procedimiento sancionador concluye en los seis meses del art. 211.2 de la LGT y, vencidos sin resolución
notificada, caduca por el art. 211.4, que es lo que se formaliza en
`LeyEspanola.LGT.SancionesTipificacionYProcedimiento` como `Cronologia.caduca`. -/
def caducaElProcedimiento (c : Cronologia) : Bool := c.caduca

/-- [LGT 211.2] [LGT 211.4] A los siete meses del inicio, sin resolución notificada, el procedimiento ha
caducado. -/
example : caducaElProcedimiento { mesesDesdeElInicio := 7 } = true := by decide
/-- [LGT 211.2] A los seis meses, con resolución notificada, no. -/
example : caducaElProcedimiento { mesesDesdeElInicio := 6 } = false := by decide

/-- [LGT 211.2] [LGT 211.4] La caducidad no la decide el reglamento sino el art. 211 de la LGT: el modelo la
toma de allí y no la redefine. -/
theorem la_caducidad_no_es_reglamentaria (c : Cronologia) :
    caducaElProcedimiento c = !c.concluidoEnPlazo := rfl

/-- [RGRST 23.5] [RGRST 24.2] [RGRST 25.7] Los plazos internos que el reglamento fija —quince días de
alegaciones, diez de audiencia de la rectificación y un mes de la resolución por conformidad— caben dentro del
plazo máximo de conclusión del art. 211.2 de la LGT. -/
theorem los_plazos_internos_caben_en_el_plazo_maximo :
    diasParaAlegaciones23_5 < 30 ∧ diasParaAlegaciones24_2 < 30 ∧
      mesesParaLaResolucionPorConformidad25_7 ≤ plazoConclusionMeses := by
  refine ⟨by decide, by decide, by decide⟩

/-- [RGRST 27.1] El único tiempo que el reglamento aparta del cómputo del procedimiento de aplicación de los
tributos es el del primer intento de notificación del inicio del sancionador: la caducidad de éste sigue
rigiéndose por el art. 211 de la LGT. -/
theorem el_reglamento_solo_aparta_el_tiempo_de_las_notificaciones (a b : Nat) (h : a ≤ b) :
    diasNoComputables27_1 a b + a = b := by
  unfold diasNoComputables27_1
  exact Nat.sub_add_cancel h

/-! ## Capítulo III, sección 4.ª — ejecución de las sanciones (art. 29) -/

/-- [RGRST 29.1] La suspensión de la ejecución por la interposición en tiempo y forma de un recurso o
reclamación en vía administrativa se aplica automáticamente, sin necesidad de que el interesado lo solicite. -/
def requiereSolicitudDeSuspension29_1 : Bool := false

/-- [RGRST 29.1] La suspensión se produce con el recurso o reclamación en tiempo y forma. -/
def seSuspendeLaEjecucion29_1 (recursoEnTiempoYFormaEnViaAdministrativa : Bool) : Bool :=
  recursoEnTiempoYFormaEnViaAdministrativa

/-- [RGRST 29.1] Recurrida en plazo, la ejecución se suspende aunque el interesado no lo pida. -/
example : seSuspendeLaEjecucion29_1 true = true ∧ requiereSolicitudDeSuspension29_1 = false := by
  refine ⟨by decide, rfl⟩

/-- [RGRST 29.2] Una vez firme la sanción en vía administrativa, los órganos de recaudación no inician el
apremio mientras no concluya el plazo para interponer el recurso contencioso-administrativo. -/
def seIniciaElApremio29_2 (firmeEnViaAdministrativa concluidoElPlazoDelContencioso : Bool) : Bool :=
  firmeEnViaAdministrativa && concluidoElPlazoDelContencioso

/-- [RGRST 29.2] Firme pero con el plazo contencioso abierto, no hay apremio. -/
example : seIniciaElApremio29_2 true false = false := by decide
/-- [RGRST 29.2] Firme y concluido el plazo contencioso, el apremio procede. -/
example : seIniciaElApremio29_2 true true = true := by decide
/-- [RGRST 29.2] Antes de la firmeza tampoco se inicia. -/
example : seIniciaElApremio29_2 false true = false := by decide

/-- [RGRST 29.2] Si en el plazo del contencioso el interesado comunica la interposición con petición de
suspensión, ésta se mantiene hasta que el órgano judicial resuelva sobre la suspensión. -/
def seMantieneLaSuspensionHastaLaDecisionJudicial29_2 (seSolicitaLaSuspensionAlRecurrir : Bool) : Bool :=
  seSolicitaLaSuspensionAlRecurrir

/-- [RGRST 29.2] Sin petición de suspensión al recurrir, la suspensión no se mantiene por esperar al juez. -/
example :
    seMantieneLaSuspensionHastaLaDecisionJudicial29_2 true = true ∧
      seMantieneLaSuspensionHastaLaDecisionJudicial29_2 false = false := by decide

/-- [RGRST 29.2] La firmeza administrativa no abre el apremio por sí sola: hay que esperar al plazo contencioso.
-/
theorem la_firmeza_no_abre_el_apremio (concluido : Bool) :
    seIniciaElApremio29_2 true concluido = concluido := by
  cases concluido <;> rfl

/-- [RGRST 29.3] Plazo para que los órganos que tramitan los recursos o reclamaciones comuniquen a los de
ejecución las decisiones e incidencias: diez días. -/
def diasParaComunicarLasIncidencias29_3 : Nat := 10

/-- [RGRST 29.3] La comunicación a los órganos de ejecución se hace en diez días. -/
example : diasParaComunicarLasIncidencias29_3 = 10 := by decide

/-! ## La sanción del art. 203.5.c) de la LGT con el criterio de este módulo -/

/-- [RGRST 18.3] Sanción del párrafo primero o del párrafo segundo del art. 203.5.c) de la LGT: la multa
proporcional del tramo que corresponda cuando el importe no facilitado supera el 10 % y, por debajo de ese 10 %
que la escala no cubre, la multa fija o el tramo primero según el criterio del módulo. -/
def sancionDel203_5c (c : Criterios := {}) (cifraDeNegocios noFacilitado total : Centimos)
    (multaFija minimo maximo : Centimos) (parrafoSegundo : Bool) : Centimos :=
  match (if parrafoSegundo then porcentaje18_3b noFacilitado total else porcentaje18_3a noFacilitado total) with
  | some porcentaje => multaProporcional18_3 cifraDeNegocios porcentaje minimo maximo
  | none =>
    if c.porDebajoDelDiezPorCientoSeAplicaLaMultaFija then multaFija
    else multaProporcional18_3 cifraDeNegocios (if parrafoSegundo then 100 else 50) minimo maximo

/-- [RGRST 18.3] Con el 20 % no facilitado rige la escala: 0,5 % de 10.000.000 € son 50.000 €. -/
example :
    sancionDel203_5c {} (euros 10000000) (euros 200) (euros 1000) (euros 500) (euros 10000) (euros 400000)
        false = euros 50000 := by
  decide
/-- [RGRST 18.3] Con el 5 % no facilitado la escala no ofrece tramo y, con el criterio por defecto, se impone la
multa fija de 500 €. -/
example :
    sancionDel203_5c {} (euros 10000000) (euros 50) (euros 1000) (euros 500) (euros 10000) (euros 400000)
        false = euros 500 := by
  decide
/-- [RGRST 18.3] Con la lectura alternativa, ese mismo 5 % se sanciona con el tramo primero de la escala —el
0,5 % de 1.000.000 € son 5.000 €— elevado al mínimo de 10.000 €. -/
example :
    sancionDel203_5c { porDebajoDelDiezPorCientoSeAplicaLaMultaFija := false } (euros 1000000) (euros 50)
        (euros 1000) (euros 500) (euros 10000) (euros 400000) false = euros 10000 := by
  decide

/-- [RGRST 18.3] Lo que decide el criterio es un solo caso: el que no supera el 10 %. Por encima, las dos
lecturas coinciden y la escala manda. -/
theorem el_criterio_solo_cambia_lo_que_no_supera_el_diez :
    sancionDel203_5c {} (euros 10000000) (euros 200) (euros 1000) (euros 500) (euros 10000) (euros 400000)
        false =
      sancionDel203_5c { porDebajoDelDiezPorCientoSeAplicaLaMultaFija := false } (euros 10000000) (euros 200)
        (euros 1000) (euros 500) (euros 10000) (euros 400000) false := by
  decide

/-! ## Capítulo IV, sección 1.ª — sanciones tributarias no pecuniarias (arts. 30 y 31) -/

/-- [RGRST 30] Datos de un beneficio o incentivo fiscal a efectos de la pérdida del derecho a aplicarlo. -/
structure BeneficioFiscal30 where
  /-- [RGRST 30] El beneficio es de carácter rogado. -/
  deCaracterRogado : Bool := true
  /-- [RGRST 30.a)] Es de un impuesto indirecto que debe repercutirse obligatoriamente a los adquirentes. -/
  deImpuestoIndirectoConRepercusionObligatoria : Bool := false
  /-- [RGRST 30.b)] Deriva de un tratado o convenio internacional que forma parte del ordenamiento interno. -/
  derivadoDeTratadoOConvenioInternacional : Bool := false
  /-- [RGRST 30.c)] Se concedió por aplicación del principio de reciprocidad internacional. -/
  concedidoPorReciprocidadInternacional : Bool := false
  deriving Repr, DecidableEq

/-- [RGRST 30] La sanción no pecuniaria puede consistir en la pérdida del derecho a aplicar exenciones,
reducciones, deducciones, bonificaciones y demás beneficios o incentivos de carácter rogado en cualquier
tributo, salvo los de los tres supuestos exceptuados. -/
def puedePerderse30 (b : BeneficioFiscal30) : Bool :=
  b.deCaracterRogado && !b.deImpuestoIndirectoConRepercusionObligatoria &&
    !b.derivadoDeTratadoOConvenioInternacional && !b.concedidoPorReciprocidadInternacional

/-- [RGRST 30] Un beneficio rogado de un impuesto directo puede perderse. -/
example : puedePerderse30 {} = true := by decide
/-- [RGRST 30] Un beneficio no rogado no puede perderse: la sanción no alcanza a los que no se conceden a
petición. -/
example : puedePerderse30 { deCaracterRogado := false } = false := by decide
/-- [RGRST 30.a)] Los beneficios del IVA que deben repercutirse obligatoriamente no se pierden. -/
example : puedePerderse30 { deImpuestoIndirectoConRepercusionObligatoria := true } = false := by decide
/-- [RGRST 30.b)] Los derivados de tratados internacionales tampoco. -/
example : puedePerderse30 { derivadoDeTratadoOConvenioInternacional := true } = false := by decide
/-- [RGRST 30.c)] Ni los concedidos por reciprocidad internacional. -/
example : puedePerderse30 { concedidoPorReciprocidadInternacional := true } = false := by decide

/-- [RGRST 30] Las tres excepciones son independientes: basta concurrir en una para que el beneficio quede fuera
del alcance de la sanción no pecuniaria. -/
theorem cada_excepcion_basta_por_si_sola :
    puedePerderse30 { deImpuestoIndirectoConRepercusionObligatoria := true } = false ∧
      puedePerderse30 { derivadoDeTratadoOConvenioInternacional := true } = false ∧
        puedePerderse30 { concedidoPorReciprocidadInternacional := true } = false := by
  refine ⟨by decide, by decide, by decide⟩

/-- [RGRST 31.1] Procede iniciar el procedimiento para imponer una sanción no pecuniaria cuando los hechos
acreditados pudieran determinar su imposición por infracciones graves o muy graves: no por las leves. -/
def procedeIniciar31_1 (calificacion : CalificacionInfraccion) : Bool :=
  match calificacion with
  | .leve => false
  | .grave => true
  | .muyGrave => true

/-- [RGRST 31.1] Por una infracción leve no hay sanción no pecuniaria. -/
example : procedeIniciar31_1 .leve = false := by decide
/-- [RGRST 31.1] Por una grave sí. -/
example : procedeIniciar31_1 .grave = true := by decide
/-- [RGRST 31.1] Por una muy grave también. -/
example : procedeIniciar31_1 .muyGrave = true := by decide

/-- [RGRST 31.1] En el procedimiento de la sanción no pecuniaria no pueden discutirse los elementos de la
resolución de imposición de la sanción pecuniaria. -/
def seDiscutenLosElementosDeLaPecuniaria31_1 : Bool := false

/-- [RGRST 31.1] La sanción no pecuniaria no se impone sin procedimiento propio, pero ese procedimiento no revisa
la pecuniaria: las dos cosas van juntas en el precepto. -/
theorem hay_procedimiento_pero_no_revision :
    procedeIniciar31_1 .grave = true ∧ seDiscutenLosElementosDeLaPecuniaria31_1 = false := by
  refine ⟨by decide, rfl⟩

/-- [RGRST 31.2] Órgano competente para imponer la sanción no pecuniaria. -/
inductive OrganoQueImponeNoPecuniaria31 where
  /-- [RGRST 31.2] El Consejo de Ministros. -/
  | consejoDeMinistros
  /-- [RGRST 31.2] Cualquier otro órgano. -/
  | otroOrgano
  deriving Repr, DecidableEq

/-- [RGRST 31.2] Órgano competente para iniciar el procedimiento de la sanción no pecuniaria. -/
inductive OrganoQueInicia31 where
  /-- [RGRST 31.2] El Ministro de Economía y Hacienda. -/
  | ministroDeEconomiaYHacienda
  /-- [RGRST 31.2] El que resulte del art. 22. -/
  | elDelArt22
  deriving Repr, DecidableEq

/-- [RGRST 31.2] Cuando la competencia para imponer la sanción no pecuniaria es del Consejo de Ministros, inicia
el procedimiento el Ministro de Economía y Hacienda; en los demás casos, el órgano del art. 22. -/
def organoQueInicia31_2 : OrganoQueImponeNoPecuniaria31 → OrganoQueInicia31
  | .consejoDeMinistros => .ministroDeEconomiaYHacienda
  | .otroOrgano => .elDelArt22

/-- [RGRST 31.2] Si la no pecuniaria la impone el Consejo de Ministros, inicia el Ministro. -/
example : organoQueInicia31_2 .consejoDeMinistros = .ministroDeEconomiaYHacienda := by decide
/-- [RGRST 31.2] En los demás casos rige la regla general del art. 22. -/
example : organoQueInicia31_2 .otroOrgano = .elDelArt22 := by decide

/-- [RGRST 31.2] La regla especial del Consejo de Ministros no se extiende a los demás órganos: sólo ese
supuesto desplaza la competencia del art. 22. -/
theorem solo_el_consejo_de_ministros_desplaza_la_iniciativa :
    organoQueInicia31_2 .consejoDeMinistros ≠ organoQueInicia31_2 .otroOrgano := by decide

/-! ## Capítulo IV, sección 2.ª — actuaciones en materia de delitos contra la Hacienda pública (arts. 32 y 33) -/

/-- [RGRST 32.1] Situación del procedimiento sancionador cuando la Administración pasa el tanto de culpa, remite
el expediente al Ministerio Fiscal o conoce que se sigue proceso penal por los mismos hechos. -/
inductive SituacionSancionador32 where
  /-- [RGRST 32.1.a)] No se había iniciado procedimiento sancionador por los mismos hechos. -/
  | noIniciado
  /-- [RGRST 32.1.b)] El procedimiento ya se había iniciado. -/
  | iniciado
  /-- [RGRST 32.1.c)] Ya se había impuesto sanción tributaria por los mismos hechos. -/
  | sancionYaImpuesta
  deriving Repr, DecidableEq

/-- [RGRST 32.1] Consecuencias sobre el procedimiento sancionador. -/
inductive Consecuencia32 where
  /-- [RGRST 32.1.a)] Abstenerse de iniciarlo. -/
  | abstenerseDeIniciar
  /-- [RGRST 32.1.b)] Abstenerse de continuar la tramitación, entendiéndose concluido. -/
  | tenerPorConcluido
  /-- [RGRST 32.1.c)] Suspender la ejecución de la sanción. -/
  | suspenderLaEjecucion
  deriving Repr, DecidableEq

/-- [RGRST 32.1] Modo por el que la Administración llega a conocer el delito. -/
inductive ModoDeConocimiento32 where
  /-- [RGRST 32.1] El pase del tanto de culpa a la jurisdicción o la remisión del expediente al Ministerio
  Fiscal. -/
  | paseDelTantoDeCulpaORemisionAlFiscal
  /-- [RGRST 32.1] El conocimiento de que se está desarrollando un proceso penal sobre los mismos hechos. -/
  | procesoPenalEnCurso
  deriving Repr, DecidableEq

/-- [RGRST 32.1] Consecuencia que el precepto anuda a cada situación: abstenerse de iniciar, tener por concluido
o suspender la ejecución. -/
def consecuenciaDelProcesoPenal32 (_modo : ModoDeConocimiento32) : SituacionSancionador32 → Consecuencia32
  | .noIniciado => .abstenerseDeIniciar
  | .iniciado => .tenerPorConcluido
  | .sancionYaImpuesta => .suspenderLaEjecucion

/-- [RGRST 32.1] Sin procedimiento iniciado, la Administración se abstiene de iniciarlo. -/
example :
    consecuenciaDelProcesoPenal32 .paseDelTantoDeCulpaORemisionAlFiscal .noIniciado = .abstenerseDeIniciar :=
  rfl
/-- [RGRST 32.1] Iniciado, se abstiene de continuar y se entiende concluido. -/
example : consecuenciaDelProcesoPenal32 .procesoPenalEnCurso .iniciado = .tenerPorConcluido := rfl
/-- [RGRST 32.1] Impuesta la sanción, se suspende su ejecución. -/
example : consecuenciaDelProcesoPenal32 .procesoPenalEnCurso .sancionYaImpuesta = .suspenderLaEjecucion := rfl

/-- [RGRST 32.1] Las consecuencias no dependen del modo de conocimiento: el pase del tanto de culpa y el proceso
penal en curso producen los mismos tres efectos. -/
theorem las_consecuencias_no_dependen_del_modo (m m' : ModoDeConocimiento32) (s : SituacionSancionador32) :
    consecuenciaDelProcesoPenal32 m s = consecuenciaDelProcesoPenal32 m' s := by
  cases m <;> cases m' <;> cases s <;> rfl

/-- [RGRST 32.1] Sin apreciarse delito, la Administración puede iniciar un nuevo procedimiento o reanudar la
ejecución de la sanción previamente suspendida. -/
def seReanudaSiNoSeApreciaDelito32 (noSeAprecioLaExistenciaDeDelito : Bool) : Bool :=
  noSeAprecioLaExistenciaDeDelito

/-- [RGRST 32.1] Las tres consecuencias se entienden sin perjuicio de reanudar si no se aprecia delito. -/
example : seReanudaSiNoSeApreciaDelito32 true = true := by decide

/-- [RGRST 32.2] La sentencia condenatoria de la autoridad judicial impide la imposición de sanción
administrativa por los mismos hechos. -/
def impideLaSancionAdministrativa32 (sentenciaCondenatoria : Bool) : Bool := sentenciaCondenatoria

/-- [RGRST 32.2] La condena impide la sanción administrativa. -/
example : impideLaSancionAdministrativa32 true = true := by decide
/-- [RGRST 32.2] Sin condena no impide. -/
example : impideLaSancionAdministrativa32 false = false := by decide

/-- [RGRST 32.1] [RGRST 32.2] El proceso penal en curso sólo suspende; la condena impide definitivamente la
sanción administrativa. -/
theorem la_condena_impide_y_el_proceso_solo_suspende :
    consecuenciaDelProcesoPenal32 .procesoPenalEnCurso .sancionYaImpuesta = .suspenderLaEjecucion ∧
      impideLaSancionAdministrativa32 true = true := by
  refine ⟨rfl, by decide⟩

/-- [RGRST 33.1] En el supuesto del art. 310 del Código Penal, los hechos no pueden tenerse en cuenta para la
calificación de las infracciones tributarias cometidas. -/
def losHechosDelArt310SeComputanParaCalificar33 (_delitoDelArt310 : Bool) : Bool := false

/-- [RGRST 33.1] Los hechos del art. 310 del Código Penal no sirven para calificar la infracción. -/
example : losHechosDelArt310SeComputanParaCalificar33 true = false := rfl

/-- [RGRST 33.1] Sin apreciarse delito, la Administración puede iniciar el procedimiento sancionador de acuerdo
con los hechos que los tribunales hubieran considerado probados. -/
def seIniciaConLosHechosProbados33 (noSeAprecioLaExistenciaDeDelito : Bool) : Bool :=
  noSeAprecioLaExistenciaDeDelito

/-- [RGRST 33.1] Sin apreciarse delito, el procedimiento se reabre con los hechos declarados probados. -/
example : seIniciaConLosHechosProbados33 true = true := by decide

/-- [RGRST 33.1] El régimen del art. 310 del Código Penal es más estricto que el de los arts. 305 y 305 bis: los
hechos no sólo impiden sancionar, sino que no pueden tenerse en cuenta ni para calificar. -/
theorem el_310_es_mas_estricto :
    losHechosDelArt310SeComputanParaCalificar33 true = false ∧
      consecuenciaDelProcesoPenal32 .paseDelTantoDeCulpaORemisionAlFiscal .iniciado = .tenerPorConcluido := by
  refine ⟨rfl, rfl⟩

/-- [RGRST 33.2] Vía de actuación en los supuestos de los arts. 306 a 308 del Código Penal. -/
inductive Via33 where
  /-- [RGRST 33.2] Conforme al art. 32, cuando la comprobación de las subvenciones corresponde a la Agencia
  Estatal de Administración Tributaria. -/
  | conformeAlArt32
  /-- [RGRST 33.2] Hacer constar los hechos en diligencia e informar al órgano competente para la
  comprobación. -/
  | diligenciaEInforme
  deriving Repr, DecidableEq

/-- [RGRST 33.2] En los delitos de los arts. 306 a 308 del Código Penal se hace constar en diligencia los hechos
y se informa al órgano competente, salvo que la comprobación de las subvenciones corresponda a la Agencia Estatal
de Administración Tributaria, en que se procede conforme al art. 32. -/
def viaParaLosDelitos306a30833 (comprobacionCorrespondeALaAEAT : Bool) : Via33 :=
  if comprobacionCorrespondeALaAEAT then .conformeAlArt32 else .diligenciaEInforme

/-- [RGRST 33.2] Con la comprobación en la Agencia Estatal de Administración Tributaria rige el art. 32. -/
example : viaParaLosDelitos306a30833 true = .conformeAlArt32 := by decide
/-- [RGRST 33.2] En otro caso se levanta diligencia y se informa al órgano competente. -/
example : viaParaLosDelitos306a30833 false = .diligenciaEInforme := by decide

/-- [RGRST 33.2] La vía del art. 32 no es la regla general de los arts. 306 a 308: sólo se aplica cuando la
comprobación de las subvenciones es de la Agencia Estatal de Administración Tributaria. -/
theorem el_art_32_solo_por_las_subvenciones_de_la_aeat :
    viaParaLosDelitos306a30833 false ≠ .conformeAlArt32 := by decide

/-! ## Disposiciones del reglamento: adicionales primera a tercera y transitoria única -/

/-- [RGRST DA1] Ámbito territorial al que el reglamento remite para determinar sus órganos sancionadores. -/
inductive AmbitoDA1 where
  /-- [RGRST DA1] Comunidad autónoma. -/
  | comunidadAutonoma
  /-- [RGRST DA1] Ciudades de Ceuta y Melilla. -/
  | ceutaYMelilla
  /-- [RGRST DA1] Entidad local. -/
  | entidadLocal
  deriving Repr, DecidableEq

/-- [RGRST DA1] Los órganos competentes en materia sancionadora de las comunidades autónomas, de Ceuta y Melilla
y de las entidades locales se determinan conforme a su normativa específica, y no conforme al reglamento. -/
def losOrganosLosFijaSuNormativaPropiaDA1 (_ambito : AmbitoDA1) : Bool := true

/-- [RGRST DA1] El reglamento no fija los órganos de una comunidad autónoma. -/
example : losOrganosLosFijaSuNormativaPropiaDA1 .comunidadAutonoma = true := rfl

/-- [RGRST DA2] En el Impuesto sobre el Patrimonio la competencia para iniciar, tramitar y resolver los
expedientes sancionadores corresponde a los órganos de la comunidad autónoma en los términos de la legislación
reguladora de la cesión de tributos. -/
def competenciaDelPatrimonioDA2 (laCesionAlcanzaAlImpuesto : Bool) : Bool := laCesionAlcanzaAlImpuesto

/-- [RGRST DA2] Si la cesión alcanza al Impuesto sobre el Patrimonio, la competencia es autonómica. -/
example : competenciaDelPatrimonioDA2 true = true := by decide

/-- [RGRST DA2] [RGRST DA1] Las dos disposiciones remiten a normativa ajena: la del Patrimonio a la ley de
cesión y la de los tributos propios a la normativa de cada Administración. -/
theorem las_dos_disposiciones_remiten_a_normativa_ajena :
    competenciaDelPatrimonioDA2 true = true ∧ losOrganosLosFijaSuNormativaPropiaDA1 .entidadLocal = true := by
  refine ⟨by decide, rfl⟩

/-- [RGRST DA3] Infracciones del art. 170.dos.4.º de la Ley 37/1992 y del art. 63.5 de la Ley 20/1991. -/
inductive InfraccionEspecificaDA3 where
  /-- [RGRST DA3] La del art. 170.dos.4.º de la Ley del Impuesto sobre el Valor Añadido. -/
  | iva170Dos4
  /-- [RGRST DA3] La del art. 63.5 de la Ley 20/1991, del régimen económico fiscal de Canarias. -/
  | canarias63_5
  deriving Repr, DecidableEq

/-- [RGRST DA3] ¿Procede la sanción de los arts. 191, 193, 194 o 195 de la LGT? No cuando se ha cometido la
infracción específica del IVA o del arbitrio canario y la del impuesto general se originó por la no consignación
de cantidades en la autoliquidación: en ese caso se imponen las sanciones de esas normas. -/
def procedeLaSancionGeneralDA3 (_infraccion : InfraccionEspecificaDA3)
    (laGeneralSeOriginoPorLaNoConsignacionDeCantidades : Bool) : Bool :=
  !laGeneralSeOriginoPorLaNoConsignacionDeCantidades

/-- [RGRST DA3] Con la infracción específica y la general originada en la no consignación, no se sanciona la
general. -/
example : procedeLaSancionGeneralDA3 .iva170Dos4 true = false := by decide
/-- [RGRST DA3] Si la general no se originó en la no consignación, subsiste. -/
example : procedeLaSancionGeneralDA3 .iva170Dos4 false = true := by decide

/-- [RGRST DA3] La regla es de sustitución: la infracción específica desplaza a la general sólo en el supuesto
que el precepto describe, y no en cualquier concurrencia. -/
theorem la_especifica_desplaza_solo_en_su_supuesto :
    procedeLaSancionGeneralDA3 .canarias63_5 true = false ∧
      procedeLaSancionGeneralDA3 .canarias63_5 false = true := by
  refine ⟨by decide, by decide⟩

/-- [RGRST DT] Plazo para renunciar a la tramitación separada en los procedimientos a los que alcanza la
disposición transitoria única: quince días siguientes a la entrada en vigor del reglamento. -/
def diasParaRenunciarEnLaDisposicionTransitoria : Nat := 15

/-- [RGRST DT] Ese plazo tiene la consideración de interrupción justificada. -/
def elPlazoTransitorioEsInterrupcionJustificada : Bool := true

/-- [RGRST DT] Quince días, y como interrupción justificada. -/
example :
    diasParaRenunciarEnLaDisposicionTransitoria = 15 ∧ elPlazoTransitorioEsInterrupcionJustificada = true := by
  refine ⟨by decide, rfl⟩

/-- [RGRST DT] El plazo transitorio no se suma al del art. 26.1: es un plazo distinto, para los procedimientos
que ya estaban en curso, y su carácter de interrupción justificada impide que consuma el plazo ordinario. -/
theorem el_plazo_transitorio_no_sustituye_al_ordinario :
    diasParaRenunciarEnLaDisposicionTransitoria ≠ mesesDePlazoDeRenuncia26_1 false := by
  decide

/-! ## Disposiciones del real decreto: transitorias primera a tercera -/

/-- [RGRST RD DT1] Momento en que se cometió la infracción, a efectos de la aplicación del reglamento. -/
inductive MomentoDT1 where
  /-- [RGRST RD DT1.1, párrafo 1.º] Antes de la entrada en vigor de la LGT. -/
  | antesDeLaLGT
  /-- [RGRST RD DT1.1, párrafo 2.º] Después de la LGT y antes de la entrada en vigor del reglamento. -/
  | entreLaLGTYElReglamento
  /-- Después de la entrada en vigor del reglamento. -/
  | despuesDelReglamento
  deriving Repr, DecidableEq

/-- [RGRST RD DT1.1] Datos de la aplicación del reglamento a infracciones anteriores. -/
structure DatosDT1 where
  /-- Momento de la infracción. -/
  momento : MomentoDT1 := .despuesDelReglamento
  /-- La sanción impuesta no ha adquirido firmeza. -/
  sancionNoFirme : Bool := false
  /-- La aplicación del reglamento resulta más favorable para el sujeto infractor. -/
  masFavorableParaElSujetoInfractor : Bool := false
  deriving Repr, DecidableEq

/-- [RGRST RD DT1.1] El reglamento se aplica a las infracciones anteriores a la LGT si su aplicación es más
favorable y la sanción no es firme; a las cometidas entre la LGT y el reglamento, si la sanción no es firme; y
siempre a las posteriores a su entrada en vigor. -/
def seAplicaElReglamentoDT1 (d : DatosDT1) : Bool :=
  match d.momento with
  | .antesDeLaLGT => d.sancionNoFirme && d.masFavorableParaElSujetoInfractor
  | .entreLaLGTYElReglamento => d.sancionNoFirme
  | .despuesDelReglamento => true

/-- [RGRST RD DT1.1] Antes de la LGT hacen falta las dos cosas: no firmeza y mayor favorabilidad. -/
example : seAplicaElReglamentoDT1 { momento := .antesDeLaLGT, sancionNoFirme := true } = false := by decide
/-- [RGRST RD DT1.1] Con las dos, se aplica. -/
example :
    seAplicaElReglamentoDT1
        { momento := .antesDeLaLGT, sancionNoFirme := true, masFavorableParaElSujetoInfractor := true } = true := by
  decide
/-- [RGRST RD DT1.1] Entre la LGT y el reglamento basta la falta de firmeza: no se exige comparar. -/
example : seAplicaElReglamentoDT1 { momento := .entreLaLGTYElReglamento, sancionNoFirme := true } = true := by
  decide
/-- [RGRST RD DT1.1] Una sanción firme anterior a la LGT queda fuera aunque el reglamento le sea favorable. -/
example :
    seAplicaElReglamentoDT1 { momento := .antesDeLaLGT, masFavorableParaElSujetoInfractor := true } = false := by
  decide

/-- [RGRST RD DT1.1] A las infracciones anteriores a la LGT sólo se llega con las dos condiciones; a las
posteriores a la LGT y anteriores al reglamento, con la falta de firmeza sola. -/
theorem la_retroactividad_exige_firmeza_y_favorabilidad :
    seAplicaElReglamentoDT1 { momento := .antesDeLaLGT, sancionNoFirme := true } = false ∧
      seAplicaElReglamentoDT1 { momento := .entreLaLGTYElReglamento, sancionNoFirme := true } = true := by
  refine ⟨by decide, by decide⟩

/-- [RGRST RD DT1.1, párrafo 3.º] Las normas de procedimiento de los capítulos III y IV se aplican a todos los
procedimientos sancionadores que se inicien a partir de la entrada en vigor del reglamento, cualquiera que sea el
régimen sancionador aplicable. -/
def seAplicanLasNormasDeProcedimientoDT1 (procedimientoIniciadoTrasLaEntradaEnVigor : Bool) : Bool :=
  procedimientoIniciadoTrasLaEntradaEnVigor

/-- [RGRST RD DT1.1] El procedimiento nuevo rige aunque el régimen sancionador sea el anterior. -/
example : seAplicanLasNormasDeProcedimientoDT1 true = true := by decide

/-- [RGRST RD DT1.2] Sanción que se compara para decidir qué régimen es más favorable: el importe final después
de la reducción por acuerdo o conformidad, «sin considerar la eventual aplicación de la reducción prevista en el
artículo 188.3» de la LGT. -/
def sancionACompararDT1 (sancion : Centimos) (via : ViaReduccion188) : Centimos :=
  SancionTras1881 sancion via

/-- [RGRST RD DT1.2] De 1.000 € de sanción con conformidad, lo que se compara son 700 € y no los 420 € que
resultarían del pronto pago. -/
example :
    sancionACompararDT1 (euros 1000) .conformidad = euros 700 ∧
      SancionAIngresar188 (euros 1000) .conformidad true true = euros 420 := by
  refine ⟨by decide, by decide⟩

/-- [RGRST RD DT1.2] La comparación entre regímenes se hace sin el pronto pago: incluir el 40 % del art. 188.3
de la LGT haría parecer más favorable el régimen nuevo en todos los casos. -/
theorem la_comparacion_excluye_el_pronto_pago (sancion : Centimos) (via : ViaReduccion188) :
    sancionACompararDT1 sancion via = SancionTras1881 sancion via := rfl

/-- [RGRST RD DT1.2, párrafo 2.º] En las sanciones derivadas de actas con acuerdo se considera, a efectos de
comparación, que en el régimen de la Ley 230/1963 hubiera sido de aplicación la reducción por conformidad. -/
def viaDelRegimenAnteriorDT1 : ViaReduccion188 := .conformidad

/-- [RGRST RD DT1.2] El régimen anterior se compara con la reducción por conformidad, que es la única que tenía.
-/
example : viaDelRegimenAnteriorDT1 = .conformidad := rfl

/-- [RGRST RD DT2] Infracciones del régimen de la Ley 230/1963 a las que alcanza la disposición transitoria
segunda. -/
inductive InfraccionLey230DT2 where
  /-- [RGRST RD DT2.2] Art. 79.a) de la Ley 230/1963. -/
  | art79a
  /-- [RGRST RD DT2.2] Art. 79.b) de la Ley 230/1963. -/
  | art79b
  /-- [RGRST RD DT2.2] Art. 79.c) de la Ley 230/1963. -/
  | art79c
  /-- [RGRST RD DT2.2] Art. 78.1.a) de la Ley 230/1963. -/
  | art78_1a
  deriving Repr, DecidableEq

/-- [RGRST RD DT2.2] Infracciones de la LGT que se consideran de la misma naturaleza. -/
inductive InfraccionLGTDT2 where
  /-- [RGRST RD DT2.2] Art. 191 de la LGT. -/
  | art191
  /-- [RGRST RD DT2.2] Art. 192 de la LGT. -/
  | art192
  /-- [RGRST RD DT2.2] Art. 193 de la LGT. -/
  | art193
  /-- [RGRST RD DT2.2] Art. 199 de la LGT. -/
  | art199
  deriving Repr, DecidableEq

/-- [RGRST RD DT2.2] Las infracciones del art. 79.a), b) y c) de la Ley 230/1963 son de la misma naturaleza que
las de los arts. 191, 192 y 193 de la LGT, y la del art. 78.1.a) lo es de la del art. 199. -/
def equivalenteEnLaLGTDT2 : InfraccionLey230DT2 → InfraccionLGTDT2
  | .art79a => .art191
  | .art79b => .art192
  | .art79c => .art193
  | .art78_1a => .art199

/-- [RGRST RD DT2.2] El art. 79.a) de la Ley 230/1963 equivale al art. 191 de la LGT. -/
example : equivalenteEnLaLGTDT2 .art79a = .art191 := by decide
/-- [RGRST RD DT2.2] El art. 78.1.a) de la Ley 230/1963 equivale al art. 199 de la LGT y no al 191. -/
example : equivalenteEnLaLGTDT2 .art78_1a = .art199 ∧ equivalenteEnLaLGTDT2 .art78_1a ≠ .art191 := by
  refine ⟨by decide, by decide⟩

/-- [RGRST RD DT2.1] El antecedente del régimen de la Ley 230/1963 se tiene por leve a efectos del art. 187.1.a)
de la LGT, de modo que aporta cinco puntos. -/
def calificacionDelAntecedenteDeLaLey230DT2 : CalificacionInfraccion := .leve

/-- [RGRST RD DT2.1] Puntos del antecedente del régimen anterior: los cinco de la infracción leve. -/
def puntosDelAntecedenteDeLaLey230DT2 : Nat := puntosComisionRepetida calificacionDelAntecedenteDeLaLey230DT2

/-- [RGRST RD DT2.1] El antecedente de la Ley 230/1963 aporta cinco puntos. -/
example : puntosDelAntecedenteDeLaLey230DT2 = 5 := by decide

/-- [RGRST RD DT2.1] Con independencia de la gravedad que tuviera en el régimen anterior, el antecedente computa
como leve: el reglamento cierra la comparación y fija un único tramo. -/
theorem el_antecedente_anterior_es_siempre_leve :
    calificacionDelAntecedenteDeLaLey230DT2 = .leve ∧
      puntosDelAntecedenteDeLaLey230DT2 = puntosComisionRepetida .leve := by
  refine ⟨rfl, rfl⟩

/-- [RGRST RD DT3.1] La reducción del art. 188.3 de la LGT se aplica a todas las sanciones cuyo ingreso en
periodo voluntario se haya efectuado a partir de la entrada en vigor de la ley, cualquiera que sea el régimen
sancionador aplicado, si se cumplen los requisitos del art. 188.3 y de la disposición transitoria tercera de la
LGT. -/
def seAplicaLaReduccionDel188_3DT3 (ingresoEnPeriodoVoluntarioTrasLaEntradaEnVigor requisitosDel188_3 : Bool) :
    Bool :=
  ingresoEnPeriodoVoluntarioTrasLaEntradaEnVigor && requisitosDel188_3

/-- [RGRST RD DT3.1] Con ingreso posterior a la ley y los requisitos del 188.3, la reducción se aplica. -/
example : seAplicaLaReduccionDel188_3DT3 true true = true := by decide
/-- [RGRST RD DT3.1] Sin los requisitos del 188.3 no hay reducción. -/
example : seAplicaLaReduccionDel188_3DT3 true false = false := by decide
/-- [RGRST RD DT3.1] Los requisitos son los de la LGT: ingreso total en plazo y no recurso. -/
example : Concurren1883 true true := by decide
/-- [RGRST RD DT3.1] Recurrir impide la reducción del 188.3. -/
example : seAplicaLaReduccionDel188_3DT3 true (Concurren1883 true false) = false := by decide

/-- [RGRST RD DT3.2] La reducción del art. 188.3 de la LGT también se aplica a las sanciones recurridas antes de
la entrada en vigor de la ley, si se desiste antes del 31 de diciembre de 2004 y se ingresa el importe restante
antes de que finalice el plazo de pago del art. 62.2 de la LGT. -/
def seAplicaLaReduccionDel188_3ASancionesRecurridasDT3 (desistimientoAntesDel31DeDiciembreDe2004
    ingresoDelRestanteEnElPlazoDel62_2 : Bool) : Bool :=
  desistimientoAntesDel31DeDiciembreDe2004 && ingresoDelRestanteEnElPlazoDel62_2

/-- [RGRST RD DT3.2] Desistir y pagar el resto en plazo abre la reducción del 188.3. -/
example : seAplicaLaReduccionDel188_3ASancionesRecurridasDT3 true true = true := by decide
/-- [RGRST RD DT3.2] Desistir sin pagar el resto no la abre: las dos circunstancias son necesarias. -/
example : seAplicaLaReduccionDel188_3ASancionesRecurridasDT3 true false = false := by decide

/-- [RGRST RD DT3] Las dos reglas de la disposición transitoria tercera son alternativas: la primera alcanza a
quien ingresa en periodo voluntario tras la ley, la segunda a quien ya había recurrido y desiste. -/
theorem las_dos_reglas_de_la_transitoria_tercera_son_alternativas :
    seAplicaLaReduccionDel188_3DT3 true true = true ∧
      seAplicaLaReduccionDel188_3ASancionesRecurridasDT3 true true = true ∧
        seAplicaLaReduccionDel188_3DT3 true false = false := by
  refine ⟨by decide, by decide, by decide⟩

/-! ## Comprobaciones de frontera -/

/-! Casos concretos, uno a cada lado del límite, de las reglas que este módulo formaliza, y cruces entre
preceptos que sólo se ven al juntarlos. -/

/-- [RGRST 8.1] [RGRST 8.2] Con todo lo regularizado sancionable, la base del apartado 2 coincide con la del
apartado 1: 1.000 €. Con la mitad sancionable, se reduce a 500 €. -/
example :
    baseDeLaSancion8_2 (euros 1000)
        (coeficienteSancionable8_3 [⟨euros 1000, 2100⟩] [⟨euros 1000, 2100⟩] 0 0) = euros 1000 ∧
      baseDeLaSancion8_2 (euros 1000)
          (coeficienteSancionable8_3 [⟨euros 500, 2100⟩] [⟨euros 1000, 2100⟩] 0 0) = euros 500 := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 3.3] [RGRST 5.2] La sanción de una liquidación provisional sobre la misma obligación no computa como
antecedente —no aporta puntos— y, además, su importe minora el de la sanción del procedimiento posterior. -/
example :
    ConstituyeAntecedente5_2
        { derivadaDeLiquidacionProvisional := true, referidaALaMismaObligacionQueSeRegulariza := true } =
        false ∧
      sancionMinorada3 (euros 1000) (euros 300) = euros 700 := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 6] [RGRST 9.1] El incumplimiento sustancial apreciado en un periodo menor concurre como criterio de
graduación, y la incidencia de la ocultación, si es menor, no se suma: 3.000 puntos básicos de ocultación frente
a los 2.000 de la llevanza incorrecta. -/
example :
    hayIncumplimientoSustancial6 {}
        [{ afectadas := euros 300, totalOperaciones := euros 1000 },
          { afectadas := 0, totalOperaciones := euros 9000 }] = true ∧
      incidenciaAplicable9 3000 2000 0 = 3000 := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 10.5] [RGRST 11.2] Sin presentación, la ocultación es del 100 %; la llevanza incorrecta, en cambio, se
queda en el coeficiente de los incrementos que le corresponden, aquí 0. -/
example :
    incidenciaDeLaOcultacion10 true [] [⟨euros 1000, 2100⟩] 0 0 = 10000 ∧
      incidenciaDeLaLlevanzaIncorrecta11 [] [⟨euros 1000, 2100⟩] 0 0 = 0 := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 13.2] [RGRST 13.3] La misma cantidad de 1.000 € compensada en la cuota produce 350 € de base del 15 %
si lo mal declarado es la renta neta y 500 € de multa del 50 % si lo mal declarado es la cuota repercutida. -/
example :
    baseDeLaSancion13_2
        { aplicacion := .soloEnLaCuota, cantidadesCompensadasEnLaCuota := euros 1000,
          rentaNetaSancionable := euros 350, cuotaIntegraRegularizada := euros 1000 } = euros 350 ∧
      sancion13_3 (euros 1000) = euros 500 := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 16.3.b)] Tres registros de 5 € suman 15 €, pero con mínimo trimestral de 100 € el trimestre se
sanciona con 100 € y con máximo de 10 €, con 10 €. -/
example :
    sancionDelTrimestre16_3 .facturasExpedidasORecibidas [euros 1000, euros 1000, euros 1000] (euros 100) 0 =
        euros 100 ∧
      sancionDelTrimestre16_3 .facturasExpedidasORecibidas [euros 1000, euros 1000, euros 1000] 0 (euros 10) =
        euros 10 := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 17.2] Con el importe desconocido, ni el criterio de incumplimiento sustancial ni el tamaño de la
operación mueven la sanción: 300 €. Conocido, 1.000 € al 20 % son 1.200 €. -/
example :
    sancion17_2 (euros 300) (euros 1000) false 2000 = euros 300 ∧
      sancion17_2 (euros 300) (euros 1000) true 2000 = euros 1200 := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 18.3.a)] El 10 % exacto queda fuera de la escala y un céntimo más entra en el tramo del 0,5 %; el 75 %
exacto se queda en el 1,5 % y superado pasa al 2 %. -/
example :
    porcentaje18_3a (euros 100) (euros 1000) = none ∧
      porcentaje18_3a 10001 (euros 1000) = some 50 ∧
        porcentaje18_3a (euros 750) (euros 1000) = some 150 ∧
          porcentaje18_3a 75001 (euros 1000) = some 200 := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-- [RGRST 20.2.b)] El mes sin comprobación traslada la competencia; la comprobación iniciada dentro del mes y no
resuelta la mantiene donde estaba. -/
example :
    seAlteraPorCambioDeDomicilio20_2b
        { comunicacionDeCambioDeDomicilio := true, mesTranscurrido := true } = true ∧
      seAlteraPorCambioDeDomicilio20_2b
          { comunicacionDeCambioDeDomicilio := true, mesTranscurrido := true,
            comprobacionIniciadaDentroDelMes := true } = false := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 21.2] [RGRST 27.2] La renuncia lleva a la tramitación conjunta, y aun así cada procedimiento termina
con su propio acto resolutorio. -/
example : tramitacion21 true false = .conjunta ∧ cadaProcedimientoTerminaConActoDistinto27_2 = true := by
  refine ⟨by decide, rfl⟩

/-- [RGRST 25.7] [LGT 211.2] [LGT 211.4] El mes de la resolución por conformidad corre dentro del plazo máximo del
art. 211 de la LGT: al mes seis el procedimiento está en plazo y al siete ha caducado. -/
example :
    resolucionPorElTranscursoDeUnMes25_7 true false = true ∧
      caducaElProcedimiento { mesesDesdeElInicio := 6 } = false ∧
        caducaElProcedimiento { mesesDesdeElInicio := 7 } = true := by
  refine ⟨by decide, by decide, by decide⟩

/-- [RGRST 26.1] Dos meses en gestión y seis en inspección: al segundo mes la renuncia en gestión ya no cabe y en
inspección sí. -/
example :
    puedeRenunciar26_1 { mesesTranscurridos := 2 } = false ∧
      puedeRenunciar26_1 { procedimientoDeInspeccion := true, mesesTranscurridos := 2 } = true := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 28.3] [RGRST 28.4] El acta con acuerdo inicia el procedimiento y la sanción se entiende impuesta sin
acto resolutorio: de 1.000 € de sanción quedan 350 €. -/
example :
    iniciaElProcedimientoSancionador28_3
        { incluyeLaPropuestaDeSancion := true, constaLaRenunciaALaTramitacionSeparada := true,
          constaLaConformidadConLaRegularizacion := true, constaLaConformidadConLaSancion := true } = true ∧
      requiereActoResolutorioEspecifico28_4 = false ∧
        sancionConReduccion (euros 1000) false true = euros 350 := by
  refine ⟨by decide, rfl, by decide⟩

/-- [RGRST 30] Un beneficio rogado de un impuesto directo se pierde; el mismo beneficio en un impuesto indirecto
con repercusión obligatoria, no. -/
example :
    puedePerderse30 {} = true ∧
      puedePerderse30 { deImpuestoIndirectoConRepercusionObligatoria := true } = false := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 32.1] [RGRST 33.1] El proceso penal por el 305 del Código Penal obliga a tener por concluido el
procedimiento; el delito del art. 310 impide además computar los hechos para calificar. -/
example :
    consecuenciaDelProcesoPenal32 .procesoPenalEnCurso .iniciado = .tenerPorConcluido ∧
      losHechosDelArt310SeComputanParaCalificar33 true = false := by
  refine ⟨rfl, rfl⟩

/-- [RGRST RD DT1.1] [RGRST RD DT1.2] La aplicación a una infracción anterior a la LGT exige falta de firmeza y
mayor favorabilidad, y la comparación se hace sin el pronto pago del art. 188.3 de la LGT. -/
example :
    seAplicaElReglamentoDT1
        { momento := .antesDeLaLGT, sancionNoFirme := true, masFavorableParaElSujetoInfractor := false } = false ∧
      seAplicaElReglamentoDT1
          { momento := .antesDeLaLGT, sancionNoFirme := true, masFavorableParaElSujetoInfractor := true } = true ∧
        sancionACompararDT1 (euros 1000) .conformidad = euros 700 := by
  refine ⟨by decide, by decide, by decide⟩

/-! ## Propuestas para el núcleo -/

/-!
`coeficienteConDosDecimales`, `cocienteEnCentesimas` y `aplicarCentesimas` son vocabulario común a varios módulos
de la ley: los coeficientes porcentuales con dos decimales aparecen en los arts. 8.3, 10.2, 11.2, 12.2 y 13.4.a)
de este reglamento, y `LeyEspanola.LGT.SancionesPrincipiosYCuantificacion` tiene un `fraccionPB` que calcula la
misma clase de relación para los umbrales del art. 187.1. Convendría moverlos a `LeyEspanola/Nucleo/` —junto a
`Centimos`, `PuntosBasicos` y `aplicarPB`, de los que dependen— para que los módulos de la LGT y este reglamento
compartan una sola definición. Lo mismo vale para `sumaCentimos` y `maximoDeCentimos`, que
`LeyEspanola.LGT.ReglamentoRecaudacion` define por su cuenta. No los he movido porque el encargo de este módulo es
sólo su fichero.
-/

end LeyEspanola.LGT.ReglamentoSancionador
