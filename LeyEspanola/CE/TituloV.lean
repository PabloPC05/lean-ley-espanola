import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.Calendario
import LeyEspanola.CE.Estructura
import LeyEspanola.CE.TituloIV

/-!
# Título V. De las relaciones entre el Gobierno y las Cortes Generales (arts. 108-116)

Se formaliza:
* la responsabilidad solidaria del Gobierno ante el Congreso ([CE 108]);
* el requerimiento de información y ayuda por las Cámaras y sus Comisiones ([CE 109]);
* la reclamación de presencia de los miembros del Gobierno ([CE 110.1]) y su acceso a las sesiones
  ([CE 110.2]);
* la sujeción a interpelaciones y preguntas y el tiempo mínimo semanal del Reglamento ([CE 111.1]), y
  la moción consecuencia de interpelación: quién la presenta, su congruencia con la interpelación y su
  plazo ([CE 111.2]);
* la cuestión de confianza: quién la plantea y con qué mayoría se entiende otorgada ([CE 112]);
* la moción de censura como procedimiento con pasos: requisitos ([CE 113.2]), espera de cinco días
  y mociones alternativas ([CE 113.3]), adopción por mayoría absoluta ([CE 113.1]) y bloqueo de los
  signatarios de una moción rechazada ([CE 113.4]), que impide que la reiterada llegue a votarse;
* los efectos de la negativa de confianza ([CE 114.1]) y de la moción de censura adoptada
  ([CE 114.2]);
* la disolución de las Cámaras: requisitos y sujeto de la propuesta ([CE 115.1]), límite de la
  moción de censura en trámite ([CE 115.2]) y plazo del año ([CE 115.3]);
* los estados de alarma, excepción y sitio: quién los declara, plazos y prórrogas ([CE 116.2],
  [CE 116.3], [CE 116.4]), la prohibición de disolver el Congreso y la asunción de competencias por
  la Diputación Permanente ([CE 116.5]) y la subsistencia de la responsabilidad ([CE 116.6]), con la
  reserva de ley orgánica del [CE 116.1].

No formalizado:
* ninguno de los apartados del título. Los enunciados que no llevan mayoría ni plazo se formalizan
  como reglas de atribución (quién puede requerir, quién tiene acceso, quién declara cada estado).

Simplificaciones:
* El tiempo se cuenta en días (`Dia`). Los plazos en meses o años no se convierten en constantes: su
  cómputo es un parámetro (`diasPorAnio` en el art. 115.3) o se cuenta de fecha a fecha con el
  `Calendario` que se pasa (los dos meses del art. 99.5, Reglamento del Congreso, art. 90.1).
  Caso: una disolución decretada el 15 de febrero de 2024 y otra propuesta el 14 de febrero de 2025:
  han pasado 365 días, que bastan con `diasPorAnio = 365`, pero no el año de fecha a fecha, porque 2024
  fue bisiesto y el año se cumple el 15 de febrero de 2025.
  Fuente: Sinopsis del art. 115 (https://constitucion.congreso.es/detalle-articulo?numero=115): el año
  se cuenta desde la disolución anterior y no desde la constitución de la nueva Cámara; ninguna fuente
  admitida fija cómo se cuenta un año en días. Reglamento del Congreso, art. 90.1, para los meses.
* `Candidato` es el mismo tipo que el de la investidura del art. 99 (`TituloIV.Candidato`), porque
  los arts. 114.1 y 114.2 remiten a ese procedimiento, y `Proceso` y `Propuesta` se toman de
  `TituloIV` para no duplicar el procedimiento de investidura.
  Caso: el candidato de una moción de censura adoptada es el mismo sujeto que el de la investidura del
  art. 99: su nombramiento no vuelve a pasar por la votación de investidura, pero las mayorías y el
  procedimiento son los mismos tipos.
  Fuente: CE 99, 113 y 114; `TituloIV` (arts. 99 y 114.2), que es de donde se toman los tipos.
* La votación se reduce a sus votos a favor, en contra y abstenciones: las mayorías se cuentan sobre
  los miembros de derecho (`Nucleo/Votacion.lean`), que son los diputados de pleno derecho en el momento
  de la votación y no el número legal de escaños.
  Caso: un Congreso de 350 escaños con tres diputados suspendidos que no votan: la mayoría absoluta se
  mide sobre 347 (hacen falta 174 votos) y no sobre 350 (176).
  Fuente: Sinopsis del art. 113 (https://constitucion.congreso.es/detalle-articulo?numero=113): la
  mayoría absoluta se calcula «sobre el número efectivo, y no sobre el teórico, de diputados» y
  «siempre sobre los Diputados de pleno derecho»; Reglamento del Congreso, arts. 169.3, 177.5 y 204.4;
  LOPJ, art. 567.2. (El
  art. 174.5, en su redacción de 2025, escribe «mayoría simple de los miembros de la Cámara» para la
  cuestión de confianza; la Sinopsis del art. 112 lee la mayoría simple como «más votos a favor que en
  contra», que es la que usa `Mayoria.simple`.)
* El «periodo de sesiones» del art. 113.4 se identifica con un número. El Reglamento del Congreso
  imputa al período siguiente el de la moción presentada entre períodos (art. 179), y así se anota en
  el campo `sesion` de cada moción.
  Caso: una moción rechazada presentada el 15 de enero se imputa al período febrero-junio, de modo que
  sus firmantes no pueden firmar otra hasta septiembre; presentada el 15 de octubre, consume el período
  septiembre-diciembre y pueden volver a firmar en febrero.
  Fuente: Reglamento del Congreso, art. 179: «la presentada en período entre sesiones se imputará al
  siguiente período de sesiones»; Sinopsis del art. 113, que no define el período de sesiones.
-/

namespace LeyEspanola.CE.TituloV

open LeyEspanola

/-- Candidato a la Presidencia del Gobierno: el mismo tipo que el de la investidura del art. 99. -/
abbrev Candidato := LeyEspanola.CE.TituloIV.Candidato

/-- Diputado del Congreso. Se identifica con un número. -/
abbrev Diputado := Nat

/-- Criterios del Título IV: los necesita el desenlace del art. 99.5, que se apoya en el procedimiento
de investidura y no en las bifurcaciones de este título. -/
abbrev CriteriosDeLaInvestidura := LeyEspanola.CE.TituloIV.Criterios

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 111.1: «los Reglamentos establecerán un tiempo mínimo semanal». El Reglamento del Congreso
  reserva dos horas cada semana con sesión ordinaria del Pleno (art. 191) y el del Senado, sesenta
  minutos en cada sesión plenaria (art. 165). `true` = el tiempo por sesión satisface el mínimo semanal
  del apartado (lectura adoptada); `false` = no lo satisface, porque no se fija por semana.
  Caso: los sesenta minutos por sesión plenaria del Senado: con la lectura adoptada cumplen el
  apartado; con la otra, no, porque no hay un tiempo mínimo semanal.
  Fuente: Reglamento del Senado, art. 165 («en cada sesión plenaria se dedicarán al menos sesenta
  minutos al desarrollo de preguntas, a no ser que el orden del día esté enteramente reservado a otros
  temas»); Reglamento del Congreso, art. 191; Sinopsis del art. 111
  (https://constitucion.congreso.es/detalle-articulo?numero=111), que da el mandato por cumplido con
  las dos fórmulas («se cumple al preverse» en los arts. 191 RC y 165 RS). -/
  tiempoPorSesionSatisfaceElMinimoSemanal : Bool := true

/-! ## Art. 108: responsabilidad política del Gobierno -/

/-- [CE 108] Responsabilidad política del Gobierno. -/
structure ResponsabilidadGobierno where
  /-- Cámara ante la que se responde. -/
  camara : Camara
  /-- ¿Responde todo el Gobierno, y no cada miembro por separado? Es el dato que el precepto afirma
  con el adverbio «solidariamente». -/
  solidaria : Bool
  deriving Repr, DecidableEq

/-- [CE 108] El Gobierno responde solidariamente en su gestión política ante el Congreso de los
Diputados, no ante el Senado. -/
def ResponsabilidadGobierno.Conforme (r : ResponsabilidadGobierno) : Prop :=
  r.camara = .congreso ∧ r.solidaria = true

instance (r : ResponsabilidadGobierno) : Decidable r.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ResponsabilidadGobierno.Conforme ⟨.congreso, true⟩ := by decide
example : ¬ ResponsabilidadGobierno.Conforme ⟨.senado, true⟩ := by decide
example : ¬ ResponsabilidadGobierno.Conforme ⟨.congreso, false⟩ := by decide

/-- [CE 108] La responsabilidad política del Gobierno se exige ante el Congreso y es solidaria: no se
responde ante el Senado. -/
theorem no_se_responde_ante_el_senado (r : ResponsabilidadGobierno) (h : r.Conforme) :
    r.camara = .congreso := h.1

/-- [CE 108] La responsabilidad es solidaria: no es una responsabilidad individual de cada miembro. -/
theorem la_responsabilidad_es_solidaria (r : ResponsabilidadGobierno) (h : r.Conforme) :
    r.solidaria = true := h.2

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
  deriving Repr, DecidableEq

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

/-- [CE 110] Sujetos a efectos de la presencia reclamada y del acceso a las sesiones. -/
inductive Sujeto where
  | miembroDelGobierno
  /-- Cualquier otro sujeto, sobre el que el artículo no se pronuncia. -/
  | otro
  deriving Repr, DecidableEq

/-- [CE 110.1] Reclamación de presencia. -/
structure Reclamacion where
  solicitante : Solicitante
  /-- Persona cuya presencia se reclama. -/
  requerido : Sujeto
  deriving Repr, DecidableEq

/-- [CE 110.1] Las Cámaras y sus Comisiones pueden reclamar la presencia de los miembros del Gobierno.
Interpretación: el predicado describe el supuesto que el apartado afirma —la reclamación de un miembro
del Gobierno— y no niega que las Cámaras puedan reclamar la presencia de otras personas: el art. 109
permite requerir a las autoridades y funcionarios, el art. 76.2 hace obligatoria la comparecencia ante
las comisiones de investigación y los Reglamentos de las Cámaras regulan otras comparecencias
(Reglamento del Congreso, arts. 44.3, 44.4 y 202.3). El apartado no se pronuncia sobre ellas.
Caso: una comisión del Senado cita a un secretario de Estado: no es «un miembro del Gobierno» y el
predicado devuelve `False`, que aquí solo quiere decir que este apartado no lo prevé, no que lo prohíba.
Fuente: Sinopsis del art. 110 (https://constitucion.congreso.es/detalle-articulo?numero=110): las
Cámaras «también pueden requerir a autoridades y funcionarios» (art. 109) y no hay «obligación legal de
comparecer» de los miembros del Gobierno; Reglamento del Congreso, arts. 44.3 y 44.4 (presencia de
autoridades y personal funcionario y comparecencia de otras personas competentes en la materia). -/
def Reclamacion.DeUnMiembroDelGobierno (r : Reclamacion) : Prop :=
  r.requerido = .miembroDelGobierno

instance (r : Reclamacion) : Decidable r.DeUnMiembroDelGobierno :=
  inferInstanceAs (Decidable (_ = _))

example : Reclamacion.DeUnMiembroDelGobierno ⟨.comision .senado, .miembroDelGobierno⟩ := by decide
example : Reclamacion.DeUnMiembroDelGobierno ⟨.camara .congreso, .miembroDelGobierno⟩ := by decide
/-- Reclamada la presencia de otra persona, no es una reclamación del art. 110.1: el caso negativo dice
que este apartado no la prevé, no que la prohíba. -/
example : ¬ Reclamacion.DeUnMiembroDelGobierno ⟨.camara .congreso, .otro⟩ := by decide

/-- [CE 110.2] Facultades que el apartado atribuye a los miembros del Gobierno. -/
inductive FacultadAcceso where
  /-- Acceso a las sesiones de las Cámaras y de sus Comisiones. -/
  | accesoALasSesiones
  /-- Facultad de hacerse oír en ellas. -/
  | hacerseOir
  /-- Solicitar que informen ante la Cámara funcionarios de su Departamento. -/
  | solicitarInformeDeFuncionarios
  deriving Repr, DecidableEq

/-- [CE 110.2] `TieneLaFacultad s f`: el apartado atribuye a los miembros del Gobierno el acceso a las
sesiones de las Cámaras y de sus Comisiones, la facultad de hacerse oír en ellas y la de solicitar que
informen ante las mismas funcionarios de sus Departamentos.
Interpretación: el apartado atribuye esas facultades a los miembros del Gobierno y no dice nada de los
demás sujetos, de modo que el modelo no les niega el acceso: el art. 109 regula el requerimiento de
información y ayuda a autoridades y funcionarios, el art. 76.2 la comparecencia ante las comisiones de
investigación y los Reglamentos de las Cámaras la presencia de otros sujetos (Reglamento del Congreso,
arts. 44.3, 44.4 y 202.3). `TieneLaFacultad .otro _` dice que el precepto no se lo atribuye a él, no que
se lo prohíba.
Caso: un ministro que no es diputado asiste al Pleno y pide la palabra: tiene la facultad de acceso. Un
asesor sin cargo no la tiene por este apartado, aunque el Reglamento pueda admitirlo en sesiones
públicas.
Fuente: Sinopsis del art. 110 (https://constitucion.congreso.es/detalle-articulo?numero=110): los
miembros del Gobierno «tienen acceso a las sesiones de las Cámaras y a sus Comisiones y la facultad de
hacerse oír en ellas», y pedir que informen funcionarios es «una facultad de proponer»; Reglamento del
Congreso, art. 202.3 (los miembros del Gobierno podrán comparecer asistidos de autoridades y personal
funcionario). -/
def TieneLaFacultad : Sujeto → FacultadAcceso → Prop
  | .miembroDelGobierno, _ => True
  | .otro, _ => False

instance (s : Sujeto) (f : FacultadAcceso) : Decidable (TieneLaFacultad s f) := by
  cases s <;> cases f <;> simp only [TieneLaFacultad] <;> infer_instance

example : TieneLaFacultad .miembroDelGobierno .accesoALasSesiones := by decide
example : TieneLaFacultad .miembroDelGobierno .solicitarInformeDeFuncionarios := by decide
/-- El apartado no atribuye la facultad a quien no es miembro del Gobierno: el caso negativo no dice
que se le prohíba el acceso, sino que este apartado no se lo atribuye. -/
example : ¬ TieneLaFacultad .otro .accesoALasSesiones := by decide

/-- [CE 110.2] Las tres facultades del apartado —acceso a las sesiones, hacerse oír y solicitar el
informe de los funcionarios del Departamento— alcanzan al miembro del Gobierno. -/
theorem el_miembro_del_gobierno_tiene_las_tres_facultades :
    TieneLaFacultad .miembroDelGobierno .accesoALasSesiones ∧
      TieneLaFacultad .miembroDelGobierno .hacerseOir ∧
        TieneLaFacultad .miembroDelGobierno .solicitarInformeDeFuncionarios := by
  decide

/-! ## Art. 111: interpelaciones y preguntas -/

/-- [CE 111.1] Sujetos sometidos a interpelaciones y preguntas. -/
inductive Interpelado where
  /-- El Gobierno. -/
  | gobierno
  /-- Cada uno de sus miembros. -/
  | miembroDelGobierno
  /-- Cualquier otro sujeto, sobre el que el apartado no se pronuncia. -/
  | otro
  deriving Repr, DecidableEq

/-- [CE 111.1] El Gobierno y cada uno de sus miembros están sometidos a las interpelaciones y preguntas
que se formulen en las Cámaras.
Interpretación: el predicado describe el deber que el apartado impone al Gobierno y a sus miembros y no
niega que otros sujetos puedan estar sometidos a preguntas por otras vías (los Reglamentos de las
Cámaras lo regulan); el apartado no se pronuncia sobre ellos.
Caso: un diputado pregunta a la Presidenta del Congreso sobre un asunto de su Cámara: el art. 111.1 no
la obliga, porque no es una pregunta al Gobierno; puede ser requerida por otras vías (comparecencias,
Reglamento del Congreso, art. 44.4).
Fuente: Sinopsis del art. 111 (https://constitucion.congreso.es/detalle-articulo?numero=111), que trata
solo del Gobierno; Reglamento del Congreso, art. 185 («las diputadas y los diputados podrán formular
preguntas al Gobierno y a sus miembros»); Reglamento del Senado, art. 160.1. -/
def SometidoAInterpelaciones : Interpelado → Prop
  | .gobierno | .miembroDelGobierno => True
  | .otro => False

instance : DecidablePred SometidoAInterpelaciones := fun i => by
  cases i <;> simp only [SometidoAInterpelaciones] <;> infer_instance

example : SometidoAInterpelaciones .gobierno := by decide
example : SometidoAInterpelaciones .miembroDelGobierno := by decide

/-- [CE 111.1] El deber alcanza tanto al Gobierno como a cada uno de sus miembros, no solo al primero. -/
theorem el_deber_alcanza_a_cada_miembro :
    SometidoAInterpelaciones .gobierno ∧ SometidoAInterpelaciones .miembroDelGobierno := by
  decide

/-- [CE 111.1] Reglamento de una Cámara en lo relativo a interpelaciones y preguntas. -/
structure ReglamentoCamara where
  /-- Minutos que se reservan a esta clase de debate. -/
  minutos : Nat
  /-- ¿El tiempo se reserva en cada sesión plenaria en lugar de cada semana? Así lo hace el Reglamento
  del Senado (art. 165); el del Congreso reserva dos horas por semana (art. 191). -/
  porSesion : Bool := false
  deriving Repr, DecidableEq

/-- [CE 111.1] «Para esta clase de debate los Reglamentos establecerán un tiempo mínimo semanal»: un
Reglamento que no reserve tiempo alguno no cumple, y tampoco el que reserve más minutos de los que tiene
una semana.
Interpretación: el tiempo se mide en minutos, que es como lo cuentan los Reglamentos, y no en días de la
semana; si el tiempo reservado por sesión plenaria satisface el mínimo semanal es el criterio
`tiempoPorSesionSatisfaceElMinimoSemanal`.
Caso: el Reglamento del Congreso reserva dos horas semanales (120 minutos, que cumplen el apartado) y
el del Senado sesenta minutos por sesión plenaria: con la lectura adoptada también cumple; con la otra,
no, porque no se fija por semana.
Fuente: Reglamento del Congreso, art. 191 («las semanas en que exista sesión ordinaria del Pleno se
dedicarán, por regla general, dos horas como tiempo mínimo, a preguntas e interpelaciones»); Reglamento
del Senado, art. 165 («en cada sesión plenaria se dedicarán al menos sesenta minutos al desarrollo de
preguntas, a no ser que el orden del día esté enteramente reservado a otros temas»); Sinopsis del
art. 111 (https://constitucion.congreso.es/detalle-articulo?numero=111), que da el mandato por cumplido
con las dos fórmulas y no utiliza la unidad «días de la semana».
Simplificación: el art. 165 del Reglamento del Senado reserva esos sesenta minutos «al desarrollo de
preguntas» y no a las interpelaciones, que el art. 111.1 nombra también y que los arts. 170, 172 y 173
del mismo Reglamento regulan sin tiempo mínimo garantizado (el art. 171 fue suprimido por la reforma de
12 de noviembre de 2025). El modelo da un solo quantum a «esta clase de debate» y no distingue los dos
instrumentos.
Caso: el Senado no fija tiempo mínimo semanal a las interpelaciones; el modelo lo da por cumplido con
los sesenta minutos de preguntas.
Fuente: Reglamento del Senado, arts. 165, 170, 172 y 173; Sinopsis del art. 111
(https://constitucion.congreso.es/detalle-articulo?numero=111). -/
def ReglamentoCamara.CumpleTiempoMinimo (c : Criterios) (r : ReglamentoCamara) : Prop :=
  0 < r.minutos ∧ r.minutos ≤ 7 * 24 * 60 ∧
    (r.porSesion = false ∨ c.tiempoPorSesionSatisfaceElMinimoSemanal = true)

instance (c : Criterios) (r : ReglamentoCamara) : Decidable (r.CumpleTiempoMinimo c) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- El Reglamento del Congreso reserva dos horas semanales a preguntas e interpelaciones. -/
example : ReglamentoCamara.CumpleTiempoMinimo {} ⟨120, false⟩ := by decide
/-- El del Senado reserva sesenta minutos en cada sesión plenaria. -/
example : ReglamentoCamara.CumpleTiempoMinimo {} ⟨60, true⟩ := by decide
/-- Con la otra lectura, un tiempo por sesión no satisface el mínimo semanal del apartado. -/
example :
    ¬ ReglamentoCamara.CumpleTiempoMinimo { tiempoPorSesionSatisfaceElMinimoSemanal := false }
        ⟨60, true⟩ := by
  decide
/-- Una semana entera cabe; un minuto más ya no es un tiempo semanal. -/
example : ReglamentoCamara.CumpleTiempoMinimo {} ⟨10080, false⟩ := by decide
example : ¬ ReglamentoCamara.CumpleTiempoMinimo {} ⟨10081, false⟩ := by decide

/-- [CE 111.1] Un Reglamento que no reserva tiempo semanal a las interpelaciones y preguntas incumple el
apartado. -/
theorem sin_tiempo_semanal_no_hay_reglamento_conforme (c : Criterios) :
    ¬ ReglamentoCamara.CumpleTiempoMinimo c ⟨0, false⟩ := by
  simp [ReglamentoCamara.CumpleTiempoMinimo]

/-- [CE 111.2] Tipo de moción que puede seguir a una interpelación. -/
inductive TipoMocion where
  /-- Moción en la que la Cámara manifiesta su posición. -/
  | dePosicion
  /-- Moción de censura del art. 113. -/
  | deCensura
  deriving Repr, DecidableEq

/-- [CE 111.2] Toda interpelación podrá dar lugar a una moción en la que la Cámara manifieste su
posición: la de posición no produce ningún efecto sobre la continuidad del Gobierno. La de censura
tampoco por su sola presentación: solo la adoptada hace cesar al Gobierno e inviste a su candidato
([CE 114.2]). -/
def TipoMocion.ProduceCeseOInvestidura (adoptada : Bool) : TipoMocion → Prop
  | .dePosicion => False
  | .deCensura => adoptada = true

instance (a : Bool) : DecidablePred (TipoMocion.ProduceCeseOInvestidura a) := fun m => by
  cases m <;> simp only [TipoMocion.ProduceCeseOInvestidura] <;> infer_instance

example : ¬ TipoMocion.ProduceCeseOInvestidura true .dePosicion := by decide
example : TipoMocion.ProduceCeseOInvestidura true .deCensura := by decide

/-- [CE 111.2] Moción consecuencia de interpelación: la que la Cámara puede aprobar para manifestar su
posición tras una interpelación. -/
structure MocionConsecuencia where
  /-- ¿La presentan el interpelante o el grupo parlamentario al que pertenece? -/
  delInterpelante : Bool
  /-- ¿Es congruente con la interpelación que la precede? -/
  congruente : Bool
  /-- Días transcurridos desde la sustanciación de la interpelación ante el Pleno. -/
  diasDesdeElDebate : Nat
  deriving Repr, DecidableEq

/-- [CE 111.2] La moción con la que la Cámara manifiesta su posición tras una interpelación solo cabe
si la presenta el interpelante —o su grupo parlamentario—, es congruente con la interpelación y se
presenta no más tarde del día siguiente al debate.
Interpretación: la Constitución no regula el trámite y lo dejan a los Reglamentos, que coinciden en
las tres condiciones; el modelo las toma de ellos como contenido del «podrá dar lugar a una moción».
«No más tarde del día siguiente» se cuenta en días desde el debate: el mismo día es cero y el día
siguiente, uno.
Caso: una interpelación sobre política sanitaria que da lugar a una moción del mismo grupo, congruente
con ella y presentada al día siguiente: cabe. La misma moción presentada por un grupo que no interpeló,
o dos días después, o pidiendo algo distinto de lo interpelado, no cabe.
Fuente: Reglamento del Congreso, art. 184.2 («el grupo parlamentario interpelante o aquel al que
pertenezca el diputado o diputada firmante de la interpelación, deberá presentar la moción en el día
siguiente al de la sustanciación de aquélla ante el Pleno […] La Mesa admitirá la moción si es
congruente con la interpelación»); Reglamento del Senado, art. 173.2 («no más tarde del día siguiente
al debate, el interpelante o el Grupo parlamentario al que pertenezca podrá presentar una moción
consecuencia de interpelación que deberá ser congruente con esta»); Sinopsis del art. 111
(https://constitucion.congreso.es/detalle-articulo?numero=111). -/
def MocionConsecuencia.Cabe (m : MocionConsecuencia) : Prop :=
  m.delInterpelante = true ∧ m.congruente = true ∧ m.diasDesdeElDebate ≤ 1

instance (m : MocionConsecuencia) : Decidable m.Cabe :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : MocionConsecuencia.Cabe ⟨true, true, 1⟩ := by decide
/-- El mismo día del debate también cabe: el plazo es «no más tarde del día siguiente». -/
example : MocionConsecuencia.Cabe ⟨true, true, 0⟩ := by decide
/-- Presentada por un grupo que no interpeló: no cabe. -/
example : ¬ MocionConsecuencia.Cabe ⟨false, true, 1⟩ := by decide
/-- Sin congruencia con la interpelación, la Mesa no la admite: no cabe. -/
example : ¬ MocionConsecuencia.Cabe ⟨true, false, 0⟩ := by decide
/-- Presentada dos días después del debate: fuera de plazo. -/
example : ¬ MocionConsecuencia.Cabe ⟨true, true, 2⟩ := by decide

/-- [CE 111.2] Sin congruencia con la interpelación no hay moción consecuencia de interpelación,
aunque la presenten los interpelantes en plazo. -/
theorem sin_congruencia_no_hay_mocion_consecuencia (m : MocionConsecuencia)
    (h : m.congruente = false) : ¬ m.Cabe := by
  intro hc
  have hcong : m.congruente = true := hc.2.1
  rw [h] at hcong
  exact Bool.noConfusion hcong

/-- [CE 111.2] Presentada más tarde del día siguiente al debate, la moción no cabe aunque sea
congruente y la presenten los interpelantes. -/
theorem fuera_de_plazo_no_hay_mocion_consecuencia (m : MocionConsecuencia)
    (h : 1 < m.diasDesdeElDebate) : ¬ m.Cabe := by
  intro hc
  have hle : m.diasDesdeElDebate ≤ 1 := hc.2.2
  omega

/-- [CE 111.2] [CE 113.1] [CE 114.2] La mera presentación de una moción de censura no hace cesar al
Gobierno ni inviste a nadie: hace falta que el Congreso la adopte por mayoría absoluta. -/
theorem la_censura_presentada_no_hace_cesar :
    ¬ TipoMocion.ProduceCeseOInvestidura false .deCensura := by
  decide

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

/-- [CE 112] La confianza se entiende otorgada cuando vota a favor de la misma la mayoría simple de los
Diputados.
Interpretación: «mayoría simple de los Diputados» se lee como más votos a favor que en contra, que es
la mayoría que cuenta `Mayoria.simple`; las abstenciones no suman ni restan, porque la confianza no se
mide sobre los miembros de la Cámara.
Caso: 120 votos a favor, 100 en contra y 130 abstenciones sobre 350 diputados: la confianza se entiende
otorgada, aunque las abstenciones sean más numerosas que los votos a favor.
Fuente: Reglamento del Congreso, art. 174.1 (quién la plantea y ante qué Cámara) y art. 174.5 (mayoría
simple); Sinopsis del art. 112 (https://constitucion.congreso.es/detalle-articulo?numero=112), que lee
la mayoría simple como «más votos a favor que en contra» y no cuenta las abstenciones. -/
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
  /-- [CE 113.2] ¿Ha aceptado el candidato la candidatura? Por defecto se supone que sí: los casos del
  módulo son de candidatos que la aceptaron. -/
  candidatoHaAceptado : Bool := true
  /-- [CE 113.2] Diputados que la proponen. -/
  firmantes : List Diputado
  /-- [CE 113.2] Diputados de pleno derecho del Congreso en el momento de la presentación. -/
  diputados : Nat
  /-- [CE 113.3] Día de presentación. -/
  presentacion : Dia
  /-- [CE 113.4] Periodo de sesiones al que se imputa la moción: el de su presentación o, si se presentó
  entre períodos, el siguiente (Reglamento del Congreso, art. 179). -/
  sesion : Nat
  deriving Repr

/-- [CE 113.2] La moción de censura debe ser propuesta al menos por la décima parte de los Diputados y
ha de incluir un candidato a la Presidencia del Gobierno.
Interpretación: el candidato es un campo obligatorio de la estructura, de modo que una moción sin
candidato no es la del art. 113.2. Los firmantes se cuentan sin repetir —un diputado firma una vez, así
que las repeticiones de un mismo nombre no suman— y la décima parte se compara con los diputados de
pleno derecho del Congreso. El Reglamento añade que el candidato «haya aceptado la candidatura», y ese
dato es el campo `candidatoHaAceptado`.
Caso: con 350 diputados bastan 35 firmantes distintos, y 35 firmas del mismo diputado no bastan; un
candidato que no ha aceptado la candidatura impide que la Mesa admita la moción a trámite.
Fuente: Sinopsis del art. 113 (https://constitucion.congreso.es/detalle-articulo?numero=113), que
recoge la comprobación de firmantes, motivación y candidato por la Mesa (art. 176.1 del Reglamento del
Congreso); Reglamento del Congreso, art. 175.2: la moción ha de incluir «un candidato o candidata a la
Presidencia del Gobierno que haya aceptado la candidatura» y proponerla «al menos, por la décima parte
de la Cámara».

Interpretación: el candidato propuesto no ha de ser Diputado. El art. 113.2 pide «un candidato a la
Presidencia del Gobierno» y el Reglamento le añade solo la aceptación de la candidatura, sin condición
de escaño; por eso `candidato` es un número que no se comprueba contra `firmantes` ni contra la Cámara.
Caso: una moción propuesta por 35 diputados cuyo candidato es un senador o un ciudadano sin cargo está
bien propuesta y, adoptada, le hace Presidente (art. 114.2); si se exigiera la condición de diputado, la
misma moción no se admitiría a trámite.
Fuente: CE 113.2 y Reglamento del Congreso, art. 175.2, que no exigen la condición de diputado; Sinopsis
del art. 113 (https://constitucion.congreso.es/detalle-articulo?numero=113): «en el pasado se teorizó, a
mi juicio sin fundamento, si el candidato debiera ser diputado. Lo cierto es que ya no es solo que tal
limitación no está prevista en ningún sitio [...] sino que la práctica ha arrojado que los candidatos
han sido, en efecto, diputados, pero también un senador e, incluso, ciudadanos que no tenían la
condición de parlamentarios ni ostentaban cargo público o representativo alguno». -/
def Mocion.BienPropuesta (m : Mocion) : Prop :=
  m.candidatoHaAceptado = true ∧ 10 * m.firmantes.eraseDups.length ≥ m.diputados

instance (m : Mocion) : Decidable m.BienPropuesta :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 113.3] La moción de censura no podrá ser votada hasta que transcurran cinco días desde su
presentación. El Reglamento del Congreso precisa que el plazo corre desde la presentación de la primera
moción (art. 177.4) y que se cuenta en días hábiles (art. 90.1).
Interpretación: los cinco días son hábiles, de modo que se cuentan con el `Calendario` que se pasa; los
períodos sin sesiones del art. 90.2 del Reglamento se recogen en el campo `habil` de ese calendario.
Caso: moción presentada un viernes: con días hábiles la votación no cabe antes del viernes de la semana
siguiente (cinco días hábiles después) y con días naturales cabría el miércoles.
Fuente: Reglamento del Congreso, arts. 177.4 («no podrá ser anterior al transcurso de cinco días desde
la presentación de la primera en el Registro General») y 90.1 («los plazos señalados por días en este
Reglamento se computarán en días hábiles»); Sinopsis del art. 113
(https://constitucion.congreso.es/detalle-articulo?numero=113): «resulta aplicable el artículo 90.1 del
Reglamento del Congreso», que computa los plazos por días en días hábiles. -/
def votacionProcede (cal : Calendario) (primera : Mocion) (dia : Dia) : Prop :=
  cal.TranscurridosHabiles primera.presentacion dia 5

instance (cal : Calendario) (primera : Mocion) (dia : Dia) :
    Decidable (votacionProcede cal primera dia) :=
  inferInstanceAs (Decidable (_ ≥ _))

/-- [CE 113.3] En los dos primeros días de dicho plazo podrán presentarse mociones alternativas.
Interpretación: los dos días son hábiles y se cuentan desde el día siguiente a la presentación, que no se
cuenta («dentro de los dos días siguientes a la presentación», Reglamento del Congreso), como en el resto
de plazos por días. El día en que se presenta la alternativa ha de ser además hábil: los «dos días
siguientes» son días de plazo y un día inhábil no lo es, así que el sábado y el domingo no admiten
moción alternativa. El plazo lo fija la Mesa al calificar la primera moción, de modo que el modelo lo
calcula con el `Calendario` que se pasa; los períodos sin sesiones del art. 90.2 del Reglamento se
recogen en el campo `habil` de ese calendario.
Caso: moción presentada un viernes: con días hábiles caben alternativas el lunes y el martes; con días
naturales, el sábado y el domingo, y el lunes ya no. Con el calendario de fines de semana y la primera
moción presentada el viernes 4, el sábado 5 y el domingo 6 caen dentro de los dos días siguientes y, en
cambio, no admiten alternativa; con la sola ventana de días, el sábado contaría como uno de los dos.
Fuente: Reglamento del Congreso, arts. 176.2 («dentro de los dos días siguientes a la presentación de la
moción de censura podrán presentarse mociones alternativas») y 90.1 (los plazos por días se computan en
días hábiles); Sinopsis del art. 113, que aplica el art. 90.1 al cómputo. -/
def Mocion.AdmiteAlternativaEn (m : Mocion) (cal : Calendario) (dia : Dia) : Prop :=
  cal.habil dia = true ∧ cal.DentroDeHabiles m.presentacion dia 2

instance (m : Mocion) (cal : Calendario) (dia : Dia) :
    Decidable (m.AdmiteAlternativaEn cal dia) :=
  inferInstanceAs (Decidable (_ ∧ _))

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

/-- [CE 113.3] La votación no cabe antes de que transcurran cinco días hábiles desde la presentación de
la primera moción: el «transcurso de cinco días» del Reglamento no admite la lectura de los seis. -/
theorem no_antes_de_cinco_dias (cal : Calendario) (primera : Mocion) (dia : Dia)
    (h : votacionProcede cal primera dia) : cal.habilesEntre primera.presentacion dia ≥ 5 := h

/-- Con 350 diputados, 35 firmantes distintos: la décima parte exacta. -/
example :
    Mocion.BienPropuesta
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 0, sesion := 1 } :=
  by decide

/-- Con 350 diputados, 34 firmantes no se alcanza la décima parte. -/
example :
    ¬ Mocion.BienPropuesta
        { candidato := 1, firmantes := List.range 34, diputados := 350, presentacion := 0,
          sesion := 1 } := by
  decide

/-- El mismo diputado repetido treinta y cinco veces no son treinta y cinco diputados: la décima parte se
cuenta sobre firmantes distintos. -/
example :
    ¬ Mocion.BienPropuesta
        { candidato := 1, firmantes := List.replicate 35 7, diputados := 350, presentacion := 0,
          sesion := 1 } := by
  decide

/-- Con días naturales, presentada el día 10 la moción puede votarse el día 15. -/
example :
    votacionProcede Calendario.naturales
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 10,
        sesion := 1 } 15 := by
  decide

/-- Presentada el día 10, no puede votarse el día 14: faltan cinco días. -/
example :
    ¬ votacionProcede Calendario.naturales
        { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 10,
          sesion := 1 } 14 := by
  decide

/-- Con días hábiles y fines de semana, una moción presentada el viernes (día 4) no se vota hasta el
viernes siguiente (día 11); el jueves (día 10) aún no han transcurrido los cinco días hábiles. -/
example :
    votacionProcede Calendario.conFinesDeSemana
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 4,
        sesion := 1 } 11 := by
  decide
example :
    ¬ votacionProcede Calendario.conFinesDeSemana
        { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 4,
          sesion := 1 } 10 := by
  decide

/-- El plazo del art. 177.4 corre desde la presentación de la primera moción, no desde la de la
alternativa: presentada la primera el día 4 y la alternativa el día 8, la votación del día 9 cabe
contada desde la primera y no cabría contada desde la alternativa. -/
example :
    votacionProcede Calendario.naturales
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 4,
        sesion := 1 } 9 := by
  decide
example :
    ¬ votacionProcede Calendario.naturales
        ({ candidato := 2, firmantes := List.range 35, diputados := 350, presentacion := 8,
           sesion := 1 } : Mocion) 9 := by
  decide

/-- Moción alternativa al día siguiente de la presentación: cabe. -/
example :
    Mocion.AdmiteAlternativaEn
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 10,
        sesion := 1 } Calendario.naturales 11 := by
  decide

/-- También el segundo día del plazo: cabe. -/
example :
    Mocion.AdmiteAlternativaEn
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 10,
        sesion := 1 } Calendario.naturales 12 := by
  decide

/-- Presentada un viernes (día 4), la alternativa cabe el lunes (día 7) y el martes (día 8) con días
hábiles, pero no el sábado ni el domingo. -/
example :
    Mocion.AdmiteAlternativaEn
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 4,
        sesion := 1 } Calendario.conFinesDeSemana 8 := by
  decide

/-- El sábado (día 5), dentro de los dos días siguientes pero inhábil, no admite alternativa. -/
example :
    ¬ Mocion.AdmiteAlternativaEn
        { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 4,
          sesion := 1 } Calendario.conFinesDeSemana 5 := by
  decide

/-- Tampoco el domingo (día 6): el segundo día del plazo ha de ser hábil. -/
example :
    ¬ Mocion.AdmiteAlternativaEn
        { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 4,
          sesion := 1 } Calendario.conFinesDeSemana 6 := by
  decide

/-- El mismo día de la presentación no es «de los dos primeros días del plazo»: el plazo corre desde el
día siguiente. -/
example :
    ¬ Mocion.AdmiteAlternativaEn
        { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 10,
          sesion := 1 } Calendario.naturales 10 := by
  decide

/-- El tercer día del plazo: ya no cabe. -/
example :
    ¬ Mocion.AdmiteAlternativaEn
        { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 10,
          sesion := 1 } Calendario.naturales 13 := by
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

/-- [CE 113] Fases del procedimiento de la moción de censura.
Simplificación: `Fase` tiene tres estados —`presentada`, `aprobada` y `rechazada`— y no modela la
retirada de una moción por sus firmantes: el Reglamento regula la retirada de proyectos y proposiciones
de ley (arts. 128 y 129), pero no la de la moción de censura, y los dos preceptos que fijan su desenlace
hablan solo de moción «rechazada» (art. 179 del Reglamento) y de moción que «no fuere aprobada»
(art. 113.4). Una moción retirada antes de la votación queda, pues, en `presentada`.
Caso: moción presentada el lunes 7 y retirada el martes 8: en el modelo no hay paso que la retire, así
que sigue contando como moción en trámite y la propuesta de disolver el Congreso sigue prohibida por el
art. 115.2; con un estado `retirada`, la prohibición cesaría el martes 8.
Fuente: CE 113.4 («si la moción de censura no fuere aprobada por el Congreso, sus signatarios no podrán
presentar otra durante el mismo período de sesiones»); Reglamento del Congreso, art. 179 («quienes hayan
firmado una moción de censura rechazada no podrán firmar otra durante el mismo período de sesiones»),
que tampoco prevé la retirada; arts. 128 y 129 del Reglamento, que sí la regulan para los proyectos y
las proposiciones de ley. -/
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

/-- [CE 113.1] [CE 113.2] [CE 113.3] [CE 113.4] Transición del procedimiento: la alternativa solo
cabe en los dos días hábiles siguientes a la presentación de la primera moción; la votación solo si la
moción está bien propuesta —la décima parte de los diputados y un candidato que ha aceptado—, es
admisible —sus firmantes no firmaron otra moción rechazada en el mismo período de sesiones—, han
transcurrido cinco días hábiles desde la presentación de la primera moción y la votación es coherente,
es decir, no votan más personas de las que forman el Congreso; y el resultado de la votación es la
adopción de la moción por mayoría absoluta o su rechazo.
Interpretación: los plazos se cuentan con el `Calendario` que se pasa, y el de cinco días desde la
primera moción, que puede no ser la que se vota si hay alternativas. La ventana de las alternativas se
mide también desde la primera moción —el Reglamento la cuenta «desde la presentación de la moción de
censura», art. 176.2—, de modo que presentar una alternativa en plazo no reabre el plazo para otra. Una
votación incoherente no se cuenta: no hay desenlace que sacar de unos votos que no caben en la Cámara.
La moción rechazada no se puede reintentar con los mismos firmantes: el art. 113.4 lo prohíbe en el
mismo período de sesiones, de modo que la reiterada no se vota y no llega a investir a nadie.
Caso: moción presentada un viernes y votada el miércoles siguiente: con días hábiles faltan días y la
transición no procede; con días naturales habría transcurrido el plazo. Una votación de 200 a favor y
200 en contra en un Congreso de 350 diputados no adopta ni rechaza la moción: los 400 votos emitidos no
caben en la Cámara. Y una segunda moción de los mismos 35 firmantes, presentada en el mismo período tras
el rechazo de la primera, tampoco se vota: el art. 113.4 se lo impide.
Fuente: Reglamento del Congreso, arts. 176.1 (admisión a trámite) y 179 («quienes hayan firmado una
moción de censura rechazada no podrán firmar otra durante el mismo período de sesiones»), 176.2, 177.4
y 90.1; CE 113.1 («mayoría absoluta del Congreso», que se cuenta sobre votos de miembros reales);
Sinopsis del art. 113 (https://constitucion.congreso.es/detalle-articulo?numero=113): la mayoría se
calcula sobre los diputados de pleno derecho; `Nucleo/Votacion.lean` para la coherencia de la
votación. -/
def transicion (cal : Calendario) (primera : Mocion) (rechazadas : List Mocion) (m : Mocion) :
    Fase → Paso → Option Fase
  | .presentada, .alternativa dia =>
      if primera.AdmiteAlternativaEn cal dia then some .presentada else none
  | .presentada, .votar dia votos =>
      if m.BienPropuesta ∧ m.Admisible rechazadas ∧ votacionProcede cal primera dia ∧
          votos.Coherente then
        some (if Mayoria.absoluta.Alcanza votos then .aprobada else .rechazada)
      else none
  | _, _ => none

/-- [CE 113.3] La moción no puede votarse antes de que transcurran los cinco días. -/
theorem no_se_vota_antes_de_cinco_dias (cal : Calendario) (primera m : Mocion)
    (rechazadas : List Mocion) (dia : Dia) (votos : Votacion)
    (h : ¬ votacionProcede cal primera dia) :
    transicion cal primera rechazadas m .presentada (.votar dia votos) = none := by
  have h' : ¬ (m.BienPropuesta ∧ m.Admisible rechazadas ∧ votacionProcede cal primera dia ∧
        votos.Coherente) :=
    fun hc => h hc.2.2.1
  simp only [transicion]
  rw [ite_eq_right h']

/-- [CE 113.2] Una moción que no alcanza la décima parte de los diputados no llega a votarse. -/
theorem sin_decima_parte_no_hay_votacion (cal : Calendario) (primera m : Mocion)
    (rechazadas : List Mocion) (dia : Dia) (votos : Votacion) (h : ¬ m.BienPropuesta) :
    transicion cal primera rechazadas m .presentada (.votar dia votos) = none := by
  have h' : ¬ (m.BienPropuesta ∧ m.Admisible rechazadas ∧ votacionProcede cal primera dia ∧
        votos.Coherente) :=
    fun hc => h hc.1
  simp only [transicion]
  rw [ite_eq_right h']

/-- [CE 113.2] Sin la aceptación del candidato la moción no se somete a votación: falta un requisito que
el Reglamento exige para admitirla a trámite. -/
theorem sin_aceptacion_del_candidato_no_hay_votacion (cal : Calendario) (primera m : Mocion)
    (rechazadas : List Mocion) (dia : Dia) (votos : Votacion)
    (h : m.candidatoHaAceptado = false) :
    transicion cal primera rechazadas m .presentada (.votar dia votos) = none := by
  have hb : ¬ m.BienPropuesta := fun hc => by
    rw [Mocion.BienPropuesta] at hc
    rw [h] at hc
    exact Bool.noConfusion hc.1
  exact sin_decima_parte_no_hay_votacion cal primera m rechazadas dia votos hb

/-- [CE 113.4] Una moción que no es admisible —sus firmantes firmaron una moción rechazada en el mismo
período de sesiones— no llega a votarse: no puede investir Presidente a su candidato. -/
theorem sin_admisibilidad_no_hay_votacion (cal : Calendario) (primera m : Mocion)
    (rechazadas : List Mocion) (dia : Dia) (votos : Votacion)
    (h : ¬ m.Admisible rechazadas) :
    transicion cal primera rechazadas m .presentada (.votar dia votos) = none := by
  have h' : ¬ (m.BienPropuesta ∧ m.Admisible rechazadas ∧ votacionProcede cal primera dia ∧
        votos.Coherente) :=
    fun hc => h hc.2.1
  simp only [transicion]
  rw [ite_eq_right h']

/-- [CE 113.1] [CE 113.2] Votada con mayoría absoluta y con una votación coherente, la moción se
adopta. -/
theorem aprobada_con_mayoria_absoluta (cal : Calendario) (primera m : Mocion)
    (rechazadas : List Mocion) (dia : Dia) (votos : Votacion) (hb : m.BienPropuesta)
    (hm : m.Admisible rechazadas) (hp : votacionProcede cal primera dia)
    (hc : votos.Coherente) (ha : Mayoria.absoluta.Alcanza votos) :
    transicion cal primera rechazadas m .presentada (.votar dia votos) = some .aprobada := by
  simp only [transicion]
  rw [ite_eq_left ⟨hb, hm, hp, hc⟩, ite_eq_left ha]

/-- [CE 113.1] Sin mayoría absoluta, la moción se rechaza. -/
theorem rechazada_sin_mayoria_absoluta (cal : Calendario) (primera m : Mocion)
    (rechazadas : List Mocion) (dia : Dia) (votos : Votacion) (hb : m.BienPropuesta)
    (hm : m.Admisible rechazadas) (hp : votacionProcede cal primera dia)
    (hc : votos.Coherente) (ha : ¬ Mayoria.absoluta.Alcanza votos) :
    transicion cal primera rechazadas m .presentada (.votar dia votos) = some .rechazada := by
  simp only [transicion]
  rw [ite_eq_left ⟨hb, hm, hp, hc⟩, ite_eq_right ha]

/-- [CE 113.1] Una votación incoherente no se cuenta: 200 votos a favor y 200 en contra no caben en un
Congreso de 350 diputados, así que la moción ni se adopta ni se rechaza, pese a parecer que hay mayoría
absoluta. -/
example :
    transicion Calendario.naturales
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 0, sesion := 1 }
      []
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 0, sesion := 1 }
      .presentada (.votar 10 { miembros := 350, aFavor := 200, enContra := 200 }) = none := by
  decide

/-- Con mayoría simple, pero no absoluta, la moción de censura no se adopta: se rechaza. -/
example :
    transicion Calendario.naturales
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 10,
        sesion := 1 }
      []
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 10,
        sesion := 1 }
      .presentada (.votar 15 { miembros := 350, aFavor := 160, enContra := 100 }) =
        some .rechazada := by
  decide

/-- [CE 113.4] Los mismos firmantes que perdieron una moción no pueden investir con otra a su candidato
en el mismo período de sesiones: aunque la votación dé mayoría absoluta, no hay votación. -/
example :
    transicion Calendario.naturales
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 0,
        sesion := 1 }
      [{ candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 0,
         sesion := 1 }]
      { candidato := 2, firmantes := List.range 35, diputados := 350, presentacion := 30,
        sesion := 1 }
      .presentada (.votar 40 { miembros := 350, aFavor := 200, enContra := 100 }) = none := by
  decide

/-- Una moción con un solo firmante no se somete a votación: no cumple el art. 113.2. -/
example :
    transicion Calendario.naturales
      { candidato := 1, firmantes := [3], diputados := 350, presentacion := 10, sesion := 1 }
      []
      { candidato := 1, firmantes := [3], diputados := 350, presentacion := 10, sesion := 1 }
      .presentada (.votar 15 { miembros := 350, aFavor := 200, enContra := 100 }) = none := by
  decide

/-- Un candidato que ha aceptado 35 firmantes hace la moción; si no acepta, no se somete a votación
(Reglamento del Congreso, art. 175.2). -/
example :
    transicion Calendario.naturales
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 10,
        sesion := 1 }
      []
      { candidato := 1, candidatoHaAceptado := false, firmantes := List.range 35, diputados := 350,
        presentacion := 10, sesion := 1 }
      .presentada (.votar 15 { miembros := 350, aFavor := 200, enContra := 100 }) = none := by
  decide

/-- [CE 113.3] Pasados los dos primeros días del plazo ya no cabe moción alternativa. El plazo se mide
desde la primera moción, no desde la que se pretende presentar. -/
theorem sin_alternativas_fuera_de_plazo (cal : Calendario) (primera m : Mocion)
    (rechazadas : List Mocion) (dia : Dia)
    (h : ¬ primera.AdmiteAlternativaEn cal dia) :
    transicion cal primera rechazadas m .presentada (.alternativa dia) = none := by
  simp only [transicion]
  rw [ite_eq_right h]

/-- [CE 113.3] Dentro de los dos primeros días del plazo cabe moción alternativa: la ventana la abre la
primera moción. -/
theorem con_alternativa_en_plazo (cal : Calendario) (primera m : Mocion)
    (rechazadas : List Mocion) (dia : Dia)
    (h : primera.AdmiteAlternativaEn cal dia) :
    transicion cal primera rechazadas m .presentada (.alternativa dia) = some .presentada := by
  simp only [transicion]
  rw [ite_eq_left h]

/-- [CE 113.3] La alternativa presentada en plazo no reabre la ventana: con la primera moción presentada
el viernes 4, una alternativa se presenta el lunes 7 y otra ya no cabe el miércoles 9, aunque contada
desde la del lunes 7 sí cabría. -/
example :
    transicion Calendario.conFinesDeSemana
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 4, sesion := 1 }
      []
      { candidato := 2, firmantes := List.range 35, diputados := 350, presentacion := 7, sesion := 1 }
      .presentada (.alternativa 9) = none := by
  decide

/-- Contraste con la anterior: medida desde una moción presentada el lunes 7, el miércoles 9 sí está
dentro de los dos días hábiles. -/
example :
    transicion Calendario.conFinesDeSemana
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 7, sesion := 1 }
      []
      { candidato := 2, firmantes := List.range 35, diputados := 350, presentacion := 7, sesion := 1 }
      .presentada (.alternativa 9) = some .presentada := by
  decide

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
theorem terminado_tras_la_votacion (cal : Calendario) (primera m : Mocion)
    (rechazadas : List Mocion) (p : Paso) :
    transicion cal primera rechazadas m .aprobada p = none ∧
      transicion cal primera rechazadas m .rechazada p = none := by
  cases p <;> exact ⟨rfl, rfl⟩

/-! ## Art. 114: efectos de la negativa de confianza y de la moción de censura -/

/-- [CE 114.1] Efectos de la negativa de confianza. -/
structure EfectoConfianzaNegada where
  /-- ¿Presenta su dimisión al Rey el Gobierno? -/
  dimisionDelGobierno : Bool
  /-- ¿Se procede a la designación de Presidente del Gobierno según el art. 99? -/
  designacionSegunArt99 : Bool
  deriving Repr, DecidableEq

/-- [CE 114.1] «Si el Congreso niega su confianza al Gobierno, éste presentará su dimisión al Rey,
procediéndose a continuación a la designación de Presidente del Gobierno, según lo dispuesto en el
artículo 99». El efecto solo se produce si la confianza se niega sobre una cuestión bien planteada: si
se otorga ([CE 112]), el Gobierno no dimite y no hay nueva designación.
Interpretación: el art. 114.1 presupone la cuestión de confianza del art. 112, de modo que una cuestión
mal planteada —la que no reúne los requisitos de `CuestionDeConfianza.BienPlanteada`— no abre el
procedimiento del art. 99 aunque la votación sea adversa al Gobierno.
Caso: cuestión planteada ante el Senado con 100 votos a favor y 140 en contra: no hay negativa de
confianza del Congreso y el Gobierno no dimite.
Fuente: CE 112 y 114.1, que remiten el primero al planteamiento «ante el Congreso de los Diputados» y
el segundo a «si el Congreso niega su confianza»; Reglamento del Congreso, art. 174.1. -/
def efectoDeLaNegativa (c : CuestionDeConfianza) : Option EfectoConfianzaNegada :=
  if c.BienPlanteada ∧ ¬ c.Otorgada then some ⟨true, true⟩ else none

/-- [CE 114.1] Negada la confianza, el Gobierno presenta su dimisión y se procede a la designación del
art. 99. -/
theorem confianza_negada_dimite_y_vuelve_al_art99 (c : CuestionDeConfianza)
    (hb : c.BienPlanteada) (h : ¬ c.Otorgada) :
    ∃ e, efectoDeLaNegativa c = some e ∧ e.dimisionDelGobierno = true ∧
      e.designacionSegunArt99 = true := by
  refine ⟨⟨true, true⟩, ?_, rfl, rfl⟩
  simp only [efectoDeLaNegativa]
  rw [ite_eq_left ⟨hb, h⟩]

/-- [CE 112] [CE 114.1] Otorgada la confianza, no hay dimisión ni nueva designación: el art. 114.1 solo
regula la negativa. -/
theorem confianza_otorgada_no_hay_dimision (c : CuestionDeConfianza) (h : c.Otorgada) :
    efectoDeLaNegativa c = none := by
  simp only [efectoDeLaNegativa]
  rw [ite_eq_right (fun hc : c.BienPlanteada ∧ ¬ c.Otorgada => hc.2 h)]

/-- [CE 114.1] Una cuestión de confianza otorgada por mayoría simple no hace dimitir al Gobierno. -/
example :
    efectoDeLaNegativa
      { quienPlantea := .presidenteGobierno, deliberacionConsejo := true, camara := .congreso
        votacion := { miembros := 350, aFavor := 200, enContra := 100 } } = none := by
  decide

/-- Una cuestión de confianza negada sí produce la dimisión y la vuelta al art. 99. -/
example :
    efectoDeLaNegativa
      { quienPlantea := .presidenteGobierno, deliberacionConsejo := true, camara := .congreso
        votacion := { miembros := 350, aFavor := 170, enContra := 175 } } =
        some ⟨true, true⟩ := by
  decide

/-- [CE 112] [CE 114.1] Una cuestión mal planteada no abre el art. 114.1: la confianza negada ante el
Senado —Cámara que no es la llamada por el art. 112— no hace dimitir al Gobierno ni vuelve al art. 99. -/
example :
    efectoDeLaNegativa
      { quienPlantea := .presidenteGobierno, deliberacionConsejo := true, camara := .senado
        votacion := { miembros := 265, aFavor := 100, enContra := 140 } } = none := by
  decide

/-- [CE 114.1] [CE 101.1] [CE 101.2] Perdida la confianza, el Gobierno cesa: es uno de los sucesos del
art. 101.1, y desde el cese hasta la toma de posesión del nuevo Gobierno continúa en funciones. La
situación es la que fija `TituloIV.situacionDelGobierno` para el suceso de la pérdida de confianza. -/
def situacionTrasPerdidaDeLaConfianza (nuevoEnPosesion : Bool) :=
  TituloIV.situacionDelGobierno .perdidaDeConfianza nuevoEnPosesion

/-- Negada la confianza y sin nuevo Gobierno en posesión, el cesante sigue en funciones. -/
example : situacionTrasPerdidaDeLaConfianza false = .enFunciones := by decide

/-- Tomado posesión el nuevo Gobierno, el que perdió la confianza deja de estar en funciones. -/
example : situacionTrasPerdidaDeLaConfianza true = .enPleno := by decide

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

/-- [CE 114.2] El candidato incluido en una moción de censura adoptada se entiende investido de la
confianza de la Cámara a los efectos del art. 99 y el Rey le nombra Presidente del Gobierno. -/
def nombramientoDeLaCensura (m : Mocion) : Nombramiento := ⟨m.candidato, .mocionDeCensura, .rey⟩

/-- [CE 114.2] Nombramiento que produce cada desenlace de la moción: solo la adoptada nombra Presidente;
presentada o rechazada, no hay nombramiento. -/
def nombramientoPorCensura (m : Mocion) : Fase → Option Nombramiento
  | .aprobada => some (nombramientoDeLaCensura m)
  | .presentada => none
  | .rechazada => none

/-- [CE 114.2] Efectos de la moción de censura adoptada. -/
structure EfectoCensura where
  /-- ¿Presenta su dimisión al Rey el Gobierno? -/
  dimisionDelGobierno : Bool
  /-- Candidato que se entiende investido y es nombrado Presidente. -/
  candidatoNombrado : Candidato
  deriving Repr, DecidableEq

/-- [CE 114.2] Adoptada la moción, el Gobierno presenta su dimisión al Rey y el candidato incluido en
ella se entiende investido: solo la adoptada produce esos efectos. -/
def EfectoCensura.De (m : Mocion) : Fase → Option EfectoCensura
  | .aprobada => some ⟨true, m.candidato⟩
  | .presentada => none
  | .rechazada => none

/-- [CE 114.2] Nombramiento que produce la votación de la moción: el que corresponde al desenlace que la
votación arroje. -/
def nombramientoTrasVotar (cal : Calendario) (primera : Mocion) (rechazadas : List Mocion)
    (m : Mocion) (dia : Dia) (votos : Votacion) : Option Nombramiento :=
  (transicion cal primera rechazadas m .presentada (.votar dia votos)).bind
    (nombramientoPorCensura m)

/-- [CE 114.2] Efecto que produce la votación de la moción: el que corresponde al desenlace que la
votación arroje. -/
def efectoTrasVotar (cal : Calendario) (primera : Mocion) (rechazadas : List Mocion) (m : Mocion)
    (dia : Dia) (votos : Votacion) : Option EfectoCensura :=
  (transicion cal primera rechazadas m .presentada (.votar dia votos)).bind (EfectoCensura.De m)

/-- [CE 113.1] Una votación incoherente no nombra Presidente al candidato de la moción: sin votación
que contar no hay desenlace, aunque la mayoría absoluta sobre los miembros se cumpla. -/
example :
    nombramientoTrasVotar Calendario.naturales
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 0, sesion := 1 }
      []
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 0, sesion := 1 }
      10 { miembros := 350, aFavor := 200, enContra := 200 } = none := by
  decide

/-- [CE 113.1] [CE 114.2] Una votación incoherente tampoco hace dimitir al Gobierno ni cambia la
Presidencia. -/
example :
    efectoTrasVotar Calendario.naturales
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 0, sesion := 1 }
      []
      { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 0, sesion := 1 }
      10 { miembros := 350, aFavor := 200, enContra := 200 } = none := by
  decide

/-- [CE 113.1] [CE 114.2] Adoptada la moción por mayoría absoluta, el Rey nombra Presidente al candidato
que incluye. -/
theorem mocion_aprobada_hace_presidente (cal : Calendario) (primera m : Mocion)
    (rechazadas : List Mocion) (dia : Dia) (votos : Votacion) (hb : m.BienPropuesta)
    (hm : m.Admisible rechazadas) (hp : votacionProcede cal primera dia)
    (hc : votos.Coherente) (ha : Mayoria.absoluta.Alcanza votos) :
    ∃ n, nombramientoTrasVotar cal primera rechazadas m dia votos = some n ∧
      n.candidato = m.candidato ∧ n.via = .mocionDeCensura ∧ n.quienNombra = .rey := by
  refine ⟨nombramientoDeLaCensura m, ?_, rfl, rfl, rfl⟩
  simp only [nombramientoTrasVotar,
    aprobada_con_mayoria_absoluta cal primera m rechazadas dia votos hb hm hp hc ha]
  rfl

/-- [CE 113.4] [CE 114.2] Una moción no admisible —la de los firmantes de una moción rechazada en el
mismo período de sesiones— no llega a votarse y por eso no inviste Presidente: la reiteración no
burla el art. 113.4. -/
theorem mocion_no_admisible_no_hace_presidente (cal : Calendario) (primera m : Mocion)
    (rechazadas : List Mocion) (dia : Dia) (votos : Votacion)
    (h : ¬ m.Admisible rechazadas) :
    nombramientoTrasVotar cal primera rechazadas m dia votos = none := by
  simp only [nombramientoTrasVotar,
    sin_admisibilidad_no_hay_votacion cal primera m rechazadas dia votos h]
  rfl

/-- [CE 113.1] [CE 114.2] Una moción rechazada no cambia al Presidente del Gobierno: ni nombra a su
candidato ni hace dimitir al Gobierno. -/
theorem mocion_rechazada_no_cambia_el_presidente (cal : Calendario) (primera m : Mocion)
    (rechazadas : List Mocion) (dia : Dia) (votos : Votacion) (hb : m.BienPropuesta)
    (hm : m.Admisible rechazadas) (hp : votacionProcede cal primera dia)
    (hc : votos.Coherente) (ha : ¬ Mayoria.absoluta.Alcanza votos) :
    nombramientoTrasVotar cal primera rechazadas m dia votos = none ∧
      efectoTrasVotar cal primera rechazadas m dia votos = none := by
  have h := rechazada_sin_mayoria_absoluta cal primera m rechazadas dia votos hb hm hp hc ha
  constructor <;>
    · simp only [nombramientoTrasVotar, efectoTrasVotar, h]
      rfl

/-- [CE 114.2] La moción adoptada hace dimitir al Gobierno y nombra Presidente al candidato que incluye.
-/
theorem la_censura_hace_dimitar_al_gobierno (cal : Calendario) (primera m : Mocion)
    (rechazadas : List Mocion) (dia : Dia) (votos : Votacion) (hb : m.BienPropuesta)
    (hm : m.Admisible rechazadas) (hp : votacionProcede cal primera dia)
    (hc : votos.Coherente) (ha : Mayoria.absoluta.Alcanza votos) :
    ∃ e, efectoTrasVotar cal primera rechazadas m dia votos = some e ∧
      e.dimisionDelGobierno = true ∧ e.candidatoNombrado = m.candidato := by
  refine ⟨⟨true, m.candidato⟩, ?_, rfl, rfl⟩
  simp only [efectoTrasVotar,
    aprobada_con_mayoria_absoluta cal primera m rechazadas dia votos hb hm hp hc ha]
  rfl

/-- [CE 114.2] El candidato de la moción adoptada se entiende investido: su nombramiento no pasa por
la votación de investidura del art. 99. -/
def ViaNombramiento.RequiereInvestidura : ViaNombramiento → Prop
  | .investidura => True
  | .mocionDeCensura => False

instance : DecidablePred ViaNombramiento.RequiereInvestidura := fun v => by
  cases v <;> simp only [ViaNombramiento.RequiereInvestidura] <;> infer_instance

/-- [CE 114.2] Adoptada la moción, el candidato se entiende investido y su nombramiento no pasa por la
votación de investidura del art. 99. -/
theorem la_censura_no_exige_investidura (cal : Calendario) (primera m : Mocion)
    (rechazadas : List Mocion) (dia : Dia) (votos : Votacion) (hb : m.BienPropuesta)
    (hm : m.Admisible rechazadas) (hp : votacionProcede cal primera dia)
    (hc : votos.Coherente) (ha : Mayoria.absoluta.Alcanza votos) :
    ∃ n, nombramientoTrasVotar cal primera rechazadas m dia votos = some n ∧
      ¬ ViaNombramiento.RequiereInvestidura n.via := by
  obtain ⟨n, hn, -, hvia, -⟩ :=
    mocion_aprobada_hace_presidente cal primera m rechazadas dia votos hb hm hp hc ha
  refine ⟨n, hn, ?_⟩
  rw [hvia]
  exact nofun

/-! ## Art. 115: disolución de las Cámaras -/

/-- [CE 115.1] Qué puede disolverse. -/
inductive ObjetoDisolucion where
  | congreso
  | senado
  | cortesGenerales
  deriving Repr, DecidableEq

/-- [CE 115.1] [CE 99.5] Causa de la disolución. -/
inductive CausaDisolucion where
  /-- La propone el Presidente del Gobierno, previa deliberación del Consejo de Ministros y bajo su
  exclusiva responsabilidad. -/
  | propuestaDelPresidente
  /-- Se produce por agotarse el plazo de investidura sin candidato investido. -/
  | porAgotamientoDelPlazo
  deriving Repr, DecidableEq

/-- [CE 115] Disolución de las Cámaras. -/
structure Disolucion where
  objeto : ObjetoDisolucion
  /-- [CE 115.1] [CE 99.5] Por qué se disuelve. -/
  causa : CausaDisolucion := .propuestaDelPresidente
  /-- [CE 115.1] [CE 99.5] Quién la propone o la acuerda. -/
  quienPropone : Organo
  /-- [CE 115.1] ¿Previa deliberación del Consejo de Ministros? -/
  deliberacionConsejo : Bool
  /-- [CE 115.1] ¿Asume el Presidente del Gobierno su exclusiva responsabilidad? -/
  bajoExclusivaResponsabilidad : Bool := true
  /-- [CE 115.1] ¿La decreta el Rey? -/
  decretadaPorElRey : Bool := true
  /-- [CE 115.1] ¿Fija el decreto de disolución la fecha de las elecciones? -/
  fechaEleccionesFijada : Bool
  /-- [CE 99.5] ¿Refrenda la convocatoria el Presidente del Congreso? Solo se exige en la disolución del
  art. 99.5. -/
  refrendoPresidenteCongreso : Bool := false
  /-- [CE 115.3] ¿Hubo disolución anterior? -/
  huboAnterior : Bool := false
  /-- [CE 115.3] Días transcurridos desde la disolución anterior. -/
  diasDesdeLaAnterior : Nat := 0
  deriving Repr

/-- [CE 115.1] La disolución por la vía del apartado 1 la propone el Presidente del Gobierno, previa
deliberación del Consejo de Ministros y bajo su exclusiva responsabilidad; la decreta el Rey y el decreto
fija la fecha de las elecciones. La del art. 99.5 no la propone el Presidente del Gobierno: la acuerda el
Rey al agotarse la investidura y la convocatoria va refrendada por el Presidente del Congreso.
Interpretación: la disolución del art. 99.5 alcanza a las dos Cámaras y no a una sola, porque el precepto
dice que «el Rey disolverá ambas Cámaras»; disolver únicamente el Congreso por esa causa no es la
disolución que el apartado manda. La del art. 115.1 sí puede recaer sobre el Congreso, el Senado o las
Cortes Generales, porque el apartado 1 no dice cuál.
Caso: agotados los dos meses de investidura, el Rey disuelve Congreso y Senado (RD 184/2016 y RD
551/2019): cumple el apartado; disolver solo el Congreso por la misma causa, no.
Fuente: CE 99.5 («el Rey disolverá ambas Cámaras y convocará nuevas elecciones con el refrendo del
Presidente del Congreso») frente a CE 115.1; RD 184/2016, de 3 de mayo, y RD 551/2019, de 24 de
septiembre, que disolvieron Congreso y Senado; Sinopsis del art. 115
(https://constitucion.congreso.es/detalle-articulo?numero=115). -/
def Disolucion.Requisitos (d : Disolucion) : Prop :=
  d.fechaEleccionesFijada = true ∧ d.decretadaPorElRey = true ∧
    (d.causa = .propuestaDelPresidente →
        d.quienPropone = .presidenteGobierno ∧ d.deliberacionConsejo = true ∧
          d.bajoExclusivaResponsabilidad = true) ∧
      (d.causa = .porAgotamientoDelPlazo →
        d.quienPropone = .rey ∧ d.refrendoPresidenteCongreso = true) ∧
        (d.causa = .porAgotamientoDelPlazo → d.objeto = .cortesGenerales)

instance (d : Disolucion) : Decidable d.Requisitos :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _))

/-- [CE 115.2] La propuesta de disolución no puede presentarse cuando está en trámite una moción de
censura.
Interpretación: el apartado 2 no nombra objeto, de modo que la prohibición no se limita a la Cámara
ante la que se plantea la censura: alcanza a las tres del apartado 1, también a la disolución que solo
afecte al Senado, y cubre toda la tramitación de la moción.
Caso: calificada una moción de censura en el Congreso, la propuesta de disolver solo el Senado no
cabe; leída la prohibición como referida únicamente al Congreso, cabría y el Gobierno convocaría
elecciones al Senado mientras se debate su censura.
Fuente: CE 115.2; Sinopsis del art. 115
(https://constitucion.congreso.es/detalle-articulo?numero=115). -/
def Disolucion.PermitidaPorCensura (_ : Disolucion) (censuraEnTramite : Bool) : Prop :=
  censuraEnTramite = false

instance (d : Disolucion) (censura : Bool) : Decidable (d.PermitidaPorCensura censura) :=
  inferInstanceAs (Decidable (_ = _))

/-- [CE 115.3] No procede nueva disolución antes de que transcurra un año desde la anterior, salvo lo
dispuesto en el art. 99.5. `diasPorAnio` es un parámetro: la Constitución no fija la equivalencia del año
en días. El año se cuenta desde el decreto de disolución anterior y no desde la constitución de la nueva
Cámara (Sinopsis del art. 115), y 365 o 366 días cambian el resultado en los años bisiestos. -/
def Disolucion.PermitidaPorPlazo (d : Disolucion) (diasPorAnio : Nat) : Prop :=
  d.causa = .porAgotamientoDelPlazo ∨ d.huboAnterior = false ∨
    diasPorAnio ≤ d.diasDesdeLaAnterior

instance (d : Disolucion) (dpa : Nat) : Decidable (d.PermitidaPorPlazo dpa) :=
  inferInstanceAs (Decidable (_ ∨ _ ∨ _))

/-- [CE 115.1] [CE 116.5] Mientras esté declarado un estado del art. 116 no puede procederse a la
disolución del Congreso. El apartado 5 dice «del Congreso», de modo que la prohibición no alcanza a la
disolución que solo afecte al Senado.
Interpretación: se toma la literalidad del precepto, y se decide también el caso de la disolución
conjunta: las Cortes Generales están formadas por el Congreso y el Senado (art. 66.1), de modo que
disolverlas arrastra la disolución del Congreso y queda prohibido mientras dure el estado. No es una
cuestión abierta.
Caso: declarado el estado de alarma, la propuesta de disolver las Cortes Generales no cabe; la de
disolver solo el Senado, sí.
Fuente: CE 66.1 y CE 116.5; Sinopsis del art. 116
(https://constitucion.congreso.es/detalle-articulo?numero=116): «no puede disolverse durante su vigencia
el Congreso»; la Sinopsis del art. 115 no trata el punto. -/
def Disolucion.PermitidaPorEstado (d : Disolucion) (c : Coyuntura) : Prop :=
  d.objeto = .senado ∨ c.estado = none

instance (d : Disolucion) (c : Coyuntura) : Decidable (d.PermitidaPorEstado c) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Contexto en que se propone la disolución. -/
structure Contexto where
  /-- [CE 115.2] ¿Está en trámite una moción de censura? -/
  censuraEnTramite : Bool := false
  /-- [CE 116.5] Estados excepcionales y guerra en vigor. -/
  coyuntura : Coyuntura := Coyuntura.normal
  /-- [CE 99.5] ¿Ha agotado el proceso de investidura el plazo de dos meses sin investidura? -/
  agotamientoArt99_5 : Bool := false
  deriving Repr

/-- [CE 99.5] [CE 115.3] Coyuntura en la que el proceso de investidura del Título IV ha agotado el
plazo: el art. 99.5 manda disolver y el art. 115.3 levanta el plazo del año.
Interpretación: los dos meses se cuentan de fecha a fecha con el `Calendario` que se pasa, y el
agotamiento se aprecia con los criterios de la investidura del Título IV.
Caso: primera votación el 1 de julio y confianza el 1 de septiembre: con el calendario de fecha a fecha
el plazo vence el 1 de septiembre y no hay agotamiento; contado como sesenta días, venció el 30 de agosto.
Fuente: CE 99.5 y 115.3; Reglamento del Congreso, arts. 90.1 (plazos por meses, de fecha a fecha) y
172.2 (dos meses a partir de la primera votación de investidura). -/
def Contexto.porAgotamiento (c : CriteriosDeLaInvestidura)
    (pr : LeyEspanola.CE.TituloIV.Proceso) (cal : Calendario) (hoy : Dia) : Contexto :=
  { censuraEnTramite := false
    coyuntura := Coyuntura.normal
    agotamientoArt99_5 := decide (pr.ProcedeDisolucion c cal hoy) }

/-- [CE 115] [CE 116.5] La disolución es posible si se cumplen todos los límites del título: los
requisitos de su causa ([CE 115.1], [CE 99.5]), la ausencia de moción de censura en trámite ([CE 115.2]),
el plazo del año ([CE 115.3]) y la prohibición de disolver el Congreso bajo estado excepcional
([CE 116.5]). El agotamiento del plazo de investidura del que depende la causa del art. 99.5 se toma del
proceso de investidura y no de un indicador suelto. -/
def Disolucion.Posible (d : Disolucion) (cx : Contexto) (diasPorAnio : Nat) : Prop :=
  d.Requisitos ∧ d.PermitidaPorCensura cx.censuraEnTramite ∧
    d.PermitidaPorPlazo diasPorAnio ∧ d.PermitidaPorEstado cx.coyuntura ∧
      (d.causa = .porAgotamientoDelPlazo → cx.agotamientoArt99_5 = true)

instance (d : Disolucion) (cx : Contexto) (dpa : Nat) : Decidable (d.Posible cx dpa) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _))

/-- Disolución del Congreso propuesta por el Presidente en circunstancias ordinarias, con un año contado
como 365 días y 400 desde la anterior. -/
example :
    Disolucion.Posible
      { objeto := .congreso, quienPropone := .presidenteGobierno, deliberacionConsejo := true
        fechaEleccionesFijada := true, huboAnterior := true, diasDesdeLaAnterior := 400 }
      { censuraEnTramite := false, coyuntura := Coyuntura.normal } 365 := by
  decide

/-- Con una moción de censura en trámite no cabe proponer la disolución. -/
example :
    ¬ Disolucion.Posible
        { objeto := .congreso, quienPropone := .presidenteGobierno, deliberacionConsejo := true
          fechaEleccionesFijada := true, huboAnterior := true, diasDesdeLaAnterior := 400 }
        { censuraEnTramite := true, coyuntura := Coyuntura.normal } 365 := by
  decide

/-- Antes de un año desde la disolución anterior no procede otra. -/
example :
    ¬ Disolucion.Posible
        { objeto := .cortesGenerales, quienPropone := .presidenteGobierno,
          deliberacionConsejo := true, fechaEleccionesFijada := true, huboAnterior := true
          diasDesdeLaAnterior := 200 }
        { censuraEnTramite := false, coyuntura := Coyuntura.normal } 365 := by
  decide

/-- Salvo el art. 99.5: agotado el plazo de investidura, cabe disolver antes del año. -/
example :
    Disolucion.Posible
      { objeto := .cortesGenerales, causa := .porAgotamientoDelPlazo, quienPropone := .rey
        deliberacionConsejo := false, fechaEleccionesFijada := true
        refrendoPresidenteCongreso := true, huboAnterior := true, diasDesdeLaAnterior := 200 }
      { agotamientoArt99_5 := true } 365 := by
  decide

/-- La disolución del art. 99.5 no la propone el Presidente del Gobierno: la acuerda el Rey. -/
example :
    ¬ Disolucion.Posible
        { objeto := .cortesGenerales, causa := .porAgotamientoDelPlazo
          quienPropone := .presidenteGobierno, deliberacionConsejo := true
          fechaEleccionesFijada := true, refrendoPresidenteCongreso := true }
        { agotamientoArt99_5 := true } 365 := by
  decide

/-- Y sin el agotamiento del plazo de investidura no cabe acudir a esa causa. -/
example :
    ¬ Disolucion.Posible
        { objeto := .cortesGenerales, causa := .porAgotamientoDelPlazo, quienPropone := .rey
          deliberacionConsejo := false, fechaEleccionesFijada := true
          refrendoPresidenteCongreso := true }
        { agotamientoArt99_5 := false } 365 := by
  decide

/-- [CE 99.5] La disolución por agotamiento del plazo es de ambas Cámaras: la que solo afecta al
Congreso no cumple el apartado, aunque la acuerde el Rey con el refrendo del Presidente del Congreso. -/
example :
    ¬ Disolucion.Requisitos
        { objeto := .congreso, causa := .porAgotamientoDelPlazo, quienPropone := .rey
          deliberacionConsejo := false, fechaEleccionesFijada := true
          refrendoPresidenteCongreso := true } := by
  decide

/-- [CE 99.5] Y por eso tampoco es una disolución posible del art. 99.5: permite esquivar el plazo del
año del art. 115.3 disolviendo una sola Cámara. -/
example :
    ¬ Disolucion.Posible
        { objeto := .congreso, causa := .porAgotamientoDelPlazo, quienPropone := .rey
          deliberacionConsejo := false, fechaEleccionesFijada := true
          refrendoPresidenteCongreso := true, huboAnterior := true, diasDesdeLaAnterior := 200 }
        { agotamientoArt99_5 := true } 365 := by
  decide

/-- [CE 99.5] Las dos Cámaras sí: la disolución que alcanza a las Cortes Generales cumple el
apartado. -/
example :
    Disolucion.Requisitos
      { objeto := .cortesGenerales, causa := .porAgotamientoDelPlazo, quienPropone := .rey
        deliberacionConsejo := false, fechaEleccionesFijada := true
        refrendoPresidenteCongreso := true } := by
  decide

/-- Con el estado de alarma declarado no puede disolverse el Congreso. -/
example :
    ¬ Disolucion.Posible
        { objeto := .congreso, quienPropone := .presidenteGobierno, deliberacionConsejo := true
          fechaEleccionesFijada := true, huboAnterior := true, diasDesdeLaAnterior := 400 }
        { censuraEnTramite := false, coyuntura := { estado := some .alarma } } 365 := by
  decide

/-- Con el estado de alarma declarado, disolver las Cortes Generales tampoco cabe: la disolución
arrastra al Congreso, que no puede disolverse. -/
example :
    ¬ Disolucion.PermitidaPorEstado
        { objeto := .cortesGenerales, quienPropone := .presidenteGobierno, deliberacionConsejo := true
          fechaEleccionesFijada := true }
        { estado := some .alarma } := by
  decide

/-- Con el estado de alarma declarado sí puede disolverse solo el Senado: el art. 116.5 dice «del
Congreso». -/
example :
    Disolucion.Posible
      { objeto := .senado, quienPropone := .presidenteGobierno, deliberacionConsejo := true
        fechaEleccionesFijada := true, huboAnterior := true, diasDesdeLaAnterior := 400 }
      { censuraEnTramite := false, coyuntura := { estado := some .alarma } } 365 := by
  decide

/-- El agotamiento del plazo que aprecia el Título IV es el que habilita esta disolución: proceso con dos
meses contados como sesenta días, sin investidura, apreciado el día 62. -/
example :
    ({ objeto := .cortesGenerales, causa := .porAgotamientoDelPlazo, quienPropone := .rey
       deliberacionConsejo := false, fechaEleccionesFijada := true
       refrendoPresidenteCongreso := true } : Disolucion).Posible
      (Contexto.porAgotamiento {}
        { primera :=
            { candidato := 0
              primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
              segunda :=
                [⟨0, .segunda, 2, { miembros := 350, aFavor := 160, enContra := 190 }⟩] } }
        Calendario.naturales 62)
      365 := by
  decide

/-- [CE 115.2] Con una moción de censura en trámite no puede presentarse la propuesta de disolución. -/
theorem con_censura_en_tramite_no_hay_disolucion (d : Disolucion) (cx : Contexto) (dpa : Nat)
    (h : cx.censuraEnTramite = true) : ¬ d.Posible cx dpa := by
  intro hP
  have hFalse : cx.censuraEnTramite = false := hP.2.1
  rw [h] at hFalse
  exact Bool.noConfusion hFalse

/-- [CE 115.3] Dentro del año siguiente a la disolución anterior no procede otra, salvo el art. 99.5. -/
theorem en_el_anio_siguiente_no_hay_disolucion (d : Disolucion) (cx : Contexto) (dpa : Nat)
    (h99 : d.causa ≠ .porAgotamientoDelPlazo) (hanterior : d.huboAnterior = true)
    (hdias : d.diasDesdeLaAnterior < dpa) : ¬ d.Posible cx dpa := by
  intro hP
  rcases hP.2.2.1 with h995 | hSin | hDias
  · exact h99 h995
  · rw [hSin] at hanterior
    exact Bool.noConfusion hanterior
  · exact absurd hDias (Nat.not_le.mpr hdias)

/-- [CE 116.5] Con un estado del art. 116 declarado no puede disolverse el Congreso ni las Cortes
Generales; solo cabe la disolución que afecte únicamente al Senado. -/
theorem con_estado_excepcional_no_se_disuelve_el_congreso (d : Disolucion) (cx : Contexto)
    (dpa : Nat) (he : cx.coyuntura.estado ≠ none) (ho : d.objeto ≠ .senado) :
    ¬ d.Posible cx dpa := by
  intro hP
  rcases hP.2.2.2.1 with hSenado | hSinEstado
  · exact ho hSenado
  · exact he hSinEstado

/-- [CE 115.3] El art. 99.5 permite la disolución aunque no haya transcurrido el año. -/
theorem el_art99_5_levanta_el_plazo (d : Disolucion) (dpa : Nat)
    (h : d.causa = .porAgotamientoDelPlazo) : d.PermitidaPorPlazo dpa := Or.inl h

/-- [CE 115.1] La disolución que no la decreta el Rey no cumple el apartado, sea cual sea su causa. -/
theorem sin_decreto_del_rey_no_hay_disolucion (d : Disolucion) (cx : Contexto) (dpa : Nat)
    (h : d.decretadaPorElRey = false) : ¬ d.Posible cx dpa := by
  intro hP
  have hRey : d.decretadaPorElRey = true := hP.1.2.1
  rw [h] at hRey
  exact Bool.noConfusion hRey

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
  deriving Repr, DecidableEq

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

/-- [CE 116.2] Prórroga del estado de alarma: la autoriza el Congreso y es un acto distinto de la
declaración, con sus propios datos, como la prórroga del estado de excepción (art. 116.3). -/
structure ProrrogaAlarma where
  /-- ¿Autorizó expresamente el Congreso de los Diputados la prórroga? -/
  autorizacionExpresaDelCongreso : Bool := false
  /-- Duración de la prórroga, en días. -/
  dias : Nat := 0
  /-- ¿Determinó el Congreso la duración de la prórroga, en lugar de dejarla abierta o remitirla al
  Gobierno? -/
  duracionDeterminadaPorElCongreso : Bool := false
  /-- ¿Estableció el Congreso el alcance y las condiciones vigentes durante la prórroga? -/
  alcanceYCondicionesDelCongreso : Bool := false
  deriving Repr, DecidableEq

/-- [CE 116.2] La prórroga del estado de alarma exige autorización expresa del Congreso, una duración
positiva determinada por el propio Congreso y que sea el Congreso quien fije el alcance y las
condiciones vigentes durante la prórroga.
Interpretación: la Constitución no fija un plazo máximo para la prórroga —solo para la declaración— y
la ley de desarrollo deja al Congreso «establecer el alcance y las condiciones vigentes durante la
prórroga»; el modelo no pone tope de días a la prórroga y, en cambio, exige que sea el Congreso quien
fije su duración y su alcance, porque una prórroga de duración abierta o cuyas condiciones quedan a
disposición del Gobierno no es la que el apartado autoriza.
Interpretación: que el art. 6.2 de la LO 4/1981 diga que el Congreso «podrá establecer el alcance y
las condiciones» no convierte eso en una facultad renunciable. El Congreso autoriza la prórroga y con
ella su alcance y sus condiciones: no puede desapoderarse de fijarlos, porque entonces el Gobierno
prorrogaría el estado en los términos que él mismo eligiera. Así lo lee la STC 183/2021, FJ 8, y por
eso el dato entra en la conformidad y no queda como mera facultad.
Interpretación: la prórroga no deja de ser conforme porque el Gobierno pueda darla por terminada antes
de su plazo. Que el Gobierno ponga fin al estado antes de que venza no lo prorroga —la prórroga es la
que autoriza el Congreso— y la ley lo admite expresamente (LO 4/1981, art. 15.2, para el estado de
excepción); el límite material es que las medidas y la duración sean «las estrictamente
indispensables» y proporcionadas (art. 1.2), no que la terminación quede fuera del alcance del
Gobierno. La STC 183/2021, FJ 8.C.b y 8.D.b, no hace de la terminación anticipada un requisito de la
autorización; su reproche a la prórroga del RD 956/2020 fue no haber fijado el alcance y las
condiciones.
Caso: un acuerdo del Congreso que autoriza quince días y fija el alcance y las condiciones, con un
decreto que permite al Gobierno levantar antes las medidas: la prórroga es conforme, y lo sería igual
aunque el decreto no le dejara terminarla antes.
Fuente: CE 116.2 («sin cuya autorización no podrá ser prorrogado dicho plazo»); LO 4/1981, arts. 1.2
(las medidas y la duración han de ser «las estrictamente indispensables» y proporcionadas), 6.2
(fuentes/es/BOE-A-1981-12774.md): «Sólo se podrá prorrogar con autorización expresa del Congreso de los
Diputados, que en este caso podrá establecer el alcance y las condiciones vigentes durante la prórroga»
y 15.2 (el Gobierno «podrá poner fin al estado de excepción antes de que finalice el período para el
que fue declarado, dando cuenta de ello inmediatamente al Congreso»); Sinopsis del art. 116
(https://constitucion.congreso.es/detalle-articulo?numero=116): la STC 183/2021, de 27 de octubre, FJ
8.C.b y 8.D.b, sobre la autorización de la prórroga por el Congreso y su alcance, y el ATC 7/2012 y la
STC 83/2016 para el valor de ley del acto de autorización. -/
def ProrrogaAlarma.Conforme (p : ProrrogaAlarma) : Prop :=
  p.autorizacionExpresaDelCongreso = true ∧ 0 < p.dias ∧
    p.duracionDeterminadaPorElCongreso = true ∧ p.alcanceYCondicionesDelCongreso = true

instance (p : ProrrogaAlarma) : Decidable p.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

/-- [CE 116.2] El Congreso «podrá establecer el alcance y las condiciones vigentes durante la
prórroga»: lo que se autoriza es la prórroga con ese alcance y esas condiciones, de modo que fijarlos
es contenido de la autorización y no una facultad de la que el Congreso pueda desprenderse. Un
«podrá» no lo convierte en renunciable: la STC 183/2021, FJ 8, declara que el Congreso no puede
desapoderarse de fijar el alcance y las condiciones, y el art. 6.2 de la LO 4/1981 se lee así. El dato
se aísla aquí y `Conforme` lo exige.
Caso: la autorización de la prórroga del RD 956/2020 fijó la duración y remitió el alcance y las
condiciones al Gobierno: con esta lectura no hay prórroga conforme, y con la lectura contraria —el
«podrá» como facultad disponible— sí la habría.
Fuente: LO 4/1981, art. 6.2 (fuentes/es/BOE-A-1981-12774.md); Sinopsis del art. 116
(https://constitucion.congreso.es/detalle-articulo?numero=116), que recoge la STC 183/2021, FJ 8. -/
def ProrrogaAlarma.FijaElAlcance (p : ProrrogaAlarma) : Prop :=
  p.alcanceYCondicionesDelCongreso = true

instance (p : ProrrogaAlarma) : Decidable p.FijaElAlcance :=
  inferInstanceAs (Decidable (_ = true))

/-- [CE 116.2] «Sin cuya autorización no podrá ser prorrogado dicho plazo»: la prórroga del estado de
alarma exige autorización del Congreso y que se cumplan los requisitos de la declaración y los propios
de la prórroga. -/
def Alarma.Prorrogable (a : Alarma) (p : ProrrogaAlarma) : Prop := a.Conforme ∧ p.Conforme

instance (a : Alarma) (p : ProrrogaAlarma) : Decidable (a.Prorrogable p) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 116.2] La alarma del RD 463/2020, de 14 de marzo —quince días, acordada en Consejo de Ministros,
con cuenta al Congreso y ámbito territorial determinado— prorrogada por quince días más con autorización
expresa del Congreso que fija la duración, el alcance y las condiciones: la prórroga de 25 de marzo de
2020 es conforme. -/
example :
    ({ acuerdoConsejo := true, duracion := 15, cuentaAlCongreso := true,
       ambitoDeterminado := true } : Alarma).Prorrogable
      { autorizacionExpresaDelCongreso := true, dias := 15,
        duracionDeterminadaPorElCongreso := true,
        alcanceYCondicionesDelCongreso := true } := by
  decide
/-- Sin autorización del Congreso no hay prórroga ([CE 116.2]). -/
example :
    ¬ ({ acuerdoConsejo := true, duracion := 15, cuentaAlCongreso := true,
         ambitoDeterminado := true } : Alarma).Prorrogable {} := by
  decide
/-- [CE 116.2] La prórroga del Real Decreto 956/2020, de 3 de noviembre —del 9 de noviembre de 2020 al 9
de mayo de 2021, 181 días—, autorizada por el acuerdo del Congreso de 29 de octubre de 2020, no es
conforme: el Congreso fijó la duración, pero el alcance y las condiciones de la prórroga quedaron en
manos del Gobierno. Es la que anuló la STC 183/2021, FJ 8. -/
example :
    ¬ ({ acuerdoConsejo := true, duracion := 15, cuentaAlCongreso := true,
         ambitoDeterminado := true } : Alarma).Prorrogable
        { autorizacionExpresaDelCongreso := true, dias := 181,
          duracionDeterminadaPorElCongreso := true,
          alcanceYCondicionesDelCongreso := false } := by
  decide
/-- [CE 116.2] Si el acuerdo del Congreso hubiera fijado también el alcance y las condiciones, la
prórroga de seis meses habría sido conforme: el dato es el que marca `FijaElAlcance`. -/
example :
    ProrrogaAlarma.FijaElAlcance
      { autorizacionExpresaDelCongreso := true, dias := 181,
        duracionDeterminadaPorElCongreso := true,
        alcanceYCondicionesDelCongreso := true } := by
  decide
/-- Y la que no las fija deja el dato en falso: es el vicio de la prórroga del RD 956/2020 ([CE
116.2]). -/
example :
    ¬ ProrrogaAlarma.FijaElAlcance
        { autorizacionExpresaDelCongreso := true, dias := 181,
          duracionDeterminadaPorElCongreso := true } := by
  decide
/-- [CE 116.2] Ni una prórroga corta se salva de fijar el alcance y las condiciones: la de quince días
con la duración determinada por el Congreso y nada más no es conforme. -/
example :
    ¬ ({ acuerdoConsejo := true, duracion := 15, cuentaAlCongreso := true,
         ambitoDeterminado := true } : Alarma).Prorrogable
        { autorizacionExpresaDelCongreso := true, dias := 15,
          duracionDeterminadaPorElCongreso := true } := by
  decide
/-- [CE 116.2] Y una prórroga de duración cero no prorroga nada. -/
example :
    ¬ ProrrogaAlarma.Conforme
        { autorizacionExpresaDelCongreso := true, dias := 0,
          duracionDeterminadaPorElCongreso := true } := by
  decide

/-- [CE 116.2] La prórroga del estado de alarma no se hace sin autorización del Congreso. -/
theorem sin_autorizacion_del_congreso_no_hay_prorroga (a : Alarma) (p : ProrrogaAlarma)
    (h : p.autorizacionExpresaDelCongreso = false) : ¬ a.Prorrogable p := by
  intro hP
  have hauth : p.autorizacionExpresaDelCongreso = true := hP.2.1
  rw [h] at hauth
  exact Bool.noConfusion hauth

/-- [CE 116.2] La prórroga cuya duración no fija el Congreso no procede (STC 183/2021). -/
theorem prorroga_sin_duracion_del_congreso_no_procede (a : Alarma) (p : ProrrogaAlarma)
    (h : p.duracionDeterminadaPorElCongreso = false) : ¬ a.Prorrogable p := by
  intro hP
  have hdur : p.duracionDeterminadaPorElCongreso = true := hP.2.2.2.1
  rw [h] at hdur
  exact Bool.noConfusion hdur

/-- [CE 116.2] La prórroga cuyo alcance y condiciones no fija el Congreso tampoco procede: el Congreso
no puede desapoderarse de fijarlos (STC 183/2021, FJ 8). -/
theorem prorroga_sin_alcance_del_congreso_no_procede (a : Alarma) (p : ProrrogaAlarma)
    (h : p.alcanceYCondicionesDelCongreso = false) : ¬ a.Prorrogable p := by
  intro hP
  have halc : p.alcanceYCondicionesDelCongreso = true := hP.2.2.2.2
  rw [h] at halc
  exact Bool.noConfusion halc

/-- [CE 116.2] La terminación anticipada no es un requisito de la autorización: una prórroga de 181
días autorizada por el Congreso, con la duración y el alcance fijados por él, es conforme aunque el
decreto deje al Gobierno levantarla antes de plazo (STC 183/2021, FJ 8.C.b y 8.D.b; LO 4/1981, arts.
1.2 y 15.2). -/
example :
    ({ acuerdoConsejo := true, duracion := 15, cuentaAlCongreso := true,
       ambitoDeterminado := true } : Alarma).Prorrogable
      { autorizacionExpresaDelCongreso := true, dias := 181,
        duracionDeterminadaPorElCongreso := true,
        alcanceYCondicionesDelCongreso := true } := by
  decide

/-- [CE 116.2] Fijar el alcance y las condiciones no es una facultad que la prórroga conforme pueda
dejar de ejercer: quien la autoriza los fija (STC 183/2021, FJ 8). -/
theorem una_prorroga_conforme_fija_el_alcance (p : ProrrogaAlarma) (h : p.Conforme) :
    p.FijaElAlcance := h.2.2.2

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
  deriving Repr, DecidableEq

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

/-- [CE 116.3] Prórroga del estado de excepción: la Constitución exige «los mismos requisitos» que la
declaración, de modo que la prórroga tiene sus propios datos y no reutiliza los de la declaración. -/
structure ProrrogaExcepcion where
  /-- ¿Se acordó en Consejo de Ministros? -/
  acuerdoConsejo : Bool := false
  /-- ¿Hubo autorización previa del Congreso de los Diputados? -/
  autorizacionPreviaCongreso : Bool := false
  /-- ¿Se determinaron expresamente los efectos del estado? -/
  efectosDeterminados : Bool := false
  /-- ¿Se determinó el ámbito territorial? -/
  ambitoDeterminado : Bool := false
  /-- Duración de la prórroga, en días. -/
  dias : Nat := 0
  deriving Repr, DecidableEq

/-- [CE 116.3] La prórroga del estado de excepción exige los mismos requisitos que la declaración y no
puede exceder de otro plazo igual: treinta días. -/
def ProrrogaExcepcion.Conforme (p : ProrrogaExcepcion) : Prop :=
  p.acuerdoConsejo = true ∧ p.autorizacionPreviaCongreso = true ∧ p.efectosDeterminados = true ∧
    p.ambitoDeterminado = true ∧ 0 < p.dias ∧ p.dias ≤ 30

instance (p : ProrrogaExcepcion) : Decidable p.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _))

example :
    ProrrogaExcepcion.Conforme
      { acuerdoConsejo := true, autorizacionPreviaCongreso := true, efectosDeterminados := true,
        ambitoDeterminado := true, dias := 30 } := by
  decide
example :
    ¬ ProrrogaExcepcion.Conforme
        { acuerdoConsejo := true, autorizacionPreviaCongreso := false, efectosDeterminados := true,
          ambitoDeterminado := true, dias := 30 } := by
  decide

/-- [CE 116.3] El plazo del estado de excepción es prorrogable por otro plazo igual —treinta días— y con
los mismos requisitos que la declaración.
Interpretación: «prorrogables por otro plazo igual» admite una sola prórroga; el modelo la representa con
una única estructura `ProrrogaExcepcion`, de modo que no cabe una segunda.
Caso: excepción declarada por treinta días y prorrogada otros treinta: sesenta en total; una segunda
prórroga de otros treinta (noventa días) no cabe.
Fuente: CE 116.3; LO 4/1981, arts. 13.2.c (la declaración no puede exceder de treinta días) y 15.3 (la
prórroga «no podrá exceder de treinta días»); Sinopsis del art. 116
(https://constitucion.congreso.es/detalle-articulo?numero=116), que habla de una sola prórroga. La
Sinopsis dice «por otro término máximo de sesenta días»; manda la ley, que fija treinta, y el modelo
sigue la ley. -/
def Excepcion.Prorrogable (e : Excepcion) (p : ProrrogaExcepcion) : Prop :=
  e.Conforme ∧ p.Conforme

instance (e : Excepcion) (p : ProrrogaExcepcion) : Decidable (e.Prorrogable p) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Duración del estado de excepción con su prórroga. -/
def Excepcion.duracionConProrroga (e : Excepcion) (p : ProrrogaExcepcion) : Nat :=
  e.duracion + p.dias

/-- [CE 116.3] La prórroga exige autorización previa del Congreso, aunque la declaración la tuviera: los
requisitos son «los mismos» para la prórroga. -/
theorem prorroga_sin_autorizacion_no_procede (e : Excepcion) (p : ProrrogaExcepcion)
    (h : p.autorizacionPreviaCongreso = false) : ¬ e.Prorrogable p := by
  intro hP
  have hauth : p.autorizacionPreviaCongreso = true := hP.2.2.1
  rw [h] at hauth
  exact Bool.noConfusion hauth

/-- [CE 116.3] Con la prórroga, el estado de excepción no pasa de sesenta días: treinta más otros treinta.
-/
theorem la_excepcion_con_prorroga_no_pasa_de_sesenta_dias (e : Excepcion) (p : ProrrogaExcepcion)
    (h : e.Prorrogable p) : e.duracionConProrroga p ≤ 60 := by
  have h1 : e.duracion ≤ 30 := h.1.2.2.2.2
  have h2 : p.dias ≤ 30 := h.2.2.2.2.2.2
  simp only [Excepcion.duracionConProrroga]
  omega

/-- [CE 116.4] Declaración del estado de sitio. -/
structure Sitio where
  /-- ¿Lo propuso exclusivamente el Gobierno? -/
  propuestaExclusivaGobierno : Bool
  /-- Votación del Congreso de los Diputados. -/
  votacion : Votacion
  /-- ¿El Congreso determinó el ámbito territorial, la duración y las condiciones? -/
  determinadosPorElCongreso : Bool
  deriving Repr, DecidableEq

/-- [CE 116.4] El estado de sitio lo declara la mayoría absoluta del Congreso de los Diputados, a
propuesta exclusiva del Gobierno, y el Congreso determina su ámbito territorial, duración y
condiciones.
Interpretación: la mayoría absoluta se cuenta sobre votos reales de miembros reales, de modo que una
votación incoherente no declara el estado, por mucha que sea la diferencia entre los votos a favor y
los que no lo son.
Caso: un Congreso de 350 diputados con 300 votos a favor y 300 en contra no ha declarado el estado de
sitio, aunque 300 supere la mitad de 350; con 176 a favor y 174 en contra, sí.
Fuente: CE 116.4; `Nucleo/Votacion.lean` para la coherencia de la votación; Sinopsis del art. 116
(https://constitucion.congreso.es/detalle-articulo?numero=116) para la mayoría absoluta de la Cámara. -/
def Sitio.Conforme (s : Sitio) : Prop :=
  s.propuestaExclusivaGobierno = true ∧ Mayoria.absoluta.Alcanza s.votacion ∧
    s.determinadosPorElCongreso = true ∧ s.votacion.Coherente

instance (s : Sitio) : Decidable s.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

example :
    Sitio.Conforme ⟨true, { miembros := 350, aFavor := 176, enContra := 174 }, true⟩ := by decide
example :
    ¬ Sitio.Conforme ⟨true, { miembros := 350, aFavor := 175, enContra := 175 }, true⟩ := by decide

/-- [CE 116.4] Una votación incoherente no declara el estado de sitio: 300 votos a favor y 300 en
contra no caben en un Congreso de 350 diputados. -/
example :
    ¬ Sitio.Conforme ⟨true, { miembros := 350, aFavor := 300, enContra := 300 }, true⟩ := by decide

/-- Con mayoría simple pero no absoluta, el Congreso no declara el estado de sitio. -/
example :
    ¬ Sitio.Conforme ⟨true, { miembros := 350, aFavor := 160, enContra := 100 }, true⟩ := by decide
example :
    ¬ Sitio.Conforme ⟨false, { miembros := 350, aFavor := 350, enContra := 0 }, true⟩ := by decide

/-- [CE 116.4] El estado de sitio exige la mayoría absoluta del Congreso: la unanimidad del Senado no
lo declara. -/
theorem el_sitio_exige_mayoria_absoluta_del_congreso (s : Sitio) (h : s.Conforme) :
    Mayoria.absoluta.Alcanza s.votacion := h.2.1

/-- [CE 116.4] Y exige que los votos quepan en la Cámara: sin votación coherente no hay declaración del
estado de sitio. -/
theorem el_sitio_exige_votacion_coherente (s : Sitio) (h : s.Conforme) : s.votacion.Coherente :=
  h.2.2.2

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
  deriving Repr, DecidableEq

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

/-- [CE 116.5] «Disuelto el Congreso o expirado su mandato, si se produjere alguna de las situaciones
que dan lugar a cualquiera de dichos estados, las competencias del Congreso serán asumidas por su
Diputación Permanente.» La asunción exige que el Congreso esté disuelto o con el mandato expirado y que
concurra una de esas situaciones: con el Congreso disuelto y sin estado no hay asunción, porque la
Diputación Permanente tiene entonces las competencias del art. 78 y no las del Congreso. -/
def titularCompetencias (disuelto mandatoExpirado situacionExcepcional : Bool) : TitularCompetencias :=
  if (disuelto || mandatoExpirado) && situacionExcepcional then .diputacionPermanente else .elCongreso

example : titularCompetencias true false true = .diputacionPermanente := by decide
example : titularCompetencias false true true = .diputacionPermanente := by decide
example : titularCompetencias false false true = .elCongreso := by decide
/-- Congreso disuelto sin que se produzca ninguna de las situaciones de los estados: no hay asunción. -/
example : titularCompetencias true true false = .elCongreso := by decide

/-- [CE 116.5] La Diputación Permanente solo asume las competencias del Congreso si concurre alguna de
las situaciones que dan lugar a los estados del artículo. -/
theorem la_diputacion_solo_asume_con_situacion (d m s : Bool)
    (h : titularCompetencias d m s = .diputacionPermanente) : s = true := by
  cases s
  · simp [titularCompetencias] at h
  · rfl

/-- [CE 116.5] Expirado el mandato, con la situación concurrente, las competencias pasan a la Diputación
Permanente, esté o no disuelto el Congreso. -/
theorem mandato_expirado_diputacion_permanente (d : Bool) :
    titularCompetencias d true true = .diputacionPermanente := by
  cases d <;> rfl

/-- [CE 116.6] Contenido de una declaración de estado en lo relativo al principio de responsabilidad del
Gobierno y de sus agentes. -/
inductive ContenidoResponsabilidad where
  /-- La declaración mantiene el principio de responsabilidad. -/
  | mantiene
  /-- La declaración suspende o modifica el principio de responsabilidad. -/
  | suspende
  deriving Repr, DecidableEq

/-- [CE 116.6] «La declaración de los estados de alarma, de excepción y de sitio no modificarán el
principio de responsabilidad del Gobierno y de sus agentes reconocidos en la Constitución y en las
leyes»: la declaración que lo suspende no es admisible, sea cual sea el estado. -/
def ContenidoResponsabilidad.Admisible : ContenidoResponsabilidad → Prop
  | .mantiene => True
  | .suspende => False

instance : DecidablePred ContenidoResponsabilidad.Admisible := fun c => by
  cases c <;> simp only [ContenidoResponsabilidad.Admisible] <;> infer_instance

example : ContenidoResponsabilidad.Admisible .mantiene := by decide
example : ¬ ContenidoResponsabilidad.Admisible .suspende := by decide

/-- [CE 116.6] Ningún estado permite declarar suspendido el principio de responsabilidad del Gobierno y
de sus agentes. -/
theorem ningun_estado_suspende_la_responsabilidad :
    ¬ ContenidoResponsabilidad.Admisible .suspende := by
  decide

/-! ## Propuestas para el núcleo

Atendida:
* `AlMenosDias` (plazo mínimo) está en `Nucleo/Tiempo.lean`, junto a `DentroDeDias`, y la usa el
  art. 134.3 del Título VII.

Pendientes:
* `Mocion`, `Fase`, `Paso` y `transicion` —con la lista de mociones rechazadas que exige el art.
  113.4—: el procedimiento de la moción de censura lo reutilizan los arts. 114 y 115.2 y es el mismo
  esquema que la investidura del art. 99 (`TituloIV`). Un `Nucleo/Investidura.lean` exige mover a la
  vez los tipos del Título IV, que no se han tocado.
* `ViaNombramiento` y `Nombramiento` (arts. 99, 114 y 115): encajan en el mismo módulo de investidura
  pendiente.
* `Disolucion` y `Contexto` podrían compartirse con el Título II (disolución de las Cámaras por el
  Rey) y el Título IV (art. 99.5), que tampoco tienen hoy un tipo común de disolución.
* El cómputo en días de los plazos en meses o años aparece aquí (art. 115.3) y en los arts. 99.5,
  161.2 y 134.3: `Nucleo/Tiempo.lean` tiene ya `Plazo` y `DiasPorAnio`, pero no una equivalencia
  meses-días que los cuatro puedan compartir sin cambiar el parámetro de sus enunciados.
-/
end LeyEspanola.CE.TituloV
