import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.Derechos
import LeyEspanola.CE.Estructura
import LeyEspanola.CE.TituloV

/-!
# Título I. Capítulo quinto. Suspensión de los derechos y libertades (art. 55)

Se formaliza:
* la lista cerrada de derechos que pueden suspenderse al declararse el estado de excepción o de
  sitio ([CE 55.1]);
* la excepción del art. 17.3 en el estado de excepción ([CE 55.1]);
* que en estado de alarma no se suspende ningún derecho ([CE 55.1]);
* que la suspensión exige declaración del estado ([CE 55.1]);
* los derechos que una ley orgánica puede permitir suspender de forma individual y con qué
  requisitos ([CE 55.2]);
* la responsabilidad penal por el uso injustificado o abusivo de esas facultades ([CE 55.2]).

Simplificaciones:
* El art. 55.1 remite a los estados del art. 116 y a sus «términos previstos en la Constitución».
  Se toma la declaración del estado como dato de `Coyuntura` y no se formaliza aquí quién la acuerda
  ni con qué mayoría: eso está en el art. 116 (Título V), al que se enlaza en
  `suspendibleEnCoyuntura`. Tampoco se formaliza el contenido de la autorización parlamentaria, del
  que depende qué derechos se suspenden de hecho ([CE 116.3]): por eso el modelo dice que un derecho
  es suspendible, no que esté suspendido.
  Caso: declarado el estado de alarma, los derechos del art. 55.1 no pueden suspenderse; en excepción
  o en sitio, sí.
  Fuente: LO 4/1981, arts. 13 y 32.1 (fuentes/es/BOE-A-1981-12774.md), y Sinopsis del art. 55
  (https://constitucion.congreso.es/detalle-articulo?numero=55), que recoge que el estado de alarma no
  consiente la suspensión de ninguno de esos derechos (STC 148/2021).
* El art. 55.2 no fija ni la forma, ni los casos, ni el contenido del control parlamentario o de la
  intervención judicial: se modelan como requisitos que la ley orgánica debe cumplir.
  Caso: una ley orgánica que prevé la suspensión del art. 18.3 para un sospechoso de terrorismo sin
  intervención de un juez no cumple el art. 55.2.
  Fuente: Sinopsis del art. 55 (https://constitucion.congreso.es/detalle-articulo?numero=55), que
  exige la necesaria intervención judicial y el adecuado control parlamentario.
* El alcance de la suspensión no lo fija el art. 55, que dice qué derechos pueden suspenderse y no en
  qué medida: lo fija la ley de desarrollo. La LO 4/1981 concreta las potestades que habilita la
  suspensión de cada derecho (arts. 16 a 23: detención de hasta diez días, registros domiciliarios,
  intervención de comunicaciones, limitaciones a la circulación, suspensión de publicaciones sin
  censura previa, prohibición de reuniones y de huelgas) y su art. 32.3 añade, para el estado de sitio,
  la suspensión de las garantías del detenido del art. 17.3. El modelo lo registra en
  `potestadesPorDerecho`, que no añade potestades al texto constitucional sino que recoge las que la
  ley habilita.
  Caso: declarado el estado de excepción con suspensión del art. 17, la Autoridad gubernativa puede
  detener hasta diez días (art. 16.1 de la LO 4/1981) con asistencia de abogado; en el estado de sitio
  podría suspenderse también esa asistencia.
  Fuente: LO 4/1981, arts. 16 a 23 y 32.3 (fuentes/es/BOE-A-1981-12774.md), y Sinopsis del art. 55
  (https://constitucion.congreso.es/detalle-articulo?numero=55), que exige que la suspensión dure el
  tiempo mínimo indispensable.

Interpretaciones:
* El art. 55.1 enumera artículos enteros (17, 19, 21) y apartados sueltos (18.2, 18.3, 20.1.a,
  20.1.d, 20.5, 28.2, 37.2). Un derecho referido sin apartado (`apartado := none`) es el artículo
  entero, y la excepción que el art. 55.1 abre en estado de excepción se anuda al apartado 3 y no al
  artículo: suspender «el artículo 17» en estado de excepción vale para el 17.1, el 17.2 y el 17.4, y
  no alcanza al 17.3, que solo cede si se le nombra y únicamente en estado de sitio.
  Caso: declarado el estado de excepción con suspensión del art. 17, la Autoridad gubernativa puede
  detener hasta diez días (17.1) y ampliar el plazo de la detención preventiva (17.2), mientras el
  detenido conserva la información y la asistencia de abogado del 17.3; en estado de sitio el 17.3 sí
  cede.
  Fuente: texto del art. 55.1, LO 4/1981, arts. 16.1 y 32.3
  (fuentes/es/BOE-A-1981-12774.md), y Sinopsis del art. 55
  (https://constitucion.congreso.es/detalle-articulo?numero=55).
* De las letras del art. 20.1 solo se suspenden la a) y la d): la b) (creación literaria y artística)
  y la c) (libertad de cátedra) quedan fuera de la lista.
  Caso: en estado de excepción se pueden suspender las emisiones de radio (art. 20.1.a), pero no la
  libertad de cátedra (art. 20.1.c).
  Fuente: texto del art. 55.1, LO 4/1981, art. 21.1 (fuentes/es/BOE-A-1981-12774.md), y Sinopsis del
  art. 55 (https://constitucion.congreso.es/detalle-articulo?numero=55), que nombra las letras a) y d).
-/

namespace LeyEspanola.CE.TituloI.Capitulo5

open LeyEspanola

/-! ## Los derechos y su referencia

El art. 55 habla de artículos enteros, de apartados y, en el art. 20.1, de letras. Por eso el
término del modelo es `Derecho` y no `Precepto`: `dePrecepto` traduce un precepto a esa referencia.
`Derecho`, `dePrecepto`, `preceptosDe` y `Comprende` se declaran en `Nucleo/Derechos.lean`, porque
los necesita cualquier precepto que suspenda o limite derechos. -/

/-- ¿La referencia es la del apartado 3 del art. 17, el único que el art. 55.1 exceptúa en estado de
excepción? Se compara con `some 3`: «el artículo 17» sin apartado no es el 17.3. -/
def es17_3 (d : Derecho) : Bool :=
  d.articulo == 17 && d.apartado == some 3

/-! ## Estado de excepción y de sitio (art. 55.1) -/

/-- [CE 55.1] La lista cerrada: artículos 17, 18.2, 18.3, 19, 20.1.a), 20.1.d), 20.5, 21, 28.2 y
37.2. -/
def listaSuspendibles : List Derecho :=
  [{ articulo := 17 },
   { articulo := 18, apartado := some 2 },
   { articulo := 18, apartado := some 3 },
   { articulo := 19 },
   { articulo := 20, apartado := some 1, letra := some 'a' },
   { articulo := 20, apartado := some 1, letra := some 'd' },
   { articulo := 20, apartado := some 5 },
   { articulo := 21 },
   { articulo := 28, apartado := some 2 },
   { articulo := 37, apartado := some 2 }]

/-- [CE 55.1] Un derecho puede suspenderse al declararse el estado de excepción o de sitio si está
en la lista cerrada del art. 55.1. -/
def suspendible (d : Derecho) : Bool := listaSuspendibles.any (fun r => Comprende r d)

/-- [CE 55.1] [CE 116.2] La suspensión solo cabe en estado de excepción o de sitio, nunca en estado
de alarma, cuyo decreto solo puede acordar medidas de limitación y no de suspensión (LO 4/1981,
art. 11). En estado de excepción se exceptúa el apartado 3 del art. 17, no el artículo entero
(LO 4/1981, art. 16.1). -/
def suspendibleEn (e : EstadoExcepcional) (d : Derecho) : Bool :=
  match e with
  | .alarma => false
  | .excepcion => suspendible d && !(es17_3 d)
  | .sitio => suspendible d

/-- La lista del art. 55.1 solo contiene derechos del Título I. -/
theorem lista_en_el_titulo_i : listaSuspendibles.all (fun d => d.articulo.enTitulo .i) = true := by
  decide

/-- Cada referencia de la lista es suspendible en estado de sitio. -/
theorem lista_suspendible : listaSuspendibles.all (fun d => suspendibleEn .sitio d) = true := by
  decide

/-- Ningún derecho se suspende en estado de alarma: el art. 55.1 solo permite suspender en los
estados de excepción y de sitio, y el decreto de alarma del art. 116.2 solo puede acordar las medidas
de limitación del art. 11 de la LO 4/1981 (circulación, requisas, ocupación transitoria de industrias,
racionamiento), no la suspensión. -/
theorem nada_se_suspende_en_alarma (d : Derecho) : suspendibleEn .alarma d = false := by
  simp [suspendibleEn]

/-- En el Título I los únicos artículos con algún apartado suspendible son los siete que enumera el
art. 55.1: 17, 18, 19, 20, 21, 28 y 37. (Se recorren hasta diez apartados, los que tiene el art. 27,
el más largo del Título.) -/
theorem articulos_de_la_lista :
    ((List.range 46).map (· + 10)).all (fun a =>
      ((List.range 11).any (fun k =>
          suspendible { articulo := a, apartado := if k == 0 then none else some k })) ==
      ([17, 18, 19, 20, 21, 28, 37].any (fun b => b == a))) = true := by
  decide

/-- Ningún derecho fuera de la lista del art. 55.1 se suspende, ni siquiera en estado de sitio. -/
theorem fuera_de_la_lista (d : Derecho) (h : suspendible d = false) (e : EstadoExcepcional) :
    suspendibleEn e d = false := by
  cases e <;> simp [suspendibleEn, h]

/-- El art. 17.3 no se suspende en estado de excepción: la información al detenido y la asistencia de
abogado se mantienen. -/
theorem art17_3_no_se_suspende_en_excepcion :
    suspendibleEn .excepcion { articulo := 17, apartado := some 3 } = false := by
  decide

/-- En estado de excepción sí puede suspenderse «el artículo 17» entero: la excepción del art. 55.1
alcanza al apartado 3 y no al artículo, de modo que la referencia sin apartado suspende el 17.1, el
17.2 y el 17.4 (LO 4/1981, art. 16.1). -/
theorem art17_entero_se_suspende_en_excepcion :
    suspendibleEn .excepcion { articulo := 17 } = true := by
  decide

/-- En estado de excepción sí se suspende el 17.2: el plazo máximo de setenta y dos horas de la
detención preventiva puede quedar sin efecto. -/
theorem art17_2_se_suspende_en_excepcion :
    suspendibleEn .excepcion { articulo := 17, apartado := some 2 } = true := by
  decide

/-- En estado de sitio el art. 17.3 sí puede suspenderse: la excepción del art. 55.1 vale solo para
el estado de excepción. -/
theorem art17_3_se_suspende_en_sitio :
    suspendibleEn .sitio { articulo := 17, apartado := some 3 } = true := by
  decide

/-- El domicilio (18.2) y el secreto de las comunicaciones (18.3) se suspenden; el honor y la
intimidad (18.1) y la limitación del uso de la informática (18.4) no. -/
theorem art18_1_no_art18_2_si :
    suspendible { articulo := 18, apartado := some 1 } = false ∧
    suspendible { articulo := 18, apartado := some 4 } = false ∧
    suspendible { articulo := 18, apartado := some 2 } = true ∧
    suspendible { articulo := 18, apartado := some 3 } = true := by
  decide

/-- De las libertades del art. 20 solo ceden el 20.1.a) y el 20.1.d) y el 20.5. -/
example : suspendible { articulo := 20, apartado := some 1, letra := some 'a' } = true := by decide
example : suspendible { articulo := 20, apartado := some 5 } = true := by decide

/-- La libertad de creación literaria y artística (20.1.b) y la libertad de cátedra (20.1.c) no están
en la lista. -/
theorem art20_1_b_c_no_se_suspenden :
    suspendible { articulo := 20, apartado := some 1, letra := some 'b' } = false ∧
    suspendible { articulo := 20, apartado := some 1, letra := some 'c' } = false := by
  decide

/-- El apartado 1 del art. 20 sin letra tampoco es suspendible: el texto solo permite las letras a) y
d). -/
example : suspendible { articulo := 20, apartado := some 1 } = false := by decide

/-- La libertad sindical (28.1) no se suspende; el derecho de huelga (28.2) sí. -/
example : suspendible { articulo := 28, apartado := some 1 } = false := by decide
example : suspendible { articulo := 28, apartado := some 2 } = true := by decide

/-- La negociación colectiva (37.1) no se suspende; las medidas de conflicto colectivo (37.2) sí. -/
example : suspendible { articulo := 37, apartado := some 1 } = false := by decide
example : suspendible { articulo := 37, apartado := some 2 } = true := by decide

/-- El derecho a la vida y a la integridad física (15), la tutela judicial efectiva (24.1) y la
libertad ideológica (16.1) no son suspendibles ni en estado de sitio. -/
theorem no_suspendibles_ni_en_sitio :
    suspendibleEn .sitio { articulo := 15 } = false ∧
    suspendibleEn .sitio { articulo := 24, apartado := some 1 } = false ∧
    suspendibleEn .sitio { articulo := 16, apartado := some 1 } = false := by
  decide

/-- [CE 55.1] [CE 116.3] Los derechos del art. 55.1 no quedan suspendidos por la sola declaración del
estado: lo único que el modelo sabe, declarado el estado de excepción o de sitio, es que esos derechos
pueden suspenderse. La suspensión efectiva depende del contenido de la autorización y de la
proclamación: el art. 116.3 exige que la autorización y proclamación del estado de excepción
determinen expresamente sus efectos, y la LO 4/1981 concreta que la solicitud del Gobierno mencione
los derechos cuya suspensión se pide (art. 13.2.a), que el decreto se acote al contenido autorizado
por el Congreso (art. 14) y que las potestades sobre el domicilio y sobre las comunicaciones solo se
ejerzan «cuando la autorización del Congreso comprenda la suspensión» de los arts. 18.2 y 18.3 (arts.
17.1 y 18.1).
Interpretación: por eso la función dice `suspendible` y no «suspendido». Sin el contenido de la
autorización, el modelo no puede afirmar que un derecho esté suspendido, solo que puede serlo; quien
quiera el dato efectivo ha de añadir los derechos que el Congreso autorizó.
Caso: declarado el estado de excepción con una autorización que no comprende el art. 18.3, la
intervención de comunicaciones del art. 18.1 de la LO 4/1981 no procede, aunque el modelo diga que el
18.3 es suspendible en esa coyuntura.
Fuente: CE 116.3; LO 4/1981, arts. 13.2.a, 14, 17.1 y 18.1 (fuentes/es/BOE-A-1981-12774.md);
Sinopsis del art. 55 (https://constitucion.congreso.es/detalle-articulo?numero=55).
La declaración del estado y la determinación de sus efectos son las del art. 116.3, que formaliza
`TituloV.Excepcion`; ver `la_excepcion_conforme_determina_los_efectos_suspendibles`. -/
def suspendibleEnCoyuntura (c : Coyuntura) (d : Derecho) : Bool :=
  match c.estado with
  | some .excepcion => suspendibleEn .excepcion d
  | some .sitio => suspendibleEn .sitio d
  | _ => false

/-- [CE 55.1] [CE 116.3] Una declaración de excepción conforme al art. 116.3
(`TituloV.Excepcion.Conforme`) determina expresamente sus efectos, y es sobre ese estado sobre el que
el modelo dice qué derechos pueden suspenderse: el domicilio (18.2) sí, y la detención del art. 17.3
no, que solo cede en estado de sitio. -/
theorem la_excepcion_conforme_determina_los_efectos_suspendibles (e : TituloV.Excepcion)
    (h : e.Conforme) :
    e.efectosDeterminados = true ∧
      suspendibleEnCoyuntura { estado := some .excepcion } { articulo := 18, apartado := some 2 } =
        true ∧
      suspendibleEnCoyuntura { estado := some .excepcion } { articulo := 17, apartado := some 3 } =
        false :=
  ⟨h.2.2.1, by decide, by decide⟩

/-- Sin estado declarado no hay suspensión de derechos. -/
theorem sin_estado_no_hay_suspension (c : Coyuntura) (h : c.estado = none) (d : Derecho) :
    suspendibleEnCoyuntura c d = false := by
  simp [suspendibleEnCoyuntura, h]

/-- En una coyuntura normal el domicilio sigue siendo inviolable. -/
example : suspendibleEnCoyuntura Coyuntura.normal { articulo := 18, apartado := some 2 } = false :=
  by decide

/-- Declarado el estado de sitio, el art. 17.3 puede suspenderse. -/
example : suspendibleEnCoyuntura { estado := some .sitio } { articulo := 17, apartado := some 3 } =
    true := by decide

/-- Declarado el estado de excepción, el art. 17.3 no. -/
example : suspendibleEnCoyuntura { estado := some .excepcion } { articulo := 17, apartado := some 3 } =
    false := by decide

/-! ## Alcance de la suspensión: lo que habilita la ley de desarrollo (art. 55.1)

El art. 55 no dice en qué medida cede cada derecho. Lo concreta la LO 4/1981, de los estados de
alarma, excepción y sitio: sus arts. 16 a 23 describen las potestades que la Autoridad gubernativa
puede ejercer cuando la autorización del Congreso comprende la suspensión de un derecho, y su
art. 32.3 añade, para el estado de sitio, la suspensión de las garantías del detenido del art. 17.3.
`potestadesPorDerecho` es esa tabla: no atribuye potestades al texto constitucional, sino que registra
las que la ley habilita. -/

/-- [CE 55.1] Potestades que la ley de desarrollo habilita al suspenderse un derecho. -/
inductive Potestad where
  /-- Detención por la Autoridad gubernativa de hasta diez días (LO 4/1981, art. 16.1). -/
  | detencionHastaDiezDias
  /-- Inspecciones y registros domiciliarios (LO 4/1981, art. 17.1). -/
  | registrosDomiciliarios
  /-- Intervención de toda clase de comunicaciones (LO 4/1981, art. 18.1). -/
  | intervencionDeComunicaciones
  /-- Prohibir la circulación, exigir identificación y delimitar zonas de seguridad (LO 4/1981,
  art. 20). -/
  | limitacionesALaCirculacion
  /-- Suspender publicaciones, emisiones y representaciones, y secuestrarlas, sin censura previa
  (LO 4/1981, art. 21). -/
  | suspensionDePublicaciones
  /-- Someter a autorización previa, prohibir o disolver reuniones y manifestaciones (LO 4/1981,
  art. 22). -/
  | prohibicionDeReuniones
  /-- Prohibir las huelgas y las medidas de conflicto colectivo (LO 4/1981, art. 23). -/
  | prohibicionDeHuelga
  /-- En estado de sitio, suspender las garantías jurídicas del detenido del art. 17.3 (LO 4/1981,
  art. 32.3). -/
  | suspensionDeGarantiasDelDetenido
  deriving Repr, DecidableEq

/-- [CE 55.1] Potestades que la LO 4/1981 habilita al suspenderse cada derecho; vacío cuando la ley no
habilita ninguna. -/
def potestadesPorDerecho (d : Derecho) : List Potestad :=
  match d.articulo, d.apartado with
  | 17, some 3 => [.suspensionDeGarantiasDelDetenido]
  | 17, _ => [.detencionHastaDiezDias]
  | 18, some 2 => [.registrosDomiciliarios]
  | 18, some 3 => [.intervencionDeComunicaciones]
  | 19, _ => [.limitacionesALaCirculacion]
  | 21, _ => [.prohibicionDeReuniones]
  | 28, some 2 => [.prohibicionDeHuelga]
  | 37, some 2 => [.prohibicionDeHuelga]
  | 20, _ =>
    if (d.apartado == some 1 ∧ (d.letra == some 'a' ∨ d.letra == some 'd')) ∨ d.apartado == some 5
    then [.suspensionDePublicaciones] else []
  | _, _ => []

/-- Suspendido el artículo 17, la ley habilita la detención de hasta diez días ([CE 55.1]). -/
example : potestadesPorDerecho { articulo := 17 } = [.detencionHastaDiezDias] := by decide
/-- Suspendido el 18.3, la intervención de comunicaciones. -/
example : potestadesPorDerecho { articulo := 18, apartado := some 3 } =
    [.intervencionDeComunicaciones] := by decide
/-- Suspendido el 20.1.a, la suspensión de publicaciones y emisiones. -/
example : potestadesPorDerecho { articulo := 20, apartado := some 1, letra := some 'a' } =
    [.suspensionDePublicaciones] := by decide
/-- Suspendido el 17.3 (solo cabe en el estado de sitio), las garantías del detenido. -/
example : potestadesPorDerecho { articulo := 17, apartado := some 3 } =
    [.suspensionDeGarantiasDelDetenido] := by decide
/-- El 18.1 no está en la lista del art. 55.1 y la ley no habilita nada por su suspensión. -/
example : potestadesPorDerecho { articulo := 18, apartado := some 1 } = [] := by decide

/-- Cada derecho de la lista del art. 55.1 tiene al menos una potestad en la ley de desarrollo
([CE 55.1], LO 4/1981, arts. 16 a 23 y 32.3). -/
theorem la_lista_tiene_potestades :
    listaSuspendibles.all (fun d => !(potestadesPorDerecho d).isEmpty) = true := by
  decide

/-- Ningún derecho fuera de la lista del art. 55.1 tiene potestad asociada: la tabla de la ley solo
alcanza a los derechos que la Constitución permite suspender ([CE 55.1]). -/
theorem solo_la_lista_tiene_potestad :
    ((List.range 46).flatMap (fun i => preceptosDe (i + 10))).all (fun p =>
      (potestadesPorDerecho (dePrecepto p)).isEmpty == !(suspendible (dePrecepto p))) = true := by
  decide

/-- Las garantías del detenido del art. 17.3 solo las habilita el estado de sitio: en el de excepción
el derecho no es suspendible y la tabla no da potestad alguna sobre él ([CE 55.1], LO 4/1981,
art. 32.3). -/
theorem las_garantias_del_detenido_solo_en_sitio :
    suspendibleEn .excepcion { articulo := 17, apartado := some 3 } = false ∧
      suspendibleEn .sitio { articulo := 17, apartado := some 3 } = true ∧
      potestadesPorDerecho { articulo := 17, apartado := some 3 } =
        [.suspensionDeGarantiasDelDetenido] := by
  decide

/-- La suspensión del derecho de huelga habilita prohibirla; la de la libertad sindical no está en la
lista y no habilita nada ([CE 55.1], LO 4/1981 art. 23). -/
theorem la_huelga_si_la_sindical_no :
    potestadesPorDerecho { articulo := 28, apartado := some 2 } = [.prohibicionDeHuelga] ∧
      potestadesPorDerecho { articulo := 28, apartado := some 1 } = [] := by
  decide

/-! ## Suspensión individual (art. 55.2) -/

/-- [CE 55.2] Una ley orgánica puede permitir suspender de forma individual los derechos de los arts.
17.2, 18.2 y 18.3, para personas determinadas y en relación con investigaciones por bandas armadas o
elementos terroristas. -/
def suspendibleIndividualmente (p : Precepto) : Bool :=
  (p == { articulo := 17, apartado := some 2 }) ||
  (p == { articulo := 18, apartado := some 2 }) ||
  (p == { articulo := 18, apartado := some 3 })

/-- Suspensión individual acordada al amparo del art. 55.2. -/
structure SuspensionIndividual where
  /-- Derecho suspendido. -/
  precepto : Precepto
  /-- Norma que la habilita: «una ley orgánica». -/
  norma : TipoNorma
  /-- La ley determina la forma y los casos. -/
  formaYcasos : Bool
  /-- «Con la necesaria intervención judicial». -/
  intervencionJudicial : Bool
  /-- «Y el adecuado control parlamentario». -/
  controlParlamentario : Bool
  /-- Para personas determinadas, no de forma general. -/
  personaDeterminada : Bool
  /-- En relación con investigaciones por bandas armadas o elementos terroristas. -/
  investigacionTerrorismo : Bool
  deriving Repr, DecidableEq

/-- [CE 55.2] La suspensión individual es válida si el derecho está en la lista del precepto, la
habilita una ley orgánica y concurren todos los requisitos. -/
def SuspensionIndividual.Valida (s : SuspensionIndividual) : Prop :=
  suspendibleIndividualmente s.precepto = true ∧ s.norma = .leyOrganica ∧ s.formaYcasos = true ∧
  s.intervencionJudicial = true ∧ s.controlParlamentario = true ∧ s.personaDeterminada = true ∧
  s.investigacionTerrorismo = true

instance (s : SuspensionIndividual) : Decidable s.Valida := inferInstanceAs (Decidable (_ ∧ _))

/-- Suspensión individual del art. 17.2 conforme con el art. 55.2. -/
def suspensionConforme : SuspensionIndividual where
  precepto := { articulo := 17, apartado := some 2 }
  norma := .leyOrganica
  formaYcasos := true
  intervencionJudicial := true
  controlParlamentario := true
  personaDeterminada := true
  investigacionTerrorismo := true

example : suspensionConforme.Valida := by decide

/-- Sin intervención judicial no hay suspensión individual válida. -/
example : ¬ ({ suspensionConforme with intervencionJudicial := false }).Valida := by decide

/-- Sin control parlamentario tampoco. -/
example : ¬ ({ suspensionConforme with controlParlamentario := false }).Valida := by decide

/-- Una ley ordinaria no basta: el art. 55.2 exige ley orgánica. -/
example : ¬ ({ suspensionConforme with norma := .leyOrdinaria }).Valida := by decide

/-- El art. 17.3 no puede suspenderse individualmente, aunque la ley orgánica lo pretenda y concurran
todos los requisitos. -/
example : ¬ ({ suspensionConforme with precepto := { articulo := 17, apartado := some 3 } }).Valida :=
  by decide

/-- La suspensión individual se dirige a personas determinadas: una suspensión general no encaja en
el art. 55.2. -/
example : ¬ ({ suspensionConforme with personaDeterminada := false }).Valida := by decide

/-- Sin la necesaria intervención judicial no hay suspensión individual válida. -/
theorem sin_intervencion_judicial_no_hay_suspension (s : SuspensionIndividual)
    (h : s.intervencionJudicial = false) : ¬ s.Valida := by
  simp [SuspensionIndividual.Valida, h]

/-- Los únicos derechos suspendibles individualmente en todo el Título I son el 17.2, el 18.2 y el
18.3. -/
theorem lista_individual :
    ((List.range 46).flatMap (fun i => preceptosDe (i + 10))).all (fun p =>
      (suspendibleIndividualmente p ==
        ((p == { articulo := 17, apartado := some 2 }) ||
         (p == { articulo := 18, apartado := some 2 }) ||
         (p == { articulo := 18, apartado := some 3 })))) = true := by
  decide

/-- Lo que el art. 55.2 permite suspender de forma individual también está en la lista del art. 55.1,
que es la que opera en estado de excepción y de sitio. -/
theorem individual_tambien_en_la_lista :
    ((List.range 46).flatMap (fun i => preceptosDe (i + 10))).all (fun p =>
      !(suspendibleIndividualmente p) || suspendible (dePrecepto p)) = true := by
  decide

/-- Uso de las facultades que la ley orgánica del art. 55.2 reconoce. -/
inductive UsoFacultades where
  | justificado
  | injustificado
  | abusivo
  deriving Repr, DecidableEq

/-- [CE 55.2] La utilización injustificada o abusiva de las facultades produce responsabilidad
penal, como violación de los derechos y libertades reconocidos por las leyes. -/
def UsoFacultades.ResponsabilidadPenal : UsoFacultades → Prop
  | .justificado => False
  | .injustificado => True
  | .abusivo => True

instance (u : UsoFacultades) : Decidable (UsoFacultades.ResponsabilidadPenal u) := by
  cases u
  · exact inferInstanceAs (Decidable False)
  · exact inferInstanceAs (Decidable True)
  · exact inferInstanceAs (Decidable True)

/-- El uso justificado no genera responsabilidad penal. -/
example : ¬ UsoFacultades.ResponsabilidadPenal .justificado := by decide

/-- El uso abusivo sí. -/
example : UsoFacultades.ResponsabilidadPenal .abusivo := by decide

/-- El uso injustificado también. -/
example : UsoFacultades.ResponsabilidadPenal .injustificado := by decide

/-- Toda utilización de las facultades del art. 55.2 que no sea justificada produce responsabilidad
penal. -/
theorem uso_no_justificado_penal (u : UsoFacultades) (h : u ≠ .justificado) :
    UsoFacultades.ResponsabilidadPenal u := by
  cases u <;> simp_all [UsoFacultades.ResponsabilidadPenal]

end LeyEspanola.CE.TituloI.Capitulo5
