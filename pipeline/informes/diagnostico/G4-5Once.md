# G4 · Galicia 5.Once: reparto plurianual de la deducción entre ejercicios

Átomo G4 (diagnóstico de solo lectura). Fecha: 2026-12-10. Rama: `atomo/g4-diagnostico`.

## Veredicto

**El error es de EXTRACCIÓN (la ficha), no de plantilla ni de caso ciego.**

Concretamente, `pipeline/fichas/galicia/5.Once.json` pone `se_prorratea: true`
([5.Once.json:25](../../fichas/galicia/5.Once.json)), y ese campo **no significa «reparto plurianual»**: en el
esquema del pipeline y en la plantilla Lean significa «se prorratea por partes iguales **entre los
contribuyentes** con derecho». El reparto entre ejercicios es otro campo, `reparto_ejercicios`, que la
ficha **sí rellena bien** (`4`, [5.Once.json:35](../../fichas/galicia/5.Once.json)) y que la plantilla
**ya soporta y aplica** (`repartoEnEjercicios`, [FichaDeduccion.lean:320](../../../LeyEspanola/Territorial/FichaDeduccion.lean)).
El resultado es una ficha que hoy divide la deducción por mitad cuando la comparten dos contribuyentes,
cosa que el art. 5.Once no ordena en ningún momento.

Además, la única «discrepancia» de 5.Once que aparece en los artefactos del piloto **no era una
discrepancia de casos**: los cuatro casos ciegos coinciden (4/4, ronda 1 sin discrepancias ni
observaciones) y la observación de la ronda 0
([galicia-ciclo.json:934](../../informes/galicia-ciclo.json)) es una **falsa alarma** del contraste con
la AEAT que se «arregló» moviendo el campo equivocado. El bucle de corrección convirtió un falso
positivo en un error real.

Hay un segundo defecto de extracción, menor pero observable: el criterio
`topeSobreTotalAntesDelProrrateo` codifica su lectura alternativa con `cuantia.tope_por_unidad`
([5.Once.json:85](../../fichas/galicia/5.Once.json)), campo que multiplica por `unidades` y que no
representa «tope de 4.000 € por ejercicio». Su único efecto verificable es espurio.

## 1. Lo que dicen la ley y la guía

Art. 5.Once del Texto refundido de las disposiciones legales de la Comunidad Autónoma de Galicia en
materia de tributos cedidos por el Estado (Decreto Legislativo 1/2011, de 28 de julio, `BOE-A-2011-18161`),
en [fuentes/es/BOE-A-2011-18161.md:425](../../../fuentes/es/BOE-A-2011-18161.md):

> **5.Once.1.** «Los contribuyentes podrán deducir en la cuota íntegra autonómica, y con un límite de
> 4.000 euros, el 15 % de las cantidades invertidas durante el ejercicio en la adquisición de acciones
> como consecuencia de acuerdos de ampliación de capital suscritos por medio del segmento de empresas en
> expansión del mercado alternativo bolsista […]»
>
> «**La deducción total calculada conforme al párrafo anterior se prorrateará por partes iguales en el
> ejercicio en que se realice la inversión y en los tres ejercicios siguientes.**»
> ([línea 429](../../../fuentes/es/BOE-A-2011-18161.md))

Y nada más sobre reparto. El artículo regula después los requisitos ([5.Once.2](../../../fuentes/es/BOE-A-2011-18161.md),
participación ≤ 10 %, permanencia de tres años, domicilio y actividad, escritura pública), la pérdida del
beneficio (5.Once.3) y la incompatibilidad con los apartados 9 y 10 (5.Once.4). **No hay ninguna cláusula
de prorrateo entre contribuyentes**, a diferencia de otras deducciones gallegas que sí la llevan
expresamente: art. 5.Dos.3 («la deducción se practicará por partes iguales en la declaración de cada uno
de ellos»), 5.Tres.3 («su importe será prorrateado entre ellos por partes iguales»), 5.Cuatro (párrafo
final, acogimiento por matrimonios o parejas de hecho), 5.Cinco («su importe será prorrateado entre
ellos») y 5.Siete (párrafo tercero, dos contribuyentes con derecho a la misma deducción), todas en el
mismo fichero de fuentes.

La guía de la AEAT reproduce el precepto y **no añade** prorrateo entre titulares
([fuentes/contraste/aeat-irpf-2025-galicia.md:476-503](../../../fuentes/contraste/aeat-irpf-2025-galicia.md), Manual
práctico de Renta 2025, «Por inversión en acciones de entidades que cotizan en el segmento de empresas en
expansión del mercado alternativo bolsista», consultado el 2026-12-10):

> «El límite máximo de la deducción es de 4.000 euros.»
>
> «La deducción total así calculada se prorrateará por partes iguales en el ejercicio en el que se realice
> la inversión y en los tres ejercicios siguientes.»

Es decir: **el tope recae sobre la deducción total y el reparto por ejercicios viene después**. Ese es
exactamente el orden que implementa `Ficha.importe` (cuantía → topes → `repartoEnEjercicios`), así que la
lectura adoptada cabe en la plantilla sin añadir nada.

## 2. Lo que hacen hoy la ficha y el Lean generado

`pipeline/fichas/galicia/5.Once.json` declara: 15 % (`cuantia.porcentaje`), tope 4.000 € en
`cuantia.tope_individual` (línea 18), `reparto_ejercicios: 4` (línea 35) y **`se_prorratea: true`**
(línea 25). La traducción a Lean ([modelo.py:257 y :263](../../modelo.py)) produce
`seProrratea := true` y `repartoEnEjercicios := 4`
([Fichas/Galicia.lean:1314-1323](../../../LeyEspanola/Territorial/Fichas/Galicia.lean)):

```lean
def inversionEmpresasEnExpansionMab (c : Criterios := {}) : Ficha :=
  match c.topeSobreTotalAntesDelProrrateo with
  | true =>
    { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 4000) }
      seProrratea := true          -- sin apoyo en el art. 5.Once
      repartoEnEjercicios := 4 }
  | false =>
    { cuantia := .porcentual { porcentajePB := 1500, topePorUnidad := some (euros 4000) }
      seProrratea := true
      repartoEnEjercicios := 4 }
```

`repartoEnEjercicios` está bien y se aplica; `seProrratea` no. El efecto está compilado en el módulo
generado, no es una hipótesis: [Fichas/Galicia.lean:1330](../../../LeyEspanola/Territorial/Fichas/Galicia.lean)
afirma

```lean
example : inversionEmpresasEnExpansionMab.importe
    { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000,
      tipoMedioPB := 1500, compartida := true } = eurosConCentimos 18 75 := by decide
```

Frente a los 37,50 € que salen de la ley (15 % de 1.000 € = 150 €; el tope de 4.000 € no muerde; 150 / 4
= 37,50 € por ejercicio, sin reparto entre contribuyentes). Los dos importes se reproducen con el propio
modelo del pipeline (`pipeline/modelo.py`, misma aritmética que la plantilla Lean): 37,50 con
`se_prorratea: false`, 18,75 con `true`.

## 3. Por qué es extracción y no plantilla ni caso ciego

### 3.1 La plantilla tiene las dos piezas y las usa bien

- Reparto plurianual: `Ficha.repartoEnEjercicios` con el docstring «Número de ejercicios entre los que se
  reparte por partes iguales la deducción calculada […] **El importe de la ficha es el de un ejercicio**»
  ([FichaDeduccion.lean:317-320](../../../LeyEspanola/Territorial/FichaDeduccion.lean)), aplicado como
  `… / f.repartoEnEjercicios` en [FichaDeduccion.lean:388-391](../../../LeyEspanola/Territorial/FichaDeduccion.lean),
  detrás de `conTopeDeCuota` / `antesDelReparto` (líneas 350-367), o sea **tope antes del reparto**, como
  quiere la AEAT. Hay incluso una ficha de prueba con `repartoEnEjercicios := 4`
  ([FichaDeduccion.lean:583-588](../../../LeyEspanola/Territorial/FichaDeduccion.lean)).
- `mejorDe` ([FichaDeduccion.lean:560](../../../LeyEspanola/Territorial/FichaDeduccion.lean)) existe, pero
  **no aplica aquí**: 5.Once tiene una sola modalidad y la ficha deja `grupo_exclusion: null`; no hay dos
  cuantías excluyentes que elegir. El módulo generado solo crea `…Variantes` para los grupos con dos o más
  fichas ([Fichas/Galicia.lean:1959-1972](../../../LeyEspanola/Territorial/Fichas/Galicia.lean)) y 5.Once no
  está entre ellos.

Lo único que la plantilla no puede expresar es un tope aplicado **después** del reparto (la lectura
alternativa del criterio); la lectura adoptada —la de la AEAT— sí cabe, y es la que produce la rama
`true`. Por tanto no falta un constructor para el caso diagnosticado.

### 3.2 Los casos ciegos son correctos

Los cuatro casos ciegos aceptados ([5.Once.json:115-120](../../fichas/galicia/5.Once.json)) son fieles al
texto y a la lectura de la AEAT:

| Caso | Cuenta | Resultado |
|---|---|---|
| gasto 10.000 € | 15 % = 1.500; tope 4.000 no muerde; /4 | 375 € |
| gasto 26.640 € | 15 % = 3.996; /4 | 999 € |
| gasto 26.680 € | 15 % = 4.002 → tope 4.000; /4 | 1.000 € |
| gasto 16.000 €, `requisitos := false` | no acreditado | 0 € |

Ninguno de los cuatro ejercita `compartida` ni `cotitulares`, que es justo donde se ve el defecto: por eso
4/4 coinciden y el piloto no lo detectó. La cuenta global del piloto (163/172 ciegos) no tiene ninguna
discrepancia en 5.Once: el ciclo registra `casos: 4, coinciden: 4, discrepan: 0` en las dos rondas
([galicia-ciclo.json:925-949](../../informes/galicia-ciclo.json)), y `galicia-revision.md` no le dedica
ninguna entrada de discrepancia (solo sus dos dudas, [líneas 216-217](../../informes/galicia-revision.md)).

### 3.3 El `Criterios` alternativo está mal codificado

El criterio `topeSobreTotalAntesDelProrrateo` cambia `cuantia.tope_individual → null` y
`cuantia.tope_por_unidad → 4000` ([5.Once.json:74-90](../../fichas/galicia/5.Once.json)). `topePorUnidad`
significa «tope por hijo/persona» y `modelo.py` lo **multiplica por `unidades`**; con `unidades = 1` las
dos ramas dan lo mismo, y con `unidades > 1` la rama «alternativa» da un importe mayor por una razón que
no tiene nada que ver con la lectura que dice representar: 2.000 € y 3.000 € para 1.000.000 € invertidos
con 2 y 3 unidades, cuando la lectura alternativa (4.000 € por ejercicio) daría 4.000 € y la adoptada da
1.000 €. Es lo que compila [Fichas/Galicia.lean:1325](../../../LeyEspanola/Territorial/Fichas/Galicia.lean).
La distinción que el criterio quiere registrar no es expresable hoy en la plantilla: hace falta un tope
posterior al reparto.

### 3.4 De dónde vino: contraste → re-extracción

La observación de la ronda 0 dice
([galicia-ciclo.json:934](../../informes/galicia-ciclo.json); copia en [5.Once.json:129](../../fichas/galicia/5.Once.json)):

> «La ficha marca `se_prorratea=false` (deducción íntegra en el ejercicio de la inversión, pese a declarar
> `reparto_ejercicios=4`), mientras la guía reparte por partes iguales la deducción total entre el
> ejercicio de la inversión y los tres siguientes.»

La premisa es falsa: `reparto_ejercicios = 4` **sí** reparte (lo hace `Ficha.importe`), y `se_prorratea`
no tiene nada que ver con ejercicios. El contraste con la AEAT confundió los dos campos; esa observación
entró en el bucle de re-extracción ([ciclo.py:331-340](../../ciclo.py)), que es el único mecanismo que
edita fichas, y la ficha quedó con `se_prorratea: true` (commit `47ad706`, el mismo que introdujo el campo
`reparto_ejercicios` en el esquema y `repartoEnEjercicios` en la plantilla). La ronda 1 ya no reportó
observaciones, así que el falso positivo se cerró en silencio. No hay commit intermedio con el JSON de esa
ronda: la atribución causal es por el mecanismo del bucle, no por un diff.

### 3.5 Por qué las comprobaciones deterministas no lo vieron

- `se_prorratea` es booleano y **no tiene evidencia literal obligatoria**: `campos_numericos`
  ([validar.py:106-131](../../validar.py)) solo exige `evidencias` para cifras, así que un
  `se_prorratea: true` sin frase que lo respalde pasa.
- El disparador léxico `prorrateo` ([validar.py:212-218](../../validar.py)) se satisface con
  `se_prorratea` **o** con `reparto_ejercicios > 1`: como 5.Once ya tiene `reparto_ejercicios = 4`, el
  check no exige nada más.
- La mutación solo demuestra que la bandera tiene efecto, no que sea correcta: `mutar.py:99` cambia
  `prorratea` y el mutante se detecta (346/348 en Galicia), precisamente porque `generar.py` añade siempre
  un caso con `compartida := true`.
- El test diferencial Python-Lean compara implementaciones, y las dos comparten el mismo campo mal puesto.

## 4. Arreglo propuesto

### 4.1 En la ficha (obligatorio)

En `pipeline/fichas/galicia/5.Once.json`:

```diff
-      "se_prorratea": true,
+      "se_prorratea": false,
```

y nada más: se quedan `"tope_individual": 4000`, `"reparto_ejercicios": 4` y el 15 %. Se regenera con
`pipeline/regenerar.py galicia` (no llama a ningún modelo, [regenerar.py:1-12](../../regenerar.py)); el
`def` pierde `seProrratea := true` y el caso con `compartida := true` pasa a valer
`eurosConCentimos 37 50`. Los cuatro casos ciegos y los 305 casos de borde de Galicia no cambian, salvo
ese ejemplo que hoy afirma lo contrario de la ley.

Nota de modelización: con `se_prorratea: false`, una inversión conjunta de dos contribuyentes no se
reparte, porque la ficha no tiene regla legal que repartirla; quién deduce qué en ese supuesto queda fuera
del alcance de la ficha, igual que el resto de cuestiones de atribución. Si se quiere dejar constancia,
basta una `Duda` nueva en la ficha (la ficha ya tiene una sobre la regularización por incumplimiento,
`dudas[1]`).

### 4.2 En el criterio y las dudas

- **Recomendado: retirar el criterio `topeSobreTotalAntesDelProrrateo`.** La duda del texto
  (`dudas[0]`) es real —el precepto no dice si los 4.000 € son del total o de cada ejercicio— pero la
  guía de la AEAT la resuelve con una frase explícita, y con la lectura adoptada los dos campos no
  cambian nada más. Un `Criterios` que solo se distingue por `unidades` es un criterio falso.
- Si se prefiere conservarlo, la alternativa debe codificarse con un campo nuevo de la plantilla, p. ej.
  `topePorEjercicio : Option Centimos`, aplicado **después** de dividir por `repartoEnEjercicios`. Eso sí
  es un cambio de plantilla (y de `modelo.py`, `generar.py`, `validar.py` y `mutar.py`) y merece su propio
  átomo; no es necesario para que la ficha sea fiel a la lectura adoptada.
- `dudas[0]` puede quedarse como `Duda` del docstring, pero entonces sin `Criterios` generado: la fuente
  AEAT ya está citada en la propia ficha.

### 4.3 Guardarraíles propuestos (fuera de alcance; no los he tocado)

1. `pipeline/validar.py`: regla determinista nueva — `se_prorratea: true` exige un literal del propio
   apartado con «partes iguales» / «prorrate» **referido a contribuyentes**, y no la cláusula de
   «ejercicios siguientes», que es `reparto_ejercicios`. Es el hueco que dejó pasar este caso.
2. Esquema: renombrar el campo a `se_prorratea_entre_contribuyentes` (o aclararlo en el prompt de
   contraste, [contraste.py:40-62](../../contraste.py), que es donde nació el falso positivo; el prompt de
   extracción ya lo dice bien en su regla 4, [prompts/extraer.md:82](../../prompts/extraer.md), y en su regla
   5 quinquies, [línea 90](../../prompts/extraer.md)).
3. `pipeline/README.md:128-129` sigue diciendo que el prorrateo de una deducción entre varios ejercicios
   «hoy va a revisión»: desde `47ad706` la plantilla tiene `repartoEnEjercicios`. Documentación desfasada.
4. Mismo defecto, fuera de mi alcance: `5.Veintidós` (dos fichas) y `5.Veinticuatro` también marcan
   `se_prorratea: true` y su unidad no contiene ninguna frase de reparto entre contribuyentes. No las he
   analizado ni tocado; conviene un átomo aparte.

## 5. Verificación

- **Compilación Lean** (`lake build LeyEspanola.Territorial.Fichas.Galicia
  LeyEspanola.Pruebas.Fichas.Galicia`): correcta, 15 trabajos, exit 0. Compilan la plantilla
  `FichaDeduccion`, el módulo generado y las pruebas ciegas de Galicia, es decir, los casos `by decide`
  que hoy fijan los 18,75 € (el `example` compila, y por eso el error es invisible: compilar no es
  validar).
- **Cálculo reproducible**: los importes de este informe salen de `pipeline/modelo.py` (el espejo Python
  de la plantilla), con la ficha tal cual y con `se_prorratea: false`; y de ahí pasan a Lean vía
  `generar.py`.
- **Tests unitarios del pipeline** (`python3 -m unittest scripts.tests.test_pipeline -v`): 10 tests, OK en
  0,48 s, incluidos `test_modulo_diferencial_al_dia_con_python` (el módulo diferencial Python-Lean está al
  día: el mismo campo mal puesto a los dos lados no se ve) y `test_reparto_cotitulares_y_fija_con_base`.
  También pasa `test_disparadores_lexicos_detectan_omisiones_y_aceptan_justificacion`, que usa 5.Once como
  ejemplo de «prorrateo» + «ejercicios siguientes» + «incompatible»: el disparador se conforma con
  `reparto_ejercicios = 4` y no mira el `se_prorratea` de más.
- **Suite completo** (`python3 -m unittest discover -s scripts/tests -q`): 123 tests en 697 s, **1 fallo**:
  `test_landing_al_dia`, «landing/estado.json no coincide con el estado actual». Es previo a este átomo:
  `scripts/landing.py` no lee `pipeline/informes/` y el único cambio de la rama es este `.md`
  (`git status` solo muestra `pipeline/informes/diagnostico/`), así que la landing ya estaba desfasada en
  `eb3bb41`. No la he regenerado: está fuera de mi alcance.
- **No ejecutado**: `pipeline/ejecutar.sh` (prohibido por el encargo) y ninguna llamada a modelo; la caché
  no se ha tocado.

## 6. Lo que queda abierto

- El reparto plurianual está modelado como «importe de un ejercicio», sin año: la plantilla no impide
  sumar la deducción en un quinto ejercicio ni distingue la anualidad. La ficha no puede cubrir el
  requisito del backlog «en el cuarto ejercicio posterior ya no hay deducción»
  ([revision/cobertura/a6.tareas.json](../../../revision/cobertura/a6.tareas.json), tarea de 5.Once): eso
  toca al módulo de integración, no a la ficha.
- El reparto por partes iguales trunca al céntimo (`… / f.repartoEnEjercicios`,
  [FichaDeduccion.lean:388-391](../../../LeyEspanola/Territorial/FichaDeduccion.lean)): si el total no es
  divisible por 4 se pierden céntimos y no hay regla de resto (p. ej. 150,15 € → 37,53 × 4 = 150,12). No
  afecta a 5.Once en los casos compilados, pero es una simplificación no documentada.
- La pérdida del beneficio por incumplimiento (5.Once.3) y la regularización de las anualidades ya
  deducidas no se pueden modelar con la plantilla; hoy viven en `requisitos` y en una `Duda`
  ([5.Once.json:46 y :62-70](../../fichas/galicia/5.Once.json)). Coherente con `apartados_no_formalizados`
  (5.Once.3), pero conviene saberlo: la ficha no calcula la devolución de lo deducido.

## Fuentes

- **Norma**: Texto refundido de las disposiciones legales de la Comunidad Autónoma de Galicia en materia de
  tributos cedidos por el Estado, aprobado por Decreto Legislativo 1/2011, de 28 de julio
  (`BOE-A-2011-18161`), art. 5.Once.1 a 5.Once.4 — `fuentes/es/BOE-A-2011-18161.md`, líneas 425-447.
  Derecho aplicable: art. 46.1.c) de la Ley 22/2009, que cede a la comunidad las deducciones y sus límites.
- **Guía**: AEAT, Manual práctico de Renta 2025, deducciones autonómicas de Galicia, «Por inversión en
  acciones de entidades que cotizan en el segmento de empresas en expansión del mercado alternativo
  bolsista» — `fuentes/contraste/aeat-irpf-2025-galicia.md`, líneas 476-503, descargado el 2026-12-10.
- **Código y datos citados**: `pipeline/fichas/galicia/5.Once.json`, `pipeline/modelo.py` (líneas 100-205
  y 257-263), `pipeline/prompts/extraer.md` (reglas 4 y 5 quinquies), `pipeline/validar.py` (106-131,
  212-218), `pipeline/mutar.py` (90-100), `pipeline/contraste.py` (40-62, 310-318), `pipeline/ciclo.py`
  (331-340), `pipeline/generar.py` (casos con `compartida`), `pipeline/regenerar.py`,
  `LeyEspanola/Territorial/FichaDeduccion.lean` (300-391, 560-588),
  `LeyEspanola/Territorial/Fichas/Galicia.lean` (1314-1330, 1959-1972),
  `LeyEspanola/Territorial/DeduccionesIRPFGalicia.lean` (líneas 174-177: la versión a mano deja 5.Once
  como no formalizado por depender de requisitos societarios; la versión a mano es la oficial y esta ficha
  generada no la contradice en cifras), `pipeline/informes/galicia-ciclo.json` (925-949),
  `pipeline/informes/galicia-revision.md` (216-217), `pipeline/README.md` (48-52, 128-129).
