# s5-prest — Autónomos: acción protectora del RETA, cese de actividad y prestaciones cuantificables (2025)

Inventario de cobertura del **ejercicio 2025** para la parte de `s5` relativa a
**prestaciones del trabajador autónomo**: Título IV del TRLGSS (arts. 314-326, acción protectora del
RETA), Título V (arts. 327-350, protección por cese de actividad) y su reglamento (RD 1541/2011),
más las prestaciones cuantificables que el RETA recibe por remisión del art. 318: **incapacidad
temporal** (arts. 169-174, 309.2 y 321; RD 1273/2003 y RD 625/2014), **nacimiento y cuidado de
menor** (arts. 177-182 y 318.a), **riesgo durante el embarazo y la lactancia natural**
(arts. 186-189 y 318.b), **jubilación activa** (arts. 205, 214, 310 y DT 7.ª) y la prestación para la
sostenibilidad de la actividad del **Mecanismo RED** (DA 48.ª).

Fecha del inventario: 2026-12-09. Agente `s5-prest`. Solo lectura del repositorio; los dos ficheros
de salida son este y `s5_reta_prest.tareas.json`.

---

## 0. Cómo se ha fijado el texto vigente a 31-12-2025

El consolidado del BOE sirve hoy el texto de 2026 (el TRLGSS se actualizó el 2026-12-01 y el art. 318
tiene un cambio con vigencia 2026-10-21, posterior al corte). Para cada norma se ha partido del
volcado ya descargado en `boe/txt25/`, construido con la API de legislación consolidada
seleccionando, bloque a bloque, la versión con `fecha_vigencia` máxima **≤ 20251231**:

```
curl -s -H 'Accept: application/xml' \
  https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/<ID>/texto
```

Los artículos que deciden el resultado (arts. 329, 331, 338, 339, 342 y 214) se han **contrastado
además** contra la vista por fecha `https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1`,
y coinciden con el volcado.

> **Aviso de método, importante para quien formalice.** En los bloques que el BOE sirve con la
> anotación «Téngase en cuenta que la modificación … entra en vigor el …», el volcado coloca primero
> el texto que rige a 31-12-2025 y después un apartado «Redacción vigente:» con la redacción
> **anterior**. Caso concreto: el art. 329 aparece con una letra c) («cotización por todas las
> contingencias a partir del sexagésimo primer día de baja») que **no existe** en el texto de 2025 —
> esa regla vive hoy en el art. 309.2 —. Se ha verificado contra `p=20251231` que el art. 329 de 2025
> solo tiene las letras a) y b). Lo mismo ocurre con los arts. 331, 337 y 342.

| Clave | Norma | id BOE | `fecha_actualizacion` | URL de la vista de 2025 |
|---|---|---|---|---|
| `TRLGSS` | RDLeg 8/2015, texto refundido de la Ley General de la Seguridad Social | `BOE-A-2015-11724` | 2026-12-01T07:58:13Z | https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1 |
| `RD1541` | RD 1541/2011, desarrollo de la protección por cese de actividad | `BOE-A-2011-17173` | 2025-12-19T13:07:15Z | https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1 |
| `RD1273` | RD 1273/2003, contingencias profesionales del RETA y ampliación de la IT | `BOE-A-2003-19458` | 2026-10-13T10:55:23Z | https://www.boe.es/buscar/act.php?id=BOE-A-2003-19458&p=20251231&tn=1 |
| `RD625` | RD 625/2014, gestión y control de la IT | `BOE-A-2014-7684` | 2025-12-19T18:12:33Z | https://www.boe.es/buscar/act.php?id=BOE-A-2014-7684&p=20251231&tn=1 |
| `RD295` | RD 295/2009, nacimiento, paternidad, riesgo durante el embarazo y lactancia | `BOE-A-2009-4724` | 2025-12-19T12:03:26Z | https://www.boe.es/buscar/act.php?id=BOE-A-2009-4724&p=20251231&tn=1 |
| `ORDEN-PJC-178/2025` | Orden PJC/178/2025, normas de cotización de 2025 | `BOE-A-2025-3780` | — | https://www.boe.es/buscar/act.php?id=BOE-A-2025-3780&tn=1 |
| `LGP2023` | Ley 31/2022, de PGE para 2023 (prorrogada en 2025) | `BOE-A-2022-22128` | — | https://www.boe.es/buscar/act.php?id=BOE-A-2022-22128&tn=1 |
| `RD87/2025` | RD 87/2025, salario mínimo interprofesional 2025 | `BOE-A-2025-2576` | — | https://www.boe.es/buscar/act.php?id=BOE-A-2025-2576&tn=1 |

El **RD 1273/2003** no estaba en la lista de normas del encargo. Se incorpora porque es la norma que
fija de verdad la cuantía de la IT del autónomo (arts. 6.2, 9 a 12): el TRLGSS solo remite
(art. 321.2) y el RD 625/2014 no contiene ningún porcentaje. Sin él, la IT del RETA no se puede
cuantificar.

---

## 1. Lo que el repositorio ya modela (y por qué no cubre esta unidad)

`LeyEspanola/Autonomos/CotizacionRETA.lean` (1.141 líneas) formaliza el **art. 308 TRLGSS**, el
art. 38 ter LETA y la Orden PJC/178/2025: rendimiento computable, tabla reducida y general, cuota
reducida de 80 €, cuota mensual y regularización. Nada de prestaciones.

Lo aprovechable, ya escrito y verificado:

| Pieza | Ubicación | Para qué sirve aquí |
|---|---|---|
| `tipos2025 : Tipos` con `ceseActividad := 90` | `CotizacionRETA.lean:506` | art. 344.3 y Orden PJC/178/2025 art. 37.5 |
| `tablaGeneral2025`, `general1` (`baseMinima := 65359`) | `CotizacionRETA.lean:364,423` | base mínima del tramo 1: suelo de la base de cotización durante el cese (art. 329.1.b) y del art. 320; y 9 % de solidaridad del art. 310.2 |
| `baseMinimaGrupo7RG2025 := 138120` | `CotizacionRETA.lean:310` | art. 308.1.c).5.ª y art. 320.2 |
| `cuotaMensual`, `aplicarPB`, `Centimos`, `PuntosBasicos` | `CotizacionRETA.lean:514`, `IRPF/Tipos.lean:44` | cálculo de cuantías |
| 16.576 € como «salario mínimo anual» | `CotizacionRETA.lean:38` (docstring de `Criterios`) | umbral SMI del art. 331.1.a).4.º y 5.º |

**No hay una sola declaración** en el repositorio que mencione cese de actividad, incapacidad
temporal, nacimiento y cuidado de menor, riesgo durante el embarazo, pensión de jubilación ni
jubilación activa: `grep -rn` sobre `LeyEspanola/` devuelve únicamente coincidencias de la palabra
«cese» en contextos ajenos (cese de actividad administrativa, LGT, IVA). El RETA está formalizado
solo por el lado del **debe** (cotización), no por el del **haber** (prestaciones).

**Frontera con `s5.parcial-cot`.** La unidad hermana `s5_reta_cot.md` / `s5_reta_cot.tareas.json`
cubre la cotización (arts. 305-313, 310 bis, 313 bis, Orden PJC/178/2025) y, con ella, tres piezas que
tocan esta unidad: la obligatoriedad de la cobertura de IT y de contingencias profesionales y la
reducción del 0,055 (tarea `s5-cot-036`, sobre los arts. 315 y 316.1) y la cotización de la jubilación
activa (tarea `s5-cot-033`, sobre el art. 310). **Esas tres filas se cuentan aquí como FALTA pero no
generan tarea propia**: este inventario las consume y remite. A cambio, los parámetros anuales se
parten: `ParametrosCotizacion.lean` (`s5-cot-001`) lleva IPREM mensual, SMI mensual, bases y tipos, y
`ParametrosProteccion.lean` (tarea `s5-prest-001`) importa de allí y añade solo lo que la prestación
necesita (IPREM y SMI en cómputo anual, SMI sin pagas extras, edad de jubilación y carencias).

Consecuencia estructural: la cobertura de esta unidad es **0 de 154 unidades**, y casi todo el trabajo
consiste en abrir el área. La única reutilización real es la tabla de tipos y bases del art. 308, que
evita duplicar constantes.

---

## 2. Datos externos anuales y cómo modelarlos

Todo lo cuantificable de esta unidad depende de cuatro magnitudes que no están en el TRLGSS y que
cambian cada año. Deben entrar como **parámetros**, nunca como constantes enterradas en las reglas.
La columna «cómo modelarlo» indica dónde va cada una: las que ya lleva `ParametrosCotizacion.lean`
(`s5-cot-001`) se **importan**, no se copian (ver la frontera con `s5.parcial-cot` en el apartado 1).

| Parámetro | Valor 2025 | Norma que lo fija | Cómo modelarlo |
|---|---|---|---|
| IPREM diario | 20,00 € | DA 90.ª Ley 31/2022 (PGE 2023), prorrogada en 2025 | campo `ipremDiario : Centimos` |
| IPREM mensual | 600,00 € | ídem | campo `ipremMensual` |
| IPREM anual | 7.200,00 € | ídem | campo `ipremAnual` |
| IPREM anual con pagas extraordinarias | 8.400,00 € | DA 90.ª.d) Ley 31/2022 | campo `ipremAnualCatorcePagas` |
| **IPREM mensual + 1/6** | **700,00 €** | art. 339.4 TRLGSS (manda usar el mensual «incrementado en una sexta parte») | `def ipremMensualMasSexta (p) := p.ipremMensual * 7 / 6` — es la base de los topes de cese |
| SMI diario | 39,47 € | art. 1 RD 87/2025 | campo `smiDiario` |
| SMI mensual | 1.184,00 € | art. 1 RD 87/2025 | campo `smiMensual` |
| SMI anual (14 pagas) | 16.576,00 € | art. 1 RD 87/2025 (1.184 × 14; el RD no publica el total) | campo `smiAnual` |
| Base mínima del tramo 1 de la tabla general del RETA | 653,59 €/mes | art. 18.1 Orden PJC/178/2025; ya en `CotizacionRETA.lean:344` | reutilizar `general1.baseMinima` |
| Base máxima del RETA | 4.909,50 €/mes | art. 18.1 Orden PJC/178/2025 | reutilizar `general12.baseMaxima` |
| Base mínima del grupo 7 del RG | 1.381,20 €/mes | Orden PJC/178/2025; `CotizacionRETA.lean:310` | reutilizar |
| Tipo de cotización por cese de actividad (RETA y REM) | 0,90 % | art. 37.5.a) Orden PJC/178/2025; `CotizacionRETA.lean:509` | reutilizar `tipos2025.ceseActividad` |
| Tipo de cotización por cese (SETCPA) | 2,20 % | art. 37.5.b) Orden PJC/178/2025 | parámetro aparte (solo si se abre el sistema especial) |
| **Edad ordinaria de jubilación 2025** | 65 años con 38 años y 3 meses cotizados; en otro caso 66 años y 8 meses | DT 7.ª TRLGSS (art. 205.1.a) solo fija el destino de 2027: 67 años / 38 años y 6 meses) | función `edadOrdinaria (anio) (cotizado) : Edad`, con la tabla de la DT 7.ª como dato |
| Carencia de jubilación | 15 años, 2 de ellos en los últimos 15 | art. 205.1.b) TRLGSS | campo `carenciaJubilacion` |

Notas que cambian resultados y que el modelo debe respetar:

- **La prórroga presupuestaria de 2025 no es un detalle.** El IPREM de 2025 no lo fija una ley de
  presupuestos de 2025 (no la hubo) sino la DA 90.ª de la Ley 31/2022, prorrogada por el art. 134.4
  CE y el art. 38 LGP; lo confirma el preámbulo de la Orden PJC/178/2025. Citar «PGE 2025» sería
  falso.
- **El SMI anual se usa con dos criterios distintos.** El art. 331.1.a).4.º y 5.º comparan
  «rendimientos netos mensuales» con el SMI, mientras que el art. 339.4 compara rentas del hijo con
  el SMI «excluida la parte proporcional de las pagas extraordinarias» (12 pagas = 14.208 € en 2025).
  No es la misma cifra: hay que modelar las dos.
- **El IPREM del art. 339.4 es el mensual incrementado en 1/6 (700 €)**, no el anual: los topes de
  1.225 € (175 %), 1.400 € (200 %) y 1.575 € (225 %) y los mínimos de 560 € (80 %) y 749 € (107 %)
  salen de ahí.
- **La edad de jubilación de 2025 sale de la DT 7.ª, no del art. 205.1.a).** El artículo está
  consolidado ya con la redacción de 2027 y aplicarlo en 2025 daría 67 años en lugar de 66 y 8 meses.

---

## 3. TRLGSS Título IV — acción protectora del RETA (arts. 314-326)

> El encargo sitúa esta materia en los arts. 316-317, pero el alcance de la acción protectora está en
> el **art. 314** y la cobertura de la IT en el **art. 315**; ambos se incluyen porque sin ellos los
> arts. 316-318 no se pueden leer.

| unidad | estado | ubicación | nota | fuente |
|---|---|---|---|---|
| [TRLGSS 314] párr. 1: acción protectora = la del art. 42, **sin desempleo ni prestaciones no contributivas** | FALTA | — | Es el eje de todo el título: define qué contingencias existen en el RETA. Formalizable como `CoberturaRETA : TipoContingencia → Bool` con `desempleo := false` | [a314](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a314) |
| [TRLGSS 314] párr. 3: para reconocer y abonar prestaciones hay que estar al corriente (remisión al art. 47) | FALTA | — | La regla «al corriente» es el requisito transversal del RETA; su excepción (invitación al pago) está en el art. 330.1.e) | [a314](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a314) |
| [TRLGSS 315] cobertura de la IT **obligatoria**, salvo que se tenga cubierta en otro régimen (entonces optativa y renunciable) | FALTA | `s5-cot-036` | Bifurcación con dos caminos: obligatoria por defecto, voluntaria cuando hay pluriactividad con IT en otro régimen | [a315](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a315) |
| [TRLGSS 315] párr. 2: excepciones de la DA 28.ª (cooperativas con sistema intercooperativo) y de los institutos de vida consagrada | FALTA | `s5-cot-036` | Remite a una DA ajena a esta unidad: modelar como parámetro `exentoPorDA28 : Bool` | [a315](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a315) |
| [TRLGSS 316.1] cobertura de contingencias profesionales obligatoria, con la **misma entidad** que la IT; prestaciones = las del RG | FALTA | `s5-cot-036` | Regla de unidad de entidad: `mismaEntidad (it cp : Entidad) : Bool` | [a316](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a316) |
| [TRLGSS 316.2] concepto de **AT del autónomo**: consecuencia directa e inmediata del trabajo por cuenta propia; **EP**: lista del RD 1299/2006 | FALTA | — | El AT del autónomo no exige ajenidad ni dependencia: el criterio es la causalidad directa con la actividad que da lugar al alta | [a316](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a316) |
| [TRLGSS 316.2] párr. 2: **AT *in itinere*** solo si el lugar de la prestación es un establecimiento declarado a efectos fiscales **que no coincida con el domicilio** | FALTA | — | Regla decidable y con trampa: el autónomo que trabaja en su domicilio nunca tiene *in itinere* | [a316](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a316) |
| [TRLGSS 316.3] especialidades: TRADE (317), SETCPA (326), cooperativas (DA 28.ª), vida consagrada | FALTA | — | Remisiones; se formalizan en la unidad de cada colectivo | [a316](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a316) |
| [TRLGSS 317] TRADE: IT y AT/EP **obligatorias**; AT = toda lesión con ocasión o por consecuencia de la actividad; presunción de no laboralidad si ocurre fuera de ella | FALTA | — | La presunción invierte la carga de la prueba: modelarla como `presuncionNoLaboral : Bool` y un teorema que la contrasta con el art. 316.2 | [a317](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a317) |
| [TRLGSS 318] lista de materias y preceptos aplicables (a-g) | FALTA | — | Tabla `materia → List Articulo` con las **exclusiones** (179.1 y 2; 209.1.b): es la pieza que permite heredar los capítulos del Título II sin duplicarlos | [a318](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a318) |
| [TRLGSS 318.a)] párr. 2-4: nacimiento — base reguladora = suma de bases de los **6 meses** anteriores / **180**; si no hubo alta todo el período, /días de alta; duración = los descansos del ET; **jornada parcial** | FALTA | — | El 180 es una constante del texto, no un parámetro | [a318](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a318) |
| [TRLGSS 318.b)] corresponsabilidad en el cuidado del lactante, riesgo embarazo, riesgo lactancia y **cuidado de menores con cáncer u otra enfermedad grave** (caps. VII-X) | FALTA | — | Remisión pura: no hay regla propia del RETA salvo la base reguladora | [a318](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a318) |
| [TRLGSS 318.c)] incapacidad permanente: arts. 194.2-3, 195 (salvo 2), 197.1-3, 200 y 196.2 último párrafo y 4 | FALTA | — | Aporta una regla propia: para el mínimo y el complemento se toma la base mínima del **Régimen General** | [a318](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a318) |
| [TRLGSS 318.d)] jubilación: arts. 205; 206 y 206 bis; 208; 209 salvo 1.b); 210; 213, 214, 249 quater y DT 34.ª; art. 215 reglamentariamente | FALTA | — | La lista incluye el 214: la jubilación activa del autónomo está expresamente cubierta | [a318](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a318) |
| [TRLGSS 318.e)] muerte y supervivencia: arts. 219-225, 226.4-5, 227.1 párr. 2, 229 y 231-234 | FALTA | — | Ídem | [a318](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a318) |
| [TRLGSS 318.f)] protección a la familia (cap. XV) y 318.g) art. 163 | FALTA | — | El 318.g) (reconocimiento del derecho por la entidad gestora) tiene regla propia | [a318](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a318) |
| [TRLGSS 319] cotizaciones **anteriores al alta** producen efectos una vez ingresadas con recargos; intereses desde la fecha debida | FALTA | — | Regla de imputación temporal con dos efectos distintos (prestaciones sí, sanciones aparte) | [a319](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a319) |
| [TRLGSS 320.1] base reguladora con **cuota reducida** (LETA 38 ter) = base mínima vigente del tramo 1 de la tabla general | FALTA | `CotizacionRETA.lean:344` aporta el valor | Contradice la intuición de que la cuota reducida reduce la prestación: no la reduce | [a320](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a320) |
| [TRLGSS 320.2] períodos **sin cotizar** (art. 311, 65 o más años): base equivalente al promedio del año anterior incrementado en el IPC, con suelo en la base mínima del tramo 1 | FALTA | — | Fórmula aritmética completa: `promedio × (1 + ipc)` con máximo con la base mínima | [a320](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a320) |
| [TRLGSS 321.1] nacimiento de la IT del RETA: **día 4** de la baja; **día siguiente** si es AT o EP | FALTA | — | El mismo día 4 está en el RD 1273/2003 art. 10 | [a321](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a321) |
| [TRLGSS 321.2] porcentajes de la IT por contingencias comunes: **los vigentes en el RG** | FALTA | — | Remisión dinámica: si no se resuelve, el cese y la IT quedan sin cuantía | [a321](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a321) |
| [TRLGSS 322] cuantía de la pensión de jubilación del RETA: escala del RG en función **exclusivamente** de los años de cotización efectiva | FALTA | — | Regla de una línea con consecuencia fuerte: sin integración de lagunas para el porcentaje | [a322](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a322) |
| [TRLGSS 323-326] Sistema Especial de Trabajadores por Cuenta Propia Agrarios: ámbito, inclusión, cotización y **voluntariedad** de IT y CP | FUERA DE ALCANCE 2025 | — | Colectivo distinto del RETA general; el 326 remite a la DA 3.ª LETA. Se deja fuera salvo que se abra una unidad propia | [a326](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a326) |

**Cobertura del Título IV: 0 de 23 unidades formalizadas (0 %); 22 FALTA, 1 FUERA DE ALCANCE.**

---

## 4. TRLGSS Título V — protección por cese de actividad (arts. 327-350) y Mecanismo RED

| unidad | estado | ubicación | nota | fuente |
|---|---|---|---|---|
| [TRLGSS 327.1-2] objeto: prestación **obligatoria** ante el cese que originó el alta, «no obstante poder y querer ejercer» otra actividad; alcanza a cooperativas y actividad conjunta | FALTA | — | La cláusula final es la que distingue el cese de actividad del desempleo | [a327](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a327) |
| [TRLGSS 327.3] cese **definitivo o temporal**; el temporal, total o **parcial** | FALTA | — | Tres modalidades que condicionan toda la cuantía y las compatibilidades | [a327](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a327) |
| [TRLGSS 328] régimen jurídico: ley y desarrollo, con supletoriedad del régimen de encuadramiento; 328.2 SETCPA | FALTA | — | Remisión supletoria: formalizable como orden de prelación de fuentes, no como regla de derecho | [a328](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a328) |
| [TRLGSS 329.1.a)] prestación económica por cese temporal o definitivo | FALTA | — | — | [a329](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a329) |
| [TRLGSS 329.1.b)] el órgano gestor abona la cuota: base = base reguladora, **no inferior a la base mínima**; en los epígrafes 4.º y 5.º del 331.1.a) **solo el 50 %**; en el 331.1.d) **no hay obligación de cotizar** | FALTA | `CotizacionRETA.lean:344` da la base mínima | Tres regímenes de cuota en un mismo párrafo: la regla que más se olvida al modelar el cese parcial | [a329](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a329) |
| [TRLGSS 330.1.a)-e)] requisitos: alta; carencia del art. 338; situación legal + **acuerdo de actividad** (art. 3 Ley 3/2023) y disponibilidad; no haber cumplido la edad ordinaria salvo carencia; **al corriente** | FALTA | — | El requisito de edad se cruza con la DT 7.ª | [a330](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a330) |
| [TRLGSS 330.1.e)] **invitación al pago**: 30 días naturales, improrrogables; la regularización produce plenos efectos | FALTA | — | Plazo decidable con efecto extintivo: si no se paga en 30 días, no hay derecho | [a330](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a330) |
| [TRLGSS 330.1.f)] para el cese parcial de los epígrafes 4.º y 5.º no se puede ejercer otra actividad (salvo el 342.3) | FALTA | — | Requisito añadido por el RDL 13/2022 | [a330](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a330) |
| [TRLGSS 330.2] con trabajadores a cargo es requisito previo cumplir las garantías laborales; también para la actividad conjunta y las cooperativas | FALTA | — | Condición de procedibilidad, no de cuantía | [a330](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a330) |
| [TRLGSS 331.1.a)] motivos ETOP + exigencia de **cierre** del establecimiento o transmisión (con la excepción del titular del inmueble) | FALTA | — | La regla del cierre no se aplica en 4.º ni en 5.º: hay que modelar la excepción | [a331](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a331) |
| [TRLGSS 331.1.a).1.º] **pérdidas > 10 %** de los ingresos en un año completo, **excluido el primer año** de actividad | FALTA | — | `perdidas > ingresos * 10 / 100`. El «excluido el primer año» es la mitad de la regla y suele omitirse | [a331](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a331) |
| [TRLGSS 331.1.a).2.º] ejecuciones judiciales o administrativas **≥ 30 %** de los ingresos del ejercicio anterior | FALTA | — | Han de ser ejecuciones (no deudas) y el referente es el ejercicio inmediatamente anterior | [a331](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a331) |
| [TRLGSS 331.1.a).3.º] declaración judicial de **concurso** que impida continuar | FALTA | — | **Fricción**: cita la Ley 22/2003, derogada por el RDLeg 1/2020 (TRLC). Formalizar el concepto, no la cita | [a331](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a331) |
| [TRLGSS 331.1.a).4.º] **cese parcial con asalariados**: reducción del 60 % de la jornada de todos o suspensión del 60 % de la plantilla **+** caída del 75 % de ingresos en los dos trimestres fiscales previos **+** rendimientos netos mensuales < SMI o < base de cotización si es inferior | FALTA | — | Tres umbrales acumulativos (60/60, 75, SMI). No exige cierre ni baja | [a331](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a331) |
| [TRLGSS 331.1.a).5.º] **cese parcial sin asalariados**: deudas exigibles > **150 %** de los ingresos de los dos trimestres previos **+** reducción del **75 %** de esos ingresos **+** rendimientos < SMI o base; **no se computan** las deudas con la SS ni con la AEAT | FALTA | — | La exclusión de deudas públicas y la doble referencia al SMI están repetidas en el texto: cuidado con duplicar | [a331](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a331) |
| [TRLGSS 331.1.b)] **fuerza mayor** total o parcial: en la parcial, sector o centro de trabajo + **declaración de emergencia** de la autoridad + caída del 75 % + ingresos mensuales < SMI o base | FALTA | `RD1541 3.d` añade la definición | La fuerza mayor del RETA no es la del art. 47.5 ET: exige declaración de emergencia | [a331](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a331) |
| [TRLGSS 331.1.c)] **pérdida de licencia** administrativa exigible para la actividad, no motivada por infracción penal | FALTA | — | Dos condiciones negativas encadenadas | [a331](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a331) |
| [TRLGSS 331.1.d)] **violencia de género o sexual** determinante del cese de la trabajadora autónoma | FALTA | — | Con el efecto del art. 329.1.b): no hay obligación de cotizar | [a331](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a331) |
| [TRLGSS 331.1.e)] **divorcio o separación** por resolución judicial cuando se ejercían funciones de ayuda familiar en el negocio del excónyuge | FALTA | — `RD1541 3.e)` añade el plazo de 6 meses | No es un ETOP: tiene requisito propio (alta por ayuda familiar) | [a331](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a331) |
| [TRLGSS 331.2] exclusiones: cese **voluntario** (salvo 333.1.b) y re-contratación del TRADE en el año siguiente, con **reintegro** | FALTA | — | La regla del reintegro enlaza con el art. 348 | [a331](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a331) |
| [TRLGSS 332] acreditación: declaración jurada + documentos por causa; en 4.º y 5.º **no procede la baja** en el régimen; datos estimados de cierre | PARCIAL (probatorio) | — | La parte de «qué documento» es no formalizable; sí lo es la regla de que no hay baja y la de los datos estimados | [a332](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a332) |
| [TRLGSS 333] **TRADE**: 5 causas de cese (fin de contrato, incumplimiento grave, rescisión justificada, rescisión injustificada, muerte/incapacidad/jubilación del cliente) + extensión a quien cumpla el art. 11 LETA | FALTA | — | El apartado 3 fija plazos de 10 días para las comunicaciones del cliente | [a333](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a333) |
| [TRLGSS 334] **socios de sociedades de capital**: cese involuntario en el cargo o en la prestación + pérdidas del 331.1.a).1.º **o** patrimonio neto < 2/3 del capital social | FALTA | — | Alternativa de dos causales; el umbral de 2/3 replica el del art. 363.1.e) LSC | [a334](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a334) |
| [TRLGSS 335] **cooperativas de trabajo asociado**: 5 causas + aspirantes en período de prueba + reingreso en el año | FALTA | — | «Expulsión improcedente» exige acta de conciliación o resolución | [a335](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a335) |
| [TRLGSS 336] **actividad profesional conjunta**: mismas 5 causas, sin exigir cierre salvo que el establecimiento esté a cargo del profesional | FALTA | — | Contiene la cláusula de reintegro por reingreso en el año | [a336](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a336) |
| [TRLGSS 337.2] nacimiento del derecho: día siguiente a la baja (331.1.a); 1.º del mes siguiente a la comunicación (4.º); 1.º del mes siguiente a la solicitud (5.º); día de acreditación (fuerza mayor); 1.º del mes siguiente a la baja (resto) | FALTA | — | Cinco reglas de fecha en un artículo: la pieza que más casos adversariales admite | [a337](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a337) |
| [TRLGSS 337.4-6] plazo: hasta el **último día del mes siguiente** al cese; descuento de los días de retraso; cuota a cargo del gestor desde el 1.º del mes siguiente si se presentó fuera de plazo | FALTA | — | El descuento es aritmética pura sobre días | [a337](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a337) |
| [TRLGSS 338.1] **duración**: escala 12-17→4; 18-23→6; 24-29→8; 30-35→10; 36-42→12; 43-47→16; ≥48→24 meses, sobre las cotizaciones de los **48 meses** anteriores con **≥12 en los 24** inmediatamente anteriores | FALTA | — | El tramo 36-42→12 rompe la progresión de 2 en 2: hay que tabularlo, no generarlo con una fórmula | [a338](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a338) |
| [TRLGSS 338.3] nuevo derecho tras **18 meses** desde el reconocimiento del último | FALTA | — | Plazo propio, distinto del de 12 meses del art. 341.1.c) | [a338](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a338) |
| [TRLGSS 338.4] reglas de cómputo: solo cotizaciones por cese; no las ya computadas; meses completos; no las que generaron la última prestación; veda del REM | FALTA | — | Cinco reglas de exclusión que hay que aplicar en orden | [a338](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a338) |
| [TRLGSS 339.1] **base reguladora** = promedio de las bases de los **12 meses continuados** inmediatamente anteriores | FALTA | — | Requiere promedio sobre bases de cotización, no sobre ingresos | [a339](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a339) |
| [TRLGSS 339.2] cuantía: **70 %** de la base reguladora; **50 %** en los epígrafes 4.º y 5.º y en la suspensión parcial por fuerza mayor | FALTA | — | El 50 % es del porcentaje, no de la base: no se acumulan | [a339](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a339) |
| [TRLGSS 339.3] topes: máximo **175 % / 200 % / 225 %** del IPREM mensual + 1/6 según 0, 1 o ≥2 hijos; mínimo **80 %** sin hijos y **107 %** con hijos; los topes **no se aplican** en 4.º, 5.º ni fuerza mayor parcial | FALTA | §2 fija el IPREM de 700 € | Cinco cuantías y una excepción: con 700 € da 560 / 749 / 1.225 / 1.400 / 1.575 € | [a339](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a339) |
| [TRLGSS 339.4] **hijos a cargo**: < 26 años o ≥ 33 % de discapacidad, sin rentas ≥ SMI (sin pagas extras) y convivencia; IPREM mensual + 1/6 | FALTA | — | Tres condiciones acumulativas y una referencia salarial distinta de la del 331 | [a339](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a339) |
| [TRLGSS 340.1] **suspensión**: sanción leve o grave, privación de libertad, trabajo por cuenta propia o ajena (salvo 4.º, 5.º y fuerza mayor parcial) | FALTA | — | La excepción es la misma lista de siempre: modelarla una vez y reutilizarla | [a340](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a340) |
| [TRLGSS 341.1] **extinción**: agotamiento; sanción; trabajo ≥ 12 meses (el propio, solo si genera derecho); **edad ordinaria de jubilación**; reconocimiento de pensión de jubilación o IP | FALTA | — | La letra c) distingue trabajo por cuenta ajena (12 meses) de propia (12 meses y que genere derecho) | [a341](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a341) |
| [TRLGSS 342.1] **incompatibilidad** con trabajo por cuenta propia o ajena, salvo 4.º, 5.º y fuerza mayor parcial, y entonces solo si los rendimientos netos mensuales ≤ SMI o ≤ base de cotización | FALTA | — | Compatibilidad condicionada: hay que comparar rentas con el SMI mes a mes | [a342](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a342) |
| [TRLGSS 343] concurrencia con **IT** y con maternidad/paternidad: se sigue percibiendo la prestación anterior; al agotarse, la de cese; el tiempo de IT se descuenta; tras agotar el cese, IT al **80 % del IPREM** | FALTA | — | La regla más enrevesada del título: cuatro supuestos con cuantías distintas | [a343](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a343) |
| [TRLGSS 344.1-2] financiación exclusiva con la cotización; base = la elegida como propia | FALTA | `CotizacionRETA.lean` calcula la base | — | [a344](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a344) |
| [TRLGSS 344.3] tipo por la LGPGE con la fórmula **TCt = G/BC × 100**, umbral de indiferencia de **0,5 puntos**, suelo **0,7 %** y techo **4 %**, y revisión al alza de las carencias (≥ 2 meses) si se supera el 4 % | FALTA | — | Fórmula completa y decidible; el techo con la revisión de carencias es la parte más interesante | [a344](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a344) |
| [TRLGSS 345] recaudación conjunta con las cuotas del RETA y del REM | FALTA | — | Regla de una línea; prioridad baja | [a345](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a345) |
| [TRLGSS 346.1-3] **órgano gestor**: mutuas colaboradoras; si la cobertura de AT/EP está con entidad gestora, el SEPE (RETA) o el ISM (REM) | FALTA | — | Determina quién resuelve, no cuánto se cobra | [a346](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a346) |
| [TRLGSS 346.2] **Reserva de Estabilización**: dotación mínima del 5 % de las cuotas, máxima del 25 %; excedente a la Reserva Complementaria | FALTA | — | Dos porcentajes sobre la misma base | [a346](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a346) |
| [TRLGSS 347] obligaciones del solicitante y beneficiario (6 letras) | FALTA | — | Lista cerrada: encaja como `inductive Obligacion` con `Decidable` | [a347](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a347) |
| [TRLGSS 348] reintegro de prestaciones indebidamente percibidas: remisión al art. 55 y al art. 80 RGRSS | FALTA | — | Remisión con regla propia: la declaración de indebida corresponde al órgano gestor | [a348](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a348) |
| [TRLGSS 349] infracciones: remisión al LISOS | NO FORMALIZABLE | — | Remisión íntegra sin regla propia; se registra en «No formalizado» con el motivo | [a349](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a349) |
| [TRLGSS 350] jurisdicción social + reclamación previa; **informe vinculante** de la comisión paritaria en las resoluciones de las mutuas | FALTA | — | Regla de procedimiento con consecuencia: sin informe, la resolución no se puede dictar | [a350](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a350) |
| [TRLGSS DA 48.ª] **Mecanismo RED cíclico**: requisitos (1.1-1.5 comunes; 2.1-2.5 con asalariados; 3.1-3.2 sin), prestación del **50 %** de la base del **tramo 3 de la tabla reducida**, **50 %** de la cuota a cargo del gestor, incompatibilidades y extinción | FALTA | `CotizacionRETA.lean:348` da el tramo 3 | Es la única prestación del autónomo cuya base reguladora es una base de tabla, no un promedio histórico | [da-48](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#da-48) |

**Cobertura del Título V + DA 48.ª: 0 de 48 unidades formalizadas (0 %); 46 FALTA, 1 PARCIAL
(art. 332, probatorio), 1 NO FORMALIZABLE (art. 349).**

---

## 5. RD 1541/2011, de 28 de octubre (cese de actividad)

> **Fricción de fondo, antes de la tabla.** Este real decreto desarrolla la **Ley 32/2010**, derogada
> por la DD única, apartado 18, del TRLGSS (salvo sus DA 10.ª y 11.ª). El RD sigue publicado como
> «Finalizado» en el BOE y no se ha derogado expresamente, pero la DA única del TRLGSS dispone que
> las referencias de otras normas a las disposiciones integradas se entienden hechas a los preceptos
> del texto refundido. Consecuencia práctica: **el RD 1541/2011 solo es aplicable en lo que no se
> oponga al Título V del TRLGSS** y sus remisiones internas («artículo 5.1.a).1.º de la Ley 32/2010»,
> «artículo 231 del texto refundido de 1994») hay que traducirlas. Formalizar el RD sin esta capa
> produce un modelo que aplica una ley derogada.

| unidad | estado | ubicación | nota | fuente |
|---|---|---|---|---|
| [RD1541/2011 1] objeto | PARCIAL | — | Descriptivo; se absorbe en el art. 327 | [a1](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a1) |
| [RD1541/2011 2.1] requisitos a)-g) | PARCIAL | — | Duplica el art. 330 con dos diferencias que sí hay que recoger: computa el mes del hecho causante en la carencia (2.1.c) y concreta el certificado de la TGSS para el pago en 30 días (2.1.g) | [a2](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a2) |
| [RD1541/2011 2.2] garantías laborales acreditadas por declaración jurada | FALTA | — | Añade el medio de prueba al art. 330.2 | [a2](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a2) |
| [RD1541/2011 3.a)] el hecho causante es el **último día del mes** en que se produce el cese | FALTA | — | Regla de fecha con efecto en la base reguladora (mes completo) y en la duración | [a3](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a3) |
| [RD1541/2011 3.b)-c)] cómputo de pérdidas desde la concurrencia de la causa; ejecuciones judiciales o administrativas | FALTA | — | Precisión del 331.1.a).1.º y 2.º | [a3](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a3) |
| [RD1541/2011 3.d)] **definición de fuerza mayor**: fuerza superior a todo control y previsión, ajena, extraordinaria e imprevisible o inevitable | FALTA | — | Única definición legal disponible: pieza obligatoria del art. 331.1.b) | [a3](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a3) |
| [RD1541/2011 3.e)] divorcio: el hecho causante debe producirse en los **6 meses** siguientes a la resolución | FALTA | — | Plazo propio del 331.1.e) | [a3](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a3) |
| [RD1541/2011 4 a 10] acreditación por causa (ETOP, fuerza mayor, licencia, violencia, divorcio, TRADE, conjunta y cooperativas) | PARCIAL (probatorio) | — | La mayor parte es documental; sí son formalizables los plazos de 10 días del art. 9 | [a9](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a9) |
| [RD1541/2011 11] solicitud y nacimiento | PARCIAL | — | Desplazado por el art. 337 | [a11](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a11) |
| [RD1541/2011 12.1] duración: exige **12 meses continuados e inmediatamente anteriores** | PARCIAL / **Fricción** | — | El art. 338.1 del TRLGSS ya no dice «continuados»: pide 12 meses dentro de los 24 anteriores. La lectura del RD es más estricta que la de la ley | [a12](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a12) |
| [RD1541/2011 12.2-3] la duración no se amplía por cumplir 60 años; **no hay cómputo recíproco** con el desempleo | FALTA | — | Regla negativa con consecuencias claras | [a12](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a12) |
| [RD1541/2011 12.4] la duración se reconoce en meses y se consume por meses; por días (30/mes) en descuentos, reducciones y reanudaciones | FALTA | — | Aritmética de consumo: sin ella el art. 337.5 no se puede aplicar | [a12](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a12) |
| [RD1541/2011 12.5] duración ampliada a los 60 años (DA 1.ª Ley 32/2010) | DEROGADO | — | La DA 1.ª de la Ley 32/2010 no está entre las que sobreviven a la DD única del TRLGSS. **No formalizar**; registrarlo como no vigente | [a12](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a12) |
| [RD1541/2011 13.1] base reguladora: promedio de 12 meses **computando el mes completo** del cese | FALTA | — | Matiz que cambia el resultado en el mes del hecho causante | [a13](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a13) |
| [RD1541/2011 13.2.a)-c)] hijos a cargo: presunción de carencia de rentas, no exigencia de convivencia con obligación de alimentos, modificación por variación del número de hijos | FALTA | — | Tres reglas propias que el art. 339.4 no tiene | [a13](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a13) |
| [RD1541/2011 13.2.d)] a los colectivos con base mínima inferior a la ordinaria **no se les aplica la cuantía mínima** | FALTA | — | Excepción al art. 339.3 que no está en la ley | [a13](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a13) |
| [RD1541/2011 14] abono de la cotización durante el cese | FALTA | — | Desplazado en parte por el art. 329.1.b) | [a14](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a14) |
| [RD1541/2011 15] suspensión y reanudación del derecho | FALTA | — | La ley solo regula la suspensión (art. 340); la reanudación está aquí | [a15](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a15) |
| [RD1541/2011 16] **opción y reapertura**: reglas de la reapertura y plazo de **15 días hábiles**, irrevocabilidad | FALTA | — | Contenido propio que no está en el TRLGSS | [a16](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a16) |
| [RD1541/2011 17] cese + IT + maternidad | PARCIAL | — | Duplica el art. 343 | [a17](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a17) |
| [RD1541/2011 18-22] financiación, régimen financiero, reservas y viabilidad | NO FORMALIZABLE | — | Reglas presupuestarias y de equilibrio financiero sin sujeto ni supuesto comprobable | [a18](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a18) |
| [RD1541/2011 23-27] órganos gestores de formación, libramientos a las CCAA, justificación, remanentes y colaboración | NO FORMALIZABLE | — | Procedimiento presupuestario entre administraciones, sin regla de derecho del beneficiario | [a23](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a23) |
| [RD1541/2011 28-32] órganos gestores, compromiso de actividad, infracciones, reintegro y aplicación a presupuestos | PARCIAL | — | El art. 29 (inscripción como demandante y compromiso de actividad) sí tiene regla | [a29](https://www.boe.es/buscar/act.php?id=BOE-A-2011-17173&p=20251231&tn=1#a29) |

**Cobertura del RD 1541/2011: 0 de 23 unidades formalizadas (0 %); 13 FALTA, 7 PARCIAL, 2 NO
FORMALIZABLE, 1 DEROGADO.**

---

## 6. Incapacidad temporal del autónomo (arts. 169-174, 309.2 y 321 TRLGSS; RD 1273/2003; RD 625/2014)

| unidad | estado | ubicación | nota | fuente |
|---|---|---|---|---|
| [TRLGSS 169.1.a)] duración máxima **365 días**, prorrogables por **180** «cuando se presuma que puede ser dado de alta por curación» | FALTA | — | 365 + 180 = 545, que es el plazo del art. 174.1: la coherencia entre ambos es un teorema, no un dato | [a169](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a169) |
| [TRLGSS 169.1.a)] párr. 2-3: situaciones especiales (menstruación incapacitante secundaria, interrupción del embarazo, gestación desde la semana 39) | FALTA | — | Añadidas por la Ley 6/2024 con efectos 3-3-2025: **hay que modelarlas en 2025** | [a169](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a169) |
| [TRLGSS 169.1.a)] párr. 4: donación de órganos, con días discontinuos | FALTA | — | Particularidad: la IT comprende días no consecutivos | [a169](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a169) |
| [TRLGSS 170] competencias del INSS y plazos de disconformidad (**4**, **7** y **11** días naturales) | FALTA | — | Tres plazos encadenados, todos decidibles | [a170](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a170) |
| [TRLGSS 171.1] la prestación es «un tanto por ciento sobre la base reguladora» que se fija en las normas de desarrollo | FALTA | — | **Hallazgo**: el TRLGSS de 2025 **no contiene el 60 % ni el 75 %**. La cuantía del RETA está en el RD 1273/2003 art. 11 | [a171](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a171) |
| [TRLGSS 171.1] párr. 2-3: donación de órganos al **100 %**; las situaciones especiales al 100 % de la cuantía común | FALTA | — | Único porcentaje que el TRLGSS escribe con número | [a171](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a171) |
| [TRLGSS 171.2] base reguladora de CC = base de cotización del **mes anterior al previo** al hecho causante / días; **/30** si retribución mensual y mes completo | FALTA | — | El «mes anterior al previo» es la trampa clásica | [a171](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a171) |
| [TRLGSS 171.2] párr. 3: base reguladora de CP = base de CP sin horas extra / días + horas extra del año anterior / **365** | FALTA | — | Suma de dos cocientes con denominadores distintos | [a171](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a171) |
| [TRLGSS 171.3] alta en el mes anterior o en el mismo mes | FALTA | — | Dos reglas de prorrateo | [a171](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a171) |
| [TRLGSS 172.1.a)] carencia de **180 días en 5 años** en enfermedad común; sin carencia en las situaciones especiales | FALTA | — | El «en 5 años» exige ventana móvil | [a172](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a172) |
| [TRLGSS 172.1.b)] **sin carencia** en accidente (sea o no de trabajo) y enfermedad profesional | FALTA | — | Regla de una línea | [a172](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a172) |
| [TRLGSS 173.1] nacimiento del subsidio: **día siguiente** (AT/EP), **día 4** (EC/ANL), mismo día o día siguiente en las situaciones especiales | FALTA | — | El reparto 4-15 (a cargo del empresario) no aplica al autónomo: no hay empresario | [a173](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a173) |
| [TRLGSS 174.1] extinción: **545 días naturales**, alta médica, IP con o sin declaración, jubilación, incomparecencia, fallecimiento | FALTA | — | Lista cerrada | [a174](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a174) |
| [TRLGSS 174.2] calificación de la IP en **90 días**; demora con tope de **730 días** sumados IT y prolongación | FALTA | — | Dos plazos y un tope | [a174](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a174) |
| [TRLGSS 174.3] nueva baja por la misma patología: tras **180 días**; una sola vez antes si el INSS lo acuerda | FALTA | — | Regla temporal con excepción | [a174](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a174) |
| [TRLGSS 174.5] prolongación de efectos económicos y retroacción de la IP | FALTA | — | Regla de coordinación con la IP | [a174](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a174) |
| [TRLGSS 309.2] transcurridos **60 días** de IT con derecho a prestación, el pago de las cuotas por todas las contingencias corresponde a la mutua o al SEPE | FALTA | — | **Corrección de cita**: el encargo lo atribuye al art. 308.1.c).5.ª, que regula la base definitiva sin declaración de IRPF. La regla está en el art. 309.2 (y en la Orden PJC/178/2025 art. 37.4) | [a309](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a309) |
| [TRLGSS 321.1] nacimiento en el RETA: **día 4**; **día siguiente** si AT/EP | FALTA | — | Es la regla que hace inaplicable el reparto 4-15 del RG al autónomo | [a321](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a321) |
| [TRLGSS 321.2] porcentajes de CC = los del RG | FALTA | — | Remisión que se resuelve con el RD 1273/2003 art. 11 | [a321](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a321) |
| [RD1273/2003 6.2] base reguladora de la IT del RETA = base de cotización del **mes anterior a la baja / 30**, mantenida todo el proceso salvo base inferior elegida | FALTA | — | **Norma que faltaba en el encargo** y que es imprescindible: única base reguladora de IT del autónomo con CP | [a6](https://www.boe.es/buscar/act.php?id=BOE-A-2003-19458&p=20251231&tn=1#asexto) |
| [RD1273/2003 9] régimen jurídico: este capítulo y, en lo no previsto, el RG | FALTA | — | Orden de prelación | [a9](https://www.boe.es/buscar/act.php?id=BOE-A-2003-19458&p=20251231&tn=1#anovena) |
| [RD1273/2003 10] nacimiento: día 4 (general) / día siguiente (AT o EP) | FALTA | — | Confirma el art. 321.1 | [a10](https://www.boe.es/buscar/act.php?id=BOE-A-2003-19458&p=20251231&tn=1#adecima) |
| **[RD1273/2003 11]** cuantía: **60 % del día 4 al 20**; **75 % desde el 21**; **75 % desde el día siguiente** en AT/EP | FALTA | — **Este es el 60/75 que el encargo atribuye al TRLGSS.** No está en el TRLGSS: está aquí, y solo para el RETA | [a11](https://www.boe.es/buscar/act.php?id=BOE-A-2003-19458&p=20251231&tn=1#aundecima) |
| [RD1273/2003 12] requisitos: al corriente en el pago (con los efectos de la invitación) **+ declaración sobre quién gestiona el establecimiento o del cese temporal o definitivo**, con **suspensión cautelar** si no se presenta | FALTA | — Es la «declaración de situación de la actividad» del encargo: aquí, no en el TRLGSS | La falta de declaración no extingue: suspende cautelarmente | [a12](https://www.boe.es/buscar/act.php?id=BOE-A-2003-19458&p=20251231&tn=1#aduodecima) |
| [RD625/2014 2.3] cuatro grupos de procesos y plazos de los partes: < 5 días → alta en el mismo acto; 5-30 → revisión ≤ 7 días y confirmaciones ≤ 14; 31-60 → revisión ≤ 7 y confirmaciones ≤ 28; ≥ 61 → revisión ≤ 14 y confirmaciones ≤ 35 | FALTA | — | Ocho umbrales decidibles; es la parte formalizable del RD 625/2014 | [a2](https://www.boe.es/buscar/act.php?id=BOE-A-2014-7684&p=20251231&tn=1#a2) |
| [RD625/2014] resto (contenido de los partes, modelos, transmisión telemática, datos obligatorios) | NO FORMALIZABLE | — | Reglas de forma documental sin consecuencia jurídica comprobable | [a1](https://www.boe.es/buscar/act.php?id=BOE-A-2014-7684&p=20251231&tn=1#a1) |

**Cobertura de la IT: 0 de 26 unidades formalizadas (0 %); 25 FALTA, 1 NO FORMALIZABLE, con una
corrección de fuente (D2).**

---

## 7. Nacimiento y cuidado de menor, riesgo durante el embarazo y lactancia

| unidad | estado | ubicación | nota | fuente |
|---|---|---|---|---|
| [TRLGSS 177] situaciones protegidas: nacimiento, adopción, guarda con fines de adopción y acogimiento familiar, durante los descansos del art. 48.4, 5 y 6 ET | FALTA | — | **La duración no está en el TRLGSS**: el art. 177 remite al ET. El «19 semanas» del encargo **no aparece** en el texto de 2025 (`grep` de «diecinueve semanas» y «19 semanas» sin resultados) | [a177](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a177) |
| [TRLGSS 177] nota: declarado inconstitucional sin nulidad por STC 140/2024 (FJ 7) | SIN VERIFICAR (alcance) | — | El consolidado recoge la declaración pero no su alcance; no se modela hasta leer la sentencia | [a177](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a177) |
| [TRLGSS 178.1.a)] < 21 años: **sin carencia** | FALTA | — | Tres tramos de edad con carencias distintas | [a178](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a178) |
| [TRLGSS 178.1.b)] 21-25 años: **90 días en 7 años** o **180 días** en toda la vida laboral | FALTA | — | Alternativa disyuntiva (basta una) | [a178](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a178) |
| [TRLGSS 178.1.c)] ≥ 26 años: **180 días en 7 años** o **360 días** en toda la vida laboral | FALTA | — | Ídem con el doble de cifras | [a178](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a178) |
| [TRLGSS 178.2-3] edad de referencia (nacimiento, decisión administrativa o resolución judicial; adopción internacional) | FALTA | — | Fija el momento de cómputo de la edad | [a178](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a178) |
| [TRLGSS 178.4] **nuevo en 2025**: al inicio de cada período de descanso hay que estar en alta o asimilada | FALTA | — Añadido por el **RDL 9/2025** (BOE-A-2025-15741), en vigor desde el 31-07-2025 | Es el único cambio de 2025 en esta materia: quien formalice con el texto de 2024 se lo pierde | [a178](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a178) |
| [TRLGSS 179] base reguladora del RG (base del mes anterior / días) y resolución provisional | FALTA | — | En el RETA se sustituye por el art. 318.a): el 179.1 y 2 están excluidos por el art. 318.a) | [a179](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a179) |
| [TRLGSS 180] pérdida o suspensión: fraude o trabajo durante el descanso | FALTA | — | Regla con dos causas | [a180](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a180) |
| [TRLGSS 181] subsidio **no contributivo**: mismos requisitos **salvo la carencia** | FALTA | — Modificado por el RDL 9/2025 | — | [a181](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a181) |
| [TRLGSS 182] no contributivo: **100 % del IPREM**, o la base reguladora si es inferior; duración = descanso **obligatorio** (42 días = 6 semanas) **+ 14 días** en familia numerosa, **monoparentalidad**, nacimiento múltiple o discapacidad ≥ 65 %, con un solo incremento | FALTA | — Texto del RDL 9/2025 | Los «42 días» del encargo son las 6 semanas del descanso obligatorio, no una cifra autónoma | [a182](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a182) |
| [TRLGSS 318.a)] párr. 2: base reguladora del RETA = suma de bases de los **6 meses** anteriores / **180** | FALTA | — | Regla propia y completa del RETA | [a318](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a318) |
| [TRLGSS 318.a)] párr. 3: si no hubo alta todo el período, dividir entre los **días en alta** | FALTA | — | Denominador alternativo | [a318](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a318) |
| [TRLGSS 318.a)] párr. 4: duración y distribución = los descansos de los trabajadores por cuenta ajena; **jornada parcial** posible | FALTA | — El 50 % del disfrute parcial es del ET, no del TRLGSS | Doble remisión (ET 48.4 y reglamento) | [a318](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a318) |
| [TRLGSS 184-185] corresponsabilidad en el cuidado del lactante: 100 % de la base de IT-CC; un solo progenitor | FALTA | — | Aplicable al RETA por el 318.b) | [a185](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a185) |
| [TRLGSS 186-187] riesgo durante el embarazo: naturaleza de **contingencia profesional**; **100 %** de la base de IT-CP; desde la suspensión hasta el parto | FALTA | — | Dos reglas: la naturaleza (CP) y el porcentaje | [a187](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a187) |
| [TRLGSS 188-189] riesgo durante la lactancia: igual régimen; se extingue a los **9 meses** del hijo | FALTA | — | Plazo propio | [a189](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a189) |
| [TRLGSS 318.b)] remisión del RETA a los capítulos VII-X | FALTA | — | Sin especialidades propias salvo la base reguladora | [a318](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a318) |
| [RD295/2009 14.8.ª, 21.4.d) y 47] **declaración de situación de la actividad** de la trabajadora autónoma (no TRADE, no SETCPA), «si la entidad gestora lo estima conveniente» | FALTA | — | Único contenido del RD 295/2009 propio del RETA | [a21](https://www.boe.es/buscar/act.php?id=BOE-A-2009-4724&p=20251231&tn=1#a21) |
| [RD295/2009] resto (informe de maternidad, documentos, procedimiento, paternidad) | FUERA DE ALCANCE 2025 | — | Habla de «maternidad» y «paternidad» y remite al ET de 1995 y a la Ley 7/2007: tras el RDL 6/2019 la prestación es única y la norma aplicable es el TRLGSS | [a1](https://www.boe.es/buscar/act.php?id=BOE-A-2009-4724&p=20251231&tn=1#a1) |

**Cobertura de nacimiento y riesgo: 0 de 20 unidades formalizadas (0 %); 18 FALTA, 1 SIN VERIFICAR,
1 FUERA DE ALCANCE.**

---

## 8. Jubilación activa del autónomo y cuantía de la jubilación

| unidad | estado | ubicación | nota | fuente |
|---|---|---|---|---|
| [TRLGSS 205.1.a)] edad ordinaria: 67 años, o 65 con **38 años y 6 meses** | PARCIAL (desplazado) | — | Es la redacción **de 2027**; en 2025 la desplaza la DT 7.ª. Formalizar el artículo sin la DT produce un error de 4 meses | [a205](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a205) |
| [TRLGSS DT 7.ª] escala gradual: **2025 → 65 años con 38 años y 3 meses; en otro caso 66 años y 8 meses** | FALTA | — | Tabla de quince filas (2013-2027+); la de 2025 es la que se usa | [dt7](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#dtseptima) |
| [TRLGSS 205.1.b)] carencia de **15 años**, con **2 en los últimos 15** | FALTA | — | Dos condiciones sobre ventanas distintas | [a205](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a205) |
| [TRLGSS 214.1] requisitos de la jubilación activa: edad del 205.1.a), carencia del 205.1.b) **en la fecha de esa edad**, y **≥ 1 año entre esa fecha y el hecho causante**; no valen anticipaciones ni bonificaciones | FALTA | — | La regla del año de demora es la que mide el porcentaje | [a214](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a214) |
| [TRLGSS 214.1] párr. 2: si la carencia se reúne después, el año se computa desde esa fecha | FALTA | — | Caso límite con solución expresa | [a214](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a214) |
| [TRLGSS 214.2] **escala de la reforma del RDL 11/2024** (en vigor 1-4-2025): 1 año → **45 %**; 2 → **55 %**; 3 → **65 %**; 4 → **80 %**; ≥ 5 → **100 %**; sobre la pensión inicial del art. 210, con complemento de maternidad o brecha de género y **sin** complemento por mínimos | FALTA | — Verificado en el texto a 31-12-2025: ya rige la escala, no el 50 % anterior | Es la reforma que el encargo pide comprobar, y está | [a214](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a214) |
| [TRLGSS 214.2] párr. 2-4: **+5 puntos porcentuales** por cada 12 meses ininterrumpidos en jubilación activa, máximo 100 %; se cobra desde el día 1.º del mes siguiente; años completos | FALTA | — | Regla incremental: se puede demostrar que la escala nunca baja | [a214](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a214) |
| [TRLGSS 214.3] **75 %** para el autónomo con al menos un trabajador por cuenta ajena **indefinido con 18 meses de antigüedad**, o que contrate indefinido a uno sin vínculo en los 2 años anteriores, cuando la demora sea de 1 a 3 años; desde el 4.º año, la escala del 214.2 | FALTA | — | Es la regla del «autónomo con trabajador» del encargo, con sus dos alternativas y su fecha de corte | [a214](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a214) |
| [TRLGSS 214.4] la cotización durante la jubilación activa **no incrementa** el porcentaje de la base reguladora ni el complemento de demora | FALTA | — | Regla negativa; contrasta con la regla general de la jubilación | [a214](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a214) |
| [TRLGSS 214.5-8] revalorización con el porcentaje aplicado; **sin complemento de mínimos**; consideración de pensionista; restablecimiento íntegro al cesar | FALTA | — | Cuatro reglas en cuatro apartados | [a214](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a214) |
| [TRLGSS 214.9] exclusión del **sector público** (art. 1.1 párr. 2 Ley 53/1984) | FALTA | — | Condición negativa por referencia externa | [a214](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a214) |
| [TRLGSS 310.1] cotización durante la jubilación activa: **solo IT y CP** + **cotización especial de solidaridad del 9 %** sobre la base de CC, no computable | FALTA | `s5-cot-033` | El 9 % no da derecho a prestación: modelarlo como cuota, no como cotización | [a310](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a310) |
| [TRLGSS 310.2] pensionistas en **mutualidad alternativa**: 9 % sobre la base mínima del tramo 1, deducido de la pensión | FALTA | `s5-cot-033` | Misma cuota, base distinta | [a310](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a310) |
| [TRLGSS 322] cuantía de la pensión de jubilación del RETA: escala del RG por años de cotización efectiva | FALTA | — | Cierra el módulo: permite calcular la pensión inicial a la que se aplica el porcentaje del 214.2 | [a322](https://www.boe.es/buscar/act.php?id=BOE-A-2015-11724&p=20251231&tn=1#a322) |

**Cobertura de jubilación activa: 0 de 14 unidades formalizadas (0 %); 13 FALTA, 1 PARCIAL
(desplazado).**

---

## 9. Citas del encargo que el texto de 2025 no sostiene

Se dejan aparte porque afectan al diseño de las tareas y a quien audite después.

- **D1. El 60 %/75 % de la IT no está en el TRLGSS.** El art. 171.1 solo dice «un tanto por ciento
  que se fijará … en las normas de desarrollo»; el art. 321.2 remite a los porcentajes del RG. Las
  cifras están en el **RD 1273/2003, art. 11**, y solo para el RETA. Cualquier tarea que cite
  `[TRLGSS 171]` para el 60 % es incorrecta.
- **D2. La «exoneración de cuotas desde el día 61» no es el art. 308.1.c).5.ª.** Es el **art. 309.2**
  (y la Orden PJC/178/2025 art. 37.4): no se exonera el importe, cambia el obligado al pago — desde
  los 60 días la mutua o el SEPE hacen efectivas las cuotas por todas las contingencias. El
  308.1.c).5.ª regula la base definitiva de quien no presenta IRPF.
- **D3. El art. 318 no regula «estar al corriente de pago» ni la invitación al pago.** El «al
  corriente» es el art. 314 párr. 3 (remisión al art. 47) y la invitación al pago de 30 días es el
  art. 330.1.e).
- **D4. Los socios de sociedades de capital y las cooperativas no son el art. 331.1.d) y e).** El
  331.1.d) es violencia de género o sexual y el 331.1.e) divorcio con ayuda familiar. Los socios de
  capital están en el **art. 334**, los socios de cooperativas en el **art. 335** y la actividad
  conjunta en el **art. 336**.
- **D5. No hay ampliación a 19 semanas en 2025.** `grep` de «diecinueve semanas» y «19 semanas» sobre
  el TRLGSS a 31-12-2025 no devuelve nada; el art. 177 sigue remitiendo al art. 48.4 ET y la duración
  no es una cifra del TRLGSS. Lo que el **RDL 9/2025** (en vigor 31-07-2025) sí cambió es el
  **art. 178.4** (alta al inicio de cada período de descanso), el **art. 181** y el **art. 182**
  (duración del subsidio no contributivo y sus +14 días). Queda **SIN VERIFICAR** si alguna norma no
  incorporada al TRLGSS (el ET o el propio RDL 9/2025 en su parte no refundida) introduce las 19
  semanas: no se ha localizado en las fuentes consultadas.
- **D6. La carencia del cese no es de «12 meses continuados».** El art. 338.1 exige 12 meses dentro de
  los 24 inmediatamente anteriores y que las cotizaciones estén entre los 48 previos. La fórmula
  «continuados e inmediatamente anteriores» es del **RD 1541/2011 art. 12.1**, que es más estricta
  que la ley y, siendo anterior al TRLGSS, no puede prevalecer sobre el art. 338.1.
- **D7. El art. 331.1.a).4.º no habla de «reducción de ingresos del 75 % en dos trimestres» como
  único requisito**: exige además, y de forma acumulativa, la reducción del 60 % de la jornada de
  todos los trabajadores o la suspensión del 60 % de la plantilla, y que los rendimientos netos
  mensuales no alcancen el SMI. La lectura del encargo, tomada sola, daría derecho a quien no lo
  tiene.

## 10. Otras fricciones detectadas

- **F1.** El art. 331.1.a).3.º sigue citando la **Ley 22/2003 Concursal**, derogada por el RDLeg
  1/2020 (TRLC). Formalizar el concepto (concurso que impide continuar), no la cita.
- **F2.** El **RD 1541/2011 desarrolla una ley derogada** (Ley 32/2010, DD única 18 TRLGSS). Sus
  remisiones internas («art. 5.1.a).1.º Ley 32/2010», «art. 231 LGSS 1994») se traducen por la DA
  única del TRLGSS, y su art. 12.5 (60 años) decae con la DA 1.ª de la Ley 32/2010.
- **F3.** El **RD 295/2009** habla de «maternidad» y «paternidad» y remite al ET de 1995; tras el RDL
  6/2019 la prestación es única. Su único contenido vivo para el RETA es la declaración de situación
  de la actividad (arts. 14.8.ª, 21.4.d y 47).
- **F4.** El art. 205.1.a) está consolidado con la redacción de 2027 y la DT 7.ª es la que rige en
  2025: un modelo que lea solo el artículo se equivoca en 4 meses de edad y en 3 de cotización.
- **F5.** La lista de «epígrafes 4.º y 5.º del art. 331.1.a)» (cese parcial) reaparece en los arts.
  329.1.b), 330.1.f), 337.2, 339.2, 339.3, 340.1.c) y 342.1 con efectos distintos en cada uno. Hay
  que modelarla **una vez** como predicado compartido; repetirla siete veces es la vía segura a la
  inconsistencia.
- **F6.** El **art. 329 de 2025 no tiene letra c)**. El volcado del BOE la muestra dentro de
  «Redacción vigente» porque corresponde a la redacción anterior a 2022; quien formalice desde el
  volcado, y no desde la vista `p=20251231`, creará una regla inexistente.

---

## 11. Resumen de cobertura

| Norma | Unidades | FORMALIZADO | PARCIAL | FALTA | NO FORMALIZABLE | FUERA DE ALCANCE | Derogado / sin verificar | % cubierto |
|---|---|---|---|---|---|---|---|---|
| TRLGSS Título IV (arts. 314-326) | 23 | 0 | 0 | 22 | 0 | 1 | 0 | **0 %** |
| TRLGSS Título V (arts. 327-350) + DA 48.ª | 48 | 0 | 1 | 46 | 1 | 0 | 0 | **0 %** |
| RD 1541/2011 | 23 | 0 | 7 | 13 | 2 | 0 | 1 derogado | **0 %** |
| IT (arts. 169-174, 309.2, 321; RD 1273/2003; RD 625/2014) | 26 | 0 | 0 | 25 | 1 | 0 | 0 | **0 %** |
| Nacimiento y riesgo (arts. 177-189, 318.a-b; RD 295/2009) | 20 | 0 | 0 | 18 | 0 | 1 | 1 sin verificar | **0 %** |
| Jubilación activa (arts. 205, 214, 310, 322, DT 7.ª) | 14 | 0 | 1 | 13 | 0 | 0 | 0 | **0 %** |
| **Total** | **154** | **0** | **9** | **137** | **4** | **2** | **2** | **0 %** |

Lectura: **nada de esta unidad está formalizado**. Lo que existe en el repositorio
(`CotizacionRETA.lean`) es el lado de la cotización (art. 308), que es la entrada del cálculo de la
base reguladora pero no una prestación. El trabajo pendiente son **33 tareas**
(`s5_reta_prest.tareas.json`), ordenadas por prioridad y sin solapes:

| Orden | Fichero | Tareas | Qué cierra |
|---|---|---|---|
| 1 | `LeyEspanola/Autonomos/ParametrosProteccion.lean` | 001 | IPREM, SMI, bases, tipos y edad de jubilación como parámetros con `parametros2025` |
| 2 | `LeyEspanola/Autonomos/CeseActividadSituacion.lean` | 002-008 | arts. 327, 330, 331 (los tres ETOP cuantificados, el cese parcial y la fuerza mayor) y 332 |
| 3 | `LeyEspanola/Autonomos/CeseActividadSolicitud.lean` | 009, 010, 011 | arts. 333-336 y 337 (nacimiento y plazos) |
| 4 | `LeyEspanola/Autonomos/CeseActividadDuracion.lean` | 012, 015 | art. 338 y las reglas de consumo del RD 1541/2011 |
| 5 | `LeyEspanola/Autonomos/CeseActividadCuantia.lean` | 013, 014 | art. 339 completo |
| 6 | `LeyEspanola/Autonomos/CeseActividadGestion.lean` | 016-019 | arts. 340-350 |
| 7 | `LeyEspanola/Autonomos/MecanismoREDAutonomos.lean` | 020 | DA 48.ª |
| 8 | `LeyEspanola/Autonomos/IncapacidadTemporalRETA.lean` | 021-024 | arts. 169-174, 309.2, 321, RD 1273/2003 y RD 625/2014 2.3 |
| 9 | `LeyEspanola/Autonomos/CoberturaRETA.lean` | 025, 026 | arts. 314-317, 319, 320 y 322 |
| 10 | `LeyEspanola/Autonomos/NacimientoRETA.lean` | 027, 028 | arts. 178, 181, 182 y 318.a) |
| 11 | `LeyEspanola/Autonomos/RiesgoEmbarazoLactancia.lean` | 029 | arts. 186-189 y 318.b) |
| 12 | `LeyEspanola/Autonomos/JubilacionActiva.lean` | 030-032 | arts. 205, 214, 310 y DT 7.ª |
| 13 | `LeyEspanola/Autonomos/ReglamentoCeseActividad.lean` | 033 | RD 1541/2011: reglas especiales, reapertura y opción |

Tres precisiones sobre el plan:

- **Parámetros.** `ParametrosProteccion.lean` (001) importa `ParametrosCotizacion.lean` de `s5-cot-001`
  y no repite IPREM mensual, SMI mensual, bases ni tipos. Si las dos unidades se ejecutan en paralelo,
  la 001 espera a `s5-cot-001`.
- **Filas delegadas.** Los arts. 315, 316.1 y 310 se cierran con `s5-cot-036` y `s5-cot-033`; por eso
  ninguna tarea de este plan los formaliza y los módulos 025 y 032 los consumen.
- **Orden.** Dentro de las tareas de prioridad alta, el orden de ejecución es 001 → 002-007 → 011-014
  → 016 → 021-023; nacimiento y jubilación activa van después, como marca el encargo.

Los nombres de fichero evitan los que ya tiene reservados la unidad `s5.parcial-leta-foral` en
`revision/cobertura/RESERVADAS-luffy.md` (`AltaBajaRETA.lean`, `CoberturaMutuaRETA.lean`,
`EstatutoTrabajoAutonomo.lean`, `TRADE*.lean`, `RepresentacionAutonomos.lean`,
`ConsejoTrabajoAutonomo.lean`). Ninguna tarea de este inventario escribe en ellos.
`LeyEspanola.lean` no importa hoy el área `Autonomos`: añadir el `import` corresponde a quien cierre
la integración, no a las tareas de este inventario.
