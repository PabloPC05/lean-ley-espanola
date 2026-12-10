# Plan de migración a `LeyEspanola/Comun/` (átomo R1)

Informe de preparación, **solo lectura**: no se ha tocado un solo `.lean`. Recoge el inventario de
las cuatro duplicaciones que el refactor aprobado tiene que resolver (`Centimos`, `PuntosBasicos`,
`Fecha` y `ComunidadAutonoma`), el grafo de imports real del repositorio con sus dependencias
invertidas, la definición canónica que se propone para cada tipo, el orden de migración por lotes
que no se pisan, los riesgos y cómo se verifica cada lote.

Lo que [`PLAN.md`](../PLAN.md) fija como decisión (apartado «Decisiones de Pablo (10-12-2026)»):

> **Refactor estructural aprobado:** una capa común `Comun/` para `Centimos`, `PuntosBasicos` y
> `Fecha` (hoy definidos muchas veces), corregir las dependencias invertidas y deduplicar los
> artículos modelados varias veces. Se hace cuando no haya agentes tocando el repositorio, porque
> cambia casi todos los ficheros.

y como orden de lo pendiente, punto 8: «Refactor estructural (`Comun/`), cuando el repositorio esté
quieto». Este informe es el paso previo de ese punto 8.

`ComunidadAutonoma` no está en la lista de arriba, pero es la misma clase de duplicación y se
inventaría aquí porque el refactor la necesita decidida antes de tocar `ISD/SucesionesYDonaciones`,
`IRPF/CuotaYEscalas` y `Territorial/ITPAJDAutonomico`. Es la única ampliación de alcance que
propongo, y es de tres líneas por sitio.

**Cómo se ha hecho.** `grep` dirigido sobre los 271 módulos de `LeyEspanola/`, lectura completa de
cada sitio de definición y de sus operadores, extracción programática del grafo de imports (aristas
módulo a módulo y agregadas por área) y lectura del texto oficial con `scripts/norma.py --ley IRPF`
para los arts. 38 y 72 LIRPF. Los recuentos de ocurrencias son de `grep -o`, no de líneas. No hay
ninguna cifra en este informe que no salga de un fichero del repositorio o del texto del BOE que
sirve `norma.py`; lo que no he podido comprobar está marcado como tal en §7.

---

## 1. Inventario

### 1.1 `Centimos` — 14 definiciones, todas idénticas

Todas son `abbrev Centimos := Nat` dentro del espacio de nombres de su área. Ninguna difiere en el
cuerpo; solo cambia la redacción del docstring y los compañeros de viaje del fichero.

| # | Fichero:línea | Espacio de nombres | Docstring | Declaraciones en el fichero |
|---|---|---|---|---|
| 1 | `LeyEspanola/LGT/Tipos.lean:27` | `LeyEspanola.LGT` | «Importe no negativo expresado en céntimos de euro (`1 € = 100`)» | 25 |
| 2 | `LeyEspanola/Subvenciones/Tipos.lean:16` | `LeyEspanola.Subvenciones` | «…en céntimos de euro (1 € = 100 céntimos)» | 11 |
| 3 | `LeyEspanola/HaciendasLocales/Tipos.lean:16` | `LeyEspanola.HaciendasLocales` | idem | 13 |
| 4 | `LeyEspanola/IRNR/Tipos.lean:16` | `LeyEspanola.IRNR` | idem | 14 |
| 5 | `LeyEspanola/ImpuestosEspeciales/Tipos.lean:14` | `LeyEspanola.ImpuestosEspeciales` | idem | 10 |
| 6 | `LeyEspanola/ITPAJD/Tipos.lean:15` | `LeyEspanola.ITPAJD` | idem | 13 |
| 7 | `LeyEspanola/IS/Tipos.lean:17` | `LeyEspanola.IS` | idem | 30 |
| 8 | `LeyEspanola/IRPF/Tipos.lean:31` | `LeyEspanola.IRPF` | idem | 25 |
| 9 | `LeyEspanola/Patrimonio/Tipos.lean:17` | `LeyEspanola.Patrimonio` | idem | 18 |
| 10 | `LeyEspanola/Presupuestaria/Tipos.lean:11` | `LeyEspanola.Presupuestaria` | idem | 6 |
| 11 | `LeyEspanola/ISD/Tipos.lean:16` | `LeyEspanola.ISD` | idem | 17 |
| 12 | `LeyEspanola/IVA/Tipos.lean:28` | `LeyEspanola.IVA` | «Importe no negativo expresado en céntimos de euro (`1 € = 100`)» | 23 |
| 13 | `LeyEspanola/OtrosTributos/Tipos.lean:12` | `LeyEspanola.OtrosTributos` | «…(1 € = 100 céntimos)» | 5 |
| 14 | `LeyEspanola/FinanciacionCCAA/Tipos.lean:12` | `LeyEspanola.FinanciacionCCAA` | idem | 9 |

10.757 apariciones del token `Centimos` en `LeyEspanola/`. **Diferencias entre las catorce: ninguna
en el tipo; solo en los ayudantes que cada fichero añade al lado** (§1.5) y en el docstring.

Unidades derivadas que **no** son duplicados de `Centimos` y no deben migrarse como si lo fueran,
porque llevan la magnitud en el nombre: `CentimosPorTonelada`, `CentimosPorKilogramo` y
`CentimosPorMetroCubico` en `LeyEspanola/OtrosTributos/ImpuestosMedioambientales.lean:322,325,328`
(todas `abbrev := Nat`).

### 1.2 `PuntosBasicos` — 14 definiciones, todas idénticas

Mismos catorce ficheros y mismo cuerpo, `abbrev PuntosBasicos := Nat`. La convención es única en
todo el repositorio y está comprobada: **1 % = 100**, es decir, centésimas de punto porcentual, y
todo el que aplica puntos básicos divide por 10000.

| Fichero:línea | Docstring (ejemplos que da) |
|---|---|
| `LeyEspanola/LGT/Tipos.lean:33` | `1 % = 100`, `25 % = 2500`, `100 % = 10000` |
| `LeyEspanola/Subvenciones/Tipos.lean:19` | `100 % = 10000; 50 % = 5000; 25 % = 2500` |
| `LeyEspanola/HaciendasLocales/Tipos.lean:22` | … `0,4 % = 40; 1,1 % = 110; 4 % = 400; 30 % = 3000` |
| `LeyEspanola/IRNR/Tipos.lean:22` | … `24 % = 2400; 19 % = 1900; 3 % = 300` |
| `LeyEspanola/ImpuestosEspeciales/Tipos.lean:17` | «`5,11269632 %` se expresa en unidades apropiadas o pb» |
| `LeyEspanola/ITPAJD/Tipos.lean:18` | … `6 % = 600; 4 % = 400; 1 % = 100; 0,5 % = 50` |
| `LeyEspanola/IS/Tipos.lean:23` | … `25 % = 2500; 15 % = 1500` |
| `LeyEspanola/IRPF/Tipos.lean:37` | `1 % = 100`, `9,50 % = 950`, `10,05 % = 1005`, `100 % = 10000` |
| `LeyEspanola/Patrimonio/Tipos.lean:23` | … `3,5 % = 350; 0,2 % = 20` |
| `LeyEspanola/Presupuestaria/Tipos.lean:17` | `100 % = 10000` |
| `LeyEspanola/ISD/Tipos.lean:19` | … `7,65 % = 765; 34 % = 3400` |
| `LeyEspanola/IVA/Tipos.lean:34` | `1 % = 100`, `21 % = 2100`, `5,2 % = 520` |
| `LeyEspanola/OtrosTributos/Tipos.lean:15` | … `3 % = 300; 0,2 % = 20` |
| `LeyEspanola/FinanciacionCCAA/Tipos.lean:18` | `100 % = 10000` |

1.661 apariciones del token. Comprobado que no hay ninguna escala alternativa escondida: las
funciones que aplican puntos básicos suman 162 divisiones `/ 10000` en todo `LeyEspanola/`, y las
únicas siete `/ 100000` son del Reglamento de Impuestos Especiales (§1.2.1).

#### 1.2.1 Los tipos hermanos, que son donde está el peligro de nombre

Al lado de `PuntosBasicos` conviven tres unidades de porcentaje con nombre propio:

- **`Porcentaje`** — `abbrev := Nat`, porcentaje entero 0..100, y su `aplicarPorcentaje` divide por
  100. En `IS/Tipos.lean:26`, `Patrimonio/Tipos.lean:26`, `Presupuestaria/Tipos.lean:14` y
  `FinanciacionCCAA/Tipos.lean:15`.
- **`PartesPorCienMil`** — `abbrev := Nat` (`100 % = 100000`), en
  `ImpuestosEspeciales/ReglamentoIIEE.lean:232`, con `dePuntosBasicos (pb : PuntosBasicos)` en
  `:240` que hace `pb * 10` y un teorema que demuestra que las dos unidades son la misma escala
  (`aplicarPorcentaje_de_puntos_basicos`). Es coherente, no contradictorio.
- **`Diezmilesimas`** — `abbrev := Nat` (`1,0000 = 10000`), coeficiente multiplicador del art. 22
  LISD, en `ISD/Tipos.lean:22`, con `aplicarCoeficiente` (`x * coef / 10000`).

El problema no son esos tres: es que **`aplicarPorcentaje` significa dos cosas distintas con el
mismo nombre**. En `LGT/Tipos.lean:46`, `IRPF/Tipos.lean:50`, `IVA/Tipos.lean:47`,
`IS/Tipos.lean:57`, `Patrimonio/Tipos.lean:48`, `Presupuestaria/Tipos.lean:23` y
`FinanciacionCCAA/Tipos.lean:24` divide por **100**. En
`ImpuestosEspeciales/ReglamentoIIEE.lean:236` divide por **100000** sobre `PartesPorCienMil`. Mismo
nombre, misma forma de firma, resultado cien veces distinto. Lo trato en §5.3.

### 1.3 `Fecha` — 12 estructuras, cinco juegos de campos y siete repertorios de operadores

12 módulos declaran `structure Fecha where`. Ninguna se llama igual que otra una vez cualificada
(`LeyEspanola.<Área>.Fecha`), pero un `open` de más las confunde, y los campos **no coinciden**: hay
nueve estructuras de tres campos, dos de dos campos (`mes`,`dia`) y una de dos campos
(`dia`,`mes`) — en ese orden.

| # | Fichero:línea | Campos (en orden) | Defaults | `deriving` | Operadores que declara |
|---|---|---|---|---|---|
| 1 | `LGT/Tipos.lean:62` | `anio`, `mes`, `dia` | — | `Repr, DecidableEq` | `Fecha.le:69`, `Fecha.lt:74` (`Bool`) |
| 2 | `Subvenciones/LeyGeneralSubvenciones.lean:4097` | `dia`, `mes`, `anio` | `:= 1`, `:= 1`, `:= 2024` | `Repr, DecidableEq` | `fecha:4107` (constructor), `Fecha.AnteriorOIgualQue:4111`, `Fecha.AnteriorQue:4117`, `Fecha.VencimientoDelPeriodoMovil:4153` |
| 3 | `HaciendasLocales/TributosLocales.lean:356` | `mes`, `dia` | — | `Repr, DecidableEq` | `Fecha.antesDe:364` (`Bool`), `fechaLimiteTiposIBI:369` |
| 4 | `IRNR/NoResidentes.lean:370` | `anio`, `mes`, `dia` | — | `Repr, DecidableEq` | `Fecha.le:380` (`Bool`) |
| 5 | `IS/Tipos.lean:77` | `anio`, `mes`, `dia` | — | `DecidableEq, Repr` | `Fecha.esAnteriorOIgual:84`, `Fecha.esAnterior:89`, `Fecha.enRango:94` (`Bool`) |
| 6 | `IRPF/Tipos.lean:155` | `anio`, `mes`, `dia` | — | `Repr, DecidableEq` | `Fecha.le:162`, `Fecha.lt:167` (`Bool`) |
| 7 | `Patrimonio/GrandesFortunas.lean:758` | `dia`, `mes` | — | `DecidableEq, Repr` | `fechaDeDevengo:764`, `esFechaDeDevengo:767` (`Bool`) |
| 8 | `Presupuestaria/EstabilidadPresupuestaria.lean:255` | `mes`, `dia` | — | `Repr, DecidableEq` | `Fecha.antesDe:263` (`Prop`), `instance … Decidable:265` |
| 9 | `ISD/SucesionesYDonaciones.lean:2679` | `anio`, `mes`, `dia` | — | `DecidableEq, Repr` | `Fecha.Clave:2687`, `Fecha.AnteriorOIgual:2690` (`Prop`), `instance:2693`, `Fecha.dentroDeAnios:2697` |
| 10 | `IVA/Tipos.lean:69` | `anio`, `mes`, `dia` | — | `Repr, DecidableEq` | `Fecha.le:75`, `Fecha.lt:79` (`Bool`) |
| 11 | `OtrosTributos/DepositosYMargenBanca.lean:344` | `anio`, `mes`, `dia` | — | `Repr, DecidableEq` | `Fecha.anteriorA:354` (`Bool`) |
| 12 | `CE/Disposiciones.lean:624` | `anio`, `mes`, `dia` | — | **solo `Repr`** | `Fecha.Valida:632` (`Prop`) + `instance:635`, `Fecha.AntesOIgual:643` (`Bool`) |

1.164 apariciones del token `Fecha`.

**Diferencias que importan en la migración:**

1. **El orden de los campos no es el mismo.** Ocho estructuras ponen `anio` primero; la de
   `Subvenciones` empieza por `dia`, la de `Patrimonio` también, y las dos de dos campos empiezan por
   `mes`. Como los `example` construyen con
   la notación anónima `⟨…⟩`, el mismo `⟨31, 12⟩` significa cosas distintas según el módulo: en
   `Patrimonio/GrandesFortunas.lean:764` es 31 de diciembre sin año, y en
   `Presupuestaria/EstabilidadPresupuestaria.lean:1658` `{ mes := 4, dia := 1 }` es 1 de abril.
2. **Hay tres `Fecha` sin año**, y no por descuido: modelan una fecha del calendario que se repite
   cada año (el plazo «antes del 1 de julio» del art. 72.6 TRLRHL, el devengo del 31 de diciembre
   del art. 3.Diez ITSGF, los hitos del semestre de la LOEPSF). Unificarlas forzando un año cambiaría
   el significado. Lo trato en §3.2 y §5.5.
3. **Hay dos estilos de comparación**: `Bool` (mayoría) y `Prop` + `instance Decidable`
   (`Presupuestaria`, `ISD`, `CE`). Los dos tienen sitio en el canonical, pero con nombres distintos.
4. **`CE/Disposiciones.Fecha` no deriva `DecidableEq`.** Si se unifica con las demás, gana la
   igualdad decidible: no puede romper nada.
5. **Los operadores viven fuera del fichero que declara la estructura en cuatro casos**, y eso hace
   que un lote «de un solo fichero» no exista para `LGT` ni para `IVA`:
   `LGT/ObligacionesYRecargos.lean:168` (`Fecha.min`), `LGT/SancionesPrincipiosYCuantificacion.lean:196`
   (`Fecha.masAnios`), `:199` (`Fecha.max`), `IVA/ReglamentoIVA.lean:353` (`Fecha.AntesOIgual`), `:361`
   (`Fecha.AntesDe`), `IVA/RecargoEquivalenciaYCaja.lean:1545` (`Fecha.igual`).

Tipos del mismo género que **no** son `Fecha` y no entran en el refactor:
`LGT/Prescripcion.lean:402` `structure FechaAnual` (`anio`, `dia` del año, 1..365, con
`diaSiguiente`, `inicioDelComputo`, `venceA`), `LGT/Inspeccion.lean:1602`
`inductive FechaDelInteresEnRetroaccion`, `OtrosTributos/ImpuestoComplementario.lean:1309`
`inductive FechaDelTipoDeCambio`, `LGT/CuantificacionYDeuda.lean:1168` `structure Vencimiento` y
`IVA/VentanillaUnicaYFranquicia.lean:197` `structure Vencimiento`.

### 1.4 `ComunidadAutonoma` — 4 declaraciones y dos taxonomías que no coinciden

| # | Fichero:línea | Forma | Constructores |
|---|---|---|---|
| 1 | `FinanciacionCCAA/Tipos.lean:32` | `inductive` | 17, `DecidableEq, Repr`, más `ComunidadAutonoma.esRegimenComun:53` |
| 2 | `ISD/SucesionesYDonaciones.lean:2929` | `inductive` | 17, `DecidableEq, Repr` |
| 3 | `IRPF/CuotaYEscalas.lean:967` | `abbrev := Nat` | ninguno: «un número» |
| 4 | `Territorial/ITPAJDAutonomico.lean:353` | `abbrev := LeyEspanola.FinanciacionCCAA.ComunidadAutonoma` | hereda los 17 |

263 apariciones del token; el reparto por área es FinanciacionCCAA 119, Territorial 92, IRPF 22,
Pruebas 5, ISD 4.

**Las dos inductive no son la misma lista.** Coinciden en los nueve primeros constructores y luego
se separan, y el de Valencia se llama distinto:

| Pos. | `FinanciacionCCAA.ComunidadAutonoma` | `ISD.ComunidadAutonoma` |
|---|---|---|
| 1–9 | `andalucia`, `aragon`, `asturias`, `illesBalears`, `canarias`, `cantabria`, `castillaLaMancha`, `castillaYLeon`, `cataluna` | idénticos |
| 10 | `extremadura` | `galicia` |
| 11 | `galicia` | `murcia` |
| 12 | `madrid` | `laRioja` |
| 13 | `murcia` | `madrid` |
| 14 | `laRioja` | **`valenciana`** |
| 15 | **`comunitatValenciana`** | `extremadura` |
| 16 | `paisVasco` | `paisVasco` |
| 17 | `navarra` | `navarra` |

Consecuencias: el orden de los constructores no coincide a partir del décimo — irrelevante mientras
nadie serialice por índice, y hoy nadie lo hace, pero es una trampa para el día que el modelo se
exporte (el módulo `API/ContratosJSON.lean` existe) — y el nombre del constructor valenciano cambia.
`comunitatValenciana` aparece 24 veces; `valenciana` como constructor de `ISD` aparece 1 vez, en
`comunidadesConAutoliquidacionObligatoria` (`ISD/SucesionesYDonaciones.lean:2951-2953`).

**Una tercera taxonomía, con otro nombre, en el mismo concepto:**
`Territorial/ISDyIPAutonomico.lean:138` declara `inductive Comunidad` con solo cinco constructores
(`madrid`, `galicia`, `cataluna`, `andalucia`, `valenciana`), «Comunidades Autónomas de régimen
común que este módulo instancia». No es un duplicado del tipo, es un subconjunto con nombre propio, y
el refactor no debería tragárselo sin decidir antes si se queda como enum cerrado de los regímenes
que el módulo modela o pasa a ser `List ComunidadAutonoma`. Lo dejo señalado en §7.

**Sobre qué conjunto debe enumerar el canonical.** El texto del art. 72.1 LIRPF, leído con
`scripts/norma.py --ley IRPF articulo 72`, habla siempre de «una Comunidad Autónoma» y nunca de
ciudad con Estatuto de Autonomía: «se considerará que los contribuyentes con residencia habitual en
territorio español son residentes en el territorio de una Comunidad Autónoma: 1.º Cuando permanezcan
en su territorio un mayor número de días del período impositivo…». El docstring de
`IRPF/CuotaYEscalas.lean:965-967` dice «Identificador de una comunidad autónoma **o ciudad con
Estatuto de Autonomía**»: esa ampliación no está en el artículo que el módulo formaliza. O se
justifica con fuente, o se corrige el docstring. En §7 lo dejo como decisión abierta, sin
inventarme el régimen de Ceuta y Melilla, que no he comprobado contra norma en este átomo.

### 1.5 La superficie aritmética duplicada al lado de los tipos

El refactor no es solo mover dos `abbrev`. Alrededor de `Centimos` hay **el mismo puñado de
funciones, con cuerpos idénticos, repetido en cada `Tipos.lean`**, y con dos nombres para la misma
cosa:

| Función canónica | Cuerpo | Nombres y sitios actuales |
|---|---|---|
| `aplicarPuntosBasicos` | `importe * pb / 10000` | `aplicarPuntosBasicos` en 11 módulos (Subvenciones:34, HaciendasLocales:40, IRNR:40, ImpuestosEspeciales:35, ITPAJD:36, IS:53, Patrimonio:44, Presupuestaria:27, ISD:40, OtrosTributos:21, FinanciacionCCAA:28) **y** `aplicarPB` en 3 (LGT:42, IRPF:46, IVA:43). 14 definiciones, 2 nombres, 1 cuerpo. |
| `aplicarPorcentaje` | `importe * p / 100` | LGT:46, IRPF:50 e IVA:47 con `(pct : Nat)`; IS:57, Patrimonio:48, Presupuestaria:23 y FinanciacionCCAA:24 con `(p : Porcentaje)`. **Más** la de `ImpuestosEspeciales/ReglamentoIIEE:236`, que divide por 100000 y es otra función (§5.3). |
| `restarTruncado` | `a - b` | `restarTruncado` en 8 módulos (Subvenciones:25, HaciendasLocales:31, IRNR:31, ImpuestosEspeciales:26, ITPAJD:27, `IS:44`, Patrimonio:35, `ISD:31`) **y** `restarSinNegativo` en 3 (LGT:58, IRPF:81, IVA:65). 11 definiciones, 2 nombres. |
| `minCentimos` | `if a ≤ b then a else b` | 11 módulos, idéntico, con dos nombres de teoremas (`minCentimos_le_izq` / `minCentimos_le_izquierda`). |
| `maxCentimos` | `if a ≤ b then b else a` | 10 módulos. |
| `sumaCentimos` | `xs.foldl (· + ·) 0` | Subvenciones, HaciendasLocales, IRNR, ITPAJD, IS, Patrimonio, ISD. |
| `euros` | `n * 100` | 14 módulos. |
| `eurosC` | `e * 100 + c` | 10 módulos. |
| `eurosInt` / `saldoEuros` | `n * 100` sobre `Int` | `eurosInt` en LGT:39, IRPF:43, IVA:40; `saldoEuros` en `IS:35`. |
| `partePositiva` / `parteNegativa` | `s.toNat` / `(-s).toNat` | IRPF:69,71; `IS:38,41`; `IRNR:1865`. |
| `divRedondeoMitadArriba` | `(2*a + b) / (2*b)` | solo IRPF:65 (art. 11 de la Ley 46/1998). |

Específicas de un área, y **no** candidatas a `Comun`: `aplicarTipo` (IS:61),
`aplicarPuntosBasicosSaldo` (IS:65), `aplicarCoeficiente` (ISD:44), `porcentajeRedondeadoArriba`
(IVA:52, art. 104.2 LIVA), `dePuntosBasicos` (ReglamentoIIEE:240).

### 1.6 El art. 38.1 LIRPF está modelado tres veces

`PLAN.md` ya lo tiene apuntado como deuda: «fijar una sola fuente de verdad para el art. 38.1 LIRPF
(modelado tres veces)». Confirmo las tres y sus diferencias.

| # | Fichero:línea | Declaración | Campos | Cita |
|---|---|---|---|---|
| 1 | `IRPF/GananciasPatrimoniales.lean:1872` | `structure ReinversionVivienda` | `ganancia`, `valorDeTransmision`, `principalPendienteDeAmortizar := 0`, `importeReinvertido`, `fechaDeLaTransmision`, `fechaDeLaReinversion`, `esViviendaHabitual := true`, `laNuevaEsViviendaHabitual := true` | `[LIRPF 38.1]` |
| 2 | `IRPF/HerenciasYTransmisionesComplejas.lean:941` | `structure ReinversionEnViviendaHabitual` | … más `precioDeLaNuevaVivienda`, `prestamoDeLaNuevaVivienda := 0`, `entregas : List Entrega` (con `structure Entrega:932`) | `[LIRPF 38.1] [RIRPF 41.1] [RIRPF 41.3]` |
| 3 | `IRPF/ReglamentoIRPF.lean:1348` | `structure ReinversionEnViviendaHabitual` | … más `ventaAPlazos`, `cadaPlazoSeDestinaEnSuEjercicio`, `laReinversionEsEnOtroEjercicio`, `haceConstarLaIntencionDeReinvertir` | `[RIRPF 41.1]` |

Y **tres** `gananciaExcluida` con el mismo nombre y distinto criterio:

- `GananciasPatrimoniales.lean:1906` → `ReinversionVivienda.gananciaExcluida` exige
  `cumpleElPlazo ∧ esViviendaHabitual ∧ laNuevaEsViviendaHabitual`.
- `HerenciasYTransmisionesComplejas.lean:994` → `ReinversionEnViviendaHabitual.gananciaExcluida`
  exige solo las dos condiciones de vivienda habitual (el plazo se comprueba entrega a entrega, en
  `entregaEnPlazo:966`).
- `ReglamentoIRPF.lean:1403` → `ReinversionEnViviendaHabitual.gananciaExcluida` exige
  `condicionesCumplidas:1397`, que añade venta a plazos y constancia de la intención.

Además hay **dos** `gananciaExcluidaProporcional` con cuerpos distintos:

```lean
-- IRPF/GananciasPatrimoniales.lean:1801
def gananciaExcluidaProporcional (ganancia importeTotalObtenido importeReinvertido : Centimos) :=
  if importeTotalObtenido ≤ importeReinvertido then ganancia
  else ganancia * importeReinvertido / importeTotalObtenido

-- IRPF/ReglamentoIRPF.lean:1381
def gananciaExcluidaProporcional (ganancia importeTotal importeReinvertido : Centimos) :=
  if importeTotal = 0 then 0 else ganancia * importeReinvertido / importeTotal
```

No son la misma función. Con `importeTotalObtenido = 0` e `importeReinvertido = 0`, la primera
devuelve la ganancia íntegra y la segunda devuelve 0. El docstring de la primera lo dice y lo
razona («el reparto no necesita tratar aparte el total percibido nulo»); el fichero del Reglamento no
se pronuncia. Es un caso patológico (una ganancia con importe percibido nulo solo sale de un dato
incoherente), pero la migración tiene que elegir una y decir cuál. El texto del art. 38.1 LIRPF,
leído con `norma.py --ley IRPF articulo 38`, solo dice: «Cuando el importe reinvertido sea inferior
al total de lo percibido en la transmisión, únicamente se excluirá de tributación la parte
proporcional de la ganancia patrimonial obtenida que corresponda a la cantidad reinvertida»: regla
para el caso de reinversión inferior, y nada para el total nulo. Con total nulo y reinvertido cero no
hay «cantidad reinvertida», así que la lectura que no añade nada es la del Reglamento.

**Decisión que fija el encargo: la versión canónica del art. 38.1 LIRPF es la de
`IRPF/GananciasPatrimoniales.lean`.** `ReinversionVivienda` y
`ReinversionVivienda.gananciaExcluida` son los nombres canónicos; los otros dos ficheros dejan de
declarar su propia estructura y pasan a usar la canónica, conservando lo suyo (las entregas
sucesivas del art. 41.3 RIRPF en `HerenciasYTransmisionesComplejas`, la venta a plazos y la
constancia de intención del art. 41.3 RIRPF en `ReglamentoIRPF`) como **campos y funciones
auxiliares que producen los datos de la canónica**, no como un tercer y un cuarto modelo del mismo
precepto. El detalle del lote está en §4 y la discrepancia del total nulo se resuelve allí.

---

## 2. Grafo de imports

271 módulos y 748 aristas (las dos cifras son las que publica `landing/estado.json` en
`totales.modulos_lean` y `totales.aristas_imports`). Extraído leyendo las líneas `import` de cada
`.lean`; no hay ninguna dependencia declarada que no exista como fichero.

### 2.1 Capas reales

```
CE  ──────────► Nucleo        (129 aristas)
Nucleo ───────► CE            (2)   ◄── invertida
Pruebas ──────► casi todo     (81)
Territorial ──► IRPF (24), FinanciacionCCAA (6), Patrimonio (3), IS/ISD/ITPAJD (1 cada una)
LGT ──────────► IVA (5), IRPF (3), IS (3), ISD (2), ITPAJD (2)   todas desde LGT.InteraccionImpuestos
FinanciacionCCAA ─► IVA (1), Nucleo (1)
IRPF ─────────► ISD (1)       desde IRPF.HerenciasYTransmisionesComplejas
OtrosTributos ─► LGT (1)      desde OtrosTributos.ReglamentoVerifactu
Internacional ─► IRNR (1)     Autonomos ─► IRPF (4), IVA (3)
AEAT ─────────► IRPF (3), Autonomos (2)      API ─► IRPF (1)
```

Módulos más importados de los que definen estos tipos: `IRPF.Tipos` lo importan 39 módulos,
`LGT.Tipos` 22, `IVA.Tipos` 16, `OtrosTributos.Tipos` 14, `IS.Tipos` 13, `FinanciacionCCAA.Tipos`
12. Eso es exactamente lo que hace rentable el refactor: cada `Tipos.lean` es una raíz de la que
cuelga una sexta parte del repositorio.

### 2.2 Dependencias invertidas

**a) `Nucleo` importa `CE`, que es dominio.**

- `LeyEspanola/Nucleo/Derechos.lean:1` → `import LeyEspanola.CE.Estructura`, y usa `Articulo:26`,
  `Precepto:35` y `p.articulo.enSeccion .i 2 1` en `:50`.
- `LeyEspanola/Nucleo/Fuentes.lean:2` → `import LeyEspanola.CE.Estructura`, y usa
  `a.enTitulo t` en `:123`.

`CE/Estructura.lean` es un fichero **generado** por `scripts/norma.py estructura` a partir de
`fuentes/es/BOE-A-1978-31229.md` y no importa nada: es una hoja. Pero conceptualmente es de la
Constitución, y el núcleo es lo que debería estar debajo de todo. Es la inversión más limpia de
arreglar: la tabla de «dónde está cada artículo» es un dato del ordenamiento, no del título, y puede
bajar a `Nucleo/` (o a un `Nucleo/Estructura.lean` generado por el mismo script) sin que ningún
título se entere. **No está en el alcance de las cuatro duplicaciones**, así que va en un lote
aparte y al final (§4).

**b) `LGT` importa los cinco impuestos que la LGT regula.** Las 15 aristas salen todas de un solo
módulo, `LGT/InteraccionImpuestos.lean` (→ `IRPF.Tipos`, `IRPF.CuotaYEscalas`, `IRPF.Gestion`,
`IVA.Tipos`, `IVA.HechoImponible`, `IVA.BaseSujetosYTipos`, `IVA.DeduccionesYProrrata`,
`IVA.GestionYObligaciones`, `IS.Tipos`, `IS.TiposCuotaYDeducciones`, `IS.GestionYRetenciones`,
`ISD.Tipos`, `ISD.SucesionesYDonaciones`, `ITPAJD.Tipos`, `ITPAJD.TransmisionesYActosJuridicos`).
Es un módulo de cruce que vive dentro de un área por razones históricas; no crea ciclo porque ningún
impuesto importa `LGT.InteraccionImpuestos`. No lo toco (§7).

**c) `OtrosTributos.ReglamentoVerifactu → LGT.Prescripcion`** y **`FinanciacionCCAA.IPSICeutaYMelilla
→ IVA.HechoImponible`**: dependencias cruzadas de área a área, sin ciclo, ninguna relacionada con los
cuatro tipos. Se quedan como están.

**d) `IRPF.HerenciasYTransmisionesComplejas → ISD.SucesionesYDonaciones`.** El IRPF (renta de las
personas físicas) importando el impuesto de sucesiones para valorar usufructos. Tampoco es de este
refactor, pero conviene saberlo antes de mover nada de `ISD`: ese fichero es a la vez fuente de
`ISD.ComunidadAutonoma`, de `ISD.Fecha` y destino de una arista del IRPF. Es el módulo con más
tensión del grafo y por eso el lote de `ISD` es el único que no puede partirse.

### 2.3 Lo que el grafo impone a `Comun/`

1. **`Comun` no puede importar nada de dominio.** Como mucho `Nucleo.Tiempo` (si el canonical `Fecha`
   reutiliza `Dia`) y aun así es prescindible: `Fecha` se define con tres `Nat`. Propongo que
   `Comun/` no importe nada, ni siquiera `Nucleo`, y así queda por debajo de todo, incluidas las
   aristas invertidas de §2.2.a.
2. **Ningún área gana una arista invertida** por usar `Comun`: `Comun` es hoja, así que
   `X → Comun` no puede cerrar ciclo con nada.
3. **`Pruebas` importa lo que importa el área que prueba.** Los lotes tienen que asignar
   `Pruebas/Adversariales<Área>.lean` al lote de su área, o se pisan (§4).
4. **`LeyEspanola.lean` es el único fichero compartido por todos los lotes** y solo en el lote 0.
5. **`landing/estado.json` cuenta módulos y aristas** (271 y 748) y `landing/index.html` dibuja el
   grafo. Añadir `Comun/` y una arista por área mueve los dos números: `scripts/landing.py --check`
   falla hasta regenerar. Es el efecto colateral más fácil de olvidar (§5.4).

---

## 3. Definición canónica propuesta

Tres módulos nuevos. `Comun/` **no importa nada**: es la hoja del grafo.

### 3.1 `LeyEspanola/Comun/Tipos.lean`

```lean
/-!
# Tipos comunes del sistema tributario

Vocabulario aritmético compartido por todas las normas de `LeyEspanola/`. Es la única
definición de estos tipos y de estas funciones en el repositorio; cada área conserva sus
sinónimos locales como `abbrev` para no reescribir los puntos de uso.

Convenio de unidades: importes en céntimos de euro (`1 € = 100`), porcentajes en puntos
básicos (`1 % = 100`, y 1 pb = 10 partes por cien mil) y porcentajes enteros (`Porcentaje`,
0..100). La división es entera truncada, que es la convención de todo el repositorio para
que `by decide` compute.

Simplificación: el redondeo al céntimo más próximo del art. 11 de la Ley 46/1998, de 17 de
diciembre, sobre introducción del euro, no se aplica por defecto; está disponible en
`divRedondeoMitadArriba` para los repartos en que el céntimo se nota.
Caso: un 15 % sobre 3,33 € da 49 céntimos con división truncada y 50 con redondeo simétrico.
Fuente: Ley 46/1998, art. 11 (regla de redondeo al céntimo más próximo).
-/

namespace LeyEspanola.Comun

abbrev Centimos := Nat
abbrev Saldo := Int
abbrev PuntosBasicos := Nat
abbrev Porcentaje := Nat

def euros (n : Nat) : Centimos := n * 100
def eurosC (e c : Nat) : Centimos := e * 100 + c
def eurosInt (n : Int) : Saldo := n * 100

def aplicarPB (base : Centimos) (pb : PuntosBasicos) : Centimos := base * pb / 10000
def aplicarPorcentaje (base : Centimos) (pct : Porcentaje) : Centimos := base * pct / 100

def partePositiva (s : Saldo) : Centimos := s.toNat
def parteNegativa (s : Saldo) : Centimos := (-s).toNat
def minCentimos (a b : Centimos) : Centimos := if a ≤ b then a else b
def maxCentimos (a b : Centimos) : Centimos := if a ≤ b then b else a
def restarTruncado (a b : Centimos) : Centimos := a - b
def sumaCentimos (xs : List Centimos) : Centimos := xs.foldl (· + ·) 0
def sumaSaldos (xs : List Saldo) : Saldo := xs.foldl (· + ·) 0
def divRedondeoMitadArriba (a b : Nat) : Nat := (2 * a + b) / (2 * b)

-- Sinónimos históricos: cada área usaba uno de los dos nombres.
abbrev aplicarPuntosBasicos := aplicarPB
abbrev restarSinNegativo := restarTruncado
abbrev saldoEuros := eurosInt
```

Más los teoremas que hoy están repetidos y que conviene subir con las funciones, porque son los que
usan los `simp` de todas las áreas: `minCentimos_le_izq`, `minCentimos_le_der`, `maxCentimos_ge_izq`,
`maxCentimos_ge_der`, `aplicarPB_cero`, `aplicarPB_base_cero`, `aplicarPB_cien`,
`aplicarPB_le_self`, `aplicarPuntosBasicos_le_importe`, `aplicarPorcentaje_le_self`,
`aplicarPorcentaje_monoBase`, `partePositiva_negativa_excluyentes`. Los nombres de teoremas
**no** se cambian: `minCentimos_le_izquierda` (LGT, IVA) y `minCentimos_le_izq` (el resto) son el
mismo enunciado con dos nombres, y unificarlos obliga a tocar sitios de uso; se dejan los dos como
`theorem` en `Comun`, uno derivado del otro con `:= minCentimos_le_izq a b`.

**Lo que se queda fuera de `Comun`, a propósito:**

| Declaración | Dónde se queda | Por qué |
|---|---|---|
| `aplicarPorcentaje` del Reglamento de IIEE | `ImpuestosEspeciales/ReglamentoIIEE.lean:236`, **renombrada** a `aplicarPartesPorCienMil` | divide por 100000 sobre `PartesPorCienMil`; es otra función con el mismo nombre (§5.3) |
| `PartesPorCienMil`, `Diezmilesimas` | en su área | unidades que solo usa un reglamento o un impuesto |
| `aplicarTipo` (`IS:61`), `aplicarPuntosBasicosSaldo` (`IS:65`) | `IS/Tipos.lean` | específicas del IS |
| `aplicarCoeficiente` (`ISD:44`) | `ISD/Tipos.lean` | art. 22 LISD |
| `porcentajeRedondeadoArriba` | `IVA/Tipos.lean:52` | art. 104.2 LIVA, redondeo a la unidad superior |
| `CentimosPorTonelada` y compañía | `OtrosTributos/ImpuestosMedioambientales.lean:322-328` | la magnitud va en el nombre |

**Por qué `abbrev` y no `structure`.** Un `structure Centimos` daría seguridad de tipos, pero
rompe 10.757 puntos de uso y los 33.111 `example … := by decide` del repositorio, que pasan literales
`Nat`. No es lo que pide el refactor aprobado («hoy definidos muchas veces», que es un problema de
localización, no de seguridad de tipos) y no cabe en un solo lote. La capa `Comun` deja la puerta
abierta: el día que se quiera el `structure`, se cambia en un sitio y los `abbrev` de área siguen
valiendo. Lo anoto en §7 como trabajo futuro, no como parte de este.

### 3.2 `LeyEspanola/Comun/Fecha.lean`

```lean
namespace LeyEspanola.Comun

/-- Fecha del calendario: año, mes (1..12) y día (1..31). -/
structure Fecha where
  anio : Nat
  mes : Nat
  dia : Nat
  deriving DecidableEq, Repr

/-- Fecha del calendario sin año: un día que se repite cada año (un plazo legal «antes del 1 de
julio», el devengo del 31 de diciembre). Se distingue de `Fecha` porque no tiene año que comparar. -/
structure FechaDelAnio where
  mes : Nat
  dia : Nat
  deriving DecidableEq, Repr
```

Y una sola batería de operadores, todos sobre el orden año → mes → día:

| Nombre canónico | Tipo | Cuerpo |
|---|---|---|
| `Fecha.le` | `Bool` | comparación lexicográfica `a ≤ b` |
| `Fecha.lt` | `Bool` | comparación lexicográfica `a < b` |
| `Fecha.igual` | `Bool` | `a.anio == b.anio && a.mes == b.mes && a.dia == b.dia` |
| `Fecha.enRango` | `Bool` | `inicio.le f && f.le fin` |
| `Fecha.min`, `Fecha.max` | `Fecha` | `if le … then … else …` |
| `Fecha.masAnios` | `Fecha` | `{ f with anio := f.anio + n }` |
| `Fecha.clave` | `Nat` | `anio * 10000 + mes * 100 + dia` |
| `Fecha.valida` | `Prop` | `1 ≤ mes ∧ mes ≤ 12 ∧ 1 ≤ dia ∧ dia ≤ 31` (+ `instance Decidable`) |
| `FechaDelAnio.le` | `Bool` | `mes * 100 + dia < …` |

**Por qué dos estructuras y no una.** Tres módulos modelan hoy una fecha sin año
(`HaciendasLocales/TributosLocales.lean:356`, `Patrimonio/GrandesFortunas.lean:758`,
`Presupuestaria/EstabilidadPresupuestaria.lean:255`) y no por descuido: el art. 72.6 TRLRHL manda
aprobar los tipos del IBI «antes del 1 de julio del año anterior», el art. 3.Diez ITSGF fija el
devengo «el 31 de diciembre de cada año» y la DA 5.ª LOEPSF habla de plazos dentro del año. Meterles
un año obliga a inventarse cuál, que es exactamente lo que `AGENTS.md` prohíbe. `FechaDelAnio` es
la formalización honesta de esas tres, y `Fecha` la de las otras nueve. Ninguna de las dos pierde
información respecto de lo que hoy hay.

**Los sinónimos.** Los siete repertorios actuales no se borran: se reescriben como una línea sobre
el canonical, en el espacio de nombres del área, para no tocar los puntos de uso. Mapa completo:

| Nombre actual | Fichero:línea | Se convierte en |
|---|---|---|
| `Fecha.le`, `Fecha.lt` | LGT:69,74; IRPF:162,167; IVA:75,79; IRNR:380 | se **borran**; el canonical ya se llama así |
| `Fecha.esAnteriorOIgual`, `Fecha.esAnterior` | IS/Tipos:84,89 | `abbrev … := Fecha.le` / `Fecha.lt` |
| `Fecha.enRango` | IS/Tipos:94 | se borra; sube a `Comun` |
| `Fecha.AnteriorOIgualQue`, `Fecha.AnteriorQue` | Subvenciones:4111,4117 | `abbrev … := Fecha.le` / `Fecha.lt` |
| `Fecha.anteriorA` | OtrosTributos:354 | `abbrev … := Fecha.lt` |
| `Fecha.antesDe` (`Bool`) | HaciendasLocales:364 | `abbrev … := FechaDelAnio.le` |
| `Fecha.antesDe` (`Prop`) | Presupuestaria:263 | `def … : Prop := FechaDelAnio.le a b = true` + `instance` |
| `Fecha.AntesOIgual`, `Fecha.AntesDe` | IVA/ReglamentoIVA:353,361 | `def … : Prop := Fecha.le a b = true` + `instance` |
| `Fecha.igual` | IVA/RecargoEquivalenciaYCaja:1545 | se borra; sube a `Comun` |
| `Fecha.Clave`, `Fecha.AnteriorOIgual` | ISD:2687,2690 | `def Fecha.clave := …`, `def … : Prop := a.clave ≤ b.clave` + `instance` |
| `Fecha.dentroDeAnios` | ISD:2697 | se queda, tipada sobre el canonical |
| `Fecha.Valida`, `Fecha.AntesOIgual` | CE/Disposiciones:632,643 | `def … := Fecha.valida` / `Fecha.le` |
| `Fecha.min`, `Fecha.max`, `Fecha.masAnios` | LGT:168 / 196,199 | se borran; suben a `Comun` |
| `Fecha.VencimientoDelPeriodoMovil` | Subvenciones:4153 | se queda, tipada sobre el canonical |

Cuidado con dos cosas al hacer este mapa:

1. **`Fecha.antesDe` existe con dos tipos distintos.** `HaciendasLocales` lo tiene como `Bool` y lo
   usa con `= true`; `Presupuestaria` lo tiene como `Prop` y lo usa en posición de proposición. No
   se pueden unificar en un solo nombre: cada área conserva el suyo con la forma que ya consume.
2. **`Fecha.Clave` (mayúscula) vs `Fecha.clave`.** Renombrarlo obliga a tocar `ISD`, y el teorema
   `Fecha.AnteriorOIgual` se apoya en él. Si el canonical lo llama `clave`, el `abbrev` local
   `Fecha.Clave` mantiene los puntos de uso; recomiendo dejar los dos nombres en `Comun`
   (`def Fecha.clave` y `abbrev Fecha.Clave := Fecha.clave`) y no tocar `ISD` más de lo necesario.

### 3.3 `LeyEspanola/Comun/Territorio.lean`

```lean
namespace LeyEspanola.Comun

/-- Comunidades Autónomas y territorios forales. El orden es el del despliegue de la
Ley 22/2009 y el de sus estatutos; `paisVasco` y `navarra` van al final porque no están
en el régimen común de la Ley 22/2009 sino en el Concierto y el Convenio. -/
inductive ComunidadAutonoma where
  | andalucia | aragon | asturias | illesBalears | canarias | cantabria
  | castillaLaMancha | castillaYLeon | cataluna | extremadura | galicia | madrid
  | murcia | laRioja | comunitatValenciana | paisVasco | navarra
  deriving DecidableEq, Repr

/-- `true` si la Comunidad pertenece al régimen común de la Ley 22/2009. -/
def ComunidadAutonoma.esRegimenComun : ComunidadAutonoma → Bool
  | .paisVasco => false
  | .navarra => false
  | _ => true
```

Se adopta la lista y el **orden** de `FinanciacionCCAA/Tipos.lean:32`: es la que ya usan los módulos
de `FinanciacionCCAA/` (142 apariciones del tipo en el área) y la que tiene el nombre oficial del
constructor valenciano (`comunitatValenciana`). `ISD` pierde su `inductive` y se queda con
`abbrev ComunidadAutonoma := LeyEspanola.Comun.ComunidadAutonoma` más el renombre de su único
`.valenciana` (`SucesionesYDonaciones.lean:2951-2953`). Con eso desaparece la divergencia de orden
del §1.4.

Ninguno de los cuatro ficheros gana una arista que pueda cerrar ciclo: `Comun` es hoja.

**Lo que no entra:** `Territorial/ISDyIPAutonomico.lean:140` `inductive Comunidad` (5
constructores) se queda como está; es un enum de los regímenes que ese módulo instancia, no una
enumeración del territorio (§7).

### 3.4 `LeyEspanola/Comun.lean`

```lean
import LeyEspanola.Comun.Tipos
import LeyEspanola.Comun.Fecha
import LeyEspanola.Comun.Territorio
```

Y una línea en `LeyEspanola.lean` para que `lake build LeyEspanola` lo compile:

```lean
import LeyEspanola.Comun
```

---

## 4. Orden de migración por lotes que no se pisan

La unidad de lote **no es el tipo, es el área**, y esta es la decisión de diseño más importante del
plan. Motivo: `LeyEspanola/IRPF/Tipos.lean` contiene a la vez `Centimos`, `PuntosBasicos` y `Fecha`.
Si los lotes fueran «todos los `Centimos`» y «todas las `Fecha`», los dos tocarían el mismo fichero y
no se podrían repartir. Agrupando por área, **cada lote toca un conjunto de ficheros disjunto de los
demás** y se puede paralelizar sin candados.

Las tres claves que hacen que un lote toque tan pocos ficheros:

- los `abbrev` locales conservan todos los nombres (`Centimos`, `aplicarPB`, `aplicarPuntosBasicos`,
  `Fecha.le`…) y por tanto **no se toca ni un punto de uso** de los 10.757 + 1.661 + 1.164 + 263;
- el canonical define todas las operaciones de una vez, así que cada área solo borra y aliasea;
- `Comun` es hoja, así que ninguna área gana una dependencia nueva hacia arriba.

### Lote 0 — cimiento (bloquea todo, no se paraleliza)

| Acción | Ficheros |
|---|---|
| crear | `LeyEspanola/Comun.lean`, `LeyEspanola/Comun/Tipos.lean`, `LeyEspanola/Comun/Fecha.lean`, `LeyEspanola/Comun/Territorio.lean` |
| editar (+1 línea) | `LeyEspanola.lean` |

`Comun/` no importa nada y nadie lo importa todavía: el riesgo de este lote es cero. Verificación en
§6.1. **No se toca ningún otro fichero del repositorio.**

### Lotes 1 a 16 — una área cada uno, en paralelo, sin solaparse

Cada fila es un lote independiente. La columna «toca» es el conjunto exacto de ficheros que ese lote
puede editar; ningún fichero aparece en dos filas.

| Lote | Toca | Qué hace |
|---|---|---|
| **1 · LGT** | `LGT/Tipos.lean`, `LGT/ObligacionesYRecargos.lean`, `LGT/SancionesPrincipiosYCuantificacion.lean` | borra `Centimos:27`, `PuntosBasicos:33`, `Saldo:30`, `euros`, `eurosInt`, `aplicarPB`, `aplicarPorcentaje`, `minCentimos`, `maxCentimos`, `restarSinNegativo` y `structure Fecha:62` + `le/lt`; `abbrev` locales; `Fecha.min` (ObligacionesYRecargos), `Fecha.max` y `Fecha.masAnios` (Sanciones) pasan a `Comun` |
| **2 · Subvenciones** | `Subvenciones/Tipos.lean`, `Subvenciones/LeyGeneralSubvenciones.lean` | `Centimos`, `PuntosBasicos`, ayudantes; `structure Fecha:4097` (con sus defaults `1/1/2024`) → canonical + `abbrev`; `fecha`, `AnteriorOIgualQue`, `AnteriorQue`, `VencimientoDelPeriodoMovil` |
| **3 · HaciendasLocales** | `HaciendasLocales/Tipos.lean`, `HaciendasLocales/TributosLocales.lean` | `Centimos`, `PuntosBasicos`, ayudantes; `structure Fecha:356` (`mes`,`dia`) → `FechaDelAnio`; `antesDe`, `fechaLimiteTiposIBI` |
| **4 · IRNR** | `IRNR/Tipos.lean`, `IRNR/NoResidentes.lean` | `Centimos`, `PuntosBasicos`, ayudantes; `structure Fecha:370` + `le:380`; `partePositiva:1865` |
| **5 · ImpuestosEspeciales** | `ImpuestosEspeciales/Tipos.lean`, `ImpuestosEspeciales/ReglamentoIIEE.lean` | `Centimos`, `PuntosBasicos`, ayudantes; **renombre** `aplicarPorcentaje` → `aplicarPartesPorCienMil` en `ReglamentoIIEE:236` y sus 19 apariciones en el fichero (regla de §5.3) |
| **6 · ITPAJD** | `ITPAJD/Tipos.lean` | `Centimos`, `PuntosBasicos`, ayudantes. Un solo fichero |
| **7 · IRPF** | `IRPF/Tipos.lean`, `IRPF/CuotaYEscalas.lean`, `Pruebas/AdversarialesIRPF.lean` | `Centimos`, `PuntosBasicos`, `Saldo`, `euros*`, `aplicarPB`, `aplicarPorcentaje`, `divRedondeoMitadArriba`, `partePositiva` (`IS:38`) y `parteNegativa` (`IS:41`), `minCentimos`, `restarSinNegativo`, `structure Fecha:155`; `abbrev ComunidadAutonoma := Nat` de `CuotaYEscalas:967` → canonical |
| **8 · IVA** | `IVA/Tipos.lean`, `IVA/ReglamentoIVA.lean`, `IVA/RecargoEquivalenciaYCaja.lean`, `Pruebas/AdversarialesRIVA.lean` | `Centimos`, `PuntosBasicos`, `Saldo`, ayudantes, `structure Fecha:69` + `le/lt`; `AntesOIgual`/`AntesDe` (Reglamento), `Fecha.igual` (Recargo) |
| **9 · IS** | `IS/Tipos.lean` | `Centimos`, `PuntosBasicos`, `Saldo`, `Porcentaje`, `euros*`, `partePositiva` (`:38`) y `parteNegativa` (`:41`), `aplicarPuntosBasicos`, `aplicarPorcentaje`, `aplicarTipo` (`:61`), `aplicarPuntosBasicosSaldo` (`:65`), `min/max`, `restarTruncado`, `sumaCentimos`, `sumaSaldos`, `structure Fecha:77` + 3 operadores |
| **10 · ISD** | `ISD/Tipos.lean`, `ISD/SucesionesYDonaciones.lean` | `Centimos`, `PuntosBasicos`, `Diezmilesimas`, ayudantes; `structure Fecha:2679` + `Clave`/`AnteriorOIgual`/`dentroDeAnios`; **`inductive ComunidadAutonoma:2929` → canonical** + renombre `.valenciana` (`:2951-2953`) |
| **11 · Patrimonio** | `Patrimonio/Tipos.lean`, `Patrimonio/GrandesFortunas.lean` | `Centimos`, `PuntosBasicos`, `Saldo`, `Porcentaje`, ayudantes; `structure Fecha:758` (`dia`,`mes`) → `FechaDelAnio`; `fechaDeDevengo`, `esFechaDeDevengo`, `esFechaDeDevengo_iff` |
| **12 · Presupuestaria** | `Presupuestaria/Tipos.lean`, `Presupuestaria/EstabilidadPresupuestaria.lean` | `Centimos`, `PuntosBasicos`, `Porcentaje`, `Saldo`, `euros`, `aplicarPorcentaje`, `aplicarPuntosBasicos`; `structure Fecha:255` (`mes`,`dia`) → `FechaDelAnio`; `antesDe` (`Prop`), `enElPrimerSemestre` |
| **13 · OtrosTributos** | `OtrosTributos/Tipos.lean`, `OtrosTributos/DepositosYMargenBanca.lean` | `Centimos`, `PuntosBasicos`, `euros`, `aplicarPuntosBasicos`; `structure Fecha:344` + `anteriorA:354` |
| **14 · FinanciacionCCAA** | `FinanciacionCCAA/Tipos.lean`, `Pruebas/AdversarialesCCAA.lean` | `Centimos`, `Porcentaje`, `PuntosBasicos`, `euros`, `aplicarPorcentaje`, `aplicarPuntosBasicos`; **`inductive ComunidadAutonoma:32` → canonical** con `esRegimenComun` |
| **15 · Territorial** | `Territorial/ITPAJDAutonomico.lean` | `abbrev ComunidadAutonoma := LeyEspanola.Comun.ComunidadAutonoma` (una línea) y comprobar que sus 13 usos resuelven |
| **16 · CE** | `CE/Disposiciones.lean` | `structure Fecha:624` (`deriving Repr` → gana `DecidableEq`), `Valida`, `AntesOIgual`, `fechaLimiteDelMandato`, `DentroDelMandato` |

Los lotes 7, 10, 14 y 15 son los cuatro que tocan `ComunidadAutonoma`. Se pueden hacer en cualquier
orden entre ellos porque el canonical ya existe desde el lote 0 y ninguno edita el fichero de otro.

### Lote 17 — art. 38.1 LIRPF, versión canónica `GananciasPatrimoniales`

**Serializado con el lote 7** (los dos tocan `IRPF/`), no con los demás.

| Fichero | Cambio |
|---|---|
| `IRPF/GananciasPatrimoniales.lean` | **se queda como canónico.** No se mueve de fichero ni cambia de nombre `ReinversionVivienda` (`:1872`) ni `ReinversionVivienda.gananciaExcluida` (`:1906`). Se le añaden los campos que hoy solo están en las otras dos versiones y que el texto pide: `precioDeLaNuevaVivienda`, `entregas : List Entrega`, `ventaAPlazos`, `cadaPlazoSeDestinaEnSuEjercicio`, `laReinversionEsEnOtroEjercicio`, `haceConstarLaIntencionDeReinvertir` |
| `IRPF/HerenciasYTransmisionesComplejas.lean:932-1265` | se borra `structure ReinversionEnViviendaHabitual:941` y su `gananciaExcluida:994`; las funciones que **solo** están aquí y sí tienen valor propio (`entregaEnPlazo`, `importeAportado`, `importeReinvertido`, `importeTotalObtenido`, `gananciaSujeta`) se reescriben sobre el canónico, y `importeTotalObtenidoVivienda` deja de tener versión local (ya viene de `GananciasPatrimoniales`) |
| `IRPF/ReglamentoIRPF.lean:1348-1520` | se borra `structure ReinversionEnViviendaHabitual` y su `gananciaExcluidaProporcional:1381`; `condicionesCumplidas` y `gananciaSujetaPorIncumplimiento` pasan a tomarlo del canónico |
| `Pruebas/AdversarialesRIRPF.lean:747-765` | se retipan los tres `theorem` sobre el nombre canónico |

**La discrepancia del total nulo se resuelve en este lote, y hay que decidirla antes de escribir.**
Las dos `gananciaExcluidaProporcional` no coinciden cuando `importeTotalObtenido = 0` (§1.6). Al
quedarse la de `GananciasPatrimoniales` como canónica, el criterio del repositorio pasa a ser el que
su docstring ya razona (con total percibido nulo, reinvertir cualquier cosa — incluido cero — excluye
la ganancia íntegra). Es coherente con el texto del art. 38.1, que solo prorratea «cuando el importe
reinvertido sea inferior al total de lo percibido»: con total cero, ningún importe es inferior.
`ReglamentoIRPF` tiene que perder su `if importeTotal = 0 then 0`, y el `example` que se apoye en él
—si lo hay— se ajusta. Verificar con un caso escrito a mano antes de borrar nada.

### Lote 18 — dependencias invertidas (`Nucleo → CE`)

**Último, y solo si los lotes 1 a 17 están fusionados y el repositorio está quieto.** Independiente
de los cuatro tipos.

| Fichero | Cambio |
|---|---|
| `Nucleo/Estructura.lean` (nuevo) o `Nucleo/TablaArticulos.lean` | se trae de `CE/Estructura.lean` la tabla artículo → título/capítulo/sección, regenerable desde `fuentes/es/BOE-A-1978-31229.md` |
| `scripts/norma.py:795` | el destino de `estructura` deja de ser `LeyEspanola/CE/Estructura.lean` |
| `Nucleo/Derechos.lean:1`, `Nucleo/Fuentes.lean:2` | cambian el import |
| `CE/Estructura.lean` | queda como `import LeyEspanola.Nucleo.Estructura` y `open`, para no tocar los 23 módulos que lo importan |

Este lote **no puede ir en paralelo con ninguno** porque `CE/Estructura.lean` lo importan 23 módulos
y `scripts/norma.py` lo genera.

### Dependencias entre lotes, en una línea

```
Lote 0 ──► {1..16} en paralelo (cada uno toca ficheros suyos)
               ├─► 7 y 17 en serie (los dos en IRPF/)
               └─► 10, 14 y 15 se reparten ComunidadAutonoma sin solaparse
           17 ──► regenerar auditoria/IRPF.md
         {1..16} ──► regenerar landing/estado.json + index.html
Lote 18 ──► solo al final, sin compañía
```

Regla para repartir: **dos agentes nunca editan el mismo fichero**, y los únicos ficheros
compartidos son `LeyEspanola.lean` (lote 0), `auditoria/IRPF.md` y `auditoria/CE.md` (regeneración,
§5.4) y `landing/*` (§5.4). Los cuatro se tocan en un solo sitio y en un momento fijado.

---

## 5. Riesgos

### 5.1 Instancias `Decidable`

Todas las estructuras salvo `CE/Disposiciones.Fecha` derivan `DecidableEq`, y hay instancias sueltas
sobre los operadores `Prop`:

| Instancia | Fichero:línea |
|---|---|
| `instance (a b : Fecha) : Decidable (a.antesDe b)` | `Presupuestaria/EstabilidadPresupuestaria.lean:265` |
| `instance (a b : Fecha) : Decidable (Fecha.AnteriorOIgual a b)` | `ISD/SucesionesYDonaciones.lean:2693` |
| `instance (f : Fecha) : Decidable f.Valida` | `CE/Disposiciones.lean:635` |
| `instance (a b : Fecha) : Decidable (Fecha.AntesOIgual a b)` | `IVA/ReglamentoIVA.lean:355` |
| `instance (a b : Fecha) : Decidable (Fecha.AntesDe a b)` | `IVA/ReglamentoIVA.lean:363` |
| `instance (r : ReinversionVivienda) : Decidable r.cumpleElPlazo` | `GananciasPatrimoniales.lean:1901` |
| `instance (r : ReinversionEnViviendaHabitual) : Decidable r.cumpleElPlazo` | `Herencias…:983` y `ReglamentoIRPF:1390` |

Riesgo concreto: si el canonical define `Fecha.le` y un área **conserva además** su propio
`Fecha.antesDe : Prop` con `instance`, no hay diamante (son proposiciones distintas, definidas en
espacios de nombres distintos), pero si se unifican dos nombres que hoy son `Prop` con cuerpos
ligeramente distintos sí lo hay. Regla: **una sola definición de cada nombre en todo el
repositorio**, y los sinónimos de área siempre como `abbrev`/`def` que llama al canonical, nunca
redefiniendo el cuerpo. La única excepción deliberada son los dos `Fecha.antesDe` (uno `Bool`, otro
`Prop`), que se quedan en su área con la forma que el consumidor ya usa.

Segundo riesgo: `CE/Disposiciones.Fecha` gana `DecidableEq` al unificarse. Puede cambiar a qué
instancia resuelve un `decide` sobre igualdad de fechas en `CE/Disposiciones.lean:645-655`. No debería
romper nada (hoy no hay igualdad disponible, así que nadie la usa), pero es un fichero con `example`s
que hay que mirar con el compilador delante.

Tercer riesgo, el más probable: **`decide` deja de cerrar por rendimiento**. Hoy cada `Fecha` local
tiene sus operadores con cuerpos ajustados a lo que el módulo necesita; el canonical tiene que ser
igual de simple (comparaciones sobre `Nat`, sin listas ni recursión) para que los 33.111 `example`
sigan cerrando. Los cuerpos de §3.2 son los mismos que ya se usan, así que el riesgo es bajo, pero
un `decide` que se cuelga en un lote grande es difícil de localizar: por eso el lote es el área.

### 5.2 Coerciones y transparencia de `abbrev`

`abbrev Centimos := Nat` es **reducible**: `LeyEspanola.IRPF.Centimos` y `LeyEspanola.IVA.Centimos`
son el mismo tipo para el elaborador. Consecuencias:

1. **La migración no rompe nada por tipo.** Un valor que hoy es `IRPF.Centimos` sigue siendo `Nat` y
   sigue siendo aceptado donde se espere `Comun.Centimos`. No hace falta ninguna coerción.
2. **Lo mismo vale al revés: el refactor no gana seguridad de tipos**, solo una definición. Es el
   precio de no romper 10.757 puntos de uso, y hay que decirlo en el mensaje del commit para que
   nadie crea que ahora los importes son más seguros.
3. **`abbrev Fecha := LeyEspanola.Comun.Fecha` en un área sí es un cambio de comportamiento para la
   notación de punto.** `a.le` se resuelve por el tipo elaborado de `a`, que es
   `LeyEspanola.Comun.Fecha`, así que encuentra `Comun.Fecha.le` y **no** el `LeyEspanola.IS.Fecha.le`
   que hubiera. Es lo que queremos, pero implica que si un área conserva un método local con el mismo
   nombre que el canonical y cuerpo distinto, **el local queda muerto en silencio**: compila y no se
   usa. Hay que comprobarlo uno a uno en el lote, no confiar en que el compilador avise (no avisa).
4. Si `abbrev Fecha := …` diera problemas de resolución, la alternativa es
   `export LeyEspanola.Comun (Fecha)` en el espacio de nombres del área. Las dos son una línea; la
   segunda es más explícita. Decidir en el lote 1 (LGT, que es el área con más operadores) y aplicar
   la misma receta en los demás.
5. **`abbrev aplicarPuntosBasicos := aplicarPB`** funciona en las dos direcciones (cualquiera de los
   dos nombres resuelve al mismo término), así que los 11 + 3 módulos siguen compilando sin tocar una
   línea de los puntos de uso.

### 5.3 Nombres

**a) `aplicarPorcentaje` significa dos cosas.** Divide por 100 en 7 módulos y por 100000 en
`ImpuestosEspeciales/ReglamentoIIEE.lean:236`. Si el canonical define `aplicarPorcentaje` (÷100) y
`ImpuestosEspeciales` hace `open LeyEspanola.Comun`, la llamada `aplicarPorcentaje x p` dentro de ese
espacio de nombres puede volverse ambigua o —peor— resolver a la del canonical y multiplicar el
resultado por mil **sin error de compilación**, porque las dos aceptan `Nat`. Es el riesgo más grave
de todo el plan. Mitigación obligatoria, en el mismo lote: renombrar la del Reglamento a
`aplicarPartesPorCienMil` (el docstring ya dice «partes por cien mil» y hay un
`dePuntosBasicos` (`:241`) al lado que lo confirma) y actualizar sus usos. Después, la prueba de que se hizo
bien es que el `theorem aplicarPorcentaje_de_puntos_basicos` siga cerrando.

**b) `comunitatValenciana` vs `valenciana`.** Se adopta `comunitatValenciana`. Un solo punto de uso
de `valenciana` como constructor (`ISD/SucesionesYDonaciones.lean:2951-2953`). Pero cuidado: la
palabra aparece en decenas de docstrings de `Territorial/` como adjetivo («la escala valenciana»), y
un `sed` global la rompería. Solo se toca la lista de constructores.

**c) `minCentimos_le_izq` vs `minCentimos_le_izquierda`, `minCentimos_le_der` vs
`minCentimos_le_derecha`.** Dos nombres para el mismo teorema, en módulos distintos (`LGT` e `IVA`
usan la forma larga). Si el canonical se queda con una sola, hay que decidir si se añade el alias o se
tocan los puntos de uso. Recomiendo el alias en `Comun` (dos líneas) y no tocar nada.

**d) `Fecha.Clave` vs `Fecha.clave`, `Fecha.Valida` vs `Fecha.valida`.** La regla 5 de `AGENTS.md`
pide `lowerCamelCase` para funciones y `UpperCamelCase` para proposiciones; `Clave` y `Valida` son
funciones y deberían ir en minúscula, pero renombrarlas toca `ISD` y `CE`. Recomiendo el canonical en
minúscula (`Fecha.clave`, `Fecha.valida`) y los `abbrev` en mayúscula en el área, dejando el
renombre para cuando se toque ese fichero por otro motivo. Consta como deuda, no como rotura.

**e) `restarTruncado` vs `restarSinNegativo`.** El docstring de `ISD/Tipos.lean:30` dice «Resta
truncada a cero (`max (a - b) 0`)» y el cuerpo es `a - b` sobre `Nat`, que ya es truncada. El nombre
`restarSinNegativo` describe mejor lo que pasa; el cuerpo es el mismo. Se queda `restarTruncado` como
canónico (más usado) y `restarSinNegativo` como alias, pero el docstring del canonical debe decir la
verdad: es `Nat.sub`, sin `max` ninguno.

**f) Colisión de `LeyEspanola.Comun` con algo existente.** Comprobado: no hay ningún módulo ni
espacio de nombres `LeyEspanola.Comun` ni `Comun` en el repositorio, y `LeyEspanola/Comun/` no
existe. Sin colisión.

### 5.4 Artefactos generados y comprobaciones acopladas

Esto es lo que hace fallar `scripts/comprobar.sh` después de un refactor que compila:

| Artefacto | Quién lo genera | Cuándo se queda viejo |
|---|---|---|
| `auditoria/IRPF.md` | `python3 scripts/auditoria.py --ley IRPF` | al mover el docstring de `IRPF/Tipos.lean`, que hoy alimenta 4 notas y aparece citado en una decena de «Fuente:» del informe |
| `auditoria/CE.md` | `python3 scripts/auditoria.py --ley CE` | al mover el de `CE/Disposiciones.lean` |
| `landing/estado.json` y `landing/index.html` | `python3 scripts/landing.py` | **siempre**: `totales.modulos_lean` pasa de 271 a 275 y `aristas_imports` de 748 a 762 (una arista nueva por área que importe `Comun`, más las cuatro de `LeyEspanola.lean`). También cambian `teoremas`, `casos` y `defs` por fichero |
| `LeyEspanola/CE/Estructura.lean` | `python3 scripts/norma.py estructura` | solo en el lote 18 |

`comprobar.sh` comprueba los cuatro (`landing.py --check`, `auditoria.py --check`, y `norma.py
desfase`). Ninguno es opcional.

Además, `scripts/auditoria.py --check` vuelve a ejecutar `norma.py cobertura` y `norma.py desfase`:
si al mover un docstring se pierde una cita `[LIRPF 38.1]` o `[CE DT8.1]`, **el apartado pasa a
«no citado»** y la cobertura falla. La cita tiene que viajar con la declaración, y en el canonical
`Comun/Tipos.lean` no puede haber citas de ninguna ley concreta (no es de ninguna). Por eso el
docstring con citas se queda en el área y en `Comun` solo va el texto genérico: si una cita se queda
huérfana, es un fallo de cobertura, no un detalle de estilo.

### 5.5 Semánticos (los que no los caza el compilador)

1. **Fecha sin año.** Unificar las tres `Fecha` de dos campos con el canonical de tres campos cambiaría
   el significado: es la tentación obvia y hay que resistirla. `FechaDelAnio` en §3.2.
2. **`importeTotalObtenido = 0`.** §1.6 y lote 17. Las dos `gananciaExcluidaProporcional` discrepan
   y no hay texto que zanje el caso; elegir una y documentarlo.
3. **`ComunidadAutonoma` y las ciudades con Estatuto.** El docstring de `IRPF/CuotaYEscalas.lean:965`
   afirma más de lo que dice el art. 72.1 LIRPF (§1.4). Al unificar el tipo, ese docstring se toca de
   todos modos: o se corrige para ceñirlo al artículo, o se justifica con fuente. No se puede quedar
   como está pasando por canónico.
4. **`ImpuestosEspeciales` y la precisión.** El docstring de `ImpuestosEspeciales/Tipos.lean:17`
   avisa de que `5,11269632 %` «se expresa en unidades apropiadas o pb»: el Reglamento baja a la
   milésima de punto porcentual y por eso tiene `PartesPorCienMil`. Al unificar `PuntosBasicos` no se
   pierde nada (la escala es la misma, `dePuntosBasicos` lo demuestra), pero el docstring del
   canonical tiene que recoger que 1 pb = 10 partes por cien mil, o el siguiente que lea
   `ReglamentoIIEE` va a creer que hay dos escalas.
5. **`Fecha.enRango` y las fechas inválidas.** Hoy ninguna `Fecha` valida mes/día al construirla
   —salvo `CE/Disposiciones.Fecha.Valida`, que es un predicado aparte— y el canonical tampoco debe
   hacerlo: `⟨2024, 13, 45⟩` tiene que seguir siendo construible para que los `example` de las
   fronteras sigan escribiéndose. Si se metiera la validación en el constructor, se rompen los casos
   límite que son justo lo que prueba la formalización.

---

## 6. Cómo se verifica cada lote

### 6.1 Lote 0

```bash
lake build LeyEspanola.Comun            # los cuatro módulos nuevos, solos
lake build LeyEspanola                 # el árbol entero sigue igual que antes
grep -rnE '\bsorry\b|\badmit\b|^\s*(private\s+)?axiom\b|native_decide|implemented_by|\bunsafe\b' LeyEspanola/Comun || echo limpio
```

Y un fichero de humo (fuera del repo, en el scratchpad) que ejercite los nombres que van a usar los
lotes 1 a 16, para descubrir en el lote 0 lo que si no se descubre dieciséis veces:

```lean
import LeyEspanola.Comun
open LeyEspanola.Comun
example : aplicarPB (euros 12450) 950 = 118275 := by decide
example : aplicarPuntosBasicos (euros 12450) 950 = 118275 := by decide
example : restarSinNegativo 100 300 = 0 := by decide
example : Fecha.le ⟨2012, 12, 31⟩ ⟨2013, 1, 1⟩ = true := by decide
example : Fecha.min ⟨2013,1,1⟩ ⟨2012,12,31⟩ = ⟨2012,12,31⟩ := by decide
example : FechaDelAnio.le ⟨6,30⟩ ⟨7,1⟩ = true := by decide
example : (⟨1981, 6, 15⟩ : Fecha).valida := by decide
example : ComunidadAutonoma.paisVasco.esRegimenComun = false := by decide
```

### 6.2 Cada lote de área (1 a 16)

Cinco comprobaciones, en este orden, de la más barata a la más cara:

```bash
# 1. el módulo del área compila solo (incremental dentro del worktree)
lake build LeyEspanola.<Área>

# 2. ninguna definición duplicada: cada tipo debe quedar con UNA sola definición
grep -rnE "^abbrev (Centimos|PuntosBasicos) := Nat$" LeyEspanola/
#    esperado: exactamente 2 líneas, ambas en LeyEspanola/Comun/Tipos.lean
grep -rn "^structure Fecha where" LeyEspanola/
#    esperado: 1 sola línea, en LeyEspanola/Comun/Fecha.lean
grep -rn "^inductive ComunidadAutonoma where" LeyEspanola/
#    esperado: 1 sola línea, en LeyEspanola/Comun/Territorio.lean

# 3. la comprobación completa del área (compila, atajos, cobertura de artículos,
#    remisiones, auditoría, desfase). No ejecuta el pipeline, así que no toca el candado.
scripts/comprobar.sh LeyEspanola.<Área>

# 4. el árbol entero, que es lo que garantiza que no se rompió un importador lejano
lake build

# 5. los tests de los scripts
python3 -m unittest discover -s scripts/tests -q
```

En el paso 2, el recuento esperado **después del lote** es el que hace de red: si tras migrar `IRPF`
siguen apareciendo 13 `abbrev Centimos := Nat` fuera de `Comun`, es que un área quedó a medio hacer.
Y al final del último lote, los tres `grep` tienen que dar exactamente 1 (o 2 para los dos `abbrev`
gemelos) y el repositorio no debe tener ni una definición de esos tipos fuera de `Comun/`.

Un `grep` adicional que caza el §5.2.3 (método local muerto):

```bash
grep -rnE "def Fecha\.(le|lt|igual|enRango)\b" LeyEspanola/ | grep -v "Comun/Fecha"
#    esperado: sin resultados
```

### 6.3 Lote 17 (art. 38.1)

```bash
lake build LeyEspanola.IRPF
grep -rn "^structure Reinversion" LeyEspanola/IRPF/
#    esperado: 1 sola línea -> GananciasPatrimoniales.lean
grep -rn "gananciaExcluidaProporcional" LeyEspanola/IRPF/
#    esperado: una definición (GananciasPatrimoniales) y el resto usos
scripts/comprobar.sh LeyEspanola.IRPF
python3 scripts/auditoria.py --ley IRPF          # regenera auditoria/IRPF.md
python3 scripts/auditoria.py --check --ley IRPF  # y comprueba que está al día
lake build
```

Y un caso a mano, antes de borrar la versión del Reglamento, para fijar la decisión del total nulo:

```lean
-- total percibido 0: la canónica excluye la ganancia íntegra (el prorrateo del 38.1
-- solo opera «cuando el importe reinvertido sea inferior al total de lo percibido»)
example : gananciaExcluidaProporcional 20000 0 0 = 20000 := by decide
```

### 6.4 Cierre (después del último lote de área)

```bash
python3 scripts/landing.py                       # regenera landing/estado.json e index.html
python3 scripts/landing.py --check
scripts/comprobar.sh                             # sin argumentos: todas las leyes
lake build
```

`scripts/comprobar.sh` completo es lo único que verifica a la vez la cobertura de los 1.066 apartados
y las auditorías de las dos leyes. Es la puerta final del refactor, y no ejecuta
`pipeline/ejecutar.sh`, así que no entra en el candado.

### 6.5 Estado de la compilación en este átomo

En este worktree no existía `.lake/`. Lancé `lake build LeyEspanola` como línea base y **no terminó**:
compilaba en paralelo con otras dos compilaciones de otros worktrees y el proceso se cortó a mitad,
así que **no puedo afirmar que el árbol completo compile hoy**; tampoco lo contrario. Lo que sí está
comprobado con el kernel:

- `lake build LeyEspanola.IRPF.Tipos LeyEspanola.LGT.Tipos LeyEspanola.IS.Tipos LeyEspanola.IVA.Tipos
  LeyEspanola.ISD.Tipos LeyEspanola.FinanciacionCCAA.Tipos` → `Build completed successfully (13
  jobs)`. Son los seis `Tipos.lean` que este informe analiza línea a línea, con sus dependencias: el
  código que se cita compila en Lean `v4.36.0` (`lean-toolchain`).
- `python3 -m unittest discover -s scripts/tests -q` → `Ran 105 tests ... OK`, con la comprobación de
  la landing sincronizada.

**La primera tarea del lote 0 es, por tanto, terminar esa línea base** (`lake build`, sin tocar nada)
y anotar el resultado, para que cualquier rotura posterior sea atribuible. Para el refactor, la
consecuencia práctica es que **cada lote debe verificar con `lake build LeyEspanola.<Área>` y no con
`lake build` a secas**: los worktrees de los agentes no comparten caché y un `lake build` completo por
lote multiplica el coste por dieciséis. El `lake build` completo se reserva para el cierre de §6.4.

---

## 7. Lo que queda abierto y lo que no es de este átomo

1. **`structure Centimos` (seguridad de tipos).** El refactor aprobado resuelve la duplicación, no la
   ausencia de tipos nuevos. Con `abbrev`, `Centimos` y `Nat` son lo mismo. Convertirlo en `structure`
   es otro proyecto: toca 10.757 sitios y los 33.111 casos, y no lo recomiendo antes de que el
   repositorio tenga la capa `Comun` estable. La puerta queda abierta.
2. **`Territorial/ISDyIPAutonomico.lean:140` `inductive Comunidad`.** Subconjunto de 5 comunidades con
   nombre propio. Decidir si es un enum cerrado legítimo de los regímenes que ese módulo modela o un
   duplicado que debe pasar a `List ComunidadAutonoma`. No lo decido aquí porque cambia el tipo de los
   registros de parámetros del módulo y no es una de las cuatro duplicaciones del encargo.
3. **Ceuta y Melilla.** El docstring de `IRPF/CuotaYEscalas.lean:965-967` dice «comunidad autónoma o
   ciudad con Estatuto de Autonomía» y el art. 72.1 LIRPF solo dice «Comunidad Autónoma» (§1.4). Si
   el proyecto quiere las dos ciudades en el tipo, hacen falta dos constructores más y una fuente
   (sus Estatutos, LO 1/1995 y LO 2/1995, y el régimen del art. 68.4 LIRPF). **No he comprobado esas
   normas en este átomo**, así que no propongo el cambio: lo dejo como decisión con fuente pendiente.
4. **`LGT/InteraccionImpuestos.lean`.** Las 15 aristas `LGT → impuestos` salen de un solo módulo de
   cruce. Moverlo a un área propia (`Interaccion/`) quitaría a `LGT` su papel de sumidero, pero es un
   cambio de espacio de nombres que toca todos sus puntos de uso. Fuera de alcance.
5. **`IRPF → ISD`.** `IRPF/HerenciasYTransmisionesComplejas` importa `ISD.SucesionesYDonaciones` para
   valorar usufructos. La dirección natural sería la contraria o, mejor, un `Comun/Usufructos.lean`.
   Fuera de alcance, y conviene no meterlo en el mismo refactor porque toca dos áreas a la vez.
6. **Las dos `structure Vencimiento`** (`LGT/CuantificacionYDeuda.lean:1168` e
   `IVA/VentanillaUnicaYFranquicia.lean:197`) son la misma duplicación en otro tipo. No están en el
   encargo; van detrás de `Comun` cuando exista.
7. **`FechaAnual` de `LGT/Prescripcion.lean:402`** (año + día del año, 1..365) es un modelo de tiempo
   distinto y no debe confundirse con `FechaDelAnio` (mes + día). Si algún día se unifican, el que
   manda es `Nucleo/Tiempo.lean`, que ya tiene `Dia` y `Plazo`.
8. **`Nucleo/Tiempo.lean` no tiene un tipo fecha.** Define `Dia := Nat` (días desde un origen
   arbitrario) y `Plazo`, y `Nucleo/Calendario.lean` cuenta plazos sobre `Dia`. Por eso el canonical
   `Fecha` va a `Comun/` y no a `Nucleo/`: son dos modelos de tiempo distintos y `Comun` no puede
   importar nada si quiere quedar por debajo de la arista invertida `Nucleo → CE` (§2.2.a). Si algún
   día se arregla esa inversión, `Comun/Tipos.lean` y `Comun/Fecha.lean` son candidatos naturales a
   bajar a `Nucleo/`; hoy no.
9. **`API/ContratosJSON.lean`.** El módulo documenta la convención de `Tipos.Centimos`
   (`abbrev Centimos := Nat`) y los saldos con signo. Al mover el canonical hay que revisar si ese
   docstring sigue siendo cierto — es el único sitio del repositorio que documenta el contrato de
   exportación, y un refactor que lo deje desactualizado rompe la API sin que falle ningún test.
10. **No he ejecutado `pipeline/ejecutar.sh`** (prohibido por el encargo), ni he tocado nada fuera de
    `revision/plan-migracion-comun.md`.

---

## 8. Fuentes

- **Texto de las normas.** `scripts/norma.py --ley IRPF articulo 38` y `--ley IRPF articulo 72`, que
  leen las versiones consolidadas de `fuentes/` (Ley 35/2006, del IRPF, `BOE-A-2006-20764`). El art.
  38 citado en §1.6 y §4 es el que devuelve esa herramienta, con sus epígrafes `[LIRPF 38.1]`,
  `[LIRPF 38.2]` y `[LIRPF 38.3]`; el art. 72.1, el de §1.4.
- **`PLAN.md`**, apartado «Decisiones de Pablo (10-12-2026)» para el alcance aprobado del refactor y
  apartado «Orden de lo pendiente», punto 8, para el momento; y la deuda del art. 38.1 «modelado tres
  veces» que ya figura en el mismo fichero.
- **`AGENTS.md`**, regla 7 (dónde vive un concepto compartido: `Nucleo/` si lo usan varios títulos),
  regla 5 (nombres en español, sin tildes, `UpperCamelCase`/`lowerCamelCase`), regla 3 (fidelidad y
  obligación de docstring con `Caso:` y `Fuente:`), regla 1 (toca solo tus ficheros) y regla 4
  (atajos prohibidos).
- **`scripts/comprobar.sh`** leído entero para enumerar las comprobaciones de §6; `scripts/landing.py`
  y `scripts/auditoria.py` para los artefactos generados de §5.4.
- **Recuentos.** Todos de `grep`/`python3` sobre este árbol, en la rama `atomo/r1-plan-comun`, con
  fecha de la sesión. `landing/estado.json` para las cifras publicadas de módulos y aristas (271 y
  748).

Ninguna cifra de este informe procede de memoria del modelo. Lo que no he podido verificar contra una
fuente del repositorio o del BOE está marcado explícitamente en §7 (Ceuta y Melilla y el régimen de
las ciudades con Estatuto).
