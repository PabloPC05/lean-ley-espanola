import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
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
* el nombramiento de los demás miembros del Gobierno ([CE 100]) y el cese del Gobierno ([CE 101.1])
  con su continuidad en funciones ([CE 101.2]);
* la responsabilidad criminal de los miembros del Gobierno ([CE 102.1]), el requisito especial de
  acusación ([CE 102.2]) y la exclusión de la prerrogativa de gracia ([CE 102.3]);
* la Administración Pública: principios y sometimiento ([CE 103.1]), creación de sus órganos
  ([CE 103.2]), acceso a la función pública ([CE 103.3]), Fuerzas y Cuerpos de seguridad
  ([CE 104.1], [CE 104.2]), reserva de ley del art. 105 y límites del acceso a archivos ([CE 105]),
  control judicial ([CE 106.1]) e indemnización por lesión ([CE 106.2]);
* el Consejo de Estado ([CE 107]).

No formalizado:
* ninguno de los apartados del título: todos contienen, al menos, una regla de atribución, de
  mayoría o de plazo que se puede comprobar. Los enunciados sin supuesto de hecho (el servicio
  objetivo a los intereses generales del art. 103.1, la misión de las Fuerzas y Cuerpos de
  seguridad del art. 104.1) quedan explicados en el docstring de la declaración que los recoge.

Simplificaciones:
* El tiempo se cuenta en días (`Dia`); «cuarenta y ocho horas» son dos días y los dos meses del
  art. 99.5 se guardan como un día de vencimiento (`Proceso.finPlazo`), porque su conversión depende
  del calendario.
* Candidatos y diputados se identifican con números.
* Las remisiones a leyes de desarrollo se dejan como parámetro (campos `Bool` o `TipoNorma`): la
  Constitución fija la reserva, no el contenido.
-/

namespace LeyEspanola.CE.TituloIV

open LeyEspanola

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
Interpretación: el «de acuerdo con» se modela como condición de validez de la actuación. -/
def Actuacion.Valida (a : Actuacion) : Prop := a.conformeADerecho = true

instance (a : Actuacion) : Decidable a.Valida := inferInstanceAs (Decidable (_ = true))

example : Actuacion.Valida ⟨true⟩ := by decide
example : ¬ Actuacion.Valida ⟨false⟩ := by decide

/-- [CE 97] [CE 106.1] Una actuación que no se ajusta a la ley es nula y controlable por los
Tribunales. -/
theorem actuacion_ilegal_no_valida (a : Actuacion) (h : a.conformeADerecho = false) :
    ¬ a.Valida := by
  simp [Actuacion.Valida, h]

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
ningún Ministro no es el del art. 98.1. -/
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
responsabilidad directa de éstos en su gestión»: el Presidente puede dar directrices, pero no
sustituir al miembro titular en su gestión.
Interpretación: «sin perjuicio» se modela como límite a la coordinación. -/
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

/-- [CE 98.4] El estatuto y las incompatibilidades de los miembros del Gobierno se regulan por ley.
Interpretación: el artículo dice «la ley» sin calificarla de orgánica, de modo que la reserva es de
ley ordinaria. -/
def NormaEstatutoMiembros : TipoNorma := .leyOrdinaria

example : NormaEstatutoMiembros = .leyOrdinaria := by decide
example : NormaEstatutoMiembros ≠ .leyOrganica := by decide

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
Interpretación: se cuenta en días, de modo que cuarenta y ocho horas son dos días. -/
def Propuesta.SegundaConforme (p : Propuesta) : Prop :=
  ∀ s ∈ p.segunda,
    s.candidato = p.candidato ∧ s.orden = .segunda ∧ s.dia = p.primera.dia + 2 ∧
      ¬ Mayoria.absoluta.Alcanza p.primera.votos

instance (p : Propuesta) : Decidable p.SegundaConforme := by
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

/-- [CE 99.3] Propuesta coherente: la primera votación es la primera de la propuesta, hay como mucho
una segunda votación y esa segunda cumple el art. 99.3. -/
def Propuesta.Coherente (p : Propuesta) : Prop :=
  p.primera.orden = .primera ∧ p.segunda.length ≤ 1 ∧ p.SegundaConforme

instance (p : Propuesta) : Decidable p.Coherente :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- Una propuesta con una sola segunda votación, dos días después y tras fallar la primera: coherente.
-/
example :
    Propuesta.Coherente
      { candidato := 0
        primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
        segunda := [⟨0, .segunda, 2, { miembros := 350, aFavor := 180, enContra := 160 }⟩] } := by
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
theorem segunda_solo_tras_fallar_la_primera (p : Propuesta) (hc : p.Coherente)
    (h : ∃ s ∈ p.segunda, s.OtorgaConfianza) : ¬ Mayoria.absoluta.Alcanza p.primera.votos := by
  obtain ⟨s, hs, _⟩ := h
  exact (hc.2.2 s hs).2.2.2

/-- [CE 99.3] La confianza se otorga por mayoría absoluta en la primera votación o, fallida esta,
por mayoría simple en la segunda. -/
def Propuesta.ObtuvoConfianza (p : Propuesta) : Prop :=
  p.primera.OtorgaConfianza ∨ ∃ s ∈ p.segunda, s.OtorgaConfianza

instance (p : Propuesta) : Decidable p.ObtuvoConfianza := by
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

/-- Efecto de la confianza otorgada al candidato ([CE 99.3]). -/
inductive EfectoConfianza where
  /-- El Rey nombra Presidente al candidato. -/
  | nombradoPresidente (c : Candidato)
  /-- Sin confianza: se tramitan sucesivas propuestas ([CE 99.4]). -/
  | sucesivasPropuestas
  deriving Repr, DecidableEq

/-- [CE 99.3] [CE 99.4] Otorgada la confianza, el Rey nombra Presidente al candidato; si no se
otorga, se tramitan sucesivas propuestas. -/
def EfectoConfianza.De (p : Propuesta) : EfectoConfianza :=
  if p.ObtuvoConfianza then .nombradoPresidente p.candidato else .sucesivasPropuestas

/-- [CE 99.3] Una propuesta que obtiene la confianza hace Presidente a su candidato. -/
theorem confianza_hace_presidente (p : Propuesta) (h : p.ObtuvoConfianza) :
    EfectoConfianza.De p = .nombradoPresidente p.candidato := by
  simp [EfectoConfianza.De, h]

/-- [CE 99.3] [CE 99.4] Una propuesta que no obtiene la confianza no nombra a nadie: se abre paso a
las sucesivas propuestas. -/
theorem sin_confianza_sucesivas (p : Propuesta) (h : ¬ p.ObtuvoConfianza) :
    EfectoConfianza.De p = .sucesivasPropuestas := by
  simp [EfectoConfianza.De, h]

/-- [CE 99.4] Sucesión de propuestas: cada propuesta posterior presupone que la anterior no obtuvo la
confianza. -/
def sucesionConforme : List Propuesta → Bool
  | [] => true
  | [_] => true
  | p :: q :: resto => !(decide p.ObtuvoConfianza) && sucesionConforme (q :: resto)

/-- Proceso de investidura: las propuestas tramitadas y su desenlace. -/
structure Proceso where
  /-- [CE 99.4] Propuestas tramitadas, en orden. -/
  propuestas : List Propuesta
  /-- [CE 99.5] Día en que se cumplen los dos meses desde la primera votación de investidura. -/
  finPlazo : Dia
  /-- [CE 99.5] ¿Disolvió el Rey ambas Cámaras? -/
  disolucion : Bool
  /-- [CE 99.5] ¿Se convocaron nuevas elecciones? -/
  convocatoria : Bool
  /-- [CE 99.5] ¿Refrendó la convocatoria el Presidente del Congreso? -/
  refrendo : Bool
  deriving Repr

/-- [CE 99.4] La sucesión de propuestas es conforme si cada una se tramita «en la forma prevista en los
apartados anteriores» —es decir, es coherente con el art. 99.3— y ninguna sigue a una que obtuvo la
confianza. -/
def Proceso.PropuestasSucesivas (pr : Proceso) : Prop :=
  sucesionConforme pr.propuestas = true ∧ ∀ p ∈ pr.propuestas, p.Coherente

instance (pr : Proceso) : Decidable pr.PropuestasSucesivas := by
  unfold Proceso.PropuestasSucesivas
  infer_instance

/-- Dos propuestas fallidas se suceden conforme al art. 99.4. -/
example :
    Proceso.PropuestasSucesivas
      { propuestas :=
          [{ candidato := 0
             primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩ },
           { candidato := 1
             primera := ⟨1, .primera, 30, { miembros := 350, aFavor := 120, enContra := 230 }⟩ }]
        finPlazo := 60, disolucion := false, convocatoria := false, refrendo := false } := by
  decide

/-- Si la primera propuesta obtiene la confianza, no cabe tramitar una segunda: con 176 diputados a
favor ya hay investidura. -/
example :
    ¬ Proceso.PropuestasSucesivas
        { propuestas :=
            [{ candidato := 0
               primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 176, enContra := 174 }⟩ },
             { candidato := 1
               primera := ⟨1, .primera, 30, { miembros := 350, aFavor := 120, enContra := 230 }⟩ }]
          finPlazo := 60, disolucion := false, convocatoria := false, refrendo := false } := by
  decide

/-- [CE 99.5] Transcurridos dos meses desde la primera votación de investidura sin que ningún
candidato hubiera obtenido la confianza —o con la investidura posterior al plazo—, procede la
disolución de ambas Cámaras y la convocatoria de nuevas elecciones con el refrendo del Presidente del
Congreso. -/
def Proceso.SinInvestiduraEnPlazo (pr : Proceso) : Prop :=
  ∀ p ∈ pr.propuestas, ¬ p.ObtuvoConfianza ∨ pr.finPlazo < p.primera.dia

instance (pr : Proceso) : Decidable pr.SinInvestiduraEnPlazo := by
  unfold Proceso.SinInvestiduraEnPlazo
  infer_instance

/-- [CE 99.5] Procede la disolución de ambas Cámaras, la convocatoria de elecciones y su refrendo por
el Presidente del Congreso cuando se agota el plazo sin investidura. -/
def Proceso.ProcedeDisolucion (pr : Proceso) : Prop :=
  pr.SinInvestiduraEnPlazo ∧ pr.disolucion = true ∧ pr.convocatoria = true ∧ pr.refrendo = true

instance (pr : Proceso) : Decidable pr.ProcedeDisolucion :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

/-- Dos meses sin investidura: se disuelven las Cámaras y se convocan elecciones. -/
example :
    Proceso.ProcedeDisolucion
      { propuestas :=
          [{ candidato := 0
             primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩ },
           { candidato := 1
             primera := ⟨1, .primera, 30, { miembros := 350, aFavor := 120, enContra := 230 }⟩ }]
        finPlazo := 60, disolucion := true, convocatoria := true, refrendo := true } := by
  decide

/-- Con una investidura dentro del plazo no procede la disolución. -/
example :
    ¬ Proceso.ProcedeDisolucion
        { propuestas :=
            [{ candidato := 0
               primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 176, enContra := 174 }⟩ }]
          finPlazo := 60, disolucion := true, convocatoria := true, refrendo := true } := by
  decide

/-- [CE 99.5] Si algún candidato obtuvo la confianza dentro de los dos meses, no procede la
disolución de las Cámaras. -/
theorem con_investidura_en_plazo_no_procede_disolucion (pr : Proceso) (p : Propuesta)
    (hp : p ∈ pr.propuestas) (h : p.ObtuvoConfianza) (hd : p.primera.dia ≤ pr.finPlazo) :
    ¬ pr.ProcedeDisolucion := by
  intro hDis
  rcases hDis.1 p hp with hSin | hTarde
  · exact hSin h
  · exact absurd hd (Nat.not_le.mpr hTarde)

/-- [CE 99.5] La disolución por agotamiento del plazo exige que no se haya investido a nadie. -/
theorem disolucion_exige_sin_investidura (pr : Proceso) (h : pr.ProcedeDisolucion) :
    pr.SinInvestiduraEnPlazo := h.1

/-! ## Art. 100: nombramiento de los demás miembros -/

/-- [CE 100] Los demás miembros del Gobierno son nombrados y separados por el Rey. -/
def QuienNombra (_ : MiembroGobierno) : Organo := .rey

/-- [CE 100] El nombramiento y la separación de los miembros distintos del Presidente se hacen a
propuesta de su Presidente; el Presidente es nombrado tras la investidura ([CE 99.3]). -/
def RequierePropuestaDelPresidente : MiembroGobierno → Prop
  | .presidente => False
  | _ => True

instance : DecidablePred RequierePropuestaDelPresidente := fun m => by
  cases m <;> simp only [RequierePropuestaDelPresidente] <;> infer_instance

theorem rey_nombra_a_todos (m : MiembroGobierno) : QuienNombra m = .rey := rfl

example : RequierePropuestaDelPresidente .ministro := by decide
example : ¬ RequierePropuestaDelPresidente .presidente := by decide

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

/-- [CE 101.1] El Gobierno cesa tras la celebración de elecciones generales, en los casos de pérdida
de la confianza parlamentaria previstos en la Constitución, o por dimisión o fallecimiento de su
Presidente.
Interpretación: la enumeración es taxativa, de modo que la disolución de las Cámaras ([CE 115]) no
hace cesar al Gobierno, que continúa en funciones ([CE 101.2]), ni el cese de un Ministro hace cesar
al Gobierno entero. -/
def Suceso.ProvocaCese : Suceso → Prop
  | .eleccionesGenerales | .perdidaDeConfianza | .dimisionDelPresidente
  | .fallecimientoDelPresidente => True
  | _ => False

instance : DecidablePred Suceso.ProvocaCese := fun s => by
  cases s <;> simp only [Suceso.ProvocaCese] <;> infer_instance

example : Suceso.ProvocaCese .fallecimientoDelPresidente := by decide
example : Suceso.ProvocaCese .eleccionesGenerales := by decide
example : ¬ Suceso.ProvocaCese .disolucionDeLasCamaras := by decide
example : ¬ Suceso.ProvocaCese .separacionDeUnMiembro := by decide

/-- Situación del Gobierno. -/
inductive SituacionGobierno where
  /-- Gobierno con la confianza vigente. -/
  | enPleno
  /-- Gobierno cesante, que continúa en funciones. -/
  | enFunciones
  deriving Repr, DecidableEq

/-- [CE 101.2] El Gobierno cesante continúa en funciones hasta la toma de posesión del nuevo
Gobierno: el modelo no tiene ninguna situación sin Gobierno. -/
def situacionDelGobierno (cesado nuevoEnPosesion : Bool) : SituacionGobierno :=
  if cesado && !nuevoEnPosesion then .enFunciones else .enPleno

/-- Cesa el Gobierno y el nuevo no ha tomado posesión: sigue en funciones. -/
example : situacionDelGobierno true false = .enFunciones := by decide
/-- Toma de posesión del nuevo Gobierno: el cesante deja de estar en funciones. -/
example : situacionDelGobierno true true = .enPleno := by decide
example : situacionDelGobierno false false = .enPleno := by decide

/-- [CE 101.2] Entre el cese y la toma de posesión del nuevo Gobierno, el cesante está en funciones. -/
theorem cesante_sigue_en_funciones (nuevoEnPosesion : Bool) (hn : nuevoEnPosesion = false) :
    situacionDelGobierno true nuevoEnPosesion = .enFunciones := by
  simp [situacionDelGobierno, hn]

/-! ## Art. 102: responsabilidad criminal de los miembros del Gobierno -/

/-- [CE 102.1] Sala del Tribunal Supremo competente para el enjuiciamiento. -/
inductive Sala where
  | penal
  | otra
  deriving Repr, DecidableEq

/-- [CE 102.1] La responsabilidad criminal del Presidente y de los demás miembros del Gobierno se
exige ante la Sala de lo Penal del Tribunal Supremo. -/
def TribunalCompetente (_ : MiembroGobierno) : Organo × Sala := (.tribunalSupremo, .penal)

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
  /-- Miembros de derecho del Congreso. -/
  diputados : Nat
  /-- Votación de aprobación por el Congreso. -/
  votacion : Votacion
  deriving Repr

/-- [CE 102.2] La acusación por traición o por cualquier delito contra la seguridad del Estado
cometido en el ejercicio de las funciones exige el requisito especial. -/
def Acusacion.RequiereRequisitoEspecial (a : Acusacion) : Prop :=
  (a.delito = .traicion ∨ a.delito = .contraLaSeguridadDelEstado) ∧ a.enEjercicioDeFunciones = true

instance (a : Acusacion) : Decidable a.RequiereRequisitoEspecial := by
  unfold Acusacion.RequiereRequisitoEspecial
  infer_instance

/-- [CE 102.2] La acusación solo puede plantearse por iniciativa de la cuarta parte de los miembros
del Congreso y con la aprobación de la mayoría absoluta del mismo. -/
def Acusacion.Procedente (a : Acusacion) : Prop :=
  ¬ a.RequiereRequisitoEspecial ∨
    (4 * a.iniciativa ≥ a.diputados ∧ Mayoria.absoluta.Alcanza a.votacion)

instance (a : Acusacion) : Decidable a.Procedente :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Con 350 diputados, 88 firmantes —más de la cuarta parte— y mayoría absoluta: procede. -/
example :
    Acusacion.Procedente
      { delito := .traicion, enEjercicioDeFunciones := true, iniciativa := 88, diputados := 350
        votacion := { miembros := 350, aFavor := 176, enContra := 174 } } := by
  decide

/-- Con 87 firmantes no se alcanza la cuarta parte de 350: no procede la acusación por traición. -/
example :
    ¬ Acusacion.Procedente
        { delito := .traicion, enEjercicioDeFunciones := true, iniciativa := 87, diputados := 350
          votacion := { miembros := 350, aFavor := 300, enContra := 50 } } := by
  decide

/-- Con la cuarta parte de los diputados pero sin mayoría absoluta del Congreso: no procede. -/
example :
    ¬ Acusacion.Procedente
        { delito := .contraLaSeguridadDelEstado, enEjercicioDeFunciones := true, iniciativa := 200
          diputados := 350
          votacion := { miembros := 350, aFavor := 175, enContra := 175 } } := by
  decide

/-- Con la cuarta parte de los Diputados y mayoría simple, pero no absoluta, la acusación tampoco
procede. -/
example :
    ¬ Acusacion.Procedente
        { delito := .traicion, enEjercicioDeFunciones := true, iniciativa := 100, diputados := 350
          votacion := { miembros := 350, aFavor := 160, enContra := 100 } } := by
  decide

/-- Sin el requisito especial —delito distinto y fuera del ejercicio de las funciones— basta la
iniciativa de un diputado. -/
example :
    Acusacion.Procedente
      { delito := .otro, enEjercicioDeFunciones := false, iniciativa := 1, diputados := 350
        votacion := { miembros := 350, aFavor := 200, enContra := 150 } } := by
  decide

/-- [CE 102.2] Sin la cuarta parte de los Diputados, la acusación por traición no procede aunque el
Congreso la aprobase por unanimidad. -/
theorem sin_cuarta_parte_no_procede (a : Acusacion) (he : a.RequiereRequisitoEspecial)
    (hi : 4 * a.iniciativa < a.diputados) : ¬ a.Procedente := by
  intro hProc
  rcases hProc with hNo | ⟨hCuarta, _⟩
  · exact hNo he
  · omega

/-- [CE 102.2] Sin mayoría absoluta del Congreso no procede la acusación por traición, aunque la
pidan todos los diputados. -/
theorem sin_absoluta_no_procede (a : Acusacion) (he : a.RequiereRequisitoEspecial)
    (hv : ¬ Mayoria.absoluta.Alcanza a.votacion) : ¬ a.Procedente := by
  intro hProc
  rcases hProc with hNo | ⟨_, hAbs⟩
  · exact hNo he
  · exact hv hAbs

/-- [CE 102.3] Sujeto de la prerrogativa real de gracia. -/
inductive SujetoGracia where
  | miembroDelGobierno
  | otro
  deriving Repr, DecidableEq

/-- [CE 102.3] La prerrogativa real de gracia no se aplica a ninguno de los supuestos del artículo.
Interpretación: los supuestos del artículo son los de la responsabilidad criminal de los miembros del
Gobierno ante la Sala de lo Penal, de modo que no hay indulto para ellos. -/
def AdmiteGracia : SujetoGracia → Prop
  | .miembroDelGobierno => False
  | .otro => True

instance : DecidablePred AdmiteGracia := fun s => by
  cases s <;> simp only [AdmiteGracia] <;> infer_instance

example : ¬ AdmiteGracia .miembroDelGobierno := by decide
example : AdmiteGracia .otro := by decide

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
  deriving Repr, DecidableEq

/-- [CE 103.1] La Administración actúa «con sometimiento pleno a la ley y al Derecho»: no puede
actuar al margen de la ley.
Interpretación: el servicio objetivo a los intereses generales y el catálogo de principios
(`PrincipioAdministracion`) son mandatos de actuación sin supuesto de hecho; la regla comprobable del
apartado es el sometimiento pleno, que se modela como condición de validez del acto. -/
def ActoAdministrativo.Conforme (a : ActoAdministrativo) : Prop := a.sometidoALaLey = true

instance (a : ActoAdministrativo) : Decidable a.Conforme :=
  inferInstanceAs (Decidable (_ = true))

example : ActoAdministrativo.Conforme ⟨true⟩ := by decide
example : ¬ ActoAdministrativo.Conforme ⟨false⟩ := by decide

/-- [CE 103.2] Los órganos de la Administración del Estado se crean, rigen y coordinan «de acuerdo
con la ley»: la creación de un órgano administrativo exige norma con rango de ley. -/
def CreaOrganoAdministrativo (t : TipoNorma) : Prop := t.rangoDeLey = true

instance (t : TipoNorma) : Decidable (CreaOrganoAdministrativo t) :=
  inferInstanceAs (Decidable (_ = true))

example : CreaOrganoAdministrativo .leyOrganica := by decide
example : ¬ CreaOrganoAdministrativo .reglamento := by decide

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

/-- [CE 103.3] El estatuto de los funcionarios públicos, las incompatibilidades y las garantías de
imparcialidad se regulan por ley.
Interpretación: el artículo dice «la ley» sin calificarla de orgánica, de modo que la reserva es de
ley ordinaria. -/
def NormaEstatutoFuncionarios : TipoNorma := .leyOrdinaria

example : NormaEstatutoFuncionarios.rangoDeLey = true := by decide
example : NormaEstatutoFuncionarios ≠ .leyOrganica := by decide

/-! ## Art. 104: Fuerzas y Cuerpos de seguridad -/

/-- [CE 104.1] Las Fuerzas y Cuerpos de seguridad están bajo la dependencia del Gobierno.
Interpretación: su misión —proteger el libre ejercicio de los derechos y libertades y garantizar la
seguridad ciudadana— es un mandato sin supuesto de hecho y no genera, por sí sola, una regla
comprobable; se recoge en este docstring y la regla del apartado es la dependencia. -/
def DependenciaFuerzasSeguridad : Organo := .gobierno

example : DependenciaFuerzasSeguridad = .gobierno := by decide
example : DependenciaFuerzasSeguridad ≠ .camara .congreso := by decide

/-- [CE 104.2] [CE 107] ¿Puede una norma de tipo `t` regular una materia reservada a ley orgánica? -/
def ReservaOrganica (t : TipoNorma) : Prop := t = .leyOrganica

instance (t : TipoNorma) : Decidable (ReservaOrganica t) :=
  inferInstanceAs (Decidable (_ = _))

/-- [CE 104.2] Una ley orgánica determina las funciones, los principios básicos de actuación y los
estatutos de las Fuerzas y Cuerpos de seguridad. -/
def ReservaFuerzasSeguridad (t : TipoNorma) : Prop := ReservaOrganica t

instance (t : TipoNorma) : Decidable (ReservaFuerzasSeguridad t) :=
  inferInstanceAs (Decidable (ReservaOrganica t))

example : ReservaFuerzasSeguridad .leyOrganica := by decide
example : ¬ ReservaFuerzasSeguridad .leyOrdinaria := by decide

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

/-- [CE 105] «La ley regulará»: las tres materias están reservadas a la ley, de modo que un
reglamento no basta. -/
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
administrativa: lo que no se ajusta a la ley es anulable. -/
def Anulable (a : ActoAdministrativo) : Prop := ¬ a.Conforme

instance (a : ActoAdministrativo) : Decidable (Anulable a) :=
  inferInstanceAs (Decidable (¬ _))

example : Anulable ⟨false⟩ := by decide
example : ¬ Anulable ⟨true⟩ := by decide

/-- [CE 106.1] Una actuación conforme con la ley no es anulable por ilegalidad. -/
theorem conforme_no_es_anulable (a : ActoAdministrativo) (h : a.Conforme) : ¬ Anulable a :=
  fun hAnulable => hAnulable h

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

/-! ## Propuestas para el núcleo -/

/-!
* `ReservaOrganica` (aquí citada por [CE 104.2] y [CE 107]): la noción de materia reservada a ley
  orgánica la usan también los arts. 28.2, 81, 104.2, 107, 116.1, 122, 127 y 165, así que encaja
  como `TipoNorma.esLeyOrganica` en `Nucleo/Normas.lean`.
* `Candidato`, `VotacionInvestidura`, `Propuesta` y `Proceso`: el procedimiento de investidura del
  art. 99 lo reutilizan los arts. 114.1 y 114.2 (Título V) y el 115.3 (art. 99.5). Debería vivir en
  un `Nucleo/Investidura.lean` común a los Títulos IV y V.
* Un plazo «mínimo»: `Nucleo/Tiempo.lean` tiene `DentroDeDias` (dentro de un plazo), pero los arts.
  99.3 (cuarenta y ocho horas), 102.2 y 113.3 (cinco días) necesitan lo contrario, que hayan
  transcurrido al menos `n` días. Convendría añadir `AlMenosDias inicio fin n := inicio + n ≤ fin`.
-/

end LeyEspanola.CE.TituloIV
