import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.CE.Estructura

/-!
# Título IX. Del Tribunal Constitucional (arts. 159-165)

Se formaliza:
* la composición del Tribunal Constitucional y las mayorías que exige cada propuesta ([CE 159.1]);
* los requisitos de sus miembros ([CE 159.2]);
* el mandato de nueve años y la renovación por terceras partes cada tres ([CE 159.3]);
* las incompatibilidades ([CE 159.4]) y las garantías de independencia e inamovilidad ([CE 159.5]);
* el nombramiento y el mandato del Presidente ([CE 160]);
* las competencias del Tribunal y el alcance de la declaración de inconstitucionalidad
  ([CE 161.1]);
* la impugnación por el Gobierno de disposiciones y resoluciones autonómicas, con su suspensión y
  el plazo de cinco meses ([CE 161.2]);
* quién está legitimado para el recurso de inconstitucionalidad y para el recurso de amparo
  ([CE 162.1]), y la reserva de ley orgánica sobre los demás casos ([CE 162.2]);
* la cuestión de inconstitucionalidad y su falta de efectos suspensivos ([CE 163]);
* los efectos de las sentencias: publicación, cosa juzgada, irrecurribilidad, efectos frente a
  todos y subsistencia de la parte no afectada ([CE 164.1], [CE 164.2]);
* la reserva de ley orgánica sobre el funcionamiento, el estatuto, el procedimiento y las acciones
  ([CE 165]).

Interpretaciones:
* «Más de quince años de ejercicio profesional» (art. 159.2) se modela como `anios > 15`: quince
  años justos no bastan.
* El art. 159.1 solo fija mayoría de tres quintos para las propuestas del Congreso y del Senado;
  para las del Gobierno y del Consejo General del Poder Judicial no fija ninguna, y así se modela.
* El art. 161.2 da al Tribunal «un plazo no superior a cinco meses» para ratificar o levantar la
  suspensión; se cuentan cinco meses como 150 días (30 días por mes), igual que los tres meses del
  art. 134.3.
* El art. 159.4 remite, en su segundo párrafo, a las incompatibilidades propias del poder judicial
  (art. 127.2). La enumeración del primer párrafo se modela como lista cerrada de actividades
  incompatibles; la remisión se anota con `ENLACE` y no se duplica.
* Las «demás materias» del art. 161.1.d se modelan como las que atribuya una ley orgánica, que es
  la fuente que el propio precepto menciona.
-/

namespace LeyEspanola.CE.TituloIX

open LeyEspanola

/-! ## Composición (art. 159.1) -/

/-- Órganos que proponen miembros del Tribunal Constitucional. -/
inductive OrigenDeLaPropuesta where
  | congreso
  | senado
  | gobierno
  | consejoGeneralPoderJudicial
  deriving Repr, DecidableEq

/-- Reparto de los doce miembros del Tribunal Constitucional. -/
structure Reparto where
  congreso : Nat
  senado : Nat
  gobierno : Nat
  consejoGeneralPoderJudicial : Nat
  deriving Repr, DecidableEq

/-- [CE 159.1] El Tribunal Constitucional se compone de 12 miembros: cuatro a propuesta del
Congreso, cuatro a propuesta del Senado, dos a propuesta del Gobierno y dos a propuesta del Consejo
General del Poder Judicial. -/
def Reparto.Correcto (r : Reparto) : Prop :=
  r.congreso = 4 ∧ r.senado = 4 ∧ r.gobierno = 2 ∧ r.consejoGeneralPoderJudicial = 2

instance (r : Reparto) : Decidable r.Correcto := inferInstanceAs (Decidable (_ ∧ _))

/-- Número de miembros que suman las propuestas. -/
def Reparto.Total (r : Reparto) : Nat :=
  r.congreso + r.senado + r.gobierno + r.consejoGeneralPoderJudicial

example : Reparto.Correcto ⟨4, 4, 2, 2⟩ := by decide
example : ¬ Reparto.Correcto ⟨4, 4, 2, 1⟩ := by decide
example : ¬ Reparto.Correcto ⟨6, 4, 2, 0⟩ := by decide

/-- Con el reparto del texto el Tribunal tiene doce miembros ([CE 159.1]). -/
theorem el_reparto_da_doce_miembros (r : Reparto) (h : r.Correcto) : r.Total = 12 := by
  rcases h with ⟨h1, h2, h3, h4⟩
  simp [Reparto.Total, h1, h2, h3, h4]

/-- Una propuesta de miembro del Tribunal Constitucional. -/
structure Propuesta where
  origen : OrigenDeLaPropuesta := .congreso
  /-- Votación de la Cámara que propone (para el Gobierno y el Consejo no se evalúa). -/
  votacion : Votacion := { miembros := 0, aFavor := 0, enContra := 0 }
  /-- Órgano que nombra. -/
  nombra : Organo := .rey
  deriving Repr, DecidableEq

/-- [CE 159.1] Las propuestas del Congreso y del Senado exigen mayoría de tres quintos de sus
miembros; las del Gobierno y del Consejo General del Poder Judicial no tienen mayoría fijada. -/
def Propuesta.ExigeTresQuintos (p : Propuesta) : Prop :=
  p.origen = .congreso ∨ p.origen = .senado

instance (p : Propuesta) : Decidable p.ExigeTresQuintos :=
  inferInstanceAs (Decidable (_ ∨ _))

example : ({ origen := .senado } : Propuesta).ExigeTresQuintos := by decide
example : ¬ ({ origen := .gobierno } : Propuesta).ExigeTresQuintos := by decide
example : ¬ ({ origen := .consejoGeneralPoderJudicial } : Propuesta).ExigeTresQuintos := by decide

/-- [CE 159.1] Los doce miembros del Tribunal Constitucional son nombrados por el Rey; la propuesta
es válida si, además, cuando la hace una Cámara, alcanza los tres quintos de sus miembros. -/
def Propuesta.Valida (p : Propuesta) : Prop :=
  p.nombra = .rey ∧ (p.ExigeTresQuintos → Mayoria.tresQuintos.Alcanza p.votacion)

instance (p : Propuesta) : Decidable p.Valida := inferInstanceAs (Decidable (_ ∧ _))

/-- Propuesta del Congreso con 210 votos de 350: los tres quintos exactos. -/
def propuestaDelCongreso : Propuesta :=
  { origen := .congreso, votacion := { miembros := 350, aFavor := 210, enContra := 140 } }

/-- La misma propuesta con un voto menos. -/
def propuestaDelCongresoSinTresQuintos : Propuesta :=
  { propuestaDelCongreso with votacion := { miembros := 350, aFavor := 209, enContra := 141 } }

/-- Propuesta del Senado sin los tres quintos. -/
def propuestaDelSenadoSinTresQuintos : Propuesta :=
  { origen := .senado, votacion := { miembros := 265, aFavor := 158, enContra := 107 } }

/-- Propuesta del Gobierno, para la que la Constitución no fija mayoría. -/
def propuestaDelGobierno : Propuesta := { origen := .gobierno }

/-- Propuesta del Gobierno nombrada por el Gobierno y no por el Rey. -/
def propuestaDelGobiernoSinElRey : Propuesta := { propuestaDelGobierno with nombra := .gobierno }

example : propuestaDelCongreso.Valida := by decide
example : ¬ propuestaDelCongresoSinTresQuintos.Valida := by decide
example : propuestaDelGobierno.Valida := by decide

/-- Sin tres quintos del Congreso no hay propuesta válida ([CE 159.1]). -/
theorem sin_tres_quintos_del_congreso_no_hay_propuesta :
    ¬ propuestaDelCongresoSinTresQuintos.Valida := by decide

/-- Sin tres quintos del Senado tampoco ([CE 159.1]). -/
theorem sin_tres_quintos_del_senado_no_hay_propuesta :
    ¬ propuestaDelSenadoSinTresQuintos.Valida := by decide

/-- El Gobierno propone dos miembros sin mayoría cualificada: la Constitución no se la exige
([CE 159.1]). -/
theorem el_gobierno_no_necesita_tres_quintos : propuestaDelGobierno.Valida := by decide

example : ¬ propuestaDelGobiernoSinElRey.Valida := by decide

/-- Al Tribunal Constitucional lo nombra el Rey: la propuesta del Gobierno no basta por sí sola
([CE 159.1]). -/
theorem el_tribunal_lo_nombra_el_rey : ¬ propuestaDelGobiernoSinElRey.Valida := by decide

/-! ## Requisitos de los miembros (art. 159.2) -/

/-- Categorías profesionales de las que han de salir los miembros del Tribunal. -/
inductive Categoria where
  | magistrado
  | fiscal
  | profesorDeUniversidad
  | funcionarioPublico
  | abogado
  /-- Quien no pertenece a ninguna de las categorías del precepto. -/
  | ninguna
  deriving Repr, DecidableEq

/-- Requisitos de un candidato a miembro del Tribunal Constitucional. -/
structure Requisitos where
  categoria : Categoria := .ninguna
  /-- ¿Es jurista de reconocida competencia? -/
  reconocidaCompetencia : Bool := false
  /-- Años de ejercicio profesional. -/
  aniosDeEjercicio : Nat := 0
  deriving Repr, DecidableEq

/-- [CE 159.2] Los miembros del Tribunal Constitucional deberán ser nombrados entre Magistrados y
Fiscales, Profesores de Universidad, funcionarios públicos y Abogados, todos ellos juristas de
reconocida competencia con más de quince años de ejercicio profesional. -/
def Requisitos.Cumple (r : Requisitos) : Prop :=
  r.categoria ≠ .ninguna ∧ r.reconocidaCompetencia = true ∧ r.aniosDeEjercicio > 15

instance (r : Requisitos) : Decidable r.Cumple := inferInstanceAs (Decidable (_ ∧ _))

example : Requisitos.Cumple ⟨.abogado, true, 16⟩ := by decide
example : ¬ Requisitos.Cumple ⟨.abogado, true, 15⟩ := by decide
example : ¬ Requisitos.Cumple ⟨.ninguna, true, 30⟩ := by decide
example : ¬ Requisitos.Cumple ⟨.magistrado, false, 30⟩ := by decide

/-- Quince años justos de ejercicio profesional no bastan para ser miembro del Tribunal
Constitucional ([CE 159.2]). -/
theorem quince_anios_no_bastan_para_el_constitucional :
    ¬ Requisitos.Cumple ⟨.magistrado, true, 15⟩ := by decide

/-- Y no basta ser jurista de reconocida competencia sin pertenecer a ninguna de las categorías del
precepto ([CE 159.2]). -/
theorem hay_que_ser_de_una_de_las_categorias_del_159_2 :
    ¬ Requisitos.Cumple ⟨.ninguna, true, 40⟩ := by decide

/-! ## Mandato y renovación (art. 159.3) -/

/-- Miembros del Tribunal Constitucional. -/
def miembros : Nat := 12

/-- Años de mandato de cada miembro ([CE 159.3]). -/
def aniosDeMandato : Nat := 9

/-- Años entre renovaciones parciales ([CE 159.3]). -/
def aniosEntreRenovaciones : Nat := 3

/-- Miembros que se renuevan en cada tanda ([CE 159.3]). -/
def miembrosPorRenovacion : Nat := miembros / 3

example : miembros = 12 := by decide
example : aniosDeMandato = 9 := by decide

/-- [CE 159.3] La renovación es por terceras partes: cada tres años se renuevan cuatro miembros
(doce entre tres). -/
theorem cada_renovacion_afecta_a_cuatro_miembros : miembrosPorRenovacion = 4 := by decide

/-- [CE 159.3] El mandato de nueve años abarca tres tandas de renovación, que es lo que dura el
mandato de un tercio (tres años) multiplicado por tres. -/
theorem el_mandato_cubre_tres_renovaciones :
    aniosDeMandato = aniosEntreRenovaciones * 3 ∧ miembros = miembrosPorRenovacion * 3 := by
  decide

/-! ## Incompatibilidades y garantías (arts. 159.4 y 159.5) -/

/-- Actividades y cargos a efectos de las incompatibilidades del art. 159.4. -/
inductive Actividad where
  | mandatoRepresentativo
  | cargoPoliticoOAdministrativo
  | funcionDirectivaEnPartidoOSindicato
  | empleoAlServicioDeUnPartidoOSindicato
  | carreraJudicialOFiscal
  | actividadProfesionalOMercantil
  /-- No desempeñar ninguna de las anteriores. -/
  | ninguna
  deriving Repr, DecidableEq

/-- [CE 159.4] La condición de miembro del Tribunal Constitucional es incompatible con todo mandato
representativo, con los cargos políticos o administrativos, con el desempeño de funciones
directivas en un partido político o en un sindicato y con el empleo al servicio de los mismos, con
el ejercicio de las carreras judicial y fiscal y con cualquier actividad profesional o mercantil.
El segundo párrafo añade las incompatibilidades propias de los miembros del poder judicial (art.
127.2); se anota con `ENLACE` y no se duplica, de modo que la enumeración no se toma por
exhaustiva. -- ENLACE: CE art. 127 (TituloVI). -/
def Incompatible : Actividad → Prop
  | .ninguna => False
  | _ => True

instance : DecidablePred Incompatible := fun a => by
  cases a <;> simp only [Incompatible] <;> infer_instance

example : Incompatible .carreraJudicialOFiscal := by decide
example : ¬ Incompatible .ninguna := by decide

/-- Ninguna de las actividades enumeradas en el art. 159.4 es compatible con el cargo ([CE 159.4]).
-/
theorem las_actividades_del_159_4_son_todas_incompatibles :
    Incompatible .mandatoRepresentativo ∧ Incompatible .cargoPoliticoOAdministrativo ∧
      Incompatible .funcionDirectivaEnPartidoOSindicato ∧
      Incompatible .empleoAlServicioDeUnPartidoOSindicato ∧
      Incompatible .carreraJudicialOFiscal ∧ Incompatible .actividadProfesionalOMercantil := by
  decide

/-- Un miembro del Tribunal Constitucional no puede ser, a la vez, juez en activo ([CE 159.4]). -/
theorem un_miembro_del_constitucional_no_puede_ser_juez :
    Incompatible .carreraJudicialOFiscal := by decide

/-- Garantías del ejercicio del mandato. -/
structure Garantias where
  independiente : Bool := false
  inamovible : Bool := false
  deriving Repr, DecidableEq

/-- [CE 159.5] Los miembros del Tribunal Constitucional serán independientes e inamovibles en el
ejercicio de su mandato. -/
def Garantias.Completas (g : Garantias) : Prop :=
  g.independiente = true ∧ g.inamovible = true

instance (g : Garantias) : Decidable g.Completas := inferInstanceAs (Decidable (_ ∧ _))

example : Garantias.Completas ⟨true, true⟩ := by decide
example : ¬ Garantias.Completas ⟨true, false⟩ := by decide

/-- Sin inamovilidad no hay garantía del mandato ([CE 159.5]). -/
theorem sin_inamovilidad_no_hay_garantia :
    ¬ Garantias.Completas ⟨true, false⟩ := by decide

/-! ## Presidente del Tribunal (art. 160) -/

/-- Nombramiento del Presidente del Tribunal Constitucional. -/
structure NombramientoDelPresidente where
  /-- ¿Se nombra entre los miembros del Tribunal? -/
  entreSusMiembros : Bool := false
  /-- Órgano que propone. -/
  propone : Organo := .tribunalConstitucional
  /-- Órgano que nombra. -/
  nombra : Organo := .rey
  /-- Duración del mandato en años. -/
  aniosDeMandato : Nat := 3
  deriving Repr, DecidableEq

/-- [CE 160] El Presidente del Tribunal Constitucional será nombrado entre sus miembros por el Rey,
a propuesta del mismo Tribunal en pleno y por un período de tres años. -/
def NombramientoDelPresidente.Valido (n : NombramientoDelPresidente) : Prop :=
  n.entreSusMiembros = true ∧ n.propone = .tribunalConstitucional ∧ n.nombra = .rey ∧
    n.aniosDeMandato = 3

instance (n : NombramientoDelPresidente) : Decidable n.Valido :=
  inferInstanceAs (Decidable (_ ∧ _))

example : NombramientoDelPresidente.Valido ⟨true, .tribunalConstitucional, .rey, 3⟩ := by decide
example : ¬ NombramientoDelPresidente.Valido ⟨true, .gobierno, .rey, 3⟩ := by decide
example : ¬ NombramientoDelPresidente.Valido ⟨true, .tribunalConstitucional, .rey, 9⟩ := by decide
example : ¬ NombramientoDelPresidente.Valido ⟨false, .tribunalConstitucional, .rey, 3⟩ := by decide

/-- El Gobierno no propone al Presidente del Tribunal Constitucional: lo propone el propio Tribunal
en pleno ([CE 160]). -/
theorem el_gobierno_no_propone_al_presidente_del_constitucional :
    ¬ NombramientoDelPresidente.Valido ⟨true, .gobierno, .rey, 3⟩ := by decide

/-- El Presidente del Tribunal Constitucional dura tres años, no los nueve de los vocales
([CE 160]). -/
theorem el_presidente_dura_tres_anios :
    ¬ NombramientoDelPresidente.Valido ⟨true, .tribunalConstitucional, .rey, 9⟩ := by decide

/-- Y ha de ser miembro del Tribunal: no se puede nombrar a un jurista ajeno ([CE 160]). -/
theorem el_presidente_sale_de_sus_miembros :
    ¬ NombramientoDelPresidente.Valido ⟨false, .tribunalConstitucional, .rey, 3⟩ := by decide

/-! ## Competencias (art. 161.1) -/

/-- [CE 161.1.a] El Tribunal conoce del recurso de inconstitucionalidad contra leyes y
disposiciones normativas con fuerza de ley: solo las normas con rango de ley son susceptibles de
ese recurso. -/
def ObjetoDelRecursoDeInconstitucionalidad (t : TipoNorma) : Prop := t.rangoDeLey = true

instance (t : TipoNorma) : Decidable (ObjetoDelRecursoDeInconstitucionalidad t) :=
  inferInstanceAs (Decidable (_ = _))

example : ObjetoDelRecursoDeInconstitucionalidad .leyOrganica := by decide
example : ¬ ObjetoDelRecursoDeInconstitucionalidad .reglamento := by decide

/-- Un reglamento no es objeto del recurso de inconstitucionalidad: no tiene rango de ley
([CE 161.1]). -/
theorem un_reglamento_no_es_objeto_del_recurso :
    ¬ ObjetoDelRecursoDeInconstitucionalidad .reglamento := by decide

/-- Declaración de inconstitucionalidad de una norma interpretada por la jurisprudencia. -/
structure DeclaracionDeInconstitucionalidad where
  norma : TipoNorma := .leyOrdinaria
  /-- ¿La norma había sido interpretada por la jurisprudencia? -/
  interpretadaPorLaJurisprudencia : Bool := false
  /-- Sentencias recaídas sobre la norma así interpretada. -/
  sentenciasRecaidas : Nat := 0
  deriving Repr, DecidableEq

/-- [CE 161.1] La declaración de inconstitucionalidad de una norma jurídica con rango de ley,
interpretada por la jurisprudencia, afecta a ésta. -/
def DeclaracionDeInconstitucionalidad.AfectaALaJurisprudencia
    (d : DeclaracionDeInconstitucionalidad) : Prop :=
  d.norma.rangoDeLey = true ∧ d.interpretadaPorLaJurisprudencia = true

instance (d : DeclaracionDeInconstitucionalidad) : Decidable d.AfectaALaJurisprudencia :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 161.1] Las sentencias recaídas sobre la norma interpretada no pierden el valor de cosa
juzgada: la declaración no las anula, de modo que ninguna deja de tenerlo. -/
def DeclaracionDeInconstitucionalidad.sentenciasQuePierdenCosaJuzgada
    (_ : DeclaracionDeInconstitucionalidad) : Nat := 0

example : DeclaracionDeInconstitucionalidad.AfectaALaJurisprudencia
    ⟨.leyOrdinaria, true, 3⟩ := by decide
example : ¬ DeclaracionDeInconstitucionalidad.AfectaALaJurisprudencia
    ⟨.leyOrdinaria, false, 3⟩ := by decide

/-- La declaración afecta a la jurisprudencia, pero no deja sin valor de cosa juzgada a las
sentencias recaídas ([CE 161.1]). -/
theorem ninguna_sentencia_pierde_el_valor_de_cosa_juzgada
    (d : DeclaracionDeInconstitucionalidad) : d.sentenciasQuePierdenCosaJuzgada = 0 := rfl

/-- Recurso de amparo por violación de los derechos del art. 53.2. -- ENLACE: CE art. 53.2
(TituloI). -/
structure RecursoDeAmparo where
  /-- ¿Se invoca la violación de un derecho o libertad de los del art. 53.2? -/
  violaDerechosDel532 : Bool := false
  deriving Repr, DecidableEq

/-- [CE 161.1.b] El Tribunal conoce del recurso de amparo por violación de los derechos y
libertades referidos en el art. 53.2, en los casos y formas que la ley establezca. -/
def RecursoDeAmparo.Procede (r : RecursoDeAmparo) : Prop := r.violaDerechosDel532 = true

instance (r : RecursoDeAmparo) : Decidable r.Procede := inferInstanceAs (Decidable (_ = _))

example : RecursoDeAmparo.Procede ⟨true⟩ := by decide
example : ¬ RecursoDeAmparo.Procede ⟨false⟩ := by decide

/-- Conflictos de competencia. -/
inductive Conflicto where
  | entreElEstadoYUnaComunidad
  | entreComunidades
  /-- Conflicto entre otros sujetos. -/
  | otrosSujetos
  deriving Repr, DecidableEq

/-- [CE 161.1.c] El Tribunal conoce de los conflictos de competencia entre el Estado y las
Comunidades Autónomas o de los de éstas entre sí. -/
def Conflicto.Procede : Conflicto → Prop
  | .otrosSujetos => False
  | _ => True

instance : DecidablePred Conflicto.Procede := fun c => by
  cases c <;> simp only [Conflicto.Procede] <;> infer_instance

example : Conflicto.Procede .entreComunidades := by decide
example : ¬ Conflicto.Procede .otrosSujetos := by decide

/-- [CE 161.1.d] El Tribunal conoce también de las demás materias que le atribuyan la Constitución
o las leyes orgánicas. -/
def AtribuidaPorLeyOrganica (t : TipoNorma) : Prop := t = .leyOrganica

instance (t : TipoNorma) : Decidable (AtribuidaPorLeyOrganica t) :=
  inferInstanceAs (Decidable (_ = _))

example : AtribuidaPorLeyOrganica .leyOrganica := by decide
example : ¬ AtribuidaPorLeyOrganica .leyOrdinaria := by decide

/-- Solo una ley orgánica puede atribuir nuevas materias al Tribunal ([CE 161.1]). -/
theorem solo_la_ley_organica_amplia_las_competencias :
    ¬ AtribuidaPorLeyOrganica .leyOrdinaria := by decide

/-! ## Impugnación por el Gobierno (art. 161.2) -/

/-- Impugnación por el Gobierno de disposiciones o resoluciones autonómicas. -/
structure ImpugnacionDelGobierno where
  /-- ¿Se impugna una disposición o resolución de un órgano de una Comunidad Autónoma? -/
  deOrganoDeUnaComunidad : Bool := false
  /-- Días transcurridos hasta que el Tribunal ratifica o levanta la suspensión. -/
  diasHastaLaDecisionDelTribunal : Nat := 0
  deriving Repr, DecidableEq

/-- [CE 161.2] El Gobierno podrá impugnar ante el Tribunal Constitucional las disposiciones y
resoluciones adoptadas por los órganos de las Comunidades Autónomas; la impugnación produce la
suspensión de la disposición o resolución recurrida. -/
def ImpugnacionDelGobierno.Suspende (i : ImpugnacionDelGobierno) : Prop :=
  i.deOrganoDeUnaComunidad = true

instance (i : ImpugnacionDelGobierno) : Decidable i.Suspende :=
  inferInstanceAs (Decidable (_ = _))

/-- [CE 161.2] El Tribunal deberá ratificar o levantar la suspensión en un plazo no superior a
cinco meses. Interpretación: cinco meses se cuentan como 150 días. -/
def ImpugnacionDelGobierno.ResueltaEnPlazo (i : ImpugnacionDelGobierno) : Prop :=
  i.diasHastaLaDecisionDelTribunal ≤ 150

instance (i : ImpugnacionDelGobierno) : Decidable i.ResueltaEnPlazo :=
  inferInstanceAs (Decidable (_ ≤ _))

example : ImpugnacionDelGobierno.Suspende ⟨true, 0⟩ := by decide
example : ¬ ImpugnacionDelGobierno.Suspende ⟨false, 0⟩ := by decide
example : ImpugnacionDelGobierno.ResueltaEnPlazo ⟨true, 150⟩ := by decide
example : ¬ ImpugnacionDelGobierno.ResueltaEnPlazo ⟨true, 151⟩ := by decide

/-- La impugnación del Gobierno suspende la disposición o resolución autonómica ([CE 161.2]). -/
theorem la_impugnacion_del_gobierno_suspende :
    ImpugnacionDelGobierno.Suspende ⟨true, 0⟩ := by decide

/-- El Tribunal no puede tardar más de cinco meses en ratificar o levantar la suspensión
([CE 161.2]). -/
theorem el_tribunal_resuelve_en_cinco_meses :
    ¬ ImpugnacionDelGobierno.ResueltaEnPlazo ⟨true, 151⟩ := by decide

/-! ## Legitimación (art. 162.1) -/

/-- Sujetos que pueden acudir al Tribunal Constitucional. -/
inductive SujetoLegitimado where
  | presidenteDelGobierno
  | defensorDelPueblo
  /-- Un número de Diputados. -/
  | diputados (n : Nat)
  /-- Un número de Senadores. -/
  | senadores (n : Nat)
  | organoColegiadoEjecutivoDeUnaComunidad
  | asambleaDeUnaComunidad
  /-- El Gobierno como órgano colegiado. -/
  | gobierno
  /-- Cualquier otro. -/
  | particular
  deriving Repr, DecidableEq

/-- [CE 162.1.a] Están legitimados para interponer el recurso de inconstitucionalidad el Presidente
del Gobierno, el Defensor del Pueblo, 50 Diputados, 50 Senadores, los órganos colegiados ejecutivos
de las Comunidades Autónomas y, en su caso, las Asambleas de las mismas. -/
def PuedeInterponerRecurso : SujetoLegitimado → Prop
  | .diputados n => n ≥ 50
  | .senadores n => n ≥ 50
  | .gobierno => False
  | .particular => False
  | _ => True

instance : DecidablePred PuedeInterponerRecurso := fun s => by
  cases s <;> simp only [PuedeInterponerRecurso] <;> infer_instance

example : PuedeInterponerRecurso (.diputados 50) := by decide
example : ¬ PuedeInterponerRecurso (.diputados 49) := by decide
example : PuedeInterponerRecurso (.senadores 50) := by decide
example : ¬ PuedeInterponerRecurso (.senadores 49) := by decide
example : PuedeInterponerRecurso .presidenteDelGobierno := by decide
example : ¬ PuedeInterponerRecurso .particular := by decide

/-- 49 diputados no pueden interponer el recurso de inconstitucionalidad: hacen falta 50
([CE 162.1]). -/
theorem cuarenta_y_nueve_diputados_no_pueden :
    ¬ PuedeInterponerRecurso (.diputados 49) := by decide

/-- 49 senadores tampoco ([CE 162.1]). -/
theorem cuarenta_y_nueve_senadores_no_pueden :
    ¬ PuedeInterponerRecurso (.senadores 49) := by decide

/-- Ni un solo diputado ([CE 162.1]). -/
theorem un_diputado_solo_no_puede :
    ¬ PuedeInterponerRecurso (.diputados 1) := by decide

/-- La legitimación del art. 162.1.a es del Presidente del Gobierno, no del Gobierno como órgano
colegiado ([CE 162.1]). -/
theorem el_gobierno_como_tal_no_esta_legitimado :
    PuedeInterponerRecurso .presidenteDelGobierno ∧ ¬ PuedeInterponerRecurso .gobierno := by
  decide

/-- El Defensor del Pueblo puede interponer el recurso sin necesidad de acompañamiento
([CE 162.1]). -/
theorem el_defensor_del_pueblo_puede : PuedeInterponerRecurso .defensorDelPueblo := by decide

/-- Clases de sujetos a efectos del recurso de amparo. -/
inductive ClaseDeSujeto where
  | personaNatural
  | personaJuridica
  | defensorDelPueblo
  | ministerioFiscal
  /-- Cualquier otro sujeto. -/
  | otro
  deriving Repr, DecidableEq

/-- Un sujeto del recurso de amparo. -/
structure SujetoDelAmparo where
  clase : ClaseDeSujeto := .personaNatural
  /-- ¿Invoca un interés legítimo? -/
  invocaInteresLegitimo : Bool := false
  deriving Repr, DecidableEq

/-- [CE 162.1.b] Están legitimados para interponer el recurso de amparo toda persona natural o
jurídica que invoque un interés legítimo, así como el Defensor del Pueblo y el Ministerio Fiscal.
-/
def SujetoDelAmparo.PuedeInterponer (s : SujetoDelAmparo) : Prop :=
  s.clase = .defensorDelPueblo ∨ s.clase = .ministerioFiscal ∨
    ((s.clase = .personaNatural ∨ s.clase = .personaJuridica) ∧ s.invocaInteresLegitimo = true)

instance (s : SujetoDelAmparo) : Decidable s.PuedeInterponer :=
  inferInstanceAs (Decidable (_ ∨ _))

example : SujetoDelAmparo.PuedeInterponer ⟨.personaNatural, true⟩ := by decide
example : ¬ SujetoDelAmparo.PuedeInterponer ⟨.personaNatural, false⟩ := by decide
example : SujetoDelAmparo.PuedeInterponer ⟨.defensorDelPueblo, false⟩ := by decide
example : ¬ SujetoDelAmparo.PuedeInterponer ⟨.otro, true⟩ := by decide

/-- Sin interés legítimo, una persona natural no puede interponer el amparo ([CE 162.1]). -/
theorem sin_interes_legitimo_no_hay_amparo :
    ¬ SujetoDelAmparo.PuedeInterponer ⟨.personaNatural, false⟩ := by decide

/-- El Defensor del Pueblo y el Ministerio Fiscal no necesitan invocar interés legítimo propio
([CE 162.1]). -/
theorem el_defensor_y_el_fiscal_no_invocan_interes_propio :
    SujetoDelAmparo.PuedeInterponer ⟨.defensorDelPueblo, false⟩ ∧
      SujetoDelAmparo.PuedeInterponer ⟨.ministerioFiscal, false⟩ := by
  decide

/-- [CE 162.2] En los demás casos, la ley orgánica determinará las personas y órganos legitimados.
-/
def RegulaLaLegitimacion (t : TipoNorma) : Prop := t = .leyOrganica

instance (t : TipoNorma) : Decidable (RegulaLaLegitimacion t) :=
  inferInstanceAs (Decidable (_ = _))

example : RegulaLaLegitimacion .leyOrganica := by decide
example : ¬ RegulaLaLegitimacion .leyOrdinaria := by decide

/-! ## Cuestión de inconstitucionalidad (art. 163) -/

/-- Cuestión de inconstitucionalidad planteada por un órgano judicial. -/
structure CuestionDeInconstitucionalidad where
  /-- ¿La plantea un órgano judicial? -/
  planteadaPorOrganoJudicial : Bool := false
  /-- Norma cuya validez se discute. -/
  norma : TipoNorma := .leyOrdinaria
  /-- ¿Es aplicable al caso? -/
  aplicableAlCaso : Bool := false
  /-- ¿Depende el fallo de su validez? -/
  deSuValidezDependeElFallo : Bool := false
  /-- ¿Tiene efectos suspensivos? -/
  efectosSuspensivos : Bool := false
  deriving Repr, DecidableEq

/-- [CE 163] Cuando un órgano judicial considere, en algún proceso, que una norma con rango de ley,
aplicable al caso, de cuya validez dependa el fallo, pueda ser contraria a la Constitución,
planteará la cuestión ante el Tribunal Constitucional en los supuestos, en la forma y con los
efectos que establezca la ley. -/
def CuestionDeInconstitucionalidad.Procede (c : CuestionDeInconstitucionalidad) : Prop :=
  c.planteadaPorOrganoJudicial = true ∧ c.norma.rangoDeLey = true ∧ c.aplicableAlCaso = true ∧
    c.deSuValidezDependeElFallo = true

instance (c : CuestionDeInconstitucionalidad) : Decidable c.Procede :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 163] El planteamiento de la cuestión no tiene, en ningún caso, efectos suspensivos. -/
def CuestionDeInconstitucionalidad.NuncaSuspensiva (c : CuestionDeInconstitucionalidad) : Prop :=
  c.efectosSuspensivos = false

instance (c : CuestionDeInconstitucionalidad) : Decidable c.NuncaSuspensiva :=
  inferInstanceAs (Decidable (_ = _))

example : CuestionDeInconstitucionalidad.Procede
    ⟨true, .leyOrdinaria, true, true, false⟩ := by decide
example : ¬ CuestionDeInconstitucionalidad.Procede
    ⟨false, .leyOrdinaria, true, true, false⟩ := by decide
example : ¬ CuestionDeInconstitucionalidad.Procede
    ⟨true, .reglamento, true, true, false⟩ := by decide
example : CuestionDeInconstitucionalidad.NuncaSuspensiva
    ⟨true, .leyOrdinaria, true, true, false⟩ := by decide
example : ¬ CuestionDeInconstitucionalidad.NuncaSuspensiva
    ⟨true, .leyOrdinaria, true, true, true⟩ := by decide

/-- Un particular no plantea la cuestión de inconstitucionalidad: la plantea el órgano judicial
([CE 163]). -/
theorem la_cuestion_la_plantea_el_juez :
    ¬ CuestionDeInconstitucionalidad.Procede ⟨false, .leyOrdinaria, true, true, false⟩ := by decide

/-- Una norma reglamentaria no da lugar a la cuestión: el art. 163 la reserva a las normas con
rango de ley ([CE 163]). -/
theorem un_reglamento_no_plantea_cuestion :
    ¬ CuestionDeInconstitucionalidad.Procede ⟨true, .reglamento, true, true, false⟩ := by decide

/-- Una cuestión con todos los presupuestos del art. 163 y sin efectos suspensivos. -/
def CuestionDelTexto : CuestionDeInconstitucionalidad :=
  { planteadaPorOrganoJudicial := true, aplicableAlCaso := true,
    deSuValidezDependeElFallo := true }

/-- La misma cuestión con efectos suspensivos. -/
def CuestionSuspensiva : CuestionDeInconstitucionalidad :=
  { CuestionDelTexto with efectosSuspensivos := true }

/-- La cuestión de inconstitucionalidad nunca suspende la norma ([CE 163]). -/
theorem la_cuestion_nunca_suspende : ¬ CuestionSuspensiva.NuncaSuspensiva := by decide

/-- Frente a la impugnación del Gobierno, que suspende ([CE 161.2]), la cuestión judicial no
suspende nunca ([CE 163]). -/
theorem la_impugnacion_suspende_y_la_cuestion_no :
    ImpugnacionDelGobierno.Suspende ⟨true, 0⟩ ∧ CuestionDelTexto.NuncaSuspensiva := by
  decide

/-! ## Efectos de las sentencias (art. 164) -/

/-- Clase de sentencia del Tribunal Constitucional. -/
inductive ClaseDeSentencia where
  /-- Declara la inconstitucionalidad de una ley o de una norma con fuerza de ley. -/
  | declaraInconstitucionalidad
  /-- Se limita a la estimación subjetiva de un derecho. -/
  | estimacionSubjetivaDeUnDerecho
  /-- Cualquier otra. -/
  | otra
  deriving Repr, DecidableEq

/-- [CE 164.1] Las sentencias que declaren la inconstitucionalidad de una ley o de una norma con
fuerza de ley y todas las que no se limiten a la estimación subjetiva de un derecho tienen plenos
efectos frente a todos. -/
def TieneEfectosFrenteATodos : ClaseDeSentencia → Prop
  | .estimacionSubjetivaDeUnDerecho => False
  | _ => True

instance : DecidablePred TieneEfectosFrenteATodos := fun c => by
  cases c <;> simp only [TieneEfectosFrenteATodos] <;> infer_instance

example : TieneEfectosFrenteATodos .declaraInconstitucionalidad := by decide
example : ¬ TieneEfectosFrenteATodos .estimacionSubjetivaDeUnDerecho := by decide

/-- Sentencia del Tribunal Constitucional. -/
structure Sentencia where
  clase : ClaseDeSentencia := .otra
  publicadaEnElBoletinOficial : Bool := false
  /-- Días transcurridos desde la publicación. -/
  diasDesdeLaPublicacion : Nat := 0
  deriving Repr, DecidableEq

/-- [CE 164.1] Las sentencias se publican en el boletín oficial del Estado y tienen el valor de
cosa juzgada a partir del día siguiente de su publicación. -/
def Sentencia.CosaJuzgada (s : Sentencia) : Prop :=
  s.publicadaEnElBoletinOficial = true ∧ s.diasDesdeLaPublicacion ≥ 1

instance (s : Sentencia) : Decidable s.CosaJuzgada := inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 164.1] Los efectos frente a todos de la sentencia. -/
def Sentencia.EfectosFrenteATodos (s : Sentencia) : Prop :=
  TieneEfectosFrenteATodos s.clase

instance (s : Sentencia) : Decidable s.EfectosFrenteATodos :=
  inferInstanceAs (Decidable (TieneEfectosFrenteATodos s.clase))

example : ({ clase := .declaraInconstitucionalidad } : Sentencia).EfectosFrenteATodos := by decide
example : ¬ ({ clase := .estimacionSubjetivaDeUnDerecho } : Sentencia).EfectosFrenteATodos := by
  decide

/-- [CE 164.1] Contra las sentencias del Tribunal Constitucional no cabe recurso alguno. -/
def Sentencia.CabeRecurso (_ : Sentencia) : Prop := False

instance (s : Sentencia) : Decidable s.CabeRecurso :=
  inferInstanceAs (Decidable False)

example : ¬ ({ clase := .otra } : Sentencia).CabeRecurso := by decide

example : Sentencia.CosaJuzgada ⟨.otra, true, 1⟩ := by decide
example : ¬ Sentencia.CosaJuzgada ⟨.otra, true, 0⟩ := by decide
example : ¬ Sentencia.CosaJuzgada ⟨.otra, false, 300⟩ := by decide

/-- El mismo día de la publicación la sentencia aún no es cosa juzgada: lo es «a partir del día
siguiente» ([CE 164.1]). -/
theorem el_mismo_dia_no_hay_cosa_juzgada :
    ¬ Sentencia.CosaJuzgada ⟨.otra, true, 0⟩ := by decide

/-- Al día siguiente sí ([CE 164.1]). -/
theorem al_dia_siguiente_hay_cosa_juzgada :
    Sentencia.CosaJuzgada ⟨.otra, true, 1⟩ := by decide

/-- Contra una sentencia del Tribunal Constitucional no cabe recurso ([CE 164.1]). -/
theorem contra_las_sentencias_del_constitucional_no_cabe_recurso (s : Sentencia) :
    ¬ s.CabeRecurso := by
  intro h
  exact h

/-- La estimación subjetiva de un derecho no tiene efectos frente a todos ([CE 164.1]). -/
theorem la_estimacion_subjetiva_no_es_erga_omnes :
    ¬ Sentencia.EfectosFrenteATodos ⟨.estimacionSubjetivaDeUnDerecho, true, 5⟩ := by decide

/-- Una sentencia que declara la inconstitucionalidad de una ley sí los tiene ([CE 164.1]). -/
theorem la_inconstitucionalidad_de_una_ley_es_erga_omnes :
    Sentencia.EfectosFrenteATodos ⟨.declaraInconstitucionalidad, true, 5⟩ := by decide

/-- Efecto de la sentencia sobre la ley enjuiciada. -/
structure EfectoEnLaLey where
  /-- ¿Se refiere a la parte afectada por la inconstitucionalidad? -/
  parteAfectada : Bool := true
  /-- ¿El fallo dispone otra cosa? -/
  elFalloDisponeOtraCosa : Bool := false
  deriving Repr, DecidableEq

/-- [CE 164.2] Salvo que en el fallo se disponga otra cosa, subsistirá la vigencia de la ley en la
parte no afectada por la inconstitucionalidad. -/
def Subsiste (e : EfectoEnLaLey) : Prop :=
  e.parteAfectada = false ∧ e.elFalloDisponeOtraCosa = false

instance (e : EfectoEnLaLey) : Decidable (Subsiste e) := inferInstanceAs (Decidable (_ ∧ _))

example : Subsiste ⟨false, false⟩ := by decide
example : ¬ Subsiste ⟨true, false⟩ := by decide
example : ¬ Subsiste ⟨false, true⟩ := by decide

/-- La parte afectada por la inconstitucionalidad no subsiste ([CE 164.2]). -/
theorem la_parte_afectada_no_subsiste (e : EfectoEnLaLey) (h : e.parteAfectada = true) :
    ¬ Subsiste e := by
  simp [Subsiste, h]

/-- La parte no afectada subsiste salvo que el fallo disponga otra cosa ([CE 164.2]). -/
theorem la_parte_no_afectada_subsiste_salvo_que_el_fallo_diga_otra_cosa :
    Subsiste ⟨false, false⟩ ∧ ¬ Subsiste ⟨false, true⟩ := by
  decide

/-! ## Ley orgánica del Tribunal (art. 165) -/

/-- [CE 165] Una ley orgánica regulará el funcionamiento del Tribunal Constitucional, el estatuto
de sus miembros, el procedimiento ante el mismo y las condiciones para el ejercicio de las
acciones. -/
def RegulaElTribunalConstitucional (t : TipoNorma) : Prop := t = .leyOrganica

instance (t : TipoNorma) : Decidable (RegulaElTribunalConstitucional t) :=
  inferInstanceAs (Decidable (_ = _))

example : RegulaElTribunalConstitucional .leyOrganica := by decide
example : ¬ RegulaElTribunalConstitucional .leyOrdinaria := by decide
example : ¬ RegulaElTribunalConstitucional .reglamento := by decide

/-- El estatuto y el procedimiento del Tribunal Constitucional están reservados a la ley orgánica:
ni una ley ordinaria ni un reglamento los pueden regular ([CE 165]). -/
theorem el_tribunal_constitucional_se_regula_por_ley_organica :
    ¬ RegulaElTribunalConstitucional .leyOrdinaria ∧
      ¬ RegulaElTribunalConstitucional .reglamento := by
  decide

/-! ## Propuestas para el núcleo

* `SujetoLegitimado`: la legitimación para el recurso de inconstitucionalidad aparece también en el
  Título X al hablar de la iniciativa de reforma y en el Título III para los procedimientos
  legislativos; conviene un tipo único en `Nucleo/Organos.lean` con las variantes «n diputados» y
  «n senadores».
* `ClaseDeSentencia` y `Sentencia`: los efectos de las resoluciones judiciales los usan también los
  arts. 118 y 120 del Título VI; la noción de cosa juzgada debería estar en el núcleo cuando se
  formalicen conjuntamente.
* La conversión de meses en días (art. 161.2, cinco meses; art. 134.3, tres meses) obliga a fijar
  una convención. Aquí se toman 30 días por mes; debería ser un parámetro de `Nucleo/Tiempo.lean`.
-/

end LeyEspanola.CE.TituloIX
