# G1 · 5.Tres `familiaNumerosaRestoCasos`: ¿extracción, plantilla o caso ciego?

Diagnóstico de solo lectura. No se ha tocado ninguna ficha, ningún fichero de `pipeline/` ni Lean.
No se ha ejecutado `pipeline/ejecutar.sh`. Las cifras que se dan como «lo que da la ficha» se han
evaluado con el espejo Python `pipeline/modelo.py`, que es el mismo evaluador que emite el Lean
(`generar.py` → `lean_ficha`), y coinciden con los `example … := by decide` del módulo generado que
se citan. No se ha compilado el proyecto en este worktree (no hay `.lake`): los valores Lean citados
son los que están escritos y commiteados en `LeyEspanola/Territorial/Fichas/Galicia.lean`.

## Veredicto

**El error es de EXTRACCIÓN (ficha), no de plantilla y no de caso ciego.**

En concreto: la ficha `familiaNumerosaRestoCasos` no recoge en `condiciones` la delimitación del
supuesto de la letra b) —«en el resto de los casos», es decir, familias numerosas con **más de dos**
hijos/as—, que el extractor dejó solo en `requisitos` (texto que nadie comprueba). Por eso la ficha
se aplica también a familias numerosas de dos hijos/as y se solapa con la de la letra a), y el grupo
`familiasNumerosas` puede dar 500 € (con `mejorDe`) o 750 € (sumando 250 € de la letra a) más 250 €
por cada uno de los dos hijos) donde la ley da **250 €**.

Dos matices que el informe del piloto mezcla y conviene separar:

1. **No falta ningún constructor en la plantilla.** `Cuantia.fija`, `Cuantia.fijaConBase`,
   `Condicion` con `hijos`/`mayorQue`/`desde`, `mejorDe`, `seProrratea`, `cotitulares` y
   `repartoEnEjercicios` existen y se usan en esta misma ficha. La condición que falta se puede
   escribir en el JSON de hoy (y pasa `validar.py`, comprobado más abajo).
2. **El 250/750 del contraste sí es un caso mal planteado**, pero en el otro sentido del que sugiere
   el titular: los «ejemplos de la guía» se construyen sin `unidades`, así que la ficha de importe
   «por hijo» se evalúa con una unidad y da 250 € donde la guía dice 750 €. Y el árbitro cerró como
   «caso» (descartando al asesor) tres discrepancias de 5.Tres en las que el asesor tenía razón
   según el Manual de la AEAT.

## 1. Lo que dice el texto

Ley: art. 5.Tres del Texto Refundido de las disposiciones legales de la Comunidad Autónoma de Galicia
en materia de tributos cedidos (Decreto Legislativo 1/2011), en `fuentes/es/BOE-A-2011-18161.md`
(líneas 275-292):

- 5.Tres.1: 250 € por dos descendientes con derecho al mínimo por descendientes.
- **5.Tres.2.a)** «en caso de que se trate de familias de hasta dos hijos/as, 250 euros, salvo que
  disfruten del título de categoría especial, en cuyo caso será de 400 euros.»
- **5.Tres.2.b)** «en el resto de los casos, la deducción se incrementará en 250 euros adicionales
  **por cada hijo/a**.»
- 5.Tres.2, párrafo final: «las deducciones anteriores se duplicarán» con grado de discapacidad ≥ 65 %.
- 5.Tres.3: prorrateo por partes iguales entre los contribuyentes con derecho sobre los mismos
  descendientes.
- **5.Tres.4** «Las deducciones previstas en este apartado son incompatibles entre sí.»

Manual práctico de Renta 2025 de la AEAT, en `fuentes/contraste/aeat-irpf-2025-galicia.md`
(líneas 126-144 y 164-168):

- «250 euros, en caso de que se trate de familias de hasta dos hijos/as.»
- «400 euros, en caso de que se trate de familias de hasta dos hijos/as que disfruten del título de
  categoría especial.»
- **«Incremento adicional de 250 euros por cada hijo/ja en el resto de los casos (familias numerosas
  con más de dos hijos/as).»** y, con discapacidad ≥ 65 %, «Incremento adicional de 500 euros por
  cada hijo/a en el resto de los casos.»
- Prorrateo (línea 164) e incompatibilidad con «Para familias con dos hijos e hijas» (línea 168).

Observación que importa para el arreglo: el BOE **no escribe «más de dos»**; dice «en el resto de
los casos», y es el Manual el que lo explicita como «familias numerosas con más de dos hijos/as».
La delimitación es, por tanto, una interpretación que hay que poder citar, no una cifra que esté
literalmente en la ley.

## 2. Lo que hace hoy la ficha y el Lean

Ficha `pipeline/fichas/galicia/5.Tres.json`, `familiaNumerosaRestoCasos` (líneas 255-300):

- `cuantia`: `tipo: fija`, `por_unidad: 250`, `importe_base: null`, `unidad`: «hijo/a … (el importe
  se multiplica por el número de hijos/as)».
- `condiciones`: **una sola**, `[[{"dato": "familia_numerosa"}]]`. No hay ninguna condición sobre
  `hijos`.
- La regla del «resto de los casos» está únicamente en `requisitos`: «Se aplica en el resto de los
  casos, es decir, en las familias numerosas con más de dos hijos/as…». `requisitos` es prosa del
  docstring: no la comprueba el kernel.
- `grupo_exclusion: "familiasNumerosas"`, `incompatible_con: ["5.Tres.1"]`: metadatos de integración.
- `dudas[0]` y `criterios[0]` documentan la ambigüedad de la cuantía (¿250 € por hijo o 250 € de base
  más 250 € por hijo?) y adoptan la lectura de la AEAT (250 € por hijo, sin base).

Lean generado, `LeyEspanola/Territorial/Fichas/Galicia.lean`:

- `def familiaNumerosaRestoCasos (c : Criterios := {})` (línea 761): rama `incrementoPorHijoSinCuantiaBase
  = true` → `cuantia := .fija (euros 250) none`, `condiciones := [[{ dato := .familiaNumerosa, … }]]`.
  Es decir: **250 € × `Situacion.unidades`, sin mirar `hijos`**.
- `def familiasNumerosasVariantes` (línea 1969) = las tres fichas del 2, pensada para `mejorDe`
  (`LeyEspanola/Territorial/FichaDeduccion.lean:560`), que elige la mayor y no suma.
- `example` ya escritos en el módulo: `{ familiaNumerosa := true, unidades := 2 } = 250 € × 2 = 500 €`
  (línea 780, **con `hijos` = 0 en la situación**), `{ unidades := 3 } = 750 €` (línea 782),
  `{ compartida := true } = 125 €` (línea 783).
- No hay ningún `example` de la guía para esta ficha: el ejemplo de la AEAT (750 € con tres hijos) no
  coincide —sale 250 €— y `generar.py` solo emite los que coinciden (`generar.py:205`); de ahí los
  30/38 ejemplos de la guía que recoge `galicia-revision.md`.

Versión oficial a mano, `LeyEspanola/Territorial/DeduccionesIRPFGalicia.lean`:

- `cuantiaFamiliaNumerosa` (línea 435): **delimita por hijos** —`if f.hijos ≤ 2 then (especial ? 400 : 250) else …`—
  y en el resto de casos aplica el criterio `familiaNumerosaRestoSumaCuantiaInicial` (línea 237,
  por defecto `true`: 250 € + 250 € × hijos = 1.000 € con tres hijos; `false`: 750 €).
- `deduccionFamiliasConHijos` (línea 814) aplica la incompatibilidad del 5.Tres.4 con `max`, y el
  teorema `familiasConHijos_noSuma` (línea 867) demuestra que no se suman.
- `example : deduccionFamiliaNumerosa { hijos := 3 } = euros 1000` (línea 1002) y
  `… { familiaNumerosaRestoSumaCuantiaInicial := false } = euros 750` (línea 1004).

Diferencia de fondo entre las dos versiones: la a mano delimita el colectivo por número de hijos
(correcto) y deja la cuantía del 2.b en un `Criterio` con dos autoridades (ATRIGA: 1.000 €; AEAT:
750 €); la del pipeline delimita mal el colectivo y deja la cuantía en el otro valor del criterio.

## 3. De dónde sale el 750 y qué da hoy el kernel

Evaluado con `pipeline/modelo.py` sobre la ficha tal como está:

| Situación | 2.a `hastaDosHijos` | 2.especial | 2.b `restoCasos` | `mejorDe` | Suma de las tres (incompatibles) | Ley / AEAT |
|---|---|---|---|---|---|---|
| numerosa, 2 hijos, `unidades := 1` | 250 | 0 | 250 | **250** (correcto) | 500 | 250 |
| numerosa, 2 hijos, `unidades := 2` | 500 | 0 | 500 | **500** | 1.000 | **250** |
| numerosa, 2 hijos, título especial, `unidades := 1` | 250 | 400 | 250 | 400 (correcto) | 900 (650 acumulando solo 2.a y 2.especial, como hace `galicia-revision.md:35`) | 400 |
| numerosa, 3 hijos, `unidades := 3` | 0 | 0 | **750** (correcto) | 750 | 750 | 750 |
| numerosa, 3 hijos, `unidades := 1` | 0 | 0 | 250 | 250 | 250 | **750** |
| numerosa, 3 hijos, 65 %, `unidades := 3` | 0 | 0 | 1.500 (correcto) | 1.500 | 1.500 | 1.500 |
| numerosa, 4 hijos, 65 %, `unidades := 4` | 0 | 0 | 2.000 (correcto) | 2.000 | 2.000 | 2.000 |
| numerosa, 4 hijos, `unidades := 4`, `compartida` | 0 | 0 | 1.000 → 500 | 500 | 500 | 500 |

El **750 € en vez de 250 €** del informe del piloto (`pipeline/informes/galicia-revision.md`,
líneas 36 y 79; y la observación del 2.º modelo en la ficha) es la fila de dos hijos: se toma la
letra a) con su unidad (250 € por declaración) y la letra b) con la suya (250 € × 2 hijos = 500 €) y
se **suman**. Ninguna evaluación del kernel con una sola `Situacion` da exactamente 750 € para dos
hijos; lo que el kernel sí afirma hoy es **500 €** para `{ familiaNumerosa := true, unidades := 2 }`
(línea 780 del módulo generado) y 500 € para `{ hijos := 2, familiaNumerosa := true, unidades := 2 }`,
donde la ley da 250 €. El defecto es el mismo: la letra b) se aplica a quien no le corresponde.

En el otro sentido, el «ejemplo de la guía 750 €, ficha 250 €» (`galicia-revision.md:37-38`, y
`contraste.ejemplos` de la ficha) es la fila de tres hijos con `unidades := 1`: el caso de prueba no
fija el multiplicador que la propia ficha declara en `cuantia.unidad`.

## 4. Por qué es extracción y no plantilla

- La plantilla **sí** puede expresar la regla que falta: `Condicion` tiene `dato := .hijos` y
  `comparacion := .mayorQue` / `.desde`, y `generar.py` emite una `def` con esas condiciones sin
  aritmética nueva. Comprobado que `validar.py` acepta la condición añadida (abajo).
- Lo que la plantilla **no** tiene y conviene arreglar, aunque no sea la causa:
  1. **El multiplicador «por hijo» no está atado a `hijos`.** `Cuantia.fija u t` multiplica por
     `Situacion.unidades` (`FichaDeduccion.lean`, `Cuantia.bruta`), un dato que pone el caso; la
     ficha solo lo explica en prosa (`cuantia.unidad`). Consecuencia medida: si solo se añade la
     condición de hijos, `generar.py` seguiría emitiendo `{ hijos := 3, familiaNumerosa := true } =
     250 €` (porque deja `unidades := 1`), es decir, un `example` del kernel que contradice a la
     AEAT. Y ya hoy el módulo afirma `{ unidades := 2 } = 500 €` con `hijos = 0`.
  2. **`condiciones` no puede negar una bandera.** `modelo.condicion_de_json` fuerza todo `dato` de
     `BANDERAS` (`familia_numerosa`, `familia_numerosa_especial`, `monoparental`) a `desde 1`
     (`pipeline/modelo.py:67,221`), ignorando `comparacion` y `valor`. Por eso `familiaNumerosaHastaDosHijos`
     no puede decir «sin título de categoría especial» (`galicia-revision.md:35`, misma familia) y por
     eso la ficha se apoya en `mejorDe`. Probado: añadir `[[{dato: familia_numerosa_especial,
     comparacion: hasta, valor: 0}]]` **pasa la validación** pero invierte el significado (250 € a la
     familia especial y 0 a la general). Es un fallo silencioso.
  3. **`grupo_exclusion` / `incompatible_con` no son comprobables.** Viajan al docstring y a
     `familiasNumerosasVariantes`, y `mejorDe` existe, pero nada impide sumar las fichas del grupo
     (que es justo el 750 del informe). El 5.Tres.4 queda sin regla ejecutable.
- La cuantía del 2.b (250 € por hijo sin base) **no es el error**: es un `Criterio` declarado, con
  fuente AEAT, y la versión a mano tiene el criterio simétrico. Que la versión a mano tome por
  defecto 1.000 € (ATRIGA) y el pipeline 750 € (AEAT) es una divergencia de criterio, no una
  extracción fallida.

## 5. Por qué tampoco es (solo) un caso ciego

- Los ejemplos de la guía se construyen en `contraste.py` con las claves de `datos` (línea 63) y se
  evalúan con `unidades` por defecto 1 (línea 216-217): para una ficha «por hijo» el ejemplo sale a
  250 € y la comparación con los 750 € de la guía es inválida. El fallo es del caso/interface, no de
  la ficha. `ciegos.py` sí explica qué es una unidad (líneas 37 y 101-103) y por eso los casos ciegos
  del pipeline aciertan a poner `unidades := 3`.
- El árbitro (`pipeline/ciclo.py:47`, «decide SOLO con el texto oficial») **no ve la guía de la AEAT**
  ni el `Criterio` de la ficha. En la ronda 0 cerró como «caso» las tres discrepancias de 5.Tres
  (750/1500/500 del asesor frente a 1.000/2.000/625 de la ficha de entonces), defendiendo la lectura
  que el Manual de la AEAT contradice y que después el propio `contraste` cambió. Esos tres
  veredictos no son sostenibles: en un texto que admite dos lecturas y con una guía en contra, la
  respuesta era «ambiguo» o «ficha», no «caso».
- En la ronda 2 el árbitro sí acertó el diagnóstico («ficha») para el caso de dos hijos
  (`galicia-revision.md:23`), pero la re-extracción no se adoptó: la ficha sigue igual y el control
  del 2.º modelo sigue en `conforme: false` con la misma objeción (severidad media) en
  `prioridad_alta` (`pipeline/fichas/galicia/5.Tres.json`, campo `control_segundo_modelo`).

## 6. Arreglo concreto propuesto

### 6.1. Ficha `pipeline/fichas/galicia/5.Tres.json` (el arreglo principal)

En `familiaNumerosaRestoCasos`, añadir un segundo grupo de condiciones y su evidencia:

```json
"condiciones": [
  [ { "dato": "familia_numerosa" } ],
  [ { "dato": "hijos", "comparacion": "mayor_que", "valor": 2 } ]
],
```

con esta evidencia nueva en `evidencias` (la cifra `2` la toma de la letra a), que es donde el
BOE escribe «hasta dos hijos/as»; el literal es subcadena contigua de 5.Tres.2 y por tanto del
ámbito que exige el validador):

```json
{ "campo": "condiciones[1][0].valor",
  "literal": "en caso de que se trate de familias de hasta dos hijos/as" }
```

Por qué `mayor_que 2` y no `desde 3`: el BOE no escribe «tres»; escribe «en el resto de los casos»
frente a «hasta dos hijos/as». `mayor_que 2` se sostiene con el literal de la letra a), mientras que
un `3` no tendría ningún literal del BOE que lo contenga. Además, `mutar.py` muta el valor ±1, y los
casos de borde de 2 y 3 hijos cubren los dos mutantes.

En `requisitos`, dejar la frase actual y añadir la cita del Manual que explicita «más de dos hijos/as»;
en `dudas[0].caso`, corregir la aritmética: «si el incremento se sumara a los 250 euros de la letra a),
el resultado sería 1.000 euros» (hoy dice 500 €, que es la lectura del exceso sobre dos, no la de la
base; la cifra buena ya está en `criterios[0].caso`).

En `casos_ciegos`, añadir el caso que cierra el defecto:

```
example : familiaNumerosaRestoCasos.importe { hijos := 2, familiaNumerosa := true, unidades := 2 } = euros 0 := by decide
```

y mantener los de 3 y 4 hijos con `unidades := 3`/`4`, que ya están.

En el mismo grupo, y como arreglo hermano (mismo origen, ya señalado en `galicia-revision.md:35`),
`familiaNumerosaHastaDosHijos` necesita excluir el título especial. **Hoy no se puede** por el fallo
2 de la plantilla; ver 6.3.

### 6.2. Casos e interfaz

- `contraste.py`: cuando la ficha declare que la unidad es el hijo (`cuantia.unidad`), rellenar
  `unidades = hijos` en los `ejemplos` de la guía antes de evaluarlos. Sin eso, el 750 € de la AEAT
  nunca se va a reproducir y la discrepancia reaparecerá como si fuera de la ficha.
- `ciclo.py` (árbitro): darle la guía de la AEAT y el `Criterio` de la ficha, y regla explícita de
  que una duda registrada en `criterios`/`dudas` con fuente no se cierra como «caso».

### 6.3. Plantilla (solo si se quiere que el mismo error no vuelva)

1. `cuantia` gana un campo `por` (`"unidad"` | `"hijo"` | `"persona"`), o `Ficha` gana
   `multiplicador`; `Cuantia.fija`/`fijaConBase` multiplican por `Situacion.hijos` cuando
   `por = "hijo"`. Con eso `generar.py` no puede emitir 250 € para tres hijos y `unidades` deja de ser
   un dato que el caso tiene que acertar. Alternativa mínima sin tocar el Lean: que `generar.py`
   ponga `unidades := hijos` en los casos de borde de las fichas cuya unidad sea el hijo.
2. `modelo.condicion_de_json`: permitir `hasta 0`/`distinto` sobre `BANDERAS` (o un comparador
   `distinto`), y **rechazar** en `validar.py` una bandera con `comparacion`/`valor` que no sea
   `desde 1`, en vez de convertirlo en silencio. Es lo que hace falta para el 2.a y para cualquier
   «no debe disfrutar de…», que es un patrón frecuente en estas normas.
3. `grupo_exclusion`/`incompatible_con` como dato: un campo `grupo : Option String` en `Ficha` y una
   comprobación (o un `example`) de que `mejorDe` del grupo nunca suma. Mientras no exista, el 5.Tres.4
   sigue sin regla ejecutable y el 750 por acumulación es posible.

## 7. Comprobado y no comprobado

Comprobado, sin editar ficheros:

- `validar_articulo("galicia", ficha, set())` sobre la ficha actual: 0 fallos.
- La misma llamada con la condición `hijos mayor_que 2` y sin evidencia: falla
  `G2 … condiciones[1][0].valor=2 sin evidencia propia que contenga esa cifra`.
- Con la evidencia `"en caso de que se trate de familias de hasta dos hijos/as"`: 0 fallos. Con la
  frase de la letra b) («…se incrementará en 250 euros adicionales por cada hijo/a») sigue fallando:
  no contiene ningún «dos».
- Con la condición añadida, el grupo da 250 € para dos hijos con `unidades := 1` (suma y `mejorDe`),
  750 € para tres con `unidades := 3`, 1.500 € con 65 % y 2.000 € con cuatro hijos y 65 %, y 0 € sin
  título. (La ficha de la letra a) sigue dando 500 € con dos hijos si el caso pone `unidades := 2`,
  porque su unidad es «por declaración» y el motor multiplica por `unidades`: es el mismo pie forzado
  que el punto 1 del apartado 4.)
- La condición sobre `familia_numerosa_especial` con `hasta 0` pasa la validación y **invierte** el
  resultado (250 € a la familia especial): es el fallo de `BANDERAS`, no del JSON.

No comprobado: no he compilado (sin `.lake` en este worktree) ni he regenerado el módulo; los
`example` propuestos son correctos por el espejo Python y por la aritmética de `Cuantia.bruta`, pero
el `by decide` hay que verificarlo al regenerar. Tampoco he ejecutado `pipeline/mutar.py` con la
condición nueva.

## 8. Queda abierto (decisión de Pablo, no del pipeline)

El criterio de adopción de `pipeline/README.md` es que el pipeline reproduzca la versión a mano. Para
esta ficha, la versión a mano toma por defecto **1.000 €** con tres hijos (`familiaNumerosaRestoSumaCuantiaInicial
:= true`, con fuente ATRIGA) y el pipeline, siguiendo el Manual de la AEAT, da **750 €**. Si la
adopción exige reproducir la versión a mano, la ficha tendría que pasar a `importe_base: 250` +
`por_unidad: 250` (la lectura que `contraste` registró como alternativa y rechazó) y el ejemplo de la
guía dejaría de compilar; si se mantiene la lectura de la AEAT, hay que aceptar que el pipeline y el
fichero a mano no coinciden en esta cifra y decirlo en la revisión. Eso no es un error de extracción:
es elegir criterio.

## 9. Fuentes

- Texto legal: art. 5.Tres del Decreto Legislativo 1/2011, en `fuentes/es/BOE-A-2011-18161.md`
  (líneas 275-292).
- Manual práctico de Renta 2025, AEAT, deducciones autonómicas de Galicia, «Por familia numerosa»
  (`fuentes/contraste/aeat-irpf-2025-galicia.md`, líneas 116-168;
  https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/familia-numerosa.html).
- ATRIGA (Axencia Tributaria de Galicia), guía del IRPF, citada en
  `LeyEspanola/Territorial/DeduccionesIRPFGalicia.lean:32,235` como fuente del criterio de 1.000 €.
- Ley 40/2003, de protección de las familias numerosas, para el título y sus categorías (citada en
  el Manual, línea 160, y en el art. 4.Cuatro del texto gallego).
- Informes del piloto: `pipeline/informes/galicia-revision.md` (líneas 23, 35-38, 79),
  `pipeline/informes/galicia-ciclo.json` (veredictos de 5.Tres en las rondas 0, 1 y 2),
  `pipeline/informes/galicia-mutacion.json` (los dos mutantes que sobreviven son de 5.Veintidós, no de
  esta ficha), `pipeline/README.md` (estado y criterio de adopción).
