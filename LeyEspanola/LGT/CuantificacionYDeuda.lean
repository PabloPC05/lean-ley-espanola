import LeyEspanola.LGT.Tipos

/-!
# LGT: cuantificación de la obligación, deuda tributaria, pago, extinción y garantías

Ley 58/2003, de 17 de diciembre, General Tributaria (LGT), texto consolidado de
`fuentes/es/BOE-A-2003-23186.md` (BOE-A-2003-23186, última actualización 25/11/2026). Se cubren el
Título II, Capítulo III (arts. 49 a 57) y el Título II, Capítulo IV, Secciones 1.ª (arts. 58 y 59),
2.ª (arts. 60 a 65), 4.ª (arts. 71 a 76) y 5.ª (arts. 77 a 82).

Se formaliza:
* los elementos de cuantificación: base imponible y sus tres métodos, con la estimación directa como
  método general, la objetiva voluntaria y la indirecta subsidiaria ([LGT 49], [LGT 50.1], [LGT 50.2],
  [LGT 50.3], [LGT 50.4]), el método de estimación directa ([LGT 51]), la base por módulos de la
  estimación objetiva ([LGT 52]), las cuatro circunstancias del art. 53.1 que habilitan la estimación
  indirecta ([LGT 53.1]), sus tres medios y su aplicación conjunta ([LGT 53.2]) y la exigencia del
  procedimiento del art. 158 ([LGT 53.3]);
* la base liquidable ([LGT 54]), el tipo de gravamen y sus clases ([LGT 55.1], [LGT 55.2]), los tipos
  cero, reducidos y bonificados ([LGT 55.3]), la cuota íntegra por tipo o por cantidad fija ([LGT
  56.1]), los métodos de determinación de la cuota íntegra ([LGT 56.2]), la reducción de oficio por
  error de salto con la excepción del pago por efectos timbrados ([LGT 56.3]), las reducciones y
  límites de la cuota íntegra ([LGT 56.4]), la cuota líquida ([LGT 56.5]) y la cuota diferencial
  ([LGT 56.6]);
* la comprobación de valores: sus nueve medios ([LGT 57.1]), el Catastro Inmobiliario como registro de
  referencia de los inmuebles ([LGT 57.1]), la tasación pericial contradictoria ([LGT 57.2]), la
  remisión a las normas de cada tributo ([LGT 57.3]) y el procedimiento de los arts. 134 y 135 con la
  salvedad del art. 134.1 ([LGT 57.4]);
* la deuda tributaria: su composición y, sobre todo, que las sanciones **no** forman parte de ella
  aunque se recauden con las mismas normas ([LGT 58.1], [LGT 58.2], [LGT 58.3]);
* la extinción y el pago: formas de extinción y efectos liberatorios por el importe aplicado ([LGT
  59.1], [LGT 59.2]), formas de pago y admisión del pago en especie ([LGT 60.1], [LGT 60.2]), momento
  en que se entiende pagada ([LGT 61.1], [LGT 61.2], [LGT 61.3]) y los plazos del art. 62: el de las
  autoliquidaciones ([LGT 62.1]), el de las liquidaciones notificadas en período voluntario ([LGT
  62.2]), el de las deudas de notificación colectiva y periódica y su mínimo de dos meses ([LGT 62.3]),
  el de los efectos timbrados ([LGT 62.4]), el del período ejecutivo tras la providencia de apremio
  ([LGT 62.5]), el de la asistencia mutua ([LGT 62.6]), el de las deudas aduaneras ([LGT 62.7]), la
  suspensión por devolución de otro obligado ([LGT 62.8]) y la suspensión por doble pago ([LGT 62.9]);
* la imputación de pagos: autonomía de las deudas y libre imputación, cobro de un débito posterior,
  imputación a la deuda más antigua en la ejecución forzosa y preferencia de la Administración sobre
  sus entes dependientes ([LGT 63.1], [LGT 63.2], [LGT 63.3], [LGT 63.4]) y la consignación ([LGT 64]);
* el aplazamiento y fraccionamiento: procedencia ([LGT 65.1]), el catálogo cerrado de deudas
  inaplazables con la inadmisión de las solicitudes ([LGT 65.2]), la garantía del art. 82 ([LGT 65.3]),
  el interés legal cuando hay aval o certificado de seguro de caución ([LGT 65.4]), el efecto de la
  solicitud en período voluntario ([LGT 65.5]) y la extensión a créditos de otros Estados ([LGT 65.6]);
* la compensación: sus requisitos y modalidades, la de instancia del obligado y su efecto extintivo, la
  compensación de oficio y sus supuestos, y la extinción por deducciones sobre transferencias ([LGT
  71.1], [LGT 71.2], [LGT 71.3], [LGT 72.1], [LGT 72.2], [LGT 72.3], [LGT 73.1], [LGT 73.2], [LGT
  73.3], [LGT 74.1], [LGT 74.2], [LGT 74.3]);
* la condonación, que solo cabe en virtud de ley ([LGT 75]), y la baja provisional por insolvencia, que
  solo extingue si vence la prescripción sin rehabilitación ([LGT 76.1], [LGT 76.2]);
* las garantías: prelación de la Hacienda Pública y sus excepciones ([LGT 77.1]), sumisión al proceso
  concursal ([LGT 77.2]), hipoteca legal tácita, limitada al año en que se exige el pago y al
  inmediato anterior ([LGT 78]),
  afección de bienes y sus terceros protegidos ([LGT 79.1], [LGT 79.2]) y nota marginal de afección
  ([LGT 79.3]), derecho de retención aduanero ([LGT 80]), falta de prelación de los créditos de otros
  Estados ([LGT 80 bis]);
* las medidas cautelares: presupuesto y notificación ([LGT 81.1]), documento de asistencia mutua
  ([LGT 81.2]), proporcionalidad ([LGT 81.3]), catálogo ([LGT 81.4]), momento de adopción ([LGT 81.5]),
  medidas en la suspensión con otras garantías ([LGT 81.6]), duración máxima de seis meses prorrogable
  por otros seis con el tope de doce y los supuestos de cese ([LGT 81.7]), el deber de abonar los gastos
  de la garantía aportada cuando se paga en período voluntario sin suspensión del ingreso y los plazos
  del procedimiento del art. 253 ([LGT 81.7]), embargo preventivo de dinero y mercancías ([LGT 81.8]) y
  medidas en el proceso penal ([LGT 81.9]);
* las garantías del aplazamiento: aval solidario o certificado de seguro de caución, garantías
  subsidiarias y medidas cautelares en sustitución ([LGT 82.1]) y los supuestos de dispensa ([LGT 82.2]).

No formalizado:
- [LGT 60.1] no formalizado: el párrafo tercero manda a la normativa tributaria regular «los
  requisitos y condiciones» del pago por medios electrónicos, informáticos o telemáticos, que es un
  mandato de desarrollo; el modelo recoge la forma de pago y su momento ([LGT 61.1]) y deja los
  requisitos como dato.
- [LGT 62.1] no formalizado: la cuantía del plazo se remite a «los plazos que establezca la normativa
  de cada tributo», de modo que el plazo llega como parámetro `plazoDeAutoliquidacion`.
- [LGT 62.7] no formalizado: la cuantía del plazo de las deudas aduaneras y fiscales por operaciones
  de comercio exterior remite a «el plazo establecido por su propia normativa», que el modelo recibe
  como parámetro `plazoDeComercioExterior`.
- [LGT 62.9] no formalizado: el párrafo final remite a un desarrollo reglamentario del procedimiento
  de extinción y de los mecanismos de compensación entre Administraciones; el modelo formaliza el
  presupuesto de la suspensión.
- [LGT 74.1] no formalizado: el párrafo segundo remite la aplicación del régimen a las comunidades
  autónomas, a sus entes dependientes y a las entidades locales a «los supuestos y conforme al
  procedimiento establecido en la legislación específica», que el modelo recibe como parámetro.
- [LGT 79.3] no formalizado: el párrafo segundo se formaliza como la obligación de comunicar al
  registrador el mayor importe que resulte de la comprobación, sin cuantificarlo, porque depende de la
  comprobación administrativa.
- [LGT 81.2] no formalizado: el precepto niega que el documento de asistencia mutua esté sujeto a
  «acto alguno de reconocimiento, adición o sustitución», lo que se formaliza como un predicado
  booleano sin contenido aritmético.
- [LGT 81.7] no formalizado: de la letra e) se formalizan el plazo de veinticuatro meses de las medidas
  adoptadas en la tramitación del art. 253 y el tope de dieciocho, que se lee como duración total de la
  medida adoptada antes de esa tramitación (véase `topeDeAmpliacionDeLasAdoptadasAntesDel253`), pero no
  la tramitación del procedimiento del art. 253, que queda fuera de este módulo.

Simplificaciones:
* Los importes van en céntimos y las operaciones porcentuales truncan, como en `LeyEspanola.LGT.Tipos`.
  Caso: el 21 % de 333 céntimos (3,33 €) da 69 céntimos por truncamiento frente a 70 por redondeo al
  céntimo más próximo.
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo
  más próximo); el truncamiento no altera ningún umbral, plazo ni requisito del texto.
* Los días de cada mes se cuentan como en el calendario natural de 28 a 31 días, pero el modelo no
  lleva un calendario: el vencimiento del art. 62.2 y del 62.5 se expresa como «meses de diferencia y
  día del mes», que es exactamente lo que el texto fija («hasta el día 20 del mes posterior»).
  Caso: una liquidación notificada el 10 de enero vence el 20 de febrero; notificada el 20 de enero,
  vence el 5 de marzo, sin que importe si febrero tiene 28 o 29 días.
  Fuente: LGT art. 62.2.a) y b) (BOE-A-2003-23186), que fijan días del mes y no una cifra de días.
* La habilidad del día de vencimiento («o, si éste no fuera hábil, hasta el inmediato hábil
  siguiente», [LGT 62.2], [LGT 62.5]) llega como dato `vencimientoEsHabil` y como
  `inmediatoHabilSiguiente`: la relación de días inhábiles la fija el calendario, y el art. 30.2 de la
  propia ley remite a «sábados, domingos y festivos».
  Caso: un vencimiento que cae en domingo se traslada al lunes siguiente; si el modelo recibiera la
  lista de festivos, el resultado sería el mismo día.
  Fuente: LGT arts. 62.2 y 62.5 *in fine* y art. 30.2 (BOE-A-2003-23186).
* Las magnitudes de la estimación objetiva ([LGT 52]) se modelan como pares (unidades, importe por
  unidad) sumados, porque el texto remite a «las magnitudes, índices, módulos o datos previstos en la
  normativa propia de cada tributo».
  Caso: dos módulos de 3 unidades a 1.200 € y 1 unidad a 3.000 € dan una base de 6.600 €.
  Fuente: LGT art. 52 (BOE-A-2003-23186) y, para el régimen de módulos, la Orden que desarrolla el
  método de estimación objetiva del IRPF (orden ministerial a la que el precepto remite).
* La reducción por error de salto del art. 56.3 se modela con el exceso como condición del caso: la
  regla general reduce, y la excepción (deuda que deba pagarse por medio de efectos timbrados) no
  reduce.
  Caso: un incremento de base de 1.000 € que produce un incremento de cuota de 1.200 € obliga a
  reducir al menos 200 €; si la deuda se paga con efectos timbrados, no hay reducción.
  Fuente: LGT art. 56.3 (BOE-A-2003-23186): «La reducción deberá comprender al menos dicho exceso» y
  «Se exceptúan de esta regla los casos en que la deuda tributaria deba pagarse por medio de efectos
  timbrados».
* El interés de demora y los recargos del art. 58.2 llegan como importes ya calculados: sus tipos y
  reglas están en los arts. 26, 27 y 28 de la propia ley, fuera del rango de este módulo.
  Caso: una deuda de 10.000 € con 300 € de interés de demora y 500 € de recargo ejecutivo se modela
  con esos tres importes y su suma es 10.800 €.
  Fuente: LGT arts. 26, 27 y 28 (BOE-A-2003-23186), a los que remite el art. 58.2.
* Las garantías del art. 82 se modelan por clases y por el orden en que la Administración puede
  exigirlas; la valoración de «otra que se estime suficiente» y de la «viabilidad de la actividad
  económica» se recibe como dato booleano del caso.
  Caso: un aval solidario de una entidad de crédito por el total aplazado da lugar al interés legal;
  una hipoteca sobre un inmueble, al interés de demora, y su admisión exige justificar que no se pudo
  obtener el aval.
  Fuente: LGT arts. 65.4 y 82.1 (BOE-A-2003-23186).

Interpretaciones:
* El art. 62.2 y el 62.5 fijan el tramo por «la notificación de la liquidación» (o de la providencia de
  apremio) pero cuentan el plazo «desde la fecha de recepción de la notificación»; cuando la
  notificación se intenta en una quincena y se recibe en otra, el texto no dice qué fecha manda. La
  bifurcación queda en `Criterios.tramoPorFechaDeRecepcion`.
  Caso: notificación intentada el 14 de marzo y recibida el 18: con la lectura adoptada el plazo es el
  del art. 62.2.b) (hasta el 5 de mayo); con la alternativa, el del art. 62.2.a) (hasta el 20 de
  abril).
  Fuente: LGT art. 62.2, párrafo introductorio y letras a) y b) (BOE-A-2003-23186), que usan las dos
  expresiones.
* El art. 81.7.d) permite ampliar el plazo de las medidas cautelares «mediante acuerdo motivado, sin
  que la ampliación pueda exceder de seis meses», pero no dice si el acuerdo ha de adoptarse antes de
  que transcurran los seis meses iniciales. La bifurcación queda en
  `Criterios.ampliacionSoloAntesDelCese`.
  Caso: acuerdo de ampliación de tres meses firmado en el mes 7 desde la adopción de la medida: con la
  lectura adoptada los efectos cesaron a los seis meses y la ampliación no revive la medida, que sigue
  cesada en el mes 8; con la alternativa, el texto no prohíbe la prórroga tardía y la medida alcanza el
  mes 9.
  Fuente: LGT art. 81.7, párrafo primero y letra d) (BOE-A-2003-23186).

Lagunas:
* El art. 65.2.f) exceptúa de la inaplazabilidad los tributos repercutidos cuando «se justifique
  debidamente que las cuotas repercutidas no han sido efectivamente pagadas», pero no dice quién debe
  justificarlo ni con qué medios; el modelo recibe la justificación como hecho probado del caso.
  Caso: un sujeto pasivo que repercutió 5.000 € y no los cobró: acreditado el impago, la deuda es
  aplazable; sin acreditación, no lo es.
  Fuente: LGT art. 65.2.f) (BOE-A-2003-23186).

Fricción:
* El art. 60.2 remite al art. 65.2 para negar el pago en especie de las deudas inaplazables, mientras
  que el art. 65.2 regula la inadmisión de las solicitudes de aplazamiento: son dos efectos distintos
  de la misma calificación, y el modelo los separa en `resultadoSolicitudPagoEnEspecie` y
  `solicitudAplazamientoInadmisible`.
  Caso: una deuda por retenciones es inaplazable: la solicitud de pago en especie se inadmite y la de
  aplazamiento también, por preceptos distintos.
  Fuente: LGT arts. 60.2 y 65.2 (BOE-A-2003-23186).
-/

namespace LeyEspanola.LGT.CuantificacionYDeuda

open LeyEspanola.LGT

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 62.2 y 62.5: ¿el tramo que fija el plazo se determina por la fecha en que se recibe la
  notificación o por la fecha en que se realiza? `true` = por la fecha de recepción, que es la que el
  texto usa para contar el plazo (lectura adoptada); `false` = por la fecha en que se entiende
  realizada la notificación.
  Caso: notificación intentada el 14 de marzo y recibida el 18: con `true` el plazo es el del art.
  62.2.b), hasta el 5 de mayo; con `false`, el del art. 62.2.a), hasta el 20 de abril.
  Fuente: LGT art. 62.2, párrafo introductorio y letras a) y b) (BOE-A-2003-23186): «Si la notificación
  de la liquidación se realiza entre los días uno y 15» y «desde la fecha de recepción de la
  notificación». -/
  tramoPorFechaDeRecepcion : Bool := true
  /-- Art. 81.7.d): ¿la ampliación de las medidas cautelares exige acuerdo motivado adoptado antes de
  que transcurran los seis meses iniciales? `true` = sí lo exige: los efectos cesan a los seis meses y la
  ampliación acordada después no revive una medida ya cesada (lectura adoptada); `false` = el texto no lo
  exige y la prórroga tardía vuelve a desplegar efectos.
  Caso: acuerdo de ampliación de tres meses firmado en el mes 7 desde la adopción: con `true` la medida
  había cesado en el mes 6 y sigue cesada en el mes 8; con `false` alcanzaría el mes 9.
  Fuente: LGT art. 81.7, párrafo primero y letra d) (BOE-A-2003-23186): «cesarán en el plazo de seis
  meses desde su adopción, salvo … d) Que se amplíe dicho plazo mediante acuerdo motivado, sin que la
  ampliación pueda exceder de seis meses». -/
  ampliacionSoloAntesDelCese : Bool := true

/-! ## Elementos de cuantificación: bases y métodos de determinación (arts. 49 a 53) -/

/-- [LGT 50.2] Métodos de determinación de la base imponible. -/
inductive MetodoDeterminacion where
  /-- Letra a): estimación directa. -/
  | directa
  /-- Letra b): estimación objetiva. -/
  | objetiva
  /-- Letra c): estimación indirecta. -/
  | indirecta
  deriving Repr, DecidableEq

/-- [LGT 50.4] La estimación indirecta es subsidiaria de los demás métodos: solo se aplica cuando
concurre alguna circunstancia del art. 53.1. -/
def MetodoDeterminacion.esSubsidiaria : MetodoDeterminacion → Bool
  | .indirecta => true
  | _ => false

/-- [LGT 50.3] El método general de determinación de las bases imponibles es la estimación directa. -/
def metodoGeneral : MetodoDeterminacion := .directa

/-- [LGT 50.3] Los métodos de determinación de la base imponible son exactamente los tres del
apartado 2: el artículo no deja abierta otra vía. -/
def metodosDeDeterminacion : List MetodoDeterminacion := [.directa, .objetiva, .indirecta]

theorem todo_metodo_esta_en_la_lista (m : MetodoDeterminacion) : m ∈ metodosDeDeterminacion := by
  cases m <;> decide

theorem la_lista_no_tiene_repetidos : metodosDeDeterminacion.length = 3 := by decide

/-- [LGT 53.1] Circunstancias que habilitan el método de estimación indirecta: las cuatro letras del
apartado 1. -/
inductive SupuestoEstimacionIndirecta where
  /-- Letra a): falta de presentación de declaraciones o declaraciones incompletas o inexactas. -/
  | declaracionesAusentesOIncompletas
  /-- Letra b): resistencia, obstrucción, excusa o negativa a la actuación inspectora. -/
  | resistenciaALaInspeccion
  /-- Letra c): incumplimiento sustancial de las obligaciones contables o registrales. -/
  | incumplimientoContableORegistral
  /-- Letra d): desaparición o destrucción, aun por fuerza mayor, de libros, registros o
  justificantes. -/
  | desaparicionDeLibrosOJustificantes
  deriving Repr, DecidableEq

/-- [LGT 53.1] Cualquiera de las cuatro circunstancias habilita la estimación indirecta: el precepto
las enumera como alternativas («alguna de las siguientes circunstancias»). -/
def SupuestoEstimacionIndirecta.habilita : SupuestoEstimacionIndirecta → Bool := fun _ => true

/-- [LGT 53.1] Lista cerrada de las circunstancias habilitantes. -/
def supuestosHabilitantes : List SupuestoEstimacionIndirecta :=
  [.declaracionesAusentesOIncompletas, .resistenciaALaInspeccion, .incumplimientoContableORegistral,
   .desaparicionDeLibrosOJustificantes]

theorem los_supuestos_son_cuatro (s : SupuestoEstimacionIndirecta) : s ∈ supuestosHabilitantes := by
  cases s <;> decide

/-- [LGT 50.3] [LGT 53.1] Datos de la determinación de la base imponible de un tributo. -/
structure Determinacion where
  /-- [LGT 50.3] La ley del tributo ha establecido supuestos de estimación objetiva. -/
  leyPreveObjetiva : Bool := false
  /-- [LGT 50.3] El obligado tributario opta por la estimación objetiva, que es voluntaria. -/
  optaObjetiva : Bool := false
  /-- [LGT 53.1] Circunstancia concurrente, si la hay. -/
  circunstancia : Option SupuestoEstimacionIndirecta := none
  deriving Repr, DecidableEq

/-- [LGT 50.3] La estimación objetiva solo procede cuando la ley la prevé y el obligado opta por
ella; el carácter voluntario impide aplicarla de oficio. -/
def Determinacion.procedeObjetiva (d : Determinacion) : Bool :=
  d.leyPreveObjetiva && d.optaObjetiva

/-- [LGT 50.3] [LGT 50.4] [LGT 53.1] Método aplicable: la estimación indirecta cuando concurre una
circunstancia del art. 53.1, y en su defecto la objetiva si procede y la directa en todo caso. -/
def Determinacion.metodo (d : Determinacion) : MetodoDeterminacion :=
  match d.circunstancia with
  | some _ => .indirecta
  | none => if d.procedeObjetiva then .objetiva else .directa

/-- [LGT 50.3] Sin circunstancia del art. 53.1 y sin opción por la estimación objetiva, la base se
determina por estimación directa, que es el método general. -/
theorem sin_opcion_ni_circunstancia_es_directa (d : Determinacion)
    (hcirc : d.circunstancia = none) (hopta : d.optaObjetiva = false) : d.metodo = .directa := by
  unfold Determinacion.metodo Determinacion.procedeObjetiva
  rw [hcirc]
  simp [hopta]

/-- [LGT 50.3] La estimación objetiva es voluntaria: si el obligado no opta por ella, la base no se
determina por ese método, aunque la ley del tributo lo prevea. -/
theorem objetiva_es_voluntaria (d : Determinacion) (hcirc : d.circunstancia = none)
    (hopta : d.optaObjetiva = false) : d.metodo ≠ .objetiva := by
  rw [sin_opcion_ni_circunstancia_es_directa d hcirc hopta]
  decide

/-- [LGT 50.4] [LGT 53.1] Sin circunstancia del art. 53.1 no cabe la estimación indirecta. -/
theorem indirecta_requiere_circunstancia (d : Determinacion) (h : d.circunstancia = none) :
    d.metodo ≠ .indirecta := by
  cases hc : d.circunstancia with
  | none =>
    simp only [Determinacion.metodo, hc]
    split
    · intro hh; cases hh
    · intro hh; cases hh
  | some s =>
    rw [h] at hc
    cases hc

/-- [LGT 50.4] [LGT 53.1] La circunstancia del art. 53.1 desplaza incluso a la estimación objetiva
elegida por el obligado: la indirecta es el único método aplicable cuando concurre. -/
theorem la_indirecta_desplaza_a_la_objetiva (d : Determinacion) (s : SupuestoEstimacionIndirecta)
    (h : d.circunstancia = some s) : d.metodo = .indirecta := by
  unfold Determinacion.metodo
  rw [h]

/-- [LGT 50.1] La base imponible es la magnitud dineraria o de otra naturaleza que resulta de la
medición o valoración del hecho imponible: el modelo la recibe ya medida, en céntimos o en unidades. -/
structure BaseImponible where
  /-- Valor de la medición del hecho imponible. -/
  valor : Centimos
  /-- La magnitud es dineraria (`true`) o de otra naturaleza medida en unidades (`false`). -/
  esDineraria : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 51] Sujetos que pueden utilizar el método de estimación directa. -/
inductive SujetoQueDetermina where
  /-- El contribuyente. -/
  | contribuyente
  /-- La Administración tributaria. -/
  | administracion
  deriving Repr, DecidableEq

/-- [LGT 51] El método de estimación directa puede utilizarlo el contribuyente y la Administración
tributaria. -/
def SujetoQueDetermina.puedeUsarEstimacionDirecta : SujetoQueDetermina → Bool := fun _ => true

/-- [LGT 51] Documentos en que se apoya la estimación directa de la Administración. -/
inductive FuenteDeLaEstimacionDirecta where
  /-- Declaraciones o documentos presentados por el obligado. -/
  | declaracionesYDocumentos
  /-- Datos de libros y registros comprobados administrativamente. -/
  | librosYRegistrosComprobados
  /-- Demás documentos, justificantes y datos con relación con la obligación. -/
  | otrosDocumentosYJustificantes
  deriving Repr, DecidableEq

/-- [LGT 51] Las tres fuentes del método de estimación directa son las que el precepto enumera. -/
def fuentesDeLaEstimacionDirecta : List FuenteDeLaEstimacionDirecta :=
  [.declaracionesYDocumentos, .librosYRegistrosComprobados, .otrosDocumentosYJustificantes]

/-- [LGT 52] Módulo de la estimación objetiva: unidades aplicadas y su importe. -/
structure Modulo where
  /-- Número de unidades del módulo. -/
  unidades : Nat
  /-- Importe por unidad, en céntimos. -/
  importePorUnidad : Centimos
  deriving Repr, DecidableEq

/-- [LGT 52] Base imponible por el método de estimación objetiva: aplicación de las magnitudes,
índices, módulos o datos de la normativa propia de cada tributo. -/
def baseObjetiva (modulos : List Modulo) : Centimos :=
  (modulos.map (fun m => m.unidades * m.importePorUnidad)).sum

/-- [LGT 52] Sin módulos no hay base por estimación objetiva. -/
theorem baseObjetiva_nil : baseObjetiva [] = 0 := rfl

/-- [LGT 52] La base por módulos crece al añadir un módulo. -/
theorem baseObjetiva_cons (m : Modulo) (ms : List Modulo) :
    baseObjetiva (m :: ms) = m.unidades * m.importePorUnidad + baseObjetiva ms := rfl

/-- [LGT 52] La base por módulos nunca supera la que resulta de multiplicar cada unidad por el mayor
importe por unidad aplicado. -/
theorem baseObjetiva_le (modulos : List Modulo) (importeMaximo : Centimos)
    (h : ∀ m ∈ modulos, m.importePorUnidad ≤ importeMaximo) :
    baseObjetiva modulos ≤ (modulos.map (fun m => m.unidades)).sum * importeMaximo := by
  unfold baseObjetiva
  induction modulos with
  | nil => simp
  | cons m ms ih =>
    simp only [List.map_cons, List.sum_cons]
    have hm : m.importePorUnidad ≤ importeMaximo := h m (by simp)
    have hms : ∀ x ∈ ms, x.importePorUnidad ≤ importeMaximo := fun x hx => h x (by simp [hx])
    have ih' := ih hms
    calc m.unidades * m.importePorUnidad + (ms.map (fun x => x.unidades * x.importePorUnidad)).sum
        ≤ m.unidades * importeMaximo + (ms.map (fun x => x.unidades)).sum * importeMaximo := by
          have := Nat.add_le_add (Nat.mul_le_mul_left m.unidades hm) ih'
          simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using this
      _ = (m.unidades + (ms.map (fun x => x.unidades)).sum) * importeMaximo := by
          rw [Nat.add_mul]

/-- [LGT 53.2] Medios de determinación de las bases o rendimientos en la estimación indirecta. -/
inductive MedioEstimacionIndirecta where
  /-- Letra a): datos y antecedentes disponibles relevantes. -/
  | datosYAntecedentes
  /-- Letra b): elementos que acrediten indirectamente la existencia de bienes, rentas e ingresos. -/
  | elementosQueAcreditenIndirectamente
  /-- Letra c): valoración de magnitudes, índices, módulos o datos de supuestos similares. -/
  | valoracionDeSupuestosSimilares
  deriving Repr, DecidableEq

/-- [LGT 53.2] Los medios pueden aplicarse «cualquiera de ellos o varios de ellos conjuntamente»: no
hay prelación entre los tres. -/
def mediosCombinables (elegidos : List MedioEstimacionIndirecta) : Bool :=
  !elegidos.isEmpty

/-- [LGT 53.2] Cualquier medio del apartado 2 sirve por sí solo para determinar la base. -/
theorem cualquier_medio_basta (m : MedioEstimacionIndirecta) : mediosCombinables [m] = true := by
  cases m <;> decide

/-- [LGT 53.2] Los tres medios pueden aplicarse conjuntamente. -/
theorem los_tres_medios_conjuntamente :
    mediosCombinables [.datosYAntecedentes, .elementosQueAcreditenIndirectamente,
      .valoracionDeSupuestosSimilares] = true := by
  decide

/-- [LGT 53.3] La estimación indirecta se sustenta en el procedimiento del art. 158: sin él la base
así determinada no es admisible. -/
def baseIndirectaAdmisible (seSiguioElProcedimientoDel158 : Bool) : Bool :=
  seSiguioElProcedimientoDel158

/-- [LGT 53.3] Una base estimada por el método indirecto sin el procedimiento del art. 158 no es
admisible. -/
theorem indirecta_sin_el_158_no_es_admisible :
    baseIndirectaAdmisible false = false := rfl

/-! ## Base liquidable, tipo de gravamen y elementos de cuantificación (arts. 49, 54 y 55) -/

/-- [LGT 54] Base liquidable: la magnitud que resulta de practicar en la base imponible, en su caso,
las reducciones establecidas en la ley. -/
def baseLiquidable (baseImponible reducciones : Centimos) : Centimos :=
  baseImponible - reducciones

/-- [LGT 54] Sin reducciones la base liquidable es la base imponible. -/
theorem baseLiquidable_sin_reducciones (baseImponible : Centimos) :
    baseLiquidable baseImponible 0 = baseImponible := by
  simp [baseLiquidable]

/-- [LGT 54] Las reducciones no pueden elevar la base: la base liquidable nunca supera a la
imponible. -/
theorem baseLiquidable_le_baseImponible (baseImponible reducciones : Centimos) :
    baseLiquidable baseImponible reducciones ≤ baseImponible := by
  unfold baseLiquidable
  exact Nat.sub_le baseImponible reducciones

/-- [LGT 54] La base liquidable crece con la base imponible. -/
theorem baseLiquidable_monoBase {a b : Centimos} (reducciones : Centimos) (h : a ≤ b) :
    baseLiquidable a reducciones ≤ baseLiquidable b reducciones := by
  unfold baseLiquidable
  exact Nat.sub_le_sub_right h reducciones

/-- [LGT 55.2] Clases de tipos de gravamen. -/
inductive ClaseTipoGravamen where
  /-- Tipo específico: cifra por unidad de base. -/
  | especifico
  /-- Tipo porcentual: porcentaje de la base liquidable. -/
  | porcentual
  deriving Repr, DecidableEq

/-- [LGT 55.2] Ámbito al que se aplica el tipo: cada unidad, un conjunto de unidades o un tramo de la
base liquidable. -/
inductive AmbitoTipo where
  | unidad
  | conjuntoDeUnidades
  | tramo
  deriving Repr, DecidableEq

/-- [LGT 55.1] [LGT 55.2] Tipo de gravamen: cifra, coeficiente o porcentaje que se aplica a la base
liquidable para obtener la cuota íntegra. -/
structure TipoGravamen where
  /-- [LGT 55.1] Tipo porcentual en puntos básicos (`21 % = 2100`). -/
  pb : PuntosBasicos := 0
  /-- [LGT 55.2] Clase del tipo. -/
  clase : ClaseTipoGravamen := .porcentual
  /-- [LGT 55.2] Importe por unidad cuando el tipo es específico. -/
  importePorUnidad : Centimos := 0
  /-- [LGT 55.2] Ámbito de aplicación del tipo. -/
  ambito : AmbitoTipo := .tramo
  deriving Repr, DecidableEq

/-- [LGT 55.1] [LGT 55.2] Cuota que resulta de aplicar el tipo a la base liquidable (tipo
porcentual) o a las unidades de base (tipo específico). -/
def TipoGravamen.cuota (t : TipoGravamen) (baseLiquidable unidades : Centimos) : Centimos :=
  match t.clase with
  | .porcentual => aplicarPB baseLiquidable t.pb
  | .especifico => unidades * t.importePorUnidad

/-- [LGT 55.3] La ley puede prever un tipo cero, así como tipos reducidos o bonificados. -/
inductive ClaseTipo where
  | cero
  | reducido
  | bonificado
  deriving Repr, DecidableEq

/-- [LGT 55.3] Un tipo cero es un tipo admisible y produce cuota nula. -/
theorem tipo_cero_da_cuota_nula (baseLiquidable unidades : Centimos) :
    (TipoGravamen.cuota { pb := 0, clase := .porcentual } baseLiquidable unidades) = 0 := by
  simp [TipoGravamen.cuota, aplicarPB]

/-- [LGT 55.3] Un tipo reducido produce una cuota menor que el tipo general del tributo. -/
theorem tipo_reducido_da_menos_cuota (baseLiquidable unidades general reducido : Centimos)
    (hpb : reducido ≤ general) :
    TipoGravamen.cuota { pb := reducido, clase := .porcentual } baseLiquidable unidades ≤
      TipoGravamen.cuota { pb := general, clase := .porcentual } baseLiquidable unidades := by
  simp only [TipoGravamen.cuota]
  unfold aplicarPB
  exact Nat.div_le_div_right (Nat.mul_le_mul_left baseLiquidable hpb)

/-- [LGT 55.3] Tipo en puntos básicos que corresponde a cada clase, siendo `general` el tipo del
tributo y `reduccion` la que la ley fija para los tipos reducido y bonificado. -/
def ClaseTipo.tipo (general reduccion : PuntosBasicos) : ClaseTipo → PuntosBasicos
  | .cero => 0
  | .reducido => general - reduccion
  | .bonificado => general - reduccion

/-- [LGT 55.3] El tipo cero es el 0 % cualquiera que sea el tipo general del tributo. -/
theorem el_tipo_cero_es_cero (general reduccion : PuntosBasicos) :
    ClaseTipo.tipo general reduccion .cero = 0 := rfl

/-- [LGT 55.3] Ni el tipo reducido ni el bonificado superan el tipo general del tributo. -/
theorem los_tipos_reducido_y_bonificado_no_superan_el_general (general reduccion : PuntosBasicos) :
    ClaseTipo.tipo general reduccion .reducido ≤ general ∧
      ClaseTipo.tipo general reduccion .bonificado ≤ general :=
  ⟨Nat.sub_le general reduccion, Nat.sub_le general reduccion⟩

/-- [LGT 55.2] La tarifa de un tributo: el conjunto de tipos aplicables a las distintas unidades o
tramos de base liquidable. -/
abbrev Tarifa := List TipoGravamen

/-- [LGT 55.2] Número de tipos de una tarifa. -/
def Tarifa.numTipos (t : Tarifa) : Nat := t.length

/-- [LGT 49] Elementos de cuantificación de la obligación tributaria principal y de la obligación de
realizar pagos a cuenta: las bases tributarias, los tipos de gravamen y los demás elementos que la ley
de cada tributo disponga. -/
structure ElementosDeCuantificacion where
  /-- [LGT 50.1] Base imponible. -/
  baseImponible : Centimos
  /-- [LGT 54] Reducciones que la ley establece sobre la base imponible. -/
  reducciones : Centimos := 0
  /-- [LGT 55.1] [LGT 55.2] Tipo de gravamen aplicado a la base liquidable. -/
  tipo : PuntosBasicos := 0
  deriving Repr, DecidableEq

/-- [LGT 49] [LGT 54] [LGT 55.1] Cuota íntegra que resulta de los elementos de cuantificación: el tipo
de gravamen aplicado a la base imponible minorada en las reducciones. -/
def ElementosDeCuantificacion.cuotaIntegra (e : ElementosDeCuantificacion) : Centimos :=
  aplicarPB (baseLiquidable e.baseImponible e.reducciones) e.tipo

/-- [LGT 49] Sin tipo de gravamen no hay cuota: la obligación se cuantifica con bases y tipos, y un
tipo cero da cuota cero. -/
theorem sin_tipo_no_hay_cuota (base reducciones : Centimos) :
    (ElementosDeCuantificacion.mk base reducciones 0).cuotaIntegra = 0 := by
  simp [ElementosDeCuantificacion.cuotaIntegra, aplicarPB]

/-- [LGT 54] Las reducciones no elevan la cuota: a más reducciones, menor o igual cuota íntegra. -/
theorem mas_reducciones_no_mas_cuota (base tipo reduccion1 reduccion2 : Centimos)
    (h : reduccion1 ≤ reduccion2) :
    (ElementosDeCuantificacion.mk base reduccion2 tipo).cuotaIntegra ≤
      (ElementosDeCuantificacion.mk base reduccion1 tipo).cuotaIntegra := by
  unfold ElementosDeCuantificacion.cuotaIntegra aplicarPB
  exact Nat.div_le_div_right
    (Nat.mul_le_mul_right tipo (Nat.sub_le_sub_left h base))

/-! ## Cuota tributaria (art. 56) -/

/-- [LGT 56.1] Determinación de la cuota íntegra: aplicando el tipo de gravamen a la base liquidable
(letra a) o según la cantidad fija señalada al efecto (letra b). -/
inductive DeterminacionCuotaIntegra where
  /-- Letra a): el tipo de gravamen aplicado a la base liquidable. -/
  | porTipo (baseLiquidable : Centimos) (tipo : PuntosBasicos)
  /-- Letra b): cantidad fija señalada al efecto. -/
  | cantidadFija (importe : Centimos)
  deriving Repr, DecidableEq

/-- [LGT 56.1] Cuota íntegra que resulta de cada forma de determinación. -/
def DeterminacionCuotaIntegra.cuota : DeterminacionCuotaIntegra → Centimos
  | .porTipo baseLiquidable tipo => aplicarPB baseLiquidable tipo
  | .cantidadFija importe => importe

/-- [LGT 56.1] La cuota íntegra por cantidad fija es esa cantidad, sin más operación. -/
theorem cuota_por_cantidad_fija (importe : Centimos) :
    (DeterminacionCuotaIntegra.cantidadFija importe).cuota = importe := rfl

/-- [LGT 56.2] Para el cálculo de la cuota íntegra pueden utilizarse los métodos de determinación del
art. 50.2. -/
def metodosDeLaCuotaIntegra : List MetodoDeterminacion := metodosDeDeterminacion

/-- [LGT 56.2] Los tres métodos del art. 50.2 sirven para determinar la cuota íntegra. -/
theorem la_cuota_integra_admite_los_tres_metodos (m : MetodoDeterminacion) :
    m ∈ metodosDeLaCuotaIntegra := todo_metodo_esta_en_la_lista m

/-- [LGT 56.3] Exceso de la porción de cuota sobre el incremento de base: la parte del incremento de
cuota que supera al incremento de base, sin bajar de cero. -/
def excesoDeSalto (baseInicial baseFinal cuotaInicial cuotaFinal : Centimos) : Centimos :=
  (cuotaFinal - cuotaInicial) - (baseFinal - baseInicial)

/-- [LGT 56.3] Reducción de oficio por error de salto. Se practica la reducción del exceso en la regla
general; la excepción del precepto (deuda que deba pagarse por medio de efectos timbrados) no reduce
nada.
Interpretación: el precepto exige que la reducción «comprenda al menos» el exceso y no fija un tope, de
modo que el texto no dice si puede reducirse más. Se reduce exactamente el exceso: menos dejaría
incumplido el mínimo legal y más sería una bonificación que el apartado 3 no prevé, porque su objeto es
corregir la desproporción entre el incremento de base y la porción de cuota, no rebajar la cuota por
debajo de lo que resulta de aplicar los tipos al incremento de base.
Caso: a un incremento de base de 1.000 € le corresponde una porción de cuota de 1.200 €; el exceso es de
200 €, la reducción es de 200 € y la cuota corregida queda en la inicial más 1.000 €, no en la inicial
más 800 € ni en la inicial a secas.
Fuente: [LGT 56.3] (BOE-A-2003-23186): «La reducción deberá comprender al menos dicho exceso», con la
excepción del pago por efectos timbrados, y [LGT 56.4], que reserva las demás reducciones y límites a
«la ley de cada tributo». -/
def reduccionPorErrorDeSalto (exceso : Centimos) (pagoPorEfectosTimbrados : Prop)
    [Decidable pagoPorEfectosTimbrados] : Centimos :=
  if pagoPorEfectosTimbrados then 0 else exceso

/-- [LGT 56.3] Fuera de la excepción, la reducción comprende el exceso. -/
theorem reduccion_del_error_de_salto (exceso : Centimos) :
    reduccionPorErrorDeSalto exceso False = exceso := ite_false 0 exceso

/-- [LGT 56.3] Si la deuda debe pagarse por medio de efectos timbrados, no hay reducción. -/
theorem sin_reduccion_si_se_paga_con_efectos_timbrados (exceso : Centimos) :
    reduccionPorErrorDeSalto exceso True = 0 := ite_true 0 exceso

/-- [LGT 56.3] Cuota íntegra una vez practicada de oficio la reducción por error de salto. -/
def cuotaIntegraConErrorDeSalto (baseInicial baseFinal cuotaInicial cuotaFinal : Centimos)
    (pagoPorEfectosTimbrados : Prop) [Decidable pagoPorEfectosTimbrados] : Centimos :=
  cuotaFinal -
    reduccionPorErrorDeSalto (excesoDeSalto baseInicial baseFinal cuotaInicial cuotaFinal)
      pagoPorEfectosTimbrados

/-- [LGT 56.3] Con la excepción del pago por efectos timbrados la cuota íntegra queda como resulta de
los tipos, sin reducción. -/
theorem cuota_integra_sin_reduccion_con_efectos_timbrados
    (baseInicial baseFinal cuotaInicial cuotaFinal : Centimos) :
    cuotaIntegraConErrorDeSalto baseInicial baseFinal cuotaInicial cuotaFinal True = cuotaFinal := by
  unfold cuotaIntegraConErrorDeSalto
  rw [sin_reduccion_si_se_paga_con_efectos_timbrados]
  exact Nat.sub_zero cuotaFinal

/-- [LGT 56.3] Un incremento de base de 1.000 € que produce un incremento de cuota de 1.200 € obliga a
reducir 200 €: la cuota corregida es la inicial más 1.000 €, no más 1.200 €. -/
example :
    cuotaIntegraConErrorDeSalto 0 (euros 1000) 0 (euros 1200) False = euros 1000 := by decide

/-- [LGT 56.3] Sin error de salto no hay nada que reducir: la cuota corregida es la resultante de los
tipos. -/
example :
    cuotaIntegraConErrorDeSalto 0 (euros 1000) 0 (euros 800) False = euros 800 := by decide

/-- [LGT 56.3] El exceso de salto es la diferencia entre los dos incrementos, sin bajar de cero. -/
example : excesoDeSalto (euros 1000) (euros 2000) (euros 100) (euros 1300) = euros 200 := by decide
example : excesoDeSalto (euros 1000) (euros 2000) (euros 100) (euros 900) = 0 := by decide

/-- [LGT 56.3] La cuota corregida por error de salto no hace crecer la porción de cuota más que el
incremento de base: es lo que la reducción del precepto garantiza. -/
theorem la_reduccion_igual_a_lo_mas_el_incremento_de_base (q1 q2 b1 b2 : Nat) (h : q1 ≤ q2) :
    (q2 - excesoDeSalto b1 b2 q1 q2) - q1 ≤ b2 - b1 := by
  unfold excesoDeSalto
  omega

/-- [LGT 56.3] La cuota corregida es el mínimo entre la cuota resultante de los tipos y la inicial más
el incremento de base: la reducción «comprende al menos dicho exceso» y no más de lo necesario. -/
theorem cuota_corregida_es_el_minimo (q1 q2 b1 b2 : Nat) (h : q1 ≤ q2) :
    q2 - excesoDeSalto b1 b2 q1 q2 = minCentimos q2 (q1 + (b2 - b1)) := by
  have hmin : minCentimos q2 (q1 + (b2 - b1)) = min q2 (q1 + (b2 - b1)) := rfl
  rw [hmin]
  unfold excesoDeSalto
  omega

/-- [LGT 56.4] Modificación de la cuota íntegra por las reducciones o límites que la ley de cada
tributo establezca. -/
def cuotaIntegraModificada (cuota : Centimos) (reduccion limite : Option Centimos) : Centimos :=
  match reduccion, limite with
  | none, none => cuota
  | none, some l => minCentimos cuota l
  | some r, none => cuota - r
  | some r, some l => minCentimos (cuota - r) l

/-- [LGT 56.4] Ni las reducciones ni los límites elevan la cuota íntegra. -/
theorem cuotaIntegraModificada_le (cuota : Centimos) (reduccion limite : Option Centimos) :
    cuotaIntegraModificada cuota reduccion limite ≤ cuota := by
  unfold cuotaIntegraModificada
  cases reduccion <;> cases limite
  · exact Nat.le_refl cuota
  · exact minCentimos_le_izquierda cuota _
  · exact Nat.sub_le cuota _
  · exact Nat.le_trans (minCentimos_le_izquierda _ _) (Nat.sub_le cuota _)

/-- [LGT 56.5] Deducciones, bonificaciones, adiciones o coeficientes que la ley de cada tributo
establece sobre la cuota íntegra. -/
structure AjustesCuotaLiquida where
  /-- Deducciones sobre la cuota íntegra. -/
  deducciones : Centimos := 0
  /-- Bonificaciones sobre la cuota íntegra. -/
  bonificaciones : Centimos := 0
  /-- Adiciones sobre la cuota íntegra. -/
  adiciones : Centimos := 0
  /-- Coeficiente aplicado a la cuota íntegra (`100 % = 10000`). -/
  coeficiente : PuntosBasicos := 10000
  deriving Repr, DecidableEq

/-- [LGT 56.5] Cuota líquida: la cuota íntegra con las deducciones, bonificaciones, adiciones o
coeficientes de la ley de cada tributo. -/
def cuotaLiquida (cuotaIntegra : Centimos) (a : AjustesCuotaLiquida) : Centimos :=
  aplicarPB cuotaIntegra a.coeficiente - a.deducciones - a.bonificaciones + a.adiciones

/-- [LGT 56.5] Sin ajustes, la cuota líquida es la cuota íntegra. -/
theorem cuotaLiquida_sin_ajustes (cuotaIntegra : Centimos) :
    cuotaLiquida cuotaIntegra {} = cuotaIntegra := by
  simp [cuotaLiquida, aplicarPB]

/-- [LGT 56.5] Con deducciones y bonificaciones y sin adiciones ni coeficiente superior al 100 %, la
cuota líquida no supera la íntegra. -/
theorem cuotaLiquida_no_supera_la_integra (cuotaIntegra : Centimos) (a : AjustesCuotaLiquida)
    (hcoef : a.coeficiente ≤ 10000) (had : a.adiciones = 0) :
    cuotaLiquida cuotaIntegra a ≤ cuotaIntegra := by
  unfold cuotaLiquida
  rw [had, Nat.add_zero]
  have h1 : aplicarPB cuotaIntegra a.coeficiente ≤ cuotaIntegra :=
    aplicarPB_le_self cuotaIntegra a.coeficiente hcoef
  exact Nat.le_trans (Nat.sub_le _ _) (Nat.le_trans (Nat.sub_le _ _) h1)

/-- [LGT 56.6] Deducciones, pagos fraccionados, retenciones, ingresos a cuenta y cuotas que minoran la
cuota líquida. -/
structure MinoracionesCuotaDiferencial where
  /-- Deducciones que la normativa de cada tributo aplica sobre la cuota líquida. -/
  deducciones : Centimos := 0
  /-- Pagos fraccionados. -/
  pagosFraccionados : Centimos := 0
  /-- Retenciones. -/
  retenciones : Centimos := 0
  /-- Ingresos a cuenta. -/
  ingresosACuenta : Centimos := 0
  /-- Cuotas deducibles conforme a la normativa de cada tributo. -/
  cuotas : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 56.6] Total de las minoraciones de la cuota líquida. -/
def MinoracionesCuotaDiferencial.total (m : MinoracionesCuotaDiferencial) : Centimos :=
  m.deducciones + m.pagosFraccionados + m.retenciones + m.ingresosACuenta + m.cuotas

/-- [LGT 56.6] Cuota diferencial: la cuota líquida minorada en las deducciones, pagos fraccionados,
retenciones, ingresos a cuenta y cuotas. Un resultado negativo es cantidad a devolver. -/
def cuotaDiferencial (cuotaLiquida : Centimos) (m : MinoracionesCuotaDiferencial) : Saldo :=
  (cuotaLiquida : Int) - (m.total : Int)

/-- [LGT 56.6] Sin minoraciones la cuota diferencial es la cuota líquida. -/
theorem cuotaDiferencial_sin_minoraciones (cuotaLiquida : Centimos) :
    cuotaDiferencial cuotaLiquida {} = (cuotaLiquida : Int) := by
  simp [cuotaDiferencial, MinoracionesCuotaDiferencial.total]

/-- [LGT 56.6] Si las minoraciones superan la cuota líquida, la cuota diferencial es negativa: hay
cantidad a devolver. -/
theorem cuotaDiferencial_negativa_es_a_devolver (cuotaLiquida restos : Nat) :
    cuotaDiferencial cuotaLiquida { retenciones := cuotaLiquida + restos + 1 } < 0 := by
  have h1 : (cuotaLiquida : Int) < ((cuotaLiquida + restos + 1 : Nat) : Int) := by
    rw [Int.ofNat_lt]
    omega
  unfold cuotaDiferencial MinoracionesCuotaDiferencial.total
  simp only [Nat.add_zero]
  rw [Int.sub_lt_iff]
  simpa using h1

/-- [LGT 56.6] Con retenciones iguales a la cuota líquida no hay ni a ingresar ni a devolver. -/
theorem cuotaDiferencial_cero (cuotaLiquida : Centimos) :
    cuotaDiferencial cuotaLiquida { retenciones := cuotaLiquida } = 0 := by
  unfold cuotaDiferencial MinoracionesCuotaDiferencial.total
  simp

/-! ## Comprobación de valores (art. 57) -/

/-- [LGT 57.1] Medios de comprobación de valores. -/
inductive MedioComprobacion where
  /-- Letra a): capitalización o imputación de rendimientos al porcentaje de la ley del tributo. -/
  | capitalizacionOImputacion
  /-- Letra b): estimación por referencia a valores de registros oficiales de carácter fiscal. -/
  | valoresDeRegistrosOficiales
  /-- Letra c): precios medios en el mercado. -/
  | preciosMediosDeMercado
  /-- Letra d): cotizaciones en mercados nacionales y extranjeros. -/
  | cotizacionesEnMercados
  /-- Letra e): dictamen de peritos de la Administración. -/
  | dictamenDePeritos
  /-- Letra f): valor asignado en las pólizas de contratos de seguros. -/
  | valorDePolizasDeSeguro
  /-- Letra g): valor asignado para la tasación de fincas hipotecadas. -/
  | valorDeTasacionHipotecaria
  /-- Letra h): precio o valor declarado de otras transmisiones del mismo bien. -/
  | precioDeOtrasTransmisiones
  /-- Letra i): cualquier otro medio que determine la ley propia de cada tributo. -/
  | otroMedioDeLaLeyDelTributo
  deriving Repr, DecidableEq

/-- [LGT 57.1] Los medios de comprobación del apartado 1 son las nueve letras del precepto. -/
def mediosDeComprobacion : List MedioComprobacion :=
  [.capitalizacionOImputacion, .valoresDeRegistrosOficiales, .preciosMediosDeMercado,
   .cotizacionesEnMercados, .dictamenDePeritos, .valorDePolizasDeSeguro, .valorDeTasacionHipotecaria,
   .precioDeOtrasTransmisiones, .otroMedioDeLaLeyDelTributo]

theorem los_medios_de_comprobacion_son_nueve (m : MedioComprobacion) :
    m ∈ mediosDeComprobacion := by
  cases m <;> decide

theorem medios_de_comprobacion_longitud : mediosDeComprobacion.length = 9 := by decide

/-- [LGT 57.1.b)] Registro oficial de carácter fiscal que se toma como referencia. -/
inductive RegistroOficialFiscal where
  /-- El Catastro Inmobiliario. -/
  | catastroInmobiliario
  /-- Cualquier otro registro oficial de carácter fiscal. -/
  | otroRegistroOficial
  deriving Repr, DecidableEq

/-- [LGT 57.1.b)] Para los bienes inmuebles el registro oficial de referencia es el Catastro
Inmobiliario. -/
def registroDeReferenciaParaInmuebles : RegistroOficialFiscal := .catastroInmobiliario

/-- [LGT 57.1.b)] La estimación por referencia aplica coeficientes multiplicadores a los valores del
registro tomado como referencia. -/
def valorPorReferencia (valorDelRegistro : Centimos) (coeficiente : PuntosBasicos) : Centimos :=
  aplicarPB valorDelRegistro coeficiente

/-- [LGT 57.2] La tasación pericial contradictoria puede utilizarse para confirmar o corregir la
valoración de cualquiera de los medios del apartado 1. -/
def admiteTasacionPericialContradictoria : MedioComprobacion → Bool := fun _ => true

theorem la_tasacion_pericial_cabe_en_todos_los_medios (m : MedioComprobacion) :
    admiteTasacionPericialContradictoria m = true := by
  cases m <;> rfl

/-- [LGT 57.3] Las normas de cada tributo regulan la aplicación de los medios del apartado 1: solo son
utilizables los que la ley propia del tributo prevea. -/
def medioPrevistoParaElTributo (previstos : List MedioComprobacion) (m : MedioComprobacion) : Bool :=
  previstos.contains m

/-- [LGT 57.3] El medio del art. 57.1.i) existe solo si la ley propia del tributo lo determina. -/
theorem el_medio_del_57_1_i_necesita_la_ley_del_tributo :
    medioPrevistoParaElTributo [.preciosMediosDeMercado] .otroMedioDeLaLeyDelTributo = false := by
  decide

/-- [LGT 57.1] [LGT 57.3] [LGT 57.4] Comprobación de valores de un elemento de la obligación. -/
structure ComprobacionDeValores where
  /-- Valor declarado por el obligado tributario. -/
  valorDeclarado : Centimos
  /-- Valor resultante de la comprobación administrativa. -/
  valorComprobado : Centimos
  /-- [LGT 57.3] El medio empleado está previsto en la ley propia del tributo. -/
  medioPrevistoEnLaLeyDelTributo : Bool := true
  /-- [LGT 57.4] La comprobación se realiza por el procedimiento de los arts. 134 y 135, salvo su
  apartado 1 del art. 134. -/
  porElProcedimientoDeLosArticulos134y135 : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 57.1] [LGT 57.3] [LGT 57.4] Valor que prevalece: el comprobado cuando la comprobación se ha
hecho con un medio previsto y por el procedimiento de los arts. 134 y 135; en otro caso, el
declarado. -/
def ComprobacionDeValores.valorQuePrevalece (c : ComprobacionDeValores) : Centimos :=
  if c.medioPrevistoEnLaLeyDelTributo && c.porElProcedimientoDeLosArticulos134y135 then
    c.valorComprobado
  else c.valorDeclarado

/-- [LGT 57.4] Sin el procedimiento de los arts. 134 y 135 la comprobación no desplaza al valor
declarado. -/
theorem sin_el_procedimiento_del_134_y_135_prevalece_lo_declarado (valor : Centimos) :
    (ComprobacionDeValores.valorQuePrevalece
      { valorDeclarado := valor, valorComprobado := valor + 100, porElProcedimientoDeLosArticulos134y135 := false })
      = valor := by
  unfold ComprobacionDeValores.valorQuePrevalece
  simp

/-- [LGT 57.4] Con medio previsto y procedimiento del 134 y 135 prevalece el valor comprobado. -/
example : ComprobacionDeValores.valorQuePrevalece
    { valorDeclarado := euros 100000, valorComprobado := euros 130000 } = euros 130000 := by decide

/-- [LGT 57.1.b)] La referencia a los valores del registro con coeficiente del 110 % eleva el valor de
referencia en un 10 %. -/
example : valorPorReferencia (euros 100000) 11000 = euros 110000 := by decide

/-! ## La deuda tributaria (art. 58) -/

/-- [LGT 58.1] [LGT 58.2] [LGT 58.3] Componentes que pueden figurar en una liquidación de deuda
tributaria. -/
inductive ComponenteDeuda where
  /-- [LGT 58.1] La cuota o cantidad a ingresar de la obligación principal o de pagos a cuenta. -/
  | cuota
  /-- [LGT 58.2.a)] El interés de demora. -/
  | interesDemora
  /-- [LGT 58.2.b)] Los recargos por declaración extemporánea. -/
  | recargoExtemporanea
  /-- [LGT 58.2.c)] Los recargos del período ejecutivo. -/
  | recargoEjecutivo
  /-- [LGT 58.2.d)] Los recargos exigibles legalmente sobre las bases o las cuotas. -/
  | otrosRecargosSobreBasesOCuotas
  /-- [LGT 58.3] Las sanciones tributarias del título IV. -/
  | sancion
  deriving Repr, DecidableEq

/-- [LGT 58.1] [LGT 58.2] Integran la deuda tributaria la cuota o cantidad a ingresar y, en su caso,
el interés de demora y los recargos. -/
def ComponenteDeuda.integraLaDeuda : ComponenteDeuda → Bool
  | .sancion => false
  | _ => true

/-- [LGT 58.3] Las sanciones tributarias no forman parte de la deuda tributaria. -/
theorem la_sancion_no_integra_la_deuda : ComponenteDeuda.integraLaDeuda .sancion = false := rfl

/-- [LGT 58.1] La cuota o cantidad a ingresar integra la deuda tributaria. -/
theorem la_cuota_integra_la_deuda : ComponenteDeuda.integraLaDeuda .cuota = true := rfl

/-- [LGT 58.2] Los cuatro componentes del apartado 2 integran la deuda tributaria. -/
theorem los_recargos_y_el_interes_integran_la_deuda :
    ComponenteDeuda.integraLaDeuda .interesDemora = true ∧
      ComponenteDeuda.integraLaDeuda .recargoExtemporanea = true ∧
        ComponenteDeuda.integraLaDeuda .recargoEjecutivo = true ∧
          ComponenteDeuda.integraLaDeuda .otrosRecargosSobreBasesOCuotas = true := by
  exact ⟨rfl, rfl, rfl, rfl⟩

/-- [LGT 58.3] En la recaudación de las sanciones se aplican las normas del Capítulo V del Título III,
las mismas que a la deuda tributaria. -/
inductive NormasDeRecaudacion where
  /-- Las normas del Capítulo V del Título III de la ley. -/
  | capituloVTituloIII
  deriving Repr, DecidableEq

/-- [LGT 58.3] La recaudación de todos los componentes, incluidas las sanciones, se rige por las mismas
normas. -/
def normasDeRecaudacion (_ : ComponenteDeuda) : NormasDeRecaudacion := .capituloVTituloIII

/-- [LGT 58.3] La sanción se recauda con las mismas normas que la cuota, aunque no forme parte de la
deuda tributaria. -/
theorem la_sancion_se_recauda_con_las_mismas_normas :
    normasDeRecaudacion .sancion = normasDeRecaudacion .cuota := rfl

/-- [LGT 58.1] [LGT 58.2] [LGT 58.3] Importes de una liquidación: la cuota o cantidad a ingresar, el
interés de demora, los recargos y, aparte, las sanciones. -/
structure DeudaTributaria where
  /-- [LGT 58.1] Cuota o cantidad a ingresar. -/
  cuota : Centimos
  /-- [LGT 58.2.a)] Interés de demora. -/
  interesDemora : Centimos := 0
  /-- [LGT 58.2.b)] Recargo por declaración extemporánea. -/
  recargoExtemporanea : Centimos := 0
  /-- [LGT 58.2.c)] Recargo del período ejecutivo. -/
  recargoEjecutivo : Centimos := 0
  /-- [LGT 58.2.d)] Otros recargos sobre bases o cuotas. -/
  otrosRecargosSobreBasesOCuotas : Centimos := 0
  /-- [LGT 58.3] Sanciones: no forman parte de la deuda y se registran aparte. -/
  sanciones : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 58.1] [LGT 58.2] Importe de la deuda tributaria: la cuota o cantidad a ingresar más, en su
caso, el interés de demora y los recargos. No incluye las sanciones del art. 58.3. -/
def DeudaTributaria.importe (d : DeudaTributaria) : Centimos :=
  d.cuota + d.interesDemora + d.recargoExtemporanea + d.recargoEjecutivo +
    d.otrosRecargosSobreBasesOCuotas

/-- [LGT 58.1] Sin interés ni recargos, la deuda tributaria es la cuota o cantidad a ingresar. -/
theorem la_deuda_es_la_cuota_sin_accesorios (cuota : Centimos) :
    (DeudaTributaria.mk cuota 0 0 0 0 0).importe = cuota := by
  simp [DeudaTributaria.importe]

/-- [LGT 58.3] Las sanciones no se suman a la deuda: una liquidación con 10.000 € de cuota y 4.000 € de
sanción tiene una deuda tributaria de 10.000 €. -/
example : (DeudaTributaria.mk (euros 10000) 0 0 0 0 (euros 4000)).importe = euros 10000 := by
  decide

/-- [LGT 58.3] Cambiar el importe de la sanción no altera la deuda tributaria. -/
theorem la_sancion_no_altera_el_importe_de_la_deuda (d : DeudaTributaria) (s : Centimos) :
    ({ d with sanciones := s }).importe = d.importe := rfl

/-- [LGT 58.2] Los recargos y el interés de demora se suman a la cuota: la deuda no baja de la cuota. -/
theorem la_cuota_no_supera_la_deuda (d : DeudaTributaria) : d.cuota ≤ d.importe := by
  unfold DeudaTributaria.importe
  have h1 : d.cuota ≤ d.cuota + d.interesDemora := Nat.le_add_right _ _
  have h2 : d.cuota + d.interesDemora ≤ d.cuota + d.interesDemora + d.recargoExtemporanea :=
    Nat.le_add_right _ _
  have h3 : d.cuota + d.interesDemora + d.recargoExtemporanea ≤
      d.cuota + d.interesDemora + d.recargoExtemporanea + d.recargoEjecutivo := Nat.le_add_right _ _
  have h4 : d.cuota + d.interesDemora + d.recargoExtemporanea + d.recargoEjecutivo ≤
      d.cuota + d.interesDemora + d.recargoExtemporanea + d.recargoEjecutivo +
        d.otrosRecargosSobreBasesOCuotas := Nat.le_add_right _ _
  exact Nat.le_trans h1 (Nat.le_trans h2 (Nat.le_trans h3 h4))

/-- [LGT 58.1] [LGT 58.2] [LGT 58.3] Total a recaudar: la deuda tributaria más las sanciones, que se
recaudan con las mismas normas ([LGT 58.3]). -/
def DeudaTributaria.totalARecaudar (d : DeudaTributaria) : Centimos :=
  d.importe + d.sanciones

/-- [LGT 58.3] La sanción solo aparece en el total a recaudar, nunca en la deuda tributaria. -/
theorem la_sancion_solo_entra_en_la_recaudacion (d : DeudaTributaria) :
    d.totalARecaudar = d.importe + d.sanciones := rfl

/-- [LGT 58.3] Sin sanciones, lo que se recauda es exactamente la deuda tributaria. -/
theorem sin_sanciones_los_dos_importes_coinciden (cuota : Centimos) :
    (DeudaTributaria.mk cuota 0 0 0 0 0).totalARecaudar = cuota := by
  simp [DeudaTributaria.totalARecaudar, DeudaTributaria.importe]

/-! ## Extinción de la deuda tributaria (art. 59) -/

/-- [LGT 59.1] Formas de extinción de las deudas tributarias. -/
inductive FormaExtincion where
  /-- El pago. -/
  | pago
  /-- La prescripción. -/
  | prescripcion
  /-- La compensación. -/
  | compensacion
  /-- La condonación. -/
  | condonacion
  /-- Los medios previstos en la normativa aduanera. -/
  | mediosAduaneros
  /-- Los demás medios previstos en las leyes. -/
  | otrosMediosLegales
  deriving Repr, DecidableEq

/-- [LGT 59.1] Formas de extinción que enumera el precepto. -/
def formasDeExtincion : List FormaExtincion :=
  [.pago, .prescripcion, .compensacion, .condonacion, .mediosAduaneros, .otrosMediosLegales]

theorem toda_forma_de_extincion_esta_en_la_lista (f : FormaExtincion) : f ∈ formasDeExtincion := by
  cases f <;> decide

/-- [LGT 59.2] Deuda que subsiste tras un pago, una compensación, una deducción sobre transferencias o
una condonación por importe parcial. -/
def deudaRestante (deuda extinguido : Centimos) : Centimos :=
  deuda - extinguido

/-- [LGT 59.2] El efecto liberatorio alcanza exclusivamente al importe pagado, compensado, deducido o
condonado: lo demás sigue debiéndose. -/
theorem efectos_liberatorios_solo_por_el_importe (deuda extinguido : Centimos)
    (h : extinguido ≤ deuda) : deuda - deudaRestante deuda extinguido = extinguido :=
  Nat.sub_sub_self h

/-- [LGT 59.2] Una extinción parcial deja deuda pendiente. -/
theorem la_extincion_parcial_no_extingue_la_deuda (deuda extinguido : Centimos)
    (h : extinguido < deuda) : 0 < deudaRestante deuda extinguido :=
  Nat.sub_pos_of_lt h

/-- [LGT 59.2] Pagar exactamente la deuda la extingue por completo. -/
theorem el_pago_total_extingue_la_deuda (deuda : Centimos) :
    deudaRestante deuda deuda = 0 :=
  Nat.sub_self deuda

/-! ## El pago: formas y momento (arts. 60 y 61) -/

/-- [LGT 60.1] [LGT 60.2] Formas de pago de la deuda tributaria. -/
inductive FormaPago where
  /-- [LGT 60.1] Pago en efectivo. -/
  | efectivo
  /-- [LGT 60.1] Pago mediante efectos timbrados, cuando se disponga reglamentariamente. -/
  | efectosTimbrados
  /-- [LGT 60.1] Pago por técnicas y medios electrónicos, informáticos o telemáticos. -/
  | mediosElectronicos
  /-- [LGT 60.2] Pago en especie, cuando una ley lo disponga expresamente. -/
  | enEspecie
  deriving Repr, DecidableEq

/-- [LGT 60.1] Todas las formas de pago del precepto son admisibles en los términos que él mismo
fija. -/
def FormaPago.admisible : FormaPago → Bool := fun _ => true

/-- [LGT 60.2] Resultado de una solicitud de pago en especie. -/
inductive ResultadoSolicitud where
  /-- Solicitud admitida. -/
  | admitida
  /-- Solicitud inadmitida. -/
  | inadmision
  deriving Repr, DecidableEq

/-- [LGT 60.2] El pago en especie se admite en período voluntario o ejecutivo si una ley lo dispone
expresamente, pero no respecto de las deudas inaplazables del art. 65.2, cuya solicitud es objeto de
inadmisión. -/
def resultadoSolicitudPagoEnEspecie (leyLoDispone inaplazable : Bool) : ResultadoSolicitud :=
  if leyLoDispone && !inaplazable then .admitida else .inadmision

/-- [LGT 60.2] Con ley expresa y deuda aplazable, la solicitud de pago en especie se admite. -/
example : resultadoSolicitudPagoEnEspecie true false = .admitida := by decide

/-- [LGT 60.2] Sin ley expresa no hay pago en especie. -/
example : resultadoSolicitudPagoEnEspecie false false = .inadmision := by decide

/-- [LGT 60.2] Una deuda inaplazable del art. 65.2 no admite pago en especie, aunque la ley lo prevea
con carácter general. -/
theorem el_pago_en_especie_no_cabe_en_las_deudas_inaplazables :
    resultadoSolicitudPagoEnEspecie true true = .inadmision := by decide

/-- [LGT 61] Datos del pago para decidir cuándo se entiende pagada la deuda. -/
structure PagoEfectuado where
  /-- Forma empleada. -/
  forma : FormaPago
  /-- [LGT 61.1] Ingreso del importe en las cajas de los órganos competentes, oficinas recaudadoras o
  entidades autorizadas. -/
  ingresoEnCajas : Bool := false
  /-- [LGT 61.2] Uso de los efectos timbrados en la forma que reglamentariamente se determine. -/
  efectosUtilizadosReglamentariamente : Bool := false
  /-- [LGT 61.3] Se ha alcanzado el momento que señalan las normas del pago en especie. -/
  momentoDelPagoEnEspecieCumplido : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 61.1] [LGT 61.2] [LGT 61.3] ¿Se entiende pagada la deuda? En efectivo y por medios
electrónicos, cuando se ha ingresado el importe; con efectos timbrados, cuando se utilizan; en
especie, cuando se alcanza el momento de sus normas. -/
def PagoEfectuado.entiendePagada (p : PagoEfectuado) : Bool :=
  match p.forma with
  | .efectivo => p.ingresoEnCajas
  | .mediosElectronicos => p.ingresoEnCajas
  | .efectosTimbrados => p.efectosUtilizadosReglamentariamente
  | .enEspecie => p.momentoDelPagoEnEspecieCumplido

/-- [LGT 61.1] Sin ingreso en las cajas no hay pago en efectivo. -/
example : ¬ PagoEfectuado.entiendePagada { forma := .efectivo } = true := by decide

/-- [LGT 61.1] Ingresado el importe, la deuda en efectivo se entiende pagada. -/
example : PagoEfectuado.entiendePagada { forma := .efectivo, ingresoEnCajas := true } = true := by
  decide

/-- [LGT 61.2] Con efectos timbrados el pago se entiende producido cuando se utilizan en la forma
reglamentaria. -/
example : PagoEfectuado.entiendePagada { forma := .efectosTimbrados } = false := by decide
example : PagoEfectuado.entiendePagada
    { forma := .efectosTimbrados, efectosUtilizadosReglamentariamente := true } = true := by decide

/-- [LGT 61.3] En el pago en especie el momento lo fijan sus normas, no el ingreso en cajas. -/
example : PagoEfectuado.entiendePagada
    { forma := .enEspecie, ingresoEnCajas := true } = false := by decide

/-- [LGT 61.1] [LGT 61.2] [LGT 61.3] Cada forma de pago tiene su propio hecho determinante del pago: el
mismo dato no basta para dos formas distintas. -/
theorem cada_forma_tiene_su_momento (cajas timbrados especie : Bool) :
    PagoEfectuado.entiendePagada
        { forma := .efectosTimbrados, ingresoEnCajas := cajas,
          efectosUtilizadosReglamentariamente := timbrados,
          momentoDelPagoEnEspecieCumplido := especie } = timbrados := rfl

/-! ## Plazos para el pago (art. 62) -/

/-- [LGT 62.1] Plazo de pago de las deudas resultantes de una autoliquidación: el que establezca la
normativa de cada tributo. -/
def plazoDeAutoliquidacion (plazoDeLaNormativaDelTributo : Nat) : Nat :=
  plazoDeLaNormativaDelTributo

/-- [LGT 62.2] [LGT 62.5] Tramo del mes al que pertenece el día de la notificación: del uno al 15
(primera quincena) o del 16 al último día (segunda quincena). -/
inductive TramoNotificacion where
  /-- Notificación entre los días uno y 15. -/
  | primeraQuincena
  /-- Notificación entre los días 16 y el último de cada mes. -/
  | segundaQuincena
  deriving Repr, DecidableEq

/-- [LGT 62.2] [LGT 62.5] Tramo al que pertenece el día de la notificación. -/
def tramoDe (dia : Nat) : TramoNotificacion :=
  if dia ≤ 15 then .primeraQuincena else .segundaQuincena

/-- [LGT 62.2.a)] Una notificación entre los días uno y 15 cae en la primera quincena. -/
theorem tramoDe_primeraQuincena {dia : Nat} (h : dia ≤ 15) : tramoDe dia = .primeraQuincena :=
  ite_eq_left h

/-- [LGT 62.2.b)] Una notificación entre los días 16 y el último cae en la segunda quincena. -/
theorem tramoDe_segundaQuincena {dia : Nat} (h : ¬ dia ≤ 15) : tramoDe dia = .segundaQuincena :=
  ite_eq_right h

/-- [LGT 62.2] [LGT 62.5] Vencimiento del plazo de ingreso expresado como desplazamiento desde el mes de
la notificación: `meses` meses después y `dia` de ese mes. -/
structure Vencimiento where
  /-- Meses que se suman al mes de la notificación (0 = el mismo mes). -/
  meses : Nat
  /-- Día del mes de vencimiento. -/
  dia : Nat
  deriving Repr, DecidableEq

/-- [LGT 62.2] [LGT 62.5] Orden de los vencimientos: primero por meses y después por días. -/
def Vencimiento.antesOIgual (a b : Vencimiento) : Bool :=
  a.meses < b.meses || (a.meses == b.meses && a.dia ≤ b.dia)

theorem antesOIgual_refl (v : Vencimiento) : v.antesOIgual v = true := by
  unfold Vencimiento.antesOIgual
  simp

/-- [LGT 62.2] Plazo de pago en período voluntario de las deudas resultantes de liquidaciones
practicadas por la Administración: hasta el día 20 del mes posterior si la notificación se realiza
entre los días uno y 15, y hasta el día 5 del segundo mes posterior si se realiza entre los días 16 y
el último. -/
def vencimientoVoluntarioLiquidacion (diaNotificacion : Nat) : Vencimiento :=
  match tramoDe diaNotificacion with
  | .primeraQuincena => ⟨1, 20⟩
  | .segundaQuincena => ⟨2, 5⟩

/-- [LGT 62.5] Plazo de pago una vez iniciado el período ejecutivo y notificada la providencia de
apremio: hasta el día 20 del mismo mes si la notificación se realiza entre los días uno y 15, y hasta
el día 5 del mes siguiente si se realiza entre los días 16 y el último. -/
def vencimientoEjecutivoApremio (diaNotificacion : Nat) : Vencimiento :=
  match tramoDe diaNotificacion with
  | .primeraQuincena => ⟨0, 20⟩
  | .segundaQuincena => ⟨1, 5⟩

/-- [LGT 62.2.a)] Notificada el día 10 de marzo, la liquidación se paga hasta el 20 de abril. -/
example : vencimientoVoluntarioLiquidacion 10 = ⟨1, 20⟩ := by decide

/-- [LGT 62.2.b)] Notificada el día 20 de marzo, la liquidación se paga hasta el 5 de mayo. -/
example : vencimientoVoluntarioLiquidacion 20 = ⟨2, 5⟩ := by decide

/-- [LGT 62.2.a)] El día 15 es el último de la primera quincena. -/
example : vencimientoVoluntarioLiquidacion 15 = ⟨1, 20⟩ := by decide

/-- [LGT 62.2.b)] El día 16 es el primero de la segunda quincena. -/
example : vencimientoVoluntarioLiquidacion 16 = ⟨2, 5⟩ := by decide

/-- [LGT 62.5.a)] Notificada la providencia el día 10 de marzo, se paga hasta el 20 de marzo. -/
example : vencimientoEjecutivoApremio 10 = ⟨0, 20⟩ := by decide

/-- [LGT 62.5.b)] Notificada la providencia el día 20 de marzo, se paga hasta el 5 de abril. -/
example : vencimientoEjecutivoApremio 20 = ⟨1, 5⟩ := by decide

/-- [LGT 62.2] El plazo voluntario nunca vence el mismo mes de la notificación: es el día 20 del mes
posterior o el día 5 del segundo mes posterior. -/
theorem el_plazo_voluntario_nunca_vence_el_mismo_mes (dia : Nat) :
    1 ≤ (vencimientoVoluntarioLiquidacion dia).meses := by
  unfold vencimientoVoluntarioLiquidacion
  split <;> decide

/-- [LGT 62.5] El plazo del apremio vence dentro del mes de la notificación o en el siguiente: es más
corto que el del art. 62.2. -/
theorem el_plazo_del_apremio_es_el_mas_corto (dia : Nat) :
    (vencimientoEjecutivoApremio dia).antesOIgual (vencimientoVoluntarioLiquidacion dia) = true := by
  unfold vencimientoEjecutivoApremio vencimientoVoluntarioLiquidacion
  split <;> decide

/-- [LGT 62.2] [LGT 62.5] El mismo día de notificación da vencimientos distintos en período voluntario y
en período ejecutivo. -/
example : vencimientoEjecutivoApremio 10 ≠ vencimientoVoluntarioLiquidacion 10 := by decide

/-- [LGT 62.2] [LGT 62.5] La notificación de la segunda quincena da el plazo más largo en los dos
períodos. -/
theorem la_segunda_quincena_da_el_plazo_mas_largo (dia : Nat) (h : 15 < dia) :
    (vencimientoVoluntarioLiquidacion dia).meses = 2 := by
  rw [vencimientoVoluntarioLiquidacion, tramoDe_segundaQuincena (by omega)]

/-- [LGT 62.2] [LGT 62.5] El vencimiento se traslada al inmediato hábil siguiente cuando el día fijado
no fuera hábil. -/
def vencimientoEfectivo (v inmediatoHabilSiguiente : Vencimiento) (vencimientoEsHabil : Bool) :
    Vencimiento :=
  if vencimientoEsHabil then v else inmediatoHabilSiguiente

/-- [LGT 62.2] [LGT 62.5] Si el día de vencimiento es hábil, no hay traslado. -/
theorem el_dia_habil_no_traslada_el_vencimiento (v w : Vencimiento) :
    vencimientoEfectivo v w true = v := by
  unfold vencimientoEfectivo
  exact ite_eq_left rfl

/-- [LGT 62.2] [LGT 62.5] Si el día de vencimiento no es hábil, se pasa al inmediato hábil siguiente. -/
theorem el_dia_inhabil_traslada_el_vencimiento (v w : Vencimiento) :
    vencimientoEfectivo v w false = w := by
  unfold vencimientoEfectivo
  exact ite_eq_right (by decide)

/-- [LGT 62.3] Período anual de pago de las deudas de notificación colectiva y periódica. -/
structure PeriodoAnual where
  /-- Mes de inicio. -/
  mesInicio : Nat
  /-- Día de inicio. -/
  diaInicio : Nat
  /-- Mes final. -/
  mesFin : Nat
  /-- Día final. -/
  diaFin : Nat
  deriving Repr, DecidableEq

/-- [LGT 62.3] Período por defecto de las deudas de notificación colectiva y periódica que no tengan
otro plazo en sus normas reguladoras: del día uno de septiembre al 20 de noviembre. -/
def periodoColectivoPorDefecto : PeriodoAnual := ⟨9, 1, 11, 20⟩

/-- [LGT 62.3] Duración del período en meses, contada de fecha a fecha. -/
def mesesDelPeriodo (p : PeriodoAnual) : Int :=
  let completo : Int := (p.mesFin : Int) - (p.mesInicio : Int)
  if p.diaInicio ≤ p.diaFin then completo else completo - 1

/-- [LGT 62.3] La Administración puede modificar el plazo del apartado 3 siempre que no sea inferior a
dos meses. -/
def PeriodoAnual.admisible (p : PeriodoAnual) : Prop :=
  2 ≤ mesesDelPeriodo p

instance (p : PeriodoAnual) : Decidable p.admisible :=
  inferInstanceAs (Decidable (2 ≤ mesesDelPeriodo p))

/-- [LGT 62.3] El período por defecto (1 de septiembre a 20 de noviembre) dura dos meses y es
admisible. -/
example : periodoColectivoPorDefecto.admisible := by decide

/-- [LGT 62.3] Un período del 1 de octubre al 20 de noviembre dura un mes: no llega al mínimo de dos
meses. -/
example : ¬ (PeriodoAnual.mk 10 1 11 20).admisible := by decide

/-- [LGT 62.3] Un período de 20 de septiembre a 1 de noviembre tampoco llega a dos meses de fecha a
fecha. -/
example : ¬ (PeriodoAnual.mk 9 20 11 1).admisible := by decide

/-- [LGT 62.3] Un período acortado a dos meses justos sí es admisible. -/
example : (PeriodoAnual.mk 9 20 11 20).admisible := by decide

/-- [LGT 62.4] Momento del pago de las deudas que deban abonarse mediante efectos timbrados. -/
inductive MomentoDelPago where
  /-- En el momento de realización del hecho imponible. -/
  | realizacionDelHechoImponible
  /-- En el plazo que disponga su normativa específica. -/
  | elDeSuNormativaEspecifica
  deriving Repr, DecidableEq

/-- [LGT 62.4] Las deudas por efectos timbrados se pagan al realizarse el hecho imponible, salvo que su
normativa específica disponga otro plazo. -/
def momentoPagoConEfectosTimbrados (otroPlazoEnSuNormativa : Bool) : MomentoDelPago :=
  if otroPlazoEnSuNormativa then .elDeSuNormativaEspecifica else .realizacionDelHechoImponible

/-- [LGT 62.4] Sin plazo específico, el pago con efectos timbrados coincide con el hecho imponible. -/
example : momentoPagoConEfectosTimbrados false = .realizacionDelHechoImponible := by decide

/-- [LGT 62.6] Plazo de pago requerido al obligado en el marco de la asistencia mutua: el mismo esquema
del apartado 5. -/
def vencimientoAsistenciaMutua (diaNotificacion : Nat) : Vencimiento :=
  vencimientoEjecutivoApremio diaNotificacion

/-- [LGT 62.6] El plazo de la asistencia mutua es el del apartado 5. -/
theorem la_asistencia_mutua_usa_el_esquema_del_apartado_5 (dia : Nat) :
    vencimientoAsistenciaMutua dia = vencimientoEjecutivoApremio dia := rfl

/-- [LGT 62.6] Cuando la norma reguladora de la asistencia mutua lo permita, la Administración puede
desarrollar actuaciones recaudatorias sin esperar a que concluya el plazo. -/
def puedeRecaudarAntesDeQueConcluyaElPlazo (laNormaDeAsistenciaMutuaLoPermite : Bool) : Bool :=
  laNormaDeAsistenciaMutuaLoPermite

/-- [LGT 62.6] Sin habilitación de la norma de asistencia mutua hay que esperar al plazo. -/
example : puedeRecaudarAntesDeQueConcluyaElPlazo false = false := by decide

/-- [LGT 62.7] Plazo de las deudas aduaneras y fiscales derivadas de operaciones de comercio exterior:
el que establezca su propia normativa. -/
def plazoDeComercioExterior (plazoDeSuNormativa : Nat) : Nat :=
  plazoDeSuNormativa

/-- [LGT 62.8] Suspensión del ingreso cuando otro obligado presenta una declaración de la que resulta
una cantidad a devolver destinada a cancelar la deuda. -/
structure SuspensionPorDevolucion where
  /-- Importe de la deuda cuya suspensión se pretende. -/
  importeDeudaSuspendida : Centimos
  /-- Importe de la devolución solicitada. -/
  devolucionSolicitada : Centimos
  /-- Importe de la devolución finalmente reconocida. -/
  devolucionReconocida : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 62.8] El importe de la deuda suspendida no puede ser superior a la devolución solicitada. -/
def SuspensionPorDevolucion.admisible (s : SuspensionPorDevolucion) : Prop :=
  s.importeDeudaSuspendida ≤ s.devolucionSolicitada

instance (s : SuspensionPorDevolucion) : Decidable s.admisible :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [LGT 62.8] Una deuda suspendida de 10.000 € con una devolución solicitada de 8.000 € no cabe:
supera la devolución. -/
example : ¬ SuspensionPorDevolucion.admisible
    { importeDeudaSuspendida := euros 10000, devolucionSolicitada := euros 8000 } := by decide

/-- [LGT 62.8] Una deuda de 8.000 € con 10.000 € de devolución solicitada sí cabe. -/
example : SuspensionPorDevolucion.admisible
    { importeDeudaSuspendida := euros 8000, devolucionSolicitada := euros 10000 } := by decide

/-- [LGT 62.8] La deuda suspendida se extingue en el importe que proceda de la devolución reconocida. -/
def SuspensionPorDevolucion.deudaExtinguida (s : SuspensionPorDevolucion) : Centimos :=
  minCentimos s.importeDeudaSuspendida s.devolucionReconocida

/-- [LGT 62.8] La extinción con cargo a la devolución no puede superar la deuda suspendida. -/
theorem la_extincion_no_supera_la_deuda_suspendida (s : SuspensionPorDevolucion) :
    s.deudaExtinguida ≤ s.importeDeudaSuspendida := minCentimos_le_izquierda _ _

/-- [LGT 62.8] Sobre la deuda cancelada con cargo a la devolución no se devengan intereses de
demora. -/
def interesesSobreLaDeudaCancelada : Centimos := 0

theorem la_deuda_cancelada_no_devenga_intereses :
    interesesSobreLaDeudaCancelada = 0 := rfl

/-- [LGT 62.9] Datos de la doble imposición sobre la misma operación que permite suspender el
ingreso. -/
structure DoblePagoMismaOperacion where
  /-- Se ha satisfecho a la misma u otra Administración una deuda tributaria por la misma operación. -/
  seHaSatisfechoOtraDeudaTributaria : Bool := false
  /-- Se ha soportado la repercusión de otro impuesto. -/
  seHaSoportadoRepercusionDeOtroImpuesto : Bool := false
  /-- El pago realizado o la repercusión soportada es incompatible con la deuda exigida. -/
  esIncompatibleConLaDeudaExigida : Bool := false
  /-- En el caso de repercusión, el sujeto pasivo tiene derecho a la completa deducción del importe
  soportado. -/
  tieneDerechoALaDeduccionCompleta : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 62.9] Procede la suspensión sin garantías cuando por la misma operación se ha satisfecho otra
deuda incompatible con la exigida o se ha soportado la repercusión de otro impuesto incompatible sin
derecho a la completa deducción. -/
def DoblePagoMismaOperacion.procedeLaSuspension (d : DoblePagoMismaOperacion) : Bool :=
  d.esIncompatibleConLaDeudaExigida &&
    (d.seHaSatisfechoOtraDeudaTributaria ||
      (d.seHaSoportadoRepercusionDeOtroImpuesto && !d.tieneDerechoALaDeduccionCompleta))

/-- [LGT 62.9] Con deuda duplicada incompatible, la suspensión procede. -/
example : (DoblePagoMismaOperacion.mk true false true true).procedeLaSuspension = true := by decide

/-- [LGT 62.9] Con derecho a la deducción completa del importe soportado, la repercusión no permite
suspender. -/
example : (DoblePagoMismaOperacion.mk false true true true).procedeLaSuspension = false := by decide

/-- [LGT 62.9] Sin incompatibilidad con la deuda exigida no hay suspensión, aunque se haya pagado dos
veces. -/
example : (DoblePagoMismaOperacion.mk true false false true).procedeLaSuspension = false := by decide

/-- [LGT 62.9] El derecho a la deducción completa solo excluye la suspensión en el supuesto de
repercusión: si lo que se ha satisfecho es otra deuda tributaria, la suspensión procede igualmente. -/
theorem el_derecho_a_la_deduccion_solo_excluye_la_repercusion :
    (DoblePagoMismaOperacion.mk true false true true).procedeLaSuspension = true ∧
      (DoblePagoMismaOperacion.mk false true true true).procedeLaSuspension = false := by
  exact ⟨by decide, by decide⟩

/-! ## Imputación de pagos (art. 63) y consignación (art. 64) -/

/-- [LGT 63.3] Deuda tributaria pendiente con la fecha en que fue exigible. -/
structure DeudaConFecha where
  /-- Importe pendiente, en céntimos. -/
  importe : Centimos
  /-- Fecha en que la deuda fue exigible. -/
  exigibleDesde : Fecha
  deriving Repr, DecidableEq

/-- [LGT 63.3] Deuda más antigua de una lista, según la fecha en que cada una fue exigible. -/
def masAntigua : List DeudaConFecha → Option DeudaConFecha
  | [] => none
  | d :: ds =>
    match masAntigua ds with
    | none => some d
    | some m => if d.exigibleDesde.le m.exigibleDesde then some d else some m

/-- [LGT 63.3] Con una sola deuda, el pago se imputa a ella. -/
theorem masAntigua_de_una_sola (d : DeudaConFecha) : masAntigua [d] = some d := by
  simp [masAntigua]

/-- [LGT 63.3] Con dos deudas, el pago forzoso se imputa a la que fue exigible antes. -/
theorem masAntigua_de_dos (a b : DeudaConFecha) :
    masAntigua [a, b] = (if a.exigibleDesde.le b.exigibleDesde then some a else some b) := by
  simp [masAntigua]

/-- [LGT 63.3] Entre una deuda exigible en enero de 2026 y otra exigible en diciembre de 2025, la
ejecución forzosa se aplica a la de 2025. -/
example : masAntigua [{ importe := euros 1000, exigibleDesde := ⟨2026, 1, 10⟩ },
    { importe := euros 5000, exigibleDesde := ⟨2025, 12, 1⟩ }]
    = some { importe := euros 5000, exigibleDesde := ⟨2025, 12, 1⟩ } := by decide

/-- [LGT 63.1] Deudas a las que el obligado puede imputar libremente cada pago: todas las suyas. -/
def destinosDeLibreImputacion (deudas : List DeudaConFecha) : List DeudaConFecha := deudas

/-- [LGT 63.1] Las deudas tributarias son autónomas: en período voluntario el obligado puede imputar el
pago a cualquiera de ellas, también a la más moderna. -/
theorem en_voluntario_cualquier_deuda_es_destino (deudas : List DeudaConFecha) :
    destinosDeLibreImputacion deudas = deudas := rfl

/-- [LGT 63.2] Estado de la recaudación de un obligado con deudas anteriores pendientes. -/
structure EstadoDeLaRecaudacion where
  /-- Importe de las deudas anteriores que siguen en descubierto. -/
  anterioresEnDescubierto : Centimos
  /-- Se ha cobrado un débito de vencimiento posterior. -/
  posteriorCobrado : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 63.2] Derecho pendiente de la Administración: las deudas anteriores en descubierto. -/
def EstadoDeLaRecaudacion.derechoPendiente (e : EstadoDeLaRecaudacion) : Centimos :=
  e.anterioresEnDescubierto

/-- [LGT 63.2] El cobro de un débito de vencimiento posterior no extingue el derecho a percibir los
anteriores en descubierto. -/
theorem el_cobro_posterior_no_extingue_lo_anterior (anteriores : Centimos) :
    (EstadoDeLaRecaudacion.mk anteriores true).derechoPendiente = anteriores := rfl

/-- [LGT 63.2] Además, el importe de lo anteriormente pendiente no se minora con el cobro posterior. -/
theorem el_cobro_posterior_no_minora_lo_pendiente (e : EstadoDeLaRecaudacion) :
    ({ e with posteriorCobrado := true }).derechoPendiente = e.derechoPendiente := rfl

/-- [LGT 63.4] Acreedores públicos que pueden concurrir en la ejecución forzosa. -/
inductive AcreedorPublico where
  /-- La Administración a la que se debe el tributo. -/
  | administracion
  /-- Una entidad de derecho público dependiente de ella. -/
  | entidadDependiente
  deriving Repr, DecidableEq

/-- [LGT 63.4] Cuando se acumulan deudas a favor de una Administración y de entidades dependientes de
ella, tienen preferencia para su cobro las de la Administración. -/
def tienePreferencia : AcreedorPublico → AcreedorPublico → Bool
  | .administracion, .entidadDependiente => true
  | _, _ => false

/-- [LGT 63.4] La Administración cobra antes que su entidad dependiente. -/
theorem la_administracion_cobra_antes_que_su_entidad :
    tienePreferencia .administracion .entidadDependiente = true := rfl

/-- [LGT 63.4] La preferencia no se invierte. -/
theorem la_entidad_dependiente_no_cobra_antes :
    tienePreferencia .entidadDependiente .administracion = false := rfl

/-- [LGT 63.4] Entre dos entidades dependientes no hay preferencia del apartado 4. -/
theorem entre_entidades_no_hay_preferencia :
    tienePreferencia .entidadDependiente .entidadDependiente = false := rfl

/-- [LGT 64] Consignación del importe de la deuda y de las costas reglamentariamente devengadas. -/
structure Consignacion where
  /-- Importe consignado de la deuda. -/
  importe : Centimos
  /-- Costas reglamentariamente devengadas. -/
  costasDevengadas : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 64] Lugar de la consignación. -/
inductive LugarConsignacion where
  /-- La Caja General de Depósitos. -/
  | cajaGeneralDeDepositos
  /-- Alguna de sus sucursales. -/
  | sucursal
  /-- El órgano equivalente de las restantes Administraciones públicas. -/
  | organoEquivalente
  deriving Repr, DecidableEq

/-- [LGT 64] Todos los lugares del precepto son válidos para consignar. -/
def lugarValido : LugarConsignacion → Bool := fun _ => true

/-- [LGT 64] Efectos que las disposiciones reglamentarias atribuyen a la consignación. -/
inductive EfectoConsignacion where
  /-- Efecto liberatorio. -/
  | liberatorio
  /-- Efecto suspensivo. -/
  | suspensivo
  deriving Repr, DecidableEq

/-- [LGT 64] Importe total consignado: deuda más costas. -/
def Consignacion.total (c : Consignacion) : Centimos :=
  c.importe + c.costasDevengadas

/-- [LGT 64] La consignación comprende la deuda y, en su caso, las costas. -/
theorem la_consignacion_comprende_las_costas (c : Consignacion) :
    c.total = c.importe + c.costasDevengadas := rfl

/-- [LGT 64] Sin costas, la consignación es el importe de la deuda. -/
theorem sin_costas_la_consignacion_es_la_deuda (importe : Centimos) :
    (Consignacion.mk importe 0).total = importe := by
  simp [Consignacion.total]

/-! ## Aplazamiento y fraccionamiento del pago (art. 65) -/

/-- [LGT 65.2] Datos de una deuda cuya situación económico-financiera se examina para aplazarla o
fraccionarla. -/
structure DatosDeudaAplazable where
  /-- Letra a): la exacción se realiza por medio de efectos timbrados. -/
  exaccionPorEfectosTimbrados : Bool := false
  /-- Letra b): obligación que debe cumplir el retenedor o el obligado a ingresos a cuenta. -/
  esRetencionOIngresoACuenta : Bool := false
  /-- Letra c): en concurso, crédito contra la masa. -/
  esCreditoContraLaMasaEnConcurso : Bool := false
  /-- Letra d): ejecución de decisiones de recuperación de ayudas de Estado. -/
  esRecuperacionDeAyudaDeEstado : Bool := false
  /-- Letra e): resolución firme desestimatoria previamente suspendida. -/
  esResolucionFirmePreviamenteSuspendida : Bool := false
  /-- Letra f): tributo que debe ser legalmente repercutido. -/
  esTributoLegalmenteRepercutido : Bool := false
  /-- Letra f): se justifica que las cuotas repercutidas no han sido efectivamente pagadas. -/
  cuotasRepercutidasImpagadasJustificadas : Bool := false
  /-- Letra g): obligado a realizar pagos fraccionados del Impuesto sobre Sociedades. -/
  esPagoFraccionadoDelImpuestoSobreSociedades : Bool := false
  /-- Letra f), segundo supuesto: pagos a cuenta que deban realizarse en el régimen de declaración
  anual del Impuesto sobre el Valor Añadido. -/
  esPagoACuentaDelRegimenAnualDelIVA : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 65.2] Calificación de deuda inaplazable e infrazionable: las letras a) a g), con la excepción
de la letra f) cuando se justifica que las cuotas repercutidas no se han pagado. -/
def DatosDeudaAplazable.esInaplazable (d : DatosDeudaAplazable) : Bool :=
  d.exaccionPorEfectosTimbrados || d.esRetencionOIngresoACuenta ||
    d.esCreditoContraLaMasaEnConcurso || d.esRecuperacionDeAyudaDeEstado ||
      d.esResolucionFirmePreviamenteSuspendida ||
        (d.esTributoLegalmenteRepercutido && !d.cuotasRepercutidasImpagadasJustificadas) ||
          d.esPagoFraccionadoDelImpuestoSobreSociedades || d.esPagoACuentaDelRegimenAnualDelIVA

/-- [LGT 65.2.a)] Las deudas cuya exacción se realiza por efectos timbrados no se aplazan. -/
theorem los_efectos_timbrados_son_inaplazables :
    (DatosDeudaAplazable.mk true false false false false false false false false).esInaplazable = true := by
  decide

/-- [LGT 65.2.b)] Las retenciones y los ingresos a cuenta son inaplazables. -/
theorem las_retenciones_son_inaplazables :
    (DatosDeudaAplazable.mk false true false false false false false false false).esInaplazable = true := by
  decide

/-- [LGT 65.2.c)] En concurso, los créditos contra la masa son inaplazables. -/
theorem los_creditos_contra_la_masa_son_inaplazables :
    (DatosDeudaAplazable.mk false false true false false false false false false).esInaplazable = true := by
  decide

/-- [LGT 65.2.d)] Las deudas por recuperación de ayudas de Estado son inaplazables. -/
theorem las_ayudas_de_estado_son_inaplazables :
    (DatosDeudaAplazable.mk false false false true false false false false false).esInaplazable = true := by
  decide

/-- [LGT 65.2.e)] Las liquidaciones firmes recurridas y previamente suspendidas son inaplazables. -/
theorem las_resoluciones_firmes_suspendidas_son_inaplazables :
    (DatosDeudaAplazable.mk false false false false true false false false false).esInaplazable = true := by
  decide

/-- [LGT 65.2.f)] Las cuotas de tributos repercutidos son inaplazables mientras no se justifique el
impago. -/
theorem los_tributos_repercutidos_son_inaplazables :
    (DatosDeudaAplazable.mk false false false false false true false false false).esInaplazable = true := by
  decide

/-- [LGT 65.2.f)] Justificado el impago de las cuotas repercutidas, la deuda deja de ser inaplazable:
es la excepción del precepto. -/
theorem con_impago_justificado_el_tributo_repercutido_es_aplazable :
    (DatosDeudaAplazable.mk false false false false false true true false false).esInaplazable = false := by
  decide

/-- [LGT 65.2.f)] Los pagos a cuenta del régimen de declaración anual del Impuesto sobre el Valor
Añadido son inaplazables, y la excepción del impago justificado no les alcanza: el precepto la refiere
solo a los tributos repercutidos. -/
theorem los_pagos_a_cuenta_del_iva_anual_son_inaplazables :
    (DatosDeudaAplazable.mk false false false false false false false false true).esInaplazable
      = true := by
  decide

/-- [LGT 65.2.f)] La justificación del impago no hace aplazable el pago a cuenta del régimen de
declaración anual del IVA. -/
theorem el_impago_justificado_no_alcanza_al_iva_anual :
    (DatosDeudaAplazable.mk false false false false false true true false true).esInaplazable
      = true := by
  decide

/-- [LGT 65.2.f)] Alcance de la excepción del impago justificado: solo libera de la inaplazabilidad el
importe de las cuotas repercutidas efectivamente no pagadas, no el resto de la deuda por el mismo
tributo, que sigue bajo el régimen general del art. 65.1.
Interpretación: la letra f) exceptúa las deudas por tributos repercutidos «salvo que se justifique
debidamente que las cuotas repercutidas no han sido efectivamente pagadas»; lo que se justifica es el
impago de unas cuotas concretas, de modo que la excepción alcanza a su importe y no a la totalidad de la
deuda, cuya parte repercutida y ya cobrada permanece inaplazable.
Caso: de una deuda de 30.000 € por IVA repercutido, el obligado justifica que 21.000 € de cuotas
repercutidas no se han cobrado: son aplazables 21.000 € y los 9.000 € restantes siguen siendo
inaplazables.
Fuente: [LGT 65.2.f)] (BOE-A-2003-23186). -/
def importeAplazableDeCuotasRepercutidas (deudaTotal cuotasRepercutidasImpagadas : Centimos)
    (seJustificaElImpago : Bool) : Centimos :=
  if seJustificaElImpago then minCentimos cuotasRepercutidasImpagadas deudaTotal else 0

/-- [LGT 65.2.f)] Importe de la deuda por tributo repercutido que sigue siendo inaplazable: el total
menos la parte de cuotas impagadas que la excepción hace aplazable. -/
def importeInaplazablePorRepercusion (deudaTotal cuotasRepercutidasImpagadas : Centimos)
    (seJustificaElImpago : Bool) : Centimos :=
  deudaTotal -
    importeAplazableDeCuotasRepercutidas deudaTotal cuotasRepercutidasImpagadas seJustificaElImpago

/-- [LGT 65.2.f)] De 30.000 € de deuda repercutida con 21.000 € de cuotas impagadas justificadas, se
aplazan 21.000 €. -/
example :
    importeAplazableDeCuotasRepercutidas (euros 30000) (euros 21000) true = euros 21000 := by decide

/-- [LGT 65.2.f)] Los 9.000 € restantes de esa misma deuda no se aplazan: la excepción no alcanza a toda
la deuda. -/
example :
    importeInaplazablePorRepercusion (euros 30000) (euros 21000) true = euros 9000 := by decide

/-- [LGT 65.2.f)] Sin justificar el impago no se aplaza nada de la deuda por tributo repercutido. -/
example :
    importeAplazableDeCuotasRepercutidas (euros 30000) (euros 21000) false = 0 := by decide

/-- [LGT 65.2.f)] El impago justificado no puede exceder de la propia deuda. -/
example :
    importeAplazableDeCuotasRepercutidas (euros 30000) (euros 40000) true = euros 30000 := by decide

/-- [LGT 65.2.f)] Lo aplazado por la excepción no excede ni de las cuotas impagadas justificadas ni de la
deuda total. -/
theorem lo_aplazable_no_excede_de_lo_impagado (deudaTotal cuotas : Centimos) (j : Bool) :
    importeAplazableDeCuotasRepercutidas deudaTotal cuotas j ≤ cuotas ∧
      importeAplazableDeCuotasRepercutidas deudaTotal cuotas j ≤ deudaTotal := by
  cases j with
  | false => exact ⟨Nat.zero_le cuotas, Nat.zero_le deudaTotal⟩
  | true => exact ⟨minCentimos_le_izquierda cuotas deudaTotal, minCentimos_le_derecha cuotas deudaTotal⟩

/-- [LGT 65.2.f)] Justificado el impago, la excepción no convierte en aplazable toda la deuda: lo
aplazable son las cuotas impagadas y el resto sigue bajo el régimen general. -/
theorem la_excepcion_del_impago_justificado_no_alcanza_a_toda_la_deuda
    (deudaTotal cuotas : Centimos) (h : cuotas < deudaTotal) :
    importeInaplazablePorRepercusion deudaTotal cuotas true = deudaTotal - cuotas := by
  have hle : cuotas ≤ deudaTotal := Nat.le_of_lt h
  unfold importeInaplazablePorRepercusion importeAplazableDeCuotasRepercutidas minCentimos
  simp [hle]

/-- [LGT 65.2.g)] Los pagos fraccionados del Impuesto sobre Sociedades son inaplazables. -/
theorem los_pagos_fraccionados_del_is_son_inaplazables :
    (DatosDeudaAplazable.mk false false false false false false false true false).esInaplazable = true := by
  decide

/-- [LGT 65.2] Una deuda corriente no es inaplazable por el apartado 2. -/
theorem una_deuda_corriente_no_es_inaplazable :
    (DatosDeudaAplazable.mk false false false false false false false false false).esInaplazable
      = false := by
  decide

/-- [LGT 65.2] Las solicitudes de aplazamiento o fraccionamiento de las deudas inaplazables son objeto
de inadmisión: la deuda no puede aplazarse ni fraccionarse. -/
def solicitudDeAplazamientoInadmisible : DatosDeudaAplazable → Bool :=
  DatosDeudaAplazable.esInaplazable

/-- [LGT 65.2] La solicitud de aplazamiento de una retención se inadmite. -/
theorem la_solicitud_de_una_retencion_se_inadmite :
    solicitudDeAplazamientoInadmisible
      (DatosDeudaAplazable.mk false true false false false false false false false) = true := by
  decide

/-- [LGT 65.1] Procedencia del aplazamiento o fraccionamiento: solicitud del obligado tributario,
situación económico-financiera que le impide transitoriamente pagar en plazo y deuda no inaplazable. -/
def procedeAplazamiento (d : DatosDeudaAplazable) (solicitud : Bool)
    (dificultadTransitoria : Bool) : Bool :=
  solicitud && dificultadTransitoria && !d.esInaplazable

/-- [LGT 65.1] Sin solicitud no hay aplazamiento: el precepto lo condiciona a la previa solicitud del
obligado. -/
theorem sin_solicitud_no_hay_aplazamiento (d : DatosDeudaAplazable)
    (dificultad : Bool) : procedeAplazamiento d false dificultad = false := by
  simp [procedeAplazamiento]

/-- [LGT 65.1] Sin dificultad económico-financiera transitoria no se aplaza, aunque se solicite. -/
theorem sin_dificultad_no_hay_aplazamiento (d : DatosDeudaAplazable) :
    procedeAplazamiento d true false = false := by
  simp [procedeAplazamiento]

/-- [LGT 65.1] [LGT 65.2] Una deuda inaplazable no se aplaza ni con solicitud y dificultad probadas. -/
theorem la_deuda_inaplazable_no_se_aplaza (solicitud dificultad : Bool) :
    procedeAplazamiento
      (DatosDeudaAplazable.mk false true false false false false false false false) solicitud dificultad
      = false := by
  simp [procedeAplazamiento, DatosDeudaAplazable.esInaplazable]

/-- [LGT 65.3] Las deudas aplazadas o fraccionadas deben garantizarse en los términos del art. 82 y de
la normativa recaudatoria. -/
def requiereGarantia (d : DatosDeudaAplazable) (solicitud dificultad : Bool) : Bool :=
  procedeAplazamiento d solicitud dificultad

/-- [LGT 65.4] Interés exigible sobre la deuda aplazada: el legal cuando la totalidad se garantiza con
aval solidario de entidad de crédito o sociedad de garantía recíproca o certificado de seguro de
caución; en otro caso, el interés de demora. -/
def interesDelAplazamiento (garantiaConAvalOCertificado : Bool) (interesLegal interesDemora :
    PuntosBasicos) : PuntosBasicos :=
  if garantiaConAvalOCertificado then interesLegal else interesDemora

/-- [LGT 65.4] Con aval solidario o certificado de seguro de caución se aplica el interés legal. -/
theorem con_aval_se_aplica_el_interes_legal (interesLegal interesDemora : PuntosBasicos) :
    interesDelAplazamiento true interesLegal interesDemora = interesLegal := by
  unfold interesDelAplazamiento
  exact ite_eq_left rfl

/-- [LGT 65.4] Sin ese aval ni certificado se aplica el interés de demora. -/
theorem sin_aval_se_aplica_el_interes_de_demora (interesLegal interesDemora : PuntosBasicos) :
    interesDelAplazamiento false interesLegal interesDemora = interesDemora := by
  unfold interesDelAplazamiento
  exact ite_eq_right (by decide)

/-- [LGT 65.4] Si el interés legal no supera al de demora, la garantía con aval abarata el aplazamiento:
es el efecto que el precepto busca. -/
theorem el_aval_no_encarece_el_aplazamiento (interesLegal interesDemora : PuntosBasicos)
    (h : interesLegal ≤ interesDemora) :
    interesDelAplazamiento true interesLegal interesDemora ≤
      interesDelAplazamiento false interesLegal interesDemora := by
  rw [con_aval_se_aplica_el_interes_legal, sin_aval_se_aplica_el_interes_de_demora]
  exact h

/-- [LGT 65.5] Datos de una solicitud de aplazamiento o fraccionamiento. -/
structure SolicitudAplazamiento where
  /-- La solicitud se presenta en período voluntario. -/
  enPeriodoVoluntario : Bool := true
  /-- Ya se ha notificado al obligado el acuerdo de enajenación de los bienes embargados. -/
  notificadoElAcuerdoDeEnajenacion : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 65.5] La solicitud en período voluntario impide el inicio del período ejecutivo. -/
def SolicitudAplazamiento.impideElPeriodoEjecutivo (s : SolicitudAplazamiento) : Bool :=
  s.enPeriodoVoluntario

/-- [LGT 65.5] La solicitud no impide el devengo del interés de demora. -/
def SolicitudAplazamiento.devengaInteresDeDemora (_ : SolicitudAplazamiento) : Bool := true

/-- [LGT 65.5] En período ejecutivo la solicitud puede presentarse hasta la notificación del acuerdo de
enajenación de los bienes embargados. -/
def SolicitudAplazamiento.presentable (s : SolicitudAplazamiento) : Bool :=
  s.enPeriodoVoluntario || !s.notificadoElAcuerdoDeEnajenacion

/-- [LGT 65.5] La solicitud en período voluntario impide el período ejecutivo pero no el devengo del
interés de demora. -/
theorem la_solicitud_impide_el_ejecutivo_pero_no_el_devengo :
    (SolicitudAplazamiento.mk true false).impideElPeriodoEjecutivo = true ∧
      (SolicitudAplazamiento.mk true false).devengaInteresDeDemora = true := by
  exact ⟨rfl, rfl⟩

/-- [LGT 65.5] Notificado el acuerdo de enajenación, la solicitud en período ejecutivo ya no es
presentable. -/
theorem tras_la_enajenacion_ya_no_se_presenta :
    (SolicitudAplazamiento.mk false true).presentable = false := by decide

/-- [LGT 65.5] Mientras no se notifique el acuerdo de enajenación, la solicitud en período ejecutivo es
presentable. -/
theorem antes_de_la_enajenacion_se_presenta :
    (SolicitudAplazamiento.mk false false).presentable = true := by decide

/-- [LGT 65.6] Las reglas del aplazamiento se aplican también a los créditos de titularidad de otros
Estados o entidades internacionales o supranacionales respecto de los que se haya recibido una petición
de cobro, salvo que la normativa de asistencia mutua establezca otra cosa. -/
def seAplicaALosCreditosDeOtrosEstados (laNormativaDeAsistenciaMutuaEstableceOtraCosa : Bool) : Bool :=
  !laNormativaDeAsistenciaMutuaEstableceOtraCosa

/-- [LGT 65.6] Salvo previsión distinta de la asistencia mutua, las reglas del art. 65 rigen también
para los créditos de otros Estados. -/
theorem el_aplazamiento_cubre_los_creditos_de_otros_estados :
    seAplicaALosCreditosDeOtrosEstados false = true := rfl

/-! ## Otras formas de extinción: compensación (arts. 71 a 74) -/

/-- [LGT 71.1] Datos de una compensación de deuda tributaria con un crédito del mismo obligado. -/
structure Compensacion where
  /-- Importe de la deuda tributaria. -/
  deuda : Centimos
  /-- Importe del crédito. -/
  credito : Centimos
  /-- [LGT 71.1] El crédito está reconocido por acto administrativo a favor del mismo obligado. -/
  creditoReconocidoPorActoAdministrativo : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 71.1] Solo son compensables los créditos reconocidos por acto administrativo a favor del mismo
obligado. -/
def Compensacion.procede (c : Compensacion) : Bool := c.creditoReconocidoPorActoAdministrativo

/-- [LGT 71.1] La compensación extingue la deuda y el crédito por la cantidad concurrente. -/
def Compensacion.extinguido (c : Compensacion) : Centimos :=
  minCentimos c.deuda c.credito

/-- [LGT 71.1] Deuda que subsiste tras la compensación. -/
def Compensacion.deudaRestante (c : Compensacion) : Centimos :=
  c.deuda - c.extinguido

/-- [LGT 71.1] La compensación no extingue más que la deuda ni más que el crédito. -/
theorem la_compensacion_extingue_lo_menor (c : Compensacion) :
    c.extinguido ≤ c.deuda ∧ c.extinguido ≤ c.credito :=
  ⟨minCentimos_le_izquierda _ _, minCentimos_le_derecha _ _⟩

/-- [LGT 71.1] Si el crédito cubre la deuda, la compensación la extingue por completo. -/
theorem con_credito_suficiente_la_deuda_se_extingue (deuda credito : Centimos)
    (h : deuda ≤ credito) : Compensacion.deudaRestante { deuda := deuda, credito := credito } = 0 := by
  unfold Compensacion.deudaRestante Compensacion.extinguido minCentimos
  simp [h]

/-- [LGT 71.1] Sin crédito no hay compensación: la deuda queda entera. -/
theorem sin_credito_no_hay_compensacion (deuda : Centimos) :
    Compensacion.extinguido { deuda := deuda, credito := 0 } = 0 := by
  unfold Compensacion.extinguido minCentimos
  simp

/-- [LGT 71.1] Un crédito no reconocido por acto administrativo no permite compensar. -/
theorem el_credito_no_reconocido_no_compensa :
    Compensacion.procede
      { deuda := 1000, credito := 500, creditoReconocidoPorActoAdministrativo := false }
      = false := rfl

/-- [LGT 71.1] La compensación extingue deuda y crédito por la cantidad concurrente: 800 € de deuda con
500 € de crédito dejan 300 € pendientes. -/
example : Compensacion.deudaRestante { deuda := euros 800, credito := euros 500 } = euros 300 := by
  decide

/-- [LGT 71.2] La compensación se acuerda de oficio o a instancia del obligado tributario. -/
inductive ModalidadCompensacion where
  /-- Acordada de oficio. -/
  | deOficio
  /-- Acordada a instancia del obligado tributario. -/
  | aInstancia
  deriving Repr, DecidableEq

/-- [LGT 71.2] Las dos modalidades del apartado 2 son admisibles. -/
def modalidadAdmisible : ModalidadCompensacion → Bool := fun _ => true

/-- [LGT 71.2] Tan válida es la compensación de oficio como la solicitada por el obligado. -/
theorem las_dos_modalidades_son_admisibles :
    modalidadAdmisible .deOficio = true ∧ modalidadAdmisible .aInstancia = true :=
  ⟨rfl, rfl⟩

/-- [LGT 71.3] Compensación mediante un sistema de cuenta corriente de créditos y deudas del mismo
titular. -/
def porCuentaCorriente (solicitadaPorElObligado : Bool) : Bool :=
  solicitadaPorElObligado

/-- [LGT 71.3] La compensación por cuenta corriente requiere solicitud del obligado. -/
theorem la_cuenta_corriente_requiere_solicitud :
    porCuentaCorriente false = false := rfl

/-- [LGT 72.1] La compensación a instancia del obligado puede solicitarse tanto en período voluntario
como en período ejecutivo. -/
def solicitableEn (_ : Bool) : Bool :=
  true

/-- [LGT 72.1] La solicitud cabe en los dos períodos: el precepto no distingue. -/
theorem la_compensacion_se_solicita_en_los_dos_periodos :
    solicitableEn false = true ∧ solicitableEn true = true := ⟨rfl, rfl⟩

/-- [LGT 72.2] Datos de una solicitud de compensación. -/
structure SolicitudCompensacion where
  /-- La solicitud se presenta en período voluntario. -/
  enPeriodoVoluntario : Bool := true
  /-- Requisitos de la deuda y del crédito ya cumplidos en el momento de la presentación. -/
  requisitosCumplidosAlPresentar : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 72.2] La solicitud en período voluntario impide el inicio del período ejecutivo de la deuda
concurrente con el crédito ofrecido. -/
def SolicitudCompensacion.impideElPeriodoEjecutivo (s : SolicitudCompensacion) : Bool :=
  s.enPeriodoVoluntario

/-- [LGT 72.2] La solicitud no impide el devengo del interés de demora que pueda proceder hasta la fecha
de reconocimiento del crédito. -/
def SolicitudCompensacion.devengaInteresDeDemora (_ : SolicitudCompensacion) : Bool := true

/-- [LGT 72.2] La solicitud en período voluntario impide el período ejecutivo pero no el devengo del
interés de demora. -/
theorem la_solicitud_de_compensacion_no_impide_el_devengo :
    (SolicitudCompensacion.mk true true).impideElPeriodoEjecutivo = true ∧
      (SolicitudCompensacion.mk true true).devengaInteresDeDemora = true :=
  ⟨rfl, rfl⟩

/-- [LGT 72.3] Momento en que se produce la extinción por compensación a instancia del obligado. -/
inductive MomentoDeLaExtincion where
  /-- En el momento de la presentación de la solicitud. -/
  | presentacionDeLaSolicitud
  /-- Cuando se cumplan los requisitos, si es posterior a la presentación. -/
  | cumplimientoDeLosRequisitos
  deriving Repr, DecidableEq

/-- [LGT 72.3] La extinción se produce en la presentación de la solicitud o, si es posterior, cuando se
cumplan los requisitos de deudas y créditos. -/
def momentoDeLaExtincion (requisitosPosteriores : Bool) : MomentoDeLaExtincion :=
  if requisitosPosteriores then .cumplimientoDeLosRequisitos else .presentacionDeLaSolicitud

/-- [LGT 72.3] Sin requisitos posteriores, la extinción se produce con la presentación. -/
example : momentoDeLaExtincion false = .presentacionDeLaSolicitud := by decide

/-- [LGT 72.3] Si los requisitos se cumplen después, la extinción espera a ese momento. -/
example : momentoDeLaExtincion true = .cumplimientoDeLosRequisitos := by decide

/-- [LGT 73.1] La Administración compensa de oficio las deudas tributarias que se encuentren en período
ejecutivo. -/
def compensacionDeOficio (periodoEjecutivo : Bool) : Bool :=
  periodoEjecutivo

/-- [LGT 73.1] En período ejecutivo la compensación de oficio es obligatoria. -/
theorem en_ejecutivo_la_compensacion_es_de_oficio :
    compensacionDeOficio true = true := rfl

/-- [LGT 73.1] Las cantidades a ingresar y a devolver de un mismo procedimiento se compensan de oficio
durante el plazo de ingreso en período voluntario. -/
def compensablesEnVoluntario (mismoProcedimiento : Bool) : Bool :=
  mismoProcedimiento

/-- [LGT 73.1] Sin coincidencia de procedimiento no hay compensación de oficio en voluntario. -/
theorem sin_mismo_procedimiento_no_hay_compensacion_en_voluntario :
    compensablesEnVoluntario false = false := rfl

/-- [LGT 73.2] Deuda de una comunidad autónoma, entidad local u otra entidad de derecho público frente al
Estado. -/
structure DeudaDeEntidadPublica where
  /-- La deuda está vencida. -/
  vencida : Bool := true
  /-- La deuda es líquida. -/
  liquida : Bool := true
  /-- La deuda es exigible. -/
  exigible : Bool := true
  /-- Ha transcurrido el plazo de ingreso en período voluntario. -/
  transcurridoElPlazoDeIngresoEnVoluntario : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 73.2] Una vez transcurrido el plazo de ingreso en período voluntario, son compensables de oficio
las deudas vencidas, líquidas y exigibles que las comunidades autónomas, entidades locales y demás
entidades de derecho público tengan con el Estado. -/
def DeudaDeEntidadPublica.compensableDeOficio (d : DeudaDeEntidadPublica) : Bool :=
  d.vencida && d.liquida && d.exigible && d.transcurridoElPlazoDeIngresoEnVoluntario

/-- [LGT 73.2] La deuda vencida, líquida y exigible es compensable de oficio. -/
theorem la_deuda_vencida_liquida_y_exigible_es_compensable :
    (DeudaDeEntidadPublica.mk true true true true).compensableDeOficio = true := by decide

/-- [LGT 73.2] Antes de transcurrir el plazo de ingreso en voluntario no procede la compensación de
oficio del apartado 2. -/
theorem antes_del_plazo_no_procede :
    (DeudaDeEntidadPublica.mk true true true false).compensableDeOficio = false := by decide

/-- [LGT 73.2] Una deuda ilíquida no es compensable de oficio. -/
theorem una_deuda_iliquida_no_es_compensable :
    (DeudaDeEntidadPublica.mk true false true true).compensableDeOficio = false := by decide

/-- [LGT 73.2] Una deuda que no es exigible no es compensable de oficio. -/
theorem una_deuda_no_exigible_no_es_compensable :
    (DeudaDeEntidadPublica.mk true true false true).compensableDeOficio = false := by decide

/-- [LGT 73.3] La extinción por compensación de oficio se produce en el momento de inicio del período
ejecutivo o cuando se cumplan los requisitos, si es posterior. -/
def momentoDeLaExtincionDeOficio (requisitosPosteriores : Bool) : MomentoDeLaExtincion :=
  momentoDeLaExtincion requisitosPosteriores

/-- [LGT 73.3] La compensación de oficio extingue desde el inicio del período ejecutivo. -/
theorem la_compensacion_de_oficio_extingue_desde_el_ejecutivo :
    momentoDeLaExtincionDeOficio false = .presentacionDeLaSolicitud := rfl

/-- [LGT 74.1] Datos de la extinción de deudas de entidades de derecho público mediante deducciones
sobre las transferencias que el Estado debe hacerles. -/
structure DeduccionSobreTransferencias where
  /-- Importe de las deudas vencidas, líquidas y exigibles con el Estado. -/
  deuda : Centimos
  /-- Importe de la transferencia que el Estado debe a la entidad. -/
  transferencia : Centimos
  /-- La legislación específica prevé el supuesto y el procedimiento. -/
  previstoEnLaLegislacionEspecifica : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 74.1] La deducción se aplica sobre las cantidades que la Administración del Estado deba
transferir a la entidad. -/
def DeduccionSobreTransferencias.deducible (d : DeduccionSobreTransferencias) : Centimos :=
  minCentimos d.deuda d.transferencia

/-- [LGT 74.3] La extinción se produce cuando se realiza la deducción y por la cantidad concurrente. -/
theorem la_deduccion_extingue_por_la_cantidad_concurrente (d : DeduccionSobreTransferencias) :
    d.deducible ≤ d.deuda ∧ d.deducible ≤ d.transferencia :=
  ⟨minCentimos_le_izquierda _ _, minCentimos_le_derecha _ _⟩

/-- [LGT 74.2] El inicio del procedimiento de deducción suspende el cobro de las deudas a que se
refiera. -/
def suspendeElCobro (iniciadoElProcedimiento : Bool) : Bool :=
  iniciadoElProcedimiento

/-- [LGT 74.2] Iniciado el procedimiento, el cobro queda suspendido. -/
theorem el_inicio_suspende_el_cobro : suspendeElCobro true = true := rfl

/-- [LGT 74.1] La aplicación del régimen a las comunidades autónomas, a sus entes dependientes y a las
entidades locales exige que la legislación específica lo prevea. -/
def aplicableALasComunidadesYEntidadesLocales (laLegislacionEspecificaLoPreve : Bool) : Bool :=
  laLegislacionEspecificaLoPreve

/-- [LGT 74.1] Sin previsión de la legislación específica no se aplica el régimen. -/
theorem sin_legislacion_especifica_no_se_aplica :
    aplicableALasComunidadesYEntidadesLocales false = false := rfl

/-! ## Condonación y baja provisional por insolvencia (arts. 75 y 76) -/

/-- [LGT 75] Datos de una condonación de deuda tributaria. -/
structure Condonacion where
  /-- Importe condonado. -/
  importe : Centimos
  /-- La condonación se establece en virtud de ley. -/
  enVirtudDeLey : Bool
  /-- Se cumplen la cuantía y los requisitos que la ley determina. -/
  cumpleLaCuantiaYRequisitosDeLaLey : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 75] Las deudas tributarias solo pueden condonarse en virtud de ley, en la cuantía y con los
requisitos que en ella se determinen. -/
def Condonacion.procede (c : Condonacion) : Bool :=
  c.enVirtudDeLey && c.cumpleLaCuantiaYRequisitosDeLaLey

/-- [LGT 75] Sin ley no hay condonación, por mucha que sea la deuda. -/
theorem sin_ley_no_hay_condonacion (importe : Centimos) :
    Condonacion.procede { importe := importe, enVirtudDeLey := false } = false := by
  simp [Condonacion.procede]

/-- [LGT 75] Fuera de la cuantía y los requisitos de la ley tampoco hay condonación. -/
theorem fuera_de_la_ley_no_hay_condonacion (importe : Centimos) :
    Condonacion.procede
      { importe := importe, enVirtudDeLey := true,
        cumpleLaCuantiaYRequisitosDeLaLey := false }
      = false := by
  simp [Condonacion.procede]

/-- [LGT 75] Una condonación legal que respeta cuantía y requisitos procede. -/
theorem la_condonacion_legal_procede (importe : Centimos) :
    Condonacion.procede { importe := importe, enVirtudDeLey := true } = true := by
  simp [Condonacion.procede]

/-- [LGT 76.1] Datos de la baja provisional en cuentas de un crédito tributario. -/
structure BajaProvisional where
  /-- La insolvencia de los obligados está probada en el procedimiento de recaudación. -/
  insolvenciaProbada : Bool := true
  /-- El crédito se ha rehabilitado dentro del plazo de prescripción (art. 173.2). -/
  rehabilitadoDentroDelPlazoDePrescripcion : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 76.1] Procede dar de baja en cuentas el crédito, declarándolo incobrable, cuando la insolvencia
está probada. -/
def BajaProvisional.procede (b : BajaProvisional) : Bool :=
  b.insolvenciaProbada

/-- [LGT 76.1] [LGT 76.2] La deuda se extingue solo si, vencido el plazo de prescripción, no se ha
rehabilitado el crédito. -/
def BajaProvisional.extingueLaDeuda (b : BajaProvisional) : Bool :=
  b.procede && !b.rehabilitadoDentroDelPlazoDePrescripcion

/-- [LGT 76.1] La baja provisional no extingue por sí sola la deuda: es una anotación en cuentas
mientras el crédito puede rehabilitarse. -/
theorem la_baja_provisional_no_extingue_por_si_sola :
    (BajaProvisional.mk true true).procede = true ∧
      (BajaProvisional.mk true true).extingueLaDeuda = false := by
  exact ⟨rfl, by decide⟩

/-- [LGT 76.2] Si vencido el plazo de prescripción no se rehabilitó, la deuda se extingue. -/
theorem sin_rehabilitacion_la_deuda_se_extingue :
    (BajaProvisional.mk true false).extingueLaDeuda = true := by decide

/-- [LGT 76.1] Sin insolvencia probada no hay baja provisional. -/
theorem sin_insolvencia_probada_no_hay_baja :
    (BajaProvisional.mk false false).procede = false := by decide

/-! ## Garantías de la deuda tributaria (arts. 77 a 82) -/

/-- [LGT 77.1] Situación de concurrencia de la Hacienda Pública con otro acreedor sobre los mismos
bienes. -/
structure ConcurrenciaDeAcreedores where
  /-- El otro acreedor es de dominio, prenda, hipoteca u otro derecho real debidamente inscrito en el
  registro correspondiente con anterioridad a la fecha en que se hace constar el derecho de la Hacienda
  Pública. -/
  derechoRealInscritoConAnterioridad : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 77.1] La Hacienda Pública tiene prelación para el cobro de los créditos tributarios vencidos y
no satisfechos, salvo frente al acreedor con derecho real inscrito con anterioridad. -/
def ConcurrenciaDeAcreedores.cobraAntesLaHacienda (c : ConcurrenciaDeAcreedores) : Bool :=
  !c.derechoRealInscritoConAnterioridad

/-- [LGT 77.1] La Hacienda Pública cobra antes que un acreedor ordinario. -/
theorem la_hacienda_cobra_antes_que_el_acreedor_ordinario :
    (ConcurrenciaDeAcreedores.mk false).cobraAntesLaHacienda = true := rfl

/-- [LGT 77.1] Un derecho real inscrito con anterioridad se cobra antes que la Hacienda Pública. -/
theorem el_derecho_real_inscrito_cobra_antes :
    (ConcurrenciaDeAcreedores.mk true).cobraAntesLaHacienda = false := rfl

/-- [LGT 77.2] En el proceso concursal los créditos tributarios quedan sometidos a la legislación
concursal. -/
def seSometeALaLegislacionConcursal (esProcesoConcursal : Bool) : Bool :=
  esProcesoConcursal

/-- [LGT 77.2] En concurso, la prelación del apartado 1 no se aplica: rige la ley concursal. -/
theorem en_concurso_rige_la_ley_concursal :
    seSometeALaLegislacionConcursal true = true := rfl

/-- [LGT 78] Hipoteca legal tácita de los tributos que gravan periódicamente bienes o derechos
inscribibles o sus productos directos. -/
structure HipotecaLegalTacita where
  /-- El tributo grava periódicamente bienes o derechos inscribibles en un registro público o sus
  productos directos, ciertos o presuntos. -/
  gravaPeriodicamenteBienesInscribibles : Bool := true
  /-- Año natural al que corresponden las deudas devengadas y no satisfechas. -/
  anioDelDevengo : Nat
  /-- Año natural en que se exige el pago. -/
  anioEnQueSeExigeElPago : Nat
  deriving Repr, DecidableEq

/-- [LGT 78] La preferencia alcanza a las deudas del año natural en que se exige el pago y al inmediato
anterior, y solo si el tributo grava periódicamente bienes inscribibles. -/
def HipotecaLegalTacita.alcanza (h : HipotecaLegalTacita) : Bool :=
  h.gravaPeriodicamenteBienesInscribibles &&
    (h.anioDelDevengo == h.anioEnQueSeExigeElPago ||
      h.anioDelDevengo + 1 == h.anioEnQueSeExigeElPago)

/-- [LGT 78] La preferencia se impone «aunque éstos hayan inscrito sus derechos»: no depende de la
inscripción previa del acreedor. -/
def HipotecaLegalTacita.venceAlAcreedorInscrito (h : HipotecaLegalTacita) : Bool :=
  h.alcanza

/-- [LGT 78] La deuda del año en que se exige el pago está cubierta por la hipoteca legal tácita. -/
example : (HipotecaLegalTacita.mk true 2026 2026).alcanza = true := by decide

/-- [LGT 78] La deuda del año inmediato anterior también está cubierta. -/
example : (HipotecaLegalTacita.mk true 2025 2026).alcanza = true := by decide

/-- [LGT 78] La deuda de hace dos años ya no está cubierta por la hipoteca legal tácita. -/
theorem la_deuda_de_hace_dos_anios_no_esta_cubierta :
    (HipotecaLegalTacita.mk true 2024 2026).alcanza = false := by decide

/-- [LGT 78] Un tributo que no grava periódicamente bienes inscribibles no goza de hipoteca legal
tácita, aunque la deuda sea del año. -/
theorem sin_gravamen_periodico_no_hay_hipoteca_legal :
    (HipotecaLegalTacita.mk false 2026 2026).alcanza = false := by decide

/-- [LGT 77.1] [LGT 78] Un derecho real inscrito con anterioridad excluye la prelación del art. 77.1,
pero no la hipoteca legal tácita del art. 78, que se impone «aunque éstos hayan inscrito sus derechos»:
la misma posición da resultados distintos. -/
theorem la_hipoteca_legal_vence_al_acreedor_inscrito :
    (ConcurrenciaDeAcreedores.mk true).cobraAntesLaHacienda = false ∧
      (HipotecaLegalTacita.mk true 2025 2026).venceAlAcreedorInscrito = true := by
  exact ⟨rfl, by decide⟩

/-- [LGT 79.1] La afección de bienes por ley al pago de la deuda tributaria hace responder
subsidiariamente al adquirente con ellos. -/
def respondeSubsidiariamente (bienAfectoPorLey deudaImpagada : Bool) : Bool :=
  bienAfectoPorLey && deudaImpagada

/-- [LGT 79.1] Sin deuda impagada no hay responsabilidad subsidiaria. -/
theorem sin_deuda_impagada_no_hay_responsabilidad :
    respondeSubsidiariamente true false = false := rfl

/-- [LGT 79.1] El bien afecto responde cuando la deuda no se paga. -/
theorem el_bien_afecto_responde : respondeSubsidiariamente true true = true := rfl

/-- [LGT 79.2] Situación del adquirente de bienes y derechos transmitidos afectos al pago de las
cantidades correspondientes a los tributos que gravan la transmisión. -/
structure AdquirenteDeBienAfecto where
  /-- El poseedor es un tercero protegido por la fe pública registral. -/
  terceroProtegidoPorFePublicaRegistral : Bool := false
  /-- Se justifica la adquisición con buena fe y justo título en establecimiento mercantil o
  industrial. -/
  buenaFeYJustoTituloEnEstablecimientoMercantil : Bool := false
  /-- El bien es inscribible. -/
  bienInscribible : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 79.2] Los bienes y derechos transmitidos quedan afectos, cualquiera que sea su poseedor, salvo
que sea un tercero protegido por la fe pública registral o que la adquisición con buena fe y justo
título se justifique en establecimiento mercantil o industrial, y en este último caso solo para bienes
muebles no inscribibles. -/
def AdquirenteDeBienAfecto.respondeConElBien (a : AdquirenteDeBienAfecto) : Bool :=
  !(a.terceroProtegidoPorFePublicaRegistral ||
    (a.buenaFeYJustoTituloEnEstablecimientoMercantil && !a.bienInscribible))

/-- [LGT 79.2] El tercero protegido por la fe pública registral no responde con el bien. -/
theorem el_tercero_hipotecario_no_responde :
    (AdquirenteDeBienAfecto.mk true false true).respondeConElBien = false := rfl

/-- [LGT 79.2] La buena fe y justo título en establecimiento mercantil protege al adquirente de un bien
mueble no inscribible. -/
theorem la_buena_fe_protege_el_mueble_no_inscribible :
    (AdquirenteDeBienAfecto.mk false true false).respondeConElBien = false := rfl

/-- [LGT 79.2] La buena fe y justo título no protege respecto de un bien inscribible: ahí decide la fe
pública registral. -/
theorem la_buena_fe_no_protege_el_bien_inscribible :
    (AdquirenteDeBienAfecto.mk false true true).respondeConElBien = true := rfl

/-- [LGT 79.2] Sin protección registral ni buena fe en establecimiento, el bien transmitido sigue
afecto. -/
theorem el_adquirente_ordinario_responde :
    (AdquirenteDeBienAfecto.mk false false true).respondeConElBien = true := rfl

/-- [LGT 79.3] Beneficio fiscal cuya efectividad depende del ulterior cumplimiento de un requisito por el
obligado. -/
structure BeneficioFiscalConRequisito where
  /-- Importe total de la liquidación que habría debido girarse de no mediar el beneficio. -/
  importeSinElBeneficio : Centimos
  /-- El obligado ha cumplido el requisito ulterior. -/
  requisitoUlteriorCumplido : Bool := false
  /-- Importe que resulta de la comprobación administrativa posterior. -/
  importeDeLaComprobacion : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 79.3] Procede la nota marginal de afección mientras el requisito ulterior del beneficio no se
haya cumplido. -/
def BeneficioFiscalConRequisito.procedeNotaMarginal (b : BeneficioFiscalConRequisito) : Bool :=
  !b.requisitoUlteriorCumplido

/-- [LGT 79.3] Mayor importe que debe comunicarse al registrador cuando la comprobación eleva la
liquidación inicial. -/
def BeneficioFiscalConRequisito.mayorImporteAComunicar (b : BeneficioFiscalConRequisito) :
    Option Centimos :=
  if b.importeSinElBeneficio < b.importeDeLaComprobacion then some b.importeDeLaComprobacion
  else none

/-- [LGT 79.3] Cumplido el requisito, no procede la nota marginal. -/
theorem con_el_requisito_cumplido_no_hay_nota_marginal :
    BeneficioFiscalConRequisito.procedeNotaMarginal
      { importeSinElBeneficio := 1000, requisitoUlteriorCumplido := true } = false := rfl

/-- [LGT 79.3] Si la comprobación eleva el importe, hay que comunicarlo al registrador. -/
example : BeneficioFiscalConRequisito.mayorImporteAComunicar
    { importeSinElBeneficio := 100000, importeDeLaComprobacion := 150000 } = some 150000 := by
  decide

/-- [LGT 79.3] Si la comprobación no eleva el importe, no hay nada que comunicar. -/
example : BeneficioFiscalConRequisito.mayorImporteAComunicar
    { importeSinElBeneficio := 100000, importeDeLaComprobacion := 90000 } = none := by
  decide

/-- [LGT 80] Derecho de retención de la Administración sobre las mercancías declaradas en las aduanas,
por el importe de los derechos e impuestos liquidados, de no garantizarse de forma suficiente el
pago. -/
def derechoDeRetencion (deudaAduaneraYFiscal : Bool) (pagoGarantizadoSuficientemente : Bool) : Bool :=
  deudaAduaneraYFiscal && !pagoGarantizadoSuficientemente

/-- [LGT 80] Con el pago garantizado suficientemente no hay derecho de retención. -/
theorem con_garantia_suficiente_no_hay_retencion :
    derechoDeRetencion true true = false := rfl

/-- [LGT 80] Sin garantía suficiente, la Administración retiene las mercancías. -/
theorem sin_garantia_suficiente_hay_retencion :
    derechoDeRetencion true false = true := rfl

/-- [LGT 80 bis] Los créditos de titularidad de otros Estados o entidades internacionales o
supranacionales no gozan de prelación alguna cuando concurren con otros créditos de derecho público, ni
del resto de garantías de la sección, salvo que la normativa sobre asistencia mutua establezca otra
cosa. -/
def gozaDePrelacionElCreditoDeOtroEstado (creditoDeOtroEstado : Bool)
    (laAsistenciaMutuaEstableceOtraCosa : Bool) : Bool :=
  !creditoDeOtroEstado || laAsistenciaMutuaEstableceOtraCosa

/-- [LGT 80 bis] El crédito de otro Estado no goza de prelación. -/
theorem el_credito_de_otro_estado_no_goza_de_prelacion :
    gozaDePrelacionElCreditoDeOtroEstado true false = false := rfl

/-- [LGT 80 bis] Salvo que la asistencia mutua lo prevea, en cuyo caso sí la tiene. -/
theorem con_asistencia_mutua_el_credito_de_otro_estado_goza_de_prelacion :
    gozaDePrelacionElCreditoDeOtroEstado true true = true := rfl

/-! ## Medidas cautelares (art. 81) -/

/-- [LGT 81.4] Medidas cautelares que la Administración puede adoptar. -/
inductive MedidaCautelar where
  /-- Letra a): retención del pago de devoluciones tributarias o de otros pagos. -/
  | retencionDelPagoDeDevoluciones
  /-- Letra b): embargo preventivo de bienes y derechos. -/
  | embargoPreventivo
  /-- Letra c): prohibición de enajenar, gravar o disponer de bienes o derechos. -/
  | prohibicionDeEnajenar
  /-- Letra d): retención de un porcentaje de los pagos de contratistas y subcontratistas. -/
  | retencionDePorcentajeDePagos
  /-- Letra e): cualquier otra legalmente prevista. -/
  | otraLegalmentePrevista
  deriving Repr, DecidableEq

/-- [LGT 81.4] Catálogo de medidas cautelares del apartado 4. -/
def medidasCautelaresDelApartado4 : List MedidaCautelar :=
  [.retencionDelPagoDeDevoluciones, .embargoPreventivo, .prohibicionDeEnajenar,
   .retencionDePorcentajeDePagos, .otraLegalmentePrevista]

theorem toda_medida_cautelar_esta_en_el_catalogo (m : MedidaCautelar) :
    m ∈ medidasCautelaresDelApartado4 := by
  cases m <;> decide

/-- [LGT 81.1] [LGT 81.3] Datos de la medida cautelar para decidir si procede. -/
structure DatosMedidaCautelar where
  /-- [LGT 81.1] Existen indicios racionales de que el cobro se vería frustrado o gravemente
  dificultado. -/
  indiciosRacionales : Bool := false
  /-- [LGT 81.1] La medida se notifica al afectado con expresa mención de los motivos. -/
  notificadaConMotivos : Bool := false
  /-- [LGT 81.3] La medida es proporcionada al daño que se pretende evitar. -/
  proporcionada : Bool := true
  /-- [LGT 81.3] La medida puede producir un perjuicio de difícil o imposible reparación. -/
  perjuicioDeDificilOImposibleReparacion : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 81.1] [LGT 81.3] Procede la medida cautelar con indicios racionales, notificación motivada y
proporcionalidad, y nunca si puede producir un perjuicio de difícil o imposible reparación. -/
def DatosMedidaCautelar.procede (m : DatosMedidaCautelar) : Bool :=
  m.indiciosRacionales && m.notificadaConMotivos && m.proporcionada &&
    !m.perjuicioDeDificilOImposibleReparacion

/-- [LGT 81.1] Sin indicios racionales no procede la medida cautelar. -/
theorem sin_indicios_no_hay_medida :
    (DatosMedidaCautelar.mk false true true false).procede = false := by decide

/-- [LGT 81.1] Sin notificación motivada no procede la medida cautelar. -/
theorem sin_notificacion_motivada_no_hay_medida :
    (DatosMedidaCautelar.mk true false true false).procede = false := by decide

/-- [LGT 81.3] Una medida que puede producir un perjuicio de difícil o imposible reparación no se adopta
nunca, aunque haya indicios y esté motivada. -/
theorem el_perjuicio_irreparable_impide_la_medida :
    (DatosMedidaCautelar.mk true true true true).procede = false := by decide

/-- [LGT 81.1] [LGT 81.3] Con indicios, motivación y proporcionalidad, la medida procede. -/
theorem con_indicios_y_motivacion_la_medida_procede :
    (DatosMedidaCautelar.mk true true true false).procede = true := by decide

/-- [LGT 81.2] El documento de un Estado o entidad internacional que solicita la medida cautelar en el
marco de la asistencia mutua no está sujeto a acto alguno de reconocimiento, adición o sustitución. -/
def estaSujetoAActoDeReconocimiento (_ : Bool) : Bool := false

/-- [LGT 81.2] El documento de asistencia mutua no requiere reconocimiento. -/
theorem el_documento_de_asistencia_mutua_no_se_reconoce :
    estaSujetoAActoDeReconocimiento true = false := rfl

/-- [LGT 81.5] Durante la tramitación de los procedimientos de aplicación de los tributos las medidas
pueden adoptarse desde que la Administración acredita de forma motivada y suficiente los presupuestos y
los límites. -/
def puedeAdoptarseDuranteLaTramitacion (acreditacionMotivadaYSuficiente : Bool) : Bool :=
  acreditacionMotivadaYSuficiente

/-- [LGT 81.5] Sin acreditación motivada y suficiente no se adopta la medida en la tramitación. -/
theorem sin_acreditacion_no_se_adopta :
    puedeAdoptarseDuranteLaTramitacion false = false := rfl

/-- [LGT 81.6] Medidas cautelares en la tramitación de una solicitud de suspensión con otras garantías,
con dispensa de garantías o por error aritmético, material o de hecho. -/
def procedeEnLaSolicitudDeSuspension (otrasGarantiasODispensaOError : Bool)
    (indiciosDeFrustracion : Bool) : Bool :=
  otrasGarantiasODispensaOError && indiciosDeFrustracion

/-- [LGT 81.6] Sin indicios de frustración no hay medida en la solicitud de suspensión. -/
theorem sin_indicios_no_hay_medida_en_la_suspension :
    procedeEnLaSolicitudDeSuspension true false = false := rfl

/-- [LGT 81.7] [LGT 81.7.d)] Duración máxima de los efectos de una medida cautelar: seis meses desde su
adopción, ampliables por otros seis mediante acuerdo motivado. -/
def duracionMaximaEnMeses (ampliada : Bool) (mesesDeAmpliacion : Nat) : Nat :=
  if ampliada then 6 + minCentimos mesesDeAmpliacion 6 else 6

/-- [LGT 81.7] Sin ampliación, los efectos cesan a los seis meses. -/
theorem sin_ampliacion_duran_seis_meses (meses : Nat) : duracionMaximaEnMeses false meses = 6 := by
  simp [duracionMaximaEnMeses]

/-- [LGT 81.7.d)] La ampliación no puede exceder de seis meses: la medida no pasa de doce. -/
theorem la_ampliacion_no_excede_de_seis_meses (meses : Nat) :
    duracionMaximaEnMeses true meses ≤ 12 := by
  have h : minCentimos meses 6 ≤ 6 := minCentimos_le_derecha meses 6
  have h2 : 6 + minCentimos meses 6 ≤ 6 + 6 := Nat.add_le_add_left h 6
  show 6 + minCentimos meses 6 ≤ 12
  exact h2

/-- [LGT 81.7.d)] Una ampliación de tres meses da nueve meses de efectos. -/
example : duracionMaximaEnMeses true 3 = 9 := by decide

/-- [LGT 81.7.d)] Una ampliación de veinte meses se recorta al tope de seis: doce meses en total. -/
example : duracionMaximaEnMeses true 20 = 12 := by decide

/-- [LGT 81.7] [LGT 81.7.d)] Duración de los efectos de la medida una vez aplicado el criterio sobre la
ampliación acordada fuera de plazo: con la lectura adoptada, solo la ampliación acordada dentro de los
seis meses iniciales alarga la medida hasta la duración máxima que el apartado permite. -/
def duracionEfectivaDeLaMedida (c : Criterios) (ampliada : Bool) (mesesDeAmpliacion : Nat)
    (mesEnQueSeAcuerdaLaAmpliacion : Nat) : Nat :=
  if ampliada && (!c.ampliacionSoloAntesDelCese || mesEnQueSeAcuerdaLaAmpliacion ≤ 6) then
    duracionMaximaEnMeses ampliada mesesDeAmpliacion
  else
    6

/-- [LGT 81.7] [LGT 81.7.d)] ¿Siguen produciéndose efectos a los `meses` de adoptada la medida? Se compara
con la duración que corresponde a la ampliación realmente acordada, no con un tope fijo: una ampliación
de tres meses hace cesar la medida a los nueve meses. Con el criterio adoptado, la ampliación acordada
después del cese no la prorroga. -/
def efectosVigentes (c : Criterios) (meses : Nat) (ampliada : Bool) (mesesDeAmpliacion : Nat)
    (mesEnQueSeAcuerdaLaAmpliacion : Nat) : Bool :=
  meses < duracionEfectivaDeLaMedida c ampliada mesesDeAmpliacion mesEnQueSeAcuerdaLaAmpliacion

/-- [LGT 81.7] A los seis meses, sin ampliación, los efectos han cesado. -/
theorem la_medida_sin_ampliacion_cesa_a_los_seis_meses (c : Criterios) (mesesDeAmpliacion : Nat)
    (mesEnQueSeAcuerdaLaAmpliacion : Nat) :
    efectosVigentes c 6 false mesesDeAmpliacion mesEnQueSeAcuerdaLaAmpliacion = false := by
  simp [efectosVigentes, duracionEfectivaDeLaMedida]

/-- [LGT 81.7] Cumplida la duración que corresponde a la medida, sus efectos han cesado: la vigencia se
agota en esa duración, sea la de seis meses o la ampliada. -/
theorem los_efectos_cesan_cumplida_la_duracion_efectiva (c : Criterios) (ampliada : Bool)
    (mesesDeAmpliacion mesEnQueSeAcuerdaLaAmpliacion : Nat) :
    efectosVigentes c
        (duracionEfectivaDeLaMedida c ampliada mesesDeAmpliacion mesEnQueSeAcuerdaLaAmpliacion)
        ampliada mesesDeAmpliacion mesEnQueSeAcuerdaLaAmpliacion
      = false := by
  simp [efectosVigentes]

/-- [LGT 81.7.d)] Con la ampliación de seis meses acordada antes del cese, la medida sigue viva a los once
meses. -/
theorem la_medida_ampliada_sigue_viva (c : Criterios) :
    efectosVigentes c 11 true 6 5 = true := by
  cases c with
  | mk tramo ampliacion => cases tramo <;> cases ampliacion <;> decide

/-- [LGT 81.7.d)] Una ampliación de tres meses da nueve meses de efectos: la medida sigue viva en el mes 8
y ha cesado en el mes 10. -/
example : efectosVigentes {} 8 true 3 6 = true := by decide
example : efectosVigentes {} 10 true 3 6 = false := by decide

/-- [LGT 81.7.d)] La ampliación acordada después de los seis meses depende del criterio: con la lectura
adoptada los efectos ya habían cesado a los seis meses y la prórroga tardía no los revive; con la
alternativa, el texto no la prohíbe y la medida vuelve a producir efectos. -/
theorem la_ampliacion_tardia_depende_del_criterio (c : Criterios) :
    efectosVigentes c 8 true 3 7 = (if c.ampliacionSoloAntesDelCese then false else true) := by
  cases c with
  | mk tramo ampliacion => cases tramo <;> cases ampliacion <;> decide

/-- [LGT 81.7] Supuestos en que los efectos de la medida cautelar cesan o se transforman. -/
inductive SupuestoDeCeseDeLaMedida where
  /-- Letra a): se convierten en embargos del procedimiento de apremio o en medidas del apartado 8. -/
  | seConvierteEnEmbargo
  /-- Letra b): desaparecen las circunstancias que motivaron su adopción. -/
  | desaparecenLasCircunstancias
  /-- Letra c): se sustituye, a solicitud del interesado, por otra garantía suficiente. -/
  | seSustituyePorGarantiaSuficiente
  /-- Letra d): se amplía el plazo mediante acuerdo motivado. -/
  | seAmpliaElPlazo
  /-- Letra e): se adopta en la tramitación del procedimiento del art. 253. -/
  | seAdoptaEnElProcedimientoDel253
  /-- Párrafo final: el obligado presenta aval solidario o certificado de seguro de caución. -/
  | sePresentaAvalOCertificado
  deriving Repr, DecidableEq

/-- [LGT 81.7] Efecto de cada supuesto sobre la medida ya adoptada. -/
inductive EfectoDeLaMedida where
  /-- Conserva sus efectos desde la fecha de adopción (letra a). -/
  | conservaSusEfectosDesdeLaAdopcion
  /-- Cesa (letras b y c). -/
  | cesa
  /-- Se prorroga (letras d y e). -/
  | seProrroga
  /-- Debe ser levantada (párrafo final del apartado 7). -/
  | seLevanta
  deriving Repr, DecidableEq

/-- [LGT 81.7] Efecto del supuesto sobre la medida cautelar. -/
def SupuestoDeCeseDeLaMedida.efecto : SupuestoDeCeseDeLaMedida → EfectoDeLaMedida
  | .seConvierteEnEmbargo => .conservaSusEfectosDesdeLaAdopcion
  | .desaparecenLasCircunstancias => .cesa
  | .seSustituyePorGarantiaSuficiente => .cesa
  | .seAmpliaElPlazo => .seProrroga
  | .seAdoptaEnElProcedimientoDel253 => .seProrroga
  | .sePresentaAvalOCertificado => .seLevanta

/-- [LGT 81.7.a)] La conversión en embargo no hace cesar la medida: sus efectos se cuentan desde la fecha
de adopción de la medida cautelar. -/
theorem la_conversion_en_embargo_conserva_los_efectos :
    SupuestoDeCeseDeLaMedida.efecto .seConvierteEnEmbargo = .conservaSusEfectosDesdeLaAdopcion := rfl

/-- [LGT 81.7.b)] La desaparición de las circunstancias hace cesar la medida. -/
theorem la_desaparicion_de_las_circunstancias_hace_cesar :
    SupuestoDeCeseDeLaMedida.efecto .desaparecenLasCircunstancias = .cesa := rfl

/-- [LGT 81.7] El aval solidario o el certificado de seguro de caución obligan a levantar la medida. -/
theorem el_aval_obliga_a_levantar_la_medida :
    SupuestoDeCeseDeLaMedida.efecto .sePresentaAvalOCertificado = .seLevanta := rfl

/-- [LGT 81.7] La sustitución por otra garantía suficiente hace cesar la medida, no la prorroga. -/
theorem la_sustitucion_por_garantia_hace_cesar_la_medida :
    SupuestoDeCeseDeLaMedida.efecto .seSustituyePorGarantiaSuficiente = .cesa := rfl

/-- [LGT 81.7] Datos del pago de la obligación tributaria cuyo cumplimiento aseguraba la medida cautelar,
a efectos del abono de los gastos de la garantía aportada. -/
structure PagoDeLaObligacionAsegurada where
  /-- El obligado procede al pago de la obligación tributaria que aseguraba la medida. -/
  pagaLaObligacion : Bool := false
  /-- El pago se realiza en período voluntario. -/
  enPeriodoVoluntario : Bool := false
  /-- Media suspensión del ingreso. -/
  mediaSuspensionDelIngreso : Bool := false
  /-- Gastos de la garantía aportada. -/
  gastosDeLaGarantia : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 81.7] El abono de los gastos de la garantía exige que el obligado pague la obligación asegurada,
que el pago sea en período voluntario y que no medie suspensión del ingreso. -/
def procedeAbonarLosGastosDeLaGarantia (p : PagoDeLaObligacionAsegurada) : Bool :=
  p.pagaLaObligacion && p.enPeriodoVoluntario && !p.mediaSuspensionDelIngreso

/-- [LGT 81.7] Importe que la Administración tributaria debe abonar al obligado: los gastos de la garantía
aportada cuando el pago es en período voluntario sin suspensión del ingreso, y nada en los demás casos. -/
def abonoDeLosGastosDeLaGarantia (p : PagoDeLaObligacionAsegurada) : Centimos :=
  if procedeAbonarLosGastosDeLaGarantia p then p.gastosDeLaGarantia else 0

/-- [LGT 81.7] Pago en período voluntario sin suspensión: se abonan los gastos de la garantía. -/
example :
    abonoDeLosGastosDeLaGarantia (PagoDeLaObligacionAsegurada.mk true true false (euros 300))
      = euros 300 := by decide

/-- [LGT 81.7] Con suspensión del ingreso no hay abono de los gastos de la garantía. -/
example :
    abonoDeLosGastosDeLaGarantia (PagoDeLaObligacionAsegurada.mk true true true (euros 300))
      = 0 := by decide

/-- [LGT 81.7] Fuera del período voluntario tampoco hay abono de los gastos de la garantía. -/
example :
    abonoDeLosGastosDeLaGarantia (PagoDeLaObligacionAsegurada.mk true false false (euros 300))
      = 0 := by decide

/-- [LGT 81.7] El pago en período voluntario sin suspensión del ingreso obliga a la Administración
tributaria a abonar íntegramente los gastos de la garantía aportada. -/
theorem el_pago_en_voluntario_sin_suspension_obliga_a_abonar_los_gastos
    (p : PagoDeLaObligacionAsegurada) (h1 : p.pagaLaObligacion = true)
    (h2 : p.enPeriodoVoluntario = true) (h3 : p.mediaSuspensionDelIngreso = false) :
    abonoDeLosGastosDeLaGarantia p = p.gastosDeLaGarantia := by
  simp [abonoDeLosGastosDeLaGarantia, procedeAbonarLosGastosDeLaGarantia, h1, h2, h3]

/-- [LGT 81.7] Con suspensión del ingreso la Administración tributaria no abona gasto alguno de la
garantía. -/
theorem con_suspension_no_se_abonan_los_gastos (p : PagoDeLaObligacionAsegurada)
    (h : p.mediaSuspensionDelIngreso = true) : abonoDeLosGastosDeLaGarantia p = 0 := by
  simp [abonoDeLosGastosDeLaGarantia, procedeAbonarLosGastosDeLaGarantia, h]

/-- [LGT 81.7] Sin pago de la obligación asegurada no hay gastos que abonar, aunque la garantía se haya
aportado. -/
theorem sin_pago_no_se_abonan_los_gastos (p : PagoDeLaObligacionAsegurada)
    (h : p.pagaLaObligacion = false) : abonoDeLosGastosDeLaGarantia p = 0 := by
  simp [abonoDeLosGastosDeLaGarantia, procedeAbonarLosGastosDeLaGarantia, h]

/-- [LGT 81.7.e)] Duración de las medidas adoptadas en la tramitación del procedimiento del art. 253:
veinticuatro meses desde su adopción. -/
def duracionConElProcedimientoDel253 : Nat := 24

/-- [LGT 81.7.e)] Tope de la ampliación de las medidas adoptadas antes del inicio de la tramitación del
art. 253: dieciocho meses, que son la duración total de la medida cautelar desde su adopción.
Interpretación: el párrafo segundo de la letra e) permite ampliar el plazo «sin que la ampliación total
de las medidas adoptadas pueda exceder de 18 meses»; se lee como tope de la duración total de la medida
adoptada antes del inicio de la tramitación del art. 253, no como un plazo que se sume a los seis meses
del párrafo primero ni a los veinticuatro de esta misma letra e), porque la ampliación sirve para llevar
la medida hasta ese máximo y no para duplicar el plazo de la letra.
Caso: la medida adoptada antes del inicio de la tramitación del art. 253 se amplía tras dictarse la
liquidación del art. 250.2 acordando cuarenta y ocho meses: sigue vigente en el mes 17 y ha cesado en el
mes 19, porque los dieciocho meses son la duración total.
Fuente: [LGT 81.7.e)] (BOE-A-2003-23186): «podrá ampliarse el plazo mediante acuerdo motivado, sin que
la ampliación total de las medidas adoptadas pueda exceder de 18 meses». -/
def topeDeAmpliacionDeLasAdoptadasAntesDel253 : Nat := 18

/-- [LGT 81.7.e)] Duración total de la medida adoptada antes del inicio de la tramitación del art. 253 y
ampliada tras la liquidación del art. 250.2: los meses acordados, recortados al tope de dieciocho meses y
sin bajar de los seis del párrafo primero. -/
def duracionDeLaAmpliacionTotalDel253 (mesesAcordados : Nat) : Nat :=
  if 6 ≤ mesesAcordados then
    minCentimos mesesAcordados topeDeAmpliacionDeLasAdoptadasAntesDel253
  else
    6

/-- [LGT 81.7.e)] ¿Sigue vigente a los `meses` de su adopción la medida adoptada antes del inicio de la
tramitación del art. 253 y ampliada tras la liquidación del art. 250.2? -/
def efectosDeLaAmpliacionTotalDel253 (meses mesesAcordados : Nat) : Bool :=
  meses < duracionDeLaAmpliacionTotalDel253 mesesAcordados

/-- [LGT 81.7.e)] Acordada una ampliación de cuarenta y ocho meses, la medida adoptada antes del inicio de
la tramitación del art. 253 sigue vigente en el mes 17 y ha cesado en el mes 19: los dieciocho meses son
la duración total, no un plazo que se sume a otros seis. -/
example : efectosDeLaAmpliacionTotalDel253 17 48 = true := by decide
example : efectosDeLaAmpliacionTotalDel253 19 48 = false := by decide

/-- [LGT 81.7.e)] Acordada una ampliación total de dieciocho meses, la medida llega justo al mes 18. -/
example : efectosDeLaAmpliacionTotalDel253 17 18 = true := by decide
example : efectosDeLaAmpliacionTotalDel253 18 18 = false := by decide

/-- [LGT 81.7.e)] Sin ampliación útil la medida se queda en los seis meses del párrafo primero. -/
example : efectosDeLaAmpliacionTotalDel253 6 6 = false := by decide

/-- [LGT 81.7.e)] Los dieciocho meses del párrafo segundo son un tope de duración total: la medida
adoptada antes del inicio de la tramitación del art. 253 no pasa nunca de ellos. -/
theorem la_ampliacion_total_del_253_no_excede_de_dieciocho_meses (mesesAcordados : Nat) :
    duracionDeLaAmpliacionTotalDel253 mesesAcordados ≤
      topeDeAmpliacionDeLasAdoptadasAntesDel253 := by
  unfold duracionDeLaAmpliacionTotalDel253
  split
  · exact minCentimos_le_derecha mesesAcordados topeDeAmpliacionDeLasAdoptadasAntesDel253
  · decide

/-- [LGT 81.7.e)] El tope de dieciocho meses es menor que el plazo de veinticuatro de la letra e): la
medida adoptada antes del inicio de la tramitación cesa antes que la adoptada durante la tramitación. -/
theorem el_tope_del_253_es_menor_que_el_plazo_del_253 :
    topeDeAmpliacionDeLasAdoptadasAntesDel253 < duracionConElProcedimientoDel253 := by decide

/-- [LGT 81.7.e)] El procedimiento del art. 253 tiene plazo propio: veinticuatro meses, con una ampliación
total que no puede exceder de dieciocho. -/
theorem el_procedimiento_del_253_tiene_plazo_propio :
    duracionConElProcedimientoDel253 = 24 ∧ topeDeAmpliacionDeLasAdoptadasAntesDel253 = 18 :=
  ⟨rfl, rfl⟩

/-- [LGT 81.8] Embargo preventivo de dinero y mercancías por actividades lucrativas ejercidas sin
establecimiento y no declaradas, y de los ingresos de espectáculos públicos no declarados. -/
def procedeEmbargoPreventivoDelApartado8 (actividadNoDeclarada : Bool) : Bool :=
  actividadNoDeclarada

/-- [LGT 81.8] Sin actividad no declarada no hay embargo preventivo del apartado 8. -/
theorem sin_actividad_no_declarada_no_hay_embargo :
    procedeEmbargoPreventivoDelApartado8 false = false := rfl

/-- [LGT 81.9] Datos de las medidas cautelares en el proceso por delito contra la Hacienda Pública. -/
structure MedidasEnProcesoPenal where
  /-- Se ha formalizado denuncia o querella por delito contra la Hacienda Pública, o se ha dirigido
  proceso judicial por dicho delito. -/
  hayDenunciaQuerellaOProceso : Bool := false
  /-- Ya se ha dictado la liquidación a que se refiere el art. 250.2. -/
  dictadaLaLiquidacionDel250_2 : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 81.9] Las medidas pueden adoptarse mientras no se haya dictado la liquidación del art. 250.2. -/
def MedidasEnProcesoPenal.procede (m : MedidasEnProcesoPenal) : Bool :=
  m.hayDenunciaQuerellaOProceso && !m.dictadaLaLiquidacionDel250_2

/-- [LGT 81.9] Con denuncia por delito y sin liquidación del art. 250.2, proceden las medidas. -/
theorem con_denuncia_y_sin_liquidacion_proceden_las_medidas :
    (MedidasEnProcesoPenal.mk true false).procede = true := by decide

/-- [LGT 81.9] Dictada la liquidación del art. 250.2, decae el presupuesto del apartado 9. -/
theorem dictada_la_liquidacion_decae_el_presupuesto :
    (MedidasEnProcesoPenal.mk true true).procede = false := by decide

/-- [LGT 81.9] Adoptada la medida, se notifica al interesado, al Ministerio Fiscal y al órgano judicial
competente. -/
def seNotificaAlInteresadoAlFiscalYAlJuez (_ : MedidasEnProcesoPenal) : Bool := true

/-- [LGT 81.9] La notificación al interesado, al Fiscal y al juez es siempre exigible. -/
theorem la_medida_penal_se_notifica_siempre (m : MedidasEnProcesoPenal) :
    seNotificaAlInteresadoAlFiscalYAlJuez m = true := rfl

/-! ## Garantías para el aplazamiento y fraccionamiento (art. 82) -/

/-- [LGT 82.1] Garantías que pueden constituirse para asegurar un aplazamiento o fraccionamiento. -/
inductive GarantiaAplazamiento where
  /-- Aval solidario de entidad de crédito o sociedad de garantía recíproca. -/
  | avalSolidario
  /-- Certificado de seguro de caución. -/
  | certificadoDeSeguroDeCaucion
  /-- Hipoteca. -/
  | hipoteca
  /-- Prenda. -/
  | prenda
  /-- Fianza personal y solidaria. -/
  | fianzaPersonalYSolidaria
  /-- Otra garantía que se estime suficiente. -/
  | otraQueSeEstimeSuficiente
  /-- Medidas cautelares adoptadas en sustitución de las garantías. -/
  | medidasCautelaresEnSustitucion
  deriving Repr, DecidableEq

/-- [LGT 82.1] [LGT 65.4] Las garantías que la Administración puede exigir en primer lugar: aval
solidario de entidad de crédito o sociedad de garantía recíproca y certificado de seguro de caución. -/
def GarantiaAplazamiento.esAvalOCertificado : GarantiaAplazamiento → Bool
  | .avalSolidario => true
  | .certificadoDeSeguroDeCaucion => true
  | _ => false

/-- [LGT 82.1] Las demás garantías solo se admiten cuando se justifica que no es posible obtener el aval
o el certificado o que su aportación compromete gravemente la viabilidad de la actividad económica. -/
def GarantiaAplazamiento.requiereJustificacion : GarantiaAplazamiento → Bool
  | .hipoteca => true
  | .prenda => true
  | .fianzaPersonalYSolidaria => true
  | .otraQueSeEstimeSuficiente => true
  | _ => false

/-- [LGT 82.1] Cuando se adoptan medidas cautelares en sustitución de las garantías no se aplica el
apartado 6 del art. 81. -/
def GarantiaAplazamiento.seAplicaElApartado6Del81 : GarantiaAplazamiento → Bool
  | .medidasCautelaresEnSustitucion => false
  | _ => true

/-- [LGT 82.1] El aval solidario no exige justificar nada: es la garantía que la Administración puede
exigir en primer lugar. -/
theorem el_aval_no_requiere_justificacion :
    GarantiaAplazamiento.requiereJustificacion .avalSolidario = false := rfl

/-- [LGT 82.1] La hipoteca exige justificar que no se pudo obtener el aval o que compromete gravemente la
viabilidad de la actividad. -/
theorem la_hipoteca_requiere_justificacion :
    GarantiaAplazamiento.requiereJustificacion .hipoteca = true := rfl

/-- [LGT 82.1] [LGT 81.6] Las medidas cautelares en sustitución excluyen la aplicación del art. 81.6. -/
theorem las_medidas_cautelares_en_sustitucion_excluyen_el_81_6 :
    GarantiaAplazamiento.seAplicaElApartado6Del81 .medidasCautelaresEnSustitucion = false := rfl

/-- [LGT 65.4] [LGT 82.1] Solo el aval y el certificado de seguro de caución dan lugar al interés legal:
con las demás garantías se exige el interés de demora. -/
theorem solo_el_aval_o_el_certificado_dan_interes_legal (g : GarantiaAplazamiento)
    (interesLegal : PuntosBasicos) :
    interesDelAplazamiento g.esAvalOCertificado interesLegal (interesLegal + 1) =
      (if g.esAvalOCertificado then interesLegal else interesLegal + 1) := by
  cases g <;> simp [GarantiaAplazamiento.esAvalOCertificado, interesDelAplazamiento]

/-- [LGT 82.2] Supuestos en que puede dispensarse total o parcialmente de constituir garantías. -/
inductive SupuestoDeDispensa where
  /-- Letra a): deudas de cuantía inferior a la que fije la normativa tributaria. -/
  | cuantiaInferiorALaFijada
  /-- Letra b): el obligado carece de bienes suficientes y la ejecución de su patrimonio afectaría
  sustancialmente a la capacidad productiva y al empleo, o produciría graves quebrantos a la Hacienda
  Pública. -/
  | carenciaDeBienesConRiesgoParaLaActividad
  /-- Letra c): los demás casos que establezca la normativa tributaria. -/
  | otrosCasosDeLaNormativaTributaria
  deriving Repr, DecidableEq

/-- [LGT 82.2] Los tres supuestos del apartado 2 permiten dispensar de la garantía. -/
def SupuestoDeDispensa.admiteDispensa : SupuestoDeDispensa → Bool := fun _ => true

/-- [LGT 82.2] Los tres supuestos de dispensa son admisibles. -/
theorem los_tres_supuestos_admiten_dispensa (s : SupuestoDeDispensa) : s.admiteDispensa = true := by
  cases s <;> rfl

/-- [LGT 82.2] La dispensa puede ser total o parcial: el precepto dice «total o parcialmente». -/
def alcanceDeLaDispensa (total : Bool) (importeGarantizado : Centimos) : Centimos :=
  if total then 0 else importeGarantizado

/-- [LGT 82.2] La dispensa total deja sin garantía la deuda. -/
theorem la_dispensa_total_elimina_la_garantia (importe : Centimos) :
    alcanceDeLaDispensa true importe = 0 := by
  simp [alcanceDeLaDispensa]

/-- [LGT 82.2] La dispensa parcial mantiene la garantía en el importe no dispensado. -/
theorem la_dispensa_parcial_mantiene_la_garantia (importe : Centimos) :
    alcanceDeLaDispensa false importe = importe := by
  simp [alcanceDeLaDispensa]

/-! ## Comprobaciones del criterio sobre la fecha que fija el tramo del art. 62.2 -/

/-- [LGT 62.2] Vencimiento del plazo voluntario según la fecha que se tome para fijar el tramo: la de
recepción de la notificación (lectura adoptada) o la de su realización. -/
def vencimientoVoluntarioConCriterio (c : Criterios) (diaDeLaNotificacion diaDeRecepcion : Nat) :
    Vencimiento :=
  vencimientoVoluntarioLiquidacion
    (if c.tramoPorFechaDeRecepcion then diaDeRecepcion else diaDeLaNotificacion)

/-- [LGT 62.2] Notificada el 14 de marzo y recibida el 18, el plazo es el del art. 62.2.b) con la lectura
adoptada y el del art. 62.2.a) con la alternativa: la fecha que fija el tramo cambia el vencimiento. -/
theorem la_fecha_del_tramo_cambia_el_vencimiento :
    vencimientoVoluntarioConCriterio {} 14 18 = ⟨2, 5⟩ ∧
      vencimientoVoluntarioConCriterio { tramoPorFechaDeRecepcion := false } 14 18 = ⟨1, 20⟩ := by
  constructor <;> decide

/-- [LGT 62.2] Si la notificación y su recepción caen en el mismo tramo, el criterio no altera el
vencimiento. -/
theorem la_misma_quincena_no_altera_el_vencimiento (c : Criterios) :
    vencimientoVoluntarioConCriterio c 10 12 = vencimientoVoluntarioLiquidacion 10 := by
  cases c with
  | mk tramo ampliacion =>
    cases tramo <;> cases ampliacion <;> decide

end LeyEspanola.LGT.CuantificacionYDeuda
