# Auditoría de las casillas del modelo 130 (Orden EHA/672/2007)

Átomo **B1** de la auditoría de `LeyEspanola/AEAT/CasillasModelo303Y130.lean`: solo la parte del
**modelo 130** (estructura `Modelo130`, `casilla05`, `regla130Devengado`, `regla130Liquidacion`,
`regla130Vivienda` y sus ejemplos y teoremas). El modelo 303 lo audita el átomo B2 y aquí no se toca.
Fecha de la auditoría: 10 de diciembre de 2026.

Este informe **no edita el Lean** (cambio de alcance del orquestador): recoge el contraste casilla por
casilla y las correcciones propuestas con su línea, para que las aplique el dueño del fichero.

## Resumen

- **Veredicto:** `CORREGIR (menor)`. Las dieciséis casillas, las tres reglas de cuadre y los
  ejemplos del modelo 130 son correctos: la numeración 01-19, las fórmulas, los tipos (saldo frente a
  importe no negativo) y los dos límites de la casilla 16 coinciden con el impreso y con el
  Reglamento.
- **Un error claro:** el identificador del BOE de la Orden EHA/672/2007 del docstring es de otro
  documento (E1).
- **Cuatro dudas:** la errata de las instrucciones en la casilla 19 (D1), la minoración íntegra de la
  casilla 13 cuando el contribuyente también presenta el 131 (D2), la «Duda» del módulo sobre la
  casilla 16 en el caso mixto (D3) y dos etiquetas que no son las del impreso (D4).
- **Tres observaciones** sin efecto en el modelo: La Palma en 2026, la cita de la Orden HAP/258/2015 y
  lo que el módulo declara fuera y efectivamente lo está.

## Fuentes

| Documento | Identificador | Dónde se ha consultado | Fecha |
|---|---|---|---|
| Orden EHA/672/2007, de 19 de marzo, por la que se aprueban los modelos 130 y 131 (y el 310) | `BOE-A-2007-6032` | Texto consolidado por la API del BOE: `https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2007-6032/texto`; versión HTML: `https://www.boe.es/buscar/act.php?id=BOE-A-2007-6032` | Consolidado con actualización de 19-12-2025; descargado el 10-12-2026 |
| Formulario del modelo 130 (anexo I de la orden) | — | El consolidado del BOE **no** trae el impreso: del anexo I solo publica el encabezado y el cuadro de sustituciones, porque el formulario es una imagen. El texto impreso se ha tomado del formulario oficial del modelo 130 que la AEAT publica en su Sede para la predeclaración de 2026 | 10-12-2026 |
| AEAT, «Instrucciones» del modelo 130 | — | `https://sede.agenciatributaria.gob.es/Sede/impuestos-tasas/impuesto-sobre-renta-personas-fisicas/modelo-130-irpf______esionales-estimacion-directa-fraccionado_/instrucciones.html` («Página actualizada: 11/septiembre/2026») | 10-12-2026 |
| RD 439/2007, Reglamento del IRPF, art. 110 | `BOE-A-2007-6820` | `fuentes/es/BOE-A-2007-6820.md`, con `python3 scripts/norma.py articulo 110 --norma fuentes/es/BOE-A-2007-6820.md` | la del repositorio |
| Ley 35/2006, del IRPF, art. 68.4 y disposición adicional quincuagésima séptima | `BOE-A-2006-20764` | `fuentes/es/BOE-A-2006-20764.md` | la del repositorio |

Tres avisos sobre las fuentes:

- **La numeración de casillas no está en el articulado del BOE.** La orden aprueba el modelo «que
  figura como anexo I» (art. 1) y su anexo I es un formulario gráfico, de modo que el BOE consolidado
  solo conserva el encabezado y el historial de sustituciones. La cita literal de cada casilla sale
  del formulario de la AEAT y de sus instrucciones, que es lo que el módulo ya venía citando. La orden
  sirve para el marco (qué modelo aprueba, quién está obligado y en qué plazo) y para fechar la
  redacción del impreso.
- **Redacción vigente del anexo I:** la última sustitución es la del art. único.3 de la Orden
  HAP/258/2015, de 17 de febrero (`BOE-A-2015-1656`), con efectos desde la primera autoliquidación
  trimestral de 2015; el consolidado no registra ninguna posterior. La numeración 01-19 que usa el
  módulo es la de 2015 y sigue vigente en 2025-2026.
- No se han añadido ficheros a `fuentes/`: por convención del repositorio (`AGENTS.md`,
  `fuentes/FUENTES.md`) ese directorio guarda los Markdown de legalize-es con manifiesto de huellas, y
  estas órdenes no están allí. Quedan las URL de arriba para reproducir la descarga.

## Contraste casilla por casilla

### Casillas de la estructura `Modelo130`

| Casilla | Lo que dice el Lean | Lo que dice la orden (cita literal corta) | Veredicto | Corrección propuesta |
|---|---|---|---|---|
| `[130.01]` | «Ingresos íntegros fiscalmente computables del período» (`c01 : Centimos`) | Anexo I, casilla 01: «Ingresos computables correspondientes al conjunto de las actividades ejercidas». Instrucciones, casilla 01: «Consigne la totalidad de los ingresos íntegros fiscalmente computables [...] correspondan al período comprendido entre el primer día del año y el último día del trimestre» | Correcto | — |
| `[130.02]` | «Gastos fiscalmente deducibles del período» (`c02 : Centimos`) | Anexo I, casilla 02: «Gastos fiscalmente deducibles correspondientes al conjunto de las actividades ejercidas». Instrucciones, casilla 02: amortizaciones, provisiones y, en la modalidad simplificada, «gastos de difícil justificación» del art. 30 del Reglamento | Correcto | — |
| `[130.03]` | «Rendimiento neto: la casilla 01 menos la 02» (`c03 : Saldo`); `regla130Devengado`: `c03 = c01 − c02` | Anexo I, casilla 03: «Rendimiento neto (01 − 02). Si se obtiene una cantidad negativa, consígnela con signo menos (−)» | Correcto; el tipo `Saldo` admite el negativo que el impreso pide | — |
| `[130.04]` | «Cuota: el porcentaje sobre la casilla 03 cuando es positiva»; `c04 = aplicarPB (partePositiva c03) porcentaje`, con `porcentaje := 2000` | Anexo I, casilla 04: «20 por 100 del importe de la casilla 03, si dicho importe es positivo. (Si la casilla 03 fuese negativa, consigne el número cero)». RIRPF 110.1.a): «el 20 por ciento del rendimiento neto»; 110.2: «se reducirán en un 60 por ciento para las actividades económicas que tengan derecho a la deducción en la cuota prevista en el artículo 68.4»; 110.4: «podrán aplicar [...] porcentajes superiores» | Correcto: el 20 % por defecto, el 8 % del 110.2 y el porcentaje superior del 110.4 caben en el campo, y el trato del cero es el del impreso | — |
| `[130.05]` | «Pagos fraccionados de los trimestres anteriores del mismo ejercicio»; `casilla05 a = Σ partePositiva (casilla 07) − Σ (casilla 16)` | Anexo I, casilla 05: «De los trimestres anteriores: suma de los importes positivos de la casilla 07 menos la suma de los importes de la casilla 16». Instrucciones: «No se computarán las cantidades negativas consignadas en la casilla 07» | Correcto, incluida la exclusión de los negativos y el suelo de cero de la resta (`Nat`) | — |
| `[130.06]` | «Retenciones e ingresos a cuenta soportados en el año» | Anexo I, casilla 06: «Retenciones e ingresos a cuenta soportados por las actividades incluidas en este apartado y correspondientes al período comprendido entre el primer día del año y el último día del trimestre» | Correcto | — |
| `[130.07]` | «Diferencia: la casilla 04 menos las casillas 05 y 06» (`c07 : Saldo`); `c07 = c04 − c05 − c06` | Anexo I, casilla 07: «Pago fraccionado previo del trimestre (04 − 05 − 06). Si se obtiene una cantidad negativa, consígnela con signo menos (−)» | Correcto | — |
| `[130.11]` | «Diferencia del apartado de actividades agrarias, que este módulo recibe como dato» (`c11 : Saldo`) | Anexo I, casilla 11: «Pago fraccionado previo del trimestre (09 − 10)». Instrucciones, casilla 11: «resultado de restar el importe de la casilla 10 al importe de la casilla 09» | Correcto; las casillas 08, 09 y 10 quedan fuera y el módulo lo declara en «No formalizado» | — |
| `[130.12]` | «Total de la liquidación: las casillas 07 y 11, sin bajar de cero»; `c12 = partePositiva (c07 + c11)` | Anexo I, casilla 12: «Suma de pagos fraccionados previos del trimestre (07 + 11). Si se obtiene una cantidad negativa, consigne el número cero (0)». Instrucciones, casilla 12: «sumar, teniendo en cuenta sus respectivos signos, los importes consignados en las casillas 07 y 11. De obtenerse una cantidad negativa, consigne el número cero» | Correcto en la regla | Etiqueta no literal: D4 |
| `[130.13]` | «Minoración del art. 110.3.c) según los rendimientos netos del ejercicio anterior»; `c13 = minoracionPorRendimientosNetos rendimientosAnioAnterior` (100, 75, 50 y 25 €, con los tramos cerrados en 9.000, 10.000, 11.000 y 12.000: `losTramosDelCuadroSonCerradosPorArriba`) | Anexo I, casilla 13: «A deducir: Minoración por aplicación de la deducción a que se refiere el artículo 110.3 c) del Reglamento del Impuesto». RIRPF 110.3.c): cuadro «Igual o inferior a 9.000 → 100; Entre 9.000,01 y 10.000 → 75; Entre 10.000,01 y 11.000 → 50; Entre 11.000,01 y 12.000 → 25», para rendimientos «igual o inferior a 12.000 euros» | **Dudoso** | Importes y tramos, correctos; ver D2 (la minoración puede repartirse con el 131) |
| `[130.14]` | «Resultado de restar la casilla 13 a la 12» (`c14 : Saldo`); `c14 = c12 − c13` | Anexo I, casilla 14: «Diferencia (12 − 13). Si se obtiene una cantidad negativa, consígnela con signo menos (−)». Instrucciones: «se anotará el resultado de efectuar la operación indicada en el formulario (Casilla 12 – Casilla 13)» | Correcto | — |
| `[130.15]` | «Resultados negativos de los trimestres anteriores pendientes de deducir» (`Centimos`); `c15 ≤ partePositiva c14` | Anexo I, casilla 15: «A deducir (si la diferencia anterior es positiva y con el máximo de su importe): Resultados negativos de trimestres anteriores». Instrucciones: «en ningún caso podrá figurar en la casilla 15 un importe superior a la cantidad positiva consignada en la casilla 14» | Correcto: el «si la diferencia anterior es positiva» queda garantizado porque `partePositiva (negativo) = 0` | — |
| `[130.16]` | «Deducción del 2 por ciento por adquisición o rehabilitación de la vivienda habitual» (`Centimos`); `c16 = min (2 % de partePositiva c03, con el tope de 660,14 €) (partePositiva (c14 − c15))` | Anexo I, casilla 16: «Por destinar cantidades al pago para la adquisición o rehabilitación de la vivienda habitual: El 2 por 100 de 03 (máximo: 660,14 euros por trimestre) o el 2 por 100 de 08 (máximo: 660,14 euros anuales)». Instrucciones: «el importe consignado en la casilla 16 no podrá ser superior a la diferencia positiva entre las casillas 14 y 15 anteriores». RIRPF 110.3.d).1.º: «el 2 por ciento del rendimiento neto [...] En ningún caso podrá practicarse una deducción por importe superior a 660,14 euros en cada trimestre» | Correcto en la aritmética y en el doble límite | La «Duda» del módulo parte de una premisa que la instrucción no sostiene: D3 |
| `[130.17]` | «Resultado de restar las casillas 15 y 16 a la 14» (`c17 : Saldo`); `c17 = c14 − c15 − c16` | Anexo I, casilla 17: «Total (14 − 15 − 16). Si se obtiene una cantidad negativa, consígnela con signo menos (−)». Instrucciones: «restar el importe de las casillas 15 y 16 del importe de la casilla 14» | Correcto | — |
| `[130.18]` | «Resultado a ingresar de las autoliquidaciones anteriores del mismo período» (`Centimos`) | Anexo I, casilla 18: «A deducir (exclusivamente en caso de autoliquidación complementaria): Resultado a ingresar de las anteriores autoliquidaciones presentadas por el mismo concepto, ejercicio y período» | Correcto | — |
| `[130.19]` | «Total a ingresar: la casilla 17 menos la 18» (`c19 : Saldo`); `c19 = c17 − c18` | Anexo I, casilla 19: «Resultado de la autoliquidación (17 − 18)». Instrucciones, casilla 19: «deberá reflejarse el resultado de restar el importe de la casilla 17 del importe de la casilla 18» | **Fórmula correcta** (es la del impreso); dudosas la etiqueta y la atribución de la cita | D1 y D4 |

### Campos que no son casillas

| Campo | Lo que dice el Lean | Contraste | Veredicto | Corrección propuesta |
|---|---|---|---|---|
| `porcentaje : PuntosBasicos := 2000` | «el 20 por ciento, el 8 en las actividades con derecho a la deducción del art. 68.4 LIRPF y el que el contribuyente comunique si es superior» | RIRPF 110.1.a), 110.2 y 110.4, citados arriba | Correcto | O1 (La Palma, 2026) |
| `rendimientosAnioAnterior : Centimos := 0` | «Rendimientos netos de actividades económicas del ejercicio anterior, para la casilla 13» | RIRPF 110.3.c): la cuantía es la de los rendimientos netos del ejercicio anterior; las Instrucciones precisan que son los de las casillas 0224, 1479, 1553 y 1577 de la renta anterior, y cero si no hubo actividad | Correcto | — |
| `vivienda : DatosDeLaViviendaHabitual := {}` | «Datos de la deducción por vivienda habitual de la casilla 16» | RIRPF 110.3.d), con los requisitos de la DA 18.ª de la LIRPF y el umbral de 33.007,2 € de renta íntegra previsible | Correcto; los requisitos viven en `Autonomos/Modelo130Trimestral.lean` | — |
| `anteriores : List (Saldo × Centimos) := []` | «Casillas 07 y 16 de las autoliquidaciones de los trimestres anteriores del mismo ejercicio, con las que se calcula la casilla 05» | Anexo I, casilla 05. No hay circularidad con la casilla 13: en el impreso la 07 se calcula antes de la minoración, de modo que la 07 de los trimestres anteriores ya es «lo que habría correspondido ingresar» sin aplicar el 110.3.c), como pide el 110.1.a) | Correcto | — |

### Reglas de cuadre

| Regla | Lo que afirma | Contraste | Veredicto | Corrección propuesta |
|---|---|---|---|---|
| `casilla05` | `(Σ partePositiva 07) − (Σ 16)`, sin computar los negativos | Casilla 05 del anexo I | Correcto; `casilla05_noSuperaLaSumaDeLosPositivos` y `casilla05_sinViviendaEsLaSumaDeLosPositivos` describen lo que hace | — |
| `regla130Devengado` | 03, 04, 05 y 07 con las fórmulas de arriba | Casillas 03, 04, 05 y 07 | Correcto | — |
| `regla130Liquidacion` | 12 = (07+11)⁺; 13 = minoración; 14 = 12−13; 15 ≤ (14)⁺; 17 = 14−15−16; 19 = 17−18 | Casillas 12 a 19 | Correcto salvo la igualdad de la casilla 13 | D2 |
| `regla130Vivienda` | 16 = mín(2 % de 03⁺ con tope 660,14 €, (14−15)⁺) | Casilla 16 y RIRPF 110.3.d).1.º | Correcto | D3 (la base positiva es interpretación) |
| `Cuadre130`, `cuadre130_cerrar` | El cierre con las fórmulas del impreso siempre cuadra | — | Correcto; `trimestre130` da 6.000 → 1.200 → 700 → 600 → 100 de minoración → 480, y `trimestre130ConArrastres` (05 = 250, 07 = 450, 17 = 30) sale como en el impreso | — |

## Hallazgos

### Error claro (1)

**E1. El identificador del BOE de la Orden EHA/672/2007 es de otro documento**
(`CasillasModelo303Y130.lean:50`).

```
-  (https://www.boe.es/buscar/doc.php?id=BOE-A-2007-6261), en la redacción vigente.
+  (https://www.boe.es/buscar/act.php?id=BOE-A-2007-6032), en la redacción vigente: el anexo I está en
+  la redacción de la Orden HAP/258/2015, de 17 de febrero (BOE-A-2015-1656).
```

`BOE-A-2007-6261` es, según su propia ficha del BOE, la «Resolución de 31 de enero de 2007, del
Ayuntamiento de Llíria (Valencia), por la que se amplía la oferta de empleo público de 2006»
(`https://www.boe.es/buscar/doc.php?id=BOE-A-2007-6261`). La Orden EHA/672/2007 es `BOE-A-2007-6032`
y su texto consolidado está en `act.php`, no en `doc.php`. La ficha de la orden da además el título
completo, que no es solo «por la que se aprueban los modelos 130 y 131».

La corrección deja el módulo alineado con `auditoria/CE.md` (línea 8998), que ya cita
`BOE-A-2007-6032`, y con `revision/contraste-legalitas-flota2.md:313`, que detectó el mismo desliz. La
cita de la Orden HAP/258/2015 es la que permite sostener la numeración 01-19: es la norma que
sustituyó el anexo I y la última que lo ha hecho.

### Dudas (4)

**D1. La casilla 19: la instrucción literal invierte la resta y el formulario no**
(`CasillasModelo303Y130.lean:693` y el bloque de Fuentes, línea 55).

El formulario imprime «Resultado de la autoliquidación (17 − 18)» y el módulo hace `c19 = c17 − c18`,
que es lo correcto: en una complementaria (17 = resultado nuevo, 18 = lo ya ingresado) el importe a
ingresar es 17 − 18, y el propio impreso traslada la 19 al apartado «Ingreso» solo si es positiva
(«Importe del ingreso (casilla 19)»). Las Instrucciones, en cambio, dicen «el resultado de restar el
importe de la casilla 17 del importe de la casilla 18», que leído al pie de la letra da 18 − 17 y
convertiría en negativa toda autoliquidación normal.

Qué hacer: mantener la fórmula y **atribuir la cita al formulario**, no a las instrucciones; y, si se
quiere dejar constancia, anotar la errata de la Sede en la duda correspondiente. No tocar `c19`.

**D2. La casilla 13 se cierra a la minoración íntegra y la norma permite repartirla con el 131**
(`CasillasModelo303Y130.lean:729`).

`regla130Liquidacion` exige `m.c13 = minoracionPorRendimientosNetos m.rendimientosAnioAnterior`. Pero
las Instrucciones del modelo 130, en la casilla 13, dicen: «en el caso de que el contribuyente también
esté obligado a presentar el modelo 131, el importe correspondiente a la minoración [...] puede
distribuirse, si así se decide, entre ambos modelos 130 y 131 siempre que los importes consignados en
las casillas 13 del modelo 130 y 09 del modelo 131 no superen en su conjunto, para cada trimestre, el
importe de la minoración». Quien reparte la minoración consigna en la 13 menos de lo que da el cuadro
y, con la regla actual, su modelo no cuadra.

Dos salidas, ambas compatibles con el cierre:

- (a) Documental, la más barata: añadir en «Simplificaciones» que el módulo no reparte la minoración
  con el modelo 131 y consigna en la casilla 13 el importe íntegro del cuadro, con su `Caso` y su
  `Fuente` (Instrucciones del modelo 130, casilla 13).
- (b) Normativa: cambiar la igualdad por `m.c13 ≤ minoracionPorRendimientosNetos
  m.rendimientosAnioAnterior` y ajustar `casilla13_esLaMinoracion` y el ejemplo
  `¬ Cuadre130 { trimestre130 with c13 := euros 75 }`, que pasaría a fallar por la casilla 17 y no por
  la 13.

**D3. La «Duda» de la casilla 16 describe como caso mixto lo que la instrucción excluye**
(`CasillasModelo303Y130.lean:176-184`).

El texto actual dice que «la instrucción resuelve el caso mixto remitiendo al 2 por ciento de la
casilla 08». No es así: las Instrucciones solo reparten la base entre quien cumplimenta **únicamente**
el apartado I (2 % de la 03, máximo 660,14 € por trimestre) y quien cumplimenta **únicamente** el II
(2 % de la 08, máximo 660,14 € anuales), y en el apartado «Atención» de la misma casilla 16 excluyen la
deducción «cuando el contribuyente realice simultáneamente actividades agrícolas, ganaderas, forestales
o pesqueras y actividades distintas de éstas», en línea con el último párrafo del art. 110.3.d) («no
resultarán de aplicación cuando los contribuyentes ejerzan dos o más actividades comprendidas en
ordinales distintos»). El `Caso` actual (6.000 € de rendimiento neto y 10.000 € de volumen agrario, con
120 € de deducción por la 03) es justo un supuesto en el que no hay deducción.

El código no hay que tocarlo: la exclusión ya está modelada con `ordinalesDistintosDeLaLetraA` y
`ordinalesDistintosDeLaLetraD` y con el criterio de `Autonomos/Modelo130Trimestral.lean`. Lo que
propone esta auditoría es reescribir la Duda para que diga lo que dice la fuente, con un `Caso` que
enseñe la exclusión (el mismo autónomo mixto: 0 € de deducción) y la `Fuente` de la instrucción.

Dentro de la misma Duda hay una **interpretación que el módulo no declara**: `regla130Vivienda`
calcula el 2 % sobre `partePositiva c03`, mientras el impreso dice «El 2 por 100 de 03» sin exigir que
sea positiva. La lectura del módulo es la razonable (una «deducción» negativa no existe y, además, la
casilla queda acotada por (14−15)⁺), pero, por la regla 3 de `AGENTS.md`, toca escribirla como
`Interpretación:` con su `Caso` —por ejemplo, un trimestre con la 03 negativa de −1.000 € y un
resultado de 500 € en el apartado II, donde la lectura literal daría una deducción de −20 €— y su
`Fuente`.

**D4. Dos etiquetas no son las del impreso** (`CasillasModelo303Y130.lean:679` y `:693`).

- `[130.12]` se llama «Total de la liquidación»; el impreso imprime «Suma de pagos fraccionados previos
  del trimestre (07 + 11)». «Total liquidación» es el título del apartado III.
- `[130.19]` se llama «Total a ingresar»; el impreso imprime «Resultado de la autoliquidación
  (17 − 18)», y el resultado puede ser a ingresar, a deducir o negativo.

No afecta a ninguna regla; es cuestión de que el nombre del campo no prometa más de lo que el impreso
dice. Propuesta: usar las dos etiquetas del formulario en el docstring del campo y dejar el número de
casilla donde está.

### Observaciones sin efecto en el modelo

**O1. La Palma, 2026.** Para el 3.er y 4.º trimestre de 2026 el 8 % del art. 110.2 alcanza también a
las actividades con derecho a la deducción del art. 68.4 por residencia en la isla de La Palma, por la
DA 57.ª de la LIRPF (redacción del RDL 23/2026, de 8 de septiembre), que extiende a La Palma «las
referencias realizadas a Ceuta y Melilla en dicho artículo, en el artículo 101 de esta ley y en su
respectivo desarrollo reglamentario». El campo `porcentaje` lo admite sin cambios; solo conviene que
el docstring del campo o el de «No formalizado» lo mencione, porque hoy se lee como si el 8 % fuera
solo de Ceuta y Melilla.

**O2. La numeración viene de 2015.** Conviene citar la Orden HAP/258/2015 junto a la EHA/672/2007 en el
bloque de Fuentes (ver E1): es la que sustituyó el anexo I y la que explica por qué el impreso tiene
casillas 01-19.

**O3. Lo que el módulo declara fuera y esta auditoría confirma que lo está.** Las casillas 08, 09 y 10
(apartado II) no se formalizan y solo entra la 11 como dato; el modelo 131 y el ingreso semestral del
art. 111.2 tampoco. Está bien declarado en «No formalizado» y no hay nada que corregir.

## Qué no se ha auditado

- El **modelo 303** del mismo fichero (`Modelo303`, `regla303*`, `Cuadre303`, `casilla110`,
  `casilla87_noRecogeElSaldoDelPeriodo` y sus ejemplos): es el átomo B2.
- El modelo **131** y el 310.
- `LeyEspanola/Autonomos/Modelo130Trimestral.lean` y `LibroFacturasYModelo303.lean` más allá de lo
  necesario para comprobar las funciones que este módulo reutiliza (`minoracionPorRendimientosNetos`,
  `deduccionPorViviendaHabitual`, `topeTrimestralDeLaVivienda`, `umbralDeRendimientosIntegros`), cuyos
  importes y tramos coinciden con el art. 110.3.c) y d) y con las instrucciones.

## Comprobaciones ejecutadas

- `git status --porcelain` antes de empezar: limpio, y el fichero Lean no se ha tocado en esta rama
  (`git log --oneline -1` = `6ca928b`). El único cambio de la rama es este informe.
- `scripts/comprobar.sh LeyEspanola.AEAT.CasillasModelo303Y130`: **OK, salida 0**. Compila el módulo
  («Build completed successfully (21 jobs)»), 0 avisos, ningún atajo prohibido, cobertura de CE
  425/425 y de IRPF 641/641, auditorías y remisiones al día, sin desfase en los manifiestos y
  «Ran 105 tests in 334.625s — OK». Los avisos «Landing desactualizada» que imprime durante los tests
  son la salida esperada de `test_detecta_desfase_en_html_y_json`, que provoca el desfase a propósito
  en un directorio temporal; la comprobación de verdad, unas líneas antes, dice «Landing
  sincronizada».
- No se ha completado un `lake build` de todo el repositorio: esta rama no cambia código Lean —el
  único fichero nuevo es este informe— y el árbol de Lean es idéntico al de `6ca928b`, así que el
  build completo no puede dar nada distinto. Lo que sí se ha compilado es el módulo auditado y toda
  su clausura de dependencias, dentro de `comprobar.sh`.
