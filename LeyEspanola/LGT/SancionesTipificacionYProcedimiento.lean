import LeyEspanola.LGT.Tipos

/-!
# Título IV, capítulos III y IV, de la Ley 58/2003, General Tributaria: tipificación de las
infracciones y sanciones tributarias y procedimiento sancionador (arts. 191 a 212)

Formaliza el capítulo III (clasificación de las infracciones y sanciones tributarias) y el capítulo IV
(procedimiento sancionador) del título IV de la Ley 58/2003, de 17 de diciembre, General Tributaria,
sobre el texto consolidado de `fuentes/es/BOE-A-2003-23186.md` (última actualización de 25/11/2026),
líneas 3814-4461, con las reformas de la Ley 34/2015, de la Ley 7/2012 y de la Ley 11/2021 ya
incorporadas al texto.

Se formaliza:
* el art. 191 (dejar de ingresar la deuda tributaria que debiera resultar de una autoliquidación): la
  base de la sanción ([LGT 191.1]), la calificación leve con su umbral de 3.000 euros y su multa del
  50 % ([LGT 191.2]), la grave con los tres supuestos del apartado 3 y el intervalo del 50 al 100 %
  ([LGT 191.3]), la muy grave por medios fraudulentos o por retenciones superiores al 50 % con el
  intervalo del 100 al 150 % ([LGT 191.4]), la regla de la devolución obtenida indebidamente
  ([LGT 191.5]) y la regularización posterior sin requerimiento, siempre leve ([LGT 191.6]);
* los arts. 192 y 193, que repiten los umbrales y porcentajes del art. 191 pero sin el supuesto de
  las cantidades retenidas ([LGT 192.1], [LGT 192.2], [LGT 192.3], [LGT 192.4], [LGT 193.1],
  [LGT 193.2], [LGT 193.3], [LGT 193.4]);
* el art. 194: el 15 % sobre la devolución solicitada y no obtenida ([LGT 194.1]) y los 300 euros
  fijos por beneficios o incentivos fiscales ([LGT 194.2]);
* el art. 195: la infracción por partidas positivas o negativas y créditos tributarios aparentes
  ([LGT 195.1]), el 15 % sobre las partidas de la base y el 50 % sobre las de la cuota
  ([LGT 195.2]) y la deducción de la sanción en la ulterior ([LGT 195.3]);
* las infracciones de imputación de las entidades sometidas a un régimen de imputación de rentas
  ([LGT 196.1], [LGT 196.2], [LGT 197.1], [LGT 197.2]);
* el art. 198: los 200 euros de la declaración extemporánea, los 400 de las censales y del
  representante y los 20 euros por dato con mínimo de 300 y máximo de 20.000 ([LGT 198.1]), la
  reducción a la mitad de la sanción y de sus límites por presentación sin requerimiento previo
  ([LGT 198.2]), la compatibilidad con el art. 203 ([LGT 198.3]), el 1 por 1.000 aduanero con mínimo
  de 100 euros elevado a 600 para la declaración sumaria de entrada ([LGT 198.4]), los 100 euros del
  domicilio fiscal ([LGT 198.5]) y los 200 euros de las condiciones de la autorización ([LGT 198.6]);
* el art. 199: los 150 y 250 euros fijos ([LGT 199.1], [LGT 199.2], [LGT 199.3]), los 200 euros por
  dato y los 100 euros por dato con mínimo de 250 ([LGT 199.4]), los tramos del 0,5, 1, 1,5 y 2 %
  con el mínimo de 500 euros y el 1 % por presentación no electrónica ([LGT 199.5]), el incremento
  del 100 % por comisión repetida ([LGT 199.6]) y el 1 por 1.000 aduanero ([LGT 199.7]);
* el art. 200: los incumplimientos contables y registrales ([LGT 200.1]), su calificación grave
  ([LGT 200.2]) y las siete multas del apartado 3 ([LGT 200.3]);
* el art. 201: el 1 % por incumplir los requisitos de facturación, el 2 % o 300 euros por operación
  por falta de expedición o conservación ([LGT 201.1], [LGT 201.2]), el 75 % por facturas con datos
  falsos ([LGT 201.3]), los 150 euros por documento de circulación ([LGT 201.4]) y el incremento del
  100 % ([LGT 201.5]);
* el art. 201 bis: las circunstancias de la fabricación y comercialización de sistemas
  ([LGT 201bis.1]), la tenencia ([LGT 201bis.2]), la calificación grave ([LGT 201bis.3]) y los
  150.000, 1.000 y 50.000 euros del apartado 4 ([LGT 201bis.4]);
* el art. 202: los 150 euros por el número de identificación fiscal ([LGT 202.1]), el 5 % con mínimo
  de 1.000 euros de las entidades de crédito ([LGT 202.2]) y los 30.000 euros por datos falsos en la
  solicitud ([LGT 202.3]);
* el art. 203: la resistencia, obstrucción, excusa o negativa ([LGT 203.1]), su calificación grave
  ([LGT 203.2]), los 150 euros generales ([LGT 203.3]), la escala de 150, 300 y 600 euros
  ([LGT 203.4]), la escala de 300 y 1.500 euros con el 2 % o el 3 % de la cifra de negocios
  ([LGT 203.5]), las multas del procedimiento de inspección ([LGT 203.6]), la extensión a los
  funcionarios extranjeros ([LGT 203.7]) y el 2 % por quebrantar medidas cautelares ([LGT 203.8]);
* los arts. 204, 205 y 206: el deber de sigilo con sus 300 euros por dato ([LGT 204.1],
  [LGT 204.2]), la comunicación de datos al pagador con el 35 % y el 150 % ([LGT 205.1], [LGT 205.2],
  [LGT 205.3]) y los 150 euros del certificado de retenciones ([LGT 206.1], [LGT 206.2]);
* el art. 206 bis: los supuestos del conflicto en la aplicación de la norma ([LGT 206bis.1]), la
  exigencia de criterio administrativo previo y publicado ([LGT 206bis.2]), la calificación grave
  ([LGT 206bis.3]), el 50 %, 15 % y 50 % de su apartado 4 ([LGT 206bis.4]), la incompatibilidad con
  los arts. 191, 193, 194 y 195 ([LGT 206bis.5]) y la aplicación del art. 188 ([LGT 206bis.6]);
* el procedimiento sancionador: el orden de prelación de normas ([LGT 207]), la tramitación separada
  con la renuncia y las actas con acuerdo, los derechos del afectado y las notificaciones
  ([LGT 208.1], [LGT 208.2], [LGT 208.3], [LGT 208.4]), el inicio de oficio ([LGT 209.1]) y el plazo
  de seis meses para incoar el procedimiento ([LGT 209.2]), la instrucción con la propuesta de
  resolución y sus quince días de alegaciones ([LGT 210.1], [LGT 210.2], [LGT 210.3], [LGT 210.4],
  [LGT 210.5]), la terminación por resolución o caducidad con el plazo máximo de seis meses y el
  efecto de la caducidad ([LGT 211.1], [LGT 211.2], [LGT 211.3], [LGT 211.4], [LGT 211.5]) y los
  recursos contra sanciones con la suspensión automática sin garantías ([LGT 212.1], [LGT 212.2],
  [LGT 212.3]).

Simplificaciones:
* Los importes van en céntimos de euro y los porcentajes en puntos básicos, con división entera
  truncada, como en `LeyEspanola/LGT/Tipos.lean`.
  Caso: el 50 % de 3.001 € (300.100 céntimos) da 150.050 céntimos, es decir 1.500,50 €, y el céntimo
  suelto de un porcentaje impar se pierde.
  Fuente: art. 191.2 LGT (BOE-A-2003-23186, texto consolidado de 25/11/2026): «multa pecuniaria
  proporcional del 50 por ciento».
* Los umbrales porcentuales se comprueban con productos cruzados exactos (`superaPorcentaje`), sin
  dividir: «un porcentaje superior al 50 por ciento» es `parte * 10000 > total * 5000`.
  Caso: retenciones de 5.000 € (500.000 céntimos) sobre una base de 9.999 € (999.900 céntimos). Con
  productos cruzados, 5.000.000.000 supera a 4.999.500.000 y la infracción es muy grave; con el cociente
  truncado saldrían 5.000 puntos básicos, exactamente el 50 %, y sería grave.
  Fuente: art. 191.4 LGT: «siempre que las retenciones practicadas y no ingresadas ... representen un
  porcentaje superior al 50 por ciento del importe de la base de la sanción».
* Los plazos en meses se cuentan como meses completos transcurridos, sin calendario de días hábiles
  (no se importa `LeyEspanola/Nucleo/Calendario.lean`, que es de la Constitución).
  Caso: notificada la liquidación el 1 de enero, el acuerdo de inicio notificado el 1 de julio está en
  plazo (seis meses) y el notificado el 2 de julio no lo está.
  Fuente: art. 209.2 LGT: «una vez transcurrido el plazo de seis meses desde que se hubiese notificado
  o se entendiese notificada la correspondiente liquidación o resolución»; art. 211.2 LGT: «deberá
  concluir en el plazo máximo de seis meses contados desde la notificación de la comunicación de
  inicio del procedimiento».
* Las magnitudes que el texto remite a otros datos (cifra de negocios, valor de las mercancías,
  valor facial del efecto, cargos y abonos, importe de las operaciones) se reciben ya determinadas
  como importes, porque el módulo no formaliza la contabilidad ni la facturación.
  Caso: una entidad de crédito que abona 30.000 € en una cuenta con el número de identificación fiscal
  de otra persona se sanciona con el 5 % de 30.000 € (1.500 €); el módulo recibe esos 30.000 € y no
  los reconstruye.
  Fuente: art. 202.2 LGT: «multa pecuniaria proporcional del cinco por ciento de las cantidades
  indebidamente abonadas o cargadas».
* La ocultación del art. 184.2 se recibe como hecho ya apreciado, con su requisito de que la incidencia
  de la deuda derivada de la ocultación supere el 10 por ciento de la base de la sanción, porque medir esa
  incidencia exige reconstruir la deuda que el obligado dejó de declarar.
  Caso: con una base de 20.000 € y una incidencia de la ocultación de 1.500 € (7,5 %) no hay ocultación y,
  sin otros hechos, la infracción es leve; con 3.000 € de incidencia (15 %) hay ocultación y, como la base
  supera los 3.000 €, la infracción es grave.
  Fuente: art. 184.2 LGT: «se entenderá que existe ocultación de datos a la Administración tributaria
  cuando no se presenten declaraciones o se presenten declaraciones en las que se incluyan hechos u
  operaciones inexistentes o con importes falsos, ... siempre que la incidencia de la deuda derivada de la
  ocultación en relación con la base de la sanción sea superior al 10 por ciento».
* La graduación del art. 187 (comisión repetida de infracciones y perjuicio económico para la Hacienda
  Pública, que incrementan el porcentaje mínimo de las multas graves y muy graves) se deja fuera del
  cálculo: las multas se devuelven como el intervalo que fija el texto.
  Caso: una infracción grave del art. 191.3 con comisión repetida por una infracción leve anterior se
  sanciona, según el art. 187.1.a), con un mínimo del 55 % en lugar del 50 %; el módulo devuelve el
  intervalo del 50 al 100 %.
  Fuente: art. 191.3 LGT: «se graduará incrementando el porcentaje mínimo conforme a los criterios de
  comisión repetida de infracciones tributarias y de perjuicio económico ..., con los incrementos
  porcentuales previstos para cada caso en los párrafos a) y b) del apartado 1 del artículo 187».

Interpretaciones:
* El art. 191.6 se aplica con preferencia sobre los apartados 2 a 4, como dice su encabezamiento («No
  obstante lo dispuesto en los apartados anteriores, siempre constituirá infracción leve»): aunque
  concurran medios fraudulentos o retenciones superiores al 50 %, la falta de ingreso regularizada
  después sin requerimiento previo es leve.
  Caso: un obligado que dejó de ingresar 20.000 € con facturas falsas y los regulariza en una
  autoliquidación posterior presentada sin cumplir el art. 27.4, sin requerimiento previo, responde
  por infracción leve del 50 % (10.000 €) y no por la muy grave del 150 %.
  Fuente: art. 191.6 LGT; art. 27.1 LGT, que define los recargos por declaración extemporánea como los
  que se devengan «como consecuencia de la presentación de autoliquidaciones o declaraciones fuera de
  plazo sin requerimiento previo de la Administración tributaria»; art. 27.4 LGT, que exige que «las
  autoliquidaciones extemporáneas deberán identificar expresamente el período impositivo de liquidación
  al que se refieren y deberán contener únicamente los datos relativos a dicho período».
* El art. 194.1 solo se aplica cuando la devolución solicitada no se ha obtenido: si se obtuvo, la
  infracción es la del art. 193 (o la del art. 191.5 si la regularización se sanciona por el art. 191).
  Caso: quien solicita 6.000 € de devolución con datos falsos y no los cobra responde del 15 %
  (900 €) del art. 194.1; si los cobra, responde del 50 % del art. 193.2 (3.000 €).
  Fuente: art. 194.1 LGT: «sin que las devoluciones se hayan obtenido»; art. 191.5 LGT, segundo
  párrafo: «no será sancionable la infracción a la que se refiere el artículo 193».
* El art. 203.4 no prevé un cuarto requerimiento: desde el tercero se mantiene la multa de 600 euros,
  porque el texto solo enumera el primero, el segundo y el tercero.
  Caso: el cuarto requerimiento desatendido se sanciona con 600 €, igual que el tercero, y no con una
  cifra superior que el texto no fija.
  Fuente: art. 203.4 LGT: «a) 150 euros, si se ha incumplido por primera vez ... b) 300 euros, si se ha
  incumplido por segunda vez ... c) 600 euros, si se ha incumplido por tercera vez».
* El art. 206 bis.5 declara incompatibles las sanciones de ese artículo con las de los arts. 191, 193,
  194 y 195, y no menciona el art. 192: la incompatibilidad no alcanza a la infracción del art. 192.
  Caso: una regularización por conflicto en la aplicación de la norma en un tributo que no se
  autoliquida puede sancionarse a la vez por el art. 206 bis y por el art. 192, pero no por el 191.
  Fuente: art. 206 bis.5 LGT: «Las infracciones y sanciones reguladas en este artículo serán
  incompatibles con las que corresponderían por las reguladas en los artículos 191, 193, 194 y 195 de
  esta Ley».
* El art. 198.2 reduce a la mitad todo lo cuantificado en el apartado 1: el importe fijo, la cifra por
  dato y los límites mínimo y máximo.
  Caso: una declaración de suministro de información presentada fuera de plazo sin requerimiento previo
  con 100 datos se sanciona con 10 € por dato (1.000 €), con mínimo de 150 y máximo de 10.000 €, y no con
  20 € por dato, mínimo de 300 y máximo de 20.000 €.
  Fuente: art. 198.2 LGT: «la sanción y los límites mínimo y máximo serán la mitad de los previstos en
  el apartado anterior».

Criterios:
* Dos bifurcaciones del art. 199.5 quedan parametrizadas en `Criterios` (el 10 % exacto y el mínimo de
  500 euros en los tramos), cada una con su caso y su fuente.

No formalizado:
* [LGT 191.1] no formalizado en parte: el párrafo 2.º declara infracción la falta de ingreso total o
  parcial de la deuda tributaria de los socios, herederos, comuneros o partícipes derivada de las
  cantidades no atribuidas o atribuidas incorrectamente por las entidades en atribución de rentas; la
  base del módulo es la cuantía no ingresada en la autoliquidación de un obligado, y esta cláusula exige
  reconstruir la atribución de rentas de la entidad y la deuda que de ella resulta para cada partícipe,
  régimen que el módulo formaliza como infracción de la propia entidad (arts. 196 y 197), no como deuda
  de aquellos.
* [LGT 198.2] no formalizado en parte: el párrafo 2.º exime de la infracción del art. 194 o del art. 199
  por lo declarado en plazo y sanciona con la mitad solo lo declarado fuera de plazo cuando, presentada
  en plazo una autoliquidación o declaración incompleta, inexacta o con datos falsos, se presenta
  después sin requerimiento previo una complementaria o sustitutiva de aquella; exige comparar las dos
  declaraciones y separar lo ya declarado en plazo de lo declarado después, y el módulo, que recibe cada
  declaración como un hecho aislado, solo formaliza la reducción a la mitad del apartado.
* [LGT 199.7] no formalizado en parte: el párrafo 3.º impone 250 euros fijos cuando las declaraciones y
  documentos relacionados con las formalidades aduaneras se presentan por medios distintos a los
  electrónicos, informáticos y telemáticos existiendo obligación de usarlos; el módulo formaliza el 1
  por 1.000 del valor de las mercancías del párrafo 1.º con los mínimos de 100 y 600 euros del párrafo
  2.º, y esta multa fija prescinde del valor de las mercancías.
* [LGT 203.6.a).3.º] [LGT 203.6.b).2.º.c)] no formalizado en parte: el segundo guion de cada uno de
  ellos sanciona con el 0,5 o el 1 por ciento de otra magnitud (la base imponible del impuesto personal
  que grava la renta del sujeto infractor, en el primero, y la cifra de negocios del último ejercicio,
  en el segundo) el incumplimiento que no se refiere a magnitudes monetarias o cuyo importe de
  operaciones se desconoce; el módulo formaliza solo el primer guion, la mitad del importe de las
  operaciones requeridas y no contestadas, porque recibe ese importe ya determinado.
* [LGT 210.1] no formalizado en parte: remite a las normas especiales sobre el desarrollo de las
  actuaciones y procedimientos tributarios del art. 99, que este módulo no contiene; se formaliza solo
  el deber de incorporación formal de los datos (210.2), las medidas cautelares (210.3) y la propuesta
  de resolución con su plazo de alegaciones (210.4 y 210.5).
* [LGT 211.1] no formalizado en parte: la resolución por el transcurso de un mes desde la conformidad
  se formaliza como plazo y como efecto, pero el contenido del acuerdo del art. 156.3 al que remite el
  precepto no se reproduce.
* [LGT 212.1] no formalizado en parte: la acumulación de ambos recursos se formaliza como regla de
  competencia, pero el procedimiento económico-administrativo al que remite no se desarrolla.
* [LGT 212.2] no formalizado en parte: el último inciso exige el importe de la reducción practicada
  cuando la sanción que deriva de un acta con acuerdo se impugna en vía contencioso-administrativa; el
  módulo formaliza la prohibición de impugnarla en vía administrativa, y no el recurso
  contencioso-administrativo ni la reducción del art. 188.1.b) cuyo importe habría que exigir.

Lagunas:
* El art. 199.5 no dice qué sanción corresponde cuando el porcentaje de operaciones no declaradas es
  exactamente el 10 %: el tramo exige «superior al 10» y la multa fija se reserva para el «inferior al
  10». La bifurcación queda en `Criterios.diezPorCientoDel1995EsDiscrecional`.

Fricciones:
* Los arts. 191, 192 y 193 usan la misma escala (3.000 euros y 50, 50 a 100 y 100 a 150 por ciento),
  pero el art. 191 tiene el supuesto de las cantidades retenidas en sus apartados 2.c) y 3.c) y los
  arts. 192 y 193 no lo tienen: el mismo hecho de dejar de ingresar retenciones agrava la infracción
  solo por la vía del art. 191.
-/

namespace LeyEspanola.LGT.SancionesTipificacionYProcedimiento

open LeyEspanola.LGT

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 199.5: los tramos del 0,5, 1, 1,5 y 2 % exigen un porcentaje «superior al 10, 25, 50 o 75
  por ciento» y la multa fija de 500 euros se reserva para el «inferior al 10 por ciento», de modo que
  el 10 % exacto no cae en ninguno de los dos supuestos. `true` = se aplica la regla general del
  primer párrafo, «hasta el 2 por ciento ... con un mínimo de 500 euros» (lectura adoptada); `false` =
  se aplica la multa fija de 500 euros.
  Caso: se declaran 90.000 € de operaciones cuando debieron declararse 100.000 €, es decir
  exactamente el 10 %. Con `true` la sanción queda en el margen de hasta el 2 % con un mínimo de
  500 €; con `false` son 500 € fijos.
  Fuente: art. 199.5 LGT (BOE-A-2003-23186, texto consolidado de 25/11/2026): «superior al 10, 25, 50
  o 75 por ciento del importe de las operaciones que debieron declararse ... En caso de que el
  porcentaje sea inferior al 10 por ciento, se impondrá multa pecuniaria fija de 500 euros». -/
  diezPorCientoDel1995EsDiscrecional : Bool := true
  /-- Art. 199.5: el mínimo de 500 euros figura en el primer párrafo («multa pecuniaria proporcional
  de hasta el 2 por ciento ..., con un mínimo de 500 euros») y los tramos del párrafo segundo solo
  enuncian el porcentaje. `true` = el mínimo se mantiene también en los tramos (lectura adoptada);
  `false` = los tramos se aplican sin mínimo.
  Caso: operaciones no declaradas por 20.000 € sobre 100.000 € (el 20 %, tramo del 0,5 %). Con `true` la
  sanción es el mínimo de 500 € porque el 0,5 % de 20.000 € son 100 €; con `false`, 100 €.
  Fuente: art. 199.5 LGT: «con un mínimo de 500 euros» y «multa pecuniaria proporcional del 0,5, 1,
  1,5 o 2 por ciento del importe de las operaciones no declaradas o declaradas incorrectamente,
  respectivamente». -/
  minimoQuinientosEnLosTramosDel1995 : Bool := true

/-! ## Utilidades de importes y porcentajes -/

/-- Importe en euros y céntimos: `eurosC 3000 0 = 300000` céntimos. -/
def eurosC (e c : Nat) : Centimos := e * 100 + c

/-- Mitad truncada de un importe: el art. 198.2, el art. 203.6 y el art. 199.4 reducen «a la mitad». -/
def mitad (c : Centimos) : Centimos := c / 2

/-- El «uno por 1.000» de los arts. 198.4 y 199.7, en puntos básicos (`1/1000 = 10`). -/
def porMilPB : PuntosBasicos := 10

/-- ¿La `parte` supera el `pb` por diez mil de la `total`? Se decide por productos cruzados exactos,
sin dividir: `parte / total > pb / 10000` si y solo si `parte * 10000 > total * pb`. -/
def superaPorcentaje (parte total : Centimos) (pb : PuntosBasicos) : Bool :=
  parte * 10000 > total * pb

/-- ¿La `parte` alcanza el `pb` por diez mil de la `total`? -/
def alcanzaPorcentaje (parte total : Centimos) (pb : PuntosBasicos) : Bool :=
  parte * 10000 ≥ total * pb

/-- La mitad truncada nunca supera el importe original. -/
theorem mitad_le (c : Centimos) : mitad c ≤ c := Nat.div_le_self c 2

/-- Superar un porcentaje implica alcanzarlo: la comparación estricta contiene la no estricta. -/
theorem superaPorcentaje_implica_alcanza {parte total : Centimos} {pb : PuntosBasicos}
    (h : superaPorcentaje parte total pb = true) : alcanzaPorcentaje parte total pb = true := by
  unfold superaPorcentaje at h
  unfold alcanzaPorcentaje
  simp only [decide_eq_true_eq] at h ⊢
  exact Nat.le_of_lt h

/-- Un importe nulo no supera ningún porcentaje positivo de una base positiva. -/
@[simp] theorem superaPorcentaje_cero (total : Centimos) (pb : PuntosBasicos) :
    superaPorcentaje 0 total pb = false := by
  unfold superaPorcentaje
  simp

/-- No superar un porcentaje equivale a quedar dentro del tramo no estricto: es la frontera entre la
infracción grave del art. 191.3.b) y la muy grave del art. 184.3.a).3.º. -/
theorem noSuperaPorcentaje_le {parte total : Centimos} {pb : PuntosBasicos}
    (h : superaPorcentaje parte total pb = false) : parte * 10000 ≤ total * pb := by
  unfold superaPorcentaje at h
  simp only [decide_eq_false_iff_not, Nat.not_lt] at h
  exact h

/-! ## La multa pecuniaria como dato del texto

El texto describe cada multa con cuatro magnitudes: un importe fijo, un intervalo porcentual sobre la
base, ese intervalo con un mínimo y un máximo en euros, o un importe por cada dato. `Multa` conserva
esas magnitudes tal cual, de modo que las comprobaciones son igualdades entre lo que dice el precepto y
lo que devuelve la definición. -/

/-- Multa pecuniaria tal como la describe el precepto: importe fijo, intervalo porcentual, intervalo
porcentual con suelo y techo en euros, o importe por cada dato con sus límites. -/
inductive Multa where
  /-- Multa fija en céntimos (arts. 194.2, 198.1, 201 bis.4, 202.3, 206). -/
  | fija (importe : Centimos)
  /-- Multa proporcional con su porcentaje mínimo y máximo (arts. 191.2 a 191.4, 195.2). -/
  | porcentual (minimo maximo : PuntosBasicos)
  /-- Multa proporcional con suelo y techo en céntimos (arts. 200.3, 202.2, 203.5, 203.8). -/
  | porcentualConLimites (minimo maximo : PuntosBasicos) (suelo techo : Option Centimos)
  /-- Multa por cada dato o conjunto de datos, con su suelo y techo (arts. 198.1, 199.4). -/
  | porDato (importe : Centimos) (suelo techo : Option Centimos)
  deriving Repr, DecidableEq

/-- Porcentaje mínimo de una multa; cero si la multa no es proporcional. -/
def Multa.porcentajeMinimo : Multa → PuntosBasicos
  | .fija _ => 0
  | .porcentual minimo _ => minimo
  | .porcentualConLimites minimo _ _ _ => minimo
  | .porDato _ _ _ => 0

/-- Porcentaje máximo de una multa; cero si la multa no es proporcional. -/
def Multa.porcentajeMaximo : Multa → PuntosBasicos
  | .fija _ => 0
  | .porcentual _ maximo => maximo
  | .porcentualConLimites _ maximo _ _ => maximo
  | .porDato _ _ _ => 0

/-- La reducción «a la mitad» del art. 198.2 y del art. 203.6: mitad de los porcentajes (el importe
resultante es la mitad), mitad del importe fijo y mitad de los límites en euros. -/
def Multa.aLaMitad : Multa → Multa
  | .fija importe => .fija (mitad importe)
  | .porcentual minimo maximo => .porcentual (mitad minimo) (mitad maximo)
  | .porcentualConLimites minimo maximo suelo techo =>
      .porcentualConLimites (mitad minimo) (mitad maximo) (suelo.map mitad) (techo.map mitad)
  | .porDato importe suelo techo => .porDato (mitad importe) (suelo.map mitad) (techo.map mitad)

/-- La multa reducida a la mitad no puede tener un techo porcentual mayor que la original. -/
theorem aLaMitad_no_aumenta_el_techo (m : Multa) :
    m.aLaMitad.porcentajeMaximo ≤ m.porcentajeMaximo := by
  cases m with
  | fija importe => exact Nat.le_refl 0
  | porcentual minimo maximo => exact Nat.div_le_self maximo 2
  | porcentualConLimites minimo maximo suelo techo => exact Nat.div_le_self maximo 2
  | porDato importe suelo techo => exact Nat.le_refl 0

/-- La multa reducida a la mitad no puede tener un suelo porcentual mayor que la original. -/
theorem aLaMitad_no_aumenta_el_suelo (m : Multa) :
    m.aLaMitad.porcentajeMinimo ≤ m.porcentajeMinimo := by
  cases m with
  | fija importe => exact Nat.le_refl 0
  | porcentual minimo maximo => exact Nat.div_le_self minimo 2
  | porcentualConLimites minimo maximo suelo techo => exact Nat.div_le_self minimo 2
  | porDato importe suelo techo => exact Nat.le_refl 0

example : (Multa.fija (euros 200)).aLaMitad = .fija (euros 100) := by decide
example : (Multa.porDato (euros 20) (some (euros 300)) (some (euros 20000))).aLaMitad =
    .porDato (euros 10) (some (euros 150)) (some (euros 10000)) := by decide
example : (Multa.porcentual 5000 10000).aLaMitad = .porcentual 2500 5000 := by decide

/-! ## Los hechos de los arts. 191, 192 y 193

Los tres preceptos comparten la base de la sanción como importe y las circunstancias agravantes, pero
el art. 191 añade el supuesto de las cantidades retenidas (apartados 2.c y 3.c). `Hechos` reúne lo que
el art. 184 considera ocultación y medios fraudulentos. -/

/-- [LGT 184.2] [LGT 184.3] Hechos de una infracción de los arts. 191, 192 y 193: la base de la
sanción, la ocultación, los documentos falsos, la incidencia de la llevanza incorrecta, las cantidades
retenidas dejadas de ingresar y las circunstancias del art. 184.3, más las dos del art. 191.6. -/
structure Hechos where
  /-- Base de la sanción en céntimos ([LGT 191.1], [LGT 192.1], [LGT 193.1]). -/
  base : Centimos
  /-- [LGT 184.2] Hay ocultación de datos a la Administración tributaria. -/
  ocultacion : Bool := false
  /-- [LGT 191.2.a)] Se han utilizado facturas, justificantes o documentos falsos o falseados. -/
  documentosFalsos : Bool := false
  /-- [LGT 184.3.b)] Importe de los documentos falsos o falseados, para decidir si son medio
  fraudulento (más del 10 % de la base). -/
  importeDocumentosFalsos : Centimos := 0
  /-- [LGT 191.2.b)] Importe de la incidencia de la llevanza incorrecta de los libros o registros. -/
  importeLlevanzaIncorrecta : Centimos := 0
  /-- [LGT 184.3.a).1.º] Incumplimiento absoluto de la obligación de llevanza de la contabilidad. -/
  incumplimientoAbsolutoDeLlevanza : Bool := false
  /-- [LGT 184.3.a).2.º] Llevanza de contabilidades distintas que no permiten conocer la verdadera
  situación de la empresa. -/
  contabilidadesDistintas : Bool := false
  /-- [LGT 184.3.c)] Utilización de personas o entidades interpuestas. -/
  interposicionDePersonas : Bool := false
  /-- [LGT 191.2.c)] [LGT 191.3.c)] Cantidades retenidas o que se hubieran debido retener, e ingresos
  a cuenta repercutidos, dejados de ingresar. -/
  retencionesNoIngresadas : Centimos := 0
  /-- [LGT 191.6] La falta de ingreso se regularizó por el mismo obligado en una autoliquidación
  presentada con posterioridad sin cumplir los requisitos del art. 27.4. -/
  regularizadaSinRequerimiento : Bool := false
  /-- [LGT 191.6, párrafo 2.º] La autoliquidación posterior incluye conceptos y períodos impositivos
  respecto a los que se había notificado previamente un requerimiento. -/
  requerimientoPrevioNotificado : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 191.2] El umbral de 3.000 euros de la infracción leve. -/
def umbralLeve : Centimos := euros 3000

/-- [LGT 184.3.a).3.º] La llevanza incorrecta es anomalía sustancial cuando su incidencia supera el
50 por ciento de la base de la sanción. -/
def Hechos.llevanzaIncorrectaSustancial (h : Hechos) : Bool :=
  superaPorcentaje h.importeLlevanzaIncorrecta h.base 5000

/-- [LGT 184.3.a)] Anomalías sustanciales en la contabilidad y en los libros o registros. -/
def Hechos.anomaliaSustancial (h : Hechos) : Bool :=
  h.incumplimientoAbsolutoDeLlevanza || h.contabilidadesDistintas || h.llevanzaIncorrectaSustancial

/-- [LGT 184.3] Medios fraudulentos: anomalías sustanciales, documentos falsos cuya incidencia supere
el 10 por ciento de la base y utilización de personas o entidades interpuestas. -/
def Hechos.mediosFraudulentos (h : Hechos) : Bool :=
  h.anomaliaSustancial || superaPorcentaje h.importeDocumentosFalsos h.base 1000 ||
    h.interposicionDePersonas

/-- [LGT 191.2] La infracción no es leve, cualquiera que sea la base, con documentos falsos, con una
incidencia de la llevanza incorrecta superior al 10 por ciento o, en el art. 191, con cantidades
retenidas dejadas de ingresar. `cuentaRetenciones` distingue el art. 191 (que tiene la letra c) de los
arts. 192 y 193 (que no la tienen). -/
def Hechos.noEsLeve (h : Hechos) (cuentaRetenciones : Bool) : Bool :=
  h.documentosFalsos || superaPorcentaje h.importeLlevanzaIncorrecta h.base 1000 ||
    (cuentaRetenciones && h.retencionesNoIngresadas > 0)

/-- [LGT 191.4] Las cantidades retenidas dejadas de ingresar superan el 50 por ciento de la base. -/
def Hechos.retencionesSuperanLaMitad (h : Hechos) : Bool :=
  superaPorcentaje h.retencionesNoIngresadas h.base 5000

/-- [LGT 191.2] [LGT 191.3] [LGT 191.4] Calificación de la infracción con los umbrales de los arts.
191, 192 y 193: muy grave por medios fraudulentos ([LGT 184.3], [LGT 191.4]) o por retenciones
superiores al 50 por ciento; grave por base superior a 3.000 euros con ocultación o por los supuestos
del apartado 3; leve en los demás casos. La regularización del art. 191.6 se aplica antes que todo lo
demás. -/
def calificar (h : Hechos) (cuentaRetenciones : Bool) : CalificacionInfraccion :=
  if h.regularizadaSinRequerimiento && !h.requerimientoPrevioNotificado then .leve
  else if h.mediosFraudulentos then .muyGrave
  else if cuentaRetenciones && h.retencionesSuperanLaMitad then .muyGrave
  else if (h.base > umbralLeve && h.ocultacion) || h.noEsLeve cuentaRetenciones then .grave
  else .leve

/-- [LGT 191.2] [LGT 191.3] [LGT 191.4] Multa proporcional de los arts. 191, 192 y 193: 50 por ciento
si leve, 50 a 100 por ciento si grave y 100 a 150 por ciento si muy grave. -/
def multaProporcional : CalificacionInfraccion → Multa
  | .leve => .porcentual 5000 5000
  | .grave => .porcentual 5000 10000
  | .muyGrave => .porcentual 10000 15000

/-- [LGT 191.2] Importe de la multa por infracción leve: el 50 por ciento de la base. -/
def importeLeve (base : Centimos) : Centimos := aplicarPB base 5000

/-- El mínimo de la multa grave es el porcentaje de la multa leve: el 50 por ciento. -/
theorem la_grave_empieza_donde_acaba_la_leve :
    (multaProporcional .grave).porcentajeMinimo = (multaProporcional .leve).porcentajeMaximo := by
  decide

/-- El mínimo de la multa muy grave es el máximo de la grave: el 100 por ciento. -/
theorem la_muy_grave_empieza_donde_acaba_la_grave :
    (multaProporcional .muyGrave).porcentajeMinimo =
      (multaProporcional .grave).porcentajeMaximo := by
  decide

/-- La escala del art. 191 es creciente: el techo de la leve no supera el de la grave y el de esta no
supera el de la muy grave. -/
theorem la_escala_es_creciente :
    (multaProporcional .leve).porcentajeMaximo ≤ (multaProporcional .grave).porcentajeMaximo ∧
      (multaProporcional .grave).porcentajeMaximo ≤
        (multaProporcional .muyGrave).porcentajeMaximo := by
  decide

/-! ## Art. 191. Dejar de ingresar la deuda tributaria que debiera resultar de una autoliquidación -/

/-- [LGT 191.1] Base de la sanción: la cuantía no ingresada en la autoliquidación como consecuencia de
la comisión de la infracción. -/
def base191 (cuantiaNoIngresada : Centimos) : Centimos := cuantiaNoIngresada

/-- [LGT 191.1] No hay infracción si se regulariza con arreglo al art. 27 ni si procede la aplicación
del art. 161.1.b). -/
def esInfraccion191 (regularizadaArt27 procedeArt1611b : Bool) : Bool :=
  !(regularizadaArt27 || procedeArt1611b)

/-- [LGT 191.5] Base de la sanción cuando se obtuvo indebidamente una devolución: el importe de la
devolución obtenida más la cuantía total que hubiera debido ingresarse en la autoliquidación. -/
def base1915 (devolucionObtenida cuantiaTotalQueDeberiaIngresarse : Centimos) : Centimos :=
  devolucionObtenida + cuantiaTotalQueDeberiaIngresarse

/-- [LGT 191.5] En el supuesto de la devolución obtenida indebidamente el perjuicio económico para la
Hacienda Pública es del 100 por ciento. -/
def perjuicioEconomico1915 : PuntosBasicos := 10000

/-- [LGT 191.5] La infracción del art. 193 (obtener indebidamente una devolución) no es sancionable
cuando se sanciona la del art. 191 por el mismo hecho. -/
def sancionable193ConDevolucionIndebida (sancionPor191 : Bool) : Bool := !sancionPor191

/-- [LGT 191.2] [LGT 191.3] [LGT 191.4] Calificación de la infracción del art. 191, que cuenta con el
supuesto de las cantidades retenidas de las letras c) de los apartados 2 y 3. -/
def calificar191 (h : Hechos) : CalificacionInfraccion := calificar h true

/-- [LGT 191.2] [LGT 191.3] [LGT 191.4] Multa del art. 191: 50 por ciento si leve, 50 a 100 si grave y
100 a 150 si muy grave. -/
def sancion191 (h : Hechos) : Multa := multaProporcional (calificar191 h)

/-- [LGT 191.5] La base del art. 191.5 contiene la devolución obtenida: nunca es menor. -/
theorem devolucion_no_supera_la_base1915 (devolucion cuantia : Centimos) :
    devolucion ≤ base1915 devolucion cuantia := Nat.le_add_right devolucion cuantia

/-- [LGT 191.5] La base del art. 191.5 contiene la cuantía total que hubiera debido ingresarse. -/
theorem cuantia_no_supera_la_base1915 (devolucion cuantia : Centimos) :
    cuantia ≤ base1915 devolucion cuantia := Nat.le_add_left cuantia devolucion

/-- [LGT 191.6] La regularización posterior sin requerimiento previo hace la infracción leve aunque
concurran medios fraudulentos o retenciones superiores al 50 por ciento. -/
theorem art191_6_siempre_leve (h : Hechos) (hreg : h.regularizadaSinRequerimiento = true)
    (hreq : h.requerimientoPrevioNotificado = false) (b : Bool) : calificar h b = .leve := by
  simp [calificar, hreg, hreq]

/-- [LGT 191.6] Si la autoliquidación posterior incluye conceptos o períodos respecto de los que ya se
notificó un requerimiento, el apartado 6 no se aplica y la calificación vuelve a la general. -/
theorem art191_6_no_se_aplica_con_requerimiento (h : Hechos) (hreg : h.regularizadaSinRequerimiento = true)
    (hreq : h.requerimientoPrevioNotificado = true) (hmf : h.mediosFraudulentos = true) :
    calificar h true = .muyGrave := by
  simp [calificar, hreg, hreq, hmf]

/-- [LGT 191.4] La utilización de medios fraudulentos determina en todo caso la calificación de muy
grave, cualquiera que sea la cuantía de la base. -/
theorem medios_fraudulentos_es_muy_grave (h : Hechos) (h6 : h.regularizadaSinRequerimiento = false)
    (hmf : h.mediosFraudulentos = true) : calificar191 h = .muyGrave := by
  simp [calificar191, calificar, h6, hmf]

/-- [LGT 191.2.a)] El umbral de 3.000 euros no protege cuando se han utilizado documentos falsos: con
base pequeña, sin ocultación y sin incidencia de los documentos, la infracción es grave. -/
theorem documentos_falsos_no_los_protege_el_umbral (base : Centimos) :
    calificar191 { base := base, documentosFalsos := true } = .grave := by
  simp [calificar191, calificar, Hechos.mediosFraudulentos, Hechos.anomaliaSustancial,
    Hechos.llevanzaIncorrectaSustancial, Hechos.noEsLeve, Hechos.retencionesSuperanLaMitad]

/-- [LGT 191.4] Dejar de ingresar retenciones que superan el 50 por ciento de la base es muy grave
aunque no concurra ningún medio fraudulento. -/
theorem retenciones_superiores_a_la_mitad_es_muy_grave (base retenciones : Centimos)
    (hmitad : base * 5000 < retenciones * 10000) :
    calificar191 { base := base, retencionesNoIngresadas := retenciones } = .muyGrave := by
  simp [calificar191, calificar, Hechos.retencionesSuperanLaMitad, superaPorcentaje, hmitad]

example : esInfraccion191 false false = true := by decide
example : esInfraccion191 true false = false := by decide
example : esInfraccion191 false true = false := by decide
example : base1915 (euros 10000) (euros 4000) = euros 14000 := by decide
example : sancionable193ConDevolucionIndebida true = false := by decide

/-- [LGT 191.2] Base de 3.000 euros con ocultación: sigue siendo leve, porque el umbral se alcanza. -/
example : calificar191 { base := euros 3000, ocultacion := true } = .leve := by decide
/-- [LGT 191.3] Base de 3.001 euros con ocultación: es grave. -/
example : calificar191 { base := eurosC 3000 1, ocultacion := true } = .grave := by decide
/-- [LGT 191.2] Base de 50.000 euros sin ocultación ni otras circunstancias: es leve. -/
example : calificar191 { base := euros 50000 } = .leve := by decide
/-- [LGT 191.3] Base de 50.000 euros con ocultación: es grave. -/
example : calificar191 { base := euros 50000, ocultacion := true } = .grave := by decide
/-- [LGT 191.3.b)] Llevanza incorrecta del 40 por ciento de la base: grave, cualquiera que sea la
cuantía. -/
example : calificar191 { base := euros 1000, importeLlevanzaIncorrecta := euros 400 } = .grave := by
  decide
/-- [LGT 184.3.a).3.º] Llevanza incorrecta del 60 por ciento de la base: anomalía sustancial, medio
fraudulento y muy grave. -/
example : calificar191 { base := euros 1000, importeLlevanzaIncorrecta := euros 600 } = .muyGrave := by
  decide
/-- [LGT 191.2.b)] Llevanza incorrecta del 10 por ciento exacto de la base: no llega al umbral y la
infracción es leve. -/
example : calificar191 { base := euros 1000, importeLlevanzaIncorrecta := euros 100 } = .leve := by
  decide
/-- [LGT 191.3.c)] Retenciones del 30 por ciento de la base: grave. -/
example : calificar191 { base := euros 2000, retencionesNoIngresadas := euros 600 } = .grave := by
  decide
/-- [LGT 191.4] Retenciones del 100 por ciento de la base: muy grave sin medios fraudulentos. -/
example : calificar191 { base := euros 1000, retencionesNoIngresadas := euros 1000 } = .muyGrave := by
  decide
/-- [LGT 191.4] Retenciones del 50 por ciento exacto de la base: grave y no muy grave. -/
example : calificar191 { base := euros 1000, retencionesNoIngresadas := euros 500 } = .grave := by
  decide
/-- [LGT 191.3.a)] Documentos falsos por debajo del 10 por ciento de la base: grave, porque no son
medio fraudulento, pero tampoco permiten la calificación leve. -/
example : calificar191 { base := euros 10000, documentosFalsos := true, importeDocumentosFalsos := euros 500 } =
    .grave := by decide
/-- [LGT 184.3.b)] Documentos falsos por encima del 10 por ciento de la base: medio fraudulento y muy
grave. -/
example : calificar191 { base := euros 10000, documentosFalsos := true, importeDocumentosFalsos := euros 2000 } =
    .muyGrave := by decide
/-- [LGT 191.4] Contabilidades distintas con base de 100 euros: muy grave. -/
example : calificar191 { base := euros 100, contabilidadesDistintas := true } = .muyGrave := by decide
/-- [LGT 191.6] La regularización posterior sin requerimiento convierte en leve la falta de ingreso de
una base de 80.000 euros con documentos falsos. -/
example : calificar191
    { base := euros 80000, documentosFalsos := true, importeDocumentosFalsos := euros 80000,
      regularizadaSinRequerimiento := true } = .leve := by
  decide
/-- [LGT 191.4] La multa de la infracción muy grave del art. 191 es del 100 al 150 por ciento. -/
example : sancion191 { base := euros 1000, contabilidadesDistintas := true } = .porcentual 10000 15000 := by
  decide
/-- [LGT 191.3] La multa de la infracción grave del art. 191 es del 50 al 100 por ciento. -/
example : sancion191 { base := euros 50000, ocultacion := true } = .porcentual 5000 10000 := by decide
/-- [LGT 191.2] La multa de la infracción leve del art. 191 es del 50 por ciento: 1.500 euros sobre
3.000. -/
example : importeLeve (euros 3000) = euros 1500 := by decide

/-! ## Art. 192. Incumplir la obligación de presentar de forma completa y correcta declaraciones o
documentos necesarios para practicar liquidaciones -/

/-- [LGT 192.1] Base de la sanción: la cuantía de la liquidación cuando no se hubiera presentado
declaración, o la diferencia entre la cuantía que resulte de la adecuada liquidación del tributo y la
que hubiera procedido de acuerdo con los datos declarados. -/
def base192 (liquidacion : Centimos) (datosDeclarados : Option Centimos) : Centimos :=
  match datosDeclarados with
  | none => liquidacion
  | some declarado => liquidacion - declarado

/-- [LGT 192.2] [LGT 192.3] [LGT 192.4] Calificación de la infracción del art. 192: los mismos
umbrales y porcentajes que el art. 191, sin el supuesto de las cantidades retenidas, que este artículo
no recoge en las letras c) de sus apartados 2 y 3. -/
def calificar192 (h : Hechos) : CalificacionInfraccion := calificar h false

/-- [LGT 192.2] [LGT 192.3] [LGT 192.4] Multa del art. 192: 50 por ciento, del 50 al 100 y del 100 al
150. -/
def sancion192 (h : Hechos) : Multa := multaProporcional (calificar192 h)

/-- [LGT 192.1] Sin declaración, la base es la cuantía de la liquidación. -/
theorem base192_sin_declaracion (liquidacion : Centimos) : base192 liquidacion none = liquidacion := rfl

/-- [LGT 192.1] Con declaración, la base es la diferencia entre la liquidación y lo declarado. -/
theorem base192_con_declaracion (liquidacion declarado : Centimos) :
    base192 liquidacion (some declarado) = liquidacion - declarado := rfl

/-- [LGT 192.2] Las cantidades retenidas no agravan la infracción del art. 192: con base en el umbral o
por debajo y sin ocultación, dejar de ingresar retenciones no pasa de leve. -/
theorem art192_ignora_las_retenciones (base retenciones : Centimos) (hbase : base ≤ umbralLeve) :
    calificar192 { base := base, retencionesNoIngresadas := retenciones } = .leve := by
  have hle : ¬ (umbralLeve < base) := Nat.not_lt.mpr hbase
  simp [calificar192, calificar, Hechos.mediosFraudulentos, Hechos.anomaliaSustancial,
    Hechos.llevanzaIncorrectaSustancial, Hechos.retencionesSuperanLaMitad, Hechos.noEsLeve, hle]

/-- [LGT 192.3] Con base por encima de 3.000 euros y ocultación, la infracción del art. 192 es grave. -/
theorem art192_grave_por_ocultacion (base : Centimos) (hbase : umbralLeve < base) :
    calificar192 { base := base, ocultacion := true } = .grave := by
  simp [calificar192, calificar, Hechos.mediosFraudulentos, Hechos.anomaliaSustancial,
    Hechos.llevanzaIncorrectaSustancial, Hechos.retencionesSuperanLaMitad, Hechos.noEsLeve, hbase]

example : base192 (euros 10000) none = euros 10000 := by decide
example : base192 (euros 10000) (some (euros 7000)) = euros 3000 := by decide
/-- [LGT 192.2] Base de 2.500 euros sin ocultación: leve. -/
example : calificar192 { base := euros 2500 } = .leve := by decide
/-- [LGT 192.2] Retenciones de 3.000 euros con base de 1.000: el art. 192 no las tiene en cuenta y la
infracción sigue siendo leve, a diferencia del art. 191. -/
example : calificar192 { base := euros 1000, retencionesNoIngresadas := euros 3000 } = .leve := by
  decide
/-- [LGT 192.3] Base de 9.000 euros con ocultación: grave. -/
example : calificar192 { base := euros 9000, ocultacion := true } = .grave := by decide
/-- [LGT 192.4] Base de 9.000 euros con interposición de personas: muy grave. -/
example : calificar192 { base := euros 9000, interposicionDePersonas := true } = .muyGrave := by decide

/-- [LGT 191.4] Solo el art. 191 califica como muy grave la falta de ingreso de retenciones
superiores al 50 por ciento de la base: el art. 192, con los mismos hechos y la misma base, no pasa de
leve, porque su apartado 2 no tiene letra c). -/
theorem solo_el_191_agrava_por_retenciones (base retenciones : Centimos)
    (hbase : base ≤ umbralLeve) (hmitad : base * 5000 < retenciones * 10000) :
    calificar191 { base := base, retencionesNoIngresadas := retenciones } = .muyGrave ∧
      calificar192 { base := base, retencionesNoIngresadas := retenciones } = .leve := by
  have hle : ¬ (umbralLeve < base) := Nat.not_lt.mpr hbase
  refine ⟨?_, ?_⟩
  · simp [calificar191, calificar, Hechos.retencionesSuperanLaMitad, superaPorcentaje, hmitad]
  · simp [calificar192, calificar, Hechos.mediosFraudulentos, Hechos.anomaliaSustancial,
      Hechos.llevanzaIncorrectaSustancial, Hechos.retencionesSuperanLaMitad, Hechos.noEsLeve, hle]

/-! ## Art. 193. Obtener indebidamente devoluciones -/

/-- [LGT 193.1] Base de la sanción: la cantidad devuelta indebidamente como consecuencia de la comisión
de la infracción. -/
def base193 (cantidadDevueltaIndebidamente : Centimos) : Centimos := cantidadDevueltaIndebidamente

/-- [LGT 193.2] [LGT 193.3] [LGT 193.4] Calificación de la infracción del art. 193: los mismos
umbrales y porcentajes que el art. 191, sin el supuesto de las cantidades retenidas. -/
def calificar193 (h : Hechos) : CalificacionInfraccion := calificar h false

/-- [LGT 193.2] [LGT 193.3] [LGT 193.4] Multa del art. 193. -/
def sancion193 (h : Hechos) : Multa := multaProporcional (calificar193 h)

/-- [LGT 193.2] Las cantidades retenidas no agravan la infracción del art. 193. -/
theorem art193_ignora_las_retenciones (base retenciones : Centimos) (hbase : base ≤ umbralLeve) :
    calificar193 { base := base, retencionesNoIngresadas := retenciones } = .leve := by
  have hle : ¬ (umbralLeve < base) := Nat.not_lt.mpr hbase
  simp [calificar193, calificar, Hechos.mediosFraudulentos, Hechos.anomaliaSustancial,
    Hechos.llevanzaIncorrectaSustancial, Hechos.retencionesSuperanLaMitad, Hechos.noEsLeve, hle]

/-- [LGT 193.2] Una devolución indebida de 3.000 euros sin ocultación es leve y se sanciona con el 50
por ciento: 1.500 euros. -/
theorem devolucion_pequenia_leve (cantidad : Centimos) (hbase : cantidad ≤ umbralLeve) :
    calificar193 { base := cantidad } = .leve ∧
      importeLeve (base193 cantidad) = aplicarPB cantidad 5000 := by
  refine ⟨?_, rfl⟩
  have hle : ¬ (umbralLeve < cantidad) := Nat.not_lt.mpr hbase
  simp [calificar193, calificar, Hechos.mediosFraudulentos, Hechos.anomaliaSustancial,
    Hechos.llevanzaIncorrectaSustancial, Hechos.retencionesSuperanLaMitad, Hechos.noEsLeve, hle]

example : base193 (euros 6000) = euros 6000 := by decide
/-- [LGT 193.2] Devolución indebida de 2.000 euros sin ocultación: leve. -/
example : calificar193 { base := euros 2000 } = .leve := by decide
/-- [LGT 193.3] Devolución indebida de 2.000 euros con facturas falsas: grave, porque la letra a) del
apartado 2 impide la calificación leve cualquiera que sea la cuantía. -/
example : calificar193 { base := euros 2000, documentosFalsos := true } = .grave := by decide
/-- [LGT 193.4] Devolución indebida de 2.000 euros con incumplimiento absoluto de la llevanza: muy
grave. -/
example : calificar193 { base := euros 2000, incumplimientoAbsolutoDeLlevanza := true } = .muyGrave := by
  decide

/-! ## Art. 194. Solicitar indebidamente devoluciones, beneficios o incentivos fiscales -/

/-- [LGT 194.1] La solicitud indebida de una devolución solo es infracción de este artículo si la
devolución no se ha obtenido. -/
def solicitudNoObtenida (obtenida : Bool) : Bool := !obtenida

/-- [LGT 194.1] El medio comisivo: omisión de datos relevantes o inclusión de datos falsos en
autoliquidaciones, comunicaciones de datos o solicitudes. -/
def concurreElMedio194 (omisionDeDatosRelevantes inclusionDeDatosFalsos : Bool) : Bool :=
  omisionDeDatosRelevantes || inclusionDeDatosFalsos

/-- [LGT 194.1] Multa proporcional del 15 por ciento de la cantidad indebidamente solicitada; la
infracción es grave. -/
def multa194 : Multa := .porcentual 1500 1500

/-- [LGT 194.1] Importe de la multa: el 15 por ciento de la cantidad indebidamente solicitada. -/
def importe194 (cantidadIndebidamenteSolicitada : Centimos) : Centimos :=
  aplicarPB cantidadIndebidamenteSolicitada 1500

/-- [LGT 194.2] Solicitar indebidamente beneficios o incentivos fiscales se sanciona con multa fija de
300 euros; la infracción es grave. -/
def multa1942 : Multa := .fija (euros 300)

/-- [LGT 194.2] El apartado 2 solo se aplica si no procede sanción por los arts. 191, 192 o 195 ni por
el apartado 1 del propio art. 194. -/
def procedeArt1942 (sancionPor191o192o195o1941 : Bool) : Bool := !sancionPor191o192o195o1941

/-- [LGT 194.2] La multa del apartado 2 es fija: no tiene porcentaje sobre la base, a diferencia de la
del apartado 1. -/
theorem art1942_es_fija : (multa1942).porcentajeMaximo = 0 := by
  decide

/-- [LGT 194.1] La multa del apartado 1 sí es proporcional: el 15 por ciento de la cantidad solicitada. -/
theorem art1941_es_proporcional : (multa194).porcentajeMaximo = 1500 := by
  decide

example : solicitudNoObtenida false = true := by decide
example : solicitudNoObtenida true = false := by decide
example : concurreElMedio194 false true = true := by decide
example : concurreElMedio194 false false = false := by decide
example : importe194 (euros 6000) = euros 900 := by decide
example : procedeArt1942 false = true := by decide
example : procedeArt1942 true = false := by decide
/-- [LGT 194.1] 15 por ciento de 2.000 euros: 300 euros, la misma cifra de la multa fija del apartado
2. -/
example : importe194 (euros 2000) = euros 300 := by decide

/-! ## Art. 195. Determinar o acreditar improcedentemente partidas positivas o negativas o créditos
tributarios aparentes -/

/-- [LGT 195.2] Clase de partida o crédito determinado o acreditado improcedentemente. -/
inductive ClasePartida where
  /-- Partida a compensar o deducir en la base imponible. -/
  | enLaBase
  /-- Partida a deducir en la cuota. -/
  | enLaCuota
  /-- Crédito tributario aparente a compensar o deducir. -/
  | creditoTributarioAparente
  deriving Repr, DecidableEq

/-- [LGT 195.2] El 15 por ciento para las partidas a compensar o deducir en la base imponible y el 50
por ciento para las partidas a deducir en la cuota y para los créditos tributarios aparentes. -/
def porcentaje195 : ClasePartida → PuntosBasicos
  | .enLaBase => 1500
  | .enLaCuota => 5000
  | .creditoTributarioAparente => 5000

/-- [LGT 195.1] [LGT 195.2] Multa del art. 195: proporcional del 15 o del 50 por ciento según la clase
de partida; la infracción es grave. -/
def multa195 (clase : ClasePartida) : Multa :=
  .porcentual (porcentaje195 clase) (porcentaje195 clase)

/-- [LGT 195.2] Importe de la multa sobre el importe de las cantidades indebidamente determinadas o
acreditadas. -/
def importe195 (clase : ClasePartida) (cantidadesIndebidas : Centimos) : Centimos :=
  aplicarPB cantidadesIndebidas (porcentaje195 clase)

/-- [LGT 195.1, párrafo 2.º] Base del supuesto del segundo párrafo: el incremento de la renta neta o de
las cuotas repercutidas, o la minoración de las cantidades o cuotas a deducir o de los incentivos
fiscales del período impositivo. -/
def base195SegundoParrafo (importeCorrecto importeDeclarado : Centimos) : Centimos :=
  importeCorrecto - importeDeclarado

/-- [LGT 195.3] La sanción del art. 195 se deduce de la que proceda por las infracciones ulteriores por
compensar o deducir esas partidas, sin que el importe a deducir exceda de la sanción correspondiente a
dichas infracciones. -/
def deduccion195 (sancion195 sancionUlterior : Centimos) : Centimos :=
  minCentimos sancion195 sancionUlterior

/-- [LGT 195.3] La deducción nunca excede de la sanción de la infracción ulterior. -/
theorem deduccion195_no_excede_la_ulterior (a b : Centimos) : deduccion195 a b ≤ b :=
  minCentimos_le_derecha a b

/-- [LGT 195.3] La deducción nunca excede de la propia sanción del art. 195. -/
theorem deduccion195_no_excede_la_del195 (a b : Centimos) : deduccion195 a b ≤ a :=
  minCentimos_le_izquierda a b

/-- [LGT 195.2] Los créditos tributarios aparentes se sancionan con el mismo porcentaje que las partidas
de la cuota: el 50 por ciento. -/
theorem el_credito_aparente_se_sanciona_como_la_cuota :
    porcentaje195 .creditoTributarioAparente = porcentaje195 .enLaCuota := by
  decide

/-- [LGT 195.2] La partida de la cuota se sanciona con más del triple que la de la base (50 frente a
15 por ciento). -/
theorem la_cuota_se_sanciona_mas_que_la_base :
    3 * porcentaje195 .enLaBase < porcentaje195 .enLaCuota := by
  decide

example : importe195 .enLaBase (euros 10000) = euros 1500 := by decide
example : importe195 .enLaCuota (euros 10000) = euros 5000 := by decide
example : importe195 .creditoTributarioAparente (euros 2000) = euros 1000 := by decide
example : base195SegundoParrafo (euros 9000) (euros 7000) = euros 2000 := by decide
example : deduccion195 (euros 1500) (euros 3000) = euros 1500 := by decide
/-- [LGT 195.3] Con una sanción ulterior menor, la deducción se limita a esa sanción ulterior. -/
example : deduccion195 (euros 1500) (euros 800) = euros 800 := by decide
/-- [LGT 195.2] La multa del art. 195 no tiene intervalo: el porcentaje está fijado. -/
example : multa195 .enLaBase = .porcentual 1500 1500 := by decide

/-! ## Arts. 196 y 197. Imputación incorrecta por entidades sometidas a un régimen de imputación de
rentas -/

/-- [LGT 196.1] [LGT 197.1] Base de la sanción por imputación incorrecta: la suma de las diferencias con
signo positivo, sin compensación con las negativas, entre las cantidades que debieron imputarse a cada
socio o miembro y las que se imputaron a cada uno de ellos. -/
def baseImputacion (diferencias : List Saldo) : Centimos :=
  diferencias.foldl (fun acumulado diferencia => if 0 < diferencia then acumulado + diferencia.toNat
    else acumulado) 0

/-- [LGT 196.1] [LGT 197.1] La parte de la base que ya dio lugar a una sanción a la entidad no constituye
infracción. -/
def baseImputacionSancionable (base sancionadaALaEntidad : Centimos) : Centimos :=
  base - sancionadaALaEntidad

/-- [LGT 196.2] Multa proporcional del 40 por ciento por imputar incorrectamente o no imputar bases
imponibles o resultados; la infracción es grave. -/
def multa196 : Multa := .porcentual 4000 4000

/-- [LGT 196.2] Importe de la multa del art. 196. -/
def importe196 (cantidadesNoImputadas : Centimos) : Centimos :=
  aplicarPB cantidadesNoImputadas 4000

/-- [LGT 197.2] Multa proporcional del 75 por ciento por imputar incorrectamente deducciones,
bonificaciones y pagos a cuenta; la infracción es grave. -/
def multa197 : Multa := .porcentual 7500 7500

/-- [LGT 197.2] Importe de la multa del art. 197. -/
def importe197 (cantidadesIncorrectamenteImputadas : Centimos) : Centimos :=
  aplicarPB cantidadesIncorrectamenteImputadas 7500

/-- [LGT 196.1] Las diferencias negativas no compensan las positivas: la base es su suma, no su saldo. -/
theorem las_diferencias_negativas_no_compensan :
    baseImputacion [5, -3, 4] = baseImputacion [5, 4] := by
  decide

/-- [LGT 196.1] Una imputación de menos de cero no añade base: la lista vacía da base cero. -/
theorem baseImputacion_vacia : baseImputacion [] = 0 := rfl

/-- [LGT 197.2] La multa del art. 197 (75 por ciento) no llega al doble de la del art. 196 (40 por
ciento) ni baja de ella. -/
theorem la_197_supera_a_la_196 :
    (multa196).porcentajeMaximo < (multa197).porcentajeMaximo := by
  decide

example : baseImputacion [] = 0 := by decide
example : baseImputacion [100, 200] = 300 := by decide
example : baseImputacion [100, -50] = 100 := by decide
example : baseImputacion [-5, -7] = 0 := by decide
example : importe196 (euros 10000) = euros 4000 := by decide
example : importe197 (euros 10000) = euros 7500 := by decide
example : baseImputacionSancionable (euros 5000) (euros 2000) = euros 3000 := by decide

/-- El incremento del 100 por ciento del art. 199.6, del art. 201.5 y del art. 204.2: dobla el importe
fijo, el porcentaje y los límites en euros. -/
def Multa.aDuplicar : Multa → Multa
  | .fija importe => .fija (importe * 2)
  | .porcentual minimo maximo => .porcentual (minimo * 2) (maximo * 2)
  | .porcentualConLimites minimo maximo suelo techo =>
      .porcentualConLimites (minimo * 2) (maximo * 2) (suelo.map (· * 2)) (techo.map (· * 2))
  | .porDato importe suelo techo => .porDato (importe * 2) (suelo.map (· * 2)) (techo.map (· * 2))

/-- Duplicar y reducir a la mitad son operaciones inversas sobre el importe fijo. -/
theorem aDuplicar_fija (importe : Centimos) :
    (Multa.fija importe).aDuplicar = .fija (importe * 2) := rfl

/-- El incremento del 100 por ciento no rebaja nunca el techo porcentual de la multa. -/
theorem aDuplicar_no_rebaja_el_techo (m : Multa) :
    m.porcentajeMaximo ≤ m.aDuplicar.porcentajeMaximo := by
  cases m with
  | fija importe => exact Nat.le_refl 0
  | porcentual minimo maximo =>
      show maximo ≤ maximo * 2
      rw [Nat.mul_two]
      exact Nat.le_add_right maximo maximo
  | porcentualConLimites minimo maximo suelo techo =>
      show maximo ≤ maximo * 2
      rw [Nat.mul_two]
      exact Nat.le_add_right maximo maximo
  | porDato importe suelo techo => exact Nat.le_refl 0

example : (Multa.fija (euros 300)).aDuplicar = .fija (euros 600) := by decide
example : (Multa.porcentual 500 500).aDuplicar = .porcentual 1000 1000 := by decide

/-! ## Art. 198. No presentar en plazo autoliquidaciones o declaraciones sin perjuicio económico -/

/-- [LGT 198.1] Clases de declaración del apartado 1. -/
inductive ClaseDeclaracion198 where
  /-- Autoliquidación o declaración, incluidos los documentos de las obligaciones aduaneras. -/
  | autoliquidacionODeclaracion
  /-- Declaración censal. -/
  | censal
  /-- Comunicación de la designación del representante de personas o entidades. -/
  | designacionDeRepresentante
  /-- Declaración exigida con carácter general en cumplimiento del deber de suministro de información
  de los arts. 93 y 94. -/
  | suministroDeInformacion
  deriving Repr, DecidableEq

/-- [LGT 198.1] Multa del apartado 1: 200 euros, 400 si es censal o designación de representante y 20
euros por dato o conjunto de datos con un mínimo de 300 y un máximo de 20.000 si es suministro de
información; la infracción es leve. -/
def multa1981 : ClaseDeclaracion198 → Multa
  | .autoliquidacionODeclaracion => .fija (euros 200)
  | .censal => .fija (euros 400)
  | .designacionDeRepresentante => .fija (euros 400)
  | .suministroDeInformacion => .porDato (euros 20) (some (euros 300)) (some (euros 20000))

/-- [LGT 198.2] Si la autoliquidación o declaración se presenta fuera de plazo sin requerimiento previo
de la Administración tributaria, la sanción y los límites mínimo y máximo son la mitad. -/
def multa198 (clase : ClaseDeclaracion198) (sinRequerimientoPrevio : Bool) : Multa :=
  if sinRequerimientoPrevio then (multa1981 clase).aLaMitad else multa1981 clase

/-- Importe de una multa por dato: el producto del importe unitario por el número de datos, con un
mínimo y un máximo. -/
def importePorDato (datos : Nat) (porDato minimo maximo : Centimos) : Centimos :=
  minCentimos (maxCentimos (porDato * datos) minimo) maximo

/-- [LGT 198.1] [LGT 198.2] Importe de la multa por suministro de información con `datos` datos: 20 euros
por dato con un mínimo de 300 y un máximo de 20.000, y la mitad de las tres cifras si se presenta sin
requerimiento previo. -/
def importe198Suministro (datos : Nat) (sinRequerimientoPrevio : Bool) : Centimos :=
  if sinRequerimientoPrevio then importePorDato datos (euros 10) (euros 150) (euros 10000)
  else importePorDato datos (euros 20) (euros 300) (euros 20000)

/-- [LGT 198.3] Realizados requerimientos, la sanción del apartado 1 es compatible con la del art. 203 por
la desatención: se imponen las dos y sus importes se suman. -/
def sancionesAcumuladas198Y203 (multa198 multa203 : Centimos) : Centimos := multa198 + multa203

/-- [LGT 198.3] La acumulación nunca rebaja la sanción del art. 198 ni la del art. 203. -/
theorem la_compatibilidad_suma_las_dos_sanciones (a b : Centimos) :
    a ≤ sancionesAcumuladas198Y203 a b ∧ b ≤ sancionesAcumuladas198Y203 a b :=
  ⟨Nat.le_add_right a b, Nat.le_add_left b a⟩

/-- [LGT 198.4] Declaraciones y documentos aduaneros que no determinan el nacimiento de una deuda
aduanera: 1 por 1.000 del valor de las mercancías, con un mínimo de 100 euros (600 si es la declaración
sumaria de entrada del art. 127 del Reglamento (UE) n.º 952/2013) y un máximo de 6.000. -/
def multa1984 (esDeclaracionSumariaDeEntrada : Bool) : Multa :=
  .porcentualConLimites porMilPB porMilPB
    (some (if esDeclaracionSumariaDeEntrada then euros 600 else euros 100)) (some (euros 6000))

/-- [LGT 198.5] Incumplir la obligación de comunicar el domicilio fiscal o su cambio por personas físicas
que no realizan actividades económicas: 100 euros; la infracción es leve. -/
def multa1985 : Multa := .fija (euros 100)

/-- [LGT 198.6] Incumplir las condiciones de las autorizaciones de la autoridad aduanera o a las que
quedan sujetas las mercancías, cuando no constituya otra infracción: 200 euros; la infracción es leve. -/
def multa1986 : Multa := .fija (euros 200)

/-- [LGT 198.2] La reducción a la mitad no afecta al porcentaje de la multa, solo a su importe y a sus
límites: para las multas fijas del apartado 1 da exactamente la mitad. -/
theorem art198_2_reduce_las_multas_fijas :
    multa198 .autoliquidacionODeclaracion true = .fija (euros 100) ∧
      multa198 .censal true = .fija (euros 200) ∧
        multa198 .designacionDeRepresentante true = .fija (euros 200) := by
  decide

/-- [LGT 198.2] Sin la reducción, las multas fijas del apartado 1 son las del texto. -/
theorem art198_1_sin_reduccion :
    multa198 .autoliquidacionODeclaracion false = .fija (euros 200) ∧
      multa198 .censal false = .fija (euros 400) := by
  decide

/-- El importe de una multa por dato nunca supera su máximo. -/
theorem importePorDato_tope (datos : Nat) (porDato minimo maximo : Centimos) :
    importePorDato datos porDato minimo maximo ≤ maximo :=
  minCentimos_le_derecha _ _

/-- El importe de una multa por dato nunca baja de su mínimo, siempre que el mínimo no supere el
máximo. -/
theorem importePorDato_minimo (datos : Nat) (porDato minimo maximo : Centimos) (h : minimo ≤ maximo) :
    minimo ≤ importePorDato datos porDato minimo maximo := by
  unfold importePorDato
  by_cases hc : maxCentimos (porDato * datos) minimo ≤ maximo
  · rw [minCentimos, ite_eq_left hc]
    exact maxCentimos_ge_derecha (porDato * datos) minimo
  · rw [minCentimos, ite_eq_right hc]
    exact h

/-- [LGT 198.1] La multa por suministro de información nunca supera su máximo de 20.000 euros. -/
theorem importe198_tope (datos : Nat) (b : Bool) : importe198Suministro datos b ≤ euros 20000 := by
  unfold importe198Suministro
  split <;> exact Nat.le_trans (importePorDato_tope _ _ _ _) (by decide)

/-- [LGT 198.1] La multa por suministro de información nunca baja de su mínimo de 300 euros, ni de 150
con la reducción del apartado 2. -/
theorem importe198_minimo (datos : Nat) (b : Bool) :
    (if b then euros 150 else euros 300) ≤ importe198Suministro datos b := by
  unfold importe198Suministro
  split <;> exact importePorDato_minimo _ _ _ _ (by decide)

/-- [LGT 198.2] La reducción del apartado 2 no deja la multa por suministro por debajo del mínimo
reducido de 150 euros. -/
theorem importe198_reducido_minimo (datos : Nat) :
    euros 150 ≤ importe198Suministro datos true :=
  importe198_minimo datos true

example : multa198 .autoliquidacionODeclaracion false = .fija (euros 200) := by decide
example : multa198 .suministroDeInformacion true =
    .porDato (euros 10) (some (euros 150)) (some (euros 10000)) := by decide
example : importe198Suministro 5 false = euros 300 := by decide
example : importe198Suministro 100 false = euros 2000 := by decide
example : importe198Suministro 5000 false = euros 20000 := by decide
example : importe198Suministro 5 true = euros 150 := by decide
example : importe198Suministro 100 true = euros 1000 := by decide
example : importe198Suministro 5000 true = euros 10000 := by decide
example : multa1984 false = .porcentualConLimites 10 10 (some (euros 100)) (some (euros 6000)) := by
  decide
example : multa1984 true = .porcentualConLimites 10 10 (some (euros 600)) (some (euros 6000)) := by
  decide
example : multa1985 = .fija (euros 100) := by decide
example : multa1986 = .fija (euros 200) := by decide

/-! ## Art. 199. Presentar incorrectamente autoliquidaciones o declaraciones sin perjuicio económico -/

/-- [LGT 199.2] [LGT 199.3] [LGT 199.4] [LGT 199.5] [LGT 199.7] Clases del art. 199, que es grave en
todos los supuestos de sus apartados 2 a 5 y 7. -/
inductive ClaseDeclaracion199 where
  /-- Autoliquidación, declaración o documento aduanero incompleto, inexacto o con datos falsos. -/
  | incompletaInexactaOFalsa
  /-- Presentación por medios distintos a los electrónicos, informáticos y telemáticos existiendo
  obligación de usarlos. -/
  | porMediosNoElectronicos
  /-- Declaración censal incompleta, inexacta o con datos falsos. -/
  | censalIncompletaInexacta
  /-- Requerimiento individualizado o suministro de información sin magnitudes monetarias, contestado de
  forma incompleta, inexacta o falsa. -/
  | requerimientoSinMagnitudesMonetarias
  /-- Lo mismo, presentado por medios distintos a los electrónicos. -/
  | requerimientoSinMagnitudesNoElectronicos
  /-- Requerimiento o suministro de información con magnitudes monetarias. -/
  | requerimientoConMagnitudes
  /-- Operaciones declaradas por medios distintos a los electrónicos. -/
  | operacionesPorMediosNoElectronicos
  /-- Declaraciones y documentos aduaneros sin nacimiento de deuda. -/
  | documentosAduanerosSinDeuda
  deriving Repr, DecidableEq

/-- [LGT 199.2] Multa de 150 euros por autoliquidaciones o declaraciones incompletas, inexactas o con
datos falsos; 250 euros si se presentan por medios distintos a los electrónicos. -/
def multa1992 : Multa := .fija (euros 150)

/-- [LGT 199.2] Multa de 250 euros por presentar por medios distintos a los electrónicos existiendo
obligación. -/
def multa1992Medios : Multa := .fija (euros 250)

/-- [LGT 199.3] Multa de 250 euros por declaraciones censales incompletas, inexactas o con datos
falsos. -/
def multa1993 : Multa := .fija (euros 250)

/-- [LGT 199.4] Multa de 200 euros por cada dato o conjunto de datos omitido, inexacto o falso en
requerimientos o suministros sin magnitudes monetarias. -/
def multa1994 : Multa := .porDato (euros 200) none none

/-- [LGT 199.4, párrafo 2.º] Multa de 100 euros por cada dato con un mínimo de 250 si la declaración se
presentó por medios distintos a los electrónicos existiendo obligación. -/
def multa1994NoElectronicos : Multa := .porDato (euros 100) (some (euros 250)) none

/-- [LGT 199.5] Multa de hasta el 2 por ciento del importe de las operaciones no declaradas o declaradas
incorrectamente, con un mínimo de 500 euros. -/
def multa1995Hasta : Multa := .porcentualConLimites 0 200 (some (euros 500)) none

/-- [LGT 199.5, párrafo 3.º] Multa del 1 por ciento del importe de las operaciones declaradas por medios
distintos a los electrónicos, con un mínimo de 250 euros. -/
def multa1995NoElectronicos : Multa := .porcentualConLimites 100 100 (some (euros 250)) none

/-- [LGT 199.7] Multa del 1 por 1.000 del valor de las mercancías, con un mínimo de 100 euros (600 si es
la declaración sumaria de entrada del art. 127 del Reglamento (UE) n.º 952/2013) y un máximo de
6.000. -/
def multa1997 (esDeclaracionSumariaDeEntrada : Bool) : Multa :=
  .porcentualConLimites porMilPB porMilPB
    (some (if esDeclaracionSumariaDeEntrada then euros 600 else euros 100)) (some (euros 6000))

/-- [LGT 199.2] [LGT 199.3] [LGT 199.4] Multa de las clases del art. 199 con porcentaje fijo, que no
depende de la base. -/
def multa199 : ClaseDeclaracion199 → Multa
  | .incompletaInexactaOFalsa => multa1992
  | .porMediosNoElectronicos => multa1992Medios
  | .censalIncompletaInexacta => multa1993
  | .requerimientoSinMagnitudesMonetarias => multa1994
  | .requerimientoSinMagnitudesNoElectronicos => multa1994NoElectronicos
  | .requerimientoConMagnitudes => multa1995Hasta
  | .operacionesPorMediosNoElectronicos => multa1995NoElectronicos
  | .documentosAduanerosSinDeuda => multa1997 false

/-- [LGT 199.5] Régimen del apartado 5 según el porcentaje de operaciones no declaradas o declaradas
incorrectamente. -/
inductive Regimen1995 where
  /-- El texto fija 500 euros porque el porcentaje es inferior al 10 por ciento. -/
  | fijaQuinientos
  /-- Uno de los tramos del párrafo segundo: 0,5, 1, 1,5 o 2 por ciento. -/
  | tramo (pb : PuntosBasicos)
  /-- La regla general del primer párrafo: hasta el 2 por ciento con un mínimo de 500 euros. -/
  | hastaElDosPorCiento
  deriving Repr, DecidableEq

/-- [LGT 199.5] Tramos del apartado 5: si el importe no declarado supera el 10, 25, 50 o 75 por ciento
del importe de las operaciones que debieron declararse, la multa es del 0,5, 1, 1,5 o 2 por ciento. Por
debajo del 10 por ciento, 500 euros fijos; en el 10 por ciento exacto decide el criterio
`diezPorCientoDel1995EsDiscrecional`. -/
def regimen1995 (noDeclarado debieronDeclararse : Centimos) (c : Criterios := {}) : Regimen1995 :=
  if superaPorcentaje noDeclarado debieronDeclararse 7500 then .tramo 200
  else if superaPorcentaje noDeclarado debieronDeclararse 5000 then .tramo 150
  else if superaPorcentaje noDeclarado debieronDeclararse 2500 then .tramo 100
  else if superaPorcentaje noDeclarado debieronDeclararse 1000 then .tramo 50
  else if alcanzaPorcentaje noDeclarado debieronDeclararse 1000 then
    (if c.diezPorCientoDel1995EsDiscrecional then .hastaElDosPorCiento else .fijaQuinientos)
  else .fijaQuinientos

/-- [LGT 199.5] Multa que corresponde a cada régimen del apartado 5. El mínimo de 500 euros se mantiene
en los tramos si lo dice el criterio `minimoQuinientosEnLosTramosDel1995`. -/
def multa1995 (regimen : Regimen1995) (c : Criterios := {}) : Multa :=
  match regimen with
  | .fijaQuinientos => .fija (euros 500)
  | .hastaElDosPorCiento => multa1995Hasta
  | .tramo pb =>
      if c.minimoQuinientosEnLosTramosDel1995 then .porcentualConLimites pb pb (some (euros 500)) none
      else .porcentualConLimites pb pb none none

/-- [LGT 199.5] Multa del apartado 5 aplicada a un caso concreto. -/
def multa1995De (noDeclarado debieronDeclararse : Centimos) (c : Criterios := {}) : Multa :=
  multa1995 (regimen1995 noDeclarado debieronDeclararse c) c

/-- [LGT 199.6] La multa de los apartados 4 y 5 se incrementa en un 100 por ciento en caso de comisión
repetida de infracciones tributarias. -/
def multa199ConComisionRepetida (m : Multa) : Multa := m.aDuplicar

/-- [LGT 199.5] Superar el 75 por ciento lleva al tramo del 2 por ciento. -/
theorem tramo_del_dos_por_ciento (noDeclarado total : Centimos)
    (h : superaPorcentaje noDeclarado total 7500 = true) : regimen1995 noDeclarado total = .tramo 200 := by
  simp [regimen1995, h]

/-- [LGT 199.5] El 75 por ciento exacto no supera el tramo del 75 y cae en el del 1,5 por ciento. -/
theorem el_setenta_y_cinco_exacto_no_es_el_tramo_maximo :
    regimen1995 (euros 75000) (euros 100000) = .tramo 150 := by
  decide

/-- [LGT 199.5] Por debajo del 10 por ciento la multa es fija de 500 euros. -/
theorem por_debajo_del_diez_por_ciento_es_fija :
    regimen1995 (euros 5000) (euros 100000) = .fijaQuinientos := by
  decide

/-- [LGT 199.5] El mínimo de 500 euros no se rebaja en los tramos: con 20.000 euros no declarados sobre
100.000 (el 20 por ciento, tramo del 0,5 por ciento) la multa es de 500 euros y no de 100. -/
theorem el_minimo_del_1995_se_mantiene_en_los_tramos :
    multa1995De (euros 20000) (euros 100000) = .porcentualConLimites 50 50 (some (euros 500)) none := by
  decide

/-- [LGT 199.5] Sin el mínimo en los tramos, el 0,5 por ciento de 20.000 euros serían 100 euros. -/
theorem sin_el_minimo_del_1995_el_tramo_baja :
    multa1995De (euros 20000) (euros 100000) { minimoQuinientosEnLosTramosDel1995 := false } =
      .porcentualConLimites 50 50 none none := by
  decide

example : multa1995De (euros 80000) (euros 100000) =
    .porcentualConLimites 200 200 (some (euros 500)) none := by decide
example : multa1995De (euros 60000) (euros 100000) =
    .porcentualConLimites 150 150 (some (euros 500)) none := by decide
example : multa1995De (euros 30000) (euros 100000) =
    .porcentualConLimites 100 100 (some (euros 500)) none := by decide
example : multa1995De (euros 5000) (euros 100000) = .fija (euros 500) := by decide
/-- [LGT 199.5] El 10 por ciento exacto cae en la regla general de hasta el 2 por ciento, con el criterio
adoptado. -/
example : regimen1995 (euros 10000) (euros 100000) = .hastaElDosPorCiento := by decide
/-- [LGT 199.5] Con la otra lectura, el 10 por ciento exacto se sanciona con 500 euros fijos. -/
example : regimen1995 (euros 10000) (euros 100000) { diezPorCientoDel1995EsDiscrecional := false } =
    .fijaQuinientos := by decide
example : multa199 .incompletaInexactaOFalsa = .fija (euros 150) := by decide
example : multa199 .porMediosNoElectronicos = .fija (euros 250) := by decide
example : multa199 .censalIncompletaInexacta = .fija (euros 250) := by decide
example : multa199 .requerimientoSinMagnitudesMonetarias = .porDato (euros 200) none none := by decide
example : multa199 .requerimientoSinMagnitudesNoElectronicos =
    .porDato (euros 100) (some (euros 250)) none := by decide
example : multa199 .operacionesPorMediosNoElectronicos =
    .porcentualConLimites 100 100 (some (euros 250)) none := by decide
example : multa1997 true = .porcentualConLimites 10 10 (some (euros 600)) (some (euros 6000)) := by
  decide
/-- [LGT 199.6] Con comisión repetida, la multa de 200 euros por dato pasa a 400. -/
example : multa199ConComisionRepetida multa1994 = .porDato (euros 400) none none := by decide
/-- [LGT 199.2] El mismo hecho presentado por medios no electrónicos cuesta 100 euros más. -/
theorem los_medios_no_electronicos_encarecen_cien_euros :
    multa1992Medios = .fija (euros 150 + euros 100) := by decide

/-! ## Art. 200. Incumplir obligaciones contables y registrales -/

/-- [LGT 200.1] Clases de incumplimiento contable y registral. -/
inductive ClaseIncumplimiento200 where
  /-- Letra a): inexactitud u omisión de operaciones en la contabilidad o en los libros y registros. -/
  | inexactitudUOmision
  /-- Letra b): cuentas con significado distinto del que les corresponde. -/
  | cuentasConSignificadoDistinto
  /-- Letra c): no llevar o no conservar la contabilidad, los libros y registros. -/
  | noLlevanzaOConservacion
  /-- Letra d): llevar contabilidades distintas de una misma actividad y ejercicio. -/
  | contabilidadesDistintas
  /-- Letra e): retraso de más de cuatro meses en la llevanza. -/
  | retrasoDeMasDeCuatroMeses
  /-- Letra f): autorizar libros y registros sin diligenciar o habilitar. -/
  | librosSinDiligenciar
  /-- Letra g): retraso en la llevanza de los libros registro electrónicos. -/
  | retrasoEnLosLibrosRegistroElectronicos
  deriving Repr, DecidableEq

/-- [LGT 200.2] La infracción de este artículo es grave. -/
def calificacion200 : CalificacionInfraccion := .grave

/-- [LGT 200.3] Multa por defecto del apartado 3: 150 euros fijos, salvo que se aplique uno de los
párrafos siguientes. -/
def multa200PorDefecto : Multa := .fija (euros 150)

/-- [LGT 200.3] Multa de cada incumplimiento del art. 200: el 1 por ciento de los cargos, abonos o
anotaciones con un mínimo de 150 y un máximo de 6.000; el 1 por ciento de la cifra de negocios con un
mínimo de 600; 600 euros por cada ejercicio de contabilidades distintas; 300 euros por el retraso de más
de cuatro meses y por el uso de libros sin diligenciar; y el 0,5 por ciento del importe de la factura con
un mínimo trimestral de 300 y un máximo de 6.000. -/
def multa200 : ClaseIncumplimiento200 → Multa
  | .inexactitudUOmision => .porcentualConLimites 100 100 (some (euros 150)) (some (euros 6000))
  | .cuentasConSignificadoDistinto =>
      .porcentualConLimites 100 100 (some (euros 150)) (some (euros 6000))
  | .noLlevanzaOConservacion => .porcentualConLimites 100 100 (some (euros 600)) none
  | .contabilidadesDistintas => .fija (euros 600)
  | .retrasoDeMasDeCuatroMeses => .fija (euros 300)
  | .librosSinDiligenciar => .fija (euros 300)
  | .retrasoEnLosLibrosRegistroElectronicos =>
      .porcentualConLimites 50 50 (some (euros 300)) (some (euros 6000))

/-- [LGT 200.3] Multa por contabilidades distintas: 600 euros por cada ejercicio económico al que alcance
la llevanza. -/
def multa200ContabilidadesDistintas (ejercicios : Nat) : Centimos := euros 600 * ejercicios

/-- [LGT 200.1.e)] El retraso solo es infracción si supera los cuatro meses. -/
def retrasoSuperaCuatroMeses (meses : Nat) : Bool := 4 < meses

/-- [LGT 200.1.e)] Cuatro meses de retraso no son infracción; cinco sí. -/
theorem el_retraso_exige_mas_de_cuatro_meses :
    retrasoSuperaCuatroMeses 4 = false ∧ retrasoSuperaCuatroMeses 5 = true := by
  decide

/-- [LGT 200.3] Las contabilidades distintas se sancionan por cada ejercicio: dos ejercicios son 1.200
euros. -/
theorem dos_ejercicios_de_contabilidades_distintas :
    multa200ContabilidadesDistintas 2 = euros 1200 := by
  decide

example : multa200PorDefecto = .fija (euros 150) := by decide
example : multa200 .inexactitudUOmision =
    .porcentualConLimites 100 100 (some (euros 150)) (some (euros 6000)) := by decide
example : multa200 .noLlevanzaOConservacion = .porcentualConLimites 100 100 (some (euros 600)) none := by
  decide
example : multa200 .contabilidadesDistintas = .fija (euros 600) := by decide
example : multa200 .retrasoDeMasDeCuatroMeses = .fija (euros 300) := by decide
example : multa200 .librosSinDiligenciar = .fija (euros 300) := by decide
/-- [LGT 200.3] El 0,5 por ciento de la factura es la mitad del 1 por ciento de los cargos. -/
example : (multa200 .retrasoEnLosLibrosRegistroElectronicos).porcentajeMaximo =
    (multa200 .inexactitudUOmision).porcentajeMaximo / 2 := by decide

/-! ## Art. 201. Incumplir obligaciones de facturación o documentación -/

/-- [LGT 201.1] [LGT 201.2] [LGT 201.3] [LGT 201.4] Supuestos del art. 201. -/
inductive Supuesto201 where
  /-- Apartado 2.a): incumplir los requisitos de facturación distintos de la falta de expedición o
  conservación. -/
  | requisitosDeFacturacion
  /-- Apartado 2.b): falta de expedición o de conservación de facturas, justificantes o documentos
  sustitutivos. -/
  | faltaDeExpedicionOConservacion
  /-- Apartado 3: expedir facturas o documentos sustitutivos con datos falsos o falseados. -/
  | datosFalsosOFalseados
  /-- Apartado 4: documentos de circulación de los impuestos especiales. -/
  | documentosDeCirculacion
  deriving Repr, DecidableEq

/-- [LGT 201.2] La infracción es grave en las letras a) y b) del apartado 2 y leve en el apartado 4;
[LGT 201.3] es muy grave cuando la factura lleva datos falsos. -/
def calificacion201 : Supuesto201 → CalificacionInfraccion
  | .requisitosDeFacturacion => .grave
  | .faltaDeExpedicionOConservacion => .grave
  | .datosFalsosOFalseados => .muyGrave
  | .documentosDeCirculacion => .leve

/-- [LGT 201.2] El 1 por ciento del importe de las operaciones por incumplir los requisitos, el 2 por
ciento por falta de expedición o conservación, el 75 por ciento por datos falsos y 150 euros por cada
documento de circulación. -/
def multa201 : Supuesto201 → Multa
  | .requisitosDeFacturacion => .porcentual 100 100
  | .faltaDeExpedicionOConservacion => .porcentual 200 200
  | .datosFalsosOFalseados => .porcentual 7500 7500
  | .documentosDeCirculacion => .porDato (euros 150) none none

/-- [LGT 201.2.b)] Cuando no se puede conocer el importe de las operaciones, la falta de expedición o
conservación se sanciona con 300 euros por cada operación. -/
def multa201SinImporteConocido : Multa := .porDato (euros 300) none none

/-- [LGT 201.5] Las sanciones del art. 201 se incrementan en un 100 por ciento si el incumplimiento de
las obligaciones de facturación es sustancial. -/
def multa201ConIncumplimientoSustancial (m : Multa) : Multa := m.aDuplicar

/-- [LGT 201.2.b)] Sin conocer el importe, la multa es por operación y no proporcional. -/
theorem la_falta_de_factura_sin_importe_es_por_operacion :
    (multa201SinImporteConocido).porcentajeMaximo = 0 := by
  decide

/-- [LGT 201.5] Duplicar la multa del apartado 2.a) la deja en el 2 por ciento, que es la del apartado
2.b). -/
theorem duplicar_el_uno_iguala_el_dos :
    (multa201ConIncumplimientoSustancial (multa201 .requisitosDeFacturacion)).porcentajeMaximo =
      (multa201 .faltaDeExpedicionOConservacion).porcentajeMaximo := by
  decide

example : multa201 .requisitosDeFacturacion = .porcentual 100 100 := by decide
example : multa201 .datosFalsosOFalseados = .porcentual 7500 7500 := by decide
example : multa201 .documentosDeCirculacion = .porDato (euros 150) none none := by decide
example : calificacion201 .datosFalsosOFalseados = .muyGrave := by decide
example : calificacion201 .documentosDeCirculacion = .leve := by decide
/-- [LGT 201.3] La factura con datos falsos (75 por ciento) se sanciona 75 veces más que el mero
incumplimiento de requisitos (1 por ciento). -/
theorem los_datos_falsos_multiplican_por_setenta_y_cinco :
    (multa201 .datosFalsosOFalseados).porcentajeMaximo =
      75 * (multa201 .requisitosDeFacturacion).porcentajeMaximo := by
  decide

/-! ## Art. 201 bis. Fabricación, producción, comercialización y tenencia de sistemas informáticos -/

/-- [LGT 201bis.1] Circunstancias de la fabricación, producción y comercialización de sistemas y
programas informáticos o electrónicos. -/
inductive Circunstancia201bis where
  /-- Letra a): permiten llevar contabilidades distintas en los términos del art. 200.1.d). -/
  | contabilidadesDistintas
  /-- Letra b): permiten no reflejar total o parcialmente las transacciones realizadas. -/
  | noReflejarTransacciones
  /-- Letra c): permiten registrar transacciones distintas a las anotadas. -/
  | registrarTransaccionesDistintas
  /-- Letra d): permiten alterar transacciones ya registradas. -/
  | alterarTransaccionesRegistradas
  /-- Letra e): no cumplen las especificaciones técnicas del art. 29.2.j). -/
  | incumplirEspecificacionesTecnicas
  /-- Letra f): no se certifican estando obligado a ello por disposición reglamentaria. -/
  | faltaDeCertificado
  deriving Repr, DecidableEq

/-- [LGT 201bis.1] Las seis circunstancias del apartado 1. -/
def circunstancias201bis : List Circunstancia201bis :=
  [.contabilidadesDistintas, .noReflejarTransacciones, .registrarTransaccionesDistintas,
    .alterarTransaccionesRegistradas, .incumplirEspecificacionesTecnicas, .faltaDeCertificado]

/-- [LGT 201bis.1] Cualquiera de las seis circunstancias del apartado 1 basta para la infracción. -/
theorem las_seis_circunstancias_estan_en_la_lista (c : Circunstancia201bis) :
    c ∈ circunstancias201bis := by
  cases c <;> decide

/-- [LGT 201bis.4] Supuestos del apartado 4. -/
inductive Supuesto201bis where
  /-- Apartado 1: fabricación, producción y comercialización, 150.000 euros por ejercicio y tipo. -/
  | fabricacion
  /-- Apartado 1.f): falta de certificado, 1.000 euros por sistema comercializado. -/
  | faltaDeCertificado
  /-- Apartado 2: tenencia de sistemas no certificados o alterados, 50.000 euros por ejercicio. -/
  | tenencia
  deriving Repr, DecidableEq

/-- [LGT 201bis.3] Las infracciones de este artículo son graves. -/
def calificacion201bis : CalificacionInfraccion := .grave

/-- [LGT 201bis.4] Multa de 150.000 euros por cada ejercicio con ventas y por cada tipo de sistema,
1.000 euros por cada sistema comercializado sin certificado y 50.000 euros por cada ejercicio de
tenencia. -/
def multa201bis : Supuesto201bis → Multa
  | .fabricacion => .fija (euros 150000)
  | .faltaDeCertificado => .fija (euros 1000)
  | .tenencia => .fija (euros 50000)

/-- [LGT 201bis.2] La misma persona o entidad sancionada por el apartado 1 no puede serlo por el
apartado 2. -/
def tenenciaSancionable (sancionadaPorFabricacion : Bool) : Bool := !sancionadaPorFabricacion

/-- [LGT 201bis.2] La tenencia no se sanciona a quien ya lo fue por la fabricación. -/
theorem la_tenencia_no_se_sanciona_dos_veces : tenenciaSancionable true = false := by
  decide

example : multa201bis .fabricacion = .fija (euros 150000) := by decide
example : multa201bis .tenencia = .fija (euros 50000) := by decide
example : multa201bis .faltaDeCertificado = .fija (euros 1000) := by decide
example : calificacion201bis = .grave := by decide
/-- [LGT 201bis.4] La fabricación y comercialización cuesta el triple que la tenencia por cada
ejercicio: 150.000 frente a 50.000 euros. -/
theorem fabricar_cuesta_tres_veces_mas_que_tener :
    (multa201bis .fabricacion) = .fija (3 * euros 50000) ∧
      (multa201bis .tenencia) = .fija (euros 50000) := by
  decide

/-! ## Art. 202. Obligaciones relativas al número de identificación fiscal -/

/-- [LGT 202.1] [LGT 202.2] [LGT 202.3] Supuestos del art. 202. -/
inductive Supuesto202 where
  /-- Apartado 1: incumplir las obligaciones de utilización del número de identificación fiscal. -/
  | usoDelNumero
  /-- Apartado 2: incumplir las entidades de crédito sus deberes en las cuentas u operaciones. -/
  | deberesDeLasEntidadesDeCredito
  /-- Apartado 2, párrafo 3.º: libramiento o abono de cheques al portador. -/
  | chequeAlPortador
  /-- Apartado 3: comunicar datos falsos o falseados en la solicitud del número. -/
  | datosFalsosEnLaSolicitud
  deriving Repr, DecidableEq

/-- [LGT 202.1] Leve para el uso indebido, [LGT 202.2] grave para los deberes de las entidades de crédito
y [LGT 202.3] muy grave para los datos falsos en la solicitud. -/
def calificacion202 : Supuesto202 → CalificacionInfraccion
  | .usoDelNumero => .leve
  | .deberesDeLasEntidadesDeCredito => .grave
  | .chequeAlPortador => .grave
  | .datosFalsosEnLaSolicitud => .muyGrave

/-- [LGT 202.1] 150 euros fijos por el uso indebido; [LGT 202.2] el 5 por ciento con un mínimo de 1.000
euros; [LGT 202.3] 30.000 euros fijos por los datos falsos en la solicitud. -/
def multa202 : Supuesto202 → Multa
  | .usoDelNumero => .fija (euros 150)
  | .deberesDeLasEntidadesDeCredito => .porcentualConLimites 500 500 (some (euros 1000)) none
  | .chequeAlPortador => .porcentualConLimites 500 500 (some (euros 1000)) none
  | .datosFalsosEnLaSolicitud => .fija (euros 30000)

/-- [LGT 202.2] Importe del 5 por ciento de las cantidades indebidamente abonadas o cargadas, con el
mínimo de 1.000 euros. -/
def importe2022 (cantidadIndebida : Centimos) : Centimos :=
  maxCentimos (aplicarPorcentaje cantidadIndebida 5) (euros 1000)

/-- [LGT 202.2] El mínimo de 1.000 euros se aplica a cualquier cantidad: con 10.000 euros el 5 por ciento
son 500 y la multa es 1.000. -/
theorem el_minimo_de_las_entidades_de_credito :
    importe2022 (euros 10000) = euros 1000 := by
  decide

/-- [LGT 202.2] Por encima de 20.000 euros manda el porcentaje: el 5 por ciento de 30.000 son 1.500. -/
theorem el_cinco_por_ciento_supera_el_minimo : importe2022 (euros 30000) = euros 1500 := by
  decide

example : multa202 .usoDelNumero = .fija (euros 150) := by decide
example : multa202 .datosFalsosEnLaSolicitud = .fija (euros 30000) := by decide
example : calificacion202 .usoDelNumero = .leve := by decide
example : calificacion202 .deberesDeLasEntidadesDeCredito = .grave := by decide
example : calificacion202 .datosFalsosEnLaSolicitud = .muyGrave := by decide
/-- [LGT 202.3] Los datos falsos en la solicitud se sancionan 200 veces más que el uso indebido del
número. -/
theorem los_datos_falsos_multiplican_por_doscientos :
    (multa202 .datosFalsosEnLaSolicitud) = .fija (200 * euros 150) := by
  decide

/-! ## Art. 203. Resistencia, obstrucción, excusa o negativa a las actuaciones de la Administración -/

/-- [LGT 203.1] Conductas que constituyen resistencia, obstrucción, excusa o negativa. -/
inductive Conducta203 where
  /-- Letra a): no facilitar el examen de documentos, libros, ficheros y demás datos. -/
  | noFacilitarElExamen
  /-- Letra b): no atender algún requerimiento debidamente notificado. -/
  | noAtenderRequerimiento
  /-- Letra c): incomparecencia sin causa justificada. -/
  | incomparecencia
  /-- Letra d): negar o impedir la entrada o permanencia en fincas o locales. -/
  | negarLaEntrada
  /-- Letra e): coacciones a los funcionarios. -/
  | coacciones
  deriving Repr, DecidableEq

/-- [LGT 203.1] Las cinco conductas de las letras a) a e). -/
def conductas203 : List Conducta203 :=
  [.noFacilitarElExamen, .noAtenderRequerimiento, .incomparecencia, .negarLaEntrada, .coacciones]

/-- [LGT 203.1] Las cinco conductas de la lista son todas las del precepto. -/
theorem las_cinco_conductas_son_todas (c : Conducta203) : c ∈ conductas203 := by
  cases c <;> decide

/-- [LGT 203.1] Hay resistencia cuando, previa notificación, el sujeto realiza actuaciones tendentes a
dilatar, entorpecer o impedir las actuaciones de la Administración. -/
def hayResistencia203 (notificadoAlEfecto actuacionesQueDilatanEntorpecenOImpiden : Bool) : Bool :=
  notificadoAlEfecto && actuacionesQueDilatanEntorpecenOImpiden

/-- [LGT 203.2] La infracción del art. 203 es grave. -/
def calificacion203 : CalificacionInfraccion := .grave

/-- [LGT 203.4] Orden del requerimiento desatendido. El texto solo enumera el primero, el segundo y el
tercero; desde el tercero la multa se mantiene en 600 euros. -/
inductive OrdenDeRequerimiento where
  /-- Primer requerimiento. -/
  | primero
  /-- Segundo requerimiento. -/
  | segundo
  /-- Tercer requerimiento. -/
  | tercero
  /-- Cuarto y siguientes: el texto no fija más escalones. -/
  | posterior
  deriving Repr, DecidableEq

/-- [LGT 203.3] Multa general del art. 203: 150 euros fijos. -/
def multa2033 : Multa := .fija (euros 150)

/-- [LGT 203.4] Requerimientos distintos de los del apartado 5: 150 euros por la primera desatención, 300
por la segunda y 600 por la tercera y siguientes. -/
def multa2034 : OrdenDeRequerimiento → Multa
  | .primero => .fija (euros 150)
  | .segundo => .fija (euros 300)
  | .tercero => .fija (euros 600)
  | .posterior => .fija (euros 600)

/-- [LGT 203.5.c)] Tercer requerimiento del apartado 5: hasta el 2 por ciento de la cifra de negocios con
un mínimo de 10.000 y un máximo de 400.000, o hasta el 3 por ciento con un mínimo de 15.000 y un máximo de
600.000 en el suministro de información. -/
def multa2035TerceroBase (suministro : Bool) : Multa :=
  if suministro then .porcentualConLimites 0 300 (some (euros 15000)) (some (euros 600000))
  else .porcentualConLimites 0 200 (some (euros 10000)) (some (euros 400000))

/-- [LGT 203.5] Requerimientos de aportación o examen de documentos y de comparecencia de quienes
realizan actividades económicas: 300 euros en el primero, 1.500 en el segundo y, en el tercero y
siguientes, el intervalo de `multa2035TerceroBase` (hasta el 2 por ciento de la cifra de negocios con un
mínimo de 10.000 euros y un máximo de 400.000, y hasta el 3 por ciento con un mínimo de 15.000 y un
máximo de 600.000 en el suministro de información). Los tramos de `porcentaje2035` y la multa fija de
6.000 euros del cumplimiento total los aplica `multa2035Tercero`. -/
def multa2035 (orden : OrdenDeRequerimiento) (suministro : Bool) : Multa :=
  match orden with
  | .primero => .fija (euros 300)
  | .segundo => .fija (euros 1500)
  | .tercero => multa2035TerceroBase suministro
  | .posterior => multa2035TerceroBase suministro

/-- [LGT 203.5.c)] Tramos del tercer requerimiento: si el importe de las operaciones no atendidas supera
el 10, 25, 50 o 75 por ciento del importe que debió declararse, la multa es del 0,5, 1, 1,5 o 2 por
ciento de la cifra de negocios (del 1, 1,5, 2 o 3 por ciento en el suministro de información). -/
def porcentaje2035 (noAtendidas debieronDeclararse : Centimos) (suministro : Bool) : Option PuntosBasicos :=
  if superaPorcentaje noAtendidas debieronDeclararse 7500 then some (if suministro then 300 else 200)
  else if superaPorcentaje noAtendidas debieronDeclararse 5000 then some (if suministro then 200 else 150)
  else if superaPorcentaje noAtendidas debieronDeclararse 2500 then some (if suministro then 150 else 100)
  else if superaPorcentaje noAtendidas debieronDeclararse 1000 then some (if suministro then 100 else 50)
  else none

/-- [LGT 203.5] Multa del tercer requerimiento: los tramos del último inciso, el mínimo cuando no se
conoce el importe de las operaciones o no se refiere a magnitudes monetarias, y los 6.000 euros cuando
hay cumplimiento total antes de la terminación del procedimiento sancionador. -/
def multa2035Tercero (suministro importeConocido cumplimientoTotal : Bool)
    (noAtendidas debieronDeclararse : Centimos) : Multa :=
  if cumplimientoTotal then .fija (euros 6000)
  else if !importeConocido then .fija (if suministro then euros 15000 else euros 10000)
  else
    match porcentaje2035 noAtendidas debieronDeclararse suministro with
    | some pb =>
        .porcentualConLimites pb pb
          (some (if suministro then euros 15000 else euros 10000))
          (some (if suministro then euros 600000 else euros 400000))
    | none =>
        .porcentualConLimites 0 (if suministro then 300 else 200)
          (some (if suministro then euros 15000 else euros 10000))
          (some (if suministro then euros 600000 else euros 400000))

/-- [LGT 203.6.a)] Procedimiento de inspección y sujeto sin actividades económicas: 1.000 euros en el
primero, 5.000 en el segundo y, en el tercero, la mitad del importe de las operaciones requeridas con un
mínimo de 10.000 y un máximo de 100.000. -/
def multa2036SinActividadEconomica : OrdenDeRequerimiento → Multa
  | .primero => .fija (euros 1000)
  | .segundo => .fija (euros 5000)
  | _ => .porcentualConLimites 5000 5000 (some (euros 10000)) (some (euros 100000))

/-- [LGT 203.6.b).1.º] Procedimiento de inspección y sujeto con actividades económicas, cuando la
infracción se refiere a libros, registros, ficheros o programas o al deber de facilitar la entrada: el 2
por ciento de la cifra de negocios del último ejercicio, con un mínimo de 20.000 y un máximo de
600.000. -/
def multa2036ConActividadEconomicaLibros : Multa :=
  .porcentualConLimites 200 200 (some (euros 20000)) (some (euros 600000))

/-- [LGT 203.6.b).2.º] Procedimiento de inspección y falta de aportación de datos concretos: 3.000 euros
en el primero, 15.000 en el segundo y, en el tercero, la mitad del importe requerido con un mínimo de
20.000 y un máximo de 600.000. -/
def multa2036ConActividadEconomicaDatos : OrdenDeRequerimiento → Multa
  | .primero => .fija (euros 3000)
  | .segundo => .fija (euros 15000)
  | _ => .porcentualConLimites 5000 5000 (some (euros 20000)) (some (euros 600000))

/-- [LGT 203.6] Cumplimiento total del requerimiento antes de terminar el procedimiento sancionador o el
trámite de audiencia: la sanción del apartado 6 se reduce a la mitad. -/
def multa2036Reducida (m : Multa) : Multa := m.aLaMitad

/-- [LGT 203.7] Funcionario que realiza la actuación. -/
inductive FuncionarioActuante where
  /-- Funcionario de la Administración tributaria española. -/
  | espanol
  /-- Funcionario extranjero en el marco de la asistencia mutua. -/
  | extranjeroAsistenciaMutua
  deriving Repr, DecidableEq

/-- [LGT 203.7] La sanción es la misma cuando la resistencia se refiere a actuaciones en España de
funcionarios extranjeros en el marco de la asistencia mutua. -/
def multa2037 (f : FuncionarioActuante) (orden : OrdenDeRequerimiento) : Multa :=
  match f with
  | .espanol => multa2034 orden
  | .extranjeroAsistenciaMutua => multa2034 orden

/-- [LGT 203.7] El régimen no distingue entre funcionarios españoles y extranjeros de la asistencia
mutua. -/
theorem el_203_7_iguala_el_regimen (orden : OrdenDeRequerimiento) :
    multa2037 .extranjeroAsistenciaMutua orden = multa2037 .espanol orden := rfl

/-- [LGT 203.8] Quebrantamiento de las medidas cautelares de los arts. 146, 162 y 210: el 2 por ciento de
la cifra de negocios del año natural anterior, con un mínimo de 3.000 euros. -/
def multa2038 : Multa := .porcentualConLimites 200 200 (some (euros 3000)) none

/-- [LGT 203.4] La escala de los requerimientos es creciente y se detiene en 600 euros. -/
theorem la_escala_del_203_4_se_detiene :
    (multa2034 .primero).porcentajeMaximo = 0 ∧ multa2034 .tercero = multa2034 .posterior := by
  decide

/-- [LGT 203.5] El tercer requerimiento del suministro de información tiene un mínimo mayor que el
ordinario: 15.000 frente a 10.000 euros. -/
theorem el_tercer_requerimiento_del_suministro_tiene_minimo_mayor :
    multa2035 .tercero true = .porcentualConLimites 0 300 (some (euros 15000)) (some (euros 600000)) ∧
      multa2035 .tercero false =
        .porcentualConLimites 0 200 (some (euros 10000)) (some (euros 400000)) := by
  decide

/-- [LGT 203.5] El primer y el segundo requerimiento no dependen de que se trate de suministro de
información: 300 y 1.500 euros en ambos casos. -/
theorem los_dos_primeros_requerimientos_no_distinguen :
    multa2035 .primero true = multa2035 .primero false ∧
      multa2035 .segundo true = multa2035 .segundo false := by
  decide

/-- [LGT 203.5] Cumplir totalmente el requerimiento antes de la terminación deja la sanción en 6.000
euros, sea cual sea la cifra de negocios. -/
theorem el_cumplimiento_total_deja_seis_mil :
    multa2035Tercero true true true (euros 100000) (euros 100000) = .fija (euros 6000) := by
  decide

/-- [LGT 203.6] La reducción del apartado 6 deja el 2 por ciento de la cifra de negocios en el 1 por
ciento. -/
theorem la_reduccion_del_203_6_deja_el_uno_por_ciento :
    (multa2036Reducida multa2036ConActividadEconomicaLibros).porcentajeMaximo = 100 := by
  decide

example : multa2033 = .fija (euros 150) := by decide
example : multa2034 .segundo = .fija (euros 300) := by decide
example : multa2035 .primero false = .fija (euros 300) := by decide
example : multa2035 .segundo false = .fija (euros 1500) := by decide
example : multa2037 .extranjeroAsistenciaMutua .tercero = .fija (euros 600) := by decide
example : porcentaje2035 (euros 80000) (euros 100000) false = some 200 := by decide
example : porcentaje2035 (euros 80000) (euros 100000) true = some 300 := by decide
example : porcentaje2035 (euros 5000) (euros 100000) false = none := by decide
example : multa2036SinActividadEconomica .tercero =
    .porcentualConLimites 5000 5000 (some (euros 10000)) (some (euros 100000)) := by decide
example : multa2036ConActividadEconomicaDatos .segundo = .fija (euros 15000) := by decide
example : multa2038 = .porcentualConLimites 200 200 (some (euros 3000)) none := by decide
example : hayResistencia203 true true = true := by decide
example : hayResistencia203 false true = false := by decide

/-! ## Arts. 204, 205 y 206 -/

/-- [LGT 204.1] Incumplir el deber de sigilo del art. 95 exigido a retenedores y obligados a ingresos a
cuenta es infracción grave. -/
def calificacion204 : CalificacionInfraccion := .grave

/-- [LGT 204.2] 300 euros por cada dato o conjunto de datos referido a una misma persona o entidad
comunicado indebidamente. -/
def multa204 : Multa := .porDato (euros 300) none none

/-- [LGT 204.2] La sanción se gradúa incrementando la cuantía en el 100 por ciento si hay comisión
repetida de la infracción. -/
def multa204ConComisionRepetida : Multa := multa204.aDuplicar

/-- [LGT 204.2] Con comisión repetida, cada dato comunicado indebidamente cuesta 600 euros. -/
theorem el_sigilo_repetido_duplica_el_dato : multa204ConComisionRepetida = .porDato (euros 600) none none := by
  decide

/-- [LGT 205.1] Calificación de la infracción por comunicar datos incorrectos al pagador: leve si el
obligado debe presentar autoliquidación con esas rentas ([LGT 205.2]) y muy grave si no debe hacerlo
([LGT 205.3]). -/
def calificacion205 (tieneObligacionDeAutoliquidar : Bool) : CalificacionInfraccion :=
  if tieneObligacionDeAutoliquidar then .leve else .muyGrave

/-- [LGT 205.2] [LGT 205.3] Porcentaje de la multa: el 35 por ciento si la infracción es leve y el 150 por
ciento si es muy grave. -/
def porcentaje205 (tieneObligacionDeAutoliquidar : Bool) : PuntosBasicos :=
  if tieneObligacionDeAutoliquidar then 3500 else 15000

/-- [LGT 205.2] [LGT 205.3] Multa proporcional del art. 205. -/
def multa205 (tieneObligacionDeAutoliquidar : Bool) : Multa :=
  .porcentual (porcentaje205 tieneObligacionDeAutoliquidar) (porcentaje205 tieneObligacionDeAutoliquidar)

/-- [LGT 205.2] [LGT 205.3] Base de la sanción: la diferencia entre la retención o ingreso a cuenta
procedente y la efectivamente practicada durante el período de aplicación de los datos falsos,
incompletos o inexactos. -/
def base205 (retencionProcedente retencionPracticada : Centimos) : Centimos :=
  retencionProcedente - retencionPracticada

/-- [LGT 205.3] Sin obligación de autoliquidar, la multa del 150 por ciento es más de cuatro veces la del
35 por ciento. -/
theorem el_205_3_multiplica_por_mas_de_cuatro :
    4 * porcentaje205 true < porcentaje205 false := by
  decide

example : calificacion205 true = .leve := by decide
example : calificacion205 false = .muyGrave := by decide
example : multa205 true = .porcentual 3500 3500 := by decide
example : multa205 false = .porcentual 15000 15000 := by decide
example : base205 (euros 1200) (euros 700) = euros 500 := by decide

/-- [LGT 206.1] No entregar el certificado de retenciones o ingresos a cuenta es infracción leve. -/
def calificacion206 : CalificacionInfraccion := .leve

/-- [LGT 206.2] Multa fija de 150 euros. -/
def multa206 : Multa := .fija (euros 150)

example : multa206 = .fija (euros 150) := by decide
example : calificacion206 = .leve := by decide

/-! ## Art. 206 bis. Infracción en supuestos de conflicto en la aplicación de la norma tributaria -/

/-- [LGT 206bis.1] Situaciones del apartado 1, que son las mismas conductas de los arts. 191, 193, 194 y
195 cuando la regularización se hace por el art. 15. -/
inductive Supuesto206bis where
  /-- Letra a): falta de ingreso dentro de plazo de la totalidad o parte de la deuda tributaria. -/
  | faltaDeIngreso
  /-- Letra b): obtención indebida de una devolución. -/
  | devolucionObtenida
  /-- Letra c): solicitud indebida de una devolución, beneficio o incentivo fiscal. -/
  | devolucionSolicitada
  /-- Letra d), partidas a compensar o deducir en la base imponible. -/
  | partidasEnLaBase
  /-- Letra d), partidas a deducir en la cuota o créditos tributarios aparentes. -/
  | partidasEnLaCuota
  deriving Repr, DecidableEq

/-- [LGT 206bis.3] La infracción del art. 206 bis es grave. -/
def calificacion206bis : CalificacionInfraccion := .grave

/-- [LGT 206bis.4] Multa del 50 por ciento de la cuantía no ingresada (letra a), del 50 por ciento de la
cantidad devuelta indebidamente (letra b), del 15 por ciento de la cantidad indebidamente solicitada
(letra c) y del 15 por ciento de las partidas de la base o del 50 por ciento de las de la cuota y de los
créditos aparentes (letra d). -/
def multa206bis : Supuesto206bis → Multa
  | .faltaDeIngreso => .porcentual 5000 5000
  | .devolucionObtenida => .porcentual 5000 5000
  | .devolucionSolicitada => .porcentual 1500 1500
  | .partidasEnLaBase => .porcentual 1500 1500
  | .partidasEnLaCuota => .porcentual 5000 5000

/-- [LGT 206bis.5] Las infracciones y sanciones de este artículo son incompatibles con las de los arts.
191, 193, 194 y 195, y no con la del art. 192. -/
def articulosIncompatiblesCon206bis : List Nat := [191, 193, 194, 195]

/-- [LGT 206bis.5] ¿Es incompatible la sanción del art. 206 bis con la de ese artículo? -/
def incompatibleCon206bis (articulo : Nat) : Bool :=
  articulosIncompatiblesCon206bis.contains articulo

/-- [LGT 206bis.2] La infracción solo existe si se acredita igualdad sustancial con un criterio
administrativo publicado para general conocimiento antes del inicio del plazo para presentar la
declaración. -/
def concurreElSupuesto206bis (criterioPublicadoAntesDelPlazo igualdadSustancialConElCaso : Bool) : Bool :=
  criterioPublicadoAntesDelPlazo && igualdadSustancialConElCaso

/-- [LGT 188.1] ENLACE: reducciones del art. 188, que está en el capítulo II de este mismo título y que el
art. 206 bis.6 manda aplicar. Se modelan como parámetros con las cifras del precepto. -/
def reduccionPorActaConAcuerdo : PuntosBasicos := 6500

/-- [LGT 188.1.b)] ENLACE: reducción del 30 por ciento por conformidad. -/
def reduccionPorConformidad : PuntosBasicos := 3000

/-- [LGT 206bis.6] Importe de la sanción una vez aplicada la reducción del art. 188. -/
def importeConReduccion (importe : Centimos) (pb : PuntosBasicos) : Centimos :=
  importe - aplicarPB importe pb

/-- [LGT 206bis.5] La incompatibilidad no alcanza al art. 192, que la lista del apartado 5 no menciona. -/
theorem el_192_no_es_incompatible : incompatibleCon206bis 192 = false := by
  decide

/-- [LGT 206bis.5] La incompatibilidad alcanza a los cuatro artículos que el texto enumera. -/
theorem los_cuatro_articulos_incompatibles :
    incompatibleCon206bis 191 = true ∧ incompatibleCon206bis 193 = true ∧
      incompatibleCon206bis 194 = true ∧ incompatibleCon206bis 195 = true := by
  decide

/-- [LGT 206bis.4.c)] La solicitud indebida de una devolución en conflicto de norma se sanciona con el 15
por ciento, no con el 50 de la devolución obtenida. -/
theorem la_solicitud_se_sanciona_menos_que_la_obtencion :
    (multa206bis .devolucionSolicitada).porcentajeMaximo <
      (multa206bis .devolucionObtenida).porcentajeMaximo := by
  decide

example : multa206bis .faltaDeIngreso = .porcentual 5000 5000 := by decide
example : multa206bis .partidasEnLaBase = .porcentual 1500 1500 := by decide
example : multa206bis .partidasEnLaCuota = .porcentual 5000 5000 := by decide
example : calificacion206bis = .grave := by decide
example : concurreElSupuesto206bis true true = true := by decide
example : concurreElSupuesto206bis false true = false := by decide
/-- [LGT 206bis.6] [LGT 188.1] La reducción por acta con acuerdo (65 por ciento) deja 350 euros de una
multa de 1.000. -/
example : importeConReduccion (euros 1000) reduccionPorActaConAcuerdo = euros 350 := by decide
/-- [LGT 206bis.6] [LGT 188.1.b)] La reducción por conformidad (30 por ciento) deja 700 euros. -/
example : importeConReduccion (euros 1000) reduccionPorConformidad = euros 700 := by decide

/-! ## Art. 207. Regulación del procedimiento sancionador en materia tributaria -/

/-- [LGT 207] Normas por las que se regula el procedimiento sancionador. -/
inductive NormaAplicable where
  /-- Letra a): las normas especiales del título IV y la normativa reglamentaria dictada en su
  desarrollo. -/
  | normasEspecialesDelTituloYSuReglamento
  /-- Letra b): en su defecto, las normas reguladoras del procedimiento sancionador en materia
  administrativa. -/
  | normasDelProcedimientoSancionadorAdministrativo
  deriving Repr, DecidableEq

/-- [LGT 207] Orden de prelación: primero las normas especiales del título y su reglamento y, solo en su
defecto, las del procedimiento sancionador administrativo. -/
def normaAplicable (hayNormaEspecialDelTitulo : Bool) : NormaAplicable :=
  if hayNormaEspecialDelTitulo then .normasEspecialesDelTituloYSuReglamento
  else .normasDelProcedimientoSancionadorAdministrativo

/-- [LGT 207] La norma general del procedimiento administrativo solo entra en defecto de las normas
especiales del título. -/
theorem la_norma_general_es_supletoria :
    normaAplicable false = .normasDelProcedimientoSancionadorAdministrativo ∧
      normaAplicable true = .normasEspecialesDelTituloYSuReglamento := by
  decide

/-! ## Art. 208. Procedimiento para la imposición de sanciones tributarias -/

/-- [LGT 208.1] [LGT 208.2] Tramitación del procedimiento sancionador: separada salvo renuncia del
obligado, y con la renuncia hecha constar expresamente en las actas con acuerdo. -/
structure Tramitacion where
  /-- [LGT 208.1] El obligado tributario renuncia a la tramitación separada. -/
  renunciaATramitacionSeparada : Bool := false
  /-- [LGT 208.2] El acta es un acta con acuerdo. -/
  actaConAcuerdo : Bool := false
  /-- [LGT 208.2] La renuncia al procedimiento separado consta expresamente en el acta. -/
  renunciaHechaConstarEnElActa : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 208.1] Sin renuncia, el procedimiento sancionador se tramita de forma separada. -/
def Tramitacion.separada (t : Tramitacion) : Bool := !t.renunciaATramitacionSeparada

/-- [LGT 208.2] En el acta con acuerdo la renuncia debe constar expresamente; sin ella el acta no cumple
el precepto. -/
def Tramitacion.actaConforme (t : Tramitacion) : Bool :=
  !t.actaConAcuerdo || t.renunciaHechaConstarEnElActa

/-- [LGT 208.2] En el acta con acuerdo se incluye la propuesta de sanción motivada del art. 210.4. -/
def Tramitacion.propuestaIncluidaEnElActa (t : Tramitacion) : Bool :=
  t.actaConAcuerdo && t.renunciaHechaConstarEnElActa

/-- [LGT 208.3] Derechos que los procedimientos sancionadores garantizan a los afectados. -/
inductive Derecho208 where
  /-- Letra a): ser notificado de los hechos que se le imputen. -/
  | notificacionDeLosHechos
  /-- Letra a): ser notificado de las infracciones que esos hechos puedan constituir. -/
  | notificacionDeLasInfracciones
  /-- Letra a): ser notificado de las sanciones que, en su caso, se le pudieran imponer. -/
  | notificacionDeLasSanciones
  /-- Letra a): ser notificado de la identidad del instructor. -/
  | identidadDelInstructor
  /-- Letra a): ser notificado de la autoridad competente para imponer la sanción. -/
  | autoridadCompetente
  /-- Letra a): ser notificado de la norma que atribuye esa competencia. -/
  | normaQueAtribuyeLaCompetencia
  /-- Letra b): formular alegaciones y utilizar los medios de defensa admitidos. -/
  | formularAlegacionesYMediosDeDefensa
  /-- Letra c): los demás derechos reconocidos por el art. 34. -/
  | derechosDelArt34
  deriving Repr, DecidableEq

/-- [LGT 208.3] Los ocho derechos de las letras a), b) y c) del apartado 3. -/
def derechos208 : List Derecho208 :=
  [.notificacionDeLosHechos, .notificacionDeLasInfracciones, .notificacionDeLasSanciones,
    .identidadDelInstructor, .autoridadCompetente, .normaQueAtribuyeLaCompetencia,
    .formularAlegacionesYMediosDeDefensa, .derechosDelArt34]

/-- [LGT 208.3] Todos los derechos del apartado 3 están en la lista. -/
theorem los_ocho_derechos (d : Derecho208) : d ∈ derechos208 := by
  cases d <;> decide

/-- Remisión de este módulo a una sección del título III, que no se desarrolla aquí. -/
structure Remision where
  titulo : Nat
  capitulo : Nat
  seccion : Nat
  deriving Repr, DecidableEq

/-- [LGT 208.4] Las notificaciones del procedimiento sancionador se practican conforme a la sección 3.ª del
capítulo II del título III. -/
def notificaciones208 : Remision := { titulo := 3, capitulo := 2, seccion := 3 }

/-- [LGT 208.1] Sin renuncia, la tramitación es separada, y con renuncia, conjunta. -/
theorem la_tramitacion_es_separada_salvo_renuncia :
    Tramitacion.separada {} = true ∧ Tramitacion.separada { renunciaATramitacionSeparada := true } = false := by
  decide

/-- Un acta con acuerdo que hace constar expresamente la renuncia al procedimiento separado. -/
def actaConAcuerdoValida : Tramitacion :=
  { renunciaATramitacionSeparada := true, actaConAcuerdo := true, renunciaHechaConstarEnElActa := true }

/-- [LGT 208.2] Un acta con acuerdo sin renuncia expresa no cumple el apartado 2. -/
theorem el_acta_con_acuerdo_exige_renuncia_expresa :
    Tramitacion.actaConforme { actaConAcuerdo := true } = false ∧
      Tramitacion.actaConforme actaConAcuerdoValida = true := by
  decide

/-- [LGT 208.2] La propuesta de sanción solo se incorpora al acta si además consta la renuncia expresa. -/
theorem la_propuesta_se_incluye_solo_con_renuncia_expresa :
    Tramitacion.propuestaIncluidaEnElActa { actaConAcuerdo := true } = false := by
  decide

example : notificaciones208.titulo = 3 := by decide
example : notificaciones208.capitulo = 2 := by decide
example : notificaciones208.seccion = 3 := by decide
example : derechos208.length = 8 := by decide

/-! ## Art. 209. Iniciación del procedimiento sancionador en materia tributaria -/

/-- [LGT 209.1] El procedimiento sancionador se inicia siempre de oficio, mediante la notificación del
acuerdo del órgano competente. -/
structure Inicio209 where
  /-- El procedimiento se inicia de oficio. -/
  deOficio : Bool
  /-- El acuerdo de inicio se notifica. -/
  acuerdoNotificado : Bool
  deriving Repr, DecidableEq

/-- [LGT 209.1] El inicio solo es válido si es de oficio y se notifica el acuerdo. -/
def Inicio209.valido (i : Inicio209) : Bool := i.deOficio && i.acuerdoNotificado

/-- [LGT 209.2] Plazo para incoar el procedimiento sancionador desde la notificación de la liquidación o
resolución: seis meses, en la redacción consolidada que resulta de las modificaciones del art. 1.13 de la
Ley 7/2012, de 29 de octubre, y del art. 13.22 de la Ley 11/2021, de 9 de julio. -/
def plazoInicioMeses : Nat := 6

/-- [LGT 209.2, párrafo 2.º] Plazo para incoar el procedimiento de las sanciones no pecuniarias del art.
186 desde la notificación de la sanción pecuniaria: seis meses. -/
def plazoInicioSancion186Meses : Nat := 6

/-- [LGT 209.2] [LGT 211.2] Cronología del procedimiento sancionador en meses completos. -/
structure Cronologia where
  /-- Meses transcurridos desde la notificación de la liquidación o resolución del procedimiento del que
  trae causa el sancionador. -/
  mesesDesdeLaLiquidacion : Nat := 0
  /-- [LGT 209.2, párrafo 2.º] Meses transcurridos desde la notificación de la sanción pecuniaria del art.
  186. -/
  mesesDesdeLaSancionPecuniaria : Nat := 0
  /-- Meses transcurridos desde la notificación de la comunicación de inicio del procedimiento
  sancionador. -/
  mesesDesdeElInicio : Nat := 0
  /-- [LGT 211.2, párrafo 2.º] Meses de extensión por las circunstancias del art. 150.5. -/
  mesesDeExtension : Nat := 0
  deriving Repr, DecidableEq

/-- [LGT 209.2] El procedimiento puede incoarse mientras no hayan transcurrido los seis meses desde la
notificación de la liquidación o resolución. -/
def Cronologia.puedeIniciarse (c : Cronologia) : Bool := c.mesesDesdeLaLiquidacion ≤ plazoInicioMeses

/-- [LGT 209.2, párrafo 2.º] Las sanciones del art. 186 se incoan en los seis meses siguientes a la
notificación de la sanción pecuniaria. -/
def Cronologia.puedeIniciarseSancion186 (c : Cronologia) : Bool :=
  c.mesesDesdeLaSancionPecuniaria ≤ plazoInicioSancion186Meses

/-- [LGT 211.2] Plazo máximo para concluir: seis meses desde la notificación de la comunicación de inicio,
más la extensión que proceda del art. 150.5. -/
def plazoConclusionMeses : Nat := 6

/-- [LGT 211.2] El procedimiento concluye en plazo si la resolución se notifica dentro del plazo máximo más
la extensión. -/
def Cronologia.concluidoEnPlazo (c : Cronologia) : Bool :=
  c.mesesDesdeElInicio ≤ plazoConclusionMeses + c.mesesDeExtension

/-- [LGT 211.4] Vencido el plazo sin resolución notificada, el procedimiento caduca. -/
def Cronologia.caduca (c : Cronologia) : Bool := !c.concluidoEnPlazo

/-- [LGT 211.4] La caducidad impide la iniciación de un nuevo procedimiento sancionador. -/
def permiteNuevoProcedimientoSancionador (caduco : Bool) : Bool := !caduco

/-- [LGT 209.2] El plazo para incoar el procedimiento es de seis meses. -/
theorem el_plazo_para_iniciar_es_de_seis_meses : plazoInicioMeses = 6 := rfl

/-- [LGT 209.2] A los seis meses de la notificación de la liquidación todavía se puede iniciar. -/
theorem se_puede_iniciar_a_los_seis_meses :
    Cronologia.puedeIniciarse { mesesDesdeLaLiquidacion := 6 } = true := by
  decide

/-- [LGT 209.2] A los siete meses ya no se puede iniciar el procedimiento. -/
theorem no_se_puede_iniciar_a_los_siete_meses :
    Cronologia.puedeIniciarse { mesesDesdeLaLiquidacion := 7 } = false := by
  decide

/-- [LGT 209.2] El plazo corre desde la notificación de la liquidación, no desde el acuerdo de inicio. -/
theorem el_plazo_corre_desde_la_liquidacion :
    Cronologia.puedeIniciarse { mesesDesdeLaLiquidacion := 7, mesesDesdeElInicio := 0 } = false := by
  decide

/-- [LGT 209.2, párrafo 2.º] Las sanciones del art. 186 tienen el mismo plazo de seis meses, contado desde
la notificación de la sanción pecuniaria. -/
theorem el_plazo_del_art_186_es_de_seis_meses :
    Cronologia.puedeIniciarseSancion186 { mesesDesdeLaSancionPecuniaria := 6 } = true ∧
      Cronologia.puedeIniciarseSancion186 { mesesDesdeLaSancionPecuniaria := 7 } = false := by
  decide

/-- [LGT 211.2] La extensión del art. 150.5 alarga el plazo de conclusión: con dos meses de extensión, a los
ocho meses el procedimiento sigue en plazo. -/
theorem la_extension_del_211_2_alarga_el_plazo :
    Cronologia.concluidoEnPlazo { mesesDesdeElInicio := 8, mesesDeExtension := 2 } = true ∧
      Cronologia.concluidoEnPlazo { mesesDesdeElInicio := 8 } = false := by
  decide

/-- [LGT 211.4] Concluir en plazo evita la caducidad. -/
theorem concluir_en_plazo_evita_la_caducidad (c : Cronologia) (h : c.concluidoEnPlazo = true) :
    c.caduca = false := by
  simp [Cronologia.caduca, h]

/-- [LGT 211.4] La caducidad cierra el expediente e impide incoar otro procedimiento sancionador. -/
theorem tras_la_caducidad_no_hay_nuevo_procedimiento (c : Cronologia) (h : c.caduca = true) :
    permiteNuevoProcedimientoSancionador c.caduca = false := by
  simp [permiteNuevoProcedimientoSancionador, h]

/-- [LGT 209.1] Un acuerdo de inicio no notificado no abre el procedimiento. -/
theorem el_inicio_exige_notificacion_del_acuerdo :
    (Inicio209.valido { deOficio := true, acuerdoNotificado := false }) = false := by
  decide

example : Cronologia.caduca { mesesDesdeElInicio := 7 } = true := by decide
example : Cronologia.caduca { mesesDesdeElInicio := 6 } = false := by decide

/-! ## Art. 210. Instrucción del procedimiento sancionador en materia tributaria -/

/-- [LGT 210.4] [LGT 210.5] Plazo de quince días para alegar y presentar documentos, justificantes y
pruebas. -/
def diasDeAlegaciones210 : Nat := 15

/-- [LGT 210.2] [LGT 210.4] Instrucción del procedimiento: los datos de otros procedimientos se incorporan
formalmente antes de la propuesta de resolución y la propuesta se notifica con quince días para alegar. -/
structure Instruccion210 where
  /-- [LGT 210.2] Los datos, pruebas o circunstancias se incorporan formalmente antes de la propuesta de
  resolución. -/
  datosIncorporadosAntesDeLaPropuesta : Bool
  /-- [LGT 210.4] Se formula y notifica propuesta de resolución. -/
  propuestaNotificada : Bool
  /-- [LGT 210.4] Días concedidos para alegar. -/
  diasConcedidosParaAlegar : Nat
  deriving Repr, DecidableEq

/-- [LGT 210.2] [LGT 210.4] La instrucción cumple el precepto si incorpora formalmente los datos, notifica
la propuesta y concede al menos quince días. -/
def Instruccion210.cumple (i : Instruccion210) : Bool :=
  i.datosIncorporadosAntesDeLaPropuesta && i.propuestaNotificada &&
    (diasDeAlegaciones210 ≤ i.diasConcedidosParaAlegar)

/-- [LGT 210.3] En el curso del procedimiento sancionador pueden adoptarse las medidas cautelares del art.
146. -/
def admiteMedidasCautelares210 : Bool := true

/-- Una instrucción con los datos incorporados formalmente y la propuesta notificada, con `dias` días para
alegar. -/
def instruccionCon (dias : Nat) : Instruccion210 :=
  { datosIncorporadosAntesDeLaPropuesta := true, propuestaNotificada := true,
    diasConcedidosParaAlegar := dias }

/-- Una instrucción que no incorpora formalmente los datos antes de la propuesta. -/
def instruccionSinIncorporacion (dias : Nat) : Instruccion210 :=
  { datosIncorporadosAntesDeLaPropuesta := false, propuestaNotificada := true,
    diasConcedidosParaAlegar := dias }

/-- [LGT 210.2] [LGT 210.4] Quince días de alegaciones bastan; diez no. -/
theorem los_quince_dias_de_alegaciones :
    Instruccion210.cumple (instruccionCon 15) = true ∧
      Instruccion210.cumple (instruccionCon 10) = false := by
  decide

/-- [LGT 210.2] Sin incorporación formal de los datos antes de la propuesta, la instrucción no cumple el
precepto aunque conceda veinte días. -/
theorem la_incorporacion_formal_es_previa_a_la_propuesta :
    Instruccion210.cumple (instruccionSinIncorporacion 20) = false := by
  decide

/-! ## Art. 211. Terminación del procedimiento sancionador en materia tributaria -/

/-- [LGT 211.1] El procedimiento sancionador termina por resolución o por caducidad. -/
inductive FormaTerminacion where
  /-- Resolución expresa. -/
  | resolucion
  /-- Caducidad por vencimiento del plazo. -/
  | caducidad
  deriving Repr, DecidableEq

/-- [LGT 211.1] Forma de terminación según haya caducado o no el procedimiento. -/
def formaDeTerminacion (caduco : Bool) : FormaTerminacion :=
  if caduco then .caducidad else .resolucion

/-- [LGT 211.1] Plazo de un mes desde la conformidad para entender dictada y notificada la resolución. -/
def resolucionPorConformidadMeses : Nat := 1

/-- [LGT 211.1] Con conformidad del interesado en un procedimiento iniciado como consecuencia de uno de
inspección, se entiende dictada y notificada la resolución por el transcurso de un mes. -/
def resueltaPorConformidad (prestaConformidad : Bool) : Bool := prestaConformidad

/-- [LGT 211.3] Requisitos del contenido de la resolución expresa. -/
inductive Requisito211 where
  /-- La fijación de los hechos. -/
  | fijacionDeLosHechos
  /-- La valoración de las pruebas practicadas. -/
  | valoracionDeLasPruebas
  /-- La determinación de la infracción cometida. -/
  | determinacionDeLaInfraccion
  /-- La identificación de la persona o entidad infractora. -/
  | identificacionDeLaPersonaInfractora
  /-- La cuantificación de la sanción, con los criterios de graduación y la reducción del art. 188. -/
  | cuantificacionDeLaSancion
  deriving Repr, DecidableEq

/-- [LGT 211.3] Los cinco requisitos del contenido de la resolución. -/
def requisitos211 : List Requisito211 :=
  [.fijacionDeLosHechos, .valoracionDeLasPruebas, .determinacionDeLaInfraccion,
    .identificacionDeLaPersonaInfractora, .cuantificacionDeLaSancion]

/-- [LGT 211.3] Todos los requisitos del apartado 3 están en la lista. -/
theorem los_cinco_requisitos (r : Requisito211) : r ∈ requisitos211 := by
  cases r <;> decide

/-- [LGT 211.5] Clase de sanción a efectos del órgano competente para imponerla. -/
inductive ClaseSancion211 where
  /-- Letra a): suspensión del ejercicio de profesiones oficiales, empleo o cargo público. -/
  | suspensionDeProfesionesOficiales
  /-- Letra b): pérdida del derecho a beneficios o incentivos, de la posibilidad de obtener subvenciones o
  prohibición para contratar. -/
  | perdidaDeBeneficiosOSubvencionesOProhibicionParaContratar
  /-- Letra c): pérdida del derecho a aplicar un beneficio o incentivo fiscal, salvo lo dispuesto en la
  letra b). -/
  | perdidaDelDerechoAUnBeneficio
  /-- Letra d): las demás sanciones. -/
  | otrasSanciones
  deriving Repr, DecidableEq

/-- [LGT 211.5] Órgano competente para imponer la sanción. -/
inductive OrganoCompetente211 where
  /-- Letra a): el Consejo de Ministros. -/
  | consejoDeMinistros
  /-- Letra b): el Ministro de Hacienda, el órgano equivalente de la comunidad autónoma, el órgano de la
  entidad local u órganos en quienes deleguen. -/
  | ministroDeHaciendaUOrganoEquivalente
  /-- Letra c): el órgano competente para el reconocimiento del beneficio o incentivo. -/
  | organoQueReconocioElBeneficio
  /-- Letra d): el órgano competente para liquidar o el superior inmediato de la unidad que propuso el
  inicio. -/
  | organoQueLiquidaOSuSuperiorInmediato
  deriving Repr, DecidableEq

/-- [LGT 211.5] Órgano competente según la clase de sanción. -/
def organoCompetente211 : ClaseSancion211 → OrganoCompetente211
  | .suspensionDeProfesionesOficiales => .consejoDeMinistros
  | .perdidaDeBeneficiosOSubvencionesOProhibicionParaContratar => .ministroDeHaciendaUOrganoEquivalente
  | .perdidaDelDerechoAUnBeneficio => .organoQueReconocioElBeneficio
  | .otrasSanciones => .organoQueLiquidaOSuSuperiorInmediato

/-- [LGT 211.5] Cada clase de sanción tiene su órgano y no otro. -/
theorem cada_sancion_tiene_su_organo :
    organoCompetente211 .suspensionDeProfesionesOficiales = .consejoDeMinistros ∧
      organoCompetente211 .perdidaDelDerechoAUnBeneficio = .organoQueReconocioElBeneficio := by
  decide

/-- [LGT 211.1] El procedimiento solo termina de dos formas: por resolución o por caducidad. -/
theorem solo_dos_formas_de_terminacion (b : Bool) :
    formaDeTerminacion b = .caducidad ∨ formaDeTerminacion b = .resolucion := by
  cases b <;> simp [formaDeTerminacion]

/-! ## Art. 212. Recursos contra sanciones -/

/-- [LGT 212.1] [LGT 212.2] Recurso o reclamación contra una sanción. -/
structure Recurso212 where
  /-- [LGT 212.3] El recurso o reclamación se interpone en tiempo y forma. -/
  enTiempoYForma : Bool := false
  /-- [LGT 212.1] Se impugna también la deuda tributaria. -/
  impugnaTambienLaDeuda : Bool := false
  /-- [LGT 212.2] Se impugna la regularización. -/
  impugnaLaRegularizacion : Bool := false
  /-- [LGT 212.2] La sanción deriva de un acta con acuerdo. -/
  derivaDeActaConAcuerdo : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 212.3] Efectos de la interposición del recurso o reclamación. -/
structure EfectosSuspension where
  /-- La ejecución de la sanción queda suspendida. -/
  suspensionAutomatica : Bool
  /-- Se exige garantía para la suspensión. -/
  exigeGarantia : Bool
  /-- Se devengan intereses de demora hasta la firmeza en vía administrativa. -/
  devengaInteresesHastaLaFirmeza : Bool
  deriving Repr, DecidableEq

/-- [LGT 212.3.a)] [LGT 212.3.b)] La interposición en tiempo y forma suspende automáticamente la ejecución
en período voluntario sin necesidad de garantías hasta la firmeza en vía administrativa, y no se exigen
intereses de demora hasta la finalización del plazo de pago abierto por la resolución que pone fin a la vía
administrativa. -/
def efectosSuspension212 (r : Recurso212) : EfectosSuspension :=
  if r.enTiempoYForma then
    { suspensionAutomatica := true, exigeGarantia := false, devengaInteresesHastaLaFirmeza := false }
  else { suspensionAutomatica := false, exigeGarantia := false, devengaInteresesHastaLaFirmeza := false }

/-- [LGT 212.3] La suspensión es automática, sin garantía y sin intereses hasta la firmeza. -/
theorem la_suspension_es_automatica_y_sin_garantia (r : Recurso212) (h : r.enTiempoYForma = true) :
    (efectosSuspension212 r).suspensionAutomatica = true ∧
      (efectosSuspension212 r).exigeGarantia = false ∧
        (efectosSuspension212 r).devengaInteresesHastaLaFirmeza = false := by
  simp [efectosSuspension212, h]

/-- [LGT 212.3] Un recurso no interpuesto en tiempo y forma no suspende la ejecución. -/
theorem fuera_de_plazo_no_hay_suspension (r : Recurso212) (h : r.enTiempoYForma = false) :
    (efectosSuspension212 r).suspensionAutomatica = false := by
  simp [efectosSuspension212, h]

/-- [LGT 212.3, párrafo 2.º] La suspensión automática no alcanza a la deuda tributaria objeto de derivación
de responsabilidad. -/
def suspendeLaDeudaDerivada : Bool := false

/-- [LGT 212.3, párrafo 3.º] Tampoco alcanza a las responsabilidades por el pago de deudas del art. 42.2. -/
def suspendeLasResponsabilidadesDel42_2 : Bool := false

/-- [LGT 212.1] Competencia para conocer de los recursos acumulados. -/
inductive Competencia212 where
  /-- El órgano que conoce de la impugnación contra la deuda tributaria. -/
  | elDeLaDeuda
  /-- El órgano que conoce de la impugnación contra la sanción. -/
  | elDeLaSancion
  deriving Repr, DecidableEq

/-- [LGT 212.1] Si se impugnan a la vez la sanción y la deuda, se acumulan y conoce el competente para la
deuda. -/
def competencia212 (r : Recurso212) : Competencia212 :=
  if r.impugnaTambienLaDeuda then .elDeLaDeuda else .elDeLaSancion

/-- [LGT 212.2] Se puede recurrir la sanción sin perder la reducción por conformidad del art. 188.1.b)
siempre que no se impugne la regularización. -/
def conservaLaReduccionPorConformidad (r : Recurso212) : Bool := !r.impugnaLaRegularizacion

/-- [LGT 212.2] Las sanciones que derivan de actas con acuerdo no pueden impugnarse en vía administrativa. -/
def impugnableEnViaAdministrativa (r : Recurso212) : Bool := !r.derivaDeActaConAcuerdo

/-- [LGT 212.2] Recurrir solo la sanción conserva la reducción por conformidad. -/
theorem se_recurre_la_sancion_sin_perder_la_reduccion :
    conservaLaReduccionPorConformidad {} = true := by
  decide

/-- [LGT 212.2] Impugnar la regularización hace perder la reducción por conformidad. -/
theorem impugnar_la_regularizacion_cuesta_la_reduccion :
    conservaLaReduccionPorConformidad { impugnaLaRegularizacion := true } = false := by
  decide

/-- [LGT 212.2] La sanción de un acta con acuerdo no se impugna en vía administrativa; la demás sí. -/
theorem el_acta_con_acuerdo_no_se_impugna_en_via_administrativa :
    impugnableEnViaAdministrativa { derivaDeActaConAcuerdo := true } = false ∧
      impugnableEnViaAdministrativa {} = true := by
  decide

/-- [LGT 212.1] Impugnada también la deuda, conoce el órgano competente para la deuda. -/
theorem la_deuda_atrae_la_competencia :
    competencia212 { impugnaTambienLaDeuda := true } = .elDeLaDeuda ∧
      competencia212 {} = .elDeLaSancion := by
  decide

/-- [LGT 212.3, párrafo 2.º] La deuda derivada nunca se suspende por este precepto. -/
theorem la_deuda_derivada_no_se_suspende : suspendeLaDeudaDerivada = false := by
  decide

/-- [LGT 212.3, párrafo 3.º] Las responsabilidades del art. 42.2 no se suspenden por este precepto. -/
theorem las_responsabilidades_del_42_2_no_se_suspenden :
    suspendeLasResponsabilidadesDel42_2 = false := by
  decide

/-- [LGT 212.3] La suspensión dura hasta la firmeza en vía administrativa: fuera de plazo no hay
suspensión aunque se recurra. -/
theorem la_suspension_no_cubre_el_recurso_extemporaneo :
    (efectosSuspension212 { enTiempoYForma := false, impugnaTambienLaDeuda := true }).suspensionAutomatica =
      false := by
  decide

end LeyEspanola.LGT.SancionesTipificacionYProcedimiento
