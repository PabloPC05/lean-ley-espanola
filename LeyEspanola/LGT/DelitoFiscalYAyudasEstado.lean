import LeyEspanola.LGT.Tipos

/-!
# Títulos VI y VII de la Ley General Tributaria: delito contra la Hacienda pública y recuperación de
ayudas de Estado (arts. 250 a 271)

Formaliza los títulos VI y VII de la Ley 58/2003, de 17 de diciembre, General Tributaria, sobre el
texto consolidado oficial del BOE (`BOE-A-2003-23186`, última actualización 25/11/2026), ambos
añadidos por el artículo único 59 y 60 de la Ley 34/2015, de 21 de septiembre.

Se formaliza:

* **Título VI, art. 250.** Con indicios de delito se continúa la tramitación con las normas generales,
  sin perjuicio del pase del tanto de culpa o de la remisión al Ministerio Fiscal y con sujeción a
  este título ([LGT 250.1]); salvo las excepciones del art. 251, procede dictar liquidación separando
  en liquidaciones diferentes los elementos vinculados y los no vinculados ([LGT 250.1]); la
  liquidación vinculada se ajusta a este título y la Administración se abstiene de iniciar o
  continuar el procedimiento sancionador por los mismos hechos, que se entiende concluido al pasar el
  tanto de culpa, con prohibición de sanción administrativa si hay sentencia condenatoria y con
  reanudación sancionadora si no se aprecia delito ([LGT 250.2]); la liquidación de los elementos no
  vinculados sigue el procedimiento ordinario del capítulo IV del título III y se revisa por el
  título V ([LGT 250.3]).
* **Art. 251.** Las tres excepciones a la práctica de la liquidación —riesgo de prescripción del
  delito del art. 131 del Código Penal ([LGT 251.1.a]), imposibilidad de determinar el importe o de
  atribuirlo a un obligado concreto ([LGT 251.1.b]) y perjuicio para la investigación o comprobación
  de la defraudación ([LGT 251.1.c])—, el acuerdo motivado que se traslada con la denuncia y la
  supresión del trámite de audiencia ([LGT 251.1]); la suspensión del procedimiento administrativo
  hasta la sentencia firme, el sobreseimiento, el archivo o la devolución del expediente por el
  Ministerio Fiscal, con la conclusión del procedimiento sancionador, la interrupción de la
  prescripción de los arts. 68.1 y 189.3, la prohibición de sanción tras condena y la inexistencia de
  las actuaciones realizadas durante la suspensión ([LGT 251.2]); y la reanudación, cuando no se
  aprecia delito, en el periodo que reste del art. 150.1 o en seis meses si es superior, con reinicio
  del cómputo de la prescripción ([LGT 251.3]).
* **Art. 252.** La regularización voluntaria que impide el pase del tanto de culpa: completo
  reconocimiento y pago de la deuda del art. 58 antes de la notificación de inicio de actuaciones o,
  si no las hubo, antes de la querella o denuncia o del conocimiento formal de las diligencias
  ([LGT 252]), con el alcance de la deuda integrada por cuota, intereses de demora y recargos, su
  aplicación aunque el derecho a determinar la deuda esté prescrito y la comprobación de la
  regularización incluso en periodos prescritos ([LGT 252]).
* **Art. 253.** La propuesta de liquidación vinculada a delito con hechos y fundamentos, el trámite de
  audiencia de 15 días naturales desde el día siguiente a la notificación, la autorización del órgano
  competente para denunciar, la advertencia de que el periodo voluntario solo empieza con la admisión
  de la denuncia o querella y la ineficacia extintiva de los defectos procedimentales
  ([LGT 253.1]); la retroacción por inadmisión de la denuncia o querella, con nueva acta, plazo
  restante o seis meses e intereses de demora ([LGT 253.2]); y la doble liquidación cuando conviven
  elementos dolosos y no dolosos, con las reglas de cuantificación de las letras a) y b) y la opción
  de cálculo proporcional ([LGT 253.3], [LGT 253.3.a], [LGT 253.3.b]).
* **Art. 254.** La irrecurribilidad en vía administrativa de la liquidación vinculada, el ajuste al
  proceso penal y la ineficacia de los defectos procedimentales ([LGT 254.1]) frente a la
  recurribilidad ordinaria de la liquidación de los elementos no vinculados ([LGT 254.2]).
* **Art. 255.** La no paralización de la recaudación por el proceso penal salvo suspensión judicial,
  el régimen general del capítulo V del título III con las especialidades de este título y la apertura
  del periodo voluntario tras la admisión de la denuncia o querella ([LGT 255]).
* **Art. 256.** Los únicos motivos de oposición frente a los actos de recaudación, tasados en los
  arts. 167.3, 170.3 y 172.1 segundo párrafo, y su revisión por el título V ([LGT 256]).
* **Art. 257.** El ajuste de la liquidación a lo que se determine en el proceso penal ([LGT 257.1]):
  sin modificación con cuota idéntica, con la liquidación de los intereses de demora y recargos que
  correspondan y el traslado del acuerdo de modificación al Tribunal competente para la ejecución, al
  obligado al pago y a las demás partes personadas; modificación con cuota distinta, devolución si la
  cuota penal es inferior y subsistencia de los actos de recaudación ([LGT 257.2.a]); anulación por
  inexistencia de la obligación tributaria apreciada finalmente en resolución firme ([LGT 257.2.b]); y
  retroacción por resolución firme sin delito por otra causa, con la nueva liquidación sujeta al título
  V y hechos probados no impugnables, intereses de demora y prescripción del art. 68.7 ([LGT 257.2.c]).
* **Art. 258.** Los responsables solidarios por ser causantes o colaboradores activos imputados o
  condenados, con la incorporación formal de datos antes de la propuesta de resolución ([LGT 258.1]),
  la aplicación del art. 42.2 ([LGT 258.2]), la impugnación limitada al alcance global
  ([LGT 258.3]), la anulación por sobreseimiento o absolución ([LGT 258.4]), la extensión de la
  interrupción de la prescripción ([LGT 258.5]), la competencia del órgano de recaudación
  ([LGT 258.6]) y la suspensión del plazo entre la denuncia y la imputación formal ([LGT 258.7]).
* **Art. 259.** Las especialidades de la deuda aduanera: abstención solo por las letras b) y c) del
  art. 251.1 ([LGT 259.2]), plazos de cinco o diez años y de tres años con sus momentos de cómputo
  ([LGT 259.3.a], [LGT 259.3.b]), inaplicación de los arts. 251 y 253 en el supuesto de la letra b)
  ([LGT 259.4]), remisión previa del tanto de culpa, reanudación con la incoación sin secreto,
  periodo voluntario con suspensión mediante garantía y régimen de la inadmisión ([LGT 259.5.a],
  [LGT 259.5.b], [LGT 259.5.c], [LGT 259.5.d]) y la remisión del art. 259.6.
* **Título VII, arts. 260 y 261.** La competencia de la Administración Tributaria y la consideración
  de la recuperación como aplicación de los tributos ([LGT 260.1], [LGT 260.2]), la extensión a todo
  supuesto de reintegro exigido por el Derecho de la Unión Europea ([LGT 260.3]) y la prohibición de
  disfrutar de beneficios fiscales mientras no se reembolse la ayuda ([LGT 260.4]); los dos
  procedimientos de ejecución y el recurso al procedimiento de inspección con separación de
  liquidaciones ([LGT 261.1], [LGT 261.2]).
* **Art. 262.** La prescripción especial de diez años ([LGT 262.1]), su día inicial ([LGT 262.2]),
  las tres causas de interrupción ([LGT 262.3.a], [LGT 262.3.b], [LGT 262.3.c]) y la suspensión
  mientras la decisión se discute ante el Tribunal de Justicia de la Unión Europea ([LGT 262.4]).
* **Arts. 263 y 264.** La modificación de la resolución o liquidación previa aunque sea firme
  ([LGT 263.1]), los intereses de demora según la normativa de la Unión Europea ([LGT 263.2]), los
  recursos contra el acto de ejecución y la suspensión solo mediante depósito de dinero en la Caja
  General de Depósitos ([LGT 264]).
* **Arts. 265 a 268.** El alcance limitado a los elementos afectados ([LGT 265.1]), las cuatro
  actuaciones admitidas ([LGT 265.2.a], [LGT 265.2.b], [LGT 265.2.c], [LGT 265.2.d]), su realización
  fuera de las oficinas y su falta de efecto preclusivo ([LGT 265.3], [LGT 265.4]); el inicio de
  oficio y sus dos formas de comunicación ([LGT 266.1], [LGT 266.2]); la documentación, la
  colaboración y el trámite de alegaciones de diez días ([LGT 267.1], [LGT 267.2], [LGT 267.3]); y la
  terminación, el contenido mínimo de la resolución, la no caducidad por incumplimiento del plazo del
  art. 104 y la retroacción de tres meses ([LGT 268.1.a], [LGT 268.1.b], [LGT 268.2], [LGT 268.3]).
* **Arts. 269 a 271.** El procedimiento de recuperación en otros supuestos y las facultades del
  art. 162 ([LGT 269.1], [LGT 269.2]); el inicio de oficio con propuesta de resolución y diez días de
  alegaciones ([LGT 270]); y la terminación en cuatro meses —o en el plazo que fije la decisión—, el
  contenido de la resolución y la retroacción de dos meses ([LGT 271.1], [LGT 271.2.a],
  [LGT 271.2.b], [LGT 271.2.c], [LGT 271.3]).

Simplificaciones:

* Los importes van en céntimos de euro y operan en aritmética entera exacta (`Centimos`, `Saldo`), como
  el resto de `LeyEspanola/LGT/`; no se modela el redondeo al céntimo.
  Caso: una liquidación vinculada de 12.000 € declarados, 5.000 € dolosos, 2.000 € de ajustes a favor
  y 10.000 € ya ingresados da 5.000 € en el modelo; con redondeo al céntimo la cifra sería la misma,
  porque todos los operandos son enteros de euro.
  Fuente: art. 253.3.a) LGT (BOE-A-2003-23186): «se restarán los ajustes a favor del obligado
  tributario ..., así como las partidas a compensar o deducir en la base o en la cuota».
* Los plazos en días se cuentan como días naturales —así lo dice el art. 253.1— y se computan desde el
  día siguiente a la notificación con una suma de días, sin calendario de inhábiles ni de festivos.
  Caso: notificada la propuesta el 1 de marzo, el plazo de 15 días vence el 16 de marzo; con cómputo
  de días hábiles y un festivo intermedio vencería más tarde.
  Fuente: art. 253.1 LGT (BOE-A-2003-23186): «en el plazo de 15 días naturales, contados a partir del
  siguiente al de notificación de la propuesta».
* Los plazos en meses se cuentan como meses completos; el plazo máximo del procedimiento del
  capítulo II (arts. 265 a 268) no lo fija el título VII y se toma el máximo de seis meses del
  art. 104.1.
  Caso: una resolución del procedimiento de regularización notificada a los siete meses del inicio
  incumple el plazo, pero no provoca la caducidad; una del procedimiento de otros supuestos notificada
  a los cinco meses ya lo incumple, porque su plazo es de cuatro.
  Fuente: art. 104.1 LGT (BOE-A-2003-23186): «sin que pueda exceder de seis meses ... Cuando las
  normas reguladoras de los procedimientos no fijen plazo máximo, éste será de seis meses», y art.
  271.1 LGT: «en el plazo de cuatro meses desde la fecha de notificación ... del inicio del
  procedimiento».
* El proceso penal se recibe como dato (`ResolucionJudicialPenal`): el modelo no reconstruye la
  tipicidad del art. 305 del Código Penal ni la cuantía de la defraudación, solo aplica las
  consecuencias que el art. 257.2 anuda a cada resultado.
  Caso: sentencia condenatoria con cuota defraudada de 90.000 € frente a una liquidación de 100.000 €:
  procede modificar la liquidación y devolver 10.000 €; con cuota idéntica no hay modificación.
  Fuente: art. 257.2.a) LGT (BOE-A-2003-23186): «Si la cuantía defraudada que se determinara en el
  proceso penal difiriera, en más o en menos, de la fijada en vía administrativa, la liquidación ...
  deberá modificarse».
* Los intereses de demora no se calculan: se registra a qué normativa remite cada precepto, porque el
  art. 263.2 remite en bloque al Derecho de la Unión Europea y el art. 257.2.a) a la normativa
  tributaria general.
  Caso: la resolución de recuperación que gira intereses conforme al art. 263.2 no aplica el interés
  del art. 26 LGT, sino el que fije la normativa de la Unión Europea.
  Fuente: art. 263.2 LGT (BOE-A-2003-23186): «Los intereses de demora se regirán por lo dispuesto en
  la normativa de la Unión Europea».
* El plazo de «5 o diez años» del art. 259.3.a) se modela como parámetro (`agravado`), porque el texto
  remite a los plazos de prescripción del delito contra la Hacienda de la Unión Europea.
  Caso: si el delito aduanero prescribe a los cinco años, la liquidación de la deuda aduanera debe
  practicarse y notificarse dentro de esos cinco años desde el nacimiento de la deuda; si prescribe a
  los diez, dentro de diez.
  Fuente: art. 259.3.a) LGT (BOE-A-2003-23186): «en los plazos de 5 o diez años previstos para la
  prescripción del delito contra la Hacienda de la Unión Europea».

Interpretaciones:

* El art. 253.3.a) hace entrar «los elementos que hayan sido objeto de declaración» y después ordena
  descontar «la cuota a ingresar» de la declaración: la bifurcación entre leer los elementos
  declarados por su cuota bruta y descontar la cuota (lectura literal, adoptada) o leerlos ya por la
  cuota a ingresar está en `Criterios.elementosDeclaradosBrutos`.
  Caso: elementos declarados con cuota bruta de 12.000 €, cuota a ingresar de 10.000 € tras 2.000 € de
  deducciones y 5.000 € de elementos dolosos: con la lectura literal la propuesta vinculada es
  7.000 €; con la alternativa, 17.000 €, que vuelve a exigir 10.000 € ya ingresados.
  Fuente: art. 253.3.a) LGT (BOE-A-2003-23186): «La propuesta de liquidación vinculada a delito
  comprenderá los elementos que hayan sido objeto de declaración, en su caso, a los que se sumarán
  todos aquellos elementos en los que se aprecie dolo ... Si la declaración presentada hubiera
  determinado una cuota a ingresar, ésta se descontará para el cálculo de esta propuesta de
  liquidación».
* El art. 262.2 fija el día inicial en el momento en que «la aplicación de la ayuda de Estado ... hubiese
  surtido efectos jurídicos»: la bifurcación entre contar desde los efectos de la ayuda en la
  obligación tributaria (lectura literal, adoptada) o desde la notificación de la decisión de
  recuperación está en `Criterios.diesAQuoDesdeLaAplicacion`.
  Caso: ayuda aplicada en la autoliquidación de 2010 y decisión de recuperación notificada en 2019:
  con la lectura literal el plazo de diez años vence en 2021; con la alternativa, en 2029.
  Fuente: art. 262.2 LGT (BOE-A-2003-23186) y Reglamento (UE) 2015/1589 del Consejo, de 13 de julio,
  art. 17.2, que computa los diez años «desde la concesión de la ayuda».
* El art. 250.2, último párrafo, ordena iniciar el procedimiento sancionador «cuando proceda» de no
  apreciarse delito: se lee referido a la ausencia de hecho sancionable, de modo que la inexistencia de
  la obligación tributaria no abre procedimiento sancionador.
  Caso: una sentencia absuelve porque la operación no estaba sujeta al tributo: con esta lectura no se
  abre procedimiento sancionador; sin ella se abriría para sancionar una falta de ingreso que el propio
  proceso penal ha declarado inexistente.
  Fuente: art. 250.2 LGT (BOE-A-2003-23186): «De no haberse apreciado la existencia de delito, la
  Administración Tributaria iniciará, cuando proceda, el procedimiento sancionador administrativo», con
  el art. 257.2.b) LGT, que anula la liquidación y ordena la devolución por inexistencia de la
  obligación tributaria.
* El art. 250.2 ordena abstenerse del procedimiento sancionador «correspondiente a estos mismos hechos»,
  es decir, a los vinculados con el posible delito: la bifurcación entre limitar la abstención a los
  hechos vinculados (lectura literal, adoptada) o extenderla a toda la obligación está en
  `Criterios.abstencionSancionadoraSoloHechosVinculados`.
  Caso: la inspección aprecia 100.000 € defraudados con dolo y 5.000 € de regularización sin dolo: con
  la lectura literal se sancionan los 5.000 € no vinculados y no los 100.000 €; con la alternativa no
  se sanciona nada.
  Fuente: art. 250.2 LGT (BOE-A-2003-23186): «la Administración se abstendrá de iniciar o, en su caso,
  continuar, el procedimiento sancionador correspondiente a estos mismos hechos», en relación con el
  art. 250.3, que somete los elementos no vinculados al procedimiento ordinario y al régimen de
  revisión del título V.
* El art. 257.2.b) anuda la anulación de la liquidación a que en el proceso penal «no se apreciara
  finalmente la existencia de delito por inexistencia de la obligación tributaria». Interpretación:
  «finalmente» se lee como resolución firme, de modo que la liquidación solo se anula cuando la
  inexistencia consta en resolución firme y, mientras esta no lo sea, el ajuste queda pendiente
  (`ResolucionJudicialPenal.ajuste`).
  Caso: una sentencia absolutoria por inexistencia de la obligación tributaria recurrida en apelación no
  anula todavía la liquidación ni abre la devolución de ingresos; firme la sentencia, la liquidación se
  anula y se devuelve lo ingresado.
  Fuente: art. 257.2.b) LGT (BOE-A-2003-23186): «Si en el proceso penal no se apreciara finalmente la
  existencia de delito por inexistencia de la obligación tributaria», en relación con el art. 257.2.c,
  que exige expresamente «resolución firme» para la retroacción.

Criterios:

* Tres bifurcaciones del texto quedan parametrizadas en `Criterios` (elementos declarados brutos o
  netos del art. 253.3.a), día inicial de la prescripción del art. 262.2 y alcance de la abstención
  sancionadora del art. 250.2), cada una con su caso y su fuente en el docstring del campo.

No formalizado:

* [LGT 251.1] no formalizado en parte: el acuerdo motivado que se traslada con la denuncia o querella se
  modela por sus tres requisitos (`AcuerdoDeNoLiquidar`), pero la suficiencia de la motivación es un juicio
  de valor que el modelo no comprueba.
* [LGT 258.7] no formalizado en parte: la remisión del segundo párrafo al art. 81.6.e) para las medidas
  cautelares del procedimiento de responsabilidad es una remisión en blanco al régimen de las medidas
  cautelares; aquí solo se registra que se aplica (`aplicaArt816e2587`).
* [LGT 259.5.c] no formalizado en parte: la «dispensa total o parcial» de la garantía exige justificar
  la imposibilidad de aportarla y el perjuicio de difícil o imposible reparación; se modela la
  solicitud y la garantía, no el juicio de dispensa.
* [LGT 260.1] no formalizado en parte: el órgano concreto lo determinan «las normas de organización
  específica de la Administración Tributaria»; se formaliza la atribución a la Administración
  Tributaria, no el reparto interno.
* [LGT 265.2.c] no formalizado en parte: el «examen de los registros y demás documentos» comprende la
  contabilidad mercantil y las facturas; se formaliza la actuación, no el alcance de cada examen.
-/

namespace LeyEspanola.LGT.DelitoFiscalYAyudasEstado

open LeyEspanola.LGT

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 253.3.a): «los elementos que hayan sido objeto de declaración» entran por su cuota bruta y
  después se descuenta la cuota a ingresar de la declaración (`true`, lectura literal adoptada), o
  entran ya por la cuota a ingresar y no se descuenta nada más (`false`).
  Caso: cuota bruta de los elementos declarados 12.000 €, cuota a ingresar 10.000 €, elementos dolosos
  5.000 €: con `true` la propuesta vinculada es 7.000 €; con `false`, 17.000 €.
  Fuente: art. 253.3.a) LGT (BOE-A-2003-23186): «comprenderá los elementos que hayan sido objeto de
  declaración ... Si la declaración presentada hubiera determinado una cuota a ingresar, ésta se
  descontará para el cálculo de esta propuesta de liquidación». -/
  elementosDeclaradosBrutos : Bool := true
  /-- Art. 262.2: el plazo de diez años se cuenta desde el día siguiente a aquel en que la aplicación de
  la ayuda surtió efectos jurídicos en la obligación tributaria (`true`, lectura literal adoptada), o
  desde la notificación de la decisión de recuperación (`false`).
  Caso: ayuda aplicada en 2010 y decisión notificada en 2019: con `true` el plazo vence en 2021 y la
  recuperación de 2019 es posible por dos años; con `false`, vence en 2029.
  Fuente: art. 262.2 LGT (BOE-A-2003-23186): «desde el día siguiente a aquel en que la aplicación de la
  ayuda de Estado en cumplimiento de la obligación tributaria objeto de regularización hubiese surtido
  efectos jurídicos conforme a la normativa tributaria»; Reglamento (UE) 2015/1589, art. 17.2, computa
  los diez años desde la concesión de la ayuda. -/
  diesAQuoDesdeLaAplicacion : Bool := true
  /-- Art. 250.2: la abstención del procedimiento sancionador alcanza solo a los hechos vinculados con
  el posible delito (`true`, lectura literal adoptada), o a todos los hechos comprobados (`false`).
  Caso: 100.000 € defraudados con dolo y 5.000 € regularizados sin dolo: con `true` se sancionan los
  5.000 € y no los 100.000 €; con `false`, nada.
  Fuente: art. 250.2 LGT (BOE-A-2003-23186): «el procedimiento sancionador correspondiente a estos
  mismos hechos», en relación con el art. 250.3, que remite los elementos no vinculados al
  procedimiento ordinario y al régimen de revisión del título V. -/
  abstencionSancionadoraSoloHechosVinculados : Bool := true

/-! ## Utilidades de cómputo -/

/-- Máximo de dos plazos expresados en la misma unidad. -/
def maxPlazos (a b : Nat) : Nat := max a b

theorem maxPlazos_ge_izquierda (a b : Nat) : a ≤ maxPlazos a b := Nat.le_max_left a b

theorem maxPlazos_ge_derecha (a b : Nat) : b ≤ maxPlazos a b := Nat.le_max_right a b

/-- Día en que vence un plazo de `n` días contados desde el día siguiente al de la notificación
practicada el día `d`. -/
def vencimiento (d n : Nat) : Nat := d + n

/-- `true` si la actuación del día `dia` está dentro del plazo de `n` días notificado el día `d`. -/
def dentroDePlazo (d : Nat) (dia : Nat) (n : Nat) : Bool := dia ≤ vencimiento d n

theorem dentroDePlazo_ultimoDia (d n : Nat) : dentroDePlazo d (vencimiento d n) n = true := by
  unfold dentroDePlazo
  exact decide_eq_true (Nat.le_refl _)

theorem fueraDePlazo_alDiaSiguiente (d n : Nat) : dentroDePlazo d (vencimiento d n + 1) n = false := by
  unfold dentroDePlazo vencimiento
  have h : ¬ (d + n + 1 ≤ d + n) := Nat.not_succ_le_self (d + n)
  exact decide_eq_false h

/-! ## Título VI. Actuaciones y procedimientos de aplicación de los tributos en supuestos de delito
contra la Hacienda pública (arts. 250 a 259) -/

/-! ### Las excepciones a la liquidación y el alcance de la abstención (arts. 250.1, 251.1 y 259.2) -/

/-- [LGT 251.1] Causas por las que la Administración Tributaria se abstiene de practicar la liquidación
del art. 250.2. -/
inductive CausaAbstencion where
  /-- [LGT 251.1.a] La tramitación de la liquidación administrativa puede ocasionar la prescripción del
  delito con arreglo a los plazos del art. 131 del Código Penal. -/
  | riesgoPrescripcionDelito
  /-- [LGT 251.1.b] No puede determinarse con exactitud el importe de la liquidación o no ha sido
  posible atribuirla a un obligado tributario concreto. -/
  | importeNoDeterminable
  /-- [LGT 251.1.c] La liquidación administrativa puede perjudicar de cualquier forma la investigación o
  comprobación de la defraudación. -/
  | perjuicioInvestigacion
  deriving Repr, DecidableEq

/-- [LGT 251.1] Catálogo completo de las causas de abstención: las tres letras del art. 251.1. -/
def causasAbstencion2511 : List CausaAbstencion :=
  [.riesgoPrescripcionDelito, .importeNoDeterminable, .perjuicioInvestigacion]

/-- [LGT 259.2] En la deuda aduanera solo se abstiene la Administración por las causas de las letras b)
y c) del art. 251.1: el riesgo de prescripción del delito queda fuera. -/
def causasAbstencionAduanera2592 : List CausaAbstencion :=
  [.importeNoDeterminable, .perjuicioInvestigacion]

/-- [LGT 250.1] Circunstancias apreciadas por la Administración Tributaria tras la comprobación cuando
existen indicios de delito contra la Hacienda pública. -/
structure IndiciosDelito where
  /-- [LGT 251.1.a] La tramitación de la liquidación puede ocasionar la prescripción del delito. -/
  riesgoPrescripcionDelito : Bool := false
  /-- [LGT 251.1.b] No puede determinarse el importe o no puede atribuirse a un obligado concreto. -/
  importeNoDeterminable : Bool := false
  /-- [LGT 251.1.c] La liquidación puede perjudicar la investigación o comprobación de la defraudación.
  -/
  perjuicioInvestigacion : Bool := false
  /-- [LGT 259.1] [LGT 259.2] Los tributos regularizados integran la deuda aduanera de la normativa de
  la Unión Europea. -/
  deudaAduanera : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 251.1] [LGT 259.2] La Administración se abstiene de practicar la liquidación del art. 250.2
cuando concurre alguna causa del art. 251.1, salvo que se trate de deuda aduanera, en cuyo caso la
letra a) del art. 251.1 no opera y solo quedan las letras b) y c). -/
def IndiciosDelito.abstiene (i : IndiciosDelito) : Prop :=
  (i.riesgoPrescripcionDelito = true ∧ i.deudaAduanera = false) ∨
    i.importeNoDeterminable = true ∨ i.perjuicioInvestigacion = true

instance (i : IndiciosDelito) : Decidable i.abstiene := by
  unfold IndiciosDelito.abstiene; infer_instance

/-- [LGT 250.1] Salvo las excepciones del art. 251, procede dictar liquidación de los elementos de la
obligación tributaria objeto de comprobación. -/
def IndiciosDelito.procedeLiquidacion (i : IndiciosDelito) : Prop := ¬ i.abstiene

instance (i : IndiciosDelito) : Decidable i.procedeLiquidacion := by
  unfold IndiciosDelito.procedeLiquidacion; infer_instance

example : (⟨true, false, false, false⟩ : IndiciosDelito).abstiene := by decide
example : ¬ (⟨true, false, false, true⟩ : IndiciosDelito).abstiene := by decide
example : (⟨false, true, false, true⟩ : IndiciosDelito).abstiene := by decide
example : (⟨false, false, false, false⟩ : IndiciosDelito).procedeLiquidacion := by decide
example : ¬ (⟨false, true, false, false⟩ : IndiciosDelito).procedeLiquidacion := by decide

/-- [LGT 251.1] En los tributos no aduaneros el riesgo de prescripción del delito basta por sí solo para
abstenerse de liquidar. -/
theorem riesgo_de_prescripcion_basta (i : IndiciosDelito) (hnoAduanera : i.deudaAduanera = false)
    (hriesgo : i.riesgoPrescripcionDelito = true) : i.abstiene :=
  Or.inl ⟨hriesgo, hnoAduanera⟩

/-- [LGT 259.2] En la deuda aduanera el riesgo de prescripción del delito no permite abstenerse: la
Administración liquida y, si procede, remite antes el tanto de culpa ([LGT 259.5.a]). -/
theorem aduanera_nunca_se_abstiene_por_riesgo (i : IndiciosDelito)
    (haduanera : i.deudaAduanera = true) (hriesgo : i.riesgoPrescripcionDelito = true)
    (hb : i.importeNoDeterminable = false) (hc : i.perjuicioInvestigacion = false) : ¬ i.abstiene := by
  unfold IndiciosDelito.abstiene
  simp [haduanera, hriesgo, hb, hc]

/-- [LGT 251.1] Las tres causas del art. 251.1 están en el catálogo y ninguna otra lo está: la lista de
causas coincide con la de `causasAbstencion2511`. -/
theorem las_tres_causas_son_las_del_catalogo (c : CausaAbstencion) :
    (causasAbstencion2511.contains c = true) =
      (c = .riesgoPrescripcionDelito ∨ c = .importeNoDeterminable ∨ c = .perjuicioInvestigacion) := by
  cases c <;> decide

/-- [LGT 259.2] La causa de la letra a) del art. 251.1 queda fuera del catálogo aduanero: en la deuda
aduanera solo operan las letras b) y c). -/
theorem la_letra_a_no_opera_en_aduanas :
    causasAbstencionAduanera2592.contains .riesgoPrescripcionDelito = false := by decide

/-- [LGT 251.1] Acuerdo por el que la Administración decide no practicar la liquidación del art. 250.2: se
traslada junto al escrito de denuncia o querella y debe justificar la concurrencia de alguna de las causas
del art. 251.1. -/
structure AcuerdoDeNoLiquidar where
  /-- El acuerdo está motivado. -/
  motivado : Bool := false
  /-- El acuerdo justifica la concurrencia de alguna de las circunstancias determinantes de la decisión
  administrativa de no proceder a dictar liquidación. -/
  justificaLaCausa : Bool := false
  /-- El acuerdo se traslada junto al escrito de denuncia o querella presentado por la Administración
  Tributaria. -/
  seTrasladaConLaDenunciaOQuerella : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 251.1] El acuerdo de no liquidar es conforme si está motivado, justifica la causa del art. 251.1 y
se traslada junto al escrito de denuncia o querella. -/
def AcuerdoDeNoLiquidar.conforme (a : AcuerdoDeNoLiquidar) : Prop :=
  a.motivado = true ∧ a.justificaLaCausa = true ∧ a.seTrasladaConLaDenunciaOQuerella = true

instance (a : AcuerdoDeNoLiquidar) : Decidable a.conforme := by
  unfold AcuerdoDeNoLiquidar.conforme; infer_instance

example : (⟨true, true, true⟩ : AcuerdoDeNoLiquidar).conforme := by decide
example : ¬ (⟨false, true, true⟩ : AcuerdoDeNoLiquidar).conforme := by decide
example : ¬ (⟨true, true, false⟩ : AcuerdoDeNoLiquidar).conforme := by decide

/-- [LGT 251.1] La abstención de liquidar exige un acuerdo motivado que justifique la causa: sin motivación
no hay abstención válida. -/
theorem sin_motivacion_no_hay_abstencion_valida (a : AcuerdoDeNoLiquidar)
    (h : a.motivado = false) : ¬ a.conforme := by
  unfold AcuerdoDeNoLiquidar.conforme
  rintro ⟨hmotivado, _, _⟩
  rw [h] at hmotivado
  exact Bool.noConfusion hmotivado

/-- [LGT 251.1] El acuerdo conforme justifica la causa y acompaña al escrito de denuncia o querella. -/
theorem el_acuerdo_acompana_a_la_denuncia (a : AcuerdoDeNoLiquidar) (h : a.conforme) :
    a.justificaLaCausa = true ∧ a.seTrasladaConLaDenunciaOQuerella = true := ⟨h.2.1, h.2.2⟩

/-- [LGT 251.1] En los casos del art. 251.1 no se concede trámite de audiencia ni alegaciones al obligado
tributario: el trámite solo existe cuando la Administración liquida. -/
def tramiteDeAudiencia2511 (hayCausaDeAbstencion : Bool) : Bool := !hayCausaDeAbstencion

example : tramiteDeAudiencia2511 true = false := by decide
example : tramiteDeAudiencia2511 false = true := by decide

/-- [LGT 251.1] Con una causa de abstención no hay trámite de audiencia ni alegaciones. -/
theorem sin_audiencia_cuando_se_abstiene : tramiteDeAudiencia2511 true = false := rfl

/-- [LGT 251.1] Si no concurre causa de abstención, la Administración liquida con audiencia del obligado.
-/
theorem con_audiencia_cuando_no_se_abstiene (b : Bool) (h : b = false) :
    tramiteDeAudiencia2511 b = true := by
  unfold tramiteDeAudiencia2511
  rw [h]
  rfl

/-! ### Separación de elementos y régimen de cada liquidación (arts. 250.1, 250.2, 250.3 y 261.2) -/

/-- [LGT 250.2] [LGT 250.3] Las dos clases de liquidación que puede dictar la Administración cuando
aprecia indicios de delito contra la Hacienda pública. -/
inductive ClaseLiquidacion where
  /-- [LGT 250.2] Liquidación de los elementos vinculados con el posible delito, sujeta a este título.
  -/
  | vinculadaADelito
  /-- [LGT 250.3] Liquidación de los conceptos no vinculados, sujeta al procedimiento ordinario y al
  régimen de revisión del título V. -/
  | noVinculada
  deriving Repr, DecidableEq

/-- [LGT 250.1] Elementos de la obligación tributaria objeto de comprobación, separados según estén o no
vinculados con el posible delito. -/
structure ElementosComprobados where
  /-- Hay elementos vinculados con el posible delito. -/
  hayVinculados : Bool := false
  /-- Hay elementos no vinculados con el posible delito. -/
  hayNoVinculados : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 250.1] [LGT 261.2] Número de liquidaciones que procede dictar: una por cada clase de elemento
presente, separando en liquidaciones diferentes los vinculados y los no vinculados. -/
def ElementosComprobados.numeroLiquidaciones (e : ElementosComprobados) : Nat :=
  (if e.hayVinculados then 1 else 0) + (if e.hayNoVinculados then 1 else 0)

/-- [LGT 250.1] Con indicios y sin causa de abstención, el destino de cada elemento es una liquidación
distinta según su vinculación; con causa de abstención no se dicta liquidación alguna. -/
def IndiciosDelito.liquidacionDe (i : IndiciosDelito) (vinculado : Bool) : Option ClaseLiquidacion :=
  if i.abstiene then none
  else if vinculado then some .vinculadaADelito
  else some .noVinculada

/-- [LGT 250.1] Número de liquidaciones del art. 250.1: ninguna si concurre una causa de abstención del
art. 251.1 y, en otro caso, una por clase de elemento. -/
def IndiciosDelito.numeroLiquidaciones (i : IndiciosDelito) (e : ElementosComprobados) : Nat :=
  if i.abstiene then 0 else e.numeroLiquidaciones

example : ElementosComprobados.numeroLiquidaciones ⟨true, true⟩ = 2 := by decide
example : ElementosComprobados.numeroLiquidaciones ⟨true, false⟩ = 1 := by decide
example : ElementosComprobados.numeroLiquidaciones ⟨false, false⟩ = 0 := by decide
example : (IndiciosDelito.liquidacionDe ⟨false, false, false, false⟩ true) =
    some ClaseLiquidacion.vinculadaADelito := by decide
example : (IndiciosDelito.liquidacionDe ⟨false, false, false, false⟩ false) =
    some ClaseLiquidacion.noVinculada := by decide
example : (IndiciosDelito.liquidacionDe ⟨true, false, false, false⟩ true) = none := by decide

/-- [LGT 250.1] Con una causa de abstención del art. 251.1 no se dicta ninguna liquidación de los
elementos comprobados. -/
theorem con_abstencion_no_hay_liquidacion (i : IndiciosDelito) (e : ElementosComprobados)
    (h : i.abstiene) : i.numeroLiquidaciones e = 0 := by
  unfold IndiciosDelito.numeroLiquidaciones
  rw [ite_eq_left h]

/-- [LGT 250.1] Sin causa de abstención y con elementos de las dos clases, procede dictar dos
liquidaciones separadas. -/
theorem dos_liquidaciones_si_hay_vinculados_y_no_vinculados (i : IndiciosDelito)
    (h : ¬ i.abstiene) : i.numeroLiquidaciones ⟨true, true⟩ = 2 := by
  unfold IndiciosDelito.numeroLiquidaciones ElementosComprobados.numeroLiquidaciones
  rw [ite_eq_right h]
  rw [ite_eq_left rfl]

/-- [LGT 250.1] Con indicios y sin abstención, un elemento vinculado va a la liquidación vinculada a
delito. -/
theorem el_elemento_vinculado_va_a_la_liquidacion_vinculada (i : IndiciosDelito)
    (h : ¬ i.abstiene) : i.liquidacionDe true = some .vinculadaADelito := by
  unfold IndiciosDelito.liquidacionDe
  rw [ite_eq_right h]
  rfl

/-- [LGT 250.3] Con indicios y sin abstención, un elemento no vinculado va a la liquidación ordinaria.
-/
theorem el_elemento_no_vinculado_va_a_la_liquidacion_ordinaria (i : IndiciosDelito)
    (h : ¬ i.abstiene) : i.liquidacionDe false = some .noVinculada := by
  unfold IndiciosDelito.liquidacionDe
  rw [ite_eq_right h]
  rfl

/-- [LGT 250.1] El elemento vinculado y el no vinculado nunca comparten liquidación: en las dos
liquidaciones posibles la clase es distinta. -/
theorem nunca_comparten_liquidacion (i : IndiciosDelito) (h : ¬ i.abstiene) :
    i.liquidacionDe true ≠ i.liquidacionDe false := by
  rw [el_elemento_vinculado_va_a_la_liquidacion_vinculada i h,
    el_elemento_no_vinculado_va_a_la_liquidacion_ordinaria i h]
  decide

/-- [LGT 250.1] Tramitación con indicios de delito: se continúa con las normas generales, sin perjuicio
de pasar el tanto de culpa o de remitir el expediente al Ministerio Fiscal, y con sujeción a las reglas
de este título. -/
structure TramitacionConIndicios where
  /-- Se continúa la tramitación con arreglo a las normas generales de aplicación. -/
  normasGenerales : Bool := true
  /-- Se pasa el tanto de culpa a la jurisdicción competente. -/
  tantoDeCulpa : Bool := false
  /-- Se remite el expediente al Ministerio Fiscal. -/
  remisionAlMinisterioFiscal : Bool := false
  /-- Se aplican las reglas del título VI. -/
  reglasDelTituloVI : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 250.1] La tramitación con indicios se ajusta al art. 250.1 si sigue las normas generales y las
reglas de este título; el pase del tanto de culpa o la remisión al Ministerio Fiscal operan «sin
perjuicio» de aquella tramitación. -/
def TramitacionConIndicios.conforme (t : TramitacionConIndicios) : Prop :=
  t.normasGenerales = true ∧ t.reglasDelTituloVI = true

instance (t : TramitacionConIndicios) : Decidable t.conforme := by
  unfold TramitacionConIndicios.conforme; infer_instance

example : TramitacionConIndicios.conforme {} := by decide
example : ¬ (⟨false, false, false, true⟩ : TramitacionConIndicios).conforme := by decide

/-- [LGT 250.1] El pase del tanto de culpa no altera la conformidad de la tramitación: opera «sin
perjuicio» de ella. -/
theorem el_pase_del_tanto_no_altera_la_tramitacion (t : TramitacionConIndicios) (h : t.conforme) :
    ({ t with tantoDeCulpa := true }).conforme := by
  simpa [TramitacionConIndicios.conforme] using h

/-- [LGT 253.1] La liquidación vinculada a delito exige abrir la vía penal: pase del tanto de culpa o
remisión del expediente al Ministerio Fiscal. -/
def TramitacionConIndicios.viaPenalAbierta (t : TramitacionConIndicios) : Prop :=
  t.tantoDeCulpa = true ∨ t.remisionAlMinisterioFiscal = true

instance (t : TramitacionConIndicios) : Decidable t.viaPenalAbierta := by
  unfold TramitacionConIndicios.viaPenalAbierta; infer_instance

/-- [LGT 253.1] Dictada la liquidación vinculada, la Administración pasa el tanto de culpa o remite el
expediente al Ministerio Fiscal: la tramitación del art. 250.1 y la apertura de la vía penal son
requisitos conjuntos. -/
theorem tramitacion_y_via_penal_son_requisitos (t : TramitacionConIndicios) (h : t.conforme) :
    ({ t with tantoDeCulpa := true }).conforme ∧ ({ t with tantoDeCulpa := true }).viaPenalAbierta := by
  refine ⟨el_pase_del_tanto_no_altera_la_tramitacion t h, ?_⟩
  unfold TramitacionConIndicios.viaPenalAbierta
  exact Or.inl rfl

/-! ### Non bis in idem y procedimiento sancionador (art. 250.2) -/

/-- [LGT 250.2] [LGT 251.2] [LGT 257.2] Sentido de la resolución judicial penal sobre la liquidación
vinculada a delito. -/
inductive SentidoResolucionPenal where
  /-- [LGT 257.2.a] Sentencia condenatoria con una cuota defraudada idéntica a la liquidada. -/
  | condenaConCuotaIdentica
  /-- [LGT 257.2.a] Sentencia condenatoria con una cuota defraudada distinta, en más o en menos. -/
  | condenaConCuotaDistinta
  /-- [LGT 257.2.b] No se aprecia delito por inexistencia de la obligación tributaria. -/
  | noDelitoPorInexistenciaDeLaObligacion
  /-- [LGT 257.2.c] Resolución firme que no aprecia delito por motivo diferente a la inexistencia de la
  obligación tributaria. -/
  | noDelitoPorOtraCausa
  deriving Repr, DecidableEq

/-- [LGT 250.2] [LGT 251.2] Con sentencia condenatoria la Administración no puede imponer sanción
administrativa por los mismos hechos (*non bis in idem*); de no apreciarse delito inicia el
procedimiento sancionador conforme a los hechos probados, y con la inexistencia de la obligación
tributaria no hay nada que sancionar.
Interpretación: el «cuando proceda» del último párrafo del art. 250.2 se lee referido a la ausencia de
hecho sancionable: si el proceso penal no aprecia delito por inexistencia de la obligación tributaria,
no se abre procedimiento sancionador, porque la liquidación se anula y procede la devolución
([LGT 257.2.b]).
Caso: una sentencia absuelve porque la operación no estaba sujeta al tributo. Con esta lectura no se
abre procedimiento sancionador; con la lectura que aplica el último párrafo sin excepción se abriría para
sancionar la falta de ingreso que ya se ha declarado inexistente.
Fuente: art. 250.2 LGT (BOE-A-2003-23186): «De no haberse apreciado la existencia de delito, la
Administración Tributaria iniciará, cuando proceda, el procedimiento sancionador administrativo de
acuerdo con los hechos que los tribunales hubieran considerado probados», en relación con el art.
257.2.b) LGT, que anula la liquidación y ordena la devolución cuando no se aprecia delito por
inexistencia de la obligación tributaria. -/
def SentidoResolucionPenal.procedeSancionAdministrativa : SentidoResolucionPenal → Bool
  | .condenaConCuotaIdentica => false
  | .condenaConCuotaDistinta => false
  | .noDelitoPorInexistenciaDeLaObligacion => false
  | .noDelitoPorOtraCausa => true

example : SentidoResolucionPenal.procedeSancionAdministrativa .noDelitoPorOtraCausa = true := by decide
example : SentidoResolucionPenal.procedeSancionAdministrativa .condenaConCuotaDistinta = false := by decide

/-- [LGT 250.2] La sentencia condenatoria, sea cual sea la cuota que fije, impide la sanción
administrativa por los mismos hechos. -/
theorem la_condena_impide_la_sancion (s : SentidoResolucionPenal)
    (h : s = .condenaConCuotaIdentica ∨ s = .condenaConCuotaDistinta) :
    s.procedeSancionAdministrativa = false := by
  rcases h with h | h <;> rw [h] <;> rfl

/-- [LGT 250.2] Sin apreciación de delito procede la sanción administrativa conforme a los hechos
probados por los tribunales. -/
theorem sin_delito_procede_la_sancion :
    SentidoResolucionPenal.noDelitoPorOtraCausa.procedeSancionAdministrativa = true := rfl

/-- [LGT 250.2] [LGT 251.2] Situación del procedimiento sancionador iniciado antes de apreciarse los
indicios de delito. -/
inductive EstadoProcedimientoSancionador where
  /-- No se había iniciado procedimiento sancionador. -/
  | noIniciado
  /-- Se había iniciado y ya había concluido. -/
  | concluidoAntes
  /-- Se había iniciado y se entiende concluido al pasar el tanto de culpa o remitir el expediente. -/
  | concluidoAlPasarElTantoDeCulpa
  deriving Repr, DecidableEq

/-- [LGT 250.2] [LGT 251.2] Estado del procedimiento sancionador: si no se había iniciado no hay nada
que concluir; si estaba iniciado y no había concluido, su conclusión se entiende producida, en todo
caso, al pasar el tanto de culpa o remitir el expediente al Ministerio Fiscal. -/
def estadoProcedimientoSancionador (iniciado : Bool) (concluidoAntes : Bool) :
    EstadoProcedimientoSancionador :=
  if iniciado then
    (if concluidoAntes then .concluidoAntes else .concluidoAlPasarElTantoDeCulpa)
  else .noIniciado

example : estadoProcedimientoSancionador false false = .noIniciado := by decide
example : estadoProcedimientoSancionador true true = .concluidoAntes := by decide
example : estadoProcedimientoSancionador true false = .concluidoAlPasarElTantoDeCulpa := by decide

/-- [LGT 250.2] Iniciado y no concluido el procedimiento sancionador, se entiende concluido al pasar el
tanto de culpa. -/
theorem el_sancionador_iniciado_concluye_al_pasar_el_tanto :
    estadoProcedimientoSancionador true false = .concluidoAlPasarElTantoDeCulpa := by
  unfold estadoProcedimientoSancionador
  rw [ite_eq_left rfl, ite_eq_right (by decide)]

/-- [LGT 250.2] Hechos comprobados que pueden ser sancionados según el criterio adoptado: con la lectura
literal, los vinculados con el posible delito nunca se sancionan. -/
structure HechosComprobados where
  /-- Número de hechos vinculados con el posible delito. -/
  vinculados : Nat := 0
  /-- Número de hechos no vinculados con el posible delito. -/
  noVinculados : Nat := 0
  deriving Repr, DecidableEq

/-- [LGT 250.2] Hechos vinculados con el posible delito que quedan sujetos a sanción administrativa. -/
def HechosComprobados.sancionablesVinculados (c : Criterios) (h : HechosComprobados) : Nat :=
  if c.abstencionSancionadoraSoloHechosVinculados then 0 else h.vinculados

/-- [LGT 250.2] Hechos no vinculados que quedan sujetos a sanción administrativa: con la lectura literal
siguen el procedimiento ordinario del art. 250.3. -/
def HechosComprobados.sancionablesNoVinculados (_c : Criterios) (h : HechosComprobados) : Nat :=
  h.noVinculados

example : HechosComprobados.sancionablesVinculados {} ⟨3, 2⟩ = 0 := by decide
example : HechosComprobados.sancionablesNoVinculados {} ⟨3, 2⟩ = 2 := by decide

/-- [LGT 250.2] Con la lectura literal de la abstención sancionadora, los hechos vinculados con el
posible delito no son sancionables sea cual sea su número. -/
theorem los_hechos_vinculados_no_se_sancionan (c : Criterios) (h : HechosComprobados)
    (hc : c.abstencionSancionadoraSoloHechosVinculados = true) :
    h.sancionablesVinculados c = 0 := by
  unfold HechosComprobados.sancionablesVinculados
  rw [ite_eq_left hc]

/-- [LGT 250.2] Con la lectura alternativa, los hechos vinculados sí serían sancionables y la abstención
no tendría efecto cuantitativo. -/
theorem con_la_lectura_alternativa_si_se_sancionan (c : Criterios) (h : HechosComprobados)
    (hc : c.abstencionSancionadoraSoloHechosVinculados = false) :
    h.sancionablesVinculados c = h.vinculados := by
  unfold HechosComprobados.sancionablesVinculados
  rw [ite_eq_right (by rw [hc]; exact fun hh => Bool.noConfusion hh)]

/-! ### Suspensión del procedimiento y valor de las actuaciones (art. 251.2) -/

/-- [LGT 251.2] Hecho que levanta la suspensión del procedimiento administrativo. -/
inductive HechoQueLevantaSuspension where
  /-- La autoridad judicial dicta sentencia firme. -/
  | sentenciaFirme
  /-- Tiene lugar el sobreseimiento o el archivo de las actuaciones. -/
  | sobreseimientoOArchivo
  /-- Se produce la devolución del expediente por el Ministerio Fiscal. -/
  | devolucionDelExpediente
  deriving Repr, DecidableEq

/-- [LGT 251.2] Situación del procedimiento administrativo cuando la Administración se ha abstenido de
liquidar por alguna causa del art. 251.1. -/
structure Suspension2512 where
  /-- Se apreció alguna causa de abstención del art. 251.1. -/
  causaApreciada : Bool := false
  /-- Hecho que levanta la suspensión, si ya se ha producido. -/
  hechoQueLevanta : Option HechoQueLevantaSuspension := none
  deriving Repr, DecidableEq

/-- [LGT 251.2] El procedimiento queda suspendido mientras la autoridad judicial no dicte sentencia
firme, tenga lugar el sobreseimiento o el archivo o se produzca la devolución del expediente por el
Ministerio Fiscal. -/
def Suspension2512.suspendido (s : Suspension2512) : Prop :=
  s.causaApreciada = true ∧ s.hechoQueLevanta = none

instance (s : Suspension2512) : Decidable s.suspendido := by
  unfold Suspension2512.suspendido; infer_instance

example : (⟨true, none⟩ : Suspension2512).suspendido := by decide
example : ¬ (⟨true, some .sentenciaFirme⟩ : Suspension2512).suspendido := by decide
example : ¬ (⟨false, none⟩ : Suspension2512).suspendido := by decide

/-- [LGT 251.2] Producido el hecho que levanta la suspensión, el procedimiento deja de estar suspendido.
-/
theorem la_suspension_cesa_con_el_hecho (s : Suspension2512)
    (h : s.hechoQueLevanta ≠ none) : ¬ s.suspendido := by
  unfold Suspension2512.suspendido
  rintro ⟨_, hnone⟩
  exact h hnone

/-- [LGT 251.2] Sin causa apreciada del art. 251.1 no hay suspensión: el procedimiento sigue su curso. -/
theorem sin_causa_no_hay_suspension (s : Suspension2512) (h : s.causaApreciada = false) :
    ¬ s.suspendido := by
  unfold Suspension2512.suspendido
  rintro ⟨hapreciada, _⟩
  rw [h] at hapreciada
  exact Bool.noConfusion hapreciada

/-- [LGT 251.2] Valor de las actuaciones de comprobación e investigación realizadas durante la
suspensión respecto de los hechos denunciados. -/
inductive ValorActuacion where
  /-- La actuación vale. -/
  | valida
  /-- La actuación se tiene por inexistente. -/
  | inexistente
  deriving Repr, DecidableEq

/-- [LGT 251.2] Las actuaciones realizadas durante la suspensión respecto de los hechos denunciados se
tienen por inexistentes; las que no versan sobre esos hechos valen. -/
def valorActuacion (s : Suspension2512) (sobreHechosDenunciados : Bool) : ValorActuacion :=
  if s.suspendido ∧ sobreHechosDenunciados = true then .inexistente else .valida

example : valorActuacion ⟨true, none⟩ true = .inexistente := by decide
example : valorActuacion ⟨true, none⟩ false = .valida := by decide
example : valorActuacion ⟨true, some .sobreseimientoOArchivo⟩ true = .valida := by decide

/-- [LGT 251.2] Durante la suspensión, toda actuación sobre los hechos denunciados carece de valor. -/
theorem actuacion_sobre_hechos_denunciados_inexistente (s : Suspension2512)
    (h : s.suspendido) : valorActuacion s true = .inexistente := by
  unfold valorActuacion
  rw [ite_eq_left]
  exact ⟨h, rfl⟩

/-- [LGT 251.2] Fuera de la suspensión la actuación vale, aunque verse sobre los hechos denunciados: la
inexistencia es un efecto de la suspensión, no de la materia. -/
theorem sin_suspension_la_actuacion_vale (s : Suspension2512) (h : ¬ s.suspendido) :
    valorActuacion s true = .valida := by
  unfold valorActuacion
  rw [ite_eq_right]
  rintro ⟨hsuspendido, _⟩
  exact h hsuspendido

/-- [LGT 251.2] Las actuaciones sobre hechos distintos de los denunciados no se tienen por inexistentes.
-/
theorem actuacion_sobre_otros_hechos_valida (s : Suspension2512) :
    valorActuacion s false = .valida := by
  unfold valorActuacion
  rw [ite_eq_right]
  simp

/-- [LGT 251.2] [LGT 253.1] El pase del tanto de culpa o la remisión del expediente interrumpe los
plazos de prescripción del derecho a determinar la deuda y a imponer la sanción (arts. 68.1 y 189.3).
-/
def interrumpeLaPrescripcion2512 (t : TramitacionConIndicios) : Bool :=
  t.tantoDeCulpa || t.remisionAlMinisterioFiscal

/-- [LGT 251.2] Abierta la vía penal, la prescripción del derecho a determinar la deuda y a imponer la
sanción queda interrumpida. -/
theorem la_via_penal_interrumpe_la_prescripcion (t : TramitacionConIndicios) (h : t.viaPenalAbierta) :
    interrumpeLaPrescripcion2512 t = true := by
  unfold TramitacionConIndicios.viaPenalAbierta at h
  unfold interrumpeLaPrescripcion2512
  rcases h with h | h <;> simp [h]

/-! ### Reanudación cuando no se aprecia delito (art. 251.3) -/

/-- [LGT 251.3] [LGT 253.2] [LGT 257.2.c] Plazo para continuar las actuaciones cuando no se aprecia
delito: el periodo que reste del art. 150.1 o seis meses si este último fuese superior. -/
def plazoRestanteOSeisMeses (restante : Nat) : Nat := maxPlazos restante 6

/-- [LGT 251.3] Al no apreciarse delito, la Administración inicia o continúa sus actuaciones en el
periodo que reste del art. 150.1 o en seis meses si es superior; apreciado el delito, no hay
reanudación por esta vía. -/
def plazoDeReanudacion2513 (noSeApreciaDelito : Prop) [Decidable noSeApreciaDelito]
    (restante : Nat) : Nat :=
  if noSeApreciaDelito then plazoRestanteOSeisMeses restante else 0

example : plazoRestanteOSeisMeses 3 = 6 := by decide
example : plazoRestanteOSeisMeses 9 = 9 := by decide
example : plazoDeReanudacion2513 True 3 = 6 := by decide
example : plazoDeReanudacion2513 False 9 = 0 := by decide

/-- [LGT 251.3] El plazo de reanudación nunca baja de seis meses. -/
theorem plazo_de_reanudacion_minimo (restante : Nat) : 6 ≤ plazoRestanteOSeisMeses restante :=
  maxPlazos_ge_derecha restante 6

/-- [LGT 251.3] No apreciado el delito, la reanudación disfruta del periodo restante o de seis meses si
es superior. -/
theorem plazo_de_reanudacion_sin_delito (restante : Nat) :
    plazoDeReanudacion2513 True restante = plazoRestanteOSeisMeses restante := by
  unfold plazoDeReanudacion2513
  rw [ite_true]

/-- [LGT 251.3] Apreciado el delito no procede la reanudación del art. 251.3. -/
theorem sin_reanudacion_si_se_aprecia_delito (restante : Nat) :
    plazoDeReanudacion2513 False restante = 0 := by
  unfold plazoDeReanudacion2513
  rw [ite_false]

/-- [LGT 251.3] El cómputo de los plazos de prescripción se inicia de nuevo desde la entrada de la
resolución judicial en el registro de la Administración Tributaria competente. -/
def reinicioDelComputo2513 (entradaEnElRegistro : Nat) : Nat := entradaEnElRegistro

/-- [LGT 251.3] El nuevo cómputo arranca en la entrada de la resolución en el registro, no en la fecha de
la resolución. -/
theorem el_computo_arranca_en_el_registro (fechaResolucion registro : Nat) (h : registro ≠ fechaResolucion) :
    reinicioDelComputo2513 registro ≠ reinicioDelComputo2513 fechaResolucion := by
  unfold reinicioDelComputo2513
  exact h

/-! ### Regularización voluntaria (art. 252) -/

/-- [LGT 252] Hito temporal que cierra la posibilidad de regularizar voluntariamente. -/
inductive HitoPreclusivo where
  /-- Notificación al obligado del inicio de actuaciones de comprobación o investigación. -/
  | notificacionDeInicioDeActuaciones
  /-- Interposición de querella o denuncia por el Ministerio Fiscal, el Abogado del Estado o el
  representante procesal de la Administración. -/
  | querellaODenuncia
  /-- Actuaciones del Ministerio Fiscal o del Juez de Instrucción que permiten al obligado tener
  conocimiento formal de la iniciación de diligencias. -/
  | conocimientoFormalDeDiligencias
  deriving Repr, DecidableEq

/-- [LGT 252] Regularización voluntaria: completo reconocimiento y pago de la deuda tributaria del
art. 58 antes del hito temporal que corresponda. -/
structure Regularizacion where
  /-- El obligado ha reconocido completamente su situación tributaria. -/
  reconocimientoCompleto : Bool := false
  /-- Importe efectivamente ingresado. -/
  ingresado : Centimos := 0
  /-- Cuota de la deuda tributaria regularizada. -/
  cuota : Centimos := 0
  /-- Intereses de demora devengados a la fecha del ingreso. -/
  interesesDemora : Centimos := 0
  /-- Recargos legalmente devengados a la fecha del ingreso. -/
  recargos : Centimos := 0
  /-- Se habían notificado actuaciones de comprobación o investigación antes del pago. -/
  actuacionesNotificadas : Bool := false
  /-- El pago es anterior a la notificación del inicio de actuaciones. -/
  pagadoAntesDeLaNotificacion : Bool := false
  /-- El pago es anterior a la querella o denuncia. -/
  pagadoAntesDeLaQuerella : Bool := false
  /-- El pago es anterior a las actuaciones que dan conocimiento formal de las diligencias. -/
  pagadoAntesDelConocimientoFormal : Bool := false
  /-- El derecho de la Administración a determinar la deuda estaba prescrito. -/
  derechoADeterminarPrescrito : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 252] [LGT 58] La deuda tributaria se entiende integrada por la cuota, los intereses de demora y
los recargos legalmente devengados a la fecha del ingreso. -/
def Regularizacion.deudaIntegra (r : Regularizacion) : Centimos :=
  r.cuota + r.interesesDemora + r.recargos

/-- [LGT 252] El pago es completo si cubre la totalidad de la deuda tributaria del art. 58. -/
def Regularizacion.pagoCompleto (r : Regularizacion) : Prop := r.deudaIntegra ≤ r.ingresado

instance (r : Regularizacion) : Decidable r.pagoCompleto := by
  unfold Regularizacion.pagoCompleto; infer_instance

/-- [LGT 252] La Administración no pasa el tanto de culpa ni remite el expediente al Ministerio Fiscal
si el obligado ha regularizado su situación mediante el completo reconocimiento y pago antes de la
notificación del inicio de actuaciones o, si no las hubo, antes de la querella o denuncia o del
conocimiento formal de las diligencias. -/
def Regularizacion.exime (r : Regularizacion) : Prop :=
  r.reconocimientoCompleto = true ∧ r.pagoCompleto ∧
    (r.actuacionesNotificadas = true → r.pagadoAntesDeLaNotificacion = true) ∧
      (r.actuacionesNotificadas = false →
        (r.pagadoAntesDeLaQuerella = true ∧ r.pagadoAntesDelConocimientoFormal = true))

instance (r : Regularizacion) : Decidable r.exime := by
  unfold Regularizacion.exime; infer_instance

/-- Una regularización completa y anterior al hito preclusivo. -/
def regularizacionCompleta : Regularizacion :=
  { reconocimientoCompleto := true
    ingresado := euros 1200
    cuota := euros 1000
    interesesDemora := euros 150
    recargos := euros 50
    actuacionesNotificadas := true
    pagadoAntesDeLaNotificacion := true }

example : regularizacionCompleta.exime := by decide
example : ¬ ({ regularizacionCompleta with pagadoAntesDeLaNotificacion := false } :
    Regularizacion).exime := by decide
example : ¬ ({ regularizacionCompleta with reconocimientoCompleto := false } :
    Regularizacion).exime := by decide
example : ¬ ({ regularizacionCompleta with ingresado := euros 1000 } :
    Regularizacion).exime := by decide
example : ({ regularizacionCompleta with actuacionesNotificadas := false, pagadoAntesDeLaQuerella := true, pagadoAntesDelConocimientoFormal := true } : Regularizacion).exime := by decide

/-- [LGT 252] Pagar solo la cuota no regulariza: la deuda comprende además los intereses de demora y los
recargos devengados. -/
theorem pagar_la_cuota_no_basta (r : Regularizacion)
    (hpos : 0 < r.interesesDemora + r.recargos) (hingreso : r.ingresado = r.cuota) :
    ¬ r.pagoCompleto := by
  unfold Regularizacion.pagoCompleto Regularizacion.deudaIntegra
  rw [hingreso]
  intro hle
  rw [Nat.add_assoc] at hle
  exact absurd hle (Nat.not_le.mpr (Nat.lt_add_of_pos_right hpos))

/-- [LGT 252] Sin completo reconocimiento no hay regularización que impida el pase del tanto de culpa. -/
theorem sin_reconocimiento_no_exime (r : Regularizacion) (h : r.reconocimientoCompleto = false) :
    ¬ r.exime := by
  unfold Regularizacion.exime
  rw [h]
  simp

/-- [LGT 252] El pago posterior a la notificación del inicio de actuaciones no exime, aunque sea
completo. -/
theorem pago_posterior_a_la_notificacion_no_exime (r : Regularizacion)
    (hnotificada : r.actuacionesNotificadas = true) (htarde : r.pagadoAntesDeLaNotificacion = false)
    (hreconocimiento : r.reconocimientoCompleto = true) (hpago : r.pagoCompleto) : ¬ r.exime := by
  unfold Regularizacion.exime
  simp [hnotificada, hreconocimiento, hpago, htarde]

/-- [LGT 252] Si no hubo actuaciones notificadas, el pago debe ser anterior tanto a la querella o
denuncia como al conocimiento formal de las diligencias. -/
theorem sin_actuaciones_el_pago_debe_ser_anterior_a_todo (r : Regularizacion)
    (hsinActuaciones : r.actuacionesNotificadas = false) (h : r.exime) :
    r.pagadoAntesDeLaQuerella = true ∧ r.pagadoAntesDelConocimientoFormal = true := by
  unfold Regularizacion.exime at h
  exact h.2.2.2 hsinActuaciones

/-- [LGT 252] La regularización voluntaria exonera también cuando el derecho a determinar la deuda
estaba prescrito. -/
theorem la_prescripcion_no_impide_eximir (r : Regularizacion) (h : r.exime) :
    ({ r with derechoADeterminarPrescrito := true }).exime := by
  simpa [Regularizacion.exime, Regularizacion.pagoCompleto, Regularizacion.deudaIntegra] using h

/-- [LGT 252] Para determinar la existencia del completo reconocimiento y pago la Administración puede
desarrollar actuaciones de comprobación, incluso sobre periodos y conceptos respecto de los que se
hubiese producido la prescripción del art. 66.a): la prescripción no impide comprobar. -/
def admiteComprobacion252 (_prescrito : Bool) : Bool := true

theorem la_prescripcion_no_impide_comprobar (prescrito : Bool) :
    admiteComprobacion252 prescrito = true := rfl

/-! ### Tramitación de la propuesta de liquidación vinculada a delito (art. 253.1) -/

/-- [LGT 253.1] Plazo del trámite de audiencia de la propuesta de liquidación vinculada a delito: quince
días naturales contados desde el día siguiente al de la notificación. -/
def plazoAlegaciones2531 : Nat := 15

/-- [LGT 253.1] Propuesta de liquidación vinculada a delito. -/
structure PropuestaVinculada where
  /-- La propuesta expresa los hechos y los fundamentos de derecho en que se basa. -/
  expresaHechosYFundamentos : Bool := false
  /-- La propuesta se ha notificado al obligado tributario. -/
  notificada : Bool := false
  /-- Días de trámite de audiencia concedidos. -/
  plazoConcedido : Nat := 0
  /-- La regularización procedente pone de manifiesto un posible delito contra la Hacienda pública. -/
  revelaPosibleDelito : Bool := false
  /-- Se ha obtenido la autorización previa o simultánea del órgano competente para denunciar. -/
  autorizacionDelOrganoCompetente : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 253.1] La propuesta es conforme si expresa hechos y fundamentos, se notifica con quince días
naturales de audiencia y, cuando revela un posible delito, cuenta con la autorización previa o
simultánea del órgano competente para interponer la denuncia o querella. -/
def PropuestaVinculada.conforme (p : PropuestaVinculada) : Prop :=
  p.expresaHechosYFundamentos = true ∧ p.notificada = true ∧
    p.plazoConcedido ≥ plazoAlegaciones2531 ∧
      (p.revelaPosibleDelito = true → p.autorizacionDelOrganoCompetente = true)

instance (p : PropuestaVinculada) : Decidable p.conforme := by
  unfold PropuestaVinculada.conforme; infer_instance

/-- Una propuesta de liquidación vinculada completa. -/
def propuestaConforme : PropuestaVinculada :=
  { expresaHechosYFundamentos := true
    notificada := true
    plazoConcedido := 15
    revelaPosibleDelito := true
    autorizacionDelOrganoCompetente := true }

example : propuestaConforme.conforme := by decide
example : ¬ ({ propuestaConforme with plazoConcedido := 14 } : PropuestaVinculada).conforme := by decide
example : ¬ ({ propuestaConforme with notificada := false } : PropuestaVinculada).conforme := by decide
example : ¬ ({ propuestaConforme with autorizacionDelOrganoCompetente := false } :
    PropuestaVinculada).conforme := by decide
example : ({ propuestaConforme with revelaPosibleDelito := false, autorizacionDelOrganoCompetente := false } : PropuestaVinculada).conforme := by decide

/-- [LGT 253.1] La propuesta vinculada a delito exige quince días naturales de audiencia: catorce no
bastan. -/
theorem la_propuesta_exige_quince_dias (p : PropuestaVinculada) (h : p.conforme) :
    p.plazoConcedido ≥ 15 := h.2.2.1

/-- [LGT 253.1] Si la regularización revela un posible delito, la liquidación necesita la autorización
previa o simultánea del órgano competente para denunciar: sin ella la propuesta no es conforme. -/
theorem sin_autorizacion_no_hay_propuesta_conforme (p : PropuestaVinculada)
    (hrevela : p.revelaPosibleDelito = true) (hsin : p.autorizacionDelOrganoCompetente = false) :
    ¬ p.conforme := by
  unfold PropuestaVinculada.conforme
  rintro ⟨_, _, _, hImplica⟩
  rw [hrevela] at hImplica
  rw [hsin] at hImplica
  exact Bool.noConfusion (hImplica rfl)

/-- [LGT 253.1] Día en que vence el trámite de audiencia de la propuesta notificada el día `d`. -/
def vencimientoAlegaciones2531 (d : Nat) : Nat := vencimiento d plazoAlegaciones2531

example : vencimientoAlegaciones2531 0 = 15 := by decide
example : dentroDePlazo 10 (vencimientoAlegaciones2531 10) plazoAlegaciones2531 = true := by decide
example : dentroDePlazo 10 (vencimientoAlegaciones2531 10 + 1) plazoAlegaciones2531 = false := by decide

/-- [LGT 253.1] El trámite de audiencia se cuenta desde el día siguiente a la notificación: una
alegación presentada el día de la notificación también está en plazo. -/
theorem la_alegacion_el_mismo_dia_esta_en_plazo (d : Nat) :
    dentroDePlazo d d plazoAlegaciones2531 = true := by
  unfold dentroDePlazo vencimiento
  exact decide_eq_true (Nat.le_add_right d 15)

/-- [LGT 253.1] [LGT 255] El periodo voluntario de ingreso de la liquidación vinculada solo empieza a
computarse una vez notificada la admisión a trámite de la denuncia o querella. -/
def inicioPeriodoVoluntario2531 (admitidaDenunciaOQuerella : Bool) : Bool := admitidaDenunciaOQuerella

example : inicioPeriodoVoluntario2531 false = false := by decide
example : inicioPeriodoVoluntario2531 true = true := by decide

/-- [LGT 253.1] Sin admisión a trámite de la denuncia o querella no se abre el periodo voluntario de
ingreso de la liquidación vinculada. -/
theorem sin_admision_no_se_abre_el_periodo_voluntario (admitida : Bool)
    (h : admitida = false) : inicioPeriodoVoluntario2531 admitida = false := h

/-! ### Inadmisión de la denuncia o querella (arts. 253.2 y 259.5.d) -/

/-- [LGT 253.2] [LGT 259.5.d] Efecto de la inadmisión de la denuncia o querella sobre la liquidación
vinculada a delito. -/
inductive EfectoInadmision where
  /-- La liquidación no se ve afectada. -/
  | sinEfecto
  /-- Se retrotraen las actuaciones al momento anterior a la propuesta de liquidación vinculada. -/
  | retroaccionAlMomentoAnteriorALaPropuesta
  deriving Repr, DecidableEq

/-- [LGT 253.2] [LGT 259.5.d] La inadmisión de la denuncia o querella determina la retroacción de las
actuaciones al momento anterior a la propuesta de liquidación vinculada a delito; en la deuda aduanera
no anula la liquidación y se resuelve tras el trámite de audiencia. -/
def efectoInadmision (admitida : Bool) (deudaAduanera : Bool) : EfectoInadmision :=
  if admitida then .sinEfecto
  else if deudaAduanera then .sinEfecto
  else .retroaccionAlMomentoAnteriorALaPropuesta

example : efectoInadmision true false = .sinEfecto := by decide
example : efectoInadmision false false = .retroaccionAlMomentoAnteriorALaPropuesta := by decide
example : efectoInadmision false true = .sinEfecto := by decide

/-- [LGT 253.2] Admitida la denuncia o querella no hay retroacción: las actuaciones inspectoras
prosiguen su curso. -/
theorem con_admision_no_hay_retroaccion (deudaAduanera : Bool) :
    efectoInadmision true deudaAduanera = .sinEfecto := by
  unfold efectoInadmision
  rw [ite_eq_left rfl]

/-- [LGT 253.2] En los tributos no aduaneros, la inadmisión retrotrae las actuaciones al momento
anterior a la propuesta de liquidación vinculada a delito. -/
theorem la_inadmision_retrotrae :
    efectoInadmision false false = .retroaccionAlMomentoAnteriorALaPropuesta := by
  unfold efectoInadmision
  rw [ite_eq_right (by decide)]
  rw [ite_eq_right (by decide)]

/-- [LGT 259.5.d] En la deuda aduanera la inadmisión de la denuncia o querella no anula la liquidación
administrativa: no hay retroacción. -/
theorem en_aduanas_la_inadmision_no_anula :
    efectoInadmision false true = .sinEfecto := by decide

/-- [LGT 253.2] Plazo del procedimiento tras la retroacción: el periodo que reste del art. 150.1 o seis
meses si es superior, computado desde la recepción de la resolución judicial o del expediente devuelto
por el Ministerio Fiscal. -/
def plazoTrasRetroaccion2532 (restante : Nat) : Nat := plazoRestanteOSeisMeses restante

/-- [LGT 253.2] La retroacción concede siempre al menos seis meses para terminar el procedimiento. -/
theorem la_retroaccion_concede_seis_meses (restante : Nat) : 6 ≤ plazoTrasRetroaccion2532 restante :=
  plazo_de_reanudacion_minimo restante

/-- [LGT 253.2] [LGT 257.2.c] La nueva liquidación que pone fin al procedimiento devenga intereses de
demora desde la misma fecha de inicio que habría correspondido a la liquidación anulada (art. 26.2)
hasta el momento en que se dicta la nueva liquidación. -/
def inicioDeInteresesTrasRetroaccion (fechaDeLaLiquidacionAnulada : Nat) : Nat :=
  fechaDeLaLiquidacionAnulada

/-- [LGT 253.2] Los intereses de la nueva liquidación no arrancan en la retroacción, sino en la fecha que
habría correspondido a la liquidación anulada. -/
theorem los_intereses_arrancan_en_la_liquidacion_anulada (fecha fechaDeLaRetroaccion : Nat)
    (h : fecha ≠ fechaDeLaRetroaccion) :
    inicioDeInteresesTrasRetroaccion fecha ≠ inicioDeInteresesTrasRetroaccion fechaDeLaRetroaccion := by
  unfold inicioDeInteresesTrasRetroaccion
  exact h

/-! ### Doble liquidación y cuantificación (art. 253.3) -/

/-- [LGT 253.3] Cuantías que concurren cuando, por un mismo concepto impositivo y periodo, cabe
distinguir elementos con conducta dolosa de otros sin ella. -/
structure Cuantias2533 where
  /-- Cuota que resulta de los elementos que han sido objeto de declaración. -/
  elementosDeclarados : Saldo := 0
  /-- Cuota a ingresar que determinó la declaración presentada. -/
  cuotaDeclaradaAIngresar : Saldo := 0
  /-- Elementos y cuantías en los que se aprecia una conducta dolosa. -/
  elementosDolosos : Saldo := 0
  /-- Ajustes a favor del obligado tributario a los que este pudiera tener derecho. -/
  ajustesAFavor : Saldo := 0
  /-- Partidas a compensar o deducir en la base o en la cuota que le correspondan adicionalmente. -/
  partidasAdicionales : Saldo := 0
  /-- Totalidad de los elementos comprobados. -/
  totalComprobado : Saldo := 0
  deriving Repr, DecidableEq

/-- [LGT 253.3.a] Importe de la propuesta de liquidación vinculada a delito: los elementos declarados más
los dolosos, menos los ajustes a favor y las partidas adicionales a compensar o deducir, descontando la
cuota a ingresar de la declaración. -/
def Cuantias2533.propuestaVinculada (c : Criterios) (k : Cuantias2533) : Saldo :=
  k.elementosDeclarados + k.elementosDolosos - k.ajustesAFavor - k.partidasAdicionales -
    (if c.elementosDeclaradosBrutos then k.cuotaDeclaradaAIngresar else 0)

/-- [LGT 253.3.b] Importe de la propuesta contenida en el acta: la totalidad de los elementos comprobados,
estén o no vinculados con el posible delito, deduciendo la cantidad resultante de la propuesta de
liquidación vinculada. -/
def Cuantias2533.propuestaActa (c : Criterios) (k : Cuantias2533) : Saldo :=
  k.totalComprobado - k.propuestaVinculada c

/-- Cuantías del caso de la inspección: 12.000 € de elementos declarados con una cuota a ingresar de
10.000 €, 5.000 € dolosos, 2.000 € de ajustes a favor y 120.000 € comprobados en total. -/
def cuantiasEjemplo : Cuantias2533 :=
  { elementosDeclarados := eurosInt 12000
    cuotaDeclaradaAIngresar := eurosInt 10000
    elementosDolosos := eurosInt 5000
    ajustesAFavor := eurosInt 2000
    partidasAdicionales := 0
    totalComprobado := eurosInt 120000 }

example : cuantiasEjemplo.propuestaVinculada {} = eurosInt 5000 := by decide
example : cuantiasEjemplo.propuestaActa {} = eurosInt 115000 := by decide
example : cuantiasEjemplo.propuestaVinculada
    { elementosDeclaradosBrutos := false } = eurosInt 15000 := by decide
example : cuantiasEjemplo.propuestaActa
    { elementosDeclaradosBrutos := false } = eurosInt 105000 := by decide

/-- Identidad contable de la doble liquidación: la propuesta vinculada más lo que resta hasta la
totalidad comprobada es la totalidad. -/
theorem suma_vinculada_acta (v t : Int) : v + (t - v) = t := by omega

/-- [LGT 253.3.a] [LGT 253.3.b] Las dos propuestas suman exactamente la totalidad de los elementos
comprobados: el acta se queda con lo que no entra en la liquidación vinculada. -/
theorem las_dos_propuestas_suman_la_totalidad (c : Criterios) (k : Cuantias2533) :
    k.propuestaVinculada c + k.propuestaActa c = k.totalComprobado := by
  unfold Cuantias2533.propuestaActa
  exact suma_vinculada_acta _ _

/-- Desarrollo de la regla de la letra a): lo declarado más lo doloso, menos ajustes y partidas, menos lo
ingresado. -/
theorem desarrollo_letra_a (e d aj pa c : Int) :
    e + d - aj - pa - c = d + (e - c) - aj - pa := by omega

/-- [LGT 253.3.a] Con la lectura literal no se vuelve a exigir lo ya ingresado: la propuesta vinculada
solo recoge los elementos dolosos y lo declarado no ingresado. -/
theorem lo_ya_ingresado_no_se_exige_dos_veces (k : Cuantias2533) (hc : k.ajustesAFavor = 0)
    (hp : k.partidasAdicionales = 0) :
    k.propuestaVinculada {} = k.elementosDolosos + (k.elementosDeclarados - k.cuotaDeclaradaAIngresar) := by
  have h := desarrollo_letra_a k.elementosDeclarados k.elementosDolosos 0 0 k.cuotaDeclaradaAIngresar
  unfold Cuantias2533.propuestaVinculada
  rw [ite_eq_left rfl, hc, hp, h]
  simp

/-- El dolo es monótono en la regla de la letra a): más elementos dolosos, mayor propuesta. -/
theorem monotonia_del_dolo (e aj pa c d₁ d₂ : Int) (h : d₁ ≤ d₂) :
    e + d₁ - aj - pa - c ≤ e + d₂ - aj - pa - c := by omega

/-- [LGT 253.3.a] Cuanto mayor es el dolo apreciado, mayor es la propuesta vinculada a delito. -/
theorem mas_dolo_mas_propuesta_vinculada (c : Criterios) (k₁ k₂ : Cuantias2533)
    (hmismos : k₁.elementosDeclarados = k₂.elementosDeclarados ∧
      k₁.cuotaDeclaradaAIngresar = k₂.cuotaDeclaradaAIngresar ∧
        k₁.ajustesAFavor = k₂.ajustesAFavor ∧
          k₁.partidasAdicionales = k₂.partidasAdicionales)
    (hdolo : k₁.elementosDolosos ≤ k₂.elementosDolosos) :
    k₁.propuestaVinculada c ≤ k₂.propuestaVinculada c := by
  obtain ⟨h1, h2, h3, h4⟩ := hmismos
  unfold Cuantias2533.propuestaVinculada
  rw [h1, h2, h3, h4]
  exact monotonia_del_dolo _ _ _ _ _ _ hdolo

/-- Lo que se imputa a la liquidación vinculada se resta exactamente del acta. -/
theorem acta_compensatoria (t v₁ v₂ : Int) (h : v₂ = v₁ + 1000) : t - v₂ = t - v₁ - 1000 := by omega

/-- [LGT 253.3.a] [LGT 253.3.b] Lo que crece en la liquidación vinculada decrece exactamente igual en el
acta: las dos liquidaciones se reparten la totalidad comprobada. -/
theorem mas_dolo_menos_acta (c : Criterios) (k₁ k₂ : Cuantias2533)
    (htotal : k₁.totalComprobado = k₂.totalComprobado)
    (hvinculada : k₂.propuestaVinculada c = k₁.propuestaVinculada c + 1000) :
    k₂.propuestaActa c = k₁.propuestaActa c - 1000 := by
  have h := acta_compensatoria k₁.totalComprobado (k₁.propuestaVinculada c) (k₂.propuestaVinculada c)
    hvinculada
  unfold Cuantias2533.propuestaActa
  rw [← htotal, h]

/-- [LGT 253.3] Sistema de cálculo de las dos cuotas. -/
inductive SistemaCalculo2533 where
  /-- Regla general de las letras a) y b) del art. 253.3. -/
  | reglaGeneral
  /-- Sistema basado en la aplicación proporcional de las partidas a compensar o deducir. -/
  | proporcional
  deriving Repr, DecidableEq

/-- [LGT 253.3] El obligado puede optar por el sistema proporcional, pero la opción debe comunicarse en
el plazo de alegaciones posterior a la notificación de la propuesta de liquidación vinculada al delito;
la regla general no exige comunicación. -/
def opcionDeCalculoValida (s : SistemaCalculo2533) (comunicadaEnElPlazoDeAlegaciones : Bool) : Bool :=
  match s with
  | .reglaGeneral => true
  | .proporcional => comunicadaEnElPlazoDeAlegaciones

example : opcionDeCalculoValida .reglaGeneral false = true := by decide
example : opcionDeCalculoValida .proporcional true = true := by decide
example : opcionDeCalculoValida .proporcional false = false := by decide

/-- [LGT 253.3] La opción por el cálculo proporcional solo vale si se comunica en el plazo de
alegaciones posterior a la notificación de la propuesta vinculada. -/
theorem la_opcion_proporcional_exige_comunicacion (comunicada : Bool)
    (h : comunicada = false) : opcionDeCalculoValida .proporcional comunicada = false := by
  unfold opcionDeCalculoValida
  exact h

/-! ### Impugnación de las liquidaciones (art. 254) -/

/-- [LGT 250.2] [LGT 250.3] Tramitación de cada clase de liquidación. -/
inductive TramitacionLiquidacion where
  /-- [LGT 250.2] Las reglas del título VI. -/
  | tituloVI
  /-- [LGT 250.3] El procedimiento ordinario del capítulo IV del título III. -/
  | procedimientoOrdinarioDelCapituloIVDelTituloIII
  deriving Repr, DecidableEq

/-- [LGT 250.2] [LGT 250.3] Régimen de revisión de cada clase de liquidación. -/
inductive RegimenRevision where
  /-- [LGT 254.1] Sin recurso ni reclamación en vía administrativa. -/
  | sinRecursoNiReclamacionEnViaAdministrativa
  /-- [LGT 254.2] Recursos y reclamaciones del título V. -/
  | tituloV
  deriving Repr, DecidableEq

/-- [LGT 250.2] [LGT 250.3] Tramitación de la liquidación según los elementos estén o no vinculados con
el posible delito. -/
def tramitacionDe : ClaseLiquidacion → TramitacionLiquidacion
  | .vinculadaADelito => .tituloVI
  | .noVinculada => .procedimientoOrdinarioDelCapituloIVDelTituloIII

/-- [LGT 254.1] [LGT 254.2] Régimen de revisión de la liquidación: frente a la vinculada a delito no
procede recurso ni reclamación en vía administrativa; frente a la de los elementos no vinculados caben
los recursos y reclamaciones del título V. -/
def revisionDe : ClaseLiquidacion → RegimenRevision
  | .vinculadaADelito => .sinRecursoNiReclamacionEnViaAdministrativa
  | .noVinculada => .tituloV

/-- [LGT 254.1] [LGT 254.2] Solo la liquidación de los elementos no vinculados admite recurso o
reclamación en vía administrativa. -/
def admiteRecursoEnViaAdministrativa : ClaseLiquidacion → Bool
  | .vinculadaADelito => false
  | .noVinculada => true

example : admiteRecursoEnViaAdministrativa .vinculadaADelito = false := by decide
example : admiteRecursoEnViaAdministrativa .noVinculada = true := by decide

/-- [LGT 254.1] [LGT 254.2] `true` si una liquidación sujeta al régimen de revisión `rev` admite los
recursos y reclamaciones del título V: lo hace la del título V y no la que no admite recurso ni
reclamación. -/
def recurrible : RegimenRevision → Bool
  | .tituloV => true
  | .sinRecursoNiReclamacionEnViaAdministrativa => false

/-- [LGT 254.1] [LGT 254.2] El régimen de revisión y la recurribilidad de cada liquidación dicen lo mismo:
la vinculada a delito no es recurrible y la de los elementos no vinculados sí. -/
theorem recurrible_coincide_con_la_clase (cl : ClaseLiquidacion) :
    recurrible (revisionDe cl) = admiteRecursoEnViaAdministrativa cl := by
  cases cl <;> rfl

/-- [LGT 254.1] [LGT 254.2] Las dos liquidaciones tienen regímenes opuestos de tramitación y de
revisión: la vinculada se sujeta al título VI y no admite recurso, la del acta se sujeta al
procedimiento ordinario y al título V. -/
theorem las_dos_liquidaciones_tienen_regimenes_opuestos :
    tramitacionDe .vinculadaADelito = .tituloVI ∧
      revisionDe .vinculadaADelito = .sinRecursoNiReclamacionEnViaAdministrativa ∧
        tramitacionDe .noVinculada = .procedimientoOrdinarioDelCapituloIVDelTituloIII ∧
          revisionDe .noVinculada = .tituloV :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- [LGT 254.1] La liquidación vinculada a delito no es recurrible en vía administrativa. -/
theorem la_liquidacion_vinculada_no_es_recurrible (cl : ClaseLiquidacion)
    (h : revisionDe cl = .sinRecursoNiReclamacionEnViaAdministrativa) :
    admiteRecursoEnViaAdministrativa cl = false := by
  cases cl with
  | vinculadaADelito => rfl
  | noVinculada => exact absurd h (by decide)

/-- [LGT 254.2] La liquidación de los elementos no vinculados sí es recurrible en vía administrativa. -/
theorem la_liquidacion_del_acta_es_recurrible :
    admiteRecursoEnViaAdministrativa .noVinculada = true := rfl

/-- [LGT 253.1] [LGT 254.1] Efectos que un defecto procedimental no produce sobre la liquidación vinculada
a delito: ni extingue la obligación, ni produce los efectos de las letras a) y b) del art. 150.6. -/
structure EfectosDelDefecto where
  /-- El defecto extingue total o parcialmente la obligación tributaria vinculada a delito. -/
  extingueLaObligacion : Bool := false
  /-- El defecto produce los efectos de la letra a) del art. 150.6. -/
  efectoArt1506a : Bool := false
  /-- El defecto produce los efectos de la letra b) del art. 150.6. -/
  efectoArt1506b : Bool := false
  /-- El defecto solo se corrige por devolución del expediente o resolución judicial firme sin delito
  (art. 257.2.c). -/
  seCorrigePorLaViaDelArt2572c : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 253.1] [LGT 254.1] Los defectos procedimentales no extinguen la obligación tributaria vinculada a
delito ni producen los efectos de las letras a) y b) del art. 150.6; de ellos solo puede derivarse el
ajuste del art. 257.2.c) si el Ministerio Fiscal devuelve el expediente o una resolución judicial firme
no aprecia el delito. -/
def efectosDelDefecto (hayDefecto : Bool) (devueltoOFirmeSinDelito : Bool) : EfectosDelDefecto :=
  { extingueLaObligacion := false
    efectoArt1506a := false
    efectoArt1506b := false
    seCorrigePorLaViaDelArt2572c := hayDefecto && devueltoOFirmeSinDelito }

example : (efectosDelDefecto true false).extingueLaObligacion = false := by decide
example : (efectosDelDefecto true true).seCorrigePorLaViaDelArt2572c = true := by decide
example : (efectosDelDefecto false true).seCorrigePorLaViaDelArt2572c = false := by decide

/-- [LGT 253.1] [LGT 254.1] Un defecto procedimental nunca extingue la obligación tributaria vinculada a
delito ni produce los efectos de las letras a) y b) del art. 150.6. -/
theorem el_defecto_procedimental_nunca_extingue (hayDefecto devuelto : Bool) :
    (efectosDelDefecto hayDefecto devuelto).extingueLaObligacion = false ∧
      (efectosDelDefecto hayDefecto devuelto).efectoArt1506a = false ∧
        (efectosDelDefecto hayDefecto devuelto).efectoArt1506b = false :=
  ⟨rfl, rfl, rfl⟩

/-- [LGT 254.1] El ajuste por defectos procedimentales exige que el expediente se devuelva o que una
resolución judicial firme no aprecie el delito: sin ese presupuesto no hay corrección. -/
theorem la_correccion_exige_la_via_del_2572c (hayDefecto : Bool) :
    (efectosDelDefecto hayDefecto false).seCorrigePorLaViaDelArt2572c = false := by
  simp [efectosDelDefecto]

/-! ### Recaudación de la deuda liquidada (arts. 255 y 256) -/

/-- [LGT 255] Situación de la recaudación de la deuda liquidada conforme al art. 250.2. -/
structure Recaudacion255 where
  /-- Está abierto un proceso penal por delito contra la Hacienda pública. -/
  procedimientoPenalAbierto : Bool := false
  /-- El Juez ha acordado la suspensión de las actuaciones de ejecución. -/
  suspensionAcordadaPorElJuez : Bool := false
  /-- Consta admitida la denuncia o querella por delito contra la Hacienda pública. -/
  admitidaDenunciaOQuerella : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 255] La recaudación está paralizada únicamente si el Juez ha acordado la suspensión de las
actuaciones de ejecución. -/
def Recaudacion255.paralizada (r : Recaudacion255) : Prop := r.suspensionAcordadaPorElJuez = true

instance (r : Recaudacion255) : Decidable r.paralizada := by
  unfold Recaudacion255.paralizada; infer_instance

/-- [LGT 255] El periodo voluntario de pago solo se abre una vez consta admitida la denuncia o querella,
con requerimiento de ingreso en los plazos del art. 62.2. -/
def Recaudacion255.periodoVoluntarioAbierto (r : Recaudacion255) : Prop :=
  r.admitidaDenunciaOQuerella = true

instance (r : Recaudacion255) : Decidable r.periodoVoluntarioAbierto := by
  unfold Recaudacion255.periodoVoluntarioAbierto; infer_instance

example : (⟨false, false, false⟩ : Recaudacion255).paralizada = false := by decide
example : (⟨true, true, true⟩ : Recaudacion255).paralizada = true := by decide
example : (⟨true, false, false⟩ : Recaudacion255).periodoVoluntarioAbierto = false := by decide

/-- [LGT 255] La existencia del procedimiento penal no paraliza las actuaciones dirigidas al cobro: la
única causa de paralización es la suspensión acordada por el Juez. -/
theorem abrir_el_proceso_penal_no_paraliza (r : Recaudacion255)
    (hjuez : r.suspensionAcordadaPorElJuez = false) :
    ¬ ({ r with procedimientoPenalAbierto := true }).paralizada := by
  unfold Recaudacion255.paralizada
  rw [hjuez]
  simp

/-- [LGT 255] Si la recaudación está paralizada es porque el Juez ha acordado la suspensión de las
actuaciones de ejecución. -/
theorem la_paralizacion_exige_suspension_judicial (r : Recaudacion255) (h : r.paralizada) :
    r.suspensionAcordadaPorElJuez = true := h

/-- [LGT 255] Sin admisión de la denuncia o querella no se abre el periodo voluntario de ingreso. -/
theorem sin_admision_no_hay_periodo_voluntario (r : Recaudacion255)
    (h : ¬ r.periodoVoluntarioAbierto) : r.admitidaDenunciaOQuerella = false := by
  simpa [Recaudacion255.periodoVoluntarioAbierto] using h

/-- [LGT 255] Admitida la denuncia o querella se abre el periodo voluntario de ingreso. -/
theorem la_admision_abre_el_periodo_voluntario (r : Recaudacion255)
    (h : r.admitidaDenunciaOQuerella = true) : r.periodoVoluntarioAbierto := h

/-- [LGT 256] Motivos de oposición frente a los actos del procedimiento de recaudación de la deuda
liquidada conforme al art. 250.2. -/
inductive MotivoOposicionRecaudacion where
  /-- Art. 167.3: motivos tasados frente a la providencia de apremio. -/
  | art1673
  /-- Art. 170.3: motivos tasados frente al resto de actos del procedimiento de apremio. -/
  | art1703
  /-- Art. 172.1, segundo párrafo: motivos frente a los actos de ejecución sobre bienes embargados. -/
  | art1721ParrafoSegundo
  /-- Cualquier otro motivo, que el art. 256 no admite. -/
  | otroNoTasado
  deriving Repr, DecidableEq

/-- [LGT 256] Solo son oponibles los motivos previstos en los arts. 167.3, 170.3 y 172.1 segundo
párrafo. -/
def oponible : MotivoOposicionRecaudacion → Bool
  | .art1673 => true
  | .art1703 => true
  | .art1721ParrafoSegundo => true
  | .otroNoTasado => false

example : oponible .art1673 = true := by decide
example : oponible .otroNoTasado = false := by decide

/-- [LGT 256] La revisión de los actos del procedimiento de recaudación desarrollados para el cobro de la
deuda liquidada conforme al art. 250.2 se realiza conforme al título V. -/
def revisionDeLosActosDeRecaudacion256 : RegimenRevision := .tituloV

example : revisionDeLosActosDeRecaudacion256 = .tituloV := by decide

/-- [LGT 254.1] [LGT 256] La irrecurribilidad de la liquidación vinculada a delito no alcanza a los actos
dictados para cobrarla: los motivos de oposición son los tasados y su revisión es la del título V. -/
theorem la_irrecurribilidad_no_alcanza_a_la_recaudacion :
    recurrible (revisionDe .vinculadaADelito) = false ∧
      recurrible revisionDeLosActosDeRecaudacion256 = true := ⟨rfl, rfl⟩

/-- [LGT 256] La lista de motivos de oposición es cerrada: cualquier motivo distinto de los tres tasados
es inoponible. -/
theorem solo_los_tres_motivos_tasados (m : MotivoOposicionRecaudacion) (h : oponible m = true) :
    m = .art1673 ∨ m = .art1703 ∨ m = .art1721ParrafoSegundo := by
  cases m with
  | art1673 => exact Or.inl rfl
  | art1703 => exact Or.inr (Or.inl rfl)
  | art1721ParrafoSegundo => exact Or.inr (Or.inr rfl)
  | otroNoTasado => exact absurd h (by decide)

/-- [LGT 256] Ningún motivo no tasado es oponible frente a los actos de recaudación de la deuda
liquidada. -/
theorem el_motivo_no_tasado_es_inoponible :
    oponible .otroNoTasado = false := rfl

/-! ### Efectos de la resolución judicial sobre la liquidación (art. 257) -/

/-- [LGT 257.1] [LGT 257.2] Resolución judicial penal que incide sobre la liquidación vinculada a delito:
la liquidación se ajusta a lo que se determine finalmente en el proceso penal en relación con la
existencia y la cuantía de la defraudación. -/
structure ResolucionJudicialPenal where
  /-- [LGT 257.2.a] La sentencia es condenatoria por delito contra la Hacienda pública. -/
  condena : Bool := false
  /-- [LGT 257.2.a] Cuota defraudada determinada en el proceso penal. -/
  cuotaDefraudadaPenal : Centimos := 0
  /-- [LGT 257.1] Cuota liquidada en vía administrativa al amparo del art. 250.2. -/
  cuotaLiquidadaAdministrativa : Centimos := 0
  /-- [LGT 257.2.b] [LGT 257.2.c] La resolución judicial es firme. -/
  firmeza : Bool := false
  /-- [LGT 257.2.b] En el proceso penal no se aprecia finalmente la existencia de delito por inexistencia
  de la obligación tributaria. -/
  inexistenciaDeLaObligacionTributaria : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 257.2] Ajuste que procede practicar sobre la liquidación vinculada a delito. -/
inductive Ajuste2572 where
  /-- [LGT 257.2] La resolución penal no es firme: el ajuste queda pendiente de la resolución firme. -/
  | pendienteDeResolucionFirme
  /-- [LGT 257.2.a] Cuota defraudada idéntica: no es necesario modificar la liquidación. -/
  | sinModificacion
  /-- [LGT 257.2.a] Cuota defraudada distinta, en más o en menos: la liquidación debe modificarse. -/
  | modificacion
  /-- [LGT 257.2.b] Resolución firme que no aprecia delito por inexistencia de la obligación tributaria: la
  liquidación se anula y procede la devolución. -/
  | anulacionConDevolucion
  /-- [LGT 257.2.c] Resolución firme sin delito por otra causa: retroacción de las actuaciones. -/
  | retroaccionAlMomentoAnteriorALaPropuesta
  deriving Repr, DecidableEq

/-- [LGT 257.2] Ajuste de la liquidación: no se modifica si la cuota defraudada es idéntica
([LGT 257.2.a]); se modifica si difiere ([LGT 257.2.a]); se anula si en resolución firme no se aprecia
delito por inexistencia de la obligación tributaria ([LGT 257.2.b]); y se retrotraen las actuaciones si una
resolución firme no aprecia delito por otra causa ([LGT 257.2.c]). Mientras la resolución no sea firme el
ajuste queda pendiente: el art. 257.2.b) exige que la inexistencia se aprecie «finalmente» y el 257.2.c)
exige resolución firme. -/
def ResolucionJudicialPenal.ajuste (r : ResolucionJudicialPenal) : Ajuste2572 :=
  if r.condena then
    (if r.cuotaDefraudadaPenal = r.cuotaLiquidadaAdministrativa then .sinModificacion
     else .modificacion)
  else if r.inexistenciaDeLaObligacionTributaria then
    (if r.firmeza then .anulacionConDevolucion else .pendienteDeResolucionFirme)
  else if r.firmeza then .retroaccionAlMomentoAnteriorALaPropuesta
  else .pendienteDeResolucionFirme

/-- [LGT 257.2.a] Cuota exigible tras el ajuste: la liquidada si no hay modificación, la fijada en el
proceso penal si la hay, y cero si la liquidación se anula. -/
def ResolucionJudicialPenal.cuotaExigible (r : ResolucionJudicialPenal) : Centimos :=
  match r.ajuste with
  | .sinModificacion => r.cuotaLiquidadaAdministrativa
  | .modificacion => r.cuotaDefraudadaPenal
  | .anulacionConDevolucion => 0
  | .retroaccionAlMomentoAnteriorALaPropuesta => 0
  | .pendienteDeResolucionFirme => r.cuotaLiquidadaAdministrativa

/-- [LGT 257.2.a] [LGT 257.2.b] Procede devolución de ingresos, con reembolso del coste de las garantías,
si la liquidación se anula o si la cuota fijada en el proceso penal es inferior a la liquidada. -/
def ResolucionJudicialPenal.procedeDevolucion (r : ResolucionJudicialPenal) : Bool :=
  match r.ajuste with
  | .anulacionConDevolucion => true
  | .modificacion => r.cuotaDefraudadaPenal < r.cuotaLiquidadaAdministrativa
  | _ => false

/-- Una sentencia condenatoria con la misma cuota que la liquidación administrativa. -/
def sentenciaCuotaIdentica : ResolucionJudicialPenal :=
  { condena := true
    cuotaDefraudadaPenal := euros 100000
    cuotaLiquidadaAdministrativa := euros 100000
    firmeza := true }

/-- Resolución firme que no aprecia delito por inexistencia de la obligación tributaria. -/
def sentenciaSinObligacionTributaria : ResolucionJudicialPenal :=
  { condena := false
    firmeza := true
    inexistenciaDeLaObligacionTributaria := true }

example : sentenciaCuotaIdentica.ajuste = .sinModificacion := by decide
example : sentenciaCuotaIdentica.cuotaExigible = euros 100000 := by decide
example : sentenciaCuotaIdentica.procedeDevolucion = false := by decide
example : ({ sentenciaCuotaIdentica with cuotaDefraudadaPenal := euros 90000 } :
    ResolucionJudicialPenal).ajuste = .modificacion := by decide
example : ({ sentenciaCuotaIdentica with cuotaDefraudadaPenal := euros 90000 } :
    ResolucionJudicialPenal).procedeDevolucion = true := by decide
example : ({ sentenciaCuotaIdentica with condena := false, inexistenciaDeLaObligacionTributaria := true } :
    ResolucionJudicialPenal).ajuste = .anulacionConDevolucion := by decide
example : ({ sentenciaCuotaIdentica with condena := false, inexistenciaDeLaObligacionTributaria := true } :
    ResolucionJudicialPenal).cuotaExigible = 0 := by decide
example : sentenciaSinObligacionTributaria.ajuste = .anulacionConDevolucion := by decide
example : sentenciaSinObligacionTributaria.procedeDevolucion = true := by decide
example : ({ sentenciaSinObligacionTributaria with firmeza := false } :
    ResolucionJudicialPenal).ajuste = .pendienteDeResolucionFirme := by decide
example : ({ sentenciaSinObligacionTributaria with firmeza := false } :
    ResolucionJudicialPenal).procedeDevolucion = false := by decide
example : ({ sentenciaCuotaIdentica with condena := false } :
    ResolucionJudicialPenal).ajuste = .retroaccionAlMomentoAnteriorALaPropuesta := by decide
example : ({ sentenciaCuotaIdentica with condena := false, firmeza := false } :
    ResolucionJudicialPenal).ajuste = .pendienteDeResolucionFirme := by decide

/-- [LGT 257.2.a] Con una cuota defraudada idéntica a la liquidada no hay que modificar la liquidación.
-/
theorem cuota_identica_no_modifica (r : ResolucionJudicialPenal) (hcondena : r.condena = true)
    (hcuota : r.cuotaDefraudadaPenal = r.cuotaLiquidadaAdministrativa) :
    r.ajuste = .sinModificacion := by
  unfold ResolucionJudicialPenal.ajuste
  rw [ite_eq_left hcondena]
  rw [ite_eq_left hcuota]

theorem cuota_distinta_obliga_a_modificar (r : ResolucionJudicialPenal) (hcondena : r.condena = true)
    (hcuota : r.cuotaDefraudadaPenal ≠ r.cuotaLiquidadaAdministrativa) :
    r.ajuste = .modificacion := by
  unfold ResolucionJudicialPenal.ajuste
  rw [ite_eq_left hcondena]
  rw [ite_eq_right hcuota]

/-- [LGT 257.2.a] La sentencia condenatoria con una cuota distinta obliga a rectificar la liquidación,
que subsiste ajustada a la cuantía fijada en el proceso penal. -/
theorem la_condena_con_cuota_distinta_rectifica_la_liquidacion (r : ResolucionJudicialPenal)
    (hcondena : r.condena = true) (hcuota : r.cuotaDefraudadaPenal ≠ r.cuotaLiquidadaAdministrativa)
    (hnoSupera : r.cuotaDefraudadaPenal ≤ r.cuotaLiquidadaAdministrativa) :
    r.ajuste = .modificacion ∧ r.cuotaExigible = r.cuotaDefraudadaPenal ∧ r.procedeDevolucion = true := by
  have hajuste := cuota_distinta_obliga_a_modificar r hcondena hcuota
  have hmenor : r.cuotaDefraudadaPenal < r.cuotaLiquidadaAdministrativa :=
    Nat.lt_of_le_of_ne hnoSupera hcuota
  refine ⟨hajuste, ?_, ?_⟩
  · unfold ResolucionJudicialPenal.cuotaExigible
    rw [hajuste]
  · unfold ResolucionJudicialPenal.procedeDevolucion
    rw [hajuste]
    exact decide_eq_true hmenor

/-- [LGT 257.2.b] Si en resolución firme no se aprecia delito por inexistencia de la obligación tributaria,
la liquidación se anula y procede la devolución de ingresos. -/
theorem la_inexistencia_anula_la_liquidacion (r : ResolucionJudicialPenal)
    (hnocondena : r.condena = false) (hinexistencia : r.inexistenciaDeLaObligacionTributaria = true)
    (hfirmeza : r.firmeza = true) :
    r.ajuste = .anulacionConDevolucion ∧ r.cuotaExigible = 0 ∧ r.procedeDevolucion = true := by
  have hne : ¬ (r.condena = true) := by rw [hnocondena]; exact fun hh => Bool.noConfusion hh
  have hajuste : r.ajuste = .anulacionConDevolucion := by
    unfold ResolucionJudicialPenal.ajuste
    rw [ite_eq_right hne, ite_eq_left hinexistencia, ite_eq_left hfirmeza]
  refine ⟨hajuste, ?_, ?_⟩
  · unfold ResolucionJudicialPenal.cuotaExigible
    rw [hajuste]
  · unfold ResolucionJudicialPenal.procedeDevolucion
    rw [hajuste]

/-- [LGT 257.2.b] Si la inexistencia de la obligación tributaria no se ha apreciado todavía en resolución
firme, la liquidación no se anula: el ajuste queda pendiente y no procede devolución. -/
theorem la_inexistencia_sin_firmeza_no_anula (r : ResolucionJudicialPenal) (hnocondena : r.condena = false)
    (hinexistencia : r.inexistenciaDeLaObligacionTributaria = true) (hfirmeza : r.firmeza = false) :
    r.ajuste = .pendienteDeResolucionFirme ∧ r.cuotaExigible = r.cuotaLiquidadaAdministrativa ∧
      r.procedeDevolucion = false := by
  have hne : ¬ (r.condena = true) := by rw [hnocondena]; exact fun hh => Bool.noConfusion hh
  have hneFirmeza : ¬ (r.firmeza = true) := by rw [hfirmeza]; exact fun hh => Bool.noConfusion hh
  have hajuste : r.ajuste = .pendienteDeResolucionFirme := by
    unfold ResolucionJudicialPenal.ajuste
    rw [ite_eq_right hne, ite_eq_left hinexistencia, ite_eq_right hneFirmeza]
  refine ⟨hajuste, ?_, ?_⟩
  · unfold ResolucionJudicialPenal.cuotaExigible
    rw [hajuste]
  · unfold ResolucionJudicialPenal.procedeDevolucion
    rw [hajuste]

/-- [LGT 257.2.c] La retroacción exige resolución firme: sin firmeza la liquidación sigue pendiente del
proceso penal. -/
theorem la_retroaccion_exige_firmeza (r : ResolucionJudicialPenal) (hnocondena : r.condena = false)
    (hinexistencia : r.inexistenciaDeLaObligacionTributaria = false) (hfirmeza : r.firmeza = true) :
    r.ajuste = .retroaccionAlMomentoAnteriorALaPropuesta := by
  have hne : ¬ (r.condena = true) := by rw [hnocondena]; exact fun hh => Bool.noConfusion hh
  have hneInexistencia : ¬ (r.inexistenciaDeLaObligacionTributaria = true) := by
    rw [hinexistencia]; exact fun hh => Bool.noConfusion hh
  unfold ResolucionJudicialPenal.ajuste
  rw [ite_eq_right hne, ite_eq_right hneInexistencia, ite_eq_left hfirmeza]

/-- [LGT 257.2.c] Sin firmeza no hay retroacción: el ajuste queda pendiente de la resolución firme y la
liquidación administrativa sigue siendo la exigible. -/
theorem sin_firmeza_no_hay_retroaccion (r : ResolucionJudicialPenal) (hnocondena : r.condena = false)
    (hinexistencia : r.inexistenciaDeLaObligacionTributaria = false) (hfirmeza : r.firmeza = false) :
    r.ajuste = .pendienteDeResolucionFirme ∧ r.cuotaExigible = r.cuotaLiquidadaAdministrativa := by
  have hne : ¬ (r.condena = true) := by rw [hnocondena]; exact fun hh => Bool.noConfusion hh
  have hneInexistencia : ¬ (r.inexistenciaDeLaObligacionTributaria = true) := by
    rw [hinexistencia]; exact fun hh => Bool.noConfusion hh
  have hneFirmeza : ¬ (r.firmeza = true) := by rw [hfirmeza]; exact fun hh => Bool.noConfusion hh
  have hajuste : r.ajuste = .pendienteDeResolucionFirme := by
    unfold ResolucionJudicialPenal.ajuste
    rw [ite_eq_right hne, ite_eq_right hneInexistencia, ite_eq_right hneFirmeza]
  refine ⟨hajuste, ?_⟩
  unfold ResolucionJudicialPenal.cuotaExigible
  rw [hajuste]

/-- [LGT 257.2.a] La modificación no afecta a la validez de las actuaciones recaudatorias realizadas
respecto de la cuantía confirmada en el proceso penal. -/
def conservaLaRecaudacion (r : ResolucionJudicialPenal) : Bool :=
  match r.ajuste with
  | .modificacion => true
  | .sinModificacion => true
  | _ => false

/-- [LGT 257.2.a] La rectificación de la liquidación conserva los actos de recaudación. -/
theorem la_rectificacion_conserva_la_recaudacion (r : ResolucionJudicialPenal)
    (h : r.ajuste = .modificacion) : conservaLaRecaudacion r = true := by
  unfold conservaLaRecaudacion
  rw [h]

/-- [LGT 257.2.a] `true` si el ajuste deja a salvo la liquidación de los intereses de demora y los recargos
que correspondan. El art. 257.2.a) solo lo hace en el caso de cuota idéntica, en el que la liquidación no
se modifica «sin perjuicio» de esa liquidación; en los demás casos el precepto no dice nada y los recargos
y los intereses de demora se rigen por las reglas generales de la ley, que este módulo no calcula. -/
def salvaLaLiquidacionDeInteresesYRecargos2572a (r : ResolucionJudicialPenal) : Bool :=
  match r.ajuste with
  | .sinModificacion => true
  | _ => false

example : salvaLaLiquidacionDeInteresesYRecargos2572a sentenciaCuotaIdentica = true := by decide
example : salvaLaLiquidacionDeInteresesYRecargos2572a sentenciaSinObligacionTributaria = false := by decide

/-- [LGT 257.2.a] La sentencia condenatoria con cuota idéntica no modifica la liquidación, pero deja a salvo
la liquidación de los intereses de demora y recargos que correspondan. -/
theorem la_cuota_identica_salva_los_intereses_y_recargos (r : ResolucionJudicialPenal)
    (hcondena : r.condena = true) (hcuota : r.cuotaDefraudadaPenal = r.cuotaLiquidadaAdministrativa) :
    r.ajuste = .sinModificacion ∧ salvaLaLiquidacionDeInteresesYRecargos2572a r = true := by
  have hajuste := cuota_identica_no_modifica r hcondena hcuota
  refine ⟨hajuste, ?_⟩
  unfold salvaLaLiquidacionDeInteresesYRecargos2572a
  rw [hajuste]

/-- [LGT 257.2.a] Estado de los traslados del acuerdo de modificación de la liquidación. -/
structure TrasladosDelAcuerdo2572a where
  /-- Se ha trasladado al Tribunal competente para la ejecución. -/
  alTribunalCompetente : Bool := false
  /-- Se ha trasladado al obligado al pago. -/
  alObligadoAlPago : Bool := false
  /-- Se ha trasladado a las demás partes personadas en el procedimiento penal. -/
  aLasDemasPartesPersonadas : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 257.2.a] El acuerdo de modificación solo se traslada conforme al precepto si llega a los tres
destinatarios: el Tribunal competente para la ejecución, el obligado al pago y las demás partes personadas
en el procedimiento penal. -/
def TrasladosDelAcuerdo2572a.conforme (t : TrasladosDelAcuerdo2572a) : Prop :=
  t.alTribunalCompetente = true ∧ t.alObligadoAlPago = true ∧ t.aLasDemasPartesPersonadas = true

instance (t : TrasladosDelAcuerdo2572a) : Decidable t.conforme := by
  unfold TrasladosDelAcuerdo2572a.conforme; infer_instance

example : (⟨true, true, true⟩ : TrasladosDelAcuerdo2572a).conforme := by decide
example : ¬ (⟨true, true, false⟩ : TrasladosDelAcuerdo2572a).conforme := by decide

/-- [LGT 257.2.a] Omitir el traslado al Tribunal competente para la ejecución basta para que el acuerdo de
modificación no se tenga por trasladado conforme al precepto. -/
theorem sin_traslado_al_tribunal_el_acuerdo_no_es_conforme (t : TrasladosDelAcuerdo2572a)
    (h : t.alTribunalCompetente = false) : ¬ t.conforme := by
  unfold TrasladosDelAcuerdo2572a.conforme
  rintro ⟨halTribunal, _, _⟩
  rw [h] at halTribunal
  exact Bool.noConfusion halTribunal

/-- [LGT 257.2.c] La liquidación dictada tras la retroacción se sujeta al régimen de revisión del título
V, pero no pueden impugnarse los hechos considerados probados en la sentencia judicial. -/
def admiteImpugnacionDeLosHechosProbados (r : ResolucionJudicialPenal) : Bool :=
  match r.ajuste with
  | .retroaccionAlMomentoAnteriorALaPropuesta => false
  | _ => true

/-- [LGT 257.2.c] Tras la retroacción no pueden impugnarse los hechos declarados probados en la
sentencia. -/
theorem en_la_retroaccion_no_se_impugnan_los_hechos (r : ResolucionJudicialPenal)
    (h : r.ajuste = .retroaccionAlMomentoAnteriorALaPropuesta) :
    admiteImpugnacionDeLosHechosProbados r = false := by
  unfold admiteImpugnacionDeLosHechosProbados
  rw [h]

/-- [LGT 257.2.c] La liquidación que ponga fin al procedimiento reanudado tras la retroacción se sujeta al
régimen de revisión y recursos propio de toda liquidación tributaria: el título V. -/
def revisionTrasRetroaccion2572c : RegimenRevision := .tituloV

example : recurrible revisionTrasRetroaccion2572c = true := by decide
example : recurrible (revisionDe .vinculadaADelito) = false := by decide

/-- [LGT 257.2.c] La liquidación dictada tras la retroacción es una liquidación tributaria ordinaria a
efectos de impugnación —se sujeta al título V y es recurrible, frente a la irrecurribilidad de la
liquidación vinculada del art. 254.1—, pero en ella no pueden impugnarse los hechos que el juez penal
consideró probados. -/
theorem la_liquidacion_retroactuada_es_recurrible_sin_impugnar_los_hechos
    (r : ResolucionJudicialPenal) (h : r.ajuste = .retroaccionAlMomentoAnteriorALaPropuesta) :
    recurrible revisionTrasRetroaccion2572c = true ∧
      admiteImpugnacionDeLosHechosProbados r = false :=
  ⟨rfl, en_la_retroaccion_no_se_impugnan_los_hechos r h⟩

/-- [LGT 257.2.c] Plazo del procedimiento tras la retroacción: el periodo que reste del art. 150.1 o seis
meses si es superior, desde la recepción del expediente por el órgano competente. -/
def plazoTrasRetroaccion2572c (restante : Nat) : Nat := plazoRestanteOSeisMeses restante

/-- [LGT 257.2.c] La retroacción del art. 257.2.c) concede el mismo plazo mínimo de seis meses que la del
art. 253.2. -/
theorem la_retroaccion_del_257_concede_seis_meses (restante : Nat) :
    plazoTrasRetroaccion2572c restante = plazoTrasRetroaccion2532 restante := rfl

/-! ### Responsables de la deuda liquidada (art. 258) -/

/-- [LGT 258.1] Persona que puede ser declarada responsable solidaria de la deuda liquidada conforme al
art. 250.2. -/
structure Colaborador where
  /-- Hubiera sido causante o hubiese colaborado activamente en los actos que dan lugar a la liquidación.
  -/
  causanteOColaboradorActivo : Bool := false
  /-- Se encuentra imputado en el proceso penal iniciado por el delito denunciado. -/
  imputadoEnElProcesoPenal : Bool := false
  /-- Ha sido condenado como consecuencia de ese proceso. -/
  condenadoEnElProcesoPenal : Bool := false
  /-- Los datos, pruebas o circunstancias del procedimiento de liquidación se han incorporado formalmente
  al procedimiento de responsabilidad antes de la propuesta de resolución. -/
  datosIncorporadosAntesDeLaPropuesta : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 258.1] Es responsable solidario quien fue causante o colaboró activamente en los actos que dan
lugar a la liquidación y está imputado en el proceso penal o ha sido condenado en él. -/
def Colaborador.esResponsableSolidario (c : Colaborador) : Prop :=
  c.causanteOColaboradorActivo = true ∧
    (c.imputadoEnElProcesoPenal = true ∨ c.condenadoEnElProcesoPenal = true)

instance (c : Colaborador) : Decidable c.esResponsableSolidario := by
  unfold Colaborador.esResponsableSolidario; infer_instance

/-- [LGT 258.1] La declaración de responsabilidad exige además que los datos del procedimiento de
liquidación se hayan incorporado formalmente antes de la propuesta de resolución. -/
def Colaborador.declaracionConforme (c : Colaborador) : Prop :=
  c.esResponsableSolidario ∧ c.datosIncorporadosAntesDeLaPropuesta = true

instance (c : Colaborador) : Decidable c.declaracionConforme := by
  unfold Colaborador.declaracionConforme; infer_instance

example : (⟨true, true, false, true⟩ : Colaborador).declaracionConforme := by decide
example : (⟨true, false, true, true⟩ : Colaborador).declaracionConforme := by decide
example : ¬ (⟨false, true, true, true⟩ : Colaborador).declaracionConforme := by decide
example : ¬ (⟨true, true, true, false⟩ : Colaborador).declaracionConforme := by decide

/-- [LGT 258.1] El mero tercero que no fue causante ni colaboró activamente no responde de la deuda
liquidada. -/
theorem el_mero_tercero_no_responde (c : Colaborador) (h : c.causanteOColaboradorActivo = false) :
    ¬ c.esResponsableSolidario := by
  unfold Colaborador.esResponsableSolidario
  rintro ⟨hactivo, _⟩
  rw [h] at hactivo
  exact Bool.noConfusion hactivo

/-- [LGT 258.1] El colaborador activo imputado en el proceso penal responde solidariamente. -/
theorem el_colaborador_imputado_responde (c : Colaborador) (hactivo : c.causanteOColaboradorActivo = true)
    (himputado : c.imputadoEnElProcesoPenal = true) : c.esResponsableSolidario :=
  ⟨hactivo, Or.inl himputado⟩

/-- [LGT 258.1] Sin incorporación formal de los datos antes de la propuesta de resolución no hay
declaración de responsabilidad válida, aunque el colaborador esté imputado. -/
theorem sin_datos_incorporados_no_hay_declaracion (c : Colaborador)
    (h : c.datosIncorporadosAntesDeLaPropuesta = false) : ¬ c.declaracionConforme := by
  unfold Colaborador.declaracionConforme
  rintro ⟨_, hdatos⟩
  rw [h] at hdatos
  exact Bool.noConfusion hdatos

/-- [LGT 258.4] El sobreseimiento o la absolución en el proceso penal anula la declaración de
responsabilidad. -/
def Colaborador.responsabilidadSubsiste (c : Colaborador) (sobreseimientoOAbsolucion : Bool) : Prop :=
  c.esResponsableSolidario ∧ sobreseimientoOAbsolucion = false

instance (c : Colaborador) (s : Bool) : Decidable (c.responsabilidadSubsiste s) := by
  unfold Colaborador.responsabilidadSubsiste; infer_instance

/-- [LGT 258.4] Mientras no haya sobreseimiento ni absolución la responsabilidad subsiste; acordado
cualquiera de ellos, la declaración de responsabilidad del art. 258.1 se anula y procede la devolución.
-/
theorem el_sobreseimiento_anula_la_responsabilidad (c : Colaborador) (h : c.esResponsableSolidario) :
    c.responsabilidadSubsiste false ∧ ¬ c.responsabilidadSubsiste true := by
  refine ⟨⟨h, rfl⟩, ?_⟩
  unfold Colaborador.responsabilidadSubsiste
  rintro ⟨_, hno⟩
  exact Bool.noConfusion hno

/-- [LGT 258.3] Objeto impugnable en el recurso o reclamación contra el acuerdo de declaración de
responsabilidad del art. 258.1. -/
inductive ObjetoImpugnable where
  /-- El alcance global de la responsabilidad. -/
  | alcanceGlobalDeLaResponsabilidad
  /-- Los elementos singulares de la liquidación. -/
  | elementosSingularesDeLaLiquidacion
  /-- La cuota imputada a cada responsable. -/
  | cuotaImputadaACadaResponsable
  deriving Repr, DecidableEq

/-- [LGT 258.3] En el recurso o reclamación contra el acuerdo de responsabilidad solo puede impugnarse el
alcance global de la responsabilidad. -/
def impugnable : ObjetoImpugnable → Bool
  | .alcanceGlobalDeLaResponsabilidad => true
  | .elementosSingularesDeLaLiquidacion => false
  | .cuotaImputadaACadaResponsable => false

example : impugnable .alcanceGlobalDeLaResponsabilidad = true := by decide
example : impugnable .cuotaImputadaACadaResponsable = false := by decide

/-- [LGT 258.3] Ni los elementos singulares de la liquidación ni la cuota de cada responsable son
impugnables en el recurso contra el acuerdo de responsabilidad. -/
theorem solo_se_impugna_el_alcance_global (o : ObjetoImpugnable) (h : impugnable o = true) :
    o = .alcanceGlobalDeLaResponsabilidad := by
  cases o with
  | alcanceGlobalDeLaResponsabilidad => rfl
  | elementosSingularesDeLaLiquidacion => exact absurd h (by decide)
  | cuotaImputadaACadaResponsable => exact absurd h (by decide)

/-- [LGT 258.5] Interrumpido el plazo de prescripción para un obligado tributario, el efecto se extiende a
todos los demás obligados, incluidos los responsables. -/
def prescripcionInterrumpidaPara (interrumpidaParaUno : Bool) (_esResponsable : Bool) : Bool :=
  interrumpidaParaUno

example : prescripcionInterrumpidaPara true true = true := by decide
example : prescripcionInterrumpidaPara true false = true := by decide

/-- [LGT 258.5] La interrupción de la prescripción lograda frente a un obligado alcanza también al
responsable del art. 258.1. -/
theorem la_interrupcion_alcanza_al_responsable (interrumpidaParaUno : Bool)
    (h : interrumpidaParaUno = true) :
    prescripcionInterrumpidaPara interrumpidaParaUno true = true := h

/-- [LGT 258.6] Órgano competente para dictar los acuerdos de declaración de responsabilidad de los
apartados 1 y 2: el órgano de recaudación. -/
inductive OrganoTributario where
  /-- El órgano de recaudación. -/
  | recaudacion
  /-- El órgano de inspección. -/
  | inspeccion
  /-- El órgano de gestión. -/
  | gestion
  deriving Repr, DecidableEq

/-- [LGT 258.6] La competencia para declarar la responsabilidad del art. 258 corresponde al órgano de
recaudación, no al de inspección ni al de gestión. -/
def competenteParaDeclararResponsabilidad : OrganoTributario → Bool
  | .recaudacion => true
  | _ => false

example : competenteParaDeclararResponsabilidad .recaudacion = true := by decide
example : competenteParaDeclararResponsabilidad .inspeccion = false := by decide

/-- [LGT 258.6] Solo el órgano de recaudación es competente para dictar el acuerdo de responsabilidad. -/
theorem solo_recaudacion_declara_la_responsabilidad (o : OrganoTributario)
    (h : competenteParaDeclararResponsabilidad o = true) : o = .recaudacion := by
  cases o with
  | recaudacion => rfl
  | inspeccion => exact absurd h (by decide)
  | gestion => exact absurd h (by decide)

/-- [LGT 258.7] El plazo del procedimiento de declaración de responsabilidad se suspende desde la
presentación de la denuncia o querella hasta la imputación formal de los encausados. -/
def plazoSuspendido2587 (denunciaPresentada : Bool) (imputacionFormal : Bool) : Bool :=
  denunciaPresentada && !imputacionFormal

example : plazoSuspendido2587 true false = true := by decide
example : plazoSuspendido2587 true true = false := by decide
example : plazoSuspendido2587 false false = false := by decide

/-- [LGT 258.7] Presentada la denuncia o querella y aún sin imputación formal, el plazo del procedimiento
de responsabilidad está suspendido. -/
theorem la_denuncia_suspende_el_plazo (denunciaPresentada : Bool)
    (h : denunciaPresentada = true) : plazoSuspendido2587 denunciaPresentada false = true := by
  unfold plazoSuspendido2587
  rw [h]
  rfl

/-- [LGT 258.7] Producida la imputación formal cesa la suspensión del plazo. -/
theorem la_imputacion_formal_reanuda_el_plazo (denunciaPresentada : Bool) :
    plazoSuspendido2587 denunciaPresentada true = false := by
  unfold plazoSuspendido2587
  simp

/-- [LGT 258.7] A las medidas cautelares del procedimiento de responsabilidad les es de aplicación el
art. 81.6.e); se registra la remisión. -/
def aplicaArt816e2587 : Bool := true

/-- [LGT 258.2] En las liquidaciones del art. 250.2 también resultan de aplicación los supuestos de
responsabilidad del art. 42.2. -/
def aplicaArt4222582 : Bool := true

/-- [LGT 258.2] [LGT 258.7] Las dos remisiones del art. 258 (arts. 42.2 y 81.6.e)) están activas para la
deuda liquidada conforme al art. 250.2. -/
theorem las_remisiones_del_258_estan_activas :
    aplicaArt4222582 = true ∧ aplicaArt816e2587 = true := ⟨rfl, rfl⟩

/-! ### Especialidades de la deuda aduanera (art. 259) -/

/-- [LGT 259.3] Plazo de prescripción del delito contra la Hacienda de la Unión Europea: cinco o diez
años según el supuesto. -/
def plazoPrescripcionDelitoUE (agravado : Bool) : Nat := if agravado then 10 else 5

/-- [LGT 259.3.a] [LGT 259.3.b] Plazo para practicar y notificar la liquidación de la deuda aduanera: los
cinco o diez años de prescripción del delito desde el nacimiento de la deuda si la liquidación es
posible, y tres años desde la incoación de la causa sin secreto o desde la firmeza de la resolución
penal si no lo es o si la liquidación debe ajustarse a la cuantía fijada en el proceso penal. -/
def plazoLiquidacionAduanera (posibleLiquidar : Bool) (agravado : Bool) : Nat :=
  if posibleLiquidar then plazoPrescripcionDelitoUE agravado else 3

example : plazoLiquidacionAduanera true false = 5 := by decide
example : plazoLiquidacionAduanera true true = 10 := by decide
example : plazoLiquidacionAduanera false false = 3 := by decide

/-- [LGT 259.3.b] Cuando la liquidación no es posible o debe ajustarse a la cuota penal, el plazo es de
tres años cualquiera que sea la prescripción del delito. -/
theorem el_plazo_de_tres_anios_es_independiente_del_delito (agravado : Bool) :
    plazoLiquidacionAduanera false agravado = 3 := by
  unfold plazoLiquidacionAduanera
  rw [ite_eq_right (by decide)]

/-- [LGT 259.3.a] Si la liquidación es posible, el plazo es el de prescripción del delito y nunca se
reduce a tres años. -/
theorem el_plazo_sigue_al_delito_si_se_puede_liquidar (agravado : Bool) :
    plazoLiquidacionAduanera true agravado ≠ 3 := by
  unfold plazoLiquidacionAduanera
  rw [ite_eq_left rfl]
  unfold plazoPrescripcionDelitoUE
  cases agravado with
  | true =>
    rw [ite_eq_left rfl]
    exact fun hh => absurd hh (by decide)
  | false =>
    rw [ite_eq_right (by decide)]
    exact fun hh => absurd hh (by decide)

/-- [LGT 259.4] Los arts. 251 y 253 no despliegan sus efectos de interrupción de plazos o de
procedimientos en el supuesto del art. 259.3.b): allí solo rige el plazo de tres años. -/
def interrumpePlazos2594 (supuesto2593b : Bool) : Bool := !supuesto2593b

example : interrumpePlazos2594 true = false := by decide
example : interrumpePlazos2594 false = true := by decide

/-- [LGT 259.4] En el supuesto de la letra b) del art. 259.3 no hay interrupción de plazos: el plazo de
tres años corre desde la incoación sin secreto o desde la firmeza. -/
theorem el_supuesto_de_tres_anios_no_interrumpe :
    interrumpePlazos2594 true = false := rfl

/-- [LGT 259.5] Circunstancias y trámites de la inspección cuando procede liquidar deuda aduanera en
supuestos de delito contra la Hacienda pública. -/
structure TramitacionAduanera where
  /-- [LGT 259.5.a] La tramitación de la liquidación puede ocasionar la prescripción del delito. -/
  riesgoPrescripcionDelito : Bool := false
  /-- [LGT 259.5.a] Se remite el tanto de culpa antes de practicar la liquidación administrativa. -/
  remisionPreviaDelTantoDeCulpa : Bool := false
  /-- [LGT 259.5.b] La autoridad judicial incoe la causa sin secreto para las partes personadas. -/
  autoridadJudicialIncoaSinSecreto : Bool := false
  /-- [LGT 259.5.c] El obligado solicita la suspensión de la ejecución prestando garantía o dispensa. -/
  solicitaSuspensionConGarantia : Bool := false
  /-- [LGT 259.5.d] La Administración resuelve manteniendo inalterada o rectificando la liquidación. -/
  resuelveManteniendoORectificando : Bool := false
  /-- [LGT 259.5.d] Se mantienen los actos de recaudación previamente realizados. -/
  conservaLosActosDeRecaudacion : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 259.5.a] Con riesgo de prescripción del delito la remisión del tanto de culpa puede realizarse
antes de practicar la liquidación administrativa. -/
def TramitacionAduanera.remisionPreviaAdmisible (t : TramitacionAduanera) : Prop :=
  t.riesgoPrescripcionDelito = true → t.remisionPreviaDelTantoDeCulpa = true

instance (t : TramitacionAduanera) : Decidable t.remisionPreviaAdmisible := by
  unfold TramitacionAduanera.remisionPreviaAdmisible; infer_instance

/-- [LGT 259.5.b] El procedimiento administrativo se reanuda cuando la autoridad judicial incoe la causa
sin secreto para las partes personadas. -/
def TramitacionAduanera.seReanuda (t : TramitacionAduanera) : Prop :=
  t.autoridadJudicialIncoaSinSecreto = true

instance (t : TramitacionAduanera) : Decidable t.seReanuda := by
  unfold TramitacionAduanera.seReanuda; infer_instance

/-- [LGT 259.5.c] El período voluntario comienza con la notificación de la liquidación y el obligado
puede pedir la suspensión de la ejecución hasta la admisión de la denuncia o querella prestando garantía
o dispensa. -/
def TramitacionAduanera.suspensionDeLaEjecucion (t : TramitacionAduanera) : Prop :=
  t.solicitaSuspensionConGarantia = true

instance (t : TramitacionAduanera) : Decidable t.suspensionDeLaEjecucion := by
  unfold TramitacionAduanera.suspensionDeLaEjecucion; infer_instance

/-- [LGT 259.5.d] Tras la inadmisión de la denuncia o querella la Administración resuelve manteniendo o
rectificando la liquidación y conservando los actos de recaudación, sin perjuicio de adaptar las trabas
y embargos. -/
def TramitacionAduanera.conformeTrasInadmision (t : TramitacionAduanera) : Prop :=
  t.resuelveManteniendoORectificando = true ∧ t.conservaLosActosDeRecaudacion = true

instance (t : TramitacionAduanera) : Decidable t.conformeTrasInadmision := by
  unfold TramitacionAduanera.conformeTrasInadmision; infer_instance

example : (⟨true, true, false, false, true, true⟩ : TramitacionAduanera).remisionPreviaAdmisible := by decide
example : ¬ (⟨true, false, false, false, true, true⟩ : TramitacionAduanera).remisionPreviaAdmisible := by decide
example : (⟨false, false, true, false, false, false⟩ : TramitacionAduanera).seReanuda := by decide
example : (⟨false, false, false, true, false, false⟩ : TramitacionAduanera).suspensionDeLaEjecucion := by decide
example : (⟨false, false, false, false, true, true⟩ : TramitacionAduanera).conformeTrasInadmision := by decide

/-- [LGT 259.5.a] Apreciado el riesgo de prescripción del delito, la remisión del tanto de culpa debe ser
previa a la liquidación. -/
theorem en_aduanas_se_remite_antes_de_liquidar (t : TramitacionAduanera)
    (hriesgo : t.riesgoPrescripcionDelito = true) (h : t.remisionPreviaAdmisible) :
    t.remisionPreviaDelTantoDeCulpa = true := h hriesgo

/-- [LGT 259.5.d] Sin resolución que mantenga o rectifique la liquidación y sin conservación de los actos
de recaudación, el régimen de la inadmisión no es conforme. -/
theorem sin_conservacion_no_hay_conformidad (t : TramitacionAduanera)
    (h : t.conservaLosActosDeRecaudacion = false) : ¬ t.conformeTrasInadmision := by
  unfold TramitacionAduanera.conformeTrasInadmision
  rintro ⟨_, hconserva⟩
  rw [h] at hconserva
  exact Bool.noConfusion hconserva

/-- [LGT 259.6] En los supuestos del art. 257.2.c) se aplica el apartado 5.d) del art. 259. -/
def aplicaElApartado5d (ajuste : Ajuste2572) : Bool :=
  match ajuste with
  | .retroaccionAlMomentoAnteriorALaPropuesta => true
  | _ => false

example : aplicaElApartado5d .retroaccionAlMomentoAnteriorALaPropuesta = true := by decide
example : aplicaElApartado5d .sinModificacion = false := by decide

/-- [LGT 259.6] La retroacción del art. 257.2.c) sobre deuda aduanera se tramita con el régimen de la
letra d) del art. 259.5. -/
theorem la_retroaccion_aduanera_usa_el_apartado_5d :
    aplicaElApartado5d .retroaccionAlMomentoAnteriorALaPropuesta = true := rfl

/-! ## Título VII. Recuperación de ayudas de Estado que afecten al ámbito tributario (arts. 260 a 271)
-/

/-! ### Ámbito, competencia y principios (arts. 260 y 261) -/

/-- [LGT 260.1] Sujeto a quien corresponde la ejecución de las decisiones de recuperación de ayudas de
Estado que afecten al ámbito tributario. -/
inductive SujetoCompetente2601 where
  /-- La Administración Tributaria. -/
  | administracionTributaria
  /-- Cualquier otro poder público. -/
  | otroPoderPublico
  deriving Repr, DecidableEq

/-- [LGT 260.1] La ejecución de las decisiones de recuperación corresponde a la Administración Tributaria.
-/
def ejecutaLaRecuperacion : SujetoCompetente2601 → Bool
  | .administracionTributaria => true
  | .otroPoderPublico => false

example : ejecutaLaRecuperacion .administracionTributaria = true := by decide
example : ejecutaLaRecuperacion .otroPoderPublico = false := by decide

/-- [LGT 260.1] Ningún otro poder público ejecuta las decisiones de recuperación en el ámbito tributario.
-/
theorem solo_la_administracion_tributaria_ejecuta (s : SujetoCompetente2601)
    (h : ejecutaLaRecuperacion s = true) : s = .administracionTributaria := by
  cases s with
  | administracionTributaria => rfl
  | otroPoderPublico => exact absurd h (by decide)

/-- [LGT 260.2] Materia en la que se encuadra el ejercicio de las actividades de ejecución de la decisión
de recuperación. -/
inductive Materia where
  /-- Aplicación de los tributos. -/
  | aplicacionDeLosTributos
  /-- Cualquier otra materia. -/
  | otraMateria
  deriving Repr, DecidableEq

/-- [LGT 260.2] La ejecución de las decisiones de recuperación y las actuaciones de los obligados
derivadas de ellas son aplicación de los tributos. -/
def materiaDeLaRecuperacion : Materia := .aplicacionDeLosTributos

/-- [LGT 260.2] La recuperación de ayudas de Estado es aplicación de los tributos, con el régimen general
de los procedimientos tributarios. -/
theorem la_recuperacion_es_aplicacion_de_los_tributos :
    materiaDeLaRecuperacion = .aplicacionDeLosTributos := rfl

/-- [LGT 260.3] El título VII se aplica también a cualquier supuesto en que, en cumplimiento del Derecho
de la Unión Europea, proceda exigir el reintegro de cantidades percibidas como ayuda de Estado. -/
def aplicaElTituloVII (reintegroProcedentePorElDerechoDeLaUnion : Bool) : Bool :=
  reintegroProcedentePorElDerechoDeLaUnion

example : aplicaElTituloVII true = true := by decide
example : aplicaElTituloVII false = false := by decide

/-- [LGT 260.3] Cuando el Derecho de la Unión exige el reintegro, se aplica el título VII aunque no haya
una decisión de recuperación previa. -/
theorem el_titulo_vii_cubre_todo_reintegro (reintegroProcedente : Bool)
    (h : reintegroProcedente = true) : aplicaElTituloVII reintegroProcedente = true := by
  unfold aplicaElTituloVII
  exact h

/-- [LGT 260.4] Ayuda de Estado percibida por un obligado y su situación de reembolso. -/
structure AyudaDeEstado where
  /-- Se ha percibido una ayuda de Estado. -/
  percibida : Bool := false
  /-- La ayuda fue declarada ilegal e incompatible con el mercado interior. -/
  declaradaIlegalEIncompatible : Bool := false
  /-- Existe una orden de recuperación pendiente tras una decisión previa de la Comisión. -/
  ordenDeRecuperacionPendiente : Bool := false
  /-- La ayuda ha sido reembolsada. -/
  reembolsada : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 260.4] No puede disfrutar de beneficios fiscales que constituyan ayudas estatales quien haya
percibido ayudas declaradas ilegales e incompatibles con una orden de recuperación pendiente mientras no
las haya reembolsado. -/
def AyudaDeEstado.impideBeneficioFiscal (a : AyudaDeEstado) : Prop :=
  a.percibida = true ∧ a.declaradaIlegalEIncompatible = true ∧
    a.ordenDeRecuperacionPendiente = true ∧ a.reembolsada = false

instance (a : AyudaDeEstado) : Decidable a.impideBeneficioFiscal := by
  unfold AyudaDeEstado.impideBeneficioFiscal; infer_instance

example : (⟨true, true, true, false⟩ : AyudaDeEstado).impideBeneficioFiscal := by decide
example : ¬ (⟨true, true, true, true⟩ : AyudaDeEstado).impideBeneficioFiscal := by decide
example : ¬ (⟨true, true, false, false⟩ : AyudaDeEstado).impideBeneficioFiscal := by decide
example : ¬ (⟨false, true, true, false⟩ : AyudaDeEstado).impideBeneficioFiscal := by decide

/-- [LGT 260.4] El reembolso levanta la prohibición de disfrutar de beneficios fiscales. -/
theorem el_reembolso_levanta_la_prohibicion (a : AyudaDeEstado)
    (h : a.reembolsada = true) : ¬ a.impideBeneficioFiscal := by
  unfold AyudaDeEstado.impideBeneficioFiscal
  rintro ⟨_, _, _, hno⟩
  rw [h] at hno
  exact Bool.noConfusion hno

/-- [LGT 260.4] Con orden de recuperación pendiente y sin reembolso, el beneficio fiscal está vedado si la
ayuda fue declarada ilegal e incompatible. -/
theorem con_orden_pendiente_no_hay_beneficio (a : AyudaDeEstado)
    (hpercibida : a.percibida = true) (hilegal : a.declaradaIlegalEIncompatible = true)
    (horden : a.ordenDeRecuperacionPendiente = true) (hsingreso : a.reembolsada = false) :
    a.impideBeneficioFiscal := ⟨hpercibida, hilegal, horden, hsingreso⟩

/-- [LGT 261.1] Procedimientos de ejecución de las decisiones de recuperación de ayudas de Estado. -/
inductive ProcedimientoRecuperacion where
  /-- [LGT 261.1.a] Procedimiento de recuperación en supuestos de regularización de los elementos de la
  obligación tributaria afectados por la decisión (capítulo II). -/
  | regularizacionDeElementos
  /-- [LGT 261.1.b] Procedimiento de recuperación en otros supuestos (capítulo III). -/
  | otrosSupuestos
  /-- [LGT 261.2] Procedimiento de inspección cuando el alcance excede del art. 265.1. -/
  | inspeccion
  deriving Repr, DecidableEq

/-- [LGT 261.1] [LGT 261.2] [LGT 269.1] Procedimiento aplicable a la ejecución de la decisión: el de otros
supuestos si la ejecución no implica regularizar una obligación tributaria; si la implica, el de
regularización de elementos, salvo que el alcance exceda del art. 265.1, en cuyo caso se acude al
procedimiento de inspección. -/
def procedimientoAplicable (implicaRegularizacionDeUnaObligacion : Bool)
    (excedeElAlcanceDelArticulo2651 : Bool) : ProcedimientoRecuperacion :=
  if implicaRegularizacionDeUnaObligacion then
    (if excedeElAlcanceDelArticulo2651 then .inspeccion else .regularizacionDeElementos)
  else .otrosSupuestos

example : procedimientoAplicable true false = .regularizacionDeElementos := by decide
example : procedimientoAplicable true true = .inspeccion := by decide
example : procedimientoAplicable false true = .otrosSupuestos := by decide

/-- [LGT 269.1] Si la ejecución de la decisión no implica regularizar una obligación tributaria, el
procedimiento es el del capítulo III (otros supuestos). -/
theorem sin_regularizacion_va_al_capitulo_iii :
    procedimientoAplicable false true = .otrosSupuestos := by
  unfold procedimientoAplicable
  rw [ite_eq_right (by decide)]

/-- [LGT 261.2] Si la regularización excede del alcance del art. 265.1, se acude al procedimiento de
inspección. -/
theorem el_exceso_de_alcance_lleva_a_inspeccion :
    procedimientoAplicable true true = .inspeccion := by
  unfold procedimientoAplicable
  rw [ite_eq_left rfl, ite_eq_left rfl]

/-- [LGT 261.2] En el procedimiento de inspección se separan en liquidaciones diferentes los elementos a
los que se refiere la decisión y los no vinculados a la misma. -/
def numeroLiquidacionesInspeccion (afectados : Bool) (noVinculados : Bool) : Nat :=
  (if afectados then 1 else 0) + (if noVinculados then 1 else 0)

example : numeroLiquidacionesInspeccion true true = 2 := by decide
example : numeroLiquidacionesInspeccion true false = 1 := by decide

/-- [LGT 261.2] Con elementos afectados y no afectados por la decisión procede dictar dos liquidaciones.
-/
theorem la_inspeccion_separa_dos_liquidaciones :
    numeroLiquidacionesInspeccion true true = 2 := by
  unfold numeroLiquidacionesInspeccion
  rw [ite_eq_left rfl]

/-! ### Prescripción especial de diez años (art. 262) -/

/-- [LGT 262.1] Plazo de prescripción del derecho de la Administración a determinar y exigir el pago de la
deuda tributaria que resulte de la ejecución de la decisión de recuperación: diez años. -/
def plazoPrescripcion262 : Nat := 10

/-- [LGT 262.2] [LGT 262.3] [LGT 262.4] Curso del plazo de prescripción del art. 262. -/
structure CursoPrescripcion262 where
  /-- [LGT 262.2] Años transcurridos desde el día siguiente a aquel en que la aplicación de la ayuda
  surtió efectos jurídicos conforme a la normativa tributaria. -/
  aniosDesdeLosEfectosDeLaAyuda : Nat := 0
  /-- Años transcurridos desde la notificación de la decisión de recuperación. -/
  aniosDesdeLaNotificacionDeLaDecision : Nat := 0
  /-- [LGT 262.4] Años en que el plazo ha estado suspendido por un procedimiento ante el Tribunal de
  Justicia de la Unión Europea. -/
  aniosSuspendidosAnteElTJUE : Nat := 0
  /-- [LGT 262.3] Se ha producido alguna de las causas de interrupción del apartado 3. -/
  huboInterrupcion : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 262.1] [LGT 262.2] [LGT 262.3] [LGT 262.4] El derecho a determinar y exigir la deuda prescribe a
los diez años, contados desde el día siguiente a aquel en que surtió efectos la aplicación de la ayuda
—según el criterio adoptado—, ampliados por el tiempo de suspensión ante el Tribunal de Justicia de la
Unión Europea y sin que la interrupción del apartado 3 permita tener por transcurrido el plazo. -/
def CursoPrescripcion262.prescrito (c : Criterios) (k : CursoPrescripcion262) : Prop :=
  k.huboInterrupcion = false ∧
    (if c.diesAQuoDesdeLaAplicacion then k.aniosDesdeLosEfectosDeLaAyuda
     else k.aniosDesdeLaNotificacionDeLaDecision) ≥
      plazoPrescripcion262 + k.aniosSuspendidosAnteElTJUE

instance (c : Criterios) (k : CursoPrescripcion262) : Decidable (k.prescrito c) := by
  unfold CursoPrescripcion262.prescrito; infer_instance

example : (⟨10, 0, 0, false⟩ : CursoPrescripcion262).prescrito {} := by decide
example : ¬ (⟨9, 0, 0, false⟩ : CursoPrescripcion262).prescrito {} := by decide
example : ¬ (⟨9, 0, 1, false⟩ : CursoPrescripcion262).prescrito {} := by decide
example : ¬ (⟨15, 0, 0, true⟩ : CursoPrescripcion262).prescrito {} := by decide
example : (⟨11, 2, 0, false⟩ : CursoPrescripcion262).prescrito {} := by decide
example : ¬ (⟨11, 2, 0, false⟩ : CursoPrescripcion262).prescrito { diesAQuoDesdeLaAplicacion := false } := by
  decide

/-- [LGT 262.1] El plazo de prescripción de la recuperación de ayudas de Estado es de diez años, más del
doble de los cuatro años del régimen general del art. 66.a). -/
theorem la_prescripcion_de_ayudas_es_de_diez_anios :
    plazoPrescripcion262 = 10 ∧ 4 < plazoPrescripcion262 := ⟨rfl, by decide⟩

/-- [LGT 262.1] Antes de los diez años, sin suspensión ni interrupción, el derecho a determinar y exigir
la deuda no ha prescrito. -/
theorem no_prescribe_antes_de_diez_anios (c : Criterios) (k : CursoPrescripcion262)
    (hanios : k.aniosDesdeLosEfectosDeLaAyuda < plazoPrescripcion262)
    (hdecision : k.aniosDesdeLaNotificacionDeLaDecision < plazoPrescripcion262)
    (hsuspension : k.aniosSuspendidosAnteElTJUE = 0) : ¬ k.prescrito c := by
  unfold CursoPrescripcion262.prescrito
  rintro ⟨_, hplazo⟩
  rw [hsuspension, Nat.add_zero] at hplazo
  by_cases h : c.diesAQuoDesdeLaAplicacion = true
  · rw [ite_eq_left h] at hplazo
    exact absurd hplazo (Nat.not_le.mpr hanios)
  · rw [ite_eq_right h] at hplazo
    exact absurd hplazo (Nat.not_le.mpr hdecision)

/-- [LGT 262.1] A los diez años de la aplicación de la ayuda, sin interrupción ni suspensión, el derecho a
determinar y exigir la deuda ha prescrito. -/
theorem prescribe_a_los_diez_anios (k : CursoPrescripcion262)
    (hsinInterrupcion : k.huboInterrupcion = false) (hsuspension : k.aniosSuspendidosAnteElTJUE = 0)
    (hanios : k.aniosDesdeLosEfectosDeLaAyuda = plazoPrescripcion262) :
    k.prescrito { diesAQuoDesdeLaAplicacion := true } := by
  unfold CursoPrescripcion262.prescrito
  refine ⟨hsinInterrupcion, ?_⟩
  rw [hsuspension, Nat.add_zero, ite_eq_left rfl, hanios]
  exact Nat.le_refl plazoPrescripcion262

/-- [LGT 262.3] Ninguna de las causas de interrupción permite tener por transcurrido el plazo. -/
theorem la_interrupcion_impide_la_prescripcion (c : Criterios) (k : CursoPrescripcion262)
    (h : k.huboInterrupcion = true) : ¬ k.prescrito c := by
  unfold CursoPrescripcion262.prescrito
  rintro ⟨hno, _⟩
  rw [h] at hno
  exact Bool.noConfusion hno

/-- [LGT 262.4] Un año de suspensión ante el Tribunal de Justicia de la Unión Europea basta para que a los
diez años no haya prescrito el derecho. -/
theorem la_suspension_ante_el_tjue_retrasa_la_prescripcion (k : CursoPrescripcion262)
    (hsuspension : k.aniosSuspendidosAnteElTJUE = 1)
    (hanios : k.aniosDesdeLosEfectosDeLaAyuda = plazoPrescripcion262) :
    ¬ k.prescrito { diesAQuoDesdeLaAplicacion := true } := by
  intro hp
  have hplazo := hp.2
  rw [hsuspension, hanios, ite_eq_left rfl] at hplazo
  exact absurd hplazo (by decide)

/-- [LGT 262.2] El día inicial del cómputo cambia el resultado: con once años desde los efectos y dos desde
la notificación de la decisión, la lectura literal tiene por prescrito el derecho y la alternativa no. -/
theorem el_dies_a_quo_cambia_el_resultado :
    (⟨11, 2, 0, false⟩ : CursoPrescripcion262).prescrito {} ∧
      ¬ (⟨11, 2, 0, false⟩ : CursoPrescripcion262).prescrito
        { diesAQuoDesdeLaAplicacion := false } := by decide

/-- [LGT 262.3] Causas de interrupción del plazo de prescripción. -/
inductive CausaInterrupcion262 where
  /-- [LGT 262.3.a] Cualquier actuación de la Comisión o de la Administración Tributaria a petición de la
  Comisión relacionada con la ayuda de Estado. -/
  | actuacionDeLaComisionODeLaAdministracion
  /-- [LGT 262.3.b] Cualquier acción de la Administración Tributaria, con conocimiento formal del obligado,
  conducente al reconocimiento, regularización, comprobación, inspección, aseguramiento y liquidación de
  la deuda derivada de los elementos afectados o a la exigencia de su pago. -/
  | accionDeLaAdministracionConConocimientoFormal
  /-- [LGT 262.3.c] Cualquier actuación fehaciente del obligado conducente a la liquidación o pago de la
  deuda o la interposición de los recursos procedentes. -/
  | actuacionFehacienteDelObligadoOInterposicionDeRecursos
  deriving Repr, DecidableEq

/-- [LGT 262.3] Las tres causas del apartado 3 interrumpen el plazo de prescripción. -/
def interrumpe262 : CausaInterrupcion262 → Bool
  | .actuacionDeLaComisionODeLaAdministracion => true
  | .accionDeLaAdministracionConConocimientoFormal => true
  | .actuacionFehacienteDelObligadoOInterposicionDeRecursos => true

example : interrumpe262 .actuacionDeLaComisionODeLaAdministracion = true := by decide

/-- [LGT 262.3] Cualquiera de las tres causas del art. 262.3 interrumpe el plazo: ninguna queda fuera del
catálogo. -/
theorem cualquiera_de_las_tres_causas_interrumpe (c : CausaInterrupcion262) : interrumpe262 c = true := by
  cases c <;> rfl

/-! ### Efectos de la decisión de recuperación e intereses (art. 263) -/

/-- [LGT 263.1] Resolución o liquidación previa de la Administración Tributaria en relación con la
obligación tributaria afectada por la decisión de recuperación. -/
structure LiquidacionPrevia where
  /-- Existe una resolución o liquidación previa. -/
  existeResolucionOLiquidacionPrevia : Bool := false
  /-- Esa resolución o liquidación había ganado firmeza. -/
  esFirme : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 263.1] La ejecución de la decisión de recuperación determina la modificación de la resolución o
liquidación previa, aunque sea firme. -/
def LiquidacionPrevia.seModifica (l : LiquidacionPrevia) : Prop :=
  l.existeResolucionOLiquidacionPrevia = true

instance (l : LiquidacionPrevia) : Decidable l.seModifica := by
  unfold LiquidacionPrevia.seModifica; infer_instance

example : (⟨true, false⟩ : LiquidacionPrevia).seModifica := by decide
example : (⟨true, true⟩ : LiquidacionPrevia).seModifica := by decide
example : ¬ (⟨false, true⟩ : LiquidacionPrevia).seModifica := by decide

/-- [LGT 263.1] La firmeza de la liquidación previa no impide su modificación por la decisión de
recuperación. -/
theorem la_firmeza_no_impide_la_modificacion (l : LiquidacionPrevia)
    (hexiste : l.existeResolucionOLiquidacionPrevia = true) :
    l.seModifica ∧ ({ l with esFirme := true }).seModifica := ⟨hexiste, hexiste⟩

/-- [LGT 263.2] Normativa a la que se sujetan los intereses de demora de la recuperación. -/
inductive FuenteInteres where
  /-- La normativa de la Unión Europea. -/
  | normativaDeLaUnionEuropea
  /-- La normativa tributaria interna. -/
  | normativaTributariaInterna
  deriving Repr, DecidableEq

/-- [LGT 263.2] Los intereses de demora de la recuperación se rigen por la normativa de la Unión Europea,
no por el interés de demora interno del art. 26. -/
def fuenteInteresesRecuperacion : FuenteInteres := .normativaDeLaUnionEuropea

/-- [LGT 263.2] Los intereses de la recuperación no se rigen por la normativa tributaria interna. -/
theorem los_intereses_no_son_los_internos :
    fuenteInteresesRecuperacion ≠ .normativaTributariaInterna := by decide

/-! ### Recursos contra el acto de ejecución (art. 264) -/

/-- [LGT 264] Garantías con las que puede intentarse la suspensión de la resolución o liquidación dictada
en ejecución de la decisión de recuperación. -/
inductive GarantiaSuspension264 where
  /-- Depósito de dinero en la Caja General de Depósitos. -/
  | depositoDeDineroEnLaCajaGeneralDeDepositos
  /-- Aval bancario o de otra entidad. -/
  | aval
  /-- Fianza personal o solidaria. -/
  | fianzaPersonal
  /-- Embargo de bienes. -/
  | embargoDeBienes
  deriving Repr, DecidableEq

/-- [LGT 264] Solo es admisible la suspensión mediante depósito de dinero en la Caja General de Depósitos:
el aval, la fianza personal y el embargo no suspenden el acto de ejecución de la decisión de
recuperación. -/
def admiteSuspension264 : GarantiaSuspension264 → Bool
  | .depositoDeDineroEnLaCajaGeneralDeDepositos => true
  | _ => false

example : admiteSuspension264 .depositoDeDineroEnLaCajaGeneralDeDepositos = true := by decide
example : admiteSuspension264 .aval = false := by decide
example : admiteSuspension264 .fianzaPersonal = false := by decide
example : admiteSuspension264 .embargoDeBienes = false := by decide

/-- [LGT 264] La única garantía que suspende el acto de ejecución es el depósito de dinero en la Caja
General de Depósitos. -/
theorem solo_el_deposito_suspende (g : GarantiaSuspension264) (h : admiteSuspension264 g = true) :
    g = .depositoDeDineroEnLaCajaGeneralDeDepositos := by
  cases g with
  | depositoDeDineroEnLaCajaGeneralDeDepositos => rfl
  | aval => exact absurd h (by decide)
  | fianzaPersonal => exact absurd h (by decide)
  | embargoDeBienes => exact absurd h (by decide)

/-- [LGT 264] La resolución o liquidación derivada de la ejecución es susceptible de recurso de reposición
y, en su caso, de reclamación económico-administrativa en los términos de la ley. -/
def admiteReposicionYReclamacion264 : Bool := true

/-- [LGT 264] El acto de ejecución es recurrible, pero su suspensión queda limitada al depósito de dinero.
-/
theorem recurrible_pero_de_suspension_tasada :
    admiteReposicionYReclamacion264 = true ∧
      (∀ g : GarantiaSuspension264, admiteSuspension264 g = true →
        g = .depositoDeDineroEnLaCajaGeneralDeDepositos) :=
  ⟨rfl, solo_el_deposito_suspende⟩

/-! ### Alcance y actuaciones del procedimiento de regularización (art. 265) -/

/-- [LGT 265.2] Actuaciones que la Administración Tributaria puede realizar en el procedimiento de
recuperación en supuestos de regularización de los elementos afectados por la decisión. -/
inductive Actuacion265 where
  /-- [LGT 265.2.a] Examen de los datos consignados en las declaraciones y de los justificantes
  presentados o requeridos. -/
  | examenDeDatosDeDeclaracionesYJustificantes
  /-- [LGT 265.2.b] Examen de los datos y antecedentes en poder de la Administración Tributaria. -/
  | examenDeDatosYAntecedentesEnPoderDeLaAdministracion
  /-- [LGT 265.2.c] Examen de los registros y demás documentos exigidos por la normativa tributaria, de
  cualquier otro libro, registro o documento oficial, incluida la contabilidad mercantil, y de las
  facturas o justificantes. -/
  | examenDeRegistrosLibrosYFacturas
  /-- [LGT 265.2.d] Requerimientos de información a terceros. -/
  | requerimientosDeInformacionATerceros
  /-- Cualquier otra actuación, que el art. 265.2 no admite. -/
  | otraNoPrevista
  deriving Repr, DecidableEq

/-- [LGT 265.2] La Administración puede realizar únicamente las cuatro actuaciones de las letras a) a d).
-/
def permitida265 : Actuacion265 → Bool
  | .examenDeDatosDeDeclaracionesYJustificantes => true
  | .examenDeDatosYAntecedentesEnPoderDeLaAdministracion => true
  | .examenDeRegistrosLibrosYFacturas => true
  | .requerimientosDeInformacionATerceros => true
  | .otraNoPrevista => false

example : permitida265 .examenDeRegistrosLibrosYFacturas = true := by decide
example : permitida265 .requerimientosDeInformacionATerceros = true := by decide
example : permitida265 .otraNoPrevista = false := by decide

/-- [LGT 265.2] Las cuatro actuaciones del art. 265.2 están permitidas y ninguna otra lo está. -/
theorem las_cuatro_actuaciones_del_265 (a : Actuacion265) (h : permitida265 a = true) :
    a = .examenDeDatosDeDeclaracionesYJustificantes ∨
      a = .examenDeDatosYAntecedentesEnPoderDeLaAdministracion ∨
        a = .examenDeRegistrosLibrosYFacturas ∨ a = .requerimientosDeInformacionATerceros := by
  cases a with
  | examenDeDatosDeDeclaracionesYJustificantes => exact Or.inl rfl
  | examenDeDatosYAntecedentesEnPoderDeLaAdministracion => exact Or.inr (Or.inl rfl)
  | examenDeRegistrosLibrosYFacturas => exact Or.inr (Or.inr (Or.inl rfl))
  | requerimientosDeInformacionATerceros => exact Or.inr (Or.inr (Or.inr rfl))
  | otraNoPrevista => exact absurd h (by decide)

/-- [LGT 265.1] La Administración se limita a la comprobación de los elementos de la obligación a los que
se refiere la decisión de recuperación. -/
def comprobacionLimitada2651 (seCompruebanElementosAjenosALaDecision : Bool) : Prop :=
  seCompruebanElementosAjenosALaDecision = false

instance (b : Bool) : Decidable (comprobacionLimitada2651 b) := by
  unfold comprobacionLimitada2651; infer_instance

example : comprobacionLimitada2651 false := by decide
example : ¬ comprobacionLimitada2651 true := by decide

/-- [LGT 265.1] Comprobar elementos ajenos a la decisión excede el alcance del procedimiento de
regularización. -/
theorem comprobar_elementos_ajenos_excede_el_alcance :
    ¬ comprobacionLimitada2651 true := by
  unfold comprobacionLimitada2651
  exact fun hh => Bool.noConfusion hh

/-- [LGT 265.3] Las actuaciones pueden realizarse fuera de las oficinas de la Administración, con las
reglas de los arts. 142.2 y 151; se registra la habilitación. -/
def puedeActuarFueraDeLasOficinas2653 : Bool := true

/-- [LGT 265.4] El examen de los documentos se entiende efectuado a los solos efectos de determinar la
procedencia de la recuperación, sin que impida ni limite la ulterior comprobación de los mismos hechos o
documentos. -/
def precluyeComprobacionUlterior2654 : Bool := false

/-- [LGT 265.3] [LGT 265.4] Las actuaciones pueden hacerse fuera de las oficinas, pero no precluyen la
comprobación ulterior de los mismos hechos. -/
theorem fuera_de_las_oficinas_sin_efecto_preclusivo :
    puedeActuarFueraDeLasOficinas2653 = true ∧ precluyeComprobacionUlterior2654 = false := ⟨rfl, rfl⟩

/-! ### Inicio y tramitación del procedimiento de regularización (arts. 266 y 267) -/

/-- [LGT 266.1] [LGT 266.2] Formas de inicio del procedimiento de recuperación en supuestos de
regularización de elementos. -/
inductive FormaInicio266 where
  /-- [LGT 266.2] Notificación de una comunicación que expresa la naturaleza y el alcance de las
  actuaciones e informa de los derechos y obligaciones del obligado. -/
  | comunicacionDeInicio
  /-- [LGT 266.2] Cuando los datos en poder de la Administración son suficientes, notificación directa de
  la propuesta de liquidación. -/
  | notificacionDeLaPropuestaDeLiquidacion
  deriving Repr, DecidableEq

/-- [LGT 266.2] El inicio mediante la propuesta de liquidación solo es posible si los datos en poder de la
Administración Tributaria son suficientes para formularla. -/
def inicioValido266 (datosSuficientes : Bool) : FormaInicio266 → Bool
  | .comunicacionDeInicio => true
  | .notificacionDeLaPropuestaDeLiquidacion => datosSuficientes

example : inicioValido266 false .comunicacionDeInicio = true := by decide
example : inicioValido266 true .notificacionDeLaPropuestaDeLiquidacion = true := by decide
example : inicioValido266 false .notificacionDeLaPropuestaDeLiquidacion = false := by decide

/-- [LGT 266.1] El procedimiento se inicia de oficio por acuerdo del órgano competente. -/
def seIniciaDeOficio266 : Bool := true

/-- [LGT 266.2] Sin datos suficientes no puede iniciarse el procedimiento mediante la propuesta de
liquidación. -/
theorem la_propuesta_como_inicio_exige_datos_suficientes (datosSuficientes : Bool)
    (h : datosSuficientes = false) :
    inicioValido266 datosSuficientes .notificacionDeLaPropuestaDeLiquidacion = false := by
  unfold inicioValido266
  exact h

/-- [LGT 266.1] El procedimiento de recuperación nunca se inicia a instancia del obligado. -/
theorem el_inicio_es_de_oficio : seIniciaDeOficio266 = true := rfl

/-- [LGT 267.3] Plazo para alegar frente a la propuesta de liquidación del procedimiento de
regularización: diez días. -/
def plazoAlegaciones267 : Nat := 10

example : plazoAlegaciones267 = 10 := by decide

/-- [LGT 267.3] Los diez días de alegaciones del procedimiento de recuperación son menos que los quince
días naturales de la propuesta de liquidación vinculada a delito del art. 253.1. -/
theorem el_plazo_de_alegaciones_de_la_recuperacion_es_menor : plazoAlegaciones267 < plazoAlegaciones2531 :=
  by decide

/-- [LGT 267.2] Comparecencia y colaboración del obligado requerido en el procedimiento de recuperación. -/
structure Comparecencia267 where
  /-- Se ha personado en el lugar, día y hora señalados. -/
  personado : Bool := false
  /-- Ha aportado o puesto a disposición la documentación y demás elementos solicitados. -/
  documentacionAportada : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 267.2] El obligado requerido debe personarse y aportar la documentación solicitada. -/
def Comparecencia267.cumple (c : Comparecencia267) : Prop :=
  c.personado = true ∧ c.documentacionAportada = true

instance (c : Comparecencia267) : Decidable c.cumple := by
  unfold Comparecencia267.cumple; infer_instance

example : (⟨true, true⟩ : Comparecencia267).cumple := by decide
example : ¬ (⟨true, false⟩ : Comparecencia267).cumple := by decide

/-- [LGT 267.2] Personarse sin aportar la documentación requerida incumple el deber de colaboración. -/
theorem personarse_sin_documentacion_no_basta (c : Comparecencia267)
    (h : c.documentacionAportada = false) : ¬ c.cumple := by
  unfold Comparecencia267.cumple
  rintro ⟨_, hdoc⟩
  rw [h] at hdoc
  exact Bool.noConfusion hdoc

/-- [LGT 267.1] Las actuaciones se documentan en las comunicaciones y diligencias del art. 99.7 de la ley;
se registra la remisión. -/
def documentaEnComunicacionesYDiligencias2671 : Bool := true

/-! ### Terminación del procedimiento de regularización (art. 268) -/

/-- [LGT 268.2] Plazo máximo del procedimiento de regularización: la ley no le fija uno propio, de modo que
rige el máximo de seis meses del art. 104.1. -/
def plazoMaximo268 : Nat := 6

/-- [LGT 268.1] Formas de terminación del procedimiento de recuperación en supuestos de regularización. -/
inductive FormaTerminacion268 where
  /-- [LGT 268.1.a] Resolución expresa de la Administración Tributaria. -/
  | resolucionExpresa
  /-- [LGT 268.1.b] Inicio de un procedimiento inspector que incluya el objeto del procedimiento de
  recuperación. -/
  | inicioDeProcedimientoInspector
  deriving Repr, DecidableEq

/-- [LGT 268.1.a] Contenido mínimo de la resolución expresa que termina el procedimiento. -/
structure Resolucion268 where
  /-- Elementos de la obligación afectados por la decisión y ámbito temporal de las actuaciones. -/
  elementosYAmbitoTemporal : Bool := false
  /-- Relación de hechos y fundamentos de derecho. -/
  hechosYFundamentos : Bool := false
  /-- Liquidación provisional o manifestación expresa de que no procede regularizar. -/
  liquidacionOManifestacionDeNoRegularizar : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 268.1.a] La resolución expresa debe incluir los tres contenidos de los números 1.º, 2.º y 3.º. -/
def Resolucion268.completa (r : Resolucion268) : Prop :=
  r.elementosYAmbitoTemporal = true ∧ r.hechosYFundamentos = true ∧
    r.liquidacionOManifestacionDeNoRegularizar = true

instance (r : Resolucion268) : Decidable r.completa := by
  unfold Resolucion268.completa; infer_instance

example : (⟨true, true, true⟩ : Resolucion268).completa := by decide
example : ¬ (⟨true, true, false⟩ : Resolucion268).completa := by decide

/-- [LGT 268.1.a] [LGT 268.1.b] Las dos formas de terminación son las del apartado 1: no hay terminación
por caducidad ni por silencio. -/
theorem solo_dos_formas_de_terminacion (f : FormaTerminacion268) :
    f = .resolucionExpresa ∨ f = .inicioDeProcedimientoInspector := by
  cases f with
  | resolucionExpresa => exact Or.inl rfl
  | inicioDeProcedimientoInspector => exact Or.inr rfl

/-- [LGT 268.1] Estado del procedimiento de recuperación en supuestos de regularización. -/
inductive EstadoDelProcedimiento268 where
  /-- El procedimiento sigue en curso. -/
  | enCurso
  /-- El procedimiento ha terminado. -/
  | terminado
  deriving Repr, DecidableEq

/-- [LGT 268.1.b] El procedimiento termina por el inicio de un procedimiento inspector solo si este incluye
el objeto del procedimiento de recuperación; si no lo incluye, aquel sigue en curso. -/
def terminaPorInicioDeInspeccion (incluyeElObjetoDelProcedimiento : Prop)
    [Decidable incluyeElObjetoDelProcedimiento] : EstadoDelProcedimiento268 :=
  if incluyeElObjetoDelProcedimiento then .terminado else .enCurso

example : terminaPorInicioDeInspeccion True = .terminado := by decide
example : terminaPorInicioDeInspeccion False = .enCurso := by decide

/-- [LGT 268.1.b] El procedimiento inspector que incluye el objeto del procedimiento de recuperación lo
termina. -/
theorem la_inspeccion_que_incluye_el_objeto_termina :
    terminaPorInicioDeInspeccion True = .terminado := by
  unfold terminaPorInicioDeInspeccion
  rw [ite_true]

/-- [LGT 268.1.b] El procedimiento inspector que no incluye el objeto del procedimiento de recuperación no
lo termina: sigue en curso. -/
theorem la_inspeccion_que_no_incluye_el_objeto_no_termina :
    terminaPorInicioDeInspeccion False = .enCurso := by
  unfold terminaPorInicioDeInspeccion
  rw [ite_false]

/-- [LGT 268.2] El incumplimiento del plazo del art. 104 no determina la caducidad: el procedimiento
continúa hasta su terminación. -/
def caducaPorIncumplimientoDelPlazo268 : Bool := false

/-- [LGT 268.2] Durante el tiempo en que se incumple el plazo no se considera interrumpida la prescripción
por las actuaciones administrativas realizadas; sí la interrumpe la actuación posterior con conocimiento
formal del interesado. -/
def interrumpeLaPrescripcion2682 (actuacionPosteriorConConocimientoFormal : Bool) : Bool :=
  actuacionPosteriorConConocimientoFormal

example : caducaPorIncumplimientoDelPlazo268 = false := by decide
example : interrumpeLaPrescripcion2682 true = true := by decide
example : interrumpeLaPrescripcion2682 false = false := by decide

/-- [LGT 268.2] El transcurso del plazo del art. 104 no caduca el procedimiento: prosegue hasta su
terminación. -/
theorem el_plazo_no_caduca_el_procedimiento : caducaPorIncumplimientoDelPlazo268 = false := rfl

/-- [LGT 268.2] Sin actuación posterior con conocimiento formal del interesado no se reanuda la
interrupción de la prescripción una vez superado el plazo. -/
theorem sin_actuacion_posterior_no_hay_interrupcion :
    interrumpeLaPrescripcion2682 false = false := rfl

/-- [LGT 268.3] Plazo para terminar las actuaciones cuando una resolución judicial aprecie defectos
formales y ordene la retroacción: el periodo que reste del art. 104 o tres meses si es superior. -/
def plazoRetroaccion268 (restante : Nat) : Nat := maxPlazos restante 3

example : plazoRetroaccion268 1 = 3 := by decide
example : plazoRetroaccion268 5 = 5 := by decide

/-- [LGT 268.3] La retroacción del procedimiento de regularización concede siempre al menos tres meses. -/
theorem la_retroaccion_del_2683_concede_tres_meses (restante : Nat) : 3 ≤ plazoRetroaccion268 restante :=
  maxPlazos_ge_derecha restante 3

/-! ### Procedimiento de recuperación en otros supuestos (arts. 269 a 271) -/

/-- [LGT 269.2] Facultades de que dispone el órgano competente para ejecutar la decisión de recuperación en
los supuestos del capítulo III. -/
inductive FacultadRecaudatoria2692 where
  /-- Las facultades que el art. 162 reconoce a la Administración Tributaria, con sus requisitos. -/
  | lasDelArticulo162
  /-- Ninguna facultad de recaudación. -/
  | ninguna
  deriving Repr, DecidableEq

/-- [LGT 269.2] Para la ejecución de la decisión el órgano competente tiene las facultades del art. 162 de
la ley, con los requisitos allí establecidos. -/
def facultades2692 : FacultadRecaudatoria2692 := .lasDelArticulo162

/-- [LGT 269.2] La recuperación en otros supuestos se ejecuta con las facultades del art. 162, no sin
facultades de recaudación. -/
theorem la_recuperacion_usa_las_facultades_del_162 : facultades2692 ≠ .ninguna := by decide

/-- [LGT 270] Plazo de alegaciones frente a la propuesta de resolución que contiene la comunicación de
inicio del procedimiento de otros supuestos: diez días. -/
def plazoAlegaciones270 : Nat := 10

/-- [LGT 270] Comunicación de inicio del procedimiento de recuperación en otros supuestos. -/
structure ComunicacionInicio270 where
  /-- Expresa la naturaleza de las actuaciones. -/
  expresaLaNaturaleza : Bool := false
  /-- Informa de los derechos y obligaciones del obligado en el curso de las actuaciones. -/
  informaDerechosYObligaciones : Bool := false
  /-- Contiene la propuesta de resolución. -/
  contieneLaPropuestaDeResolucion : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 270] La comunicación de inicio debe expresar la naturaleza de las actuaciones, informar de
derechos y obligaciones y contener la propuesta de resolución con diez días para alegar. -/
def ComunicacionInicio270.conforme (c : ComunicacionInicio270) : Prop :=
  c.expresaLaNaturaleza = true ∧ c.informaDerechosYObligaciones = true ∧
    c.contieneLaPropuestaDeResolucion = true

instance (c : ComunicacionInicio270) : Decidable c.conforme := by
  unfold ComunicacionInicio270.conforme; infer_instance

example : (⟨true, true, true⟩ : ComunicacionInicio270).conforme := by decide
example : ¬ (⟨true, false, true⟩ : ComunicacionInicio270).conforme := by decide

/-- [LGT 270] La comunicación de inicio del capítulo III solo es conforme si contiene la propuesta de
resolución: el trámite de alegaciones se abre con ella. -/
theorem sin_propuesta_no_hay_comunicacion_conforme (c : ComunicacionInicio270)
    (h : c.contieneLaPropuestaDeResolucion = false) : ¬ c.conforme := by
  unfold ComunicacionInicio270.conforme
  rintro ⟨_, _, hpropuesta⟩
  rw [h] at hpropuesta
  exact Bool.noConfusion hpropuesta

/-- [LGT 270] Los diez días de alegaciones son los mismos en los dos procedimientos de recuperación. -/
theorem los_dos_procedimientos_dan_diez_dias : plazoAlegaciones270 = plazoAlegaciones267 := rfl

/-- [LGT 271.1] Plazo de terminación del procedimiento de otros supuestos: cuatro meses desde la
notificación del inicio, salvo que la decisión de recuperación establezca un plazo distinto. -/
def plazoTerminacion271 (plazoQueFijaLaDecision : Option Nat) : Nat := plazoQueFijaLaDecision.getD 4

example : plazoTerminacion271 none = 4 := by decide
example : plazoTerminacion271 (some 7) = 7 := by decide

/-- [LGT 271.1] Si la decisión de recuperación fija un plazo distinto, ese plazo desplaza a los cuatro
meses. -/
theorem el_plazo_de_la_decision_prevalece (n : Nat) : plazoTerminacion271 (some n) = n := by
  unfold plazoTerminacion271
  simp

/-- [LGT 271.1] Sin plazo propio en la decisión, el procedimiento de otros supuestos termina en cuatro
meses. -/
theorem el_plazo_suplatorio_es_de_cuatro_meses : plazoTerminacion271 none = 4 := rfl

/-- [LGT 271.2] Contenido mínimo de la resolución que pone fin al procedimiento de otros supuestos. -/
structure Resolucion271 where
  /-- Acuerdo de modificación en el sentido de la decisión o manifestación de que no procede modificar. -/
  acuerdoDeModificacionOManifestacion : Bool := false
  /-- Relación de hechos y fundamentos de derecho. -/
  hechosYFundamentos : Bool := false
  /-- Liquidación, en particular con los intereses de demora del art. 263.2, si la ejecución determina
  la exigencia de deuda tributaria. -/
  liquidacionConIntereses : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 271.2.a] [LGT 271.2.b] [LGT 271.2.c] La resolución debe incluir los tres contenidos de las letras
a), b) y c). -/
def Resolucion271.completa (r : Resolucion271) : Prop :=
  r.acuerdoDeModificacionOManifestacion = true ∧ r.hechosYFundamentos = true ∧
    r.liquidacionConIntereses = true

instance (r : Resolucion271) : Decidable r.completa := by
  unfold Resolucion271.completa; infer_instance

example : (⟨true, true, true⟩ : Resolucion271).completa := by decide
example : ¬ (⟨true, true, false⟩ : Resolucion271).completa := by decide

/-- [LGT 271.1] [LGT 268.2] El procedimiento de otros supuestos se sujeta a la regla de no caducidad del
art. 268.2. -/
def aplicaLaNoCaducidadDel2682 : Bool := true

/-- [LGT 271.1] `true` si la resolución que termina el procedimiento de otros supuestos se notifica dentro
del plazo del apartado 1: cuatro meses desde la notificación del inicio o el plazo que fije la decisión de
recuperación. -/
def dentroDelPlazo271 (plazoQueFijaLaDecision : Option Nat) (mes : Nat) : Bool :=
  mes ≤ plazoTerminacion271 plazoQueFijaLaDecision

example : dentroDelPlazo271 none 4 = true := by decide
example : dentroDelPlazo271 none 5 = false := by decide
example : dentroDelPlazo271 (some 7) 7 = true := by decide

/-- [LGT 271.1] [LGT 268.2] El plazo del art. 271.1 es un plazo sin caducidad: la resolución notificada
fuera de él incumple el plazo, pero el procedimiento no caduca y continúa hasta su terminación, porque la
remisión expresa hace aplicable la regla del art. 268.2. -/
theorem el_2711_remite_a_la_no_caducidad (plazoQueFijaLaDecision : Option Nat) (mes : Nat)
    (htarde : dentroDelPlazo271 plazoQueFijaLaDecision mes = false) :
    plazoTerminacion271 plazoQueFijaLaDecision < mes ∧ aplicaLaNoCaducidadDel2682 = true ∧
      caducaPorIncumplimientoDelPlazo268 = false := by
  have hle : ¬ (mes ≤ plazoTerminacion271 plazoQueFijaLaDecision) := by
    intro hle'
    have hdentro : dentroDelPlazo271 plazoQueFijaLaDecision mes = true := by
      unfold dentroDelPlazo271
      exact decide_eq_true hle'
    rw [htarde] at hdentro
    exact Bool.noConfusion hdentro
  exact ⟨Nat.lt_of_not_le hle, rfl, rfl⟩

/-- [LGT 271.2.c] La liquidación de la resolución de otros supuestos gira los intereses de demora del
art. 263.2, es decir, los de la normativa de la Unión Europea. -/
theorem los_intereses_de_la_resolucion_son_los_de_la_union :
    fuenteInteresesRecuperacion = .normativaDeLaUnionEuropea := rfl

/-- [LGT 271.3] Plazo para terminar las actuaciones tras una retroacción ordenada por defectos formales en
el procedimiento de otros supuestos: el periodo que reste del apartado 1 o dos meses si es superior. -/
def plazoRetroaccion271 (restante : Nat) : Nat := maxPlazos restante 2

example : plazoRetroaccion271 1 = 2 := by decide
example : plazoRetroaccion271 6 = 6 := by decide

/-- [LGT 271.3] La retroacción del procedimiento de otros supuestos concede siempre al menos dos meses. -/
theorem la_retroaccion_del_2713_concede_dos_meses (restante : Nat) : 2 ≤ plazoRetroaccion271 restante :=
  maxPlazos_ge_derecha restante 2

/-! ## Teoremas transversales de los títulos VI y VII -/

/-- [LGT 250.2] [LGT 254.1] [LGT 255] La liquidación vinculada a delito se cobra sin esperar al proceso
penal y, al mismo tiempo, no admite recurso ni reclamación en vía administrativa: la Administración cobra
y el ajuste se produce con la resolución judicial del art. 257. -/
theorem la_vinculada_se_cobra_pero_no_se_recurre (r : Recaudacion255)
    (hjuez : r.suspensionAcordadaPorElJuez = false) :
    admiteRecursoEnViaAdministrativa .vinculadaADelito = false ∧ ¬ r.paralizada := by
  refine ⟨rfl, ?_⟩
  unfold Recaudacion255.paralizada
  rw [hjuez]
  exact fun hh => Bool.noConfusion hh

/-- [LGT 254.1] [LGT 264] La liquidación vinculada a delito y el acto de ejecución de una decisión de
recuperación son irrecurribles o recurribles en planos distintos: la primera no admite recurso
administrativo y el segundo sí, pero con suspensión limitada al depósito de dinero. -/
theorem dos_regimenes_de_impugnacion_distintos :
    admiteRecursoEnViaAdministrativa .vinculadaADelito = false ∧
      admiteReposicionYReclamacion264 = true := ⟨rfl, rfl⟩

/-- [LGT 268.2] [LGT 271.1] El procedimiento de otros supuestos termina en cuatro meses y el de
regularización en los seis del art. 104.1: el capítulo III es más corto que el capítulo II. -/
theorem el_capitulo_iii_termina_antes_que_el_capitulo_ii :
    plazoTerminacion271 none < plazoMaximo268 := by decide

/-- [LGT 268.3] [LGT 271.3] Las dos retroacciones por defectos formales tienen plazos distintos: tres meses
en el procedimiento de regularización y dos en el de otros supuestos. -/
theorem las_dos_retroacciones_tienen_plazos_distintos (restante : Nat) :
    2 ≤ plazoRetroaccion268 restante ∧ plazoRetroaccion271 restante ≤ plazoRetroaccion268 restante := by
  refine ⟨Nat.le_trans (by decide : 2 ≤ 3) (maxPlazos_ge_derecha restante 3), ?_⟩
  unfold plazoRetroaccion268 plazoRetroaccion271 maxPlazos
  omega

/-- [LGT 251.1] [LGT 253.1] [LGT 267.3] La audiencia del obligado depende del trámite: ninguna cuando la
Administración se abstiene de liquidar, quince días naturales en la propuesta vinculada a delito y diez
días en el procedimiento de recuperación. -/
theorem la_audiencia_depende_del_tramite :
    tramiteDeAudiencia2511 true = false ∧ plazoAlegaciones2531 = 15 ∧ plazoAlegaciones267 = 10 := by
  decide

/-- [LGT 251.3] [LGT 262.1] [LGT 271.1] Los tres plazos que fija el texto van en unidades distintas y no
se solapan: seis meses de reanudación tras la retroacción en el título VI, diez años de prescripción de la
recuperación y cuatro meses de terminación del procedimiento de otros supuestos. -/
theorem los_plazos_legales_son_distintos :
    plazoRestanteOSeisMeses 0 = 6 ∧ plazoPrescripcion262 = 10 ∧ plazoTerminacion271 none = 4 := by
  decide

/-- [LGT 250.2] [LGT 257.2.a] La condena penal desplaza a la sanción administrativa pero no a la
liquidación: con cuota idéntica la liquidación se mantiene y no cabe sanción; con cuota distinta se
rectifica y tampoco cabe sanción. -/
theorem la_condena_no_impide_liquidar_pero_si_sancionar (r : ResolucionJudicialPenal)
    (hcondena : r.condena = true) :
    (r.ajuste ≠ .anulacionConDevolucion ∧ r.ajuste ≠ .retroaccionAlMomentoAnteriorALaPropuesta) ∧
      SentidoResolucionPenal.condenaConCuotaDistinta.procedeSancionAdministrativa = false := by
  have hnoAnulacion : r.ajuste ≠ .anulacionConDevolucion := by
    intro h
    unfold ResolucionJudicialPenal.ajuste at h
    rw [ite_eq_left hcondena] at h
    split at h
    · exact absurd h (by decide)
    · exact absurd h (by decide)
  refine ⟨⟨hnoAnulacion, ?_⟩, rfl⟩
  intro h
  unfold ResolucionJudicialPenal.ajuste at h
  rw [ite_eq_left hcondena] at h
  split at h
  · exact absurd h (by decide)
  · exact absurd h (by decide)

/-! ## Propuestas para el núcleo

* `maxPlazos`, `vencimiento` y `dentroDePlazo` son utilidades de cómputo de plazos que ya existen en el
  núcleo: `Nucleo/Tiempo.lean` define `Dia`, `Plazo` y `DentroDeDias`, y `Nucleo/Calendario.lean` define
  `Calendario.naturales` y `DentroDeMeses`. Aquí se repiten porque el encargo de este módulo limita los
  imports a `LeyEspanola.LGT.Tipos`. Deberían moverse a `Nucleo/Tiempo.lean` —o sustituirse por
  `DentroDeDias` sobre `Calendario.naturales`— e importarse desde todos los módulos de la LGT, incluidos
  `Tipos`. Mientras no se haga, cualquier módulo de la LGT que compute plazos en días naturales
  duplicará las mismas tres definiciones.
-/

end LeyEspanola.LGT.DelitoFiscalYAyudasEstado
