import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.CE.Estructura

/-!
# Título III. Capítulo segundo. De la elaboración de las leyes (arts. 81-92)

Se formaliza:
* qué materias reserva la Constitución a ley orgánica ([CE 81.1]) y con qué mayoría se aprueban,
  modifican o derogan ([CE 81.2]);
* la delegación legislativa: materias excluidas ([CE 82.1]), ley de bases o de refundición
  ([CE 82.2]), forma, plazo y agotamiento ([CE 82.3]), contenido de las leyes de bases ([CE 82.4]),
  alcance del refundido ([CE 82.5]) y controles adicionales ([CE 82.6]);
* los límites de las leyes de bases ([CE 83]) y la oposición del Gobierno a las iniciativas
  contrarias a una delegación en vigor ([CE 84]);
* el nombre de la legislación delegada ([CE 85]);
* el decreto-ley: presupuesto habilitante y materias vedadas, comprobadas por número de artículo
  ([CE 86.1]); los treinta días y la convalidación o derogación ([CE 86.2]); la tramitación como
  proyecto de ley ([CE 86.3]);
* la iniciativa legislativa ([CE 87.1], [CE 87.2], [CE 87.3]), con las 500.000 firmas y las
  materias excluidas de la iniciativa popular;
* los proyectos de ley del Gobierno ([CE 88]) y la tramitación de las proposiciones ([CE 89.1],
  [CE 89.2]);
* el paso por el Senado: orden, plazos, veto, enmiendas y levantamiento del veto ([CE 90.1],
  [CE 90.2], [CE 90.3]);
* la sanción, promulgación y publicación en quince días ([CE 91]);
* el referéndum consultivo ([CE 92.1], [CE 92.2], [CE 92.3]).

Simplificaciones:
* Las mayorías se cuentan sobre miembros de derecho (`Núcleo/Votacion`). De la ley orgánica se
  modela la votación final del Congreso sobre el conjunto ([CE 81.2]); la intervención del Senado
  en las leyes orgánicas no añade una mayoría constitucional propia y queda fuera.
* Los plazos en meses dependen del calendario (`Núcleo/Tiempo`): aquí la conversión de dos meses a
  días entra como parámetro (`dosMeses`) y el plazo urgente se cuenta en días naturales, como dice
  el texto ([CE 90.3]).
* Lo que la Constitución deja a los Reglamentos de las Cámaras o a una ley orgánica de desarrollo
  ([CE 87.3], [CE 92.3]) se modela como parámetro o comprobando solo lo que fija la Constitución.
* El procedimiento interno de las Cámaras (mesa, ponencia, comisión, pleno) no está en la
  Constitución y no se modela.

Interpretación: «régimen de las Comunidades Autónomas» ([CE 86.1]) comprende los artículos del
Título VIII y otros preceptos autonómicos, y «la extraordinaria y urgente necesidad» es un
presupuesto que la Constitución no define. Por eso el ámbito se modela con los artículos afectados
más dos datos (`regimenAutonomico`, `institucionesBasicas`) que aporta quien aplica la norma.

Interpretación: la «ley de bases» del art. 82.2 no recibe nombre propio de ley orgánica; se exige
solo que la delegación se otorgue por ley de las Cortes, y para refundir, expresamente por ley
ordinaria, como dice el texto.

No queda ningún artículo de este capítulo sin regla: los arts. 81 a 92 se formalizan todos, y lo
que la Constitución deja abierto se modela como dato o parámetro y se explica en la declaración
correspondiente.
-/

namespace LeyEspanola.CE.TituloIII.Leyes

open LeyEspanola

/-! ## Art. 81. Las leyes orgánicas -/

/-- [CE 81.1] Materias que la Constitución reserva a ley orgánica: el desarrollo de los derechos
fundamentales y de las libertades públicas, la aprobación de los Estatutos de Autonomía, el régimen
electoral general y las demás previstas en la Constitución. -/
inductive MateriaOrganica where
  /-- [CE 81.1] Desarrollo de los derechos fundamentales y de las libertades públicas. -/
  | desarrolloDerechosFundamentales
  /-- [CE 81.1] Aprobación de los Estatutos de Autonomía. -/
  | estatutosDeAutonomia
  /-- [CE 81.1] Régimen electoral general. -/
  | regimenElectoralGeneral
  /-- [CE 81.1] Las demás materias que la Constitución reserva expresamente a ley orgánica (arts.
  8.2, 54, 55.2, 57.5, 87.3, 92.3, 122, 148.1...). -/
  | otrasPrevistas
  deriving Repr, DecidableEq

/-- Materia sobre la que puede versar una norma con rango de ley. Las reservadas a ley orgánica se
agrupan en `.organica`; las demás son las que el art. 87.3 nombra además de las orgánicas. -/
inductive Materia where
  /-- Materia no reservada a ley orgánica. -/
  | ordinaria
  /-- [CE 81.1] Materia reservada a ley orgánica. -/
  | organica (m : MateriaOrganica)
  /-- [CE 87.3] Materia tributaria. -/
  | tributaria
  /-- [CE 87.3] Materia de carácter internacional. -/
  | deCaracterInternacional
  /-- [CE 87.3] Prerrogativa de gracia. -/
  | prerrogativaDeGracia
  deriving Repr, DecidableEq

/-- ¿Es de las materias del art. 81.1? -/
def Materia.esOrganica : Materia → Bool
  | .organica _ => true
  | _ => false

/-- [CE 81.1] La materia está reservada a ley orgánica. -/
def Materia.ReservadaALeyOrganica (m : Materia) : Prop := m.esOrganica = true

instance (m : Materia) : Decidable m.ReservadaALeyOrganica :=
  inferInstanceAs (Decidable (m.esOrganica = true))

/-- [CE 81.2] Votación final del Congreso sobre el conjunto del proyecto de ley orgánica. -/
structure VotacionLeyOrganica where
  /-- Votación del Congreso. -/
  votacion : Votacion
  /-- ¿Se votó el conjunto del proyecto y no solo partes sueltas? -/
  sobreElConjunto : Bool
  deriving Repr, DecidableEq

/-- [CE 81.2] La aprobación, modificación o derogación de una ley orgánica exige mayoría absoluta
del Congreso en una votación final sobre el conjunto del proyecto. -/
def AprobadaLeyOrganica (v : VotacionLeyOrganica) : Prop :=
  v.sobreElConjunto = true ∧ Mayoria.absoluta.Alcanza v.votacion

instance (v : VotacionLeyOrganica) : Decidable (AprobadaLeyOrganica v) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Con 350 diputados, 176 votos a favor bastan para la mayoría absoluta del art. 81.2. -/
example : AprobadaLeyOrganica ⟨{ miembros := 350, aFavor := 176, enContra := 174 }, true⟩ := by decide

/-- 175 de 350 no es mayoría absoluta. -/
example : ¬ AprobadaLeyOrganica ⟨{ miembros := 350, aFavor := 175, enContra := 175 }, true⟩ := by decide

/-- La mayoría absoluta sobre partes sueltas no aprueba la ley orgánica: hace falta la votación
final sobre el conjunto. -/
example : ¬ AprobadaLeyOrganica ⟨{ miembros := 350, aFavor := 300, enContra := 50 }, false⟩ := by decide

/-- [CE 81.2] Sin mayoría absoluta del Congreso no hay ley orgánica, aunque la votación sea sobre el
conjunto. -/
theorem sin_mayoria_absoluta_no_hay_ley_organica (v : VotacionLeyOrganica)
    (h : ¬ Mayoria.absoluta.Alcanza v.votacion) : ¬ AprobadaLeyOrganica v := by
  intro hv
  exact h hv.2

/-- [CE 81.2] La mayoría absoluta del art. 81.2 implica mayoría simple, de modo que una ley orgánica
aprobada también habría superado el umbral ordinario de una votación. -/
theorem ley_organica_supera_la_mayoria_simple (v : VotacionLeyOrganica)
    (hc : v.votacion.Coherente) (h : AprobadaLeyOrganica v) :
    Mayoria.simple.Alcanza v.votacion :=
  Mayoria.absoluta_simple hc h.2

/-! ## Art. 82. La delegación legislativa -/

/-- [CE 82.2] Modalidad de la delegación: ley de bases para formar textos articulados o ley
ordinaria para refundir varios textos legales en uno solo. -/
inductive ClaseDelegacion where
  /-- [CE 82.2] Formación de textos articulados (ley de bases). -/
  | textosArticulados
  /-- [CE 82.2] Refundición de varios textos legales en uno solo (ley ordinaria). -/
  | refundido
  deriving Repr, DecidableEq

/-- [CE 82.5] Alcance de la autorización para refundir: mera formulación de un texto único, o
también regularizar, aclarar y armonizar los textos legales refundidos. -/
inductive AlcanceRefundido where
  /-- [CE 82.5] Mera formulación de un texto único. -/
  | soloTextoUnico
  /-- [CE 82.5] Incluye regularizar, aclarar y armonizar. -/
  | regularizarAclararYArmonizar
  deriving Repr, DecidableEq

/-- Delegación legislativa de las Cortes Generales al Gobierno (art. 82). -/
structure Delegacion where
  /-- [CE 82.2] Ley que la otorga: ley de bases o ley ordinaria. -/
  ley : TipoNorma
  /-- [CE 82.2] Textos articulados o refundido. -/
  clase : ClaseDelegacion
  /-- [CE 82.1] Materia delegada, que no puede ser de las del art. 81. -/
  materia : Materia
  /-- [CE 82.3] Destinatario: solo el Gobierno. -/
  destinatario : Organo
  /-- [CE 82.3] Otorgada de forma expresa y no implícita. -/
  expresa : Bool
  /-- [CE 82.3] Plazo para su ejercicio; `none` sería por tiempo indeterminado. -/
  plazo : Option Plazo
  /-- [CE 82.3] ¿Permite subdelegar en autoridades distintas del Gobierno? -/
  subdelega : Bool
  /-- [CE 82.3] ¿Se ha agotado por la publicación de la norma correspondiente? -/
  agotada : Bool
  /-- [CE 82.4] Delimita con precisión el objeto y alcance de la delegación. -/
  delimitaObjetoYAlcance : Bool
  /-- [CE 82.4] Fija los principios y criterios que han de seguirse. -/
  fijaPrincipiosYCriterios : Bool
  /-- [CE 82.5] ¿Determina el ámbito normativo de la delegación? -/
  determinaAmbitoNormativo : Bool
  /-- [CE 82.5] Alcance de la autorización, solo para el refundido. -/
  alcance : Option AlcanceRefundido
  /-- [CE 82.6] Fórmulas adicionales de control que establece la ley de delegación. -/
  controlesAdicionales : List String
  deriving Repr

/-- [CE 82.1] [CE 82.3] [CE 82.4] [CE 82.5] Delegación válida: la otorga una ley de las Cortes
para una materia concreta no reservada a ley orgánica, al Gobierno, de forma expresa, con plazo y
sin subdelegación. Si su objeto es formar textos articulados, la ley de bases ha de delimitar el
objeto y el alcance y fijar los principios y criterios ([CE 82.4]); si es refundir, ha de ser ley
ordinaria, determinar el ámbito normativo y fijar el alcance ([CE 82.5]). -/
def Delegacion.Valida (d : Delegacion) : Prop :=
  (d.ley = .leyOrganica ∨ d.ley = .leyOrdinaria) ∧
  ¬ d.materia.ReservadaALeyOrganica ∧
  d.destinatario = .gobierno ∧
  d.expresa = true ∧
  d.plazo ≠ none ∧
  d.subdelega = false ∧
  (d.clase = .textosArticulados →
    d.delimitaObjetoYAlcance = true ∧ d.fijaPrincipiosYCriterios = true) ∧
  (d.clase = .refundido →
    d.ley = .leyOrdinaria ∧ d.determinaAmbitoNormativo = true ∧ d.alcance ≠ none)

instance (d : Delegacion) : Decidable d.Valida := by
  unfold Delegacion.Valida
  infer_instance

/-- Delegación típica: ley ordinaria de bases, al Gobierno, expresa, con plazo y delimitada. -/
def delegacionTipica : Delegacion :=
  { ley := .leyOrdinaria
    clase := .textosArticulados
    materia := .ordinaria
    destinatario := .gobierno
    expresa := true
    plazo := some (Plazo.meses 6)
    subdelega := false
    agotada := false
    delimitaObjetoYAlcance := true
    fijaPrincipiosYCriterios := true
    determinaAmbitoNormativo := true
    alcance := none
    controlesAdicionales := [] }

/-- [CE 82.2] [CE 82.3] La ley de bases típica es una delegación válida. -/
example : delegacionTipica.Valida := by decide

/-- La delegación no puede hacerse a una Cámara: se otorga al Gobierno. -/
example : ¬ ({ delegacionTipica with destinatario := .camara .congreso } : Delegacion).Valida := by
  decide

/-- No hay delegación por tiempo indeterminado. -/
example : ¬ ({ delegacionTipica with plazo := none } : Delegacion).Valida := by decide

/-- No hay delegación implícita. -/
example : ¬ ({ delegacionTipica with expresa := false } : Delegacion).Valida := by decide

/-- No cabe subdelegar en autoridades distintas del Gobierno. -/
example : ¬ ({ delegacionTipica with subdelega := true } : Delegacion).Valida := by decide

/-- [CE 82.4] Una ley de bases que no fija los principios y criterios no vale como delegación. -/
example : ¬ ({ delegacionTipica with fijaPrincipiosYCriterios := false } : Delegacion).Valida := by
  decide

/-- [CE 82.5] Una delegación para refundir requiere ley ordinaria, ámbito normativo y alcance
fijado. -/
example : ¬ ({ delegacionTipica with
      clase := .refundido, alcance := none } : Delegacion).Valida := by decide

/-- [CE 82.1] No se delega la potestad de dictar normas con rango de ley sobre las materias del
art. 81: la ley orgánica no es objeto de delegación. -/
theorem no_se_delega_materia_de_ley_organica (d : Delegacion)
    (h : d.materia.ReservadaALeyOrganica) : ¬ d.Valida := by
  intro hv
  exact hv.2.1 h

/-- [CE 82.1] Corolario: la aprobación de los Estatutos de Autonomía no puede delegarse. -/
theorem los_estatutos_no_se_delegan : ¬ ({ delegacionTipica with
    materia := .organica .estatutosDeAutonomia } : Delegacion).Valida := by
  decide

/-- [CE 82.3] La delegación se agota por el uso que de ella haga el Gobierno con la publicación de
la norma: agotada, ya no habilita para dictar otra. -/
def Delegacion.PuedeDictar (d : Delegacion) : Prop := d.Valida ∧ d.agotada = false

instance (d : Delegacion) : Decidable d.PuedeDictar :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 82.3] Una delegación agotada no permite dictar más normas con rango de ley. -/
theorem delegacion_agotada_no_habilita (d : Delegacion) (h : d.agotada = true) :
    ¬ d.PuedeDictar := by
  simp [Delegacion.PuedeDictar, h]

/-- [CE 82.3] Tampoco permite dictar nada una delegación que no sea válida. -/
theorem sin_delegacion_valida_no_hay_norma_delegada (d : Delegacion) (h : ¬ d.Valida) :
    ¬ d.PuedeDictar := fun hd => h hd.1

/-- [CE 82.2] Si el objeto es refundir, la delegación se otorga por ley ordinaria. -/
theorem el_refundido_va_por_ley_ordinaria (d : Delegacion) (h : d.Valida)
    (hc : d.clase = .refundido) : d.ley = .leyOrdinaria :=
  (h.2.2.2.2.2.2.2 hc).1

/-- [CE 82.6] Las fórmulas adicionales de control que la ley de delegación puede establecer no
condicionan su validez. Queda fuera el «sin perjuicio de la competencia propia de los Tribunales»,
que pertenece al Título VI y aquí no se modela. -/
theorem los_controles_adicionales_no_invalidan (d : Delegacion) (c : List String)
    (h : d.Valida) : ({ d with controlesAdicionales := c } : Delegacion).Valida := h

/-! ## Art. 83. Límites de las leyes de bases -/

/-- [CE 82.2] Ley de bases: la ley de delegación cuyo objeto es la formación de textos articulados. -/
structure LeyDeBases where
  /-- [CE 83.a] ¿Autoriza la modificación de la propia ley de bases? -/
  autorizaModificarLaPropiaLeyDeBases : Bool
  /-- [CE 83.b] ¿Faculta para dictar normas con carácter retroactivo? -/
  facultaNormasRetroactivas : Bool
  deriving Repr, DecidableEq

/-- [CE 83] Las leyes de bases no pueden autorizar la modificación de sí mismas ni facultar para
dictar normas con carácter retroactivo. -/
def LeyDeBases.Conforme (l : LeyDeBases) : Prop :=
  l.autorizaModificarLaPropiaLeyDeBases = false ∧ l.facultaNormasRetroactivas = false

instance (l : LeyDeBases) : Decidable l.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 83] Una ley de bases conforme y los dos defectos que el art. 83 prohíbe. -/
example : LeyDeBases.Conforme ⟨false, false⟩ := by decide
example : ¬ LeyDeBases.Conforme ⟨true, false⟩ := by decide
example : ¬ LeyDeBases.Conforme ⟨false, true⟩ := by decide

/-- [CE 83.b] Una ley de bases no puede habilitar al Gobierno para dictar normas retroactivas. -/
theorem una_ley_de_bases_no_es_retroactiva (l : LeyDeBases)
    (h : l.facultaNormasRetroactivas = true) : ¬ l.Conforme := by
  simp [LeyDeBases.Conforme, h]

/-- [CE 83.a] Tampoco puede autorizar que se modifique ella misma: la delegación no se
autorregula. -/
theorem una_ley_de_bases_no_se_modifica_a_si_misma (l : LeyDeBases)
    (h : l.autorizaModificarLaPropiaLeyDeBases = true) : ¬ l.Conforme := by
  simp [LeyDeBases.Conforme, h]

/-! ## Art. 84. Oposición del Gobierno e iniciativas contrarias a una delegación -/

/-- Proposición de ley o enmienda en tramitación ([CE 84]). -/
structure PropuestaEnTramite where
  /-- ¿Es contraria a una delegación legislativa en vigor? -/
  contrariaADelegacionEnVigor : Bool
  /-- ¿El Gobierno ejerce la facultad de oponerse a su tramitación? -/
  gobiernoSeOpone : Bool
  deriving Repr, DecidableEq

/-- [CE 84] El Gobierno está facultado para oponerse a la tramitación de una proposición de ley o
enmienda contraria a una delegación legislativa en vigor. -/
def PropuestaEnTramite.OposicionProcedente (p : PropuestaEnTramite) : Prop :=
  p.contrariaADelegacionEnVigor = true

instance (p : PropuestaEnTramite) : Decidable p.OposicionProcedente :=
  inferInstanceAs (Decidable (_ = true))

/-- [CE 84] Con oposición procedente, la iniciativa no sigue su tramitación. -/
def PropuestaEnTramite.SigueTramitacion (p : PropuestaEnTramite) : Prop :=
  ¬ (p.OposicionProcedente ∧ p.gobiernoSeOpone = true)

instance (p : PropuestaEnTramite) : Decidable p.SigueTramitacion :=
  inferInstanceAs (Decidable (¬ _))

example : ¬ PropuestaEnTramite.SigueTramitacion ⟨true, true⟩ := by decide
example : PropuestaEnTramite.SigueTramitacion ⟨true, false⟩ := by decide

/-- Contra una iniciativa que no es contraria a la delegación, la facultad de oposición no
procede. -/
example : ¬ PropuestaEnTramite.OposicionProcedente ⟨false, true⟩ := by decide

/-- [CE 84] Lo que no puede el Gobierno es paralizar una iniciativa conforme con la delegación en
vigor: su facultad de oposición solo alcanza a las contrarias. -/
theorem el_gobierno_no_para_una_iniciativa_conforme (p : PropuestaEnTramite)
    (h : p.contrariaADelegacionEnVigor = false) : p.SigueTramitacion := by
  simp [PropuestaEnTramite.SigueTramitacion, PropuestaEnTramite.OposicionProcedente, h]

/-- [CE 84] Alcance de la proposición de ley de derogación que cabe presentar. -/
inductive AlcanceDerogacion where
  /-- Derogación total de la ley de delegación. -/
  | total
  /-- Derogación parcial de la ley de delegación. -/
  | parcial
  deriving Repr, DecidableEq

/-- [CE 84] En tal supuesto cabe presentar una proposición de ley para la derogación total o
parcial de la ley de delegación. -/
def PropuestaEnTramite.AdmiteDerogacion (p : PropuestaEnTramite) (_ : AlcanceDerogacion) : Prop :=
  p.contrariaADelegacionEnVigor = true

instance (p : PropuestaEnTramite) (a : AlcanceDerogacion) : Decidable (p.AdmiteDerogacion a) :=
  inferInstanceAs (Decidable (_ = true))

example : PropuestaEnTramite.AdmiteDerogacion ⟨true, true⟩ .total := by decide
example : PropuestaEnTramite.AdmiteDerogacion ⟨true, true⟩ .parcial := by decide
example : ¬ PropuestaEnTramite.AdmiteDerogacion ⟨false, true⟩ .total := by decide

/-- [CE 84] La vía de la derogación existe precisamente frente a la iniciativa contraria a la
delegación en vigor. -/
theorem la_derogacion_solo_cabe_contra_la_delegacion (p : PropuestaEnTramite)
    (a : AlcanceDerogacion) (h : p.AdmiteDerogacion a) : p.contrariaADelegacionEnVigor = true := h

/-! ## Art. 85. El nombre de la legislación delegada -/

/-- [CE 85] Las disposiciones del Gobierno que contienen legislación delegada reciben el título de
Decretos Legislativos.

Interpretación: el texto solo dice qué nombre recibe la legislación delegada; se modela que la
disposición del Gobierno que no contiene legislación delegada no es un Decreto Legislativo. -/
def TituloQueCorresponde (contieneLegislacionDelegada : Bool) : Option TipoNorma :=
  if contieneLegislacionDelegada then some .decretoLegislativo else none

example : TituloQueCorresponde true = some .decretoLegislativo := by decide
example : TituloQueCorresponde false ≠ some .decretoLegislativo := by decide

/-- [CE 85] Una disposición del Gobierno con legislación delegada es un Decreto Legislativo. -/
theorem la_legislacion_delegada_es_decreto_legislativo :
    TituloQueCorresponde true = some .decretoLegislativo := rfl

/-- [CE 85] Y un decreto legislativo solo lo es si contiene legislación delegada. -/
theorem solo_hay_decreto_legislativo_con_delegacion (c : Bool)
    (h : TituloQueCorresponde c = some .decretoLegislativo) : c = true := by
  cases c with
  | true => rfl
  | false => exact absurd h (by decide)

/-! ## Art. 86. Decretos-leyes -/

/-- ¿Alguno de estos artículos está en el título `t` de la Constitución? -/
def AfectaTitulo (articulos : List Articulo) (t : Titulo) : Bool :=
  articulos.any (fun a => a.enTitulo t)

/-- [CE 86.1] Ámbito material de una disposición del Gobierno: los preceptos constitucionales que
afecta y las materias que el texto nombra sin número de artículo. -/
structure Ambito where
  /-- Artículos de la Constitución afectados. -/
  articulos : List Articulo := []
  /-- [CE 86.1] ¿Afecta al ordenamiento de las instituciones básicas del Estado? -/
  institucionesBasicas : Bool := false
  /-- [CE 86.1] ¿Afecta al régimen de las Comunidades Autónomas (más allá de los artículos del
  Título VIII que se comprueban por número)? -/
  regimenAutonomico : Bool := false
  /-- [CE 86.1] ¿Afecta al Derecho electoral general? -/
  derechoElectoralGeneral : Bool := false
  deriving Repr, DecidableEq

/-- [CE 86.1] Materias que un decreto-ley no puede afectar: el ordenamiento de las instituciones
básicas del Estado, los derechos, deberes y libertades del Título I, el régimen de las Comunidades
Autónomas y el Derecho electoral general. Los derechos del Título I y el régimen autonómico se
comprueban por número de artículo (`Estructura.lean`). -/
def Ambito.Vedado (a : Ambito) : Prop :=
  a.institucionesBasicas = true ∨ AfectaTitulo a.articulos .i = true ∨
  a.regimenAutonomico = true ∨ AfectaTitulo a.articulos .viii = true ∨
  a.derechoElectoralGeneral = true

instance (a : Ambito) : Decidable a.Vedado := by
  unfold Ambito.Vedado
  infer_instance

/-- [CE 86.2] Lo que el Congreso acuerda sobre el decreto-ley: convalidarlo o derogarlo. -/
inductive Pronunciamiento where
  /-- [CE 86.2] Convalidación. -/
  | convalidacion
  /-- [CE 86.2] Derogación. -/
  | derogacion
  deriving Repr, DecidableEq

/-- Disposición legislativa provisional del Gobierno en caso de extraordinaria y urgente necesidad
(art. 86). -/
structure DecretoLey where
  /-- [CE 86.1] Concurre la extraordinaria y urgente necesidad. -/
  urgenteNecesidad : Bool
  /-- [CE 86.1] Materias que afecta. -/
  ambito : Ambito := {}
  /-- [CE 86.2] Días desde la promulgación hasta el debate y votación de totalidad. -/
  dias : Nat
  /-- [CE 86.2] El Congreso se convocó al efecto. -/
  congresoConvocado : Bool := true
  /-- [CE 86.2] Pronunciamiento expreso del Congreso; `none` si no lo hubo. -/
  pronunciamiento : Option Pronunciamiento := none
  deriving Repr

/-- [CE 86.1] Un decreto-ley solo cabe con extraordinaria y urgente necesidad y fuera de las
materias vedadas. -/
def DecretoLey.Permitido (d : DecretoLey) : Prop :=
  d.urgenteNecesidad = true ∧ ¬ d.ambito.Vedado

instance (d : DecretoLey) : Decidable d.Permitido :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 86.2] El Congreso ha de debatirlo y votarlo en los treinta días siguientes a la
promulgación. -/
def DecretoLey.DentroDelPlazo (d : DecretoLey) : Prop := d.dias ≤ 30

instance (d : DecretoLey) : Decidable d.DentroDelPlazo :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [CE 86.2] El Congreso ha de pronunciarse expresamente sobre la convalidación o la derogación. -/
def DecretoLey.SePronuncia (d : DecretoLey) : Prop :=
  d.pronunciamiento = some .convalidacion ∨ d.pronunciamiento = some .derogacion

instance (d : DecretoLey) : Decidable d.SePronuncia :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [CE 86.2] Sometimiento inmediato: dentro de los treinta días, con el Congreso convocado y con
pronunciamiento expreso sobre convalidación o derogación. -/
def DecretoLey.Tramitado (d : DecretoLey) : Prop :=
  d.DentroDelPlazo ∧ d.congresoConvocado = true ∧ d.SePronuncia

instance (d : DecretoLey) : Decidable d.Tramitado :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 86.1] [CE 86.2] Un decreto-ley está vigente si se dictó con extraordinaria y urgente
necesidad, sin invadir las materias vedadas, y el Congreso lo convalida en plazo. -/
def DecretoLey.Vigente (d : DecretoLey) : Prop :=
  d.Permitido ∧ d.Tramitado ∧ d.pronunciamiento = some .convalidacion

instance (d : DecretoLey) : Decidable d.Vigente :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Decreto-ley de urgencia ordinaria, convalidado en plazo. -/
example : DecretoLey.Vigente ⟨true, { articulos := [97, 103] }, 20, true, some .convalidacion⟩ := by
  decide

/-- [CE 86.1] [CE 86.2] Un decreto-ley que toca un derecho del Título I no es válido aunque se
convalide. -/
example : ¬ DecretoLey.Vigente ⟨true, { articulos := [24] }, 20, true, some .convalidacion⟩ := by
  decide

/-- [CE 86.2] Fuera de los treinta días no hay convalidación posible. -/
example : ¬ DecretoLey.Vigente ⟨true, { articulos := [97] }, 31, true, some .convalidacion⟩ := by
  decide

/-- [CE 86.2] Un decreto-ley derogado no está vigente. -/
example : ¬ DecretoLey.Vigente ⟨true, { articulos := [97] }, 10, true, some .derogacion⟩ := by
  decide

/-- [CE 86.1] Un decreto-ley no puede regular el régimen electoral general. -/
theorem decreto_ley_no_regula_el_regimen_electoral (d : DecretoLey)
    (h : d.ambito.derechoElectoralGeneral = true) : ¬ d.Permitido := by
  intro hd
  exact hd.2 (Or.inr (Or.inr (Or.inr (Or.inr h))))

/-- [CE 86.1] Un decreto-ley no puede afectar a los derechos, deberes y libertades del Título I. -/
theorem decreto_ley_no_afecta_al_titulo_i (d : DecretoLey)
    (h : AfectaTitulo d.ambito.articulos .i = true) : ¬ d.Permitido := by
  intro hd
  exact hd.2 (Or.inr (Or.inl h))

/-- [CE 86.1] Un decreto-ley no puede afectar al régimen de las Comunidades Autónomas: ni a los
artículos del Título VIII ni a lo que la disposición declare autonómico. -/
theorem decreto_ley_no_afecta_a_las_comunidades_autonomas (d : DecretoLey)
    (h : AfectaTitulo d.ambito.articulos .viii = true) : ¬ d.Permitido := by
  intro hd
  exact hd.2 (Or.inr (Or.inr (Or.inr (Or.inl h))))

/-- [CE 86.1] Un decreto-ley no puede tocar el ordenamiento de las instituciones básicas del
Estado. -/
theorem decreto_ley_no_afecta_a_las_instituciones_basicas (d : DecretoLey)
    (h : d.ambito.institucionesBasicas = true) : ¬ d.Permitido := by
  intro hd
  exact hd.2 (Or.inl h)

/-- [CE 86.1] Sin extraordinaria y urgente necesidad no hay decreto-ley. -/
theorem sin_urgente_necesidad_no_hay_decreto_ley (d : DecretoLey)
    (h : d.urgenteNecesidad = false) : ¬ d.Permitido := by
  simp [DecretoLey.Permitido, h]

/-- [CE 86.2] Un decreto-ley no convalidado no está vigente: la convalidación es condición de
permanencia en el ordenamiento. -/
theorem sin_convalidacion_no_hay_vigencia (d : DecretoLey)
    (h : d.pronunciamiento ≠ some .convalidacion) : ¬ d.Vigente := by
  simp [DecretoLey.Vigente, h]

/-- [CE 86.3] Durante los treinta días del art. 86.2 las Cortes pueden tramitar el decreto-ley como
proyecto de ley por el procedimiento de urgencia. -/
def CabeTramitacionComoProyecto (dia : Dia) : Prop := DentroDeDias 0 dia 30

instance (dia : Dia) : Decidable (CabeTramitacionComoProyecto dia) :=
  inferInstanceAs (Decidable (DentroDeDias 0 dia 30))

/-- El día 30, último del plazo, aún cabe; el 31 ya no. -/
example : CabeTramitacionComoProyecto 30 := by decide
example : ¬ CabeTramitacionComoProyecto 31 := by decide

/-- [CE 86.3] Pasado el plazo del art. 86.2 ya no cabe la tramitación como proyecto de ley por esta
vía. -/
theorem fuera_de_plazo_no_hay_tramitacion_como_proyecto (dia : Nat) (h : 30 < dia) :
    ¬ CabeTramitacionComoProyecto dia := by
  intro hd
  have hd' : dia ≤ 30 := hd.2
  exact Nat.not_le.mpr h hd'

/-! ## Art. 87. La iniciativa legislativa -/

-- ENLACE: CE art. 166 (TituloX) replica esta regla en su propia versión de `PuedeIniciar`.
/-- [CE 87.1] Los sujetos de la iniciativa legislativa del art. 87.1: el Gobierno, el Congreso y el
Senado. La Constitución remite su ejercicio a los Reglamentos de las Cámaras, que aquí no se
modelan. -/
def IniciativaSinRequisitos : SujetoIniciativa → Prop
  | .gobierno | .congreso | .senado => True
  | _ => False

instance : (s : SujetoIniciativa) → Decidable (IniciativaSinRequisitos s)
  | .gobierno => isTrue trivial
  | .congreso => isTrue trivial
  | .senado => isTrue trivial
  | .asambleaAutonomica => isFalse (by simp [IniciativaSinRequisitos])
  | .popular => isFalse (by simp [IniciativaSinRequisitos])

/-- [CE 87.1] [CE 87.3] El Gobierno está en la lista del art. 87.1; la iniciativa popular no, tiene
su propio régimen. -/
example : IniciativaSinRequisitos .gobierno := by decide
example : ¬ IniciativaSinRequisitos .popular := by decide

/-- [CE 87.1] El Gobierno, el Congreso y el Senado pueden iniciar leyes; la iniciativa popular y la
autonómica tienen sus propios requisitos ([CE 87.2], [CE 87.3]). -/
theorem el_gobierno_y_las_camaras_inician_leyes :
    IniciativaSinRequisitos .gobierno ∧ IniciativaSinRequisitos .congreso ∧
    IniciativaSinRequisitos .senado := by decide

/-- [CE 87.2] Vías de la iniciativa de las Asambleas de las Comunidades Autónomas. -/
inductive ViaAutonomica where
  /-- [CE 87.2] Solicitar del Gobierno la adopción de un proyecto de ley. -/
  | solicitudDeProyecto
  /-- [CE 87.2] Remitir a la Mesa del Congreso una proposición de ley. -/
  | proposicionDeLey
  deriving Repr, DecidableEq

/-- [CE 87.2] Iniciativa de una Asamblea de Comunidad Autónoma. -/
structure IniciativaAutonomica where
  /-- Vía elegida. -/
  via : ViaAutonomica
  /-- Miembros de la Asamblea delegados para su defensa ante el Congreso. -/
  delegados : Nat
  deriving Repr, DecidableEq

/-- [CE 87.2] Solo cabe delegar un máximo de tres miembros de la Asamblea. -/
def IniciativaAutonomica.Conforme (i : IniciativaAutonomica) : Prop := i.delegados ≤ 3

instance (i : IniciativaAutonomica) : Decidable i.Conforme :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [CE 87.2] Tres delegados caben; cuatro no. -/
example : IniciativaAutonomica.Conforme ⟨.proposicionDeLey, 3⟩ := by decide
example : ¬ IniciativaAutonomica.Conforme ⟨.proposicionDeLey, 4⟩ := by decide

/-- [CE 87.2] Cuatro miembros delegados exceden el máximo de tres que fija el texto. -/
theorem no_caben_mas_de_tres_delegados (i : IniciativaAutonomica) (h : 3 < i.delegados) :
    ¬ i.Conforme := by
  intro hi
  simp only [IniciativaAutonomica.Conforme] at hi
  omega

/-- [CE 87.3] Materias en las que no procede la iniciativa popular: las propias de ley orgánica, las
tributarias, las de carácter internacional y lo relativo a la prerrogativa de gracia. -/
def AdmiteIniciativaPopular : Materia → Prop
  | .ordinaria => True
  | .organica _ => False
  | .tributaria => False
  | .deCaracterInternacional => False
  | .prerrogativaDeGracia => False

instance (m : Materia) : Decidable (AdmiteIniciativaPopular m) := by
  cases m with
  | organica _ => exact isFalse (by simp [AdmiteIniciativaPopular])
  | ordinaria => exact isTrue trivial
  | tributaria => exact isFalse (by simp [AdmiteIniciativaPopular])
  | deCaracterInternacional => exact isFalse (by simp [AdmiteIniciativaPopular])
  | prerrogativaDeGracia => exact isFalse (by simp [AdmiteIniciativaPopular])

/-- [CE 87.3] Iniciativa popular: proposición de ley presentada por los ciudadanos. -/
structure IniciativaPopular where
  /-- Firmas acreditadas. -/
  firmas : Nat
  /-- Materia de la proposición. -/
  materia : Materia
  deriving Repr, DecidableEq

/-- [CE 87.3] No procede con menos de 500.000 firmas acreditadas ni sobre las materias excluidas. -/
def IniciativaPopular.Procede (i : IniciativaPopular) : Prop :=
  i.firmas ≥ 500000 ∧ AdmiteIniciativaPopular i.materia

instance (i : IniciativaPopular) : Decidable i.Procede :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 87.3] 500.000 firmas justas proceden; 499.999 no. -/
example : IniciativaPopular.Procede ⟨500000, .ordinaria⟩ := by decide
example : ¬ IniciativaPopular.Procede ⟨499999, .ordinaria⟩ := by decide
example : ¬ IniciativaPopular.Procede ⟨600000, .tributaria⟩ := by decide
example : ¬ IniciativaPopular.Procede ⟨600000, .organica .regimenElectoralGeneral⟩ := by decide
example : ¬ IniciativaPopular.Procede ⟨600000, .prerrogativaDeGracia⟩ := by decide

/-- [CE 87.3] Por debajo de 500.000 firmas acreditadas no hay iniciativa popular. -/
theorem la_iniciativa_popular_exige_500000_firmas (i : IniciativaPopular)
    (h : i.firmas < 500000) : ¬ i.Procede := by
  intro hp
  simp only [IniciativaPopular.Procede] at hp
  omega

/-- [CE 87.3] La iniciativa popular no procede en materias propias de ley orgánica. -/
theorem la_iniciativa_popular_no_procede_en_materia_organica (firmas : Nat) (m : MateriaOrganica) :
    ¬ (IniciativaPopular.Procede ⟨firmas, .organica m⟩) := by
  intro hp
  exact hp.2

/-- [CE 87.3] Corolario del art. 81.1 y del art. 87.3: el régimen electoral general, reservado a ley
orgánica, no admite iniciativa popular. -/
theorem el_regimen_electoral_no_admite_iniciativa_popular :
    ¬ (IniciativaPopular.Procede ⟨1000000, .organica .regimenElectoralGeneral⟩) := by decide

/-! ## Art. 88. Proyectos de ley del Gobierno -/

/-- [CE 88] Proyecto de ley que el Gobierno somete a las Cortes. -/
structure ProyectoDeLey where
  /-- Aprobado en Consejo de Ministros. -/
  aprobadoEnConsejoDeMinistros : Bool
  /-- Va acompañado de una exposición de motivos. -/
  exposicionDeMotivos : Bool
  /-- Va acompañado de los antecedentes necesarios para pronunciarse. -/
  antecedentes : Bool
  /-- Cámara a la que se somete. -/
  camara : Camara
  deriving Repr, DecidableEq

/-- [CE 88] Los proyectos de ley se aprueban en Consejo de Ministros y llevan exposición de motivos
y antecedentes. -/
def ProyectoDeLey.Aprobado (p : ProyectoDeLey) : Prop :=
  p.aprobadoEnConsejoDeMinistros = true ∧ p.exposicionDeMotivos = true ∧ p.antecedentes = true

instance (p : ProyectoDeLey) : Decidable p.Aprobado :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 88] El Gobierno los somete al Congreso. -/
def ProyectoDeLey.SeSometeAlCongreso (p : ProyectoDeLey) : Prop := p.camara = .congreso

instance (p : ProyectoDeLey) : Decidable p.SeSometeAlCongreso :=
  inferInstanceAs (Decidable (_ = _))

/-- [CE 88] Proyecto de ley conforme: aprobado en Consejo de Ministros con sus documentos y sometido
al Congreso. -/
def ProyectoDeLey.Conforme (p : ProyectoDeLey) : Prop := p.Aprobado ∧ p.SeSometeAlCongreso

instance (p : ProyectoDeLey) : Decidable p.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 88] Proyecto conforme y sus tres defectos típicos. -/
example : ProyectoDeLey.Conforme ⟨true, true, true, .congreso⟩ := by decide
example : ¬ ProyectoDeLey.Conforme ⟨true, true, true, .senado⟩ := by decide
example : ¬ ProyectoDeLey.Conforme ⟨true, false, true, .congreso⟩ := by decide
example : ¬ ProyectoDeLey.Conforme ⟨false, true, true, .congreso⟩ := by decide

/-- [CE 88] Un proyecto de ley se somete al Congreso, no al Senado. -/
theorem los_proyectos_se_someten_al_congreso (p : ProyectoDeLey) (h : p.Conforme) :
    p.camara = .congreso := h.2

/-- [CE 88] Un proyecto de ley sin aprobación del Consejo de Ministros no es un proyecto del
Gobierno. -/
theorem sin_consejo_de_ministros_no_hay_proyecto (p : ProyectoDeLey)
    (h : p.aprobadoEnConsejoDeMinistros = false) : ¬ p.Conforme := by
  simp [ProyectoDeLey.Conforme, ProyectoDeLey.Aprobado, h]

/-! ## Art. 89. Tramitación de las proposiciones de ley -/

/-- [CE 89.1] Reglamento de una Cámara: la Constitución le remite la tramitación de las
proposiciones de ley. -/
structure Reglamento where
  /-- Admite proposiciones de ley. -/
  admiteProposiciones : Bool
  /-- Da prioridad a los proyectos de ley sobre las proposiciones. -/
  prioridadAProyectos : Bool
  deriving Repr, DecidableEq

/-- [CE 89.1] Una proposición de ley es admisible si el Reglamento de la Cámara la admite; la
prioridad de los proyectos de ley no interviene en esa comprobación. Queda fuera el contenido del
Reglamento, al que la Constitución remite. -/
def Reglamento.AdmiteProposiciones (r : Reglamento) : Prop := r.admiteProposiciones = true

instance (r : Reglamento) : Decidable r.AdmiteProposiciones :=
  inferInstanceAs (Decidable (_ = true))

/-- [CE 89.1] La prioridad debida a los proyectos de ley no impide el ejercicio de la iniciativa
legislativa del art. 87. -/
theorem la_prioridad_no_impide_la_iniciativa (r : Reglamento)
    (h : r.AdmiteProposiciones) :
    ({ r with prioridadAProyectos := true } : Reglamento).AdmiteProposiciones := h

/-- [CE 89.1] La prioridad no cambia nada: con prioridad o sin ella, lo que decide es el
Reglamento. -/
theorem la_prioridad_es_irrelevante_para_la_admision (r : Reglamento) :
    ({ r with prioridadAProyectos := true } : Reglamento).AdmiteProposiciones =
      ({ r with prioridadAProyectos := false } : Reglamento).AdmiteProposiciones := rfl

/-- [CE 89.1] Con prioridad a los proyectos, el Reglamento sigue admitiendo proposiciones. -/
example : Reglamento.AdmiteProposiciones ⟨true, true⟩ := by decide
example : ¬ Reglamento.AdmiteProposiciones ⟨false, true⟩ := by decide

/-- [CE 89.2] Proposición de ley tramitada en las Cámaras. -/
structure ProposicionDeLey where
  /-- Cámara que la toma en consideración. -/
  consideradaPor : Camara
  /-- Cámara en la que se tramita. -/
  tramitadaEn : Camara
  deriving Repr, DecidableEq

/-- [CE 89.2] Las proposiciones de ley que tome en consideración el Senado se remiten al Congreso
para su trámite en éste como tal proposición. -/
def ProposicionDeLey.SeRemiteAlCongreso (p : ProposicionDeLey) : Prop :=
  p.consideradaPor = .senado → p.tramitadaEn = .congreso

instance (p : ProposicionDeLey) : Decidable p.SeRemiteAlCongreso := by
  unfold ProposicionDeLey.SeRemiteAlCongreso
  infer_instance

/-- [CE 89.2] Tomada en consideración por el Senado, va al Congreso; tramitarla en el Senado no
vale. -/
example : ProposicionDeLey.SeRemiteAlCongreso ⟨.senado, .congreso⟩ := by decide
example : ¬ ProposicionDeLey.SeRemiteAlCongreso ⟨.senado, .senado⟩ := by decide
example : ProposicionDeLey.SeRemiteAlCongreso ⟨.congreso, .congreso⟩ := by decide

/-- [CE 89.2] Lo que el Senado toma en consideración no se tramita en el Senado: va al Congreso. -/
theorem lo_que_toma_en_consideracion_el_senado_va_al_congreso (p : ProposicionDeLey)
    (h : p.SeRemiteAlCongreso) (hs : p.consideradaPor = .senado) : p.tramitadaEn = .congreso := by
  simp only [ProposicionDeLey.SeRemiteAlCongreso] at h
  exact h hs

/-! ## Arts. 90 y 91. Paso por el Senado, sanción y publicación -/

/-- [CE 90.1] Pasos de la elaboración de una ley desde su aprobación por el Congreso. -/
inductive Paso where
  /-- [CE 90.1] Aprobación del proyecto por el Congreso de los Diputados. -/
  | aprobacionPorElCongreso
  /-- [CE 90.1] Su Presidente da inmediata cuenta al Presidente del Senado. -/
  | remisionAlSenado
  /-- [CE 90.1] El Senado lo somete a deliberación. -/
  | deliberacionDelSenado
  /-- [CE 91] Sanción del Rey. -/
  | sancionRegia
  deriving Repr, DecidableEq

/-- Orden de los pasos del art. 90.1. -/
def Paso.orden : Paso → Nat
  | .aprobacionPorElCongreso => 1
  | .remisionAlSenado => 2
  | .deliberacionDelSenado => 3
  | .sancionRegia => 4

/-- `a` va antes que `b` en la elaboración de la ley. -/
def Precede (a b : Paso) : Prop := a.orden < b.orden

instance (a b : Paso) : Decidable (Precede a b) :=
  inferInstanceAs (Decidable (_ < _))

/-- [CE 90.1] El Senado delibera el texto ya aprobado por el Congreso, y antes de la sanción. -/
theorem el_senado_delibera_antes_de_la_sancion :
    Precede .aprobacionPorElCongreso .deliberacionDelSenado ∧
    Precede .deliberacionDelSenado .sancionRegia := by decide

/-- [CE 90.1] La sanción no precede a la deliberación del Senado. -/
theorem la_sancion_no_precede_al_senado : ¬ Precede .sancionRegia .deliberacionDelSenado := by
  decide

/-- [CE 90.2] Lo que el Senado acuerda sobre el texto recibido. -/
inductive AcuerdoDelSenado where
  /-- No adopta acuerdo: deja pasar el plazo. -/
  | nada
  /-- Opone su veto, mediante mensaje motivado. -/
  | veto
  /-- Introduce enmiendas al texto. -/
  | enmiendas
  deriving Repr, DecidableEq

/-- Intervención del Senado sobre un proyecto ya aprobado por el Congreso ([CE 90.2]). -/
structure IntervencionSenado where
  /-- [CE 90.2] Días transcurridos desde la recepción del texto. -/
  dias : Nat
  /-- [CE 90.3] Proyecto declarado urgente por el Gobierno o por el Congreso. -/
  urgente : Bool := false
  /-- [CE 90.2] Acuerdo del Senado. -/
  acuerdo : AcuerdoDelSenado := .nada
  /-- [CE 90.2] Votación del veto en el Senado. -/
  votacionVeto : Votacion := { miembros := 0, aFavor := 0, enContra := 0 }
  /-- [CE 90.2] Votación del Congreso sobre el texto inicial. -/
  votacionCongreso : Votacion := { miembros := 0, aFavor := 0, enContra := 0 }
  /-- [CE 90.2] Días transcurridos desde la interposición del veto. -/
  diasDesdeElVeto : Nat := 0
  /-- [CE 90.2] Votación del Congreso sobre las enmiendas. -/
  votacionEnmiendas : Votacion := { miembros := 0, aFavor := 0, enContra := 0 }
  deriving Repr, DecidableEq

/-- Plazo del Senado en días: `dosMeses` es la conversión a días de los dos meses del art. 90.2,
que depende del calendario (`Núcleo/Tiempo`), y el plazo urgente son veinte días naturales. -/
def IntervencionSenado.diasDePlazo (i : IntervencionSenado) (dosMeses : Nat) : Nat :=
  if i.urgente then 20 else dosMeses

/-- [CE 90.2] [CE 90.3] El Senado actúa dentro de su plazo: dos meses desde la recepción del texto,
o veinte días naturales si el proyecto es urgente. -/
def IntervencionSenado.EnPlazo (i : IntervencionSenado) (dosMeses : Nat) : Prop :=
  i.dias ≤ i.diasDePlazo dosMeses

instance (i : IntervencionSenado) (dosMeses : Nat) : Decidable (i.EnPlazo dosMeses) := by
  unfold IntervencionSenado.EnPlazo IntervencionSenado.diasDePlazo
  infer_instance

/-- [CE 90.3] Con dos meses de 61 días, 61 días están en plazo y 62 no. -/
example : IntervencionSenado.EnPlazo { dias := 61 } 61 := by decide
example : ¬ IntervencionSenado.EnPlazo { dias := 62 } 61 := by decide

/-- [CE 90.3] Un proyecto urgente reduce el plazo a veinte días naturales. -/
example : IntervencionSenado.EnPlazo { dias := 20, urgente := true } 61 := by decide
example : ¬ IntervencionSenado.EnPlazo { dias := 21, urgente := true } 61 := by decide

/-- [CE 90.2] El veto del Senado exige mayoría absoluta. -/
def IntervencionSenado.HayVeto (i : IntervencionSenado) : Prop :=
  i.acuerdo = .veto ∧ Mayoria.absoluta.Alcanza i.votacionVeto

instance (i : IntervencionSenado) : Decidable i.HayVeto :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 90.2] El Congreso levanta el veto por mayoría absoluta o, transcurridos dos meses desde su
interposición, por mayoría simple. -/
def IntervencionSenado.VetoLevantado (i : IntervencionSenado) (dosMeses : Nat) : Prop :=
  Mayoria.absoluta.Alcanza i.votacionCongreso ∨
  (i.diasDesdeElVeto ≥ dosMeses ∧ Mayoria.simple.Alcanza i.votacionCongreso)

instance (i : IntervencionSenado) (dosMeses : Nat) : Decidable (i.VetoLevantado dosMeses) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [CE 90.2] Con enmiendas, el Congreso se pronuncia aceptándolas o no por mayoría simple. -/
def IntervencionSenado.SePronunciaSobreEnmiendas (i : IntervencionSenado) : Prop :=
  Mayoria.simple.Alcanza i.votacionEnmiendas

instance (i : IntervencionSenado) : Decidable i.SePronunciaSobreEnmiendas :=
  inferInstanceAs (Decidable (_ > _))

/-- [CE 90.2] El proyecto supera el paso por el Senado, y puede ir al Rey para sanción, si el Senado
no vetó, si el veto no alcanzó la mayoría absoluta o el Congreso lo levantó, o si el Congreso se
pronunció sobre las enmiendas.

Interpretación: el texto no dice qué pasa si el Senado actúa fuera de plazo; se entiende que su
acuerdo extemporáneo no impide la sanción, que es para lo que el plazo del art. 90.2 y su reducción
del art. 90.3 existen. -/
def IntervencionSenado.Supera (i : IntervencionSenado) (dosMeses : Nat) : Prop :=
  ¬ i.EnPlazo dosMeses ∨
  i.acuerdo = .nada ∨
  (i.acuerdo = .veto ∧ (¬ i.HayVeto ∨ i.VetoLevantado dosMeses)) ∨
  (i.acuerdo = .enmiendas ∧ i.EnPlazo dosMeses ∧ i.SePronunciaSobreEnmiendas)

instance (i : IntervencionSenado) (dosMeses : Nat) : Decidable (i.Supera dosMeses) := by
  unfold IntervencionSenado.Supera
  infer_instance

/-- Un Senado de 265 miembros: el veto con 130 votos no alcanza la mayoría absoluta (133) y el
texto sigue su curso. -/
example : IntervencionSenado.Supera
    { dias := 30, acuerdo := .veto,
      votacionVeto := { miembros := 265, aFavor := 130, enContra := 135 } } 61 := by decide

/-- Con veto por mayoría absoluta del Senado y sin mayoría absoluta del Congreso, el texto no puede
ir al Rey. -/
example : ¬ IntervencionSenado.Supera
    { dias := 30, acuerdo := .veto,
      votacionVeto := { miembros := 265, aFavor := 140, enContra := 125 }
      votacionCongreso := { miembros := 350, aFavor := 170, enContra := 180 } } 61 := by decide

/-- [CE 90.2] Pasados dos meses desde la interposición del veto, al Congreso le basta la mayoría
simple para levantarlo. -/
example : IntervencionSenado.Supera
    { dias := 30, acuerdo := .veto,
      votacionVeto := { miembros := 265, aFavor := 140, enContra := 125 }
      votacionCongreso := { miembros := 350, aFavor := 176, enContra := 174 }
      diasDesdeElVeto := 61 } 61 := by decide

/-- [CE 90.2] Un veto que no alcanza la mayoría absoluta del Senado no impide que el texto vaya al
Rey: no hay veto. -/
theorem veto_sin_mayoria_absoluta_no_impide_la_sancion (i : IntervencionSenado) (dosMeses : Nat)
    (hac : i.acuerdo = .veto) (h : ¬ Mayoria.absoluta.Alcanza i.votacionVeto) :
    i.Supera dosMeses :=
  Or.inr (Or.inr (Or.inl ⟨hac, Or.inl (by simp [IntervencionSenado.HayVeto, hac, h])⟩))

/-- [CE 90.2] Antes de que pasen dos meses desde la interposición del veto, el Congreso no puede
levantarlo por mayoría simple. -/
theorem antes_de_dos_meses_no_basta_la_mayoria_simple (i : IntervencionSenado) (dosMeses : Nat)
    (h : i.diasDesdeElVeto < dosMeses)
    (hc : ¬ Mayoria.absoluta.Alcanza i.votacionCongreso) : ¬ i.VetoLevantado dosMeses := by
  intro hv
  rcases hv with hv | hv
  · exact hc hv
  · obtain ⟨hd, -⟩ := hv
    omega

/-- [CE 90.2] Un veto con mayoría absoluta del Senado que el Congreso no levanta impide la sanción
del texto. -/
theorem veto_absoluto_sin_levantamiento_impide_la_sancion (i : IntervencionSenado)
    (dosMeses : Nat) (hen : i.EnPlazo dosMeses) (hac : i.acuerdo = .veto)
    (hv : Mayoria.absoluta.Alcanza i.votacionVeto)
    (hnl : ¬ i.VetoLevantado dosMeses) :
    ¬ i.Supera dosMeses := by
  intro h
  rcases h with hext | hnada | ⟨-, hlev⟩ | ⟨henmi, -, -⟩
  · exact hext hen
  · rw [hnada] at hac
    cases hac
  · rcases hlev with hno | hlev
    · exact hno ⟨hac, hv⟩
    · exact hnl hlev
  · rw [henmi] at hac
    cases hac

/-- [CE 91] Sanción real de las leyes aprobadas por las Cortes Generales. -/
structure Sancion where
  /-- Días transcurridos desde la aprobación por las Cortes. -/
  dias : Nat
  /-- El Rey sanciona la ley. -/
  sancionada : Bool
  /-- La promulga. -/
  promulgada : Bool
  /-- Ordena su inmediata publicación. -/
  ordenaPublicacion : Bool
  deriving Repr, DecidableEq

/-- [CE 91] La sanción ha de producirse en el plazo de quince días. -/
def Sancion.EnPlazo (s : Sancion) : Prop := s.dias ≤ 15

instance (s : Sancion) : Decidable s.EnPlazo :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [CE 91] Sanción completa: en plazo, sancionada, promulgada y con orden de publicación. -/
def Sancion.Valida (s : Sancion) : Prop :=
  s.EnPlazo ∧ s.sancionada = true ∧ s.promulgada = true ∧ s.ordenaPublicacion = true

instance (s : Sancion) : Decidable s.Valida :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Sancion.Valida ⟨15, true, true, true⟩ := by decide
example : ¬ Sancion.Valida ⟨16, true, true, true⟩ := by decide
example : ¬ Sancion.Valida ⟨15, false, true, true⟩ := by decide
example : ¬ Sancion.Valida ⟨15, true, true, false⟩ := by decide

/-- [CE 91] Pasados los quince días, la sanción ya no es la del art. 91. -/
theorem la_sancion_es_en_quince_dias (s : Sancion) (h : 15 < s.dias) : ¬ s.Valida := by
  intro hs
  simp only [Sancion.Valida, Sancion.EnPlazo] at hs
  omega

/-- [CE 90.2] [CE 91] Una ley queda publicada si superó el paso por el Senado y se sanciona y
promulga en plazo. -/
def LeyPublicada (i : IntervencionSenado) (s : Sancion) (dosMeses : Nat) : Prop :=
  i.Supera dosMeses ∧ s.Valida

instance (i : IntervencionSenado) (s : Sancion) (dosMeses : Nat) :
    Decidable (LeyPublicada i s dosMeses) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 90.2] [CE 91] Sin sanción no hay ley publicada. -/
theorem sin_sancion_no_hay_ley (i : IntervencionSenado) (s : Sancion) (dosMeses : Nat)
    (h : ¬ s.Valida) : ¬ LeyPublicada i s dosMeses := fun hl => h hl.2

/-- [CE 90.2] [CE 91] Y sin superar el Senado, tampoco: el proyecto no se somete al Rey para
sanción. -/
theorem sin_superar_el_senado_no_hay_sancion (i : IntervencionSenado) (s : Sancion) (dosMeses : Nat)
    (h : ¬ i.Supera dosMeses) : ¬ LeyPublicada i s dosMeses := fun hl => h hl.1

/-! ## Art. 92. El referéndum consultivo -/

/-- [CE 92.2] Convocatoria de un referéndum consultivo. -/
structure ConvocatoriaReferendum where
  /-- [CE 92.1] La decisión política es de especial trascendencia. -/
  especialTrascendencia : Bool
  /-- [CE 92.2] Propuesta del Presidente del Gobierno. -/
  propuestaDelPresidente : Bool
  /-- [CE 92.2] Autorización previa del Congreso de los Diputados.

  Interpretación: la Constitución no fija la mayoría con que el Congreso autoriza, así que se deja
  como dato. -/
  autorizacionDelCongreso : Bool
  /-- [CE 92.2] Convocatoria por el Rey. -/
  convocadoPorElRey : Bool
  deriving Repr, DecidableEq

/-- [CE 92.2] La convocatoria exige propuesta del Presidente del Gobierno, autorización previa del
Congreso y convocatoria por el Rey. -/
def ConvocatoriaReferendum.Conforme (c : ConvocatoriaReferendum) : Prop :=
  c.propuestaDelPresidente = true ∧ c.autorizacionDelCongreso = true ∧ c.convocadoPorElRey = true

instance (c : ConvocatoriaReferendum) : Decidable c.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 92.1] Además ha de versar sobre una decisión política de especial trascendencia. Queda fuera
qué sea «especial trascendencia»: se recibe como dato. -/
def ConvocatoriaReferendum.Procede (c : ConvocatoriaReferendum) : Prop :=
  c.especialTrascendencia = true ∧ c.Conforme

instance (c : ConvocatoriaReferendum) : Decidable c.Procede :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ConvocatoriaReferendum.Procede ⟨true, true, true, true⟩ := by decide
example : ¬ ConvocatoriaReferendum.Procede ⟨true, true, false, true⟩ := by decide
example : ¬ ConvocatoriaReferendum.Procede ⟨false, true, true, true⟩ := by decide

/-- [CE 92.2] Sin autorización previa del Congreso no hay convocatoria, aunque el Rey la convoque y
el Presidente del Gobierno la proponga. -/
theorem sin_autorizacion_del_congreso_no_hay_referendum (c : ConvocatoriaReferendum)
    (h : c.autorizacionDelCongreso = false) : ¬ c.Procede := by
  simp [ConvocatoriaReferendum.Procede, ConvocatoriaReferendum.Conforme, h]

/-- [CE 92.2] La convocatoria es del Rey: no la convoca el Gobierno por sí solo. -/
theorem el_referendum_lo_convoca_el_rey (c : ConvocatoriaReferendum)
    (h : c.convocadoPorElRey = false) : ¬ c.Procede := by
  simp [ConvocatoriaReferendum.Procede, ConvocatoriaReferendum.Conforme, h]

/-- [CE 92.3] Las condiciones y el procedimiento de las modalidades de referéndum se regulan por ley
orgánica. -/
def RegulacionDelReferendumConforme (t : TipoNorma) : Prop := t = .leyOrganica

instance (t : TipoNorma) : Decidable (RegulacionDelReferendumConforme t) :=
  inferInstanceAs (Decidable (_ = _))

example : RegulacionDelReferendumConforme .leyOrganica := by decide
example : ¬ RegulacionDelReferendumConforme .leyOrdinaria := by decide

/-- [CE 92.3] Una ley ordinaria no regula las modalidades de referéndum. -/
theorem el_referendum_se_regula_por_ley_organica (t : TipoNorma)
    (h : RegulacionDelReferendumConforme t) : t = .leyOrganica := h

/-! ## Propuestas para el núcleo

* `Materia`, `Materia.esOrganica` y `Materia.ReservadaALeyOrganica` (arts. 81.1, 82.1 y 87.3): el
  reparto entre ley orgánica y ley ordinaria lo usan varios títulos, y el art. 87.3 añade las
  materias tributarias, internacionales y la prerrogativa de gracia.
* `AfectaTitulo` (arts. 86.1 y 94.1.c): comprobar por número de artículo si una norma afecta a un
  título entero. Hoy se repite en `TituloIII/Tratados.lean`.
* `VotacionLeyOrganica` y la mayoría absoluta del art. 81.2 podrían vivir con `Núcleo/Votacion`,
  junto a la matriz de dos cámaras que ya usa el Título X.
* Los plazos de treinta días, dos meses y quince días (arts. 86.2, 90.2, 90.3 y 91) podrían
  registrarse en `Núcleo/Tiempo` como plazos con nombre.
-/

end LeyEspanola.CE.TituloIII.Leyes
