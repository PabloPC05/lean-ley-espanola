import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.CE.Estructura

/-!
# Título X. De la reforma constitucional (arts. 166-169)

Módulo de referencia: es el ejemplo que siguen los demás títulos (ver `AGENTS.md`).

Se formaliza:
* quién puede iniciar una reforma ([CE 166]);
* qué procedimiento exige cada reforma según los artículos que toca ([CE 168.1]);
* cuándo queda aprobada por el procedimiento ordinario ([CE 167.1], [CE 167.2]) y por el agravado
  ([CE 168.1], [CE 168.2]);
* cuándo hay referéndum ([CE 167.3], [CE 168.3]);
* cuándo no puede iniciarse ([CE 169]).

Simplificaciones:
* La Comisión paritaria del art. 167.1 no se modela como paso propio: su texto es otro texto que
  se vota, y `AprobadaOrdinaria` se evalúa sobre la votación final de cada Cámara.
  Caso: el texto de la Comisión obtiene tres quintos en el Congreso y en el Senado: queda aprobado, y
  el modelo evalúa esas votaciones finales.
  Fuente: RCD 146.3 (el texto de la Comisión mixta paritaria «será sometido a votación en la que debe
  obtener la mayoría» de tres quintos); Sinopsis del art. 167
  (https://constitucion.congreso.es/detalle-articulo?numero=167): produce «un texto conciliador» que
  «será sometido a ambas Cámaras».
* El art. 168.2 no dice qué mayoría hace falta para que las Cámaras elegidas «ratifiquen la
  decisión»; la fija la ley de desarrollo: mayoría simple en el Congreso y absoluta en el Senado, de
  modo que la ratificación se recibe como dos votaciones y no como un dato booleano.
  Caso: el Congreso ratifica con 140 votos a favor, 100 en contra y 110 abstenciones: basta; el
  Senado, de 265 miembros, con 130 a favor no llega a la mayoría absoluta (133) y la decisión no
  queda ratificada.
  Fuente: RCD 147.4 (la decisión de las Cortes disueltas «será sometida a ratificación», sin mayoría
  propia, de modo que rige la del RCD 79.1: «la mayoría simple de los miembros presentes») y RS 159
  («deberá ratificar, por mayoría absoluta de sus miembros, la reforma propuesta»); Sinopsis del
  art. 168: en el Congreso «bastará la mayoría simple» y en el Senado se exige la absoluta.

Interpretaciones:
* El art. 168 no dice si reformar el propio art. 168 va por el 167 (lectura literal, adoptada) o por
  el 168 (doble reforma); la bifurcación queda en `Criterios.reformaDel168PorEl168`.
  Caso: se reforma el art. 168 por el 167 —tres quintos y referéndum solo si lo piden una décima
  parte— para quitar la protección del Título II y luego se reforma este: con la lectura literal el
  segundo paso también va por el 167.
  Fuente: Sinopsis del art. 168 (https://constitucion.congreso.es/detalle-articulo?numero=168): la
  lectura literal lleva al 167, y parte de la doctrina lo ha tildado de «fraude legal por ir contra el
  espíritu de la Constitución»; no cita ninguna STC ni dictamen del Consejo de Estado.
-/

namespace LeyEspanola.CE.TituloX

open LeyEspanola

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 168: ¿reformar el propio art. 168 va por el procedimiento agravado? `false` = no, porque el
  Título X no figura entre las partes protegidas del art. 168.1 (lectura literal, adoptada); `true` =
  sí, porque de otro modo se elude la protección en dos pasos.
  Caso: se reforma el art. 168 por el 167 para quitar la protección del Título II y luego se reforma
  este: con `false` el segundo paso también va por el 167; con `true`, por el 168.
  Fuente: Sinopsis del art. 168 (https://constitucion.congreso.es/detalle-articulo?numero=168): la
  lectura literal lleva al 167, y parte de la doctrina lo ha tildado de «fraude legal por ir contra el
  espíritu de la Constitución»; no cita ninguna STC ni dictamen del Consejo de Estado. -/
  reformaDel168PorEl168 : Bool := false

/-! ## Iniciativa -/

/-- [CE 166] La iniciativa de reforma constitucional se ejerce en los términos de los apartados 1
y 2 del art. 87: Gobierno, Congreso, Senado y Asambleas de las Comunidades Autónomas. Queda fuera
la iniciativa popular del art. 87.3. -/
def PuedeIniciar : SujetoIniciativa → Prop
  | .popular => False
  | _ => True

instance : DecidablePred PuedeIniciar := fun s => by
  cases s <;> simp only [PuedeIniciar] <;> infer_instance

theorem popular_no_puede_iniciar : ¬ PuedeIniciar .popular := by decide

/-! ## Límite temporal -/

/-- [CE 169] No puede iniciarse la reforma en tiempo de guerra ni bajo un estado del art. 116. -/
def PuedeIniciarseEn (c : Coyuntura) : Prop :=
  c.guerra = false ∧ c.estado = none

instance (c : Coyuntura) : Decidable (PuedeIniciarseEn c) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : PuedeIniciarseEn Coyuntura.normal := by decide
example : ¬ PuedeIniciarseEn { estado := some .alarma } := by decide

/-! ## Qué procedimiento corresponde -/

/-- Una propuesta de reforma: revisión total o parcial de una lista de artículos. -/
structure Propuesta where
  total : Bool := false
  articulos : List Articulo := []
  deriving Repr

/-- [CE 168.1] Partes protegidas por el procedimiento agravado: Título preliminar, Capítulo 2,
Sección 1.ª del Título I (arts. 15 a 29) y Título II. -/
def Protegido (a : Articulo) : Bool :=
  a.enTitulo .preliminar || a.enSeccion .i 2 1 || a.enTitulo .ii

inductive Procedimiento where
  /-- Art. 167. -/
  | ordinario
  /-- Art. 168. -/
  | agravado
  deriving Repr, DecidableEq

/-- [CE 168.1] La revisión total o la que afecte a una parte protegida va por el art. 168; las
demás, por el art. 167. El caso del propio art. 168 lo decide el criterio `reformaDel168PorEl168`. -/
def procedimiento (p : Propuesta) (c : Criterios := {}) : Procedimiento :=
  if p.total || p.articulos.any Protegido || (c.reformaDel168PorEl168 && p.articulos.any (· == 168))
  then .agravado
  else .ordinario

/-- El art. 14 (igualdad) está en el Capítulo 2 del Título I pero antes de la Sección 1.ª:
reformarlo no exige el procedimiento agravado. -/
theorem art14_ordinario : procedimiento { articulos := [14] } = .ordinario := by decide

theorem art15_agravado : procedimiento { articulos := [15] } = .agravado := by decide
theorem art57_agravado : procedimiento { articulos := [57] } = .agravado := by decide

/-- Las cuatro reformas hechas hasta hoy (13.2 en 1992, 135 en 2011, 49 en 2024 y 69.3 en 2026)
caben en el procedimiento ordinario, que es el que se siguió. -/
theorem reformas_historicas_ordinarias :
    [13, 135, 49, 69].all (fun a => procedimiento { articulos := [a] } == .ordinario) := by
  decide

/-- Lectura literal, que es la adoptada por defecto: el Título X no está protegido, así que reformar
el propio art. 168 va por el art. 167 ([CE 168.1]). -/
theorem reformar_168_es_ordinario : procedimiento { articulos := [168] } = .ordinario := by decide

/-- Con la lectura que protege el propio art. 168, reformarlo exige el procedimiento agravado
([CE 168.1]). -/
theorem reformar_168_es_agravado_si_se_protege :
    procedimiento { articulos := [168] } { reformaDel168PorEl168 := true } = .agravado := by decide

/-- La doble reforma depende del criterio: el mismo proyecto de reforma del art. 168 va por el 167 o
por el 168 según la lectura ([CE 168.1]). -/
theorem la_doble_reforma_depende_del_criterio (c : Criterios) :
    procedimiento { articulos := [168] } { reformaDel168PorEl168 := true } = .agravado ∧
      procedimiento { articulos := [168] } c =
        (if c.reformaDel168PorEl168 then .agravado else .ordinario) := by
  cases c with
  | mk doble => cases doble <;> decide

/-! ## Procedimiento ordinario (art. 167) -/

/-- Votación final de cada Cámara sobre un mismo texto de reforma. -/
structure VotacionCortes where
  congreso : Votacion
  senado : Votacion
  deriving Repr

/-- [CE 167.1] [CE 167.2] La reforma queda aprobada si obtiene tres quintos en cada Cámara o,
en su defecto, mayoría absoluta en el Senado y dos tercios en el Congreso. -/
def AprobadaOrdinaria (v : VotacionCortes) : Prop :=
  (Mayoria.tresQuintos.Alcanza v.congreso ∧ Mayoria.tresQuintos.Alcanza v.senado) ∨
  (Mayoria.absoluta.Alcanza v.senado ∧ Mayoria.dosTercios.Alcanza v.congreso)

instance (v : VotacionCortes) : Decidable (AprobadaOrdinaria v) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Con dos tercios del Congreso basta la mayoría absoluta del Senado ([CE 167.2]), aunque el
Senado no llegue a tres quintos. -/
example : AprobadaOrdinaria
    { congreso := { miembros := 350, aFavor := 240, enContra := 110 }
      senado := { miembros := 265, aFavor := 140, enContra := 125 } } := by decide

/-- Sin mayoría absoluta en el Senado no hay vía del art. 167.2, aunque el Congreso sea unánime. -/
example : ¬ AprobadaOrdinaria
    { congreso := { miembros := 350, aFavor := 350, enContra := 0 }
      senado := { miembros := 265, aFavor := 130, enContra := 135 } } := by decide

/-- [CE 167.1] Una votación imposible no aprueba la reforma: cuatro mil votos a favor sobre 350
diputados no son tres quintos de la Cámara, porque votan más personas de las que la forman. Es el caso
del informe adversarial, y coincide con lo que el quórum del art. 79.1 ya rechazaba. -/
example : ¬ AprobadaOrdinaria
    { congreso := { miembros := 350, aFavor := 4000, enContra := 0 }
      senado := { miembros := 265, aFavor := 4000, enContra := 0 } } := by decide

/-- Si el Senado no llega a la mayoría absoluta, la reforma ordinaria no se aprueba, con
independencia del Congreso. -/
theorem sin_absoluta_senado_no_aprobada (v : VotacionCortes)
    (h : ¬ Mayoria.absoluta.Alcanza v.senado) : ¬ AprobadaOrdinaria v := by
  intro hv
  rcases hv with ⟨_, hs⟩ | ⟨hs, _⟩
  · exact h (Mayoria.tresQuintos_absoluta hs)
  · exact h hs

/-- Solicitud de referéndum tras una reforma ordinaria. -/
structure SolicitudReferendum where
  camara : Camara
  /-- Miembros de la Cámara que lo piden. -/
  solicitantes : Nat
  /-- Miembros de derecho de esa Cámara. -/
  miembros : Nat
  /-- Días transcurridos desde la aprobación por las Cortes. -/
  dias : Nat
  deriving Repr

/-- [CE 167.3] Hay referéndum si lo pide una décima parte de los miembros de cualquiera de las
Cámaras dentro de los quince días siguientes a la aprobación.

Interpretación: la Cámara ha de tener miembros. «Una décima parte de los miembros» supone un cuerpo
electoral con miembros, y una Cámara sin ninguno no puede pedir nada; sin esa condición, cero
solicitantes sobre cero miembros pedirían el referéndum.
Caso: 35 firmas de 350 diputados piden el referéndum; 0 firmas de una Cámara de 0 miembros, no.
Fuente: CE 167.3 («una décima parte de los miembros de cualquiera de las Cámaras»); la misma
condición de existencia del órgano que `Mayoria.Alcanza` ([CE 167.1]) exige en `Nucleo/Votacion`. -/
def SolicitudReferendum.Valida (s : SolicitudReferendum) : Prop :=
  0 < s.miembros ∧ 10 * s.solicitantes ≥ s.miembros ∧ s.dias ≤ 15

instance (s : SolicitudReferendum) : Decidable s.Valida :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Con 350 diputados bastan 35 firmas. -/
example : SolicitudReferendum.Valida ⟨.congreso, 35, 350, 15⟩ := by decide
example : ¬ SolicitudReferendum.Valida ⟨.congreso, 34, 350, 1⟩ := by decide
example : ¬ SolicitudReferendum.Valida ⟨.senado, 100, 265, 16⟩ := by decide
/-- Una Cámara sin miembros no pide el referéndum, aunque no falte ninguna firma. Es el caso del
informe adversarial. -/
example : ¬ SolicitudReferendum.Valida ⟨.congreso, 0, 0, 3⟩ := by decide

/-- [CE 167.3] En el procedimiento ordinario el referéndum solo se celebra si alguien lo pide
válidamente. -/
def HayReferendumOrdinario (solicitudes : List SolicitudReferendum) : Prop :=
  ∃ s ∈ solicitudes, s.Valida

instance (solicitudes : List SolicitudReferendum) : Decidable (HayReferendumOrdinario solicitudes) :=
  inferInstanceAs (Decidable (∃ s ∈ solicitudes, s.Valida))

/-- [CE 167.3] El predicado se comprueba con `decide` sobre la lista de solicitudes, que es lo que la
instancia permite. -/
example : ¬ HayReferendumOrdinario [] := by decide
example : HayReferendumOrdinario [⟨.congreso, 35, 350, 1⟩] := by decide
example : ¬ HayReferendumOrdinario [⟨.congreso, 34, 350, 1⟩, ⟨.senado, 10, 265, 20⟩] := by decide

/-! ## Procedimiento agravado (art. 168) -/

/-- Pasos del procedimiento agravado. -/
structure TramiteAgravado where
  /-- [CE 168.1] Aprobación del principio por las Cámaras salientes. -/
  principio : VotacionCortes
  /-- [CE 168.1] Disolución inmediata de las Cortes. -/
  disolucion : Bool
  /-- [CE 168.2] Ratificación de la decisión por el Congreso elegido, por mayoría simple. -/
  ratificacionCongreso : Votacion
  /-- [CE 168.2] Ratificación de la decisión por el Senado elegido, por mayoría absoluta. -/
  ratificacionSenado : Votacion
  /-- [CE 168.2] Votación del nuevo texto por las Cámaras elegidas. -/
  texto : VotacionCortes
  /-- [CE 168.3] Resultado del referéndum de ratificación, siempre obligatorio. -/
  referendum : Bool
  deriving Repr

/-- [CE 168.1] [CE 168.2] Aprobación por las Cortes: dos tercios de cada Cámara para el principio,
disolución, ratificación por mayoría simple del Congreso y absoluta del Senado, y dos tercios de ambas
Cámaras para el texto.
Caso: se ratifica con 140 a favor, 100 en contra y 110 abstenciones en el Congreso, y el Senado de 265
miembros vota 130 a favor: la ratificación del Congreso basta y la del Senado no.
Fuente: RCD 147.4 con 79.1 y RS 159; Sinopsis del art. 168. -/
def TramiteAgravado.AprobadaPorCortes (t : TramiteAgravado) : Prop :=
  Mayoria.dosTercios.Alcanza t.principio.congreso ∧
  Mayoria.dosTercios.Alcanza t.principio.senado ∧
  t.disolucion = true ∧
  Mayoria.simple.Alcanza t.ratificacionCongreso ∧
  Mayoria.absoluta.Alcanza t.ratificacionSenado ∧
  Mayoria.dosTercios.Alcanza t.texto.congreso ∧
  Mayoria.dosTercios.Alcanza t.texto.senado

instance (t : TramiteAgravado) : Decidable t.AprobadaPorCortes := by
  unfold TramiteAgravado.AprobadaPorCortes; infer_instance

/-- [CE 168.3] La reforma agravada solo entra si además la ratifica el referéndum. -/
def TramiteAgravado.Aprobada (t : TramiteAgravado) : Prop :=
  t.AprobadaPorCortes ∧ t.referendum = true

instance (t : TramiteAgravado) : Decidable t.Aprobada :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Una votación que alcanza los dos tercios en las dos Cámaras. -/
def dosTerciosDeAmbasCamaras : VotacionCortes :=
  { congreso := { miembros := 350, aFavor := 234, enContra := 116 }
    senado := { miembros := 265, aFavor := 177, enContra := 88 } }

/-- Un trámite agravado con el principio y el texto aprobados por dos tercios de ambas Cámaras, y la
ratificación del Congreso con 140 votos a favor, 100 en contra y 110 abstenciones. Los votos del
Senado en la ratificación se indican aparte. -/
def tramiteAgravado (aFavorSenado : Nat) : TramiteAgravado where
  principio := dosTerciosDeAmbasCamaras
  disolucion := true
  ratificacionCongreso := { miembros := 350, aFavor := 140, enContra := 100, abstenciones := 110 }
  ratificacionSenado := { miembros := 265, aFavor := aFavorSenado, enContra := 265 - aFavorSenado }
  texto := dosTerciosDeAmbasCamaras
  referendum := true

/-- [CE 168.2] Con 140 votos a favor y 110 abstenciones el Congreso ratifica: la mayoría es simple y
las abstenciones no cuentan. El Senado necesita la mayoría absoluta: 133 de 265 basta y 130 no. -/
example : (tramiteAgravado 133).Aprobada := by decide
example : ¬ (tramiteAgravado 130).AprobadaPorCortes := by decide

/-- [CE 168.2] La ratificación del Congreso es por mayoría simple y la del Senado por mayoría
absoluta: el mismo número de votos a favor sirve o no según la Cámara. -/
theorem la_ratificacion_necesita_mayorias_distintas :
    Mayoria.simple.Alcanza (tramiteAgravado 133).ratificacionCongreso ∧
      Mayoria.absoluta.Alcanza (tramiteAgravado 133).ratificacionSenado ∧
        ¬ Mayoria.absoluta.Alcanza (tramiteAgravado 130).ratificacionSenado := by
  decide

/-- Sin referéndum favorable no hay reforma agravada, aunque las Cortes la aprueben por
unanimidad. -/
theorem agravada_exige_referendum (t : TramiteAgravado) (h : t.referendum = false) :
    ¬ t.Aprobada := by
  simp [TramiteAgravado.Aprobada, h]

/-- Todo texto aprobado por el procedimiento agravado habría alcanzado también los tres quintos
del procedimiento ordinario en las Cámaras que lo votaron. -/
theorem agravada_supera_ordinaria (t : TramiteAgravado) (h : t.AprobadaPorCortes) :
    AprobadaOrdinaria t.texto :=
  Or.inl ⟨Mayoria.dosTercios_tresQuintos h.2.2.2.2.2.1,
          Mayoria.dosTercios_tresQuintos h.2.2.2.2.2.2⟩

end LeyEspanola.CE.TituloX
