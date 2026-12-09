import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.Fuentes
import LeyEspanola.CE.Estructura
import LeyEspanola.CE.TituloX

/-!
# Título I. Capítulo segundo. Derechos y libertades (arts. 14-38)

Los derechos no se formalizan como «se cumple la justicia». Se formaliza su estructura —qué derecho,
de quién, dónde está y si es derecho o deber— y las reglas que el capítulo fija con datos: cuántas
horas puede durar una detención, qué títulos permiten entrar en un domicilio o intervenir un teléfono,
cuándo cabe prohibir una manifestación o secuestrar una publicación, cuándo una asociación es ilegal y
quién puede disolverla, cuándo la expropiación es conforme, o qué apartados del art. 22 rigen para las
fundaciones.

Se formaliza:
* el catálogo de los derechos y deberes del capítulo con su titular, su clase y su ubicación, y la
  regla del art. 14 sobre los motivos de discriminación ([CE 14]);
* la abolición de la pena de muerte con su única excepción tal como la escribe el texto y su
  abolición por ley, y la prohibición absoluta de la tortura ([CE 15]);
* los límites de la libertad ideológica, religiosa y de culto, la prohibición de obligar a declarar
  sobre creencias, la prohibición de confesiones estatales y el mandato de cooperación con las
  confesiones ([CE 16.1], [CE 16.2], [CE 16.3]);
* la privación de libertad, los dos límites de la detención preventiva —el tiempo estrictamente
  necesario para las averiguaciones y, en todo caso, setenta y dos horas— con la prórroga por
  terrorismo y sus tres condiciones y la suspensión del apartado en los estados de excepción y de
  sitio, que la lleva a diez días, la información y las garantías del detenido, con la renuncia al
  abogado que la ley permite, y el plazo de la prisión provisional ([CE 17.1], [CE 17.2], [CE 17.3],
  [CE 17.4]);
* los tres títulos que permiten entrar y registrar un domicilio, con la orden de la Autoridad
  gubernativa que sólo cabe con el apartado suspendido, el juez como único título para intervenir
  comunicaciones —más la orden urgente del Ministro del Interior por terrorismo, con comunicación al
  juez y confirmación judicial en plazo— y la reserva del honor y la intimidad ([CE 18.1], [CE 18.2],
  [CE 18.3]);
* la libertad de residencia y circulación y la prohibición de limitar la entrada y la salida por
  motivos políticos o ideológicos ([CE 19]);
* las libertades del art. 20: prohibición de censura previa, límites abiertos a cualquier bien
  constitucionalmente protegido —no a la mera conveniencia política— y secuestro por resolución
  judicial salvo que el Congreso haya autorizado la suspensión del apartado en estado de excepción
  o de sitio ([CE 20.1], [CE 20.2], [CE 20.4], [CE 20.5], [CE 55.1]);
* reunión pacífica y sin armas y sin autorización previa; la comunicación previa que el apartado 2
  exige a las reuniones en lugares de tránsito público y a las manifestaciones, y los requisitos
  para prohibirlas ([CE 21.1], [CE 21.2]);
* ilegalidad y prohibición de asociaciones, la inscripción obligatoria a los solos efectos de
  publicidad y disolución sólo judicial motivada ([CE 22.1], [CE 22.2], [CE 22.3], [CE 22.4],
  [CE 22.5]);
* elecciones libres, periódicas y por sufragio universal y acceso en igualdad a cargos públicos
  ([CE 23.1], [CE 23.2]);
* tutela judicial efectiva, las garantías del proceso —las comunes a todo proceso, las dos propias del
  penal y las del sancionador— y la exención de declarar ([CE 24.1], [CE 24.2]);
* legalidad sancionadora con su dimensión temporal, orientación de penas y medidas de seguridad,
  los derechos que el condenado conserva en todo caso y prohibición de sanciones administrativas
  civiles con privación de libertad ([CE 25.1], [CE 25.2], [CE 25.3]);
* prohibición de Tribunales de Honor en la Administración civil y en las organizaciones profesionales
  ([CE 26]);
* enseñanza básica obligatoria y gratuita en los centros sostenidos con fondos públicos, fines de la
  educación, libertad de creación de centros, intervención de la comunidad educativa en el control y
  gestión y autonomía universitaria ([CE 27.1], [CE 27.2], [CE 27.3], [CE 27.4], [CE 27.6],
  [CE 27.7], [CE 27.10]);
* libertad sindical —su contenido, el límite para los cuerpos armados, la regulación de las
  peculiaridades de los funcionarios y la prohibición de afiliación obligatoria— y garantías de los
  servicios esenciales en la huelga ([CE 28.1], [CE 28.2]);
* petición por escrito, individual o colectiva, y la restricción de las Fuerzas Armadas ([CE 29.1],
  [CE 29.2]);
* defensa de España, servicio militar y deberes en la emergencia ([CE 30.1], [CE 30.2], [CE 30.4]);
* sistema tributario justo, gasto público y reserva de ley para prestaciones públicas ([CE 31.1],
  [CE 31.2], [CE 31.3]);
* igualdad jurídica de los cónyuges y las cinco materias del matrimonio que el apartado 2 remite a la
  ley del Estado ([CE 32.1], [CE 32.2]);
* propiedad, función social y requisitos de la privación de bienes ([CE 33.1], [CE 33.2], [CE 33.3]);
* fundaciones y remisión a los apartados 2 y 4 del art. 22 ([CE 34.1], [CE 34.2]);
* remuneración suficiente para el trabajador y su familia, no discriminatoria, y estatuto de los
  trabajadores ([CE 35.1], [CE 35.2]);
* estructura democrática de los Colegios Profesionales ([CE 36]);
* negociación colectiva con convenios vinculantes y conflicto colectivo ([CE 37.1], [CE 37.2]);
* libertad de empresa ([CE 38]);
* las materias que los arts. 17.4, 18.4 y 27.9 reservan a la ley y la regulación legal de los medios de comunicación públicos del art. 20.3 (`MateriaReservada`, `RegulacionDeMedioPublico`).

No formalizado:
- [CE 27.5] no formalizado: manda a los poderes públicos garantizar la educación mediante programación general, participación de los sectores afectados y creación de centros; es un mandato organizativo sin dato.
- [CE 27.8] no formalizado: manda inspeccionar y homologar el sistema educativo, sin fijar regla comprobable.
- [CE 30.3] no formalizado: es una habilitación facultativa («podrá establecerse») sin sujeto, forma ni consecuencia; no impone ni prohíbe nada, y la duda de si es la prestación social sustitutoria queda anotada en el docstring.

Simplificaciones:
* El contenido prestacional de los derechos (cuantía de las pensiones, número de centros, salario
  mínimo) no se modela: el catálogo registra el derecho, su titular y su ubicación, y las reglas
  modeladas son las que el texto fija como condición.
  Caso: la cuantía de una pensión mínima no es una regla constitucional comprobable; la fija cada ley,
  y el modelo solo comprueba que la fije una ley.
  Fuente: Sinopsis del art. 41 (https://constitucion.congreso.es/detalle-articulo?numero=41), que
  califica las prestaciones de estricta configuración legal y cita la STC 65/1987.
* El derecho de asilo, los términos de la ley de huelga y el plazo máximo de la prisión provisional
  dependen de leyes de desarrollo: se dejan como parámetros o campos, y el modelo comprueba sólo lo
  que la Constitución fija.
  Caso: un plazo de prisión provisional de dos años o de cuatro: la Constitución solo exige que lo
  fije una ley (art. 17.4), y lo mismo la regulación de los servicios esenciales en la huelga
  (art. 28.2) y los términos del asilo (art. 13.4).
  Fuente: texto de la Constitución, arts. 13.4, 17.4 y 28.2; Sinopsis del art. 13
  (https://constitucion.congreso.es/detalle-articulo?numero=13), que trata el asilo como derecho de
  configuración legal (STC 53/2002).
* «Tutela efectiva» e «indefensión» se reducen a dos condiciones booleanas de un supuesto; el
  capítulo no las define. Lo mismo pasa con «plena igualdad jurídica» en el matrimonio (art. 32.1),
  que se registra como dato booleano.
  Caso: un procedimiento en el que no se notifica a una parte frente a otro en el que se notifica
  bien: el primero cae en indefensión y el segundo no.
  Fuente: Sinopsis del art. 24 (https://constitucion.congreso.es/detalle-articulo?numero=24), que
  describe la indefensión como cláusula de cierre con carácter sustantivo y exige causación judicial
  (STC 40/2002), y Sinopsis del art. 32
  (https://constitucion.congreso.es/detalle-articulo?numero=32), que habla de igualdad jurídica entre
  los cónyuges (Código Civil, art. 66).
* Los derechos de los arts. 18.1, 30.1, 33.1 y 38 se formalizan en el catálogo, y no con reglas
  propias, porque el texto enuncia el derecho sin fijar condiciones sobre datos. El art. 23.1 sí
  tiene regla propia (`EleccionDeRepresentantes`), además de su entrada en el catálogo.
  Caso: el art. 18.1 reconoce el derecho al honor, pero sin una regla sobre qué es una intromisión no
  hay dato finito que lo decida. No cambia ningún resultado jurídico: lo que el modelo comprueba de
  estos derechos es su titular y su clase, y eso lo fija el catálogo.
  Fuente: Sinopsis del art. 18 (https://constitucion.congreso.es/detalle-articulo?numero=18): el
  honor y la intimidad «se reconocen como derechos autónomos» y su protección civil y penal corre por
  LO 1/1982 y el Código Penal, no por una regla del apartado 1; Sinopsis del art. 33
  (https://constitucion.congreso.es/detalle-articulo?numero=33): la delimitación del contenido de la
  propiedad «ha de ser operada primariamente por el legislador»; Sinopsis del art. 38
  (https://constitucion.congreso.es/detalle-articulo?numero=38): la libertad de empresa se limita por
  «la reserva de ley» y el «contenido esencial»; Sinopsis del art. 30
  (https://constitucion.congreso.es/detalle-articulo?numero=30): derecho/deber de defender España, cuyo
  alcance no queda «en todos sus extremos, a disposición del legislador» pero sin condición sobre datos.
* `PrivacionDeBienes.indemnizacion` comprueba que se abone una indemnización, no que su cuantía
  guarde proporción con el valor del bien privado: el modelo no lleva precios ni valores, así que no
  puede medir el «proporcional equilibrio» que el Tribunal exige entre uno y otra, y una
  indemnización simbólica pasa el filtro.
  Caso: un euro de indemnización por una finca de gran valor no se detecta como incumplimiento del
  art. 33.3, aunque un jurista lo tendría por contrario al precepto.
  Fuente: Sinopsis del art. 33 (https://constitucion.congreso.es/detalle-articulo?numero=33), que
  recoge que la indemnización «debe corresponder con el valor económico del bien o derecho
  expropiado, siendo por ello preciso que entre este y la cuantía de la indemnización exista un
  proporcional equilibrio», y lo atribuye a la STC 166/1986, FJ 13.

Interpretaciones:
* «Todos» y «toda persona» se leen como titularidad de españoles y extranjeros; el régimen de
  ejercicio de los extranjeros es el del art. 13.1 (`TituloI.Capitulo1`), que este módulo no duplica.
  Caso: un extranjero en situación irregular puede convocar una manifestación, pero no votar en unas
  generales.
  Fuente: Sinopsis del art. 14 (https://constitucion.congreso.es/detalle-articulo?numero=14), que
  cita la STC 107/1984 y distingue los derechos que alcanzan a los extranjeros del sufragio del
  art. 23.
* El art. 14 dice «los españoles son iguales ante la ley», pero la igualdad no se reserva a los
  españoles: la STC 107/1984, FJ 2, leída con el art. 13.1, la extiende a los extranjeros, y el
  catálogo la recoge con `igualdad` y su `titular := .todos`.
  Caso: una norma que trata peor a un residente extranjero en un derecho que la ley le reconoce
  vulnera el art. 14 aunque no sea español.
  Fuente: Sinopsis del art. 14 (https://constitucion.congreso.es/detalle-articulo?numero=14), que
  cita la STC 107/1984.
* El art. 14 prohíbe la «discriminación» por los motivos que enumera y cierra con «cualquier otra
  condición o circunstancia personal o social»: el modelo los trata como categorías sospechosas
  (`Motivo.esCategoriaSospechosa`), sujetas al escrutinio reforzado, y la lista no es cerrada. No ser
  categoría sospechosa no deja el trato fuera del art. 14: toda diferencia de trato ha de poseer
  justificación objetiva y razonable, `TratoDistinto.justificacionObjetiva`, la pida un motivo enumerado
  o un criterio técnico. Lo que la categoría sospechosa añade es el paso siguiente, la proporcionalidad
  (`TratoDistinto.medidaProporcionada`).
  Caso: la composición equilibrada por sexos de las listas electorales (40 %) se apoya en el sexo y no
  es contraria al art. 14: es una medida justificada y proporcionada a un fin legítimo. Y exigir un
  título para una plaza no es discriminar si consta por qué ese título es necesario; sin justificación
  alguna, tampoco pasa el art. 14.
  Fuente: STC 12/2008, de 29 de enero, FJ 5 (https://www.boe.es/buscar/doc.php?id=BOE-T-2008-3852),
  que avala el art. 44 bis LOREG frente al art. 14; STC 200/2001, de 4 de octubre, FJ 4
  (https://www.boe.es/buscar/doc.php?id=BOE-T-2001-20621), que hace de la justificación objetiva y
  razonable la condición de toda diferencia de trato y no solo de la que se apoya en un motivo
  sospechoso; Sinopsis del art. 14
  (https://constitucion.congreso.es/detalle-articulo?numero=14), que califica los motivos de
  categorías sospechosas y recoge el test de justificación objetiva y razonable (SSTC 63/2011 y
  79/2020).
* Del art. 16.1 no basta leer que el orden público que acota la libertad es el «protegido por la ley»:
  la limitación misma ha de estar prevista en una ley. El apartado 1 no lo dice, pero el art. 53.1
  reserva a la ley la regulación del ejercicio de los derechos de la Sección 1.ª, y la restricción
  propiamente dicha —el supuesto de hecho y su consecuencia limitativa— entra en esa reserva. El
  modelo exige las dos cosas: `ordenPublicoProtegidoPorLaLey` y `previstaEnLey`.
  Caso: una orden ministerial prohíbe cierto culto en la vía pública por orden público sin que
  ninguna ley lo prevea: el modelo no la admite, porque la limitación no está en una ley.
  Fuente: texto del art. 53.1 y Sinopsis del art. 53
  (https://constitucion.congreso.es/detalle-articulo?numero=53), que extiende la reserva a la
  restricción propiamente dicha y cita la STC 136/2024; la Sinopsis del art. 16
  (https://constitucion.congreso.es/detalle-articulo?numero=16) no resuelve el punto y exige
  interpretar restrictivamente las limitaciones (STC 20/1990).
* El art. 20.4 no enumera los límites en lista cerrada: la Sinopsis los describe como enumeración
  abierta, por su indeterminación y por el desarrollo del legislador, y el Tribunal Constitucional
  examina las colisiones con otros bienes constitucionalmente protegidos. El modelo recoge la lista
  del precepto y añade `MotivoDeLimite.otroBienConstitucional`, que admite límite, frente a la mera
  conveniencia, que no lo admite.
  Caso: una publicación que incita al odio contra un colectivo no lesiona el honor de un individuo ni
  la intimidad ni la protección de la infancia, pero está limitada por el interés general; con la
  lista cerrada anterior quedaba amparada.
  Fuente: Sinopsis del art. 20 (https://constitucion.congreso.es/detalle-articulo?numero=20), que
  habla de enumeración abierta y cita la STC 35/2020 (discurso de odio) y la STC 159/1986 (derechos
  de otros).
* El art. 21.2 exige comunicación previa a las reuniones en lugares de tránsito público y a las
  manifestaciones, y la comunicación no es una autorización: sin las dos razones del apartado la
  autoridad no puede prohibir. Si la falta de comunicación impide además la prohibición es una
  bifurcación que el texto no resuelve y se registra en `Criterios`.
  Caso: una manifestación no comunicada con razones fundadas de alteración del orden público y peligro
  para personas o bienes: con la lectura adoptada (la falta de comunicación no es presupuesto de la
  prohibición) puede prohibirse; con la alternativa (`true`), no.
  Fuente: LO 9/1983, artículo décimo (fuentes/es/BOE-A-1983-19946.md): la autoridad «podrá prohibir la
  reunión o manifestación» cuando concurran esas dos razones, sin exigir la comunicación previa;
  Sinopsis del art. 21 (https://constitucion.congreso.es/detalle-articulo?numero=21), que describe la
  comunicación como mera declaración de conocimiento, no como autorización.
* El art. 24.2, párrafo segundo, se modela como lo que es: una remisión a la ley. La Constitución no
  establece un deber general de declarar ni una exención automática por parentesco o secreto
  profesional, y el modelo tampoco. El deber de colaborar con los jueces y tribunales tampoco está en
  el apartado: lo impone el art. 118 ([CE 118]). La exención la fija la ley procesal penal: LECrim,
  art. 416, que dispensa de declarar a los parientes que enumera y al abogado del procesado respecto
  de los hechos que este le hubiera confiado en su calidad de defensor, y que no alcanza a cualquier
  parentesco ni a cualquier secreto.
  Caso: un abogado citado como testigo sobre los secretos de su cliente: la Constitución solo manda
  que haya una ley que regule la excepción y el contenido lo da esa ley (LECrim, art. 416.2, que
  limita la dispensa al abogado del procesado y a lo que le confió como defensor).
  Fuente: Sinopsis del art. 24 (https://constitucion.congreso.es/detalle-articulo?numero=24), que lo
  describe como simple habilitación al legislador y exclusión específica del deber de colaborar con
  la justicia; art. 118 CE (fuentes/es/BOE-A-1978-31229.md), que impone esa colaboración; Ley de
  Enjuiciamiento Criminal, art. 416 (https://www.boe.es/buscar/act.php?id=BOE-A-1882-6036).
* El art. 25.3 prohíbe a la Administración civil las sanciones que impliquen privación de libertad
  «directa o subsidiariamente». El «subsidiariamente» alcanza al arresto sustitutorio por impago de
  multa, que es lo que se modela; el campo de `Criterios` se conserva para comprobar la lectura
  contraria. La Administración militar queda fuera por el propio texto («Administración civil»); sus
  sanciones con privación de libertad no las prohíbe el apartado.
  Caso: una multa administrativa de tráfico impagada que la Administración convierte en cinco días de
  arresto: prohibida con la lectura adoptada; con la otra solo se prohíbe el arresto impuesto
  directamente.
  Fuente: Sinopsis del art. 25 (https://constitucion.congreso.es/detalle-articulo?numero=25), que
  recoge la prohibición de sanciones que directa o subsidiariamente impliquen privación de libertad y
  no menciona el arresto sustitutorio; STC 21/1981, de 15 de junio, FJ 8, que deriva «a sensu
  contrario» del 25.3 la posibilidad de que la Administración militar imponga sanciones con privación
  de libertad, y STC 31/1985, de 5 de marzo (BOE-T-1985-4956), sobre el arresto disciplinario.
* La enumeración del art. 24.2 se toma como mínimo y no se exige por igual a todo proceso: el modelo
  distingue tres clases (`TipoProceso`). Todo proceso —penal, administrativo sancionador o no
  sancionador— ha de reunir las garantías comunes: defensa y asistencia de letrado, proceso sin
  dilaciones indebidas, con todas las garantías y con medios de prueba pertinentes. El sancionador
  añade las suyas: información de la acusación, no declarar contra sí mismo, no confesarse culpable y
  presunción de inocencia. Y el juez ordinario predeterminado por la ley y el proceso público son
  garantías del proceso penal, no del expediente administrativo, que no se sustancia ante un juez ni se
  celebra en audiencia pública. Se modela con `TipoProceso`, `garantiasComunes`,
  `garantiasDelProcesoPenal`, `garantiasSancionadoras` y `garantiasExigibles`.
  Caso: un expediente administrativo sancionador que no observe la presunción de inocencia no reúne
  las garantías del apartado; uno que la observe las reúne aunque no haya juez ni publicidad, porque
  ninguna de las dos es garantía de ese proceso; y un pleito civil que no observe la presunción de
  inocencia no las incumple por eso. Con la lectura anterior, las tres cosas salían iguales.
  Fuente: SSTC 22/1990, de 15 de febrero, FJ 4 (https://www.boe.es/buscar/doc.php?id=BOE-T-1990-5419);
  76/1990, de 26 de abril, FJ 8.a (https://www.boe.es/buscar/doc.php?id=BOE-T-1990-12127); 2/1987, de
  14 de enero, FJ 6; y 2/2003, de 16 de enero, FJ 9 (https://www.boe.es/buscar/doc.php?id=BOE-T-2003-3383),
  que no trasladan al procedimiento administrativo sancionador la exigencia de juez ordinario ni la de
  publicidad; STC 13/1981, de 22 de abril (ECLI:ES:TC:1981:13), que exige el derecho de defensa del
  art. 24 en cada fase de un expediente civil de jurisdicción voluntaria; STC 225/1988, de 28 de
  noviembre (BOE-T-1988-29173), que aplica al juicio de faltas las garantías del art. 24.2,
  «especialmente la de ser informado de la acusación»; STC 110/1984, de 26 de noviembre
  (BOE-T-1984-27951), que aplica la presunción de inocencia al procedimiento sancionador tributario y
  pone la carga de la prueba en la Inspección; STC 197/1995, de 21 de diciembre (BOE-T-1996-1494),
  que aplica el derecho a no declarar contra sí mismo al derecho administrativo sancionador; Sinopsis
  del art. 24 (https://constitucion.congreso.es/detalle-articulo?numero=24), que describe la cláusula
  residual de «todas las garantías», por la que el Tribunal ha integrado la imparcialidad.
* El art. 26 prohíbe los Tribunales de Honor sólo en la Administración civil y en las organizaciones
  profesionales; el texto calla sobre el ámbito militar, sobre el que decide la ley que lo desarrolla:
  la LO 5/2005, de la Defensa Nacional, art. 21.2, prohíbe expresamente los Tribunales de Honor en el
  ámbito militar. El modelo recoge las dos capas por separado, sin atribuir al art. 26 lo que dice la
  ley.
  Caso: un tribunal de honor militar que separa a un oficial: el texto constitucional literal no lo
  prohíbe, pero la LO 5/2005 sí.
  Fuente: Sinopsis del art. 26 (https://constitucion.congreso.es/detalle-articulo?numero=26), que
  describe cómo el debate constituyente dejó abierta la persistencia de los tribunales de honor
  militares, y LO 5/2005, art. 21.2 (fuentes/es/BOE-A-2005-18933.md).
* El art. 32.1 atribuye el derecho al hombre y a la mujer y no exige que el matrimonio se celebre
  entre personas de distinto sexo; el modelo no lo restringe y sólo modela la igualdad jurídica plena.
  Caso: dos hombres se casan: el modelo no lo rechaza por el art. 32.
  Fuente: Sinopsis del art. 32 (https://constitucion.congreso.es/detalle-articulo?numero=32), que
  explica que la mención del hombre y la mujer es una garantía contra la discriminación de la esposa y
  que la STC 198/2012 avaló la constitucionalidad del matrimonio entre personas del mismo sexo.
* El art. 32.1 comprende tanto el derecho a contraer matrimonio como la libertad de no contraerlo, y el
  modelo no las distingue: `matrimonio` registra el derecho con su titular y no lleva dato de si se
  contrae. La ley puede además atribuir consecuencias distintas al matrimonio y a la convivencia
  extramatrimonial sin vulnerar el apartado.
  Caso: dos personas que conviven sin casarse no ejercen el derecho del art. 32.1 y la ley puede
  negarles los efectos del matrimonio —la pensión de viudedad, por ejemplo— sin discriminación.
  Fuente: STC 198/2012, FJ 11, recogida por la Sinopsis del art. 32
  (https://constitucion.congreso.es/detalle-articulo?numero=32): «el derecho a contraer matrimonio, o a
  no contraerlo, se limita a asegurar la capacidad de elección pero no a asegurar los mismos efectos».
* El art. 33.2 «de acuerdo con las leyes» se modela como exigencia de ley para delimitar el contenido
  por la función social. La reserva se relativiza en la propiedad, de modo que un reglamento puede
  colaborar con la ley, pero no sustituirla.
  Caso: un reglamento que, sin ley, limita el uso de una finca por «función social» no vale; si la ley
  fija el marco y el reglamento lo completa, sí.
  Fuente: Sinopsis del art. 33 (https://constitucion.congreso.es/detalle-articulo?numero=33), que
  cita la STC 37/1987 contra toda operación de deslegalización de la materia.
* El art. 33.3 no exige el pago previo. El apartado pide causa justificada, indemnización y
  conformidad con las leyes, pero no fija el orden entre privar e indemnizar, y el Tribunal
  Constitucional ha declarado expresamente que no reclama el pago anticipado. El modelo no tiene
  dato temporal en `PrivacionDeBienes`, así que no distingue una expropiación que paga antes de
  ocupar de la que paga después.
  Caso: una expropiación urgente que ocupa el bien y abona después el precio no incumple el art. 33.3
  por ese solo orden; una privación sin indemnización, aunque se pagara antes, sí.
  Fuente: STC 166/1986, de 19 de diciembre, FJ 13
  (https://www.boe.es/buscar/doc.php?id=BOE-T-1987-161): «el art. 33.3 de la Constitución no exige el
  previo pago de la indemnización»; Sinopsis del art. 33
  (https://constitucion.congreso.es/detalle-articulo?numero=33), que glosa esa doctrina.

Duda: el [CE 30.3] habilita a «establecer un servicio civil para el cumplimiento de fines de interés
general», pero no dice si ese servicio es la prestación social sustitutoria del apartado 2 —la que se
impone a quien objeta al servicio militar— o una figura distinta, ni si puede imponerse con carácter
obligatorio. El modelo no resuelve la duda: deja el apartado como no formalizado y sitúa la prestación
social sustitutoria en el apartado 2, que es donde el texto la nombra.
Caso: un servicio civil de nueve meses que se ofrece a quien objeta al servicio militar es la prestación
social sustitutoria del art. 30.2 y su régimen es el de la objeción de conciencia; un servicio civil
voluntario de cooperación al desarrollo solo se ampararía en el art. 30.3.
Fuente: CE 30.2 y 30.3; Sinopsis del art. 30 (https://constitucion.congreso.es/detalle-articulo?numero=30),
que sitúa la prestación social sustitutoria junto a la objeción de conciencia del apartado 2 y los
servicios civiles de interés general en el apartado 3; Ley 22/1998, de 6 de julio, reguladora de la
objeción de conciencia y de la prestación social sustitutoria.

Fricción: el [CE 29.1] reconoce el derecho de petición ante los poderes públicos y el [CE 77.1] regula
las peticiones que se dirigen a las Cámaras, que este módulo no formaliza porque viven en
`LeyEspanola/CE/TituloIII/Camaras.lean`. Son dos preceptos con el mismo nombre y distinto régimen: la
petición del art. 29 la ejerce toda persona natural o jurídica ante cualquier autoridad, mientras que la
del art. 77 la recibe el Congreso o el Senado por escrito y puede ser remitida al Gobierno. Una petición
colectiva de los ciudadanos a las Cortes cumple las dos cosas a la vez, de modo que el modelo no puede
decidirla solo con `Peticion`.
Caso: una petición colectiva por escrito dirigida al Congreso: `Peticion.conforme` la da por buena para
el art. 29.1 y, sin embargo, su tramitación —admisión, remisión al Gobierno y explicación— es la del
art. 77, formalizada en otro módulo.
Fuente: CE 29.1 y 77.1; Sinopsis del art. 29
(https://constitucion.congreso.es/detalle-articulo?numero=29), que remite las peticiones ante las Cortes
Generales al comentario del art. 77; `LeyEspanola/CE/TituloIII/Camaras.lean` (`Peticion` del art. 77).
-/

namespace LeyEspanola.CE.TituloI.Capitulo2

open LeyEspanola

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 14: ¿admite justificación objetiva y razonable un trato apoyado en un motivo enumerado?
  `true` = sí, con el test de fin legítimo, congruencia y proporcionalidad (doctrina asentada del
  Tribunal Constitucional, adoptada por defecto); `false` = la lectura estricta, en la que el trato por
  una categoría sospechosa está prohibido por el solo motivo aunque se justifique, que se conserva para
  poder comprobar esa lectura.
  No es una bifurcación abierta: el art. 14 no dice si los motivos enumerados admiten justificación,
  pero la STC 12/2008 ya la admitió, y lo que zanja la doctrina del Tribunal se modela, no se deja a
  elección (regla 3).
  Caso: la composición equilibrada por sexos del art. 44 bis LOREG se apoya en el sexo: con `true` es
  conforme y con `false` sería contraria al art. 14, que es lo que la STC 12/2008 descartó.
  Fuente: STC 12/2008, de 29 de enero, FJ 5 (https://www.boe.es/buscar/doc.php?id=BOE-T-2008-3852):
  la composición equilibrada de las listas no es contraria al art. 14; Sinopsis del art. 14
  (https://constitucion.congreso.es/detalle-articulo?numero=14), con las SSTC 63/2011 y 79/2020. -/
  motivoEnumeradoAdmiteJustificacion : Bool := true
  /-- Art. 21.2: ¿la comunicación previa es presupuesto de la prohibición? `false` = no lo es: la falta
  de comunicación no impide prohibir si concurren las dos razones del apartado (lectura adoptada por
  defecto); `true` = sin la comunicación que el apartado exige la autoridad no puede prohibir aunque
  concurran las dos razones, que es la lectura alternativa y se conserva para poder comprobarla.
  Caso: una manifestación no comunicada con razones fundadas de alteración del orden público y peligro
  para personas o bienes: con `false`, adoptada por defecto, puede prohibirse; con `true`, no.
  Fuente: CE 21.2 («sólo podrá prohibirlas cuando existan razones fundadas de alteración del orden
  público, con peligro para personas o bienes»), que no hace de la comunicación previa un presupuesto
  de la prohibición; LO 9/1983, arts. 5 y 10 (fuentes/es/BOE-A-1983-19946.md): el art. 10 permite a la
  autoridad gubernativa «prohibir la reunión o manifestación o, en su caso, proponer la modificación de
  la fecha, lugar, duración o itinerario» con esas dos razones, sin contar la falta de comunicación
  entre los supuestos, y el art. 5 manda suspender y disolver «cuando se produzcan alteraciones del
  orden público, con peligro para personas o bienes», tampoco a partir de la falta de comunicación;
  Sinopsis del art. 21 (https://constitucion.congreso.es/detalle-articulo?numero=21), que describe la
  comunicación como declaración de conocimiento y no la enumera entre las causas de prohibición ni de
  disolución. -/
  comunicacionPreviaEsPresupuestoDeLaProhibicion : Bool := false
  /-- Art. 25.3: ¿la privación de libertad «subsidiaria» comprende el arresto sustitutorio por impago
  de multa? `true` = sí, también está prohibida (lectura adoptada por defecto); `false` = sólo la que
  la sanción acuerda directamente.
  No es una bifurcación abierta: el arresto por impago se sigue del propio «subsidiariamente» del
  apartado, así que se modela y el campo se conserva para poder comprobar la lectura contraria. Otra
  cosa es el arresto sustitutorio penal del art. 91 del Código Penal, que no impone la Administración
  civil: la STC 19/1988 (BOE-T-1988-5133) desestimó la cuestión que lo impugnaba y el 25.3 no estaba
  en causa.
  Caso: una multa de tráfico impagada que la Administración convierte en cinco días de arresto: con
  `true` está prohibida y con `false` solo se prohíbe el arresto acordado directamente en la sanción.
  Fuente: Sinopsis del art. 25 (https://constitucion.congreso.es/detalle-articulo?numero=25), que
  recoge la prohibición de las sanciones que directa o subsidiariamente impliquen privación de
  libertad; STC 19/1988, de 16 de febrero
  (https://www.boe.es/buscar/doc.php?id=BOE-T-1988-5133), sobre el arresto sustitutorio penal por
  impago de multa, que no es una sanción de la Administración civil. -/
  arrestoSustitutorioProhibido : Bool := true
  deriving Repr, DecidableEq

/-! ## Catálogo de derechos y deberes -/

/-- Clase de posición jurídica que el capítulo reconoce. -/
inductive Clase where
  /-- Un derecho. -/
  | derecho
  /-- Un deber. -/
  | deber
  /-- Un derecho y un deber a la vez (arts. 30.1 y 35.1). -/
  | derechoYDeber
  deriving Repr, DecidableEq

/-- Titular de la posición jurídica, tal como lo nombra el precepto. -/
inductive Titular where
  /-- «Todos», «toda persona», «nadie». -/
  | todos
  /-- «Los españoles», «los ciudadanos». -/
  | espanoles
  /-- «Los trabajadores». -/
  | trabajadores
  /-- «Los trabajadores y empresarios» (art. 37.2). -/
  | trabajadoresYEmpresarios
  /-- «Los padres» (art. 27.3). -/
  | padres
  /-- «Las personas físicas y jurídicas» (art. 27.6); «toda persona natural o jurídica, prescindiendo de
  su nacionalidad» (art. 1.1 de la LO 4/2001, para el derecho de petición del art. 29). -/
  | personasFisicasYJuridicas
  /-- «Las Universidades» (art. 27.10). -/
  | universidades
  /-- «El hombre y la mujer» (art. 32.1). -/
  | hombreYMujer
  deriving Repr, DecidableEq

/-- Una entrada del catálogo: qué derecho o deber, dónde está y de quién es. -/
structure Derecho where
  nombre : String
  articulo : Articulo
  apartado : Option Nat := none
  clase : Clase
  titular : Titular
  deriving Repr, DecidableEq

/-- ¿Está el derecho en la Sección 1.ª del Capítulo segundo (arts. 15-29)? Es el bloque cuya reforma
exige el procedimiento agravado del art. 168.1, que se declara en `LeyEspanola.CE.TituloX.Protegido`. -/
def Derecho.enSeccionPrimera (d : Derecho) : Bool :=
  d.articulo.enSeccion .i 2 1

/-- ¿Alcanza el derecho a los extranjeros? `none` cuando el titular no es una persona (las
Universidades del art. 27.10). La respuesta sale del titular que el catálogo registra, y éste recoge lo
que fijan la ley de desarrollo y la doctrina del Tribunal cuando el texto dice «españoles» sin reservar el
derecho: así el art. 29 lo alcanza por el art. 1.1 de la LO 4/2001 y el art. 35 por las SSTC 107/1984 y
150/1994. -/
def Derecho.alcanzaExtranjeros (d : Derecho) : Option Bool :=
  match d.titular with
  | .universidades => none
  | .espanoles => some false
  | _ => some true

/-! ## Art. 14. Igualdad ante la ley -/

/-- [CE 14] Motivos por los que el precepto prohíbe que prevalezca discriminación. La última entrada
recoge la cláusula abierta («cualquier otra condición o circunstancia personal o social»). -/
inductive Motivo where
  | nacimiento
  | raza
  | sexo
  | religion
  | opinion
  | otraCondicion
  /-- Criterio que no atiende a ninguna condición personal o social, p. ej. un requisito técnico. -/
  | criterioObjetivo
  deriving Repr, DecidableEq

/-- [CE 14] Los motivos por los que el precepto prohíbe discriminar son categorías sospechosas: el trato
que se apoya en ellos queda sometido al escrutinio reforzado. La cláusula abierta —«cualquier otra
condición o circunstancia personal o social»— lo es también; el criterio que no atiende a ninguna
condición personal o social, no.

Interpretación: ser categoría sospechosa no prohíbe el trato distinto —lo somete a un escrutinio más
exigente—, y no serlo no lo autoriza sin más: la diferencia por un criterio objetivo ha de justificarse
igual. Por eso el modelo separa las dos cosas, el motivo (`esCategoriaSospechosa`) y la exigencia de
justificación, que `TratoDistinto.conforme` pide siempre.
Caso: exigir un título técnico para un puesto no es una categoría sospechosa, pero si no consta por qué
ese título es necesario para la plaza, la diferencia no está justificada y el art. 14 no la ampara.
Fuente: STC 200/2001, de 4 de octubre, FJ 4 (https://www.boe.es/buscar/doc.php?id=BOE-T-2001-20621):
son contrarias al art. 14 las diferencias «entre situaciones que puedan considerarse iguales, sin que se
ofrezca y posea una justificación objetiva y razonable para ello», sin limitar la exigencia a los motivos
enumerados; Sinopsis del art. 14
(https://constitucion.congreso.es/detalle-articulo?numero=14), que califica los motivos del precepto de
categorías sospechosas. -/
def Motivo.esCategoriaSospechosa : Motivo → Prop
  | .criterioObjetivo => False
  | _ => True

instance : DecidablePred Motivo.esCategoriaSospechosa := fun m => by
  cases m <;> simp only [Motivo.esCategoriaSospechosa] <;> infer_instance

example : Motivo.esCategoriaSospechosa .sexo := by decide
example : Motivo.esCategoriaSospechosa .religion := by decide
example : Motivo.esCategoriaSospechosa .otraCondicion := by decide
example : ¬ Motivo.esCategoriaSospechosa .criterioObjetivo := by decide

/-- La cláusula abierta del art. 14 («cualquier otra condición o circunstancia personal o social») no es
una fórmula de estilo: el trato que se apoya en ella es tan sospechoso como el de los motivos que el
precepto enumera ([CE 14]). -/
theorem la_clausula_abierta_es_categoria_sospechosa :
    Motivo.esCategoriaSospechosa .otraCondicion := by decide

/-- [CE 14] Un trato jurídico distinto, con el motivo en que se apoya y si concurre justificación
objetiva y razonable (fin legítimo, congruencia y proporcionalidad). -/
structure TratoDistinto where
  motivo : Motivo
  /-- ¿Concurre una justificación objetiva y razonable: fin legítimo y congruencia del trato con él? La
  exigencia no se limita a los motivos enumerados: también una diferencia por un criterio objetivo ha
  de justificarse (STC 200/2001, FJ 4). -/
  justificacionObjetiva : Bool := false
  /-- ¿Es además una medida proporcionada —necesaria y equilibrada— al fin que persigue? El trato por
  una categoría sospechosa exige el escrutinio reforzado completo, y la proporcionalidad es su último
  paso. Por defecto `true`: el supuesto no afirma una desproporción que nadie ha alegado. -/
  medidaProporcionada : Bool := true
  deriving Repr, DecidableEq

/-- [CE 14] Un trato jurídico distinto es conforme con el art. 14 si concurre justificación objetiva y
razonable y, cuando se apoya en una categoría sospechosa, si además es una medida proporcionada. No hay
discriminación por el solo motivo —el trato por razón de sexo justificado y proporcionado es conforme— y
tampoco basta con no apoyarse en un motivo de los enumerados: la diferencia por un criterio objetivo ha
de justificarse igual.

Interpretación: el trato por un motivo enumerado no es contrario al art. 14 por el mero hecho de
apoyarse en él; lo es cuando la diferencia no está justificada. Es la doctrina asentada del Tribunal
Constitucional, así que se modela y no se deja a elección; la lectura estricta —prohibición por el solo
motivo— queda disponible con `Criterios.motivoEnumeradoAdmiteJustificacion := false` para comprobarla. La
justificación se pide también cuando el motivo no es sospechoso: la STC 200/2001, FJ 4, no reduce el
juicio de igualdad a los motivos enumerados.
Caso: la composición equilibrada por sexos de las listas del art. 44 bis LOREG (40 %) es conforme: está
justificada y es proporcionada. Un trato por razón de sexo sin justificación objetiva, no; y con
justificación pero desproporcionado, tampoco. Una diferencia por titulación —criterio objetivo— sin
justificación alguna, tampoco.
Fuente: STC 12/2008, de 29 de enero, FJ 5 (https://www.boe.es/buscar/doc.php?id=BOE-T-2008-3852):
la composición equilibrada de las listas no es contraria al art. 14; STC 200/2001, de 4 de octubre, FJ 4
(BOE-T-2001-20621), que hace de la justificación objetiva y razonable la condición de toda diferencia de
trato; Sinopsis del art. 14 (https://constitucion.congreso.es/detalle-articulo?numero=14), con el test de
justificación objetiva y razonable de las SSTC 63/2011 y 79/2020. -/
def TratoDistinto.conforme (t : TratoDistinto) (c : Criterios := {}) : Prop :=
  t.justificacionObjetiva = true ∧
    (¬ t.motivo.esCategoriaSospechosa ∨
      (t.medidaProporcionada = true ∧ c.motivoEnumeradoAdmiteJustificacion = true))

instance (t : TratoDistinto) (c : Criterios) : Decidable (t.conforme c) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Un trato que no atiende a ninguna condición personal o social es conforme si se justifica. -/
example : TratoDistinto.conforme { motivo := .criterioObjetivo, justificacionObjetiva := true } := by
  decide
/-- Y sin justificación no lo es, aunque el motivo no sea una categoría sospechosa: el art. 14 no exime
al criterio objetivo de justificar la diferencia (STC 200/2001, FJ 4). -/
example : ¬ TratoDistinto.conforme { motivo := .criterioObjetivo } := by decide
/-- Un trato por razón de sexo con justificación objetiva y proporcionado es conforme: es el caso del
informe adversarial y el de la STC 12/2008. -/
example : TratoDistinto.conforme { motivo := .sexo, justificacionObjetiva := true } := by decide
/-- Sin justificación objetiva, el trato por razón de sexo no es conforme. -/
example : ¬ TratoDistinto.conforme { motivo := .sexo } := by decide
/-- Ni con justificación objetiva si la medida no es proporcionada: el escrutinio reforzado de las
categorías sospechosas no se agota en el fin legítimo. -/
example : ¬ TratoDistinto.conforme
    { motivo := .sexo, justificacionObjetiva := true, medidaProporcionada := false } := by decide
/-- Con la lectura estricta que se conserva en el criterio, el trato por razón de sexo está prohibido
por el solo motivo, aunque se justifique. -/
example : ¬ TratoDistinto.conforme { motivo := .sexo, justificacionObjetiva := true }
    { motivoEnumeradoAdmiteJustificacion := false } := by decide
/-- El motivo recogido en la cláusula abierta («cualquier otra condición o circunstancia personal o
social») no es un criterio objetivo: la lista no es cerrada y ese motivo exige justificación como
cualquier otro de los enumerados. -/
example : ¬ TratoDistinto.conforme { motivo := .otraCondicion } := by decide

/-- La justificación objetiva cambia el resultado del art. 14: el mismo trato fundado en el sexo no es
conforme sin ella y sí con ella ([CE 14]). -/
theorem la_justificacion_objetiva_cambia_el_resultado :
    ¬ TratoDistinto.conforme { motivo := .sexo } ∧
      TratoDistinto.conforme { motivo := .sexo, justificacionObjetiva := true } := by
  decide

/-- Y con la lectura estricta el criterio cambia el resultado: el mismo trato justificado es conforme
por defecto y no lo es con la prohibición por el solo motivo ([CE 14]). -/
theorem la_lectura_estricta_cambia_el_resultado :
    TratoDistinto.conforme { motivo := .sexo, justificacionObjetiva := true } ∧
      ¬ TratoDistinto.conforme { motivo := .sexo, justificacionObjetiva := true }
        { motivoEnumeradoAdmiteJustificacion := false } := by
  decide

/-- La categoría sospechosa no prohíbe el trato distinto —lo somete a justificación y a
proporcionalidad— y el criterio objetivo no lo autoriza sin justificación: son dos exigencias distintas
que el art. 14 acumula ([CE 14]). -/
theorem la_categoria_sospechosa_no_prohibe_y_el_criterio_objetivo_no_basta :
    TratoDistinto.conforme { motivo := .raza, justificacionObjetiva := true } ∧
      ¬ TratoDistinto.conforme { motivo := .criterioObjetivo } := by
  decide

/-- [CE 14] Igualdad ante la ley. El texto dice «los españoles son iguales ante la ley», pero el
titular no se reserva a los españoles: la STC 107/1984, FJ 2, leída con el art. 13.1 CE, extiende el
derecho a la igualdad a los extranjeros, de modo que también frente a ellos opera la prohibición de
discriminar en los derechos que la ley les reconoce. -/
def igualdad : Derecho :=
  { nombre := "Igualdad ante la ley", articulo := 14, clase := .derecho, titular := .todos }

/-- El art. 14 está en el Capítulo segundo pero fuera de su Sección 1.ª: reformarlo no exige el
procedimiento agravado del art. 168.1. -/
theorem art14_fuera_de_la_seccion_primera : Articulo.enSeccion 14 .i 2 1 = false := by decide

/-! ## Art. 15. Vida e integridad -/

/-- [CE 15] Pena de muerte: el precepto la abole salvo lo que puedan disponer las leyes penales
militares para tiempos de guerra.

Interpretación: el apartado tiene dos capas y el modelo no las mezcla. El texto deja una excepción
abierta —la ley penal militar en tiempo de guerra— y `admisible` la lee tal cual: es la Constitución
la que habla, y su excepción es una habilitación al legislador, no una reserva que la ley no pueda
suprimir. Pero esa habilitación ya está cerrada por la ley, de modo que ninguna pena de muerte está
en vigor: la vigencia la decide `penaDeMuerteMilitarAbolidaPorLey`, no el texto constitucional. La
segunda capa no corrige la primera, la completa: por eso el art. 15 no necesita reforma para que la
pena de muerte desaparezca del ordenamiento, y por eso una lectura de `admisible` sola no acredita
que hoy quepa imponerla.
Caso: un consejo de guerra impone la pena de muerte por traición en tiempo de guerra. El caso sigue
siendo `admisible` en los términos del art. 15 —el precepto lo contempla— pero no es `vigente`: la LO
11/1995 suprimió la última excepción y el Protocolo 13 obliga a España a no aplicar la pena de muerte
en ningún caso, ni en guerra.
Fuente: CE 15; LO 11/1995 (BOE-A-1995-25714), exposición de motivos y arts. primero y segundo;
Protocolo 13 al CEDH (BOE-A-2010-5208), art. 1. -/
structure PenaDeMuerte where
  /-- La impone una ley penal militar. -/
  leyPenalMilitar : Bool
  /-- Se aplica en tiempo de guerra. -/
  tiempoDeGuerra : Bool
  deriving Repr, DecidableEq

/-- [CE 15] La única pena de muerte admisible: la que prevé una ley penal militar para tiempo de
guerra. -/
def PenaDeMuerte.admisible (p : PenaDeMuerte) : Prop :=
  p.leyPenalMilitar = true ∧ p.tiempoDeGuerra = true

instance (p : PenaDeMuerte) : Decidable p.admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

example : PenaDeMuerte.admisible ⟨true, true⟩ := by decide
example : ¬ PenaDeMuerte.admisible ⟨false, true⟩ := by decide
example : ¬ PenaDeMuerte.admisible ⟨true, false⟩ := by decide
example : ¬ PenaDeMuerte.admisible ⟨false, false⟩ := by decide

/-- La pena de muerte queda abolida fuera de la ley penal militar, aunque haya guerra. -/
theorem pena_de_muerte_abolida (p : PenaDeMuerte) (h : p.leyPenalMilitar = false) :
    ¬ p.admisible := by
  simp [PenaDeMuerte.admisible, h]

/-- La pena de muerte militar queda abolida en tiempo de paz. -/
theorem pena_de_muerte_militar_en_paz (p : PenaDeMuerte) (h : p.tiempoDeGuerra = false) :
    ¬ p.admisible := by
  simp [PenaDeMuerte.admisible, h]

/-- La pena de muerte militar en tiempo de guerra está abolida por ley: la única excepción que el
texto deja al legislador ya no está en vigor. Es un dato del Derecho vigente y no del texto
constitucional, y por eso se modela aparte de `PenaDeMuerte.admisible`. -/
def penaDeMuerteMilitarAbolidaPorLey : Bool := true

/-- [CE 15] Segunda capa del art. 15: la pena de muerte que el texto admite no está vigente, porque la
ley a la que el propio precepto remite ya la abolió. `admisible` lee la Constitución; `vigente` lee el
Derecho vigente. -/
def PenaDeMuerte.vigente (p : PenaDeMuerte) : Prop :=
  p.admisible ∧ penaDeMuerteMilitarAbolidaPorLey = false

instance (p : PenaDeMuerte) : Decidable p.vigente := by
  unfold PenaDeMuerte.vigente; infer_instance

/-- La excepción del art. 15 ya no rige: la pena de muerte militar en tiempo de guerra no está
vigente, aunque siga siendo la única que el texto admite. -/
example : ¬ ({ leyPenalMilitar := true, tiempoDeGuerra := true } : PenaDeMuerte).vigente := by decide

/-- Tampoco está vigente la pena de muerte que el art. 15 no admitía siquiera. -/
example : ¬ ({ leyPenalMilitar := false, tiempoDeGuerra := false } : PenaDeMuerte).vigente := by decide

/-- Hoy no hay ninguna pena de muerte en vigor, ni siquiera la que el art. 15 deja al legislador
militar ([CE 15]). -/
theorem no_hay_pena_de_muerte_vigente (p : PenaDeMuerte) : ¬ p.vigente := by
  intro h
  have hf : penaDeMuerteMilitarAbolidaPorLey = false := h.2
  rw [show penaDeMuerteMilitarAbolidaPorLey = true from rfl] at hf
  exact absurd hf (by decide)

/-- [CE 15] Trato infligido a una persona. -/
structure Trato where
  /-- Es tortura. -/
  tortura : Bool
  /-- Es pena o trato inhumano o degradante. -/
  inhumanoODegradante : Bool
  deriving Repr, DecidableEq

/-- [CE 15] La prohibición de la tortura y de las penas o tratos inhumanos o degradantes es absoluta:
«en ningún caso». -/
def Trato.admisible (t : Trato) : Prop :=
  t.tortura = false ∧ t.inhumanoODegradante = false

instance (t : Trato) : Decidable t.admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Trato.admisible ⟨false, false⟩ := by decide
example : ¬ Trato.admisible ⟨true, false⟩ := by decide
example : ¬ Trato.admisible ⟨false, true⟩ := by decide

/-- La tortura no admite excepción ni ponderación: no hay supuesto en que sea admisible. -/
theorem tortura_nunca_admisible (t : Trato) (h : t.tortura = true) : ¬ t.admisible := by
  simp [Trato.admisible, h]

/-- [CE 15] Derecho a la vida y a la integridad física y moral. -/
def vidaEIntegridad : Derecho :=
  { nombre := "Vida e integridad física y moral", articulo := 15, clase := .derecho, titular := .todos }

/-! ## Art. 16. Libertad ideológica, religiosa y de culto -/

/-- [CE 16.1] Limitación de las manifestaciones de la libertad ideológica, religiosa y de culto: sólo
la que esté prevista en una ley y sea necesaria para el mantenimiento del orden público protegido por
la ley.
Interpretación: el apartado califica de «protegido por la ley» al orden público y no dice que la
limitación haya de estar prevista en una ley, pero el art. 53.1 reserva a la ley la regulación del
ejercicio de los derechos de la Sección 1.ª y la restricción propiamente dicha entra en esa reserva;
por eso el modelo exige las dos cosas, `ordenPublicoProtegidoPorLaLey` y `previstaEnLey`.
Caso: una orden ministerial prohíbe cierto culto en la vía pública «por orden público» sin que ninguna
ley lo prevea: con el modelo anterior la limitación era admisible y con el corregido no lo es.
Fuente: texto del art. 53.1 y Sinopsis del art. 53
(https://constitucion.congreso.es/detalle-articulo?numero=53), que extiende la reserva de ley a la
restricción propiamente dicha y cita la STC 136/2024; la Sinopsis del art. 16
(https://constitucion.congreso.es/detalle-articulo?numero=16) no resuelve el punto. -/
structure LimitacionDeCreencias where
  /-- El orden público que se protege es el definido por la ley. -/
  ordenPublicoProtegidoPorLaLey : Bool
  /-- Su fin es el mantenimiento del orden público. -/
  finOrdenPublico : Bool
  /-- Es la necesaria para ese mantenimiento. -/
  necesaria : Bool
  /-- ¿La prevé una ley? La restricción propiamente dicha está en la reserva de ley del art. 53.1. -/
  previstaEnLey : Bool
  deriving Repr, DecidableEq

/-- [CE 16.1] [CE 53.1] La limitación ha de estar prevista en una ley, perseguir el orden público tal
como lo protege la ley y ser la necesaria para mantenerlo. -/
def LimitacionDeCreencias.admisible (l : LimitacionDeCreencias) : Prop :=
  l.ordenPublicoProtegidoPorLaLey = true ∧ l.finOrdenPublico = true ∧ l.necesaria = true ∧
    l.previstaEnLey = true

instance (l : LimitacionDeCreencias) : Decidable l.admisible := by
  unfold LimitacionDeCreencias.admisible; infer_instance

example : LimitacionDeCreencias.admisible ⟨true, true, true, true⟩ := by decide
example : ¬ LimitacionDeCreencias.admisible ⟨true, true, false, true⟩ := by decide
example : ¬ LimitacionDeCreencias.admisible ⟨true, false, true, true⟩ := by decide
example : ¬ LimitacionDeCreencias.admisible ⟨false, true, true, true⟩ := by decide
/-- Una limitación que ninguna ley prevé no es admisible aunque persiga el orden público y sea la
necesaria: es la corrección del art. 53.1 ([CE 16.1]). -/
example : ¬ LimitacionDeCreencias.admisible ⟨true, true, true, false⟩ := by decide

/-- Ninguna limitación de las creencias que no persiga el orden público está amparada por el
art. 16.1. -/
theorem sin_orden_publico_no_hay_limite (l : LimitacionDeCreencias)
    (h : l.finOrdenPublico = false) : ¬ l.admisible := by
  simp [LimitacionDeCreencias.admisible, h]

/-- Una limitación dirigida al orden público que no sea la necesaria tampoco está amparada: el
precepto no admite «más limitación» que la necesaria. -/
theorem limite_no_necesario (l : LimitacionDeCreencias) (h : l.necesaria = false) :
    ¬ l.admisible := by
  simp [LimitacionDeCreencias.admisible, h]

/-- Una limitación que no se mida por el orden público protegido por la ley queda fuera del único
límite que el art. 16.1 admite. -/
theorem limite_ajeno_al_orden_publico_legal (l : LimitacionDeCreencias)
    (h : l.ordenPublicoProtegidoPorLaLey = false) : ¬ l.admisible := by
  simp [LimitacionDeCreencias.admisible, h]

/-- [CE 16.1] Una limitación que ninguna ley prevé no está amparada por el art. 16.1, leído con la
reserva de ley del art. 53.1 ([CE 16.1], [CE 53.1]). -/
theorem limite_sin_ley_no_amparado (l : LimitacionDeCreencias) (h : l.previstaEnLey = false) :
    ¬ l.admisible := by
  simp [LimitacionDeCreencias.admisible, h]

/-- [CE 16.2] Materias sobre las que nadie puede ser obligado a declarar. -/
inductive TemaDeDeclaracion where
  | ideologia
  | religion
  | creencias
  /-- Cualquier otro hecho. -/
  | otrosHechos
  deriving Repr, DecidableEq

/-- [CE 16.2] Nadie podrá ser obligado a declarar sobre su ideología, religión o creencias. -/
def TemaDeDeclaracion.puedeObligarse : TemaDeDeclaracion → Prop
  | .ideologia | .religion | .creencias => False
  | .otrosHechos => True

instance : DecidablePred TemaDeDeclaracion.puedeObligarse := fun t => by
  cases t <;> simp only [TemaDeDeclaracion.puedeObligarse] <;> infer_instance

example : ¬ TemaDeDeclaracion.puedeObligarse .ideologia := by decide
example : ¬ TemaDeDeclaracion.puedeObligarse .religion := by decide
example : ¬ TemaDeDeclaracion.puedeObligarse .creencias := by decide
example : TemaDeDeclaracion.puedeObligarse .otrosHechos := by decide

/-- Las tres materias del art. 16.2 son indisponibles: sobre ninguna de ellas cabe obligar a
declarar. -/
theorem nadie_obligado_a_declarar_creencias (t : TemaDeDeclaracion)
    (h : t ≠ .otrosHechos) : ¬ t.puedeObligarse := by
  cases t <;> simp_all [TemaDeDeclaracion.puedeObligarse]

/-- [CE 16.3] Relación de los poderes públicos con las confesiones religiosas: ninguna tiene carácter
estatal, y los poderes públicos han de tener en cuenta las creencias de la sociedad y mantener
relaciones de cooperación con la Iglesia Católica y las demás confesiones. -/
structure RelacionConLasConfesiones where
  /-- ¿Se atribuye carácter estatal a alguna confesión? (la primera frase lo prohíbe). -/
  caracterEstatal : Bool := false
  /-- ¿Se tienen en cuenta las creencias religiosas de la sociedad española? (segunda frase). -/
  tieneEnCuentaLasCreencias : Bool := false
  /-- ¿Se mantienen relaciones de cooperación con la Iglesia Católica y las demás confesiones?
  (segunda frase). -/
  cooperaConLasConfesiones : Bool := false
  deriving Repr, DecidableEq

/-- [CE 16.3] La relación es conforme si ninguna confesión tiene carácter estatal y los poderes
públicos atienden a las creencias y cooperan con las confesiones. -/
def RelacionConLasConfesiones.conforme (r : RelacionConLasConfesiones) : Prop :=
  r.caracterEstatal = false ∧ r.tieneEnCuentaLasCreencias = true ∧
    r.cooperaConLasConfesiones = true

instance (r : RelacionConLasConfesiones) : Decidable r.conforme := by
  unfold RelacionConLasConfesiones.conforme; infer_instance

example : RelacionConLasConfesiones.conforme ⟨false, true, true⟩ := by decide
example : ¬ RelacionConLasConfesiones.conforme ⟨true, true, true⟩ := by decide
example : ¬ RelacionConLasConfesiones.conforme ⟨false, true, false⟩ := by decide
example : ¬ RelacionConLasConfesiones.conforme ⟨false, false, true⟩ := by decide

/-- Ninguna confesión puede tener carácter estatal, por mucho que se coopere con ella ([CE 16.3]). -/
theorem ninguna_confesion_estatal (r : RelacionConLasConfesiones)
    (h : r.caracterEstatal = true) : ¬ r.conforme := by
  simp [RelacionConLasConfesiones.conforme, h]

/-- El mandato de cooperación es parte del precepto: sin relaciones de cooperación con las
confesiones, la actuación de los poderes públicos no se ajusta a él ([CE 16.3]). -/
theorem sin_cooperacion_no_conforme (r : RelacionConLasConfesiones)
    (h : r.cooperaConLasConfesiones = false) : ¬ r.conforme := by
  simp [RelacionConLasConfesiones.conforme, h]

/-- [CE 16.1] Libertad ideológica, religiosa y de culto. -/
def libertadIdeologica : Derecho :=
  { nombre := "Libertad ideológica, religiosa y de culto", articulo := 16, apartado := some 1,
    clase := .derecho, titular := .todos }

/-- [CE 16.2] Derecho a no declarar sobre la propia ideología, religión o creencias. -/
def noDeclararSobreCreencias : Derecho :=
  { nombre := "No declarar sobre ideología, religión o creencias", articulo := 16, apartado := some 2,
    clase := .derecho, titular := .todos }

/-! ## Art. 17. Libertad y seguridad -/

/-- [CE 17.1] Privación de libertad: sólo cabe «en los casos y en la forma previstos en la ley». El
otro requisito del apartado —«con la observancia de lo establecido en este artículo»— no se registra
como un dato propio y circular: lo comprueban las declaraciones del art. 17.2 (duración de la
detención), del 17.3 (información y garantías del detenido) y del 17.4 (plazo de la prisión
provisional). -/
structure PrivacionDeLibertad where
  /-- La ley prevé el caso y la forma. -/
  previstaEnLey : Bool
  deriving Repr, DecidableEq

/-- [CE 17.1] -/
def PrivacionDeLibertad.admisible (p : PrivacionDeLibertad) : Prop :=
  p.previstaEnLey = true

instance (p : PrivacionDeLibertad) : Decidable p.admisible :=
  inferInstanceAs (Decidable (_ = _))

example : PrivacionDeLibertad.admisible ⟨true⟩ := by decide
example : ¬ PrivacionDeLibertad.admisible ⟨false⟩ := by decide

/-- Sin previsión legal no hay privación de libertad constitucional. -/
theorem privacion_sin_ley (p : PrivacionDeLibertad) (h : p.previstaEnLey = false) :
    ¬ p.admisible := by
  simp [PrivacionDeLibertad.admisible, h]

/-- [CE 17.2] Destino del detenido cuando la detención termina. -/
inductive DestinoDeLaDetencion where
  | enLibertad
  | aDisposicionDeLaAutoridadJudicial
  /-- La detención cesa sin poner al detenido en libertad ni a disposición de la autoridad judicial
  (p. ej. se le entrega a otra autoridad sin decisión judicial alguna). -/
  | sinLibertadNiJuez
  deriving Repr, DecidableEq

/-- [CE 17.2] Prórroga de la detención por terrorismo: que se haya detenido por uno de los delitos del
art. 384 bis de la LECrim, la petición dentro de las primeras cuarenta y ocho horas, la autorización del
juez en las veinticuatro siguientes y las horas que se conceden. -/
structure ProrrogaTerrorista where
  /-- ¿Se ha detenido por alguno de los delitos a que se refiere el art. 384 bis de la LECrim —cometido
  por persona integrada o relacionada con bandas armadas o individuos terroristas o rebeldes—? Es el
  supuesto de hecho al que el art. 520 bis.1 reduce la prórroga. -/
  delitoDelArt384bis : Bool := false
  /-- Se solicitó dentro de las primeras cuarenta y ocho horas desde la detención. -/
  solicitadaEnLasPrimeras48 : Bool := false
  /-- El juez la autorizó dentro de las veinticuatro horas siguientes a la solicitud. -/
  autorizadaPorElJuezEn24 : Bool := false
  /-- Horas de prórroga que se conceden. -/
  horas : Nat := 0
  deriving Repr, DecidableEq

/-- [CE 17.2] [CE 55.2] Horas en que la prórroga extiende el plazo de la detención: ninguna si el delito
no es de los del art. 384 bis de la LECrim, si no se pidió en las primeras cuarenta y ocho horas o si el
juez no la autorizó en las veinticuatro siguientes, y nunca más de cuarenta y ocho.

Interpretación: el apartado cierra el plazo en «en todo caso, setenta y dos horas» y no menciona
prórroga alguna; la ampliación no sale de una lectura extensiva del art. 17.2, sino de la ley que lo
desarrolla: el art. 520 bis.1 de la LECrim permite prolongar la detención hasta otras cuarenta y ocho
horas y lo hace en desarrollo del art. 55.2 CE, el precepto que admite suspender individualmente el
art. 17.2 con intervención judicial. Por eso la prórroga no es un plazo que la policía o el juez puedan
tomar a su medida: el modelo la ata al supuesto de hecho que la ley acota —los delitos del art. 384 bis,
los cometidos por persona integrada o relacionada con bandas armadas o individuos terroristas o
rebeldes— y a las dos condiciones temporales del precepto legal, y recorta a cuarenta y ocho horas lo que
se conceda por encima, de modo que sólo las horas válidas suman al plazo. Las tres condiciones son
copulativas y no
se compensan entre sí: pedirla tarde no se salva con la autorización del juez, ni la autorización tardía
se salva por haberla pedido en plazo, ni una u otra se convalidan después de consumado el exceso, ni un
delito común aprovecha un mecanismo previsto para el terrorismo.
Caso: una detención de ciento veinte horas por un delito de terrorismo con una prórroga de cuarenta y
ocho solicitada el primer día y autorizada por el juez veinticuatro horas después es conforme —setenta y
dos más cuarenta y ocho—; las mismas ciento veinte horas con la prórroga idéntica pero sin autorización
judicial, o pedida al cuarto día, no lo son: la prórroga no cuenta y el plazo vuelve a ser de setenta y
dos horas. Y por un hurto tampoco, aunque se pida en plazo y el juez la autorice: el art. 520 bis.1 no
alcanza a ese delito.
Fuente: CE 17.2, que cierra el plazo en setenta y dos horas; CE 55.2, que reserva a la ley orgánica la
suspensión individualizada y con intervención judicial del art. 17.2; art. 520 bis.1 de la LECrim
(https://www.boe.es/buscar/act.php?id=BOE-A-1882-6036), que llama a la prórroga sólo respecto de «alguno
de los delitos a que se refiere el artículo 384 bis» y la somete a esas dos condiciones; art. 384 bis de
la LECrim, que nombra el delito «cometido por persona integrada o relacionada con bandas armadas o
individuos terroristas o rebeldes»; STC 199/1987, de 16 de diciembre, FJ 8
(https://www.boe.es/buscar/doc.php?id=BOE-T-1988-433), sobre el régimen de la detención por terrorismo;
Sinopsis del art. 17 (https://constitucion.congreso.es/detalle-articulo?numero=17), que recoge la
prórroga como desarrollo del art. 55.2 y recuerda que el plazo de setenta y dos horas no es prorrogable a
voluntad —ni por las dificultades de la investigación ni por un auto confirmatorio posterior—, con cita
de la STC 182/2015, de 7 de septiembre, FJ 3. -/
def ProrrogaTerrorista.horasEfectivas (p : ProrrogaTerrorista) : Nat :=
  if p.delitoDelArt384bis && p.solicitadaEnLasPrimeras48 && p.autorizadaPorElJuezEn24 then
    min p.horas 48
  else 0

/-- [CE 17.2] Detención preventiva: lo que dura, lo que resulta estrictamente necesario para las
averiguaciones, la prórroga por terrorismo si la hay, si el art. 17.2 está suspendido y cómo termina, si
ha terminado. -/
structure Detencion where
  /-- Horas transcurridas desde la detención. -/
  horas : Nat
  /-- Horas estrictamente necesarias para las averiguaciones tendentes al esclarecimiento de los
  hechos. Es un dato del caso: la Constitución no lo cifra. -/
  horasNecesarias : Nat
  /-- ¿Ha terminado ya la detención? -/
  terminada : Bool := false
  /-- Situación en que queda el detenido cuando la detención termina. -/
  destino : DestinoDeLaDetencion := .enLibertad
  /-- Prórroga de la detención por terrorismo, si la hay. Sólo cuenta la que cumple las condiciones
  del art. 520 bis.1 de la LECrim. -/
  prorroga : Option ProrrogaTerrorista := none
  /-- ¿Se ha declarado la suspensión del art. 17.2 —en estado de excepción o de sitio, art. 55.1—? La
  suspensión amplía el plazo de la detención gubernativa hasta diez días (LO 4/1981, art. 16.1). -/
  suspensionDelArt17 : Bool := false
  deriving Repr, DecidableEq

/-- [CE 17.2] Horas en que una prórroga válida extiende el plazo de la detención: ninguna si no hay
prórroga. -/
def Detencion.horasProrrogadas (d : Detencion) : Nat :=
  match d.prorroga with
  | none => 0
  | some p => p.horasEfectivas

/-- [CE 17.2] [CE 55.1] Plazo máximo de la detención: setenta y dos horas más las que añada una prórroga
válida por terrorismo y, declarada la suspensión del art. 17.2 en estado de excepción o de sitio, hasta
diez días —doscientas cuarenta horas—, que es el tope que la ley de desarrollo pone a la detención
gubernativa (LO 4/1981, art. 16.1). -/
def Detencion.horasMaximas (d : Detencion) : Nat :=
  if d.suspensionDelArt17 = true then 240 else 72 + d.horasProrrogadas

/-- [CE 17.2] La detención es conforme si no pasa del tiempo estrictamente necesario para las
averiguaciones ni, en todo caso, del plazo máximo —setenta y dos horas más las que añada una prórroga
válida por terrorismo, o diez días si el art. 17.2 está suspendido—, y si al terminar deja al detenido en
libertad o a disposición de la autoridad judicial. Una detención en curso dentro de plazo es conforme
aunque todavía no haya terminado. -/
def Detencion.conforme (d : Detencion) : Prop :=
  d.horas ≤ d.horasNecesarias ∧ d.horas ≤ d.horasMaximas ∧
    (d.terminada = true → d.destino ≠ .sinLibertadNiJuez)

instance (d : Detencion) : Decidable d.conforme := by
  unfold Detencion.conforme; infer_instance

example : Detencion.conforme ⟨72, 80, true, .aDisposicionDeLaAutoridadJudicial, none, false⟩ := by decide
example : Detencion.conforme ⟨72, 72, true, .enLibertad, none, false⟩ := by decide
example : Detencion.conforme { horas := 5, horasNecesarias := 20 } := by decide
example : Detencion.conforme { horas := 5, horasNecesarias := 20, terminada := true } := by decide
example : ¬ Detencion.conforme ⟨73, 100, true, .aDisposicionDeLaAutoridadJudicial, none, false⟩ :=
  by decide
example : ¬ Detencion.conforme ⟨10, 5, true, .aDisposicionDeLaAutoridadJudicial, none, false⟩ :=
  by decide
example : ¬ Detencion.conforme ⟨10, 20, true, .sinLibertadNiJuez, none, false⟩ := by decide

/-- Ciento veinte horas con la prórroga pedida en las primeras cuarenta y ocho horas y autorizada por
el juez: setenta y dos más cuarenta y ocho ([CE 17.2]). -/
example : Detencion.conforme
    { horas := 120, horasNecesarias := 200,
      prorroga :=
        some ({ delitoDelArt384bis := true, solicitadaEnLasPrimeras48 := true,
                autorizadaPorElJuezEn24 := true, horas := 48 } : ProrrogaTerrorista) } := by decide

/-- Cien horas con la prórroga pedida en plazo pero sin autorización judicial: la prórroga no cuenta y
el plazo sigue siendo de setenta y dos horas ([CE 17.2]). -/
example : ¬ Detencion.conforme
    { horas := 100, horasNecesarias := 200,
      prorroga :=
        some ({ delitoDelArt384bis := true, solicitadaEnLasPrimeras48 := true,
                horas := 48 } : ProrrogaTerrorista) } := by decide

/-- Cien horas con la prórroga autorizada por el juez pero pedida fuera de las primeras cuarenta y
ocho horas: tampoco prorroga nada ([CE 17.2]). -/
example : ¬ Detencion.conforme
    { horas := 100, horasNecesarias := 200,
      prorroga :=
        some ({ delitoDelArt384bis := true, autorizadaPorElJuezEn24 := true,
                horas := 48 } : ProrrogaTerrorista) } := by decide

/-- Ciento veinte horas por un hurto con la prórroga pedida en plazo y autorizada por el juez: la
prórroga del art. 520 bis.1 de la LECrim sólo alcanza a los delitos del art. 384 bis —los cometidos por
persona integrada o relacionada con bandas armadas o individuos terroristas o rebeldes—, de modo que un
delito común no la aprovecha y el plazo sigue siendo de setenta y dos horas ([CE 17.2], [CE 55.2]). -/
example : ¬ Detencion.conforme
    { horas := 120, horasNecesarias := 200,
      prorroga :=
        some ({ solicitadaEnLasPrimeras48 := true, autorizadaPorElJuezEn24 := true,
                horas := 48 } : ProrrogaTerrorista) } := by decide

/-- Pedir más de cuarenta y ocho horas no amplía más: el tope lo pone el art. 520 bis.1 de la LECrim,
no lo que se solicite ([CE 17.2]). -/
example :
    ({ delitoDelArt384bis := true, solicitadaEnLasPrimeras48 := true,
       autorizadaPorElJuezEn24 := true, horas := 72 } : ProrrogaTerrorista).horasEfectivas = 48 :=
  by decide

/-- Declarada la suspensión del art. 17.2 en estado de excepción o de sitio, la detención gubernativa
puede llegar a las doscientas cuarenta horas ([CE 17.2], [CE 55.1], LO 4/1981 art. 16.1). -/
example : Detencion.conforme { horas := 240, horasNecesarias := 300, suspensionDelArt17 := true } :=
  by decide

/-- Sin esa declaración, las mismas doscientas cuarenta horas no caben en el art. 17.2. -/
example : ¬ Detencion.conforme { horas := 240, horasNecesarias := 300 } := by decide

/-- Y con la suspensión declarada tampoco se pasa de diez días. -/
example : ¬ Detencion.conforme { horas := 241, horasNecesarias := 300, suspensionDelArt17 := true } :=
  by decide

/-- Una detención que pasa de setenta y dos horas es contraria al art. 17.2, aunque el detenido acabe
a disposición del juez, si no hay prórroga que amplíe el plazo ni suspensión declarada ([CE 17.2]). -/
theorem detencion_mas_de_setenta_y_dos_horas (d : Detencion) (hp : d.horasProrrogadas = 0)
    (hs : d.suspensionDelArt17 = false) (h : 72 < d.horas) : ¬ d.conforme := by
  intro hd
  have hmax := hd.2.1
  simp [Detencion.horasMaximas, hs, hp] at hmax
  omega

/-- La suspensión del art. 17.2 cambia el plazo: las mismas doscientas horas son conformes con el
artículo suspendido y no lo son fuera de los estados del art. 116 ([CE 17.2], [CE 55.1]). -/
theorem la_suspension_del_art17_cambia_el_plazo :
    Detencion.conforme { horas := 200, horasNecesarias := 300, suspensionDelArt17 := true } ∧
      ¬ Detencion.conforme { horas := 200, horasNecesarias := 300 } := by
  decide

/-- Tampoco vale la detención que pasa del tiempo estrictamente necesario para las averiguaciones,
aunque no llegue a las setenta y dos horas: el art. 17.2 fija dos límites ([CE 17.2]). -/
theorem detencion_que_pasa_de_lo_necesario (d : Detencion) (h : d.horasNecesarias < d.horas) :
    ¬ d.conforme := by
  intro hd
  have := hd.1
  omega

/-- Una detención que termina sin libertad ni juez es contraria al art. 17.2 ([CE 17.2]). -/
theorem detencion_sin_salida (d : Detencion) (ht : d.terminada = true)
    (h : d.destino = .sinLibertadNiJuez) : ¬ d.conforme := by
  intro hd
  exact hd.2.2 ht h

/-- La detención en curso dentro de los dos límites del art. 17.2 es conforme, aunque todavía no haya
terminado y no conste destino alguno ([CE 17.2]). -/
theorem detencion_en_curso_conforme (d : Detencion) (hc : d.terminada = false)
    (hn : d.horas ≤ d.horasNecesarias) (hmax : d.horas ≤ d.horasMaximas) :
    d.conforme := by
  refine ⟨hn, hmax, ?_⟩
  rw [hc]
  intro h
  exact Bool.noConfusion h

/-- [CE 17.3] Información que debe recibir el detenido: inmediata y comprensible, sobre sus derechos
y sobre las razones de la detención. -/
structure InformacionAlDetenido where
  inmediata : Bool
  comprensible : Bool
  sobreSusDerechos : Bool
  sobreLasRazonesDeLaDetencion : Bool
  deriving Repr, DecidableEq

/-- [CE 17.3] -/
def InformacionAlDetenido.completa (i : InformacionAlDetenido) : Prop :=
  i.inmediata = true ∧ i.comprensible = true ∧ i.sobreSusDerechos = true ∧
  i.sobreLasRazonesDeLaDetencion = true

instance (i : InformacionAlDetenido) : Decidable i.completa := by
  unfold InformacionAlDetenido.completa; infer_instance

example : InformacionAlDetenido.completa ⟨true, true, true, true⟩ := by decide
example : ¬ InformacionAlDetenido.completa ⟨true, true, true, false⟩ := by decide
example : ¬ InformacionAlDetenido.completa ⟨true, false, true, true⟩ := by decide
example : ¬ InformacionAlDetenido.completa ⟨false, true, true, true⟩ := by decide

/-- Informar de los derechos pero no de las razones de la detención no cumple el art. 17.3. -/
theorem informar_sin_razones (i : InformacionAlDetenido)
    (h : i.sobreLasRazonesDeLaDetencion = false) : ¬ i.completa := by
  intro hi
  unfold InformacionAlDetenido.completa at hi
  rw [h] at hi
  exact absurd hi.2.2.2 (by decide)

/-- [CE 17.3] Las demás garantías del detenido: no puede ser obligado a declarar y se le garantiza
asistencia de abogado en las diligencias policiales y judiciales, en los términos que la ley
establezca. -/
structure GarantiasDelDetenido where
  /-- ¿Se obliga al detenido a declarar? El precepto lo prohíbe. -/
  obligadoADeclarar : Bool := false
  /-- ¿Se le ha prestado asistencia de abogado en las diligencias? La ley fija los términos. -/
  asistenciaDeAbogado : Bool := false
  /-- ¿Ha renunciado el detenido a la asistencia de abogado en uno de los supuestos y con los requisitos
  con que la ley procesal lo permite? El art. 520.8 de la LECrim la admite para hechos tipificables sólo
  como delito contra la seguridad del tráfico, con información clara y suficiente sobre el derecho y las
  consecuencias de la renuncia, y la renuncia es revocable en cualquier momento. -/
  renunciaLegal : Bool := false
  deriving Repr, DecidableEq

/-- [CE 17.3] Las garantías se cumplen si no se obliga al detenido a declarar y se le asiste de abogado,
o si no se le asiste porque ha renunciado a él en los términos que la ley permite.

Interpretación: el apartado garantiza la asistencia de abogado «en los términos que establezca la ley»,
de modo que la garantía no es un mínimo intangible: la ley procesal puede dispensar de ella en supuestos
acotados y la dispensa vale mientras sea la que la ley autoriza. El modelo no la presume: recibe
`renunciaLegal` como dato del caso, de forma que renunciar fuera de esos supuestos no excusa la falta de
abogado, y la renuncia no cubre tampoco obligar al detenido a declarar.
Caso: un detenido por un delito contra la seguridad del tráfico que, informado de su derecho y de las
consecuencias de la renuncia, renuncia al abogado: cumple el art. 17.3 aunque no se le asista. El detenido
por un robo cuya renuncia no está en el supuesto legal, no: sin abogado no hay garantías.
Fuente: art. 520.8 de la LECrim (https://www.boe.es/buscar/act.php?id=BOE-A-1882-6036), en la redacción de
la LO 13/2015, que admite la renuncia «si su detención lo fuere por hechos susceptibles de ser tipificados
exclusivamente como delitos contra la seguridad del tráfico» y con información suficiente, y que la
declara revocable; STC 196/1987, de 11 de diciembre, que sitúa la esencia del derecho del detenido a la
asistencia letrada «no en la modalidad de la designación del Abogado, sino en la efectividad de la
defensa» y deja al legislador la regulación de los términos de esa asistencia. -/
def GarantiasDelDetenido.conformes (g : GarantiasDelDetenido) : Prop :=
  g.obligadoADeclarar = false ∧ (g.asistenciaDeAbogado = true ∨ g.renunciaLegal = true)

instance (g : GarantiasDelDetenido) : Decidable g.conformes :=
  inferInstanceAs (Decidable (_ ∧ _))

example : GarantiasDelDetenido.conformes ⟨false, true, false⟩ := by decide
example : GarantiasDelDetenido.conformes { obligadoADeclarar := false, renunciaLegal := true } := by decide
example : ¬ GarantiasDelDetenido.conformes ⟨true, true, false⟩ := by decide
example : ¬ GarantiasDelDetenido.conformes ⟨false, false, false⟩ := by decide
/-- La renuncia suple la asistencia de abogado, no la prohibición de obligar a declarar. -/
example : ¬ GarantiasDelDetenido.conformes { obligadoADeclarar := true, renunciaLegal := true } :=
  by decide

/-- Obligar al detenido a declarar contradice el art. 17.3, aunque se le asista de abogado. -/
theorem no_se_puede_obligar_a_declarar (g : GarantiasDelDetenido)
    (h : g.obligadoADeclarar = true) : ¬ g.conformes := by
  simp [GarantiasDelDetenido.conformes, h]

/-- La asistencia de abogado en las diligencias es una garantía del apartado: sin ella, y sin una
renuncia que la ley permita, no se cumple ([CE 17.3]). -/
theorem sin_abogado_no_hay_garantias (g : GarantiasDelDetenido)
    (h : g.asistenciaDeAbogado = false) (hr : g.renunciaLegal = false) : ¬ g.conformes := by
  simp [GarantiasDelDetenido.conformes, h, hr]

/-- La renuncia que la ley permite suple la asistencia de abogado: el art. 17.3 garantiza la asistencia
«en los términos que establezca la ley», y la ley procesal admite la renuncia en su supuesto ([CE 17.3],
LECrim art. 520.8). -/
theorem la_renuncia_legal_suplanta_al_abogado (g : GarantiasDelDetenido)
    (ho : g.obligadoADeclarar = false) (hr : g.renunciaLegal = true) : g.conformes := by
  simp [GarantiasDelDetenido.conformes, ho, hr]

/-- [CE 17.4] La Constitución no fija el plazo máximo de la prisión provisional: manda que lo
determine la ley. El modelo lo recibe como parámetro y comprueba que una prisión provisional que lo
exceda es contraria al precepto. El otro inciso de este apartado, el procedimiento de «habeas corpus»,
figura en la lista «No formalizado» del módulo. -/
def prisionProvisionalConforme (plazoMaximoEnDias : Nat) (diasEnPrision : Nat) : Prop :=
  diasEnPrision ≤ plazoMaximoEnDias

instance (p d : Nat) : Decidable (prisionProvisionalConforme p d) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- Con un plazo legal de dos años (730 días). -/
example : prisionProvisionalConforme 730 365 := by decide
example : prisionProvisionalConforme 730 730 := by decide
example : ¬ prisionProvisionalConforme 730 731 := by decide

/-- El plazo lo pone la ley, no la Constitución: cualquier límite legal sirve, pero fijado el límite,
lo que lo exceda es inconstitucional. -/
theorem plazo_de_prision_provisional {plazo dias : Nat} (h : plazo < dias) :
    ¬ prisionProvisionalConforme plazo dias := by
  intro hp
  unfold prisionProvisionalConforme at hp
  omega

/-- [CE 17.1] Derecho a la libertad y a la seguridad. -/
def libertadYSeguridad : Derecho :=
  { nombre := "Libertad y seguridad", articulo := 17, apartado := some 1, clase := .derecho,
    titular := .todos }

/-! ## Art. 18. Honor, intimidad, domicilio y comunicaciones -/

/-- [CE 18.1] Derecho al honor, a la intimidad personal y familiar y a la propia imagen. -/
def honorIntimidadEImagen : Derecho :=
  { nombre := "Honor, intimidad personal y familiar y propia imagen", articulo := 18, apartado := some 1,
    clase := .derecho, titular := .todos }

/-- [CE 18.2] Títulos con los que se pretende entrar o registrar un domicilio: los tres que nombra el
apartado, la orden de la Autoridad gubernativa que solo cabe con el apartado suspendido y el cajón donde
entra cualquier otro título. -/
inductive TituloDeEntrada where
  | consentimientoDelTitular
  | resolucionJudicial
  | flagranteDelito
  /-- Orden de la Autoridad gubernativa en estado de excepción o de sitio, con el art. 18.2 suspendido
  (LO 4/1981, art. 17.1). -/
  | ordenGubernativa
  /-- Cualquier otro título: una orden administrativa sin habilitación legal, una decisión policial, un
  interés público genérico. -/
  | otroTitulo
  deriving Repr, DecidableEq

/-- [CE 18.2] Versión ejecutable de la regla del apartado: los tres títulos que el precepto nombra abren
siempre el domicilio, la orden gubernativa sólo con la suspensión declarada y cualquier otro título,
nunca. -/
def TituloDeEntrada.admisibilidad : TituloDeEntrada → Bool → Bool
  | .consentimientoDelTitular, _ => true
  | .resolucionJudicial, _ => true
  | .flagranteDelito, _ => true
  | .ordenGubernativa, suspension => suspension
  | .otroTitulo, _ => false

/-- [CE 18.2] El domicilio es inviolable: la entrada o registro sólo cabe por los tres títulos del
apartado y, declarada la suspensión del art. 18.2 en estado de excepción o de sitio, por orden de la
Autoridad gubernativa.

Interpretación: la lista del apartado es cerrada y la regla es negativa —fuera de esos tres títulos no
se entra—, de modo que `otroTitulo` no es un cuarto título que el precepto admita: es el cajón donde
entra todo lo demás (la resolución policial, la orden administrativa sin habilitación legal, un interés
público genérico) y existe para poder comprobar que no abre el domicilio. La orden gubernativa se separa
de él porque no la ampara el art. 18.2, sino la suspensión del apartado que el art. 55.1 permite en
estado de excepción y de sitio y que la LO 4/1981, art. 17.1, concreta en las inspecciones y registros
domiciliarios: por eso el modelo la recibe como título propio con un dato, y sin la suspensión declarada
no abre nada. La entrada sin ninguno de esos títulos no se convierte por ello en injerencia antijurídica:
si concurre una causa de justificación —los bomberos en un incendio, quien auxilia a una persona en
peligro— el art. 18.2 no llega a aplicarse, porque no hay lesión injustificada del derecho. La causa de
justificación queda fuera del ámbito del precepto y no lo amplía.
Caso: los bomberos entran en una vivienda en llamas sin consentimiento, sin juez y sin flagrante
delito: el modelo no los mete en `admiteEntrada` —no hay título del apartado—, pero tampoco los tiene
por infractores del art. 18.2, porque están en estado de necesidad; una orden de la Administración
para inspeccionar esa misma vivienda en una coyuntura ordinaria cae en `otroTitulo` y no abre el
domicilio, mientras que la misma inspección acordada por la Autoridad gubernativa con el art. 18.2
suspendido en estado de excepción sí lo abre.
Fuente: Sinopsis del art. 18 (https://constitucion.congreso.es/detalle-articulo?numero=18), que habla
de «la regla canónica de las tres y exclusivas situaciones en las que se permite la injerencia»; CE
18.2, que enuncia los títulos sin cláusula de cierre; CE 55.1, que admite suspender el art. 18.2 en los
estados de excepción y de sitio; LO 4/1981, de 1 de junio, art. 17.1
(fuentes/es/BOE-A-1981-12774.md), que habilita a la Autoridad gubernativa para acordar «las inspecciones
y registros domiciliarios» cuando la suspensión se refiera a ese derecho. -/
def TituloDeEntrada.admiteEntrada (t : TituloDeEntrada) (suspensionDelArt18_2 : Bool := false) : Prop :=
  t.admisibilidad suspensionDelArt18_2 = true

instance (t : TituloDeEntrada) (s : Bool) : Decidable (t.admiteEntrada s) :=
  inferInstanceAs (Decidable (t.admisibilidad s = true))

example : TituloDeEntrada.admiteEntrada .consentimientoDelTitular := by decide
example : TituloDeEntrada.admiteEntrada .resolucionJudicial := by decide
example : TituloDeEntrada.admiteEntrada .flagranteDelito := by decide
example : ¬ TituloDeEntrada.admiteEntrada .otroTitulo := by decide
/-- La orden gubernativa no abre el domicilio mientras el art. 18.2 no esté suspendido. -/
example : ¬ TituloDeEntrada.admiteEntrada .ordenGubernativa := by decide
example : TituloDeEntrada.admiteEntrada .ordenGubernativa true := by decide
/-- Y la suspensión del apartado no habilita a cualquier título: la orden administrativa sin base legal
sigue sin abrir el domicilio. -/
example : ¬ TituloDeEntrada.admiteEntrada .otroTitulo true := by decide

/-- La lista del art. 18.2 es cerrada: sin consentimiento, sin juez y sin flagrante delito no se entra
en un domicilio ([CE 18.2]). -/
theorem entrada_sin_titulo_prohibida (t : TituloDeEntrada) (h : t = .otroTitulo) :
    ¬ t.admiteEntrada := by
  rw [h]; decide

/-- La suspensión del art. 18.2 es lo que separa la entrada gubernativa conforme de la que no lo es: la
misma orden abre el domicilio con el apartado suspendido en estado de excepción o de sitio y no fuera de
ellos ([CE 18.2], [CE 55.1], LO 4/1981 art. 17.1). -/
theorem la_suspension_del_art18_2_abre_el_domicilio :
    TituloDeEntrada.admiteEntrada .ordenGubernativa true ∧
      ¬ TituloDeEntrada.admiteEntrada .ordenGubernativa false := by
  decide

/-- [CE 18.2] Inviolabilidad del domicilio. -/
def inviolabilidadDelDomicilio : Derecho :=
  { nombre := "Inviolabilidad del domicilio", articulo := 18, apartado := some 2, clase := .derecho,
    titular := .todos }

/-- [CE 18.3] Título con el que se pretende interceptar una comunicación. -/
inductive TituloDeIntervencion where
  | resolucionJudicial
  /-- Flagrante delito, que el apartado 2 sí admite para entrar en el domicilio. -/
  | flagranteDelito
  /-- Orden de la policía. -/
  | ordenPolicial
  /-- Orden de una autoridad administrativa. -/
  | ordenAdministrativa
  /-- Orden del Ministro del Interior o del Secretario de Estado de Seguridad en supuestos de urgencia
  por terrorismo. No es un título autónomo: la ley procesal la somete a comunicación al juez y a
  confirmación judicial (LECrim, art. 588 ter d). -/
  | ordenDelMinistroDelInterior
  deriving Repr, DecidableEq

/-- [CE 18.3] El secreto de las comunicaciones sólo cede ante resolución judicial: no hay aquí la
excepción de flagrante delito que el apartado 2 admite para el domicilio.

Interpretación: el título es el juez y la regla es negativa. No lo sustituye el flagrante delito —que el
apartado 2 sí admite para el domicilio, y que el modelo conserva entre las alternativas para poder
comprobar que no basta—, ni la orden policial o administrativa, ni la convalidación posterior de una
intervención acordada sin juez: el apartado reserva la decisión al juez y la sustrae al arbitrio de los
poderes públicos, de modo que, cuando la acuerda quien no es juez, la autorización judicial ha de existir
o llegar en el plazo que la ley marca, no cuando el resultado ya está obtenido. La única vía que la ley
abre para que la medida no la acuerde el juez es la de la orden urgente del Ministro del Interior en
terrorismo, con comunicación al juez en veinticuatro horas y confirmación judicial en setenta y dos
(`Intervencion`), que es la que desarrolla el art. 55.2. El precepto no dice «auto motivado» ni «en el
curso de un proceso penal»: eso lo añade la ley procesal, y el modelo comprueba sólo la exigencia
constitucional.
Caso: la policía interviene unas comunicaciones por decisión propia y el juez las convalida semanas
después, al recibir su resultado: no hubo resolución judicial previa ni vía de urgencia del art.
588 ter d, así que la intervención no se ampara en el art. 18.3 aunque lo obtenido se aporte al proceso.
Fuente: art. 579 LECrim, que en la redacción aplicada por la STC 49/1999 ya exigía resolución judicial
motivada para intervenir las comunicaciones y hoy se completa con los arts. 588 bis a y siguientes
LECrim, que someten la intervención de comunicaciones a autorización judicial por auto
(https://www.boe.es/buscar/act.php?id=BOE-A-1882-6036); STC 49/1999, de 5 de abril, FJ 11
(https://www.boe.es/buscar/doc.php?id=BOE-T-1999-9293), que hace de la autorización judicial previa una
exigencia constitucional y no sólo legal: «no es meramente de carácter legal; sino que procede de la
Constitución». -/
def TituloDeIntervencion.admiteIntervencion : TituloDeIntervencion → Prop
  | .resolucionJudicial => True
  | .flagranteDelito | .ordenPolicial | .ordenAdministrativa | .ordenDelMinistroDelInterior => False

instance : DecidablePred TituloDeIntervencion.admiteIntervencion := fun t => by
  cases t <;> simp only [TituloDeIntervencion.admiteIntervencion] <;> infer_instance

example : TituloDeIntervencion.admiteIntervencion .resolucionJudicial := by decide
example : ¬ TituloDeIntervencion.admiteIntervencion .flagranteDelito := by decide
example : ¬ TituloDeIntervencion.admiteIntervencion .ordenPolicial := by decide
example : ¬ TituloDeIntervencion.admiteIntervencion .ordenAdministrativa := by decide
example : ¬ TituloDeIntervencion.admiteIntervencion .ordenDelMinistroDelInterior := by decide

/-- La orden policial no basta para intervenir comunicaciones: hace falta el juez. -/
theorem intervencion_requiere_juez (t : TituloDeIntervencion) (h : t ≠ .resolucionJudicial) :
    ¬ t.admiteIntervencion := by
  cases t <;> simp_all [TituloDeIntervencion.admiteIntervencion]

/-- El domicilio y las comunicaciones no tienen las mismas excepciones: el flagrante delito abre el
domicilio (art. 18.2), pero no la intervención de comunicaciones (art. 18.3). -/
theorem flagrante_delito_no_basta_para_intervenir :
    ¬ TituloDeIntervencion.admiteIntervencion .flagranteDelito := by decide

/-- [CE 18.3] Supuesto de intervención de una comunicación: el título con el que se acuerda y, cuando la
acuerda el Ministro del Interior en urgencia por terrorismo, los datos de su control judicial. -/
structure Intervencion where
  titulo : TituloDeIntervencion
  /-- ¿Concurre el supuesto de urgencia por bandas armadas o elementos terroristas? -/
  urgenciaTerrorista : Bool := false
  /-- Horas transcurridas hasta la comunicación de la medida al juez competente. -/
  horasHastaComunicarAlJuez : Nat := 0
  /-- ¿El juez la revocó o confirmó dentro de las setenta y dos horas desde que se ordenó la medida? -/
  confirmadaPorElJuezEn72 : Bool := false
  deriving Repr, DecidableEq

/-- [CE 18.3] La intervención se ampara en el apartado si la acuerda el juez o, en su defecto, si la
acuerda el Ministro del Interior —o el Secretario de Estado de Seguridad— en supuestos de urgencia por
bandas armadas o elementos terroristas, la comunica al juez competente dentro de las veinticuatro horas y
el juez la revoca o confirma en las setenta y dos horas desde que se ordenó. Cualquier otro título queda
fuera, y la confirmación posterior de una orden policial o administrativa no la convierte en título.

Interpretación: el apartado reserva la decisión al juez, y esta orden no la sustituye: adelanta quién
acuerda la medida en un supuesto de urgencia y terrorismo, pero la somete a un control judicial inmediato
y acotado en el tiempo, que es el modo en que el art. 55.2 admite la suspensión individual de este
derecho «con la necesaria intervención judicial». El modelo toma del art. 588 ter d) de la LECrim los dos
plazos —las veinticuatro horas para comunicar y las setenta y dos para confirmar o revocar— y el supuesto
de hecho —sólo terrorismo—, y por eso mismo no admite la convalidación tardía de una decisión policial,
que no tiene esos plazos ni ese supuesto: lo que la ley autora es una vía reglada, no una ratificación a
posteriori.
Caso: el Ministro del Interior ordena intervenir el teléfono de un presunto terrorista, comunica la
medida al juez al día siguiente y el juez la confirma dos días después: la intervención se ampara en el
art. 18.3. Si la confirmación llegara al quinto día, si la comunicación al juez tardara más de
veinticuatro horas, o si la medida se hubiera ordenado por un delito común, no.
Fuente: art. 588 ter d) de la LECrim (https://www.boe.es/buscar/act.php?id=BOE-A-1882-6036): la medida
acordada en caso de urgencia «se comunicará inmediatamente al juez competente y, en todo caso, dentro del
plazo máximo de veinticuatro horas» y «el juez competente, también de forma motivada, revocará o
confirmará tal actuación en un plazo máximo de setenta y dos horas desde que fue ordenada la medida», y
sólo para investigaciones «en el ámbito de la actuación de bandas armadas o elementos terroristas»; CE
55.2, que admite suspender el art. 18.3 «de forma individual y con la necesaria intervención judicial»;
STC 49/1999, FJ 11, sobre el carácter constitucional de la intervención judicial. -/
def Intervencion.admite (i : Intervencion) : Prop :=
  i.titulo.admiteIntervencion ∨
    (i.titulo = .ordenDelMinistroDelInterior ∧ i.urgenciaTerrorista = true ∧
      i.horasHastaComunicarAlJuez ≤ 24 ∧ i.confirmadaPorElJuezEn72 = true)

instance (i : Intervencion) : Decidable i.admite := by
  unfold Intervencion.admite
  infer_instance

example : Intervencion.admite { titulo := .resolucionJudicial } := by decide
example : ¬ Intervencion.admite { titulo := .flagranteDelito } := by decide
example : ¬ Intervencion.admite { titulo := .ordenPolicial } := by decide
example : ¬ Intervencion.admite { titulo := .ordenAdministrativa } := by decide

/-- La orden urgente del Ministro del Interior, con comunicación al juez dentro de las veinticuatro horas
y confirmación judicial en las setenta y dos, ampara la intervención en un supuesto de terrorismo
([CE 18.3], LECrim art. 588 ter d). -/
example : Intervencion.admite
    { titulo := .ordenDelMinistroDelInterior, urgenciaTerrorista := true,
      horasHastaComunicarAlJuez := 20, confirmadaPorElJuezEn72 := true } := by decide

/-- Pero no sin el juez: faltando su confirmación no hay intervención amparada. -/
example : ¬ Intervencion.admite
    { titulo := .ordenDelMinistroDelInterior, urgenciaTerrorista := true,
      horasHastaComunicarAlJuez := 20 } := by decide

/-- Ni fuera del supuesto de urgencia por terrorismo. -/
example : ¬ Intervencion.admite
    { titulo := .ordenDelMinistroDelInterior, horasHastaComunicarAlJuez := 20,
      confirmadaPorElJuezEn72 := true } := by decide

/-- Ni comunicando la medida al juez más tarde de las veinticuatro horas que la ley da. -/
example : ¬ Intervencion.admite
    { titulo := .ordenDelMinistroDelInterior, urgenciaTerrorista := true,
      horasHastaComunicarAlJuez := 30, confirmadaPorElJuezEn72 := true } := by decide

/-- La orden del Ministro del Interior no sustituye al juez: sin su confirmación en las setenta y dos
horas la intervención no se ampara en el art. 18.3, aunque concurra la urgencia terrorista ([CE 18.3],
LECrim art. 588 ter d). -/
theorem sin_confirmacion_judicial_no_hay_intervencion_del_interior (i : Intervencion)
    (ht : i.titulo = .ordenDelMinistroDelInterior) (h : i.confirmadaPorElJuezEn72 = false) :
    ¬ i.admite := by
  simp [Intervencion.admite, TituloDeIntervencion.admiteIntervencion, ht, h]

/-- La confirmación posterior no convierte en título la orden policial o administrativa: la vía de
urgencia es la del Ministro del Interior y sólo por terrorismo, con sus plazos ([CE 18.3]). -/
theorem la_convalidacion_posterior_no_hace_titulo :
    ¬ Intervencion.admite
        { titulo := .ordenAdministrativa, urgenciaTerrorista := true,
          horasHastaComunicarAlJuez := 20, confirmadaPorElJuezEn72 := true } ∧
      ¬ Intervencion.admite
        { titulo := .ordenPolicial, urgenciaTerrorista := true,
          horasHastaComunicarAlJuez := 20, confirmadaPorElJuezEn72 := true } := by
  decide

/-- [CE 18.3] Secreto de las comunicaciones. -/
def secretoDeLasComunicaciones : Derecho :=
  { nombre := "Secreto de las comunicaciones", articulo := 18, apartado := some 3, clase := .derecho,
    titular := .todos }

/-! ## Art. 19. Residencia, circulación, entrada y salida -/

/-- [CE 19] Sentido del viaje: el precepto protege «entrar y salir», y veda limitar con motivos
políticos o ideológicos el derecho entero, no sólo la salida. -/
inductive SentidoDelViaje where
  | entrada
  | salida
  deriving Repr, DecidableEq

/-- [CE 19] Limitación de la libertad de entrar y salir de España. El segundo párrafo la remite a la
ley pero le prohíbe un motivo: los políticos o ideológicos.

Interpretación: «en los términos que la ley establezca» se lee como reserva de ley en sentido formal
—no habilita al reglamento—, y el motivo vedado es la posición política o ideológica de la persona
afectada, no la finalidad de interés público que invoque la autoridad. El régimen de entrada y salida
no está sujeto a ley orgánica: la reserva del art. 81.1 alcanza al desarrollo de los derechos de
residencia y circulación, que son los del primer párrafo.
Caso: el Ministro del Interior prohíbe a un extranjero salir de España por razones de seguridad
nacional (LO 4/2000, art. 28.2). El modelo lo tiene por admisible: lo prevé una ley y el motivo no es
político ni ideológico en el sentido del precepto. Denegar el pasaporte a un español por su militancia
política, en cambio, no es admisible. Prohibir a un español que regresa del exilio entrar en España por
sus ideas políticas tampoco lo es, aunque lo prevea una ley.
Fuente: Sinopsis del art. 19 (https://constitucion.congreso.es/detalle-articulo?numero=19), que sitúa
la cláusula en la voluntad de «descartar limitaciones propias del régimen anterior» y afirma que «no
precisará de ley orgánica la regulación del régimen de entrada y salida del país»; LO 4/2000,
arts. 28.1 y 28.2 (BOE-A-2000-544); LO 4/2015, art. 11.2 (BOE-A-2015-3442).

Simplificación: `admisible` mide una limitación, no una suspensión. Una prohibición general de salir
—para toda la población o sin término— vacía el derecho y es suspensión, que sólo cabe en estado de
excepción o de sitio y nunca en alarma (art. 55.1, con `suspendibleEn` en `TituloI/Capitulo5`), y este
predicado no la distingue.
Caso: una ley que prohíbe a todos los españoles salir del país durante una emergencia sanitaria es
`admisible` aquí, pero es una suspensión del art. 19 y no cabe sin estado de excepción o de sitio.
Fuente: CE 55.1, que incluye el art. 19 entre los derechos suspendibles; LO 4/1981, art. 20
(fuentes/es/BOE-A-1981-12774.md); STC 148/2021, FJ 3 y 5, según la Sinopsis del art. 19. -/
structure LimitacionDeEntradaOSalida where
  /-- Se limita la entrada o la salida: el test es el mismo para las dos. -/
  sentido : SentidoDelViaje
  previstaEnLey : Bool
  porMotivoPoliticoOIdeologico : Bool
  deriving Repr, DecidableEq

/-- [CE 19] Un límite a la entrada o a la salida es admisible si lo prevé una ley y su motivo no es
político ni ideológico. -/
def LimitacionDeEntradaOSalida.admisible (l : LimitacionDeEntradaOSalida) : Prop :=
  l.previstaEnLey = true ∧ l.porMotivoPoliticoOIdeologico = false

instance (l : LimitacionDeEntradaOSalida) : Decidable l.admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Un límite legal por un motivo que no es político ni ideológico es admisible, entre o salga. -/
example : LimitacionDeEntradaOSalida.admisible
    { sentido := .salida, previstaEnLey := true, porMotivoPoliticoOIdeologico := false } := by decide
example : LimitacionDeEntradaOSalida.admisible
    { sentido := .entrada, previstaEnLey := true, porMotivoPoliticoOIdeologico := false } := by decide
/-- El motivo político vicia el límite aunque lo prevea una ley, y también si limita la entrada. -/
example : ¬ LimitacionDeEntradaOSalida.admisible
    { sentido := .salida, previstaEnLey := true, porMotivoPoliticoOIdeologico := true } := by decide
example : ¬ LimitacionDeEntradaOSalida.admisible
    { sentido := .entrada, previstaEnLey := true, porMotivoPoliticoOIdeologico := true } := by decide
/-- Sin ley no hay límite admisible. -/
example : ¬ LimitacionDeEntradaOSalida.admisible
    { sentido := .salida, previstaEnLey := false, porMotivoPoliticoOIdeologico := false } := by decide

/-- El art. 19 prohíbe expresamente limitar la entrada y la salida por motivos políticos o
ideológicos: la prohibición no se queda en la salida. -/
theorem entrada_o_salida_no_limitables_por_ideas (l : LimitacionDeEntradaOSalida)
    (h : l.porMotivoPoliticoOIdeologico = true) : ¬ l.admisible := by
  simp [LimitacionDeEntradaOSalida.admisible, h]

/-- La misma limitación por un motivo político es inadmisible tanto para entrar como para salir. -/
theorem la_prohibicion_cubre_entrada_y_salida :
    ¬ LimitacionDeEntradaOSalida.admisible
        { sentido := .entrada, previstaEnLey := true, porMotivoPoliticoOIdeologico := true } ∧
      ¬ LimitacionDeEntradaOSalida.admisible
        { sentido := .salida, previstaEnLey := true, porMotivoPoliticoOIdeologico := true } := by
  decide

/-- [CE 19] Derecho a elegir residencia y circular por el territorio nacional. Se registra con los
españoles como titulares porque el precepto los nombra; el derecho a entrar y salir se formaliza
aparte, en `LimitacionDeEntradaOSalida`.

Interpretación: la reserva literal a los españoles no agota el art. 19. El art. 13.1 y la doctrina
del Tribunal Constitucional completan el precepto: la entrada en España no es un derecho fundamental
de los extranjeros, pero la residencia y la circulación sí quedan protegidas por el art. 19 cuando el
extranjero se halla legalmente en España. `alcanzaExtranjeros = some false` significa «el art. 19 no
lo reconoce por sí solo al extranjero», no «no hay derecho»: el del extranjero legalmente residente es
el del art. 13.1 con la LO 4/2000.
Caso: a un extranjero con autorización de residencia se le impide trasladar su residencia a otra
provincia sin cobertura legal: el art. 19 le protege, aunque el texto diga «los españoles». A un
extranjero que está fuera de España no le ampara un derecho fundamental a entrar (STC 72/2005, FJ 6).
Fuente: Sinopsis del art. 19 (https://constitucion.congreso.es/detalle-articulo?numero=19), con
STC 94/1993, FJ 2; STC 24/2000, FJ 4; STC 72/2005, FJ 6 y 8; LO 4/2000, art. 5.1 (BOE-A-2000-544).

Simplificación: no se modela ningún límite a la residencia ni a la circulación interna, aunque su
ejercicio esté sujeto a reserva de ley orgánica (arts. 81.1 y 53.1): sólo la entrada y la salida
tienen regla propia.
Caso: una ley ordinaria que prohibiera cambiar de residencia dentro de España no se detecta por esta
vía, porque no hay predicado que la mida.
Fuente: Sinopsis del art. 19, que somete circulación y residencia a la reserva del art. 81 y añade
que «no precisará de ley orgánica la regulación del régimen de entrada y salida del país»;
arts. 53.1 y 81.1 CE. -/
def residenciaYCirculacion : Derecho :=
  { nombre := "Residencia y circulación por el territorio nacional", articulo := 19, clase := .derecho,
    titular := .espanoles }

/-! ## Art. 20. Libertades de expresión e información -/

/-- [CE 20.1] Libertad de expresar y difundir pensamientos, ideas y opiniones. -/
def libertadDeExpresion : Derecho :=
  { nombre := "Expresión y difusión de pensamientos, ideas y opiniones", articulo := 20, apartado := some 1,
    clase := .derecho, titular := .todos }

/-- [CE 20.1] Producción y creación literaria, artística, científica y técnica. -/
def libertadDeCreacion : Derecho :=
  { nombre := "Producción y creación literaria, artística, científica y técnica", articulo := 20,
    apartado := some 1, clase := .derecho, titular := .todos }

/-- [CE 20.1] Libertad de cátedra. -/
def libertadDeCatedra : Derecho :=
  { nombre := "Libertad de cátedra", articulo := 20, apartado := some 1, clase := .derecho,
    titular := .todos }

/-- [CE 20.1] Comunicar y recibir libremente información veraz. Queda fuera el mandato del mismo
apartado de regular la cláusula de conciencia y el secreto profesional en el ejercicio de estas
libertades. -/
def libertadDeInformacion : Derecho :=
  { nombre := "Comunicar y recibir libremente información veraz", articulo := 20, apartado := some 1,
    clase := .derecho, titular := .todos }

/-- [CE 20.2] Medida que incide sobre la difusión de lo expresado o informado. El precepto no
prohíbe toda restricción anterior a la difusión, sino restringir «mediante ningún tipo de censura
previa»: lo que queda fuera es el examen previo del contenido, no la suspensión o la incautación
del medio, que puede acordarse sin leerlo antes. -/
inductive MedidaSobreLaDifusion where
  /-- Se somete el contenido a examen antes de difundirse: es censura previa, que el apartado 2
  prohíbe. -/
  | examenPrevioDelContenido
  /-- Se suspende la publicación o la emisión, o se incautan los ejemplares, sin examinar antes el
  contenido. -/
  | suspensionOIncautacion
  /-- Cualquier otra medida posterior a la difusión: se mide por los límites del apartado 4. -/
  | posteriorALaDifusion
  deriving Repr, DecidableEq

/-- [CE 20.2] El ejercicio de estos derechos «no puede restringirse mediante ningún tipo de censura
previa»: sólo el examen previo del contenido queda fuera. La suspensión o la incautación sin examen
previo es admisible: el art. 55.1 permite suspender el art. 20.5 y la autoridad gubernativa puede
entonces secuestrar publicaciones, con la salvedad de que «no podrá llevar aparejado ningún tipo de
censura previa» (LO 4/1981, art. 21.1 y 21.2, en `fuentes/es/BOE-A-1981-12774.md`). -/
def MedidaSobreLaDifusion.admiteRestriccion : MedidaSobreLaDifusion → Prop
  | .examenPrevioDelContenido => False
  | .suspensionOIncautacion | .posteriorALaDifusion => True

instance : DecidablePred MedidaSobreLaDifusion.admiteRestriccion := fun m => by
  cases m <;> simp only [MedidaSobreLaDifusion.admiteRestriccion] <;> infer_instance

example : MedidaSobreLaDifusion.admiteRestriccion .posteriorALaDifusion := by decide
example : MedidaSobreLaDifusion.admiteRestriccion .suspensionOIncautacion := by decide
example : ¬ MedidaSobreLaDifusion.admiteRestriccion .examenPrevioDelContenido := by decide

/-- Ningún tipo de censura previa es constitucional: examinar el contenido antes de difundirlo
contradice el art. 20.2, diga lo que diga el motivo que se invoque ([CE 20.2]). -/
theorem censura_previa_prohibida (m : MedidaSobreLaDifusion)
    (h : m = .examenPrevioDelContenido) : ¬ m.admiteRestriccion := by
  rw [h]; decide

/-- Suspender o incautar el medio sin examinar antes el contenido no es censura previa: el art. 55.1
permite suspender el art. 20.5 en estado de excepción o de sitio y la LO 4/1981, art. 21.1,
habilita entonces el secuestro por la autoridad gubernativa ([CE 20.2], [CE 55.1]). -/
theorem suspension_sin_examen_previo_no_es_censura :
    MedidaSobreLaDifusion.admiteRestriccion .suspensionOIncautacion := by
  decide

/-- [CE 20.4] Motivos que pueden limitar las libertades del art. 20. La lista del precepto no es
cerrada: junto a los motivos que nombra se recoge `otroBienConstitucional`, que es como operan el
interés general y los derechos de otros, y se distingue de la mera conveniencia. -/
inductive MotivoDeLimite where
  /-- El respeto a los derechos reconocidos en el Título I. -/
  | derechosDelTituloI
  /-- Los preceptos de las leyes que desarrollan el Título. -/
  | leyesDeDesarrollo
  | honor
  | intimidad
  | propiaImagen
  | proteccionDeLaJuventudYDeLaInfancia
  /-- Otro bien constitucionalmente protegido, como el interés general o los derechos de otros. -/
  | otroBienConstitucional
  /-- Un motivo de mera conveniencia política, que no es ningún bien constitucional. -/
  | convenienciaPolitica
  deriving Repr, DecidableEq

/-- [CE 20.4] Los límites del precepto son los bienes constitucionalmente protegidos: cualquier
motivo lo es menos la mera conveniencia. -/
def MotivoDeLimite.admiteLimite : MotivoDeLimite → Prop
  | .convenienciaPolitica => False
  | _ => True

instance : DecidablePred MotivoDeLimite.admiteLimite := fun m => by
  cases m <;> simp only [MotivoDeLimite.admiteLimite] <;> infer_instance

example : MotivoDeLimite.admiteLimite .honor := by decide
example : MotivoDeLimite.admiteLimite .leyesDeDesarrollo := by decide
example : ¬ MotivoDeLimite.admiteLimite .convenienciaPolitica := by decide
/-- El interés general, que el texto no enumera, sí limita: la lista no es cerrada ([CE 20.4]). -/
example : MotivoDeLimite.admiteLimite .otroBienConstitucional := by decide

/-- El art. 20.4 no cierra la lista: un límite fundado en otro bien constitucional —el interés
general, los derechos de otros— está amparado, y uno que solo invoque la conveniencia política no lo
está ([CE 20.4]). -/
theorem la_lista_del_204_es_abierta :
    MotivoDeLimite.admiteLimite .otroBienConstitucional ∧
      ¬ MotivoDeLimite.admiteLimite .convenienciaPolitica := by
  decide

/-- Todo motivo del art. 20.4 es un bien constitucionalmente protegido y, por tanto, admite límite;
solo la conveniencia política queda fuera ([CE 20.4]). -/
theorem todo_motivo_es_un_bien_constitucional (m : MotivoDeLimite)
    (h : m ≠ .convenienciaPolitica) : m.admiteLimite := by
  cases m <;> simp_all [MotivoDeLimite.admiteLimite]

/-- [CE 20.5] Título con el que se acuerda el secuestro de publicaciones, grabaciones y otros medios
de información. -/
inductive TituloDeSecuestro where
  | resolucionJudicial
  /-- Acuerdo de la autoridad gubernativa. -/
  | autoridadGubernativa
  /-- Orden de la Administración. -/
  | ordenAdministrativa
  deriving Repr, DecidableEq

/-- [CE 20.5] Secuestro acordado: con qué título se acuerda y, si lo acuerda la autoridad
gubernativa, si la autorización del Congreso comprende la suspensión del apartado (art. 55.1). -/
structure Secuestro where
  titulo : TituloDeSecuestro
  /-- ¿Comprende la autorización del Congreso la suspensión del art. 20.5, que el art. 55.1 exige
  para suspenderlo? Sólo entonces puede la autoridad gubernativa ordenar el secuestro (LO 4/1981,
  art. 21.1, en `fuentes/es/BOE-A-1981-12774.md`). -/
  suspensionDel205Acordada : Bool := false
  deriving Repr, DecidableEq

/-- [CE 20.5] Sólo la resolución judicial permite el secuestro; la autoridad gubernativa puede
acordarlo si se ha suspendido el apartado conforme al art. 55.1, y una orden administrativa no lo
permite nunca. -/
def Secuestro.admiteSecuestro (s : Secuestro) : Prop :=
  match s.titulo with
  | .resolucionJudicial => True
  | .autoridadGubernativa => s.suspensionDel205Acordada = true
  | .ordenAdministrativa => False

instance : DecidablePred Secuestro.admiteSecuestro := fun s => by
  obtain ⟨t, susp⟩ := s
  cases t <;> simp only [Secuestro.admiteSecuestro] <;> infer_instance

example : Secuestro.admiteSecuestro ({ titulo := .resolucionJudicial } : Secuestro) := by decide
example : ¬ Secuestro.admiteSecuestro ({ titulo := .autoridadGubernativa } : Secuestro) := by decide
example : Secuestro.admiteSecuestro ⟨.autoridadGubernativa, true⟩ := by decide
example : ¬ Secuestro.admiteSecuestro ⟨.ordenAdministrativa, true⟩ := by decide

/-- El gobierno no puede secuestrar publicaciones si no se ha suspendido el apartado: el art. 20.5
exige juez y, sin suspensión, la autoridad gubernativa no tiene título ([CE 20.5], [CE 55.1]). -/
theorem secuestro_requiere_juez (s : Secuestro) (h : s.suspensionDel205Acordada = false)
    (ht : s.titulo ≠ .resolucionJudicial) : ¬ s.admiteSecuestro := by
  obtain ⟨t, susp⟩ := s
  cases t <;> simp_all [Secuestro.admiteSecuestro]

/-! ## Art. 21. Reunión y manifestación -/

/-- [CE 21.1] Reunión: pacífica y sin armas. -/
structure Reunion where
  pacifica : Bool
  conArmas : Bool
  /-- ¿Se somete el ejercicio del derecho a autorización previa? El apartado dice que no se necesita. -/
  autorizacionPrevia : Bool := false
  deriving Repr, DecidableEq

/-- [CE 21.1] El derecho de reunión protege la reunión pacífica y sin armas. -/
def Reunion.protegida (r : Reunion) : Prop := r.pacifica = true ∧ r.conArmas = false

instance (r : Reunion) : Decidable r.protegida :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 21.1] «El ejercicio de este derecho no necesitará autorización previa»: un régimen que la
exija no se ajusta al apartado. -/
def Reunion.regimenConforme (r : Reunion) : Prop := r.autorizacionPrevia = false

instance (r : Reunion) : Decidable r.regimenConforme :=
  inferInstanceAs (Decidable (_ = _))

example : Reunion.protegida ⟨true, false, false⟩ := by decide
example : ¬ Reunion.protegida ⟨true, true, false⟩ := by decide
example : ¬ Reunion.protegida ⟨false, false, false⟩ := by decide
example : Reunion.regimenConforme ⟨true, false, false⟩ := by decide
example : ¬ Reunion.regimenConforme ⟨true, false, true⟩ := by decide

/-- Una reunión con armas no está protegida por el art. 21.1, sea pacífica o no. -/
theorem reunion_con_armas (r : Reunion) (h : r.conArmas = true) : ¬ r.protegida := by
  simp [Reunion.protegida, h]

/-- Someter el ejercicio del derecho de reunión a autorización previa contradice el art. 21.1 aunque
la reunión sea pacífica y sin armas ([CE 21.1]). -/
theorem exigir_autorizacion_previa_contradice_el_apartado_1 (r : Reunion)
    (h : r.autorizacionPrevia = true) : ¬ r.regimenConforme := by
  simp [Reunion.regimenConforme, h]

/-- [CE 21.2] Clases de reunión a efectos de la comunicación previa del apartado 2. -/
inductive ClaseDeReunion where
  /-- Reunión en lugar de tránsito público. -/
  | enLugarDeTransitoPublico
  /-- Manifestación. -/
  | manifestacion
  /-- Cualquier otra reunión, que se rige por el art. 21.1. -/
  | otraReunion
  deriving Repr, DecidableEq

/-- [CE 21.2] Convocatoria de reunión o manifestación con los datos que el apartado maneja. -/
structure Manifestacion where
  clase : ClaseDeReunion := .otraReunion
  comunicacionPrevia : Bool := false
  razonesFundadasDeAlteracionDelOrdenPublico : Bool := false
  peligroParaPersonasOBienes : Bool := false
  deriving Repr, DecidableEq

/-- [CE 21.2] «En los casos de reuniones en lugares de tránsito público y manifestaciones se dará
comunicación previa a la autoridad»: son esas dos clases y no otras las que la exigen. -/
def Manifestacion.exigeComunicacionPrevia (m : Manifestacion) : Bool :=
  m.clase != .otraReunion

/-- [CE 21.2] Cuando el apartado exige comunicación previa, ha de haberse dado. -/
def Manifestacion.cumpleComunicacionPrevia (m : Manifestacion) : Prop :=
  m.exigeComunicacionPrevia = false ∨ m.comunicacionPrevia = true

instance (m : Manifestacion) : Decidable m.cumpleComunicacionPrevia :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [CE 21.2] La autoridad «sólo podrá prohibirlas cuando existan razones fundadas de alteración del
orden público, con peligro para personas o bienes». -/
def Manifestacion.puedeProhibirse (m : Manifestacion) : Prop :=
  m.razonesFundadasDeAlteracionDelOrdenPublico = true ∧ m.peligroParaPersonasOBienes = true

instance (m : Manifestacion) : Decidable m.puedeProhibirse :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 21.2] La prohibición se ajusta al apartado si la convocatoria es de las del apartado 2 y
concurren las dos razones; que además sea presupuesto la comunicación previa depende del criterio del
módulo (`Criterios.comunicacionPreviaEsPresupuestoDeLaProhibicion`), que por defecto no la exige. -/
def Manifestacion.prohibicionConforme (m : Manifestacion) (c : Criterios := {}) : Prop :=
  m.exigeComunicacionPrevia = true ∧ m.puedeProhibirse ∧
    (c.comunicacionPreviaEsPresupuestoDeLaProhibicion = false ∨ m.comunicacionPrevia = true)

instance (m : Manifestacion) (c : Criterios) : Decidable (Manifestacion.prohibicionConforme m c) := by
  unfold Manifestacion.prohibicionConforme; infer_instance

example : (Manifestacion.mk .manifestacion true true true).prohibicionConforme := by decide
/-- Con la lectura adoptada, la falta de comunicación previa no impide prohibir si concurren las dos
razones del apartado ([CE 21.2]). -/
example : (Manifestacion.mk .manifestacion false true true).prohibicionConforme := by decide
/-- Con la lectura alternativa (`true`), sin comunicación previa no cabe prohibir ([CE 21.2]). -/
example : ¬ (Manifestacion.mk .manifestacion false true true).prohibicionConforme
    { comunicacionPreviaEsPresupuestoDeLaProhibicion := true } := by decide
/-- Sin las dos razones no cabe prohibir, se haya comunicado o no ([CE 21.2]). -/
example : ¬ (Manifestacion.mk .manifestacion false false true).prohibicionConforme := by decide
example : ¬ (Manifestacion.mk .enLugarDeTransitoPublico true true false).prohibicionConforme :=
  by decide
example : ¬ (Manifestacion.mk .otraReunion true true true).prohibicionConforme := by decide

/-- Con alteración del orden público pero sin peligro para personas o bienes no cabe prohibir la
manifestación, se haya dado o no la comunicación previa (art. 21.2, [CE 21.2]). -/
theorem sin_peligro_no_hay_prohibicion (c : Criterios) (m : Manifestacion)
    (h : m.peligroParaPersonasOBienes = false) : ¬ m.prohibicionConforme c := by
  simp [Manifestacion.prohibicionConforme, Manifestacion.puedeProhibirse, h]

/-- El apartado 2 sólo habilita a prohibir las reuniones en lugares de tránsito público y las
manifestaciones: las demás reuniones del art. 21.1 no se prohíben por esta vía ([CE 21.2]). -/
theorem una_reunion_ordinaria_no_se_prohibe_por_el_apartado_2 (c : Criterios) (m : Manifestacion)
    (h : m.clase = .otraReunion) : ¬ m.prohibicionConforme c := by
  simp [Manifestacion.prohibicionConforme, Manifestacion.exigeComunicacionPrevia, h]

/-- Con la lectura alternativa (`true`) del apartado (no la adoptada por defecto), una manifestación que
debía comunicarse y no se comunicó no puede ser prohibida por el apartado 2, aunque concurran las dos
razones ([CE 21.2]). -/
theorem sin_comunicacion_previa_no_hay_prohibicion (c : Criterios) (m : Manifestacion)
    (hc : c.comunicacionPreviaEsPresupuestoDeLaProhibicion = true)
    (hm : m.exigeComunicacionPrevia = true) (h : m.comunicacionPrevia = false) :
    ¬ m.prohibicionConforme c := by
  simp [Manifestacion.prohibicionConforme, hm, h, hc]

/-- La comunicación previa no es una autorización: con comunicación, sin las dos razones del apartado
la prohibición sigue siendo contraria a él ([CE 21.2]). -/
theorem la_comunicacion_no_es_autorizacion (c : Criterios) (m : Manifestacion)
    (h : m.razonesFundadasDeAlteracionDelOrdenPublico = false) : ¬ m.prohibicionConforme c := by
  simp [Manifestacion.prohibicionConforme, Manifestacion.puedeProhibirse, h]

/-- [CE 21.1] Derecho de reunión pacífica y sin armas. -/
def derechoDeReunion : Derecho :=
  { nombre := "Reunión pacífica y sin armas", articulo := 21, apartado := some 1, clase := .derecho,
    titular := .todos }

/-! ## Art. 22. Asociación -/

/-- [CE 22.2] [CE 22.5] Circunstancias que hacen ilícita una asociación. -/
structure Asociacion where
  /-- Persigue fines tipificados como delito. -/
  finesDelictivos : Bool
  /-- Utiliza medios tipificados como delito. -/
  mediosDelictivos : Bool
  /-- Es secreta. -/
  secreta : Bool
  /-- Es de carácter paramilitar. -/
  paramilitar : Bool
  deriving Repr, DecidableEq

/-- [CE 22.2] Son ilegales las asociaciones que persigan fines o utilicen medios tipificados como
delito. -/
def Asociacion.ilicitaPorFinesOMedios (a : Asociacion) : Prop :=
  a.finesDelictivos = true ∨ a.mediosDelictivos = true

instance (a : Asociacion) : Decidable a.ilicitaPorFinesOMedios :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [CE 22.5] Se prohíben las asociaciones secretas y las de carácter paramilitar. -/
def Asociacion.prohibidaPorSuCaracter (a : Asociacion) : Prop :=
  a.secreta = true ∨ a.paramilitar = true

instance (a : Asociacion) : Decidable a.prohibidaPorSuCaracter :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [CE 22.2] [CE 22.5] Una asociación es ilícita por cualquiera de las cuatro razones del artículo:
fines delictivos, medios delictivos, secreta o paramilitar. -/
def Asociacion.ilicita (a : Asociacion) : Prop :=
  a.ilicitaPorFinesOMedios ∨ a.prohibidaPorSuCaracter

instance (a : Asociacion) : Decidable a.ilicita :=
  inferInstanceAs (Decidable (_ ∨ _))

example : ¬ Asociacion.ilicita ⟨false, false, false, false⟩ := by decide
example : Asociacion.ilicita ⟨true, false, false, false⟩ := by decide
example : Asociacion.ilicita ⟨false, true, false, false⟩ := by decide
example : Asociacion.ilicita ⟨false, false, true, false⟩ := by decide
example : Asociacion.ilicita ⟨false, false, false, true⟩ := by decide

/-- Perseguir fines tipificados como delito basta para que la asociación sea ilegal (art. 22.2). -/
theorem fines_delictivos_ilegal (a : Asociacion) (h : a.finesDelictivos = true) : a.ilicita :=
  Or.inl (Or.inl h)

/-- El carácter paramilitar basta para que la asociación esté prohibida (art. 22.5). -/
theorem paramilitar_prohibida (a : Asociacion) (h : a.paramilitar = true) : a.ilicita :=
  Or.inr (Or.inr h)

/-- [CE 22.3] Efecto que se atribuye a la inscripción en el registro de asociaciones. -/
inductive EfectoDeLaInscripcion where
  /-- Publicidad. -/
  | publicidad
  /-- Constituir la personalidad jurídica. -/
  | constitutivo
  /-- Condicionar la licitud de la asociación (autorización previa). -/
  | autorizacion
  deriving Repr, DecidableEq

/-- [CE 22.3] Las asociaciones se inscriben «a los solos efectos de publicidad»: la inscripción no
puede ser constitutiva ni autorizatoria.

Interpretación: la fórmula «a los solos efectos de publicidad» descarta los dos efectos que un
registro podría tener, y no sólo uno. La inscripción no es constitutiva —la personalidad jurídica
nace con el acta fundacional— ni autorizatoria: el ejercicio del derecho no se condiciona al
consentimiento de la Administración. De ahí que la inscripción sea a la vez carga de la asociación
ya creada y prestación debida por la Administración, cuya omisión o denegación infundada lesiona el
derecho de asociación.
Caso: una asociación con acta fundacional sin inscribir existe y no es «secreta» por ello
(art. 22.5), pero incumple el deber del art. 22.3; una ley que la hiciera nacer con la inscripción o
la sometiera a autorización previa contraviene el apartado.
Fuente: CE 22.3; LO 1/2002 (BOE-A-2002-5852), arts. 2.2, 5.2 y 10; STC 219/2001, de 31 de octubre,
FJ 5 (https://www.boe.es/buscar/doc.php?id=BOE-T-2001-22350); Sinopsis del art. 22
(https://constitucion.congreso.es/detalle-articulo?numero=22). -/
def EfectoDeLaInscripcion.conforme : EfectoDeLaInscripcion → Prop
  | .publicidad => True
  | .constitutivo | .autorizacion => False

instance : DecidablePred EfectoDeLaInscripcion.conforme := fun e => by
  cases e <;> simp only [EfectoDeLaInscripcion.conforme] <;> infer_instance

example : EfectoDeLaInscripcion.conforme .publicidad := by decide
example : ¬ EfectoDeLaInscripcion.conforme .constitutivo := by decide
example : ¬ EfectoDeLaInscripcion.conforme .autorizacion := by decide

/-- Una ley que haga depender la existencia de la asociación de la inscripción contradice el art.
22.3. -/
theorem inscripcion_solo_publicidad (e : EfectoDeLaInscripcion) (h : e ≠ .publicidad) :
    ¬ e.conforme := by
  cases e <;> simp_all [EfectoDeLaInscripcion.conforme]

/-- [CE 22.3] Inscripción de la asociación en el registro: el apartado la manda («deberán
inscribirse») y la limita a los solos efectos de publicidad. -/
structure Inscripcion where
  /-- ¿Se ha inscrito la asociación? -/
  realizada : Bool := false
  /-- Efecto que se atribuye a la inscripción. -/
  efecto : EfectoDeLaInscripcion := .publicidad
  deriving Repr, DecidableEq

/-- [CE 22.3] La inscripción se ajusta al apartado si se ha practicado y su único efecto es la
publicidad. -/
def Inscripcion.conforme (i : Inscripcion) : Prop := i.realizada = true ∧ i.efecto.conforme

instance (i : Inscripcion) : Decidable i.conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Inscripcion.conforme { realizada := true } := by decide
example : ¬ Inscripcion.conforme { realizada := false } := by decide
example : ¬ Inscripcion.conforme { realizada := true, efecto := .constitutivo } := by decide

/-- El art. 22.3 no sólo limita los efectos de la inscripción: manda inscribirse. Una asociación sin
inscribir no cumple el apartado ([CE 22.3]). -/
theorem inscripcion_obligatoria (i : Inscripcion) (h : i.realizada = false) : ¬ i.conforme := by
  simp [Inscripcion.conforme, h]

/-- [CE 22.4] Autoridad que disuelve o suspende una asociación. -/
inductive AutoridadDeDisolucion where
  /-- Juez, con resolución motivada. -/
  | juezConResolucionMotivada
  /-- Juez sin motivar la resolución: el apartado la exige «motivada». -/
  | juezSinResolucionMotivada
  /-- La Administración. -/
  | administracion
  /-- La autoridad gubernativa. -/
  | autoridadGubernativa
  deriving Repr, DecidableEq

/-- [CE 22.4] Las asociaciones sólo pueden ser disueltas o suspendidas en virtud de resolución
judicial motivada: ni la Administración ni el juez sin motivar. -/
def AutoridadDeDisolucion.puedeDisolver : AutoridadDeDisolucion → Prop
  | .juezConResolucionMotivada => True
  | .juezSinResolucionMotivada | .administracion | .autoridadGubernativa => False

instance : DecidablePred AutoridadDeDisolucion.puedeDisolver := fun a => by
  cases a <;> simp only [AutoridadDeDisolucion.puedeDisolver] <;> infer_instance

example : AutoridadDeDisolucion.puedeDisolver .juezConResolucionMotivada := by decide
example : ¬ AutoridadDeDisolucion.puedeDisolver .juezSinResolucionMotivada := by decide
example : ¬ AutoridadDeDisolucion.puedeDisolver .administracion := by decide
example : ¬ AutoridadDeDisolucion.puedeDisolver .autoridadGubernativa := by decide

/-- La Administración no puede disolver una asociación (art. 22.4). -/
theorem disolucion_solo_por_juez (a : AutoridadDeDisolucion) (h : a ≠ .juezConResolucionMotivada) :
    ¬ a.puedeDisolver := by
  cases a <;> simp_all [AutoridadDeDisolucion.puedeDisolver]

/-- Una resolución judicial no motivada tampoco sirve para disolver o suspender: el art. 22.4 la
exige «motivada» ([CE 22.4]). -/
theorem resolucion_judicial_sin_motivacion_no_basta :
    ¬ AutoridadDeDisolucion.puedeDisolver .juezSinResolucionMotivada := by decide

/-- [CE 22.1] Derecho de asociación. -/
def derechoDeAsociacion : Derecho :=
  { nombre := "Asociación", articulo := 22, apartado := some 1, clase := .derecho, titular := .todos }

/-! ## Art. 23. Participación en los asuntos públicos -/

/-- [CE 23.1] Elección de los representantes: libres, periódicas y por sufragio universal. -/
structure EleccionDeRepresentantes where
  libre : Bool
  periodica : Bool
  sufragioUniversal : Bool
  deriving Repr, DecidableEq

/-- [CE 23.1] Los representantes tienen que ser libremente elegidos en elecciones periódicas por
sufragio universal. -/
def EleccionDeRepresentantes.conforme (e : EleccionDeRepresentantes) : Prop :=
  e.libre = true ∧ e.periodica = true ∧ e.sufragioUniversal = true

instance (e : EleccionDeRepresentantes) : Decidable e.conforme := by
  unfold EleccionDeRepresentantes.conforme; infer_instance

example : EleccionDeRepresentantes.conforme ⟨true, true, true⟩ := by decide
example : ¬ EleccionDeRepresentantes.conforme ⟨true, true, false⟩ := by decide
example : ¬ EleccionDeRepresentantes.conforme ⟨true, false, true⟩ := by decide

/-- Un sufragio censitario no es «sufragio universal»: contradice el art. 23.1. -/
theorem sufragio_censitario (e : EleccionDeRepresentantes) (h : e.sufragioUniversal = false) :
    ¬ e.conforme := by
  intro he
  unfold EleccionDeRepresentantes.conforme at he
  rw [h] at he
  exact absurd he.2.2 (by decide)

/-- [CE 23.2] Acceso a funciones y cargos públicos: en condiciones de igualdad y con los requisitos
que señalen las leyes. -/
structure AccesoAFuncionesPublicas where
  enCondicionesDeIgualdad : Bool
  requisitosSenaladosPorLey : Bool
  deriving Repr, DecidableEq

/-- [CE 23.2] -/
def AccesoAFuncionesPublicas.conforme (a : AccesoAFuncionesPublicas) : Prop :=
  a.enCondicionesDeIgualdad = true ∧ a.requisitosSenaladosPorLey = true

instance (a : AccesoAFuncionesPublicas) : Decidable a.conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : AccesoAFuncionesPublicas.conforme ⟨true, true⟩ := by decide
example : ¬ AccesoAFuncionesPublicas.conforme ⟨false, true⟩ := by decide
example : ¬ AccesoAFuncionesPublicas.conforme ⟨true, false⟩ := by decide

/-- Un requisito de acceso a cargos públicos que no venga de la ley incumple el art. 23.2. -/
theorem requisito_sin_ley (a : AccesoAFuncionesPublicas) (h : a.requisitosSenaladosPorLey = false) :
    ¬ a.conforme := by
  simp [AccesoAFuncionesPublicas.conforme, h]

/-- [CE 23.1] Derecho a participar en los asuntos públicos. El art. 13.2 reserva este derecho a los
españoles salvo el sufragio municipal, que se formaliza en `TituloI.Capitulo1`
(`TitularidadDelSufragio`, en `Nucleo/Sufragio.lean`). -/
def participacionEnAsuntosPublicos : Derecho :=
  { nombre := "Participación en los asuntos públicos", articulo := 23, apartado := some 1,
    clase := .derecho, titular := .espanoles }

/-- [CE 23.2] Derecho a acceder en condiciones de igualdad a funciones y cargos públicos. -/
def accesoAFuncionesYcargosPublicos : Derecho :=
  { nombre := "Acceso a funciones y cargos públicos", articulo := 23, apartado := some 2,
    clase := .derecho, titular := .espanoles }

/-! ## Art. 24. Tutela judicial -/

/-- [CE 24.1] Supuesto de tutela judicial: acceso a los jueces y tribunales y ausencia de
indefensión. -/
structure TutelaJudicial where
  accesoAJuecesYTribunales : Bool
  indefension : Bool
  deriving Repr, DecidableEq

/-- [CE 24.1] La tutela es efectiva si hay acceso a los jueces y tribunales y no se produce
indefensión. -/
def TutelaJudicial.efectiva (t : TutelaJudicial) : Prop :=
  t.accesoAJuecesYTribunales = true ∧ t.indefension = false

instance (t : TutelaJudicial) : Decidable t.efectiva :=
  inferInstanceAs (Decidable (_ ∧ _))

example : TutelaJudicial.efectiva ⟨true, false⟩ := by decide
example : ¬ TutelaJudicial.efectiva ⟨true, true⟩ := by decide
example : ¬ TutelaJudicial.efectiva ⟨false, false⟩ := by decide

/-- El art. 24.1 no admite la indefensión «en ningún caso»: con indefensión no hay tutela
efectiva. -/
theorem con_indefension_no_hay_tutela (t : TutelaJudicial) (h : t.indefension = true) :
    ¬ t.efectiva := by
  simp [TutelaJudicial.efectiva, h]

/-- [CE 24.2] Garantías que enumera el primer párrafo del precepto. -/
inductive GarantiaProcesal where
  | juezOrdinarioPredeterminadoPorLaLey
  | defensaYAsistenciaDeLetrado
  | informacionDeLaAcusacion
  | procesoPublico
  | procesoSinDilacionesIndebidas
  | todasLasGarantias
  | mediosDePruebaPertinentes
  | noDeclararContraSiMismo
  | noConfesarseCulpable
  | presuncionDeInocencia
  deriving Repr, DecidableEq

/-- [CE 24.2] Clase de proceso a que se refiere el apartado: el penal, el administrativo sancionador y el
que no es sancionador. Las garantías del primer párrafo no se exigen por igual a todas: el proceso
sancionador —penal o administrativo— ha de reunir, además de las comunes, las que el Tribunal liga a la
imputación y a la prueba de cargo, y las dos que el texto enuncia con sus propias palabras —el juez
ordinario predeterminado por la ley y el proceso público— corresponden al proceso penal, porque el
expediente administrativo no se sustancia ante un juez ni se celebra en audiencia pública (SSTC 22/1990,
FJ 4; 76/1990, FJ 8.a; 2/1987, FJ 6; 2/2003, FJ 9). -/
inductive TipoProceso where
  /-- Proceso penal. -/
  | penal
  /-- Expediente administrativo sancionador. -/
  | administrativoSancionador
  /-- Cualquier otro proceso: civil, laboral, contencioso-administrativo, de jurisdicción voluntaria. -/
  | noSancionador
  deriving Repr, DecidableEq

/-- [CE 24.2] Garantías que el apartado exige a todo proceso, sancionador o no. El Tribunal exige el
derecho de defensa y el resto de las garantías procesales también fuera del proceso penal: STC
13/1981, de 22 de abril (ECLI:ES:TC:1981:13), en cada fase de un expediente civil de jurisdicción
voluntaria. -/
def garantiasComunes : List GarantiaProcesal :=
  [ .defensaYAsistenciaDeLetrado, .procesoSinDilacionesIndebidas, .todasLasGarantias,
    .mediosDePruebaPertinentes ]

/-- [CE 24.2] Garantías que el texto enuncia y que el Tribunal exige al proceso penal, pero no al
expediente administrativo sancionador: el juez ordinario predeterminado por la ley y el proceso público,
que la Administración no celebra (SSTC 22/1990, FJ 4, y 2/2003, FJ 9). -/
def garantiasDelProcesoPenal : List GarantiaProcesal :=
  [ .juezOrdinarioPredeterminadoPorLaLey, .procesoPublico ]

/-- [CE 24.2] Garantías propias del proceso sancionador, que el Tribunal ha extendido del proceso
penal al administrativo sancionador: ser informado de la acusación (STC 225/1988, de 28 de
noviembre, BOE-T-1988-29173, en el juicio de faltas), no declarar contra sí mismo (STC 197/1995, de
21 de diciembre, BOE-T-1996-1494, en el ejercicio de la potestad sancionadora de la Administración),
no confesarse culpable y presunción de inocencia (STC 110/1984, de 26 de noviembre,
BOE-T-1984-27951, que pone en la Inspección la carga de probar los hechos imputados). -/
def garantiasSancionadoras : List GarantiaProcesal :=
  [ .informacionDeLaAcusacion, .noDeclararContraSiMismo, .noConfesarseCulpable,
    .presuncionDeInocencia ]

/-- [CE 24.2] Garantías que el apartado exige según la clase de proceso. -/
def garantiasExigibles : TipoProceso → List GarantiaProcesal
  | .penal => garantiasDelProcesoPenal ++ garantiasComunes ++ garantiasSancionadoras
  | .administrativoSancionador => garantiasComunes ++ garantiasSancionadoras
  | .noSancionador => garantiasComunes

/-- [CE 24.2] Todas las garantías que el precepto enumera, que son las que se exigen al proceso penal. -/
def garantiasDelProceso : List GarantiaProcesal :=
  garantiasExigibles .penal

/-- [CE 24.2] El proceso se ajusta al precepto si reúne las garantías que su clase exige. -/
def ProcesoConTodasLasGarantias (tipo : TipoProceso) (reunidas : List GarantiaProcesal) : Prop :=
  (garantiasExigibles tipo).all (fun g => reunidas.contains g) = true

instance (tipo : TipoProceso) (reunidas : List GarantiaProcesal) :
    Decidable (ProcesoConTodasLasGarantias tipo reunidas) :=
  inferInstanceAs (Decidable (_ = _))

example : ProcesoConTodasLasGarantias .penal garantiasDelProceso := by decide
example : ¬ ProcesoConTodasLasGarantias .penal
    (garantiasDelProceso.erase .presuncionDeInocencia) := by decide
example : ¬ ProcesoConTodasLasGarantias .penal
    (garantiasDelProceso.erase .juezOrdinarioPredeterminadoPorLaLey) := by decide
example : ¬ ProcesoConTodasLasGarantias .penal
    (garantiasDelProceso.erase .noDeclararContraSiMismo) := by decide
example : ¬ ProcesoConTodasLasGarantias .penal [] := by decide
example : ProcesoConTodasLasGarantias .noSancionador garantiasComunes := by decide
example : ¬ ProcesoConTodasLasGarantias .noSancionador
    (garantiasComunes.erase .defensaYAsistenciaDeLetrado) := by decide
example : ¬ ProcesoConTodasLasGarantias .penal garantiasComunes := by decide
/-- El expediente administrativo sancionador cumple el apartado sin juez ordinario ni proceso público:
las dos son garantías del proceso penal (SSTC 22/1990, FJ 4, y 2/2003, FJ 9). -/
example : ProcesoConTodasLasGarantias .administrativoSancionador
    (garantiasComunes ++ garantiasSancionadoras) := by decide
/-- Y le sigue faltando el expediente que no observe la presunción de inocencia. -/
example : ¬ ProcesoConTodasLasGarantias .administrativoSancionador
    ((garantiasComunes ++ garantiasSancionadoras).erase .presuncionDeInocencia) := by decide

/-- Suprimir la presunción de inocencia basta para que el proceso penal no reúna las garantías
del art. 24.2. -/
theorem sin_presuncion_de_inocencia :
    ¬ ProcesoConTodasLasGarantias .penal
      (garantiasDelProceso.erase .presuncionDeInocencia) := by decide

/-- [CE 24.2] La exigencia depende de la clase de proceso: reunir solo las garantías comunes cumple
el apartado si el proceso no es sancionador y no lo cumple si es penal. -/
theorem garantias_segun_la_clase_de_proceso (reunidas : List GarantiaProcesal)
    (h : reunidas = garantiasComunes) :
    ProcesoConTodasLasGarantias .noSancionador reunidas ∧
      ¬ ProcesoConTodasLasGarantias .penal reunidas := by
  subst h
  decide

/-- El proceso administrativo sancionador no exige juez ordinario ni proceso público: el expediente que
reúne las garantías comunes y las sancionadoras cumple el art. 24.2, mientras que al proceso penal le
faltan esas dos (SSTC 22/1990, FJ 4; 76/1990, FJ 8.a; 2/1987, FJ 6; 2/2003, FJ 9) ([CE 24.2]). -/
theorem el_expediente_no_necesita_juez_ordinario_ni_publicidad :
    ProcesoConTodasLasGarantias .administrativoSancionador
        (garantiasComunes ++ garantiasSancionadoras) ∧
      ¬ ProcesoConTodasLasGarantias .penal (garantiasComunes ++ garantiasSancionadoras) := by
  decide

/-- [CE 24.2] Párrafo segundo: la ley regulará los casos en que, por razón de parentesco o de secreto
profesional, no se estará obligado a declarar sobre hechos presuntamente delictivos. El precepto es
una remisión: no establece un deber general de declarar ni una exención automática. -/
structure ExencionDeDeclarar where
  /-- ¿Concurre parentesco de los que la ley contempla? -/
  porParentesco : Bool := false
  /-- ¿Concurre secreto profesional de los que la ley contempla? -/
  porSecretoProfesional : Bool := false
  /-- ¿Ha regulado la ley ese caso? El apartado la remite a ella. -/
  reguladoPorLey : Bool := false
  deriving Repr, DecidableEq

/-- [CE 24.2] Lo único que la Constitución fija es la remisión: hay exención constitucionalmente
prevista cuando la ley ha regulado el caso y concurre el parentesco o el secreto profesional que ella
contempla. La Constitución no dice que sin ley no se esté obligado a declarar ni que la exención
alcance a cualquier parentesco o secreto: eso es lo que la ley ha de regular. -/
def ExencionDeDeclarar.prevista (e : ExencionDeDeclarar) : Prop :=
  e.reguladoPorLey = true ∧ (e.porParentesco = true ∨ e.porSecretoProfesional = true)

instance (e : ExencionDeDeclarar) : Decidable e.prevista :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ExencionDeDeclarar.prevista ⟨true, false, true⟩ := by decide
example : ExencionDeDeclarar.prevista ⟨false, true, true⟩ := by decide
example : ¬ ExencionDeDeclarar.prevista ⟨true, false, false⟩ := by decide
example : ¬ ExencionDeDeclarar.prevista ⟨false, false, true⟩ := by decide

/-- Sin ley que regule el caso, el art. 24.2 no contiene una exención: la remite a la ley. No se
sigue de ahí ningún deber de declarar, que la Constitución no impone ([CE 24.2]). -/
theorem sin_ley_no_hay_exencion_prevista (e : ExencionDeDeclarar)
    (h : e.reguladoPorLey = false) : ¬ e.prevista := by
  simp [ExencionDeDeclarar.prevista, h]

/-- Fuera del parentesco y del secreto profesional que la ley contemple no hay exención que el
apartado ampare, aunque la ley haya regulado el caso ([CE 24.2]). -/
theorem sin_titulo_de_exencion (e : ExencionDeDeclarar) (hp : e.porParentesco = false)
    (hs : e.porSecretoProfesional = false) : ¬ e.prevista := by
  simp [ExencionDeDeclarar.prevista, hp, hs]

/-- [CE 24.1] Tutela judicial efectiva. -/
def tutelaJudicialEfectiva : Derecho :=
  { nombre := "Tutela efectiva de jueces y tribunales", articulo := 24, apartado := some 1,
    clase := .derecho, titular := .todos }

/-- [CE 24.2] Garantías del proceso debido. -/
def garantiasProcesales : Derecho :=
  { nombre := "Juez ordinario y garantías del proceso", articulo := 24, apartado := some 2,
    clase := .derecho, titular := .todos }

/-! ## Art. 25. Legalidad sancionadora -/

/-- [CE 25.1] Clase de ilícito en el momento de producirse la acción u omisión. -/
inductive ClaseDeIlicito where
  | delito
  | falta
  | infraccionAdministrativa
  /-- El hecho no constituía delito, falta ni infracción administrativa entonces. -/
  | hechoNoTipificado
  deriving Repr, DecidableEq

/-- [CE 25.1] Un hecho y sus dos calificaciones: la de la legislación vigente cuando se produjo y la
de la norma con la que se pretende sancionarlo. -/
structure HechoSancionable where
  /-- Calificación «según la legislación vigente en aquel momento». -/
  alCometerse : ClaseDeIlicito := .hechoNoTipificado
  /-- Calificación según la norma posterior. -/
  posterior : ClaseDeIlicito := .hechoNoTipificado
  /-- ¿La describía una ley cuando se cometió? El apartado remite a la «legislación vigente», que es
  ley, y un reglamento por sí solo no tipifica. Por defecto `true`: el supuesto no afirma que falte la
  ley. -/
  tipificadaPorLey : Bool := true
  deriving Repr, DecidableEq

/-- [CE 25.1] Sólo puede sancionarse lo que ya era delito, falta o infracción administrativa cuando se
produjo y lo tipificaba una ley; la calificación de la ley posterior no interviene.

Interpretación: la «legislación vigente» del apartado es una reserva de ley en materia sancionadora:
la tipificación y la sanción son de la ley, y el reglamento sólo colabora en los detalles, sin
regulación independiente ni claramente subordinada a la ley.
Caso: una orden ministerial tipifica el impago de una tasa y fija su sanción sin que ninguna ley lo
prevea: con el modelo el hecho no es sancionable (`tipificadaPorLey := false`); si la ley creara la
infracción y la orden sólo concretara el importe, sí lo sería.
Fuente: STC 133/1987, de 21 de julio, FJ 4 (https://www.boe.es/diario_boe/txt.php?id=BOE-T-1987-18633):
el principio de legalidad del art. 25.1 exige la existencia de una ley (*lex scripta*); STC 101/1988,
de 8 de junio, FJ 3 (https://www.boe.es/diario_boe/txt.php?id=BOE-T-1988-16004): «legislación vigente»
expresa una reserva de ley sancionadora y prohíbe la remisión al reglamento «que haga posible una
regulación independiente y no claramente subordinada a la Ley», pero no impide «la colaboración
reglamentaria en la normativa sancionadora» (STC 3/1988, de 21 de enero). -/
def HechoSancionable.sancionable (h : HechoSancionable) : Prop :=
  h.alCometerse ≠ .hechoNoTipificado ∧ h.tipificadaPorLey = true

instance (h : HechoSancionable) : Decidable h.sancionable :=
  inferInstanceAs (Decidable (_ ∧ _))

example : HechoSancionable.sancionable { alCometerse := .delito } := by decide
example : HechoSancionable.sancionable { alCometerse := .infraccionAdministrativa } := by decide
example : ¬ HechoSancionable.sancionable { alCometerse := .delito, tipificadaPorLey := false } := by
  decide
example : ¬ HechoSancionable.sancionable {} := by decide

/-- Lo que no era delito, falta ni infracción administrativa al producirse no puede sancionarse
después, aunque la ley posterior lo tipifique: el art. 25.1 prohíbe la retroactividad de lo
desfavorable y la calificación posterior no cuenta ([CE 25.1]). -/
theorem hecho_no_tipificado_no_sancionable (h : HechoSancionable)
    (ha : h.alCometerse = .hechoNoTipificado) : ¬ h.sancionable := by
  simp [HechoSancionable.sancionable, ha]

/-- Lo que sólo describe un reglamento no puede sancionarse: el apartado remite a la «legislación
vigente», que es ley, y el reglamento no tipifica por sí solo ([CE 25.1]). -/
theorem reglamento_no_tipifica (h : HechoSancionable) (hl : h.tipificadaPorLey = false) :
    ¬ h.sancionable := by
  simp [HechoSancionable.sancionable, hl]

/-- [CE 25.2] Pena privativa de libertad o medida de seguridad: el apartado sujeta las dos a la
orientación hacia la reeducación y la reinserción social y les prohíbe consistir en trabajos forzados. -/
structure PenaPrivativaDeLibertad where
  orientadaAReeducacionYReinsercionSocial : Bool
  trabajosForzados : Bool
  /-- ¿Es una medida de seguridad y no una pena? El apartado alcanza a las dos. -/
  esMedidaDeSeguridad : Bool := false
  deriving Repr, DecidableEq

/-- [CE 25.2] -/
def PenaPrivativaDeLibertad.conforme (p : PenaPrivativaDeLibertad) : Prop :=
  p.orientadaAReeducacionYReinsercionSocial = true ∧ p.trabajosForzados = false

instance (p : PenaPrivativaDeLibertad) : Decidable p.conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : PenaPrivativaDeLibertad.conforme ⟨true, false, false⟩ := by decide
example : ¬ PenaPrivativaDeLibertad.conforme ⟨true, true, false⟩ := by decide
example : ¬ PenaPrivativaDeLibertad.conforme ⟨false, false, false⟩ := by decide
example : ¬ PenaPrivativaDeLibertad.conforme ⟨false, false, true⟩ := by decide
example : ¬ PenaPrivativaDeLibertad.conforme ⟨true, true, true⟩ := by decide

/-- El art. 25.2 prohíbe que una pena privativa de libertad consista en trabajos forzados. -/
theorem trabajos_forzados_prohibidos (p : PenaPrivativaDeLibertad) (h : p.trabajosForzados = true) :
    ¬ p.conforme := by
  simp [PenaPrivativaDeLibertad.conforme, h]

/-- [CE 25.2] Derechos del condenado a prisión: los fundamentales del Capítulo, que se tienen salvo los
límites expresos, y los cuatro que el último inciso reconoce «en todo caso». -/
inductive DerechoDelCondenado where
  /-- Los derechos fundamentales de este Capítulo, con la excepción de los límites del apartado. -/
  | derechosFundamentalesDelCapitulo
  | trabajoRemunerado
  | beneficiosDeLaSeguridadSocial
  | accesoALaCultura
  | desarrolloIntegralDeSuPersonalidad
  deriving Repr, DecidableEq

/-- [CE 25.2] ¿Cabe limitar ese derecho por el contenido del fallo condenatorio, el sentido de la pena
o la ley penitenciaria? Sólo los derechos fundamentales del Capítulo, que son los únicos a los que el
apartado pone esa excepción; los cuatro del último inciso se tienen «en todo caso». -/
def DerechoDelCondenado.limitable : DerechoDelCondenado → Prop
  | .derechosFundamentalesDelCapitulo => True
  | _ => False

instance : DecidablePred DerechoDelCondenado.limitable := fun d => by
  cases d <;> simp only [DerechoDelCondenado.limitable] <;> infer_instance

example : DerechoDelCondenado.limitable .derechosFundamentalesDelCapitulo := by decide
example : ¬ DerechoDelCondenado.limitable .trabajoRemunerado := by decide
example : ¬ DerechoDelCondenado.limitable .beneficiosDeLaSeguridadSocial := by decide
example : ¬ DerechoDelCondenado.limitable .accesoALaCultura := by decide
example : ¬ DerechoDelCondenado.limitable .desarrolloIntegralDeSuPersonalidad := by decide

/-- El trabajo remunerado, los beneficios de la Seguridad Social, el acceso a la cultura y el desarrollo
integral de la personalidad se tienen «en todo caso»: no los alcanza ninguno de los límites del
apartado ([CE 25.2]). -/
theorem los_derechos_en_todo_caso_no_son_limitables (d : DerechoDelCondenado)
    (h : d ≠ .derechosFundamentalesDelCapitulo) : ¬ d.limitable := by
  cases d <;> simp_all [DerechoDelCondenado.limitable]

/-- [CE 25.2] Límites que el precepto admite a los derechos fundamentales del condenado que cumple
prisión. -/
inductive LimiteALosDerechosDelCondenado where
  | contenidoDelFalloCondenatorio
  | sentidoDeLaPena
  | leyPenitenciaria
  /-- Cualquier otro límite (una instrucción administrativa, una costumbre penitenciaria...). -/
  | otroLimite
  deriving Repr, DecidableEq

/-- [CE 25.2] La lista de límites es cerrada: fuera de esos tres títulos el condenado goza de los
derechos del capítulo. -/
def LimiteALosDerechosDelCondenado.admite : LimiteALosDerechosDelCondenado → Prop
  | .otroLimite => False
  | _ => True

instance : DecidablePred LimiteALosDerechosDelCondenado.admite := fun l => by
  cases l <;> simp only [LimiteALosDerechosDelCondenado.admite] <;> infer_instance

example : LimiteALosDerechosDelCondenado.admite .leyPenitenciaria := by decide
example : ¬ LimiteALosDerechosDelCondenado.admite .otroLimite := by decide

/-- Un límite a los derechos del condenado que no venga del fallo, del sentido de la pena o de la ley
penitenciaria no está amparado por el art. 25.2. -/
theorem limite_no_previsto (l : LimiteALosDerechosDelCondenado) (h : l = .otroLimite) :
    ¬ l.admite := by
  rw [h]; decide

/-- [CE 25.3] Sanción impuesta por la Administración. -/
structure SancionAdministrativa where
  /-- La sanción implica privación de libertad directa. -/
  privacionDeLibertad : Bool
  /-- La privación de libertad se impone subsidiariamente, por impago (arresto sustitutorio). -/
  privacionSubsidiaria : Bool
  /-- ¿La impone la Administración civil? El apartado 3 no alcanza a la Administración militar. -/
  administracionCivil : Bool := true
  deriving Repr, DecidableEq

/-- [CE 25.3] La Administración civil no puede imponer sanciones que, directa o subsidiariamente,
impliquen privación de libertad; la Administración militar queda fuera del apartado. Criterio del
módulo: `Criterios.arrestoSustitutorioProhibido` decide si el arresto sustitutorio por impago de multa
cae en el «subsidiariamente». -/
def SancionAdministrativa.admisible (s : SancionAdministrativa) (c : Criterios := {}) : Prop :=
  s.administracionCivil = false ∨
    (s.privacionDeLibertad = false ∧
      (c.arrestoSustitutorioProhibido = false ∨ s.privacionSubsidiaria = false))

instance (s : SancionAdministrativa) (c : Criterios) : Decidable (s.admisible c) := by
  unfold SancionAdministrativa.admisible; infer_instance

example : SancionAdministrativa.admisible ⟨false, false, true⟩ := by decide
example : ¬ SancionAdministrativa.admisible ⟨true, false, true⟩ := by decide
example : ¬ SancionAdministrativa.admisible ⟨false, true, true⟩ := by decide
example : SancionAdministrativa.admisible ⟨true, true, false⟩ := by decide
example : SancionAdministrativa.admisible ⟨false, true, true⟩
    { arrestoSustitutorioProhibido := false } := by decide

/-- La llamada «multa con arresto sustitutorio» es una sanción administrativa con privación de
libertad subsidiaria: con la lectura adoptada por defecto, el art. 25.3 la prohíbe ([CE 25.3]). -/
theorem arresto_sustitutorio_prohibido (s : SancionAdministrativa)
    (hc : s.administracionCivil = true) (h : s.privacionSubsidiaria = true) :
    ¬ s.admisible { arrestoSustitutorioProhibido := true } := by
  simp [SancionAdministrativa.admisible, hc, h]

/-- Con la otra lectura del «subsidiariamente», la misma multa con arresto sustitutorio sería
admisible: la diferencia la marca el criterio, no el texto ([CE 25.3]). -/
example : SancionAdministrativa.admisible ⟨false, true, true⟩
    { arrestoSustitutorioProhibido := false } := by decide

/-- El apartado 3 se dirige a la Administración civil: la militar queda fuera y sus sanciones con
privación de libertad no las prohíbe este precepto, con cualquiera de las lecturas del
«subsidiariamente» ([CE 25.3]). -/
theorem la_administracion_militar_queda_fuera (c : Criterios) (s : SancionAdministrativa)
    (hc : s.administracionCivil = false) : s.admisible c := by
  simp [SancionAdministrativa.admisible, hc]

/-- [CE 25.1] Legalidad sancionadora: nadie es condenado por lo que no era ilícito al cometerse. -/
def legalidadSancionadora : Derecho :=
  { nombre := "Legalidad sancionadora", articulo := 25, apartado := some 1, clase := .derecho,
    titular := .todos }

/-- [CE 25.2] Derechos del condenado a pena de prisión. -/
def derechosDelCondenado : Derecho :=
  { nombre := "Derechos del condenado a pena de prisión", articulo := 25, apartado := some 2,
    clase := .derecho, titular := .todos }

/-! ## Art. 26. Tribunales de Honor -/

/-- [CE 26] Ámbito en que se plantea la existencia de un Tribunal de Honor. -/
inductive AmbitoDelTribunalDeHonor where
  /-- Administración civil. -/
  | administracionCivil
  /-- Organizaciones profesionales. -/
  | organizacionesProfesionales
  /-- Administración militar. -/
  | administracionMilitar
  deriving Repr, DecidableEq

/-- [CE 26] ¿Prohíbe el art. 26 el Tribunal de Honor en ese ámbito? `none` cuando el precepto no se
pronuncia: el Tribunal de Honor en la Administración militar no queda ni prohibido ni autorizado por
este artículo, y del silencio no se sigue un permiso. -/
def prohibeTribunalDeHonor : AmbitoDelTribunalDeHonor → Option Bool
  | .administracionCivil => some true
  | .organizacionesProfesionales => some true
  | .administracionMilitar => none

/-- [CE 26] Un Tribunal de Honor está prohibido por el precepto cuando su ámbito es alguno de los que
el artículo nombra. -/
def AmbitoDelTribunalDeHonor.prohibido (a : AmbitoDelTribunalDeHonor) : Prop :=
  prohibeTribunalDeHonor a = some true

instance (a : AmbitoDelTribunalDeHonor) : Decidable a.prohibido :=
  inferInstanceAs (Decidable (_ = _))

example : AmbitoDelTribunalDeHonor.prohibido .administracionCivil := by decide
example : AmbitoDelTribunalDeHonor.prohibido .organizacionesProfesionales := by decide
example : ¬ AmbitoDelTribunalDeHonor.prohibido .administracionMilitar := by decide

/-- En la Administración civil no cabe Tribunal de Honor (art. 26). -/
theorem tribunales_de_honor_civiles_prohibidos :
    AmbitoDelTribunalDeHonor.prohibido .administracionCivil := by decide

/-- En las organizaciones profesionales tampoco. -/
theorem tribunales_de_honor_profesionales_prohibidos :
    AmbitoDelTribunalDeHonor.prohibido .organizacionesProfesionales := by decide

/-- El art. 26 guarda silencio sobre el ámbito militar: el modelo no le aplica la prohibición ni la
descarta, y lo registra como no pronunciado. -/
theorem el_texto_calla_sobre_lo_militar :
    prohibeTribunalDeHonor .administracionMilitar = none := by decide

/-- [CE 26] La prohibición del Tribunal de Honor en el ámbito militar no viene del art. 26, que calla,
sino de la ley que lo desarrolla: la LO 5/2005, de la Defensa Nacional, art. 21.2, lo prohíbe
expresamente en ese ámbito. -/
def prohibidoPorLeyDeDesarrollo : AmbitoDelTribunalDeHonor → Prop
  | .administracionMilitar => True
  | _ => False

instance : DecidablePred prohibidoPorLeyDeDesarrollo := fun a => by
  cases a <;> simp only [prohibidoPorLeyDeDesarrollo] <;> infer_instance

example : prohibidoPorLeyDeDesarrollo .administracionMilitar := by decide
example : ¬ prohibidoPorLeyDeDesarrollo .administracionCivil := by decide

/-- Dos capas: el art. 26 prohíbe el Tribunal de Honor en la Administración civil y en las
organizaciones profesionales, y la LO 5/2005, art. 21.2, lo prohíbe en la Administración militar. Entre
las dos, ningún ámbito queda sin prohibición, aunque el art. 26 por sí solo no alcance al militar
([CE 26]). -/
theorem en_ningun_ambito_cabe_el_tribunal_de_honor (a : AmbitoDelTribunalDeHonor) :
    a.prohibido ∨ prohibidoPorLeyDeDesarrollo a := by
  cases a <;> decide

/-- El tribunal de honor militar que separa a un oficial no lo prohíbe el texto del art. 26, pero sí la
ley que lo desarrolla: la diferencia entre las dos capas cambia el resultado ([CE 26]). -/
theorem lo_militar_lo_prohibe_la_ley :
    ¬ AmbitoDelTribunalDeHonor.prohibido .administracionMilitar ∧
      prohibidoPorLeyDeDesarrollo .administracionMilitar := by
  decide

/-! ## Art. 27. Educación -/

/-- [CE 27.1] Derecho a la educación. El mismo apartado reconoce la libertad de enseñanza, que no se
modela con regla propia porque el texto no le fija condiciones. -/
def educacion : Derecho :=
  { nombre := "Educación", articulo := 27, apartado := some 1, clase := .derecho, titular := .todos }

/-- [CE 27.2] Fines de la educación: pleno desarrollo de la personalidad en el respeto a los
principios democráticos de convivencia y a los derechos y libertades fundamentales. -/
structure FinesDeLaEducacion where
  plenoDesarrolloDeLaPersonalidadHumana : Bool
  respetoALosPrincipiosDemocraticosDeConvivencia : Bool
  respetoALosDerechosYLibertadesFundamentales : Bool
  deriving Repr, DecidableEq

/-- [CE 27.2] -/
def FinesDeLaEducacion.conforme (f : FinesDeLaEducacion) : Prop :=
  f.plenoDesarrolloDeLaPersonalidadHumana = true ∧
  f.respetoALosPrincipiosDemocraticosDeConvivencia = true ∧
  f.respetoALosDerechosYLibertadesFundamentales = true

instance (f : FinesDeLaEducacion) : Decidable f.conforme := by
  unfold FinesDeLaEducacion.conforme; infer_instance

example : FinesDeLaEducacion.conforme ⟨true, true, true⟩ := by decide
example : ¬ FinesDeLaEducacion.conforme ⟨true, true, false⟩ := by decide
example : ¬ FinesDeLaEducacion.conforme ⟨true, false, true⟩ := by decide

/-- Una educación que no respete los principios democráticos de convivencia no cumple el art. 27.2. -/
theorem sin_principios_democraticos (f : FinesDeLaEducacion)
    (h : f.respetoALosPrincipiosDemocraticosDeConvivencia = false) : ¬ f.conforme := by
  simp [FinesDeLaEducacion.conforme, h]

/-- [CE 27.3] Derecho de los padres a que sus hijos reciban la formación religiosa y moral que esté de
acuerdo con sus propias convicciones. -/
def formacionReligiosaYmoralDeLosHijos : Derecho :=
  { nombre := "Formación religiosa y moral de los hijos conforme a las convicciones de los padres",
    articulo := 27, apartado := some 3, clase := .derecho, titular := .padres }

/-- [CE 27.4] Enseñanza básica: obligatoria y gratuita.

Interpretación: la gratuidad del apartado no alcanza a cualquier centro, sino a la enseñanza básica que
se cursa en centros sostenidos con fondos públicos. El apartado 4 se lee con el 27.7, que habla de
«todos los centros sostenidos por la Administración con fondos públicos», y la Sinopsis recoge que el
derecho a la gratuidad «no comprende la gratuidad educativa en cualesquiera centros privados». Por eso
el modelo separa la obligatoriedad, que no admite excepción, de la gratuidad, que se exige sólo cuando
el centro se sostiene con fondos públicos.
Caso: un centro privado no concertado que cobra la cuota de un alumno de enseñanza básica es conforme:
la enseñanza es obligatoria y el centro no recibe fondos públicos. Un colegio público que cobra por la
enseñanza básica, no.
Fuente: Sinopsis del art. 27 (https://constitucion.congreso.es/detalle-articulo?numero=27), que recoge
la STC 86/1985: «el derecho a la educación gratuita en la enseñanza básica no comprende el derecho a la
gratuidad educativa en cualesquiera centros privados, porque los recursos públicos no han de acudir,
incondicionalmente, allá donde vayan las preferencias individuales»; CE 27.4 y 27.7. -/
structure EnsenanzaBasica where
  obligatoria : Bool
  gratuita : Bool
  /-- El centro se sostiene con la Administración y fondos públicos, que es el supuesto en que el
  apartado exige la gratuidad. -/
  sostenidaConFondosPublicos : Bool := true
  deriving Repr, DecidableEq

/-- [CE 27.4] La enseñanza básica es obligatoria y gratuita en los centros sostenidos con fondos
públicos; en los demás, la gratuidad no es exigible. -/
def EnsenanzaBasica.conforme (e : EnsenanzaBasica) : Prop :=
  e.obligatoria = true ∧ (e.gratuita = true ∨ e.sostenidaConFondosPublicos = false)

instance (e : EnsenanzaBasica) : Decidable e.conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : EnsenanzaBasica.conforme ⟨true, true, true⟩ := by decide
/-- El centro privado no concertado que cobra la cuota es conforme: no recibe fondos públicos. -/
example : EnsenanzaBasica.conforme ⟨true, false, false⟩ := by decide
example : ¬ EnsenanzaBasica.conforme ⟨true, false, true⟩ := by decide
example : ¬ EnsenanzaBasica.conforme ⟨false, true, true⟩ := by decide

/-- Un centro sostenido con fondos públicos que cobra la enseñanza básica incumple el art. 27.4:
la gratuidad no es una opción cuando la enseñanza se paga con dinero público. -/
theorem centro_publico_que_cobra_incumple (e : EnsenanzaBasica)
    (hSostenida : e.sostenidaConFondosPublicos = true) (hCobra : e.gratuita = false) :
    ¬ e.conforme := by
  simp [EnsenanzaBasica.conforme, hSostenida, hCobra]

/-- [CE 27.4] La enseñanza básica es obligatoria. -/
theorem ensenanza_basica_no_obligatoria (e : EnsenanzaBasica) (h : e.obligatoria = false) :
    ¬ e.conforme := by
  simp [EnsenanzaBasica.conforme, h]

/-- [CE 27.6] Libertad de creación de centros docentes dentro del respeto a los principios
constitucionales. El titular de la libertad son «las personas físicas y jurídicas», que el catálogo
registra en `Titular.personasFisicasYJuridicas`: la condición que el precepto pone al centro es una
sola, el respeto a los principios constitucionales, y no hay en el texto nada que excluya a los centros
de creación pública. -/
structure CreacionDeCentros where
  respetaLosPrincipiosConstitucionales : Bool
  deriving Repr, DecidableEq

/-- [CE 27.6] Un centro docente es conforme con el apartado si respeta los principios
constitucionales, sea de titularidad privada o pública. -/
def CreacionDeCentros.conforme (c : CreacionDeCentros) : Prop :=
  c.respetaLosPrincipiosConstitucionales = true

instance (c : CreacionDeCentros) : Decidable c.conforme :=
  inferInstanceAs (Decidable (_ = _))

example : CreacionDeCentros.conforme ⟨true⟩ := by decide
example : ¬ CreacionDeCentros.conforme ⟨false⟩ := by decide

/-- La libertad de creación de centros no ampara a quien no respeta los principios constitucionales
(art. 27.6). -/
theorem centro_sin_principios (c : CreacionDeCentros)
    (h : c.respetaLosPrincipiosConstitucionales = false) : ¬ c.conforme := by
  simp [CreacionDeCentros.conforme, h]

/-- [CE 27.7] Intervención de la comunidad educativa en el control y gestión de los centros sostenidos
con fondos públicos.

Interpretación: el apartado nombra a tres sujetos —los profesores, los padres y, «en su caso», los
alumnos— pero remite a la ley los «términos» de la intervención, de modo que el modelo no fija forma
alguna de participación ni exige que la intervención sea decisoria. Lo que comprueba es el mínimo que el
texto no deja a la ley: en los centros sostenidos con fondos públicos intervienen los profesores y los
padres. La intervención de los alumnos queda como campo que la ley decide, porque el propio apartado la
condiciona con «en su caso».
Caso: un centro concertado cuyo consejo escolar lo forman sólo los profesores y la dirección, sin
representación de los padres, no cumple el apartado; el mismo centro con profesores y padres en el
consejo sí lo cumple, aunque en él no participen los alumnos. Un centro privado no concertado queda
fuera del precepto y puede organizarse sin esa intervención.
Fuente: CE 27.7; Sinopsis del art. 27 (https://constitucion.congreso.es/detalle-articulo?numero=27),
que describe el apartado como especificación del art. 9.2 —participación de todos los ciudadanos— y
señala que la LOE lo desarrolla al regular, en el capítulo III del título V, los órganos de gobierno de
los centros públicos; LO 2/2006, de 3 de mayo, de Educación, título V, capítulo III. -/
structure IntervencionEnCentro where
  /-- El centro se sostiene con la Administración y fondos públicos. -/
  sostenidoConFondosPublicos : Bool := true
  /-- Los profesores intervienen en el control y gestión. -/
  profesores : Bool := false
  /-- Los padres intervienen en el control y gestión. -/
  padres : Bool := false
  /-- Los alumnos intervienen: el apartado lo deja «en su caso», a lo que la ley establezca. -/
  alumnos : Bool := false
  deriving Repr, DecidableEq

/-- [CE 27.7] En los centros sostenidos con fondos públicos intervienen los profesores y los padres; los
centros no sostenidos con fondos públicos quedan fuera del precepto. -/
def IntervencionEnCentro.respetaElMinimo (i : IntervencionEnCentro) : Prop :=
  i.sostenidoConFondosPublicos = false ∨ (i.profesores = true ∧ i.padres = true)

instance (i : IntervencionEnCentro) : Decidable i.respetaElMinimo :=
  inferInstanceAs (Decidable (_ ∨ _))

example : IntervencionEnCentro.respetaElMinimo ⟨true, true, true, false⟩ := by decide
/-- El centro privado no concertado queda fuera del apartado y no necesita esa intervención. -/
example : IntervencionEnCentro.respetaElMinimo ⟨false, false, false, false⟩ := by decide
example : ¬ IntervencionEnCentro.respetaElMinimo ⟨true, true, false, true⟩ := by decide
example : ¬ IntervencionEnCentro.respetaElMinimo ⟨true, false, true, true⟩ := by decide

/-- En un centro sostenido con fondos públicos, dejar fuera a los padres del control y gestión incumple
el art. 27.7: la participación de los alumnos es eventual, la de los padres no. -/
theorem centro_sostenido_sin_padres (i : IntervencionEnCentro)
    (hSostenido : i.sostenidoConFondosPublicos = true) (hPadres : i.padres = false) :
    ¬ i.respetaElMinimo := by
  simp [IntervencionEnCentro.respetaElMinimo, hSostenido, hPadres]

/-- [CE 27.10] Autonomía de las Universidades, en los términos que establezca la ley.

Interpretación: la autonomía es una garantía institucional con un contenido esencial que la ley no puede
vaciar. El precepto la reconoce en la Sección 1.ª y la somete a los «términos» que fije la ley, pero el
Tribunal Constitucional advierte que derecho fundamental y garantía institucional no son categorías
incompatibles y ancla la autonomía en la libertad académica: la ley que la desarrolle la ordena, no la
configura a su arbitrio, y no puede suprimir el núcleo que la hace reconocible —el autogobierno y la
libertad de organización de la Universidad—. El modelo registra el derecho y su titular sin llevar el
contenido esencial, que no se puede medir con un dato booleano.
Caso: una ley autonómica que reservara al Gobierno de la Comunidad el nombramiento del rector y la
aprobación de los planes de estudio, dejando a la Universidad sin capacidad de autogobierno, rebasaría
los «términos» del apartado; una ley que fije el régimen de los departamentos sin tocar el autogobierno,
no.
Fuente: STC 26/1987, de 27 de febrero, FJ 4 (https://www.boe.es/buscar/doc.php?id=BOE-T-1987-7417), que
descarta oponer derecho fundamental y garantía institucional y define la autonomía como «la dimensión
institucional de la libertad académica que garantiza y completa su dimensión individual», según la
Sinopsis del art. 27 (https://constitucion.congreso.es/detalle-articulo?numero=27); CE 27.10 y
149.1.30.ª, que reserva al Estado las «normas básicas para el desarrollo del artículo 27». -/
def autonomiaUniversitaria : Derecho :=
  { nombre := "Autonomía universitaria", articulo := 27, apartado := some 10, clase := .derecho,
    titular := .universidades }

/-! ## Art. 28. Sindicación y huelga -/

/-- [CE 28.1] Cuerpo al que pertenece quien quiere sindicarse.

Interpretación: la lista del apartado es cerrada. La ley sólo puede limitar o exceptuar el ejercicio de
la libertad sindical de las Fuerzas o Institutos armados y de los demás Cuerpos sometidos a disciplina
militar, y para los funcionarios públicos sólo puede regular las peculiaridades de su ejercicio. Jueces,
magistrados y fiscales no son ninguna de esas categorías, de modo que el art. 28.1 no autoriza a
excluirlos de la sindicación: la prohibición de pertenecer a un sindicato mientras se hallen en activo la
impone el art. 127.1, formalizado en `CE/TituloVI.lean`.
Caso: una ley que excluyera de la libertad sindical al personal estatutario de la sanidad no se ampararía
en el art. 28.1 —no es Fuerza o Instituto armado ni Cuerpo sometido a disciplina militar—, mientras que
excluir a un Instituto armado sí cabe; y la prohibición de que un Juez en activo pertenezca a un
sindicato no sale de este apartado, sino del art. 127.1.
Fuente: CE 28.1 y 127.1; Sinopsis del art. 28
(https://constitucion.congreso.es/detalle-articulo?numero=28): la titularidad del derecho «aparece ya
delimitada en el precepto» por la cláusula de las Fuerzas o Institutos armados y los Cuerpos sometidos a
disciplina militar, y «el artículo 127.1 es tajante» al excluir a Jueces, Magistrados y Fiscales de
partidos y sindicatos; `LeyEspanola/CE/TituloVI.lean` (`Situacion.Prohibida`). -/
inductive Cuerpo where
  | fuerzasOInstitutosArmados
  | cuerposSometidosADisciplinaMilitar
  /-- Funcionarios públicos. -/
  | funcionariosPublicos
  /-- Resto de los trabajadores. -/
  | trabajadoresOrdinarios
  deriving Repr, DecidableEq

/-- [CE 28.1] La ley podrá limitar o exceptuar la libertad sindical sólo para las Fuerzas o Institutos
armados y los demás cuerpos sometidos a disciplina militar. -/
def Cuerpo.admiteLimitacionOSuspension : Cuerpo → Prop
  | .fuerzasOInstitutosArmados | .cuerposSometidosADisciplinaMilitar => True
  | _ => False

instance : DecidablePred Cuerpo.admiteLimitacionOSuspension := fun c => by
  cases c <;> simp only [Cuerpo.admiteLimitacionOSuspension] <;> infer_instance

/-- [CE 28.1] Para los funcionarios públicos la ley sólo regulará «las peculiaridades de su
ejercicio»: puede modular el ejercicio, no limitar ni exceptuar el derecho. -/
def Cuerpo.admitePeculiaridades : Cuerpo → Prop
  | .fuerzasOInstitutosArmados | .cuerposSometidosADisciplinaMilitar | .funcionariosPublicos => True
  | .trabajadoresOrdinarios => False

instance : DecidablePred Cuerpo.admitePeculiaridades := fun c => by
  cases c <;> simp only [Cuerpo.admitePeculiaridades] <;> infer_instance

example : Cuerpo.admiteLimitacionOSuspension .fuerzasOInstitutosArmados := by decide
example : Cuerpo.admiteLimitacionOSuspension .cuerposSometidosADisciplinaMilitar := by decide
example : ¬ Cuerpo.admiteLimitacionOSuspension .funcionariosPublicos := by decide
example : ¬ Cuerpo.admiteLimitacionOSuspension .trabajadoresOrdinarios := by decide
example : Cuerpo.admitePeculiaridades .funcionariosPublicos := by decide
example : ¬ Cuerpo.admitePeculiaridades .trabajadoresOrdinarios := by decide

/-- Un funcionario público conserva la libertad sindical: el art. 28.1 permite regular sus
peculiaridades, no limitar ni exceptuar el derecho. -/
theorem funcionarios_conservan_libertad_sindical :
    ¬ Cuerpo.admiteLimitacionOSuspension .funcionariosPublicos := by decide

/-- [CE 28.1] Facultades que el apartado comprende en la libertad sindical, más la afiliación forzosa,
que el mismo apartado excluye («nadie podrá ser obligado a afiliarse a un sindicato»). -/
inductive FacultadSindical where
  | fundarSindicatos
  | afiliarseAlSindicatoDeSuEleccion
  | formarConfederaciones
  | fundarOrganizacionesSindicalesInternacionales
  | afiliarseAOrganizacionesSindicalesInternacionales
  /-- La afiliación forzosa. -/
  | afiliacionForzosa
  deriving Repr, DecidableEq

/-- [CE 28.1] Las cinco facultades que el apartado enumera se reconocen; la afiliación forzosa no. -/
def FacultadSindical.reconocida : FacultadSindical → Prop
  | .afiliacionForzosa => False
  | _ => True

instance : DecidablePred FacultadSindical.reconocida := fun f => by
  cases f <;> simp only [FacultadSindical.reconocida] <;> infer_instance

example : FacultadSindical.reconocida .fundarSindicatos := by decide
example : FacultadSindical.reconocida .afiliarseAlSindicatoDeSuEleccion := by decide
example : FacultadSindical.reconocida .formarConfederaciones := by decide
example : ¬ FacultadSindical.reconocida .afiliacionForzosa := by decide

/-- La afiliación obligatoria a un sindicato no forma parte de la libertad sindical: el art. 28.1 la
excluye expresamente ([CE 28.1]). -/
theorem afiliacion_obligatoria_prohibida (f : FacultadSindical)
    (h : f = .afiliacionForzosa) : ¬ f.reconocida := by
  rw [h]; decide

/-- Las cinco facultades que el art. 28.1 enumera —fundar sindicatos, afiliarse al de su elección y
formar confederaciones y organizaciones sindicales internacionales o afiliarse a ellas— se reconocen
todas ([CE 28.1]). -/
theorem el_contenido_de_la_libertad_sindical :
    FacultadSindical.reconocida .fundarSindicatos ∧
      FacultadSindical.reconocida .afiliarseAlSindicatoDeSuEleccion ∧
      FacultadSindical.reconocida .formarConfederaciones ∧
      FacultadSindical.reconocida .fundarOrganizacionesSindicalesInternacionales ∧
      FacultadSindical.reconocida .afiliarseAOrganizacionesSindicalesInternacionales := by
  decide

/-- [CE 28.2] La ley que regule la huelga debe establecer garantías para el mantenimiento de los
servicios esenciales de la comunidad.

Interpretación: el apartado manda dos cosas a la norma que regule el ejercicio del derecho: que sea ley
orgánica y que establezca las garantías. La reserva no la dice el art. 28.2, que habla de «la ley» sin
calificarla: sale del art. 81.1, porque el derecho de huelga es un derecho fundamental de la Sección 1.ª
del Capítulo segundo y su desarrollo corresponde a la ley orgánica, como el propio Tribunal declara de la
materia al enjuiciar su regulación preconstitucional. Cuáles sean los servicios esenciales y qué
garantías basten queda a la ley: el texto no fija catálogo de servicios ni cuota de actividad, de modo
que el modelo comprueba la clase de norma y que la garantía exista, no su contenido.
Caso: una ley ordinaria que garantice el mantenimiento de los servicios esenciales de la huelga no cumple
el art. 28.2, porque la materia está reservada a ley orgánica; una ley orgánica que los garantice, sí; y
un real decreto que fije los servicios mínimos de una huelga concreta no es la regulación del apartado,
porque no es ley.
Fuente: CE 28.2 y 81.1; STC 11/1981, de 8 de abril, FJ 5
(https://www.boe.es/buscar/doc.php?id=BOE-T-1981-9433): la materia de la huelga «está reservada a una Ley
Orgánica y excluida de la competencia material del Decreto-Ley posconstitucional»; la misma Sentencia,
FJ 18, pone el límite de las garantías, entre las que enumera «la imposibilidad de que las garantías en
cuestión vacíen de contenido el derecho de huelga». -/
structure RegulacionDeLaHuelga where
  /-- Norma que regula el ejercicio del derecho. -/
  norma : TipoNorma := .leyOrganica
  garantizaServiciosEsencialesDeLaComunidad : Bool
  deriving Repr, DecidableEq

/-- [CE 28.2] [CE 81.1] La regulación de la huelga ha de ser ley orgánica que garantice el mantenimiento
de los servicios esenciales de la comunidad. -/
def RegulacionDeLaHuelga.conforme (r : RegulacionDeLaHuelga) : Prop :=
  ReservaOrganica r.norma ∧ r.garantizaServiciosEsencialesDeLaComunidad = true

instance (r : RegulacionDeLaHuelga) : Decidable r.conforme := by
  unfold RegulacionDeLaHuelga.conforme
  infer_instance

/-- Una ley orgánica del Estado que garantiza el mantenimiento de los servicios esenciales cumple el
art. 28.2. -/
example : RegulacionDeLaHuelga.conforme ⟨.leyOrganica, true⟩ := by decide

/-- Y una ley ordinaria no: el desarrollo del derecho de huelga está reservado a ley orgánica por el
art. 81.1, aunque el art. 28.2 diga «la ley» sin calificarla. -/
example : ¬ RegulacionDeLaHuelga.conforme ⟨.leyOrdinaria, true⟩ := by decide

/-- Ni un decreto-ley regula la materia. -/
example : ¬ RegulacionDeLaHuelga.conforme ⟨.decretoLey, true⟩ := by decide

/-- Un reglamento no puede sustituir a la ley que el art. 28.2 manda dictar, aunque garantice los
servicios esenciales. -/
example : ¬ RegulacionDeLaHuelga.conforme ⟨.reglamento, true⟩ := by decide

/-- Y una ley que no garantiza el mantenimiento de los servicios esenciales incumple el apartado. -/
example : ¬ RegulacionDeLaHuelga.conforme ⟨.leyOrganica, false⟩ := by decide

/-- Una ley de huelga sin garantías de servicios esenciales incumple el art. 28.2. -/
theorem huelga_sin_servicios_esenciales (r : RegulacionDeLaHuelga)
    (h : r.garantizaServiciosEsencialesDeLaComunidad = false) : ¬ r.conforme := by
  simp [RegulacionDeLaHuelga.conforme, h]

/-- La clase de norma importa: la misma regulación de la huelga cumple el art. 28.2 en ley orgánica y no
en ley ordinaria ni en decreto-ley ([CE 28.2], [CE 81.1]). -/
theorem la_huelga_no_se_regula_por_ley_ordinaria :
    RegulacionDeLaHuelga.conforme ⟨.leyOrganica, true⟩ ∧
      ¬ RegulacionDeLaHuelga.conforme ⟨.leyOrdinaria, true⟩ ∧
      ¬ RegulacionDeLaHuelga.conforme ⟨.decretoLey, true⟩ := by
  decide

/-- [CE 28.1] Libertad sindical. -/
def libertadSindical : Derecho :=
  { nombre := "Libertad sindical", articulo := 28, apartado := some 1, clase := .derecho,
    titular := .todos }

/-- [CE 28.2] Derecho de huelga, del que son titulares los trabajadores. -/
def derechoDeHuelga : Derecho :=
  { nombre := "Huelga", articulo := 28, apartado := some 2, clase := .derecho, titular := .trabajadores }

/-! ## Art. 29. Derecho de petición -/

/-- [CE 29.2] Vía por la que se ejerce el derecho de petición.

Simplificación: el apartado remite la petición de los miembros de las Fuerzas o Institutos armados y de
los Cuerpos sometidos a disciplina militar «a lo dispuesto en su legislación específica». El modelo no
reproduce esa legislación: reduce cada vía a la única regla que el apartado fija por sí mismo —sólo cabe
la petición individual—, que es también la que hoy dicen la LO 9/2011, art. 16, para las Fuerzas
Armadas, y la LO 11/2007, art. 13, para la Guardia Civil. Lo que la legislación específica añada sobre
formas y destinatarios queda fuera, porque el art. 29.2 no lo fija.
Caso: un guardia civil que presenta una petición individual por escrito ante su Dirección General entra
en la vía que el modelo admite; si la firma junto con otros compañeros como petición colectiva, no.
Fuente: CE 29.2; Sinopsis del art. 29 (https://constitucion.congreso.es/detalle-articulo?numero=29), que
recoge el art. 13 de la LO 11/2007, de 22 de octubre, reguladora de los derechos y deberes de los
miembros de la Guardia Civil, y el art. 16 de la LO 9/2011, de 27 de julio, de derechos y deberes de los
miembros de las Fuerzas Armadas: «El militar podrá ejercer el derecho de petición sólo individualmente».
-/
inductive ViaDePeticion where
  | ordinaria
  | fuerzasOInstitutosArmados
  | cuerposSometidosADisciplinaMilitar
  deriving Repr, DecidableEq

/-- [CE 29.2] Los miembros de las Fuerzas o Institutos armados y de los cuerpos sometidos a disciplina
militar sólo pueden ejercer la petición individualmente. Queda fuera la remisión a «su legislación
específica», que el apartado no concreta. -/
def ViaDePeticion.admitePeticionColectiva : ViaDePeticion → Prop
  | .ordinaria => True
  | .fuerzasOInstitutosArmados | .cuerposSometidosADisciplinaMilitar => False

instance : DecidablePred ViaDePeticion.admitePeticionColectiva := fun v => by
  cases v <;> simp only [ViaDePeticion.admitePeticionColectiva] <;> infer_instance

example : ViaDePeticion.admitePeticionColectiva .ordinaria := by decide
example : ¬ ViaDePeticion.admitePeticionColectiva .fuerzasOInstitutosArmados := by decide
example : ¬ ViaDePeticion.admitePeticionColectiva .cuerposSometidosADisciplinaMilitar := by decide

/-- Los militares sólo pueden pedir individualmente (art. 29.2). -/
theorem militares_sin_peticion_colectiva (v : ViaDePeticion) (h : v ≠ .ordinaria) :
    ¬ v.admitePeticionColectiva := by
  cases v <;> simp_all [ViaDePeticion.admitePeticionColectiva]

/-- [CE 29.1] Clase de petición: individual o colectiva, que son las dos que el apartado nombra. -/
inductive ClaseDePeticion where
  | individual
  | colectiva
  deriving Repr, DecidableEq

/-- [CE 29.1] Petición: su clase, la vía por la que se ejerce y si es por escrito. -/
structure Peticion where
  clase : ClaseDePeticion
  /-- Vía por la que se ejerce: la ordinaria o una de las sometidas a disciplina militar. -/
  via : ViaDePeticion := .ordinaria
  porEscrito : Bool
  deriving Repr, DecidableEq

/-- [CE 29.1] La petición se ejerce en la forma y con los efectos que determine la ley; la
Constitución fija dos cosas: que es por escrito y que la colectiva no cabe en las vías del apartado 2. -/
def Peticion.conforme (p : Peticion) : Prop :=
  p.porEscrito = true ∧ (p.clase = .colectiva → p.via.admitePeticionColectiva)

instance (p : Peticion) : Decidable p.conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Peticion.conforme ⟨.individual, .ordinaria, true⟩ := by decide
example : Peticion.conforme ⟨.colectiva, .ordinaria, true⟩ := by decide
example : ¬ Peticion.conforme ⟨.individual, .ordinaria, false⟩ := by decide
example : ¬ Peticion.conforme ⟨.colectiva, .fuerzasOInstitutosArmados, true⟩ := by decide

/-- La petición verbal no es la petición del art. 29.1: el precepto la exige por escrito. -/
theorem peticion_verbal_no_conforme (p : Peticion) (h : p.porEscrito = false) : ¬ p.conforme := by
  simp [Peticion.conforme, h]

/-- Una petición colectiva firmada por miembros de las Fuerzas o Institutos armados no es la petición del
art. 29: el apartado 2 sólo se la permite individualmente. -/
theorem militar_con_peticion_colectiva (p : Peticion) (hClase : p.clase = .colectiva)
    (hVia : ¬ p.via.admitePeticionColectiva) : ¬ p.conforme := by
  simp [Peticion.conforme, hClase, hVia]

/-- [CE 29.1] Derecho de petición individual y colectiva, por escrito.

Interpretación: el texto dice «todos los españoles», pero la titularidad del derecho no se reserva a los
españoles. El art. 13.1 CE remite a lo que establezcan los tratados y la ley para el ejercicio de los
derechos por los extranjeros, y el art. 1.1 de la LO 4/2001, que desarrolla el art. 29, reconoce el
derecho a «toda persona natural o jurídica, prescindiendo de su nacionalidad». El catálogo lo recoge con
`titular := .personasFisicasYJuridicas`, que es el titular que la ley orgánica nombra.
Caso: una asociación de residentes ecuatorianos presenta por escrito una petición al ayuntamiento: el
modelo la tiene por titular del art. 29.1 y no la excluye por no ser española, ni por ser persona
jurídica.
Fuente: LO 4/2001, de 12 de noviembre, reguladora del Derecho de Petición, art. 1.1
(https://www.boe.es/buscar/act.php?id=BOE-A-2001-21090): «Toda persona natural o jurídica, prescindiendo
de su nacionalidad, puede ejercer el derecho de petición, individual o colectivamente»; CE 13.1;
Sinopsis del art. 29 (https://constitucion.congreso.es/detalle-articulo?numero=29).

Simplificación: el apartado 2 de la LO 4/2001, que sometía la petición de los militares a su legislación
específica, quedó sin contenido por la disposición final 3 de la LO 9/2011, de modo que esa regla vive
hoy en la LO 9/2011, art. 16, y en la LO 11/2007, art. 13. El modelo no reproduce esas leyes: conserva la
única regla que el art. 29.2 fija por sí mismo, la prohibición de la petición colectiva, que ya recoge
`ViaDePeticion`.
Caso: un guardia civil que firma una petición colectiva incumple el art. 29.2 y el modelo lo detecta por
la vía; qué forma exacta ha de tener su petición individual lo decide la LO 11/2007, y el modelo no lo
comprueba.
Fuente: LO 4/2001, art. 1.2, que figura «Sin contenido» por la disposición final 3 de la LO 9/2011, de
27 de julio (https://www.boe.es/buscar/act.php?id=BOE-A-2001-21090); Sinopsis del art. 29
(https://constitucion.congreso.es/detalle-articulo?numero=29). -/
def derechoDePeticion : Derecho :=
  { nombre := "Petición individual y colectiva, por escrito", articulo := 29, apartado := some 1,
    clase := .derecho, titular := .personasFisicasYJuridicas }

/-! ## Art. 30. Defensa de España y deberes públicos -/

/-- [CE 30.1] Derecho y deber de defender a España, del que son titulares los españoles. -/
def defensaDeEspana : Derecho :=
  { nombre := "Defensa de España", articulo := 30, apartado := some 1, clase := .derechoYDeber,
    titular := .espanoles }

/-- [CE 30.2] Obligaciones militares: las fija la ley y la ley regula la objeción de conciencia con
las debidas garantías. Quedan fuera las «demás causas de exención del servicio militar obligatorio» y
la eventual prestación social sustitutoria, que el apartado deja íntegramente a la ley.

Interpretación: la ley que el apartado llama es la ordinaria, no la orgánica. La objeción de conciencia
está en la Sección 2.ª y el Tribunal Constitucional declara que, aun en la hipótesis de estimarla
fundamental, no está sujeta a reserva de ley orgánica. Su tutela es la del art. 53.2 por el recurso de
amparo —la LOTC, art. 41.1, lo extiende expresamente a la objeción de conciencia del art. 30—, pero no
por el procedimiento preferente y sumario, que el art. 53.2 reserva a los derechos de los arts. 14 a 29.
Caso: una ley ordinaria que regule la objeción de conciencia con garantías cumple el apartado; exigirle
rango orgánico sobraría, y negarle el amparo constitucional faltaría, porque el art. 30.2 entra en el
recurso aunque no en el procedimiento preferente y sumario.
Fuente: STC 160/1987, de 27 de octubre, FJ 2 (https://www.boe.es/buscar/doc.php?id=BOE-T-1987-25336):
«el derecho a la objeción de conciencia, aun en la hipótesis de estimarlo fundamental, no está sujeto a
la reserva de Ley Orgánica», y el art. 53.2 le otorga «la protección del recurso de amparo»; LOTC,
art. 41.1 (https://www.boe.es/buscar/act.php?id=BOE-A-1979-23709), que lo hace susceptible de amparo;
Sinopsis del art. 30 (https://constitucion.congreso.es/detalle-articulo?numero=30).

Simplificación: el servicio militar obligatorio está suspendido, y con él la prestación social
sustitutoria, de modo que el modelo describe el deber tal como lo escribe la Constitución y no como lo
deja la legislación vigente. La suspensión es obra de la ley y de dos reglamentos que la adelantan: la
disposición adicional decimotercera de la Ley 17/1999 la fijó en el 31 de diciembre de 2002, el Real
Decreto 247/2001 la adelantó al 31 de diciembre de 2001 y el Real Decreto 342/2001 suspendió la
prestación social sustitutoria. Es una decisión de rango legal, no constitucional: el art. 30.2 sigue
diciendo lo que dice y una ley posterior podría reactivar el deber.
Caso: un ciudadano llamado a filas hoy no tiene obligación de incorporarse, porque la prestación del
servicio militar está suspendida desde el 31 de diciembre de 2001; eso no lo decide el art. 30.2, que no
prohíbe el servicio militar, sino la disposición adicional decimotercera de la Ley 17/1999.
Fuente: Ley 17/1999, de 18 de mayo, de Régimen del Personal de las Fuerzas Armadas, disposición
adicional decimotercera; Real Decreto 247/2001, de 9 de marzo, por el que se adelanta la suspensión de la
prestación del servicio militar; Real Decreto 342/2001, de 4 de abril, por el que se suspende la
prestación social sustitutoria del servicio militar (https://www.boe.es/buscar/doc.php?id=BOE-A-2001-7421);
Sinopsis del art. 30 (https://constitucion.congreso.es/detalle-articulo?numero=30), que sitúa la
supresión del servicio militar obligatorio en la Ley 17/1999. -/
structure ServicioMilitar where
  obligacionesFijadasPorLey : Bool
  regulaObjecionDeConcienciaConGarantias : Bool
  deriving Repr, DecidableEq

/-- [CE 30.2] -/
def ServicioMilitar.conforme (s : ServicioMilitar) : Prop :=
  s.obligacionesFijadasPorLey = true ∧ s.regulaObjecionDeConcienciaConGarantias = true

instance (s : ServicioMilitar) : Decidable s.conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ServicioMilitar.conforme ⟨true, true⟩ := by decide
example : ¬ ServicioMilitar.conforme ⟨false, true⟩ := by decide
example : ¬ ServicioMilitar.conforme ⟨true, false⟩ := by decide

/-- Un servicio militar que no contemple la objeción de conciencia incumple el art. 30.2. -/
theorem servicio_militar_sin_objecion (s : ServicioMilitar)
    (h : s.regulaObjecionDeConcienciaConGarantias = false) : ¬ s.conforme := by
  simp [ServicioMilitar.conforme, h]

/-- [CE 30.4] Supuestos en que la ley puede regular deberes de los ciudadanos. -/
inductive SupuestoDeEmergencia where
  | graveRiesgo
  | catastrofe
  | calamidadPublica
  /-- Cualquier otro supuesto. -/
  | otroSupuesto
  deriving Repr, DecidableEq

/-- [CE 30.4] Los deberes de los ciudadanos en la emergencia sólo caben en los supuestos que el
precepto enumera. -/
def SupuestoDeEmergencia.admiteDeberes : SupuestoDeEmergencia → Prop
  | .otroSupuesto => False
  | _ => True

instance : DecidablePred SupuestoDeEmergencia.admiteDeberes := fun s => by
  cases s <;> simp only [SupuestoDeEmergencia.admiteDeberes] <;> infer_instance

example : SupuestoDeEmergencia.admiteDeberes .graveRiesgo := by decide
example : SupuestoDeEmergencia.admiteDeberes .catastrofe := by decide
example : SupuestoDeEmergencia.admiteDeberes .calamidadPublica := by decide
example : ¬ SupuestoDeEmergencia.admiteDeberes .otroSupuesto := by decide

/-- [CE 30.4] Deberes de los ciudadanos en la emergencia: el supuesto, la norma que los impone y si esa
norma regula el régimen general del deber.

Interpretación: el apartado dice «mediante ley» y con eso basta la ley ordinaria, porque la Sección 2.ª
no está sujeta a reserva orgánica. El decreto-ley no queda excluido sin más: el art. 86.1 le prohíbe
afectar «a los derechos, deberes y libertades de los ciudadanos regulados en el Título I», y el Tribunal
Constitucional precisa que «afectar» no comprende toda incidencia, sino la regulación del régimen general
o del contenido esencial. Los deberes de emergencia son deberes de ese Título, así que un decreto-ley que
los regule con carácter general está vedado y uno que sólo atienda a un aspecto parcial y concreto no lo
está. El modelo recoge la bifurcación en `regimenGeneral` y la comprueba con
`TipoNorma.satisfaceReservaDeLey`, el mismo criterio con que `Leyes.Ambito.Vedado` decide la afectación
de los derechos del Título I por decreto-ley.
Caso: un real decreto-ley que impone con carácter general a los vecinos de una comarca la obligación de
permanecer en sus domicilios ante una catástrofe regula el régimen general del deber y no es la norma del
art. 30.4; un decreto-ley que sólo ordena el cierre temporal de un establecimiento concreto en esa
catástrofe atiende a un aspecto parcial y no queda vedado; una ley ordinaria que imponga el mismo deber
general, sí, y un reglamento, no.
Fuente: CE 30.4 y 86.1; STC 111/1983, de 2 de diciembre, FJ 8
(https://www.boe.es/buscar/doc.php?id=BOE-T-1983-32826): «afectar» «no excluye toda incidencia»; STC
137/2003, de 3 de julio, FJ 6 (https://www.boe.es/buscar/doc.php?id=BOE-T-2003-15234), que cifra el límite
en la regulación del régimen general o del contenido esencial y admite los aspectos parciales y concretos;
Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86), sobre ese límite
material; LO 4/1981, art. 11.b (fuentes/es/BOE-A-1981-12774.md), que es la habilitación propia del estado de
alarma para los deberes de emergencia. -/
structure DeberesDeEmergencia where
  supuesto : SupuestoDeEmergencia
  /-- Norma que impone el deber. -/
  tipo : TipoNorma := .leyOrdinaria
  /-- ¿La norma regula el régimen general del deber —sus sujetos y su contenido con carácter general— o
  sólo un aspecto parcial y concreto? Solo lo primero está vedado al decreto-ley (art. 86.1). -/
  regimenGeneral : Bool := false
  deriving Repr, DecidableEq

/-- [CE 30.4] Los deberes de la emergencia se regulan «mediante ley», en los supuestos de grave riesgo,
catástrofe o calamidad pública; el decreto-ley no los regula con carácter general, aunque sí puede
atender un aspecto parcial ([CE 86.1]). -/
def DeberesDeEmergencia.admisible (d : DeberesDeEmergencia) : Prop :=
  d.supuesto.admiteDeberes ∧ d.tipo.satisfaceReservaDeLey = true ∧
    (d.tipo ≠ .decretoLey ∨ d.regimenGeneral = false)

instance (d : DeberesDeEmergencia) : Decidable d.admisible := by
  unfold DeberesDeEmergencia.admisible
  infer_instance

example : DeberesDeEmergencia.admisible ⟨.catastrofe, .leyOrdinaria, false⟩ := by decide
example : ¬ DeberesDeEmergencia.admisible ⟨.catastrofe, .reglamento, false⟩ := by decide
example : ¬ DeberesDeEmergencia.admisible ⟨.otroSupuesto, .leyOrdinaria, false⟩ := by decide
/-- Un decreto-ley que atiende a un aspecto parcial y concreto del deber de emergencia no está vedado por
el art. 86.1. -/
example : DeberesDeEmergencia.admisible ⟨.catastrofe, .decretoLey, false⟩ := by decide
/-- El que regula su régimen general sí. -/
example : ¬ DeberesDeEmergencia.admisible ⟨.catastrofe, .decretoLey, true⟩ := by decide

/-- Fuera de los tres supuestos del art. 30.4 no cabe fundar en el apartado un deber de emergencia, ni
siquiera por ley: el precepto enumera los casos en que la ley puede regularlos. Otra cosa es el estado de
alarma, cuyos deberes no se apoyan en el art. 30.4 sino en la habilitación propia del art. 116.2 y de la
LO 4/1981, art. 11.b. -/
theorem deberes_fuera_de_supuesto (d : DeberesDeEmergencia) (h : d.supuesto = .otroSupuesto) :
    ¬ d.admisible := by
  simp [DeberesDeEmergencia.admisible, SupuestoDeEmergencia.admiteDeberes, h]

/-- Con un supuesto del art. 30.4, el deber impuesto por reglamento no está amparado: el apartado exige
ley. -/
theorem deberes_sin_ley (d : DeberesDeEmergencia) (h : d.tipo.satisfaceReservaDeLey = false) :
    ¬ d.admisible := by
  simp [DeberesDeEmergencia.admisible, h]

/-- Una norma con rango de ley que regula el régimen general del deber no sirve si es decreto-ley: el
art. 86.1 le veda afectar a los deberes del Título I, y los del art. 30.4 lo son. -/
theorem deberes_por_decreto_ley (d : DeberesDeEmergencia) (h : d.tipo = .decretoLey)
    (hg : d.regimenGeneral = true) : ¬ d.admisible := by
  simp [DeberesDeEmergencia.admisible, h, hg]

/-- El decreto-ley sólo pasa el art. 30.4 si no regula el régimen general del deber: la misma norma
parcial es admisible y la general no ([CE 30.4], [CE 86.1]). -/
theorem el_decreto_ley_parcial_si_el_general_no :
    DeberesDeEmergencia.admisible ⟨.catastrofe, .decretoLey, false⟩ ∧
      ¬ DeberesDeEmergencia.admisible ⟨.catastrofe, .decretoLey, true⟩ := by
  decide

/-! ## Art. 31. Tributos y gasto público -/

/-- [CE 31.1] Sistema tributario: ha de atender a la capacidad económica y estar inspirado en la
igualdad y la progresividad, sin alcance confiscatorio. -/
structure SistemaTributario where
  atiendeACapacidadEconomica : Bool
  inspiradoEnIgualdad : Bool
  progresivo : Bool
  alcanceConfiscatorio : Bool
  deriving Repr, DecidableEq

/-- [CE 31.1] -/
def SistemaTributario.conforme (s : SistemaTributario) : Prop :=
  s.atiendeACapacidadEconomica = true ∧ s.inspiradoEnIgualdad = true ∧ s.progresivo = true ∧
  s.alcanceConfiscatorio = false

instance (s : SistemaTributario) : Decidable s.conforme := by
  unfold SistemaTributario.conforme; infer_instance

example : SistemaTributario.conforme ⟨true, true, true, false⟩ := by decide
example : ¬ SistemaTributario.conforme ⟨true, true, true, true⟩ := by decide
example : ¬ SistemaTributario.conforme ⟨true, true, false, false⟩ := by decide
example : ¬ SistemaTributario.conforme ⟨false, true, true, false⟩ := by decide

/-- Un tributo confiscatorio no es constitucional, aunque sea progresivo e igualitario (art. 31.1). -/
theorem tributo_confiscatorio (s : SistemaTributario) (h : s.alcanceConfiscatorio = true) :
    ¬ s.conforme := by
  simp [SistemaTributario.conforme, h]

/-- Un sistema que no sea progresivo incumple el art. 31.1. No es lo mismo que ser regresivo: el
modelo sólo distingue progresivo de no progresivo, de modo que el sistema proporcional también queda
fuera, porque el precepto exige que el sistema esté «inspirado en los principios de igualdad y
progresividad» ([CE 31.1]). -/
theorem sistema_no_progresivo (s : SistemaTributario) (h : s.progresivo = false) : ¬ s.conforme := by
  simp [SistemaTributario.conforme, h]

/-- [CE 31.2] Gasto público: asignación equitativa de los recursos y sujeción a los criterios de
eficiencia y economía. -/
structure GastoPublico where
  asignacionEquitativaDeLosRecursos : Bool
  eficiencia : Bool
  economia : Bool
  deriving Repr, DecidableEq

/-- [CE 31.2] -/
def GastoPublico.conforme (g : GastoPublico) : Prop :=
  g.asignacionEquitativaDeLosRecursos = true ∧ g.eficiencia = true ∧ g.economia = true

instance (g : GastoPublico) : Decidable g.conforme := by
  unfold GastoPublico.conforme; infer_instance

example : GastoPublico.conforme ⟨true, true, true⟩ := by decide
example : ¬ GastoPublico.conforme ⟨false, true, true⟩ := by decide
example : ¬ GastoPublico.conforme ⟨true, false, true⟩ := by decide

/-- El gasto público ha de responder a los criterios de eficiencia y economía (art. 31.2). -/
theorem gasto_sin_economia (g : GastoPublico) (h : g.economia = false) : ¬ g.conforme := by
  simp [GastoPublico.conforme, h]

/-- [CE 31.3] Prestación personal o patrimonial de carácter público: sólo puede establecerse con
arreglo a la ley.

Interpretación: el apartado no impone que una ley regule la prestación en todos sus extremos, pero
tampoco se satisface con una ley que se limite a habilitar al reglamento. La reserva es relativa: la
ley ha de crear la prestación y fijar sus elementos esenciales —los que configuran su identidad—, y el
reglamento puede colaborar en su desarrollo en términos de subordinación y complemento. Por eso el
modelo separa dos preguntas: si hay ley (`arregloALaLey`) y si esa ley fija los elementos esenciales
(`leyFijaLosElementosEsenciales`). Una ley meramente habilitatoria responde que sí a la primera y que
no a la segunda, y no basta.
Caso: una ley que crea una tasa por expedición de certificados, define el hecho imponible y fija la
cuantía, dejando al reglamento el procedimiento de liquidación, cumple el art. 31.3; una ley que sólo
autoriza al Gobierno a fijar las contraprestaciones de los servicios y deja el supuesto de hecho y la
cuantía al reglamento no lo cumple, aunque haya ley.
Fuente: Sinopsis del art. 31 (https://constitucion.congreso.es/detalle-articulo?numero=31): «la
reserva de ley no es, como ha señalado el Tribunal Constitucional, de carácter absoluto»; «la reserva
no afecta por igual a todos los elementos integrantes del tributo (SSTC 221/1992 y 185/1995), y sí a
la creación ex-novo de un tributo y a la modificación de los elementos esenciales o configuradores de
su identidad», admitiéndose la colaboración del reglamento «en términos de subordinación, desarrollo
y complementariedad»; Sinopsis del art. 133
(https://constitucion.congreso.es/detalle-articulo?numero=133), que ancla la reserva en el art. 133.1. -/
structure PrestacionPublica where
  caracterPublico : Bool
  arregloALaLey : Bool
  /-- La ley fija los elementos esenciales de la prestación y no se limita a habilitar al reglamento
  para que los fije él. -/
  leyFijaLosElementosEsenciales : Bool
  deriving Repr, DecidableEq

/-- [CE 31.3] Una prestación de carácter público sólo es admisible si hay ley que la establezca y que
fije sus elementos esenciales; si es privada, el precepto no la alcanza. -/
def PrestacionPublica.admisible (p : PrestacionPublica) : Prop :=
  p.caracterPublico = false ∨ (p.arregloALaLey = true ∧ p.leyFijaLosElementosEsenciales = true)

instance (p : PrestacionPublica) : Decidable p.admisible := by
  unfold PrestacionPublica.admisible
  infer_instance

/-- Una prestación de carácter público establecida por ley que fija sus elementos esenciales cumple el
art. 31.3. -/
example : PrestacionPublica.admisible ⟨true, true, true⟩ := by decide

/-- Una prestación privada queda fuera del precepto, aunque no haya ley ni se fijen elementos
esenciales. -/
example : PrestacionPublica.admisible ⟨false, false, false⟩ := by decide

/-- Sin ley que la establezca, la prestación pública no se ampara en el art. 31.3. -/
example : ¬ PrestacionPublica.admisible ⟨true, false, true⟩ := by decide

/-- Con una ley que no fija los elementos esenciales tampoco: el art. 31.3 no se conforma con una
mera habilitación al reglamento. -/
example : ¬ PrestacionPublica.admisible ⟨true, true, false⟩ := by decide

/-- Una prestación de carácter público sin ley no está amparada por el art. 31.3; una prestación
privada queda fuera del precepto y la falta de ley no la afecta. -/
theorem prestacion_publica_sin_ley (p : PrestacionPublica) (hc : p.caracterPublico = true)
    (h : p.arregloALaLey = false) : ¬ p.admisible := by
  simp [PrestacionPublica.admisible, hc, h]

/-- Una prestación de carácter público cuya ley no fija los elementos esenciales no está amparada por
el art. 31.3, aunque exista una ley habilitatoria (SSTC 221/1992 y 185/1995). -/
theorem prestacion_sin_elementos_esenciales (p : PrestacionPublica)
    (hc : p.caracterPublico = true) (ha : p.arregloALaLey = true)
    (h : p.leyFijaLosElementosEsenciales = false) : ¬ p.admisible := by
  simp [PrestacionPublica.admisible, hc, ha, h]

/-- [CE 31.1] Deber de contribuir al sostenimiento de los gastos públicos. -/
def contribucionAGastosPublicos : Derecho :=
  { nombre := "Contribuir al sostenimiento de los gastos públicos", articulo := 31, apartado := some 1,
    clase := .deber, titular := .todos }

/-! ## Art. 32. Matrimonio -/

/-- [CE 32.1] El matrimonio se contrae con plena igualdad jurídica. -/
structure Matrimonio where
  igualdadJuridicaPlena : Bool
  deriving Repr, DecidableEq

/-- [CE 32.1] El hombre y la mujer tienen derecho a contraer matrimonio con plena igualdad jurídica:
un régimen que no reconozca esa igualdad no se ajusta al precepto. -/
def Matrimonio.conforme (m : Matrimonio) : Prop := m.igualdadJuridicaPlena = true

instance (m : Matrimonio) : Decidable m.conforme :=
  inferInstanceAs (Decidable (_ = _))

example : Matrimonio.conforme ⟨true⟩ := by decide
example : ¬ Matrimonio.conforme ⟨false⟩ := by decide

/-- Un régimen matrimonial con desigualdad jurídica entre los cónyuges contradice el art. 32.1. -/
theorem matrimonio_sin_igualdad (m : Matrimonio) (h : m.igualdadJuridicaPlena = false) :
    ¬ m.conforme := by
  simp [Matrimonio.conforme, h]

/-- [CE 32.1] Derecho a contraer matrimonio con plena igualdad jurídica. El titular es «el hombre y
la mujer», como dice el precepto: la mención de los dos sexos es una garantía contra la discriminación de
la esposa y no encierra el matrimonio entre personas del mismo sexo, que la STC 198/2012, FJ 11, tiene
por conforme con el artículo. -/
def matrimonio : Derecho :=
  { nombre := "Matrimonio con plena igualdad jurídica", articulo := 32, apartado := some 1,
    clase := .derecho, titular := .hombreYMujer }

/-- [CE 32.2] La ley regulará las formas de matrimonio, la edad y capacidad para contraerlo, los derechos
y deberes de los cónyuges, las causas de separación y disolución y sus efectos.

Interpretación: el apartado remite cada una de las cinco materias a la ley, pero no a cualquier ley. La
regulación del matrimonio es «legislación civil» del Estado (art. 149.1.8.ª), así que no puede asumirla
una ley autonómica, y la ordinaria basta: la Ley 13/2005, que reformó el Código Civil en materia del
derecho a contraer matrimonio, es ley ordinaria, y la STC 198/2012 la enjuició sin pedirle rango
orgánico. Las cinco materias se modelan por separado para poder comprobar cuál de ellas regula una norma
que no es ley del Estado.
Caso: una ley autonómica que fijara la edad para contraer matrimonio en su territorio no cumple el
apartado, ni un reglamento que la fijara; una ley ordinaria del Estado que la fije, sí.
Fuente: Sinopsis del art. 32 (https://constitucion.congreso.es/detalle-articulo?numero=32), que cita la
STC 198/2012, FJ 10 y 11, sobre la constitucionalidad de la Ley 13/2005, de 1 de julio; CE 32.2 y
149.1.8.ª. -/
structure RegulacionDelMatrimonio where
  /-- Formas de matrimonio. -/
  formas : TipoNorma := .leyOrdinaria
  /-- Edad y capacidad para contraerlo. -/
  edadYCapacidad : TipoNorma := .leyOrdinaria
  /-- Derechos y deberes de los cónyuges. -/
  derechosYDeberes : TipoNorma := .leyOrdinaria
  /-- Causas de separación y disolución. -/
  separacionYDisolucion : TipoNorma := .leyOrdinaria
  /-- Efectos del matrimonio. -/
  efectos : TipoNorma := .leyOrdinaria
  deriving Repr, DecidableEq

/-- [CE 32.2] Cada una de las materias que el apartado remite a la ley ha de estar regulada por una ley
del Estado: ni un reglamento ni una ley autonómica sirven. -/
def RegulacionDelMatrimonio.conforme (r : RegulacionDelMatrimonio) : Prop :=
  EsLeyEstatal r.formas ∧ EsLeyEstatal r.edadYCapacidad ∧ EsLeyEstatal r.derechosYDeberes ∧
    EsLeyEstatal r.separacionYDisolucion ∧ EsLeyEstatal r.efectos

instance (r : RegulacionDelMatrimonio) : Decidable r.conforme := by
  unfold RegulacionDelMatrimonio.conforme
  infer_instance

/-- La Ley 13/2005 es una ley ordinaria del Estado: con las cinco materias en ley ordinaria, el apartado
se cumple. -/
example : RegulacionDelMatrimonio.conforme {} := by decide
/-- Una ley orgánica también vale: el apartado no califica la ley. -/
example : RegulacionDelMatrimonio.conforme { efectos := .leyOrganica } := by decide
example : ¬ RegulacionDelMatrimonio.conforme { edadYCapacidad := .reglamento } := by decide
example : ¬ RegulacionDelMatrimonio.conforme { formas := .leyAutonomica } := by decide
example : ¬ RegulacionDelMatrimonio.conforme { separacionYDisolucion := .decretoLey } := by decide

/-- La edad para contraer matrimonio fijada por reglamento no cumple el art. 32.2: el apartado la
remite a la ley. -/
theorem edad_por_reglamento_no_cumple (r : RegulacionDelMatrimonio)
    (h : r.edadYCapacidad = .reglamento) : ¬ r.conforme := by
  simp [RegulacionDelMatrimonio.conforme, h, EsLeyEstatal]

/-! ## Art. 33. Propiedad y herencia -/

/-- [CE 33.1] Derecho a la propiedad privada y a la herencia. -/
def propiedadYHerencia : Derecho :=
  { nombre := "Propiedad privada y herencia", articulo := 33, apartado := some 1, clase := .derecho,
    titular := .todos }

/-- [CE 33.2] La función social delimita el contenido de la propiedad y de la herencia, de acuerdo con
las leyes. -/
structure DelimitacionDeLaPropiedad where
  porFuncionSocial : Bool
  porLey : Bool
  deriving Repr, DecidableEq

/-- [CE 33.2] La delimitación del contenido la hace la función social de los derechos, de acuerdo con
las leyes: hacen falta las dos cosas. -/
def DelimitacionDeLaPropiedad.conforme (d : DelimitacionDeLaPropiedad) : Prop :=
  d.porFuncionSocial = true ∧ d.porLey = true

instance (d : DelimitacionDeLaPropiedad) : Decidable d.conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : DelimitacionDeLaPropiedad.conforme ⟨true, true⟩ := by decide
example : ¬ DelimitacionDeLaPropiedad.conforme ⟨false, true⟩ := by decide
example : ¬ DelimitacionDeLaPropiedad.conforme ⟨true, false⟩ := by decide

/-- Limitar la propiedad por su función social exige ley (art. 33.2). -/
theorem delimitacion_sin_ley (d : DelimitacionDeLaPropiedad) (h : d.porLey = false) :
    ¬ d.conforme := by
  simp [DelimitacionDeLaPropiedad.conforme, h]

/-- [CE 33.3] Causa de la privación de bienes y derechos. -/
inductive CausaDePrivacion where
  | utilidadPublica
  | interesSocial
  /-- Cualquier otra causa. -/
  | otraCausa
  deriving Repr, DecidableEq

/-- [CE 33.3] Privación de bienes y derechos: causa, indemnización, conformidad con las leyes y
justificación de la causa. -/
structure PrivacionDeBienes where
  causa : CausaDePrivacion
  /-- Se abona la correspondiente indemnización. -/
  indemnizacion : Bool
  /-- Se hace «de conformidad con lo dispuesto por las leyes». -/
  conformeALasLeyes : Bool
  /-- La causa está justificada, como el apartado exige. -/
  causaJustificada : Bool := true
  deriving Repr, DecidableEq

/-- [CE 33.3] Nadie podrá ser privado de sus bienes y derechos sino por causa justificada de utilidad
pública o interés social, mediante la correspondiente indemnización y de conformidad con lo dispuesto
por las leyes. -/
def PrivacionDeBienes.admisible (p : PrivacionDeBienes) : Prop :=
  p.causa ≠ .otraCausa ∧ p.causaJustificada = true ∧ p.indemnizacion = true ∧
    p.conformeALasLeyes = true

instance (p : PrivacionDeBienes) : Decidable p.admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

example : PrivacionDeBienes.admisible ⟨.utilidadPublica, true, true, true⟩ := by decide
example : PrivacionDeBienes.admisible ⟨.interesSocial, true, true, true⟩ := by decide
example : ¬ PrivacionDeBienes.admisible ⟨.utilidadPublica, false, true, true⟩ := by decide
example : ¬ PrivacionDeBienes.admisible ⟨.utilidadPublica, true, true, false⟩ := by decide
example : ¬ PrivacionDeBienes.admisible ⟨.otraCausa, true, true, true⟩ := by decide
example : ¬ PrivacionDeBienes.admisible ⟨.interesSocial, true, false, true⟩ := by decide

/-- Sin indemnización no hay expropiación conforme al art. 33.3. -/
theorem expropiacion_sin_indemnizacion (p : PrivacionDeBienes) (h : p.indemnizacion = false) :
    ¬ p.admisible := by
  simp [PrivacionDeBienes.admisible, h]

/-- La privación por una causa distinta de la utilidad pública o el interés social está prohibida,
haya indemnización o no (art. 33.3). -/
theorem privacion_por_causa_ajena (p : PrivacionDeBienes) (h : p.causa = .otraCausa) :
    ¬ p.admisible := by
  simp [PrivacionDeBienes.admisible, h]

/-- La causa ha de estar justificada: la utilidad pública o el interés social no la justifican por sí
solos ([CE 33.3]). -/
theorem causa_no_justificada (p : PrivacionDeBienes) (h : p.causaJustificada = false) :
    ¬ p.admisible := by
  simp [PrivacionDeBienes.admisible, h]

/-! ## Art. 34. Fundaciones -/

/-- [CE 34.1] La fundación ha de perseguir fines de interés general y se constituye con arreglo a la
ley. -/
structure Fundacion where
  /-- Persigue fines de interés general. -/
  finesDeInteresGeneral : Bool := false
  /-- Se constituye con arreglo a la ley. -/
  conArregloALaLey : Bool := false
  deriving Repr, DecidableEq

/-- [CE 34.1] El derecho de fundación ampara a la fundación que persigue fines de interés general y se
constituye con arreglo a la ley. -/
def Fundacion.conforme (f : Fundacion) : Prop :=
  f.finesDeInteresGeneral = true ∧ f.conArregloALaLey = true

instance (f : Fundacion) : Decidable f.conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Fundacion.conforme ⟨true, true⟩ := by decide
example : ¬ Fundacion.conforme ⟨true, false⟩ := by decide
example : ¬ Fundacion.conforme ⟨false, true⟩ := by decide

/-- Una fundación constituida al margen de la ley no es la del art. 34.1, aunque persiga fines de
interés general ([CE 34.1]). -/
theorem fundacion_sin_ley (f : Fundacion) (h : f.conArregloALaLey = false) : ¬ f.conforme := by
  simp [Fundacion.conforme, h]

/-- [CE 34.2] Ilicitud de una fundación por la remisión del artículo a los apartados 2 y 4 del art.
22: sólo cuentan los fines o medios tipificados como delito, no las demás causas de ilicitud de la
asociación.

Simplificación: el art. 34.2 remite sólo los apartados 2 y 4 del art. 22, no el 5, de modo que la
prohibición de asociaciones secretas y de carácter paramilitar ([CE 22.5]) no alcanza a las
fundaciones por esta vía: por eso `fundacionIlicita` mira únicamente los fines o medios tipificados
como delito. El carácter secreto o paramilitar no entra en la ilicitud de la fundación; su reacción
no está en la remisión, sino en la ley —causas de extinción del art. 31.f de la Ley 50/2002— y,
cuando la ley la establece, por resolución judicial motivada (art. 32.3), que es lo que el art. 22.4
remitido exige.
Caso: dos fundaciones paramilitares, una con fines delictivos y otra sin ellos. La primera es
ilícita por el art. 22.2 remitido —no por su carácter paramilitar— y la segunda no es ilícita en los
términos del art. 34.2, por mucho que su carácter paramilitar sea el que el art. 22.5 prohíbe en las
asociaciones.
Fuente: CE 34.2 y 22.5; LO 1/2002 (BOE-A-2002-5852), art. 2.8; Ley 50/2002, de 26 de diciembre, de
Fundaciones, arts. 31.f y 32. -/
def fundacionIlicita (a : Asociacion) : Prop := a.ilicitaPorFinesOMedios

instance (a : Asociacion) : Decidable (fundacionIlicita a) :=
  inferInstanceAs (Decidable (_ ∨ _))

example : fundacionIlicita ⟨true, false, false, false⟩ := by decide
example : fundacionIlicita ⟨false, true, false, false⟩ := by decide
example : ¬ fundacionIlicita ⟨false, false, true, true⟩ := by decide

/-- Las fundaciones quedan sujetas a la ilegalidad por fines o medios tipificados como delito del
art. 22.2, que el art. 34.2 remite expresamente ([CE 34.2]). -/
theorem fundaciones_sujetas_a_22_2 (a : Asociacion) (h : a.finesDelictivos = true) :
    fundacionIlicita a := Or.inl h

/-- [CE 34.2] Disolución o suspensión de una fundación ilícita por fines o medios tipificados como
delito: la fundación de la que se predica la ilicitud —lo que el art. 34.2 toma del art. 22.2— y la
autoridad que la acuerda, que es lo que toma del art. 22.4. -/
def disolucionAdmisible (f : Asociacion) (d : AutoridadDeDisolucion) : Prop :=
  fundacionIlicita f ∧ d.puedeDisolver

instance (f : Asociacion) (d : AutoridadDeDisolucion) : Decidable (disolucionAdmisible f d) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : disolucionAdmisible ⟨true, false, false, false⟩ .juezConResolucionMotivada := by decide
example : ¬ disolucionAdmisible ⟨true, false, false, false⟩ .administracion := by decide
/-- Sin ilicitud del art. 22.2 no hay disolución en el régimen que el art. 34.2 remite, aunque la
fundación sea secreta y paramilitar: el apartado 5 del art. 22 no se remite. -/
example : ¬ disolucionAdmisible ⟨false, false, true, true⟩ .juezConResolucionMotivada := by decide

/-- Una fundación ilícita por fines o medios tipificados como delito sólo puede ser disuelta o
suspendida por resolución judicial motivada: el art. 34.2 remite el art. 22.4, de modo que ni la
Administración ni la autoridad gubernativa pueden acordarlo ([CE 34.2], [CE 22.4]). -/
theorem fundaciones_sujetas_a_22_4 (f : Asociacion) (h : fundacionIlicita f) :
    disolucionAdmisible f .juezConResolucionMotivada ∧
      ¬ disolucionAdmisible f .administracion := by
  refine ⟨⟨h, trivial⟩, ?_⟩
  intro hadm
  exact hadm.2

/-- El art. 34.2 no remite el apartado 5 del art. 22: que una fundación sea secreta o paramilitar no
la hace ilícita por esta vía, aunque el precepto no ampare constituirla así ([CE 34.2]). -/
theorem fundaciones_no_sujetas_al_apartado_5 :
    ¬ fundacionIlicita ⟨false, false, true, true⟩ := by decide


/-- [CE 34.1] Derecho de fundación para fines de interés general, con arreglo a la ley. -/
def derechoDeFundacion : Derecho :=
  { nombre := "Fundación para fines de interés general", articulo := 34, apartado := some 1,
    clase := .derecho, titular := .personasFisicasYJuridicas }

/-! ## Art. 35. Trabajo -/

/-- [CE 35.1] Remuneración del trabajo: suficiente para satisfacer sus necesidades y las de su familia,
y sin discriminación por razón de sexo.

Simplificación: el modelo reduce «suficiente para satisfacer sus necesidades y las de su familia» a un
solo dato booleano y no lleva cuantías, de modo que no puede medir qué remuneración basta ni comprobar
que la familia del trabajador quede cubierta. La cuantía no la fija la Constitución: la determinan el
salario mínimo interprofesional que aprueba la ley y los salarios que fijan los convenios colectivos.
Caso: un salario que cubre al trabajador pero deja por debajo del umbral de pobreza a sus dos hijos pasa
el filtro del modelo, aunque un jurista dudaría de que sea «suficiente» en el sentido del apartado.
Fuente: Sinopsis del art. 35 (https://constitucion.congreso.es/detalle-articulo?numero=35), que subraya
la referencia expresa a la prohibición de discriminación salarial por razón de sexo, en coherencia con
el art. 14; Estatuto de los Trabajadores, texto refundido aprobado por el Real Decreto Legislativo 2/2015,
de 23 de octubre, arts. 26 y 27, sobre el salario y el salario mínimo interprofesional. -/
structure Remuneracion where
  suficienteParaLasNecesidades : Bool
  discriminaPorSexo : Bool
  deriving Repr, DecidableEq

/-- [CE 35.1] -/
def Remuneracion.conforme (r : Remuneracion) : Prop :=
  r.suficienteParaLasNecesidades = true ∧ r.discriminaPorSexo = false

instance (r : Remuneracion) : Decidable r.conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Remuneracion.conforme ⟨true, false⟩ := by decide
example : ¬ Remuneracion.conforme ⟨false, false⟩ := by decide
example : ¬ Remuneracion.conforme ⟨true, true⟩ := by decide

/-- La discriminación retributiva por razón de sexo está prohibida «en ningún caso» por el art. 35.1. -/
theorem discriminacion_retributiva (r : Remuneracion) (h : r.discriminaPorSexo = true) :
    ¬ r.conforme := by
  simp [Remuneracion.conforme, h]

/-- Una remuneración insuficiente no cumple el art. 35.1. -/
theorem remuneracion_insuficiente (r : Remuneracion) (h : r.suficienteParaLasNecesidades = false) :
    ¬ r.conforme := by
  simp [Remuneracion.conforme, h]

/-- [CE 35.1] Deber de trabajar y derecho al trabajo, a la libre elección de profesión y a la
promoción a través del trabajo.

Interpretación: el apartado dice «todos los españoles», pero la titularidad de los derechos del trabajo
alcanza también a los extranjeros una vez contratados: la nacionalidad sólo pesa en el momento del
acceso. Por eso el catálogo lo registra con `titular := .trabajadores` y no con `.espanoles`, y por eso
`trabajo` no aparece entre los derechos que el capítulo reserva a los españoles.
Caso: un trabajador marroquí con contrato en vigor reclama la remuneración del art. 35.1 o la promoción
interna: es titular del derecho igual que un compañero español; la diferencia de trato por nacionalidad
sólo cabe, si cabe, al contratarlo.
Fuente: Sinopsis del art. 35 (https://constitucion.congreso.es/detalle-articulo?numero=35): la
titularidad «corresponderá por igual a nacionales y extranjeros una vez que ya se haya producido la
contratación (SSTC 107/1984 y 150/1994)», de modo que la ciudadanía «únicamente tendrá relevancia en el
momento del acceso»; CE 13.1. -/
def trabajo : Derecho :=
  { nombre := "Deber de trabajar y derecho al trabajo", articulo := 35, apartado := some 1,
    clase := .derechoYDeber, titular := .trabajadores }

/-- [CE 35.2] La ley regulará un estatuto de los trabajadores.

Interpretación: el apartado pide «ley», no una ley orgánica: basta la ordinaria, y el decreto legislativo
sirve porque su producto tiene rango de ley —el vigente Estatuto de los Trabajadores es el texto
refundido aprobado por el Real Decreto Legislativo 2/2015—. La ley ha de ser del Estado: la «legislación
laboral» es competencia exclusiva suya por el art. 149.1.7.ª, sin perjuicio de la ejecución autonómica,
de modo que una ley de la Comunidad no puede aprobar el estatuto.
Caso: el texto refundido del Estatuto de los Trabajadores aprobado por decreto legislativo cumple el
apartado, aunque no sea ley formal; una ley autonómica que aprobara un estatuto de los trabajadores para
su territorio, no; un reglamento que lo sustituyera, tampoco.
Fuente: STC 227/1998, recogida por la Sinopsis del art. 35
(https://constitucion.congreso.es/detalle-articulo?numero=35): el precepto «no se limita a configurar una
reserva de ley, sino que, al deferir al legislador la normación de un régimen jurídico específico para los
trabajadores, le encomienda simultáneamente la tarea de acotar [...] un determinado sector social»; CE
149.1.7.ª («legislación laboral; sin perjuicio de su ejecución por los órganos de las Comunidades
Autónomas»); Real Decreto Legislativo 2/2015, de 23 de octubre. -/
structure EstatutoDeLosTrabajadores where
  /-- Norma que regula el estatuto. -/
  norma : TipoNorma := .leyOrdinaria
  deriving Repr, DecidableEq

/-- [CE 35.2] El estatuto de los trabajadores lo regula una norma con rango de ley que sea del Estado: no
un reglamento ni una ley autonómica. -/
def EstatutoDeLosTrabajadores.conforme (e : EstatutoDeLosTrabajadores) : Prop :=
  e.norma.satisfaceReservaDeLey = true ∧ e.norma ≠ .leyAutonomica

instance (e : EstatutoDeLosTrabajadores) : Decidable e.conforme := by
  unfold EstatutoDeLosTrabajadores.conforme
  infer_instance

example : EstatutoDeLosTrabajadores.conforme ⟨.leyOrdinaria⟩ := by decide
/-- El decreto legislativo vale: el Estatuto vigente se aprobó por texto refundido. -/
example : EstatutoDeLosTrabajadores.conforme ⟨.decretoLegislativo⟩ := by decide
example : ¬ EstatutoDeLosTrabajadores.conforme ⟨.leyAutonomica⟩ := by decide
example : ¬ EstatutoDeLosTrabajadores.conforme ⟨.reglamento⟩ := by decide

/-- Un estatuto de los trabajadores aprobado por ley de la Comunidad no cumple el art. 35.2: la
legislación laboral es del Estado (art. 149.1.7.ª). -/
theorem estatuto_autonomico_no_cumple (e : EstatutoDeLosTrabajadores)
    (h : e.norma = .leyAutonomica) : ¬ e.conforme := by
  simp [EstatutoDeLosTrabajadores.conforme, h]

/-! ## Art. 36. Colegios Profesionales -/

/-- [CE 36] Colegio Profesional: la Constitución exige que su estructura interna y su funcionamiento
sean democráticos. Queda fuera la primera frase, que remite a la ley las peculiaridades del régimen
jurídico de los Colegios y el ejercicio de las profesiones tituladas. -/
structure ColegioProfesional where
  estructuraInternaDemocratica : Bool
  funcionamientoDemocratico : Bool
  deriving Repr, DecidableEq

/-- [CE 36] -/
def ColegioProfesional.conforme (c : ColegioProfesional) : Prop :=
  c.estructuraInternaDemocratica = true ∧ c.funcionamientoDemocratico = true

instance (c : ColegioProfesional) : Decidable c.conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ColegioProfesional.conforme ⟨true, true⟩ := by decide
example : ¬ ColegioProfesional.conforme ⟨true, false⟩ := by decide
example : ¬ ColegioProfesional.conforme ⟨false, true⟩ := by decide

/-- Un Colegio Profesional con funcionamiento no democrático contradice el art. 36. -/
theorem colegio_no_democratico (c : ColegioProfesional) (h : c.funcionamientoDemocratico = false) :
    ¬ c.conforme := by
  simp [ColegioProfesional.conforme, h]

/-! ## Art. 37. Negociación colectiva y conflicto colectivo -/

/-- [CE 37.1] Negociación colectiva entre representantes de los trabajadores y de los empresarios, con
convenios de fuerza vinculante.

Interpretación: la fuerza vinculante del convenio no impone que éste tenga eficacia general. El apartado
garantiza que lo pactado obligue a quienes lo pactan, y la ley puede optar por convenios de eficacia
general o de eficacia limitada a los afiliados, sin que esa opción agote el precepto ni lo contradiga.
Lo que el apartado sí exige es que la garantía venga de una ley del Estado: la «legislación laboral» es
competencia exclusiva suya por el art. 149.1.7.ª.
Caso: un convenio de empresa que sólo obliga a los afiliados al sindicato firmante tiene fuerza
vinculante para ellos y no incumple el art. 37.1 por no obligar a toda la plantilla; una ley autonómica
que pretendiera garantizar por sí la negociación colectiva, en cambio, no es la ley del apartado.
Fuente: STC 73/1984, recogida por la Sinopsis del art. 37
(https://constitucion.congreso.es/detalle-articulo?numero=37): la «legítima opción legislativa en favor de
un Convenio Colectivo dotado de eficacia personal general [...] en todo caso no agota la virtualidad del
precepto constitucional»; CE 37.1 y 149.1.7.ª; Estatuto de los Trabajadores, título III. -/
structure NegociacionColectiva where
  entreRepresentantesDeTrabajadoresYEmpresarios : Bool
  conveniosConFuerzaVinculante : Bool
  /-- Norma que garantiza el derecho y la fuerza vinculante de los convenios. -/
  normaQueLaGarantiza : TipoNorma := .leyOrdinaria
  deriving Repr, DecidableEq

/-- [CE 37.1] La negociación colectiva entre representantes de unos y otros, con convenios de fuerza
vinculante, garantizada por una ley del Estado. -/
def NegociacionColectiva.conforme (n : NegociacionColectiva) : Prop :=
  n.entreRepresentantesDeTrabajadoresYEmpresarios = true ∧ n.conveniosConFuerzaVinculante = true ∧
    EsLeyEstatal n.normaQueLaGarantiza

instance (n : NegociacionColectiva) : Decidable n.conforme := by
  unfold NegociacionColectiva.conforme
  infer_instance

example : NegociacionColectiva.conforme
    { entreRepresentantesDeTrabajadoresYEmpresarios := true, conveniosConFuerzaVinculante := true } := by
  decide
example : ¬ NegociacionColectiva.conforme
    { entreRepresentantesDeTrabajadoresYEmpresarios := false, conveniosConFuerzaVinculante := true } := by
  decide
/-- Un reglamento no es la ley que el apartado manda dictar, aunque los convenios obliguen. -/
example : ¬ NegociacionColectiva.conforme
    { entreRepresentantesDeTrabajadoresYEmpresarios := true, conveniosConFuerzaVinculante := true,
      normaQueLaGarantiza := .reglamento } := by
  decide

/-- Un convenio sin fuerza vinculante no es el convenio del art. 37.1. -/
theorem convenio_sin_fuerza_vinculante (n : NegociacionColectiva)
    (h : n.conveniosConFuerzaVinculante = false) : ¬ n.conforme := by
  simp [NegociacionColectiva.conforme, h]

/-- La negociación colectiva la garantiza la ley del Estado: una ley autonómica no cumple el art. 37.1,
porque la legislación laboral es competencia exclusiva del Estado (art. 149.1.7.ª). -/
theorem negociacion_por_ley_autonomica (n : NegociacionColectiva)
    (h : n.normaQueLaGarantiza = .leyAutonomica) : ¬ n.conforme := by
  simp [NegociacionColectiva.conforme, h, EsLeyEstatal]

/-- [CE 37.2] La ley que regule el conflicto colectivo incluirá garantías para el funcionamiento de
los servicios esenciales de la comunidad. Queda fuera la cláusula «sin perjuicio de las limitaciones
que puedan establecer», que remite a la ley sin fijar contenido.

Interpretación: el derecho de conflicto colectivo no es el derecho de huelga. El constituyente reconoció
la huelga como derecho fundamental autónomo en el art. 28 y situó el cierre patronal y las demás medidas
de conflicto en el art. 37.2, sin que el ordenamiento se funde en una paridad de armas entre empresarios
y trabajadores: el régimen jurídico de una y otras figuras es distinto a propósito. La norma que lo regule
ha de ser ley del Estado, y los servicios esenciales son los que atienden bienes e intereses
constitucionalmente protegidos, no toda actividad que el público eche de menos.
Caso: una ley ordinaria del Estado que garantice los servicios esenciales en el conflicto colectivo
cumple el apartado; un reglamento que los fijara sin ley, no; una huelga no se mide con el mismo rasero
que un cierre patronal, porque sólo la primera es derecho fundamental del art. 28.
Fuente: STC 11/1981, de 8 de abril, FJ 18 (https://www.boe.es/buscar/doc.php?id=BOE-T-1981-9433): el
ordenamiento «no se funda en el principio [...] de la igualdad de armas, de la paridad en la lucha», y el
constituyente «ha reconocido la huelga como un derecho fundamental autónomo en el art. 28, mientras que ha
incluido el “lock-out” entre las medidas generales de conflicto en el art. 37»; STC 26/1981, recogida por
la Sinopsis del art. 37 (https://constitucion.congreso.es/detalle-articulo?numero=37), que define los
servicios esenciales por «la naturaleza de los intereses a cuya satisfacción la prestación se endereza»,
con los derechos fundamentales, las libertades públicas y los bienes constitucionales protegidos. -/
structure RegulacionDelConflictoColectivo where
  /-- Norma que regula el ejercicio del derecho. -/
  norma : TipoNorma := .leyOrdinaria
  garantizaServiciosEsencialesDeLaComunidad : Bool
  deriving Repr, DecidableEq

/-- [CE 37.2] La regulación del conflicto colectivo ha de ser ley del Estado que garantice los servicios
esenciales de la comunidad. -/
def RegulacionDelConflictoColectivo.conforme (r : RegulacionDelConflictoColectivo) : Prop :=
  EsLeyEstatal r.norma ∧ r.garantizaServiciosEsencialesDeLaComunidad = true

instance (r : RegulacionDelConflictoColectivo) : Decidable r.conforme := by
  unfold RegulacionDelConflictoColectivo.conforme
  infer_instance

example : RegulacionDelConflictoColectivo.conforme
    { garantizaServiciosEsencialesDeLaComunidad := true } := by decide
example : ¬ RegulacionDelConflictoColectivo.conforme
    { garantizaServiciosEsencialesDeLaComunidad := false } := by decide
example : ¬ RegulacionDelConflictoColectivo.conforme
    { norma := .reglamento, garantizaServiciosEsencialesDeLaComunidad := true } := by decide

/-- Las dos leyes que la Constitución manda dictar sobre el conflicto laboral —la de la huelga
(art. 28.2) y la del conflicto colectivo (art. 37.2)— tienen que garantizar los servicios esenciales de
la comunidad. -/
theorem servicios_esenciales_en_ambas_leyes (h : RegulacionDeLaHuelga)
    (c : RegulacionDelConflictoColectivo) (hh : h.conforme) (hc : c.conforme) :
    h.garantizaServiciosEsencialesDeLaComunidad = true ∧
    c.garantizaServiciosEsencialesDeLaComunidad = true :=
  ⟨hh.2, hc.2⟩

/-- [CE 37.1] Derecho a la negociación colectiva laboral. -/
def negociacionColectivaLaboral : Derecho :=
  { nombre := "Negociación colectiva", articulo := 37, apartado := some 1, clase := .derecho,
    titular := .trabajadoresYEmpresarios }

/-- [CE 37.2] Derecho a adoptar medidas de conflicto colectivo. -/
def medidasDeConflictoColectivo : Derecho :=
  { nombre := "Medidas de conflicto colectivo", articulo := 37, apartado := some 2, clase := .derecho,
    titular := .trabajadoresYEmpresarios }

/-! ## Art. 38. Libertad de empresa -/

/-- [CE 38] Libertad de empresa en el marco de la economía de mercado. El precepto no fija condiciones
comprobables: remite su ejercicio a las exigencias de la economía general y, en su caso, a la
planificación. -/
def libertadDeEmpresa : Derecho :=
  { nombre := "Libertad de empresa", articulo := 38, clase := .derecho, titular := .todos }

/-! ## El catálogo completo -/

/-- Catálogo de los derechos y deberes del Capítulo segundo: cada entrada con su artículo, su
apartado, su clase y su titular. -/
def registro : List Derecho :=
  [ igualdad, vidaEIntegridad, libertadIdeologica, noDeclararSobreCreencias, libertadYSeguridad,
    honorIntimidadEImagen, inviolabilidadDelDomicilio, secretoDeLasComunicaciones,
    residenciaYCirculacion, libertadDeExpresion, libertadDeCreacion, libertadDeCatedra,
    libertadDeInformacion, derechoDeReunion, derechoDeAsociacion, participacionEnAsuntosPublicos,
    accesoAFuncionesYcargosPublicos, tutelaJudicialEfectiva, garantiasProcesales,
    legalidadSancionadora, derechosDelCondenado, educacion, formacionReligiosaYmoralDeLosHijos,
    autonomiaUniversitaria, libertadSindical, derechoDeHuelga, derechoDePeticion, defensaDeEspana,
    contribucionAGastosPublicos, matrimonio, propiedadYHerencia, derechoDeFundacion, trabajo,
    negociacionColectivaLaboral, medidasDeConflictoColectivo, libertadDeEmpresa ]

/-- Todas las entradas del catálogo son artículos del Título I. -/
theorem registro_en_el_titulo_i : registro.all (fun d => d.articulo.enTitulo .i) := by decide

/-- Todas las entradas apuntan a un artículo que existe en la Constitución. -/
theorem registro_ubicado : registro.all (fun d => (ubicacion d.articulo).isSome) := by decide

/-- El catálogo tiene las 36 entradas previstas. -/
theorem registro_completo : registro.length = 36 := by decide

/-- El art. 20.1 reconoce cuatro derechos distintos, y el catálogo los registra los cuatro. -/
theorem libertades_del_art20 :
    (registro.filter (fun d => d.articulo == 20)).length = 4 := by decide

/-- Los únicos preceptos del capítulo que imponen a la vez un derecho y un deber son el art. 30.1
(defender España) y el art. 35.1 (trabajar). -/
theorem derechos_y_deberes :
    (registro.filter (fun d => d.clase == .derechoYDeber)).map (fun d => d.articulo) =
      [30, 35] := by decide

/-- Los derechos que el capítulo reserva a los españoles, en el orden del catálogo: el 19 (residencia),
los dos del 23 (participación y acceso a cargos) y el 30 (defensa). Quedan fuera dos preceptos que el
texto escribe con «todos los españoles»:

* el 29 (petición), porque el art. 1.1 de la LO 4/2001 reconoce el derecho a «toda persona natural o
  jurídica, prescindiendo de su nacionalidad», y el catálogo lo recoge con
  `titular := .personasFisicasYJuridicas`;
* el 35 (trabajo), porque la titularidad de los derechos del trabajo alcanza a los extranjeros ya
  contratados y la nacionalidad sólo pesa en el acceso (SSTC 107/1984 y 150/1994), de modo que el
  catálogo lo recoge con `titular := .trabajadores`.

La reserva del 19 es la del texto: el art. 13.1 y la doctrina del Tribunal Constitucional protegen con
el art. 19 la residencia y la circulación del extranjero que se halle legalmente en España (STC
94/1993, FJ 2; STC 24/2000, FJ 4), y la entrada no es derecho fundamental suyo (STC 72/2005, FJ 6).

El art. 13.2 explica la reserva del 23. El art. 14 no figura en la lista aunque su texto diga «los
españoles son iguales ante la ley»: la STC 107/1984, FJ 2, leída con el art. 13.1, extiende la igualdad a
los extranjeros, y el catálogo lo recoge con `igualdad` y su `titular := .todos`. -/
theorem derechos_reservados_a_espanoles :
    (registro.filter (fun d => d.alcanzaExtranjeros == some false)).map (fun d => d.articulo) =
      [19, 23, 23, 30] := by decide

/-- Las Universidades son titulares de su autonomía (art. 27.10), pero no son personas: la pregunta por
el alcance frente a extranjeros no se plantea y el catálogo la deja abierta. -/
theorem universidades_no_son_personas :
    autonomiaUniversitaria.alcanzaExtranjeros = none := by decide

/-- El bloque de artículos 15 a 29 es exactamente la Sección 1.ª del Capítulo segundo, la que el
art. 168.1 protege con el procedimiento agravado de reforma. -/
theorem bloque15_29_es_la_seccion_primera :
    ((List.range 15).map (fun i => i + 15)).all (fun a => Articulo.enSeccion a .i 2 1) := by
  decide

/-- [CE 168.1] La Sección 1.ª del Capítulo segundo es materia del procedimiento agravado: la reforma
de cualquiera de sus artículos lo exige, y la del art. 14, que queda fuera, no. -/
theorem la_seccion_primera_exige_el_procedimiento_agravado :
    LeyEspanola.CE.TituloX.procedimiento { articulos := [14] } = .ordinario ∧
      LeyEspanola.CE.TituloX.procedimiento { articulos := [15] } = .agravado ∧
      LeyEspanola.CE.TituloX.procedimiento { articulos := [29] } = .agravado := by
  decide

/-- El art. 30 abre la Sección 2.ª: la protección agravada del art. 168.1 no alcanza a los arts. 30
a 38. -/
theorem art30_fuera_de_la_seccion_primera : Articulo.enSeccion 30 .i 2 1 = false := by decide

/-- El catálogo sitúa 26 de sus entradas en la Sección 1.ª (arts. 15 a 29), que es el bloque de
protección reforzada. -/
theorem seccion_primera_del_catalogo :
    (registro.filter (fun d => d.enSeccionPrimera)).length = 26 := by decide

/-! ## Materias reservadas a la ley (arts. 17.4, 18.4, 20.3 y 27.9) -/

/-- Materias de la Sección 1.ª que la Constitución encomienda a «la ley» y que no tienen otra regla
comprobable.
Interpretación: «la ley» se entiende como norma con rango de ley que sirve de fuente de una reserva
(`TipoNorma.satisfaceReservaDeLey`); si además hace falta ley orgánica lo decide el art. 81.1 y el
modelo no lo duplica.
Caso: un reglamento del Gobierno que fijara el procedimiento de «habeas corpus» no cumpliría el
art. 17.4; un decreto-ley sí contaría como ley, con los límites del art. 86.1.
Fuente: texto de los arts. 17.4, 18.4, 20.3 y 27.9; `TipoNorma.satisfaceReservaDeLey`
(`Nucleo/Normas.lean`). -/
inductive MateriaReservada where
  /-- [CE 17.4] «La ley regulará un procedimiento de "habeas corpus"». -/
  | habeasCorpus
  /-- [CE 18.4] «La ley limitará el uso de la informática». -/
  | usoDeLaInformatica
  /-- [CE 27.9] «los requisitos que la ley establezca» para que los centros reciban ayuda. -/
  | requisitosDeAyudaACentros
  deriving Repr, DecidableEq

/-- [CE 17.4] [CE 18.4] [CE 27.9] La materia se atiende con una norma que cumple una reserva de ley. -/
def MateriaReservada.CumplidaPor (_m : MateriaReservada) (t : TipoNorma) : Prop :=
  t.satisfaceReservaDeLey = true

instance (m : MateriaReservada) (t : TipoNorma) : Decidable (m.CumplidaPor t) :=
  inferInstanceAs (Decidable (_ = _))

example : MateriaReservada.habeasCorpus.CumplidaPor .leyOrganica := by decide
example : MateriaReservada.usoDeLaInformatica.CumplidaPor .leyOrdinaria := by decide
example : ¬ MateriaReservada.requisitosDeAyudaACentros.CumplidaPor .reglamento := by decide
example : ¬ MateriaReservada.habeasCorpus.CumplidaPor .decretoDeEstadoExcepcional := by decide

/-- Una norma que no cumple la reserva de ley no atiende ninguna de estas materias. -/
theorem sin_reserva_de_ley_no_se_cumple (m : MateriaReservada) {t : TipoNorma}
    (h : t.satisfaceReservaDeLey = false) : ¬ m.CumplidaPor t := by
  simp [MateriaReservada.CumplidaPor, h]

/-- [CE 20.3] Regulación de un medio de comunicación social.
Interpretación: lo que el apartado reserva a la ley es la organización y el control parlamentario de
los medios dependientes del Estado o de un ente público; un medio privado queda fuera. Qué grupos son
«significativos» lo decide la ley y el modelo lo recibe como la garantía de acceso ya valorada.
Caso: un canal autonómico regulado por una orden de la consejería no cumple; una emisora privada
regulada por contrato queda fuera del apartado.
Fuente: texto del art. 20.3. -/
structure RegulacionDeMedioPublico where
  /-- ¿El medio depende del Estado o de cualquier ente público? -/
  dependeDeEntePublico : Bool := true
  /-- Norma que regula su organización y control parlamentario. -/
  norma : TipoNorma
  /-- ¿Garantiza el acceso de los grupos sociales y políticos significativos? -/
  garantizaAcceso : Bool := false
  deriving Repr, DecidableEq

/-- [CE 20.3] Un medio público se regula por ley y garantiza el acceso de los grupos significativos;
un medio privado queda fuera del apartado. -/
def RegulacionDeMedioPublico.conforme (r : RegulacionDeMedioPublico) : Prop :=
  r.dependeDeEntePublico = false ∨
    (r.norma.satisfaceReservaDeLey = true ∧ r.garantizaAcceso = true)

instance (r : RegulacionDeMedioPublico) : Decidable r.conforme :=
  inferInstanceAs (Decidable (_ ∨ _))

example : RegulacionDeMedioPublico.conforme ⟨true, .leyOrdinaria, true⟩ := by decide
example : ¬ RegulacionDeMedioPublico.conforme ⟨true, .reglamento, true⟩ := by decide
example : ¬ RegulacionDeMedioPublico.conforme ⟨true, .leyOrdinaria, false⟩ := by decide
example : RegulacionDeMedioPublico.conforme ⟨false, .reglamento, false⟩ := by decide

/-- Un medio público cuya regulación no garantiza el acceso incumple el art. 20.3 aunque sea por
ley. -/
theorem medio_publico_sin_acceso (r : RegulacionDeMedioPublico)
    (hp : r.dependeDeEntePublico = true) (ha : r.garantizaAcceso = false) : ¬ r.conforme := by
  simp [RegulacionDeMedioPublico.conforme, hp, ha]

/-! ## Propuestas para el núcleo

Atendida en parte:
* La referencia a un derecho y sus derivados (`Derecho`, `dePrecepto`, `preceptosDe` y `Comprende`)
  están en `Nucleo/Derechos.lean`, y con ellos el amparo del art. 53.2.
* La protección agravada del art. 168.1 se declara en `CE/TituloX.lean`, que este módulo importa.

Pendientes:
* `Clase`, `Titular` y el `Derecho` del catálogo (nombre, artículo, apartado, clase y titular) siguen
  aquí: los usa solo el catálogo de este Capítulo. El `Derecho` del núcleo es otra cosa —una
  referencia a un precepto— y fusionarlos cambiaría el modelo; el Título III modela el sufragio con
  `Persona` y `Sufragio`, no con el catálogo.
* La idea de «título que habilita» (entrada en domicilio, intervención de comunicaciones, secuestro,
  disolución de asociaciones) se repite cuatro veces aquí con la misma forma: merece un
  `Nucleo/Titulos.lean` genérico, que no se ha hecho porque exigiría rehacer los cuatro tipos de este
  módulo.
-/
end LeyEspanola.CE.TituloI.Capitulo2
