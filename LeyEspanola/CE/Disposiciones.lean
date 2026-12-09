import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.Listas
import LeyEspanola.Nucleo.TribunalConstitucional
import LeyEspanola.CE.Estructura
import LeyEspanola.CE.TituloI.Capitulo1
import LeyEspanola.CE.TituloIV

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
* El plazo de cinco años ([CE 143.3], [CE 148.2], [CE DT4.2]) y las utilidades de listas son los
  mismos que usa el Título VIII: viven en `Nucleo/Tiempo.lean` y `Nucleo/Listas.lean`.
-/

namespace LeyEspanola.CE.Disposiciones

open LeyEspanola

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
  amparadaPorElFuero : Bool := false
  /-- ¿La declaración de mayoría de edad del art. 12 la modifica o la extingue? -/
  afectadaPorArt12 : Bool := false
  deriving Repr

/-- [CE DA2] ¿Queda la situación perjudicada por la declaración de mayoría de edad del art. 12? -/
def SituacionForal.AfectadaPorElArt12 (s : SituacionForal) : Prop :=
  s.afectadaPorArt12 = true

instance (s : SituacionForal) : Decidable s.AfectadaPorElArt12 :=
  inferInstanceAs (Decidable (_ = true))

/-- [CE DA2] La declaración de mayoría de edad del art. 12 no perjudica las situaciones amparadas por
los derechos forales en el ámbito del Derecho privado: si la situación está amparada por el fuero, la
regla general no la alcanza. La declaración de mayoría de edad del art. 12 es
`TituloI.Capitulo1.MayorDeEdad` (los dieciocho años de `Nucleo.Personas`); el modelo recibe solo si la
situación la alcanza (`afectadaPorArt12`), porque lo que el fuero ampara es un dato de la situación. -/
def SituacionForal.Conforme (s : SituacionForal) : Prop :=
  s.amparadaPorElFuero = true → s.afectadaPorArt12 = false

instance (s : SituacionForal) : Decidable s.Conforme :=
  inferInstanceAs (Decidable (_ → _))

example : (⟨true, false⟩ : SituacionForal).Conforme := by decide
example : (⟨false, true⟩ : SituacionForal).Conforme := by decide
/-- Una situación foral a la que alcanza la regla del art. 12 no es conforme con la DA2. -/
example : ¬ (⟨true, true⟩ : SituacionForal).Conforme := by decide

/-- El fuero desplaza a la regla general del art. 12: la situación amparada no queda afectada. -/
theorem el_fuero_prevalece_sobre_el_art_12 (s : SituacionForal)
    (h : s.amparadaPorElFuero = true) (h2 : s.afectadaPorArt12 = true) : ¬ s.Conforme := by
  simp [SituacionForal.Conforme, h, h2]

/-- [CE DA2] [CE 12] La regla general que el fuero desplaza es la mayoría de edad a los dieciocho años
(`TituloI.Capitulo1.MayorDeEdad`): a los diecisiete no se es mayor de edad por el art. 12, y una
situación amparada por el fuero que la regla no alcanza es conforme con la DA2. -/
theorem la_regla_del_art_12_es_la_de_los_dieciocho_anios :
    TituloI.Capitulo1.MayorDeEdad 18 ∧ ¬ TituloI.Capitulo1.MayorDeEdad 17 ∧
      (⟨true, false⟩ : SituacionForal).Conforme := by
  decide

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
  /-- ¿Están ya constituidos los órganos que establece el Estatuto de la Comunidad? -/
  comunidadConstituida : Bool
  deriving Repr

/-- [CE DA3] [CE DT7] ¿Vale el informe de este órgano? La DA3 nombra a la Comunidad Autónoma y «en su
caso» al órgano provisional autonómico: el provisional solo puede informar mientras la Comunidad no
está constituida, porque la DT7.a lo considera disuelto «una vez constituidos los órganos que
establezcan los Estatutos de Autonomía».
Interpretación: «en su caso» es la alternativa en el tiempo de la DT7.a, no una opción libre del
informante: constituida la Comunidad, el informe que la DA3 pide es el suyo y el del órgano
provisional ya no vale.
Caso: una modificación del REF informada en 1981 por la Junta preautonómica de Canarias cumple la DA3;
la misma modificación, informada en 1985 por ese órgano provisional y no por el Parlamento de Canarias,
no la cumple.
Fuente: CE DT7.a (`python3 -I scripts/norma.py articulo DT7`); STC 35/1984, de 13 de marzo, que
declara inconstitucional el Real Decreto-ley 1/1983 por derogar la exacción sobre el precio de la
gasolina en Canarias sin el previo informe que esta disposición exige: el trámite es preceptivo y su
omisión vicia la norma. -/
def InformanteAdmisible (comunidadConstituida : Bool) : InformanteDelREF → Prop
  | .comunidadAutonoma => comunidadConstituida = true
  | .organoProvisionalAutonomico => comunidadConstituida = false
  | .otro => False

instance (b : Bool) (i : InformanteDelREF) : Decidable (InformanteAdmisible b i) := by
  cases i <;> dsimp [InformanteAdmisible] <;> infer_instance

/-- [CE DA3] La modificación del régimen económico y fiscal del archipiélago canario requiere informe
previo del órgano que representa a la Comunidad en ese momento: el de la Comunidad Autónoma o, antes de
constituirse, el del órgano provisional autonómico. -/
def ModificacionDelREF.Conforme (m : ModificacionDelREF) : Prop :=
  m.informePrevio = true ∧ InformanteAdmisible m.comunidadConstituida m.informante

instance (m : ModificacionDelREF) : Decidable m.Conforme := by
  unfold ModificacionDelREF.Conforme
  infer_instance

example : (⟨true, .comunidadAutonoma, true⟩ : ModificacionDelREF).Conforme := by decide
example : (⟨true, .organoProvisionalAutonomico, false⟩ : ModificacionDelREF).Conforme := by decide
/-- Constituida la Comunidad, el informe del órgano provisional ya no vale. -/
example : ¬ (⟨true, .organoProvisionalAutonomico, true⟩ : ModificacionDelREF).Conforme := by decide
/-- Antes de constituirse, el informe que corresponde es el del órgano provisional. -/
example : ¬ (⟨true, .comunidadAutonoma, false⟩ : ModificacionDelREF).Conforme := by decide
example : ¬ (⟨true, .otro, true⟩ : ModificacionDelREF).Conforme := by decide
example : ¬ (⟨false, .comunidadAutonoma, true⟩ : ModificacionDelREF).Conforme := by decide

/-- El informe de la DA3 ha de ser previo y del órgano que corresponde al momento: el de la Comunidad
si ya está constituida, el provisional si todavía no. -/
theorem el_informe_ha_de_ser_previo_y_del_organo_que_corresponde (m : ModificacionDelREF)
    (h : m.informePrevio = false) : ¬ m.Conforme := by
  simp [ModificacionDelREF.Conforme, h]

/-- Constituida la Comunidad, el informe del órgano provisional preautonómico ya no sirve: la DT7.a lo
tiene por disuelto y la DA3 pide entonces el de la Comunidad ([CE DA3], [CE DT7]). -/
theorem el_organo_provisional_ya_no_informa (m : ModificacionDelREF)
    (h : m.comunidadConstituida = true) (hi : m.informante = .organoProvisionalAutonomico) :
    ¬ m.Conforme := by
  simp [ModificacionDelREF.Conforme, InformanteAdmisible, h, hi]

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
  Mayoria.absoluta.Alcanza s.votacion ∧ s.votacion.Coherente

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

/-- Una votación con más votos que miembros no sustituye la iniciativa de las Diputaciones, aunque la
mayoría aritmética salga ([CE DT1]). -/
theorem una_votacion_incoherente_no_sustituye_la_iniciativa (s : SustitucionDeLaIniciativa)
    (h : ¬ s.votacion.Coherente) : ¬ s.Valida := by
  intro hv
  exact h hv.2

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
mayoría absoluta sus órganos preautonómicos colegiados superiores y lo comunican al Gobierno. La
convocatoria por el órgano colegiado afecta a la elaboración del proyecto, no a esta habilitación. -/
def AcuerdoDT2.Habilitado (a : AcuerdoDT2) : Prop :=
  a.plebiscitoAfirmativo = true ∧ a.regimenProvisional = true ∧
    Mayoria.absoluta.Alcanza a.votacion ∧ a.votacion.Coherente ∧
      a.comunicadoAlGobierno = true

/-- [CE DT2] El proyecto de Estatuto se elabora conforme al art. 151.2, a convocatoria del órgano
colegiado preautonómico. -/
def AcuerdoDT2.ProyectoConvocadoPorElOrgano (a : AcuerdoDT2) : Prop :=
  a.convocadoPorElOrganoColegiado = true

instance (a : AcuerdoDT2) : Decidable a.ProyectoConvocadoPorElOrgano :=
  inferInstanceAs (Decidable (_ = true))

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
example : acuerdoDT2DePrueba.ProyectoConvocadoPorElOrgano := by decide
/-- La convocatoria del proyecto no es requisito de la habilitación: condiciona la elaboración. -/
example : ({ acuerdoDT2DePrueba with convocadoPorElOrganoColegiado := false } : AcuerdoDT2).Habilitado :=
  by decide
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

/-- La habilitación de la DT2 no depende de la convocatoria del proyecto: son dos requisitos distintos
y el texto la sitúa en la elaboración ([CE DT2]). -/
theorem la_habilitacion_no_exige_la_convocatoria (a : AcuerdoDT2) :
    (a.Habilitado ↔ ({ a with convocadoPorElOrganoColegiado := true } : AcuerdoDT2).Habilitado) := by
  simp [AcuerdoDT2.Habilitado]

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
derecho del Órgano Foral, no de los presentes.
Caso: Órgano Foral de 50 miembros, 30 presentes, 16 a favor y 14 en contra: mayoría de los presentes
sí, de los miembros (26) no, de modo que la iniciativa no es válida.
Fuente: CE DT4.1 («por mayoría de los miembros que lo componen») y, para el sentido de la fórmula, CE
DT1 («mayoría absoluta de sus miembros») y la Sinopsis del art. 143
(https://constitucion.congreso.es/detalle-articulo?numero=143), que reproduce esa fórmula para los
órganos preautonómicos. La Sinopsis de la DT4 no se pudo consultar: la página da un error de
plantilla. -/
def IniciativaNavarra.Valida (i : IniciativaNavarra) : Prop :=
  Mayoria.absoluta.Alcanza i.organoForal ∧ i.organoForal.Coherente ∧
    i.referendumConvocado = true ∧ 2 * i.votosAfirmativos > i.votosValidos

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
  Mayoria.absoluta.Alcanza c.ayuntamiento ∧ c.ayuntamiento.Coherente ∧
    c.autorizacionDeLasCortes = true ∧ c.norma = .leyOrganica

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
autorización de las Cortes: la ciudad es un solo municipio y su acuerdo basta para los umbrales
municipales del art. 143.2, sin necesidad de Diputaciones ni de referéndum. -/
theorem ceuta_y_melilla_no_siguen_el_143_2 (c : ConstitucionCeutaYMelilla) (h : c.Conforme) :
    Mayoria.absoluta.Alcanza c.ayuntamiento ∧ c.autorizacionDeLasCortes = true ∧
      c.norma = .leyOrganica := ⟨h.1, h.2.2.1, h.2.2.2⟩

/-- La autorización de las Cortes para Ceuta y Melilla ha de ser por ley orgánica. -/
theorem ceuta_y_melilla_exigen_ley_organica (c : ConstitucionCeutaYMelilla)
    (h : c.norma ≠ .leyOrganica) : ¬ c.Conforme := by
  simp [ConstitucionCeutaYMelilla.Conforme, h]

/-- Proyecto de Estatuto remitido a la Comisión Constitucional del Congreso. -/
structure ProyectoDeEstatuto where
  /-- Orden de entrada en la Comisión. -/
  ordenDeEntrada : Nat
  /-- Día en que el proyecto entra en la Comisión. -/
  entrada : Dia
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

/-- [CE DT6] Plazo de dos meses para el examen por la Comisión Constitucional. Su duración en días
depende del calendario: se recibe como parámetro. -/
def plazoDosMeses : Plazo := .meses 2

/-- [CE DT6] El proyecto que ocupa la posición `i` de la cola de la Comisión. -/
def enLaCola : List ProyectoDeEstatuto → Nat → Option ProyectoDeEstatuto
  | [], _ => none
  | p :: _, 0 => some p
  | _ :: resto, n + 1 => enLaCola resto n

/-- [CE DT6] El plazo de dos meses del art. 151 de cada proyecto empieza a contar desde que la
Comisión termina el estudio del proyecto o proyectos de que sucesivamente haya conocido: con varios
proyectos pendientes, el plazo de cada uno no corre mientras la Comisión está ocupada con el
anterior, y por eso arranca el día en que termina el estudio del que le precede en la cola. Para el
primero no hay proyecto anterior cuyo estudio haya terminado: el plazo arranca el día en que el
proyecto entra en la Comisión, que es cuando la Comisión empieza a conocer de él.

La cola se da ordenada por `ordenDeEntrada`, como exige el propio precepto. -/
def inicioDelPlazoDeDosMeses (cola : List ProyectoDeEstatuto) (i : Nat) : Option Dia :=
  match i, cola with
  | 0, p :: _ => some p.entrada
  | 0, [] => none
  | n + 1, _ => (enLaCola cola n).map (fun p => p.finDelEstudio)

/-- [CE DT6] El plazo del primer proyecto de la cola empieza el día en que entra en la Comisión. -/
theorem el_plazo_del_primero_empieza_con_su_entrada (a b : ProyectoDeEstatuto) :
    inicioDelPlazoDeDosMeses [a, b] 0 = some a.entrada := by
  rfl

/-- [CE DT6] El plazo del primer proyecto no empieza el día en que la Comisión termina su estudio, sino
el de su entrada: el dictamen es el final del plazo del art. 151.2.2º, no su inicio, y lo que la DT6
traslada al dictamen del anterior es el inicio del proyecto siguiente ([CE 151.2]). -/
theorem el_plazo_del_primero_no_empieza_con_su_estudio (a : ProyectoDeEstatuto)
    (h : a.entrada < a.finDelEstudio) :
    inicioDelPlazoDeDosMeses [a] 0 ≠ some a.finDelEstudio := by
  intro hc
  have h2 : a.entrada = a.finDelEstudio := by simpa [inicioDelPlazoDeDosMeses] using hc
  exact absurd h2 (Nat.ne_of_lt h)

/-- [CE DT6] Con dos proyectos pendientes, el plazo del segundo empieza cuando la Comisión termina el
estudio del primero: dictaminar por orden de entrada retrasa el cómputo del siguiente. -/
theorem el_plazo_del_segundo_espera_al_primero (a b : ProyectoDeEstatuto) :
    inicioDelPlazoDeDosMeses [a, b] 1 = some a.finDelEstudio := by
  rfl

/-- [CE DT6] El plazo del segundo proyecto no empieza con el fin de su propio estudio, sino con el del
primero: si la Comisión terminó antes el del segundo, su plazo sigue esperando. -/
theorem el_plazo_no_corre_mientras_la_comision_estudia_el_anterior (a b : ProyectoDeEstatuto)
    (h : b.finDelEstudio < a.finDelEstudio) :
    inicioDelPlazoDeDosMeses [a, b] 1 ≠ some b.finDelEstudio := by
  intro hc
  have h2 : a.finDelEstudio = b.finDelEstudio := by
    simpa [inicioDelPlazoDeDosMeses, enLaCola] using hc
  exact absurd h2 (Nat.ne_of_gt h)

/-- [CE DT6] Un proyecto que no está en la cola no tiene plazo que empiece. -/
theorem sin_proyecto_no_hay_inicio_de_plazo (n : Nat) :
    inicioDelPlazoDeDosMeses [] n = none := by
  cases n <;> rfl

/-- [CE DT6] El dictamen sigue el orden de entrada. -/
example : DictaminadosPorOrdenDeEntrada [⟨1, 10, 20⟩, ⟨2, 12, 30⟩, ⟨3, 14, 40⟩] := by decide
example : ¬ DictaminadosPorOrdenDeEntrada [⟨2, 12, 30⟩, ⟨1, 10, 20⟩] := by decide

/-- El dictamen sigue el orden de entrada: si un proyecto entró antes, se dictamina antes, aunque su
estudio termine después. -/
theorem el_orden_de_dictamen_no_es_el_del_estudio :
    DictaminadosPorOrdenDeEntrada [⟨1, 10, 90⟩, ⟨2, 12, 20⟩] := by decide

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

/-- [CE DT8.1] La fecha es válida si el mes está entre 1 y 12 y el día entre 1 y 31: la comparación
lexicográfica del artículo supone fechas que existen. -/
def Fecha.Valida (f : Fecha) : Prop :=
  1 ≤ f.mes ∧ f.mes ≤ 12 ∧ 1 ≤ f.dia ∧ f.dia ≤ 31

instance (f : Fecha) : Decidable f.Valida :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

example : (⟨1981, 6, 15⟩ : Fecha).Valida := by decide
example : ¬ (⟨1981, 13, 1⟩ : Fecha).Valida := by decide
example : ¬ (⟨1981, 6, 32⟩ : Fecha).Valida := by decide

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

/-- [CE DT8.2] Durante el período el actual Presidente del Gobierno podrá optar por el art. 115 o por
dimitir y dar paso al art. 99: la facultad de optar dura todo el período, se haya ejercido o no. -/
def PeriodoDelArt99.PuedeOptar (p : PeriodoDelArt99) : Prop := p.EnElPeriodo

instance (p : PeriodoDelArt99) : Decidable p.PuedeOptar :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [CE DT8.2] Ejercicio válido de la opción: haber optado dentro del período. Fuera de él la opción
no vale, aunque se haya manifestado. -/
def PeriodoDelArt99.OpcionValida (p : PeriodoDelArt99) : Prop :=
  p.EnElPeriodo ∧ p.opcion ≠ none

instance (p : PeriodoDelArt99) : Decidable p.OpcionValida := by
  unfold PeriodoDelArt99.OpcionValida
  infer_instance

example : (⟨30, some .disolverSegunElArt115⟩ : PeriodoDelArt99).PuedeOptar := by decide
/-- Dentro del período el Presidente puede optar aunque todavía no lo haya hecho. -/
example : (⟨10, none⟩ : PeriodoDelArt99).PuedeOptar := by decide
example : ¬ (⟨31, some .disolverSegunElArt115⟩ : PeriodoDelArt99).PuedeOptar := by decide
/-- La opción ejercida el día 10 es válida; la que no se ha ejercido, no. -/
example : (⟨10, some .dimitirYAplicarElArt99⟩ : PeriodoDelArt99).OpcionValida := by decide
example : ¬ (⟨10, none⟩ : PeriodoDelArt99).OpcionValida := by decide
example : ¬ (⟨31, some .disolverSegunElArt115⟩ : PeriodoDelArt99).OpcionValida := by decide

/-- Agotados los treinta días, el Presidente ya no puede optar (DT8.2). -/
theorem pasados_treinta_dias_no_hay_facultad :
    ¬ (⟨31, some .disolverSegunElArt115⟩ : PeriodoDelArt99).PuedeOptar := by decide

/-- Suceso del art. 101.1 que corresponde a cada opción de la DT8.2: dimitir es la dimisión del
Presidente y disolver por el art. 115 es la disolución de las Cámaras, que no hace cesar al Gobierno
([CE 101.1]). -/
def OpcionDelPresidente.suceso : OpcionDelPresidente → TituloIV.Suceso
  | .disolverSegunElArt115 => .disolucionDeLasCamaras
  | .dimitirYAplicarElArt99 => .dimisionDelPresidente

/-- ¿Deja la opción al Gobierno en funciones mientras no toma posesión el nuevo, según el art. 101.2
(`TituloIV.situacionDelGobierno`)? -/
def OpcionDelPresidente.DejaEnFunciones (o : OpcionDelPresidente) : Prop :=
  TituloIV.situacionDelGobierno o.suceso false = .enFunciones

instance (o : OpcionDelPresidente) : Decidable o.DejaEnFunciones :=
  inferInstanceAs (Decidable (_ = _))

/-- Ejercida la opción de dimitir dentro del período, el Presidente queda en la situación del art.
101.2, la del Gobierno cesante en funciones ([CE DT8.2]): `TituloIV.situacionDelGobierno` da esa
situación a la dimisión y no a la disolución del art. 115. -/
def PeriodoDelArt99.TrasLaDimision (p : PeriodoDelArt99) : Prop :=
  (match p.opcion with | some o => o.DejaEnFunciones | none => False) ∧ p.EnElPeriodo

instance (p : PeriodoDelArt99) : Decidable p.TrasLaDimision := by
  unfold PeriodoDelArt99.TrasLaDimision
  cases p.opcion <;> simp only [] <;> infer_instance

example : (⟨10, some .dimitirYAplicarElArt99⟩ : PeriodoDelArt99).TrasLaDimision := by decide
example : ¬ (⟨10, some .disolverSegunElArt115⟩ : PeriodoDelArt99).TrasLaDimision := by decide
example : ¬ (⟨31, some .dimitirYAplicarElArt99⟩ : PeriodoDelArt99).TrasLaDimision := by decide

/-- Solo la opción de dimitir lleva a la situación del art. 101.2; la de disolver por el art. 115 no
([CE DT8.2]). -/
theorem solo_la_dimision_lleva_al_101_2 (p : PeriodoDelArt99)
    (h : p.opcion = some .disolverSegunElArt115) : ¬ p.TrasLaDimision := by
  simp [PeriodoDelArt99.TrasLaDimision, h, OpcionDelPresidente.DejaEnFunciones,
    OpcionDelPresidente.suceso, TituloIV.situacionDelGobierno, TituloIV.Suceso.ProvocaCese]

/-- Agotado el período de treinta días no queda ni facultad de optar, ni opción válida, ni dimisión que
lleve al art. 101.2: la DT8.2 habilita solo durante ese período ([CE DT8.2]). -/
theorem fuera_del_periodo_no_hay_opcion_ni_dimision (p : PeriodoDelArt99)
    (h : diasDelPeriodoDelArt99 < p.diasDesdeLaPromulgacion) :
    ¬ p.PuedeOptar ∧ ¬ p.OpcionValida ∧ ¬ p.TrasLaDimision := by
  have hp : ¬ p.diasDesdeLaPromulgacion ≤ diasDelPeriodoDelArt99 := Nat.not_le.mpr h
  refine ⟨hp, ?_, ?_⟩
  · rintro ⟨h1, _⟩
    exact hp h1
  · rintro ⟨_, h1⟩
    exact hp h1

/-- Materias electorales a que se refiere la DT8.3. -/
inductive MateriaElectoral where
  /-- Inelegibilidades e incompatibilidades: se aplica directamente el art. 70.1.b), que la DT8.3 llama
  «inciso segundo» (ver la `Fricción` de `SeAplicaLaConstitucion`). -/
  | inelegibilidadesEIncompatibilidades
  /-- La edad para el voto: se aplica directamente la Constitución. -/
  | edadParaElVoto
  /-- La composición del Senado del art. 69.3: se aplica directamente la Constitución. -/
  | composicionDelSenado
  /-- Las demás materias electorales. -/
  | restantes
  deriving Repr, DecidableEq

/-- [CE DT8.3] En el supuesto de la disposición —disolución de acuerdo con el art. 115 y arts. 68 y 69
sin desarrollar legalmente—, las tres materias de excepción se rigen directamente por la Constitución y
no por la norma vigente con anterioridad. Fuera de ese supuesto la excepción no se aplica, porque la
disposición no desplaza norma alguna.

Fricción: la DT8.3 remite al «inciso segundo de la letra b) del apartado 1 del artículo 70», y esa letra
b) es en el texto consolidado una sola frase («A los altos cargos de la Administración del Estado que
determine la ley, con la excepción de los miembros del Gobierno»): no hay un inciso segundo al que
remitir, de modo que el modelo registra la excepción como la materia entera de inelegibilidades e
incompatibilidades del art. 70.1.
Caso: la letra b) contiene dos mandatos —la ley determina qué altos cargos son inelegibles y los
miembros del Gobierno quedan exceptuados— y la remisión al segundo no encaja en la redacción publicada
del precepto.
Fuente: textos de la DT8.3 y del art. 70.1.b consolidado
(`python3 -I scripts/norma.py articulo 70 DT8`).
Simplificación: la remisión se registra como «la Constitución se aplica directamente», sin distinguir si
lo que desplaza es el inciso del art. 70.1.b, la edad para el voto del art. 12 o la regla del art. 69.3.
Caso: si los arts. 68 y 69 no están desarrollados y las Cortes se disuelven por el art. 115, el número
de Diputados por provincia lo sigue fijando la norma anterior, mientras que las causas de
inelegibilidad se leen ya en el art. 70.
Fuente: Sinopsis del art. 70 (https://constitucion.congreso.es/detalle-articulo?numero=70), que
enumera las causas de inelegibilidad e incompatibilidad del apartado 1. -/
def SeAplicaLaConstitucion (conDisolucionDel115 desarrolladosLosArts68Y69 : Bool)
    (m : MateriaElectoral) : Prop :=
  conDisolucionDel115 = true ∧ desarrolladosLosArts68Y69 = false ∧ m ≠ .restantes

instance (conDisolucionDel115 desarrolladosLosArts68Y69 : Bool) (m : MateriaElectoral) :
    Decidable (SeAplicaLaConstitucion conDisolucionDel115 desarrolladosLosArts68Y69 m) := by
  unfold SeAplicaLaConstitucion
  infer_instance

/-- [CE DT8.3] En caso de disolución, de acuerdo con el art. 115, y si no se hubiera desarrollado
legalmente lo previsto en los arts. 68 y 69, se aplican las normas vigentes con anterioridad, salvo
en las tres materias de excepción. -/
def SeAplicanLasNormasAnteriores (conDisolucionDel115 desarrolladosLosArts68Y69 : Bool)
    (m : MateriaElectoral) : Prop :=
  conDisolucionDel115 = true ∧ desarrolladosLosArts68Y69 = false ∧ m = .restantes

instance (b b2 : Bool) (m : MateriaElectoral) :
    Decidable (SeAplicanLasNormasAnteriores b b2 m) := by
  unfold SeAplicanLasNormasAnteriores
  infer_instance

example : SeAplicanLasNormasAnteriores true false .restantes := by decide
example : ¬ SeAplicanLasNormasAnteriores true false .edadParaElVoto := by decide
example : ¬ SeAplicanLasNormasAnteriores true true .restantes := by decide
/-- Sin la disolución del art. 115 no se aplica la regla de la DT8.3. -/
example : ¬ SeAplicanLasNormasAnteriores false false .restantes := by decide

/-- En el supuesto de la disposición las tres excepciones se rigen por la Constitución. -/
example : SeAplicaLaConstitucion true false .inelegibilidadesEIncompatibilidades := by decide
example : SeAplicaLaConstitucion true false .edadParaElVoto := by decide
example : SeAplicaLaConstitucion true false .composicionDelSenado := by decide
example : ¬ SeAplicaLaConstitucion true false .restantes := by decide
/-- Fuera del supuesto —sin disolución del art. 115 o con los arts. 68 y 69 desarrollados— la excepción
no se aplica. -/
example : ¬ SeAplicaLaConstitucion false false .edadParaElVoto := by decide
example : ¬ SeAplicaLaConstitucion true true .edadParaElVoto := by decide

/-- En el supuesto de la DT8.3 cada materia se rige por una sola norma: las tres de excepción, por la
Constitución; las demás, por la vigente con anterioridad. Las dos reglas no se solapan ni dejan materia
sin norma ([CE DT8.3]). -/
theorem en_el_supuesto_cada_materia_tiene_una_sola_norma (disolucion desarrollados : Bool)
    (m : MateriaElectoral) (hd : disolucion = true) (hd2 : desarrollados = false) :
    (SeAplicaLaConstitucion disolucion desarrollados m ∧
        ¬ SeAplicanLasNormasAnteriores disolucion desarrollados m) ∨
      (SeAplicanLasNormasAnteriores disolucion desarrollados m ∧
        ¬ SeAplicaLaConstitucion disolucion desarrollados m) := by
  cases m <;> simp_all [SeAplicaLaConstitucion, SeAplicanLasNormasAnteriores]

/-- Sin la disolución del art. 115, o con los arts. 68 y 69 ya desarrollados legalmente, la DT8.3 no
desplaza ninguna norma: no hay excepción que aplicar aunque el texto la enumere ([CE DT8.3]). -/
theorem fuera_del_supuesto_no_hay_excepcion (disolucion desarrollados : Bool)
    (h : disolucion = false ∨ desarrollados = true) (m : MateriaElectoral) :
    ¬ SeAplicanLasNormasAnteriores disolucion desarrollados m ∧
      ¬ SeAplicaLaConstitucion disolucion desarrollados m := by
  rcases h with h | h <;> cases m <;>
    simp_all [SeAplicaLaConstitucion, SeAplicanLasNormasAnteriores]

/-- Grupos de la misma procedencia electiva a efectos del sorteo de la DT9. -/
inductive GrupoTC where
  | congreso
  | senado
  /-- Los dos designados a propuesta del Gobierno y los dos del Consejo General del Poder Judicial se
  agrupan como de la misma procedencia a estos solos efectos. -/
  | gobiernoYConsejo
  deriving Repr, DecidableEq

/-- Miembros de cada grupo del sorteo: el reparto del art. 159.1, que se declara en el núcleo. -/
def miembrosDelGrupo : GrupoTC → Nat
  | .congreso => OrigenDeLaPropuesta.congreso.Miembros
  | .senado => OrigenDeLaPropuesta.senado.Miembros
  | .gobiernoYConsejo =>
    OrigenDeLaPropuesta.gobierno.Miembros + OrigenDeLaPropuesta.consejoGeneralPoderJudicial.Miembros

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

/-- [CE DT9] Regla de renovación aplicable: hechos los dos sorteos, se está a lo establecido en el
art. 159.3; antes, rige el sorteo de la DT9. -/
def reglaDeRenovacion (hechosLosDosSorteos : Bool) : ReglaDeRenovacion :=
  if hechosLosDosSorteos then .articulo159_3 else .sorteoDeLaDT9

/-- [CE DT9] A partir del segundo sorteo se está a lo establecido en el art. 159.3. El paso al régimen
del art. 159.3 exige que los dos sorteos se hayan hecho en la forma que la disposición manda: a los tres
años de la elección por vez primera y «entre los dos grupos no afectados por el sorteo anterior».
Interpretación: un segundo sorteo que repite el grupo del primero no es el que la disposición ordena, de
modo que no abre el paso al art. 159.3 y la renovación sigue rigiéndose por el sorteo de la DT9.
Caso: primer sorteo a los tres años sobre el grupo del Gobierno y del Consejo y segundo sorteo a los seis
años que vuelve a recaer sobre ese mismo grupo: no es conforme, y la renovación sigue por el sorteo;
hecho sobre el del Congreso o el del Senado, se pasa al art. 159.3.
Fuente: texto de la DT9: «Del mismo modo se procederá transcurridos otros tres años entre los dos grupos
no afectados por el sorteo anterior. A partir de entonces se estará a lo establecido en el número 3 del
artículo 159». -/
def RenovacionTC.ReglaAPartirDeEntonces (r : RenovacionTC) : ReglaDeRenovacion :=
  reglaDeRenovacion (decide (r.PrimerSorteoConforme ∧ r.SegundoSorteoConforme))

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

/-- Tras los dos sorteos hechos en forma se aplica la regla del art. 159.3. -/
theorem tras_dos_sorteos_rige_el_159_3 (r : RenovacionTC)
    (h : r.PrimerSorteoConforme ∧ r.SegundoSorteoConforme) :
    r.ReglaAPartirDeEntonces = .articulo159_3 := by
  simp [RenovacionTC.ReglaAPartirDeEntonces, reglaDeRenovacion, h.1, h.2]

/-- [CE DT9] Un segundo sorteo que repite el grupo del primero no abre el paso al art. 159.3: la
renovación sigue rigiéndose por el sorteo de la DT9. -/
example : RenovacionTC.ReglaAPartirDeEntonces ⟨3, .congreso, 6, .congreso⟩ ≠ .articulo159_3 := by
  decide

/-- [CE DT9] Con los dos sorteos en forma, en cambio, se está a lo establecido en el art. 159.3. -/
example : RenovacionTC.ReglaAPartirDeEntonces ⟨3, .congreso, 6, .senado⟩ = .articulo159_3 := by
  decide

/-- [CE DT9] Y antes del segundo sorteo rige todavía el sorteo de la DT9, no el art. 159.3. -/
example : RenovacionTC.ReglaAPartirDeEntonces ⟨3, .congreso, 3, .senado⟩ = .sorteoDeLaDT9 := by
  decide

/-- [CE DT9] El sorteo que repite grupo no pasa al régimen del art. 159.3, aunque hayan transcurrido los
seis años. -/
theorem segundo_sorteo_repetido_no_pasa_al_159_3 (r : RenovacionTC)
    (h : r.segundoGrupo = r.primerGrupo) :
    r.ReglaAPartirDeEntonces = .sorteoDeLaDT9 := by
  have hno : ¬ (r.PrimerSorteoConforme ∧ r.SegundoSorteoConforme) := by
    intro hc
    exact hc.2.2 h
  simp only [RenovacionTC.ReglaAPartirDeEntonces, reglaDeRenovacion]
  rw [ite_eq_right]
  simpa using hno

/-- Antes del segundo sorteo no rige todavía la regla del art. 159.3: rige el sorteo de la DT9. -/
theorem antes_del_segundo_sorteo_rige_el_sorteo :
    reglaDeRenovacion false = .sorteoDeLaDT9 := by
  rfl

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

/-- [CE DD.1] Modo en que el apartado 1 deroga cada norma. -/
inductive ModoDeDerogacion where
  /-- Derogación directa, sin condición: la Ley 1/1977, de 4 de enero, para la Reforma Política. -/
  | incondicionada
  /-- «En tanto en cuanto no estuvieran ya derogadas por la anteriormente mencionada Ley». -/
  | enTantoNoEstuvieranYaDerogadas
  deriving Repr, DecidableEq

/-- [CE DD.1] Modo de derogación de cada norma enumerada. -/
def modoDeDerogacion : NormaDerogada → ModoDeDerogacion
  | .leyDeReformaPolitica1977 => .incondicionada
  | _ => .enTantoNoEstuvieranYaDerogadas

/-- [CE DD.1] ¿Queda la norma derogada por el apartado 1? La Ley 1/1977 siempre; las demás, «en tanto en
cuanto no estuvieran ya derogadas» por ella, de modo que en todo caso quedan derogadas. -/
def EstaDerogada (n : NormaDerogada) : Prop := estaEn n normasDerogadas = true

instance (n : NormaDerogada) : Decidable (EstaDerogada n) :=
  inferInstanceAs (Decidable (_ = true))

example : EstaDerogada .leyDeReformaPolitica1977 := by decide
example : EstaDerogada .leyDeReferendumNacional1945 := by decide
example : modoDeDerogacion .leyDeReformaPolitica1977 = .incondicionada := by decide

/-- [CE DD.1] Las ocho normas enumeradas quedan derogadas. -/
theorem las_normas_enumeradas_estan_derogadas (n : NormaDerogada) : EstaDerogada n := by
  cases n <;> decide

/-- [CE DD.1] Solo la Ley 1/1977 se deroga de modo incondicionado: las demás lo están «en tanto en
cuanto no estuvieran ya derogadas» por ella. -/
theorem solo_la_ley_de_reforma_politica_se_deroga_sin_condicion (n : NormaDerogada)
    (h : modoDeDerogacion n = .incondicionada) : n = .leyDeReformaPolitica1977 := by
  cases n <;> simp_all [modoDeDerogacion]

/-- [CE DD.1] La enumeración del apartado 1 tiene ocho normas. -/
theorem la_derogatoria_enumera_ocho_normas : normasDerogadas.length = 8 := rfl

/-- Territorios a los que se refiere el apartado 2: las provincias de Álava, Guipúzcoa y Vizcaya. -/
inductive TerritorioForal where
  | alava
  | guipuzcoa
  | vizcaya
  deriving Repr, DecidableEq

/-- Las dos leyes que el apartado 2 considera definitivamente derogadas. -/
inductive LeyForalDerogada where
  /-- Ley de 25 de octubre de 1839. -/
  | ley1839
  /-- Ley de 21 de julio de 1876. -/
  | ley1876
  deriving Repr, DecidableEq

/-- Una de las dos leyes forales del apartado 2, con el dato que el precepto pone a la derogación: si
conservaba alguna vigencia. -/
structure LeyForal where
  /-- Cuál de las dos leyes es. -/
  cual : LeyForalDerogada
  /-- ¿Conservaba alguna vigencia? Es la condición que el precepto escribe: «en tanto en cuanto pudiera
  conservar alguna vigencia». -/
  conservabaVigencia : Bool
  deriving Repr, DecidableEq

/-- [CE DD.2] Las leyes de 25 de octubre de 1839 y de 21 de julio de 1876 se consideran definitivamente
derogadas «en tanto en cuanto pudiera conservar alguna vigencia», en lo que pudiera afectar a las
provincias de Álava, Guipúzcoa y Vizcaya.

Interpretación: la cláusula «en tanto en cuanto pudiera conservar alguna vigencia» es condición de la
derogación y no una fórmula de estilo: si la ley no conservaba vigencia, el apartado 2 no deroga nada
—no hay nada que derogar—, y si la conservaba, la derogación es definitiva y alcanza por igual a las tres
provincias, sin graduación por territorio.
Caso: una ley de 1876 que en 1978 ya no conservaba vigencia en ninguna de las tres provincias no es
alcanzada por este apartado; si conservaba alguna, queda derogada en Álava, en Guipúzcoa y en Vizcaya
a la vez, y no provincia a provincia.
Fuente: texto del apartado 2 (`python3 -I scripts/norma.py articulo DD`), que condiciona la derogación a
que la ley «pudiera conservar alguna vigencia» y nombra las tres provincias en una sola frase. -/
def DerogadaEnElTerritorio (l : LeyForal) (_ : TerritorioForal) : Prop :=
  l.conservabaVigencia = true

instance (l : LeyForal) (t : TerritorioForal) : Decidable (DerogadaEnElTerritorio l t) :=
  inferInstanceAs (Decidable (_ = true))

example : DerogadaEnElTerritorio ⟨.ley1839, true⟩ .alava := by decide
example : DerogadaEnElTerritorio ⟨.ley1876, true⟩ .vizcaya := by decide
/-- Sin vigencia que conservar no hay nada que derogar. -/
example : ¬ DerogadaEnElTerritorio ⟨.ley1876, false⟩ .guipuzcoa := by decide

/-- Sin vigencia que conservar, el apartado 2 no deroga la ley foral en ningún territorio: la cláusula
«en tanto en cuanto pudiera conservar alguna vigencia» es condición de la derogación ([CE DD.2]). -/
theorem sin_vigencia_no_hay_nada_que_derogar (l : LeyForal) (t : TerritorioForal)
    (h : l.conservabaVigencia = false) : ¬ DerogadaEnElTerritorio l t := by
  simp [DerogadaEnElTerritorio, h]

/-- Si la ley conservaba vigencia, la derogación alcanza por igual a las tres provincias: el apartado 2
no distingue entre Álava, Guipúzcoa y Vizcaya ([CE DD.2]). -/
theorem la_derogatoria_foral_alcanza_a_los_tres_territorios (l : LeyForal)
    (h : l.conservabaVigencia = true) : ∀ t : TerritorioForal, DerogadaEnElTerritorio l t :=
  fun _ => h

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

Atendidas:
* `estaEn` y `contieneATodos` viven en `Nucleo/Listas.lean` y los importan este módulo y el
  Título VIII.
* `plazoCincoAnios`, `aniosDelPlazo` y `CincoAniosCumplidos` viven en `Nucleo/Tiempo.lean`.
* El reparto del art. 159.1 (`ProcedenciaTC` y su número de miembros) se sustituye por
  `OrigenDeLaPropuesta` y `OrigenDeLaPropuesta.Miembros`, del núcleo, que usa también el Título IX.
* `Mayoria.absoluta.Alcanza` sigue cubriendo las mayorías de la DT1, DT2, DT5, 151.2 y 155.1.
-/
end LeyEspanola.CE.Disposiciones
