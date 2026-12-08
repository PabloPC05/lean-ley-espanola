import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.CE.Estructura

/-!
# Título II. De la Corona (arts. 56-65)

Se formaliza:
* la Jefatura del Estado ([CE 56.1]), el título del Rey ([CE 56.2]) y su inviolabilidad
  ([CE 56.3]);
* el orden regular de primogenitura y representación como comparación por línea, grado, sexo y
  edad sobre una lista de descendientes, y el llamamiento al trono ([CE 57.1]); la dignidad de
  Príncipe de Asturias ([CE 57.2]); la sucesión por las Cortes Generales extinguidas las líneas
  ([CE 57.3]); la exclusión por matrimonio prohibido ([CE 57.4]) y la reserva de ley orgánica
  ([CE 57.5]);
* la incapacidad del consorte para asumir funciones constitucionales ([CE 58]);
* la Regencia: por minoría ([CE 59.1]), por inhabilitación ([CE 59.2]), nombrada por las Cortes
  ([CE 59.3]), sus requisitos ([CE 59.4]) y su ejercicio en nombre del Rey ([CE 59.5]);
* el orden de llamamiento a la tutela del Rey menor, la acumulación de Regencia y tutela y la
  incompatibilidad con cargos políticos ([CE 60.1], [CE 60.2]);
* el contenido y el momento del juramento ([CE 61.1], [CE 61.2]);
* las funciones del Rey y los requisitos con que se ejercen ([CE 62]);
* la acreditación de diplomáticos, el consentimiento en tratados y la declaración de guerra
  ([CE 63.1], [CE 63.2], [CE 63.3]);
* el refrendo: quién refrenda cada acto y quién responde de él ([CE 64.1], [CE 64.2]);
* la asignación y la Casa del Rey ([CE 65.1], [CE 65.2]).

No formalizado: ninguno del rango. Lo que no tiene regla en estos artículos (la descripción del Rey
como «símbolo de su unidad y permanencia» del [CE 56.1] y la decisión de las Cortes sobre la
sucesión del [CE 57.3]) queda explicado en el docstring de la declaración correspondiente.

Simplificaciones:
* El refrendo se modela con el refrendante que el precepto nombra (`refrendante`); el «en su caso»
  de los Ministros competentes del [CE 64.1] depende de la materia y queda fuera.
* El tutor del art. 60 y el consorte del art. 58 no son órganos: son personas con los datos que el
  texto les exige, para poder comprobarlos.

Interpretación: la línea se identifica con la del hijo del Rey de la que desciende el candidato,
ordenada por el mismo criterio del [CE 57.1], y el grado es la distancia en generaciones. Con eso
la representación opera entre líneas (los descendientes de una línea anterior van antes que los de
la posterior) y dentro de la línea manda el grado, que es la lectura literal del precepto.
-/

namespace LeyEspanola.CE.TituloII

open LeyEspanola

/-! ## Datos comunes: edad, sexo y persona -/

/-- Mayoría de edad a los dieciocho años (`-- ENLACE: CE art. 12 (TituloI.Capitulo1)`). La usan el
art. 59.4, el art. 60.1 y el art. 61.2. -/
def mayoriaDeEdad : Nat := 18

/-- ¿Es mayor de edad quien tiene `edad` años? -/
def EsMayorDeEdad (edad : Nat) : Prop := mayoriaDeEdad ≤ edad

instance (edad : Nat) : Decidable (EsMayorDeEdad edad) := inferInstanceAs (Decidable (_ ≤ _))

example : EsMayorDeEdad 18 := by decide
example : ¬ EsMayorDeEdad 17 := by decide

/-- [CE 57.1] Sexo, a efectos de la preferencia del art. 57.1. -/
inductive Sexo where
  | varon
  | mujer
  deriving Repr, DecidableEq

/-- Persona con los datos que usan los arts. 57 a 61: sexo, edad, nacionalidad y cargos. -/
structure Persona where
  nombre : String
  sexo : Sexo
  edad : Nat
  /-- ¿Es español? Lo exige la Regencia ([CE 59.4]). -/
  espanol : Bool := true
  /-- ¿Es español de nacimiento? Es más que ser español y lo exige la tutela ([CE 60.1]). -/
  espanolDeNacimiento : Bool := true
  /-- ¿Ejerce cargo o representación política? ([CE 60.2]). -/
  cargoPolitico : Bool := false
  deriving Repr, DecidableEq

/-! ## Artículo 57. La sucesión en la Corona -/

/-- [CE 57.1] En el mismo grado —hermanos— prefiere el varón a la mujer y, en el mismo sexo, la
persona de más edad: es el criterio que fija el orden de las líneas. -/
def PrefiereEntreHermanos (a b : Persona) : Prop :=
  (a.sexo = .varon ∧ b.sexo = .mujer) ∨ (a.sexo = b.sexo ∧ b.edad < a.edad)

instance (a b : Persona) : Decidable (PrefiereEntreHermanos a b) := by
  unfold PrefiereEntreHermanos
  infer_instance

example :
    PrefiereEntreHermanos { nombre := "hijo", sexo := .varon, edad := 20 }
      { nombre := "hija", sexo := .mujer, edad := 30 } := by decide
example :
    ¬ PrefiereEntreHermanos { nombre := "hija", sexo := .mujer, edad := 30 }
        { nombre := "hijo", sexo := .varon, edad := 20 } := by decide
example :
    PrefiereEntreHermanos { nombre := "mayor", sexo := .mujer, edad := 30 }
      { nombre := "menor", sexo := .mujer, edad := 20 } := by decide

/-- Inserta un hermano en el orden del art. 57.1. -/
def insertaHermano (a : Persona) : List Persona → List Persona
  | [] => [a]
  | b :: bs => if PrefiereEntreHermanos a b then a :: b :: bs else b :: insertaHermano a bs

/-- [CE 57.1] Orden de los hijos del Rey: el varón antes que la mujer y, en el mismo sexo, el de más
edad antes que el de menos. -/
def ordenaHermanos : List Persona → List Persona
  | [] => []
  | a :: as => insertaHermano a (ordenaHermanos as)

/-- Numeración de una lista de mayor a menor, desde 1. -/
def numerados : List Persona → Nat → List (Nat × Persona)
  | [], _ => []
  | a :: as, n => (n, a) :: numerados as (n + 1)

/-- [CE 57.1] Las líneas de la sucesión, con su número: la 1 es la del hijo del Rey que encabeza el
orden entre sus hermanos. Es lo que el art. 57.1 llama preferir «la línea anterior a las
posteriores». -/
def lineas (hijos : List Persona) : List (Nat × Persona) := numerados (ordenaHermanos hijos) 1

def hijo : Persona := { nombre := "hijo", sexo := .varon, edad := 25 }
def hijaMayor : Persona := { nombre := "hija mayor", sexo := .mujer, edad := 30 }
def hijaMenor : Persona := { nombre := "hija menor", sexo := .mujer, edad := 20 }

/-- Con tres hijos, el varón encabeza la primera línea aunque su hermana sea mayor, y las líneas se
numeran 1, 2, 3 en el orden del art. 57.1. -/
example : (lineas [hijaMayor, hijo, hijaMenor]).map (·.2.nombre) =
    ["hijo", "hija mayor", "hija menor"] := by
  decide

example : (lineas [hijaMayor, hijo, hijaMenor]).map (·.1) = [1, 2, 3] := by decide

/-- La línea no depende de la antigüedad: la hija mayor queda en la línea 2 si hay un hijo varón
([CE 57.1]). -/
theorem la_hija_mayor_no_encabeza_la_primera_linea :
    (lineas [hijaMayor, hijo]).head? = some (1, hijo) ∧
      (lineas [hijaMayor, hijo]).map (·.2.nombre) = ["hijo", "hija mayor"] := by
  decide

/-- [CE 57.1] Un descendiente del Rey con su posición en el árbol de la descendencia: la línea de
la que desciende, numerada como en `lineas`, y el grado. -/
structure Candidato extends Persona where
  /-- Línea: 1 es la del hijo del Rey que encabeza el orden entre sus hermanos. -/
  linea : Nat
  /-- Grado: 1 es hijo del Rey, 2 nieto, 3 bisnieto. -/
  grado : Nat
  /-- ¿Está excluido por el art. 57.4, por sí y por sus descendientes? -/
  excluido : Bool := false
  deriving Repr, DecidableEq

/-- Atajo para escribir los casos concretos. -/
def candidato (nombre : String) (sexo : Sexo) (edad linea grado : Nat) : Candidato :=
  { nombre := nombre, sexo := sexo, edad := edad, linea := linea, grado := grado }

/-- [CE 57.1] Orden regular de primogenitura y representación: se prefiere siempre la línea anterior
a las posteriores; en la misma línea, el grado más próximo al más remoto; en el mismo grado, el
varón a la mujer; y en el mismo sexo, la persona de más edad a la de menos. -/
def Precede (a b : Candidato) : Prop :=
  a.linea < b.linea ∨
    (a.linea = b.linea ∧ a.grado < b.grado) ∨
    (a.linea = b.linea ∧ a.grado = b.grado ∧ a.sexo = .varon ∧ b.sexo = .mujer) ∨
    (a.linea = b.linea ∧ a.grado = b.grado ∧ a.sexo = b.sexo ∧ b.edad < a.edad)

instance (a b : Candidato) : Decidable (Precede a b) := by
  unfold Precede
  infer_instance

-- El varón precede a la mujer del mismo grado, aunque ella sea mayor.
example : Precede (candidato "hijo" .varon 20 1 1) (candidato "hija" .mujer 30 1 1) := by decide
example : ¬ Precede (candidato "hija" .mujer 30 1 1) (candidato "hijo" .varon 20 1 1) := by decide

-- La línea manda sobre el grado: un nieto de la primera línea va antes que el segundo hijo.
example : Precede (candidato "nieto" .varon 5 1 2) (candidato "segundo hijo" .varon 50 2 1) := by
  decide
example : ¬ Precede (candidato "segundo hijo" .varon 50 2 1) (candidato "nieto" .varon 5 1 2) := by
  decide

-- En el mismo grado y sexo, la persona de más edad.
example : Precede (candidato "mayor" .mujer 30 1 1) (candidato "menor" .mujer 20 1 1) := by decide
example : ¬ Precede (candidato "menor" .mujer 20 1 1) (candidato "mayor" .mujer 30 1 1) := by decide

/-- La línea anterior prefiere a las posteriores con independencia del grado ([CE 57.1]). -/
theorem la_linea_manda (a b : Candidato) (h : a.linea < b.linea) : Precede a b :=
  Or.inl h

/-- En la misma línea, el grado más próximo prefiere al más remoto ([CE 57.1]). -/
theorem el_grado_manda_en_la_linea (a b : Candidato) (hl : a.linea = b.linea)
    (hg : a.grado < b.grado) : Precede a b :=
  Or.inr (Or.inl ⟨hl, hg⟩)

/-- En el mismo grado, el varón prefiere a la mujer ([CE 57.1]). -/
theorem el_varon_precede_a_la_mujer (a b : Candidato) (hl : a.linea = b.linea)
    (hg : a.grado = b.grado) (ha : a.sexo = .varon) (hb : b.sexo = .mujer) : Precede a b :=
  Or.inr (Or.inr (Or.inl ⟨hl, hg, ha, hb⟩))

/-- El varón del mismo grado precede a la mujer aunque ella sea mayor: la edad solo decide entre
personas del mismo sexo ([CE 57.1]). -/
theorem el_varon_precede_aunque_ella_sea_mayor (a b : Candidato) (hl : a.linea = b.linea)
    (hg : a.grado = b.grado) (ha : a.sexo = .varon) (hb : b.sexo = .mujer)
    (_hedad : a.edad < b.edad) : Precede a b :=
  el_varon_precede_a_la_mujer a b hl hg ha hb

/-- La mujer del mismo grado no precede al varón: la preferencia del art. 57.1 es de un solo
sentido. -/
theorem la_mujer_no_precede_al_varon (a b : Candidato) (hl : a.linea = b.linea)
    (hg : a.grado = b.grado) (ha : a.sexo = .varon) (hb : b.sexo = .mujer) : ¬ Precede b a := by
  unfold Precede
  rintro (h | ⟨h1, h2⟩ | ⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩)
  · omega
  · omega
  · rw [hb] at h3
    cases h3
  · rw [hb, ha] at h3
    cases h3

/-- Nadie se precede a sí mismo: el orden del art. 57.1 es irreflexivo. -/
theorem nadie_se_precede_a_si_mismo (a : Candidato) : ¬ Precede a a := by
  unfold Precede
  rintro (h | ⟨h1, h2⟩ | ⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩)
  · omega
  · omega
  · rw [h3] at h4
    cases h4
  · omega

/-- Inserta un candidato en su lugar según el orden del art. 57.1. -/
def inserta (a : Candidato) : List Candidato → List Candidato
  | [] => [a]
  | b :: bs => if Precede a b then a :: b :: bs else b :: inserta a bs

/-- [CE 57.1] El orden de sucesión que resulta de aplicar el orden regular a una lista de
descendientes del Rey. -/
def ordenSucesion : List Candidato → List Candidato
  | [] => []
  | a :: as => inserta a (ordenSucesion as)

/-- [CE 57.1] [CE 57.4] Orden de sucesión una vez fuera los excluidos por el art. 57.4. -/
def sucesion (l : List Candidato) : List Candidato :=
  ordenSucesion (l.filter fun c => c.excluido == false)

/-- El llamado a la Corona: el primero del orden de sucesión. -/
def heredero (l : List Candidato) : Option Candidato := (sucesion l).head?

/-- Una descendencia de ejemplo: un hijo varón, una hija y el hijo del primero. -/
def descendencia : List Candidato :=
  [candidato "hijo mayor" .varon 40 1 1,
   candidato "hija segunda" .mujer 38 2 1,
   candidato "nieto de la primera linea" .varon 10 1 2]

/-- El orden de sucesión de la descendencia de ejemplo: el nieto de la primera línea va antes que
la hija segunda. -/
example :
    (sucesion descendencia).map (·.nombre) =
      ["hijo mayor", "nieto de la primera linea", "hija segunda"] := by
  decide

/-- El llamado a la Corona es el primero del orden: el hijo mayor. -/
example : (heredero descendencia).map (·.nombre) = some "hijo mayor" := by decide

/-- Sin descendientes, no hay llamado. -/
theorem sin_descendientes_no_hay_heredero : heredero [] = none := rfl

/-- [CE 57.4] Si el hijo mayor queda excluido, el llamamiento pasa al siguiente del orden. -/
theorem el_excluido_deja_paso_al_siguiente :
    (heredero [{ candidato "hijo mayor" .varon 40 1 1 with excluido := true },
               candidato "hija segunda" .mujer 38 2 1]).map (·.nombre) = some "hija segunda" := by
  decide

/-- Un excluido por el art. 57.4 no entra en el orden de sucesión ni aunque sea el único. -/
theorem el_excluido_queda_fuera (c : Candidato) (h : c.excluido = true) :
    sucesion [c] = [] := by
  simp [sucesion, ordenSucesion, h]

/-- [CE 57.2] El Príncipe heredero, desde su nacimiento o desde el llamamiento, tiene la dignidad
de Príncipe de Asturias: la tiene el primero del orden de sucesión. -/
def TieneDignidadDePrincipe (l : List Candidato) (c : Candidato) : Prop := heredero l = some c

instance (l : List Candidato) (c : Candidato) : Decidable (TieneDignidadDePrincipe l c) :=
  inferInstanceAs (Decidable (_ = _))

example : TieneDignidadDePrincipe descendencia (candidato "hijo mayor" .varon 40 1 1) := by decide
example : ¬ TieneDignidadDePrincipe descendencia (candidato "hija segunda" .mujer 38 2 1) := by
  decide

/-- La dignidad de Príncipe de Asturias es de uno solo: no la tienen dos personas a la vez
([CE 57.2]). -/
theorem la_dignidad_es_de_uno_solo (l : List Candidato) (a b : Candidato)
    (ha : TieneDignidadDePrincipe l a) (hb : TieneDignidadDePrincipe l b) : a = b := by
  unfold TieneDignidadDePrincipe at ha hb
  rw [ha] at hb
  exact Option.some.inj hb

/-- [CE 57.3] Vías de proveer a la sucesión. -/
inductive Via where
  /-- El orden regular del art. 57.1. -/
  | ordenRegular
  /-- Extinguidas todas las líneas llamadas en Derecho, las Cortes Generales. -/
  | cortesGenerales
  deriving Repr, DecidableEq

/-- [CE 57.3] Extinguidas todas las líneas llamadas en Derecho, las Cortes Generales proveen a la
sucesión «en la forma que más convenga a los intereses de España»: el modelo solo comprueba cuándo
se pasa a las Cortes, porque el contenido de esa decisión no es una regla comprobable. -/
def via (l : List Candidato) : Via :=
  if sucesion l = [] then .cortesGenerales else .ordenRegular

example : via [] = .cortesGenerales := by decide
example : via descendencia = .ordenRegular := by decide
example : via [{ candidato "unico" .varon 20 1 1 with excluido := true }] = .cortesGenerales := by
  decide

/-- Sin líneas llamadas en Derecho, la sucesión la proveen las Cortes Generales ([CE 57.3]). -/
theorem sin_lineas_deciden_las_cortes : via [] = .cortesGenerales := by decide

/-- Mientras haya un llamado, no deciden las Cortes ([CE 57.3]). -/
theorem con_lineas_no_deciden_las_cortes (l : List Candidato) (h : sucesion l ≠ []) :
    via l = .ordenRegular := by
  unfold via
  simp [h]

/-- [CE 57.4] Matrimonio de quien tiene derecho a la sucesión. -/
structure Matrimonio where
  /-- ¿Lo prohibió expresamente el Rey? -/
  prohibicionDelRey : Bool
  /-- ¿Lo prohibieron expresamente las Cortes Generales? -/
  prohibicionDeLasCortes : Bool
  /-- ¿Se contrajo el matrimonio? -/
  contraido : Bool
  deriving Repr, DecidableEq

/-- [CE 57.4] Quien teniendo derecho a la sucesión contrae matrimonio contra la expresa prohibición
del Rey y de las Cortes Generales queda excluido, por sí y por sus descendientes.
Interpretación: el texto exige la prohibición de ambos («del Rey y de las Cortes Generales»); la
exclusión de los descendientes no se deriva aquí y se marca en el dato `excluido`. -/
def ExcluidoPorMatrimonio (m : Matrimonio) : Prop :=
  m.prohibicionDelRey = true ∧ m.prohibicionDeLasCortes = true ∧ m.contraido = true

instance (m : Matrimonio) : Decidable (ExcluidoPorMatrimonio m) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ExcluidoPorMatrimonio ⟨true, true, true⟩ := by decide
example : ¬ ExcluidoPorMatrimonio ⟨true, false, true⟩ := by decide
example : ¬ ExcluidoPorMatrimonio ⟨true, true, false⟩ := by decide

/-- Sin prohibición de las Cortes Generales no hay exclusión, aunque el Rey la haya prohibido
([CE 57.4]). -/
theorem sin_prohibicion_de_las_cortes_no_hay_exclusion :
    ¬ ExcluidoPorMatrimonio ⟨true, false, true⟩ := by decide

/-- [CE 57.5] Cuestiones del orden de sucesión que la Constitución manda resolver por ley
orgánica. -/
inductive CuestionSucesoria where
  | abdicacion
  | renuncia
  | dudaDeHecho
  | dudaDeDerecho
  deriving Repr, DecidableEq

/-- [CE 57.5] Las abdicaciones, las renuncias y cualquier duda de hecho o de derecho en el orden de
sucesión se resuelven por ley orgánica. -/
def NormaResolutoria : CuestionSucesoria → TipoNorma := fun _ => .leyOrganica

theorem la_abdicacion_se_resuelve_por_ley_organica :
    NormaResolutoria .abdicacion = .leyOrganica := rfl

theorem ninguna_cuestion_sucesoria_por_reglamento (c : CuestionSucesoria) :
    NormaResolutoria c ≠ .reglamento := by
  cases c <;> decide

/-- Ni las abdicaciones ni las renuncias ni las dudas se resuelven por ley ordinaria ([CE 57.5]). -/
theorem nada_de_la_sucesion_por_ley_ordinaria (c : CuestionSucesoria) :
    NormaResolutoria c ≠ .leyOrdinaria := by
  cases c <;> decide

/-! ## Artículo 56. El Rey -/

/-- [CE 56.1] El Rey es el Jefe del Estado. -/
def EsJefeDelEstado : Organo → Prop
  | .rey => True
  | _ => False

instance : DecidablePred EsJefeDelEstado := fun o => by
  cases o <;> simp only [EsJefeDelEstado] <;> infer_instance

example : EsJefeDelEstado .rey := by decide
example : ¬ EsJefeDelEstado .presidenteGobierno := by decide
example : ¬ EsJefeDelEstado .cortesGenerales := by decide

/-- Solo el Rey es Jefe del Estado: ni el Presidente del Gobierno ni las Cámaras lo son
([CE 56.1]). -/
theorem solo_el_rey_es_jefe_del_estado (o : Organo) (h : EsJefeDelEstado o) : o = .rey := by
  cases o <;> simp_all [EsJefeDelEstado]

/-- [CE 56.1] [CE 62] [CE 63] [CE 65] Funciones que la Constitución atribuye expresamente al Rey.
La lista cerrada es la de los arts. 62, 63 y 65 y la sanción y promulgación de leyes. -/
inductive FuncionDelRey where
  | sancionarLeyes
  | promulgarLeyes
  | convocarCortes
  | disolverCortes
  | disolverCortesArticulo99
  | convocarReferendum
  | proponerCandidatoAPresidente
  | nombrarPresidente
  | ponerFinALasFuncionesDelPresidente
  | nombrarMinistros
  | separarMinistros
  | expedirDecretos
  | conferirEmpleos
  | concederHonores
  | serInformadoDeLosAsuntosDeEstado
  | presidirConsejoDeMinistros
  | mandoSupremoDeLasFuerzasArmadas
  | derechoDeGracia
  | altoPatronazgo
  | acreditarEmbajadores
  | manifestarConsentimientoEnTratados
  | declararLaGuerra
  | hacerLaPaz
  | nombrarYRelevarLaCasa
  | distribuirLaAsignacion
  /-- No es función del Rey: la potestad legislativa corresponde a las Cortes Generales. -/
  | legislar
  deriving Repr, DecidableEq

/-- [CE 56.1] El Rey ejerce las funciones que le atribuyen expresamente la Constitución y las
leyes: fuera de esa lista no tiene funciones, y aprobar leyes no es una de ellas. -/
def AtribuidaExpresamente : FuncionDelRey → Prop
  | .legislar => False
  | _ => True

instance : DecidablePred AtribuidaExpresamente := fun f => by
  cases f <;> simp only [AtribuidaExpresamente] <;> infer_instance

example : AtribuidaExpresamente .sancionarLeyes := by decide
example : AtribuidaExpresamente .declararLaGuerra := by decide
example : ¬ AtribuidaExpresamente .legislar := by decide

/-- El Rey no legisla: sanciona y promulga lo que aprueban las Cortes Generales ([CE 56.1]). -/
theorem el_rey_no_legisla : ¬ AtribuidaExpresamente .legislar := by decide

/-- [CE 56.1] Queda fuera del modelo la descripción del Rey como «símbolo de su unidad y
permanencia», que «arbitra y modera el funcionamiento regular de las instituciones» y que «asume la
más alta representación del Estado español en las relaciones internacionales»: son
caracterizaciones de la Jefatura del Estado sin regla comprobable. Los actos concretos de esa
representación se formalizan en los arts. 63.1 a 63.3, y lo que sí regula el apartado —que el Rey
ejerce solo las funciones atribuidas expresamente— en `AtribuidaExpresamente`. -/
theorem el_rey_solo_tiene_funciones_atribuidas (f : FuncionDelRey)
    (h : ¬ AtribuidaExpresamente f) : f = .legislar := by
  cases f <;> simp_all [AtribuidaExpresamente]

/-- [CE 56.2] El título del Rey es el de Rey de España; podrá utilizar los demás que correspondan
a la Corona. -/
structure Titulacion where
  titulo : String
  /-- Otros títulos que correspondan a la Corona y que el Rey decida usar. -/
  otrosTitulosUsados : List String
  deriving Repr, DecidableEq

/-- [CE 56.2] La condición comprobable es el título: «Rey de España». -/
def TitulacionConforme (t : Titulacion) : Prop := t.titulo = "Rey de España"

instance (t : Titulacion) : Decidable (TitulacionConforme t) :=
  inferInstanceAs (Decidable (_ = _))

example : TitulacionConforme ⟨"Rey de España", []⟩ := by decide
example : TitulacionConforme ⟨"Rey de España", ["otro titulo de la Corona"]⟩ := by decide
example : ¬ TitulacionConforme ⟨"Presidente de la Republica", []⟩ := by decide

/-- [CE 56.3] La persona del Rey es inviolable y no está sujeta a responsabilidad: no responde de
ninguno de sus actos. -/
def RespondeElReyPor : FuncionDelRey → Prop := fun _ => False

instance : DecidablePred RespondeElReyPor := fun _ => inferInstanceAs (Decidable False)

example : ¬ RespondeElReyPor .sancionarLeyes := by decide
example : ¬ RespondeElReyPor .declararLaGuerra := by decide
example : ¬ RespondeElReyPor .nombrarYRelevarLaCasa := by decide

/-- El Rey no responde de ningún acto: la responsabilidad es de quien lo refrenda ([CE 56.3]). -/
theorem el_rey_no_responde (f : FuncionDelRey) : ¬ RespondeElReyPor f := by
  simp [RespondeElReyPor]

/-! ## Artículo 58. La Reina consorte y el consorte de la Reina -/

/-- [CE 58] Funciones constitucionales que el consorte no puede asumir. -/
inductive FuncionConstitucional where
  | jefaturaDelEstado
  | refrendo
  | sancionDeLeyes
  | regencia
  deriving Repr, DecidableEq

/-- [CE 58] La Reina consorte o el consorte de la Reina no podrán asumir funciones
constitucionales, salvo lo dispuesto para la Regencia. -/
def ConsortePuedeAsumir : FuncionConstitucional → Prop
  | .regencia => True
  | _ => False

instance : DecidablePred ConsortePuedeAsumir := fun f => by
  cases f <;> simp only [ConsortePuedeAsumir] <;> infer_instance

example : ConsortePuedeAsumir .regencia := by decide
example : ¬ ConsortePuedeAsumir .jefaturaDelEstado := by decide
example : ¬ ConsortePuedeAsumir .refrendo := by decide
example : ¬ ConsortePuedeAsumir .sancionDeLeyes := by decide

/-- El consorte no puede asumir ninguna función constitucional salvo la Regencia ([CE 58]). -/
theorem el_consorte_solo_puede_ser_regente (f : FuncionConstitucional)
    (h : ConsortePuedeAsumir f) : f = .regencia := by
  cases f <;> simp_all [ConsortePuedeAsumir]

/-- El consorte no es Jefe del Estado: la Jefatura del Estado es del Rey ([CE 58], [CE 56.1]). -/
theorem el_consorte_no_es_jefe_del_estado :
    ¬ ConsortePuedeAsumir .jefaturaDelEstado := by decide

/-! ## Artículo 59. La Regencia -/

/-- [CE 59.4] Para ejercer la Regencia es preciso ser español y mayor de edad. -/
def PuedeEjercerLaRegencia (p : Persona) : Prop :=
  p.espanol = true ∧ EsMayorDeEdad p.edad

instance (p : Persona) : Decidable (PuedeEjercerLaRegencia p) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : PuedeEjercerLaRegencia { nombre := "regente", sexo := .varon, edad := 30 } := by decide
example : ¬ PuedeEjercerLaRegencia { nombre := "menor", sexo := .mujer, edad := 17 } := by decide
example :
    ¬ PuedeEjercerLaRegencia
        { nombre := "extranjero", sexo := .varon, edad := 40, espanol := false } := by
  decide

/-- Un menor de edad no puede ser Regente ([CE 59.4]). -/
theorem un_menor_no_es_regente (p : Persona) (h : ¬ EsMayorDeEdad p.edad) :
    ¬ PuedeEjercerLaRegencia p := by
  rintro ⟨_, h2⟩
  exact h h2

/-- Un extranjero no puede ser Regente ([CE 59.4]). -/
theorem un_extranjero_no_es_regente (p : Persona) (h : p.espanol = false) :
    ¬ PuedeEjercerLaRegencia p := by
  rintro ⟨h1, _⟩
  rw [h] at h1
  cases h1

/-- [CE 59.1] Candidatos a la Regencia en la minoría del Rey: el padre o la madre y, en su defecto,
los parientes llamados a suceder en el orden del art. 57.1. -/
def candidatosARegencia (padre madre : Option Persona) (l : List Candidato) : List Persona :=
  padre.toList ++ madre.toList ++ (sucesion l).map (fun c => c.toPersona)

/-- ¿Puede ejercer la Regencia? En `Bool`, para poder buscarlo en una lista. -/
def puedeEjercerLaRegencia (p : Persona) : Bool := decide (PuedeEjercerLaRegencia p)

/-- [CE 59.1] [CE 59.4] Entra a ejercer la Regencia el padre o la madre del Rey y, en su defecto, el
pariente mayor de edad más próximo a suceder en la Corona según el orden establecido en la
Constitución; solo pueden ejercerla quienes son españoles y mayores de edad. -/
def regentePorMinoria (padre madre : Option Persona) (l : List Candidato) : Option Persona :=
  (candidatosARegencia padre madre l).find? puedeEjercerLaRegencia

def elPadre : Persona := { nombre := "el padre", sexo := .varon, edad := 45 }
def laMadre : Persona := { nombre := "la madre", sexo := .mujer, edad := 40 }
def elTio : Candidato := candidato "el tio" .varon 50 1 1

example : regentePorMinoria (some elPadre) (some laMadre) [elTio] = some elPadre := by decide
example : regentePorMinoria none none [elTio] = some elTio.toPersona := by decide
/-- Si el padre es menor de edad, no puede ser Regente y entra el pariente siguiente. -/
example :
    regentePorMinoria (some { nombre := "padre menor", sexo := .varon, edad := 17 }) none [elTio] =
      some elTio.toPersona := by
  decide

/-- Quien ejerce la Regencia por el art. 59.1 cumple siempre lo que exige el art. 59.4: es español y
mayor de edad. -/
theorem el_regente_cumple_los_requisitos (padre madre : Option Persona) (l : List Candidato)
    (r : Persona) (h : regentePorMinoria padre madre l = some r) : PuedeEjercerLaRegencia r := by
  unfold regentePorMinoria at h
  have hb : puedeEjercerLaRegencia r = true := List.find?_some h
  exact of_decide_eq_true (by simpa [puedeEjercerLaRegencia] using hb)

/-- [CE 59.2] Inhabilitación del Rey: la Regencia solo se abre si las Cortes Generales reconocen la
imposibilidad, y la ejerce el Príncipe heredero si es mayor de edad; si no lo es, se procede como
en el art. 59.1 hasta que la alcance. -/
def regentePorInhabilitacion (reconocidaPorLasCortes : Bool) (heredero : Option Persona)
    (padre madre : Option Persona) (l : List Candidato) : Option Persona :=
  if reconocidaPorLasCortes = false then none
  else
    match heredero with
    | some h => if PuedeEjercerLaRegencia h then some h else regentePorMinoria padre madre l
    | none => regentePorMinoria padre madre l

example : regentePorInhabilitacion false (some elPadre) none none [elTio] = none := by decide
example : regentePorInhabilitacion true (some elPadre) none none [elTio] = some elPadre := by
  decide
/-- Si el Príncipe heredero es menor, se procede como en el art. 59.1. -/
example :
    regentePorInhabilitacion true (some { nombre := "heredero menor", sexo := .varon, edad := 12 })
      none none [elTio] = some elTio.toPersona := by
  decide

/-- Sin reconocimiento de las Cortes Generales no hay Regencia por inhabilitación, por grave que sea
la imposibilidad ([CE 59.2]). -/
theorem sin_las_cortes_no_hay_regencia (h : Option Persona) (padre madre : Option Persona)
    (l : List Candidato) : regentePorInhabilitacion false h padre madre l = none := rfl

/-- [CE 59.3] Si no hubiere ninguna persona a quien corresponda, la Regencia la nombran las Cortes
Generales y se compone de una, tres o cinco personas. -/
def NumeroDeRegentesValido (n : Nat) : Prop := n = 1 ∨ n = 3 ∨ n = 5

instance (n : Nat) : Decidable (NumeroDeRegentesValido n) := by
  unfold NumeroDeRegentesValido
  infer_instance

example : NumeroDeRegentesValido 1 := by decide
example : NumeroDeRegentesValido 3 := by decide
example : NumeroDeRegentesValido 5 := by decide
example : ¬ NumeroDeRegentesValido 2 := by decide
example : ¬ NumeroDeRegentesValido 4 := by decide

/-- La Regencia nombrada por las Cortes Generales es siempre impar: una, tres o cinco personas
([CE 59.3]). -/
theorem la_regencia_colegiada_es_impar (n : Nat) (h : NumeroDeRegentesValido n) :
    n % 2 = 1 := by
  rcases h with rfl | rfl | rfl <;> decide

/-- No hay Regencia de dos ni de cuatro personas ([CE 59.3]). -/
theorem no_hay_regencia_de_dos_ni_de_cuatro :
    ¬ NumeroDeRegentesValido 2 ∧ ¬ NumeroDeRegentesValido 4 := by decide

/-- [CE 59.5] Acto de la Regencia. -/
structure ActoDeLaRegencia where
  /-- ¿Se ejerce por mandato constitucional? -/
  porMandatoConstitucional : Bool
  /-- ¿Se ejerce en nombre del Rey? -/
  enNombreDelRey : Bool
  deriving Repr, DecidableEq

/-- [CE 59.5] La Regencia se ejerce por mandato constitucional y siempre en nombre del Rey. -/
def RegenciaConforme (a : ActoDeLaRegencia) : Prop :=
  a.porMandatoConstitucional = true ∧ a.enNombreDelRey = true

instance (a : ActoDeLaRegencia) : Decidable (RegenciaConforme a) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : RegenciaConforme ⟨true, true⟩ := by decide
example : ¬ RegenciaConforme ⟨true, false⟩ := by decide
example : ¬ RegenciaConforme ⟨false, true⟩ := by decide

/-- El Regente no actúa en nombre propio: sus actos se ejercen en nombre del Rey ([CE 59.5]). -/
theorem el_regente_actua_en_nombre_del_rey (a : ActoDeLaRegencia) (h : RegenciaConforme a) :
    a.enNombreDelRey = true := h.2

/-! ## Artículo 60. La tutela del Rey menor -/

/-- [CE 60.1] Tutor testamentario: ha de ser mayor de edad y español de nacimiento. -/
def TutorTestamentarioValido (p : Persona) : Prop :=
  EsMayorDeEdad p.edad ∧ p.espanolDeNacimiento = true

instance (p : Persona) : Decidable (TutorTestamentarioValido p) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : TutorTestamentarioValido { nombre := "abuelo", sexo := .varon, edad := 70 } := by decide
example : ¬ TutorTestamentarioValido { nombre := "menor", sexo := .varon, edad := 15 } := by decide
example :
    ¬ TutorTestamentarioValido
        { nombre := "no nacido en Espana", sexo := .mujer, edad := 50, espanolDeNacimiento := false } :=
  by decide

/-- [CE 60.1] Datos del llamamiento a la tutela del Rey menor. -/
structure Tutela where
  /-- Tutor nombrado en el testamento del Rey difunto. -/
  testamentario : Option Persona := none
  padre : Option Persona := none
  madre : Option Persona := none
  /-- ¿Permanece viudo el padre? -/
  padreViudo : Bool := false
  /-- ¿Permanece viuda la madre? -/
  madreViuda : Bool := false
  /-- Tutor nombrado por las Cortes Generales. -/
  porLasCortes : Option Persona := none
  deriving Repr, DecidableEq

/-- [CE 60.1] Candidatos a la tutela, en el orden del precepto: el nombrado en el testamento del
Rey difunto si es mayor de edad y español de nacimiento; si no lo hay, el padre o la madre mientras
permanezcan viudos; y, en su defecto, el nombrado por las Cortes Generales. -/
def Tutela.candidatos (t : Tutela) : List Persona :=
  (match t.testamentario with
    | some p => if TutorTestamentarioValido p then [p] else []
    | none => []) ++
  (match t.padre with
    | some p => if t.padreViudo = true then [p] else []
    | none => []) ++
  (match t.madre with
    | some p => if t.madreViuda = true then [p] else []
    | none => []) ++
  t.porLasCortes.toList

/-- [CE 60.1] Tutor del Rey menor: el primero de los llamados en el orden del precepto. -/
def tutor (t : Tutela) : Option Persona := (Tutela.candidatos t).head?

def elAbuelo : Persona := { nombre := "el abuelo", sexo := .varon, edad := 70 }

example : tutor { testamentario := some elAbuelo } = some elAbuelo := by decide
example : tutor { padre := some elPadre, padreViudo := true } = some elPadre := by decide
example : tutor { madre := some laMadre, madreViuda := true, porLasCortes := some elAbuelo } =
    some laMadre := by decide
/-- Un tutor testamentario menor de edad no sirve: entra el padre mientras permanezca viudo. -/
example :
    tutor { testamentario := some { nombre := "tutor menor", sexo := .varon, edad := 15 },
            padre := some elPadre, padreViudo := true } = some elPadre := by
  decide
/-- El padre que ha dejado de estar viudo no es tutor; tampoco una madre no viuda. -/
example : tutor { padre := some elPadre, madre := some laMadre, porLasCortes := some elAbuelo } =
    some elAbuelo := by decide

/-- El testamento del Rey difunto no basta por sí solo: si el nombrado no es mayor de edad y español
de nacimiento, el llamamiento pasa al siguiente ([CE 60.1]). -/
theorem el_testamento_no_basta :
    tutor { testamentario := some { nombre := "tutor menor", sexo := .varon, edad := 15 },
            porLasCortes := some elAbuelo } = some elAbuelo := by decide

/-- [CE 60.1] Parentesco del tutor con el Rey, a efectos de acumular Regencia y tutela. -/
inductive Parentesco where
  | padre
  | madre
  | ascendienteDirecto
  | hermano
  | tio
  | otro
  deriving Repr, DecidableEq

/-- [CE 60.1] Los cargos de Regente y de tutor no pueden acumularse sino en el padre, la madre o los
ascendientes directos del Rey. -/
def PuedeAcumularRegenciaYTutela : Parentesco → Prop
  | .padre => True
  | .madre => True
  | .ascendienteDirecto => True
  | _ => False

instance : DecidablePred PuedeAcumularRegenciaYTutela := fun p => by
  cases p <;> simp only [PuedeAcumularRegenciaYTutela] <;> infer_instance

example : PuedeAcumularRegenciaYTutela .padre := by decide
example : PuedeAcumularRegenciaYTutela .ascendienteDirecto := by decide
example : ¬ PuedeAcumularRegenciaYTutela .hermano := by decide
example : ¬ PuedeAcumularRegenciaYTutela .tio := by decide

/-- [CE 60.1] Lo que las Cortes Generales pueden acordar al nombrar tutor: nombrar a quien no es
Regente o, si lo es, a quien es padre, madre o ascendiente directo del Rey. -/
def NombramientoPorLasCortesValido (esRegente : Bool) (parentesco : Parentesco) : Prop :=
  esRegente = false ∨ PuedeAcumularRegenciaYTutela parentesco

instance (esRegente : Bool) (parentesco : Parentesco) :
    Decidable (NombramientoPorLasCortesValido esRegente parentesco) :=
  inferInstanceAs (Decidable (_ ∨ _))

example : NombramientoPorLasCortesValido true .ascendienteDirecto := by decide
example : NombramientoPorLasCortesValido false .tio := by decide
example : ¬ NombramientoPorLasCortesValido true .tio := by decide
example : ¬ NombramientoPorLasCortesValido true .hermano := by decide

/-- Las Cortes Generales no pueden hacer tutor a un Regente que no sea padre, madre o ascendiente
directo del Rey ([CE 60.1]). -/
theorem las_cortes_no_pueden_acumular_en_el_tio :
    ¬ NombramientoPorLasCortesValido true .tio := by decide

/-- [CE 60.2] El ejercicio de la tutela es incompatible con todo cargo o representación política. -/
def TutelaSinCargoPolitico (p : Persona) : Prop := p.cargoPolitico = false

instance (p : Persona) : Decidable (TutelaSinCargoPolitico p) :=
  inferInstanceAs (Decidable (_ = false))

example : TutelaSinCargoPolitico elAbuelo := by decide
example :
    ¬ TutelaSinCargoPolitico { nombre := "ministra", sexo := .mujer, edad := 50,
                               cargoPolitico := true } := by
  decide

/-- Quien ejerce un cargo o representación política no puede ser tutor del Rey ([CE 60.2]). -/
theorem un_cargo_politico_no_es_tutor (p : Persona) (h : p.cargoPolitico = true) :
    ¬ TutelaSinCargoPolitico p := by
  unfold TutelaSinCargoPolitico
  rw [h]
  intro h2
  cases h2

/-! ## Artículo 61. El juramento -/

/-- [CE 61.1] [CE 61.2] Contenido del juramento. -/
structure Juramento where
  /-- Desempeñar fielmente sus funciones. -/
  desempenarFielmente : Bool
  /-- Guardar y hacer guardar la Constitución y las leyes. -/
  guardarLaConstitucionYLasLeyes : Bool
  /-- Respetar los derechos de los ciudadanos. -/
  respetarDerechosDeLosCiudadanos : Bool
  /-- Respetar los derechos de las Comunidades Autónomas. -/
  respetarDerechosDeLasComunidades : Bool
  /-- Juramento de fidelidad al Rey, que añaden el Príncipe heredero y el Regente ([CE 61.2]). -/
  fidelidadAlRey : Bool := false
  deriving Repr, DecidableEq

/-- [CE 61.1] El Rey, al ser proclamado ante las Cortes Generales, presta juramento de desempeñar
fielmente sus funciones, guardar y hacer guardar la Constitución y las leyes y respetar los
derechos de los ciudadanos y de las Comunidades Autónomas. -/
def JuramentoDelRey (j : Juramento) : Prop :=
  j.desempenarFielmente = true ∧ j.guardarLaConstitucionYLasLeyes = true ∧
    j.respetarDerechosDeLosCiudadanos = true ∧ j.respetarDerechosDeLasComunidades = true

/-- [CE 61.2] El Príncipe heredero, al alcanzar la mayoría de edad, y el Regente o Regentes, al
hacerse cargo de sus funciones, prestan el mismo juramento y además el de fidelidad al Rey. -/
def JuramentoDelPrincipeODelRegente (j : Juramento) : Prop :=
  JuramentoDelRey j ∧ j.fidelidadAlRey = true

instance (j : Juramento) : Decidable (JuramentoDelRey j) :=
  inferInstanceAs (Decidable (_ ∧ _))

instance (j : Juramento) : Decidable (JuramentoDelPrincipeODelRegente j) :=
  inferInstanceAs (Decidable (_ ∧ _))

def juramentoCompleto : Juramento :=
  { desempenarFielmente := true, guardarLaConstitucionYLasLeyes := true,
    respetarDerechosDeLosCiudadanos := true, respetarDerechosDeLasComunidades := true }

example : JuramentoDelRey juramentoCompleto := by decide
example :
    ¬ JuramentoDelRey { juramentoCompleto with respetarDerechosDeLasComunidades := false } := by
  decide
example : JuramentoDelPrincipeODelRegente { juramentoCompleto with fidelidadAlRey := true } := by
  decide
example : ¬ JuramentoDelPrincipeODelRegente juramentoCompleto := by decide

/-- El juramento del Rey no incluye la fidelidad al Rey: eso lo añade el art. 61.2 para el Príncipe
y el Regente. -/
theorem la_fidelidad_al_rey_solo_la_juran_principe_y_regente :
    JuramentoDelRey juramentoCompleto ∧ ¬ JuramentoDelPrincipeODelRegente juramentoCompleto := by
  decide

/-- [CE 61.1] [CE 61.2] Quién jura. -/
inductive QuienJura where
  | rey
  | principeHeredero
  | regente
  deriving Repr, DecidableEq

/-- [CE 61.1] [CE 61.2] Momento del juramento: el Rey al ser proclamado ante las Cortes Generales;
el Príncipe heredero al alcanzar la mayoría de edad; el Regente o Regentes al hacerse cargo de sus
funciones. -/
def MomentoDelJuramento : QuienJura → Nat → Bool → Prop
  | .rey, _, anteLasCortes => anteLasCortes = true
  | .principeHeredero, edad, _ => EsMayorDeEdad edad
  | .regente, _, _ => True

instance (q : QuienJura) (edad : Nat) (anteLasCortes : Bool) :
    Decidable (MomentoDelJuramento q edad anteLasCortes) := by
  cases q <;> dsimp [MomentoDelJuramento] <;> infer_instance

example : MomentoDelJuramento .rey 40 true := by decide
example : ¬ MomentoDelJuramento .rey 40 false := by decide
example : MomentoDelJuramento .principeHeredero 18 true := by decide
example : ¬ MomentoDelJuramento .principeHeredero 17 true := by decide
example : MomentoDelJuramento .regente 30 false := by decide

/-- El Príncipe heredero no jura antes de la mayoría de edad ([CE 61.2]). -/
theorem el_principe_no_jura_antes_de_la_mayoria (edad : Nat) (h : ¬ EsMayorDeEdad edad) :
    ¬ MomentoDelJuramento .principeHeredero edad true := h

/-- El Rey jura ante las Cortes Generales ([CE 61.1]). -/
theorem el_rey_jura_ante_las_cortes : ¬ MomentoDelJuramento .rey 40 false := by decide

/-! ## Artículo 62. Las funciones del Rey -/

/-- [CE 62] Condición previa que el texto exige para ejercer algunas funciones del Rey. -/
inductive Requisito where
  /-- Ninguna condición previa distinta del refrendo. -/
  | ninguno
  /-- A propuesta del Presidente del Gobierno (letra e). -/
  | propuestaDelPresidente
  /-- A petición del Presidente del Gobierno (letra g). -/
  | peticionDelPresidente
  /-- Con arreglo a las leyes (letras f e i). -/
  | conArregloALaLey
  deriving Repr, DecidableEq

/-- [CE 62] Lo que el precepto añade a cada función: nombrar y separar a los miembros del Gobierno,
a propuesta de su Presidente (letra e); presidir el Consejo de Ministros, a petición del Presidente
del Gobierno (letra g); expedir decretos, conferir empleos, conceder honores y ejercer el derecho
de gracia, con arreglo a las leyes (letras f e i). -/
def RequisitoDe : FuncionDelRey → Requisito
  | .nombrarMinistros | .separarMinistros => .propuestaDelPresidente
  | .presidirConsejoDeMinistros => .peticionDelPresidente
  | .expedirDecretos | .conferirEmpleos | .concederHonores | .derechoDeGracia => .conArregloALaLey
  | _ => .ninguno

/-- [CE 62] Ejercicio de una función del Rey, con lo que se ha cumplido y si el acto es general. -/
structure Ejercicio where
  funcion : FuncionDelRey
  /-- ¿Se ha cumplido la condición que el texto pide para esa función? -/
  requisitoCumplido : Bool
  /-- El indulto es general y no referido a personas concretas. -/
  indultoGeneral : Bool := false
  deriving Repr, DecidableEq

/-- [CE 62] El ejercicio es conforme si se cumple el requisito del precepto y si no se indulta con
carácter general: el derecho de gracia no puede autorizar indultos generales. -/
def EjercicioConforme (e : Ejercicio) : Prop :=
  e.requisitoCumplido = true ∧ ¬ (e.funcion = .derechoDeGracia ∧ e.indultoGeneral = true)

instance (e : Ejercicio) : Decidable (EjercicioConforme e) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : EjercicioConforme ⟨.nombrarMinistros, true, false⟩ := by decide
example : ¬ EjercicioConforme ⟨.nombrarMinistros, false, false⟩ := by decide
example : EjercicioConforme ⟨.derechoDeGracia, true, false⟩ := by decide
example : ¬ EjercicioConforme ⟨.derechoDeGracia, true, true⟩ := by decide

/-- El Rey no puede autorizar indultos generales: el derecho de gracia se ejerce con arreglo a la
ley ([CE 62]). -/
theorem no_hay_indultos_generales : ¬ EjercicioConforme ⟨.derechoDeGracia, true, true⟩ := by decide

/-- Nombrar a los miembros del Gobierno exige propuesta de su Presidente ([CE 62]). -/
theorem los_ministros_los_nombra_el_rey_a_propuesta_del_presidente :
    RequisitoDe .nombrarMinistros = .propuestaDelPresidente := rfl

/-- Presidir el Consejo de Ministros exige petición del Presidente del Gobierno ([CE 62]). -/
theorem presidir_el_consejo_exige_peticion_del_presidente :
    RequisitoDe .presidirConsejoDeMinistros = .peticionDelPresidente := rfl

/-- Expedir decretos exige que haya acuerdo del Consejo de Ministros y ley que lo ampare
([CE 62]). -/
theorem expedir_decretos_exige_ley : RequisitoDe .expedirDecretos = .conArregloALaLey := rfl

/-! ## Artículo 63. Relaciones internacionales y guerra -/

/-- [CE 63.1] La acreditación de los embajadores y demás representantes diplomáticos corresponde al
Rey, y los representantes extranjeros en España están acreditados ante él. -/
def AcreditaRepresentantesDiplomaticos (o : Organo) : Prop := o = .rey

instance (o : Organo) : Decidable (AcreditaRepresentantesDiplomaticos o) :=
  inferInstanceAs (Decidable (_ = _))

example : AcreditaRepresentantesDiplomaticos .rey := by decide
example : ¬ AcreditaRepresentantesDiplomaticos .gobierno := by decide
example : ¬ AcreditaRepresentantesDiplomaticos .presidenteGobierno := by decide

/-- Los embajadores los acredita el Rey, no el Gobierno ([CE 63.1]). -/
theorem los_embajadores_los_acredita_el_rey :
    AcreditaRepresentantesDiplomaticos .rey ∧ ¬ AcreditaRepresentantesDiplomaticos .gobierno := by
  decide

/-- [CE 63.2] Tratado, con los datos que exige el consentimiento del Estado. -/
structure Tratado where
  /-- ¿Es de los que exigen autorización previa de las Cortes Generales? (`-- ENLACE: CE art. 94.1
  (TituloIII.Tratados)`). -/
  exigeAutorizacionDeLasCortes : Bool
  /-- ¿Han autorizado las Cortes Generales? -/
  autorizadoPorLasCortes : Bool := false
  deriving Repr, DecidableEq

/-- [CE 63.2] Al Rey corresponde manifestar el consentimiento del Estado para obligarse
internacionalmente por medio de tratados, de conformidad con la Constitución y las leyes: si el
tratado es de los que exigen autorización de las Cortes Generales, sin ella no hay consentimiento
constitucionalmente válido. -/
def ConsentimientoConforme (t : Tratado) : Prop :=
  t.exigeAutorizacionDeLasCortes = false ∨ t.autorizadoPorLasCortes = true

instance (t : Tratado) : Decidable (ConsentimientoConforme t) :=
  inferInstanceAs (Decidable (_ ∨ _))

example : ConsentimientoConforme ⟨true, true⟩ := by decide
example : ¬ ConsentimientoConforme ⟨true, false⟩ := by decide
example : ConsentimientoConforme ⟨false, false⟩ := by decide

/-- El Rey no puede obligar al Estado por un tratado que exige autorización de las Cortes Generales
si no la tiene ([CE 63.2]). -/
theorem sin_autorizacion_no_hay_consentimiento :
    ¬ ConsentimientoConforme ⟨true, false⟩ := by decide

/-- [CE 63.3] Declarar la guerra y hacer la paz corresponde al Rey previa autorización de las Cortes
Generales. -/
def PuedeDeclararLaGuerra (autorizadoPorLasCortes : Bool) : Prop :=
  autorizadoPorLasCortes = true

instance (autorizadoPorLasCortes : Bool) : Decidable (PuedeDeclararLaGuerra autorizadoPorLasCortes) :=
  inferInstanceAs (Decidable (_ = true))

example : PuedeDeclararLaGuerra true := by decide
example : ¬ PuedeDeclararLaGuerra false := by decide

/-- La guerra no se declara sin autorización previa de las Cortes Generales ([CE 63.3]). -/
theorem la_guerra_exige_autorizacion_de_las_cortes : ¬ PuedeDeclararLaGuerra false := by decide

/-! ## Artículo 64. El refrendo -/

/-- [CE 64.1] Quién refrenda los actos del Rey. -/
inductive Refrendante where
  | presidenteDelGobierno
  | ministroCompetente
  | presidenteDelCongreso
  deriving Repr, DecidableEq

/-- [CE 64.1] [CE 65.2] Refrendante que la Constitución designa para cada acto del Rey: el
Presidente del Gobierno y, en su caso, los Ministros competentes; la propuesta y el nombramiento del
Presidente del Gobierno y la disolución prevista en el art. 99, por el Presidente del Congreso. El
nombramiento y relevo de los miembros de la Casa no se refrenda (art. 56.3, en relación con el
art. 65.2).
Simplificación: se fija el refrendante que el precepto nombra; el «en su caso» de los Ministros
competentes depende de la materia y queda fuera del modelo. -/
def refrendante : FuncionDelRey → Option Refrendante
  | .proponerCandidatoAPresidente => some .presidenteDelCongreso
  | .nombrarPresidente => some .presidenteDelCongreso
  | .disolverCortesArticulo99 => some .presidenteDelCongreso
  | .nombrarYRelevarLaCasa => none
  | _ => some .presidenteDelGobierno

/-- [CE 64.1] ¿Necesita refrendo este acto del Rey? -/
def NecesitaRefrendo (f : FuncionDelRey) : Prop := (refrendante f).isSome = true

instance (f : FuncionDelRey) : Decidable (NecesitaRefrendo f) :=
  inferInstanceAs (Decidable (_ = true))

example : NecesitaRefrendo .sancionarLeyes := by decide
example : NecesitaRefrendo .declararLaGuerra := by decide
example : ¬ NecesitaRefrendo .nombrarYRelevarLaCasa := by decide

/-- Todo acto del Rey se refrenda salvo el nombramiento y relevo de los miembros de su Casa
([CE 64.1], art. 56.3). -/
theorem todo_acto_se_refrenda_salvo_la_casa (f : FuncionDelRey)
    (h : f ≠ .nombrarYRelevarLaCasa) : NecesitaRefrendo f := by
  cases f <;> simp_all [NecesitaRefrendo, refrendante]

/-- [CE 64.1] Un acto del Rey con la firma que lo refrenda. -/
structure Refrendo where
  funcion : FuncionDelRey
  firmante : Refrendante
  deriving Repr, DecidableEq

/-- [CE 64.1] El refrendo es válido cuando firma quien la Constitución designa. Los actos que no
necesitan refrendo son válidos sin él (art. 56.3). -/
def RefrendoValido (r : Refrendo) : Prop :=
  match refrendante r.funcion with
  | some f => r.firmante = f
  | none => True

instance (r : Refrendo) : Decidable (RefrendoValido r) := by
  unfold RefrendoValido
  split <;> infer_instance

example : RefrendoValido ⟨.sancionarLeyes, .presidenteDelGobierno⟩ := by decide
example : ¬ RefrendoValido ⟨.sancionarLeyes, .presidenteDelCongreso⟩ := by decide
example : RefrendoValido ⟨.nombrarPresidente, .presidenteDelCongreso⟩ := by decide
example : ¬ RefrendoValido ⟨.nombrarPresidente, .presidenteDelGobierno⟩ := by decide
example : RefrendoValido ⟨.disolverCortesArticulo99, .presidenteDelCongreso⟩ := by decide
example : RefrendoValido ⟨.nombrarYRelevarLaCasa, .presidenteDelGobierno⟩ := by decide

/-- La propuesta y el nombramiento del Presidente del Gobierno no los refrenda el Presidente del
Gobierno, sino el Presidente del Congreso ([CE 64.1]). -/
theorem el_nombramiento_del_presidente_no_lo_refrenda_el_presidente :
    ¬ RefrendoValido ⟨.nombrarPresidente, .presidenteDelGobierno⟩ := by decide

/-- La disolución del art. 99 la refrenda el Presidente del Congreso; las demás, el del Gobierno
([CE 64.1]). -/
theorem la_disolucion_del_99_la_refrenda_el_presidente_del_congreso :
    refrendante .disolverCortesArticulo99 = some .presidenteDelCongreso ∧
      refrendante .disolverCortes = some .presidenteDelGobierno := by
  decide

/-- [CE 64.2] De los actos del Rey son responsables las personas que los refrendan. -/
def Responsable (r : Refrendo) : Refrendante := r.firmante

/-- [CE 56.3] Un acto del Rey, con su refrendo, es válido si se refrenda en la forma del art. 64.1;
los actos de los arts. 65.2 y 56.3 no se refrendan y son válidos por sí mismos. -/
def ActoValido (r : Refrendo) : Prop := RefrendoValido r

instance (r : Refrendo) : Decidable (ActoValido r) :=
  inferInstanceAs (Decidable (RefrendoValido r))

example : ActoValido ⟨.sancionarLeyes, .presidenteDelGobierno⟩ := by decide
example : ¬ ActoValido ⟨.sancionarLeyes, .presidenteDelCongreso⟩ := by decide
example : ActoValido ⟨.nombrarYRelevarLaCasa, .ministroCompetente⟩ := by decide

/-- [CE 56.3] Sus actos carecen de validez sin el refrendo del art. 64: cuando el refrendo no es
válido, el acto era de los que lo necesitan. -/
theorem sin_refrendo_no_hay_acto (r : Refrendo) (h : ¬ ActoValido r) :
    NecesitaRefrendo r.funcion := by
  unfold ActoValido RefrendoValido NecesitaRefrendo at *
  cases hr : refrendante r.funcion with
  | none => rw [hr] at h; exact absurd trivial h
  | some f => simp

/-- De los actos del Rey responde quien los refrenda, nunca el Rey ([CE 64.2], [CE 56.3]). -/
theorem la_responsabilidad_es_del_refrendante (r : Refrendo) :
    Responsable r = r.firmante ∧ ¬ RespondeElReyPor r.funcion :=
  ⟨rfl, el_rey_no_responde r.funcion⟩

/-! ## Artículo 65. La Familia y la Casa del Rey -/

/-- [CE 65.1] Asignación del Rey, con los datos que fija el precepto. -/
structure Asignacion where
  /-- ¿Se consigna como cantidad global en los Presupuestos del Estado? -/
  globalEnLosPresupuestos : Bool
  /-- ¿La distribución la decide el Rey? -/
  distribucionPorElRey : Bool
  deriving Repr, DecidableEq

/-- [CE 65.1] El Rey recibe de los Presupuestos del Estado una cantidad global para el sostenimiento
de su Familia y Casa, y distribuye libremente la misma: no se consigna partida a partida ni se
somete el reparto a otro órgano. -/
def AsignacionConforme (a : Asignacion) : Prop :=
  a.globalEnLosPresupuestos = true ∧ a.distribucionPorElRey = true

instance (a : Asignacion) : Decidable (AsignacionConforme a) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : AsignacionConforme ⟨true, true⟩ := by decide
example : ¬ AsignacionConforme ⟨false, true⟩ := by decide
example : ¬ AsignacionConforme ⟨true, false⟩ := by decide

/-- La asignación es una cantidad global y la distribuye el Rey: no se reparte por ley ni por
acuerdo de otro órgano ([CE 65.1]). -/
theorem la_asignacion_es_global_y_la_distribuye_el_rey :
    ¬ AsignacionConforme ⟨false, true⟩ ∧ ¬ AsignacionConforme ⟨true, false⟩ := by decide

/-- [CE 65.2] Miembros de la Casa del Rey. -/
inductive MiembroDeLaCasa where
  | civil
  | militar
  deriving Repr, DecidableEq

/-- [CE 65.2] Nombramiento o relevo de un miembro de la Casa del Rey. -/
structure NombramientoDeLaCasa where
  caracter : MiembroDeLaCasa
  /-- ¿Se ha exigido propuesta o aprobación de otro órgano? -/
  conPropuestaDeOtroOrgano : Bool
  deriving Repr, DecidableEq

/-- [CE 65.2] El Rey nombra y releva libremente a los miembros civiles y militares de su Casa: sin
propuesta ni aprobación de otro órgano y sin refrendo (art. 56.3). -/
def NombramientoConforme (n : NombramientoDeLaCasa) : Prop :=
  n.conPropuestaDeOtroOrgano = false ∧ ¬ NecesitaRefrendo .nombrarYRelevarLaCasa

instance (n : NombramientoDeLaCasa) : Decidable (NombramientoConforme n) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : NombramientoConforme ⟨.civil, false⟩ := by decide
example : NombramientoConforme ⟨.militar, false⟩ := by decide
example : ¬ NombramientoConforme ⟨.civil, true⟩ := by decide
example : ¬ NombramientoConforme ⟨.militar, true⟩ := by decide

/-- Nadie propone a los miembros de la Casa del Rey: los nombra y releva él libremente, civiles y
militares por igual ([CE 65.2]). -/
theorem nadie_propone_los_miembros_de_la_casa (n : NombramientoDeLaCasa)
    (h : n.conPropuestaDeOtroOrgano = true) : ¬ NombramientoConforme n := by
  rintro ⟨h1, _⟩
  rw [h] at h1
  cases h1

/-! ## Protección de reforma -/

/-- ¿Exige el procedimiento agravado de reforma? El Título II entero está protegido por el
art. 168.1 (`-- ENLACE: CE art. 168.1 (TituloX)`): reformar la Corona no cabe por el procedimiento
ordinario. -/
def ExigeProcedimientoAgravado (a : Articulo) : Bool := a.enTitulo .ii

example : ExigeProcedimientoAgravado 57 = true := by decide
example : ExigeProcedimientoAgravado 5 = false := by decide

/-- Reformar el orden de sucesión exige el procedimiento agravado del art. 168.1. -/
theorem reformar_la_sucesion_exige_la_agravada : ExigeProcedimientoAgravado 57 = true := by
  decide

/-- Todo el Título II, arts. 56 a 65, está protegido por el procedimiento agravado. -/
theorem todo_el_titulo_ii_esta_protegido :
    [56, 57, 58, 59, 60, 61, 62, 63, 64, 65].all ExigeProcedimientoAgravado = true := by decide

/-! ## Propuestas para el núcleo -/

/-!
* `mayoriaDeEdad` y `EsMayorDeEdad` repiten el art. 12 (TituloI.Capitulo1) y los usan los arts. 59,
  60, 61, 91 y 167: deberían vivir en `Nucleo/`, como se hizo con `Votacion` y `Mayoria`.
* `Persona` y `Sexo` los usarán el Título I (art. 23 y art. 30) y el Título III: son vocabulario
  común, no de la Corona.
* `FuncionDelRey`, `refrendante` y `Refrendo` los necesitan los arts. 62, 63, 64 y 91 (sanción y
  promulgación) y el Título III (art. 91 y art. 96): conviene unificarlos en `Nucleo/`.
* `ExigeProcedimientoAgravado` duplica `TituloX.Protegido`: es el candidato más claro a
  `Nucleo/` o a `CE/Estructura.lean` (que ya tiene `ubicacion` y `enTitulo`).
-/

end LeyEspanola.CE.TituloII
