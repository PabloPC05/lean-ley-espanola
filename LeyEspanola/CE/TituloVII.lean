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
* «Ley» en las reservas de los arts. 129.1, 132.3, 133 y 134 se modela con `EsLey`: la norma que
  aprueban las Cortes Generales o la Asamblea autonómica, no el decreto-ley ni el reglamento. La
  exclusión del decreto-ley en materia tributaria es materia del art. 86 (Título III).
* El art. 134.3 dice «al menos tres meses antes de la expiración»; se cuentan tres meses como 90
  días (30 días por mes). Lo mismo para los cinco meses del art. 161.2, que se formalizan en el
  Título IX.
* El art. 135.2 mide el déficit estructural en relación con el producto interior bruto; se modela
  como un número natural en décimas de punto del PIB, con el margen permitido como dato, porque la
  Constitución remite su fijación a una ley orgánica.
* El art. 135.1 sujeta a todas las Administraciones Públicas, pero el 135.2 solo pone límites
  numéricos al Estado, a las Comunidades Autónomas y a las Entidades Locales; la Seguridad Social
  queda sujeta al principio de estabilidad sin límite cifrado en el texto.
* El art. 135.3 prohíbe enmendar los créditos de la deuda «mientras se ajusten a las condiciones de
  la ley de emisión»; fuera de ese supuesto el precepto no prohíbe la modificación.
* El art. 132.2 remite a la ley la determinación de los bienes de dominio público estatal y enumera
  algunos «en todo caso»; se modela como que los enumerados lo son siempre y los demás solo si una
  ley los declara.

No formalizado:
- [CE 128.1] no formalizado: proclama que toda la riqueza del país está subordinada al interés general, sin regla comprobable.
- [CE 129.2] no formalizado: manda a los poderes públicos promover la participación en la empresa y fomentar las cooperativas, sin fijar una regla comprobable.
- [CE 130.1] no formalizado: manda atender a la modernización y desarrollo de los sectores económicos, sin fijar una regla comprobable.
- [CE 130.2] no formalizado: manda dispensar un tratamiento especial a las zonas de montaña, sin fijar una regla comprobable.
-/

namespace LeyEspanola.CE.TituloVII

open LeyEspanola

/-! ## «Ley» en las reservas de este título -/

/-- Norma «ley» en el sentido de las reservas del Título VII: la que aprueban las Cortes Generales
o la Asamblea de la Comunidad Autónoma, no el decreto-ley ni el reglamento. -- ENLACE: CE arts. 81
y 86 (TituloIII.Leyes). -/
def EsLey : TipoNorma → Prop
  | .leyOrganica => True
  | .leyOrdinaria => True
  | .leyAutonomica => True
  | _ => False

instance : DecidablePred EsLey := fun t => by
  cases t <;> simp only [EsLey] <;> infer_instance

example : EsLey .leyOrdinaria := by decide
example : ¬ EsLey .decretoLey := by decide

/-- Un decreto-ley no es «ley» a efectos de las reservas de este título: el régimen tributario y
las materias reservadas quedan fuera de su alcance ([CE 133.1], [CE 134.7]). -/
theorem el_decreto_ley_no_es_ley_de_reserva :
    ¬ EsLey .decretoLey ∧ ¬ EsLey .reglamento := by
  decide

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
-/
def RegulaParticipacionSocial (t : TipoNorma) : Prop := EsLey t

instance (t : TipoNorma) : Decidable (RegulaParticipacionSocial t) :=
  inferInstanceAs (Decidable (EsLey t))

example : RegulaParticipacionSocial .leyOrdinaria := by decide
example : ¬ RegulaParticipacionSocial .reglamento := by decide

/-! ## Planificación económica (art. 131) -/

/-- [CE 131.1] El Estado, mediante ley, podrá planificar la actividad económica general para
atender a las necesidades colectivas, equilibrar y armonizar el desarrollo regional y sectorial y
estimular el crecimiento de la renta y de la riqueza y su más justa distribución. -/
def PlanificacionAdmisible (porLey : Bool) : Prop := porLey = true

instance (b : Bool) : Decidable (PlanificacionAdmisible b) :=
  inferInstanceAs (Decidable (_ = _))

example : PlanificacionAdmisible true := by decide
example : ¬ PlanificacionAdmisible false := by decide

/-- Un proyecto de planificación económica. -/
structure ProyectoDePlanificacion where
  /-- Órgano que lo elabora. -/
  elabora : Organo := .gobierno
  /-- ¿Se han recibido las previsiones de las Comunidades Autónomas? -/
  conPrevisionesDeLasComunidades : Bool := false
  /-- ¿Se ha recabado el asesoramiento y colaboración de los sindicatos y organizaciones
  profesionales, empresariales y económicas? -/
  conAsesoramientoDeLosSindicatos : Bool := false
  /-- ¿Está constituido el Consejo que prevé el precepto, desarrollado por ley? -/
  consejoPrevistoEnLey : Bool := false
  deriving Repr, DecidableEq

/-- [CE 131.2] El Gobierno elaborará los proyectos de planificación, de acuerdo con las previsiones
que le sean suministradas por las Comunidades Autónomas y el asesoramiento y colaboración de los
sindicatos y otras organizaciones profesionales, empresariales y económicas. A tal fin se
constituirá un Consejo, cuya composición y funciones se desarrollarán por ley. Interpretación: el
«de acuerdo con» y el asesoramiento se registran como datos del proyecto; la condición de validez
que se formaliza es que lo elabore el Gobierno y que exista el Consejo previsto en la ley. -/
def ProyectoDePlanificacion.Conforme (p : ProyectoDePlanificacion) : Prop :=
  p.elabora = .gobierno ∧ p.consejoPrevistoEnLey = true

instance (p : ProyectoDePlanificacion) : Decidable p.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ProyectoDePlanificacion.Conforme ⟨.gobierno, true, true, true⟩ := by decide
example : ¬ ProyectoDePlanificacion.Conforme ⟨.gobierno, true, true, false⟩ := by decide
example : ¬ ProyectoDePlanificacion.Conforme ⟨.cortesGenerales, true, true, true⟩ := by decide

/-- La planificación la elabora el Gobierno, no las Cámaras ([CE 131.2]). -/
theorem la_planificacion_la_elabora_el_gobierno :
    ¬ ProyectoDePlanificacion.Conforme ⟨.cortesGenerales, true, true, true⟩ := by decide

/-- El Consejo del art. 131.2 se desarrolla por ley; sin él el proyecto no es conforme
([CE 131.2]). -/
theorem sin_el_consejo_del_131_2_no_hay_proyecto_conforme :
    ¬ ProyectoDePlanificacion.Conforme ⟨.gobierno, true, true, false⟩ := by decide

/-! ## Bienes de dominio público (art. 132) -/

/-- Clases de bienes del art. 132.1. -/
inductive ClaseDeBien where
  | dominioPublico
  | comunal
  /-- Bienes patrimoniales: no son de dominio público ni comunales. -/
  | patrimonial
  deriving Repr, DecidableEq

/-- Principios del régimen jurídico de los bienes de dominio público y comunales. -/
inductive Principio where
  | inalienabilidad
  | imprescriptibilidad
  | inembargabilidad
  deriving Repr, DecidableEq

/-- Principios que rigen cada clase de bien. -/
def principiosDe : ClaseDeBien → List Principio
  | .dominioPublico => [.inalienabilidad, .imprescriptibilidad, .inembargabilidad]
  | .comunal => [.inalienabilidad, .imprescriptibilidad, .inembargabilidad]
  | .patrimonial => []

/-- [CE 132.1] La ley regulará el régimen jurídico de los bienes de dominio público y de los
comunales, inspirándose en los principios de inalienabilidad, imprescriptibilidad e
inembargabilidad, así como su desafectación. -/
def GozaDe (c : ClaseDeBien) (p : Principio) : Prop := (principiosDe c).elem p = true

instance (c : ClaseDeBien) (p : Principio) : Decidable (GozaDe c p) :=
  inferInstanceAs (Decidable (_ = _))

example : GozaDe .comunal .inembargabilidad := by decide
example : ¬ GozaDe .patrimonial .inalienabilidad := by decide

/-- Los tres principios del art. 132.1 valen para los bienes de dominio público y para los
comunales ([CE 132.1]). -/
theorem el_dominio_publico_es_inalienable_e_inembargable :
    GozaDe .dominioPublico .inalienabilidad ∧ GozaDe .dominioPublico .inembargabilidad ∧
      GozaDe .comunal .imprescriptibilidad := by
  decide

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
administración, defensa y conservación. -/
def RegulaPatrimonios (t : TipoNorma) : Prop := EsLey t

instance (t : TipoNorma) : Decidable (RegulaPatrimonios t) :=
  inferInstanceAs (Decidable (EsLey t))

example : RegulaPatrimonios .leyOrdinaria := by decide
example : ¬ RegulaPatrimonios .reglamento := by decide

/-! ## Potestad tributaria y gasto público (art. 133) -/

/-- Sujetos con potestad tributaria. -/
inductive SujetoTributario where
  | estado
  | comunidadAutonoma
  | corporacionLocal
  deriving Repr, DecidableEq

/-- [CE 133.1] La potestad originaria para establecer los tributos corresponde exclusivamente al
Estado, mediante ley. -/
def PotestadOriginaria (s : SujetoTributario) (t : TipoNorma) : Prop :=
  s = .estado ∧ EsLey t

instance (s : SujetoTributario) (t : TipoNorma) : Decidable (PotestadOriginaria s t) :=
  inferInstanceAs (Decidable (s = .estado ∧ EsLey t))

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
virtud de ley. -/
def BeneficioFiscal.Valido (b : BeneficioFiscal) : Prop :=
  b.afectaATributosDelEstado = false ∨ EsLey b.establecidoPor

instance (b : BeneficioFiscal) : Decidable b.Valido :=
  inferInstanceAs (Decidable (_ ∨ _))

example : BeneficioFiscal.Valido ⟨true, .leyOrganica⟩ := by decide
example : ¬ BeneficioFiscal.Valido ⟨true, .reglamento⟩ := by decide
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
def ExaminaYAapruba : Organo → Prop
  | .cortesGenerales => True
  | _ => False

instance : DecidablePred ExaminaYAapruba := fun o => by
  cases o <;> simp only [ExaminaYAapruba] <;> infer_instance

example : ElaboraLosPresupuestos .gobierno := by decide
example : ¬ ExaminaYAapruba .gobierno := by decide
example : ExaminaYAapruba .cortesGenerales := by decide

/-- El Gobierno elabora los Presupuestos y las Cortes los aprueban: ninguno hace lo del otro
([CE 134.1]). -/
theorem el_gobierno_no_aprueba_los_presupuestos :
    ElaboraLosPresupuestos .gobierno ∧ ¬ ExaminaYAapruba .gobierno := by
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

/-- [CE 134.2] Los Presupuestos Generales del Estado tienen carácter anual, incluyen la totalidad
de los gastos e ingresos del sector público estatal y en ellos se consigna el importe de los
beneficios fiscales que afecten a los tributos del Estado. -/
def Presupuestos.Conforme (p : Presupuestos) : Prop :=
  p.periodicidad = Plazo.anios 1 ∧ p.incluyeTodosLosGastos = true ∧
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

/-- Presentación de los Presupuestos ante el Congreso. -/
structure Presentacion where
  /-- Cámara ante la que se presentan. -/
  ante : Camara := .congreso
  /-- Días de antelación respecto de la expiración de los del año anterior. -/
  diasDeAntelacion : Nat := 0
  deriving Repr, DecidableEq

/-- [CE 134.3] El Gobierno deberá presentar ante el Congreso de los Diputados los Presupuestos
Generales del Estado al menos tres meses antes de la expiración de los del año anterior.
Interpretación: tres meses se cuentan como 90 días. -/
def Presentacion.EnPlazo (p : Presentacion) : Prop :=
  p.ante = .congreso ∧ p.diasDeAntelacion ≥ 90

instance (p : Presentacion) : Decidable p.EnPlazo := inferInstanceAs (Decidable (_ ∧ _))

example : Presentacion.EnPlazo ⟨.congreso, 90⟩ := by decide
example : ¬ Presentacion.EnPlazo ⟨.congreso, 89⟩ := by decide
example : ¬ Presentacion.EnPlazo ⟨.senado, 120⟩ := by decide

/-- Presentar los Presupuestos ante el Senado no cumple el art. 134.3, que los quiere ante el
Congreso. -/
theorem hay_que_presentarlos_ante_el_congreso :
    ¬ Presentacion.EnPlazo ⟨.senado, 120⟩ := by decide

/-- Con 89 días de antelación no se cumple el plazo de tres meses ([CE 134.3]). -/
theorem ochenta_y_nueve_dias_no_bastan : ¬ Presentacion.EnPlazo ⟨.congreso, 89⟩ := by decide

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
correspondientes al mismo ejercicio presupuestario. -/
def Iniciativa.ProyectoDelGobiernoTrasAprobar (i : Iniciativa) : Prop :=
  i.clase = .proyectoDeLey ∧ i.presupuestosAprobados = true

instance (i : Iniciativa) : Decidable i.ProyectoDelGobiernoTrasAprobar :=
  inferInstanceAs (Decidable (_ ∧ _))

example : proyectoDeLeyDelGobierno.ProyectoDelGobiernoTrasAprobar := by decide
example :
    ¬ (⟨.enmienda, true, true, false, false⟩ : Iniciativa).ProyectoDelGobiernoTrasAprobar := by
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

/-- La facultad del art. 134.5 presupone los Presupuestos aprobados ([CE 134.5]). -/
theorem el_gobierno_solo_puede_tras_aprobar_los_presupuestos :
    ¬ Iniciativa.ProyectoDelGobiernoTrasAprobar ⟨.proyectoDeLey, false, true, false, false⟩ := by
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

/-- La estabilidad presupuestaria obliga a todas las Administraciones Públicas, sin excepción por
razón del nivel de gobierno ([CE 135.1]). -/
theorem estabilidad_obliga_a_todas_las_administraciones (a : AdministracionPublica) :
    ActuacionEconomica.Conforme ⟨a, true⟩ := by
  cases a <;> decide

/-- Situación presupuestaria de una administración. -/
structure SituacionPresupuestaria where
  administracion : AdministracionPublica := .estado
  /-- Déficit estructural en décimas de punto del PIB (0 = equilibrio o superávit). -/
  deficitEstructural : Nat := 0
  /-- Déficit estructural máximo permitido por la ley orgánica del art. 135.2, en las mismas
  unidades. -/
  margenPermitido : Nat := 0
  deriving Repr, DecidableEq

/-- [CE 135.2] El Estado y las Comunidades Autónomas no podrán incurrir en un déficit estructural
que supere los márgenes establecidos, en su caso, por la Unión Europea; una ley orgánica fija el
déficit estructural máximo permitido en relación con el producto interior bruto. Las Entidades
Locales deberán presentar equilibrio presupuestario. -/
def SituacionPresupuestaria.Conforme (s : SituacionPresupuestaria) : Prop :=
  ((s.administracion = .estado ∨ s.administracion = .comunidadAutonoma) →
      s.deficitEstructural ≤ s.margenPermitido) ∧
    (s.administracion = .entidadLocal → s.deficitEstructural = 0)

instance (s : SituacionPresupuestaria) : Decidable s.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 135.2] Una ley orgánica fija el déficit estructural máximo permitido al Estado y a las
Comunidades Autónomas. -/
def FijaElDeficitMaximo (t : TipoNorma) : Prop := t = .leyOrganica

instance (t : TipoNorma) : Decidable (FijaElDeficitMaximo t) :=
  inferInstanceAs (Decidable (_ = _))

example : FijaElDeficitMaximo .leyOrganica := by decide
example : ¬ FijaElDeficitMaximo .leyOrdinaria := by decide

example : SituacionPresupuestaria.Conforme ⟨.estado, 30, 30⟩ := by decide
example : ¬ SituacionPresupuestaria.Conforme ⟨.estado, 31, 30⟩ := by decide
example : ¬ SituacionPresupuestaria.Conforme ⟨.entidadLocal, 1, 100⟩ := by decide
example : SituacionPresupuestaria.Conforme ⟨.entidadLocal, 0, 0⟩ := by decide

/-- Una Entidad Local con déficit no cumple el art. 135.2, que le exige equilibrio presupuestario.
-/
theorem las_entidades_locales_no_pueden_tener_deficit :
    ¬ SituacionPresupuestaria.Conforme ⟨.entidadLocal, 1, 100⟩ := by decide

/-- El Estado no puede superar el margen de déficit estructural ([CE 135.2]). -/
theorem el_estado_no_supera_el_margen_de_deficit :
    ¬ SituacionPresupuestaria.Conforme ⟨.estado, 31, 30⟩ := by decide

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
  /-- ¿Está incluido en el estado de gastos? -/
  incluidoEnElEstadoDeGastos : Bool := true
  /-- ¿Se ajusta a las condiciones de la ley de emisión? -/
  ajustadoALaLeyDeEmision : Bool := true
  deriving Repr, DecidableEq

/-- [CE 135.3] Los créditos para satisfacer los intereses y el capital de la deuda pública se
entienden siempre incluidos en el estado de gastos de los presupuestos y no podrán ser objeto de
enmienda o modificación mientras se ajusten a las condiciones de la ley de emisión. Interpretación:
fuera de ese supuesto el precepto no prohíbe la modificación. -/
def Credito.AdmiteEnmienda (c : Credito) : Prop :=
  c.clase = .otrosGastos ∨ c.ajustadoALaLeyDeEmision = false

instance (c : Credito) : Decidable c.AdmiteEnmienda :=
  inferInstanceAs (Decidable (_ ∨ _))

example : Credito.AdmiteEnmienda ⟨.interesesYCapitalDeDeuda, true, false⟩ := by decide
example : ¬ Credito.AdmiteEnmienda ⟨.interesesYCapitalDeDeuda, true, true⟩ := by decide

/-- El crédito de la deuda no se puede enmendar mientras se ajuste a la ley de emisión
([CE 135.3]). -/
theorem el_credito_de_la_deuda_no_se_enmienda (c : Credito)
    (hc : c.clase = .interesesYCapitalDeDeuda) (ha : c.ajustadoALaLeyDeEmision = true) :
    ¬ c.AdmiteEnmienda := by
  simp [Credito.AdmiteEnmienda, hc, ha]

/-- El crédito de la deuda se entiende siempre incluido en el estado de gastos ([CE 135.3]). -/
theorem el_credito_de_la_deuda_siempre_esta_en_los_gastos :
    ({ clase := .interesesYCapitalDeDeuda } : Credito).incluidoEnElEstadoDeGastos = true := by
  rfl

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

/-- Antes la deuda pública que cualquier otro gasto ([CE 135.3]). -/
theorem antes_la_deuda_que_cualquier_otro_gasto :
    GozaDePrioridadAbsoluta .deudaPublica ∧ ¬ GozaDePrioridadAbsoluta .cualquierOtroGasto := by
  decide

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

/-- [CE 135.4] Los límites de déficit estructural y de volumen de deuda pública sólo podrán
superarse en caso de catástrofes naturales, recesión económica o situaciones de emergencia
extraordinaria que escapen al control del Estado y perjudiquen considerablemente la situación
financiera o la sostenibilidad económica o social del Estado, apreciadas por la mayoría absoluta de
los miembros del Congreso de los Diputados. -/
def SuperacionDeLimites.Autorizada (s : SuperacionDeLimites) : Prop :=
  s.causa.isSome ∧ s.escapaAlControlDelEstado = true ∧ s.perjuicioConsiderable = true ∧
    Mayoria.absoluta.Alcanza s.apreciacionDelCongreso

instance (s : SuperacionDeLimites) : Decidable s.Autorizada :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Superación con catástrofe natural, fuera de control del Estado y con perjuicio considerable. -/
def catastrofeApreciada (aFavor : Nat) : SuperacionDeLimites :=
  { causa := some .catastrofeNatural, escapaAlControlDelEstado := true,
    perjuicioConsiderable := true,
    apreciacionDelCongreso := { miembros := 350, aFavor := aFavor, enContra := 350 - aFavor } }

example : SuperacionDeLimites.Autorizada (catastrofeApreciada 176) := by decide
example : ¬ SuperacionDeLimites.Autorizada (catastrofeApreciada 175) := by decide
/-- Superación sin ninguna causa excepcional. -/
def superacionSinCausa : SuperacionDeLimites := { catastrofeApreciada 176 with causa := none }

/-- Superación cuya causa no escapa al control del Estado. -/
def superacionBajoControl : SuperacionDeLimites :=
  { catastrofeApreciada 176 with escapaAlControlDelEstado := false }

example : ¬ superacionSinCausa.Autorizada := by decide
example : ¬ superacionBajoControl.Autorizada := by decide

/-- Sin mayoría absoluta del Congreso no se pueden superar los límites aunque haya catástrofe
([CE 135.4]). -/
theorem sin_mayoria_absoluta_no_se_superan_los_limites :
    ¬ SuperacionDeLimites.Autorizada (catastrofeApreciada 175) := by decide

/-- Tampoco basta la mayoría absoluta sin una causa de las del precepto ([CE 135.4]). -/
theorem sin_causa_excepcional_no_se_superan_los_limites :
    ¬ SuperacionDeLimites.Autorizada { catastrofeApreciada 350 with causa := none } := by decide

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

/-- [CE 136.1] El Tribunal de Cuentas ejerce por delegación de las Cortes el examen y comprobación
de la Cuenta General del Estado. -/
def EjercePorDelegacionDeLasCortes (esCuentaGeneralDelEstado : Bool) : Prop :=
  esCuentaGeneralDelEstado = true

instance (b : Bool) : Decidable (EjercePorDelegacionDeLasCortes b) :=
  inferInstanceAs (Decidable (_ = _))

example : EsElSupremoFiscalizador .tribunalCuentas := by decide
example : ¬ EsElSupremoFiscalizador .tribunalConstitucional := by decide
example : DependeDeLasCortes .cortesGenerales := by decide
example : ¬ DependeDeLasCortes .gobierno := by decide
example : EjercePorDelegacionDeLasCortes true := by decide
example : ¬ EjercePorDelegacionDeLasCortes false := by decide

/-- El Tribunal de Cuentas depende de las Cortes y no del Gobierno ([CE 136.1]). -/
theorem el_tribunal_de_cuentas_no_depende_del_gobierno :
    DependeDeLasCortes .cortesGenerales ∧ ¬ DependeDeLasCortes .gobierno := by
  decide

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
  /-- ¿Comunica las infracciones o responsabilidades en que se hubiera incurrido? -/
  comunicaInfracciones : Bool := false
  deriving Repr, DecidableEq

/-- [CE 136.2] El Tribunal de Cuentas, sin perjuicio de su propia jurisdicción, remitirá a las
Cortes Generales un informe anual en el que, cuando proceda, comunicará las infracciones o
responsabilidades en que, a su juicio, se hubiere incurrido. -/
def InformeAnual.Valido (i : InformeAnual) : Prop := i.destinatario = .cortesGenerales

instance (i : InformeAnual) : Decidable i.Valido := inferInstanceAs (Decidable (_ = _))

example : InformeAnual.Valido { comunicaInfracciones := false } := by decide
example : ¬ InformeAnual.Valido { destinatario := .gobierno } := by decide

/-- El informe anual va a las Cortes, no al Gobierno ([CE 136.2]). -/
theorem el_informe_anual_va_a_las_cortes :
    ¬ InformeAnual.Valido { destinatario := .gobierno } := by decide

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

/-- [CE 136.3] Los miembros del Tribunal de Cuentas gozarán de la misma independencia e
inamovilidad y estarán sometidos a las mismas incompatibilidades que los Jueces. -- ENLACE: CE art.
117.2 y 127.2 (TituloVI). -/
def garantiasDe : SujetoConGarantias → Garantias
  | .juez => ⟨true, true, true⟩
  | .miembroDelTribunalDeCuentas => ⟨true, true, true⟩

example : (garantiasDe .miembroDelTribunalDeCuentas).independencia = true := by decide
example : (garantiasDe .juez).inamovilidad = true := by decide

/-- Los miembros del Tribunal de Cuentas tienen exactamente las garantías de los Jueces
([CE 136.3]). -/
theorem los_miembros_del_tribunal_de_cuentas_como_los_jueces :
    garantiasDe .miembroDelTribunalDeCuentas = garantiasDe .juez := by
  decide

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

* `EsLey`: la noción de «ley» que usan las reservas de los arts. 129.1, 132.3, 133.1, 133.3 y 134.7
  (ley de Cortes o autonómica, no decreto-ley ni reglamento). La repiten el Título III (art. 81) y
  el Título VI (arts. 124.3 y 127.2), así que debería vivir en `Nucleo/Normas.lean`.
* `AdministracionPublica` (Estado, Comunidad Autónoma, Entidad Local, Seguridad Social): la usan
  los arts. 133.4, 135 y el Título VIII; candidata a `Nucleo/Organos.lean`.
* `Plazo` no sabe convertir meses en días. Los arts. 134.3 (tres meses) y 161.2 (cinco meses)
  obligan a fijar una conversión; aquí se toman 30 días por mes y se anota como interpretación.
  Convendría un `Plazo.diasEquivalentes (diasPorMes : Nat)` en `Nucleo/Tiempo.lean`.
-/

end LeyEspanola.CE.TituloVII
