# Errores de redacción en las normas de `fuentes/es/`

Las dieciocho normas de `fuentes/es/` —la Constitución y las diecisiete leyes y reglamentos de la
tabla de `fuentes/FUENTES.md`— remiten unas a otras constantemente: «el artículo 59.3 de esta
Ley», «los artículos 41 a 46 y 49», «la letra d) del artículo 32.2 de este Reglamento». Cada una
de esas remisiones es una promesa: el precepto citado existe, tiene ese apartado, esa letra, y
está en vigor. Este informe comprueba las 3.437 remisiones del corpus una a una contra la
estructura real del texto y tria los 97 casos en que la promesa no se cumple a primera vista.

El método es el del trabajo de Lexifina con el *Title 26* del código fiscal de EE. UU.: la mayor
parte de las remisiones resuelven, unas pocas no resuelven porque la redacción cambió y el texto
no se actualizó, y distinguir unas de otras exige leer el contexto. El resultado son **ocho
errores**, cada uno con un teorema de Lean que lo certifica, **dos dudosos** que no se pueden
cerrar con el texto en la mano y 87 candidatos que no son errores.

## Método

### 1. Extracción (`scripts/redaccion.py`)

Un lector propio del Markdown de legalize-es saca, para cada norma, artículos y disposiciones con
sus apartados, letras y números, y marca lo que el BOE rotula como `**(Derogado)**`,
`**(Suprimido)**` o `**(Sin contenido)**`. Necesita lector propio porque `norma.leer` delimita
preceptos y no baja a apartados, letras ni notas; de `norma.py` se reutilizan las tablas
(`CAPITULOS`, `UNIDADES`, `ORDINALES`, `DECENAS`, `TIPOS_DISP`) para que las claves casen con las
citas `[CE 87.1]` de la formalización, y un test comprueba que las claves que salen de los dos
lectores son las mismas en la Constitución y en el IRPF. Las rotulaciones irregulares de estas
dieciocho normas —las fórmulas `### PIVA~t~ = …` del texto refundido de Haciendas Locales, las
subsecciones de ese texto y de la Ley 40/2015, el `# LIBRO II` de la LOPJ, las secciones
`#### Sección *1.ª*` y las rúbricas `##### I. Presentación de enmiendas.` del Reglamento del
Congreso, el `## «TÍTULO V…»` entre comillas de la Ley 40/2015 o las finales rotuladas
`###### Primera.` de la Ley Orgánica 9/1983— las entienden los dos lectores: `norma.leer` las
trata como encabezado o como texto según nombren estructura, y no corta ya el cuerpo del artículo
por la mitad.

Sobre ese texto se buscan las remisiones con expresiones regulares: `artículo N`,
`apartado N del artículo M`, `letra x) del apartado N`, `el apartado anterior`, `los artículos N a
M`, `la disposición adicional N`, `el artículo N.M`, y los números en letras («artículo cincuenta
y tres, dos»). Una remisión es **interna** cuando no lleva detrás el nombre de otra norma. Las que
lo llevan se resuelven contra esa norma si está en `fuentes/es/` (la LOREG citando la Constitución,
el RIRPF citando la LIRPF) y se dejan fuera si no lo está: 476 remisiones apuntan a normas que no
están en el corpus (el Estatuto de los Trabajadores, la Ley General Tributaria, la Ley de
Enjuiciamiento Civil…) y no hay texto contra el que comprobarlas.

Cada remisión se clasifica en `resuelve` (2.870), `externa` (476), `apartado_inexistente` (40),
`letra_inexistente` (30), `derogado` (11), `precepto_inexistente` (10) o `ambigua` (0). Aparte, las
comprobaciones de forma añaden 15 candidatos que no son remisiones: `numeracion` (9), `comillas` (3)
y `parentesis` (3).

Las comprobaciones de forma miran, apartado a apartado, los paréntesis y las comillas «» sin
cerrar, los saltos y las repeticiones en la numeración de apartados y letras (admitiendo los
reinicios, que el BOE usa al enumerar dentro de un párrafo) y los artículos que aparecen dos veces.
Se saltan las disposiciones que reforman otra norma: su texto va entre comillas y con la numeración
del precepto reformado, así que un ««» sin cerrar ahí no dice nada de esta ley.

### 2. Triage

La salida bruta (`redaccion/candidatos.tsv`) no es el resultado: es la lista de sospechosos. Cada
uno lleva un veredicto escrito a mano en `redaccion/hallazgos.tsv`, con su justificación:

- **`error`** — leída en el texto vigente, la remisión no puede significar lo que dice;
- **`intencionado`** — la remisión cita a propósito una redacción anterior: una transitoria, una
  cita histórica, un precepto derogado que la propia disposición mantiene;
- **`falso_positivo`** — el extractor se equivocó al leer; cuando se puede, se corrige el extractor
  para que el número baje (las repeticiones de una misma remisión en el mismo sitio se funden: de
  106 apariciones a 97 candidatos, y las correcciones del triage quitaron los falsos positivos de
  lectura);
- **`dudoso`** — no se puede verificar con el texto en la mano, con el motivo escrito.

Para un `error` la justificación se apoya en lo que se puede comprobar: la redacción vigente (los
apartados y letras que el precepto citado tiene hoy), la nota al pie del BOE que dice qué reforma
lo cambió y cuándo, y el propio texto de la norma que remite. No hay nada de memoria: lo que no se
pudo verificar quedó como `dudoso`.

### 3. Certificado en Lean

`scripts/redaccion.py lean` lee `hallazgos.tsv` y escribe un módulo por norma con errores
(`LeyEspanola/Redaccion/<Sigla>.lean`), importados desde `LeyEspanola/Redaccion.lean`, con:

- el **dato finito** del precepto citado, leído del corpus al generar: los apartados que tiene
  (`apartadosArt59 : List Nat := [1, 2]`), las letras que tiene o su estado
  (`estadoArt45 : Estado := .derogado`);
- un **teorema** por error, comprobado con `decide`, con el texto de la remisión, la ubicación y el
  veredicto en el docstring;
- un `example` por dato que enseña un caso que sí cumple, para que se vea que la lista no está
  vacía por accidente.

No hay `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by` ni `unsafe`: lo comprueba
`comprobar.sh` con un `grep` sobre todo el árbol.

### 4. Cómo se reproduce

```
python3 -I scripts/redaccion.py resumen       # recuento por tipo y veredicto
python3 -I scripts/redaccion.py candidatos    # regenera redaccion/candidatos.tsv
python3 -I scripts/redaccion.py veredictos    # falla si queda un candidato sin triar
python3 -I scripts/redaccion.py lean          # regenera LeyEspanola/Redaccion/
python3 -I scripts/redaccion.py lean --check  # falla si los módulos no están al día
./scripts/comprobar.sh                        # todo, con el paso «Errores de redacción»
```

## Recuentos

| norma | candidatos | `error` | `dudoso` | `intencionado` | `falso_positivo` |
|---|---|---|---|---|---|
| CE | 0 | 0 | 0 | 0 | 0 |
| LOTC | 3 | 2 | 0 | 1 | 0 |
| LOFCA | 0 | 0 | 0 | 0 | 0 |
| LODP | 0 | 0 | 0 | 0 | 0 |
| LOAES | 0 | 0 | 0 | 0 | 0 |
| RC | 2 | 0 | 0 | 0 | 2 |
| EOMF | 2 | 1 | 1 | 0 | 0 |
| LORD | 0 | 0 | 0 | 0 | 0 |
| LOREG | 2 | 0 | 0 | 1 | 1 |
| LOPJ | 15 | 3 | 1 | 1 | 10 |
| RS | 1 | 1 | 0 | 0 | 0 |
| LG | 0 | 0 | 0 | 0 | 0 |
| TRLHL | 11 | 0 | 0 | 0 | 11 |
| LODN | 1 | 0 | 0 | 0 | 1 |
| LIRPF | 28 | 0 | 0 | 6 | 22 |
| RIRPF | 29 | 1 | 1 | 4 | 23 |
| LOEPSF | 0 | 0 | 0 | 0 | 0 |
| LRJSP | 3 | 0 | 0 | 0 | 3 |
| **total** | **97** | **8** | **2** | **13** | **74** |

La Constitución sale con cero candidatos: sus remisiones internas resuelven todas, incluido el
artículo 135, que se remite a sí mismo tras la reforma de 2011 con la numeración que él mismo fija.

## Los ocho errores

### 1. LOTC 73.1 remite al artículo 59.3, que no existe

- **Texto**: «En el caso en que alguno de los órganos constitucionales a los que se refiere el
  artículo 59.3 de esta Ley, por acuerdo de sus respectivos Plenos, estime que otro de dichos
  órganos adopta decisiones asumiendo atribuciones…».
- **Por qué es un error**: el artículo 59 de la Ley Orgánica 2/1979 tiene dos apartados desde la
  reforma de la Ley Orgánica 7/1999 —los conflictos de competencia y los conflictos de
  atribuciones—; el apartado 3 no existe. El propio BOE anota al pie del 73.1: «En la actualidad,
  artículo 59.1.c), conforme a la redacción dada por la Ley Orgánica 7/1999». El texto del 73.1 no
  se actualizó al renumerar el 59.
- **Certificado**: `LeyEspanola.Redaccion.LOTC.art_73_1_apartado_inexistente`, con
  `apartadosArt59 : List Nat := [1, 2]` y la proposición `(3 : Nat) ∉ apartadosArt59`.

### 2. LOTC 46.1.a legitima para el amparo «en los casos» de un artículo derogado

- **Texto**: «En los casos de los artículos cuarenta y dos y cuarenta y cinco, la persona
  directamente afectada, el Defensor del Pueblo y el Ministerio Fiscal.»
- **Por qué es un error**: el artículo 45 está `**(Derogado)**` por la disposición derogatoria de
  la Ley Orgánica 8/1984, de 26 de diciembre, y ninguna disposición transitoria lo mantiene para
  los procesos pendientes. La letra a) del 46.1 sigue legitimando para un supuesto que ya no
  existe.
- **Certificado**: `LeyEspanola.Redaccion.LOTC.art_46_1_a_destino_derogado`, con
  `estadoArt45 : Estado := .derogado` y la proposición `¬ Estado.aplicable estadoArt45`.

### 3. EOMF 20.1.b remite al artículo 87 ter.2 de la LOPJ, suprimido

- **Texto**: «Intervenir, por delegación del Fiscal General del Estado, en los procesos civiles
  comprendidos en el artículo 87 ter.2 de la Ley Orgánica del Poder Judicial.»
- **Por qué es un error**: el artículo 87 ter de la LOPJ está `**(Suprimido)**` por el artículo
  1.26 de la Ley Orgánica 1/2025, de 2 de enero (BOE-A-2025-76). La misma ley reformó, por su
  disposición final 5.3, las letras a), d) y e) del apartado 1 del artículo 20 del Estatuto —el
  BOE lo anota al pie— y dejó la b) apuntando a un precepto que ya no existe.
- **Certificado**: `LeyEspanola.Redaccion.EOMF.art_20_1_b_destino_suprimido`, con
  `estadoLOPJArt87ter : Estado := .suprimido` y la proposición `¬ Estado.aplicable
  estadoLOPJArt87ter`. Es el único error cuya norma citada no es la que lo contiene, y por eso el
  dato lleva la sigla delante.

### 4. RS 160.2.e remite al artículo 20.2 de su propio Reglamento, suprimido

- **Texto**: «Las que supongan una solicitud de informe que deba presentarse conforme al artículo
  20.2 de este Reglamento.»
- **Por qué es un error**: el apartado 2 del artículo 20 está `**(Suprimido)**` por el artículo
  único.15 de la Reforma del Reglamento de 12 de noviembre de 2025 (BOE-A-2025-23055): el
  Reglamento del Senado ya no regula el informe que la letra e) sigue exigiendo.
- **Certificado**: `LeyEspanola.Redaccion.RS.art_160_2_e_destino_suprimido`, con
  `estadoArt20Apartado2 : Estado := .suprimido`.

### 5. LOPJ 349.2 remite al artículo 118.2 y 3, derogado

- **Texto**: «… éste quedará adscrito a disposición del Presidente del Tribunal Superior de
  Justicia, en los términos establecidos en el artículo 118.2 y 3.»
- **Por qué es un error**: los artículos 107 a 148 de la LOPJ (título II del libro II, el
  Consejo General del Poder Judicial) están `**(Derogados)**` desde el 4 de diciembre de 2013 por
  la disposición derogatoria de la Ley Orgánica 4/2013 (BOE-A-2013-7061). Esa ley trasladó el
  Consejo a un libro VIII nuevo (arts. 558 a 642) para no duplicar numeraciones y no da ninguna
  regla para leer las remisiones a la numeración antigua: sus únicas reglas de remisión (DT 6.ª
  y 7.ª) son para la Comisión de Calificación y los instructores disciplinarios. Comprobado en el
  texto de la ley en el BOE.
- **Certificado**: `LeyEspanola.Redaccion.LOPJ.art_349_2_destino_derogado`, con
  `estadoArts107a148 : Estado := .derogado` (el texto consolidado publica los 107 a 148 como
  un solo encabezado).

### 6. LOPJ 424.2 remite a los artículos 142 y 143, derogados

- **Texto**: «… el interesado podrá interponer recurso de alzada ante el Pleno del Consejo General
  del Poder Judicial, en los términos establecidos en los artículos 142 y 143 de esta ley.»
- **Por qué es un error**: el mismo bloque derogado por la LO 4/2013, sin regla de
  correspondencia.
- **Certificado**: `LeyEspanola.Redaccion.LOPJ.art_424_2_destino_derogado`.

### 7. LOPJ DA1.2 remite a la potestad reglamentaria del artículo 110, derogado

- **Texto**: «… salvo cuando la competencia para ello corresponda al Consejo General del Poder
  Judicial a tenor de lo que dispone el artículo 110.»
- **Por qué es un error**: el mismo bloque derogado por la LO 4/2013, sin regla de
  correspondencia.
- **Certificado**: `LeyEspanola.Redaccion.LOPJ.DA1_2_destino_derogado`.

### 8. RIRPF 72.2 remite a un artículo 20.3 de la LIRPF que ya no existe

- **Texto**: «A efectos de la reducción por rendimientos del trabajo obtenidos por personas con
  discapacidad prevista en el artículo 20.3 de la Ley del Impuesto, los contribuyentes con
  discapacidad deberán acreditar la necesidad de ayuda de terceras personas…».
- **Por qué es un error**: el artículo 20 de la LIRPF tenía cuatro apartados en el texto de 2006 y
  su apartado 3 era, efectivamente, la reducción por discapacidad (3.200 euros, 7.100 con ayuda de
  terceras personas o movilidad reducida). El art. 1.12 de la Ley 26/2014, de 27 de noviembre,
  reescribió el artículo sin apartados numerados y llevó la reducción al artículo 19.2.f), párrafo
  segundo, con 3.500 y 7.750 euros, y el Reglamento no se adaptó: la remisión apunta a un apartado
  que no existe desde el 1 de enero de 2015.
- **Certificado**: `LeyEspanola.Redaccion.RIRPF.apartado_inexistente`.

## Los dos dudosos

No se pudieron cerrar con el texto en la mano. Se quedan como están, con el motivo escrito, porque
un `error` que resulta ser intencionado es peor que un dudoso.

| ubicación | remisión | por qué no se cierra |
|---|---|---|
| EOMF 20 | comillas «» | el apartado 4 acaba en un `»` sin ningún `«` que lo abra; el texto del BOE no trae la apertura, pero no se puede saber si el cierre huérfano está en el BOE o lo añadió la conversión a Markdown |
| LOPJ 468bis | apartados `[1, 1, 2, 3]` | el artículo tiene dos apartados numerados «1.»; parece una renumeración pendiente, pero también podría ser una segunda serie deliberada, y no aparece la reforma que lo explique |

Tres candidatos de la LOPJ (349.2, 424.2 y DA1.2) estuvieron aquí en la primera pasada y se
cerraron como errores al comprobar en el BOE que la LO 4/2013 no trae regla de correspondencia
para los artículos 107 a 148 que deroga.

### Los tres dudosos del Reglamento del IRPF, cerrados con el BOE consolidado

Se cerraron con las versiones del BOE consolidadas por fecha: dos eran falsas alarmas del extractor
y uno, un error de remisión que provocó una reforma de la ley.

- **RIRPF 50 — `falso_positivo`.** Remite a «los artículos 51.8 y 53.4 … de la Ley del Impuesto».
  El artículo 51 de la LIRPF tiene nueve apartados (el 8 es el supuesto de disposición de derechos
  consolidados de sistemas de previsión social, el mismo al que remite el 53.4), así que la
  remisión resuelve. El extractor buscaba el «51.8» en el propio Reglamento, cuyo artículo 51 es de
  un solo párrafo.
- **RIRPF 60 bis — `falso_positivo`.** El apartado 4 existe: el BOE lo publica pegado al primer
  número de su lista, «4.1.º La tramitación del abono anticipado se efectuará de acuerdo con el
  siguiente procedimiento», y el extractor solo cuenta los apartados rotulados con el punto
  escapado, de modo que se saltaba el 4. Ni el Real Decreto 1003/2014, que añadió el artículo, ni
  el 1461/2018, que lo modificó, tocaron la numeración.
- **RIRPF 72.2 — `error`.** El artículo 20.3 de la LIRPF existió hasta el 31 de diciembre de 2014 y
  el art. 1.12 de la Ley 26/2014 lo renumeró fuera de la ley sin adaptar el Reglamento; el detalle
  está en el error 8.

## Los trece intencionados

Son remisiones que en el texto vigente no resuelven y que están bien así: disposiciones
transitorias que conservan la redacción anterior (LIRPF DT6, DT16, DT24, DT25.4, DT27; RIRPF DT9,
DT10, DT14, DT16), una disposición adicional de la LOREG que describe «las causas de
inelegibilidad establecidas por resolución judicial… ahora suprimidas», y la disposición transitoria
octava de la LOPJ, que sigue contando el plazo «a que se refiere el apartado 3 del artículo 357» con
la redacción de 1985 porque es derecho transitorio. Dos más salieron de la lista de errores en la revisión: el tramo «artículos 41 a 46 y 49» del
LOTC 50.1.a se redactó con la LO 6/2007, cuando el 45 llevaba veintitrés años derogado, y un tramo
que atraviesa un precepto vacío no dice nada falso; y la LIRPF DA29.2 regula una deducción por
obras pagadas en 2011 y 2012, con la redacción del RDL 5/2011, cuando el 68.7 existía: es una regla
de periodos pasados, como las transitorias. Es exactamente lo que la instrucción del encargo
señalaba como «lo que no es un error».

## Los 74 falsos positivos

El extractor se equivocó al leer, y en cada caso se corrigió lo que se pudo:

- **Niveles anidados**: el «3.º» de una enumeración dentro de una letra, la «norma 3.ª» de las
  bases de una subvención, la «letra A» de un anexo o el «1.b).4.º» de un cuestionario no son
  apartados ni letras del precepto. Se distinguen por el contexto y por el nivel de numeración.
- **«Dicho artículo», «el citado artículo», «la misma ley»**: la remisión relativa se resuelve
  contra la última mención, y «la misma ley» se lee como la Ley 6/2023 cuando la disposición que lo
  dice es suya.
- **Claves duplicadas del TRLHL**: el texto refundido repite encabezados de disposición en las
  secciones que reforman anexos, y eso no es un artículo duplicado.
- **Numeración con reinicios**: el BOE vuelve a empezar en «a)» al enumerar dentro de un párrafo;
  no es un salto.
- **Remisiones a letras de otro apartado**, que se leían contra el apartado en que están escritas.

## Limitaciones

- **Solo se audita lo que el extractor ve.** Una remisión escrita de una forma que no está en las
  expresiones regulares —«el precepto segundo del capítulo anterior», «el artículo siguiente»— no
  aparece, y su ausencia no es un hallazgo. Los artículos citados con ordinal en letras («artículo
  segundo») tampoco se reconocen: en el corpus se citan siempre con cifras o con cardinales.
- **Una remisión que resuelve puede estar mal.** Si una reforma renumeró el precepto y el número
  nuevo también existe, el extractor no lo nota: solo se detectan los destinos que no existen o
  están vacíos. El 73.1 de la LOTC se detectó porque el 59.3 no existe; si hubiera quedado un 59.3
  con otro contenido, no habría salido.
- **La derogación se lee del rótulo.** Un artículo marcado `**(Derogado)**` cuenta como vacío,
  aunque el texto consolidado siga publicando su contenido histórico (el título II de la LOPJ) y
  aunque una transitoria lo mantenga para procesos pendientes (eso último hay que verlo a mano, y
  por eso el triage es humano).
- **Las normas que no están en `fuentes/` no se comprueban**: 476 remisiones quedan fuera. Las más
  citadas son el Estatuto de los Trabajadores, la Ley General Tributaria, la Ley de Enjuiciamiento
  Civil y la Ley 39/2015.
- **El corpus es Markdown de legalize-es**, no el BOE: la conversión puede añadir o perder un
  paréntesis o una comilla. Por eso los descuadres de forma se trian a mano y el de EOMF 20 quedó
  como dudoso.
- **La comprobación de forma es superficial**: no mira la concordancia, ni los artículos
  inexistentes citados en letras, ni los «apartados 1 y 2» donde solo hay 1.
