# Illes Balears · ITPAJD · tope de valor de las familias numerosas y monoparentales

Investigación del átomo **D1**. No toca el Lean: el arreglo lo aplica **D2** con el código de §6.

Fecha: 10 de diciembre de 2026. Fuentes primarias descargadas del BOIB y del BOE el mismo día (§8).

## 1. La duda y la respuesta

La duda era si el tope de valor que fija la **Orden 5/2026** de la consejería de Economía, Hacienda e
Innovación queda **por debajo** del mínimo que garantiza la **disposición adicional quinta** del texto
refundido balear en la redacción de la **Ley 4/2026**, 331.859,70 €, y qué importe debe usar el modelo.

La respuesta, con las tres normas delante:

1. **Sí queda por debajo** en dos islas: la Orden 5/2026 fijó **307.089 € en Mallorca** y **270.151,20 €
   en Menorca**, los dos inferiores a 331.859,70 €. En Eivissa y Formentera fijó 378.212 €, por encima.
2. El suelo de la ley **no es una recomendación**: «los importes que se establezcan en la orden … no
   podrán ser inferiores» a 331.859,70 €. Desde el 14 de junio de 2026 el importe de la orden es, por
   mandato legal, 331.859,70 € en Mallorca y Menorca, la escriba o no la orden.
3. La **Orden 13/2026** hizo lo que la ley ya le imponía —llevar esas dos islas al suelo— y de paso
   corrigió el redondeo de Eivissa y Formentera a 378.211,68 €. Su preámbulo lo dice expresamente: el
   valor «debe aplicarse en las islas de Mallorca y de Menorca ya desde la entrada en vigor de la
   modificación legal … sin necesidad de esperar a la aprobación de esta Orden».
4. Para el tipo reducido de las familias numerosas y monoparentales el importe relevante **no es** el
   de la orden, sino **su 115 por 100**: 331.859,70 × 1,15 = 381.638,655 €, que en céntimos enteros es
   **381.638,65 €** (381.638,66 € ya supera el 115 por 100).
5. La cifra que hoy usa el módulo, `topeBalearDeLasFamilias := eurosC 381638 65`, es por tanto
   **correcta**, pero lo es **por la Orden 13/2026 y por el suelo legal**, no por la Orden 5/2026, como
   dice su docstring. Además hay **un defecto colateral** en el mismo artículo y en el mismo registro: el
   modelo deja los tipos del 4 y del 2 por 100 del art. 10.c) y d).1.ª y 2.ª —y los del 1 y el 0,5 por
   100 del art. 17— anclados en 270.151,20 € y sin escalón del 8 por 100, cuando la disposición
   adicional quinta 1 y 2 manda lo contrario (§5).

## 2. Las tres normas

### 2.1 Decreto Legislativo 1/2014 (BOE-A-2014-6925), disposición adicional quinta

Redacción vigente, dada por la **disposición final 67.9 de la Ley 4/2026** (`fuentes/es/BOE-A-2014-6925.md`,
§ DA 5.ª, líneas 2324-2340):

> «1. Mediante una orden del consejero competente en materia de hacienda se podrá incrementar la cuantía
> de 270.151,20 euros a que se refieren los artículos 10, 14 quater, 17, 19 quater, 23, 48 y 50 de este
> texto refundido, hasta un máximo del 40 % de esta cuantía, aplicable a las viviendas ubicadas en
> determinadas islas, zonas geográficas o municipios en los que los precios de mercado de las viviendas,
> respecto de los precios medios del conjunto de las Illes Balears, sean significativamente más elevados
> que la citada cuantía.
> No obstante, **los importes que se establezcan en la orden** a que se refiere el párrafo anterior **no
> podrán ser inferiores** al valor de una vivienda de precio limitado de 90 metros cuadrados útiles tipo 2
> en un municipio A y calificación energética A, a 1 de enero de 2026, **que queda fijado en 331.859,70
> euros**.»

Y el apartado 2, que es el que decide la forma del tipo:

> «2. En todo caso, se tendrán en cuenta las siguientes normas:
> a) El tipo de gravamen del 4 % o del 2 % a que se refieren las letras c) y d) del artículo 10 de este
> texto refundido **se aplicará a los primeros 270.151,20 euros y el resto de la base imponible se grabará
> a un tipo del 8 %**.
> …
> c) El tipo de gravamen del 1 % o del 0,5 % a que se refiere el artículo 17 de este texto refundido se
> aplicará a los primeros 270.151,20 euros y el resto de la base imponible se gravará al tipo general que
> establece el artículo 15 de este texto refundido.»

El **art. 10.d).3.ª** (redacción de la disposición final 67.4 de la Ley 4/2026) es la letra que gobierna
las familias:

> «3.º … siempre que el valor real o declarado –si este es superior– de la vivienda no sea superior al
> resultado de **incrementar en un 15 % el importe que en el ámbito territorial de que se trate en cada
> caso establezca la orden** a que se refiere la disposición adicional quinta … En este caso, el tipo de
> gravamen será del 2 % para los primeros 270.151,20 euros y del 8 % para el exceso. No obstante, en el
> caso de familias monoparentales de categoría general, el valor … no podrá superar los 270.151,20
> euros …»

El **art. 17.2.c)** (redacción de la disposición final 67.6) repite la estructura para la cuota gradual:
0,5 por 100 hasta 270.151,20 €, 1,5 por 100 en el exceso, y el mismo 115 por 100 del importe de la orden.

### 2.2 Orden 5/2026, de 16 de marzo (BOIB núm. 34, de 17 de marzo de 2026)

Sección I, pág. 14374. Art. 3, tabla «Importe incrementado por isla» (texto literal):

| Isla | Precio medio por m² | Valor vivienda de 90 m² | % sobre 270.151,20 € | Incremento aplicable | **Valor máximo por vivienda** |
|---|---|---|---|---|---|
| Mallorca | 3.412,10 € | 307.089 € | 14 % | 14 % | **307.089 €** |
| Menorca | 2.586,40 € | 232.776 € | -14 % | 0 % | **270.151,20 €** |
| Ibiza | 5.101,50 € | 459.135 € | 70 % | 40 % | **378.212 €** |
| Formentera | 6.605,50 € | 594.495 € | 120 % | 40 % | **378.212 €** |

> «Disposición final única. Entrada en vigor. Esta Orden entrará en vigor, una vez publicada en el
> Boletín Oficial de las Illes Balears, **el día 1 de marzo de 2026**.»

Es decir: publicada el 17 de marzo, **con efectos retroactivos desde el 1 de marzo de 2026**.

### 2.3 Orden 13/2026, de 22 de junio (BOIB núm. 80, de 25 de junio de 2026)

Sección I, págs. 34715-34716. Artículo único:

> «Artículo 2 … **3. Asimismo, en las islas en cuyo ámbito territorial el resultado de aplicar el
> apartado 1 de este artículo sea inferior a 331.859,70 euros, se aplicará este importe.**
> 4. Los importes máximos que resulten de lo establecido en los apartados anteriores se aplicarán en el
> ámbito de los artículos a los que se refiere el apartado 1 de la disposición adicional quinta …»

Y la tabla del art. 3, con la columna «Valor máximo por vivienda» ya corregida:

| Isla | Precio medio por m² | Valor vivienda de 90 m² | % sobre 270.151,20 € | Incremento aplicable | **Valor máximo por vivienda** |
|---|---|---|---|---|---|
| Mallorca | 3.412,10 € | 307.089,00 € | 14 % | 14 % | **331.859,70 €** |
| Menorca | 2.586,40 € | 232.776,00 € | -14 % | 0 % | **331.859,70 €** |
| Ibiza | 5.101,50 € | 459.135,00 € | 70 % | 40 % | **378.211,68 €** |
| Formentera | 6.605,50 € | 594.495,00 € | 120 % | 40 % | **378.211,68 €** |

> «Disposición final única. Entrada en vigor. Esta Orden entra en vigor, una vez publicada en el Boletín
> Oficial de las Illes Balears, **el día 14 de junio de 2026**.»

Del preámbulo, que es la mejor prueba del criterio de jerarquía que se pide comprobar:

> «… para las islas de Mallorca y de Menorca, los importes resultantes de acuerdo con los criterios que
> se establecen en la Orden citada son inferiores a los 331.859,70 euros, lo que implica que, por
> seguridad jurídica, sea conveniente modificarla. Todo ello sin perjuicio … de que **el valor de
> 331.859,70 euros debe aplicarse en las islas de Mallorca y de Menorca ya desde la entrada en vigor de
> la modificación legal** de la disposición adicional quinta antes mencionada, **sin necesidad de esperar
> a la aprobación de esta Orden**.»

> «… se ha detectado un error en los valores del artículo 3 de la Orden 5/2026 correspondientes a Ibiza y
> Formentera, toda vez que el incremento máximo habilitado por la Ley es del 40 %, es decir, 378.211,68
> euros, **sin posibilidad de ningún redondeo al alza (378.212 euros)** … ni siquiera por treinta y dos
> céntimos …»

### 2.4 Ley 4/2026, de 11 de junio (BOE-A-2026-15579)

«Ley de medidas urgentes para acelerar proyectos estratégicos que contribuyan a la transformación
económica de las Illes Balears». BOIB núm. 74, de 13 de junio de 2026; BOE núm. 173, de 17 de julio de
2026 (con corrección de errores en el BOIB núm. 91, de 21 de julio de 2026). Su disposición final
septuagésimo segunda fija la entrada en vigor «el día siguiente al de su publicación en el Butlletí
Oficial de les Illes Balears»: **14 de junio de 2026**. Las disposiciones finales 67.4, 67.6 y 67.9 son
las que tocan el art. 10.d).3.ª, el art. 17 y la disposición adicional quinta.

## 3. Cronología de los importes

| Periodo | Mallorca | Menorca | Eivissa | Formentera | Norma que lo fija |
|---|---|---|---|---|---|
| 1-3-2026 a 13-6-2026 | 307.089 € | 270.151,20 € | 378.212 € | 378.212 € | Orden 5/2026 (BOIB 34) |
| desde 14-6-2026 | **331.859,70 €** | **331.859,70 €** | 378.211,68 € | 378.211,68 € | Ley 4/2026, DA 5.ª (suelo) + Orden 13/2026 (BOIB 80) |

Entre el 14 y el 25 de junio de 2026 el importe de Mallorca y Menorca ya era 331.859,70 € por ministerio
de la ley, aunque la orden todavía dijera otra cosa; la Orden 13/2026 solo puso el papel de acuerdo con
la ley y lo hizo con efectos desde el 14 de junio, el mismo día de la ley, no desde su publicación.

**No he encontrado ninguna otra orden posterior** que sustituya a la 13/2026. El modelo se queda, por
tanto, con la foto vigente: Mallorca y Menorca a 331.859,70 €, Eivissa y Formentera a 378.211,68 €.

## 4. El cálculo que importa

- Importe de la orden en Mallorca y Menorca: **331.859,70 €** (= 33.185.970 céntimos).
- Tope de las familias numerosas y monoparentales, art. 10.d).3.ª y art. 17.2.c):
  331.859,70 × 1,15 = **381.638,655 €**, que en céntimos enteros es **381.638,65 €**: es el mayor valor
  que no supera el 115 por 100. 381.638,66 € ya lo supera.
- En Eivissa y Formentera: 378.211,68 × 1,15 = **434.943,432 €** → 434.943,43 €. El modelo no lo
  parametriza (usa el importe más bajo, el de Mallorca y Menorca), pero el docstring debe seguir
  diciéndolo.

## 5. Qué dice hoy el módulo y qué hay que cambiar

`LeyEspanola/Territorial/ITPAJDAutonomicoResto.lean`:

1. **`topeBalearDeLasFamilias` (l. 413) = `eurosC 381638 65`: la cifra es correcta.** El docstring
   (l. 399-412) la justifica como «el 115 por 100 del importe que la orden fija …, tomado aquí sobre el
   mínimo de 331.859,70 € que la Ley 4/2026 garantiza en Mallorca y Menorca», y atribuye la orden a la
   Orden 5/2026 «modificada por la Orden 13/2026» sin BOIB ni fechas. Falta lo esencial: que la Orden
   5/2026 fijó **307.089 €** y **270.151,20 €**, que esos importes **no pueden prevalecer** frente al
   suelo legal y que es la **Orden 13/2026** la que escribe 331.859,70 € en su tabla.
2. **Defecto colateral en las letras c) y d).1.ª y 2.ª (l. 454-466 y 468-482):** las entradas
   `.viviendaHabitual`, `.joven` y `.discapacidad` llevan `valorMaximoDelInmueble := some (eurosC 270151
   20)` y un tipo **único** (`.fijo 400` y `.fijo 200`). Pero la DA 5.ª.1 permite a la orden incrementar
   «la cuantía de 270.151,20 euros a que se refieren los artículos 10 … y 17» —el artículo entero, no
   solo la letra d).3.ª— y la DA 5.ª.2.a) ordena que, en todo caso, el 4 y el 2 por 100 graven solo los
   primeros 270.151,20 € y el 8 por 100 el resto. Con el importe de la orden en 331.859,70 €, esas tres
   entradas —y las tres equivalentes del art. 17— están mal: el tope es 331.859,70 € y el tipo es un
   escalón, no un tipo único sobre la base entera. Un menor de 36 años que compra por 300.000 € en
   Mallorca tributa **7.790,92 €**, no los 24.000 € de la tarifa general que hoy devuelve el módulo.
3. El bullet de «Simplificaciones» del docstring de cabecera (l. 56-75) y la «Interpretación» del
   registro (l. 438-447) repiten las dos afirmaciones que hay que corregir.

## 6. Cambio propuesto (para D2)

Todo dentro de `LeyEspanola/Territorial/ITPAJDAutonomicoResto.lean`. Compila y verifica los casos de §6.3
con `decide` (sin `native_decide`, que `scripts/comprobar.sh` prohíbe).

El código de §6.2 y los catorce casos de §6.3 y §6.5 se han compilado **fuera del árbol** —una copia
del registro con estos valores, sin tocar el módulo— con `lake env lean` sobre
`LeyEspanola.Territorial.ITPAJDAutonomicoResto` ya compilado: los catorce `decide` cierran y el fichero
sale sin errores ni avisos. Lo único que no se ha podido comprobar es el árbol entero (`lake build
LeyEspanola`), que D2 tiene que pasar antes de commitear.

### 6.1 Piezas nuevas

```lean
/-- Importe que la orden de la disposición adicional quinta fija para el inmueble en Mallorca y Menorca:
331.859,70 €. La Ley 4/2026 lo escribe como **suelo** —los importes de la orden «no podrán ser
inferiores al valor de una vivienda de precio limitado de 90 metros cuadrados útiles tipo 2 en un
municipio A y calificación energética A, a 1 de enero de 2026»— y la Orden 13/2026 lo escribe además
como el importe de la tabla de su art. 3 para las dos islas, porque los de la Orden 5/2026 —307.089 €
en Mallorca y 270.151,20 € en Menorca— quedaban por debajo y no pueden prevalecer frente a la ley
(jerarquía normativa). En Eivissa y Formentera la orden fija 378.211,68 €, el 140 por 100 exacto de
270.151,20 € que la Orden 13/2026 corrige del redondeo anterior; el modelo parametriza el importe de
Mallorca y Menorca, que es el más bajo de los dos, y por eso no lo necesita.
Fuente: Decreto Legislativo 1/2014 (BOE-A-2014-6925), disposición adicional quinta 1, párrafo segundo,
en la redacción de la disposición final 67.9 de la Ley 4/2026, de 11 de junio (BOE-A-2026-15579, en
vigor desde el 14 de junio de 2026); Orden 5/2026, de 16 de marzo (BOIB núm. 34, de 17 de marzo de 2026,
con efectos desde el 1 de marzo de 2026), art. 3, y Orden 13/2026, de 22 de junio (BOIB núm. 80, de 25
de junio de 2026, con efectos desde el 14 de junio de 2026), art. único. -/
def importeDeLaOrdenBalear : Centimos := eurosC 331859 70
```

El docstring de `topeBalearDeLasFamilias` se reescribe así (el valor no cambia):

```lean
/-- Tope de valor del tipo reducido de las familias numerosas y monoparentales de Illes Balears: el 115
por 100 del importe que la orden de la disposición adicional quinta fija para el inmueble —así lo
enuncian el art. 10.d).3.ª y el art. 17.2.c)—, que en Mallorca y Menorca es `importeDeLaOrdenBalear`,
331.859,70 €, de modo que el tope es 381.638,655 € y el modelo lo recorta al céntimo entero: 381.638,65 €
lo cumple y 381.638,66 € ya no, porque supera el 115 por 100. Es un parámetro y no una constante del
texto porque la orden lo fija por islas y lo revisa cada año: en Eivissa y Formentera el mismo cálculo
sobre los 378.211,68 € de la orden da 434.943,43 €. La familia monoparental de categoría general tiene,
en cambio, un límite fijo de 270.151,20 € que el registro no puede separar del de la ordinaria.
Caso: una familia numerosa que compra su vivienda habitual por 280.000 € en Mallorca cumple el tope y
tributa 6.190,92 € —el 2 por 100 de 270.151,20 más el 8 por 100 de 9.848,80—; la misma compra por
400.000 € no lo cumple y tributa la tarifa del art. 10.a), 32.000 €.
Fuente: Decreto Legislativo 1/2014 de Illes Balears (BOE-A-2014-6925), art. 10.d).3.ª, art. 17.2.c) y
disposición adicional quinta 1, párrafo segundo, en la redacción de la disposición final 67.9 de la Ley
4/2026, de 11 de junio (BOE-A-2026-15579, en vigor desde el 14 de junio de 2026); Orden 5/2026, de 16 de
marzo (BOIB núm. 34, de 17 de marzo de 2026, con efectos desde el 1 de marzo de 2026), y Orden 13/2026,
de 22 de junio (BOIB núm. 80, de 25 de junio de 2026, con efectos desde el 14 de junio de 2026). -/
def topeBalearDeLasFamilias : Centimos := eurosC 381638 65
```

### 6.2 Las dos listas del registro `illesBalears`

```lean
  tiposReducidosViviendaHabitual :=
    [{ colectivo := .joven, tipo := escalaHastaYGeneral (eurosC 270151 20) 200 800,
       valorMaximoDelInmueble := some importeDeLaOrdenBalear, edadMaximaDelAdquirente := some 35 },
     { colectivo := .discapacidad, tipo := escalaHastaYGeneral (eurosC 270151 20) 200 800,
       valorMaximoDelInmueble := some importeDeLaOrdenBalear },
     { colectivo := .familiaNumerosa,
       tipo := escalaHastaYGeneral (eurosC 270151 20) 200 800,
       valorMaximoDelInmueble := some topeBalearDeLasFamilias },
     { colectivo := .familiaMonoparental,
       tipo := escalaHastaYGeneral (eurosC 270151 20) 200 800,
       valorMaximoDelInmueble := some topeBalearDeLasFamilias },
     { colectivo := .viviendaHabitual, tipo := escalaHastaYGeneral (eurosC 270151 20) 400 800,
       valorMaximoDelInmueble := some importeDeLaOrdenBalear }]
  tipoGeneralAJD := 150
  tiposReducidosAJD :=
    [{ colectivo := .joven, tipo := escalaHastaYGeneral (eurosC 270151 20) 50 150,
       valorMaximoDelInmueble := some importeDeLaOrdenBalear, edadMaximaDelAdquirente := some 35 },
     { colectivo := .discapacidad, tipo := escalaHastaYGeneral (eurosC 270151 20) 50 150,
       valorMaximoDelInmueble := some importeDeLaOrdenBalear },
     { colectivo := .familiaNumerosa, tipo := escalaHastaYGeneral (eurosC 270151 20) 50 150,
       valorMaximoDelInmueble := some topeBalearDeLasFamilias },
     { colectivo := .familiaMonoparental, tipo := escalaHastaYGeneral (eurosC 270151 20) 50 150,
       valorMaximoDelInmueble := some topeBalearDeLasFamilias },
     { colectivo := .viviendaHabitual, tipo := escalaHastaYGeneral (eurosC 270151 20) 100 150,
       valorMaximoDelInmueble := some importeDeLaOrdenBalear }]
```

### 6.3 Casos de prueba en el umbral (`by decide`)

```lean
-- El umbral de la letra c) del art. 10: 331.859,70 € dentro, 331.859,71 € fuera.
example : (parametrosDeResto .illesBalears).cuotaTPO
    { base := eurosC 331859 70, viviendaHabitual := true, colectivo := some .viviendaHabitual } =
      eurosC 15742 72 := by decide
example : (parametrosDeResto .illesBalears).cuotaTPO
    { base := eurosC 331859 71, viviendaHabitual := true, colectivo := some .viviendaHabitual } =
      eurosC 26548 77 := by decide
-- El umbral de la letra d).3.ª, con el 115 por 100: 381.638,65 € dentro, 381.638,66 € fuera.
example : (parametrosDeResto .illesBalears).cuotaTPO
    { base := eurosC 381638 65, viviendaHabitual := true, colectivo := some .familiaNumerosa } =
      eurosC 14322 1 := by decide
example : (parametrosDeResto .illesBalears).cuotaTPO
    { base := eurosC 381638 66, viviendaHabitual := true, colectivo := some .familiaNumerosa } =
      eurosC 30531 9 := by decide
-- El mismo umbral en la cuota gradual del art. 17.
example : (parametrosDeResto .illesBalears).cuotaAJD
    { base := eurosC 331859 70, viviendaHabitual := true, colectivo := some .viviendaHabitual } =
      eurosC 3627 13 := by decide
example : (parametrosDeResto .illesBalears).cuotaAJD
    { base := eurosC 331859 71, viviendaHabitual := true, colectivo := some .viviendaHabitual } =
      eurosC 4977 89 := by decide
```

### 6.4 Cómo se obtiene cada cifra

`aplicarPuntosBasicos x pb = x * pb / 10000` trunca a céntimos.

| Caso | Aritmética | Cuota |
|---|---|---|
| Vivienda habitual, base 331.859,70 € | 4 % de 270.151,20 = 10.806,04 + 8 % de 61.708,50 = 4.936,68 | **15.742,72 €** |
| Vivienda habitual, base 331.859,71 € | supera el tope: tarifa del art. 10.a), 8 % (tramo hasta 400.000) | **26.548,77 €** |
| Familias, base 381.638,65 € | 2 % de 270.151,20 = 5.403,02 + 8 % de 111.487,45 = 8.918,99 | **14.322,01 €** |
| Familias, base 381.638,66 € | supera el tope: tarifa del art. 10.a), 8 % | **30.531,09 €** |
| Jóvenes, base 300.000 € | 2 % de 270.151,20 = 5.403,02 + 8 % de 29.848,80 = 2.387,90 | **7.790,92 €** |
| AJD vivienda habitual, base 331.859,70 € | 1 % de 270.151,20 = 2.701,51 + 1,5 % de 61.708,50 = 925,62 | **3.627,13 €** |
| AJD vivienda habitual, base 331.859,71 € | supera el tope: 1,5 % del art. 15 | **4.977,89 €** |

El salto del umbral es grande y real: la norma no da un tipo intermedio entre el último céntimo que
cabe y el primero que no; devuelve la operación a la tarifa general.

### 6.5 Casos existentes que hay que retocar

| Caso actual | Hoy | Con la propuesta | Acción |
|---|---|---|---|
| joven, 300.000 € (l. 907-909) | 24.000 € | **7.790,92 €** | cambiar el valor y el comentario: la letra d).1.ª ya no vuelve a la tarifa por pasar de 270.151,20 €, sino por pasar de 331.859,70 € |
| resto de casos baleares (200.000 €, 280.000 €, 400.000 €, AJD 200.000 € y 300.000 €) | 8.000 / 4.000 / 6.190,92 / 32.000 / 2.000 / 1.000 / 1.798,48 € | idénticos | no tocar |

### 6.6 Docstrings que hay que alinear

- Bullet de «Simplificaciones» (l. 56-75): sustituir «exigen que el valor no pase de 270.151,20 €, que es
  la cifra que la propia norma escribe» por la habilitación de la DA 5.ª con su suelo, añadir los
  importes de la Orden 5/2026 y su derrota frente a la ley, y cambiar «remite al tope fijo de la letra c)»
  por «se remite al tope de valor máximo de la letra c), 331.859,70 €».
- «Interpretación» del registro (l. 438-447): el 2 por 100 ya no grava la base entera; el escalón de la
  DA 5.ª.2.a) es el de las cuatro entradas y lo que cambia por letra es el techo.
- Docstring de `escalaHastaYGeneral` (l. 232-238) y bullet «Formalizado» (l. 24-27): la escala de dos
  tramos ya no es solo la de Cantabria y las familias baleares, sino también la de la vivienda habitual y
  los colectivos del art. 10.c) y d).1.ª y 2.ª.

## 7. Avisos para D2

- **`landing/` se desincroniza**: `scripts/landing.py` cuenta los `example` de cada módulo en
  `landing/estado.json` («casos»), así que añadir casos deja `python3 scripts/landing.py --check` en
  rojo hasta regenerar `landing/` con `python3 scripts/landing.py`. Es un fichero generado y queda fuera
  del alcance de este átomo.
- **`native_decide` está prohibido** por `scripts/comprobar.sh` (grep de atajos): usar `by decide`.
- **El literal de estructura va en la línea siguiente** a `.cuotaTPO` / `.cuotaAJD`, como en todo el
  fichero: escrito en la misma línea (`... .cuotaTPO { base := …`), Lean lo lee como bloque de
  argumentos y da `unexpected identifier; expected '}'`.
- **No hay que parametrizar Eivissa y Formentera**: el modelo usa el importe más bajo, pero la decisión
  debe quedar escrita en el docstring, que hoy ya lo hace.
- **La monoparental de categoría general** sigue sin poder separarse (`Colectivo` no la distingue): el
  modelo le aplica el tope de 381.638,65 €, que es el más favorable de los dos. Ya está declarado como
  simplificación; no cambia con este arreglo.
- **El medio céntimo del 115 por 100** no es un redondeo del modelo: 381.638,66 € supera el 115 por 100
  del importe de la orden, de modo que el mayor valor admitido en céntimos es 381.638,65 €.

## 8. Fuentes y límites

Consultadas el 10 de diciembre de 2026:

- **Orden 5/2026** (BOIB núm. 34, de 17-3-2026, Sec. I, pág. 14374): PDF oficial
  <https://www.caib.es/eboibfront/pdf/es/2026/34/1215137>.
- **Orden 13/2026** (BOIB núm. 80, de 25-6-2026, Sec. I, págs. 34715-34716): texto oficial
  <https://www.caib.es/eboibfront/es/2026/12293/717053/orden-13-2026-del-consejero-de-economia-hacienda-e>.
- **Ley 4/2026, de 11 de junio** (BOE-A-2026-15579): <https://www.boe.es/buscar/act.php?id=BOE-A-2026-15579>
  (BOIB núm. 74, de 13-6-2026; BOE núm. 173, de 17-7-2026; corrección de errores en el BOIB núm. 91, de
  21-7-2026).
- **Texto refundido consolidado** (BOE-A-2014-6925): `fuentes/es/BOE-A-2014-6925.md`, arts. 10, 15, 17 y
  disposición adicional quinta, con las notas de las disposiciones finales 67.4, 67.6 y 67.9 de la Ley
  4/2026.

Lo que este informe **no** afirma: que no exista una orden posterior a la 13/2026 —no la he encontrado en
el BOIB ni en el buscador del Govern—; y las fechas de vigencia de la Ley 4/2026 se apoyan en su
disposición final septuagésimo segunda y en la publicación del BOIB núm. 74, no en una consulta del
diario autonómico página a página.
