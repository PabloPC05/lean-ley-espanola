import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.CE.Estructura

/-!
# Título III. Capítulo tercero. De los Tratados Internacionales (arts. 93-96)

Se formaliza:
* la autorización por ley orgánica de los tratados que atribuyen a una organización internacional el
  ejercicio de competencias derivadas de la Constitución, y quién garantiza su cumplimiento
  ([CE 93]);
* qué tratados exigen la previa autorización de las Cortes Generales ([CE 94.1]), comprobada por
  número de artículo para los derechos y deberes del Título I, y qué tratados solo exigen informar a
  las Cámaras ([CE 94.2]);
* la revisión constitucional previa cuando el tratado tiene estipulaciones contrarias a la
  Constitución ([CE 95.1]) y quién puede requerir al Tribunal Constitucional ([CE 95.2]);
* la incorporación al ordenamiento interno de los tratados válidamente celebrados y publicados, los
  modos admisibles de derogarlos, modificarlos o suspenderlos ([CE 96.1]) y la denuncia por el
  procedimiento del art. 94 ([CE 96.2]).

Simplificaciones:
* «Válidamente celebrado» ([CE 96.1]) se modela como un dato: la Constitución no regula aquí los
  vicios de la celebración, que dependen del Derecho internacional.
* El «acuerdo del Estado» ([CE 96.1]) y las reservas no aparecen en el texto y no se modelan.
* Del art. 94.1 se formaliza la lista de supuestos; el procedimiento parlamentario concreto de la
  autorización se remite a los Reglamentos y no se modela.

Interpretación: el art. 93 exige ley orgánica para autorizar la celebración; no basta la
autorización previa del art. 94.1, porque el art. 93 es una reserva específica de ley orgánica. Los
dos cauces se modelan por separado.

Interpretación: «competencias derivadas de la Constitución» ([CE 93]) no se enumera; se modela como
el hecho de que el tratado atribuya su ejercicio, dato que aporta quien aplica la norma.

No queda ningún artículo de este capítulo sin regla: los arts. 93 a 96 se formalizan todos, y lo que
la Constitución deja al Derecho internacional o a los Reglamentos se explica en cada declaración.
-/

namespace LeyEspanola.CE.TituloIII.Tratados

open LeyEspanola

/-! ## Art. 93. Tratados que atribuyen competencias a organizaciones internacionales -/

/-- [CE 93] Autorización de un tratado por el que se atribuye a una organización o institución
internacional el ejercicio de competencias derivadas de la Constitución. -/
structure AtribucionDeCompetencias where
  /-- Norma con la que se autoriza la celebración. -/
  leyDeAutorizacion : TipoNorma
  /-- Quién garantiza el cumplimiento del tratado y de las resoluciones de la organización: las
  Cortes Generales o el Gobierno, «según los casos», que la Constitución no reparte. -/
  garante : Organo
  deriving Repr, DecidableEq

/-- [CE 93] La atribución del ejercicio de competencias derivadas de la Constitución solo puede
autorizarse mediante ley orgánica. -/
def AtribucionDeCompetencias.Autorizada (a : AtribucionDeCompetencias) : Prop :=
  a.leyDeAutorizacion = .leyOrganica

instance (a : AtribucionDeCompetencias) : Decidable a.Autorizada :=
  inferInstanceAs (Decidable (_ = _))

/-- [CE 93] La garantía del cumplimiento corresponde a las Cortes Generales o al Gobierno. -/
def AtribucionDeCompetencias.GaranteAdmisible (a : AtribucionDeCompetencias) : Prop :=
  a.garante = .cortesGenerales ∨ a.garante = .gobierno

instance (a : AtribucionDeCompetencias) : Decidable a.GaranteAdmisible :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [CE 93] Autorización conforme: ley orgánica y garantía a cargo de las Cortes o del Gobierno. -/
def AtribucionDeCompetencias.Valida (a : AtribucionDeCompetencias) : Prop :=
  a.Autorizada ∧ a.GaranteAdmisible

instance (a : AtribucionDeCompetencias) : Decidable a.Valida :=
  inferInstanceAs (Decidable (_ ∧ _))

example : AtribucionDeCompetencias.Valida
    { leyDeAutorizacion := .leyOrganica, garante := .gobierno } := by decide

/-- [CE 93] Una ley ordinaria no autoriza la atribución de competencias: hace falta ley orgánica. -/
example : ¬ AtribucionDeCompetencias.Valida
    { leyDeAutorizacion := .leyOrdinaria, garante := .gobierno } := by decide

/-- [CE 93] El Tribunal Constitucional no es el garante del cumplimiento que el art. 93 designa. -/
example : ¬ AtribucionDeCompetencias.GaranteAdmisible
    { leyDeAutorizacion := .leyOrganica, garante := .tribunalConstitucional } := by decide

/-- [CE 93] Sin ley orgánica no hay autorización, sea cual sea el garante. -/
theorem ley_ordinaria_no_autoriza_la_atribucion (a : AtribucionDeCompetencias)
    (h : a.leyDeAutorizacion ≠ .leyOrganica) : ¬ a.Autorizada := by
  intro ha
  exact h ha

/-- [CE 93] Corolario: la atribución de competencias nunca se autoriza por decreto-ley. -/
theorem un_decreto_ley_no_autoriza_la_atribucion : ¬ AtribucionDeCompetencias.Autorizada
    { leyDeAutorizacion := .decretoLey, garante := .gobierno } := by decide

/-! ## Art. 94. Tratados que exigen autorización previa de las Cortes -/

/-- ¿Alguno de estos artículos está en el título `t` de la Constitución? -/
-- ENLACE: CE art. 86 (TituloIII.Leyes) usa el mismo criterio para el decreto-ley.
def AfectaTitulo (articulos : List Articulo) (t : Titulo) : Bool :=
  articulos.any (fun a => a.enTitulo t)

/-- [CE 94.1] Rasgos de un tratado o convenio que la Constitución toma en cuenta para exigir la
previa autorización de las Cortes Generales. La atribución de competencias del art. 93 se modela
aparte, en `AtribucionDeCompetencias`. -/
structure Tratado where
  /-- [CE 94.1.a] De carácter político. -/
  politico : Bool := false
  /-- [CE 94.1.b] De carácter militar. -/
  militar : Bool := false
  /-- [CE 94.1.c] Afecta a la integridad territorial del Estado. -/
  integridadTerritorial : Bool := false
  /-- [CE 94.1.c] Preceptos constitucionales que afecta: los del Título I son los derechos y deberes
  fundamentales a los que se refiere el precepto. -/
  articulos : List Articulo := []
  /-- [CE 94.1.d] Implica obligaciones financieras para la Hacienda Pública. -/
  obligacionesFinancieras : Bool := false
  /-- [CE 94.1.e] Supone modificación o derogación de alguna ley o exige medidas legislativas para
  su ejecución. -/
  modificaOExigeLey : Bool := false
  /-- [CE 96.1] Válidamente celebrado. -/
  valido : Bool := false
  /-- [CE 96.1] Publicado oficialmente en España. -/
  publicado : Bool := false
  deriving Repr, DecidableEq

/-- [CE 94.1.c] ¿Afecta a derechos y deberes fundamentales establecidos en el Título I? -/
def Tratado.AfectaTituloI (t : Tratado) : Prop := AfectaTitulo t.articulos .i = true

instance (t : Tratado) : Decidable t.AfectaTituloI :=
  inferInstanceAs (Decidable (AfectaTitulo t.articulos .i = true))

/-- [CE 94.1] Tratados o convenios cuya celebración requiere la previa autorización de las Cortes
Generales: los políticos, los militares, los que afectan a la integridad territorial o a los
derechos y deberes fundamentales del Título I, los que implican obligaciones financieras para la
Hacienda Pública y los que modifican o derogan alguna ley o exigen medidas legislativas. -/
def Tratado.RequiereAutorizacionPrevia (t : Tratado) : Prop :=
  t.politico = true ∨ t.militar = true ∨ t.integridadTerritorial = true ∨ t.AfectaTituloI ∨
  t.obligacionesFinancieras = true ∨ t.modificaOExigeLey = true

instance (t : Tratado) : Decidable t.RequiereAutorizacionPrevia := by
  unfold Tratado.RequiereAutorizacionPrevia
  infer_instance

/-- [CE 94.2] De los restantes tratados o convenios, el Congreso y el Senado serán inmediatamente
informados: basta la información, no la autorización. -/
def Tratado.SoloRequiereInformacion (t : Tratado) : Prop := ¬ t.RequiereAutorizacionPrevia

instance (t : Tratado) : Decidable t.SoloRequiereInformacion :=
  inferInstanceAs (Decidable (¬ _))

/-- [CE 94.1] Cada uno de los supuestos de los apartados a, b y d exige autorización previa. -/
example : Tratado.RequiereAutorizacionPrevia { politico := true } := by decide
example : Tratado.RequiereAutorizacionPrevia { militar := true } := by decide
example : Tratado.RequiereAutorizacionPrevia { obligacionesFinancieras := true } := by decide

/-- [CE 94.1.e] Modificar una ley o exigir medidas legislativas para su ejecución también la exige. -/
example : Tratado.RequiereAutorizacionPrevia { modificaOExigeLey := true } := by decide

/-- [CE 94.1.c] Un tratado que afecta al art. 24 (tutela judicial) toca derechos del Título I y
exige autorización previa. -/
example : Tratado.RequiereAutorizacionPrevia { articulos := [24] } := by decide

/-- [CE 94.1.c] Un tratado que solo afecta al art. 149 (competencias del Estado) no toca derechos del
Título I y no entra por ese supuesto. -/
example : ¬ Tratado.RequiereAutorizacionPrevia { articulos := [149] } := by decide

/-- [CE 94.2] Un tratado de los «restantes» no exige autorización previa. -/
example : Tratado.SoloRequiereInformacion { articulos := [149] } := by decide

/-- [CE 94.1] Un tratado de carácter político exige siempre autorización previa de las Cortes. -/
theorem un_tratado_politico_exige_autorizacion (t : Tratado) (h : t.politico = true) :
    t.RequiereAutorizacionPrevia :=
  Or.inl h

/-- [CE 94.1.c] Un tratado que afecta a derechos del Título I exige autorización previa. -/
theorem un_tratado_sobre_el_titulo_i_exige_autorizacion (t : Tratado) (h : t.AfectaTituloI) :
    t.RequiereAutorizacionPrevia :=
  Or.inr (Or.inr (Or.inr (Or.inl h)))

/-- [CE 94.2] De los demás tratados solo hay que informar a las Cámaras. -/
theorem de_los_demas_tratados_basta_informar (t : Tratado)
    (h : ¬ t.RequiereAutorizacionPrevia) : t.SoloRequiereInformacion := h

/-- [CE 94.1] [CE 94.2] Prestación del consentimiento del Estado para obligarse por medio de un
tratado o convenio. -/
structure Consentimiento where
  /-- Tratado de que se trata. -/
  tratado : Tratado
  /-- [CE 94.1] Autorización previa de las Cortes Generales. -/
  autorizadoPorLasCortes : Bool
  /-- [CE 94.2] Congreso y Senado informados de la conclusión del tratado. -/
  camarasInformadas : Bool
  deriving Repr, DecidableEq

/-- [CE 94.1] [CE 94.2] El consentimiento se presta conforme al art. 94 si los tratados que exigen
autorización previa la tienen y de los demás se informó a las Cámaras. -/
def Consentimiento.Conforme (c : Consentimiento) : Prop :=
  (c.tratado.RequiereAutorizacionPrevia → c.autorizadoPorLasCortes = true) ∧
  (¬ c.tratado.RequiereAutorizacionPrevia → c.camarasInformadas = true)

instance (c : Consentimiento) : Decidable c.Conforme := by
  unfold Consentimiento.Conforme
  infer_instance

/-- [CE 94.1] Con autorización de las Cortes y sin información a las Cámaras, un tratado político
presta conforme su consentimiento. -/
example : Consentimiento.Conforme
    { tratado := { politico := true }, autorizadoPorLasCortes := true
      camarasInformadas := false } := by decide

/-- [CE 94.1] Sin autorización de las Cortes no hay consentimiento válido para un tratado político. -/
example : ¬ Consentimiento.Conforme
    { tratado := { politico := true }, autorizadoPorLasCortes := false
      camarasInformadas := true } := by decide

/-- [CE 94.2] De un tratado que no exige autorización, sin información a las Cámaras, no hay
consentimiento válido. -/
example : ¬ Consentimiento.Conforme
    { tratado := { articulos := [149] }, autorizadoPorLasCortes := false
      camarasInformadas := false } := by decide

/-- [CE 94.1] Sin autorización previa de las Cortes no se presta el consentimiento para obligarse
por un tratado de los del art. 94.1. -/
theorem sin_autorizacion_no_hay_consentimiento (c : Consentimiento)
    (hreq : c.tratado.RequiereAutorizacionPrevia) (h : c.autorizadoPorLasCortes = false) :
    ¬ c.Conforme := by
  simp [Consentimiento.Conforme, hreq, h]

/-- [CE 94.2] Y de los restantes tratados, el consentimiento exige que se haya informado a las
Cámaras. -/
theorem de_los_demas_hay_que_informar (c : Consentimiento)
    (hnr : ¬ c.tratado.RequiereAutorizacionPrevia) :
    c.Conforme ↔ c.camarasInformadas = true := by
  constructor
  · intro hc
    exact hc.2 hnr
  · intro h
    exact ⟨fun hr => absurd hr hnr, fun _ => h⟩

/-! ## Art. 95. Control previo de constitucionalidad -/

/-- [CE 95.1] La celebración de un tratado internacional que contenga estipulaciones contrarias a la
Constitución exigirá la previa revisión constitucional. -/
def ExigeRevisionPrevia (contrariasALaConstitucion : Bool) : Prop :=
  contrariasALaConstitucion = true

instance (c : Bool) : Decidable (ExigeRevisionPrevia c) :=
  inferInstanceAs (Decidable (_ = true))

/-- [CE 95.1] Con estipulaciones contrarias hay que revisar la Constitución; sin ellas, no. -/
example : ExigeRevisionPrevia true := by decide
example : ¬ ExigeRevisionPrevia false := by decide

/-- [CE 95.1] Sin estipulaciones contrarias a la Constitución no hace falta revisar la Constitución
antes de celebrar el tratado. -/
theorem sin_contradiccion_no_hace_falta_revision (c : Bool) (h : c = false) :
    ¬ ExigeRevisionPrevia c := by
  simp [ExigeRevisionPrevia, h]

/-- [CE 95.2] Pueden requerir al Tribunal Constitucional para que declare si existe o no
contradicción el Gobierno o cualquiera de las Cámaras. -/
def PuedeRequerir (o : Organo) : Prop :=
  o = .gobierno ∨ o = .camara .congreso ∨ o = .camara .senado

instance (o : Organo) : Decidable (PuedeRequerir o) := by
  unfold PuedeRequerir
  infer_instance

/-- [CE 95.2] Los tres legitimados por el art. 95.2. -/
example : PuedeRequerir .gobierno := by decide
example : PuedeRequerir (.camara .congreso) := by decide
example : PuedeRequerir (.camara .senado) := by decide

/-- [CE 95.2] Ni el Tribunal Supremo ni el Defensor del Pueblo están legitimados por el art. 95.2. -/
example : ¬ PuedeRequerir .tribunalSupremo := by decide
example : ¬ PuedeRequerir .defensorPueblo := by decide

/-- [CE 95.2] Requerimiento al Tribunal Constitucional con su resultado. -/
structure Requerimiento where
  /-- Quién lo plantea. -/
  requirente : Organo
  /-- Declaración del Tribunal: `some true` si hay contradicción y `some false` si no la hay;
  `none` mientras no se pronuncie. -/
  declaracion : Option Bool := none
  deriving Repr, DecidableEq

/-- [CE 95.2] El requerimiento es admisible si lo plantea el Gobierno o una de las Cámaras. -/
def Requerimiento.Admisible (r : Requerimiento) : Prop := PuedeRequerir r.requirente

instance (r : Requerimiento) : Decidable r.Admisible :=
  inferInstanceAs (Decidable (PuedeRequerir r.requirente))

example : Requerimiento.Admisible { requirente := .camara .congreso } := by decide
example : ¬ Requerimiento.Admisible { requirente := .tribunalSupremo } := by decide

/-- [CE 95.2] El Gobierno puede requerir al Tribunal Constitucional. -/
theorem el_gobierno_puede_requerir : PuedeRequerir .gobierno := by decide

/-- [CE 95.2] Cualquiera de las Cámaras puede requerir al Tribunal Constitucional. -/
theorem las_camaras_pueden_requerir :
    PuedeRequerir (.camara .congreso) ∧ PuedeRequerir (.camara .senado) := by decide

/-- [CE 95.2] Fuera del Gobierno y de las Cámaras no hay legitimación: el requerimiento no es
admisible. -/
theorem fuera_del_gobierno_y_las_camaras_no_hay_legitimacion (o : Organo)
    (h : o ≠ .gobierno) (hc : o ≠ .camara .congreso) (hs : o ≠ .camara .senado) :
    ¬ PuedeRequerir o := by
  rintro (h' | h' | h')
  · exact h h'
  · exact hc h'
  · exact hs h'

/-! ## Art. 96. Incorporación al ordenamiento interno y denuncia -/

/-- [CE 96.1] Los tratados internacionales válidamente celebrados, una vez publicados oficialmente en
España, forman parte del ordenamiento interno. -/
def Tratado.ParteDelOrdenamientoInterno (t : Tratado) : Prop :=
  t.valido = true ∧ t.publicado = true

instance (t : Tratado) : Decidable t.ParteDelOrdenamientoInterno :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 96.1] Válido y publicado forma parte del ordenamiento interno; sin publicación, no. -/
example : Tratado.ParteDelOrdenamientoInterno { valido := true, publicado := true } := by decide
example : ¬ Tratado.ParteDelOrdenamientoInterno { valido := true, publicado := false } := by decide

/-- [CE 96.1] Un tratado válidamente celebrado que aún no se ha publicado oficialmente no forma
parte del ordenamiento interno. -/
theorem sin_publicacion_no_hay_derecho_interno (t : Tratado) (h : t.publicado = false) :
    ¬ t.ParteDelOrdenamientoInterno := by
  simp [Tratado.ParteDelOrdenamientoInterno, h]

/-- [CE 96.1] Modos de derogar, modificar o suspender las disposiciones de un tratado. -/
inductive ModoDeModificacion where
  /-- La forma prevista en el propio tratado. -/
  | propioTratado
  /-- Las normas generales del Derecho internacional. -/
  | derechoInternacionalGeneral
  /-- Una ley interna. -/
  | leyInterna
  deriving Repr, DecidableEq

/-- [CE 96.1] Las disposiciones de un tratado solo pueden derogarse, modificarse o suspenderse en la
forma prevista en el propio tratado o de acuerdo con las normas generales del Derecho internacional. -/
def ModoDeModificacion.Admisible : ModoDeModificacion → Prop
  | .propioTratado => True
  | .derechoInternacionalGeneral => True
  | .leyInterna => False

instance : (m : ModoDeModificacion) → Decidable m.Admisible
  | .propioTratado => isTrue trivial
  | .derechoInternacionalGeneral => isTrue trivial
  | .leyInterna => isFalse (by simp [ModoDeModificacion.Admisible])

/-- [CE 96.1] Los dos modos que el texto admite y el que no. -/
example : ModoDeModificacion.Admisible .propioTratado := by decide
example : ModoDeModificacion.Admisible .derechoInternacionalGeneral := by decide
example : ¬ ModoDeModificacion.Admisible .leyInterna := by decide

/-- [CE 96.1] Una ley interna no puede derogar, modificar ni suspender un tratado: solo el propio
tratado o el Derecho internacional general. -/
theorem una_ley_interna_no_deroga_un_tratado : ¬ ModoDeModificacion.Admisible .leyInterna := by
  decide

/-- [CE 96.2] Denuncia de un tratado o convenio internacional. -/
structure Denuncia where
  /-- Tratado denunciado. -/
  tratado : Tratado
  /-- ¿Se ha obtenido la autorización previa de las Cortes? -/
  autorizadoPorLasCortes : Bool
  /-- ¿Se ha informado a las Cámaras de la conclusión? -/
  camarasInformadas : Bool
  deriving Repr, DecidableEq

/-- [CE 96.2] La denuncia se somete al mismo procedimiento previsto para la aprobación en el
art. 94. -/
def Denuncia.ComoConsentimiento (d : Denuncia) : Consentimiento :=
  { tratado := d.tratado, autorizadoPorLasCortes := d.autorizadoPorLasCortes
    camarasInformadas := d.camarasInformadas }

/-- [CE 96.2] La denuncia es conforme si lo es el consentimiento por el mismo procedimiento. -/
def Denuncia.Conforme (d : Denuncia) : Prop := d.ComoConsentimiento.Conforme

instance (d : Denuncia) : Decidable d.Conforme :=
  inferInstanceAs (Decidable d.ComoConsentimiento.Conforme)

/-- [CE 96.2] Denuncia conforme de un tratado político, con la misma autorización que para
celebrarlo. -/
example : Denuncia.Conforme
    { tratado := { politico := true }, autorizadoPorLasCortes := true
      camarasInformadas := false } := by decide

/-- [CE 96.2] Denunciar un tratado político exige la autorización previa de las Cortes, igual que
celebrarlo. -/
theorem la_denuncia_exige_el_mismo_procedimiento (d : Denuncia)
    (hp : d.tratado.politico = true) (h : d.autorizadoPorLasCortes = false) : ¬ d.Conforme := by
  simp [Denuncia.Conforme, Denuncia.ComoConsentimiento, Consentimiento.Conforme,
    Tratado.RequiereAutorizacionPrevia, hp, h]

/-- [CE 96.2] De los tratados que no exigen autorización, para denunciarlos basta informar a las
Cámaras. -/
theorem la_denuncia_de_los_demas_solo_exige_informar (d : Denuncia)
    (hnr : ¬ d.tratado.RequiereAutorizacionPrevia) :
    d.Conforme ↔ d.camarasInformadas = true :=
  de_los_demas_hay_que_informar d.ComoConsentimiento hnr

/-! ## Propuestas para el núcleo

* `AfectaTitulo` (arts. 94.1.c y 86.1): el criterio de comprobar por número de artículo si una norma
  toca un título entero aparece en este capítulo y en el segundo; hoy está duplicado en
  `TituloIII/Leyes.lean`.
* `Tratado` con sus rasgos del art. 94.1 y `Tratado.RequiereAutorizacionPrevia`: lo usan el art. 94,
  el art. 95 y el art. 96.2, y lo usarán los títulos que remitan a tratados (arts. 63.2, 97, 149.1.3).
* `PuedeRequerir` (art. 95.2) y la legitimación ante el Tribunal Constitucional del art. 162.1: la
  misma lista de legitimados se repite en el Título IX.
* `ModoDeModificacion` (art. 96.1): la regla de que una ley interna no deroga un tratado es una
  pieza estable del ordenamiento y conviene tenerla en un solo sitio.
-/

end LeyEspanola.CE.TituloIII.Tratados
