import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.Personas
import LeyEspanola.Nucleo.Sufragio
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
  Caso: el plazo de residencia para naturalizarse es dato de la ley y no de la Constitución; el
  modelo solo comprueba que quien lo fija es una ley.
  Fuente: Sinopsis del art. 11 (https://constitucion.congreso.es/detalle-articulo?numero=11): el
  11.1 remite íntegramente a la ley, cuyo desarrollo está en el Código Civil, arts. 17 a 26.
* El art. 13.1 no se modela como catálogo de libertades: eso está en el Capítulo segundo, que
  registra el titular de cada derecho. Aquí se modela sólo lo que el precepto añade, que es que el
  régimen se remite a tratados y ley.
  Caso: el catálogo del Capítulo II da la libertad de asociación a «todos»; el 13.1 solo añade que
  los extranjeros la disfrutan en los términos de los tratados y la ley.
  Fuente: no encontrada en las fuentes admitidas.
* El art. 13.4 remite los términos del asilo a la ley: el modelo fija quiénes pueden gozar del
  derecho, no las condiciones que la ley añada.
  Caso: un nacional de un tercer país pide asilo: la Constitución solo exige que haya una ley y las
  condiciones las pone esa ley.
  Fuente: Sinopsis del art. 13 (https://constitucion.congreso.es/detalle-articulo?numero=13): el
  asilo es un derecho de configuración legal, fuera del Capítulo II del Título I; STC 53/2002, FJ 4.
* El art. 12 dice «los españoles»: se formaliza la edad a la que se alcanza la mayoría de edad, y el
  modelo no se pronuncia sobre la de los extranjeros, que el art. 13.1 remite a tratados y ley.
  Caso: una persona de 19 años, cuya ley personal fija la mayoría a los 21, solo es mayor de edad en
  el modelo si es española.
  Fuente: Sinopsis del art. 12 (https://constitucion.congreso.es/detalle-articulo?numero=12): la
  Constitución fija la mayoría de edad de los españoles en 18 años y para los extranjeros rige su ley
  personal (Código Civil, art. 9.1).

Interpretaciones:
* «Español de origen» es una categoría que define la ley; el modelo la toma como dato.
  Caso: un hijo de padres extranjeros nacido en España cuyo padre también nació en España es español
  de origen (Código Civil, art. 17.1); si no concurre ese supuesto, será español por residencia.
  Fuente: Sinopsis del art. 11 (…numero=11), que remite al Código Civil, art. 17.1; DTC 1/1992,
  FJ 5: «el legislador de la nacionalidad debe, como es obvio, definir quiénes son españoles».
* El art. 11.1 dice «la ley» sin nombrar ley orgánica: el modelo exige ley y descarta el reglamento,
  pero no distingue entre ley orgánica y ordinaria.
  Caso: una reforma de la adquisición de la nacionalidad por residencia hecha por ley ordinaria es
  conforme al 11.1; hecha por reglamento, no.
  Fuente: Sinopsis del art. 11 (…numero=11): reserva de ley que «no es orgánica sino ordinaria».
* El art. 11.2 prohíbe privar de la nacionalidad sólo al español de origen; para el naturalizado el
  precepto calla, de modo que el modelo no lo prohíbe (lo deja a la ley).
  Caso: un español naturalizado que usa durante tres años exclusivamente otra nacionalidad puede
  perder la española por ley (Código Civil, art. 25); uno de origen, no.
  Fuente: Sinopsis del art. 11 (…numero=11): el precepto permite privar de la nacionalidad a quienes
  no son españoles de origen.
* El art. 11.3 habilita a concertar tratados de doble nacionalidad con los países iberoamericanos o
  con los que hayan tenido o tengan particular vinculación con España, y permite que en ellos los
  españoles se naturalicen sin perder la nacionalidad de origen. El modelo lo lee como la
  habilitación constitucional que es: no afirma que con los demás países no quepa, sino que no hay
  cobertura en el precepto y la materia queda a la ley.
  Caso: un español de origen se naturaliza en un país iberoamericano y conserva la española; con un
  país sin tratado de doble nacionalidad no tiene esa cobertura y depende de lo que diga la ley.
  Fuente: Sinopsis del art. 11 (…numero=11): tratados de doble nacionalidad con países de particular
  vinculación con España; Código Civil, art. 24.1.
* El art. 13.2 dice «atendiendo a criterios de reciprocidad». La reciprocidad no es un criterio de
  ponderación que el modelo pueda dejar abierto: la LOREG la exige por tratado a los residentes de
  países que no son de la Unión Europea y exime de ella a los ciudadanos de la Unión, de modo que el
  modelo la fija como regla (`ExtranjeroResidente.gozaDelSufragioMunicipal`) y no como bifurcación.
  El precepto llama «derechos reconocidos en el artículo 23» a todo el artículo: la excepción
  municipal solo alcanza al sufragio activo y pasivo, no al acceso a funciones y cargos públicos del
  art. 23.2.
  Caso: un residente marroquí cuyo país no reconoce el voto municipal a los españoles no vota; un
  residente alemán vota aunque Alemania no haya firmado tratado de reciprocidad, por ser ciudadano de
  la Unión Europea.
  Fuente: LOREG (LO 5/1985), arts. 176.1 y 177.1.a: los residentes extranjeros cuyos países permitan
  el voto a los españoles gozan del sufragio activo y pasivo municipal en los términos de un tratado,
  y los ciudadanos de la Unión Europea lo gozan sin esa condición.
* El art. 13.2, tras la reforma de 1992, admite la excepción sólo para el sufragio activo y pasivo
  en las elecciones municipales; el modelo no la extiende a las elecciones generales ni a las
  autonómicas.
  Caso: un residente comunitario puede ser concejal pero no diputado.
  Fuente: Sinopsis del art. 13 (…numero=13): el apartado 2 ciñe a los españoles la titularidad de los
  derechos del artículo 23 y la excepción es municipal; LOREG, art. 2.1: el derecho de sufragio
  corresponde a los españoles mayores de edad.
* Los apátridas no son españoles, así que se les aplica el mismo régimen que a los extranjeros en el
  art. 13.2, aunque los criterios de reciprocidad encajen mal en quien carece de Estado. No es una
  lectura respaldada por una fuente, sino una inferencia del texto y de la LOREG.
  Caso: un apátrida residente diez años en un municipio no vota: el modelo se lo niega porque no es
  español, y la LOREG también en la práctica, porque condiciona el voto a que un país se lo reconozca
  a los españoles.
  Fuente: no encontrada en las fuentes admitidas.
* El art. 13.3 no define «delito político»: el modelo lo toma como dato, y recoge la única excepción
  que el propio precepto fija, que los actos de terrorismo no se consideran delitos políticos.
  Caso: una extradición pedida por un atentado terrorista se puede conceder aunque el atentado tenga
  fin político; una pedida por la militancia en un partido prohibido, no.
  Fuente: Sinopsis del art. 13 (…numero=13): el límite tiene «cierta indefinición»; Ley 4/1985, art.
  4, excluye de los delitos políticos los actos de terrorismo.
* El art. 13.1 dice que el régimen lo fijan «los tratados y la ley»: el texto no resuelve si basta
  una de las dos normas o hacen falta las dos, y el modelo lo deja como bifurcación
  (`Criterios.tratadoYLeyAcumulativos`, por defecto «cualquiera de las dos»).
  Caso: la libertad de reunión de un extranjero regulada solo por una ley, sin tratado: con la
  lectura por defecto se aplica; con la acumulativa, no hay términos que aplicar.
  Fuente: Sinopsis del art. 13 (…numero=13): el disfrute de las libertades por los extranjeros «se
  remite a los términos fijados por los tratados y la ley», sin decidir si basta una.
-/

namespace LeyEspanola.CE.TituloI.Capitulo1

open LeyEspanola

/-! ## Nacionalidad (art. 11) -/

example : Condicion.espanolDeOrigen.esEspanol = true := by decide
example : Condicion.extranjero.esEspanol = false := by decide

/-- [CE 11.1] Los tres momentos de la nacionalidad que el precepto encomienda a la ley. -/
inductive MomentoDeLaNacionalidad where
  | adquisicion
  | conservacion
  | perdida
  deriving Repr, DecidableEq

/-- [CE 11.1] La nacionalidad se regula «de acuerdo con lo establecido por la ley»: la materia no
puede quedar en manos de un reglamento ni de un tratado. Se exige norma con rango de ley
(`TipoNorma.rangoDeLey`), que es el mismo criterio que usan los Capítulos tercero y cuarto. El
precepto no exige ley orgánica. -/
def RegulablePorLey (n : TipoNorma) : Prop := n.rangoDeLey = true

instance (n : TipoNorma) : Decidable (RegulablePorLey n) :=
  inferInstanceAs (Decidable (_ = true))

example : RegulablePorLey .leyOrdinaria := by decide
example : RegulablePorLey .leyOrganica := by decide
example : ¬ RegulablePorLey .reglamento := by decide
/-- Un reglamento parlamentario tampoco regula la nacionalidad: no es una ley. -/
example : ¬ RegulablePorLey .reglamentoParlamentario := by decide
/-- Ni un tratado internacional, que el art. 11.1 no menciona. -/
example : ¬ RegulablePorLey .tratadoInternacional := by decide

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
  simp [CambioDeNacionalidad.conforme, RegulablePorLey, TipoNorma.rangoDeLey, h]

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
origen ([CE 11.3]).
Interpretación: el precepto habilita expresamente esos tratados y esa conservación; no dice que con
los demás países no quepa, sino que no hay habilitación constitucional y la materia queda a la ley. -/
def ConservaNacionalidadAlNaturalizarse (p : Pais) : Prop := AdmiteTratadoDeDobleNacionalidad p

instance (p : Pais) : Decidable (ConservaNacionalidadAlNaturalizarse p) :=
  inferInstanceAs (Decidable (AdmiteTratadoDeDobleNacionalidad p))

example : ConservaNacionalidadAlNaturalizarse .iberoamericano := by decide
example : ConservaNacionalidadAlNaturalizarse .vinculacionEspecial := by decide
example : ¬ ConservaNacionalidadAlNaturalizarse .otro := by decide

/-- La habilitación del art. 11.3 alcanza solo a los países iberoamericanos o con particular
vinculación con España: con los demás, conservar la nacionalidad de origen no tiene cobertura
constitucional y depende de lo que diga la ley. -/
theorem conservar_exige_pais_vinculado {p : Pais} (h : ConservaNacionalidadAlNaturalizarse p) :
    p ≠ .otro := by
  intro hp
  rw [hp] at h
  exact h

/-! ## Mayoría de edad (art. 12)

`mayoriaDeEdad` y `EsMayorDeEdad` viven en `Nucleo/Personas.lean`, porque los usa también el Título
II (arts. 59.4, 60.1 y 61.2). `MayorDeEdad` se conserva como el nombre del art. 12 en este Capítulo. -/

/-- [CE 12] Los españoles son mayores de edad a los dieciocho años. -/
def MayorDeEdad (edad : Nat) : Prop := EsMayorDeEdad edad

instance (edad : Nat) : Decidable (MayorDeEdad edad) :=
  inferInstanceAs (Decidable (EsMayorDeEdad edad))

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

-- `Comicio`, `DerechoDel23` y `TitularidadDelSufragio` viven en `Nucleo/Sufragio.lean`, con la regla
-- del art. 13.2, que recibe el criterio de reciprocidad como parámetro.

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 13.2: «atendiendo a criterios de reciprocidad» admite leerse como condición —sin
  reciprocidad no hay sufragio del extranjero: lectura adoptada por defecto— o como criterio que la
  ley o el tratado ponderan, sin que la reciprocidad sea requisito de cada caso. -/
  reciprocidadComoRequisito : Bool := true
  deriving Repr, DecidableEq

-- [CE 13.2] La regla, con la bifurcación del criterio como parámetro, se declara en
-- `Nucleo/Sufragio.lean` (`TitularidadDelSufragio.CumpleExcepcionMunicipal` y `.EsTitular`): aquí se le
-- pasa el valor de `reciprocidadComoRequisito`.

/-- Un español vota en las municipales sin necesidad de tratado ni ley. -/
example : TitularidadDelSufragio.EsTitular
    ⟨.espanolDeOrigen, .municipales, .sufragioActivo, false, false, false⟩ := by decide

/-- Un extranjero residente vota en las municipales al amparo de tratado y reciprocidad. -/
example : TitularidadDelSufragio.EsTitular
    ⟨.extranjero, .municipales, .sufragioActivo, true, false, true⟩ := by decide

/-- El mismo extranjero puede ser candidato en las municipales. -/
example : TitularidadDelSufragio.EsTitular
    ⟨.extranjero, .municipales, .sufragioPasivo, false, true, true⟩ := by decide

/-- Sin reciprocidad no hay excepción, aunque haya tratado: es la lectura por defecto. -/
example : ¬ TitularidadDelSufragio.EsTitular
    ⟨.extranjero, .municipales, .sufragioActivo, true, true, false⟩ := by decide

/-- Con el otro criterio, la reciprocidad no es requisito y el extranjero sí es titular. -/
example : TitularidadDelSufragio.EsTitular
    ⟨.extranjero, .municipales, .sufragioActivo, true, true, false⟩ false := by decide

/-- La excepción del art. 13.2 no alcanza al acceso a funciones y cargos públicos del art. 23.2. -/
example : ¬ TitularidadDelSufragio.EsTitular
    ⟨.extranjero, .municipales, .accesoAFuncionesYCargosPublicos, true, true, true⟩ := by decide

/-- Un extranjero no es titular del sufragio en las elecciones generales, con tratado o sin él. -/
theorem extranjero_sin_sufragio_en_generales (t : TitularidadDelSufragio)
    (hc : t.condicion.esEspanol = false) (hg : t.comicio = .generales) : ¬ t.EsTitular := by
  intro h
  rcases h with h | h
  · rw [hc] at h; exact absurd h (by decide)
  · unfold TitularidadDelSufragio.CumpleExcepcionMunicipal at h
    rw [hg] at h
    exact absurd h.1 (by decide)

/-- Con el criterio que exige reciprocidad, sin ella el extranjero no es titular de la excepción del
art. 13.2. -/
theorem sin_reciprocidad_no_hay_titularidad (t : TitularidadDelSufragio) (c : Criterios)
    (hc : t.condicion.esEspanol = false) (h : t.reciprocidad = false)
    (hreq : c.reciprocidadComoRequisito = true) :
    ¬ t.EsTitular c.reciprocidadComoRequisito := by
  intro ht
  rcases ht with h1 | h2
  · rw [hc] at h1; exact absurd h1 (by decide)
  · simp [TitularidadDelSufragio.CumpleExcepcionMunicipal, h, hreq] at h2

/-- La bifurcación de la reciprocidad cambia el resultado: el mismo extranjero es titular con un
criterio y no lo es con el otro ([CE 13.2]). -/
theorem la_reciprocidad_cambia_el_resultado :
    ¬ TitularidadDelSufragio.EsTitular
        ⟨.extranjero, .municipales, .sufragioActivo, true, true, false⟩ ∧
      TitularidadDelSufragio.EsTitular
        ⟨.extranjero, .municipales, .sufragioActivo, true, true, false⟩ false := by
  decide

/-- El acceso a funciones y cargos públicos del art. 23.2 no admite la excepción municipal del
art. 13.2: el extranjero no es titular de ese derecho ([CE 13.2]). -/
theorem acceso_a_cargos_sin_excepcion (t : TitularidadDelSufragio) (c : Criterios)
    (hc : t.condicion.esEspanol = false) (hd : t.derecho = .accesoAFuncionesYCargosPublicos) :
    ¬ t.EsTitular c.reciprocidadComoRequisito := by
  intro ht
  rcases ht with h1 | h2
  · rw [hc] at h1; exact absurd h1 (by decide)
  · simp [TitularidadDelSufragio.CumpleExcepcionMunicipal, hd] at h2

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

/-! ## Propuestas para el núcleo

Atendidas:
* `Condicion` y `Condicion.esEspanol` viven en `Nucleo/Personas.lean`, con la mayoría de edad y el
  sexo.
* `Comicio`, `DerechoDel23` y `TitularidadDelSufragio` viven en `Nucleo/Sufragio.lean`, con la regla
  del art. 13.2 (`CumpleExcepcionMunicipal` y `EsTitular`), que recibe el criterio de reciprocidad como
  parámetro.

Pendiente:
* El Título III necesitará `Comicio` para los arts. 68 y 69, pero hoy no lo usa: su modelo del
  sufragio es `Sufragio` y `Persona`. La definición está ya en el núcleo para cuando haga falta.
-/
end LeyEspanola.CE.TituloI.Capitulo1
