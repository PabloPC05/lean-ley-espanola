# El concepto de «ciudadano» en la Constitución

Este informe responde a una pregunta: la Constitución no define «ciudadano», pero lo usa veinte
veces. ¿De esos veinte usos sale una definición implícita?

El método es el de la definibilidad de Beth, en versión llana. Se supone que hay un concepto
desconocido —«quién es ciudadano»— y se lee cada uso como una condición sobre él: unos dicen quién
tiene que estar dentro, otros quién tiene que estar fuera, y muchos no dicen nada. Si todas las
condiciones dejan una sola respuesta posible, el texto ha definido el concepto sin decirlo. Si dejan
varias, la intersección es quién es seguro ciudadano y la unión quién lo puede ser. Si no dejan
ninguna, dos preceptos se contradicen sobre el concepto.

Para poder contar las respuestas posibles se reduce el mundo a nueve tipos de persona, que son los
que los veinte usos distinguen. Con nueve tipos hay 2⁹ = 512 maneras posibles de decir quién es
ciudadano, y el ordenador las prueba todas. Lo que sigue está demostrado así, caso por caso, y lo
comprueba `./scripts/comprobar.sh`. El desarrollo está en
`LeyEspanola/CE/Conceptos/Ciudadano.lean`.

## 1. El universo de personas

Cada tipo existe porque algún uso lo separa de sus vecinos.

| Tipo | Qué es | Uso que lo obliga |
|---|---|---|
| `espanolMayor` | español, mayor de edad, residente en España, persona física | arts. 23.1, 92.1, 125 |
| `espanolMenor` | español menor de edad | art. 12 con el 23.1 y la LOREG 2.1 |
| `espanolEnElExtranjero` | español mayor que reside fuera de España | art. 11.3 y LOREG 75.1 (censo de residentes ausentes) |
| `sociedadEspanola` | persona jurídica española | art. 125 con la STC 53/1983 |
| `ciudadanoUEResidente` | nacional de otro Estado de la Unión, residente en España | art. 13.2 reformado en 1992 y LOREG 176.1 |
| `extranjeroResidente` | nacional de un tercer Estado con residencia legal | arts. 13.1 y 9.1 |
| `extranjeroIrregular` | nacional de un tercer Estado en España sin residencia legal | arts. 13.1 y 18.4 |
| `extranjeroNoResidente` | nacional de un tercer Estado que no está en España | arts. 13.4 y 9.1 |
| `apatrida` | persona sin nacionalidad en España | art. 13.4 |

Lo que «ciudadano» no distingue: dentro del español, la nacionalidad de origen y la naturalizada; y
dentro de la persona jurídica, si es sociedad, asociación o fundación. Ningún uso de los veinte las
separa, de modo que el modelo no las separa tampoco.

## 2. Los veinte usos y la restricción de cada uno

«No restringe» significa que el precepto no permite decidir quién es ciudadano: o el destinatario de
la norma es el poder público, o la palabra es un adjetivo, o el precepto reenvía a otros derechos sin
nombrar a nadie. Se registra igual, con el motivo, porque un uso que no limita también es un dato.

| Uso | Lo que dice el texto | Restricción | Fuente |
|---|---|---|---|
| 9.1 | «Los ciudadanos y los poderes públicos están sujetos a la Constitución» | fuera el extranjero no residente | Sinopsis del art. 13 (sujeción de los extranjeros residentes) |
| 9.2 | «facilitar la participación de todos los ciudadanos en la vida política, económica, cultural y social» | no restringe: el destinatario es el poder público y «todos» no identifica | Sinopsis del art. 105 |
| 11.3 | «aun cuando no reconozcan a sus ciudadanos un derecho recíproco» | no restringe: son los ciudadanos de otro Estado | Sinopsis del art. 11 |
| 13.4 | «los ciudadanos de otros países y los apátridas podrán gozar del derecho de asilo» | no restringe: los trata como no ciudadanos y distingue al apátrida | texto del 13.4 |
| 18.4 | «el honor y la intimidad personal y familiar de los ciudadanos» | no restringe: el honor alcanza a las personas jurídicas y la intimidad no (duda 1) | Sinopsis del art. 18 |
| 23.1 | «Los ciudadanos tienen el derecho a participar en los asuntos públicos» con el 13.2 «solamente los españoles» | dentro los españoles; fuera la sociedad y los cinco no españoles | Sinopsis del art. 23, DTC 1/1992, LOREG 2.1 |
| rúbrica de la Sección 2.ª | «De los derechos y deberes de los ciudadanos» (arts. 30 a 38) | no restringe por sí sola; comparada con sus titulares, no cuadra (fricción 2) | Sinopsis del art. 53 |
| 30.4 | «deberes de los ciudadanos en los casos de grave riesgo» | no restringe: habilita a la ley | Sinopsis del art. 30 |
| 41 | «régimen público de Seguridad Social para todos los ciudadanos» | no restringe: mandato a los poderes públicos, «todos» es vocación universal | Sinopsis del art. 41, § 7.2 |
| 50 | «suficiencia económica a los ciudadanos durante la tercera edad» | fuera la sociedad | Sinopsis del art. 50 |
| 53.2 | «Cualquier ciudadano podrá recabar la tutela» | no restringe por sí solo: quien legitima para el amparo es el 162.1.b (duda 2) | CE 162.1.b |
| 61.1 | «respetar los derechos de los ciudadanos y de las Comunidades Autónomas» | no restringe: reenvío dentro del juramento del Rey | Sinopsis del art. 61 |
| 77.1 | «manifestaciones ciudadanas» | no restringe: es un adjetivo sobre el modo de presentación | Sinopsis del art. 77 |
| 86.1 | «los derechos, deberes y libertades de los ciudadanos regulados en el Título I» | no restringe: reenvío a los derechos del Título I | Sinopsis del art. 86 |
| 92.1 | «referéndum consultivo de todos los ciudadanos» | no restringe en el texto; la ley electoral lo remite al censo | Sinopsis del art. 92 |
| 104.1 | «seguridad ciudadana» | no es un uso del concepto: es un bien jurídico | Sinopsis del art. 104 |
| 105.a | «audiencia de los ciudadanos, directamente o a través de las organizaciones» | fuera la sociedad: las organizaciones son cauce, no ciudadanos | Sinopsis del art. 105 |
| 105.b | «acceso de los ciudadanos a los archivos y registros» | fuera la sociedad | Sinopsis del art. 105 |
| 124.1 | «derechos de los ciudadanos» | no restringe: mandato al Ministerio Fiscal | Sinopsis del art. 124 |
| 125 | «Los ciudadanos podrán ejercer la acción popular» | no restringe en el texto; con la LOPJ y la STC entran las personas jurídicas y salen los extranjeros | LOPJ 19.1, Sinopsis del art. 125 |

Cinco usos excluyen a alguien del universo —el 9.1, el 23.1, el 50 y el 105, este dos veces— y
ninguno, en el texto, incluye a nadie con carácter general. La inclusión no la hace el texto, la hace
la lectura: el 23.1 llama ciudadano al titular del derecho de sufragio, y de ahí sale todo lo demás.

## 3. Los resultados

### 3.1. Solo el texto: una definición única

De las 512 extensiones posibles, **una sola** cumple los veinte usos:

> Ciudadano = español, persona física, de cualquier edad y residente donde sea.

Es el resultado fuerte del piloto: el texto define el concepto sin decirlo. La edad no entra (el art.
12 fija la mayoría de edad pero no la condición de ciudadano), la residencia tampoco (el art. 11.3 y
la LOREG 75.1 tratan igual al español de fuera), y la persona jurídica queda fuera sin discusión (los
arts. 30.2 y 35.1 le atribuyen deberes militares y de trabajo, que solo caben en personas físicas).

La definición es completa en el universo: cada uno de los nueve tipos queda dentro o fuera. Lo que el
texto no hace es incluir a nadie por la vía de un derecho: la única inclusión es la del art. 13.2, que
llama titulares a los españoles. Quien busque en el texto una respuesta para el residente extranjero
no la va a encontrar: el 23.1 lo deja fuera y ningún precepto lo mete dentro.

Hay dos lecturas que mueven la frontera y se han dejado como criterios, no como silencios:

- Si el art. 13.2 cuenta como titularidad del derecho del art. 23, el residente de la Unión entra en
  el concepto para las municipales. Entonces hay dos extensiones posibles, que solo discrepan en él:
  seguro ciudadano siguen siendo los tres españoles, y posible lo es además el residente de la Unión.
  Es la lectura que la Sinopsis del art. 11 describe al llamar a los ciudadanos europeos «la
  excepción» de la coextensión entre nacionalidad y ciudadanía, y por eso la adoptada es la otra.
- Si la mayoría de edad es condición de la ciudadanía y no solo del ejercicio del sufragio, la
  definición se estrecha a los españoles mayores. La Sinopsis del art. 11 dice que nacionalidad y
  ciudadanía son coextensas, de modo que un menor español sería ciudadano y no votante: es la lectura
  adoptada.

### 3.2. Con las fuentes de desarrollo: ninguna

Al añadir lo que dicen la LOREG, la LOPJ y la STC 53/1983, **no queda ninguna** extensión compatible
con todo. La causa es una sola y se puede aislar: sin la STC 53/1983 el conjunto vuelve a tener una
extensión única; con ella, se vacía.

La STC 53/1983 dice que «ciudadanos españoles» en la acción popular del art. 125 comprende a las
personas jurídicas, y la LOPJ 19.1 reserva esa acción a «los ciudadanos de nacionalidad española».
Para el art. 23.1, en cambio, una sociedad no puede ser ciudadana. Las dos cosas no caben en un solo
concepto.

La regla de edad de la LOREG 2.1 no se puede añadir por fuera: el texto ya cuenta al menor como
español y las dos cosas juntas no se cumplen. Por eso la edad es un criterio —una lectura del 23.1—
y no una fuente más. El módulo lo demuestra: añadirla como fuente externa vacía el conjunto.

### 3.3. Las tres familias y sus definiciones

Como no hay una definición para todos los usos, se agrupan en familias compatibles. Cada familia es
una lectura coherente del término, y hay un teorema por familia.

| Familia | Definición que extrae | Usos que la sostienen | Extensiones |
|---|---|---|---|
| Sufragio | ciudadano = titular de los derechos políticos: los españoles que votan | 23.1, 92.1, 13.2, LOREG 2.1 y 4.1 | 1: español mayor, residente o en el extranjero |
| Acción popular | ciudadano = quien puede ejercer la acción popular y participar en la Administración de Justicia | 125, 53.2, LOPJ 19.1, STC 53/1983 | 2, con cotas |
| Ordenamiento | ciudadano = toda persona sujeta al ordenamiento y administrada | 9.1, 41, 105, 124.1 | 1: todos menos el extranjero no residente |

La familia del sufragio define: español, mayor de edad, residente aquí o fuera. Es la lectura que la
Sinopsis del art. 11 avala al decir que nacionalidad y ciudadanía son coextensas por la lectura
conjunta de los arts. 13.2 y 23.1.

La familia de la acción popular no decide la edad, porque el art. 125 cubre también el Jurado y la
edad del Jurado la fija la LO 5/1995, que no está entre las fuentes. Por eso deja dos extensiones y
sus cotas son:

- **seguro ciudadano**: español mayor residente, español mayor en el extranjero y sociedad española;
- **puede ser ciudadano**: los tres anteriores y el español menor.

Es el único sitio del piloto donde salen cota inferior y cota superior en vez de una respuesta única.

La familia del ordenamiento es la más ancha: toda persona sujeta al ordenamiento español, con
independencia de nacionalidad, edad, papeles o naturaleza física o jurídica. Deja fuera solo al
extranjero que no está en España, porque el art. 9.1 no lo alcanza.

## 4. Las incompatibilidades, con casos

**Caso 1. La sociedad española.** Una sociedad anónima española puede ejercer la acción popular del
art. 125 —así lo dice la LOPJ 19.1 con la STC 53/1983— y no puede votar en el referéndum consultivo
del art. 92.1, que es «de todos los ciudadanos» y se ejerce personalmente (LOREG 4.1). Si «ciudadano»
fuera un solo concepto, una de las dos cosas estaría mal.

**Caso 2. El extranjero residente.** Un residente marroquí con veinte años en España está sujeto a la
Constitución por el art. 9.1, es administrado para el 105 y el 41 lo alcanza en su «todos»; y no es
ciudadano para el art. 23.1, que reserva el derecho a los españoles. Las familias del ordenamiento y
del sufragio no tienen ninguna extensión común.

**Caso 3. La rúbrica de la sección.** La rúbrica de la Sección 2.ª llama «ciudadanos» a los titulares
de los arts. 30 a 38, y entre ellos el art. 31.1 pone a «Todos contribuirán», que alcanza al
extranjero residente que tributa; el art. 23.1 lo deja fuera. Leída como identificación de sus
titulares, la rúbrica vacía el concepto.

Las tres familias son incompatibles de dos en dos, y está demostrado: no hay ninguna extensión que
sirva a dos de ellas a la vez.

## 5. La equiparación del catálogo del Capítulo segundo

`Titular.espanoles` (`CE/TituloI/Capitulo2.lean:405`) mete en el mismo término «los españoles» y «los
ciudadanos», y de ahí saca que los derechos así titulados no alcanzan a los extranjeros. El piloto
dice tres cosas:

1. **Coincide con el texto.** La extensión que deja la equiparación —los tres españoles— es
   exactamente la única extensión compatible con los veinte usos del texto. Como lectura del texto,
   es correcta: es el resultado de Beth.
2. **No sirve para el art. 125.** La sociedad que el 125 admite no está en el término, y el catálogo
   no tiene un tercero para personas jurídicas. Para el 125 la respuesta está en
   `PuedeEjercerAccionPopular` (`CE/TituloVI.lean`), que sí la tiene.
3. **No sirve para el art. 9.1.** El extranjero residente está sujeto a la Constitución y el
   catálogo lo deja fuera de «los ciudadanos». El 9.1 no es un derecho del catálogo, pero la
   definición del término sí es la misma.

**Corrección propuesta** (no aplicada, porque el módulo es de otro capítulo): mantener
`Titular.espanoles` como lectura del texto y añadir en su comentario la nota que hoy no tiene,
distinguiendo los tres sentidos —«españoles» del 19, 23 y 30, «ciudadanos» del 9.1, 41 y 105, y
«ciudadanos» del 125 con la STC 53/1983—, o partir el término en dos, `espanoles` y `ciudadanos`, con
alcances distintos frente a extranjeros. Lo que no debería quedar es la equiparación sin nota, porque
el propio texto la desmiente en cuanto se mira el 9.1.

## 6. Dudas

1. **El honor de las personas jurídicas (art. 18.4).** El precepto protege «el honor y la intimidad
   personal y familiar de los ciudadanos». El honor alcanza a las personas jurídicas y la intimidad
   familiar no, así que el precepto no permite decidir si una sociedad es ciudadana para el 18.4. No
   se computa.
2. **El art. 53.2 como identificación de su clase.** Si «cualquier ciudadano» se lee como la clase de
   legitimados para el amparo, el texto se contradice ya solo: el 162.1.b legitima a «toda persona
   natural o jurídica que invoque un interés legítimo» y el 23.1 reserva el derecho a los españoles.
   La lectura adoptada es la contraria, y la contradicción se pone de manifiesto con la STC 53/1983.
   El módulo demuestra que ninguna extensión compatible con el texto hace ciudadanos a todos.
3. **La edad del Jurado (art. 125).** El 125 cubre la acción popular y el Jurado; la edad para el
   Jurado la fija la LO 5/1995, que no está entre las fuentes, de modo que la familia de la acción
   popular deja al menor sin decidir.
4. **El voto del español en el extranjero.** Vota al Congreso por la LOREG 75.1, pero el referéndum
   del 92.1 se rige por la LO 2/1980, que no está entre las fuentes: no consta que vote, y el modelo
   lo deja dentro del concepto con el texto y con la LOREG.
5. **Las organizaciones del 105.a.** La lectura adoptada —«a través de» es cauce, no titularidad—
   deja fuera a la sociedad. La lectura contraria la metería dentro del 105, y el texto seguiría
   teniendo una sola extensión, porque el 23.1 la excluye igual.

## 7. ¿Justifica una fricción nueva?

Sí, dos.

**Fricción 1 (arts. 23.1 y 125).** «Ciudadano» no puede significar lo mismo en los dos preceptos: la
LOPJ 19.1, con la STC 53/1983, hace ciudadana a una sociedad española para la acción popular y el
art. 23.1 no admite personas jurídicas. Consecuencia demostrada: el conjunto compatible con los veinte
usos y las fuentes de desarrollo es vacío, y las familias del sufragio y de la acción popular no
tienen ninguna extensión común.

**Fricción 2 (art. 23.1 y rúbrica de la Sección 2.ª con el art. 31.1).** La rúbrica llama
«ciudadanos» a los titulares de los arts. 30 a 38, entre ellos el «Todos» del 31.1, que alcanza al
extranjero residente; el art. 23.1 lo deja fuera. Leída como identificación, la rúbrica vacía el
concepto.

Las dos están anotadas como `Fricción:` en el módulo, y `scripts/auditoria.py` las recoge en
`auditoria/CE.md`.

## 8. Lo que esto no demuestra

- El universo de nueve tipos es una decisión del modelo. Si un uso necesitara un tipo más —por
  ejemplo, distinguir al español naturalizado del de origen—, habría que rehacer la cuenta. Se ha
  comprobado que ninguno de los veinte usos lo necesita.
- La lectura de cada uso como clase de destinatarios es una decisión interpretativa, documentada y
  con fuente. La lectura contraria —solo lo que el precepto prohíbe— daría un conjunto más ancho y
  está disponible en el código, pero deja el concepto casi sin contenido: solo el 23.1 diría algo.
- Que el concepto sea incoherente en el texto no significa que las normas sean inaplicables: significa
  que la palabra cubre clases distintas y que el intérprete tiene que elegir cuál usa en cada
  precepto. Es lo que hacen el legislador y el Tribunal, y por eso el resultado no es un defecto del
  modelo, sino una propiedad del texto.
