import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.CE.Estructura

/-!
# Título VII. Economía y Hacienda (arts. 128-136)

Se formaliza:
* la reserva al sector público de recursos o servicios esenciales y la intervención de empresas
  ([CE 128.2]);
* la reserva de ley sobre la participación en la Seguridad Social ([CE 129.1]);
* la planificación económica: la ley que la autoriza y su elaboración por el Gobierno ([CE 131.1],
  [CE 131.2]);
* el régimen de los bienes de dominio público y comunales, los bienes de dominio público estatal y
  la reserva de ley sobre los patrimonios ([CE 132.1], [CE 132.2], [CE 132.3]);
* la potestad tributaria originaria del Estado, la de las Comunidades Autónomas y Corporaciones
  locales, los beneficios fiscales y el sometimiento del gasto a la ley ([CE 133.1], [CE 133.2],
  [CE 133.3], [CE 133.4]);
* los Presupuestos Generales del Estado: quién los elabora y aprueba, su carácter anual, el plazo
  de presentación, la prórroga automática, la facultad del Gobierno tras su aprobación, la
  conformidad del Gobierno para las enmiendas que aumenten el gasto y la prohibición de crear
  tributos ([CE 134.1] a [CE 134.7]);
* la estabilidad presupuestaria, los límites de déficit y de deuda, la prioridad absoluta del pago
  de la deuda y los supuestos excepcionales apreciados por el Congreso ([CE 135.1] a [CE 135.6]);
* el Tribunal de Cuentas: dependencia, censura de cuentas, informe anual, garantías de sus miembros
  y reserva de ley orgánica ([CE 136.1] a [CE 136.4]).

Interpretaciones:
* «Ley» en las reservas de los arts. 132.3, 133.1 y 133.3 es ley del Estado (`EsLeyEstatal`): la que
  aprueban las Cortes Generales, orgánica u ordinaria, no la ley autonómica, el decreto-ley ni el
  reglamento. El decreto legislativo, que tiene rango de ley (art. 82), se modela aparte con
  `TieneRangoDeLey`, porque su admisibilidad en cada materia la decide la ley de delegación. En el
  art. 129.1 el texto no atribuye la ley a un legislador concreto y vale la del Estado o la de la
  Comunidad, según el título competencial.
* El art. 134.3 dice «al menos tres meses antes de la expiración» y no da una cifra en días: la
  conversión de tres meses en días (entre 89 y 92 según el calendario) se recibe como parámetro
  `diasPorTresMeses`, no como constante. Lo mismo vale para los cinco meses del art. 161.2, que se
  formalizan en el Título IX.
* El art. 135.2 mide el déficit estructural en relación con el producto interior bruto; se modela
  como un número natural en décimas de punto del PIB, con el margen de la Unión Europea como
  `Option Nat` (el texto dice «en su caso») y el de la ley orgánica como dato. El apartado 2 solo
  rige desde 2020 según la disposición adicional única.3 de la reforma de 2011.
* El art. 135.2 exige a las Entidades Locales «equilibrio presupuestario», concepto que la
  Constitución no define: se modela como un dato booleano que fija la ley de desarrollo, y no se
  identifica con el déficit estructural cero.
* El art. 135.1 sujeta a todas las Administraciones Públicas, pero el 135.2 solo pone límites
  numéricos al Estado, a las Comunidades Autónomas y a las Entidades Locales; la Seguridad Social
  queda sujeta al principio de estabilidad sin límite cifrado en el texto.
* El art. 135.3 prohíbe enmendar los créditos de la deuda «mientras se ajusten a las condiciones de
  la ley de emisión»; fuera de ese supuesto el precepto no prohíbe la modificación.
* El art. 132.1 no declara que los bienes de dominio público «tengan» los principios de
  inalienabilidad, imprescriptibilidad e inembargabilidad: manda a la ley reguladora que se inspire
  en ellos y que regule la desafectación. Se modela ese mandato, no una cualidad absoluta de los
  bienes, y el precepto no se pronuncia sobre los bienes patrimoniales.
* El art. 132.2 remite a la ley la determinación de los bienes de dominio público estatal y enumera
  algunos «en todo caso»; se modela como que los enumerados lo son siempre y los demás solo si una
  ley los declara.

No formalizado:
- [CE 128.1] no formalizado: proclama que toda la riqueza del país está subordinada al interés general, sin regla comprobable.
- [CE 129.2] no formalizado: manda a los poderes públicos promover la participación en la empresa y fomentar las cooperativas, sin fijar una regla comprobable.
- [CE 130.1] no formalizado: manda atender a la modernización y desarrollo de los sectores económicos, sin fijar una regla comprobable.
- [CE 130.2] no formalizado: manda dispensar un tratamiento especial a las zonas de montaña, sin fijar una regla comprobable.
- [CE 136.2] no formalizado en parte: «sin perjuicio de su propia jurisdicción» reserva al Tribunal de Cuentas la función jurisdiccional de exigir responsabilidades; el modelo solo recoge el informe anual y no la enjuicia.
-/

namespace LeyEspanola.CE.TituloVII

open LeyEspanola

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 135.4: «catástrofes naturales, recesión económica o situaciones de emergencia
  extraordinaria que escapen al control del Estado y perjudiquen considerablemente la situación
  financiera ... del Estado». `true` = las dos condiciones («escapen al control del Estado» y
  «perjudiquen considerablemente») se exigen para las tres causas (lectura adoptada, que es la que
  sostiene el sentido de la excepción); `false` = se exigen solo para la emergencia extraordinaria,
  por la proximidad del relativo. -/
  condicionesDel1354ParaTodasLasCausas : Bool := true

/-! ## «Ley» en las reservas de este título -/

/-- «Ley» del Estado en las reservas del Título VII: la que aprueban las Cortes Generales, orgánica
u ordinaria ([CE 132.3], [CE 133.1], [CE 133.3]). -- ENLACE: CE arts. 81 y 82 (TituloIII.Leyes).

Interpretación: las reservas de los arts. 132.3, 133.1 y 133.3 se modelan como reserva de ley
formal, que es la lectura literal de «mediante ley» y de «en virtud de ley». Ni el decreto-ley ni el
decreto legislativo entran aquí, aunque el segundo tenga rango de ley (art. 82): su admisibilidad en
la materia la decide la ley de delegación. El Estatuto de Autonomía, que es ley orgánica estatal
(art. 81.2), se modela con constructor propio y tampoco se cuenta. -/
def EsLeyEstatal : TipoNorma → Prop
  | .leyOrganica => True
  | .leyOrdinaria => True
  | _ => False

instance : DecidablePred EsLeyEstatal := fun t => by
  cases t <;> simp only [EsLeyEstatal] <;> infer_instance

/-- «Ley» de la Comunidad: la que aprueba su Asamblea legislativa. -/
def EsLeyAutonomica : TipoNorma → Prop
  | .leyAutonomica => True
  | _ => False

instance : DecidablePred EsLeyAutonomica := fun t => by
  cases t <;> simp only [EsLeyAutonomica] <;> infer_instance

/-- Norma con rango de ley (arts. 82 y 86): el decreto legislativo y el decreto-ley lo tienen aunque
no sean ley formal. -/
def TieneRangoDeLey (t : TipoNorma) : Prop := t.rangoDeLey = true

instance (t : TipoNorma) : Decidable (TieneRangoDeLey t) :=
  inferInstanceAs (Decidable (_ = true))

example : EsLeyEstatal .leyOrdinaria := by decide
example : EsLeyEstatal .leyOrganica := by decide
example : ¬ EsLeyEstatal .decretoLey := by decide
example : EsLeyAutonomica .leyAutonomica := by decide
example : TieneRangoDeLey .decretoLegislativo := by decide
example : ¬ TieneRangoDeLey .reglamento := by decide

/-- Ni el decreto-ley ni el reglamento son «ley» a efectos de las reservas de este título: la ley que
éstas exigen es la que aprueban las Cortes. -/
theorem el_decreto_ley_no_es_ley_de_reserva :
    ¬ EsLeyEstatal .decretoLey ∧ ¬ EsLeyEstatal .reglamento := by
  decide

/-- La ley de la Comunidad no satisface las reservas que el texto atribuye a la ley del Estado: el
Patrimonio del Estado y el Patrimonio Nacional ([CE 132.3]) y la potestad originaria de establecer
tributos ([CE 133.1]) no se regulan por ley autonómica. -/
theorem la_ley_autonomica_no_satisface_la_reserva_estatal :
    ¬ EsLeyEstatal .leyAutonomica := by decide

/-! ## Iniciativa pública e intervención (art. 128.2) -/

/-- Medidas de intervención pública en la economía. -/
inductive MedidaEconomica where
  /-- Reserva al sector público de recursos o servicios esenciales. -/
  | reservaAlSectorPublico
  /-- Intervención de empresas. -/
  | intervencionDeEmpresas
  deriving Repr, DecidableEq

/-- Una decisión de intervención pública en la economía. -/
structure DecisionEconomica where
  medida : MedidaEconomica := .reservaAlSectorPublico
  /-- ¿Se adopta mediante ley? -/
  porLey : Bool := false
  /-- ¿Lo exige el interés general? (para la intervención de empresas). -/
  interesGeneral : Bool := false
  deriving Repr, DecidableEq

/-- [CE 128.2] Se reconoce la iniciativa pública en la actividad económica; mediante ley se podrá
reservar al sector público recursos o servicios esenciales, especialmente en caso de monopolio, y
acordar la intervención de empresas cuando así lo exigiere el interés general. Interpretación: el
«especialmente en caso de monopolio» es una orientación, no una condición; el interés general solo
se exige para la intervención. -/
def DecisionEconomica.Admisible (d : DecisionEconomica) : Prop :=
  d.porLey = true ∧ (d.medida = .reservaAlSectorPublico ∨ d.interesGeneral = true)

instance (d : DecisionEconomica) : Decidable d.Admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

example : DecisionEconomica.Admisible ⟨.reservaAlSectorPublico, true, false⟩ := by decide
example : DecisionEconomica.Admisible ⟨.intervencionDeEmpresas, true, true⟩ := by decide
example : ¬ DecisionEconomica.Admisible ⟨.intervencionDeEmpresas, true, false⟩ := by decide
example : ¬ DecisionEconomica.Admisible ⟨.reservaAlSectorPublico, false, true⟩ := by decide

/-- La intervención de empresas exige ley e interés general: sin interés general no cabe aunque
haya ley ([CE 128.2]). -/
theorem intervencion_sin_interes_general_no_cabe :
    ¬ DecisionEconomica.Admisible ⟨.intervencionDeEmpresas, true, false⟩ := by decide

/-- Y sin ley no cabe ni la reserva de recursos o servicios esenciales ([CE 128.2]). -/
theorem reserva_al_sector_publico_exige_ley :
    ¬ DecisionEconomica.Admisible ⟨.reservaAlSectorPublico, false, true⟩ := by decide

/-! ## Participación en la Seguridad Social (art. 129.1) -/

/-- [CE 129.1] La ley establecerá las formas de participación de los interesados en la Seguridad
Social y en la actividad de los organismos públicos cuya función afecte directamente a la calidad
de la vida o al bienestar general. Se formaliza la reserva de ley; las formas concretas son datos.
El precepto no atribuye esa ley a un legislador concreto: vale la del Estado y la de la Comunidad,
según el título competencial que resulte aplicable (arts. 148.1 y 149.1).

-- ENLACE: CE arts. 148.1 y 149.1 (TituloVIII) -/
def RegulaParticipacionSocial (t : TipoNorma) : Prop := EsLeyEstatal t ∨ EsLeyAutonomica t

instance (t : TipoNorma) : Decidable (RegulaParticipacionSocial t) :=
  inferInstanceAs (Decidable (EsLeyEstatal t ∨ EsLeyAutonomica t))

example : RegulaParticipacionSocial .leyOrdinaria := by decide
example : RegulaParticipacionSocial .leyAutonomica := by decide
example : ¬ RegulaParticipacionSocial .reglamento := by decide

/-! ## Planificación económica (art. 131) -/

/-- [CE 131.1] El Estado, mediante ley, podrá planificar la actividad económica general para
atender a las necesidades colectivas, equilibrar y armonizar el desarrollo regional y sectorial y
estimular el crecimiento de la renta y de la riqueza y su más justa distribución. La ley es la del
Estado: el precepto no llama a la Comunidad. -/
def PlanificacionAdmisible (t : TipoNorma) : Prop := EsLeyEstatal t

instance (t : TipoNorma) : Decidable (PlanificacionAdmisible t) :=
  inferInstanceAs (Decidable (EsLeyEstatal t))

example : PlanificacionAdmisible .leyOrdinaria := by decide
example : ¬ PlanificacionAdmisible .leyAutonomica := by decide
example : ¬ PlanificacionAdmisible .reglamento := by decide

/-- La planificación económica se autoriza por ley del Estado: ni la ley autonómica ni el reglamento
bastan ([CE 131.1]). -/
theorem la_planificacion_necesita_ley_del_estado :
    ¬ PlanificacionAdmisible .leyAutonomica := by decide

/-- Un proyecto de planificación económica. -/
structure ProyectoDePlanificacion where
  /-- Órgano que lo elabora. -/
  elabora : Organo := .gobierno
  /-- ¿Se han recibido las previsiones de las Comunidades Autónomas? -/
  conPrevisionesDeLasComunidades : Bool := false
  /-- ¿Se ha recabado el asesoramiento y colaboración de los sindicatos y organizaciones
  profesionales, empresariales y económicas? -/
  conAsesoramientoDeLosSindicatos : Bool := false
  deriving Repr, DecidableEq

/-- ¿Está constituido el Consejo del art. 131.2, cuya composición y funciones se desarrollan por
ley? -/
structure ConsejoDePlanificacion where
  /-- ¿Lo ha constituido el Gobierno? -/
  constituido : Bool := false
  /-- ¿Se han desarrollado por ley su composición y sus funciones? -/
  desarrolladoPorLey : Bool := false
  deriving Repr, DecidableEq

/-- [CE 131.2] A tal fin se constituirá un Consejo, cuya composición y funciones se desarrollarán
por ley. Es una obligación propia, distinta de la elaboración del proyecto. -/
def ConsejoDePlanificacion.Conforme (c : ConsejoDePlanificacion) : Prop :=
  c.constituido = true ∧ c.desarrolladoPorLey = true

instance (c : ConsejoDePlanificacion) : Decidable c.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 131.2] El Gobierno elaborará los proyectos de planificación, de acuerdo con las previsiones
que le sean suministradas por las Comunidades Autónomas y el asesoramiento y colaboración de los
sindicatos y otras organizaciones profesionales, empresariales y económicas.

Interpretación: «de acuerdo con» se lee como exigencia de que las previsiones autonómicas y el
asesoramiento sindical hayan estado presentes al elaborar el proyecto; el Consejo del precepto se
modela aparte, en `ConsejoDePlanificacion`, porque el texto lo quiere «a tal fin» y no como
requisito de validez del proyecto. -/
def ProyectoDePlanificacion.Conforme (p : ProyectoDePlanificacion) : Prop :=
  p.elabora = .gobierno ∧ p.conPrevisionesDeLasComunidades = true ∧
    p.conAsesoramientoDeLosSindicatos = true

instance (p : ProyectoDePlanificacion) : Decidable p.Conforme := by
  unfold ProyectoDePlanificacion.Conforme
  infer_instance

example : ProyectoDePlanificacion.Conforme ⟨.gobierno, true, true⟩ := by decide
example : ¬ ProyectoDePlanificacion.Conforme ⟨.cortesGenerales, true, true⟩ := by decide
example : ¬ ProyectoDePlanificacion.Conforme ⟨.gobierno, false, true⟩ := by decide
example : ¬ ProyectoDePlanificacion.Conforme ⟨.gobierno, true, false⟩ := by decide

/-- El proyecto de planificación lo elabora el Gobierno, no las Cámaras ([CE 131.2]). -/
theorem la_planificacion_la_elabora_el_gobierno :
    ¬ ProyectoDePlanificacion.Conforme ⟨.cortesGenerales, true, true⟩ := by decide

/-- Sin las previsiones de las Comunidades Autónomas no hay proyecto conforme: el art. 131.2 obliga
a elaborarlo de acuerdo con ellas ([CE 131.2]). -/
theorem sin_las_previsiones_autonomicas_no_hay_proyecto_conforme (p : ProyectoDePlanificacion)
    (h : p.conPrevisionesDeLasComunidades = false) : ¬ p.Conforme := by
  simp [ProyectoDePlanificacion.Conforme, h]

/-- Sin el asesoramiento y la colaboración de los sindicatos tampoco ([CE 131.2]). -/
theorem sin_el_asesoramiento_sindical_no_hay_proyecto_conforme (p : ProyectoDePlanificacion)
    (h : p.conAsesoramientoDeLosSindicatos = false) : ¬ p.Conforme := by
  simp [ProyectoDePlanificacion.Conforme, h]

/-- El Consejo del art. 131.2 se desarrolla por ley: sin ley que fije su composición y funciones no
está conforme ([CE 131.2]). -/
theorem el_consejo_del_131_2_se_desarrolla_por_ley (c : ConsejoDePlanificacion)
    (h : c.desarrolladoPorLey = false) : ¬ c.Conforme := by
  simp [ConsejoDePlanificacion.Conforme, h]

/-! ## Bienes de dominio público (art. 132) -/

/-- [CE 132.1] Clases de bienes a que se refiere el precepto: los de dominio público y los
comunales. El apartado no se pronuncia sobre los bienes patrimoniales. -/
inductive ClaseDeBien where
  | dominioPublico
  | comunal
  deriving Repr, DecidableEq

/-- Principios del régimen jurídico de los bienes de dominio público y comunales. -/
inductive Principio where
  | inalienabilidad
  | imprescriptibilidad
  | inembargabilidad
  deriving Repr, DecidableEq

/-- Los tres principios del art. 132.1. -/
def principiosDel132_1 : List Principio :=
  [.inalienabilidad, .imprescriptibilidad, .inembargabilidad]

/-- La ley que regula el régimen jurídico de los bienes de dominio público y comunales. -/
structure RegimenJuridicoDeBienes where
  /-- Principios en que se inspira la ley reguladora. -/
  leyInspiradaEn : List Principio := []
  /-- ¿Regula la ley la desafectación? -/
  regulaLaDesafectacion : Bool := false
  /-- Clase de bien cuyo régimen regula. -/
  clase : ClaseDeBien := .dominioPublico
  deriving Repr

/-- [CE 132.1] La ley regulará el régimen jurídico de los bienes de dominio público y de los
comunales inspirándose en los principios de inalienabilidad, imprescriptibilidad e
inembargabilidad, así como su desafectación.

Es un mandato al legislador, no una cualidad absoluta de los bienes: la inalienabilidad y la
inembargabilidad admiten las excepciones que la propia ley reguladora establece (la desafectación es
una de ellas). -/
def RegimenJuridicoDeBienes.Conforme (r : RegimenJuridicoDeBienes) : Prop :=
  principiosDel132_1.all (fun p => r.leyInspiradaEn.elem p) = true ∧
    r.regulaLaDesafectacion = true

instance (r : RegimenJuridicoDeBienes) : Decidable r.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : (⟨principiosDel132_1, true, .dominioPublico⟩ : RegimenJuridicoDeBienes).Conforme := by
  decide
example : (⟨principiosDel132_1, true, .comunal⟩ : RegimenJuridicoDeBienes).Conforme := by decide
example : ¬ (⟨[.inalienabilidad, .imprescriptibilidad], true, .dominioPublico⟩ :
    RegimenJuridicoDeBienes).Conforme := by decide
example : ¬ (⟨principiosDel132_1, false, .dominioPublico⟩ :
    RegimenJuridicoDeBienes).Conforme := by decide

/-- Una ley que regule los bienes de dominio público sin inspirarse en la inembargabilidad no cumple
el art. 132.1, aunque se inspire en los otros dos principios y regule la desafectación. -/
theorem sin_inembargabilidad_no_cumple_el_132_1 :
    ¬ (⟨[.inalienabilidad, .imprescriptibilidad], true, .dominioPublico⟩ :
        RegimenJuridicoDeBienes).Conforme := by
  decide

/-- El precepto manda regular la desafectación: una ley que solo fije los principios no lo cumple
([CE 132.1]). -/
theorem la_ley_debe_regular_la_desafectacion (r : RegimenJuridicoDeBienes)
    (h : r.regulaLaDesafectacion = false) : ¬ r.Conforme := by
  simp [RegimenJuridicoDeBienes.Conforme, h]

/-- Bienes que el art. 132.2 declara de dominio público estatal en todo caso, y el resto. -/
inductive BienDemarcacion where
  | zonaMaritimoTerrestre
  | playas
  | marTerritorial
  | recursosZonaEconomica
  | plataformaContinental
  /-- Cualquier otro bien. -/
  | otro
  deriving Repr, DecidableEq

/-- Clasificación de un bien a efectos del art. 132.2. -/
structure ClasificacionDeBien where
  bien : BienDemarcacion := .otro
  /-- ¿Lo ha declarado la ley bien de dominio público estatal? (solo para los no enumerados). -/
  determinadoPorLey : Bool := false
  deriving Repr, DecidableEq

/-- [CE 132.2] Son bienes de dominio público estatal los que determine la ley y, en todo caso, la
zona marítimo-terrestre, las playas, el mar territorial y los recursos naturales de la zona
económica y la plataforma continental. -/
def ClasificacionDeBien.DominioPublicoEstatal (c : ClasificacionDeBien) : Prop :=
  c.bien ≠ .otro ∨ c.determinadoPorLey = true

instance (c : ClasificacionDeBien) : Decidable c.DominioPublicoEstatal :=
  inferInstanceAs (Decidable (_ ∨ _))

example : ClasificacionDeBien.DominioPublicoEstatal ⟨.playas, false⟩ := by decide
example : ¬ ClasificacionDeBien.DominioPublicoEstatal ⟨.otro, false⟩ := by decide
example : ClasificacionDeBien.DominioPublicoEstatal ⟨.otro, true⟩ := by decide

/-- Las playas son de dominio público estatal sin necesidad de declaración legal ([CE 132.2]). -/
theorem las_playas_son_de_dominio_publico_estatal :
    ClasificacionDeBien.DominioPublicoEstatal ⟨.playas, false⟩ := by decide

/-- Un bien no enumerado no es de dominio público estatal si la ley no lo declara ([CE 132.2]). -/
theorem un_bien_no_enumerado_necesita_ley :
    ¬ ClasificacionDeBien.DominioPublicoEstatal ⟨.otro, false⟩ := by decide

/-- [CE 132.3] Por ley se regularán el Patrimonio del Estado y el Patrimonio Nacional, su
administración, defensa y conservación. La ley es la del Estado: el precepto no llama a la ley de
la Comunidad. -/
def RegulaPatrimonios (t : TipoNorma) : Prop := EsLeyEstatal t

instance (t : TipoNorma) : Decidable (RegulaPatrimonios t) :=
  inferInstanceAs (Decidable (EsLeyEstatal t))

example : RegulaPatrimonios .leyOrganica := by decide
example : ¬ RegulaPatrimonios .leyAutonomica := by decide
example : ¬ RegulaPatrimonios .reglamento := by decide

/-- El Patrimonio del Estado y el Patrimonio Nacional no se regulan por ley autonómica
([CE 132.3]). -/
theorem el_patrimonio_del_estado_no_se_regula_por_ley_autonomica :
    ¬ RegulaPatrimonios .leyAutonomica := by decide

/-! ## Potestad tributaria y gasto público (art. 133) -/

/-- Sujetos con potestad tributaria. -/
inductive SujetoTributario where
  | estado
  | comunidadAutonoma
  | corporacionLocal
  deriving Repr, DecidableEq

/-- [CE 133.1] La potestad originaria para establecer los tributos corresponde exclusivamente al
Estado, mediante ley. La ley es la del Estado. -/
def PotestadOriginaria (s : SujetoTributario) (t : TipoNorma) : Prop :=
  s = .estado ∧ EsLeyEstatal t

instance (s : SujetoTributario) (t : TipoNorma) : Decidable (PotestadOriginaria s t) :=
  inferInstanceAs (Decidable (s = .estado ∧ EsLeyEstatal t))

example : PotestadOriginaria .estado .leyOrdinaria := by decide
example : ¬ PotestadOriginaria .estado .reglamento := by decide
example : ¬ PotestadOriginaria .comunidadAutonoma .leyAutonomica := by decide

/-- La potestad originaria es del Estado y solo se ejerce mediante ley: ni las Comunidades
Autónomas ni las Corporaciones locales la tienen ([CE 133.1]). -/
theorem solo_el_estado_tiene_potestad_tributaria_originaria (s : SujetoTributario)
    (h : s ≠ .estado) (t : TipoNorma) : ¬ PotestadOriginaria s t := by
  rintro ⟨hs, _⟩
  exact h hs

/-- Un reglamento no puede establecer tributos ([CE 133.1]). -/
theorem un_reglamento_no_establece_tributos : ¬ PotestadOriginaria .estado .reglamento := by decide

/-- La potestad originaria de establecer tributos no se ejerce por ley de la Comunidad ([CE 133.1]).
-/
theorem el_estado_no_establece_tributos_por_ley_autonomica :
    ¬ PotestadOriginaria .estado .leyAutonomica := by decide

/-- [CE 133.2] Las Comunidades Autónomas y las Corporaciones locales podrán establecer y exigir
tributos, de acuerdo con la Constitución y las leyes. -/
def PotestadDerivada (s : SujetoTributario) (deAcuerdoConLaConstitucionYLasLeyes : Bool) : Prop :=
  s ≠ .estado ∧ deAcuerdoConLaConstitucionYLasLeyes = true

instance (s : SujetoTributario) (b : Bool) : Decidable (PotestadDerivada s b) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : PotestadDerivada .comunidadAutonoma true := by decide
example : ¬ PotestadDerivada .comunidadAutonoma false := by decide
example : ¬ PotestadDerivada .estado true := by decide

/-- Las Comunidades Autónomas y las Corporaciones locales pueden establecer tributos, pero no al
margen de la Constitución y las leyes ([CE 133.2]). -/
theorem los_entes_territoriales_no_establecen_tributos_al_margen_de_la_ley :
    ¬ PotestadDerivada .corporacionLocal false := by decide

/-- Un beneficio fiscal que afecte a los tributos del Estado. -/
structure BeneficioFiscal where
  /-- ¿Afecta a tributos del Estado? -/
  afectaATributosDelEstado : Bool := false
  /-- Norma que lo establece. -/
  establecidoPor : TipoNorma := .leyOrdinaria
  deriving Repr, DecidableEq

/-- [CE 133.3] Todo beneficio fiscal que afecte a los tributos del Estado deberá establecerse en
virtud de ley del Estado. -/
def BeneficioFiscal.Valido (b : BeneficioFiscal) : Prop :=
  b.afectaATributosDelEstado = false ∨ EsLeyEstatal b.establecidoPor

instance (b : BeneficioFiscal) : Decidable b.Valido :=
  inferInstanceAs (Decidable (_ ∨ _))

example : BeneficioFiscal.Valido ⟨true, .leyOrganica⟩ := by decide
example : ¬ BeneficioFiscal.Valido ⟨true, .reglamento⟩ := by decide
example : ¬ BeneficioFiscal.Valido ⟨true, .leyAutonomica⟩ := by decide
example : BeneficioFiscal.Valido ⟨false, .reglamento⟩ := by decide

/-- Un reglamento no puede establecer un beneficio fiscal que afecte a los tributos del Estado
([CE 133.3]). -/
theorem un_beneficio_fiscal_sobre_tributos_del_estado_necesita_ley :
    ¬ BeneficioFiscal.Valido ⟨true, .reglamento⟩ := by decide

/-- Actuación financiera de una administración pública. -/
structure ActuacionFinanciera where
  /-- ¿Contrae obligaciones financieras o realiza gastos? -/
  contraeObligacionORelizaGasto : Bool := true
  /-- ¿Se ajusta a las leyes? -/
  deAcuerdoConLasLeyes : Bool := false
  deriving Repr, DecidableEq

/-- [CE 133.4] Las administraciones públicas sólo podrán contraer obligaciones financieras y
realizar gastos de acuerdo con las leyes. -/
def ActuacionFinanciera.Admisible (a : ActuacionFinanciera) : Prop :=
  a.deAcuerdoConLasLeyes = true

instance (a : ActuacionFinanciera) : Decidable a.Admisible :=
  inferInstanceAs (Decidable (_ = _))

example : ActuacionFinanciera.Admisible ⟨true, true⟩ := by decide
example : ¬ ActuacionFinanciera.Admisible ⟨true, false⟩ := by decide

/-- Una administración pública no puede gastar al margen de las leyes ([CE 133.4]). -/
theorem sin_ley_no_hay_gasto :
    ¬ ActuacionFinanciera.Admisible ⟨true, false⟩ := by decide

/-! ## Presupuestos Generales del Estado (art. 134) -/

/-- [CE 134.1] Corresponde al Gobierno la elaboración de los Presupuestos Generales del Estado y a
las Cortes Generales su examen, enmienda y aprobación. -/
def ElaboraLosPresupuestos : Organo → Prop
  | .gobierno => True
  | _ => False

instance : DecidablePred ElaboraLosPresupuestos := fun o => by
  cases o <;> simp only [ElaboraLosPresupuestos] <;> infer_instance

/-- [CE 134.1] Las Cortes Generales examinan, enmiendan y aprueban los Presupuestos. -/
def ExaminaYAaprueba : Organo → Prop
  | .cortesGenerales => True
  | _ => False

instance : DecidablePred ExaminaYAaprueba := fun o => by
  cases o <;> simp only [ExaminaYAaprueba] <;> infer_instance

example : ElaboraLosPresupuestos .gobierno := by decide
example : ¬ ExaminaYAaprueba .gobierno := by decide
example : ExaminaYAaprueba .cortesGenerales := by decide

/-- El Gobierno elabora los Presupuestos y las Cortes los aprueban: ninguno hace lo del otro
([CE 134.1]). -/
theorem el_gobierno_no_aprueba_los_presupuestos :
    ElaboraLosPresupuestos .gobierno ∧ ¬ ExaminaYAaprueba .gobierno := by
  decide

/-- Los Presupuestos Generales del Estado. -/
structure Presupuestos where
  /-- Periodicidad. -/
  periodicidad : Plazo := Plazo.anios 1
  /-- ¿Incluye la totalidad de los gastos del sector público estatal? -/
  incluyeTodosLosGastos : Bool := false
  /-- ¿Incluye la totalidad de los ingresos del sector público estatal? -/
  incluyeTodosLosIngresos : Bool := false
  /-- ¿Consigna el importe de los beneficios fiscales que afectan a los tributos del Estado? -/
  consignaBeneficiosFiscales : Bool := false
  deriving Repr, DecidableEq

/-- [CE 134.2] ¿Es anual este plazo? El carácter anual no depende de la unidad con que se escriba:
un año y doce meses son la misma periodicidad. -/
def esPlazoAnual (p : Plazo) : Prop :=
  (p.unidad = .anios ∧ p.cantidad = 1) ∨ (p.unidad = .meses ∧ p.cantidad = 12)

instance (p : Plazo) : Decidable (esPlazoAnual p) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [CE 134.2] Los Presupuestos Generales del Estado tendrán carácter anual, incluirán la totalidad
de los gastos e ingresos del sector público estatal y en ellos se consignará el importe de los
beneficios fiscales que afecten a los tributos del Estado. -/
def Presupuestos.Conforme (p : Presupuestos) : Prop :=
  esPlazoAnual p.periodicidad ∧ p.incluyeTodosLosGastos = true ∧
    p.incluyeTodosLosIngresos = true ∧ p.consignaBeneficiosFiscales = true

instance (p : Presupuestos) : Decidable p.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Presupuestos completos. -/
def Presupuestos.Completos : Presupuestos :=
  { periodicidad := Plazo.anios 1, incluyeTodosLosGastos := true, incluyeTodosLosIngresos := true,
    consignaBeneficiosFiscales := true }

example : Presupuestos.Completos.Conforme := by decide
/-- Unos presupuestos con periodicidad bienal. -/
def presupuestosBienales : Presupuestos :=
  { Presupuestos.Completos with periodicidad := Plazo.anios 2 }

example : ¬ presupuestosBienales.Conforme := by decide

/-- Unos presupuestos bianuales no son los del art. 134.2, que exige carácter anual. -/
theorem los_presupuestos_son_anuales : ¬ presupuestosBienales.Conforme := by decide

/-- Presentación de los Presupuestos ante el Congreso y día en que expiran los del año anterior. -/
structure Presentacion where
  /-- Cámara ante la que se presentan. -/
  ante : Camara := .congreso
  /-- Día de la presentación. -/
  diaDePresentacion : Dia := 0
  /-- Día en que expiran los Presupuestos del año anterior. -/
  diaDeExpiracion : Dia := 0
  deriving Repr, DecidableEq

/-- [CE 134.3] El Gobierno deberá presentar ante el Congreso de los Diputados los Presupuestos
Generales del Estado al menos tres meses antes de la expiración de los del año anterior.

El texto no da la duración de tres meses en días (entre 89 y 92 según el calendario), así que la
conversión entra como parámetro `diasPorTresMeses` en lugar de fijarse en una cifra. -/
def Presentacion.EnPlazo (diasPorTresMeses : Nat) (p : Presentacion) : Prop :=
  p.ante = .congreso ∧ p.diaDePresentacion + diasPorTresMeses ≤ p.diaDeExpiracion

instance (diasPorTresMeses : Nat) (p : Presentacion) :
    Decidable (p.EnPlazo diasPorTresMeses) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Presentacion.EnPlazo 92 ⟨.congreso, 0, 92⟩ := by decide
example : ¬ Presentacion.EnPlazo 92 ⟨.congreso, 0, 91⟩ := by decide
example : ¬ Presentacion.EnPlazo 92 ⟨.senado, 0, 120⟩ := by decide
/-- Con la conversión de 92 días, presentar con 90 de antelación no basta: el umbral no se fija en
90. -/
example : ¬ Presentacion.EnPlazo 92 ⟨.congreso, 0, 90⟩ := by decide

/-- Presentar los Presupuestos ante el Senado no cumple el art. 134.3, que los quiere ante el
Congreso. -/
theorem hay_que_presentarlos_ante_el_congreso :
    ¬ Presentacion.EnPlazo 92 ⟨.senado, 0, 120⟩ := by decide

/-- Presentados con menos antelación que la conversión que se adopte, los Presupuestos no cumplen el
plazo de tres meses ([CE 134.3]). -/
theorem menos_de_tres_meses_no_basta (diasPorTresMeses : Nat) (p : Presentacion)
    (h : p.diaDePresentacion + diasPorTresMeses > p.diaDeExpiracion) :
    ¬ p.EnPlazo diasPorTresMeses := by
  intro hc
  exact absurd hc.2 (Nat.not_le.mpr h)

/-- Vigencia de los Presupuestos al comenzar el ejercicio. -/
inductive Vigencia where
  /-- Se aprueban los nuevos antes del primer día del ejercicio. -/
  | nuevos
  /-- Se prorrogan automáticamente los del ejercicio anterior. -/
  | prorrogadosLosAnteriores
  deriving Repr, DecidableEq

/-- [CE 134.4] Si la Ley de Presupuestos no se aprueba antes del primer día del ejercicio económico
correspondiente, se consideran automáticamente prorrogados los Presupuestos del ejercicio anterior
hasta la aprobación de los nuevos. -/
def vigencia (aprobadaAntesDelPrimerDia : Bool) : Vigencia :=
  if aprobadaAntesDelPrimerDia then .nuevos else .prorrogadosLosAnteriores

example : vigencia true = .nuevos := by decide
example : vigencia false = .prorrogadosLosAnteriores := by decide

/-- Sin ley de presupuestos rigen los del ejercicio anterior: la prórroga es automática
([CE 134.4]). -/
theorem sin_presupuestos_nuevos_rigen_los_anteriores :
    vigencia false = .prorrogadosLosAnteriores := by decide

/-- Nunca hay un ejercicio sin presupuestos: o los nuevos o los prorrogados ([CE 134.4]). -/
theorem nunca_hay_ejercicio_sin_presupuestos (aprobada : Bool) :
    vigencia aprobada = .nuevos ∨ vigencia aprobada = .prorrogadosLosAnteriores := by
  cases aprobada <;> decide

/-- Clases de iniciativa parlamentaria sobre el gasto y los ingresos. -/
inductive ClaseDeIniciativa where
  /-- Proyecto de ley: lo presenta el Gobierno. -/
  | proyectoDeLey
  /-- Proposición de ley. -/
  | proposicionDeLey
  /-- Enmienda a un texto en tramitación. -/
  | enmienda
  deriving Repr, DecidableEq

/-- Una iniciativa con efectos presupuestarios. -/
structure Iniciativa where
  clase : ClaseDeIniciativa := .enmienda
  /-- ¿Están aprobados los Presupuestos del ejercicio? -/
  presupuestosAprobados : Bool := false
  /-- ¿Supone aumento de los créditos? -/
  aumentaCreditos : Bool := false
  /-- ¿Supone disminución de los ingresos presupuestarios? -/
  disminuyeIngresos : Bool := false
  /-- ¿Ha dado su conformidad el Gobierno? -/
  conformidadDelGobierno : Bool := false
  deriving Repr, DecidableEq

/-- [CE 134.6] Toda proposición o enmienda que suponga aumento de los créditos o disminución de los
ingresos presupuestarios requiere la conformidad del Gobierno para su tramitación. -/
def Iniciativa.RequiereConformidadDelGobierno (i : Iniciativa) : Prop :=
  i.clase ≠ .proyectoDeLey ∧ (i.aumentaCreditos = true ∨ i.disminuyeIngresos = true)

instance (i : Iniciativa) : Decidable i.RequiereConformidadDelGobierno :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Un proyecto de ley del Gobierno que aumenta el gasto. -/
def proyectoDeLeyDelGobierno : Iniciativa := ⟨.proyectoDeLey, true, true, false, false⟩

example : (⟨.enmienda, true, true, false, false⟩ : Iniciativa).RequiereConformidadDelGobierno := by
  decide
example :
    ¬ (⟨.enmienda, true, false, false, false⟩ : Iniciativa).RequiereConformidadDelGobierno := by
  decide
example : ¬ proyectoDeLeyDelGobierno.RequiereConformidadDelGobierno := by decide

/-- [CE 134.6] Una iniciativa es tramitable si, cuando requiere conformidad del Gobierno, la tiene.
-/
def Iniciativa.Tramitable (i : Iniciativa) : Prop :=
  i.RequiereConformidadDelGobierno → i.conformidadDelGobierno = true

instance (i : Iniciativa) : Decidable i.Tramitable := inferInstanceAs (Decidable (_ → _))

/-- [CE 134.5] Aprobados los Presupuestos Generales del Estado, el Gobierno podrá presentar
proyectos de ley que impliquen aumento del gasto público o disminución de los ingresos
correspondientes al mismo ejercicio presupuestario.

El precepto faculta; no prohíbe presentar proyectos de ley antes ni de otro contenido, así que el
predicado se llama por lo que habilita y no por lo que excluye. -/
def Iniciativa.HabilitadaPorEl1345 (i : Iniciativa) : Prop :=
  i.clase = .proyectoDeLey ∧ i.presupuestosAprobados = true ∧
    (i.aumentaCreditos = true ∨ i.disminuyeIngresos = true)

instance (i : Iniciativa) : Decidable i.HabilitadaPorEl1345 := by
  unfold Iniciativa.HabilitadaPorEl1345
  infer_instance

example : proyectoDeLeyDelGobierno.HabilitadaPorEl1345 := by decide
example : ¬ (⟨.enmienda, true, true, false, false⟩ : Iniciativa).HabilitadaPorEl1345 := by decide
example : ¬ (⟨.proyectoDeLey, false, true, false, false⟩ : Iniciativa).HabilitadaPorEl1345 := by
  decide
/-- Un proyecto del Gobierno que no aumenta el gasto ni disminuye los ingresos no es de los del
art. 134.5. -/
example : ¬ (⟨.proyectoDeLey, true, false, false, false⟩ : Iniciativa).HabilitadaPorEl1345 := by
  decide

example : Iniciativa.Tramitable ⟨.enmienda, true, true, false, true⟩ := by decide
example : ¬ Iniciativa.Tramitable ⟨.enmienda, true, true, false, false⟩ := by decide
example : Iniciativa.Tramitable ⟨.proyectoDeLey, true, true, false, false⟩ := by decide
example : Iniciativa.Tramitable ⟨.enmienda, true, false, false, false⟩ := by decide

/-- Una enmienda que aumenta el gasto sin la conformidad del Gobierno no se puede tramitar
([CE 134.6]). -/
theorem enmienda_que_aumenta_el_gasto_sin_conformidad_no_se_tramita :
    ¬ Iniciativa.Tramitable ⟨.enmienda, true, true, false, false⟩ := by decide

/-- Una proposición de ley que disminuye los ingresos tampoco, sin conformidad del Gobierno
([CE 134.6]). -/
theorem proposicion_que_disminuye_ingresos_sin_conformidad_no_se_tramita :
    ¬ Iniciativa.Tramitable ⟨.proposicionDeLey, true, false, true, false⟩ := by decide

/-- El proyecto de ley del Gobierno no necesita conformidad de sí mismo: la exigencia del art.
134.6 alcanza a proposiciones y enmiendas ([CE 134.6]). -/
theorem el_proyecto_del_gobierno_no_necesita_conformidad :
    Iniciativa.Tramitable ⟨.proyectoDeLey, true, true, false, false⟩ := by decide

/-- Sin los Presupuestos aprobados no se da el supuesto del art. 134.5: la facultad de presentar
proyectos que aumenten el gasto del mismo ejercicio presupone que se hayan aprobado ([CE 134.5]). -/
theorem sin_presupuestos_aprobados_no_hay_facultad_del_134_5 :
    ¬ (⟨.proyectoDeLey, false, true, false, false⟩ : Iniciativa).HabilitadaPorEl1345 := by
  decide

/-- Una ley de presupuestos y sus efectos sobre los tributos. -/
structure LeyDePresupuestos where
  /-- ¿Crea tributos? -/
  creaTributos : Bool := false
  /-- ¿Modifica tributos? -/
  modificaTributos : Bool := false
  /-- ¿Una ley tributaria sustantiva lo prevé? -/
  leyTributariaSustantivaLoPreve : Bool := false
  deriving Repr, DecidableEq

/-- [CE 134.7] La Ley de Presupuestos no puede crear tributos. Podrá modificarlos cuando una ley
tributaria sustantiva así lo prevea. -/
def LeyDePresupuestos.Conforme (l : LeyDePresupuestos) : Prop :=
  l.creaTributos = false ∧ (l.modificaTributos = false ∨ l.leyTributariaSustantivaLoPreve = true)

instance (l : LeyDePresupuestos) : Decidable l.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : LeyDePresupuestos.Conforme ⟨false, true, true⟩ := by decide
example : ¬ LeyDePresupuestos.Conforme ⟨true, false, false⟩ := by decide
example : ¬ LeyDePresupuestos.Conforme ⟨false, true, false⟩ := by decide

/-- La Ley de Presupuestos no puede crear tributos ([CE 134.7]). -/
theorem la_ley_de_presupuestos_no_crea_tributos :
    ¬ LeyDePresupuestos.Conforme ⟨true, false, true⟩ := by decide

/-- Modificar tributos exige que lo prevea una ley tributaria sustantiva ([CE 134.7]). -/
theorem modificar_tributos_exige_ley_sustantiva :
    ¬ LeyDePresupuestos.Conforme ⟨false, true, false⟩ := by decide

/-! ## Estabilidad presupuestaria y deuda pública (art. 135) -/

/-- Administraciones Públicas a efectos del art. 135. -/
inductive AdministracionPublica where
  | estado
  | comunidadAutonoma
  | entidadLocal
  | seguridadSocial
  deriving Repr, DecidableEq

/-- Una actuación de una administración pública a efectos de la estabilidad presupuestaria. -/
structure ActuacionEconomica where
  administracion : AdministracionPublica := .estado
  /-- ¿Se adecúa al principio de estabilidad presupuestaria? -/
  adecuadaAEstabilidad : Bool := false
  deriving Repr, DecidableEq

/-- [CE 135.1] Todas las Administraciones Públicas adecuarán sus actuaciones al principio de
estabilidad presupuestaria. -/
def ActuacionEconomica.Conforme (a : ActuacionEconomica) : Prop :=
  a.adecuadaAEstabilidad = true

instance (a : ActuacionEconomica) : Decidable a.Conforme :=
  inferInstanceAs (Decidable (_ = _))

example : ActuacionEconomica.Conforme ⟨.entidadLocal, true⟩ := by decide
example : ¬ ActuacionEconomica.Conforme ⟨.entidadLocal, false⟩ := by decide

/-- La estabilidad presupuestaria obliga a todas las Administraciones Públicas: ninguna queda
exenta por razón de su nivel de gobierno ([CE 135.1]). -/
theorem estabilidad_obliga_a_todas_las_administraciones (a : AdministracionPublica) :
    ¬ ActuacionEconomica.Conforme ⟨a, false⟩ := by
  simp [ActuacionEconomica.Conforme]

/-- Situación presupuestaria de una administración. -/
structure SituacionPresupuestaria where
  administracion : AdministracionPublica := .estado
  /-- Déficit estructural en décimas de punto del PIB (0 = equilibrio o superávit). -/
  deficitEstructural : Nat := 0
  /-- Déficit estructural máximo permitido por la ley orgánica del art. 135.2, en las mismas
  unidades. -/
  margenDeLaLeyOrganica : Nat := 0
  /-- Margen establecido, en su caso, por la Unión Europea para sus Estados miembros, en las mismas
  unidades. `none` si la Unión no ha fijado margen. -/
  margenDeLaUnionEuropea : Option Nat := none
  /-- Norma que ha fijado el déficit estructural máximo permitido. -/
  normaQueFijaElDeficit : TipoNorma := .leyOrganica
  /-- ¿Presenta la Entidad Local equilibrio presupuestario, en el sentido que fije la ley de
  desarrollo? -/
  equilibrioPresupuestario : Bool := false
  deriving Repr, DecidableEq

/-- [CE 135.2] Margen de déficit aplicable: el de la ley orgánica y, si la Unión Europea ha
establecido uno, el menor de los dos. -/
def SituacionPresupuestaria.margenAplicable (s : SituacionPresupuestaria) : Nat :=
  match s.margenDeLaUnionEuropea with
  | none => s.margenDeLaLeyOrganica
  | some m => min m s.margenDeLaLeyOrganica

/-- [CE 135.2] Una ley orgánica fija el déficit estructural máximo permitido al Estado y a las
Comunidades Autónomas. -/
def FijaElDeficitMaximo (t : TipoNorma) : Prop := t = .leyOrganica

instance (t : TipoNorma) : Decidable (FijaElDeficitMaximo t) :=
  inferInstanceAs (Decidable (_ = _))

example : FijaElDeficitMaximo .leyOrganica := by decide
example : ¬ FijaElDeficitMaximo .leyOrdinaria := by decide

/-- [CE 135.2] El Estado y las Comunidades Autónomas no podrán incurrir en un déficit estructural
que supere los márgenes establecidos, en su caso, por la Unión Europea para sus Estados miembros;
una ley orgánica fija el déficit estructural máximo permitido en relación con el producto interior
bruto. Las Entidades Locales deberán presentar equilibrio presupuestario.

Interpretación: el «equilibrio presupuestario» de las Entidades Locales no se identifica con el
déficit estructural nulo —la Constitución no lo define— y se registra como dato que fija la ley de
desarrollo. El margen solo es exigible si lo ha fijado una ley orgánica, como el propio apartado
dispone. El apartado 2 rige desde 2020 según la disposición adicional única.3 de la reforma de 2011.
-/
def SituacionPresupuestaria.Conforme (s : SituacionPresupuestaria) : Prop :=
  ((s.administracion = .estado ∨ s.administracion = .comunidadAutonoma) →
      FijaElDeficitMaximo s.normaQueFijaElDeficit ∧
        s.deficitEstructural ≤ s.margenAplicable) ∧
    (s.administracion = .entidadLocal → s.equilibrioPresupuestario = true)

instance (s : SituacionPresupuestaria) : Decidable s.Conforme := by
  unfold SituacionPresupuestaria.Conforme
  infer_instance

example : SituacionPresupuestaria.Conforme
    { administracion := .estado, deficitEstructural := 30, margenDeLaLeyOrganica := 30 } := by
  decide
example : ¬ SituacionPresupuestaria.Conforme
    { administracion := .estado, deficitEstructural := 31, margenDeLaLeyOrganica := 30 } := by
  decide
example : ¬ SituacionPresupuestaria.Conforme
    { administracion := .estado, deficitEstructural := 10, margenDeLaLeyOrganica := 30,
      margenDeLaUnionEuropea := some 5 } := by
  decide
example : SituacionPresupuestaria.Conforme
    { administracion := .estado, deficitEstructural := 5, margenDeLaLeyOrganica := 30,
      margenDeLaUnionEuropea := some 5 } := by
  decide
example : ¬ SituacionPresupuestaria.Conforme
    { administracion := .estado, deficitEstructural := 10, margenDeLaLeyOrganica := 30,
      normaQueFijaElDeficit := .leyOrdinaria } := by
  decide
example : ¬ ({ administracion := .entidadLocal, deficitEstructural := 0 } :
    SituacionPresupuestaria).Conforme := by decide
example : ({ administracion := .entidadLocal, equilibrioPresupuestario := true } :
    SituacionPresupuestaria).Conforme := by decide

/-- Una Entidad Local que no presente equilibrio presupuestario no cumple el art. 135.2. -/
theorem las_entidades_locales_necesitan_equilibrio (s : SituacionPresupuestaria)
    (h : s.administracion = .entidadLocal) (h2 : s.equilibrioPresupuestario = false) :
    ¬ s.Conforme := by
  intro hc
  have := hc.2 h
  simp [h2] at this

/-- El Estado no puede superar el margen de déficit estructural ([CE 135.2]). -/
theorem el_estado_no_supera_el_margen_de_deficit :
    ¬ SituacionPresupuestaria.Conforme
      { administracion := .estado, deficitEstructural := 31, margenDeLaLeyOrganica := 30 } := by
  decide

/-- El margen de la Unión Europea aprieta el de la ley orgánica: con un margen europeo de 5, un
déficit de 10 no es conforme aunque la ley orgánica permita 30 ([CE 135.2]). -/
theorem el_margen_europeo_es_un_limite (s : SituacionPresupuestaria) (m : Nat)
    (ha : s.administracion = .estado) (heu : s.margenDeLaUnionEuropea = some m)
    (h : m < s.deficitEstructural) : ¬ s.Conforme := by
  intro hc
  have hle : s.deficitEstructural ≤ s.margenAplicable := (hc.1 (Or.inl ha)).2
  simp [SituacionPresupuestaria.margenAplicable, heu] at hle
  omega

/-- El déficit máximo lo fija una ley orgánica: si lo fija una ley ordinaria, el margen no es
exigible y la situación no es conforme ([CE 135.2]). -/
theorem el_margen_de_deficit_exige_ley_organica (s : SituacionPresupuestaria)
    (ha : s.administracion = .estado) (hn : s.normaQueFijaElDeficit ≠ .leyOrganica) :
    ¬ s.Conforme := by
  intro hc
  exact hn (hc.1 (Or.inl ha)).1

/-- Emisión de deuda o concertación de crédito por una administración. -/
structure EmisionDeDeuda where
  administracion : AdministracionPublica := .estado
  /-- ¿Está autorizada por ley? -/
  autorizadaPorLey : Bool := false
  deriving Repr, DecidableEq

/-- [CE 135.3] El Estado y las Comunidades Autónomas habrán de estar autorizados por ley para
emitir deuda pública o contraer crédito. -/
def EmisionDeDeuda.Autorizada (e : EmisionDeDeuda) : Prop :=
  (e.administracion = .estado ∨ e.administracion = .comunidadAutonoma) →
    e.autorizadaPorLey = true

instance (e : EmisionDeDeuda) : Decidable e.Autorizada :=
  inferInstanceAs (Decidable (_ → _))

example : EmisionDeDeuda.Autorizada ⟨.estado, true⟩ := by decide
example : ¬ EmisionDeDeuda.Autorizada ⟨.estado, false⟩ := by decide
example : ¬ EmisionDeDeuda.Autorizada ⟨.comunidadAutonoma, false⟩ := by decide

/-- Ni el Estado ni las Comunidades Autónomas emiten deuda sin autorización legal ([CE 135.3]). -/
theorem sin_ley_no_hay_deuda :
    ¬ EmisionDeDeuda.Autorizada ⟨.estado, false⟩ ∧
      ¬ EmisionDeDeuda.Autorizada ⟨.comunidadAutonoma, false⟩ := by
  decide

/-- Clases de crédito presupuestario a efectos de la deuda. -/
inductive ClaseDeCredito where
  /-- Créditos para satisfacer los intereses y el capital de la deuda pública. -/
  | interesesYCapitalDeDeuda
  /-- Cualquier otro gasto. -/
  | otrosGastos
  deriving Repr, DecidableEq

/-- Un crédito presupuestario. -/
structure Credito where
  clase : ClaseDeCredito := .otrosGastos
  /-- ¿Se ajusta a las condiciones de la ley de emisión? -/
  ajustadoALaLeyDeEmision : Bool := true
  deriving Repr, DecidableEq

/-- Partidas del estado de gastos de los presupuestos. -/
abbrev EstadoDeGastos := List ClaseDeCredito

/-- [CE 135.3] Los créditos para satisfacer los intereses y el capital de la deuda pública se
entienden siempre incluidos en el estado de gastos de los presupuestos: un estado de gastos que los
omita no es conforme. -/
def incluyeElCreditoDeLaDeuda (e : EstadoDeGastos) : Prop :=
  e.elem .interesesYCapitalDeDeuda = true

instance (e : EstadoDeGastos) : Decidable (incluyeElCreditoDeLaDeuda e) :=
  inferInstanceAs (Decidable (_ = true))

example : incluyeElCreditoDeLaDeuda [.otrosGastos, .interesesYCapitalDeDeuda] := by decide
example : ¬ incluyeElCreditoDeLaDeuda [.otrosGastos] := by decide

/-- Un estado de gastos que omita los intereses y el capital de la deuda no cumple el art. 135.3,
por muchas otras partidas que incluya. -/
theorem sin_el_credito_de_la_deuda_no_hay_estado_de_gastos_conforme :
    ¬ incluyeElCreditoDeLaDeuda [.otrosGastos, .otrosGastos] := by decide

/-- [CE 135.3] Los créditos para satisfacer los intereses y el capital de la deuda pública no podrán
ser objeto de enmienda o modificación mientras se ajusten a las condiciones de la ley de emisión.
Interpretación: fuera de ese supuesto el precepto no prohíbe la modificación. -/
def Credito.AdmiteEnmienda (c : Credito) : Prop :=
  c.clase = .otrosGastos ∨ c.ajustadoALaLeyDeEmision = false

instance (c : Credito) : Decidable c.AdmiteEnmienda :=
  inferInstanceAs (Decidable (_ ∨ _))

example : Credito.AdmiteEnmienda ⟨.interesesYCapitalDeDeuda, false⟩ := by decide
example : ¬ Credito.AdmiteEnmienda ⟨.interesesYCapitalDeDeuda, true⟩ := by decide

/-- El crédito de la deuda no se puede enmendar mientras se ajuste a la ley de emisión
([CE 135.3]). -/
theorem el_credito_de_la_deuda_no_se_enmienda (c : Credito)
    (hc : c.clase = .interesesYCapitalDeDeuda) (ha : c.ajustadoALaLeyDeEmision = true) :
    ¬ c.AdmiteEnmienda := by
  simp [Credito.AdmiteEnmienda, hc, ha]

/-- Orden de pago de los créditos presupuestarios. -/
inductive OrdenDePago where
  /-- Intereses y capital de la deuda pública. -/
  | deudaPublica
  /-- Cualquier otro gasto. -/
  | cualquierOtroGasto
  deriving Repr, DecidableEq

/-- [CE 135.3] El pago de los créditos de la deuda pública goza de prioridad absoluta. -/
def GozaDePrioridadAbsoluta : OrdenDePago → Prop
  | .deudaPublica => True
  | .cualquierOtroGasto => False

instance : DecidablePred GozaDePrioridadAbsoluta := fun o => by
  cases o <;> simp only [GozaDePrioridadAbsoluta] <;> infer_instance

example : GozaDePrioridadAbsoluta .deudaPublica := by decide
example : ¬ GozaDePrioridadAbsoluta .cualquierOtroGasto := by decide

/-- Ningún gasto distinto de la deuda goza de la prioridad absoluta del art. 135.3: la prioridad
alcanza solo al pago de los créditos de la deuda pública ([CE 135.3]). -/
theorem ningun_otro_gasto_tiene_prioridad_absoluta (o : OrdenDePago) (h : o ≠ .deudaPublica) :
    ¬ GozaDePrioridadAbsoluta o := by
  cases o <;> simp_all [GozaDePrioridadAbsoluta]

/-- Volumen de deuda pública del conjunto de las Administraciones Públicas. -/
structure VolumenDeDeuda where
  /-- Deuda pública en relación con el PIB, en décimas de punto. -/
  deudaSobreElPIB : Nat := 0
  /-- Valor de referencia establecido en el Tratado de Funcionamiento de la Unión Europea, en las
  mismas unidades. -/
  valorDeReferenciaDelTFUE : Nat := 0
  deriving Repr, DecidableEq

/-- [CE 135.3] El volumen de deuda pública del conjunto de las Administraciones Públicas en
relación con el producto interior bruto del Estado no podrá superar el valor de referencia
establecido en el Tratado de Funcionamiento de la Unión Europea. -/
def VolumenDeDeuda.DentroDelLimite (v : VolumenDeDeuda) : Prop :=
  v.deudaSobreElPIB ≤ v.valorDeReferenciaDelTFUE

instance (v : VolumenDeDeuda) : Decidable v.DentroDelLimite :=
  inferInstanceAs (Decidable (_ ≤ _))

example : VolumenDeDeuda.DentroDelLimite ⟨600, 600⟩ := by decide
example : ¬ VolumenDeDeuda.DentroDelLimite ⟨601, 600⟩ := by decide

/-- La deuda pública no puede pasar del valor de referencia del TFUE ([CE 135.3]). -/
theorem la_deuda_no_supera_el_valor_de_referencia :
    ¬ VolumenDeDeuda.DentroDelLimite ⟨601, 600⟩ := by decide

/-- Causas que permiten superar los límites del art. 135. -/
inductive CausaExcepcional where
  | catastrofeNatural
  | recesionEconomica
  | emergenciaExtraordinaria
  deriving Repr, DecidableEq

/-- Superación de los límites de déficit o de deuda. -/
structure SuperacionDeLimites where
  causa : Option CausaExcepcional := none
  /-- ¿La situación escapa al control del Estado? -/
  escapaAlControlDelEstado : Bool := false
  /-- ¿Perjudica considerablemente la situación financiera o la sostenibilidad económica o social
  del Estado? -/
  perjuicioConsiderable : Bool := false
  /-- Votación de apreciación en el Congreso de los Diputados. -/
  apreciacionDelCongreso : Votacion := { miembros := 0, aFavor := 0, enContra := 0 }
  deriving Repr, DecidableEq

/-- ¿Exige el criterio adoptado las condiciones «escapen al control del Estado y perjudiquen
considerablemente» para la causa de esta superación? -/
def SuperacionDeLimites.exigeLasCondiciones (c : Criterios) (s : SuperacionDeLimites) : Bool :=
  match c.condicionesDel1354ParaTodasLasCausas, s.causa with
  | true, _ => true
  | false, some .emergenciaExtraordinaria => true
  | false, _ => false

/-- [CE 135.4] Los límites de déficit estructural y de volumen de deuda pública solo podrán
superarse en caso de catástrofes naturales, recesión económica o situaciones de emergencia
extraordinaria que escapen al control del Estado y perjudiquen considerablemente la situación
financiera o la sostenibilidad económica o social del Estado, apreciadas por la mayoría absoluta de
los miembros del Congreso de los Diputados.

La apreciación ha de ser una votación coherente: no se aprecia con más votos que miembros tiene la
Cámara. -/
def SuperacionDeLimites.Autorizada (c : Criterios) (s : SuperacionDeLimites) : Prop :=
  s.causa.isSome ∧
    (s.exigeLasCondiciones c = true →
      s.escapaAlControlDelEstado = true ∧ s.perjuicioConsiderable = true) ∧
    Mayoria.absoluta.Alcanza s.apreciacionDelCongreso ∧ s.apreciacionDelCongreso.Coherente

instance (c : Criterios) (s : SuperacionDeLimites) : Decidable (s.Autorizada c) := by
  unfold SuperacionDeLimites.Autorizada
  infer_instance

/-- Superación con catástrofe natural, fuera de control del Estado y con perjuicio considerable. -/
def catastrofeApreciada (aFavor : Nat) : SuperacionDeLimites :=
  { causa := some .catastrofeNatural, escapaAlControlDelEstado := true,
    perjuicioConsiderable := true,
    apreciacionDelCongreso := { miembros := 350, aFavor := aFavor, enContra := 350 - aFavor } }

example : SuperacionDeLimites.Autorizada {} (catastrofeApreciada 176) := by decide
example : ¬ SuperacionDeLimites.Autorizada {} (catastrofeApreciada 175) := by decide
/-- Superación sin ninguna causa excepcional. -/
def superacionSinCausa : SuperacionDeLimites := { catastrofeApreciada 176 with causa := none }

/-- Superación cuya causa no escapa al control del Estado. -/
def superacionBajoControl : SuperacionDeLimites :=
  { catastrofeApreciada 176 with escapaAlControlDelEstado := false }

example : ¬ (superacionSinCausa.Autorizada {}) := by decide
example : ¬ (superacionBajoControl.Autorizada {}) := by decide

/-- Votación del Congreso con más votos que diputados: no es una apreciación válida. -/
def apreciacionIncoherente : SuperacionDeLimites :=
  { catastrofeApreciada 140 with
    apreciacionDelCongreso := { miembros := 265, aFavor := 140, enContra := 200 } }

example : ¬ (apreciacionIncoherente.Autorizada {}) := by decide

/-- Sin mayoría absoluta del Congreso no se pueden superar los límites aunque haya catástrofe
([CE 135.4]). -/
theorem sin_mayoria_absoluta_no_se_superan_los_limites (c : Criterios) :
    ¬ (catastrofeApreciada 175).Autorizada c := by
  cases c with
  | mk cond =>
    cases cond <;> decide

/-- Tampoco basta la mayoría absoluta sin una causa de las del precepto ([CE 135.4]). -/
theorem sin_causa_excepcional_no_se_superan_los_limites (c : Criterios) :
    ¬ ({ catastrofeApreciada 350 with causa := none } : SuperacionDeLimites).Autorizada c := by
  intro h
  simp [SuperacionDeLimites.Autorizada] at h

/-- Una votación del Congreso con más votos que diputados no aprecia nada, aunque la mayoría
aritmética salga: no se puede apreciar con votos que no existen ([CE 135.4]). -/
theorem una_apreciacion_incoherente_no_sirve (c : Criterios) :
    ¬ apreciacionIncoherente.Autorizada c := by
  intro h
  simp [SuperacionDeLimites.Autorizada, apreciacionIncoherente, catastrofeApreciada,
    Votacion.Coherente] at h

/-- Con el criterio literal, la catástrofe natural no basta si el hecho no escapa al control del
Estado; con la lectura alternativa, las condiciones solo se exigen a la emergencia extraordinaria
([CE 135.4]). -/
theorem la_lectura_del_135_4_importa :
    ¬ (superacionBajoControl.Autorizada { condicionesDel1354ParaTodasLasCausas := true }) ∧
      (superacionBajoControl.Autorizada { condicionesDel1354ParaTodasLasCausas := false }) := by
  constructor
  · decide
  · decide

/-- La apreciación es del Congreso de los Diputados: con 175 votos de 350 no hay apreciación
([CE 135.4]). -/
theorem la_apreciacion_es_de_la_mayoria_absoluta_del_congreso :
    Mayoria.absoluta.Alcanza (catastrofeApreciada 176).apreciacionDelCongreso ∧
      ¬ Mayoria.absoluta.Alcanza (catastrofeApreciada 175).apreciacionDelCongreso := by
  decide

/-- Contenido de la ley orgánica de desarrollo del art. 135. -/
structure DesarrolloOrganico135 where
  /-- Distribución de los límites de déficit y de deuda entre las Administraciones. -/
  repartoDeLimites : Bool := false
  /-- Supuestos excepcionales de superación de los límites. -/
  supuestosExcepcionales : Bool := false
  /-- Forma y plazo de corrección de las desviaciones. -/
  formaYPlazoDeCorreccion : Bool := false
  /-- Metodología y procedimiento para el cálculo del déficit estructural. -/
  metodologiaDelDeficit : Bool := false
  /-- Responsabilidad de cada Administración en caso de incumplimiento. -/
  responsabilidadPorIncumplimiento : Bool := false
  /-- Participación de los órganos de coordinación institucional en materia fiscal y financiera. -/
  participacionDeLosOrganosDeCoordinacion : Bool := false
  deriving Repr, DecidableEq

/-- [CE 135.5] Una ley orgánica desarrollará los principios de este artículo y la participación de
los órganos de coordinación institucional entre las Administraciones Públicas en materia de
política fiscal y financiera. En todo caso regulará la distribución de los límites de déficit y de
deuda y los supuestos excepcionales de superación, la forma y plazo de corrección de las
desviaciones, la metodología y el procedimiento para el cálculo del déficit estructural y la
responsabilidad de cada Administración en caso de incumplimiento. -/
def DesarrolloOrganico135.Completo (d : DesarrolloOrganico135) : Prop :=
  d.repartoDeLimites = true ∧ d.supuestosExcepcionales = true ∧
    d.formaYPlazoDeCorreccion = true ∧ d.metodologiaDelDeficit = true ∧
    d.responsabilidadPorIncumplimiento = true ∧ d.participacionDeLosOrganosDeCoordinacion = true

instance (d : DesarrolloOrganico135) : Decidable d.Completo :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Desarrollo completo del art. 135. -/
def DesarrolloCompleto : DesarrolloOrganico135 :=
  { repartoDeLimites := true, supuestosExcepcionales := true, formaYPlazoDeCorreccion := true,
    metodologiaDelDeficit := true, responsabilidadPorIncumplimiento := true,
    participacionDeLosOrganosDeCoordinacion := true }

/-- [CE 135.5] La ley de desarrollo del art. 135 es orgánica. -/
def NormaDeDesarrollo135 (t : TipoNorma) : Prop := t = .leyOrganica

instance (t : TipoNorma) : Decidable (NormaDeDesarrollo135 t) :=
  inferInstanceAs (Decidable (_ = _))

example : DesarrolloCompleto.Completo := by decide
example : ¬ ({ DesarrolloCompleto with metodologiaDelDeficit := false } :
    DesarrolloOrganico135).Completo := by decide
example : NormaDeDesarrollo135 .leyOrganica := by decide
example : ¬ NormaDeDesarrollo135 .leyOrdinaria := by decide

/-- Una ley orgánica que no fije la metodología del déficit estructural no cumple el art. 135.5
([CE 135.5]). -/
theorem la_ley_organica_del_135_debe_fijar_la_metodologia :
    ¬ ({ DesarrolloCompleto with metodologiaDelDeficit := false } :
        DesarrolloOrganico135).Completo := by
  decide

/-- Disposición autonómica de aplicación de la estabilidad presupuestaria. -/
structure DisposicionAutonomica where
  /-- ¿Se adopta de acuerdo con el Estatuto de la Comunidad? -/
  deAcuerdoConSuEstatuto : Bool := false
  /-- ¿Se mantiene dentro de los límites del art. 135? -/
  dentroDeLosLimitesDelArticulo : Bool := false
  deriving Repr, DecidableEq

/-- [CE 135.6] Las Comunidades Autónomas, de acuerdo con sus respectivos Estatutos y dentro de los
límites a que se refiere este artículo, adoptarán las disposiciones que procedan para la aplicación
efectiva del principio de estabilidad en sus normas y decisiones presupuestarias. -/
def DisposicionAutonomica.Admisible (d : DisposicionAutonomica) : Prop :=
  d.deAcuerdoConSuEstatuto = true ∧ d.dentroDeLosLimitesDelArticulo = true

instance (d : DisposicionAutonomica) : Decidable d.Admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

example : DisposicionAutonomica.Admisible ⟨true, true⟩ := by decide
example : ¬ DisposicionAutonomica.Admisible ⟨true, false⟩ := by decide

/-- Las Comunidades Autónomas aplican la estabilidad dentro de los límites del art. 135
([CE 135.6]). -/
theorem la_comunidad_aplica_la_estabilidad_dentro_de_los_limites :
    ¬ DisposicionAutonomica.Admisible ⟨true, false⟩ := by decide

/-! ## Tribunal de Cuentas (art. 136) -/

/-- [CE 136.1] El Tribunal de Cuentas es el supremo órgano fiscalizador de las cuentas y de la
gestión económica del Estado, así como del sector público. -/
def EsElSupremoFiscalizador : Organo → Prop
  | .tribunalCuentas => True
  | _ => False

instance : DecidablePred EsElSupremoFiscalizador := fun o => by
  cases o <;> simp only [EsElSupremoFiscalizador] <;> infer_instance

/-- [CE 136.1] El Tribunal de Cuentas dependerá directamente de las Cortes Generales. -/
def DependeDeLasCortes : Organo → Prop
  | .cortesGenerales => True
  | _ => False

instance : DecidablePred DependeDeLasCortes := fun o => by
  cases o <;> simp only [DependeDeLasCortes] <;> infer_instance

/-- Ejercicio del examen y comprobación de la Cuenta General del Estado. -/
structure ExamenDeLaCuentaGeneral where
  /-- ¿Lo ejerce el Tribunal de Cuentas? -/
  loEjerceElTribunal : Bool := false
  /-- ¿Lo ejerce por delegación de las Cortes Generales, y no como competencia propia? -/
  porDelegacionDeLasCortes : Bool := false
  deriving Repr, DecidableEq

/-- [CE 136.1] El Tribunal de Cuentas ejerce por delegación de las Cortes Generales el examen y
comprobación de la Cuenta General del Estado: no es una competencia propia del Tribunal. -/
def ExamenDeLaCuentaGeneral.Conforme (e : ExamenDeLaCuentaGeneral) : Prop :=
  e.loEjerceElTribunal = true ∧ e.porDelegacionDeLasCortes = true

instance (e : ExamenDeLaCuentaGeneral) : Decidable e.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : EsElSupremoFiscalizador .tribunalCuentas := by decide
example : ¬ EsElSupremoFiscalizador .tribunalConstitucional := by decide
example : DependeDeLasCortes .cortesGenerales := by decide
example : ¬ DependeDeLasCortes .gobierno := by decide
example : (⟨true, true⟩ : ExamenDeLaCuentaGeneral).Conforme := by decide
/-- Un Tribunal que examinara la Cuenta General como competencia propia no cumple el art. 136.1. -/
example : ¬ (⟨true, false⟩ : ExamenDeLaCuentaGeneral).Conforme := by decide
example : ¬ (⟨false, true⟩ : ExamenDeLaCuentaGeneral).Conforme := by decide

/-- El Tribunal de Cuentas depende de las Cortes y no del Gobierno ([CE 136.1]). -/
theorem el_tribunal_de_cuentas_no_depende_del_gobierno :
    DependeDeLasCortes .cortesGenerales ∧ ¬ DependeDeLasCortes .gobierno := by
  decide

/-- La Cuenta General no la examina el Tribunal por competencia propia: obra por delegación de las
Cortes ([CE 136.1]). -/
theorem el_examen_de_la_cuenta_general_es_por_delegacion (e : ExamenDeLaCuentaGeneral)
    (h : e.porDelegacionDeLasCortes = false) : ¬ e.Conforme := by
  simp [ExamenDeLaCuentaGeneral.Conforme, h]

/-- Rendición de cuentas ante el Tribunal de Cuentas. -/
structure RendicionDeCuentas where
  /-- ¿Se rinden las cuentas del Estado y del sector público estatal al Tribunal de Cuentas? -/
  seRindenAlTribunal : Bool := false
  /-- ¿Las censura el Tribunal? -/
  censuradasPorElTribunal : Bool := false
  deriving Repr, DecidableEq

/-- [CE 136.2] Las cuentas del Estado y del sector público estatal se rendirán al Tribunal de
Cuentas y serán censuradas por éste. -/
def RendicionDeCuentas.Valida (r : RendicionDeCuentas) : Prop :=
  r.seRindenAlTribunal = true ∧ r.censuradasPorElTribunal = true

instance (r : RendicionDeCuentas) : Decidable r.Valida :=
  inferInstanceAs (Decidable (_ ∧ _))

example : RendicionDeCuentas.Valida ⟨true, true⟩ := by decide
example : ¬ RendicionDeCuentas.Valida ⟨true, false⟩ := by decide

/-- Informe anual del Tribunal de Cuentas. -/
structure InformeAnual where
  /-- Órgano al que se remite. -/
  destinatario : Organo := .cortesGenerales
  /-- ¿Hay, a juicio del Tribunal, infracciones o responsabilidades en que se hubiere incurrido? -/
  hayInfracciones : Bool := false
  /-- ¿Las comunica el informe? -/
  comunicaInfracciones : Bool := false
  deriving Repr, DecidableEq

/-- [CE 136.2] El Tribunal de Cuentas, sin perjuicio de su propia jurisdicción, remitirá a las
Cortes Generales un informe anual en el que, cuando proceda, comunicará las infracciones o
responsabilidades en que, a su juicio, se hubiere incurrido. -/
def InformeAnual.Valido (i : InformeAnual) : Prop :=
  i.destinatario = .cortesGenerales ∧ (i.hayInfracciones = true → i.comunicaInfracciones = true)

instance (i : InformeAnual) : Decidable i.Valido :=
  inferInstanceAs (Decidable (_ ∧ _))

example : InformeAnual.Valido { comunicaInfracciones := false } := by decide
example : ¬ InformeAnual.Valido { destinatario := .gobierno } := by decide
/-- Un informe que aprecia infracciones y no las comunica no cumple el art. 136.2. -/
example : ¬ InformeAnual.Valido { hayInfracciones := true, comunicaInfracciones := false } := by
  decide
example : InformeAnual.Valido { hayInfracciones := true, comunicaInfracciones := true } := by decide

/-- El informe anual va a las Cortes, no al Gobierno ([CE 136.2]). -/
theorem el_informe_anual_va_a_las_cortes :
    ¬ InformeAnual.Valido { destinatario := .gobierno } := by decide

/-- Cuando el Tribunal aprecia infracciones o responsabilidades ha de comunicarlas en el informe:
callarlas no cumple el art. 136.2. -/
theorem las_infracciones_se_comunican (i : InformeAnual) (h : i.hayInfracciones = true)
    (h2 : i.comunicaInfracciones = false) : ¬ i.Valido := by
  simp [InformeAnual.Valido, h, h2]

/-- Sujetos con las garantías del art. 136.3. -/
inductive SujetoConGarantias where
  | juez
  | miembroDelTribunalDeCuentas
  deriving Repr, DecidableEq

/-- Garantías de independencia, inamovilidad y régimen de incompatibilidades. -/
structure Garantias where
  independencia : Bool
  inamovilidad : Bool
  incompatibilidades : Bool
  deriving Repr, DecidableEq

/-- Garantías de los Jueces. Se reciben como dato: las fija el Título VI, no este precepto.

-- ENLACE: CE arts. 117.1 y 127.2 (TituloVI) -/
def garantiasDeLosJueces : Garantias := ⟨true, true, true⟩

/-- [CE 136.3] Las garantías del miembro del Tribunal de Cuentas son, por definición, las del Juez:
el precepto no permite configurarlas aparte. -/
def garantiasDe : SujetoConGarantias → Garantias
  | .juez => garantiasDeLosJueces
  | .miembroDelTribunalDeCuentas => garantiasDeLosJueces

/-- ¿Cubre el régimen `a` todas las garantías que reconoce el régimen `b`? -/
def Garantias.Cubre (a b : Garantias) : Prop :=
  (b.independencia = true → a.independencia = true) ∧
    (b.inamovilidad = true → a.inamovilidad = true) ∧
      (b.incompatibilidades = true → a.incompatibilidades = true)

instance (a b : Garantias) : Decidable (a.Cubre b) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : (garantiasDe .miembroDelTribunalDeCuentas).independencia = true := by decide
example : (garantiasDe .juez).inamovilidad = true := by decide
example : (garantiasDe .miembroDelTribunalDeCuentas).Cubre (garantiasDe .juez) := by decide
/-- Un miembro del Tribunal de Cuentas sin la independencia de los Jueces no cumple el art. 136.3. -/
example : ¬ ((⟨false, true, true⟩ : Garantias).Cubre (garantiasDe .juez)) := by decide

/-- Los miembros del Tribunal de Cuentas tienen exactamente las garantías de los Jueces: no hay un
régimen propio con menos independencia, inamovilidad o incompatibilidades ([CE 136.3]). -/
theorem los_miembros_del_tribunal_de_cuentas_como_los_jueces :
    garantiasDe .miembroDelTribunalDeCuentas = garantiasDe .juez := by
  decide

/-- Cualquier régimen de garantías que cubra el de los Jueces cubre también el del miembro del
Tribunal de Cuentas ([CE 136.3]). -/
theorem las_garantias_del_tribunal_de_cuentas_siguen_a_las_del_juez (g : Garantias) :
    g.Cubre (garantiasDe .miembroDelTribunalDeCuentas) ↔ g.Cubre garantiasDeLosJueces := by
  rw [show garantiasDe .miembroDelTribunalDeCuentas = garantiasDeLosJueces from rfl]

/-- [CE 136.4] Una ley orgánica regulará la composición, organización y funciones del Tribunal de
Cuentas. -/
def RegulaTribunalDeCuentas (t : TipoNorma) : Prop := t = .leyOrganica

instance (t : TipoNorma) : Decidable (RegulaTribunalDeCuentas t) :=
  inferInstanceAs (Decidable (_ = _))

example : RegulaTribunalDeCuentas .leyOrganica := by decide
example : ¬ RegulaTribunalDeCuentas .leyOrdinaria := by decide

/-- La ley del Tribunal de Cuentas es orgánica ([CE 136.4]). -/
theorem el_tribunal_de_cuentas_se_regula_por_ley_organica :
    ¬ RegulaTribunalDeCuentas .leyOrdinaria := by decide

/-! ## Propuestas para el núcleo

* `EsLeyEstatal` y `EsLeyAutonomica`: la noción de «ley» que usan las reservas de los arts. 129.1,
  132.3, 133.1 y 133.3 (ley de las Cortes o ley autonómica, no decreto-ley, decreto legislativo ni
  reglamento). La repiten el Título III (art. 81) y el Título VI (arts. 124.3 y 127.2), así que
  debería vivir en `Nucleo/Normas.lean`, junto con `TieneRangoDeLey`.
* `AdministracionPublica` (Estado, Comunidad Autónoma, Entidad Local, Seguridad Social): la usan
  los arts. 133.4, 135 y el Título VIII; candidata a `Nucleo/Organos.lean`.
* `Plazo` no sabe convertir meses en días. Los arts. 134.3 (tres meses) y 161.2 (cinco meses) hacen
  falta para comparar fechas, y la duración en días depende del calendario: convendría un
  `Plazo.diasEquivalentes (diasPorMes : Nat)` en `Nucleo/Tiempo.lean` y pasar la conversión como
  parámetro, como aquí se hace con el art. 134.3.
* `Plazo.EsAnual` (un año o doce meses): el art. 134.2 la necesita y la necesitará cualquier otro
  precepto que hable de periodicidad anual.
-/

end LeyEspanola.CE.TituloVII
