# G5 · Diagnóstico de «base máxima (por vivienda)» — Galicia, art. 5.Veintidós

Átomo G5, 10-12-2026, rama `atomo/g5-diagnostico`. Diagnóstico de solo lectura: no se ha editado
ninguna ficha, prompt, plantilla ni Lean generado, y no se ha ejecutado `pipeline/ejecutar.sh`.

## Veredicto

**El error es de la ficha (extracción: la cifra está en el campo equivocado). No es un caso ciego mal
planteado, y arreglarlo no exige ningún constructor nuevo en la plantilla.** El hueco de plantilla que
sí existe —no hay campo para un tope plurianual— es otra cosa, ya inventariada por el proyecto, y no
es lo que produce los dos mutantes.

En concreto: `cuantia.base_maxima = 9000` recoge el tope del apartado 2, que la ley refiere a **la
deducción entera por vivienda** (horizonte plurianual), pero la plantilla aplica ese campo al **gasto
del ejercicio**. El resultado es una cifra muerta: con el máximo legal de tres viviendas
(apartado 4.g), el tope anual por vivienda de 3.000 € del apartado 3 ya deja la base en 9.000 € como
mucho, así que el 9.000 no puede recortar nada nunca. Los dos mutantes que el piloto deja vivos son
exactamente eso, y **ningún caso ciego puede detectarlo** porque exigiría cuatro o más viviendas, que
el propio artículo prohíbe.

| Hipótesis | Estado | Razón en una línea |
|---|---|---|
| **Extracción** | **causa** | La ficha captura el 9.000 con su literal, pero lo mete en un campo que el evaluador aplica al ejercicio; la ley lo refiere al conjunto de la deducción |
| Plantilla | hueco real, pero **declarado y no bloqueante** | `Ficha` no tiene campo para un tope plurianual (`arrastre_ejercicios` solo se imprime en el docstring), pero el importe de un ejercicio sí cabe entero en la plantilla: `baseMaximaPorUnidad := 3000` |
| Caso ciego | **descartado** | No existe situación legal que distinga 9.000 de ∞ (apartado 4.g: máximo tres viviendas); el mensaje «falta un caso que lo pruebe» de `mutar.py` es un falso diagnóstico |

## 1. La discrepancia exacta

El piloto no deja un caso ciego fallido en 5.Veintidós: deja **dos mutantes supervivientes**.

- `pipeline/informes/galicia-mutacion.json` (`sobreviven`): `"5.Veintidós/adecuacionInmuebleVacioAlquiler: baseMaxima+1€ (falta un caso que lo pruebe)"` y `"…: sin baseMaxima (falta un caso que lo pruebe)"`. Total 348, detectados 346.
- `pipeline/informes/galicia-revision.md:258-259` (sección 6) repite esas dos líneas.
- `pipeline/README.md:87-88` nombra la discrepancia abierta como «la base máxima por vivienda».

## 2. El texto: tres topes con horizontes distintos

`fuentes/es/BOE-A-2011-18161.md` (Decreto Legislativo 1/2011, de 28 de julio, texto articulado de la
Ley de tributos cedidos de Galicia), art. 5.Veintidós, y su contraste con el Manual de Renta 2025
(`fuentes/contraste/aeat-irpf-2025-galicia.md`). En las citas, `BOE:nnn` es una línea del primer
fichero y `contraste:nnn` del segundo.

| Tope | Texto oficial | Horizonte | Campo correcto |
|---|---|---|---|
| 15 % | «los contribuyentes podrán deducir de la cuota autonómica el 15 % de las cantidades satisfechas por las obras de reparación y conservación» (BOE:595) | — | `cuantia.porcentaje` |
| **9.000 €** | «**La base máxima de esta deducción** ascenderá a 9.000 euros por vivienda y estará constituida por las cantidades justificadas con factura» (BOE:597). AEAT: «La base máxima de la deducción ascenderá a 9.000 euros por vivienda, tanto en tributación individual como en tributación conjunta» (contraste:880) | **el conjunto de la deducción por vivienda** | ninguno de los dos: no cabe en una ficha que calcula un ejercicio |
| **3.000 €** | «**La base máxima anual** de esta deducción será de 3.000 euros por vivienda, tanto en tributación individual como en tributación conjunta. Las cantidades satisfechas no deducidas por exceder la base este máximo podrán deducirse con el mismo límite en los dos ejercicios siguientes» (BOE:599; AEAT:888) | **cada ejercicio** | `base_maxima_por_unidad` |
| 6.000 € | «En caso de que convivan en el tiempo la deducción regulada en este artículo para dos o para las tres viviendas, a los efectos del límite señalado en el apartado 3, se elevará hasta 6.000 euros la base máxima total anual» (BOE:617; AEAT:892) | total anual de la unidad, con 2 o 3 viviendas | ficha de la variante (`…VariasViviendas`), fuera de este átomo |

La propia guía distingue los dos primeros por el adjetivo: «la base máxima **de la deducción**» frente
a «la base máxima **anual** de la deducción». Y cuadra con la aritmética del apartado 3: 3.000 € por
el ejercicio del arrendamiento más los dos siguientes = 9.000 €. (La coincidencia 3 × 3.000 = 9.000 es
corroboración, no fuente: ni la ley ni la guía escriben «acumulado»).

Límite máximo de unidades: apartado 4.g, «Que el contribuyente sea propietario de un máximo de tres
viviendas, con independencia de donde estén estas radicadas, que puedan ser destinadas al
arrendamiento» (BOE:615).

## 3. Qué hace la ficha

`pipeline/fichas/galicia/5.Veintidós.json`, deducción `adecuacionInmuebleVacioAlquiler`:

```json
"cuantia": { "tipo": "porcentual", "porcentaje": 15, "base_maxima": 9000, "unidad": "vivienda arrendada", … },
"base_maxima_por_unidad": 3000,
"arrastre_ejercicios": 2,
"reparto_ejercicios": 1,
"apartados": ["5.Veintidós.1", ".2", ".3", ".4", ".6", ".7"]
```

Ambas cifras están extraídas **con su literal** (evidencias `cuantia.base_maxima` → «La base máxima de
esta deducción ascenderá a 9.000 euros por vivienda» y `base_maxima_por_unidad` → «La base máxima anual
de esta deducción será de 3.000 euros por vivienda»). Es decir: no se ha perdido ninguna cifra; el
problema es dónde está puesta. La propia ficha anota la duda que delata el desajuste:

> «Duda: El texto no aclara si los 9.000 euros de base máxima se agotan con las obras de un año o se
> refieren al conjunto de obras de la vivienda» (`LeyEspanola/Territorial/Fichas/Galicia.lean:1766`)

Lean generado (`LeyEspanola/Territorial/Fichas/Galicia.lean:1769-1772`):

```lean
def adecuacionInmuebleVacioAlquiler : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 9000) }
    seProrratea := true
    baseMaximaPorUnidad := some (euros 3000) }
```

## 4. Qué hace la plantilla

Los dos topes se aplican **al mismo ejercicio, anidados**:

1. `Ficha.gastoLimitado` recorta el gasto a `baseMaximaPorUnidad × unidades`
   (`LeyEspanola/Territorial/FichaDeduccion.lean:346-347`): `min(gasto, 3.000 × viviendas)`.
2. `DeduccionPorcentual.baseAplicable` lo vuelve a recortar a `baseMaxima`
   (`LeyEspanola/Territorial/DeduccionesAutonomicasVocabulario.lean:312-313`, campo descrito como
   «Base de deducción máxima» en `:298-299`): `min(·, 9.000)`.

Con eso, el 9.000 queda como un **segundo tope anual del conjunto**, que no es lo que dice la ley.

## 5. Prueba de que el 9.000 no puede morder nunca

`baseMaximaPorUnidad × unidades = 3.000 × 3 = 9.000` en el máximo legal. Por tanto, para toda
situación con `unidades ≤ 3` se cumple `min(9.000, 3.000·u) = 3.000·u`, y el segundo recorte es
inocuo.

Barrido sobre el espejo Python (`pipeline/modelo.py`, el mismo que usa `mutar.py`), con el espejo
validado contra el kernel por `pipeline/test_diferencial.py`: 3.864 situaciones legales (viviendas 1-3,
gasto de 0 a 40.000 € de 250 en 250, individual y conjunta, con y sin prorrateo entre 2 y 3
cotitulares):

- `sin baseMaxima`: **0** casos lo distinguen.
- `baseMaxima + 1 €` (9.001): **0** casos.
- `baseMaxima − 1 €` (8.999): 1.000 casos, **solo con 3 viviendas y gasto ≥ 9.000 €** (ahí el tope por
  unidad toca exactamente 9.000 y bajar el global sí recorta 1 €) — por eso ese mutante sí muere.

Las únicas situaciones que distinguen el mutante «sin baseMaxima» son las de 4 y 5 viviendas
(p. ej. 4 viviendas con 20.000 €: 1.350 € con el tope, 1.800 € sin él), que el apartado 4.g prohíbe y
que la propia ficha da por acreditadas en `requisitos` («un máximo de tres viviendas destinables al
arrendamiento»).

## 6. Por qué NO es un caso ciego mal planteado

- **No existe caso legal que lo detecte.** Lo anterior lo cierra: haría falta `unidades ≥ 4`.
- **Los casos ciegos que hay son correctos y no tocan el 9.000.** Los cuatro retenidos para esta ficha
  (`casos_ciegos` de la ficha) fijan el tope anual de 3.000 € con una vivienda:
  `{gasto := euros 9000} = euros 450`, `{gasto := eurosConCentimos 3000 1} = euros 450`,
  `{gasto := euros 2400, conjunta := true} = euros 360`, `{gasto := euros 4500, requisitos := false} = euros 0`.
  Ninguno viola ningún apartado.
- **El mensaje del pipeline está mal clasificado.** `mutar.py` solo etiqueta «CIFRA SIN EFECTO» si el
  mutante no se distingue en la batería amplia (`pipeline/mutar.py:143-152`), y esa batería usa
  `unidades ∈ (1, 2, 4)` (`pipeline/mutar.py:138-141`). El 4 —situación prohibida por el 4.g— es lo que
  impide que salte la etiqueta correcta y lo que convierte el hallazgo en un falso «falta un caso». Por
  la regla 5 del proyecto («Una cifra sin efecto es un error, no un test que falta»,
  `pipeline/README.md:116`), estas dos entradas deberían estar en la sección 2 del informe de revisión
  —«Cifras sin efecto»—, que hoy dice «Ninguna» (`pipeline/informes/galicia-revision.md:169-171`),
  y no en la sección 6.
- Ningún control del piloto lo vio: ni el contraste con la guía, ni la ronda del segundo modelo, ni el
  árbitro mencionan el 9.000 en el campo equivocado (solo discuten el prorrateo y la relación con los
  6.000 €). Lo único que lo detecta es la mutación, y la mutación lo etiqueta mal.

## 7. Lo que NO falta: reparto plurianual y `mejorDe` ya existen (y por qué aquí no sirven)

Comprobado antes de concluir nada, como pedía el encargo:

- **`mejorDe` existe y la ficha lo usa.** `LeyEspanola/Territorial/FichaDeduccion.lean:560`, y las dos
  fichas del artículo están declaradas como variantes excluyentes en
  `LeyEspanola/Territorial/Fichas/Galicia.lean:1983-1984`
  (`adecuacionInmuebleVacioAlquilerVariantes`). Correcto y sin relación con este fallo.
- **El reparto plurianual existe (`repartoEnEjercicios`, `FichaDeduccion.lean:317-320` y `:388-392`),
  pero no puede modelar este artículo: divide, no arrastra.** Con `reparto_ejercicios: 3` el caso ciego
  `{gasto := euros 9000} = euros 450` pasaría a dar 150 € (rompe el test). Y con 6.000 € de obras daría
  150 € al año durante tres años (450 € en total), en vez de los 450 € del ejercicio del arrendamiento
  más los 450 € del siguiente que resultan del tope anual de 3.000 € con arrastre del exceso. El reparto
  por partes iguales es el uso correcto en `5.Once` (`inversionEmpresasEnExpansion:
  reparto_ejercicios = 4`) y sería un error aquí. La ficha hace bien dejándolo en 1.
- **El hueco auténtico de plantilla** es otro: `Ficha` no tiene campo para un tope de base plurianual,
  y `arrastre_ejercicios` nunca llega al Lean (`pipeline/generar.py:141-142` lo escribe solo como frase
  del docstring). Por eso el 9.000 y el arrastre de dos ejercicios del apartado 3, y el de cuatro del
  apartado 7, no están formalizados. Es un límite ya inventariado por el proyecto
  (`pipeline/README.md:128-129`, «Bases máximas por unidad y por ejercicio con arrastre a ejercicios
  siguientes … (Galicia 5.Once, 5.Veintidós): hoy van a revisión»). Coherente con que la versión a mano
  oficial deje el artículo fuera: `LeyEspanola/Territorial/DeduccionesIRPFGalicia.lean:181-184` declara
  5.Veintidós «no formalizado».

## 8. Arreglo propuesto

### 8.1 Ficha (el arreglo, sin tocar plantilla ni Lean)

Que el 9.000 salga del campo anual y quede como lo que es —tope del conjunto, no del ejercicio—:

```json
"cuantia": { …, "base_maxima": null, "porcentaje": 15, "unidad": "vivienda arrendada" },
"base_maxima_por_unidad": 3000,
"arrastre_ejercicios": 2,
"reparto_ejercicios": 1
```

- Quitar la evidencia `cuantia.base_maxima` (la cifra deja de ser un campo) y añadir a `requisitos` una
  frase con su literal: «La base máxima de la deducción es de 9.000 euros por vivienda (tope del
  conjunto de la deducción, que la ficha no comprueba porque calcula un solo ejercicio)».
- La duda ya anotada en `LeyEspanola/Territorial/Fichas/Galicia.lean:1766` se resuelve con el criterio
  de la guía y deja de ser duda.

Lean resultante:

```lean
def adecuacionInmuebleVacioAlquiler : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500 }
    seProrratea := true
    baseMaximaPorUnidad := some (euros 3000) }
```

Verificación hecha con el espejo Python (la que haría el pipeline):

- Los **11 casos existentes** de la ficha (7 de borde que genera `generar.py` y los 4 ciegos retenidos)
  dan **el mismo importe**: 0 cambios. No se rompe ningún test ciego ni ningún ejemplo de la AEAT.
- Mutantes de la ficha: **9 → 6**, y **0 supervivientes**. (Desaparecen los tres de `baseMaxima`; los
  tres de `baseMaximaPorUnidad` y los dos de `porcentajePB` ya morían con los casos actuales, y el de
  prorrateo también.)
- Efecto en la comunidad: 348 mutantes → **345**, con **345/345 detectados** (100 %), y la sección 6 del
  informe de revisión se queda sin entradas de 5.Veintidós.

### 8.2 Prompt de extracción (para que no vuelva a pasar)

`pipeline/prompts/extraer.md:91` (regla 5 quinquies) dice solo «base máxima de la deducción por unidad
(«3.000 euros por vivienda»), además de la base máxima total de `cuantia.base_maxima`». Conviene
precisar el **horizonte**, que es lo que aquí faltó:

> `cuantia.base_maxima` y `base_maxima_por_unidad` son topes de la **base del ejercicio** (total y por
> unidad). Un tope que la norma refiera al **conjunto de la deducción** a lo largo de varios ejercicios
> («la base máxima de esta deducción», frente a «la base máxima anual») no va en ninguno de los dos
> campos: va a `requisitos` con su literal y, si procede, a `dudas` o `apartados_no_formalizados`.

Como el proyecto no edita fichas a mano (regla 4, `pipeline/README.md:113-114`), el camino real es:
cambiar el prompt y **re-extraer** 5.Veintidós con la observación de que las dos cifras no comparten
horizonte.

### 8.3 `pipeline/mutar.py` (para que el diagnóstico se etiquete solo)

La batería amplia (`pipeline/mutar.py:138-141`) no debería salir del supuesto de hecho: con
`unidades ∈ (1, 2, 4)` un tope que solo muerde con 4 viviendas parece tener efecto. Basta usar el mismo
máximo de unidades que los casos de la ficha (1-3) para que salte «CIFRA SIN EFECTO», o añadir un
tercer veredicto explícito: «cifra sin efecto dentro del supuesto de hecho (solo la distingue una
situación que la norma prohíbe)». Es la lectura que el propio proyecto ya tiene por correcta.

### 8.4 Plantilla (solo si se quiere formalizar el tope plurianual)

Si el piloto quiere además el 9.000 y los arrastres, hace falta un campo nuevo en `Ficha` —p. ej.
`topeGlobalDeBase : Option Centimos`— y un dato nuevo en `Situacion` (la base ya aplicada a esa vivienda
en ejercicios anteriores), con lo que la base del ejercicio sería
`min(gasto, baseMaximaPorUnidad × unidades, topeGlobalDeBase − baseYaAplicada)`. Cambia el contrato de
la plantilla, que hoy es «el importe de la ficha es el de un ejercicio» (`FichaDeduccion.lean:317-320`),
y exige decidir también el arrastre del apartado 7 (cuota autonómica insuficiente, 4 ejercicios). Coste
alto para una ficha; recomiendo declararlo no formalizado, como ya se hace en la versión a mano.

## 9. Qué queda abierto

- **Fuera de este átomo, en la misma unidad:** la variante de 2 o 3 viviendas no recoge los 6.000 € de
  base máxima total anual del apartado 5 (`base_maxima_por_unidad: null` y `base_maxima: 9000`); es
  objeción de severidad alta del segundo modelo (`pipeline/informes/galicia-revision.md:130`). Ahí el
  campo correcto sí existe: `cuantia.base_maxima: 6000` con `base_maxima_por_unidad: 3000` (el ejemplo
  de la AEAT `{gasto := euros 6000, unidades := 3} = euros 900` seguiría valiendo).
- **Fuera de la ficha:** el arrastre de 4 ejercicios del apartado 7 por insuficiencia de cuota
  autonómica convive con el de 2 del apartado 3; la ficha solo anota uno (`arrastre_ejercicios: 2`), y
  la plantilla no modela ninguno de los dos.
- **No comprobado aquí:** que la re-extracción con el prompt corregido produzca exactamente la ficha
  propuesta en 8.1. Eso exige los pasos 1 (extraer con la observación), 2 (validar), 5 (generar) y 6
  (mutación) de la tabla de `pipeline/README.md:13-18`, que no se han ejecutado.

## Fuentes

- `fuentes/es/BOE-A-2011-18161.md` — Decreto Legislativo 1/2011, de 28 de julio (texto articulado de
  las disposiciones legales de Galicia en materia de tributos cedidos), art. 5.Veintidós, líneas
  593-621; requisito de las tres viviendas en el 4.g (línea 615). SHA-256 del fichero según la ficha:
  `6271fa5f…`.
- `fuentes/contraste/aeat-irpf-2025-galicia.md` — Manual práctico de Renta 2025, «Por gastos derivados
  de la adecuación de un inmueble vacío con destino al arrendamiento como vivienda», líneas 860-945.
  Fecha de descarga 2026-12-10; SHA-256 `b4f6aba5…`.
- Informes del piloto: `pipeline/informes/galicia-mutacion.json`, `pipeline/informes/galicia-revision.md`,
  `pipeline/fichas/galicia/5.Veintidós.json` (evidencias y `casos_ciegos`).
- Código: `pipeline/modelo.py`, `pipeline/generar.py`, `pipeline/mutar.py`, `pipeline/validar.py`,
  `pipeline/prompts/extraer.md`; `LeyEspanola/Territorial/FichaDeduccion.lean`,
  `LeyEspanola/Territorial/DeduccionesAutonomicasVocabulario.lean`,
  `LeyEspanola/Territorial/Fichas/Galicia.lean`,
  `LeyEspanola/Territorial/DeduccionesIRPFGalicia.lean` (versión a mano oficial).

## Comprobaciones ejecutadas

- `lake build LeyEspanola.Territorial.Fichas.Galicia` → correcto (13 trabajos; el módulo generado con
  sus `by decide` compila).
- `python3 pipeline/test_diferencial.py --check` → «diferencial Python↔Lean al día (176 aserciones)».
- Barrido y recuento de mutantes sobre el espejo Python de `pipeline/modelo.py` (scripts en `/tmp`, no
  versionados): 3.864 situaciones legales y la comparación de los 11 casos de la ficha propuesta.
- No se ha ejecutado `pipeline/ejecutar.sh` (regla del átomo: solo tests unitarios y caché).
