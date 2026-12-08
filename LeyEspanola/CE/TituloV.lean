import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.CE.Estructura
import LeyEspanola.CE.TituloIV

/-!
# Título V. De las relaciones entre el Gobierno y las Cortes Generales (arts. 108-116)

Se formaliza:
* la responsabilidad solidaria del Gobierno ante el Congreso ([CE 108]);
* el requerimiento de información y ayuda por las Cámaras y sus Comisiones ([CE 109]);
* la reclamación de presencia de los miembros del Gobierno ([CE 110.1]) y su acceso a las sesiones
  ([CE 110.2]);
* la sujeción a interpelaciones y preguntas, el tiempo mínimo semanal del Reglamento ([CE 111.1]) y
  la moción de posición que puede seguir a una interpelación ([CE 111.2]);
* la cuestión de confianza: quién la plantea y con qué mayoría se entiende otorgada ([CE 112]);
* la moción de censura como procedimiento con pasos: requisitos ([CE 113.2]), espera de cinco días
  y mociones alternativas ([CE 113.3]), adopción por mayoría absoluta ([CE 113.1]) y bloqueo de los
  signatarios de una moción rechazada ([CE 113.4]);
* los efectos de la negativa de confianza ([CE 114.1]) y de la moción de censura adoptada
  ([CE 114.2]);
* la disolución de las Cámaras y sus límites ([CE 115.1], [CE 115.2], [CE 115.3]);
* los estados de alarma, excepción y sitio: quién los declara, plazos y prórrogas ([CE 116.2],
  [CE 116.3], [CE 116.4]), la prohibición de disolver el Congreso ([CE 116.5]) y la subsistencia de
  la responsabilidad ([CE 116.6]), con la reserva de ley orgánica del [CE 116.1].

No formalizado:
* ninguno de los apartados del título. Los enunciados que no llevan mayoría ni plazo se formalizan
  como reglas de atribución (quién puede reclamar, quién tiene acceso, quién declara cada estado).

Simplificaciones:
* El tiempo se cuenta en días (`Dia`); los plazos en meses o años se dejan como dato o se convierten
  con una interpretación explícita (un año = 365 días).
* `Candidato` es el mismo tipo que el de la investidura del art. 99 (`TituloIV.Candidato`), porque
  los arts. 114.1 y 114.2 remiten a ese procedimiento.
* La votación se reduce a sus votos a favor, en contra y abstenciones: las mayorías se cuentan sobre
  los miembros de derecho (`Nucleo/Votacion.lean`).
* El «periodo de sesiones» del art. 113.4 se identifica con un número.
-/

namespace LeyEspanola.CE.TituloV

open LeyEspanola

/-- Candidato a la Presidencia del Gobierno: el mismo tipo que el de la investidura del art. 99. -/
abbrev Candidato := LeyEspanola.CE.TituloIV.Candidato

/-- Diputado del Congreso. Se identifica con un número. -/
abbrev Diputado := Nat

/-! ## Art. 108: responsabilidad política del Gobierno -/

/-- [CE 108] Responsabilidad política del Gobierno. -/
structure ResponsabilidadGobierno where
  /-- Cámara ante la que se responde. -/
  camara : Camara
  /-- ¿La responsabilidad es solidaria de todo el Gobierno? -/
  solidaria : Bool
  deriving Repr

/-- [CE 108] El Gobierno responde solidariamente en su gestión política ante el Congreso de los
Diputados, no ante el Senado. -/
def ResponsabilidadGobierno.Conforme (r : ResponsabilidadGobierno) : Prop :=
  r.camara = .congreso ∧ r.solidaria = true

instance (r : ResponsabilidadGobierno) : Decidable r.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ResponsabilidadGobierno.Conforme ⟨.congreso, true⟩ := by decide
example : ¬ ResponsabilidadGobierno.Conforme ⟨.senado, true⟩ := by decide
example : ¬ ResponsabilidadGobierno.Conforme ⟨.congreso, false⟩ := by decide

/-- [CE 108] La responsabilidad política del Gobierno no se exige ante el Senado. -/
theorem no_se_responde_ante_el_senado (r : ResponsabilidadGobierno) (h : r.Conforme) :
    r.camara = .congreso := h.1

/-! ## Art. 109: información y ayuda de las Cámaras -/

/-- [CE 109] Quién puede recabar información y ayuda. -/
inductive Solicitante where
  | camara (c : Camara)
  | comision (c : Camara)
  deriving Repr, DecidableEq

/-- [CE 109] A quién puede dirigirse el requerimiento. -/
inductive Destinatario where
  | gobierno
  | departamento
  | autoridadDelEstado
  | autoridadDeComunidadAutonoma
  deriving Repr, DecidableEq

/-- [CE 109] Requerimiento de información y ayuda. -/
structure Requerimiento where
  solicitante : Solicitante
  destinatario : Destinatario
  /-- ¿Se cursó a través del Presidente de la Cámara? -/
  aTravesDelPresidente : Bool
  deriving Repr

/-- [CE 109] Las Cámaras y sus Comisiones recaban la información y ayuda «a través de los Presidentes
de aquéllas». -/
def Requerimiento.Conforme (r : Requerimiento) : Prop := r.aTravesDelPresidente = true

instance (r : Requerimiento) : Decidable r.Conforme :=
  inferInstanceAs (Decidable (_ = true))

example : Requerimiento.Conforme ⟨.camara .senado, .autoridadDeComunidadAutonoma, true⟩ := by decide
example : ¬ Requerimiento.Conforme ⟨.comision .congreso, .gobierno, false⟩ := by decide

/-- [CE 109] También las Comisiones, y no solo las Cámaras, pueden recabar información y ayuda. -/
theorem la_comision_tambien_puede :
    Requerimiento.Conforme ⟨.comision .congreso, .departamento, true⟩ := by
  decide

/-! ## Art. 110: presencia y acceso de los miembros del Gobierno -/

/-- [CE 110.2] Sujetos a efectos del acceso a las sesiones. -/
inductive Sujeto where
  | miembroDelGobierno
  | otro
  deriving Repr, DecidableEq

/-- [CE 110.1] Reclamación de presencia. -/
structure Reclamacion where
  solicitante : Solicitante
  /-- Persona cuya presencia se reclama. -/
  requerido : Sujeto
  deriving Repr

/-- [CE 110.1] Las Cámaras y sus Comisiones pueden reclamar la presencia de los miembros del
Gobierno. -/
def Reclamacion.Conforme (r : Reclamacion) : Prop := r.requerido = .miembroDelGobierno

instance (r : Reclamacion) : Decidable r.Conforme :=
  inferInstanceAs (Decidable (_ = _))

example : Reclamacion.Conforme ⟨.comision .senado, .miembroDelGobierno⟩ := by decide
example : ¬ Reclamacion.Conforme ⟨.camara .congreso, .otro⟩ := by decide

/-- [CE 110.2] Los miembros del Gobierno tienen acceso a las sesiones de las Cámaras y de sus
Comisiones y la facultad de hacerse oír en ellas; pueden además solicitar que informen ante las
mismas funcionarios de sus Departamentos. -/
def TieneAcceso : Sujeto → Prop
  | .miembroDelGobierno => True
  | .otro => False

instance : DecidablePred TieneAcceso := fun s => by
  cases s <;> simp only [TieneAcceso] <;> infer_instance

example : TieneAcceso .miembroDelGobierno := by decide
example : ¬ TieneAcceso .otro := by decide

/-! ## Art. 111: interpelaciones y preguntas -/

/-- [CE 111.1] Sujetos sometidos a interpelaciones y preguntas. -/
inductive Interpelado where
  /-- El Gobierno. -/
  | gobierno
  /-- Cada uno de sus miembros. -/
  | miembroDelGobierno
  | otro
  deriving Repr, DecidableEq

/-- [CE 111.1] El Gobierno y cada uno de sus miembros están sometidos a las interpelaciones y
preguntas que se formulen en las Cámaras. -/
def SometidoAInterpelaciones : Interpelado → Prop
  | .gobierno | .miembroDelGobierno => True
  | .otro => False

instance : DecidablePred SometidoAInterpelaciones := fun i => by
  cases i <;> simp only [SometidoAInterpelaciones] <;> infer_instance

example : SometidoAInterpelaciones .gobierno := by decide
example : SometidoAInterpelaciones .miembroDelGobierno := by decide
example : ¬ SometidoAInterpelaciones .otro := by decide

/-- [CE 111.1] Reglamento de una Cámara en lo relativo a interpelaciones y preguntas. -/
structure ReglamentoCamara where
  /-- Tiempo mínimo que se reserva cada semana a esta clase de debate. -/
  tiempoMinimoSemanal : Plazo
  deriving Repr

/-- [CE 111.1] Los Reglamentos deben establecer un tiempo mínimo semanal para las interpelaciones y
preguntas: un Reglamento que no reserve tiempo alguno no cumple. -/
def ReglamentoCamara.CumpleTiempoMinimo (r : ReglamentoCamara) : Prop :=
  0 < r.tiempoMinimoSemanal.cantidad

instance (r : ReglamentoCamara) : Decidable r.CumpleTiempoMinimo :=
  inferInstanceAs (Decidable (_ < _))

example : ReglamentoCamara.CumpleTiempoMinimo ⟨Plazo.dias 2⟩ := by decide
example : ¬ ReglamentoCamara.CumpleTiempoMinimo ⟨Plazo.dias 0⟩ := by decide

/-- [CE 111.2] Tipo de moción que puede seguir a una interpelación. -/
inductive TipoMocion where
  /-- Moción en la que la Cámara manifiesta su posición. -/
  | dePosicion
  /-- Moción de censura del art. 113. -/
  | deCensura
  deriving Repr, DecidableEq

/-- [CE 111.2] Toda interpelación podrá dar lugar a una moción en la que la Cámara manifieste su
posición. Esa moción no es la de censura y no produce los efectos del art. 114.2.
Interpretación: el art. 111.2 no atribuye a la moción de posición ningún efecto sobre la continuidad
del Gobierno; solo la moción de censura (art. 113) los tiene. -/
def TipoMocion.ProduceCeseOInvestidura : TipoMocion → Prop
  | .deCensura => True
  | .dePosicion => False

instance : DecidablePred TipoMocion.ProduceCeseOInvestidura := fun m => by
  cases m <;> simp only [TipoMocion.ProduceCeseOInvestidura] <;> infer_instance

example : TipoMocion.ProduceCeseOInvestidura .deCensura := by decide
example : ¬ TipoMocion.ProduceCeseOInvestidura .dePosicion := by decide

/-! ## Art. 112: cuestión de confianza -/

/-- [CE 112] Objeto sobre el que puede plantearse la cuestión de confianza. -/
inductive ObjetoConfianza where
  /-- El programa del Gobierno. -/
  | programa
  /-- Una declaración de política general. -/
  | declaracionDePoliticaGeneral
  deriving Repr, DecidableEq

/-- [CE 112] Cuestión de confianza planteada por el Presidente del Gobierno. -/
structure CuestionDeConfianza where
  /-- Quién la plantea. -/
  quienPlantea : Organo
  /-- ¿Hubo deliberación previa del Consejo de Ministros? -/
  deliberacionConsejo : Bool
  /-- Cámara ante la que se plantea. -/
  camara : Camara
  votacion : Votacion
  /-- Sobre qué se plantea. -/
  objeto : ObjetoConfianza := .programa
  deriving Repr

/-- [CE 112] La cuestión de confianza la plantea el Presidente del Gobierno, previa deliberación del
Consejo de Ministros, ante el Congreso de los Diputados, sobre su programa o sobre una declaración de
política general. -/
def CuestionDeConfianza.BienPlanteada (c : CuestionDeConfianza) : Prop :=
  c.quienPlantea = .presidenteGobierno ∧ c.deliberacionConsejo = true ∧ c.camara = .congreso

instance (c : CuestionDeConfianza) : Decidable c.BienPlanteada :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [CE 112] La confianza se entiende otorgada cuando vota a favor la mayoría simple de los
Diputados. -/
def CuestionDeConfianza.Otorgada (c : CuestionDeConfianza) : Prop :=
  Mayoria.simple.Alcanza c.votacion

instance (c : CuestionDeConfianza) : Decidable c.Otorgada :=
  inferInstanceAs (Decidable (Mayoria.simple.Alcanza _))

example :
    CuestionDeConfianza.BienPlanteada
      { quienPlantea := .presidenteGobierno, deliberacionConsejo := true, camara := .congreso
        votacion := { miembros := 350, aFavor := 176, enContra := 174 } } := by
  decide

/-- El Gobierno como tal no puede plantear la cuestión de confianza: la plantea su Presidente. -/
example :
    ¬ CuestionDeConfianza.BienPlanteada
        { quienPlantea := .gobierno, deliberacionConsejo := true, camara := .congreso
          votacion := { miembros := 350, aFavor := 176, enContra := 174 } } := by
  decide

/-- También ante el Senado se rechaza: la cuestión se plantea ante el Congreso. -/
example :
    ¬ CuestionDeConfianza.BienPlanteada
        { quienPlantea := .presidenteGobierno, deliberacionConsejo := true, camara := .senado
          votacion := { miembros := 265, aFavor := 140, enContra := 120 } } := by
  decide

/-- Con 160 votos a favor y 100 en contra hay mayoría simple —aunque no absoluta—: la confianza se
entiende otorgada. -/
example :
    CuestionDeConfianza.Otorgada
      { quienPlantea := .presidenteGobierno, deliberacionConsejo := true, camara := .congreso
        votacion := { miembros := 350, aFavor := 160, enContra := 100 }
        objeto := .declaracionDePoliticaGeneral } := by
  decide

/-- Con 175 a favor y 175 en contra no hay mayoría simple: la confianza no se otorga. -/
example :
    ¬ CuestionDeConfianza.Otorgada
        { quienPlantea := .presidenteGobierno, deliberacionConsejo := true, camara := .congreso
          votacion := { miembros := 350, aFavor := 175, enContra := 175 } } := by
  decide

/-- [CE 112] Para la cuestión de confianza basta la mayoría simple: no se exige la mayoría absoluta
que el art. 99.3 pide en la primera votación de investidura. -/
theorem cuestion_de_confianza_basta_simple (c : CuestionDeConfianza)
    (h : Mayoria.simple.Alcanza c.votacion) : c.Otorgada := h

/-! ## Art. 113: moción de censura -/

/-- [CE 113] Moción de censura. -/
structure Mocion where
  /-- [CE 113.2] Candidato a la Presidencia del Gobierno que la moción incluye. -/
  candidato : Candidato
  /-- [CE 113.2] Diputados que la proponen. -/
  firmantes : List Diputado
  /-- Miembros de derecho del Congreso. -/
  diputados : Nat
  /-- [CE 113.3] Día de presentación. -/
  presentacion : Dia
  /-- [CE 113.4] Periodo de sesiones en que se presenta. -/
  sesion : Nat
  deriving Repr

/-- [CE 113.2] La moción de censura debe ser propuesta al menos por la décima parte de los Diputados
y ha de incluir un candidato a la Presidencia del Gobierno.
Interpretación: el candidato es un campo obligatorio de la estructura, de modo que una moción sin
candidato no es la del art. 113.2; el número de firmantes se cuenta sobre la lista y la décima parte
se compara con los miembros de derecho. -/
def Mocion.BienPropuesta (m : Mocion) : Prop := 10 * m.firmantes.length ≥ m.diputados

instance (m : Mocion) : Decidable m.BienPropuesta :=
  inferInstanceAs (Decidable (_ ≥ _))

/-- [CE 113.3] La moción no puede ser votada hasta que transcurran cinco días desde su presentación.
-/
def Mocion.VotacionProcede (m : Mocion) (dia : Dia) : Prop := m.presentacion + 5 ≤ dia

instance (m : Mocion) (dia : Dia) : Decidable (m.VotacionProcede dia) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [CE 113.3] En los dos primeros días de dicho plazo pueden presentarse mociones alternativas.
Interpretación: el plazo de cinco días corre desde el día de la presentación, de modo que sus dos
primeros días son el de la presentación y el siguiente. -/
def Mocion.AdmiteAlternativaEn (m : Mocion) (dia : Dia) : Prop :=
  DentroDeDias m.presentacion dia 1

instance (m : Mocion) (dia : Dia) : Decidable (m.AdmiteAlternativaEn dia) :=
  inferInstanceAs (Decidable (DentroDeDias _ _ _))

/-- [CE 113.4] ¿Comparten signatarios dos mociones? -/
def Mocion.ComparteSignatarios (a b : Mocion) : Bool :=
  a.firmantes.any fun d => b.firmantes.contains d

/-- [CE 113.4] Si la moción no se aprueba, sus signatarios no pueden presentar otra durante el mismo
periodo de sesiones. -/
def Mocion.Admisible (m : Mocion) (rechazadas : List Mocion) : Prop :=
  ∀ r ∈ rechazadas, r.sesion = m.sesion → m.ComparteSignatarios r = false

instance (m : Mocion) (rechazadas : List Mocion) : Decidable (m.Admisible rechazadas) := by
  unfold Mocion.Admisible
  infer_instance

/-- Con 350 diputados, 35 firmantes: la décima parte exacta. -/
example :
    Mocion.BienPropuesta
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 0, sesion := 1 } := by
  decide

/-- Con 350 diputados, 34 firmantes no se alcanza la décima parte. -/
example :
    ¬ Mocion.BienPropuesta
        { candidato := 1, firmantes := List.range 34, diputados := 350, presentacion := 0,
          sesion := 1 } := by
  decide

/-- Presentada el día 10, la moción puede votarse el día 15. -/
example :
    Mocion.VotacionProcede
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 10,
        sesion := 1 } 15 := by
  decide

/-- Presentada el día 10, no puede votarse el día 14: faltan cinco días. -/
example :
    ¬ Mocion.VotacionProcede
        { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 10,
          sesion := 1 } 14 := by
  decide

/-- Moción alternativa el mismo día de la presentación: cabe. -/
example :
    Mocion.AdmiteAlternativaEn
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 10,
        sesion := 1 } 10 := by
  decide

/-- Moción alternativa al día siguiente de la presentación: todavía cabe. -/
example :
    Mocion.AdmiteAlternativaEn
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 10,
        sesion := 1 } 11 := by
  decide

/-- Moción alternativa el tercer día del plazo: ya no cabe. -/
example :
    ¬ Mocion.AdmiteAlternativaEn
        { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 10,
          sesion := 1 } 12 := by
  decide

/-- Los mismos firmantes no pueden presentar otra moción en el mismo periodo de sesiones. -/
example :
    ¬ Mocion.Admisible
        { candidato := 2, firmantes := List.range 40, diputados := 350, presentacion := 30,
          sesion := 1 }
        [{ candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 10,
           sesion := 1 }] := by
  decide

/-- Con firmantes distintos sí cabe otra moción en el mismo periodo de sesiones. -/
example :
    Mocion.Admisible
      { candidato := 2, firmantes := List.range 40 |>.filter (fun d => d ≥ 35), diputados := 350,
        presentacion := 30, sesion := 1 }
      [{ candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 10,
         sesion := 1 }] := by
  decide

/-- [CE 113] Fases del procedimiento de la moción de censura. -/
inductive Fase where
  /-- Presentada; pendiente el plazo de espera. -/
  | presentada
  /-- Adoptada por el Congreso. -/
  | aprobada
  /-- No adoptada. -/
  | rechazada
  deriving Repr, DecidableEq

/-- [CE 113] Pasos del procedimiento. -/
inductive Paso where
  /-- Presentar una moción alternativa. -/
  | alternativa (dia : Dia)
  /-- Someter la moción a votación. -/
  | votar (dia : Dia) (votos : Votacion)
  deriving Repr, DecidableEq

/-- [CE 113.1] [CE 113.3] Transición del procedimiento: la alternativa solo cabe en los dos primeros
días, la votación solo una vez transcurridos cinco, y el resultado de la votación es la adopción de la
moción por mayoría absoluta o su rechazo. -/
def transicion (m : Mocion) : Fase → Paso → Option Fase
  | .presentada, .alternativa dia =>
      if m.AdmiteAlternativaEn dia then some .presentada else none
  | .presentada, .votar dia votos =>
      if m.VotacionProcede dia then
        some (if Mayoria.absoluta.Alcanza votos then .aprobada else .rechazada)
      else none
  | _, _ => none

/-- [CE 113.3] La moción no puede votarse antes de que transcurran los cinco días. -/
theorem no_se_vota_antes_de_cinco_dias (m : Mocion) (dia : Dia) (votos : Votacion)
    (h : ¬ m.VotacionProcede dia) : transicion m .presentada (.votar dia votos) = none := by
  simp [transicion, h]

/-- [CE 113.1] Votada con mayoría absoluta, la moción se adopta. -/
theorem aprobada_con_mayoria_absoluta (m : Mocion) (dia : Dia) (votos : Votacion)
    (hp : m.VotacionProcede dia) (ha : Mayoria.absoluta.Alcanza votos) :
    transicion m .presentada (.votar dia votos) = some .aprobada := by
  simp [transicion, hp, ha]

/-- [CE 113.4] Sin mayoría absoluta, la moción se rechaza. -/
theorem rechazada_sin_mayoria_absoluta (m : Mocion) (dia : Dia) (votos : Votacion)
    (hp : m.VotacionProcede dia) (ha : ¬ Mayoria.absoluta.Alcanza votos) :
    transicion m .presentada (.votar dia votos) = some .rechazada := by
  simp [transicion, hp, ha]

/-- Con mayoría simple, pero no absoluta, la moción de censura no se adopta: se rechaza. -/
example :
    transicion
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 10,
        sesion := 1 }
      .presentada (.votar 15 { miembros := 350, aFavor := 160, enContra := 100 }) =
        some .rechazada := by
  decide

/-- [CE 113.3] Pasados los dos primeros días ya no cabe moción alternativa. -/
theorem sin_alternativas_fuera_de_plazo (m : Mocion) (dia : Dia)
    (h : ¬ m.AdmiteAlternativaEn dia) : transicion m .presentada (.alternativa dia) = none := by
  simp [transicion, h]

/-- [CE 113.3] Dentro de los dos primeros días cabe moción alternativa. -/
theorem con_alternativa_en_plazo (m : Mocion) (dia : Dia) (h : m.AdmiteAlternativaEn dia) :
    transicion m .presentada (.alternativa dia) = some .presentada := by
  simp [transicion, h]

/-- [CE 113.4] Una moción que comparte signatarios con otra rechazada en el mismo periodo de sesiones
no es admisible. -/
theorem signatarios_de_mocion_rechazada_no_repiten (m r : Mocion)
    (hsesion : r.sesion = m.sesion) (hcomparte : m.ComparteSignatarios r = true) :
    ¬ m.Admisible [r] := by
  intro h
  have hfalse : m.ComparteSignatarios r = false := h r (by simp) hsesion
  rw [hcomparte] at hfalse
  exact Bool.noConfusion hfalse

/-- [CE 113] Votada la moción, no hay más pasos: el procedimiento ha terminado. -/
theorem terminado_tras_la_votacion (m : Mocion) (p : Paso) :
    transicion m .aprobada p = none ∧ transicion m .rechazada p = none := by
  cases p <;> exact ⟨rfl, rfl⟩

/-! ## Art. 114: efectos de la negativa de confianza y de la moción de censura -/

/-- [CE 114.1] Efectos de la negativa de confianza. -/
structure EfectoConfianzaNegada where
  /-- ¿Presenta su dimisión al Rey el Gobierno? -/
  dimisionDelGobierno : Bool
  /-- ¿Se procede a la designación de Presidente del Gobierno según el art. 99? -/
  designacionSegunArt99 : Bool
  deriving Repr

/-- [CE 114.1] Si el Congreso niega su confianza al Gobierno, este presenta su dimisión al Rey y se
procede a la designación de Presidente del Gobierno según lo dispuesto en el art. 99: vuelve a
aplicarse el procedimiento de investidura de `TituloIV`. -/
def efectoDeLaNegativa (_ : CuestionDeConfianza) : EfectoConfianzaNegada := ⟨true, true⟩

/-- [CE 114.1] La negativa de confianza produce la dimisión y la vuelta al art. 99 cualquiera que sea
lo sobre lo que se planteó: el programa del Gobierno o una declaración de política general. -/
theorem confianza_negada_dimite_y_vuelve_al_art99 (c : CuestionDeConfianza) :
    (efectoDeLaNegativa c).dimisionDelGobierno = true ∧
      (efectoDeLaNegativa c).designacionSegunArt99 = true :=
  ⟨rfl, rfl⟩

/-- [CE 114.1] [CE 114.2] Vía por la que se nombra Presidente del Gobierno. -/
inductive ViaNombramiento where
  /-- Investidura del art. 99. -/
  | investidura
  /-- Moción de censura adoptada del art. 114.2. -/
  | mocionDeCensura
  deriving Repr, DecidableEq

/-- [CE 114.2] Nombramiento del Presidente del Gobierno. -/
structure Nombramiento where
  candidato : Candidato
  via : ViaNombramiento
  /-- [CE 114.2] Quién expide el nombramiento. -/
  quienNombra : Organo := .rey
  deriving Repr, DecidableEq

/-- [CE 114.2] Una moción de censura adoptada hace Presidente al candidato que incluye: se entiende
investido de la confianza de la Cámara a los efectos del art. 99 y el Rey le nombra Presidente del
Gobierno. -/
def nombramientoPorCensura (m : Mocion) : Nombramiento := ⟨m.candidato, .mocionDeCensura, .rey⟩

/-- [CE 114.2] Una moción de censura aprobada hace Presidente al candidato propuesto en ella, y le
nombra el Rey. -/
theorem mocion_aprobada_hace_presidente (m : Mocion) :
    (nombramientoPorCensura m).candidato = m.candidato ∧
      (nombramientoPorCensura m).via = .mocionDeCensura ∧
        (nombramientoPorCensura m).quienNombra = .rey :=
  ⟨rfl, rfl, rfl⟩

/-- [CE 113.1] [CE 114.2] La moción adoptada por mayoría absoluta del Congreso nombra Presidente al
candidato que incluye. -/
theorem censura_aprobada_inviste_al_candidato (m : Mocion) (dia : Dia) (votos : Votacion)
    (hp : m.VotacionProcede dia) (ha : Mayoria.absoluta.Alcanza votos) :
    transicion m .presentada (.votar dia votos) = some .aprobada ∧
      (nombramientoPorCensura m).candidato = m.candidato :=
  ⟨aprobada_con_mayoria_absoluta m dia votos hp ha, rfl⟩

/-- [CE 114.2] El candidato de la moción adoptada se entiende investido: su nombramiento no pasa por
la votación de investidura del art. 99. -/
def ViaNombramiento.RequiereInvestidura : ViaNombramiento → Prop
  | .investidura => True
  | .mocionDeCensura => False

instance : DecidablePred ViaNombramiento.RequiereInvestidura := fun v => by
  cases v <;> simp only [ViaNombramiento.RequiereInvestidura] <;> infer_instance

/-- [CE 114.2] La investidura del art. 99 no es necesaria cuando la moción de censura ha sido
adoptada. -/
theorem la_censura_no_exige_investidura (m : Mocion) :
    ¬ ViaNombramiento.RequiereInvestidura (nombramientoPorCensura m).via := by
  simp [nombramientoPorCensura, ViaNombramiento.RequiereInvestidura]

/-- [CE 114.2] Efectos de la moción de censura adoptada. -/
structure EfectoCensura where
  /-- ¿Presenta su dimisión al Rey el Gobierno? -/
  dimisionDelGobierno : Bool
  /-- Candidato que se entiende investido y es nombrado Presidente. -/
  candidatoNombrado : Candidato
  deriving Repr

/-- [CE 114.2] Adoptada la moción, el Gobierno presenta su dimisión al Rey y el candidato incluido en
ella se entiende investido. -/
def EfectoCensura.De (m : Mocion) : EfectoCensura := ⟨true, m.candidato⟩

/-- [CE 114.2] La moción adoptada hace dimitir al Gobierno. -/
theorem la_censura_hace_dimitar_al_gobierno (m : Mocion) :
    (EfectoCensura.De m).dimisionDelGobierno = true := rfl

/-! ## Art. 115: disolución de las Cámaras -/

/-- [CE 115.1] Qué puede disolverse. -/
inductive ObjetoDisolucion where
  | congreso
  | senado
  | cortesGenerales
  deriving Repr, DecidableEq

/-- [CE 115] Propuesta de disolución. -/
structure Disolucion where
  objeto : ObjetoDisolucion
  /-- [CE 115.1] Quién la propone. -/
  quienPropone : Organo
  /-- [CE 115.1] ¿Previa deliberación del Consejo de Ministros? -/
  deliberacionConsejo : Bool
  /-- [CE 115.1] ¿Fija el decreto de disolución la fecha de las elecciones? -/
  fechaEleccionesFijada : Bool
  /-- [CE 115.3] ¿Se propone al amparo del art. 99.5? -/
  porArt99_5 : Bool := false
  /-- [CE 115.3] ¿Hubo disolución anterior? -/
  huboAnterior : Bool := false
  /-- [CE 115.3] Días transcurridos desde la disolución anterior. -/
  diasDesdeLaAnterior : Nat := 0
  deriving Repr

/-- [CE 115.1] La disolución la propone el Presidente del Gobierno, previa deliberación del Consejo
de Ministros y bajo su exclusiva responsabilidad; la decreta el Rey y el decreto fija la fecha de las
elecciones. -/
def Disolucion.BienPropuesta (d : Disolucion) : Prop :=
  d.quienPropone = .presidenteGobierno ∧ d.deliberacionConsejo = true ∧
    d.fechaEleccionesFijada = true

instance (d : Disolucion) : Decidable d.BienPropuesta :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [CE 115.2] La propuesta de disolución no puede presentarse cuando está en trámite una moción de
censura. -/
def Disolucion.PermitidaPorCensura (_ : Disolucion) (censuraEnTramite : Bool) : Prop :=
  censuraEnTramite = false

instance (d : Disolucion) (censura : Bool) : Decidable (d.PermitidaPorCensura censura) :=
  inferInstanceAs (Decidable (_ = _))

/-- [CE 115.3] No procede nueva disolución antes de que transcurra un año desde la anterior, salvo lo
dispuesto en el art. 99.5.
Interpretación: el año se cuenta como 365 días, porque la Constitución no fija la conversión. -/
def Disolucion.PermitidaPorPlazo (d : Disolucion) : Prop :=
  d.porArt99_5 = true ∨ d.huboAnterior = false ∨ 365 ≤ d.diasDesdeLaAnterior

instance (d : Disolucion) : Decidable d.PermitidaPorPlazo :=
  inferInstanceAs (Decidable (_ ∨ _ ∨ _))

/-- [CE 115] [CE 116.5] Mientras esté declarado un estado del art. 116 no puede disolverse el
Congreso; la disolución que solo afecta al Senado no está alcanzada por esa prohibición. -/
def Disolucion.PermitidaPorEstado (d : Disolucion) (c : Coyuntura) : Prop :=
  d.objeto = .senado ∨ c.estado = none

instance (d : Disolucion) (c : Coyuntura) : Decidable (d.PermitidaPorEstado c) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Contexto en que se propone la disolución. -/
structure Contexto where
  /-- ¿Está en trámite una moción de censura? -/
  censuraEnTramite : Bool := false
  /-- Estados excepcionales y guerra en vigor. -/
  coyuntura : Coyuntura := Coyuntura.normal
  deriving Repr

/-- [CE 115] [CE 116.5] La disolución es posible si se cumplen todos los límites del título. -/
def Disolucion.Posible (d : Disolucion) (cx : Contexto) : Prop :=
  d.BienPropuesta ∧ d.PermitidaPorCensura cx.censuraEnTramite ∧ d.PermitidaPorPlazo ∧
    d.PermitidaPorEstado cx.coyuntura

instance (d : Disolucion) (cx : Contexto) : Decidable (d.Posible cx) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

/-- Disolución del Congreso en circunstancias ordinarias. -/
example :
    Disolucion.Posible
      ⟨.congreso, .presidenteGobierno, true, true, false, true, 400⟩
      ⟨false, Coyuntura.normal⟩ := by
  decide

/-- Con una moción de censura en trámite no cabe proponer la disolución. -/
example :
    ¬ Disolucion.Posible
        ⟨.congreso, .presidenteGobierno, true, true, false, true, 400⟩
        ⟨true, Coyuntura.normal⟩ := by
  decide

/-- Antes de un año desde la disolución anterior no procede otra. -/
example :
    ¬ Disolucion.Posible
        ⟨.cortesGenerales, .presidenteGobierno, true, true, false, true, 200⟩
        ⟨false, Coyuntura.normal⟩ := by
  decide

/-- Salvo el art. 99.5: agotado el plazo de investidura, cabe disolver antes del año. -/
example :
    Disolucion.Posible
      ⟨.cortesGenerales, .presidenteGobierno, true, true, true, true, 200⟩
      ⟨false, Coyuntura.normal⟩ := by
  decide

/-- Con el estado de alarma declarado no puede disolverse el Congreso. -/
example :
    ¬ Disolucion.Posible
        ⟨.congreso, .presidenteGobierno, true, true, false, true, 400⟩
        ⟨false, { estado := some .alarma }⟩ := by
  decide

/-- Con el estado de alarma declarado sí puede disolverse solo el Senado. -/
example :
    Disolucion.Posible
      ⟨.senado, .presidenteGobierno, true, true, false, true, 400⟩
      ⟨false, { estado := some .alarma }⟩ := by
  decide

/-- [CE 115.2] Con una moción de censura en trámite no puede presentarse la propuesta de disolución. -/
theorem con_censura_en_tramite_no_hay_disolucion (d : Disolucion) (cx : Contexto)
    (h : cx.censuraEnTramite = true) : ¬ d.Posible cx := by
  intro hP
  have hFalse : cx.censuraEnTramite = false := hP.2.1
  rw [h] at hFalse
  exact Bool.noConfusion hFalse

/-- [CE 115.3] Dentro del año siguiente a la disolución anterior no procede otra, salvo el art. 99.5.
-/
theorem en_el_anio_siguiente_no_hay_disolucion (d : Disolucion) (cx : Contexto)
    (h99 : d.porArt99_5 = false) (hanterior : d.huboAnterior = true)
    (hdias : d.diasDesdeLaAnterior < 365) : ¬ d.Posible cx := by
  intro hP
  rcases hP.2.2.1 with h995 | hSin | hDias
  · exact absurd h995 (by simp [h99])
  · exact absurd hanterior (by simp [hSin])
  · exact absurd hDias (Nat.not_le.mpr hdias)

/-- [CE 116.5] Con un estado del art. 116 declarado no puede disolverse el Congreso ni las Cortes
Generales; solo cabe la disolución que afecte únicamente al Senado. -/
theorem con_estado_excepcional_no_se_disuelve_el_congreso (d : Disolucion) (cx : Contexto)
    (he : cx.coyuntura.estado ≠ none) (ho : d.objeto ≠ .senado) : ¬ d.Posible cx := by
  intro hP
  rcases hP.2.2.2 with hSenado | hSinEstado
  · exact ho hSenado
  · exact he hSinEstado

/-- [CE 115.3] El art. 99.5 permite la disolución aunque no haya transcurrido el año. -/
theorem el_art99_5_levanta_el_plazo (d : Disolucion) (h : d.porArt99_5 = true) :
    d.PermitidaPorPlazo := Or.inl h

/-! ## Art. 116: estados de alarma, excepción y sitio -/

/-- [CE 116.1] Una ley orgánica regula los estados de alarma, excepción y sitio y las competencias y
limitaciones correspondientes. -/
def ReservaEstadosExcepcionales (t : TipoNorma) : Prop := t = .leyOrganica

instance (t : TipoNorma) : Decidable (ReservaEstadosExcepcionales t) :=
  inferInstanceAs (Decidable (_ = _))

example : ReservaEstadosExcepcionales .leyOrganica := by decide
example : ¬ ReservaEstadosExcepcionales .leyOrdinaria := by decide

/-- [CE 116.2] [CE 116.3] [CE 116.4] Quién declara cada estado: el Gobierno por decreto en la alarma
y en la excepción, y el Congreso de los Diputados en el sitio. -/
def Declarante : EstadoExcepcional → Organo
  | .alarma => .gobierno
  | .excepcion => .gobierno
  | .sitio => .camara .congreso

example : Declarante .alarma = .gobierno := by decide
example : Declarante .excepcion = .gobierno := by decide
example : Declarante .sitio = .camara .congreso := by decide

/-- [CE 116.2] [CE 116.3] [CE 116.4] Plazo máximo que fija la Constitución para cada estado, sin
prórroga: quince días la alarma, treinta la excepción. El estado de sitio no tiene plazo
constitucional, porque el Congreso determina su duración. -/
def DuracionMaxima : EstadoExcepcional → Option Plazo
  | .alarma => some (Plazo.dias 15)
  | .excepcion => some (Plazo.dias 30)
  | .sitio => none

example : DuracionMaxima .alarma = some (Plazo.dias 15) := by decide
example : DuracionMaxima .excepcion = some (Plazo.dias 30) := by decide
example : DuracionMaxima .sitio = none := by decide

/-- [CE 116.2] Declaración del estado de alarma. -/
structure Alarma where
  /-- ¿Se acordó en Consejo de Ministros? -/
  acuerdoConsejo : Bool
  /-- Plazo de la declaración, en días. -/
  duracion : Nat
  /-- ¿Se dio cuenta al Congreso, reunido inmediatamente al efecto? -/
  cuentaAlCongreso : Bool
  /-- ¿El decreto determina el ámbito territorial? -/
  ambitoDeterminado : Bool
  /-- ¿Autorizó el Congreso la prórroga del plazo? -/
  autorizoProrroga : Bool := false
  deriving Repr

/-- [CE 116.2] El estado de alarma lo declara el Gobierno mediante decreto acordado en Consejo de
Ministros, por un plazo máximo de quince días, dando cuenta al Congreso de los Diputados, reunido
inmediatamente al efecto, y con el ámbito territorial determinado por el decreto. -/
def Alarma.Conforme (a : Alarma) : Prop :=
  a.acuerdoConsejo = true ∧ a.cuentaAlCongreso = true ∧ a.ambitoDeterminado = true ∧
    a.duracion ≤ 15

instance (a : Alarma) : Decidable a.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

example :
    Alarma.Conforme
      { acuerdoConsejo := true, duracion := 15, cuentaAlCongreso := true,
        ambitoDeterminado := true } := by
  decide
example :
    ¬ Alarma.Conforme
        { acuerdoConsejo := true, duracion := 16, cuentaAlCongreso := true,
          ambitoDeterminado := true } := by
  decide
example :
    ¬ Alarma.Conforme
        { acuerdoConsejo := true, duracion := 10, cuentaAlCongreso := false,
          ambitoDeterminado := true } := by
  decide

/-- [CE 116.2] «Sin cuya autorización no podrá ser prorrogado dicho plazo»: la prórroga del estado de
alarma exige autorización del Congreso. -/
def Alarma.Prorrogable (a : Alarma) : Prop := a.autorizoProrroga = true

instance (a : Alarma) : Decidable a.Prorrogable :=
  inferInstanceAs (Decidable (_ = true))

example : Alarma.Prorrogable ⟨true, 15, true, true, true⟩ := by decide
example : ¬ Alarma.Prorrogable ⟨true, 15, true, true, false⟩ := by decide

/-- [CE 116.3] Declaración del estado de excepción. -/
structure Excepcion where
  /-- ¿Se acordó en Consejo de Ministros? -/
  acuerdoConsejo : Bool
  /-- ¿Hubo autorización previa del Congreso de los Diputados? -/
  autorizacionPreviaCongreso : Bool
  /-- ¿Se determinaron expresamente los efectos del estado? -/
  efectosDeterminados : Bool
  /-- ¿Se determinó el ámbito territorial? -/
  ambitoDeterminado : Bool
  /-- Duración, en días. -/
  duracion : Nat
  deriving Repr

/-- [CE 116.3] El estado de excepción lo declara el Gobierno mediante decreto acordado en Consejo de
Ministros, previa autorización del Congreso de los Diputados; la autorización y proclamación
determinan los efectos, el ámbito territorial y la duración, que no puede exceder de treinta días. -/
def Excepcion.Conforme (e : Excepcion) : Prop :=
  e.acuerdoConsejo = true ∧ e.autorizacionPreviaCongreso = true ∧ e.efectosDeterminados = true ∧
    e.ambitoDeterminado = true ∧ e.duracion ≤ 30

instance (e : Excepcion) : Decidable e.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _))

example : Excepcion.Conforme ⟨true, true, true, true, 30⟩ := by decide
example : ¬ Excepcion.Conforme ⟨true, true, true, true, 31⟩ := by decide
example : ¬ Excepcion.Conforme ⟨true, false, true, true, 10⟩ := by decide

/-- [CE 116.3] El plazo del estado de excepción es prorrogable por otro plazo igual —treinta días— y
con los mismos requisitos que la declaración. -/
def Excepcion.Prorrogable (e : Excepcion) (diasDeProrroga : Nat) : Prop :=
  e.Conforme ∧ diasDeProrroga ≤ 30

instance (e : Excepcion) (d : Nat) : Decidable (e.Prorrogable d) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Excepcion.Prorrogable ⟨true, true, true, true, 30⟩ 30 := by decide
example : ¬ Excepcion.Prorrogable ⟨true, true, true, true, 30⟩ 31 := by decide

/-- [CE 116.4] Declaración del estado de sitio. -/
structure Sitio where
  /-- ¿Lo propuso exclusivamente el Gobierno? -/
  propuestaExclusivaGobierno : Bool
  /-- Votación del Congreso de los Diputados. -/
  votacion : Votacion
  /-- ¿El Congreso determinó el ámbito territorial, la duración y las condiciones? -/
  determinadosPorElCongreso : Bool
  deriving Repr

/-- [CE 116.4] El estado de sitio lo declara la mayoría absoluta del Congreso de los Diputados, a
propuesta exclusiva del Gobierno, y el Congreso determina su ámbito territorial, duración y
condiciones. -/
def Sitio.Conforme (s : Sitio) : Prop :=
  s.propuestaExclusivaGobierno = true ∧ Mayoria.absoluta.Alcanza s.votacion ∧
    s.determinadosPorElCongreso = true

instance (s : Sitio) : Decidable s.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example :
    Sitio.Conforme ⟨true, { miembros := 350, aFavor := 176, enContra := 174 }, true⟩ := by decide
example :
    ¬ Sitio.Conforme ⟨true, { miembros := 350, aFavor := 175, enContra := 175 }, true⟩ := by decide

/-- Con mayoría simple pero no absoluta, el Congreso no declara el estado de sitio. -/
example :
    ¬ Sitio.Conforme ⟨true, { miembros := 350, aFavor := 160, enContra := 100 }, true⟩ := by decide
example :
    ¬ Sitio.Conforme ⟨false, { miembros := 350, aFavor := 350, enContra := 0 }, true⟩ := by decide

/-- [CE 116.4] El estado de sitio exige la mayoría absoluta del Congreso: la unanimidad del Senado no
lo declara. -/
theorem el_sitio_exige_mayoria_absoluta_del_congreso (s : Sitio) (h : s.Conforme) :
    Mayoria.absoluta.Alcanza s.votacion := h.2.1

/-- [CE 116.5] Situación del Congreso durante la vigencia de un estado excepcional. -/
structure CongresoBajoEstado where
  /-- Estado declarado, si lo hay. -/
  estado : Option EstadoExcepcional := none
  /-- ¿Estaba el Congreso en periodo de sesiones? -/
  enPeriodoSesiones : Bool := true
  /-- ¿Se disolvió el Congreso? -/
  disuelto : Bool := false
  /-- ¿Quedaron automáticamente convocadas las Cámaras? -/
  convocadas : Bool := true
  /-- ¿Se interrumpió el funcionamiento del Congreso? -/
  interrumpido : Bool := false
  deriving Repr

/-- [CE 116.5] Mientras esté declarado alguno de los estados del artículo no puede procederse a la
disolución del Congreso, las Cámaras quedan automáticamente convocadas si no estaban en periodo de
sesiones y no puede interrumpirse su funcionamiento ni el de los demás poderes constitucionales. -/
def CongresoBajoEstado.Conforme (c : CongresoBajoEstado) : Prop :=
  (c.estado = none ∨ c.disuelto = false) ∧
    (c.estado = none ∨ c.enPeriodoSesiones = true ∨ c.convocadas = true) ∧
      (c.estado = none ∨ c.interrumpido = false)

instance (c : CongresoBajoEstado) : Decidable c.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- Estado de alarma vigente, sin disolución y con las Cámaras convocadas: conforme. -/
example : CongresoBajoEstado.Conforme ⟨some .alarma, false, false, true, false⟩ := by decide
/-- Estado de alarma vigente con el Congreso disuelto: no conforme. -/
example : ¬ CongresoBajoEstado.Conforme ⟨some .alarma, true, true, true, false⟩ := by decide
/-- Estado de sitio vigente con el funcionamiento del Congreso interrumpido: no conforme. -/
example : ¬ CongresoBajoEstado.Conforme ⟨some .sitio, true, true, true, true⟩ := by decide

/-- [CE 116.5] Fuera de los estados del artículo, el Congreso puede disolverse y las Cámaras no
necesitan convocatoria automática. -/
theorem sin_estado_no_hay_limite (c : CongresoBajoEstado) (h : c.estado = none) :
    c.Conforme := by
  simp [CongresoBajoEstado.Conforme, h]

/-- [CE 116.5] Titular de las competencias del Congreso. -/
inductive TitularCompetencias where
  | elCongreso
  | diputacionPermanente
  deriving Repr, DecidableEq

/-- [CE 116.5] Disuelto el Congreso o expirado su mandato, las competencias del Congreso las asume su
Diputación Permanente. -/
def titularCompetencias (disuelto mandatoExpirado : Bool) : TitularCompetencias :=
  if disuelto || mandatoExpirado then .diputacionPermanente else .elCongreso

example : titularCompetencias true false = .diputacionPermanente := by decide
example : titularCompetencias false true = .diputacionPermanente := by decide
example : titularCompetencias false false = .elCongreso := by decide

/-- [CE 116.5] Con el Congreso disuelto, sus competencias pasan a la Diputación Permanente. -/
theorem congreso_disuelto_diputacion_permanente :
    titularCompetencias true true = .diputacionPermanente := by decide

/-- [CE 116.6] Efecto de la declaración de un estado sobre el principio de responsabilidad. -/
inductive EfectoResponsabilidad where
  | seMantiene
  | seSuspende
  deriving Repr, DecidableEq

/-- [CE 116.6] La declaración de los estados de alarma, excepción y sitio no modifica el principio de
responsabilidad del Gobierno y de sus agentes. -/
def EfectoResponsabilidad.De (_ : EstadoExcepcional) : EfectoResponsabilidad := .seMantiene

theorem ningun_estado_suspende_la_responsabilidad (e : EstadoExcepcional) :
    EfectoResponsabilidad.De e ≠ .seSuspende := by
  cases e <;> decide

/-! ## Propuestas para el núcleo -/

/-!
* `Mocion`, `Fase`, `Paso` y `transicion`: el procedimiento de la moción de censura lo reutilizan los
  arts. 114 y 115.2, y es el mismo esquema que la investidura del art. 99 (`TituloIV`). Convendría un
  `Nucleo/Investidura.lean` con `Candidato`, el procedimiento de investidura y el de censura.
* `ViaNombramiento` y `Nombramiento`: el nombramiento del Presidente del Gobierno interesa a los
  arts. 99, 114 y 115; encaja como tipo del núcleo.
* `Nucleo/Tiempo.lean` solo tiene `DentroDeDias` («dentro de un plazo»). El art. 113.3 necesita lo
  contrario —«no antes de cinco días»—, y lo mismo el art. 99.3 con las cuarenta y ocho horas:
  convendría añadir `AlMenosDias inicio fin n := inicio + n ≤ fin`, que aquí se escribe a mano.
* `Disolucion` y `Contexto` podrían compartirse con el Título II (disolución de las Cámaras por el
  Rey) y el Título IV (art. 99.5), que hoy no tienen un tipo común de disolución.
-/

end LeyEspanola.CE.TituloV
