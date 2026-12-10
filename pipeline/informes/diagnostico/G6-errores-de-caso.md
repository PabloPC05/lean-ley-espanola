# G6 · Los tres errores de «caso» del piloto de Galicia (art. 5.Cinco)

Diagnóstico de solo lectura. No se ha tocado ninguna ficha, ningún módulo Lean ni ningún fichero de
`pipeline/`; no se ha ejecutado `pipeline/ejecutar.sh`; no hay push ni merge. Lo que sí se ha
ejecutado, para no fiarse de la lectura: el espejo Python `pipeline/modelo.py` (el mismo evaluador que
emite el Lean en `generar.py`), dos `lake build` del worktree, un fichero de comprobación en `/tmp`
contra la versión a mano, y `validar.py` en memoria sobre copias de la ficha.

## Veredicto

Los tres están en el **art. 5.Cinco** (deducción por cuidado de hijos menores), en la **ronda 2**, y
son **el mismo cero**: la ficha no recibe el dato `edad` que su condición `[edad ≤ 3]` necesita y el
espejo aplica el valor por defecto `40`.

| | deducción y datos del caso | esperado | ¿lo da la ley? | diagnóstico |
|---|---|---|---|---|
| 1 | `cuidadoHijosMenores` · gasto 2.000, conjunta, base 30.000 | 400 € | Sí, con **un** hijo de tres años o menos: 30 % = 600 → tope 400 | **Caso incompleto** (faltan `hijos` y `edad`); destapa además que la ficha no exige ningún hijo |
| 2 | `cuidadoHijosMenoresDosOMasHijos` · gasto 1.500, `hijos` 3, base 21.000 | 450 € | Sí, si los hijos son de tres años o menos: 450 < tope 600 | **Error de plantilla**: `edad` duplica el requisito que el propio interfaz ya pone en `hijos` |
| 3 | `cuidadoHijosMenoresDosOMasHijos` · gasto 2.400, `hijos` 2, base 20.000, `compartida` | 300 € | Sí: 30 % = 720 → tope 600 → /2 = 300 | **Error de plantilla**, igual que 2 |

Ninguno es un error de **extracción**: el 30 %, los topes de 400 y 600, los umbrales de 22.000 y
31.000 y el «no exceda» están bien extraídos y coinciden con la versión a mano. Y ninguno es un error
de **Derecho**: los tres importes esperados son los que da el art. 5.Cinco con el supuesto de hecho
que el asesor describe en su razonamiento. El veredicto «caso» del árbitro es defendible solo si se
acepta que el dato ausente vale 40 años, algo que el texto no dice y que el prompt del asesor no
presentaba como dato del caso, sino como valor por defecto de una casilla que se puede dejar fuera
(«los que no uses déjalos fuera»).

Dos consecuencias que van más allá de esos tres:

- Los otros tres veredictos de la misma ronda —etiquetados «ficha»— son **el mismo defecto**, y sus
  correcciones propuestas, aplicadas, serían falsas o romperían el reparto en dos fichas (§5).
- El defecto real de ficha de este bloque no es ninguno de los que señala el árbitro: es que
  `cuidadoHijosMenores` **no exige que exista ningún hijo** (§4.1 y §5), y la versión a mano sí
  (`1 ≤ d.hijos`).

## 1. Dónde están y cómo se cuentan

La última ronda de cada artículo suma **163/172** casos coincidentes; las 9 discrepancias se reparten
en **6 «ficha» y 3 «caso»** (`pipeline/README.md:82-83`). Las seis «ficha» se imprimen en
`pipeline/informes/galicia-revision.md:23-28` (tres de ellas, de `5.Cinco`); las tres «caso» **no
aparecen en el `.md`** porque `pipeline/informe.py:42` filtra los veredictos a `ficha` y `ambiguo`.
Están solo en el JSON:

| línea de `pipeline/informes/galicia-ciclo.json` | deducción | esperado | obtenido | veredicto |
|---|---|---|---|---|
| 119 | `cuidadoHijosMenores` | 400 | 0.0 | caso |
| 162 | `cuidadoHijosMenoresDosOMasHijos` | 450 | 0.0 | caso |
| 176 | `cuidadoHijosMenoresDosOMasHijos` | 300 | 0.0 | caso |

Las tres son de `5.Cinco` ronda 2, que es la única ronda de la última cuenta con veredictos «caso»
(los otros dos artículos con discrepancias, `5.Tres` y `5.Dieciocho`, las tienen de tipo «ficha»). En
esa misma ronda hay otras tres discrepancias de `5.Cinco` etiquetadas «ficha» (líneas 106, 133 y 147:
360 €, 200 € y 600 € esperados).

## 2. Lo que dice la norma

Art. 5.Cinco del Texto Refundido de las disposiciones legales de la Comunidad Autónoma de Galicia en
materia de tributos cedidos (Decreto Legislativo 1/2011, de 28 de julio), en
`fuentes/es/BOE-A-2011-18161.md:301-313`:

> «Los contribuyentes que por motivos de trabajo, por cuenta propia o ajena, tengan que dejar a sus
> hijos menores al cuidado de una persona empleada del hogar o en escuelas infantiles de 0-3 años
> podrán deducir de la cuota íntegra autonómica el 30 % de las cantidades satisfechas en el período,
> **con el límite máximo de 400 euros, y 600 euros si tienen dos o más hijos**, siempre que concurran
> los siguientes requisitos:»
>
> «a) Que en la fecha de devengo del impuesto **los hijos tengan tres o menos años de edad**.»
>
> «d) Que la base imponible total menos los mínimos personal y familiar para efectos del IRPF **no
> exceda** 22.000 euros en tributación individual o 31.000 euros en tributación conjunta.»
>
> «Cuando más de un contribuyente tenga derecho a la aplicación de esa deducción con respecto a los
> mismos descendientes, su importe será prorrateado entre ellos.»

Manual práctico de Renta 2025 de la AEAT, «Por cuidado de hijos menores», en
`fuentes/contraste/aeat-irpf-2025-galicia.md:202-234`:

> «El límite máximo de la deducción es de: — 400 euros. — **600 euros si se tienen dos o más hijos de
> 3 o menos años de edad**.»
>
> «Que los hijos tengan tres o menos años de edad (**tanto para generar el derecho a la deducción
> como para hacer cómputo para la deducción incrementada**), a la fecha de devengo del impuesto.»
>
> «no sobrepase los siguientes importes: — 22.000 euros en tributación individual. — 31.000 euros en
> tributación conjunta.»
>
> «su importe se prorrateará entre ellos.»

Es decir: la edad de los hijos no es un dato de contexto, es la letra a) del precepto, y el tope de
600 exige que los dos o más hijos computados tengan tres años o menos.

## 3. La versión a mano (la oficial) y lo que da

`LeyEspanola/Territorial/DeduccionesIRPFGalicia.lean:456-553`. El dato `hijos` de la estructura
`CuidadoHijosMenores` es, por definición (`:463-465`), «número de hijos de tres años o menos que dan
derecho a la deducción»; `cumpleRequisitosCuidado` exige **`1 ≤ d.hijos`** (`:482-484`) y el tope es
600 si `2 ≤ hijosParaElTope` y 400 si no (`:498-500`). La deducción es el 30 % con el tope y, si hay
varios titulares, la mitad (`:510-517`). El `Criterio` `topeCuidadoCuentaTodosLosHijos` vale `false`
por defecto (`:248`), con la interpretación y la fuente AEAT en `:123-135`.

Los tres importes esperados, comprobados contra esa definición con `example … := by decide`
(fichero `/tmp/G6_check.lean`, compilado en este worktree, §7):

```lean
-- gasto 2.000, un hijo de ≤ 3 años, conjunta con base 30.000
example : deduccionCuidadoHijosMenores { gasto := euros 2000, hijos := 1 }
    { baseMenosMinimos := euros 30000, conjunta := true } = euros 400 := by decide
-- gasto 1.500, tres hijos de ≤ 3 años, base 21.000
example : deduccionCuidadoHijosMenores { gasto := euros 1500, hijos := 3 }
    { baseMenosMinimos := euros 21000 } = euros 450 := by decide
-- gasto 2.400, dos hijos de ≤ 3 años, base 20.000, dos titulares
example : deduccionCuidadoHijosMenores { gasto := euros 2400, hijos := 2, variosTitulares := true }
    { baseMenosMinimos := euros 20000 } = euros 300 := by decide
```

Los tres pasan. La versión a mano da exactamente lo que esperaba el asesor.

## 4. Caso por caso

### 4.1 `cuidadoHijosMenores`, 400 € (`galicia-ciclo.json:119`)

Datos del caso: `{"gasto": 2000, "unidades": 1, "conjunta": true, "base_imponible": 30000}`. Ni
`hijos` ni `edad`.

Cuenta según la ley: 30 % de 2.000 = 600 €, tope 400 € (un solo hijo); base 30.000 ≤ 31.000 en
conjunta, que es «no exceda» → **400 €**. Es la misma aritmética de `cuidadoHijos_topeDosLecturas` en
la versión a mano —gasto 2.000 € y un hijo dan 400 €, allí sin límite de renta— (`:539-544`).

Qué pasa de verdad: con los valores por defecto del interfaz (`edad` 40, `hijos` 0) el caso describe a
un contribuyente **sin hijos**, y la ficha devuelve 0 con razón. El razonamiento del asesor en la
caché del piloto lo confirma: «30% de 2.000 = 600, limitado al tope de 400», es decir, estaba
pensando en un hijo de tres años o menos, pero no lo escribió.

**Diagnóstico: el caso está mal planteado por omisión, no por cálculo.** El importe esperado es el de
la ley; lo que falta son los dos datos que lo sostienen (`hijos: 1` y la edad del hijo). No hay error
de extracción: la ficha tiene el 30 %, el 400 y el límite correctos.

Además, este caso destapa un defecto de ficha que el veredicto «caso» deja pasar:
`cuidadoHijosMenores` **no exige ningún hijo**. Con `{edad: 3, gasto: 1000, hijos: 0}` el espejo da
300 € (y el módulo generado tiene ese mismo ejemplo compilado, `Fichas/Galicia.lean:866`), mientras
que la versión a mano da 0 porque `1 ≤ d.hijos` no se cumple (comprobado con `by decide` en
`/tmp/G6_check.lean`). Es una divergencia real con la versión oficial dentro de la misma ficha.

Arreglo: el caso debe llevar `hijos: 1` y `edad` ≤ 3; la ficha debe exigir al menos un hijo (§6).

### 4.2 `cuidadoHijosMenoresDosOMasHijos`, 450 € (`galicia-ciclo.json:162`)

Datos: `{"gasto": 1500, "unidades": 1, "hijos": 3, "base_imponible": 21000}`. Falta `edad`.

Cuenta: 30 % de 1.500 = 450 €, por debajo del tope de 600 € (dos o más hijos); base 21.000
≤ 22.000 → **450 €**. La versión a mano da lo mismo con `{gasto 1500, hijos 3}` (comprobado).

Qué pasa de verdad: el 0 no viene del caso ni de una cifra mal extraída, viene de la condición
`[edad ≤ 3]` de la ficha, evaluada sobre `Situacion.edad` (`modelo.py:52`, por defecto 40).
Ese campo es «la edad, en años cumplidos, **de la persona** que la deducción mira»: una sola edad, que
no puede representar «tres hijos, todos de tres años o menos». Y es redundante: el interfaz ya dice
que `hijos` es «el número de hijos que la norma cuenta» y los `requisitos` de la propia ficha precisan
que son «hijos con derecho a la deducción (de tres o menos años en la fecha de devengo)». El prompt
del piloto que produjo este caso repetía, además, «La edad de tres o menos años es la de los hijos» y
«El tope de 600 euros exige que los dos o más hijos computados tengan tres o menos años». Con
`hijos: 3` el asesor aportó exactamente el dato que la ficha dice necesitar; el 0 lo produce una
condición que duplica ese mismo requisito.

**Diagnóstico: error de plantilla.** El caso, leído con la definición de `hijos` que da la propia
ficha, está bien planteado; el importe esperado es correcto; el que falla es el camino que lleva de
los datos al importe.

### 4.3 `cuidadoHijosMenoresDosOMasHijos`, 300 € (`galicia-ciclo.json:176`)

Datos: `{"gasto": 2400, "unidades": 1, "hijos": 2, "base_imponible": 20000, "compartida": true}`.
Falta `edad`.

Cuenta: 30 % de 2.400 = 720 € → tope 600 € (dos hijos) → prorrateo entre dos = **300 €**. La versión a
mano da lo mismo con `{gasto 2400, hijos 2, variosTitulares}` (comprobado). La aritmética de la ficha
(30 %, 600 y /2) también coincide: con `edad: 2` el espejo devuelve 300 €.

**Diagnóstico: error de plantilla, igual que 4.2.** Aquí, además, el árbitro del mismo lote afirmó
que `tope_conjunta: null` anula la deducción compartida; es falso: el espejo usa el tope individual
cuando el de conjunta es nulo y `compartida` solo divide al final (`modelo.py:127-139`; lo mismo hace
`FichaDeduccion.lean` con `DeduccionPorcentual.topeDeLaDeclaracion`). Comprobado: con `edad: 2` la
ficha da 300 € con el `tope_conjunta` nulo tal como está. Nada que cambiar en cuantía, tope ni
prorrateo.

## 5. Los seis ceros de `5.Cinco` son un solo defecto

Evaluados con el espejo sobre la ficha actual (`pipeline/modelo.py` + `pipeline/ciegos.py:situacion`):

| deducción | datos | sin `edad` | con `edad: 2` | esperado |
|---|---|---|---|---|
| `cuidadoHijosMenores` | gasto 1200, base 22000 | 0.0 | 360.0 | 360 |
| `cuidadoHijosMenores` | gasto 2000, conjunta, base 30000 | 0.0 | 400.0 | 400 |
| `cuidadoHijosMenores` | gasto 1800, base 21500, compartida | 0.0 | 200.0 | 200 |
| `...DosOMasHijos` | gasto 2500, hijos 2, conjunta, base 31000 | 0.0 | 600.0 | 600 |
| `...DosOMasHijos` | gasto 1500, hijos 3, base 21000 | 0.0 | 450.0 | 450 |
| `...DosOMasHijos` | gasto 2400, hijos 2, base 20000, compartida | 0.0 | 300.0 | 300 |

El único dato que separa los seis ceros de los seis importes esperados es `edad`. Por tanto:

- No hay tres errores de ficha y tres del asesor: hay **seis casos a los que no se les pasó el dato
  de la edad**. Tres se descartaron como error del asesor y tres se iban a corregir como error de
  ficha, con correcciones que, aplicadas, habrían sido erróneas.
- Verdadero/falso de las correcciones propuestas en la misma ronda:
  - 360 € («la ficha aplica el umbral como excluyente»): **falso**. La ficha ya tiene
    `limite_renta.incluye_umbral: true` y `desde_incluido: true`
    (`pipeline/fichas/galicia/5.Cinco.json:22-32`), y con `edad: 2` da 360 € con base 22.000.
  - 200 € («con `tope_conjunta` nulo el motor aplica tope 0»): **falso**, por lo dicho en 4.3.
  - 600 € («poner el tope base en 400 y un incremento de +200 con `hijos ≥ 2`, quitando el grupo
    `hijos ≥ 2` a la variante»): **rompe el reparto en dos fichas**. Ambas comparten el grupo de
    exclusión `cuidadoHijosMenores`; con la lectura de la ficha (`hijos` = hijos con derecho) el
    incremento duplica la regla de la variante; con la lectura alternativa da 600 € donde la AEAT
    exige que los dos hijos tengan tres años o menos.
  - El defecto real de ficha del bloque es otro: `cuidadoHijosMenores` no exige ningún hijo (§4.1).

## 6. Arreglo propuesto

No se ha tocado nada; esto es la propuesta.

1. **Ficha** (`pipeline/fichas/galicia/5.Cinco.json`): dejar el colectivo en `hijos`, como la versión
   a mano.
   - `cuidadoHijosMenores`: `condiciones` = `[[{"dato": "hijos", "comparacion": "desde", "valor": 1}]]`.
   - `cuidadoHijosMenoresDosOMasHijos`: `condiciones` = `[[{"dato": "hijos", "comparacion": "desde", "valor": 2}]]`.
   - Quitar de ambas el grupo `[{"dato": "edad", "comparacion": "hasta", "valor": 3}]`.
   - Documentar `hijos` como «hijos de tres años o menos a la fecha de devengo», que es lo que ya dicen
     los `requisitos` de la ficha y el campo homónimo de la versión a mano.
   - **Advertencia**: hoy `validar.py` rechaza `hijos ≥ 1` porque el art. 5.Cinco no escribe ningún
     «1» (el número aparece como «sus hijos»). Comprobado en memoria:
     `G2 5.Cinco/cuidadoHijosMenores: condiciones[0][0].valor=1 sin evidencia propia que contenga esa
     cifra`. El arreglo necesita una exención en `validar.py` para el valor 1 con el literal «sus
     hijos», o una condición de presencia sin cifra.
2. **Plantilla**, si se prefiere conservar la edad explícita: sustituir `Situacion.edad : Nat` por un
   recuento (`hijosTresOMenos : Nat`, o `edades : List Nat`) en las fichas de colectivo con varios
   hijos, como hace la versión a mano. Una sola `edad` no puede enunciar «dos o más hijos, todos de
   tres años o menos»; los `example` generados hoy dicen `edad := 3, hijos := 2`
   (`Fichas/Galicia.lean:924-926`), que no es lo mismo.
3. **Interfaz de los casos ciegos** (`pipeline/ciegos.py`): exigir que todo dato que la ficha use en
   `condiciones`/`incrementos` aparezca en `datos`, y rechazar (o regenerar) el caso que lo omita en
   lugar de evaluarlo con el valor por defecto. Si se mantiene el defecto, el prompt debe decir que
   los valores por defecto son datos reales del caso («40 años si no se dice otra cosa»), no una
   casilla vacía.
4. **Árbitro** (`pipeline/ciclo.py`, `ADJUDICAR`): añadir un veredicto `caso_incompleto` (o
   «indeterminado») para cuando el 0 proviene de un dato que el caso no da, y pasarle al árbitro la
   lista de datos que la ficha lee y el efecto real de un `null` en `tope_conjunta` (cae al tope
   individual). Sin eso, el árbitro seguirá descartando casos que no son del asesor y proponiendo
   correcciones que no son de la ficha.
5. **Recuento**: con el arreglo, las seis discrepancias de `5.Cinco` deben dar 360/400/200/600/450/300
   sin tocar ninguna cifra. Solo hay que re-ejecutar ese artículo cuando se decida; no hace falta
   volver a pasar el pipeline entero.

## 7. Comprobado y no comprobado

Comprobado en este worktree (rama `atomo/g6-diagnostico`), sin editar ficheros del repo:

- `lake build LeyEspanola.Territorial.DeduccionesIRPFGalicia`: correcto (13 jobs).
- `/tmp/G6_check.lean` (cinco `example … := by decide` contra la versión a mano): 400 €, 450 € y
  300 € con `hijos` 1, 3 y 2; 0 € y «≠ 300» con `hijos := 0`. `lake env lean` sale con código 0.
- `lake build LeyEspanola.Territorial.Fichas.Galicia LeyEspanola.Pruebas.DiferencialFichaDeduccion`:
  correcto (15 jobs); `lake env lean LeyEspanola/Pruebas/Fichas/Galicia.lean`: correcto.
- `python3 pipeline/test_diferencial.py --check`: «diferencial Python↔Lean al día (176 aserciones)».
- Los seis importes de la tabla §5, con el espejo Python y la ficha actual.
- `validar_articulo("galicia", ficha, set())` sobre la ficha actual: 0 fallos; con `hijos ≥ 1` en
  lugar de `edad ≤ 3`: el fallo G2 citado en §6.
- `python3 -m unittest discover -s scripts/tests -q`: 123 tests, **1 fallo preexistente**
  (`landing/estado.json` e `landing/index.html` no coinciden con el estado actual), ajeno a este
  informe; el worktree estaba limpio antes y después.

No comprobado: no se ha ejecutado el pipeline (por instrucción), no se ha re-extraído ninguna ficha,
no se ha aplicado el arreglo de §6 y no se ha vuelto a pasar el árbitro, así que los casos corregidos
no están todavía en el registro.

## 8. Fuentes

- Texto legal: art. 5.Cinco del Decreto Legislativo 1/2011, de 28 de julio (texto refundido de
  tributos cedidos de Galicia), en `fuentes/es/BOE-A-2011-18161.md:301-313` (consolidado,
  `last_updated` 2026-05-04).
- Manual práctico de Renta 2025, AEAT, deducciones autonómicas de Galicia, «Por cuidado de hijos
  menores»: `fuentes/contraste/aeat-irpf-2025-galicia.md:202-234`
  (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/cuidado-hijos-menores.html,
  descargado el 2026-12-10).
- Versión a mano oficial: `LeyEspanola/Territorial/DeduccionesIRPFGalicia.lean:123-135` (criterio y
  fuente AEAT) y `:456-553` (estructura, requisitos, tope, deducción y teoremas).
- Ficha del pipeline: `pipeline/fichas/galicia/5.Cinco.json:4-244` (`cuidadoHijosMenores` en `:4-105`,
  `cuidadoHijosMenoresDosOMasHijos` en `:106-244`); módulo generado:
  `LeyEspanola/Territorial/Fichas/Galicia.lean:826-934`.
- Evaluador: `pipeline/modelo.py:41-59` (valores por defecto), `:127-139` (topes), `:169-203`
  (condiciones y prorrateo); `LeyEspanola/Territorial/FichaDeduccion.lean:57-62` (tope único).
- Interfaz de los casos: `pipeline/ciegos.py:23-71` (prompt; `"edad"` en `:47` y su valor por defecto
  en `:85`), `pipeline/ciclo.py:46-82` (prompt del árbitro).
- Informes del piloto: `pipeline/informes/galicia-ciclo.json` (veredictos de `5.Cinco` ronda 2),
  `pipeline/informes/galicia-revision.md:9,23-28`, `pipeline/README.md:82-83`.
- Caché del piloto (fuera de git, en el worktree `pipeline-piloto`):
  `ciegos-galicia-5.Cinco-0487c1a10e3c7c2dee7ae427.txt`, con los diez casos de la última ronda y sus
  razonamientos; ninguno de los diez aporta `edad`.

## 9. Queda abierto

- Qué supuesto tenía en la cabeza el asesor en la última ronda: el razonamiento dice «un hijo» (400) y
  «los dos hijos» (600), pero los casos no declaran cuántos hijos tienen tres años o menos. Los
  importes esperados son correctos para la lectura natural, no para una familia concreta.
- Elegir entre el arreglo de datos de §6.1 (quitar `edad`, colectivo en `hijos`, con la exención de
  `validar.py`) o el de plantilla de §6.2 (`hijosTresOMenos`). La primera es más barata y deja la
  ficha igual que la versión a mano; la segunda expresa mejor lo que dice el texto.
- Los tres veredictos «ficha» de la misma ronda deberían reclasificarse a «caso incompleto» y sus
  correcciones retirarse; eso es del dueño del pipeline, no de este átomo. `pipeline/README.md:82-83`
  («6 a la ficha y 3 al caso») quedaría mal con este diagnóstico, pero no se toca aquí.
- Fuera de alcance: `5.Tres` y `5.Dieciocho` (otros átomos).
