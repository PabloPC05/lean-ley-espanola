import LeyEspanola.LGT.Tipos

/-!
# Título III, Capítulo IV. Actuaciones y procedimiento de inspección (arts. 141 a 159 LGT)

Formaliza el Capítulo IV del Título III de la Ley 58/2003, de 17 de diciembre, General Tributaria,
sobre el texto consolidado de `fuentes/es/BOE-A-2003-23186.md` (última actualización 25/11/2026),
artículos 141 a 159.

Se formaliza:
* las funciones de la inspección tributaria ([LGT 141]): el catálogo de las letras a) a k) como
  tipo inductivo, con las remisiones internas de cada función (arts. 93 y 94 para la obtención de
  información, arts. 134 y 135 para la comprobación de valor, arts. 136 a 140 para la comprobación
  limitada) y la regla de la letra j), que somete las intervenciones tributarias a su normativa
  específica y, en su defecto, al capítulo con exclusión del art. 149;
* las facultades de la inspección ([LGT 142.1], [LGT 142.2], [LGT 142.3], [LGT 142.4]): qué medios
  pueden examinarse y con qué condición (los programas y archivos informáticos «relativos a
  actividades económicas» y la correspondencia «con transcendencia tributaria»), el título
  habilitante para entrar en cada lugar (acuerdo de entrada, consentimiento o autorización judicial
  en el domicilio constitucionalmente protegido, con el acuerdo de entrada incorporado a la
  solicitud), el deber de atender y colaborar con la comparecencia personal excepcional y motivada,
  y la condición de agente de la autoridad;
* la documentación de las actuaciones ([LGT 143.1], [LGT 143.2]) y el valor probatorio de las actas
  ([LGT 144.1], [LGT 144.2]), con la distinción entre la prueba en contrario del apartado 1 y la
  prueba de error de hecho que el apartado 2 exige para rectificar hechos aceptados;
* el objeto del procedimiento ([LGT 145.1], [LGT 145.2], [LGT 145.3]), las medidas cautelares y su
  ratificación en quince días ([LGT 146.1], [LGT 146.2], [LGT 146.3]) y la iniciación con la
  información debida al obligado ([LGT 147.1], [LGT 147.2]);
* el alcance general o parcial de las actuaciones ([LGT 148.1], [LGT 148.2], [LGT 148.3]) y la
  solicitud de inspección de carácter general: quince días para pedirla y seis meses para ampliar
  el alcance o iniciarla, con la consecuencia de que el incumplimiento deja sin efecto interruptivo
  las actuaciones parciales ([LGT 149.1], [LGT 149.2], [LGT 149.3]);
* el plazo de las actuaciones inspectoras ([LGT 150.1], [LGT 150.2], [LGT 150.3], [LGT 150.4],
  [LGT 150.5], [LGT 150.6], [LGT 150.7]): dieciocho meses, veintisiete por las circunstancias de la
  letra b) del apartado 1 —con la regla de que la concurrencia en un obligado vinculado extiende el
  plazo a todos—, el cómputo único desde la notificación del inicio hasta la notificación del acto,
  las siete causas de suspensión, los sesenta días naturales de cortesía, que se acumulan a lo largo
  de todo el procedimiento y no se reinician en cada petición, las extensiones de tres y seis meses
  del apartado 5, el régimen del apartado 6 —cuya no caducidad está en el encabezado y cuyos tres
  efectos son las letras a), b) y c): falta de efecto interruptivo de la prescripción, ingresos con
  carácter de espontáneos y no exigencia de intereses de demora desde el incumplimiento, todos ellos
  «respecto a las obligaciones tributarias pendientes de liquidar»— y el plazo restante con mínimo de
  seis meses de la retroacción del apartado 7;
* el lugar y el horario de las actuaciones ([LGT 151.1], [LGT 151.2], [LGT 151.3], [LGT 151.4],
  [LGT 151.5], [LGT 151.6], [LGT 152.1], [LGT 152.2], [LGT 152.3]), incluida la actuación por medios
  digitales que exige la conformidad del obligado y el lugar más apropiado para las personas con
  discapacidad o movilidad reducida;
* el contenido de las actas ([LGT 153]) y sus clases según la tramitación ([LGT 154.1],
  [LGT 154.2]), con la conversión en acta de disconformidad cuando el obligado se niega a recibirla
  o suscribirla;
* las actas con acuerdo ([LGT 155.1], [LGT 155.2], [LGT 155.3], [LGT 155.4], [LGT 155.5],
  [LGT 155.6], [LGT 155.7]): supuestos, contenido, autorización y garantía, perfeccionamiento por
  suscripción, liquidación y sanción entendidas producidas a los diez días, impugnación limitada a
  la nulidad de pleno derecho del art. 217 y a los vicios del consentimiento, y prohibición de
  alegar la falta de acuerdo contra las liquidaciones de conformidad o disconformidad;
* las actas de conformidad ([LGT 156.1], [LGT 156.2], [LGT 156.3], [LGT 156.4], [LGT 156.5]) con la
  liquidación tácita al mes, sus cuatro contenidos del acuerdo de liquidación y la presunción de
  certeza de los hechos aceptados conforme al art. 144.2, las actas de
  disconformidad ([LGT 157.1], [LGT 157.2], [LGT 157.3], [LGT 157.4], [LGT 157.5]) con los quince
  días de alegaciones, y las reducciones de la sanción a que remiten los arts. 155.2.c) y 156.4: el
  art. 188.1 de la misma ley reduce la sanción en un 65 % en las actas con acuerdo (letra a) y en un
  30 % en los supuestos de conformidad (letra b), y su art. 188.2 regula cuándo se exige el importe
  de la reducción practicada;
* la aplicación del método de estimación indirecta ([LGT 158.1], [LGT 158.2], [LGT 158.3],
  [LGT 158.4], [LGT 158.5]): informe razonado con sus cuatro extremos, ausencia de acto
  administrativo previo, fuentes de los datos con la regla del importe acreditado superior, el
  muestreo de las operaciones homogéneas con sus tres supuestos —información no aportada,
  información incorrecta o insuficiente e incorrecciones reiteradas en una muestra de las
  operaciones—, las partes estimables y el reparto lineal por periodos;
* el informe preceptivo de la Comisión consultiva para declarar el conflicto en la aplicación de la
  norma ([LGT 159.1], [LGT 159.2], [LGT 159.3], [LGT 159.4], [LGT 159.5], [LGT 159.6], [LGT 159.7]):
  composición de cuatro miembros, quince días de alegaciones, tres meses de plazo ampliables en uno,
  reanudación del cómputo si no hay informe, carácter vinculante y régimen de impugnación.

Simplificaciones:
* El umbral de la cifra anual de negocios «requerido para auditar sus cuentas» ([LGT 150.1.b].1.º)
  no lo fija la LGT sino la ley mercantil; se recibe como dato (`Option Centimos`) y `none`
  representa un obligado no sujeto a auditoría por cifra de negocios.
  Caso: con umbral de 5.700.000 € una cifra anual de negocios de exactamente 5.700.000 € da 27
  meses, porque el texto dice «igual o superior»; con un céntimo menos, 18 meses.
  Fuente: art. 150.1.b).1.º LGT («Que la Cifra Anual de Negocios del obligado tributario sea igual o
  superior al requerido para auditar sus cuentas»); la cuantía la fija el art. 263 del texto
  refundido de la Ley de Sociedades de Capital (Real Decreto Legislativo 1/2010).
* Los plazos en meses se cuentan en meses completos y los de días de cortesía en días naturales, sin
  calendario de festivos: el modelo no necesita convertir meses en días en ningún precepto del
  capítulo, de modo que cada plazo conserva su unidad.
  Caso: el plazo máximo del art. 150.1 se expresa en meses y los sesenta días del art. 150.4 en días
  naturales; el modelo los guarda por separado en `PlazoMaximo` en lugar de sumarlos con una
  equivalencia que el texto no da.
  Fuente: art. 150.1 LGT («18 meses» y «27 meses») y art. 150.4 LGT («no podrán exceder en su
  conjunto de 60 días naturales»).
* La «cuantía suficiente» de la garantía del acta con acuerdo ([LGT 155.3.b]) y la «debida
  colaboración» del art. 142.3 son conceptos jurídicos indeterminados: se reciben como datos
  (`Bool`), y el modelo comprueba solo lo que el texto exige además de ellos.
  Caso: un aval solidario de 1.000 € para una propuesta de liquidación de 200.000 € se modela con
  `cuantiaSuficiente := false` y el acta no cumple el art. 155.3.b), sin que el modelo decida cuál
  sería la cifra suficiente.
  Fuente: art. 155.3.b) LGT («de cuantía suficiente para garantizar el cobro de las cantidades que
  puedan derivarse del acta»).

Interpretaciones:
* Los plazos en días que el capítulo no califica (arts. 146.3, 149.2, 155.5, 157.3 y 159.2) se
  computan en días hábiles, y solo los sesenta días del art. 150.4 son naturales porque el texto lo
  dice expresamente. El modelo no cuenta los días hábiles uno a uno: distingue la unidad de cada plazo
  y deja el calendario fuera, como el resto de `LeyEspanola/`.
  Caso: una solicitud de inspección de carácter general presentada el día 16 desde la notificación
  del inicio está fuera del plazo del art. 149.2 en ambos cómputos si el día 16 es hábil; si el día
  15 cae en domingo, en días hábiles el plazo termina más tarde y la misma solicitud está en plazo,
  mientras que en naturales no.
  Fuente: art. 150.4 LGT, que dice «60 días naturales» cuando quiere días naturales, frente a los
  arts. 146.3, 149.2, 155.5, 157.3 y 159.2, que dicen solo «días»; la regla supletoria de cómputo es
  el art. 30.2 de la Ley 39/2015, de 1 de octubre, aplicable por la cláusula de supletoriedad del
  art. 7.2 LGT.
* El art. 141.j) somete las intervenciones tributarias a su normativa específica y, «en defecto de
  regulación expresa», a las normas del capítulo «con exclusión del artículo 149»: la exclusión
  alcanza a la solicitud de inspección de carácter general del art. 149 aunque la intervención se
  rija por el capítulo por no tener normativa específica.
  Caso: una intervención tributaria permanente sin normativa específica se rige por los arts. 141 a
  159 salvo el 149, de modo que el obligado no puede pedir que la intervención pase a tener carácter
  general.
  Fuente: art. 141.j) LGT («se regirán por lo dispuesto en su normativa específica y, en defecto de
  regulación expresa, por las normas de este capítulo con exclusión del artículo 149»).
* El art. 148.2 considera parciales las actuaciones que «no afecten a la totalidad de los elementos
  de la obligación tributaria en el período objeto de la comprobación» y también «todos aquellos
  supuestos que se señalen reglamentariamente»: un supuesto reglamentario convierte en parcial una
  comprobación que alcanza a todos los elementos.
  Caso: una comprobación de todos los elementos del IRPF de 2024 en un supuesto reglamentario de
  alcance parcial es parcial; sin ese supuesto, es general.
  Fuente: art. 148.2 LGT («y en todos aquellos supuestos que se señalen reglamentariamente»).
* El art. 155.5 da diez días para que el órgano competente para liquidar rectifique errores
  materiales antes de que la liquidación y la sanción se entiendan producidas y notificadas: el
  dies a quo es el día siguiente al del acta, el cómputo se hace en días hábiles, como los demás
  plazos en días del capítulo, y el modelo no suma el día del acta.
  Caso: un acta con acuerdo de 1 de marzo, sin festivos intermedios: el plazo se cuenta desde el 2 y
  su último día es el 11 de marzo, de modo que la rectificación notificada el 11 de marzo impide la
  aprobación tácita y la notificada el 12 de marzo ya no la impide.
  Fuente: art. 155.5 LGT («si transcurridos diez días, contados desde el siguiente a la fecha del
  acta, no se hubiera notificado al interesado acuerdo del órgano competente para liquidar»).
* El art. 150.6.a) deja sin efecto interruptivo las actuaciones «desarrolladas durante el plazo
  señalado en el apartado 1», y el apartado 6.b) mide los ingresos espontáneos «desde el inicio del
  procedimiento hasta la primera actuación practicada con posterioridad al incumplimiento»: el corte
  es la primera actuación posterior al plazo, no la fecha en que el plazo venció.
  Caso: un ingreso hecho dos días después de vencer los dieciocho meses, antes de que la inspección
  haga ninguna actuación, es espontáneo; hecho después de la primera actuación posterior, no lo es.
  Fuente: art. 150.6.a) y b) LGT.
* El encabezado del art. 150.6 limita sus tres efectos —letras a), b) y c)— a las obligaciones
  tributarias «pendientes de liquidar»: sobre una obligación ya liquidada el apartado no desplaza las
  reglas generales, de modo que la actuación realizada dentro del plazo sí interrumpe la prescripción
  (art. 68.1) y se exigen intereses de demora en el tramo del incumplimiento (art. 26), y el modelo
  no atribuye al ingreso la espontaneidad del apartado 6.b), que es materia del art. 27.
  Caso: un ingreso imputado al tributo y período de las actuaciones antes de la primera actuación
  posterior al incumplimiento es espontáneo si la obligación seguía pendiente de liquidar y no lo es
  si ya se había liquidado.
  Fuente: art. 150.6 LGT («pero producirá los siguientes efectos respecto a las obligaciones
  tributarias pendientes de liquidar»), en relación con los arts. 68.1 y 26 LGT.

Criterios:
* Dos bifurcaciones quedan parametrizadas en `Criterios`: si el art. 150.1.b).2.º exige que el grupo
  esté siendo objeto de comprobación inspectora (`grupoObjetoDeComprobacion`) y si las extensiones
  del art. 150.5 se acumulan (`acumularExtensionesDel150_5`), cada una con su caso y su fuente.

No formalizado:
* [LGT 141] no formalizado en parte: la letra k) —«las demás que se establezcan en otras
  disposiciones o se le encomienden por las autoridades competentes»— es una cláusula abierta que no
  enumera ninguna función comprobable; se modela con el constructor `otrasFunciones`.
* [LGT 153] no formalizado en parte: la letra h) —«las demás que se establezcan
  reglamentariamente»— remite a un reglamento que el capítulo no fija; las menciones a) a g) sí se
  formalizan.
-/

namespace LeyEspanola.LGT.Inspeccion

open LeyEspanola.LGT

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 150.1.b).2.º: «Que el obligado tributario esté integrado en un grupo sometido al régimen
  de consolidación fiscal o al régimen especial de grupo de entidades que esté siendo objeto de
  comprobación inspectora». `true` = la comprobación inspectora se predica del grupo o régimen
  (lectura adoptada); `false` = se predica del obligado, con lo que la integración basta.
  Caso: sociedad integrada en un grupo de consolidación fiscal que no está siendo comprobado: con
  `true` el plazo es de 18 meses y con `false` de 27.
  Fuente: art. 150.1.b).2.º LGT («un grupo ... que esté siendo objeto de comprobación inspectora»),
  cuyo relativo «que» sigue al grupo y no al obligado, y el último párrafo del mismo apartado, que
  distingue expresamente las «personas o entidades vinculadas» de las que se siguen procedimientos
  de inspección. -/
  grupoObjetoDeComprobacion : Bool := true
  /-- Art. 150.5: la extensión de tres meses por aportación tardía y la de seis meses por aportación
  tras el acta que determina actuaciones complementarias, o por aportar datos tras dejar constancia
  de las circunstancias de la estimación indirecta. `false` = las extensiones del apartado 5 no se
  suman entre sí y rige la mayor (lectura adoptada); `true` = se acumulan.
  Caso: aportación tardía a los diez meses del inicio que además determina actuaciones
  complementarias tras el acta y aportación posterior de datos de estimación indirecta: con `false`
  la extensión es de 6 meses; con `true`, de 12.
  Fuente: art. 150.5 LGT, que llama a cada una «la extensión» y no prevé su acumulación, frente al
  art. 150.4, que sí dice que los días de cortesía «supondrán una extensión del plazo máximo» y que
  el apartado 1 remite a los apartados 4 y 5 conjuntamente. -/
  acumularExtensionesDel150_5 : Bool := false

/-! ## Art. 141. Funciones de la inspección tributaria -/

/-- [LGT 141] Funciones de la inspección tributaria: las once letras del artículo, que enumeran las
funciones administrativas que constituyen la inspección. -/
inductive FuncionInspeccion where
  /-- Letra a): investigación de los supuestos de hecho de las obligaciones tributarias para el
  descubrimiento de los que sean ignorados por la Administración. -/
  | investigacion
  /-- Letra b): comprobación de la veracidad y exactitud de las declaraciones presentadas. -/
  | comprobacionDeDeclaraciones
  /-- Letra c): actuaciones de obtención de información conforme a los arts. 93 y 94. -/
  | obtencionDeInformacion
  /-- Letra d): comprobación del valor de derechos, rentas, productos, bienes y demás elementos,
  con arreglo a los arts. 134 y 135. -/
  | comprobacionDeValor
  /-- Letra e): comprobación del cumplimiento de los requisitos de beneficios, incentivos fiscales,
  devoluciones y regímenes tributarios especiales. -/
  | comprobacionDeRequisitos
  /-- Letra f): información a los obligados sobre sus derechos y obligaciones y sobre cómo cumplir
  estas últimas. -/
  | informacionAlObligado
  /-- Letra g): práctica de las liquidaciones resultantes de la comprobación e investigación. -/
  | practicaDeLiquidaciones
  /-- Letra h): actuaciones de comprobación limitada conforme a los arts. 136 a 140. -/
  | comprobacionLimitada
  /-- Letra i): asesoramiento e informe a órganos de la Administración pública. -/
  | asesoramientoEInforme
  /-- Letra j): intervenciones tributarias de carácter permanente o no permanente. -/
  | intervencionesTributarias
  /-- Letra k): las demás que se establezcan en otras disposiciones o se encomienden por las
  autoridades competentes. -/
  | otrasFunciones
  deriving Repr, DecidableEq

/-- [LGT 141] Artículos a los que remite cada función: la obtención de información a los arts. 93 y
94 (letra c), la comprobación de valor a los arts. 134 y 135 (letra d) y la comprobación limitada a
los arts. 136 a 140 (letra h). -/
def FuncionInspeccion.Remisiones : FuncionInspeccion → List Nat
  | .obtencionDeInformacion => [93, 94]
  | .comprobacionDeValor => [134, 135]
  | .comprobacionLimitada => [136, 137, 138, 139, 140]
  | _ => []

/-- [LGT 141] La letra j) es la única función que no se rige por el procedimiento de inspección
cuando tiene normativa específica. -/
def FuncionInspeccion.ReguladaPorSuNormativa : FuncionInspeccion → Bool
  | .intervencionesTributarias => true
  | _ => false

/-- Carácter permanente o no permanente de las intervenciones tributarias ([LGT 141], letra j). -/
inductive CaracterDeLaIntervencion where
  | permanente
  | noPermanente
  deriving Repr, DecidableEq

/-- [LGT 141] Intervención tributaria de la letra j): se rige por su normativa específica y, en
defecto de regulación expresa, por las normas del capítulo con exclusión del art. 149. -/
structure IntervencionTributaria where
  caracter : CaracterDeLaIntervencion := .noPermanente
  /-- Hay normativa específica que regula la intervención. -/
  hayNormativaEspecifica : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 141] Artículos del capítulo IV (141 a 159) que rigen las intervenciones tributarias: todos
menos el art. 149. -/
def articulosDelCapituloSinEl149 : List Nat :=
  [141, 142, 143, 144, 145, 146, 147, 148, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159]

/-- [LGT 141] Normas aplicables a una intervención tributaria: ninguna del capítulo si tiene
normativa específica, y las del capítulo con exclusión del art. 149 en su defecto. -/
def IntervencionTributaria.NormasAplicables (i : IntervencionTributaria) : List Nat :=
  if i.hayNormativaEspecifica then [] else articulosDelCapituloSinEl149

/-- [LGT 141] Ni siquiera cuando la intervención se rige por el capítulo se le aplica el art. 149. -/
theorem intervenciones_no_aplican_el_149 (i : IntervencionTributaria) :
    149 ∉ i.NormasAplicables := by
  unfold IntervencionTributaria.NormasAplicables
  split
  · simp
  · simp [articulosDelCapituloSinEl149]

/-- [LGT 141] Con normativa específica, la intervención no se rige por ninguna norma del capítulo. -/
theorem intervencion_con_normativa_propia (i : IntervencionTributaria)
    (h : i.hayNormativaEspecifica = true) : i.NormasAplicables = [] := by
  simp [IntervencionTributaria.NormasAplicables, h]

/-- [LGT 141] En defecto de normativa específica, rigen dieciocho artículos del capítulo: los
diecinueve del capítulo menos el art. 149. -/
theorem intervencion_sin_normativa_propia (i : IntervencionTributaria)
    (h : i.hayNormativaEspecifica = false) : i.NormasAplicables.length = 18 := by
  simp [IntervencionTributaria.NormasAplicables, h, articulosDelCapituloSinEl149]

/-- [LGT 141] La obtención de información es una función de la inspección y se ejerce con arreglo a
los arts. 93 y 94. -/
theorem obtencion_de_informacion_remite_a_93_y_94 :
    FuncionInspeccion.obtencionDeInformacion.Remisiones = [93, 94] := by decide

/-- [LGT 141] La comprobación limitada es función de la inspección y se sujeta a los arts. 136 a
140. -/
theorem comprobacion_limitada_remite_a_136_140 :
    FuncionInspeccion.comprobacionLimitada.Remisiones = [136, 137, 138, 139, 140] := by decide

/-- [LGT 141] Solo la letra j) tiene normativa propia; las demás se rigen por el capítulo IV. -/
theorem solo_las_intervenciones_tienen_normativa_propia (f : FuncionInspeccion) :
    f.ReguladaPorSuNormativa = true ↔ f = .intervencionesTributarias := by
  cases f <;> simp [FuncionInspeccion.ReguladaPorSuNormativa]

/-! ## Art. 142. Facultades de la inspección -/

/-- [LGT 142.1] Medios de comprobación que pueden examinarse en las actuaciones inspectoras. -/
inductive MedioDeComprobacion where
  | documentos
  | libros
  | contabilidadPrincipal
  | contabilidadAuxiliar
  | ficheros
  | facturas
  | justificantes
  | correspondencia
  | basesDeDatosInformatizadas
  | programas
  | registrosInformaticos
  | archivosInformaticos
  | bienes
  | explotaciones
  | otrosAntecedentes
  deriving Repr, DecidableEq

/-- [LGT 142.1] Medio concreto sometido a examen: los programas, registros y archivos informáticos
solo son examinables si son «relativos a actividades económicas», y la correspondencia solo si tiene
«transcendencia tributaria»; los demás medios del artículo lo son sin condición. -/
structure MedioExaminable where
  clase : MedioDeComprobacion := .documentos
  /-- El medio informático es relativo a actividades económicas. -/
  relativoAActividadesEconomicas : Bool := true
  /-- La correspondencia tiene transcendencia tributaria. -/
  conTranscendenciaTributaria : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 142.1] Puede examinarse el medio si cumple la condición que el artículo le impone. -/
def MedioExaminable.Examinable (m : MedioExaminable) : Bool :=
  match m.clase with
  | .programas => m.relativoAActividadesEconomicas
  | .registrosInformaticos => m.relativoAActividadesEconomicas
  | .archivosInformaticos => m.relativoAActividadesEconomicas
  | .correspondencia => m.conTranscendenciaTributaria
  | _ => true

example : MedioExaminable.Examinable ⟨.libros, false, false⟩ = true := by decide
example : ¬ MedioExaminable.Examinable ⟨.programas, false, true⟩ := by decide
example : MedioExaminable.Examinable ⟨.programas, true, false⟩ = true := by decide
example : ¬ MedioExaminable.Examinable ⟨.correspondencia, true, false⟩ := by decide
example : MedioExaminable.Examinable ⟨.correspondencia, false, true⟩ = true := by decide
example : MedioExaminable.Examinable ⟨.basesDeDatosInformatizadas, false, false⟩ = true := by decide

/-- [LGT 142.1] La correspondencia sin transcendencia tributaria queda fuera del examen. -/
theorem correspondencia_sin_trascendencia_no_se_examina :
    ¬ MedioExaminable.Examinable ⟨.correspondencia, true, false⟩ := by decide

/-- [LGT 142.1] Los libros de contabilidad se examinan sin la condición que pesa sobre los
programas informáticos. -/
theorem libros_sin_condicion (b1 b2 : Bool) :
    MedioExaminable.Examinable ⟨.libros, b1, b2⟩ = true := by
  cases b1 <;> cases b2 <;> decide

/-- [LGT 142.2] Lugares a los que pueden entrar los funcionarios que desarrollan funciones de
inspección. -/
inductive LugarDeAcceso where
  | finca
  | localDeNegocio
  | establecimiento
  | domicilioConstitucionalmenteProtegido
  deriving Repr, DecidableEq

/-- [LGT 142.2] Título que habilita la entrada en cada lugar. -/
inductive Habilitacion where
  | consentimientoDelObligado
  | acuerdoDeEntrada
  | autorizacionJudicial
  deriving Repr, DecidableEq

/-- [LGT 142.2] La entrada precisa acuerdo de entrada de la autoridad administrativa, salvo que el
obligado o la persona bajo cuya custodia se encontraren los lugares consientan; en el domicilio
constitucionalmente protegido se aplica el art. 113, de modo que sin consentimiento hace falta
autorización judicial. -/
def habilitacionDeEntrada (l : LugarDeAcceso) (consentimiento : Bool) : Habilitacion :=
  if consentimiento then .consentimientoDelObligado
  else match l with
    | .domicilioConstitucionalmenteProtegido => .autorizacionJudicial
    | _ => .acuerdoDeEntrada

/-- [LGT 142.2] La solicitud de autorización judicial para entrar en el domicilio constitucionalmente
protegido debe incorporar el acuerdo de entrada. -/
def Habilitacion.IncorporaAcuerdoDeEntrada : Habilitacion → Bool
  | .autorizacionJudicial => true
  | _ => false

example : habilitacionDeEntrada .localDeNegocio false = .acuerdoDeEntrada := by decide
example : habilitacionDeEntrada .localDeNegocio true = .consentimientoDelObligado := by decide
example : habilitacionDeEntrada .domicilioConstitucionalmenteProtegido false =
    .autorizacionJudicial := by decide
example : habilitacionDeEntrada .domicilioConstitucionalmenteProtegido true =
    .consentimientoDelObligado := by decide

/-- [LGT 142.2] El consentimiento del obligado sustituye al acuerdo de entrada en los locales de
negocio. -/
theorem consentimiento_sustituye_al_acuerdo :
    habilitacionDeEntrada .localDeNegocio true ≠ habilitacionDeEntrada .localDeNegocio false := by
  decide

/-- [LGT 142.2] En el domicilio constitucionalmente protegido, sin consentimiento no basta el
acuerdo de entrada: hace falta autorización judicial. -/
theorem domicilio_protegido_exige_autorizacion_judicial :
    habilitacionDeEntrada .domicilioConstitucionalmenteProtegido false = .autorizacionJudicial ∧
      habilitacionDeEntrada .localDeNegocio false = .acuerdoDeEntrada := by decide

/-- [LGT 142.2] La autorización judicial incorpora el acuerdo de entrada; el consentimiento y el
acuerdo de entrada no lo necesitan incorporado. -/
theorem la_autorizacion_judicial_incorpora_el_acuerdo :
    (habilitacionDeEntrada .domicilioConstitucionalmenteProtegido false).IncorporaAcuerdoDeEntrada =
        true ∧
      (habilitacionDeEntrada .localDeNegocio false).IncorporaAcuerdoDeEntrada = false := by decide

/-- [LGT 142.3] Requerimiento de la inspección: el obligado debe personarse y aportar la
documentación; la comparecencia personal solo cabe excepcionalmente y de forma motivada, cuando la
naturaleza de las actuaciones lo exija. -/
structure Requerimiento where
  /-- El requerimiento señala lugar, día y hora y pide la documentación. -/
  senalaLugarDiaYHora : Bool := true
  /-- El requerimiento exige la comparecencia personal del obligado. -/
  comparecenciaPersonal : Bool := false
  /-- La comparecencia personal está motivada en el requerimiento. -/
  motivada : Bool := false
  /-- La naturaleza de las actuaciones por realizar exige la comparecencia personal. -/
  laNaturalezaLoExige : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 142.3] Obligaciones que el requerimiento de la inspección impone al obligado tributario. -/
inductive ObligacionDelRequerimiento where
  /-- Personarse, por sí o por medio de representante, en el lugar, día y hora señalados. -/
  | personarseEnElLugarDiaYHora
  /-- Aportar la documentación y demás elementos solicitados. -/
  | aportarLaDocumentacionSolicitada
  /-- Tener a disposición de la inspección la documentación y demás elementos solicitados. -/
  | tenerADisposicionLaDocumentacion
  deriving Repr, DecidableEq

/-- [LGT 142.3] Obligaciones que genera el requerimiento de la inspección. -/
def obligacionesDelRequerimiento : List ObligacionDelRequerimiento :=
  [.personarseEnElLugarDiaYHora, .aportarLaDocumentacionSolicitada, .tenerADisposicionLaDocumentacion]

/-- [LGT 142.3] La comparecencia personal solo procede cuando es excepcional, motivada y la exige la
naturaleza de las actuaciones. -/
def Requerimiento.ComparecenciaPersonalProcede (r : Requerimiento) : Bool :=
  r.comparecenciaPersonal && r.motivada && r.laNaturalezaLoExige

example : Requerimiento.ComparecenciaPersonalProcede
    ⟨true, true, true, true⟩ = true := by decide
example : ¬ Requerimiento.ComparecenciaPersonalProcede
    ⟨true, true, false, true⟩ := by decide
/-- [LGT 142.3] Un requerimiento que no exige la comparecencia personal no plantea la excepción
motivada del apartado 3. -/
example : Requerimiento.ComparecenciaPersonalProcede ⟨true, false, false, false⟩ = false := by
  decide

example : obligacionesDelRequerimiento.length = 3 := by decide
example : ObligacionDelRequerimiento.aportarLaDocumentacionSolicitada ∈
    obligacionesDelRequerimiento := by decide

/-- [LGT 142.3] El requerimiento obliga a personarse y a aportar o tener a disposición la
documentación: tres obligaciones que el modelo enumera. -/
theorem el_requerimiento_impone_tres_obligaciones :
    obligacionesDelRequerimiento =
      [.personarseEnElLugarDiaYHora, .aportarLaDocumentacionSolicitada,
        .tenerADisposicionLaDocumentacion] := by rfl

/-- [LGT 142.3] Una comparecencia personal no motivada no procede aunque la naturaleza de las
actuaciones la exija. -/
theorem comparecencia_personal_exige_motivacion :
    ¬ Requerimiento.ComparecenciaPersonalProcede ⟨true, true, false, true⟩ := by decide

/-- [LGT 142.4] Los funcionarios que desempeñan funciones de inspección son agentes de la autoridad y
deben acreditar su condición, si son requeridos para ello, fuera de las oficinas públicas. -/
def debeAcreditarse (fueraDeLasOficinas : Bool) (requeridoParaEllo : Bool) : Bool :=
  fueraDeLasOficinas && requeridoParaEllo

example : debeAcreditarse true true = true := by decide
example : ¬ debeAcreditarse false true := by decide
example : ¬ debeAcreditarse true false := by decide

/-- [LGT 142.4] Dentro de las oficinas públicas no hay deber de acreditarse, aunque se pida. -/
theorem dentro_de_las_oficinas_no_hay_acreditacion (requerido : Bool) :
    debeAcreditarse false requerido = false := by
  cases requerido <;> decide

/-! ## Arts. 143 y 144. Documentación y valor probatorio -/

/-- [LGT 143.1] Documentos en que se documentan las actuaciones de la inspección: comunicaciones,
diligencias, informes y actas. -/
inductive DocumentoDeInspeccion where
  | comunicacion
  | diligencia
  | informe
  | acta
  deriving Repr, DecidableEq

/-- [LGT 144.1] Las actas son documentos públicos; las comunicaciones, diligencias e informes que
enumera el art. 143.1 no reciben ese carácter en el capítulo. -/
def DocumentoDeInspeccion.EsDocumentoPublico : DocumentoDeInspeccion → Bool
  | .acta => true
  | _ => false

/-- [LGT 143.2] El acta recoge el resultado de las actuaciones inspectoras de comprobación e
investigación, proponiendo la regularización que estime procedente o declarando correcta la situación
tributaria del obligado. -/
structure Acta where
  /-- Propone una regularización. -/
  proponeRegularizacion : Bool := true
  /-- Declara correcta la situación tributaria del obligado. -/
  declaraCorrecta : Bool := false
  /-- Se ha acreditado lo contrario de los hechos que motivan su formalización (art. 144.1). -/
  acreditadoLoContrario : Bool := false
  /-- El obligado aceptó los hechos en el acta (art. 144.2). -/
  hechosAceptados : Bool := false
  /-- Se ha probado un error de hecho en los hechos aceptados (art. 144.2). -/
  pruebaDeErrorDeHecho : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 143.2] Un acta ha de proponer la regularización o declarar correcta la situación, y no las
dos cosas a la vez. -/
def Acta.ProponeODedlara (a : Acta) : Bool :=
  a.proponeRegularizacion != a.declaraCorrecta

/-- [LGT 144.1] El acta hace prueba de los hechos que motivan su formalización, salvo que se acredite
lo contrario. -/
def Acta.HacePrueba (a : Acta) : Bool :=
  !a.acreditadoLoContrario

/-- [LGT 144.2] Los hechos aceptados en el acta se presumen ciertos y solo pueden rectificarse
mediante prueba de haber incurrido en error de hecho. -/
def Acta.HechosRectificables (a : Acta) : Bool :=
  !a.hechosAceptados || a.pruebaDeErrorDeHecho

example : DocumentoDeInspeccion.EsDocumentoPublico .acta = true := by decide
example : ¬ DocumentoDeInspeccion.EsDocumentoPublico .diligencia := by decide
example : Acta.ProponeODedlara ⟨true, false, false, false, false⟩ = true := by decide
example : ¬ Acta.ProponeODedlara ⟨true, true, false, false, false⟩ := by decide
example : ¬ Acta.ProponeODedlara ⟨false, false, false, false, false⟩ := by decide
example : Acta.HacePrueba ⟨true, false, true, false, false⟩ = false := by decide

/-- [LGT 144.1] El acta hace prueba mientras no se acredite lo contrario: es documento público. -/
theorem acta_hace_prueba_salvo_prueba_en_contrario (a : Acta)
    (h : a.acreditadoLoContrario = false) : a.HacePrueba = true := by
  simp [Acta.HacePrueba, h]

/-- [LGT 144.1] La diligencia no es documento público y no hace prueba por sí sola. -/
theorem diligencia_no_es_documento_publico :
    DocumentoDeInspeccion.EsDocumentoPublico .diligencia = false := by decide

/-- [LGT 144.2] Los hechos aceptados no se rectifican con la prueba en contrario del apartado 1: hace
falta probar el error de hecho. -/
theorem hechos_aceptados_exigen_prueba_de_error_de_hecho :
    ¬ Acta.HechosRectificables ⟨true, false, true, true, false⟩ := by decide

/-- [LGT 144.2] Sin aceptación de los hechos no hay presunción que levantar: el acta se rige por la
prueba en contrario del apartado 1. -/
theorem hechos_no_aceptados_se_rectifican_sin_error_de_hecho :
    Acta.HechosRectificables ⟨true, false, false, false, false⟩ = true := by decide

/-- [LGT 144.2] Aceptados los hechos, la prueba de error de hecho los hace rectificables. -/
theorem error_de_hecho_levanta_la_presuncion :
    Acta.HechosRectificables ⟨true, false, false, true, true⟩ = true := by decide

/-! ## Art. 145. Objeto del procedimiento -/

/-- [LGT 145.1] Objeto del procedimiento de inspección: comprobar e investigar el adecuado
cumplimiento de las obligaciones tributarias, regularizando en su caso la situación del obligado. -/
structure ObjetoDelProcedimiento where
  comprueba : Bool := true
  investiga : Bool := true
  /-- Número de liquidaciones practicadas en el procedimiento. -/
  liquidaciones : Nat := 1
  deriving Repr, DecidableEq

/-- [LGT 145.1] La regularización se practica mediante una o varias liquidaciones; sin ninguna no hay
regularización. -/
def ObjetoDelProcedimiento.Regulariza (o : ObjetoDelProcedimiento) : Bool :=
  0 < o.liquidaciones

/-- [LGT 145.2] La comprobación tiene por objeto los actos, elementos y valoraciones consignados por
los obligados en sus declaraciones. -/
def ObjetoDelProcedimiento.CompruebaDeclaraciones (o : ObjetoDelProcedimiento) : Bool :=
  o.comprueba

/-- [LGT 145.3] La investigación tiene por objeto descubrir hechos con relevancia tributaria no
declarados o declarados incorrectamente. -/
def ObjetoDelProcedimiento.InvestigaHechos (o : ObjetoDelProcedimiento) : Bool :=
  o.investiga

example : ObjetoDelProcedimiento.Regulariza ⟨true, true, 1⟩ = true := by decide
example : ObjetoDelProcedimiento.Regulariza ⟨true, true, 3⟩ = true := by decide
example : ¬ ObjetoDelProcedimiento.Regulariza ⟨true, true, 0⟩ := by decide

/-- [LGT 145.1] Un procedimiento sin liquidación no regulariza la situación del obligado, aunque
haya comprobado e investigado. -/
theorem sin_liquidacion_no_hay_regularizacion :
    ¬ ObjetoDelProcedimiento.Regulariza ⟨true, true, 0⟩ := by decide

/-- [LGT 145.1] Basta una liquidación, y caben varias. -/
theorem una_o_varias_liquidaciones :
    ObjetoDelProcedimiento.Regulariza ⟨true, true, 1⟩ = true ∧
      ObjetoDelProcedimiento.Regulariza ⟨true, true, 2⟩ = true := by decide

/-! ## Art. 146. Medidas cautelares -/

/-- [LGT 146.1] Medidas cautelares que pueden adoptarse en el procedimiento de inspección. -/
inductive MedidaCautelar where
  | precinto
  | deposito
  | incautacion
  deriving Repr, DecidableEq

/-- [LGT 146.1] Objetos sobre los que pueden recaer las medidas cautelares. -/
inductive ObjetoDeLaMedida where
  /-- Mercancías o productos sometidos a gravamen. -/
  | mercanciasYProductos
  /-- Libros, registros y documentos. -/
  | librosRegistrosYDocumentos
  /-- Archivos. -/
  | archivos
  /-- Locales. -/
  | locales
  /-- Equipos electrónicos de tratamiento de datos. -/
  | equiposElectronicos
  deriving Repr, DecidableEq

/-- [LGT 146.1] Alcanzables por una medida cautelar: las mercancías y productos sometidos a gravamen
y los libros, registros, documentos, archivos, locales o equipos electrónicos que puedan contener la
información de que se trate. -/
def alcanzablePorLaMedida : ObjetoDeLaMedida → Bool
  | .mercanciasYProductos => true
  | .librosRegistrosYDocumentos => true
  | .archivos => true
  | .locales => true
  | .equiposElectronicos => true

/-- [LGT 146.1] [LGT 146.2] [LGT 146.3] Acuerdo de adopción de una medida cautelar, con los
requisitos que el artículo le impone: motivación, proporcionalidad, limitación temporal, ausencia de
perjuicio de difícil o imposible reparación y ratificación por el órgano competente para liquidar en
el plazo de quince días. -/
structure AcuerdoCautelar where
  medida : MedidaCautelar := .precinto
  motivado : Bool := true
  proporcionado : Bool := true
  limitadoTemporalmente : Bool := true
  /-- La medida puede producir un perjuicio de difícil o imposible reparación. -/
  perjuicioDeDificilReparacion : Bool := false
  ratificado : Bool := true
  /-- Días transcurridos desde la adopción hasta la ratificación. -/
  diasHastaLaRatificacion : Nat := 15
  /-- Han desaparecido las circunstancias que motivaron la medida. -/
  circunstanciasDesaparecidas : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 146.1] [LGT 146.2] [LGT 146.3] La medida es admisible si está motivada, es proporcionada y
limitada temporalmente, no causa perjuicio de difícil o imposible reparación, y se ratifica por el
órgano competente para liquidar en los quince días siguientes a su adopción. -/
def AcuerdoCautelar.Admisible (a : AcuerdoCautelar) : Prop :=
  a.motivado = true ∧ a.proporcionado = true ∧ a.limitadoTemporalmente = true ∧
    a.perjuicioDeDificilReparacion = false ∧ a.ratificado = true ∧
      a.diasHastaLaRatificacion ≤ 15

instance (a : AcuerdoCautelar) : Decidable a.Admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 146.3] La medida se levanta si desaparecen las circunstancias que la motivaron. -/
def AcuerdoCautelar.DebeLevantarse (a : AcuerdoCautelar) : Prop :=
  a.circunstanciasDesaparecidas = true

instance (a : AcuerdoCautelar) : Decidable a.DebeLevantarse :=
  inferInstanceAs (Decidable (_ = _))

example : AcuerdoCautelar.Admisible ⟨.precinto, true, true, true, false, true, 15, false⟩ := by
  decide
example : ¬ AcuerdoCautelar.Admisible ⟨.precinto, true, true, true, false, true, 16, false⟩ := by
  decide
example : ¬ AcuerdoCautelar.Admisible ⟨.precinto, false, true, true, false, true, 3, false⟩ := by
  decide
example : ¬ AcuerdoCautelar.Admisible ⟨.deposito, true, true, true, true, true, 3, false⟩ := by
  decide
example : alcanzablePorLaMedida .equiposElectronicos = true := by decide
example : AcuerdoCautelar.DebeLevantarse ⟨.precinto, true, true, true, false, true, 3, true⟩ := by
  decide
example : ¬ AcuerdoCautelar.DebeLevantarse ⟨.precinto, true, true, true, false, true, 3, false⟩ := by
  decide

/-- [LGT 146.3] Una medida no ratificada en quince días no es admisible. -/
theorem medida_no_ratificada_en_plazo (a : AcuerdoCautelar) (h : 15 < a.diasHastaLaRatificacion) :
    ¬ a.Admisible := by
  unfold AcuerdoCautelar.Admisible
  rintro ⟨-, -, -, -, -, hle⟩
  exact absurd hle (Nat.not_le.mpr h)

/-- [LGT 146.1] Las medidas cautelares pueden recaer sobre cualquiera de los objetos que enumera el
apartado 1, incluidos los equipos electrónicos de tratamiento de datos. -/
theorem la_medida_alcanza_los_equipos_electronicos :
    alcanzablePorLaMedida .equiposElectronicos = true := by decide

/-- [LGT 146.2] La medida que produce un perjuicio de difícil o imposible reparación no puede
adoptarse, aunque esté motivada y ratificada en plazo. -/
theorem medida_con_perjuicio_irreparable (a : AcuerdoCautelar)
    (h : a.perjuicioDeDificilReparacion = true) : ¬ a.Admisible := by
  unfold AcuerdoCautelar.Admisible
  rintro ⟨-, -, -, hperj, -, -⟩
  rw [h] at hperj
  exact Bool.noConfusion hperj

/-- [LGT 146.1] Sin motivación no hay medida cautelar admisible. -/
theorem medida_sin_motivacion (a : AcuerdoCautelar) (h : a.motivado = false) : ¬ a.Admisible := by
  unfold AcuerdoCautelar.Admisible
  rintro ⟨hmot, -, -, -, -, -⟩
  rw [h] at hmot
  exact Bool.noConfusion hmot

/-! ## Art. 147. Iniciación -/

/-- [LGT 147.1] Formas de iniciación del procedimiento de inspección: de oficio o a petición del
obligado tributario en los términos del art. 149. -/
inductive FormaDeInicio where
  | deOficio
  | aPeticionDelObligado
  deriving Repr, DecidableEq

/-- [LGT 147.1] La iniciación a petición del obligado se somete al art. 149; la de oficio, no. -/
def FormaDeInicio.Remision : FormaDeInicio → List Nat
  | .aPeticionDelObligado => [149]
  | .deOficio => []

example : FormaDeInicio.aPeticionDelObligado.Remision = [149] := by decide
example : FormaDeInicio.deOficio.Remision = [] := by decide

/-- [LGT 147.2] Al inicio de las actuaciones el obligado debe ser informado de su naturaleza y
alcance y de sus derechos y obligaciones en el curso de las actuaciones. -/
structure InformacionInicial where
  informaNaturaleza : Bool := true
  informaAlcance : Bool := true
  informaDerechos : Bool := true
  informaObligaciones : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 147.2] La información inicial es completa si alcanza a la naturaleza y al alcance de las
actuaciones y a los derechos y obligaciones del obligado. -/
def InformacionInicial.Completa (i : InformacionInicial) : Prop :=
  i.informaNaturaleza = true ∧ i.informaAlcance = true ∧ i.informaDerechos = true ∧
    i.informaObligaciones = true

instance (i : InformacionInicial) : Decidable i.Completa :=
  inferInstanceAs (Decidable (_ ∧ _))

example : InformacionInicial.Completa ⟨true, true, true, true⟩ := by decide
example : ¬ InformacionInicial.Completa ⟨true, false, true, true⟩ := by decide
example : ¬ InformacionInicial.Completa ⟨true, true, false, true⟩ := by decide

/-- [LGT 147.2] No informar del alcance al inicio incumple el deber de información, aunque se informe
de todo lo demás. -/
theorem sin_informacion_del_alcance (i : InformacionInicial) (h : i.informaAlcance = false) :
    ¬ i.Completa := by
  unfold InformacionInicial.Completa
  rintro ⟨-, halc, -, -⟩
  rw [h] at halc
  exact Bool.noConfusion halc

/-! ## Art. 148. Alcance de las actuaciones -/

/-- [LGT 148.1] Las actuaciones del procedimiento de inspección tienen carácter general o parcial. -/
inductive Alcance where
  | general
  | parcial
  deriving Repr, DecidableEq

/-- [LGT 148.2] Son parciales las actuaciones que no afectan a la totalidad de los elementos de la
obligación tributaria en el período comprobado y las que se señalen reglamentariamente; en otro caso
son generales. -/
def alcanceDe (elementosComprobados totalDeElementos : Nat) (supuestoReglamentarioParcial : Bool) :
    Alcance :=
  if supuestoReglamentarioParcial || elementosComprobados < totalDeElementos then .parcial
  else .general

example : alcanceDe 5 5 false = .general := by decide
example : alcanceDe 4 5 false = .parcial := by decide
example : alcanceDe 5 5 true = .parcial := by decide

/-- [LGT 148.2] Comprobar todos los elementos del período sin supuesto reglamentario da alcance
general. -/
theorem alcance_general_si_todos_los_elementos :
    alcanceDe 7 7 false = .general := by decide

/-- [LGT 148.2] Un supuesto reglamentario de alcance parcial convierte en parcial la comprobación de
todos los elementos. -/
theorem supuesto_reglamentario_hace_parcial :
    alcanceDe 7 7 true = .parcial := by decide

/-- [LGT 148.2] Si faltan elementos por comprobar, el alcance es parcial sea cual sea el supuesto
reglamentario. -/
theorem menos_elementos_es_parcial (supuesto : Bool) :
    alcanceDe 2 3 supuesto = .parcial := by
  cases supuesto <;> decide

/-- [LGT 148.3] Tras una liquidación provisional, el objeto de las actuaciones no puede regularizarse
de nuevo en un procedimiento posterior salvo que concurra alguna circunstancia del art. 101.4.a) y
exclusivamente en relación con los elementos afectados por ellas. -/
def regularizableDeNuevo (liquidacionProvisional circunstanciaDel101_4a elementoAfectado : Bool) :
    Bool :=
  !liquidacionProvisional || (circunstanciaDel101_4a && elementoAfectado)

example : regularizableDeNuevo true false true = false := by decide
example : regularizableDeNuevo true true true = true := by decide
example : regularizableDeNuevo true true false = false := by decide
example : regularizableDeNuevo false false false = true := by decide

/-- [LGT 148.3] Con liquidación provisional y sin circunstancia del art. 101.4.a) no cabe regularizar
otra vez. -/
theorem liquidacion_provisional_cierra_la_regularizacion :
    regularizableDeNuevo true false true = false := by decide

/-- [LGT 148.3] La excepción alcanza solo a los elementos afectados por la circunstancia. -/
theorem la_excepcion_solo_alcanza_a_los_elementos_afectados :
    regularizableDeNuevo true true false = false := by decide

/-! ## Art. 149. Solicitud de inspección de carácter general -/

/-- [LGT 149.1] [LGT 149.2] Solicitud del obligado de que las actuaciones en curso tengan carácter
general, con los días transcurridos desde la notificación del inicio de las actuaciones parciales. -/
structure SolicitudDeAlcanceGeneral where
  /-- Días transcurridos desde la notificación del inicio de las actuaciones de carácter parcial. -/
  diasDesdeLaNotificacion : Nat := 0
  /-- Las actuaciones en curso continúan mientras se tramita la solicitud (art. 149.1). -/
  actuacionesEnCurso : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 149.2] El obligado debe formular la solicitud en el plazo de quince días desde la
notificación del inicio de las actuaciones de carácter parcial. -/
def SolicitudDeAlcanceGeneral.EnPlazo (s : SolicitudDeAlcanceGeneral) : Prop :=
  s.diasDesdeLaNotificacion ≤ 15

instance (s : SolicitudDeAlcanceGeneral) : Decidable s.EnPlazo :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [LGT 149.3] Plazo de seis meses, desde la solicitud, para ampliar el alcance de las actuaciones o
iniciar la inspección de carácter general. -/
def plazoParaAmpliarElAlcanceEnMeses : Nat := 6

/-- [LGT 149.3] El incumplimiento del plazo de seis meses determina que las actuaciones inspectoras de
carácter parcial no interrumpan el plazo de prescripción para comprobar e investigar el mismo tributo
y período con carácter general. -/
def interrumpeLaPrescripcionConCaracterGeneral (ampliadaEnPlazo : Bool) : Bool :=
  ampliadaEnPlazo

/-- [LGT 149.1] La solicitud no interrumpe las actuaciones en curso. -/
example : (SolicitudDeAlcanceGeneral.mk 15 true).actuacionesEnCurso = true := by decide
example : SolicitudDeAlcanceGeneral.EnPlazo ⟨15, true⟩ := by decide
example : ¬ SolicitudDeAlcanceGeneral.EnPlazo ⟨16, true⟩ := by decide
example : SolicitudDeAlcanceGeneral.EnPlazo ⟨0, false⟩ := by decide

/-- [LGT 149.2] La solicitud presentada a los dieciséis días es extemporánea. -/
theorem solicitud_a_los_dieciseis_dias_fuera_de_plazo :
    ¬ SolicitudDeAlcanceGeneral.EnPlazo ⟨16, true⟩ := by decide

/-- [LGT 149.2] En el día quince la solicitud está en plazo. -/
theorem solicitud_a_los_quince_dias_en_plazo :
    SolicitudDeAlcanceGeneral.EnPlazo ⟨15, true⟩ := by decide

/-- [LGT 149.3] Sin ampliación en el plazo de seis meses, las actuaciones parciales no interrumpen la
prescripción para comprobar con carácter general. -/
theorem incumplimiento_de_la_ampliacion (ampliadaEnPlazo : Bool) :
    interrumpeLaPrescripcionConCaracterGeneral ampliadaEnPlazo = false ↔ ampliadaEnPlazo = false := by
  cases ampliadaEnPlazo <;> decide

/-- [LGT 149.3] El plazo para ampliar el alcance es de seis meses. -/
theorem el_plazo_de_ampliacion_es_de_seis_meses : plazoParaAmpliarElAlcanceEnMeses = 6 := by decide

/-! ## Art. 150. Plazo de las actuaciones inspectoras -/

/-- [LGT 150.1.b)] Circunstancias que elevan el plazo del procedimiento inspector de dieciocho a
veintisiete meses. -/
inductive CircunstanciaDelPlazo27 where
  /-- Número 1.º: la cifra anual de negocios es igual o superior a la requerida para auditar las
  cuentas. -/
  | cifraAnualDeNegocios
  /-- Número 2.º: el obligado está integrado en un grupo sometido al régimen de consolidación fiscal
  o al régimen especial de grupo de entidades. -/
  | grupoDeConsolidacionFiscal
  /-- Número 2.º, segunda modalidad: régimen especial de grupo de entidades. -/
  | regimenEspecialDeGrupoDeEntidades
  /-- Número 3.º: el objeto del procedimiento es la comprobación o investigación del Impuesto
  Complementario. -/
  | impuestoComplementario
  deriving Repr, DecidableEq

/-- [LGT 150.1] Plazo general de las actuaciones del procedimiento de inspección. -/
def plazoGeneralEnMeses : Nat := 18

/-- [LGT 150.1.b)] Plazo aplicable cuando concurre alguna de las circunstancias de la letra b). -/
def plazoDeVeintisieteMeses : Nat := 27

/-- [LGT 150.1.b)] Datos del obligado de los que depende el plazo: la cifra anual de negocios frente
al umbral de auditoría de cuentas —que fija la ley mercantil, no la LGT—, la integración en un grupo
de consolidación fiscal o en el régimen especial de grupo de entidades y el objeto del
procedimiento. -/
structure DatosDelObligado where
  cifraAnualDeNegocios : Centimos := 0
  /-- Cifra anual de negocios requerida para auditar las cuentas; `none` si el obligado no está
  sujeto a auditoría por cifra de negocios. -/
  umbralDeAuditoriaDeCuentas : Option Centimos := none
  integradoEnGrupoDeConsolidacion : Bool := false
  regimenEspecialDeGrupoDeEntidades : Bool := false
  /-- El grupo o régimen en que está integrado está siendo objeto de comprobación inspectora. -/
  grupoObjetoDeComprobacion : Bool := false
  objetoEsElImpuestoComplementario : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 150.1.b).1.º] Concurre la circunstancia de la cifra anual de negocios cuando es igual o
superior a la requerida para auditar las cuentas. -/
def DatosDelObligado.ConcurrePorCifra (o : DatosDelObligado) : Bool :=
  match o.umbralDeAuditoriaDeCuentas with
  | some umbral => umbral ≤ o.cifraAnualDeNegocios
  | none => false

/-- [LGT 150.1.b).2.º] Concurre la circunstancia del grupo cuando el obligado está integrado en un
grupo sometido a consolidación fiscal o en el régimen especial de grupo de entidades que está siendo
objeto de comprobación inspectora, según el criterio `grupoObjetoDeComprobacion`. -/
def DatosDelObligado.ConcurrePorGrupo (o : DatosDelObligado) (c : Criterios := {}) : Bool :=
  let comprobado := !c.grupoObjetoDeComprobacion || o.grupoObjetoDeComprobacion
  (o.integradoEnGrupoDeConsolidacion && comprobado) ||
    (o.regimenEspecialDeGrupoDeEntidades && comprobado)

/-- [LGT 150.1.b)] Concurre alguna de las circunstancias de la letra b) del apartado 1. -/
def DatosDelObligado.Concurre27 (o : DatosDelObligado) (c : Criterios := {}) : Bool :=
  o.ConcurrePorCifra || o.ConcurrePorGrupo c || o.objetoEsElImpuestoComplementario

/-- [LGT 150.1] Plazo de las actuaciones: veintisiete meses si concurre alguna circunstancia de la
letra b) del apartado 1 y dieciocho en otro caso. -/
def plazoEnMeses (o : DatosDelObligado) (c : Criterios := {}) : Nat :=
  if o.Concurre27 c then plazoDeVeintisieteMeses else plazoGeneralEnMeses

/-- Obligado con una cifra anual de negocios de 5.700.000 € y un umbral de auditoría de la misma
cuantía. -/
def obligadoEnElUmbral : DatosDelObligado :=
  { cifraAnualDeNegocios := euros 5700000, umbralDeAuditoriaDeCuentas := some (euros 5700000) }

/-- Obligado con un céntimo menos que el umbral de auditoría. -/
def obligadoBajoElUmbral : DatosDelObligado :=
  { cifraAnualDeNegocios := euros 5700000 - 1, umbralDeAuditoriaDeCuentas := some (euros 5700000) }

/-- Sociedad integrada en un grupo de consolidación fiscal que no está siendo objeto de comprobación
inspectora. -/
def obligadoDeGrupoNoComprobado : DatosDelObligado :=
  { integradoEnGrupoDeConsolidacion := true, grupoObjetoDeComprobacion := false }

/-- Sociedad integrada en un grupo de consolidación fiscal que sí está siendo objeto de comprobación
inspectora. -/
def obligadoDeGrupoComprobado : DatosDelObligado where
  integradoEnGrupoDeConsolidacion := true
  grupoObjetoDeComprobacion := true

/-- Sociedad acogida al régimen especial de grupo de entidades que está siendo objeto de
comprobación inspectora. -/
def obligadoDeRegimenEspecialComprobado : DatosDelObligado where
  regimenEspecialDeGrupoDeEntidades := true
  grupoObjetoDeComprobacion := true

example : plazoEnMeses obligadoEnElUmbral = 27 := by decide
example : plazoEnMeses obligadoBajoElUmbral = 18 := by decide
example : plazoEnMeses {} = 18 := by decide
example : plazoEnMeses { objetoEsElImpuestoComplementario := true } = 27 := by decide
example : plazoEnMeses obligadoDeGrupoNoComprobado = 18 := by decide
example : plazoEnMeses obligadoDeGrupoNoComprobado { grupoObjetoDeComprobacion := false } = 27 := by
  decide
example : plazoEnMeses obligadoDeGrupoComprobado = 27 := by decide
example : plazoEnMeses obligadoDeRegimenEspecialComprobado = 27 := by decide
example : plazoEnMeses { cifraAnualDeNegocios := euros 100000 } = 18 := by decide

/-- [LGT 150.1.a)] Sin ninguna circunstancia de la letra b) el plazo es de dieciocho meses. -/
theorem plazo_general_de_dieciocho_meses : plazoEnMeses {} = 18 := by decide

/-- [LGT 150.1.b).1.º] La cifra anual de negocios igual al umbral de auditoría ya da veintisiete
meses, porque el texto dice «igual o superior». -/
theorem cifra_igual_al_umbral_da_veintisiete_meses : plazoEnMeses obligadoEnElUmbral = 27 := by decide

/-- [LGT 150.1.b).1.º] Un céntimo por debajo del umbral vuelve al plazo de dieciocho meses. -/
theorem cifra_por_debajo_del_umbral_da_dieciocho_meses :
    plazoEnMeses obligadoBajoElUmbral = 18 := by decide

/-- [LGT 150.1.b)] El plazo del procedimiento solo puede ser de dieciocho o de veintisiete meses, sea
cual sea el obligado y la lectura del criterio del grupo. -/
theorem plazo_de_18_o_27 (o : DatosDelObligado) (c : Criterios) :
    plazoEnMeses o c = 18 ∨ plazoEnMeses o c = 27 := by
  unfold plazoEnMeses plazoDeVeintisieteMeses plazoGeneralEnMeses
  split <;> simp

/-- [LGT 150.1.b).2.º] La lectura del criterio del grupo cambia el plazo: la sociedad integrada en un
grupo que no se comprueba tiene dieciocho meses con la lectura adoptada y veintisiete con la otra. -/
theorem la_lectura_del_grupo_cambia_el_plazo :
    plazoEnMeses obligadoDeGrupoNoComprobado = 18 ∧
      plazoEnMeses obligadoDeGrupoNoComprobado { grupoObjetoDeComprobacion := false } = 27 := by
  decide

/-- [LGT 150.1] Varias personas o entidades vinculadas con procedimientos de inspección simultáneos. -/
structure Vinculadas where
  obligados : List DatosDelObligado := []
  deriving Repr, DecidableEq

/-- [LGT 150.1] Cuando se realizan actuaciones con diversas personas o entidades vinculadas, la
concurrencia de las circunstancias de la letra b) en cualquiera de ellas determina la aplicación del
plazo de veintisiete meses a los procedimientos seguidos con todas. -/
def plazoDeLasVinculadas (v : Vinculadas) (c : Criterios := {}) : Nat :=
  if v.obligados.any (fun o => o.Concurre27 c) then plazoDeVeintisieteMeses else plazoGeneralEnMeses

example : plazoDeLasVinculadas ⟨[]⟩ = 18 := by decide
example : plazoDeLasVinculadas ⟨[{}, {}]⟩ = 18 := by decide
example : plazoDeLasVinculadas ⟨[{}, { objetoEsElImpuestoComplementario := true }]⟩ = 27 := by decide

/-- [LGT 150.1] La circunstancia que concurre en uno solo de los vinculados extiende el plazo de
veintisiete meses a todos los procedimientos. -/
theorem la_circunstancia_de_uno_extiende_el_plazo_a_todos :
    plazoDeLasVinculadas ⟨[{}, { objetoEsElImpuestoComplementario := true }]⟩ = 27 := by decide

/-- [LGT 150.1] Sin circunstancias en ninguno de los vinculados, todos tienen dieciocho meses. -/
theorem vinculados_sin_circunstancias :
    plazoDeLasVinculadas ⟨[{}, {}]⟩ = 18 := by decide

/-- [LGT 150.2] Cómputo del plazo: desde la notificación del inicio hasta que se notifique o se
entienda notificado el acto administrativo resultante. -/
structure ComputoDelPlazo where
  /-- El plazo se cuenta desde la notificación al obligado del inicio del procedimiento. -/
  desdeLaNotificacionDelInicio : Bool := true
  /-- Se ha intentado la notificación con el texto íntegro de la resolución. -/
  intentoDeNotificacionConTextoIntegro : Bool := true
  /-- Se ha notificado efectivamente el acto que pone fin al procedimiento. -/
  actoNotificado : Bool := false
  /-- El plazo se ha desagregado por la suspensión parcial del apartado 3. -/
  desagregado : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 150.2] Basta acreditar un intento de notificación que contenga el texto íntegro de la
resolución para entender cumplida la obligación de notificar. -/
def ComputoDelPlazo.NotificacionCumplida (c : ComputoDelPlazo) : Bool :=
  c.actoNotificado || c.intentoDeNotificacionConTextoIntegro

/-- [LGT 150.2] El plazo es único para todas las obligaciones tributarias y periodos que constituyan
el objeto del procedimiento, salvo el supuesto de desagregación del apartado 3. -/
def ComputoDelPlazo.PlazoUnico (c : ComputoDelPlazo) : Bool :=
  !c.desagregado

/-- [LGT 150.2] No se aplica el art. 104.2: los periodos de interrupción justificada y las dilaciones
por causa no imputable a la Administración no se descuentan del plazo. -/
def seDescuentanLasInterrupcionesJustificadas : Bool := false

/-- [LGT 150.2] En la comunicación de inicio del procedimiento inspector se informa al obligado
tributario del plazo que le resulte aplicable. -/
def seInformaDelPlazoEnLaComunicacionDeInicio : Bool := true

/-- [LGT 150.2] Una circunstancia de la letra b) apreciada durante el desarrollo de las actuaciones
lleva el plazo a veintisiete meses contados desde la notificación de la comunicación de inicio. -/
def plazoSiSeApreciaDuranteElDesarrollo (o : DatosDelObligado) (apreciadaDurante : Bool)
    (c : Criterios := {}) : Nat :=
  if apreciadaDurante && o.Concurre27 c then plazoDeVeintisieteMeses else plazoEnMeses o c

example : ComputoDelPlazo.NotificacionCumplida ⟨true, false, false, false⟩ = false := by decide
example : ComputoDelPlazo.NotificacionCumplida ⟨true, true, false, false⟩ = true := by decide
example : ComputoDelPlazo.PlazoUnico ⟨true, true, false, true⟩ = false := by decide
example : plazoSiSeApreciaDuranteElDesarrollo obligadoDeGrupoNoComprobado true
    { grupoObjetoDeComprobacion := false } = 27 := by decide
example : plazoSiSeApreciaDuranteElDesarrollo {} true = 18 := by decide

/-- [LGT 150.2] El intento de notificación con el texto íntegro cierra el cómputo aunque no haya
notificación efectiva. -/
theorem el_intento_de_notificacion_cierra_el_computo :
    ComputoDelPlazo.NotificacionCumplida ⟨true, true, false, false⟩ = true := by decide

/-- [LGT 150.2] El plazo es único para todas las obligaciones y periodos, salvo la desagregación. -/
theorem plazo_unico_salvo_desagregacion :
    ComputoDelPlazo.PlazoUnico ⟨true, true, false, false⟩ = true ∧
      ComputoDelPlazo.PlazoUnico ⟨true, true, false, true⟩ = false := by decide

/-- [LGT 150.2] Las interrupciones justificadas y las dilaciones no se descuentan del plazo. -/
theorem no_se_descuentan_las_interrupciones : seDescuentanLasInterrupcionesJustificadas = false := by
  decide

/-- [LGT 150.3] Causas de suspensión del cómputo del plazo del procedimiento inspector. -/
inductive CausaDeSuspension where
  /-- Letra a): remisión del expediente al Ministerio Fiscal o a la jurisdicción competente sin
  practicar la liquidación (art. 251). -/
  | remisionAlMinisterioFiscalOALaJurisdiccion
  /-- Letra b): comunicación de un órgano jurisdiccional que ordena la suspensión o paralización. -/
  | ordenJudicialDeSuspension
  /-- Letra c): conflicto ante las Juntas Arbitrales. -/
  | conflictoAnteLasJuntasArbitrales
  /-- Letra d): notificación de la remisión del expediente de conflicto en la aplicación de la norma
  a la Comisión consultiva. -/
  | remisionALaComisionConsultiva
  /-- Letra e): intento de notificación de la propuesta de resolución o de liquidación o del acuerdo
  por el que se ordena completar actuaciones (art. 156.3.b). -/
  | intentoDeNotificacionDeLaPropuesta
  /-- Letra f): comunicación a las Administraciones afectadas de los elementos de hecho y los
  fundamentos de derecho de la regularización. -/
  | comunicacionALasAdministracionesAfectadas
  /-- Letra g): fuerza mayor que obligue a suspender las actuaciones. -/
  | fuerzaMayor
  deriving Repr, DecidableEq

/-- [LGT 150.3] Durante la suspensión la inspección no puede realizar ninguna actuación en relación
con el procedimiento suspendido, salvo en el supuesto de la letra e). -/
def CausaDeSuspension.PermiteActuar : CausaDeSuspension → Bool
  | .intentoDeNotificacionDeLaPropuesta => true
  | _ => false

/-- [LGT 150.3] En el caso de la letra d) el plazo de suspensión no puede exceder del plazo máximo
para la emisión del informe de la Comisión consultiva. -/
def CausaDeSuspension.LimitadaPorElPlazoDelInforme : CausaDeSuspension → Bool
  | .remisionALaComisionConsultiva => true
  | _ => false

/-- [LGT 150.3] Suspensión del cómputo: causa, alcance parcial y duración en meses. -/
structure Suspension where
  causa : CausaDeSuspension := .fuerzaMayor
  /-- La causa solo afecta a determinados periodos, obligaciones tributarias o elementos. -/
  afectaASoloParte : Bool := false
  /-- Meses de duración de la suspensión. -/
  mesesDeSuspension : Nat := 0
  deriving Repr, DecidableEq

/-- [LGT 150.3] Si algún periodo, obligación o elemento no se encuentra afectado por la causa de
suspensión, el procedimiento continúa respecto de ellos y los plazos se desagregan. -/
def Suspension.Desagrega (s : Suspension) : Bool :=
  s.afectaASoloParte

/-- [LGT 150.3] La suspensión de la letra d) excede el plazo del informe cuando dura más que él. -/
def Suspension.ExcedeElPlazoDelInforme (s : Suspension) (mesesDelInforme : Nat) : Bool :=
  s.causa.LimitadaPorElPlazoDelInforme && mesesDelInforme < s.mesesDeSuspension

/-- [LGT 150.3] La suspensión se comunica al obligado a efectos informativos, salvo que con la
comunicación pudiera perjudicarse la realización de investigaciones judiciales. -/
def seComunicaLaSuspension (perjudicaInvestigacionesJudiciales : Bool) : Bool :=
  !perjudicaInvestigacionesJudiciales

/-- [LGT 150.3] Una vez finalizada la suspensión, el procedimiento continúa por el plazo que reste:
la suspensión no reinicia el cómputo. -/
def plazoTrasLaSuspension (restante : Nat) : Nat :=
  restante

example : CausaDeSuspension.fuerzaMayor.PermiteActuar = false := by decide
example : CausaDeSuspension.intentoDeNotificacionDeLaPropuesta.PermiteActuar = true := by decide
example : Suspension.Desagrega ⟨.ordenJudicialDeSuspension, true, 2⟩ = true := by decide
example : Suspension.Desagrega ⟨.fuerzaMayor, false, 2⟩ = false := by decide
example : Suspension.ExcedeElPlazoDelInforme ⟨.remisionALaComisionConsultiva, false, 5⟩ 4 = true := by
  decide
example : Suspension.ExcedeElPlazoDelInforme ⟨.remisionALaComisionConsultiva, false, 4⟩ 4 = false := by
  decide
example : Suspension.ExcedeElPlazoDelInforme ⟨.fuerzaMayor, false, 40⟩ 4 = false := by decide
example : plazoTrasLaSuspension 3 = 3 := by decide

/-- [LGT 150.3] La inspección no puede actuar durante la suspensión salvo en el supuesto de la
letra e), en que lo que se intenta es precisamente la notificación de la propuesta. -/
theorem durante_la_suspension_no_se_actua :
    CausaDeSuspension.fuerzaMayor.PermiteActuar = false ∧
      CausaDeSuspension.remisionAlMinisterioFiscalOALaJurisdiccion.PermiteActuar = false ∧
        CausaDeSuspension.intentoDeNotificacionDeLaPropuesta.PermiteActuar = true := by decide

/-- [LGT 150.3] Solo la remisión a la Comisión consultiva tiene la suspensión limitada por el plazo
del informe. -/
theorem solo_el_conflicto_limita_la_suspension (c : CausaDeSuspension) :
    c.LimitadaPorElPlazoDelInforme = true ↔ c = .remisionALaComisionConsultiva := by
  cases c <;> simp [CausaDeSuspension.LimitadaPorElPlazoDelInforme]

/-- [LGT 150.3] La suspensión no reinicia el plazo: el procedimiento continúa por el plazo que
reste. -/
theorem la_suspension_no_reinicia_el_plazo (restante : Nat) :
    plazoTrasLaSuspension restante = restante := by
  rfl

/-- [LGT 150.4] Tope conjunto de los días de cortesía: sesenta días naturales para todo el
procedimiento. -/
def topeDiasDeCortesia : Nat := 60

/-- [LGT 150.4] Días de cortesía que otorga una petición: los solicitados, sin pasar de los que
queden del tope conjunto de sesenta días naturales del procedimiento una vez descontados los ya
consumidos por las peticiones anteriores. -/
def diasDeCortesiaConcedidos (diasYaConsumidos solicitados : Nat) : Nat :=
  Nat.min solicitados (topeDiasDeCortesia - diasYaConsumidos)

/-- [LGT 150.4] Días de cortesía del procedimiento entero: las peticiones se atienden en el orden en
que se presentan y cada una consume lo que concede, de modo que los sesenta días naturales se
reparten entre todas y el tope no se reinicia en cada solicitud. -/
def diasDeCortesiaAcumulados (diasYaConsumidos : Nat) : List Nat → Nat
  | [] => 0
  | solicitados :: resto =>
      diasDeCortesiaConcedidos diasYaConsumidos solicitados +
        diasDeCortesiaAcumulados
          (diasYaConsumidos + diasDeCortesiaConcedidos diasYaConsumidos solicitados) resto

/-- [LGT 150.4] Solicitud de días de cortesía: se pide antes de la apertura del trámite de audiencia,
y el órgano actuante puede denegarla si no está suficientemente justificada o si puede perjudicar el
desarrollo de las actuaciones. -/
structure Cortesia where
  solicitadaAntesDeLaAudiencia : Bool := true
  justificada : Bool := true
  /-- El órgano actuante aprecia que puede perjudicar el desarrollo de las actuaciones. -/
  puedePerjudicarLasActuaciones : Bool := false
  diasSolicitados : Nat := 0
  deriving Repr, DecidableEq

/-- [LGT 150.4] La solicitud procede si se presenta antes de la apertura del trámite de audiencia,
está suficientemente justificada y no perjudica el desarrollo de las actuaciones. -/
def Cortesia.Procede (c : Cortesia) : Prop :=
  c.solicitadaAntesDeLaAudiencia = true ∧ c.justificada = true ∧
    c.puedePerjudicarLasActuaciones = false

instance (c : Cortesia) : Decidable c.Procede :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 150.4] Los días de cortesía que corresponden a la solicitud, sobre los ya consumidos por las
peticiones anteriores del mismo procedimiento. -/
def Cortesia.DiasConcedidos (c : Cortesia) (diasYaConsumidos : Nat) : Nat :=
  diasDeCortesiaConcedidos diasYaConsumidos c.diasSolicitados

/-- [LGT 150.4] La denegación de la solicitud no puede ser objeto de recurso o reclamación
económico-administrativa. -/
def denegacionDeCortesiaRecurrible : Bool := false

example : diasDeCortesiaConcedidos 0 0 = 0 := by decide
example : diasDeCortesiaConcedidos 0 60 = 60 := by decide
example : diasDeCortesiaConcedidos 0 61 = 60 := by decide
example : diasDeCortesiaConcedidos 40 40 = 20 := by decide
example : diasDeCortesiaConcedidos 60 1 = 0 := by decide
example : diasDeCortesiaAcumulados 0 [] = 0 := by decide
example : diasDeCortesiaAcumulados 0 [40, 40] = 60 := by decide
example : diasDeCortesiaAcumulados 0 [30, 30, 30] = 60 := by decide
example : Cortesia.Procede ⟨true, true, false, 30⟩ := by decide
example : ¬ Cortesia.Procede ⟨true, false, false, 30⟩ := by decide
example : ¬ Cortesia.Procede ⟨true, true, true, 30⟩ := by decide
example : ¬ Cortesia.Procede ⟨false, true, false, 30⟩ := by decide
example : (Cortesia.mk true true false 90).DiasConcedidos 0 = 60 := by decide
example : (Cortesia.mk true true false 90).DiasConcedidos 50 = 10 := by decide

/-- [LGT 150.4] Una petición no concede más días de los que quedan del tope conjunto de sesenta días
naturales del procedimiento. -/
theorem diasDeCortesiaConcedidos_le_lo_que_queda (diasYaConsumidos solicitados : Nat) :
    diasDeCortesiaConcedidos diasYaConsumidos solicitados ≤
      topeDiasDeCortesia - diasYaConsumidos := by
  unfold diasDeCortesiaConcedidos
  exact Nat.min_le_right _ _

/-- [LGT 150.4] Recorridas las peticiones presentadas, lo concedido no excede de los días que
quedaban del tope conjunto. -/
theorem dias_de_cortesia_acumulados_acotados (peticiones : List Nat) (diasYaConsumidos : Nat)
    (h : diasYaConsumidos ≤ topeDiasDeCortesia) :
    diasDeCortesiaAcumulados diasYaConsumidos peticiones ≤
      topeDiasDeCortesia - diasYaConsumidos := by
  induction peticiones generalizing diasYaConsumidos with
  | nil => simp [diasDeCortesiaAcumulados]
  | cons solicitados resto ih =>
      have hconcedidos :=
        diasDeCortesiaConcedidos_le_lo_que_queda diasYaConsumidos solicitados
      have hsuma :
          diasYaConsumidos + diasDeCortesiaConcedidos diasYaConsumidos solicitados ≤
            topeDiasDeCortesia := by
        unfold topeDiasDeCortesia at *
        omega
      have hresto :=
        ih (diasYaConsumidos + diasDeCortesiaConcedidos diasYaConsumidos solicitados) hsuma
      simp only [diasDeCortesiaAcumulados]
      unfold topeDiasDeCortesia at *
      omega

/-- [LGT 150.4] Los días de cortesía no pueden exceder en su conjunto de sesenta días naturales para
todo el procedimiento: el total acumulado de todas las peticiones queda dentro del tope, se pidan
los días que se pidan y en tantas peticiones como se quiera. -/
theorem dias_de_cortesia_no_exceden_de_sesenta (peticiones : List Nat) :
    diasDeCortesiaAcumulados 0 peticiones ≤ topeDiasDeCortesia := by
  have h := dias_de_cortesia_acumulados_acotados peticiones 0 (Nat.zero_le _)
  simpa using h

/-- [LGT 150.4] Dos peticiones de cuarenta días no suman ochenta: la segunda solo recibe los veinte
que quedan del tope y el procedimiento entero consume sesenta. -/
theorem dos_peticiones_de_cuarenta_dan_sesenta : diasDeCortesiaAcumulados 0 [40, 40] = 60 := by
  decide

/-- [LGT 150.4] Pedir cero días no concede ninguno. -/
theorem cero_dias_de_cortesia (diasYaConsumidos : Nat) :
    diasDeCortesiaConcedidos diasYaConsumidos 0 = 0 := by
  unfold diasDeCortesiaConcedidos
  simp

/-- [LGT 150.4] Los días de cortesía concedidos extienden el plazo máximo de duración, siempre que
queden días del tope. -/
theorem dias_de_cortesia_positivos (diasYaConsumidos solicitados : Nat)
    (hya : diasYaConsumidos < topeDiasDeCortesia) (h : 0 < solicitados) :
    0 < diasDeCortesiaConcedidos diasYaConsumidos solicitados := by
  unfold diasDeCortesiaConcedidos
  have hrestante : 0 < topeDiasDeCortesia - diasYaConsumidos := by
    unfold topeDiasDeCortesia at *
    omega
  exact Nat.lt_min.mpr ⟨h, hrestante⟩

/-- [LGT 150.4] La denegación de los días de cortesía no es recurrible. -/
theorem la_denegacion_de_cortesia_no_es_recurrible : denegacionDeCortesiaRecurrible = false := by
  decide

/-- [LGT 150.5] Extensiones del plazo máximo de duración del procedimiento inspector. -/
inductive Extension where
  | ninguna
  | tresMeses
  | seisMeses
  deriving Repr, DecidableEq

/-- [LGT 150.5] Meses que añade cada extensión. -/
def mesesDeLaExtension : Extension → Nat
  | .ninguna => 0
  | .tresMeses => 3
  | .seisMeses => 6

/-- [LGT 150.5] Aportación posterior de la información o documentación que el obligado manifestó no
tener o no aportó íntegramente en el plazo del tercer requerimiento. -/
structure AportacionTardia where
  /-- El obligado manifestó que no tenía o no iba a aportar la información, o no la aportó
  íntegramente en el plazo concedido en el tercer requerimiento. -/
  incumplimientoEnElTercerRequerimiento : Bool := true
  /-- Meses transcurridos desde el inicio del procedimiento hasta la aportación. -/
  mesesDesdeElInicio : Nat := 0
  /-- La aportación se produce tras la formalización del acta. -/
  trasElActa : Bool := false
  /-- El órgano competente para liquidar acuerda actuaciones complementarias. -/
  actuacionesComplementariasAcordadas : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 150.5] Extensión por aportación tardía: ninguna sin incumplimiento en el tercer
requerimiento, seis meses si la aportación es posterior al acta y determina actuaciones
complementarias, tres meses si la aportación se produce transcurridos al menos nueve meses desde el
inicio, y ninguna en los demás casos. -/
def AportacionTardia.Extension (a : AportacionTardia) : Extension :=
  if !a.incumplimientoEnElTercerRequerimiento then .ninguna
  else if a.trasElActa && a.actuacionesComplementariasAcordadas then .seisMeses
  else if 9 ≤ a.mesesDesdeElInicio then .tresMeses
  else .ninguna

/-- [LGT 150.5] Extensión de seis meses cuando, tras dejar constancia de las circunstancias de la
estimación indirecta, se aportan datos, documentos o pruebas relacionados con ellas. -/
def extensionPorEstimacionIndirecta (aportadosDatos : Bool) : Extension :=
  if aportadosDatos then .seisMeses else .ninguna

/-- Máximo de dos naturales. -/
def maxMeses (a b : Nat) : Nat :=
  if a ≤ b then b else a

/-- El máximo de dos naturales no pasa de `n` si ninguno de ellos pasa. -/
theorem maxMeses_le {a b n : Nat} (ha : a ≤ n) (hb : b ≤ n) : maxMeses a b ≤ n := by
  unfold maxMeses
  split
  · exact hb
  · exact ha

/-- [LGT 150.5] Extensión total del plazo, con la bifurcación `acumularExtensionesDel150_5`: por
defecto rige la mayor de las extensiones concurrentes y, con el criterio activado, se suman. -/
def extensionTotal (a : AportacionTardia) (e : Extension) (c : Criterios := {}) : Nat :=
  if c.acumularExtensionesDel150_5 then
    mesesDeLaExtension a.Extension + mesesDeLaExtension e
  else maxMeses (mesesDeLaExtension a.Extension) (mesesDeLaExtension e)

/-- [LGT 150.1] [LGT 150.4] [LGT 150.5] Plazo máximo de duración del procedimiento inspector: los
meses del apartado 1 más las extensiones del apartado 5, y los días naturales de cortesía del
apartado 4, que se llevan en su propia unidad. -/
structure PlazoMaximo where
  meses : Nat := plazoGeneralEnMeses
  diasNaturales : Nat := 0
  deriving Repr, DecidableEq

/-- [LGT 150.1] [LGT 150.4] [LGT 150.5] Plazo máximo del procedimiento para un obligado concreto,
con los días de cortesía de todas las peticiones —acumulados a lo largo del procedimiento— y la
extensión aplicable. -/
def plazoMaximo (o : DatosDelObligado) (peticionesDeCortesia : List Nat) (extension : Nat)
    (c : Criterios := {}) : PlazoMaximo :=
  { meses := plazoEnMeses o c + extension
    diasNaturales := diasDeCortesiaAcumulados 0 peticionesDeCortesia }

/-- [LGT 150.5] Aportación a los diez meses del inicio que no es posterior al acta. -/
def aportacionALosDiezMeses : AportacionTardia :=
  { mesesDesdeElInicio := 10 }

/-- [LGT 150.5] Aportación a los cinco meses del inicio: no llega al umbral de nueve meses. -/
def aportacionALosCincoMeses : AportacionTardia :=
  { mesesDesdeElInicio := 5 }

example : mesesDeLaExtension .ninguna = 0 := by decide
example : mesesDeLaExtension .tresMeses = 3 := by decide
example : mesesDeLaExtension .seisMeses = 6 := by decide
example : aportacionALosDiezMeses.Extension = .tresMeses := by decide
example : aportacionALosCincoMeses.Extension = .ninguna := by decide
example : (AportacionTardia.mk false 10 false false).Extension = .ninguna := by decide
example : (AportacionTardia.mk true 3 true true).Extension = .seisMeses := by decide
example : (AportacionTardia.mk true 3 true false).Extension = .ninguna := by decide
example : extensionPorEstimacionIndirecta true = .seisMeses := by decide
example : extensionPorEstimacionIndirecta false = .ninguna := by decide
example : extensionTotal aportacionALosDiezMeses .ninguna = 3 := by decide
example : extensionTotal aportacionALosDiezMeses .seisMeses { acumularExtensionesDel150_5 := true } =
    9 := by decide
example : (plazoMaximo obligadoEnElUmbral [30] 3).meses = 30 := by decide
example : (plazoMaximo obligadoEnElUmbral [30] 3).diasNaturales = 30 := by decide
example : (plazoMaximo {} [90] 0).diasNaturales = 60 := by decide
example : (plazoMaximo {} [40, 40] 0).diasNaturales = 60 := by decide

/-- [LGT 150.5] La aportación posterior a los nueve meses extiende el plazo tres meses. -/
theorem aportacion_tras_nueve_meses_extiende_tres_meses :
    aportacionALosDiezMeses.Extension = .tresMeses := by decide

/-- [LGT 150.5] La aportación anterior a los nueve meses no extiende el plazo. -/
theorem aportacion_antes_de_nueve_meses_no_extiende :
    aportacionALosCincoMeses.Extension = .ninguna := by decide

/-- [LGT 150.5] La aportación posterior al acta que determina actuaciones complementarias extiende
seis meses. -/
theorem aportacion_tras_el_acta_extiende_seis_meses :
    (AportacionTardia.mk true 3 true true).Extension = .seisMeses := by decide

/-- [LGT 150.5] La aportación tras el acta sin actuaciones complementarias acordadas no extiende seis
meses: si no llega a los nueve meses, no extiende nada. -/
theorem aportacion_tras_el_acta_sin_complementarias :
    (AportacionTardia.mk true 3 true false).Extension = .ninguna := by decide

/-- [LGT 150.5] Toda extensión del apartado 5 es de tres o seis meses como máximo. -/
theorem extension_acotada (e : Extension) : mesesDeLaExtension e ≤ 6 := by
  cases e <;> decide

/-- [LGT 150.5] Sin acumulación, la extensión nunca pasa de seis meses: rige la mayor de las
extensiones concurrentes. -/
theorem extension_total_acotada (a : AportacionTardia) (e : Extension) :
    extensionTotal a e ≤ 6 := by
  have ha := extension_acotada a.Extension
  have he := extension_acotada e
  unfold extensionTotal
  rw [ite_eq_right (by decide)]
  exact maxMeses_le ha he

/-- [LGT 150.5] Con la lectura acumulativa, la extensión no pasa de doce meses. -/
theorem extension_total_acumulada_acotada (a : AportacionTardia) (e : Extension) :
    extensionTotal a e { acumularExtensionesDel150_5 := true } ≤ 12 := by
  have ha := extension_acotada a.Extension
  have he := extension_acotada e
  unfold extensionTotal
  rw [ite_eq_left (by decide)]
  calc mesesDeLaExtension a.Extension + mesesDeLaExtension e ≤ 6 + 6 := Nat.add_le_add ha he
    _ = 12 := by decide

/-- [LGT 150.4] El plazo máximo del procedimiento recoge los días de cortesía de todas las
peticiones dentro del tope de sesenta días naturales. -/
theorem plazo_maximo_cortesia_acotada (o : DatosDelObligado) (peticiones : List Nat)
    (extension : Nat) (c : Criterios) : (plazoMaximo o peticiones extension c).diasNaturales ≤ 60 := by
  unfold plazoMaximo
  exact dias_de_cortesia_no_exceden_de_sesenta peticiones

/-- [LGT 150.1] El plazo máximo en meses es el del apartado 1 más la extensión aplicable. -/
theorem plazo_maximo_es_el_del_apartado_uno_mas_la_extension (o : DatosDelObligado)
    (peticiones : List Nat) (extension : Nat) (c : Criterios) :
    (plazoMaximo o peticiones extension c).meses = plazoEnMeses o c + extension := by
  rfl

/-- [LGT 150.6] Encabezado del apartado: el incumplimiento del plazo de duración del procedimiento no
determina su caducidad, que continúa hasta su terminación. La no caducidad está en el encabezado y
los efectos que este anuncia son los de las letras a), b) y c). -/
def hayCaducidadPorIncumplimientoDelPlazo : Bool := false

/-- [LGT 150.6] Alcance que el encabezado del apartado fija a sus tres efectos: se producen
«respecto a las obligaciones tributarias pendientes de liquidar», de modo que una obligación ya
liquidada en el procedimiento queda fuera y sigue rigiéndose por las reglas generales. -/
def alcanzadaPorElIncumplimiento (pendienteDeLiquidar : Bool) : Bool :=
  pendienteDeLiquidar

/-- [LGT 150.6.c)] Tramos del interés de demora a efectos del incumplimiento del plazo. -/
inductive TramoDeIntereses where
  /-- Hasta el cumplimiento del plazo del apartado 1. -/
  | duranteElPlazo
  /-- Desde el incumplimiento hasta la finalización del procedimiento. -/
  | desdeElIncumplimientoHastaLaFinalizacion
  /-- Tras la finalización del procedimiento. -/
  | trasLaFinalizacion
  deriving Repr, DecidableEq

/-- [LGT 150.6.c)] No se exigen intereses de demora desde que se produce el incumplimiento hasta la
finalización del procedimiento, y solo respecto a las obligaciones pendientes de liquidar: en las ya
liquidadas se exigen conforme al régimen general. -/
def seExigenInteresesDeDemora (pendienteDeLiquidar : Bool) : TramoDeIntereses → Bool
  | .desdeElIncumplimientoHastaLaFinalizacion => !alcanzadaPorElIncumplimiento pendienteDeLiquidar
  | _ => true

/-- [LGT 150.6.b)] Ingreso imputado por el obligado al tributo y período objeto de las actuaciones,
con indicación de si se realizó antes de la primera actuación posterior al incumplimiento y de si la
obligación a la que se imputa seguía pendiente de liquidar. -/
structure Ingreso where
  imputadoAlTributoYPeriodo : Bool := true
  antesDeLaPrimeraActuacionPosterior : Bool := true
  /-- La obligación a la que se imputa el ingreso está pendiente de liquidar. -/
  pendienteDeLiquidar : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 150.6.b)] Los ingresos realizados desde el inicio hasta la primera actuación posterior al
incumplimiento, imputados al tributo y período de las actuaciones, tienen carácter de espontáneos a
los efectos del art. 27, siempre que la obligación esté pendiente de liquidar. -/
def Ingreso.EsEspontaneo (i : Ingreso) : Bool :=
  alcanzadaPorElIncumplimiento i.pendienteDeLiquidar && i.imputadoAlTributoYPeriodo &&
    i.antesDeLaPrimeraActuacionPosterior

/-- [LGT 150.6.a)] El obligado tiene derecho a ser informado sobre los conceptos y períodos a que
alcanzan las actuaciones que vayan a realizarse tras el incumplimiento. -/
def derechoAConocerLosConceptosYPeriodos : Bool := true

/-- [LGT 150.6.a)] La prescripción no se considera interrumpida por las actuaciones desarrolladas
durante el plazo del apartado 1 y sí por las realizadas con posterioridad a su finalización, respecto
a las obligaciones pendientes de liquidar; en las ya liquidadas la actuación interrumpe conforme al
régimen general. -/
def interrumpeLaPrescripcion (pendienteDeLiquidar realizadaDuranteElPlazo : Bool) : Bool :=
  if alcanzadaPorElIncumplimiento pendienteDeLiquidar then !realizadaDuranteElPlazo else true

example : hayCaducidadPorIncumplimientoDelPlazo = false := by decide
example : seExigenInteresesDeDemora true .desdeElIncumplimientoHastaLaFinalizacion = false := by decide
example : seExigenInteresesDeDemora true .duranteElPlazo = true := by decide
example : seExigenInteresesDeDemora true .trasLaFinalizacion = true := by decide
example : seExigenInteresesDeDemora false .desdeElIncumplimientoHastaLaFinalizacion = true := by decide
example : Ingreso.EsEspontaneo ⟨true, true, true⟩ = true := by decide
example : ¬ Ingreso.EsEspontaneo ⟨true, false, true⟩ := by decide
example : ¬ Ingreso.EsEspontaneo ⟨false, true, true⟩ := by decide
example : ¬ Ingreso.EsEspontaneo ⟨true, true, false⟩ := by decide
example : interrumpeLaPrescripcion true true = false := by decide
example : interrumpeLaPrescripcion true false = true := by decide
example : interrumpeLaPrescripcion false true = true := by decide
example : seInformaDelPlazoEnLaComunicacionDeInicio = true := by decide
example : seComunicaLaSuspension false = true := by decide
example : seComunicaLaSuspension true = false := by decide
example : derechoAConocerLosConceptosYPeriodos = true := by decide

/-- [LGT 150.6] El incumplimiento del plazo no determina la caducidad del procedimiento: la no
caducidad es el encabezado del apartado, no uno de sus tres efectos. -/
theorem el_incumplimiento_no_caduca_el_procedimiento :
    hayCaducidadPorIncumplimientoDelPlazo = false := by decide

/-- [LGT 150.6.a)] Las actuaciones realizadas dentro del plazo no interrumpen la prescripción de las
obligaciones pendientes de liquidar; las posteriores a su finalización sí. -/
theorem la_prescripcion_solo_se_interrumpe_despues :
    interrumpeLaPrescripcion true true = false ∧ interrumpeLaPrescripcion true false = true := by
  decide

/-- [LGT 150.6.b)] El ingreso hecho antes de la primera actuación posterior al incumplimiento es
espontáneo; el posterior a ella, no. -/
theorem ingresos_espontaneos_solo_hasta_la_primera_actuacion :
    Ingreso.EsEspontaneo ⟨true, true, true⟩ = true ∧
      Ingreso.EsEspontaneo ⟨true, false, true⟩ = false := by
  decide

/-- [LGT 150.6.b)] El ingreso imputado a otro tributo o período no es espontáneo a los efectos del
art. 27. Por otra parte, el encabezado del apartado limita el efecto a las obligaciones pendientes de
liquidar: el ingreso imputado a una obligación ya liquidada no recibe el carácter de espontáneo del
apartado 6.b). -/
theorem ingreso_por_otro_tributo_no_es_espontaneo :
    Ingreso.EsEspontaneo ⟨false, true, true⟩ = false ∧
      Ingreso.EsEspontaneo ⟨true, true, false⟩ = false := by decide

/-- [LGT 150.6.c)] No se exigen intereses de demora desde el incumplimiento hasta la finalización del
procedimiento, y sí antes y después de ese tramo. -/
theorem no_se_exigen_intereses_desde_el_incumplimiento :
    seExigenInteresesDeDemora true .desdeElIncumplimientoHastaLaFinalizacion = false ∧
      seExigenInteresesDeDemora true .duranteElPlazo = true := by decide

/-- [LGT 150.6] El encabezado del apartado niega la caducidad del procedimiento y sus tres efectos
—las letras a), b) y c)— concurren respecto a las obligaciones tributarias pendientes de liquidar: la
actuación realizada dentro del plazo del apartado 1 no interrumpe la prescripción, el ingreso imputado
al tributo y período antes de la primera actuación posterior es espontáneo, y no se exigen intereses
de demora desde el incumplimiento hasta la finalización. -/
theorem los_tres_efectos_del_incumplimiento :
    hayCaducidadPorIncumplimientoDelPlazo = false ∧
      interrumpeLaPrescripcion true true = false ∧
        Ingreso.EsEspontaneo ⟨true, true, true⟩ = true ∧
          seExigenInteresesDeDemora true .desdeElIncumplimientoHastaLaFinalizacion = false := by
  decide

/-- [LGT 150.6] Los tres efectos del apartado solo alcanzan a las obligaciones pendientes de
liquidar: con la obligación ya liquidada, la actuación realizada dentro del plazo sí interrumpe la
prescripción, se exigen intereses de demora en el tramo del incumplimiento y el ingreso no recibe el
carácter de espontáneo del apartado 6.b). -/
theorem los_efectos_no_alcanzan_a_lo_ya_liquidado :
    interrumpeLaPrescripcion false true = true ∧
      seExigenInteresesDeDemora false .desdeElIncumplimientoHastaLaFinalizacion = true ∧
        Ingreso.EsEspontaneo ⟨true, true, false⟩ = false := by decide

/-- [LGT 150.7] Plazo de las actuaciones cuando una resolución judicial o económico-administrativa
ordena la retroacción: el período que reste hasta la conclusión del plazo del apartado 1 o seis
meses si este último fuera superior. -/
def plazoDeRetroaccionEnMeses (restante : Nat) : Nat :=
  if restante ≤ 6 then 6 else restante

/-- [LGT 150.7] Fecha de inicio del cómputo del interés de demora de la nueva liquidación que pone
fin al procedimiento: la que hubiera correspondido a la liquidación anulada conforme al art. 26.2. -/
inductive FechaDelInteresEnRetroaccion where
  /-- La de la liquidación anulada (art. 26.2), que es la que el artículo ordena. -/
  | laDeLaLiquidacionAnulada
  /-- La de la recepción del expediente por el órgano que ejecuta la resolución. -/
  | laDeLaRecepcionDelExpediente
  deriving Repr, DecidableEq

/-- [LGT 150.7] Retroacción de actuaciones acordada por una resolución judicial o
económico-administrativa que aprecia defectos formales. -/
structure Retroaccion where
  /-- El plazo se computa desde la recepción del expediente por el órgano competente para ejecutar la
  resolución. -/
  computadoDesdeLaRecepcionDelExpediente : Bool := true
  /-- Meses que restaban hasta la conclusión del plazo del apartado 1. -/
  mesesRestantes : Nat := 0
  /-- Se exigen intereses de demora por la nueva liquidación. -/
  exigeInteresesPorLaNuevaLiquidacion : Bool := true
  fechaDelInteres : FechaDelInteresEnRetroaccion := .laDeLaLiquidacionAnulada
  deriving Repr, DecidableEq

/-- [LGT 150.7] Plazo aplicable a la retroacción: el que fija `plazoDeRetroaccionEnMeses` sobre los
meses restantes. -/
def Retroaccion.PlazoEnMeses (r : Retroaccion) : Nat :=
  plazoDeRetroaccionEnMeses r.mesesRestantes

example : plazoDeRetroaccionEnMeses 0 = 6 := by decide
example : plazoDeRetroaccionEnMeses 4 = 6 := by decide
example : plazoDeRetroaccionEnMeses 6 = 6 := by decide
example : plazoDeRetroaccionEnMeses 10 = 10 := by decide
example : (Retroaccion.mk true 4 true .laDeLaLiquidacionAnulada).PlazoEnMeses = 6 := by decide
example : (Retroaccion.mk true 11 true .laDeLaLiquidacionAnulada).PlazoEnMeses = 11 := by decide

/-- [LGT 150.7] La retroacción da siempre al menos seis meses. -/
theorem la_retroaccion_tiene_al_menos_seis_meses (restante : Nat) :
    6 ≤ plazoDeRetroaccionEnMeses restante := by
  unfold plazoDeRetroaccionEnMeses
  split
  · exact Nat.le_refl 6
  · rename_i h
    exact Nat.le_of_lt (Nat.lt_of_not_le h)

/-- [LGT 150.7] Con cuatro meses restantes, la retroacción da seis; con diez, da diez. -/
theorem retroaccion_con_meses_restantes :
    plazoDeRetroaccionEnMeses 4 = 6 ∧ plazoDeRetroaccionEnMeses 10 = 10 := by decide

/-- [LGT 150.7] El interés de demora de la nueva liquidación no se computa desde la recepción del
expediente —que es el dies a quo del plazo de las actuaciones— sino desde la fecha que hubiera
correspondido a la liquidación anulada conforme al art. 26.2. -/
theorem la_fecha_del_interes_no_es_la_de_la_recepcion_del_expediente :
    (Retroaccion.mk true 4 true .laDeLaLiquidacionAnulada).fechaDelInteres ≠
      (Retroaccion.mk true 4 true .laDeLaRecepcionDelExpediente).fechaDelInteres := by decide

/-- [LGT 150.7] La dispensa de intereses del apartado 6.c) no alcanza a la nueva liquidación dictada
tras la retroacción, que devenga intereses desde la fecha de la liquidación anulada. -/
theorem la_dispensa_del_apartado_seis_no_alcanza_a_la_retroaccion :
    seExigenInteresesDeDemora true .desdeElIncumplimientoHastaLaFinalizacion = false ∧
      (Retroaccion.mk true 4 true .laDeLaLiquidacionAnulada).exigeInteresesPorLaNuevaLiquidacion =
        true := by decide
/-! ## Art. 151. Lugar de las actuaciones inspectoras -/

/-- [LGT 151.1] Lugares en que pueden desarrollarse las actuaciones inspectoras. -/
inductive LugarDeActuacion where
  /-- Letra a): domicilio fiscal del obligado o domicilio, despacho u oficina de su representante. -/
  | domicilioFiscalDelObligado
  /-- Letra b): lugar donde se realicen total o parcialmente las actividades gravadas. -/
  | lugarDeLasActividadesGravadas
  /-- Letra c): lugar donde exista alguna prueba, al menos parcial, del hecho imponible. -/
  | lugarDondeExistePrueba
  /-- Letra d): oficinas de la Administración tributaria, cuando los elementos puedan examinarse en
  ellas. -/
  | oficinasDeLaAdministracion
  /-- Letra e): otro lugar, cuando las actuaciones se realicen a través de los sistemas digitales del
  art. 99.9, que exige la conformidad del obligado. -/
  | otroLugarPorMediosDigitales
  deriving Repr, DecidableEq

/-- [LGT 151.1] Solo la actuación por medios digitales del apartado 1.e) exige la conformidad del
obligado tributario. -/
def LugarDeActuacion.RequiereConformidad : LugarDeActuacion → Bool
  | .otroLugarPorMediosDigitales => true
  | _ => false

/-- [LGT 151.1] El lugar es admisible si, cuando exige conformidad, el obligado la ha prestado. -/
def lugarAdmisible (l : LugarDeActuacion) (conformidad : Bool) : Bool :=
  !l.RequiereConformidad || conformidad

/-- [LGT 151.2] La inspección puede personarse sin previa comunicación en las empresas, oficinas,
dependencias, instalaciones o almacenes del obligado. -/
def seRequiereComunicacionPreviaParaPersonarse : Bool := false

/-- [LGT 151.3] Lugar del examen de los libros y documentación del art. 142.1. -/
inductive LugarDelExamen where
  /-- El domicilio, local, despacho u oficina del obligado, en presencia del mismo o de la persona que
  designe. -/
  | domicilioDelObligado
  /-- Las oficinas públicas, si el obligado consiente el examen en ellas. -/
  | oficinasPublicas
  deriving Repr, DecidableEq

/-- [LGT 151.3] Los libros se examinan en el domicilio del obligado salvo que consienta su examen en
las oficinas públicas. -/
def lugarDelExamenDeLosLibros (consentimientoParaOficinas : Bool) : LugarDelExamen :=
  if consentimientoParaOficinas then .oficinasPublicas else .domicilioDelObligado

/-- [LGT 151.3] Las copias en cualquier soporte de los libros y documentos pueden analizarse en las
oficinas de la inspección sin consentimiento del obligado. -/
def copiasAnalizablesEnOficinas : Bool := true

/-- [LGT 151.4] Los registros y documentos establecidos por normas tributarias y los justificantes
exigidos por estas (art. 136.2.c) pueden requerirse en las oficinas de la Administración. -/
def puedeRequerirseEnOficinas (registroDel136_2c : Bool) : Bool :=
  registroDel136_2c

/-- [LGT 151.5] Reglamentariamente pueden establecerse criterios para determinar el lugar de
determinadas actuaciones. -/
def hayCriteriosReglamentariosDelLugar : Bool := true

/-- [LGT 151.6] Elección del lugar cuando el obligado es una persona con discapacidad o movilidad
reducida: ha de ser el más apropiado de entre los del apartado 1. -/
structure EleccionDeLugar where
  /-- El obligado es una persona con discapacidad o con movilidad reducida. -/
  movilidadReducida : Bool := false
  elegido : LugarDeActuacion := .domicilioFiscalDelObligado
  /-- El lugar más apropiado para el obligado de entre los del apartado 1. -/
  masApropiadoParaElObligado : LugarDeActuacion := .domicilioFiscalDelObligado
  deriving Repr, DecidableEq

/-- [LGT 151.6] Si el obligado tiene discapacidad o movilidad reducida, las actuaciones se desarrollan
en el lugar más apropiado para él de entre los del apartado 1. -/
def EleccionDeLugar.Cumple (e : EleccionDeLugar) : Prop :=
  e.movilidadReducida = false ∨ e.elegido = e.masApropiadoParaElObligado

instance (e : EleccionDeLugar) : Decidable e.Cumple :=
  inferInstanceAs (Decidable (_ ∨ _))

example : lugarAdmisible .domicilioFiscalDelObligado false = true := by decide
example : lugarAdmisible .otroLugarPorMediosDigitales false = false := by decide
example : lugarAdmisible .otroLugarPorMediosDigitales true = true := by decide
example : lugarDelExamenDeLosLibros false = .domicilioDelObligado := by decide
example : lugarDelExamenDeLosLibros true = .oficinasPublicas := by decide
example : puedeRequerirseEnOficinas true = true := by decide
example : puedeRequerirseEnOficinas false = false := by decide

/-- [LGT 151.1] Todos los lugares del apartado 1 admiten la actuación; solo el digital exige
conformidad. -/
theorem solo_el_lugar_digital_exige_conformidad (l : LugarDeActuacion) :
    l.RequiereConformidad = true ↔ l = .otroLugarPorMediosDigitales := by
  cases l <;> simp [LugarDeActuacion.RequiereConformidad]

/-- [LGT 151.1] Sin conformidad del obligado no cabe actuar por los sistemas digitales del art. 99.9,
mientras que en su domicilio fiscal sí. -/
theorem sin_conformidad_no_hay_actuacion_digital :
    lugarAdmisible .otroLugarPorMediosDigitales false = false ∧
      lugarAdmisible .domicilioFiscalDelObligado false = true := by decide

/-- [LGT 151.2] La inspección se persona sin previa comunicación en los locales del obligado. -/
theorem se_persona_sin_comunicacion_previa : seRequiereComunicacionPreviaParaPersonarse = false := by
  decide

/-- [LGT 151.3] Sin consentimiento, los libros se examinan en el domicilio del obligado. -/
theorem los_libros_se_examinan_en_el_domicilio :
    lugarDelExamenDeLosLibros false = .domicilioDelObligado := by decide

/-- [LGT 151.3] Las copias pueden analizarse en las oficinas de la inspección sin consentimiento. -/
theorem copias_en_oficinas_sin_consentimiento : copiasAnalizablesEnOficinas = true := by decide

/-- [LGT 151.6] Con movilidad reducida, actuar en un lugar distinto del más apropiado incumple el
apartado 6; sin movilidad reducida, el apartado no impone nada. -/
theorem movilidad_reducida_exige_el_lugar_mas_apropiado :
    ¬ EleccionDeLugar.Cumple ⟨true, .oficinasDeLaAdministracion, .domicilioFiscalDelObligado⟩ ∧
      EleccionDeLugar.Cumple ⟨false, .oficinasDeLaAdministracion, .domicilioFiscalDelObligado⟩ := by
  decide

/-! ## Art. 152. Horario de las actuaciones inspectoras -/

/-- [LGT 152.1] [LGT 152.2] Lugar de desarrollo de las actuaciones a efectos del horario. -/
inductive LugarDeDesarrollo where
  | oficinasPublicas
  | localesDelInteresado
  deriving Repr, DecidableEq

/-- [LGT 152.1] [LGT 152.2] [LGT 152.3] Circunstancias del horario de las actuaciones. -/
structure Horario where
  lugar : LugarDeDesarrollo := .oficinasPublicas
  /-- La actuación se desarrolla dentro del horario oficial de apertura y de la jornada de
  trabajo. -/
  dentroDelHorarioOficial : Bool := true
  /-- Se ha acordado con el obligado actuar en otras horas o días. -/
  deComunAcuerdoConElObligado : Bool := false
  /-- Las circunstancias de las actuaciones exigen actuar fuera de los días y horas ordinarios, en los
  términos reglamentarios. -/
  circunstanciasLoExigenYReglamento : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 152.1] [LGT 152.2] [LGT 152.3] El horario es admisible si se actúa dentro del horario
oficial —en las oficinas públicas siempre, y en los locales del interesado respetando su jornada—,
si hay acuerdo para otras horas en los locales del interesado, o si las circunstancias lo exigen con
arreglo al reglamento. -/
def Horario.Admisible (h : Horario) : Bool :=
  h.circunstanciasLoExigenYReglamento ||
    (match h.lugar with
      | .oficinasPublicas => h.dentroDelHorarioOficial
      | .localesDelInteresado => h.dentroDelHorarioOficial || h.deComunAcuerdoConElObligado)

example : Horario.Admisible ⟨.oficinasPublicas, true, false, false⟩ = true := by decide
example : Horario.Admisible ⟨.oficinasPublicas, false, true, false⟩ = false := by decide
example : Horario.Admisible ⟨.localesDelInteresado, false, true, false⟩ = true := by decide
example : Horario.Admisible ⟨.localesDelInteresado, false, false, false⟩ = false := by decide
example : Horario.Admisible ⟨.oficinasPublicas, false, false, true⟩ = true := by decide

/-- [LGT 152.1] En las oficinas públicas el acuerdo con el interesado no permite actuar fuera del
horario oficial: la regla del apartado 2 es para los locales del interesado. -/
theorem en_oficinas_publicas_no_basta_el_acuerdo :
    Horario.Admisible ⟨.oficinasPublicas, false, true, false⟩ = false := by decide

/-- [LGT 152.2] En los locales del interesado cabe actuar de común acuerdo en otras horas. -/
theorem en_los_locales_cabe_el_acuerdo :
    Horario.Admisible ⟨.localesDelInteresado, false, true, false⟩ = true := by decide

/-- [LGT 152.3] Las circunstancias de las actuaciones permiten actuar fuera de los días y horas
ordinarios tanto en las oficinas como en los locales del interesado. -/
theorem las_circunstancias_habilitan_cualquier_horario (l : LugarDeDesarrollo) :
    Horario.Admisible ⟨l, false, false, true⟩ = true := by
  cases l <;> decide

/-! ## Arts. 153 y 154. Contenido y clases de las actas -/

/-- [LGT 154.1] Clases de actas de inspección según su tramitación. -/
inductive ClaseActa where
  /-- Acta con acuerdo del art. 155. -/
  | conAcuerdo
  /-- Acta de conformidad del art. 156. -/
  | deConformidad
  /-- Acta de disconformidad del art. 157. -/
  | deDisconformidad
  deriving Repr, DecidableEq

/-- [LGT 154.2] Si el obligado o su representante se niega a recibir o suscribir el acta, esta se
tramita como de disconformidad. -/
def tramitacionEfectiva (c : ClaseActa) (niegaRecibirOSuscribir : Bool) : ClaseActa :=
  if niegaRecibirOSuscribir then .deDisconformidad else c

/-- [LGT 153] Menciones que el acta debe contener al menos. -/
structure MencionesDelActa where
  /-- Letra a): lugar y fecha de su formalización. -/
  lugarYFecha : Bool := true
  /-- Letra b): identificación del obligado y de la persona con la que se entienden las actuaciones y
  el carácter o representación con que interviene. -/
  identificacionDeLasPartes : Bool := true
  /-- Letra c): elementos esenciales del hecho imponible y fundamentos de derecho de la
  regularización. -/
  elementosYFundamentos : Bool := true
  /-- Letra d): en su caso, la regularización y la propuesta de liquidación. -/
  regularizacionYPropuesta : Bool := true
  /-- Letra e): conformidad o disconformidad del obligado con la regularización y la propuesta. -/
  conformidadODisconformidad : Bool := true
  /-- Letra f): trámites posteriores al acta y, cuando sea con acuerdo o de conformidad, los recursos
  procedentes con órgano y plazo. -/
  tramitesYRecursos : Bool := true
  /-- Letra g): existencia o inexistencia, en opinión del actuario, de indicios de infracción
  tributaria. -/
  indiciosDeInfraccion : Option Bool := none
  deriving Repr, DecidableEq

/-- [LGT 153] El acta contiene las menciones de las letras a) a f) cuando las recoge todas. -/
def MencionesDelActa.Completas (m : MencionesDelActa) : Prop :=
  m.lugarYFecha = true ∧ m.identificacionDeLasPartes = true ∧ m.elementosYFundamentos = true ∧
    m.regularizacionYPropuesta = true ∧ m.conformidadODisconformidad = true ∧
      m.tramitesYRecursos = true

instance (m : MencionesDelActa) : Decidable m.Completas :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 153] La letra g) exige pronunciarse sobre los indicios de infracción, en un sentido o en
otro; un acta que calla no cumple. -/
def MencionesDelActa.DeclaraLosIndicios (m : MencionesDelActa) : Bool :=
  m.indiciosDeInfraccion.isSome

/-- [LGT 153] Las menciones de las letras a) a f) son exigibles a toda acta; los recursos del
apartado f) solo cuando el acta es con acuerdo o de conformidad. -/
def recursosExigibles (c : ClaseActa) : Bool :=
  match c with
  | .deDisconformidad => false
  | _ => true

/-- Acta con las menciones de las letras a) a f) y con los indicios de la letra g) declarados
favorables. -/
def actaCompleta : MencionesDelActa where
  indiciosDeInfraccion := some true

/-- Acta que calla sobre los indicios de infracción. -/
def actaSinIndicios : MencionesDelActa where
  indiciosDeInfraccion := none

example : MencionesDelActa.Completas actaCompleta := by decide
example : MencionesDelActa.DeclaraLosIndicios actaCompleta = true := by decide
example : ¬ MencionesDelActa.DeclaraLosIndicios actaSinIndicios := by decide
example : recursosExigibles .conAcuerdo = true := by decide
example : recursosExigibles .deConformidad = true := by decide
example : recursosExigibles .deDisconformidad = false := by decide
example : tramitacionEfectiva .conAcuerdo true = .deDisconformidad := by decide
example : tramitacionEfectiva .deConformidad false = .deConformidad := by decide

/-- [LGT 154.2] Negarse a recibir o suscribir el acta la convierte en acta de disconformidad, sea
cual fuese su clase. -/
theorem negarse_la_convierte_en_disconformidad (c : ClaseActa) :
    tramitacionEfectiva c true = .deDisconformidad := by
  cases c <;> rfl

/-- [LGT 154.2] Sin negativa, el acta conserva la clase con la que se tramitó. -/
theorem sin_negativa_conserva_la_clase (c : ClaseActa) : tramitacionEfectiva c false = c := by
  cases c <;> rfl

/-- [LGT 153] Las actas de conformidad y con acuerdo deben indicar los recursos contra la liquidación
derivada del acta; las de disconformidad, no. -/
theorem los_recursos_solo_en_acuerdo_y_conformidad :
    recursosExigibles .conAcuerdo = true ∧ recursosExigibles .deConformidad = true ∧
      recursosExigibles .deDisconformidad = false := by decide

/-- [LGT 153] Un acta que no se pronuncia sobre los indicios de infracción no cumple la letra g),
aunque contenga todas las demás menciones. -/
theorem el_acta_debe_pronunciarse_sobre_los_indicios :
    MencionesDelActa.Completas actaSinIndicios ∧
      MencionesDelActa.DeclaraLosIndicios actaSinIndicios = false := by decide

/-- [LGT 153] Un acta sin la fecha de formalización no contiene las menciones mínimas. -/
theorem el_acta_sin_fecha_no_cumple :
    ¬ MencionesDelActa.Completas ⟨false, true, true, true, true, true, some false⟩ := by decide

/-! ## Art. 155. Actas con acuerdo -/

/-- [LGT 155.1] Supuestos en que procede concretar con el obligado la aplicación de la norma mediante
un acta con acuerdo antes de la liquidación. -/
inductive SupuestoDeAcuerdo where
  /-- La propuesta exige concretar la aplicación de conceptos jurídicos indeterminados. -/
  | conceptosJuridicosIndeterminados
  /-- Resulta necesaria la apreciación de los hechos determinantes para aplicar la norma al caso. -/
  | apreciacionDeLosHechosDeterminantes
  /-- Es preciso realizar estimaciones, valoraciones o mediciones que no pueden cuantificarse de forma
  cierta. -/
  | estimacionesValoracionesOMediciones
  deriving Repr, DecidableEq

/-- [LGT 155.3.b)] Garantías que pueden constituirse en lugar del depósito. -/
inductive Garantia where
  | deposito
  | avalSolidarioDeEntidadDeCredito
  | avalSolidarioDeSociedadDeGarantiaReciproca
  | certificadoDeSeguroDeCaucion
  deriving Repr, DecidableEq

/-- [LGT 155.1] [LGT 155.2] [LGT 155.3] [LGT 155.4] [LGT 155.5] Acta con acuerdo: supuesto que la
habilita, autorización del órgano competente para liquidar, garantía bastante, contenido del apartado
2, suscripción y plazo para rectificar errores materiales. -/
structure ActaConAcuerdo where
  /-- Supuesto del apartado 1 que habilita el acuerdo; `none` si la regularización no encaja en
  ninguno. -/
  supuesto : Option SupuestoDeAcuerdo := none
  /-- El órgano competente para liquidar ha autorizado el acuerdo. -/
  autorizacionDelOrganoParaLiquidar : Bool := true
  /-- La autorización es previa o simultánea a la suscripción del acta. -/
  autorizacionPreviaOSimultanea : Bool := true
  garantia : Option Garantia := none
  /-- La garantía constituida es de cuantía suficiente para garantizar el cobro. -/
  cuantiaSuficiente : Bool := true
  /-- Letra a): fundamento de la aplicación, estimación, valoración o medición realizada. -/
  fundamentoDeLaAplicacion : Bool := false
  /-- Letra b): elementos de hecho, fundamentos jurídicos y cuantificación de la propuesta de
  regularización. -/
  propuestaDeRegularizacionCompleta : Bool := false
  /-- Letra c): elementos de hecho, fundamentos jurídicos y cuantificación de la propuesta de sanción,
  con la reducción del art. 188.1 y la renuncia a la tramitación separada del procedimiento
  sancionador. -/
  propuestaDeSancionConReduccionYRenuncia : Bool := false
  /-- Letra d): manifestación expresa de la conformidad del obligado con la totalidad del contenido
  anterior. -/
  conformidadExpresaConTodoElContenido : Bool := false
  suscritaPorElObligado : Bool := true
  suscritaPorLaInspeccion : Bool := true
  /-- Días transcurridos desde el día siguiente a la fecha del acta. -/
  diasDesdeElActa : Nat := 10
  /-- Se ha notificado acuerdo del órgano competente para liquidar rectificando errores materiales. -/
  notificadoAcuerdoDeRectificacion : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 155.1] El acuerdo solo procede en alguno de los tres supuestos del apartado 1. -/
def procedeElAcuerdo (s : Option SupuestoDeAcuerdo) : Bool :=
  s.isSome

/-- [LGT 155.3] Requisitos de suscripción del acta con acuerdo: autorización del órgano competente
para liquidar, previa o simultánea, y constitución de depósito, aval solidario o certificado de seguro
de caución de cuantía suficiente. -/
def ActaConAcuerdo.Requisitos (a : ActaConAcuerdo) : Prop :=
  a.autorizacionDelOrganoParaLiquidar = true ∧ a.autorizacionPreviaOSimultanea = true ∧
    a.garantia.isSome = true ∧ a.cuantiaSuficiente = true

instance (a : ActaConAcuerdo) : Decidable a.Requisitos :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 155.2] Contenido propio del acta con acuerdo: fundamento de la aplicación (letra a),
propuesta de regularización (letra b), propuesta de sanción con la reducción del art. 188.1 y
renuncia a la tramitación separada (letra c) y manifestación expresa de conformidad con todo ello
(letra d). -/
def ActaConAcuerdo.ContenidoCompleto (a : ActaConAcuerdo) : Prop :=
  a.fundamentoDeLaAplicacion = true ∧ a.propuestaDeRegularizacionCompleta = true ∧
    a.propuestaDeSancionConReduccionYRenuncia = true ∧
      a.conformidadExpresaConTodoElContenido = true

instance (a : ActaConAcuerdo) : Decidable a.ContenidoCompleto :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 155.4] El acuerdo se perfecciona mediante la suscripción del acta por el obligado o su
representante y por la inspección de los tributos. -/
def ActaConAcuerdo.Perfeccionado (a : ActaConAcuerdo) : Bool :=
  a.suscritaPorElObligado && a.suscritaPorLaInspeccion

/-- [LGT 155.1] [LGT 155.2] [LGT 155.3] [LGT 155.4] El acta con acuerdo es admisible si concurre
alguno de los supuestos del apartado 1, se cumplen los requisitos del apartado 3, contiene el
contenido del apartado 2 y está suscrita por el obligado y por la inspección. -/
def ActaConAcuerdo.Admisible (a : ActaConAcuerdo) : Prop :=
  procedeElAcuerdo a.supuesto = true ∧ a.Requisitos ∧ a.ContenidoCompleto ∧
    a.Perfeccionado = true

instance (a : ActaConAcuerdo) : Decidable a.Admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 155.5] Transcurridos diez días desde el siguiente a la fecha del acta sin notificar acuerdo
de rectificación de errores materiales, se entienden producidas y notificadas la liquidación y, en su
caso, la sanción en los términos de las propuestas. -/
def ActaConAcuerdo.AprobacionTacita (a : ActaConAcuerdo) : Prop :=
  a.notificadoAcuerdoDeRectificacion = false ∧ 10 ≤ a.diasDesdeElActa

instance (a : ActaConAcuerdo) : Decidable a.AprobacionTacita :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 155.5] Destino de la garantía una vez confirmadas las propuestas del acta con acuerdo. -/
inductive DestinoDeLaGarantia where
  /-- El depósito se aplica al pago de las cantidades derivadas del acta. -/
  | seAplicaAlPago
  /-- Con aval o certificado de seguro de caución, el ingreso se realiza en el plazo del art. 62.2 o
  en los del aplazamiento o fraccionamiento concedido con esas garantías. -/
  | ingresoEnElPlazoDel62_2
  deriving Repr, DecidableEq

/-- [LGT 155.5] El depósito se aplica al pago y el aval o certificado obliga a ingresar en el plazo
del art. 62.2. -/
def destinoDeLaGarantia : Garantia → DestinoDeLaGarantia
  | .deposito => .seAplicaAlPago
  | _ => .ingresoEnElPlazoDel62_2

/-- [LGT 155.6] Vías de impugnación o revisión de la liquidación y la sanción derivadas de un acta con
acuerdo. -/
inductive ViaDeImpugnacion where
  /-- El procedimiento de declaración de nulidad de pleno derecho del art. 217. -/
  | nulidadDePlenoDerecho
  /-- El recurso contencioso-administrativo por vicios en el consentimiento. -/
  | contenciosoAdministrativoPorViciosDelConsentimiento
  /-- Un recurso o reclamación ordinaria contra la liquidación. -/
  | recursoOrdinario
  deriving Repr, DecidableEq

/-- [LGT 155.6] Solo caben la nulidad de pleno derecho del art. 217 y el recurso contencioso-
administrativo por vicios en el consentimiento. -/
def viaDeImpugnacionAdmisible : ViaDeImpugnacion → Bool
  | .recursoOrdinario => false
  | _ => true

/-- [LGT 155.7] La falta de suscripción de un acta con acuerdo no puede ser motivo de recurso o
reclamación contra las liquidaciones derivadas de actas de conformidad o disconformidad. -/
def faltaDeAcuerdoEsMotivoDeRecurso : Bool := false

/-- [LGT 155.2.c)] [LGT 188.1.a)] Reducción de la sanción: el 65 % en las actas con acuerdo y el 30 %
en las de conformidad, sin reducción en las de disconformidad. -/
def reduccionDeLaSancion : ClaseActa → PuntosBasicos
  | .conAcuerdo => 6500
  | .deConformidad => 3000
  | .deDisconformidad => 0

/-- [LGT 155.2.c)] Sanción que resulta de aplicar la reducción del art. 188.1. -/
def sancionTrasLaReduccion (s : Centimos) (c : ClaseActa) : Centimos :=
  s - aplicarPB s (reduccionDeLaSancion c)

/-- Acta con acuerdo completa: regularización por conceptos jurídicos indeterminados, autorizada,
garantizada con aval solidario de una entidad de crédito y suscrita por ambas partes. -/
def actaConAcuerdoValida : ActaConAcuerdo where
  supuesto := some .conceptosJuridicosIndeterminados
  garantia := some .avalSolidarioDeEntidadDeCredito
  fundamentoDeLaAplicacion := true
  propuestaDeRegularizacionCompleta := true
  propuestaDeSancionConReduccionYRenuncia := true
  conformidadExpresaConTodoElContenido := true

example : procedeElAcuerdo (some .estimacionesValoracionesOMediciones) = true := by decide
example : procedeElAcuerdo none = false := by decide
example : actaConAcuerdoValida.Requisitos := by decide
example : actaConAcuerdoValida.ContenidoCompleto := by decide
example : ActaConAcuerdo.Perfeccionado actaConAcuerdoValida = true := by decide
example : actaConAcuerdoValida.Admisible := by decide
example : actaConAcuerdoValida.AprobacionTacita := by decide
example : viaDeImpugnacionAdmisible .nulidadDePlenoDerecho = true := by decide
example : viaDeImpugnacionAdmisible .recursoOrdinario = false := by decide
example : destinoDeLaGarantia .deposito = .seAplicaAlPago := by decide
example : destinoDeLaGarantia .avalSolidarioDeEntidadDeCredito = .ingresoEnElPlazoDel62_2 := by decide
example : reduccionDeLaSancion .conAcuerdo = 6500 := by decide
example : reduccionDeLaSancion .deConformidad = 3000 := by decide
example : reduccionDeLaSancion .deDisconformidad = 0 := by decide
example : sancionTrasLaReduccion (euros 1000) .conAcuerdo = euros 350 := by decide
example : sancionTrasLaReduccion (euros 1000) .deConformidad = euros 700 := by decide
example : sancionTrasLaReduccion (euros 1000) .deDisconformidad = euros 1000 := by decide

/-- [LGT 155.1] Sin ninguno de los supuestos del apartado 1 no procede el acuerdo. -/
theorem sin_supuesto_no_hay_acta_con_acuerdo : procedeElAcuerdo none = false := by decide

/-- [LGT 155.1] Sin ninguno de los supuestos del apartado 1 el acta con acuerdo no es admisible,
aunque tenga autorización, garantía, contenido y firmas. -/
theorem el_acta_con_acuerdo_exige_supuesto (a : ActaConAcuerdo) (h : a.supuesto = none) :
    ¬ a.Admisible := by
  unfold ActaConAcuerdo.Admisible
  rintro ⟨hsup, -⟩
  rw [h] at hsup
  simp [procedeElAcuerdo] at hsup

/-- [LGT 155.4] Sin la firma de ambas partes el acta con acuerdo no es admisible. -/
theorem el_acta_con_acuerdo_exige_doble_firma (a : ActaConAcuerdo) (h : a.Perfeccionado = false) :
    ¬ a.Admisible := by
  unfold ActaConAcuerdo.Admisible
  rintro ⟨-, -, -, hperf⟩
  rw [h] at hperf
  exact Bool.noConfusion hperf

/-- [LGT 155.3] Sin autorización del órgano competente para liquidar no hay acta con acuerdo. -/
theorem el_acuerdo_exige_autorizacion (a : ActaConAcuerdo)
    (h : a.autorizacionDelOrganoParaLiquidar = false) : ¬ a.Requisitos := by
  unfold ActaConAcuerdo.Requisitos
  rintro ⟨haut, -, -, -⟩
  rw [h] at haut
  exact Bool.noConfusion haut

/-- [LGT 155.3.b)] Sin garantía constituida no hay acta con acuerdo. -/
theorem el_acuerdo_exige_garantia (a : ActaConAcuerdo) (h : a.garantia = none) : ¬ a.Requisitos := by
  unfold ActaConAcuerdo.Requisitos
  rintro ⟨-, -, hgar, -⟩
  rw [h] at hgar
  exact Bool.noConfusion hgar

/-- [LGT 155.3.b)] La garantía de cuantía insuficiente no cumple el requisito del apartado 3.b). -/
theorem la_garantia_ha_de_ser_suficiente (a : ActaConAcuerdo) (h : a.cuantiaSuficiente = false) :
    ¬ a.Requisitos := by
  unfold ActaConAcuerdo.Requisitos
  rintro ⟨-, -, -, hcuantia⟩
  rw [h] at hcuantia
  exact Bool.noConfusion hcuantia

/-- [LGT 155.4] El acuerdo se perfecciona por la doble suscripción: si falta la del obligado, no hay
acuerdo. -/
theorem sin_firma_del_obligado_no_hay_acuerdo (a : ActaConAcuerdo)
    (h : a.suscritaPorElObligado = false) : a.Perfeccionado = false := by
  simp [ActaConAcuerdo.Perfeccionado, h]

/-- [LGT 155.5] La liquidación y la sanción se entienden producidas y notificadas a los diez días si
no hay acuerdo de rectificación. -/
theorem aprobacion_tacita_a_los_diez_dias :
    ActaConAcuerdo.AprobacionTacita actaConAcuerdoValida := by decide

/-- [LGT 155.5] A los nueve días no hay aprobación tácita y a los diez sí. -/
theorem el_plazo_de_aprobacion_tacita_es_de_diez_dias :
    ¬ ActaConAcuerdo.AprobacionTacita ⟨some .conceptosJuridicosIndeterminados, true, true,
        some .deposito, true, true, true, true, true, true, true, 9, false⟩ ∧
      ActaConAcuerdo.AprobacionTacita ⟨some .conceptosJuridicosIndeterminados, true, true,
        some .deposito, true, true, true, true, true, true, true, 10, false⟩ := by decide

/-- [LGT 155.5] La notificación del acuerdo de rectificación impide la aprobación tácita. -/
theorem la_rectificacion_impide_la_aprobacion_tacita (a : ActaConAcuerdo)
    (h : a.notificadoAcuerdoDeRectificacion = true) : ¬ a.AprobacionTacita := by
  unfold ActaConAcuerdo.AprobacionTacita
  rintro ⟨hnot, -⟩
  rw [h] at hnot
  exact Bool.noConfusion hnot

/-- [LGT 155.6] La liquidación derivada de un acta con acuerdo no admite recurso ordinario: solo la
nulidad de pleno derecho del art. 217 y el contencioso por vicios del consentimiento. -/
theorem impugnacion_limitada_del_acuerdo :
    viaDeImpugnacionAdmisible .recursoOrdinario = false ∧
      viaDeImpugnacionAdmisible .nulidadDePlenoDerecho = true ∧
        viaDeImpugnacionAdmisible .contenciosoAdministrativoPorViciosDelConsentimiento = true := by
  decide

/-- [LGT 155.7] La falta de acuerdo no es motivo de recurso contra las liquidaciones de conformidad o
disconformidad. -/
theorem la_falta_de_acuerdo_no_es_motivo_de_recurso :
    faltaDeAcuerdoEsMotivoDeRecurso = false := by decide

/-- [LGT 155.2.c)] La reducción del 65 % de la sanción en el acta con acuerdo es mayor que la del
30 % de la conformidad, y la disconformidad no reduce nada. -/
theorem el_acuerdo_reduce_mas_que_la_conformidad :
    6500 = reduccionDeLaSancion .conAcuerdo ∧ 3000 = reduccionDeLaSancion .deConformidad ∧
      0 = reduccionDeLaSancion .deDisconformidad := by decide

/-- [LGT 155.2.c)] La sanción reducida nunca supera la sanción previa. -/
theorem la_sancion_reducida_no_supera_la_sancion (s : Centimos) (c : ClaseActa) :
    sancionTrasLaReduccion s c ≤ s := by
  unfold sancionTrasLaReduccion
  exact Nat.sub_le s (aplicarPB s (reduccionDeLaSancion c))

/-- [LGT 155.2.c)] Con una sanción de 1.000 €, la reducción del acta con acuerdo deja 350 € y la de
conformidad 700 €. -/
theorem ejemplo_de_reducciones :
    sancionTrasLaReduccion (euros 1000) .conAcuerdo = euros 350 ∧
      sancionTrasLaReduccion (euros 1000) .deConformidad = euros 700 := by decide

/-! ## Art. 156. Actas de conformidad -/

/-- [LGT 156.3] Contenidos que puede tener el acuerdo del órgano competente para liquidar notificado
dentro del mes siguiente al acta de conformidad. -/
inductive ContenidoDelAcuerdoDeLiquidacion where
  /-- Letra a): rectificar errores materiales. -/
  | rectificarErroresMateriales
  /-- Letra b): ordenar completar el expediente mediante las actuaciones que procedan. -/
  | ordenarCompletarElExpediente
  /-- Letra c): confirmar la liquidación propuesta en el acta. -/
  | confirmarLaLiquidacion
  /-- Letra d): estimar que hubo error en la apreciación de los hechos o indebida aplicación de las
  normas y conceder plazo de audiencia antes de la liquidación. -/
  | errorEnLaApreciacionDeLosHechos
  deriving Repr, DecidableEq

/-- [LGT 156.3] Efectos de la notificación: la liquidación tácita si no hay acuerdo con alguno de los
contenidos del artículo, la liquidación notificada, la continuación del expediente o la audiencia con
liquidación posterior. -/
inductive EfectoDelAcuerdoDeLiquidacion where
  | liquidacionNotificada
  | expedienteQueContinua
  | audienciaYLiquidacionPosterior
  | liquidacionTacita
  deriving Repr, DecidableEq

/-- [LGT 156.3] Efecto que produce el acuerdo notificado según su contenido, y liquidación tácita
cuando no se notifica ninguno de los cuatro contenidos del artículo. -/
def efectoDelAcuerdo : Option ContenidoDelAcuerdoDeLiquidacion → EfectoDelAcuerdoDeLiquidacion
  | none => .liquidacionTacita
  | some .rectificarErroresMateriales => .liquidacionNotificada
  | some .confirmarLaLiquidacion => .liquidacionNotificada
  | some .ordenarCompletarElExpediente => .expedienteQueContinua
  | some .errorEnLaApreciacionDeLosHechos => .audienciaYLiquidacionPosterior

/-- [LGT 156.1] [LGT 156.2] [LGT 156.3] [LGT 156.4] [LGT 156.5] Acta de conformidad: audiencia previa
a la firma, conformidad expresa con la propuesta, y mes transcurrido sin acuerdo del órgano competente
para liquidar. -/
structure ActaDeConformidad where
  /-- Hubo trámite de audiencia antes de la firma del acta. -/
  audienciaPreviaALaFirma : Bool := true
  /-- El obligado manifestó su conformidad con la propuesta de regularización. -/
  conformidadExpresa : Bool := true
  /-- Meses completos transcurridos desde el día siguiente a la fecha del acta. -/
  mesesDesdeElActa : Nat := 1
  /-- Se ha notificado acuerdo del órgano competente para liquidar. -/
  notificadoAcuerdo : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 156.3] La liquidación se entiende producida y notificada de acuerdo con la propuesta del acta
si, en el plazo de un mes desde el día siguiente a su fecha, no se ha notificado acuerdo del órgano
competente para liquidar. -/
def ActaDeConformidad.LiquidacionTacita (a : ActaDeConformidad) : Prop :=
  a.notificadoAcuerdo = false ∧ 1 ≤ a.mesesDesdeElActa

instance (a : ActaDeConformidad) : Decidable a.LiquidacionTacita :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 156.5] Los hechos y elementos determinantes de la deuda tributaria respecto de los que el
obligado prestó su conformidad se presumen ciertos conforme al art. 144.2, sin que el apartado los
condicione a que no se haya notificado acuerdo del órgano competente para liquidar. -/
def ActaDeConformidad.HechosPresuntos (a : ActaDeConformidad) : Bool :=
  a.conformidadExpresa

/-- Acta de conformidad sin acuerdo notificado dentro del mes. -/
def actaDeConformidadSinAcuerdo : ActaDeConformidad where
  mesesDesdeElActa := 1
  notificadoAcuerdo := false

/-- Acta de conformidad en la que el órgano competente ordena completar el expediente. -/
def actaDeConformidadQueContinua : ActaDeConformidad where
  mesesDesdeElActa := 1
  notificadoAcuerdo := true

example : efectoDelAcuerdo none = .liquidacionTacita := by decide
example : efectoDelAcuerdo (some .confirmarLaLiquidacion) = .liquidacionNotificada := by decide
example : efectoDelAcuerdo (some .ordenarCompletarElExpediente) = .expedienteQueContinua := by decide
example : efectoDelAcuerdo (some .errorEnLaApreciacionDeLosHechos) =
    .audienciaYLiquidacionPosterior := by decide
example : ActaDeConformidad.LiquidacionTacita actaDeConformidadSinAcuerdo := by decide
example : ¬ ActaDeConformidad.LiquidacionTacita actaDeConformidadQueContinua := by decide
example : ¬ ActaDeConformidad.LiquidacionTacita ⟨true, true, 0, false⟩ := by decide
example : ActaDeConformidad.HechosPresuntos actaDeConformidadSinAcuerdo = true := by decide
example : ActaDeConformidad.HechosPresuntos actaDeConformidadQueContinua = true := by decide
example : ActaDeConformidad.HechosPresuntos ⟨true, false, 1, false⟩ = false := by decide

/-- [LGT 156.3] Sin acuerdo notificado en el mes, la liquidación se entiende producida y notificada
conforme a la propuesta del acta. -/
theorem la_conformidad_produce_liquidacion_tacita :
    ActaDeConformidad.LiquidacionTacita actaDeConformidadSinAcuerdo := by decide

/-- [LGT 156.3] La notificación de un acuerdo del órgano competente para liquidar impide la
liquidación tácita, aunque no confirme la propuesta. -/
theorem la_notificacion_del_acuerdo_impide_la_liquidacion_tacita :
    ¬ ActaDeConformidad.LiquidacionTacita actaDeConformidadQueContinua := by decide

/-- [LGT 156.3] Antes de transcurrir el mes no hay liquidación tácita. -/
theorem antes_del_mes_no_hay_liquidacion_tacita :
    ¬ ActaDeConformidad.LiquidacionTacita ⟨true, true, 0, false⟩ := by decide

/-- [LGT 156.3] La conformidad del obligado no ata al órgano competente para liquidar: puede ordenar
completar el expediente o apreciar error en los hechos, y en tal caso no hay liquidación conforme a la
propuesta. -/
theorem la_conformidad_no_ata_al_organo_que_liquida :
    efectoDelAcuerdo (some .ordenarCompletarElExpediente) = .expedienteQueContinua ∧
      efectoDelAcuerdo (some .errorEnLaApreciacionDeLosHechos) =
        .audienciaYLiquidacionPosterior ∧
        efectoDelAcuerdo (some .confirmarLaLiquidacion) = .liquidacionNotificada := by decide

/-- [LGT 156.4] [LGT 188.1.b)] La sanción en las actas de conformidad se reduce en un 30 por ciento,
frente al 65 por ciento del acta con acuerdo. -/
theorem la_conformidad_reduce_un_treinta_por_ciento :
    reduccionDeLaSancion .deConformidad = 3000 ∧ reduccionDeLaSancion .conAcuerdo = 6500 := by decide

/-- [LGT 156.5] Los hechos aceptados en el acta de conformidad se presumen ciertos, y la presunción no
depende de que el órgano competente para liquidar haya dejado de notificar un acuerdo: el apartado
remite al art. 144.2 sin esa condición. Sin conformidad expresa, en cambio, no hay hechos aceptados
que presumir. -/
theorem hechos_aceptados_en_conformidad_se_presumen_ciertos :
    ActaDeConformidad.HechosPresuntos actaDeConformidadSinAcuerdo = true ∧
      ActaDeConformidad.HechosPresuntos actaDeConformidadQueContinua = true ∧
        ActaDeConformidad.HechosPresuntos ⟨true, false, 1, false⟩ = false := by decide

/-! ## Art. 157. Actas de disconformidad -/

/-- [LGT 157.1] [LGT 157.2] [LGT 157.3] [LGT 157.4] Acta de disconformidad: audiencia previa a la
firma, constancia expresa de la disconformidad, plazo de alegaciones y actuaciones complementarias. -/
structure ActaDeDisconformidad where
  /-- Hubo trámite de audiencia con carácter previo a la firma del acta. -/
  audienciaPreviaALaFirma : Bool := true
  /-- La disconformidad con la propuesta consta expresamente en el acta. -/
  constaLaDisconformidad : Bool := true
  /-- Días desde que se extendió el acta o desde su notificación para formular alegaciones. -/
  diasParaAlegaciones : Nat := 15
  /-- El órgano competente para liquidar ha acordado actuaciones complementarias. -/
  actuacionesComplementarias : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 157.2] El acta de disconformidad puede acompañarse de un informe del actuario cuando sea
preciso completar la información recogida en el acta. -/
def admiteInformeDelActuario : Bool := true

/-- [LGT 157.3] El obligado puede formular alegaciones ante el órgano competente para liquidar en el
plazo de quince días desde que se extendió el acta o desde su notificación. -/
def ActaDeDisconformidad.AlegacionesEnPlazo (a : ActaDeDisconformidad) : Prop :=
  a.diasParaAlegaciones ≤ 15

instance (a : ActaDeDisconformidad) : Decidable a.AlegacionesEnPlazo :=
  inferInstanceAs (Decidable (_ ≤ _))

example : ActaDeDisconformidad.AlegacionesEnPlazo ⟨true, true, 15, false⟩ := by decide
example : ¬ ActaDeDisconformidad.AlegacionesEnPlazo ⟨true, true, 16, false⟩ := by decide
example : ActaDeDisconformidad.AlegacionesEnPlazo ⟨true, true, 0, true⟩ := by decide
example : admiteInformeDelActuario = true := by decide

/-- [LGT 157.3] Las alegaciones presentadas a los dieciséis días están fuera del plazo del artículo. -/
theorem alegaciones_a_los_dieciseis_dias_fuera_de_plazo :
    ¬ ActaDeDisconformidad.AlegacionesEnPlazo ⟨true, true, 16, false⟩ := by decide

/-- [LGT 157.3] En el día quince las alegaciones están en plazo. -/
theorem alegaciones_a_los_quince_dias_en_plazo :
    ActaDeDisconformidad.AlegacionesEnPlazo ⟨true, true, 15, false⟩ := by decide

/-- [LGT 157.4] Antes de dictar la liquidación el órgano competente puede acordar actuaciones
complementarias: haber recibido las alegaciones dentro de los quince días no cierra el
procedimiento. -/
theorem las_alegaciones_no_cierran_el_procedimiento :
    ActaDeDisconformidad.AlegacionesEnPlazo ⟨true, true, 15, true⟩ ∧
      (ActaDeDisconformidad.mk true true 15 true).actuacionesComplementarias = true := by decide

/-! ## Art. 158. Aplicación del método de estimación indirecta -/

/-- [LGT 158.1] Informe razonado que acompaña a las actas cuando se aplica el método de estimación
indirecta. -/
structure InformeEstimacionIndirecta where
  /-- Letra a): causas determinantes de la aplicación del método. -/
  causasDeterminantes : Bool := true
  /-- Letra b): situación de la contabilidad y registros obligatorios del obligado. -/
  situacionDeLaContabilidad : Bool := true
  /-- Letra c): justificación de los medios elegidos para determinar bases, rendimientos o cuotas. -/
  justificacionDeLosMediosElegidos : Bool := true
  /-- Letra d): cálculos y estimaciones efectuados. -/
  calculosYEstimaciones : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 158.1] El informe está completo si razona los cuatro extremos de las letras a) a d). -/
def InformeEstimacionIndirecta.Completo (i : InformeEstimacionIndirecta) : Prop :=
  i.causasDeterminantes = true ∧ i.situacionDeLaContabilidad = true ∧
    i.justificacionDeLosMediosElegidos = true ∧ i.calculosYEstimaciones = true

instance (i : InformeEstimacionIndirecta) : Decidable i.Completo :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 158.2] La aplicación del método no requiere acto administrativo previo que lo declare. -/
def requiereActoAdministrativoPrevio : Bool := false

/-- [LGT 158.3] Procedencia de los datos y antecedentes utilizados en la estimación indirecta. -/
inductive FuenteDeLosDatos where
  /-- Letra a): signos, índices y módulos del método de estimación objetiva, preferentes si el
  obligado renunció a ese método. -/
  | signosIndicesYModulos
  /-- Letra b): datos económicos y del proceso productivo del propio obligado. -/
  | datosDelObligado
  /-- Letra c): estudios del sector efectuados con técnicas estadísticas adecuadas. -/
  | estudiosDelSector
  /-- Letra d): muestra de empresas, actividades o productos análogos del mismo año. -/
  | muestraDeEmpresasAnalogas
  deriving Repr, DecidableEq

/-- [LGT 158.3] Identificación de la fuente de los datos: obligatoria en los estudios del sector
(letra c) y en la muestra de empresas análogas (letra d). -/
def identificaLaFuente : FuenteDeLosDatos → Bool
  | .signosIndicesYModulos => false
  | .datosDelObligado => false
  | .estudiosDelSector => true
  | .muestraDeEmpresasAnalogas => true

/-- [LGT 158.3.a)] Base regularizable cuando se parte de los signos, índices y módulos y la
Inspección acredita rendimientos o cuotas superiores: prevalece el importe acreditado. -/
def baseConModulos (porModulos porImporteAcreditado : Centimos) : Centimos :=
  maxCentimos porModulos porImporteAcreditado

/-- [LGT 158.3.b)] Muestreo sobre operaciones de características homogéneas: el promedio de la muestra
se aplica a la totalidad de las operaciones del período comprobado en tres supuestos —que el obligado
no aporte información, que aporte información incorrecta o insuficiente, o que se descubra la
existencia de incorrecciones reiteradas en una muestra de dichas operaciones—, salvo que el obligado
acredite causas específicas que justifiquen la improcedencia de dicha proporción. -/
def extiendeElPromedioDeLaMuestra (informacionAportada informacionCorrecta : Bool)
    (incorreccionesReiteradas : Bool) (causasEspecificasAcreditadas : Bool) : Bool :=
  (!informacionAportada || !informacionCorrecta || incorreccionesReiteradas) &&
    !causasEspecificasAcreditadas

/-- [LGT 158.4] Partes de la obligación que pueden determinarse por estimación indirecta en la
imposición directa: ventas y prestaciones, compras y gastos, o el rendimiento neto. -/
inductive ParteEstimable where
  | ventasYPrestaciones
  | comprasYGastos
  | rendimientoNeto
  deriving Repr, DecidableEq

/-- [LGT 158.4] La estimación indirecta puede referirse solo a las ventas y prestaciones si las
compras y gastos están suficientemente acreditados, solo a las compras y gastos si lo están las
ventas, o al conjunto. -/
def partesEstimables (ventasAcreditadas comprasAcreditadas : Bool) : List ParteEstimable :=
  if ventasAcreditadas && comprasAcreditadas then []
  else if ventasAcreditadas then [.comprasYGastos]
  else if comprasAcreditadas then [.ventasYPrestaciones]
  else [.ventasYPrestaciones, .comprasYGastos, .rendimientoNeto]

/-- [LGT 158.4] Cuota estimada soportada y deducible en la imposición sobre el consumo: solo en la
cuantía en que se aprecie la repercusión y el soporte efectivo del impuesto. -/
def cuotaSoportadaDeducible (cuotasRepercutidas : Centimos) (repercusionApreciada : Bool) : Centimos :=
  if repercusionApreciada then cuotasRepercutidas else 0

/-- [LGT 158.4] Ningún gasto o cuota soportada de un ejercicio regularizado por estimación indirecta
puede deducirse en otro ejercicio. -/
def deducibleEnOtroEjercicio : Bool := false

/-- [LGT 158.5] Reparto lineal de la cuota anual estimada entre los periodos de liquidación de los
tributos con periodo inferior al año. -/
def repartoLineal (cuota : Centimos) (periodos : Nat) : Centimos :=
  if periodos = 0 then 0 else cuota / periodos

/-- [LGT 158.5] Reparto distinto del lineal cuando el obligado justifica que procede un reparto
temporal diferente. -/
def procedeRepartoDistinto (justificadoPorElObligado : Bool) : Bool :=
  justificadoPorElObligado

/-- Informe de estimación indirecta completo. -/
def informeCompleto : InformeEstimacionIndirecta where
  causasDeterminantes := true
  situacionDeLaContabilidad := true
  justificacionDeLosMediosElegidos := true
  calculosYEstimaciones := true

example : InformeEstimacionIndirecta.Completo informeCompleto := by decide
example : ¬ InformeEstimacionIndirecta.Completo ⟨true, true, false, true⟩ := by decide
example : requiereActoAdministrativoPrevio = false := by decide
example : identificaLaFuente .estudiosDelSector = true := by decide
example : identificaLaFuente .muestraDeEmpresasAnalogas = true := by decide
example : identificaLaFuente .datosDelObligado = false := by decide
example : baseConModulos (euros 100) (euros 300) = euros 300 := by decide
example : baseConModulos (euros 300) (euros 100) = euros 300 := by decide
example : extiendeElPromedioDeLaMuestra false true false false = true := by decide
example : extiendeElPromedioDeLaMuestra false true false true = false := by decide
example : extiendeElPromedioDeLaMuestra false false false false = true := by decide
example : extiendeElPromedioDeLaMuestra true true true false = true := by decide
example : extiendeElPromedioDeLaMuestra true true false false = false := by decide
example : extiendeElPromedioDeLaMuestra true true false true = false := by decide
example : partesEstimables false false = [.ventasYPrestaciones, .comprasYGastos, .rendimientoNeto] := by
  decide
example : partesEstimables true false = [.comprasYGastos] := by decide
example : partesEstimables false true = [.ventasYPrestaciones] := by decide
example : partesEstimables true true = [] := by decide
example : cuotaSoportadaDeducible (euros 210) false = 0 := by decide
example : cuotaSoportadaDeducible (euros 210) true = euros 210 := by decide
example : deducibleEnOtroEjercicio = false := by decide
example : repartoLineal (euros 1200) 4 = euros 300 := by decide
example : repartoLineal (euros 1200) 0 = 0 := by decide
example : procedeRepartoDistinto true = true := by decide

/-- [LGT 158.1] El informe de estimación indirecta ha de razonar los cuatro extremos; si falta la
justificación de los medios elegidos, no está completo. -/
theorem el_informe_exige_justificar_los_medios :
    ¬ InformeEstimacionIndirecta.Completo ⟨true, true, false, true⟩ := by decide

/-- [LGT 158.2] La estimación indirecta no requiere acto administrativo previo que la declare. -/
theorem la_estimacion_indirecta_no_exige_acto_previo :
    requiereActoAdministrativoPrevio = false := by decide

/-- [LGT 158.3.a)] Si la Inspección acredita un importe superior al de los módulos, se regulariza por
el importe acreditado. -/
theorem prevalece_el_importe_acreditado (modulos acreditado : Centimos)
    (h : modulos ≤ acreditado) : baseConModulos modulos acreditado = acreditado := by
  unfold baseConModulos maxCentimos
  rw [ite_eq_left h]

/-- [LGT 158.3.a)] La base por módulos solo se mantiene si no se acredita un importe superior. -/
theorem los_modulos_no_limitan_la_base (modulos acreditado : Centimos) :
    modulos ≤ baseConModulos modulos acreditado :=
  maxCentimos_ge_izquierda modulos acreditado

/-- [LGT 158.3.b)] El promedio de la muestra se extiende a todo el período cuando el obligado no
aporta información y no acredita causas específicas. -/
theorem el_muestreo_se_extiende_sin_causas_especificas :
    extiendeElPromedioDeLaMuestra false true false false = true := by decide

/-- [LGT 158.3.b)] Las causas específicas acreditadas por el obligado impiden extender el promedio. -/
theorem las_causas_especificas_impiden_el_promedio :
    extiendeElPromedioDeLaMuestra false true false true = false := by decide

/-- [LGT 158.3.b)] El supuesto de las incorrecciones reiteradas es independiente de los de la
información no aportada o incorrecta: descubiertas incorrecciones reiteradas en una muestra de las
operaciones, el promedio se extiende aunque el obligado haya aportado información, esta sea correcta y
no haya causas específicas que lo impidan. -/
theorem las_incorrecciones_reiteradas_hacen_el_muestreo :
    extiendeElPromedioDeLaMuestra true true true false = true := by decide

/-- [LGT 158.3.b)] Con información aportada, correcta y sin incorrecciones reiteradas, no hay
muestreo: no concurre ninguno de los tres supuestos del artículo. -/
theorem con_informacion_correcta_no_hay_muestreo (causasEspecificasAcreditadas : Bool) :
    extiendeElPromedioDeLaMuestra true true false causasEspecificasAcreditadas = false := by
  cases causasEspecificasAcreditadas <;> decide

/-- [LGT 158.4] Acreditadas las ventas y prestaciones, la estimación indirecta se limita a las compras
y gastos. -/
theorem con_ventas_acreditadas_solo_se_estiman_las_compras_y_gastos :
    partesEstimables true false = [.comprasYGastos] := by decide

/-- [LGT 158.4] Sin repercusión apreciada, la cuota estimada soportada y deducible es cero. -/
theorem sin_repercusion_no_hay_cuota_deducible :
    cuotaSoportadaDeducible (euros 210) false = 0 := by decide

/-- [LGT 158.4] Ningún gasto de un ejercicio regularizado por estimación indirecta se deduce en otro
ejercicio. -/
theorem nada_deducible_en_otro_ejercicio : deducibleEnOtroEjercicio = false := by decide

/-- [LGT 158.5] El reparto lineal entre periodos no supera la cuota anual estimada. -/
theorem el_reparto_lineal_no_supera_la_cuota (cuota : Centimos) (periodos : Nat) :
    repartoLineal cuota periodos * periodos ≤ cuota := by
  unfold repartoLineal
  split
  · simp
  · exact Nat.div_mul_le_self cuota periodos

/-- [LGT 158.5] Con cuatro periodos de liquidación, una cuota anual de 1.200 € se reparte en 300 €
por periodo. -/
theorem reparto_lineal_por_periodos : repartoLineal (euros 1200) 4 = euros 300 := by decide

/-! ## Art. 159. Informe preceptivo del conflicto en la aplicación de la norma -/

/-- [LGT 159.1] Comisión consultiva: dos representantes del órgano competente para contestar las
consultas tributarias escritas, uno de ellos Presidente, y dos representantes de la Administración
tributaria actuante. -/
structure ComisionConsultiva where
  representantesDelOrganoDeConsultas : Nat := 2
  representantesDeLaAdministracionActuante : Nat := 2
  deriving Repr, DecidableEq

/-- [LGT 159.1] La Comisión consultiva está bien constituida con dos representantes de cada lado. -/
def ComisionConsultiva.BienConstituida (c : ComisionConsultiva) : Prop :=
  c.representantesDelOrganoDeConsultas = 2 ∧ c.representantesDeLaAdministracionActuante = 2

instance (c : ComisionConsultiva) : Decidable c.BienConstituida :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 159.3] Para el cómputo del plazo del procedimiento inspector se tiene en cuenta la
suspensión del art. 150.3. -/
def laRemisionDel159_3SuspendeElPlazo : Bool := true

/-- [LGT 159.4] Plazo máximo para emitir el informe: tres meses desde la remisión del expediente,
ampliables en un mes mediante acuerdo motivado. -/
def plazoDelInformeEnMeses (ampliacionAcordada : Nat) : Nat :=
  3 + ampliacionAcordada

/-- [LGT 159.1] [LGT 159.2] [LGT 159.4] [LGT 159.5] [LGT 159.6] [LGT 159.7] Expediente de conflicto en
la aplicación de la norma tributaria. -/
structure ExpedienteDeConflicto where
  comision : ComisionConsultiva := {}
  /-- El informe emitido por la Comisión consultiva es favorable a la declaración del conflicto. -/
  informeFavorable : Bool := false
  /-- Días concedidos al interesado para alegaciones y pruebas. -/
  diasParaAlegaciones : Nat := 15
  /-- Meses de ampliación acordados motivadamente por la Comisión. -/
  ampliacionAcordada : Nat := 0
  /-- El informe se ha emitido dentro del plazo máximo. -/
  informeEmitidoEnPlazo : Bool := true
  /-- Se ha reanudado el cómputo del plazo de las actuaciones inspectoras. -/
  reanudadoElComputo : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 159.1] La inspección solo puede declarar el conflicto en la aplicación de la norma si hay
informe favorable de la Comisión consultiva. -/
def ExpedienteDeConflicto.PuedeDeclararseElConflicto (e : ExpedienteDeConflicto) : Bool :=
  e.informeFavorable

/-- [LGT 159.6] El informe de la Comisión consultiva vincula al órgano de inspección sobre la
declaración del conflicto en la aplicación de la norma. -/
def elInformeVincularAlOrganoDeInspeccion : Bool := true

/-- [LGT 159.2] El interesado dispone de quince días para alegaciones y pruebas. -/
def ExpedienteDeConflicto.AlegacionesEnPlazo (e : ExpedienteDeConflicto) : Prop :=
  e.diasParaAlegaciones ≤ 15

instance (e : ExpedienteDeConflicto) : Decidable e.AlegacionesEnPlazo :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [LGT 159.4] La ampliación del plazo del informe no puede exceder de un mes. -/
def ExpedienteDeConflicto.AmpliacionAjustada (e : ExpedienteDeConflicto) : Prop :=
  e.ampliacionAcordada ≤ 1

instance (e : ExpedienteDeConflicto) : Decidable e.AmpliacionAjustada :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [LGT 159.5] Transcurrido el plazo sin informe, se reanuda el cómputo del plazo de las actuaciones
inspectoras, aunque se mantiene la obligación de emitirlo. -/
def seReanudaElComputoDelPlazo (informeEmitidoEnPlazo : Bool) : Bool :=
  !informeEmitidoEnPlazo

/-- [LGT 159.7] El informe y los demás actos dictados en aplicación del artículo no son susceptibles
de recurso o reclamación. -/
def elInformeEsRecurrible : Bool := false

/-- [LGT 159.7] La procedencia de la declaración del conflicto puede plantearse al impugnar los actos
y liquidaciones resultantes de la comprobación. -/
def laProcedenciaSePlanteaContraLaLiquidacion : Bool := true

example : ComisionConsultiva.BienConstituida ⟨2, 2⟩ := by decide
example : ¬ ComisionConsultiva.BienConstituida ⟨3, 2⟩ := by decide
example : ¬ ComisionConsultiva.BienConstituida ⟨2, 1⟩ := by decide
example : laRemisionDel159_3SuspendeElPlazo = true := by decide
example : plazoDelInformeEnMeses 0 = 3 := by decide
example : plazoDelInformeEnMeses 1 = 4 := by decide
example : (ExpedienteDeConflicto.mk {} false 15 1 true false).AmpliacionAjustada := by decide
example : ¬ (ExpedienteDeConflicto.mk {} false 15 2 true false).AmpliacionAjustada := by decide
example : (ExpedienteDeConflicto.mk {} false 15 0 true false).AlegacionesEnPlazo := by decide
example : ¬ (ExpedienteDeConflicto.mk {} false 16 0 true false).AlegacionesEnPlazo := by decide
example : seReanudaElComputoDelPlazo false = true := by decide
example : seReanudaElComputoDelPlazo true = false := by decide

/-- [LGT 159.1] La Comisión consultiva se compone de dos representantes de cada lado: con tres
representantes del órgano de consultas no está bien constituida. -/
theorem la_comision_tiene_dos_representantes_de_cada_lado :
    ComisionConsultiva.BienConstituida ⟨2, 2⟩ ∧ ¬ ComisionConsultiva.BienConstituida ⟨3, 2⟩ := by
  decide

/-- [LGT 159.2] Las alegaciones se presentan en el plazo de quince días. -/
theorem alegaciones_del_conflicto_en_quince_dias :
    (ExpedienteDeConflicto.mk {} false 15 0 true false).AlegacionesEnPlazo ∧
      ¬ (ExpedienteDeConflicto.mk {} false 16 0 true false).AlegacionesEnPlazo := by decide

/-- [LGT 159.4] El plazo del informe es de tres meses, ampliable en uno, y nunca pasa de cuatro. -/
theorem el_plazo_del_informe_no_pasa_de_cuatro_meses (ampliacion : Nat) (h : ampliacion ≤ 1) :
    plazoDelInformeEnMeses ampliacion ≤ 4 := by
  unfold plazoDelInformeEnMeses
  exact Nat.add_le_add_left h 3

/-- [LGT 159.4] Una ampliación de dos meses excede el límite del artículo. -/
theorem la_ampliacion_de_dos_meses_excede :
    ¬ (ExpedienteDeConflicto.mk {} false 15 2 true false).AmpliacionAjustada := by decide

/-- [LGT 159.1] Sin informe favorable no puede declararse el conflicto, y con él sí. -/
theorem sin_informe_favorable_no_hay_conflicto :
    (ExpedienteDeConflicto.mk {} false 15 0 true false).PuedeDeclararseElConflicto = false ∧
      (ExpedienteDeConflicto.mk {} true 15 0 true false).PuedeDeclararseElConflicto = true := by
  decide

/-- [LGT 159.6] El informe vincula al órgano de inspección: la declaración del conflicto depende de él
y no de la apreciación del actuario. -/
theorem el_informe_vincula_al_organo_de_inspeccion :
    elInformeVincularAlOrganoDeInspeccion = true ∧
      (ExpedienteDeConflicto.mk {} false 15 0 true false).PuedeDeclararseElConflicto = false := by
  decide

/-- [LGT 159.5] Sin informe dentro del plazo se reanuda el cómputo del plazo de las actuaciones
inspectoras, sin que decaiga la obligación de emitirlo. -/
theorem sin_informe_se_reanuda_el_computo :
    seReanudaElComputoDelPlazo false = true ∧ seReanudaElComputoDelPlazo true = false := by decide

/-- [LGT 159.7] El informe no es recurrible, pero la procedencia del conflicto puede plantearse contra
la liquidación que resulte de la comprobación. -/
theorem el_informe_no_es_recurrible_pero_si_la_procedencia :
    elInformeEsRecurrible = false ∧ laProcedenciaSePlanteaContraLaLiquidacion = true := by decide

end LeyEspanola.LGT.Inspeccion
