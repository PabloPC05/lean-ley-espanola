import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.CE.Estructura

/-!
# Disposiciones adicionales, transitorias, derogatoria y final

Se formaliza:
* la actualización general del régimen foral, que solo cabe en el marco de la Constitución y de los
  Estatutos ([CE DA1]);
* la salvaguarda de las situaciones amparadas por el Derecho foral privado frente a la mayoría de
  edad del art. 12 ([CE DA2]);
* el informe previo de la Comunidad (o del órgano provisional) para modificar el régimen económico y
  fiscal canario ([CE DA3]);
* el mantenimiento de las Audiencias Territoriales en las Comunidades con más de una ([CE DA4]);
* la sustitución de la iniciativa por los órganos colegiados superiores de los territorios con
  régimen provisional ([CE DT1]);
* el acceso inmediato de los territorios que plebiscitaron proyectos de Estatuto ([CE DT2]);
* el diferimiento de la iniciativa local hasta las primeras elecciones locales ([CE DT3]);
* la iniciativa de Navarra y su reproducción ([CE DT4.1], [CE DT4.2]);
* la constitución de Ceuta y Melilla en Comunidades Autónomas ([CE DT5]);
* el orden de dictamen de los proyectos de Estatuto y el cómputo del plazo de dos meses ([CE DT6]);
* las causas de disolución de los organismos provisionales autonómicos ([CE DT7]);
* el mandato de las Cámaras que aprobaron la Constitución ([CE DT8.1]), el período de aplicación del
  art. 99 ([CE DT8.2]) y las normas aplicables a las elecciones ([CE DT8.3]);
* la renovación del primer Tribunal Constitucional ([CE DT9]);
* la derogación de las normas preconstitucionales ([CE DD.1], [CE DD.2]) y la derogatoria general
  ([CE DD.3]);
* la entrada en vigor el mismo día de la publicación oficial ([CE DF]).

No formalizado: ninguna disposición de este bloque queda fuera; las proclamas del final del texto
(«POR TANTO, MANDO A TODOS LOS ESPAÑOLES…») no son regla y no se citan como apartado.

Simplificaciones e interpretaciones:
* Los «derechos históricos» y el «régimen foral» no se enumeran: la DA1 se formaliza como límite a
  la actualización, sin definir su contenido.
* El mandato de la DT8.1 se modela con una fecha (15 de junio de 1981) y una comparación
  lexicográfica, porque el núcleo cuenta el tiempo en días desde un origen arbitrario.
* Los plazos en años y meses se guardan como `Plazo` y se comprueban con su valor en años cuando el
  precepto no fija una fecha.
* Los conceptos que también se formalizan en `LeyEspanola.CE.TituloVIII` (plazo de cinco años,
  listas de utilidades) se repiten aquí en su versión mínima y marcados con `-- ENLACE:`.
-/

namespace LeyEspanola.CE.Disposiciones

open LeyEspanola

/-! ## Utilidades

Versión mínima de las utilidades de `TituloVIII`: las dos copias se unificarán en el núcleo o en un
módulo común.

-- ENLACE: LeyEspanola.CE.TituloVIII (estaEn, contieneATodos) -/

/-- ¿Aparece `x` en la lista `l`? -/
def estaEn [DecidableEq α] (x : α) (l : List α) : Bool :=
  l.any (fun y => decide (x = y))

/-- ¿Aparecen todos los elementos de `todos` en `hay`? -/
def contieneATodos [DecidableEq α] (hay todos : List α) : Bool :=
  todos.all (fun x => estaEn x hay)

/-- [CE 143.3] [CE 148.2] [CE DT4.2] El plazo de cinco años de estos preceptos es el mismo.

-- ENLACE: LeyEspanola.CE.TituloVIII (plazoCincoAnios, CincoAniosCumplidos) -/
def plazoCincoAnios : Plazo := .anios 5

/-- Los cinco años del plazo, para poder compararlos con `decide`. -/
def aniosDelPlazo : Nat := 5

/-- Han transcurrido los cinco años. -/
def CincoAniosCumplidos (anios : Nat) : Prop := anios ≥ aniosDelPlazo

instance (anios : Nat) : Decidable (CincoAniosCumplidos anios) :=
  inferInstanceAs (Decidable (_ ≥ _))

/-! ## Disposiciones adicionales -/

/-- Actualización general del régimen foral. -/
structure ActualizacionForal where
  /-- ¿Se hace en el marco de la Constitución? -/
  enMarcoConstitucional : Bool
  /-- ¿Se hace en el marco de los Estatutos de Autonomía? -/
  enMarcoEstatutario : Bool
  deriving Repr

/-- [CE DA1] La actualización general del régimen foral de los territorios forales se lleva a cabo,
en su caso, en el marco de la Constitución y de los Estatutos de Autonomía.

Queda fuera del modelo el «amparo y respeto» de los derechos históricos del primer párrafo, que es una
garantía sin regla de ejercicio.
-/
def ActualizacionForal.Admisible (a : ActualizacionForal) : Prop :=
  a.enMarcoConstitucional = true ∧ a.enMarcoEstatutario = true

instance (a : ActualizacionForal) : Decidable a.Admisible := by
  unfold ActualizacionForal.Admisible
  infer_instance

example : (⟨true, true⟩ : ActualizacionForal).Admisible := by decide
example : ¬ (⟨false, true⟩ : ActualizacionForal).Admisible := by decide
example : ¬ (⟨true, false⟩ : ActualizacionForal).Admisible := by decide

/-- La actualización del régimen foral no puede hacerse al margen de los Estatutos, aunque respete la
Constitución. -/
theorem la_actualizacion_foral_exige_estatuto (a : ActualizacionForal)
    (h : a.enMarcoEstatutario = false) : ¬ a.Admisible := by
  simp [ActualizacionForal.Admisible, h]

/-- Situación jurídica de una persona en el ámbito del Derecho privado foral. -/
structure SituacionForal where
  /-- ¿Está amparada por los derechos forales en el ámbito del Derecho privado? -/
  amparadaPorElFuero : Bool
  deriving Repr

/-- [CE DA2] La declaración de mayoría de edad del art. 12 no perjudica las situaciones amparadas por
los derechos forales en el ámbito del Derecho privado.

-- ENLACE: CE art. 12 (TituloI.Capitulo1) -/
def SituacionForal.AfectadaPorElArt12 (s : SituacionForal) : Prop :=
  s.amparadaPorElFuero = false

instance (s : SituacionForal) : Decidable s.AfectadaPorElArt12 :=
  inferInstanceAs (Decidable (_ = false))

example : ¬ (⟨true⟩ : SituacionForal).AfectadaPorElArt12 := by decide
example : (⟨false⟩ : SituacionForal).AfectadaPorElArt12 := by decide

/-- El fuero desplaza a la regla general del art. 12: la situación foral no queda afectada. -/
theorem el_fuero_prevalece_sobre_el_art_12 :
    ¬ (⟨true⟩ : SituacionForal).AfectadaPorElArt12 := by decide

/-- Quién informa el proyecto de modificación del régimen económico y fiscal de Canarias. -/
inductive InformanteDelREF where
  /-- La Comunidad Autónoma. -/
  | comunidadAutonoma
  /-- El órgano provisional autonómico. -/
  | organoProvisionalAutonomico
  /-- Cualquier otro órgano. -/
  | otro
  deriving Repr, DecidableEq

/-- Modificación del régimen económico y fiscal del archipiélago canario. -/
structure ModificacionDelREF where
  /-- ¿Hay informe previo? -/
  informePrevio : Bool
  /-- Quién lo emite. -/
  informante : InformanteDelREF
  deriving Repr

/-- [CE DA3] La modificación del régimen económico y fiscal del archipiélago canario requiere informe
previo de la Comunidad Autónoma o, en su caso, del órgano provisional autonómico. -/
def ModificacionDelREF.Conforme (m : ModificacionDelREF) : Prop :=
  m.informePrevio = true ∧ m.informante ≠ .otro

instance (m : ModificacionDelREF) : Decidable m.Conforme := by
  unfold ModificacionDelREF.Conforme
  infer_instance

example : (⟨true, .comunidadAutonoma⟩ : ModificacionDelREF).Conforme := by decide
example : (⟨true, .organoProvisionalAutonomico⟩ : ModificacionDelREF).Conforme := by decide
example : ¬ (⟨true, .otro⟩ : ModificacionDelREF).Conforme := by decide
example : ¬ (⟨false, .comunidadAutonoma⟩ : ModificacionDelREF).Conforme := by decide

/-- El informe de la DA3 ha de ser previo y de la propia Comunidad: no vale el informe de otro
órgano. -/
theorem el_informe_ha_de_ser_previo_y_autonomico (m : ModificacionDelREF)
    (h : m.informePrevio = false) : ¬ m.Conforme := by
  simp [ModificacionDelREF.Conforme, h]

/-- Audiencias Territoriales en una Comunidad Autónoma. -/
structure AudienciasTerritoriales where
  /-- Número de Audiencias Territoriales con sede en la Comunidad. -/
  numero : Nat
  /-- ¿El Estatuto distribuye las competencias entre ellas? -/
  distribuyeCompetencias : Bool
  /-- ¿Se respeta la ley orgánica del poder judicial? -/
  conformeALaLeyOrganicaDelPoderJudicial : Bool
  deriving Repr

/-- [CE DA4] En las Comunidades donde tengan su sede más de una Audiencia Territorial, los Estatutos
pueden mantener las existentes distribuyendo las competencias entre ellas, siempre de conformidad con
la ley orgánica del poder judicial y dentro de la unidad e independencia de éste. -/
def AudienciasTerritoriales.Conforme (a : AudienciasTerritoriales) : Prop :=
  1 < a.numero ∧ a.distribuyeCompetencias = true ∧ a.conformeALaLeyOrganicaDelPoderJudicial = true

instance (a : AudienciasTerritoriales) : Decidable a.Conforme := by
  unfold AudienciasTerritoriales.Conforme
  infer_instance

example : (⟨2, true, true⟩ : AudienciasTerritoriales).Conforme := by decide
example : ¬ (⟨1, true, true⟩ : AudienciasTerritoriales).Conforme := by decide
example : ¬ (⟨2, false, true⟩ : AudienciasTerritoriales).Conforme := by decide
example : ¬ (⟨2, true, false⟩ : AudienciasTerritoriales).Conforme := by decide

/-- La DA4 solo se aplica donde hay más de una Audiencia Territorial: con una sola no hay nada que
distribuir. -/
theorem con_una_sola_audiencia_no_se_aplica_la_DA4 :
    ¬ (⟨1, true, true⟩ : AudienciasTerritoriales).Conforme := by decide

/-- Sin sujeción a la ley orgánica del poder judicial no cabe mantener las Audiencias. -/
theorem sin_la_ley_organica_no_se_mantienen (a : AudienciasTerritoriales)
    (h : a.conformeALaLeyOrganicaDelPoderJudicial = false) : ¬ a.Conforme := by
  simp [AudienciasTerritoriales.Conforme, h]

/-! ## Disposiciones transitorias -/

/-- Acuerdo de un órgano colegiado superior de un territorio con régimen provisional de autonomía por
el que sustituye la iniciativa de las Diputaciones. -/
structure SustitucionDeLaIniciativa where
  /-- Votación del órgano colegiado superior. -/
  votacion : Votacion
  deriving Repr

/-- [CE DT1] Los órganos colegiados superiores de los territorios con régimen provisional de autonomía
pueden sustituir la iniciativa que el art. 143.2 atribuye a las Diputaciones, por acuerdo adoptado
por la mayoría absoluta de sus miembros. -/
def SustitucionDeLaIniciativa.Valida (s : SustitucionDeLaIniciativa) : Prop :=
  Mayoria.absoluta.Alcanza s.votacion

instance (s : SustitucionDeLaIniciativa) : Decidable s.Valida := by
  unfold SustitucionDeLaIniciativa.Valida
  infer_instance

/-- Órgano colegiado de treinta miembros con los votos indicados. -/
def sustitucionDePrueba (aFavor enContra : Nat) : SustitucionDeLaIniciativa :=
  { votacion := { miembros := 30, aFavor := aFavor, enContra := enContra } }

example : (sustitucionDePrueba 16 14).Valida := by decide
example : ¬ (sustitucionDePrueba 15 15).Valida := by decide
example : ¬ (sustitucionDePrueba 14 10).Valida := by decide

/-- La DT1 exige mayoría absoluta del órgano colegiado: la mayoría simple de los presentes no basta. -/
theorem la_dt1_exige_mayoria_absoluta : ¬ (sustitucionDePrueba 15 15).Valida := by decide

/-- Acuerdo de un órgano preautonómico para proceder inmediatamente por la vía del art. 148.2. -/
structure AcuerdoDT2 where
  /-- ¿El territorio plebiscitó afirmativamente un proyecto de Estatuto? -/
  plebiscitoAfirmativo : Bool
  /-- ¿Tiene régimen provisional de autonomía al promulgarse la Constitución? -/
  regimenProvisional : Bool
  /-- Votación del órgano preautonómico colegiado superior. -/
  votacion : Votacion
  /-- ¿Se comunicó al Gobierno? -/
  comunicadoAlGobierno : Bool
  /-- ¿Convocó el proyecto el órgano colegiado preautonómico? -/
  convocadoPorElOrganoColegiado : Bool
  deriving Repr

/-- [CE DT2] Los territorios que plebiscitaron afirmativamente proyectos de Estatuto y tienen régimen
provisional de autonomía pueden proceder inmediatamente en la forma del art. 148.2, si lo acuerdan por
mayoría absoluta sus órganos preautonómicos colegiados superiores y lo comunican al Gobierno; el
proyecto se elabora conforme al art. 151.2, a convocatoria del órgano colegiado preautonómico. -/
def AcuerdoDT2.Habilitado (a : AcuerdoDT2) : Prop :=
  a.plebiscitoAfirmativo = true ∧ a.regimenProvisional = true ∧
    Mayoria.absoluta.Alcanza a.votacion ∧ a.comunicadoAlGobierno = true ∧
    a.convocadoPorElOrganoColegiado = true

instance (a : AcuerdoDT2) : Decidable a.Habilitado := by
  unfold AcuerdoDT2.Habilitado
  infer_instance

/-- Acuerdo de la DT2 con todos los requisitos. -/
def acuerdoDT2DePrueba : AcuerdoDT2 :=
  { plebiscitoAfirmativo := true
    regimenProvisional := true
    votacion := { miembros := 40, aFavor := 21, enContra := 19 }
    comunicadoAlGobierno := true
    convocadoPorElOrganoColegiado := true }

example : acuerdoDT2DePrueba.Habilitado := by decide
example : ¬ ({ acuerdoDT2DePrueba with votacion := { miembros := 40, aFavor := 20, enContra := 20 } } :
    AcuerdoDT2).Habilitado := by decide
example : ¬ ({ acuerdoDT2DePrueba with comunicadoAlGobierno := false } : AcuerdoDT2).Habilitado := by
  decide
example : ¬ ({ acuerdoDT2DePrueba with plebiscitoAfirmativo := false } : AcuerdoDT2).Habilitado := by
  decide

/-- La DT2 permite proceder inmediatamente, sin esperar los cinco años del art. 148.2, pero exige
mayoría absoluta y comunicación al Gobierno. -/
theorem la_dt2_exige_comunicacion (a : AcuerdoDT2) (h : a.comunicadoAlGobierno = false) :
    ¬ a.Habilitado := by
  simp [AcuerdoDT2.Habilitado, h]

/-- Sin plebiscito afirmativo no hay acceso por la DT2, aunque haya régimen provisional. -/
theorem sin_plebiscito_no_hay_dt2 (a : AcuerdoDT2) (h : a.plebiscitoAfirmativo = false) :
    ¬ a.Habilitado := by
  simp [AcuerdoDT2.Habilitado, h]

/-- [CE DT3] La iniciativa del proceso autonómico por las Corporaciones locales o por sus miembros,
prevista en el art. 143.2, se entiende diferida hasta la celebración de las primeras elecciones
locales una vez vigente la Constitución. -/
def PuedeEjercerseLaIniciativa (celebradasLasPrimerasEleccionesLocales : Bool) : Prop :=
  celebradasLasPrimerasEleccionesLocales = true

instance (b : Bool) : Decidable (PuedeEjercerseLaIniciativa b) :=
  inferInstanceAs (Decidable (b = true))

example : PuedeEjercerseLaIniciativa true := by decide
example : ¬ PuedeEjercerseLaIniciativa false := by decide

/-- Antes de las primeras elecciones locales no se puede ejercer la iniciativa del art. 143.2. -/
theorem la_iniciativa_esta_diferida : ¬ PuedeEjercerseLaIniciativa false := by decide

/-- Iniciativa del proceso autonómico en el caso de Navarra (DT4.1). -/
structure IniciativaNavarra where
  /-- Votación del Órgano Foral competente. -/
  organoForal : Votacion
  /-- ¿Se convocó expresamente un referéndum al efecto? -/
  referendumConvocado : Bool
  /-- Votos válidos emitidos. -/
  votosValidos : Nat
  /-- Votos afirmativos. -/
  votosAfirmativos : Nat
  deriving Repr

/-- [CE DT4.1] En el caso de Navarra la iniciativa corresponde al Órgano Foral competente, que decide
por mayoría de los miembros que lo componen; para su validez hace falta además que la decisión sea
ratificada por referéndum expresamente convocado y aprobado por mayoría de los votos válidos emitidos.

Interpretación: «por mayoría de los miembros que lo componen» se lee como mayoría de los miembros de
derecho del Órgano Foral, no de los presentes. -/
def IniciativaNavarra.Valida (i : IniciativaNavarra) : Prop :=
  Mayoria.absoluta.Alcanza i.organoForal ∧ i.referendumConvocado = true ∧
    2 * i.votosAfirmativos > i.votosValidos

instance (i : IniciativaNavarra) : Decidable i.Valida := by
  unfold IniciativaNavarra.Valida
  infer_instance

/-- Órgano Foral de cincuenta miembros, con la opción de referéndum que se indique. -/
def iniciativaNavarraDePrueba (aFavor enContra : Nat) (referendum : Bool)
    (validos afirmativos : Nat) : IniciativaNavarra :=
  { organoForal := { miembros := 50, aFavor := aFavor, enContra := enContra }
    referendumConvocado := referendum
    votosValidos := validos
    votosAfirmativos := afirmativos }

example : (iniciativaNavarraDePrueba 26 24 true 1000 501).Valida := by decide
example : ¬ (iniciativaNavarraDePrueba 25 25 true 1000 501).Valida := by decide
example : ¬ (iniciativaNavarraDePrueba 26 24 false 1000 501).Valida := by decide
example : ¬ (iniciativaNavarraDePrueba 26 24 true 1000 500).Valida := by decide

/-- La iniciativa navarra exige referéndum: sin él, el acuerdo del Órgano Foral no basta. -/
theorem navarra_exige_referendum (i : IniciativaNavarra) (h : i.referendumConvocado = false) :
    ¬ i.Valida := by
  simp [IniciativaNavarra.Valida, h]

/-- La iniciativa navarra no se rige por los umbrales municipales del art. 143.2: la decide el Órgano
Foral y la ratifica el cuerpo electoral. -/
theorem navarra_no_sigue_el_143_2 (i : IniciativaNavarra) (h : i.Valida) :
    Mayoria.absoluta.Alcanza i.organoForal := h.1

/-- Reproducción de la iniciativa navarra que no prosperó (DT4.2). -/
structure ReproduccionNavarra where
  /-- ¿Se reproduce en un período distinto del mandato del Órgano Foral? -/
  enDistintoPeriodoDelMandato : Bool
  /-- Años transcurridos desde la iniciativa que no prosperó. -/
  aniosDesdeLaIniciativaFallida : Nat
  deriving Repr

/-- [CE DT4.2] Si la iniciativa navarra no prosperase, solo puede reproducirse en distinto período
del mandato del Órgano Foral y cuando haya transcurrido el plazo mínimo del art. 143. -/
def ReproduccionNavarra.Procede (r : ReproduccionNavarra) : Prop :=
  r.enDistintoPeriodoDelMandato = true ∧
    CincoAniosCumplidos r.aniosDesdeLaIniciativaFallida

instance (r : ReproduccionNavarra) : Decidable r.Procede := by
  unfold ReproduccionNavarra.Procede
  infer_instance

example : (⟨true, 5⟩ : ReproduccionNavarra).Procede := by decide
example : ¬ (⟨true, 4⟩ : ReproduccionNavarra).Procede := by decide
example : ¬ (⟨false, 6⟩ : ReproduccionNavarra).Procede := by decide

/-- La DT4.2 acumula dos condiciones: no basta esperar cinco años si se reproduce en el mismo mandato
del Órgano Foral. -/
theorem navarra_no_basta_esperar_cinco_anios :
    ¬ (⟨false, 6⟩ : ReproduccionNavarra).Procede := by decide

/-- Decisión de los Ayuntamientos de Ceuta y Melilla de constituirse en Comunidades Autónomas. -/
structure ConstitucionCeutaYMelilla where
  /-- Votación del Ayuntamiento. -/
  ayuntamiento : Votacion
  /-- ¿Lo autorizan las Cortes Generales? -/
  autorizacionDeLasCortes : Bool
  /-- Norma con que se autoriza. -/
  norma : TipoNorma
  deriving Repr

/-- [CE DT5] Las ciudades de Ceuta y Melilla pueden constituirse en Comunidades Autónomas si así lo
deciden sus respectivos Ayuntamientos por mayoría absoluta de sus miembros y así lo autorizan las
Cortes Generales mediante ley orgánica, en los términos del art. 144. -/
def ConstitucionCeutaYMelilla.Conforme (c : ConstitucionCeutaYMelilla) : Prop :=
  Mayoria.absoluta.Alcanza c.ayuntamiento ∧ c.autorizacionDeLasCortes = true ∧
    c.norma = .leyOrganica

instance (c : ConstitucionCeutaYMelilla) : Decidable c.Conforme := by
  unfold ConstitucionCeutaYMelilla.Conforme
  infer_instance

/-- Ayuntamiento de veinticinco miembros con los votos indicados. -/
def ceutaYMelillaDePrueba (aFavor enContra : Nat) (autorizacion : Bool) (norma : TipoNorma) :
    ConstitucionCeutaYMelilla :=
  { ayuntamiento := { miembros := 25, aFavor := aFavor, enContra := enContra }
    autorizacionDeLasCortes := autorizacion
    norma := norma }

example : (ceutaYMelillaDePrueba 13 12 true .leyOrganica).Conforme := by decide
example : ¬ (ceutaYMelillaDePrueba 12 13 true .leyOrganica).Conforme := by decide
example : ¬ (ceutaYMelillaDePrueba 13 12 false .leyOrganica).Conforme := by decide
example : ¬ (ceutaYMelillaDePrueba 13 12 true .leyOrdinaria).Conforme := by decide

/-- La DT5 sustituye la iniciativa municipal del art. 143.2 por el acuerdo del Ayuntamiento y la
autorización de las Cortes: no hay que reunir las dos terceras partes de los municipios de una
provincia, porque cada ciudad es un solo municipio. -/
theorem ceuta_y_melilla_no_siguen_el_143_2 (c : ConstitucionCeutaYMelilla) (h : c.Conforme) :
    Mayoria.absoluta.Alcanza c.ayuntamiento ∧ c.norma = .leyOrganica := ⟨h.1, h.2.2⟩

/-- La autorización de las Cortes para Ceuta y Melilla ha de ser por ley orgánica. -/
theorem ceuta_y_melilla_exigen_ley_organica (c : ConstitucionCeutaYMelilla)
    (h : c.norma ≠ .leyOrganica) : ¬ c.Conforme := by
  simp [ConstitucionCeutaYMelilla.Conforme, h]

/-- Proyecto de Estatuto remitido a la Comisión Constitucional del Congreso. -/
structure ProyectoDeEstatuto where
  /-- Orden de entrada en la Comisión. -/
  ordenDeEntrada : Nat
  /-- Día en que la Comisión termina el estudio del proyecto. -/
  finDelEstudio : Dia
  deriving Repr

/-- [CE DT6] Cuando se remitan varios proyectos de Estatuto a la Comisión Constitucional del Congreso,
se dictaminan por el orden de entrada en ella. -/
def DictaminadosPorOrdenDeEntrada : List ProyectoDeEstatuto → Bool
  | [] => true
  | [_] => true
  | a :: b :: resto =>
    decide (a.ordenDeEntrada ≤ b.ordenDeEntrada) && DictaminadosPorOrdenDeEntrada (b :: resto)

/-- [CE DT6] El plazo de dos meses del art. 151 empieza a contar desde que la Comisión termina el
estudio del proyecto o proyectos de que sucesivamente haya conocido. -/
def inicioDelPlazoDeDosMeses (p : ProyectoDeEstatuto) : Dia := p.finDelEstudio

/-- [CE DT6] Plazo de dos meses para el examen por la Comisión Constitucional. -/
def plazoDosMeses : Plazo := .meses 2

example : DictaminadosPorOrdenDeEntrada [⟨1, 10⟩, ⟨2, 20⟩, ⟨3, 30⟩] := by decide
example : ¬ DictaminadosPorOrdenDeEntrada [⟨2, 20⟩, ⟨1, 10⟩] := by decide

/-- El dictamen sigue el orden de entrada: si un proyecto entró antes, se dictamina antes, aunque su
estudio termine después. -/
theorem el_orden_de_dictamen_no_es_el_del_estudio :
    DictaminadosPorOrdenDeEntrada [⟨1, 90⟩, ⟨2, 20⟩] := by decide

/-- El plazo de cada proyecto corre desde el fin de su propio estudio, no desde la entrada. -/
theorem el_plazo_corre_desde_el_fin_del_estudio (p q : ProyectoDeEstatuto)
    (h : p.finDelEstudio ≤ q.finDelEstudio) :
    inicioDelPlazoDeDosMeses p ≤ inicioDelPlazoDeDosMeses q := h

/-- El plazo de dos meses no empieza con la entrada del proyecto: un proyecto cuyo estudio termina más
tarde tiene el plazo más tarde. -/
example : inicioDelPlazoDeDosMeses ⟨1, 60⟩ = 60 := by decide

/-- Organismo provisional autonómico. -/
structure OrganismoProvisional where
  /-- ¿Se han constituido los órganos que establezcan los Estatutos? -/
  organosEstatutariosConstituidos : Bool
  /-- ¿La iniciativa no prosperó por no cumplir los requisitos del art. 143? -/
  iniciativaNoProspero : Bool
  /-- Años transcurridos sin ejercer el derecho de la DT1. -/
  aniosSinEjercerElDerechoDeLaDT1 : Nat
  deriving Repr

/-- [CE DT7] Plazo de tres años para ejercer el derecho de la disposición transitoria primera. -/
def plazoTresAnios : Plazo := .anios 3

/-- Los tres años del plazo, para poder compararlos con `decide`. -/
def aniosDelPlazoDeLaDT7 : Nat := 3

theorem los_tres_anios_son_el_plazo : plazoTresAnios = .anios aniosDelPlazoDeLaDT7 := rfl

/-- [CE DT7] Los organismos provisionales autonómicos se consideran disueltos una vez constituidos los
órganos de los Estatutos, si la iniciativa no prospera por no cumplir los requisitos del art. 143 o si
no han ejercido el derecho de la DT1 en el plazo de tres años. -/
def OrganismoProvisional.Disuelto (o : OrganismoProvisional) : Prop :=
  o.organosEstatutariosConstituidos = true ∨ o.iniciativaNoProspero = true ∨
    o.aniosSinEjercerElDerechoDeLaDT1 ≥ aniosDelPlazoDeLaDT7

instance (o : OrganismoProvisional) : Decidable o.Disuelto := by
  unfold OrganismoProvisional.Disuelto
  infer_instance

example : (⟨true, false, 0⟩ : OrganismoProvisional).Disuelto := by decide
example : (⟨false, true, 0⟩ : OrganismoProvisional).Disuelto := by decide
example : (⟨false, false, 3⟩ : OrganismoProvisional).Disuelto := by decide
example : ¬ (⟨false, false, 2⟩ : OrganismoProvisional).Disuelto := by decide

/-- Transcurridos los tres años sin ejercer el derecho de la DT1, el organismo provisional se considera
disuelto. -/
theorem a_los_tres_anios_se_disuelve :
    (⟨false, false, 3⟩ : OrganismoProvisional).Disuelto := by decide

/-- Basta una de las tres causas: la disolución no requiere que concurran todas. -/
theorem basta_una_causa_de_disolucion :
    (⟨true, false, 0⟩ : OrganismoProvisional).Disuelto ∧
      (⟨false, true, 0⟩ : OrganismoProvisional).Disuelto := by decide

/-- Fecha, a efectos del mandato de las Cámaras de la DT8.1. -/
structure Fecha where
  anio : Nat
  mes : Nat
  dia : Nat
  deriving Repr

/-- Comparación lexicográfica de fechas. -/
def Fecha.AntesOIgual (a b : Fecha) : Bool :=
  decide (a.anio < b.anio) ||
    (decide (a.anio = b.anio) &&
      (decide (a.mes < b.mes) || (decide (a.mes = b.mes) && decide (a.dia ≤ b.dia))))

/-- [CE DT8.1] Las Cámaras que aprobaron la Constitución asumen las funciones de Congreso y Senado, sin
que su mandato se extienda más allá del 15 de junio de 1981. -/
def fechaLimiteDelMandato : Fecha := { anio := 1981, mes := 6, dia := 15 }

/-- [CE DT8.1] ¿Cae la fecha dentro del mandato de las Cámaras constituyentes? -/
def DentroDelMandato (f : Fecha) : Prop := f.AntesOIgual fechaLimiteDelMandato = true

instance (f : Fecha) : Decidable (DentroDelMandato f) :=
  inferInstanceAs (Decidable (_ = true))

example : DentroDelMandato { anio := 1981, mes := 6, dia := 15 } := by decide
example : DentroDelMandato { anio := 1980, mes := 12, dia := 31 } := by decide
example : ¬ DentroDelMandato { anio := 1981, mes := 6, dia := 16 } := by decide
example : ¬ DentroDelMandato { anio := 1981, mes := 7, dia := 1 } := by decide
example : ¬ DentroDelMandato { anio := 1982, mes := 1, dia := 1 } := by decide

/-- El mandato de las Cámaras constituyentes no llega al día siguiente al 15 de junio de 1981. -/
theorem el_mandato_no_pasa_del_15_de_junio :
    ¬ DentroDelMandato { anio := 1981, mes := 6, dia := 16 } := by decide

/-- Opción que la DT8.2 reconoce al Presidente del Gobierno durante el período de treinta días. -/
inductive OpcionDelPresidente where
  /-- Utilizar la facultad del art. 115. -/
  | disolverSegunElArt115
  /-- Dar paso, mediante la dimisión, a la aplicación del art. 99. -/
  | dimitirYAplicarElArt99
  deriving Repr, DecidableEq

/-- [CE DT8.2] Período de treinta días para aplicar el art. 99 tras la promulgación. -/
def plazoTreintaDias : Plazo := .dias 30

/-- Los treinta días del período, para poder compararlos con `decide`. -/
def diasDelPeriodoDelArt99 : Nat := 30

theorem los_treinta_dias_son_el_plazo : plazoTreintaDias = .dias diasDelPeriodoDelArt99 := rfl

/-- [CE DT8.2] Situación del Presidente del Gobierno en el período abierto con la promulgación. -/
structure PeriodoDelArt99 where
  /-- Días transcurridos desde la promulgación. -/
  diasDesdeLaPromulgacion : Nat
  /-- Opción ejercida, si la hay. -/
  opcion : Option OpcionDelPresidente
  deriving Repr

/-- [CE DT8.2] El período de aplicación del art. 99 es de treinta días desde la promulgación. -/
def PeriodoDelArt99.EnElPeriodo (p : PeriodoDelArt99) : Prop :=
  p.diasDesdeLaPromulgacion ≤ diasDelPeriodoDelArt99

instance (p : PeriodoDelArt99) : Decidable p.EnElPeriodo :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [CE DT8.2] Durante el período el Presidente puede optar por el art. 115 o por dimitir y dar paso al
art. 99. -/
def PeriodoDelArt99.PuedeOptar (p : PeriodoDelArt99) : Prop :=
  p.EnElPeriodo ∧ p.opcion ≠ none

instance (p : PeriodoDelArt99) : Decidable p.PuedeOptar := by
  unfold PeriodoDelArt99.PuedeOptar
  infer_instance

example : (⟨30, some .disolverSegunElArt115⟩ : PeriodoDelArt99).PuedeOptar := by decide
example : (⟨30, some .dimitirYAplicarElArt99⟩ : PeriodoDelArt99).PuedeOptar := by decide
example : ¬ (⟨31, some .disolverSegunElArt115⟩ : PeriodoDelArt99).PuedeOptar := by decide
example : ¬ (⟨10, none⟩ : PeriodoDelArt99).PuedeOptar := by decide

/-- Agotados los treinta días, el Presidente ya no puede ejercer la opción de la DT8.2. -/
theorem pasados_treinta_dias_no_hay_opcion :
    ¬ (⟨31, some .disolverSegunElArt115⟩ : PeriodoDelArt99).PuedeOptar := by decide

/-- Materias electorales a que se refiere la DT8.3. -/
inductive MateriaElectoral where
  /-- Inelegibilidades e incompatibilidades: se aplica directamente el art. 70.1.b), inciso segundo. -/
  | inelegibilidadesEIncompatibilidades
  /-- La edad para el voto: se aplica directamente la Constitución. -/
  | edadParaElVoto
  /-- La composición del Senado del art. 69.3: se aplica directamente la Constitución. -/
  | composicionDelSenado
  /-- Las demás materias electorales. -/
  | restantes
  deriving Repr, DecidableEq

/-- [CE DT8.3] Las tres excepciones a la aplicación de las normas anteriores: inelegibilidades e
incompatibilidades, edad para el voto y art. 69.3. -/
def SeAplicaLaConstitucion : MateriaElectoral → Prop
  | .restantes => False
  | _ => True

instance : DecidablePred SeAplicaLaConstitucion := fun m => by
  cases m <;> simp only [SeAplicaLaConstitucion] <;> infer_instance

/-- [CE DT8.3] En caso de disolución sin desarrollo legal de los arts. 68 y 69, se aplican las normas
vigentes con anterioridad, salvo en las tres materias de excepción. -/
def SeAplicanLasNormasAnteriores (desarrolladosLosArts68Y69 : Bool) (m : MateriaElectoral) : Prop :=
  desarrolladosLosArts68Y69 = false ∧ m = .restantes

instance (b : Bool) (m : MateriaElectoral) : Decidable (SeAplicanLasNormasAnteriores b m) := by
  unfold SeAplicanLasNormasAnteriores
  infer_instance

example : SeAplicanLasNormasAnteriores false .restantes := by decide
example : ¬ SeAplicanLasNormasAnteriores false .edadParaElVoto := by decide
example : ¬ SeAplicanLasNormasAnteriores true .restantes := by decide

/-- Las tres excepciones de la DT8.3 se aplican siempre, se hayan desarrollado o no los arts. 68
y 69. -/
theorem las_excepciones_se_aplican_siempre (desarrollados : Bool) :
    ¬ SeAplicanLasNormasAnteriores desarrollados .inelegibilidadesEIncompatibilidades ∧
      ¬ SeAplicanLasNormasAnteriores desarrollados .edadParaElVoto ∧
        ¬ SeAplicanLasNormasAnteriores desarrollados .composicionDelSenado := by
  cases desarrollados <;> decide

/-- Proximidad de un miembro del Tribunal Constitucional según quien lo propuso. -/
inductive ProcedenciaTC where
  | congreso
  | senado
  | gobierno
  | consejoGeneralPoderJudicial
  deriving Repr, DecidableEq

/-- Miembros que corresponden a cada procedencia (art. 159). -/
def miembrosPorProcedencia : ProcedenciaTC → Nat
  | .congreso => 4
  | .senado => 4
  | .gobierno => 2
  | .consejoGeneralPoderJudicial => 2

/-- Grupos de la misma procedencia electiva a efectos del sorteo de la DT9. -/
inductive GrupoTC where
  | congreso
  | senado
  /-- Los dos designados a propuesta del Gobierno y los dos del Consejo General del Poder Judicial se
  agrupan como de la misma procedencia a estos solos efectos. -/
  | gobiernoYConsejo
  deriving Repr, DecidableEq

/-- Miembros de cada grupo del sorteo. -/
def miembrosDelGrupo : GrupoTC → Nat
  | .congreso => miembrosPorProcedencia .congreso
  | .senado => miembrosPorProcedencia .senado
  | .gobiernoYConsejo =>
    miembrosPorProcedencia .gobierno + miembrosPorProcedencia .consejoGeneralPoderJudicial

/-- [CE DT9] Todos los grupos del sorteo tienen cuatro miembros: de ahí que el sorteo designe «un grupo
de cuatro miembros de la misma procedencia electiva». -/
theorem todo_grupo_tiene_cuatro_miembros (g : GrupoTC) : miembrosDelGrupo g = 4 := by
  cases g <;> decide

/-- Renovación del primer Tribunal Constitucional (DT9) y regla posterior. -/
inductive ReglaDeRenovacion where
  /-- La del tercer apartado del art. 159, que se aplica a partir de entonces. -/
  | articulo159_3
  /-- La del sorteo de la DT9. -/
  | sorteoDeLaDT9
  deriving Repr, DecidableEq

/-- Renovación del primer Tribunal Constitucional. -/
structure RenovacionTC where
  /-- Años desde la elección por vez primera de los miembros hasta el primer sorteo. -/
  aniosHastaElPrimerSorteo : Nat
  /-- Grupo designado por el primer sorteo. -/
  primerGrupo : GrupoTC
  /-- Años desde la elección hasta el segundo sorteo. -/
  aniosHastaElSegundoSorteo : Nat
  /-- Grupo designado por el segundo sorteo. -/
  segundoGrupo : GrupoTC
  deriving Repr

/-- [CE DT9] El primer sorteo se hace a los tres años de la elección por vez primera de los miembros. -/
def RenovacionTC.PrimerSorteoConforme (r : RenovacionTC) : Prop :=
  r.aniosHastaElPrimerSorteo = 3

instance (r : RenovacionTC) : Decidable r.PrimerSorteoConforme :=
  inferInstanceAs (Decidable (_ = _))

/-- [CE DT9] El segundo sorteo se hace transcurridos otros tres años y entre los dos grupos no
afectados por el primero. -/
def RenovacionTC.SegundoSorteoConforme (r : RenovacionTC) : Prop :=
  r.aniosHastaElSegundoSorteo = 6 ∧ r.segundoGrupo ≠ r.primerGrupo

instance (r : RenovacionTC) : Decidable r.SegundoSorteoConforme := by
  unfold RenovacionTC.SegundoSorteoConforme
  infer_instance

/-- [CE DT9] A partir del segundo sorteo se está a lo establecido en el art. 159.3. -/
def RenovacionTC.ReglaAPartirDeEntonces (_ : RenovacionTC) : ReglaDeRenovacion := .articulo159_3

example : (⟨3, .gobiernoYConsejo, 6, .senado⟩ : RenovacionTC).PrimerSorteoConforme := by decide
example : ¬ (⟨2, .gobiernoYConsejo, 6, .senado⟩ : RenovacionTC).PrimerSorteoConforme := by decide
example : (⟨3, .gobiernoYConsejo, 6, .senado⟩ : RenovacionTC).SegundoSorteoConforme := by decide
example : ¬ (⟨3, .gobiernoYConsejo, 6, .gobiernoYConsejo⟩ : RenovacionTC).SegundoSorteoConforme := by
  decide
example : ¬ (⟨3, .gobiernoYConsejo, 3, .senado⟩ : RenovacionTC).SegundoSorteoConforme := by decide

/-- El primer sorteo no puede adelantarse: a los dos años no procede. -/
theorem el_primer_sorteo_no_se_adelanta (r : RenovacionTC) (h : r.aniosHastaElPrimerSorteo = 2) :
    ¬ r.PrimerSorteoConforme := by
  simp [RenovacionTC.PrimerSorteoConforme, h]

/-- El segundo sorteo recae en un grupo distinto del primero: los grupos del sorteo no se repiten. -/
theorem el_segundo_sorteo_es_otro_grupo (r : RenovacionTC) (h : r.SegundoSorteoConforme) :
    r.segundoGrupo ≠ r.primerGrupo := h.2

/-- Tras los dos sorteos se aplica la regla del art. 159.3. -/
theorem tras_dos_sorteos_rige_el_159_3 (r : RenovacionTC) :
    r.ReglaAPartirDeEntonces = .articulo159_3 := rfl

/-! ## Disposición derogatoria -/

/-- Normas preconstitucionales derogadas por el apartado 1. -/
inductive NormaDerogada where
  | leyDeReformaPolitica1977
  | leyDePrincipiosDelMovimientoNacional1958
  | fueroDeLosEspanoles1945
  | fueroDelTrabajo1938
  | leyConstitutivaDeLasCortes1942
  | leyDeSucesionEnLaJefaturaDelEstado1947
  | leyOrganicaDelEstado1967
  | leyDeReferendumNacional1945
  deriving Repr, DecidableEq

/-- Normas enumeradas por el apartado 1 de la disposición derogatoria. -/
def normasDerogadas : List NormaDerogada :=
  [.leyDeReformaPolitica1977, .leyDePrincipiosDelMovimientoNacional1958, .fueroDeLosEspanoles1945,
    .fueroDelTrabajo1938, .leyConstitutivaDeLasCortes1942, .leyDeSucesionEnLaJefaturaDelEstado1947,
    .leyOrganicaDelEstado1967, .leyDeReferendumNacional1945]

/-- [CE DD.1] Queda derogada la Ley 1/1977, de 4 de enero, para la Reforma Política y, en tanto no lo
estuvieran ya, las leyes enumeradas: Principios del Movimiento Nacional, Fuero de los Españoles, Fuero
del Trabajo, Ley Constitutiva de las Cortes, Ley de Sucesión en la Jefatura del Estado, Ley Orgánica
del Estado y Ley de Referéndum Nacional. -/
def EstaDerogada (n : NormaDerogada) : Prop := estaEn n normasDerogadas = true

instance (n : NormaDerogada) : Decidable (EstaDerogada n) :=
  inferInstanceAs (Decidable (_ = true))

example : EstaDerogada .leyDeReformaPolitica1977 := by decide
example : EstaDerogada .leyDeReferendumNacional1945 := by decide

/-- [CE DD.1] Ninguna de las normas enumeradas sigue vigente. -/
theorem ninguna_norma_preconstitucional_sigue_vigente (n : NormaDerogada) : EstaDerogada n := by
  cases n <;> decide

/-- [CE DD.1] La enumeración del apartado 1 tiene ocho normas. -/
theorem la_derogatoria_enumera_ocho_normas : normasDerogadas.length = 8 := rfl

/-- Territorios a los que se refiere el apartado 2. -/
inductive TerritorioForal where
  | alava
  | guipuzcoa
  | vizcaya
  /-- Cualquier otro territorio. -/
  | otros
  deriving Repr, DecidableEq

/-- [CE DD.2] Las leyes de 25 de octubre de 1839 y de 21 de julio de 1876 se consideran definitivamente
derogadas en lo que pudiera afectar a Álava, Guipúzcoa y Vizcaya. -/
def DerogadaEnElTerritorio : TerritorioForal → Prop
  | .otros => False
  | _ => True

instance : DecidablePred DerogadaEnElTerritorio := fun t => by
  cases t <;> simp only [DerogadaEnElTerritorio] <;> infer_instance

example : DerogadaEnElTerritorio .alava := by decide
example : DerogadaEnElTerritorio .vizcaya := by decide
example : ¬ DerogadaEnElTerritorio .otros := by decide

/-- La derogación del apartado 2 alcanza a los tres territorios históricos y solo a ellos. -/
theorem la_derogatoria_foral_alcanza_a_los_tres_territorios :
    DerogadaEnElTerritorio .alava ∧ DerogadaEnElTerritorio .guipuzcoa ∧
      DerogadaEnElTerritorio .vizcaya ∧ ¬ DerogadaEnElTerritorio .otros := by
  decide

/-- Una disposición anterior a la Constitución. -/
structure DisposicionAnterior where
  /-- ¿Se opone a lo establecido en la Constitución? -/
  seOponeALaConstitucion : Bool
  deriving Repr

/-- [CE DD.3] Quedan derogadas cuantas disposiciones se opongan a lo establecido en la Constitución. -/
def DisposicionAnterior.Derogada (d : DisposicionAnterior) : Prop :=
  d.seOponeALaConstitucion = true

instance (d : DisposicionAnterior) : Decidable d.Derogada :=
  inferInstanceAs (Decidable (_ = true))

example : (⟨true⟩ : DisposicionAnterior).Derogada := by decide
example : ¬ (⟨false⟩ : DisposicionAnterior).Derogada := by decide

/-- La derogatoria del apartado 3 no distingue por el rango de la disposición: toda disposición que se
oponga a la Constitución queda derogada. -/
theorem toda_disposicion_contraria_queda_derogada (d : DisposicionAnterior)
    (h : d.seOponeALaConstitucion = true) : d.Derogada := h

/-! ## Disposición final -/

/-- [CE DF] La Constitución entra en vigor el mismo día de la publicación de su texto oficial en el
Boletín Oficial del Estado. -/
def EntraEnVigorElMismoDia (publicacion vigencia : Dia) : Prop := vigencia = publicacion

instance (publicacion vigencia : Dia) : Decidable (EntraEnVigorElMismoDia publicacion vigencia) :=
  inferInstanceAs (Decidable (_ = _))

example : EntraEnVigorElMismoDia 100 100 := by decide
example : ¬ EntraEnVigorElMismoDia 100 101 := by decide

/-- La Constitución no tiene vacatio legis: entra en vigor el día de la publicación. -/
theorem sin_vacatio_legis (publicacion : Dia) :
    EntraEnVigorElMismoDia publicacion publicacion := rfl

/-- [CE DF] Publicación oficial de la Constitución. -/
structure PublicacionOficial where
  /-- ¿Se publica en el Boletín Oficial del Estado? -/
  enElBoletinOficial : Bool
  /-- ¿Se publica también en las demás lenguas de España? -/
  enLasDemasLenguasDeEspana : Bool
  deriving Repr

/-- [CE DF] La Constitución se publica en el Boletín Oficial del Estado y también en las demás lenguas
de España. -/
def PublicacionOficial.Conforme (p : PublicacionOficial) : Prop :=
  p.enElBoletinOficial = true ∧ p.enLasDemasLenguasDeEspana = true

instance (p : PublicacionOficial) : Decidable p.Conforme := by
  unfold PublicacionOficial.Conforme
  infer_instance

example : (⟨true, true⟩ : PublicacionOficial).Conforme := by decide
example : ¬ (⟨true, false⟩ : PublicacionOficial).Conforme := by decide
example : ¬ (⟨false, true⟩ : PublicacionOficial).Conforme := by decide

/-- La publicación en las demás lenguas de España es obligada, no potestativa. -/
theorem la_publicacion_en_las_demas_lenguas_es_obligada (p : PublicacionOficial)
    (h : p.enLasDemasLenguasDeEspana = false) : ¬ p.Conforme := by
  simp [PublicacionOficial.Conforme, h]

/-! ## Propuestas para el núcleo

* `estaEn` y `contieneATodos` (listas) se repiten en `TituloVIII` y aquí: son candidatas a
  `LeyEspanola/Nucleo/Listas.lean`.
* `plazoCincoAnios`, `aniosDelPlazo` y `CincoAniosCumplidos` aparecen en los dos ficheros y los usan
  además los arts. 143.3, 148.2 y la DT4.2: deberían vivir en `Nucleo/Tiempo.lean`.
* `Mayoria.absoluta.Alcanza` ya cubre las mayorías de la DT1, DT2, DT5, 151.2 y 155.1, sin cambios.
-/

end LeyEspanola.CE.Disposiciones
