import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.Fuentes
import LeyEspanola.CE.Estructura
import LeyEspanola.CE.TituloVIII
import LeyEspanola.CE.TituloIX

/-!
# Título VI. Del Poder Judicial (arts. 117-127)

Se formaliza:
* quién administra justicia y quién ejerce la potestad jurisdiccional, y qué funciones pueden
  ejercer los Juzgados y Tribunales ([CE 117.1], [CE 117.3], [CE 117.4]);
* las medidas que pueden adoptarse sobre un Juez o Magistrado ([CE 117.2]);
* el ámbito de la jurisdicción militar y la prohibición de los Tribunales de excepción ([CE 117.5],
  [CE 117.6]);
* el deber de cumplir las resoluciones firmes y las que la ley declara ejecutables, y el deber de
  colaborar ([CE 118]);
* la justicia gratuita ([CE 119]);
* la publicidad de las actuaciones y la motivación de las sentencias ([CE 120.1], [CE 120.3]);
* la indemnización por error judicial o funcionamiento anormal ([CE 121]);
* la reserva de ley orgánica sobre el poder judicial, el Consejo como órgano de gobierno y la
  composición del Consejo General del Poder Judicial con sus veinte vocales ([CE 122.1], [CE 122.2],
  [CE 122.3]);
* la superioridad del Tribunal Supremo y el nombramiento de su Presidente ([CE 123.1], [CE 123.2]);
* los principios de actuación del Ministerio Fiscal, la ley de su estatuto y el nombramiento del
  Fiscal General del Estado ([CE 124.2], [CE 124.3], [CE 124.4]);
* la participación de los ciudadanos en la Administración de Justicia ([CE 125]);
* la dependencia de la policía judicial ([CE 126]);
* las incompatibilidades de Jueces, Magistrados y Fiscales ([CE 127.1], [CE 127.2]).

Interpretaciones:
* El art. 117.1 proclama que la justicia emana del pueblo y enumera los atributos de Jueces y
  Magistrados (independientes, inamovibles, responsables y sometidos únicamente al imperio de la
  ley). Se formaliza el reparto de la función («se administra ... por Jueces y Magistrados
  integrantes del poder judicial»); la proclamación queda fuera. La inamovilidad se desarrolla en
  el art. 117.2 y la independencia personal, también en el art. 117.2 y en el art. 127; el art. 117.5
  se refiere a la unidad jurisdiccional, no a la independencia.
  Caso: un Juez trasladado sin causa legal: el art. 117.2 lo impide; que «la justicia emane del
  pueblo» no cambia ningún caso, porque no tiene regla comprobable.
  Fuente: Sinopsis del art. 117 (https://constitucion.congreso.es/detalle-articulo?numero=117): la
  legitimación democrática no implica elección popular, la inamovilidad «garantiza la independencia
  personal» y exige causas y procedimiento legales; la independencia y la responsabilidad se
  desarrollan en la LOPJ. Sinopsis del art. 127
  (https://constitucion.congreso.es/detalle-articulo?numero=127): las incompatibilidades son «una
  derivación directa del principio de independencia judicial».
* El art. 117.3 atribuye la potestad jurisdiccional a los Juzgados y Tribunales. El Juez o Magistrado
  la ejerce como integrante del órgano, de modo que el modelo se la atribuye también a él; la
  exclusividad se comprueba frente al Gobierno, al Fiscal y a los particulares.
  Caso: el juez titular de un Juzgado de Instrucción dicta un auto: ejerce la potestad
  jurisdiccional; un Fiscal que archiva una denuncia, no, porque «promueve la acción de la justicia»
  (art. 124.1).
  Fuente: Sinopsis del art. 117 (https://constitucion.congreso.es/detalle-articulo?numero=117): la
  exclusividad significa «que los Jueces y Magistrados sean los únicos que juzguen y hagan ejecutar lo
  juzgado, sin injerencias de los otros poderes del Estado» (STC 265/1988).
* «Más de quince años de ejercicio» (arts. 122.3 y 159.2) se modela como `anios > 15`: quince años
  justos no bastan.
  Caso: una abogada con quince años justos de ejercicio propuesta por el Senado no puede ser vocal del
  Consejo; con dieciséis, sí.
  Fuente: Sinopsis del art. 122
  (https://constitucion.congreso.es/detalle-articulo?numero=122): se exigen «más de» (no «al menos»)
  quince años de ejercicio.
* En el art. 124.3, «la ley» es una ley estatal, orgánica u ordinaria —el estatuto orgánico del
  Ministerio Fiscal es una ley ordinaria, la Ley 50/1981— o un decreto legislativo: ni el reglamento
  ni la ley autonómica. Lo primero lo respalda la Sinopsis, que dice que la reserva «elimina la
  clásica capacidad gubernamental de regulación de su organización y funcionamiento»; lo segundo, que
  la intervención del Fiscal en los procesos es «legislación procesal» del Estado (STC 341/2005, según
  la Sinopsis, art. 149.1.6.ª; el modelo usa además `TituloVIII.alcance149
  .administracionDeJusticia`, art. 149.1.5.ª). El decreto legislativo entra porque el art. 82.1 CE
  solo veda la delegación legislativa sobre las materias del art. 81, y el estatuto del Ministerio
  Fiscal no es materia de ley orgánica: la 50/1981 es ordinaria, de modo que las Cortes pueden delegar
  en el Gobierno su regulación. Del decreto-ley, que no es norma delegada sino de dictado propio, no
  se sigue lo mismo: si puede regular aspectos singulares del estatuto es el criterio
  `decretoLeyPuedeRegularAspectosSingularesDelEstatutoFiscal`.
  Caso: un real decreto legislativo que refunde la Ley 50/1981 regula el estatuto fiscal; un
  decreto-ley que cambia un plazo de traslado de la carrera fiscal, con la lectura adoptada —la que
  rige— no vale y, si se admitieran los «aspectos accidentales o singulares» de la STC 60/1986, FJ 2,
  podría valer.
  Fuente: Sinopsis del art. 124
  (https://constitucion.congreso.es/detalle-articulo?numero=124): la reserva de ley «elimina la
  clásica capacidad gubernamental de regulación de su organización y funcionamiento», no dice si la
  ley ha de ser orgánica u ordinaria, cita la Ley 50/1981 sin calificarla de orgánica y no trata ni el
  decreto-ley ni el decreto legislativo; cita la STC 341/2005 sobre el art. 149.1.6.ª. Art. 82.1 CE,
  que excluye de la delegación las materias del art. 81. Sinopsis del art. 86
  (https://constitucion.congreso.es/detalle-articulo?numero=86), que resume la STC 60/1986, FJ 2: el
  decreto-ley no puede tocar los «elementos estructurales esenciales» de las instituciones básicas,
  pero sí sus aspectos accidentales.
* [CE 127.2] En el art. 127.2, «la ley» es la ley orgánica del poder judicial: el art. 122.1 le reserva el
  estatuto jurídico de los Jueces y Magistrados y el art. 122.2, el régimen de incompatibilidades de
  los miembros del Consejo. Tampoco vale aquí la ley autonómica: la organización judicial es
  competencia exclusiva del Estado (`TituloVIII.alcance149`, art. 149.1.5.ª). La identificación con la
  LOPJ se apoya en esos dos apartados y en la práctica (LOPJ, arts. 389 a 397); la Sinopsis sitúa la
  concreción del régimen en la LOPJ «cumpliendo el mandato de la Constitución», pero no lo deduce del
  art. 122.1 ni trata el rango. El modelo solo la aplica a los miembros del poder judicial: los Fiscales
  tienen su régimen de incompatibilidades en el EOMF (art. 57), que desarrolla el estatuto del art. 124.3.
  Caso: una ley autonómica que permitiera a los Jueces destinados en su territorio ser asesores de la
  Comunidad no vale; tampoco un decreto-ley ni una ley ordinaria estatal.
  Fuente: CE 122.1 y 122.2; Sinopsis del art. 127
  (https://constitucion.congreso.es/detalle-articulo?numero=127): las incompatibilidades judiciales
  están en los arts. 389-397 de la LOPJ y las de los Fiscales en el art. 57 del EOMF, y el comentario
  no identifica la ley del art. 127.2 con el art. 122.1 ni menciona leyes autonómicas.
* En el art. 125 se formalizan tres reglas: el Jurado solo cabe en procesos penales —los de la
  jurisdicción militar también lo son (art. 117.5)—; su forma y los procesos en que cabe los
  determina una norma con rango de ley («que la ley determine»), de modo que no basta un reglamento;
  y solo son Tribunales consuetudinarios y tradicionales los que la ley reconoce expresamente, que
  han de ejercer funciones jurisdiccionales y no arbitrales.
  Caso: un reglamento que creara un Jurado para juzgar homicidios no vale, y una ley que lo creara
  para pleitos civiles tampoco; una ley que lo extendiera a un delito castrense no chocaría con el
  art. 125, y el Consulado de la Lonja de Valencia no es Tribunal consuetudinario aunque se presente
  como tal.
  Fuente: CE 125; Sinopsis del art. 125
  (https://constitucion.congreso.es/detalle-articulo?numero=125): el Jurado es una institución penal
  («en la forma y con respecto a aquellos procesos penales que la ley determine») y la desarrolla la
  LO 5/1995; el art. 125 «constituye una excepción al principio de unidad jurisdiccional del artículo
  117 CE, por lo que su interpretación debe ser estricta y vinculada a los supuestos expresamente
  reconocidos por la ley», y el ATC 5/1986 negó ese carácter al Consulado de la Lonja por tener
  «funciones arbitrales y no jurisdiccionales». LOPJ 19.2 a 19.6 (fuentes/es/BOE-A-1985-12666.md).
  Lo castrense es penal: el preámbulo de la LO 4/1987 (BOE-A-1987-16791) funda «la tradicional
  composición mixta de los Tribunales castrenses de técnicos en derecho y profesionales de las Armas»
  en que «tiene también su respaldo constitucional en la Institución del Jurado», y la LO 5/1995 fija
  la competencia del Jurado en su art. 1.1 y 1.3 —«institución para la participación de los ciudadanos
  en la Administración de Justicia», con el juicio «solo en el ámbito de la Audiencia Provincial» y en
  los Tribunales del aforamiento—, de modo que la exclusión del proceso penal militar es decisión del
  legislador, no del art. 125.
* En el art. 125 la acción popular la ejercen los ciudadanos: la ley la reserva a los españoles
  (LOPJ 19.1) y la STC 53/1983 extiende «ciudadanos españoles» a las personas jurídicas. Fuera de lo
  penal el ordenamiento no la reconoce en sentido estricto —hay legitimación por intereses legítimos
  colectivos (art. 7.3 LOPJ, art. 19 LJCA)— y su exclusión en el procedimiento penal militar no
  vulnera el art. 125 (STC 64/1999).
  Caso: un ciudadano francés no puede ejercer la acción popular por un delito cometido en España, y
  una asociación española sí; el modelo no admite al extranjero.
  Fuente: Sinopsis del art. 125
  (https://constitucion.congreso.es/detalle-articulo?numero=125): «Están legitimados para concurrir
  como acción popular todos los ciudadanos españoles ... Queda excluida la acción popular para los
  ciudadanos extranjeros, que solo podrán comparecer en el proceso cuando sean parte ofendida por el
  delito»; la STC 53/1983 entiende la expresión «ciudadanos españoles» referida «tanto a personas
  físicas como a personas jurídicas»; la STC 64/1999, de 26 de abril (BOE-T-1999-12200), desestimó el
  amparo de una asociación a la que un Tribunal Militar Territorial había denegado intervenir como
  acusación popular en un procedimiento penal militar: la exclusión legal de la acción popular en ese
  ámbito no vulnera el art. 125. LOPJ 19.1 y LECrim 101 y 270.
* En el art. 126 se formaliza la dependencia: en las funciones de averiguación del delito y
  descubrimiento y aseguramiento del delincuente solo pueden dirigir la actuación policial los
  Jueces, los Tribunales y el Ministerio Fiscal, y no el Gobierno; las demás funciones policiales no
  son de policía judicial y el precepto no las regula (su dependencia es la del art. 104.1). La
  cláusula «en los términos que la ley establezca» se refiere a la dependencia y a las funciones del
  precepto, no a las demás: la organización de las unidades y el régimen jurídico de sus miembros los
  fija una norma con rango de ley (LOPJ 548.2).
  Caso: el Ministro del Interior no puede ordenar a una unidad de policía judicial que deje de
  averiguar un delito; puede aprobar por reglamento el uniforme de esas unidades, pero no su
  organización ni los medios de selección y régimen de sus miembros, que exigen ley.
  Fuente: Sinopsis del art. 126
  (https://constitucion.congreso.es/detalle-articulo?numero=126): el precepto busca «garantizar la
  dependencia funcional directa de la policía judicial de los órganos jurisdiccionales, así como de
  la Fiscalía del Estado ... y, por ende, la independencia de cualquier otro poder, singularmente del
  Ejecutivo»; la policía judicial «no forma parte del Poder Judicial» y es «una institución
  administrativa, dependiente orgánicamente -que no funcionalmente- del Ministerio del Interior»; y la
  referencia constitucional «se limita a marcar su dependencia orgánica y funcional, remitiendo para
  el detalle de todos estos aspectos a la ley». LOPJ 547, 548.1 y 548.2 y 550.1
  (fuentes/es/BOE-A-1985-12666.md); LOFCS 29 a 36 (BOE-A-1986-6859).

Simplificaciones:
* «Asegurar la total independencia» (art. 127.2) se reduce a un dato booleano: la Constitución no
  dice cómo se comprueba.
  Caso: una ley orgánica que permitiera a los Jueces dar clase remunerada sin límite: con el booleano
  `aseguraLaIndependencia := true` el modelo la da por válida, y no hay manera de contrastarlo con los
  datos.
  Es una simplificación de modelado: lo que asegura la independencia es el régimen de la LOPJ (arts.
  389 y ss., fuentes/es/BOE-A-1985-12666.md), que no cabe reproducir entero, y el modelo recibe como
  dato si la ley orgánica de que se trate lo cumple.
  Fuente: Sinopsis del art. 127 (https://constitucion.congreso.es/detalle-articulo?numero=127), que
  sitúa el régimen de incompatibilidades en la LOPJ; LOPJ, art. 389 («El cargo de Juez o Magistrado es
  incompatible [...] 5.º Con todo empleo, cargo o profesión retribuida, salvo la docencia o
  investigación jurídica»), que es el contenido concreto de esa garantía.
* El art. 122.3 exige que los ocho vocales de las Cámaras sean «de reconocida competencia» y que los
  doce sean «de todas las categorías judiciales». Ninguna de las dos cosas es un dato comprobable con
  los que el precepto maneja: la primera no se modela, y la segunda se modela como «es Juez o
  Magistrado», sin reparto por categorías. La Sinopsis no impone ese reparto, y la LOPJ deja la
  candidatura abierta a cualquier Juez o Magistrado en servicio activo que aporte el aval de
  veinticinco compañeros o el de una asociación judicial (art. 574.1). La mayoría de tres quintos
  que el modelo pide a los ocho vocales de las Cámaras la extiende la ley a los seis judiciales: la
  Constitución solo la fija para los ocho, pero la LOPJ la exige para los diez vocales que elige cada
  Cámara, cuatro juristas y seis judiciales (art. 567.2), y los Reglamentos la aplican a esas
  propuestas (Reglamento del Congreso, arts. 204.4-6 y 205.2.d; Reglamento del Senado, arts. 184.6 y
  186.2).
  Caso: los doce vocales judiciales son todos Magistrados del Supremo: el modelo lo da por válido,
  porque no hay reparto por categorías; si ese reparto fuera una regla comprobable del precepto, no.
  Fuente: Sinopsis del art. 122
  (https://constitucion.congreso.es/detalle-articulo?numero=122): los doce son «designados en los
  términos que establezca la LOPJ» y el comentario no impone reparto por categorías; Reglamento del
  Congreso, arts. 204.4, 204.5, 204.6 y 205.2, y Reglamento del Senado, art. 184.6.
* El art. 117.1 menciona la responsabilidad de Jueces y Magistrados sin fijar su régimen; queda
  fuera.
  Caso: un Juez que dicta una resolución arbitraria responde disciplinaria o penalmente según la LOPJ,
  no según el art. 117.1: el modelo no formaliza esa responsabilidad.
  Fuente: Sinopsis del art. 117 (https://constitucion.congreso.es/detalle-articulo?numero=117): el
  comentario menciona los atributos del apartado y los desarrolla después, en la LOPJ; no fija un
  régimen de responsabilidad en la Constitución.

No formalizado:
- [CE 117.5] no formalizado: el principio de unidad jurisdiccional, base de la organización y funcionamiento de los Tribunales, no fija por sí solo una regla sobre datos; se formaliza la segunda frase, el ámbito de la jurisdicción militar.
- [CE 120.2] no formalizado: manda que el procedimiento sea «predominantemente oral», sin fijar una regla comprobable; su concreción corresponde a las leyes de procedimiento.
- [CE 124.1] no formalizado: enumera la misión y los fines del Ministerio Fiscal y su modo de actuación (de oficio o a petición de los interesados) sin fijar una regla comprobable: son fines y un modo de actuación sin sujeto, plazo ni condición; las reglas del Ministerio Fiscal con dato (órganos, principios, nombramiento del Fiscal General) están en los apartados 2 a 4.
-/

namespace LeyEspanola.CE.TituloVI

open LeyEspanola

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 124.3: «la ley regulará el estatuto orgánico del Ministerio Fiscal». El criterio no alcanza
  al decreto legislativo, que el modelo admite siempre porque la delegación del art. 82.1 CE solo está
  vedada para las materias del art. 81 y este estatuto es de ley ordinaria: la bifurcación es la del
  decreto-ley. `false` = el decreto-ley no puede regularlo, porque la reserva se entiende de ley formal
  y el decreto-ley no puede tocar los elementos estructurales de las instituciones básicas (lectura
  adoptada); `true` = sí puede regular «aspectos accidentales o singulares» de ese estatuto (STC
  60/1986, FJ 2).
  Caso: un decreto-ley que cambia un plazo de traslado de la carrera fiscal: con la lectura adoptada
  no vale; con la otra, podría valer por ser un aspecto singular.
  Fuente: Sinopsis del art. 124 (https://constitucion.congreso.es/detalle-articulo?numero=124): la
  reserva de ley «elimina la clásica capacidad gubernamental de regulación de su organización y
  funcionamiento» y no trata el decreto-ley; Sinopsis del art. 86
  (https://constitucion.congreso.es/detalle-articulo?numero=86), que resume la STC 60/1986, FJ 2: el
  decreto-ley no puede regular los «elementos estructurales esenciales», pero sí los aspectos
  accidentales. -/
  decretoLeyPuedeRegularAspectosSingularesDelEstatutoFiscal : Bool := false

/-! ## Quién administra justicia y quién ejerce la jurisdicción (art. 117) -/

/-- Sujetos que el Título VI pone en relación con la función jurisdiccional. -/
inductive SujetoJurisdiccional where
  | juzgado
  | tribunal
  | juezOMagistrado
  | fiscal
  | gobierno
  | particular
  deriving Repr, DecidableEq

/-- [CE 117.1] La justicia se administra «en nombre del Rey por Jueces y Magistrados integrantes
del poder judicial». Quedan fuera de la declaración la proclamación de que emana del pueblo y los
atributos que el precepto anuncia (independencia, inamovilidad, responsabilidad y sujeción
únicamente al imperio de la ley): la inamovilidad se desarrolla en el art. 117.2 y la
independencia personal, también en el art. 117.2 y en el art. 127; el art. 117.5 se refiere a la
unidad jurisdiccional, no a la independencia. -/
def AdministraJusticia : SujetoJurisdiccional → Prop
  | .juezOMagistrado => True
  | _ => False

instance : DecidablePred AdministraJusticia := fun s => by
  cases s <;> simp only [AdministraJusticia] <;> infer_instance

example : AdministraJusticia .juezOMagistrado := by decide
example : ¬ AdministraJusticia .gobierno := by decide

/-- El Ministerio Fiscal promueve la acción de la justicia, pero no la administra: no es órgano
jurisdiccional ([CE 117.1]). -/
theorem el_fiscal_no_administra_justicia : ¬ AdministraJusticia .fiscal := by decide

/-- [CE 117.3] La potestad jurisdiccional, juzgando y haciendo ejecutar lo juzgado, corresponde
exclusivamente a los Juzgados y Tribunales determinados por las leyes. Interpretación: el Juez o
Magistrado la ejerce como integrante del órgano (art. 117.1), de modo que el modelo se la atribuye
también a él; la exclusividad se comprueba frente al Gobierno, al Fiscal y a los particulares.
Caso: el juez titular de un Juzgado de Instrucción dicta un auto: ejerce la potestad jurisdiccional; un
Fiscal que archiva una denuncia, no.
Fuente: Sinopsis del art. 117 (https://constitucion.congreso.es/detalle-articulo?numero=117): la
exclusividad significa «que los Jueces y Magistrados sean los únicos que juzguen y hagan ejecutar lo
juzgado, sin injerencias de los otros poderes del Estado» (STC 265/1988); el Fiscal «promueve la acción
de la justicia» (CE 124.1). -/
def EjercePotestadJurisdiccional : SujetoJurisdiccional → Prop
  | .juzgado => True
  | .tribunal => True
  | .juezOMagistrado => True
  | _ => False

instance : DecidablePred EjercePotestadJurisdiccional := fun s => by
  cases s <;> simp only [EjercePotestadJurisdiccional] <;> infer_instance

example : EjercePotestadJurisdiccional .tribunal := by decide
example : EjercePotestadJurisdiccional .juezOMagistrado := by decide
example : ¬ EjercePotestadJurisdiccional .particular := by decide

/-- El Gobierno no ejerce la potestad jurisdiccional ([CE 117.3]). -/
theorem el_gobierno_no_juzga : ¬ EjercePotestadJurisdiccional .gobierno := by decide

/-- La potestad jurisdiccional sólo la ejercen los Juzgados y Tribunales y los Jueces y Magistrados que
los integran: ni el Gobierno, ni el Fiscal, ni los particulares ([CE 117.3]). -/
theorem la_potestad_es_exclusiva_de_jueces_y_tribunales (s : SujetoJurisdiccional)
    (hj : s ≠ .juzgado) (ht : s ≠ .tribunal) (hm : s ≠ .juezOMagistrado) :
    ¬ EjercePotestadJurisdiccional s := by
  cases s <;> simp_all [EjercePotestadJurisdiccional]

/-- Funciones que pueden ejercer los Juzgados y Tribunales. -/
inductive FuncionJudicial where
  /-- Art. 117.3. -/
  | juzgar
  /-- Art. 117.3. -/
  | hacerEjecutarLoJuzgado
  /-- Art. 117.4: atribuida expresamente por ley en garantía de cualquier derecho. -/
  | atribuidaPorLeyEnGarantiaDeUnDerecho
  /-- Cualquier otra. -/
  | otraFuncion
  deriving Repr, DecidableEq

/-- [CE 117.4] Los Juzgados y Tribunales no ejercen más funciones que las del art. 117.3 y las que
expresamente les atribuya una ley en garantía de cualquier derecho. -/
def FuncionAdmisible : FuncionJudicial → Prop
  | .otraFuncion => False
  | _ => True

instance : DecidablePred FuncionAdmisible := fun f => by
  cases f <;> simp only [FuncionAdmisible] <;> infer_instance

example : FuncionAdmisible .atribuidaPorLeyEnGarantiaDeUnDerecho := by decide
example : ¬ FuncionAdmisible .otraFuncion := by decide

/-! ## Separación, suspensión, traslado y jubilación (art. 117.2) -/

/-- Medidas que pueden adoptarse sobre un Juez o Magistrado. -/
inductive MedidaSobreJuez where
  | separacion
  | suspension
  | traslado
  | jubilacion
  deriving Repr, DecidableEq

/-- Una medida concreta sobre un Juez o Magistrado y sus presupuestos legales. -/
structure MedidaJudicial where
  clase : MedidaSobreJuez
  /-- ¿Concurre alguna de las causas previstas en la ley? -/
  causaPrevistaEnLey : Bool := false
  /-- ¿Se han observado las garantías previstas en la ley? -/
  garantiasPrevistasEnLey : Bool := false
  deriving Repr, DecidableEq

/-- [CE 117.2] Los Jueces y Magistrados no pueden ser separados, suspendidos, trasladados ni
jubilados sino por alguna de las causas y con las garantías previstas en la ley. -/
def MedidaJudicial.Admisible (m : MedidaJudicial) : Prop :=
  m.causaPrevistaEnLey = true ∧ m.garantiasPrevistasEnLey = true

instance (m : MedidaJudicial) : Decidable m.Admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

example : MedidaJudicial.Admisible ⟨.jubilacion, true, true⟩ := by decide
example : ¬ MedidaJudicial.Admisible ⟨.separacion, false, true⟩ := by decide

/-- Sin causa legal no cabe ninguna de las cuatro medidas: la inamovilidad no depende de la clase
de medida ([CE 117.2]). -/
theorem ninguna_medida_sin_causa_legal (m : MedidaJudicial) (h : m.causaPrevistaEnLey = false) :
    ¬ m.Admisible := by
  simp [MedidaJudicial.Admisible, h]

/-- Sin las garantías legales tampoco, aunque concurra la causa ([CE 117.2]). -/
theorem ninguna_medida_sin_garantias (m : MedidaJudicial)
    (h : m.garantiasPrevistasEnLey = false) : ¬ m.Admisible := by
  simp [MedidaJudicial.Admisible, h]

/-! ## Jurisdicción militar y Tribunales de excepción (arts. 117.5 y 117.6) -/

/-- Asunto y coyuntura a efectos de la jurisdicción militar. -/
structure AsuntoMilitar where
  /-- ¿Es un asunto del ámbito estrictamente castrense? -/
  castrense : Bool := false
  /-- Coyuntura del momento (estados del art. 116). -/
  coyuntura : Coyuntura := {}
  /-- ¿La declaración del estado de sitio sometió este delito a la jurisdicción militar? Es lo que
  decide el Congreso al declararlo. -/
  delitoSometidoPorLaDeclaracion : Bool := false
  deriving Repr, DecidableEq

/-- [CE 117.5] La jurisdicción militar se ejerce en el ámbito estrictamente castrense y en los
supuestos de estado de sitio. Interpretación: de los estados del art. 116 solo el de sitio habilita la
jurisdicción militar, y no la habilita para cualquier asunto: en el estado de sitio quedan sometidos a
ella solo los delitos que el Congreso determine en la declaración, de modo que el modelo lo exige con
el campo `delitoSometidoPorLaDeclaracion`. El principio de unidad jurisdiccional de la primera frase
figura en la lista «No formalizado» del módulo.
Caso: durante un estado de sitio, un civil comete un robo sin relación con el conflicto: si la
declaración del Congreso no incluyó ese delito, lo juzga la jurisdicción ordinaria y no la militar.
Fuente: LO 4/1981, art. 35: «en la declaración del estado de sitio el Congreso de los Diputados podrá
determinar los delitos que durante su vigencia quedan sometidos a la Jurisdicción Militar»; Sinopsis
del art. 117 (https://constitucion.congreso.es/detalle-articulo?numero=117), que limita lo castrense a
los delitos «exclusiva y estrictamente militares» y no menciona los estados de alarma ni de excepción.
-/
def JurisdiccionMilitarCompetente (a : AsuntoMilitar) : Prop :=
  a.castrense = true ∨
    (a.coyuntura.estado = some .sitio ∧ a.delitoSometidoPorLaDeclaracion = true)

instance (a : AsuntoMilitar) : Decidable (JurisdiccionMilitarCompetente a) :=
  inferInstanceAs (Decidable (_ ∨ _))

example : JurisdiccionMilitarCompetente { castrense := true } := by decide
example : ¬ JurisdiccionMilitarCompetente { castrense := false } := by decide
/-- En estado de sitio, el delito que la declaración del Congreso somete a la jurisdicción militar sí
cae en ella, aunque no sea castrense. -/
example :
    JurisdiccionMilitarCompetente
      { coyuntura := { estado := some .sitio }, delitoSometidoPorLaDeclaracion := true } := by
  decide
/-- El mismo estado de sitio, sin que la declaración incluya el delito: la jurisdicción militar no
alcanza a un civil que comete un robo sin relación con el conflicto (LO 4/1981, art. 35). -/
example :
    ¬ JurisdiccionMilitarCompetente { castrense := false, coyuntura := { estado := some .sitio } } :=
  by decide
/-- Ni el estado de alarma ni el de excepción habilitan la jurisdicción militar, aunque el delito esté
sometido por la declaración. -/
example :
    ¬ JurisdiccionMilitarCompetente
        { coyuntura := { estado := some .alarma }, delitoSometidoPorLaDeclaracion := true } := by
  decide

/-- Un asunto que no es castrense y no está sometido por la declaración del estado de sitio no puede
enjuiciarlo la jurisdicción militar ([CE 117.5]). -/
theorem asunto_ajeno_a_lo_castrense_no_es_de_la_jurisdiccion_militar (a : AsuntoMilitar)
    (hc : a.castrense = false)
    (h : a.coyuntura.estado ≠ some .sitio ∨ a.delitoSometidoPorLaDeclaracion = false) :
    ¬ JurisdiccionMilitarCompetente a := by
  rintro (h1 | ⟨h1, h2⟩)
  · rw [hc] at h1
    exact Bool.noConfusion h1
  · rcases h with he | hd
    · exact he h1
    · rw [hd] at h2
      exact Bool.noConfusion h2

/-- Clases de Tribunal que la Constitución menciona. -/
inductive ClaseTribunal where
  /-- Art. 117.3. -/
  | ordinario
  /-- Art. 117.5. -/
  | militar
  /-- Art. 125. -/
  | consuetudinarioTradicional
  /-- Art. 117.6. -/
  | excepcion
  deriving Repr, DecidableEq

/-- [CE 117.6] Se prohíben los Tribunales de excepción. Las demás clases que la Constitución
menciona (los ordinarios del art. 117.3, la jurisdicción militar del art. 117.5 y los Tribunales
consuetudinarios y tradicionales del art. 125) no están prohibidas. -/
def TribunalProhibido : ClaseTribunal → Prop
  | .excepcion => True
  | _ => False

instance : DecidablePred TribunalProhibido := fun t => by
  cases t <;> simp only [TribunalProhibido] <;> infer_instance

example : TribunalProhibido .excepcion := by decide
example : ¬ TribunalProhibido .militar := by decide

/-! ## Cumplimiento de resoluciones y colaboración (art. 118) -/

/-- Resolución judicial a efectos del deber de cumplimiento. -/
structure ResolucionJudicial where
  /-- ¿Es firme? -/
  firme : Bool := false
  /-- ¿Es ejecutable de acuerdo con las leyes aunque no haya ganado firmeza (p. ej. ejecución
  provisional, medidas cautelares o autos ejecutivos)? -/
  ejecutablePorLey : Bool := false
  deriving Repr, DecidableEq

/-- [CE 118] Es obligado cumplir las sentencias y demás resoluciones firmes de los Jueces y Tribunales,
y también las no firmes cuando las leyes disponen su ejecución.

Interpretación: el precepto declara obligatoria la resolución firme y no afirma que las demás no
deban cumplirse; el modelo recoge la ejecutabilidad legal en los términos literales del art. 17.2
LOPJ («hayan ganado firmeza o sean ejecutables de acuerdo con las leyes»).
Simplificación: no se modela el sujeto pasivo del deber, que alcanza a todas las personas y entidades
públicas y privadas (LOPJ art. 17.1).
Caso: una sentencia de primera instancia apelada cuya ejecución provisional acuerda el juez conforme
a la LEC es de obligado cumplimiento; un auto no firme sin habilitación legal de ejecución, no.
Fuente: CE 118; LOPJ, arts. 17.1 y 17.2 (fuentes/es/BOE-A-1985-12666.md); Sinopsis del art. 118
(https://constitucion.congreso.es/detalle-articulo?numero=118). -/
def DebeCumplirse (r : ResolucionJudicial) : Prop :=
  r.firme = true ∨ r.ejecutablePorLey = true

instance (r : ResolucionJudicial) : Decidable (DebeCumplirse r) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Momentos en que es exigible la colaboración con los Jueces y Tribunales. -/
inductive Colaboracion where
  /-- Art. 118. -/
  | enCursoDelProceso
  /-- Art. 118. -/
  | enLaEjecucionDeLoResuelto
  /-- Fuera de los dos momentos anteriores. -/
  | fueraDelProceso
  deriving Repr, DecidableEq

/-- [CE 118] La colaboración es exigible «en el curso del proceso y en la ejecución de lo
resuelto»; fuera de esos dos momentos el precepto no la impone. -/
def ColaboracionExigible : Colaboracion → Prop
  | .fueraDelProceso => False
  | _ => True

instance : DecidablePred ColaboracionExigible := fun c => by
  cases c <;> simp only [ColaboracionExigible] <;> infer_instance

example : DebeCumplirse ⟨true, false⟩ := by decide
example : DebeCumplirse ⟨false, true⟩ := by decide
example : ¬ DebeCumplirse ⟨false, false⟩ := by decide
example : ColaboracionExigible .enLaEjecucionDeLoResuelto := by decide
example : ¬ ColaboracionExigible .fueraDelProceso := by decide

/-- Una resolución firme obliga, sin que su contenido pueda discutirse por la vía de no cumplirla
([CE 118]). -/
theorem resolucion_firme_obliga (r : ResolucionJudicial) (h : r.firme = true) : DebeCumplirse r :=
  Or.inl h

/-- La resolución no firme cuya ejecución ordena la ley también se cumple: el art. 118 no agota el
deber en las firmes ([CE 118]). -/
theorem resolucion_no_firme_ejecutable_tambien_obliga (r : ResolucionJudicial)
    (h : r.ejecutablePorLey = true) : DebeCumplirse r := Or.inr h

/-! ## Justicia gratuita (art. 119) -/

/-- [CE 119] La justicia es gratuita cuando lo disponga la ley y, en todo caso, respecto de quienes
acrediten insuficiencia de recursos para litigar.

Interpretación: el art. 119 distingue un ámbito potestativo para el legislador y un núcleo
indisponible («en todo caso») para quienes acrediten insuficiencia de recursos; el modelo recibe
la acreditación como dato booleano (`insuficienciaAcreditada`) sin formalizar el procedimiento de
reconocimiento (Ley 1/1996 de asistencia jurídica gratuita).
Caso: un trabajador que acredita insuficiencia de recursos tiene derecho a justicia gratuita aunque
no exista previsión legal especial para su tipo de litigio; las víctimas de violencia de género la
tienen porque lo dispone la ley aunque superen el umbral económico.
Fuente: CE 119; Ley 1/1996, de asistencia jurídica gratuita; Sinopsis del art. 119
(https://constitucion.congreso.es/detalle-articulo?numero=119): dos supuestos, uno potestativo y
otro imperativo que constituye un núcleo de indisponibilidad para el legislador. -/
def JusticiaGratuita (loDisponeLaLey insuficienciaAcreditada : Bool) : Prop :=
  loDisponeLaLey = true ∨ insuficienciaAcreditada = true

instance (a b : Bool) : Decidable (JusticiaGratuita a b) :=
  inferInstanceAs (Decidable (_ ∨ _))

example : JusticiaGratuita false true := by decide
example : ¬ JusticiaGratuita false false := by decide
example : JusticiaGratuita true false := by decide

/-- La insuficiencia de recursos acreditada basta por sí sola: el precepto dice «en todo caso»
([CE 119]). -/
theorem insuficiencia_de_recursos_siempre_da_gratuidad (loDisponeLaLey : Bool) :
    JusticiaGratuita loDisponeLaLey true := by
  cases loDisponeLaLey <;> decide

/-! ## Publicidad y motivación (art. 120) -/

/-- Una actuación judicial y la eventual excepción legal de publicidad. -/
structure ActuacionJudicial where
  /-- ¿Prevé la ley de procedimiento una excepción a la publicidad? -/
  excepcionLegalDePublicidad : Bool := false
  deriving Repr, DecidableEq

/-- [CE 120.1] Las actuaciones judiciales serán públicas, con las excepciones que prevean las leyes
de procedimiento.

Simplificación: la existencia y validez constitucional de la excepción legal (`excepcionLegalDePublicidad`)
se reciben como dato booleano; el modelo no verifica la habilitación legal concreta ni la
proporcionalidad de la resolución motivada que restringe la publicidad.
Caso: una vista penal celebrada a puerta cerrada al amparo de la LECrim para proteger a un menor no
infringe el art. 120.1; una restricción acordada sin cobertura en ley procesal, sí.
Fuente: CE 120.1; LOPJ, art. 232.1 y 232.2 (fuentes/es/BOE-A-1985-12666.md); SSTC 176/1988 y
195/2005; Sinopsis del art. 120 (https://constitucion.congreso.es/detalle-articulo?numero=120). -/
def ActuacionJudicial.Publica (a : ActuacionJudicial) : Prop :=
  a.excepcionLegalDePublicidad = false

instance (a : ActuacionJudicial) : Decidable a.Publica :=
  inferInstanceAs (Decidable (_ = _))

/-- Una sentencia y sus requisitos de forma. -/
structure Sentencia where
  /-- ¿Está motivada? -/
  motivada : Bool := false
  /-- ¿Cumple la publicidad constitucional (pronunciamiento en audiencia pública o publicación en los
  términos de la LOPJ art. 266.1)? -/
  publica : Bool := false
  /-- ¿Existe restricción legal motivada de su acceso o publicidad (LOPJ arts. 232.3 y 266.1)? -/
  excepcionLegalDePublicidad : Bool := false
  deriving Repr, DecidableEq

/-- [CE 120.3] Las sentencias serán siempre motivadas y se pronunciarán en audiencia pública.

Interpretación: la motivación es inexcusable en todo caso; la exigencia de «audiencia pública» se
entiende cumplida tanto por lectura oral como por la publicación y depósito público previstos en la
LOPJ (art. 266.1), admitiendo las limitaciones motivadas previstas en las leyes (LOPJ art. 232.3).
Caso: una sentencia civil depositada en la oficina judicial y publicada telemáticamente conforme a
la LOPJ es válida aunque no se lea en voz alta; una sentencia sin motivación no es válida en ningún
caso.
Fuente: CE 120.3; LOPJ, arts. 232.3 y 266.1 (fuentes/es/BOE-A-1985-12666.md); Sinopsis del art. 120
(https://constitucion.congreso.es/detalle-articulo?numero=120). -/
def Sentencia.Valida (s : Sentencia) : Prop :=
  s.motivada = true ∧ (s.publica = true ∨ s.excepcionLegalDePublicidad = true)

instance (s : Sentencia) : Decidable s.Valida := inferInstanceAs (Decidable (_ ∧ (_ ∨ _)))

example : (⟨false⟩ : ActuacionJudicial).Publica := by decide
example : ¬ (⟨true⟩ : ActuacionJudicial).Publica := by decide
example : Sentencia.Valida { motivada := true, publica := true } := by decide
example : Sentencia.Valida { motivada := true, excepcionLegalDePublicidad := true } := by decide
example : ¬ Sentencia.Valida { motivada := true, publica := false } := by decide

/-- Una sentencia sin motivar no es la que ordena el art. 120.3, aunque sea pública. -/
theorem sentencia_sin_motivar_no_vale (s : Sentencia) (h : s.motivada = false) : ¬ s.Valida := by
  simp [Sentencia.Valida, h]

/-! ## Indemnización por error judicial (art. 121) -/

/-- [CE 121] Causas de indemnización y exclusiones legales que concurren en un daño concreto. -/
structure Dano where
  /-- El daño es consecuencia de un error judicial. -/
  errorJudicial : Bool := false
  /-- El daño es consecuencia del funcionamiento anormal de la Administración de Justicia. -/
  funcionamientoAnormal : Bool := false
  /-- ¿Media fuerza mayor (LOPJ art. 292.1)? -/
  fuerzaMayor : Bool := false
  /-- ¿Se debe el daño a conducta dolosa o culposa del perjudicado (LOPJ art. 295)? -/
  culpaDelPerjudicado : Bool := false
  deriving Repr, DecidableEq

/-- [CE 121] Los daños causados por error judicial y los que sean consecuencia del funcionamiento
anormal de la Administración de Justicia dan derecho a una indemnización a cargo del Estado,
conforme a la ley.

Interpretación: el derecho nace «conforme a la ley» (LOPJ arts. 292 a 297): basta cualquiera de las
dos causas (error judicial o funcionamiento anormal), siempre que no concurra fuerza mayor (art.
292.1) ni dolo o culpa del perjudicado (art. 295). Quedan como simplificación el carácter efectivo,
evaluable económicamente e individualizado del daño (art. 292.2), la cuantía y el procedimiento.
Caso: un daño causado por dilaciones indebidas (funcionamiento anormal) sin fuerza mayor ni culpa
del perjudicado da derecho a indemnización; un error judicial provocado por conducta dolosa del
propio litigante (art. 295) o un daño debido a fuerza mayor (art. 292.1), no.
Fuente: CE 121; LOPJ, arts. 292.1, 292.2 y 295 (fuentes/es/BOE-A-1985-12666.md); Sinopsis del art.
121 (https://constitucion.congreso.es/detalle-articulo?numero=121) y STC 8/2017. -/
def Dano.derechoAIndemnizacion (d : Dano) : Prop :=
  (d.errorJudicial = true ∨ d.funcionamientoAnormal = true) ∧
    d.fuerzaMayor = false ∧ d.culpaDelPerjudicado = false

instance (d : Dano) : Decidable d.derechoAIndemnizacion :=
  inferInstanceAs (Decidable ((_ ∨ _) ∧ _ ∧ _))

example : Dano.derechoAIndemnizacion { errorJudicial := true } := by decide
example : Dano.derechoAIndemnizacion { funcionamientoAnormal := true } := by decide
example : Dano.derechoAIndemnizacion { errorJudicial := true, funcionamientoAnormal := true } := by
  decide
example : ¬ Dano.derechoAIndemnizacion {} := by decide
example : ¬ Dano.derechoAIndemnizacion { errorJudicial := true, fuerzaMayor := true } := by decide
example : ¬ Dano.derechoAIndemnizacion
    { funcionamientoAnormal := true, culpaDelPerjudicado := true } := by decide

/-- El error judicial da derecho a indemnización sin necesidad de acreditar un funcionamiento anormal,
siempre que no medie fuerza mayor ni dolo o culpa del perjudicado ([CE 121]). -/
theorem error_judicial_indemnizable (d : Dano) (h : d.errorJudicial = true)
    (hfm : d.fuerzaMayor = false) (hc : d.culpaDelPerjudicado = false) :
    d.derechoAIndemnizacion := ⟨Or.inl h, hfm, hc⟩

/-- Y el funcionamiento anormal de la Administración de Justicia da derecho a indemnización sin error
judicial, salvo fuerza mayor o culpa del perjudicado ([CE 121]). -/
theorem funcionamiento_anormal_indemnizable (d : Dano) (h : d.funcionamientoAnormal = true)
    (hfm : d.fuerzaMayor = false) (hc : d.culpaDelPerjudicado = false) :
    d.derechoAIndemnizacion := ⟨Or.inr h, hfm, hc⟩

/-- La fuerza mayor excluye el derecho a indemnización (LOPJ art. 292.1) ([CE 121]). -/
theorem fuerza_mayor_excluye_indemnizacion (d : Dano) (h : d.fuerzaMayor = true) :
    ¬ d.derechoAIndemnizacion := by
  simp [Dano.derechoAIndemnizacion, h]

/-- La conducta dolosa o culposa del perjudicado excluye la indemnización (LOPJ art. 295)
([CE 121]). -/
theorem culpa_del_perjudicado_excluye_indemnizacion (d : Dano) (h : d.culpaDelPerjudicado = true) :
    ¬ d.derechoAIndemnizacion := by
  simp [Dano.derechoAIndemnizacion, h]

/-- Fuera de las dos causas del art. 121 no hay derecho a indemnización por esta vía ([CE 121]). -/
theorem sin_causa_no_hay_indemnizacion (d : Dano) (he : d.errorJudicial = false)
    (hf : d.funcionamientoAnormal = false) : ¬ d.derechoAIndemnizacion := by
  simp [Dano.derechoAIndemnizacion, he, hf]

/-! ## Reserva de ley orgánica y Consejo General del Poder Judicial (art. 122) -/

/-- [CE 122.1] La ley orgánica del poder judicial determina la constitución, funcionamiento y
gobierno de los Juzgados y Tribunales, el estatuto de los Jueces y Magistrados de carrera (que
forman un Cuerpo único) y el del personal al servicio de la Administración de Justicia. -/
def RegulaPoderJudicial (t : TipoNorma) : Prop := t = .leyOrganica

instance (t : TipoNorma) : Decidable (RegulaPoderJudicial t) :=
  inferInstanceAs (Decidable (_ = _))

example : RegulaPoderJudicial .leyOrganica := by decide
example : ¬ RegulaPoderJudicial .leyOrdinaria := by decide

/-- El estatuto del poder judicial está reservado a la ley orgánica: no lo puede regular una ley
ordinaria ni un reglamento ([CE 122.1]). -/
theorem ley_ordinaria_no_regula_el_poder_judicial :
    ¬ RegulaPoderJudicial .leyOrdinaria ∧ ¬ RegulaPoderJudicial .reglamento := by
  decide

/-- [CE 122.2] El Consejo General del Poder Judicial es el órgano de gobierno del poder judicial.
Interpretación: se formaliza que el gobierno de los Juzgados y Tribunales corresponde al Consejo y
no al Gobierno; el estatuto, el régimen de incompatibilidades de sus miembros y sus funciones
(nombramientos, ascensos, inspección y régimen disciplinario) se remiten a la ley orgánica y están
enumeradas, con carácter ilustrativo, en el art. 560 de la LOPJ.
Caso: el Ministerio de Justicia no puede ascender ni sancionar a un Juez: lo hace el Consejo.
Fuente: Sinopsis del art. 122
(https://constitucion.congreso.es/detalle-articulo?numero=122): el Consejo es un órgano constitucional
y no de autogobierno (STC 108/1986), y «ningún órgano, salvo el Consejo General del Poder Judicial,
puede ejercer la función de gobierno» (STC 31/2010). -/
def EsOrganoDeGobiernoDelPoderJudicial : Organo → Prop
  | .consejoGeneralPoderJudicial => True
  | _ => False

instance : DecidablePred EsOrganoDeGobiernoDelPoderJudicial := fun o => by
  cases o <;> simp only [EsOrganoDeGobiernoDelPoderJudicial] <;> infer_instance

example : EsOrganoDeGobiernoDelPoderJudicial .consejoGeneralPoderJudicial := by decide
example : ¬ EsOrganoDeGobiernoDelPoderJudicial .gobierno := by decide

/-- El Gobierno no es el órgano de gobierno del poder judicial ([CE 122.2]). -/
theorem el_poder_judicial_no_lo_gobierna_el_gobierno :
    ¬ EsOrganoDeGobiernoDelPoderJudicial .gobierno := by decide

/-- [CE 122.2] La ley orgánica establecerá el estatuto del Consejo, el régimen de
incompatibilidades de sus miembros y sus funciones. -/
def RegulaConsejo (t : TipoNorma) : Prop := t = .leyOrganica

instance (t : TipoNorma) : Decidable (RegulaConsejo t) := inferInstanceAs (Decidable (_ = _))

example : RegulaConsejo .leyOrganica := by decide
example : ¬ RegulaConsejo .leyOrdinaria := by decide

/-! ### Composición del Consejo (art. 122.3) -/

/-- Clases de vocal del Consejo General del Poder Judicial. -/
inductive ClaseVocal where
  /-- Los doce de la carrera judicial. -/
  | entreJueces
  /-- Los cuatro a propuesta del Congreso. -/
  | propuestoCongreso
  /-- Los cuatro a propuesta del Senado. -/
  | propuestoSenado
  deriving Repr, DecidableEq

/-- Cargos que pueden presidir un órgano constitucional. -/
inductive Cargo where
  | presidenteDelTribunalSupremo
  | presidenteDelTribunalConstitucional
  | fiscalGeneralDelEstado
  deriving Repr, DecidableEq

/-- [CE 122.3] El Consejo General del Poder Judicial está integrado por el Presidente del Tribunal
Supremo, que lo preside, y por veinte miembros. -/
def PresideElConsejo : Cargo → Prop
  | .presidenteDelTribunalSupremo => True
  | _ => False

instance : DecidablePred PresideElConsejo := fun c => by
  cases c <;> simp only [PresideElConsejo] <;> infer_instance

example : PresideElConsejo .presidenteDelTribunalSupremo := by decide
example : ¬ PresideElConsejo .fiscalGeneralDelEstado := by decide

/-- El Consejo lo preside el Presidente del Tribunal Supremo, no el del Tribunal Constitucional ni
el Fiscal General ([CE 122.3]). -/
theorem el_consejo_lo_preside_el_presidente_del_supremo :
    PresideElConsejo .presidenteDelTribunalSupremo ∧
      ¬ PresideElConsejo .presidenteDelTribunalConstitucional := by
  decide

/-- Vocal del Consejo General del Poder Judicial, con los datos del art. 122.3. -/
structure Vocal where
  clase : ClaseVocal
  /-- ¿Es Juez o Magistrado? (para los doce de la carrera judicial). -/
  esJuez : Bool := false
  /-- ¿Es abogado u otro jurista? (para los ocho propuestos por las Cámaras). -/
  esJurista : Bool := false
  /-- Años de ejercicio en su profesión. -/
  aniosEjercicio : Nat := 0
  /-- Órgano que lo nombra. -/
  nombra : Organo := .rey
  /-- Duración del mandato en años. -/
  aniosMandato : Nat := 0
  /-- Votación en la Cámara que lo propone. Los doce judiciales no tienen mayoría fijada por la
  Constitución; la fijan la ley orgánica (LOPJ, art. 567.2) y los Reglamentos (RC 205.2.d, RS 184.6 y
  186.2), también en tres quintos. -/
  votacion : Votacion := { miembros := 0, aFavor := 0, enContra := 0 }
  deriving Repr, DecidableEq

/-- [CE 122.3] El vocal es nombrado por el Rey por un período de cinco años. -/
def Vocal.NombradoPorCincoAnios (v : Vocal) : Prop :=
  v.nombra = .rey ∧ v.aniosMandato = 5

instance (v : Vocal) : Decidable v.NombradoPorCincoAnios :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ({ clase := .entreJueces, aniosMandato := 5 } : Vocal).NombradoPorCincoAnios := by decide
example : ¬ ({ clase := .entreJueces, aniosMandato := 4 } : Vocal).NombradoPorCincoAnios := by
  decide

/-- [CE 122.3] Los cuatro vocales de cada Cámara se eligen por mayoría de tres quintos de sus
miembros. -/
def Vocal.TresQuintos (v : Vocal) : Prop := Mayoria.tresQuintos.Alcanza v.votacion

instance (v : Vocal) : Decidable v.TresQuintos := by
  unfold Vocal.TresQuintos
  infer_instance

/-- Un vocal propuesto por el Senado conforme al apartado, con tres quintos exactos. -/
def vocalDelSenado : Vocal :=
  { clase := .propuestoSenado, esJurista := true, aniosEjercicio := 20, aniosMandato := 5,
    votacion := { miembros := 265, aFavor := 159, enContra := 106 } }

/-- El mismo vocal con un voto menos. -/
def vocalDelSenadoSinTresQuintos : Vocal :=
  { vocalDelSenado with votacion := { miembros := 265, aFavor := 158, enContra := 107 } }

example : vocalDelSenado.TresQuintos := by decide
example : ¬ vocalDelSenadoSinTresQuintos.TresQuintos := by decide

/-- [CE 122.3] Requisitos del vocal: nombrado por el Rey por cinco años; los doce, Jueces o
Magistrados de cualquier categoría (la ley orgánica fija el procedimiento de elección); los ocho de
las Cámaras, abogados u otros juristas con más de quince años de ejercicio y elegidos por tres
quintos. Interpretación: los datos de la votación corresponden a la Cámara que propone, y sin votación
no hay elección: los tres quintos se cuentan sobre los miembros de la Cámara y sobre votos reales, de
modo que un vocal propuesto sin que nadie lo votara no está elegido.
Caso: el Senado, de 265 miembros, vota 158 a favor de un candidato: no llega a los tres quintos (159);
un voto más y sí. Una abogada con quince años justos de ejercicio no vale: el texto exige «más de
quince». Y un vocal propuesto por el Congreso al que no votó nadie no está elegido por tres quintos,
aunque la cuenta de tres quintos sobre cero miembros se cumpla sola.
Fuente: Sinopsis del art. 122
(https://constitucion.congreso.es/detalle-articulo?numero=122): mayoría de 3/5 y «más de» quince años
de ejercicio; Reglamento del Congreso, art. 204.4 (elegidas las personas con «tres quintos de los votos
de los miembros del Congreso»); `Nucleo/Votacion.lean` para la coherencia de la votación. -/
def Vocal.Valido (v : Vocal) : Prop :=
  v.NombradoPorCincoAnios ∧
  (v.clase = .entreJueces → v.esJuez = true) ∧
  (v.clase ≠ .entreJueces →
    v.esJurista = true ∧ v.aniosEjercicio > 15 ∧ 0 < v.votacion.miembros ∧
      v.votacion.Coherente ∧ v.TresQuintos)

instance (v : Vocal) : Decidable v.Valido := by
  unfold Vocal.Valido
  infer_instance

example : Vocal.Valido { clase := .entreJueces, esJuez := true, aniosMandato := 5 } := by
  decide

example : Vocal.Valido
    { clase := .propuestoCongreso, esJurista := true, aniosEjercicio := 20, aniosMandato := 5,
      votacion := { miembros := 350, aFavor := 210, enContra := 140 } } := by
  decide

example : ¬ Vocal.Valido
    { clase := .propuestoCongreso, esJurista := true, aniosEjercicio := 20, aniosMandato := 5,
      votacion := { miembros := 350, aFavor := 209, enContra := 141 } } := by
  decide

/-- Quince años justos de ejercicio no bastan para el Consejo: el texto exige «más de quince»
([CE 122.3]). -/
theorem quince_anios_no_bastan_para_el_consejo :
    ¬ Vocal.Valido
      { clase := .propuestoCongreso, esJurista := true, aniosEjercicio := 15, aniosMandato := 5,
        votacion := { miembros := 350, aFavor := 350, enContra := 0 } } := by
  decide

/-- [CE 122.3] Un vocal propuesto por el Congreso al que no votó nadie no está elegido por tres
quintos: sin miembros ni votos no hay elección. -/
example :
    ¬ Vocal.Valido
        { clase := .propuestoCongreso, esJurista := true, aniosEjercicio := 20,
          aniosMandato := 5 } := by
  decide

/-- [CE 122.3] Y con una votación incoherente tampoco: 300 votos a favor y 300 en contra no caben en un
Congreso de 350 diputados. -/
example :
    ¬ Vocal.Valido
        { clase := .propuestoCongreso, esJurista := true, aniosEjercicio := 20, aniosMandato := 5,
          votacion := { miembros := 350, aFavor := 300, enContra := 300 } } := by
  decide

/-- [CE 122.3] Sin votación no hay vocal de las Cámaras: los tres quintos se cuentan sobre votos de
miembros reales, no sobre cero. -/
theorem sin_votacion_no_hay_vocal_de_las_camaras (v : Vocal) (hc : v.clase ≠ .entreJueces)
    (hm : v.votacion.miembros = 0) : ¬ v.Valido := by
  intro h
  have hpos : 0 < v.votacion.miembros := (h.2.2 hc).2.2.1
  omega

/-- [CE 122.3] Una votación incoherente no elige vocal de las Cámaras. -/
theorem votacion_incoherente_no_elige_vocal (v : Vocal) (hc : v.clase ≠ .entreJueces)
    (hi : ¬ v.votacion.Coherente) : ¬ v.Valido := by
  intro h
  exact hi (h.2.2 hc).2.2.2.1

/-- Sin tres quintos de la Cámara no hay vocal a propuesta del Senado, aunque se cumplan los demás
requisitos ([CE 122.3]). -/
theorem sin_tres_quintos_no_hay_vocal_del_senado :
    ¬ Vocal.Valido
      { clase := .propuestoSenado, esJurista := true, aniosEjercicio := 20, aniosMandato := 5,
        votacion := { miembros := 265, aFavor := 158, enContra := 0 } } := by
  decide

/-- Un vocal de los doce que no sea Juez ni Magistrado no vale, aunque sea un jurista de prestigio
([CE 122.3]). -/
theorem los_doce_salen_de_la_carrera_judicial :
    ¬ Vocal.Valido
      { clase := .entreJueces, esJurista := true, aniosEjercicio := 30, aniosMandato := 5 } := by
  decide

/-- El vocal lo nombra el Rey: si lo nombra el Gobierno, la designación no es válida ([CE 122.3]).
-/
theorem el_consejo_lo_nombra_el_rey :
    ¬ Vocal.Valido
      { clase := .entreJueces, esJuez := true, nombra := .gobierno, aniosMandato := 5 } := by
  decide

/-- [CE 122.3] El Consejo General del Poder Judicial: el Presidente del Tribunal Supremo y los veinte
vocales. -/
structure Consejo where
  presidente : Cargo := .presidenteDelTribunalSupremo
  vocales : List Vocal := []
  deriving Repr, DecidableEq

/-- [CE 122.3] El Consejo está integrado por el Presidente del Tribunal Supremo, que lo preside, y por
veinte miembros: doce entre Jueces y Magistrados de todas las categorías judiciales, cuatro a
propuesta del Congreso de los Diputados y cuatro a propuesta del Senado. Los veinte han de reunir los
requisitos del apartado. -/
def Consejo.Valido (c : Consejo) : Prop :=
  PresideElConsejo c.presidente ∧
    c.vocales.length = 20 ∧
    (c.vocales.filter (fun v => v.clase = .entreJueces)).length = 12 ∧
    (c.vocales.filter (fun v => v.clase = .propuestoCongreso)).length = 4 ∧
    (c.vocales.filter (fun v => v.clase = .propuestoSenado)).length = 4 ∧
    (∀ v ∈ c.vocales, v.Valido)

instance (c : Consejo) : Decidable c.Valido := by
  unfold Consejo.Valido; infer_instance

/-- Un vocal de la carrera judicial conforme al art. 122.3. -/
def vocalDeLaCarrera : Vocal :=
  { clase := .entreJueces, esJuez := true, aniosMandato := 5 }

/-- Un vocal propuesto por el Congreso conforme al art. 122.3. -/
def vocalDelCongreso : Vocal :=
  { clase := .propuestoCongreso, esJurista := true, aniosEjercicio := 20, aniosMandato := 5,
    votacion := { miembros := 350, aFavor := 350, enContra := 0 } }

/-- Un Consejo compuesto conforme al art. 122.3: doce de la carrera judicial, cuatro del Congreso y
cuatro del Senado. -/
def consejoDelTexto : Consejo :=
  { vocales :=
      List.replicate 12 vocalDeLaCarrera ++ List.replicate 4 vocalDelCongreso ++
        List.replicate 4 vocalDelSenado }

example : consejoDelTexto.Valido := by decide

/-- Con su Presidente, el Consejo tiene veintiún integrantes ([CE 122.3]). -/
theorem el_consejo_tiene_veintiun_integrantes (c : Consejo) (h : c.Valido) :
    c.vocales.length + 1 = 21 := by
  have hv := h.2.1
  omega

/-- Sin doce vocales de la carrera judicial no hay Consejo del art. 122.3 ([CE 122.3]). -/
theorem sin_doce_jueces_no_hay_consejo (c : Consejo)
    (h : (c.vocales.filter (fun v => v.clase = .entreJueces)).length ≠ 12) : ¬ c.Valido := by
  intro hv
  exact h hv.2.2.1

/-- Con otro cargo en la presidencia la composición no vale, aunque los veinte vocales estén bien
([CE 122.3]). -/
theorem la_presidencia_ajena_invalida_el_consejo (c : Consejo)
    (h : ¬ PresideElConsejo c.presidente) : ¬ c.Valido := by
  intro hv
  exact h hv.1

/-- El Consejo del texto sin uno de sus vocales. -/
def consejoSinUnVocal : Consejo := { vocales := consejoDelTexto.vocales.drop 1 }

/-- Un Consejo al que le falta un vocal no vale: el apartado fija veinte, no diecinueve ([CE 122.3]).
-/
theorem un_consejo_de_diecinueve_no_vale : ¬ consejoSinUnVocal.Valido := by decide

/-- Un vocal del Senado que no llega a los quince años de ejercicio en su profesión. -/
def vocalDelSenadoSinAnios : Vocal := { vocalDelSenado with aniosEjercicio := 3 }

/-- El Consejo del texto con ese vocal en lugar del último de los del Senado: el reparto 12/4/4 se
mantiene y sólo falla el requisito de los quince años. -/
def consejoConVocalSinRequisitos : Consejo :=
  { vocales := consejoDelTexto.vocales.take 19 ++ [vocalDelSenadoSinAnios] }

/-- Un Consejo con un vocal que no reúne los requisitos del apartado tampoco: los veinte han de valer
uno a uno ([CE 122.3]). -/
theorem un_vocal_sin_requisitos_invalida_el_consejo :
    ¬ consejoConVocalSinRequisitos.Valido := by decide

/-! ## Tribunal Supremo (art. 123) -/

/-- Órdenes jurisdiccionales. -/
inductive Orden where
  | civil
  | penal
  | contenciosoAdministrativo
  | social
  | militar
  deriving Repr, DecidableEq

/-- Materias a efectos de quién es el órgano superior. -/
inductive Materia where
  /-- Cualquiera de los órdenes jurisdiccionales. -/
  | orden (o : Orden)
  /-- Garantías constitucionales. -/
  | garantiasConstitucionales
  deriving Repr, DecidableEq

/-- [CE 123.1] El Tribunal Supremo es el órgano jurisdiccional superior en todos los órdenes, salvo
lo dispuesto en materia de garantías constitucionales. Interpretación: el apartado no dice a qué órgano
corresponde esa excepción; el modelo la atribuye al Tribunal Constitucional, a quien el art. 161
atribuye el enjuiciamiento de las normas con rango de ley (161.1.a), el recurso de amparo (161.1.b),
los conflictos de competencia (161.1.c) y la impugnación de disposiciones autonómicas (161.2), y que la
LOTC define como «intérprete supremo de la Constitución» (art. 1.1). El modelo no decide la
enumeración: basta con que la materia sea de garantías constitucionales para que el superior sea el
Constitucional. El TC no forma parte del poder judicial (art. 117.1), de modo que su superioridad es
funcional —el último pronunciamiento es suyo— y no jerárquica dentro de la carrera judicial.
Caso: un recurso de amparo por violación del art. 24 contra una sentencia del Tribunal Supremo lo
resuelve el Tribunal Constitucional; un recurso de casación civil, el Supremo.
Fuente: LOTC, art. 1.1; CE 161.1 y 161.2; CE 164.1, que da «plenos efectos frente a todos» a las
sentencias que no se limiten a la estimación subjetiva de un derecho. Sinopsis del art. 123
(https://constitucion.congreso.es/detalle-articulo?numero=123): atribuye la materia excluida al
Tribunal Constitucional (SSTC 16/1981 y 144/1988). STC 7/1994: amparo contra una sentencia del
Tribunal Supremo sobre investigación de la paternidad; ilustra que el Constitucional anula lo resuelto
por el Supremo, no una relación jerárquica entre ambos. El art. 152.1 lo dice al revés —«sin perjuicio
de lo dispuesto en el artículo 123»— y esa cara se formaliza en
`TituloVIII.instanciasAgotadasEnElTerritorio`. -/
def organoSuperior : Materia → Organo
  | .garantiasConstitucionales => .tribunalConstitucional
  | .orden _ => .tribunalSupremo

/-- [CE 123.1] Ámbito territorial de la jurisdicción de un órgano jurisdiccional. -/
inductive AmbitoDeJurisdiccion where
  /-- Todo el territorio del Estado. -/
  | todaEspana
  /-- Una demarcación determinada. -/
  | demarcacionDeterminada
  deriving Repr, DecidableEq

/-- [CE 123.1] El Tribunal Supremo tiene «jurisdicción en toda España»: el apartado no lo limita a una
demarcación.
Simplificación: no se modela la articulación con los Tribunales Superiores de Justicia de las
Comunidades Autónomas (art. 152.1, párrafos 1.º y 3.º), que se formaliza en
`TituloVIII.instanciasAgotadasEnElTerritorio`.
Caso: una ley que restringiera la jurisdicción del Tribunal Supremo a una sola Comunidad Autónoma
incumple el art. 123.1; el agotamiento de las instancias procesales ante el TSJ autonómico sin
perjuicio de la jurisdicción del Supremo (art. 152.1), no.
Fuente: CE 123.1 y 152.1 (párrafos 1.º y 3.º); Sinopsis del art. 123
(https://constitucion.congreso.es/detalle-articulo?numero=123). -/
def tribunalSupremoConJurisdiccionEn : AmbitoDeJurisdiccion → Prop
  | .todaEspana => True
  | .demarcacionDeterminada => False

instance : DecidablePred tribunalSupremoConJurisdiccionEn := fun a => by
  cases a <;> simp only [tribunalSupremoConJurisdiccionEn] <;> infer_instance

example : tribunalSupremoConJurisdiccionEn .todaEspana := by decide
example : ¬ tribunalSupremoConJurisdiccionEn .demarcacionDeterminada := by decide

/-- Un Tribunal Supremo con jurisdicción limitada a una demarcación no es el del art. 123.1
([CE 123.1]). -/
theorem el_supremo_juzga_en_toda_espana (a : AmbitoDeJurisdiccion) (h : a = .demarcacionDeterminada) :
    ¬ tribunalSupremoConJurisdiccionEn a := by
  rw [h]; decide

example : organoSuperior (.orden .civil) = .tribunalSupremo := by decide
example : organoSuperior .garantiasConstitucionales = .tribunalConstitucional := by decide

/-- El Tribunal Supremo es superior en todos los órdenes jurisdiccionales ([CE 123.1]). -/
theorem el_supremo_es_superior_en_todos_los_ordenes (o : Orden) :
    organoSuperior (.orden o) = .tribunalSupremo := by
  cases o <;> rfl

/-- En materia de garantías constitucionales el superior no es el Tribunal Supremo, sino el
Tribunal Constitucional ([CE 123.1]). -/
theorem en_garantias_constitucionales_manda_el_constitucional :
    organoSuperior .garantiasConstitucionales ≠ .tribunalSupremo := by decide

/-- [CE 123.1] [CE 161.1.a] El enjuiciamiento de las normas con rango de ley cae del lado del
Tribunal Constitucional, no del Supremo: la excepción del art. 123.1 se solapa con el art. 161.1.a,
que alcanza a la ley orgánica y no al reglamento. -/
theorem el_constitucional_enjuicia_las_normas_con_rango_de_ley :
    organoSuperior .garantiasConstitucionales = .tribunalConstitucional ∧
      TituloIX.ObjetoDelRecursoDeInconstitucionalidad .leyOrganica ∧
      ¬ TituloIX.ObjetoDelRecursoDeInconstitucionalidad .reglamento := by
  decide

/-- Nombramiento del Presidente del Tribunal Supremo. -/
structure NombramientoPresidenteTS where
  /-- Órgano que propone. -/
  propone : Organo
  /-- Órgano que nombra. -/
  nombra : Organo
  deriving Repr, DecidableEq

/-- [CE 123.2] El Presidente del Tribunal Supremo será nombrado por el Rey, a propuesta del Consejo
General del Poder Judicial, en la forma que determine la ley.
Simplificación: la Constitución no fija la mayoría de elección; la pone la ley (art. 586.3 LOPJ, tres
quintos del Pleno) y el modelo no la comprueba. Tampoco se modela que el nombramiento sea un Real
Decreto refrendado por el Presidente del Gobierno (art. 586.4 LOPJ), que es lo que hace del acto del
Rey un acto debido (art. 64 CE), ni que el Presidente del Tribunal Supremo lo sea también del Consejo
General del Poder Judicial (art. 585 LOPJ), ni que su mandato coincida con el del Consejo y sea
prorrogable una sola vez (arts. 587.1 y 587.2 LOPJ).
Caso: una propuesta del CGPJ aprobada por mayoría simple incumple el art. 586.3 LOPJ pero no el
art. 123.2 CE; el modelo solo comprueba que propone el CGPJ y nombra el Rey.
Fuente: CE 123.2 y 64; LOPJ, arts. 585, 586.2 a 586.4, 587.1 y 587.2
(fuentes/es/BOE-A-1985-12666.md). -/
def NombramientoPresidenteTS.Valido (n : NombramientoPresidenteTS) : Prop :=
  n.propone = .consejoGeneralPoderJudicial ∧ n.nombra = .rey

instance (n : NombramientoPresidenteTS) : Decidable n.Valido :=
  inferInstanceAs (Decidable (_ ∧ _))

example : NombramientoPresidenteTS.Valido ⟨.consejoGeneralPoderJudicial, .rey⟩ := by decide
example : ¬ NombramientoPresidenteTS.Valido ⟨.gobierno, .rey⟩ := by decide
example : ¬ NombramientoPresidenteTS.Valido ⟨.consejoGeneralPoderJudicial, .gobierno⟩ := by decide

/-- El Gobierno no propone al Presidente del Tribunal Supremo: la propuesta es del Consejo General
del Poder Judicial ([CE 123.2]). -/
theorem el_gobierno_no_propone_al_presidente_del_supremo :
    ¬ NombramientoPresidenteTS.Valido ⟨.gobierno, .rey⟩ := by decide

/-! ## Ministerio Fiscal (art. 124) -/

/-- Una actuación del Ministerio Fiscal y su sujeción a los principios del art. 124.2. -/
structure ActuacionFiscal where
  /-- Principio de unidad de actuación. -/
  unidadDeActuacion : Bool := false
  /-- Principio de dependencia jerárquica. -/
  dependenciaJerarquica : Bool := false
  /-- Sujeción a la legalidad. -/
  legalidad : Bool := false
  /-- Sujeción a la imparcialidad. -/
  imparcialidad : Bool := false
  deriving Repr, DecidableEq

/-- [CE 124.2] El Ministerio Fiscal ejerce sus funciones por medio de órganos propios conforme a
los principios de unidad de actuación y dependencia jerárquica y con sujeción, en todo caso, a los
de legalidad e imparcialidad. -/
def ActuacionFiscal.Conforme (a : ActuacionFiscal) : Prop :=
  a.unidadDeActuacion = true ∧ a.dependenciaJerarquica = true ∧ a.legalidad = true ∧
    a.imparcialidad = true

instance (a : ActuacionFiscal) : Decidable a.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ActuacionFiscal.Conforme ⟨true, true, true, true⟩ := by decide
example : ¬ ActuacionFiscal.Conforme ⟨true, true, false, true⟩ := by decide

/-- Aunque se respeten la unidad y la jerarquía, sin legalidad la actuación no es conforme: el
precepto sujeta al Fiscal a la legalidad «en todo caso» ([CE 124.2]). -/
theorem instruccion_ilegal_no_hace_conforme_la_actuacion (a : ActuacionFiscal)
    (hu : a.unidadDeActuacion = true) (hj : a.dependenciaJerarquica = true)
    (hl : a.legalidad = false) : ¬ a.Conforme := by
  simp [ActuacionFiscal.Conforme, hu, hj, hl]

/-- Sin imparcialidad tampoco, por mucha unidad y jerarquía que haya ([CE 124.2]). -/
theorem sin_imparcialidad_no_hay_actuacion_conforme (a : ActuacionFiscal)
    (hu : a.unidadDeActuacion = true) (hj : a.dependenciaJerarquica = true)
    (hi : a.imparcialidad = false) : ¬ a.Conforme := by
  simp [ActuacionFiscal.Conforme, hu, hj, hi]

/-- [CE 124.3] La ley regulará el estatuto orgánico del Ministerio Fiscal. Interpretación: «ley» es
una ley estatal, orgánica u ordinaria —el estatuto vigente, la Ley 50/1981, de 30 de diciembre, es
ordinaria— o un decreto legislativo; el decreto-ley queda aparte, a lo que diga el criterio
`decretoLeyPuedeRegularAspectosSingularesDelEstatutoFiscal`. No valen el reglamento ni la ley
autonómica: la intervención del Fiscal en los procesos es «legislación procesal» del Estado
(`TituloVIII.alcance149 .administracionDeJusticia`, [CE 149.1.5.ª], y [CE 149.1.6.ª] según la
Sinopsis).
Interpretación: el decreto legislativo sí vale. El art. 82.1 CE solo veda la delegación legislativa
sobre materias «incluidas en el artículo anterior», es decir, sobre las materias de ley orgánica del
art. 81, y el estatuto del Ministerio Fiscal no lo es: su ley es ordinaria. No hay reserva que impida
al Gobierno dictarlo por delegación de las Cortes, que es lo que el decreto legislativo es.
Caso: un real decreto legislativo que refunde la Ley 50/1981 regula el estatuto fiscal; un reglamento
del Ministerio Fiscal que fije la carrera fiscal, no; y un decreto-ley que cambia un plazo de traslado
de la carrera fiscal, con la lectura adoptada no lo regula y con la otra sí, por ser un aspecto
singular.
Fuente: Sinopsis del art. 124
(https://constitucion.congreso.es/detalle-articulo?numero=124): la reserva de ley «elimina la clásica
capacidad gubernamental de regulación de su organización y funcionamiento», cita la Ley 50/1981 sin
calificarla de orgánica y no trata ni el decreto-ley ni el decreto legislativo; cita la STC 341/2005
sobre el art. 149.1.6.ª. Art. 82.1 CE, que excluye de la delegación legislativa las materias del
art. 81. Sinopsis del art. 86
(https://constitucion.congreso.es/detalle-articulo?numero=86), que resume la STC 60/1986, FJ 2: el
decreto-ley no puede tocar los «elementos estructurales esenciales» de las instituciones básicas, pero
sí sus aspectos accidentales o singulares. -/
def RegulaEstatutoFiscal (c : Criterios) (t : TipoNorma) : Prop :=
  EsLeyEstatal t ∨ t = .decretoLegislativo ∨
    (t = .decretoLey ∧ c.decretoLeyPuedeRegularAspectosSingularesDelEstatutoFiscal = true)

instance (c : Criterios) (t : TipoNorma) : Decidable (RegulaEstatutoFiscal c t) :=
  inferInstanceAs (Decidable (_ ∨ _))

example : RegulaEstatutoFiscal {} .leyOrganica := by decide
example : RegulaEstatutoFiscal {} .leyOrdinaria := by decide
example : RegulaEstatutoFiscal {} .decretoLegislativo := by decide
example : ¬ RegulaEstatutoFiscal {} .reglamento := by decide
example : ¬ RegulaEstatutoFiscal {} .leyAutonomica := by decide
example : ¬ RegulaEstatutoFiscal {} .decretoLey := by decide
/-- Con la otra lectura, el decreto-ley sí puede regular aspectos singulares del estatuto fiscal. -/
example :
    RegulaEstatutoFiscal
      { decretoLeyPuedeRegularAspectosSingularesDelEstatutoFiscal := true } .decretoLey := by
  decide

/-- El estatuto orgánico del Ministerio Fiscal no lo puede regular una ley autonómica: la organización
judicial es competencia del Estado ([CE 124.3]). -/
theorem una_ley_autonomica_no_regula_el_estatuto_fiscal (c : Criterios) :
    ¬ RegulaEstatutoFiscal c .leyAutonomica := by
  rintro (h | h | ⟨h, -⟩)
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · exact absurd h (by decide)

/-- El estatuto orgánico del Ministerio Fiscal sí lo puede regular un decreto legislativo: no es
materia de ley orgánica y por eso la delegación del art. 82.1 CE alcanza ([CE 124.3]). -/
theorem un_decreto_legislativo_regula_el_estatuto_fiscal (c : Criterios) :
    RegulaEstatutoFiscal c .decretoLegislativo :=
  Or.inr (Or.inl rfl)

/-- Ni un decreto-ley, mientras no se le reconozca la regulación de aspectos singulares del estatuto
([CE 124.3]). -/
theorem un_decreto_ley_no_regula_el_estatuto_fiscal (c : Criterios)
    (hc : c.decretoLeyPuedeRegularAspectosSingularesDelEstatutoFiscal = false) :
    ¬ RegulaEstatutoFiscal c .decretoLey := by
  rintro (h | h | ⟨-, h⟩)
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · rw [hc] at h
    exact Bool.noConfusion h

/-- Nombramiento del Fiscal General del Estado. -/
structure NombramientoFiscalGeneral where
  /-- Órgano que propone. -/
  propone : Organo
  /-- ¿Se ha oído al Consejo General del Poder Judicial? -/
  oidoElConsejo : Bool := false
  /-- Órgano que nombra. -/
  nombra : Organo
  deriving Repr, DecidableEq

/-- [CE 124.4] El Fiscal General del Estado será nombrado por el Rey, a propuesta del Gobierno,
oído el Consejo General del Poder Judicial. -/
def NombramientoFiscalGeneral.Valido (n : NombramientoFiscalGeneral) : Prop :=
  n.propone = .gobierno ∧ n.oidoElConsejo = true ∧ n.nombra = .rey

instance (n : NombramientoFiscalGeneral) : Decidable n.Valido :=
  inferInstanceAs (Decidable (_ ∧ _))

example : NombramientoFiscalGeneral.Valido ⟨.gobierno, true, .rey⟩ := by decide
example : ¬ NombramientoFiscalGeneral.Valido ⟨.gobierno, false, .rey⟩ := by decide
example : ¬ NombramientoFiscalGeneral.Valido ⟨.consejoGeneralPoderJudicial, true, .rey⟩ := by
  decide

/-- «Oído el Consejo» no es «a propuesta del Consejo»: si la propuesta es del Consejo, el
nombramiento del Fiscal General no es válido ([CE 124.4]). -/
theorem oido_el_consejo_no_es_propuesta_del_consejo :
    ¬ NombramientoFiscalGeneral.Valido ⟨.consejoGeneralPoderJudicial, true, .rey⟩ := by decide

/-- Y la propuesta tiene que ser del Gobierno con el Consejo oído, no del solo Gobierno: sin oír al
Consejo no hay nombramiento válido ([CE 124.4]). -/
theorem el_fiscal_general_se_nombra_oido_el_consejo :
    ¬ NombramientoFiscalGeneral.Valido ⟨.gobierno, false, .rey⟩ := by decide

/-! ## Participación de los ciudadanos (art. 125) -/

/-- Instrumentos de participación de los ciudadanos en la Administración de Justicia. -/
inductive InstrumentoDeParticipacion where
  | jurado
  | accionPopular
  | tribunalConsuetudinarioTradicional
  deriving Repr, DecidableEq

/-- Clases de proceso. -/
inductive ClaseDeProceso where
  | penal
  /-- El proceso penal de la jurisdicción militar (art. 117.5). -/
  | penalMilitar
  | civil
  | contenciosoAdministrativo
  | social
  deriving Repr, DecidableEq

/-- [CE 125] Los procesos penales: el del art. 117.1 y el de la jurisdicción militar del art. 117.5,
que también es penal. -/
def ClaseDeProceso.esPenal : ClaseDeProceso → Prop
  | .penal => True
  | .penalMilitar => True
  | _ => False

instance : DecidablePred ClaseDeProceso.esPenal := fun c => by
  cases c <;> simp only [ClaseDeProceso.esPenal] <;> infer_instance

/-- Una forma concreta de participación en un proceso. -/
structure Participacion where
  instrumento : InstrumentoDeParticipacion
  proceso : ClaseDeProceso := .penal
  /-- Norma que determina la forma y los procesos del Jurado ([CE 125]: «que la ley determine»). -/
  norma : TipoNorma := .leyOrganica
  deriving Repr, DecidableEq

/-- [CE 125] Los ciudadanos podrán ejercer la acción popular y participar en la Administración de
Justicia mediante la institución del Jurado, en la forma y con respecto a aquellos procesos penales
que la ley determine, así como en los Tribunales consuetudinarios y tradicionales. El Jurado solo
cabe en procesos penales y su forma y procesos los determina una norma con rango de ley.

Interpretación: «aquellos procesos penales que la ley determine» no reserva el Jurado a la
jurisdicción ordinaria: el proceso penal militar también es penal (art. 117.5), de modo que el art.
125 no lo excluye y la exclusión, si la ley la establece, es una decisión del legislador. Es lo que
comprueba `esPenal`.
Caso: una ley que extendiera el Jurado al enjuiciamiento de un delito castrense cumpliría el art.
125; una que lo estableciera para un pleito civil, no.
Fuente: Sinopsis del art. 125
(https://constitucion.congreso.es/detalle-articulo?numero=125): el Jurado se define por los
«procesos penales que la ley determine», sin excluir los castrenses; el preámbulo de la LO 4/1987
(BOE-A-1987-16791) funda «la tradicional composición mixta de los Tribunales castrenses de técnicos
en derecho y profesionales de las Armas» en que «tiene también su respaldo constitucional en la
Institución del Jurado»; la LO 5/1995 (BOE-A-1995-12095) fija la competencia del Jurado en su art. 1.1
y 1.3. -/
def Participacion.Admisible (p : Participacion) : Prop :=
  p.instrumento ≠ .jurado ∨ (p.proceso.esPenal ∧ p.norma.satisfaceReservaDeLey = true)

instance (p : Participacion) : Decidable p.Admisible := inferInstanceAs (Decidable (_ ∨ (_ ∧ _)))

example : Participacion.Admisible ⟨.jurado, .penal, .leyOrganica⟩ := by decide
example : Participacion.Admisible ⟨.jurado, .penalMilitar, .leyOrganica⟩ := by decide
example : ¬ Participacion.Admisible ⟨.jurado, .civil, .leyOrganica⟩ := by decide
example : ¬ Participacion.Admisible ⟨.jurado, .contenciosoAdministrativo, .leyOrganica⟩ := by decide
example : ¬ Participacion.Admisible ⟨.jurado, .penal, .reglamento⟩ := by decide
example : ¬ Participacion.Admisible ⟨.jurado, .penalMilitar, .reglamento⟩ := by decide
example : Participacion.Admisible ⟨.accionPopular, .penalMilitar, .leyOrganica⟩ := by decide
example : Participacion.Admisible ⟨.accionPopular, .civil, .leyOrganica⟩ := by decide
example : Participacion.Admisible ⟨.tribunalConsuetudinarioTradicional, .civil, .leyOrganica⟩ := by
  decide

/-- El Jurado no alcanza a los procesos civiles ni a los de los demás órdenes no penales ([CE 125]). -/
theorem jurado_solo_en_procesos_penales (p : Participacion) (hi : p.instrumento = .jurado)
    (hp : ¬ p.proceso.esPenal) : ¬ p.Admisible := by
  rintro (h | ⟨h, _⟩)
  · exact h hi
  · exact hp h

/-- El Jurado cabe en el proceso penal militar, que es penal: la exclusión no viene del art. 125 sino
de la ley que regula su forma y sus procesos ([CE 125]). -/
theorem el_jurado_cabe_en_el_proceso_penal_militar :
    Participacion.Admisible ⟨.jurado, .penalMilitar, .leyOrganica⟩ := by decide

/-- La forma del Jurado y los procesos en que cabe los determina una norma con rango de ley; un
reglamento no basta ([CE 125]). -/
theorem la_forma_y_los_procesos_del_jurado_los_fija_la_ley (p : Participacion)
    (hi : p.instrumento = .jurado) (hn : p.norma.satisfaceReservaDeLey = false) : ¬ p.Admisible := by
  rintro (h | ⟨_, h⟩)
  · exact h hi
  · rw [hn] at h
    exact Bool.noConfusion h

/-- Los Tribunales consuetudinarios y tradicionales que la ley reconoce ([CE 125]). -/
inductive TribunalConsuetudinario where
  /-- LOPJ 19.3. -/
  | aguasDeLaVegaDeValencia
  /-- LOPJ 19.4, añadido por la LO 13/1999. -/
  | consejoDeHombresBuenosDeMurcia
  /-- LOPJ 19.5, añadido por la LO 10/2021. -/
  | juzgadoPrivativoDeAguasDeOrihuela
  /-- LOPJ 19.6, añadido por la LO 10/2021. -/
  | comunerDelRolletDeGracia
  /-- Cualquier otra institución que se pretenda consuetudinaria. -/
  | otro
  deriving Repr, DecidableEq

/-- [CE 125] Solo es Tribunal consuetudinario y tradicional el que la ley reconoce expresamente: los
cuatro de la LOPJ 19.3 a 19.6 están dentro y cualquier otra institución queda fuera.
Interpretación: el art. 125 es una excepción a la unidad jurisdiccional del art. 117 y se interpreta
estrictamente, de modo que el reconocimiento ha de ser legal y expreso.
Caso: el Consulado de la Lonja de Valencia, que se presenta como institución tradicional, no entra en
el art. 125.
Fuente: Sinopsis del art. 125
(https://constitucion.congreso.es/detalle-articulo?numero=125): el art. 125 «constituye una excepción
al principio de unidad jurisdiccional del artículo 117 CE, por lo que su interpretación debe ser
estricta y vinculada a los supuestos expresamente reconocidos por la ley»; el ATC 5/1986 negó ese
carácter al Consulado de la Lonja porque «no se trata de una institución consuetudinaria, sino
regulada por normas escritas y con funciones arbitrales y no jurisdiccionales»; la STC 56/1990
descarta a los Juzgados de paz, integrados en el Poder Judicial. LOPJ 19.3 a 19.6
(fuentes/es/BOE-A-1985-12666.md). -/
def TribunalConsuetudinario.Reconocido : TribunalConsuetudinario → Prop
  | .otro => False
  | _ => True

instance : DecidablePred TribunalConsuetudinario.Reconocido := fun t => by
  cases t <;> simp only [TribunalConsuetudinario.Reconocido] <;> infer_instance

/-- [CE 125] Un Tribunal consuetudinario y tradicional ha de estar reconocido por la ley y ejercer
funciones jurisdiccionales, no arbitrales.
Caso: el Consulado de la Lonja no es Tribunal del art. 125, y tampoco lo sería un tribunal de aguas
reconocido por ley cuyas decisiones fueran laudos.
Fuente: Sinopsis del art. 125 (ATC 5/1986; STC 56/1990, que excluye a los Juzgados de paz por formar
parte del Poder Judicial). -/
def TribunalConsuetudinario.Amparado (t : TribunalConsuetudinario)
    (ejerceJurisdiccion : Bool) : Prop :=
  t.Reconocido ∧ ejerceJurisdiccion = true

instance (t : TribunalConsuetudinario) (j : Bool) : Decidable (t.Amparado j) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : TribunalConsuetudinario.Amparado .aguasDeLaVegaDeValencia true := by decide
example : TribunalConsuetudinario.Amparado .comunerDelRolletDeGracia true := by decide
example : ¬ TribunalConsuetudinario.Amparado .otro true := by decide
example : ¬ TribunalConsuetudinario.Amparado .aguasDeLaVegaDeValencia false := by decide

theorem una_institucion_no_reconocida_por_ley_no_es_tribunal_consuetudinario :
    ¬ TribunalConsuetudinario.Amparado .otro true := by decide

theorem un_tribunal_arbitral_no_es_consuetudinario :
    ¬ TribunalConsuetudinario.Amparado .aguasDeLaVegaDeValencia false := by decide

/-- Quién ejerce la acción popular ([CE 125]). -/
inductive SujetoDeParticipacion where
  /-- Ciudadano español, persona física. -/
  | espaniolFisica
  /-- Persona jurídica española, a la que la STC 53/1983 extiende «ciudadanos españoles». -/
  | espaniolaJuridica
  /-- Persona extranjera. -/
  | extranjero
  deriving Repr, DecidableEq

/-- [CE 125] La acción popular la ejercen los ciudadanos: la ley la reserva a los españoles, personas
físicas o jurídicas, y excluye a los extranjeros, que solo comparecen como ofendidos.
Interpretación: el texto dice «los ciudadanos» sin distinguir nacionalidad; se sigue la lectura de la
ley y del Tribunal Constitucional.
Caso: un ciudadano francés no puede ejercer la acción popular por un delito cometido en España; una
asociación española, sí.
Fuente: Sinopsis del art. 125
(https://constitucion.congreso.es/detalle-articulo?numero=125): «Están legitimados para concurrir
como acción popular todos los ciudadanos españoles ... Queda excluida la acción popular para los
ciudadanos extranjeros, que solo podrán comparecer en el proceso cuando sean parte ofendida por el
delito»; según la STC 53/1983 la expresión «ciudadanos españoles» «debe ser entendida referida tanto
a personas físicas como a personas jurídicas». LOPJ 19.1 y LECrim 101 y 270. -/
def PuedeEjercerAccionPopular : SujetoDeParticipacion → Prop
  | .extranjero => False
  | _ => True

instance : DecidablePred PuedeEjercerAccionPopular := fun s => by
  cases s <;> simp only [PuedeEjercerAccionPopular] <;> infer_instance

example : PuedeEjercerAccionPopular .espaniolFisica := by decide
example : PuedeEjercerAccionPopular .espaniolaJuridica := by decide
example : ¬ PuedeEjercerAccionPopular .extranjero := by decide

theorem el_extranjero_no_ejerce_la_accion_popular :
    ¬ PuedeEjercerAccionPopular .extranjero := by decide

/-! ## Policía judicial (art. 126) -/

/-- Funciones policiales a efectos del art. 126. -/
inductive FuncionPolicial where
  | averiguacionDelDelito
  | descubrimientoDelDelincuente
  | aseguramientoDelDelincuente
  /-- Cualquier otra función policial. -/
  | otrasFunciones
  deriving Repr, DecidableEq

/-- [CE 126] En las funciones de averiguación del delito y descubrimiento y aseguramiento del
delincuente la policía judicial depende de los Jueces, de los Tribunales y del Ministerio Fiscal:
solo estos órganos pueden dirigirla; las demás funciones no son de policía judicial. -/
def PoliciaJudicial : FuncionPolicial → Prop
  | .otrasFunciones => False
  | _ => True

instance : DecidablePred PoliciaJudicial := fun f => by
  cases f <;> simp only [PoliciaJudicial] <;> infer_instance

example : PoliciaJudicial .averiguacionDelDelito := by decide
example : ¬ PoliciaJudicial .otrasFunciones := by decide

/-- Quién puede dirigir las funciones de policía judicial del art. 126: los Jueces, los Tribunales y
el Ministerio Fiscal. -/
def DirigeEnFuncionesDePoliciaJudicial : SujetoJurisdiccional → Prop
  | .juezOMagistrado | .juzgado | .tribunal | .fiscal => True
  | _ => False

instance : DecidablePred DirigeEnFuncionesDePoliciaJudicial := fun s => by
  cases s <;> simp only [DirigeEnFuncionesDePoliciaJudicial] <;> infer_instance

example : DirigeEnFuncionesDePoliciaJudicial .juezOMagistrado := by decide
example : DirigeEnFuncionesDePoliciaJudicial .fiscal := by decide
example : ¬ DirigeEnFuncionesDePoliciaJudicial .gobierno := by decide
example : ¬ DirigeEnFuncionesDePoliciaJudicial .particular := by decide

/-- Una actuación policial concreta: qué función se ejerce y quién la dirige. -/
structure ActuacionPolicial where
  funcion : FuncionPolicial
  director : SujetoJurisdiccional
  deriving Repr, DecidableEq

/-- [CE 126] La policía judicial depende de los Jueces, de los Tribunales y del Ministerio Fiscal en
sus funciones de averiguación del delito y descubrimiento y aseguramiento del delincuente: en ellas
solo esos órganos dirigen. Las demás funciones no son de policía judicial y el precepto no las
regula; su dependencia es la del Gobierno ([CE 104.1]).
Simplificación: el modelo no separa la dependencia funcional (Jueces, Tribunales y Fiscal) de la
orgánica (Gobierno, art. 104.1); comprueba quién dirige en cada función y deja las demás sin regla.
Caso: el Ministro del Interior no puede ordenar a una unidad de policía judicial que archive la
averiguación de un delito; la misma unidad que corta el tráfico por seguridad ciudadana no ejerce una
función del art. 126 y el modelo no decide sobre ella.
Fuente: Sinopsis del art. 126
(https://constitucion.congreso.es/detalle-articulo?numero=126): el precepto busca «garantizar la
dependencia funcional directa de la policía judicial de los órganos jurisdiccionales, así como de la
Fiscalía del Estado ... y, por ende, la independencia de cualquier otro poder, singularmente del
Ejecutivo»; la policía judicial «no forma parte del Poder Judicial» y es «una institución
administrativa, dependiente orgánicamente -que no funcionalmente- del Ministerio del Interior». LOPJ
547, 548.1 y 550.1 (fuentes/es/BOE-A-1985-12666.md). -/
def ActuacionPolicial.Conforme (a : ActuacionPolicial) : Prop :=
  match a.funcion with
  | .otrasFunciones => True
  | _ => DirigeEnFuncionesDePoliciaJudicial a.director

instance (a : ActuacionPolicial) : Decidable a.Conforme := by
  unfold ActuacionPolicial.Conforme
  split <;> infer_instance

example : ActuacionPolicial.Conforme ⟨.averiguacionDelDelito, .juezOMagistrado⟩ := by decide
example : ActuacionPolicial.Conforme ⟨.descubrimientoDelDelincuente, .fiscal⟩ := by decide
example : ¬ ActuacionPolicial.Conforme ⟨.aseguramientoDelDelincuente, .gobierno⟩ := by decide
example : ¬ ActuacionPolicial.Conforme ⟨.averiguacionDelDelito, .particular⟩ := by decide
example : ActuacionPolicial.Conforme ⟨.otrasFunciones, .gobierno⟩ := by decide

/-- El Gobierno no dirige la averiguación del delito: esa función depende de los Jueces, de los
Tribunales y del Ministerio Fiscal ([CE 126]). -/
theorem el_gobierno_no_dirige_la_averiguacion_del_delito :
    ¬ ActuacionPolicial.Conforme ⟨.averiguacionDelDelito, .gobierno⟩ := by decide

/-- Un particular tampoco: la dependencia es de órganos públicos ([CE 126]). -/
theorem el_particular_no_dirige_la_policia_judicial :
    ¬ ActuacionPolicial.Conforme ⟨.descubrimientoDelDelincuente, .particular⟩ := by decide

/-- En las tres funciones del precepto la dependencia es de los Jueces, de los Tribunales o del
Ministerio Fiscal ([CE 126]). -/
theorem la_policia_judicial_depende_de_jueces_tribunales_y_fiscal (d : SujetoJurisdiccional)
    (h : DirigeEnFuncionesDePoliciaJudicial d) :
    ActuacionPolicial.Conforme ⟨.averiguacionDelDelito, d⟩ ∧
      ActuacionPolicial.Conforme ⟨.descubrimientoDelDelincuente, d⟩ ∧
        ActuacionPolicial.Conforme ⟨.aseguramientoDelDelincuente, d⟩ := by
  cases d <;> simp_all [ActuacionPolicial.Conforme, DirigeEnFuncionesDePoliciaJudicial]

/-- [CE 126] «En los términos que la ley establezca»: la organización de las unidades de policía
judicial y el régimen jurídico de sus miembros los fija una norma con rango de ley, no un reglamento.
Caso: un real decreto que fijara los medios de selección de los miembros de las unidades de policía
judicial no vale; una ley, sí.
Fuente: CE 126; LOPJ 548.2 (fuentes/es/BOE-A-1985-12666.md): «Por ley se fijará la organización de
estas unidades y los medios de selección y régimen jurídico de sus miembros»; Sinopsis del art. 126,
que lee la cláusula como remisión «para el detalle de todos estos aspectos». -/
def ReservaOrganizacionPoliciaJudicial (t : TipoNorma) : Prop := t.satisfaceReservaDeLey = true

instance (t : TipoNorma) : Decidable (ReservaOrganizacionPoliciaJudicial t) :=
  inferInstanceAs (Decidable (_ = _))

example : ReservaOrganizacionPoliciaJudicial .leyOrganica := by decide
example : ReservaOrganizacionPoliciaJudicial .leyOrdinaria := by decide
example : ¬ ReservaOrganizacionPoliciaJudicial .reglamento := by decide

/-- La organización de la policía judicial no se fija por reglamento ([CE 126]). -/
theorem la_organizacion_de_la_policia_judicial_la_fija_la_ley :
    ¬ ReservaOrganizacionPoliciaJudicial .reglamento := by decide

/-! ## Incompatibilidades (art. 127) -/

/-- Sujetos a los que se aplican las incompatibilidades del art. 127.1. -/
inductive SujetoJudicial where
  | juezOMagistrado
  | fiscal
  /-- Cualquier otro funcionario. -/
  | otroFuncionario
  deriving Repr, DecidableEq

/-- [CE 127.1] Situación de un Juez, Magistrado o Fiscal. Cada vínculo es un dato propio, de modo que
un mismo sujeto puede acumular varios y basta uno de los prohibidos. -/
structure Situacion where
  sujeto : SujetoJudicial := .juezOMagistrado
  /-- ¿Está en activo? -/
  enActivo : Bool := true
  /-- ¿Desempeña otro cargo público? -/
  otroCargoPublico : Bool := false
  /-- ¿Pertenece a un partido político? -/
  perteneceAPartidoPolitico : Bool := false
  /-- ¿Pertenece a un sindicato? -/
  perteneceASindicato : Bool := false
  /-- ¿Está asociado profesionalmente? La ley establecerá su sistema y modalidades. -/
  asociacionProfesional : Bool := false
  deriving Repr, DecidableEq

/-- [CE 127.1] Los Jueces y Magistrados, así como los Fiscales, mientras se hallen en activo, no
podrán desempeñar otros cargos públicos ni pertenecer a partidos políticos o sindicatos. La
asociación profesional no está prohibida: la ley establecerá su sistema y modalidades. -/
def Situacion.Prohibida (s : Situacion) : Prop :=
  s.sujeto ≠ .otroFuncionario ∧ s.enActivo = true ∧
    (s.otroCargoPublico = true ∨ s.perteneceAPartidoPolitico = true ∨
      s.perteneceASindicato = true)

instance (s : Situacion) : Decidable s.Prohibida :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Situacion.Prohibida { otroCargoPublico := true } := by decide
example : Situacion.Prohibida { perteneceASindicato := true } := by decide
example : Situacion.Prohibida { perteneceAPartidoPolitico := true, perteneceASindicato := true } :=
  by decide
example : ¬ Situacion.Prohibida { asociacionProfesional := true } := by decide
example : ¬ Situacion.Prohibida {} := by decide
example : ¬ Situacion.Prohibida { enActivo := false, perteneceAPartidoPolitico := true } := by decide

/-- Un Juez en activo no puede afiliarse a un sindicato, y basta ese vínculo aunque no tenga ningún
otro ([CE 127.1]). -/
theorem juez_en_activo_no_puede_afiliarse_a_un_sindicato (s : Situacion)
    (ht : s.sujeto ≠ .otroFuncionario) (he : s.enActivo = true)
    (h : s.perteneceASindicato = true) : s.Prohibida := by
  simp [Situacion.Prohibida, ht, he, h]

/-- Pero sí puede asociarse profesionalmente, porque la ley ha de regular esa asociación
([CE 127.1]). -/
theorem juez_en_activo_puede_asociarse_profesionalmente :
    ¬ Situacion.Prohibida { asociacionProfesional := true } := by decide

/-- La prohibición rige «mientras se hallen en activo»: fuera del servicio activo el art. 127.1 no la
impone, sin perjuicio de lo que digan otras normas ([CE 127.1]). -/
theorem fuera_del_servicio_activo_no_hay_prohibicion :
    ¬ Situacion.Prohibida { enActivo := false, perteneceAPartidoPolitico := true } := by decide

/-- Lo mismo vale para los Fiscales ([CE 127.1]). -/
theorem fiscal_en_activo_no_puede_pertenecer_a_un_partido (s : Situacion)
    (hs : s.sujeto = .fiscal) (he : s.enActivo = true)
    (h : s.perteneceAPartidoPolitico = true) : s.Prohibida := by
  simp [Situacion.Prohibida, hs, he, h]

/-- Un régimen de incompatibilidades del poder judicial. -/
structure RegimenDeIncompatibilidades where
  /-- Norma que lo establece. -/
  norma : TipoNorma := .leyOrdinaria
  /-- ¿Asegura la total independencia de los miembros del poder judicial? -/
  aseguraLaIndependencia : Bool := false
  deriving Repr, DecidableEq

/-- [CE 127.2] La ley establecerá el régimen de incompatibilidades de los miembros del poder
judicial, que deberá asegurar la total independencia de los mismos. Interpretación: «ley» es la ley
orgánica del poder judicial, la misma a la que el art. 122.1 reserva el estatuto jurídico de los
Jueces y Magistrados y el art. 122.2 el régimen de incompatibilidades de los miembros del Consejo; la
identificación se apoya en esos apartados y en la práctica (LOPJ, arts. 389 a 397); la Sinopsis sitúa
la concreción del régimen en la LOPJ «cumpliendo el mandato de la Constitución», pero no lo deduce del
art. 122.1 ni trata el rango. No vale la ley autonómica: la organización judicial es competencia
exclusiva del Estado (`TituloVIII.alcance149`, [CE 149.1.5.ª]). El modelo solo alcanza a los miembros
del poder judicial: los Fiscales tienen su régimen de incompatibilidades en el EOMF (art. 57), que
desarrolla el estatuto del art. 124.3.
Caso: una ley orgánica que permitiera a los Jueces destinados en una Comunidad ser asesores de su
gobierno no vale, y tampoco una ley autonómica o un decreto-ley que lo permitieran.
Fuente: CE 122.1 y 122.2; Sinopsis del art. 127
(https://constitucion.congreso.es/detalle-articulo?numero=127): las incompatibilidades de los Jueces y
Magistrados están en los arts. 389-397 de la LOPJ y las de los Fiscales en el art. 57 del EOMF. -/
def RegimenDeIncompatibilidades.Valido (r : RegimenDeIncompatibilidades) : Prop :=
  RegulaPoderJudicial r.norma ∧ r.aseguraLaIndependencia = true

instance (r : RegimenDeIncompatibilidades) : Decidable r.Valido :=
  inferInstanceAs (Decidable (_ ∧ _))

example : RegimenDeIncompatibilidades.Valido ⟨.leyOrganica, true⟩ := by decide
example : ¬ RegimenDeIncompatibilidades.Valido ⟨.reglamento, true⟩ := by decide
example : ¬ RegimenDeIncompatibilidades.Valido ⟨.leyAutonomica, true⟩ := by decide
example : ¬ RegimenDeIncompatibilidades.Valido ⟨.decretoLey, true⟩ := by decide

/-- El régimen de incompatibilidades del poder judicial no lo fija una ley autonómica, ni un
decreto-ley, ni una ley ordinaria estatal: es la ley orgánica del poder judicial, como el estatuto de
los Jueces y Magistrados del art. 122.1 ([CE 127.2]). -/
theorem el_regimen_lo_fija_la_ley_organica :
    ¬ RegimenDeIncompatibilidades.Valido ⟨.leyAutonomica, true⟩ ∧
      ¬ RegimenDeIncompatibilidades.Valido ⟨.decretoLey, true⟩ ∧
        ¬ RegimenDeIncompatibilidades.Valido ⟨.leyOrdinaria, true⟩ := by decide

/-- Un régimen que no asegure la independencia no cumple el art. 127.2, aunque lo establezca una
ley orgánica. -/
theorem regimen_que_no_asegura_la_independencia_no_vale :
    ¬ RegimenDeIncompatibilidades.Valido ⟨.leyOrganica, false⟩ := by decide

/-- [CE 124.3] [CE 127.2] [CE 149.1.5.ª] La Administración de Justicia es competencia exclusiva del
Estado, y por eso ni el estatuto del Ministerio Fiscal ni el régimen de incompatibilidades del poder
judicial admiten ley autonómica: lo impide el título competencial del art. 149.1.5.ª, no una reserva
de ley orgánica del precepto. -/
theorem la_justicia_es_competencia_exclusiva_del_estado (c : Criterios) :
    ¬ RegulaEstatutoFiscal c .leyAutonomica ∧
      ¬ RegimenDeIncompatibilidades.Valido ⟨.leyAutonomica, true⟩ ∧
      TituloVIII.alcance149 .administracionDeJusticia = .exclusivaPlena := by
  refine ⟨una_ley_autonomica_no_regula_el_estatuto_fiscal c, ?_, ?_⟩
  · decide
  · decide

/-! ## Propuestas para el núcleo

Atendida:
* `RegulaEstatutoFiscal` se apoya en `EsLeyEstatal`, de `Nucleo/Fuentes.lean`, y el módulo usa
  `TituloVIII.alcance149` para el título competencial del art. 149.1.5.ª.

Pendientes:
* `SujetoJurisdiccional` y `ClaseTribunal`: los usan el art. 117 (quién juzga) y el art. 125
  (Tribunales consuetudinarios y tradicionales); ningún otro título ejerce jurisdicción todavía, así
  que no hay duplicación que eliminar.
* `Orden` (órdenes jurisdiccionales) y `organoSuperior`: se apoyan ya en el objeto del recurso del
  Título IX, pero el reparto de asuntos entre Tribunal Supremo y Tribunal Constitucional no se modela
  en ninguno de los dos, así que subirlos al núcleo no los compartiría con nadie.
* Las garantías de independencia, inamovilidad e incompatibilidades aparecen aquí (arts. 117.2,
  127.2) y en el Título VII para los miembros del Tribunal de Cuentas (art. 136.3), pero con forma
  distinta a cada lado: aquí son medidas sobre el juez y allí un registro booleano de garantías, y no
  son equivalentes.
-/
end LeyEspanola.CE.TituloVI
