# s3c — ITP y AJD 2025 de ocho comunidades de régimen común

Inventario de cobertura del **ejercicio 2025** del Impuesto sobre Transmisiones Patrimoniales y Actos
Jurídicos Documentados en **Andalucía, Aragón, Principado de Asturias, Illes Balears, Canarias,
Cantabria, Castilla-La Mancha y Castilla y León**: tipo general de TPO de inmuebles, tipos reducidos por
colectivo o destino, tipos de TPO de bienes muebles y vehículos, constitución de derechos reales,
concesiones, arrendamientos, tipos de AJD notarial (general y reducidos), bonificaciones y deducciones
en cuota, exenciones propias, plazos de presentación y pago, y reglas de valor de referencia y
comprobación.

Fecha del inventario: 2026-12-09. Autor: agente s3c. Solo lectura del repo; los dos ficheros de
salida son este y `s3c.json`.

## Cómo se ha fijado el texto vigente en 2025

El texto consolidado del BOE sirve **el texto de hoy**, no el de 2025: la vista
`https://www.boe.es/buscar/act.php?id=<ID>&tn=1&p=<AAAAMMDD>` devuelve la redacción cuya última
modificación se publicó en esa fecha, y no una fecha cualquiera —con un `p` que no es una de las
versiones listadas, el BOE devuelve silenciosamente el texto actual—. Cada norma se ha descargado en
**dos** redacciones cuando la última modificación publicada en 2025 entra en vigor en 2026: la que rige
en 2025 y la de 2026, y se ha comprobado la nota «Última actualización, publicada el …, en vigor a
partir del …» del bloque de cada artículo.

| Clave | Norma | ID BOE | `fecha_actualizacion` | Redacción usada para 2025 |
|---|---|---|---|---|
| `AND` | Ley 5/2021, de 20 de octubre, de Tributos Cedidos de Andalucía | `BOE-A-2021-17915` | 2026-01-16T09:29:45Z | `p=20241230` |
| `ARA` | Decreto Legislativo 1/2005, de 26 de septiembre, texto refundido de tributos cedidos de Aragón | `BOA-d-2005-90006` | 2025-07-17T10:40:01Z | `p=20250707` |
| `AST` | Decreto Legislativo 2/2014, de 22 de octubre, texto refundido de tributos cedidos del Principado de Asturias | `BOE-A-2015-945` | 2026-02-09T12:51:35Z | `p=20251202` |
| `IB` | Decreto Legislativo 1/2014, de 6 de junio, texto refundido de tributos cedidos de Illes Balears | `BOE-A-2014-6925` | 2026-07-24T10:57:01Z | `p=20250724` |
| `CAN` | Decreto Legislativo 1/2009, de 21 de abril, texto refundido de tributos cedidos de Canarias | `BOC-j-2009-90008` | 2026-08-14T07:13:14Z | `p=20251229` |
| `CANT` | Decreto Legislativo 62/2008, de 19 de junio, texto refundido de medidas fiscales de Cantabria | `BOCT-c-2008-90028` | 2026-05-14T11:27:22Z | `p=20241230` |
| `CLM` | Ley 8/2013, de 21 de noviembre, de Medidas Tributarias de Castilla-La Mancha | `BOE-A-2014-1368` | 2026-11-10T13:37:10Z | `p=20230131` |
| `CYL` | Decreto Legislativo 1/2013, de 12 de septiembre, texto refundido de tributos propios y cedidos de Castilla y León | `BOCL-h-2013-90254` | 2024-07-17T10:56:30Z | `p=20240514` |

Las ocho normas se descargaron en esta sesión: HTTP 200, texto completo convertido a texto plano y
leído artículo por artículo. No hay ninguna cifra marcada `SIN VERIFICAR` en las ocho comunidades.

Las cuentas por comunidad y estado están en la sección «Resumen».

## Normas posteriores al ejercicio: FUERA DE ALCANCE 2025

Se han localizado seis reformas que **no** rigen en el ejercicio inventariado y que el código, en tres
casos, modela como si rigieran. Se anotan aquí para que no se confundan con el texto de 2025.

| # | Norma | Qué cambia | Entrada en vigor | Estado |
|---|---|---|---|---|
| 1 | Ley 8/2025, de 22 de diciembre, de presupuesto de Andalucía (`BOE-A-2026-945`) | arts. 43.1.c), 44 y 50.1.c): la discapacidad se extiende a cualquier miembro del núcleo familiar | 1-1-2026 | FUERA DE ALCANCE 2025 |
| 2 | Ley 5/2025, de 31 de diciembre, del Principado de Asturias (`BOE-A-2026-2888`) | rúbrica y art. 32 bis.1 (zonas rurales «en crisis demográfica», remisión al Decreto 83/2025) y derogación del art. 31 | 1-1-2026 | FUERA DE ALCANCE 2025 |
| 3 | Ley 4/2026, de 11 de junio, de Illes Balears (`BOE-A-2026-15579`) | art. 17 nuevo (1 % de la primera vivienda habitual y 0,5 % por colectivos) y art. 10.d).3.ª al 115 % del importe de la orden | 14-6-2026 | FUERA DE ALCANCE 2025 |
| 4 | Ley 5/2026, de 28 de abril, de Cantabria | art. 9 (escala del 4 % hasta 300.000 €, jóvenes menores de 40 años) y art. 13.9 | 2026 | FUERA DE ALCANCE 2025 |
| 5 | Ley 1/2026, de 26 de marzo, de Castilla-La Mancha | arts. 19.2, 19.6, 19.9 y 21.2: tope de 240.000 € y tipo del 3 % para menores de 36 años | 2026 | FUERA DE ALCANCE 2025 |
| 6 | Aragón, Canarias y Castilla y León | no se ha localizado ninguna reforma posterior con efectos en el ITP o el AJD de 2025 en el texto consolidado; la última que alcanza a 2025 es la Ley 3/2025 de Aragón (art. 122-11) y la Ley 9/2025 de Canarias (con efectos 1-1-2025) | — | FUERA DE ALCANCE 2025 |

## Resumen

**222 unidades**: 216 instrumentos de las ocho comunidades y 6 normas posteriores al ejercicio.

| Estado | Unidades | % del total |
|---|---:|---:|
| FORMALIZADO | 35 | 15,8 % |
| PARCIAL | 30 | 13,5 % |
| FALTA | 123 | 55,4 % |
| NO FORMALIZABLE | 28 | 12,6 % |
| FUERA DE ALCANCE 2025 | 6 | 2,7 % |
| **Total** | **222** | **100 %** |

| Comunidad | Unidades | FORMALIZADO | PARCIAL | FALTA | NO FORMALIZABLE |
|---|---:|---:|---:|---:|---:|
| Andalucía | 33 | 14 | 3 | 14 | 2 |
| Aragón | 30 | 2 | 1 | 21 | 6 |
| Principado de Asturias | 26 | 4 | 4 | 14 | 4 |
| Illes Balears | 33 | 3 | 6 | 21 | 3 |
| Canarias | 23 | 3 | 5 | 13 | 2 |
| Cantabria | 24 | 4 | 4 | 12 | 4 |
| Castilla-La Mancha | 21 | 1 | 4 | 13 | 3 |
| Castilla y León | 26 | 4 | 3 | 15 | 4 |

La capa modelada —`ITPAJDAutonomico.lean` para Andalucía e `ITPAJDAutonomicoResto.lean` para las otras
siete— cubre bien los **tipos generales de inmuebles** y los de **AJD notarial** de las ocho comunidades
(14 de los 35 FORMALIZADO son andaluces porque su ley tiene el catálogo más granular de tipos reducidos).
Lo que falta es sistemático y común a las ocho:

1. **Todo el TPO que no sea de inmuebles**: bienes muebles, vehículos por cilindrada o etiqueta
   ambiental, concesiones, opciones de compra y arrendamientos. El motor estatal aplica el supletorio del
   art. 11.1 LITPAJD y las normas autonómicas casi nunca coinciden (Canarias 5,5 %, Castilla y León 5 %,
   Aragón cuotas fijas de 0 a 30 €, Baleares 0 % para ciclomotores y cero emisiones y 2 % para ECO).
2. **Las bonificaciones y deducciones en cuota**, que no son tipos y por eso quedaron fuera del registro:
   son las que producen cuota cero (Baleares art. 14 quater, Canarias art. 35 y 35-bis, Aragón arts. 121-7,
   121-8 y 121-10, Castilla y León art. 27, Castilla-La Mancha arts. 23 y 24).
3. **Los requisitos no cuantitativos** de los tipos reducidos que ya están modelados: límites de renta
   (Canarias 46.455 €, Castilla y León 31.500 €), número de viviendas en propiedad (Canarias, Andalucía,
   Baleares), financiación hipotecaria (Castilla-La Mancha) y prorrateo entre copropietarios (Andalucía,
   Cantabria, Castilla y León).
4. **Los plazos** de presentación, que solo Canarias y Andalucía fijan (un mes y dos meses desde el
   devengo) y que en las otras seis remiten a los 30 días hábiles del art. 66 del RD 828/1995.
5. **Los regímenes de valor**: solo Andalucía (arts. 61 y 62) y Baleares (DA tercera) tienen regla propia de
   valor de referencia; el resto se remite al art. 10.2 LITPAJD que el motor estatal ya aplica.

Las **78 tareas atómicas** que cubren lo que falta están en `s3c.json`: una tarea por artículo o grupo
de apartados afín, sin solapes, con fichero destino nuevo por comunidad y con dos casos concretos con
cifras —uno que cumple y otro que no— en cada descripción. 22 son de prioridad alta, 40 media y 16 baja;
44 de tamaño S y 34 de tamaño M. En los ficheros nuevos debe definirse un registro
`ParametrosITPAJDAutonomico` propio (por ejemplo `andaluciaAmpliada`) en lugar de editar los módulos
compartidos `ITPAJDAutonomico` e `ITPAJDAutonomicoResto`, que son los que hoy tienen las cifras que hay
que corregir.

No hay ninguna **cifra de tipo** sin verificar: las 216 unidades se leyeron del texto consolidado del BOE
en la redacción vigente en 2025 y cada una cita su artículo. Las ocho marcas `SIN VERIFICAR` que hay son
de tres clases y están anotadas en su comunidad: **datos externos** a la norma (listas de municipios de
despoblación de Asturias, Cantabria, Castilla-La Mancha y Castilla y León, e importes de la orden balear
de la DA quinta), **datos del modelo** que el texto no escribe (el tope de 200.000 € de los tipos de AJD
canarios) y **observaciones de magnitud** (que Aragón fija cuotas de 0 € en vehículos antiguos y que el
requisito andaluz del art. 43.1.c) es el de 2025 y no el de 2026). Hay además **catorce
DISCREPANCIAS** con cifra o tipo equivocados, seis de ellas ya marcadas en la columna de estado, todas con el caso numérico que las separa, y son las que
deben corregirse antes que cualquier formalización nueva.

## Andalucía

Norma: **Ley 5/2021, de 20 de octubre, de Tributos Cedidos de la Comunidad Autónoma de Andalucía**
(`AND`, `BOE-A-2021-17915`). Título II, capítulo I (arts. 41 a 51), más los arts. 2 y 61 a 70.
Redacción de 2025: `https://www.boe.es/buscar/act.php?id=BOE-A-2021-17915&tn=1&p=20241230`.

**Vigencia.** La versión `p=20251231` incorpora la Ley 8/2025, de 22 de diciembre, de Presupuesto para
2026 (`BOE-A-2026-945`), y las notas del texto consolidado dicen expresamente «en vigor a partir del
01/01/2026» en los bloques de los arts. 43, 44 y 50. Por tanto **no alcanza a 2025**: sus cambios
(art. 43.1.c y 50.1.c, que extienden la discapacidad a cualquier miembro del núcleo familiar, y el
art. 44) quedan `FUERA DE ALCANCE 2025`. A diferencia del IRPF andaluz, donde la misma ley tiene
efectos retroactivos a 1-1-2025, aquí la entrada en vigor es ordinaria.

| # | Instrumento | Estado | Ubicación en el repo | Fuente |
|---|---|---|---|---|
| 1 | art. 41: tipo general de TPO de inmuebles y de constitución y cesión de derechos reales (excepto garantía) del **7 %** | FORMALIZADO | `ITPAJDAutonomico.lean:762` (`tipoGeneralTPO := .fijo 700`) | `…&p=20241230`, art. 41 |
| 2 | art. 42: tipo del **0,3 %** en arrendamientos | FALTA | — (el motor estatal liquida la escala del art. 12.1 LITPAJD) | art. 42 |
| 3 | art. 43.1.a: **6 %** si el inmueble es vivienda habitual y su valor no pasa de **150.000 €** | FORMALIZADO | `ITPAJDAutonomico.lean:762` (`.viviendaHabitual`, `.fijo 600`, tope 150.000 €) | art. 43.1.a |
| 4 | art. 43.1.b: **3,5 %** para el adquirente **menor de 35 años**, vivienda habitual, ≤ 150.000 € | FORMALIZADO | ídem (`.joven`, `.fijo 350`, `edadMaximaDelAdquirente := some 35`) | art. 43.1.b |
| 5 | art. 43.1.c: **3,5 %** si el adquirente (o, desde 2026, alguien de su núcleo familiar) tiene la consideración de persona con discapacidad, ≤ 250.000 € | FORMALIZADO | ídem (`.discapacidad`, `.fijo 350`, tope 250.000 €) | art. 43.1.c |
| 6 | art. 43.1.d: **3,5 %** para miembros de **familia numerosa**, ≤ 250.000 € | FORMALIZADO | ídem (`.familiaNumerosa`, `.fijo 350`, tope 250.000 €) | art. 43.1.d |
| 7 | art. 43.1.e: **3,5 %** para **víctimas de violencia doméstica**, ≤ 150.000 € | FORMALIZADO | ídem (`.victimaDeViolencia`, `.fijo 350`, tope 150.000 €) | art. 43.1.e |
| 8 | art. 43.1.f: **3,5 %** para **víctimas del terrorismo o personas afectadas**, vivienda habitual, ≤ 150.000 € | FALTA | — la lista `tiposReducidosViviendaHabitual` de Andalucía no tiene entrada `.victimaDeTerrorismo` | art. 43.1.f |
| 9 | art. 43.1.g: **3,5 %** si el inmueble radica en un **municipio con problemas de despoblación** (art. 8), vivienda habitual, ≤ 150.000 € | FALTA | — sí existe el colectivo `.municipioConDespoblacion`, pero solo se usa en la lista de AJD | art. 43.1.g |
| 10 | art. 43.2: el valor se toma «correspondiente al **100 % del pleno dominio**»; en adquisiciones por varios titulares el tipo reducido se aplica **a la parte proporcional** de la base; en matrimonios y parejas de hecho **basta que lo cumpla uno** | PARCIAL | `ITPAJDAutonomico.lean:762` aplica el tipo reducido a **toda** la base del hecho gravado, sin prorrateo por cuota de participación ni regla del cónyuge | art. 43.2 |
| 11 | art. 43.3: con una o dos plazas de garaje o anejos adquiridos conjuntamente, el tope se comprueba sobre la **suma** del valor de vivienda y anejos | FALTA | — el hecho gravado no declara anejos | art. 43.3 |
| 12 | art. 44: **2 %** a la adquisición de vivienda (con anejos) para **reventa** por persona que ejerza actividad inmobiliaria, valor ≤ 500.000 € | FALTA | — citado como no formalizado en el docstring de `ITPAJDAutonomicoResto` | art. 44 |
| 13 | art. 45: **1 %** en operaciones en que participen **sociedades de garantía recíproca** o sociedades públicas de garantía (garantía ≥ 50 % del precio) | FALTA | — | art. 45 |
| 14 | art. 46: **1 %** para vehículos «0 emisiones», bicicletas y de pedaleo asistido, vehículos de movilidad personal y embarcaciones eléctricas o de energía solar y eólica | FALTA | — el motor estatal no escala por tipo de propulsión | art. 46 |
| 15 | art. 47: **8 %** para turismos y todoterreno de **más de 15 CV fiscales**, embarcaciones de recreo de **más de 8 m** de eslora, objetos de arte y antigüedades (Ley 19/1991) | FALTA | — | art. 47 |
| 16 | art. 48: **bonificación del 100 %** de la cuota de TPO en la constitución y en el ejercicio de la opción de compra de los arrendamientos vinculados a dación en pago de vivienda habitual | FALTA | — | art. 48 |
| 17 | art. 49: AJD de documentos notariales, tipo general del **1,2 %** | FORMALIZADO | `ITPAJDAutonomico.lean:762` (`tipoGeneralAJD := 120`) | art. 49 |
| 18 | art. 50.1.a: AJD del **1 %** para vivienda habitual ≤ 150.000 € | FORMALIZADO | ídem (`.viviendaHabitual`, `.fijo 100`) | art. 50.1.a |
| 19 | art. 50.1.b: AJD del **0,3 %** para menores de 35 años, ≤ 150.000 € | FORMALIZADO | ídem (`.joven`, `.fijo 30`) | art. 50.1.b |
| 20 | art. 50.1.c: AJD del **0,1 %** para personas con discapacidad, ≤ 250.000 € | FORMALIZADO | ídem (`.discapacidad`, `.fijo 10`) | art. 50.1.c |
| 21 | art. 50.1.d: AJD del **0,1 %** para familias numerosas, ≤ 250.000 € | FORMALIZADO | ídem (`.familiaNumerosa`, `.fijo 10`) | art. 50.1.d |
| 22 | art. 50.1.e: AJD del **0,3 %** para víctimas de violencia doméstica, ≤ 150.000 € | FORMALIZADO | ídem (`.victimaDeViolencia`, `.fijo 30`) | art. 50.1.e |
| 23 | art. 50.1.f: AJD del **0,3 %** para víctimas del terrorismo, ≤ 150.000 € | FORMALIZADO | ídem (`.victimaDeTerrorismo`, `.fijo 30`) | art. 50.1.f |
| 24 | art. 50.1.g: AJD del **0,3 %** en municipios con problemas de despoblación, ≤ 150.000 € | FORMALIZADO | ídem (`.municipioConDespoblacion`, `.fijo 30`) | art. 50.1.g |
| 25 | art. 50.2: remisión al art. 30 LITPAJD para el cómputo del valor | PARCIAL | la base es la del motor estatal (`TransmisionesYActosJuridicos`), que ya aplica el art. 30 LITPAJD | art. 50.2 |
| 26 | art. 51: AJD del **0,1 %** en operaciones con sociedades de garantía recíproca | FALTA | — | art. 51 |
| 27 | arts. 61 y 62: comprobación de valores por la Agencia Tributaria de Andalucía con los medios del art. 57 LGT, **salvo** que la base sea el valor de referencia del Catastro o el declarado si es mayor (arts. 10.2 y 46 LITPAJD), y valoración vinculante en tres meses | PARCIAL | el criterio está en `Criterios.elTopeDeValorDelTipoReducidoSeCompruebaSobreLaBase` y el motor estatal ya toma el mayor de valor de referencia y precio (`ITPAJDAutonomico.lean:170-178`); no se modela el procedimiento ni la vinculación | arts. 61 y 62 |
| 28 | art. 66: autoliquidación complementaria en **un mes** si se pierde el beneficio fiscal | FALTA | — | art. 66 |
| 29 | art. 68: plazo de **dos meses** desde el devengo para presentar y pagar (ITP y AJD incluidos, art. 69) | FALTA | — | arts. 68 y 69 |
| 30 | art. 70: obligación formal de los empresarios de compraventa de metales preciosos y bienes muebles usados, con autoliquidación mensual acumulada | FALTA | — | art. 70 |
| 31 | art. 2: concepto autonómico de **vivienda habitual** —ocupación efectiva y permanente en plazo no superior a doce meses— al que remiten los tipos reducidos | FALTA | el hecho gravado lleva el destino ya calificado (`HechoGravado.viviendaHabitual`) | art. 2 |
| 32 | Exenciones propias en TPO y AJD | NO FORMALIZABLE | — | se comprobó que los arts. 41 a 51 no contienen ninguna exención propia; rigen las del art. 45 LITPAJD |
| 33 | Gravamen especial autónomo | NO FORMALIZABLE | — | no aparece la expresión «gravamen especial» en la ley |

Discrepancias y huecos de Andalucía:

* **DISCREPANCIA (omisión).** El docstring de `andalucia` (`ITPAJDAutonomico.lean:736-761`) describe el
  art. 43 como «150.000 € para el 6 por 100 de la vivienda habitual, para los menores de 35 años y para
  las víctimas de violencia, y 250.000 € para las personas con discapacidad y las familias numerosas»,
  y omite las letras f) y g) —víctimas del terrorismo y municipios con problemas de despoblación—, que
  el texto oficial reconoce con el mismo 3,5 % y el mismo tope de 150.000 €.
* **SIN VERIFICAR (menor).** La cuantía del tope de la letra c) en 2025 es 250.000 €, pero el requisito
  subjetivo es distinto del de 2026: en 2025 lo cumple «el adquirente» y no «el adquirente o alguna
  otra persona integrante de su núcleo familiar». El código modela la versión de 2025 (un solo
  adquirente) porque el campo `colectivo` es único, y así debe seguir para el ejercicio 2025.

## Aragón

Norma: **Decreto Legislativo 1/2005, de 26 de septiembre**, por el que se aprueba el texto refundido de
las disposiciones dictadas por la Comunidad Autónoma de Aragón en materia de tributos cedidos (`ARA`,
`BOA-d-2005-90006`). Capítulo II del título II (arts. 121-1 a 123-5). Redacción de 2025:
`https://www.boe.es/buscar/act.php?id=BOA-d-2005-90006&tn=1&p=20250707`. La última modificación que
alcanza a 2025 es la Ley 3/2025, de 27 de junio (art. 122-11, en vigor desde el 8-7-2025).

| # | Instrumento | Estado | Ubicación en el repo | Fuente |
|---|---|---|---|---|
| 1 | art. 121-1: escala **8 %, 8,5 %, 9 %, 9,5 % y 10 %** por tramos de 400.000 / 450.000 / 500.000 / 750.000 € para inmuebles y derechos reales (excepto garantía), con cuota íntegra acumulada escrita en la tabla (32.000; 36.250; 40.750; 64.500) | FORMALIZADO | `ITPAJDAutonomicoResto.lean:330` (`.escala` de 800/850/900/950/1000) | art. 121-1 |
| 2 | art. 121-1, párrafo final: «los tipos (…) se aplicarán sobre la base liquidable **en la misma proporción** que sobre el valor del bien» (transmisión de cuota indivisa) | PARCIAL | ídem: la escala se aplica a la base del hecho gravado, no al tipo medio sobre el valor íntegro | art. 121-1, último párrafo |
| 3 | art. 121-2: **concesiones administrativas** y actos asimilados (constitución y ulterior transmisión) al tipo general de operaciones inmobiliarias | FALTA | — el motor estatal aplica a las concesiones el tipo de la LITPAJD, no la escala autonómica | art. 121-2 |
| 4 | art. 121-3: **3 %** a la transmisión de inmuebles con exención de IVA de los núms. 20.º y 22.º del art. 20.Uno, con adquirente empresario con derecho a deducir y **sin** renuncia a la exención | FALTA | — | art. 121-3 |
| 5 | art. 121-4: **bonificación del 12,5 %** de la cuota íntegra de TPO a menores de 35 años, personas con discapacidad ≥ 65 % y mujeres víctimas de violencia de género, si el valor real no pasa de **100.000 €** | FALTA | — citada como no formalizada en `ITPAJDAutonomicoResto.lean:56-70` | art. 121-4 |
| 6 | art. 121-5: **bonificación del 50 %** de la cuota íntegra de TPO a familias numerosas, con venta de la vivienda anterior entre los dos años anteriores y los cuatro posteriores | FALTA | — | art. 121-5 |
| 7 | art. 121-6: **cuotas fijas por cilindrada y antigüedad** en la adquisición de vehículos: **0 €** con más de 10 años y cilindrada ≤ 1.000 cc; **20 €** con más de 10 años y 1.000-1.500 cc; **30 €** con más de 10 años y 1.500-2.000 cc; el resto, al 4 % de bienes muebles del art. 11.1.a LITPAJD | FALTA | — el motor estatal aplica el 4 % a todos los vehículos | art. 121-6 |
| 8 | art. 121-7: **bonificación del 100 %** de la cuota de TPO de los arrendamientos de inmuebles destinados a vivienda del sujeto pasivo con renta anual ≤ **9.000 €**, y de las fincas rústicas con el mismo límite | FALTA | — | art. 121-7 |
| 9 | art. 121-8: **bonificación del 100 %** de la cuota de TPO en la cesión total o parcial a un tercero de derechos sobre VPO en construcción antes de la calificación definitiva | FALTA | — | art. 121-8 |
| 10 | art. 121-9 | NO FORMALIZABLE | — | sin contenido desde la Ley 10/2015 |
| 11 | art. 121-10: **bonificación del 100 %** de la cuota de TPO en la dación en pago de la vivienda habitual, en la constitución de la opción de compra del arrendamiento vinculado y en su ejecución | FALTA | — | art. 121-10 |
| 12 | art. 121-11: **1 %** a la adquisición de inmuebles afectos al inicio de una actividad económica, con valor catastral < 150.000 €, un trabajador a jornada completa y mantenimiento de cinco años | FALTA | — | art. 121-11 |
| 13 | arts. 121-12 y 121-13 (inundaciones) | NO FORMALIZABLE | — | derogados por la Ley 17/2023, de 22 de diciembre |
| 14 | art. 122-1: AJD de documentos notariales, tipo general del **1,5 %** | FORMALIZADO | `ITPAJDAutonomicoResto.lean:330` (`tipoGeneralAJD := 150`) | art. 122-1 |
| 15 | art. 122-2: **2 %** en las primeras copias de escrituras de transmisión de inmuebles con **renuncia** a la exención del IVA | FALTA | — citado como no formalizado en `ITPAJDAutonomicoResto.lean:200` | art. 122-2 |
| 16 | art. 122-3: **bonificación del 60 %** de la cuota de AJD a familias numerosas que adquieran su vivienda habitual, con la venta de la anterior en el mismo plazo del art. 121-5 | FALTA | — | art. 122-3 |
| 17 | art. 122-4: **0,1 %** en la constitución y modificación de derechos reales de garantía a favor de una sociedad de garantía recíproca con domicilio social en Aragón | FALTA | — | art. 122-4 |
| 18 | art. 122-5: **0,5 %** en los préstamos hipotecarios que financien **actuaciones protegidas de rehabilitación** | FALTA | — | art. 122-5 |
| 19 | art. 122-6: **bonificación del 100 %** de la cuota de documentos notariales en la novación modificativa no exenta de préstamos y créditos hipotecarios del art. 4.2 de la Ley 2/1994 | FALTA | — | art. 122-6 |
| 20 | art. 122-7: **bonificación del 50 %** de la cuota de documentos notariales en préstamos a microempresas con residencia fiscal en Aragón y el 50 % destinado a inmovilizado material | FALTA | — | art. 122-7 |
| 21 | art. 122-8: **0,1 %** en los préstamos hipotecarios para eliminación de barreras arquitectónicas y adaptación funcional de la vivienda habitual de personas con discapacidad ≥ 65 % | FALTA | — | art. 122-8 |
| 22 | art. 122-9 (inundaciones, AJD) | NO FORMALIZABLE | — | derogado por la Ley 17/2023 |
| 23 | art. 122-10: **bonificación del 30 %** de la cuota íntegra de AJD a menores de 35 años, personas con discapacidad ≥ 65 % y mujeres víctimas de violencia de género, valor real ≤ **100.000 €** | FALTA | — | art. 122-10 |
| 24 | art. 122-11: **bonificación del 75 %** de la cuota de documentos notariales en los **pactos sucesorios para después de los días** (Ley 3/2025, en vigor desde el 8-7-2025) | FALTA | — | art. 122-11 |
| 25 | art. 123-1: lugar y forma de presentación de las autoliquidaciones (servicios provinciales y oficinas liquidadoras) | FALTA | — | art. 123-1 |
| 26 | art. 123-2: **no hay obligación de autoliquidar** las adquisiciones de vehículos con cuota cero del art. 121-6.1.a), y basta validación mecánica del pago en las de cuota fija de 20 y 30 € | FALTA | — | art. 123-2 |
| 27 | art. 123-5: autoliquidación mensual acumulada de los empresarios de compraventa de bienes muebles y metales preciosos | FALTA | — | art. 123-5 |
| 28 | Plazo de presentación propio | NO FORMALIZABLE | — | la norma aragonesa no fija plazo; rige el de **30 días hábiles** del art. 66 del RD 828/1995 |
| 29 | Exenciones propias en TPO y AJD | NO FORMALIZABLE | — | los arts. 121-1 a 123-5 no contienen exenciones propias; rigen las del art. 45 LITPAJD |
| 30 | Gravamen especial autónomo | NO FORMALIZABLE | — | no aparece la expresión en la norma |

Discrepancias y huecos de Aragón:

* **DISCREPANCIA (omisión en la lista).** El apartado «No formalizado» del módulo enumera las
  bonificaciones aragonesas de los arts. 121-4, 121-5, 121-8, 122-3 y 122-10, pero **no** las de los
  arts. 121-7 (100 % en arrendamientos con renta ≤ 9.000 €), 121-10 (100 % en la dación en pago y en la
  opción de compra vinculada), 122-6 (100 % en la novación hipotecaria) y 122-7 (50 % en préstamos a
  microempresas), que son bonificaciones del mismo rango y también quedan fuera del modelo.
* **SIN VERIFICAR (magnitud no declarada).** El art. 121-6 no es solo un tipo: fija **cuotas** de 0, 20 y
  30 € que llegan a anular el impuesto en vehículos de más de diez años, y el art. 123-2 dispensa de
  autoliquidar cuando la cuota es cero. El módulo engloba los vehículos en «los tipos de TPO distintos
  del de inmuebles no formalizados» sin advertir que la cuota puede ser **0 €**.

## Principado de Asturias

Norma: **Decreto Legislativo 2/2014, de 22 de octubre**, por el que se aprueba el texto refundido de las
disposiciones legales del Principado de Asturias en materia de tributos cedidos por el Estado (`AST`,
`BOE-A-2015-945`). Capítulo IV (arts. 25 a 39) y arts. 51 a 53. Redacción de 2025:
`https://www.boe.es/buscar/act.php?id=BOE-A-2015-945&tn=1&p=20251202`.

**Vigencia.** La Ley 5/2025, de 31 de diciembre (`BOE-A-2026-2888`), modifica la rúbrica y el apartado 1
del art. 32 bis y **deroga el art. 31**, con nota «en vigor a partir del 01/01/2026»: queda
`FUERA DE ALCANCE 2025`. En cambio, el art. 31 bis (**gran tenedor**, 20 %) lo añadió la Ley 3/2025, de
19 de noviembre, «en vigor a partir del 03/12/2025», y **sí se aplica a los devengos de diciembre de
2025**.

| # | Instrumento | Estado | Ubicación en el repo | Fuente |
|---|---|---|---|---|
| 1 | art. 26: tarifa por escalón de valor — **8 %** hasta 300.000 €, **9 %** de 300.000,01 a 500.000 € y **10 %** por encima— aplicada «al valor íntegro del bien» | FORMALIZADO | `ITPAJDAutonomicoResto.lean:371` (`.tipoPorTramo` de 800/900/1000) | art. 26 |
| 2 | art. 26: el tipo se toma del **valor íntegro** aunque la transmisión no sea de la totalidad | PARCIAL | ídem: la tarifa se aplica a la base liquidable, como el propio docstring declara en «Simplificaciones» | art. 26 |
| 3 | art. 27: **3 %** a la **segunda o ulterior** transmisión de VPO del Principado (y derechos reales, excepto garantía) que vaya a ser vivienda habitual, con los requisitos de precio máximo y de no ser titular de más de una vivienda | PARCIAL | `ITPAJDAutonomicoResto.lean:371` (`.viviendaDeProteccionOficial`, `.fijo 300`): falta el carácter de segunda o ulterior transmisión y el requisito de número de viviendas | art. 27.1 |
| 4 | art. 27.2: concepto de vivienda habitual con ocupación en **seis meses** y residencia de tres años, con las tres excepciones | FALTA | — | art. 27.2 |
| 5 | art. 28: **3 %** a los inmuebles incluidos en la transmisión global de empresa individual o negocio profesional entre empleador y empleado o familiares hasta el tercer grado, con permanencia de diez años | FALTA | — | art. 28 |
| 6 | art. 29: **2 %** a la transmisión de inmuebles con exención de IVA de los núms. 20.º, 21.º y 22.º del art. 20.Uno sin renuncia | FALTA | — | art. 29 |
| 7 | art. 30: **3 %** a la parte no reducida de la base en la transmisión de **explotación agraria prioritaria** (Ley 19/1995) | FALTA | — | art. 30 |
| 8 | art. 31: **3 %** a la segunda o ulterior transmisión de vivienda a empresa inmobiliaria destinada a arrendamiento de vivienda habitual (derogado con efectos 2026, vigente en 2025) | FALTA | — | art. 31 |
| 9 | art. 31 bis: **20 %** a la adquisición de vivienda por **gran tenedor** (> 10 inmuebles, o > 5 en zona de mercado residencial tensionado) y a la de **edificios enteros** de viviendas de uso turístico, con las exenciones subjetivas del apartado 4 | FALTA | — | art. 31 bis (Ley 3/2025) |
| 10 | art. 32.a: **4 %** a la transmisión de **bienes muebles y semovientes** y a los derechos reales sobre ellos (excepto garantía) | FALTA | — el motor estatal aplica el 4 % del art. 11.1.a LITPAJD, que coincide, pero no se cita la norma autonómica | art. 32.a |
| 11 | art. 32.b: **8 %** a turismos y todoterreno de **más de 15 CV fiscales**, embarcaciones de recreo de más de 8 m y objetos de arte y antigüedades | FALTA | — | art. 32.b |
| 12 | art. 32 bis: **4 %** hasta 150.000 € y **6 %** por encima en la vivienda habitual de menores de 35 años, familias numerosas, familias monoparentales y mujeres víctimas de violencia de género, y en la segunda o ulterior transmisión de vivienda en zonas rurales en riesgo de despoblación | FORMALIZADO | `ITPAJDAutonomicoResto.lean:371` (`.tipoPorTramo` de 400/600 para `.joven`, `.familiaNumerosa`, `.familiaMonoparental`, `.victimaDeViolencia` y `.municipioConDespoblacion`) | art. 32 bis |
| 13 | art. 32 bis: solo las **segundas o ulteriores** transmisiones de las zonas rurales acceden al 4/6 % | PARCIAL | ídem: declarado en «Simplificaciones» del módulo; el modelo aplica el tipo a cualquier adquisición de `.municipioConDespoblacion` | art. 32 bis.1 |
| 14 | art. 33: remisión a los tipos del art. 31.2 LITPAJD para AJD | FORMALIZADO | `ITPAJDAutonomicoResto.lean:371` | art. 33 |
| 15 | art. 34: AJD de documentos notariales, tipo general del **1,2 %** | FORMALIZADO | ídem (`tipoGeneralAJD := 120`) | art. 34 |
| 16 | art. 34 bis: **1,5 %** a las escrituras de **préstamos con garantía hipotecaria** | FALTA | — citado como no formalizado en `ITPAJDAutonomicoResto.lean:203` | art. 34 bis |
| 17 | art. 35: **0,3 %** a la adquisición de vivienda habitual de protección pública por **beneficiarios de ayudas económicas** del Estado o del Principado, cuando no goce de la exención del art. 45 LITPAJD | PARCIAL | `ITPAJDAutonomicoResto.lean:371` (`.viviendaDeProteccionOficial`, `.fijo 30`): no se comprueba la percepción de ayudas económicas ni la ausencia de exención | art. 35 |
| 18 | art. 36: **1,5 %** a las escrituras de transmisión con **renuncia** a la exención del IVA | FALTA | — | art. 36 |
| 19 | art. 37: **0,3 %** a la declaración de obra nueva y a la división horizontal de edificios destinados a viviendas en alquiler de vivienda habitual, con pérdida del beneficio si en diez años se incumplen las letras a) a e) | FALTA | — | art. 37 |
| 20 | art. 38: **0,3 %** a la segunda o ulterior transmisión de vivienda a empresa inmobiliaria destinada a arrendamiento | FALTA | — | art. 38 |
| 21 | art. 39: **0,1 %** a la constitución y cancelación de derechos reales de garantía a favor de una sociedad de garantía recíproca con domicilio social en Asturias | FALTA | — | art. 39 |
| 22 | arts. 51 a 53: presentación telemática, obligaciones formales de notarios y registradores y de las entidades de subasta | FALTA | — | arts. 51-53 |
| 23 | Plazo de presentación y pago propio | NO FORMALIZABLE | — | la norma asturiana no lo fija; rige el de **30 días hábiles** del art. 66 del RD 828/1995 |
| 24 | Comprobación de valores propia y valor de referencia | NO FORMALIZABLE | — | el texto asturiano no regula la comprobación en el ITP; rige el art. 57 LGT y el art. 10.2 LITPAJD |
| 25 | Exenciones propias en TPO y AJD | NO FORMALIZABLE | — | el capítulo IV no contiene exenciones propias; las del art. 44 son del impuesto sobre actividades de juego |
| 26 | Gravamen especial autónomo | NO FORMALIZABLE | — | no aparece la expresión en la norma |

Discrepancias y huecos del Principado de Asturias:

* **DISCREPANCIA (vigencia).** El docstring de `asturias` (`ITPAJDAutonomicoResto.lean:344-370`) describe
  el art. 32 bis «en la redacción de la Ley 5/2025, de 31 de diciembre», que entra en vigor el
  **1-1-2026**, y presenta como vigente una rúbrica («zonas rurales de concejos en riesgo de
  despoblamiento o en crisis demográfica» y remisión al Decreto 83/2025) que **no es la de 2025**. La
  redacción aplicable a 2025 es la anterior, con la rúbrica «zonas rurales en riesgo de despoblación» y
  sin la remisión al Decreto 83/2025. Las cifras 4 % y 6 % con el escalón de 150.000 € coinciden en las
  dos redacciones, de modo que el defecto es de cita y no de cuantía.
* **DISCREPANCIA (omisión).** Ni el registro de Asturias ni el apartado «No formalizado» del módulo
  mencionan el **art. 31 bis** (20 % del gran tenedor y de los edificios de uso turístico), en vigor
  desde el 3-12-2025 y por tanto aplicable a los devengos de diciembre de 2025. Es el tipo más alto del
  ITP español y una omisión con efecto en cuota.
* **SIN VERIFICAR (dato externo).** La lista de concejos en riesgo de despoblamiento del art. 32 bis no
  está en la norma: la fija el Decreto 83/2025 (antes, el Decreto 83/2017). Debe entrar como parámetro.

## Illes Balears

Norma: **Decreto Legislativo 1/2014, de 6 de junio**, por el que se aprueba el texto refundido de las
disposiciones legales de la Comunidad Autónoma de las Illes Balears en materia de tributos cedidos por
el Estado (`IB`, `BOE-A-2014-6925`). Capítulo III (arts. 10 a 19 ter) y disposiciones adicionales
tercera y quinta. Redacción de 2025:
`https://www.boe.es/buscar/act.php?id=BOE-A-2014-6925&tn=1&p=20250724`. Hay copia local de la redacción
consolidada actual en `fuentes/es/BOE-A-2014-6925.md`, que **no** sirve para 2025: recoge la Ley 4/2026.

**Vigencia.** La Ley 4/2026, de 11 de junio (`BOE-A-2026-15579`), sustituye el art. 17 (que pasa a
llamarse «tipos de gravamen reducidos … para determinados colectivos»), cambia el tope del art. 10.d).3.ª
al 115 % del importe de la orden de la DA quinta y añade tipos de AJD del 1 % y el 0,5 %. Todo ello con
nota «en vigor a partir del 14/06/2026»: **fuera del alcance de 2025**.

| # | Instrumento | Estado | Ubicación en el repo | Fuente |
|---|---|---|---|---|
| 1 | art. 10.a): **tarifa de tipo medio** 8 % hasta 400.000 €, 9 % hasta 600.000 €, 10 % hasta 1.000.000 €, 12 % hasta 2.000.000 € y 13 % en adelante, con cuotas íntegras 32.000, 50.000, 90.000 y 210.000 €, y regla de redondeo del tipo medio a dos decimales | PARCIAL | `ITPAJDAutonomicoResto.lean:445` (`.escala` de 800/900/1000/1200/1300): coincide con el tipo medio cuando la base es el valor total y difiere en las cuotas indivisas, como declara el docstring | art. 10.a) |
| 2 | art. 10.b): tarifa propia de las **plazas de garaje** no anexas (o anexas a partir de la tercera): 8 % hasta 30.000 € y 9 % en adelante, con cuota 2.400 € | FALTA | — el registro no distingue garajes | art. 10.b) |
| 3 | art. 10.c): **4 %** si el inmueble es la vivienda habitual del adquirente, valor ≤ **270.151,20 €**, con los requisitos de cuota ≥ 50 % y de no ser titular de otra vivienda | FORMALIZADO | `ITPAJDAutonomicoResto.lean:445` (`.viviendaHabitual`, `.fijo 400`, tope 270.151,20 €) | art. 10.c) |
| 4 | art. 10.d).1.º: **2 %** para el adquirente **menor de 36 años** si es su primera vivienda, con los requisitos de la letra c) | FORMALIZADO | ídem (`.joven`, `.fijo 200`, `edadMaximaDelAdquirente := some 35`) | art. 10.d).1.º |
| 5 | art. 10.d).2.º: **2 %** si el adquirente tiene derecho al **mínimo por discapacidad de ascendientes o descendientes** del IRPF del último periodo declarado | PARCIAL | ídem (`.discapacidad`, `.fijo 200`): el hecho gravado declara «persona con discapacidad» y no el derecho al mínimo por discapacidad de un familiar | art. 10.d).2.º |
| 6 | art. 10.d).3.º: **2 % hasta 270.151,20 € y 8 % en el exceso** para la vivienda habitual inmediatamente anterior de los padres que convivan con hijos de **familia numerosa o monoparental**, con tope de **350.000 €** (y 270.151,20 € para la monoparental de categoría general) | PARCIAL | ídem (`.familiaNumerosa` y `.familiaMonoparental` con `escalaHastaYGeneral (eurosC 270151 20) 200 800`) | art. 10.d).3.º |
| 7 | art. 10.d).3.º: el tope de 2025 es una cifra fija de **350.000 €** | PARCIAL | **DISCREPANCIA.** `ITPAJDAutonomicoResto.lean:413` (`topeBalearDeLasFamilias := eurosC 381638 65`): el código usa el **115 % de la orden de la DA quinta** (= 381.638,65 €), que es la redacción de 2026. En 2025 la DA quinta solo permite subir los 270.151,20 € hasta un **40 %** y el art. 10.d).3.ª fija un tope propio de **350.000 €** | art. 10.d).3.º |
| 8 | art. 11: **3,5 %** a la adquisición de inmuebles que constituyan sede del domicilio fiscal o centro de trabajo de **sociedades o empresas de nueva creación** | FALTA | — citado como no formalizado en `ITPAJDAutonomicoResto.lean:191` | art. 11 |
| 9 | art. 12: **0,5 %** a la transmisión de inmuebles del **Parque Balear de Innovación Tecnológica** | FALTA | — | art. 12 |
| 10 | art. 13: **4 %** en las transmisiones con exención de IVA de los núms. 20.º, 21.º y 22.º del art. 20.Uno cuando el transmitente hace constar que **no renuncia** | FALTA | — | art. 13 |
| 11 | art. 14.1: **0 %** a los **ciclomotores**, sin obligación de autoliquidar | FALTA | — | art. 14.1 |
| 12 | art. 14.2: **8 %** a turismos y todoterreno de **más de 15 CV fiscales** según la orden de precios medios | FALTA | — | art. 14.2 |
| 13 | art. 14.3: **0 %** a los vehículos con distintivo ambiental **cero emisiones** de la DGT | FALTA | — | art. 14.3 |
| 14 | art. 14.4: **2 %** a los vehículos con distintivo ambiental **ECO** | FALTA | — | art. 14.4 |
| 15 | art. 14 bis: **1 %** a la transmisión de **bienes muebles culturales** inscritos en el Catálogo General o en el Registro de Bienes de Interés Cultural | FALTA | — | art. 14 bis |
| 16 | art. 14 ter: **1 %** a la transmisión de **bienes muebles deportivos** afectos a una actividad deportiva durante cinco años | FALTA | — | art. 14 ter |
| 17 | art. 14 quater: **bonificación del 100 %** de la cuota de TPO en la adquisición de la **primera vivienda habitual** por **menores de 30 años** o personas con **discapacidad ≥ 33 %**, valor ≤ 270.151,20 €, con residencia previa de tres años en las islas y el límite de base imponible del IRPF | FALTA | — | art. 14 quater |
| 18 | art. 14 quinquies: **deducción del 100 %** de la cuota de los **excesos de adjudicación** en adquisiciones por causa de muerte de los grupos I, II y III | FALTA | — | art. 14 quinquies |
| 19 | art. 14 sexties: **bonificación del 99 %** en transmisiones y arrendamientos de **terrenos rústicos** no edificables afectos a explotación agraria | FALTA | — | art. 14 sexties |
| 20 | art. 15: AJD de documentos notariales, tipo general del **1,5 %** | FORMALIZADO | `ITPAJDAutonomicoResto.lean:445` (`tipoGeneralAJD := 150`) | art. 15 |
| 21 | art. 16: **0,1 %** a la constitución y cancelación de derechos reales de garantía a favor de una **sociedad de garantía recíproca** con domicilio social en las islas | FALTA | — | art. 16 |
| 22 | art. 17: **1,2 %** a las primeras copias de la transmisión o constitución de derechos reales sobre la **primera vivienda habitual**, valor ≤ 270.151,20 €, con los requisitos de cuota ≥ 50 % y de no ser titular de otra vivienda | PARCIAL | **DISCREPANCIA.** `ITPAJDAutonomicoResto.lean:445` modela en su lugar un tipo del **1 %** para `.viviendaHabitual` y del **0,5 %** para jóvenes, discapacidad y familias: es la redacción de la **Ley 4/2026**, no la de 2025, donde el art. 17 tiene un único tipo del **1,2 %** sin tipos por colectivo | art. 17 |
| 23 | art. 17 bis: **2 %** a los documentos notariales de transmisión o constitución de derechos reales sobre inmuebles de valor ≥ **1.000.000 €** | FALTA | — citado como no formalizado en `ITPAJDAutonomicoResto.lean:210` | art. 17 bis |
| 24 | art. 18: **0,1 %** a las escrituras de **hipotecas unilaterales** a favor de la Administración en garantía de aplazamientos o fraccionamientos | FALTA | — | art. 18 |
| 25 | art. 19: **2,5 %** a los documentos notariales con **renuncia** a la exención del IVA | FALTA | — | art. 19 |
| 26 | art. 19 bis: **0,6 %** a los documentos notariales de bienes culturales | FALTA | — | art. 19 bis |
| 27 | art. 19 ter: **bonificación del 99 %** de la cuota de AJD en escrituras de terrenos rústicos y elementos de explotación agraria | FALTA | — | art. 19 ter |
| 28 | DA quinta: habilitación para **incrementar por orden** el tope de 270.151,20 € **hasta el 40 %** por islas o zonas, con la regla de que el 4 % y el 2 % del art. 10 se aplican a los primeros 270.151,20 € y el exceso al 8 %, el 1,2 % del art. 17 a los primeros 270.151,20 € y el exceso al 1,5 %, y la bonificación del art. 14 quater solo a los primeros 270.151,20 € | FALTA | — el modelo no lleva el tope como parámetro por isla (2026 lo fija en una constante) | DA quinta |
| 29 | DA tercera: las referencias al **valor real** de los arts. 10, 14 quater, 17, 17 bis, 36, 36 bis, 48 y 50 se entienden hechas al **valor de referencia** del Catastro o, en su defecto, al de mercado | PARCIAL | el motor estatal ya toma el mayor entre valor de referencia y precio (`LITPAJD 10.2`); no se modela la remisión expresa ni el caso sin valor de referencia | DA tercera |
| 30 | arts. 10.c) y 17, párrafo final: **autoliquidación complementaria en un mes** e intereses de demora si se incumplen los requisitos de la vivienda habitual | FALTA | — | arts. 10.c) y 17 |
| 31 | Plazo de presentación y pago propio | NO FORMALIZABLE | — | no se fija en la norma balear; rige el de **30 días hábiles** del art. 66 del RD 828/1995 |
| 32 | Exenciones propias en TPO y AJD | NO FORMALIZABLE | — | el capítulo III no contiene exenciones propias; las menciones a la exención son requisitos de tipos reducidos |
| 33 | Gravamen especial autónomo | NO FORMALIZABLE | — | no aparece la expresión en la norma |

Discrepancias y huecos de Illes Balears:

* **DISCREPANCIA (cifra, con efecto en cuota).** El tope de las familias numerosas y monoparentales del
  art. 10.d).3.ª es **350.000 €** en 2025; el código usa **381.638,65 €** (115 % de la orden de 2026).
  Caso: una familia numerosa que compra su vivienda habitual por 370.000 € en Mallorca **no** cumple el
  tope de 2025 —tributa la tarifa del art. 10.a), 29.600 €— y con el tope del código sí lo cumple y
  tributa 13.390,93 € (2 % de 270.151,20 más 8 % de 99.848,80).
* **DISCREPANCIA (tipo).** El AJD reducido de la primera vivienda habitual en 2025 es del **1,2 %** y no
  hay tipos del 0,5 % por colectivo: el código modela la redacción de 2026.
* **SIN VERIFICAR (dato externo).** El importe concreto que la orden de la DA quinta fija para 2025 por
  isla no está en el texto refundido y no se ha descargado la orden del BOIB; solo consta el límite legal
  del 40 % (máximo 378.211,68 €). Debe entrar como parámetro, no como constante.

## Canarias

Norma: **Decreto Legislativo 1/2009, de 21 de abril**, por el que se aprueba el texto refundido de las
disposiciones legales vigentes dictadas por la Comunidad Autónoma de Canarias en materia de tributos
cedidos (`CAN`, `BOC-j-2009-90008`). Capítulo I del título II (arts. 30 a 40). Redacción de 2025:
`https://www.boe.es/buscar/act.php?id=BOC-j-2009-90008&tn=1&p=20251229`.

**Vigencia.** La Ley 9/2025, de 23 de diciembre (`BOE-A-2026-7560`), modifica los arts. 31.1, 32.b),
33.b) y 33-bis.b) **con efectos de 1 de enero de 2025**, de modo que su texto **sí** es el aplicable al
ejercicio 2025 y es el que se ha leído (versión `p=20251229`). La modificación de 2026 (Ley de
presupuestos) no alcanza a estas cifras salvo que se indique.

| # | Instrumento | Estado | Ubicación en el repo | Fuente |
|---|---|---|---|---|
| 1 | art. 31.1.a): **6,5 %** general en inmuebles y derechos reales (excepto garantía), y **5 %** si es vivienda habitual con base ≤ **200.000 €** (garajes y anexos incluidos), todos los contribuyentes personas físicas y sin ser titular de otra vivienda (o venta en dos años) | PARCIAL | `ITPAJDAutonomicoResto.lean:508` (`.fijo 650` y `.viviendaHabitual`, `.fijo 500`, tope 200.000 €): falta el requisito de no ser titular de otra vivienda y la regla de la solidaridad tributaria del art. 35.7 LGT | art. 31.1.a) |
| 2 | art. 31.1.b): **7 %** en concesiones administrativas y actos asimilados sobre **inmuebles** y **5,5 %** cuando el objeto son **bienes muebles** | FALTA | — el motor estatal aplica la escala de concesiones de la LITPAJD | art. 31.1.b) |
| 3 | art. 31.1.c): **1 %** en la **opción de compra** sobre inmuebles, y **0 %** con los mismos requisitos de vivienda habitual y base ≤ 200.000 € | FALTA | — | art. 31.1.c) |
| 4 | art. 31.1.d): **5,5 %** en la transmisión de **bienes muebles y semovientes** y derechos reales sobre ellos | FALTA | — el motor estatal aplica el 4 % del art. 11.1.a LITPAJD | art. 31.1.d) |
| 5 | art. 31.1.e): **7 %** en expedientes de dominio, actas de notoriedad y certificaciones del art. 206 de la Ley Hipotecaria | FALTA | — | art. 31.1.e) |
| 6 | art. 31.1.f): **7 %** en la transmisión por **subasta** judicial, administrativa o notarial, y **5 %** si es vivienda habitual con base ≤ 200.000 € | FALTA | — | art. 31.1.f) |
| 7 | art. 31.3: la transmisión de valores tributa por el art. 12.3 LITPAJD | FORMALIZADO | motor estatal `ITPAJD.TransmisionesYActosJuridicos` (art. 12.3) | art. 31.3 |
| 8 | art. 32: **1 %** a la vivienda habitual de **familias numerosas** con base imponible del IRPF ≤ **46.455 €** más **18.200 €** por cada hijo sobre el mínimo legal | PARCIAL | `ITPAJDAutonomicoResto.lean:508` (`.familiaNumerosa`, `.fijo 100`): no se comprueba el límite de renta ni el requisito de no ser titular de otra vivienda | art. 32 |
| 9 | art. 33: **1 %** a la vivienda habitual de **personas con discapacidad ≥ 65 %** (o de la persona por la que se aplica el mínimo familiar), con base imponible ≤ 46.455 € más 6.825 € por persona del mínimo familiar | PARCIAL | ídem (`.discapacidad`, `.fijo 100`): falta el grado del 65 % y los límites de renta | art. 33 |
| 10 | art. 33-bis: **1 %** a la vivienda habitual de **familias monoparentales** (art. 11-ter del propio texto refundido), con base imponible ≤ 46.455 € más 6.825 € | PARCIAL | ídem (`.familiaMonoparental`, `.fijo 100`): falta el concepto del art. 11-ter y los límites de renta | art. 33-bis |
| 11 | art. 34: **0 %** a la **vivienda protegida** de promoción pública o privada que sea la **primera vivienda habitual** | FORMALIZADO | ídem (`.viviendaDeProteccionOficial`, `.fijo 0`) | art. 34 |
| 12 | art. 35: **bonificación del 20 %** de la cuota del 5 % en la primera vivienda habitual del adquirente **de 40 años o menos** con rentas ≤ 46.455 € más 6.825 €, o de la **mujer víctima de violencia de género** | FALTA | — declarada como no formalizada en el docstring de `canarias` | art. 35 |
| 13 | art. 35-bis: **bonificación del 100 %** de la cuota de TPO en la dación en pago de la vivienda habitual a la entidad financiera con arrendamiento con opción de compra posterior (con el límite de los primeros 100.000 € de base) y en el arrendamiento, la opción y la transmisión en ejercicio de la opción | FALTA | — | art. 35-bis |
| 14 | art. 36: AJD de documentos notariales **0,75 %** y **1 %** cuando el documento se refiere a operaciones sujetas al **IGIC o al IVA** | PARCIAL | `ITPAJDAutonomicoResto.lean:508` (`.fijo 75`): falta el 1 % de las operaciones con IGIC o IVA, declarado no formalizado | art. 36 |
| 15 | art. 37.1: **0,40 %** en las primeras copias de adquisición de vivienda habitual cuando concurran los requisitos de los arts. 32, 33, 33-bis, 34, 35 y 35-bis | FORMALIZADO | ídem (lista `tiposReducidosAJD` con `.fijo 40` para VPO, familias numerosas y monoparentales, discapacidad, jóvenes ≤ 40 con tope 200.000 € y víctimas de violencia) | art. 37.1 |
| 16 | art. 37.2: **0,1 %** en la constitución y cancelación de derechos reales de garantía a favor de una **sociedad de garantía recíproca** con domicilio social en Canarias | FALTA | — | art. 37.2 |
| 17 | art. 38 bis: **0 %** en las escrituras de **novación modificativa** de créditos hipotecarios | FALTA | — | art. 38 bis |
| 18 | art. 38 ter: **cuotas fijas** por vehículos de turismo usados con más de diez años: **40 €** hasta 1.000 cc, **70 €** de 1.001 a 1.500 cc y **115 €** de 1.501 a 2.000 cc; el resto al 5,5 % de bienes muebles; los **vehículos históricos** al tipo general | FALTA | — | art. 38 ter |
| 19 | art. 38: requisitos formales (certificación acreditativa), periodo de la base imponible del IRPF y concepto de vivienda habitual del art. 41 bis RIRPF | FALTA | — | art. 38 |
| 20 | art. 39.1: **plazo de un mes** desde el devengo para autoliquidar (art. 49.2 de la Ley 22/2009), y **un mes** para la autoliquidación complementaria si se incumplen los requisitos | FALTA | — el motor no modela plazos | art. 39 |
| 21 | arts. 39 bis a 39 quinquies: información de subastas y concesiones, dispensa de presentación de escrituras de cancelación hipotecaria y gestión telemática integral | FALTA | — | arts. 39 bis a 39 quinquies |
| 22 | Exenciones propias en TPO y AJD | NO FORMALIZABLE | — | el capítulo I no contiene exenciones propias; rigen las del art. 45 LITPAJD |
| 23 | Gravamen especial autónomo | NO FORMALIZABLE | — | no aparece la expresión en la norma |

Discrepancias y huecos de Canarias:

* **DISCREPANCIA (omisión con efecto en cuota).** El art. 31.1.a) permite el **5 %** solo si el adquirente
  «no podrá ser propietario ni nudo propietario ni usufructuario de otra vivienda». El código lo aplica a
  cualquier vivienda habitual de hasta 200.000 €. Caso: segunda vivienda de 180.000 € que el contribuyente
  no vende en dos años: la norma liquida el 6,5 % (11.700 €) y el modelo el 5 % (9.000 €).
* **SIN VERIFICAR (dato del modelo).** El tope de 200.000 € del `.joven` y del `.victimaDeViolencia` de la
  lista de AJD no está en el art. 37.1, que se remite a los requisitos de los arts. 32 a 35-bis; se toma
  del art. 31.1.a) por la vía del 5 % sobre el que opera la bonificación del 20 % del art. 35. Es una
  lectura razonable, pero el texto no la escribe.

## Cantabria

Norma: **Decreto Legislativo 62/2008, de 19 de junio**, por el que se aprueba el texto refundido de la Ley
de Medidas Fiscales en materia de Tributos cedidos por el Estado (`CANT`, `BOCT-c-2008-90028`). Capítulo II
(arts. 7 a 16). Redacción de 2025:
`https://www.boe.es/buscar/act.php?id=BOCT-c-2008-90028&tn=1&p=20241230`. **Ninguna modificación
publicada en 2025 alcanza a los arts. 9 y 13**: la última versión antes del ejercicio es la de 30-12-2024.

**Vigencia.** El docstring del registro cita el art. 9 «en la redacción de la Ley 5/2026, de 28 de abril»
y el art. 13.9 en la misma redacción. Esa ley es **posterior al ejercicio**: sus cambios quedan
`FUERA DE ALCANCE 2025` y el texto aplicable es el de `p=20241230`, que es el que se ha leído y el que
sirve de contraste en la tabla.

| # | Instrumento | Estado | Ubicación en el repo | Fuente |
|---|---|---|---|---|
| 1 | art. 9.1: tipo general de TPO de inmuebles y derechos reales (excepto garantía) del **9 %** | FORMALIZADO | `ITPAJDAutonomicoResto.lean:565` (`tipoGeneralTPO := .fijo 900`) | art. 9.1 |
| 2 | art. 9.2: **7 %** a la vivienda habitual y a las promesas u opciones de compra si el **valor comprobado es menor de 200.000 €**, y **9 % si es igual o mayor** | PARCIAL | **DISCREPANCIA.** `ITPAJDAutonomicoResto.lean:565` modela `.viviendaHabitual` con `escalaHastaYGeneral (euros 300000) 700 900`: el art. 9.2 de 2025 **no** es una escala por tramos sino un escalón de valor con el umbral en **200.000 €**. Caso: vivienda habitual de 250.000 €: la norma liquida el 9 % de toda la base (22.500 €) y el modelo el 7 % de 250.000 (17.500 €), 5.000 € de diferencia | art. 9.2 |
| 3 | art. 9.3: **4 %** a la vivienda habitual de familias **numerosas o monoparentales**, personas con **discapacidad del 33 al 65 %**, **menores de 36 años**, **viviendas de protección pública** y municipios en **riesgo de despoblamiento**, con regla de prorrateo entre copropietarios | PARCIAL | ídem: acierta los cinco colectivos y el prorrateo no se modela, pero la edad del `.joven` es **≤ 39** (menores de 40) en lugar de **< 36** y la `.viviendaDeProteccionOficial` exige vivienda habitual, que el art. 9.3.d) no exige | art. 9.3 |
| 4 | art. 9.4: **5 %** a la adquisición de viviendas que vayan a ser objeto de **inmediata rehabilitación**, con obras de al menos el 25 % del precio, uso de vivienda durante tres años y ejecución en dieciocho meses | FALTA | — | art. 9.4 |
| 5 | art. 9.5: **4 %** a la transmisión de inmuebles con exención de IVA de los núms. 20 y 22 del art. 20.1 y adquirente empresario con derecho a deducir, sin renuncia | FALTA | — citado como no formalizado en `ITPAJDAutonomicoResto.lean:184` | art. 9.5 |
| 6 | art. 9.6: **3 %** a la vivienda habitual de personas con **discapacidad ≥ 65 %** | FALTA | — el `.discapacidad` del registro aplica el 4 % del art. 9.3.b), que es el tramo del 33 al 65 % | art. 9.6 |
| 7 | art. 9.7: los tipos reducidos del artículo —excepto el 5 % del apartado 4— se aplican **solo hasta 300.000 € del valor**, con el tipo general en el exceso | FORMALIZADO | ídem (`escalaHastaYGeneral (euros 300000)`) para los tipos del 4 %; la regla no se aplica al 7 % del apartado 2 porque el umbral de 200.000 € ya lo desplaza | art. 9.7 |
| 8 | art. 9.8: **3 %** a la adquisición de inmuebles por **sociedades de jóvenes empresarios** (menores de 36 años) para sede o centro de trabajo, con permanencia de cinco años | FALTA | — citado como no formalizado en `ITPAJDAutonomicoResto.lean:191` | art. 9.8 |
| 9 | art. 9.9: los tipos reducidos deben **solicitarse expresamente** en el documento o en la rectificación presentada en los tres meses siguientes al plazo de autoliquidación | FALTA | — | art. 9.9 |
| 10 | art. 9.10: bonificación en las operaciones entre entidades del **sector público institucional** íntegramente participadas por la Comunidad | FALTA | — | art. 9.10 |
| 11 | Tipo de TPO de **bienes muebles y vehículos** | FALTA | — la norma cántabra no fija tipo propio: rige el 4 % del art. 11.1.a LITPAJD, que el motor estatal ya aplica | art. 11.1.a LITPAJD |
| 12 | art. 13.3: AJD de documentos notariales **1,5 %**, **1 %** en los que protocolicen la adquisición de **vivienda habitual** y **2 %** en los préstamos con garantía hipotecaria | PARCIAL | `ITPAJDAutonomicoResto.lean:565` (`tipoGeneralAJD := 150` y `.viviendaHabitual`, `.fijo 100`): falta el **2 %** de los préstamos hipotecarios | art. 13.3 |
| 13 | art. 13.4: **0,1 %** a la vivienda habitual de familias **numerosas o monoparentales**, **discapacidad del 33 al 65 %**, **menores de 36 años** y municipios en **riesgo de despoblamiento** | PARCIAL | ídem (`.fijo 10` para esos colectivos): la edad modelada es la de 40 años y no la de 36, y la exclusión de los actos distintos de la adquisición no se recoge | art. 13.4 |
| 14 | art. 13.5: **0,1 %** a los actos y contratos de **viviendas de protección pública** sin la exención del art. 45 LITPAJD | FORMALIZADO | ídem (`.viviendaDeProteccionOficial`, `.fijo 10`) | art. 13.5 |
| 15 | art. 13.6: **0,05 %** a la vivienda habitual de personas con **discapacidad ≥ 65 %** | FALTA | — declarado no formalizado: el hecho no declara el grado | art. 13.6 |
| 16 | art. 13.7: **2 %** a las primeras copias con **renuncia** a la exención del IVA | FALTA | — | art. 13.7 |
| 17 | art. 13.8: **0,1 %** a los documentos de adquisición por **sociedades de jóvenes empresarios** para sede o centro de trabajo | FALTA | — | art. 13.8 |
| 18 | art. 13.9: límite de **300.000 €** del valor a los tipos reducidos del artículo | FORMALIZADO | ídem (`escalaHastaYGeneral (euros 300000)`) | art. 13.9 |
| 19 | art. 13.10: **0,5 %** a los documentos de inmuebles de **polígonos industriales o parques empresariales** destinados a domicilio fiscal o centro de trabajo | FALTA | — | art. 13.10 |
| 20 | arts. 14 a 16: obligaciones formales, suministro de información de notarios y registradores | FALTA | — | arts. 14-16 |
| 21 | Plazo de presentación y pago propio | NO FORMALIZABLE | — | no se fija en la norma cántabra; rige el de **30 días hábiles** del art. 66 del RD 828/1995 |
| 22 | Comprobación de valores y valor de referencia propios | NO FORMALIZABLE | — | el texto cántabro no los regula para el ITP; rigen el art. 57 LGT y el art. 10.2 LITPAJD. El art. 9.2 habla de «valor comprobado», que es la base ya comprobada |
| 23 | Exenciones propias en TPO y AJD | NO FORMALIZABLE | — | el capítulo II no contiene exenciones propias |
| 24 | Gravamen especial autónomo | NO FORMALIZABLE | — | no aparece la expresión en la norma |

Discrepancias y huecos de Cantabria:

* **DISCREPANCIA (cifra, con efecto en cuota).** El art. 9.2 de 2025 es un **escalón** con el umbral en
  **200.000 €** (7 % por debajo, 9 % a partir de ahí, sobre el valor comprobado total), no la escala
  «7 % hasta 300.000 € y 9 % en el exceso» que modela `ITPAJDAutonomicoResto.lean:565`. Casos: 250.000 €
  → norma 22.500 €, modelo 17.500 €; 150.000 € → los dos 10.500 €.
* **DISCREPANCIA (cifra).** La edad del tipo reducido del 4 % (y del 0,1 % de AJD) es «menos de **36 años
  cumplidos**» (art. 9.3.c y 13.4.c), no menos de 40: el registro usa `edadMaximaDelAdquirente := some 39`.
  Caso: comprador de 37 años: la norma no le da el 4 % —liquida el 7 %— y el modelo sí.
* **DISCREPANCIA (vigencia).** El docstring atribuye el art. 9 y el art. 13.9 a la Ley 5/2026, de 28 de
  abril, que no rige en el ejercicio inventariado.
* **SIN VERIFICAR (dato externo).** La Orden de delimitación de municipios afectados por riesgo de
  despoblamiento a la que remiten los arts. 9.3.e) y 13.4.d) no se ha descargado: la lista de municipios
  debe entrar como parámetro.
## Castilla-La Mancha

Norma: **Ley 8/2013, de 21 de noviembre, de Medidas Tributarias de Castilla-La Mancha** (`CLM`,
`BOE-A-2014-1368`). Sección 3.ª del capítulo III (arts. 19 a 24). Redacción de 2025:
`https://www.boe.es/buscar/act.php?id=BOE-A-2014-1368&tn=1&p=20230131` (última modificación publicada
antes del ejercicio: Ley 1/2023, de 27 de enero).

**Vigencia.** El docstring del registro cita «los apartados 6 y 9 añadidos … por la Ley 1/2026, de 26 de
marzo» y describe un tipo del 6 % con tope de **240.000 €** y un 3 % para menores de 36 años. El texto
vigente en 2025 (versión `p=20230131`) tiene un tope de **180.000 €** en todos los tipos de vivienda
habitual, no tiene ningún tipo del 3 % para jóvenes —el de los jóvenes es el **5 %** del art. 19.6— y el
art. 19 solo llega al apartado 8. La redacción de la Ley 1/2026 queda `FUERA DE ALCANCE 2025`.

| # | Instrumento | Estado | Ubicación en el repo | Fuente |
|---|---|---|---|---|
| 1 | art. 19.1: tipo general del **9 %** en inmuebles y derechos reales (excepto garantía), y el mismo 9 % en **concesiones administrativas** y actos asimilados sobre inmuebles públicos, incluida la transmisión posterior | PARCIAL | `ITPAJDAutonomicoResto.lean:614` (`tipoGeneralTPO := .fijo 900`): el tipo coincide; la equiparación de las concesiones no se modela | art. 19.1 |
| 2 | art. 19.2: **6 %** a la **primera vivienda habitual** con valor ≤ **180.000 €**, financiada en más del 50 % con préstamo hipotecario, valor no inferior a la tasación y valor declarado no inferior al de referencia | PARCIAL | **DISCREPANCIA.** ídem (`.viviendaHabitual`, `.fijo 600`, tope **240.000 €**): el tope de 2025 es 180.000 € y el código no comprueba ninguna de las tres condiciones. Caso: primera vivienda de 200.000 €: la norma liquida el 9 % (18.000 €) y el modelo el 6 % (12.000 €) | art. 19.2 |
| 3 | art. 19.2, párrafo segundo: en municipios de las zonas de la Ley 2/2021, **5 %** en riesgo de despoblación, **4 %** en intensa y **3 %** en extrema | FALTA | — declarado no formalizado por no modelarse el grado de la zona | art. 19.2, 2.º |
| 4 | art. 19.3: **6 %** a la **promesa u opción de compra** incluida en el arrendamiento de la vivienda habitual del sujeto pasivo **menor de 36 años** con vivienda de protección pública | FALTA | — | art. 19.3 |
| 5 | art. 19.4: **4 %** a la transmisión de inmuebles con exención de IVA de los núms. 20, 21 y 22 del art. 20.Uno y derecho a deducir, sin renuncia | FALTA | — citado como no formalizado en `ITPAJDAutonomicoResto.lean:184` | art. 19.4 |
| 6 | art. 19.5: **3 %, 2 % y 1 %** en inmuebles destinados a sede social, centro de trabajo o local de negocio en las zonas de riesgo, intensa y extrema despoblación | FALTA | — | art. 19.5 |
| 7 | art. 19.6: **5 %** a la primera vivienda habitual ≤ 180.000 € si el adquirente es **menor de 36 años**, tiene **discapacidad ≥ 65 %**, o es familia **numerosa o monoparental**, con las mismas tres condiciones de financiación, tasación y valor de referencia | PARCIAL | **DISCREPANCIA.** ídem: el registro aplica el 5 % con tope **240.000 €**, y además ofrece un **3 %** (`.joven`, `edadMaximaDelAdquirente := some 35`) que **no existe en 2025** | art. 19.6 |
| 8 | art. 19.7: **5 %** a la transmisión de viviendas y anexos a **empresas inmobiliarias** para su reventa en tres años | FALTA | — | art. 19.7 |
| 9 | art. 19.8: **5 %** a la transmisión de una **unidad económica autónoma** (art. 7.1.º LIVA) con mantenimiento de plantilla y actividad cinco años | FALTA | — | art. 19.8 |
| 10 | art. 20: **6 %** a la transmisión de **bienes muebles y semovientes** y derechos reales sobre ellos | FALTA | — el motor estatal aplica el 4 % del art. 11.1.a LITPAJD | art. 20 |
| 11 | art. 21.1: AJD de documentos notariales, tipo general del **1,50 %** | FORMALIZADO | `ITPAJDAutonomicoResto.lean:614` (`tipoGeneralAJD := 150`) | art. 21.1 |
| 12 | art. 21.2: **0,75 %** a la primera vivienda habitual ≤ 180.000 €; **0,50 %** si el adquirente es menor de 36 años, tiene discapacidad ≥ 65 % o es familia numerosa o monoparental; y **0,50 %, 0,25 % y 0,15 %** en las zonas de despoblación | PARCIAL | **DISCREPANCIA.** ídem: el registro aplica 0,75 % y 0,50 % con tope **240.000 €** y añade un **0,25 %** para jóvenes que no existe en 2025 | art. 21.2 |
| 13 | art. 21.3: **0,75 %** a la promesa u opción de compra de vivienda habitual de menores de 36 años con vivienda protegida | FALTA | — | art. 21.3 |
| 14 | art. 21.4: **2,50 %** a las escrituras con **renuncia** a la exención del IVA | FALTA | — citado como no formalizado en `ITPAJDAutonomicoResto.lean:204` | art. 21.4 |
| 15 | art. 21.5: **0,25 %, 0,15 % y 0,10 %** en sede social, centro de trabajo o local de negocio en las zonas de despoblación | FALTA | — | art. 21.5 |
| 16 | art. 22: concepto de **vivienda habitual** (normativa del IRPF) y regla de **cotitularidad** —los requisitos deben cumplirlos **todos** los adquirentes, con declaración responsable— | FALTA | — el hecho gravado declara un solo colectivo; no se modela la exigencia de que la cumplan todos | art. 22 |
| 17 | art. 23: **deducción del 100 %** de la cuota con límite de **5.000 €** en las operaciones de los arts. 9 a 13 de la Ley 19/1995, **50 %** en explotaciones agrarias singulares y **10 %** en preferentes | FALTA | — | art. 23 |
| 18 | art. 24: **deducción del 100 %** con límite de **3.000 €** en la cuota gradual de AJD de la adquisición de local de negocios para constituir una empresa | FALTA | — | art. 24 |
| 19 | Plazo de presentación y pago propio | NO FORMALIZABLE | — | no se fija en la ley manchega; rige el de **30 días hábiles** del art. 66 del RD 828/1995 |
| 20 | Exenciones propias en TPO y AJD | NO FORMALIZABLE | — | los arts. 19 a 24 no contienen exenciones propias; solo deducciones en cuota |
| 21 | Gravamen especial autónomo | NO FORMALIZABLE | — | no aparece la expresión en la norma |

Discrepancias y huecos de Castilla-La Mancha:

* **DISCREPANCIA (cifra, con efecto en cuota).** Todos los topes de valor manchegos son de **180.000 €** en
  2025; el registro usa **240.000 €**. Caso: primera vivienda habitual de 210.000 € financiada al 80 %:
  la norma liquida el 9 % de TPO (18.900 €) y el modelo el 6 % (12.600 €).
* **DISCREPANCIA (tipo inexistente).** El **3 %** que el registro reserva a los menores de 36 años no está
  en la ley de 2025: el art. 19.6 les da el **5 %** y el 3 % solo aparece en las zonas de extrema
  despoblación del art. 19.2. Su origen es la Ley 1/2026.
* **DISCREPANCIA (omisión con efecto en cuota).** Los requisitos de financiación hipotecaria superior al
  50 %, de tasación y de valor de referencia de los arts. 19.2, 19.6, 21.2 y 21.3 no se modelan: una
  primera vivienda de 150.000 € pagada al contado tributa el 9 % según la norma y el 6 % según el modelo.
* **SIN VERIFICAR (dato externo).** Las listas de municipios de las zonas de riesgo, intensa y extrema
  despoblación son las de los arts. 12 y 13 de la Ley 2/2021 y su desarrollo, no el texto de la ley
  fiscal: deben entrar como parámetro con el grado de la zona.

## Castilla y León

Norma: **Decreto Legislativo 1/2013, de 12 de septiembre**, por el que se aprueba el texto refundido de las
disposiciones legales de la Comunidad de Castilla y León en materia de tributos propios y cedidos (`CYL`,
`BOCL-h-2013-90254`). Capítulo III (arts. 23 a 30). Redacción de 2025:
`https://www.boe.es/buscar/act.php?id=BOCL-h-2013-90254&tn=1&p=20240514` (última modificación publicada
antes del ejercicio: Ley 1/2024, de 11 de mayo).

**Vigencia.** No hay ninguna modificación publicada en 2025 de esta norma; la redacción `p=20240514`
(Ley 1/2024) es la aplicable a todo el ejercicio. El registro de `castillaYLeon` no cita normas
posteriores, de modo que aquí no hay defecto de vigencia.

| # | Instrumento | Estado | Ubicación en el repo | Fuente |
|---|---|---|---|---|
| 1 | art. 24.1.a): tipo general del **8 %** en inmuebles y derechos reales (excepto garantía) | FORMALIZADO | `ITPAJDAutonomicoResto.lean:669` (`escalaHastaYGeneral (euros 250000) 800 1000`) | art. 24.1.a) |
| 2 | art. 25.1: si la base supera **250.000 €**, el tipo general hasta esa cantidad y el **10 %** en el exceso | FORMALIZADO | ídem | art. 25.1 |
| 3 | art. 24.1.b): **5 %** a la transmisión de **bienes muebles y semovientes** y derechos reales sobre ellos | FALTA | — el motor estatal aplica el 4 % del art. 11.1.a LITPAJD | art. 24.1.b) |
| 4 | art. 24.1.c): **7 %** en **concesiones administrativas** y actos asimilados | FALTA | — | art. 24.1.c) |
| 5 | art. 25.2: **8 %** a turismos y todoterreno de **más de 15 CV fiscales**, embarcaciones y objetos de arte y antigüedades | FALTA | — | art. 25.2 |
| 6 | art. 25.3: **4 %** a la vivienda habitual de **familias numerosas**, personas con **discapacidad ≥ 65 %** (del adquirente o de un miembro de la unidad familiar), **todos los adquirentes menores de 36 años** y **viviendas protegidas** | PARCIAL | ídem (`.familiaNumerosa`, `.discapacidad`, `.joven` con edad máxima 35 y `.viviendaDeProteccionOficial`, todos al 4 %): falta la exigencia de que **todos** los adquirentes sean menores de 36 años y el límite de renta del art. 28.2 | art. 25.3 |
| 7 | art. 25.4: **0,01 %** a la vivienda habitual si **todos** los adquirentes son **menores de 36 años** y la vivienda está en un municipio del art. 7.1.c) | PARCIAL | ídem (`.municipioConDespoblacion`, `.fijo 1`, edad máxima 35): el modelo exige la edad y el municipio, pero no que los cumplan todos los adquirentes | art. 25.4 |
| 8 | art. 25.5: **4 %** a la vivienda que constituya **sede social o centro de trabajo** de empresas, con domicilio en Castilla y León y mantenimiento cinco años | FALTA | — citado como no formalizado en `ITPAJDAutonomicoResto.lean:191` | art. 25.5 |
| 9 | art. 25.6: **2 %** al mismo supuesto si la empresa tiene su domicilio en un municipio del art. 7.1.c) | FALTA | — citado como no formalizado en `ITPAJDAutonomicoResto.lean:191` | art. 25.6 |
| 10 | art. 25.7: **4 %** sobre la base liquidable de las transmisiones de los arts. 9 a 11 de la Ley 19/1995 de explotaciones agrarias | FALTA | — | art. 25.7 |
| 11 | art. 26.1: AJD del **2 %** en las escrituras con **renuncia** a la exención del IVA | FALTA | — citado como no formalizado en `ITPAJDAutonomicoResto.lean:201` | art. 26.1 |
| 12 | art. 26.2: **0,50 %** a la vivienda habitual de familias numerosas, discapacidad ≥ 65 %, viviendas protegidas y **todos los adquirentes menores de 36 años** | PARCIAL | `ITPAJDAutonomicoResto.lean:669` (`.fijo 50` para esos cuatro colectivos): falta la exigencia de que la cumplan todos los adquirentes y el límite de renta del art. 28.2 | art. 26.2 |
| 13 | art. 26.3: **0,01 %** a la vivienda habitual de menores de 36 años en municipios del art. 7.1.c) | FORMALIZADO | ídem (`.municipioConDespoblacion`, `.fijo 1`, edad máxima 35) | art. 26.3 |
| 14 | art. 26.4: **0,5 %** en la constitución de derechos reales de garantía a favor de una **sociedad de garantía recíproca** con domicilio social en Castilla y León | FALTA | — | art. 26.4 |
| 15 | art. 26.5: **0,50 %** a los documentos de adquisición de sede social o centro de trabajo | FALTA | — | art. 26.5 |
| 16 | art. 27: **bonificación del 100 %** de la cuota de las **comunidades de regantes** en actos relacionados con obras declaradas de interés general | FALTA | — | art. 27 |
| 17 | art. 28.1: remisión al art. 10 del texto refundido para **vivienda habitual, primera vivienda, grado de discapacidad, familia numerosa y base imponible total** del IRPF | FALTA | — | art. 28.1 |
| 18 | art. 28.2.a): la base imponible total del IRPF menos el mínimo personal y familiar de **todos** los adquirentes no puede superar **31.500 €** (37.800 € más 6.000 € por miembro adicional para familias numerosas) | FALTA | — el hecho gravado no lleva la renta; el límite condiciona **todos** los tipos reducidos del capítulo | art. 28.2.a) |
| 19 | art. 28.2.b): para familias numerosas y personas con discapacidad que ya tengan vivienda, **venta en el plazo de un año** | FALTA | — | art. 28.2.b) |
| 20 | art. 28.2.c): para menores de 36 años y viviendas protegidas, la vivienda adquirida debe ser la **primera vivienda** de cada adquirente | FALTA | — | art. 28.2.c) |
| 21 | art. 28.3: autoliquidación complementaria e intereses si se incumplen los requisitos posteriores al devengo | FALTA | — | art. 28.3 |
| 22 | art. 23: cuota tributaria y remisión a los tipos | FORMALIZADO | motor estatal + `ITPAJDAutonomicoResto.lean:669` | art. 23 |
| 23 | Plazo de presentación y pago propio | NO FORMALIZABLE | — | no se fija en la norma castellano-leonesa; rige el de **30 días hábiles** del art. 66 del RD 828/1995 |
| 24 | Comprobación de valores y valor de referencia propios | NO FORMALIZABLE | — | la norma solo regula la tasación pericial contradictoria en el ISD; para el ITP rigen el art. 57 LGT y el art. 10.2 LITPAJD |
| 25 | Exenciones propias en TPO y AJD | NO FORMALIZABLE | — | el capítulo III no contiene exenciones propias; la exención del art. 31 es de la tasa sobre el juego |
| 26 | Gravamen especial autónomo | NO FORMALIZABLE | — | no aparece la expresión en la norma |

Discrepancias y huecos de Castilla y León:

* **DISCREPANCIA (omisión con efecto en cuota).** El art. 28.2.a) condiciona **todos** los tipos reducidos del
  capítulo a que la base imponible total del IRPF menos el mínimo personal y familiar de los adquirentes no
  pase de **31.500 €** (37.800 € y 6.000 € por miembro adicional en familias numerosas). El código aplica el
  4 % y el 0,5 % sin ese límite. Caso: dos compradores de 30 años con rentas de 40.000 € cada uno: la norma
  liquida el 8 % de TPO (16.000 € sobre 200.000 €) y el modelo el 4 % (8.000 €).
* **SIN VERIFICAR (dato externo).** Los municipios y entidades locales menores del art. 7.1.c) —los del
  tipo del 0,01 %— son los declarados en la normativa de despoblación de la Comunidad, no el texto
  tributario: deben entrar como parámetro.
