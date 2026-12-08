import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.CE.Estructura

/-!
# Título IX. Del Tribunal Constitucional (arts. 159-165)

Se formaliza:
* la composición del Tribunal Constitucional y las mayorías que exige cada propuesta ([CE 159.1]),
  con el reparto de los doce miembros ligado a las propuestas tramitadas;
* los requisitos de sus miembros ([CE 159.2]);
* el mandato de nueve años y la renovación por terceras partes cada tres ([CE 159.3]);
* las incompatibilidades ([CE 159.4]) y las garantías de independencia e inamovilidad ([CE 159.5]);
* el nombramiento y el mandato del Presidente ([CE 160]);
* las competencias del Tribunal: el recurso de inconstitucionalidad y el alcance de la declaración
  ([CE 161.1.a]), el amparo por los derechos del art. 53.2 ([CE 161.1.b]), los conflictos de
  competencia ([CE 161.1.c]) y las demás materias ([CE 161.1.d]);
* la impugnación por el Gobierno de disposiciones y resoluciones autonómicas, con su suspensión y el
  plazo de cinco meses ([CE 161.2]);
* quién está legitimado para el recurso de inconstitucionalidad ([CE 162.1.a]) y para el amparo
  ([CE 162.1.b]), y la reserva de ley orgánica sobre los demás casos ([CE 162.2]);
* la cuestión de inconstitucionalidad y la prohibición de efectos suspensivos ([CE 163]);
* los efectos de las sentencias: publicación con los votos particulares, cosa juzgada,
  irrecurribilidad, efectos frente a todos y subsistencia de la parte no afectada ([CE 164.1],
  [CE 164.2]);
* la reserva de ley orgánica sobre el funcionamiento, el estatuto, el procedimiento y las acciones
  ([CE 165]).

Interpretaciones:
* «Más de quince años de ejercicio profesional» (art. 159.2) se modela como `anios > 15`: quince
  años justos no bastan.
* El art. 159.1 solo fija mayoría de tres quintos para las propuestas del Congreso y del Senado;
  para las del Gobierno y del Consejo General del Poder Judicial no fija ninguna, y así se modela.
* El art. 161.2 da al Tribunal «un plazo no superior a cinco meses» para ratificar o levantar la
  suspensión; la equivalencia de esos cinco meses en días es el parámetro `diasDeCincoMeses`, porque
  la Constitución no la fija.
* El art. 159.4 remite, en su segundo párrafo, a las incompatibilidades propias del poder judicial
  (art. 127.2). La enumeración del primer párrafo se modela como lista cerrada de actividades
  incompatibles; la remisión se anota con `ENLACE` y no se duplica.
* Las «demás materias» del art. 161.1.d se modelan como las que atribuya la Constitución o una ley
  orgánica, que son las fuentes que el propio precepto menciona.
* El art. 164.1 ordena publicar las sentencias «con los votos particulares, si los hubiere».
* El art. 164.1 afirma los efectos frente a todos de las sentencias que no se limiten a la
  estimación subjetiva de un derecho y no dice nada de las que sí se limitan. Se adopta la lectura de
  que estas últimas no tienen efectos frente a todos (LOTC 55.2) y así se declara en el predicado.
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
  deriving Repr, DecidableEq, BEq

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

/-- [CE 159.1] Reparto que resulta de las propuestas efectivamente tramitadas: cuántas hace cada
órgano. Es el mismo dato que el de `Propuesta.origen`, de modo que el reparto y las propuestas no
pueden discrepar. -/
def Reparto.De (propuestas : List OrigenDeLaPropuesta) : Reparto :=
  { congreso := propuestas.count .congreso
    senado := propuestas.count .senado
    gobierno := propuestas.count .gobierno
    consejoGeneralPoderJudicial := propuestas.count .consejoGeneralPoderJudicial }

example : Reparto.Correcto ⟨4, 4, 2, 2⟩ := by decide
example : ¬ Reparto.Correcto ⟨4, 4, 2, 1⟩ := by decide
example : ¬ Reparto.Correcto ⟨6, 4, 2, 0⟩ := by decide

/-- Con el reparto del texto el Tribunal tiene doce miembros ([CE 159.1]). -/
theorem el_reparto_da_doce_miembros (r : Reparto) (h : r.Correcto) : r.Total = 12 := by
  rcases h with ⟨h1, h2, h3, h4⟩
  simp [Reparto.Total, h1, h2, h3, h4]

/-- [CE 159.1] Doce propuestas repartidas cuatro del Congreso, cuatro del Senado, dos del Gobierno y
dos del Consejo General del Poder Judicial dan el reparto que el precepto ordena. -/
theorem doce_propuestas_dan_el_reparto_del_precepto :
    (Reparto.De
      [.congreso, .congreso, .congreso, .congreso,
       .senado, .senado, .senado, .senado,
       .gobierno, .gobierno,
       .consejoGeneralPoderJudicial, .consejoGeneralPoderJudicial]).Correcto := by
  decide

/-- [CE 159.1] Con menos de doce propuestas el reparto no es el del precepto. -/
example : ¬ (Reparto.De [.congreso, .congreso, .congreso, .congreso]).Correcto := by decide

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

/-- [CE 159.1] Los doce miembros del Tribunal Constitucional son nombrados por el Rey; la propuesta es
válida si, además, cuando la hace una Cámara, hay votación real —miembros y votos coherentes— y
alcanza los tres quintos de sus miembros.
Interpretación: sin votación no hay mayoría que valga; por eso la propuesta de una Cámara con cero
miembros no es válida, aunque los tres quintos de cero se alcancen trivialmente. -/
def Propuesta.Valida (p : Propuesta) : Prop :=
  p.nombra = .rey ∧
    (p.ExigeTresQuintos →
      0 < p.votacion.miembros ∧ p.votacion.Coherente ∧ Mayoria.tresQuintos.Alcanza p.votacion)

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

/-- [CE 159.1] Una propuesta del Congreso sin ninguna votación no es válida: los tres quintos no se
alcanzan sobre cero miembros. -/
example : ¬ ({ origen := .congreso } : Propuesta).Valida := by decide

/-- [CE 159.1] Una votación con más votos que miembros no es una votación: la propuesta no vale. -/
example :
    ¬ ({ origen := .senado,
         votacion := { miembros := 100, aFavor := 90, enContra := 30 } } : Propuesta).Valida := by
  decide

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

/-- [CE 159.3] Comprobación de consistencia de las cifras del precepto: el mandato de nueve años
abarca tres tandas de tres años, y las tres tandas de cuatro miembros cubren los doce del Tribunal.
No es una regla del texto, sino la verificación de que los números que fija encajan entre sí. -/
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

/-- [CE 161.1.a] El recurso de inconstitucionalidad alcanza a las leyes y disposiciones normativas con
fuerza de ley.
Interpretación: el apartado a) fija el límite constitucional del recurso; el apartado d) permite que
la Constitución o una ley orgánica atribuyan al Tribunal otras materias, y el modelo no excluye que
esa atribución amplíe el objeto del recurso (la LOTC 27.2 incluye los tratados internacionales y los
reglamentos parlamentarios, que no tienen rango de ley). -/
def ObjetoDelRecursoDeInconstitucionalidad (t : TipoNorma) : Prop := t.rangoDeLey = true

instance (t : TipoNorma) : Decidable (ObjetoDelRecursoDeInconstitucionalidad t) :=
  inferInstanceAs (Decidable (_ = true))

example : ObjetoDelRecursoDeInconstitucionalidad .leyOrganica := by decide
example : ¬ ObjetoDelRecursoDeInconstitucionalidad .reglamento := by decide

/-- Un reglamento no es objeto del recurso de inconstitucionalidad por la vía del art. 161.1.a): no
tiene rango de ley ([CE 161.1]). -/
theorem un_reglamento_no_es_objeto_del_recurso :
    ¬ ObjetoDelRecursoDeInconstitucionalidad .reglamento := by decide

/-- Declaración de inconstitucionalidad de una norma interpretada por la jurisprudencia. -/
structure DeclaracionDeInconstitucionalidad where
  norma : TipoNorma := .leyOrdinaria
  /-- ¿La norma había sido interpretada por la jurisprudencia? -/
  interpretadaPorLaJurisprudencia : Bool := false
  /-- Sentencias recaídas sobre la norma así interpretada. -/
  sentenciasRecaidas : Nat := 0
  /-- Sentencias que la declaración anula por haber perdido el valor de cosa juzgada. -/
  sentenciasAnuladas : Nat := 0
  deriving Repr, DecidableEq

/-- [CE 161.1] La declaración de inconstitucionalidad de una norma jurídica con rango de ley,
interpretada por la jurisprudencia, afecta a ésta. -/
def DeclaracionDeInconstitucionalidad.AfectaALaJurisprudencia
    (d : DeclaracionDeInconstitucionalidad) : Prop :=
  d.norma.rangoDeLey = true ∧ d.interpretadaPorLaJurisprudencia = true

instance (d : DeclaracionDeInconstitucionalidad) : Decidable d.AfectaALaJurisprudencia :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 161.1] «Si bien la sentencia o sentencias recaídas no perderán el valor de cosa juzgada»: la
declaración no anula las sentencias recaídas sobre la norma así interpretada, de modo que es conforme
solo si no anula ninguna. -/
def DeclaracionDeInconstitucionalidad.RespetaLaCosaJuzgada
    (d : DeclaracionDeInconstitucionalidad) : Prop :=
  d.sentenciasAnuladas = 0

instance (d : DeclaracionDeInconstitucionalidad) : Decidable d.RespetaLaCosaJuzgada :=
  inferInstanceAs (Decidable (_ = _))

example : DeclaracionDeInconstitucionalidad.AfectaALaJurisprudencia
    ⟨.leyOrdinaria, true, 3, 0⟩ := by decide
example : ¬ DeclaracionDeInconstitucionalidad.AfectaALaJurisprudencia
    ⟨.leyOrdinaria, false, 3, 0⟩ := by decide
example : DeclaracionDeInconstitucionalidad.RespetaLaCosaJuzgada
    ⟨.leyOrdinaria, true, 3, 0⟩ := by decide

/-- [CE 161.1] La declaración afecta a la jurisprudencia, pero no anula las sentencias recaídas: la
que las anula infringe el precepto. -/
theorem anular_sentencias_recaidas_infringe_el_precepto (d : DeclaracionDeInconstitucionalidad)
    (h : d.sentenciasAnuladas > 0) : ¬ d.RespetaLaCosaJuzgada := by
  simp [DeclaracionDeInconstitucionalidad.RespetaLaCosaJuzgada]
  omega

/-- [CE 161.1.b] Los preceptos cuyos derechos y libertades protege el recurso de amparo según el
art. 53.2: el art. 14, los de la Sección 1.ª del Capítulo 2.º del Título I y el art. 30. -/
def AmparoProtege (a : Articulo) : Bool :=
  a == 14 || a == 30 || a.enSeccion .i 2 1

example : AmparoProtege 14 := by decide
example : AmparoProtege 24 := by decide
example : AmparoProtege 30 := by decide
/-- Un derecho de la Sección 2.ª del Capítulo 2.º (el art. 35) no está entre los del art. 53.2. -/
example : ¬ AmparoProtege 35 := by decide

/-- Recurso de amparo por violación de los derechos del art. 53.2. -- ENLACE: CE art. 53.2
(TituloI). -/
structure RecursoDeAmparo where
  /-- Precepto que reconoce el derecho o libertad cuya violación se invoca. -/
  derechoInvocado : Articulo := 14
  /-- ¿Se cumplen los casos y formas que la ley establece para la admisión? -/
  cumpleLosCasosYFormasDeLaLey : Bool := false
  deriving Repr, DecidableEq

/-- [CE 161.1.b] El Tribunal conoce del recurso de amparo por violación de los derechos y libertades
referidos en el art. 53.2: la competencia se determina por el derecho invocado. -/
def RecursoDeAmparo.EsDeLaCompetenciaDelTribunal (r : RecursoDeAmparo) : Prop :=
  AmparoProtege r.derechoInvocado = true

instance (r : RecursoDeAmparo) : Decidable r.EsDeLaCompetenciaDelTribunal :=
  inferInstanceAs (Decidable (_ = true))

/-- [CE 161.1.b] La admisión del recurso queda a «los casos y formas que la ley establezca»: la
Constitución no la decide y el modelo la recoge como dato, separada de la competencia. -/
def RecursoDeAmparo.Admisible (r : RecursoDeAmparo) : Prop :=
  r.cumpleLosCasosYFormasDeLaLey = true

instance (r : RecursoDeAmparo) : Decidable r.Admisible :=
  inferInstanceAs (Decidable (_ = true))

example : RecursoDeAmparo.EsDeLaCompetenciaDelTribunal ⟨24, false⟩ := by decide
example : ¬ RecursoDeAmparo.EsDeLaCompetenciaDelTribunal ⟨35, true⟩ := by decide
example : RecursoDeAmparo.Admisible ⟨24, true⟩ := by decide
example : ¬ RecursoDeAmparo.Admisible ⟨24, false⟩ := by decide

/-- [CE 161.1.b] La admisión no cambia la competencia: el Tribunal conoce del recurso por el derecho
invocado, cumpla o no los casos y formas que la ley establece para admitirlo. -/
theorem la_admision_no_cambia_la_competencia (r : RecursoDeAmparo) :
    (⟨r.derechoInvocado, true⟩ : RecursoDeAmparo).EsDeLaCompetenciaDelTribunal ↔
      (⟨r.derechoInvocado, false⟩ : RecursoDeAmparo).EsDeLaCompetenciaDelTribunal := by
  simp [RecursoDeAmparo.EsDeLaCompetenciaDelTribunal]

/-- Conflictos de competencia. -/
inductive Conflicto where
  | entreElEstadoYUnaComunidad
  | entreComunidades
  /-- Conflicto entre otros sujetos. -/
  | otrosSujetos
  deriving Repr, DecidableEq

/-- [CE 161.1.c] El Tribunal conoce de los conflictos de competencia entre el Estado y las Comunidades
Autónomas o de los de éstas entre sí. -/
def Conflicto.EsDeLosDelApartadoC : Conflicto → Prop
  | .entreElEstadoYUnaComunidad | .entreComunidades => True
  | .otrosSujetos => False

instance : DecidablePred Conflicto.EsDeLosDelApartadoC := fun c => by
  cases c <;> simp only [Conflicto.EsDeLosDelApartadoC] <;> infer_instance

example : Conflicto.EsDeLosDelApartadoC .entreComunidades := by decide
example : ¬ Conflicto.EsDeLosDelApartadoC .otrosSujetos := by decide

/-- [CE 161.1.d] Los conflictos entre otros sujetos no están en el apartado c): el apartado d) permite
que la Constitución o una ley orgánica atribuyan al Tribunal esas y otras materias (los conflictos
entre órganos constitucionales, por ejemplo), de modo que el modelo no afirma que el Tribunal carezca
de competencia sobre ellos. -/
def CompetenciaDelTribunal (t : TipoNorma) (c : Conflicto) : Prop :=
  c.EsDeLosDelApartadoC ∨ (t = .leyOrganica ∧ c = .otrosSujetos)

instance (t : TipoNorma) (c : Conflicto) : Decidable (CompetenciaDelTribunal t c) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [CE 161.1.d] Las demás materias que le atribuyan la Constitución o las leyes orgánicas. -/
def AtribucionDeCompetencias (t : TipoNorma) : Prop := t = .constitucion ∨ t = .leyOrganica

instance (t : TipoNorma) : Decidable (AtribucionDeCompetencias t) :=
  inferInstanceAs (Decidable (_ ∨ _))

example : CompetenciaDelTribunal .leyOrganica .otrosSujetos := by decide
example : ¬ CompetenciaDelTribunal .leyOrdinaria .otrosSujetos := by decide
example : CompetenciaDelTribunal .leyOrdinaria .entreComunidades := by decide
example : AtribucionDeCompetencias .constitucion := by decide
example : AtribucionDeCompetencias .leyOrganica := by decide

/-- [CE 161.1.d] La Constitución, y no solo la ley orgánica, puede atribuir al Tribunal nuevas
materias. -/
theorem la_constitucion_tambien_atribuye_competencias :
    AtribucionDeCompetencias .constitucion := by decide

/-- [CE 161.1.d] Una ley ordinaria no puede ampliar las competencias del Tribunal: solo la
Constitución o una ley orgánica. -/
theorem solo_la_constitucion_o_la_ley_organica_amplian_las_competencias :
    ¬ AtribucionDeCompetencias .leyOrdinaria := by decide

/-! ## Impugnación por el Gobierno (art. 161.2) -/

/-- Impugnación por el Gobierno de disposiciones o resoluciones autonómicas. -/
structure ImpugnacionDelGobierno where
  /-- ¿Se impugna una disposición o resolución de un órgano de una Comunidad Autónoma? -/
  deOrganoDeUnaComunidad : Bool := false
  /-- Días transcurridos hasta que el Tribunal ratifica o levanta la suspensión. -/
  diasHastaLaDecisionDelTribunal : Nat := 0
  /-- ¿El Tribunal ratificó la suspensión? -/
  ratificadaPorElTribunal : Bool := false
  deriving Repr, DecidableEq

/-- [CE 161.2] El Gobierno podrá impugnar ante el Tribunal Constitucional las disposiciones y
resoluciones adoptadas por los órganos de las Comunidades Autónomas; la impugnación produce la
suspensión de la disposición o resolución recurrida. -/
def ImpugnacionDelGobierno.Suspende (i : ImpugnacionDelGobierno) : Prop :=
  i.deOrganoDeUnaComunidad = true

instance (i : ImpugnacionDelGobierno) : Decidable i.Suspende :=
  inferInstanceAs (Decidable (_ = _))

/-- [CE 161.2] La suspensión se mantiene mientras el Tribunal no la levante: «en su caso, deberá
ratificarla o levantarla». -/
def ImpugnacionDelGobierno.SuspensionVigente (i : ImpugnacionDelGobierno) : Prop :=
  i.Suspende ∧ i.ratificadaPorElTribunal = true

instance (i : ImpugnacionDelGobierno) : Decidable i.SuspensionVigente :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 161.2] El Tribunal deberá ratificar o levantar la suspensión en un plazo no superior a cinco
meses. `diasDeCincoMeses` es un parámetro: la Constitución no fija la equivalencia en días.
Interpretación: el plazo se mide en días desde la impugnación y no puede superar `diasDeCincoMeses`. -/
def ImpugnacionDelGobierno.ResueltaEnPlazo (i : ImpugnacionDelGobierno) (diasDeCincoMeses : Nat) :
    Prop :=
  i.diasHastaLaDecisionDelTribunal ≤ diasDeCincoMeses

instance (i : ImpugnacionDelGobierno) (d : Nat) : Decidable (i.ResueltaEnPlazo d) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : ImpugnacionDelGobierno.Suspende ⟨true, 0, false⟩ := by decide
example : ¬ ImpugnacionDelGobierno.Suspende ⟨false, 0, false⟩ := by decide
/-- Con cinco meses contados como 150 días, el Tribunal resuelve dentro de plazo el día 150 y fuera el
151. -/
example : ImpugnacionDelGobierno.ResueltaEnPlazo ⟨true, 150, true⟩ 150 := by decide
example : ¬ ImpugnacionDelGobierno.ResueltaEnPlazo ⟨true, 151, true⟩ 150 := by decide
/-- Si el plazo se cuenta de otra manera (153 días), el día 151 sí está en plazo. -/
example : ImpugnacionDelGobierno.ResueltaEnPlazo ⟨true, 151, true⟩ 153 := by decide

/-- [CE 161.2] La impugnación de una disposición o resolución autonómica suspende su vigencia. -/
theorem la_impugnacion_del_gobierno_suspende (i : ImpugnacionDelGobierno)
    (h : i.deOrganoDeUnaComunidad = true) : i.Suspende := h

/-- [CE 161.2] La suspensión no se mantiene si el Tribunal no la ratifica: puede levantarla. -/
theorem sin_ratificacion_no_se_mantiene_la_suspension (i : ImpugnacionDelGobierno)
    (h : i.ratificadaPorElTribunal = false) : ¬ i.SuspensionVigente := by
  intro hV
  have htrue : i.ratificadaPorElTribunal = true := hV.2
  rw [h] at htrue
  exact Bool.noConfusion htrue

/-- [CE 161.2] Pasado el plazo de cinco meses, el Tribunal ha incumplido el mandato de ratificar o
levantar la suspensión. -/
theorem el_tribunal_resuelve_en_cinco_meses (i : ImpugnacionDelGobierno) (d : Nat)
    (h : d < i.diasHastaLaDecisionDelTribunal) : ¬ i.ResueltaEnPlazo d := by
  simp [ImpugnacionDelGobierno.ResueltaEnPlazo]
  omega

/-! ## Legitimación (art. 162.1) -/

/-- Sujetos que pueden acudir al Tribunal Constitucional. -/
inductive SujetoLegitimado where
  | presidenteDelGobierno
  | defensorDelPueblo
  /-- Un número de Diputados. -/
  | diputados (n : Nat)
  /-- Un número de Senadores. -/
  | senadores (n : Nat)
  /-- Los órganos colegiados ejecutivos de las Comunidades Autónomas. -/
  | organoColegiadoEjecutivoDeUnaComunidad
  /-- Las Asambleas de las Comunidades Autónomas, con el dato de si su Estatuto se lo atribuye: el
  precepto dice «y, en su caso». -/
  | asambleaDeUnaComunidad (habilitadaPorSuEstatuto : Bool)
  /-- El Gobierno como órgano colegiado. -/
  | gobierno
  /-- Cualquier otro. -/
  | particular
  deriving Repr, DecidableEq

/-- [CE 162.1.a] Están legitimados para interponer el recurso de inconstitucionalidad el Presidente
del Gobierno, el Defensor del Pueblo, 50 Diputados, 50 Senadores, los órganos colegiados ejecutivos
de las Comunidades Autónomas y, en su caso, las Asambleas de las mismas.
Interpretación: el «en su caso» de las Asambleas se modela como el dato de que su Estatuto les
atribuya la iniciativa; sin él no hay legitimación, y con él la hay (la LOTC 32.2 se la reconoce).
-/
def PuedeInterponerRecurso : SujetoLegitimado → Prop
  | .diputados n => n ≥ 50
  | .senadores n => n ≥ 50
  | .asambleaDeUnaComunidad habilitada => habilitada = true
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
/-- La Asamblea de una Comunidad está legitimada «en su caso»: con la habilitación de su Estatuto
([CE 162.1.a]). -/
example : PuedeInterponerRecurso (.asambleaDeUnaComunidad true) := by decide
example : ¬ PuedeInterponerRecurso (.asambleaDeUnaComunidad false) := by decide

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

/-- [CE 162.1.a] La Asamblea de una Comunidad sin habilitación de su Estatuto no está legitimada. -/
theorem sin_habilitacion_estatutaria_no_hay_legitimacion :
    ¬ PuedeInterponerRecurso (.asambleaDeUnaComunidad false) := by decide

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

/-- [CE 162.2] La determinación de los demás legitimados no puede hacerla una ley ordinaria ni un
reglamento: el precepto la reserva a la ley orgánica. -/
theorem los_demas_legitimados_los_fija_la_ley_organica :
    ¬ RegulaLaLegitimacion .leyOrdinaria ∧ ¬ RegulaLaLegitimacion .reglamento := by
  decide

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
  /-- ¿Considera el órgano judicial que la norma pueda ser contraria a la Constitución? -/
  consideraQuePuedeSerContraria : Bool := false
  deriving Repr, DecidableEq

/-- [CE 163] Cuando un órgano judicial considere, en algún proceso, que una norma con rango de ley,
aplicable al caso, de cuya validez dependa el fallo, pueda ser contraria a la Constitución,
planteará la cuestión ante el Tribunal Constitucional en los supuestos, en la forma y con los
efectos que establezca la ley. -/
def CuestionDeInconstitucionalidad.Procede (c : CuestionDeInconstitucionalidad) : Prop :=
  c.planteadaPorOrganoJudicial = true ∧ c.norma.rangoDeLey = true ∧ c.aplicableAlCaso = true ∧
    c.deSuValidezDependeElFallo = true ∧ c.consideraQuePuedeSerContraria = true

instance (c : CuestionDeInconstitucionalidad) : Decidable c.Procede :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 163] Efectos que la ley puede dar a la cuestión. -/
inductive EfectosCuestion where
  /-- Suspende la norma. -/
  | suspensivos
  /-- No la suspende. -/
  | noSuspensivos
  deriving Repr, DecidableEq

/-- [CE 163] «En ningún caso serán suspensivos»: ninguno de los efectos que la ley establezca para la
cuestión puede ser suspensivo. -/
def EfectosCuestion.Admisibles : EfectosCuestion → Prop
  | .suspensivos => False
  | .noSuspensivos => True

instance : DecidablePred EfectosCuestion.Admisibles := fun e => by
  cases e <;> simp only [EfectosCuestion.Admisibles] <;> infer_instance

example : EfectosCuestion.Admisibles .noSuspensivos := by decide
example : ¬ EfectosCuestion.Admisibles .suspensivos := by decide

/-- [CE 163] Ningún efecto suspensivo es admisible: la cuestión no suspende la norma en ningún caso. -/
theorem la_cuestion_nunca_suspende : ¬ EfectosCuestion.Admisibles .suspensivos := by decide

/-- Una cuestión con todos los presupuestos del art. 163. -/
def CuestionDelTexto : CuestionDeInconstitucionalidad :=
  { planteadaPorOrganoJudicial := true, aplicableAlCaso := true,
    deSuValidezDependeElFallo := true, consideraQuePuedeSerContraria := true }

/-- Un particular no plantea la cuestión de inconstitucionalidad: la plantea el órgano judicial
([CE 163]). -/
example :
    ¬ ({ CuestionDelTexto with planteadaPorOrganoJudicial := false }).Procede := by
  decide

/-- Una norma reglamentaria no da lugar a la cuestión: el art. 163 la reserva a las normas con rango
de ley ([CE 163]). -/
example : ¬ ({ CuestionDelTexto with norma := .reglamento }).Procede := by decide

/-- Sin la duda de constitucionalidad no hay cuestión: el art. 163 exige que el órgano judicial
«considere ... que pueda ser contraria a la Constitución» ([CE 163]). -/
example : ¬ ({ CuestionDelTexto with consideraQuePuedeSerContraria := false }).Procede := by decide

/-- [CE 163] El órgano judicial que no aprecia la posible contradicción con la Constitución no puede
plantear la cuestión. -/
theorem sin_duda_de_constitucionalidad_no_hay_cuestion
    (h : CuestionDelTexto.consideraQuePuedeSerContraria = false) : ¬ CuestionDelTexto.Procede := by
  simp [CuestionDeInconstitucionalidad.Procede, h]

/-- [CE 163] La cuestión exige órgano judicial, rango de ley, norma aplicable al caso y fallo que
dependa de su validez. -/
theorem la_cuestion_la_plantea_el_juez (c : CuestionDeInconstitucionalidad) (h : c.Procede) :
    c.planteadaPorOrganoJudicial = true := h.1

/-- [CE 163] Sin rango de ley no hay cuestión de inconstitucionalidad. -/
theorem un_reglamento_no_plantea_cuestion (c : CuestionDeInconstitucionalidad)
    (h : c.norma.rangoDeLey = false) : ¬ c.Procede := by
  intro hP
  have htrue : c.norma.rangoDeLey = true := hP.2.1
  rw [h] at htrue
  exact Bool.noConfusion htrue

/-- [CE 161.2] [CE 163] La impugnación del Gobierno suspende, y el efecto suspensivo que la ley diera a
la cuestión no sería admisible: son dos regímenes distintos. -/
theorem la_impugnacion_suspende_y_la_cuestion_no :
    ImpugnacionDelGobierno.Suspende ⟨true, 0, true⟩ ∧ ¬ EfectosCuestion.Admisibles .suspensivos := by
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
efectos frente a todos.
Interpretación: el precepto afirma los efectos de esas sentencias y no dice nada de las que se
limitan a la estimación subjetiva de un derecho; se adopta la lectura de que estas últimas no los
tienen (LOTC 55.2) y así se declara aquí.
Interpretación: las clases son excluyentes en el modelo, aunque en la práctica una sentencia de
amparo pueda declarar además la inconstitucionalidad de una ley; el modelo toma una clase por
sentencia. -/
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
  /-- ¿Hay votos particulares? -/
  hayVotosParticulares : Bool := false
  /-- ¿Se publicaron con la sentencia? -/
  publicadosConLaSentencia : Bool := false
  /-- Días transcurridos desde la publicación. -/
  diasDesdeLaPublicacion : Nat := 0
  deriving Repr, DecidableEq

/-- [CE 164.1] Las sentencias se publican en el boletín oficial del Estado «con los votos
particulares, si los hubiere». -/
def Sentencia.PublicacionConforme (s : Sentencia) : Prop :=
  s.publicadaEnElBoletinOficial = true ∧
    (s.hayVotosParticulares = false ∨ s.publicadosConLaSentencia = true)

instance (s : Sentencia) : Decidable s.PublicacionConforme :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 164.1] Las sentencias tienen el valor de cosa juzgada a partir del día siguiente de su
publicación. -/
def Sentencia.CosaJuzgada (s : Sentencia) : Prop :=
  s.PublicacionConforme ∧ 1 ≤ s.diasDesdeLaPublicacion

instance (s : Sentencia) : Decidable s.CosaJuzgada := inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 164.1] Los efectos frente a todos de la sentencia. -/
def Sentencia.EfectosFrenteATodos (s : Sentencia) : Prop :=
  TieneEfectosFrenteATodos s.clase

instance (s : Sentencia) : Decidable s.EfectosFrenteATodos :=
  inferInstanceAs (Decidable (TieneEfectosFrenteATodos s.clase))

/-- [CE 164.1] Recursos que podrían interponerse contra una sentencia del Tribunal Constitucional. -/
inductive RecursoContraSentencia where
  /-- Nuevo amparo ante el propio Tribunal. -/
  | amparoAnteElPropioTribunal
  /-- Casación. -/
  | casacion
  /-- Revisión. -/
  | revision
  /-- Cualquier otro. -/
  | otroRecurso
  deriving Repr, DecidableEq

/-- [CE 164.1] «No cabe recurso alguno contra ellas»: ninguno de los recursos posibles procede. -/
def AdmiteRecurso (_ : RecursoContraSentencia) : Prop := False

instance : DecidablePred AdmiteRecurso := fun r => by
  cases r <;> simp only [AdmiteRecurso] <;> infer_instance

example : ¬ AdmiteRecurso .casacion := by decide

example : Sentencia.CosaJuzgada ⟨.otra, true, false, false, 1⟩ := by decide
example : ¬ Sentencia.CosaJuzgada ⟨.otra, true, false, false, 0⟩ := by decide
example : ¬ Sentencia.CosaJuzgada ⟨.otra, false, false, false, 300⟩ := by decide

/-- El mismo día de la publicación la sentencia aún no es cosa juzgada: lo es «a partir del día
siguiente» ([CE 164.1]). -/
theorem el_mismo_dia_no_hay_cosa_juzgada :
    ¬ Sentencia.CosaJuzgada ⟨.otra, true, false, false, 0⟩ := by decide

/-- Al día siguiente sí ([CE 164.1]). -/
theorem al_dia_siguiente_hay_cosa_juzgada :
    Sentencia.CosaJuzgada ⟨.otra, true, false, false, 1⟩ := by decide

/-- [CE 164.1] Una sentencia con votos particulares que no los publica incumple el precepto, y por eso
no es cosa juzgada. -/
theorem sin_los_votos_particulares_no_hay_publicacion_conforme
    (s : Sentencia) (hv : s.hayVotosParticulares = true)
    (hp : s.publicadosConLaSentencia = false) : ¬ s.PublicacionConforme := by
  intro h
  rcases h.2 with hno | hpub
  · rw [hv] at hno
    exact Bool.noConfusion hno
  · rw [hp] at hpub
    exact Bool.noConfusion hpub

/-- [CE 164.1] Contra una sentencia del Tribunal Constitucional no cabe ningún recurso. -/
theorem contra_las_sentencias_del_constitucional_no_cabe_recurso (r : RecursoContraSentencia) :
    ¬ AdmiteRecurso r := by
  cases r <;> decide

/-- La estimación subjetiva de un derecho no tiene efectos frente a todos ([CE 164.1]). -/
theorem la_estimacion_subjetiva_no_es_erga_omnes :
    ¬ Sentencia.EfectosFrenteATodos ⟨.estimacionSubjetivaDeUnDerecho, true, false, false, 5⟩ := by
  decide

/-- Una sentencia que declara la inconstitucionalidad de una ley sí los tiene ([CE 164.1]). -/
theorem la_inconstitucionalidad_de_una_ley_es_erga_omnes :
    Sentencia.EfectosFrenteATodos ⟨.declaraInconstitucionalidad, true, false, false, 5⟩ := by
  decide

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

/-! ## Propuestas para el núcleo -/

/-!
* `SujetoLegitimado`: la legitimación para el recurso de inconstitucionalidad aparece también en el
  Título X al hablar de la iniciativa de reforma y en el Título III para los procedimientos
  legislativos; conviene un tipo único en `Nucleo/Organos.lean` con las variantes «n diputados» y
  «n senadores».
* `ClaseDeSentencia` y `Sentencia`: los efectos de las resoluciones judiciales los usan también los
  arts. 118 y 120 del Título VI; la noción de cosa juzgada debería estar en el núcleo cuando se
  formalicen conjuntamente.
* La conversión de meses en días (art. 161.2, cinco meses; art. 134.3, tres meses) obliga a fijar
  una convención. Aquí es el parámetro `diasDeCincoMeses`; debería ser un campo de una estructura
  `ComputoDeMeses` en `Nucleo/Tiempo.lean`.
-/

end LeyEspanola.CE.TituloIX
