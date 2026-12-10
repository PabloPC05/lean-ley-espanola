# Cobertura s3f — Normativa foral 2025: ISD, ITPAJD, Patrimonio e Impuesto sobre Grandes Fortunas

Inventario de cobertura (no formalización). Prefijo de ids: `s3f`.
Territorios: Navarra, Álava, Bizkaia, Gipuzkoa. Ejercicio: **2025** (vigente a 31-12-2025).
Fecha del inventario: 2026-12-09.

## Método y cautelas de fuente

- Texto oficial **leído**: las quince normas del inventario (tres de Navarra, cuatro de Álava, cuatro
  de Bizkaia y cuatro de Gipuzkoa) se han descargado y se ha extraído su texto (PDF → texto) o se ha
  leído el HTML consolidado, junto con tres reglamentos y las páginas de normativa vigente. Cada cifra
  que aquí se afirma como «2025» procede de uno de esos documentos; se cita norma + artículo. Lo que no
  se ha podido leer se marca **SIN VERIFICAR** (§7).
- **Ninguna de las normas forales está en `fuentes/`**: el repo solo tiene el Concierto
  (`fuentes/es/BOE-A-2002-9969.md`) y el Convenio (`fuentes/es/BOE-A-1990-31117.md`).
- Los textos consolidados de los Territorios Históricos **no son series del BOE**: no hay API
  consolidada. Se ha usado lo que publica cada Diputación:
  - Bizkaia: PDFs «normativa vigente» con fecha de consolidación en cabecera (la del ISD es
    23/04/2025; la del IP dice «última modificación normativa: 01/01/2024»).
  - Gipuzkoa: PDFs que se declaran «documento de divulgación sin ningún carácter oficial, que
    recoge la norma foral íntegra actualizada» (el del IP: «texto actualizado a 31/12/2025»).
  - Álava: **no publica un texto consolidado único**; publica la norma original del BOTHA con notas
    de concordancia y una página de «disposiciones» modificativas por impuesto. Las cifras de Álava
    se leen del texto del BOTHA que se indica en cada caso y **pueden no incorporar reformas
    posteriores**: se dice en cada instrumento.
  - Navarra: fichas consolidadas de `navarra.es/es/web/normativa-hacienda`, que reproducen el texto
    con las redacciones anteriores anotadas (estilo BON). `lexnavarra.navarro.es` no resuelve DNS
    desde este entorno: **no se ha podido usar**.
- Los porcentajes de los PDF se han leído sin tildes (la extracción las pierde); las citas conservan
  el número y el artículo, no la ortografía del original.

## 1. Marco estatal que habilita la normativa foral

| Norma | Artículo | Contenido | Estado | Ubicación |
|---|---|---|---|---|
| Concierto (Ley 12/2002, `BOE-A-2002-9969`, consolidado) | 24 | IP: tributo concertado de **normativa autónoma**; exacción por la Diputación según residencia IRPF | FORMALIZADO | `LeyEspanola/Territorial/RegimenesForales.lean:623` (parámetros), `LeyEspanola/FinanciacionCCAA/ConciertoVasco.lean` |
| Concierto | 25.Uno y letras a)-c) | ISD concertado de normativa autónoma; puntos de conexión (residencia del causante, inmuebles, donatario) | PARCIAL (el repo cita [CEPV 25.Uno] pero no modela los puntos de conexión) | `RegimenesForales.lean:729-980` |
| Concierto | 30 y 31 | ITPAJD: concertado de normativa autónoma **salvo** operaciones societarias, letras de cambio y documentos que hagan función de giro; reglas de exacción | FALTA | — |
| Concierto | DA5 (añadida por Ley 9/2023) | ITSGF = tributo concertado de **normativa autónoma**, en los términos del art. 24 y mientras el impuesto esté vigente | FALTA | — |
| Convenio (Ley 28/1990, `BOE-A-1990-31117`, consolidado) | 17 | IP: exacción por la Comunidad Foral en los mismos supuestos que el IRPF | FORMALIZADO | `RegimenesForales.lean:678`, `FinanciacionCCAA/ConvenioNavarra.lean` |
| Convenio | 31 | ISD: exacción por Navarra (residencia del causante; donaciones) | PARCIAL | `RegimenesForales.lean:860-980` |
| Convenio | 33 | ITPAJD: exacción por Navarra | FALTA | — |
| Convenio | DA8 (añadida por Ley 8/2023) | ITSGF «se exigirá por la Comunidad Foral de Navarra en los mismos términos del art. 17» | FALTA | — |

## 2. Navarra

### 2.1 Impuesto sobre Sucesiones y Donaciones

Norma: **Decreto Foral Legislativo 250/2002, de 16 de diciembre**, por el que se aprueba el Texto
Refundido de las disposiciones del ISD (BON). Texto consolidado leído:
`https://www.navarra.es/es/web/normativa-hacienda/-/texto-refundido-de-las-disposiciones-del-impuesto-sobre-sucesiones-y-donaciones-decreto-foral-legislativo-250/2002-de-16-de-diciembre-`
(la ficha anota cada redacción anterior con su ley foral y su fecha; la de la cuota tributaria es la
Ley Foral 16/2017, de 27 de diciembre, con efectos desde 1-1-2018). Complementaria: Reglamento DF
16/2004, de 26 de enero.

| Artículo | Instrumento 2025 | Cifras verificadas | Estado | Ubicación |
|---|---|---|---|---|
| 8 a)-e) | Hecho imponible de los seguros de vida (casos a-e) | — | FALTA | — |
| 11 | Exenciones «mortis causa» (empresa individual, negocio profesional, participaciones, vivienda habitual, etc.) | — | FALTA | — |
| 19-28 | Base imponible: valoración, ajuar (3 %), adiciones, deudas y cargas | ajuar 3 % (art. 21) | FALTA | — |
| 29 | Base liquidable = imponible − reducciones del capítulo | — | FALTA | — |
| 30 | Reducción 95 % en espacios naturales protegidos / Natura 2000 (mortis causa) | 95 % | FALTA | — |
| 31 | Reducción 95 % en donaciones de esos mismos terrenos | 95 % | FALTA | — |
| 32 | Reducciones en seguros concertados antes de 24-6-1992: 90 % del exceso de 3.005,06 € (afinidad), 50 % (colateral 2.º), 25 % (colateral 3.º-4.º), 10 % (más distante) | 3.005,06 € / 90-50-25-10 % | FALTA | — |
| 32 bis | Discapacidad: 60.000 € (33 %-64 %) y 180.000 € (≥65 %) | 60.000 / 180.000 € | FALTA | — |
| 33 | Grupos de parentesco y título determinantes de la tarifa | — | FALTA | — |
| 34.1.a) 1.º | Cónyuge o pareja estable, **mortis causa**: 0 % hasta 250.000 €; resto 0,80 % | 250.000 € / 0,80 % | **FORMALIZADO** | `RegimenesForales.lean:860` (`tarifaNavarraConyugeMortisCausa`) |
| 34.1.a) 2.º | Cónyuge o pareja estable, **donación**: 0,80 % desde el primer euro | 0,80 % | **FORMALIZADO** | `RegimenesForales.lean:866` |
| 34.1.a) 3.º | Ascendientes/descendientes línea recta y adoptantes, **mortis causa**: 0 hasta 250.000; 2 % hasta 500.000 (cuota 5.000); 4 % hasta 1.000.000 (25.000); 8 % hasta 1.800.000 (89.000); 12 % hasta 3.000.000 (233.000); 16 % resto | tarifa verificada tramo a tramo | **FORMALIZADO** | `RegimenesForales.lean:874` |
| 34.1.a) 4.º | Misma línea recta, **donación**: 0,80 % hasta 250.000 (2.000); 2 % hasta 500.000 (7.000); 3 % hasta 1.000.000 (22.000); 4 % hasta 1.800.000 (54.000); 6 % hasta 3.000.000 (126.000); 8 % resto | tarifa verificada tramo a tramo | **FORMALIZADO** | `RegimenesForales.lean:886` |
| 34.1.b)-e) | Colaterales 2.º-3.º (0,80 % hasta 7.813,16 y luego la tarifa c/d/e), afinidad (6 %, 7 %, 8 %, 10 %, 11 %, 13 %, 14 %, 16 %, …), colaterales 4.º y extraños | 7.813,16 / 6.010,12 / 12.020,24 / 30.050,61 / 60.101,21 / 90.151,82 / 120.202,42 / 150.253,03 / 300.506,05 | FALTA | — |
| 36 | Devengo (fallecimiento; donación) | — | FALTA | — |
| 53-61 | Gestión: autoliquidación, plazos, liquidaciones parciales, aplazamiento, pago | 30 días hábiles (donaciones) *SIN VERIFICAR el cómputo* | FALTA | — |

**Observaciones de fidelidad.** (i) El modelo del repo coincide exactamente con los ordinales 1.º a
4.º del art. 34.1.a) leídos en el texto consolidado, incluidos los cuatro escalones con cuota
acumulada. (ii) El repo acierta también en que Navarra **no** tiene reducción por parentesco: las
reducciones del capítulo VI son las de los arts. 30, 31, 32 y 32 bis, ninguna por grado de
parentesco. (iii) El repo deja fuera la tarifa de los grupos b)-e) y las exenciones del art. 11, que
es donde Navarra resuelve el trato favorable a la empresa familiar (por exención, no por reducción).

### 2.2 Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados

Norma: **Decreto Foral Legislativo 129/1999, de 26 de abril**, TR de las disposiciones del ITPAJD
(BON). Texto consolidado leído:
`https://www.navarra.es/es/web/normativa-hacienda/-/texto-refundido-del-impuesto-sobre-transmisiones-patrimoniales-y-actos-jur%C3%ADdicos-documentados-dfl-129/1999-de-26-de-abril-`

| Artículo | Instrumento 2025 | Cifras verificadas | Estado | Ubicación |
|---|---|---|---|---|
| 1-7 | Hecho imponible, no sujeción, sujeto pasivo, base (valor real; reglas por bienes) | — | FALTA | — |
| 8.a) | TPO inmuebles: **6 %** (redacción LF 36/2022, efectos 31-12-2022) | 6 % | FALTA | — |
| 8.b) 1.º | Vivienda a unidad familiar con dos o más hijos: **5 %** y base máxima 180.304 € por unidad familiar y vivienda; el exceso al tipo general (LF 22/2023, efectos 30-12-2023) | 5 % / 180.304 € | FALTA | — |
| 8.b) 2.º | Vivienda habitual en municipio en riesgo de despoblación: **4 %** | 4 % | FALTA | — |
| 8.b) 3.º y ss. | Resto de tipos reducidos de vivienda (jóvenes, familias numerosas, etc.) | *SIN VERIFICAR al detalle* | FALTA | — |
| 8.c)-f) | Muebles, semovientes, créditos, arrendamientos, garantías, pensiones | *SIN VERIFICAR* | FALTA | — |
| 31 y 34 | AJD: primeras copias de escrituras y actas notariales **0,5 %**; anotaciones preventivas **0,50 %** | 0,5 % / 0,50 % | FALTA | — |
| 35 y ss. | Beneficios fiscales (exenciones y bonificaciones) | — | FALTA | — |
| 49-55 | Gestión: presentación, plazos (30 días hábiles), presentador del documento, cierre registral | 30 días hábiles *el cómputo no verificado* | FALTA | — |

### 2.3 Impuesto sobre el Patrimonio

Norma: **Ley Foral 13/1992, de 19 de noviembre**, del Impuesto sobre el Patrimonio (BON). Texto
consolidado leído:
`https://www.navarra.es/es/web/normativa-hacienda/-/ley-foral-13/1992-de-19-de-noviembre-del-impuesto-sobre-el-patrimonio`

| Artículo | Instrumento 2025 | Cifras verificadas | Estado | Ubicación |
|---|---|---|---|---|
| 3-13 | Hecho imponible, exenciones, sujeto pasivo, titularidad | — | FALTA | — |
| 14-21 | Base imponible: reglas de valoración por clases de bienes, ajuar, deudas | — | FALTA | — |
| 28.1 | Base liquidable = base imponible − **550.000 €** de mínimo exento (aplicable a obligación personal y real); redacción de la LF 23/2015 con efectos desde los periodos iniciados el 1-1-2016 | 550.000 € | PARCIAL (solo el mínimo, como parámetro) | `RegimenesForales.lean:678` (`parametrosIPNavarra`) |
| DA 1.ª | **Escala del IP en 2025** (se aprueba por año): 0,16 % hasta 155.511,88; 0,24 % hasta 311.023,76 (cuota 248,82); 0,40 % hasta 622.047,53 (622,04); 0,72 % hasta 1.244.095,06 (1.866,13); 1,04 % hasta 2.488.190,11 (6.344,87); 1,36 % hasta 4.976.380,22 (19.283,46); 1,68 % hasta 9.952.760,45 (53.122,84); 2,00 % hasta 11.003.784,50 (136.726,02); 3,50 % en adelante (157.746,50) | escala completa | FALTA | — |
| Límite conjunto IRPF+IP y deducción por impuestos extranjeros, obligación de declarar | arts. de la ley y DA 4.ª (la Ley de Presupuestos puede modificar tipos y tramos) | — | FALTA | — |

**Nota de modelo.** La escala navarra **cambia con la Ley de Presupuestos** y la propia DA 1.ª publica
una escala distinta por año (2022-2023, 2024, 2025 y ya 2026 en el texto). Debe entrar como
**parámetro por ejercicio**, no como constante del módulo.

### 2.4 Impuesto Temporal de Solidaridad de las Grandes Fortunas

- El Convenio (DA 8, añadida por Ley 8/2023) atribuye su exacción a Navarra «en los mismos términos
  del artículo 17», es decir, con el mismo punto de conexión que el IP.
- **No se ha localizado norma foral navarra del ITSGF**: no aparece en el índice de «Normativa
  Fiscal» de Hacienda de Navarra (`navarra.es/es/web/normativa-hacienda/normativa`, consultado por
  el listado completo de normas del impuesto) ni hay mención («solidaridad», «grandes fortunas») en
  el texto consolidado de la LF 13/1992.
- Consecuencia para el modelo: en Navarra el ITSGF se exigiría con **parámetros estatales**
  (Ley 38/2022) mientras no haya norma foral propia. Estado: **FALTA**, con la duda marcada
  **SIN VERIFICAR** (no se ha podido confirmar en un texto oficial navarro ni la existencia ni la
  ausencia de norma propia; lo verificado es que no está en las dos fuentes oficiales citadas).

## 3. Álava

Cautela general: Álava no publica texto consolidado único. Las cifras se leen del BOTHA que se cita;
las reformas posteriores se listan en `web.araba.eus/es/hacienda/normativa/disposiciones-<impuesto>`
y **no se han recorrido una a una**: cada instrumento de Álava lleva su cautela.

### 3.1 Impuesto sobre Sucesiones y Donaciones

Norma: **Norma Foral 11/2005, de 16 de mayo**, del ISD (BOTHA n.º 60, de 27-5-2005, suplemento).
Texto leído: `https://web.araba.eus/documents/1247685/1248441/INDICE_NORMA+FORAL+SOBRE+SUCESIONES+Y+DONACIONES-CAS+(6).pdf/59d3f622-3026-21d1-8a6b-af2d1524d847`

| Artículo | Instrumento 2025 | Cifras verificadas | Estado | Ubicación |
|---|---|---|---|---|
| 22.1 Grupo 0 | Reducción por parentesco en adquisiciones **«mortis causa» o por cualquier otro título sucesorio**: cónyuge/pareja de hecho, descendientes y ascendientes en línea recta, adoptantes y adoptados: **400.000 €** | 400.000 € | PARCIAL (el repo la aplica también a donaciones) | `RegimenesForales.lean:819` (`tarifaVascaGrupoI`) |
| 22.1 Grupo I | Colaterales 2.º y 3.º por consanguinidad, ascendientes y descendientes por afinidad: **38.156 €** | 38.156 € | FALTA | — |
| 22.1 Grupo II | Colaterales 4.º, 2.º y 3.º por afinidad, grados más distantes y extraños: **sin reducción** | 0 | FALTA | — |
| 22.1 (discapacidad) | Reducción adicional por discapacidad/dependencia | *SIN VERIFICAR importe* | FALTA | — |
| 22.2 | Seguros de vida: 400.000 € (grupo 0); 50 % con límite 200.000 € (grupo I); 10 % con límite 40.000 € (grupo II) | 400.000 / 200.000 / 40.000 € | FALTA | — |
| Cuota (tipo fijo) | **Grupo 0: 1,5 %** | 1,5 % | PARCIAL (mismo tipo que el repo, pero el repo lo extiende a todos los vínculos) | `RegimenesForales.lean:819` |
| Cuota (Tarifa I y II) | Grupos I y II: tarifas progresivas propias | *SIN VERIFICAR tramos* | FALTA | — |
| 38 | Autoliquidación: donaciones y demás transmisiones lucrativas, **30 días hábiles** desde el día siguiente al hecho imponible | 30 días hábiles | FALTA | — |
| — | Vivienda habitual y empresa familiar | *SIN VERIFICAR en el texto leído* | FALTA | — |

### 3.2 Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados

Norma: **Norma Foral 11/2003, de 31 de marzo**, del ITPAJD (BOTHA n.º 43, de 11-4-2003, suplemento).
Texto leído: `https://web.araba.eus/documents/d/araba/indice_norma-foral-itp-ajd-cas-2-pdf`
(con llamadas de concordancia «(28)», «(30)», «(43)», «(48)» que apuntan a las reformas).

| Artículo (referencia del texto) | Instrumento 2025 | Cifras verificadas | Estado |
|---|---|---|---|
| Tipo general TPO (letra a) | Inmuebles y derechos reales sobre ellos: **7 %** | 7 % | FALTA |
| Letra b) | Viviendas en general: **4 %** (garajes, máx. 2, y anexos); requiere que el adquirente no sea titular de más de 5 viviendas en más del 50 % | 4 % / 5 viviendas / 50 % | FALTA |
| Letra b) incumplimiento | **6 %** | 6 % | FALTA |
| Letra c) 1.º-3.º | Viviendas: **2,5 %** (≤120 m² construidos o 96 m² útiles; también unifamiliares con requisitos) y **1,5 %** (tercer supuesto de vivienda) | 2,5 % / 1,5 % / 120 m² / 96 m² / 25 % | FALTA |
| Letra d) | **4 %** en las transmisiones que el texto enumera (actividad económica) | 4 % | FALTA |
| Actividad económica nueva | **2,5 %** para bienes afectos a una nueva actividad económica | 2,5 % | FALTA |
| AJD documentos notariales | Primeras copias de escrituras y actas: **0,5 %**; anotaciones preventivas: **0,50 %** (art. 68) | 0,5 % / 0,50 % | FALTA |
| Exenciones y bonificaciones | arts. 69 y ss. | — | FALTA |
| Plazos | 30 días hábiles | *SIN VERIFICAR* | FALTA |

### 3.3 Impuesto sobre el Patrimonio

Norma: **Norma Foral 9/2013, de 11 de marzo**, del Impuesto sobre el Patrimonio (BOTHA n.º 34, 2013;
texto bilingüe leído: `https://www.araba.eus/botha/Boletines/2013/034/2013_034_01378.pdf`).

| Artículo | Instrumento 2025 | Cifras verificadas | Estado | Ubicación |
|---|---|---|---|---|
| 30 | Base liquidable = base imponible − **800.000 €** de mínimo exento | 800.000 € | PARCIAL (solo el mínimo, como parámetro) | `RegimenesForales.lean:662` |
| 31 | Devengo 31 de diciembre | — | FALTA | — |
| Escala (art. siguiente al 31) | Escala propia del IP alavés | *SIN VERIFICAR en el texto leído* | FALTA | — |
| Exenciones / límite conjunto IRPF+IP | — | *SIN VERIFICAR* | FALTA | — |
| Plazo de presentación 2025 | Modelo 714: inicio 7 de abril; fin 17 de junio (domiciliación), 25 de junio (pasarela/carta de pago y nulas) | fechas 2025 | FALTA | — |

Aviso: la página oficial de disposiciones del IP de Álava lista normas modificativas de **2025**
(BOTHA 44/2025 y 147/2025) y de **2026** (BOTHA 45/2026 y 122/2026). Las de 2026 son
**FUERA DE ALCANCE 2025**, pero obligan a fijar la versión del texto antes de formalizar.

### 3.4 Impuesto Temporal de Solidaridad de las Grandes Fortunas

Norma: **Norma Foral 23/2023, de 15 de diciembre**, por la que se regula el ITSGF (BOTHA n.º 150,
2023). Texto leído: `https://www.araba.eus/BOTHA/Boletines/2023/150/2023_150_03738_C.pdf`

| Artículo | Instrumento 2025 | Cifras verificadas | Estado |
|---|---|---|---|
| 4 | Hecho imponible: patrimonio neto **superior a 3.000.000 €** en el devengo | 3.000.000 € | FALTA |
| 5 | Bienes y derechos exentos | — | FALTA |
| 28 | Base liquidable = base imponible − **800.000 €** (mínimo exento) | 800.000 € | FALTA |
| 30 | Escala: 0 % hasta 3.200.000; **1,70 %** hasta 6.400.000 (cuota 54.400); **2,10 %** hasta 12.800.000 (188.800); **2,50 %** hasta 14.500.000 (231.300); **3,50 %** en adelante | escala completa | FALTA |
| 31 | Límite conjunto IRPF+IP+ITSGF: **60 %**; la reducción no puede exceder del **80 %** | 60 % / 80 % | FALTA |
| 29 | Devengo 31 de diciembre | — | FALTA |

## 4. Bizkaia

### 4.1 Impuesto sobre Sucesiones y Donaciones

Norma: **Norma Foral 4/2015, de 25 de marzo**, del ISD (BOB de 1 de abril de 2015). Texto
consolidado leído (cabecera «23/04/2025»):
`https://www.bizkaia.eus/documents/880307/15187815/ca_4_2015.pdf/b6d32212-4007-7fff-588f-207247783372`
Desarrollo: Decreto Foral 107/2001 (Reglamento, en la misma página) y DF 58/2015.

| Artículo | Instrumento 2025 | Cifras verificadas | Estado | Ubicación |
|---|---|---|---|---|
| 12 | Exenciones | — | FALTA | — |
| 42 | Base liquidable = imponible − reducciones; nunca negativa | — | PARCIAL (`baseLiquidable` del repo) | `RegimenesForales.lean:789` |
| 43.1.a) Grupo I | Cónyuge o pareja de hecho, descendientes, ascendientes línea recta, adoptantes/adoptados: **400.000 €**, en adquisiciones **«mortis causa» o por cualquier otro título sucesorio** | 400.000 € | PARCIAL (el repo la aplica también a donaciones) | `RegimenesForales.lean:819` |
| 43.1.b) Grupo II | Colaterales 2.º grado por consanguinidad: **40.000 €** | 40.000 € | FALTA | — |
| 43.1.c) Grupo III | Colaterales 3.º grado, afinidad (incluida pareja de hecho): **20.000 €** | 20.000 € | FALTA | — |
| 43.1.d) Grupo IV | Colaterales 4.º, afinidad 2.º-3.º, extraños: **sin reducción** | 0 | FALTA | — |
| 43.1 (discapacidad) | Reducción adicional **100.000 €** | 100.000 € | FALTA | — |
| 43.2 | Seguros de vida: **400.000 €** (grupo I); **50 % con límite 200.000 €** (grupos II-III); **10 % con límite 40.000 €** (grupo IV) | 400.000 / 200.000 / 40.000 € | FALTA | — |
| 43.3 | Empresa individual, negocio profesional o participaciones exentas en el IP: reducción del **95 %**, con mantenimiento 5 años | 95 % / 5 años | FALTA | — |
| 44 | Reducciones de vivienda habitual | *SIN VERIFICAR importe* | FALTA | — |
| 45 | Reducciones de agricultura | *SIN VERIFICAR* | FALTA | — |
| 46 | Reglas de liquidación por grado de parentesco | — | FALTA | — |
| 47.a) | **Grupo I: tipo único del 1,5 %** | 1,5 % | **FORMALIZADO** | `RegimenesForales.lean:819` |
| 47.b) Tarifa I | Grupos II y III: 5,70 % hasta 9.230 (526,11); 7,98 % hasta 18.450; 10,26 %; 12,54 %; 15,58 %; 19,38 %; 23,18 %; 28,50 %; 34,58 % en adelante (cuota 578.755,12 en 2.305.420) | tarifa completa | FALTA | — |
| 47.b) Tarifa II | Grupo IV: 7,60 % hasta 9.230 (701,48) … 42,56 % en adelante (731.959,34 en 2.305.420) | tarifa completa | FALTA | — |
| 48 | Deducción por doble imposición internacional | — | FALTA | — |
| 69.1 | Plazo mortis causa: **un año** desde el fallecimiento (o desde la firmeza de la declaración de fallecimiento, o desde el devengo en pactos sucesorios con eficacia de presente) | 1 año | FALTA | — |

### 4.2 Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados

Norma: **Norma Foral 1/2011, de 24 de marzo**, del ITPAJD. Texto leído (sin fecha de consolidación
en cabecera; el PDF es el de «normativa vigente» de la Diputación):
`https://www.bizkaia.eus/documents/880307/15187815/ca_1_2011.pdf/50b78491-3852-b68f-f9d5-2db574a48917`
Desarrollo: DF 63/2011, de 29 de marzo (Reglamento); OF 287/2023; OF 51/2026 (esta última es de 2026:
**FUERA DE ALCANCE 2025**).

| Artículo | Instrumento 2025 | Cifras verificadas | Estado |
|---|---|---|---|
| Cuota del TPO (número de artículo por confirmar: el PDF parte el encabezado) | Inmuebles y derechos reales sobre ellos: **7 %** | 7 % | FALTA |
| b) Viviendas | **4 %** (garajes máx. 2 y anexos); requiere que el adquirente no sea titular de más de 5 viviendas en más del 50 %; también 4 % para caseríos y parientes tronqueros del Derecho Civil Vasco | 4 % / 5 viviendas / 50 % | FALTA |
| b) incumplimiento | **6 %** | 6 % | FALTA |
| c) 1.º | **2,5 %** viviendas de superficie construida ≤ **120 m²** con garajes y anexos | 2,5 % / 120 m² | FALTA |
| c) 2.º | **2,5 %** cuando el adquirente sea titular de familia numerosa | 2,5 % | FALTA |
| e) | **1 %** constitución de derechos reales de garantía, pensiones, fianzas o préstamos y cesión de créditos | 1 % | FALTA |
| f) | **0 %** (supuesto que el texto enumera) | 0 % | FALTA |
| AJD | Primeras copias de escrituras y actas: **0,50 %** (con las condiciones de cosa valuable y acto inscribible); anotaciones preventivas: **0,50 %** | 0,50 % | FALTA |
| Exenciones y bonificaciones | capítulo de beneficios fiscales | — | FALTA |
| Plazos | 30 días hábiles | *SIN VERIFICAR* | FALTA |

Nota: la referencia al Decreto Foral 87/2024, de 24 de julio (Normas Técnicas de valoración
inmobiliaria) que hace el art. 11.c) 1.º es **dato externo** (coeficientes y módulos): modelar como
entrada, no como constante.

### 4.3 Impuesto sobre el Patrimonio

Norma: **Norma Foral 2/2013, de 27 de febrero**, del IP (BOB de 4 de marzo de 2013). Texto leído con
la nota «última modificación normativa: 01/01/2024»:
`https://www.bizkaia.eus/documents/880307/15187815/ca_2_2013.pdf/7562e4a0-44c4-7875-7eae-0e59a8f88fd2`

| Artículo | Instrumento 2025 | Cifras verificadas | Estado | Ubicación |
|---|---|---|---|---|
| 4-6 | Hecho imponible y exenciones (participaciones en entidades, etc.) | — | FALTA | — |
| 11-27 | Base imponible: reglas de valoración | — | FALTA | — |
| 30 | Base liquidable = base imponible − **800.000 €** | 800.000 € | PARCIAL (solo el mínimo) | `RegimenesForales.lean:667` |
| 32 | Escala: 0,20 % hasta 800.000 (1.600); 0,60 % hasta 1.600.000 (6.400); 1,00 % hasta 3.200.000 (22.400); 1,50 % hasta 6.400.000 (70.400); 1,75 % hasta 12.800.000 (182.400); 2,00 % en adelante | escala completa | FALTA | — |
| 33 | Límite conjunto IRPF+IP: **65 %** de la base del IRPF; la reducción no puede exceder del **75 %** | 65 % / 75 % | FALTA | — |
| 34 | Deducción por impuestos satisfechos en el extranjero | — | FALTA | — |
| 36-37 | Obligación de declarar y autoliquidación | — | FALTA | — |

### 4.4 Impuesto Temporal de Solidaridad de las Grandes Fortunas

Norma: **Norma Foral 9/2023, de 15 de diciembre**, del ITSGF (BOB de 26 de diciembre de 2023), con
nota «última modificación normativa: 27/12/2023». Texto leído:
`https://www.bizkaia.eus/documents/880307/15187815/ca_9_2023.pdf/5800d79a-5281-b59d-bac4-cd8b264e8dd8`

| Artículo | Instrumento 2025 | Cifras verificadas | Estado |
|---|---|---|---|
| 1 y 3 | Patrimonio neto **superior a 3.000.000 €**; impuesto complementario del IP | 3.000.000 € | FALTA |
| 2 | Ámbito: obligación personal (IRPF de Bizkaia), real (mayor valor en territorio vasco y superior en Bizkaia) y herencias con poder testatorio | — | FALTA |
| 27 | Base liquidable = base imponible − **800.000 €** | 800.000 € | FALTA |
| 29 | Escala: 0 % hasta 3.200.000; **1,50 %** hasta 6.400.000 (48.000); **1,75 %** hasta 12.800.000 (160.000); **2,00 %** hasta 14.500.000 (194.000); **3,50 %** en adelante | escala completa | FALTA |
| 30 | Límite conjunto IRPF+IP+ITSGF: **60 %**; reducción máxima **80 %** | 60 % / 80 % | FALTA |

**Divergencia intra-Concierto**: Bizkaia aprueba tipos (1,50 / 1,75 / 2,00 / 3,50) **distintos** de los
de Álava y Gipuzkoa (1,70 / 2,10 / 2,50 / 3,50). Cualquier teorema del repo que afirme paridad entre
las tres Haciendas en el ITSGF sería falso.

## 5. Gipuzkoa

Cautela de fuente: los PDF de Gipuzkoa se autodenominan «documento de divulgación sin ningún carácter
oficial, que recoge la norma foral íntegra actualizada». Se han leído como texto oficial de la
Diputación, pero **no son el BOG**: la cita normativa se da por la norma foral, y la fecha del PDF se
indica.

### 5.1 Impuesto sobre Sucesiones y Donaciones

Norma: **Norma Foral 2/2022, de 10 de marzo**, del ISD. Texto leído (etiqueta del PDF «(2023-2)»,
aunque el contenido ya incorpora la NF 1/2024, de 10 de mayo, en el art. 45 bis: la etiqueta **no es
fiable** como fecha de consolidación):
`https://www.gipuzkoa.eus/documents/2456431/2847867/NF+2-2022+(2023-2).pdf/1cee10a6-b9b2-a684-a2af-5a5cd3ad5445`

| Artículo | Instrumento 2025 | Cifras verificadas | Estado | Ubicación |
|---|---|---|---|---|
| 13 | Exenciones | — | FALTA | — |
| 44.1.a) Grupo I | Cónyuge o pareja de hecho, descendientes, ascendientes línea recta, adoptantes/adoptados: **400.000 €**, en adquisiciones **«mortis causa»** | 400.000 € | PARCIAL (el repo la aplica también a donaciones) | `RegimenesForales.lean:819` |
| 44.1.b) Grupo II | Colaterales 2.º y 3.º por consanguinidad, afinidad: **16.150 €** | 16.150 € | FALTA | — |
| 44.1.c) Grupo III | Colaterales 4.º, afinidad 2.º-3.º, extraños: **8.075 €** | 8.075 € | FALTA | — |
| 44.1 (discapacidad) | Reducción adicional **80.000 €** | 80.000 € | FALTA | — |
| 44.2 | Seguros: **400.000 €** (grupo I); **16.150 € + 25 % del resto** (grupo II); **8.075 €** (grupo III); seguro concertado ≥ 2 años antes | 400.000 / 16.150 / 8.075 € / 2 años | FALTA | — |
| 44.3 | Empresa individual, negocio profesional o participaciones exentas del IP: **95 %**, mantenimiento 5 años | 95 % / 5 años | FALTA | — |
| 45 | Vivienda habitual convivida 2 años: reducción del **95 %** con límite **220.000 €** | 95 % / 220.000 € / 2 años | FALTA | — |
| 45 bis | Donaciones en metálico de cónyuge/pareja, ascendientes o descendientes para adquirir vivienda habitual por **menores de 36 años** (añadido por NF 1/2024) | *SIN VERIFICAR importe y límite* | FALTA | — |
| 47.a) | **Grupo I: tipo único del 1,5 %** | 1,5 % | **FORMALIZADO** (para grupo I) | `RegimenesForales.lean:819` |
| 47.b) Tarifa II | Grupos II y III: 5,70 % hasta 8.200 (467,40); 7,98 % hasta 16.390 (1.775,32); 10,26 %; 12,54 %; 15,58 %; 19,38 %; 23,18 %; 28,50 %; 34,58 % en adelante (514.414,70 en 2.049.130) | tarifa completa | FALTA | — |
| 47.b) Tarifa III | Grupo III: 7,60 % hasta 8.200 (623,20); 10,64 %; 13,68 %; 16,72 %; 20,52 %; 25,08 %; 29,64 %; 35,72 %; 42,56 % en adelante (650.587,36 en 2.049.130) | tarifa completa | FALTA | — |
| 69 | Plazos de presentación | *SIN VERIFICAR* | FALTA | — |

**Discrepancia estructural**: las reducciones de los grupos II y III y los tramos de las tarifas de
Gipuzkoa **no coinciden** con las de Bizkaia (40.000/20.000 y tramos 9.230, 18.450, 27.680, 46.130,
92.240, 184.460, 461.110, 922.190, 1.383.230, 2.305.420). El modelo del repo, que usa un único
`parametrosISDVasco` para las tres Haciendas, es correcto solo para el grupo I.

### 5.2 Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados

Norma: **Norma Foral 18/1987, de 30 de diciembre**, del ITPAJD. Texto leído («texto vigente» con la
NF 1/2025, de 9 de mayo, de reforma del sistema tributario del Territorio Histórico, en vigor desde
el 15-5-2025):
`https://www.gipuzkoa.eus/documents/2456431/2854433/NF+18-1987+(2025).pdf/fd85880e-c8c0-641d-eead-3869889f88ad`

| Artículo | Instrumento 2025 | Cifras verificadas | Estado |
|---|---|---|---|
| 11.a) TPO general | Inmuebles y derechos reales: **7 %** | 7 % | FALTA |
| 11.b) Viviendas | **4 %** (garajes máx. 2 y anexos); requisito: no ser titular de más de 5 viviendas en más del 50 % | 4 % / 5 / 50 % | FALTA |
| 11.b) incumplimiento | **6 %** | 6 % | FALTA |
| 11.c) | **2,5 %** viviendas ≤ **120 m²** construidos o **96 m²** útiles, y familia numerosa; requisitos de no ser titular de otra vivienda en más del 25 % y destino a vivienda habitual (regularización y pérdida del tipo si no se transmite en 2 años) | 2,5 % / 120 m² / 96 m² / 25 % / 2 años | FALTA |
| 11.d) y ss. | Resto de tipos (muebles, garantías, pensiones, préstamos) | *SIN VERIFICAR* | FALTA |
| 29 | AJD primeras copias: **0,5 %**; art. 40: anotaciones preventivas **0,50 %** | 0,5 % / 0,50 % | FALTA |
| Beneficios fiscales | título IV | — | FALTA |
| Plazos | 30 días hábiles | *SIN VERIFICAR* | FALTA |

Cambio 2025 relevante: **la NF 1/2025 elevó el tipo general de TPO de inmuebles al 7 %** y reordenó
los tipos de vivienda (4 %, 2,5 %, 6 % de regularización). Un modelo con el 4 % de antes de 2025 es
**incorrecto para 2025**.

### 5.3 Impuesto sobre el Patrimonio

Norma: **Norma Foral 2/2018, de 11 de junio**, del IP. Texto leído («texto actualizado a 31/12/2025»):
`https://www.gipuzkoa.eus/documents/2456431/86625828/NF+2-2018+(2025-1).pdf/e952d5a9-a9eb-769b-022f-d63a2db1f8a4`

| Artículo | Instrumento 2025 | Cifras verificadas | Estado | Ubicación |
|---|---|---|---|---|
| 6 | Exenciones (incluidas participaciones en entidades y, por remisión, las del art. 6 que cita el ISD art. 44.3) | — | FALTA | — |
| 30 | Base liquidable = base imponible − **700.000 €** de mínimo exento | 700.000 € | PARCIAL (solo el mínimo) | `RegimenesForales.lean:673` |
| 32 | Escala: 0,20 % hasta 200.000 (400); 0,30 % hasta 400.000 (1.000); 0,50 % hasta 800.000 (3.000); 0,90 % hasta 1.600.000 (10.200); 1,30 % hasta 3.200.000 (31.000); 1,70 % hasta 6.400.000 (85.400); 2,10 % hasta 12.800.000 (219.800); **2,50 % en adelante** | escala completa | FALTA | — |
| 33 | Límite conjunto IRPF+IP: **65 %**; reducción máxima **75 %** | 65 % / 75 % | FALTA | — |
| 34-37 | Deducción por impuestos extranjeros, responsabilidad patrimonial, autoliquidación | — | FALTA | — |

La escala del art. 32 fue **modificada** (el propio texto lo dice: «se mantiene una reducción de
700.000 €… se modifica la escala del impuesto»); la referencia que localiza el texto es la **Norma
Foral 1/2025**. El mínimo exento (700.000 €) no cambia.

### 5.4 Impuesto Temporal de Solidaridad de las Grandes Fortunas

Norma: **Norma Foral 3/2023, de 28 de diciembre**, del ITSGF del Territorio Histórico de Gipuzkoa.
Texto leído («texto actualizado a 31/12/2024»):
`https://www.gipuzkoa.eus/documents/2456431/80345221/NF+3-2023+(2024-0)-ES.pdf/88873228-09af-f0ae-9291-9d0db5abe95e`

| Artículo | Instrumento 2025 | Cifras verificadas | Estado |
|---|---|---|---|
| 1 y 3 | Patrimonio neto superior a **3.000.000 €**; complementario del IP y con deducción de la cuota del IP | 3.000.000 € | FALTA |
| 2 | Ámbito por remisión al art. 2 de la NF 2/2018 (IP) | — | FALTA |
| Base liquidable | **No fija un mínimo propio**: el art. 9 remite al capítulo V de la NF 2/2018 del IP, cuyo art. 30 fija el mínimo exento en **700.000 €** (no 800.000). El primer tramo de la escala está al 0 % hasta 3.200.000 | 700.000 € por remisión | FALTA |
| 11 | Escala: 0 % hasta 3.200.000; **1,70 %** hasta 6.400.000 (54.400); **2,10 %** hasta 12.800.000 (188.800); **2,50 %** hasta 14.500.000 (231.300); **3,50 %** en adelante | escala completa | FALTA |
| 12 | Límite conjunto IRPF+IP+ITSGF: **60 %**; reducción máxima **80 %** | 60 % / 80 % | FALTA |

## 6. Discrepancias entre el repo y el texto oficial

1. **`parametrosISDVasco` aplica la reducción de 400.000 € a las donaciones** (`RegimenesForales.lean:819-840`,
   teorema `la_tarifa_del_concierto_es_el_uno_y_medio_por_ciento_del_exceso` y `en_el_concierto_no_se_tributa_hasta_cuatrocientos_mil`,
   que cuantifican para `t : Titulo` arbitrario, incluida `.donacion`). En las tres normas forales la
   reducción es solo para adquisiciones «mortis causa» o «por cualquier otro título sucesorio»:
   Álava NF 11/2005 art. 22.1; Bizkaia NF 4/2015 art. 43.1; Gipuzkoa NF 2/2022 art. 44.1. **Oficial:
   la donación al hijo en Bizkaia tributa al 1,5 % sobre la base íntegra**; el repo la deja en 1,5 %
   del exceso sobre 400.000 €. Una donación de 500.000 € al hijo: repo 1.500 €; oficial 7.500 €.
2. **`parametrosISDVasco` identifica las tres Haciendas del Concierto en el ISD.** El teorema
   `con_la_lectura_coordinada_los_tres_territorios_coinciden` y el uso de un solo `parametrosISDVasco`
   son exactos para el **grupo I (400.000 € y 1,5 %)** pero falsos para los demás grupos: Bizkaia
   40.000/20.000/0 (arts. 43.1.b-d) y tarifas 9.230…; Gipuzkoa 16.150/8.075 (art. 44.1.b-c) y tarifas
   8.200…; Álava 38.156/0 (art. 22.1). **No hay divergencia en el grupo I: 400.000 € y 1,5 % en las
   tres.**
3. **Cautela de cifra, no discrepancia**: los teoremas del IP foral (`el_mismo_millon_tributa_distinto_segun_el_minimo_exento`,
   `el_mismo_patrimonio_medio_paga_en_gipuzkoa_y_no_en_bizkaia`) calculan con
   `LeyEspanola.Patrimonio.ImpuestoPatrimonio.escalaEstatal`, que **no es la escala de ninguna de las
   cuatro Haciendas** (Bizkaia 0,20-2,00 %; Gipuzkoa 0,20-2,50 %; Navarra 0,16-3,50 %). El docstring
   lo advierte, pero las cifras (432,87 €, 1.414,36 €, 100 €) no son cuota foral alguna.
   Con las escalas oficiales: 1.000.000 € en Bizkaia (base 200.000) = 0,20 % × 200.000 = **400 €**; en
   Navarra (base 450.000) = 622,04 + 0,40 % × (450.000 − 311.023,76) = **1.177,94 €**. La escala de
   Álava no se ha podido leer (§7), de modo que para Álava no se da cifra.
4. **`parametrosISDNavarra`: sin discrepancia numérica.** Los cuatro ordinales del art. 34.1.a) y las
   dos escalas coinciden tramo a tramo con el texto consolidado, y también la ausencia de reducción
   por parentesco. Lo que falta es todo lo demás (arts. 11, 29-32 bis, 34.1.b-e, 36, 53-61).
5. **`parametrosIP*`: los cuatro mínimos exentos son correctos** (Álava 800.000 NF 9/2013 art. 30;
   Bizkaia 800.000 NF 2/2013 art. 30; Gipuzkoa 700.000 NF 2/2018 art. 30; Navarra 550.000 LF 13/1992
   art. 28.1). El docstring acierta también en las normas y fechas. **No hay discrepancia.**

## 7. SIN VERIFICAR

- **Navarra, ITSGF**: no se localiza norma foral navarra del impuesto en las dos fuentes oficiales
  consultadas. No se ha podido confirmar ni su existencia ni su ausencia en el BON.
- **Navarra, ITPAJD**: tipos reducidos de vivienda distintos del 5 % y del 4 % (art. 8.b) 3.º y ss.),
  tipos de muebles/garantías (art. 8.c-f), y el plazo exacto de presentación.
- **Álava, ISD**: importe de la reducción por discapacidad, tarifas I y II, reducciones de vivienda
  habitual y empresa familiar, y si las reformas posteriores a 2005 han movido el 400.000/38.156.
- **Álava, ITPAJD**: plazo de presentación y exenciones; fecha de consolidación del texto (el PDF no
  la declara).
- **Álava, IP**: escala y límite conjunto (el BOTHA 34/2013 leído solo permite verificar el art. 30);
  efecto de las reformas de BOTHA 44/2025 y 147/2025.
- **Bizkaia, ISD**: arts. 44 (vivienda habitual) y 45 (agricultura); plazo de las donaciones.
- **Bizkaia, ITPAJD**: fecha de consolidación del PDF (sin nota en cabecera) y plazo de presentación.
- **Gipuzkoa, ISD**: art. 45 bis (donaciones para vivienda de menores de 36 años: importe y límite);
  art. 69 (plazos); etiqueta de versión del PDF, que se contradice con su contenido (incluye NF
  1/2024).
- **Gipuzkoa, ITPAJD**: tipos de las letras d) y siguientes del art. 11 y plazo de presentación.
- **Gipuzkoa, ISGF**: el importe del mínimo exento **no aparece escrito** en la NF 3/2023; se deduce de la
  remisión del art. 9 al capítulo V de la NF 2/2018 (700.000 €). La remisión es clara, pero la cifra no
  está confirmada en el texto del propio ISGF.
- **Álava, ISGF**: redacción vigente en 2025 (el texto leído es el BOTHA de 2023 sin notas de
  reforma).

## 8. Resumen de estados (unidades de inventario)

| Estado | Unidades |
|---|---|
| FORMALIZADO | 8 |
| PARCIAL | 11 |
| FALTA | 118 |
| NO FORMALIZABLE | 0 |
| FUERA DE ALCANCE 2025 (anotado) | 4 |

Total de unidades de inventario con estado: 137. «Fuera de alcance 2025» (no cuentan como unidad de inventario):
OF 51/2026 de Bizkaia (ITPAJD), BOTHA 45/2026 y 122/2026 de Álava (IP), y la escala navarra del IP
para 2026 que ya figura en el texto consolidado.
