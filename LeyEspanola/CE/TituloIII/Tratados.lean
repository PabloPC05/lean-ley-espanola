import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.Fuentes
import LeyEspanola.CE.Estructura

/-!
# Título III. Capítulo tercero. De los Tratados Internacionales (arts. 93-96)

Se formaliza:
* la autorización por ley orgánica de los tratados que atribuyen a una organización internacional el
  ejercicio de competencias derivadas de la Constitución, y quién garantiza su cumplimiento
  ([CE 93]);
* qué tratados exigen la previa autorización de las Cortes Generales ([CE 94.1]), con los derechos y
  deberes del Título I comprobados por capítulo, y qué tratados solo exigen informar a las Cámaras
  ([CE 94.2]);
* la revisión constitucional previa cuando el tratado tiene estipulaciones contrarias a la
  Constitución ([CE 95.1]) —que además es requisito del consentimiento— y quién puede requerir al
  Tribunal Constitucional ([CE 95.2]);
* la incorporación al ordenamiento interno de los tratados válidamente celebrados y publicados, los
  modos admisibles de derogarlos, modificarlos o suspenderlos ([CE 96.1]) y la denuncia por el
  procedimiento del art. 94 ([CE 96.2]).

Simplificaciones:
* [CE 96.1] «Válidamente celebrado» se modela como un dato: la Constitución no regula aquí los
  vicios de la celebración, que dependen del Derecho internacional.
  Caso: un tratado firmado sin poderes y publicado forma parte del ordenamiento con el dato `valido`
  a `true` y no lo forma con `false`.
  Fuente: Sinopsis del art. 96 (https://constitucion.congreso.es/detalle-articulo?numero=96): se
  exigen la publicación y la celebración válida, y la publicación es requisito de aplicabilidad, no de
  validez; la Sinopsis no desarrolla los vicios de la celebración.
* [CE 94.1] Del art. 94.1 se formaliza la lista de supuestos; el procedimiento parlamentario concreto
  de la autorización se remite a los Reglamentos y no se modela.
  Caso: una autorización dada por decreto-ley no vale para el art. 94.1, pero el modelo, que solo
  comprueba la lista de supuestos, no lo ve.
  Fuente: RC arts. 155.3-4 y 158 (solicitud en noventa días, ampliables a ciento ochenta, y decisión
  del Congreso por mayoría absoluta si no hay acuerdo en la Comisión Mixta); RS art. 145; Sinopsis
  del art. 94 (https://constitucion.congreso.es/detalle-articulo?numero=94), con la STC 155/2005,
  FJ 5: el decreto-ley no es forma válida para la autorización.

Interpretación: el art. 93 exige ley orgánica para autorizar la celebración; no basta la
autorización previa del art. 94.1, porque el art. 93 es una reserva específica de ley orgánica. Los
dos cauces se modelan por separado.

Caso: un tratado de cesión de competencias que solo cuenta con la autorización previa del art. 94.1,
sin ley orgánica, no es conforme.
Fuente: RC art. 154 (la celebración de tratados que atribuyan competencias derivadas de la
Constitución «requerirá la previa aprobación por las Cortes de una Ley Orgánica de autorización») y
Sinopsis del art. 93 (https://constitucion.congreso.es/detalle-articulo?numero=93): la autorización
por ley orgánica es previa al consentimiento.

Interpretación: «competencias derivadas de la Constitución» ([CE 93]) no se enumera; se modela como
el hecho de que el tratado atribuya su ejercicio, dato que aporta quien aplica la norma.

Caso: un tratado que atribuyera a una organización internacional la potestad de reformar la
Constitución no cabe por el art. 93; el modelo, que toma el dato «el tratado atribuye su ejercicio»,
no lo sabe.
Fuente: Sinopsis del art. 93 (https://constitucion.congreso.es/detalle-articulo?numero=93): se cede
el ejercicio, no la titularidad; el DTC 1/1992, FJ 4, declara que la potestad de reforma no es
cedible, y el DTC 1/2004, FJ 3-4, distingue primacía de supremacía.

Criterios interpretativos: `Criterios.tituloIEnteroEnLaAutorizacionPrevia` recoge la bifurcación del
art. 94.1.c sobre qué parte del Título I cuenta como «derechos y deberes fundamentales». Las
definiciones afectadas reciben los criterios con valor por defecto y los teoremas que no dependen de
la lectura se enuncian `∀ c : Criterios`.

No queda ningún artículo de este capítulo sin regla: los arts. 93 a 96 se formalizan todos, y lo que
la Constitución deja al Derecho internacional o a los Reglamentos se explica en cada declaración.
-/

namespace LeyEspanola.CE.TituloIII.Tratados

open LeyEspanola

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 94.1.c: «derechos y deberes fundamentales establecidos en el Título I». `false` = los
  Capítulos I y II del Título I (arts. 11 a 38), sin los principios rectores del Capítulo III ni las
  garantías de los Capítulos IV y V (lectura adoptada por defecto); `true` = cualquier artículo del
  Título I. El apartado reproduce la rúbrica del Título I («De los derechos y deberes fundamentales»):
  el Capítulo II (arts. 14 a 38) los enuncia y el Capítulo I (arts. 11 a 13) fija la titularidad y el
  régimen de los extranjeros, que el art. 13.1 remite a «los términos que establezcan los tratados y
  la ley». No se modela la lectura que reduce la expresión a la Sección 1.ª del Capítulo II (arts. 15
  a 29): dejaría sin contenido el término «deberes» y donde la Constitución quiere ceñirse a una
  sección la nombra (arts. 53.2 y 168.1). La doctrina del Consejo de Estado, según la Sinopsis, se
  inclina por interpretar «afectar» ampliamente.
  Caso: un tratado que afecta al art. 47 (vivienda, Capítulo III) exige autorización previa con la
  lectura del Título I entero y solo información a las Cámaras con la restringida.
  Fuente: Sinopsis del art. 94 (https://constitucion.congreso.es/detalle-articulo?numero=94): no
  precisa el alcance de «derechos y deberes fundamentales» y recoge que la doctrina del Consejo de
  Estado se inclina por una interpretación amplia de «afectar». -/
  tituloIEnteroEnLaAutorizacionPrevia : Bool := false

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
  /-- [CE 94.1.c] Preceptos constitucionales que afecta. -/
  articulos : List Articulo := []
  /-- [CE 94.1.d] Implica obligaciones financieras para la Hacienda Pública. -/
  obligacionesFinancieras : Bool := false
  /-- [CE 94.1.e] Supone modificación o derogación de alguna ley o exige medidas legislativas para
  su ejecución. -/
  modificaOExigeLey : Bool := false
  /-- [CE 95.1] ¿Contiene estipulaciones contrarias a la Constitución? La Constitución no las
  enumera: es un dato que aporta quien aplica la norma. -/
  contrarioALaConstitucion : Bool := false
  /-- [CE 96.1] Válidamente celebrado. -/
  valido : Bool := false
  /-- [CE 96.1] Publicado oficialmente en España. -/
  publicado : Bool := false
  deriving Repr, DecidableEq

/-- [CE 94.1.c] ¿Afecta a derechos y deberes fundamentales establecidos en el Título I? La
bifurcación va en el criterio: con `tituloIEnteroEnLaAutorizacionPrevia` cuenta cualquier artículo
del Título I; sin él, solo los de sus Capítulos I y II. -/
def Tratado.AfectaTituloI (t : Tratado) (c : Criterios := {}) : Prop :=
  match c.tituloIEnteroEnLaAutorizacionPrevia with
  | true => AfectaTitulo t.articulos .i = true
  | false => t.articulos.any (fun art => art.enCapitulo .i 1 || art.enCapitulo .i 2) = true

instance (t : Tratado) (c : Criterios) : Decidable (t.AfectaTituloI c) := by
  cases c with
  | mk tituloI => cases tituloI <;> unfold Tratado.AfectaTituloI <;> infer_instance

/-- [CE 94.1] Tratados o convenios cuya celebración requiere la previa autorización de las Cortes
Generales: los políticos, los militares, los que afectan a la integridad territorial o a los
derechos y deberes fundamentales del Título I, los que implican obligaciones financieras para la
Hacienda Pública y los que modifican o derogan alguna ley o exigen medidas legislativas. -/
def Tratado.RequiereAutorizacionPrevia (t : Tratado) (c : Criterios := {}) : Prop :=
  t.politico = true ∨ t.militar = true ∨ t.integridadTerritorial = true ∨ t.AfectaTituloI c ∨
  t.obligacionesFinancieras = true ∨ t.modificaOExigeLey = true

instance (t : Tratado) (c : Criterios) : Decidable (t.RequiereAutorizacionPrevia c) := by
  unfold Tratado.RequiereAutorizacionPrevia
  infer_instance

/-- [CE 94.2] De los restantes tratados o convenios, el Congreso y el Senado serán inmediatamente
informados: basta la información, no la autorización. -/
def Tratado.SoloRequiereInformacion (t : Tratado) (c : Criterios := {}) : Prop :=
  ¬ t.RequiereAutorizacionPrevia c

instance (t : Tratado) (c : Criterios) : Decidable (t.SoloRequiereInformacion c) :=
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
theorem un_tratado_politico_exige_autorizacion (t : Tratado) (c : Criterios)
    (h : t.politico = true) : t.RequiereAutorizacionPrevia c :=
  Or.inl h

/-- [CE 94.1.c] Un tratado que afecta a derechos del Título I exige autorización previa. -/
theorem un_tratado_sobre_el_titulo_i_exige_autorizacion (t : Tratado) (c : Criterios)
    (h : t.AfectaTituloI c) : t.RequiereAutorizacionPrevia c :=
  Or.inr (Or.inr (Or.inr (Or.inl h)))

/-- [CE 94.2] De los demás tratados solo hay que informar a las Cámaras. -/
theorem de_los_demas_tratados_basta_informar (t : Tratado) (c : Criterios)
    (h : ¬ t.RequiereAutorizacionPrevia c) : t.SoloRequiereInformacion c := h

/-- [CE 95.1] La celebración de un tratado que contenga estipulaciones contrarias a la Constitución
exige la previa revisión constitucional. Solo en ese caso. -/
def Tratado.ExigeRevisionPrevia (t : Tratado) : Prop := t.contrarioALaConstitucion = true

instance (t : Tratado) : Decidable t.ExigeRevisionPrevia :=
  inferInstanceAs (Decidable (_ = true))

example : Tratado.ExigeRevisionPrevia { contrarioALaConstitucion := true } := by decide
example : ¬ Tratado.ExigeRevisionPrevia {} := by decide

/-- [CE 95.1] [CE 94.1] [CE 94.2] Prestación del consentimiento del Estado para obligarse por medio
de un tratado o convenio. -/
structure Consentimiento where
  /-- Tratado de que se trata. -/
  tratado : Tratado
  /-- [CE 94.1] Autorización previa de las Cortes Generales. -/
  autorizadoPorLasCortes : Bool
  /-- [CE 94.2] Congreso y Senado informados de la conclusión del tratado. -/
  camarasInformadas : Bool
  /-- [CE 95.1] ¿Se ha hecho la revisión constitucional previa, cuando el tratado tiene
  estipulaciones contrarias a la Constitución? -/
  revisionPreviaHecha : Bool := false
  /-- [CE 95.2] Declaración del Tribunal Constitucional si se le requirió: `some true` si hay
  contradicción, `some false` si no la hay, `none` si no se le ha requerido o no se ha pronunciado. -/
  declaracionDelTribunal : Option Bool := none
  deriving Repr, DecidableEq

/-- [CE 94.1] [CE 94.2] El consentimiento se presta conforme al art. 94 si los tratados que exigen
autorización previa la tienen. La información a las Cámaras del apartado 2 es un deber de información
aparte, `InformacionCumplida`, y no una condición del consentimiento: el art. 94.2 la pide de los
tratados «restantes», no de los que ya exigen autorización. -/
def Consentimiento.Conforme (x : Consentimiento) (c : Criterios := {}) : Prop :=
  x.tratado.RequiereAutorizacionPrevia c → x.autorizadoPorLasCortes = true

instance (x : Consentimiento) (c : Criterios) : Decidable (x.Conforme c) :=
  inferInstanceAs (Decidable (_ → _))

/-- [CE 94.2] De los tratados que no exigen autorización previa, el Congreso y el Senado han de ser
inmediatamente informados de su conclusión: basta la información, no la autorización.

Interpretación: la información a las Cámaras es un deber propio del Gobierno, que se cumple con la
remisión del tratado a las Cámaras, y no un requisito del consentimiento. Por eso va en predicado
aparte de `Conforme`: su incumplimiento se reconduce por el control político y no deja sin efecto el
consentimiento ya prestado.
Caso: un tratado de los del art. 94.2 concluido sin informar a las Cámaras tiene el consentimiento
conforme —no había autorización que pedir— y `InformacionCumplida` falso.
Fuente: Ley 25/2014, de 27 de noviembre, de tratados y otros acuerdos internacionales, arts. 17.1 y 18,
que configuran la información a las Cortes Generales como un deber de comunicación del Gobierno con
remisión de la documentación; RC art. 159 y RS art. 146 (la Comisión de Asuntos Exteriores recibe esa
información); Sinopsis del art. 94
(https://constitucion.congreso.es/detalle-articulo?numero=94). -/
def Consentimiento.InformacionCumplida (x : Consentimiento) (c : Criterios := {}) : Prop :=
  ¬ x.tratado.RequiereAutorizacionPrevia c → x.camarasInformadas = true

instance (x : Consentimiento) (c : Criterios) : Decidable (x.InformacionCumplida c) :=
  inferInstanceAs (Decidable (_ → _))

/-- [CE 95.1] [CE 95.2] El consentimiento no puede prestarse mientras haya estipulaciones contrarias a
la Constitución sin la previa revisión constitucional. Que las haya lo dicen el dato del tratado y, si
se le requirió, la declaración del Tribunal Constitucional: cualquiera de los dos basta para exigir la
revisión, de modo que la declaración del Tribunal no puede quedar sin efecto por un dato del tratado
que diga otra cosa.

Interpretación: si el dato del tratado y la declaración del Tribunal discrepan, vale la más exigente: la
declaración de contradicción exige la revisión aunque el dato diga lo contrario. Y una declaración de
que no hay contradicción no exime si el tratado lleva el dato de que la hay, que la Constitución no
deja a la sola declaración.
Caso: el Tribunal declara que hay contradicción (`some true`) y el tratado lleva
`contrarioALaConstitucion := false`: sin revisión previa el consentimiento no es admisible.
Fuente: texto de los arts. 95.1 («La celebración de un tratado internacional que contenga estipulaciones
contrarias a la Constitución exigirá la previa revisión constitucional») y 95.2 («El Gobierno o
cualquiera de las Cámaras puede requerir al Tribunal Constitucional para que declare si existe o no esa
contradicción»), que hacen de la declaración del Tribunal la forma de establecer la contradicción. -/
def Consentimiento.Admisible (x : Consentimiento) : Prop :=
  (x.tratado.ExigeRevisionPrevia ∨ x.declaracionDelTribunal = some true) →
    x.revisionPreviaHecha = true

instance (x : Consentimiento) : Decidable x.Admisible :=
  inferInstanceAs (Decidable (_ → _))

/-- [CE 95.1] [CE 95.2] Coherencia entre lo que el Tribunal declara y el dato del tratado: o no se ha
pronunciado o dice lo mismo que el tratado. Con ella, la declaración y el dato no se contradicen; sin
ella, `Admisible` ya impide que la declaración de contradicción quede sin efecto. -/
def Consentimiento.DeclaracionCoherente (x : Consentimiento) : Prop :=
  x.declaracionDelTribunal = none ∨
    x.declaracionDelTribunal = some x.tratado.contrarioALaConstitucion

instance (x : Consentimiento) : Decidable x.DeclaracionCoherente :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [CE 95.1] [CE 95.2] Un tratado que el Tribunal declara contrario a la Constitución no puede
consentirse sin revisión previa, diga lo que diga el dato `contrarioALaConstitucion` del tratado. -/
theorem declarado_contrario_sin_revision_no_hay_consentimiento (x : Consentimiento)
    (hd : x.declaracionDelTribunal = some true) (hr : x.revisionPreviaHecha = false) :
    ¬ x.Admisible := by
  simp [Consentimiento.Admisible, hd, hr]

/-- [CE 95.1] [CE 95.2] Y con la revisión previa hecha, la declaración de contradicción no cierra el
consentimiento: lo que el art. 95.1 exige es la revisión, no la ausencia de contradicción. -/
theorem declarado_contrario_con_revision_es_admisible (x : Consentimiento)
    (hr : x.revisionPreviaHecha = true) : x.Admisible := by
  simp [Consentimiento.Admisible, hr]

/-- [CE 95.2] Si el Tribunal declara que no hay contradicción y el tratado no la tiene, no hace falta
revisión. -/
theorem declarado_conforme_no_exige_revision (x : Consentimiento)
    (hd : x.declaracionDelTribunal = some false) (ht : x.tratado.contrarioALaConstitucion = false) :
    x.Admisible := by
  simp [Consentimiento.Admisible, Tratado.ExigeRevisionPrevia, hd, ht]

example : ¬ ({ tratado := { contrarioALaConstitucion := false }, autorizadoPorLasCortes := true, camarasInformadas := true, declaracionDelTribunal := some true } : Consentimiento).Admisible := by decide
example : ({ tratado := { contrarioALaConstitucion := false }, autorizadoPorLasCortes := true, camarasInformadas := true, declaracionDelTribunal := some true, revisionPreviaHecha := true } : Consentimiento).Admisible := by decide
example : ¬ ({ tratado := { contrarioALaConstitucion := false }, autorizadoPorLasCortes := true, camarasInformadas := true, declaracionDelTribunal := some true } : Consentimiento).DeclaracionCoherente := by decide
example : ({ tratado := { contrarioALaConstitucion := true }, autorizadoPorLasCortes := true, camarasInformadas := true, declaracionDelTribunal := some true } : Consentimiento).DeclaracionCoherente := by decide

/-- [CE 95.1] Con estipulaciones contrarias a la Constitución y sin revisión previa no hay
consentimiento admisible, lo autorice quien lo autorice. -/
theorem sin_revision_previa_no_hay_consentimiento (x : Consentimiento)
    (hc : x.tratado.contrarioALaConstitucion = true) (hr : x.revisionPreviaHecha = false) :
    ¬ x.Admisible := by
  simp [Consentimiento.Admisible, Tratado.ExigeRevisionPrevia, hc, hr]

/-- [CE 95.1] Un tratado sin estipulaciones contrarias a la Constitución, y que el Tribunal no declara
contrario, no necesita revisión previa. -/
theorem sin_contradiccion_no_hace_falta_revision_previa (x : Consentimiento)
    (hc : x.tratado.contrarioALaConstitucion = false)
    (hd : x.declaracionDelTribunal ≠ some true) : x.Admisible := by
  simp [Consentimiento.Admisible, Tratado.ExigeRevisionPrevia, hc, hd]

/-- [CE 94.1] Con autorización de las Cortes, un tratado político presta conforme su consentimiento
aunque no se haya informado a las Cámaras: la información del art. 94.2 es de los tratados restantes. -/
example : Consentimiento.Conforme
    { tratado := { politico := true }, autorizadoPorLasCortes := true
      camarasInformadas := false } := by decide

/-- [CE 94.1] Sin autorización de las Cortes no hay consentimiento válido para un tratado político. -/
example : ¬ Consentimiento.Conforme
    { tratado := { politico := true }, autorizadoPorLasCortes := false
      camarasInformadas := true } := by decide

/-- [CE 94.2] De un tratado que no exige autorización, el consentimiento es conforme sin ella: lo que
queda pendiente es la información a las Cámaras. -/
example : Consentimiento.Conforme
    { tratado := { articulos := [149] }, autorizadoPorLasCortes := false
      camarasInformadas := false } := by decide

/-- [CE 94.2] Y esa información, sin ella, no está cumplida. -/
example : ¬ Consentimiento.InformacionCumplida
    { tratado := { articulos := [149] }, autorizadoPorLasCortes := false
      camarasInformadas := false } := by decide
example : Consentimiento.InformacionCumplida
    { tratado := { articulos := [149] }, autorizadoPorLasCortes := false
      camarasInformadas := true } := by decide

/-- [CE 94.1] Sin autorización previa de las Cortes no se presta el consentimiento para obligarse
por un tratado de los del art. 94.1. -/
theorem sin_autorizacion_no_hay_consentimiento (x : Consentimiento) (c : Criterios)
    (hreq : x.tratado.RequiereAutorizacionPrevia c) (h : x.autorizadoPorLasCortes = false) :
    ¬ x.Conforme c := by
  simp [Consentimiento.Conforme, hreq, h]

/-- [CE 94.2] Y de los restantes tratados, el deber de información a las Cámaras se cumple
exactamente cuando se ha informado. -/
theorem de_los_demas_hay_que_informar (x : Consentimiento) (c : Criterios)
    (hnr : ¬ x.tratado.RequiereAutorizacionPrevia c) :
    x.InformacionCumplida c ↔ x.camarasInformadas = true := by
  constructor
  · intro h
    exact h hnr
  · intro h _
    exact h

/-- [CE 94.1.c] La lectura del Título I cambia el resultado con los principios rectores: un tratado
que solo afecta al art. 47 (vivienda, Capítulo III) no exige autorización previa con el criterio por
defecto y sí la exige con la lectura amplia. -/
example : ¬ Tratado.RequiereAutorizacionPrevia { articulos := [47] } := by decide
example : Tratado.RequiereAutorizacionPrevia { articulos := [47] }
    { tituloIEnteroEnLaAutorizacionPrevia := true } := by decide

/-- [CE 94.1.c] Las dos lecturas del Título I, en un solo enunciado. -/
theorem el_articulo_47_depende_de_la_lectura :
    ¬ Tratado.RequiereAutorizacionPrevia { articulos := [47] } ∧
      Tratado.RequiereAutorizacionPrevia { articulos := [47] }
        { tituloIEnteroEnLaAutorizacionPrevia := true } := by
  constructor <;> decide

/-! ## Art. 95. Control previo de constitucionalidad

`Tratado.ExigeRevisionPrevia` está declarado en el bloque del art. 94, porque la revisión previa es
un requisito del consentimiento y se comprueba junto a él. -/

/-- [CE 95.1] Con estipulaciones contrarias a la Constitución hay que revisarla antes de celebrar el
tratado; sin ellas, no. -/
theorem sin_contradiccion_no_hace_falta_revision (t : Tratado)
    (h : t.contrarioALaConstitucion = false) : ¬ t.ExigeRevisionPrevia := by
  simp [Tratado.ExigeRevisionPrevia, h]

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
def Denuncia.Conforme (d : Denuncia) (c : Criterios := {}) : Prop :=
  d.ComoConsentimiento.Conforme c

instance (d : Denuncia) (c : Criterios) : Decidable (d.Conforme c) :=
  inferInstanceAs (Decidable (d.ComoConsentimiento.Conforme c))

/-- [CE 96.2] Denuncia conforme de un tratado político, con la misma autorización que para
celebrarlo. -/
example : Denuncia.Conforme
    { tratado := { politico := true }, autorizadoPorLasCortes := true
      camarasInformadas := false } := by decide

/-- [CE 96.2] Denunciar un tratado político exige la autorización previa de las Cortes, igual que
celebrarlo. -/
theorem la_denuncia_exige_el_mismo_procedimiento (d : Denuncia) (c : Criterios)
    (hp : d.tratado.politico = true) (h : d.autorizadoPorLasCortes = false) : ¬ d.Conforme c := by
  simp [Denuncia.Conforme, Denuncia.ComoConsentimiento, Consentimiento.Conforme,
    Tratado.RequiereAutorizacionPrevia, hp, h]

/-- [CE 96.2] De los tratados que no exigen autorización, para denunciarlos basta informar a las
Cámaras: el deber de información es el mismo del art. 94.2. -/
theorem la_denuncia_de_los_demas_solo_exige_informar (d : Denuncia) (c : Criterios)
    (hnr : ¬ d.tratado.RequiereAutorizacionPrevia c) :
    d.ComoConsentimiento.InformacionCumplida c ↔ d.camarasInformadas = true :=
  de_los_demas_hay_que_informar d.ComoConsentimiento c hnr

/-! ## Propuestas para el núcleo

Atendida:
* `AfectaTitulo` vive en `Nucleo/Fuentes.lean` y lo usan este módulo (art. 94.1.c) y el segundo
  capítulo (art. 86.1).

Pendientes:
* `Tratado` con sus rasgos del art. 94.1 y `Tratado.RequiereAutorizacionPrevia`: los usa este módulo
  y los necesitará el Título II al fijar el consentimiento del art. 63.2, que hoy lleva el dato «exige
  autorización» como booleano suelto. Subirlos exige decidir antes cómo se relacionan los dos modelos
  del tratado, que no son iguales.
* `PuedeRequerir` (art. 95.2) no se unifica con la legitimación del art. 162.1: son listas distintas
  —aquí el Gobierno y las Cámaras, allí el Presidente, el Defensor, 50 Diputados y 50 Senadores— y
  fusionarlas cambiaría el significado.
* `ModoDeModificacion` (art. 96.1) seguirá aquí hasta que otro título modifique tratados.
-/
end LeyEspanola.CE.TituloIII.Tratados
