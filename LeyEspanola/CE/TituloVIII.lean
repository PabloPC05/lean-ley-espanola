import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.CE.Estructura

/-!
# Título VIII. De la Organización Territorial del Estado (arts. 137-158)

Se formaliza:
* la planta territorial (municipio, provincia, Comunidad) y la autonomía de las tres ([CE 137]);
* la prohibición de privilegios entre Estatutos ([CE 138.2]);
* la igualdad de derechos y obligaciones en todo el territorio y la prohibición de obstaculizar la
  libre circulación ([CE 139.1], [CE 139.2]);
* el gobierno municipal y la elección de Concejales y Alcaldes ([CE 140]);
* la provincia, la alteración de sus límites por ley orgánica y la administración insular
  ([CE 141.1], [CE 141.2], [CE 141.3], [CE 141.4]);
* la composición de las Haciendas locales ([CE 142]);
* las condiciones de acceso a la autonomía ([CE 143.1]), la iniciativa de las Diputaciones y de los
  municipios con sus umbrales, su plazo y su espera de cinco años ([CE 143.2], [CE 143.3]);
* los tres supuestos de intervención de las Cortes por ley orgánica ([CE 144]);
* la prohibición de federaciones y el régimen de convenios y acuerdos de cooperación ([CE 145.1],
  [CE 145.2]);
* la asamblea que elabora el proyecto de Estatuto ([CE 146]);
* el Estatuto como norma institucional básica, su contenido mínimo y su reforma ([CE 147.1],
  [CE 147.2], [CE 147.3]);
* las materias de los arts. 148.1 y 149.1 como tipos enumerados, la ampliación de competencias a
  los cinco años ([CE 148.1], [CE 148.2]) y la regla de reparto del art. 149.3 con la cláusula
  residual, la prevalencia y la supletoriedad del Derecho estatal ([CE 149.1], [CE 149.3]);
* las leyes marco, de transferencia y de armonización ([CE 150.1], [CE 150.2], [CE 150.3]);
* la vía reforzada de acceso ([CE 151.1], [CE 151.2], [CE 151.3]);
* la organización institucional de las Comunidades y la reforma de sus Estatutos ([CE 152.1],
  [CE 152.2], [CE 152.3]);
* el control de las Comunidades ([CE 153]), el Delegado del Gobierno ([CE 154]) y la coacción
  estatal ([CE 155.1], [CE 155.2]);
* la Hacienda autonómica: principios, colaboración tributaria, recursos, límites, asignación
  presupuestaria y Fondo de Compensación ([CE 156.1], [CE 156.2], [CE 157.1], [CE 157.2],
  [CE 157.3], [CE 158.1], [CE 158.2]).

No formalizado:
- [CE 138.1] no formalizado: manda al Estado velar por un equilibrio económico entre las partes del
  territorio y atender al hecho insular, sin fijar criterio, órgano, mayoría ni plazo comprobable.
- [CE 149.2] no formalizado: declara el servicio de la cultura deber y atribución esencial del
  Estado y manda facilitar la comunicación cultural, sin regla de ejercicio.

Simplificaciones:
* Las materias del art. 149.1 se toman como competencia exclusiva del Estado sin distinguir los
  casos en que el propio precepto llama a las Comunidades («sin perjuicio de», «bases»,
  «legislación básica»): esa distinción exige el desarrollo legal de cada materia y no cabe en un
  tipo enumerado.
* Las mayorías sobre censos y municipios se cuentan con números naturales, como en `Nucleo`.
* Los plazos en meses (seis meses del art. 143.2, dos meses del art. 151.2.2.º) se guardan como
  `Plazo` y se comprueban con un dato booleano: su duración en días depende del calendario.
* El art. 146 se modela como «tramitación como ley»; el carácter orgánico del Estatuto viene del
  art. 81.2, que no se modela aquí.
-/

namespace LeyEspanola.CE.TituloVIII

open LeyEspanola

/-! ## Utilidades de listas

Para que las comprobaciones con `decide` no dependan de instancias de `BEq`. -/

/-- ¿Aparece `x` en la lista `l`? -/
def estaEn [DecidableEq α] (x : α) (l : List α) : Bool :=
  l.any (fun y => decide (x = y))

/-- ¿Aparecen todos los elementos de `todos` en `hay`? -/
def contieneATodos [DecidableEq α] (hay todos : List α) : Bool :=
  todos.all (fun x => estaEn x hay)

/-! ## La planta territorial (arts. 137-142) -/

/-- Entidades en que el Estado se organiza territorialmente. -/
inductive EntidadTerritorial where
  /-- Art. 140. -/
  | municipio
  /-- Art. 141. -/
  | provincia
  /-- Las que se constituyan al amparo del Capítulo III. -/
  | comunidadAutonoma
  deriving Repr, DecidableEq

/-- [CE 137] Todas las entidades territoriales gozan de autonomía para la gestión de sus
respectivos intereses. -/
def gozaDeAutonomia : EntidadTerritorial → Prop := fun _ => True

instance : DecidablePred gozaDeAutonomia := fun _ => inferInstanceAs (Decidable True)

example : gozaDeAutonomia .municipio := by decide
example : gozaDeAutonomia .comunidadAutonoma := by decide

/-- Ninguna de las tres entidades de la planta territorial carece de autonomía: el art. 137 no
distingue entre ellas. -/
theorem todas_las_entidades_gozan_de_autonomia (e : EntidadTerritorial) : gozaDeAutonomia e := by
  cases e <;> exact trivial

/-! ### Diferencias entre Estatutos (art. 138.2) -/

/-- Una diferencia de trato entre los Estatutos de dos Comunidades. -/
structure DiferenciaEntreEstatutos where
  /-- ¿La diferencia supone un privilegio económico? -/
  privilegioEconomico : Bool
  /-- ¿La diferencia supone un privilegio social? -/
  privilegioSocial : Bool
  deriving Repr

/-- [CE 138.2] Las diferencias entre Estatutos no pueden implicar, en ningún caso, privilegios
económicos o sociales. -/
def DiferenciaEntreEstatutos.Admisible (d : DiferenciaEntreEstatutos) : Prop :=
  d.privilegioEconomico = false ∧ d.privilegioSocial = false

instance (d : DiferenciaEntreEstatutos) : Decidable d.Admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

example : (⟨false, false⟩ : DiferenciaEntreEstatutos).Admisible := by decide
example : ¬ (⟨true, false⟩ : DiferenciaEntreEstatutos).Admisible := by decide
example : ¬ (⟨false, true⟩ : DiferenciaEntreEstatutos).Admisible := by decide

/-- Una diferencia entre Estatutos que otorgue un privilegio, del tipo que sea, no es admisible:
el art. 138.2 no distingue entre privilegios económicos y sociales a la hora de prohibirlos. -/
theorem ningun_privilegio_es_admisible (d : DiferenciaEntreEstatutos)
    (h : d.privilegioEconomico = true ∨ d.privilegioSocial = true) : ¬ d.Admisible := by
  rcases h with h | h <;> simp [DiferenciaEntreEstatutos.Admisible, h]

/-! ### Igualdad de derechos y libre circulación (art. 139) -/

/-- Ámbito territorial de un derecho o de una obligación de los españoles. -/
inductive AmbitoTerritorial where
  | todoElEstado
  | parteDelTerritorio
  deriving Repr, DecidableEq

/-- [CE 139.1] Todos los españoles tienen los mismos derechos y obligaciones en cualquier parte del
territorio del Estado: un derecho limitado a una parte del territorio no es conforme. -/
def ConformeAl139_1 : AmbitoTerritorial → Prop
  | .todoElEstado => True
  | .parteDelTerritorio => False

instance : DecidablePred ConformeAl139_1 := fun a => by
  cases a <;> simp only [ConformeAl139_1] <;> infer_instance

example : ConformeAl139_1 .todoElEstado := by decide
example : ¬ ConformeAl139_1 .parteDelTerritorio := by decide

/-- Un derecho que solo se reconoce en una Comunidad no cumple el art. 139.1. -/
theorem un_derecho_territorial_no_es_conforme :
    ¬ ConformeAl139_1 .parteDelTerritorio := by decide

/-- Una medida de una autoridad que afecta a la circulación de personas o bienes. -/
structure MedidaDeCirculacion where
  /-- ¿Obstaculiza la libertad de circulación y establecimiento de las personas? -/
  obstaculizaPersonas : Bool
  /-- ¿Obstaculiza la libre circulación de bienes? -/
  obstaculizaBienes : Bool
  /-- ¿La medida obra de forma directa? Si no, obra indirectamente. -/
  directa : Bool := true
  deriving Repr

/-- [CE 139.2] Ninguna autoridad puede adoptar medidas que, directa o indirectamente, obstaculicen
la libertad de circulación y establecimiento de las personas ni la libre circulación de bienes. -/
def MedidaDeCirculacion.Prohibida (m : MedidaDeCirculacion) : Prop :=
  m.obstaculizaPersonas = true ∨ m.obstaculizaBienes = true

instance (m : MedidaDeCirculacion) : Decidable m.Prohibida :=
  inferInstanceAs (Decidable (_ ∨ _))

example : ({ obstaculizaPersonas := true, obstaculizaBienes := false } :
    MedidaDeCirculacion).Prohibida := by decide
example : ¬ ({ obstaculizaPersonas := false, obstaculizaBienes := false } :
    MedidaDeCirculacion).Prohibida := by decide

/-- El obstáculo indirecto está prohibido igual que el directo: el art. 139.2 alcanza a las dos
formas. -/
example : ({ obstaculizaPersonas := false, obstaculizaBienes := true, directa := false } :
    MedidaDeCirculacion).Prohibida := by decide

/-- Que la medida sea directa o indirecta no cambia su calificación: la prohibición solo mira al
obstáculo. -/
theorem prohibicion_igual_para_directas_e_indirectas (m : MedidaDeCirculacion) :
    ({ m with directa := true } : MedidaDeCirculacion).Prohibida ↔
      ({ m with directa := false } : MedidaDeCirculacion).Prohibida := by
  simp [MedidaDeCirculacion.Prohibida]

/-! ### Municipio (art. 140) -/

/-- Quién elige a los miembros del Ayuntamiento. -/
inductive ElectorMunicipal where
  /-- Los vecinos del municipio, por sufragio universal, igual, libre, directo y secreto. -/
  | vecinos
  /-- Los Concejales ya elegidos. -/
  | concejales
  /-- Cualquier otra autoridad. -/
  | otraAutoridad
  deriving Repr, DecidableEq

/-- [CE 140] Los Concejales son elegidos por los vecinos del municipio. -/
def puedeElegirConcejales : ElectorMunicipal → Prop
  | .vecinos => True
  | _ => False

instance : DecidablePred puedeElegirConcejales := fun e => by
  cases e <;> simp only [puedeElegirConcejales] <;> infer_instance

/-- [CE 140] Los Alcaldes son elegidos por los Concejales o por los vecinos. -/
def puedeElegirAlcalde : ElectorMunicipal → Prop
  | .vecinos => True
  | .concejales => True
  | .otraAutoridad => False

instance : DecidablePred puedeElegirAlcalde := fun e => by
  cases e <;> simp only [puedeElegirAlcalde] <;> infer_instance

example : puedeElegirConcejales .vecinos := by decide
example : ¬ puedeElegirConcejales .concejales := by decide
example : puedeElegirAlcalde .concejales := by decide
example : ¬ puedeElegirAlcalde .otraAutoridad := by decide

/-- El Alcalde puede elegirse de dos maneras (por los Concejales o por los vecinos) pero el
Concejal solo de una: por los vecinos. -/
theorem el_alcalde_tiene_dos_vias_y_el_concejal_una (e : ElectorMunicipal)
    (h : puedeElegirConcejales e) : puedeElegirAlcalde e := by
  cases e <;> simp_all [puedeElegirConcejales, puedeElegirAlcalde]

/-- Un Alcalde designado por una autoridad distinta de los Concejales o los vecinos no es
conforme con el art. 140. -/
theorem el_alcalde_no_lo_designa_otra_autoridad :
    ¬ puedeElegirAlcalde .otraAutoridad := by decide

/-! ### Provincia (art. 141) -/

/-- [CE 141.1] Cualquier alteración de los límites provinciales requiere ley orgánica de las Cortes
Generales. -/
def PuedeAlterarLimitesProvinciales (norma : TipoNorma) (organo : Organo) : Prop :=
  norma = .leyOrganica ∧ organo = .cortesGenerales

instance (norma : TipoNorma) (organo : Organo) :
    Decidable (PuedeAlterarLimitesProvinciales norma organo) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : PuedeAlterarLimitesProvinciales .leyOrganica .cortesGenerales := by decide
example : ¬ PuedeAlterarLimitesProvinciales .leyOrdinaria .cortesGenerales := by decide
example : ¬ PuedeAlterarLimitesProvinciales .leyOrganica .gobierno := by decide

/-- Ni una ley ordinaria ni un reglamento alteran los límites de una provincia, aunque los apruebe
el Gobierno. -/
theorem los_limites_provinciales_solo_por_ley_organica (norma : TipoNorma) (organo : Organo)
    (h : norma ≠ .leyOrganica) : ¬ PuedeAlterarLimitesProvinciales norma organo := by
  simp [PuedeAlterarLimitesProvinciales, h]

/-- Órgano que gobierna y administra una provincia. -/
structure GobiernoProvincial where
  /-- ¿Es una Diputación u otra Corporación de carácter representativo? -/
  esCorporacionRepresentativa : Bool
  deriving Repr

/-- [CE 141.2] El gobierno y la administración autónoma de las provincias están encomendados a
Diputaciones u otras Corporaciones de carácter representativo. -/
def GobiernoProvincial.Conforme (g : GobiernoProvincial) : Prop :=
  g.esCorporacionRepresentativa = true

instance (g : GobiernoProvincial) : Decidable g.Conforme :=
  inferInstanceAs (Decidable (_ = true))

example : (⟨true⟩ : GobiernoProvincial).Conforme := by decide
example : ¬ (⟨false⟩ : GobiernoProvincial).Conforme := by decide

/-- Un órgano que no sea Corporación representativa no puede gobernar la provincia. -/
theorem el_gobierno_provincial_es_representativo (g : GobiernoProvincial) (h : g.Conforme) :
    g.esCorporacionRepresentativa = true := h

/-- Una agrupación de municipios a efectos del art. 141.3. -/
structure AgrupacionDeMunicipios where
  /-- ¿Coincide con el ámbito de una provincia? -/
  coincideConLaProvincia : Bool
  deriving Repr

/-- [CE 141.3] Se pueden crear agrupaciones de municipios diferentes de la provincia: la provincia no
es la única agrupación posible. -/
def AgrupacionDeMunicipios.Admisible (a : AgrupacionDeMunicipios) : Prop :=
  a.coincideConLaProvincia = false

instance (a : AgrupacionDeMunicipios) : Decidable a.Admisible :=
  inferInstanceAs (Decidable (_ = false))

example : (⟨false⟩ : AgrupacionDeMunicipios).Admisible := by decide
example : ¬ (⟨true⟩ : AgrupacionDeMunicipios).Admisible := by decide

/-- La agrupación distinta de la provincia no es una alteración de sus límites: no necesita la ley
orgánica del art. 141.1.

Interpretación: el art. 141.3 no dice nada del régimen de creación; se lee como una habilitación
distinta de la alteración de límites del apartado 1. -/
theorem agrupar_municipios_no_es_alterar_limites :
    (⟨false⟩ : AgrupacionDeMunicipios).Admisible ∧
      ¬ PuedeAlterarLimitesProvinciales .leyOrdinaria .cortesGenerales := by decide

/-- Un territorio a efectos de la administración insular del art. 141.4. -/
structure TerritorioInsular where
  /-- ¿Es una isla de un archipiélago? -/
  esIsla : Bool
  /-- ¿Tiene administración propia en forma de Cabildo o Consejo? -/
  tieneAdministracionPropia : Bool
  deriving Repr

/-- [CE 141.4] En los archipiélagos, las islas tienen además su administración propia en forma de
Cabildos o Consejos. -/
def TerritorioInsular.Conforme (t : TerritorioInsular) : Prop :=
  t.esIsla = false ∨ t.tieneAdministracionPropia = true

instance (t : TerritorioInsular) : Decidable t.Conforme :=
  inferInstanceAs (Decidable (_ ∨ _))

example : (⟨true, true⟩ : TerritorioInsular).Conforme := by decide
example : ¬ (⟨true, false⟩ : TerritorioInsular).Conforme := by decide
example : (⟨false, false⟩ : TerritorioInsular).Conforme := by decide

/-- Toda isla de un archipiélago ha de tener administración propia: sin ella no es conforme. -/
theorem toda_isla_necesita_administracion_propia (t : TerritorioInsular)
    (h : t.esIsla = true) (h2 : t.tieneAdministracionPropia = false) : ¬ t.Conforme := by
  simp [TerritorioInsular.Conforme, h, h2]

/-! ### Haciendas locales (art. 142) -/

/-- Ingresos de una Hacienda local por su origen. -/
structure HaciendaLocal where
  /-- Ingresos por tributos propios. -/
  tributosPropios : Nat
  /-- Ingresos por participación en los tributos del Estado y de las Comunidades Autónomas. -/
  participacion : Nat
  /-- Ingresos totales. -/
  total : Nat
  deriving Repr

/-- [CE 142] Las Haciendas locales se nutren fundamentalmente de tributos propios y de participación
en los del Estado y de las Comunidades Autónomas.

Interpretación: «fundamentalmente» se lee como al menos la mitad de los ingresos. Queda fuera la
exigencia de que dispongan de «medios suficientes» (ver «No formalizado» del módulo). -/
def HaciendaLocal.NutridaFundamentalmente (h : HaciendaLocal) : Prop :=
  2 * (h.tributosPropios + h.participacion) ≥ h.total

instance (h : HaciendaLocal) : Decidable h.NutridaFundamentalmente :=
  inferInstanceAs (Decidable (_ ≥ _))

example : (⟨500, 100, 1000⟩ : HaciendaLocal).NutridaFundamentalmente := by decide
example : ¬ (⟨300, 100, 1000⟩ : HaciendaLocal).NutridaFundamentalmente := by decide

/-- Una Hacienda local que se financie mayoritariamente de otra cosa no cumple el art. 142. -/
theorem sin_tributos_ni_participacion_no_cumple (h : HaciendaLocal)
    (h1 : h.tributosPropios = 0) (h2 : h.participacion = 0) (h3 : 0 < h.total) :
    ¬ h.NutridaFundamentalmente := by
  simp [HaciendaLocal.NutridaFundamentalmente, h1, h2]
  omega

/-! ## El acceso a la autonomía (arts. 143-146) -/

/-- Un territorio que pretende constituirse en Comunidad Autónoma. -/
structure TerritorioAutonomico where
  /-- ¿Son provincias limítrofes con características históricas, culturales y económicas comunes? -/
  provinciasLimitrofesConCaracteristicasComunes : Bool
  /-- ¿Es un territorio insular? -/
  insular : Bool
  /-- ¿Es una provincia con entidad regional histórica? -/
  entidadRegionalHistorica : Bool
  deriving Repr

/-- [CE 143.1] Pueden acceder al autogobierno las provincias limítrofes con características
históricas, culturales y económicas comunes, los territorios insulares y las provincias con entidad
regional histórica. -/
def TerritorioAutonomico.PuedeAcceder (t : TerritorioAutonomico) : Prop :=
  t.provinciasLimitrofesConCaracteristicasComunes = true ∨ t.insular = true ∨
    t.entidadRegionalHistorica = true

instance (t : TerritorioAutonomico) : Decidable t.PuedeAcceder :=
  inferInstanceAs (Decidable (_ ∨ _ ∨ _))

example : (⟨true, false, false⟩ : TerritorioAutonomico).PuedeAcceder := by decide
example : (⟨false, true, false⟩ : TerritorioAutonomico).PuedeAcceder := by decide
example : ¬ (⟨false, false, false⟩ : TerritorioAutonomico).PuedeAcceder := by decide

/-- Un territorio que no sea insular, no tenga entidad regional histórica y no agrupe provincias con
características comunes no puede acceder por la vía del art. 143.1. -/
theorem sin_caracteristicas_comunes_no_hay_acceso_143 (t : TerritorioAutonomico)
    (h1 : t.provinciasLimitrofesConCaracteristicasComunes = false) (h2 : t.insular = false)
    (h3 : t.entidadRegionalHistorica = false) : ¬ t.PuedeAcceder := by
  simp [TerritorioAutonomico.PuedeAcceder, h1, h2, h3]

/-- Datos de una provincia o isla a efectos de la iniciativa del art. 143.2. -/
structure Provincia143 where
  /-- Municipios de la provincia o isla. -/
  municipios : Nat
  /-- Municipios cuyos ayuntamientos han acordado la iniciativa. -/
  municipiosQueAcuerdan : Nat
  /-- Población de esos municipios. -/
  censoQueAcuerda : Nat
  /-- Censo electoral de la provincia o isla. -/
  censoElectoral : Nat
  deriving Repr

/-- [CE 143.2] Se necesitan las dos terceras partes de los municipios. -/
def Provincia143.DosTercios (p : Provincia143) : Prop :=
  3 * p.municipiosQueAcuerdan ≥ 2 * p.municipios

instance (p : Provincia143) : Decidable p.DosTercios := inferInstanceAs (Decidable (_ ≥ _))

/-- [CE 143.2] Esos municipios deben representar, al menos, la mayoría del censo electoral. -/
def Provincia143.MayoriaDelCenso (p : Provincia143) : Prop :=
  2 * p.censoQueAcuerda > p.censoElectoral

instance (p : Provincia143) : Decidable p.MayoriaDelCenso := inferInstanceAs (Decidable (_ > _))

/-- [CE 143.2] Plazo de seis meses desde el primer acuerdo de una Corporación local. -/
def plazoSeisMeses : Plazo := .meses 6

/-- Iniciativa del proceso autonómico por la vía del art. 143.2. -/
structure Iniciativa143 where
  /-- Diputaciones (u órganos interinsulares) interesadas. -/
  diputacionesInteresadas : Nat
  /-- De ellas, las que han acordado la iniciativa: el art. 143.2 la atribuye a todas. -/
  diputacionesQueAcuerdan : Nat
  /-- Provincias o islas afectadas. -/
  provincias : List Provincia143
  /-- ¿Se cumplieron los requisitos dentro de los seis meses siguientes al primer acuerdo? -/
  enPlazoDeSeisMeses : Bool
  deriving Repr

/-- [CE 143.2] La iniciativa corresponde a todas las Diputaciones interesadas (o al órgano
interinsular correspondiente). -/
def Iniciativa143.TodasLasDiputaciones (i : Iniciativa143) : Prop :=
  i.diputacionesQueAcuerdan = i.diputacionesInteresadas

instance (i : Iniciativa143) : Decidable i.TodasLasDiputaciones := by
  unfold Iniciativa143.TodasLasDiputaciones
  infer_instance

/-- [CE 143.2] En cada provincia o isla hacen falta las dos terceras partes de los municipios y que
representen la mayoría del censo electoral. -/
def Iniciativa143.ProvinciasConformes (i : Iniciativa143) : Bool :=
  i.provincias.all (fun p => decide (p.DosTercios ∧ p.MayoriaDelCenso))

/-- [CE 143.2] La iniciativa es válida si la acuerdan todas las Diputaciones interesadas y, en cada
provincia o isla, las dos terceras partes de los municipios que representen al menos la mayoría del
censo electoral, todo ello dentro del plazo de seis meses. -/
def Iniciativa143.Valida (i : Iniciativa143) : Prop :=
  i.TodasLasDiputaciones ∧ i.enPlazoDeSeisMeses = true ∧ i.ProvinciasConformes = true

instance (i : Iniciativa143) : Decidable i.Valida := by
  unfold Iniciativa143.Valida
  infer_instance

/-- Una provincia en la que sobran los municipios y el censo. -/
def provinciaDePrueba (municipiosQueAcuerdan censoQueAcuerda : Nat) : Provincia143 :=
  { municipios := 100
    municipiosQueAcuerdan := municipiosQueAcuerdan
    censoQueAcuerda := censoQueAcuerda
    censoElectoral := 1000 }

example : Iniciativa143.Valida
    { diputacionesInteresadas := 1
      diputacionesQueAcuerdan := 1
      provincias := [provinciaDePrueba 67 501]
      enPlazoDeSeisMeses := true } := by
  decide

example : ¬ Iniciativa143.Valida
    { diputacionesInteresadas := 1
      diputacionesQueAcuerdan := 1
      provincias := [provinciaDePrueba 66 900]
      enPlazoDeSeisMeses := true } := by
  decide

example : ¬ Iniciativa143.Valida
    { diputacionesInteresadas := 1
      diputacionesQueAcuerdan := 1
      provincias := [provinciaDePrueba 90 500]
      enPlazoDeSeisMeses := true } := by
  decide

example : ¬ Iniciativa143.Valida
    { diputacionesInteresadas := 1
      diputacionesQueAcuerdan := 1
      provincias := [provinciaDePrueba 90 900]
      enPlazoDeSeisMeses := false } := by
  decide

example : ¬ Iniciativa143.Valida
    { diputacionesInteresadas := 3
      diputacionesQueAcuerdan := 2
      provincias := [provinciaDePrueba 90 900]
      enPlazoDeSeisMeses := true } := by
  decide

/-- Sin el acuerdo de todas las Diputaciones interesadas no hay iniciativa válida, aunque los
municipios cumplan sobradamente. -/
theorem faltando_una_diputacion_no_hay_iniciativa (i : Iniciativa143)
    (h : i.diputacionesQueAcuerdan < i.diputacionesInteresadas) : ¬ i.Valida := by
  simp [Iniciativa143.Valida, Iniciativa143.TodasLasDiputaciones]
  omega

/-- Fuera del plazo de seis meses la iniciativa no vale aunque se hayan alcanzado los umbrales. -/
theorem fuera_de_plazo_no_hay_iniciativa (i : Iniciativa143)
    (h : i.enPlazoDeSeisMeses = false) : ¬ i.Valida := by
  simp [Iniciativa143.Valida, h]

/-- [CE 143.3] [CE 148.2] [CE DT4.2] El plazo de cinco años de estos preceptos es el mismo. -/
def plazoCincoAnios : Plazo := .anios 5

/-- Los cinco años del plazo, para poder compararlos con `decide`. -/
def aniosDelPlazo : Nat := 5

theorem los_cinco_anios_son_el_plazo : plazoCincoAnios = .anios aniosDelPlazo := rfl

/-- Han transcurrido los cinco años. -/
def CincoAniosCumplidos (anios : Nat) : Prop := anios ≥ aniosDelPlazo

instance (anios : Nat) : Decidable (CincoAniosCumplidos anios) :=
  inferInstanceAs (Decidable (_ ≥ _))

/-- [CE 143.3] La iniciativa que no prospera solamente puede reiterarse pasados cinco años.

Interpretación: el plazo se cuenta en años completos desde la iniciativa fallida y queda transcurrido
al cumplirse el quinto. -/
def PuedeReiterarse (aniosDesdeLaIniciativaFallida : Nat) : Prop :=
  CincoAniosCumplidos aniosDesdeLaIniciativaFallida

instance (anios : Nat) : Decidable (PuedeReiterarse anios) :=
  inferInstanceAs (Decidable (CincoAniosCumplidos anios))

example : PuedeReiterarse 5 := by decide
example : PuedeReiterarse 6 := by decide
example : ¬ PuedeReiterarse 4 := by decide

/-- La iniciativa fallida no se puede reiterar en los cinco años siguientes. -/
theorem no_se_reitera_antes_de_cinco_anios (anios : Nat) (h : anios < 5) :
    ¬ PuedeReiterarse anios := by
  simp [PuedeReiterarse, CincoAniosCumplidos, aniosDelPlazo]
  omega

/-- [CE 144] Supuestos en que las Cortes Generales pueden intervenir por motivos de interés
nacional. -/
inductive Supuesto144 where
  /-- Letra a). -/
  | comunidadUniprovincialSinCondicionesDel1431
  /-- Letra b). -/
  | territorioFueraDeLaOrganizacionProvincial
  /-- Letra c). -/
  | sustituirLaIniciativaLocal
  deriving Repr, DecidableEq

/-- [CE 144] En los tres supuestos la intervención es de las Cortes Generales y mediante ley
orgánica. -/
def NormaDel144 : Supuesto144 → TipoNorma := fun _ => .leyOrganica

/-- [CE 144] En los tres supuestos la intervención corresponde a las Cortes Generales. -/
def OrganoDel144 : Supuesto144 → Organo := fun _ => .cortesGenerales

example : NormaDel144 .sustituirLaIniciativaLocal = .leyOrganica := by decide
example : OrganoDel144 .territorioFueraDeLaOrganizacionProvincial = .cortesGenerales := by decide

/-- Comunidad cuyo ámbito no supera el de una provincia y que no reúne las condiciones del
art. 143.1. -/
structure ComunidadUniprovincial where
  /-- ¿Su ámbito territorial supera el de una provincia? -/
  superaUnaProvincia : Bool
  /-- ¿Reúne las condiciones del art. 143.1? -/
  reuneLasCondicionesDel1431 : Bool
  deriving Repr

/-- [CE 144.a] El supuesto a) es el de una comunidad cuyo ámbito no supera el de una provincia y que
no reúne las condiciones del art. 143.1. -/
def ComunidadUniprovincial.EsSupuestoA (c : ComunidadUniprovincial) : Prop :=
  c.superaUnaProvincia = false ∧ c.reuneLasCondicionesDel1431 = false

instance (c : ComunidadUniprovincial) : Decidable c.EsSupuestoA :=
  inferInstanceAs (Decidable (_ ∧ _))

example : (⟨false, false⟩ : ComunidadUniprovincial).EsSupuestoA := by decide
example : ¬ (⟨true, false⟩ : ComunidadUniprovincial).EsSupuestoA := by decide
example : ¬ (⟨false, true⟩ : ComunidadUniprovincial).EsSupuestoA := by decide

/-- Una Comunidad que reúne las condiciones del art. 143.1 no necesita el acuerdo del art. 144.a. -/
theorem quien_cumple_el_143_1_no_necesita_el_144_a (c : ComunidadUniprovincial)
    (h : c.reuneLasCondicionesDel1431 = true) : ¬ c.EsSupuestoA := by
  simp [ComunidadUniprovincial.EsSupuestoA, h]

/-- [CE 144.c] Con la sustitución de la iniciativa local por ley orgánica no hace falta la
iniciativa de las Corporaciones locales del art. 143.2. -/
def SustituyeLaIniciativaLocal (leyOrganicaPorInteresNacional : Bool) : Prop :=
  leyOrganicaPorInteresNacional = true

instance (b : Bool) : Decidable (SustituyeLaIniciativaLocal b) :=
  inferInstanceAs (Decidable (b = true))

example : SustituyeLaIniciativaLocal true := by decide
example : ¬ SustituyeLaIniciativaLocal false := by decide

/-- Acuerdo entre Comunidades Autónomas. -/
inductive AcuerdoInterautonomico where
  /-- Convenio para la gestión y prestación de servicios propios. -/
  | convenio
  /-- Acuerdo de cooperación. -/
  | acuerdoDeCooperacion
  deriving Repr, DecidableEq

/-- Un convenio o acuerdo de cooperación entre Comunidades. -/
structure Convenio where
  tipo : AcuerdoInterautonomico
  /-- ¿Los Estatutos han previsto los supuestos, requisitos y términos del convenio? -/
  previstoEnEstatuto : Bool
  deriving Repr

/-- [CE 145.2] Los convenios previstos en los Estatutos no necesitan autorización de las Cortes; en
los demás supuestos, los acuerdos de cooperación necesitan la autorización de las Cortes Generales.

Interpretación: «en los demás supuestos» se lee como los no previstos en los Estatutos, de modo que
también un convenio no previsto necesita autorización. -/
def Convenio.NecesitaAutorizacionDeLasCortes (c : Convenio) : Prop :=
  ¬ (c.tipo = .convenio ∧ c.previstoEnEstatuto = true)

instance (c : Convenio) : Decidable c.NecesitaAutorizacionDeLasCortes :=
  inferInstanceAs (Decidable (¬ (_ ∧ _)))

example : ¬ (⟨.convenio, true⟩ : Convenio).NecesitaAutorizacionDeLasCortes := by decide
example : (⟨.convenio, false⟩ : Convenio).NecesitaAutorizacionDeLasCortes := by decide
example : (⟨.acuerdoDeCooperacion, true⟩ : Convenio).NecesitaAutorizacionDeLasCortes := by decide

/-- Todo acuerdo de cooperación necesita autorización de las Cortes, aunque los Estatutos lo hayan
previsto: la previsión estatutaria solo exonera a los convenios. -/
theorem el_acuerdo_de_cooperacion_siempre_necesita_autorizacion (previsto : Bool) :
    (⟨.acuerdoDeCooperacion, previsto⟩ : Convenio).NecesitaAutorizacionDeLasCortes := by
  simp [Convenio.NecesitaAutorizacionDeLasCortes]

/-- Organización territorial que podría admitir o no una federación de Comunidades. -/
structure OrganizacionTerritorial where
  /-- ¿Las Comunidades se agrupan en una federación? -/
  federacionDeComunidades : Bool
  deriving Repr

/-- [CE 145.1] En ningún caso se admitirá la federación de Comunidades Autónomas. -/
def OrganizacionTerritorial.Admisible (o : OrganizacionTerritorial) : Prop :=
  o.federacionDeComunidades = false

instance (o : OrganizacionTerritorial) : Decidable o.Admisible :=
  inferInstanceAs (Decidable (_ = false))

example : (⟨false⟩ : OrganizacionTerritorial).Admisible := by decide
example : ¬ (⟨true⟩ : OrganizacionTerritorial).Admisible := by decide

/-- La federación de Comunidades no se admite en ningún caso: ni por unanimidad de las Comunidades
ni por ley orgánica. -/
theorem la_federacion_no_se_admite_nunca : ¬ (⟨true⟩ : OrganizacionTerritorial).Admisible := by
  decide

/-! ### La asamblea del art. 146 -/

/-- Composición de la asamblea que elabora el proyecto de Estatuto. -/
structure AsambleaDelEstatuto where
  /-- Miembros de la Diputación u órgano interinsular de las provincias afectadas. -/
  miembrosDeLasDiputaciones : Nat
  /-- Diputados y Senadores elegidos en esas provincias. -/
  diputadosYSenadores : Nat
  /-- Miembros que no proceden de ninguna de esas dos representaciones. -/
  ajenos : Nat
  deriving Repr

/-- [CE 146] La asamblea se compone de los miembros de la Diputación u órgano interinsular de las
provincias afectadas y de los Diputados y Senadores elegidos en ellas; no admite otros miembros. -/
def AsambleaDelEstatuto.BienCompuesta (a : AsambleaDelEstatuto) : Prop :=
  a.ajenos = 0 ∧ 0 < a.miembrosDeLasDiputaciones ∧ 0 < a.diputadosYSenadores

instance (a : AsambleaDelEstatuto) : Decidable a.BienCompuesta :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : (⟨10, 20, 0⟩ : AsambleaDelEstatuto).BienCompuesta := by decide
example : ¬ (⟨10, 20, 3⟩ : AsambleaDelEstatuto).BienCompuesta := by decide
example : ¬ (⟨10, 0, 0⟩ : AsambleaDelEstatuto).BienCompuesta := by decide

/-- Una asamblea con miembros ajenos a las Diputaciones y a los Diputados y Senadores electos no
sirve para elaborar el proyecto de Estatuto. -/
theorem la_asamblea_no_admite_ajenos (a : AsambleaDelEstatuto) (h : a.ajenos ≠ 0) :
    ¬ a.BienCompuesta := by
  simp [AsambleaDelEstatuto.BienCompuesta, h]

/-- [CE 146] El proyecto de Estatuto elaborado por la asamblea se eleva a las Cortes Generales para
su tramitación como ley.

Interpretación: el art. 146 habla de «tramitación como ley»; el carácter orgánico del Estatuto viene
del art. 81.2, que no se modela en este título.
-- ENLACE: CE art. 81 (TituloIII.Leyes) -/
def TramitacionDelProyecto : TipoNorma := .leyOrdinaria

/-! ## Los Estatutos (art. 147) -/

/-- [CE 147.1] Dentro de los términos de la Constitución, el Estatuto es la norma institucional
básica de cada Comunidad y parte integrante del ordenamiento jurídico del Estado. -/
def EsNormaInstitucionalBasica (t : TipoNorma) : Prop := t = .estatutoAutonomia

instance : DecidablePred EsNormaInstitucionalBasica :=
  fun t => inferInstanceAs (Decidable (t = .estatutoAutonomia))

example : EsNormaInstitucionalBasica .estatutoAutonomia := by decide
example : ¬ EsNormaInstitucionalBasica .leyAutonomica := by decide

/-- El Estatuto no es la norma suprema: se dicta «dentro de los términos de la presente
Constitución». -/
theorem el_estatuto_no_es_la_constitucion (t : TipoNorma) (h : EsNormaInstitucionalBasica t) :
    t ≠ .constitucion := by
  rintro rfl
  simp [EsNormaInstitucionalBasica] at h

/-- Una ley autonómica no puede ser la norma institucional básica de la Comunidad. -/
theorem la_ley_autonomica_no_es_norma_basica : ¬ EsNormaInstitucionalBasica .leyAutonomica := by
  decide

/-- Extremos que el Estatuto debe contener. -/
inductive ContenidoEstatuto where
  /-- [CE 147.2.a] Denominación de la Comunidad que mejor corresponda a su identidad histórica. -/
  | denominacion
  /-- [CE 147.2.b] Delimitación de su territorio. -/
  | delimitacionDelTerritorio
  /-- [CE 147.2.c] Denominación, organización y sede de las instituciones autónomas propias. -/
  | institucionesPropias
  /-- [CE 147.2.d] Competencias asumidas y bases para el traspaso de los servicios. -/
  | competenciasYTraspaso
  deriving Repr, DecidableEq

/-- Contenido mínimo del art. 147.2. -/
def contenidoMinimo : List ContenidoEstatuto :=
  [.denominacion, .delimitacionDelTerritorio, .institucionesPropias, .competenciasYTraspaso]

/-- [CE 147.2] Un Estatuto cumple el contenido mínimo si recoge los cuatro extremos: denominación,
territorio, instituciones propias y competencias con las bases del traspaso. -/
def ContieneElMinimo (contenido : List ContenidoEstatuto) : Prop :=
  contieneATodos contenido contenidoMinimo = true

instance (contenido : List ContenidoEstatuto) : Decidable (ContieneElMinimo contenido) :=
  inferInstanceAs (Decidable (_ = true))

example : ContieneElMinimo contenidoMinimo := by decide
example : ¬ ContieneElMinimo [.denominacion, .delimitacionDelTerritorio, .institucionesPropias] := by
  decide
example : ¬ ContieneElMinimo [.denominacion, .institucionesPropias, .competenciasYTraspaso] := by
  decide

/-- Un Estatuto que no delimite el territorio no cumple el art. 147.2, aunque tenga los otros tres
extremos. -/
theorem estatuto_sin_territorio :
    ¬ ContieneElMinimo [.denominacion, .institucionesPropias, .competenciasYTraspaso] := by
  decide

/-- [CE 147.2] Contenido mínimo exigido: cuatro extremos. -/
theorem el_contenido_minimo_tiene_cuatro_extremos : contenidoMinimo.length = 4 := rfl

/-- Una reforma de Estatuto. -/
structure ReformaEstatuto where
  /-- ¿Se sigue el procedimiento establecido en el propio Estatuto? -/
  porElProcedimientoDelEstatuto : Bool
  /-- ¿La aprueban las Cortes Generales? -/
  aprobadaPorLasCortes : Bool
  /-- Norma con que se aprueba. -/
  norma : TipoNorma
  deriving Repr

/-- [CE 147.3] La reforma se ajusta al procedimiento del propio Estatuto y requiere, en todo caso,
la aprobación de las Cortes Generales mediante ley orgánica. -/
def ReformaEstatuto.Valida (r : ReformaEstatuto) : Prop :=
  r.porElProcedimientoDelEstatuto = true ∧ r.aprobadaPorLasCortes = true ∧
    r.norma = .leyOrganica

instance (r : ReformaEstatuto) : Decidable r.Valida := by
  unfold ReformaEstatuto.Valida
  infer_instance

example : (⟨true, true, .leyOrganica⟩ : ReformaEstatuto).Valida := by decide
example : ¬ (⟨false, true, .leyOrganica⟩ : ReformaEstatuto).Valida := by decide
example : ¬ (⟨true, false, .leyOrganica⟩ : ReformaEstatuto).Valida := by decide
example : ¬ (⟨true, true, .leyOrdinaria⟩ : ReformaEstatuto).Valida := by decide

/-- Sin acuerdo de las Cortes Generales no hay reforma de Estatuto, aunque la Comunidad siga su
propio procedimiento. -/
theorem sin_las_cortes_no_hay_reforma (r : ReformaEstatuto)
    (h : r.aprobadaPorLasCortes = false) : ¬ r.Valida := by
  simp [ReformaEstatuto.Valida, h]

/-- La Comunidad no puede reformar su Estatuto por sí sola: hace falta la ley orgánica de las
Cortes. -/
theorem la_comunidad_no_reforma_su_estatuto_sola (r : ReformaEstatuto)
    (h : r.norma = .leyAutonomica) : ¬ r.Valida := by
  simp [ReformaEstatuto.Valida, h]

/-! ## Las materias de los arts. 148.1 y 149.1 -/

/-- Materias en las que las Comunidades Autónomas pueden asumir competencias ([CE 148.1]). -/
inductive Materia148 where
  /-- [CE 148.1] 1.ª Organización de sus instituciones de autogobierno. -/
  | institucionesDeAutogobierno
  /-- 2.ª Alteraciones de los términos municipales y funciones del Estado sobre las Corporaciones
  locales cuya transferencia autorice la legislación de Régimen Local. -/
  | terminosMunicipales
  /-- 3.ª Ordenación del territorio, urbanismo y vivienda. -/
  | ordenacionDelTerritorio
  /-- 4.ª Obras públicas de interés de la Comunidad en su propio territorio. -/
  | obrasPublicas
  /-- 5.ª Ferrocarriles, carreteras y transportes cuyo itinerario se desarrolle íntegramente en el
  territorio de la Comunidad. -/
  | ferrocarrilesYCable
  /-- 6.ª Puertos de refugio, deportivos y los que no desarrollen actividades comerciales. -/
  | puertosDeportivos
  /-- 7.ª Agricultura y ganadería, de acuerdo con la ordenación general de la economía. -/
  | agriculturaYGanaderia
  /-- 8.ª Montes y aprovechamientos forestales. -/
  | montes
  /-- 9.ª Gestión en materia de protección del medio ambiente. -/
  | medioAmbiente
  /-- 10.ª Aprovechamientos hidráulicos, canales y regadíos de interés de la Comunidad; aguas
  minerales y termales. -/
  | aprovechamientosHidraulicos
  /-- 11.ª Pesca en aguas interiores, marisqueo, acuicultura, caza y pesca fluvial. -/
  | pescaYCaza
  /-- 12.ª Ferias interiores. -/
  | feriasInteriores
  /-- 13.ª Fomento del desarrollo económico dentro de la política económica nacional. -/
  | fomentoDelDesarrollo
  /-- 14.ª Artesanía. -/
  | artesania
  /-- 15.ª Museos, bibliotecas y conservatorios de música de interés para la Comunidad. -/
  | museosYBibliotecas
  /-- 16.ª Patrimonio monumental de interés de la Comunidad. -/
  | patrimonioMonumental
  /-- 17.ª Fomento de la cultura, de la investigación y de la enseñanza de la lengua propia. -/
  | fomentoDeLaCultura
  /-- 18.ª Promoción y ordenación del turismo en su ámbito territorial. -/
  | turismo
  /-- 19.ª Promoción del deporte y del ocio. -/
  | deporteYOcio
  /-- 20.ª Asistencia social. -/
  | asistenciaSocial
  /-- 21.ª Sanidad e higiene. -/
  | sanidadEHigiene
  /-- 22.ª Vigilancia y protección de sus edificios e instalaciones y coordinación de las policías
  locales en los términos de una ley orgánica. -/
  | vigilanciaDeEdificios
  deriving Repr, DecidableEq

/-- Las veintidós materias del art. 148.1, en el orden del precepto. -/
def materias148 : List Materia148 :=
  [.institucionesDeAutogobierno, .terminosMunicipales, .ordenacionDelTerritorio, .obrasPublicas,
    .ferrocarrilesYCable, .puertosDeportivos, .agriculturaYGanaderia, .montes, .medioAmbiente,
    .aprovechamientosHidraulicos, .pescaYCaza, .feriasInteriores, .fomentoDelDesarrollo, .artesania,
    .museosYBibliotecas, .patrimonioMonumental, .fomentoDeLaCultura, .turismo, .deporteYOcio,
    .asistenciaSocial, .sanidadEHigiene, .vigilanciaDeEdificios]

/-- [CE 148.1] La lista de materias asumibles tiene veintidós apartados. -/
theorem el_148_1_enumera_veintidos_materias : materias148.length = 22 := rfl

/-- [CE 148.1] El tipo no se deja ninguna materia del precepto. -/
theorem todas_las_materias_del_148_1_estan (m : Materia148) : estaEn m materias148 = true := by
  cases m <;> decide

/-- Materias sobre las que el Estado tiene competencia exclusiva ([CE 149.1]). -/
inductive Materia149 where
  /-- 1.ª Condiciones básicas de igualdad en el ejercicio de los derechos y deberes. -/
  | condicionesBasicasIgualdad
  /-- 2.ª Nacionalidad, inmigración, emigración, extranjería y asilo. -/
  | nacionalidadEInmigracion
  /-- 3.ª Relaciones internacionales. -/
  | relacionesInternacionales
  /-- 4.ª Defensa y Fuerzas Armadas. -/
  | defensa
  /-- 5.ª Administración de Justicia. -/
  | administracionDeJusticia
  /-- 6.ª Legislación mercantil, penal y penitenciaria; legislación procesal. -/
  | legislacionMercantilPenal
  /-- 7.ª Legislación laboral, sin perjuicio de su ejecución por las Comunidades. -/
  | legislacionLaboral
  /-- 8.ª Legislación civil, sin perjuicio de los derechos civiles forales o especiales. -/
  | legislacionCivil
  /-- 9.ª Propiedad intelectual e industrial. -/
  | propiedadIntelectualEIndustrial
  /-- 10.ª Régimen aduanero y arancelario; comercio exterior. -/
  | regimenAduanero
  /-- 11.ª Sistema monetario; bases de la ordenación de crédito, banca y seguros. -/
  | sistemaMonetario
  /-- 12.ª Pesas y medidas; determinación de la hora oficial. -/
  | pesasYMedidas
  /-- 13.ª Bases y coordinación de la planificación general de la actividad económica. -/
  | planificacionEconomica
  /-- 14.ª Hacienda general y Deuda del Estado. -/
  | haciendaGeneralYDeuda
  /-- 15.ª Fomento y coordinación general de la investigación científica y técnica. -/
  | investigacionCientifica
  /-- 16.ª Sanidad exterior; bases y coordinación general de la sanidad; productos
  farmacéuticos. -/
  | sanidadExterior
  /-- 17.ª Legislación básica y régimen económico de la Seguridad Social. -/
  | seguridadSocial
  /-- 18.ª Bases del régimen jurídico de las Administraciones públicas; procedimiento administrativo
  común; expropiación forzosa; contratos y responsabilidad de las Administraciones. -/
  | regimenJuridicoAdministraciones
  /-- 19.ª Pesca marítima, sin perjuicio de las competencias autonómicas en la ordenación del
  sector. -/
  | pescaMaritima
  /-- 20.ª Marina mercante, puertos y aeropuertos de interés general, espacio aéreo, meteorología y
  matrícula de aeronaves. -/
  | marinaMercante
  /-- 21.ª Ferrocarriles y transportes que transcurran por más de una Comunidad; régimen general de
  comunicaciones; tráfico; correos y telecomunicaciones. -/
  | ferrocarrilesYTransportes
  /-- 22.ª Recursos hidráulicos que discurran por más de una Comunidad; instalaciones eléctricas que
  afecten a otra Comunidad. -/
  | recursosHidraulicos
  /-- 23.ª Legislación básica sobre protección del medio ambiente y sobre montes y vías pecuarias. -/
  | medioAmbiente
  /-- 24.ª Obras públicas de interés general o que afecten a más de una Comunidad. -/
  | obrasPublicas
  /-- 25.ª Bases del régimen minero y energético. -/
  | regimenMineroYEnergia
  /-- 26.ª Régimen de producción, comercio, tenencia y uso de armas y explosivos. -/
  | armasYExplosivos
  /-- 27.ª Normas básicas del régimen de prensa, radio, televisión y medios de comunicación
  social. -/
  | mediosDeComunicacion
  /-- 28.ª Defensa del patrimonio cultural contra la exportación y la expoliación; museos, bibliotecas
  y archivos de titularidad estatal. -/
  | patrimonioCultural
  /-- 29.ª Seguridad pública, sin perjuicio de las policías autonómicas. -/
  | seguridadPublica
  /-- 30.ª Títulos académicos y profesionales y normas básicas de desarrollo del art. 27. -/
  | titulosAcademicos
  /-- 31.ª Estadística para fines estatales. -/
  | estadistica
  /-- 32.ª Autorización de consultas populares por vía de referéndum. -/
  | consultasPopulares
  deriving Repr, DecidableEq

/-- Las treinta y dos materias del art. 149.1, en el orden del precepto. -/
def materias149 : List Materia149 :=
  [.condicionesBasicasIgualdad, .nacionalidadEInmigracion, .relacionesInternacionales, .defensa,
    .administracionDeJusticia, .legislacionMercantilPenal, .legislacionLaboral, .legislacionCivil,
    .propiedadIntelectualEIndustrial, .regimenAduanero, .sistemaMonetario, .pesasYMedidas,
    .planificacionEconomica, .haciendaGeneralYDeuda, .investigacionCientifica, .sanidadExterior,
    .seguridadSocial, .regimenJuridicoAdministraciones, .pescaMaritima, .marinaMercante,
    .ferrocarrilesYTransportes, .recursosHidraulicos, .medioAmbiente, .obrasPublicas,
    .regimenMineroYEnergia, .armasYExplosivos, .mediosDeComunicacion, .patrimonioCultural,
    .seguridadPublica, .titulosAcademicos, .estadistica, .consultasPopulares]

/-- [CE 149.1] La lista de materias de competencia exclusiva del Estado tiene treinta y dos
apartados. -/
theorem el_149_1_enumera_treinta_y_dos_materias : materias149.length = 32 := rfl

/-- [CE 149.1] El tipo no se deja ninguna materia del precepto. -/
theorem todas_las_materias_del_149_1_estan (m : Materia149) : estaEn m materias149 = true := by
  cases m <;> decide

/-- Materias de los arts. 148.1 (22) y 149.1 (32), y las que no están en ninguna de las dos
listas. -/
inductive Materia where
  /-- Materia enumerada en el art. 148.1. -/
  | del148 (m : Materia148)
  /-- Materia enumerada en el art. 149.1. -/
  | del149 (m : Materia149)
  /-- Materia no enumerada en ninguna de las dos listas. -/
  | noEnumerada
  deriving Repr, DecidableEq

/-- [CE 149.1] ¿Atribuye la Constitución la materia expresamente al Estado? -/
def exclusivaDelEstado : Materia → Bool
  | .del149 _ => true
  | _ => false

/-- Titular de una competencia. -/
inductive Titularidad where
  | estado
  | comunidad
  deriving Repr, DecidableEq

/-- Situación de una materia: si el Estatuto de la Comunidad la ha asumido o no. -/
structure Reparto where
  materia : Materia
  /-- ¿La ha asumido el Estatuto de la Comunidad? -/
  asumida : Bool
  deriving Repr

/-- [CE 149.3] Las materias no atribuidas expresamente al Estado pueden corresponder a las
Comunidades en virtud de sus Estatutos; la competencia sobre las que no hayan asumido los Estatutos
corresponde al Estado. -/
def titular (r : Reparto) : Titularidad :=
  if exclusivaDelEstado r.materia then .estado
  else if r.asumida then .comunidad
  else .estado

/-- [CE 149.3] Es de la exclusiva competencia de la Comunidad la materia no atribuida al Estado que
su Estatuto ha asumido. -/
def exclusivaDeLaComunidad (r : Reparto) : Bool :=
  !exclusivaDelEstado r.materia && r.asumida

/-- [CE 149.3] En caso de conflicto prevalecen las normas del Estado, salvo en lo atribuido a la
exclusiva competencia de la Comunidad. -/
def prevaleceLaNormaEstatal (r : Reparto) : Bool :=
  !exclusivaDeLaComunidad r

/-- [CE 149.3] El Derecho estatal es supletorio del Derecho de las Comunidades en todo caso. -/
def derechoEstatalSupletorio (_ : Reparto) : Bool := true

example : titular { materia := .noEnumerada, asumida := true } = .comunidad := by decide
example : titular { materia := .noEnumerada, asumida := false } = .estado := by decide
example : titular { materia := .del149 .defensa, asumida := true } = .estado := by decide
example : titular { materia := .del148 .turismo, asumida := true } = .comunidad := by decide
example : titular { materia := .del148 .turismo, asumida := false } = .estado := by decide

/-- [CE 149.3] La cláusula residual atribuye al Estado una materia que ningún Estatuto ha asumido. -/
theorem la_clausula_residual_atribuye_al_estado (r : Reparto)
    (he : exclusivaDelEstado r.materia = false) (ha : r.asumida = false) :
    titular r = .estado := by
  simp [titular, he, ha]

/-- [CE 149.1] Una materia del art. 149.1 es del Estado aunque el Estatuto pretenda asumirla. -/
theorem las_materias_del_149_1_son_del_estado (m : Materia149) (asumida : Bool) :
    titular { materia := .del149 m, asumida := asumida } = .estado := by
  simp [titular, exclusivaDelEstado]

/-- [CE 149.3] Una materia no enumerada que el Estatuto asume corresponde a la Comunidad, y su
competencia es exclusiva. -/
theorem la_materia_asumida_es_de_la_comunidad (m : Materia) (he : exclusivaDelEstado m = false) :
    exclusivaDeLaComunidad { materia := m, asumida := true } = true := by
  simp [exclusivaDeLaComunidad, he]

/-- [CE 149.3] En las materias de exclusiva competencia autonómica no prevalece la norma estatal. -/
theorem en_materia_exclusiva_autonomica_no_prevalece (r : Reparto)
    (h : exclusivaDeLaComunidad r = true) : prevaleceLaNormaEstatal r = false := by
  simp [prevaleceLaNormaEstatal, h]

/-- [CE 149.3] El Derecho estatal es supletorio del autonómico también en las materias de exclusiva
competencia de la Comunidad: la supletoriedad no admite excepciones. -/
theorem el_derecho_estatal_es_siempre_supletorio (r : Reparto) :
    derechoEstatalSupletorio r = true := rfl

/-- [CE 148.2] Una ampliación de competencias al amparo del art. 148.2. -/
structure Ampliacion where
  /-- Años transcurridos desde el Estatuto. -/
  aniosDesdeElEstatuto : Nat
  /-- ¿Se hace mediante la reforma del Estatuto? -/
  porReformaDelEstatuto : Bool
  /-- ¿Se mantiene dentro del marco del art. 149? -/
  dentroDelMarcoDel149 : Bool
  deriving Repr

/-- [CE 148.2] Transcurridos cinco años, y mediante la reforma de sus Estatutos, las Comunidades
pueden ampliar sucesivamente sus competencias dentro del marco del art. 149. -/
def Ampliacion.Procede (a : Ampliacion) : Prop :=
  CincoAniosCumplidos a.aniosDesdeElEstatuto ∧ a.porReformaDelEstatuto = true ∧
    a.dentroDelMarcoDel149 = true

instance (a : Ampliacion) : Decidable a.Procede := by
  unfold Ampliacion.Procede
  infer_instance

example : (⟨5, true, true⟩ : Ampliacion).Procede := by decide
example : ¬ (⟨4, true, true⟩ : Ampliacion).Procede := by decide
example : ¬ (⟨6, false, true⟩ : Ampliacion).Procede := by decide
example : ¬ (⟨6, true, false⟩ : Ampliacion).Procede := by decide

/-- La ampliación del art. 148.2 no cabe antes de los cinco años, aunque se reforme el Estatuto y la
materia esté dentro del marco del art. 149. -/
theorem la_ampliacion_no_es_inmediata (a : Ampliacion) (h : a.aniosDesdeElEstatuto < 5) :
    ¬ a.Procede := by
  simp [Ampliacion.Procede, CincoAniosCumplidos, aniosDelPlazo]
  omega

/-- La ampliación exige reformar el Estatuto: una ley autonómica no basta. -/
theorem sin_reforma_del_estatuto_no_hay_ampliacion (a : Ampliacion)
    (h : a.porReformaDelEstatuto = false) : ¬ a.Procede := by
  simp [Ampliacion.Procede, h]

/-! ### Leyes del art. 150 -/

/-- [CE 150.1] Ley marco: atribuye a las Comunidades la facultad de dictar normas legislativas para
sí mismas en materias de competencia estatal. -/
structure LeyMarco where
  /-- ¿La materia es de competencia estatal? -/
  materiaDeCompetenciaEstatal : Bool
  /-- ¿Fija los principios, bases y directrices? -/
  fijaPrincipiosBasesYDirectrices : Bool
  /-- ¿Establece la modalidad de control de las Cortes? -/
  estableceElControl : Bool
  deriving Repr

/-- [CE 150.1] La ley marco solo cabe en materias de competencia estatal y debe fijar principios,
bases y directrices y la modalidad del control de las Cortes. -/
def LeyMarco.Valida (l : LeyMarco) : Prop :=
  l.materiaDeCompetenciaEstatal = true ∧ l.fijaPrincipiosBasesYDirectrices = true ∧
    l.estableceElControl = true

instance (l : LeyMarco) : Decidable l.Valida := by
  unfold LeyMarco.Valida
  infer_instance

example : (⟨true, true, true⟩ : LeyMarco).Valida := by decide
example : ¬ (⟨false, true, true⟩ : LeyMarco).Valida := by decide
example : ¬ (⟨true, true, false⟩ : LeyMarco).Valida := by decide

/-- [CE 150.2] transferencia o delegación de facultades correspondientes a materia de titularidad
estatal, mediante ley orgánica, con previsión de medios financieros y de las formas de control que
se reserve el Estado. -/
structure Transferencia where
  /-- ¿La materia es de titularidad estatal? -/
  materiaDeTitularidadEstatal : Bool
  /-- ¿Es susceptible de transferencia o delegación por su propia naturaleza? -/
  susceptible : Bool
  /-- Norma con que se hace. -/
  norma : TipoNorma
  /-- ¿Prevé la transferencia de medios financieros? -/
  preveMediosFinancieros : Bool
  /-- ¿Prevé las formas de control que se reserve el Estado? -/
  preveFormasDeControl : Bool
  deriving Repr

/-- [CE 150.2] La transferencia o delegación exige ley orgánica, materia estatal susceptible y la
previsión de medios financieros y de controles. -/
def Transferencia.Valida (t : Transferencia) : Prop :=
  t.materiaDeTitularidadEstatal = true ∧ t.susceptible = true ∧ t.norma = .leyOrganica ∧
    t.preveMediosFinancieros = true ∧ t.preveFormasDeControl = true

instance (t : Transferencia) : Decidable t.Valida := by
  unfold Transferencia.Valida
  infer_instance

example : (⟨true, true, .leyOrganica, true, true⟩ : Transferencia).Valida := by decide
example : ¬ (⟨true, true, .leyOrdinaria, true, true⟩ : Transferencia).Valida := by decide
example : ¬ (⟨true, false, .leyOrganica, true, true⟩ : Transferencia).Valida := by decide

/-- La transferencia del art. 150.2 no cabe por decreto-ley ni por ley ordinaria: hace falta ley
orgánica. -/
theorem la_transferencia_exige_ley_organica (t : Transferencia) (h : t.norma ≠ .leyOrganica) :
    ¬ t.Valida := by
  simp [Transferencia.Valida, h]

/-- [CE 150.3] Ley de armonización: el Estado dicta los principios para armonizar disposiciones
normativas de las Comunidades, incluso en materias suyas, cuando lo exija el interés general. -/
structure Armonizacion where
  /-- ¿Lo exige el interés general? -/
  interesGeneral : Bool
  /-- Votación del Congreso sobre la apreciación de la necesidad. -/
  congreso : Votacion
  /-- Votación del Senado sobre la misma apreciación. -/
  senado : Votacion
  deriving Repr

/-- [CE 150.3] La apreciación de la necesidad corresponde a las Cortes Generales por mayoría
absoluta de cada Cámara. -/
def Armonizacion.NecesidadApreciada (a : Armonizacion) : Prop :=
  a.interesGeneral = true ∧ Mayoria.absoluta.Alcanza a.congreso ∧
    Mayoria.absoluta.Alcanza a.senado

instance (a : Armonizacion) : Decidable a.NecesidadApreciada := by
  unfold Armonizacion.NecesidadApreciada
  infer_instance

def armonizacionDePrueba (interesGeneral : Bool) (congreso senado : Votacion) : Armonizacion :=
  { interesGeneral := interesGeneral, congreso := congreso, senado := senado }

example : (armonizacionDePrueba true { miembros := 350, aFavor := 200, enContra := 100 }
    { miembros := 265, aFavor := 140, enContra := 120 }).NecesidadApreciada := by
  decide
example : ¬ (armonizacionDePrueba true { miembros := 350, aFavor := 200, enContra := 100 }
    { miembros := 265, aFavor := 132, enContra := 130 }).NecesidadApreciada := by
  decide
example : ¬ (armonizacionDePrueba false { miembros := 350, aFavor := 300, enContra := 1 }
    { miembros := 265, aFavor := 200, enContra := 1 }).NecesidadApreciada := by
  decide

/-- La armonización exige mayoría absoluta en cada Cámara: no basta con la mayoría del Congreso ni
con la mayoría simple del Senado. -/
theorem la_armonizacion_exige_las_dos_camaras (a : Armonizacion)
    (h : ¬ Mayoria.absoluta.Alcanza a.senado) : ¬ a.NecesidadApreciada := by
  simp [Armonizacion.NecesidadApreciada, h]

/-! ## La vía reforzada de acceso (art. 151) -/

/-- Datos de una provincia afectada por la iniciativa del art. 151.1. -/
structure Provincia151 where
  /-- Municipios de la provincia. -/
  municipios : Nat
  /-- Municipios que han acordado la iniciativa. -/
  municipiosQueAcuerdan : Nat
  /-- Población de esos municipios. -/
  censoQueAcuerda : Nat
  /-- Censo electoral de la provincia. -/
  censoElectoral : Nat
  /-- Votos afirmativos en el referéndum de ratificación. -/
  votosAfirmativos : Nat
  deriving Repr

/-- [CE 151.1] Hacen falta las tres cuartas partes de los municipios de cada provincia. -/
def Provincia151.TresCuartos (p : Provincia151) : Prop :=
  4 * p.municipiosQueAcuerdan ≥ 3 * p.municipios

instance (p : Provincia151) : Decidable p.TresCuartos := inferInstanceAs (Decidable (_ ≥ _))

/-- [CE 151.1] Esos municipios deben representar al menos la mayoría del censo electoral. -/
def Provincia151.MayoriaDelCenso (p : Provincia151) : Prop :=
  2 * p.censoQueAcuerda > p.censoElectoral

instance (p : Provincia151) : Decidable p.MayoriaDelCenso := inferInstanceAs (Decidable (_ > _))

/-- [CE 151.1] La iniciativa debe ratificarse en referéndum por el voto afirmativo de la mayoría
absoluta de los electores de cada provincia. -/
def Provincia151.Ratificada (p : Provincia151) : Prop :=
  2 * p.votosAfirmativos > p.censoElectoral

instance (p : Provincia151) : Decidable p.Ratificada := inferInstanceAs (Decidable (_ > _))

/-- La ratificación del art. 151.1 se mide sobre los electores, no sobre los votos emitidos: con
1000 electores hacen falta 501 votos afirmativos aunque solo voten 600. -/
example : (⟨0, 0, 0, 1000, 501⟩ : Provincia151).Ratificada := by decide
example : ¬ (⟨0, 0, 0, 1000, 500⟩ : Provincia151).Ratificada := by decide

/-- Iniciativa del proceso autonómico por la vía del art. 151.1. -/
structure Iniciativa151 where
  /-- Diputaciones (u órganos interinsulares) interesadas. -/
  diputacionesInteresadas : Nat
  /-- De ellas, las que han acordado la iniciativa. -/
  diputacionesQueAcuerdan : Nat
  /-- Provincias afectadas. -/
  provincias : List Provincia151
  /-- ¿Se acordó dentro del plazo del art. 143.2 (seis meses)? -/
  enPlazoDel1432 : Bool
  deriving Repr

/-- [CE 151.1] La iniciativa exige el acuerdo de las Diputaciones, las tres cuartas partes de los
municipios de cada provincia que representen la mayoría del censo y la ratificación por referéndum
con mayoría absoluta de los electores de cada provincia. -/
def Iniciativa151.Valida (i : Iniciativa151) : Prop :=
  i.diputacionesQueAcuerdan = i.diputacionesInteresadas ∧ i.enPlazoDel1432 = true ∧
    i.provincias.all (fun p => decide (p.TresCuartos ∧ p.MayoriaDelCenso ∧ p.Ratificada)) = true

instance (i : Iniciativa151) : Decidable i.Valida := by
  unfold Iniciativa151.Valida
  infer_instance

/-- Provincia del art. 151.1 con 100 municipios y 1000 electores. -/
def provincia151DePrueba (municipiosQueAcuerdan censoQueAcuerda votosAfirmativos : Nat) :
    Provincia151 :=
  { municipios := 100
    municipiosQueAcuerdan := municipiosQueAcuerdan
    censoQueAcuerda := censoQueAcuerda
    censoElectoral := 1000
    votosAfirmativos := votosAfirmativos }

example : Iniciativa151.Valida
    { diputacionesInteresadas := 1
      diputacionesQueAcuerdan := 1
      provincias := [provincia151DePrueba 75 501 501]
      enPlazoDel1432 := true } := by
  decide

example : ¬ Iniciativa151.Valida
    { diputacionesInteresadas := 1
      diputacionesQueAcuerdan := 1
      provincias := [provincia151DePrueba 74 501 501]
      enPlazoDel1432 := true } := by
  decide

example : ¬ Iniciativa151.Valida
    { diputacionesInteresadas := 1
      diputacionesQueAcuerdan := 1
      provincias := [provincia151DePrueba 90 501 500]
      enPlazoDel1432 := true } := by
  decide

/-- Las tres cuartas partes del art. 151.1 son más exigentes que las dos terceras partes del
art. 143.2: quien cumple el umbral municipal de la vía reforzada cumple el de la ordinaria. -/
theorem tresCuartos_implica_dosTercios (a b : Nat) (h : 4 * a ≥ 3 * b) : 3 * a ≥ 2 * b := by
  omega

/-- Una provincia que cumple el art. 151.1 cumple también el umbral de municipios del art. 143.2. -/
theorem provincia151_cumple_el_umbral_del_143_2 (p : Provincia151) (h : p.TresCuartos) :
    Provincia143.DosTercios ⟨p.municipios, p.municipiosQueAcuerdan, p.censoQueAcuerda,
      p.censoElectoral⟩ := by
  simp only [Provincia151.TresCuartos, Provincia143.DosTercios] at *
  omega

/-- Resultado del referéndum en una provincia (arts. 151.2.4.º y 151.2.5.º). -/
structure ReferendumProvincial where
  votosValidos : Nat
  votosAfirmativos : Nat
  deriving Repr

/-- [CE 151.2] En el referéndum del procedimiento del art. 151 el proyecto se aprueba por la mayoría
de los votos válidamente emitidos. -/
def ReferendumProvincial.Aprobado (r : ReferendumProvincial) : Prop :=
  2 * r.votosAfirmativos > r.votosValidos

instance (r : ReferendumProvincial) : Decidable r.Aprobado := inferInstanceAs (Decidable (_ > _))

example : (⟨600, 301⟩ : ReferendumProvincial).Aprobado := by decide
example : ¬ (⟨600, 300⟩ : ReferendumProvincial).Aprobado := by decide

/-- El umbral del referéndum del art. 151.2 (mayoría de los votos emitidos) es distinto del de la
ratificación del art. 151.1 (mayoría absoluta de los electores). -/
theorem umbrales_distintos : (⟨600, 301⟩ : ReferendumProvincial).Aprobado ∧
    ¬ (⟨0, 0, 0, 1000, 301⟩ : Provincia151).Ratificada := by decide

/-- Trámite de elaboración del Estatuto por la vía del art. 151.2. -/
structure Tramite151 where
  /-- Votación de la Asamblea de Parlamentarios (paso 1.º): mayoría absoluta de sus miembros. -/
  asamblea : Votacion
  /-- ¿Examinó la Comisión Constitucional el proyecto dentro del plazo de dos meses (paso 2.º)? -/
  examinadoEnDosMeses : Bool
  /-- ¿Hubo acuerdo sobre la formulación definitiva (paso 2.º)? -/
  acuerdo : Bool
  /-- ¿Ratificaron el texto los plenos de ambas Cámaras (paso 4.º)? -/
  ratificacionPorLosPlenos : Bool
  /-- ¿Lo aprobaron las Cortes por el procedimiento legislativo (paso 5.º, sin acuerdo)? -/
  aprobacionLegislativa : Bool
  /-- Provincias del ámbito territorial y resultado de su referéndum. -/
  provincias : List ReferendumProvincial
  /-- ¿Lo sancionó y promulgó el Rey como ley? -/
  sancionYPromulgacion : Bool
  deriving Repr

/-- [CE 151.2] Plazo de dos meses para que la Comisión Constitucional examine el proyecto. -/
def plazoDosMeses : Plazo := .meses 2

/-- [CE 151.2.4.º] [CE 151.2.5.º] El proyecto debe aprobarse en cada provincia por mayoría de los
votos válidamente emitidos. -/
def Tramite151.ReferendumSuperado (t : Tramite151) : Prop :=
  t.provincias.all (fun r => decide r.Aprobado) = true

instance (t : Tramite151) : Decidable t.ReferendumSuperado := by
  unfold Tramite151.ReferendumSuperado
  infer_instance

/-- [CE 151.2] Con acuerdo, el texto va a los plenos de ambas Cámaras para un voto de ratificación;
sin acuerdo, se tramita como proyecto de ley ante las Cortes Generales. -/
def Tramite151.CortesAprobaron (t : Tramite151) : Prop :=
  (t.acuerdo = true → t.ratificacionPorLosPlenos = true) ∧
    (t.acuerdo = false → t.aprobacionLegislativa = true)

instance (t : Tramite151) : Decidable t.CortesAprobaron := by
  unfold Tramite151.CortesAprobaron
  infer_instance

/-- [CE 151.2] Aprobación del Estatuto por la vía del art. 151: mayoría absoluta de la Asamblea,
examen en plazo por la Comisión, referéndum superado en cada provincia, aprobación por las Cortes por
la vía que corresponda y sanción y promulgación.

Se modelan los requisitos, no la sucesión de los pasos: el referéndum del paso 5.º es posterior a la
aprobación por las Cortes y aquí solo cuenta como condición. Tampoco se modela el concurso y
asistencia de la delegación de la Asamblea proponente en la Comisión (paso 2.º). -/
def Tramite151.Aprobado (t : Tramite151) : Prop :=
  Mayoria.absoluta.Alcanza t.asamblea ∧ t.examinadoEnDosMeses = true ∧ t.ReferendumSuperado ∧
    t.CortesAprobaron ∧ t.sancionYPromulgacion = true

instance (t : Tramite151) : Decidable t.Aprobado := by
  unfold Tramite151.Aprobado
  infer_instance

/-- Un trámite del art. 151.2 completo y conforme. -/
def tramiteCompleto (acuerdo : Bool) : Tramite151 :=
  { asamblea := { miembros := 50, aFavor := 30, enContra := 20 }
    examinadoEnDosMeses := true
    acuerdo := acuerdo
    ratificacionPorLosPlenos := true
    aprobacionLegislativa := true
    provincias := [⟨600, 400⟩]
    sancionYPromulgacion := true }

example : (tramiteCompleto true).Aprobado := by decide
example : (tramiteCompleto false).Aprobado := by decide

/-- Sin la mayoría absoluta de la Asamblea de Parlamentarios no hay Estatuto del art. 151.2. -/
theorem la_asamblea_necesita_mayoria_absoluta :
    ¬ ({ tramiteCompleto true with asamblea := { miembros := 50, aFavor := 25, enContra := 25 } } : Tramite151).Aprobado := by decide

/-- Si una provincia rechaza el proyecto en referéndum no hay aprobación, aunque las Cámaras lo
ratifiquen y el Rey lo sancione. -/
theorem sin_referendum_no_hay_estatuto (t : Tramite151)
    (h : t.provincias.all (fun r => decide r.Aprobado) = false) : ¬ t.Aprobado := by
  simp [Tramite151.Aprobado, Tramite151.ReferendumSuperado, h]

/-- Resultado del referéndum en el conjunto de las provincias. -/
structure Resultado151_3 where
  /-- Provincias que aprueban el proyecto. -/
  provinciasAprobadas : Nat
  /-- Provincias que lo rechazan. -/
  provinciasQueRechazan : Nat
  deriving Repr

/-- [CE 151.3] La no aprobación del proyecto por una o varias provincias no impide la constitución
entre las restantes de la Comunidad proyectada. -/
def Resultado151_3.PuedeConstituirse (r : Resultado151_3) : Prop :=
  0 < r.provinciasAprobadas

instance (r : Resultado151_3) : Decidable r.PuedeConstituirse :=
  inferInstanceAs (Decidable (_ > _))

example : (⟨2, 1⟩ : Resultado151_3).PuedeConstituirse := by decide
example : ¬ (⟨0, 3⟩ : Resultado151_3).PuedeConstituirse := by decide
example : ¬ (⟨0, 1⟩ : Resultado151_3).PuedeConstituirse := by decide

/-- El rechazo de una provincia no arrastra a las demás: la Comunidad se constituye entre las que
aprobaron. -/
theorem el_rechazo_parcial_no_impide_la_comunidad :
    (⟨2, 1⟩ : Resultado151_3).PuedeConstituirse := by decide

/-! ### Las vías de acceso, comparadas -/

/-- Vías de acceso a la autonomía que regula el Título VIII. -/
inductive ViaAcceso where
  | articulo143
  | articulo151
  | articulo144c
  | disposicionTransitoriaQuinta
  deriving Repr, DecidableEq

/-- ¿Exige la vía la iniciativa de las Diputaciones y de los municipios del art. 143.2? -/
def exigeIniciativaLocal : ViaAcceso → Bool
  | .articulo143 | .articulo151 => true
  | .articulo144c | .disposicionTransitoriaQuinta => false

/-- ¿Exige la vía esperar los cinco años del art. 148.2? -/
def esperaCincoAnios : ViaAcceso → Bool
  | .articulo143 => true
  | _ => false

/-- ¿Exige la vía ley orgánica de las Cortes Generales? -/
def exigeLeyOrganica : ViaAcceso → Bool
  | .articulo144c | .disposicionTransitoriaQuinta => true
  | _ => false

/-- [CE 144.c] La vía del art. 144.c prescinde de la iniciativa de las Corporaciones locales: la
sustituye la ley orgánica de las Cortes. -/
theorem la_via_del_144_c_prescinde_de_la_iniciativa_local :
    exigeIniciativaLocal .articulo144c = false := by decide

/-- [CE 151.1] La vía del art. 151 no espera los cinco años del art. 148.2. -/
theorem la_via_del_151_no_espera_cinco_anios : esperaCincoAnios .articulo151 = false := by decide

/-- Solo la vía ordinaria del art. 143 espera los cinco años. -/
theorem solo_el_143_espera_cinco_anios (v : ViaAcceso) (h : esperaCincoAnios v = true) :
    v = .articulo143 := by
  cases v <;> simp_all [esperaCincoAnios]

/-! ## La organización institucional (art. 152) -/

/-- Organización institucional de una Comunidad de las del art. 151. -/
structure OrganizacionInstitucional where
  /-- ¿Se elige la Asamblea Legislativa por sufragio universal? -/
  asambleaPorSufragioUniversal : Bool
  /-- ¿Con representación proporcional que asegure además la de las diversas zonas del territorio? -/
  representacionProporcionalYZonas : Bool
  /-- ¿El Presidente es elegido por la Asamblea de entre sus miembros? -/
  presidenteElegidoPorLaAsamblea : Bool
  /-- ¿El Presidente es nombrado por el Rey? -/
  presidenteNombradoPorElRey : Bool
  /-- ¿El Presidente y el Consejo de Gobierno responden políticamente ante la Asamblea? -/
  responsabilidadAnteLaAsamblea : Bool
  /-- ¿Un Tribunal Superior de Justicia culmina la organización judicial en la Comunidad? -/
  tribunalSuperiorDeJusticia : Bool
  /-- ¿Se agotan las sucesivas instancias ante órganos radicados en la Comunidad? -/
  instanciasAgotadasEnElTerritorio : Bool
  deriving Repr

/-- [CE 152.1] Organización institucional conforme: Asamblea Legislativa elegida por sufragio
universal con representación proporcional que asegure las diversas zonas; Presidente elegido por la
Asamblea de entre sus miembros y nombrado por el Rey; responsabilidad política ante la Asamblea;
Tribunal Superior de Justicia que culmina la organización judicial; instancias agotadas en el
territorio. -/
def OrganizacionInstitucional.Conforme (o : OrganizacionInstitucional) : Prop :=
  o.asambleaPorSufragioUniversal = true ∧ o.representacionProporcionalYZonas = true ∧
    o.presidenteElegidoPorLaAsamblea = true ∧ o.presidenteNombradoPorElRey = true ∧
    o.responsabilidadAnteLaAsamblea = true ∧ o.tribunalSuperiorDeJusticia = true ∧
    o.instanciasAgotadasEnElTerritorio = true

instance (o : OrganizacionInstitucional) : Decidable o.Conforme := by
  unfold OrganizacionInstitucional.Conforme
  infer_instance

/-- Organización institucional de prueba; los campos a `false` son los que se dejan incumplidos. -/
def organizacionDePrueba : OrganizacionInstitucional :=
  { asambleaPorSufragioUniversal := true
    representacionProporcionalYZonas := true
    presidenteElegidoPorLaAsamblea := true
    presidenteNombradoPorElRey := true
    responsabilidadAnteLaAsamblea := true
    tribunalSuperiorDeJusticia := true
    instanciasAgotadasEnElTerritorio := true }

example : organizacionDePrueba.Conforme := by decide
example : ¬ ({ organizacionDePrueba with presidenteNombradoPorElRey := false } :
    OrganizacionInstitucional).Conforme := by decide
example : ¬ ({ organizacionDePrueba with responsabilidadAnteLaAsamblea := false } :
    OrganizacionInstitucional).Conforme := by decide

/-- El Presidente de la Comunidad lo nombra el Rey, pero lo elige la Asamblea: el nombramiento real
no es elección. -/
theorem el_presidente_lo_elige_la_asamblea (o : OrganizacionInstitucional) (h : o.Conforme) :
    o.presidenteElegidoPorLaAsamblea = true := h.2.2.1

/-- Sin Tribunal Superior de Justicia la organización del art. 152.1 no está completa. -/
theorem sin_tribunal_superior_no_es_conforme (o : OrganizacionInstitucional)
    (h : o.tribunalSuperiorDeJusticia = false) : ¬ o.Conforme := by
  simp [OrganizacionInstitucional.Conforme, h]

/-- Modificación de un Estatuto ya sancionado y promulgado. -/
structure ModificacionEstatuto where
  /-- ¿Se sigue el procedimiento establecido en el propio Estatuto? -/
  porElProcedimientoDelEstatuto : Bool
  /-- ¿Hay referéndum entre los electores inscritos en los censos correspondientes? -/
  conReferendum : Bool
  deriving Repr

/-- [CE 152.2] Los Estatutos aprobados por la vía del art. 151 solo pueden modificarse mediante los
procedimientos en ellos establecidos y con referéndum entre los electores inscritos en los censos
correspondientes. -/
def ModificacionEstatuto.Valida (m : ModificacionEstatuto) : Prop :=
  m.porElProcedimientoDelEstatuto = true ∧ m.conReferendum = true

instance (m : ModificacionEstatuto) : Decidable m.Valida := by
  unfold ModificacionEstatuto.Valida
  infer_instance

example : (⟨true, true⟩ : ModificacionEstatuto).Valida := by decide
example : ¬ (⟨true, false⟩ : ModificacionEstatuto).Valida := by decide
example : ¬ (⟨false, true⟩ : ModificacionEstatuto).Valida := by decide

/-- El art. 152.2 añade el referéndum al procedimiento del art. 147.3: una reforma que cumple el
147.3 (procedimiento del Estatuto y ley orgánica de las Cortes) no basta para modificar un Estatuto
del art. 151. -/
theorem el_151_exige_un_referendum_que_el_147_3_no_exige :
    (⟨true, true, .leyOrganica⟩ : ReformaEstatuto).Valida ∧
      ¬ (⟨true, false⟩ : ModificacionEstatuto).Valida := by
  decide

/-- [CE 152.3] Circunscripción territorial propia creada por agrupación de municipios limítrofes. -/
structure Circunscripcion where
  /-- ¿Se crea por agrupación de municipios limítrofes? -/
  porAgrupacionDeMunicipiosLimitrofes : Bool
  /-- ¿Se le reconoce plena personalidad jurídica? -/
  personalidadJuridicaPlena : Bool
  deriving Repr

/-- [CE 152.3] Los Estatutos pueden establecer circunscripciones propias mediante la agrupación de
municipios limítrofes; gozan de plena personalidad jurídica. -/
def Circunscripcion.Conforme (c : Circunscripcion) : Prop :=
  c.porAgrupacionDeMunicipiosLimitrofes = true ∧ c.personalidadJuridicaPlena = true

instance (c : Circunscripcion) : Decidable c.Conforme := by
  unfold Circunscripcion.Conforme
  infer_instance

example : (⟨true, true⟩ : Circunscripcion).Conforme := by decide
example : ¬ (⟨false, true⟩ : Circunscripcion).Conforme := by decide
example : ¬ (⟨true, false⟩ : Circunscripcion).Conforme := by decide

/-- Una circunscripción que no agrupe municipios limítrofes no es conforme con el art. 152.3. -/
theorem sin_municipios_limitrofes_no_hay_circunscripcion (c : Circunscripcion)
    (h : c.porAgrupacionDeMunicipiosLimitrofes = false) : ¬ c.Conforme := by
  simp [Circunscripcion.Conforme, h]


/-! ## El control de las Comunidades (art. 153) -/

/-- Objeto del control sobre las Comunidades Autónomas. -/
inductive ObjetoDeControl where
  /-- [CE 153.a] Disposiciones normativas con fuerza de ley. -/
  | disposicionesConFuerzaDeLey
  /-- [CE 153.b] Ejercicio de funciones delegadas del art. 150.2. -/
  | funcionesDelegadas
  /-- [CE 153.c] La administración autónoma y sus normas reglamentarias. -/
  | administracionYReglamentos
  /-- [CE 153.d] La actividad económica y presupuestaria. -/
  | actividadEconomicaYPresupuestaria
  deriving Repr, DecidableEq

/-- Quién ejerce el control. -/
inductive Controlador where
  /-- [CE 153.a] -/
  | tribunalConstitucional
  /-- [CE 153.b] -/
  | gobierno
  /-- [CE 153.c] -/
  | jurisdiccionContenciosoAdministrativa
  /-- [CE 153.d] -/
  | tribunalDeCuentas
  deriving Repr, DecidableEq

/-- [CE 153] El control de las Comunidades se ejerce por el Tribunal Constitucional (disposiciones
con fuerza de ley), por el Gobierno (funciones delegadas), por la jurisdicción
contencioso-administrativa (administración autónoma y reglamentos) y por el Tribunal de Cuentas
(actividad económica y presupuestaria). -/
def controla : ObjetoDeControl → Controlador → Prop
  | .disposicionesConFuerzaDeLey, .tribunalConstitucional => True
  | .funcionesDelegadas, .gobierno => True
  | .administracionYReglamentos, .jurisdiccionContenciosoAdministrativa => True
  | .actividadEconomicaYPresupuestaria, .tribunalDeCuentas => True
  | _, _ => False

instance : (o : ObjetoDeControl) → (c : Controlador) → Decidable (controla o c) :=
  fun o c => by cases o <;> cases c <;> simp only [controla] <;> infer_instance

example : controla .disposicionesConFuerzaDeLey .tribunalConstitucional := by decide
example : controla .funcionesDelegadas .gobierno := by decide
example : controla .administracionYReglamentos .jurisdiccionContenciosoAdministrativa := by decide
example : controla .actividadEconomicaYPresupuestaria .tribunalDeCuentas := by decide
example : ¬ controla .administracionYReglamentos .tribunalConstitucional := by decide
example : ¬ controla .disposicionesConFuerzaDeLey .tribunalDeCuentas := by decide

/-- [CE 153.b] El Gobierno solo controla el ejercicio de las funciones delegadas del art. 150.2: no
juzga las leyes ni los reglamentos autonómicos. -/
theorem el_gobierno_solo_controla_lo_delegado (o : ObjetoDeControl) (h : controla o .gobierno) :
    o = .funcionesDelegadas := by
  cases o <;> simp_all [controla]

/-- [CE 153.c] [CE 153.a] Los reglamentos autonómicos no van al Tribunal Constitucional sino a la
jurisdicción contencioso-administrativa. -/
theorem los_reglamentos_no_van_al_constitucional :
    ¬ controla .administracionYReglamentos .tribunalConstitucional := by decide

/-- [CE 153.b] El control del Gobierno sobre las funciones delegadas exige previo dictamen del Consejo
de Estado. -/
structure ControlDelGobierno where
  objeto : ObjetoDeControl
  /-- ¿Hay dictamen previo del Consejo de Estado? -/
  conDictamenDelConsejoDeEstado : Bool
  deriving Repr

/-- [CE 153.b] El control del Gobierno solo alcanza a las funciones delegadas y requiere dictamen
previo del Consejo de Estado. -/
def ControlDelGobierno.Valido (c : ControlDelGobierno) : Prop :=
  c.objeto = .funcionesDelegadas ∧ c.conDictamenDelConsejoDeEstado = true

instance (c : ControlDelGobierno) : Decidable c.Valido := by
  unfold ControlDelGobierno.Valido
  infer_instance

example : (⟨.funcionesDelegadas, true⟩ : ControlDelGobierno).Valido := by decide
example : ¬ (⟨.funcionesDelegadas, false⟩ : ControlDelGobierno).Valido := by decide
example : ¬ (⟨.administracionYReglamentos, true⟩ : ControlDelGobierno).Valido := by decide

/-- Sin dictamen del Consejo de Estado el Gobierno no puede controlar las funciones delegadas. -/
theorem sin_dictamen_no_hay_control_del_gobierno (c : ControlDelGobierno)
    (h : c.conDictamenDelConsejoDeEstado = false) : ¬ c.Valido := by
  simp [ControlDelGobierno.Valido, h]

/-! ## El Delegado del Gobierno (art. 154) -/

/-- [CE 154] Delegado del Gobierno en el territorio de una Comunidad. -/
structure DelegadoDelGobierno where
  /-- Quién lo nombra. -/
  nombradoPor : Organo
  /-- ¿Dirige la Administración del Estado en el territorio de la Comunidad? -/
  dirigeLaAdministracionDelEstado : Bool
  /-- ¿La coordina, cuando proceda, con la administración propia de la Comunidad? -/
  coordinaConLaComunidad : Bool
  deriving Repr

/-- [CE 154] Un Delegado conforme es nombrado por el Gobierno y dirige la Administración del Estado
en el territorio de la Comunidad, coordinándola cuando proceda. -/
def DelegadoDelGobierno.Conforme (d : DelegadoDelGobierno) : Prop :=
  d.nombradoPor = .gobierno ∧ d.dirigeLaAdministracionDelEstado = true

instance (d : DelegadoDelGobierno) : Decidable d.Conforme := by
  unfold DelegadoDelGobierno.Conforme
  infer_instance

example : (⟨.gobierno, true, true⟩ : DelegadoDelGobierno).Conforme := by decide
example : ¬ (⟨.cortesGenerales, true, true⟩ : DelegadoDelGobierno).Conforme := by decide
example : ¬ (⟨.gobierno, false, true⟩ : DelegadoDelGobierno).Conforme := by decide

/-- El Delegado del Gobierno lo nombra el Gobierno, no la Comunidad ni las Cámaras. -/
theorem el_delegado_lo_nombra_el_gobierno (d : DelegadoDelGobierno) (h : d.Conforme) :
    d.nombradoPor = .gobierno := h.1

/-- La coordinación con la administración autonómica procede «cuando proceda»: no es condición de
validez del nombramiento. -/
theorem la_coordinacion_no_condiciona_el_nombramiento :
    (⟨.gobierno, true, false⟩ : DelegadoDelGobierno).Conforme := by decide

/-! ## La coacción estatal (art. 155) -/

/-- Presupuestos y trámite de las medidas del art. 155.1. -/
structure Coaccion where
  /-- ¿La Comunidad incumple obligaciones que la Constitución u otras leyes le imponen? -/
  incumplimiento : Bool
  /-- ¿Actúa de forma que atenta gravemente al interés general de España? -/
  atentaAlInteresGeneral : Bool
  /-- ¿Hay requerimiento previo al Presidente de la Comunidad? -/
  requerimientoAlPresidente : Bool
  /-- ¿Fue atendido el requerimiento? -/
  atendidoElRequerimiento : Bool
  /-- Votación del Senado sobre la adopción de las medidas. -/
  senado : Votacion
  deriving Repr

/-- [CE 155.1] El Gobierno puede adoptar las medidas necesarias si la Comunidad incumple sus
obligaciones o atenta gravemente al interés general, previo requerimiento al Presidente de la
Comunidad y, de no ser atendido, con la aprobación por mayoría absoluta del Senado. -/
def Coaccion.Habilitada (c : Coaccion) : Prop :=
  (c.incumplimiento = true ∨ c.atentaAlInteresGeneral = true) ∧
    c.requerimientoAlPresidente = true ∧ c.atendidoElRequerimiento = false ∧
    Mayoria.absoluta.Alcanza c.senado

instance (c : Coaccion) : Decidable c.Habilitada := by
  unfold Coaccion.Habilitada
  infer_instance

/-- Caso de prueba: incumplimiento, requerimiento no atendido y mayoría absoluta del Senado. -/
def coaccionDePrueba : Coaccion :=
  { incumplimiento := true
    atentaAlInteresGeneral := false
    requerimientoAlPresidente := true
    atendidoElRequerimiento := false
    senado := { miembros := 265, aFavor := 140, enContra := 120 } }

example : coaccionDePrueba.Habilitada := by decide
example : ¬ ({ coaccionDePrueba with senado := { miembros := 265, aFavor := 132, enContra := 130 } } :
    Coaccion).Habilitada := by decide
example : ¬ ({ coaccionDePrueba with requerimientoAlPresidente := false } : Coaccion).Habilitada := by
  decide
example : ¬ ({ coaccionDePrueba with atendidoElRequerimiento := true } : Coaccion).Habilitada := by
  decide
example : ¬ ({ coaccionDePrueba with incumplimiento := false } : Coaccion).Habilitada := by decide

/-- Sin requerimiento previo al Presidente de la Comunidad no hay coacción, aunque el Senado la
apruebe por unanimidad. -/
theorem sin_requerimiento_no_hay_coaccion (c : Coaccion)
    (h : c.requerimientoAlPresidente = false) : ¬ c.Habilitada := by
  simp [Coaccion.Habilitada, h]

/-- Atendido el requerimiento, el Gobierno no puede adoptar las medidas del art. 155.1. -/
theorem atendido_el_requerimiento_no_hay_coaccion (c : Coaccion)
    (h : c.atendidoElRequerimiento = true) : ¬ c.Habilitada := by
  simp [Coaccion.Habilitada, h]

/-- Sin mayoría absoluta del Senado no hay coacción, aunque la Comunidad incumpla y no haya atendido
el requerimiento. -/
theorem sin_absoluta_del_senado_no_hay_coaccion (c : Coaccion)
    (h : ¬ Mayoria.absoluta.Alcanza c.senado) : ¬ c.Habilitada := by
  simp [Coaccion.Habilitada, h]

/-- La coacción del art. 155.1 no depende del Congreso: la Constitución solo exige la aprobación del
Senado. -/
theorem la_coaccion_solo_exige_el_senado (c : Coaccion) (h : c.Habilitada) :
    Mayoria.absoluta.Alcanza c.senado := h.2.2.2

/-- Instrucciones del Gobierno a las autoridades de las Comunidades para ejecutar las medidas del
art. 155.1. -/
structure Instrucciones where
  /-- ¿Se dan para ejecutar las medidas ya adoptadas? -/
  paraEjecutarLasMedidas : Bool
  /-- ¿Se dirigen a autoridades de la Comunidad? -/
  aAutoridadesDeLaComunidad : Bool
  deriving Repr

/-- [CE 155.2] Para la ejecución de las medidas del apartado anterior el Gobierno puede dar
instrucciones a todas las autoridades de las Comunidades Autónomas. -/
def Instrucciones.Admisibles (i : Instrucciones) : Prop :=
  i.paraEjecutarLasMedidas = true ∧ i.aAutoridadesDeLaComunidad = true

instance (i : Instrucciones) : Decidable i.Admisibles := by
  unfold Instrucciones.Admisibles
  infer_instance

example : (⟨true, true⟩ : Instrucciones).Admisibles := by decide
example : ¬ (⟨false, true⟩ : Instrucciones).Admisibles := by decide
example : ¬ (⟨true, false⟩ : Instrucciones).Admisibles := by decide

/-- Las instrucciones del art. 155.2 no son un título autónomo: solo caben para ejecutar las medidas
del art. 155.1. -/
theorem las_instrucciones_dependen_de_las_medidas (i : Instrucciones)
    (h : i.paraEjecutarLasMedidas = false) : ¬ i.Admisibles := by
  simp [Instrucciones.Admisibles, h]

/-! ## La Hacienda autonómica (arts. 156-158) -/

/-- Principios a los que se sujeta la autonomía financiera. -/
inductive PrincipioFinanciero where
  /-- [CE 156.1] Coordinación con la Hacienda estatal. -/
  | coordinacionConLaHaciendaEstatal
  /-- [CE 156.1] Solidaridad entre todos los españoles. -/
  | solidaridadEntreTodosLosEspanoles
  deriving Repr, DecidableEq

/-- Principios del art. 156.1. -/
def principiosFinancieros : List PrincipioFinanciero :=
  [.coordinacionConLaHaciendaEstatal, .solidaridadEntreTodosLosEspanoles]

/-- [CE 156.1] La autonomía financiera de las Comunidades se ejerce con arreglo a los principios de
coordinación con la Hacienda estatal y de solidaridad entre todos los españoles. -/
def RespetaLosPrincipios (aplicados : List PrincipioFinanciero) : Prop :=
  contieneATodos aplicados principiosFinancieros = true

instance (aplicados : List PrincipioFinanciero) : Decidable (RespetaLosPrincipios aplicados) :=
  inferInstanceAs (Decidable (_ = true))

example : RespetaLosPrincipios principiosFinancieros := by decide
example : ¬ RespetaLosPrincipios [.coordinacionConLaHaciendaEstatal] := by decide
example : ¬ RespetaLosPrincipios [] := by decide

/-- La autonomía financiera no es incondicionada: sin el principio de solidaridad no se cumple el
art. 156.1, aunque haya coordinación con la Hacienda estatal. -/
theorem sin_solidaridad_no_hay_autonomia_financiera :
    ¬ RespetaLosPrincipios [.coordinacionConLaHaciendaEstatal] := by decide

/-- Colaboración de una Comunidad en la recaudación, gestión y liquidación de los recursos
tributarios del Estado. -/
structure ColaboracionTributaria where
  /-- ¿Lo prevén las leyes y el Estatuto? -/
  previstaEnLasLeyesYElEstatuto : Bool
  deriving Repr

/-- [CE 156.2] Las Comunidades pueden actuar como delegados o colaboradores del Estado en la
recaudación, gestión y liquidación de los recursos tributarios de éste, de acuerdo con las leyes y
los Estatutos. -/
def ColaboracionTributaria.Admisible (c : ColaboracionTributaria) : Prop :=
  c.previstaEnLasLeyesYElEstatuto = true

instance (c : ColaboracionTributaria) : Decidable c.Admisible :=
  inferInstanceAs (Decidable (_ = true))

example : (⟨true⟩ : ColaboracionTributaria).Admisible := by decide
example : ¬ (⟨false⟩ : ColaboracionTributaria).Admisible := by decide

/-- Clases de recursos de las Comunidades. -/
inductive RecursoAutonomico where
  /-- [CE 157.1.a] Impuestos cedidos, recargos sobre impuestos estatales y participaciones en los
  ingresos del Estado. -/
  | impuestosCedidosYRecargos
  /-- [CE 157.1.b] Sus propios impuestos, tasas y contribuciones especiales. -/
  | impuestosTasasYContribucionesPropias
  /-- [CE 157.1.c] Transferencias del Fondo de Compensación interterritorial y otras asignaciones con
  cargo a los Presupuestos Generales del Estado. -/
  | fondoDeCompensacionYAsignaciones
  /-- [CE 157.1.d] Rendimientos de su patrimonio e ingresos de derecho privado. -/
  | rendimientosDelPatrimonio
  /-- [CE 157.1.e] El producto de las operaciones de crédito. -/
  | productoDeOperacionesDeCredito
  deriving Repr, DecidableEq

/-- Recursos enumerados por el art. 157.1. -/
def recursosPrevistos : List RecursoAutonomico :=
  [.impuestosCedidosYRecargos, .impuestosTasasYContribucionesPropias,
    .fondoDeCompensacionYAsignaciones, .rendimientosDelPatrimonio, .productoDeOperacionesDeCredito]

/-- [CE 157.1] Todo recurso de una Comunidad pertenece a una de las cinco clases enumeradas: el
precepto no deja la lista abierta. -/
def EsRecursoPrevisto (r : RecursoAutonomico) : Prop := estaEn r recursosPrevistos = true

instance (r : RecursoAutonomico) : Decidable (EsRecursoPrevisto r) :=
  inferInstanceAs (Decidable (_ = true))

example : EsRecursoPrevisto .productoDeOperacionesDeCredito := by decide
example : EsRecursoPrevisto .impuestosCedidosYRecargos := by decide

/-- [CE 157.1] Las cinco clases de recursos cubren todas las fuentes que el precepto admite. -/
theorem todos_los_recursos_estan_previstos (r : RecursoAutonomico) : EsRecursoPrevisto r := by
  cases r <;> decide

/-- [CE 157.1] La lista del art. 157.1 tiene cinco clases. -/
theorem la_lista_de_recursos_tiene_cinco_clases : recursosPrevistos.length = 5 := rfl

/-- Medida tributaria de una Comunidad. -/
structure MedidaTributaria where
  /-- ¿Grava bienes situados fuera de su territorio? -/
  gravaBienesFueraDeSuTerritorio : Bool
  /-- ¿Obstaculiza la libre circulación de mercancías o servicios? -/
  obstaculizaLaLibreCirculacion : Bool
  deriving Repr

/-- [CE 157.2] Las Comunidades no pueden adoptar medidas tributarias sobre bienes situados fuera de
su territorio ni que obstaculicen la libre circulación de mercancías o servicios. -/
def MedidaTributaria.Prohibida (m : MedidaTributaria) : Prop :=
  m.gravaBienesFueraDeSuTerritorio = true ∨ m.obstaculizaLaLibreCirculacion = true

instance (m : MedidaTributaria) : Decidable m.Prohibida :=
  inferInstanceAs (Decidable (_ ∨ _))

example : (⟨true, false⟩ : MedidaTributaria).Prohibida := by decide
example : (⟨false, true⟩ : MedidaTributaria).Prohibida := by decide
example : ¬ (⟨false, false⟩ : MedidaTributaria).Prohibida := by decide

/-- Una medida tributaria que grave bienes de fuera de la Comunidad está prohibida aunque no
obstaculice la circulación. -/
theorem gravar_fuera_del_territorio_esta_prohibido :
    (⟨true, false⟩ : MedidaTributaria).Prohibida := by decide

/-- [CE 157.3] El ejercicio de las competencias financieras, las normas para resolver los conflictos y
las formas de colaboración financiera se regulan mediante ley orgánica. -/
def regulacionDeLasCompetenciasFinancieras (norma : TipoNorma) : Prop := norma = .leyOrganica

instance (norma : TipoNorma) : Decidable (regulacionDeLasCompetenciasFinancieras norma) :=
  inferInstanceAs (Decidable (norma = .leyOrganica))

example : regulacionDeLasCompetenciasFinancieras .leyOrganica := by decide
example : ¬ regulacionDeLasCompetenciasFinancieras .leyOrdinaria := by decide

/-- Asignación a las Comunidades en los Presupuestos Generales del Estado. -/
structure AsignacionPresupuestaria where
  /-- ¿Se calcula en función del volumen de servicios y actividades estatales asumidos? -/
  enFuncionDeLosServiciosAsumidos : Bool
  /-- ¿Garantiza un nivel mínimo en la prestación de los servicios públicos fundamentales? -/
  garantizaNivelMinimo : Bool
  deriving Repr

/-- [CE 158.1] La asignación en los Presupuestos Generales del Estado se establece en función del
volumen de los servicios y actividades estatales asumidos y de la garantía de un nivel mínimo en la
prestación de los servicios públicos fundamentales. -/
def AsignacionPresupuestaria.Conforme (a : AsignacionPresupuestaria) : Prop :=
  a.enFuncionDeLosServiciosAsumidos = true ∧ a.garantizaNivelMinimo = true

instance (a : AsignacionPresupuestaria) : Decidable a.Conforme := by
  unfold AsignacionPresupuestaria.Conforme
  infer_instance

example : (⟨true, true⟩ : AsignacionPresupuestaria).Conforme := by decide
example : ¬ (⟨true, false⟩ : AsignacionPresupuestaria).Conforme := by decide
example : ¬ (⟨false, true⟩ : AsignacionPresupuestaria).Conforme := by decide

/-- Destino de los recursos del Fondo de Compensación. -/
inductive DestinoDelFondo where
  /-- [CE 158.2] Gastos de inversión. -/
  | gastosDeInversion
  /-- Cualquier otro gasto. -/
  | otrosGastos
  deriving Repr, DecidableEq

/-- [CE 158.2] Fondo de Compensación destinado a corregir desequilibrios interterritoriales. -/
structure FondoDeCompensacion where
  destino : DestinoDelFondo
  /-- Quién distribuye sus recursos. -/
  distribuidor : Organo
  /-- ¿Se distribuyen entre las Comunidades Autónomas y las provincias? -/
  entreComunidadesYProvincias : Bool
  deriving Repr

/-- [CE 158.2] El Fondo de Compensación se destina a gastos de inversión y sus recursos los
distribuyen las Cortes Generales entre las Comunidades Autónomas y provincias. -/
def FondoDeCompensacion.Conforme (f : FondoDeCompensacion) : Prop :=
  f.destino = .gastosDeInversion ∧ f.distribuidor = .cortesGenerales ∧
    f.entreComunidadesYProvincias = true

instance (f : FondoDeCompensacion) : Decidable f.Conforme := by
  unfold FondoDeCompensacion.Conforme
  infer_instance

example : (⟨.gastosDeInversion, .cortesGenerales, true⟩ : FondoDeCompensacion).Conforme := by decide
example : ¬ (⟨.otrosGastos, .cortesGenerales, true⟩ : FondoDeCompensacion).Conforme := by decide
example : ¬ (⟨.gastosDeInversion, .gobierno, true⟩ : FondoDeCompensacion).Conforme := by decide

/-- Los recursos del Fondo de Compensación los distribuyen las Cortes Generales, no el Gobierno. -/
theorem el_fondo_lo_distribuyen_las_cortes (f : FondoDeCompensacion) (h : f.Conforme) :
    f.distribuidor = .cortesGenerales := h.2.1

/-- El Fondo de Compensación no puede destinarse a gastos corrientes. -/
theorem el_fondo_es_para_inversion :
    ¬ (⟨.otrosGastos, .cortesGenerales, true⟩ : FondoDeCompensacion).Conforme := by decide

end LeyEspanola.CE.TituloVIII
