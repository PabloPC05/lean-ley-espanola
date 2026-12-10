import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.Calendario

/-!
# Título I, Capítulo III, Sección 1.ª. Movilidad funcional, movilidad geográfica y modificación
# sustancial de condiciones de trabajo (arts. 39 a 41 ET)

RDL 2/2015, texto refundido de la Ley del Estatuto de los Trabajadores, texto consolidado oficial del
BOE a 2026-12-04 (`fuentes/es/BOE-A-2015-11430.md`).

Se formaliza:
* [ET 39.1] la movilidad funcional se ajusta a las titulaciones precisas y respeta la dignidad;
* [ET 39.2] fuera del grupo profesional hacen falta razones técnicas u organizativas y el tiempo
  imprescindible; el deber de comunicar la decisión y sus razones a la representación; las acciones
  del trabajador con funciones superiores por más de seis meses en un año u ocho en dos (ascenso,
  cobertura de la vacante, diferencia salarial, acumulables) y la reclamación ante la jurisdicción
  social contra la negativa de la empresa;
* [ET 39.3] retribución de las funciones efectivamente realizadas, retribución de origen en las
  inferiores, e imposibilidad de invocar ineptitud sobrevenida o falta de adaptación;
* [ET 39.4] cauces del cambio de funciones distintas de las pactadas fuera de los supuestos del
  artículo;
* [ET 40.1] requisitos del traslado, notificación con treinta días, opción entre traslado con
  compensación y extinción con veinte días por año y tope de doce mensualidades, impugnación y
  fraude de ley por traslados sucesivos;
* [ET 40.2] traslado colectivo (totalidad del centro de más de cinco trabajadores o umbrales de
  diez, diez por ciento y treinta en noventa días), periodo de consultas de quince días como máximo,
  comisión representativa (siete o quince días, trece miembros), acuerdo y sus mayorías, mediación o
  arbitraje, conflicto colectivo;
* [ET 40.3] traslado del cónyuge a la misma localidad si hay puesto de trabajo;
* [ET 40.4] derecho preferente de las víctimas de violencia de género, violencia sexual y terrorismo,
  deber de comunicar vacantes, duración inicial de seis a doce meses con reserva del puesto y las tres
  salidas al término;
* [ET 40.5] el mismo régimen para quien acredita la necesidad de tratamiento fuera de su localidad;
* [ET 40.6] desplazamiento temporal: gastos, preaviso suficiente con mínimo de cinco días laborables
  por encima de tres meses, permiso de cuatro días laborables por cada tres meses, recurso y
  conversión en traslado cuando en tres años se pasa de doce meses;
* [ET 40.7] prioridad de permanencia de los representantes legales y su ampliación por convenio;
* [ET 41.1] razones probadas y materias a) a f) de la modificación sustancial;
* [ET 41.2] condiciones alcanzables y carácter colectivo (umbrales) o individual;
* [ET 41.3] preaviso de quince días, rescisión indemnizada de veinte días por año con tope de nueve
  mensualidades en las letras a), b), c), d) y f), impugnación y fraude de ley;
* [ET 41.4] periodo de consultas, interlocutores, comisión representativa, acuerdo, mediación o
  arbitraje y presunción de las causas cuando hay acuerdo;
* [ET 41.5] notificación y efectos en los siete días siguientes, conflicto colectivo;
* [ET 41.6] remisión al art. 82.3 para las condiciones de los convenios del título III;
* [ET 41.7] remisión al art. 40 en materia de traslados.

Queda fuera de la formalización, y se advierte aquí porque el texto lo regula con remisiones
concretas: la [ET 40.2] y la [ET 41.4] remiten a los sujetos del art. 41.4 el orden de la
interlocución, que este módulo sí modela, pero el detalle del procedimiento de mediación y arbitraje
lo deja el texto a «el que sea de aplicación en el ámbito de la empresa», que aquí es un dato.

No formalizado: ninguno de los apartados 39.1 a 41.7 carece de regla comprobable; lo que en cada uno
es proclamación o estándar sin cifra se modela como dato booleano (por ejemplo, la «antelación
suficiente» del art. 40.6 o la negociación «de buena fe» del art. 40.2 y del art. 41.4).

Simplificaciones:
* Los grupos profesionales, las funciones y las materias son números o etiquetas: lo que el convenio
  de aplicación decida en cada empresa no se modela.
  Caso: dos empresas con el mismo convenio pero distintos grupos profesionales numerados al revés
  obtienen resultados distintos al comparar grupos; el modelo solo compara los números que se le dan.
  Fuente: art. 22 ET, que remite la definición de grupo profesional a la negociación colectiva.
* Las cuantías se miden en días de salario, no en euros y meses: veinte días por año de servicio se
  aplican como `20 * meses / 12`, y el tope en mensualidades se pasa a días con `Parametros`.
  Caso: quien lleva dieciocho meses cobra treinta días de salario, no veinte ni veintiocho.
  Fuente: art. 40.1 ET, que ordena «prorrateándose por meses los periodos de tiempo inferiores a un
  año»; la equivalencia mensualidad/días no la fija el precepto y va en `Parametros`.

Interpretaciones:
* [ET 39.2] Los grupos profesionales se ordenan: uno es superior a otro cuando su número es mayor.
  Caso: las funciones del grupo 2 encomendadas a quien está en el 1 son funciones superiores y abren
  la reclamación del art. 39.2, y las del grupo 1 a quien está en el 2 son inferiores y solo
  mantienen la retribución de origen del art. 39.3.
  Fuente: art. 39.2 y 39.3 ET, que hablan de «funciones superiores a las del grupo profesional» y de
  «encomienda de funciones inferiores» sin numerar los grupos.
* [ET 39.3] «Mantendrá la retribución de origen» se lee como suelo, no como cuantía cerrada, y por
  eso la bifurcación está en `Criterios.retribucionDeOrigenEsPiso`.
  Caso: quien pasa a funciones inferiores mejor pagadas: con la lectura adoptada cobra lo de las
  funciones nuevas; con la otra, lo de origen.
  Fuente: art. 39.3 ET, que dice «mantendrá» y no «percibirá».
* [ET 40.6] El permiso de cuatro días laborables se devenga por cada tres meses completos.
  Caso: un desplazamiento de cinco meses da cuatro días y no seis o siete.
  Fuente: art. 40.6 ET, «cuatro días laborables en su domicilio de origen por cada tres meses de
  desplazamiento».
* [ET 40.7] El convenio solo añade colectivos a la prioridad de permanencia y no puede posponer a
  los representantes legales; la bifurcación está en
  `Criterios.convenioPuedeDesplazarALosRepresentantes`.
  Caso: un convenio que ordena primero a los mayores de cincuenta y cinco años: con la lectura
  adoptada los representantes siguen teniendo prioridad y con la otra no.
  Fuente: art. 40.7 ET, que dice «se podrán establecer prioridades de permanencia a favor de
  trabajadores de otros colectivos», sin prever la exclusión de los representantes.
* [ET 40.2] y [ET 41.4] «Negociar de buena fe» y la constitución efectiva de la comisión no se
  pueden comprobar con los datos del expediente; se modela el plazo y la composición, y la buena fe
  queda como un dato booleano que el expediente declara.
  Caso: una empresa que constituye la comisión en plazo y cierra las consultas en quince días cumple
  el modelo aunque no haya movido un ápice su propuesta inicial.
  Fuente: art. 40.2 ET y art. 41.4 ET.

Dudas:
* [ET 41.3] El tope de nueve mensualidades se aplica a la indemnización «de veinte días de salario por
  año de servicio prorrateándose por meses los periodos inferiores a un año y con un máximo de nueve
  meses»: el precepto dice «nueve meses» y el art. 40.1 dice «doce mensualidades» para lo mismo.
  Caso: cuarenta años de servicio dan trescientos sesenta días de salario por traslado y doscientos
  setenta por modificación sustancial.
  Fuente: art. 40.1 ET («doce mensualidades») y art. 41.3 ET («nueve meses»); el modelo los trata como
  la misma unidad, que es lo que hace el precepto al hablar de mensualidad y de mes.

Laguna: [ET 39.2] exige «previo informe del comité o, en su caso, de los delegados de personal» para
reclamar contra la negativa de la empresa, y no dice qué ocurre en un centro sin comité ni delegados;
el modelo exige que exista alguno de los dos, de modo que en ese centro la reclamación no es admisible
con los solos datos del precepto.

Fricción: [ET 40.2] y [ET 41.2] fijan los mismos umbrales (diez trabajadores, diez por ciento, treinta
en noventa días), pero el art. 40.2 añade el supuesto de la totalidad del centro de trabajo con más de
cinco trabajadores y el art. 41.2 no lo tiene: un cambio que afecta a todo un centro de seis
trabajadores es traslado colectivo y no es modificación sustancial colectiva.
-/

namespace LeyEspanola.ET.MovilidadYModificacion

open LeyEspanola

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 39.3: en la encomienda de funciones inferiores, ¿la retribución de origen es un suelo
  (`true`, lectura adoptada) o la cuantía que se percibe sin más (`false`)?
  Caso: quien pasa a funciones inferiores mejor pagadas: con `true` cobra lo de las funciones nuevas y
  con `false` cobra lo de origen.
  Fuente: art. 39.3 ET, «mantendrá la retribución de origen». -/
  retribucionDeOrigenEsPiso : Bool := true
  /-- Art. 40.7: ¿puede el convenio colectivo posponer a los representantes legales en la prioridad de
  permanencia? `false` = no, solo añade colectivos (lectura adoptada); `true` = sí, puede ordenarlos.
  Caso: un convenio que ordena primero a los mayores de cincuenta y cinco años.
  Fuente: art. 40.7 ET, «se podrán establecer prioridades de permanencia a favor de trabajadores de
  otros colectivos». -/
  convenioPuedeDesplazarALosRepresentantes : Bool := false
  /-- Art. 41.7 frente al art. 41.6: si la medida es a la vez un traslado con cambio de residencia y
  una condición fijada en convenio del título III, ¿rige el art. 40 (`true`, lectura adoptada) o el
  art. 82.3 (`false`)?
  Caso: un convenio que fija el centro de trabajo de un colectivo y la empresa quiere trasladarlo de
  localidad.
  Fuente: art. 41.6 ET («deberá realizarse conforme a lo establecido en el artículo 82.3») y art. 41.7
  ET («en materia de traslados se estará a lo dispuesto en las normas específicas establecidas en el
  artículo 40»). -/
  elTrasladoSeRigePorEl40 : Bool := true

/-! ## Parámetros que el texto no fija -/

/-- Cifras que el texto no da y que el modelo necesita para contar en días. -/
structure Parametros where
  /-- Días de salario que se toman por mensualidad al aplicar los topes «doce mensualidades»
  (art. 40.1 y 40.4) y «nueve meses» (art. 41.3), y días que se toman por mes al medir la duración de
  los desplazamientos del art. 40.6.
  Caso: con veinte días por mes, el tope del traslado son trescientos días de salario y con treinta,
  trescientos sesenta días.
  Fuente: ni el art. 40.1 ni el art. 41.3 ET dicen cuántos días tiene la mensualidad. -/
  diasPorMensualidad : Nat := 30

/-! ## Art. 39. Movilidad funcional -/

/-- Grupo profesional. El texto no numera los grupos: el modelo los ordena, de modo que un grupo es
superior a otro cuando su número es mayor (ver la interpretación del art. 39.2 en el docstring del
módulo). -/
abbrev GrupoProfesional := Nat

/-- Función o puesto de trabajo, tal como lo identifica la empresa. -/
abbrev Funcion := Nat

/-- Relación de la función encomendada con el grupo profesional del trabajador. -/
inductive NaturalezaFuncion where
  /-- La misma función. -/
  | laMisma
  /-- Otra función dentro del mismo grupo profesional. -/
  | delMismoGrupo
  /-- Una función de un grupo profesional superior. -/
  | deGrupoSuperior
  /-- Una función de un grupo profesional inferior. -/
  | deGrupoInferior
  deriving Repr, DecidableEq

/-- Un cambio de funciones en la empresa. -/
structure CambioDeFunciones where
  /-- Funciones que venía realizando el trabajador. -/
  habituales : Funcion := 0
  /-- Funciones que se le encomiendan. -/
  nuevas : Funcion := 0
  /-- Relación de las funciones nuevas con el grupo profesional del trabajador. -/
  naturaleza : NaturalezaFuncion := .laMisma
  /-- Las funciones nuevas exigen una titulación académica o profesional determinada. -/
  exigeTitulacion : Bool := false
  /-- El trabajador tiene esa titulación. -/
  tieneTitulacion : Bool := true
  /-- La encomienda respeta la dignidad del trabajador. -/
  respetaDignidad : Bool := true
  deriving Repr, DecidableEq

/-- [ET 39.1] «La movilidad funcional en la empresa se efectuará de acuerdo a las titulaciones
académicas o profesionales precisas para ejercer la prestación laboral y con respeto a la dignidad
del trabajador»: si las funciones nuevas exigen titulación, el trabajador ha de tenerla, y en todo
caso la encomienda ha de respetar su dignidad. -/
def CambioDeFunciones.RespetaTitulacionYDignidad (c : CambioDeFunciones) : Prop :=
  (c.exigeTitulacion = true → c.tieneTitulacion = true) ∧ c.respetaDignidad = true

instance (c : CambioDeFunciones) : Decidable c.RespetaTitulacionYDignidad := by
  unfold CambioDeFunciones.RespetaTitulacionYDignidad
  infer_instance

/-- [ET 39.2] Las funciones encomendadas no corresponden al grupo profesional del trabajador. -/
def CambioDeFunciones.EsDeOtroGrupo (c : CambioDeFunciones) : Prop :=
  c.naturaleza = .deGrupoSuperior ∨ c.naturaleza = .deGrupoInferior

instance (c : CambioDeFunciones) : Decidable c.EsDeOtroGrupo :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Una función del grupo superior es una función superior a las del grupo del trabajador. -/
def CambioDeFunciones.EsDeGrupoSuperior (c : CambioDeFunciones) : Prop :=
  c.naturaleza = .deGrupoSuperior

instance (c : CambioDeFunciones) : Decidable c.EsDeGrupoSuperior :=
  inferInstanceAs (Decidable (_ = _))

/-- Una función del grupo inferior es una función inferior a las del grupo del trabajador. -/
def CambioDeFunciones.EsDeGrupoInferior (c : CambioDeFunciones) : Prop :=
  c.naturaleza = .deGrupoInferior

instance (c : CambioDeFunciones) : Decidable c.EsDeGrupoInferior :=
  inferInstanceAs (Decidable (_ = _))

/-- [ET 39.2] Las funciones del grupo profesional del trabajador no son «de otro grupo», y las de
los grupos superior e inferior sí. -/
example : ¬ CambioDeFunciones.EsDeOtroGrupo { naturaleza := .delMismoGrupo } := by decide
example : CambioDeFunciones.EsDeOtroGrupo { naturaleza := .deGrupoSuperior } := by decide
example : CambioDeFunciones.EsDeOtroGrupo { naturaleza := .deGrupoInferior } := by decide

/-- [ET 39.1] Con titulación dentro del mismo grupo se puede mover al trabajador. -/
example : CambioDeFunciones.RespetaTitulacionYDignidad
    { exigeTitulacion := true, tieneTitulacion := true } := by decide

/-- [ET 39.1] Sin la titulación que la función exige no hay movilidad funcional admisible. -/
example : ¬ CambioDeFunciones.RespetaTitulacionYDignidad
    { exigeTitulacion := true, tieneTitulacion := false } := by decide

/-- [ET 39.1] Tampoco la hay si la encomienda no respeta la dignidad del trabajador, aunque la
titulación sobre. -/
example : ¬ CambioDeFunciones.RespetaTitulacionYDignidad { respetaDignidad := false } := by decide

/-- [ET 39.1] Si la función no exige titulación, el trabajador no necesita ninguna. -/
theorem sin_titulacion_exigida_no_hace_falta (c : CambioDeFunciones) (h : c.exigeTitulacion = false)
    (hd : c.respetaDignidad = true) : c.RespetaTitulacionYDignidad := by
  refine ⟨?_, hd⟩
  rw [h]
  simp

/-- [ET 39.1] Una encomienda que exige una titulación de la que el trabajador carece no respeta la
titulación precisa, aunque sea dentro del mismo grupo profesional y respete su dignidad. -/
theorem sin_titulacion_no_hay_movilidad (c : CambioDeFunciones) (h1 : c.exigeTitulacion = true)
    (h2 : c.tieneTitulacion = false) : ¬ c.RespetaTitulacionYDignidad := by
  intro h
  have ht := h.1
  rw [h1, h2] at ht
  simp at ht

/-- [ET 39.1] El respeto a la dignidad es una condición aparte de la titulación: puede faltar con la
titulación en regla y sobrar sin ella. -/
theorem la_dignidad_es_independiente_de_la_titulacion :
    (∃ c : CambioDeFunciones, c.RespetaTitulacionYDignidad ∧ c.exigeTitulacion = false) ∧
      (∃ c : CambioDeFunciones, ¬ c.RespetaTitulacionYDignidad ∧ c.tieneTitulacion = true) := by
  refine ⟨⟨⟨0, 0, .laMisma, false, true, true⟩, by decide, rfl⟩,
    ⟨⟨0, 0, .laMisma, true, true, false⟩, by decide, rfl⟩⟩

/-- [ET 39.2] Encomienda de funciones que no corresponden al grupo profesional del trabajador. -/
structure Encomienda where
  cambio : CambioDeFunciones := {}
  /-- Concurren razones técnicas u organizativas que la justifican. -/
  razonesTecnicasUOrganizativas : Bool := false
  /-- Días que dura la encomienda. -/
  dias : Nat := 0
  /-- Días que de verdad hacen falta para atender la situación: el «tiempo imprescindible». -/
  diasImprescindibles : Nat := 0
  /-- Se ha comunicado la decisión y sus razones a los representantes de los trabajadores. -/
  comunicadaALosRepresentantes : Bool := false
  deriving Repr

/-- [ET 39.1] [ET 39.2] Licitud de la encomienda: dentro del grupo basta con el respeto a la
titulación y a la dignidad del art. 39.1; fuera del grupo hacen falta, además, razones técnicas u
organizativas y que dure «el tiempo imprescindible para su atención». -/
def Encomienda.Licita (e : Encomienda) : Prop :=
  e.cambio.RespetaTitulacionYDignidad ∧
    (e.cambio.EsDeOtroGrupo → (e.razonesTecnicasUOrganizativas = true ∧ e.dias ≤ e.diasImprescindibles))

instance (e : Encomienda) : Decidable e.Licita := by
  unfold Encomienda.Licita
  infer_instance

/-- [ET 39.2] La encomienda dura más de lo imprescindible. -/
def Encomienda.ExcedeElTiempoImprescindible (e : Encomienda) : Prop := e.diasImprescindibles < e.dias

instance (e : Encomienda) : Decidable e.ExcedeElTiempoImprescindible :=
  inferInstanceAs (Decidable (_ < _))

/-- [ET 39.2] Dentro del grupo profesional no hacen falta razones técnicas ni organizativas. -/
example : Encomienda.Licita { cambio := { naturaleza := .delMismoGrupo } } := by decide

/-- [ET 39.2] Fuera del grupo, sin razones técnicas u organizativas, la encomienda es ilícita. -/
example : ¬ Encomienda.Licita
    { cambio := { naturaleza := .deGrupoSuperior }, dias := 10, diasImprescindibles := 10 } := by decide

/-- [ET 39.2] Fuera del grupo, con razones pero por más tiempo del imprescindible, también. -/
example : ¬ Encomienda.Licita
    { cambio := { naturaleza := .deGrupoInferior }, razonesTecnicasUOrganizativas := true,
      dias := 11, diasImprescindibles := 10 } := by decide

/-- [ET 39.2] Fuera del grupo, con razones y por el tiempo imprescindible, la encomienda es lícita. -/
example : Encomienda.Licita
    { cambio := { naturaleza := .deGrupoSuperior }, razonesTecnicasUOrganizativas := true,
      dias := 10, diasImprescindibles := 10 } := by decide

/-- [ET 39.2] Una encomienda de funciones de otro grupo sin razones técnicas u organizativas es
ilicita, aunque dure exactamente el tiempo imprescindible. -/
theorem fuera_del_grupo_exige_razones (e : Encomienda) (h : e.cambio.EsDeOtroGrupo)
    (hr : e.razonesTecnicasUOrganizativas = false) (ht : e.dias ≤ e.diasImprescindibles) :
    ¬ e.Licita := by
  intro hl
  have htrue := (hl.2 h).1
  rw [hr] at htrue
  simp at htrue

/-- [ET 39.2] Y también lo es la que se prolonga más allá de lo imprescindible, aunque haya razones. -/
theorem exceder_el_tiempo_imprescindible_hace_ilicita_la_encomienda (e : Encomienda)
    (h : e.cambio.EsDeOtroGrupo) (he : e.ExcedeElTiempoImprescindible) : ¬ e.Licita := by
  intro hl
  have hle := (hl.2 h).2
  exact absurd hle (Nat.not_le_of_lt he)

/-- [ET 39.2] Deber de comunicar la decisión y sus razones a los representantes de los trabajadores.
Es un deber propio, distinto de la licitud de la encomienda: el precepto no anuda su incumplimiento a
la nulidad de la medida. -/
def Encomienda.CumpleElDeberDeComunicar (e : Encomienda) : Prop :=
  e.comunicadaALosRepresentantes = true

instance (e : Encomienda) : Decidable e.CumpleElDeberDeComunicar :=
  inferInstanceAs (Decidable (_ = true))

/-- [ET 39.2] El deber de comunicación es independiente: hay encomiendas lícitas que lo incumplen. -/
theorem el_deber_de_comunicar_es_independiente_de_la_licitud :
    ∃ e : Encomienda, e.Licita ∧ ¬ e.CumpleElDeberDeComunicar :=
  ⟨⟨{ cambio := { naturaleza := .delMismoGrupo } }, false, 0, 0, false⟩, by decide, by decide⟩

/-- [ET 39.2] Meses de encomienda de funciones superiores dentro de los periodos de referencia. -/
structure MesesSuperiores where
  /-- Meses de funciones superiores dentro del año de referencia. -/
  enUnAnio : Nat := 0
  /-- Meses de funciones superiores dentro de los dos años de referencia. -/
  enDosAnios : Nat := 0
  deriving Repr, DecidableEq

/-- [ET 39.2] Periodos distintos que la negociación colectiva puede fijar «a efectos de reclamar la
cobertura de vacantes». `none` deja el periodo del precepto: seis meses en un año, ocho en dos. -/
structure PeriodosDeConvenio where
  enUnAnio : Option Nat := none
  enDosAnios : Option Nat := none
  deriving Repr, DecidableEq

def PeriodosDeConvenio.mesesEnUnAnio (p : PeriodosDeConvenio) : Nat := p.enUnAnio.getD 6

def PeriodosDeConvenio.mesesEnDosAnios (p : PeriodosDeConvenio) : Nat := p.enDosAnios.getD 8

/-- [ET 39.2] El trabajador supera los umbrales cuando ha desempeñado funciones superiores «por un
periodo superior a seis meses durante un año u ocho durante dos años». -/
def MesesSuperiores.SuperaUmbral (m : MesesSuperiores) (p : PeriodosDeConvenio := {}) : Prop :=
  p.mesesEnUnAnio < m.enUnAnio ∨ p.mesesEnDosAnios < m.enDosAnios

instance (m : MesesSuperiores) (p : PeriodosDeConvenio) : Decidable (m.SuperaUmbral p) := by
  unfold MesesSuperiores.SuperaUmbral
  infer_instance

/-- [ET 39.2] Seis meses justos en un año no bastan: el precepto dice «superior a seis meses». -/
theorem seis_meses_no_bastan : ¬ (⟨6, 6⟩ : MesesSuperiores).SuperaUmbral {} := by decide

/-- [ET 39.2] Siete meses en un año bastan; y ocho en dos años no, porque han de ser más de ocho. -/
theorem siete_meses_en_un_anio_bastan : (⟨7, 8⟩ : MesesSuperiores).SuperaUmbral {} := by decide

/-- Las acciones que el art. 39.2 reconoce al trabajador con funciones superiores. -/
inductive Accion39 where
  /-- Reclamar el ascenso. -/
  | ascenso
  /-- Reclamar la cobertura de la vacante correspondiente. -/
  | coberturaDeVacante
  /-- Reclamar la diferencia salarial correspondiente. -/
  | diferenciaSalarial
  deriving Repr, DecidableEq

/-- [ET 39.2] Acciones del trabajador que ha desempeñado funciones superiores. El ascenso se reclama
con los umbrales del precepto —más de seis meses en un año u ocho en dos— y no procede «si a ello no
obsta lo dispuesto en convenio colectivo»; la cobertura de la vacante, «en todo caso», con los
umbrales que el convenio pueda haber fijado; y la diferencia salarial acompaña a la reclamación.
«Estas acciones serán acumulables». -/
def accionesDelSuperior (m : MesesSuperiores) (p : PeriodosDeConvenio)
    (convenioObstaElAscenso : Bool) : List Accion39 :=
  (if (6 < m.enUnAnio ∨ 8 < m.enDosAnios) && !convenioObstaElAscenso then [Accion39.ascenso] else []) ++
    (if m.SuperaUmbral p then [Accion39.coberturaDeVacante, Accion39.diferenciaSalarial] else [])

/-- [ET 39.2] Con siete meses en un año y el convenio en contra, el trabajador pierde el ascenso pero
conserva la cobertura de la vacante y la diferencia salarial. -/
theorem el_convenio_quita_el_ascenso_no_la_cobertura :
    Accion39.coberturaDeVacante ∈ accionesDelSuperior ⟨7, 7⟩ {} true ∧
      Accion39.diferenciaSalarial ∈ accionesDelSuperior ⟨7, 7⟩ {} true ∧
        Accion39.ascenso ∉ accionesDelSuperior ⟨7, 7⟩ {} true := by
  decide

/-- [ET 39.2] Las acciones son acumulables: quien reúne los requisitos reclama el ascenso y, a la vez,
la cobertura y la diferencia salarial. -/
theorem las_acciones_son_acumulables (m : MesesSuperiores) (p : PeriodosDeConvenio) :
    (m.SuperaUmbral p → Accion39.coberturaDeVacante ∈ accionesDelSuperior m p false ∧
      Accion39.diferenciaSalarial ∈ accionesDelSuperior m p false) := by
  intro h
  refine ⟨?_, ?_⟩ <;>
    · unfold accionesDelSuperior
      simp [h]

/-- [ET 39.2] La cobertura de la vacante no depende del convenio. -/
theorem la_cobertura_no_depende_del_convenio (m : MesesSuperiores) (p : PeriodosDeConvenio) :
    Accion39.coberturaDeVacante ∈ accionesDelSuperior m p true ↔ m.SuperaUmbral p := by
  by_cases h : m.SuperaUmbral p
  · unfold accionesDelSuperior
    simp [h]
  · unfold accionesDelSuperior
    simp [h]

/-- [ET 39.2] El convenio puede fijar periodos distintos, pero solo «a efectos de reclamar la
cobertura de vacantes»: con doce meses pactados, quien lleva nueve no alcanza la cobertura, y sí el
ascenso, que se rige por los seis meses del precepto. -/
theorem el_convenio_solo_mueve_los_plazos_de_la_cobertura :
    ¬ (⟨9, 9⟩ : MesesSuperiores).SuperaUmbral { enUnAnio := some 12, enDosAnios := some 24 } ∧
      Accion39.ascenso ∈ accionesDelSuperior ⟨9, 9⟩ { enUnAnio := some 12, enDosAnios := some 24 } false ∧
        Accion39.coberturaDeVacante ∉
          accionesDelSuperior ⟨9, 9⟩ { enUnAnio := some 12, enDosAnios := some 24 } false := by
  decide

/-- [ET 39.2] Reclamación contra la negativa de la empresa. -/
structure ReclamacionJudicial where
  /-- La empresa se ha negado a lo reclamado. -/
  negativaDeLaEmpresa : Bool := false
  /-- El centro tiene comité de empresa. -/
  hayComite : Bool := false
  /-- El centro tiene delegados de personal. -/
  hayDelegados : Bool := false
  /-- Se ha emitido el informe previo del comité o de los delegados. -/
  informePrevio : Bool := false
  deriving Repr, DecidableEq

/-- [ET 39.2] «Contra la negativa de la empresa, y previo informe del comité o, en su caso, de los
delegados de personal, el trabajador podrá reclamar ante la jurisdicción social».

Laguna: el precepto exige el informe de la representación y no dice qué ocurre en un centro sin comité
ni delegados; el modelo exige que exista alguno de los dos. -/
def ReclamacionJudicial.Admisible (r : ReclamacionJudicial) : Prop :=
  r.negativaDeLaEmpresa = true ∧ (r.hayComite = true ∨ r.hayDelegados = true) ∧ r.informePrevio = true

instance (r : ReclamacionJudicial) : Decidable r.Admisible := by
  unfold ReclamacionJudicial.Admisible
  infer_instance

/-- [ET 39.2] Negativa de la empresa, comité e informe previo: la reclamación es admisible. -/
example : ReclamacionJudicial.Admisible
    { negativaDeLaEmpresa := true, hayComite := true, informePrevio := true } := by decide

/-- [ET 39.2] En un centro pequeño sirven los delegados de personal. -/
example : ReclamacionJudicial.Admisible
    { negativaDeLaEmpresa := true, hayDelegados := true, informePrevio := true } := by decide

/-- [ET 39.2] Sin informe previo no hay reclamación ante la jurisdicción social. -/
example : ¬ ReclamacionJudicial.Admisible
    { negativaDeLaEmpresa := true, hayComite := true } := by decide

/-- [ET 39.2] Tampoco la hay si la empresa no se ha negado: el cauce judicial es para la negativa. -/
example : ¬ ReclamacionJudicial.Admisible { hayComite := true, informePrevio := true } := by decide

/-- [ET 39.2] El informe de un órgano que no existe en el centro no abre la reclamación: sin comité ni
delegados no se cumple el presupuesto del precepto. -/
theorem sin_representacion_no_hay_reclamacion (r : ReclamacionJudicial) (h1 : r.hayComite = false)
    (h2 : r.hayDelegados = false) : ¬ r.Admisible := by
  rintro ⟨_, h | h, _⟩
  · rw [h1] at h; simp at h
  · rw [h2] at h; simp at h

/-- [ET 39.2] Sin negativa de la empresa no hay reclamación judicial, aunque la representación haya
informado. -/
theorem sin_negativa_no_hay_reclamacion (r : ReclamacionJudicial) (h : r.negativaDeLaEmpresa = false) :
    ¬ r.Admisible := by
  intro hr
  have hn := hr.1
  rw [h] at hn
  simp at hn

/-! ## Art. 39.3. Retribución y despido objetivo -/

/-- [ET 39.3] Retribuciones de origen y de las funciones encomendadas, en días de salario al año. -/
structure Retribuciones where
  deOrigen : Nat := 0
  deLasFunciones : Nat := 0
  deriving Repr, DecidableEq

/-- [ET 39.3] «El trabajador tendrá derecho a la retribución correspondiente a las funciones que
efectivamente realice, salvo en los casos de encomienda de funciones inferiores, en los que mantendrá
la retribución de origen». -/
def retribucionDebida (r : Retribuciones) (funcionesInferiores : Bool) (c : Criterios := {}) : Nat :=
  if funcionesInferiores then
    (if c.retribucionDeOrigenEsPiso then max r.deOrigen r.deLasFunciones else r.deOrigen)
  else r.deLasFunciones

/-- [ET 39.3] En funciones inferiores no se baja de la retribución de origen. -/
theorem funciones_inferiores_no_rebajan (r : Retribuciones) (c : Criterios) :
    r.deOrigen ≤ retribucionDebida r true c := by
  cases c with
  | mk piso desplaza traslado =>
    cases piso <;> simp [retribucionDebida, Nat.le_max_left]

/-- [ET 39.3] En funciones superiores se cobra la retribución de las funciones realizadas. -/
theorem funciones_superiores_se_cobran (r : Retribuciones) (c : Criterios) :
    retribucionDebida r false c = r.deLasFunciones := by
  cases c with
  | mk piso desplaza traslado => cases piso <;> rfl

/-- [ET 39.3] Las dos lecturas de la retribución de origen solo discrepan cuando las funciones
inferiores están mejor pagadas; con la lectura adoptada el trabajador cobra las funciones nuevas. -/
theorem las_lecturas_discrepan_sobre_el_inferior_mejor_pagado :
    retribucionDebida ⟨100, 300⟩ true { retribucionDeOrigenEsPiso := true } = 300 ∧
      retribucionDebida ⟨100, 300⟩ true { retribucionDeOrigenEsPiso := false } = 100 := by
  decide

/-- Causas del despido objetivo del art. 52 que el art. 39.3 excluye. -/
inductive CausaDel52 where
  /-- Ineptitud sobrevenida. -/
  | ineptitudSobrevenida
  /-- Falta de adaptación. -/
  | faltaDeAdaptacion
  deriving Repr, DecidableEq

/-- [ET 39.3] Despido objetivo de un trabajador que realiza funciones distintas de las habituales. -/
structure DespidoObjetivo where
  causa : CausaDel52 := .ineptitudSobrevenida
  /-- El trabajador realiza funciones distintas de las habituales. -/
  funcionesDistintasDeLasHabituales : Bool := false
  /-- Lo hace como consecuencia de la movilidad funcional. -/
  porMovilidadFuncional : Bool := false
  deriving Repr, DecidableEq

/-- [ET 39.3] «No cabrá invocar como causa de despido objetivo la ineptitud sobrevenida o la falta de
adaptación en los supuestos de realización de funciones distintas de las habituales como consecuencia
de la movilidad funcional». -/
def DespidoObjetivo.Procedente (d : DespidoObjetivo) : Prop :=
  ¬ (d.funcionesDistintasDeLasHabituales = true ∧ d.porMovilidadFuncional = true)

instance (d : DespidoObjetivo) : Decidable d.Procedente :=
  inferInstanceAs (Decidable ¬(_ ∧ _))

/-- [ET 39.3] La ineptitud sobrevenida no se puede invocar en funciones distintas por movilidad. -/
example : ¬ DespidoObjetivo.Procedente
    { causa := .ineptitudSobrevenida, funcionesDistintasDeLasHabituales := true,
      porMovilidadFuncional := true } := by decide

/-- [ET 39.3] La falta de adaptación tampoco. -/
example : ¬ DespidoObjetivo.Procedente
    { causa := .faltaDeAdaptacion, funcionesDistintasDeLasHabituales := true,
      porMovilidadFuncional := true } := by decide

/-- [ET 39.3] Pero la ineptitud en las funciones pactadas sí, porque el precepto habla de funciones
distintas de las habituales. -/
example : DespidoObjetivo.Procedente { causa := .ineptitudSobrevenida } := by decide

/-- [ET 39.3] Si las funciones distintas no vienen de la movilidad funcional —sino, por ejemplo, de
una novación pactada—, el despido objetivo no tiene el límite del precepto. -/
example : DespidoObjetivo.Procedente
    { causa := .faltaDeAdaptacion, funcionesDistintasDeLasHabituales := true } := by decide

/-- [ET 39.3] El blindaje del art. 39.3 no depende de la causa del art. 52 que se invoque: cualquiera
de las dos cae si las funciones distintas vienen de la movilidad funcional. -/
theorem la_movilidad_blinda_frente_al_despido_objetivo (d : DespidoObjetivo)
    (h1 : d.funcionesDistintasDeLasHabituales = true) (h2 : d.porMovilidadFuncional = true) :
    ¬ d.Procedente := by
  intro h
  exact h ⟨h1, h2⟩

/-! ## Art. 39.4. Cambio de funciones fuera de los supuestos del artículo -/

/-- [ET 39.4] Cauce de un cambio de funciones distintas de las pactadas que no está en los supuestos
de los apartados anteriores. -/
structure CambioNoPrevisto where
  /-- Hay acuerdo de las partes. -/
  acuerdoDeLasPartes : Bool := false
  /-- Se siguen las reglas de las modificaciones sustanciales de condiciones de trabajo. -/
  reglasDeLasModificacionesSustanciales : Bool := false
  /-- Se siguen las reglas que a tal fin establezca el convenio colectivo. -/
  reglasDelConvenio : Bool := false
  deriving Repr, DecidableEq

/-- [ET 39.4] El cambio «requerirá el acuerdo de las partes o, en su defecto, el sometimiento a las
reglas previstas para las modificaciones sustanciales de condiciones de trabajo o a las que a tal fin
se hubieran establecido en convenio colectivo». -/
def CambioNoPrevisto.Admisible (c : CambioNoPrevisto) : Prop :=
  c.acuerdoDeLasPartes = true ∨ c.reglasDeLasModificacionesSustanciales = true ∨
    c.reglasDelConvenio = true

instance (c : CambioNoPrevisto) : Decidable c.Admisible :=
  inferInstanceAs (Decidable (_ ∨ _ ∨ _))

/-- [ET 39.4] Con acuerdo de las partes el cambio es admisible. -/
example : CambioNoPrevisto.Admisible { acuerdoDeLasPartes := true } := by decide

/-- [ET 39.4] Sin acuerdo, por las reglas del art. 41. -/
example : CambioNoPrevisto.Admisible { reglasDeLasModificacionesSustanciales := true } := by decide

/-- [ET 39.4] Sin acuerdo y sin convenio, la empresa no puede cambiar las funciones por su sola
voluntad. -/
example : ¬ CambioNoPrevisto.Admisible {} := by decide

/-- [ET 39.4] Sin acuerdo de las partes ni reglas en el convenio, el único cauce es el del art. 41. -/
theorem sin_acuerdo_ni_convenio_solo_cabe_el_art_41 (c : CambioNoPrevisto)
    (h1 : c.acuerdoDeLasPartes = false) (h2 : c.reglasDelConvenio = false) :
    c.Admisible ↔ c.reglasDeLasModificacionesSustanciales = true := by
  unfold CambioNoPrevisto.Admisible
  constructor
  · rintro (h | h | h)
    · rw [h1] at h; simp at h
    · exact h
    · rw [h2] at h; simp at h
  · intro h
    exact Or.inr (Or.inl h)

/-- [ET 39.4] El acuerdo de las partes basta por sí solo: no hace falta además seguir las reglas del
art. 41. -/
theorem con_acuerdo_no_hacen_falta_las_reglas_del_41 (c : CambioNoPrevisto)
    (h : c.acuerdoDeLasPartes = true) : c.Admisible := Or.inl h
