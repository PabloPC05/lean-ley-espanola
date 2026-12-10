# G3 — Galicia 5.Dieciocho: honorarios del certificado (la guía da 150 €, la ficha 75 €)

Diagnóstico de solo lectura. No se ha modificado ninguna ficha, plantilla ni generador.

## Veredicto

Las tres causas existen, pero en capas distintas y hay que separarlas porque el arreglo de cada una
es distinto:

1. **La cifra del informe (150 € frente a 75 €) es un CASO mal planteado.** El caso
   `{'gasto': 150, 'unidades': 1, 'compartida': True}` mezcla dos unidades de medida: declara una
   deducción compartida y espera el importe íntegro del edificio. Con `compartida = true` y el
   prorrateo que manda la ley, **ninguna** variante de cuantía puede devolver 150: lo he comprobado
   con las cuatro de la tabla del §6 y todas dan 75. Re-plantear el caso, no tocar la ficha, es lo
   que cierra esta discrepancia.
2. **El defecto de fondo de la ficha es de EXTRACCIÓN.** La letra b) cuantifica la deducción como
   «el coste de los honorarios … con un límite único de 150 €», no como 150 € fijos. La ficha la
   modela como `fija`/`por_unidad: 150`, que ignora el gasto: deduce 150 € también con 20 € de
   honorarios. El propio informe lo trae al lado (90 € esperados, 150 € obtenidos,
   `galicia-revision.md:28`).
3. **La extracción no pudo acertar por un hueco de PLANTILLA**, y esto es lo que hay que arreglar
   primero si se quiere la ficha correcta: `Cuantia` no tiene ningún constructor «el coste con un
   tope» (`FichaDeduccion.lean:273-283`), y el sustituto —`porcentual 100 %` con base máxima— está
   prohibido por el validador G2, que exige que toda cifra de la ficha aparezca en el texto legal
   (`validar.py:427-438`). El 5.Dieciocho.1.b) **no dice «100 %»** (lo dice la guía, no la ley), así
   que el pipeline rechazó ese cambio y lo dejó registrado
   (`pipeline/fichas/galicia/5.Dieciocho.json:436`, `ronda_segundo_modelo.descartada`).

Orden de arreglo: caso (barato, inmediato) → plantilla → ficha. Mientras no se resuelva la
plantilla, tocar la ficha solo cambia un error por otro.

## 1. Qué dice la norma, literalmente

- **Ley** — Decreto Legislativo 1/2011, texto refundido de tributos cedidos de Galicia, art.
  5.Dieciocho.1.b) (`fuentes/es/BOE-A-2011-18161.md:533`):

  > «b) El coste de los honorarios para la obtención del certificado que justifique el salto de letra
  > en la calificación energética del inmueble, así como las tasas relacionadas con su inscripción en
  > el Registro de Certificados de Eficiencia Energética de Edificios de la Comunidad Autónoma de
  > Galicia, con un límite único de 150 € que será prorrateado en función del porcentaje de
  > titularidad de la vivienda.»

  Dos cosas que fija el texto y una que no fija: (i) la base es **el coste** satisfecho; (ii) hay un
  **límite único de 150 €**; (iii) el límite se **prorratea por el porcentaje de titularidad**. Lo
  que **no** dice es un porcentaje del coste: el «100 por 100» es de la guía. La letra a), en cambio,
  sí habla de porcentaje («El 15 %», `:531`).

- **Guía de la AEAT** — Manual práctico de Renta 2025, Galicia, obras de mejora de eficiencia
  energética (`fuentes/contraste/aeat-irpf-2025-galicia.md:702` y `:704`):

  > «El 100 por 100 del coste de los honorarios … con un límite único de 150 euros que será
  > prorrateado en función del porcentaje de titularidad de la vivienda.»

  > «El límite es único por certificado e inscripción. Es decir, si el certificado es relativo a un
  > edificio de viviendas el límite será de 150 euros, y deberá prorratearse entre todos los
  > comuneros en función del porcentaje de titularidad de las mismas.»

- **La guía no trae ningún ejemplo numérico de esta deducción.** Lo he comprobado sobre la sección
  completa del manual (líneas 682-748 del fichero de contraste): no aparece «ejemplo», «supuesto» ni
  «por ejemplo». El «ejemplo de la guía: 150 €» del informe no es un ejemplo de la guía: es la cifra
  del límite convertida en importe esperado.

## 2. De dónde salen los 75 €

El caso está en `pipeline/informes/galicia-revision.md:57` (y en la ronda 2 de
`pipeline/informes/galicia-ciclo.json`):

> `- [Galicia 5.Dieciocho] obrasMejoraEficienciaEnergeticaCertificadoHonorarios: ejemplo de la guía`
> `150 €, ficha 75.0 € ({'gasto': 150, 'unidades': 1, 'compartida': True}).`

La cadena que lo produce:

1. La ficha declara `cuantia.tipo = "fija"`, `por_unidad = 150` (`5.Dieciocho.json:105-106`) y
   `se_prorratea = true` (`:113`), con `base_maxima_por_unidad = null` (`:122`).
2. `generar.py` lo traduce a `{ cuantia := .fija (euros 150) none, seProrratea := true }`
   (`LeyEspanola/Territorial/Fichas/Galicia.lean:1574-1581`).
3. `Cuantia.fija` calcula `150 × unidades` e ignora el gasto (`FichaDeduccion.lean:277`, `:292`).
4. `Ficha.importe` aplica `repartoIgualitario`, que con `compartida = true` divide por dos
   (`FichaDeduccion.lean:369-372`, `:388-392`). 150 €/2 = **75 €**.

Es decir: los 75 € no vienen del modelado de la cuantía, vienen del prorrateo. La ficha incluso
compila la lectura en un `example` (`Galicia.lean:1589`: `{ gasto := euros 1000, compartida := true }
= euros 75`), de modo que el defecto queda fijado en la suite de pruebas.

Y el prorrateo no es el error: la ley manda prorratear el límite de 150 € por el porcentaje de
titularidad, y con dos comuneros al 50 % y 150 € de coste cada uno deduce 75 € (que es lo que hace
la plantilla, aunque por otra vía: ver §4.3). El 150 € del informe
es el límite del edificio, no la deducción de un contribuyente. Por eso el caso se contradice solo:
si es compartida, el esperado tiene que ser la parte de uno.

## 3. El error real de la ficha (extracción)

Independiente del caso anterior, la ficha no dice lo que dice la ley. Con un coste por debajo del
límite, el texto manda deducir el coste y la ficha deduce 150 €:

| caso | lo que dice la ley | ficha |
|---|---|---|
| honorarios + tasas = 20 €, titular único | 20 € | **150 €** |
| honorarios + tasas = 80 €, titular único | 80 € | **150 €** |
| honorarios + tasas = 90 €, titular único | 90 € | **150 €** |
| honorarios + tasas = 150 €, titular único | 150 € | 150 € |
| honorarios + tasas = 500 €, titular único | 150 € | 150 € |

El desacuerdo aparece en la tercera fila, que es la que el informe ya trae
(`galicia-revision.md:28`: «esperado 90 €, ficha 150.0 € … los 150 € son solo un techo, no una
cuantía fija»). La ficha también lo sabe y lo deja escrito: `dudas[0]` (`5.Dieciocho.json:146`, «una
ficha de importe fijo de 150 euros por certificado daría 150 euros») y `criterios_rechazados` con el criterio
`costeEfectivoConTopeUnico` (`5.Dieciocho.json:188`). El control de segundo modelo lo eleva a
prioridad alta (`coste 80 € → debe deducir 80 €, no 150 €`).

La versión **a mano oficial** resuelve el mismo problema sin ambigüedad
(`LeyEspanola/Territorial/DeduccionesIRPFGalicia.lean:751-754`):

```lean
def deduccionEficienciaEnergetica (e : EficienciaEnergetica) : Centimos :=
  minCentimos (aplicarPB e.inversion 1500) (aplicarPB baseMaximaEficienciaEnergetica 1500) +
    minCentimos e.honorariosYTasas
      (aplicarPB limiteHonorariosEficienciaEnergetica e.titularidadPB)
```

con `limiteHonorariosEficienciaEnergetica := euros 150` (`:746`) y el porcentaje de titularidad como
dato del caso, `titularidadPB : PuntosBasicos := 10000` (`:737`). Sus comprobaciones fijan la
doctrina: `{ honorariosYTasas := euros 400 } = 150` y `{ honorariosYTasas := euros 400, titularidadPB
:= 5000 } = 75` (`:1123`, `:1134-1136`), es decir **coste con techo**, y techo prorrateado.

## 4. Por qué la extracción no pudo arreglarlo: plantilla y validador

### 4.1 No hay constructor «el coste con un tope»

`Cuantia` tiene cinco constructores (`FichaDeduccion.lean:273-283`): `porcentual`, `fija`,
`fijaConBase`, `escala` y `tipoMedio`. `fija` y `fijaConBase` ignoran el gasto por completo
(`:292-293`). Los otros tres sí miran el `gasto`, pero ninguno sirve: `porcentual` y `escala` **exigen
un porcentaje de la norma**, y `tipoMedio` aplica el tipo medio de gravamen del contribuyente, que es
la forma de neutralizar una ayuda integrada en la base, no de cuantificar un coste con techo. No hay
forma de decir «el importe es el gasto acreditado, hasta 150 €» sin escribir un porcentaje.

### 4.2 El sustituto (100 %) lo prohíbe G2, y G2 tiene razón

Toda cifra de la ficha tiene que poder rastrearse al texto de la unidad: `campos_numericos` incluye
`cuantia.porcentaje` (`validar.py:110-113`) y G2 exige que la cifra esté en el texto del BOE
(`validar.py:427-438`). El 5.Dieciocho.1.b) no contiene «100» en ninguna forma (`formas(100)` admite
«100», «cien por cien», «ciento por ciento», «doble», «duplic» — `validar.py:65-82`).

No es una norma arbitraria: cuando la ley dice el 100 %, G2 lo deja pasar. El precedente está en
Baleares, art. 4 (`fuentes/es/BOE-A-2014-6925.md:309`: «se deducirá el 100% de los importes … hasta
el límite máximo de 220 euros por hijo»), y su ficha usa justo la forma que a Galicia le falta:
`"tipo": "porcentual", "porcentaje": 100, "tope_por_unidad": 220`
(`pipeline/fichas/balears/4.json:16`). En Galicia la ley no escribe el porcentaje —solo «el coste»—,
así que la misma forma sería una cifra inventada.

El bloqueo está registrado como tal, no es una hipótesis: `5.Dieciocho.json:436`, dentro de
`ronda_segundo_modelo.descartada`, dice exactamente
«G2 5.Dieciocho/obrasMejoraEficienciaEnergeticaCertificadoHonorarios: `cuantia.porcentaje`=100 NO
aparece en el texto de esta unidad». La re-extracción que habría arreglado la ficha se descartó por
el hueco de la plantilla, y la ficha se quedó con `fija 150`.

El otro criterio rechazado, `costeEfectivoConTopeUnico`, cayó por un motivo aún más pobre: sus
`cambios` escriben `cuantia.tipo = "porcentaje"` (`5.Dieciocho.json:188`), que no es un tipo
válido (`de_json` acepta `"porcentual"`, `modelo.py:234-235`); `criterios.py:105-115` captura la
excepción y anota el mensaje genérico «los cambios no dejan una ficha legible». **Ese rechazo no
demuestra que la plantilla no pueda expresarlo**: demuestra que el parche estaba mal escrito. Aun
corrigiendo el nombre del tipo, G2 volvería a rechazarlo por el 100 (§4.2).

### 4.3 Segundo hueco: el prorrateo por titularidad

La ley prorratea el límite «en función del porcentaje de titularidad», que no es reparto por partes
iguales. La plantilla solo ofrece partes iguales: `seProrratea` está documentado como «¿Se prorratea
por partes iguales…?» (`FichaDeduccion.lean:308`) y `repartoIgualitario` divide por `cotitulares` o
por mitad (`:369-372`). `Situacion` no tiene porcentaje de titularidad. La versión a mano sí lo tiene
(`titularidadPB`, `DeduccionesIRPFGalicia.lean:737`).

Con dos cotitulares al 50 % las dos lecturas coinciden —por eso el caso del informe da 75 con
cualquier modelo—, pero con titularidad desigual no: al 70/30 con 150 € de coste, el titular del 70 %
deduce 105 € (su coste, con techo de 105 €); la plantilla solo puede dar 75/75.

### 4.4 Lo que la ficha NO necesita (comprobado, como pedía el encargo)

`repartoEnEjercicios` y `mejorDe` existen y se usan en el módulo generado
(`Galicia.lean:1319`, `:1323`, `:1950` para repartos plurianuales; `:1959-1971` para grupos de
variantes excluyentes; `mejorDe` está definido en `FichaDeduccion.lean:560`). El 5.Dieciocho no los usa y **hace bien**: la deducción se aplica en el
ejercicio en que finaliza la obra (`BOE:527`, `:529`), su `reparto_ejercicios` es 1 y no tiene
`variante_de` ni `grupo_exclusion`. Su ausencia no es el problema.

## 5. El otro hallazgo de 5.Dieciocho (mismo patrón)

`galicia-revision.md:27`: 2.100 € esperados, 1.350 € obtenidos con `{'gasto': 14000, 'unidades': 2,
'conjunta': true}`. La letra a) pone el límite de 9.000 € «por sujeto pasivo» (`BOE:531`), y la ficha
lo mete como `base_maxima` global, que recorta la base total. Se arregla con campos que **ya existen**
en la plantilla: `base_maxima: null` y `base_maxima_por_unidad: 9000` (`modelo.py:262`,
`validar.py:123-124`, `FichaDeduccion.lean:346`). Verificado: 1.350 € → 2.100 €. Es extracción pura, sin hueco de
plantilla.

## 6. Verificación numérica

Calculado con el espejo Python de la plantilla (`pipeline/modelo.py`, el que el pipeline usa para
evaluar casos), sin ejecutar el pipeline ni llamar a ningún modelo. «base/ud» = `porcentual 100 %` con
`base_maxima_por_unidad: 150`; «tope/ud» = `porcentual 100 %` con `tope_por_unidad: 150`; «global» =
`porcentual 100 %` con `base_maxima: 150`.

| caso | ficha actual | base/ud | tope/ud | global |
|---|---|---|---|---|
| coste 90 €, titular único | 150 | 90 | 90 | 90 |
| coste 150 €, titular único | 150 | 150 | 150 | 150 |
| coste 500 €, titular único | 150 | 150 | 150 | 150 |
| coste 150 €, compartida (el caso del informe) | **75** | **75** | **75** | **75** |
| coste 300 €, 2 certificados (ejemplo AEAT) | 300 | 300 | 300 | 150 |

Las conclusiones que saco de la tabla:

- La columna «actual» falla solo por abajo (coste menor que el límite). Es el error de extracción.
- La fila de `compartida` da 75 en las cuatro variantes: **el 150 € esperado no depende de la
  cuantía**. Es el caso.
- La fila de dos certificados distingue las lecturas del criterio `limitePorCertificadoIndependiente`:
  `base_maxima_por_unidad` y `tope_por_unidad` mantienen el límite por certificado (300 €, como el
  ejemplo de la guía y como el `example` ya compilado en `Galicia.lean:1591`), mientras que
  `base_maxima` global lo convierte en límite único por contribuyente (150 €). Es decir: las dos
  lecturas del criterio son expresables; no hay que inventar nada.

## 7. Arreglo concreto propuesto

### 7.1 Caso (cierra la discrepancia del informe)

Re-plantear el caso en la ronda de contraste con una de las dos formas coherentes, y no admitir
mezclas:

- Titular único, 150 € de honorarios y tasas: `{'gasto': 150, 'unidades': 1}` → esperado 150 €.
- Edificio con dos comuneros al 50 %, 150 € de coste total: `{'gasto': 150, 'unidades': 1,
  'compartida': True}` → esperado **75 €** (la parte de uno), que es lo que la ficha ya da.

Regla que evita la recaída, para el prompt de `contraste.py` (y de `ciegos.py`): `compartida` divide
el importe del hogar, así que el esperado debe ser la parte de un contribuyente, nunca el total; y una
cifra de límite («límite único de 150 €») no es un importe deducible, no se convierte en `importe` de
un ejemplo. Con eso, además, desaparecen las dos entradas de 5.Dieciocho del «1 bis» de
`galicia-revision.md`.

### 7.2 Plantilla (imprescindible antes de tocar la ficha)

Mínimo, un constructor que diga lo que dice la ley, sin cifras que la ley no trae:

```lean
/-- El coste efectivamente satisfecho (el gasto acreditado), con tope opcional: la deducción que la
norma cuantifica como «el coste de …» sin fijar porcentaje ([Galicia 5.Dieciocho.1.b)]). -/
| coste (tope : Option Centimos)
```

con `| .coste t, s => limitarBase s.gasto t` en `Cuantia.bruta`. Se combina con
`baseMaximaPorUnidad`, que ya recorta el gasto antes (`FichaDeduccion.lean:346`), y entonces:

```lean
{ cuantia := .coste none
  baseMaximaPorUnidad := some (euros 150)
  seProrratea := true }
```

da `min(coste, 150 × nº certificados)` y después el reparto. Requiere el mismo `tipo` en
`modelo.py` (`de_json` y `bruta`, `:234-235` y `:127-140`) y una rama en `modelo.lean_ficha`
(`:283-296`). No introduce ninguna cifra nueva: G2 sigue contento.

Alternativa más barata, si se prefiere no tocar el vocabulario: eximir `porcentaje = 100` de G2 con
una regla documentada («un 100 % no es una cifra de la norma, es la identidad del porcentaje»). Es
menos fiel —la ley dice «el coste», no «el 100 % del coste»— y deja el modelo escrito con una cifra
que no está en el texto; la cito por completitud, no la recomiendo.

Segundo hueco, este sí optativo para la discrepancia pero necesario para formalizar la letra b):
`Situacion.titularidadPB : PuntosBasicos := 10000` y un `prorrateaPorTitularidad : Bool := false` en
`Ficha` que, cuando sea verdadero, divida el importe por esa titularidad en vez de por mitades. Hacer
un enum de `seProrratea` obliga a regenerar todas las fichas; un campo nuevo con valor por defecto no.

### 7.3 Ficha (después de 7.2)

En `pipeline/fichas/galicia/5.Dieciocho.json`, deducción
`obrasMejoraEficienciaEnergeticaCertificadoHonorarios`:

```json
"cuantia": { "tipo": "coste", "tope": null, "importe_base": null, "por_unidad": null,
             "base_maxima": null, "tope_individual": null, "tope_conjunta": null,
             "tope_por_unidad": null, "unidad": "<la que ya tiene>",
             "tope_cuota_porcentaje": null },
"base_maxima_por_unidad": 150,
"se_prorratea": true,
"reparto_ejercicios": 1
```

Y revisar los dos criterios, que hoy están condicionados por las mismas limitaciones:

- `limitePorCertificadoIndependiente` (`:164`) sigue siendo válido, pero su `cambios` deja de
  necesitar `fija`/`tope: 150`: la lectura alternativa («límite único por contribuyente y ejercicio»)
  es `base_maxima: 150` con `base_maxima_por_unidad: null`, y la adoptada es
  `base_maxima_por_unidad: 150` (tabla del §6, fila de dos certificados).
- `criterios_rechazados[0]` (`costeEfectivoConTopeUnico`) debe salir de rechazados y pasar a
  `criterios`, ya sin el `porcentaje: 100`: la duda es real (¿coste con techo o 150 € fijos?) y la
  plantilla nueva la expresa tal cual.
- La `duda` 0 de la ficha (`:146`, «no admite expresar que, si el coste es menor, la deducción se
  reduce») se puede borrar: con `.coste` sí se expresa.

Además, los `example` que `generar.py` compila para esta ficha deberían añadir un caso con coste por
debajo del límite (p. ej. `{ gasto := euros 90 } = euros 90`). Los actuales usan siempre gasto ≥ 150
(`Galicia.lean:1583-1589`), y por eso la suite compilada no detectó el defecto: lo detectaron los
test ciegos.

## 8. Lo que no he comprobado y queda abierto

- **No he editado nada** (§ alcance: solo este informe). Las propuestas del §7 están sin aplicar y sin
  compilar.
- **El hueco de titularidad no lo he medido**: no he buscado otras fichas de Galicia cuya norma
  prorratee por titularidad ni cuántas dependen de `compartida` como aproximación; si son varias, el
  arreglo del §7.2 segundo párrafo deja de ser optativo.
- **No he verificado el efecto sobre el resto de la plantilla** de añadir `Cuantia.coste`: cambia el
  `inductive`, y `Ficha` se usa en 42 fichas de Galicia y en el resto de comunidades. El cambio es
  aditivo (un constructor más, ninguna ficha existente lo usa), pero `test_diferencial.py` compara
  Lean con el espejo Python y habría que regenerar.
- **Métrica engañosa en el informe de revisión**: `galicia-revision.md:8` dice «Fichas: 42; caben en
  la plantilla: 42 (100 %)». Para esta ficha la afirmación es falsa: cabe *una* versión de ella, no la
  que dice la ley. No he comprobado si el 100 % esconde más casos del mismo tipo.
- **No he ejecutado el pipeline** (`ejecutar.sh`) ni he llamado a ningún modelo: todo el diagnóstico
  sale de los artefactos ya generados, del texto legal y de las simulaciones del §6.

## 9. Comprobaciones ejecutadas

- `python3 -m unittest` sobre `scripts/tests/test_pipeline.py`: 10 tests, OK.
- `lake build LeyEspanola.Territorial.Fichas.Galicia LeyEspanola.Territorial.DeduccionesIRPFGalicia`
  con caché de otro worktree: 21 trabajos, compilación correcta (no hay cambios de código en esta
  rama; compila el estado actual).
- Simulaciones del §6 y §5 con `pipeline/modelo.py` + `pipeline/ciegos.situacion`, sobre copias en
  memoria de la ficha (sin escribir en el repositorio).

## Fuentes

- Ley: Decreto Legislativo 1/2011, de 28 de julio, texto refundido de las disposiciones legales de la
  Comunidad Autónoma de Galicia en materia de tributos cedidos por el Estado, art. 5.Dieciocho.1.a) y
  b) — `fuentes/es/BOE-A-2011-18161.md:531` y `:533`.
- Guía: AEAT, Manual práctico de Renta 2025, deducciones autonómicas de Galicia, «Por obras de mejora
  de la eficiencia energética en edificios de viviendas» — `fuentes/contraste/aeat-irpf-2025-galicia.md:702`
  y `:704` (descarga 2026-12-10).
- Precedente del 100 % literal en la ley: Illes Balears, art. 4 — `fuentes/es/BOE-A-2014-6925.md:309`.
- Versión a mano oficial: `LeyEspanola/Territorial/DeduccionesIRPFGalicia.lean:729-762` y `:1118-1136`.
- Plantilla: `LeyEspanola/Territorial/FichaDeduccion.lean:273-283`, `:300-320`, `:346`, `:369-372`,
  `:560`.
- Validador: `pipeline/validar.py:65-82`, `:106-113`, `:427-438`. Criterios: `pipeline/criterios.py:105-115`.
- Artefactos del piloto: `pipeline/fichas/galicia/5.Dieciocho.json`, `pipeline/informes/galicia-ciclo.json`
  (rondas 0-2), `pipeline/informes/galicia-revision.md:27`, `:28`, `:57`,
  `LeyEspanola/Territorial/Fichas/Galicia.lean:1574-1592`.
