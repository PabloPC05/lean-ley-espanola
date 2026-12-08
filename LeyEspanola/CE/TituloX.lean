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
* El art. 168.2 no dice qué mayoría hace falta para que las Cámaras elegidas «ratifiquen la
  decisión»; se deja como dato (`ratificada : Bool`).
-/

namespace LeyEspanola.CE.TituloX

open LeyEspanola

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
demás, por el art. 167. -/
def procedimiento (p : Propuesta) : Procedimiento :=
  if p.total || p.articulos.any Protegido then .agravado else .ordinario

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

/-- Lectura literal: el Título X no está protegido, así que reformar el propio art. 168 va por
el art. 167. (La doctrina discute si eso permitiría eludir el art. 168 en dos pasos.) -/
theorem reformar_168_es_ordinario : procedimiento { articulos := [168] } = .ordinario := by decide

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

/-- Si el Senado no llega a la mayoría absoluta, la reforma ordinaria no se aprueba, con
independencia del Congreso. -/
theorem sin_absoluta_senado_no_aprobada (v : VotacionCortes)
    (h : ¬ Mayoria.absoluta.Alcanza v.senado) (hm : 0 < v.senado.miembros) :
    ¬ AprobadaOrdinaria v := by
  intro hv
  rcases hv with ⟨_, hs⟩ | ⟨hs, _⟩
  · exact h (Mayoria.tresQuintos_absoluta hm hs)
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
Cámaras dentro de los quince días siguientes a la aprobación. -/
def SolicitudReferendum.Valida (s : SolicitudReferendum) : Prop :=
  10 * s.solicitantes ≥ s.miembros ∧ s.dias ≤ 15

instance (s : SolicitudReferendum) : Decidable s.Valida :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Con 350 diputados bastan 35 firmas. -/
example : SolicitudReferendum.Valida ⟨.congreso, 35, 350, 15⟩ := by decide
example : ¬ SolicitudReferendum.Valida ⟨.congreso, 34, 350, 1⟩ := by decide
example : ¬ SolicitudReferendum.Valida ⟨.senado, 100, 265, 16⟩ := by decide

/-- [CE 167.3] En el procedimiento ordinario el referéndum solo se celebra si alguien lo pide
válidamente. -/
def HayReferendumOrdinario (solicitudes : List SolicitudReferendum) : Prop :=
  ∃ s ∈ solicitudes, s.Valida

/-! ## Procedimiento agravado (art. 168) -/

/-- Pasos del procedimiento agravado. -/
structure TramiteAgravado where
  /-- [CE 168.1] Aprobación del principio por las Cámaras salientes. -/
  principio : VotacionCortes
  /-- [CE 168.1] Disolución inmediata de las Cortes. -/
  disolucion : Bool
  /-- [CE 168.2] Las Cámaras elegidas ratifican la decisión (la Constitución no fija la
  mayoría). -/
  ratificada : Bool
  /-- [CE 168.2] Votación del nuevo texto por las Cámaras elegidas. -/
  texto : VotacionCortes
  /-- [CE 168.3] Resultado del referéndum de ratificación, siempre obligatorio. -/
  referendum : Bool
  deriving Repr

/-- [CE 168.1] [CE 168.2] Aprobación por las Cortes: dos tercios de cada Cámara para el
principio, disolución, ratificación y dos tercios de ambas Cámaras para el texto. -/
def TramiteAgravado.AprobadaPorCortes (t : TramiteAgravado) : Prop :=
  Mayoria.dosTercios.Alcanza t.principio.congreso ∧
  Mayoria.dosTercios.Alcanza t.principio.senado ∧
  t.disolucion = true ∧ t.ratificada = true ∧
  Mayoria.dosTercios.Alcanza t.texto.congreso ∧
  Mayoria.dosTercios.Alcanza t.texto.senado

instance (t : TramiteAgravado) : Decidable t.AprobadaPorCortes := by
  unfold TramiteAgravado.AprobadaPorCortes; infer_instance

/-- [CE 168.3] La reforma agravada solo entra si además la ratifica el referéndum. -/
def TramiteAgravado.Aprobada (t : TramiteAgravado) : Prop :=
  t.AprobadaPorCortes ∧ t.referendum = true

instance (t : TramiteAgravado) : Decidable t.Aprobada :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Sin referéndum favorable no hay reforma agravada, aunque las Cortes la aprueben por
unanimidad. -/
theorem agravada_exige_referendum (t : TramiteAgravado) (h : t.referendum = false) :
    ¬ t.Aprobada := by
  simp [TramiteAgravado.Aprobada, h]

/-- Todo texto aprobado por el procedimiento agravado habría alcanzado también los tres quintos
del procedimiento ordinario en las Cámaras que lo votaron. -/
theorem agravada_supera_ordinaria (t : TramiteAgravado) (h : t.AprobadaPorCortes) :
    AprobadaOrdinaria t.texto :=
  Or.inl ⟨Mayoria.dosTercios_tresQuintos h.2.2.2.2.1,
          Mayoria.dosTercios_tresQuintos h.2.2.2.2.2⟩

end LeyEspanola.CE.TituloX
