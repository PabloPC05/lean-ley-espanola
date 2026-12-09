import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.CE.Estructura
import LeyEspanola.Nucleo.Personas
import LeyEspanola.CE.TituloX
import LeyEspanola.CE.TituloIII.Tratados

/-!
# Título II. De la Corona (arts. 56-65)

Se formaliza:
* la Jefatura del Estado ([CE 56.1]), el título del Rey ([CE 56.2]) y el refrendo sin el cual sus
  actos carecen de validez ([CE 56.3]);
* el orden regular de primogenitura y representación como orden lexicográfico sobre la ruta de cada
  descendiente en el árbol de la sucesión, con representación en todos los niveles ([CE 57.1]); la
  dignidad de Príncipe de Asturias ([CE 57.2]); la sucesión por las Cortes Generales extinguidas
  las líneas ([CE 57.3]); la exclusión por matrimonio prohibido, que alcanza a la rama ([CE 57.4]) y
  la reserva de ley orgánica ([CE 57.5]);
* la incapacidad del consorte para asumir funciones constitucionales ([CE 58]);
* la Regencia: por minoría ([CE 59.1]), por inhabilitación ([CE 59.2]), nombrada por las Cortes
  ([CE 59.3]), sus requisitos ([CE 59.4]) y su ejercicio en nombre del Rey ([CE 59.5]);
* el orden de llamamiento a la tutela del Rey menor, la acumulación de Regencia y tutela y la
  incompatibilidad con cargos políticos ([CE 60.1], [CE 60.2]);
* el contenido y el momento del juramento ([CE 61.1], [CE 61.2]);
* las funciones del Rey, con el precepto que atribuye cada una, y los requisitos con que se
  ejercen ([CE 62]);
* las dos convocatorias de referéndum que el Rey hace: la del consultivo del art. 92.2, con propuesta
  del Presidente autorizada por el Congreso, y la del referéndum de ratificación de la reforma
  constitucional ([CE 167.3], [CE 168.3]), que no lleva esa autorización;
* la acreditación de diplomáticos, el consentimiento en tratados y la declaración de guerra y de
  paz ([CE 63.1], [CE 63.2], [CE 63.3]);
* el refrendo: quiénes pueden refrendar cada acto y quién responde de él ([CE 64.1], [CE 64.2]);
* la asignación y la Casa del Rey ([CE 65.1], [CE 65.2]).

No formalizado: ninguno del rango. Lo que no tiene regla en estos artículos (la descripción del Rey
como «símbolo de su unidad y permanencia» del [CE 56.1], la inviolabilidad como inmunidad procesal
del [CE 56.3] y la decisión de las Cortes sobre la sucesión del [CE 57.3]) queda explicado en el
docstring de la declaración correspondiente.

Simplificaciones:
* El refrendo se modela con los refrendantes que el precepto admite para cada acto
  (`refrendantesValidos`); cuál de los Ministros es el «competente» del [CE 64.1] depende de la
  materia y queda fuera, así que se admite a cualquiera de ellos.
  Caso: un real decreto de nombramiento de un embajador refrendado por el Ministro de Agricultura: el
  modelo lo da por válido porque cualquier Ministro vale, mientras que el art. 64.1 pide el
  competente.
  Fuente: Sinopsis del art. 64 (https://constitucion.congreso.es/detalle-articulo?numero=64), que
  recoge la fórmula «el Presidente del Gobierno y, en su caso, los Ministros competentes» y no da
  regla alguna para decidir qué Ministro es el competente.
* El tutor del art. 60 y el consorte del art. 58 no son órganos: son personas con los datos que el
  texto les exige, para poder comprobarlos. `FuncionConstitucional` es el catálogo de funciones que
  el modelo distingue para aplicar el art. 58, no una lista cerrada del texto.
  Caso: una tutora con cargo político (una ministra) queda excluida por [CE 60.2]; el modelo lo
  comprueba con los datos de la persona, sin hacer falta un órgano «Tutor».
  Fuente: Sinopsis del art. 60 (https://constitucion.congreso.es/detalle-articulo?numero=60), que
  describe la tutela como figura ad hoc, distinta de la regencia y de las tutelas del Código Civil.
* Los datos `Bool` de las estructuras de entrada (arts. 59.5, 62, 63.2, 64 y 65) son datos del caso:
  el modelo comprueba la conjunción de lo que el precepto exige, sin conectarlos con los módulos que
  regulan esas materias.
  Caso: el modelo da por buena una actuación de la Regente si el dato «actúa en nombre del Rey» viene
  a `true`, sin saber de dónde sale ese dato; si alguien lo rellena mal, el resultado cambia.
  Es una simplificación de modelado que no altera ningún resultado jurídico: lo que el precepto exige
  es precisamente que se dé ese hecho, y quién lo acredita (el refrendo, la propia Mesa) es otra
  cuestión que no está en estos artículos.
  Fuente: Sinopsis del art. 59 (https://constitucion.congreso.es/detalle-articulo?numero=59): la
  regencia se ejerce «por mandato constitucional» y «siempre en nombre del Rey», con carácter
  representativo o vicarial; el art. 59.5 no condiciona esa regla a ningún procedimiento.

Interpretación: la representación del art. 57.1 opera en todos los niveles. Cada descendiente se
sitúa por su ruta en el árbol (la lista de posiciones entre hermanos) y el orden es el lexicográfico
sobre esa ruta: la línea anterior —el prefijo— va antes que sus extensiones, y en el primer punto en
que dos ramas divergen manda la posición entre hermanos, que es el orden varón/mujer y edad que fija
el propio precepto. Quien ha premuerto no hereda, pero su rama ocupa su lugar frente a sus hermanos.
`RutasConformes` comprueba que las posiciones de la ruta respetan ese orden. La regla del prefijo se
apoya en el texto del art. 57.1 y en la Sinopsis, que la lee como que ningún integrante de una línea
posterior es llamado mientras haya descendientes de una línea anterior; la representación en
generaciones de más de dos niveles no la trata la Sinopsis y es una extensión por analogía del propio
precepto.
Caso: el Rey tiene dos hijas; la mayor ha premuerto y deja un hijo varón: el nieto precede a la hija
menor, aunque la hija menor esté viva.
Fuente: texto del art. 57.1 y Sinopsis del art. 57
(https://constitucion.congreso.es/detalle-articulo?numero=57), que describe la prioridad de los nietos
sobre padres, tíos y hermanos del Rey fallecido o que abdica.
-/

namespace LeyEspanola.CE.TituloII

open LeyEspanola

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 59.1: «el padre o la madre del Rey» no fija orden entre ambos, y la misma elección vale
  para el llamamiento de la tutela del art. 60.1.
  Interpretación: `false` = se prefiere al padre (convención del modelo, no lectura del texto) y
  `true` = se prefiere a la madre. El orden en que el precepto menciona «el padre o la madre» es el
  de la enumeración y no fija preferencia: ni la Sinopsis ni la jurisprudencia constitucional
  resuelven cuál de los dos entra, así que el `false` por defecto es una elección del modelo, no
  una consecuencia del texto.
  Caso: el padre y la madre del Rey menor viven y son mayores de edad: quién ejerce la Regencia
  depende del criterio.
  Fuente: Sinopsis del art. 59 (https://constitucion.congreso.es/detalle-articulo?numero=59): la
  regencia se defiere «al padre o la madre del rey» o, en su defecto, «al pariente que le siga en el
  orden sucesorio», y el comentario no establece ninguna preferencia entre los dos, a los que
  menciona conjuntamente y sin orden de prioridad (solo recuerda que la Constitución de 1876 condicionaba
  la regencia de los progenitores a que permanecieran viudos, norma histórica). Cuestión abierta: el
  texto no la zanja y ninguna ley de desarrollo la resuelve, por eso es un criterio. -/
  madreAntesQueElPadre : Bool := false
  /-- Art. 60.1: ¿un tutor testamentario que no reúne los requisitos cuenta como no nombrado?
  Interpretación: `true` = sí, y el llamamiento pasa al padre o a la madre (lectura adoptada por
  defecto); `false` = el testamento sí lo nombró, de modo que no se llama al progenitor y, en su
  defecto, nombran las Cortes Generales.
  Caso: el Rey difunto nombró tutor en su testamento a un tío de 17 años: con `true` pasa al padre o a
  la madre viudos y con `false` nombran las Cortes Generales.
  Fuente: texto del art. 60.1, «si no lo hubiese nombrado», y Sinopsis del art. 60
  (https://constitucion.congreso.es/detalle-articulo?numero=60), que describe los requisitos del tutor
  testamentario pero no qué ocurre si el nombrado no los cumple. -/
  testamentarioInvalidoCuentaComoNoNombrado : Bool := true
  deriving Repr, DecidableEq

/-! ## Datos comunes: edad, sexo y persona

La mayoría de edad y el sexo son los del art. 12 y el art. 57.1, que se declaran con la condición de
nacionalidad en `Nucleo/Personas.lean`: los usan también los arts. 59.4, 60.1 y 61.2 y el Título I. -/

example : EsMayorDeEdad 18 := by decide
example : ¬ EsMayorDeEdad 17 := by decide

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
persona de más edad. -/
def PrefiereEntreHermanos (a b : Persona) : Prop :=
  (a.sexo = .varon ∧ b.sexo = .mujer) ∨ (a.sexo = b.sexo ∧ b.edad < a.edad)

instance (a b : Persona) : Decidable (PrefiereEntreHermanos a b) := by
  unfold PrefiereEntreHermanos
  infer_instance

/-- La misma preferencia, en `Bool`, para poder comprobarla en los datos. -/
def prefiereEntreHermanos (a b : Persona) : Bool := decide (PrefiereEntreHermanos a b)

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

def hijo : Persona := { nombre := "hijo", sexo := .varon, edad := 25 }
def hijaMayor : Persona := { nombre := "hija mayor", sexo := .mujer, edad := 30 }
def hijaMenor : Persona := { nombre := "hija menor", sexo := .mujer, edad := 20 }

/-- Con tres hijos, el varón va antes que sus hermanas y, entre ellas, la mayor antes que la menor:
es el orden que fija el art. 57.1 dentro de un mismo grado. -/
example : (ordenaHermanos [hijaMenor, hijo, hijaMayor]).map (·.nombre) =
    ["hijo", "hija mayor", "hija menor"] := by
  decide

/-- La preferencia no depende de la antigüedad: el varón va antes que su hermana mayor ([CE 57.1]). -/
theorem el_varon_menor_va_antes_que_la_hija_mayor :
    ordenaHermanos [hijaMayor, hijo] = [hijo, hijaMayor] := by decide

/-- [CE 57.1] Un descendiente del Rey, con la ruta que lo sitúa en el árbol de la descendencia: la
lista de posiciones entre hermanos, de la generación más próxima al Rey a la más remota. `[0]` es el
hijo del Rey que encabeza el orden entre sus hermanos; `[0, 1]`, el segundo hijo de ese primero. -/
structure Descendiente where
  persona : Persona
  /-- Ruta desde el Rey, por posiciones entre hermanos. -/
  ruta : List Nat
  /-- ¿Vive? Quien ha premuerto no hereda, pero su rama representa su lugar. -/
  vivo : Bool := true
  /-- ¿Está excluido por el art. 57.4, por sí y por sus descendientes? -/
  excluido : Bool := false
  deriving Repr, DecidableEq

/-- Atajo para escribir los casos: una persona viva en la ruta indicada. -/
def descendiente (nombre : String) (sexo : Sexo) (edad : Nat) (ruta : List Nat) : Descendiente :=
  { persona := { nombre := nombre, sexo := sexo, edad := edad }, ruta := ruta }

/-- Atajo: quien ha premuerto. Su rama sigue llamada por representación. -/
def premuerto (nombre : String) (sexo : Sexo) (edad : Nat) (ruta : List Nat) : Descendiente :=
  { descendiente nombre sexo edad ruta with vivo := false }

/-- Atajo: quien queda excluido por el art. 57.4. -/
def excluidoPorMatrimonio (nombre : String) (sexo : Sexo) (edad : Nat) (ruta : List Nat) :
    Descendiente :=
  { descendiente nombre sexo edad ruta with excluido := true }

/-- ¿Es la ruta `r` un prefijo propio de `s`? Es la relación «ser ascendiente» en el árbol. -/
def esPrefijoPropio : List Nat → List Nat → Bool
  | [], [] => false
  | [], _ :: _ => true
  | _ :: _, [] => false
  | a :: as, b :: bs => a == b && esPrefijoPropio as bs

/-- ¿Son hermanos? Comparten la ruta hasta el último paso, que es la posición entre ellos. -/
def sonHermanos (a b : Descendiente) : Bool := a.ruta.dropLast == b.ruta.dropLast

/-- Posición entre hermanos: el último paso de la ruta. -/
def posicionEntreHermanos : List Nat → Nat
  | [] => 0
  | [a] => a
  | _ :: as => posicionEntreHermanos as

/-- Comparación lexicográfica de rutas: el prefijo propio —la línea anterior— va antes que sus
extensiones, y en el primer punto en que dos ramas divergen manda la posición que la ruta da a cada
hermano. Solo se usa para lo que la ruta representa —líneas y grados—, porque el orden entre hermanos
lo fija el art. 57.1 por el sexo y la edad y no por el número del dato. -/
def rutaMenor : List Nat → List Nat → Bool
  | [], [] => false
  | [], _ :: _ => true
  | _ :: _, [] => false
  | a :: as, b :: bs => if a < b then true else if b < a then false else rutaMenor as bs

/-- La relación de prefijo propio es irreflexiva: una ruta no es prefijo propio de sí misma. -/
theorem esPrefijoPropio_irreflexivo : ∀ r : List Nat, esPrefijoPropio r r = false
  | [] => rfl
  | a :: as => by
    simp only [esPrefijoPropio]
    rw [esPrefijoPropio_irreflexivo as]
    simp

/-- El precepto no da preferencia a nadie sobre sí mismo: nadie es varón frente a sí ni es mayor que
sí. -/
theorem prefiereEntreHermanos_irrefl (p : Persona) : prefiereEntreHermanos p p = false := by
  cases h : p.sexo <;> simp [prefiereEntreHermanos, PrefiereEntreHermanos, h]

/-- [CE 57.1] Orden regular de primogenitura y representación: se prefiere la línea anterior a las
posteriores y, dentro de cada línea, el grado más próximo al más remoto, con representación en todos
los niveles.

Interpretación: entre hermanos el orden lo fija el precepto —el varón a la mujer y, en el mismo sexo,
la persona de más edad a la de menos— y no el número que la ruta traiga en su último paso. La ruta
decide líneas y grados, que es lo que representa; su último paso solo diría la posición entre hermanos,
que el texto da por el sexo y la edad. Así, una hija mayor anotada con la ruta `[0]` y un hijo varón con
la `[1]` no invierten el llamamiento: hereda el varón, como dice el precepto, y `RutasConformes` sigue
delatando que los datos de entrada se contradicen.
Caso: Elena, mujer de 15 años, con ruta `[0]`, y Felipe, varón de 10, con ruta `[1]`: hereda Felipe,
aunque su ruta sea posterior; `RutasConformes` lo declara no conforme.
Fuente: CE 57.1 («en el mismo grado, el varón a la mujer, y en el mismo sexo, la persona de más edad a
la de menos»), `python3 -I scripts/norma.py articulo 57`. -/
def precedeEntre (a b : Descendiente) : Bool :=
  if esPrefijoPropio a.ruta b.ruta then true
  else if sonHermanos a b then prefiereEntreHermanos a.persona b.persona
  else rutaMenor a.ruta b.ruta

/-- [CE 57.1] `a` precede a `b` en el orden regular de primogenitura y representación. -/
def Precede (a b : Descendiente) : Prop := precedeEntre a b = true

instance (a b : Descendiente) : Decidable (Precede a b) :=
  inferInstanceAs (Decidable (precedeEntre a b = true))

/-- Inserta un descendiente en su lugar según el orden del art. 57.1. -/
def inserta (a : Descendiente) : List Descendiente → List Descendiente
  | [] => [a]
  | b :: bs => if Precede a b then a :: b :: bs else b :: inserta a bs

/-- [CE 57.1] El orden de sucesión que resulta de aplicar el orden regular a una lista de
descendientes del Rey. -/
def ordenSucesion : List Descendiente → List Descendiente
  | [] => []
  | a :: as => inserta a (ordenSucesion as)

/-- ¿Está excluido por el art. 57.4 él o alguno de sus ascendientes? La exclusión alcanza «por sí y
sus descendientes»: quien desciende de un excluido queda fuera con él. -/
def ExcluidoEnLaRama (l : List Descendiente) (d : Descendiente) : Bool :=
  d.excluido || l.any (fun e => e.excluido && esPrefijoPropio e.ruta d.ruta)

/-- [CE 57.1] [CE 57.4] Orden de sucesión: los vivos que no están excluidos, en el orden regular. La
lista ha de contener todos los sucesores vivos de la dinastía, porque la exclusión del art. 57.4 se
propaga por sus rutas.

El orden entre hermanos sale del sexo y la edad de cada uno —como manda el precepto—, no del número que
la ruta traiga; la ruta solo fija líneas y grados. Si los datos se contradicen, `heredero` sigue dando
al que el texto llama y `RutasConformes` lo delata.
Caso: Elena, mujer de 15 años, con ruta `[0]`, y Felipe, varón de 10, con ruta `[1]`: el llamado es
Felipe.
Fuente: CE 57.1, `python3 -I scripts/norma.py articulo 57`. -/
def sucesion (l : List Descendiente) : List Descendiente :=
  ordenSucesion (l.filter fun d => d.vivo && !(ExcluidoEnLaRama l d))

/-- El llamado a la Corona: el primero del orden de sucesión. -/
def heredero (l : List Descendiente) : Option Persona := (sucesion l).head?.map (·.persona)

/-- [CE 57.1] Las rutas de la familia respetan el orden del precepto: entre hermanos, la posición en
la ruta coincide con el orden varón/mujer y edad. Es lo que ata los datos de entrada al orden regular
y no a la voluntad de quien escribe el caso. -/
def RutasConformes (l : List Descendiente) : Prop :=
  l.all (fun a => l.all (fun b =>
    !sonHermanos a b || !prefiereEntreHermanos a.persona b.persona ||
      posicionEntreHermanos a.ruta < posicionEntreHermanos b.ruta)) = true

instance (l : List Descendiente) : Decidable (RutasConformes l) :=
  inferInstanceAs (Decidable (_ = true))

/-- Una descendencia de ejemplo: un hijo varón, una hija y el hijo del primero. -/
def descendencia : List Descendiente :=
  [descendiente "hijo mayor" .varon 40 [0],
   descendiente "hija segunda" .mujer 38 [1],
   descendiente "nieto de la primera linea" .varon 10 [0, 0]]

/-- El orden de sucesión de la descendencia de ejemplo: el nieto de la primera línea va antes que la
hija segunda, porque representa a su padre. -/
example :
    (sucesion descendencia).map (·.persona.nombre) =
      ["hijo mayor", "nieto de la primera linea", "hija segunda"] := by
  decide

/-- El llamado a la Corona es el primero del orden: el hijo mayor. -/
example : (heredero descendencia).map (·.nombre) = some "hijo mayor" := by decide

/-- Sin descendientes, no hay llamado. -/
theorem sin_descendientes_no_hay_heredero : heredero [] = none := rfl

/-- El caso central del art. 57.1: el Rey tiene dos hijos, A (el mayor) y B; A tiene a A1 (el mayor)
y A2; A1 tiene a A1a. Han muerto A y A1. La representación opera en todos los niveles: A1a ocupa el
lugar de su padre A1 y, con él, el de su abuelo A, y precede a A2 —hermano menor de su padre— y a B
—hermano de su abuelo—. -/
def casoRepresentacion : List Descendiente :=
  [premuerto "A" .varon 60 [0],
   premuerto "A1" .varon 40 [0, 0],
   descendiente "A1a" .varon 5 [0, 0, 0],
   descendiente "A2" .varon 30 [0, 1],
   descendiente "B" .mujer 55 [1]]

/-- Hereda A1a: el descendiente del premuerto representa su lugar frente a los hermanos de este. -/
example : (heredero casoRepresentacion).map (·.nombre) = some "A1a" := by decide

/-- El orden completo del caso: A1a, A2 y B. -/
example : (sucesion casoRepresentacion).map (·.persona.nombre) = ["A1a", "A2", "B"] := by decide

/-- Las rutas del caso anterior respetan el orden del art. 57.1 entre hermanos. -/
example : RutasConformes casoRepresentacion := by decide

/-- La representación aplica en cada nivel el criterio del mismo grado: A (varón) tiene a A2 (varón)
y a A1 (mujer, la mayor), y cada uno un hijo. Han muerto A, A1 y A2. Entre A1 y A2 el precepto
prefiere al varón, así que la rama de A2 va antes y hereda A2a, no A1a, aunque A1a sea varón. -/
def casoVarones : List Descendiente :=
  [premuerto "A" .varon 60 [0],
   premuerto "A2" .varon 35 [0, 0],
   descendiente "A2a" .mujer 5 [0, 0, 0],
   premuerto "A1" .mujer 40 [0, 1],
   descendiente "A1a" .varon 5 [0, 1, 0]]

/-- Hereda A2a: el sexo de su padre decide la rama, no el sexo del propio nieto. -/
example : (heredero casoVarones).map (·.nombre) = some "A2a" := by decide

example : RutasConformes casoVarones := by decide

/-- La representación opera ya en el primer nivel: muerto A, su hijo A1 ocupa su lugar y hereda antes
que B, hermano menor de A, aunque B sea de grado más próximo al Rey ([CE 57.1]). -/
example :
    (heredero [premuerto "A" .varon 60 [0], descendiente "A1" .varon 30 [0, 0],
               descendiente "B" .mujer 55 [1]]).map (·.nombre) = some "A1" := by
  decide

/-- La línea anterior se prefiere a las posteriores dentro de la misma rama: el hijo vivo hereda
antes que su propio hijo, que es grado más remoto ([CE 57.1]). -/
example :
    (heredero [descendiente "A" .varon 60 [0], descendiente "A1" .varon 30 [0, 0]]).map
        (·.nombre) = some "A" := by
  decide

/-- [CE 57.4] La exclusión alcanza a los descendientes: si A queda excluido, A1 no hereda aunque no
esté marcado, y el llamamiento pasa a B. -/
def casoExclusion : List Descendiente :=
  [excluidoPorMatrimonio "A" .varon 60 [0],
   descendiente "A1" .varon 35 [0, 0],
   descendiente "B" .mujer 55 [1]]

example : (heredero casoExclusion).map (·.nombre) = some "B" := by decide

/-- Con las posiciones trocadas el caso no es conforme al art. 57.1: la hija mayor no puede ocupar la
posición 0 teniendo un hermano varón. -/
example :
    ¬ RutasConformes [descendiente "hija" .mujer 30 [0], descendiente "hijo" .varon 20 [1]] := by
  decide

/-- [CE 57.1] Aunque las rutas se contradigan, el llamamiento lo decide el precepto: el varón va antes
que la mujer en el mismo grado, así que hereda Felipe y no su hermana mayor. Es el caso del informe
adversarial. -/
def descendenciaConRutasTrocadas : List Descendiente :=
  [descendiente "Elena" .mujer 15 [0], descendiente "Felipe" .varon 10 [1]]

example : (heredero descendenciaConRutasTrocadas).map (·.nombre) = some "Felipe" := by decide

/-- Y `RutasConformes` sigue delatando que los datos de entrada se contradicen: el modelo no oculta la
incoherencia, solo deja de heredar por ella ([CE 57.1]). -/
example : ¬ RutasConformes descendenciaConRutasTrocadas := by decide

/-- [CE 57.1] En el mismo sexo manda la edad y no la ruta: de dos hermanas, hereda la mayor aunque su
ruta sea la posterior. -/
def hermanasConRutasTrocadas : List Descendiente :=
  [descendiente "Ana" .mujer 20 [1], descendiente "Beatriz" .mujer 25 [0]]

example : (heredero hermanasConRutasTrocadas).map (·.nombre) = some "Beatriz" := by decide

/-- [CE 57.1] El sexo y la edad solo ordenan entre hermanos: la línea anterior sigue prefiriéndose, y el
nieto de la primera línea hereda antes que la hermana del hijo mayor. -/
example : (heredero descendencia).map (·.nombre) = some "hijo mayor" := by decide

/-- Un descendiente único y vivo es el llamado ([CE 57.1]). -/
theorem el_hijo_unico_hereda (d : Descendiente) (hv : d.vivo = true) (he : d.excluido = false) :
    heredero [d] = some d.persona := by
  simp [heredero, sucesion, ordenSucesion, inserta, ExcluidoEnLaRama, hv, he]

/-- [CE 57.4] La exclusión de un ascendiente deja fuera a toda su rama, aunque el descendiente no esté
marcado. -/
theorem la_exclusion_deja_la_rama_fuera (a a1 : Descendiente) (ha : a.excluido = true)
    (hruta : esPrefijoPropio a.ruta a1.ruta = true) : sucesion [a, a1] = [] := by
  simp [sucesion, ordenSucesion, ExcluidoEnLaRama, ha, hruta]

/-- Un prefijo propio va antes que sus extensiones en el orden lexicográfico de rutas. -/
theorem prefijo_es_menor : ∀ (r s : List Nat), esPrefijoPropio r s = true → rutaMenor r s = true
  | [], [], h => by simp [esPrefijoPropio] at h
  | [], _ :: _, _ => by simp [rutaMenor]
  | _ :: _, [], h => by simp [esPrefijoPropio] at h
  | a :: as, b :: bs, h => by
    simp only [esPrefijoPropio, Bool.and_eq_true, beq_iff_eq] at h
    obtain ⟨rfl, hrec⟩ := h
    have hecuacion : rutaMenor (a :: as) (a :: bs) = rutaMenor as bs := by simp [rutaMenor]
    rw [hecuacion]
    exact prefijo_es_menor as bs hrec

/-- El ascendiente precede a su descendiente: es la representación del art. 57.1, que hace que la
rama de quien habría precedido herede en su lugar. -/
theorem el_ancestro_precede_a_su_descendiente (a d : Descendiente)
    (h : esPrefijoPropio a.ruta d.ruta = true) : Precede a d := by
  simp [Precede, precedeEntre, h]

/-- Ninguna ruta es menor que sí misma. -/
theorem rutaMenor_irrefl : ∀ r : List Nat, rutaMenor r r = false
  | [] => rfl
  | a :: as => by
    have hecuacion : rutaMenor (a :: as) (a :: as) = rutaMenor as as := by simp [rutaMenor]
    rw [hecuacion]
    exact rutaMenor_irrefl as

/-- Nadie se precede a sí mismo: el orden del art. 57.1 es irreflexivo. Quien es hermano de sí mismo lo
es con sus mismos datos, y el precepto no le da preferencia sobre sí: ni es varón frente a mujer ni es
mayor que sí. -/
theorem nadie_se_precede_a_si_mismo (d : Descendiente) : ¬ Precede d d := by
  simp [Precede, precedeEntre, esPrefijoPropio_irreflexivo d.ruta, sonHermanos,
    prefiereEntreHermanos_irrefl d.persona]

/-- [CE 57.2] El Príncipe heredero, desde su nacimiento o desde el llamamiento, tiene la dignidad de
Príncipe de Asturias: la tiene el primero del orden de sucesión. -/
def TieneDignidadDePrincipe (l : List Descendiente) (p : Persona) : Prop := heredero l = some p

instance (l : List Descendiente) (p : Persona) : Decidable (TieneDignidadDePrincipe l p) :=
  inferInstanceAs (Decidable (_ = _))

example : TieneDignidadDePrincipe descendencia (descendiente "hijo mayor" .varon 40 [0]).persona := by
  decide
example : ¬ TieneDignidadDePrincipe descendencia (descendiente "hija segunda" .mujer 38 [1]).persona :=
  by decide

/-- La dignidad de Príncipe de Asturias es de uno solo: no la tienen dos personas a la vez
([CE 57.2]). -/
theorem la_dignidad_es_de_uno_solo (l : List Descendiente) (a b : Persona)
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
se pasa a las Cortes, porque el contenido de esa decisión no es una regla comprobable.
Interpretación: el art. 57.1 llama a todos los sucesores de Juan Carlos I, no solo a los
descendientes del Rey reinante, así que `l` ha de contener todos los sucesores vivos de la dinastía;
extinguida esa lista, deciden las Cortes.
Caso: el Rey reinante no tiene descendientes pero sí un hermano vivo: no deciden las Cortes, hereda el
hermano; solo si no queda ningún sucesor de Juan Carlos I pasan a decidir las Cortes.
Fuente: Sinopsis del art. 57 (https://constitucion.congreso.es/detalle-articulo?numero=57), que
señala que los llamamientos del art. 57.1 no vienen limitados y que por eso el apartado 3 es de muy
improbable activación, y texto del art. 57.1. -/
def via (l : List Descendiente) : Via :=
  if sucesion l = [] then .cortesGenerales else .ordenRegular

example : via [] = .cortesGenerales := by decide
example : via descendencia = .ordenRegular := by decide
example : via [{ descendiente "unico" .varon 20 [0] with excluido := true }] = .cortesGenerales := by
  decide

/-- Sin líneas llamadas en Derecho, la sucesión la proveen las Cortes Generales ([CE 57.3]). -/
theorem sin_lineas_deciden_las_cortes : via [] = .cortesGenerales := by decide

/-- Mientras haya un llamado, no deciden las Cortes ([CE 57.3]). -/
theorem con_lineas_no_deciden_las_cortes (l : List Descendiente) (h : sucesion l ≠ []) :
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
del Rey y de las Cortes Generales queda excluido por sí y por sus descendientes.
Interpretación: el texto exige la prohibición de ambos («del Rey y de las Cortes Generales»). La
exclusión de los descendientes la aplica `ExcluidoEnLaRama`, no este predicado.
Caso: el Rey prohíbe un matrimonio y las Cortes no: el heredero que se casa no queda excluido.
Fuente: Sinopsis del art. 57 (https://constitucion.congreso.es/detalle-articulo?numero=57), que exige
el concurso de ambas voluntades. -/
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

/-- Ni las abdicaciones ni las renuncias ni las dudas se resuelven por ley ordinaria ni por
reglamento ([CE 57.5]). -/
theorem nada_de_la_sucesion_por_ley_ordinaria (c : CuestionSucesoria) :
    NormaResolutoria c ≠ .leyOrdinaria ∧ NormaResolutoria c ≠ .reglamento := by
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

/-- [CE 56.1] [CE 62] [CE 63] [CE 65] Funciones que el Rey ejerce. Además de las que enumeran los
arts. 62, 63 y 65, el texto atribuye al Rey nombramientos, disoluciones y convocatorias de referéndum
en los arts. 92.2, 99.5, 115, 122.3, 123.2, 124.4, 159.1, 160, 167.3 y 168.3, y también se
registran. -/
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
  /-- [CE 115.1] Decretar la disolución anticipada de las Cámaras, a propuesta del Presidente del
  Gobierno. -/
  | disolverCortesAnticipadamente
  /-- [CE 167.3] [CE 168.3] Convocar el referéndum de ratificación de una reforma constitucional ya
  aprobada por las Cortes Generales. Es un referéndum distinto del consultivo del art. 92.2: no lleva
  la propuesta previa autorizada por el Congreso, sino el acuerdo del Consejo de Ministros a propuesta
  del Presidente del Gobierno. -/
  | convocarReferendumDeRatificacion
  /-- [CE 122.3] Nombrar a los veinte vocales del Consejo General del Poder Judicial. -/
  | nombrarVocalesDelConsejoGeneralDelPoderJudicial
  /-- [CE 123.2] Nombrar al Presidente del Tribunal Supremo. -/
  | nombrarPresidenteDelTribunalSupremo
  /-- [CE 124.4] Nombrar al Fiscal General del Estado. -/
  | nombrarFiscalGeneralDelEstado
  /-- [CE 159.1] Nombrar a los doce miembros del Tribunal Constitucional. -/
  | nombrarMagistradosDelTribunalConstitucional
  /-- [CE 160] Nombrar al Presidente del Tribunal Constitucional. -/
  | nombrarPresidenteDelTribunalConstitucional
  deriving Repr, DecidableEq

/-- [CE 56.1] Precepto que atribuye expresamente cada función del Rey: el art. 62 para las que
enumera su lista, el art. 63 para las relaciones internacionales y la guerra, el art. 65 para la Casa
y la asignación y, además, los preceptos que atribuyen al Rey un nombramiento, una disolución o una
convocatoria de referéndum fuera de esos artículos: el 92.2 (convocatoria del referéndum consultivo),
el 99 (propuesta y nombramiento del Presidente del Gobierno y disolución del apartado 5), el 115
(disolución anticipada), el 122.3 (vocales del Consejo General del Poder Judicial), el 123.2
(Presidente del Tribunal Supremo), el 124.4 (Fiscal General del Estado), el 159.1 (miembros del
Tribunal Constitucional), el 160 (Presidente del Tribunal Constitucional) y el 167.3 (referéndum de
ratificación de la reforma constitucional). El art. 56.1 dice que el Rey ejerce «las funciones que le
atribuyen expresamente la Constitución y las leyes»: esta es la tabla que lo comprueba. El art. 117.2
no atribuye ninguna función al Rey —trata de la inamovilidad de los jueces— y por eso no aparece.
Simplificación: quedan fuera las funciones que el texto remite a «las leyes», que no se pueden
enumerar aquí, y el nombramiento de los demás miembros del Gobierno del art. 100, que el art. 62.e ya
recoge.
Caso: el Rey nombra al Presidente del Tribunal Supremo (123.2) y declara la guerra (63.3): el modelo
registra las dos funciones y cita el precepto que atribuye cada una.
Fuente: texto de la Constitución, arts. 62, 63, 65, 92.2, 99, 115, 122.3, 123.2, 124.4, 159.1, 160,
167.3 y 168.3; Sinopsis del art. 56
(https://constitucion.congreso.es/detalle-articulo?numero=56), que cita como atribuciones expresas los
arts. 62 y 63, y además el 65, el 57, el 61.1 y el 64. -/
def preceptoQueLaAtribuye : FuncionDelRey → Precepto
  | .convocarReferendum => { articulo := 92, apartado := some 2 }
  | .disolverCortesArticulo99 => { articulo := 99, apartado := some 5 }
  | .disolverCortesAnticipadamente => { articulo := 115, apartado := some 1 }
  | .convocarReferendumDeRatificacion => { articulo := 167, apartado := some 3 }
  | .nombrarVocalesDelConsejoGeneralDelPoderJudicial => { articulo := 122, apartado := some 3 }
  | .nombrarPresidenteDelTribunalSupremo => { articulo := 123, apartado := some 2 }
  | .nombrarFiscalGeneralDelEstado => { articulo := 124, apartado := some 4 }
  | .nombrarMagistradosDelTribunalConstitucional => { articulo := 159, apartado := some 1 }
  | .nombrarPresidenteDelTribunalConstitucional => { articulo := 160 }
  | .acreditarEmbajadores | .manifestarConsentimientoEnTratados
  | .declararLaGuerra | .hacerLaPaz => { articulo := 63 }
  | .nombrarYRelevarLaCasa | .distribuirLaAsignacion => { articulo := 65 }
  | _ => { articulo := 62 }

/-- Toda función que el modelo registra está atribuida expresamente por un precepto de la Constitución,
sea uno de los que enumeran las funciones del Rey o el que atribuye el nombramiento, la disolución o la
convocatoria de referéndum de que se trate ([CE 56.1]). -/
theorem toda_funcion_esta_atribuida (f : FuncionDelRey) :
    (preceptoQueLaAtribuye f).articulo ∈ [62, 63, 65, 92, 99, 115, 122, 123, 124, 159, 160, 167] := by
  cases f <;> decide

/-- El referéndum de ratificación de la reforma lo atribuye el art. 167.3 (y el 168.3), no el art. 62
ni el 92.2 ([CE 56.1], [CE 167.3]). -/
theorem el_referendum_de_ratificacion_esta_en_el_167 :
    (preceptoQueLaAtribuye .convocarReferendumDeRatificacion).articulo ≠ 92 := by decide

/-- La sanción y la promulgación de las leyes son funciones del Rey por el art. 62, no por el 56.1:
el 56.1 se remite a lo que otros preceptos le atribuyen ([CE 56.1], art. 62.a). -/
theorem sancionar_esta_atribuida_por_el_62 :
    preceptoQueLaAtribuye .sancionarLeyes = { articulo := 62 } := rfl

/-- Declarar la guerra no está entre las funciones del art. 62: la atribuye el art. 63.3 ([CE 56.1],
[CE 63.3]). -/
theorem declarar_la_guerra_esta_atribuida_por_el_63 :
    preceptoQueLaAtribuye .declararLaGuerra = { articulo := 63 } := rfl

/-- El nombramiento del Presidente del Tribunal Supremo lo atribuye el art. 123.2, que es el precepto
que hay que citar; el art. 117.2 no atribuye ninguna función al Rey ([CE 56.1]). -/
example : preceptoQueLaAtribuye .nombrarPresidenteDelTribunalSupremo =
    { articulo := 123, apartado := some 2 } := by decide

/-- La convocatoria del referéndum la atribuye el art. 92.2, no el art. 62 ([CE 56.1], [CE 92.2]). -/
example : preceptoQueLaAtribuye .convocarReferendum = { articulo := 92, apartado := some 2 } := by
  decide

/-- Las funciones de nombramiento que el texto atribuye fuera de los arts. 62, 63 y 65 se registran con
su precepto: el Fiscal General del Estado por el 124.4 y los miembros del Tribunal Constitucional por
el 159.1 ([CE 56.1]). -/
theorem los_nombramientos_fuera_del_62 (f : FuncionDelRey)
    (h : f = .nombrarFiscalGeneralDelEstado ∨ f = .nombrarMagistradosDelTribunalConstitucional) :
    (preceptoQueLaAtribuye f).articulo ≠ 62 := by
  rcases h with h | h <;> rw [h] <;> decide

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

/-! [CE 56.3] Queda fuera del modelo la inviolabilidad como inmunidad procesal: no tiene regla
comprobable más allá de la responsabilidad, que el art. 64.2 pone en quien refrenda, y del refrendo
sin el cual los actos carecen de validez, que formaliza `ActoValido`. -/

/-! ## Artículo 58. La Reina consorte y el consorte de la Reina -/

/-- [CE 58] Funciones constitucionales del catálogo del modelo. -/
inductive FuncionConstitucional where
  | jefaturaDelEstado
  | refrendo
  | sancionDeLeyes
  | regencia
  deriving Repr, DecidableEq

/-- [CE 58] La Reina consorte o el consorte de la Reina no podrán asumir funciones constitucionales,
salvo lo dispuesto para la Regencia: la Regencia solo la asume cuando el art. 59 le llama. -/
def ConsortePuedeAsumir (f : FuncionConstitucional) (llamadoPorElArt59 : Bool) : Prop :=
  f = .regencia ∧ llamadoPorElArt59 = true

instance (f : FuncionConstitucional) (l : Bool) : Decidable (ConsortePuedeAsumir f l) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ConsortePuedeAsumir .regencia true := by decide
example : ¬ ConsortePuedeAsumir .regencia false := by decide
example : ¬ ConsortePuedeAsumir .jefaturaDelEstado true := by decide
example : ¬ ConsortePuedeAsumir .refrendo true := by decide
example : ¬ ConsortePuedeAsumir .sancionDeLeyes true := by decide

/-- El consorte no puede asumir ninguna función constitucional salvo la Regencia ([CE 58]). -/
theorem el_consorte_solo_puede_ser_regente (f : FuncionConstitucional) (l : Bool)
    (h : ConsortePuedeAsumir f l) : f = .regencia := h.1

/-- La Regencia del consorte no es libre: sin el llamamiento del art. 59 no puede asumirla
([CE 58]). -/
theorem sin_llamamiento_no_hay_regencia_del_consorte (f : FuncionConstitucional) :
    ¬ ConsortePuedeAsumir f false := by
  rintro ⟨_, h⟩
  exact Bool.noConfusion h

/-- El consorte no es Jefe del Estado: la Jefatura del Estado es del Rey ([CE 58], [CE 56.1]). -/
theorem el_consorte_no_es_jefe_del_estado :
    ¬ ConsortePuedeAsumir .jefaturaDelEstado true := by decide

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
def candidatosARegencia (padre madre : Option Persona) (l : List Descendiente)
    (c : Criterios := {}) : List Persona :=
  (if c.madreAntesQueElPadre then madre.toList ++ padre.toList else padre.toList ++ madre.toList) ++
    (sucesion l).map (fun d => d.persona)

/-- ¿Puede ejercer la Regencia? En `Bool`, para poder buscarlo en una lista. -/
def puedeEjercerLaRegencia (p : Persona) : Bool := decide (PuedeEjercerLaRegencia p)

/-- [CE 59.1] [CE 59.4] Entra a ejercer la Regencia el padre o la madre del Rey y, en su defecto, el
pariente mayor de edad más próximo a suceder en la Corona según el orden establecido en la
Constitución; solo pueden ejercerla quienes son españoles y mayores de edad. -/
def regentePorMinoria (padre madre : Option Persona) (l : List Descendiente)
    (c : Criterios := {}) : Option Persona :=
  (candidatosARegencia padre madre l c).find? puedeEjercerLaRegencia

def elPadre : Persona := { nombre := "el padre", sexo := .varon, edad := 45 }
def laMadre : Persona := { nombre := "la madre", sexo := .mujer, edad := 40 }
def elTio : Descendiente := descendiente "el tio" .varon 50 [1]

example : regentePorMinoria (some elPadre) (some laMadre) [elTio] = some elPadre := by decide
example : regentePorMinoria none none [elTio] = some elTio.persona := by decide
/-- Si el padre es menor de edad, no puede ser Regente y entra el pariente siguiente. -/
example :
    regentePorMinoria (some { nombre := "padre menor", sexo := .varon, edad := 17 }) none [elTio] =
      some elTio.persona := by
  decide

/-- El texto no ordena al padre y a la madre: el criterio del módulo decide entre ellos, y el
resultado cambia. -/
example :
    regentePorMinoria (some elPadre) (some laMadre) [elTio] { madreAntesQueElPadre := true } =
      some laMadre := by
  decide

/-- Con el criterio por defecto, el padre entra antes que la madre ([CE 59.1]). -/
theorem con_el_criterio_por_defecto_entra_el_padre :
    regentePorMinoria (some elPadre) (some laMadre) [elTio] = some elPadre := by decide

/-- La elección entre el padre y la madre depende del criterio, no de otra cosa: con el criterio
cambiado entra la madre ([CE 59.1]). -/
theorem el_orden_entre_padre_y_madre_depende_del_criterio :
    regentePorMinoria (some elPadre) (some laMadre) [elTio] { madreAntesQueElPadre := true } =
        some laMadre ∧
      regentePorMinoria (some elPadre) (some laMadre) [elTio] { madreAntesQueElPadre := false } =
        some elPadre := by
  decide

/-- Quien ejerce la Regencia por el art. 59.1 cumple siempre lo que exige el art. 59.4: es español y
mayor de edad. -/
theorem el_regente_cumple_los_requisitos (padre madre : Option Persona) (l : List Descendiente)
    (c : Criterios) (r : Persona) (h : regentePorMinoria padre madre l c = some r) :
    PuedeEjercerLaRegencia r := by
  unfold regentePorMinoria at h
  have hb : puedeEjercerLaRegencia r = true := List.find?_some h
  exact of_decide_eq_true (by simpa [puedeEjercerLaRegencia] using hb)

/-- [CE 59.2] Inhabilitación del Rey: la Regencia solo se abre si las Cortes Generales reconocen la
imposibilidad, y la ejerce el Príncipe heredero si es mayor de edad; si no lo es, se procede como
en el art. 59.1 hasta que la alcance. -/
def regentePorInhabilitacion (reconocidaPorLasCortes : Bool) (heredero : Option Persona)
    (padre madre : Option Persona) (l : List Descendiente) (c : Criterios := {}) : Option Persona :=
  if reconocidaPorLasCortes = false then none
  else
    match heredero with
    | some h => if PuedeEjercerLaRegencia h then some h else regentePorMinoria padre madre l c
    | none => regentePorMinoria padre madre l c

example : regentePorInhabilitacion false (some elPadre) none none [elTio] = none := by decide
example : regentePorInhabilitacion true (some elPadre) none none [elTio] = some elPadre := by
  decide
/-- Si el Príncipe heredero es menor, se procede como en el art. 59.1. -/
example :
    regentePorInhabilitacion true (some { nombre := "heredero menor", sexo := .varon, edad := 12 })
      none none [elTio] = some elTio.persona := by
  decide

/-- Sin reconocimiento de las Cortes Generales no hay Regencia por inhabilitación, por grave que sea
la imposibilidad ([CE 59.2]). -/
theorem sin_las_cortes_no_hay_regencia (h : Option Persona) (padre madre : Option Persona)
    (l : List Descendiente) (c : Criterios) :
    regentePorInhabilitacion false h padre madre l c = none := rfl

/-- [CE 59.3] Número de personas que pueden componer la Regencia nombrada por las Cortes. -/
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

/-- [CE 59.3] [CE 59.4] Regencia nombrada por las Cortes Generales, con lo que el precepto exige. -/
structure RegenciaPorLasCortes where
  /-- ¿Hay persona a quien corresponda la Regencia por el art. 59.1 o el 59.2? -/
  hayPersonaALaQueCorresponde : Bool
  /-- ¿La nombran las Cortes Generales? -/
  nombradaPorLasCortes : Bool
  /-- Las personas a las que las Cortes nombran Regentes ([CE 59.3]). De cada una exige el art. 59.4
  que sea española y mayor de edad, y su número ha de ser uno, tres o cinco ([CE 59.3]). -/
  regentes : List Persona := []
  deriving Repr, DecidableEq

/-- [CE 59.3] Número de personas que componen la Regencia: las que las Cortes han nombrado. No es un
dato aparte, para que no pueda decirse «tres Regentes» sin nombrar a ninguno. -/
def RegenciaPorLasCortes.numeroDeRegentes (r : RegenciaPorLasCortes) : Nat := r.regentes.length

/-- [CE 59.3] [CE 59.4] La Regencia de las Cortes solo procede «si no hubiere ninguna persona a
quien corresponda», la nombran ellas, se compone de una, tres o cinco personas y todas ellas son
españolas y mayores de edad. -/
def RegenciaPorLasCortes.Conforme (r : RegenciaPorLasCortes) : Prop :=
  r.hayPersonaALaQueCorresponde = false ∧ r.nombradaPorLasCortes = true ∧
    NumeroDeRegentesValido r.numeroDeRegentes ∧ ∀ p ∈ r.regentes, PuedeEjercerLaRegencia p

instance (r : RegenciaPorLasCortes) : Decidable r.Conforme := by
  unfold RegenciaPorLasCortes.Conforme
  infer_instance

def regentePrimero : Persona := { nombre := "regente primero", sexo := .varon, edad := 60 }
def regenteSegunda : Persona := { nombre := "regente segunda", sexo := .mujer, edad := 55 }
def regenteTercero : Persona := { nombre := "regente tercero", sexo := .varon, edad := 50 }

/-- Los tres Regentes que nombran las Cortes del art. 59.3: españoles y mayores de edad ([CE 59.4]). -/
def tresRegentes : List Persona := [regentePrimero, regenteSegunda, regenteTercero]

/-- Las Cortes nombran tres Regentes cuando no hay persona a quien corresponda la Regencia. -/
example : RegenciaPorLasCortes.Conforme ⟨false, true, tresRegentes⟩ := by decide

/-- Con una persona a quien corresponde la Regencia no deciden las Cortes, aunque nombren tres. -/
example : ¬ RegenciaPorLasCortes.Conforme ⟨true, true, tresRegentes⟩ := by decide

/-- Dos Regentes no valen: la composición ha de ser una, tres o cinco personas ([CE 59.3]). -/
example : ¬ RegenciaPorLasCortes.Conforme ⟨false, true, [regentePrimero, regenteSegunda]⟩ := by
  decide

/-- Sin Regentes nombrados no hay Regencia de las Cortes: ni una, ni tres, ni cinco ([CE 59.3]). -/
example : ¬ RegenciaPorLasCortes.Conforme ⟨false, true, ([] : List Persona)⟩ := by decide

/-- Un Regente extranjero no vale, aunque sean tres y los nombren las Cortes ([CE 59.4]). -/
example :
    ¬ RegenciaPorLasCortes.Conforme
        ⟨false, true,
          [{ nombre := "regente extranjero", sexo := .varon, edad := 60, espanol := false },
            regenteSegunda, regenteTercero]⟩ := by
  decide

/-- Un Regente menor de edad no vale, aunque sean tres y los nombren las Cortes ([CE 59.4]). -/
example :
    ¬ RegenciaPorLasCortes.Conforme
        ⟨false, true,
          [{ nombre := "regente menor", sexo := .mujer, edad := 17 }, regenteSegunda,
            regenteTercero]⟩ := by
  decide

/-- Mientras haya persona a quien corresponda la Regencia, las Cortes Generales no la nombran
([CE 59.3]). -/
theorem con_persona_llamada_no_deciden_las_cortes (r : RegenciaPorLasCortes)
    (h : r.hayPersonaALaQueCorresponde = true) : ¬ r.Conforme := by
  rintro ⟨h1, _⟩
  rw [h] at h1
  cases h1

/-- Todo Regente nombrado por las Cortes es español y mayor de edad ([CE 59.4]). -/
theorem los_regentes_de_las_cortes_cumplen_los_requisitos (r : RegenciaPorLasCortes)
    (h : r.Conforme) (p : Persona) (hp : p ∈ r.regentes) : PuedeEjercerLaRegencia p :=
  h.2.2.2 p hp

/-- Un Regente extranjero o menor de edad hace disconforme la Regencia de las Cortes, aunque la
nombren ellas y se componga de una, tres o cinco personas ([CE 59.3], [CE 59.4]). -/
theorem un_regente_sin_los_requisitos_hace_disconforme_la_regencia (r : RegenciaPorLasCortes)
    (p : Persona) (hp : p ∈ r.regentes) (h : ¬ PuedeEjercerLaRegencia p) : ¬ r.Conforme := by
  rintro ⟨_, _, _, hTodos⟩
  exact h (hTodos p hp)

/-- [CE 59.5] Acto de la Regencia. -/
structure ActoDeLaRegencia where
  /-- ¿Se ejerce por mandato constitucional? -/
  porMandatoConstitucional : Bool
  /-- ¿Se ejerce en nombre del Rey? -/
  enNombreDelRey : Bool
  deriving Repr, DecidableEq

/-- [CE 59.5] La Regencia se ejerce por mandato constitucional y siempre en nombre del Rey: no es un
poder propio del Regente. -/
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

/-- [CE 60.2] El ejercicio de la tutela es incompatible con todo cargo o representación política. -/
def TutelaSinCargoPolitico (p : Persona) : Prop := p.cargoPolitico = false

instance (p : Persona) : Decidable (TutelaSinCargoPolitico p) :=
  inferInstanceAs (Decidable (_ = false))

example : TutelaSinCargoPolitico { nombre := "el abuelo", sexo := .varon, edad := 70 } := by decide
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

/-- [CE 60.1] [CE 60.2] Una persona llamada a la tutela: quién es, su parentesco con el Rey y si
ejerce además la Regencia. -/
structure CandidatoATutor where
  persona : Persona
  parentesco : Parentesco := .otro
  /-- ¿Es Regente del Rey menor? La acumulación solo cabe en el padre, la madre o los ascendientes
  directos ([CE 60.1]). -/
  esRegente : Bool := false
  deriving Repr, DecidableEq

/-- [CE 60.1] [CE 60.2] Puede ser tutor quien no ejerce cargo ni representación política y, si es
Regente, es padre, madre o ascendiente directo del Rey: la acumulación de cargos no se admite fuera
de esos casos. -/
def CandidatoATutor.Valido (l : CandidatoATutor) : Prop :=
  TutelaSinCargoPolitico l.persona ∧
    (l.esRegente = false ∨ PuedeAcumularRegenciaYTutela l.parentesco)

instance (l : CandidatoATutor) : Decidable l.Valido := inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 60.1] Datos del llamamiento a la tutela del Rey menor. -/
structure Tutela where
  /-- Tutor nombrado en el testamento del Rey difunto. -/
  testamentario : Option CandidatoATutor := none
  padre : Option CandidatoATutor := none
  madre : Option CandidatoATutor := none
  /-- ¿Permanece viudo el padre? -/
  padreViudo : Bool := false
  /-- ¿Permanece viuda la madre? -/
  madreViuda : Bool := false
  /-- Tutor nombrado por las Cortes Generales. -/
  porLasCortes : Option CandidatoATutor := none
  deriving Repr, DecidableEq

/-- [CE 60.1] ¿El testamento ocupa el llamamiento a la tutela, de modo que no se llame al padre ni a la
madre? Con la lectura adoptada solo lo ocupa el tutor testamentario que reúne los requisitos; con la
literal, cualquier nombramiento, aunque el nombrado no valga. -/
def Tutela.testamentoOcupaElLlamamiento (t : Tutela) (c : Criterios := {}) : Bool :=
  match t.testamentario with
  | none => false
  | some l =>
    decide (TutorTestamentarioValido l.persona ∧ l.Valido) ||
      !c.testamentarioInvalidoCuentaComoNoNombrado

/-- [CE 60.1] Candidatos a la tutela, en el orden del precepto: el nombrado en el testamento del
Rey difunto si es mayor de edad y español de nacimiento; si no lo hay, el padre o la madre mientras
permanezcan viudos; y, en su defecto, el nombrado por las Cortes Generales. En todos los casos se
exige lo que piden los arts. 60.1 y 60.2 (`CandidatoATutor.Valido`).
Interpretación: el texto dice «si no lo hubiese nombrado»; el modelo lee que un tutor testamentario
que no reúne los requisitos del precepto no es tutor y el llamamiento pasa al siguiente. La otra
lectura —que el testamento sí lo nombró y el llamamiento va directo a las Cortes— se obtiene con
`Criterios.testamentarioInvalidoCuentaComoNoNombrado`. El orden entre el padre y la madre lo decide
`Criterios.madreAntesQueElPadre`, el mismo criterio del art. 59.1.
Caso: el Rey difunto nombró tutor en su testamento a un tío de 17 años: con la lectura adoptada entra
el padre viudo; con la literal, no se llama al progenitor y nombran las Cortes Generales.
Fuente: texto del art. 60.1 y Sinopsis del art. 60
(https://constitucion.congreso.es/detalle-articulo?numero=60), que enumera los requisitos del tutor
testamentario y su preferencia, pero no resuelve el caso del nombrado que no los cumple. -/
def Tutela.candidatos (t : Tutela) (c : Criterios := {}) : List Persona :=
  let testamento :=
    match t.testamentario with
    | some l => if TutorTestamentarioValido l.persona ∧ l.Valido then [l.persona] else []
    | none => []
  let padre :=
    match t.padre with
    | some l => if t.padreViudo = true ∧ l.Valido then [l.persona] else []
    | none => []
  let madre :=
    match t.madre with
    | some l => if t.madreViuda = true ∧ l.Valido then [l.persona] else []
    | none => []
  let progenitores := if c.madreAntesQueElPadre then madre ++ padre else padre ++ madre
  let cortes :=
    match t.porLasCortes with
    | some l => if l.Valido then [l.persona] else []
    | none => []
  testamento ++ (if t.testamentoOcupaElLlamamiento c then [] else progenitores) ++ cortes

/-- [CE 60.1] Tutor del Rey menor: el primero de los llamados en el orden del precepto. -/
def tutor (t : Tutela) (c : Criterios := {}) : Option Persona := (t.candidatos c).head?

def elAbuelo : CandidatoATutor := { persona := { nombre := "el abuelo", sexo := .varon, edad := 70 } }
def elPadreTutor : CandidatoATutor := { persona := elPadre, parentesco := .padre }
def laMadreTutora : CandidatoATutor := { persona := laMadre, parentesco := .madre }

/-- Un tutor testamentario que ejerce cargo político ([CE 60.2]). -/
def laMinistra : CandidatoATutor :=
  { persona := { nombre := "ministra", sexo := .mujer, edad := 50, cargoPolitico := true } }

/-- Un tutor testamentario que no es mayor de edad ([CE 60.1]). -/
def elTutorMenor : CandidatoATutor :=
  { persona := { nombre := "tutor menor", sexo := .varon, edad := 15 } }

example : tutor { testamentario := some elAbuelo } = some elAbuelo.persona := by decide
example : tutor { padre := some elPadreTutor, padreViudo := true } = some elPadre := by decide
example :
    tutor { madre := some laMadreTutora, madreViuda := true, porLasCortes := some elAbuelo } =
      some laMadre := by
  decide
/-- Un tutor testamentario menor de edad no sirve: entra el padre mientras permanezca viudo. -/
example :
    tutor { testamentario := some elTutorMenor, padre := some elPadreTutor, padreViudo := true } =
      some elPadre := by
  decide
/-- El padre que ha dejado de estar viudo no es tutor; tampoco una madre no viuda. -/
example :
    tutor { padre := some elPadreTutor, madre := some laMadreTutora, porLasCortes := some elAbuelo } =
      some elAbuelo.persona := by
  decide

/-- [CE 60.2] Un tutor con cargo o representación política no puede serlo, ni siquiera si es el
nombrado por el testamento del Rey difunto. -/
theorem un_tutor_con_cargo_politico_no_es_tutor :
    tutor { testamentario := some laMinistra, porLasCortes := some elAbuelo } =
      some elAbuelo.persona := by
  decide

/-- El testamento del Rey difunto no basta por sí solo: si el nombrado no es mayor de edad y español
de nacimiento, el llamamiento pasa al siguiente ([CE 60.1]). -/
theorem el_testamento_no_basta :
    tutor { testamentario := some elTutorMenor, porLasCortes := some elAbuelo } =
      some elAbuelo.persona := by
  decide

/-- Con la lectura literal del «si no lo hubiese nombrado», el testamento ocupa el llamamiento aunque
el nombrado no valga: no se llama al padre o a la madre y nombran las Cortes ([CE 60.1]). -/
theorem el_testamento_invalido_cambia_el_tutor :
    tutor { testamentario := some elTutorMenor, padre := some elPadreTutor, padreViudo := true,
            porLasCortes := some elAbuelo } = some elPadre ∧
      tutor { testamentario := some elTutorMenor, padre := some elPadreTutor, padreViudo := true,
              porLasCortes := some elAbuelo }
          { testamentarioInvalidoCuentaComoNoNombrado := false } =
        some elAbuelo.persona := by
  decide

/-- El criterio del art. 59.1 se aplica también al llamamiento de la tutela: con él, la madre viuda va
antes que el padre viudo ([CE 60.1]). -/
example : tutor { padre := some elPadreTutor, padreViudo := true, madre := some laMadreTutora,
                  madreViuda := true } { madreAntesQueElPadre := true } = some laMadre := by
  decide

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

/-- [CE 60.1] La regla de acumulación no vale solo para el tutor que nombran las Cortes: alcanza a
cualquier tutor que sea a la vez Regente. -/
theorem la_acumulacion_no_cabe_en_el_hermano (l : CandidatoATutor)
    (h : l.esRegente = true) (hp : l.parentesco = .hermano) : ¬ l.Valido := by
  rintro ⟨_, h2⟩
  rcases h2 with h2 | h2
  · rw [h] at h2
    cases h2
  · rw [hp] at h2
    exact absurd h2 (by decide)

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
funciones.

Simplificación: el modelo registra el momento como condición del juramento y no como fecha ni como
solemnidad. Del Regente no comprueba nada, porque «hacerse cargo de sus funciones» depende del
nombramiento del art. 59.3 y no de un dato del juramento; y la comparecencia ante las Cortes solo se
exige al Rey, que es el único al que el texto la impone literalmente, aunque el Príncipe herede y jure
ante ellas cuando llega a la mayoría de edad.
Caso: el Príncipe heredero presta juramento el día en que cumple la mayoría de edad ante las Cortes
(30 de enero de 1986 y 31 de octubre de 2023); el modelo lo da por conforme por la mayoría de edad sin
comprobar la comparecencia, mientras que un Rey que jurase por escrito y sin Cortes no sería conforme.
Fuente: Sinopsis del art. 61 (https://constitucion.congreso.es/detalle-articulo?numero=61); sesiones
del Congreso de los Diputados de 30 de enero de 1986 y de 31 de octubre de 2023, en las que el Príncipe
heredero presta juramento ante las Cortes al alcanzar la mayoría de edad. -/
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

/-- Condición previa que el texto exige para ejercer algunas funciones del Rey: la de su art. 62 y la
que cada precepto que le atribuye una función añade a la hora de ejercerla.

Interpretación: cada constructor nombra la condición completa, aunque el precepto la componga de varios
requisitos —la disolución del art. 115.1 pide propuesta del Presidente y previa deliberación del Consejo
de Ministros; la convocatoria del referéndum consultivo, propuesta y autorización del Congreso—. Lo que
se acredita en `Ejercicio.requisitoCumplido` es el conjunto, no cada pieza por separado.
Caso: convocar un referéndum con la propuesta del Presidente pero sin la autorización del Congreso no
acredita `propuestaDelPresidenteAutorizadaPorElCongreso`, y el ejercicio no es conforme.
Fuente: arts. 92.2, 99.5, 115.1, 122.3, 123.2, 124.4, 159.1, 160, 167.3 y 168.3 (ver
`RequisitoDe`); LO 2/1980, de 18 de enero, de modalidades de referéndum, arts. 2.2 y 2.3. -/
inductive Requisito where
  /-- Ninguna condición previa distinta del refrendo. Es la respuesta para las funciones del art. 62 que
  no añaden nada y para las de los arts. 63.1 y 63.2. -/
  | ninguno
  /-- A propuesta del Presidente del Gobierno (art. 62.e). -/
  | propuestaDelPresidente
  /-- A petición del Presidente del Gobierno (art. 62.g). -/
  | peticionDelPresidente
  /-- Que los decretos estén acordados en el Consejo de Ministros (art. 62.f). -/
  | acordadoEnConsejoDeMinistros
  /-- Con arreglo a las leyes (art. 62.f e i). -/
  | conArregloALaLey
  /-- Con autorización previa de las Cortes Generales (art. 63.3). -/
  | previaAutorizacionDeLasCortes
  /-- [CE 115.1] A propuesta del Presidente del Gobierno, previa deliberación del Consejo de Ministros y
  bajo su exclusiva responsabilidad. -/
  | propuestaDelPresidentePreviaDeliberacion
  /-- [CE 92.2] Mediante propuesta del Presidente del Gobierno, previamente autorizada por el Congreso de
  los Diputados. -/
  | propuestaDelPresidenteAutorizadaPorElCongreso
  /-- [CE 167.3] [CE 168.3] Real decreto acordado en Consejo de Ministros, a propuesta del Presidente
  del Gobierno: la forma que la LO 2/1980 fija a la convocatoria, y que no incluye la autorización
  previa del Congreso, reservada al referéndum consultivo del art. 92.2. -/
  | acordadoEnConsejoDeMinistrosAPropuestaDelPresidente
  /-- [CE 99.5] Agotado el procedimiento de investidura: transcurridos dos meses desde la primera
  votación sin que el Congreso haya investido a ningún candidato. -/
  | procedimientoDeInvestiduraAgotado
  /-- [CE 122.3] A propuesta del Congreso y del Senado, cuatro vocales cada uno, elegidos por mayoría de
  tres quintos de sus miembros; los otros doce, entre Jueces y Magistrados en los términos de la ley
  orgánica. -/
  | propuestaDeLasCamarasPorTresQuintos
  /-- [CE 123.2] A propuesta del Consejo General del Poder Judicial. -/
  | propuestaDelConsejoGeneralDelPoderJudicial
  /-- [CE 124.4] A propuesta del Gobierno, oído el Consejo General del Poder Judicial. -/
  | propuestaDelGobiernoOidoElConsejoGeneralDelPoderJudicial
  /-- [CE 159.1] A propuesta del Congreso, del Senado, del Gobierno o del Consejo General del Poder
  Judicial, según el miembro de que se trate, con la mayoría de tres quintos en las dos Cámaras. -/
  | propuestaDelOrganoQueCorrespondeAl159
  /-- [CE 160] A propuesta del Tribunal Constitucional en pleno y entre sus miembros. -/
  | propuestaDelTribunalConstitucionalEnPleno
  deriving Repr, DecidableEq

/-- Lo que el precepto añade a cada función. Del art. 62: nombrar y separar a los miembros del
Gobierno, a propuesta de su Presidente (letra e); presidir el Consejo de Ministros, a petición del
Presidente del Gobierno (letra g); expedir los decretos acordados en el Consejo de Ministros (letra f);
y conferir empleos, conceder honores y ejercer el derecho de gracia con arreglo a las leyes (letras f e
i). «Con arreglo a las leyes» no alcanza a los decretos de la letra f, cuyo requisito es el acuerdo
del Consejo de Ministros.

Y del precepto que atribuye la función fuera del art. 62, que también exige algo para ejercerla: la
disolución anticipada del art. 115.1, la disolución del art. 99.5, el referéndum consultivo del art.
92.2, el referéndum de ratificación de la reforma de los arts. 167.3 y 168.3 y los nombramientos de los
arts. 122.3, 123.2, 124.4, 159.1 y 160. Ninguno de esos preceptos deja el acto en manos del Rey: todos
dicen «a propuesta de» quién o con qué presupuesto se ejerce. El referéndum de ratificación no lleva la
autorización previa del Congreso: lo convoca el Rey por real decreto acordado en Consejo de Ministros a
propuesta del Presidente, y la reforma ya viene aprobada por las Cortes.

Caso: decretar la disolución anticipada de las Cámaras sin la propuesta del Presidente del Gobierno no
es conforme, y nombrar al Fiscal General del Estado sin propuesta del Gobierno oído el Consejo General
del Poder Judicial, tampoco.
Fuente: arts. 92.2, 99.5, 115.1, 122.3, 123.2, 124.4, 159.1, 160, 167.3 y 168.3
(`python3 -I scripts/norma.py articulo 92 99 115 122 123 124 159 160 167 168`); LO 2/1980, de 18 de
enero, arts. 2.2 y 2.3 (real decreto acordado en Consejo de Ministros a propuesta del Presidente, que
lo refrenda) y 6 (la autorización previa del Congreso es la del referéndum consultivo). -/
def RequisitoDe : FuncionDelRey → Requisito
  | .nombrarMinistros | .separarMinistros => .propuestaDelPresidente
  | .presidirConsejoDeMinistros => .peticionDelPresidente
  | .expedirDecretos => .acordadoEnConsejoDeMinistros
  | .conferirEmpleos | .concederHonores | .derechoDeGracia => .conArregloALaLey
  | .declararLaGuerra | .hacerLaPaz => .previaAutorizacionDeLasCortes
  | .disolverCortesAnticipadamente => .propuestaDelPresidentePreviaDeliberacion
  | .convocarReferendum => .propuestaDelPresidenteAutorizadaPorElCongreso
  | .convocarReferendumDeRatificacion => .acordadoEnConsejoDeMinistrosAPropuestaDelPresidente
  | .disolverCortesArticulo99 => .procedimientoDeInvestiduraAgotado
  | .nombrarVocalesDelConsejoGeneralDelPoderJudicial => .propuestaDeLasCamarasPorTresQuintos
  | .nombrarPresidenteDelTribunalSupremo => .propuestaDelConsejoGeneralDelPoderJudicial
  | .nombrarFiscalGeneralDelEstado => .propuestaDelGobiernoOidoElConsejoGeneralDelPoderJudicial
  | .nombrarMagistradosDelTribunalConstitucional => .propuestaDelOrganoQueCorrespondeAl159
  | .nombrarPresidenteDelTribunalConstitucional => .propuestaDelTribunalConstitucionalEnPleno
  | _ => .ninguno

/-- [CE 62] Ejercicio de una función del Rey, con lo que se ha cumplido y si el acto es general. -/
structure Ejercicio where
  funcion : FuncionDelRey
  /-- ¿Se ha cumplido la condición que el texto pide para esa función? -/
  requisitoCumplido : Bool
  /-- El indulto es general y no referido a personas concretas. -/
  indultoGeneral : Bool := false
  deriving Repr, DecidableEq

/-- [CE 62] El ejercicio es conforme si se cumple la condición que el precepto pide para esa función
—cuando pide alguna— y si no se indulta con carácter general: el derecho de gracia no puede
autorizar indultos generales.

Caso: decretar la disolución anticipada de las Cámaras sin la propuesta del Presidente del Gobierno no
es conforme, porque el art. 115.1 la exige; nombrar al Fiscal General del Estado sin propuesta del
Gobierno oído el Consejo General del Poder Judicial tampoco (art. 124.4); convocar un referéndum sin
propuesta ni autorización del Congreso, tampoco (art. 92.2); y nombrar al Presidente del Tribunal Supremo
sin propuesta del Consejo General del Poder Judicial, tampoco (art. 123.2).
Fuente: arts. 92.2, 115.1, 123.2 y 124.4 (`python3 -I scripts/norma.py articulo 92 115 123 124`). -/
def EjercicioConforme (e : Ejercicio) : Prop :=
  (RequisitoDe e.funcion = .ninguno ∨ e.requisitoCumplido = true) ∧
    ¬ (e.funcion = .derechoDeGracia ∧ e.indultoGeneral = true)

instance (e : Ejercicio) : Decidable (EjercicioConforme e) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : EjercicioConforme ⟨.nombrarMinistros, true, false⟩ := by decide
example : ¬ EjercicioConforme ⟨.nombrarMinistros, false, false⟩ := by decide
example : EjercicioConforme ⟨.sancionarLeyes, false, false⟩ := by decide
example : EjercicioConforme ⟨.derechoDeGracia, true, false⟩ := by decide
example : ¬ EjercicioConforme ⟨.derechoDeGracia, true, true⟩ := by decide

/-- [CE 115.1] Decretar la disolución anticipada de las Cámaras exige la propuesta del Presidente del
Gobierno: sin ella el ejercicio no es conforme. Es el caso del informe adversarial. -/
example : ¬ EjercicioConforme { funcion := .disolverCortesAnticipadamente, requisitoCumplido := false } := by decide
/-- [CE 92.2] Convocar un referéndum consultivo exige propuesta del Presidente del Gobierno y
autorización previa del Congreso: sin ellas no es conforme. -/
example : ¬ EjercicioConforme { funcion := .convocarReferendum, requisitoCumplido := false } := by decide
/-- [CE 124.4] Nombrar al Fiscal General del Estado exige propuesta del Gobierno, oído el Consejo
General del Poder Judicial. -/
example : ¬ EjercicioConforme { funcion := .nombrarFiscalGeneralDelEstado, requisitoCumplido := false } := by decide
/-- [CE 123.2] Nombrar al Presidente del Tribunal Supremo exige propuesta del Consejo General del Poder
Judicial. -/
example : ¬ EjercicioConforme { funcion := .nombrarPresidenteDelTribunalSupremo, requisitoCumplido := false } := by decide
/-- Y con la propuesta cumplida sí es conforme: no es que el modelo niegue toda conformidad, es que
exige lo que el precepto pide. -/
example : EjercicioConforme { funcion := .disolverCortesAnticipadamente, requisitoCumplido := true } := by decide
example : EjercicioConforme { funcion := .convocarReferendum, requisitoCumplido := true } := by decide

/-- El Rey no puede autorizar indultos generales: el derecho de gracia se ejerce con arreglo a la
ley ([CE 62]). -/
theorem no_hay_indultos_generales : ¬ EjercicioConforme ⟨.derechoDeGracia, true, true⟩ := by decide

/-- Las funciones para las que el art. 62 no pide ninguna condición previa se ejercen sin acreditar
requisito alguno: la conformidad no puede exigir lo que el precepto no pide. La hipótesis ya no es
vacía: las funciones que el texto atribuye fuera del art. 62 tienen todas su requisito. -/
theorem sin_requisito_no_hay_nada_que_acreditar (f : FuncionDelRey) (h : RequisitoDe f = .ninguno) :
    EjercicioConforme ⟨f, false, false⟩ := by
  cases f <;> simp_all [RequisitoDe, EjercicioConforme]

/-- Toda función que el texto atribuye al Rey fuera de los arts. 62, 63 y 65 tiene una condición previa
que acreditar: ninguno de esos preceptos deja el acto en manos del Rey ([CE 92.2], [CE 99.5],
[CE 115.1], [CE 122.3], [CE 123.2], [CE 124.4], [CE 159.1], [CE 160]). -/
theorem fuera_del_62_toda_funcion_tiene_requisito (f : FuncionDelRey)
    (h : (preceptoQueLaAtribuye f).articulo ∉ [62, 63, 65]) : RequisitoDe f ≠ .ninguno := by
  cases f <;> simp_all [RequisitoDe, preceptoQueLaAtribuye]

/-- La disolución anticipada exige la propuesta del Presidente del Gobierno, no una genérica
([CE 115.1]). -/
theorem la_disolucion_anticipada_exige_propuesta_del_presidente :
    RequisitoDe .disolverCortesAnticipadamente = .propuestaDelPresidentePreviaDeliberacion := rfl

/-- El referéndum consultivo exige propuesta del Presidente y autorización del Congreso ([CE 92.2]). -/
theorem el_referendum_exige_propuesta_y_autorizacion :
    RequisitoDe .convocarReferendum = .propuestaDelPresidenteAutorizadaPorElCongreso := rfl

/-- El referéndum de ratificación de la reforma no exige la autorización previa del Congreso que el
art. 92.2 pide para el consultivo: la reforma ya está aprobada por las Cortes Generales ([CE 167.3],
[CE 168.3]). -/
theorem el_referendum_de_ratificacion_no_exige_autorizacion_del_congreso :
    RequisitoDe .convocarReferendumDeRatificacion ≠
      .propuestaDelPresidenteAutorizadaPorElCongreso := by decide

/-- El referéndum de ratificación exige el acuerdo del Consejo de Ministros a propuesta del Presidente
del Gobierno ([CE 167.3], [CE 168.3]). -/
theorem el_referendum_de_ratificacion_exige_acuerdo_del_consejo :
    RequisitoDe .convocarReferendumDeRatificacion =
      .acordadoEnConsejoDeMinistrosAPropuestaDelPresidente := rfl

/-- Convocar el referéndum de ratificación sin el acuerdo del Consejo de Ministros a propuesta del
Presidente no es conforme; con él, sí ([CE 167.3], [CE 168.3]). -/
example : ¬ EjercicioConforme { funcion := .convocarReferendumDeRatificacion, requisitoCumplido := false } := by decide
example : EjercicioConforme { funcion := .convocarReferendumDeRatificacion, requisitoCumplido := true } := by decide

/-- El Fiscal General del Estado exige propuesta del Gobierno oído el Consejo General del Poder
Judicial ([CE 124.4]). -/
theorem el_fiscal_general_exige_propuesta_del_gobierno :
    RequisitoDe .nombrarFiscalGeneralDelEstado =
      .propuestaDelGobiernoOidoElConsejoGeneralDelPoderJudicial := rfl

/-- El Presidente del Tribunal Supremo exige propuesta del Consejo General del Poder Judicial
([CE 123.2]). -/
theorem el_presidente_del_supremo_exige_propuesta_del_consejo :
    RequisitoDe .nombrarPresidenteDelTribunalSupremo =
      .propuestaDelConsejoGeneralDelPoderJudicial := rfl

/-- El Presidente del Tribunal Constitucional exige propuesta del Pleno ([CE 160]). -/
theorem el_presidente_del_constitucional_exige_propuesta_del_pleno :
    RequisitoDe .nombrarPresidenteDelTribunalConstitucional =
      .propuestaDelTribunalConstitucionalEnPleno := rfl

/-- Nombrar a los miembros del Gobierno exige propuesta de su Presidente ([CE 62]). -/
theorem los_ministros_los_nombra_el_rey_a_propuesta_del_presidente :
    RequisitoDe .nombrarMinistros = .propuestaDelPresidente := rfl

/-- Presidir el Consejo de Ministros exige petición del Presidente del Gobierno ([CE 62]). -/
theorem presidir_el_consejo_exige_peticion_del_presidente :
    RequisitoDe .presidirConsejoDeMinistros = .peticionDelPresidente := rfl

/-- Expedir decretos exige que estén acordados en el Consejo de Ministros; lo que el precepto añade
no es una ley que los ampare ([CE 62]). -/
theorem expedir_decretos_exige_acuerdo_del_consejo :
    RequisitoDe .expedirDecretos = .acordadoEnConsejoDeMinistros := rfl

/-- Conferir empleos y conceder honores sí exigen ley que los ampare ([CE 62]). -/
theorem conferir_empleos_exige_ley : RequisitoDe .conferirEmpleos = .conArregloALaLey := rfl

/-- Declarar la guerra no es una función libre: el art. 63.3 exige previa autorización de las Cortes
Generales, y el modelo lo registra como requisito de la función ([CE 62], [CE 63.3]). -/
theorem declarar_la_guerra_exige_autorizacion_previa :
    RequisitoDe .declararLaGuerra = .previaAutorizacionDeLasCortes := rfl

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

/-- [CE 63.2] Tratado cuyo consentimiento manifiesta el Rey. Qué tratados exigen la autorización
previa de las Cortes Generales lo fija el art. 94.1 y lo formaliza `TituloIII.Tratados.Tratado`
(`RequiereAutorizacionPrevia`): este módulo lo importa y no repite la lista. -/
structure Tratado where
  /-- Rasgos del tratado que el art. 94.1 toma en cuenta. -/
  tratado : TituloIII.Tratados.Tratado
  /-- ¿Han autorizado las Cortes Generales? -/
  autorizadoPorLasCortes : Bool := false
  deriving Repr, DecidableEq

/-- [CE 63.2] Al Rey corresponde manifestar el consentimiento del Estado para obligarse
internacionalmente por medio de tratados, de conformidad con la Constitución y las leyes: si el
tratado es de los que exigen autorización de las Cortes Generales según el art. 94.1
(`TituloIII.Tratados.Tratado.RequiereAutorizacionPrevia`), sin ella no hay consentimiento
constitucionalmente válido. La lectura del Título I del art. 94.1.c se recibe como criterio de ese
módulo. -/
def ConsentimientoConforme (t : Tratado) (c : TituloIII.Tratados.Criterios := {}) : Prop :=
  ¬ t.tratado.RequiereAutorizacionPrevia c ∨ t.autorizadoPorLasCortes = true

instance (t : Tratado) (c : TituloIII.Tratados.Criterios) : Decidable (ConsentimientoConforme t c) :=
  inferInstanceAs (Decidable (_ ∨ _))

example : ConsentimientoConforme ⟨{ politico := true }, true⟩ := by decide
example : ¬ ConsentimientoConforme ⟨{ politico := true }, false⟩ := by decide
example : ConsentimientoConforme ⟨{ articulos := [149] }, false⟩ := by decide

/-- El Rey no puede obligar al Estado por un tratado que exige autorización de las Cortes Generales
si no la tiene ([CE 63.2]). -/
theorem sin_autorizacion_no_hay_consentimiento :
    ¬ ConsentimientoConforme ⟨{ politico := true }, false⟩ := by decide

/-- [CE 63.3] Declarar la guerra y hacer la paz corresponde al Rey previa autorización de las Cortes
Generales. -/
def PuedeDeclararLaGuerra (autorizadoPorLasCortes : Bool) : Prop :=
  autorizadoPorLasCortes = true

instance (autorizadoPorLasCortes : Bool) : Decidable (PuedeDeclararLaGuerra autorizadoPorLasCortes) :=
  inferInstanceAs (Decidable (_ = true))

/-- [CE 63.3] Hacer la paz exige la misma autorización previa que declarar la guerra. -/
def PuedeHacerLaPaz (autorizadoPorLasCortes : Bool) : Prop := autorizadoPorLasCortes = true

instance (autorizadoPorLasCortes : Bool) : Decidable (PuedeHacerLaPaz autorizadoPorLasCortes) :=
  inferInstanceAs (Decidable (_ = true))

example : PuedeDeclararLaGuerra true := by decide
example : ¬ PuedeDeclararLaGuerra false := by decide
example : PuedeHacerLaPaz true := by decide
example : ¬ PuedeHacerLaPaz false := by decide

/-- Ni la guerra ni la paz se deciden sin autorización previa de las Cortes Generales ([CE 63.3]). -/
theorem la_guerra_y_la_paz_exigen_autorizacion_de_las_cortes :
    ¬ PuedeDeclararLaGuerra false ∧ ¬ PuedeHacerLaPaz false := by decide

/-- Los requisitos del art. 62 para la guerra y la paz son los mismos que impone el art. 63.3: la
autorización previa de las Cortes Generales. -/
theorem guerra_y_paz_tienen_el_mismo_requisito :
    RequisitoDe .declararLaGuerra = RequisitoDe .hacerLaPaz := rfl

/-! ## Artículo 64. El refrendo -/

/-- [CE 64.1] Quién refrenda los actos del Rey. -/
inductive Refrendante where
  | presidenteDelGobierno
  | ministroCompetente
  | presidenteDelCongreso
  deriving Repr, DecidableEq

/-- [CE 64.1] Refrendantes que la Constitución admite para cada acto del Rey: el Presidente del
Gobierno y, en su caso, los Ministros competentes; la propuesta y el nombramiento del Presidente del
Gobierno y la disolución prevista en el art. 99, por el Presidente del Congreso. El nombramiento y
relevo de los miembros de la Casa no se refrenda (art. 56.3, en relación con el art. 65.2).
Simplificación: cuál sea el Ministro competente depende de la materia y queda fuera del modelo.
Caso: el Rey nombra a un miembro de su Casa: no necesita refrendo; si disuelve las Cortes por el
art. 99.5, lo refrenda el Presidente del Congreso y no el del Gobierno.
Fuente: Sinopsis del art. 64 (https://constitucion.congreso.es/detalle-articulo?numero=64), cuya
asignación de refrendantes coincide con la del modelo y añade las excepciones del art. 65.2 y los
actos de carácter estrictamente privado.
Interpretación: el Ministro competente no alcanza a los actos que la Constitución imputa en
exclusiva al Presidente del Gobierno: la disolución del art. 115.1 (que propone «bajo su exclusiva
responsabilidad»), la convocatoria del referéndum consultivo del art. 92.2 (que propone el Presidente
previa autorización del Congreso) y la del referéndum de ratificación de la reforma, cuyo real decreto
se acuerda en Consejo de Ministros a propuesta del Presidente del Gobierno. Todos ellos los refrenda el
Presidente del Gobierno, y no un Ministro.
Caso: un real decreto de disolución de las Cortes (art. 115.1), de convocatoria de referéndum
consultivo (art. 92.2) o de referéndum de ratificación (art. 168.3) refrendado por un Ministro en vez
del Presidente del Gobierno no es un refrendo válido.
Fuente: CE arts. 64.1, 64.2, 92.2 y 115.1; LOREG (BOE-A-1985-11672), arts. 167.2 («el Decreto de
convocatoria se expide con el refrendo del Presidente del Gobierno, a propuesta del mismo bajo su
exclusiva responsabilidad y previa deliberación del Consejo de Ministros», fuera del supuesto del
art. 99.5) y 167.4 (que reserva al Presidente del Congreso el del art. 99.5); RD 977/2015, de 26 de
octubre, y RD 400/2023, de 29 de mayo, de disolución de las Cortes, refrendados los dos por el
Presidente del Gobierno; LO 2/1980, de 18 de enero, arts. 2.2 y 2.3; Sinopsis del art. 64
(https://constitucion.congreso.es/detalle-articulo?numero=64). -/
def refrendantesValidos : FuncionDelRey → List Refrendante
  | .proponerCandidatoAPresidente | .nombrarPresidente | .disolverCortesArticulo99 =>
    [.presidenteDelCongreso]
  | .nombrarYRelevarLaCasa => []
  | .convocarReferendum | .disolverCortes | .disolverCortesAnticipadamente
  | .convocarReferendumDeRatificacion => [.presidenteDelGobierno]
  | _ => [.presidenteDelGobierno, .ministroCompetente]

/-- La pregunta del refrendo en `Bool`, para los ejemplos y las estructuras. -/
def necesitaRefrendo (f : FuncionDelRey) : Bool := !(refrendantesValidos f).isEmpty

/-- [CE 64.1] ¿Necesita refrendo este acto del Rey? Solo el nombramiento y relevo de los miembros de
la Casa queda fuera (art. 56.3, en relación con el art. 65.2). -/
def NecesitaRefrendo (f : FuncionDelRey) : Prop := necesitaRefrendo f = true

instance (f : FuncionDelRey) : Decidable (NecesitaRefrendo f) :=
  inferInstanceAs (Decidable (_ = true))

example : NecesitaRefrendo .sancionarLeyes := by decide
example : NecesitaRefrendo .declararLaGuerra := by decide
example : ¬ NecesitaRefrendo .nombrarYRelevarLaCasa := by decide

/-- Todo acto del Rey se refrenda salvo el nombramiento y relevo de los miembros de su Casa
([CE 64.1], art. 56.3). -/
theorem todo_acto_se_refrenda_salvo_la_casa (f : FuncionDelRey)
    (h : f ≠ .nombrarYRelevarLaCasa) : NecesitaRefrendo f := by
  cases f <;> simp_all [NecesitaRefrendo, necesitaRefrendo, refrendantesValidos]

/-- [CE 64.1] Un acto del Rey con la firma que lo refrenda. -/
structure Refrendo where
  funcion : FuncionDelRey
  firmante : Refrendante
  deriving Repr, DecidableEq

/-- [CE 64.1] El refrendo es válido cuando firma uno de los refrendantes que la Constitución admite
para ese acto. Los actos que no necesitan refrendo son válidos sin él (art. 56.3). -/
def RefrendoValido (r : Refrendo) : Prop :=
  necesitaRefrendo r.funcion = false ∨ r.firmante ∈ refrendantesValidos r.funcion

instance (r : Refrendo) : Decidable (RefrendoValido r) :=
  inferInstanceAs (Decidable (_ ∨ _))

example : RefrendoValido ⟨.sancionarLeyes, .presidenteDelGobierno⟩ := by decide
example : RefrendoValido ⟨.sancionarLeyes, .ministroCompetente⟩ := by decide
example : ¬ RefrendoValido ⟨.sancionarLeyes, .presidenteDelCongreso⟩ := by decide
example : RefrendoValido ⟨.nombrarPresidente, .presidenteDelCongreso⟩ := by decide
example : ¬ RefrendoValido ⟨.nombrarPresidente, .presidenteDelGobierno⟩ := by decide
example : RefrendoValido ⟨.disolverCortesArticulo99, .presidenteDelCongreso⟩ := by decide
example : RefrendoValido ⟨.nombrarYRelevarLaCasa, .ministroCompetente⟩ := by decide
example : ¬ RefrendoValido ⟨.convocarReferendum, .ministroCompetente⟩ := by decide
example : ¬ RefrendoValido ⟨.disolverCortes, .ministroCompetente⟩ := by decide
example : RefrendoValido ⟨.convocarReferendum, .presidenteDelGobierno⟩ := by decide
/-- El referéndum de ratificación de la reforma lo convoca el Rey con el refrendo del Presidente del
Gobierno: un Ministro no lo refrenda. -/
example : RefrendoValido ⟨.convocarReferendumDeRatificacion, .presidenteDelGobierno⟩ := by decide
example : ¬ RefrendoValido ⟨.convocarReferendumDeRatificacion, .ministroCompetente⟩ := by decide

/-- El Ministro competente refrenda los actos ordinarios del Rey: el art. 64.1 lo prevé junto al
Presidente del Gobierno, salvo los actos reservados al refrendo del Presidente del Congreso, los
exentos del art. 65.2 y los atribuidos en exclusiva al Presidente del Gobierno ([CE 64.1]). -/
theorem el_ministro_competente_refrenda (f : FuncionDelRey)
    (h : f ≠ .proponerCandidatoAPresidente) (h2 : f ≠ .nombrarPresidente)
    (h3 : f ≠ .disolverCortesArticulo99) (h4 : f ≠ .nombrarYRelevarLaCasa)
    (h5 : f ≠ .convocarReferendum) (h6 : f ≠ .disolverCortes)
    (h7 : f ≠ .disolverCortesAnticipadamente) (h8 : f ≠ .convocarReferendumDeRatificacion) :
    RefrendoValido ⟨f, .ministroCompetente⟩ := by
  cases f <;> simp_all [RefrendoValido, necesitaRefrendo, refrendantesValidos]

/-- La propuesta y el nombramiento del Presidente del Gobierno no los refrenda el Presidente del
Gobierno, sino el Presidente del Congreso ([CE 64.1]). -/
theorem el_nombramiento_del_presidente_no_lo_refrenda_el_presidente :
    ¬ RefrendoValido ⟨.nombrarPresidente, .presidenteDelGobierno⟩ := by decide

/-- La disolución del art. 99 la refrenda el Presidente del Congreso; las demás, el del Gobierno
([CE 64.1]). -/
theorem la_disolucion_del_99_la_refrenda_el_presidente_del_congreso :
    RefrendoValido ⟨.disolverCortesArticulo99, .presidenteDelCongreso⟩ ∧
      RefrendoValido ⟨.disolverCortes, .presidenteDelGobierno⟩ := by
  decide

/-- La disolución anticipada del art. 115.1 la refrenda el Presidente del Gobierno —lo hace con su
propia firma el decreto que la acuerda y convoca elecciones—, no un Ministro ni el Presidente del
Congreso ([CE 64.1], [CE 115.1]). -/
theorem la_disolucion_anticipada_la_refrenda_el_presidente_del_gobierno :
    RefrendoValido ⟨.disolverCortesAnticipadamente, .presidenteDelGobierno⟩ ∧
      ¬ RefrendoValido ⟨.disolverCortesAnticipadamente, .ministroCompetente⟩ ∧
        ¬ RefrendoValido ⟨.disolverCortesAnticipadamente, .presidenteDelCongreso⟩ := by
  decide

/-- Las dos disoluciones que el modelo distingue no comparten refrendante: el del art. 99.5 es el
Presidente del Congreso y el del art. 115.1 el Presidente del Gobierno ([CE 64.1], [CE 99.5],
[CE 115.1]). -/
theorem las_dos_disoluciones_las_refrendan_personas_distintas (r : Refrendante)
    (h : RefrendoValido ⟨.disolverCortesArticulo99, r⟩) :
    ¬ RefrendoValido ⟨.disolverCortesAnticipadamente, r⟩ := by
  cases r <;> simp_all [RefrendoValido, necesitaRefrendo, refrendantesValidos]

/-- El real decreto de convocatoria del referéndum de ratificación lo refrenda el Presidente del
Gobierno, no un Ministro ni el Presidente del Congreso ([CE 64.1], [CE 167.3], [CE 168.3]). -/
theorem el_referendum_de_ratificacion_la_refrenda_el_presidente_del_gobierno :
    RefrendoValido ⟨.convocarReferendumDeRatificacion, .presidenteDelGobierno⟩ ∧
      ¬ RefrendoValido ⟨.convocarReferendumDeRatificacion, .ministroCompetente⟩ := by
  decide

/-- [CE 64.2] De los actos del Rey son responsables las personas que los refrendan: la que firma,
cuando el acto se refrenda, y nadie cuando el acto no se refrenda (arts. 56.3 y 65.2). -/
def Responsable (r : Refrendo) : Option Refrendante :=
  if necesitaRefrendo r.funcion then some r.firmante else none

/-- [CE 56.3] Un acto del Rey, con su refrendo, es válido si se refrenda en la forma del art. 64.1;
los actos de los arts. 65.2 y 56.3 no se refrendan y son válidos por sí mismos. -/
def ActoValido (r : Refrendo) : Prop := RefrendoValido r

instance (r : Refrendo) : Decidable (ActoValido r) :=
  inferInstanceAs (Decidable (RefrendoValido r))

example : ActoValido ⟨.sancionarLeyes, .presidenteDelGobierno⟩ := by decide
example : ActoValido ⟨.sancionarLeyes, .ministroCompetente⟩ := by decide
example : ¬ ActoValido ⟨.sancionarLeyes, .presidenteDelCongreso⟩ := by decide
example : ActoValido ⟨.nombrarYRelevarLaCasa, .ministroCompetente⟩ := by decide

/-- [CE 56.3] Sus actos carecen de validez sin el refrendo del art. 64: cuando el refrendo no es
válido, el acto era de los que lo necesitan. -/
theorem sin_refrendo_no_hay_acto (r : Refrendo) (h : ¬ ActoValido r) :
    NecesitaRefrendo r.funcion := by
  unfold ActoValido RefrendoValido NecesitaRefrendo at *
  by_cases hn : necesitaRefrendo r.funcion = true
  · exact hn
  · exact absurd (by simp [hn]) h

/-- [CE 64.2] Si el acto se refrenda, responde quien lo firma, y si el refrendo es válido, la firma
es la de un refrendante que el art. 64.1 prevé para ese acto. -/
theorem la_responsabilidad_es_del_refrendante (r : Refrendo)
    (hn : NecesitaRefrendo r.funcion) (h : RefrendoValido r) :
    Responsable r = some r.firmante ∧ r.firmante ∈ refrendantesValidos r.funcion := by
  have hn' : necesitaRefrendo r.funcion = true := hn
  refine ⟨?_, ?_⟩
  · unfold Responsable
    simp [hn']
  · rcases h with h | h
    · rw [hn'] at h
      exact absurd h (by decide)
    · exact h

/-- [CE 64.2] Un acto que no se refrenda no tiene responsable: nadie responde de lo que la
Constitución no manda refrendar (arts. 56.3 y 65.2). -/
theorem sin_refrendo_no_hay_responsable (r : Refrendo)
    (h : necesitaRefrendo r.funcion = false) : Responsable r = none := by
  unfold Responsable
  simp [h]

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

/-- Reformar el orden de sucesión exige el procedimiento agravado del art. 168.1. Se comprueba con el
predicado único del repositorio, `TituloX.procedimiento`, que cubre el Título preliminar, la Sección
1.ª del Capítulo II del Título I y este Título II, sin duplicar la regla. -/
theorem reformar_la_sucesion_exige_la_agravada :
    TituloX.procedimiento { articulos := [57] } = .agravado := by decide

/-- Todo el Título II, arts. 56 a 65, está protegido por el procedimiento agravado del art. 168.1. -/
theorem todo_el_titulo_ii_esta_protegido :
    [56, 57, 58, 59, 60, 61, 62, 63, 64, 65].all TituloX.Protegido = true := by decide

/-! ## Propuestas para el núcleo

Atendidas:
* `mayoriaDeEdad`, `EsMayorDeEdad` y `Sexo` viven ya en `Nucleo/Personas.lean`, con `Condicion` del
  art. 11.1, y los importan este título y el Título I.
* La reforma agravada no se duplica: `TituloX.procedimiento` y `TituloX.Protegido` siguen siendo los
  únicos predicados de la materia.

Pendientes:
* `Persona` no ha subido al núcleo porque no tiene un equivalente: la del art. 68.5 (elector) vive en
  `TituloIII/Camaras.lean` con otros campos y otros predicados. El título que la necesite tendrá que
  decidir cuál de las dos nociones usa.
* `FuncionDelRey`, `refrendantesValidos` y `Refrendo` (arts. 62, 63, 64 y 91) siguen aquí: el
  Título III no los usa todavía, porque su art. 91 sanciona y promulga sin modelar el refrendo.
-/
end LeyEspanola.CE.TituloII
