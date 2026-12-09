import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.Calendario
import LeyEspanola.Nucleo.Fuentes
import LeyEspanola.CE.Estructura

/-!
# Título IV. Del Gobierno y de la Administración (arts. 97-107)

Se formaliza:
* las funciones que el art. 97 atribuye al Gobierno y la sujeción de su actuación a la Constitución
  y a las leyes ([CE 97]);
* la composición del Gobierno ([CE 98.1]), la dirección y coordinación del Presidente ([CE 98.2]),
  las incompatibilidades de sus miembros ([CE 98.3]) y la reserva de ley sobre su estatuto
  ([CE 98.4]);
* el procedimiento de investidura: propuesta del Rey ([CE 99.1]), exposición del programa
  ([CE 99.2]), mayorías de la primera y de la segunda votación ([CE 99.3]), propuestas sucesivas
  ([CE 99.4]) y disolución por plazo agotado ([CE 99.5]);
* el nombramiento y la separación de los demás miembros del Gobierno ([CE 100]) y el cese del
  Gobierno ([CE 101.1]) con su continuidad en funciones ([CE 101.2]);
* la responsabilidad criminal de los miembros del Gobierno ([CE 102.1]), el requisito especial de
  acusación ([CE 102.2]) y la exclusión de la prerrogativa de gracia ([CE 102.3]);
* la Administración Pública: principios y sometimiento ([CE 103.1]), creación de sus órganos de
  acuerdo con la ley ([CE 103.2]), acceso a la función pública y reserva de ley ([CE 103.3]),
  Fuerzas y Cuerpos de seguridad ([CE 104.1], [CE 104.2]), reserva de ley del art. 105 y límites del
  acceso a archivos ([CE 105]), control judicial de la legalidad y de los fines ([CE 106.1]) e
  indemnización por lesión ([CE 106.2]);
* el Consejo de Estado ([CE 107]).

No formalizado:
* ninguno de los apartados del título: todos contienen, al menos, una regla de atribución, de
  mayoría o de plazo que se puede comprobar. Los enunciados sin supuesto de hecho (el servicio
  objetivo a los intereses generales del art. 103.1, la misión de las Fuerzas y Cuerpos de
  seguridad del art. 104.1) quedan explicados en el docstring de la declaración que los recoge.

Simplificaciones:
* El tiempo se cuenta en días (`Dia`), también las cuarenta y ocho horas del art. 99.3: el modelo no
  distingue las horas del día, de modo que «cuarenta y ocho horas» son dos días. Los dos meses del
  art. 99.5 no se convierten en una constante de días: los cuenta el `Calendario` que recibe el proceso,
  de fecha a fecha. Caso: una primera votación el martes a las 20:00 y una segunda el jueves a las 9:00
  son «dos días» para el modelo aunque no hayan pasado cuarenta y ocho horas; y dos meses desde el 1 de
  julio vencen el 1 de septiembre (62 días), no a los 60. Fuente: Reglamento del Congreso, arts. 90.1,
  171.5 y 172.2 (fuentes/es/BOE-A-1982-5196.md); Sinopsis del art. 99
  (https://constitucion.congreso.es/detalle-articulo?numero=99).
* Candidatos y diputados se identifican con números. Caso: dos candidatos distintos con el mismo número
  serían el mismo para el modelo; no cambia ningún resultado jurídico, porque el número solo distingue
  identidades. Fuente: no encontrada en las fuentes admitidas.
* Las remisiones a leyes de desarrollo se dejan como parámetro (campos `Bool` o `TipoNorma`): la
  Constitución fija la reserva, no el contenido. Caso: el modelo comprueba que el estatuto de los
  miembros del Gobierno está reservado a la ley por el rango de la norma que lo regula (art. 98.4), no
  por lo que disponga su articulado. Fuente: Sinopsis del art. 97
  (https://constitucion.congreso.es/detalle-articulo?numero=97), que sitúa el contenido en la Ley
  50/1997 y en la Ley 3/2015.
-/

namespace LeyEspanola.CE.TituloIV

open LeyEspanola

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 97: «de acuerdo con la Constitución y las leyes». `true` = la actuación contraria a Derecho
  no es ejercicio válido de la función ejecutiva ni de la potestad reglamentaria (lectura adoptada);
  `false` = la ilegalidad no la invalida por sí misma y solo el control judicial del art. 106.1 puede
  anularla.
  Caso: un reglamento del Gobierno que contradice una ley y que ningún tribunal ha anulado: con `true`
  no es actuación válida; con `false` lo es mientras siga vigente.
  Fuente: Sinopsis del art. 97 (https://constitucion.congreso.es/detalle-articulo?numero=97): el «de
  acuerdo con» es subordinación a la ley con control judicial por la vía contencioso-administrativa, y
  no dice si la actuación contraria a Derecho es inválida por sí misma o solo anulable. -/
  laIlegalidadInvalidaPorSiMisma : Bool := true
  /-- Art. 102.2: «por traición o por cualquier delito contra la seguridad del Estado en el ejercicio
  de sus funciones». `true` = el inciso «en el ejercicio de sus funciones» alcanza también a la
  traición (lectura adoptada); `false` = alcanza solo al delito contra la seguridad del Estado.
  Caso: un ministro que entrega secretos oficiales después de dejar el cargo: con `true`, la traición
  solo queda sujeta al requisito especial del apartado si se cometió en funciones; con `false`, queda
  sujeta aunque no lo fuera.
  Fuente: Sinopsis del art. 102 (https://constitucion.congreso.es/detalle-articulo?numero=102), que no
  analiza el inciso; el Reglamento del Congreso, art. 169 (fuentes/es/BOE-A-1982-5196.md), tampoco. -/
  elIncisoAlcanzaTambienALaTraicion : Bool := true
  /-- Art. 99.3: «se someterá la misma propuesta a nueva votación cuarenta y ocho horas después de la
  anterior». `false` = la segunda votación se celebra exactamente dos días después (lectura adoptada);
  `true` = cabe más tarde, porque el plazo es un mínimo de reflexión.
  Caso: primera votación el martes y segunda el viernes: con `false` la segunda no es la del art. 99.3,
  porque son tres días; con `true` sí lo es, porque han pasado las cuarenta y ocho horas.
  Fuente: Reglamento del Congreso, art. 171.5 (fuentes/es/BOE-A-1982-5196.md), que la fija «cuarenta y
  ocho horas después de la anterior»; Sinopsis del art. 99
  (https://constitucion.congreso.es/detalle-articulo?numero=99), que la llama «plazo mínimo, de
  reflexión» y pide fijarla lo más cerca posible de él. -/
  segundaVotacionPuedeSerPosterior : Bool := false
  /-- Art. 103.3: «la ley regulará» el estatuto de los funcionarios. El decreto-ley tiene rango de ley,
  pero su admisión en esta reserva no está resuelta: `true` = satisface la reserva (lectura adoptada);
  `false` = no la satisface y hace falta ley formal.
  Caso: un decreto-ley que fija el sistema de incompatibilidades de los funcionarios: con `true` la
  materia queda regulada conforme al art. 103.3; con `false`, no.
  Fuente: Sinopsis del art. 103 (https://constitucion.congreso.es/detalle-articulo?numero=103): la
  reserva tiene alcance relativo (el reglamento puede complementarla, no sustituirla) y cita la Ley
  53/1984 y las LO 1/1985 y 6/1985, pero no califica la reserva ni dice nada del decreto-ley. -/
  decretoLeySatisfaceLaReservaDelArt103_3 : Bool := true
  /-- Art. 105: «la ley regulará» la audiencia de los ciudadanos, el acceso a los archivos y el
  procedimiento de producción de los actos. `true` = el decreto-ley satisface la reserva, porque tiene
  rango de ley (lectura adoptada); `false` = no la satisface.
  Caso: un decreto-ley que fija el trámite de audiencia de un procedimiento: con `true` lo regula
  válidamente; con `false` invade la reserva del art. 105.a.
  Fuente: Sinopsis del art. 105 (https://constitucion.congreso.es/detalle-articulo?numero=105): la Ley
  19/2013 desarrolla el 105.b y la STC 110/2018 impide añadir trámites por norma inferior, pero no dice
  si el decreto-ley satisface la reserva. -/
  decretoLeySatisfaceLaReservaDelArt105 : Bool := true

/-! ## Art. 97: lo que el Gobierno dirige y ejerce -/

/-- [CE 97] Lo que el Gobierno dirige y las funciones que ejerce. -/
inductive FuncionGobierno where
  /-- Dirección de la política interior. -/
  | direccionPoliticaInterior
  /-- Dirección de la política exterior. -/
  | direccionPoliticaExterior
  /-- Dirección de la Administración civil. -/
  | direccionAdministracionCivil
  /-- Dirección de la Administración militar. -/
  | direccionAdministracionMilitar
  /-- Dirección de la defensa del Estado. -/
  | defensaDelEstado
  /-- Función ejecutiva. -/
  | funcionEjecutiva
  /-- Potestad reglamentaria. -/
  | potestadReglamentaria
  deriving Repr, DecidableEq

/-- [CE 97] El titular de todas esas funciones es el Gobierno. -/
def FuncionGobierno.Titular (_ : FuncionGobierno) : Organo := .gobierno

theorem titular_es_el_gobierno (f : FuncionGobierno) : f.Titular = .gobierno := rfl

example : FuncionGobierno.funcionEjecutiva.Titular = .gobierno := by decide
example : FuncionGobierno.potestadReglamentaria.Titular ≠ .cortesGenerales := by decide

/-- Actuación del Gobierno en ejercicio de la función ejecutiva o de la potestad reglamentaria. -/
structure Actuacion where
  /-- ¿Se ajusta a la Constitución y a las leyes? -/
  conformeADerecho : Bool
  deriving Repr, DecidableEq

/-- [CE 97] «Ejerce la función ejecutiva y la potestad reglamentaria de acuerdo con la Constitución y
las leyes»: la actuación que no se ajusta a Derecho no es ejercicio válido de esas funciones.
Interpretación: el «de acuerdo con» se modela como condición de validez de la actuación, pero la
consecuencia de la ilegalidad no se fija en silencio: la decide el criterio
`laIlegalidadInvalidaPorSiMisma`, porque el texto no dice si la actuación contraria a Derecho decae por
sí misma o solo cuando la anula un tribunal (art. 106.1).
Caso: un reglamento del Gobierno que contradice una ley y que ningún tribunal ha anulado: con el
criterio por defecto no es actuación válida; con la otra lectura sigue valiendo mientras no se anule.
Fuente: Sinopsis del art. 97 (https://constitucion.congreso.es/detalle-articulo?numero=97). -/
def Actuacion.Valida (a : Actuacion) (c : Criterios := {}) : Prop :=
  c.laIlegalidadInvalidaPorSiMisma = false ∨ a.conformeADerecho = true

instance (a : Actuacion) (c : Criterios) : Decidable (a.Valida c) :=
  inferInstanceAs (Decidable (_ ∨ _))

example : Actuacion.Valida ⟨true⟩ := by decide
example : ¬ Actuacion.Valida ⟨false⟩ := by decide

/-- Con la otra lectura del art. 97, la misma actuación ilegal vale mientras no se anule: la elección no
es indiferente ([CE 97]). -/
example : Actuacion.Valida ⟨false⟩ { laIlegalidadInvalidaPorSiMisma := false } := by decide

/-- [CE 97] Una actuación que no se ajusta a Derecho no es ejercicio válido de la función ejecutiva ni
de la potestad reglamentaria cuando la ilegalidad invalida por sí misma. -/
theorem actuacion_ilegal_no_valida (a : Actuacion) (c : Criterios)
    (hc : c.laIlegalidadInvalidaPorSiMisma = true) (h : a.conformeADerecho = false) :
    ¬ a.Valida c := by
  simp [Actuacion.Valida, hc, h]

/-! ## Art. 98: composición y estatuto del Gobierno -/

/-- [CE 98.1] Miembros del Gobierno. -/
inductive MiembroGobierno where
  | presidente
  | vicepresidente
  | ministro
  /-- Los demás miembros que establezca la ley. -/
  | otro
  deriving Repr, DecidableEq

/-- [CE 98.1] Miembros cuya presencia exige el artículo: el Presidente y los Ministros; los
Vicepresidentes lo son «en su caso» y los demás miembros dependen de lo que establezca la ley. -/
def MiembroGobierno.Necesario : MiembroGobierno → Bool
  | .presidente | .ministro => true
  | .vicepresidente | .otro => false

example : MiembroGobierno.presidente.Necesario = true := by decide
example : MiembroGobierno.vicepresidente.Necesario = false := by decide

/-- Composición de un Gobierno. -/
structure Composicion where
  /-- ¿Hay Presidente? -/
  presidente : Bool
  /-- Número de Vicepresidentes. -/
  vicepresidentes : Nat
  /-- Número de Ministros. -/
  ministros : Nat
  /-- Número de los demás miembros del art. 98.1. -/
  otros : Nat
  deriving Repr, DecidableEq

/-- [CE 98.1] Composición válida: Presidente y Ministros; los Vicepresidentes son «en su caso» y los
demás miembros solo si los establece la ley.
Interpretación: los Ministros figuran en la enumeración sin condición, de modo que un Gobierno sin
ningún Ministro no es el del art. 98.1.
Caso: un Gobierno formado por el Presidente, un Vicepresidente y ningún Ministro no es válido; con
Presidente y Ministros sí lo es, aunque no haya Vicepresidentes.
Fuente: Sinopsis del art. 98 (https://constitucion.congreso.es/detalle-articulo?numero=98), que lee como
miembros necesarios el Presidente y los Ministros, y Ley 50/1997, art. 1.2
(fuentes/es/BOE-A-1997-25336.md). -/
def Composicion.Valida (c : Composicion) (leyEstableceOtros : Bool) : Prop :=
  c.presidente = true ∧ 0 < c.ministros ∧ (c.otros = 0 ∨ leyEstableceOtros = true)

instance (c : Composicion) (l : Bool) : Decidable (c.Valida l) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : Composicion.Valida ⟨true, 0, 1, 0⟩ false := by decide
example : Composicion.Valida ⟨true, 4, 18, 2⟩ true := by decide
example : ¬ Composicion.Valida ⟨false, 0, 1, 0⟩ true := by decide
example : ¬ Composicion.Valida ⟨true, 0, 1, 2⟩ false := by decide

/-- [CE 98.2] El Presidente dirige la acción del Gobierno y coordina las funciones de los demás
miembros. -/
def DirigeYCoordina : MiembroGobierno → Prop
  | .presidente => True
  | _ => False

instance : DecidablePred DirigeYCoordina := fun m => by
  cases m <;> simp only [DirigeYCoordina] <;> infer_instance

example : DirigeYCoordina .presidente := by decide
example : ¬ DirigeYCoordina .ministro := by decide

/-- [CE 98.2] Decisiones del Presidente respecto de los demás miembros. -/
inductive DecisionPresidente where
  /-- Directriz de dirección o coordinación. -/
  | directriz
  /-- Sustitución del miembro en su gestión. -/
  | sustitucion
  deriving Repr, DecidableEq

/-- [CE 98.2] La dirección y la coordinación se ejercen «sin perjuicio de la competencia y
responsabilidad directa de éstos en su gestión»: el Presidente puede dar directrices, pero no sustituir
al miembro titular al frente de su departamento.
Interpretación: «sin perjuicio» se modela como límite a la coordinación y no como prohibición de toda
intervención: el cese del miembro por el Presidente tiene su cauce en el art. 100, y el modelo no lo
incluye aquí.
Caso: el Presidente firma él mismo una orden ministerial de Hacienda: el modelo la rechaza, porque
sustituye al titular en su gestión; una directriz sobre la misma materia sí cabe.
Fuente: Sinopsis del art. 98 (https://constitucion.congreso.es/detalle-articulo?numero=98): la dirección
se entiende «sin perjuicio de la competencia y responsabilidad directa de éstos en su gestión», y los
Ministros son superiores jerárquicos de sus departamentos. -/

def DecisionPresidente.Admite : DecisionPresidente → Prop
  | .directriz => True
  | .sustitucion => False

instance : DecidablePred DecisionPresidente.Admite := fun d => by
  cases d <;> simp only [DecisionPresidente.Admite] <;> infer_instance

example : DecisionPresidente.Admite .directriz := by decide
example : ¬ DecisionPresidente.Admite .sustitucion := by decide

/-- [CE 98.3] Actividades que un miembro del Gobierno podría sumar a su cargo. -/
inductive ActividadAdicional where
  /-- Función representativa propia del mandato parlamentario. -/
  | mandatoParlamentario
  /-- Otra función representativa. -/
  | otraFuncionRepresentativa
  /-- Función pública que deriva de su cargo. -/
  | funcionDerivadaDelCargo
  /-- Cualquier otra función pública. -/
  | otraFuncionPublica
  | actividadProfesional
  | actividadMercantil
  deriving Repr, DecidableEq

/-- [CE 98.3] Solo son compatibles el mandato parlamentario y la función pública que deriva del
cargo; no lo son las demás funciones representativas, cualquier otra función pública, la actividad
profesional ni la mercantil. -/
def ActividadAdicional.Compatible : ActividadAdicional → Prop
  | .mandatoParlamentario | .funcionDerivadaDelCargo => True
  | _ => False

instance : DecidablePred ActividadAdicional.Compatible := fun a => by
  cases a <;> simp only [ActividadAdicional.Compatible] <;> infer_instance

example : ActividadAdicional.Compatible .mandatoParlamentario := by decide
example : ¬ ActividadAdicional.Compatible .actividadMercantil := by decide
example : ¬ ActividadAdicional.Compatible .otraFuncionPublica := by decide

/-- [CE 98.3] Ningún miembro del Gobierno puede ejercer una actividad mercantil, aunque sea
compatible con el mandato parlamentario. -/
theorem mercantil_incompatible :
    ¬ ActividadAdicional.Compatible .actividadMercantil ∧
      ActividadAdicional.Compatible .mandatoParlamentario := by
  decide

/-- [CE 98.4] El estatuto y las incompatibilidades de los miembros del Gobierno se regulan por ley: la
materia está reservada a la ley, de modo que un reglamento no basta.
Interpretación: el precepto dice «la ley» sin calificarla de orgánica, de modo que la reserva se
satisface tanto con ley ordinaria como con ley orgánica, y el modelo no excluye ninguna de las dos.
Caso: un reglamento no basta para regular el estatuto de los Ministros; una ley ordinaria sí, y no hace
falta ley orgánica.
Fuente: Sinopsis del art. 98 (https://constitucion.congreso.es/detalle-articulo?numero=98): el
Anteproyecto preveía ley orgánica y el texto definitivo dice solo «la ley», con el estatuto en los arts.
11 a 14 de la Ley 50/1997; STC 60/1986, FJ 2 (allí citada). -/
def ReservaEstatutoMiembros (t : TipoNorma) : Prop := t.rangoDeLey = true

instance (t : TipoNorma) : Decidable (ReservaEstatutoMiembros t) :=
  inferInstanceAs (Decidable (_ = true))

example : ReservaEstatutoMiembros .leyOrdinaria := by decide
example : ReservaEstatutoMiembros .leyOrganica := by decide
example : ¬ ReservaEstatutoMiembros .reglamento := by decide

/-! ## Art. 99: investidura del Presidente del Gobierno -/

/-- Candidato a la Presidencia del Gobierno. Se identifica con un número. -/
abbrev Candidato := Nat

/-- [CE 99.1] Ocasión de la propuesta del Rey. -/
inductive Ocasion where
  /-- Después de cada renovación del Congreso de los Diputados. -/
  | renovacionCongreso
  /-- Los demás supuestos constitucionales en que así proceda; la Constitución no los enumera
  (entre ellos, la dimisión tras negar la confianza, [CE 114.1]). -/
  | otrosSupuestos
  deriving Repr, DecidableEq

/-- Propuesta de candidato a la Presidencia del Gobierno ([CE 99.1]). -/
structure PropuestaReal where
  ocasion : Ocasion
  /-- ¿Hubo consulta previa con los representantes designados por los grupos políticos con
  representación parlamentaria? -/
  consultaGrupos : Bool
  /-- ¿Se cursó a través del Presidente del Congreso? -/
  aTravesPresidenteCongreso : Bool
  deriving Repr, DecidableEq

/-- [CE 99.1] La propuesta se hace previa consulta con los representantes designados por los grupos
políticos con representación parlamentaria y a través del Presidente del Congreso. -/
def PropuestaReal.Conforme (p : PropuestaReal) : Prop :=
  p.consultaGrupos = true ∧ p.aTravesPresidenteCongreso = true

instance (p : PropuestaReal) : Decidable p.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : PropuestaReal.Conforme ⟨.renovacionCongreso, true, true⟩ := by decide
example : ¬ PropuestaReal.Conforme ⟨.renovacionCongreso, false, true⟩ := by decide

/-- [CE 99.1] Solo el Rey propone el candidato a la Presidencia del Gobierno. -/
def PuedeProponerCandidato (o : Organo) : Prop := o = .rey

instance (o : Organo) : Decidable (PuedeProponerCandidato o) :=
  inferInstanceAs (Decidable (_ = _))

example : PuedeProponerCandidato .rey := by decide
example : ¬ PuedeProponerCandidato .presidenteGobierno := by decide

/-- [CE 99.2] El candidato expone ante el Congreso de los Diputados el programa político del Gobierno
que pretende formar y solicita la confianza de la Cámara. -/
structure Exposicion where
  camara : Camara
  /-- ¿Expuso el programa político? -/
  exponePrograma : Bool
  /-- ¿Solicitó la confianza de la Cámara? -/
  solicitaConfianza : Bool
  deriving Repr, DecidableEq

/-- [CE 99.2] La confianza se pide al Congreso tras exponer el programa. -/
def Exposicion.Conforme (e : Exposicion) : Prop :=
  e.camara = .congreso ∧ e.exponePrograma = true ∧ e.solicitaConfianza = true

instance (e : Exposicion) : Decidable e.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : Exposicion.Conforme ⟨.congreso, true, true⟩ := by decide
example : ¬ Exposicion.Conforme ⟨.senado, true, true⟩ := by decide
example : ¬ Exposicion.Conforme ⟨.congreso, true, false⟩ := by decide

/-- [CE 99.3] Orden de la votación sobre una misma propuesta. -/
inductive OrdenVotacion where
  /-- Primera votación. -/
  | primera
  /-- Segunda votación, cuarenta y ocho horas después de la anterior. -/
  | segunda
  deriving Repr, DecidableEq

/-- [CE 99.3] Mayoría que exige cada votación: absoluta de los miembros del Congreso en la primera,
simple en la segunda. -/
def OrdenVotacion.MayoriaRequerida : OrdenVotacion → Mayoria
  | .primera => Mayoria.absoluta
  | .segunda => Mayoria.simple

/-- Una votación de investidura. -/
structure VotacionInvestidura where
  candidato : Candidato
  orden : OrdenVotacion
  /-- Día de la votación. -/
  dia : Dia
  votos : Votacion
  deriving Repr, DecidableEq

/-- [CE 99.3] La votación otorga la confianza si alcanza la mayoría que corresponde a su orden. -/
def VotacionInvestidura.OtorgaConfianza (v : VotacionInvestidura) : Prop :=
  v.orden.MayoriaRequerida.Alcanza v.votos

instance (v : VotacionInvestidura) : Decidable v.OtorgaConfianza := by
  unfold VotacionInvestidura.OtorgaConfianza
  infer_instance

/-- Primera votación con 176 diputados a favor de 350: mayoría absoluta. -/
example :
    (⟨0, .primera, 0, { miembros := 350, aFavor := 176, enContra := 174 }⟩ :
      VotacionInvestidura).OtorgaConfianza := by
  decide

/-- Con 175 a favor y 175 en contra no hay mayoría absoluta en la primera votación. -/
example :
    ¬ (⟨0, .primera, 0, { miembros := 350, aFavor := 175, enContra := 175 }⟩ :
        VotacionInvestidura).OtorgaConfianza := by
  decide

/-- Con 160 a favor y 100 en contra hay mayoría simple, pero no absoluta: en la primera votación no
basta. -/
example :
    ¬ (⟨0, .primera, 0, { miembros := 350, aFavor := 160, enContra := 100 }⟩ :
        VotacionInvestidura).OtorgaConfianza := by
  decide

/-- Esa misma votación otorga la confianza en la segunda votación, donde basta la mayoría simple. -/
example :
    (⟨0, .segunda, 2, { miembros := 350, aFavor := 160, enContra := 100 }⟩ :
      VotacionInvestidura).OtorgaConfianza := by
  decide

/-- Una propuesta de candidato y las votaciones que recaen sobre ella. -/
structure Propuesta where
  /-- [CE 99.1] Candidato propuesto por el Rey. -/
  candidato : Candidato
  /-- [CE 99.3] Primera votación, por mayoría absoluta. -/
  primera : VotacionInvestidura
  /-- [CE 99.3] Segunda votación, cuarenta y ocho horas después, si la primera no alcanzó la mayoría
  absoluta. -/
  segunda : List VotacionInvestidura := []
  deriving Repr

/-- [CE 99.3] La segunda votación versa sobre la misma propuesta y se somete cuarenta y ocho horas —
dos días— después de la anterior, y solo si esta no alcanzó la mayoría absoluta.
Interpretación: se cuenta en días, de modo que cuarenta y ocho horas son dos días, y la distancia exacta
entre las dos votaciones no se fija en silencio: la decide el criterio `segundaVotacionPuedeSerPosterior`,
porque la lectura literal del art. 171.5 del Reglamento del Congreso exige que la segunda sea exactamente
dos días después de la primera.
Caso: primera votación el martes y segunda el viernes: la lectura literal la rechaza —son tres días— y la
del plazo mínimo la admite.
Fuente: Reglamento del Congreso, art. 171.5 (fuentes/es/BOE-A-1982-5196.md); Sinopsis del art. 99
(https://constitucion.congreso.es/detalle-articulo?numero=99). -/
def Propuesta.SegundaConforme (p : Propuesta) (c : Criterios := {}) : Prop :=
  ∀ s ∈ p.segunda,
    s.candidato = p.candidato ∧ s.orden = .segunda ∧
      (if c.segundaVotacionPuedeSerPosterior then p.primera.dia + 2 ≤ s.dia
        else s.dia = p.primera.dia + 2) ∧
      ¬ Mayoria.absoluta.Alcanza p.primera.votos

instance (p : Propuesta) (c : Criterios) : Decidable (p.SegundaConforme c) := by
  unfold Propuesta.SegundaConforme
  infer_instance

/-- [CE 99.3] Propuesta con una segunda votación conforme. -/
example :
    Propuesta.SegundaConforme
      { candidato := 0
        primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
        segunda := [⟨0, .segunda, 2, { miembros := 350, aFavor := 180, enContra := 160 }⟩] } := by
  decide

/-- La segunda votación no puede celebrarse tres días después: son cuarenta y ocho horas. -/
example :
    ¬ Propuesta.SegundaConforme
        { candidato := 0
          primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
          segunda := [⟨0, .segunda, 3, { miembros := 350, aFavor := 180, enContra := 160 }⟩] } := by
  decide

/-- [CE 99.3] Propuesta coherente: la primera votación es la primera de la propuesta y recae sobre el
candidato propuesto; hay como mucho una segunda votación, que ha de cumplir el art. 99.3.
Interpretación: la segunda votación versa sobre «la misma propuesta», de modo que ha de recaer sobre el
candidato propuesto y no sobre otro.
Caso: una primera votación sobre el candidato A y una segunda sobre el B no son «la misma propuesta»:
tras las dos votaciones hay que tramitar una propuesta sucesiva (art. 172.1 del Reglamento del Congreso).
Fuente: Sinopsis del art. 99 (https://constitucion.congreso.es/detalle-articulo?numero=99) y Reglamento
del Congreso, art. 172.1 (fuentes/es/BOE-A-1982-5196.md). -/
def Propuesta.Coherente (p : Propuesta) (c : Criterios := {}) : Prop :=
  p.primera.orden = .primera ∧ p.primera.candidato = p.candidato ∧ p.segunda.length ≤ 1 ∧
    p.SegundaConforme c

instance (p : Propuesta) (c : Criterios) : Decidable (p.Coherente c) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

/-- Una propuesta con una sola segunda votación, dos días después y tras fallar la primera: coherente.
-/
example :
    Propuesta.Coherente
      { candidato := 0
        primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
        segunda := [⟨0, .segunda, 2, { miembros := 350, aFavor := 180, enContra := 160 }⟩] } := by
  decide

/-- Una primera votación que recae sobre otro candidato distinto del propuesto no es la del art. 99.3.
-/
example :
    ¬ Propuesta.Coherente
        { candidato := 0
          primera := ⟨5, .primera, 0, { miembros := 350, aFavor := 200, enContra := 100 }⟩ } := by
  decide

/-- Dos segundas votaciones sobre la misma propuesta: no es la del art. 99.3. -/
example :
    ¬ Propuesta.Coherente
        { candidato := 0
          primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
          segunda :=
            [⟨0, .segunda, 2, { miembros := 350, aFavor := 180, enContra := 160 }⟩,
             ⟨0, .segunda, 4, { miembros := 350, aFavor := 180, enContra := 160 }⟩] } := by
  decide

/-- [CE 99.3] En una propuesta coherente, si la confianza se obtuvo en la segunda votación, la primera
no había alcanzado la mayoría absoluta. -/
theorem segunda_solo_tras_fallar_la_primera (p : Propuesta) (c : Criterios) (hc : p.Coherente c)
    (h : ∃ s ∈ p.segunda, s.OtorgaConfianza) : ¬ Mayoria.absoluta.Alcanza p.primera.votos := by
  obtain ⟨s, hs, _⟩ := h
  exact (hc.2.2.2 s hs).2.2.2

/-- [CE 99.3] La confianza se otorga por mayoría absoluta en la primera votación o, fallida esta,
por mayoría simple en la segunda.
Interpretación: solo cuentan las votaciones del art. 99.3, de modo que una segunda votación celebrada
antes de las cuarenta y ocho horas o sobre otro candidato no otorga la confianza.
Caso: una votación con 160 síes y 100 noes en la primera vuelta no inviste al candidato; la misma
votación en la segunda, cuarenta y ocho horas después, sí lo inviste.
Fuente: Sinopsis del art. 99 (https://constitucion.congreso.es/detalle-articulo?numero=99) y Reglamento
del Congreso, art. 171.5 (fuentes/es/BOE-A-1982-5196.md). -/
def Propuesta.ObtuvoConfianza (p : Propuesta) (c : Criterios := {}) : Prop :=
  p.Coherente c ∧ (p.primera.OtorgaConfianza ∨ ∃ s ∈ p.segunda, s.OtorgaConfianza)

instance (p : Propuesta) (c : Criterios) : Decidable (p.ObtuvoConfianza c) := by
  unfold Propuesta.ObtuvoConfianza
  infer_instance

/-- Investidura por mayoría absoluta en la primera votación. -/
example :
    Propuesta.ObtuvoConfianza
      { candidato := 0
        primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 176, enContra := 174 }⟩ } := by
  decide

/-- Investidura por mayoría simple en la segunda votación. -/
example :
    Propuesta.ObtuvoConfianza
      { candidato := 0
        primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
        segunda := [⟨0, .segunda, 2, { miembros := 350, aFavor := 180, enContra := 160 }⟩] } := by
  decide

/-- Dos votaciones fallidas: no hay investidura y se tramitan sucesivas propuestas ([CE 99.4]). -/
example :
    ¬ Propuesta.ObtuvoConfianza
        { candidato := 0
          primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
          segunda := [⟨0, .segunda, 2, { miembros := 350, aFavor := 160, enContra := 190 }⟩] } := by
  decide

/-- Una segunda votación a las veinticuatro horas no es la del art. 99.3: no otorga la confianza. -/
example :
    ¬ Propuesta.ObtuvoConfianza
        { candidato := 0
          primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
          segunda := [⟨0, .segunda, 1, { miembros := 350, aFavor := 180, enContra := 160 }⟩] } := by
  decide

/-- La misma votación no basta en la primera vuelta y sí en la segunda: es el efecto del art. 99.3. -/
theorem misma_votacion_segun_orden (c : Candidato) (d : Dia) (votos : Votacion)
    (hs : Mayoria.simple.Alcanza votos) (ha : ¬ Mayoria.absoluta.Alcanza votos) :
    (⟨c, .segunda, d, votos⟩ : VotacionInvestidura).OtorgaConfianza ∧
      ¬ (⟨c, .primera, d, votos⟩ : VotacionInvestidura).OtorgaConfianza := by
  refine ⟨?_, ?_⟩
  · simpa [VotacionInvestidura.OtorgaConfianza, OrdenVotacion.MayoriaRequerida] using hs
  · simpa [VotacionInvestidura.OtorgaConfianza, OrdenVotacion.MayoriaRequerida] using ha

/-- [CE 99.3] Sin mayoría absoluta en la primera votación, esta no otorga la confianza. -/
theorem primera_sin_absoluta_no_otorga (c : Candidato) (d : Dia) (votos : Votacion)
    (ha : ¬ Mayoria.absoluta.Alcanza votos) :
    ¬ (⟨c, .primera, d, votos⟩ : VotacionInvestidura).OtorgaConfianza := by
  simpa [VotacionInvestidura.OtorgaConfianza, OrdenVotacion.MayoriaRequerida] using ha

/-- [CE 99.3] Investir en la primera votación exige la mayoría absoluta de los miembros del Congreso:
la mayoría simple solo basta cuarenta y ocho horas después. -/
theorem primera_vuelta_exige_absoluta (c : Candidato) (d : Dia) (votos : Votacion)
    (h : (⟨c, .primera, d, votos⟩ : VotacionInvestidura).OtorgaConfianza) :
    Mayoria.absoluta.Alcanza votos := by
  simpa [VotacionInvestidura.OtorgaConfianza, OrdenVotacion.MayoriaRequerida] using h

/-- [CE 99.3] [CE 99.4] Efecto de una propuesta sobre la investidura. -/
inductive EfectoConfianza where
  /-- El Rey nombra Presidente al candidato. -/
  | nombradoPresidente (c : Candidato)
  /-- Fallada la primera votación y pendiente la segunda: se somete la misma propuesta a nueva
  votación cuarenta y ocho horas después ([CE 99.3]). -/
  | nuevaVotacion
  /-- Agotadas las dos votaciones sin confianza: se tramitan sucesivas propuestas ([CE 99.4]). -/
  | sucesivasPropuestas
  deriving Repr, DecidableEq

/-- [CE 99.3] [CE 99.4] Otorgada la confianza, el Rey nombra Presidente al candidato; si la primera
votación falló y la segunda está pendiente, procede la nueva votación; y si se efectuaron las dos sin
confianza, se tramitan sucesivas propuestas. -/
def EfectoConfianza.De (p : Propuesta) (c : Criterios := {}) : EfectoConfianza :=
  if p.ObtuvoConfianza c then .nombradoPresidente p.candidato
  else if p.segunda.length = 0 then .nuevaVotacion
  else .sucesivasPropuestas

/-- [CE 99.3] Una propuesta que obtiene la confianza hace Presidente a su candidato. -/
theorem confianza_hace_presidente (p : Propuesta) (c : Criterios) (h : p.ObtuvoConfianza c) :
    EfectoConfianza.De p c = .nombradoPresidente p.candidato := by
  simp [EfectoConfianza.De, h]

/-- [CE 99.3] Fallada la primera votación y pendiente la segunda, no se pasa a sucesivas propuestas: se
somete la misma propuesta a nueva votación. -/
theorem sin_segunda_votacion_hay_nueva_votacion (p : Propuesta) (c : Criterios)
    (hs : p.segunda = []) (h : ¬ p.ObtuvoConfianza c) : EfectoConfianza.De p c = .nuevaVotacion := by
  have hl : p.segunda.length = 0 := by simp [hs]
  simp [EfectoConfianza.De, h, hl]

/-- [CE 99.3] [CE 99.4] `HechasLasDosVotaciones p`: la propuesta celebró las dos votaciones del
art. 99.3. -/
def Propuesta.HechasLasDosVotaciones (p : Propuesta) : Prop :=
  p.primera.orden = .primera ∧ p.segunda.length = 1

instance (p : Propuesta) : Decidable p.HechasLasDosVotaciones :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 99.4] Propuesta fallida: se efectuaron las dos votaciones del art. 99.3 y no otorgaron la
confianza. Es el supuesto que el art. 99.4 exige para tramitar sucesivas propuestas. -/
def Propuesta.Fallida (p : Propuesta) (c : Criterios := {}) : Prop :=
  p.HechasLasDosVotaciones ∧ ¬ p.ObtuvoConfianza c

instance (p : Propuesta) (c : Criterios) : Decidable (p.Fallida c) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 99.4] Efectuadas las dos votaciones sin confianza, se tramitan sucesivas propuestas. -/
theorem votaciones_agotadas_sucesivas (p : Propuesta) (c : Criterios) (h : p.Fallida c) :
    EfectoConfianza.De p c = .sucesivasPropuestas := by
  have hl : ¬ p.segunda.length = 0 := by have := h.1.2; omega
  simp [EfectoConfianza.De, h.2, hl]

/-- [CE 99.4] Sucesión de propuestas: cada propuesta posterior presupone que la anterior efectuó las
dos votaciones del art. 99.3 sin obtener la confianza. -/
def sucesionConforme (c : Criterios) : List Propuesta → Bool
  | [] => true
  | [_] => true
  | p :: q :: resto => decide (p.Fallida c) && sucesionConforme c (q :: resto)

/-- Proceso de investidura: la primera propuesta, las sucesivas y el desenlace del art. 99.5. -/
structure Proceso where
  /-- [CE 99.1] Primera propuesta: la que hace el Rey tras la consulta. -/
  primera : Propuesta
  /-- [CE 99.4] Propuestas sucesivas, en el orden en que se tramitan. -/
  sucesivas : List Propuesta := []
  /-- [CE 99.5] ¿Disolvió el Rey ambas Cámaras? -/
  disolucion : Bool := false
  /-- [CE 99.5] ¿Se convocaron nuevas elecciones? -/
  convocatoria : Bool := false
  /-- [CE 99.5] ¿Refrendó la convocatoria el Presidente del Congreso? -/
  refrendo : Bool := false
  deriving Repr

/-- Todas las propuestas del proceso, en orden. -/
def Proceso.propuestas (pr : Proceso) : List Propuesta := pr.primera :: pr.sucesivas

/-- [CE 99.4] La sucesión de propuestas es conforme si cada una se tramita «en la forma prevista en los
apartados anteriores» —es decir, es coherente con el art. 99.3— y ninguna de las sucesivas sigue a una
propuesta que no haya efectuado las dos votaciones sin obtener la confianza. -/
def Proceso.PropuestasSucesivas (pr : Proceso) (c : Criterios := {}) : Prop :=
  sucesionConforme c pr.propuestas = true ∧ ∀ p ∈ pr.propuestas, p.Coherente c

instance (pr : Proceso) (c : Criterios) : Decidable (pr.PropuestasSucesivas c) := by
  unfold Proceso.PropuestasSucesivas
  infer_instance

/-- Dos propuestas fallidas —cada una con sus dos votaciones— se suceden conforme al art. 99.4. -/
example :
    Proceso.PropuestasSucesivas
      { primera :=
          { candidato := 0
            primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
            segunda := [⟨0, .segunda, 2, { miembros := 350, aFavor := 160, enContra := 190 }⟩] }
        sucesivas :=
          [{ candidato := 1
             primera := ⟨1, .primera, 30, { miembros := 350, aFavor := 120, enContra := 230 }⟩
             segunda := [⟨1, .segunda, 32, { miembros := 350, aFavor := 130, enContra := 220 }⟩] }] } := by
  decide

/-- Si la primera propuesta obtuvo la confianza, no cabe tramitar una segunda: con 176 diputados a
favor ya hay investidura. -/
example :
    ¬ Proceso.PropuestasSucesivas
        { primera :=
            { candidato := 0
              primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 176, enContra := 174 }⟩ }
          sucesivas :=
            [{ candidato := 1
               primera := ⟨1, .primera, 30, { miembros := 350, aFavor := 120, enContra := 230 }⟩ }] } := by
  decide

/-- Con solo la primera votación no se pasa a las sucesivas: el art. 99.4 exige que se hayan efectuado
las dos votaciones del art. 99.3. -/
example :
    ¬ Proceso.PropuestasSucesivas
        { primera :=
            { candidato := 0
              primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩ }
          sucesivas :=
            [{ candidato := 1
               primera := ⟨1, .primera, 30, { miembros := 350, aFavor := 120, enContra := 230 }⟩ }] } := by
  decide

/-- [CE 99.5] `ConfianzaHasta p fin`: la propuesta obtuvo la confianza en una votación celebrada no
después del día `fin`. Se mira el día de la votación que la otorga —la primera o la segunda—, no el de
la primera votación de la propuesta. -/
def Propuesta.ConfianzaHasta (p : Propuesta) (fin : Dia) : Prop :=
  p.Coherente ∧
    ((p.primera.OtorgaConfianza ∧ p.primera.dia ≤ fin) ∨
      ∃ s ∈ p.segunda, s.OtorgaConfianza ∧ s.dia ≤ fin)

instance (p : Propuesta) (fin : Dia) : Decidable (p.ConfianzaHasta fin) := by
  unfold Propuesta.ConfianzaHasta
  infer_instance

/-- [CE 99.5] Transcurrido el plazo de dos meses contado «a partir de la primera votación de
investidura» sin que ningún candidato hubiera obtenido la confianza del Congreso, procede la disolución
de ambas Cámaras y la convocatoria de nuevas elecciones.
`diasDeDosMeses` es un parámetro con el cómputo en días de los dos meses, y `hoy` el instante en que se
aprecia que el plazo ha transcurrido: sin él no puede decirse que haya vencido.
Interpretación: una investidura posterior al vencimiento no impide la disolución, porque al vencer el
plazo ningún candidato había obtenido la confianza. -/
def Proceso.ProcedeDisolucion (pr : Proceso) (diasDeDosMeses : Nat) (hoy : Dia) : Prop :=
  pr.primera.primera.dia + diasDeDosMeses < hoy ∧
    ∀ p ∈ pr.propuestas, ¬ p.ConfianzaHasta (pr.primera.primera.dia + diasDeDosMeses)

instance (pr : Proceso) (ddm : Nat) (hoy : Dia) : Decidable (pr.ProcedeDisolucion ddm hoy) := by
  unfold Proceso.ProcedeDisolucion
  infer_instance

/-- [CE 99.5] Ejecución de la disolución: el Rey disuelve ambas Cámaras, convoca nuevas elecciones y la
convocatoria va refrendada por el Presidente del Congreso. -/
def Proceso.DisolucionConforme (pr : Proceso) : Prop :=
  pr.disolucion = true ∧ pr.convocatoria = true ∧ pr.refrendo = true

instance (pr : Proceso) : Decidable pr.DisolucionConforme :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- Proceso con una primera propuesta fallida en sus dos votaciones —días 0 y 2— y una segunda cuya
primera votación falla el día 59 y cuya segunda obtiene la confianza el día 61. -/
def procesoConConfianzaFueraDePlazo : Proceso :=
  { primera :=
      { candidato := 0
        primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
        segunda := [⟨0, .segunda, 2, { miembros := 350, aFavor := 160, enContra := 190 }⟩] }
    sucesivas :=
      [{ candidato := 1
         primera := ⟨1, .primera, 59, { miembros := 350, aFavor := 130, enContra := 220 }⟩
         segunda := [⟨1, .segunda, 61, { miembros := 350, aFavor := 180, enContra := 160 }⟩] }]
    disolucion := true
    convocatoria := true
    refrendo := true }

/-- Con dos meses contados como 60 días desde la primera votación de investidura (día 0), la confianza
del día 61 llega fuera de plazo: procede la disolución el día 62. -/
example : procesoConConfianzaFueraDePlazo.ProcedeDisolucion 60 62 := by
  decide

/-- La confianza del día 61 está dentro del plazo si el cómputo de los dos meses da 90 días: entonces
no procede la disolución. -/
example : ¬ procesoConConfianzaFueraDePlazo.ProcedeDisolucion 90 92 := by
  decide

/-- Sin que el plazo haya transcurrido no procede la disolución, aunque no haya habido investidura. -/
example : ¬ procesoConConfianzaFueraDePlazo.ProcedeDisolucion 60 60 := by
  decide

/-- La procedencia de la disolución y su ejecución conforme son cuestiones distintas: aquí procede,
pero falta el refrendo. -/
example :
    procesoConConfianzaFueraDePlazo.ProcedeDisolucion 60 62 ∧
      ¬ { procesoConConfianzaFueraDePlazo with refrendo := false }.DisolucionConforme := by
  decide

/-- [CE 99.5] Si una propuesta obtuvo la confianza dentro de los dos meses, no procede la disolución. -/
theorem con_investidura_en_plazo_no_procede_disolucion (pr : Proceso) (ddm : Nat) (hoy : Dia)
    (p : Propuesta) (hp : p ∈ pr.propuestas)
    (h : p.ConfianzaHasta (pr.primera.primera.dia + ddm)) : ¬ pr.ProcedeDisolucion ddm hoy :=
  fun hDis => hDis.2 p hp h

/-- [CE 99.5] La disolución por agotamiento del plazo exige que el plazo haya transcurrido y que
ninguna propuesta haya obtenido la confianza dentro de él. -/
theorem disolucion_exige_plazo_vencido_y_sin_investidura (pr : Proceso) (ddm : Nat) (hoy : Dia)
    (h : pr.ProcedeDisolucion ddm hoy) :
    pr.primera.primera.dia + ddm < hoy ∧
      ∀ p ∈ pr.propuestas, ¬ p.ConfianzaHasta (pr.primera.primera.dia + ddm) := h

/-- [CE 99.5] Sin el refrendo del Presidente del Congreso la disolución no es conforme. -/
theorem sin_refrendo_no_hay_disolucion (pr : Proceso) (h : pr.refrendo = false) :
    ¬ pr.DisolucionConforme := by
  rintro ⟨_, _, hr⟩
  rw [h] at hr
  exact Bool.noConfusion hr

/-! ## Art. 100: nombramiento y separación de los demás miembros -/

/-- [CE 100] Acto del Rey sobre el cargo de un miembro del Gobierno. -/
inductive ActoSobreElCargo where
  /-- Nombramiento. -/
  | nombramiento
  /-- Separación. -/
  | separacion
  deriving Repr, DecidableEq

/-- [CE 100] Los miembros del Gobierno son nombrados y separados por el Rey. -/
def QuienNombraYSepara (_ : MiembroGobierno) (_ : ActoSobreElCargo) : Organo := .rey

/-- [CE 100] El nombramiento y la separación de los miembros del Gobierno corresponden al Rey. -/
theorem el_rey_nombra_y_separa (m : MiembroGobierno) (a : ActoSobreElCargo) :
    QuienNombraYSepara m a = .rey := rfl

/-- [CE 100] El nombramiento y la separación de los miembros distintos del Presidente se hacen «a
propuesta de su Presidente». Al Presidente no lo nombra ni lo separa así el Rey: lo nombra tras la
investidura ([CE 99.3]) y cesa por las causas del art. 101.1. -/
def RequierePropuestaDelPresidente : MiembroGobierno → ActoSobreElCargo → Prop
  | .presidente, _ => False
  | _, _ => True

instance (m : MiembroGobierno) (a : ActoSobreElCargo) :
    Decidable (RequierePropuestaDelPresidente m a) := by
  cases m <;> cases a <;> simp only [RequierePropuestaDelPresidente] <;> infer_instance

example : RequierePropuestaDelPresidente .ministro .nombramiento := by decide
example : RequierePropuestaDelPresidente .ministro .separacion := by decide
example : ¬ RequierePropuestaDelPresidente .presidente .separacion := by decide

/-! ## Art. 101: cese del Gobierno -/

/-- [CE 101.1] Sucesos que pueden afectar al Gobierno. -/
inductive Suceso where
  /-- Celebración de elecciones generales. -/
  | eleccionesGenerales
  /-- Pérdida de la confianza parlamentaria: cuestión de confianza negada o moción de censura
  adoptada. -- ENLACE: CE arts. 112-114 (TituloV.lean) -/
  | perdidaDeConfianza
  | dimisionDelPresidente
  | fallecimientoDelPresidente
  /-- Disolución de las Cámaras ([CE 115]). -/
  | disolucionDeLasCamaras
  /-- Separación de un miembro distinto del Presidente ([CE 100]). -/
  | separacionDeUnMiembro
  deriving Repr, DecidableEq

/-- [CE 101.1] ¿Hace cesar al Gobierno este suceso? El Gobierno cesa tras la celebración de elecciones
generales, en los casos de pérdida de la confianza parlamentaria previstos en la Constitución, o por
dimisión o fallecimiento de su Presidente.
Interpretación: la enumeración es taxativa, de modo que la disolución de las Cámaras ([CE 115]) no
hace cesar al Gobierno, que continúa en funciones ([CE 101.2]), ni el cese de un miembro distinto del
Presidente hace cesar al Gobierno entero. -/
def Suceso.ProvocaCese : Suceso → Bool
  | .eleccionesGenerales | .perdidaDeConfianza | .dimisionDelPresidente
  | .fallecimientoDelPresidente => true
  | _ => false

/-- [CE 101.1] El suceso hace cesar al Gobierno. -/
def Suceso.Cesa (s : Suceso) : Prop := s.ProvocaCese = true

instance (s : Suceso) : Decidable s.Cesa := inferInstanceAs (Decidable (_ = true))

example : Suceso.Cesa .fallecimientoDelPresidente := by decide
example : Suceso.Cesa .eleccionesGenerales := by decide
example : ¬ Suceso.Cesa .disolucionDeLasCamaras := by decide
example : ¬ Suceso.Cesa .separacionDeUnMiembro := by decide

/-- Situación del Gobierno. -/
inductive SituacionGobierno where
  /-- Gobierno con la confianza vigente. -/
  | enPleno
  /-- Gobierno cesante, que continúa en funciones. -/
  | enFunciones
  deriving Repr, DecidableEq

/-- [CE 101.2] El Gobierno cesante continúa en funciones hasta la toma de posesión del nuevo Gobierno:
el modelo no tiene ninguna situación sin Gobierno, de modo que el cese se cuenta desde el suceso que lo
provoca ([CE 101.1]) y solo dura hasta la toma de posesión. -/
def situacionDelGobierno (s : Suceso) (nuevoEnPosesion : Bool) : SituacionGobierno :=
  if s.ProvocaCese && !nuevoEnPosesion then .enFunciones else .enPleno

/-- Cesa el Gobierno y el nuevo no ha tomado posesión: sigue en funciones. -/
example : situacionDelGobierno .dimisionDelPresidente false = .enFunciones := by decide
/-- Toma de posesión del nuevo Gobierno: el cesante deja de estar en funciones. -/
example : situacionDelGobierno .dimisionDelPresidente true = .enPleno := by decide
/-- La disolución de las Cámaras no es un suceso del art. 101.1: el Gobierno no queda en funciones. -/
example : situacionDelGobierno .disolucionDeLasCamaras false = .enPleno := by decide

/-- [CE 101.2] Entre el cese y la toma de posesión del nuevo Gobierno, el cesante está en funciones. -/
theorem cesante_sigue_en_funciones (s : Suceso) (h : s.ProvocaCese = true)
    (hn : nuevoEnPosesion = false) : situacionDelGobierno s nuevoEnPosesion = .enFunciones := by
  simp [situacionDelGobierno, h, hn]

/-! ## Art. 102: responsabilidad criminal de los miembros del Gobierno -/

/-- [CE 102.1] Sala del Tribunal Supremo competente para el enjuiciamiento. -/
inductive Sala where
  | penal
  | otra
  deriving Repr, DecidableEq

/-- [CE 102.1] La responsabilidad criminal del Presidente y de los demás miembros del Gobierno se exige
ante la Sala de lo Penal del Tribunal Supremo.
Interpretación: la función devuelve el mismo tribunal para todos los miembros; es una comprobación de
consistencia de que el precepto no distingue entre el Presidente y los demás, no una regla que decida
un caso. -/
def TribunalCompetente (_ : MiembroGobierno) : Organo × Sala := (.tribunalSupremo, .penal)

/-- [CE 102.1] Para todos los miembros del Gobierno es competente la Sala de lo Penal. -/
theorem sala_de_lo_penal (m : MiembroGobierno) : (TribunalCompetente m).2 = .penal := rfl

example : (TribunalCompetente .presidente).1 = .tribunalSupremo := by decide
example : (TribunalCompetente .ministro).2 ≠ .otra := by decide

/-- [CE 102.2] Delitos mencionados en el apartado 2. -/
inductive Delito where
  /-- Traición. -/
  | traicion
  /-- Cualquier delito contra la seguridad del Estado. -/
  | contraLaSeguridadDelEstado
  /-- Cualquier otro delito. -/
  | otro
  deriving Repr, DecidableEq

/-- Acusación contra un miembro del Gobierno. -/
structure Acusacion where
  delito : Delito
  /-- ¿El delito se cometió en el ejercicio de sus funciones? -/
  enEjercicioDeFunciones : Bool
  /-- Diputados que plantean la iniciativa. -/
  iniciativa : Nat
  /-- Votación de aprobación por el Congreso; sus `miembros` son los del Congreso. -/
  votacion : Votacion
  deriving Repr

/-- [CE 102.2] ¿Es la acusación por uno de los delitos del apartado: traición o cualquier delito
contra la seguridad del Estado? -/
def Delito.EsDeLosDelApartado2 : Delito → Prop
  | .traicion | .contraLaSeguridadDelEstado => True
  | .otro => False

instance : DecidablePred Delito.EsDeLosDelApartado2 := fun d => by
  cases d <;> simp only [Delito.EsDeLosDelApartado2] <;> infer_instance

/-- [CE 102.2] ¿Exige el apartado que el delito se haya cometido «en el ejercicio de sus funciones»?
El inciso puede leerse como referido a los dos delitos o solo al delito contra la seguridad del Estado:
es el criterio `elIncisoAlcanzaTambienALaTraicion`. -/
def Delito.ExigeEjercicioDeFunciones (c : Criterios) : Delito → Bool
  | .traicion => c.elIncisoAlcanzaTambienALaTraicion
  | .contraLaSeguridadDelEstado => true
  | .otro => false

/-- [CE 102.2] La acusación por traición o por cualquier delito contra la seguridad del Estado exige el
requisito especial del apartado cuando concurre el supuesto que fija el criterio sobre el alcance de
«en el ejercicio de sus funciones». -/
def Acusacion.RequiereRequisitoEspecial (c : Criterios) (a : Acusacion) : Prop :=
  a.delito.EsDeLosDelApartado2 ∧
    (a.delito.ExigeEjercicioDeFunciones c = false ∨ a.enEjercicioDeFunciones = true)

instance (c : Criterios) (a : Acusacion) : Decidable (a.RequiereRequisitoEspecial c) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 102.2] Cuando concurre el requisito especial, la acusación solo puede plantearse por iniciativa
de la cuarta parte de los miembros del Congreso y con la aprobación de la mayoría absoluta del mismo. La
cuarta parte se cuenta sobre los miembros de derecho del Congreso, que son los de la votación.
Interpretación: el precepto regula solo ese supuesto y no dice cómo se plantea la acusación en los
demás; el modelo no impone ahí ningún requisito y no afirma que baste la iniciativa de un diputado. -/
def Acusacion.Procedente (c : Criterios) (a : Acusacion) : Prop :=
  a.RequiereRequisitoEspecial c →
    4 * a.iniciativa ≥ a.votacion.miembros ∧ Mayoria.absoluta.Alcanza a.votacion

instance (c : Criterios) (a : Acusacion) : Decidable (a.Procedente c) :=
  inferInstanceAs (Decidable (_ → _))

/-- Con 350 diputados, 88 firmantes —más de la cuarta parte— y mayoría absoluta: procede. -/
example :
    Acusacion.Procedente {}
      { delito := .traicion, enEjercicioDeFunciones := true, iniciativa := 88
        votacion := { miembros := 350, aFavor := 176, enContra := 174 } } := by
  decide

/-- Con 87 firmantes no se alcanza la cuarta parte de 350: no procede la acusación por traición. -/
example :
    ¬ Acusacion.Procedente {}
        { delito := .traicion, enEjercicioDeFunciones := true, iniciativa := 87
          votacion := { miembros := 350, aFavor := 300, enContra := 50 } } := by
  decide

/-- Con la cuarta parte de los diputados pero sin mayoría absoluta del Congreso: no procede. -/
example :
    ¬ Acusacion.Procedente {}
        { delito := .contraLaSeguridadDelEstado, enEjercicioDeFunciones := true, iniciativa := 200
          votacion := { miembros := 350, aFavor := 175, enContra := 175 } } := by
  decide

/-- Con la cuarta parte de los diputados y mayoría simple, pero no absoluta, la acusación tampoco
procede. -/
example :
    ¬ Acusacion.Procedente {}
        { delito := .traicion, enEjercicioDeFunciones := true, iniciativa := 100
          votacion := { miembros := 350, aFavor := 160, enContra := 100 } } := by
  decide

/-- Con la lectura adoptada, una acusación por traición cometida fuera del ejercicio de las funciones no
queda sujeta al requisito especial del art. 102.2. -/
example :
    ¬ Acusacion.RequiereRequisitoEspecial {}
        { delito := .traicion, enEjercicioDeFunciones := false, iniciativa := 1
          votacion := { miembros := 350, aFavor := 200, enContra := 150 } } := by
  decide

/-- Con la otra lectura del inciso, esa misma acusación sí queda sujeta al requisito especial: la
elección no es indiferente. -/
example :
    Acusacion.RequiereRequisitoEspecial { elIncisoAlcanzaTambienALaTraicion := false }
      { delito := .traicion, enEjercicioDeFunciones := false, iniciativa := 1
        votacion := { miembros := 350, aFavor := 200, enContra := 150 } } := by
  decide

/-- [CE 102.2] Sin la cuarta parte de los diputados, la acusación por traición no procede aunque el
Congreso la aprobase por unanimidad. -/
theorem sin_cuarta_parte_no_procede (c : Criterios) (a : Acusacion)
    (he : a.RequiereRequisitoEspecial c) (hi : 4 * a.iniciativa < a.votacion.miembros) :
    ¬ a.Procedente c := by
  intro hProc
  have h := (hProc he).1
  omega

/-- [CE 102.2] Sin mayoría absoluta del Congreso no procede la acusación por traición, aunque la pidan
todos los diputados. -/
theorem sin_absoluta_no_procede (c : Criterios) (a : Acusacion)
    (he : a.RequiereRequisitoEspecial c) (hv : ¬ Mayoria.absoluta.Alcanza a.votacion) :
    ¬ a.Procedente c := by
  intro hProc
  exact hv (hProc he).2

/-- [CE 102.3] Sujetos a los que alcanza el artículo: los miembros del Gobierno enjuiciados por los
delitos de los apartados anteriores. -/
inductive SujetoGracia where
  /-- Miembro del Gobierno en el supuesto del artículo. -/
  | miembroDelGobierno
  deriving Repr, DecidableEq

/-- [CE 102.3] La prerrogativa real de gracia no se aplica a ninguno de los supuestos del artículo. El
precepto no dice nada de los demás supuestos, de modo que el modelo no afirma que la gracia proceda
fuera de él: solo formaliza la exclusión. -/
def AdmiteGracia (_ : SujetoGracia) : Prop := False

instance (s : SujetoGracia) : Decidable (AdmiteGracia s) := inferInstanceAs (Decidable False)

example : ¬ AdmiteGracia .miembroDelGobierno := by decide

/-! ## Art. 103: la Administración Pública -/

/-- [CE 103.1] Principios a los que se ajusta la actuación de la Administración Pública. -/
inductive PrincipioAdministracion where
  | eficacia
  | jerarquia
  | descentralizacion
  | desconcentracion
  | coordinacion
  deriving Repr, DecidableEq

/-- Actuación de la Administración Pública. -/
structure ActoAdministrativo where
  /-- ¿Se ajusta plenamente a la ley y al Derecho? -/
  sometidoALaLey : Bool
  /-- [CE 106.1] ¿Persigue los fines que justifican la potestad que ejerce? -/
  conformeALosFines : Bool := true
  deriving Repr, DecidableEq

/-- [CE 103.1] La Administración actúa «con sometimiento pleno a la ley y al Derecho»: no puede
actuar al margen de la ley.
Interpretación: el servicio objetivo a los intereses generales y el catálogo de principios
(`PrincipioAdministracion`) son mandatos de actuación sin supuesto de hecho; la regla comprobable del
apartado es el sometimiento pleno, que se modela como condición de validez del acto. -/
def ActoAdministrativo.Conforme (a : ActoAdministrativo) : Prop := a.sometidoALaLey = true

instance (a : ActoAdministrativo) : Decidable a.Conforme :=
  inferInstanceAs (Decidable (_ = true))

example : ActoAdministrativo.Conforme ⟨true, true⟩ := by decide
example : ¬ ActoAdministrativo.Conforme ⟨false, true⟩ := by decide

/-- [CE 103.2] Creación, régimen y coordinación de un órgano de la Administración del Estado. -/
structure CreacionOrgano where
  /-- Norma que crea, rige o coordina el órgano. -/
  norma : TipoNorma
  /-- ¿Se ajusta a la ley? -/
  conformeALaLey : Bool
  deriving Repr, DecidableEq

/-- [CE 103.2] Los órganos de la Administración del Estado son creados, regidos y coordinados «de
acuerdo con la ley».
Interpretación: el precepto no reserva esa creación a una norma con rango de ley ni prohíbe el
reglamento; lo que exige es que la norma que crea, rige o coordina el órgano se ajuste a la ley. -/
def CreacionOrgano.Conforme (c : CreacionOrgano) : Prop := c.conformeALaLey = true

instance (c : CreacionOrgano) : Decidable c.Conforme := inferInstanceAs (Decidable (_ = true))

example : CreacionOrgano.Conforme ⟨.leyOrganica, true⟩ := by decide
example : CreacionOrgano.Conforme ⟨.reglamento, true⟩ := by decide
example : ¬ CreacionOrgano.Conforme ⟨.leyOrganica, false⟩ := by decide

/-- [CE 103.2] Un órgano creado al margen de la ley no cumple el precepto, aunque lo cree una norma con
rango de ley. -/
theorem un_organo_al_margen_de_la_ley_no_es_conforme (c : CreacionOrgano)
    (h : c.conformeALaLey = false) : ¬ c.Conforme := by
  simp [CreacionOrgano.Conforme, h]

/-- [CE 103.3] Acceso a la función pública. -/
structure AccesoFuncionPublica where
  /-- ¿Se acredita el mérito? -/
  merito : Bool
  /-- ¿Se acredita la capacidad? -/
  capacidad : Bool
  deriving Repr, DecidableEq

/-- [CE 103.3] El acceso a la función pública se produce de acuerdo con los principios de mérito y
capacidad. -/
def AccesoFuncionPublica.Conforme (a : AccesoFuncionPublica) : Prop :=
  a.merito = true ∧ a.capacidad = true

instance (a : AccesoFuncionPublica) : Decidable a.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : AccesoFuncionPublica.Conforme ⟨true, true⟩ := by decide
example : ¬ AccesoFuncionPublica.Conforme ⟨true, false⟩ := by decide

/-- [CE 103.3] Materias que la ley debe regular sobre la función pública. -/
inductive MateriaEstatutoFuncionarios where
  /-- El estatuto de los funcionarios públicos. -/
  | estatutoDeLosFuncionarios
  /-- El acceso a la función pública conforme a los principios de mérito y capacidad. -/
  | accesoALaFuncionPublica
  /-- Las peculiaridades del ejercicio de su derecho a sindicación. -/
  | peculiaridadesDelDerechoDeSindicacion
  /-- El sistema de incompatibilidades. -/
  | sistemaDeIncompatibilidades
  /-- Las garantías para la imparcialidad en el ejercicio de sus funciones. -/
  | garantiasDeImparcialidad
  deriving Repr, DecidableEq

/-- [CE 103.3] «La ley regulará»: las cinco materias del apartado están reservadas a la ley, de modo que
un reglamento no basta.
Interpretación: el precepto dice «la ley» sin calificarla de orgánica; la reserva se satisface con ley
ordinaria o con ley orgánica, y el modelo no excluye ninguna de las dos. -/
def MateriaEstatutoFuncionarios.ReservadaALaLey (_ : MateriaEstatutoFuncionarios) (t : TipoNorma) :
    Prop := t.rangoDeLey = true

instance (m : MateriaEstatutoFuncionarios) (t : TipoNorma) : Decidable (m.ReservadaALaLey t) :=
  inferInstanceAs (Decidable (_ = true))

example : MateriaEstatutoFuncionarios.estatutoDeLosFuncionarios.ReservadaALaLey .leyOrdinaria := by
  decide
example : MateriaEstatutoFuncionarios.peculiaridadesDelDerechoDeSindicacion.ReservadaALaLey
    .leyOrganica := by
  decide
example : ¬ MateriaEstatutoFuncionarios.garantiasDeImparcialidad.ReservadaALaLey .reglamento := by
  decide

/-- [CE 103.3] Tampoco un reglamento puede regular las peculiaridades del ejercicio del derecho de
sindicación de los funcionarios: la materia está reservada a la ley. -/
theorem la_sindicacion_de_los_funcionarios_se_regula_por_ley :
    ¬ MateriaEstatutoFuncionarios.peculiaridadesDelDerechoDeSindicacion.ReservadaALaLey
        .reglamento := by
  decide

/-! ## Art. 104: Fuerzas y Cuerpos de seguridad -/

/-- [CE 104.1] Las Fuerzas y Cuerpos de seguridad están bajo la dependencia del Gobierno.
Interpretación: su misión —proteger el libre ejercicio de los derechos y libertades y garantizar la
seguridad ciudadana— es un mandato sin supuesto de hecho y no genera, por sí sola, una regla
comprobable; se recoge en este docstring y la regla del apartado es la dependencia. -/
def DependenciaFuerzasSeguridad : Organo := .gobierno

example : DependenciaFuerzasSeguridad = .gobierno := by decide
example : DependenciaFuerzasSeguridad ≠ .camara .congreso := by decide

/-- [CE 104.2] Una ley orgánica determina las funciones, los principios básicos de actuación y los
estatutos de las Fuerzas y Cuerpos de seguridad. -/
def ReservaFuerzasSeguridad (t : TipoNorma) : Prop := t.rangoDeLey = true ∧ t = .leyOrganica

instance (t : TipoNorma) : Decidable (ReservaFuerzasSeguridad t) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ReservaFuerzasSeguridad .leyOrganica := by decide
example : ¬ ReservaFuerzasSeguridad .leyOrdinaria := by decide
example : ¬ ReservaFuerzasSeguridad .reglamento := by decide

/-- [CE 104.2] La ley ordinaria no basta para determinar las funciones y los estatutos de las Fuerzas y
Cuerpos de seguridad: hace falta ley orgánica. -/
theorem las_fuerzas_de_seguridad_se_regulan_por_ley_organica :
    ¬ ReservaFuerzasSeguridad .leyOrdinaria := by
  decide

/-! ## Art. 105: audiencia, archivos y procedimiento administrativo -/

/-- [CE 105] Materias que la ley debe regular. -/
inductive MateriaProcedimiento where
  /-- Audiencia de los ciudadanos en la elaboración de las disposiciones administrativas. -/
  | audienciaDeLosCiudadanos
  /-- Acceso de los ciudadanos a los archivos y registros administrativos. -/
  | accesoAArchivosYRegistros
  /-- Procedimiento de producción de los actos administrativos. -/
  | procedimientoDeLosActos
  deriving Repr, DecidableEq

/-- [CE 105] «La ley regulará»: las tres materias están reservadas a la ley, de modo que un reglamento
no basta.
Interpretación: el precepto no distingue entre ley ordinaria y orgánica, y `rangoDeLey` incluye también
el decreto-ley; el modelo no decide si la reserva del art. 105 admite decreto-ley, porque el texto no lo
dice. -/
def MateriaProcedimiento.ReservadaALaLey (_ : MateriaProcedimiento) (t : TipoNorma) : Prop :=
  t.rangoDeLey = true

instance (m : MateriaProcedimiento) (t : TipoNorma) : Decidable (m.ReservadaALaLey t) :=
  inferInstanceAs (Decidable (_ = true))

example : MateriaProcedimiento.audienciaDeLosCiudadanos.ReservadaALaLey .leyOrdinaria := by decide
example : ¬ MateriaProcedimiento.procedimientoDeLosActos.ReservadaALaLey .reglamento := by decide

/-- [CE 105.b] Motivos que excluyen el acceso a los archivos y registros administrativos. -/
inductive MotivoExclusion where
  /-- La seguridad y defensa del Estado. -/
  | seguridadYDefensaDelEstado
  /-- La averiguación de los delitos. -/
  | averiguacionDeLosDelitos
  /-- La intimidad de las personas. -/
  | intimidadDeLasPersonas
  deriving Repr, DecidableEq

/-- [CE 105.b] Solicitud de acceso a los archivos y registros administrativos. -/
structure SolicitudAcceso where
  motivos : List MotivoExclusion := []
  deriving Repr, DecidableEq

/-- [CE 105.b] El acceso procede salvo en lo que afecte a la seguridad y defensa del Estado, a la
averiguación de los delitos o a la intimidad de las personas. -/
def SolicitudAcceso.Procede (s : SolicitudAcceso) : Prop := s.motivos = []

instance (s : SolicitudAcceso) : Decidable s.Procede :=
  inferInstanceAs (Decidable (_ = _))

example : SolicitudAcceso.Procede ⟨[]⟩ := by decide
example : ¬ SolicitudAcceso.Procede ⟨[.intimidadDeLasPersonas]⟩ := by decide
example : ¬ SolicitudAcceso.Procede ⟨[.seguridadYDefensaDelEstado]⟩ := by decide

/-- [CE 105.b] Cualquier motivo de exclusión impide el acceso a los archivos y registros. -/
theorem motivo_excluye_el_acceso (s : SolicitudAcceso) (m : MotivoExclusion)
    (hm : m ∈ s.motivos) : ¬ s.Procede := by
  intro h
  simp only [SolicitudAcceso.Procede] at h
  rw [h] at hm
  simp at hm

/-! ## Art. 106: control judicial e indemnización -/

/-- [CE 106.1] Los Tribunales controlan la potestad reglamentaria y la legalidad de la actuación
administrativa, así como el sometimiento de ésta a los fines que la justifican: es controlable la
actuación ilegal y la que persigue fines distintos de los que justifican la potestad (desviación de
poder).
Interpretación: el precepto atribuye el control, no fija la consecuencia —nulidad, anulabilidad—, que
queda a la ley. -/
def ActoAdministrativo.Controlable (a : ActoAdministrativo) : Prop :=
  a.sometidoALaLey = false ∨ a.conformeALosFines = false

instance (a : ActoAdministrativo) : Decidable a.Controlable :=
  inferInstanceAs (Decidable (_ ∨ _))

example : ActoAdministrativo.Controlable ⟨false, true⟩ := by decide
example : ActoAdministrativo.Controlable ⟨true, false⟩ := by decide
example : ¬ ActoAdministrativo.Controlable ⟨true, true⟩ := by decide

/-- [CE 106.1] La actuación ilegal está sometida al control de los Tribunales. -/
theorem la_ilegalidad_es_controlable (a : ActoAdministrativo) (h : a.sometidoALaLey = false) :
    a.Controlable := Or.inl h

/-- [CE 106.1] La actuación que se desvía de los fines que justifican la potestad también está
sometida al control de los Tribunales, aunque sea formalmente legal. -/
theorem la_desviacion_de_poder_es_controlable (a : ActoAdministrativo)
    (h : a.conformeALosFines = false) : a.Controlable := Or.inr h

/-- [CE 103.1] [CE 106.1] Una actuación sometida a la ley y a los fines no es controlable por
ilegalidad ni por desviación de poder. -/
theorem actuacion_conforme_a_la_ley_y_a_los_fines_no_es_controlable (a : ActoAdministrativo)
    (h : a.Conforme) (hf : a.conformeALosFines = true) : ¬ a.Controlable := by
  rintro (h1 | h2)
  · rw [h] at h1
    exact Bool.noConfusion h1
  · rw [hf] at h2
    exact Bool.noConfusion h2

/-- [CE 106.2] Lesión sufrida por un particular en sus bienes o derechos. -/
structure Lesion where
  /-- ¿Es consecuencia del funcionamiento de los servicios públicos? -/
  consecuenciaDeLosServiciosPublicos : Bool
  /-- ¿Media fuerza mayor? -/
  fuerzaMayor : Bool
  deriving Repr, DecidableEq

/-- [CE 106.2] Hay derecho a indemnización por toda lesión en cualesquiera bienes y derechos que sea
consecuencia del funcionamiento de los servicios públicos, salvo en los casos de fuerza mayor.
Interpretación: la ley fija «los términos» del derecho; aquí se formaliza el supuesto de hecho que
determina la Constitución y no esos términos. -/
def Lesion.Indemnizable (l : Lesion) : Prop :=
  l.consecuenciaDeLosServiciosPublicos = true ∧ l.fuerzaMayor = false

instance (l : Lesion) : Decidable l.Indemnizable :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Lesion.Indemnizable ⟨true, false⟩ := by decide
example : ¬ Lesion.Indemnizable ⟨true, true⟩ := by decide
example : ¬ Lesion.Indemnizable ⟨false, false⟩ := by decide

/-- [CE 106.2] La fuerza mayor excluye el derecho a la indemnización. -/
theorem fuerza_mayor_excluye (l : Lesion) (h : l.fuerzaMayor = true) : ¬ l.Indemnizable := by
  simp [Lesion.Indemnizable, h]

/-- [CE 106.2] Sin relación con el funcionamiento de los servicios públicos no hay derecho a la
indemnización. -/
theorem sin_servicio_publico_no_hay_derecho (l : Lesion)
    (h : l.consecuenciaDeLosServiciosPublicos = false) : ¬ l.Indemnizable := by
  simp [Lesion.Indemnizable, h]

/-! ## Art. 107: el Consejo de Estado -/

/-- [CE 107] El Consejo de Estado es el supremo órgano consultivo del Gobierno. -/
def SupremoOrganoConsultivo : Organo := .consejoEstado

theorem el_consejo_de_estado_es_el_consultivo : SupremoOrganoConsultivo = .consejoEstado := rfl

example : SupremoOrganoConsultivo = .consejoEstado := by decide
example : SupremoOrganoConsultivo ≠ .tribunalSupremo := by decide

/-- [CE 107] Una ley orgánica regula la composición y la competencia del Consejo de Estado. -/
def ReservaConsejoDeEstado (t : TipoNorma) : Prop := ReservaOrganica t

instance (t : TipoNorma) : Decidable (ReservaConsejoDeEstado t) :=
  inferInstanceAs (Decidable (ReservaOrganica t))

example : ReservaConsejoDeEstado .leyOrganica := by decide
example : ¬ ReservaConsejoDeEstado .leyOrdinaria := by decide

/-- [CE 107] La composición y la competencia del Consejo de Estado no pueden regularse por ley
ordinaria: el precepto exige ley orgánica. -/
theorem el_consejo_de_estado_se_regula_por_ley_organica :
    ¬ ReservaConsejoDeEstado .leyOrdinaria := by
  decide

/-! ## Propuestas para el núcleo

Atendidas:
* `ReservaOrganica` vive en `Nucleo/Fuentes.lean`, con `Materia`, `MateriaOrganica` y
  `EsLeyEstatal`.
* `AlMenosDias` (plazo mínimo de los arts. 99.3 y 102.2) está en `Nucleo/Tiempo.lean`.

Pendientes:
* `Candidato`, `VotacionInvestidura`, `Propuesta` y `Proceso`: el procedimiento de investidura del
  art. 99 lo reutilizan los arts. 114.1 y 114.2 (Título V) y el 115.3 (art. 99.5), y exige mover a la
  vez los tipos del Título V (`Mocion`, `Fase`, `Paso`), que no se han tocado.
* El cómputo de plazos en meses o años en días aparece aquí (art. 99.5) con el parámetro
  `diasDeDosMeses`: una estructura común cambiaría el enunciado de los teoremas que lo reciben.
-/
end LeyEspanola.CE.TituloIV
