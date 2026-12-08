import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.CE.Estructura

/-!
# Título I. Art. 10 y Capítulo primero. De los españoles y los extranjeros (arts. 10-13)

El Título I no se puede formalizar como «se cumple la justicia», pero sí su estructura y las reglas
que fija con datos: a qué edad se es mayor de edad, qué no puede hacer el Estado con la nacionalidad
de origen, en qué elecciones puede votar un extranjero, cuándo cabe extraditar y a quién se le puede
conceder asilo.

Se formaliza:
* la exigencia de ley para regular la nacionalidad y la prohibición de privar de ella al español de
  origen ([CE 11.1], [CE 11.2]);
* los países con los que cabe concertar tratado de doble nacionalidad y en los que el español se
  naturaliza sin perder la nacionalidad de origen ([CE 11.3]);
* la mayoría de edad a los dieciocho años ([CE 12]);
* la remisión del régimen de las libertades de los extranjeros a los tratados y a la ley ([CE 13.1]);
* la reserva a los españoles de los derechos del art. 23, con la excepción del sufragio municipal
  activo y pasivo ([CE 13.2], texto reformado en 1992);
* los presupuestos de la extradición, la reciprocidad y la exclusión de los delitos políticos
  ([CE 13.3]);
* quién puede gozar del derecho de asilo ([CE 13.4]).

No formalizado:
- [CE 10.1] no formalizado: proclama la dignidad de la persona, los derechos que le son inherentes y el libre desarrollo de la personalidad como fundamento del orden político y de la paz social; no fija regla comprobable.
- [CE 10.2] no formalizado: manda interpretar las normas sobre derechos fundamentales conforme a la Declaración Universal y a los tratados ratificados; es un criterio dirigido al intérprete, sin dato que comprobar.

Simplificaciones:
* El art. 11.1 remite la adquisición, conservación y pérdida de la nacionalidad a la ley: se modelan
  las situaciones de nacionalidad, no las reglas legales que llevan de una a otra.
* El art. 13.1 no se modela como catálogo de libertades: eso está en el Capítulo segundo, que
  registra el titular de cada derecho. Aquí se modela sólo lo que el precepto añade, que es que el
  régimen se remite a tratados y ley.
* El art. 13.4 remite los términos del asilo a la ley: el modelo fija quiénes pueden gozar del
  derecho, no las condiciones que la ley añada.
* El art. 12 dice «los españoles»: se formaliza la edad a la que se alcanza la mayoría de edad, y el
  modelo no se pronuncia sobre la de los extranjeros, que el art. 13.1 remite a tratados y ley.

Interpretación:
* «Español de origen» es una categoría que define la ley; el modelo la toma como dato.
* El art. 11.1 dice «la ley» sin nombrar ley orgánica: el modelo exige ley y descarta el reglamento,
  pero no distingue entre ley orgánica y ordinaria.
* El art. 11.2 prohíbe privar de la nacionalidad sólo al español de origen; para el naturalizado el
  precepto calla, de modo que el modelo no lo prohíbe (lo deja a la ley).
* El art. 13.2, tras la reforma de 1992, admite la excepción sólo para el sufragio activo y pasivo
  en las elecciones municipales; el modelo no la extiende a las elecciones generales ni a las
  autonómicas.
* Los apátridas no son españoles, así que se les aplica el mismo régimen que a los extranjeros en el
  art. 13.2, aunque los criterios de reciprocidad encajen mal en quien carece de Estado.
* El art. 13.3 no define «delito político»: el modelo lo toma como dato, y recoge la única excepción
  que el propio precepto fija, que los actos de terrorismo no se consideran delitos políticos.
* El art. 13.1 dice que el régimen lo fijan «los tratados y la ley»: se lee como que cualquiera de las
  dos normas puede fijarlo, no como que hagan falta las dos a la vez.
-/

namespace LeyEspanola.CE.TituloI.Capitulo1

open LeyEspanola

/-! ## Nacionalidad (art. 11) -/

/-- [CE 11.1] Situaciones de nacionalidad. El art. 11.1 remite a la ley cómo se adquiere, se conserva
y se pierde la nacionalidad española: el modelo registra las situaciones, no las reglas legales que
llevan de una a otra. -/
inductive Condicion where
  /-- Español desde el origen (la categoría la define la ley). -/
  | espanolDeOrigen
  /-- Español que no lo es de origen: naturalizado o adquirido por otra vía que fije la ley. -/
  | espanolNaturalizado
  /-- Nacional de otro Estado. -/
  | extranjero
  /-- Sin nacionalidad. -/
  | apatrida
  deriving Repr, DecidableEq

/-- ¿Tiene la nacionalidad española? -/
def Condicion.esEspanol : Condicion → Bool
  | .espanolDeOrigen | .espanolNaturalizado => true
  | .extranjero | .apatrida => false

example : Condicion.espanolDeOrigen.esEspanol = true := by decide
example : Condicion.extranjero.esEspanol = false := by decide

/-- [CE 11.1] Los tres momentos de la nacionalidad que el precepto encomienda a la ley. -/
inductive MomentoDeLaNacionalidad where
  | adquisicion
  | conservacion
  | perdida
  deriving Repr, DecidableEq

/-- [CE 11.1] La nacionalidad se regula «de acuerdo con lo establecido por la ley»: la materia no
puede quedar en manos de un reglamento. El precepto no exige ley orgánica. -/
def RegulablePorLey : TipoNorma → Prop
  | .reglamento => False
  | _ => True

instance : DecidablePred RegulablePorLey := fun n => by
  cases n <;> simp only [RegulablePorLey] <;> infer_instance

example : RegulablePorLey .leyOrdinaria := by decide
example : RegulablePorLey .leyOrganica := by decide
example : ¬ RegulablePorLey .reglamento := by decide

/-- [CE 11.1] Un cambio de nacionalidad: el momento en que se produce y la norma que lo produce. -/
structure CambioDeNacionalidad where
  momento : MomentoDeLaNacionalidad
  norma : TipoNorma
  deriving Repr, DecidableEq

/-- [CE 11.1] La adquisición, la conservación y la pérdida de la nacionalidad sólo caben por ley. -/
def CambioDeNacionalidad.conforme (c : CambioDeNacionalidad) : Prop := RegulablePorLey c.norma

instance (c : CambioDeNacionalidad) : Decidable c.conforme :=
  inferInstanceAs (Decidable (RegulablePorLey c.norma))

example : (⟨.adquisicion, .leyOrganica⟩ : CambioDeNacionalidad).conforme := by decide
example : (⟨.perdida, .leyOrdinaria⟩ : CambioDeNacionalidad).conforme := by decide
example : ¬ (⟨.conservacion, .reglamento⟩ : CambioDeNacionalidad).conforme := by decide

/-- Ni la adquisición, ni la conservación, ni la pérdida de la nacionalidad pueden regularse por
reglamento: el art. 11.1 exige ley. -/
theorem nacionalidad_solo_por_ley (c : CambioDeNacionalidad) (h : c.norma = .reglamento) :
    ¬ c.conforme := by
  simp [CambioDeNacionalidad.conforme, RegulablePorLey, h]

/-- [CE 11.2] Supuesto de privación de la nacionalidad española. Sólo se plantea respecto de quien la
tiene: el precepto prohíbe la privación del español de origen y calla en los demás casos, que decide
la ley. -/
structure PrivacionDeNacionalidad where
  condicion : Condicion
  deriving Repr, DecidableEq

/-- [CE 11.2] La privación sólo es admisible cuando afecta a un español que no lo es de origen. Al
español de origen el precepto se la garantiza, y a quien no es español no se le puede privar de una
nacionalidad que no tiene. -/
def PrivacionDeNacionalidad.admisible (p : PrivacionDeNacionalidad) : Prop :=
  p.condicion.esEspanol = true ∧ p.condicion ≠ .espanolDeOrigen

instance (p : PrivacionDeNacionalidad) : Decidable p.admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ¬ (⟨.espanolDeOrigen⟩ : PrivacionDeNacionalidad).admisible := by decide
example : (⟨.espanolNaturalizado⟩ : PrivacionDeNacionalidad).admisible := by decide
example : ¬ (⟨.extranjero⟩ : PrivacionDeNacionalidad).admisible := by decide
example : ¬ (⟨.apatrida⟩ : PrivacionDeNacionalidad).admisible := by decide

/-- El art. 11.2 es una garantía del español de origen: no hay privación admisible que le alcance. -/
theorem espanol_de_origen_no_pierde_nacionalidad (c : Condicion) (h : c = .espanolDeOrigen) :
    ¬ (⟨c⟩ : PrivacionDeNacionalidad).admisible := by
  simp [PrivacionDeNacionalidad.admisible, h, Condicion.esEspanol]

/-- Nadie que no sea español puede ser privado de la nacionalidad española: no la tiene. -/
theorem privacion_solo_de_espanoles (p : PrivacionDeNacionalidad) (h : p.admisible) :
    p.condicion.esEspanol = true := h.1

/-- [CE 11.3] Países con los que la Constitución permite concertar tratado de doble nacionalidad: los
iberoamericanos y aquellos que hayan tenido o tengan una particular vinculación con España. -/
inductive Pais where
  | iberoamericano
  /-- País que ha tenido o tiene una particular vinculación con España. -/
  | vinculacionEspecial
  /-- Cualquier otro país. -/
  | otro
  deriving Repr, DecidableEq

/-- [CE 11.3] ¿Cabe concertar con él tratado de doble nacionalidad? -/
def AdmiteTratadoDeDobleNacionalidad : Pais → Prop
  | .iberoamericano | .vinculacionEspecial => True
  | .otro => False

instance : DecidablePred AdmiteTratadoDeDobleNacionalidad := fun p => by
  cases p <;> simp only [AdmiteTratadoDeDobleNacionalidad] <;> infer_instance

/-- [CE 11.3] En esos mismos países el español puede naturalizarse sin perder la nacionalidad de
origen; fuera de ellos el precepto no lo autoriza. -/
def ConservaNacionalidadAlNaturalizarse (p : Pais) : Prop := AdmiteTratadoDeDobleNacionalidad p

instance (p : Pais) : Decidable (ConservaNacionalidadAlNaturalizarse p) :=
  inferInstanceAs (Decidable (AdmiteTratadoDeDobleNacionalidad p))

example : ConservaNacionalidadAlNaturalizarse .iberoamericano := by decide
example : ConservaNacionalidadAlNaturalizarse .vinculacionEspecial := by decide
example : ¬ ConservaNacionalidadAlNaturalizarse .otro := by decide

/-- La lista del art. 11.3 es cerrada: sólo los países iberoamericanos o con particular vinculación
permiten naturalizarse conservando la nacionalidad de origen. -/
theorem conservar_exige_pais_vinculado {p : Pais} (h : ConservaNacionalidadAlNaturalizarse p) :
    p ≠ .otro := by
  intro hp
  rw [hp] at h
  exact h

/-! ## Mayoría de edad (art. 12) -/

/-- [CE 12] Edad a la que se alcanza la mayoría de edad. -/
def mayoriaDeEdad : Nat := 18

/-- [CE 12] Los españoles son mayores de edad a los dieciocho años. -/
def MayorDeEdad (edad : Nat) : Prop := mayoriaDeEdad ≤ edad

instance (edad : Nat) : Decidable (MayorDeEdad edad) :=
  inferInstanceAs (Decidable (mayoriaDeEdad ≤ edad))

example : MayorDeEdad 18 := by decide
example : MayorDeEdad 19 := by decide
example : ¬ MayorDeEdad 17 := by decide
example : ¬ MayorDeEdad 0 := by decide

/-- La mayoría de edad no depende de nada más que de la edad: quien la alcanza la conserva después. -/
theorem mayorDeEdad_monotona {m n : Nat} (h : MayorDeEdad m) (hmn : m ≤ n) : MayorDeEdad n :=
  Nat.le_trans h hmn

/-- A los diecisiete años no se es mayor de edad: quien no lo es, tiene menos de dieciocho. -/
theorem menorDeEdad_es_menor_de_dieciocho {edad : Nat} (h : ¬ MayorDeEdad edad) : edad < 18 :=
  Nat.lt_of_not_le h

/-! ## Régimen de los extranjeros (art. 13.1) -/

/-- [CE 13.1] El goce de las libertades públicas del Título I por los extranjeros se ejerce «en los
términos que establezcan los tratados y la ley»: el precepto no suprime la titularidad, remite el
régimen. Un régimen que no se apoye en tratado ni en ley no tiene términos que aplicar. -/
structure RegimenDeExtranjeria where
  /-- Hay tratado que fija el régimen. -/
  porTratado : Bool
  /-- Hay ley que fija el régimen. -/
  porLey : Bool
  deriving Repr, DecidableEq

/-- [CE 13.1] El régimen tiene que estar establecido por tratado o por ley. -/
def RegimenDeExtranjeria.determinado (r : RegimenDeExtranjeria) : Prop :=
  r.porTratado = true ∨ r.porLey = true

instance (r : RegimenDeExtranjeria) : Decidable r.determinado :=
  inferInstanceAs (Decidable (_ ∨ _))

example : RegimenDeExtranjeria.determinado ⟨false, true⟩ := by decide
example : RegimenDeExtranjeria.determinado ⟨true, false⟩ := by decide
example : ¬ RegimenDeExtranjeria.determinado ⟨false, false⟩ := by decide

/-- Sin tratado y sin ley no hay «términos» que aplicar al régimen del extranjero. -/
theorem regimen_sin_tratado_ni_ley (r : RegimenDeExtranjeria) (ht : r.porTratado = false)
    (hl : r.porLey = false) : ¬ r.determinado := by
  intro h
  rcases h with h | h
  · rw [ht] at h; exact absurd h (by decide)
  · rw [hl] at h; exact absurd h (by decide)

/-! ## Sufragio de los extranjeros (art. 13.2) -/

/-- [CE 13.2] Comicio en el que se plantea la titularidad del sufragio. La excepción del precepto
sólo alcanza a las elecciones municipales. -/
inductive Comicio where
  | municipales
  | generales
  /-- Elecciones al parlamento de una comunidad autónoma. -/
  | autonomicas
  deriving Repr, DecidableEq

/-- [CE 13.2] Sufragio activo (votar) o pasivo (ser candidato). -/
inductive ClaseDeSufragio where
  | activo
  | pasivo
  deriving Repr, DecidableEq

/-- [CE 13.2] Supuesto de titularidad del sufragio: quién, en qué comicio, con qué clase de sufragio
y si concurren el tratado o la ley y la reciprocidad que el precepto exige. -/
structure TitularidadDelSufragio where
  condicion : Condicion
  comicio : Comicio
  clase : ClaseDeSufragio
  /-- Un tratado atribuye el sufragio a los extranjeros. -/
  tratado : Bool
  /-- Una ley lo atribuye. -/
  ley : Bool
  /-- Se atiende a criterios de reciprocidad. -/
  reciprocidad : Bool
  deriving Repr, DecidableEq

/-- [CE 13.2] La excepción del precepto: elecciones municipales, tratado o ley, y reciprocidad. -/
def TitularidadDelSufragio.excepcionMunicipal (t : TitularidadDelSufragio) : Prop :=
  t.comicio = .municipales ∧ (t.tratado = true ∨ t.ley = true) ∧ t.reciprocidad = true

instance (t : TitularidadDelSufragio) : Decidable t.excepcionMunicipal :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 13.2] Sólo los españoles son titulares de los derechos del art. 23, salvo lo que, atendiendo
a criterios de reciprocidad, establezca un tratado o una ley para el sufragio activo y pasivo en las
elecciones municipales. -/
def TitularidadDelSufragio.esTitular (t : TitularidadDelSufragio) : Prop :=
  t.condicion.esEspanol = true ∨ t.excepcionMunicipal

instance (t : TitularidadDelSufragio) : Decidable t.esTitular :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Un español vota en las municipales sin necesidad de tratado ni ley. -/
example : TitularidadDelSufragio.esTitular
    ⟨.espanolDeOrigen, .municipales, .activo, false, false, false⟩ := by decide

/-- Un extranjero residente vota en las municipales al amparo de tratado y reciprocidad. -/
example : TitularidadDelSufragio.esTitular
    ⟨.extranjero, .municipales, .activo, true, false, true⟩ := by decide

/-- El mismo extranjero puede ser candidato en las municipales. -/
example : TitularidadDelSufragio.esTitular
    ⟨.extranjero, .municipales, .pasivo, false, true, true⟩ := by decide

/-- Sin reciprocidad no hay excepción, aunque haya tratado. -/
example : ¬ TitularidadDelSufragio.esTitular
    ⟨.extranjero, .municipales, .activo, true, true, false⟩ := by decide

/-- Un extranjero no es titular del sufragio en las elecciones generales, con tratado o sin él. -/
theorem extranjero_sin_sufragio_en_generales (t : TitularidadDelSufragio)
    (hc : t.condicion.esEspanol = false) (hg : t.comicio = .generales) : ¬ t.esTitular := by
  intro h
  rcases h with h | h
  · rw [hc] at h; exact absurd h (by decide)
  · unfold TitularidadDelSufragio.excepcionMunicipal at h
    rw [hg] at h
    exact absurd h.1 (by decide)

/-- La reciprocidad es condición de la excepción del art. 13.2: sin ella el extranjero no es
titular. -/
theorem sin_reciprocidad_no_hay_titularidad (t : TitularidadDelSufragio)
    (hc : t.condicion.esEspanol = false) (h : t.reciprocidad = false) : ¬ t.esTitular := by
  intro ht
  rcases ht with h1 | h2
  · rw [hc] at h1; exact absurd h1 (by decide)
  · unfold TitularidadDelSufragio.excepcionMunicipal at h2
    rw [h] at h2
    exact absurd h2.2.2 (by decide)

/-! ## Extradición (art. 13.3) -/

/-- [CE 13.3] Supuesto de extradición: base jurídica, reciprocidad y naturaleza del delito. -/
structure Extradicion where
  /-- Hay tratado aplicable. -/
  tratado : Bool
  /-- Hay ley que la prevea. -/
  ley : Bool
  /-- Se atiende al principio de reciprocidad. -/
  reciprocidad : Bool
  /-- El hecho es delito político. -/
  delitoPolitico : Bool
  /-- El hecho es un acto de terrorismo, que el precepto no considera delito político. -/
  terrorismo : Bool
  deriving Repr, DecidableEq

/-- [CE 13.3] Delito político que sigue siendo delito político: el terrorismo queda fuera de esa
categoría por mandato expreso del precepto. -/
def Extradicion.esDelitoPolitico (e : Extradicion) : Prop :=
  e.delitoPolitico = true ∧ e.terrorismo = false

instance (e : Extradicion) : Decidable e.esDelitoPolitico :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 13.3] La extradición sólo se concede en cumplimiento de un tratado o de la ley, atendiendo a
la reciprocidad, y nunca por delito político. -/
def Extradicion.concedible (e : Extradicion) : Prop :=
  (e.tratado = true ∨ e.ley = true) ∧ e.reciprocidad = true ∧ ¬ e.esDelitoPolitico

instance (e : Extradicion) : Decidable e.concedible :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Con tratado, reciprocidad y delito común, la extradición es posible. -/
example : Extradicion.concedible ⟨true, false, true, false, false⟩ := by decide

/-- Con delito político no hay extradición aunque haya tratado y reciprocidad. -/
example : ¬ Extradicion.concedible ⟨true, true, true, true, false⟩ := by decide

/-- Un acto de terrorismo no se considera delito político: la extradición sigue siendo posible. -/
example : Extradicion.concedible ⟨true, false, true, true, true⟩ := by decide

/-- Sin tratado ni ley no hay extradición, por muy graves que sean los hechos. -/
example : ¬ Extradicion.concedible ⟨false, false, true, false, false⟩ := by decide

/-- Sin reciprocidad tampoco. -/
example : ¬ Extradicion.concedible ⟨true, true, false, false, false⟩ := by decide

/-- Los delitos políticos quedan excluidos de la extradición (art. 13.3). -/
theorem delito_politico_no_extraditable (e : Extradicion) (h : e.esDelitoPolitico) :
    ¬ e.concedible := by
  intro hc
  exact hc.2.2 h

/-- El terrorismo no es delito político a efectos de extradición: con tratado, ley y reciprocidad, el
hecho es extraditable. -/
theorem terrorismo_extraditable (e : Extradicion) (ht : e.terrorismo = true)
    (hbase : e.tratado = true ∨ e.ley = true) (hrec : e.reciprocidad = true) : e.concedible := by
  refine ⟨hbase, hrec, ?_⟩
  intro hp
  unfold Extradicion.esDelitoPolitico at hp
  rw [ht] at hp
  exact absurd hp.2 (by decide)

/-- La extradición necesita tratado o ley: no cabe por decisión administrativa sin base normativa. -/
theorem extradicion_sin_base_normativa (e : Extradicion) (ht : e.tratado = false)
    (hl : e.ley = false) : ¬ e.concedible := by
  intro h
  rcases h.1 with h1 | h1
  · rw [ht] at h1; exact absurd h1 (by decide)
  · rw [hl] at h1; exact absurd h1 (by decide)

/-- La reciprocidad es requisito del art. 13.3. -/
theorem extradicion_sin_reciprocidad (e : Extradicion) (h : e.reciprocidad = false) :
    ¬ e.concedible := by
  intro hc
  unfold Extradicion.concedible at hc
  rw [h] at hc
  exact absurd hc.2.1 (by decide)

/-! ## Asilo (art. 13.4) -/

/-- [CE 13.4] El derecho de asilo alcanza a los ciudadanos de otros países y a los apátridas; los
términos los fija la ley y el modelo no los anticipa. Los españoles quedan fuera. -/
def PuedeGozarDeAsilo : Condicion → Prop
  | .espanolDeOrigen | .espanolNaturalizado => False
  | .extranjero | .apatrida => True

instance : DecidablePred PuedeGozarDeAsilo := fun c => by
  cases c <;> simp only [PuedeGozarDeAsilo] <;> infer_instance

example : PuedeGozarDeAsilo .extranjero := by decide
example : PuedeGozarDeAsilo .apatrida := by decide
example : ¬ PuedeGozarDeAsilo .espanolDeOrigen := by decide
example : ¬ PuedeGozarDeAsilo .espanolNaturalizado := by decide

/-- El asilo del art. 13.4 es para los no españoles: quien tiene la nacionalidad española no puede
ser titular de ese derecho. -/
theorem asilo_solo_para_no_espanoles (c : Condicion) (h : PuedeGozarDeAsilo c) :
    c.esEspanol = false := by
  cases c <;> simp_all [PuedeGozarDeAsilo, Condicion.esEspanol]

/-! ## Propuestas para el núcleo -/

/-
`Condicion` (español de origen, español no de origen, extranjero, apátrida) y `Condicion.esEspanol`
los usan también el Capítulo segundo (arts. 23, 29, 30, 35), el art. 56 y el 68. Deberían vivir en
`LeyEspanola/Nucleo/`, con el nombre que se acuerde, para no repetirlos.

`Comicio` y `ClaseDeSufragio` los necesitará también el Título III (arts. 68, 69) y el Capítulo
segundo del Título I al tratar del art. 23.
-/

end LeyEspanola.CE.TituloI.Capitulo1
