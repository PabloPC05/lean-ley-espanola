# s5 — Autónomos: cotización al RETA por ingresos reales y bonificaciones (ejercicio 2025)

Inventario de cobertura del bloque **cotización de los trabajadores por cuenta propia** (solo lectura del
repo; se escriben únicamente este fichero y `s5_reta_cot.tareas.json`). No se ha formalizado nada.

Módulo auditado: `LeyEspanola/Autonomos/CotizacionRETA.lean` (1.141 líneas: 62 `def`, 9
`structure`/`inductive`, 28 `theorem`, 82 `example`). Es el **único** fichero del repo que cita TRLGSS,
LETA, RGCot, RGRec o LTMAR (`grep -rn "TRLGSS\|LETA \|RGCOT\|RGREC\|LTMAR" --include=*.lean -l` devuelve
solo ese módulo), de modo que la cobertura de esta unidad no recibe ayuda de ningún otro.

Alcance: TRLGSS arts. 28-30, 127 bis, DT 43.ª y Título IV arts. 305-318 (con 310 bis y 313 bis);
RDL 13/2022 DTs 1.ª-7.ª y DAs; LETA arts. 30-38 quinquies; Orden PJC/178/2025 arts. 3, 18, 19, 20 y 37;
RGCot arts. 43-46; RGRec (recargos, intereses, plazo, prescripción, devolución); LTMAR arts. 4, 8, 9, 10,
11, 12 y DA 5.ª.

## 0. Cómo se ha fijado el texto vigente en 2025

Se trabaja sobre los textos consolidados ya descargados en `…/scratchpad/boe/txt25/`, que son la versión
con `fecha_vigencia ≤ 20251231`. Solo tres preceptos del alcance tienen versiones posteriores y se han
leído en su redacción de 2025: TRLGSS arts. 309 (modificado con efectos 2027-01-01), 318 (versión de
2025-05-01, modificado en 2026-10-21) y LETA art. 36 (versión 2023-01-01, modificado en 2026-09-03).

Comprobaciones de fuente hechas para este inventario:

- **La tabla de 2025 no está en el XML ni en el TXT de la API**: los `<tabla>` del BOE no viajan en
  `…/texto` ni en `…/texto/bloque/<id>`. Se ha verificado en el HTML consolidado
  (`https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780`) y en el bloque `dt` del RDL 13/2022. Las dos
  tablas coinciden entre sí y con las constantes del módulo, céntimo a céntimo.
- **La base mínima del grupo 7 del Régimen General** (1.381,20 €/mes en 2025) se ha verificado en la
  tabla del art. 3 de la Orden PJC/178/2025, que tampoco viaja en el XML.
- **El SMI de 2025** (1.184 €/mes) consta en el art. 1 del RD 87/2025; los 16.576 € anuales son
  14 mensualidades, no un importe que el real decreto escriba.
- **Ley 47/2015**: el identificador del encargo (`BOE-A-2015-11345`) es erróneo — corresponde a una
  resolución del Banco de España. El correcto es **`BOE-A-2015-11346`** (verificado en el sumario del
  BOE de 22-10-2015). Se ha descargado allí (`/tmp/s5_reta_cot_boe/ltmar/texto.xml`).

## 1. Qué hay formalizado (y qué no) en `CotizacionRETA.lean`

| Pieza | Ubicación | Citas | Estado |
|---|---|---|---|
| `Criterios` (2 bifurcaciones: deducción sobre cuotas, prórroga sobre computable) | `CotizacionRETA.lean:133` | TRLGSS 308.1.c.1.ª, 308.1.c.2.ª; LETA 38ter.2 | FORMALIZADO |
| `ClaseAutonomo` (persona física / societario) y deducción 7 % / 3 % con 90 días | `:153`, `:163`, `:171` | TRLGSS 305.2.b), 305.2.e), 308.1.c.2.ª | FORMALIZADO |
| `MetodoEstimacion` y rendimiento computable (directa con cuotas, objetiva, agraria) | `:178`, `:193`, `:208` | TRLGSS 308.1.c.1.ª | FORMALIZADO |
| Promedio mensual (÷12) | `:214` | TRLGSS 308.1.c.3.ª | PARCIAL (sin prorrata por días de alta) |
| Tramos, tabla reducida (3) y general (12) de 2025 | `:269`-`:426` | Orden PJC/178/2025 18.1; RDL 13/2022 DT1.2 | FORMALIZADO |
| `Tramo.admiteBase`, consecutividad, `tramoAplicable` | `:281`-`:450` | TRLGSS 308.1.a.1.ª, 308.1.a.2.ª | FORMALIZADO |
| Base mínima societarios/colaboradores 1.000 € y regla de los 90 días | `:322`, `:332` | TRLGSS 308.1.a.4.ª; Orden 18.4; RDL 13/2022 DT7 | FORMALIZADO |
| Base de oficio = mínima del tramo 1 | `:337` | TRLGSS 308.1.a.5.ª | PARCIAL (base sí; exclusión de regularización no) |
| Tipos 28,30 + 1,30 + 0,90 + 0,10 + 0,80 = 31,40 %; cuota mensual y anual | `:484`-`:518` | TRLGSS 308.1.b); Orden 18.2, 37.5, 37.6 | FORMALIZADO |
| Cuota reducida 80 €, 12 + 12 meses bajo el SMI, no regularización del primer periodo | `:543`-`:666` | LETA 38ter.1, .2, .6; RDL 13/2022 DT5 | FORMALIZADO |
| Base de prestaciones durante la cuota reducida | `:622` | LETA 38ter.5 | FORMALIZADO |
| Años de baja exigidos (2 / 3) | `:617` | LETA 38ter, párr. introductorio; 38ter.4 | FORMALIZADO |
| Regularización: dentro del tramo, a ingresar, a devolver, base superior DT 6.ª | `:676`-`:821` | TRLGSS 308.1.c.4.ª; RDL 13/2022 DT6; Orden 18.5 | FORMALIZADO |
| Base definitiva sin declaración (RG 7) | `:739` | TRLGSS 308.1.c.5.ª | PARCIAL (no se conecta con la regularización) |
| Plazos: último día del mes siguiente; 30 de abril del año siguiente | `:828`-`:862` | TRLGSS 308.1.c.4.ª | FORMALIZADO |

Límites estructurales del módulo (lo que ninguna tarea pequeña puede arreglar sin tocar el diseño):

1. **Un solo ejercicio.** Los tramos y los tipos son `def` sueltos (`tablaGeneral2025`, `tipos2025`).
   No hay estructura de parámetros anuales, así que no se puede reutilizar para 2024 ni 2026, ni comparar
   dos ejercicios. Bloquea: regularización de un año distinto, tests de la escala del MEI.
2. **No hay días.** Todo es mensual/anual con doce mensualidades fijas. RGCot 44.2.a) y 46.2 exigen
   promediar por días naturales de alta y prorratear bases y límites del tramo cuando el mes está
   incompleto. Es el defecto de fondo más importante: sin días no hay regularización fiel.
3. **No hay colectivo.** Solo distingue persona física / societario. Faltan IVC, cooperativas con sistema
   intercooperativo, artistas de bajos ingresos, venta ambulante, pluriactividad y el grupo primero del
   Mar, cada uno con su base mínima o su no sujeción a regularización.
4. **No hay bonificaciones.** Las ocho bonificaciones de la LETA de este bloque (arts. 30, 35, 36, 37,
   38, 38 bis, 38 quater, 38 quinquies) no existen: la cuota reducida es el único beneficio modelado.
5. **No hay recaudación.** Recargos, intereses, plazo de ingreso, prescripción y devolución de ingresos
   indebidos están fuera: el módulo solo conoce el plazo de la diferencia de regularización.

## 2. Cobertura por norma

Leyenda de estados: **F** = FORMALIZADO, **P** = PARCIAL, **X** = FALTA, **NF** = NO FORMALIZABLE
(motivo), **FA** = FUERA DE ALCANCE 2025 (motivo). Las URLs de las tablas son
`https://www.boe.es/buscar/act.php?id=<ID>#<ancla>`.

### 2.1 TRLGSS (RDLeg 8/2015) — `BOE-A-2015-11724`

Cobertura: **7 F / 11 P / 27 X / 3 NF / 3 FA** sobre 45 unidades → **27,8 %** ponderado.

| unidad | estado | ubicación | nota | fuente |
|---|---|---|---|---|
| 28 (efectos de la falta de pago: recargo + intereses) | X | — | es la norma de reenvío del 308.1.b) párr. 2.º; el módulo no la tiene | [a28](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a28) |
| 29.3-29.4 (liquidación simplificada: no exigibles 29.1 y 29.2) | X | — | decide qué rama del art. 30.1 se aplica al RETA: al usar liquidación simplificada, la 30.1.a) | [a29](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a29) |
| 30.1.a) (10 % / 20 %) | X | — | — | [a30](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a30) |
| 30.1.b) (20 % / 35 %) | X | — | — | [a30](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a30) |
| 30.2 (20 % para recursos distintos de cuotas) | X | — | — | [a30](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a30) |
| 127 bis (MEI) | P | `:506` | el 0,80 % está en `tipos2025`; falta la regla general (1,2 pp), la no bonificabilidad y la excepción del Mar | [a127bis](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a127bis) |
| DT 43.ª (escala 2023-2050) | P | `:506` | solo el escalón de 2025; la escala completa y su reparto empresa/trabajador no están | [dt43](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#dtcuadragesimatercera) |
| 305.1 (campo de aplicación: habitualidad, personal, directa) | X | — | encuadramiento: predicado decidible sobre hechos | [a305](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a305) |
| 305.2.a) (SETA agrario) | X | — | — | [a305](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a305) |
| 305.2.b) (consejeros/administradores con control efectivo) | P | `:153` | hay clase «societario» para la deducción del 3 %; falta el control efectivo y sus tres presunciones | [a305](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a305) |
| 305.2.c) (socios industriales de colectivas y comanditarias) | X | — | — | [a305](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a305) |
| 305.2.d) (comuneros y sociedades civiles irregulares) | X | — | — | [a305](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a305) |
| 305.2.e) (socios trabajadores de laborales, 50 %) | P | `:153` | igual que b): clase sin control efectivo | [a305](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a305) |
| 305.2.f) (TRADE) | FA | — | otra unidad (TRADE / LETA 11-18) | [a305](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a305) |
| 305.2.g)-j) (colegios, notarios, registradores, estatutarios) | X | — | encuadramiento por colectivo | [a305](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a305) |
| 305.2.k) (cónyuge y parientes colaboradores) | P | `:322`, `:332` | solo la base mínima de 1.000 €; falta el encuadramiento y la responsabilidad subsidiaria | [a305](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a305) |
| 305.2.l)-n) (venta ambulante cooperativa, artistas, inclusión reglamentaria) | X | — | — | [a305](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a305) |
| 306 (exclusiones: marítimo-pesquero y sociedades de mera administración) | X | — | — | [a306](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a306) |
| 307 (afiliación, altas, bajas y variaciones) | X | — | remite a plazos reglamentarios; modelable como obligación con plazo | [a307](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a307) |
| 308.1 párr. 1-4 (cotización por rendimientos; tablas por LPGE; límite del tramo 1) | P | `:318`, `:429` | el límite de 1.166,70 se toma de la tabla, no de la base mínima del RG (§4.1) | [a308](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a308) |
| 308.1.a).1.ª (elegir base dentro de la tabla general) | F | `:364`-`:442` | — | [a308](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a308) |
| 308.1.a).2.ª (tabla reducida por debajo del tramo 1 general) | F | `:343`-`:433` | — | [a308](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a308) |
| 308.1.a).3.ª (deber de cambiar la base; hasta 6 veces al año) | X | — | con RGCot 45: efectos 1-marzo, 1-mayo, 1-julio, 1-septiembre, 1-noviembre, 1-enero | [a308](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a308) |
| 308.1.a).4.ª (base mínima b), e), k): RG 7 desde los 90 días) | F | `:322`, `:332` | — | [a308](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a308) |
| 308.1.a).5.ª (base en alta de oficio y en alta fuera de plazo) | P | `:337` | falta el «no resultará de aplicación el procedimiento de regularización» de esos periodos | [a308](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a308) |
| 308.1.a).6.ª (carácter provisional de la base) | P | `:728` | implícito en la regularización; no hay predicado de provisionalidad | [a308](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a308) |
| 308.1.b) (tipos de la LPGE y cuota) | F | `:484`-`:518` | — | [a308](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a308) |
| 308.1.b) párr. 2.º (falta de ingreso → arts. 28 y ss.) | X | — | enlace con recargos e intereses | [a308](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a308) |
| 308.1.c).1.ª (rendimiento computable por método) | F | `:193`-`:208` | — | [a308](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a308) |
| 308.1.c).1.ª párr. 5.º-7.º (societarios, cooperativas, entidades en atribución) | P | `:193` | el módulo recibe el importe ya calculado; no modela el cómputo de rendimientos íntegros ni la suma de rendimientos de trabajo | [a308](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a308) |
| 308.1.c).2.ª (deducción 7 % / 3 %) | F | `:163`-`:171` | — | [a308](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a308) |
| 308.1.c).3.ª (distribución proporcional en el periodo y regularización) | P | `:214`, `:728` | reparto fijo ÷12; falta la distribución proporcional a los días | [a308](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a308) |
| 308.1.c).4.ª (ingreso de la diferencia / devolución de oficio, plazos, sin interés ni recargo) | F | `:728`-`:862` | — | [a308](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a308) |
| 308.1.c).4.ª párr. 3.º-4.º (deudas de cuotas no ingresadas no se devuelven; recargos e intereses nunca) | X | — | regla de no devolución con contenido propio | [a308](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a308) |
| 308.1.c).5.ª (base definitiva sin declaración del IRPF) | P | `:739` | existe la función pero la regularización no la usa como caso | [a308](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a308) |
| 308.1.c).6.ª (modificación posterior de rendimientos; devolución de lo indebido) | X | — | el docstring lo da por no formalizado, pero tiene regla de cuantía y de plazo | [a308](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a308) |
| 308.2 (remisión al capítulo III del título I) | NF | `:117` | remisión en bloque, sin regla de cálculo propia | [a308](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a308) |
| 309.1 (bases ya usadas para una prestación quedan definitivas) | X | — | exclusión de regularización con efecto sobre la base | [a309](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a309) |
| 309.2 (IT > 60 días: paga la mutua o el SEPE) | X | — | — | [a309](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a309) |
| 310.1 (jubilación activa: IT y CP + solidaridad 9 %) | X | — | — | [a310](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a310) |
| 310.2 (pensionista en mutualidad alternativa: 9 % sobre la mínima del tramo 1) | X | — | — | [a310](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a310) |
| 310 bis (artistas perceptores de jubilación) | X | — | — | [a310bis](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a310bis) |
| 311 (exención desde la edad de jubilación, salvo IT y CP) | X | — | — | [a311](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a311) |
| 312 (base mínima de autónomos con 10+ trabajadores) | FA | — | **derogado** por RDL 13/2022 (efectos 1-1-2023) | [a312](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a312) |
| 313 (pluriactividad: reintegro del 50 % con tope del 50 % de las cuotas de CC) | X | — | con Orden 18.8 (16.672,66 €) y plazo de 4 meses | [a313](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a313) |
| 313 bis (artistas de bajos ingresos) | X | — | base de 526,14 € en 2025 (Orden 18.11) y reglas de no regularización | [a313bis](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a313bis) |
| 314 (acción protectora) | NF | — | remisión al art. 42; el requisito de estar al corriente es condición de prestaciones | [a314](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a314) |
| 315 (IT obligatoria, salvo cobertura en otro régimen) | X | — | el inciso de la Orden 18.2.a) (coeficiente 0,055) depende de este artículo | [a315](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a315) |
| 316 (CP obligatorias; concepto de AT y EP) | X | — | determina qué tipo de CP se aplica | [a316](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a316) |
| 317 (acción protectora del TRADE) | FA | — | otra unidad (TRADE) | [a317](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a317) |
| 318 (normas aplicables a las prestaciones) | NF | — | remisión a los capítulos del título II | [a318](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724#a318) |

### 2.2 RDL 13/2022 (`BOE-A-2022-12482`)

Cobertura: **1 F / 3 P / 3 X / 2 NF / 4 FA** sobre 7 unidades → **35,7 %**.

| unidad | estado | ubicación | nota | fuente |
|---|---|---|---|---|
| DT 1.ª.1 (despliegue gradual en 9 años) | NF | — | calendario y mandato de diálogo social | [dt1](https://www.boe.es/buscar/act.php?id=BOE-A-2022-12482#dtprimera) |
| DT 1.ª.2 (cotización por rendimientos 2023-2025 y tablas) | P | `:343`-`:426` | la tabla de 2025 está transcrita; falta el rango de elección («entre la base del tramo y la máxima») y las columnas de 2023 y 2024 | [dt1](https://www.boe.es/buscar/act.php?id=BOE-A-2022-12482#dtprimera) |
| DT 1.ª.3-1.ª.5 (calendario 2026, evaluación, régimen definitivo) | NF | — | mandatos al Gobierno | [dt1](https://www.boe.es/buscar/act.php?id=BOE-A-2022-12482#dtprimera) |
| DT 2.ª (base de 2023 para quien cotizaba a 31-12-2022) | FA | — | agotada: solo 2023 | [dt2](https://www.boe.es/buscar/act.php?id=BOE-A-2022-12482#dtsegunda) |
| DT 3.ª (subsistencia de los beneficios de los arts. 31, 31 bis, 32 y 32 bis LETA) | X | — | aplicable en 2025 a quien los disfrutaba antes de 2023; base de referencia 960,60 € y sin regularización | [dt3](https://www.boe.es/buscar/act.php?id=BOE-A-2022-12482#dttercera) |
| DT 4.ª (base de 960 € a efectos de pensión, 2023-2024) | FA | — | solo 2023 y 2024 | [dt4](https://www.boe.es/buscar/act.php?id=BOE-A-2022-12482#dtcuarta) |
| DT 5.ª (80 € y, desde el mes 25, 160 €) | P | `:543`, `:553` | 80 € sí; 160 € y los 24 + 36 meses del art. 38 ter.10, no | [dt5](https://www.boe.es/buscar/act.php?id=BOE-A-2022-12482#dtquinta) |
| DT 6.ª (conservación de base superior a 31-12-2022) | F | `:703`-`:717` | — | [dt6](https://www.boe.es/buscar/act.php?id=BOE-A-2022-12482#dtsexta) |
| DT 7.ª (base mínima de colaboradores y societarios) | P | `:322` | la constante de 1.000 € es fiel a la Orden 18.4, pero la DT 7.ª **no fija** esa cifra para 2025: la remite a la LPGE (§4.2) | [dt7](https://www.boe.es/buscar/act.php?id=BOE-A-2022-12482#dtseptima) |
| DA 1.ª (bases desde 2032) | FA | — | ejercicio posterior al inventariado | [da1](https://www.boe.es/buscar/act.php?id=BOE-A-2022-12482#daprimera) |
| DA 2.ª (miembros de institutos de vida consagrada: sin cotización por rendimientos) | X | — | con Orden 18.9: base ≥ mínima del tramo 3 reducida y sin regularización | [da2](https://www.boe.es/buscar/act.php?id=BOE-A-2022-12482#dasegunda) |
| DA 3.ª (previsión social empresarial del autónomo) | FA | — | materia de IS/IRPF | [da3](https://www.boe.es/buscar/act.php?id=BOE-A-2022-12482#datercera) |
| DA 4.ª (cooperativas con sistema intercooperativo: sin cotización por rendimientos desde 1-1-2025) | X | — | con Orden 18.10: base ≥ mínima del tramo 1 general y sin regularización. Atención: la añadió el RDL 9/2024, se dejó sin efecto en enero de 2025 y la volvió a añadir el art. 70 del RDL 1/2025 | [da4](https://www.boe.es/buscar/act.php?id=BOE-A-2022-12482#dacuarta) |

### 2.3 LETA (Ley 20/2007) — `BOE-A-2007-13409`

Cobertura: **5 F / 3 P / 15 X / 2 NF / 2 FA** sobre 23 unidades → **28,3 %**.

| unidad | estado | ubicación | nota | fuente |
|---|---|---|---|---|
| 30 (conciliación: 100 % de la cuota de CC durante 12 meses, con contratación) | X | — | base media de los 12 meses; 50 % si el contrato es a tiempo parcial; reintegro si no se mantiene | [a30](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a30) |
| 31 (reducción por nueva alta, régimen anterior) | X | — | vigente por DT 3.ª del RDL 13/2022 para quien la disfrutaba | [a31](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a31) |
| 31 bis (ídem, cuenta propia agrario) | X | — | ídem | [a31bis](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a31bis) |
| 32 (discapacidad ≥ 33 %, violencia de género y terrorismo) | X | — | es **este** artículo, no el 37, el de discapacidad y víctimas (§4.3) | [a32](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a32) |
| 32 bis (ídem, SETA) | X | — | — | [a32bis](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a32bis) |
| 33 (compatibilización con la prestación por desempleo) | FA | — | materia de prestaciones por desempleo, no de cotización | [a33](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a33) |
| 34 (capitalización de la prestación) | FA | — | ídem | [a34](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a34) |
| 35 (familiares colaboradores: 50 % 18 meses + 25 % 6 meses) | X | — | sobre la cuota de CC de la base mínima del tramo 1 general; exige 5 años sin alta | [a35](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a35) |
| 36 (Ceuta y Melilla: 50 % de la cuota de CC) | X | — | por sectores excluidos; con la modificación de 2026 fuera del ejercicio | [a36](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a36) |
| 37 (familiares del titular de la explotación agraria: 40 % durante 5 años) | X | — | es SETA, no RETA; se modela como variante del mismo motor de bonificación | [a37](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a37) |
| 38 (descanso por nacimiento, adopción, riesgo: 100 % de la cuota de CC) | X | — | base media de 12 meses; incluye socios de cooperativas | [a38](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a38) |
| 38 bis (reincorporación tras el cese: 80 % de la cuota de CC, 24 meses) | X | — | reincorporación dentro de los 2 años siguientes al cese | [a38bis](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a38bis) |
| 38 ter, párr. introductorio (alta inicial o 2 años sin alta) | F | `:617` | `aniosDeBajaExigidos` | [a38ter](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a38ter) |
| 38 ter.1 (80 € durante 12 meses; exoneración de cese y FP) | F | `:543`-`:590` | la exoneración está en el docstring, no como regla de cálculo | [a38ter](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a38ter) |
| 38 ter.2 (prórroga de 12 meses bajo el SMI anual, en cada año) | F | `:559`-`:578` | — | [a38ter](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a38ter) |
| 38 ter.3 (solicitud, declaración de previsión y renuncia) | P | — | el docstring lo da por no formalizado; la renuncia tiene efecto desde el día 1.º del mes siguiente y es regla | [a38ter](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a38ter) |
| 38 ter.4 (extinción por baja y 3 años de espera) | P | `:617` | los años sí; la extinción por baja, no | [a38ter](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a38ter) |
| 38 ter.5 (base de prestaciones = mínima del tramo inferior general) | F | `:622` | — | [a38ter](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a38ter) |
| 38 ter.6 (no regularización y prorrata del año en que se supera el SMI) | F | `:602`-`:612` | — | [a38ter](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a38ter) |
| 38 ter.7 (se mantiene aunque se emplee a terceros) | NF | — | aclara, no añade cuantía | [a38ter](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a38ter) |
| 38 ter.8 (vuelta a la cotización ordinaria al terminar) | P | — | el docstring lo da por no formalizado, pero fija una fecha de efectos calculable | [a38ter](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a38ter) |
| 38 ter.9 (Mar grupo 1.º y socios de capital, laborales y cooperativas) | X | — | ámbito subjetivo del beneficio: predicado decidible | [a38ter](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a38ter) |
| 38 ter.10 (discapacidad ≥ 33 %, violencia: 24 + 36 meses, 80 € y 160 €) | X | — | el módulo lo declara no formalizado, pero es cuantía pura (DT 5.ª, párr. 2.º) | [a38ter](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a38ter) |
| 38 ter.11 (exclusión de familiares hasta 2.º grado e IVC) | X | — | predicado de exclusión | [a38ter](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a38ter) |
| 38 ter.12 (financiación con aportaciones del Estado) | NF | — | regla presupuestaria | [a38ter](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a38ter) |
| 38 quater (cuidado de menor con cáncer: 75 % de la cuota de CC) | X | — | es el «30 bis» del encargo (§4.3) | [a38quater](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a38quater) |
| 38 quinquies (empresas emergentes en pluriactividad: 100 % de la base mínima, 3 años) | X | — | incompatibilidad con arts. 31 y 32; se extingue al cesar la pluriactividad | [a38quinquies](https://www.boe.es/buscar/act.php?id=BOE-A-2007-13409#a38quinquies) |

### 2.4 Orden PJC/178/2025 — `BOE-A-2025-3780`

Cobertura: **8 F / 1 P / 13 X / 0 NF / 2 FA** sobre 22 unidades → **38,6 %**.

| unidad | estado | ubicación | nota | fuente |
|---|---|---|---|---|
| 3 (bases mínimas y máximas del RG; grupo 7 = 1.381,20 €) | F | `:310` | verificado en la tabla del HTML consolidado | [a3](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a3) |
| 16 (MEI del Régimen General: 0,80 %, 0,67 / 0,13) | FA | — | Régimen General, no RETA | [a16](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a1-8) |
| 18.1 (tabla reducida de 3 tramos y general de 12, base máxima 4.909,50 €) | F | `:343`-`:426` | cotejada céntimo a céntimo | [a18](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a1-10) |
| 18.2.a) (CC 28,30 %) | F | `:506` | — | [a18](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a1-10) |
| 18.2.a) inciso (coeficiente reductor 0,055 si la IT está cubierta en otro régimen) | X | — | reducción de cuota con fórmula propia | [a18](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a1-10) |
| 18.2.b) (CP 1,30 %: 0,66 IT + 0,64 IPMS) | P | `:506` | el módulo guarda 130 pb sin desglosar el 0,66 / 0,64 | [a18](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a1-10) |
| 18.2.b) párr. 2.º (0,10 % adicional sin cobertura de AT/EP) | X | — | — | [a18](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a1-10) |
| 18.2.c) (MEI 0,80 % sobre la base de CC, a cargo del autónomo) | F | `:506` | — | [a18](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a1-10) |
| 18.3 (base solicitada a 31-12-2024 con efectos 1-1-2025) | X | — | regla de efecto temporal | [a18](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a1-10) |
| 18.4 (1.000 € para k), b) y e) y regla 5.ª, desde los 90 días) | F | `:322`, `:332` | — | [a18](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a1-10) |
| 18.5 (mantener la base de la DT 6.ª en 2025 sin haberla modificado) | F | `:703`-`:717` | — | [a18](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a1-10) |
| 18.6 (venta ambulante: 77 % de la base mínima del tramo 1 reducida) | X | — | — | [a18](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a1-10) |
| 18.7 (cooperativas de venta ambulante: reducción del 50 % si la base ≤ 960,60 €) | X | — | — | [a18](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a1-10) |
| 18.8 (pluriactividad: 50 % del exceso sobre 16.672,66 €, tope 50 % de las cuotas de CC, 4 meses) | X | — | — | [a18](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a1-10) |
| 18.9 (institutos de vida consagrada: base ≥ mínima del tramo 3 reducida, sin regularización, sin IT/AT/EP/cese/FP) | X | — | — | [a18](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a1-10) |
| 18.10 (cooperativas con sistema intercooperativo: base ≥ mínima del tramo 1 general, sin regularización) | X | — | — | [a18](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a1-10) |
| 18.11 (artistas con ingresos ≤ 3.000 €: 526,14 €/mes) | X | — | — | [a18](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a1-10) |
| 19 (SETA: tipos y bases) | FA | — | Sistema Especial para Trabajadores por Cuenta Propia Agrarios | [a19](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a1-11) |
| 20.2-20.3 (Mar: bases de los grupos 2.º y 3.º; el art. 18.1-5 y 8 se aplica al grupo 1.º) | X | — | — | [a20](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a2-2) |
| 20.4 (Mar: CC 28,30 % y CP 1,30 %, con la tarifa más alta si hay coeficiente reductor) | X | — | — | [a20](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a2-2) |
| 37.1-37.3 (base de FP y cese = la elegida; Mar grupo 1.º y grupos 2.º-3.º; base durante el cese) | X | — | — | [a37](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a3-9) |
| 37.4 (IT > 60 días: pago por la mutua; opción demorada al alta médica) | X | — | — | [a37](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a3-9) |
| 37.5 (cese de actividad 0,90 %; SETA 2,20 %) | F | `:506` | — | [a37](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a3-9) |
| 37.6 (formación profesional 0,10 %; SETA 1,00 % sobre la cuota de cese) | F | `:506` | — | [a37](https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780#a3-9) |

### 2.5 RGCot (RD 2064/1995) — `BOE-A-1996-1579`

Cobertura: **0 F / 2 P / 18 X** sobre 20 unidades → **5 %**. Todo lo que aquí falta es la mecánica fina
de la base y de la regularización: es el hueco más caro en fidelidad.

| unidad | estado | ubicación | nota | fuente |
|---|---|---|---|---|
| 43.1-43.2 (sujetos y responsables subsidiarios/solidarios) | X | — | — | [a43](https://www.boe.es/buscar/act.php?id=BOE-A-1996-1579#a43) |
| 43 bis | FA | — | **derogado** por RDL 13/2022; los cambios de base pasan al art. 45 (§4.5) | [a43bis](https://www.boe.es/buscar/act.php?id=BOE-A-1996-1579#a43bis) |
| 44.1 (base = totalidad de rendimientos netos, salvo especialidades) | X | — | — | [a44](https://www.boe.es/buscar/act.php?id=BOE-A-1996-1579#a44) |
| 44.2.a) (base mínima = la del tramo del promedio mensual; promedio por días de alta × 30) | P | `:437`-`:450` | el mapa promedio → tramo sí; la fórmula del promedio con días y la exclusión de días no regularizables, no | [a44](https://www.boe.es/buscar/act.php?id=BOE-A-1996-1579#a44) |
| 44.2.b) (base máxima = la del tramo, y una máxima absoluta del régimen) | P | `:450`, `:419` | la máxima absoluta está en el tramo 11/12 (4.909,50 €) pero no como tope independiente | [a44](https://www.boe.es/buscar/act.php?id=BOE-A-1996-1579#a44) |
| 44.3.a) (IVC: entre la mínima del tramo 3 reducida y la máxima general) | X | — | — | [a44](https://www.boe.es/buscar/act.php?id=BOE-A-1996-1579#a44) |
| 44.3.b) (b), e) y k): base mínima RG 7 y base definitiva no inferior) | X | — | la regla legal está en el 308.1.a).4.ª; aquí se reitera en la regularización | [a44](https://www.boe.es/buscar/act.php?id=BOE-A-1996-1579#a44) |
| 44.3.c) (alta fuera de plazo: mínima del tramo 1, sin regularización) | X | — | — | [a44](https://www.boe.es/buscar/act.php?id=BOE-A-1996-1579#a44) |
| 44.3.d) (alta de oficio: mínima del tramo 1, salvo base de la Inspección) | X | — | — | [a44](https://www.boe.es/buscar/act.php?id=BOE-A-1996-1579#a44) |
| 44.3.e) (sin declaración del IRPF o sin ingresos: base mínima RG 7) | X | — | — | [a44](https://www.boe.es/buscar/act.php?id=BOE-A-1996-1579#a44) |
| 44.3.f) (38 ter.2: mínima del tramo 1 general, salvo rendimientos ≥ SMI) | X | — | — | [a44](https://www.boe.es/buscar/act.php?id=BOE-A-1996-1579#a44) |
| 44.4 (una única base provisional; rango desde la mínima del tramo 1 reducida) | X | — | — | [a44](https://www.boe.es/buscar/act.php?id=BOE-A-1996-1579#a44) |
| 44.5 (declaración del promedio de rendimientos al alta) | X | — | — | [a44](https://www.boe.es/buscar/act.php?id=BOE-A-1996-1579#a44) |
| 44.6 (tipos de la LPGE) | X | — | — | [a44](https://www.boe.es/buscar/act.php?id=BOE-A-1996-1579#a44) |
| 45.1 (hasta 6 cambios al año con efectos 1-03, 1-05, 1-07, 1-09, 1-11 y 1-01) | X | — | tabla de decisión por fecha de solicitud | [a45](https://www.boe.es/buscar/act.php?id=BOE-A-1996-1579#a45) |
| 45.2 (declaración del promedio junto con la solicitud) | X | — | — | [a45](https://www.boe.es/buscar/act.php?id=BOE-A-1996-1579#a45) |
| 46.1 (regularización y exclusiones) | X | — | excluye 44.3.a), c), d) y e) y los periodos de 38 ter, con matices | [a46](https://www.boe.es/buscar/act.php?id=BOE-A-1996-1579#a46) |
| 46.2 reglas 1.ª-7.ª (días objeto, promedio de rendimientos, promedio de bases, tramo, contraste, DT 6.ª, aplicación de tipos) | X | — | es el corazón del procedimiento; incluye la prorrata de bases del mes incompleto (regla 5.ª.d) | [a46](https://www.boe.es/buscar/act.php?id=BOE-A-1996-1579#a46) |
| 46.3 (RETA + Mar grupo 1.º simultáneos: reparto de rendimientos por días) | X | — | — | [a46](https://www.boe.es/buscar/act.php?id=BOE-A-1996-1579#a46) |
| 46.4 (artistas con otra actividad) | X | — | — | [a46](https://www.boe.es/buscar/act.php?id=BOE-A-1996-1579#a46) |
| 46.5 (venta ambulante: no regularización si el promedio < tramo 1 reducida) | X | — | — | [a46](https://www.boe.es/buscar/act.php?id=BOE-A-1996-1579#a46) |

### 2.6 RGRec (RD 1415/2004) — `BOE-A-2004-11836`

Cobertura: **0 F / 0 P / 12 X** → **0 %**.

| unidad | estado | ubicación | nota | fuente |
|---|---|---|---|---|
| 10.1 (recargos 10 / 20 / 20 / 35 %) | X | — | reproduce el art. 30 TRLGSS; se modela una sola vez | [a10](https://www.boe.es/buscar/act.php?id=BOE-A-2004-11836#a10) |
| 10.2 (20 % para recursos distintos de cuotas) | X | — | — | [a10](https://www.boe.es/buscar/act.php?id=BOE-A-2004-11836#a10) |
| 11.1-11.2 (devengo desde el día siguiente y exigibilidad tras 15 días de la providencia de apremio) | X | — | — | [a11](https://www.boe.es/buscar/act.php?id=BOE-A-2004-11836#a11) |
| 11.3 (tipo = interés legal del dinero + 25 %, salvo LPGE) | X | — | parámetro externo anual | [a11](https://www.boe.es/buscar/act.php?id=BOE-A-2004-11836#a11) |
| 21 (medios de pago, domiciliación) | X | — | — | [a21](https://www.boe.es/buscar/act.php?id=BOE-A-2004-11836#a21) |
| 31-33 (aplazamiento: deudas susceptibles y garantías) | X | — | — | [a31](https://www.boe.es/buscar/act.php?id=BOE-A-2004-11836#a31) |
| 34 (interés del aplazamiento) | X | — | — | [a34](https://www.boe.es/buscar/act.php?id=BOE-A-2004-11836#a34) |
| 35-37 (procedimiento, incumplimiento y moratorias) | X | — | — | [a35](https://www.boe.es/buscar/act.php?id=BOE-A-2004-11836#a35) |
| 42 (prescripción a los 4 años, de oficio) | X | — | — | [a42](https://www.boe.es/buscar/act.php?id=BOE-A-2004-11836#a42) |
| 43 (interrupción y extensión de la prescripción) | X | — | — | [a43](https://www.boe.es/buscar/act.php?id=BOE-A-2004-11836#a43) |
| 44 (devolución de ingresos indebidos, con interés de demora y 4 años) | X | — | — | [a44](https://www.boe.es/buscar/act.php?id=BOE-A-2004-11836#a44) |
| 56.1.b).1.º (RETA: ingreso dentro del mismo mes al que corresponden las cuotas) | X | — | es el plazo reglamentario que activa los recargos del art. 30 | [a56](https://www.boe.es/buscar/act.php?id=BOE-A-2004-11836#a56) |

### 2.7 LTMAR (Ley 47/2015, **`BOE-A-2015-11346`**) — cuenta propia

Cobertura: **0 F / 0 P / 8 X** → **0 %**.

| unidad | estado | ubicación | nota | fuente |
|---|---|---|---|---|
| 4.1 (actividades por cuenta propia del régimen: a-g) | X | — | encuadramiento; requiere la lista de actividades | [a4](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11346#a4) |
| 4.2 (familiares colaboradores: convivencia y dependencia económica) | X | — | — | [a4](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11346#a4) |
| 8.2 (la cotización por rendimientos del art. 308 se aplica al grupo 1.º) | X | — | exige que el motor del 308 acepte el régimen como parámetro | [a8](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11346#a8) |
| 8.3 (el art. 309 se aplica al grupo 1.º, con el ISM en lugar del SEPE) | X | — | — | [a8](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11346#a8) |
| 8.4 (pluriactividad del art. 313 al grupo 1.º) | X | — | — | [a8](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11346#a8) |
| 10 (grupos 1.º, 2.º A, 2.º B y 3.º; medio fundamental de vida) | X | — | — | [a10](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11346#a10) |
| 11 (coeficientes correctores 2/3, 1/2 y 1/3; incompatibilidad con bonificaciones) | X | — | se aplican sobre la base de CC, desempleo y cese, no sobre la de prestaciones | [a11](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11346#a11) |
| DA 5.ª (MEI y solidaridad en el Mar: base corregida por los coeficientes) | X | — | — | [da5](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11346#daquinta) |

## 3. Datos externos anuales y estructura de entrada

Todos los importes que el módulo tiene hoy como `def` sueltos son, en la ley, **parámetros del
ejercicio** que fija la Ley de Presupuestos Generales del Estado, y en 2025 —sin LPGE— la Orden
PJC/178/2025 reproduciendo la tabla de la DT 1.ª del RDL 13/2022. Propuesta de estructura (una sola,
en un módulo nuevo `LeyEspanola/Autonomos/ParametrosCotizacion.lean`, importado por los demás):

```lean
/-- Parámetros de cotización de un ejercicio, tal como los fija la LPGE (o, en 2025, la Orden
PJC/178/2025 reproduciendo la tabla de la DT 1.ª del RDL 13/2022). -/
structure ParametrosCotizacionAnio where
  anio : Nat
  tablaReducida : List Tramo          -- 3 tramos en 2025
  tablaGeneral : List Tramo           -- 12 tramos en 2025
  baseMaximaRegimen : Centimos        -- 4.909,50 €
  baseMinimaRG7 : Centimos            -- 1.381,20 €
  tipoContingenciasComunes : PuntosBasicos       -- 2.830
  tipoContingenciasProfesionales : PuntosBasicos -- 130
  tipoITProfesional : PuntosBasicos              -- 66
  tipoIPMSProfesional : PuntosBasicos            -- 64
  tipoCeseActividad : PuntosBasicos              -- 90
  tipoFormacionProfesional : PuntosBasicos       -- 10
  tipoMEI : PuntosBasicos                        -- 80 en 2025 (DT 43.ª)
  coeficienteReduccionSinIT : PuntosBasicos      -- 550 diezmilésimas (Orden 18.2.a)
  baseMinimaSocietarioColaboradores : Centimos   -- 1.000 €
  smiAnual : Centimos                            -- 16.576 € (14 × 1.184)
  cuotaReducidaMensual : Centimos                -- 80 € (DT 5.ª)
  cuotaReducidaMensualDiscapacidad : Centimos    -- 160 € desde el mes 25
  mesesCuotaReducida : Nat                       -- 12
  mesesCuotaReducidaDiscapacidad : Nat           -- 24
  mesesProrrogaDiscapacidad : Nat                -- 36
  topePluriactividadCC : Centimos                -- 16.672,66 €
  baseVentaAmbulante : Centimos                  -- 77 % de la base mínima del tramo 1 reducida
  baseArtistasBajosIngresos : Centimos           -- 526,14 €
  umbralArtistasBajosIngresos : Centimos         -- 3.000 €
  baseMaximaCooperativaVentaAmbulante : Centimos -- 960,60 €
  interesLegalDelDinero : PuntosBasicos          -- RGRec 11.3 (SIN VERIFICAR 2025, ver §4.8)
```

Y, al lado, un eje de colectivo que hoy no existe y que decide base mínima, bonificación y sujeción a
regularización: `personaFisica | societario | colaboradorFamiliar | institutoVidaConsagrada |
cooperativaIntercooperativa | artistaBajosIngresos | ventaAmbulante | pluriactividad | marGrupoPrimero |
marGrupoSegundoA | marGrupoSegundoB | marGrupoTercero`.

Valores de 2025 verificados (son los que la instancia `parametros2025` debe transcribir):

| Concepto | 2025 | Fuente |
|---|---|---|
| Tabla reducida | ≤ 670 → 653,59 / 718,94; > 670 ≤ 900 → 718,95 / 900,00; > 900 < 1.166,70 → 849,67 / 1.166,70 | Orden 18.1; RDL 13/2022 DT 1.ª.2 |
| Tabla general | 1.166,70-1.300 → 950,98; 1.300-1.500 → 960,78; 1.500-1.700 → 960,78; 1.700-1.850 → 1.143,79; 1.850-2.030 → 1.209,15; 2.030-2.330 → 1.274,51; 2.330-2.760 → 1.356,21; 2.760-3.190 → 1.437,91; 3.190-3.620 → 1.519,61; 3.620-4.050 → 1.601,31; 4.050-6.000 → 1.732,03; > 6.000 → 1.928,10 | Orden 18.1 |
| Base máxima del régimen | 4.909,50 €/mes | Orden 18.1 |
| Base mínima RG grupo 7 | 1.381,20 €/mes | Orden 3 |
| CC / CP / cese / FP / MEI | 28,30 + 1,30 (0,66 IT + 0,64 IPMS) + 0,90 + 0,10 + 0,80 = 31,40 % | Orden 18.2, 37.5, 37.6 |
| Base mínima societarios y colaboradores | 1.000,00 €/mes desde los 90 días | Orden 18.4; RDL 13/2022 DT 7.ª |
| SMI | 1.184 €/mes; 16.576 €/año (14 pagas) | RD 87/2025, art. 1 |
| Cuota reducida | 80 €/mes (80 € hasta el mes 24 y 160 € desde el 25 en los supuestos del 38 ter.10) | RDL 13/2022 DT 5.ª |
| Tope de pluriactividad | 16.672,66 € de cotización por CC; reintegro del 50 % del exceso, con el tope del 50 % de las cuotas de CC | Orden 18.8 |
| Venta ambulante | 77 % de la base mínima del tramo 1 reducida; reducción del 50 % si la base ≤ 960,60 € | Orden 18.6, 18.7 |
| Artistas de bajos ingresos | 526,14 €/mes si los rendimientos ≤ 3.000 € | Orden 18.11; TRLGSS 313 bis |
| Interés de demora | interés legal del dinero + 25 % | RGRec 11.3 |

## 4. Fricciones, correcciones al encargo y discrepancias

1. **El límite inferior del tramo 1 no es la base mínima del Régimen General.** El art. 308.1, párrafo
   cuarto, manda que el tramo 1 de la tabla general arranque en «el importe de la base mínima de
   cotización establecida para el Régimen General», que en 2025 son 1.381,20 €; la tabla de 2025 fija
   1.166,70 €. El módulo lo documenta y usa la tabla, que es lo correcto, pero la fricción no está
   registrada como tal: conviene un `Fricción:` en el docstring y un `Criterios` explícito, porque un
   lector que aplique el párrafo cuarto obtiene otro tramo (y otra cuota) para un rendimiento de
   1.200 €/mes.
   Caso: 1.200 €/mes cae en el tramo 1 (base mínima 950,98 €) con la tabla y en la tabla reducida
   (tramo 3, base mínima 849,67 €) con la lectura literal del párrafo cuarto.
2. **La base de 1.000 € no viene de la DT 7.ª.** La DT 7.ª fija 1.000 € solo para 2023 y remite 2024 y
   2025 a la LPGE; el importe de 2025 lo pone el art. 18.4 de la Orden. La constante
   `baseMinimaSocietario2025` (`CotizacionRETA.lean:322`) cita la DT 7.ª; la cita correcta es
   `[ORDEN-PJC-178/2025 18.4]` con la DT 7.ª como habilitación.
3. **Preceptos del encargo que no existen con ese número.** (a) La LETA no tiene art. 30 bis: el cuidado
   de menor con cáncer o enfermedad grave es el **art. 38 quater**. (b) El art. 37 de la LETA no es el de
   discapacidad y víctimas —ese es el **art. 32** (y el 32 bis para el SETA)— sino el de los familiares
   del titular de la explotación agraria. (c) El TRLGSS **art. 312 está derogado**. (d) El RGCot no
   tiene arts. 46 bis ni 46 ter, y su **art. 43 bis está derogado**: los cambios de base son hoy el
   art. 45 (seis al año).
4. **La tabla de 2025 no la aprobó una LPGE.** No hubo Ley de Presupuestos para 2025: la tabla vigente es
   la columna de 2025 de la DT 1.ª.2 del RDL 13/2022, reproducida por la Orden PJC/178/2025. El módulo
   dice que «las cifras son las del ejercicio 2025, fijadas por la Orden PJC/178/2025», lo que es cierto
   en la forma pero oculta que la fuente material es el RDL 13/2022. Importa para 2026: la DT 1.ª se
   agota en 2025 y el art. 18.1 de la Orden de 2026 será norma nueva, no una prórroga.
5. **Los «supuestos excluidos de regularización» son cuatro capas distintas** y el módulo solo tiene una:
   308.1.a).5.ª (alta de oficio y alta fuera de plazo), 309.1 (bases usadas para una prestación),
   LETA 38 ter.6 (cuota reducida), y RGCot 46.1 con las letras a), c), d) y e) del 44.3 más los periodos
   de IT y de prestaciones. Se modelan mejor como una función `estaExcluidoDeRegularizacion` que como
   cuatro `if` dispersos.
6. **RGCot 46.2 regla 5.ª.d) prorratea los límites del tramo** cuando el mes no está completo. Sin eso,
   un alta a mitad de mes con base cercana al máximo genera una devolución que la ley no permite.
7. **DA 4.ª del RDL 13/2022: vigencia frágil.** La añadió el art. 84 del RDL 9/2024, se dejó sin efecto
   por la Resolución de 22-1-2025 que publica la derogación del RDL 9/2024, y la volvió a añadir el
   art. 70 del RDL 1/2025 con efectos 1-1-2025. El consolidado la muestra vigente; **no se ha
   verificado aquí la convalidación del RDL 1/2025** (SIN VERIFICAR). Antes de formalizarla, comprobar
   el acuerdo de convalidación del Congreso.
8. **El interés legal del dinero de 2025 no se ha verificado** en fuente primaria en este inventario
   (SIN VERIFICAR). RGRec 11.3 lo toma de la LPGE de cada ejercicio incrementado en el 25 %. Se modela
   como parámetro, no como constante.

## 5. Métricas

| Norma | Unidades | F | P | X | NF | FA | Cobertura ponderada (F=1, P=0,5) |
|---|---|---|---|---|---|---|---|
| TRLGSS | 45 | 7 | 11 | 27 | 3 | 3 | **27,8 %** |
| RDL 13/2022 | 7 | 1 | 3 | 3 | 2 | 4 | **35,7 %** |
| LETA 30-38 quinquies | 23 | 5 | 3 | 15 | 2 | 2 | **28,3 %** |
| Orden PJC/178/2025 | 22 | 8 | 1 | 13 | 0 | 2 | **38,6 %** |
| RGCot 43-46 | 20 | 0 | 2 | 18 | 0 | 1 | **5,0 %** |
| RGRec | 12 | 0 | 0 | 12 | 0 | 0 | **0 %** |
| LTMAR | 8 | 0 | 0 | 8 | 0 | 0 | **0 %** |
| **Total** | **137** | **21** | **20** | **96** | **7** | **12** | **22,6 %** |

(«Unidades» cuenta solo las que entran en el denominador: quedan fuera las marcadas NF y FA. El total de
filas revisadas en §2 es de 156.)

Lo formalizado se concentra en dos ideas (el rendimiento computable y la tabla con la cuota) y en la
cuota reducida; todo lo demás —procedimiento de regularización con días, bonificaciones, pluriactividad,
recaudación y Mar— está a cero o casi.

## 6. Tareas

`s5_reta_cot.tareas.json` contiene **36 tareas** (`s5-cot-001` a `s5-cot-036`) sin solapes: 16 de
prioridad alta, 14 media y 6 baja; 18 de tamaño S y 18 de tamaño M. Orden de ataque recomendado:

1. `s5-cot-001` y `s5-cot-002` (parámetros anuales y refactor) son la base de todo lo demás: sin ellas,
   cada tarea nueva duplicaría las constantes de 2025.
2. Después, la fidelidad del cálculo: `s5-cot-003` a `s5-cot-008` (días, regularización completa,
   exclusiones, base sin declaración).
3. Luego los beneficios: `s5-cot-019` a `s5-cot-027`.
4. Recaudación y Mar al final: `s5-cot-028` a `s5-cot-036`.
