# Auditoría de casillas del modelo 303 (IVA)

**Módulo auditado:** `LeyEspanola/AEAT/CasillasModelo303Y130.lean`, solo la parte del modelo 303:
la estructura `Modelo303`, los tipos `tipoDelCuatro`/`tipoDelDiez`/`tipoDelVeintiuno`, las reglas
`regla303Devengado`, `regla303Deducible`, `regla303Compensacion` y `regla303Liquidacion`, el cuadre
`Cuadre303`, el cierre `Modelo303.cerrar` y el auxiliar `casilla110` con su dependencia de
`Autonomos/LibroFacturasYModelo303.lean`. La parte del modelo 130 (a partir de la línea 656) queda
fuera de este informe.

**Naturaleza:** auditoría de solo lectura. No se ha editado el `.lean` ni ningún otro fichero; las
correcciones se proponen, no se aplican. Contraste cerrado el 10 de diciembre de 2026.

## Versiones contrastadas

El módulo declara como fuente «la redacción vigente tras la Orden HAC/819/2024» (l. 24-27). Esa
redacción ya no es la vigente: el anexo I (modelo 303) de la Orden EHA/3786/2008 fue sustituido por
el **anexo III de la Orden HAC/27/2026, de 22 de enero** (BOE de 26-01-2026, `BOE-A-2026-1761`),
aplicable «por primera vez a las autoliquidaciones [...] correspondientes al segundo trimestre o al
mes de febrero de 2026» (disposición final única.1). El contraste se ha hecho, por tanto, con dos
cortes:

| Corte | Modelo aprobado | Norma | Documentos usados |
|---|---|---|---|
| Hasta el 1T de 2026 | Modelo 303 de 2025 | Orden EHA/3786/2008, anexo I en la redacción de la Orden HAC/819/2024 (`BOE-A-2024-16129`) | Formulario del manual práctico del IVA de 2025 (cap. 9, `Cap_9_303_es_es.pdf`, y cap. 7, `Cap_7_303_4T.pdf`); instrucciones del modelo 303 de 2025 (`Inst_mod_303_2025.pdf`); diseño de registro `DR303e25.xlsx` |
| Desde el 2T de 2026 | Modelo 303 de 2026 | Orden EHA/3786/2008, anexo I en la redacción del anexo III de la Orden HAC/27/2026 (`BOE-A-2026-1761`) | Formulario 2026 (manual práctico, cap. 9); instrucciones 01-1T de 2026 y 02-12/2T-4T de 2026 (sede electrónica de la AEAT); diseño de registro `DR303e26.xlsx` |

Textos consolidados y ficheros del repositorio usados como fuente de las citas normativas:
`fuentes/es/BOE-A-1992-28740.md` (LIVA, consolidado 25-11-2026) y `fuentes/es/BOE-A-1992-28925.md`
(RIVA). La Orden EHA/3786/2008 consolidada se ha consultado en
`https://www.boe.es/buscar/act.php?id=BOE-A-2008-20953` (última actualización publicada el
26-01-2026, que es precisamente la de la Orden HAC/27/2026).

## Veredicto

**CORREGIR.** La aritmética del impreso está bien transcrita para el modelo de 2025, con las
simplificaciones declaradas, pero el módulo no reproduce el modelo vigente desde el 2T de 2026
(falta la casilla 112 y le sobra un sumando a la 71), y tiene un segundo defecto de contenido en el
auxiliar de la casilla 110. El resto son defectos de documentación, de cita o de lista de «No
formalizado».

| Id | Defecto | Severidad |
|---|---|---|
| E1 | Falta la casilla [303.112] y la fórmula de la 71 sin `− 112` (modelo vigente desde el 2T de 2026) | alta |
| E2 | `casilla110` suma el saldo que genera el propio período, contra la definición de la casilla | alta |
| E3 | Cita `[LIVA 163 bis]` para el criterio de caja: esos artículos están suprimidos desde 2014 | media |
| E4 | Falta la casilla [303.111]: ni campo ni mención en «No formalizado» | media |
| E5 | [303.122] a [303.124] descritas como «casillas de volumen de operaciones»: no lo son | media |
| E6 | La [303.72] se agrupa con la 73 como «devoluciones»; la 72 es el importe a compensar | baja |
| E7 | En «No formalizado», el orden «0, el 2 y el 5» no casa con los rangos 150-152 / 153-155 / 165-167 | baja |
| E8 | La fuente declarada está desactualizada y no cita el diseño de registro | baja |
| E9 | La lista de «No formalizado» no menciona las casillas 59, 60 y 120, la página 4 (exonerados del 390) ni las 700-716 | baja |
| D1 | Casilla 108: la cita al art. 74 bis RIVA no recoge el requisito que la hace exclusiva | dudoso |
| D2 | Los tipos 02/05/08 se fijan en 4/10/21, pero el diseño admite `00000` en la tributación exclusivamente foral (nota 7) | dudoso |
| D3 | «División entera truncada»: en `Int`, `/` redondea hacia −∞, no hacia cero | dudoso |
| D4 | Casilla 14: falta «cualquier otra modificación de bases y cuotas» de las instrucciones | dudoso |
| D5 | Rótulos 69/71: las instrucciones y el impreso los llaman al revés | dudoso |
| D6 | La 78 se limita a la 110 pero no al resultado positivo del período (simplificación declarada) | dudoso |

## Tabla de contraste, casilla por casilla

Convención: «Lean» es lo que dice el módulo (docstring del campo y regla que lo ata); «Orden» es el
texto del modelo aprobado (formulario del anexo y diseño de registro) y las instrucciones de la AEAT,
con la cita corta. Las líneas son las del fichero actual.

| Casilla | Lo que dice el Lean | Lo que dice la orden (cita corta y anexo) | Veredicto | Corrección propuesta |
|---|---|---|---|---|
| 01, 02, 03 | `c01` base al 4 %; `c02` tipo = 400; `c03 = c01 × c02 / 10000`; `regla303Devengado` exige `c02 = tipoDelCuatro` (l. 232-238, 363) | «En las casillas 01, 02 y 03 se harán constar las bases imponibles gravadas al tipo del 4 % y las cuotas resultantes» (instr. 2025). Diseño e26 [02]: «Constante "00400". Nota 7» | correcto | — (ver D2 para la nota 7) |
| 04, 05, 06 | `c04`-`c06`, tipo = 1000 | ídem al 10 %; diseño [05]: «Constante "01000"» | correcto | — |
| 07, 08, 09 | `c07`-`c09`, tipo = 2100 | ídem al 21 %; diseño [08]: «Constante "02100"» | correcto | — |
| 10, 11 | base y cuota de adquisiciones intracomunitarias, base no atada a tipo | «En el espacio reservado a las "adquisiciones intracomunitarias de bienes y servicios" se harán constar las bases imponibles [...] y la cuota resultante» (instr. 2025); diseño [10]/[11] | correcto | — |
| 12, 13 | base y cuota de inversión del sujeto pasivo (art. 84.Uno.2.º y 4.º LIVA), distintas de las de la 10 | «[...] por inversión del sujeto pasivo (artículo 84. Uno. 2.º y 4.º de la Ley del IVA) cuando tengan su origen en operaciones distintas de las consignadas en las casillas 10 y 11»; diseño [12]: «Otras operaciones con inversión del sujeto pasivo (excepto adq. intracom.)» | correcto | — |
| 14, 15 | «modificación de la base imponible de operaciones ya declaradas (art. 80 LIVA)» y de su cuota | «[...] causas previstas en el artículo 80 de la LIVA (Artículo 24, apartado 1 y 2 del RIVA), **así como cualquier otra modificación de bases y cuotas**» (instr. 2025) | dudoso (D4) | añadir «y cualquier otra modificación de bases y cuotas (art. 24.1 y 2 RIVA)» |
| 27 | `c27 = c03 + c06 + c09 + c11 + c13 + c15`, con simplificación declarada (l. 143-152, 369) | Formulario 2025 y 2026: «Total cuota devengada (152 + 167 + 03 + 155 + 06 + 09 + 11 + 13 + 15 + 158 + 170 + 18 + 21 + 24 + 26)»; diseño e26 [27] idéntico | correcto (simplificación declarada) | opcional: atar 152/155/167; en el diseño e25/e26 los tipos 151, 154 y 166 son constantes `00000`, así que hoy no cambian la suma |
| 28, 29 | base y cuota de operaciones interiores corrientes | «Por cuotas soportadas en operaciones interiores corrientes» (formulario) | correcto | — |
| 30, 31 | base y cuota de operaciones interiores con bienes de inversión (art. 108 LIVA) | «Por cuotas soportadas en operaciones interiores con bienes de inversión»; LIVA 108 es el concepto de bien de inversión | correcto | — |
| 32, 33 | importaciones de bienes corrientes | formulario: «Por cuotas soportadas en las importaciones de bienes corrientes» | correcto | — |
| 34, 35 | importaciones de bienes de inversión | formulario: «[...] importaciones de bienes de inversión» | correcto | — |
| 36, 37 | adquisiciones intracomunitarias de bienes y servicios corrientes | formulario: «En adquisiciones intracomunitarias de bienes y servicios corrientes» | correcto | — |
| 38, 39 | adquisiciones intracomunitarias de bienes de inversión | formulario: «En adquisiciones intracomunitarias de bienes de inversión» | correcto | — |
| 40, 41 | rectificación de deducciones «regularizada en el ejercicio» | «Se hará constar el importe de la base imponible y de las cuotas deducibles rectificadas, regularizadas en las autoliquidaciones del ejercicio» (instr. 2025) | correcto | — |
| 42 | compensaciones al régimen especial de la agricultura, ganadería y pesca | «Compensaciones satisfechas a sujetos pasivos acogidos al Régimen especial de la agricultura, ganadería y pesca» | correcto | — |
| 43 | regularización de deducciones por bienes de inversión (art. 107 LIVA) | instr. 43; LIVA 107 «Regularización de deducciones por bienes de inversión» | correcto | — |
| 44 | porcentaje definitivo de prorrata (art. 105.Cuatro LIVA), 4T o cese | instr. 44; LIVA 105.Cuatro: «En la última declaración-liquidación [...] calculará la prorrata de deducción definitiva [...] y practicará la consiguiente regularización» | correcto | — |
| 45 | `c45 = c29 + c31 + c33 + c35 + c37 + c39 + c41 + c42 + c43 + c44` | Formulario: «Total a deducir (29 + 31 + 33 + 35 + 37 + 39 + 41 + 42 + 43 + 44)»; diseño [45] | correcto | — |
| 46 | `c46 = c27 − c45` | Formulario: «Resultado régimen general (27 - 45)»; diseño [46] | correcto | — |
| 58 | «resultado del régimen simplificado», recibido como dato | instr.: «58 = 54 - 57» | correcto | — |
| 64 | `c64 = c46 + c58 + c76` | Formulario: «Suma de resultados (46 + 58 + 76)»; diseño [64] | correcto | — |
| 65 | porcentaje del volumen de operaciones en territorio común, 100 % por defecto (10000 pb) | instr.: «Los demás sujetos pasivos consignarán en esta casilla el 100%» | correcto | — |
| 66 | `c66 = c64 × c65 / 10000` | instr.: «El importe de esta casilla coincidirá con el de la casilla 64, excepto [...] en cuyo caso [...] 66 = 64 x 65» | correcto | — |
| 67 (inexistente) | «no se formaliza porque el impreso vigente no la usa»; la compensación se reparte entre 110, 78 y 87 (l. 111-121) | El diseño e26 no tiene [67] (la numeración salta de [66] a [68]) y el formulario tampoco la imprime | correcto | — |
| 76 | cuotas del art. 80.Cinco.5.ª LIVA, como dato | instr. 76; LIVA 80.Cinco.5.ª (rectificación de deducciones del destinatario) | correcto | — |
| 77 | IVA a la importación liquidado por la Aduana (art. 74.1 RIVA), como dato | instr. 77: «Solamente podrá cumplimentarse esta casilla cuando se cumplan los requisitos establecidos en el artículo 74.1 del Reglamento»; RIVA 74.1.a) | correcto | — |
| 110 | campo `c110` más el auxiliar `casilla110 anteriores anio delPeriodo` = saldos en plazo **+ lo que aporta el período** (l. 320-321, 623-633) | instr. 110: «se hará constar [...] el importe de las cuotas a compensar **procedentes de períodos anteriores**»; 87: «En ningún caso se incluirá en esta casilla el importe [...] generado en el periodo objeto de la autoliquidación» | error (E2) | quitar el parámetro `delPeriodo` del auxiliar (o renombrarlo `casilla110DelPeriodoSiguiente`) |
| 78 | campo libre, limitado a la 110 por `regla303Compensacion` | instr. 78: «el importe de las cuotas a compensar procedentes de períodos anteriores que se apliquen en el periodo» | correcto | — (ver D6) |
| 87 | `c87 = c110 − c78` | Formulario: «Cuotas a compensar de periodos previos pendientes para periodos posteriores (110 - 78)»; instr.: «debe ser igual la diferencia entre [...] la casilla 110 y [...] la 78» | correcto | — |
| 68 | regularización anual del Concierto y del Convenio, última autoliquidación | instr. 68: «En la última autoliquidación del año (la del período 4T o mes 12) [...]» | correcto | — |
| 108 | «rectificación por discrepancia de criterio administrativo del art. 74 bis RIVA» | instr. 108: solo cuando «la rectificación no pueda realizarse a través del resto de casillas», y la discrepancia «no es equivalente» a la vulneración de norma de rango superior del art. 74 bis.1 RIVA (cuyos motivos fija el art. 74 bis.3) | dudoso (D1) | citar art. 74 bis.3 RIVA e instrucciones, y añadir el requisito |
| 69 | `c69 = c66 + c77 − c78 + c68 + c108` | Formulario: «Resultado de la autoliquidación (66 + 77 - 78 + 68 + 108)»; diseño [69] | correcto | — (rótulo, D5) |
| 70 | resultado a ingresar de la autoliquidación anterior | instr. 70: «Resultado a ingresar correspondiente a la anterior autoliquidación [...] Se cumplimentará exclusivamente en el supuesto de autoliquidación rectificativa» | correcto | — |
| 109 | devoluciones acordadas por la AEAT en la autoliquidación que se rectifica | instr. 109 | correcto | — |
| 71 | `c71 = c69 − c70 + c109` (l. 338, 391, 437) | Hasta 1T de 2026: «Resultado (69 - 70 + 109)». Desde 2T de 2026, anexo III de la Orden HAC/27/2026 y diseño e26 [71]: «Resultado ( [69] - [70] + [109] - [112] )» | error (E1) | añadir `c112` y el sumando `− c112`, o fechar el módulo en el modelo de 2025 |
| 111 | no existe ni en la estructura ni en «No formalizado» | Diseño e26: «Rectificativa - Rectificación - Importe [111]»; instrucciones 2026, «(9) 111. Rectificación» | error (E4) | añadir campo `c111 : Saldo` (caja de pago, no sumando de la 71) o declararla no formalizada |
| 112 | no existe | Anexo III de la Orden HAC/27/2026 y diseño e26 [112]: «Pago a cuenta de entregas de gasolinas, gasóleos y biocarburantes posteriores a la ultimación del régimen de depósito distinto del aduanero atribuible a la Administración del Estado» | error (E1) | añadir campo `c112 : Saldo` |

## Casillas del impreso que el módulo no modela

| Casilla o página | Estado en el Lean | Lo que dice la orden | Veredicto |
|---|---|---|---|
| 150-152 (0 %), 153-155 (5 %), 165-167 (2 %) | declaradas no formalizadas (l. 93-96) | instr. 2025: «En las casillas 150, 151 y 152 [...] al tipo del 0 %»; instr. 2024: 153-155 «al tipo del 5 %» y 165-167 «al tipo del 2 %»; en e25/e26 los tipos 151, 154 y 166 son «Constante "00000"» | correcto, con el orden de E7 |
| 16-18, 19-21, 22-24, 156-158, 168-170 (recargo) y 25, 26 (su modificación) | declaradas no formalizadas (l. 89-90) | formulario: bloques de recargo al 0,5 %, 1,4 %, 5,2 % y 1,75 % y su modificación | correcto (la lista no distingue 19-21 del 1,4 % de 22-24 del 5,2 %) |
| 47-57 (régimen simplificado) | declaradas no formalizadas | página 2 del modelo | correcto |
| 59, 60 y 120 | **no mencionadas** (E9) | «Entregas intracomunitarias», «Exportaciones y operaciones asimiladas», «Operaciones no sujetas por reglas de localización» | error de lista: añadirlas a «No formalizado» |
| 62, 63, 74, 75 (criterio de caja) | declaradas, con la cita `[LIVA 163 bis]` (l. 97) | el régimen especial del criterio de caja está en los arts. 163 decies y siguientes; los arts. 163 bis a 163 quáter están **suprimidos** desde la Ley 28/2014 | error de cita (E3) |
| 72 y 73 | declaradas como «las de las devoluciones» (l. 98-99) | 72 es «si resulta [71] negativa consignar el importe a compensar»; 73, el importe a devolver | error (E6) |
| 122-124 | declaradas como «casillas de volumen de operaciones» (l. 98) | 122 = operaciones sujetas con inversión del sujeto pasivo; 123 y 124 = operaciones acogidas a ventanilla única | error (E5) |
| Página 4 (exonerados del 390): casillas 80 y siguientes, con 89-92 y 107 para el territorio y 125-128 para ventanilla única | **no mencionada** (E9) | diseño e26, hoja de la página 4: «Exclusivamente a cumplimentar en el último periodo por sujetos pasivos exonerados de la Declaración-resumen anual del IVA [...] Operaciones realizadas en el ejercicio» | no formalizado no declarado |
| 700-716 (grupo de entidades) | **no mencionadas** (E9) | página 5 del modelo | no formalizado no declarado |

## Hallazgos

### E1 · Casilla 112 y fórmula de la casilla 71 (modelo vigente desde el 2T de 2026)

El módulo fija `m.c71 = m.c69 - m.c70 + m.c109` (l. 391 y 437), lo escribe en el docstring de
fuentes (l. 38-39 y 44) y lo da por vigente. Es la fórmula del modelo de 2025. Desde el 2T de 2026:

- El anexo I de la Orden EHA/3786/2008 «Se sustituye por el que figura como anexo III de la Orden
  HAC/27/2026, de 22 de enero» (texto consolidado, anexo I), aplicable «por primera vez a las
  autoliquidaciones [...] correspondientes al segundo trimestre o al mes de febrero de 2026»
  (disposición final única.1 de la Orden HAC/27/2026).
- El formulario de 2026 imprime «Resultado (69 - 70 + 109 - 112)» en la casilla 71 y añade la
  casilla 112, «Pago a cuenta de entregas de gasolinas, gasóleos y biocarburantes posteriores a la
  ultimación del régimen de depósito distinto del aduanero atribuible a la Administración del Estado
  (Suma de la casilla 36 de todos los modelos 319 correspondientes a entregas incluidas en esta
  autoliquidación)». El diseño de registro `DR303e26` lo confirma: «Resultado ( [69] - [70] + [109] -
  [112] ) [71]» y el campo [112] «15 enteros y 2 decimales».
- Las instrucciones de la AEAT 02-12/2T-4T de 2026 describen la 112 y las reglas de las casillas 70 y
  109 en función de «la casilla 69 menos la casilla 112», pero su párrafo de la 71 sigue diciendo
  «71 = 69 - 70 + 109». Es una incoherencia de la propia AEAT; prevalece el modelo aprobado por la
  Orden, que es el que se firma.

Corrección propuesta (aditiva, sin tocar el modelo de 2025 si se prefiere fecharlo):

```lean
  /-- [303.112] Pago a cuenta de entregas de gasolinas, gasóleos y biocarburantes posteriores a la
  ultimación del régimen de depósito distinto del aduanero atribuible a la Administración del Estado:
  la suma de la casilla 36 de los modelos 319 del período (Orden HAC/27/2026, anexo III). -/
  c112 : Saldo := 0
```

y, en `regla303Liquidacion` y en `Modelo303.cerrar`:

```lean
        m.c71 = m.c69 - m.c70 + m.c109 - m.c112
```

con un `example` nuevo (`trimestreRectificativo` con `c112 := euros 20` da `c71 = euros 544`) y la
nota de versión en el docstring: la 112 nace con la Orden HAC/27/2026 y solo se consigna desde el
2T de 2026.

### E2 · `casilla110` suma el saldo del propio período

```lean
def casilla110 (anteriores : List SaldoACompensar) (anioDeLaLiquidacion : Nat)
    (delPeriodo : Centimos) : Centimos :=
  saldosCompensables anteriores anioDeLaLiquidacion + delPeriodo
```

El docstring dice «Casilla 110: las cuotas a compensar de los períodos anteriores que siguen en plazo
de los cuatro años, más lo que el propio período aporta» (l. 623-624). Las instrucciones definen la
110 como las cuotas «procedentes de períodos anteriores» y prohíben expresamente que el saldo del
período entre en la 87; sumarlo a la 110 lo mete por la puerta de atrás: con `c110` inflado, el
cuadre `c87 = c110 − c78` devuelve en la 87 el saldo del propio período, justo lo que la instrucción
excluye. El propio módulo lo dice dos veces más abajo: `casilla87_noRecogeElSaldoDelPeriodo`
(l. 648-654) prueba que la 87 no lleva el saldo del período, y `casilla110` lo lleva a la 110.

Corrección propuesta: quitar el parámetro y dejar la función en lo que la casilla es; si se quería
modelar la 110 del período siguiente, separarla con nombre propio.

```lean
/-- [303.110] [LIVA 99.Cinco] Cuotas a compensar pendientes de períodos anteriores que siguen en
plazo de los cuatro años. No incluye el exceso que genere la liquidación de este período. -/
def casilla110 (anteriores : List SaldoACompensar) (anioDeLaLiquidacion : Nat) : Centimos :=
  saldosCompensables anteriores anioDeLaLiquidacion

/-- [303.110] [303.87] La 110 del período siguiente es la 87 de este más el exceso que el período
genera. -/
def casilla110DelPeriodoSiguiente (anteriores : List SaldoACompensar) (anio : Nat)
    (delPeriodo : Centimos) : Centimos :=
  casilla110 anteriores anio + delPeriodo
```

### E3 · Cita `[LIVA 163 bis]` para el régimen especial del criterio de caja

En la lista de «No formalizado» (l. 97): «El régimen especial del criterio de caja ([LIVA 163 bis] y
siguientes, casillas 62, 63, 74 y 75)». El texto consolidado de la LIVA dice, en el título IX,
capítulo VIII: «Artículos 163 bis a 163 quáter. (Suprimidos) [...] Se suprimen por el art. 1.35 de la
Ley 28/2014» (`fuentes/es/BOE-A-1992-28740.md`, l. 5637-5647). El criterio de caja está en el capítulo
X y empieza en el art. 163 decies («Requisitos subjetivos de aplicación»), con el 163 undecies
(«Condiciones para la aplicación»), que es el que cita el propio formulario en la casilla de
identificación («art. 163 undecies LIVA»).

Corrección: `[LIVA 163 decies]` y siguientes.

### E4 · Falta la casilla 111

Ni está en `Modelo303` ni figura en «No formalizado». Es la caja «(9) Rectificación - Importe» de la
autoliquidación rectificativa (diseño e26: «Rectificativa - Rectificación - Importe [111]») y las
instrucciones de 2026 le dedican su apartado «(9) 111. Rectificación»: «tiene por objeto reflejar la
parte del resultado negativo de una autoliquidación rectificativa que corresponde al resultado
positivo de la autoliquidación rectificada, esté ingresado o no». No es sumando de la 71, de modo
que el cuadre actual no se rompe; lo que falta es la casilla. Corrección: añadir `c111 : Saldo := 0`
a la estructura (con su docstring) o, si se prefiere no modelarla, citarla en «No formalizado» como
caja de pago de la rectificativa.

### E5 · [303.122] a [303.124] no son casillas de volumen de operaciones

«[...] las casillas de volumen de operaciones ([303.122] a [303.124] entre ellas)» (l. 98). Las
instrucciones de 2026 definen la 122 como «Operaciones sujetas con inversión del sujeto pasivo», la
123 como «Operaciones no sujetas por reglas de localización acogidas a los regímenes especiales de
ventanilla única» y la 124 como «Operaciones sujetas y acogidas a los regímenes especiales de
ventanilla única». El volumen de operaciones del impreso es la página 4 (exonerados del 390),
casillas 80 y siguientes («Operaciones realizadas en el ejercicio»), que el módulo no menciona.
Corrección: describirlas por lo que son y añadir la página 4 a la lista.

### E6 · La casilla 72 no es una devolución

«las de las devoluciones ([303.72] y [303.73])» (l. 98-99). El formulario rotula la 72 dentro del
apartado «Compensación (6)»: «Si resulta [71] negativa consignar el importe a compensar»; la
devolución es la 73, en el apartado «Devolución (8)». Corrección: «las cajas de pago de la 72
(importe a compensar) y de la 73 (importe a devolver)».

### E7 · El orden de los bloques del 0, el 5 y el 2 por ciento

«Los bloques de los tipos del 0, el 2 y el 5 por ciento ([303.150] a [303.152], [303.153] a
[303.155] y [303.165] a [303.167])» (l. 93-94). Los rangos son correctos pero el orden no: 150-152 es
el 0 %, 153-155 el 5 % y 165-167 el 2 %. Lo dicen las instrucciones del modelo 303 de 2024 (09-12 y
3T-4T): «En las casillas 165, 166 y 167 se harán constar las bases imponibles gravadas al tipo del 2 %
y las cuotas resultantes» y «en las casillas 153, 154 y 155 se harán constar las bases imponibles
gravadas al tipo del 5 %». La misma lista, en la simplificación de la 27 (l. 144-146), está bien ordenada: «152, 155 y 167 de los tipos del 0, el 5 y el 2 por ciento». Corrección: poner
«del 0, el 5 y el 2 por ciento» en la lista de «No formalizado».

### E8 · Fuente desactualizada

El docstring de fuentes dice «en la redacción vigente tras la Orden HAC/819/2024» (l. 24-27) y cita
las instrucciones «01-1T de 2026» con las fórmulas sin la 112 (l. 36-39). Falta la Orden HAC/27/2026,
de 22 de enero (`BOE-A-2026-1761`), que sustituye el anexo I, y falta el diseño de registro
(`DR303e25`/`DR303e26`), que es donde constan los tipos constantes de las casillas 02, 05 y 08 y la
fórmula impresa de cada total. Corrección: actualizar el bloque de fuentes y fechar cada fórmula
(2025 frente a 2026).

## Dudas

**D1 · Casilla 108.** El campo dice «Rectificación por discrepancia de criterio administrativo del
art. 74 bis RIVA» (l. 329-330). El art. 74 bis.1 RIVA regula la rectificativa y el 74 bis.3 remite a
la Orden los «motivos de rectificación»; la instrucción añade dos precisiones que el docstring no
recoge: la 108 solo se cumplimenta «cuando además la rectificación no pueda realizarse a través del
resto de casillas», y la discrepancia de criterio administrativo no equivale a la vulneración de
norma de rango superior del art. 74 bis.1, párrafo segundo. Corrección: citar `[RIVA 74 bis.3]` con
las instrucciones y añadir el requisito.

**D2 · Los tipos de las casillas 02, 05 y 08.** `regla303Devengado` exige 400, 1000 y 2100 siempre.
El diseño de registro los da como constantes («Constante "00400". Nota 7», etc.), pero la nota 7
dice: «Todos los campos referenciados con la Nota 7, en el caso de tributación exclusivamente a una
Administración Foral, se podrán cumplimentar con el valor "00000"». Las instrucciones 01-1T de 2026
admiten ese trámite («Si se marca esta opción solo será posible la cumplimentación de la casilla 77
[...], las casillas de resultado y [...] las de rectificativa»). Un 303 foral de ese tipo no cuadra
con el módulo. Corrección: exponerlo en `Criterios` o documentarlo como limitación del alcance.

**D3 · Redondeo.** El docstring dice «división entera truncada» (l. 136-137). En Lean 4, `/` sobre
`Int` es división euclídea y redondea hacia −∞: comprobado con el propio toolchain, `(-1 : Int) /
10000 = -1` y `(-10001 : Int) * 5000 / 10000 = -5001` (truncación daría 0 y −5000). Afecta a la 03,
06 y 09 si se consigna una base negativa y a la 66 cuando `c65 < 10000` y `c64` es negativo. No he
encontrado regla publicada de redondeo del 303 distinta del art. 11 de la Ley 46/1998, que redondea
al céntimo más próximo. Corrección: decirlo así en la simplificación o truncar hacia cero.

**D4 · Casilla 14.** Ver la tabla. Las instrucciones añaden «cualquier otra modificación de bases y
cuotas», que la descripción del campo no recoge.

**D5 · Rótulos de la 69 y la 71.** El módulo llama a la 69 «Resultado» y a la 71 «Resultado de la
liquidación», que es como las rotulan las instrucciones. El formulario las rotula al revés:
«Resultado de la autoliquidación (66 + 77 - 78 + 68 + 108) ... 69» y «Resultado (69 - 70 + 109) ...
71». No es un error del módulo, pero conviene una nota para quien contraste con el PDF.

**D6 · La 78 y el resultado del período.** `Modelo303.cerrar` limita la 78 a la 110 (l. 434) y lo
declara como simplificación (l. 154-163). El impreso no imprime tope por el resultado positivo del
período; la instrucción solo dice que la 78 son las cuotas «que se apliquen en el periodo». No he
encontrado validación publicada que impida aplicar más de lo que da el período. Queda como está,
pero conviene decirlo: aplicar de más convierte el exceso en saldo a favor del período.

## Lo que no he podido verificar

- **Las validaciones aritméticas de la AEAT.** El diseño de registro trae una columna «Validación»
  que en los campos de importe que he recorrido está vacía; las reglas del tipo `c03 = c01 × c02` no se publican
  como validación, sino que se deducen del tipo constante y de las columnas «Base / Tipo % / Cuota»
  del formulario. No he encontrado documento oficial con la lista de validaciones del 303.
- **La regla de redondeo del impreso.** El formulario imprime dos decimales; no he encontrado la
  norma que fija cómo redondea la AEAT cada casilla (solo el art. 11 de la Ley 46/1998, general).
- **La página 4 y las casillas 700-716**, más allá de su existencia y de su encabezado en el diseño
  e26: no las he recorrido campo por campo porque el módulo no las toca.
- **El alcance de la 108** cuando convive con la 111 y con segundas rectificativas: las instrucciones
  remiten a sus ejemplos anexos, que no he consultado.

## Relación con la auditoría anterior

`revision/cobertura/s1.md` §3 ya había auditado este módulo contra las instrucciones de 2025 y había
señalado la casilla 111 (C01), las 122-124 (C02), `casilla110` (C05/D12) y la cita del 74 bis (C06).
Este informe los confirma contra el texto consolidado y añade lo que entonces no existía: el modelo
de 2026 (Orden HAC/27/2026), la casilla 112 y la fórmula de la 71 con `− 112`, la nota 7 del diseño
de registro sobre los tipos forales y la comprobación de que los arts. 163 bis a 163 quáter están
suprimidos (no solo «mal citados»). También corrige dos lecturas de aquel informe: el rótulo de las
casillas 69/71 no es un error del módulo (sigue a las instrucciones; es el formulario el que rotula
al revés) y los bloques del 5 % y del 2 % no pueden usarse en el modelo vigente porque sus tipos son
constantes `00000` en el diseño e25 y e26.

## Comprobación del código

- `lake build LeyEspanola.AEAT.CasillasModelo303Y130` → «Build completed successfully (21 jobs)», sin
  avisos. El módulo compila tal cual; nada de lo que aquí se propone está aplicado.
- La comprobación de la división de `Int` se hizo con `lake env lean` sobre un fichero de usar y
  tirar fuera del repositorio.
- No se ha ejecutado `pipeline/ejecutar.sh` ni se han tocado los tests de `scripts/`.
