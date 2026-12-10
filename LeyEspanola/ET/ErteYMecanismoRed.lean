import LeyEspanola.Nucleo.Tiempo

/-!
# Estatuto de los Trabajadores. ERTE por causas ETOP y fuerza mayor; Mecanismo RED (arts. 47 y 47 bis)

Texto de partida: texto refundido de la Ley del Estatuto de los Trabajadores, aprobado por el Real
Decreto Legislativo 2/2015, de 23 de octubre, consolidado en `fuentes/es/BOE-A-2015-11430.md`. Los
dos preceptos están en la redacción del Real Decreto-ley 32/2021, de 28 de diciembre (que reescribió
el art. 47 e introdujo el art. 47 bis), con la modificación del art. 47.6 por la disposición final
2.2 del Real Decreto-ley 8/2024, de 28 de noviembre, y la corrección de errores publicada en el BOE
de 19 de enero de 2022.

Se formaliza:
* el objeto del ERTE: reducción temporal de jornada o suspensión temporal de contratos por causa
  ETOP «de carácter temporal» ([ET 47.1]);
* la apreciación de las cuatro causas, con la disminución persistente de ingresos —dos trimestres
  consecutivos por debajo del mismo trimestre del año anterior— y el carácter ejemplar de las
  enumeraciones («casos tales como», «entre otros») ([ET 47.2]);
* el periodo de consultas (quince días, siete por debajo de cincuenta personas de plantilla), la
  comisión negociadora única de trece miembros por parte, el plazo de constitución de la comisión
  representativa (cinco días, diez si algún centro afectado no tiene representación legal), la
  mayoría del acuerdo, la presunción de concurrencia de la causa, los cuatro vicios que permiten
  impugnarlo, la caducidad del procedimiento, los efectos de la decisión y la reclamación ante la
  jurisdicción social ([ET 47.3]);
* la prórroga de la medida: consultas de cinco días, comunicación de la decisión en siete y efectos
  al día siguiente ([ET 47.4]);
* la fuerza mayor temporal: solicitud con medios de prueba, informe de la Inspección que se
  pronuncia sobre la concurrencia, resolución en cinco días que solo constata, silencio positivo y
  nueva autorización si la fuerza mayor se mantiene ([ET 47.5]);
* la fuerza mayor por impedimentos o limitaciones decididos por la autoridad pública, con su
  particularidad de que el informe de la Inspección no es preceptivo ([ET 47.6]);
* las normas comunes: reducción entre el diez y el setenta por ciento sobre cualquier base,
  comunicación de tres extremos, desafectación y reafectación, prohibición de horas extraordinarias,
  nuevas externalizaciones y nuevas contrataciones con su excepción formativa, y las remisiones a la
  LGSS ([ET 47.7]);
* la activación del Mecanismo RED por el Consejo de Ministros, sus dos modalidades con la duración
  máxima de cada una y el plan de recualificación de la sectorial ([ET 47bis.1], [ET 47bis.2]);
* la solicitud empresarial, el periodo de consultas del art. 47.3 y la resolución con silencio
  positivo ([ET 47bis.3], [ET 47bis.4]);
* las normas comunes del Mecanismo y el Fondo RED ([ET 47bis.5], [ET 47bis.6]).

No formalizado (y por qué):
- [ET 47.7] no formalizado en parte: los beneficios en materia de cotización y la prestación por
  desempleo se remiten a la disposición adicional cuadragésima cuarta y al art. 267 de la LGSS; el
  modelo registra la condición que el Estatuto añade (mantenimiento en el empleo) y la norma
  aplicable, pero no reproduce cuantías ni bases de cotización de otro texto legal.
- [ET 47bis.5] no formalizado en parte: la protección social se remite a la disposición adicional
  cuadragésima primera de la LGSS y el control a la colaboración entre la Inspección de Trabajo y el
  Servicio Público de Empleo Estatal; el modelo comprueba que concurren esos extremos, no el
  contenido de la colaboración ni el alcance de las prestaciones.
- [ET 47.3] no formalizado en parte: la intervención como interlocutores de los sujetos del art.
  41.4 se toma como representación legal acreditada; la sustitución del periodo de consultas por
  mediación o arbitraje se modela como dato booleano, porque el procedimiento aplicable es el del
  convenio o acuerdo de empresa y no el del Estatuto.

Simplificaciones:
* Todos los plazos se cuentan en días como número, sin distinguir hábiles de naturales. Solo el
  art. 47bis.4 dice «siete días naturales»; los demás dicen «días».
  Caso: un periodo de consultas de quince días que incluye cuatro domingos se cuenta como quince,
  aunque en jornada hábil serían once.
  Fuente: art. 47.3, párrafo primero («duración no superior a quince días»); art. 47bis.4, párrafo
  segundo («siete días naturales»).
* La duración máxima de las modalidades del Mecanismo RED se mide en meses: el año de la modalidad
  cíclica y el de la sectorial son doce meses, y cada prórroga, seis.
  Caso: la modalidad sectorial activada con dos prórrogas dura veinticuatro meses y no más, porque
  la tercera no cabe aunque el Acuerdo del Consejo de Ministros la prevea.
  Fuente: art. 47bis.1, letras a) y b).
* La comisión representativa se modela por su plazo de constitución y por si quedó constituida antes
  de la comunicación de apertura: el precepto no dice cuántos miembros tiene ni cómo se eligen, y
  remite a lo que se determine reglamentariamente.
  Caso: una plantilla de cuarenta y nueve personas, sin representación legal en ninguno de sus dos
  centros, dispone de diez días para constituir la comisión.
  Fuente: art. 47.3, párrafos quinto y sexto.
* El acuerdo del periodo de consultas se modela con cuatro cifras (conformes, miembros,
  representadas por los conformes y plantilla afectada) en lugar de reconstruir la elección de los
  representantes.
  Caso: nueve representantes, cinco conformes que representan a sesenta de cien personas afectadas:
  hay acuerdo; los mismos cinco representando a cuarenta, no.
  Fuente: art. 47.3, párrafo noveno.
* La reducción de jornada se modela como porcentaje entero entre diez y setenta, sin reconstruir la
  jornada diaria, semanal, mensual o anual de cada convenio: la base solo se registra como dato.
  Caso: una reducción del diez por ciento sobre jornada anual es válida; una del cinco por ciento,
  no; una del cien por cien tampoco, porque es suspensión.
  Fuente: art. 47.7, letra a).

Interpretaciones:
* El art. 47.2 enumera las causas económicas «en casos tales como» y las demás «entre otros»: la
  enumeración es ejemplar, y por eso el modelo admite que la situación negativa o el cambio se
  acrediten por otros medios, con un dato propio (`otrosMedios`, `otroCambio`) en lugar de exigir
  uno de los supuestos enumerados.
  Caso: una empresa sin pérdidas y con ventas crecientes que acredita la caída de su cartera de
  pedidos por informes de auditoría: con la enumeración ejemplar concurre la causa económica.
  Fuente: art. 47.2, párrafos primero y segundo («en casos tales como», «entre otros»).
* El art. 47.3 exige para el acuerdo la conformidad de la mayoría de los representantes y, «siempre
  que, en ambos casos, representen a la mayoría de las personas trabajadoras del centro o centros de
  trabajo afectados»: el modelo pide las dos mayorías a la vez, no una de ellas.
  Caso: cinco de nueve representantes que solo llevan cuarenta de cien personas afectadas: no hay
  acuerdo, aunque la mayoría de los representantes lo respalde.
  Fuente: art. 47.3, párrafo noveno.
* El art. 47.5 dice que la resolución «deberá limitarse, en su caso, a constatar la existencia de la
  fuerza mayor», y que corresponde a la empresa la decisión sobre la reducción o suspensión: el
  modelo separa la constatación administrativa de la decisión empresarial y solo la primera es
  condición del expediente.
  Caso: la autoridad laboral constata la fuerza mayor y la empresa decide suspender solo a la mitad
  de la plantilla: el expediente está autorizado y la extensión la fija la empresa.
  Fuente: art. 47.5, párrafo quinto.
* El art. 47.4 no exige acuerdo en el periodo de consultas de la prórroga: solo que la necesidad se
  trate en él y que la decisión se comunique a la autoridad laboral. El modelo no condiciona la
  prórroga al acuerdo, sino al cumplimiento de los plazos.
  Caso: la empresa propone la prórroga, el periodo de consultas de cinco días acaba sin acuerdo y la
  decisión se comunica a los seis días: la prórroga es conforme.
  Fuente: art. 47.4, párrafo primero.
* El art. 47bis.4 dice que, transcurrido el plazo de siete días sin pronunciamiento expreso, «se
  entenderá autorizada la medida», sin distinguir si hubo acuerdo: el modelo hace que el silencio
  autorice también sin acuerdo.
  Caso: periodo de consultas sin acuerdo, la autoridad laboral no resuelve en siete días y la empresa
  aplica la reducción al octavo: la medida está autorizada.
  Fuente: art. 47bis.4, párrafo segundo.

Dudas:
* El art. 47.5 no fija plazo para el informe de la Inspección de Trabajo y Seguridad Social: solo
  dice que se solicitará «antes de dictar resolución» y que deberá pronunciarse sobre la concurrencia
  de la fuerza mayor. El único plazo de cinco días del apartado es el de la resolución. El modelo
  registra el informe como preceptivo y previo, sin inventarle plazo.
  Caso: la autoridad laboral dicta resolución al quinto día sin haber recibido el informe: la
  resolución no cumple el art. 47.5, porque el informe había de ser previo.
  Fuente: art. 47.5, párrafos cuarto y quinto; el art. 51.7 tampoco fija plazo para el informe.
* El art. 47.4 no dice qué ocurre si el periodo de consultas de la prórroga termina sin acuerdo ni
  si la prórroga necesita una nueva comunicación a la representación legal. El modelo se limita a los
  tres extremos que el precepto fija (cinco días, siete días y efectos al día siguiente).
  Caso: prórroga comunicada a la representación con la que se negoció el periodo inicial, sin acuerdo
  y con decisión comunicada en plazo.
  Fuente: art. 47.4, párrafos primero y segundo.

Fricciones:
* El art. 47bis.3 dice que el procedimiento del Mecanismo RED «se tramitará de acuerdo con lo previsto
  en el artículo 47.5» —que es el de la fuerza mayor, con resolución en cinco días y constatación— y
  el art. 47bis.4 le da un procedimiento propio, con informe de la Inspección en siete días y
  resolución en siete días naturales. El modelo toma los plazos del 47bis.4, que es el precepto
  específico, y registra la remisión al 47.5 como tal.
  Caso: la autoridad laboral resuelve el octavo día: con los plazos del 47bis.4 hay silencio positivo
  y la medida queda autorizada; con los del 47.5, el plazo habría vencido el quinto día.
  Fuente: art. 47bis.3, párrafo segundo, y art. 47bis.4, párrafos primero y segundo.
-/

namespace LeyEspanola.ET.ErteYMecanismoRed

open LeyEspanola

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 47.7.d: la excepción a la prohibición —que las personas en suspensión o reducción «no
  puedan, por formación, capacitación u otras razones objetivas y justificadas, desarrollar las
  funciones encomendadas»— se enuncia para las «nuevas contrataciones o externalizaciones», no para
  las horas extraordinarias. `false` = no alcanza a las horas extraordinarias, que es la lectura
  literal adoptada; `true` = las alcanza también.
  Caso: un centro con una persona en suspensión que no puede cubrir el puesto de un electricista: con
  `false` la empresa no puede cubrirlo con horas extraordinarias de otra persona; con `true`, sí.
  Fuente: art. 47.7.d, párrafo primero, que nombra solo «nuevas contrataciones o externalizaciones»
  al abrir la excepción. -/
  excepcionDeProhibicionAlcanzaHorasExtra : Bool := false
  /-- Art. 47.6: la imposibilidad de acceder al centro de trabajo es fuerza mayor «transcurridos los
  cuatro días previstos en el artículo 37.3.g)». `false` = hacen falta más de cuatro días, que es la
  lectura adoptada, porque durante el permiso esas circunstancias «no serán constitutivas de fuerza
  mayor»; `true` = basta con cuatro.
  Caso: cuatro días exactos de imposibilidad sin trabajo a distancia posible: con `false` seguimos en
  el permiso del art. 37.3.g) y no hay ERTE; con `true`, ya hay fuerza mayor.
  Fuente: art. 47.6, párrafos segundo y tercero, y art. 37.3.g) («hasta cuatro días»). -/
  imposibilidadDeAccesoDesdeElCuartoDia : Bool := false

/-! ## Las vías de reducción o suspensión -/

/-- [ET 47.1] [ET 47.5] [ET 47.6] [ET 47bis.1] Las cuatro vías por las que la empresa puede reducir
temporalmente la jornada o suspender temporalmente los contratos. -/
inductive Via where
  /-- Arts. 47.1 a 47.4: causas económicas, técnicas, organizativas o de producción. -/
  | etop
  /-- Art. 47.5: fuerza mayor temporal. -/
  | fuerzaMayor
  /-- Art. 47.6: fuerza mayor por impedimentos o limitaciones decididos por la autoridad pública. -/
  | fuerzaMayorPorAutoridad
  /-- Art. 47 bis: Mecanismo RED de Flexibilidad y Estabilización del Empleo. -/
  | mecanismoRed
  deriving Repr, DecidableEq

/-- [ET 47.3] [ET 47.5] [ET 47bis.4] ¿Hace falta resolución de la autoridad laboral para aplicar la
medida? En el ERTE por causas ETOP no: la empresa decide y comunica, y la medida surte efectos desde
esa comunicación. En la fuerza mayor la autoridad constata y en el Mecanismo RED autoriza. -/
def requiereAutorizacion : Via → Prop
  | .etop => False
  | .fuerzaMayor => True
  | .fuerzaMayorPorAutoridad => True
  | .mecanismoRed => True

instance (v : Via) : Decidable (requiereAutorizacion v) := by
  cases v <;> unfold requiereAutorizacion <;> infer_instance

/-- [ET 47.3] El ERTE por causas ETOP no pasa por resolución administrativa. -/
theorem el_erte_etop_no_necesita_autorizacion : ¬ requiereAutorizacion .etop := by decide

/-- [ET 47.5] [ET 47bis.4] En cambio, la fuerza mayor y el Mecanismo RED sí. -/
theorem la_fuerza_mayor_y_el_red_necesitan_autorizacion :
    requiereAutorizacion .fuerzaMayor ∧ requiereAutorizacion .mecanismoRed := by decide

/-! ## Objeto del ERTE (art. 47.1) -/

/-- [ET 47.1] Las dos medidas que el precepto permite adoptar. -/
inductive Medida where
  /-- Reducción temporal de la jornada de trabajo. -/
  | reduccionDeJornada
  /-- Suspensión temporal de los contratos de trabajo. -/
  | suspensionDeContratos
  deriving Repr, DecidableEq

/-- [ET 47.2] Las causas económicas, técnicas, organizativas o de producción. -/
inductive CausaETOP where
  | economica
  | tecnica
  | organizativa
  | productiva
  deriving Repr, DecidableEq

/-- [ET 47.1] Medida pretendida por la empresa y causa que la motiva. -/
structure MedidaETOP where
  medida : Medida
  causa : CausaETOP
  /-- La causa es «de carácter temporal». -/
  causaTemporal : Bool
  deriving Repr, DecidableEq

/-- [ET 47.1] La reducción o suspensión por causa ETOP solo cabe si la causa es de carácter
temporal; si no lo es, el art. 47 no la ampara. -/
def MedidaETOP.Procede (m : MedidaETOP) : Prop := m.causaTemporal = true

instance (m : MedidaETOP) : Decidable m.Procede := inferInstanceAs (Decidable (_ = true))

/-- [ET 47.1] Una suspensión de contratos por causa económica de carácter temporal. -/
example : (MedidaETOP.mk .suspensionDeContratos .economica true).Procede := by decide

/-- [ET 47.1] Una reducción de jornada cuya causa no es temporal queda fuera del art. 47. -/
theorem sin_caracter_temporal_no_hay_erte (m : MedidaETOP) (h : m.causaTemporal = false) :
    ¬ m.Procede := by
  intro hm
  simp [MedidaETOP.Procede, h] at hm

/-- [ET 47.1] No hay una tercera medida: o reducción de jornada o suspensión de contratos. -/
theorem solo_dos_medidas (m : Medida) :
    m = .reduccionDeJornada ∨ m = .suspensionDeContratos := by
  cases m <;> simp

/-! ## Las causas del art. 47.2 -/

/-- [ET 47.2] Ingresos ordinarios o ventas por trimestre: los cuatro del año anterior y los cuatro
del año en curso, en orden. -/
structure Ventas where
  anioAnterior : List Nat := []
  anioActual : List Nat := []
  deriving Repr, DecidableEq

/-- [ET 47.2] Nivel de ingresos ordinarios o ventas del trimestre `t` (de 1 a 4) del año anterior. -/
def Ventas.trimestreAnterior (v : Ventas) (t : Nat) : Nat := v.anioAnterior.getD (t - 1) 0

/-- [ET 47.2] Nivel de ingresos ordinarios o ventas del trimestre `t` (de 1 a 4) del año en curso. -/
def Ventas.trimestreActual (v : Ventas) (t : Nat) : Nat := v.anioActual.getD (t - 1) 0

/-- [ET 47.2] Disminución persistente: durante dos trimestres consecutivos, el nivel de ingresos
ordinarios o ventas de cada trimestre es inferior al registrado en el mismo trimestre del año
anterior. `t` es el primero de los dos trimestres, que han de caber en el mismo año (de 1 a 3). -/
def DisminucionPersistenteEn (v : Ventas) (t : Nat) : Prop :=
  1 ≤ t ∧ t ≤ 3 ∧ v.trimestreActual t < v.trimestreAnterior t ∧
    v.trimestreActual (t + 1) < v.trimestreAnterior (t + 1)

instance (v : Ventas) (t : Nat) : Decidable (DisminucionPersistenteEn v t) := by
  unfold DisminucionPersistenteEn
  infer_instance

/-- [ET 47.2] La disminución es persistente si lo es en algún par de trimestres consecutivos del año
en curso. -/
def DisminucionPersistente (v : Ventas) : Prop :=
  DisminucionPersistenteEn v 1 ∨ DisminucionPersistenteEn v 2 ∨ DisminucionPersistenteEn v 3

instance (v : Ventas) : Decidable (DisminucionPersistente v) :=
  inferInstanceAs (Decidable (_ ∨ _ ∨ _))

/-- [ET 47.2] Ventas que caen en el segundo y el tercer trimestre del año en curso respecto de los
mismos trimestres del anterior. -/
def ventasEnCaida : Ventas :=
  { anioAnterior := [100, 100, 100, 100], anioActual := [110, 90, 95, 120] }

/-- [ET 47.2] Ventas que caen en un solo trimestre. -/
def ventasConUnaCaida : Ventas :=
  { anioAnterior := [100, 100, 100, 100], anioActual := [110, 90, 105, 120] }

/-- [ET 47.2] Ventas que caen en dos trimestres no consecutivos. -/
def ventasConDosCaidasSueltas : Ventas :=
  { anioAnterior := [100, 100, 100, 100], anioActual := [90, 105, 80, 120] }

/-- [ET 47.2] Dos trimestres consecutivos por debajo del mismo trimestre del año anterior: la
disminución es persistente. -/
example : DisminucionPersistente ventasEnCaida := by decide

/-- [ET 47.2] Un solo trimestre de caída no basta, aunque sea fuerte. -/
example : ¬ DisminucionPersistente ventasConUnaCaida := by decide

/-- [ET 47.2] Dos caídas separadas tampoco: la persistencia exige que los trimestres sean
consecutivos. -/
theorem dos_caidas_sueltas_no_son_persistentes : ¬ DisminucionPersistente ventasConDosCaidasSueltas :=
  by decide

/-- [ET 47.2] La persistencia exige un par de trimestres consecutivos: del enunciado salen los dos
descensos y el trimestre en que empiezan. -/
theorem persistente_son_dos_trimestres_consecutivos (v : Ventas) (h : DisminucionPersistente v) :
    ∃ t, 1 ≤ t ∧ t ≤ 3 ∧ v.trimestreActual t < v.trimestreAnterior t ∧
      v.trimestreActual (t + 1) < v.trimestreAnterior (t + 1) := by
  rcases h with h | h | h
  · exact ⟨1, h⟩
  · exact ⟨2, h⟩
  · exact ⟨3, h⟩

/-- [ET 47.2] Si ningún trimestre baja respecto del mismo trimestre del año anterior, no hay
disminución persistente, por muchos trimestres que se miren. -/
theorem sin_caidas_no_hay_persistencia (v : Ventas)
    (h : ∀ t, 1 ≤ t → t ≤ 4 → v.trimestreAnterior t ≤ v.trimestreActual t) :
    ¬ DisminucionPersistente v := by
  intro hp
  rcases hp with h1 | h2 | h3
  · exact absurd h1.2.2.2 (Nat.not_lt.mpr (h 2 (by decide) (by decide)))
  · exact absurd h2.2.2.2 (Nat.not_lt.mpr (h 3 (by decide) (by decide)))
  · exact absurd h3.2.2.2 (Nat.not_lt.mpr (h 4 (by decide) (by decide)))

/-- [ET 47.2] Datos con los que se aprecia la causa económica. -/
structure DatosEconomicos where
  /-- Hay pérdidas actuales. -/
  perdidasActuales : Bool := false
  /-- Hay pérdidas previstas. -/
  perdidasPrevistas : Bool := false
  /-- Ingresos ordinarios o ventas por trimestre. -/
  ventas : Ventas := {}
  /-- La situación económica negativa se acredita por medios distintos de los enumerados, como
  permite el «casos tales como» del precepto. -/
  otrosMedios : Bool := false
  deriving Repr, DecidableEq

/-- [ET 47.2] Concurre la causa económica cuando de los resultados de la empresa se desprende una
situación económica negativa: pérdidas actuales o previstas, disminución persistente de ingresos o
ventas, o cualquier otra acreditación, porque la enumeración es ejemplar. -/
def DatosEconomicos.SituacionNegativa (d : DatosEconomicos) : Prop :=
  d.perdidasActuales = true ∨ d.perdidasPrevistas = true ∨ DisminucionPersistente d.ventas ∨
    d.otrosMedios = true

instance (d : DatosEconomicos) : Decidable d.SituacionNegativa :=
  inferInstanceAs (Decidable (_ ∨ _ ∨ _ ∨ _))

/-- [ET 47.2] Con pérdidas actuales concurre la causa económica. -/
example : (DatosEconomicos.mk true false {} false).SituacionNegativa := by decide

/-- [ET 47.2] Sin pérdidas, la disminución persistente de ventas acredita la causa económica. -/
example : (DatosEconomicos.mk false false ventasEnCaida false).SituacionNegativa := by decide

/-- [ET 47.2] Ni con una sola caída de ventas ni sin pérdidas hay situación económica negativa. -/
example : ¬ (DatosEconomicos.mk false false ventasConUnaCaida false).SituacionNegativa := by decide

/-- [ET 47.2] La enumeración es ejemplar: una situación negativa acreditada por otros medios también
es causa económica. -/
example : (DatosEconomicos.mk false false {} true).SituacionNegativa := by decide

/-- [ET 47.2] Las pérdidas actuales bastan por sí solas: no hace falta que las ventas caigan. -/
theorem las_perdidas_bastan (d : DatosEconomicos) (h : d.perdidasActuales = true) :
    d.SituacionNegativa := Or.inl h

/-- [ET 47.2] Y la persistencia de la caída basta aunque no haya pérdidas. -/
theorem la_persistencia_basta (d : DatosEconomicos) (h : DisminucionPersistente d.ventas) :
    d.SituacionNegativa := Or.inr (Or.inr (Or.inl h))

/-- [ET 47.2] Datos con los que se aprecian las causas técnica, organizativa y productiva: los
cambios que el precepto enumera como ejemplo. -/
structure DatosDelCambio where
  /-- Cambios en el ámbito de los medios o instrumentos de producción. -/
  cambioEnMediosOInstrumentos : Bool := false
  /-- Cambios en el ámbito de los sistemas y métodos de trabajo del personal o en el modo de
  organizar la producción. -/
  cambioEnSistemasMetodosUOrganizacion : Bool := false
  /-- Cambios en la demanda de los productos o servicios que la empresa pretende colocar en el
  mercado. -/
  cambioEnLaDemanda : Bool := false
  /-- El cambio concurre por medios distintos de los enumerados («entre otros»). -/
  otroCambio : Bool := false
  deriving Repr, DecidableEq

/-- [ET 47.2] Circunstancias que la empresa invoca para acreditar la causa. -/
structure Circunstancias where
  /-- Datos de la causa económica. -/
  economia : DatosEconomicos := {}
  /-- Datos de las causas técnica, organizativa y productiva. -/
  cambio : DatosDelCambio := {}
  deriving Repr, DecidableEq

/-- [ET 47.2] Cómo se acredita cada una de las cuatro causas. -/
def Circunstancias.Concurre (x : Circunstancias) : CausaETOP → Prop
  | .economica => x.economia.SituacionNegativa
  | .tecnica => x.cambio.cambioEnMediosOInstrumentos = true ∨ x.cambio.otroCambio = true
  | .organizativa =>
    x.cambio.cambioEnSistemasMetodosUOrganizacion = true ∨ x.cambio.otroCambio = true
  | .productiva => x.cambio.cambioEnLaDemanda = true ∨ x.cambio.otroCambio = true

instance (x : Circunstancias) (c : CausaETOP) : Decidable (x.Concurre c) := by
  cases c <;> unfold Circunstancias.Concurre <;> infer_instance

/-- [ET 47.2] Un cambio en los medios o instrumentos de producción acredita la causa técnica. -/
example : (Circunstancias.mk {} ⟨true, false, false, false⟩).Concurre .tecnica := by decide

/-- [ET 47.2] Un cambio en los sistemas y métodos de trabajo acredita la organizativa. -/
example : (Circunstancias.mk {} ⟨false, true, false, false⟩).Concurre .organizativa := by decide

/-- [ET 47.2] Un cambio en la demanda acredita la productiva. -/
example : (Circunstancias.mk {} ⟨false, false, true, false⟩).Concurre .productiva := by decide

/-- [ET 47.2] El cambio técnico no acredita la causa productiva: cada causa tiene su propio hecho. -/
theorem el_cambio_tecnico_no_acredita_la_causa_productiva (x : Circunstancias)
    (hd : x.cambio.cambioEnLaDemanda = false) (ho : x.cambio.otroCambio = false) :
    ¬ x.Concurre .productiva := by
  unfold Circunstancias.Concurre
  simp [hd, ho]

/-- [ET 47.2] La causa económica se acredita con los resultados y no con un cambio organizativo. -/
theorem la_economica_no_se_acredita_con_un_cambio (x : Circunstancias)
    (h : ¬ x.economia.SituacionNegativa) : ¬ x.Concurre .economica := by
  unfold Circunstancias.Concurre
  exact h

/-! ## El periodo de consultas y la comisión representativa (art. 47.3) -/

/-- [ET 47.3] Duración máxima del periodo de consultas, en días: quince, o siete en las empresas de
menos de cincuenta personas de plantilla. -/
def duracionMaximaConsultas (plantilla : Nat) : Nat := if plantilla < 50 then 7 else 15

/-- [ET 47.3] Con cuarenta y nueve personas de plantilla el máximo son siete días. -/
example : duracionMaximaConsultas 49 = 7 := by decide

/-- [ET 47.3] El umbral es «menos de cincuenta»: con cincuenta exactas, quince días. -/
example : duracionMaximaConsultas 50 = 15 := by decide

/-- [ET 47.3] El tamaño de la plantilla solo cambia la duración del periodo de consultas; el
procedimiento es el mismo cualquiera que sea el número de personas de la empresa y el de afectadas. -/
theorem solo_hay_dos_duraciones (n : Nat) :
    duracionMaximaConsultas n = 7 ∨ duracionMaximaConsultas n = 15 := by
  by_cases h : n < 50 <;> simp [duracionMaximaConsultas, h]

/-- [ET 47.3] El periodo de consultas: cuánto dura, en qué comisión y con qué miembros. -/
structure PeriodoDeConsultas where
  /-- Personas de plantilla de la empresa. -/
  plantilla : Nat
  /-- Duración fijada para el periodo de consultas, en días. -/
  dias : Nat
  /-- La consulta se lleva a cabo en una única comisión negociadora. -/
  comisionUnica : Bool
  /-- De existir varios centros de trabajo, la comisión queda circunscrita a los afectados. -/
  circunscritaALosCentrosAfectados : Bool
  /-- Miembros de la comisión en representación de cada una de las partes. -/
  miembrosPorParte : Nat
  /-- La comunicación a la autoridad laboral y la apertura del periodo de consultas son
  simultáneas. -/
  simultaneaConLaComunicacionALaAutoridad : Bool
  /-- Las partes negocian de buena fe con vistas a la consecución de un acuerdo. -/
  buenaFe : Bool
  deriving Repr, DecidableEq

/-- [ET 47.3] El periodo de consultas es conforme si dura lo que el precepto permite, se lleva en una
única comisión de no más de trece miembros por parte, circunscrita a los centros afectados, se abre a
la vez que se comunica a la autoridad laboral y se negocia de buena fe. -/
def PeriodoDeConsultas.Conforme (p : PeriodoDeConsultas) : Prop :=
  p.dias ≤ duracionMaximaConsultas p.plantilla ∧ p.comisionUnica = true ∧
    p.circunscritaALosCentrosAfectados = true ∧ p.miembrosPorParte ≤ 13 ∧
      p.simultaneaConLaComunicacionALaAutoridad = true ∧ p.buenaFe = true

instance (p : PeriodoDeConsultas) : Decidable p.Conforme := by
  unfold PeriodoDeConsultas.Conforme
  infer_instance

/-- [ET 47.3] Siete días con cuarenta personas de plantilla, comisión única de trece miembros y
comunicación simultánea. -/
example : (PeriodoDeConsultas.mk 40 7 true true 13 true true).Conforme := by decide

/-- [ET 47.3] Ocho días con cuarenta personas de plantilla no caben. -/
example : ¬ (PeriodoDeConsultas.mk 40 8 true true 13 true true).Conforme := by decide

/-- [ET 47.3] Con cincuenta personas de plantilla sí caben quince días. -/
example : (PeriodoDeConsultas.mk 50 15 true true 13 true true).Conforme := by decide

/-- [ET 47.3] Catorce miembros por parte no caben: el máximo es trece. -/
example : ¬ (PeriodoDeConsultas.mk 50 14 true true 14 true true).Conforme := by decide

/-- [ET 47.3] Dos comisiones negociadoras tampoco: la consulta se lleva en una única comisión. -/
example : ¬ (PeriodoDeConsultas.mk 50 14 false true 13 true true).Conforme := by decide

/-- [ET 47.3] Catorce días solo caben desde cincuenta personas de plantilla: en una empresa de
cuarenta y nueve hay que bajar a siete. -/
theorem catorce_dias_solo_desde_cincuenta (p : PeriodoDeConsultas) (h : p.dias = 14)
    (hp : p.plantilla < 50) : ¬ p.Conforme := by
  have h7 : duracionMaximaConsultas p.plantilla = 7 := by
    unfold duracionMaximaConsultas
    simp [hp]
  intro hc
  simp [PeriodoDeConsultas.Conforme, h, h7] at hc

/-- [ET 47.3] Constitución de la comisión representativa de las personas trabajadoras. -/
structure ComisionRepresentativa where
  /-- Días transcurridos desde la comunicación fehaciente de la intención de iniciar el
  procedimiento. -/
  diasDesdeLaComunicacion : Nat
  /-- Algún centro de trabajo afectado carece de representantes legales de las personas
  trabajadoras. -/
  algunCentroSinRepresentacionLegal : Bool
  /-- La comisión quedó constituida antes de la comunicación de apertura del periodo de consultas. -/
  constituidaAntesDeLaApertura : Bool
  deriving Repr, DecidableEq

/-- [ET 47.3] Plazo máximo para constituir la comisión representativa: cinco días, o diez si alguno
de los centros que va a estar afectado no cuenta con representantes legales. -/
def plazoDeConstitucion (algunCentroSinRepresentacionLegal : Bool) : Nat :=
  if algunCentroSinRepresentacionLegal then 10 else 5

/-- [ET 47.3] La comisión queda constituida en plazo si no se pasa de cinco días, o de diez cuando
algún centro afectado no tiene representación legal. -/
def ComisionRepresentativa.EnPlazo (c : ComisionRepresentativa) : Prop :=
  c.diasDesdeLaComunicacion ≤ plazoDeConstitucion c.algunCentroSinRepresentacionLegal

instance (c : ComisionRepresentativa) : Decidable c.EnPlazo := by
  unfold ComisionRepresentativa.EnPlazo
  infer_instance

/-- [ET 47.3] Cinco días sin centros sin representación legal: en plazo. -/
example : (ComisionRepresentativa.mk 5 false false).EnPlazo := by decide

/-- [ET 47.3] Seis días con todos los centros representados: fuera de plazo. -/
example : ¬ (ComisionRepresentativa.mk 6 false false).EnPlazo := by decide

/-- [ET 47.3] Con un centro sin representación legal el plazo se dobla: diez días. -/
example : (ComisionRepresentativa.mk 10 true false).EnPlazo := by decide

/-- [ET 47.3] Y once días ya no valen ni en ese supuesto. -/
example : ¬ (ComisionRepresentativa.mk 11 true false).EnPlazo := by decide

/-- [ET 47.3] Transcurrido el plazo máximo, la dirección puede comunicar formalmente el inicio del
periodo de consultas: la falta de constitución de la comisión no lo impide. -/
def ComisionRepresentativa.PuedeAbrirseElPeriodo (c : ComisionRepresentativa) : Prop :=
  c.constituidaAntesDeLaApertura = true ∨
    plazoDeConstitucion c.algunCentroSinRepresentacionLegal ≤ c.diasDesdeLaComunicacion

instance (c : ComisionRepresentativa) : Decidable c.PuedeAbrirseElPeriodo :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [ET 47.3] Sin comisión constituida, el periodo de consultas se abre igualmente cuando el plazo ha
transcurrido. -/
theorem sin_comision_se_abre_transcurrido_el_plazo (c : ComisionRepresentativa) (h : ¬ c.EnPlazo) :
    c.PuedeAbrirseElPeriodo := by
  unfold ComisionRepresentativa.EnPlazo at h
  unfold ComisionRepresentativa.PuedeAbrirseElPeriodo
  exact Or.inr (Nat.le_of_lt (Nat.not_le.mp h))

/-- [ET 47.3] La constitución posterior al inicio no amplía la duración del periodo de consultas: el
máximo se mide solo por la plantilla. -/
theorem la_comision_tardia_no_amplia_el_periodo (p : PeriodoDeConsultas) (c : ComisionRepresentativa) :
    p.Conforme → p.dias ≤ duracionMaximaConsultas p.plantilla := fun h => h.1

/-- [ET 47.3] Acuerdo del periodo de consultas: conformidad de la mayoría de los representantes
legales o de la mayoría de los miembros de la comisión representativa, siempre que representen a la
mayoría de las personas trabajadoras de los centros afectados. -/
structure Acuerdo where
  /-- Representantes o miembros de la comisión que prestan conformidad. -/
  conformes : Nat
  /-- Representantes legales o miembros de la comisión. -/
  miembros : Nat
  /-- Personas trabajadoras representadas por quienes prestan conformidad. -/
  representadasPorLosConformes : Nat
  /-- Personas trabajadoras de los centros afectados. -/
  plantillaAfectada : Nat
  deriving Repr, DecidableEq

/-- [ET 47.3] Hay acuerdo si lo respaldan la mayoría de los representantes y esos representantes
llevan consigo a la mayoría de las personas trabajadoras de los centros afectados. -/
def Acuerdo.Alcanzado (a : Acuerdo) : Prop :=
  0 < a.miembros ∧ a.conformes ≤ a.miembros ∧ 0 < a.plantillaAfectada ∧
    a.representadasPorLosConformes ≤ a.plantillaAfectada ∧
      2 * a.conformes ≥ a.miembros ∧ 2 * a.representadasPorLosConformes ≥ a.plantillaAfectada

instance (a : Acuerdo) : Decidable a.Alcanzado := by
  unfold Acuerdo.Alcanzado
  infer_instance

/-- [ET 47.3] Cinco de nueve representantes que llevan sesenta de cien personas afectadas: hay
acuerdo. -/
example : (Acuerdo.mk 5 9 60 100).Alcanzado := by decide

/-- [ET 47.3] Los mismos cinco representantes con cuarenta de cien personas afectadas: no lo hay. -/
example : ¬ (Acuerdo.mk 5 9 40 100).Alcanzado := by decide

/-- [ET 47.3] Cuatro de nueve representantes no son mayoría, por mucha plantilla que representen. -/
example : ¬ (Acuerdo.mk 4 9 90 100).Alcanzado := by decide

/-- [ET 47.3] La mayoría de los representantes no basta si no representan a la mayoría de las
personas trabajadoras de los centros afectados. -/
theorem mayoria_de_representantes_sin_mayoria_de_plantilla (a : Acuerdo)
    (h : 2 * a.representadasPorLosConformes < a.plantillaAfectada) : ¬ a.Alcanzado := by
  intro ha
  exact absurd ha.2.2.2.2.2 (Nat.not_le.mpr h)

/-- [ET 47.3] Vicios que permiten impugnar ante la jurisdicción social un acuerdo del periodo de
consultas. -/
inductive Vicio where
  | fraude
  | dolo
  | coaccion
  | abusoDeDerecho
  deriving Repr, DecidableEq

/-- [ET 47.3] Cómo terminó el periodo de consultas y qué se alega para impugnar el acuerdo. -/
structure FinDelPeriodo where
  /-- El periodo de consultas concluyó con acuerdo. -/
  conAcuerdo : Bool
  /-- Vicio que se invoca contra el acuerdo, si se invoca alguno. -/
  vicio : Option Vicio
  deriving Repr, DecidableEq

/-- [ET 47.3] Con acuerdo se presume que concurren las causas justificativas del apartado 1. -/
def FinDelPeriodo.CausaPresunta (f : FinDelPeriodo) : Prop := f.conAcuerdo = true

/-- [ET 47.3] El acuerdo solo puede impugnarse ante la jurisdicción social por fraude, dolo, coacción
o abuso de derecho en su conclusión. -/
def FinDelPeriodo.Impugnable (f : FinDelPeriodo) : Prop := f.vicio.isSome = true

instance (f : FinDelPeriodo) : Decidable f.CausaPresunta := inferInstanceAs (Decidable (_ = true))
instance (f : FinDelPeriodo) : Decidable f.Impugnable := inferInstanceAs (Decidable (_ = true))

/-- [ET 47.3] Con acuerdo, la causa se tiene por concurrente y el acuerdo no se impugna si no se
invoca ninguno de los cuatro vicios. -/
theorem el_acuerdo_presume_la_causa (f : FinDelPeriodo) (h : f.conAcuerdo = true)
    (hv : f.vicio = none) : f.CausaPresunta ∧ ¬ f.Impugnable := by
  refine ⟨h, ?_⟩
  simp [FinDelPeriodo.Impugnable, hv]

/-- [ET 47.3] Sin acuerdo no hay presunción: la causa habrá de acreditarse. -/
theorem sin_acuerdo_no_hay_presuncion (f : FinDelPeriodo) (h : f.conAcuerdo = false) :
    ¬ f.CausaPresunta := by
  intro hp
  simp [FinDelPeriodo.CausaPresunta, h] at hp

/-- [ET 47.3] Decisión empresarial al terminar el periodo de consultas. -/
structure DecisionEmpresarial where
  /-- Días transcurridos desde la última reunión del periodo de consultas. -/
  diasDesdeLaUltimaReunion : Nat
  /-- Se ha comunicado a la representación de las personas trabajadoras. -/
  comunicadaALaRepresentacion : Bool
  /-- Se ha comunicado a la autoridad laboral. -/
  comunicadaALaAutoridad : Bool
  /-- La decisión incluye el periodo dentro del cual se aplicarán las medidas. -/
  incluyeElPeriodoDeAplicacion : Bool
  deriving Repr, DecidableEq

/-- [ET 47.3] La decisión se comunica a la representación y a la autoridad laboral en los quince días
siguientes a la última reunión del periodo de consultas. -/
def DecisionEmpresarial.Comunicada (d : DecisionEmpresarial) : Prop :=
  d.diasDesdeLaUltimaReunion ≤ 15 ∧ d.comunicadaALaRepresentacion = true ∧
    d.comunicadaALaAutoridad = true

instance (d : DecisionEmpresarial) : Decidable d.Comunicada := by
  unfold DecisionEmpresarial.Comunicada
  infer_instance

/-- [ET 47.3] La decisión, además, ha de incluir el periodo de aplicación de las medidas. -/
def DecisionEmpresarial.Completa (d : DecisionEmpresarial) : Prop :=
  d.Comunicada ∧ d.incluyeElPeriodoDeAplicacion = true

instance (d : DecisionEmpresarial) : Decidable d.Completa :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 47.3] Caducidad del procedimiento: no haber comunicado la decisión en el plazo de quince días
desde la última reunión. -/
def DecisionEmpresarial.Caducidad (d : DecisionEmpresarial) : Prop := ¬ d.Comunicada

instance (d : DecisionEmpresarial) : Decidable d.Caducidad :=
  inferInstanceAs (Decidable (¬ d.Comunicada))

/-- [ET 47.3] Al decimosexto día el procedimiento ha caducado. -/
example : (DecisionEmpresarial.mk 16 true true true).Caducidad := by decide

/-- [ET 47.3] Al decimoquinto todavía no, aunque falte el periodo de aplicación en la decisión. -/
example : ¬ (DecisionEmpresarial.mk 15 true true false).Caducidad := by decide

/-- [ET 47.3] No comunicar a la representación también hace caducar el procedimiento. -/
example : (DecisionEmpresarial.mk 3 false true true).Caducidad := by decide

/-- [ET 47.3] La caducidad llega por el transcurso de los quince días o por no comunicar a la
representación y a la autoridad laboral. -/
theorem la_caducidad_tiene_dos_caminos (d : DecisionEmpresarial) (h : d.Caducidad) :
    15 < d.diasDesdeLaUltimaReunion ∨
      ¬ (d.comunicadaALaRepresentacion = true ∧ d.comunicadaALaAutoridad = true) := by
  unfold DecisionEmpresarial.Caducidad DecisionEmpresarial.Comunicada at h
  by_cases hd : d.diasDesdeLaUltimaReunion ≤ 15
  · right
    intro hc
    exact h ⟨hd, hc⟩
  · left
    exact Nat.not_le.mp hd

/-- [ET 47.3] La decisión surte efectos a partir de su comunicación a la autoridad laboral, salvo que
en ella se contemple una fecha posterior. -/
structure Efectos where
  /-- Días entre la comunicación a la autoridad laboral y el inicio de los efectos. -/
  diasHastaElInicio : Nat
  /-- La propia decisión contempla una fecha posterior. -/
  laDecisionContemplaFechaPosterior : Bool
  deriving Repr, DecidableEq

/-- [ET 47.3] Los efectos son conformes si empiezan el mismo día de la comunicación o en la fecha
posterior que la decisión contempla. -/
def Efectos.Conforme (e : Efectos) : Prop :=
  e.diasHastaElInicio = 0 ∨
    (0 < e.diasHastaElInicio ∧ e.laDecisionContemplaFechaPosterior = true)

instance (e : Efectos) : Decidable e.Conforme := inferInstanceAs (Decidable (_ ∨ _))

/-- [ET 47.3] Efectos desde la comunicación: conforme. -/
example : (Efectos.mk 0 false).Conforme := by decide

/-- [ET 47.3] Efectos tres días después, si la decisión lo contempla: conforme. -/
example : (Efectos.mk 3 true).Conforme := by decide

/-- [ET 47.3] Efectos tres días después sin contemplarlo la decisión: no conforme. -/
example : ¬ (Efectos.mk 3 false).Conforme := by decide

/-- [ET 47.3] Sentencia de la jurisdicción social sobre la medida. -/
structure SentenciaSocial where
  /-- La medida se declara justificada. -/
  justificada : Bool
  /-- Se acuerda la reanudación inmediata del contrato. -/
  reanudacionInmediata : Bool
  /-- Se condena al pago de los salarios dejados de percibir. -/
  salariosDejadosDePercibir : Bool
  deriving Repr, DecidableEq

/-- [ET 47.3] Si la sentencia declara la medida injustificada, ha de acordar la reanudación inmediata
del contrato y condenar al pago de los salarios dejados de percibir. -/
def SentenciaSocial.Conforme (s : SentenciaSocial) : Prop :=
  s.justificada = true ∨ (s.reanudacionInmediata = true ∧ s.salariosDejadosDePercibir = true)

instance (s : SentenciaSocial) : Decidable s.Conforme := inferInstanceAs (Decidable (_ ∨ _))

/-- [ET 47.3] Una medida declarada injustificada sin reanudación del contrato no es conforme con el
precepto. -/
theorem medida_injustificada_obliga_a_reanudar (s : SentenciaSocial) (h : s.justificada = false)
    (hr : s.reanudacionInmediata = false) : ¬ s.Conforme := by
  intro hc
  rcases hc with hc | ⟨hr', _⟩
  · exact absurd hc (by simp [h])
  · exact absurd hr' (by simp [hr])

/-- [ET 47.3] La autoridad laboral puede impugnar la decisión a petición de la entidad gestora de la
prestación por desempleo cuando pudiera tener por objeto la obtención indebida de prestaciones por
inexistencia de la causa. -/
def ImpugnacionDeLaAutoridad (aPeticionDeLaEntidadGestora : Bool)
    (objetoObtenerIndebidamenteLaPrestacion : Bool) : Prop :=
  aPeticionDeLaEntidadGestora = true ∧ objetoObtenerIndebidamenteLaPrestacion = true

instance (a b : Bool) : Decidable (ImpugnacionDeLaAutoridad a b) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 47.3] A petición de la entidad gestora y por posible obtención indebida: la autoridad laboral
puede impugnar. -/
example : ImpugnacionDeLaAutoridad true true := by decide

/-- [ET 47.3] Sin la petición de la entidad gestora no hay impugnación de la autoridad laboral. -/
example : ¬ ImpugnacionDeLaAutoridad false true := by decide

/-- [ET 47.3] Plazo del informe de la Inspección de Trabajo y Seguridad Social en el ERTE por causas
ETOP: quince días desde la notificación a la autoridad laboral de la finalización del periodo de
consultas. -/
def plazoDelInformeDeLaInspeccionEtop : Nat := 15

/-- [ET 47.3] Expediente de regulación temporal de empleo por causas ETOP. -/
structure ExpedienteETOP where
  /-- Medida y causa. -/
  objeto : MedidaETOP
  /-- Circunstancias que acreditan la causa. -/
  circunstancias : Circunstancias
  /-- Periodo de consultas. -/
  consultas : PeriodoDeConsultas
  /-- Comisión representativa de las personas trabajadoras. -/
  comision : ComisionRepresentativa
  /-- Se ha comunicado a la autoridad laboral el inicio del procedimiento. -/
  comunicadaALaAutoridadLaboral : Bool
  /-- Días hasta el informe de la Inspección desde la finalización de las consultas. -/
  diasHastaElInformeDeLaInspeccion : Nat
  deriving Repr, DecidableEq

/-- [ET 47.3] El expediente es conforme si procede la medida, concurre la causa, el periodo de
consultas cumple, la comisión representativa permite abrir el periodo, se ha comunicado el inicio a
la autoridad laboral y el informe de la Inspección llega en plazo. -/
def ExpedienteETOP.Conforme (e : ExpedienteETOP) : Prop :=
  e.objeto.Procede ∧ e.circunstancias.Concurre e.objeto.causa ∧ e.consultas.Conforme ∧
    e.comision.PuedeAbrirseElPeriodo ∧ e.comunicadaALaAutoridadLaboral = true ∧
      e.diasHastaElInformeDeLaInspeccion ≤ plazoDelInformeDeLaInspeccionEtop

instance (e : ExpedienteETOP) : Decidable e.Conforme := by
  unfold ExpedienteETOP.Conforme
  infer_instance

/-- [ET 47.3] Un expediente completo por causa económica en una empresa de cuarenta personas. -/
def expedienteEconomico : ExpedienteETOP :=
  { objeto := ⟨.suspensionDeContratos, .economica, true⟩
    circunstancias := { economia := { perdidasActuales := true } }
    consultas := ⟨40, 7, true, true, 13, true, true⟩
    comision := ⟨5, false, true⟩
    comunicadaALaAutoridadLaboral := true
    diasHastaElInformeDeLaInspeccion := 15 }

/-- [ET 47.3] El expediente completo es conforme. -/
example : expedienteEconomico.Conforme := by decide

/-- [ET 47.3] El mismo expediente con un informe de la Inspección al decimosexto día ya no lo es. -/
theorem el_informe_tardio_rompe_la_conformidad :
    ¬ ({ expedienteEconomico with diasHastaElInformeDeLaInspeccion := 16 } : ExpedienteETOP).Conforme :=
  by decide

/-- [ET 47.3] La conformidad del expediente exige que concurra la causa invocada. -/
theorem conforme_exige_la_causa (e : ExpedienteETOP) (h : e.Conforme) :
    e.circunstancias.Concurre e.objeto.causa := h.2.1

/-- [ET 47.3] Y exige que la medida sea por causa de carácter temporal. -/
theorem conforme_exige_temporalidad (e : ExpedienteETOP) (h : e.Conforme) : e.objeto.Procede := h.1

/-! ## La prórroga de la medida (art. 47.4) -/

/-- [ET 47.4] Prórroga de la reducción o suspensión fundada en causas ETOP. -/
structure Prorroga where
  /-- Duración del periodo de consultas de la prórroga, en días. -/
  diasDeConsultas : Nat
  /-- Días desde la propuesta hasta la comunicación de la decisión a la autoridad laboral. -/
  diasHastaLaComunicacion : Nat
  /-- La propuesta se comunica a la representación con la que se desarrolló el periodo de
  consultas. -/
  comunicadaALaRepresentacionDelPeriodo : Bool
  /-- La medida inicial sigue vigente cuando se propone la prórroga. -/
  dentroDeLaVigenciaDeLaMedida : Bool
  /-- Días desde la finalización del periodo inicial hasta el inicio de los efectos de la
  prórroga. -/
  diasHastaElInicioDeEfectos : Nat
  deriving Repr, DecidableEq

/-- [ET 47.4] El periodo de consultas de la prórroga dura como máximo cinco días. -/
def diasMaximosDeLasConsultasDeLaProrroga : Nat := 5

/-- [ET 47.4] La decisión de prórroga se comunica a la autoridad laboral en un plazo de siete días. -/
def diasParaComunicarLaProrroga : Nat := 7

/-- [ET 47.4] La prórroga es conforme si el periodo de consultas dura como máximo cinco días, la
decisión se comunica en siete, se propone dentro de la vigencia de la medida a la representación con
la que se negoció y surte efectos el día siguiente al fin del periodo inicial. -/
def Prorroga.Conforme (p : Prorroga) : Prop :=
  p.diasDeConsultas ≤ 5 ∧ p.diasHastaLaComunicacion ≤ 7 ∧
    p.comunicadaALaRepresentacionDelPeriodo = true ∧ p.dentroDeLaVigenciaDeLaMedida = true ∧
      p.diasHastaElInicioDeEfectos = 1

instance (p : Prorroga) : Decidable p.Conforme := by
  unfold Prorroga.Conforme
  infer_instance

/-- [ET 47.4] Cinco días de consultas, comunicación a los siete y efectos al día siguiente: conforme. -/
example : (Prorroga.mk 5 7 true true 1).Conforme := by decide

/-- [ET 47.4] Seis días de consultas no caben: el máximo de la prórroga es cinco. -/
example : ¬ (Prorroga.mk 6 7 true true 1).Conforme := by decide

/-- [ET 47.4] Ocho días para comunicar la decisión tampoco. -/
example : ¬ (Prorroga.mk 5 8 true true 1).Conforme := by decide

/-- [ET 47.4] Los efectos no pueden empezar el mismo día en que acaba el periodo inicial: han de
empezar al día siguiente. -/
example : ¬ (Prorroga.mk 5 7 true true 0).Conforme := by decide

/-- [ET 47.4] Las consultas de la prórroga son más cortas que las del procedimiento inicial: cinco
días, ni siquiera los siete de las empresas de menos de cincuenta personas de plantilla. -/
theorem la_prorroga_tiene_consultas_mas_cortas (p : Prorroga) (h : p.Conforme) :
    p.diasDeConsultas < 7 :=
  Nat.lt_of_le_of_lt h.1 (by decide)

/-- [ET 47.4] La prórroga surte efectos el día siguiente a la finalización del periodo inicial: no hay
hueco ni solapamiento. -/
theorem la_prorroga_empieza_al_dia_siguiente (p : Prorroga) (h : p.Conforme) :
    p.diasHastaElInicioDeEfectos = 1 := h.2.2.2.2

/-- [ET 47.4] La prórroga ha de proponerse dentro de la vigencia de la medida: no se prorroga lo que
ya terminó. -/
theorem no_se_prorroga_lo_que_ya_termino (p : Prorroga) (h : p.dentroDeLaVigenciaDeLaMedida = false) :
    ¬ p.Conforme := by
  intro hp
  simp [Prorroga.Conforme, h] at hp

/-- [ET 47.4] Prórroga con su periodo de consultas ya cerrado. -/
structure ProrrogaConAcuerdo where
  prorroga : Prorroga
  acuerdo : Acuerdo
  deriving Repr, DecidableEq

/-- [ET 47.4] Salvo en los plazos, al periodo de consultas de la prórroga se le aplican las
previsiones del art. 47.3: los plazos son los del 47.4 y la mayoría del acuerdo es la del 47.3. -/
def ProrrogaConAcuerdo.Conforme (p : ProrrogaConAcuerdo) : Prop :=
  p.prorroga.Conforme ∧ p.acuerdo.Alcanzado

instance (p : ProrrogaConAcuerdo) : Decidable p.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 47.4] Con acuerdo de la mayoría del art. 47.3 y los plazos del 47.4, la prórroga es
conforme. -/
example : (ProrrogaConAcuerdo.mk ⟨5, 7, true, true, 1⟩ ⟨5, 9, 60, 100⟩).Conforme := by decide

/-- [ET 47.4] Un acuerdo que no alcanza la mayoría del art. 47.3 impide la conformidad de la
prórroga. -/
example : ¬ (ProrrogaConAcuerdo.mk ⟨5, 7, true, true, 1⟩ ⟨4, 9, 60, 100⟩).Conforme := by decide

/-! ## La fuerza mayor temporal (art. 47.5) -/

/-- [ET 47.5] Plazo de resolución del expediente de fuerza mayor temporal: cinco días desde la
solicitud. -/
def plazoDeResolucionDeFuerzaMayor : Nat := 5

/-- [ET 47.5] Solicitud y tramitación del expediente de fuerza mayor temporal. -/
structure ExpedienteFuerzaMayor where
  /-- La solicitud se dirige a la autoridad laboral competente. -/
  solicitudALaAutoridadLaboral : Bool
  /-- Acompaña los medios de prueba que estima necesarios. -/
  mediosDePrueba : Bool
  /-- Comunicación simultánea a la representación legal de las personas trabajadoras. -/
  comunicacionALaRepresentacion : Bool
  /-- La autoridad laboral ha solicitado el informe de la Inspección antes de resolver. -/
  informeDeLaInspeccionSolicitado : Bool
  /-- El informe se pronuncia sobre la concurrencia de la fuerza mayor. -/
  elInformeSePronunciaSobreLaFuerzaMayor : Bool
  /-- La resolución se limita a constatar la fuerza mayor. -/
  seLimitaAConstatar : Bool
  /-- La resolución constata la existencia de la fuerza mayor alegada. -/
  constataLaFuerzaMayor : Bool
  /-- Días transcurridos desde la solicitud hasta la resolución. -/
  diasHastaLaResolucion : Nat
  /-- Ha recaído resolución expresa. -/
  resolucionExpresa : Bool
  deriving Repr, DecidableEq

/-- [ET 47.5] El procedimiento se inicia con solicitud a la autoridad laboral, medios de prueba y
comunicación simultánea a la representación; la autoridad pide informe a la Inspección, que se
pronuncia sobre la concurrencia de la fuerza mayor, y resuelve limitándose a constatarla. -/
def ExpedienteFuerzaMayor.Tramitado (e : ExpedienteFuerzaMayor) : Prop :=
  e.solicitudALaAutoridadLaboral = true ∧ e.mediosDePrueba = true ∧
    e.comunicacionALaRepresentacion = true ∧ e.informeDeLaInspeccionSolicitado = true ∧
      e.elInformeSePronunciaSobreLaFuerzaMayor = true ∧ e.seLimitaAConstatar = true

instance (e : ExpedienteFuerzaMayor) : Decidable e.Tramitado := by
  unfold ExpedienteFuerzaMayor.Tramitado
  infer_instance

/-- [ET 47.5] Se entiende autorizado el expediente si la fuerza mayor queda constatada en resolución
expresa dictada dentro de los cinco días o si, no habiendo pronunciamiento expreso, el plazo ha
transcurrido: es el silencio administrativo positivo. -/
def ExpedienteFuerzaMayor.Autorizado (e : ExpedienteFuerzaMayor) : Prop :=
  (e.resolucionExpresa = true ∧ e.diasHastaLaResolucion ≤ plazoDeResolucionDeFuerzaMayor ∧
      e.constataLaFuerzaMayor = true) ∨
    (e.resolucionExpresa = false ∨ plazoDeResolucionDeFuerzaMayor < e.diasHastaLaResolucion)

instance (e : ExpedienteFuerzaMayor) : Decidable e.Autorizado :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [ET 47.5] Un expediente completo de fuerza mayor. -/
def expedienteDeFuerzaMayor : ExpedienteFuerzaMayor :=
  { solicitudALaAutoridadLaboral := true
    mediosDePrueba := true
    comunicacionALaRepresentacion := true
    informeDeLaInspeccionSolicitado := true
    elInformeSePronunciaSobreLaFuerzaMayor := true
    seLimitaAConstatar := true
    constataLaFuerzaMayor := true
    diasHastaLaResolucion := 5
    resolucionExpresa := true }

/-- [ET 47.5] Resuelto al quinto día constatando la fuerza mayor: autorizado. -/
example : expedienteDeFuerzaMayor.Autorizado := by decide

/-- [ET 47.5] Sin resolución expresa, el expediente se entiende autorizado por silencio. -/
example : ({ expedienteDeFuerzaMayor with resolucionExpresa := false } :
    ExpedienteFuerzaMayor).Autorizado := by decide

/-- [ET 47.5] Una resolución expresa que no constata la fuerza mayor no autoriza el expediente. -/
theorem sin_constatacion_no_hay_erte (e : ExpedienteFuerzaMayor) (he : e.resolucionExpresa = true)
    (hd : e.diasHastaLaResolucion ≤ plazoDeResolucionDeFuerzaMayor)
    (hc : e.constataLaFuerzaMayor = false) : ¬ e.Autorizado := by
  intro h
  rcases h with ⟨_, _, hk⟩ | h | h
  · rw [hc] at hk
    simp at hk
  · rw [he] at h
    simp at h
  · exact absurd hd (Nat.not_le.mpr h)

/-- [ET 47.5] El silencio autoriza: no es necesario que la autoridad laboral resuelva. -/
theorem el_silencio_autoriza (e : ExpedienteFuerzaMayor) (h : e.resolucionExpresa = false) :
    e.Autorizado := Or.inr (Or.inl h)

/-- [ET 47.5] Una resolución tardía no impide el juego del silencio: el expediente ya estaba
autorizado al vencer los cinco días. -/
theorem la_resolucion_tardia_no_evita_el_silencio (e : ExpedienteFuerzaMayor)
    (h : plazoDeResolucionDeFuerzaMayor < e.diasHastaLaResolucion) : e.Autorizado :=
  Or.inr (Or.inr h)

/-- [ET 47.5] El informe de la Inspección es preceptivo en el expediente de fuerza mayor común y ha
de pronunciarse sobre la concurrencia. -/
theorem el_informe_de_la_inspeccion_es_preceptivo (e : ExpedienteFuerzaMayor) (h : e.Tramitado) :
    e.informeDeLaInspeccionSolicitado = true := h.2.2.2.1

/-- [ET 47.5] La resolución surte efectos desde el hecho causante de la fuerza mayor y hasta la fecha
que ella misma determina. -/
structure VigenciaDeLaFuerzaMayor where
  /-- Los efectos se retrotraen al hecho causante. -/
  efectosDesdeElHechoCausante : Bool
  /-- La resolución fija la fecha de fin. -/
  fechaDeFinEnLaResolucion : Bool
  deriving Repr, DecidableEq

/-- [ET 47.5] La vigencia es conforme si los efectos arrancan del hecho causante y la resolución fija
su fecha de fin. -/
def VigenciaDeLaFuerzaMayor.Conforme (v : VigenciaDeLaFuerzaMayor) : Prop :=
  v.efectosDesdeElHechoCausante = true ∧ v.fechaDeFinEnLaResolucion = true

instance (v : VigenciaDeLaFuerzaMayor) : Decidable v.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 47.5] Si al terminar el periodo de la resolución se mantiene la fuerza mayor, hace falta una
nueva autorización: la resolución no se prorroga sola. -/
def NuevaAutorizacionNecesaria (seMantieneLaFuerzaMayor : Bool) : Prop :=
  seMantieneLaFuerzaMayor = true

instance (b : Bool) : Decidable (NuevaAutorizacionNecesaria b) :=
  inferInstanceAs (Decidable (_ = true))

/-- [ET 47.5] Mientras la fuerza mayor se mantenga hace falta nueva autorización; si cesa, no. -/
theorem la_fuerza_mayor_que_persiste_exige_nueva_autorizacion :
    NuevaAutorizacionNecesaria true ∧ ¬ NuevaAutorizacionNecesaria false := by decide

/-! ## La fuerza mayor por decisión de la autoridad pública (art. 47.6) -/

/-- [ET 47.6] Días del permiso del art. 37.3.g) por imposibilidad de acceder al centro de trabajo. -/
def diasDelPermisoPorImposibilidadDeAcceso : Nat := 4

/-- [ET 47.6] Días de imposibilidad que hacen falta para que haya fuerza mayor: más de cuatro en la
lectura adoptada; cuatro si se adopta la otra (ver `Criterios`). -/
def diasDeImposibilidadExigidos (c : Criterios := {}) : Nat :=
  if c.imposibilidadDeAccesoDesdeElCuartoDia then 3 else 4

/-- [ET 47.6] Circunstancias que pueden constituir fuerza mayor por decisión de la autoridad
pública. -/
structure SupuestoDeAutoridad where
  /-- Hay una decisión de la autoridad pública competente que impide o limita la actividad
  normalizada de la empresa. -/
  decisionDeAutoridadPublica : Bool
  /-- La decisión está orientada a la protección de la salud pública. -/
  proteccionDeLaSaludPublica : Bool
  /-- Días de imposibilidad de acceder al centro de trabajo o a las vías de circulación. -/
  diasDeImposibilidadDeAcceso : Nat
  /-- Es posible el trabajo a distancia en los términos del art. 37.3.g). -/
  posibleTrabajoADistancia : Bool
  /-- La medida se adopta durante la duración del permiso del art. 37.3.g). -/
  dentroDelPermiso : Bool
  /-- Concurren otras circunstancias distintas de la imposibilidad de acceso. -/
  otrasCircunstancias : Bool
  deriving Repr, DecidableEq

/-- [ET 47.6] Fuerza mayor por impedimentos o limitaciones en la actividad normalizada de la empresa
consecuencia de decisiones de la autoridad pública competente. -/
def SupuestoDeAutoridad.PorDecisionDeAutoridad (s : SupuestoDeAutoridad) : Prop :=
  s.decisionDeAutoridadPublica = true

instance (s : SupuestoDeAutoridad) : Decidable s.PorDecisionDeAutoridad :=
  inferInstanceAs (Decidable (_ = true))

/-- [ET 47.6] Fuerza mayor por el mantenimiento de la imposibilidad de acceder al centro de trabajo o
a las vías de circulación, transcurridos los cuatro días del art. 37.3.g) y salvo que sea posible el
trabajo a distancia. -/
def SupuestoDeAutoridad.PorImposibilidadDeAcceso (s : SupuestoDeAutoridad) (c : Criterios := {}) :
    Prop :=
  s.posibleTrabajoADistancia = false ∧ diasDeImposibilidadExigidos c < s.diasDeImposibilidadDeAcceso

instance (s : SupuestoDeAutoridad) (c : Criterios) : Decidable (s.PorImposibilidadDeAcceso c) := by
  unfold SupuestoDeAutoridad.PorImposibilidadDeAcceso
  infer_instance

/-- [ET 47.6] Fuerza mayor por decisión de la autoridad pública o por la imposibilidad de acceso que
se mantiene. -/
def SupuestoDeAutoridad.Concurre (s : SupuestoDeAutoridad) (c : Criterios := {}) : Prop :=
  s.PorDecisionDeAutoridad ∨ s.PorImposibilidadDeAcceso c

instance (s : SupuestoDeAutoridad) (c : Criterios) : Decidable (s.Concurre c) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [ET 47.6] Una decisión de la autoridad pública que limita la actividad normalizada es fuerza
mayor, aunque no impida acudir al centro. -/
example : (⟨true, false, 0, false, false, false⟩ : SupuestoDeAutoridad).Concurre := by decide

/-- [ET 47.6] Cinco días de imposibilidad sin trabajo a distancia posible: hay fuerza mayor. -/
example : (⟨false, false, 5, false, false, false⟩ : SupuestoDeAutoridad).PorImposibilidadDeAcceso :=
  by decide

/-- [ET 47.6] Al cuarto día todavía no: con la lectura adoptada hacen falta más de cuatro. -/
example : ¬ (⟨false, false, 4, false, false, false⟩ : SupuestoDeAutoridad).PorImposibilidadDeAcceso :=
  by decide

/-- [ET 47.6] Con trabajo a distancia posible, la imposibilidad de acceso no es fuerza mayor, por
muchos días que dure. -/
theorem con_trabajo_a_distancia_no_hay_fuerza_mayor (s : SupuestoDeAutoridad) (c : Criterios)
    (h : s.posibleTrabajoADistancia = true) : ¬ s.PorImposibilidadDeAcceso c := by
  intro hk
  exact absurd hk.1 (by simp [h])

/-- [ET 47.6] Durante la duración del permiso del art. 37.3.g) solo cabe justificar la fuerza mayor
por otras circunstancias, con efectos desde su hecho causante. -/
def SupuestoDeAutoridad.ConcurreDuranteElPermiso (s : SupuestoDeAutoridad) : Prop :=
  s.dentroDelPermiso = true ∧ s.otrasCircunstancias = true

instance (s : SupuestoDeAutoridad) : Decidable s.ConcurreDuranteElPermiso :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 47.6] Sin otras circunstancias, durante el permiso no hay fuerza mayor. -/
theorem durante_el_permiso_no_hay_fuerza_mayor_sin_otras_circunstancias (s : SupuestoDeAutoridad)
    (h : s.otrasCircunstancias = false) : ¬ s.ConcurreDuranteElPermiso := by
  intro hk
  simp [SupuestoDeAutoridad.ConcurreDuranteElPermiso, h] at hk

/-- [ET 47.6] Particularidades del procedimiento cuando la fuerza mayor deriva de una decisión de la
autoridad pública. -/
structure ParticularidadesDeAutoridad where
  /-- Se ha pedido informe a la Inspección de Trabajo y Seguridad Social. -/
  informeDeLaInspeccionPedido : Bool
  /-- La empresa justifica en la documentación las concretas limitaciones o el impedimento. -/
  justificaLasLimitaciones : Bool
  /-- La autoridad laboral entiende justificadas las limitaciones o el impedimento. -/
  limitacionesJustificadas : Bool
  deriving Repr, DecidableEq

/-- [ET 47.6] La autoridad laboral autoriza el expediente si entiende justificadas las limitaciones o
el impedimento; el informe de la Inspección no es preceptivo en este supuesto. -/
def ParticularidadesDeAutoridad.Autoriza (p : ParticularidadesDeAutoridad) : Prop :=
  p.justificaLasLimitaciones = true ∧ p.limitacionesJustificadas = true

instance (p : ParticularidadesDeAutoridad) : Decidable p.Autoriza :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 47.6] Sin informe de la Inspección se autoriza igual: basta la justificación de las
limitaciones y su aprecio por la autoridad laboral. -/
theorem se_autoriza_sin_informe_de_la_inspeccion (p : ParticularidadesDeAutoridad)
    (h : p.informeDeLaInspeccionPedido = false) (hj : p.justificaLasLimitaciones = true)
    (hl : p.limitacionesJustificadas = true) :
    p.Autoriza ∧ p.informeDeLaInspeccionPedido = false := ⟨⟨hj, hl⟩, h⟩

/-- [ET 47.6] Sin justificar las limitaciones no hay autorización, aunque la autoridad laboral las
tenga por justificadas. -/
theorem sin_justificar_las_limitaciones_no_hay_autorizacion (p : ParticularidadesDeAutoridad)
    (h : p.justificaLasLimitaciones = false) : ¬ p.Autoriza := by
  intro hp
  simp [ParticularidadesDeAutoridad.Autoriza, h] at hp

/-! ## Normas comunes del ERTE (art. 47.7) -/

/-- [ET 47.7.a] Bases sobre las que puede computarse la reducción de jornada. -/
inductive BaseDeJornada where
  | diaria
  | semanal
  | mensual
  | anual
  deriving Repr, DecidableEq

/-- [ET 47.7.a] Porcentaje mínimo de reducción de jornada: el diez por ciento. -/
def reduccionMinima : Nat := 10

/-- [ET 47.7.a] Porcentaje máximo de reducción de jornada: el setenta por ciento. -/
def reduccionMaxima : Nat := 70

/-- [ET 47.7.a] La reducción de jornada ha de estar entre el diez y el setenta por ciento, con
independencia de la base sobre la que se compute. -/
def ReduccionValida (base : BaseDeJornada) (porcentaje : Nat) : Prop :=
  reduccionMinima ≤ porcentaje ∧ porcentaje ≤ reduccionMaxima

instance (base : BaseDeJornada) (porcentaje : Nat) : Decidable (ReduccionValida base porcentaje) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 47.7.a] Una reducción del diez por ciento es válida sobre jornada diaria. -/
example : ReduccionValida .diaria 10 := by decide

/-- [ET 47.7.a] Y del setenta por ciento sobre jornada anual. -/
example : ReduccionValida .anual 70 := by decide

/-- [ET 47.7.a] Una reducción del cinco por ciento queda por debajo del mínimo. -/
example : ¬ ReduccionValida .semanal 5 := by decide

/-- [ET 47.7.a] Una reducción del cien por cien no es reducción: sería suspensión del contrato. -/
theorem la_reduccion_del_cien_por_cien_no_cabe : ¬ ReduccionValida .mensual 100 := by decide

/-- [ET 47.7.a] La base de cómputo no cambia el porcentaje admisible: los mismos límites valen sobre
jornada diaria, semanal, mensual o anual. -/
theorem la_base_no_cambia_el_porcentaje (b b' : BaseDeJornada) (p : Nat) :
    ReduccionValida b p ↔ ReduccionValida b' p := Iff.rfl

/-- [ET 47.7.a] Medida adecuada según la viabilidad de la reducción: en la medida en que sea viable,
se prioriza la reducción de jornada frente a la suspensión de contratos. -/
def MedidaAdecuada (reduccionViable : Bool) : Medida → Prop
  | .reduccionDeJornada => True
  | .suspensionDeContratos => reduccionViable = false

instance (v : Bool) (m : Medida) : Decidable (MedidaAdecuada v m) := by
  cases m <;> unfold MedidaAdecuada <;> infer_instance

/-- [ET 47.7.a] La reducción de jornada es adecuada siempre. -/
example : MedidaAdecuada true .reduccionDeJornada := by decide

/-- [ET 47.7.a] Con la reducción viable, la suspensión no es la medida adecuada. -/
example : ¬ MedidaAdecuada true .suspensionDeContratos := by decide

/-- [ET 47.7.a] Si la reducción no es viable, cabe la suspensión. -/
example : MedidaAdecuada false .suspensionDeContratos := by decide

/-- [ET 47.7.b] Comunicación a la autoridad laboral por los procedimientos automatizados: periodo de
aplicación, identificación de las personas y tipo de medida con el porcentaje máximo de reducción o
el número máximo de días de suspensión. -/
structure ComunicacionALaAutoridad where
  /-- El periodo dentro del cual se aplicarán las medidas. -/
  periodoDeAplicacion : Bool
  /-- Identificación de las personas incluidas en el expediente. -/
  identificacionDeLasPersonas : Bool
  /-- Tipo de medida y porcentaje máximo de reducción o número máximo de días de suspensión. -/
  tipoYAlcanceDeLaMedida : Bool
  deriving Repr, DecidableEq

/-- [ET 47.7.b] La comunicación está completa si consta el periodo, la identificación de las personas
y el tipo y alcance de la medida. -/
def ComunicacionALaAutoridad.Completa (c : ComunicacionALaAutoridad) : Prop :=
  c.periodoDeAplicacion = true ∧ c.identificacionDeLasPersonas = true ∧
    c.tipoYAlcanceDeLaMedida = true

instance (c : ComunicacionALaAutoridad) : Decidable c.Completa := by
  unfold ComunicacionALaAutoridad.Completa
  infer_instance

/-- [ET 47.7.b] Falta la identificación de las personas: la comunicación no está completa. -/
example : ¬ (ComunicacionALaAutoridad.mk true false true).Completa := by decide

/-- [ET 47.7.c] Desafectación y reafectación de personas durante el periodo de aplicación. -/
structure Desafectacion where
  /-- Responde a alteraciones de las circunstancias señaladas como causa. -/
  porAlteracionDeLasCircunstancias : Bool
  /-- Se informa previamente a la representación legal. -/
  informadaLaRepresentacion : Bool
  /-- Se comunica a la entidad gestora de las prestaciones. -/
  comunicadaLaEntidadGestora : Bool
  /-- Se comunica a la Tesorería General de la Seguridad Social. -/
  comunicadaLaTesoreria : Bool
  deriving Repr, DecidableEq

/-- [ET 47.7.c] La desafectación es conforme si responde a alteraciones de las circunstancias, se
informa previamente a la representación legal y se comunica a la entidad gestora y a la Tesorería. -/
def Desafectacion.Conforme (d : Desafectacion) : Prop :=
  d.porAlteracionDeLasCircunstancias = true ∧ d.informadaLaRepresentacion = true ∧
    d.comunicadaLaEntidadGestora = true ∧ d.comunicadaLaTesoreria = true

instance (d : Desafectacion) : Decidable d.Conforme := by
  unfold Desafectacion.Conforme
  infer_instance

/-- [ET 47.7.c] Sin informar a la representación legal, la desafectación no es conforme. -/
example : ¬ (Desafectacion.mk true false true true).Conforme := by decide

/-- [ET 47.7.c] Con la información y las comunicaciones, sí. -/
example : (Desafectacion.mk true true true true).Conforme := by decide

/-- [ET 47.7.d] Actividades prohibidas dentro del periodo de aplicación del expediente. -/
inductive Actividad where
  | horasExtraordinarias
  | nuevaExternalizacion
  | nuevaContratacion
  deriving Repr, DecidableEq

/-- [ET 47.7.d] Actuación de la empresa dentro del periodo de aplicación del expediente. -/
structure Actuacion where
  actividad : Actividad
  /-- La actuación cae dentro del periodo de aplicación del expediente. -/
  dentroDelPeriodoDeAplicacion : Bool
  /-- Las personas en suspensión contractual o reducción de jornada que prestan servicios en el centro
  afectado pueden, por formación, capacitación u otras razones objetivas y justificadas, desarrollar
  las funciones encomendadas. -/
  puedenDesarrollarLasFunciones : Bool
  /-- La empresa ha informado previamente a la representación legal. -/
  informadaLaRepresentacion : Bool
  deriving Repr, DecidableEq

/-- [ET 47.7.d] Excepción a la prohibición: que las personas afectadas no puedan, por formación,
capacitación u otras razones objetivas y justificadas, desarrollar las funciones encomendadas, previa
información a la representación legal. -/
def Actuacion.Excepcion (a : Actuacion) : Prop :=
  a.puedenDesarrollarLasFunciones = false ∧ a.informadaLaRepresentacion = true

instance (a : Actuacion) : Decidable a.Excepcion := inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 47.7.d] Dentro del periodo de aplicación no caben horas extraordinarias, nuevas
externalizaciones ni nuevas contrataciones, salvo la excepción, que el texto enuncia para las
contrataciones y externalizaciones. -/
def Actuacion.Prohibida (a : Actuacion) (c : Criterios := {}) : Prop :=
  a.dentroDelPeriodoDeAplicacion = true ∧
    ¬ (a.Excepcion ∧
      (a.actividad ≠ .horasExtraordinarias ∨ c.excepcionDeProhibicionAlcanzaHorasExtra = true))

instance (a : Actuacion) (c : Criterios) : Decidable (a.Prohibida c) := by
  unfold Actuacion.Prohibida
  infer_instance

/-- [ET 47.7.d] Una nueva contratación dentro del periodo está prohibida si las personas en
suspensión podían desarrollar esas funciones. -/
example : (Actuacion.mk .nuevaContratacion true true true).Prohibida := by decide

/-- [ET 47.7.d] Con la excepción y la información previa, la nueva contratación no está prohibida. -/
example : ¬ (Actuacion.mk .nuevaContratacion true false true).Prohibida := by decide

/-- [ET 47.7.d] Las horas extraordinarias siguen prohibidas: la excepción no las alcanza. -/
example : (Actuacion.mk .horasExtraordinarias true false true).Prohibida := by decide

/-- [ET 47.7.d] Fuera del periodo de aplicación no rige la prohibición. -/
example : ¬ (Actuacion.mk .nuevaExternalizacion false true true).Prohibida := by decide

/-- [ET 47.7.d] Sin informar a la representación legal no hay excepción. -/
example : (Actuacion.mk .nuevaExternalizacion true false false).Prohibida := by decide

/-- [ET 47.7.d] Las horas extraordinarias no tienen la excepción formativa: el texto la enuncia solo
para las nuevas contrataciones y externalizaciones. -/
theorem las_horas_extraordinarias_no_tienen_excepcion (a : Actuacion) (c : Criterios)
    (ha : a.actividad = .horasExtraordinarias) (hd : a.dentroDelPeriodoDeAplicacion = true)
    (hc : c.excepcionDeProhibicionAlcanzaHorasExtra = false) : a.Prohibida c := by
  have hne : ¬ (a.actividad ≠ .horasExtraordinarias ∨
      c.excepcionDeProhibicionAlcanzaHorasExtra = true) := by
    intro h
    rcases h with h | h
    · exact h ha
    · rw [hc] at h
      exact absurd h (by simp)
  refine ⟨hd, ?_⟩
  intro h
  exact hne h.2

/-- [ET 47.7.d] Sin excepción, cualquier actuación de las tres está prohibida dentro del periodo. -/
theorem sin_excepcion_toda_actuacion_esta_prohibida (a : Actuacion) (c : Criterios)
    (hd : a.dentroDelPeriodoDeAplicacion = true) (he : ¬ a.Excepcion) : a.Prohibida c := by
  refine ⟨hd, ?_⟩
  intro h
  exact he h.1

/-- [ET 47.7.d] Las empresas que desarrollen las acciones formativas de la disposición adicional
vigesimoquinta a favor de las personas afectadas tienen derecho a un incremento de crédito para la
financiación de acciones formativas. -/
def DerechoAIncrementoDeCredito (accionesFormativas : Bool) : Prop := accionesFormativas = true

instance (b : Bool) : Decidable (DerechoAIncrementoDeCredito b) :=
  inferInstanceAs (Decidable (_ = true))

/-- [ET 47.7.d] Con acciones formativas hay derecho al incremento de crédito; sin ellas, no. -/
theorem el_incremento_de_credito_exige_formacion :
    DerechoAIncrementoDeCredito true ∧ ¬ DerechoAIncrementoDeCredito false := by decide

/-- [ET 47.7.e] Los beneficios en materia de cotización vinculados al expediente están condicionados
al mantenimiento en el empleo de las personas trabajadoras afectadas. -/
def BeneficiosDeCotizacion (mantenimientoEnElEmpleo : Bool) : Prop := mantenimientoEnElEmpleo = true

instance (b : Bool) : Decidable (BeneficiosDeCotizacion b) :=
  inferInstanceAs (Decidable (_ = true))

/-- [ET 47.7.e] Sin mantenimiento en el empleo no hay beneficios de cotización. -/
theorem sin_mantenimiento_en_el_empleo_no_hay_beneficios :
    ¬ BeneficiosDeCotizacion false := by decide

/-- [ET 47.7.f] Norma que rige la prestación que perciben las personas afectadas. -/
inductive NormaDeLaPrestacion where
  /-- Art. 267 del texto refundido de la Ley General de la Seguridad Social. -/
  | articulo267Lgss
  deriving Repr, DecidableEq

/-- [ET 47.7.f] La prestación se rige por el art. 267 de la LGSS y sus normas de desarrollo. -/
def normaDeLaPrestacion : NormaDeLaPrestacion := .articulo267Lgss

/-! ## El Mecanismo RED: modalidades y activación (art. 47 bis 1 y 2) -/

/-- [ET 47bis.1] Las dos modalidades del Mecanismo RED. -/
inductive Modalidad where
  /-- Cuando se aprecie una coyuntura macroeconómica general que aconseje instrumentos adicionales de
  estabilización. -/
  | ciclica
  /-- Cuando en un sector o sectores se aprecien cambios permanentes que generen necesidades de
  recualificación y procesos de transición profesional. -/
  | sectorial
  deriving Repr, DecidableEq

/-- [ET 47bis.1] Duración máxima, en meses, de la activación: un año en la modalidad cíclica; un año
inicial prorrogable dos veces por seis meses en la sectorial. -/
def duracionMaximaEnMeses : Modalidad → Nat → Nat
  | .ciclica, _ => 12
  | .sectorial, prorrogas => 12 + 6 * min prorrogas 2

/-- [ET 47bis.1] La modalidad cíclica dura un año y no admite prórrogas. -/
example : duracionMaximaEnMeses .ciclica 2 = 12 := by decide

/-- [ET 47bis.1] La sectorial sin prórrogas dura un año. -/
example : duracionMaximaEnMeses .sectorial 0 = 12 := by decide

/-- [ET 47bis.1] Con una prórroga de seis meses, año y medio. -/
example : duracionMaximaEnMeses .sectorial 1 = 18 := by decide

/-- [ET 47bis.1] Con dos prórrogas, dos años. -/
example : duracionMaximaEnMeses .sectorial 2 = 24 := by decide

/-- [ET 47bis.1] La tercera prórroga no cabe: el máximo se queda en dos años. -/
theorem la_tercera_prorroga_no_alarga_la_activacion :
    duracionMaximaEnMeses .sectorial 3 = 24 := by decide

/-- [ET 47bis.1] La modalidad sectorial nunca pasa de dos años. -/
theorem la_sectorial_no_pasa_de_dos_anios (n : Nat) : duracionMaximaEnMeses .sectorial n ≤ 24 := by
  have h : 6 * min n 2 ≤ 12 := by
    simpa using Nat.mul_le_mul_left 6 (Nat.min_le_right n 2)
  show 12 + 6 * min n 2 ≤ 24
  exact Nat.le_trans (Nat.add_le_add_left h 12) (by decide)

/-- [ET 47bis.1] Solo caben dos prórrogas de seis meses. -/
def ProrrogasQueCaben (n : Nat) : Prop := n ≤ 2

instance (n : Nat) : Decidable (ProrrogasQueCaben n) := inferInstanceAs (Decidable (_ ≤ _))

/-- [ET 47bis.1] Dos prórrogas caben. -/
theorem dos_prorrogas_caben : ProrrogasQueCaben 2 := by decide

/-- [ET 47bis.1] La tercera no. -/
theorem la_tercera_prorroga_no_cabe : ¬ ProrrogasQueCaben 3 := by decide

/-- [ET 47bis.3] En la modalidad sectorial la solicitud debe ir acompañada de un plan de
recualificación de las personas afectadas; en la cíclica no se exige. -/
def exigePlanDeRecualificacion : Modalidad → Prop
  | .ciclica => False
  | .sectorial => True

instance (m : Modalidad) : Decidable (exigePlanDeRecualificacion m) := by
  cases m <;> unfold exigePlanDeRecualificacion <;> infer_instance

/-- [ET 47bis.3] La modalidad sectorial exige plan de recualificación. -/
theorem la_sectorial_exige_plan : exigePlanDeRecualificacion .sectorial := by decide

/-- [ET 47bis.3] La cíclica no lo exige. -/
theorem la_ciclica_no_exige_plan : ¬ exigePlanDeRecualificacion .ciclica := by decide

/-- [ET 47bis.2] Activación del Mecanismo RED por el Consejo de Ministros. -/
structure Activacion where
  modalidad : Modalidad
  /-- Propuesta conjunta de las personas titulares de Trabajo y Economía Social, de Asuntos Económicos
  y Transformación Digital, y de Inclusión, Seguridad Social y Migraciones. -/
  propuestaConjunta : Bool
  /-- Informe previo de la Comisión Delegada del Gobierno para Asuntos Económicos. -/
  informeDeLaComisionDelegada : Bool
  /-- Información previa a las organizaciones sindicales y empresariales más representativas a nivel
  estatal antes de elevarse al Consejo de Ministros. -/
  informadasLasOrganizaciones : Bool
  /-- Acuerdo del Consejo de Ministros. -/
  acuerdoDelConsejoDeMinistros : Bool
  deriving Repr, DecidableEq

/-- [ET 47bis.2] La activación es válida con la propuesta conjunta de los tres Ministerios, el
informe previo de la Comisión Delegada, la información a las organizaciones más representativas y el
acuerdo del Consejo de Ministros. -/
def Activacion.Valida (a : Activacion) : Prop :=
  a.propuestaConjunta = true ∧ a.informeDeLaComisionDelegada = true ∧
    a.informadasLasOrganizaciones = true ∧ a.acuerdoDelConsejoDeMinistros = true

instance (a : Activacion) : Decidable a.Valida := by
  unfold Activacion.Valida
  infer_instance

/-- [ET 47bis.2] Con los cuatro extremos, la activación de la modalidad sectorial es válida. -/
example : (Activacion.mk .sectorial true true true true).Valida := by decide

/-- [ET 47bis.2] Sin acuerdo del Consejo de Ministros no hay activación. -/
example : ¬ (Activacion.mk .ciclica true true true false).Valida := by decide

/-- [ET 47bis.2] Sin el informe previo de la Comisión Delegada tampoco. -/
example : ¬ (Activacion.mk .ciclica true false true true).Valida := by decide

/-- [ET 47bis.2] Sin informar a las organizaciones más representativas tampoco. -/
theorem sin_informar_a_las_organizaciones_no_hay_activacion (a : Activacion)
    (h : a.informadasLasOrganizaciones = false) : ¬ a.Valida := by
  intro hv
  simp [Activacion.Valida, h] at hv

/-- [ET 47bis.2] El Acuerdo del Consejo de Ministros y sus consideraciones no son por sí mismos causa
de las medidas en la empresa. -/
structure JustificacionEmpresarial where
  /-- El Acuerdo del Consejo de Ministros que activa el Mecanismo. -/
  acuerdoDelConsejoDeMinistros : Bool
  /-- La documentación acredita que la situación cíclica o sectorial concurre en la empresa. -/
  acreditaLaSituacionEnLaEmpresa : Bool
  deriving Repr, DecidableEq

/-- [ET 47bis.2] [ET 47bis.4] La justificación es suficiente cuando la documentación acredita que la
situación concurre en la empresa: el Acuerdo del Consejo de Ministros no la sustituye. -/
def JustificacionEmpresarial.Suficiente (j : JustificacionEmpresarial) : Prop :=
  j.acreditaLaSituacionEnLaEmpresa = true

instance (j : JustificacionEmpresarial) : Decidable j.Suficiente :=
  inferInstanceAs (Decidable (_ = true))

/-- [ET 47bis.2] Con el Acuerdo del Consejo de Ministros pero sin acreditar la situación en la
empresa, la justificación no es suficiente. -/
example : ¬ (JustificacionEmpresarial.mk true false).Suficiente := by decide

/-- [ET 47bis.2] Acreditada la situación en la empresa, sí. -/
example : (JustificacionEmpresarial.mk true true).Suficiente := by decide

/-- [ET 47bis.2] El Acuerdo del Consejo de Ministros no basta: hace falta acreditar que la situación
concurre en la empresa. -/
theorem el_acuerdo_no_justifica_por_si_solo (j : JustificacionEmpresarial)
    (h : j.acreditaLaSituacionEnLaEmpresa = false) : ¬ j.Suficiente := by
  intro hs
  simp [JustificacionEmpresarial.Suficiente, h] at hs

/-- [ET 47bis.2] Solicitud de convocatoria de la Comisión tripartita del Mecanismo RED. -/
structure SolicitudTripartita where
  /-- La dirigen las organizaciones sindicales y empresariales más representativas a nivel estatal. -/
  deOrganizacionesMasRepresentativas : Bool
  /-- Días hasta la reunión de la Comisión. -/
  diasHastaLaReunion : Nat
  deriving Repr, DecidableEq

/-- [ET 47bis.2] La Comisión tripartita se reúne en el plazo de quince días desde la solicitud. -/
def plazoDeReunionDeLaComisionTripartita : Nat := 15

/-- [ET 47bis.2] La convocatoria es conforme si la piden las organizaciones más representativas a
nivel estatal y la Comisión se reúne dentro de los quince días. -/
def SolicitudTripartita.ConvocatoriaConforme (s : SolicitudTripartita) : Prop :=
  s.deOrganizacionesMasRepresentativas = true ∧ s.diasHastaLaReunion ≤ 15

instance (s : SolicitudTripartita) : Decidable s.ConvocatoriaConforme := by
  unfold SolicitudTripartita.ConvocatoriaConforme
  infer_instance

/-- [ET 47bis.2] Convocada por las organizaciones más representativas a los quince días: conforme. -/
example : (SolicitudTripartita.mk true 15).ConvocatoriaConforme := by decide

/-- [ET 47bis.2] A los dieciséis días ya no. -/
example : ¬ (SolicitudTripartita.mk true 16).ConvocatoriaConforme := by decide

/-- [ET 47bis.2] La Comisión tripartita se convoca en el ámbito de la modalidad sectorial. -/
def convocableEn (m : Modalidad) : Prop := m = .sectorial

instance (m : Modalidad) : Decidable (convocableEn m) := inferInstanceAs (Decidable (_ = _))

/-- [ET 47bis.2] Solo la modalidad sectorial pasa por la Comisión tripartita. -/
theorem la_comision_tripartita_es_solo_sectorial :
    convocableEn .sectorial ∧ ¬ convocableEn .ciclica := by decide

/-! ## El Mecanismo RED: solicitud y resolución (art. 47 bis 3 y 4) -/

/-- [ET 47bis.3] Solicitud empresarial de aplicación del Mecanismo RED, una vez activado. -/
structure SolicitudRed where
  modalidad : Modalidad
  /-- El Mecanismo está activado por el Consejo de Ministros. -/
  mecanismoActivado : Bool
  /-- Solicitud voluntaria dirigida a la autoridad laboral competente. -/
  solicitudALaAutoridadLaboral : Bool
  /-- Comunicación simultánea a la representación de las personas trabajadoras. -/
  comunicacionALaRepresentacion : Bool
  /-- Periodo de consultas en los términos del art. 47.3. -/
  consultas : PeriodoDeConsultas
  /-- Plan de recualificación de las personas afectadas (modalidad sectorial). -/
  planDeRecualificacion : Bool
  /-- Días desde la notificación de inicio hasta el informe de la Inspección. -/
  diasHastaElInformeDeLaInspeccion : Nat
  deriving Repr, DecidableEq

/-- [ET 47bis.3] Plazo del informe de la Inspección de Trabajo y Seguridad Social en el Mecanismo RED:
siete días desde la notificación de inicio. -/
def plazoDelInformeDeLaInspeccionEnElRed : Nat := 7

/-- [ET 47bis.3] La solicitud es tramitable con el Mecanismo activado, la comunicación simultánea a la
representación, un periodo de consultas conforme al art. 47.3 y, en la modalidad sectorial, el plan de
recualificación. -/
def SolicitudRed.Tramitable (s : SolicitudRed) : Prop :=
  s.mecanismoActivado = true ∧ s.solicitudALaAutoridadLaboral = true ∧
    s.comunicacionALaRepresentacion = true ∧ s.consultas.Conforme ∧
      (s.modalidad ≠ .sectorial ∨ s.planDeRecualificacion = true)

instance (s : SolicitudRed) : Decidable s.Tramitable := by
  unfold SolicitudRed.Tramitable
  infer_instance

/-- [ET 47bis.3] Sin el Mecanismo activado no hay solicitud que tramitar. -/
theorem sin_activacion_no_se_tramita (s : SolicitudRed) (h : s.mecanismoActivado = false) :
    ¬ s.Tramitable := by
  intro ht
  simp [SolicitudRed.Tramitable, h] at ht

/-- [ET 47bis.3] En la modalidad sectorial, sin plan de recualificación la solicitud no es
tramitable. -/
theorem la_sectorial_sin_plan_no_se_tramita (s : SolicitudRed) (hm : s.modalidad = .sectorial)
    (hp : s.planDeRecualificacion = false) : ¬ s.Tramitable := by
  intro ht
  simp [SolicitudRed.Tramitable, hm, hp] at ht

/-- [ET 47bis.4] Resolución de la autoridad laboral sobre la solicitud empresarial. -/
structure ResolucionRed where
  /-- Días naturales transcurridos desde la comunicación de la conclusión del periodo de
  consultas. -/
  diasDesdeLaConclusion : Nat
  /-- Ha recaído pronunciamiento expreso. -/
  expresa : Bool
  /-- El periodo de consultas concluyó con acuerdo. -/
  conAcuerdo : Bool
  /-- La resolución estima la solicitud empresarial. -/
  estima : Bool
  deriving Repr, DecidableEq

/-- [ET 47bis.4] Plazo máximo de resolución, en días naturales desde la conclusión del periodo de
consultas: siete. -/
def plazoDeResolucionRed : Nat := 7

/-- [ET 47bis.4] La medida queda autorizada si el periodo de consultas concluyó con acuerdo (la
autoridad laboral autorizará la aplicación del mecanismo), si la resolución dictada en plazo estima
la solicitud o si, transcurrido el plazo, no hay pronunciamiento expreso. -/
def ResolucionRed.Autoriza (r : ResolucionRed) : Prop :=
  r.conAcuerdo = true ∨
    (r.expresa = true ∧ r.diasDesdeLaConclusion ≤ plazoDeResolucionRed ∧ r.estima = true) ∨
      (r.expresa = false ∨ plazoDeResolucionRed < r.diasDesdeLaConclusion)

instance (r : ResolucionRed) : Decidable r.Autoriza :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [ET 47bis.4] Con acuerdo, la autoridad laboral autoriza la aplicación del mecanismo. -/
example : (ResolucionRed.mk 0 false true true).Autoriza := by decide

/-- [ET 47bis.4] Sin acuerdo, una resolución que estima la solicitud dentro de plazo autoriza. -/
example : (ResolucionRed.mk 7 true false true).Autoriza := by decide

/-- [ET 47bis.4] Sin acuerdo, una desestimación expresa en plazo no autoriza. -/
example : ¬ (ResolucionRed.mk 7 true false false).Autoriza := by decide

/-- [ET 47bis.4] Sin acuerdo y sin resolución, el silencio de siete días autoriza la medida. -/
example : (ResolucionRed.mk 8 true false false).Autoriza := by decide

/-- [ET 47bis.4] Con acuerdo, la autoridad laboral autoriza aunque no dicte resolución. -/
theorem con_acuerdo_se_autoriza (r : ResolucionRed) (h : r.conAcuerdo = true) : r.Autoriza :=
  Or.inl h

/-- [ET 47bis.4] El silencio de siete días autoriza también sin acuerdo: el precepto no distingue. -/
theorem el_silencio_autoriza_sin_acuerdo (r : ResolucionRed) (he : r.expresa = false) :
    r.Autoriza :=
  Or.inr (Or.inr (Or.inl he))

/-- [ET 47bis.4] Una desestimación expresa dictada en plazo y sin acuerdo no autoriza la medida. -/
theorem desestimacion_en_plazo_no_autoriza (r : ResolucionRed) (h : r.conAcuerdo = false)
    (he : r.expresa = true) (hd : r.diasDesdeLaConclusion ≤ plazoDeResolucionRed)
    (hest : r.estima = false) : ¬ r.Autoriza := by
  intro hk
  rcases hk with hk | hk | hk
  · rw [h] at hk
    simp at hk
  · rw [hest] at hk.2.2
    simp at hk.2.2
  · rw [he] at hk
    simp at hk

/-- [ET 47bis.4] Una resolución tardía no evita el silencio: la medida ya estaba autorizada al vencer
los siete días. -/
theorem la_resolucion_tardia_del_red_autoriza_igual (r : ResolucionRed)
    (h : plazoDeResolucionRed < r.diasDesdeLaConclusion) : r.Autoriza :=
  Or.inr (Or.inr (Or.inr h))

/-- [ET 47bis.4] El informe de la Inspección del Mecanismo RED se evacua en siete días, menos que los
quince del ERTE por causas ETOP. -/
theorem el_informe_del_red_va_mas_rapido :
    plazoDelInformeDeLaInspeccionEnElRed < plazoDelInformeDeLaInspeccionEtop := by decide

/-! ## Normas comunes del Mecanismo RED (art. 47 bis 5) -/

/-- [ET 47bis.3] [ET 47bis.5] Apartados del art. 47 a los que remite el Mecanismo RED: el
procedimiento del 47bis.3 remite al 47.5 y al 47.3; el 47bis.5.a, al 47.4 y al 47.7. -/
def remiteAl47 (apartado : Nat) : Prop :=
  apartado = 3 ∨ apartado = 4 ∨ apartado = 5 ∨ apartado = 7

instance (n : Nat) : Decidable (remiteAl47 n) := inferInstanceAs (Decidable (_ ∨ _ ∨ _ ∨ _))

/-- [ET 47bis.5] El Mecanismo RED toma del art. 47 la prórroga y las normas comunes. -/
example : remiteAl47 4 ∧ remiteAl47 7 := by decide

/-- [ET 47bis.5] El Mecanismo RED no se rige por las causas ETOP de los apartados 1 y 2: su
presupuesto es la activación y la situación cíclica o sectorial que la empresa acredite. -/
theorem el_red_no_se_rige_por_las_causas_etop : ¬ remiteAl47 1 ∧ ¬ remiteAl47 2 := by decide

/-- [ET 47bis.5] Las prohibiciones del art. 47.7.d se aplican igual al Mecanismo RED: el predicado es
el mismo. -/
def ProhibidaEnElRed (a : Actuacion) (c : Criterios := {}) : Prop := Actuacion.Prohibida a c

instance (a : Actuacion) (c : Criterios) : Decidable (ProhibidaEnElRed a c) :=
  inferInstanceAs (Decidable (Actuacion.Prohibida a c))

/-- [ET 47bis.5] Las prohibiciones de horas extraordinarias, externalizaciones y contrataciones son
las mismas en el ERTE y en el Mecanismo RED. -/
theorem las_prohibiciones_son_las_mismas (a : Actuacion) (c : Criterios) :
    ProhibidaEnElRed a c ↔ Actuacion.Prohibida a c := Iff.rfl

/-- [ET 47bis.5] Las personas cubiertas por un Mecanismo RED se benefician de las medidas de
protección social de la disposición adicional cuadragésima primera de la LGSS y son colectivo
prioritario para la formación profesional para el empleo. -/
structure ProteccionSocialRed where
  /-- Se aplica la disposición adicional cuadragésima primera de la LGSS. -/
  disposicionAdicional41Lgss : Bool
  /-- Se reconoce la consideración de colectivo prioritario en la formación. -/
  colectivoPrioritarioEnFormacion : Bool
  deriving Repr, DecidableEq

/-- [ET 47bis.5] La protección social está reconocida si concurren las dos previsiones. -/
def ProteccionSocialRed.Reconocida (p : ProteccionSocialRed) : Prop :=
  p.disposicionAdicional41Lgss = true ∧ p.colectivoPrioritarioEnFormacion = true

instance (p : ProteccionSocialRed) : Decidable p.Reconocida :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 47bis.5] Sin la consideración de colectivo prioritario no está plenamente reconocida. -/
example : ¬ (ProteccionSocialRed.mk true false).Reconocida := by decide

/-- [ET 47bis.5] Control de la aplicación del Mecanismo por la Inspección de Trabajo y Seguridad
Social y el Servicio Público de Empleo Estatal. -/
structure ControlDelMecanismo where
  /-- Hay programación de actuaciones periódicas y de ejecución continuada. -/
  actuacionesProgramadas : Bool
  /-- La Inspección tiene acceso a los datos incorporados por procedimientos automatizados. -/
  accesoDeLaInspeccionALosDatos : Bool
  deriving Repr, DecidableEq

/-- [ET 47bis.5] El control es conforme si hay actuaciones programadas y la Inspección accede a los
datos de aplicación del Mecanismo. -/
def ControlDelMecanismo.Conforme (c : ControlDelMecanismo) : Prop :=
  c.actuacionesProgramadas = true ∧ c.accesoDeLaInspeccionALosDatos = true

instance (c : ControlDelMecanismo) : Decidable c.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

/-! ## El Fondo RED (art. 47 bis 6) -/

/-- [ET 47bis.6] Fondo RED de Flexibilidad y Estabilización del Empleo. -/
structure FondoRed where
  /-- Tiene personalidad jurídica propia. -/
  personalidadJuridicaPropia : Bool
  /-- Está adscrito al Ministerio de Trabajo y Economía Social. -/
  adscritoATrabajoYEconomiaSocial : Bool
  deriving Repr, DecidableEq

/-- [ET 47bis.6] El Fondo es un fondo sin personalidad jurídica adscrito al Ministerio de Trabajo y
Economía Social. -/
def FondoRed.Conforme (f : FondoRed) : Prop :=
  f.personalidadJuridicaPropia = false ∧ f.adscritoATrabajoYEconomiaSocial = true

instance (f : FondoRed) : Decidable f.Conforme := inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 47bis.6] Un fondo con personalidad jurídica propia no se ajusta al precepto. -/
example : ¬ (FondoRed.mk true true).Conforme := by decide

/-- [ET 47bis.6] El Fondo del precepto es conforme. -/
example : (FondoRed.mk false true).Conforme := by decide

/-- [ET 47bis.6] El Fondo RED no tiene personalidad jurídica. -/
theorem el_fondo_no_tiene_personalidad_juridica (f : FondoRed) (h : f.Conforme) :
    f.personalidadJuridicaPropia = false := h.1

/-- [ET 47bis.6] Recursos del Fondo. -/
inductive RecursoDelFondo where
  /-- Excedentes de ingresos que financian las prestaciones por desempleo. -/
  | excedentesDeLasPrestacionesPorDesempleo
  /-- Aportaciones consignadas en los Presupuestos Generales del Estado. -/
  | aportacionesDeLosPresupuestosGeneralesDelEstado
  /-- Aportaciones de los instrumentos de financiación de la Unión Europea. -/
  | aportacionesDeLaUnionEuropea
  /-- Rendimientos de cualquier naturaleza que genere el Fondo. -/
  | rendimientosDelPropioFondo
  deriving Repr, DecidableEq

/-- [ET 47bis.6] Los cuatro recursos que el precepto asigna al Fondo. -/
def recursosDelFondo : List RecursoDelFondo :=
  [.excedentesDeLasPrestacionesPorDesempleo, .aportacionesDeLosPresupuestosGeneralesDelEstado,
    .aportacionesDeLaUnionEuropea, .rendimientosDelPropioFondo]

/-- [ET 47bis.6] El Fondo se nutre de cuatro clases de recursos. -/
theorem el_fondo_tiene_cuatro_recursos : recursosDelFondo.length = 4 := by decide

/-- [ET 47bis.6] Finalidades del Fondo: prestaciones, exenciones de cotización y costes de formación. -/
inductive FinDelFondo where
  | prestaciones
  | exencionesDeCotizacion
  | costesDeFormacion
  deriving Repr, DecidableEq

/-! ## Las vías, en contraste -/

/-- [ET 47.3] [ET 47.5] [ET 47bis.4] Solo el ERTE por causas ETOP se aplica sin resolución de la
autoridad laboral; la fuerza mayor exige constatación y el Mecanismo RED, autorización. -/
theorem solo_el_erte_etop_prescinde_de_la_autoridad :
    ¬ requiereAutorizacion .etop ∧ requiereAutorizacion .fuerzaMayor ∧
      requiereAutorizacion .fuerzaMayorPorAutoridad ∧ requiereAutorizacion .mecanismoRed := by
  decide

/-- [ET 47.5] [ET 47bis.4] La resolución de la fuerza mayor tiene cinco días y la del Mecanismo RED,
siete: el mismo silencio positivo, con plazos distintos. -/
theorem los_plazos_de_resolucion_difieren :
    plazoDeResolucionDeFuerzaMayor = 5 ∧ plazoDeResolucionRed = 7 := by decide

/-- [ET 47.7.d] En las dos vías la prohibición de horas extraordinarias alcanza a todo el periodo de
aplicación, sin excepción formativa. -/
theorem las_horas_extraordinarias_estan_prohibidas_en_las_dos_vias (a : Actuacion) (c : Criterios)
    (ha : a.actividad = .horasExtraordinarias) (hd : a.dentroDelPeriodoDeAplicacion = true)
    (hc : c.excepcionDeProhibicionAlcanzaHorasExtra = false) :
    Actuacion.Prohibida a c ∧ ProhibidaEnElRed a c :=
  ⟨las_horas_extraordinarias_no_tienen_excepcion a c ha hd hc,
    las_horas_extraordinarias_no_tienen_excepcion a c ha hd hc⟩

end LeyEspanola.ET.ErteYMecanismoRed
