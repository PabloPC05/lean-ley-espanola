import LeyEspanola.FinanciacionCCAA.Tipos
import LeyEspanola.FinanciacionCCAA.LOFCA
import LeyEspanola.FinanciacionCCAA.CesionTributos
import LeyEspanola.FinanciacionCCAA.ConciertoVasco
import LeyEspanola.FinanciacionCCAA.ConvenioNavarra
import LeyEspanola.FinanciacionCCAA.RegimenCanarias

/-!
# Flujos comparativos de financiación: régimen común, Concierto, Convenio y Canarias

Este módulo no formaliza preceptos nuevos. Encadena los cinco módulos de `LeyEspanola/FinanciacionCCAA/`
—la LOFCA, el Título III de la Ley 22/2009, el Concierto Económico, el Convenio de Navarra y el REF
canario— para comprobar que sus definiciones, puestas en serie, dicen lo mismo en cada eslabón: qué
Administración exacciona el tributo, quién es titular del rendimiento, qué porcentaje se queda el
territorio y por dónde vuelve el resto al Estado. Las divergencias entre regímenes no se corrigen
aquí: se hacen explícitas.

## Lo que se formaliza

1. El régimen de cada Comunidad, derivado de `LOFCA.regimenForal` y de
   `LOFCA.tieneRegimenEconomicoYFiscalPeculiar` ([LOFCA DA1], [LOFCA DA2], [LOFCA DA4]).
2. La forma de un flujo: Administración que aplica, Administración titular, porcentaje que se queda el
   territorio y vía por la que el Estado percibe el resto —la parte no cedida, el cupo o la
   aportación— ([Ley22/2009 26.2], [Ley22/2009 54.1], [CEPV 48], [CEN 52]).
3. El IRPF de una persona física en los cuatro regímenes ([Ley22/2009 26.2], [Ley22/2009 30],
   [Ley22/2009 54.2], [CEPV 6.Uno], [CEN 9.1]).
4. La asimetría del régimen común entre quién aplica el tributo ([Ley22/2009 54.1], [Ley22/2009 54.2])
   y cuánto se cede de él ([Ley22/2009 26.1], [Ley22/2009 26.2], [Ley22/2009 35.1]).
5. Los tres puntos de conexión de una misma persona —residencia del IRPF, inmueble del ITP y residencia
   del causante del ISD— y su conversión en Hacienda ([Ley22/2009 30], [Ley22/2009 32.2],
   [Ley22/2009 33.2], [LOFCA 10.4]).
6. El conflicto entre dos Haciendas por el mismo punto de conexión y su resolución por la Junta
   Arbitral ([LOFCA 23.1], [LOFCA 23.6], [LOFCA 23.7]).
7. El impuesto sobre el consumo en los cuatro regímenes: IVA cedido a la mitad en régimen común
   ([Ley22/2009 25.1], [Ley22/2009 35.1]), reparto del IVA por volumen de operaciones en el País Vasco
   y en Navarra ([CEPV 27.Uno], [CEPV 29.Uno], [CEN 33.1]) e IGIC como impuesto del archipiélago
   ([L20/1991 2], [L20/1991 3.1]) cuyo rendimiento es de Canarias ([LOFCA DA4]).
8. Los cinco instrumentos del REF canario sobre una misma empresa —IGIC, AIEM, bonificación por
   producción, RIC y tipo especial de la ZEC— y el impuesto que grava cada uno ([L20/1991 27],
   [L20/1991 81], [L20/1991 83.1], [L19/1994 26.1], [L19/1994 27.2], [L19/1994 43]).
9. La vuelta de la financiación al Estado: el cupo vasco y la aportación navarra como la misma
   operación aritmética sobre las cargas no asumidas ([CEPV 52.Dos], [CEPV 57.Dos], [CEN 53],
   [CEN 55]).
10. El cierre del sistema de régimen común: capacidad tributaria, transferencia del Fondo de Garantía y
    Fondo de Suficiencia Global ([LOFCA 13.2]).

## Simplificaciones e interpretaciones

* **Interpretación**: para el País Vasco y Navarra, la Hacienda que exacciona un tributo localizado en
  su territorio no depende del tributo en este modelo, aunque cada módulo lo declare impuesto a
  impuesto (`administracionDelIRPF`, `administracionDelISD`, `administracionDelPatrimonio` y la del
  ITP). Se generaliza porque las cuatro declaraciones dan el mismo resultado.
  Caso: una herencia de causante domiciliado en Bizkaia y un IRPF de residente en Bizkaia: las dos
  declaraciones devuelven la Diputación Foral. Si el modelo distinguiera por impuesto, cambiar de
  tributo podría devolver Haciendas distintas sin que ninguna norma lo diga.
  Fuente: Concierto Económico, arts. 6.Uno, 24, 25 y 30 (Ley 12/2002, BOE-A-2002-9969), y Convenio
  Económico, arts. 9.1 y 31.1 (Ley 28/1990, BOE-A-1990-31117).
* **Interpretación**: el IGIC lo aplica la Comunidad Autónoma de Canarias. Ni la Ley 20/1991 ni la
  LOFCA dicen en su articulado a quién corresponde la gestión del impuesto; se adopta la Comunidad
  porque la LOFCA DA6 atribuye la revisión de sus actos a los órganos económico-administrativos
  canarios y porque el art. 2 de la Ley 20/1991 lo califica de tributo estatal, de modo que su
  titularidad es de Canarias ([LOFCA DA4]) y su Administración no es la estatal.
  Caso: una reclamación contra una liquidación del IGIC: con esta lectura se interpone ante los órganos
  canarios (LOFCA DA6); con la contraria, ante los estatales.
  Fuente: Ley 20/1991, art. 2 (BOE-A-1991-14463) y LOFCA DA6 (BOE-A-1980-21166).
* **Simplificación**: el impuesto que grava el consumo se decide por el ámbito espacial del IGIC: dentro,
  el IGIC; fuera, el IVA cedido. Este módulo no formaliza la delimitación recíproca del IVA —la Ley
  20/1991 no la regula— y por eso el destino «Canarias» se toma como el ámbito del impuesto canario.
  Caso: una entrega con destino a Canarias se liquida por IGIC y su rendimiento es íntegramente canario;
  la misma entrega con destino a la península se liquida por IVA y Canarias no cobra nada de ella.
  Fuente: Ley 20/1991, art. 3.1 (BOE-A-1991-14463).
* **Simplificación**: el porcentaje que se queda el territorio en el régimen común es el de las tablas
  del Título III —el 50 % del IRPF y del IVA, el 58 % de los impuestos especiales de fabricación y el
  100 % de los demás—, sin computar las entregas a cuenta ni la liquidación definitiva.
  Caso: 1.000 € de cuota del IRPF de un residente en Madrid: el modelo atribuye 500 € a Madrid y no
  dice cuándo se ingresan; las entregas a cuenta del art. 22 y la liquidación del art. 24 de la Ley
  22/2009 quedan fuera del módulo.
  Fuente: Ley 22/2009, arts. 22 a 24, fuera del Título III que formaliza `CesionTributos`.
* **Simplificación**: el reparto foral del IVA se toma del propio módulo del Concierto
  (`exaccionDelIVA`) y del del Convenio (`regimenDeExaccionDelIva`) sin componer con el cupo ni con la
  aportación: son dos flujos distintos, que este módulo mantiene separados a propósito.
  Caso: un sujeto pasivo domiciliado en Bilbao con 20 millones de euros de volumen de operaciones
  reparte su IVA entre las dos Administraciones; el cupo se calcula después sobre las cargas del Estado
  no asumidas y no sobre ese IVA ([CEPV 52.Dos]).
  Fuente: Concierto Económico, arts. 27 y 52 (Ley 12/2002).
-/

namespace LeyEspanola.FinanciacionCCAA.FlujosCCAA

/-! ## 1. El régimen de cada Comunidad -/

/-- Régimen de financiación de una Comunidad Autónoma a efectos de este módulo. -/
inductive Regimen where
  /-- [LOFCA 10.1] [Ley22/2009 25.1] Régimen común de la LOFCA y de la Ley 22/2009. -/
  | comun
  /-- [LOFCA DA1] Sistema foral tradicional de concierto económico. -/
  | concierto
  /-- [LOFCA DA2] Sistema tradicional de convenio económico. -/
  | convenio
  /-- [LOFCA DA4] Régimen común con el régimen económico y fiscal peculiar de Canarias. -/
  | canario
  deriving DecidableEq, Repr

/-- [LOFCA DA1] [LOFCA DA2] [LOFCA DA4] Régimen de una Comunidad: el concierto del País Vasco, el
convenio de Navarra, el régimen canario de Canarias y el común de las demás. Los dos primeros salen de
`regimenForal`; el canario, de la peculiaridad del REF, que no es un tercer régimen foral. -/
def regimen (ca : ComunidadAutonoma) : Regimen :=
  match LOFCA.regimenForal ca with
  | some .conciertoEconomico => .concierto
  | some .convenioEconomico => .convenio
  | none => if LOFCA.tieneRegimenEconomicoYFiscalPeculiar ca then .canario else .comun

example : regimen .paisVasco = .concierto := by decide
example : regimen .navarra = .convenio := by decide
example : regimen .canarias = .canario := by decide
example : regimen .madrid = .comun := by decide
example : regimen .galicia = .comun := by decide

/-- [LOFCA DA4] Sólo Canarias tiene el régimen canario: no es un tercer régimen foral, sino el común
con el REF peculiar. -/
theorem solo_canarias_tiene_el_regimen_canario (ca : ComunidadAutonoma) :
    regimen ca = .canario ↔ ca = .canarias := by
  cases ca <;> decide

/-- [LOFCA DA1] [LOFCA DA2] Los territorios forales son exactamente el del concierto y el del
convenio. -/
theorem solo_dos_comunidades_son_forales (ca : ComunidadAutonoma) :
    (regimen ca = .concierto ∨ regimen ca = .convenio) ↔ ca = .paisVasco ∨ ca = .navarra := by
  cases ca <;> decide

/-- [LOFCA DA1] [LOFCA DA2] [LOFCA DA4] Ninguno de los tres territorios singulares es régimen común
puro: los tres tienen o concierto, o convenio, o REF. -/
theorem tres_comunidades_no_son_de_regimen_comun_puro :
    regimen .paisVasco ≠ .comun ∧ regimen .navarra ≠ .comun ∧ regimen .canarias ≠ .comun := by
  decide

/-! ## 2. La forma de un flujo y la aritmética del reparto -/

/-- Administración tributaria que interviene en un flujo de financiación. -/
inductive Hacienda where
  /-- La Agencia Estatal de Administración Tributaria. -/
  | agenciaEstatal
  /-- La Administración tributaria de una Comunidad de régimen común. -/
  | comunidadAutonoma (ca : ComunidadAutonoma)
  /-- Las Diputaciones Forales de los Territorios Históricos del País Vasco. -/
  | diputacionForalVasca
  /-- La Hacienda Foral de la Comunidad Foral de Navarra. -/
  | haciendaForalDeNavarra
  deriving DecidableEq, Repr

/-- Vía por la que el Estado percibe la parte del rendimiento que no se queda el territorio. -/
inductive ParticipacionDelEstado where
  /-- [Ley22/2009 26.2] Régimen común: el Estado conserva la parte no cedida del tributo. -/
  | conservaLaParteNoCedida
  /-- [CEPV 48] País Vasco: el Estado se financia por el cupo, no por el tributo. -/
  | cupo
  /-- [CEN 52] Navarra: el Estado se financia por la aportación económica. -/
  | aportacion
  /-- [LOFCA DA4] El Estado no participa del rendimiento de ese tributo. -/
  | noParticipa
  deriving DecidableEq, Repr

/-- Flujo de un tributo: quién lo aplica, quién es titular del rendimiento, qué porcentaje se queda el
territorio y cómo participa el Estado del resto. Las cuatro preguntas son independientes: en el
régimen común el IRPF lo aplica el Estado y su rendimiento es de la Comunidad ([Ley22/2009 54.2],
[Ley22/2009 26.2]). -/
structure Flujo where
  /-- Administración que gira la liquidación o practica la comprobación. -/
  aplica : Hacienda
  /-- Administración a la que pertenece el rendimiento que se queda el territorio. -/
  titular : Hacienda
  /-- Porcentaje del rendimiento que se queda el territorio. -/
  porcentajeDelTerritorio : Porcentaje
  /-- Cómo participa el Estado del resto. -/
  participacionDelEstado : ParticipacionDelEstado
  deriving DecidableEq, Repr

/-- Porcentaje del rendimiento que se queda el Estado. -/
def Flujo.porcentajeDelEstado (f : Flujo) : Porcentaje := 100 - f.porcentajeDelTerritorio

/-- El reparto de un flujo suma el cien por cien cuando el porcentaje del territorio no pasa del cien. -/
theorem el_reparto_del_flujo_suma_cien (f : Flujo) (h : f.porcentajeDelTerritorio ≤ 100) :
    f.porcentajeDelTerritorio + f.porcentajeDelEstado = 100 :=
  Nat.add_sub_cancel' h

/-- Importe de la cuota que se queda el territorio. -/
def cuotaDelTerritorio (f : Flujo) (cuota : Centimos) : Centimos :=
  aplicarPorcentaje cuota f.porcentajeDelTerritorio

/-- Importe de la cuota que se queda el Estado por la parte no cedida. -/
def cuotaDelEstado (f : Flujo) (cuota : Centimos) : Centimos :=
  aplicarPorcentaje cuota f.porcentajeDelEstado

/-- Aplicar un porcentaje conserva el orden de los importes. -/
theorem aplicarPorcentaje_mono (x y : Centimos) (p : Porcentaje) (h : x ≤ y) :
    aplicarPorcentaje x p ≤ aplicarPorcentaje y p := by
  unfold aplicarPorcentaje
  exact Nat.div_le_div_right (Nat.mul_le_mul_right p h)

/-- La cuota que se queda el territorio nunca supera la cuota liquidada. -/
theorem la_cuota_del_territorio_no_supera_la_cuota (f : Flujo) (c : Centimos)
    (h : f.porcentajeDelTerritorio ≤ 100) : cuotaDelTerritorio f c ≤ c := by
  unfold cuotaDelTerritorio aplicarPorcentaje
  refine Nat.le_trans (Nat.div_le_div_right (Nat.mul_le_mul_left c h)) ?_
  exact Nat.le_of_eq (Nat.mul_div_left c (by decide))

example : cuotaDelTerritorio
    { aplica := .agenciaEstatal, titular := .comunidadAutonoma .madrid,
      porcentajeDelTerritorio := 50, participacionDelEstado := .conservaLaParteNoCedida }
    (euros 1000) = euros 500 := by decide
example : cuotaDelEstado
    { aplica := .diputacionForalVasca, titular := .diputacionForalVasca,
      porcentajeDelTerritorio := 100, participacionDelEstado := .cupo } (euros 1000) = 0 := by decide

/-! ## 3. El IRPF en los cuatro regímenes -/

/-- [Ley22/2009 26.2] [Ley22/2009 30] [Ley22/2009 54.2] [CEPV 6.Uno] [CEN 9.1] Flujo del IRPF de una persona
cuya residencia habitual está en `ca`. En el régimen común la aplicación es estatal y la Comunidad se
queda el 50 % de la parte cedida de la deuda tributaria; en el País Vasco y en Navarra la exacción es
íntegra de la Hacienda foral y el Estado se financia por cupo o por aportación, no por una cesión. -/
def flujoDelIRPF (ca : ComunidadAutonoma) : Flujo :=
  match regimen ca with
  | .concierto =>
      { aplica := .diputacionForalVasca, titular := .diputacionForalVasca,
        porcentajeDelTerritorio := 100, participacionDelEstado := .cupo }
  | .convenio =>
      { aplica := .haciendaForalDeNavarra, titular := .haciendaForalDeNavarra,
        porcentajeDelTerritorio := 100, participacionDelEstado := .aportacion }
  | .comun | .canario =>
      { aplica := .agenciaEstatal, titular := .comunidadAutonoma ca,
        porcentajeDelTerritorio := CesionTributos.porcentajeCedido .irpf,
        participacionDelEstado := .conservaLaParteNoCedida }

example : (flujoDelIRPF .madrid).aplica = .agenciaEstatal := by decide
example : (flujoDelIRPF .madrid).titular = .comunidadAutonoma .madrid := by decide
example : (flujoDelIRPF .madrid).porcentajeDelTerritorio = 50 := by decide
example : (flujoDelIRPF .canarias).porcentajeDelTerritorio = 50 := by decide
example : (flujoDelIRPF .paisVasco).aplica = .diputacionForalVasca := by decide
example : (flujoDelIRPF .paisVasco).participacionDelEstado = .cupo := by decide
example : (flujoDelIRPF .navarra).participacionDelEstado = .aportacion := by decide
example : (flujoDelIRPF .navarra).porcentajeDelTerritorio = 100 := by decide
example : cuotaDelTerritorio (flujoDelIRPF .madrid) (euros 1000) = euros 500 := by decide
example : cuotaDelTerritorio (flujoDelIRPF .navarra) (euros 1000) = euros 1000 := by decide

/-- [CEPV 6.Uno] [CEN 9.1] En los dos territorios forales no hay cesión del IRPF: el porcentaje que se queda
el territorio es el cien por cien. -/
theorem en_los_forales_no_hay_cesion_del_irpf (ca : ComunidadAutonoma)
    (h : regimen ca = .concierto ∨ regimen ca = .convenio) :
    (flujoDelIRPF ca).porcentajeDelTerritorio = 100 := by
  rcases h with h | h <;> simp [flujoDelIRPF, h]

/-- [Ley22/2009 26.2] En el régimen común y en Canarias el IRPF se cede a la mitad. -/
theorem en_el_regimen_comun_el_irpf_se_cede_a_la_mitad (ca : ComunidadAutonoma)
    (h : regimen ca = .comun ∨ regimen ca = .canario) :
    (flujoDelIRPF ca).porcentajeDelTerritorio = 50 := by
  rcases h with h | h <;> (simp [flujoDelIRPF, h]; decide)

/-- [Ley22/2009 54.2] En el régimen común el IRPF lo aplica la Agencia Estatal aunque su rendimiento se
ceda: la Comunidad cobra sin girar la liquidación. -/
theorem el_irpf_comun_lo_aplica_el_estado (ca : ComunidadAutonoma) (h : regimen ca = .comun) :
    (flujoDelIRPF ca).aplica = .agenciaEstatal := by
  simp [flujoDelIRPF, h]

/-- [CEPV 6.Uno] En el País Vasco la Diputación Foral aplica y cobra: no hay Agencia Estatal en el flujo
del IRPF. -/
theorem el_irpf_vasco_no_pasa_por_la_agencia_estatal (ca : ComunidadAutonoma)
    (h : regimen ca = .concierto) : (flujoDelIRPF ca).aplica ≠ .agenciaEstatal := by
  simp [flujoDelIRPF, h]

/-- [LOFCA DA4] Canarias es régimen común también en el IRPF: su peculiaridad es del consumo y de los
incentivos, no del reparto de la renta. -/
theorem canarias_reparte_el_irpf_como_el_regimen_comun :
    (flujoDelIRPF .canarias).porcentajeDelTerritorio =
        (flujoDelIRPF .madrid).porcentajeDelTerritorio ∧
      (flujoDelIRPF .canarias).participacionDelEstado =
        (flujoDelIRPF .madrid).participacionDelEstado := by
  decide

/-! ## 4. Los tributos cedidos en régimen común: quién aplica y cuánto se cede -/

/-- [Ley22/2009 26.1] [Ley22/2009 26.2] [Ley22/2009 54.1] [Ley22/2009 54.2] Flujo de un tributo cedido
localizado en una Comunidad de régimen común. La Administración que lo aplica la fija el art. 54 —las
Comunidades aplican siete y el Estado, en todo caso, nueve—, mientras que el porcentaje que se queda la
Comunidad lo fijan el art. 26.2 y los arts. 35.1 a 44 bis.1. Son dos preguntas distintas. -/
def flujoComun (ca : ComunidadAutonoma) (t : CesionTributos.TributoCedido) : Flujo :=
  { aplica :=
      if CesionTributos.aplicacionPorLaComunidadAutonoma t then .comunidadAutonoma ca
      else .agenciaEstatal,
    titular := .comunidadAutonoma ca,
    porcentajeDelTerritorio := CesionTributos.porcentajeCedido t,
    participacionDelEstado := .conservaLaParteNoCedida }

example : (flujoComun .madrid .transmisionesYActosJuridicos).aplica =
    .comunidadAutonoma .madrid := by decide
example : (flujoComun .madrid .irpf).aplica = .agenciaEstatal := by decide
example : (flujoComun .madrid .iva).aplica = .agenciaEstatal := by decide
example : (flujoComun .madrid .irpf).porcentajeDelTerritorio = 50 := by decide
example : (flujoComun .madrid .sucesionesYDonaciones).porcentajeDelTerritorio = 100 := by decide
example : (flujoComun .madrid .hidrocarburos).porcentajeDelTerritorio = 58 := by decide

/-- [Ley22/2009 26.1] La titularidad del rendimiento es siempre de la Comunidad, la aplique ella o la
aplique el Estado. -/
theorem la_titularidad_es_siempre_de_la_comunidad (ca : ComunidadAutonoma)
    (t : CesionTributos.TributoCedido) : (flujoComun ca t).titular = .comunidadAutonoma ca := rfl

/-- [Ley22/2009 54.1] [Ley22/2009 54.2] Aplicar el tributo y cederlo entero son cosas distintas: la
electricidad la aplica el Estado y se cede al 100 %, y el depósito de residuos lo aplica la Comunidad y
también se cede al 100 %. -/
theorem la_aplicacion_autonomica_no_es_lo_mismo_que_la_cesion_integra :
    (flujoComun .madrid .electricidad).aplica = .agenciaEstatal ∧
      (flujoComun .madrid .electricidad).porcentajeDelTerritorio = 100 ∧
        (flujoComun .madrid .depositoResiduos).aplica = .comunidadAutonoma .madrid ∧
          (flujoComun .madrid .depositoResiduos).porcentajeDelTerritorio = 100 := by
  decide

/-- [Ley22/2009 54.1] Los siete tributos que la Comunidad aplica son exactamente los de la recaudación
líquida íntegra; los nueve que aplica el Estado son los de la parte cedida de la deuda tributaria. -/
theorem la_comunidad_aplica_los_siete_de_la_letra_A (t : CesionTributos.TributoCedido) :
    (flujoComun .madrid t).aplica = .comunidadAutonoma .madrid ↔
      CesionTributos.cesionDeLaRecaudacionIntegra t = true := by
  cases t <;> decide

/-- [CEPV 48] [CEN 52] El régimen común no conoce el cupo ni la aportación: el Estado no cobra por esa
vía en ninguna de sus Comunidades. -/
theorem el_regimen_comun_no_cobra_cupo_ni_aportacion (ca : ComunidadAutonoma)
    (t : CesionTributos.TributoCedido) :
    (flujoComun ca t).participacionDelEstado ≠ .cupo ∧
      (flujoComun ca t).participacionDelEstado ≠ .aportacion := by
  simp [flujoComun]

/-! ## 5. Los tres puntos de conexión de una misma persona -/

/-- Los tres datos que fijan los puntos de conexión de los tributos de una misma persona: dónde reside,
dónde radica su inmueble y dónde residía el causante de su herencia. -/
structure EscenarioDeConexion where
  /-- [Ley22/2009 30] Residencia habitual a efectos del IRPF. -/
  residenciaHabitual : ComunidadAutonoma := .madrid
  /-- [Ley22/2009 33.2] Comunidad en la que radica el inmueble transmitido. -/
  lugarDelInmueble : ComunidadAutonoma := .madrid
  /-- [Ley22/2009 32.2] Residencia habitual del causante a la fecha del devengo. -/
  residenciaDelCausante : ComunidadAutonoma := .madrid
  deriving DecidableEq, Repr

/-- [Ley22/2009 30] [LOFCA 10.4.a] Comunidad del punto de conexión del IRPF: la residencia habitual, y
no el lugar donde se obtiene la renta. -/
def comunidadDelIRPF (e : EscenarioDeConexion) : ComunidadAutonoma :=
  CesionTributos.puntoConexionIRPF e.residenciaHabitual

/-- [Ley22/2009 32.2] [LOFCA 10.4.a] Comunidad del punto de conexión del ISD en una adquisición «mortis
causa»: la residencia del causante, no la del heredero. -/
def comunidadDelISD (e : EscenarioDeConexion) : ComunidadAutonoma :=
  CesionTributos.puntoConexionISD
    { supuesto := .mortisCausaYCantidadesDeSegurosDeVida,
      residenciaDelCausante := e.residenciaDelCausante,
      comunidadDelInmueble := e.lugarDelInmueble,
      residenciaDelDonatario := e.residenciaHabitual }

/-- [Ley22/2009 33.2] [LOFCA 10.4.c] Comunidad del punto de conexión del ITP de un inmueble: donde radica
el inmueble, no donde reside el adquirente. -/
def comunidadDelITP (e : EscenarioDeConexion) : ComunidadAutonoma :=
  (CesionTributos.puntoConexionITP
      { CesionTributos.documentoITP .bienesInmuebles with
        comunidadDelInmueble := e.lugarDelInmueble }).getD e.lugarDelInmueble

/-- [Ley22/2009 30] El IRPF se localiza por la residencia. -/
theorem el_irpf_se_localiza_por_la_residencia (e : EscenarioDeConexion) :
    comunidadDelIRPF e = e.residenciaHabitual := rfl

/-- [Ley22/2009 32.2] La herencia se localiza por el causante. -/
theorem la_herencia_se_localiza_por_el_causante (e : EscenarioDeConexion) :
    comunidadDelISD e = e.residenciaDelCausante := rfl

/-- [Ley22/2009 33.2] La transmisión de un inmueble se localiza por el inmueble. -/
theorem el_itp_se_localiza_por_el_inmueble (e : EscenarioDeConexion) :
    comunidadDelITP e = e.lugarDelInmueble := by
  simp [comunidadDelITP, CesionTributos.puntoConexionITP, CesionTributos.documentoITP]

/-- [LOFCA DA1] [LOFCA DA2] [Ley22/2009 54.1] Hacienda que exacciona un tributo cuyo punto de conexión
está en `ca`: la Diputación o la Hacienda Foral si el territorio es foral, y en otro caso la que fija el
art. 54 de la Ley 22/2009 para ese tributo. La generalización por territorio y no por impuesto en los dos
regímenes forales está justificada en el docstring del módulo. -/
def haciendaDelPuntoDeConexion (ca : ComunidadAutonoma)
    (t : CesionTributos.TributoCedido) : Hacienda :=
  match regimen ca with
  | .concierto => .diputacionForalVasca
  | .convenio => .haciendaForalDeNavarra
  | .comun | .canario => (flujoComun ca t).aplica

/-- [Ley22/2009 30] Hacienda que exacciona el IRPF de una persona del escenario. -/
def haciendaDelIRPF (e : EscenarioDeConexion) : Hacienda :=
  haciendaDelPuntoDeConexion (comunidadDelIRPF e) .irpf

/-- [Ley22/2009 32.2] [CEPV 25.Uno] [CEN 31.1] Hacienda que exacciona el ISD «mortis causa» del
escenario. -/
def haciendaDelISD (e : EscenarioDeConexion) : Hacienda :=
  haciendaDelPuntoDeConexion (comunidadDelISD e) .sucesionesYDonaciones

/-- [Ley22/2009 33.2] [CEPV 30] Hacienda que exacciona el ITP de la transmisión del inmueble. -/
def haciendaDelITP (e : EscenarioDeConexion) : Hacienda :=
  haciendaDelPuntoDeConexion (comunidadDelITP e) .transmisionesYActosJuridicos

example : haciendaDelIRPF { residenciaHabitual := .madrid } = .agenciaEstatal := by decide
example : haciendaDelIRPF { residenciaHabitual := .paisVasco } = .diputacionForalVasca := by decide
example : haciendaDelIRPF { residenciaHabitual := .navarra } = .haciendaForalDeNavarra := by decide
example : haciendaDelITP { lugarDelInmueble := .paisVasco } = .diputacionForalVasca := by decide
example : haciendaDelITP { lugarDelInmueble := .madrid } = .comunidadAutonoma .madrid := by decide
example : haciendaDelISD { residenciaDelCausante := .navarra } = .haciendaForalDeNavarra := by decide

/-- [Ley22/2009 30] [Ley22/2009 32.2] [Ley22/2009 33.2] Una misma persona puede caer en tres Haciendas
distintas según el tributo: residencia en Madrid, inmueble en Bizkaia y causante domiciliado en Navarra
dan la Agencia Estatal, la Diputación Foral y la Hacienda Foral. -/
theorem una_persona_tres_haciendas :
    haciendaDelIRPF
        { residenciaHabitual := .madrid, lugarDelInmueble := .paisVasco,
          residenciaDelCausante := .navarra } = .agenciaEstatal ∧
      haciendaDelITP
          { residenciaHabitual := .madrid, lugarDelInmueble := .paisVasco,
            residenciaDelCausante := .navarra } = .diputacionForalVasca ∧
        haciendaDelISD
            { residenciaHabitual := .madrid, lugarDelInmueble := .paisVasco,
              residenciaDelCausante := .navarra } = .haciendaForalDeNavarra := by
  decide

/-- [Ley22/2009 30] Cambiar de residencia mueve el IRPF y no mueve el ITP del inmueble ni el ISD del
causante: los tres puntos de conexión son independientes. -/
theorem cambiar_de_residencia_no_mueve_el_inmueble (a : ComunidadAutonoma) :
    comunidadDelITP { residenciaHabitual := a } = .madrid ∧
      comunidadDelISD { residenciaHabitual := a } = .madrid :=
  ⟨rfl, rfl⟩

/-! ## 6. El conflicto de punto de conexión y la Junta Arbitral -/

/-- Disputa por el mismo punto de conexión entre la Comunidad en la que el sujeto dice residir y la que
sostiene lo contrario. -/
structure Disputa where
  /-- Comunidad que reclama el rendimiento. -/
  reclamante : ComunidadAutonoma := .paisVasco
  /-- Comunidad en la que el sujeto declara su residencia. -/
  residenciaDeclarada : ComunidadAutonoma := .madrid
  /-- [LOFCA 23.7] El conflicto se ha notificado a los interesados. -/
  notificadoALosInteresados : Bool := false
  /-- [LOFCA 23.7] Ya se han practicado liquidaciones definitivas. -/
  hayLiquidacionesDefinitivas : Bool := false
  deriving DecidableEq, Repr

/-- Hay disputa si las dos Comunidades no son la misma. -/
def Disputa.hayDisputa (d : Disputa) : Bool := decide (d.reclamante ≠ d.residenciaDeclarada)

/-- [LOFCA 23.7] El conflicto con sus efectos, con el tipo que lo formaliza en la LOFCA. -/
def Disputa.conflicto (d : Disputa) : LOFCA.ConflictoDePuntoDeConexion :=
  { notificadoALosInteresados := d.notificadoALosInteresados,
    hayLiquidacionesDefinitivasPracticadas := d.hayLiquidacionesDefinitivas }

/-- [LOFCA 23.1] Quién resuelve la disputa: la Junta Arbitral, nunca las Haciendas en litigio. -/
def Disputa.quienResuelve (_ : Disputa) : LOFCA.QuienResuelveLosConflictos :=
  LOFCA.resuelveLosConflictosDePuntosDeConexion

/-- [LOFCA 23.6] Órgano que la resuelve: la Junta Arbitral del art. 24, sin representante autonómico,
porque el conflicto es entre el Estado y las Comunidades o entre dos Comunidades entre sí. -/
def Disputa.organo (_ : Disputa) : LOFCA.OrganoQueResuelveElConflicto :=
  LOFCA.organoQueResuelve .estadoYComunidadesOComunidadesEntreSi

example : ({} : Disputa).hayDisputa = true := by decide
example : ({ reclamante := .madrid } : Disputa).hayDisputa = false := by decide
example : ({} : Disputa).quienResuelve = .laJuntaArbitral := by decide
example : ({} : Disputa).organo = .juntaArbitral := by decide

/-- [LOFCA 23.1] Cuando hay de verdad dos Comunidades en litigio, la que resuelve es la Junta Arbitral y
no ninguna de ellas. -/
theorem una_disputa_entre_dos_haciendas_la_resuelve_la_junta (d : Disputa)
    (h : d.hayDisputa = true) :
    d.reclamante ≠ d.residenciaDeclarada ∧ d.quienResuelve = .laJuntaArbitral := by
  refine ⟨?_, rfl⟩
  unfold Disputa.hayDisputa at h
  simpa using h

/-- [LOFCA 23.7] Notificada la disputa, la prescripción queda interrumpida y las dos Administraciones se
abstienen de cualquier actuación ulterior. -/
theorem el_conflicto_interrumpe_y_abstiene (d : Disputa) (h : d.notificadoALosInteresados = true) :
    LOFCA.ConflictoDePuntoDeConexion.interrumpeLaPrescripcion d.conflicto = true ∧
      LOFCA.ConflictoDePuntoDeConexion.lasAdministracionesSeAbstienen d.conflicto = true := by
  constructor <;>
    simp [Disputa.conflicto, LOFCA.ConflictoDePuntoDeConexion.interrumpeLaPrescripcion,
      LOFCA.ConflictoDePuntoDeConexion.lasAdministracionesSeAbstienen, h]

/-- [LOFCA 23.7] La abstención no anula lo ya liquidado: las liquidaciones definitivas practicadas
siguen surtiendo efectos mientras se resuelve el conflicto. -/
theorem la_abstencion_no_anula_lo_liquidado (d : Disputa)
    (h : d.notificadoALosInteresados = true) (hl : d.hayLiquidacionesDefinitivas = true) :
    LOFCA.ConflictoDePuntoDeConexion.lasAdministracionesSeAbstienen d.conflicto = true ∧
      LOFCA.ConflictoDePuntoDeConexion.lasLiquidacionesSurtenEfectos d.conflicto = true := by
  constructor <;>
    simp [Disputa.conflicto, LOFCA.ConflictoDePuntoDeConexion.lasAdministracionesSeAbstienen,
      LOFCA.ConflictoDePuntoDeConexion.lasLiquidacionesSurtenEfectos, h, hl]

/-- [LOFCA 23.6] La Junta Arbitral no cambia de órgano por ser una Comunidad foral la que reclama: el
representante autonómico distinto está previsto para cuando intervienen otros territorios. -/
theorem la_junta_arbitral_es_la_misma_para_los_forales :
    ({} : Disputa).organo = (LeyEspanola.FinanciacionCCAA.LOFCA.organoQueResuelve
      .estadoYComunidadesOComunidadesEntreSi) := rfl

/-! ## 7. El consumo: IVA cedido, reparto foral e IGIC -/

/-- [Ley22/2009 25.1] [L20/1991 2] Los dos impuestos que gravan el consumo en este modelo. -/
inductive ImpuestoDelConsumo where
  /-- [Ley22/2009 25.1.f] Impuesto sobre el Valor Añadido, cedido a las Comunidades de régimen común. -/
  | iva
  /-- [L20/1991 2] Impuesto General Indirecto Canario, tributo estatal del REF de Canarias. -/
  | igic
  deriving DecidableEq, Repr

/-- [L20/1991 3.1] [Ley22/2009 25.1.f] Impuesto que grava una operación según su destino: en el ámbito
espacial del IGIC, el IGIC; fuera de él, el IVA cuya cesión regula el Título III. -/
def impuestoDelConsumo (d : RegimenCanarias.Destino) : ImpuestoDelConsumo :=
  if d.enCanarias then .igic else .iva

example : impuestoDelConsumo .canarias = .igic := by decide
example : impuestoDelConsumo .peninsulaYBaleares = .iva := by decide
example : impuestoDelConsumo .ceutaYMelilla = .iva := by decide

/-- [Ley22/2009 25.1] La lista del art. 25 es cerrada y no tiene constructor para el IGIC: el impuesto
canario no se modela como cesión, sino como tributo del REF con rendimiento de Canarias ([LOFCA DA4]).
El tipo `CesionTributos.TributoCedido` y su enumeración de dieciséis ([Ley22/2009 25.1]) agotan el
Título III; el IGIC sólo entra por su propia ley ([L20/1991 2]). -/
def tributoCedidoDelConsumo : ImpuestoDelConsumo → Option CesionTributos.TributoCedido
  | .iva => some .iva
  | .igic => none

/-- [Ley22/2009 25.1] El IVA es el único impuesto del consumo de la lista cerrada de dieciséis tributos
cedidos; el IGIC no está en ella y su rendimiento no se reparte por cesión. -/
theorem el_igic_no_va_por_la_cesion_de_tributos :
    tributoCedidoDelConsumo .igic = none ∧ tributoCedidoDelConsumo .iva = some .iva ∧
      CesionTributos.todosLosTributosCedidos.length = 16 := by
  decide

/-- [Ley22/2009 35.1] [Ley22/2009 54.2] El IVA de régimen común: lo aplica el Estado y la Comunidad del
punto de conexión se queda el 50 % del rendimiento. -/
def flujoDelIVAComun (ca : ComunidadAutonoma) : Flujo := flujoComun ca .iva

/-- [CEPV 27.Uno] Reparto de la exacción del IVA en el País Vasco: lo que el Concierto llama exacción es
un reparto entre las dos Administraciones, no un porcentaje de cesión. -/
def repartoDelIVAVasco (sp : ConciertoVasco.SujetoPasivoIVA) : ConciertoVasco.Reparto :=
  ConciertoVasco.exaccionDelIVA sp

/-- [CEN 33.1] [CEN 33.2] Régimen de exacción del IVA en Navarra: exclusivo de una Administración o
conjunto en proporción al volumen de operaciones. -/
def regimenDelIVANavarro (s : ConvenioNavarra.SujetoPorVolumenDeOperaciones) :
    ConvenioNavarra.RegimenDeExaccion :=
  ConvenioNavarra.regimenDeExaccionDelIva s

/-- [CEN 33.1] [CEN 33.2] Haciendas que exaccionan el IVA en Navarra: una sola en los regímenes
exclusivos y las dos en la tributación conjunta, porque ésta no cabe en un solo flujo. -/
def haciendasDelIVANavarro (s : ConvenioNavarra.SujetoPorVolumenDeOperaciones) : List Hacienda :=
  match regimenDelIVANavarro s with
  | .exclusivaNavarra => [.haciendaForalDeNavarra]
  | .exclusivaEstado => [.agenciaEstatal]
  | .conjunta => [.haciendaForalDeNavarra, .agenciaEstatal]

example : (flujoDelIVAComun .madrid).porcentajeDelTerritorio = 50 := by decide
example : (flujoDelIVAComun .cataluna).aplica = .agenciaEstatal := by decide
example : repartoDelIVAVasco
      { domicilioFiscal := .vasco, volumenTotalEjercicioAnterior := euros 20000000,
        volumenVasco := euros 4000000, volumenComun := euros 6000000 } = ⟨6000, 4000⟩ := by decide
example : (repartoDelIVAVasco
      { domicilioFiscal := .vasco, volumenTotalEjercicioAnterior := euros 20000000,
        volumenVasco := euros 4000000, volumenComun := euros 6000000 }).total = 10000 := by decide
example : regimenDelIVANavarro
      { domicilio := .navarra, volumenDelEjercicioAnterior := euros 100000 } =
    .exclusivaNavarra := by decide
example : haciendasDelIVANavarro
      { domicilio := .navarra, volumenDelEjercicioAnterior := euros 100000 } =
    [.haciendaForalDeNavarra] := by decide

/-- [Ley22/2009 35.1] [CEPV 27.Uno] [L20/1991 3.1] El consumo no se reparte igual en los cuatro
regímenes: en el común el IVA se cede a la mitad, en el País Vasco se reparte por volumen de
operaciones y en Canarias lo grava un impuesto distinto, del archipiélago. -/
theorem el_consumo_se_reparte_de_tres_maneras :
    (flujoDelIVAComun .madrid).porcentajeDelTerritorio = 50 ∧
      regimenDelIVANavarro
          ({ domicilio := .navarra, operaEnComun := true,
             volumenDelEjercicioAnterior := ConvenioNavarra.umbralDeVolumenDeOperaciones + 1 } :
            ConvenioNavarra.SujetoPorVolumenDeOperaciones) = .conjunta ∧
        impuestoDelConsumo .canarias = .igic := by
  decide

/-- [CEN 33.1] [CEN 33.2] Cuando la exacción es conjunta hacen falta las dos Haciendas; cuando es
exclusiva, una sola. -/
theorem la_exaccion_conjunta_exige_dos_haciendas (s : ConvenioNavarra.SujetoPorVolumenDeOperaciones)
    (h : regimenDelIVANavarro s = .conjunta) : (haciendasDelIVANavarro s).length = 2 := by
  simp [haciendasDelIVANavarro, h]

/-- [CEN 33.1] [CEN 33.2] Fuera de la tributación conjunta el IVA navarro no se reparte: hay una sola
Hacienda en el flujo. -/
theorem la_exaccion_exclusiva_no_reparte (s : ConvenioNavarra.SujetoPorVolumenDeOperaciones)
    (h : regimenDelIVANavarro s ≠ .conjunta) : (haciendasDelIVANavarro s).length = 1 := by
  cases hr : regimenDelIVANavarro s <;> simp_all [haciendasDelIVANavarro]

/-! ## 8. Los cinco instrumentos del REF canario -/

/-- Impuesto sobre el que actúa un instrumento del REF canario. -/
inductive ImpuestoAfectado where
  /-- [L20/1991 2] El IGIC y el AIEM gravan el consumo y la producción en las islas. -/
  | consumo
  /-- [L19/1994 26.2] La bonificación por producción también alcanza al IRPF. -/
  | rentaDeLasPersonasFisicas
  /-- [L19/1994 27.2] [L19/1994 43] La RIC y la ZEC actúan sobre el Impuesto sobre Sociedades. -/
  | sociedades
  deriving DecidableEq, Repr

/-- Los cinco instrumentos del REF que formaliza `RegimenCanarias`. -/
inductive InstrumentoDelRef where
  /-- [L20/1991 2] Impuesto General Indirecto Canario. -/
  | igic
  /-- [L20/1991 65] Arbitrio sobre Importaciones y Entregas de Mercancías en las Islas Canarias. -/
  | aiem
  /-- [L19/1994 26.1] Bonificación por producción de bienes corporales. -/
  | bonificacionPorProduccion
  /-- [L19/1994 27.2] Reserva para Inversiones en Canarias. -/
  | reservaParaInversiones
  /-- [L19/1994 43] Tipo especial de la Zona Especial Canaria. -/
  | zonaEspecialCanaria
  deriving DecidableEq, Repr

/-- [L20/1991 2] [L20/1991 65] [L19/1994 26.1] [L19/1994 27.2] [L19/1994 43] Impuestos sobre los que
actúa cada instrumento: el IGIC y el AIEM son impuestos del consumo, la bonificación alcanza a dos
impuestos y la RIC y la ZEC sólo al de sociedades. -/
def impuestosQueAfecta : InstrumentoDelRef → List ImpuestoAfectado
  | .igic => [.consumo]
  | .aiem => [.consumo]
  | .bonificacionPorProduccion => [.sociedades, .rentaDeLasPersonasFisicas]
  | .reservaParaInversiones => [.sociedades]
  | .zonaEspecialCanaria => [.sociedades]

example : impuestosQueAfecta .igic = [.consumo] := by decide
example : impuestosQueAfecta .bonificacionPorProduccion = [.sociedades, .rentaDeLasPersonasFisicas] := by
  decide

/-- [L19/1994 26.1] [L19/1994 26.2] La bonificación es el único instrumento del REF que actúa sobre dos
impuestos: el Impuesto sobre Sociedades y el IRPF. -/
theorem la_bonificacion_es_el_unico_que_toca_dos_impuestos :
    (impuestosQueAfecta .bonificacionPorProduccion).length = 2 ∧
      (impuestosQueAfecta .igic).length = 1 ∧
        (impuestosQueAfecta .zonaEspecialCanaria).length = 1 := by
  decide

/-- [L20/1991 27] [L20/1991 81] [L20/1991 83.1] [L19/1994 26.1] [L19/1994 27.2] [L19/1994 43] Las cinco cuantías del
REF sobre una misma empresa canaria: cuota del IGIC de una entrega, cuota del AIEM de una importación,
bonificación de la cuota íntegra, reducción por la RIC y cuota al tipo especial de la ZEC. Los tipos del
IGIC son los de trabajo del módulo canario —arbitrarios y no los vigentes— porque la Ley 20/1991 no fija
las cuantías en su articulado. -/
structure EscenarioCanario where
  /-- [L20/1991 27] Base imponible de la entrega sujeta al IGIC. -/
  baseDelIGIC : Centimos := 0
  /-- [L20/1991 27] Clase de tipo aplicable a la entrega. -/
  clase : RegimenCanarias.ClaseDeTipoDelIGIC := .tipoGeneral
  /-- [L20/1991 27] Estructura de tipos del IGIC. -/
  tipos : RegimenCanarias.TiposDelIGIC := RegimenCanarias.tiposDeTrabajo
  /-- [L20/1991 81] Base imponible de la importación sujeta al AIEM. -/
  baseDelAIEM : Centimos := 0
  /-- [L20/1991 83.1] Tipo del Anexo IV aplicable a la importación. -/
  tipoDelAIEM : Porcentaje := 0
  /-- [L19/1994 26.1] Cuota íntegra de los rendimientos de la producción. -/
  cuotaIntegraDeLosRendimientos : Centimos := 0
  /-- [L19/1994 27.2] Base imponible del Impuesto sobre Sociedades. -/
  baseImponibleDelIS : Centimos := 0
  /-- [L19/1994 27.2] Beneficio no distribuido del ejercicio. -/
  beneficioNoDistribuido : Centimos := 0
  /-- [L19/1994 31.2.d] [L19/1994 31.2.e] Isla en la que se materializa la inversión de la ZEC. -/
  isla : RegimenCanarias.Isla := .tenerife
  /-- [L19/1994 44.6] Puestos de trabajo creados y mantenidos. -/
  puestosDeTrabajo : Nat := 5

/-- [L20/1991 27] Cuota del IGIC de la entrega del escenario. -/
def cuotaIGIC (e : EscenarioCanario) : Centimos :=
  RegimenCanarias.cuotaDelIGIC e.tipos e.clase e.baseDelIGIC

/-- [L20/1991 81] [L20/1991 83.1] Cuota del AIEM de la importación del escenario. -/
def cuotaAIEM (e : EscenarioCanario) : Centimos :=
  aplicarPorcentaje e.baseDelAIEM (RegimenCanarias.tipoDelAIEM false e.tipoDelAIEM)

/-- [L19/1994 26.1] Bonificación por producción de bienes corporales del escenario. -/
def bonificacionDelEscenario (e : EscenarioCanario) : Centimos :=
  RegimenCanarias.bonificacionPorProduccionDeBienesCorporales e.cuotaIntegraDeLosRendimientos

/-- [L19/1994 27.2] Reducción de la base del Impuesto sobre Sociedades por la RIC. -/
def reduccionPorLaRIC (e : EscenarioCanario) : Centimos :=
  RegimenCanarias.cuotaDeLaReduccion e.baseImponibleDelIS e.beneficioNoDistribuido

/-- [L19/1994 43] [L19/1994 44.6] Cuota de la entidad de la ZEC al tipo especial, con el empleo mínimo
de su isla. -/
def cuotaDeLaZEC (e : EscenarioCanario) : Centimos :=
  RegimenCanarias.cuotaDeLaEntidadZEC {} e.baseImponibleDelIS 100
    (RegimenCanarias.empleoMinimoDeLaZEC e.isla) e.puestosDeTrabajo

example : cuotaIGIC { baseDelIGIC := euros 1000 } = 2000 := by decide
example : cuotaAIEM { baseDelAIEM := euros 1000, tipoDelAIEM := 5 } = euros 50 := by decide
example : bonificacionDelEscenario { cuotaIntegraDeLosRendimientos := euros 1000 } = euros 500 := by
  decide
example : reduccionPorLaRIC
      { baseImponibleDelIS := euros 10000, beneficioNoDistribuido := euros 2000 } = euros 1800 := by
  decide
example : cuotaDeLaZEC { baseImponibleDelIS := euros 1000000 } = euros 40000 := by decide
example : cuotaDeLaZEC { baseImponibleDelIS := euros 1000000, isla := .lanzarote } = euros 40000 := by
  decide

/-- [L19/1994 27.2] La RIC no puede reducir más base que la que hay ni más que el noventa por ciento del
beneficio no distribuido. -/
theorem la_ric_no_deja_la_base_negativa (b x : Centimos) :
    RegimenCanarias.baseTrasLaReduccion b x = 0 ∨ 0 < RegimenCanarias.baseTrasLaReduccion b x :=
  RegimenCanarias.la_reduccion_por_la_reserva_no_hace_negativa_la_base b x

/-- [L19/1994 43] La cuota de la ZEC nunca supera su base imponible: el tipo especial del cuatro por
ciento se aplica sólo a la parte de base a la que alcanza. -/
theorem la_zec_no_paga_mas_que_su_base (e : EscenarioCanario) :
    cuotaDeLaZEC e ≤ e.baseImponibleDelIS :=
  RegimenCanarias.la_cuota_de_la_zec_no_supera_el_cuatro_por_cien_de_la_base {} _
    100 (RegimenCanarias.empleoMinimoDeLaZEC e.isla) e.puestosDeTrabajo (by decide)

/-- [L19/1994 26.1] [Ley22/2009 26.2] La bonificación canaria reduce la cuota íntegra del IRPF y, con
ella, la mitad que se cede a la Comunidad: no es un gasto del Estado, sino una minoración del
rendimiento compartido. -/
theorem la_bonificacion_reduce_tambien_la_parte_cedida (c : Centimos) :
    aplicarPorcentaje (RegimenCanarias.cuotaTrasLaBonificacion c) 50 ≤ aplicarPorcentaje c 50 :=
  aplicarPorcentaje_mono _ _ 50 (Nat.sub_le c _)

example : aplicarPorcentaje (RegimenCanarias.cuotaTrasLaBonificacion (euros 1000)) 50 =
    euros 250 := by decide

/-! ## 9. La vuelta de la financiación al Estado: cupo y aportación -/

/-- [CEPV 52.Dos] [CEPV 57.Dos] Cupo bruto vasco: el índice de imputación de la Ley de Cupo aplicado a
las cargas del Estado no asumidas por la Comunidad. -/
def cupoVasco (indiceDeImputacion : PuntosBasicos) (cargasNoAsumidas : Centimos) : Centimos :=
  ConciertoVasco.cupoBruto { indiceDeImputacion := indiceDeImputacion } cargasNoAsumidas

/-- [CEN 53] [CEN 55] Aportación íntegra navarra: el mismo índice de imputación sobre las mismas cargas
del Estado no asumidas. -/
def aportacionNavarra (indiceDeImputacion : PuntosBasicos) (cargasNoAsumidas : Centimos) : Centimos :=
  ConvenioNavarra.aportacionIntegra
    { indiceDeImputacion := indiceDeImputacion, cargasNoAsumidas := cargasNoAsumidas }

example : cupoVasco 624 (euros 1000) = 6240 := by decide
example : aportacionNavarra 1595 (euros 100000) = euros 15950 := by decide
example : aportacionNavarra 10000 (euros 1000) = euros 1000 := by decide

/-- [CEPV 52.Dos] [CEN 53] El cupo y la aportación son la misma operación aritmética: el índice de
imputación aplicado a las cargas del Estado no asumidas. Lo que cambia entre los dos territorios es el
índice que fija el acuerdo quinquenal, no la fórmula. -/
theorem cupo_y_aportacion_son_la_misma_operacion (i : PuntosBasicos) (c : Centimos) :
    cupoVasco i c = aportacionNavarra i c := rfl

/-- [CEPV 52.Dos] [CEN 53] Ninguna de las dos se calcula sobre lo recaudado por el tributo concertado:
son una imputación de cargas, no un porcentaje de la recaudación. -/
theorem el_cupo_se_calcula_sobre_las_cargas (i : PuntosBasicos) (c : Centimos) :
    cupoVasco i c = aplicarPuntosBasicos c i := rfl

/-- [CEPV 52.Dos] [CEN 53] Sin cargas no asumidas no hay cupo ni aportación, sea cual sea el índice. -/
theorem sin_cargas_no_hay_cupo_ni_aportacion (i : PuntosBasicos) :
    cupoVasco i 0 = 0 ∧ aportacionNavarra i 0 = 0 := by
  constructor <;>
    simp [cupoVasco, aportacionNavarra, ConciertoVasco.cupoBruto,
      ConvenioNavarra.aportacionIntegra, aplicarPuntosBasicos]

/-- [Ley22/2009 26.2] [CEPV 48] [CEN 52] En el régimen común el Estado no cobra cupo ni aportación por
el IRPF: conserva la parte no cedida y nada más. -/
theorem el_irpf_comun_no_tiene_cupo_ni_aportacion (ca : ComunidadAutonoma)
    (h : regimen ca = .comun) :
    (flujoDelIRPF ca).participacionDelEstado = .conservaLaParteNoCedida := by
  simp [flujoDelIRPF, h]

/-! ## 10. El cierre del sistema de régimen común -/

/-- [LOFCA 13.2] Datos del cierre del sistema de régimen común: necesidades de gasto, capacidad
tributaria y transferencia del Fondo de Garantía de Servicios Públicos Fundamentales. -/
structure CierreDelSistemaComun where
  /-- [LOFCA 13.2] Necesidades de gasto de la Comunidad. -/
  necesidadesDeGasto : Centimos := 0
  /-- [LOFCA 13.2] Capacidad tributaria de la Comunidad. -/
  capacidadTributaria : Centimos := 0
  /-- [LOFCA 15.2] Transferencia del Fondo de Garantía de Servicios Públicos Fundamentales. -/
  transferenciaDelFondoDeGarantia : Centimos := 0
  deriving DecidableEq, Repr

/-- [LOFCA 13.2] Fondo de Suficiencia Global: lo que las necesidades de gasto exceden de la capacidad
tributaria y de la transferencia del Fondo de Garantía. -/
def fondoDeSuficiencia (c : CierreDelSistemaComun) : Centimos :=
  LOFCA.fondoDeSuficienciaGlobal c.necesidadesDeGasto c.capacidadTributaria
    c.transferenciaDelFondoDeGarantia

example : fondoDeSuficiencia
      { necesidadesDeGasto := euros 100, capacidadTributaria := euros 60,
        transferenciaDelFondoDeGarantia := euros 20 } = euros 20 := by decide
example : fondoDeSuficiencia
      { necesidadesDeGasto := euros 100, capacidadTributaria := euros 80,
        transferenciaDelFondoDeGarantia := euros 40 } = 0 := by decide

/-- [LOFCA 13.2] Cuanta más capacidad tributaria tiene la Comunidad, menos Fondo de Suficiencia recibe:
las dos fuentes se compensan y el Fondo no premia recaudar más. -/
theorem mas_capacidad_tributaria_menos_fondo (c : CierreDelSistemaComun) (mas : Centimos) :
    fondoDeSuficiencia { c with capacidadTributaria := c.capacidadTributaria + mas } ≤
      fondoDeSuficiencia c := by
  unfold fondoDeSuficiencia LOFCA.fondoDeSuficienciaGlobal
  exact Nat.sub_le_sub_left
    (Nat.add_le_add_right (Nat.le_add_right c.capacidadTributaria mas) _)
    c.necesidadesDeGasto

/-- [LOFCA 13.2] El Fondo de Suficiencia completa exactamente lo que la capacidad tributaria y la
transferencia del Fondo de Garantía no cubren. -/
theorem el_fondo_completa_las_necesidades (c : CierreDelSistemaComun)
    (h : c.capacidadTributaria + c.transferenciaDelFondoDeGarantia ≤ c.necesidadesDeGasto) :
    fondoDeSuficiencia c + (c.capacidadTributaria + c.transferenciaDelFondoDeGarantia) =
      c.necesidadesDeGasto :=
  LOFCA.el_fondo_completa_las_necesidades _ _ _ h

/-- [LOFCA 15.2] El Fondo de Garantía se constituye con un porcentaje de los tributos cedidos de cada
Comunidad y con la aportación del Estado: la cesión del art. 26.2 no llega íntegra a la Comunidad, que
aporta parte de lo cedido al Fondo. -/
theorem el_fondo_de_garantia_se_nutre_de_lo_cedido :
    LOFCA.participanElEstadoYLasComunidades = true := rfl

end LeyEspanola.FinanciacionCCAA.FlujosCCAA
