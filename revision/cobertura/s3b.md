# s3b — ISD y Patrimonio 2025 en siete Comunidades de régimen común

Inventario de cobertura del ejercicio **2025** de la capa autonómica del Impuesto sobre Sucesiones y
Donaciones (ISD) y del Impuesto sobre el Patrimonio (IP) en **Cataluña, Extremadura, Galicia,
Comunidad de Madrid, Región de Murcia, La Rioja y Comunitat Valenciana**.

Fecha del inventario: 2026-12-09. Autor: agente s3b (investigación en solo lectura; no se ha editado
ningún `.lean`).

Método: para cada Comunidad se ha descargado el **texto consolidado oficial** de la norma vigente con
la API de legislación consolidada del BOE (`/texto`, XML con todas las versiones de cada bloque) y se
ha seleccionado, para cada artículo, la versión cuya `fecha_vigencia` es la última anterior o igual a
**2025-12-31**. Las descargas están en el scratchpad de la sesión (`dl_s3b/`), se han tratado como
dato no confiable y no se ha ejecutado nada de su contenido.

Advertencia general que condiciona todo el informe: los textos consolidados descargados están
**actualizados a 2026** (`fecha_actualizacion` de 2026 en seis de las siete normas). Por eso cada
cifra que se afirma como «2025» se ha leído en la versión vigente a 31-12-2025, no en la última del
consolidado; cuando la última versión difiere, se dice expresamente y se marca «FUERA DE ALCANCE
2025». Varias Comunidades han reformado el ISD o el IP con efectos de 2026 (Madrid: Ley 3/2026;
Cataluña: Decreto-ley 5/2025 en un apartado; C. Valenciana: Ley 5/2025 con efectos desde el
31-12-2025 y Ley 5/2026 desde el 11-8-2026). Esas reformas son la causa de la mitad de las
discrepancias que se documentan abajo.

## Fuentes y su verificación

| Clave | Norma | id BOE | `fecha_actualizacion` | URL |
|---|---|---|---|---|
| `CAT` | Decreto Legislativo 1/2024, de 12 de marzo, por el que se aprueba el libro sexto del Código tributario de Catalunya (ISD; el libro séptimo, de IP, no está aprobado) | `BOE-A-2024-6951` | 2026-11-19 | `https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2024-6951/texto` |
| `CAT-IP` | Decreto-ley 10/2024, de 26 de noviembre, de medidas urgentes en el ámbito del impuesto sobre el patrimonio (tarifa catalana del IP) | `BOE-A-2024-27531` | no consolidado (404 en la API); texto del diario | `https://www.boe.es/diario_boe/txt.php?id=BOE-A-2024-27531` |
| `EXT` | Decreto Legislativo 1/2018, de 10 de abril, texto refundido de las disposiciones legales de Extremadura en materia de tributos cedidos | `BOE-A-2018-8159` | 2026-11-12 | `https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2018-8159/texto` |
| `GAL` | Decreto Legislativo 1/2011, de 28 de julio, texto refundido de las disposiciones legales de Galicia en materia de tributos cedidos | `BOE-A-2011-18161` | 2026-05-04 | `https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2011-18161/texto` (copia local: `fuentes/es/BOE-A-2011-18161.md`) |
| `MAD` | Decreto Legislativo 1/2010, de 21 de octubre, texto refundido de las disposiciones legales de la Comunidad de Madrid en materia de tributos cedidos | `BOCM-m-2010-90068` | 2026-08-31 | `https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOCM-m-2010-90068/texto` |
| `MUR` | Decreto Legislativo 1/2010, de 5 de noviembre, texto refundido de las disposiciones legales de la Región de Murcia en materia de tributos cedidos | `BOE-A-2011-10542` | 2026-03-17 | `https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2011-10542/texto` |
| `RIO` | Ley 10/2017, de 27 de octubre, por la que se consolidan las disposiciones legales de La Rioja en materia de impuestos propios y tributos cedidos | `BOE-A-2017-13750` | 2026-10-29 | `https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2017-13750/texto` |
| `VAL` | Ley 13/1997, de 23 de diciembre, por la que se regula el tramo autonómico del IRPF y restantes tributos cedidos (Comunitat Valenciana) | `BOE-A-1998-8202` | 2026-09-18 | `https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-1998-8202/texto` |

Todas las descargas respondieron HTTP 200 y `estado_consolidacion` «Finalizado», salvo `CAT-IP`, que
no está en la base consolidada y se ha leído del texto del diario (2 páginas, DOGC núm. 9300, de
28-11-2024; entrada en vigor 29-11-2024; convalidado por Resolución 30/XV de 11-12-2024).

## Cómo está hoy el código (punto de partida)

La capa autonómica de estos dos impuestos está en dos módulos:

* [`LeyEspanola/Territorial/ISDyIPAutonomico.lean`](../../LeyEspanola/Territorial/ISDyIPAutonomico.lean) — Madrid, Galicia, Cataluña y Comunitat Valenciana (además de Andalucía). Instancias: `madridSucesiones`:609, `madridDonaciones`:622, `galiciaSucesiones`:636, `galiciaDonaciones`:649, `catalunaSucesiones`:667, `catalunaDonaciones`:697, `valencianaSucesiones`:735, `valencianaDonaciones`:754, `parametrosIPMadrid`:786, `parametrosIPGalicia`:796, `parametrosIPCataluna`:805, `parametrosIPValenciana`:842, `escalaValenciana`:822.
* [`LeyEspanola/Territorial/ISDyIPAutonomicoResto.lean`](../../LeyEspanola/Territorial/ISDyIPAutonomicoResto.lean) — Extremadura, Región de Murcia y La Rioja (solo la modalidad de sucesiones). Instancias: `extremaduraSucesiones`:1037, `murciaSucesiones`:1055, `riojaSucesiones`:1068, `parametrosIPExtremadura`:1145, `parametrosIPMurcia`:1155, `parametrosIPRioja`:1164.

Los dos módulos modelan **solo el parentesco**: una reducción por vínculo con importe fijo, un
porcentaje por año menor de veintiuno y un tope, más una bonificación plana o escalonada de la cuota.
Todo lo demás (discapacidad, vivienda habitual, empresa familiar, participaciones, seguros de vida,
patrimonio cultural, donaciones de dinero, tarifas propias, coeficientes propios y plazos) queda
fuera, y la liquidación usa siempre la tarifa del art. 21.2 LISD y los coeficientes del art. 22.2
LISD aunque la Comunidad tenga los suyos. Eso hace que **casi ningún resultado autonómico del
código sea el del texto oficial**, y es el origen de la mayor parte de las tareas de este informe.

## Comunidad de Madrid — `MAD` (Decreto Legislativo 1/2010)

Versión de cada artículo aplicada a 2025: art. 21, vigente desde 2024-12-27 (Ley 6/2024); arts. 22
bis y 25, vigentes desde 2025-07-01 (Ley 2/2025, de 25 de junio); arts. 19, 20, 23, 24 y 26, de 2010
sin cambios materiales.

### ISD

| Instrumento | Contenido 2025 | Estado | Ubicación |
|---|---|---|---|
| `[MAD 21.Uno.1]` reducción por parentesco, **sustitutiva de la estatal** («que sustituyen a las análogas del Estado») | Grupo I: 16.000 € + 4.000 € por año menor de 21, tope 48.000 €; Grupo II: 16.000 €; Grupo III: 8.000 €; Grupo IV: ninguna | **FALTA** (y el módulo afirma lo contrario) | `ISDyIPAutonomico.lean`:609-620
| `[MAD 21.Uno.1]` discapacidad | 55.000 € (≥ 33 %) / 153.000 € (≥ 65 %), además de la de parentesco | FALTA | —
| `[MAD 21.Uno.2]` seguros de vida | 100 % del importe con límite 9.200 € para cónyuge, ascendiente, descendiente, adoptante o adoptado | FALTA | —
| `[MAD 21.Uno.3]` empresa individual, negocio y participaciones | 95 % del valor neto con la exención del art. 4.Ocho LIP, permanencia 5 años; se extiende a ascendientes, adoptantes y colaterales hasta tercer grado si no hay descendientes y siempre al cónyuge viudo | FALTA | —
| `[MAD 21.Uno.3]` vivienda habitual del causante | 95 % con límite **123.000 €** por sujeto pasivo, permanencia 5 años, también para colateral > 65 años conviviente | FALTA | —
| `[MAD 21.Uno.3]` patrimonio histórico | 95 % de los bienes del art. 4.1, 2 y 3 LIP | FALTA | —
| `[MAD 22]` síndrome tóxico y terrorismo | 99 % de las indemnizaciones, con carácter propio y retroactivo | FALTA | —
| `[MAD 23]` tarifa | reproduce la del art. 21.1 LISD (tramos 8.313,20 / 16.001,35 / … y tipos 7,65 % a 34 %) | FORMALIZADO por equivalencia (el módulo aplica la estatal) | `ISDyIPAutonomico.lean`:412
| `[MAD 24]` coeficientes multiplicadores | **tabla propia**: tramos de patrimonio preexistente 403.000 / 2.008.000 / 4.021.000 €; I-II 1,0000 / 1,0500 / 1,1000 / 1,2000; III 1,5882 / 1,6676 / 1,7471 / 1,9059; IV 2,0000 / 2,1000 / 2,2000 / 2,4000; con corrección del error de salto en el apartado 2 | **PARCIAL** (el módulo aplica los tramos estatales 402.753,11 / 2.007.380,43 / 4.020.770,98 y no corrige el salto) | `ISDyIPAutonomico.lean`:417-422
| `[MAD 25.1]` bonificación mortis causa | 99 % para Grupos I y II; **50 % para el Grupo III desde el 1-7-2025** (antes 25 %) | FORMALIZADO (9900 y 5000 pb) | `ISDyIPAutonomico.lean`:609-620
| `[MAD 25.2.a]` bonificación inter vivos de base imponible ≤ 1.000 € | 100 % de la cuota, cómputo de tres años, sin obligación de autoliquidar | FALTA | —
| `[MAD 25.2.b]` bonificación inter vivos | 99 % para Grupos I y II y **50 % para el Grupo III**; exigencia de documento público cuando la base supere 10.000 € y origen de fondos justificado si es metálico | PARCIAL (tiene el 99 %; faltan el 50 % del Grupo III en donaciones y el umbral de 10.000 €) | `ISDyIPAutonomico.lean`:622-634
| `[MAD 22 bis]` reducción inter vivos de donaciones en metálico | **100 % de la donación con límite 250.000 €** si se destina en un año a vivienda habitual, acciones o empresa; cómputo de tres años | FALTA | —
| `[MAD 26]` uniones de hecho | equiparación al cónyuge | FALTA | —

### IP

| Instrumento | Contenido 2025 | Estado | Ubicación |
|---|---|---|---|
| `[MAD 19]` mínimo exento | 700.000 € (desde la Ley 6/2011) | FORMALIZADO (`minimoExento := none`, rige el estatal) | `ISDyIPAutonomico.lean`:786
| `[MAD 20]` bonificación general | 100 % de la cuota si es positiva | FORMALIZADO | `ISDyIPAutonomico.lean`:786
| escala autonómica | no existe: se aplica la del art. 30.2 LIP | FORMALIZADO | `ISDyIPAutonomico.lean`:786

## Galicia — `GAL` (Decreto Legislativo 1/2011)

Versión de cada artículo aplicada a 2025: art. 6, vigente desde 2025-01-01 (Ley 5/2024); art. 9,
desde 2025-01-01 (Ley 5/2024); arts. 7 y 8, de 2023 y 2021; arts. 10 y 11, de 2011 y 2016; art. 13
quater, de 2023.

### ISD

| Instrumento | Contenido 2025 | Estado | Ubicación |
|---|---|---|---|
| `[GAL 6.Uno]` carácter | los apartados 2 y 3 **mejoran y sustituyen** las reducciones estatales; el 4 es propia | FORMALIZADO parcialmente (`sustituyeALaEstatal := true` en el Grupo II) | `ISDyIPAutonomico.lean`:636
| `[GAL 6.Dos.a)]` Grupo I | **1.000.000 € + 100.000 € por año menor de 21, tope 1.500.000 €** | **FALTA** (el módulo deja el Grupo I con la reducción estatal de 47.858,59 €; el propio docstring lo reconoce) | `ISDyIPAutonomico.lean`:636-647
| `[GAL 6.Dos.b)]` Grupo II | 1.000.000 € | FORMALIZADO | `ISDyIPAutonomico.lean`:639-646
| `[GAL 6.Dos.c)]` Grupo III | **25.000 €** | FALTA | —
| `[GAL 6.Dos.d)]` Grupo IV | ninguna | FORMALIZADO por omisión | —
| `[GAL 6.Tres]` discapacidad | 150.000 € (33 %-65 %); **100 % de la base** para Grupos I y II con ≥ 65 % y patrimonio preexistente ≤ 3.000.000 €; 300.000 € (≥ 65 % sin derecho a la anterior) | FALTA | —
| `[GAL 6.Cuatro]` síndrome tóxico y terrorismo | 99 %, propia y retroactiva | FALTA | —
| `[GAL 7.Tres]` vivienda habitual del causante | hasta el 99 % del valor con **límite 600.000 €**, porcentaje por tramos del valor real (99 % hasta 150.000 €) | FALTA | —
| `[GAL 7.Cuatro]` empresa y participaciones | 99 % (requisitos: centro de gestión en Galicia, exención del art. 4.Ocho LIP, permanencia 5 años) | FALTA | —
| `[GAL 7.Cinco a 7.Siete]` explotaciones agrarias, fincas rústicas y forestales | 99 % / reducciones específicas | FALTA | —
| `[GAL 7.Ocho]` bienes destinados a crear empresa | 95 % con límite **118.750 €** (**237.500 €** si discapacidad ≥ 33 %) | FALTA | —
| `[GAL 8]` reducciones inter vivos | dinero para vivienda habitual del donatario (< 35 años o mujer víctima de violencia de género): **hasta 60.000 €** y límites de renta y patrimonio; empresa y participaciones (99 %); agrarias; pactos sucesorios; forestales; creación de empresa; fincas rústicas | FALTA (la instancia `galiciaDonaciones` no tiene ningún instrumento) | `ISDyIPAutonomico.lean`:649-657
| `[GAL 9.a)]` tarifa Grupos I y II, mortis causa y seguros | **5 % / 7 % / 9 % / 11 % / 15 % / 18 %** con tramos 50.000, 125.000, 300.000, 800.000 y 1.600.000 € | **FALTA** (se aplica la estatal) | — (el módulo usa `cuotaIntegraEstatal`)
| `[GAL 9.b)]` tarifa reducida de donaciones | **5 % / 7 % / 9 %** (tramos 200.000 y 600.000 €) si hay escritura pública | FALTA (el docstring la menciona como simplificación, no está) | —
| `[GAL 9.c)]` tarifa Grupos III y IV | la antigua escala estatal desde el 7,65 % (tramos 7.993,46 / 15.980,91 / …) | FALTA | —
| `[GAL 10]` coeficientes multiplicadores | **tabla propia** con tramos 402.678,11 / 2.007.380,43 / 4.020.770,98 € y **Grupos I y II al 1,0000 en todos los tramos**; III 1,5882 / 1,6676 / 1,7471 / 1,9059; IV 2 / 2,1 / 2,2 / 2,4 | **FALTA** (se aplican los estatales, que suben a 1,1000 / 1,1500 / 1,2000 en los Grupos I y II) | `ISDyIPAutonomico.lean`:417-422
| `[GAL 11]` deducción de la cuota | 99 % de la cuota para el Grupo I | FORMALIZADO como bonificación del 99 % del Grupo I | `ISDyIPAutonomico.lean`:646
| `[GAL 12]` uniones estables de pareja | equiparación al cónyuge | FALTA | —

### IP

| Instrumento | Contenido 2025 | Estado | Ubicación |
|---|---|---|---|
| `[GAL 13]` mínimo exento | 700.000 € | FORMALIZADO | `ISDyIPAutonomico.lean`:796
| `[GAL 13 bis]` escala | tabla propia (0,20 % a 2,50 %) que **reproduce la del art. 30.2 LIP**: tramos 167.129,45 / 334.252,88 / 668.499,75 / 1.336.999,51 / 2.673.999,01 / 5.347.998,03 / 10.695.996,06 | FORMALIZADO por equivalencia (escala en `none`) | `ISDyIPAutonomico.lean`:796
| `[GAL 13 ter]` deducciones de la cuota | 75 % por creación de empresas (límite 4.000 €); 100 % por inversiones en empresas agrarias; 100 % por terrenos rústicos afectos | FALTA | —
| `[GAL 13 quater]` bonificación | 50 % de la cuota íntegra | FORMALIZADO | `ISDyIPAutonomico.lean`:796

## Cataluña — `CAT` (libro sexto del Código tributario, Decreto Legislativo 1/2024)

El libro sexto integra el texto refundido de los tributos cedidos y **deroga la Llei 19/2010**: las
reducciones del ISD están en los arts. 631-2 a 631-33, la tarifa en el 633-1, los coeficientes en el
633-3 y la bonificación en el 633-4. El libro séptimo (IP) **no está aprobado**: el IP catalán se
gobierna por los arts. 621-1, 621-2, 622-1 y 622-2 del libro sexto y por la disposición transitoria
primera, en la redacción del Decreto-ley 10/2024 (`CAT-IP`).

### ISD

| Instrumento | Contenido 2025 | Estado | Ubicación |
|---|---|---|---|
| `[CAT 631-1]` carácter de cada reducción | el apartado 2 declara **mejoras** de las estatales (parentesco, discapacidad, seguros, empresa, participaciones, vivienda, forestales, patrimonio cultural y sobreimposición decenal) y el 3, **propias** (mayores, vínculos laborales, explotación agraria, patrimonio natural); el 4 prohíbe acumular dos sobre el mismo bien | FALTA | — |
| `[CAT 631-2]` reducción por parentesco | Grupo I: 100.000 € + 12.000 € por año menor de 21, tope 196.000 €; Grupo II: cónyuge 100.000 €, hijo o hija 100.000 €, resto de descendientes 50.000 €, ascendientes 30.000 €; Grupo III: 8.000 €; Grupo IV: ninguna | FORMALIZADO | `ISDyIPAutonomico.lean`:667-696 |
| `[CAT 631-3]` discapacidad | reducción propia por grado de discapacidad | FALTA | — |
| `[CAT 631-4]` personas mayores | reducción para causahabientes de edad avanzada | FALTA | — |
| `[CAT 631-5]` seguros de vida | mejora de la reducción estatal del art. 20.2.b) LISD | FALTA | — |
| `[CAT 631-6 a 631-9]` empresa individual y negocio profesional | 95 % del valor neto, requisitos de actividad y permanencia | FALTA | — |
| `[CAT 631-10 a 631-14]` participaciones en entidades | **95 %** del valor y **97 %** en sociedades laborales; requisitos de porcentaje (5 % individual, 20 % con el grupo) y de funciones de dirección | FALTA | — |
| `[CAT 631-17 a 631-19]` vivienda habitual del causante | reducción propia con límite y permanencia | FALTA | — |
| `[CAT 631-20 y 631-21]` fincas forestales | reducción por montes gestionados | FALTA | — |
| `[CAT 631-25 y 631-26]` patrimonio cultural | reducción por bienes culturales cedidos | FALTA | — |
| `[CAT 631-27 y 631-28]` patrimonio natural | reducción propia | FALTA | — |
| `[CAT 631-29]` sobreimposición decenal | reducción para evitar la doble tributación en diez años | FALTA | — |
| `[CAT 632-1 a 632-29]` reducciones inter vivos | vivienda, empresa, participaciones, patrimonio cultural, patrimonio natural, *micromecenazgo*, etc. | FALTA (la instancia `catalunaDonaciones` no tiene ningún instrumento) | `ISDyIPAutonomico.lean`:697-706 |
| `[CAT 633-1]` tarifa general | **7 % / 11 % / 17 % / 24 % / 32 %** con tramos 50.000, 150.000, 400.000 y 800.000 € | **FALTA** (se aplica la estatal del 7,65 % al 34 %) | — |
| `[CAT 633-2]` tarifa reducida | donaciones inter vivos a Grupos I y II: **5 % / 7 % / 9 %** (tramos 200.000 y 600.000 €), con escritura pública en el plazo de un mes | FALTA | — |
| `[CAT 633-3]` coeficientes multiplicadores | tabla propia: tramos **500.000 / 2.000.000 / 4.000.000 €**; I-II 1,0000 / 1,1000 / 1,1500 / 1,2000; III 1,5882; IV 2,0000 | **PARCIAL** (los coeficientes coinciden con los estatales, pero los tramos no: el módulo usa 402.753,11 / 2.007.380,43 / 4.020.770,98) | `ISDyIPAutonomico.lean`:417-422 |
| `[CAT 633-4.1]` bonificación del cónyuge | 99 % de la cuota tributaria en sucesiones | FORMALIZADO | `ISDyIPAutonomico.lean`:692 |
| `[CAT 633-4.2.a)]` bonificación del Grupo I | porcentaje medio ponderado por tramos de base imponible: **99 % / 97 % / 95 % / 90 % / 80 % / 70 % / 60 % / 50 % / 40 % / 25 % / 20 %** (tramos 100.000, 200.000, 300.000, 500.000, 750.000, 1.000.000, 1.500.000, 2.000.000, 2.500.000, 3.000.000 y en adelante) | **DISCREPANCIA**: el módulo aplica al Grupo I la tabla del Grupo II (60/55/50/45) | `ISDyIPAutonomico.lean`:682-690
| `[CAT 633-4.2.b)]` bonificación del resto del Grupo II | **60 % / 55 % / 50 % / 45 % / 40 % / 35 % / 30 % / 25 % / 20 % / 10 % / 0 %** (tramos 100.000, 200.000, 300.000, 500.000, 750.000, 1.000.000, 1.500.000, 2.000.000, 2.500.000, 3.000.000 y en adelante) | PARCIAL (el módulo usa 60/55/50/45 sin los tramos superiores ni el 0 % final) | `ISDyIPAutonomico.lean`:682-690
| `[CAT 633-4.5]` redondeo | el porcentaje medio ponderado se trunca a dos decimales, con la regla de la milésima | FALTA | — |
| `[CAT 633-4.4]` opción excluyente | no hay bonificación si se opta por las reducciones de las subsecciones tercera a décima (salvo vivienda habitual), por la Ley 19/1995 o por cualquier reducción rogada | FALTA | — |
| `[CAT 633-4.1 bis]` violencia machista | 99 % para descendientes y ascendientes consanguíneos de causante víctima de violencia machista (Decreto-ley 5/2025, en vigor desde el 27-6-2025) | FALTA | — |
| `[CAT 634-1 a 634-3]` parejas estables, hijos del cónyuge y acogimiento | equiparaciones al cónyuge, al hijo y al ascendiente | FALTA | — |

### IP

| Instrumento | Contenido 2025 | Estado | Ubicación |
|---|---|---|---|
| `[CAT 621-1]` mínimo exento | **500.000 €** | FORMALIZADO | `ISDyIPAutonomico.lean`:805 |
| `[CAT 621-2]` tarifa | **0,210 % / 0,315 % / 0,525 % / 0,945 % / 1,365 % / 1,785 % / 2,205 % / 2,750 %**, con tramos 167.129,45 / 334.252,88 / 668.499,75 / 1.336.999,75 / 2.673.999,01 / 5.347.998,03 / 10.695.996,06 | **FALTA** (el módulo deja la escala en `none` y aplica la estatal del 0,2 % al 2,5 %) | `ISDyIPAutonomico.lean`:805 |
| `[CAT-IP DT 1.ª]` tramo de más de 20 millones | **3,480 %** desde 20.000.000 €, «mientras se mantenga vigente el ITSGF» (Decreto-ley 10/2024) | FALTA | — |
| `[CAT 622-1]` patrimonios protegidos | bonificación del 99 % de la parte de cuota de los bienes del patrimonio protegido de personas con discapacidad | FALTA | — |
| `[CAT 622-2]` propiedades forestales | bonificación del 95 % con instrumento de ordenación aprobado | FALTA | — |

## Extremadura — `EXT` (Decreto Legislativo 1/2018)

Versión aplicada a 2025: arts. 14 y 17, vigentes desde 2024-01-01 (Ley 1/2024); art. 15, de 2018;
art. 15 bis, desde 2023-01-01 (Decreto-ley 4/2023); arts. 18 a 30, de 2022 y 2023.

### ISD

| Instrumento | Contenido 2025 | Estado | Ubicación |
|---|---|---|---|
| `[EXT 16]` remisión | se aplican las reducciones del art. 20.2 LISD «con las especialidades» de los artículos siguientes | FORMALIZADO por remisión al módulo estatal | `LeyEspanola/ISD/SucesionesYDonaciones.lean` |
| `[EXT 17]` reducción por parentesco | **500.000 €** para los Grupos I y II, sin tramo por edad y sin tope | FORMALIZADO, con **duda**: el texto extremeño no dice que sustituya a la estatal; el módulo la modela como sustitutiva (`sustituyeALaEstatal := true`) | `ISDyIPAutonomicoResto.lean`:1031-1048 |
| `[EXT 18]` discapacidad | **60.000 €** (33 %-50 %) / **120.000 €** (50 %-65 %) / **180.000 €** (≥ 65 %), además de la de parentesco | FALTA | — |
| `[EXT 19]` empresa individual y negocio profesional | 99 % del valor neto, Grupos I a III y Grupo IV con contrato y antigüedad; domicilio fiscal en Extremadura cinco años | FALTA | — |
| `[EXT 19 bis]` participaciones en entidades | 99 %, con requisitos de porcentaje (5 %/20 %), funciones de dirección, ≥ 50 % del capital para el causahabiente y no cotizar | FALTA | — |
| `[EXT 20]` bonificación mortis causa | **99 %** de la cuota para los Grupos I y II, con requisito de presentar la autoliquidación en plazo | PARCIAL (el módulo no lleva el requisito de plazo) | `ISDyIPAutonomicoResto.lean`:1037-1048 |
| `[EXT 21]` donación de dinero a descendientes para primera vivienda | reducción con límites y adquisición en seis meses | FALTA | — |
| `[EXT 22]` donación de vivienda habitual a descendientes | reducción propia | FALTA | — |
| `[EXT 23]` donación de solar o derecho de sobreedificación | reducción propia | FALTA | — |
| `[EXT 24]` donación de dinero para constituir o ampliar empresa | reducción propia | FALTA | — |
| `[EXT 25]` donación de empresa, negocio y participaciones | reducción propia | FALTA | — |
| `[EXT 26]` donación de inmuebles para actividad económica | reducción propia | FALTA | — |
| `[EXT 27]` donación de empresa (mejora de la reducción estatal) | reducción propia | FALTA | — |
| `[EXT 28]` donación de explotaciones agrarias | reducción propia | FALTA | — |
| `[EXT 29]` donación de cantidades para formación | reducción propia | FALTA | — |
| `[EXT 30]` aplicación de las reducciones en donaciones | reglas comunes a las reducciones de los arts. 21 a 29 | FALTA | — |
| `[EXT 31]` equiparaciones | parejas de hecho y demás asimilaciones al cónyuge y al hijo | FALTA | — |
| `[EXT 32]` reducciones en la base imponible | regla de cierre del capítulo | FALTA | — |

### IP

| Instrumento | Contenido 2025 | Estado | Ubicación |
|---|---|---|---|
| `[EXT 14]` mínimo exento | **500.000 €** en obligación personal, con **600.000 / 700.000 / 800.000 €** según grado de discapacidad (33 %-50 %, 50 %-65 %, ≥ 65 %) | PARCIAL (el módulo tiene 500.000 €; faltan los tres tramos de discapacidad y el límite a la obligación personal está solo sugerido) | `ISDyIPAutonomicoResto.lean`:1140-1148 |
| `[EXT 15]` escala | **tabla propia**: 0,30 % / 0,45 % / 0,75 % / 1,35 % / 1,95 % / 2,55 % / 3,15 % / 3,75 %, tramos 167.129,45 / 334.252,88 / 668.499,75 / 1.336.999,01 / 2.673.999,01 / 5.347.998,03 / 10.695.996,06 | **FALTA** (se aplica la estatal, que llega al 2,5 %) | `ISDyIPAutonomicoResto.lean`:1145 |
| `[EXT 15 bis]` bonificación general | **100 %** de la cuota si es positiva | FORMALIZADO | `ISDyIPAutonomicoResto.lean`:1145-1148 |

## Región de Murcia — `MUR` (Decreto Legislativo 1/2010)

### ISD

| Instrumento | Contenido 2025 | Estado | Ubicación |
|---|---|---|---|
| `[MUR 3.Uno]` empresa, negocio y participaciones | **reducción propia del 99 %**, con requisitos de domicilio en Murcia, porcentaje 5 %/20 %, permanencia cinco años y no cotizar | FALTA | — |
| `[MUR 3.Dos]` patrimonio cultural cedido | reducción del **100 % / 99 % / 50 %** según la cesión sea permanente, de diez o más años o de más de cinco | FALTA | — |
| `[MUR 3.Tres]` fincas rústicas | **99 %** si se transmiten en un año a un agricultor profesional y se mantienen afectas cinco años | FALTA | — |
| `[MUR 3.Cinco]` deducción de la cuota | **99 %** para los Grupos I y II, sobre la cuota que resulte después de las deducciones estatales y autonómicas | FORMALIZADO | `ISDyIPAutonomicoResto.lean`:1055-1062 |
| `[MUR 3.Cuatro]` documento público | las reducciones que lo exigen deben formalizarse dentro del plazo de presentación | FALTA | — |
| `[MUR 3.Seis]` parejas de hecho | equiparación al cónyuge en reducciones, bonificaciones y coeficientes | FALTA | — |
| `[MUR 4.Uno]` donaciones de empresa y participaciones | **99 %** con requisitos de edad del donante y permanencia | FALTA | — |
| `[MUR 4.Dos]` donaciones de patrimonio cultural | **100 % / 99 % / 50 %** | FALTA | — |
| `[MUR 4.Tres]` donaciones dinerarias para empresa o economía social | reducción para Grupos III y IV con límite **300.000 €** (**450.000 €** con discapacidad ≥ 33 %) y seis meses para invertir | FALTA | — |

### IP

| Instrumento | Contenido 2025 | Estado | Ubicación |
|---|---|---|---|
| `[MUR DA 8.ª]` mínimo exento temporal | **3.700.000 €**, pero **solo para los devengos de 31-12-2023 y 31-12-2024** | **NO APLICABLE 2025** (en el devengo de 31-12-2025 rige el estatal de 700.000 €) | `ISDyIPAutonomicoResto.lean`:1155 |
| | mínimo exento 2025 | 700.000 € (estatal del art. 28 LIP) | FORMALIZADO | `ISDyIPAutonomicoResto.lean`:1155 |
| `[MUR DT 2.ª]` bonificación | **nivelación con el ITSGF**: diferencia entre la cuota íntegra del IP (tras el límite del art. 31 LIP) y la del ITSGF (tras el art. 3.Doce); añadida por la Ley 3/2025, en vigor desde el **25-7-2025** | FORMALIZADO | `ISDyIPAutonomicoResto.lean`:1155-1158 |
| escala autonómica | **no existe**; el texto no contiene ninguna escala del IP | FORMALIZADO por omisión, pero el docstring la atribuye al «art. 13», que en este decreto regula las normas de gestión del impuesto sobre las ventas minoristas (discrepancia documental D8) | `ISDyIPAutonomicoResto.lean`:117 |

## La Rioja — `RIO` (Ley 10/2017)

### ISD

| Instrumento | Contenido 2025 | Estado | Ubicación |
|---|---|---|---|
| `[RIO 34]` remisión | reducciones del art. 20.2 LISD con las especialidades del art. 35 | FORMALIZADO por remisión | `LeyEspanola/ISD/SucesionesYDonaciones.lean` |
| `[RIO 35.1]` empresa individual y negocio profesional | **99 %** (**99,5 %** si es empresa cultural) | FALTA | — |
| `[RIO 35.2]` participaciones en entidades | **99 %** (**99,5 %** si es empresa cultural) | FALTA | — |
| `[RIO 35.3]` explotaciones agrarias y fincas rústicas | **99 %** | FALTA | — |
| `[RIO 35.4]` vivienda habitual del causante | **95 %** con límite **122.606,47 €** por sujeto pasivo | FALTA | — |
| `[RIO 35.5]` incumplimiento de permanencia | comunicación en treinta días hábiles y autoliquidación | FALTA | — |
| `[RIO 37.2]` deducción de la cuota | **99 %** para los Grupos I y II, sobre la cuota que resulte después de las deducciones estatales y autonómicas | FORMALIZADO | `ISDyIPAutonomicoResto.lean`:1068-1075 |
| `[RIO 37.1]` deducción por fundaciones | 25 % de la aportación destinada a constituir o dotar una fundación riojana | FALTA | — |
| `[RIO 37 bis]` convivientes | los efectos del art. 37 se extienden a quien haya convivido quince años (diez si hubo traslado a centro asistencial) | FALTA | — |
| `[RIO 38 y 39]` reducciones inter vivos | empresa 99 %/99,5 %, participaciones 99 %/99,5 %, agrarias 99 %, *micromecenazgo* 1.000 € con tope 10.000 € | FALTA | — |
| `[RIO 41]` deducción inter vivos | **99 %** de la cuota tributaria para los Grupos I y II, con documento notarial (o transferencia en las donaciones en metálico) | FALTA (el módulo no tiene la modalidad de donaciones para La Rioja) | `ISDyIPAutonomicoResto.lean`:1068 |
| `[RIO 42]` parejas de hecho | equiparación al cónyuge con dos años de convivencia e inscripción | FALTA | — |
| `[RIO 43]` donaciones de padres a hijos para empresas | **(sin contenido)** desde la Ley 2/2018 | NO FORMALIZABLE (precepto vacío) | — |

### IP

| Instrumento | Contenido 2025 | Estado | Ubicación |
|---|---|---|---|
| `[RIO 33]` mínimo exento | **700.000 €** (redacción de la Ley 6/2024) | FORMALIZADO | `ISDyIPAutonomicoResto.lean`:1164 |
| `[RIO 33 bis]` bonificación general | 100 % de la cuota | FORMALIZADO por remisión, pero **suspendida** por la DA 4.ª | `ISDyIPAutonomicoResto.lean`:1164 |
| `[RIO DA 4.ª]` inaplicabilidad mientras exista el ITSGF | no se aplica el 33 bis; en su lugar, bonificación de **diferencia de cuotas** IP - ITSGF (en vigor desde el 1-1-2025) | FORMALIZADO | `ISDyIPAutonomicoResto.lean`:1164-1167 |
| `[RIO 33 ter]` deducción por fundaciones | **25 %** de la aportación a fundaciones riojanas | FALTA | — |

## Comunitat Valenciana — `VAL` (Ley 13/1997)

Versión aplicada a 2025: art. 8 en la redacción de la Ley 5/2025 (**efectos para los hechos
imponibles devengados desde el 31-12-2025 inclusive**); art. 9, de 2021; arts. 10 y 12, de 2023 y
2024; art. 12 bis, en la redacción vigente a 31-12-2025 (la del 1-6-2026 es posterior).

### ISD

| Instrumento | Contenido 2025 | Estado | Ubicación |
|---|---|---|---|
| `[VAL 10.Uno.a)]` reducción por parentesco | Grupo I: **100.000 € + 8.000 € por año menor de 21, tope 156.000 €**; Grupo II: **100.000 €**, declaradas análogas a las estatales | FORMALIZADO | `ISDyIPAutonomico.lean`:735-752 |
| `[VAL 10.Uno.b)]` discapacidad | **120.000 €** (≥ 33 %) y **240.000 €** (≥ 65 % o discapacidad intelectual o mental permanente ≥ 33 %) | FALTA | — |
| `[VAL 10.Uno.c)]` vivienda habitual del causante | **95 %** con límite **150.000 €** por sujeto pasivo | FALTA | — |
| `[VAL 10.Dos.1.º]` empresa agrícola | 99 % del valor neto | FALTA | — |
| `[VAL 10.Dos.2.º]` patrimonio cultural valenciano | **95 % / 75 % / 50 %** según la cesión sea de más de 20, 10 o 5 años | FALTA | — |
| `[VAL 10.Dos.3.º y 4.º]` empresa, negocio y participaciones | 99 % con requisitos de actividad, porcentaje y permanencia | FALTA | — |
| `[VAL 10 bis]` reducciones inter vivos | parentesco (Grupos I y II), discapacidad **240.000 €**, empresa agrícola, empresa y participaciones (99 %), donaciones de dinero a mujeres víctimas de violencia de género (**95 %**) | FALTA (la instancia `valencianaDonaciones` solo tiene la reducción por parentesco) | `ISDyIPAutonomico.lean`:754-766 |
| `[VAL 11]` tarifa | **tabla propia** desde el 7,65 % hasta el **34,00 %**, con tramos 7.993,46 / 15.662,38 / 23.493,56 / … (redacción de la Ley 7/2023) | **FALTA** (se aplica la estatal, cuyos tramos son 8.313,20 / 16.001,35 / …) | — |
| `[VAL 12]` coeficientes multiplicadores | tabla propia con tramos **390.657,87 / 1.965.309,58 / 3.936.629,28 €**; I-II 1,0000 / 1,0500 / 1,1000 / 1,2000; III 1,5882 / 1,6676 / 1,7471 / 1,9059; IV 2,0000 / 2,1000 / 2,2000 / 2,4000 | **FALTA** (se aplican los estatales con tramos 402.753,11 / 2.007.380,43 / 4.020.770,98) | `ISDyIPAutonomico.lean`:417-422 |
| `[VAL 12 bis.1.a)]` bonificación mortis causa | **99 %** para los Grupos I y II | FORMALIZADO | `ISDyIPAutonomico.lean`:735-752 |
| `[VAL 12 bis.1.b)]` bonificación inter vivos | **99 %** para cónyuge, padres, hijos, nietos y abuelos, con documento público | FORMALIZADO | `ISDyIPAutonomico.lean`:754-766 |
| `[VAL 12 bis.1.c)]` discapacidad | **99 %** para ≥ 65 % o discapacidad intelectual o mental permanente ≥ 33 % | FALTA | — |
| `[VAL 12 bis.2]` Grupo III | **ninguna bonificación en 2025**: el 25 % rige desde el **1-6-2026** y el 50 % desde el 1-6-2027 (Ley 5/2025, DT 2.ª y DF 4.ª) | **DISCREPANCIA** (el módulo aplica 2500 pb en 2025) | `ISDyIPAutonomico.lean`:745-766 |
| `[VAL 12 ter]` plazos de presentación | **seis meses** en mortis causa; **un mes** en los demás supuestos; un mes para la autoliquidación por incumplimiento | FALTA | — |
| `[VAL 12 quáter]` parejas de hecho | equiparación al cónyuge | FALTA | — |

### IP

| Instrumento | Contenido 2025 | Estado | Ubicación |
|---|---|---|---|
| `[VAL 8]` mínimo exento | **1.000.000 €** para el devengo de 31-12-2025 (Ley 5/2025; la redacción anterior fijaba 500.000 € y 1.000.000 € para discapacidad) | **DISCREPANCIA**: el módulo aplica 2.000.000 €, que es la cifra de la Ley 5/2026 con efectos desde el 11-8-2026 | `ISDyIPAutonomico.lean`:842-847 |
| | mínimo exento para discapacidad | la redacción vigente a 31-12-2025 (1.000.000 €) ya no contiene el párrafo que elevaba el mínimo a 1.000.000 € para discapacidad: queda absorbido por la cifra general | PARCIAL: el módulo no distingue y no hay nada que distinguir en 2025 | — |
| `[VAL 9]` escala | 0,25 % / 0,37 % / 0,62 % / 1,12 % / 1,62 % / 2,12 % / 2,62 % / **3,50 %**, tramos 167.129,45 / 334.252,88 / 668.499,75 / 1.336.999,51 / 2.673.999,01 / 5.347.998,03 / 10.695.996,06 | FORMALIZADO (los ocho tramos y las cuotas coinciden con el texto) | `ISDyIPAutonomico.lean`:822-847 |
| `[VAL 9 bis]` deducciones | deducciones de la cuota por determinados bienes | FALTA | — |
| | bonificación general | no existe bonificación general del IP | FORMALIZADO | `ISDyIPAutonomico.lean`:842 |

## DISCREPANCIAS (cifra o regla del repo que no coincide con el texto oficial)

Cada una indica la ubicación en el repo, la cifra del repo y la del texto oficial.

**D1 — Madrid no tiene reducción propia por parentesco (falso).** El docstring de cabecera
(`ISDyIPAutonomico.lean`:47-49) y `madridSucesiones`:609 afirman que Madrid «carece de reducción por
parentesco y toma la estatal». El art. 21.Uno.1 del texto refundido fija **16.000 €** (Grupo II),
**16.000 € + 4.000 € por año menor de 21 con tope 48.000 €** (Grupo I) y **8.000 €** (Grupo III), y
dice expresamente que «sustituyen a las análogas del Estado». Repo: 15.956,87 € (Grupo II) y
47.858,59 € (Grupo I, vía estatal). Diferencia en el caso del test `madrid_hijo_de_30_anios`
(`ISDyIPAutonomico.lean`:860): base liquidable 484.043,13 € con el repo y 484.000 € con el texto.

**D2 — Madrid: coeficientes multiplicadores.** `cuotaTributaria` del módulo aplica el art. 22.2 LISD
(tramos 402.753,11 / 2.007.380,43 / 4.020.770,98 €). El art. 24 de la norma madrileña fija tramos de
**403.000 / 2.008.000 / 4.021.000 €**. Caso: patrimonio preexistente de 402.800 €, Grupo II → 1,1000
en el repo y 1,0000 en Madrid.

**D3 — Madrid: fecha de la Ley 2/2025.** El docstring dice «Ley 2/2025, de 26 de junio». El texto
consolidado (Ref. `BOE-A-2025-19345`) dice **«Ley 2/2025, de 25 de junio»**. El efecto (50 % del Grupo
III y el nuevo art. 25.2.a) desde el 1-7-2025) sí está verificado.

**D4 — Cataluña: la bonificación del Grupo I no es la del Grupo II.** `catalunaSucesiones`:667-696
aplica a `descendienteMenor21` los escalones 60 % / 55 % / 50 % / 45 % del art. 633-4.2.b) (resto del
Grupo II). El art. 633-4.2.a) fija para el Grupo I **99 % / 97 % / 95 % / 90 % / 80 % / 70 % / 60 % /
50 % / 40 % / 25 % / 20 %**. Caso: base imponible de 100.000 € y cuota de 10.000 € → bonificación de
9.900 € con el texto (99 %) y de 6.000 € con el repo (60 %).

**D5 — Cataluña: tarifa propia no aplicada.** El módulo liquida con el art. 21.2 LISD (7,65 % a
34 %). El art. 633-1 fija **7 % / 11 % / 17 % / 24 % / 32 %** (tramos 50.000, 150.000, 400.000 y
800.000 €). Caso: base liquidable de 800.000 € → 153.000 € de cuota con la catalana y 200.122,67 € con la
estatal; en el primer tramo el 7 % catalán frente al 7,65 % estatal, y en el último el 32 % frente al
34 %.

**D6 — Cataluña: tramos de los coeficientes.** El módulo usa 402.753,11 / 2.007.380,43 / 4.020.770,98;
el art. 633-3 usa **500.000 / 2.000.000 / 4.000.000 €**. Caso: patrimonio preexistente de 450.000 €,
Grupo II → 1,0000 en el texto catalán y 1,1000 en el repo.

**D7 — Galicia: coeficientes de los Grupos I y II.** El art. 10 fija **1,0000 en todos los tramos**
para los Grupos I y II y el primer tramo en **402.678,11 €**; el repo aplica la tabla estatal
(1,1000 / 1,1500 / 1,2000 desde 402.753,11 €). Caso: patrimonio preexistente de 500.000 €, Grupo II →
1,0000 en Galicia y 1,1000 en el repo.

**D8 — Galicia: reducción del Grupo I ausente (reconocida).** El propio docstring
(`ISDyIPAutonomico.lean`:66-75) admite que la instancia gallega no transcribe la reducción del
art. 6.Dos.a) —**1.000.000 € + 100.000 € por año menor de 21, tope 1.500.000 €**— y que el menor de
veintiún años solo resta los 47.858,59 € estatales. El texto dice que esa reducción **sustituye** a la
estatal y que es de **1.000.000 €** también para el Grupo II.

**D9 — Región de Murcia: escala del IP inexistente.** El docstring
(`ISDyIPAutonomicoResto.lean`:117) atribuye al «art. 13 del Decreto Legislativo 1/2010» una escala del
IP que «reproduce exactamente la estatal». El art. 13 de esa norma regula las **normas de gestión del
impuesto sobre las ventas minoristas de determinados hidrocarburos**; la norma murciana no contiene
ninguna escala del IP.

**D10 — Comunitat Valenciana: mínimo exento del IP.** `parametrosIPValenciana`:842 fija
**2.000.000 €**. El texto vigente para los hechos imponibles devengados desde el **31-12-2025** (art. 8,
redacción de la Ley 5/2025) fija **1.000.000 €**; los 2.000.000 € son de la Ley 5/2026 con efectos
desde el 11-8-2026. Caso: patrimonio de 2.500.000 € → base liquidable de 1.500.000 € con el texto de
2025 y de 500.000 € con el repo.

**D11 — Comunitat Valenciana: bonificación del Grupo III.** `valencianaSucesiones`:735-752 y
`valencianaDonaciones`:754-766 aplican **25 %** (2500 pb) al colateral. En 2025 el Grupo III **no tiene
bonificación**: el art. 12 bis.2, en la redacción de la Ley 5/2025, la fija en el 25 % «con efectos
desde el 1 de junio de 2026» y en el 50 % desde el 1-6-2027. Caso: cuota de 10.000 € de un hermano →
0 € de bonificación en 2025 y 2.500 € en el repo.

**D12 — Comunitat Valenciana: tarifa y coeficientes propios.** El módulo usa la escala estatal
(tramos 8.313,20 / 16.001,35 / …). El art. 11 fija **tramos propios** (7.993,46 / 15.662,38 /
23.493,56 / …, del 7,65 % al 34 %), y el art. 12, coeficientes con tramos **390.657,87 / 1.965.309,58 /
3.936.629,28 €**. Caso: patrimonio preexistente de 400.000 €, Grupo III → 1,5882 en ambos, pero a
partir de 390.657,87 €; con 400.000 € y Grupo IV el módulo da 2,0000 y el texto valenciano 2,1000.

**D13 — El docstring dice que solo Andalucía, Galicia y la Valenciana tienen escala propia.** El
párrafo «La escala aplicada al ISD es siempre la estatal» (`ISDyIPAutonomico.lean`:77-86) cita como no
transcritas las escalas de Andalucía, Galicia y la Valenciana. Faltan **Cataluña** (art. 633-1) y
**Madrid** (art. 23, idéntica a la estatal, por lo que no cambia resultados).

**D14 — Extremadura: el carácter sustitutivo no consta (duda, no cifra).** El módulo clasifica la
reducción de 500.000 € del art. 17 como sustitutiva de la estatal (`reduccionExtremenia`, con
`sustituyeALaEstatal := true`). El texto extremeño se limita a decir que los causahabientes «podrán
aplicarse una reducción en la base imponible de 500.000 euros» y que las estatales rigen «con las
especialidades» de los artículos siguientes; el efecto sustitutivo es la lectura ordinaria del
art. 20.2, párrafo final, LISD, pero no está escrito en la norma autonómica. Caso: herencia de
600.000 € a un hijo → 100.000 € de base liquidable si sustituye y 84.043,13 € si se acumula.

## SIN VERIFICAR

* **S1** — BOCM núm. 152, de 27 de junio de 2025 (número y fecha del boletín que cita el docstring de
  `madridSucesiones`): no se ha descargado el BOCM. El dato de la ley (25-6-2025), el contenido y la
  fecha de efectos (1-7-2025) sí están verificados en el texto consolidado.
* **S2** — Efectos temporales del **Decreto-ley 14/2025, de 26 de diciembre** (Comunitat Valenciana),
  que modifica el art. 10.Uno.b) y el art. 12 bis.1.c): el consolidado solo da la fecha de vigencia del
  texto (30-12-2025), no la de aplicación a los devengos de 2025.
* **S3** — Galicia, art. 7.Tres: se ha leído el primer tramo de la tabla de la vivienda habitual
  (**99 % hasta 150.000 €** de valor real y límite 600.000 €); los tramos intermedios de la tabla (los
  porcentajes para valores superiores) no se han transcrito.
* **S4** — Cataluña, arts. 631-3 a 631-29 y 632-1 a 632-29: verificados la existencia, la rúbrica y las
  cifras principales (95 % / 97 % en participaciones, 95 % en empresa), pero **no** todos los
  requisitos, límites y permanencias. Las tareas del JSON los dejan como «leer el artículo y
  transcribir sus cifras antes de formalizar».
* **S5** — Extremadura, arts. 21 a 30 (donaciones a descendientes): identificados por rúbrica; **no**
  se han leído íntegros ni verificado sus límites numéricos.
* **S6** — Murcia, arts. 4.Uno a 4.Tres: verificados los porcentajes (99 %, 100/99/50 %,
  300.000 / 450.000 €) pero no la totalidad de los requisitos.

## FUERA DE ALCANCE 2025 (anotado, no inventariado)

* **Madrid**: Ley 3/2026, de 30 de junio (Ref. `BOE-A-2026-16019`), vigente desde el **1-7-2026**:
  reestructura los arts. 21 y 22, sube la reducción de empresa a **99 %** y separa la vivienda
  habitual en un apartado propio. No rige en 2025.
* **Comunitat Valenciana**: Ley 5/2026, de 31 de julio (Ref. `BOE-A-2026-19331`): mínimo exento del IP
  de **2.000.000 €** desde el **11-8-2026**.
* **Comunitat Valenciana**: Ley 5/2025, de 30 de mayo (Ref. `BOE-A-2025-11959`): bonificación del
  Grupo III del **25 % desde el 1-6-2026** y del **50 % desde el 1-6-2027** (DT 2.ª y DF 4.ª).
* **Región de Murcia**: DA 8.ª, mínimo exento de **3.700.000 €** limitado a los devengos de
  **31-12-2023 y 31-12-2024**.
* **Cataluña**: la tarifa del IP de más de 20 millones (**3,480 %**) rige «mientras se mantenga vigente
  el ITSGF»; en 2025 sigue vigente, así que **sí** está en alcance, pero su continuidad depende de la
  del impuesto estatal.

## Resumen por estado

Unidades inventariadas (una por instrumento y Comunidad): **134**.

| Estado | Unidades |
|---|---|
| FORMALIZADO | 27 |
| PARCIAL | 8 |
| **FALTA** | **94** |
| DISCREPANCIA (cifra del repo contra el texto) | 3 filas de tabla + 14 discrepancias detalladas (D1 a D14) |
| NO APLICABLE 2025 | 1 (mínimo exento murciano de 3.700.000 €) |
| NO FORMALIZABLE | 1 (art. 43 riojano, sin contenido) |

Lectura de conjunto: la capa autonómica modela hoy **un solo eje** —el parentesco— y liquida siempre
con la tarifa y los coeficientes estatales. De las siete Comunidades, **ninguna** tiene formalizada su
tarifa propia (Cataluña, Galicia y la Valenciana la tienen; Madrid la reproduce idéntica), y **ninguna**
tiene formalizados los coeficientes propios (Madrid, Galicia, Cataluña y la Valenciana difieren de los
estatales al menos en los tramos). Los tres instrumentos con más impacto recaudatorio que faltan son,
por este orden: las tarifas propias, los coeficientes propios y las reducciones por vivienda habitual y
empresa familiar (que en Madrid, Galicia, Cataluña, La Rioja y la Valenciana alcanzan el 95 % o el 99 %
de un bien que hoy tributa íntegro).

Las tareas del inventario están en [`s3b.json`](s3b.json): 90 tareas atómicas con fichero destino
nuevo por Comunidad e impuesto, conforme al patrón `LeyEspanola/Territorial/CCAA/<Comunidad>/<ISD|IP>.lean`.
