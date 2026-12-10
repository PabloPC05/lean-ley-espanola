# Galicia: el módulo generado frente a la versión hecha a mano

Harness: `pipeline/comparar_manual.py`. Evalúa en Lean las MISMAS entradas de contribuyente en
`LeyEspanola/Territorial/Fichas/Galicia.lean` (el módulo que escribe el pipeline) y en
`LeyEspanola/Territorial/DeduccionesIRPFGalicia.lean` (la versión hecha a mano, que es la
oficial), deducción por deducción. **Aquí no se corrige nada**: las divergencias son la entrada
de la ola 2.

## Resumen

- Deducciones comparadas: 17 de las 17 del mapa de equivalencias.
- Entradas de contribuyente: 1048: las que compila el módulo generado más los bordes
  de cada cifra de su ficha (−1 céntimo, cifra, +1 céntimo; edad, hijos, habitantes y grados en
  sus bordes), cada una con y sin reparto y con y sin tributación conjunta. Se descartan las que
  caen fuera del ámbito de la ficha —la base en el otro tramo, sin título de familia numerosa—,
  porque ahí el módulo generado no reconoce el derecho y las dos formalizaciones estarían
  hablando de supuestos distintos; el céntimo que queda fuera de un tramo es el primero del
  tramo vecino, que sí se compara. Se fija `unidades` en 1 y como mucho dos cotitulares, que es
  lo que modela la versión a mano.
- Entradas descartadas antes de comparar: fuera del reparto que modela la versión a mano: 150, fuera del ámbito de la ficha: 302, sin hijos del colectivo: 48.
- Deducciones idénticas en todas sus entradas: **13**.
- Deducciones con alguna divergencia: **4** de 17; entradas divergentes: **56** de 1048.

| Deducción | Entradas | Divergencias | Nota del adaptador |
| --- | --- | --- | --- |
| 5.Dos · nacimiento o adopción, período del nacimiento, renta > 22.000 € | 84 | 0 | la versión a mano recibe el orden del hijo y la banda de renta como datos del caso |
| 5.Dos · nacimiento o adopción, período del nacimiento, renta > 22.000 €, parto múltiple | 72 | 0 |  |
| 5.Dos · nacimiento o adopción, período del nacimiento, renta ≤ 22.000 €, primer hijo | 76 | 0 | la ficha se evalúa con su `Criterio` por defecto (el orden cuenta solo los hijos del contribuyente) |
| 5.Dos · nacimiento o adopción, período del nacimiento, renta ≤ 22.000 €, segundo hijo | 76 | 0 |  |
| 5.Dos · nacimiento o adopción, período del nacimiento, renta ≤ 22.000 €, tercer hijo o siguientes | 76 | 0 |  |
| 5.Dos · dos ejercicios siguientes, renta entre 22.000,01 € y 31.000 € | 64 | 0 | la ficha se evalúa con sus `Criterios` por defecto (tope de 31.000 € y duplicación por discapacidad en el período posterior) |
| 5.Dos · dos ejercicios siguientes, renta ≤ 22.000 €, primer hijo | 52 | 0 |  |
| 5.Dos · dos ejercicios siguientes, renta ≤ 22.000 €, segundo hijo | 52 | 0 |  |
| 5.Dos · dos ejercicios siguientes, renta ≤ 22.000 €, tercer hijo o siguientes | 52 | 0 |  |
| 5.Tres.1 · dos descendientes con derecho al mínimo por descendientes | 32 | 16 | la ficha prorratea entre titulares; la función a mano solo devuelve el importe íntegro |
| 5.Tres.2 · familia numerosa (las tres variantes excluyentes, la más favorable) | 96 | 12 | en la ficha `unidades` es el multiplicador de la cuantía y aquí se fija en 1; el «resto de los casos» del módulo generado no multiplica por el número de hijos |
| 5.Cinco · cuidado de hijos menores (tope de 400 € y tope de 600 €, la más favorable) | 94 | 0 | en la versión a mano `hijos` son los hijos de tres años o menos, que son al menos uno si hay gasto de escuela infantil |
| 5.Siete · alquiler de vivienda habitual (10 %/300 € y 20 %/600 €, la más favorable) | 144 | 0 |  |
| 5.Ocho · nuevas tecnologías en los hogares | 9 | 0 |  |
| 5.Doce.1 · donativos con finalidad en I+D+i | 17 | 0 |  |
| 5.Dieciocho · obras de mejora de la eficiencia energética | 32 | 14 | la ficha genera la variante con prorrateo por defecto (`seProrratea`), que divide entre titulares; la función a mano recibe la inversión íntegra del contribuyente |
| 5.Dieciocho.1.b · honorarios del certificado y tasas de inscripción | 20 | 14 | la ficha modela la cuantía como importe fijo de 150 € por unidad; la función a mano topa el coste real de los honorarios a 150 € |

## Divergencias

### 5.Tres.1 · dos descendientes con derecho al mínimo por descendientes

Pares observados: generado 125,00 € / a mano 250,00 € (12 entradas); generado 250,00 € / a mano 500,00 € (4 entradas).

- **gasto 1.000,00 € · base 20.000,00 € · hijos 2 · cuota 5.000,00 € · compartida**: a mano 250,00 € · generado 125,00 € (diferencia −125,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 2 · habitantes 1.000.000 · cuota 5.000,00 € · compartida**: a mano 250,00 € · generado 125,00 € (diferencia −125,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 2 · habitantes 1.000.000 · cuota 5.000,00 € · compartida · conjunta**: a mano 250,00 € · generado 125,00 € (diferencia −125,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 3 · habitantes 1.000.000 · cuota 5.000,00 € · compartida**: a mano 250,00 € · generado 125,00 € (diferencia −125,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 3 · habitantes 1.000.000 · cuota 5.000,00 € · compartida · conjunta**: a mano 250,00 € · generado 125,00 € (diferencia −125,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 4 · habitantes 1.000.000 · cuota 5.000,00 € · compartida**: a mano 250,00 € · generado 125,00 € (diferencia −125,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 4 · habitantes 1.000.000 · cuota 5.000,00 € · compartida · conjunta**: a mano 250,00 € · generado 125,00 € (diferencia −125,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 2 · cuota 5.000,00 € · compartida · conjunta**: a mano 250,00 € · generado 125,00 € (diferencia −125,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 2 · discapacidad 65 · cuota 5.000,00 € · compartida**: a mano 500,00 € · generado 250,00 € (diferencia −250,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 2 · discapacidad 65 · cuota 5.000,00 € · compartida · conjunta**: a mano 500,00 € · generado 250,00 € (diferencia −250,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 2 · discapacidad 64 · cuota 5.000,00 € · compartida**: a mano 250,00 € · generado 125,00 € (diferencia −125,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 2 · discapacidad 64 · cuota 5.000,00 € · compartida · conjunta**: a mano 250,00 € · generado 125,00 € (diferencia −125,00 €).
- **gasto 0,00 € · base 0,00 € · hijos 2 · compartida**: a mano 250,00 € · generado 125,00 € (diferencia −125,00 €).
- **gasto 0,00 € · base 0,00 € · hijos 2 · compartida · conjunta**: a mano 250,00 € · generado 125,00 € (diferencia −125,00 €).
- **gasto 0,00 € · base 0,00 € · hijos 2 · discapacidad 65 · compartida**: a mano 500,00 € · generado 250,00 € (diferencia −250,00 €).
- **gasto 0,00 € · base 0,00 € · hijos 2 · discapacidad 65 · compartida · conjunta**: a mano 500,00 € · generado 250,00 € (diferencia −250,00 €).

### 5.Tres.2 · familia numerosa (las tres variantes excluyentes, la más favorable)

Pares observados: generado 250,00 € / a mano 1.000,00 € (4 entradas); generado 125,00 € / a mano 500,00 € (4 entradas); generado 250,00 € / a mano 1.250,00 € (2 entradas); generado 125,00 € / a mano 625,00 € (2 entradas).

- **gasto 1.000,00 € · base 20.000,00 € · hijos 3 · habitantes 1.000.000 · cuota 5.000,00 € · familia numerosa**: a mano 1.000,00 € · generado 250,00 € (diferencia −750,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 4 · habitantes 1.000.000 · cuota 5.000,00 € · familia numerosa**: a mano 1.250,00 € · generado 250,00 € (diferencia −1.000,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 3 · cuota 5.000,00 € · familia numerosa**: a mano 1.000,00 € · generado 250,00 € (diferencia −750,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 3 · habitantes 1.000.000 · cuota 5.000,00 € · compartida · familia numerosa**: a mano 500,00 € · generado 125,00 € (diferencia −375,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 3 · habitantes 1.000.000 · cuota 5.000,00 € · conjunta · familia numerosa**: a mano 1.000,00 € · generado 250,00 € (diferencia −750,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 3 · habitantes 1.000.000 · cuota 5.000,00 € · compartida · conjunta · familia numerosa**: a mano 500,00 € · generado 125,00 € (diferencia −375,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 4 · habitantes 1.000.000 · cuota 5.000,00 € · compartida · familia numerosa**: a mano 625,00 € · generado 125,00 € (diferencia −500,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 4 · habitantes 1.000.000 · cuota 5.000,00 € · conjunta · familia numerosa**: a mano 1.250,00 € · generado 250,00 € (diferencia −1.000,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 4 · habitantes 1.000.000 · cuota 5.000,00 € · compartida · conjunta · familia numerosa**: a mano 625,00 € · generado 125,00 € (diferencia −500,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 3 · cuota 5.000,00 € · compartida · familia numerosa**: a mano 500,00 € · generado 125,00 € (diferencia −375,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 3 · cuota 5.000,00 € · conjunta · familia numerosa**: a mano 1.000,00 € · generado 250,00 € (diferencia −750,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 3 · cuota 5.000,00 € · compartida · conjunta · familia numerosa**: a mano 500,00 € · generado 125,00 € (diferencia −375,00 €).

### 5.Dieciocho · obras de mejora de la eficiencia energética

Pares observados: generado 75,00 € / a mano 150,00 € (4 entradas); generado 675,00 € / a mano 1.350,00 € (4 entradas); generado 450,00 € / a mano 900,00 € (2 entradas); generado 0,07 € / a mano 0,15 € (2 entradas); generado 674,99 € / a mano 1.349,99 € (2 entradas).

- **gasto 1.000,00 € · base 20.000,00 € · cuota 5.000,00 € · compartida**: a mano 150,00 € · generado 75,00 € (diferencia −75,00 €).
- **gasto 6.000,00 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · compartida**: a mano 900,00 € · generado 450,00 € (diferencia −450,00 €).
- **gasto 6.000,00 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · compartida · conjunta**: a mano 900,00 € · generado 450,00 € (diferencia −450,00 €).
- **gasto 1,00 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · compartida**: a mano 0,15 € · generado 0,07 € (diferencia −0,08 €).
- **gasto 1,00 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · compartida · conjunta**: a mano 0,15 € · generado 0,07 € (diferencia −0,08 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · compartida**: a mano 150,00 € · generado 75,00 € (diferencia −75,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · compartida · conjunta**: a mano 150,00 € · generado 75,00 € (diferencia −75,00 €).
- **gasto 8.999,99 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · compartida**: a mano 1.349,99 € · generado 674,99 € (diferencia −675,00 €).
- **gasto 8.999,99 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · compartida · conjunta**: a mano 1.349,99 € · generado 674,99 € (diferencia −675,00 €).
- **gasto 9.000,00 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · compartida**: a mano 1.350,00 € · generado 675,00 € (diferencia −675,00 €).
- **gasto 9.000,00 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · compartida · conjunta**: a mano 1.350,00 € · generado 675,00 € (diferencia −675,00 €).
- **gasto 9.000,01 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · compartida**: a mano 1.350,00 € · generado 675,00 € (diferencia −675,00 €).
- **gasto 9.000,01 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · compartida · conjunta**: a mano 1.350,00 € · generado 675,00 € (diferencia −675,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · cuota 5.000,00 € · compartida · conjunta**: a mano 150,00 € · generado 75,00 € (diferencia −75,00 €).

### 5.Dieciocho.1.b · honorarios del certificado y tasas de inscripción

Pares observados: generado 75,00 € / a mano 150,00 € (6 entradas); generado 150,00 € / a mano 0,00 € (2 entradas); generado 150,00 € / a mano 1,00 € (2 entradas); generado 75,00 € / a mano 0,00 € (2 entradas); generado 75,00 € / a mano 1,00 € (2 entradas).

- **gasto 0,00 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 €**: a mano 0,00 € · generado 150,00 € (diferencia +150,00 €).
- **gasto 1,00 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 €**: a mano 1,00 € · generado 150,00 € (diferencia +149,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · cuota 5.000,00 € · compartida**: a mano 150,00 € · generado 75,00 € (diferencia −75,00 €).
- **gasto 200,00 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · compartida**: a mano 150,00 € · generado 75,00 € (diferencia −75,00 €).
- **gasto 200,00 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · compartida · conjunta**: a mano 150,00 € · generado 75,00 € (diferencia −75,00 €).
- **gasto 0,00 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · compartida**: a mano 0,00 € · generado 75,00 € (diferencia +75,00 €).
- **gasto 0,00 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · conjunta**: a mano 0,00 € · generado 150,00 € (diferencia +150,00 €).
- **gasto 0,00 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · compartida · conjunta**: a mano 0,00 € · generado 75,00 € (diferencia +75,00 €).
- **gasto 1,00 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · compartida**: a mano 1,00 € · generado 75,00 € (diferencia +74,00 €).
- **gasto 1,00 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · conjunta**: a mano 1,00 € · generado 150,00 € (diferencia +149,00 €).
- **gasto 1,00 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · compartida · conjunta**: a mano 1,00 € · generado 75,00 € (diferencia +74,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · compartida**: a mano 150,00 € · generado 75,00 € (diferencia −75,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · hijos 1 · habitantes 1.000.000 · cuota 5.000,00 € · compartida · conjunta**: a mano 150,00 € · generado 75,00 € (diferencia −75,00 €).
- **gasto 1.000,00 € · base 20.000,00 € · cuota 5.000,00 € · compartida · conjunta**: a mano 150,00 € · generado 75,00 € (diferencia −75,00 €).

## Fichas generadas que la versión a mano no formaliza

No se comparan: la versión a mano las deja fuera de su catálogo («No formalizado» en el
docstring del módulo) o las resuelve sin cuantía propia. La cobertura de la comparación es,
por tanto, la intersección de los dos catálogos.

- `acogimiento`
- `adecuacionInmuebleVacioAlquiler`
- `adecuacionInmuebleVacioAlquilerVariasViviendas`
- `aldeasModeloOtrasViviendas`
- `aldeasModeloViviendaHabitual`
- `arrendamientoViviendasVacias`
- `ayudasEsclerosisLateralAmiotrofica`
- `discapacidadMayores65AyudaTercerasPersonas`
- `instalacionesClimatizacionRenovables`
- `inversionAccionesProyectosInteresPublico`
- `inversionEmpresasActividadesAgrarias`
- `inversionEmpresasEnExpansionMab`
- `inversionEntidadesInnovadoras`
- `inversionEntidadesNuevas`
- `inversionEntidadesNuevasIncrementada`
- `inversionEntidadesNuevasRecienteCreacion`
- `librosDeTextoYMaterialEscolar`
- `rehabilitacionCentrosHistoricos`
- `subvencionesDeportistasAltoNivel`
- `subvencionesIncendiosForestales`
- `talidomida`

## Cómo se lee cada entrada

Los importes están en euros por contribuyente y ejercicio. Las entradas parten de una situación
base por deducción y mueven un solo eje cada vez, de modo que cada divergencia se puede
atribuir a una cifra concreta. `unidades` vale siempre 1 y el reparto se prueba con `compartida`
o con dos cotitulares, porque la versión a mano solo modela el reparto entre dos y no las
cuantías por unidad.

