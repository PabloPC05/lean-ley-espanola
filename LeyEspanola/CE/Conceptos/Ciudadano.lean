import LeyEspanola.Nucleo.Personas
import LeyEspanola.CE.TituloI.Capitulo2

/-!
# El concepto de «ciudadano»: ¿lo define la Constitución sin decirlo?

La Constitución no define «ciudadano», pero lo usa veinte veces. Este módulo pregunta si de esos usos
sale una definición implícita. El método es el de Beth: se toma una incógnita `C : Persona → Bool`
—la extensión del concepto— y cada uso impone sobre ella una restricción decidible; el conjunto de
extensiones que las cumplen todas dice lo que el texto define sin decirlo. Si queda una sola, la
definición está en el texto; si quedan varias, su intersección es quién es seguro ciudadano y su
unión quién lo puede ser; si no queda ninguna, dos preceptos se contradicen sobre el concepto.

## Universo de personas

`Persona` tiene nueve tipos, los mínimos que distinguen los veinte usos: nacionalidad (español, Unión
Europea, tercer Estado, apátrida), edad, residencia y naturaleza física o jurídica. Los tres tipos de
español y los cinco de no español están justificados, uno a uno, en la tabla de abajo.

Se formaliza:
* el universo de personas y sus extensiones (2^9 = 512), enumeradas en `extensiones` ([CE 9.1],
  [CE 13.2], [CE 23.1], [CE 125]);
* la restricción que impone cada uno de los veinte usos y, aparte, la que añaden la LOREG, la LOPJ y
  la STC 53/1983 ([CE 9.1], [CE 9.2], [CE 11.3], [CE 13.4], [CE 18.4], [CE 23.1], [CE 30.4],
  [CE 41], [CE 50], [CE 53.2], [CE 61.1], [CE 77.1], [CE 86.1], [CE 92.1], [CE 104.1], [CE 105],
  [CE 124.1], [CE 125]);
* las tres familias de usos compatibles, la definición que sale de cada una y su incompatibilidad
  ([CE 9.1], [CE 23.1], [CE 41], [CE 53.2], [CE 92.1], [CE 105], [CE 125]);
* la comparación con la equiparación de «los españoles» y «los ciudadanos» del catálogo del Capítulo
  segundo (`Titular.espanoles`, en `CE/TituloI/Capitulo2.lean`) ([CE 23.1], [CE 30.1], [CE 31.1],
  [CE 35.1]).

No formalizado: el título de la Sección 2.ª del Capítulo segundo como norma —se computa aparte, en
`cumpleATodos`, porque una rúbrica no atribuye— y el uso del art. 104.1, que es un adjetivo sobre la
seguridad y no designa una clase de personas.

## Método

Interpretación: un precepto que atribuye a «los ciudadanos» un derecho, un deber o una garantía fija
la clase de sus destinatarios: trata como ciudadano a quien puede serlo y no trata como ciudadano a
quien no puede. Es la operación que hace el Tribunal Constitucional cuando lee «ciudadanos españoles»
del art. 125 como comprensivo de las personas jurídicas, y por eso se adopta aquí.
Caso: si el art. 50 habla de «los ciudadanos durante la tercera edad», una sociedad no puede estar en
la tercera edad y el precepto no la cuenta como ciudadana; si el art. 125 permite ejercer la acción
popular y la STC 53/1983 dice que la ejerce una sociedad, el 125 sí la cuenta.
Fuente: STC 53/1983, citada en la Sinopsis del art. 125
(https://constitucion.congreso.es/detalle-articulo?numero=125): «Están legitimados para concurrir
como acción popular todos los ciudadanos españoles ... Queda excluida la acción popular para los
ciudadanos extranjeros»; según la STC 53/1983 la expresión «ciudadanos españoles» «debe ser
entendida referida tanto a personas físicas como a personas jurídicas». Sinopsis del art. 50: la
«tercera edad» se asocia a «aquel estado vital de la persona en el que, por razón de su longevidad,
se sitúa en un punto de declive o vulnerabilidad psicofísica».

## Simplificaciones

* La residencia solo se distingue en el extranjero y en España, y dentro de España entre residencia
  legal y estancia irregular, porque el art. 13.1 dice «en España» y el art. 13.4 da el asilo «en
  España»: lo que el texto gradúa es la presencia, no el arraigo.
  Caso: un residente de tercer país y un turista del mismo país difieren en el 9.1 (el residente está
  sujeto al ordenamiento y el turista se le escapa al salir), y coinciden en el 13.1 (los dos están
  «en España»).
  Fuente: Sinopsis del art. 13 (https://constitucion.congreso.es/detalle-articulo?numero=13): el
  precepto responde «a la realidad de la sujeción de los extranjeros residentes en un Estado a su
  ordenamiento jurídico».
* No se distingue dentro del español entre nacionalidad de origen y naturalizada, ni la clase de
  persona jurídica (mercantil, asociación, fundación): ningún uso de los veinte los separa.
  Caso: una sociedad anónima y una asociación ejercen la acción popular del art. 125 en los mismos
  términos (`sociedadEspanola`), y un español naturalizado vota igual que uno de origen
  (`espanolMayor`).
  Fuente: LOPJ 19.1 (`fuentes/es/BOE-A-1985-12666.md`), que dice «los ciudadanos de nacionalidad
  española», sin distinguir la clase de persona jurídica.

## Los veinte usos y su restricción

Interpretaciones:
* [CE 9.1] «Los ciudadanos y los poderes públicos están sujetos a la Constitución y al resto del
  ordenamiento jurídico»: deja fuera al extranjero no residente, que no está sujeto al ordenamiento
  español. Es uno de los cinco usos que excluyen a alguien del universo: el 9.1, el 23.1, el 50, el
  105.a y el 105.b dejan fuera al extranjero no residente o a la sociedad, y los demás no excluyen a
  nadie.
  Caso: un turista alemán que no ha pisado España no es «ciudadano» del art. 9.1; el alemán residente
  en Alicante queda dentro de lo que el precepto dice, aunque el 9.1 no lo haga ciudadano para el
  art. 23.1.
  Fuente: Sinopsis del art. 13 (https://constitucion.congreso.es/detalle-articulo?numero=13), que
  explica el art. 13 por «la sujeción de los extranjeros residentes en un Estado a su ordenamiento
  jurídico».
* [CE 9.2] «facilitar la participación de todos los ciudadanos en la vida política, económica,
  cultural y social»: no restringe, porque el destinatario de la norma es el poder público y «todos»
  no identifica a nadie —dice lo mismo del español y del extranjero residente—.
  Caso: que no haya cauces de participación ciudadana en un reglamento se imputa al 9.2, no a este
  módulo; el precepto no permite decir si un residente marroquí es ciudadano.
  Fuente: Sinopsis del art. 105 (https://constitucion.congreso.es/detalle-articulo?numero=105), que
  cita el 9.2 como principio de participación sin fijar titulares.
* [CE 11.3] «aun cuando no reconozcan a sus ciudadanos un derecho recíproco»: no restringe, porque
  son los ciudadanos de otro Estado, no los españoles. Es la acepción internacional del término.
  Caso: un venezolano es «ciudadano» de Venezuela para el art. 11.3 y no es ciudadano español para el
  art. 23.1; la nacionalidad de la Unión Europea del art. 13.2 es la de otro Estado miembro, no una
  nacionalidad española.
  Fuente: Sinopsis del art. 11 (https://constitucion.congreso.es/detalle-articulo?numero=11), que
  trata la nacionalidad como «cualidad jurídica de la persona que conecta con la existencia misma del
  Estado».
* [CE 13.4] «los ciudadanos de otros países y los apátridas podrán gozar del derecho de asilo»: no
  restringe, porque el precepto los distingue entre sí y les da asilo, es decir, los trata como no
  ciudadanos; «ciudadano de otro país» vuelve a ser el nacional de ese país.
  Caso: quien pide asilo por el art. 13.4 no lo pide como ciudadano español; un apátrida no es
  «ciudadano de otro país» y el precepto lo nombra aparte.
  Fuente: el propio texto, que separa «ciudadanos de otros países» y «apátridas»; Sinopsis del
  art. 13.
* [CE 18.4] «garantizar el honor y la intimidad personal y familiar de los ciudadanos»: no restringe
  (ver la duda sobre el honor de las personas jurídicas).
  Caso: una sociedad mercantil tiene honor para el Tribunal Constitucional y no tiene «intimidad
  personal y familiar»; el precepto no dice si es ciudadana, y por eso no se computa.
  Fuente: Sinopsis del art. 18 (https://constitucion.congreso.es/detalle-articulo?numero=18): «el
  derecho al honor ... del mismo gozan todas las personas, con independencia de su nacionalidad», y
  el Tribunal ha «reconocido este derecho a las personas jurídicas».
* [CE 23.1] «Los ciudadanos tienen el derecho a participar en los asuntos públicos ... por sufragio
  universal», leído con el [CE 13.2] «solamente los españoles serán titulares de los derechos
  reconocidos en el artículo 23»: dentro los tres españoles —salvo que la mayoría de edad sea
  condición de la ciudadanía, que es el criterio `mayoriaComoCiudadania`—; fuera la sociedad
  española, los cinco no españoles y, si no se sigue la excepción, el residente de la Unión.
  Caso: un residente marroquí con veinte años en España no es ciudadano para el 23.1; un español de
  diecisiete años lo es y no vota.
  Fuente: Sinopsis del art. 23 (https://constitucion.congreso.es/detalle-articulo?numero=23): «La
  titularidad de los derechos recogidos en este precepto se reconoce únicamente a "los ciudadanos",
  lo que obliga a ponerlo en conexión con el artículo 13»; la DTC 1/1992, que obligó a reformar el
  13.2 para el sufragio municipal de los residentes de la Unión; LOREG 2.1
  (`fuentes/es/BOE-A-1985-11672.md`), «españoles mayores de edad».
* [CE 30.4] «Mediante ley podrán regularse los deberes de los ciudadanos en los casos de grave
  riesgo, catástrofe o calamidad pública»: no restringe, porque el precepto habilita al legislador y
  no atribuye un deber concreto; «los ciudadanos» es la fórmula general del Título I.
  Caso: una ley de protección civil que impone deberes a los residentes, extranjeros incluidos, no
  se opone al 30.4; el precepto no dice si el residente es ciudadano.
  Fuente: Sinopsis del art. 30 (https://constitucion.congreso.es/detalle-articulo?numero=30), que
  remite los apartados 3 y 4 a «los deberes de los ciudadanos en supuestos de grave riesgo».
* [CE 41] «un régimen público de Seguridad Social para todos los ciudadanos»: no restringe, porque
  es un mandato a los poderes públicos y su «todos» es vocación universal, no una definición.
  Caso: la Seguridad Social cubre a los residentes según la ley; el art. 41 no permite decir si un
  residente sin papeles es ciudadano, y por eso se registra como uso que no limita.
  Fuente: Sinopsis del art. 41 (https://constitucion.congreso.es/detalle-articulo?numero=41), § 7.2
  «Universalidad del ámbito de aplicación»: el artículo se refiere a «todos los ciudadanos» como
  destinatarios, lo que implica «una vocación universalista de su ámbito subjetivo de aplicación».
* [CE 50] «suficiencia económica a los ciudadanos durante la tercera edad»: deja fuera a la sociedad
  española, que no puede estar en la tercera edad.
  Caso: una sociedad no es pensionista de jubilación, y por eso no es ciudadana del art. 50; su
  trabajador de sesenta y siete años, sí.
  Fuente: Sinopsis del art. 50 (https://constitucion.congreso.es/detalle-articulo?numero=50): la
  «tercera edad» es «aquel estado vital de la persona en el que, por razón de su longevidad, se sitúa
  en un punto de declive o vulnerabilidad psicofísica».
* [CE 53.2] «Cualquier ciudadano podrá recabar la tutela ... y, en su caso, a través del recurso de
  amparo»: no restringe por sí solo, porque «cualquier» es universal sobre la incógnita y quien
  legitima para el amparo es el art. 162.1.b (ver la duda sobre la lectura contraria).
  Caso: un extranjero con interés legítimo recurre en amparo por el 162.1.b y no por el 53.2; si se
  leyera el 53.2 como identificación de su clase, el texto solo se contradiría ya con el 23.1.
  Fuente: CE 162.1.b, «toda persona natural o jurídica que invoque un interés legítimo».
* [CE 61.1] «respetar los derechos de los ciudadanos y de las Comunidades Autónomas»: no restringe,
  porque es un reenvío a los derechos del Título I dentro del juramento del Rey.
  Caso: el juramento de Felipe VI, con la fórmula del 61.1, no dice si una sociedad es ciudadana: la
  Sinopsis recoge la fórmula y no la interpreta como definición.
  Fuente: Sinopsis del art. 61 (https://constitucion.congreso.es/detalle-articulo?numero=61), que
  transcribe la fórmula del juramento.
* [CE 77.1] «quedando prohibida la presentación directa por manifestaciones ciudadanas»: no
  restringe, porque «ciudadanas» es un adjetivo que califica la manifestación —el modo de
  presentación— y no una clase de personas.
  Caso: una manifestación ante el Congreso no es una petición válida venga de quien venga; el
  precepto no distingue entre manifestantes españoles y extranjeros.
  Fuente: Sinopsis del art. 77 (https://constitucion.congreso.es/detalle-articulo?numero=77), que
  trata el precepto como modalidad del derecho de petición del art. 29.
* [CE 86.1] «los derechos, deberes y libertades de los ciudadanos regulados en el Título I»: no
  restringe, porque es un reenvío a los derechos del Título I y la prohibición se dirige al Gobierno.
  Caso: un decreto-ley que regula el derecho del art. 27.6, del que son titulares personas jurídicas,
  está prohibido por el 86.1 sin necesidad de llamar ciudadana a la sociedad.
  Fuente: Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86), que
  lee la expresión como un ámbito material «más amplio que el vedado en el artículo 81».
* [CE 92.1] «referéndum consultivo de todos los ciudadanos»: en el texto no restringe, porque
  «todos» es universal; la ley electoral y la doctrina lo remiten al cuerpo electoral del censo.
  Caso: un residente italiano vota en las municipales por el 13.2 y no en el referéndum del 92.1; el
  texto no lo dice y la LOREG lo resuelve por el censo.
  Fuente: Sinopsis del art. 92 (https://constitucion.congreso.es/detalle-articulo?numero=92), que
  define el referéndum como consulta al «cuerpo electoral ... basado en el censo».
* [CE 104.1] «garantizar la seguridad ciudadana»: no es un uso del concepto, sino un bien jurídico de
  ámbito colectivo; no entra en el cómputo.
  Caso: la seguridad ciudadana del 104.1 se protege con la ley de seguridad ciudadana; no dice quién
  es ciudadano.
  Fuente: Sinopsis del art. 104 (https://constitucion.congreso.es/detalle-articulo?numero=104): «la
  seguridad ciudadana, que el artículo 104 configura como un bien jurídico de ámbito colectivo».
* [CE 105] letra a) «la audiencia de los ciudadanos, directamente o a través de las organizaciones y
  asociaciones reconocidas por la ley»: deja fuera a la sociedad española, porque las organizaciones
  son el cauce de los ciudadanos y no ciudadanos ellas mismas.
  Caso: una asociación comparece en la audiencia del 105.a en nombre de sus socios; la sociedad
  mercantil afectada por el reglamento no es «ciudadano» del precepto, aunque sea interesada del
  105.c.
  Fuente: Sinopsis del art. 105: la participación «puede articularse, solo o simultáneamente, como
  participación directa de los ciudadanos o indirecta a través de las organizaciones y asociaciones
  "reconocidas por la ley"».
* [CE 105] letra b) «el acceso de los ciudadanos a los archivos y registros administrativos»: deja
  fuera a la sociedad española, por la misma razón y porque el precepto protege «la intimidad de las
  personas».
  Caso: el acceso de una sociedad a un registro administrativo no es el derecho del 105.b; el de un
  vecino, sí.
  Fuente: Sinopsis del art. 105, que describe el acceso como derecho de los ciudadanos y lo limita
  por «la intimidad de las personas».
* [CE 124.1] «en defensa de la legalidad, de los derechos de los ciudadanos y del interés público»:
  no restringe, porque es un mandato al Ministerio Fiscal y no atribuye nada a los ciudadanos.
  Caso: el Fiscal actúa de oficio por el 124.1 sin que nadie sea ciudadano; el precepto no delimita.
  Fuente: Sinopsis del art. 124 (https://constitucion.congreso.es/detalle-articulo?numero=124), que
  lee la referencia como la misión del Fiscal, copiada en la LOPJ 541.
* [CE 125] «Los ciudadanos podrán ejercer la acción popular»: en el texto no restringe; con la LOPJ
  19.1 y la STC 53/1983 entran los españoles, personas físicas o jurídicas, y quedan fuera los
  extranjeros y los apátridas. Es la familia que rompe el concepto.
  Caso: una sociedad española ejerce la acción popular y un ciudadano francés no; el texto no lo dice
  y la ley y el Tribunal sí.
  Fuente: LOPJ 19.1 (`fuentes/es/BOE-A-1985-12666.md`), «los ciudadanos de nacionalidad española
  podrán ejercer la acción popular»; Sinopsis del art. 125: la STC 53/1983 entiende «ciudadanos
  españoles» referido «tanto a personas físicas como a personas jurídicas».
* [CE 23.1] [CE 30.4] [CE 31.1] [CE 35.1] la rúbrica de la Sección 2.ª del Capítulo segundo, «De
  los derechos y deberes de los ciudadanos», no restringe por sí sola, pero comparada con los
  titulares que nombran sus artículos no cuadra: el 30.1 y el 35.1 dicen «los españoles», el 31.1
  dice «Todos contribuirán» y el 30.4 «los deberes de los ciudadanos». Leída como identificación de
  sus titulares, vacía el concepto (ver la fricción).
  Caso: un residente extranjero contribuye por el 31.1 y no es ciudadano por el 23.1; la rúbrica los
  mete en la misma sección.
  Fuente: Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53), que
  llama a los arts. 30 a 38 «derechos y deberes de los ciudadanos»; Sinopsis del art. 41, que lee el
  «todos» del 31.1 como universal.

## Dudas

Dudas:
* [CE 18.4] El honor alcanza a las personas jurídicas y la intimidad personal y familiar no, y el
  precepto protege las dos cosas con la misma palabra: no se puede decidir si la sociedad española es
  ciudadana para el 18.4, y por eso la restricción no se computa.
  Caso: una sociedad mercantil difamada tiene honor y no tiene intimidad familiar; con el precepto
  solo no se sabe si entra o no.
  Fuente: Sinopsis del art. 18, que reconoce el honor a las personas jurídicas y describe la
  intimidad como derecho «vinculado a la propia personalidad».
* [CE 53.2] Si «cualquier ciudadano» se lee como identificación de la clase de legitimados para el
  amparo, el texto se contradice ya solo: el 162.1.b legitima a «toda persona natural o jurídica que
  invoque un interés legítimo» y el 23.1 reserva el derecho a los españoles. La lectura adoptada es
  la otra, y la contradicción se pone de manifiesto con la STC 53/1983.
  Caso: una sociedad extranjera con interés legítimo en un amparo: por el 162.1.b está legitimada y
  por el 23.1 no sería ciudadana.
  Fuente: CE 162.1.b; el teorema `ninguna_extension_del_texto_hace_ciudadanos_a_todos` demuestra que
  ninguna extensión compatible con el texto hace ciudadanos a todos los tipos.
* [CE 125] El art. 125 cubre la acción popular y la participación en el Jurado, y la edad para el
  Jurado la fija la LO 5/1995, que no está en `fuentes/`: por eso la familia de la acción popular deja
  al menor sin decidir y sus cotas son los tres españoles como seguros y el menor como posible.
  Caso: un español de diecisiete años como jurado: el módulo no lo decide.
  Fuente: LOPJ 19.2 y 20.3 (`fuentes/es/BOE-A-1985-12666.md`), que regulan la participación sin fijar
  la edad; la LO 5/1995, del Tribunal del Jurado, no está entre las fuentes.
* [CE 11.3] [CE 92.1] El español residente en el extranjero vota en las elecciones generales por el
  censo de residentes ausentes (LOREG 75.1), pero el referéndum del 92.1 se rige por la LO 2/1980, que
  no está en `fuentes/`: no se puede verificar si vota, y el módulo lo deja dentro del concepto con el
  texto y con la LOREG.
  Caso: un español inscrito en el consulado de Buenos Aires vota al Congreso por el 23.1 y no consta
  que vote en un referéndum consultivo.
  Fuente: LOREG 75.1 (`fuentes/es/BOE-A-1985-11672.md`), que envía la documentación a «cada persona de
  nacionalidad española inscrita en el censo de los electores residentes-ausentes».
* [CE 105] La lectura de «a través de las organizaciones y asociaciones» como cauce y no como
  titular deja fuera a la sociedad; la lectura contraria la metería dentro del 105 y con ella el texto
  seguiría teniendo una sola extensión, porque el 23.1 la excluye igual.
  Caso: una sociedad que alega el 105.a para ser oída en un reglamento: con la lectura adoptada no es
  ciudadana del precepto y el reglamento la oye como interesada del 105.c.
  Fuente: Sinopsis del art. 105, que distingue la participación «directa de los ciudadanos» de la
  «indirecta a través de las organizaciones y asociaciones».

## Fricciones

Fricciones:
* [CE 23.1] [CE 125] «Ciudadano» no puede significar lo mismo en los dos preceptos: la LOPJ 19.1, con
  la STC 53/1983, hace ciudadana a una sociedad española para la acción popular y el art. 23.1 no
  admite personas jurídicas. El modelo lo demuestra: el conjunto de extensiones compatible con los
  veinte usos y las fuentes de desarrollo es vacío, y las familias del sufragio y de la acción popular
  no tienen ninguna extensión común.
  Caso: una sociedad anónima española puede ejercer la acción popular del 125 y no puede votar en el
  referéndum del 92.1; si «ciudadano» fuera un solo concepto, una de las dos cosas estaría mal.
  Fuente: LOPJ 19.1 y Sinopsis del art. 125 (STC 53/1983); CE 23.1 y 13.2; LOREG 4.1, «el derecho de
  sufragio se ejerce personalmente».
* [CE 23.1] [CE 31.1] La rúbrica de la Sección 2.ª llama «ciudadanos» a los titulares de los arts. 30
  a 38, y entre ellos el 31.1 pone a «Todos», que alcanza al extranjero residente que tributa; el
  art. 23.1 lo deja fuera. Leída como identificación, la rúbrica vacía el concepto.
  Caso: un residente británico paga IRPF por el 31.1 y no es ciudadano por el 23.1, y la rúbrica de la
  sección los mete a los dos en el mismo epígrafe.
  Fuente: Sinopsis del art. 53, que llama a los arts. 30 a 38 «derechos y deberes de los ciudadanos»;
  Sinopsis del art. 41, que lee el «todos» del 41 y del 31.1 como universal.

## Qué sale

Todo lo que sigue lo comprueba el kernel con `decide` sobre las 512 extensiones:

* Con el texto solo, la extensión es única: los tres españoles, personas físicas, de cualquier edad y
  residencia (`el_texto_define_el_concepto`). El texto define el concepto sin decirlo.
* Si el art. 13.2 cuenta como titularidad del derecho del art. 23, quedan dos extensiones que solo
  discrepan en el residente de la Unión, y las cotas son los tres españoles como seguros y esos más
  el residente de la Unión como posibles (`seguros_texto`, `posibles_texto`).
* Con las fuentes de desarrollo no queda ninguna: la STC 53/1983 vacía el conjunto
  (`la_stc_vacia_el_concepto`); sin ella, la LOREG y la LOPJ 19.1 confirman la extensión del texto
  (`sin_la_stc_hay_una_sola`).
* Los usos se agrupan en tres familias, cada una con su definición, y las tres son incompatibles de dos
  en dos (`las_tres_familias_son_incompatibles`): «titular de los derechos políticos»
  (`la_familia_del_sufragio_define`), «quien puede ejercer la acción popular»
  (`la_familia_de_la_accion_popular_deja_la_edad_abierta`) y «persona sujeta al ordenamiento»
  (`la_familia_del_ordenamiento_define`).
* La equiparación de `Titular.espanoles` es la lectura del texto (`el_catalogo_es_la_lectura_del_texto`)
  y deja de valer en cuanto se mira el art. 125 (`el_catalogo_no_sirve_para_la_accion_popular`) o el
  art. 9.1 (`el_catalogo_no_sirve_para_el_ordenamiento`).
-/

namespace LeyEspanola.CE.Conceptos.Ciudadano

open LeyEspanola

-- Las extensiones se enumeran ocho veces por teorema: la reducción del kernel necesita margen.
set_option maxRecDepth 10000

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 23.1 con el art. 12 y la LOREG 2.1: ¿la mayoría de edad es condición de la ciudadanía o
  solo del ejercicio del sufragio? `false` = solo del sufragio, porque la nacionalidad y la
  ciudadanía son coextensas y la edad no cambia la nacionalidad (lectura adoptada); `true` = también
  de la ciudadanía, porque el art. 23.1 llama ciudadano al titular del derecho de sufragio, que la
  LOREG 2.1 reserva a los españoles mayores de edad.
  Caso: un español de dieciséis años. Con `false` es ciudadano y no vota; con `true` no es ciudadano,
  y el conjunto de extensiones compatibles con el texto baja de tres españoles a dos.
  Fuente: Sinopsis del art. 11 (https://constitucion.congreso.es/detalle-articulo?numero=11): «la
  coextensión entre ambos [nacionalidad y ciudadanía] se deriva de la lectura conjunta de los
  artículos 13.2 y 23.1 de la Constitución, sobre la titularidad del derecho de sufragio, con la
  excepción de los ciudadanos europeos»; LOREG 2.1
  (`fuentes/es/BOE-A-1985-11672.md`): «El derecho de sufragio corresponde a los españoles mayores de
  edad». -/
  mayoriaComoCiudadania : Bool := false
  /-- Art. 13.2: los residentes de la Unión Europea, ¿son ciudadanos para el art. 23? `false` = no,
  porque la excepción del 13.2 les atribuye un derecho del art. 23 sin llamarlos ciudadanos y la
  Sinopsis del art. 11 los pone como excepción de la coextensión (lectura adoptada); `true` = sí,
  porque el 13.2 dice que «serán titulares» de ese derecho y el art. 23.1 llama ciudadano a su
  titular.
  Caso: un residente italiano en Madrid. Con `false` no entra en el concepto y el texto deja una sola
  extensión; con `true` entra, y el texto deja dos (con él y sin él), con la misma cota inferior.
  Fuente: Sinopsis del art. 11 y del art. 23
  (https://constitucion.congreso.es/detalle-articulo?numero=23): «La titularidad de los derechos
  recogidos en este precepto se reconoce únicamente a "los ciudadanos", lo que obliga a ponerlo en
  conexión con el artículo 13»; LOREG 176.1 y 177.1.a
  (`fuentes/es/BOE-A-1985-11672.md`), que les reconocen el sufragio municipal. -/
  ueTitularDel23 : Bool := false

/-! ## Universo de personas -/

/-- Tipos de persona que distinguen los usos de «ciudadano» en el texto. -/
inductive Persona where
  /-- Español mayor de edad residente en España, persona física ([CE 23.1], [CE 92.1], [CE 125]). -/
  | espanolMayor
  /-- Español menor de edad ([CE 12], [CE 23.1]); la LOREG 2.1 lo excluye del sufragio. -/
  | espanolMenor
  /-- Español mayor de edad que reside fuera de España ([CE 11.3]); la LOREG 75.1 le da el voto. -/
  | espanolEnElExtranjero
  /-- Persona jurídica española ([CE 125] con la STC 53/1983; [CE 23.1] la excluye). -/
  | sociedadEspanola
  /-- Nacional de otro Estado de la Unión Europea residente en España ([CE 13.2] reformado en 1992). -/
  | ciudadanoUEResidente
  /-- Nacional de un tercer Estado con residencia legal en España ([CE 13.1], [CE 9.1]). -/
  | extranjeroResidente
  /-- Nacional de un tercer Estado en España sin residencia legal ([CE 13.1], [CE 18.4]). -/
  | extranjeroIrregular
  /-- Nacional de un tercer Estado que no está en España ([CE 13.4], [CE 9.1]). -/
  | extranjeroNoResidente
  /-- Persona sin nacionalidad que está en España ([CE 13.4]). -/
  | apatrida
  deriving Repr, DecidableEq, BEq

/-- Los nueve tipos de persona, en el orden en que se leen los resultados. -/
def todas : List Persona :=
  [.espanolMayor, .espanolMenor, .espanolEnElExtranjero, .sociedadEspanola, .ciudadanoUEResidente,
   .extranjeroResidente, .extranjeroIrregular, .extranjeroNoResidente, .apatrida]

/-- Los españoles, personas físicas, de cualquier edad y residencia ([CE 11.1], [CE 13.2]). -/
def losEspanoles : List Persona := [.espanolMayor, .espanolMenor, .espanolEnElExtranjero]

/-- [CE 11.1] [CE 13.2] Situación de nacionalidad de cada tipo, con el vocabulario de
`Nucleo.Personas`: los españoles, extranjeros y el apátrida. La nacionalidad de la Unión Europea no
es una nacionalidad española, sino la de otro Estado miembro. -/
def Persona.condicion : Persona → Condicion
  | .espanolMayor | .espanolMenor | .espanolEnElExtranjero => .espanolDeOrigen
  | .sociedadEspanola => .espanolNaturalizado
  | .ciudadanoUEResidente | .extranjeroResidente | .extranjeroIrregular
  | .extranjeroNoResidente => .extranjero
  | .apatrida => .apatrida

/-- [CE 13.2] ¿Tiene la nacionalidad española? -/
def esEspanol (p : Persona) : Bool := p.condicion.esEspanol

/-- [CE 13.2] «Los españoles» del Título I son las personas físicas con nacionalidad española: los
tres tipos de español, y no la sociedad, aunque tenga nacionalidad española en el tráfico. -/
def esEspanolPersonaFisica : Persona → Bool
  | .espanolMayor | .espanolMenor | .espanolEnElExtranjero => true
  | _ => false

theorem los_espanoles_del_13_2 : (todas.filter esEspanolPersonaFisica) = losEspanoles := by decide

/-- La condición de nacionalidad de `Nucleo/Personas` no basta para el art. 13.2: leída como la
nacionalidad que registra `Condicion`, la sociedad española también es «española», y entonces el 13.2
la haría titular de los derechos del art. 23, que es lo que el art. 23.1 le niega ([CE 13.2],
[CE 23.1]).

Interpretación: la nacionalidad de las personas jurídicas es una noción de Derecho privado y el
Título I no las llama «españoles» a estos efectos: sus deberes son militares (art. 30.2) y de trabajo
(art. 35.1), que solo caben en personas físicas.
Caso: una sociedad anónima domiciliada en Madrid tiene nacionalidad española para el Código de
comercio y no es «español» para el art. 13.2, de modo que no es titular del art. 23 por esa vía.
Fuente: los arts. 30.2 («obligaciones militares de los españoles») y 35.1 («deber de trabajar»), que
presuponen persona física; la Sinopsis del art. 11
(https://constitucion.congreso.es/detalle-articulo?numero=11) trata la nacionalidad como «cualidad
jurídica de la persona». -/
theorem la_nacionalidad_sola_no_distingue_la_sociedad :
    esEspanol .sociedadEspanola = true ∧ esEspanol .espanolMayor = true := by decide

/-! ## Extensiones del concepto -/

/-- Extensión de la incógnita: qué tipos de persona son ciudadanos. -/
abbrev Extension := Persona → Bool

/-- La extensión que tiene por ciudadanos exactamente a los de una lista. -/
def son (ps : List Persona) : Extension := fun p => ps.elem p

/-- La extensión de la familia del sufragio: los españoles que votan ([CE 23.1], [CE 92.1]). -/
def soloLosQueVotan : Extension := son [.espanolMayor, .espanolEnElExtranjero]

/-- La extensión de la familia de la acción popular: los españoles, personas físicas o jurídicas
([CE 125] con la LOPJ 19.1 y la STC 53/1983). -/
def soloLosDeLaAccionPopular : Extension :=
  son [.espanolMayor, .espanolEnElExtranjero, .sociedadEspanola]

/-- La extensión de la familia del ordenamiento: toda persona sujeta al ordenamiento español
([CE 9.1], [CE 41], [CE 105]). -/
def todosLosSujetos : Extension :=
  son [.espanolMayor, .espanolMenor, .espanolEnElExtranjero, .sociedadEspanola,
       .ciudadanoUEResidente, .extranjeroResidente, .extranjeroIrregular, .apatrida]

/-- Todas las extensiones, cerrando por la izquierda los tipos de `todas`: 2^9 = 512. -/
def extensionesDe : List Persona → Extension → List Extension
  | [], f => [f]
  | p :: ps, f => extensionesDe ps (fun q => if q = p then true else f q) ++ extensionesDe ps f

/-- Las 512 extensiones posibles del concepto ([CE 9.1], [CE 23.1], [CE 125]). -/
def extensiones : List Extension := extensionesDe todas (fun _ => false)

/-- Las extensiones de `extensiones` que cumplen un predicado. -/
def extensionesQue (P : Extension → Bool) : List Extension := extensiones.filter P

/-- Quién es seguro ciudadano: el tipo que es ciudadano en todas las extensiones compatibles. -/
def segun (P : Extension → Bool) : List Persona :=
  todas.filter (fun p => (extensionesQue P).all (fun e => e p))

/-- Quién lo puede ser: el tipo que es ciudadano en alguna extensión compatible. -/
def posible (P : Extension → Bool) : List Persona :=
  todas.filter (fun p => (extensionesQue P).any (fun e => e p))

/-- Una restricción es una lista de exigencias: cada tipo de persona, con el valor que el precepto le
da en la extensión. -/
def Cumple (d : List (Persona × Bool)) (C : Extension) : Prop :=
  ∀ par ∈ d, C par.1 = par.2

instance (d : List (Persona × Bool)) (C : Extension) : Decidable (Cumple d C) :=
  inferInstanceAs (Decidable (∀ par ∈ d, C par.1 = par.2))

/-! ## Usos de «ciudadano» en el texto -/

/-- Los veinte usos de «ciudadano» en la Constitución, en el orden de los artículos. -/
inductive Uso where
  | art9_1 | art9_2 | art11_3 | art13_4 | art18_4 | art23_1 | seccion2 | art30_4 | art41 | art50
  | art53_2 | art61_1 | art77_1 | art86_1 | art92_1 | art104_1 | art105a | art105b | art124_1
  | art125
  deriving Repr, DecidableEq

/-- Los veinte usos, en el orden en que aparecen en el texto. -/
def usos : List Uso :=
  [.art9_1, .art9_2, .art11_3, .art13_4, .art18_4, .art23_1, .seccion2, .art30_4, .art41, .art50,
   .art53_2, .art61_1, .art77_1, .art86_1, .art92_1, .art104_1, .art105a, .art105b, .art124_1,
   .art125]

/-- Restricción que impone cada uso sobre la extensión del concepto. -/
def exigeTexto (c : Criterios) : Uso → List (Persona × Bool)
  | .art9_1 =>
    -- Sometido al ordenamiento jurídico: quien no está en España ni es español no lo está.
    [(.extranjeroNoResidente, false)]
  | .art9_2 => []
  | .art11_3 => []
  | .art13_4 => []
  | .art18_4 => []
  | .art23_1 =>
    [(.espanolMayor, true), (.espanolEnElExtranjero, true), (.espanolMenor, !c.mayoriaComoCiudadania)] ++
      (if c.ueTitularDel23 then [] else [(.ciudadanoUEResidente, false)]) ++
      [(.sociedadEspanola, false), (.extranjeroResidente, false), (.extranjeroIrregular, false),
       (.extranjeroNoResidente, false), (.apatrida, false)]
  | .seccion2 => []
  | .art30_4 => []
  | .art41 => []
  | .art50 => [(.sociedadEspanola, false)]
  | .art53_2 => []
  | .art61_1 => []
  | .art77_1 => []
  | .art86_1 => []
  | .art92_1 => []
  | .art104_1 => []
  | .art105a => [(.sociedadEspanola, false)]
  | .art105b => [(.sociedadEspanola, false)]
  | .art124_1 => []
  | .art125 => []

/-- Lo que exigen los veinte usos del texto. -/
def cumpleTexto (c : Criterios) (C : Extension) : Prop :=
  ∀ u ∈ usos, Cumple (exigeTexto c u) C

instance (c : Criterios) (C : Extension) : Decidable (cumpleTexto c C) :=
  inferInstanceAs (Decidable (∀ u ∈ usos, Cumple (exigeTexto c u) C))

/-- Extensiones compatibles con los veinte usos del texto. -/
def extensionesTexto (c : Criterios) : List Extension :=
  extensionesQue (fun e => decide (cumpleTexto c e))

/-- Cuántas extensiones compatibles con el texto hay. -/
def cuentaTexto (c : Criterios) : Nat := (extensionesTexto c).length

/-! ## Fuentes de desarrollo -/

/-- Restricciones que añaden las fuentes de desarrollo que están en `fuentes/es/` o que cita la
Sinopsis del artículo. -/
inductive Fuente where
  /-- LOREG 2.1: el sufragio es de los españoles mayores de edad. -/
  | loregSufragio
  /-- LOREG 4.1: el sufragio se ejerce personalmente. -/
  | loregPersonal
  /-- LOREG 75.1: los españoles inscritos en el censo de residentes ausentes votan. -/
  | loregCera
  /-- LOPJ 19.1: la acción popular corresponde a los ciudadanos de nacionalidad española. -/
  | lopjAccionPopular
  /-- STC 53/1983: «ciudadanos españoles» comprende a las personas jurídicas. -/
  | stc53_1983
  deriving Repr, DecidableEq

/-- Restricción que impone cada fuente de desarrollo. La LOREG 2.1 no entra aquí: no añade una
exigencia al concepto del texto, sino que reinterpreta su clase, y por eso vive en
`Criterios.mayoriaComoCiudadania`. -/
def exigeFuente : Fuente → List (Persona × Bool)
  | .loregSufragio => [(.espanolMenor, false)]
  | .loregPersonal => [(.sociedadEspanola, false)]
  | .loregCera => [(.espanolEnElExtranjero, true)]
  | .lopjAccionPopular =>
    [(.espanolMayor, true), (.espanolEnElExtranjero, true), (.ciudadanoUEResidente, false),
     (.extranjeroResidente, false), (.extranjeroIrregular, false), (.extranjeroNoResidente, false),
     (.apatrida, false)]
  | .stc53_1983 => [(.sociedadEspanola, true)]

/-- Las fuentes de desarrollo que se añaden al texto. -/
def fuentes : List Fuente := [.loregPersonal, .loregCera, .lopjAccionPopular, .stc53_1983]

/-- Las mismas fuentes sin la STC 53/1983, para ver qué aporta cada una. -/
def fuentesSinLaStc : List Fuente := [.loregPersonal, .loregCera, .lopjAccionPopular]

/-- Lo que exigen el texto y las fuentes de desarrollo. -/
def cumpleConFuentes (c : Criterios) (fs : List Fuente) (C : Extension) : Prop :=
  cumpleTexto c C ∧ ∀ f ∈ fs, Cumple (exigeFuente f) C

instance (c : Criterios) (fs : List Fuente) (C : Extension) : Decidable (cumpleConFuentes c fs C) :=
  inferInstanceAs (Decidable (cumpleTexto c C ∧ ∀ f ∈ fs, Cumple (exigeFuente f) C))

/-! ## Familias de usos -/

/-- Las tres lecturas del concepto que sostienen los usos. -/
inductive Familia where
  /-- «Ciudadano = titular de los derechos políticos»: arts. 23.1, 92.1 y 13.2. -/
  | sufragio
  /-- «Ciudadano = quien puede ejercer la acción popular»: arts. 125 y 53.2. -/
  | accionPopular
  /-- «Ciudadano = persona sujeta al ordenamiento y administrada»: arts. 9.1, 41 y 105. -/
  | ordenamiento
  deriving Repr, DecidableEq

/-- La definición que extrae cada familia. La del sufragio usa la LOREG 2.1 y 4.1, y la de la acción
popular la LOPJ 19.1 y la STC 53/1983. -/
def define : Familia → Criterios → List (Persona × Bool)
  | .sufragio, c =>
    [(.espanolMayor, true), (.espanolEnElExtranjero, true), (.espanolMenor, false),
     (.sociedadEspanola, false), (.extranjeroResidente, false), (.extranjeroIrregular, false),
     (.extranjeroNoResidente, false), (.apatrida, false)] ++
      (if c.ueTitularDel23 then [(.ciudadanoUEResidente, true)]
       else [(.ciudadanoUEResidente, false)])
  | .accionPopular, _ =>
    -- El menor queda libre: el art. 125 también cubre el Jurado, cuya edad fija la LO 5/1995, que no
    -- está en `fuentes/es/`.
    [(.espanolMayor, true), (.espanolEnElExtranjero, true), (.sociedadEspanola, true),
     (.ciudadanoUEResidente, false), (.extranjeroResidente, false), (.extranjeroIrregular, false),
     (.extranjeroNoResidente, false), (.apatrida, false)]
  | .ordenamiento, _ =>
    [(.espanolMayor, true), (.espanolMenor, true), (.espanolEnElExtranjero, true),
     (.sociedadEspanola, true), (.ciudadanoUEResidente, true), (.extranjeroResidente, true),
     (.extranjeroIrregular, true), (.apatrida, true), (.extranjeroNoResidente, false)]

/-- Lo que exige una familia de usos. -/
def cumpleFamilia (f : Familia) (c : Criterios) (C : Extension) : Prop :=
  Cumple (define f c) C

instance (f : Familia) (c : Criterios) (C : Extension) : Decidable (cumpleFamilia f c C) :=
  inferInstanceAs (Decidable (Cumple (define f c) C))

/-- Extensiones compatibles con una familia de usos. -/
def extensionesFamilia (f : Familia) (c : Criterios) : List Extension :=
  extensionesQue (fun e => decide (cumpleFamilia f c e))

/-- Cuántas extensiones admite una familia. -/
def cuentaFamilia (f : Familia) (c : Criterios) : Nat := (extensionesFamilia f c).length

/-- Las extensiones compatibles con dos familias a la vez. -/
def cuentaDosFamilias (f g : Familia) (c : Criterios) : Nat :=
  (extensionesQue (fun e => decide (cumpleFamilia f c e ∧ cumpleFamilia g c e))).length

/-! ## La equiparación del catálogo del Capítulo segundo -/

/-- La extensión que el catálogo de `CE/TituloI/Capitulo2.lean` da a `Titular.espanoles`, que mete
juntos «los españoles» y «los ciudadanos»: los españoles, sin distinción de edad ni de residencia, y
sin personas jurídicas. -/
def comoElCatalogo : Extension := son losEspanoles

/-- Lectura de la rúbrica de la Sección 2.ª del Capítulo segundo —«De los derechos y deberes de los
ciudadanos»— como identificación de sus titulares: todos los del art. 31.1, que dice «Todos
contribuirán». -/
def cumpleATodos (C : Extension) : Prop := ∀ p ∈ todas, C p = true

instance (C : Extension) : Decidable (cumpleATodos C) :=
  inferInstanceAs (Decidable (∀ p ∈ todas, C p = true))

/-! ## Lo que dice el texto solo -/

/-- En la lectura adoptada los veinte usos dejan una sola extensión del concepto, y con la excepción
del art. 13.2 leída como titularidad del derecho del art. 23 dejan dos, que solo discrepan en el
residente de la Unión ([CE 13.2], [CE 23.1]). -/
theorem cuenta_texto (c : Criterios) : cuentaTexto c = if c.ueTitularDel23 then 2 else 1 := by
  cases c with
  | mk may ue => cases may <;> cases ue <;> decide

/-- [Beth] El texto define el concepto sin decirlo: la única extensión compatible con los veinte usos
es «los españoles», personas físicas, de cualquier edad y residencia ([CE 9.1], [CE 23.1], [CE 50],
[CE 105]). -/
theorem el_texto_define_el_concepto :
    ∀ e ∈ extensiones, cumpleTexto {} e → ∀ p ∈ todas, e p = (son losEspanoles) p := by
  decide

example : cumpleTexto {} (son losEspanoles) := by decide
example : ¬ cumpleTexto {} (son [.espanolMayor, .sociedadEspanola]) := by decide
example : ¬ cumpleTexto {} (son [.espanolMayor, .extranjeroResidente]) := by decide

/-- Con la excepción del art. 13.2 leída como titularidad del derecho del art. 23, el texto deja dos
extensiones, que solo discrepan en el residente de la Unión: en todo lo demás dicen lo mismo
([CE 13.2], [CE 23.1]). -/
theorem con_la_ue_como_titular_del_23 :
    ∀ e ∈ extensiones, cumpleTexto { ueTitularDel23 := true } e →
      ∀ p ∈ todas, p ≠ .ciudadanoUEResidente → e p = (son losEspanoles) p := by
  decide

/-- Con la mayoría de edad como condición de la ciudadanía, el texto deja una sola extensión, que
excluye al menor ([CE 12], [CE 23.1]). -/
theorem con_la_mayoria_como_condicion_de_ciudadania :
    ∀ e ∈ extensiones, cumpleTexto { mayoriaComoCiudadania := true } e →
      ∀ p ∈ todas, e p = (son [.espanolMayor, .espanolEnElExtranjero]) p := by
  decide

/-- Quién es seguro ciudadano con el texto solo: los españoles, y el menor solo si la mayoría de edad
no es condición de la ciudadanía ([CE 12], [CE 13.2], [CE 23.1]). -/
theorem seguros_texto (c : Criterios) :
    segun (fun e => decide (cumpleTexto c e)) =
      (if c.mayoriaComoCiudadania then [.espanolMayor, .espanolEnElExtranjero] else losEspanoles) := by
  cases c with
  | mk may ue => cases may <;> cases ue <;> decide

/-- Quién lo puede ser: los españoles que la lectura deje y, si el art. 13.2 cuenta, el residente de
la Unión ([CE 13.2]). -/
theorem posibles_texto (c : Criterios) :
    posible (fun e => decide (cumpleTexto c e)) =
      (if c.mayoriaComoCiudadania then [.espanolMayor, .espanolEnElExtranjero] else losEspanoles) ++
        (if c.ueTitularDel23 then [.ciudadanoUEResidente] else []) := by
  cases c with
  | mk may ue => cases may <;> cases ue <;> decide

/-- [CE 23.1] [CE 13.2] Una sociedad española no es ciudadana para el texto, en ninguna lectura de
los criterios: los dos preceptos hablan de personas. -/
theorem la_sociedad_no_es_ciudadana_del_texto (c : Criterios) :
    ∀ e ∈ extensiones, cumpleTexto c e → e .sociedadEspanola = false := by
  cases c with
  | mk may ue => cases may <;> cases ue <;> decide

/-- [CE 23.1] [CE 13.1] Un extranjero residente no es ciudadano para el art. 23.1, aunque goce de las
libertades del Título I. -/
theorem el_extranjero_residente_no_es_ciudadano_del_23 (c : Criterios) :
    ∀ e ∈ extensiones, cumpleTexto c e → e .extranjeroResidente = false := by
  cases c with
  | mk may ue => cases may <;> cases ue <;> decide

/-- La equiparación de «los españoles» y «los ciudadanos» del catálogo del Capítulo segundo es
exactamente la extensión que deja el texto ([CE 23.1], [CE 30.1], [CE 35.1]). -/
theorem el_catalogo_es_la_lectura_del_texto :
    cumpleTexto {} comoElCatalogo ∧ cumpleTexto { ueTitularDel23 := true } comoElCatalogo := by
  decide

/-! ## Lo que añaden las fuentes de desarrollo -/

/-- La STC 53/1983 vacía el concepto: la acción popular del art. 125 la ejerce una sociedad española
(LOPJ 19.1) y el art. 23.1 no admite personas jurídicas ([CE 23.1], [CE 125]). -/
theorem la_stc_vacia_el_concepto (c : Criterios) :
    (extensionesQue (fun e => decide (cumpleConFuentes c fuentes e))).length = 0 := by
  cases c with
  | mk may ue => cases may <;> cases ue <;> decide

/-- Sin la STC 53/1983 las fuentes de desarrollo no cambian nada: la LOREG y la LOPJ 19.1 confirman
la extensión del texto ([CE 23.1], [CE 125]). -/
theorem sin_la_stc_hay_una_sola (c : Criterios) :
    (extensionesQue (fun e => decide (cumpleConFuentes c fuentesSinLaStc e))).length = 1 := by
  cases c with
  | mk may ue => cases may <;> cases ue <;> decide

/-- La regla de edad de la LOREG 2.1 no se puede añadir por fuera del concepto: el texto ya cuenta al
menor como español y las dos cosas juntas no se pueden cumplir. Por eso la edad es un criterio y no
una fuente ([CE 12], [CE 23.1]). -/
theorem la_edad_no_se_anade_por_fuera :
    (extensionesQue (fun e => decide (cumpleConFuentes {} [.loregSufragio] e))).length = 0 := by
  decide

/-! ## Las tres familias -/

/-- La familia del sufragio define el concepto: los españoles que votan ([CE 23.1], [CE 92.1], LOREG
2.1 y 4.1). -/
theorem la_familia_del_sufragio_define (c : Criterios) :
    ∀ e ∈ extensiones, cumpleFamilia .sufragio c e →
      ∀ p ∈ todas,
        e p = (son (if c.ueTitularDel23 then
                      [.espanolMayor, .espanolEnElExtranjero, .ciudadanoUEResidente]
                    else [.espanolMayor, .espanolEnElExtranjero])) p := by
  cases c with
  | mk may ue => cases may <;> cases ue <;> decide

/-- La familia del ordenamiento define el concepto: toda persona sujeta al ordenamiento español,
incluidas las personas jurídicas, los menores y los extranjeros que están en España ([CE 9.1],
[CE 41], [CE 105]). -/
theorem la_familia_del_ordenamiento_define :
    ∀ e ∈ extensiones, cumpleFamilia .ordenamiento {} e →
      ∀ p ∈ todas, e p = todosLosSujetos p := by
  decide

/-- La familia de la acción popular no decide la edad: el art. 125 cubre la acción popular y el
Jurado, y la edad del Jurado la fija una ley que no está en `fuentes/`. Deja dos extensiones, y sus
cotas son los tres españoles —físicos o jurídicos— como seguros y el menor como posible ([CE 125]). -/
theorem la_familia_de_la_accion_popular_deja_la_edad_abierta :
    segun (fun e => decide (cumpleFamilia .accionPopular {} e)) =
        [.espanolMayor, .espanolEnElExtranjero, .sociedadEspanola] ∧
      posible (fun e => decide (cumpleFamilia .accionPopular {} e)) =
        [.espanolMayor, .espanolMenor, .espanolEnElExtranjero, .sociedadEspanola] := by
  decide

example : cumpleFamilia .accionPopular {} soloLosDeLaAccionPopular := by decide
example : ¬ cumpleFamilia .sufragio {} soloLosDeLaAccionPopular := by decide
example : cumpleFamilia .ordenamiento {} todosLosSujetos := by decide
example : ¬ cumpleFamilia .ordenamiento {} soloLosQueVotan := by decide
example : cumpleFamilia .sufragio {} soloLosQueVotan := by decide

/-- Una sociedad española puede ejercer la acción popular del art. 125 —así lo dice la LOPJ 19.1 con
la STC 53/1983— pero no puede votar en el referéndum del art. 92.1, que es «de todos los
ciudadanos» y se ejerce personalmente (LOREG 4.1) ([CE 92.1], [CE 125]). -/
theorem una_sociedad_puede_la_accion_popular_y_no_el_referendum :
    cumpleFamilia .accionPopular {} soloLosDeLaAccionPopular ∧
      ¬ cumpleFamilia .sufragio {} soloLosDeLaAccionPopular := by
  decide

/-- Un extranjero residente está sujeto al ordenamiento y es administrado —art. 9.1, 41 y 105— y no
es ciudadano para el art. 23.1, que reserva el derecho a los españoles ([CE 9.1], [CE 23.1],
[CE 41], [CE 105]). -/
theorem un_extranjero_esta_sujeto_y_no_es_ciudadano_del_23 :
    cumpleFamilia .ordenamiento {} todosLosSujetos ∧
      ¬ cumpleFamilia .sufragio {} todosLosSujetos := by
  decide

/-- Las tres familias son incompatibles de dos en dos: no hay ninguna extensión que sirva a dos de
ellas a la vez ([CE 9.1], [CE 23.1], [CE 92.1], [CE 105], [CE 125]). -/
theorem las_tres_familias_son_incompatibles (c : Criterios) :
    cuentaDosFamilias .sufragio .accionPopular c = 0 ∧
      cuentaDosFamilias .sufragio .ordenamiento c = 0 ∧
        cuentaDosFamilias .accionPopular .ordenamiento c = 0 := by
  cases c with
  | mk may ue => cases may <;> cases ue <;> decide

/-- La rúbrica de la Sección 2.ª del Capítulo segundo, «De los derechos y deberes de los ciudadanos»,
no cabe con el resto del texto si se lee como identificación de sus titulares: el art. 31.1 dice
«Todos contribuirán», y el art. 23.1 deja fuera a los extranjeros ([CE 23.1], [CE 31.1], [CE 30.4]). -/
theorem la_rubrica_de_la_seccion_segunda_no_cabe :
    (extensionesQue (fun e => decide (cumpleTexto {} e ∧ cumpleATodos e))).length = 0 := by
  decide

/-- Ninguna extensión compatible con el texto hace ciudadanos a todos los tipos: el art. 23.1, con el
13.2, deja fuera a los cinco no españoles, de modo que ni la rúbrica de la Sección 2.ª ni el art. 53.2
leídos como identificación de su clase caben en el texto ([CE 13.2], [CE 23.1], [CE 31.1],
[CE 53.2]). -/
theorem ninguna_extension_del_texto_hace_ciudadanos_a_todos :
    ∀ e ∈ extensiones, cumpleTexto {} e → ¬ cumpleATodos e := by
  decide

/-! ## La equiparación del catálogo del Capítulo segundo -/

/-- La equiparación de `Titular.espanoles` sirve para el art. 23.1 y para el 30.1, que dicen
«españoles», pero no para la acción popular del art. 125: la sociedad que la ejerce no está en el
catálogo ([CE 23.1], [CE 125]). -/
theorem el_catalogo_no_sirve_para_la_accion_popular :
    ¬ cumpleFamilia .accionPopular {} comoElCatalogo := by
  decide

/-- Y tampoco sirve para el ordenamiento del art. 9.1: el extranjero residente está sujeto a la
Constitución y el catálogo lo deja fuera de «los ciudadanos» ([CE 9.1]). -/
theorem el_catalogo_no_sirve_para_el_ordenamiento :
    ¬ cumpleFamilia .ordenamiento {} comoElCatalogo := by
  decide

/-- [CE 13.2] [CE 23.1] La equiparación del catálogo del Capítulo segundo (`Titular.espanoles`, que
junta «los españoles» y «los ciudadanos») da la misma respuesta que el art. 13.2: todo derecho que el
catálogo titula así no alcanza a los extranjeros. Es la lectura del texto, comprobada contra el
catálogo real y no contra una copia. -/
theorem el_catalogo_excluye_a_los_extranjeros
    (d : LeyEspanola.CE.TituloI.Capitulo2.Derecho) (h : d.titular = .espanoles) :
    d.alcanzaExtranjeros = some false := by
  simp [LeyEspanola.CE.TituloI.Capitulo2.Derecho.alcanzaExtranjeros, h]

/-- El catálogo deja fuera a la sociedad que el art. 125 admite: `Titular.espanoles` no tiene un
tercer término para las personas jurídicas ([CE 125]). -/
theorem el_catalogo_no_tiene_personas_juridicas : comoElCatalogo .sociedadEspanola = false := by
  decide

/-!
## Propuestas para el núcleo

`Cumple` —una restricción como lista de pares (tipo de persona, valor exigido)— y `Extension` son el
vocabulario que comparten los usos, las fuentes y las familias. Si otro título necesita preguntar
quién es ciudadano para un precepto suyo, lo reutilizable es eso y `Persona`; `exigeTexto` y los
`Criterios` son propios de este concepto y no deberían subir.
-/

end LeyEspanola.CE.Conceptos.Ciudadano
