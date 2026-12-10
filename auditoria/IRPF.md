# Auditoría jurídica de la formalización de la Ley 35/2006, del IRPF

Generado por `scripts/auditoria.py` a partir de los docstrings del código Lean. No editar a
mano: se corrige en el código y se regenera.

Cada entrada es una decisión que el texto de la Ley no zanja por sí solo:

- **Criterio**: bifurcación parametrizada en una estructura `Criterios`; la formalización
  admite las dos lecturas y los teoremas dicen de cuál dependen.
- **Interpretación**: lectura fijada en el código.
- **Simplificación**: parte del precepto que se deja fuera o se modela de forma más pobre.
- **Duda**: cuestión abierta que se ha dejado anotada.
- **Laguna**: hueco del propio texto legal (algo que la ley no resuelve y que remite a la
  práctica o al reglamento sin fijarlo).
- **Fricción**: términos parecidos que cubren conjuntos distintos de artículos (p. ej.
  «rendimientos del trabajo» en los arts. 17 y 42.2).

Total: 312 (66 criterios, 115 interpretaciones, 103 simplificaciones, 2 dudas, 10 lagunas, 16 fricciones). Sin caso concreto: 0. Sin fuente que la respalde: 0.

Fuentes de contraste admitidas: el texto consolidado del BOE de la Ley 35/2006 y del Reglamento del IRPF (RD 439/2007, `fuentes/es/`), la Ley General Tributaria (Ley 58/2003), las leyes que la ley cita (planes y fondos de pensiones, LAU, Ley 12/2023…) y la doctrina administrativa y judicial asentada; las respuestas de la IA de Legálitas se usan como objeción, nunca como fuente.

## Niveles de garantía

Qué respalda cada afirmación de la formalización, de más a menos fuerte.

### (a) Probado por el kernel de Lean

Estado de `lake build`: compila. Teoremas: 1799. Casos (`example`): 3807.
Cada uno lo ha comprobado el kernel de Lean; sin `sorry`, `axiom` propios ni
`native_decide` (lo vigila el nivel b), su corrección depende solo del kernel y de que
las definiciones digan lo que dice el texto, que es lo que vigila el nivel c.

<details><summary>Por módulo</summary>

| Módulo | Teoremas | Casos |
|---|---|---|
| `LeyEspanola/IRPF/ActividadesEconomicas.lean` | 80 | 184 |
| `LeyEspanola/IRPF/ArrendamientoDetallado.lean` | 19 | 98 |
| `LeyEspanola/IRPF/BaseImponibleYLiquidable.lean` | 86 | 160 |
| `LeyEspanola/IRPF/CapitalInmobiliario.lean` | 34 | 153 |
| `LeyEspanola/IRPF/CapitalMobiliario.lean` | 77 | 195 |
| `LeyEspanola/IRPF/CuotaYEscalas.lean` | 98 | 117 |
| `LeyEspanola/IRPF/Deducciones.lean` | 87 | 227 |
| `LeyEspanola/IRPF/Disposiciones.lean` | 29 | 85 |
| `LeyEspanola/IRPF/Exenciones.lean` | 56 | 127 |
| `LeyEspanola/IRPF/FIFOValoresYCripto.lean` | 56 | 105 |
| `LeyEspanola/IRPF/GananciasPatrimoniales.lean` | 81 | 152 |
| `LeyEspanola/IRPF/Gestion.lean` | 98 | 267 |
| `LeyEspanola/IRPF/HechoImponible.lean` | 81 | 152 |
| `LeyEspanola/IRPF/HerenciasYTransmisionesComplejas.lean` | 45 | 72 |
| `LeyEspanola/IRPF/ImputacionTemporal.lean` | 72 | 104 |
| `LeyEspanola/IRPF/Liquidacion.lean` | 25 | 81 |
| `LeyEspanola/IRPF/LiquidacionAutonomo.lean` | 36 | 87 |
| `LeyEspanola/IRPF/Minimos.lean` | 95 | 178 |
| `LeyEspanola/IRPF/PagosACuenta.lean` | 89 | 169 |
| `LeyEspanola/IRPF/RegimenesInternacionales.lean` | 154 | 118 |
| `LeyEspanola/IRPF/RegimenesTransitorios.lean` | 71 | 86 |
| `LeyEspanola/IRPF/ReglamentoIRPF.lean` | 104 | 329 |
| `LeyEspanola/IRPF/Remisiones.lean` | 11 | 0 |
| `LeyEspanola/IRPF/RendimientosTrabajo.lean` | 24 | 111 |
| `LeyEspanola/IRPF/RentasEnEspecie.lean` | 58 | 113 |
| `LeyEspanola/IRPF/Tipos.lean` | 4 | 18 |
| `LeyEspanola/IRPF/TributacionConjunta.lean` | 38 | 50 |
| `LeyEspanola/IRPF/ValoracionYLoterias.lean` | 55 | 71 |
| `LeyEspanola/IRPF.lean` | 0 | 0 |
| `LeyEspanola/Pruebas/AdversarialesIRPF.lean` | 36 | 198 |

</details>

### (b) Comprobación mecánica (scripts)

- **Cobertura de citas**, separando lo que tiene formalización ejecutable de lo que solo se cita como «no formalizado» (`scripts/norma.py cobertura`): Apartados citados: 641/641 (100 %); formalizados ejecutables: 290/641 (45 %); citados como no formalizado: 351/641 (55 %)
- **Atajos prohibidos** (`sorry`, `axiom`, `native_decide`…): ninguno
- **Huellas del texto** (`scripts/norma.py desfase`, manifiesto en `fuentes/manifiesto/`): Sin desfase: los 641 apartados coinciden con el manifiesto
- **Remisiones sin tipar** (`-- ENLACE`): 0

### (c) Revisión interpretativa (lectura humana o de modelo, contrastada con fuentes)

- Decisiones interpretativas en el código: 312; con fuente verificable: 312; sin ella: 0.
- Contraste con la IA de Legálitas (`revision/contraste-legalitas-irpf.md`, sin abogados humanos: sirve de objeción, no de fuente): corregir 17, mantener 3.

## Lagunas procedimentales detectadas al formalizar

- [LIRPF 9] — * El art. 9.A.3.a).2.º dispone que, «si en un mismo día se produjeran ambas circunstancias, la cuantía aplicable será la que corresponda según el mayor número de vuelos realizados», sin decir qué cuantía rige cuando el número de vuelos en España y al extranjero coincide. Se adopta la del territorio español, por ser la que el precepto hace aplicable cuando no hay un mayor número de vuelos al extranjero. Caso: un piloto con un vuelo en España y otro al extranjero el mismo día aplica 36,06 euros; con dos vuelos al extranjero y uno en España aplica 66,11 euros. (`LeyEspanola/IRPF/ReglamentoIRPF.lean:3`)
- [LIRPF 9] — el precepto no resuelve el empate; se adopta el territorio español, porque la cuantía del extranjero exige un mayor número de vuelos. Caso: un vuelo en cada territorio aplica 36,06 euros y dos al extranjero frente a uno en España aplican 66,11 euros. (`LeyEspanola/IRPF/ReglamentoIRPF.lean:489`)
- [LIRPF 11] — * Ni la DA 33.2 ni la DA 33.3 dicen cómo se redondea la reducción proporcional de la cuantía exenta ni el prorrateo entre cotitulares cuando la división no es exacta. Se trunca al céntimo, que es la convención del módulo y nunca aumenta la exención. Caso: premio de 100.000 € de titularidad compartida entre 3 cotitulares iguales: cada uno prorratea 13.333,33 € y la suma de las cuantías exentas queda un céntimo por debajo de 40.000 €. (`LeyEspanola/IRPF/ValoracionYLoterias.lean:3`)
- [LIRPF 25.3] [LIRPF 18] — * La edad de 70 años exactos queda sin porcentaje en la tabla del art. 25.3.a).2.º: el texto salta de «entre 66 y 69 años» a «más de 70 años». El valor por defecto del criterio (`Criterios.edad70AplicaOcho := true`) la resuelve aplicando el 8 %, que es lo que hace el Manual práctico de Renta de la AEAT; la lectura literal sigue disponible con `Criterios.edad70AplicaOcho := false` y `porcentajeVitaliciaLiteral`, y entonces esa edad se queda sin porcentaje, de modo que la elección entre ambas cambia el resultado del módulo. Caso: renta vitalicia inmediata de 100.000 euros constituida a los 70 años exactos: con el criterio por defecto el porcentaje es el 8 % (8.000 euros de renta anual) y con la lectura literal la tabla no le da ninguno. (`LeyEspanola/IRPF/CapitalMobiliario.lean:3`)
- [LIRPF 32.2] — el art. 32.2.4.º prohíbe que el saldo de las reducciones del apartado 2 sea negativo, pero no dice qué ocurre con el exceso de la reducción cuando el rendimiento neto es menor, ni si ese exceso puede aplicarse en el ejercicio siguiente. El flujo acota la reducción al rendimiento neto positivo, que es la lectura que el texto permite, y pierde el exceso. Caso: rendimiento neto de 1.500 euros y reducción de 2.000: se reducen 1.500 y los 500 restantes no aparecen en ningún ejercicio posterior. (`LeyEspanola/IRPF/LiquidacionAutonomo.lean:10`)
- [LIRPF 48] [LIRPF 50.3] — el art. 48 no dice qué ocurre si el compartimento a) es negativo y el b) también; el modelo deja la base imponible general negativa y la conduce al art. 50.3, que es la única regla de compensación de bases negativas que el texto da. Caso: a) = -1.000 y b) = -500 euros dan base imponible general de -1.000 euros, porque el b) negativo sólo puede compensarse con un a) positivo, y base liquidable general de -1.000, compensable en los cuatro años siguientes. (`LeyEspanola/IRPF/BaseImponibleYLiquidable.lean:3`)
- [LIRPF 56.2] [LIRPF 63.1] — el art. 56.2 imputa el mínimo personal y familiar a las dos bases liquidables y no dice qué ocurre con la parte que excede de las dos. `Minimos.parteSinBase` la mide y el flujo la expone en `Liquidacion.minimoSinBase`, pero no la traslada a ningún sitio: no reduce la cuota de los ejercicios siguientes ni la de este, y el texto tampoco lo manda. El efecto práctico coincide con el texto —el contribuyente no paga nada—, pero el modelo no puede afirmar que esa parte esté «consumida». Caso: base liquidable general de 1.698 euros, base del ahorro de 1.000 y mínimo de 5.550. Las dos cuotas íntegras son 0 y `minimoSinBase` es 2.852 euros, que no vuelven a aparecer en ningún paso posterior. (`LeyEspanola/IRPF/Liquidacion.lean:12`)
- [LIRPF 56.2] [LIRPF 63.1] — el art. 56.2 imputa el mínimo personal y familiar a las dos bases liquidables y no dice qué ocurre con la parte que excede de las dos. `Minimos.parteSinBase` la mide y el flujo la expone en `LiquidacionAutonomo.minimoSinBase`, pero no la traslada a ningún sitio: no reduce la cuota de los ejercicios siguientes ni la de este, y el texto tampoco lo manda. Caso: un autónomo con base liquidable general de 1.698 euros, base del ahorro de 1.000 y mínimo de 5.550: las dos cuotas íntegras son 0 y `minimoSinBase` es 2.852 euros, que no vuelven a aparecer en ningún paso posterior. (`LeyEspanola/IRPF/LiquidacionAutonomo.lean:10`)
- [LIRPF 56.2] — el art. 56.2 imputa a la base del ahorro «el resto» del mínimo sin decir qué ocurre si ese resto excede la propia base del ahorro; el modelo no inventa un destino para esa parte, solo la mide. Caso: base general 0, base del ahorro 1.000 euros y mínimo 5.550: 4.550 euros quedan sin base a la que imputarse. (`LeyEspanola/IRPF/Minimos.lean:528`)
- [LIRPF 64] [LIRPF 64.1] [LIRPF 57.2] — * Los arts. 64 y 75 no fijan un importe mínimo de las anualidades ni exigen que superen el incremento de 1.980 €, de modo que la fórmula legal, aplicada con un importe muy bajo, rebaja la cuota sin que el contribuyente soporte apenas anualidad; el modelo lo resuelve con el criterio `Criterios.anualidadesRequierenImportePositivo` y no con una regla que el texto no da. Caso: un contribuyente con 30.000 euros de base liquidable general y una anualidad por alimentos de 100 euros: con el criterio por defecto la anualidad no altera la cuota, y con la lectura literal la escala se aplica por separado a los 100 euros y al resto, de modo que la cuota baja. (`LeyEspanola/IRPF/CuotaYEscalas.lean:3`)

## Fricciones de alcance entre preceptos

- [LIRPF 14.2] — el art. 14.1.b ya permite la opción para toda ayuda del Marco Nacional destinada a la primera instalación, sin exigir ese destino, de modo que la letra l) añade un supuesto y no restringe el anterior. Caso: ayuda del Marco Nacional para la primera instalación destinada a maquinaria: cabe imputarla por cuartas partes por el art. 14.1.b aunque no se destine a capital de una sociedad agrícola. (`LeyEspanola/IRPF/ImputacionTemporal.lean:1196`)
- [LIRPF 15.3] [LIRPF 50.1] [LIRPF 51] — el art. 15.3 y el art. 50.1 enumeran las reducciones de la base liquidable de forma distinta (el 15.3 habla de «dependencia y envejecimiento y pensiones compensatorias» y el 50.1 de los arts. 51, 53, 54, 55 y la disposición adicional undécima); se sigue la enumeración del art. 50.1, que es la regla de cálculo. Caso: una reducción por aportaciones a un plan de pensiones no es «de dependencia o envejecimiento», pero el art. 50.1 la incluye en la base liquidable general. (`LeyEspanola/IRPF/BaseImponibleYLiquidable.lean:3`)
- [LIRPF 31.1] [LIRPF 32.2] [LIRPF 31] [LIRPF 2.3] [LIRPF 30.1] — * Los límites del art. 31.1.3.ª.b).a´) y c) del texto consolidado de la LIRPF son 150.000, 75.000 y 150.000 euros, pero la DT 32.ª los fija en 250.000, 125.000 y 250.000 para los ejercicios 2016 a 2027. El RIRPF, en su art. 32.2, sigue redactado con las cifras legales sin actualizar. El módulo aplica la disposición transitoria, que es norma legal posterior y especial. Caso: en 2026 un contribuyente con 200.000 € de rendimientos íntegros no agrícolas no está excluido de los módulos (200.000 ≤ 250.000), mientras que con el texto del art. 31 sin la DT 32.ª sí lo estaría (200.000 > 150.000). (`LeyEspanola/IRPF/ActividadesEconomicas.lean:3`)
- [LIRPF 32.2] [LIRPF 30.2] [LIRPF 26.1] — el art. 32.2.2.º.a) declara la reducción de 2.000 euros incompatible con la regla 4.ª del art. 30.2 —el gasto de difícil justificación—, que el art. 30.2.4.ª permite en la misma modalidad simplificada. El RIRPF no resuelve el choque como prohibición sino como opción del contribuyente: el porcentaje del 5 por ciento «no resultará de aplicación … cuando el contribuyente opte por la aplicación de la reducción prevista en el artículo 26.1 de este Reglamento» (art. 30.2.ª, párrafo 2.º, que remite a la reducción del art. 32.2.1.º de la Ley). `ActividadesEconomicas` lo resuelve en `cumpleRequisitoA` con el campo `aplicaRegla4Art30_2`, que el flujo deriva del gasto efectivamente practicado, y el flujo declara la opción en `DatosActividadEconomica.optaPorLaReduccion32_2`: en la simplificada se toma el 5 por ciento o los 2.000 euros, y optar por la reducción exige además cumplir los requisitos del número 2.º del art. 32.2 ([RIRPF 26.1]). Caso: 30.000 euros de ingresos y 6.000 de gastos, con rentas no exentas por encima de 12.000. Sin optar por la reducción, el 5 por ciento da 1.200 euros de gasto, el rendimiento neto previo es 22.800 y la del número 3.º no procede; optando por la reducción, el gasto de difícil justificación es 0, el rendimiento neto previo es 24.000 y la reducción de 2.000 lo deja en 22.000, 800 euros menos. (`LeyEspanola/IRPF/LiquidacionAutonomo.lean:10`)
- [LIRPF 42.3] [LIRPF 42.2] [LIRPF 1.25] —  Caso: las primas de un seguro de enfermedad satisfechas por la empresa se valoran por su coste para el pagador conforme a la letra d) —sin perjuicio de la exención del art. 42.3.c)—, porque las letras e) y f) que la letra d) invoca no figuran en el apartado 2. (`LeyEspanola/IRPF/RentasEnEspecie.lean:3`)
- [LIRPF 50.1] [LIRPF 63.1] [LIRPF 48] — la base liquidable general es un saldo con signo en el módulo que la calcula y un importe sin signo en el módulo que grava. `BaseImponibleYLiquidable.BaseLiquidable.general` es un `Saldo`, porque el art. 50.1 permite que la base imponible general sea negativa y que esa pérdida se compense en los cuatro ejercicios siguientes; `CuotaYEscalas.BasesLiquidables.general` es un `Centimos`, porque los arts. 63.1 y 74.1 solo aplican la escala a una base efectiva. El flujo pasa de una a otra con `partePositiva`, y solo en el paso del gravamen: la pérdida sigue guardada en `Liquidacion.baseLiquidable`. Caso: base imponible general de −1.000 euros y base del ahorro de 8.000. La base liquidable general es −1.000 euros y se conserva como tal en `baseLiquidable`; los arts. 63.1 y 74.1 la ven como 0 y el mínimo personal y familiar entero pasa a la base del ahorro. El flujo no puede, por sí solo, decidir cuánto de esa pérdida se compensa en el ejercicio siguiente. (`LeyEspanola/IRPF/Liquidacion.lean:12`)
- [LIRPF 50.1] [LIRPF 63.1] [LIRPF 48] — la base liquidable general es un saldo con signo en el módulo que la calcula y un importe sin signo en el módulo que grava. `BaseImponibleYLiquidable.BaseLiquidable.general` es un `Saldo`, porque el art. 50.1 permite que la base imponible general sea negativa y que esa pérdida se compense en los cuatro ejercicios siguientes; `CuotaYEscalas.BasesLiquidables.general` es un `Centimos`, porque los arts. 63.1 y 74.1 solo aplican la escala a una base efectiva. El flujo pasa de una a otra con `partePositiva`, y solo en el paso del gravamen: la pérdida sigue guardada en `LiquidacionAutonomo.baseLiquidable`. Caso: un autónomo en la modalidad normal con 20.000 euros de ingresos y 25.000 de gastos tiene una base imponible general de −5.000; los arts. 63.1 y 74.1 la ven como 0 y el mínimo personal y familiar entero pasa a la base del ahorro. (`LeyEspanola/IRPF/LiquidacionAutonomo.lean:10`)
- [LIRPF 56.2] [LIRPF 63.1] — el reparto del mínimo personal y familiar del art. 56.2 se calcula dos veces. `Minimos.repartoArt56` da la parte de la base general y la del ahorro sin limitar la segunda por la base del ahorro, y por eso `Minimos.parteSinBase` mide aparte lo que no encuentra base; `CuotaYEscalas.minimoEnGeneral` y `minimoEnAhorro` repiten el reparto limitando cada parte por su base liquidable, que es lo que necesitan los arts. 63.1.2.º y 74.1.2.º para calcular la cuota. Las dos versiones coinciden en la parte general (`repartoArt56_coincideConLaCuotaGeneral`) y difieren exactamente en el tope de la base del ahorro (`repartoArt56_acotaLaParteDelAhorro`). Caso: base liquidable general 0, base del ahorro 1.000 euros y mínimo 5.550. `repartoArt56` imputa 5.550 euros a la base del ahorro y `minimoEnAhorro` solo 1.000: las dos son fieles al texto y describen cosas distintas, pero solo la segunda sirve para calcular la cuota. (`LeyEspanola/IRPF/Liquidacion.lean:12`)
- [LIRPF 68] [LIRPF 68.3] [LIRPF 67.1] — las deducciones de los apartados 2, 3, 4 y 5 del art. 68 se reparten entre la cuota íntegra estatal y la autonómica, y cada módulo lo calcula por su cuenta con una regla distinta para el céntimo impar. `Deducciones.DeduccionesArt68.totalEstatal` resta del Estado `aplicarPB x 5000`, que es la mitad truncada, de modo que a la comunidad le toca la mitad redondeada al alza. `CuotaYEscalas` trae el mismo reparto en `mitadDeduccionesEstatal` y `mitadDeduccionesAutonomica`, pero con `Criterios.centimoImparDeLaMitadAlEstado := true` por defecto, que da la mitad truncada a la comunidad y la alzada al Estado: justo al revés. Encadenar los dos valores por defecto resta una vez menos el céntimo impar, y el contribuyente paga un céntimo de más. El flujo recibe la bifurcación en `Criterios.centimoImparDelArt68ALaComunidad`, que por defecto cierra el reparto (`elArt68SeRestaUnaSolaVez`); con `false` se pierde el céntimo, como demuestra `elRepartoPorDefectoPierdeElCentimoImpar`. Caso: 5 céntimos de base de donativos del art. 68.3. Con el reparto del flujo el Estado resta `aplicarPB 5 5000 = 2` y la comunidad `(5+1)/2 = 3`, y se deducen los 5. Si la cuota líquida autonómica se calcula con el criterio por defecto de `CuotaYEscalas`, la comunidad resta `5/2 = 2` y solo se deducen 4: falta un céntimo. (`LeyEspanola/IRPF/Liquidacion.lean:12`)
- [LIRPF 68] [LIRPF 68.3] [LIRPF 67.1] — las deducciones de los apartados 2 a 5 del art. 68 se reparten entre la cuota íntegra estatal y la autonómica, y cada módulo lo hace con una regla distinta para el céntimo impar. `Deducciones.DeduccionesArt68.totalEstatal` resta del Estado `aplicarPB x 5000`, que es la mitad truncada, de modo que a la comunidad le toca la mitad alzada; `CuotaYEscalas` trae el mismo reparto en `mitadDeduccionesEstatal` y `mitadDeduccionesAutonomica`, pero con `Criterios.centimoImparDeLaMitadAlEstado := true` por defecto, que da la mitad truncada a la comunidad y la alzada al Estado, justo al revés. Encadenar los dos valores por defecto resta un céntimo de menos y el contribuyente paga un céntimo de más. El flujo recibe la bifurcación en `Criterios.centimoImparDelArt68ALaComunidad`, que por defecto cierra el reparto (`elArt68SeRestaUnaSolaVez`); con `false` se pierde el céntimo (`elRepartoPorDefectoPierdeElCentimoImpar`). Caso: 5 céntimos de base de donativos del art. 68.3. Con el reparto del flujo el Estado resta `aplicarPB 5 5000 = 2` y la comunidad `(5 + 1) / 2 = 3`, y se deducen los 5; con el criterio por defecto de `CuotaYEscalas` la comunidad resta 2 y solo se deducen 4. (`LeyEspanola/IRPF/LiquidacionAutonomo.lean:10`)
- [LIRPF 68.6] [LIRPF 67.1] — * La deducción por alquiler de la vivienda habitual del art. 68.6, vigente desde 2026, se resta íntegra de la cuota íntegra estatal (art. 67.1.a), mientras que la del régimen transitorio de la DT 15.ª se rige por la redacción a 31 de diciembre de 2014, que la repartía entre las dos cuotas. Además, el art. 68.6 y la DT 15.ª son incompatibles para la misma vivienda y período. Caso: quien celebró el contrato en 2014 no puede aplicar el art. 68.6 por esa vivienda, y quien lo celebró en 2024 no puede aplicar la DT 15.ª. (`LeyEspanola/IRPF/Deducciones.lean:3`)
- [LIRPF 73] [LIRPF 62] [LIRPF 74.1] [LIRPF 76] — la escala autonómica general llega vacía por defecto. `CuotaYEscalas.EscalasAutonomicas` se declara con `general := []`, de modo que la cuota íntegra autonómica del art. 73 de un escenario que no fije la escala es cero, aunque la cuota íntegra estatal del art. 62 sea positiva. El flujo no puede rellenarla: el art. 74.1.1.º remite a las escalas aprobadas por cada comunidad conforme a la Ley 22/2009. Caso: el escenario `asalariadoSimple` con `escalas := {}` da una cuota íntegra estatal de 2.425,50 euros y una autonómica de 0, cuando la misma escala estatal aplicada como autonómica da 2.425,50 en las dos. (`LeyEspanola/IRPF/Liquidacion.lean:12`)
- [LIRPF 73] [LIRPF 74.1] [LIRPF 76] — la escala autonómica general llega vacía por defecto. `CuotaYEscalas.EscalasAutonomicas` se declara con `general := []`, de modo que la cuota íntegra autonómica del art. 73 de un escenario que no fije la escala es cero aunque la estatal sea positiva; el flujo no puede rellenarla porque el art. 74.1.1.º remite a las escalas aprobadas por cada comunidad. Caso: el escenario `profesionalSimplificada` con `escalas := {}` da una cuota íntegra autonómica de 0. (`LeyEspanola/IRPF/LiquidacionAutonomo.lean:10`)
- [LIRPF 99.5] [LIRPF 79.1] — el art. 99.5 limita qué retención es deducible y el art. 79.1.e) la resta sin mirar cómo se practicó. `PagosACuenta.retencionDeducible` aplica la elevación al íntegro del art. 99.5 y decide entre lo retenido y lo que debió retenerse según quién causó el defecto; `CuotaYEscalas.MinoracionesCuotaDiferencial` recibe el importe ya resuelto en sus campos y no llama a esa función, de modo que el encadenamiento es responsabilidad del flujo y ningún módulo lo comprueba. Caso: una paga de 3.000 euros de una Administración Pública satisfecha sin retención por error de la habilitación. El flujo debe pasar a `retencionesEIngresosACuenta` el resultado de `retencionDeducible`, que es 0; si pasa la retención que debió practicarse, 570 euros, la cuota diferencial baja en esa cuantía. (`LeyEspanola/IRPF/Liquidacion.lean:12`)
- [LIRPF DA33.2] [LIRPF DA33.7] — * [LIRPF DA33.2] [LIRPF DA33.7] La DA 33.2 exime los premios de importe «igual o inferior» a la cuantía exenta, mientras que la DA 33.7 libera de autoliquidar solo los premios de cuantía «inferior al importe exento»: un premio de exactamente 40.000 € está exento y, leído al pie de la letra, obliga a presentar autoliquidación por cuota cero si no se practicó retención. Caso: décimo de 20 € premiado con 40.000 € sin retención: la base imponible es 0 y `DebeAutoliquidar` es verdadero. (`LeyEspanola/IRPF/ValoracionYLoterias.lean:3`)
- [LIRPF DA33.7] — el apartado libera de autoliquidar los premios de cuantía «inferior» al importe exento, mientras que el apartado 2 exime los de importe «igual o inferior»; el criterio `Criterios.exentoIgualObligaAutoliquidar` parametriza ambos extremos (`true` = literal, obliga por cuota cero; `false` = no obliga). Caso: premio de 40.000 euros sin retención: con `c.exentoIgualObligaAutoliquidar = true` la obligación existe; con `false`, no. (`LeyEspanola/IRPF/ValoracionYLoterias.lean:941`)

## Remisiones a normas externas

340 remisiones (registro revisado en `fuentes/remisiones/IRPF.tsv`, tipado en `LeyEspanola/IRPF/Remisiones.lean`, con el mapa por tipo fijado por teoremas): reglamentoEjecutivo 189, textoRefundido 52, normaConcreta 50, tratado 13, leyTributaria 13, leyPresupuestos 11, normaComunitaria 6, leyOrganica 4, constitucion 2.

| Norma vigente que las desarrolla | Apartados |
|---|---|
| Real Decreto 439/2007, de 30 de marzo, por el que se aprueba el Reglamento del Impuesto sobre la Renta de las Personas Físicas y se modifica el Reglamento de Planes y Fondos de Pensiones, aprobado por Real Decreto 304/2004, de 20 de febrero (BOE-A-2007-6820) | [LIRPF 7] [LIRPF 14.1] [LIRPF 14.3] [LIRPF 16.2] [LIRPF 17.1] [LIRPF 18.2] [LIRPF 19.2] [LIRPF 23.1] [LIRPF 23.2] [LIRPF 23.3] [LIRPF 25.3] [LIRPF 26.2] [LIRPF 29.2] [LIRPF 30.1] [LIRPF 30.2] [LIRPF 31.1] [LIRPF 32.1] [LIRPF 32.2] [LIRPF 35.1] [LIRPF 37.1] [LIRPF 38.1] [LIRPF 38.2] [LIRPF 38.3] [LIRPF 42.3] [LIRPF 43.1] [LIRPF 51.3] [LIRPF 51.4] [LIRPF 51.5] [LIRPF 60.3] [LIRPF 68.2] [LIRPF 68.4] [LIRPF 81.5] [LIRPF 81bis.4] [LIRPF 90.1] [LIRPF 90.3] [LIRPF 92.8] [LIRPF 93.1] [LIRPF 93.2] [LIRPF 93.3] [LIRPF 94.1] [LIRPF 94.3] [LIRPF 95bis.2] [LIRPF 95bis.4] [LIRPF 95bis.6] [LIRPF 96.1] [LIRPF 96.2] [LIRPF 96.3] [LIRPF 97.6] [LIRPF 98.5] [LIRPF 99.2] [LIRPF 99.3] [LIRPF 99.7] [LIRPF 99.8] [LIRPF 99.10] [LIRPF 100.1] [LIRPF 100.2] [LIRPF 100.5] [LIRPF 101.1] [LIRPF 101.2] [LIRPF 101.5] [LIRPF 101.6] [LIRPF 101.11] [LIRPF 104.2] [LIRPF 104.3] [LIRPF 104.4] [LIRPF 104.5] [LIRPF 105.1] [LIRPF 105.2] [LIRPF DA3] [LIRPF DA10.4] [LIRPF DA10.5] [LIRPF DA10.6] [LIRPF DA11.2] [LIRPF DA13.1] [LIRPF DA13.2] [LIRPF DA13.3] [LIRPF DA13.4] [LIRPF DA13.5] [LIRPF DA13.6] [LIRPF DA13.7] [LIRPF DA22] [LIRPF DA26.3] [LIRPF DA26.6] [LIRPF DA31.2] [LIRPF DA35.2] [LIRPF DA35.3] [LIRPF DA42.1] [LIRPF DA42.4] [LIRPF DA45.2] [LIRPF DA47.2] [LIRPF DA47.3] [LIRPF DA56.1] [LIRPF DA56.2] [LIRPF DA57.2] [LIRPF DA58.6] [LIRPF DA64.1] [LIRPF DA67.1] [LIRPF DT19.1] [LIRPF DF2.10] [LIRPF DF2.18] [LIRPF DF2.22] [LIRPF DF3.2] [LIRPF DF3.5] [LIRPF DF3.6] [LIRPF DF5.2] [LIRPF DF5.3] [LIRPF DF5.5] [LIRPF DF5.6] |

## Decisiones por artículo


### Artículo 2

#### Interpretación · [LIRPF 2.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Disposiciones.lean:3`
- **Decisión:** la DA 37.ª exige que el inmueble se haya adquirido «a partir de la entrada en vigor del Real Decreto-Ley 18/2012», que el texto no fecha; se toma el 12 de mayo de 2012, día de su publicación en el BOE, porque los reales decretos-leyes entran en vigor el día de su publicación salvo que dispongan otra cosa.
- **Caso:** un inmueble comprado el 11 de mayo de 2012 no entra en la exención del 50 por ciento y uno comprado el 12 de mayo sí.
- **Fuente:** Real Decreto-ley 18/2012, de 11 de mayo, de medidas urgentes para la reducción del déficit público, publicado en el BOE de 12 de mayo de 2012 (https://www.boe.es/buscar/doc.php?id=BOE-A-2012-6376) y art. 2.1 del Código Civil.


### Artículo 4

#### Simplificación · [LIRPF 4.2] [LIRPF 8.2] [LIRPF 9.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/HechoImponible.lean:4`
- **Decisión:** [LIRPF 4.2] [LIRPF 8.2] [LIRPF 9.1] Las calificaciones que el texto presupone pero no enumera se reciben como datos: qué territorios están considerados como paraíso fiscal (arts. 8.2 y 9.1.a) y qué regímenes forales se encuentran en vigor (art. 4.2). La Ley no dice qué territorios son ni quién y con qué instrumento los califica, y el Reglamento del Impuesto confirma que la calificación es reglamentaria («un país o territorio calificado reglamentariamente como paraíso fiscal»), de modo que el módulo la modela como dato (`ClaseJurisdiccion`) y no como definición.
- **Caso:** dos personas trasladan su residencia al extranjero en el mismo año; si el territorio de una no está considerado como paraíso fiscal, el art. 8.2 no la retiene como contribuyente y deja de tributar en España, mientras que la otra queda sujeta cinco períodos impositivos.
- **Fuente:** arts. 4.2, 8.2 y 9.1.a LIRPF: «regímenes tributarios forales de concierto y convenio económico en vigor» y «un país o territorio considerado como paraíso fiscal», sin enumeración de territorios ni de regímenes en el texto, y art. 6, requisito 2.º, del Reglamento del Impuesto, aprobado por el Real Decreto 439/2007, de 30 de marzo (BOE-A-2007-6820), que habla del «país o territorio calificado reglamentariamente como paraíso fiscal».


### Artículo 5

#### Interpretación · [LIRPF 5] [LIRPF 28] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Deducciones.lean:3`
- **Decisión:** La DA 61.ª del texto consolidado de `fuentes/` figura con los importes de la redacción que produce efectos desde el 1 de enero de 2027 (art. 5 del Real Decreto-ley 38/2026), no con los de la redacción vigente en 2026 (art. 28 del Real Decreto-ley 5/2026): el fichero declara `last_updated: 2027-01-01`. Por eso los umbrales y la cuantía de esa deducción son parámetros (`ParametrosTrabajo`) con los valores del texto consolidado como valor por defecto, y no constantes: corregirlos no obliga a tocar ninguna definición.
- **Caso:** con los parámetros por defecto, unos rendimientos íntegros del trabajo de 23.171,89 € no dan derecho a deducción, porque el texto exige que sean inferiores a esa cifra.
- **Fuente:** LIRPF DA 61.ª y sus notas de modificación (BOE-A-2026-24120, de 17 de noviembre, con efectos desde el 1 de enero de 2027; BOE-A-2026-3810, de 17 de febrero, con efectos desde el 1 de enero de 2026).

#### Criterio · [LIRPF 5] [LIRPF 96.1] · `Criterios.prevalenciaDelTratadoDeOficio`

- **Dónde:** `LeyEspanola/IRPF/HechoImponible.lean:239`
- **Bifurcación:** Art. 5: el texto dice que la Ley «se entenderá sin perjuicio» de los tratados incorporados. Con `true` el tratado se aplica de oficio, sin necesidad de que el contribuyente lo invoque (lectura adoptada: el tratado forma parte del ordenamiento interno y vincula a la Administración); con `false` solo se aplica si el contribuyente lo invoca. Caso: una pensión pagada por otro Estado cuya potestad tributaria exclusiva atribuye el convenio al Estado de residencia. Con `true` no se somete a este Impuesto aunque el contribuyente no lo invoque; con `false` se sometería si no lo invoca. Fuente: art. 5 LIRPF (BOE-A-2006-20764) y art. 96.1 de la Constitución, formalizado en `LeyEspanola/CE/TituloIII/Tratados.lean`.
- **Lectura por defecto:** `true`
- **Caso:** una pensión pagada por otro Estado cuya potestad tributaria exclusiva atribuye el convenio al Estado de residencia. Con `true` no se somete a este Impuesto aunque el contribuyente no lo invoque; con `false` se sometería si no lo invoca.
- **Fuente:** art. 5 LIRPF (BOE-A-2006-20764) y art. 96.1 de la Constitución, formalizado en `LeyEspanola/CE/TituloIII/Tratados.lean`.

#### Simplificación · [LIRPF 5.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CapitalMobiliario.lean:3`
- **Decisión:** Las duraciones y antigüedades se reciben en años enteros, porque el texto habla de «años» sin fijar el cómputo.
- **Caso:** una prima satisfecha el 10 de enero de 2015 y una renta vitalicia constituida el 31 de diciembre de 2019 no llegan a los cinco años que exige el PIAS; constituida el 31 de diciembre de 2020, sí los superan (cinco años y once meses).
- **Fuente:** art. 5.1 del Código Civil (https://www.boe.es/buscar/act.php?id=BOE-A-1889-4763), «los plazos señalados por meses o años se computarán de fecha a fecha».

#### Simplificación · [LIRPF 5.1] [LIRPF 33.5] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/GananciasPatrimoniales.lean:3`
- **Decisión:** `fechaMasMeses` conserva el día del mes de partida y no lo ajusta cuando el mes de vencimiento no tiene ese día, de modo que puede devolver una fecha inexistente (31 de febrero): no implementa la segunda regla del art. 5.1 del Código Civil, que desplaza el vencimiento al último día del mes.
- **Caso:** `fechaMasMeses ⟨2021, 1, 31⟩ 1` da `⟨2021, 2, 31⟩` y el Código Civil da el 28 de febrero de 2021; para fechas reales la comparación no cambia, porque la fecha inexistente cae entre el último día del mes y el primero del siguiente, y por eso el plazo del art. 33.5.g) decide igual con una recompra el 28 de febrero que el 1 de marzo.
- **Fuente:** art. 5.1 del Código Civil, párrafo segundo: «cuando en el mes del vencimiento no hubiera día equivalente al inicial del cómputo, se entenderá que el plazo expira el último día del mismo mes» (https://www.boe.es/buscar/act.php?id=BOE-A-1889-4763).

#### Simplificación · [LIRPF 5.1] [LIRPF 33.5] · `def fechaMasMeses`

- **Dónde:** `LeyEspanola/IRPF/GananciasPatrimoniales.lean:244`
- **Decisión:** no ajusta el día cuando el mes de vencimiento no lo tiene (31 de febrero), de modo que puede devolver una fecha inexistente; para las fechas reales el orden no cambia, porque la fecha inexistente queda entre el último día del mes y el primero del siguiente.
- **Caso:** `fechaMasMeses ⟨2021, 1, 31⟩ 1` da `⟨2021, 2, 31⟩` en lugar del 28 de febrero de 2021, que es lo que resulta del art. 5.1, párrafo segundo, del Código Civil; la comparación del art. 33.5.g) no distingue ambos resultados, porque tanto el 28 de febrero como el 1 de marzo quedan dentro del plazo.
- **Fuente:** art. 5.1 del Código Civil: «cuando en el mes del vencimiento no hubiera día equivalente al inicial del cómputo, se entenderá que el plazo expira el último día del mismo mes» (https://www.boe.es/buscar/act.php?id=BOE-A-1889-4763).


### Artículo 6

#### Interpretación · [LIRPF 6.4] [LIRPF 2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/HechoImponible.lean:4`
- **Decisión:** El art. 6.4 se aplica como regla de no sujeción material y no como exclusión del objeto del Impuesto: la renta sujeta al Impuesto sobre Sucesiones y Donaciones sigue siendo renta en el sentido del art. 2, pero no se somete a este Impuesto.
- **Caso:** una donación de 10.000 euros recibida por un contribuyente tributa por el Impuesto sobre Sucesiones y Donaciones y no se integra en la base del IRPF, aunque sea un incremento de patrimonio.
- **Fuente:** art. 6.4 LIRPF: «No estará sujeta a este impuesto la renta que se encuentre sujeta al Impuesto sobre Sucesiones y Donaciones».


### Artículo 7

#### Simplificación · [LIRPF 7] [LIRPF 5.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Exenciones.lean:3`
- **Decisión:** Los plazos que la ley expresa en años se computan como años naturales del calendario, sin días añadidos.
- **Caso:** un Plan de Ahorro a Largo Plazo abierto en marzo de 2020 alcanza los cinco años en marzo de 2025 y sus rendimientos pueden quedar exentos en un rescate posterior a esa fecha.
- **Fuente:** art. 7.ñ LIRPF («antes de finalizar el plazo de cinco años desde su apertura») y art. 5.1 del Código Civil (los plazos fijados por años «se computarán de fecha a fecha»).

#### Simplificación · [LIRPF 7] [LIRPF 2.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Exenciones.lean:3`
- **Decisión:** El indicador público de rentas de efectos múltiples (IPREM) es un parámetro (`iprem`), porque lo fija cada año la ley de presupuestos; el módulo solo formaliza los múltiplos que la LIRPF ordena (1,5 veces, dos veces y tres veces).
- **Caso:** con un IPREM anual de 6.000 euros, el límite conjunto del art. 7.y es 9.000 euros y las ayudas de 12.000 euros dejan 3.000 euros sujetos; con un IPREM de 8.400 euros el mismo contribuyente quedaría íntegramente exento (12.600 euros de límite).
- **Fuente:** arts. 7.w, 7.y y 7.i.2 LIRPF (múltiplos del IPREM) y art. 2.2 del Real Decreto-ley 3/2004, de 25 de junio, que crea el indicador público de rentas de efectos múltiples.

#### Simplificación · [LIRPF 7] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Exenciones.lean:3`
- **Decisión:** La condición de acogimiento se modela con un único dato (`percibidaDeInstitucionPublica`) y sin distinguir la modalidad, porque el art. 7.i.1 las cubre todas por igual.
- **Caso:** un acogimiento familiar simple y uno preadoptivo retribuidos por una institución pública están ambos exentos; la misma prestación abonada por una entidad privada no lo está.
- **Fuente:** art. 7.i.1 LIRPF («sea en la modalidad simple, permanente o preadoptivo o las equivalentes previstas en los ordenamientos de las Comunidades Autónomas»).

#### Simplificación · [LIRPF 7] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Exenciones.lean:3`
- **Decisión:** Las finalidades típicas de las ayudas del art. 7.y.1 (riesgo de exclusión social, emergencia social, vivienda, alimentación, escolarización y demás necesidades básicas) no se modelan una a una: se supone que la ayuda cumple su finalidad legal y se formaliza el límite conjunto.
- **Caso:** una ayuda de comedor escolar de una entidad local para un menor sin recursos entra en el límite conjunto de 1,5 veces el IPREM; una subvención a una empresa no es ayuda asistencial y no se computa aquí.
- **Fuente:** art. 7.y.1 LIRPF (enumeración de finalidades).

#### Simplificación · [LIRPF 7] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Exenciones.lean:3`
- **Decisión:** [LIRPF 7.p] El campo `importe` de un rendimiento de trabajo en el extranjero no es el salario anual, sino las retribuciones devengadas durante los días efectivamente trabajados en el extranjero, que es la magnitud sobre la que el precepto aplica el tope de 60.100 euros; el reparto proporcional de la parte no específica que ordena el art. 6.2 del Reglamento del IRPF se supone ya hecho al rellenar ese dato.
- **Caso:** un contribuyente con 120.000 euros anuales que trabaja 100 días en el extranjero y 265 en España: tomando el salario anual, la exención llega al tope de 60.100 euros; tomando lo devengado en el extranjero —100/365 de 120.000, unos 32.877 euros—, la exención es de esos 32.877 euros y deja sujeto el resto.
- **Fuente:** art. 7.p LIRPF («La exención se aplicará a las retribuciones devengadas durante los días de estancia en el extranjero, con el límite máximo de 60.100 euros anuales») y art. 6.2 del Real Decreto 439/2007, de 30 de marzo (`fuentes/es/BOE-A-2007-6820.md`: «deberán tomarse en consideración los días que efectivamente el trabajador ha estado desplazado en el extranjero, así como las retribuciones específicas correspondientes a los servicios prestados en el extranjero»).

#### Interpretación · [LIRPF 7] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Exenciones.lean:3`
- **Decisión:** [LIRPF 7.y] El párrafo primero enumera el Ingreso Mínimo Vital, las rentas mínimas de inserción y «las demás ayudas» y cierra con «hasta un importe máximo anual conjunto de 1,5 veces» el IPREM; la lectura literal (adoptada) somete las tres clases al límite conjunto, y la alternativa lo reserva a las rentas mínimas y demás ayudas.
- **Caso:** con IPREM de 6.000 euros, un contribuyente que percibe 8.000 euros de Ingreso Mínimo Vital y 4.000 de renta mínima de inserción tiene 9.000 euros exentos con la lectura literal y 12.000 con la alternativa.
- **Fuente:** art. 7.y.1 LIRPF, texto consolidado de `fuentes/es/BOE-A-2006-20764.md`; el Reglamento del impuesto (Real Decreto 439/2007) no desarrolla este apartado.

#### Interpretación · [LIRPF 7] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Exenciones.lean:3`
- **Decisión:** [LIRPF 7.e] El art. 1 del Reglamento del IRPF condiciona la exención a la «real efectiva desvinculación» y presume que no la hay si el trabajador vuelve a la misma empresa o a una vinculada en los tres años siguientes, «salvo prueba en contrario»; se modela esa presunción con sus dos datos y no como plazo absoluto.
- **Caso:** un trabajador indemnizado que vuelve a la empresa a los dos años no está exento salvo que acredite la desvinculación efectiva; el que vuelve a los cuatro años sí.
- **Fuente:** art. 1 del Real Decreto 439/2007, de 30 de marzo (`fuentes/es/BOE-A-2007-6820.md`), que desarrolla el art. 7.e de la Ley 35/2006.

#### Interpretación · [LIRPF 7] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Exenciones.lean:3`
- **Decisión:** [LIRPF 7.n] El párrafo segundo dice que «esta exención estará condicionada al mantenimiento de la acción o participación durante el plazo de cinco años» —o de la actividad, para el trabajador autónomo—; la lectura adoptada lo trata como requisito de la exención y la alternativa como condición posterior, de modo que la renta se declara exenta y el incumplimiento se regulariza después. La bifurcación vive en `Criterios.exencionPagoUnicoExigeMantenimiento`.
- **Caso:** prestación por desempleo de 20.000 euros en pago único aportada al capital de una sociedad laboral, con la participación transmitida a los tres años: con la lectura adoptada no hay exención en el período del cobro; con la alternativa ese período queda exento y el incumplimiento se corrige en el período en que se produce, que el precepto no determina.
- **Fuente:** art. 7.n LIRPF, párrafo segundo, texto consolidado de `fuentes/es/BOE-A-2006-20764.md`.

#### Criterio · [LIRPF 7] · `Criterios.limiteSieteYComprendeIMV`

- **Dónde:** `LeyEspanola/IRPF/Exenciones.lean:236`
- **Bifurcación:** ¿El límite conjunto de 1,5 veces el IPREM alcanza también al Ingreso Mínimo Vital? `true` = sí, porque el límite cierra la enumeración entera del párrafo primero (lectura literal, adoptada); `false` = solo alcanza a las rentas mínimas de inserción y a las demás ayudas. Caso: con IPREM de 6.000 euros, 8.000 euros de Ingreso Mínimo Vital y 4.000 de renta mínima de inserción: con `true` están exentos 9.000 euros; con `false`, 12.000. Fuente: art. 7.y.1 LIRPF, texto consolidado de `fuentes/es/BOE-A-2006-20764.md`; el Real Decreto 439/2007 no desarrolla el apartado.
- **Lectura por defecto:** `true`
- **Caso:** con IPREM de 6.000 euros, 8.000 euros de Ingreso Mínimo Vital y 4.000 de renta mínima de inserción: con `true` están exentos 9.000 euros; con `false`, 12.000.
- **Fuente:** art. 7.y.1 LIRPF, texto consolidado de `fuentes/es/BOE-A-2006-20764.md`; el Real Decreto 439/2007 no desarrolla el apartado.

#### Criterio · [LIRPF 7] · `Criterios.exencionPagoUnicoExigeMantenimiento`

- **Dónde:** `LeyEspanola/IRPF/Exenciones.lean:244`
- **Bifurcación:** ¿El mantenimiento durante cinco años es requisito de la exención o condición posterior cuyo incumplimiento obliga a regularizar? `true` = requisito (lectura adoptada: «esta exención estará condicionada al mantenimiento»); `false` = la renta se declara exenta y el incumplimiento se regulariza después. Caso: prestación por desempleo de 20.000 euros en pago único destinada al capital de una sociedad laboral, con la participación transmitida a los tres años: con `true` no hay exención; con `false` la exención se aplica y el incumplimiento se corrige después, en un período que el precepto no fija (no dice cuál es el período de regularización ni si se imputa al del incumplimiento). Fuente: art. 7.n LIRPF, párrafo segundo («esta exención estará condicionada al mantenimiento de la acción o participación durante el plazo de cinco años»).
- **Lectura por defecto:** `true`
- **Caso:** prestación por desempleo de 20.000 euros en pago único destinada al capital de una sociedad laboral, con la participación transmitida a los tres años: con `true` no hay exención; con `false` la exención se aplica y el incumplimiento se corrige después, en un período que el precepto no fija (no dice cuál es el período de regularización ni si se imputa al del incumplimiento).
- **Fuente:** art. 7.n LIRPF, párrafo segundo («esta exención estará condicionada al mantenimiento de la acción o participación durante el plazo de cinco años»).

#### Criterio · [LIRPF 7] · `Criterios.ventanaDeLaDT22IncluyeElUltimoDia`

- **Dónde:** `LeyEspanola/IRPF/RegimenesTransitorios.lean:149`
- **Bifurcación:** DT 22.ª.1: los despidos comprendidos son los producidos «desde la entrada en vigor del Real Decreto-ley 3/2012 ... y hasta el día de la entrada en vigor de la Ley, de medidas urgentes para la reforma del mercado laboral». `false` = el último día queda fuera del régimen, porque desde esa fecha rige ya la Ley 3/2012 (lectura adoptada); `true` = el día de la entrada en vigor se incluye. Caso: un despido comunicado el mismo día de la entrada en vigor de la Ley 3/2012 con reconocimiento de improcedencia: con `false` queda fuera de la DT 22.ª.1 y solo cabe el art. 7.e); con `true`, se le aplica la exención de la DT 22.ª.1. Fuente: BOE-A-2006-20764, DT 22.ª, apartado 1, y nota de la disposición final 11.2 de la Ley 3/2012, de 6 de julio, que lo añade «con efectos desde el 12 de febrero de 2012».
- **Lectura por defecto:** `false`
- **Caso:** un despido comunicado el mismo día de la entrada en vigor de la Ley 3/2012 con reconocimiento de improcedencia: con `false` queda fuera de la DT 22.ª.1 y solo cabe el art. 7.e); con `true`, se le aplica la exención de la DT 22.ª.1.
- **Fuente:** BOE-A-2006-20764, DT 22.ª, apartado 1, y nota de la disposición final 11.2 de la Ley 3/2012, de 6 de julio, que lo añade «con efectos desde el 12 de febrero de 2012».


### Artículo 8

#### Criterio · [LIRPF 8.2] · `Criterios.cuarentenaRequiereCondicionPrevia`

- **Dónde:** `LeyEspanola/IRPF/HechoImponible.lean:219`
- **Bifurcación:** Art. 8.2: el precepto dice que los nacionales españoles «no perderán la condición de contribuyentes», lo que presupone tenerla. Con `true` la cuarentena exige esa condición previa (lectura adoptada); con `false` alcanza también a quien nunca fue contribuyente. Caso: un español nacido y residente siempre en el extranjero traslada su residencia fiscal a un paraíso fiscal. Con `true` no es contribuyente por este impuesto; con `false` lo sería durante el período del cambio y los cuatro siguientes. Fuente: art. 8.2 LIRPF (BOE-A-2006-20764): «No perderán la condición de contribuyentes por este impuesto las personas físicas de nacionalidad española que acrediten su nueva residencia fiscal en un país o territorio considerado como paraíso fiscal».
- **Lectura por defecto:** `true`
- **Caso:** un español nacido y residente siempre en el extranjero traslada su residencia fiscal a un paraíso fiscal. Con `true` no es contribuyente por este impuesto; con `false` lo sería durante el período del cambio y los cuatro siguientes.
- **Fuente:** art. 8.2 LIRPF (BOE-A-2006-20764): «No perderán la condición de contribuyentes por este impuesto las personas físicas de nacionalidad española que acrediten su nueva residencia fiscal en un país o territorio considerado como paraíso fiscal».

#### Interpretación · [LIRPF 8.3] · `def Entidad.atribuyeSusRentas`

- **Dónde:** `LeyEspanola/IRPF/HechoImponible.lean:1237`
- **Decisión:** la exclusión del apartado se refiere a las sociedades civiles NO sujetas al Impuesto sobre Sociedades, de modo que la sociedad civil con objeto mercantil, sujeta a ese Impuesto, queda fuera de la atribución; la sujeción se recibe como dato, porque la fija la ley de ese Impuesto y no esta Ley.
- **Caso:** dos sociedades civiles con el mismo patrimonio arrendado; la que tiene objeto mercantil y está sujeta al Impuesto sobre Sociedades no atribuye nada a sus socios, mientras que la que no está sujeta atribuye la renta a los suyos.
- **Fuente:** art. 8.3 LIRPF (BOE-A-2006-20764): «No tendrán la consideración de contribuyente las sociedades civiles no sujetas al Impuesto sobre Sociedades...», con la nota de la propia consolidación que sitúa la redacción vigente en el art. 1.6 de la Ley 26/2014 y su entrada en vigor el 1 de enero de 2016.


### Artículo 9

#### Laguna · [LIRPF 9] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ReglamentoIRPF.lean:3`
- **Decisión:** * El art. 9.A.3.a).2.º dispone que, «si en un mismo día se produjeran ambas circunstancias, la cuantía aplicable será la que corresponda según el mayor número de vuelos realizados», sin decir qué cuantía rige cuando el número de vuelos en España y al extranjero coincide. Se adopta la del territorio español, por ser la que el precepto hace aplicable cuando no hay un mayor número de vuelos al extranjero.
- **Caso:** un piloto con un vuelo en España y otro al extranjero el mismo día aplica 36,06 euros; con dos vuelos al extranjero y uno en España aplica 66,11 euros.
- **Fuente:** art. 9.A.3.a).2.º del RD 439/2007, que no resuelve el empate (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).

#### Interpretación · [LIRPF 9] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ReglamentoIRPF.lean:3`
- **Decisión:** El art. 9.A.3.a).1.º exceptúa «los importes que se justifiquen» de estancia, y para los conductores de vehículos de transporte de mercancías por carretera añade que «no precisarán justificación en cuanto a su importe los gastos de estancia que no excedan de 15 euros diarios» (25 en el extranjero). Se interpreta que, sin justificante, solo esos conductores exceptúan hasta el límite diario, y que con justificante se exceptúa el importe acreditado sin tope; en ambos casos la estancia exige que se haya pernoctado, porque el precepto la regula en el número 1.º.
- **Caso:** un conductor con 20 euros diarios de estancia y sin factura exceptúa 15 euros al día en España; un comercial con los mismos 20 euros y sin factura no exceptúa nada.
- **Fuente:** art. 9.A.3.a).1.º del RD 439/2007 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).

#### Interpretación · [LIRPF 9] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ReglamentoIRPF.lean:3`
- **Decisión:** El art. 9.A.3.a).2.º sitúa las cuantías del personal de vuelo («36,06 euros diarios [...] o 66,11 euros diarios») dentro del número 2.º, que se abre «cuando no se haya pernoctado». Se interpreta que esas cuantías solo sustituyen a las generales en el caso sin pernocta, y que con pernocta rige el número 1.º (53,34 y 91,35 euros).
- **Caso:** un piloto con pernocta en España exceptúa 53,34 euros diarios de manutención y sin pernocta 36,06; al extranjero, 91,35 y 66,11.
- **Fuente:** art. 9.A.3.a).1.º y 2.º del RD 439/2007 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).

#### Interpretación · [LIRPF 9] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ReglamentoIRPF.lean:3`
- **Decisión:** El art. 9.A.3 excluye la dieta «cuando se trate de desplazamiento y permanencia por un período continuado superior a nueve meses» y añade que «no se descontará el tiempo de vacaciones, enfermedad u otras circunstancias que no impliquen alteración del destino». Se interpreta, de un lado, que la permanencia se mide por el tiempo transcurrido y no por el tiempo de trabajo efectivo, de modo que las vacaciones y las bajas por enfermedad no la interrumpen ni se descuentan; y, de otro, que el período es superior a nueve meses en cuanto se añade un solo día al noveno mes.
- **Caso:** un desplazamiento de nueve meses con un mes de vacaciones sigue siendo de nueve meses (no se descuenta) y todavía se exceptúa; uno de nueve meses y un día ya está sujeto a gravamen.
- **Fuente:** art. 9.A.3 del RD 439/2007, que usa «superior a nueve meses» y ordena no descontar las vacaciones ni la enfermedad (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).

#### Criterio · [LIRPF 9] · `Criterios.aplicaLaRevisionDeDietas`

- **Dónde:** `LeyEspanola/IRPF/ReglamentoIRPF.lean:288`
- **Bifurcación:** Art. 9.A.2.b) y B.1.a): ¿se aplica la cuantía de 0,19 euros por kilómetro que figura en el Reglamento o la de 0,26 euros con que la revisó la Orden HFP/792/2023? `true` = 0,26 euros (cuantía vigente, adoptada); `false` = 0,19 euros (texto consolidado del Reglamento). Caso: 100 kilómetros de desplazamiento en vehículo privado exceptúan 26 euros con `true` y 19 euros con `false`. Fuente: art. 9.A.2.b) del RD 439/2007 y art. único.1 y 2 de la Orden HFP/792/2023, de 12 de julio (https://www.boe.es/buscar/doc.php?id=BOE-A-2023-16461), que dispone que «se excluirá la cantidad que resulte de multiplicar 0,26 euros por el número de kilómetros recorridos».
- **Lectura por defecto:** `true`
- **Caso:** 100 kilómetros de desplazamiento en vehículo privado exceptúan 26 euros con `true` y 19 euros con `false`.
- **Fuente:** art. 9.A.2.b) del RD 439/2007 y art. único.1 y 2 de la Orden HFP/792/2023, de 12 de julio (https://www.boe.es/buscar/doc.php?id=BOE-A-2023-16461), que dispone que «se excluirá la cantidad que resulte de multiplicar 0,26 euros por el número de kilómetros recorridos».

#### Interpretación · [LIRPF 9] · `def estanciaExceptuada`

- **Dónde:** `LeyEspanola/IRPF/ReglamentoIRPF.lean:369`
- **Decisión:** con justificante se exceptúa el importe acreditado aunque supere la cuantía diaria del conductor, porque el precepto exceptúa «los importes que se justifiquen» y la cuantía del conductor solo suple la falta de justificación.
- **Caso:** un conductor con 40 euros justificados de estancia y pernocta exceptúa 40; sin factura, 15 al día en España; sin pernocta, nada en ninguno de los dos casos.
- **Fuente:** art. 9.A.3.a).1.º y 2.º del RD 439/2007 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).

#### Laguna · [LIRPF 9] · `def Desplazamiento.ambitoDelMayorNumeroDeVuelos`

- **Dónde:** `LeyEspanola/IRPF/ReglamentoIRPF.lean:489`
- **Decisión:** el precepto no resuelve el empate; se adopta el territorio español, porque la cuantía del extranjero exige un mayor número de vuelos.
- **Caso:** un vuelo en cada territorio aplica 36,06 euros y dos al extranjero frente a uno en España aplican 66,11 euros.
- **Fuente:** art. 9.A.3.a).2.º del RD 439/2007 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).

#### Simplificación · [LIRPF 9.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/HechoImponible.lean:4`
- **Decisión:** Los días del año natural se reciben como datos: el módulo no cuenta días entre fechas, porque el art. 9.1.a habla de «días» de permanencia y su cómputo material se hace sobre la estancia efectiva, no con meses de fecha a fecha ni con días hábiles.
- **Caso:** 184 días de presencia en España en un año natural bastan para la residencia del art. 9.1.a; 183 días exactos, no. La suma de presencia y ausencias no se limita a 365, porque el texto no fija ese tope y el umbral de 183 no depende de él.
- **Fuente:** art. 9.1.a LIRPF: «permanezca más de 183 días, durante el año natural, en territorio español».

#### Simplificación · [LIRPF 9.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/HechoImponible.lean:4`
- **Decisión:** El art. 9.1.b habla de que el núcleo o la base radiquen en España «de forma directa o indirecta». El dato `arraigoDeFormaIndirecta` recoge esa forma, pero no interviene en el cálculo: como la letra b) equipara las dos, el resultado es el mismo y solo el núcleo o la base —uno u otro— deciden.
- **Caso:** un contribuyente que solo tiene en España el interés indirecto de una sociedad a la que pertenecen sus inmuebles es residente igual que si los tuviera a su nombre; y quien no tiene ninguno de los dos no lo es por más que su arraigo sea indirecto.
- **Fuente:** art. 9.1.b LIRPF (BOE-A-2006-20764): «Que radique en España el núcleo principal o la base de sus actividades o intereses económicos, de forma directa o indirecta».

#### Interpretación · [LIRPF 9.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/HechoImponible.lean:4`
- **Decisión:** El art. 9.1.b, párrafo 2.º, se lee como criterio autónomo de residencia y no como mera regla de prueba de las letras anteriores: cuando el cónyuge no separado legalmente y los hijos menores dependientes residen habitualmente en España conforme a los criterios del apartado 1, se presume la residencia habitual del contribuyente aunque él no alcance los 183 días ni tenga aquí su núcleo de intereses, y la presunción solo cede ante prueba en contrario.
- **Caso:** un contribuyente pasa 150 días en España y mantiene su actividad profesional en el extranjero, pero su cónyuge no separado legalmente y sus dos hijos menores viven en Madrid: la presunción del párrafo 2.º le hace residente, salvo que pruebe su residencia efectiva fuera.
- **Fuente:** art. 9.1.b, párrafo 2.º, LIRPF: «Se presumirá, salvo prueba en contrario, que el contribuyente tiene su residencia habitual en territorio español cuando, de acuerdo con los criterios anteriores, resida habitualmente en España el cónyuge no separado legalmente y los hijos menores de edad que dependan de aquél».

#### Criterio · [LIRPF 9.1] · `Criterios.computaTodasLasAusencias`

- **Dónde:** `LeyEspanola/IRPF/HechoImponible.lean:208`
- **Bifurcación:** Art. 9.1.a: el precepto computa «las ausencias esporádicas». Con `false` solo las ausencias esporádicas suman días de permanencia, de modo que un traslado duradero, que no es esporádico, no suma (lectura literal, adoptada); con `true`, toda ausencia suma salvo que se acredite la residencia fiscal en otro país. Caso: un trabajador desplazado 275 días al año a Alemania y presente 90 días en España. Con `false` computa 90 días y no es residente por la letra a); con `true` computa los 365 días del año y es residente. Fuente: art. 9.1.a LIRPF (BOE-A-2006-20764): «se computarán las ausencias esporádicas, salvo que el contribuyente acredite su residencia fiscal en otro país», que cualifica de esporádicas las ausencias computables.
- **Lectura por defecto:** `false`
- **Caso:** un trabajador desplazado 275 días al año a Alemania y presente 90 días en España. Con `false` computa 90 días y no es residente por la letra a); con `true` computa los 365 días del año y es residente.
- **Fuente:** art. 9.1.a LIRPF (BOE-A-2006-20764): «se computarán las ausencias esporádicas, salvo que el contribuyente acredite su residencia fiscal en otro país», que cualifica de esporádicas las ausencias computables.

#### Criterio · [LIRPF 9.1] · `Criterios.presuncionExigeHijosMenores`

- **Dónde:** `LeyEspanola/IRPF/HechoImponible.lean:229`
- **Bifurcación:** Art. 9.1.b, párrafo 2.º: la presunción se anuda a que «resida habitualmente en España el cónyuge no separado legalmente y los hijos menores de edad que dependan de aquél». Con `false` la presunción opera con el cónyuge solo cuando no hay hijos menores dependientes (lectura adoptada, porque el segundo término del sujeto compuesto se cumple entonces de modo vacío); con `true` se exige al menos un hijo menor dependiente. Caso: matrimonio sin hijos, no separado, con el cónyuge residente en España y el contribuyente trabajando en el extranjero. Con `false` la presunción le hace residente; con `true` no hay presunción y habrá que acudir a las letras a) y b). Fuente: art. 9.1.b, párrafo 2.º, LIRPF (BOE-A-2006-20764).
- **Lectura por defecto:** `false`
- **Caso:** matrimonio sin hijos, no separado, con el cónyuge residente en España y el contribuyente trabajando en el extranjero. Con `false` la presunción le hace residente; con `true` no hay presunción y habrá que acudir a las letras a) y b).
- **Fuente:** art. 9.1.b, párrafo 2.º, LIRPF (BOE-A-2006-20764).


### Artículo 10

#### Simplificación · [LIRPF 10.1] [LIRPF 10] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/HechoImponible.lean:4`
- **Decisión:** El art. 10.1 se modela con un vínculo por sujeto (`VinculoConElTitular`): el cónyuge no separado legalmente y los hijos menores de edad se tratan como contribuyentes propios por el art. 10 si no incurren en la exclusión de la letra b) del apartado 2, sin comprobar la convivencia efectiva con el titular en el extranjero ni exigir que el propio titular sea contribuyente.
- **Caso:** el cónyuge de un miembro de una oficina consular española computa como contribuyente por el art. 10 aunque el modelo no verifique que vive con él en el extranjero; si ya residía fuera antes de la adscripción, la letra b) del apartado 2 lo excluye.
- **Fuente:** art. 10.1 y 10.2.b LIRPF (BOE-A-2006-20764): «las personas de nacionalidad española, su cónyuge no separado legalmente e hijos menores de edad que tuviesen su residencia habitual en el extranjero» y «En el caso de los cónyuges no separados legalmente o hijos menores de edad, cuando tuvieran su residencia habitual en el extranjero con anterioridad a la adquisición por el cónyuge, el padre o la madre, de las condiciones enumeradas en el apartado 1 de este artículo».

#### Interpretación · [LIRPF 10.1] [LIRPF 10] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/HechoImponible.lean:4`
- **Decisión:** El art. 10.1 se lee distribuyendo la exigencia de nacionalidad española solo sobre «las personas», y no sobre el cónyuge y los hijos que el precepto enumera a continuación: el cónyuge no separado legalmente y los hijos menores de edad siguen al titular sin que el texto les pida nacionalidad.
- **Caso:** el cónyuge francés de un funcionario español destinado en el extranjero es contribuyente por el art. 10; si la nacionalidad se exigiera también a él, no lo sería y sus rentas quedarían fuera del Impuesto.
- **Fuente:** art. 10.1 LIRPF (BOE-A-2006-20764): «se considerarán contribuyentes las personas de nacionalidad española, su cónyuge no separado legalmente e hijos menores de edad que tuviesen su residencia habitual en el extranjero», que solo califica de españolas a las primeras.


### Artículo 11

#### Simplificación · [LIRPF 11] [LIRPF 30] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ActividadesEconomicas.lean:3`
- **Decisión:** Los importes van en céntimos y las operaciones porcentuales truncan, como en `LeyEspanola.IRPF.Tipos`.
- **Caso:** el 30 % de 33.333 céntimos da 9.999 céntimos por truncamiento frente a 10.000 por redondeo simétrico; ningún umbral del texto cambia por esa diferencia de un céntimo.
- **Fuente:** Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo más próximo); LIRPF arts. 30 y 32 (BOE-A-2006-20764), que no fijan regla de redondeo.

#### Simplificación · [LIRPF 11] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ArrendamientoDetallado.lean:4`
- **Decisión:** Los importes van en céntimos de euro y los porcentajes en puntos básicos, con división entera truncada, como el resto de `LeyEspanola/IRPF/`.
- **Caso:** los 3.600 euros de intereses y reparación del caso completo, prorrateados a 300 días de 366, dan 295.081 céntimos (2.950,81 euros) y no 295.082 (2.950,82 euros).
- **Fuente:** `LeyEspanola/IRPF/Tipos.lean`, que documenta la convención con el art. 11 de la Ley 46/1998, de 17 de diciembre, sobre introducción del euro (redondeo al céntimo más próximo).

#### Simplificación · [LIRPF 11] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CapitalMobiliario.lean:3`
- **Decisión:** Todos los importes van en céntimos de euro y los porcentajes en puntos básicos, con la misma convención de división entera truncada que el resto de `LeyEspanola/IRPF/`.
- **Caso:** el 8 % de una anualidad de 1.000,00 € (100.000 céntimos) da 8.000 céntimos, y el 25 % de 1.000,01 € da 25.000 céntimos, no 25.000,25.
- **Fuente:** art. 11 de la Ley 46/1998, de 17 de diciembre, sobre introducción del euro, que fija el redondeo al céntimo; la diferencia de un céntimo no altera ningún umbral del módulo.

#### Simplificación · [LIRPF 11] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CuotaYEscalas.lean:3`
- **Decisión:** Los importes van en céntimos y las operaciones porcentuales truncan, como en `LeyEspanola.IRPF.Tipos`.
- **Caso:** el 15 % de 333 céntimos (3,33 €) da 49 céntimos por truncamiento frente a 50 por redondeo simétrico.
- **Fuente:** Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo más próximo); el truncamiento no altera ningún tramo, umbral ni requisito del texto.

#### Simplificación · [LIRPF 11] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Deducciones.lean:3`
- **Decisión:** Los importes van en céntimos y las operaciones porcentuales truncan, como en `LeyEspanola.IRPF.Tipos`.
- **Caso:** el 15 % de 333 céntimos da 49 céntimos por truncamiento frente a 50 por redondeo simétrico.
- **Fuente:** Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo más próximo); el truncamiento no altera ningún umbral ni requisito del texto.

#### Simplificación · [LIRPF 11] [LIRPF 7] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Exenciones.lean:3`
- **Decisión:** Todos los importes van en céntimos y las operaciones con porcentajes truncan, como en el resto de `LeyEspanola/IRPF/`.
- **Caso:** el 15 % de 333 céntimos da 49 céntimos por truncamiento frente a 50 por redondeo simétrico.
- **Fuente:** Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo más próximo); el truncamiento no altera ningún umbral del art. 7.

#### Simplificación · [LIRPF 11] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/PagosACuenta.lean:3`
- **Decisión:** Todos los importes van en céntimos de euro y los porcentajes en puntos básicos, con división entera truncada, como el resto de `LeyEspanola/IRPF/`.
- **Caso:** un 19 % sobre 1.234.567 céntimos da 234.567 céntimos por división truncada y 234.568 con redondeo al céntimo más próximo.
- **Fuente:** Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo más próximo), y `LeyEspanola/IRPF/Tipos.lean`, donde se fija la misma convención.

#### Simplificación · [LIRPF 11] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/RegimenesTransitorios.lean:3`
- **Decisión:** Los importes van en céntimos de euro y los porcentajes en puntos básicos, con división entera truncada, como el resto de `LeyEspanola/IRPF/`.
- **Caso:** una parte de ganancia anterior al 20 de enero de 2006 de 3,33 € (333 céntimos) reducida en el 11,11 por ciento da 36 céntimos y no 37; la diferencia de un céntimo no alcanza ninguno de los umbrales de años ni el límite de 400.000 euros, que se comprueban sobre importes sin redondeo.
- **Fuente:** `LeyEspanola/IRPF/Tipos.lean`, que documenta la convención con el art. 11 de la Ley 46/1998, de 17 de diciembre, sobre introducción del euro (redondeo al céntimo más próximo); BOE-A-2006-20764, DT 9.ª, apartados 1 y 2, que no fija regla de redondeo de los coeficientes.

#### Simplificación · [LIRPF 11] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ReglamentoIRPF.lean:3`
- **Decisión:** Todos los importes van en céntimos de euro y los porcentajes en puntos básicos, con división entera truncada, como el resto de `LeyEspanola/IRPF/`.
- **Caso:** el 5 por ciento de un rendimiento neto de 39.999,99 euros da 199.999 céntimos y no 200.000, porque la división entera trunca los 0,95 céntimos que faltan para el tope de 2.000 euros.
- **Fuente:** Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo más próximo), y `LeyEspanola/IRPF/Tipos.lean`, donde se fija la misma convención.

#### Simplificación · [LIRPF 11] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/RendimientosTrabajo.lean:3`
- **Decisión:** Los porcentajes se aplican en céntimos con división entera truncada, igual que en `LeyEspanola.IRPF.Tipos`; la diferencia de un céntimo respecto al redondeo al céntimo más próximo no altera ningún umbral.
- **Caso:** el 30 % de 33,33 euros (3.333 céntimos) da `999` céntimos truncando, frente a `1000` con redondeo simétrico; en ambos casos la reducción es menor que el rendimiento y el neto sigue siendo positivo.
- **Fuente:** Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo más próximo) y la convención documentada en `LeyEspanola/IRPF/Tipos.lean`.

#### Simplificación · [LIRPF 11] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Tipos.lean:1`
- **Decisión:** El redondeo al céntimo en operaciones porcentuales usa división entera truncada (`/` en `Nat`), igual que la convención de cálculo exacto sin punto flotante; las diferencias de 1 céntimo respecto al redondeo al céntimo más próximo del art. 11 de la Ley 46/1998 no alteran los umbrales ni los requisitos normativos. El redondeo del art. 11 está disponible aparte, en `divRedondeoMitadArriba`, para los repartos en que el céntimo sí se nota; no se aplica por defecto porque cambiaría las definiciones y los teoremas ya probados con `/`.
- **Caso:** un 15 % sobre 333 céntimos (3,33 €) da `333 * 1500 / 10000 = 49` céntimos en división entera frente a 50 céntimos con redondeo simétrico.
- **Fuente:** Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (regla de redondeo al céntimo más próximo).

#### Laguna · [LIRPF 11] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ValoracionYLoterias.lean:3`
- **Decisión:** * Ni la DA 33.2 ni la DA 33.3 dicen cómo se redondea la reducción proporcional de la cuantía exenta ni el prorrateo entre cotitulares cuando la división no es exacta. Se trunca al céntimo, que es la convención del módulo y nunca aumenta la exención.
- **Caso:** premio de 100.000 € de titularidad compartida entre 3 cotitulares iguales: cada uno prorratea 13.333,33 € y la suma de las cuantías exentas queda un céntimo por debajo de 40.000 €.
- **Fuente:** LIRPF DA 33.2, párrafos segundo y tercero; Ley 46/1998, art. 11.

#### Simplificación · [LIRPF 11] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ValoracionYLoterias.lean:3`
- **Decisión:** Todos los importes van en céntimos de euro y las operaciones con porcentajes truncan, como el resto de `LeyEspanola/IRPF/`; así se resuelve también el redondeo del prorrateo del apartado 2 y de la reducción proporcional, que el texto no fija.
- **Caso:** el 20 % de un exceso de 1 céntimo sobre la cuantía exenta da 0 céntimos de cuota, y el prorrateo entre 3 cotitulares iguales deja algún céntimo sin repartir.
- **Fuente:** Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo más próximo); el truncamiento no altera ningún umbral ni requisito de la DA 33.ª.

#### Simplificación · [LIRPF 11.3] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/HechoImponible.lean:4`
- **Decisión:** Los importes se expresan en céntimos de euro y los porcentajes en puntos básicos, como el resto de `LeyEspanola/IRPF/`. La cuota de participación de los bienes comunes del art. 11.3 se expresa en puntos básicos sobre el total (`5000` = la mitad, `10000` = la totalidad).
- **Caso:** dos cónyuges casados en gananciales, titulares por igual de un inmueble arrendado, computan cada uno la mitad del rendimiento (`5000` pb); con separación de bienes y el inmueble solo a nombre de uno, este computa el rendimiento entero (`10000` pb).
- **Fuente:** art. 11.3, párrafo 3.º, LIRPF (BOE-A-2006-20764): «La titularidad de los bienes y derechos que conforme a las disposiciones o pactos reguladores del correspondiente régimen económico matrimonial, sean comunes a ambos cónyuges, se atribuirá por mitad a cada uno de ellos, salvo que se justifique otra cuota de participación».

#### Interpretación · [LIRPF 11.3] [LIRPF 7] [LIRPF 1.7] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/HechoImponible.lean:4`
- **Decisión:** El art. 11.3 no contiene remisión a la Ley 19/1991: el texto consolidado vigente atribuye los rendimientos del capital «según las normas sobre titularidad jurídica aplicables en cada caso», sin mención del art. 7 de la Ley del Impuesto sobre el Patrimonio, por lo que esas normas se reciben como dato y no como remisión que este módulo deba desarrollar.
- **Caso:** un inmueble adquirido constante matrimonio en gananciales y escriturado a nombre de ambos se atribuye por mitad por el párrafo 3.º del propio art. 11.3, sin acudir a ninguna otra ley.
- **Fuente:** art. 11.3 LIRPF (BOE-A-2006-20764), con la nota de la propia consolidación «Se modifican los apartados 3 y 5 por el art. 1.7 de la Ley 26/2014, de 27 de noviembre»: la redacción vigente no remite a la Ley 19/1991.

#### Interpretación · [LIRPF 11.5] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/HechoImponible.lean:4`
- **Decisión:** El art. 11.5, párrafo 3.º, se lee como alternativa ordenada y no como concurrencia: la ganancia de una adquisición que no deriva de una transmisión previa se atribuye a la persona a quien corresponda el derecho a su obtención y, solo si no hay tal persona, a quien la haya ganado directamente; el precepto no reparte la ganancia entre ambas ni permite elegir.
- **Caso:** un premio de juego ganado materialmente por un hijo con el décimo comprado por su padre se atribuye a quien sea titular del derecho al premio, sin dividirlo entre los dos ni dejarlo a su elección.
- **Fuente:** art. 11.5, párrafo 3.º, LIRPF (BOE-A-2006-20764): «se considerarán ganancias patrimoniales de la persona a quien corresponda el derecho a su obtención o que las haya ganado directamente».


### Artículo 13

#### Interpretación · [LIRPF 13.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ImputacionTemporal.lean:3`
- **Decisión:** El art. 13.1 dice «en un día distinto al 31 de diciembre»: morir el 31 de diciembre deja el período como año natural y el devengo no cambia de fecha.
- **Caso:** fallecimiento el 31/12/2024 — período 2024 completo y devengo el 31/12/2024; fallecimiento el 30/12/2024 — período del 1/1/2024 al 30/12/2024 y devengo ese día.
- **Fuente:** BOE-A-2006-20764, arts. 13.1 y 12.2.


### Artículo 14

#### Simplificación · [LIRPF 14.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ImputacionTemporal.lean:3`
- **Decisión:** El art. 14.1.b remite a la normativa del Impuesto sobre Sociedades y permite «especialidades que reglamentariamente puedan establecerse»: el modelo recibe el período que resulta de esa normativa como dato (`periodoNormativaImpuestoSociedades`) y no la formaliza.
- **Caso:** una actividad económica cuyo ingreso se devenga en 2024 y se cobra en 2025: el modelo toma el período que le da la normativa del Impuesto sobre Sociedades, no el del cobro ni el de la exigibilidad.
- **Fuente:** BOE-A-2006-20764, art. 14.1.b; la norma remitida (Ley 27/2014, del Impuesto sobre Sociedades) queda fuera de este capítulo.

#### Simplificación · [LIRPF 14.2] [LIRPF 23.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ArrendamientoDetallado.lean:4`
- **Decisión:** La cuota anual de amortización del inmueble se prorratea por los días arrendados, en lugar de aplicar el porcentaje a la base ya prorrateada. Las dos lecturas dan el mismo importe salvo el céntimo de truncamiento.
- **Caso:** una base de 147.000 euros alquilada 300 días de 2024 da 361.475 céntimos por las dos vías (4.410 euros al 3 por ciento del techo, prorrateados a 300/366, y 3 por ciento de 120.491,80 euros).
- **Fuente:** art. 14.2.a) del RD 439/2007, que fija el 3 por ciento «en cada año», y art. 23.1.b) LIRPF.

#### Interpretación · [LIRPF 14.2] [LIRPF 35.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ArrendamientoDetallado.lean:4`
- **Decisión:** El art. 14.2.a) habla del «coste de adquisición satisfecho» sin decir si comprende los gastos e impuestos de la adquisición. Se interpreta que sí los comprende, como el valor de adquisición del art. 35.1 de la Ley, porque el coste satisfecho por el contribuyente es el desembolso total.
- **Caso:** dos pisos de 200.000 euros de precio, uno adquirido con 16.000 euros de ITP y notaría: la base de amortización del primero es 200.000 euros (6.000 de amortización anual) y la del segundo 216.000 (6.480).
- **Fuente:** art. 14.2.a) del RD 439/2007, art. 35.1 LIRPF («el importe real por el que dicha adquisición se hubiera efectuado» más «los gastos y tributos ... satisfechos por el adquirente») y Manual práctico de Renta 2025 de la AEAT.

#### Interpretación · [LIRPF 14.2] [LIRPF 14.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ArrendamientoDetallado.lean:4`
- **Decisión:** El art. 14.2.b) presume la efectividad de la amortización del mobiliario «cuando, en cada año, no exceda del resultado de aplicar a los costes de adquisición satisfechos los coeficientes de amortización»; no menciona el período máximo de la tabla. Repartir el coste en más años que ese período no anula la cuota: solo la reduce, y sigue sin exceder del coeficiente.
- **Caso:** un mobiliario de 3.000 euros con coeficiente del 10 por ciento repartido en 21 años se amortiza a 142,85 euros anuales (el 4,76 por ciento, por debajo del 10) y no a cero.
- **Fuente:** art. 14.2.b) y art. 14.1 del RD 439/2007.

#### Simplificación · [LIRPF 14.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ImputacionTemporal.lean:3`
- **Decisión:** `Fecha` es año, mes y día sin validación de calendario y los plazos se comparan con `Fecha.le` y `Fecha.lt`; ninguna regla del capítulo depende del número de días de cada mes.
- **Caso:** el art. 14.2.d compara la entrega con el vencimiento del último plazo; el modelo lo hace con el mismo día del año siguiente (`masDeUnAnio`) y no cuenta días de cada mes.
- **Fuente:** BOE-A-2006-20764, art. 14.2.d, párrafo primero.

#### Simplificación · [LIRPF 14.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ImputacionTemporal.lean:3`
- **Decisión:** El art. 14.2.b exige «circunstancias justificadas no imputables al contribuyente»: la calificación de los hechos es un dato (`circunstanciasJustificadas`, `noImputablesAlContribuyente`) y el módulo comprueba la consecuencia jurídica (imputación al período de exigibilidad y autoliquidación complementaria sin sanción, intereses ni recargo).
- **Caso:** un atraso por error de la empresa pagadora de 2022 a 2025: con los dos datos en `true` el modelo imputa el rendimiento a 2022 y exime la complementaria de sanción, intereses y recargo.
- **Fuente:** BOE-A-2006-20764, art. 14.2.b.

#### Simplificación · [LIRPF 14.2] [LIRPF 27] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ImputacionTemporal.lean:3`
- **Decisión:** El régimen general de sanciones, intereses de demora y recargos de una autoliquidación complementaria fuera del supuesto del art. 14.2.b no está en este capítulo: se recibe como parámetro (`efectosGenerales`) y el módulo demuestra solo la exención que el precepto establece.
- **Caso:** una complementaria presentada fuera del plazo del art. 14.2.b no queda exenta por el modelo: se le aplican los efectos generales que se le pasen.
- **Fuente:** BOE-A-2006-20764, art. 14.2.b; el régimen general es el de la Ley 58/2003, General Tributaria (arts. 27 y 191), fuera de este capítulo.

#### Interpretación · [LIRPF 14.2] [LIRPF 7] [LIRPF 14.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ImputacionTemporal.lean:3`
- **Decisión:** El art. 14.2.c, en la redacción consolidada, no regula la prestación por desempleo en la modalidad de pago único: regula las ganancias patrimoniales derivadas de ayudas públicas y remite a las opciones de las letras g), i), j) y l). La prestación por desempleo en pago único tiene su regla en el art. 7.n y, en lo no exento, en la regla general del art. 14.1.a.
- **Caso:** prestación por desempleo cobrada en pago único en 2025 y destinada a las finalidades del Real Decreto 1044/1985: el capítulo III no le da regla especial; se aplica la exención del art. 7.n y, en lo no exento, la exigibilidad del art. 14.1.a.
- **Fuente:** BOE-A-2006-20764, arts. 14.2.c y 7.n (texto consolidado, BOE 25/11/2026).

#### Criterio · [LIRPF 14.2] · `Criterios.opcionRentasAPlazosPorOperacion`

- **Dónde:** `LeyEspanola/IRPF/ImputacionTemporal.lean:108`
- **Bifurcación:** Art. 14.2.d: ¿la opción por la imputación proporcional se ejerce operación a operación? `true` = sí, operación a operación (lectura adoptada: el texto dice «el contribuyente podrá optar por imputar proporcionalmente las rentas obtenidas en tales operaciones»); `false` = la opción se ejerce una sola vez y alcanza a todas las operaciones a plazos del ejercicio. Caso: un contribuyente con dos operaciones a plazos en 2024, una con cobros hasta 2025 y otra con cobros hasta 2027, ejerce la opción: con `true` puede aplicarla solo a la segunda y tributar la primera en el período de la entrega; con `false` la opción alcanza a las dos. Fuente: BOE-A-2006-20764, art. 14.2.d, párrafo primero («las rentas obtenidas en tales operaciones»).
- **Lectura por defecto:** `true`
- **Caso:** un contribuyente con dos operaciones a plazos en 2024, una con cobros hasta 2025 y otra con cobros hasta 2027, ejerce la opción: con `true` puede aplicarla solo a la segunda y tributar la primera en el período de la entrega; con `false` la opción alcanza a las dos.
- **Fuente:** BOE-A-2006-20764, art. 14.2.d, párrafo primero («las rentas obtenidas en tales operaciones»).

#### Criterio · [LIRPF 14.2] · `Criterios.cuentaDesdeLaPuestaADisposicion`

- **Dónde:** `LeyEspanola/IRPF/ImputacionTemporal.lean:118`
- **Bifurcación:** Art. 14.2.d: «el período transcurrido entre la entrega o la puesta a disposición y el vencimiento del último plazo». ¿Cuenta la puesta a disposición cuando es anterior a la entrega? `true` = sí (lectura adoptada: el texto enumera las dos alternativas como punto de partida del cómputo); `false` = solo la entrega. Caso: puesta a disposición el 1/12/2020, entrega el 1/2/2021 y último plazo el 15/12/2021: con `true` el período es de más de un año y la operación es a plazos; con `false` son diez meses y medio y no lo es. Fuente: BOE-A-2006-20764, art. 14.2.d, párrafo primero.
- **Lectura por defecto:** `true`
- **Caso:** puesta a disposición el 1/12/2020, entrega el 1/2/2021 y último plazo el 15/12/2021: con `true` el período es de más de un año y la operación es a plazos; con `false` son diez meses y medio y no lo es.
- **Fuente:** BOE-A-2006-20764, art. 14.2.d, párrafo primero.

#### Criterio · [LIRPF 14.2] · `Criterios.exclusionDeContratosConIICPredeterminadas`

- **Dónde:** `LeyEspanola/IRPF/ImputacionTemporal.lean:127`
- **Bifurcación:** Art. 14.2.h: la letra excluye su regla especial cuando las provisiones están invertidas en instituciones de inversión colectiva predeterminadas o en conjuntos separados de activos (B). `true` = la exclusión se aplica (lectura literal adoptada); `false` = la regla se aplica también a esos contratos, porque los párrafos siguientes reconocen al tomador la facultad de elegir entre ellos. Caso: póliza en la que el tomador solo puede elegir entre tres conjuntos separados de activos designados en el contrato: con `true` no hay imputación anual de la diferencia de valor liquidativo; con `false` sí la hay. Fuente: BOE-A-2006-20764, art. 14.2.h, párrafos segundo a sexto.
- **Lectura por defecto:** `true`
- **Caso:** póliza en la que el tomador solo puede elegir entre tres conjuntos separados de activos designados en el contrato: con `true` no hay imputación anual de la diferencia de valor liquidativo; con `false` sí la hay.
- **Fuente:** BOE-A-2006-20764, art. 14.2.h, párrafos segundo a sexto.

#### Fricción · [LIRPF 14.2] · `theorem ayuda_societaria_por_cuartas_partes`

- **Dónde:** `LeyEspanola/IRPF/ImputacionTemporal.lean:1196`
- **Decisión:** el art. 14.1.b ya permite la opción para toda ayuda del Marco Nacional destinada a la primera instalación, sin exigir ese destino, de modo que la letra l) añade un supuesto y no restringe el anterior.
- **Caso:** ayuda del Marco Nacional para la primera instalación destinada a maquinaria: cabe imputarla por cuartas partes por el art. 14.1.b aunque no se destine a capital de una sociedad agrícola.
- **Fuente:** BOE-A-2006-20764, arts. 14.1.b y 14.2.l (texto consolidado, BOE 25/11/2026).

#### Interpretación · [LIRPF 14.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ReglamentoIRPF.lean:3`
- **Decisión:** El art. 14.2.a) aplica el 3 por ciento «sobre el mayor de los siguientes valores: el coste de adquisición satisfecho o el valor catastral, sin incluir en el cómputo el del suelo», y el párrafo siguiente calcula el suelo desconocido prorrateando el coste entre los valores catastrales del suelo y de la construcción. Se interpreta que cada una de las dos magnitudes que se comparan excluye su propio suelo —del coste, el suelo en él incluido, conocido o prorrateado; del valor catastral, el valor catastral del suelo—, y no que un solo suelo se descuente de las dos.
- **Caso:** inmueble con coste de 300.000 euros y valor catastral de 400.000 (40.000 de suelo y 360.000 de construcción), con el suelo del coste desconocido: el suelo prorrateado es 30.000, la base es el mayor de 270.000 (coste sin suelo) y 360.000 (catastral sin suelo), esto es 360.000 euros, y la amortización 10.800 euros; descontando un solo suelo de las dos magnitudes saldrían 11.100 o 12.000 euros.
- **Fuente:** art. 14.2.a) del RD 439/2007 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).

#### Interpretación · [LIRPF 14.3] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ImputacionTemporal.lean:3`
- **Decisión:** El art. 14.3, párrafo segundo, permite al contribuyente que traslada su residencia a otro Estado miembro de la Unión Europea «presentar a medida en que se vayan obteniendo» autoliquidaciones complementarias, pero cada una es «correspondiente al último período que deba declararse»: la opción cambia cuándo se presenta la complementaria, no el período al que la renta se imputa.
- **Caso:** renta pendiente que habría correspondido imputar a 2026 y último período declarado 2024: con la opción hay una complementaria del período 2024 que se presenta en el plazo de 2026; sin la opción, la renta se integra en la declaración de 2024.
- **Fuente:** BOE-A-2006-20764, art. 14.3, párrafos primero y segundo.


### Artículo 15

#### Simplificación · [LIRPF 15] [LIRPF 14.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ImputacionTemporal.lean:3`
- **Decisión:** El módulo devuelve, con carácter general, los **períodos impositivos** a los que se imputa cada renta: el capítulo III decide cuándo se imputa y las cuantías dependen de los artículos 15 y siguientes. Solo se modelan las cuantías que el propio capítulo define (la diferencia de valor liquidativo del art. 14.2.h, el importe de la pérdida y la quita del convenio en el art. 14.2.k).
- **Caso:** el art. 14.2.d permite imputar «proporcionalmente» una operación a plazos; el modelo devuelve la lista de períodos de los cobros (`periodosDeCobro`) y no la fracción de precio de cada uno.
- **Fuente:** BOE-A-2006-20764, art. 14.2.d (texto consolidado, BOE 25/11/2026: https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764).

#### Fricción · [LIRPF 15.3] [LIRPF 50.1] [LIRPF 51] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/BaseImponibleYLiquidable.lean:3`
- **Decisión:** el art. 15.3 y el art. 50.1 enumeran las reducciones de la base liquidable de forma distinta (el 15.3 habla de «dependencia y envejecimiento y pensiones compensatorias» y el 50.1 de los arts. 51, 53, 54, 55 y la disposición adicional undécima); se sigue la enumeración del art. 50.1, que es la regla de cálculo.
- **Caso:** una reducción por aportaciones a un plan de pensiones no es «de dependencia o envejecimiento», pero el art. 50.1 la incluye en la base liquidable general.
- **Fuente:** LIRPF arts. 15.3 y 50.1, texto consolidado BOE-A-2006-20764.


### Artículo 16

#### Interpretación · [LIRPF 16.3] [LIRPF 53] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ActividadesEconomicas.lean:3`
- **Decisión:** El art. 16.3 remite los supuestos de la estimación indirecta a la Ley 58/2003. La LIRPF no enumera esos supuestos y el módulo no los inventa: `procedeIndirecta` recibe el juicio de que concurre el supuesto legal.
- **Caso:** una contabilidad con anomalías que la Administración considera sustanciales no pasa a estimación indirecta por decisión de este módulo, sino por el juicio del art. 53 LGT que se introduce como dato.
- **Fuente:** LIRPF art. 16.3 y Ley 58/2003, de 17 de diciembre, General Tributaria, art. 53.


### Artículo 17

#### Simplificación · [LIRPF 17] [LIRPF 17.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/RegimenesTransitorios.lean:3`
- **Decisión:** La reducción del art. 17 del texto refundido de 2004 exigía además «que hayan transcurrido más de dos años desde la primera aportación»; el módulo no recibe la fecha de la primera aportación y aplica la reducción a toda prestación en forma de capital que entre en el régimen transitorio.
- **Caso:** una prestación en forma de capital por una contingencia de 2005 con primera aportación de 2004 se reduce en el 40 por ciento, igual que si la aportación fuera de 2006.
- **Fuente:** art. 17.2.b) del texto refundido aprobado por el Real Decreto Legislativo 3/2004 (BOE-A-2004-4347), transcrito en la primera entrada de `Interpretaciones`, y LIRPF DT 12.ª.1 y DT 12.ª.2, que remiten a él «en su caso».

#### Interpretación · [LIRPF 17] [LIRPF 17.2] [LIRPF 16.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/RegimenesTransitorios.lean:3`
- **Decisión:** La DT 12.ª remite a «la reducción prevista en el artículo 17 del texto refundido ... vigente a 31 de diciembre de 2006» sin reproducir su cuantía ni sus requisitos: el 40 por ciento y la exigencia de percibir la prestación en forma de capital están en el art. 17.2.b) de ese texto refundido, que no está en `fuentes/` y se ha comprobado en el BOE. El porcentaje se recibe como parámetro (`porcentaje`), con el 40 por ciento como valor del régimen anterior, y la reducción se aplica solo a las prestaciones percibidas en forma de capital.
- **Caso:** 100.000 € de prestación en forma de capital correspondientes a aportaciones de 2005 se reducen en 40.000 €; percibidos como renta vitalicia, la reducción es cero aunque la contingencia sea de 2005.
- **Fuente:** art. 17.2.b) del texto refundido aprobado por el Real Decreto Legislativo 3/2004, de 5 de marzo (BOE-A-2004-4347, https://www.boe.es/buscar/act.php?id=BOE-A-2004-4347&tn=1): «El 40 por ciento de reducción en el caso de las prestaciones establecidas en el artículo 16.2.a) de esta ley, excluidas las previstas en el apartado 5.o, que se perciban en forma de capital, siempre que hayan transcurrido más de dos años desde la primera aportación»; y BOE-A-2006-20764, exposición de motivos IV («se elimina la reducción del 40 por ciento anteriormente vigente para las retiradas del sistema del capital acumulado en forma de pago único»), en relación con la DT 12.ª, apartados 1 y 2, y su inciso «en su caso».


### Artículo 18

#### Simplificación · [LIRPF 18] [LIRPF 84] [LIRPF 61.2] [LIRPF 56] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ReglamentoIRPF.lean:3`
- **Decisión:** El mínimo personal y familiar, el importe de las retribuciones en especie y las reducciones de los arts. 18 y 19 de la Ley se reciben ya calculados, porque sus reglas están en la Ley y no en el Reglamento.
- **Caso:** el art. 84 ordena aplicar el título V de la Ley con dos especialidades (no computar la circunstancia del art. 61.2.ª y computar los descendientes por mitad); el módulo recibe el mínimo ya determinado y solo aplica esas dos especialidades.
- **Fuente:** LIRPF arts. 56 a 61 y RIRPF art. 84 (BOE-A-2006-20764 y BOE-A-2007-6820).

#### Simplificación · [LIRPF 18.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CapitalMobiliario.lean:3`
- **Decisión:** La rentabilidad obtenida hasta la constitución de una renta diferida se reparte en cuotas anuales truncadas, de modo que la suma de las cuotas puede quedarse unos céntimos por debajo del total.
- **Caso:** una rentabilidad de 10.000,01 € repartida en diez años da 1.000,00 € al año, es decir 10.000,00 € en total.
- **Fuente:** art. 18.2 del Reglamento del Impuesto (RD 439/2007), que manda repartirla «linealmente durante los diez primeros años de cobro de la renta vitalicia».

#### Simplificación · [LIRPF 18.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/RendimientosTrabajo.lean:3`
- **Decisión:** La regla de los cinco períodos impositivos anteriores del art. 18.2 se recibe como un dato: el campo `aplicadaReduccionEnCincoAniosAnteriores` significa que el contribuyente obtuvo, en alguno de los cinco períodos anteriores, otros rendimientos con período de generación superior a dos años a los que aplicó esta reducción. El modelo comprueba la consecuencia (no hay reducción) pero no reconstruye el historial.
- **Caso:** un directivo cobra en 2026 un bonus trienal de 50.000 euros y en 2024 aplicó la reducción a otro bonus trienal: con el dato a `true` la reducción es cero; con `false`, 15.000 euros.
- **Fuente:** LIRPF art. 18.2, párrafo 3.º (texto consolidado BOE-A-2006-20764).

#### Simplificación · [LIRPF 18.2] [LIRPF 42] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/RendimientosTrabajo.lean:3`
- **Decisión:** El límite del art. 18.2 se calcula sobre la cuantía agregada del rendimiento y de los demás rendimientos del mismo grupo de sociedades, pero el modelo no reparte ese límite entre varios rendimientos del grupo; lo aplica al rendimiento que se está calculando.
- **Caso:** dos rendimientos de 600.000 euros cada uno procedentes de dos empresas del mismo grupo dan una cuantía agregada de 1.200.000 euros, de modo que el límite es cero para el rendimiento calculado.
- **Fuente:** LIRPF art. 18.2, párrafo 7.º, con la remisión al art. 42 del Código de Comercio.

#### Interpretación · [LIRPF 18.2] [LIRPF 17.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/RendimientosTrabajo.lean:3`
- **Decisión:** El art. 18.2, párrafo 5.º, reduce el límite de 300.000 euros solo para los rendimientos que «deriven de la extinción de la relación laboral, común o especial, o de la relación mercantil a que se refiere el artículo 17.2 e)»; los demás rendimientos con período de generación superior a dos años conservan el límite de 300.000 euros aunque superen 700.000 euros.
- **Caso:** un bonus trienal de 1.500.000 euros de un directivo no cesado tributa con reducción sobre 300.000 euros (90.000 euros de reducción); la misma cuantía como indemnización por despido no admite reducción alguna.
- **Fuente:** LIRPF art. 18.2, párrafos 4.º a 6.º (texto consolidado BOE-A-2006-20764).

#### Criterio · [LIRPF 18.2] [LIRPF 7] · `Criterios.parteExentaComputaEnLaCuantia`

- **Dónde:** `LeyEspanola/IRPF/RendimientosTrabajo.lean:113`
- **Bifurcación:** Art. 18.2, párrafos 5.º a 7.º: ¿la parte exenta de la indemnización (art. 7.e) computa en la «cuantía total del rendimiento del trabajo a computar» que decide si el límite de 300.000 euros se reduce? `true` = computa el importe bruto de la indemnización, porque el párrafo 7.º define esa cuantía como la «suma aritmética de los rendimientos del trabajo anteriormente indicados» sin descontar la parte exenta (lectura adoptada); `false` = no computa, porque la cuantía se refiere a los rendimientos a los que se aplica la reducción y la parte exenta no es rendimiento sujeto. Caso: despido con 800.000 euros de indemnización de los que 300.000 están exentos, de modo que el rendimiento sujeto es 500.000: con `true` la cuantía es 800.000, el límite baja a 200.000 y la reducción es 60.000 euros; con `false` la cuantía es 500.000, el límite sigue en 300.000 y la reducción 90.000 euros. Fuente: LIRPF art. 7.e y art. 18.2, párrafos 5.º a 7.º (texto consolidado BOE-A-2006-20764, última actualización 25/11/2026).
- **Lectura por defecto:** `true`
- **Caso:** despido con 800.000 euros de indemnización de los que 300.000 están exentos, de modo que el rendimiento sujeto es 500.000: con `true` la cuantía es 800.000, el límite baja a 200.000 y la reducción es 60.000 euros; con `false` la cuantía es 500.000, el límite sigue en 300.000 y la reducción 90.000 euros.
- **Fuente:** LIRPF art. 7.e y art. 18.2, párrafos 5.º a 7.º (texto consolidado BOE-A-2006-20764, última actualización 25/11/2026).


### Artículo 19

#### Simplificación · [LIRPF 19.2] [LIRPF 10] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/RendimientosTrabajo.lean:3`
- **Decisión:** La «parte que corresponda a los fines esenciales» de las cuotas colegiales del art. 19.2.d) se toma como el importe declarado de la cuota: el texto no da una regla de reparto y el Reglamento fija solo el tope de 500 euros.
- **Caso:** una cuota colegial de 700 euros con colegiación obligatoria deduce 500 euros, cualquiera que sea el desglose entre fines esenciales y resto.
- **Fuente:** LIRPF art. 19.2.d y Real Decreto 439/2007 (RIRPF), art. 10, 500 euros anuales (`fuentes/es/BOE-A-2007-6820.md`).


### Artículo 20

#### Interpretación · [LIRPF 20] [LIRPF 19.1] [LIRPF 19.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/RendimientosTrabajo.lean:3`
- **Decisión:** La reducción del art. 20 se resta del rendimiento neto del art. 19.1, que ya incluye los 2.000 euros de la letra f), mientras que los tramos se miden sobre la base del propio art. 20, que excluye la letra f); el saldo se trunca en cero porque el último párrafo prohíbe que sea negativo.
- **Caso:** con 16.000 euros de rendimiento íntegro, 2.200 euros de gastos de las letras a) a e) y los 2.000 euros de la letra f), la base del art. 20 es 13.800 euros, la reducción 7.302 euros y el saldo 4.498 euros, siendo el neto del art. 19.1 de 11.800 euros; medir los tramos sobre ese neto daría la misma reducción por coincidir en el tramo de la letra a). La diferencia aparece con 18.000 euros de íntegro y 2.500 euros de gastos de las letras a) a e): la base del art. 20 es 15.500 euros, en el tramo de la letra b), y la reducción 6.168 euros, mientras que el neto con la letra f) es 13.500 euros y, medido ahí, caería en el tramo de la letra a) y daría 7.302 euros.
- **Fuente:** LIRPF art. 19.1, art. 19.2.f) y art. 20, párrafos 2.º y 3.º (texto consolidado BOE-A-2006-20764).


### Artículo 23

#### Interpretación · [LIRPF 23.1] [LIRPF 13] [LIRPF 14.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ArrendamientoDetallado.lean:4`
- **Decisión:** El art. 23.1.a) deduce «todos los gastos necesarios para la obtención de los rendimientos» y el art. 13 del Reglamento los enumera sin prorratearlos, pero la Administración solo admite la parte de cada gasto que corresponde a los días en que el inmueble estuvo arrendado: el gasto del tiempo en que el inmueble está a disposición del titular no es necesario para obtener el rendimiento. La lectura se extiende a las amortizaciones, que el art. 14.1 del Reglamento llama también gasto deducible. Se modela con el criterio `prorratearLosGastosPorLosDiasArrendados`, que por defecto prorratea por los días arrendados; con `false` se prorratea por los días de posesión, que es el máximo que admite cualquier lectura: el gasto de los días en que el inmueble no era del contribuyente no es gasto suyo.
- **Caso:** un IBI de 600 euros y una amortización de 4.410 euros de un piso alquilado 182 días de 2025 se deducen por 299,17 y 2.198,95 euros con el criterio adoptado, y por 600 y 4.410 con el contrario.
- **Fuente:** arts. 23.1.a) y 23.1.b) LIRPF, arts. 13.a) a h) y 14.1 del RD 439/2007, y Manual práctico de Renta 2025 de la AEAT, capítulo «Rendimientos del capital inmobiliario», que prorratea los gastos y la amortización por los días de arrendamiento cuando el inmueble ha estado a disposición del titular parte del año.

#### Interpretación · [LIRPF 23.1] [LIRPF 14.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ArrendamientoDetallado.lean:4`
- **Decisión:** El 3 por ciento del art. 23.1.b) y del art. 14.2.a) es el techo de la presunción de efectividad, no la cuota única: el precepto presume cumplido el requisito «si no excede» de ese resultado, de modo que el contribuyente puede amortizar menos y la cuota es un dato del inmueble, acotado por arriba en el 3 por ciento. El texto no fija porcentaje mínimo.
- **Caso:** los 147.000 euros de base del caso al 1 por ciento dan 1.470 euros de amortización anual, no los 4.410 del techo; y un inmueble declarado al 10 por ciento se queda en esos 4.410.
- **Fuente:** art. 23.1.b) LIRPF («se entiende que la amortización cumple el requisito de efectividad si no excede del resultado de aplicar el 3 por ciento») y art. 14.2.a) del RD 439/2007 («se considerará que las amortizaciones cumplen el requisito de efectividad ... cuando, en cada año, no excedan del resultado de aplicar el 3 por ciento»).

#### Interpretación · [LIRPF 23.1] [LIRPF 14.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ArrendamientoDetallado.lean:4`
- **Decisión:** La amortización acumulada no puede rebasar el valor que se amortiza: el art. 23.1.b) solo admite las cantidades que «respondan a su depreciación efectiva», y un bien ya amortizado por entero no se deprecia más. El texto no enuncia el tope; se toma como límite la base de la amortización, que es la magnitud que se está recuperando.
- **Caso:** con 147.000 euros de base y 146.000 ya amortizados, la cuota del ejercicio es 1.000 euros y no los 4.410 de la anualidad; con la base entera amortizada es cero.
- **Fuente:** art. 23.1.b) LIRPF («siempre que respondan a su depreciación efectiva») y art. 14.1 del RD 439/2007.

#### Criterio · [LIRPF 23.1] · `Criterios.delLimite`

- **Dónde:** `LeyEspanola/IRPF/ArrendamientoDetallado.lean:312`
- **Bifurcación:** Art. 23.1.a.1.º: las bifurcaciones del límite conjunto son las que documenta `LeyEspanola.IRPF.CapitalInmobiliario` (qué gastos consumen primero el margen de los rendimientos íntegros). Se reciben aquí para que la cadena de ejercicios aplique el mismo criterio. Caso: con 6.000 euros de intereses del ejercicio y 1.000 de exceso pendiente, el orden decide si pasa al año siguiente el exceso antiguo o el nuevo. Fuente: art. 23.1.a.1.º LIRPF y `LeyEspanola.IRPF.CapitalInmobiliario.Criterios`.
- **Lectura por defecto:** `{}`
- **Caso:** con 6.000 euros de intereses del ejercicio y 1.000 de exceso pendiente, el orden decide si pasa al año siguiente el exceso antiguo o el nuevo.
- **Fuente:** art. 23.1.a.1.º LIRPF y `LeyEspanola.IRPF.CapitalInmobiliario.Criterios`.

#### Criterio · [LIRPF 23.1] [LIRPF 13] · `Criterios.prorratearLosGastosPorLosDiasArrendados`

- **Dónde:** `LeyEspanola/IRPF/ArrendamientoDetallado.lean:320`
- **Bifurcación:** Arts. 23.1.a) y 23.1.b): ¿se deduce el gasto y la amortización solo en la parte que corresponde a los días en que el inmueble estuvo arrendado o en la que corresponde a los días en que fue del contribuyente? `true` = por los días arrendados (lectura adoptada); `false` = por los días de posesión, porque ni el art. 23.1 ni los arts. 13 y 14 del Reglamento prorratean por el arrendamiento. En las dos lecturas quedan fuera los días en que el inmueble no era del contribuyente. Caso: un IBI de 600 euros de un piso alquilado 182 días de 2025, del que el contribuyente fue dueño todo el año, se deduce por 299,17 euros con `true` y por 600 con `false`; si solo fue suyo 182 días, también con `false` se queda en 299,17. Fuente: art. 23.1.a) LIRPF, arts. 13.a) a h) del RD 439/2007 y Manual práctico de Renta 2025 de la AEAT, capítulo «Rendimientos del capital inmobiliario».
- **Lectura por defecto:** `true`
- **Caso:** un IBI de 600 euros de un piso alquilado 182 días de 2025, del que el contribuyente fue dueño todo el año, se deduce por 299,17 euros con `true` y por 600 con `false`; si solo fue suyo 182 días, también con `false` se queda en 299,17.
- **Fuente:** art. 23.1.a) LIRPF, arts. 13.a) a h) del RD 439/2007 y Manual práctico de Renta 2025 de la AEAT, capítulo «Rendimientos del capital inmobiliario».

#### Simplificación · [LIRPF 23.1] [LIRPF 13] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CapitalInmobiliario.lean:3`
- **Decisión:** Los hechos que el art. 23.1.a.2.º y 23.1.a.3.º remiten a la ley o al reglamento se reciben como dato booleano (`incideSobreLosRendimientosOElBien`, `caracterSancionador`, `justificado`): la comprobación de la circunstancia es del procedimiento, no del precepto.
- **Caso:** un saldo de 1.200 € de un inquilino concursado es deducible con `justificado = true` y no lo es con `false`, aunque su importe no cambie.
- **Fuente:** art. 23.1.a.3.º LIRPF («en las condiciones que se establezcan reglamentariamente») y art. 13.e) del RD 439/2007, de 30 de marzo, por el que se aprueba el Reglamento del IRPF: concurso del deudor o más de seis meses desde la primera gestión de cobro sin renovación del crédito.

#### Criterio · [LIRPF 23.1] [LIRPF 13] · `Criterios.gastosDelEjercicioPrimero`

- **Dónde:** `LeyEspanola/IRPF/CapitalInmobiliario.lean:237`
- **Bifurcación:** Art. 23.1.a.1.º: el texto dice que el importe total de intereses, financiación, reparación y conservación «no podrá exceder» los rendimientos íntegros y que «el exceso se podrá deducir en los cuatro años siguientes», pero no dice qué gastos consumen primero el límite. `true` = gastos del propio ejercicio y después los excesos pendientes (lectura adoptada); `false` = primero los excesos pendientes. Caso: 6.000 € de intereses y 1.000 € de exceso pendiente del año anterior, con 5.000 € de rendimientos íntegros: con `true` se deducen 5.000 € del ejercicio, pasan al año siguiente 1.000 € de este y el exceso antiguo envejece sin consumirse; con `false` se deduce primero el exceso antiguo y pasan 2.000 € del ejercicio. Fuente: BOE-A-2006-20764, art. 23.1.a.1.º, y art. 13.a) del RD 439/2007, que limita el cómputo conjunto de cada año sin fijar el orden de consumo del exceso.
- **Lectura por defecto:** `true`
- **Caso:** 6.000 € de intereses y 1.000 € de exceso pendiente del año anterior, con 5.000 € de rendimientos íntegros: con `true` se deducen 5.000 € del ejercicio, pasan al año siguiente 1.000 € de este y el exceso antiguo envejece sin consumirse; con `false` se deduce primero el exceso antiguo y pasan 2.000 € del ejercicio.
- **Fuente:** BOE-A-2006-20764, art. 23.1.a.1.º, y art. 13.a) del RD 439/2007, que limita el cómputo conjunto de cada año sin fijar el orden de consumo del exceso.

#### Simplificación · [LIRPF 23.2] [LIRPF 23.1] [LIRPF 85] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ArrendamientoDetallado.lean:4`
- **Decisión:** La reducción del art. 23.2 se aplica al rendimiento neto positivo del art. 23.1 y deja fuera la renta imputada del art. 85, que no es rendimiento del capital inmobiliario. La parte del rendimiento regularizada en un procedimiento de verificación, comprobación limitada o inspección se recibe como cero, porque el caso describe una autoliquidación sin regularizar.
- **Caso:** un neto de 1.139,37 euros con la reducción general del 50 por ciento deja 569,69 euros, y los 324,59 de renta imputada se suman íntegros: el inmueble renta 894,28 euros y no los 731,98 que saldrían de reducir también la imputación.
- **Fuente:** art. 23.2 LIRPF («el rendimiento neto positivo calculado con arreglo a lo dispuesto en el apartado anterior»), párrafos noveno y décimo, y `CapitalInmobiliario.reduccionPorArrendamientoDeVivienda`, que recibe la parte regularizada como parámetro.

#### Simplificación · [LIRPF 23.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CapitalInmobiliario.lean:3`
- **Decisión:** El art. 23.2 tiene dos redacciones con efectos distintos en el tiempo: la vigente a 31 de diciembre de 2025, que la DT 38.ª.2 mantiene para los contratos celebrados entre la entrada en vigor de la Ley 12/2023, de 24 de mayo, y el 1 de diciembre de 2026, y la del texto consolidado vigente desde esa última fecha. El módulo devuelve, para cada contrato, la reducción de la redacción que le corresponde según su fecha de celebración: en la de 2021 son puntos básicos y en la de 2025, además, el importe puede quedar limitado a la parte proporcional de los arrendatarios de 18 a 35 años.
- **Caso:** un contrato celebrado el 30 de noviembre de 2026 con una subida de renta del 15 por ciento en zona de mercado residencial tensionado se reduce en el 50 por ciento (redacción de 2025) y uno celebrado el 1 de diciembre de 2026 en las mismas condiciones en el 25 por ciento, por la letra a).3.º.c´) de la redacción vigente: la misma situación de hecho cambia de precepto y de cuantía.
- **Fuente:** BOE-A-2006-20764, DT 38.ª, apartados 1 y 2; el apartado 2 fija el límite en «el 1 de diciembre de 2026».

#### Interpretación · [LIRPF 23.2] [LIRPF 23.1] [LIRPF 24] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CapitalInmobiliario.lean:3`
- **Decisión:** El art. 23.2 reduce «el rendimiento neto positivo calculado con arreglo a lo dispuesto en el apartado anterior», es decir, el neto del art. 23.1, y el art. 24 fija después un suelo al «rendimiento neto total». El módulo sigue esa secuencia: la reducción se calcula sobre el neto del art. 23.1 y el mínimo del art. 24 se aplica al saldo que resulta de la reducción, también cuando es cero o negativo (`rendimientoNetoConParentescoSaldo`). El mínimo no amplía la base de la reducción.
- **Caso:** alquiler de un inmueble al hermano por 1.000 € netos, con la reducción del 50 por ciento del art. 23.2 y un mínimo del art. 24 de 2.000 €: la reducción baja el neto a 500 € y el suelo lo eleva a 2.000 €; aplicando el mínimo antes de reducir, la base de la reducción serían 2.000 € y el resultado 1.000 €.
- **Fuente:** BOE-A-2006-20764, art. 23.2, párrafo primero («el rendimiento neto positivo calculado con arreglo a lo dispuesto en el apartado anterior»), y art. 24 («el rendimiento neto total no podrá ser inferior al que resulte de aplicar el porcentaje medio efectivo ... al valor catastral»).

#### Interpretación · [LIRPF 23.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CapitalInmobiliario.lean:3`
- **Decisión:** La DT 38.ª.3 extiende el 80 por ciento de la prórroga tácita «con independencia de la fecha en que se hubiera celebrado el contrato». El módulo exige también en ese caso los requisitos del párrafo sexto del art. 23.2 —renta inicial que no exceda del límite máximo de precios en el momento de la prórroga y arrendador que no sea gran tenedor—, porque la disposición transitoria se remite a esa reducción y no crea otra.
- **Caso:** un contrato de 1 de junio de 2024, prorrogado tácitamente con el plazo mínimo de cinco años vencido después del 1 de diciembre de 2026, se reduce en el 80 por ciento si su renta no excede del límite máximo de precios y se queda en el 50 por ciento de su redacción si la excede.
- **Fuente:** BOE-A-2006-20764, DT 38.ª, apartado 3, y art. 23.2, párrafo sexto.

#### Interpretación · [LIRPF 23.2] [LIRPF 6.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CapitalInmobiliario.lean:3`
- **Decisión:** La redacción del art. 23.2 «vigente a 31 de diciembre de 2025» a la que remite la DT 38.ª.2 no es la del texto consolidado: es la que dio al apartado la disposición final 2.1 de la Ley 12/2023, en vigor desde el 1 de enero de 2024 según su disposición final 9, y que se mantuvo hasta la modificación del art. 6.2.2 del Real Decreto-ley 29/2026, de 6 de octubre; las anotaciones del texto consolidado no registran ninguna otra reforma del apartado en ese intervalo (la del Real Decreto-ley 26/2026, de 29 de septiembre, quedó sin efecto). Difieren en la estructura y en las cuantías: la de 2025 alcanza el 90 por ciento solo con un nuevo contrato del mismo arrendador sobre vivienda en zona de mercado residencial tensionado y con rebaja de la renta superior al 5 por ciento; la primera vez que se alquila la vivienda da el 70 por ciento, y solo si está en zona tensionada y el arrendatario tiene entre 18 y 35 años; los tramos del 100, 95 y 85 por ciento, los del incremento de renta del número 3.º y la exclusión del gran tenedor son de la redacción del texto consolidado. El módulo aplica a los contratos de la DT 38.ª.2 la primera de esas redacciones, con la maquinaria de candidatas y el orden de exclusiones de sus letras (`candidatasDel2025`, `reduccionDel2025`).
- **Caso:** un contrato de 1 de enero de 2024 de una vivienda alquilada por primera vez en zona tensionada a un arrendatario de 40 años se reduce en el 50 por ciento —letra d) de su redacción— y el mismo contrato celebrado el 1 de diciembre de 2026, con un arrendatario de la misma edad, en el 90 por ciento de la letra b).3.º del texto consolidado; y el mismo arrendador que en 2024 rebaja la renta más del 5 por ciento en zona tensionada reduce el 90 por ciento aunque sea gran tenedor, mientras que desde el 1 de diciembre de 2026 no reduce nada.
- **Fuente:** BOE-A-2023-12203, disposición final 2.1, que redacta el art. 23.2 aplicable a los contratos desde el 26 de mayo de 2023 (https://www.boe.es/buscar/act.php?id=BOE-A-2023-12203); BOE-A-2006-20764, DT 38.ª.2 y las anotaciones de reforma del art. 23.2 (Ley 12/2023, Real Decreto-ley 26/2026 y Real Decreto-ley 29/2026).

#### Duda · [LIRPF 23.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CapitalInmobiliario.lean:3`
- **Decisión:** La DT 38.ª.2 remite a una redacción que el texto consolidado ya no reproduce y que el módulo toma de la disposición final 2.1 de la Ley 12/2023, la única reforma del art. 23.2 que el propio texto consolidado registra entre la entrada en vigor de esa redacción (1 de enero de 2024) y el 31 de diciembre de 2025. Si apareciera otra reforma con efectos anteriores a esa fecha, la rama `.del2025` habría que rehacerla.
- **Caso:** si una norma de 2025 hubiera elevado al 90 por ciento la primera vez que se alquila la vivienda en zona tensionada, el contrato de 2024 del ejemplo anterior daría 90.000 céntimos sobre 100.000 y no los 70.000 del 70 por ciento proporcional.
- **Fuente:** BOE-A-2006-20764, art. 23.2 (anotaciones de reforma) y DT 38.ª.2.

#### Criterio · [LIRPF 23.2] [LIRPF 10] · `Criterios.prorrogaTacitaEntraEnElMaximo`

- **Dónde:** `LeyEspanola/IRPF/CapitalInmobiliario.lean:250`
- **Bifurcación:** Art. 23.2: la regla de la prórroga tácita del art. 10 de la LAU rebaja la reducción al 80 por ciento «no obstante» las letras anteriores, mientras que la regla general manda aplicar la de mayor cuantía. `true` = la candidata del 80 por ciento entra en el máximo y se aplica solo si no procede otra mayor (lectura adoptada); `false` = el 80 por ciento sustituye a cualquier otra durante la prórroga. Caso: prórroga tácita de un contrato en zona tensionada con rebaja de renta de más del 5 por ciento: con `true` se aplica el 90 por ciento de la letra c´); con `false`, el 80 por ciento. Fuente: BOE-A-2006-20764, art. 23.2, párrafo sexto (la prórroga) y párrafo séptimo (la reducción de mayor cuantía).
- **Lectura por defecto:** `true`
- **Caso:** prórroga tácita de un contrato en zona tensionada con rebaja de renta de más del 5 por ciento: con `true` se aplica el 90 por ciento de la letra c´); con `false`, el 80 por ciento.
- **Fuente:** BOE-A-2006-20764, art. 23.2, párrafo sexto (la prórroga) y párrafo séptimo (la reducción de mayor cuantía).

#### Criterio · [LIRPF 23.2] [LIRPF 23.3] · `Criterios.arrendamientoDeViviendaAntesQueIrregularidad`

- **Dónde:** `LeyEspanola/IRPF/CapitalInmobiliario.lean:261`
- **Bifurcación:** Arts. 23.2 y 23.3: los dos apartados reducen el rendimiento neto y el texto no fija el orden. `true` = primero la reducción por arrendamiento de vivienda y después la del 30 por ciento sobre el resultado (lectura adoptada); `false` = al revés. Caso: 500.000 € de rendimiento neto positivo de un arrendamiento de vivienda con derecho al 90 por ciento y con período de generación superior a dos años, donde el tope de 300.000 € del art. 23.3 cambia el resultado: con `true` el 90 por ciento deja 50.000 € y el 30 por ciento baja 15.000 € (quedan 35.000 €); con `false` el 30 por ciento se calcula sobre los 300.000 € del tope (baja 90.000 €) y el 90 por ciento de los 410.000 € restantes baja 369.000 € (quedan 41.000 €). Fuente: BOE-A-2006-20764, art. 23.2, párrafo primero («el rendimiento neto positivo calculado con arreglo a lo dispuesto en el apartado anterior»), y art. 23.3 («los rendimientos netos»).
- **Lectura por defecto:** `true`
- **Caso:** 500.000 € de rendimiento neto positivo de un arrendamiento de vivienda con derecho al 90 por ciento y con período de generación superior a dos años, donde el tope de 300.000 € del art. 23.3 cambia el resultado: con `true` el 90 por ciento deja 50.000 € y el 30 por ciento baja 15.000 € (quedan 35.000 €); con `false` el 30 por ciento se calcula sobre los 300.000 € del tope (baja 90.000 €) y el 90 por ciento de los 410.000 € restantes baja 369.000 € (quedan 41.000 €).
- **Fuente:** BOE-A-2006-20764, art. 23.2, párrafo primero («el rendimiento neto positivo calculado con arreglo a lo dispuesto en el apartado anterior»), y art. 23.3 («los rendimientos netos»).

#### Simplificación · [LIRPF 23.3] [LIRPF 11] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CapitalInmobiliario.lean:3`
- **Decisión:** Los importes van en céntimos de euro y los porcentajes en puntos básicos, con división entera truncada, como el resto de `LeyEspanola/IRPF/`.
- **Caso:** un rendimiento neto de 3,33 € (333 céntimos) con la reducción del 30 por ciento del art. 23.3 da 99 céntimos (0,99 €) y no 100; la diferencia de un céntimo no altera ningún umbral del capítulo.
- **Fuente:** `LeyEspanola/IRPF/Tipos.lean`, que documenta la misma convención con el art. 11 de la Ley 46/1998, de 17 de diciembre, sobre introducción del euro (redondeo al céntimo más próximo).


### Artículo 24

#### Simplificación · [LIRPF 24] [LIRPF 23.1] [LIRPF 85] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ArrendamientoDetallado.lean:4`
- **Decisión:** El caso supone un arrendatario que no es el cónyuge ni un pariente, incluidos los afines, hasta el tercer grado, de modo que no se aplica el mínimo del art. 24. La regla se formaliza en `CapitalInmobiliario.rendimientoNetoConParentescoSaldo` y no se duplica aquí.
- **Caso:** un piso de 90.000 euros de valor catastral y sin revisión catastral, alquilado al hermano, da 700 euros de rendimiento neto en el art. 23.1, pero el porcentaje medio efectivo del art. 24 —el 2 por ciento, que es la renta imputada del art. 85 sobre esos 90.000 euros— lo eleva a 1.800 euros.
- **Fuente:** art. 24 LIRPF.


### Artículo 25

#### Interpretación · [LIRPF 25.2] · `def TransmisionValores.rendimiento`

- **Dónde:** `LeyEspanola/IRPF/CapitalMobiliario.lean:550`
- **Decisión:** los gastos de adquisición se suman al valor de adquisición y los de enajenación se restan del valor de transmisión, de modo que ambos minoran el rendimiento; el texto se limita a decir que «serán computados para la cuantificación del rendimiento».
- **Caso:** unos valores adquiridos por 10.000 euros con 100 euros de gastos de adquisición y transmitidos por 10.500 euros con 50 euros de gastos de enajenación dan 350 euros de rendimiento.
- **Fuente:** art. 25.2.b) LIRPF, párrafos primero y tercero (https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764).

#### Laguna · [LIRPF 25.3] [LIRPF 18] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CapitalMobiliario.lean:3`
- **Decisión:** * La edad de 70 años exactos queda sin porcentaje en la tabla del art. 25.3.a).2.º: el texto salta de «entre 66 y 69 años» a «más de 70 años». El valor por defecto del criterio (`Criterios.edad70AplicaOcho := true`) la resuelve aplicando el 8 %, que es lo que hace el Manual práctico de Renta de la AEAT; la lectura literal sigue disponible con `Criterios.edad70AplicaOcho := false` y `porcentajeVitaliciaLiteral`, y entonces esa edad se queda sin porcentaje, de modo que la elección entre ambas cambia el resultado del módulo.
- **Caso:** renta vitalicia inmediata de 100.000 euros constituida a los 70 años exactos: con el criterio por defecto el porcentaje es el 8 % (8.000 euros de renta anual) y con la lectura literal la tabla no le da ninguno.
- **Fuente:** LIRPF art. 25.3.a).2.º (BOE-A-2006-20764): la tabla salta de «entre 66 y 69 años» (6 %) a «más de 70 años» (8 %) sin fila para los 70 exactos; el Manual práctico de Renta de la AEAT aplica esa edad al 8 %, que es la lectura adoptada por defecto. * El art. 25.3.a).4.º manda incrementar el porcentaje «en la rentabilidad obtenida hasta la constitución de la renta, en la forma que reglamentariamente se determine», y la ley no fija ni el método de cálculo ni el período de reparto: lo hace el art. 18 del Reglamento del Impuesto, que es el que el modelo aplica.

#### Simplificación · [LIRPF 25.3] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CapitalMobiliario.lean:3`
- **Decisión:** La exigencia de que el capital en riesgo no supere el 5 % de la provisión matemática «durante toda la vigencia del contrato» ([LIRPF 25.3.a.1]) se recibe como dato (`capitalEnRiesgoSiempreBajo`), porque el modelo no reconstruye la historia del contrato.
- **Caso:** un seguro con capital en riesgo del 4 % de la provisión al inicio y del 6 % en el último año no permite detraer las primas del capital en riesgo; el que se mantuvo en el 4 % sí.
- **Fuente:** art. 25.3.a).1.º LIRPF, párrafo segundo, y definición de capital en riesgo del mismo párrafo («la diferencia entre el capital asegurado para fallecimiento o incapacidad y la provisión matemática»).

#### Interpretación · [LIRPF 25.3] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CapitalMobiliario.lean:3`
- **Decisión:** La tabla de edades de las rentas vitalicias inmediatas ([LIRPF 25.3.a.2]) no asigna porcentaje a quien tiene exactamente 70 años: la última fila dice «más de 70 años» y la anterior «entre 66 y 69 años». La lectura aplicada por defecto extiende el 8 % a los 70 años cumplidos (`Criterios.edad70AplicaOcho`), y la literal deja esa edad sin porcentaje, que es lo que devuelve `porcentajeVitaliciaLiteral`.
- **Caso:** un rentista que constituye la renta vitalicia el día de su setenta cumpleaños: con el criterio por defecto tributa al 8 %; con la lectura literal no hay porcentaje que aplicar.
- **Fuente:** art. 25.3.a).2.º LIRPF en el texto consolidado (https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764), que no contiene ninguna fila para la edad de 70 años, y Manual práctico de Renta 2024 de la AEAT, «a) Seguros de rentas inmediatas, vitalicias o temporales», cuya tabla asigna el 8 por 100 a «70 o más años» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c05-rendimientos-capital-mobiliario/rendimientos-integrar-base-imponible-ahorro/rendimientos-operaciones-capitalizacion-seguros-vida-invalidez/seguros-rentas/seguros-rentas-inmediatas-vitalicias-temporales.html).

#### Criterio · [LIRPF 25.3] · `Criterios.edad70AplicaOcho`

- **Dónde:** `LeyEspanola/IRPF/CapitalMobiliario.lean:185`
- **Bifurcación:** Art. 25.3.a).2.º: la tabla de rentas vitalicias inmediatas salta de «entre 66 y 69 años» a «más de 70 años», de modo que la edad de 70 años exactos no tiene porcentaje. `true` = se le aplica el 8 % de la fila siguiente (lectura adoptada); `false` = se queda sin porcentaje, como dice el texto. Caso: un rentista que constituye la renta vitalicia al cumplir 70 años: con `true` el 8 % de cada anualidad es rendimiento del capital mobiliario; con `false` no hay porcentaje legal que aplicar. Fuente: art. 25.3.a).2.º LIRPF en el texto consolidado (https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764), que no contiene fila para los 70 años, y Manual práctico de Renta 2024 de la AEAT, «a) Seguros de rentas inmediatas, vitalicias o temporales», que asigna el 8 por 100 a «70 o más años» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c05-rendimientos-capital-mobiliario/rendimientos-integrar-base-imponible-ahorro/rendimientos-operaciones-capitalizacion-seguros-vida-invalidez/seguros-rentas/seguros-rentas-inmediatas-vitalicias-temporales.html).
- **Lectura por defecto:** `true`
- **Caso:** un rentista que constituye la renta vitalicia al cumplir 70 años: con `true` el 8 % de cada anualidad es rendimiento del capital mobiliario; con `false` no hay porcentaje legal que aplicar.
- **Fuente:** art. 25.3.a).2.º LIRPF en el texto consolidado (https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764), que no contiene fila para los 70 años, y Manual práctico de Renta 2024 de la AEAT, «a) Seguros de rentas inmediatas, vitalicias o temporales», que asigna el 8 por 100 a «70 o más años» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c05-rendimientos-capital-mobiliario/rendimientos-integrar-base-imponible-ahorro/rendimientos-operaciones-capitalizacion-seguros-vida-invalidez/seguros-rentas/seguros-rentas-inmediatas-vitalicias-temporales.html).

#### Interpretación · [LIRPF 25.3] · `def porcentajeVitaliciaLiteral`

- **Dónde:** `LeyEspanola/IRPF/CapitalMobiliario.lean:725`
- **Decisión:** la última fila dice «más de 70 años» y la anterior «entre 66 y 69 años», de modo que la edad de 70 años exactos queda fuera de la tabla; esta lectura estricta es la que expone `porcentajeVitaliciaLiteral`, y `Criterios.edad70AplicaOcho` decide si se le aplica el 8 %.
- **Caso:** un rentista que constituye la renta vitalicia al cumplir 70 años: aquí no hay porcentaje, y con el criterio por defecto se le aplica el 8 %.
- **Fuente:** art. 25.3.a).2.º LIRPF en el texto consolidado (https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764).

#### Interpretación · [LIRPF 25.3] · `theorem vitalicia_no_crece`

- **Dónde:** `LeyEspanola/IRPF/CapitalMobiliario.lean:830`
- **Decisión:** la serie solo es monótona si antes se resuelve la laguna de la edad de 70 años; con `Criterios.edad70AplicaOcho` la serie baja de 20 % a 8 % y se mantiene, y sin el criterio esa edad se queda sin porcentaje y el 8 % posterior sube respecto del 0 % anterior.
- **Caso:** un rentista de 70 años: sin el criterio, a los 69 años se aplica el 20 %, a los 70 nada y a los 71 el 8 %, de modo que el porcentaje crece con la edad.
- **Fuente:** art. 25.3.a).2.º LIRPF en el texto consolidado (https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764), cuya última fila es «8 por ciento, cuando el perceptor tenga más de 70 años».

#### Interpretación · [LIRPF 25.3] · `def RentaDiferida.aniosDeReparto`

- **Dónde:** `LeyEspanola/IRPF/CapitalMobiliario.lean:1004`
- **Decisión:** el texto manda incrementar el porcentaje «en la rentabilidad obtenida hasta la constitución de la renta, en la forma que reglamentariamente se determine»; el reparto que se aplica es el del art. 18.2 del Reglamento del Impuesto.
- **Caso:** una renta temporal de cuatro años reparte su rentabilidad en cuatro cuotas y una vitalicia en diez.
- **Fuente:** art. 18.2 del Reglamento del Impuesto, aprobado por Real Decreto 439/2007, de 30 de marzo (https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).


### Artículo 26

#### Simplificación · [LIRPF 26.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CapitalMobiliario.lean:3`
- **Decisión:** El gasto deducible del art. 26.1.a) se recibe como clase e importe (`Gasto`) sin comprobar quién lo repercute: el texto solo admite los importes que repercutan las empresas de servicios de inversión, entidades de crédito u otras entidades financieras por el servicio de depósito o de administración de valores ([LIRPF 26.1.a]).
- **Caso:** una comisión de custodia de 100 euros cobrada por una sociedad gestora no financiera se deduce como gasto de administración y depósito, aunque el texto no la ampara.
- **Fuente:** art. 26.1.a) LIRPF, párrafo primero, en el texto consolidado citado.


### Artículo 27

#### Interpretación · [LIRPF 27.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ActividadesEconomicas.lean:3`
- **Decisión:** El art. 27.1, párrafo segundo, enumera actividades con las palabras «En particular»: la enumeración no añade ni quita requisitos, solo ejemplifica la regla del párrafo primero. Por eso la clase de actividad no interviene en la calificación (`clase_no_altera_calificacion`).
- **Caso:** un abogado por cuenta ajena percibe rendimientos del trabajo aunque su clase sea «profesión liberal»; un abogado por cuenta propia, rendimientos de actividad económica.
- **Fuente:** LIRPF art. 27.1 (BOE-A-2006-20764): «En particular, tienen esta consideración los rendimientos de las actividades extractivas ... y el ejercicio de profesiones liberales, artísticas y deportivas».

#### Criterio · [LIRPF 27.2] · `Criterios.personaEmpleadaArrendamientoPorActividad`

- **Dónde:** `LeyEspanola/IRPF/ActividadesEconomicas.lean:180`
- **Bifurcación:** Art. 27.2: el arrendamiento es actividad económica cuando «para la ordenación de esta se utilice, al menos, una persona empleada con contrato laboral y a jornada completa». `true` = la persona se computa para la actividad en su conjunto (lectura adoptada); `false` = se exige una persona por cada inmueble arrendado. Caso: cinco pisos alquilados con una empleada a jornada completa: con `true` hay actividad económica; con `false`, no. Fuente: LIRPF art. 27.2 (BOE-A-2006-20764): «se entenderá que el arrendamiento de inmuebles se realiza como actividad económica, únicamente cuando para la ordenación de esta se utilice, al menos, una persona empleada».
- **Lectura por defecto:** `true`
- **Caso:** cinco pisos alquilados con una empleada a jornada completa: con `true` hay actividad económica; con `false`, no.
- **Fuente:** LIRPF art. 27.2 (BOE-A-2006-20764): «se entenderá que el arrendamiento de inmuebles se realiza como actividad económica, únicamente cuando para la ordenación de esta se utilice, al menos, una persona empleada».

#### Criterio · [LIRPF 27.2] · `Criterios.personaEmpleadaArrendamientoPuedeSerFamiliar`

- **Dónde:** `LeyEspanola/IRPF/ActividadesEconomicas.lean:190`
- **Bifurcación:** Art. 27.2: la persona empleada puede ser un familiar del arrendador. `true` = sí, si hay contrato laboral y jornada completa (lectura adoptada, porque el precepto no excluye a nadie); `false` = solo se computan personas ajenas a la familia. Caso: arrendador que contrata a su hijo con contrato laboral y jornada completa: con `true` el arrendamiento es actividad económica; con `false`, no. Fuente: LIRPF art. 27.2 (BOE-A-2006-20764), que exige «contrato laboral y a jornada completa» sin excluir a los familiares.
- **Lectura por defecto:** `true`
- **Caso:** arrendador que contrata a su hijo con contrato laboral y jornada completa: con `true` el arrendamiento es actividad económica; con `false`, no.
- **Fuente:** LIRPF art. 27.2 (BOE-A-2006-20764), que exige «contrato laboral y a jornada completa» sin excluir a los familiares.


### Artículo 28

#### Interpretación · [LIRPF 28.1] [LIRPF 28] [LIRPF 28.2] [LIRPF 16.3] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ActividadesEconomicas.lean:3`
- **Decisión:** El art. 28.1 remite a las normas del Impuesto sobre Sociedades y añade las reglas especiales de los arts. 28, 30 y 31 «para la estimación directa» y «para la estimación objetiva». Se entiende que las reglas generales del art. 28 alcanzan también a la estimación indirecta, que no tiene reglas propias de cuantificación en la LIRPF.
- **Caso:** en una estimación indirecta las ganancias de los elementos afectos siguen cuantificándose fuera del rendimiento de la actividad, porque el art. 28.2 no distingue por método.
- **Fuente:** LIRPF art. 28.1 y 28.2 (BOE-A-2006-20764); art. 16.3 para la remisión a la LGT.

#### Simplificación · [LIRPF 28.4] [LIRPF 32.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ActividadesEconomicas.lean:3`
- **Decisión:** El carácter «notoriamente inferior» al valor de mercado del art. 28.4 y la cualificación «notoriamente irregular en el tiempo» del art. 32.1 se reciben como parámetros (`Bool`), porque el texto no los cuantifica.
- **Caso:** una cesión de un local por 300 € mensuales cuando el mercado son 1.200 € solo computa por 1.200 € si el contribuyente marca el parámetro de «notoriamente inferior»; la diferencia no la decide la aritmética.
- **Fuente:** LIRPF arts. 28.4 y 32.1 (BOE-A-2006-20764), que usan «notoriamente» sin umbral.


### Artículo 30

#### Criterio · [LIRPF 30.2] [LIRPF 9.3] · `Criterios.manutencionExigeDesplazamiento`

- **Dónde:** `LeyEspanola/IRPF/ActividadesEconomicas.lean:162`
- **Bifurcación:** Art. 30.2.5.ª.c): la ley exige gastos «incurridos en el desarrollo de la actividad económica» y remite a «los límites cuantitativos establecidos reglamentariamente para las dietas y asignaciones para gastos normales de manutención de los trabajadores», que el RIRPF fija para los desplazamientos a municipio distinto del de trabajo y residencia. `false` = solo se toman los límites cuantitativos, sin exigir desplazamiento (lectura adoptada, porque la letra remite a los límites y no al supuesto); `true` = se exige además el desplazamiento. Caso: una comida de 20 € pagada con tarjeta en el restaurante de al lado del despacho, sin desplazamiento: con `false` se deduce dentro del límite diario; con `true` no se deduce nada. Fuente: LIRPF art. 30.2.5.ª.c) y RIRPF art. 9.3 (BOE-A-2006-20764 y BOE-A-2007-6820).
- **Lectura por defecto:** `false`
- **Caso:** una comida de 20 € pagada con tarjeta en el restaurante de al lado del despacho, sin desplazamiento: con `false` se deduce dentro del límite diario; con `true` no se deduce nada.
- **Fuente:** LIRPF art. 30.2.5.ª.c) y RIRPF art. 9.3 (BOE-A-2006-20764 y BOE-A-2007-6820).

#### Criterio · [LIRPF 30.2] · `Criterios.retribucionFamiliarSeLimitaAlValorDeMercado`

- **Dónde:** `LeyEspanola/IRPF/ActividadesEconomicas.lean:172`
- **Bifurcación:** Art. 30.2.2.ª: las retribuciones del cónyuge o los hijos menores se deducen «siempre que no sean superiores a las de mercado». `true` = si las superan, se deduce hasta el valor de mercado (lectura adoptada); `false` = si las superan, no se deduce nada. Caso: retribución estipulada de 30.000 € y de mercado de 24.000 €: con `true` se deducen 24.000 €; con `false`, 0 €. Fuente: LIRPF art. 30.2.2.ª (BOE-A-2006-20764): «se deducirán ... las retribuciones estipuladas con cada uno de ellos, siempre que no sean superiores a las de mercado».
- **Lectura por defecto:** `true`
- **Caso:** retribución estipulada de 30.000 € y de mercado de 24.000 €: con `true` se deducen 24.000 €; con `false`, 0 €.
- **Fuente:** LIRPF art. 30.2.2.ª (BOE-A-2006-20764): «se deducirán ... las retribuciones estipuladas con cada uno de ellos, siempre que no sean superiores a las de mercado».

#### Criterio · [LIRPF 30.2] [LIRPF 32.2] · `Criterios.criteriosDeActividades`

- **Dónde:** `LeyEspanola/IRPF/LiquidacionAutonomo.lean:277`
- **Bifurcación:** Criterios del módulo de actividades económicas que el flujo hereda al cuantificar las reglas especiales del art. 30.2: manutención con o sin desplazamiento, retribución familiar por encima del valor de mercado y acumulación de los adicionales del art. 32.2.1.º. El flujo no los reinterpreta: los pasa tal cual, de modo que la bifurcación se decide una sola vez en el módulo que formaliza el precepto. Caso: con `acumulaAdicionales32_2 := false`, un autónomo con rendimiento neto de 10.000 euros y discapacidad del 33 por ciento deduce 6.498 euros de adicional en lugar de 9.998. Fuente: LIRPF art. 32.2.1.º (BOE-A-2006-20764): «Adicionalmente, el rendimiento neto de estas actividades económicas se minorará en las siguientes cuantías: a) ... b) ...».
- **Lectura por defecto:** `{}`
- **Caso:** con `acumulaAdicionales32_2 := false`, un autónomo con rendimiento neto de 10.000 euros y discapacidad del 33 por ciento deduce 6.498 euros de adicional en lugar de 9.998.
- **Fuente:** LIRPF art. 32.2.1.º (BOE-A-2006-20764): «Adicionalmente, el rendimiento neto de estas actividades económicas se minorará en las siguientes cuantías: a) ... b) ...».


### Artículo 31

#### Fricción · [LIRPF 31.1] [LIRPF 32.2] [LIRPF 31] [LIRPF 2.3] [LIRPF 30.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ActividadesEconomicas.lean:3`
- **Decisión:** * Los límites del art. 31.1.3.ª.b).a´) y c) del texto consolidado de la LIRPF son 150.000, 75.000 y 150.000 euros, pero la DT 32.ª los fija en 250.000, 125.000 y 250.000 para los ejercicios 2016 a 2027. El RIRPF, en su art. 32.2, sigue redactado con las cifras legales sin actualizar. El módulo aplica la disposición transitoria, que es norma legal posterior y especial.
- **Caso:** en 2026 un contribuyente con 200.000 € de rendimientos íntegros no agrícolas no está excluido de los módulos (200.000 ≤ 250.000), mientras que con el texto del art. 31 sin la DT 32.ª sí lo estaría (200.000 > 150.000).
- **Fuente:** LIRPF art. 31.1.3.ª y DT 32.ª (BOE-A-2006-20764, última actualización 25/11/2026, que recoge la modificación del art. 2.3 del Real Decreto-ley 43/2026, de 24 de noviembre) y RIRPF art. 32.2 (BOE-A-2007-6820). * El art. 30.1 limita la modalidad simplificada por la cifra de negocios «del conjunto de actividades desarrolladas por el contribuyente», mientras que el art. 31.1.3.ª.b) extiende el cómputo de los rendimientos íntegros al cónyuge, descendientes, ascendientes y entidades en atribución cuando las actividades son idénticas o similares y hay dirección común. La asimetría es del texto: en la simplificada no se computa la cifra de negocios de la familia.

#### Simplificación · [LIRPF 31.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ActividadesEconomicas.lean:3`
- **Decisión:** La elevación al año del volumen de ingresos del art. 31.1.3.ª.b) se calcula por extrapolación lineal de los días de ejercicio, con año de 365 días, porque el texto no fija la fórmula.
- **Caso:** 40.000 € de ingresos en 6 meses (180 días) se elevan a 81.111,11 € (40.000 × 365 / 180) y superan los 75.000 € de facturación con empresarios, mientras que los 40.000 € sin elevar no los superan.
- **Fuente:** LIRPF art. 31.1.3.ª.b) (BOE-A-2006-20764): «Cuando en el año inmediato anterior se hubiese iniciado una actividad, el volumen de ingresos se elevará al año», sin más precisiones.

#### Interpretación · [LIRPF 31.1] [LIRPF 34.3] [LIRPF 30.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ActividadesEconomicas.lean:3`
- **Decisión:** El art. 31.1.5.ª obliga a determinar el rendimiento «por el método de estimación directa durante los tres años siguientes» a la renuncia o exclusión de la objetiva, sin decir la modalidad; el RIRPF la concreta en la simplificada (art. 34.3). El módulo formaliza la obligación de estimación directa y deja la modalidad a la regla del art. 30.1, que depende de la cifra de negocios.
- **Caso:** quien renuncia a los módulos con 700.000 € de cifra de negocios pasa a la modalidad normal, porque no alcanza el umbral del art. 30.1.
- **Fuente:** LIRPF art. 31.1.5.ª (BOE-A-2006-20764) y RIRPF art. 34.3 (BOE-A-2007-6820).


### Artículo 32

#### Simplificación · [LIRPF 32.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ActividadesEconomicas.lean:3`
- **Decisión:** El período de generación de los rendimientos del art. 32.1 se computa en meses: 24 meses para los «dos años» del texto.
- **Caso:** un rendimiento generado en 25 meses se reduce; uno generado en 24 meses exactos, no, porque el texto exige un período «superior a dos años».
- **Fuente:** LIRPF art. 32.1 (BOE-A-2006-20764): «con un período de generación superior a dos años».

#### Criterio · [LIRPF 32.2] · `Criterios.acumulaAdicionales32_2`

- **Dónde:** `LeyEspanola/IRPF/ActividadesEconomicas.lean:198`
- **Bifurcación:** Art. 32.2.1.º: ¿se acumulan las letras a) y b) cuando concurren sus supuestos? `true` = sí (lectura adoptada, por el «Adicionalmente ... se minorará en las siguientes cuantías»); `false` = solo se aplica la de mayor importe. Caso: persona con discapacidad del 33 % y rendimiento neto de 10.000 €: con `true`, 2.000 + 6.498 + 3.500 = 11.998 €, cortados en 10.000 €; con `false`, 2.000 + 6.498 = 8.498 €. Fuente: LIRPF art. 32.2.1.º (BOE-A-2006-20764): «Adicionalmente, el rendimiento neto de estas actividades económicas se minorará en las siguientes cuantías: a) ... b) ...».
- **Lectura por defecto:** `true`
- **Caso:** persona con discapacidad del 33 % y rendimiento neto de 10.000 €: con `true`, 2.000 + 6.498 + 3.500 = 11.998 €, cortados en 10.000 €; con `false`, 2.000 + 6.498 = 8.498 €.
- **Fuente:** LIRPF art. 32.2.1.º (BOE-A-2006-20764): «Adicionalmente, el rendimiento neto de estas actividades económicas se minorará en las siguientes cuantías: a) ... b) ...».

#### Fricción · [LIRPF 32.2] [LIRPF 30.2] [LIRPF 26.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/LiquidacionAutonomo.lean:10`
- **Decisión:** el art. 32.2.2.º.a) declara la reducción de 2.000 euros incompatible con la regla 4.ª del art. 30.2 —el gasto de difícil justificación—, que el art. 30.2.4.ª permite en la misma modalidad simplificada. El RIRPF no resuelve el choque como prohibición sino como opción del contribuyente: el porcentaje del 5 por ciento «no resultará de aplicación … cuando el contribuyente opte por la aplicación de la reducción prevista en el artículo 26.1 de este Reglamento» (art. 30.2.ª, párrafo 2.º, que remite a la reducción del art. 32.2.1.º de la Ley). `ActividadesEconomicas` lo resuelve en `cumpleRequisitoA` con el campo `aplicaRegla4Art30_2`, que el flujo deriva del gasto efectivamente practicado, y el flujo declara la opción en `DatosActividadEconomica.optaPorLaReduccion32_2`: en la simplificada se toma el 5 por ciento o los 2.000 euros, y optar por la reducción exige además cumplir los requisitos del número 2.º del art. 32.2 ([RIRPF 26.1]).
- **Caso:** 30.000 euros de ingresos y 6.000 de gastos, con rentas no exentas por encima de 12.000. Sin optar por la reducción, el 5 por ciento da 1.200 euros de gasto, el rendimiento neto previo es 22.800 y la del número 3.º no procede; optando por la reducción, el gasto de difícil justificación es 0, el rendimiento neto previo es 24.000 y la reducción de 2.000 lo deja en 22.000, 800 euros menos.
- **Fuente:** LIRPF art. 30.2.4.ª y art. 32.2.2.º.a) (BOE-A-2006-20764) y RIRPF art. 30.2.ª, párrafo 2.º (BOE-A-2007-6820): «No obstante, no resultará de aplicación dicho porcentaje de deducción cuando el contribuyente opte por la aplicación de la reducción prevista en el artículo 26.1 de este Reglamento».

#### Laguna · [LIRPF 32.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/LiquidacionAutonomo.lean:10`
- **Decisión:** el art. 32.2.4.º prohíbe que el saldo de las reducciones del apartado 2 sea negativo, pero no dice qué ocurre con el exceso de la reducción cuando el rendimiento neto es menor, ni si ese exceso puede aplicarse en el ejercicio siguiente. El flujo acota la reducción al rendimiento neto positivo, que es la lectura que el texto permite, y pierde el exceso.
- **Caso:** rendimiento neto de 1.500 euros y reducción de 2.000: se reducen 1.500 y los 500 restantes no aparecen en ningún ejercicio posterior.
- **Fuente:** LIRPF art. 32.2.4.º (BOE-A-2006-20764).

#### Interpretación · [LIRPF 32.2] · `def rentasNoExentas`

- **Dónde:** `LeyEspanola/IRPF/LiquidacionAutonomo.lean:562`
- **Decisión:** por «rentas» se toma el rendimiento neto de la actividad y las rentas netas del contribuyente en las demás fuentes, no los ingresos íntegros, porque el precepto mide el límite de la reducción que se practica sobre el neto.
- **Caso:** un autónomo con 20.000 euros de ingresos y 12.000 de gastos tiene 8.000 de rentas y entra en el número 3.º; medido por los ingresos íntegros, 20.000, se quedaría fuera.
- **Fuente:** LIRPF art. 32.2.3.º (BOE-A-2006-20764): «los contribuyentes con rentas no exentas inferiores a 12.000 euros, incluidas las de la propia actividad económica, podrán reducir el rendimiento neto de las actividades económicas».


### Artículo 33

#### Interpretación · [LIRPF 33.4] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/GananciasPatrimoniales.lean:3`
- **Decisión:** El art. 33.4.b) exime las ganancias de quienes transmiten su vivienda habitual «por mayores de 65 años»: la frontera se alcanza al cumplir los 65, no al día siguiente, porque la edad se computa por años cumplidos. `RequisitoSubjetivo334` toma `65 ≤ edad`.
- **Caso:** quien vende su vivienda habitual el mismo día en que cumple 65 años está exento; quien la vende con 64 años y sin dependencia severa ni gran dependencia, no.
- **Fuente:** art. 33.4.b) LIRPF y art. 315 del Código Civil («la mayor edad empieza a los dieciocho años cumplidos»), que fija el cómputo de la edad por años cumplidos (https://www.boe.es/buscar/act.php?id=BOE-A-1889-4763).

#### Interpretación · [LIRPF 33.4] [LIRPF 41] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/GananciasPatrimoniales.lean:3`
- **Decisión:** El art. 33.4.b) no distingue el pleno dominio de la nuda propiedad. Se entiende que quien transmite la nuda propiedad reservándose el usufructo vitalicio transmite su vivienda habitual y queda exento, mientras que quien solo tiene la nuda propiedad porque el pleno dominio ya está desmembrado a favor de un usufructuario distinto no transmite una vivienda habitual propia y no queda exento; lo modela `TransmisionVivienda334` con `SituacionDominial`.
- **Caso:** un viudo de 70 años vende la nuda propiedad de su piso reservándose el usufructo vitalicio: exento; si el usufructo vitalicio lo tiene su hermana y él solo es nudo propietario, la venta de la nuda propiedad no está exenta.
- **Fuente:** art. 33.4.b) LIRPF, que exime la ganancia de «la transmisión de su vivienda habitual», y art. 41 bis.3 del RD 439/2007, que exige que la edificación «constituya su vivienda habitual en ese momento» para el transmitente.

#### Interpretación · [LIRPF 33.4] · `def RequisitoSubjetivo334`

- **Dónde:** `LeyEspanola/IRPF/GananciasPatrimoniales.lean:539`
- **Decisión:** la expresión «mayores de 65 años» se computa por años cumplidos, de modo que la frontera es `65 ≤ edad` y no `65 < edad`; el precepto no fija un día de exceso sobre el 65.º cumpleaños.
- **Caso:** a los 65 años recién cumplidos la venta de la vivienda habitual está exenta; a los 64 solo si hay dependencia severa o gran dependencia.
- **Fuente:** art. 33.4.b) LIRPF y art. 315 del Código Civil, que fija el cómputo de la edad por años cumplidos ([LIRPF 33.4.b], https://www.boe.es/buscar/act.php?id=BOE-A-1889-4763); los grados de dependencia son los del art. 26.1 de la Ley 39/2006, de 14 de diciembre.

#### Interpretación · [LIRPF 33.4] · `def SituacionDominial.exenta334`

- **Dónde:** `LeyEspanola/IRPF/GananciasPatrimoniales.lean:592`
- **Decisión:** el precepto habla de «la transmisión de su vivienda habitual» sin distinguir el desmembramiento del dominio; se distingue por el criterio de ocupación del art. 41 bis.3 del RD 439/2007.
- **Caso:** un viudo de 70 años vende la nuda propiedad de su piso reservándose el usufructo vitalicio: la ganancia está exenta; si el usufructo vitalicio lo tiene su hermana y él es solo nudo propietario, la misma venta no está exenta.
- **Fuente:** art. 33.4.b) LIRPF y art. 41 bis.3 del RD 439/2007, que exige que la edificación constituya la vivienda habitual del transmitente ([LIRPF 33.4.b], [RIRPF 41 bis.3]).

#### Interpretación · [LIRPF 33.4] [LIRPF 38.3] · `def exencionDelMayorDe65`

- **Dónde:** `LeyEspanola/IRPF/HerenciasYTransmisionesComplejas.lean:1189`
- **Decisión:** el texto no ordena acumular las dos vías ni prefiere una; se toma la mayor porque ambas son «podrán excluirse» y el resultado nunca puede superar la ganancia obtenida. No se modela la acumulación porque ninguna de las dos normas la autoriza para la misma ganancia.
- **Caso:** venta de la vivienda habitual por 300.000 € con una ganancia de 120.000 € y 240.000 € destinados a renta vitalicia: la vivienda excluye 120.000 € y la renta vitalicia 96.000 €; se aplica la primera.
- **Fuente:** arts. 33.4.b) y 38.3 LIRPF («podrán excluirse de gravamen»), sin regla de acumulación.

#### Simplificación · [LIRPF 33.5] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/FIFOValoresYCripto.lean:3`
- **Decisión:** El motor cuenta la pérdida diferida por la regla antiaplicación en unidades de la cartera que permanece en el patrimonio y la integra, en las letras f) y g), en proporción a las unidades que se transmiten después; en la letra e) la integra íntegra en cuanto se produce una transmisión posterior del elemento patrimonial.
- **Caso:** diferidos 2.000 € de pérdida con 0,2 bitcoin en cartera, transmitir los 0,2 bitcoin íntegros integra los 2.000 €; con la letra e) transmitir solo 0,1 bitcoin también integra los 2.000 €, porque la regla no prorratea.
- **Fuente:** art. 33.5, párrafo final, LIRPF («las pérdidas patrimoniales se integrarán a medida que se transmitan los valores o participaciones que permanezcan en el patrimonio del contribuyente»), que solo alcanza a los párrafos f) y g), frente a la letra e), que dice «esta pérdida patrimonial se integrará cuando se produzca la posterior transmisión del elemento patrimonial».

#### Criterio · [LIRPF 33.5] · `Criterios.laRecompraSonLosValoresQuePermanecen`

- **Dónde:** `LeyEspanola/IRPF/FIFOValoresYCripto.lean:208`
- **Bifurcación:** Art. 33.5.f) y g): ¿la recompra que activa la regla antiaplicación son los valores homogéneos que permanecen en el patrimonio del contribuyente (`true`, lectura adoptada) o también la propia adquisición de los valores que se transmiten cuando cae dentro del plazo (`false`)? Caso: comprar 100 acciones el 1 de febrero y venderlas todas con pérdida el 1 de marzo. Con la lectura adoptada la pérdida se computa, porque no queda ningún valor homogéneo en el patrimonio; con la otra se difiere siempre, porque la adquisición de esos mismos valores está dentro de los dos meses anteriores. Fuente: art. 33.5, párrafo final, LIRPF («las pérdidas patrimoniales se integrarán a medida que se transmitan los valores o participaciones que permanezcan en el patrimonio del contribuyente»), que liga la pérdida diferida a los valores que permanecen y no a los transmitidos.
- **Lectura por defecto:** `true`
- **Caso:** comprar 100 acciones el 1 de febrero y venderlas todas con pérdida el 1 de marzo. Con la lectura adoptada la pérdida se computa, porque no queda ningún valor homogéneo en el patrimonio; con la otra se difiere siempre, porque la adquisición de esos mismos valores está dentro de los dos meses anteriores.
- **Fuente:** art. 33.5, párrafo final, LIRPF («las pérdidas patrimoniales se integrarán a medida que se transmitan los valores o participaciones que permanezcan en el patrimonio del contribuyente»), que liga la pérdida diferida a los valores que permanecen y no a los transmitidos.

#### Criterio · [LIRPF 33.5] · `Criterios.criptoSeRigePorLaLetraE`

- **Dónde:** `LeyEspanola/IRPF/FIFOValoresYCripto.lean:219`
- **Bifurcación:** Art. 33.5.e): ¿la pérdida de la transmisión de un elemento patrimonial que no es valor ni participación —una criptomoneda— se rige por la letra e) (`true`, lectura adoptada), con ventana solo posterior de un año e integración íntegra en la transmisión posterior, o se trata como un valor no admitido a negociación de la letra g) (`false`), con ventana de un año en ambos sentidos e integración prorrateada? Caso: vender 1 bitcoin con 2.000 € de pérdida el 1 de marzo de 2020 y recomprar 0,2 bitcoin el 1 de diciembre de 2019. Con la lectura adoptada la pérdida se computa, porque la recompra es anterior; con la otra se difiere, porque la letra g) también mira el año anterior. Fuente: art. 33.5.e) LIRPF, que habla de «elementos patrimoniales» y de «el año siguiente», frente a las letras f) y g), que hablan de «valores o participaciones» admitidos o no a negociación en los mercados de la Directiva 2004/39/CE y de «el año anterior o posterior».
- **Lectura por defecto:** `true`
- **Caso:** vender 1 bitcoin con 2.000 € de pérdida el 1 de marzo de 2020 y recomprar 0,2 bitcoin el 1 de diciembre de 2019. Con la lectura adoptada la pérdida se computa, porque la recompra es anterior; con la otra se difiere, porque la letra g) también mira el año anterior.
- **Fuente:** art. 33.5.e) LIRPF, que habla de «elementos patrimoniales» y de «el año siguiente», frente a las letras f) y g), que hablan de «valores o participaciones» admitidos o no a negociación en los mercados de la Directiva 2004/39/CE y de «el año anterior o posterior».

#### Simplificación · [LIRPF 33.5] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/GananciasPatrimoniales.lean:3`
- **Decisión:** Los plazos en meses se cuentan de fecha a fecha y un año son doce meses.
- **Caso:** transmitido el 10 de enero de 2020 y readquirido el 9 de enero de 2021, hay 11 meses: la pérdida de un valor no cotizado es computable, porque la regla antiaplicación de la letra g) no alcanza ([LIRPF 33.5.g]).
- **Fuente:** art. 5.1 del Código Civil, aprobado por Real Decreto de 24 de julio de 1889 (https://www.boe.es/buscar/act.php?id=BOE-A-1889-4763): «si los plazos estuvieran fijados por meses o años, éstos se computarán de fecha a fecha».

#### Criterio · [LIRPF 33.5] · `Criterios.antiaplicacionProporcional`

- **Dónde:** `LeyEspanola/IRPF/GananciasPatrimoniales.lean:151`
- **Bifurcación:** Art. 33.5.f) y g): ¿la pérdida no computable es la parte proporcional a los valores homogéneos readquiridos o la totalidad de la pérdida? `true` = proporcional (lectura adoptada), porque el párrafo final difiere la pérdida «a medida que se transmitan los valores o participaciones que permanezcan en el patrimonio», lo que supone ligar cada parte de la pérdida a unos valores concretos. Caso: se transmiten 1.000 valores con una pérdida de 10.000 € y se readquieren 200 dentro del plazo: con la lectura proporcional se difieren 2.000 € y se computan 8.000 €; con la lectura global se difieren los 10.000 €. Fuente: art. 33.5.f) y g) y su párrafo final (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764).
- **Lectura por defecto:** `true`
- **Caso:** se transmiten 1.000 valores con una pérdida de 10.000 € y se readquieren 200 dentro del plazo: con la lectura proporcional se difieren 2.000 € y se computan 8.000 €; con la lectura global se difieren los 10.000 €.
- **Fuente:** art. 33.5.f) y g) y su párrafo final (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764).


### Artículo 34

#### Interpretación · [LIRPF 34.1] · `def importeGananciaPatrimonial`

- **Dónde:** `LeyEspanola/IRPF/GananciasPatrimoniales.lean:1059`
- **Decisión:** la letra b) toma el valor de mercado del elemento sin contrastarlo con ningún valor de adquisición, de modo que en esos supuestos el importe es positivo o nulo y nunca una pérdida.
- **Caso:** la incorporación de un bien del art. 37.1.l) valorado en 5.000 € da una ganancia de 5.000 €; si se contrastara con un valor de adquisición nulo, la ganancia sería la misma, pero una incorporación de un bien con cargas no podría generar pérdida.
- **Fuente:** art. 34.1.b) y art. 37.1.l) LIRPF (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764).

#### Simplificación · [LIRPF 34.2] · `def parteDeLaEnajenacion`

- **Dónde:** `LeyEspanola/IRPF/GananciasPatrimoniales.lean:1112`
- **Decisión:** el precepto manda distinguir «la parte del valor de enajenación que corresponda a cada componente del mismo» sin fijar con qué criterio; se reparte en proporción al valor de adquisición de cada componente, que es el único reparto que conserva la ganancia total del art. 34.1.a).
- **Caso:** vivienda adquirida por 80.000 € y mejorada con 20.000 €, vendida por 130.000 €: la parte de la enajenación que corresponde a las mejoras es 26.000 € (130.000 × 20.000 / 100.000) y la del inmueble 104.000 €, con 6.000 € y 24.000 € de ganancia; con un reparto a partes iguales las mejoras aportarían 65.000 € de enajenación y 45.000 € de ganancia.
- **Fuente:** art. 34.2 LIRPF («se distinguirá la parte del valor de enajenación que corresponda a cada componente del mismo»).

#### Simplificación · [LIRPF 34.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/HerenciasYTransmisionesComplejas.lean:5`
- **Decisión:** Todos los importes van en céntimos de euro y las operaciones con porcentajes truncan, como el resto de `LeyEspanola/IRPF/`.
- **Caso:** el 50 por 100 de un precio de venta de 100.001 céntimos son 50.000 céntimos por tramo, de modo que el reparto entre dos tramos deja un céntimo sin asignar a ninguno ([LIRPF 34.2]).
- **Fuente:** Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo más próximo); el truncamiento no altera ningún umbral ni requisito de los arts. 34 a 38 LIRPF.

#### Simplificación · [LIRPF 34.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/HerenciasYTransmisionesComplejas.lean:5`
- **Decisión:** El reparto del precio y de los gastos de venta entre los tramos se hace por el porcentaje de titularidad de cada uno, que es el criterio que el art. 34.2 usa para las mejoras y que aquí se aplica por analogía («la parte del valor de enajenación que corresponda a cada componente»).
- **Caso:** un piso del que el contribuyente tiene el 50 por 100 por compra y el 50 por 100 por herencia, vendido por 400.000 € con 4.000 € de gastos: a cada tramo le corresponden 200.000 € de precio y 2.000 € de gastos ([LIRPF 34.2]).
- **Fuente:** art. 34.2 LIRPF (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764).


### Artículo 35

#### Simplificación · [LIRPF 35.1] [LIRPF 37.2] [LIRPF 11] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/FIFOValoresYCripto.lean:3`
- **Decisión:** La parte proporcional del coste que corresponde a una transmisión parcial se calcula con división entera truncada y el resto permanece en el lote por diferencia, de modo que el coste de la cartera ni se crea ni se destruye.
- **Caso:** un lote de 3 unidades adquirido por 100 céntimos del que se venden 1 consume 33 céntimos de coste y deja 67 en el lote.
- **Fuente:** art. 35.1 LIRPF (el valor de adquisición es el importe real más los gastos inherentes) y art. 37.2 LIRPF (los transmitidos son los adquiridos en primer lugar). Que el resto permanezca en el lote, de modo que el coste total ni se cree ni se destruya, es la regla del apartado 2 del art. 11 de la Ley 46/1998, de 17 de diciembre, sobre introducción del euro, que impide alterar el importe por redondeos de operaciones intermedias; la división entera truncada —y no el redondeo al céntimo más próximo de su apartado 1— es la convención del módulo `LeyEspanola/IRPF/Tipos.lean`, y la diferencia nunca excede de un céntimo por lote.

#### Simplificación · [LIRPF 35.1] [LIRPF 35.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/FIFOValoresYCripto.lean:3`
- **Decisión:** Las comisiones de adquisición se suman al coste del lote y las de transmisión se restan del valor de transmisión; en la permuta y en el traspaso no se modelan comisiones del lado de lo recibido.
- **Caso:** comprar 1 bitcoin por 30.000 € con 100 € de comisión y venderlo por 40.000 € con 150 € de comisión da 9.750 € de ganancia (3.985.000 − 3.010.000 céntimos), no 10.000 €.
- **Fuente:** art. 35.1.b) LIRPF («los gastos y tributos inherentes a la adquisición, excluidos los intereses, que hubieran sido satisfechos por el adquirente») y art. 35.2 LIRPF («De este valor se deducirán los gastos y tributos a que se refiere la letra b) del apartado 1 en cuanto resulten satisfechos por el transmitente»).

#### Simplificación · [LIRPF 35.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/GananciasPatrimoniales.lean:3`
- **Decisión:** Todos los importes van en céntimos de euro y las operaciones con porcentajes usan división entera truncada, como el resto de `LeyEspanola/IRPF/`.
- **Caso:** un valor de adquisición de 1.000,00 € con 1.200,00 € de amortización acumulada da 0 €, no -200 €, porque la resta en `Nat` se trunca en cero ([LIRPF 35.1]).
- **Fuente:** art. 35.1 LIRPF («este valor se minorará en el importe de las amortizaciones») y art. 40.1 del RD 439/2007 (se computa en todo caso la amortización mínima), que impiden que la amortización supere el valor de adquisición en un caso regular.

#### Interpretación · [LIRPF 35.1] [LIRPF 36] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/HerenciasYTransmisionesComplejas.lean:5`
- **Decisión:** La cuota del Impuesto sobre Sucesiones y Donaciones satisfecha por el heredero o donatario es un «tributo inherente a la adquisición» del art. 35.1.b) y se suma siempre al valor del bien, sin quedar cubierta por el tope del mercado. No es una opción de cálculo: el precepto no excluye ningún tributo y el heredero la satisface como adquirente.
- **Caso:** un piso heredado valorado en 200.000 € a efectos del Impuesto sobre Sucesiones y Donaciones, con 20.000 € de cuota de ese impuesto y 2.000 € de notaría, vendido por 250.000 €: el valor de adquisición son 222.000 € y la ganancia 28.000 €; sin computar la cuota del impuesto la ganancia sería 48.000 € ([LIRPF 35.1.b)], [LIRPF 36]).
- **Fuente:** art. 35.1.b) LIRPF («los gastos y tributos inherentes a la adquisición, excluidos los intereses, que hubieran sido satisfechos por el adquirente») y Manual práctico de Renta 2025 de la AEAT, «Reglas generales de cálculo», que incluye entre esos tributos el «Impuesto sobre Sucesiones o Donaciones si la adquisición se realizó a título gratuito».

#### Criterio · [LIRPF 35.2] · `Criterios.mercadoAntesDeGastos`

- **Dónde:** `LeyEspanola/IRPF/GananciasPatrimoniales.lean:162`
- **Bifurcación:** Art. 35.2: ¿el límite del valor normal de mercado se aplica al importe real antes de deducir los gastos y tributos de la transmisión (`true`, lectura adoptada) o después (`false`)? El texto sustituye el «importe real del valor de enajenación» y solo después manda deducir los gastos. Caso: se transmite por 8.000 € un bien cuyo valor normal de mercado es 9.000 €, con 500 € de gastos satisfechos por el transmitente: con `true` el valor de transmisión es 8.500 € (9.000 - 500); con `false`, 9.000 €, porque el precio efectivo menos gastos (7.500 €) no supera el de mercado. Fuente: art. 35.2 LIRPF, párrafos 1 y 3 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764).
- **Lectura por defecto:** `true`
- **Caso:** se transmite por 8.000 € un bien cuyo valor normal de mercado es 9.000 €, con 500 € de gastos satisfechos por el transmitente: con `true` el valor de transmisión es 8.500 € (9.000 - 500); con `false`, 9.000 €, porque el precio efectivo menos gastos (7.500 €) no supera el de mercado.
- **Fuente:** art. 35.2 LIRPF, párrafos 1 y 3 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764).


### Artículo 36

#### Interpretación · [LIRPF 36] [LIRPF 35.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/HerenciasYTransmisionesComplejas.lean:5`
- **Decisión:** El art. 36, párrafo 1, remite a «las reglas del artículo anterior», de modo que el valor de adquisición lucrativo es el valor del Impuesto sobre Sucesiones y Donaciones con el tope del mercado más los gastos y tributos inherentes a la adquisición del art. 35.1.b), y el de transmisión es el precio menos los gastos y tributos satisfechos por el transmitente del art. 35.2.
- **Caso:** heredar un piso valorado en 200.000 € a efectos del Impuesto sobre Sucesiones y Donaciones y venderlo al mismo valor con 3.000 € de gastos de la herencia da una pérdida de 3.000 €, no una ganancia nula ([LIRPF 36], [LIRPF 35.1.b)]).
- **Fuente:** art. 36, párrafo 1, LIRPF («se aplicarán las reglas del artículo anterior») y art. 35.1.b) y 35.2 LIRPF.

#### Interpretación · [LIRPF 36] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/HerenciasYTransmisionesComplejas.lean:5`
- **Decisión:** El tope del valor de mercado del art. 36 acota «el importe real de los valores respectivos», es decir, el valor que resulta de las normas del Impuesto sobre Sucesiones y Donaciones, y no el valor más los gastos, que se suman después por el art. 35.1.b). Alcanza a «los valores respectivos» de cada adquisición, de modo que se aplica tramo a tramo y no sobre la suma: la sobrevaloración de un tramo no se compensa con la infravaloración de otro.
- **Caso:** bien heredado con valor del Impuesto sobre Sucesiones y Donaciones de 200.000 €, mercado de 201.000 € y 5.000 € de gastos: el valor de adquisición es 205.000 €, no 201.000 €; y dos tramos del 50 por 100, uno valorado en 150.000 € con mercado de 100.000 € y otro en 50.000 € con mercado de 100.000 €, dan 150.000 € de valor de adquisición por tramos y 200.000 € si el tope se aplicara a la suma ([LIRPF 36]).
- **Fuente:** art. 36, párrafo 1, LIRPF («tomando por importe real de los valores respectivos aquéllos que resulten de la aplicación de las normas del Impuesto sobre Sucesiones y Donaciones, sin que puedan exceder del valor de mercado») y art. 35.1.b) LIRPF.


### Artículo 37

#### Interpretación · [LIRPF 37.1] [LIRPF 94.1] [LIRPF 33.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/FIFOValoresYCripto.lean:3`
- **Decisión:** La permuta cripto-cripto es una alteración patrimonial sujeta: el art. 37.1.h) determina la ganancia o pérdida «por la diferencia entre el valor de adquisición del bien o derecho que se cede y el mayor de los dos siguientes: – El valor de mercado del bien o derecho entregado. – El valor de mercado del bien o derecho que se recibe a cambio», y la ley no contempla para ella un diferimiento equivalente al del art. 94.1 para los fondos.
- **Caso:** permutar 1 bitcoin comprado por 10.000 € por 1 ether cuando el bitcoin vale 40.000 € y el ether 39.000 € deja una ganancia de 30.000 €.
- **Fuente:** art. 37.1.h) LIRPF y art. 33.1 LIRPF, que sujeta las variaciones patrimoniales salvo que la ley las califique de otra forma.

#### Interpretación · [LIRPF 37.1] [LIRPF 35.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/FIFOValoresYCripto.lean:3`
- **Decisión:** El art. 37.1.h) fija el valor de la transmisión, pero no el de adquisición del bien recibido a cambio. Este módulo lo anota por el mayor de los dos valores de mercado (`true`, lectura adoptada), que es lo coherente con la valoración de la transmisión y con el art. 37.1.b), párrafo 3, y con el art. 37.1.d), párrafo final; el criterio `loteRecibidoAlMayorDeLosDos := false` lo anota, en cambio, por el valor de mercado de lo que se recibe, que es la lectura literal del art. 35.1.a) («el importe real por el que dicha adquisición se hubiera efectuado»).
- **Caso:** permutar un bitcoin que vale 40.000 € por un ether que vale 39.000 €: con la lectura adoptada el ether entra por 40.000 € y no se fabrica una pérdida latente de 1.000 €; con la otra entra por 39.000 €.
- **Fuente:** art. 37.1.h) LIRPF, que solo valora la transmisión, y art. 35.1.a) LIRPF, que remite al importe real de la adquisición; ninguna de las dos fija cuál es ese importe cuando lo adquirido no se compra, sino que se permuta.

#### Criterio · [LIRPF 37.1] [LIRPF 35.1] · `Criterios.loteRecibidoAlMayorDeLosDos`

- **Dónde:** `LeyEspanola/IRPF/FIFOValoresYCripto.lean:231`
- **Bifurcación:** Art. 37.1.h) y 35.1.a): ¿el lote recibido en la permuta se anota por el mayor de los dos valores de mercado (`true`, lectura adoptada) o por el valor de mercado del bien que se recibe (`false`)? Caso: permutar un bitcoin que vale 40.000 € por un ether que vale 39.000 €: con la lectura adoptada el ether entra por 40.000 €, y con la otra por 39.000 €, 1.000 € menos. Fuente: art. 37.1.h) LIRPF, que solo fija el valor de la transmisión, y art. 35.1.a) LIRPF, que remite al «importe real por el que dicha adquisición se hubiera efectuado».
- **Lectura por defecto:** `true`
- **Caso:** permutar un bitcoin que vale 40.000 € por un ether que vale 39.000 €: con la lectura adoptada el ether entra por 40.000 €, y con la otra por 39.000 €, 1.000 € menos.
- **Fuente:** art. 37.1.h) LIRPF, que solo fija el valor de la transmisión, y art. 35.1.a) LIRPF, que remite al «importe real por el que dicha adquisición se hubiera efectuado».

#### Criterio · [LIRPF 37.1] [LIRPF 1.22] · `Criterios.derechosDeSuscripcionReducenValorDeAdquisicion`

- **Dónde:** `LeyEspanola/IRPF/GananciasPatrimoniales.lean:171`
- **Bifurcación:** Art. 37.1.a) y b): ¿el importe obtenido por la transmisión de derechos de suscripción minora el valor de adquisición de los valores de los que proceden (`true`) o es una ganancia patrimonial íntegra del período (`false`, lectura adoptada)? La redacción vigente desde el 1 de enero de 2017 (art. 1.22 de la Ley 26/2014) suprimió la minoración, que sí decía la redacción anterior. Caso: 200 € de derechos de suscripción de unas acciones adquiridas por 1.000 €: con `false` se computan 200 € de ganancia y el valor de adquisición sigue siendo 1.000 €; con `true`, la ganancia es 0 € y el valor de adquisición baja a 800 €. Fuente: art. 37.1.a), párrafo 2, y 37.1.b), párrafo 5, LIRPF en la redacción del art. 1.22 de la Ley 26/2014, de 27 de noviembre, con entrada en vigor el 1 de enero de 2017 (disposición final 6 de la misma Ley), frente al párrafo 2 de la redacción anterior.
- **Lectura por defecto:** `false`
- **Caso:** 200 € de derechos de suscripción de unas acciones adquiridas por 1.000 €: con `false` se computan 200 € de ganancia y el valor de adquisición sigue siendo 1.000 €; con `true`, la ganancia es 0 € y el valor de adquisición baja a 800 €.
- **Fuente:** art. 37.1.a), párrafo 2, y 37.1.b), párrafo 5, LIRPF en la redacción del art. 1.22 de la Ley 26/2014, de 27 de noviembre, con entrada en vigor el 1 de enero de 2017 (disposición final 6 de la misma Ley), frente al párrafo 2 de la redacción anterior.

#### Interpretación · [LIRPF 37.1] · `def gananciaComputablePorSiniestro`

- **Dónde:** `LeyEspanola/IRPF/GananciasPatrimoniales.lean:1752`
- **Decisión:** el exceso de la parte de valor de adquisición destruida sobre la indemnización no se computa como pérdida patrimonial en este supuesto.
- **Caso:** un bien adquirido por 10.000 € con un siniestro que destruye la mitad se indemniza con 4.000 €: el resultado es 0 € y no una pérdida de 1.000 €; si la indemnización es de 8.000 €, la ganancia es 3.000 €.
- **Fuente:** art. 37.1.g) LIRPF, párrafo único.

#### Simplificación · [LIRPF 37.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/FIFOValoresYCripto.lean:3`
- **Decisión:** Las cantidades se anotan en la unidad mínima divisible de cada valor, sin decimales: satoshis para las criptomonedas y millonésimas de participación para los fondos.
- **Caso:** 0,5 bitcoin son `50000000` unidades y 12,345678 participaciones son `12345678`.
- **Fuente:** no hay norma que fije la unidad de cuenta: el art. 37.2 LIRPF no la regula, y ni la LIRPF ni el Reglamento de desarrollo de la Ley 35/2003 aprobado por el RD 1082/2012, de 13 de julio, fijan seis decimales para las participaciones. La anotación en millonésimas es una convención interna del modelo y el bitcoin se divide en cien millones de satoshis por un hecho técnico, no jurídico.

#### Simplificación · [LIRPF 37.2] [LIRPF 35.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/FIFOValoresYCripto.lean:3`
- **Decisión:** Toda adquisición anota unidades: las carteras que maneja el motor no tienen lotes vacíos, y ese invariante (`SinLotesVacios`) es la hipótesis con la que se demuestra que transmitir toda la cartera la deja vacía.
- **Caso:** un lote de 0 unidades y 200 céntimos de coste no es alcanzable con las operaciones del módulo, porque una compra de cero unidades no adquiere nada y el consumo parcial deja siempre unidades.
- **Fuente:** art. 37.2 LIRPF (los lotes son valores adquiridos) y art. 35.1 LIRPF (el valor de adquisición es el importe satisfecho por lo adquirido).

#### Interpretación · [LIRPF 37.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/FIFOValoresYCripto.lean:3`
- **Decisión:** El art. 37.2 ordena consumir los valores adquiridos en primer lugar, pero no dice qué ocurre con el resto del lote cuando la transmisión no lo agota. Este módulo lo parte: la parte transmitida lleva su parte proporcional del coste y lo que permanece conserva la fecha de adquisición original y el coste no consumido, de modo que la transmisión siguiente vuelve a tomar de ese mismo lote antes que de los posteriores.
- **Caso:** dos lotes de 1.000 acciones a 10 € y 30 €; transmitir 500 consume 500 acciones del lote antiguo por 5.000 € y las 500 restantes siguen siendo las más antiguas.
- **Fuente:** art. 37.2, párrafo 1, LIRPF («cuando existan valores homogéneos se considerará que los transmitidos por el contribuyente son aquéllos que adquirió en primer lugar»).

#### Interpretación · [LIRPF 37.2] [LIRPF 33.3] [LIRPF 94.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/FIFOValoresYCripto.lean:3`
- **Decisión:** El art. 37.2 limita su regla a «las letras a), b) y c) del apartado anterior»: no alcanza a la permuta de la letra h). Aplicar el orden de antigüedad a la permuta cripto-cripto es una decisión de modelización coherente con el art. 33.3.a), que considera amortizadas las adquiridas en primer lugar, y con el art. 94.1.a) para las instituciones de inversión colectiva, pero no está ordenada por el art. 37.2.
- **Caso:** quien permuta 0,5 bitcoin de un lote de 2021 teniendo otro de 2019 consume primero el de 2019; el art. 37.2 no impone ese orden en la permuta, y el art. 33.3.a) sí lo impone en la reducción de capital.
- **Fuente:** art. 37.2 LIRPF («A efectos de lo dispuesto en las letras a), b) y c) del apartado anterior, cuando existan valores homogéneos…»), art. 33.3.a) LIRPF y art. 94.1.a) LIRPF.


### Artículo 38

#### Simplificación · [LIRPF 38.1] [LIRPF 41] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/GananciasPatrimoniales.lean:3`
- **Decisión:** La calificación de un inmueble como vivienda habitual se recibe como dato (`esViviendaHabitual`), porque el art. 38.1 la remite a «las condiciones que reglamentariamente se determinen».
- **Caso:** una vivienda ocupada 2 años y 11 meses no es habitual para el art. 38.1, y una ocupada 3 años sí, aunque en ambos casos se reinvierta todo el importe obtenido.
- **Fuente:** art. 41 bis.1 del RD 439/2007: «se considera vivienda habitual del contribuyente la edificación que constituya su residencia durante un plazo continuado de, al menos, tres años».

#### Interpretación · [LIRPF 38.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/HerenciasYTransmisionesComplejas.lean:5`
- **Decisión:** La financiación ajena de la **nueva** vivienda no limita el importe que se considera reinvertido: el art. 41.1 del RD 439/2007 minora el importe obtenido por el préstamo pendiente de la vivienda **transmitida**, y el art. 41.4 y el art. 38.1, párrafo 2, LIRPF prorratean por «la cantidad efectivamente invertida», que se mide por el valor de adquisición de la nueva vivienda y no por el dinero desembolsado.
- **Caso:** venta de la vivienda habitual por 200.000 € con una hipoteca pendiente de 80.000 € y una ganancia de 100.000 €; la nueva vivienda cuesta 180.000 € y se financia con un préstamo de 60.000 € y 120.000 € de la venta: se consideran reinvertidos los 120.000 € obtenidos y la ganancia exenta son 100.000 €. La misma compra sin préstamo, pagada entera con 180.000 € propios, da exactamente el mismo resultado, porque el préstamo nuevo no entra en el cálculo ([RIRPF 41.1], [LIRPF 38.1]).
- **Fuente:** art. 41.1 y 41.4 del RD 439/2007, y la doctrina de la STS 1239/2020, de 1 de octubre (ROJ STS 3049/2020, rec. 1056/2019), seguida por la STS 1810/2022, de 29 de abril (rec. 2554/2020) y por el Manual práctico de Renta de la AEAT: «para considerar realizada la reinversión se tendrá en cuenta la totalidad del valor de adquisición de la nueva vivienda con independencia de si su importe ha sido satisfecho o financiado».

#### Simplificación · [LIRPF 38.3] [LIRPF 42.4] [LIRPF 42.3] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/GananciasPatrimoniales.lean:3`
- **Decisión:** El límite de 240.000 euros del art. 38.3 se modela como límite acumulado de las reinversiones anteriores, con el reparto que fija el art. 42.4 del RD 439/2007; la periodicidad, la reversión y los demás requisitos del contrato de renta vitalicia del art. 42.3 RIRPF se reciben como datos, porque no cuantifican la exclusión de gravamen.
- **Caso:** dos reinversiones de 150.000 € en renta vitalicia: la segunda solo considera reinvertidos 90.000 €, y si la ganancia fuera de 60.000 € con los 150.000 € reinvertidos se excluyen 36.000 €.
- **Fuente:** art. 38.3, párrafo 1, LIRPF («la cantidad máxima total que a tal efecto podrá destinarse a constituir rentas vitalicias será de 240.000 euros») y art. 42.4, párrafo 3, del RD 439/2007 («únicamente se considerará reinvertido el importe de la diferencia entre 240.000 euros y el importe de las reinversiones anteriores»).

#### Interpretación · [LIRPF 38.3] · `def ReinversionRentaVitalicia.gananciaSometidaPorAnticipacion`

- **Dónde:** `LeyEspanola/IRPF/GananciasPatrimoniales.lean:2175`
- **Decisión:** el precepto somete a gravamen «la ganancia patrimonial correspondiente» sin fijar la proporción de la anticipación parcial; se toma la parte proporcional al importe anticipado, que es la única que no grava más ganancia que la que la renta vitalicia aseguraba.
- **Caso:** renta vitalicia de 150.000 € que excluyó 60.000 € de ganancia; anticipar 50.000 € somete a gravamen 20.000 € (60.000 × 50.000 / 150.000) y anticiparlos todos, 60.000 €.
- **Fuente:** art. 38.3, párrafo 3, LIRPF y art. 42.5 del RD 439/2007 («la anticipación, total o parcial, de los derechos económicos derivados de la renta vitalicia constituida, determinará el sometimiento a gravamen de la ganancia patrimonial correspondiente»).

#### Interpretación · [LIRPF 38.3] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/HerenciasYTransmisionesComplejas.lean:5`
- **Decisión:** El art. 38.3 mide el importe a reinvertir en la renta vitalicia sobre el valor de transmisión, sin descontar el préstamo pendiente: la minoración por el principal pendiente del art. 41.1 del RD 439/2007 se limita «exclusivamente» a la reinversión en vivienda habitual y el art. 42 no la reproduce, de modo que allí «el importe total obtenido por la transmisión» es el valor de transmisión.
- **Caso:** un contribuyente de 70 años vende por 300.000 € un local con una hipoteca pendiente de 100.000 € y destina 200.000 € a la renta vitalicia: reinvierte el 66,66 por 100 de lo percibido y excluye 80.000 € de los 120.000 € de ganancia; si se descontara la hipoteca, lo percibido serían 200.000 € y la exclusión, los 120.000 € íntegros ([LIRPF 38.3], [RIRPF 41.1], [RIRPF 42.1]).
- **Fuente:** art. 41.1 del RD 439/2007 («se considerará, exclusivamente a estos efectos, como importe total obtenido el resultante de minorar el valor de transmisión en el principal del préstamo que se encuentre pendiente de amortizar en el momento de la transmisión») y art. 42 del mismo Reglamento, que no contiene esa minoración para la renta vitalicia.


### Artículo 39

#### Interpretación · [LIRPF 39] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/GananciasPatrimoniales.lean:3`
- **Decisión:** El art. 39, párrafo 2, integra las ganancias no justificadas «en la base liquidable general del periodo impositivo respecto del que se descubran». La lectura literal (adoptada por defecto) no retrotrae la integración al período más antiguo no prescrito; esa lectura queda en `Criterios.integrarNoJustificadasEnElPeriodoMasAntiguoNoPrescrito`.
- **Caso:** un bien de 100.000 € descubierto en 2026 y adquirido en 2019 sin renta declarada: con la lectura literal se integra en la base liquidable general de 2026; con la otra, en la de 2019 si el período no está prescrito.
- **Fuente:** art. 39, párrafo 2, LIRPF (texto consolidado, redacción de la disposición final 5 de la Ley 5/2022, de 9 de marzo), que dice «del periodo impositivo respecto del que se descubran» y remite la excepción a la prueba de la titularidad anterior al período de prescripción.

#### Criterio · [LIRPF 39] · `Criterios.integrarNoJustificadasEnElPeriodoMasAntiguoNoPrescrito`

- **Dónde:** `LeyEspanola/IRPF/GananciasPatrimoniales.lean:182`
- **Bifurcación:** Art. 39, párrafo 2: ¿la ganancia no justificada se integra en la base liquidable general del período en que se descubre (`false`, lectura adoptada, que es la literal) o en la del período más antiguo no prescrito (`true`)? Caso: un bien de 100.000 € descubierto en 2026 y poseído desde 2019 sin renta declarada: con `false` se integra en la base liquidable general de 2026; con `true`, en la de 2019. Fuente: art. 39, párrafo 2, LIRPF (texto consolidado, redacción de la disposición final 5 de la Ley 5/2022, de 9 de marzo): «se integrarán en la base liquidable general del periodo impositivo respecto del que se descubran».
- **Lectura por defecto:** `false`
- **Caso:** un bien de 100.000 € descubierto en 2026 y poseído desde 2019 sin renta declarada: con `false` se integra en la base liquidable general de 2026; con `true`, en la de 2019.
- **Fuente:** art. 39, párrafo 2, LIRPF (texto consolidado, redacción de la disposición final 5 de la Ley 5/2022, de 9 de marzo): «se integrarán en la base liquidable general del periodo impositivo respecto del que se descubran».


### Artículo 40

#### Interpretación · [LIRPF 40.1] [LIRPF 40.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ValoracionYLoterias.lean:3`
- **Decisión:** El art. 40.1 presume que el valor normal de mercado es la contraprestación entre independientes «salvo prueba en contrario», y el art. 40.2 no repite esa cláusula al fijar el interés legal. Se adopta la lectura literal (el tipo legal no se destruye con prueba en contrario) y la otra queda en `Criterios.interesLegalAdmitePrueba`.
- **Caso:** un préstamo de 100.000 € entre particulares sin interés, con el interés legal al 3,25 %: con la lectura adoptada la renta estimada es 3.250 €; con la otra, el contribuyente podría acreditar que el precio de mercado entre independientes era el 1 % y la renta quedaría en 1.000 €.
- **Fuente:** LIRPF arts. 40.1 y 40.2 (texto consolidado): solo el apartado 1 dice «salvo prueba en contrario».

#### Criterio · [LIRPF 40.1] · `Criterios.interesLegalAdmitePrueba`

- **Dónde:** `LeyEspanola/IRPF/ValoracionYLoterias.lean:125`
- **Bifurcación:** Arts. 40.1 y 40.2: ¿admite prueba en contrario el valor normal de mercado de los préstamos y operaciones de capitales ajenos, que el apartado 2 fija en el tipo de interés legal? El apartado 1 dice «salvo prueba en contrario» y el apartado 2 no lo repite. `false` = no la admite (lectura literal, adoptada); `true` = sí la admite, porque el apartado 2 precisa el apartado 1 y no lo deroga. Caso: préstamo de 100.000 € sin interés con el interés legal al 3,25 %: con `false` la renta estimada es 3.250 €; con `true` el contribuyente puede acreditar un precio de mercado del 1 % y la renta queda en 1.000 €. Fuente: LIRPF arts. 40.1 y 40.2 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764).
- **Lectura por defecto:** `false`
- **Caso:** préstamo de 100.000 € sin interés con el interés legal al 3,25 %: con `false` la renta estimada es 3.250 €; con `true` el contribuyente puede acreditar un precio de mercado del 1 % y la renta queda en 1.000 €.
- **Fuente:** LIRPF arts. 40.1 y 40.2 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764).

#### Interpretación · [LIRPF 40.1] · `def valorNormalDeMercado`

- **Dónde:** `LeyEspanola/IRPF/ValoracionYLoterias.lean:149`
- **Decisión:** la prueba en contrario sustituye el valor presunto, no lo corrige a la baja, porque el precepto define el valor normal por la contraprestación entre independientes «salvo prueba en contrario».
- **Caso:** contraprestación entre independientes de 10.000 € y valor acreditado de 8.000 €: la valoración es 8.000 €; con 10.000 € y sin prueba, 10.000 €.
- **Fuente:** LIRPF art. 40.1 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764).

#### Simplificación · [LIRPF 40.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ValoracionYLoterias.lean:3`
- **Decisión:** El tipo de interés legal del dinero no se fija en la LIRPF: el módulo lo recibe como tabla de tipos con la fecha desde la que rige cada uno, en lugar de como constante, porque el apartado 2 remite al que se halle «en vigor el último día del período impositivo».
- **Caso:** un período impositivo que termina el 31 de diciembre de 2025 se valora con el tipo que rija ese día, aunque el préstamo se firmara cuando regía otro.
- **Fuente:** LIRPF art. 40.2 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764), que remite al tipo «en vigor el último día del período impositivo», lo que supone un tipo que cambia en el tiempo y que el módulo no fija.

#### Interpretación · [LIRPF 40.2] · `def valorNormalCapitalesAjenos`

- **Dónde:** `LeyEspanola/IRPF/ValoracionYLoterias.lean:307`
- **Decisión:** el apartado 2 fija el valor normal en el tipo legal y la prueba en contrario solo opera si lo decide `Criterios.interesLegalAdmitePrueba`; se retribuye el principal, que el precepto no minora.
- **Caso:** préstamo de 100.000 € con el interés legal al 3,25 %: el valor normal es 3.250 €; con el tipo al 3 %, 3.000 €.
- **Fuente:** LIRPF art. 40.2 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764).


### Artículo 41

#### Simplificación · [LIRPF 41] [LIRPF 16] [LIRPF 18] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ValoracionYLoterias.lean:3`
- **Decisión:** La condición de persona o entidad vinculada y los métodos de valoración del art. 41 se reciben como datos (`vinculada`), porque el precepto los remite al Impuesto sobre Sociedades.
- **Caso:** una venta de un padre a su hijo por 100.000 € de un bien que vale 150.000 € entra en el modelo como `vinculada := true` y se valora en 150.000 €; si las partes fueran independientes, en 100.000 €.
- **Fuente:** LIRPF art. 41, que remite al «artículo 16 del texto refundido de la Ley del Impuesto sobre Sociedades»; la materia se regula hoy en el art. 18 («Operaciones vinculadas») de la Ley 27/2014, de 27 de noviembre, del Impuesto sobre Sociedades (https://www.boe.es/buscar/act.php?id=BOE-A-2014-12328).

#### Interpretación · [LIRPF 41] · `def valoracionOperacion`

- **Dónde:** `LeyEspanola/IRPF/ValoracionYLoterias.lean:380`
- **Decisión:** la regla solo alcanza a las operaciones vinculadas; entre independientes rige el precio pactado, porque el art. 41 no autoriza a corregirlo.
- **Caso:** un padre vende a su hijo por 100.000 € un bien que vale 150.000 €: si están vinculados se valora en 150.000 €; si el comprador fuera un tercero, en 100.000 €.
- **Fuente:** LIRPF art. 41 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764), que remite al art. 16 del texto refundido del Impuesto sobre Sociedades.

#### Simplificación · [LIRPF 41.3] [LIRPF 41.4] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/HerenciasYTransmisionesComplejas.lean:5`
- **Decisión:** La cantidad que se considera reinvertida en la nueva vivienda habitual es la de las entregas documentadas dentro del plazo, con el límite del precio de la nueva vivienda: el módulo no exige identificar el dinero, pero tampoco presume reinvertido lo que no consta entregado.
- **Caso:** comprar una vivienda de 300.000 € íntegramente con un préstamo y no documentar ninguna entrega con el dinero de la venta no da exclusión alguna en este modelo, aunque el valor de adquisición de la nueva vivienda supere lo obtenido ([RIRPF 41.3], [RIRPF 41.4]).
- **Fuente:** art. 41.3 del RD 439/2007, que exige que la reinversión se efectúe «de una sola vez o sucesivamente, en un período no superior a dos años», y art. 41.4, que prorratea por «la cantidad efectivamente invertida».

#### Simplificación · [LIRPF 41.3] [LIRPF 5.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ReglamentoIRPF.lean:3`
- **Decisión:** Las fechas se comparan por su clave ordinal (año, mes, día) y los plazos se cuentan de fecha a fecha sumando meses, sin ajustar el día cuando el mes de vencimiento no lo tiene.
- **Caso:** dos años desde el 10 de marzo de 2020 vencen el 10 de marzo de 2022; una reinversión del 11 de marzo de 2022 queda fuera del plazo del art. 41.3.
- **Fuente:** art. 5.1 del Código Civil (cómputo de los plazos por meses o años: https://www.boe.es/buscar/act.php?id=BOE-A-1889-4763).


### Artículo 42

#### Simplificación · [LIRPF 42.3] [LIRPF 41] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/HerenciasYTransmisionesComplejas.lean:5`
- **Decisión:** Los conceptos que el texto remite al reglamento se reciben como datos de la operación: la calificación de la vivienda como habitual ([RIRPF 41 bis]), el precio de la nueva vivienda, el préstamo con que se financia —que no limita lo reinvertido, como se explica en «Interpretaciones»— y los requisitos del contrato de renta vitalicia distintos del plazo y del límite: los del art. 42.3 y los de la disposición adicional novena del Reglamento para los mecanismos de reversión, períodos ciertos de prestación y fórmulas de contraseguro ([RIRPF 42.3], [RIRPF DA9]).
- **Caso:** se recibe como dato si la vivienda transmitida era la habitual, de modo que ocuparla 2 años y 11 meses no la hace habitual y ocuparla 3 años sí ([RIRPF 41 bis.1]); y se recibe como dato si el contrato de renta vitalicia prevé un período cierto de prestación de 12 años, que la letra b) de la disposición adicional novena no admite porque no puede exceder de 10 ([RIRPF DA9]).
- **Fuente:** art. 41 bis.1 del RD 439/2007: «se considera vivienda habitual del contribuyente la edificación que constituya su residencia durante un plazo continuado de, al menos, tres años»; y disposición adicional novena del mismo Reglamento: «en el supuesto de periodos ciertos de prestación, dichos períodos no podrán exceder de 10 años desde la constitución de la renta vitalicia».

#### Fricción · [LIRPF 42.3] [LIRPF 42.2] [LIRPF 1.25] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/RentasEnEspecie.lean:3`
- **Decisión:** 
- **Caso:** las primas de un seguro de enfermedad satisfechas por la empresa se valoran por su coste para el pagador conforme a la letra d) —sin perjuicio de la exención del art. 42.3.c)—, porque las letras e) y f) que la letra d) invoca no figuran en el apartado 2.
- **Fuente:** LIRPF arts. 42.2 y 43.1.1.º d) (texto consolidado de 25/11/2026), cuyas notas de consolidación acreditan además que el apartado 2 se modificó en 2014 (Ley 26/2014, art. 1.25, Ref. BOE-A-2014-12327).

#### Criterio · [LIRPF 42.3] [LIRPF 46.2] · `Criterios.limiteSeguroEnfermedadDiscapacidad`

- **Dónde:** `LeyEspanola/IRPF/RentasEnEspecie.lean:190`
- **Bifurcación:** Art. 42.3.c).2.º: ¿el límite de 1.500 euros por persona con discapacidad se acumula al de 500 euros (2.000 euros) o lo sustituye? `false` = lo sustituye (lectura adoptada); `true` = se acumula. Caso: trabajador con discapacidad del 33 por ciento y 1.800 euros de primas anuales: con `false` están exentos 1.500 euros y quedan gravados 300; con `true` están exentos los 1.800. Fuente: LIRPF art. 42.3.c).2.º y RIRPF art. 46.2, que enuncian el límite con la conjunción «o» y no acumulan ambos (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764 y https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).
- **Lectura por defecto:** `false`
- **Caso:** trabajador con discapacidad del 33 por ciento y 1.800 euros de primas anuales: con `false` están exentos 1.500 euros y quedan gravados 300; con `true` están exentos los 1.800.
- **Fuente:** LIRPF art. 42.3.c).2.º y RIRPF art. 46.2, que enuncian el límite con la conjunción «o» y no acumulan ambos (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764 y https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).


### Artículo 43

#### Criterio · [LIRPF 43.1] [LIRPF 43.2] · `Criterios.topeRestantesContraprestacionesIncluyeIngresoACuenta`

- **Dónde:** `LeyEspanola/IRPF/RentasEnEspecie.lean:198`
- **Bifurcación:** Art. 43.1.1.º a) y 43.2: ¿el tope del 10 por ciento de las restantes contraprestaciones se aplica al valor ya incrementado con el ingreso a cuenta? `false` = no: el tope limita la valoración y el ingreso a cuenta se añade después (lectura adoptada); `true` = sí. Caso: vivienda valorada en 15.000 euros, tope de 10.000 y un ingreso a cuenta de 2.000 no repercutido: con `false` la renta computable es 12.000 euros; con `true`, 10.000. Fuente: LIRPF art. 43.1.1.º a), párrafo cuarto, y art. 43.2 (texto consolidado).
- **Lectura por defecto:** `false`
- **Caso:** vivienda valorada en 15.000 euros, tope de 10.000 y un ingreso a cuenta de 2.000 no repercutido: con `false` la renta computable es 12.000 euros; con `true`, 10.000.
- **Fuente:** LIRPF art. 43.1.1.º a), párrafo cuarto, y art. 43.2 (texto consolidado).

#### Criterio · [LIRPF 43.1] · `Criterios.entregaTrasUsoDescuentaElValorDelUso`

- **Dónde:** `LeyEspanola/IRPF/RentasEnEspecie.lean:205`
- **Bifurcación:** Art. 43.1.1.º b), párrafo cuarto: en el uso y posterior entrega, ¿la valoración de la entrega descuenta lo ya imputado por el uso? `true` = sí (lectura adoptada); `false` = se valora por el coste de adquisición íntegro. Caso: vehículo de 30.000 euros cedido en uso dos años —12.000 euros ya imputados— y entregado después: con `true` la entrega se valora en 18.000 euros; con `false`, en 30.000. Fuente: LIRPF art. 43.1.1.º b), párrafo cuarto (texto consolidado).
- **Lectura por defecto:** `true`
- **Caso:** vehículo de 30.000 euros cedido en uso dos años —12.000 euros ya imputados— y entregado después: con `true` la entrega se valora en 18.000 euros; con `false`, en 30.000.
- **Fuente:** LIRPF art. 43.1.1.º b), párrafo cuarto (texto consolidado).


### Artículo 46

#### Criterio · [LIRPF 46] · `Criterios.excesoVinculadasProporcional`

- **Dónde:** `LeyEspanola/IRPF/BaseImponibleYLiquidable.lean:219`
- **Bifurcación:** Art. 46.a): el rendimiento que pasa a la renta general por el exceso de capitales cedidos a una entidad vinculada es el proporcional al exceso (`true`, lectura adoptada) o el rendimiento entero (`false`). Caso: 10.000 euros cedidos, fondos propios imputables de 8.000 y rendimiento de 5.000: con `true` van a la renta general 2.000 euros y con `false` 5.000. Fuente: LIRPF art. 46.a), párrafo segundo, texto consolidado BOE-A-2006-20764.
- **Lectura por defecto:** `true`
- **Caso:** 10.000 euros cedidos, fondos propios imputables de 8.000 y rendimiento de 5.000: con `true` van a la renta general 2.000 euros y con `false` 5.000.
- **Fuente:** LIRPF art. 46.a), párrafo segundo, texto consolidado BOE-A-2006-20764.


### Artículo 48

#### Laguna · [LIRPF 48] [LIRPF 50.3] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/BaseImponibleYLiquidable.lean:3`
- **Decisión:** el art. 48 no dice qué ocurre si el compartimento a) es negativo y el b) también; el modelo deja la base imponible general negativa y la conduce al art. 50.3, que es la única regla de compensación de bases negativas que el texto da.
- **Caso:** a) = -1.000 y b) = -500 euros dan base imponible general de -1.000 euros, porque el b) negativo sólo puede compensarse con un a) positivo, y base liquidable general de -1.000, compensable en los cuatro años siguientes.
- **Fuente:** LIRPF arts. 48 y 50.3, texto consolidado BOE-A-2006-20764. *

#### Criterio · [LIRPF 48] · `Criterios.compensarPrimeroLosMasAntiguos`

- **Dónde:** `LeyEspanola/IRPF/BaseImponibleYLiquidable.lean:199`
- **Bifurcación:** Arts. 48 y 49: ¿se compensan antes las pérdidas pendientes más antiguas? `true` = sí, porque el art. 48 obliga a compensar «en la cuantía máxima que permita cada uno de los ejercicios siguientes» y prohíbe que la compensación se practique fuera del plazo de cuatro años (lectura adoptada); `false` = se compensan antes las más recientes. Caso: con 1.000 euros de capacidad y pendientes de 1.000 (2021) y 1.500 (2022), con `true` el cierre deja pendiente sólo la de 2022 y con `false` deja 1.000 euros de 2021, que caduca en 2025. En la base del ahorro decide además qué partida consume el techo compartido del 25 %: en el caso práctico del manual de 2025, con `true` se compensa el pendiente de rendimientos de 2021 (500) y quedan 300 del negativo del propio ejercicio (no caducan); con `false` se compensa antes el propio ejercicio (800) y los 300 que quedan son de 2021, que caducan. La base es 200 en las dos lecturas. Fuente: LIRPF arts. 48 y 49.2, texto consolidado BOE-A-2006-20764, y Manual práctico de Renta 2025, capítulo 12, caso práctico (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c12-integracion-compensacion-rentas/caso-practico.html).
- **Lectura por defecto:** `true`
- **Caso:** con 1.000 euros de capacidad y pendientes de 1.000 (2021) y 1.500 (2022), con `true` el cierre deja pendiente sólo la de 2022 y con `false` deja 1.000 euros de 2021, que caduca en 2025. En la base del ahorro decide además qué partida consume el techo compartido del 25 %: en el caso práctico del manual de 2025, con `true` se compensa el pendiente de rendimientos de 2021 (500) y quedan 300 del negativo del propio ejercicio (no caducan); con `false` se compensa antes el propio ejercicio (800) y los 300 que quedan son de 2021, que caducan. La base es 200 en las dos lecturas.
- **Fuente:** LIRPF arts. 48 y 49.2, texto consolidado BOE-A-2006-20764, y Manual práctico de Renta 2025, capítulo 12, caso práctico (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c12-integracion-compensacion-rentas/caso-practico.html).


### Artículo 49

#### Interpretación · [LIRPF 49] · `def liquidarEjercicioAhorro`

- **Dónde:** `LeyEspanola/IRPF/BaseImponibleYLiquidable.lean:1053`
- **Decisión:** el art. 49.1.a) fija un solo techo por ejercicio —el 25 por ciento del saldo positivo del otro compartimento «obtenido en el mismo período impositivo»— y no uno por cada partida negativa, de modo que lo que consume una partida no queda disponible para la otra; el texto no dice cuál de ellas se compensa antes.
- **Caso:** en el caso práctico del Manual de Renta 2025 (cap. 12), con 4.000 euros de ganancias del ejercicio, 800 de rendimientos negativos del propio ejercicio, 500 de rendimientos pendientes de 2021 y 2.800 de ganancias pendientes, la base imponible del ahorro es 200 euros; compensando antes el negativo del propio ejercicio (800) quedan 300 de 2021, que caducan al cerrar 2025, y compensando antes el pendiente de 2021 quedan 300 del propio ejercicio, que llegan hasta 2029.
- **Fuente:** LIRPF art. 49.1.a) y 49.2, texto consolidado BOE-A-2006-20764, y Manual práctico de Renta 2025, capítulo 12, caso práctico (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c12-integracion-compensacion-rentas/caso-practico.html).

#### Interpretación · [LIRPF 49.1] · `def capacidadCruzadaDelEjercicio`

- **Dónde:** `LeyEspanola/IRPF/BaseImponibleYLiquidable.lean:963`
- **Decisión:** el art. 49.1.a) mide el límite sobre el «saldo positivo de las rentas previstas en la letra b) de este apartado, obtenido en el mismo período impositivo», es decir sobre el saldo del propio ejercicio y no sobre el que resulta después de compensar en él las pérdidas de ejercicios anteriores. El segundo tope no es un límite distinto del texto, sino que se sigue de que la base del ahorro es «el saldo positivo de sumar» los dos compartimentos: sin él la compensación podría dejar la base en negativo.
- **Caso:** en el caso práctico del Manual de Renta 2025 (cap. 12), con 4.000 euros de ganancias del ejercicio y 2.800 de ganancias pendientes (700 de 2021 y 2.100 de 2022), la capacidad es 1.000 euros (el 25 % de 4.000) y no los 300 que saldrían del saldo ya minorado (1.200); con ella se compensan los 800 de rendimientos negativos del ejercicio y 200 de los 500 pendientes de 2021.
- **Fuente:** LIRPF art. 49.1.a), párrafo segundo, texto consolidado BOE-A-2006-20764, y Manual práctico de Renta 2025, capítulo 12, caso práctico (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c12-integracion-compensacion-rentas/caso-practico.html).


### Artículo 50

#### Fricción · [LIRPF 50.1] [LIRPF 63.1] [LIRPF 48] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Liquidacion.lean:12`
- **Decisión:** la base liquidable general es un saldo con signo en el módulo que la calcula y un importe sin signo en el módulo que grava. `BaseImponibleYLiquidable.BaseLiquidable.general` es un `Saldo`, porque el art. 50.1 permite que la base imponible general sea negativa y que esa pérdida se compense en los cuatro ejercicios siguientes; `CuotaYEscalas.BasesLiquidables.general` es un `Centimos`, porque los arts. 63.1 y 74.1 solo aplican la escala a una base efectiva. El flujo pasa de una a otra con `partePositiva`, y solo en el paso del gravamen: la pérdida sigue guardada en `Liquidacion.baseLiquidable`.
- **Caso:** base imponible general de −1.000 euros y base del ahorro de 8.000. La base liquidable general es −1.000 euros y se conserva como tal en `baseLiquidable`; los arts. 63.1 y 74.1 la ven como 0 y el mínimo personal y familiar entero pasa a la base del ahorro. El flujo no puede, por sí solo, decidir cuánto de esa pérdida se compensa en el ejercicio siguiente.
- **Fuente:** LIRPF arts. 48, 50.1, 63.1.1.º y 74.1.1.º (BOE-A-2006-20764), y el distinto tratamiento del saldo en cada uno.

#### Fricción · [LIRPF 50.1] [LIRPF 63.1] [LIRPF 48] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/LiquidacionAutonomo.lean:10`
- **Decisión:** la base liquidable general es un saldo con signo en el módulo que la calcula y un importe sin signo en el módulo que grava. `BaseImponibleYLiquidable.BaseLiquidable.general` es un `Saldo`, porque el art. 50.1 permite que la base imponible general sea negativa y que esa pérdida se compense en los cuatro ejercicios siguientes; `CuotaYEscalas.BasesLiquidables.general` es un `Centimos`, porque los arts. 63.1 y 74.1 solo aplican la escala a una base efectiva. El flujo pasa de una a otra con `partePositiva`, y solo en el paso del gravamen: la pérdida sigue guardada en `LiquidacionAutonomo.baseLiquidable`.
- **Caso:** un autónomo en la modalidad normal con 20.000 euros de ingresos y 25.000 de gastos tiene una base imponible general de −5.000; los arts. 63.1 y 74.1 la ven como 0 y el mínimo personal y familiar entero pasa a la base del ahorro.
- **Fuente:** LIRPF arts. 48, 50.1, 63.1.1.º y 74.1.1.º (BOE-A-2006-20764).


### Artículo 51

#### Interpretación · [LIRPF 51] · `def totalAportacionesPrevisionSocial`

- **Dónde:** `LeyEspanola/IRPF/BaseImponibleYLiquidable.lean:1572`
- **Decisión:** el cuadro del art. 52.1.1.º no recorta aquí la aportación del trabajador, porque condiciona el incremento del límite y no el importe de lo aportado; el exceso sobre el cuadro sigue compitiendo por el límite general del art. 52.1, que es la menor entre el 30 por ciento de los rendimientos netos y 1.500 euros más los incrementos.
- **Caso:** con una contribución empresarial de 500 euros y 3.000 aportados por el trabajador, lo aportado son 3.500 y la reducción 3.250; truncando la aportación del trabajador por el cuadro (1.250) lo aportado serían 1.750 y la reducción se quedaría en 1.750.
- **Fuente:** LIRPF arts. 51 (aportaciones que dan derecho a reducción) y 52.1 (límite conjunto de la menor entre el 30 por ciento y 1.500 euros más los incrementos), texto consolidado BOE-A-2006-20764.


### Artículo 52

#### Interpretación · [LIRPF 52.1] · `def incrementoEmpresarialArt52`

- **Dónde:** `LeyEspanola/IRPF/BaseImponibleYLiquidable.lean:1536`
- **Decisión:** el cuadro condiciona el incremento de hasta 8.500 euros y no el importe de lo aportado; aquí sólo se computa la aportación del trabajador hasta el máximo del cuadro y su exceso queda para `totalAportacionesPrevisionSocial`.
- **Caso:** con una contribución empresarial de 500 euros y 3.000 de aportación del trabajador, el incremento es 1.750 (500 más los 1.250 del cuadro) y el límite 3.250, de modo que la reducción llega a 3.250 y no a los 1.750 que saldrían si el cuadro recortara también lo aportado.
- **Fuente:** LIRPF art. 52.1.1.º («por importe igual o inferior a las cantidades que resulten del siguiente cuadro») y art. 52.1, texto consolidado BOE-A-2006-20764.


### Artículo 53

#### Criterio · [LIRPF 53.1] · `Criterios.prorrateoArt53ProporcionalALaAportacion`

- **Dónde:** `LeyEspanola/IRPF/BaseImponibleYLiquidable.lean:213`
- **Bifurcación:** Art. 53.1.b): el reparto entre las personas que aportan a favor de una misma persona con discapacidad es proporcional a lo aportado (`true`, lectura adoptada) o por partes iguales (`false`). Caso: con un remanente de 24.250 euros y aportaciones de 10.000 y 2.000 euros, `true` reparte 20.208 y 4.041 céntimos antes de los topes y `false` 12.125 euros para cada una, luego topadas a 10.000. Fuente: LIRPF art. 53.1.b) («de forma proporcional»), texto consolidado BOE-A-2006-20764.
- **Lectura por defecto:** `true`
- **Caso:** con un remanente de 24.250 euros y aportaciones de 10.000 y 2.000 euros, `true` reparte 20.208 y 4.041 céntimos antes de los topes y `false` 12.125 euros para cada una, luego topadas a 10.000.
- **Fuente:** LIRPF art. 53.1.b) («de forma proporcional»), texto consolidado BOE-A-2006-20764.


### Artículo 56

#### Fricción · [LIRPF 56.2] [LIRPF 63.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Liquidacion.lean:12`
- **Decisión:** el reparto del mínimo personal y familiar del art. 56.2 se calcula dos veces. `Minimos.repartoArt56` da la parte de la base general y la del ahorro sin limitar la segunda por la base del ahorro, y por eso `Minimos.parteSinBase` mide aparte lo que no encuentra base; `CuotaYEscalas.minimoEnGeneral` y `minimoEnAhorro` repiten el reparto limitando cada parte por su base liquidable, que es lo que necesitan los arts. 63.1.2.º y 74.1.2.º para calcular la cuota. Las dos versiones coinciden en la parte general (`repartoArt56_coincideConLaCuotaGeneral`) y difieren exactamente en el tope de la base del ahorro (`repartoArt56_acotaLaParteDelAhorro`).
- **Caso:** base liquidable general 0, base del ahorro 1.000 euros y mínimo 5.550. `repartoArt56` imputa 5.550 euros a la base del ahorro y `minimoEnAhorro` solo 1.000: las dos son fieles al texto y describen cosas distintas, pero solo la segunda sirve para calcular la cuota.
- **Fuente:** LIRPF art. 56.2 (BOE-A-2006-20764): «cuando la base liquidable general sea inferior al mínimo personal y familiar, este formará parte de la base liquidable del ahorro en sus términos», sin decir qué ocurre si el resto excede esa base.

#### Laguna · [LIRPF 56.2] [LIRPF 63.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Liquidacion.lean:12`
- **Decisión:** el art. 56.2 imputa el mínimo personal y familiar a las dos bases liquidables y no dice qué ocurre con la parte que excede de las dos. `Minimos.parteSinBase` la mide y el flujo la expone en `Liquidacion.minimoSinBase`, pero no la traslada a ningún sitio: no reduce la cuota de los ejercicios siguientes ni la de este, y el texto tampoco lo manda. El efecto práctico coincide con el texto —el contribuyente no paga nada—, pero el modelo no puede afirmar que esa parte esté «consumida».
- **Caso:** base liquidable general de 1.698 euros, base del ahorro de 1.000 y mínimo de 5.550. Las dos cuotas íntegras son 0 y `minimoSinBase` es 2.852 euros, que no vuelven a aparecer en ningún paso posterior.
- **Fuente:** LIRPF art. 56.2 frente a los arts. 63.1.1.º y 74.1.1.º (BOE-A-2006-20764), que solo aplican la escala a la base liquidable efectiva.

#### Laguna · [LIRPF 56.2] [LIRPF 63.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/LiquidacionAutonomo.lean:10`
- **Decisión:** el art. 56.2 imputa el mínimo personal y familiar a las dos bases liquidables y no dice qué ocurre con la parte que excede de las dos. `Minimos.parteSinBase` la mide y el flujo la expone en `LiquidacionAutonomo.minimoSinBase`, pero no la traslada a ningún sitio: no reduce la cuota de los ejercicios siguientes ni la de este, y el texto tampoco lo manda.
- **Caso:** un autónomo con base liquidable general de 1.698 euros, base del ahorro de 1.000 y mínimo de 5.550: las dos cuotas íntegras son 0 y `minimoSinBase` es 2.852 euros, que no vuelven a aparecer en ningún paso posterior.
- **Fuente:** LIRPF art. 56.2 frente a los arts. 63.1.1.º y 74.1.1.º (BOE-A-2006-20764).

#### Laguna · [LIRPF 56.2] · `def parteSinBase`

- **Dónde:** `LeyEspanola/IRPF/Minimos.lean:528`
- **Decisión:** el art. 56.2 imputa a la base del ahorro «el resto» del mínimo sin decir qué ocurre si ese resto excede la propia base del ahorro; el modelo no inventa un destino para esa parte, solo la mide.
- **Caso:** base general 0, base del ahorro 1.000 euros y mínimo 5.550: 4.550 euros quedan sin base a la que imputarse.
- **Fuente:** LIRPF art. 56.2 frente a los arts. 63.1.1.º y 74.1.1.º, que solo aplican la escala a la base liquidable efectiva.

#### Interpretación · [LIRPF 56.3] [LIRPF 84.2] [LIRPF 57.1] [LIRPF 57.2] · `example`

- **Dónde:** `LeyEspanola/IRPF/Minimos.lean:2178`
- **Decisión:** en la declaración conjunta el art. 84.2.2.º aplica el importe general del art. 57.1 una sola vez por unidad familiar y añade el incremento por edad que corresponda a cada cónyuge, de modo que el mínimo del contribuyente se compone aquí con `minimoDelContribuyente 67` y `incrementoPorEdad 65` en lugar de con dos mínimos completos.
- **Caso:** el total de la AEAT son 53.800 euros; con la lectura literal del art. 57.2 la mujer de 65 años no sumaría su incremento y el mismo ejemplo daría 52.650 euros, que es lo que daba el modelo antes de corregir la frontera de la edad.
- **Fuente:** Manual práctico de Renta 2025 de la AEAT, «Ejemplo 3. Matrimonio con el que convive un nieto y el padre de uno de los cónyuges, residentes en la Comunidad Autónoma de Aragón» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c14-adecuacion-impuesto-circunstancias-personales/ejemplos-practicos/ejemplo-3.html); LIRPF arts. 56.3, 57, 58, 59, 60 y 84.2.2.º.


### Artículo 57

#### Simplificación · [LIRPF 57.1] [LIRPF 57.2] [LIRPF 60.1] [LIRPF 58.1] [LIRPF 84.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/TributacionConjunta.lean:6`
- **Decisión:** las cuantías del mínimo que el Título IX remite —los 5.550 € del art. 57.1, los incrementos por edad del art. 57.2, el mínimo por discapacidad del art. 60.1 y la tabla del mínimo por descendientes del art. 58.1— se toman de `LeyEspanola/IRPF/Minimos.lean`, que las formaliza, pero el art. 84.2.2.º necesita el mínimo del contribuyente sin la edad incorporada: este módulo conserva `minimoDelContribuyente` como la cuantía suelta del art. 57.1 (`Minimos.importeGeneralArt57`) y suma el incremento por edad de cada cónyuge con `Minimos.incrementoPorEdad`, mientras que `Minimos.minimoDelContribuyente` recibe la edad como argumento y da el mínimo de un contribuyente individual.
- **Caso:** `TributacionConjunta.minimoDelContribuyente` vale 5.550 € y se aplica una sola vez por la unidad familiar, mientras que `Minimos.minimoDelContribuyente 66` vale 6.700 € porque ya suma el incremento por edad.
- **Fuente:** LIRPF arts. 57.1, 57.2, 58.1 y 60.1, texto consolidado (BOE-A-2006-20764).

#### Criterio · [LIRPF 57.2] · `Criterios.incrementoDesdeEdadCumplida`

- **Dónde:** `LeyEspanola/IRPF/Minimos.lean:205`
- **Bifurcación:** Art. 57.2: la ley dice «cuando el contribuyente tenga una edad superior a 65 años» y «si la edad es superior a 75 años», pero la AEAT aplica los dos incrementos con la edad cumplida. `true` = basta con haber cumplido la edad, 65 o 75 años (lectura de la AEAT, adoptada por defecto); `false` = lectura literal, que exige superarla, de modo que los incrementos empiezan a los 66 y a los 76 años. Caso: un contribuyente que cumple 65 años en el período impositivo: con `true` su mínimo del contribuyente es de 6.700 euros (5.550 + 1.150); con `false`, de 5.550. La AEAT lo resuelve con `true`: en el ejemplo 3 de su Manual práctico de Renta 2025 da «Incremento por edad superior a 65 años de la mujer 1.150» a una contribuyente de «65 años de edad». Fuente: LIRPF art. 57.2, texto consolidado (BOE-A-2006-20764); Manual práctico de Renta 2025 de la AEAT, «Mínimo del contribuyente» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c14-adecuacion-impuesto-circunstancias-personales/minimo-contribuyente.html), que habla de «contribuyentes de edad igual o superior a 65 años o a 75 años», y «Ejemplo 3» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c14-adecuacion-impuesto-circunstancias-personales/ejemplos-practicos/ejemplo-3.html).
- **Lectura por defecto:** `true`
- **Caso:** un contribuyente que cumple 65 años en el período impositivo: con `true` su mínimo del contribuyente es de 6.700 euros (5.550 + 1.150); con `false`, de 5.550. La AEAT lo resuelve con `true`: en el ejemplo 3 de su Manual práctico de Renta 2025 da «Incremento por edad superior a 65 años de la mujer 1.150» a una contribuyente de «65 años de edad».
- **Fuente:** LIRPF art. 57.2, texto consolidado (BOE-A-2006-20764); Manual práctico de Renta 2025 de la AEAT, «Mínimo del contribuyente» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c14-adecuacion-impuesto-circunstancias-personales/minimo-contribuyente.html), que habla de «contribuyentes de edad igual o superior a 65 años o a 75 años», y «Ejemplo 3» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c14-adecuacion-impuesto-circunstancias-personales/ejemplos-practicos/ejemplo-3.html).

#### Interpretación · [LIRPF 57.2] · `def edadDelIncrementoCon`

- **Dónde:** `LeyEspanola/IRPF/Minimos.lean:582`
- **Decisión:** la ley dice «cuando el contribuyente tenga una edad superior a 65 años» y «si la edad es superior a 75 años», pero la AEAT aplica los dos incrementos con la edad cumplida a la fecha de devengo.
- **Caso:** quien nace el 31 de diciembre de 1960 tiene 65 años a 31 de diciembre de 2025 y suma los 1.150 euros; quien nace el 1 de enero de 1961 tiene 64 y no suma nada en 2025.
- **Fuente:** LIRPF arts. 57.2 y 61 norma 3.ª, texto consolidado (BOE-A-2006-20764), consultado en la API de legislación consolidada del BOE (https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2006-20764/texto/bloque/a57 y …/texto/bloque/a61); Ley 22/2009, art. 46.1.a) y 46.2.e), en la misma API (https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2009-20375/texto/bloque/a46); Manual práctico de Renta 2025 de la AEAT, «Mínimo del contribuyente» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c14-adecuacion-impuesto-circunstancias-personales/minimo-contribuyente.html), que habla de «contribuyentes de edad igual o superior a 65 años o a 75 años».

#### Interpretación · [LIRPF 57.2] · `def edadDelIncremento`

- **Dónde:** `LeyEspanola/IRPF/Minimos.lean:615`
- **Decisión:** el art. 57.2 dice «una edad superior a 65 años» y «si la edad es superior a 75»; la AEAT aplica los incrementos desde la edad cumplida, como queda en `Criterios.incrementoDesdeEdadCumplida`.
- **Caso:** con el criterio por defecto la edad mínima del primer incremento son 65 años y con el literal 66.
- **Fuente:** LIRPF art. 57.2, texto consolidado (BOE-A-2006-20764), consultado en la API de legislación consolidada del BOE (https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2006-20764/texto/bloque/a57), y Manual práctico de Renta 2025 de la AEAT, «Mínimo del contribuyente» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c14-adecuacion-impuesto-circunstancias-personales/minimo-contribuyente.html).


### Artículo 58

#### Interpretación · [LIRPF 58.1] [LIRPF 58.2] [LIRPF 61] · `structure Descendiente`

- **Dónde:** `LeyEspanola/IRPF/Minimos.lean:842`
- **Decisión:** el art. 58.1 asimila a la convivencia la dependencia respecto del contribuyente «salvo cuando resulte de aplicación lo dispuesto en los artículos 64 y 75», que son las especialidades de las anualidades por alimentos a los hijos; el modelo lo recoge con la marca `anualidadesPorAlimentosArt64o75`, que desactiva la asimilación.
- **Caso:** un hijo que no convive pero depende del contribuyente genera el mínimo; si se le satisfacen anualidades por alimentos de las de los arts. 64 y 75, no.
- **Fuente:** LIRPF art. 58.1, párrafo 2.º, y arts. 64 y 75, texto consolidado (BOE-A-2006-20764).

#### Interpretación · [LIRPF 58.1] [LIRPF 58.2] [LIRPF 61] · `def minimoPorDescendientes`

- **Dónde:** `LeyEspanola/IRPF/Minimos.lean:1080`
- **Decisión:** el art. 61 norma 4.ª da 2.400 euros por el descendiente fallecido «no obstante lo dispuesto en el apartado anterior», de modo que esa cuantía sustituye a la del art. 58.1 y al aumento del art. 58.2. El texto no dice qué número de orden ocupaba el fallecido: el modelo entiende que los descendientes que sobreviven se ordenan entre sí, y la lectura contraria, que conserva el puesto del fallecido y lo deja vacío, queda en `Criterios.elFallecidoConservaSuOrden`.
- **Caso:** de tres hijos fallece el segundo, de 2 años: el modelo da 2.400 euros por el fallecido más 2.400 y 2.700 por los otros dos, en total 7.500; si el fallecido conservara el segundo puesto, serían 8.800.
- **Fuente:** LIRPF art. 61 norma 4.ª y art. 58.1 y 58.2, texto consolidado (BOE-A-2006-20764).


### Artículo 59

#### Interpretación · [LIRPF 59.1] [LIRPF 59.2] [LIRPF 61] · `def minimoPorAscendientes`

- **Dónde:** `LeyEspanola/IRPF/Minimos.lean:1250`
- **Decisión:** el art. 61 norma 4.ª da 1.150 euros por el ascendiente fallecido «no obstante lo dispuesto en el apartado anterior», de modo que esa cuantía sustituye a la del art. 59.1 y al aumento del art. 59.2.
- **Caso:** un padre de 80 años que fallece en el período aporta 1.150 euros y no 1.150 más 1.400.
- **Fuente:** LIRPF art. 61 norma 4.ª y art. 59.1 y 59.2, texto consolidado (BOE-A-2006-20764).


### Artículo 60

#### Interpretación · [LIRPF 60.2] · `def minimoPorDiscapacidadDeDependientes`

- **Dónde:** `LeyEspanola/IRPF/Minimos.lean:1365`
- **Decisión:** el art. 60.2 exige que el ascendiente o descendiente «genere derecho a la aplicación del mínimo a que se refieren los artículos 58 y 59»; el que ha fallecido en el período lo genera por la norma 4.ª del art. 61, de modo que también aporta el mínimo por discapacidad aunque el fallecimiento reduzca su mínimo por descendientes o ascendientes a los 2.400 o 1.150 euros.
- **Caso:** un hijo con grado del 65 por ciento que fallece en el período aporta los 2.400 euros de la norma 4.ª y, además, 9.000 euros más 3.000 de gastos de asistencia del art. 60.2; si el fallecido no computara aquí, solo serían 2.400 euros.
- **Fuente:** LIRPF art. 60.2, art. 61 norma 4.ª y art. 58.1, texto consolidado (BOE-A-2006-20764).

#### Interpretación · [LIRPF 60.3] · `structure Discapacidad`

- **Dónde:** `LeyEspanola/IRPF/Minimos.lean:254`
- **Decisión:** el art. 60.3 considera acreditado el grado igual o superior al 65 por ciento cuando la incapacidad sea declarada judicialmente «aunque no alcance dicho grado», de modo que esa marca eleva el grado a los efectos de los arts. 60.1 y 60.2.
- **Caso:** una persona con grado reconocido del 33 por ciento e incapacidad declarada judicialmente aplica 9.000 euros más 3.000 de gastos de asistencia, no 3.000.
- **Fuente:** LIRPF art. 60.3, texto consolidado (BOE-A-2006-20764).

#### Interpretación · [LIRPF 60.3] · `structure Discapacidad`

- **Dónde:** `LeyEspanola/IRPF/Minimos.lean:254`
- **Decisión:** la Ley 8/2021, de 2 de junio, suprimió la incapacitación judicial y la sustituyó por las medidas de apoyo del Código Civil; el art. 60.3 sigue hablando de «personas cuya incapacidad sea declarada judicialmente» y la AEAT asimila a ese supuesto la curatela representativa establecida por resolución judicial, pero no la curatela meramente asistencial, que no acredita por sí sola ni la condición de persona con discapacidad ni el grado del 65 por ciento.
- **Caso:** con grado reconocido del 33 por ciento y curatela representativa se aplican 9.000 euros más 3.000 de gastos de asistencia; con curatela meramente asistencial y el mismo grado, solo 3.000.
- **Fuente:** LIRPF art. 60.3, texto consolidado (BOE-A-2006-20764); Ley 8/2021, de 2 de junio, por la que se reforma la legislación civil y procesal para el apoyo a las personas con discapacidad en el ejercicio de su capacidad jurídica; INFORMA de la AEAT 134574, «Acreditación condición de discapacitado: incapacidad judicial».


### Artículo 61

#### Criterio · [LIRPF 61] · `Criterios.exigeTodasLasRentasAlGradoMasCercano`

- **Dónde:** `LeyEspanola/IRPF/Minimos.lean:219`
- **Bifurcación:** Art. 61 norma 1.ª: cuando varios contribuyentes con distinto grado de parentesco concurren sobre el mismo ascendiente o descendiente, ¿han de superar los 8.000 euros de rentas todos los del grado más cercano para que el mínimo se quede en ese grado? `false` = no, basta con que uno los supere (lectura adoptada); `true` = sí, han de superarlos todos. Caso: dos contribuyentes del grado 1 con 5.000 y 20.000 euros de rentas y uno del grado 2 con 30.000: con `false` el mínimo se queda en el grado 1 y se prorratea entre los dos; con `true` va al grado 2. Fuente: LIRPF art. 61 norma 1.ª, texto consolidado (BOE-A-2006-20764).
- **Lectura por defecto:** `false`
- **Caso:** dos contribuyentes del grado 1 con 5.000 y 20.000 euros de rentas y uno del grado 2 con 30.000: con `false` el mínimo se queda en el grado 1 y se prorratea entre los dos; con `true` va al grado 2.
- **Fuente:** LIRPF art. 61 norma 1.ª, texto consolidado (BOE-A-2006-20764).

#### Criterio · [LIRPF 61] [LIRPF 58.1] · `Criterios.elFallecidoConservaSuOrden`

- **Dónde:** `LeyEspanola/IRPF/Minimos.lean:227`
- **Bifurcación:** Art. 61 norma 4.ª: el descendiente que fallece en el período impositivo, ¿conserva su número de orden del art. 58.1, de modo que los supervivientes se ordenan como si siguiera vivo? `false` = no lo conserva (adoptado): los supervivientes se ordenan entre sí; `true` = lo conserva y su puesto queda vacío, de modo que el que le sigue pasa a la cuantía del orden que ocupa. Caso: de tres hijos fallece el segundo, de dos años: con `false` el mínimo por descendientes es de 7.500 euros (2.400 del fallecido más 2.400 y 2.700 de los otros dos); con `true`, de 8.800 (2.400 del fallecido más 2.400 y 4.000, la cuantía del tercer orden). Fuente: LIRPF art. 61 norma 4.ª y art. 58.1, texto consolidado (BOE-A-2006-20764).
- **Lectura por defecto:** `false`
- **Caso:** de tres hijos fallece el segundo, de dos años: con `false` el mínimo por descendientes es de 7.500 euros (2.400 del fallecido más 2.400 y 2.700 de los otros dos); con `true`, de 8.800 (2.400 del fallecido más 2.400 y 4.000, la cuantía del tercer orden).
- **Fuente:** LIRPF art. 61 norma 4.ª y art. 58.1, texto consolidado (BOE-A-2006-20764).

#### Criterio · [LIRPF 61] [LIRPF 57] · `Criterios.prorrateaTambienElMinimoDelContribuyente`

- **Dónde:** `LeyEspanola/IRPF/Minimos.lean:236`
- **Bifurcación:** Art. 61: la norma 1.ª manda prorratear «el mínimo por descendientes, ascendientes o discapacidad», pero el encabezamiento del artículo habla de «los mínimos a que se refieren los artículos 57, 58, 59 y 60», entre los que está el mínimo del contribuyente. ¿Alcanza el prorrateo también a ese mínimo? `false` = no (lectura adoptada): cada contribuyente aplica íntegro su mínimo del art. 57 y el prorrateo recae solo sobre los mínimos por descendientes, ascendientes y discapacidad de ascendientes y descendientes; `true` = sí, se reparte también el mínimo del contribuyente con los concurrentes que declare `Circunstancias.concurrentes.contribuyente`. Caso: el matrimonio con tres hijos del «Ejemplo 1» del Manual de la AEAT, en declaración individual: con `false` el mínimo personal y familiar es 5.550 + 4.550 + 1.500 = 11.600 euros; con `true` sería 2.775 + 4.550 + 1.500 = 8.825 y no cuadraría con la cifra publicada. Fuente: LIRPF art. 61, encabezamiento y norma 1.ª, texto consolidado (BOE-A-2006-20764), y AEAT, Manual práctico de Renta 2024, capítulo 14, «Ejemplo 1», que en la declaración individual de cada cónyuge parte de los 5.550 euros íntegros del mínimo del contribuyente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c14-adecuacion-impuesto-circunstancias-personales/ejemplos-practicos/ejemplo-1.html
- **Lectura por defecto:** `false`
- **Caso:** el matrimonio con tres hijos del «Ejemplo 1» del Manual de la AEAT, en declaración individual: con `false` el mínimo personal y familiar es 5.550 + 4.550 + 1.500 = 11.600 euros; con `true` sería 2.775 + 4.550 + 1.500 = 8.825 y no cuadraría con la cifra publicada.
- **Fuente:** LIRPF art. 61, encabezamiento y norma 1.ª, texto consolidado (BOE-A-2006-20764), y AEAT, Manual práctico de Renta 2024, capítulo 14, «Ejemplo 1», que en la declaración individual de cada cónyuge parte de los 5.550 euros íntegros del mínimo del contribuyente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c14-adecuacion-impuesto-circunstancias-personales/ejemplos-practicos/ejemplo-1.html

#### Interpretación · [LIRPF 61] · `def gradoQueAplica`

- **Dónde:** `LeyEspanola/IRPF/Minimos.lean:1520`
- **Decisión:** el art. 61 norma 1.ª solo prevé el desplazamiento «a los del siguiente grado» cuando los del grado más cercano no superan los 8.000 euros. El modelo aplica esa regla grado a grado, de modo que el mínimo pasa al siguiente y, si tampoco este los supera, al primero que sí los supere; solo cuando no los supera ningún grado se queda en el más cercano, porque el texto no dice entonces a quién corresponde.
- **Caso:** con 5.000 euros en el grado 1, 6.000 en el grado 2 y 20.000 en el grado 3, el modelo atribuye el mínimo a los del grado 3; con 5.000, 6.000 y 7.000 lo deja en el grado 1.
- **Fuente:** LIRPF art. 61 norma 1.ª, texto consolidado (BOE-A-2006-20764).

#### Interpretación · [LIRPF 61] · `structure ConcurrentesDelMinimo`

- **Dónde:** `LeyEspanola/IRPF/Minimos.lean:1721`
- **Decisión:** el art. 61 norma 1.ª solo reparte «cuando dos o más contribuyentes tengan derecho a la aplicación del mínimo [...] respecto de los mismos ascendientes o descendientes», y cada mínimo se reparte por separado (el de descendientes entre los que tienen derecho por el mismo descendiente, el de ascendientes y el de discapacidad de dependientes con sus propios concurrentes), de modo que el modelo da una lista a cada uno y deja vacías las que no se compartan.
- **Caso:** dos hermanos sostienen el mínimo por ascendientes de su madre, que convive solo con uno de ellos: el que convive con ella se queda los 1.150 euros enteros —lista vacía en `ascendientes`— aunque los dos hermanos compartan, en cambio, el mínimo por descendientes de sus propios hijos.
- **Fuente:** LIRPF art. 61 norma 1.ª, texto consolidado (BOE-A-2006-20764).

#### Interpretación · [LIRPF 61] · `def parteDelMinimo`

- **Dónde:** `LeyEspanola/IRPF/Minimos.lean:1750`
- **Decisión:** como `prorrateo` da partes iguales, cualquiera de ellas vale para el declarante, y la lista ha de contenerlo con el grado de parentesco que aplica; si no lo contiene, la parte devuelta es la de otro concurrente y el modelo no puede detectarlo.
- **Caso:** dos cónyuges con un hijo comparten el mínimo por descendientes de 2.400 euros: con `[{ grado := 1, rentasAnuales := euros 20000 }, { grado := 1, rentasAnuales := euros 20000 }]` cada uno aplica 1.200 euros; con la lista vacía, 2.400.
- **Fuente:** LIRPF art. 61 norma 1.ª, texto consolidado (BOE-A-2006-20764), y AEAT, Manual práctico de Renta 2024, capítulo 14, «Ejemplo 1», que reparte el mínimo por descendientes al 50 por ciento entre los dos cónyuges: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c14-adecuacion-impuesto-circunstancias-personales/ejemplos-practicos/ejemplo-1.html


### Artículo 63

#### Simplificación · [LIRPF 63.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CuotaYEscalas.lean:3`
- **Decisión:** El tipo medio de gravamen se calcula truncado en los dos decimales que el texto exige en lugar de redondeado.
- **Caso:** una cuota de 3.055,50 € sobre una base liquidable de 30.000 € da un tipo medio exacto del 10,185 %, que el modelo expresa como 10,18 % (1.018 puntos básicos) en vez de 10,19 %.
- **Fuente:** LIRPF arts. 63.2, 74.2 y 80.2 (BOE-A-2006-20764): «se expresará con dos decimales».


### Artículo 64

#### Laguna · [LIRPF 64] [LIRPF 64.1] [LIRPF 57.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CuotaYEscalas.lean:3`
- **Decisión:** * Los arts. 64 y 75 no fijan un importe mínimo de las anualidades ni exigen que superen el incremento de 1.980 €, de modo que la fórmula legal, aplicada con un importe muy bajo, rebaja la cuota sin que el contribuyente soporte apenas anualidad; el modelo lo resuelve con el criterio `Criterios.anualidadesRequierenImportePositivo` y no con una regla que el texto no da.
- **Caso:** un contribuyente con 30.000 euros de base liquidable general y una anualidad por alimentos de 100 euros: con el criterio por defecto la anualidad no altera la cuota, y con la lectura literal la escala se aplica por separado a los 100 euros y al resto, de modo que la cuota baja.
- **Fuente:** LIRPF arts. 64.1 y 75.1 (BOE-A-2006-20764), que aplican la escala a la anualidad y al resto de la base sin exigir importe mínimo ni relación con el incremento de 1.980 € del mínimo personal y familiar (art. 57.2).

#### Interpretación · [LIRPF 64] [LIRPF 63.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CuotaYEscalas.lean:3`
- **Decisión:** Los arts. 64 y 75 no exigen que el importe de las anualidades sea positivo, aunque hablan de contribuyentes «que satisfagan las anualidades»; la bifurcación queda en `Criterios.anualidadesRequierenImportePositivo`.
- **Caso:** base liquidable general de 30.000 €, mínimo personal y familiar de 5.550 € y anualidades de 0 €: con la lectura adoptada se aplica la regla general del art. 63.1 (3.055,50 €); con la alternativa, la fórmula del art. 64 daría 2.867,40 €.
- **Fuente:** LIRPF arts. 64 y 75 (BOE-A-2006-20764): «Los contribuyentes que satisfagan las anualidades por alimentos a sus hijos … aplicarán la escala … separadamente al importe de las anualidades por alimentos y al resto de la base liquidable general».

#### Criterio · [LIRPF 64] [LIRPF 63.1] · `Criterios.anualidadesRequierenImportePositivo`

- **Dónde:** `LeyEspanola/IRPF/CuotaYEscalas.lean:199`
- **Bifurcación:** Arts. 64 y 75: ¿la especialidad de las anualidades por alimentos exige un importe positivo? `true` = sí, porque la ley habla de contribuyentes «que satisfagan las anualidades» (lectura adoptada); `false` = basta con que el importe sea inferior a la base liquidable general, como dice literalmente el precepto. Caso: base liquidable general de 30.000 €, mínimo de 5.550 € y anualidades de 0 €: con `true` rige el art. 63.1 (3.055,50 €); con `false`, la fórmula del art. 64 (2.867,40 €). Fuente: LIRPF arts. 64 y 75 (BOE-A-2006-20764): «Los contribuyentes que satisfagan las anualidades por alimentos a sus hijos … cuando el importe de aquellas sea inferior a la base liquidable general».
- **Lectura por defecto:** `true`
- **Caso:** base liquidable general de 30.000 €, mínimo de 5.550 € y anualidades de 0 €: con `true` rige el art. 63.1 (3.055,50 €); con `false`, la fórmula del art. 64 (2.867,40 €).
- **Fuente:** LIRPF arts. 64 y 75 (BOE-A-2006-20764): «Los contribuyentes que satisfagan las anualidades por alimentos a sus hijos … cuando el importe de aquellas sea inferior a la base liquidable general».


### Artículo 67

#### Interpretación · [LIRPF 67.1] [LIRPF 68.7] [LIRPF 68.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Deducciones.lean:3`
- **Decisión:** Los regímenes transitorios de la DT 15.ª y de la DT 18.ª remiten a la redacción vigente a 31 de diciembre de 2014 y a 31 de diciembre de 2012, que el texto consolidado de `fuentes/` no reproduce. Las dos redacciones se han comprobado en las versiones del BOE consolidadas por fecha, y sus porcentajes, bases máximas y coeficientes se reciben como parámetros (`ParametrosAlquiler2014`, `ParametrosVivienda2012`): la estructura del régimen transitorio —a quién alcanza y con qué incompatibilidades— sí se formaliza, y las cifras pueden corregirse sin tocar las definiciones.
- **Caso:** la base máxima de la deducción por alquiler llega a cero justo en la base imponible de 24.107,20 €, que es el límite subjetivo de la deducción en la redacción a la que remite la DT 15.ª.
- **Fuente:** LIRPF DT 15.ª.2, que remite a los arts. 67.1, 68.7 y 77.1 en su redacción en vigor a 31 de diciembre de 2014: el art. 68.7 de la versión consolidada publicada el 17 de octubre de 2014 (https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764&p=20141017&tn=1), la última con el apartado en vigor y sin cambios desde el 28 de septiembre de 2013 (https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764&p=20130928&tn=1), dice «el 10,05 por ciento», «24.107,20 euros», «9.040 euros» y «1,4125», y el reparto al 50 por ciento entre las dos cuotas está en los arts. 67.1.b) y 77.1.a) de esa misma versión. DT 18.ª.2, que remite a los arts. 67.1, 68.1, 70.1, 77.1 y 78: los arts. 68.1.1.º (el 7,5 por ciento estatal y los 9.040 euros de base máxima) y 78.2.a) (el 7,5 por ciento autonómico) de la versión publicada el 31 de octubre de 2012 (https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764&p=20121031&tn=1), la última en vigor el 31 de diciembre de 2012: la supresión del art. 68.1 por la Ley 16/2012, de 27 de diciembre, tiene efectos desde el 1 de enero de 2013.


### Artículo 68

#### Fricción · [LIRPF 68] [LIRPF 68.3] [LIRPF 67.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Liquidacion.lean:12`
- **Decisión:** las deducciones de los apartados 2, 3, 4 y 5 del art. 68 se reparten entre la cuota íntegra estatal y la autonómica, y cada módulo lo calcula por su cuenta con una regla distinta para el céntimo impar. `Deducciones.DeduccionesArt68.totalEstatal` resta del Estado `aplicarPB x 5000`, que es la mitad truncada, de modo que a la comunidad le toca la mitad redondeada al alza. `CuotaYEscalas` trae el mismo reparto en `mitadDeduccionesEstatal` y `mitadDeduccionesAutonomica`, pero con `Criterios.centimoImparDeLaMitadAlEstado := true` por defecto, que da la mitad truncada a la comunidad y la alzada al Estado: justo al revés. Encadenar los dos valores por defecto resta una vez menos el céntimo impar, y el contribuyente paga un céntimo de más. El flujo recibe la bifurcación en `Criterios.centimoImparDelArt68ALaComunidad`, que por defecto cierra el reparto (`elArt68SeRestaUnaSolaVez`); con `false` se pierde el céntimo, como demuestra `elRepartoPorDefectoPierdeElCentimoImpar`.
- **Caso:** 5 céntimos de base de donativos del art. 68.3. Con el reparto del flujo el Estado resta `aplicarPB 5 5000 = 2` y la comunidad `(5+1)/2 = 3`, y se deducen los 5. Si la cuota líquida autonómica se calcula con el criterio por defecto de `CuotaYEscalas`, la comunidad resta `5/2 = 2` y solo se deducen 4: falta un céntimo.
- **Fuente:** LIRPF arts. 67.1.b) y 77.1.a) (BOE-A-2006-20764): «El 50 por ciento del importe total de las deducciones previstas en los apartados 2, 3, 4 y 5 del artículo 68». El 67.1.a) resta íntegras las de los apartados 1 y 6 del art. 68, sin porcentaje. El texto fija el porcentaje pero no el redondeo del céntimo impar.

#### Criterio · [LIRPF 68] [LIRPF 67.1] [LIRPF 68.3] · `Criterios.centimoImparDelArt68ALaComunidad`

- **Dónde:** `LeyEspanola/IRPF/Liquidacion.lean:165`
- **Bifurcación:** Reparto del céntimo impar de la mitad de las deducciones de los apartados 2 a 5 del art. 68 entre las cuotas íntegras estatal y autonómica (arts. 67.1.b) y 77.1.a). `true` = la comunidad resta la mitad redondeada al alza, que es el complemento exacto de la mitad truncada que le da al Estado `Deducciones.DeduccionesArt68.totalEstatal` (lectura adoptada por el flujo); `false` = se usa el criterio por defecto de `CuotaYEscalas`, que también da la mitad truncada a la comunidad y deja un céntimo sin deducir. Caso: 5 céntimos de base de donativos del art. 68.3. Con `true` se deducen los 5 (Estado 2, comunidad 3); con `false` se deducen 4 (Estado 2, comunidad 2). Fuente: LIRPF arts. 67.1.b) y 77.1.a) (BOE-A-2006-20764): «El 50 por ciento del importe total de las deducciones previstas en los apartados 2, 3, 4 y 5 del artículo 68».
- **Lectura por defecto:** `true`
- **Caso:** 5 céntimos de base de donativos del art. 68.3. Con `true` se deducen los 5 (Estado 2, comunidad 3); con `false` se deducen 4 (Estado 2, comunidad 2).
- **Fuente:** LIRPF arts. 67.1.b) y 77.1.a) (BOE-A-2006-20764): «El 50 por ciento del importe total de las deducciones previstas en los apartados 2, 3, 4 y 5 del artículo 68».

#### Fricción · [LIRPF 68] [LIRPF 68.3] [LIRPF 67.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/LiquidacionAutonomo.lean:10`
- **Decisión:** las deducciones de los apartados 2 a 5 del art. 68 se reparten entre la cuota íntegra estatal y la autonómica, y cada módulo lo hace con una regla distinta para el céntimo impar. `Deducciones.DeduccionesArt68.totalEstatal` resta del Estado `aplicarPB x 5000`, que es la mitad truncada, de modo que a la comunidad le toca la mitad alzada; `CuotaYEscalas` trae el mismo reparto en `mitadDeduccionesEstatal` y `mitadDeduccionesAutonomica`, pero con `Criterios.centimoImparDeLaMitadAlEstado := true` por defecto, que da la mitad truncada a la comunidad y la alzada al Estado, justo al revés. Encadenar los dos valores por defecto resta un céntimo de menos y el contribuyente paga un céntimo de más. El flujo recibe la bifurcación en `Criterios.centimoImparDelArt68ALaComunidad`, que por defecto cierra el reparto (`elArt68SeRestaUnaSolaVez`); con `false` se pierde el céntimo (`elRepartoPorDefectoPierdeElCentimoImpar`).
- **Caso:** 5 céntimos de base de donativos del art. 68.3. Con el reparto del flujo el Estado resta `aplicarPB 5 5000 = 2` y la comunidad `(5 + 1) / 2 = 3`, y se deducen los 5; con el criterio por defecto de `CuotaYEscalas` la comunidad resta 2 y solo se deducen 4.
- **Fuente:** LIRPF arts. 67.1.a) y 77.1.a) (BOE-A-2006-20764): «El 50 por ciento del importe total de las deducciones previstas en los apartados 2, 3, 4 y 5 del artículo 68»; el texto fija el porcentaje pero no el redondeo del céntimo impar.

#### Criterio · [LIRPF 68] [LIRPF 67.1] [LIRPF 68.3] · `Criterios.centimoImparDelArt68ALaComunidad`

- **Dónde:** `LeyEspanola/IRPF/LiquidacionAutonomo.lean:266`
- **Bifurcación:** Reparto del céntimo impar de la mitad de las deducciones de los apartados 2 a 5 del art. 68 entre las cuotas íntegras estatal y autonómica (arts. 67.1.a) y 77.1.a). `true` = la comunidad resta la mitad redondeada al alza, que es el complemento exacto de la mitad truncada que le da al Estado `Deducciones.DeduccionesArt68.totalEstatal` (lectura adoptada por el flujo); `false` = se usa el criterio por defecto de `CuotaYEscalas`, que también da la mitad truncada a la comunidad y deja un céntimo sin deducir. Caso: 5 céntimos de base de donativos del art. 68.3. Con `true` se deducen los 5 (Estado 2, comunidad 3); con `false` se deducen 4 (Estado 2, comunidad 2). Fuente: LIRPF arts. 67.1.a) y 77.1.a) (BOE-A-2006-20764): «El 50 por ciento del importe total de las deducciones previstas en los apartados 2, 3, 4 y 5 del artículo 68».
- **Lectura por defecto:** `true`
- **Caso:** 5 céntimos de base de donativos del art. 68.3. Con `true` se deducen los 5 (Estado 2, comunidad 3); con `false` se deducen 4 (Estado 2, comunidad 2).
- **Fuente:** LIRPF arts. 67.1.a) y 77.1.a) (BOE-A-2006-20764): «El 50 por ciento del importe total de las deducciones previstas en los apartados 2, 3, 4 y 5 del artículo 68».

#### Simplificación · [LIRPF 68.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Deducciones.lean:3`
- **Decisión:** Los plazos que la ley expresa en años se computan en meses cuando el texto fija umbrales abiertos («superior a tres años e inferior a doce años»): 36 y 144 meses.
- **Caso:** una permanencia de tres años y seis meses (42 meses) cumple el art. 68.1.3.º.a); una de doce años exactos (144 meses) no cumple, porque el texto exige un plazo inferior a doce años.
- **Fuente:** LIRPF art. 68.1.3.º.a) (BOE-A-2006-20764, texto consolidado).

#### Simplificación · [LIRPF 68.1] · `def deduccionNuevaEmpresa`

- **Dónde:** `LeyEspanola/IRPF/Deducciones.lean:433`
- **Decisión:** la ventana de suscripción y la permanencia se comprueban como condiciones en el momento de la deducción; no se modela la pérdida posterior del beneficio si el contribuyente transmite antes del plazo, que el texto no acompaña de una regla de reintegro con intereses.
- **Caso:** quien suscribe en 2026 y vende en 2028 —dos años— no alcanza la permanencia de más de tres años y no cumple la condición, sin que el precepto fije una regularización.
- **Fuente:** LIRPF art. 68.1.3.º.a) (BOE-A-2006-20764).

#### Simplificación · [LIRPF 68.4] [LIRPF 101.4] [LIRPF 33] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/PagosACuenta.lean:3`
- **Decisión:** Las condiciones de la letra h) del número 3.º del art. 68.4 que el art. 101.4 exige para reducir el 60 % del capital mobiliario —domicilio y objeto social exclusivo en Ceuta o Melilla, o tres años de operación efectiva y material con rentas bonificadas del art. 33 del texto refundido de la Ley del Impuesto sobre Sociedades— no se comprueban aquí: se reciben en un solo dato booleano, porque este módulo formaliza el tipo de retención y no los requisitos de la deducción.
- **Caso:** el dividendo de una sociedad domiciliada en Ceuta con objeto social exclusivo allí se marca como procedente de las sociedades de la letra h) y se retiene al 7,6 %; el de una sociedad que solo tiene un local comercial en Ceuta, al 19 %, sin que este módulo compruebe cuál de los supuestos de la letra h) concurre.
- **Fuente:** art. 101.4, párrafo segundo, y art. 68.4.3.º.h) LIRPF (BOE-A-2006-20764).

#### Fricción · [LIRPF 68.6] [LIRPF 67.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Deducciones.lean:3`
- **Decisión:** * La deducción por alquiler de la vivienda habitual del art. 68.6, vigente desde 2026, se resta íntegra de la cuota íntegra estatal (art. 67.1.a), mientras que la del régimen transitorio de la DT 15.ª se rige por la redacción a 31 de diciembre de 2014, que la repartía entre las dos cuotas. Además, el art. 68.6 y la DT 15.ª son incompatibles para la misma vivienda y período.
- **Caso:** quien celebró el contrato en 2014 no puede aplicar el art. 68.6 por esa vivienda, y quien lo celebró en 2024 no puede aplicar la DT 15.ª.
- **Fuente:** LIRPF art. 67.1.a), art. 68.6 y DT 15.ª.3 (BOE-A-2006-20764).


### Artículo 69

#### Criterio · [LIRPF 69.1] [LIRPF 68] [LIRPF 68.3] [LIRPF 68.5] · `Criterios.limiteBaseConjunto`

- **Dónde:** `LeyEspanola/IRPF/Deducciones.lean:158`
- **Bifurcación:** Art. 69.1: ¿el 10 % de la base liquidable limita conjuntamente el conjunto de las bases de los apartados 3 y 5 del art. 68 o cada una por separado? `false` = por separado, porque el texto dice «para cada una de ellas» (lectura adoptada); `true` = conjuntamente. Caso: base liquidable de 30.000 €, con base de donativos (art. 68.3) de 4.000 € y base de Patrimonio Histórico (art. 68.5) de 4.000 €. Con `false` cada base se reduce a 3.000 € y se computan 6.000 €; con `true` el conjunto se reduce a 3.000 €. Fuente: LIRPF art. 69.1 (BOE-A-2006-20764): «no podrá exceder para cada una de ellas del 10 por ciento de la base liquidable del contribuyente».
- **Lectura por defecto:** `false`
- **Caso:** base liquidable de 30.000 €, con base de donativos (art. 68.3) de 4.000 € y base de Patrimonio Histórico (art. 68.5) de 4.000 €. Con `false` cada base se reduce a 3.000 € y se computan 6.000 €; con `true` el conjunto se reduce a 3.000 €.
- **Fuente:** LIRPF art. 69.1 (BOE-A-2006-20764): «no podrá exceder para cada una de ellas del 10 por ciento de la base liquidable del contribuyente».


### Artículo 72

#### Simplificación · [LIRPF 72.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CuotaYEscalas.lean:3`
- **Decisión:** Los días de permanencia en cada comunidad autónoma y los componentes de renta del centro de intereses se reciben ya determinados por comunidad, porque el art. 72.1.1.º y el 72.1.2.º describen dónde se entienden obtenidas las rentas y no fijan un cómputo día a día.
- **Caso:** un contribuyente con 200 días en una comunidad y 165 en otra se modela con esos dos pares (comunidad, días); la ley solo manda comparar el número de días.
- **Fuente:** LIRPF art. 72.1.1.º y 72.1.2.º (BOE-A-2006-20764).

#### Interpretación · [LIRPF 72.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CuotaYEscalas.lean:3`
- **Decisión:** El art. 72.1 no dice qué ocurre si el contribuyente permanece el mismo número de días en dos comunidades autónomas; la bifurcación queda en `Criterios.empateDeDiasSeResuelvePorViviendaHabitual` (se adopta la presunción de la vivienda habitual del último párrafo del ordinal 1.º).
- **Caso:** 180 días en cada una de dos comunidades, con vivienda habitual en la primera: con la lectura adoptada reside en la primera; con la alternativa se pasa al centro de intereses del ordinal 2.º.
- **Fuente:** LIRPF art. 72.1.1.º (BOE-A-2006-20764): «Salvo prueba en contrario, se considerará que una persona física permanece en el territorio de una Comunidad Autónoma cuando en dicho territorio radique su vivienda habitual».

#### Criterio · [LIRPF 72.1] · `Criterios.empateDeDiasSeResuelvePorViviendaHabitual`

- **Dónde:** `LeyEspanola/IRPF/CuotaYEscalas.lean:171`
- **Bifurcación:** Art. 72.1: cuando el contribuyente permanece el mismo número de días en dos comunidades autónomas, ¿decide la presunción de la vivienda habitual del ordinal 1.º (lectura adoptada) o se pasa al principal centro de intereses del ordinal 2.º? `true` = vivienda habitual; `false` = centro de intereses. Caso: 180 días en cada una de dos comunidades con vivienda habitual en la primera: con `true` reside en la primera; con `false` se acude al centro de intereses. Fuente: LIRPF art. 72.1.1.º (BOE-A-2006-20764): «Salvo prueba en contrario, se considerará que una persona física permanece en el territorio de una Comunidad Autónoma cuando en dicho territorio radique su vivienda habitual».
- **Lectura por defecto:** `true`
- **Caso:** 180 días en cada una de dos comunidades con vivienda habitual en la primera: con `true` reside en la primera; con `false` se acude al centro de intereses.
- **Fuente:** LIRPF art. 72.1.1.º (BOE-A-2006-20764): «Salvo prueba en contrario, se considerará que una persona física permanece en el territorio de una Comunidad Autónoma cuando en dicho territorio radique su vivienda habitual».

#### Simplificación · [LIRPF 72.3] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CuotaYEscalas.lean:3`
- **Decisión:** Los tres años de permanencia continuada que consolidan el cambio de residencia del art. 72.3 se computan en 36 meses.
- **Caso:** una nueva residencia de 35 meses no consolida el cambio y la presunción del art. 72.3 puede operar; una de 36 meses sí lo consolida.
- **Fuente:** LIRPF art. 72.3 (BOE-A-2006-20764): «salvo que la nueva residencia se prolongue de manera continuada durante, al menos, tres años».


### Artículo 73

#### Fricción · [LIRPF 73] [LIRPF 62] [LIRPF 74.1] [LIRPF 76] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Liquidacion.lean:12`
- **Decisión:** la escala autonómica general llega vacía por defecto. `CuotaYEscalas.EscalasAutonomicas` se declara con `general := []`, de modo que la cuota íntegra autonómica del art. 73 de un escenario que no fije la escala es cero, aunque la cuota íntegra estatal del art. 62 sea positiva. El flujo no puede rellenarla: el art. 74.1.1.º remite a las escalas aprobadas por cada comunidad conforme a la Ley 22/2009.
- **Caso:** el escenario `asalariadoSimple` con `escalas := {}` da una cuota íntegra estatal de 2.425,50 euros y una autonómica de 0, cuando la misma escala estatal aplicada como autonómica da 2.425,50 en las dos.
- **Fuente:** LIRPF art. 74.1.1.º (BOE-A-2006-20764) y Ley 22/2009, de 18 de diciembre, a la que remite; el art. 76 sí fija la escala del ahorro y por eso `EscalasAutonomicas.ahorro` no viene vacía.

#### Fricción · [LIRPF 73] [LIRPF 74.1] [LIRPF 76] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/LiquidacionAutonomo.lean:10`
- **Decisión:** la escala autonómica general llega vacía por defecto. `CuotaYEscalas.EscalasAutonomicas` se declara con `general := []`, de modo que la cuota íntegra autonómica del art. 73 de un escenario que no fije la escala es cero aunque la estatal sea positiva; el flujo no puede rellenarla porque el art. 74.1.1.º remite a las escalas aprobadas por cada comunidad.
- **Caso:** el escenario `profesionalSimplificada` con `escalas := {}` da una cuota íntegra autonómica de 0.
- **Fuente:** LIRPF arts. 73 y 74.1.1.º (BOE-A-2006-20764) y Ley 22/2009, de 18 de diciembre; el art. 76 sí fija la escala del ahorro y por eso `EscalasAutonomicas.ahorro` no viene vacía.


### Artículo 77

#### Interpretación · [LIRPF 77.1] [LIRPF 68] [LIRPF 67.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CuotaYEscalas.lean:3`
- **Decisión:** El art. 77.1.a) ordena restar el 50 % del importe total de las deducciones de los apartados 2 a 5 del art. 68 sin fijar el reparto del céntimo impar con la otra mitad del art. 67.1.a); la bifurcación queda en `Criterios.centimoImparDeLaMitadAlEstado`.
- **Caso:** deducciones de 5 céntimos: con la lectura adoptada el Estado resta 3 céntimos y la comunidad 2; con la alternativa, al contrario.
- **Fuente:** LIRPF arts. 67.1.a) y 77.1.a) (BOE-A-2006-20764): «El 50 por ciento del importe total de las deducciones previstas en los apartados 2, 3, 4 y 5 del artículo 68».

#### Criterio · [LIRPF 77.1] [LIRPF 67.1] [LIRPF 68] · `Criterios.centimoImparDeLaMitadAlEstado`

- **Dónde:** `LeyEspanola/IRPF/CuotaYEscalas.lean:191`
- **Bifurcación:** Art. 77.1.a) frente al art. 67.1.a): reparto del céntimo impar de la mitad de las deducciones de los apartados 2 a 5 del art. 68. `true` = la mitad estatal se lleva el céntimo impar (lectura adoptada); `false` = se lo lleva la mitad autonómica. Caso: deducciones de 5 céntimos: con `true` el Estado resta 3 y la comunidad 2; con `false`, al contrario. Fuente: LIRPF arts. 67.1.a) y 77.1.a) (BOE-A-2006-20764): «El 50 por ciento del importe total de las deducciones».
- **Lectura por defecto:** `true`
- **Caso:** deducciones de 5 céntimos: con `true` el Estado resta 3 y la comunidad 2; con `false`, al contrario.
- **Fuente:** LIRPF arts. 67.1.a) y 77.1.a) (BOE-A-2006-20764): «El 50 por ciento del importe total de las deducciones».


### Artículo 80

#### Simplificación · [LIRPF 80.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CuotaYEscalas.lean:3`
- **Decisión:** El importe del impuesto extranjero y la base gravada en el extranjero se reciben como datos: el art. 80.1.a) exige que el tributo sea «de naturaleza idéntica o análoga», lo que es un juicio de calificación y no una regla de cuantía.
- **Caso:** 20.000 € gravados en el extranjero con un impuesto de 4.000 € se modelan con esos dos importes y la deducción se limita por el tipo medio efectivo.
- **Fuente:** LIRPF art. 80.1.a) (BOE-A-2006-20764).

#### Criterio · [LIRPF 80.1] [LIRPF 80.2] · `Criterios.tipoMedioDeDobleImposicionPorClaseDeRenta`

- **Dónde:** `LeyEspanola/IRPF/CuotaYEscalas.lean:180`
- **Bifurcación:** Art. 80.1.b) y 80.2: ¿el límite del tipo medio efectivo se aplica por clases de renta (general y del ahorro) por separado, como pide diferenciar el tipo (lectura adoptada), o sobre el conjunto de la base liquidable? `true` = por clases, cada una con el tipo medio de la cuota líquida que se le atribuye (`cuotaLiquidaAtribuida`); `false` = el tipo medio de la cuota líquida total sobre la base liquidable total. Caso: 10.000 € de renta general al 20 % y 10.000 € de renta del ahorro al 10 %: con `true` el límite es 2.000 € + 1.000 €; con `false`, 3.000 € sobre el conjunto. Fuente: LIRPF art. 80.2 (BOE-A-2006-20764): «se deberá diferenciar el tipo de gravamen que corresponda a las rentas generales y del ahorro, según proceda»; Manual práctico de Renta 2025, cap. 18, «Ejemplo: Deducción por doble imposición internacional», letras B.1 y B.2, que atribuye a cada clase su parte de la cuota líquida antes de calcular el tipo medio.
- **Lectura por defecto:** `true`
- **Caso:** 10.000 € de renta general al 20 % y 10.000 € de renta del ahorro al 10 %: con `true` el límite es 2.000 € + 1.000 €; con `false`, 3.000 € sobre el conjunto.
- **Fuente:** LIRPF art. 80.2 (BOE-A-2006-20764): «se deberá diferenciar el tipo de gravamen que corresponda a las rentas generales y del ahorro, según proceda»; Manual práctico de Renta 2025, cap. 18, «Ejemplo: Deducción por doble imposición internacional», letras B.1 y B.2, que atribuye a cada clase su parte de la cuota líquida antes de calcular el tipo medio.

#### Simplificación · [LIRPF 80.2] [LIRPF 11] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CuotaYEscalas.lean:3`
- **Decisión:** El reparto de la cuota líquida del art. 80.2 se trunca al céntimo en cada clase, de modo que la suma de las cuotas atribuidas puede quedarse un céntimo por debajo de la cuota líquida total.
- **Caso:** 7.330,25 € de cuota líquida total repartidos entre una clase con 6.430,25 € de cuota íntegra (5.337,93 €) y otra con 2.400 € (1.992,31 €) suman 7.330,24 €.
- **Fuente:** LIRPF art. 80.2 (BOE-A-2006-20764); Ley 46/1998, art. 11 (redondeo al céntimo más próximo); el céntimo no repartido no altera el tipo medio de ninguna de las dos clases.

#### Interpretación · [LIRPF 80.2] [LIRPF 80.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CuotaYEscalas.lean:3`
- **Decisión:** El art. 80.2 manda «diferenciar el tipo de gravamen que corresponda a las rentas generales y del ahorro», pero no dice si el límite del art. 80.1.b) se aplica por clases de renta o sobre el conjunto; la bifurcación queda en `Criterios.tipoMedioDeDobleImposicionPorClaseDeRenta`.
- **Caso:** 10.000 € de renta general gravada al 20 % y 10.000 € de renta del ahorro gravada al 10 %: con la lectura adoptada se deducen hasta 2.000 € y 1.000 € por separado; con la alternativa, hasta 3.000 € sobre el conjunto.
- **Fuente:** LIRPF art. 80.2 (BOE-A-2006-20764): «A tal fin, se deberá diferenciar el tipo de gravamen que corresponda a las rentas generales y del ahorro, según proceda».

#### Interpretación · [LIRPF 80.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CuotaYEscalas.lean:3`
- **Decisión:** El art. 80.2 no dice cómo se reparte la cuota líquida total entre las dos clases de renta. Se adopta el reparto del Modelo 100, que atribuye a cada clase la parte de la cuota líquida proporcional a su cuota íntegra (`cuotaLiquidaAtribuida`), porque sin él el tipo medio de una clase se calcula sobre una cuota que no es la suya.
- **Caso:** el ejemplo del Manual práctico de Renta 2025 da 1.885,20 € de deducción con el reparto (889,20 € por la renta general y 996,00 € por la del ahorro) y 2.180 € sin él, que es lo que sale de aplicar a cada clase los 7.330,25 € de cuota líquida total.
- **Fuente:** LIRPF art. 80.2 (BOE-A-2006-20764); Manual práctico de Renta 2025, cap. 18, «Ejemplo: Deducción por doble imposición internacional», letras B.1 y B.2 (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c18-cuota-liquida-resultante-autoliquidacion/deducciones-cuota-liquida-total/deduccion-doble-imposicion-internacional/ejemplo-deduccion-doble-imposicion-internacional.html).

#### Interpretación · [LIRPF 80.2] · `def cuotaLiquidaAtribuida`

- **Dónde:** `LeyEspanola/IRPF/CuotaYEscalas.lean:1522`
- **Decisión:** el art. 80.2 manda «diferenciar el tipo de gravamen que corresponda a las rentas generales y del ahorro», pero no dice cómo se reparte entre las dos clases la cuota líquida total. Se adopta el reparto con el que opera el Modelo 100: la cuota líquida de cada clase es la cuota líquida total multiplicada por el cociente entre su cuota íntegra y la cuota íntegra total.
- **Caso:** cuota líquida total de 7.330,25 € y cuotas íntegras general de 6.430,25 € y total de 8.830,25 €: la clase general recibe 5.337,93 € y la del ahorro 1.992,31 €. Sin atribuir, cada clase partiría de los 7.330,25 € y el ejemplo del Manual daría 2.180 € de deducción en vez de 1.885,20 €.
- **Fuente:** LIRPF art. 80.2 (BOE-A-2006-20764); Manual práctico de Renta 2025, cap. 18, «Ejemplo: Deducción por doble imposición internacional», letras B.1 y B.2, de la sede electrónica de la AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c18-cuota-liquida-resultante-autoliquidacion/deducciones-cuota-liquida-total/deduccion-doble-imposicion-internacional/ejemplo-deduccion-doble-imposicion-internacional.html).

#### Interpretación · [LIRPF 80.2] · `def tipoMedioEfectivoDeLaClase`

- **Dónde:** `LeyEspanola/IRPF/CuotaYEscalas.lean:1540`
- **Decisión:** el apartado 2 divide «la cuota líquida total» por «la base liquidable» sin decir de qué clase; en la lectura por clases de renta que adopta `Criterios.tipoMedioDeDobleImposicionPorClaseDeRenta` se toma la base liquidable de la propia clase, que es la que el Manual emplea para la general (31.200 €) y para el ahorro (12.000 €).
- **Caso:** con la base del ahorro (12.000 €) el tipo del ejemplo del Manual es el 16,60 %; con la base general (31.200 €), el 6,38 %.
- **Fuente:** LIRPF art. 80.2 (BOE-A-2006-20764): «multiplicar por 100 el cociente obtenido de dividir la cuota líquida total por la base liquidable»; Manual práctico de Renta 2025, cap. 18, «Ejemplo: Deducción por doble imposición internacional», letras B.1 y B.2.

#### Interpretación · [LIRPF 80.2] [LIRPF 86.1] [LIRPF 86.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ReglamentoIRPF.lean:3`
- **Decisión:** El art. 80.2 reduce en un 60 por ciento «el tipo de retención a que se refiere el artículo 86.1» y los tipos fijos del 80.1.3.º a 5.º, mientras que el art. 86.2 prohíbe que el tipo «resultante de lo dispuesto en el apartado anterior» sea inferior al 2, 15, 0,8 o 6 por ciento. Se interpreta que la reducción se aplica al tipo del art. 86.1 y que los mínimos del art. 86.2 se comprueban después, porque el propio art. 86.2 ya fija en Ceuta y Melilla mínimos reducidos (0,8 y 6 por ciento, que son el 40 por ciento de 2 y 15) y aplicarlos también al tipo ya reducido contaría dos veces la minoración regional.
- **Caso:** un residente en Ceuta con 21.000 euros de retribución y relación laboral ordinaria tiene un tipo del 14,87 por ciento, que el art. 80.2 deja en el 5,94; con una relación laboral especial de carácter dependiente el mínimo del 86.2 eleva el tipo al 6 por ciento, y no al 2,4 que saldría de reducir el mínimo ya aplicado.
- **Fuente:** arts. 80.2 y 86.2 del RD 439/2007 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).


### Artículo 81

#### Criterio · [LIRPF 81.1] · `Criterios.treintaDiasSoloSiAltaPosterior`

- **Dónde:** `LeyEspanola/IRPF/Deducciones.lean:177`
- **Bifurcación:** Art. 81.1: «o que en dicho momento o en cualquier momento posterior estén dadas de alta en el régimen correspondiente de la Seguridad Social o mutualidad con un período mínimo, en este último caso, de 30 días cotizados». `true` = los 30 días solo se exigen cuando el alta es posterior al nacimiento, porque «en este último caso» se refiere a «en cualquier momento posterior» (lectura adoptada); `false` = se exigen siempre que el título sea el alta, porque se refiere al alta con su período mínimo. Caso: alta coetánea al nacimiento con 20 días cotizados y sin prestación por desempleo: con `true` la deducción es de 1.200 €; con `false`, de 0 €. Fuente: LIRPF art. 81.1 (BOE-A-2006-20764): «que en el momento del nacimiento del menor perciban prestaciones contributivas o asistenciales del sistema de protección de desempleo, o que en dicho momento o en cualquier momento posterior estén dadas de alta en el régimen correspondiente de la Seguridad Social o mutualidad con un período mínimo, en este último caso, de 30 días cotizados».
- **Lectura por defecto:** `true`
- **Caso:** alta coetánea al nacimiento con 20 días cotizados y sin prestación por desempleo: con `true` la deducción es de 1.200 €; con `false`, de 0 €.
- **Fuente:** LIRPF art. 81.1 (BOE-A-2006-20764): «que en el momento del nacimiento del menor perciban prestaciones contributivas o asistenciales del sistema de protección de desempleo, o que en dicho momento o en cualquier momento posterior estén dadas de alta en el régimen correspondiente de la Seguridad Social o mutualidad con un período mínimo, en este último caso, de 30 días cotizados».

#### Criterio · [LIRPF 81.2] [LIRPF 83.3] [LIRPF 83] · `Criterios.incrementosDel81SeAcumulan`

- **Dónde:** `LeyEspanola/IRPF/ReglamentoIRPF.lean:297`
- **Bifurcación:** Art. 81.2: los importes del cuadro «se incrementarán en 600 euros en el caso de pensiones o haberes pasivos [...] y en 1.200 euros para prestaciones o subsidios por desempleo». ¿Se acumulan los dos incrementos cuando el perceptor cobra a la vez una pensión y una prestación por desempleo? `false` = se aplica solo el mayor (adoptado); `true` = se suman, como el art. 83.3.e) dice expresamente de sus propias reducciones. Caso: perceptor de una pensión y de un subsidio de desempleo de 20.000 euros: con `false` el mínimo excluido sube 1.200 euros y con `true` 1.800. Fuente: art. 81.2 frente al art. 83.3.e), que añade «Estas reducciones son compatibles entre sí» solo para las del art. 83 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).
- **Lectura por defecto:** `false`
- **Caso:** perceptor de una pensión y de un subsidio de desempleo de 20.000 euros: con `false` el mínimo excluido sube 1.200 euros y con `true` 1.800.
- **Fuente:** art. 81.2 frente al art. 83.3.e), que añade «Estas reducciones son compatibles entre sí» solo para las del art. 83 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).


### Artículo 82

#### Interpretación · [LIRPF 82.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/TributacionConjunta.lean:6`
- **Decisión:** la regla 1.ª del art. 82.1 no exige comprobar la convivencia de los hijos menores; solo excluye a «los que, con el consentimiento de los padres, vivan independientes de éstos», y esa exclusión es la que aplica `Persona.cumpleRequisitosHijo`. La convivencia solo se comprueba en la modalidad 2.ª, donde el texto la exige expresamente («todos los hijos que convivan con uno u otro»).
- **Caso:** un hijo de 10 años interno en un colegio lejos del domicilio familiar sigue integrando la unidad familiar del matrimonio; si la regla 1.ª exigiera convivencia, quedaría fuera.
- **Fuente:** LIRPF art. 82.1.1.ª.a y art. 82.1.2.ª, texto consolidado (https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764).

#### Interpretación · [LIRPF 82.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/TributacionConjunta.lean:6`
- **Decisión:** el art. 82.1.1.ª.b dice «hijos mayores de edad incapacitados judicialmente sujetos a patria potestad prorrogada o rehabilitada». El modelo los describe con dos marcas (`incapacitadoJudicialmente` y `patriaPotestadProrrogada`), que representan igual cualquier otra terminología con que la ley civil designe el apoyo a la persona mayor que sigue sujeta a la potestad de sus padres.
- **Caso:** un hijo de 30 años con patria potestad prorrogada integra la unidad familiar del matrimonio; con 30 años y sin ella, no.
- **Fuente:** LIRPF art. 82.1.1.ª.b, texto consolidado (BOE-A-2006-20764).

#### Criterio · [LIRPF 82.1] · `Criterios.excluirMenorIndependienteSinConsentimiento`

- **Dónde:** `LeyEspanola/IRPF/TributacionConjunta.lean:152`
- **Bifurcación:** Art. 82.1.1.ª.a: ¿queda fuera de la unidad familiar el hijo menor que vive independiente de los padres **sin** su consentimiento? `false` = no queda fuera (lectura literal, adoptada), porque el precepto solo exceptúa a los que viven independientes «con el consentimiento de los padres»; `true` = sí queda fuera, porque la independencia de hecho excluye igual que la consentida. Caso: un hijo de 17 años que vive con su pareja desde marzo sin consentimiento de los padres: con `false` sigue integrando la unidad familiar y cuenta para la modalidad 1.ª; con `true`, no. Fuente: LIRPF art. 82.1.1.ª.a, texto consolidado (BOE-A-2006-20764).
- **Lectura por defecto:** `false`
- **Caso:** un hijo de 17 años que vive con su pareja desde marzo sin consentimiento de los padres: con `false` sigue integrando la unidad familiar y cuenta para la modalidad 1.ª; con `true`, no.
- **Fuente:** LIRPF art. 82.1.1.ª.a, texto consolidado (BOE-A-2006-20764).


### Artículo 83

#### Simplificación · [LIRPF 83.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/TributacionConjunta.lean:6`
- **Decisión:** los 10 días del art. 83.2 se cuentan como días transcurridos desde el requerimiento, sin distinguir naturales o hábiles.
- **Caso:** requerimiento notificado el 20 de junio: en el modelo la opción manifestada el 30 de junio (diez días después) es válida.
- **Fuente:** LIRPF art. 83.2 («en el plazo de 10 días a partir del requerimiento»); el precepto no precisa el cómputo, que en el derecho tributario general fija la Ley 58/2003, no incluida en `fuentes/`.

#### Simplificación · [LIRPF 83.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/TributacionConjunta.lean:6`
- **Decisión:** [LIRPF 83.2] el art. 83.2 prohíbe modificar la opción «una vez finalizado el plazo reglamentario de declaración», pero no fija ese plazo ni su cómputo: la Ley lo deja al desarrollo reglamentario y el Reglamento del Impuesto, a su vez, a la orden ministerial que aprueba los modelos y establece «la forma, lugar y plazos de su presentación». El modelo recibe el dato como hecho (`Modificacion.trasElPlazoReglamentario`) y no lo calcula; el carácter estricto del precepto se mantiene, sin margen para una modificación tardía del mismo período.
- **Caso:** opción por la conjunta ejercitada en la declaración de 2025 y declaración individual presentada después del plazo reglamentario de ese mismo período: no es admisible, porque el precepto no permite modificar la opción del período una vez vencido el plazo.
- **Fuente:** LIRPF art. 83.2, párrafo segundo, texto consolidado (BOE-A-2006-20764): «La opción ejercitada para un período impositivo no podrá ser modificada con posterioridad respecto del mismo una vez finalizado el plazo reglamentario de declaración», y art. 61.5 del Reglamento del Impuesto, aprobado por el Real Decreto 439/2007, de 30 de marzo (BOE-A-2007-6820): «El Ministro de Economía y Hacienda aprobará los modelos de declaración y establecerá la forma, lugar y plazos de su presentación».


### Artículo 84

#### Simplificación · [LIRPF 84.2] [LIRPF 56.3] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/TributacionConjunta.lean:6`
- **Decisión:** el ajuste del mínimo personal y familiar para el cálculo del gravamen autonómico que el art. 84.2.2.º remite al art. 56.3 se recibe como parámetro (`ajusteAutonomico`), porque sus importes los aprueba cada comunidad autónoma y el texto no fija cifra.
- **Caso:** una comunidad autónoma que incremente el mínimo en 200 € lo pasa como parámetro; el modelo no fija ninguna cifra por su cuenta.
- **Fuente:** LIRPF art. 84.2.2.º y art. 56.3, que remite a la Ley 22/2009, de 18 de diciembre.

#### Simplificación · [LIRPF 84.2] [LIRPF 51] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/TributacionConjunta.lean:6`
- **Decisión:** el art. 84.2.3.º y el art. 84.2.4.º sitúan la reducción por tributación conjunta en la base imponible «con carácter previo a las reducciones previstas en los artículos 51, 53 y 54 y en la disposición adicional undécima». Este módulo la aplica sobre la base imponible que recibe y no modela el orden frente a esas otras reducciones, cuyos límites y cuantías están en `LeyEspanola/IRPF/BaseImponibleYLiquidable.lean`: la prioridad del precepto se traduce en que la reducción conjunta se calcula sobre la base sin minorar y en que su remanente pasa a la base del ahorro antes de aquellas.
- **Caso:** base imponible general de 2.000 €, aportación de 1.500 € a un plan de pensiones (art. 51) y reducción conjunta de 3.400 €: por el orden del precepto los 2.000 € de la base general los absorbe la reducción conjunta, 1.400 € de remanente minoran la base del ahorro y la aportación al plan ya no reduce nada; con el orden inverso la aportación absorbería 1.500 €, la reducción conjunta solo 500 € y pasarían 2.900 € al ahorro.
- **Fuente:** LIRPF arts. 84.2.3.º y 84.2.4.º, texto consolidado (BOE-A-2006-20764): «la base imponible, con carácter previo a las reducciones previstas en los artículos 51, 53 y 54 y en la disposición adicional undécima de esta Ley, se reducirá en 3.400 euros anuales».

#### Simplificación · [LIRPF 84.6] [LIRPF 11] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/TributacionConjunta.lean:6`
- **Decisión:** el prorrateo de la deuda del art. 84.6 se calcula con división entera truncada en céntimos, de modo que los prorrateos pueden sumar algún céntimo menos que la cuota.
- **Caso:** cuota de 100 céntimos entre tres miembros con rentas iguales: 33 céntimos cada uno y 1 céntimo sin repartir.
- **Fuente:** LIRPF art. 84.6 y, para el redondeo al céntimo, el art. 11 de la Ley 46/1998 que ya cita `LeyEspanola/IRPF/Tipos.lean`.


### Artículo 85

#### Simplificación · [LIRPF 85.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ArrendamientoDetallado.lean:4`
- **Decisión:** El año del período impositivo se recibe como dato y los días de posesión se fijan en el campo `diasDePosesionEnElPeriodo`, que por defecto son todos los del período. Los días en que el inmueble no pertenece al contribuyente no generan rendimiento del capital ni renta imputada.
- **Caso:** un piso comprado el 1 de julio de 2025 y alquilado desde el 1 de agosto tiene 184 días de posesión, 153 arrendados y 31 vacíos: imputa 31 días (152,87 euros) y no los 212 que saldrían de descontar los días arrendados de los 365 del período (1.045,47 euros).
- **Fuente:** art. 85.1 LIRPF, que prorratea «el valor catastral correspondiente a cada inmueble ... de forma proporcional al número de días que corresponda en cada período impositivo».

#### Simplificación · [LIRPF 85.1] [LIRPF 1.57] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ArrendamientoDetallado.lean:4`
- **Decisión:** El tipo de imputación se despacha por la redacción del art. 85.1 que corresponde al año: el tipo único del 1,1 o 2 por ciento, con la DA 55.ª, hasta 2026 y la escala por tramos desde 2027. La base sustitutiva del párrafo tercero —el 50 por ciento del mayor entre el valor comprobado y el de adquisición, para inmuebles sin valor catastral— se formaliza en `LeyEspanola.IRPF.CapitalInmobiliario` y no se duplica aquí.
- **Caso:** un inmueble de 90.000 euros de valor catastral con 66 días vacíos de 2024 imputa 32.459 céntimos al 2 por ciento, y los mismos 90.000 euros al 1,1 por ciento dan 17.852; en 2027, con la escala, el año entero imputa 99.000 céntimos y no los 180.000 del tipo único.
- **Fuente:** art. 85.1 LIRPF en la redacción del art. 1.57 de la Ley 26/2014, de 27 de noviembre, que rige hasta el 31 de diciembre de 2026 —así lo dicen las notas de modificación del texto consolidado de `fuentes/es/BOE-A-2006-20764.md`, que citan esa reforma y anuncian la nueva redacción con efectos desde el 1 de enero de 2027— y la DA 55.ª; `LeyEspanola.IRPF.CapitalInmobiliario.tipoUnicoDeImputacion` e `imputacionPorEscala` formalizan las dos redacciones.

#### Simplificación · [LIRPF 85.1] [LIRPF 6.3] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ArrendamientoDetallado.lean:4`
- **Decisión:** La escala del art. 85.1 se aplica aquí al valor catastral de un solo inmueble, que es lo que el caso declara. El texto consolidado la aplica «a la suma de los valores catastrales de los inmuebles a los que se refiere este apartado», de modo que con varios inmuebles imputables la escala se aplica una sola vez sobre la suma y no inmueble a inmueble: la pieza conjunta es `CapitalInmobiliario.rentaImputadaConjunta`.
- **Caso:** dos pisos de 60.000 euros de valor catastral imputan en 2027 1.400 euros con la escala agregada (1.100 euros del primer tramo y el 1,5 por ciento de los 20.000 restantes) y 1.320 con la escala aplicada a cada uno por separado (660 cada uno): la lectura del módulo solo coincide con el texto cuando el contribuyente no tiene otros inmuebles imputables.
- **Fuente:** art. 85.1 LIRPF, párrafo primero, en la redacción con efectos desde el 1 de enero de 2027 (art. 6.3.2 del Real Decreto-ley 29/2026, de 6 de octubre, BOE-A-2026-20823).

#### Simplificación · [LIRPF 85.1] [LIRPF 23.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ArrendamientoDetallado.lean:4`
- **Decisión:** Los días arrendados no pueden exceder de los días de posesión del período: `diasVacios` es la resta truncada en cero de los dos, de modo que un caso con más días arrendados que de posesión deja la imputación en cero en lugar de fallar. Los teoremas `losDiasArrendadosYLosVaciosCubrenLosDiasDePosesion` y `losDiasArrendadosDeMasNoDejanRentaImputada` fijan la lectura.
- **Caso:** 400 días arrendados de un período de 365 dejan 0 días vacíos y ninguna renta imputada, en vez de los 45 días que faltan para cubrir el período.
- **Fuente:** art. 85.1 LIRPF, que prorratea el valor catastral «de forma proporcional al número de días que corresponda en cada período impositivo», y art. 23.1.a.1.º LIRPF, que limita los gastos a los del bien en el período.

#### Interpretación · [LIRPF 85.1] [LIRPF 85] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ArrendamientoDetallado.lean:4`
- **Decisión:** El art. 85.1 excluye de la imputación los inmuebles «generadores de rendimientos del capital». Se interpreta que esa exclusión opera día a día: los días arrendados generan rendimiento del capital inmobiliario y los restantes dejan el inmueble a disposición del titular y se imputan por el art. 85, sin que la imputación alcance a los días arrendados ni se compute dos veces.
- **Caso:** un piso alquilado 300 días de 2024 y vacío los 66 restantes suma 113.937 céntimos de rendimiento neto y 32.459 de renta imputada; imputar el año entero daría 180.000 céntimos en lugar de 32.459, y no imputar los días vacíos perdería esos 32.459.
- **Fuente:** art. 85.1 LIRPF, párrafo segundo («de forma proporcional al número de días que corresponda en cada período impositivo»), y Manual práctico de Renta 2025 de la AEAT, mismo capítulo.

#### Interpretación · [LIRPF 85.1] [LIRPF 6.3] [LIRPF 85] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CapitalInmobiliario.lean:3`
- **Decisión:** Hasta el 31 de diciembre de 2026 el art. 85.1 se aplica con un tipo único —el 2 por ciento y, si los valores catastrales se revisaron en el período o en los diez anteriores, el 1,1 por ciento— y desde el 1 de enero de 2027 con la escala por tramos que reproduce el texto consolidado: la modificación del art. 6.3.2 del Real Decreto-ley 29/2026, de 6 de octubre, tiene efectos desde esa fecha según la anotación del propio texto. El módulo selecciona la redacción por el año del período impositivo (`redaccionArt85`).
- **Caso:** un inmueble urbano con 200.000 € de valor catastral de un municipio sin revisión imputa 4.000 € en 2026 (2 por ciento) y 2.600 € en 2027 (1,1 por ciento sobre los primeros 100.000 € y 1,5 por ciento sobre los otros 100.000 €).
- **Fuente:** BOE-A-2006-20764, art. 85.1 y su anotación («Se modifica el apartado 1, con efectos desde 1 de enero de 2027, por el art. 6.3.2 del Real Decreto-ley 29/2026») y DA 55.ª, que habla del «porcentaje de imputación del 1,1 por ciento previsto en el artículo 85».

#### Interpretación · [LIRPF 85.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CapitalInmobiliario.lean:3`
- **Decisión:** El art. 85.1 prorratea el valor «en función del número de días que corresponda en cada período impositivo», de modo que el divisor es la duración del año a que se imputa la renta —365 días o 366 en los bisiestos— y no una constante de 365. Con un divisor fijo, un inmueble poseído los 366 días de 2024 imputaría 366/365 del valor catastral, esto es, un 2,0055 por ciento con el tipo del 2 por ciento: más que el porcentaje anual que el precepto y la DA 55.ª fijan. El módulo calcula la duración del período con `diasDelPeriodo`, que aplica la regla gregoriana completa de los años bisiestos —múltiplos de cuatro, salvo los múltiplos de cien que no lo sean de cuatrocientos: 2000 fue bisiesto y 2100 no lo será—, que es la del calendario oficial.
- **Caso:** 46.200 € de valor catastral poseídos 90 días de 2024 imputan al 2 por ciento 227,21 € (90/366) y los mismos 90 días de 2023, 227,83 € (90/365); poseídos los 366 días de 2024, 100.000 € imputan exactamente 2.000 € y nunca más del 2 por ciento.
- **Fuente:** BOE-A-2006-20764, art. 85.1, párrafo segundo; AEAT, Manual práctico de Renta 2024, capítulo 4, «Caso práctico» («2 % (46.200 euros × 90/366) = 227,21»), https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c04-rendimientos-capital-inmobiliario/caso-practico.html

#### Interpretación · [LIRPF 85.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CapitalInmobiliario.lean:3`
- **Decisión:** El prorrateo por días del art. 85.1 alcanza también al valor sustitutivo del párrafo tercero (el 50 por ciento del mayor entre el valor comprobado y el de adquisición), porque el precepto prorratea «el valor catastral correspondiente a cada inmueble» y ese párrafo sustituye al valor catastral, no a la renta imputada.
- **Caso:** un inmueble sin valor catastral con 300.000 € de valor comprobado, poseído 73 días de 2026: la base es 30.000 € (50 por ciento de 300.000 €, prorrateado a la quinta parte) y la renta imputada 600 €; sin prorratear el valor sustitutivo sería 3.000 €.
- **Fuente:** BOE-A-2006-20764, art. 85.1, párrafos segundo y tercero.

#### Interpretación · [LIRPF 85.3] [LIRPF 6] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ReglamentoIRPF.lean:3`
- **Decisión:** El art. 85.3 minora la cuota de retención «en la parte que proporcionalmente corresponda a tales retribuciones» cuando «todo o parte de la cuantía total de las retribuciones» derive de una relación laboral o estatutaria de cuantía inferior a 23.171,89 euros. Se interpreta que la minoración se prorratea por el cociente entre las retribuciones de esa relación y la cuantía total de las retribuciones, que es la única proporción que el precepto permite construir con los datos que él mismo maneja.
- **Caso:** un trabajador con 20.000 euros de cuantía total, de los que 12.000 derivan de la relación laboral, minora la cuota en 1.033,58 × 12.000 / 20.000 = 620,14 euros en 2027; si los 20.000 derivaran íntegramente de esa relación, la minoración sería de 634,38 euros.
- **Fuente:** art. 85.3 del RD 439/2007, en la redacción del art. 6 del Real Decreto-ley 38/2026, de 17 de noviembre (BOE-A-2026-24120), y texto consolidado del Reglamento (https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).

#### Interpretación · [LIRPF 85.3] [LIRPF 6] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ReglamentoIRPF.lean:3`
- **Decisión:** El art. 85.3.b) dice que la minoración procede «cuando las retribuciones a las que se refiere este apartado estén comprendidas entre 23.171,89 euros anuales y 18.004 euros anuales», con los umbrales invertidos respecto del apartado 3 y de la letra a). Se interpreta que el tramo es el comprendido entre 18.004 y 23.171,89 euros, que es el único que queda libre entre las dos letras y el que permite que la minoración decrezca de forma continua desde 1.033,58 euros hasta cero.
- **Caso:** con 20.000 euros de retribuciones de la relación laboral la minoración es de 634,38 euros, y con 23.171 euros de 18 céntimos; leer los umbrales al pie de la letra dejaría sin minoración todo el tramo entre 18.004 y 23.171,89 euros.
- **Fuente:** art. 85.3.a) y b) del RD 439/2007, en la redacción del art. 6 del Real Decreto-ley 38/2026, de 17 de noviembre (BOE-A-2026-24120), y texto consolidado del Reglamento (https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).

#### Duda · [LIRPF 85.4] [LIRPF 81] [LIRPF 81.1] [LIRPF 88.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ReglamentoIRPF.lean:3`
- **Decisión:** * El art. 85.4 limita la cuota de retención al 43 por ciento de la diferencia entre la cuantía total de retribución y «el que corresponda, según su situación, de los mínimos excluidos de retención previstos en el artículo 81». El art. 81.1 condiciona ese mínimo al número de hijos y a la situación, pero no dice qué mínimo se toma cuando el contribuyente no ha comunicado su situación y el pagador aplica la situación 3.ª por defecto.
- **Caso:** un contribuyente que no comunica sus datos y cobra 30.000 euros se limita con el mínimo de la situación 3.ª sin hijos (15.876 euros); si hubiera comunicado dos hijos, el límite subiría.
- **Fuente:** arts. 81.1 y 85.4 del RD 439/2007 y art. 88.2 del mismo texto, que obliga al pagador a aplicar el tipo sin tener en cuenta las circunstancias no comunicadas.


### Artículo 89

#### Simplificación · [LIRPF 89] [LIRPF 30.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ReglamentoIRPF.lean:3`
- **Decisión:** Los días de los plazos administrativos se cuentan como días naturales, salvo los que el texto califica de hábiles ([RIRPF 89.B.2]), que se reciben como un número de días distinto.
- **Caso:** los diez días del art. 89.A.2.b) para que la Administración entregue la comunicación se cuentan seguidos, y los diez días hábiles del art. 89.B.2 excluyen domingos y festivos.
- **Fuente:** art. 30.2 de la Ley 39/2015, de 1 de octubre, del Procedimiento Administrativo Común (https://www.boe.es/buscar/act.php?id=BOE-A-2015-10565), y el propio texto, que solo usa «hábiles» en el art. 89.B.2.

#### Simplificación · [LIRPF 89.3] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Gestion.lean:3`
- **Decisión:** Todos los importes van en céntimos de euro y los porcentajes en puntos básicos, con división entera truncada, como el resto de `LeyEspanola/IRPF/`.
- **Caso:** 10.000 € repartidos por partes iguales entre 3 comuneros dan 3.333 € a cada uno y sobran 1 €, porque el reparto es truncado; el texto no fija el destino del céntimo sobrante.
- **Fuente:** art. 89.3 LIRPF (BOE-A-2006-20764): «si éstos no constaran a la Administración tributaria en forma fehaciente, se atribuirán por partes iguales».


### Artículo 91

#### Simplificación · [LIRPF 91.1] · `structure Participacion91`

- **Dónde:** `LeyEspanola/IRPF/RegimenesInternacionales.lean:338`
- **Decisión:** se modela un único porcentaje por sujeto asumiendo que `propia`, `vinculadas` y `parientes` se miden sobre el mismo parámetro (capital, fondos propios, resultados o derechos de voto), sin mezclar parámetros distintos.
- **Caso:** 30 % en capital del contribuyente y 25 % en derechos de voto de un hermano no alcanzan el 50 % en un mismo parámetro conforme al art. 91.1.a; el llamador debe evaluar cada parámetro por separado.
- **Fuente:** art. 91.1.a LIRPF («en el capital, los fondos propios, los resultados o los derechos de voto»).

#### Criterio · [LIRPF 91.14] [LIRPF 91] · `Criterios.ramaIICDel914ExigeDomicilioEnLaUE`

- **Dónde:** `LeyEspanola/IRPF/RegimenesInternacionales.lean:239`
- **Bifurcación:** Art. 91.14: la rama de instituciones de inversión colectiva exige que la entidad esté «constituida y domiciliada en algún Estado miembro de la Unión Europea». `true` = sí, también para la entidad residente en un Estado del Espacio Económico Europeo que no sea miembro de la Unión (lectura literal adoptada); `false` = basta la residencia en el Espacio Económico Europeo, porque la exclusión se abre a los dos y la letra final solo describe la institución. Caso: fondo domiciliado en Islandia: con `true` no queda excluido del art. 91 y sus rentas se imputan; con `false` queda excluido y no se imputa nada. Fuente: BOE-A-2006-20764, art. 91.14, párrafo único («constituida y domiciliada en algún Estado miembro de la Unión Europea»).
- **Lectura por defecto:** `true`
- **Caso:** fondo domiciliado en Islandia: con `true` no queda excluido del art. 91 y sus rentas se imputan; con `false` queda excluido y no se imputa nada.
- **Fuente:** BOE-A-2006-20764, art. 91.14, párrafo único («constituida y domiciliada en algún Estado miembro de la Unión Europea»).


### Artículo 92

#### Interpretación · [LIRPF 92.5] · `def periodoDeImputacion92`

- **Dónde:** `LeyEspanola/IRPF/RegimenesInternacionales.lean:1411`
- **Decisión:** «el primero o el último período impositivo por el que deba tributar ... según los casos» se lee como el último período de quien ya había dejado de ser contribuyente y el primero de quien todavía no lo era.
- **Caso:** contraprestación pagada en 2027 a quien dejó de ser contribuyente en 2025: la imputación va al período 2025 y no al del pago.
- **Fuente:** BOE-A-2006-20764, art. 92.5.1.º.


### Artículo 93

#### Simplificación · [LIRPF 93.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Gestion.lean:3`
- **Decisión:** La condición de «profesional altamente cualificado» del art. 93.1.b).4.º y la de «actividad emprendedora» del art. 93.1.b).3.º se reciben como datos, porque el texto las remite a la Ley 14/2013 y a la Ley 28/2022 y a su desarrollo reglamentario.
- **Caso:** un investigador contratado por una empresa emergente con el 45 % de sus retribuciones ligadas a la actividad de I+D cumple el art. 93.1.b).4.º; con el 40 % exacto no, porque el texto exige «más del 40 %».
- **Fuente:** art. 93.1.b).4.º LIRPF (BOE-A-2006-20764): «percibiendo por ello una remuneración que represente en conjunto más del 40 % de la totalidad de los rendimientos empresariales, profesionales y del trabajo personal».

#### Interpretación · [LIRPF 93.1] [LIRPF 93] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Gestion.lean:3`
- **Decisión:** El art. 93.1.b) enumera las causas del desplazamiento y excluye la relación laboral especial de los deportistas profesionales; se modela como causa que no habilita el régimen.
- **Caso:** un futbolista contratado por un club español que no fue residente los cinco años anteriores no puede optar al régimen del art. 93 por la letra b).1.º, aunque cumpla el resto de condiciones.
- **Fuente:** art. 93.1.b).1.º LIRPF (BOE-A-2006-20764): «con excepción de la relación laboral especial de los deportistas profesionales regulada por el Real Decreto 1006/1985».

#### Criterio · [LIRPF 93.2] · `Criterios.escala93Marginal`

- **Dónde:** `LeyEspanola/IRPF/Gestion.lean:209`
- **Bifurcación:** Art. 93.2.e).1.º: la escala del régimen de desplazados («hasta 600.000 euros: 24 %; desde 600.000,01 euros en adelante: 47 %») se aplica por tramos, gravando al 47 % solo el exceso (`true`, lectura adoptada), o un solo tipo a toda la base desde que se supera el umbral (`false`). Caso: base liquidable de 700.000 €. Con `true` la cuota es 144.000 € + 47 % de 100.000 € = 191.000 €; con `false`, 47 % de 700.000 € = 329.000 €. Fuente: art. 93.2.f) LIRPF (BOE-A-2006-20764): «cuando las retribuciones satisfechas por un mismo pagador de rendimientos del trabajo durante el año natural excedan de 600.000 euros, el porcentaje de retención aplicable al exceso será el 47 por ciento», que describe el 47 % como tipo del exceso y no de la totalidad de la base.
- **Lectura por defecto:** `true`
- **Caso:** base liquidable de 700.000 €. Con `true` la cuota es 144.000 € + 47 % de 100.000 € = 191.000 €; con `false`, 47 % de 700.000 € = 329.000 €.
- **Fuente:** art. 93.2.f) LIRPF (BOE-A-2006-20764): «cuando las retribuciones satisfechas por un mismo pagador de rendimientos del trabajo durante el año natural excedan de 600.000 euros, el porcentaje de retención aplicable al exceso será el 47 por ciento», que describe el 47 % como tipo del exceso y no de la totalidad de la base.

#### Interpretación · [LIRPF 93.3] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Gestion.lean:3`
- **Decisión:** El art. 93.3.d) exige que la suma de las bases liquidables de los familiares sea inferior a la del contribuyente principal; no se prorratea ni se compara por separado con cada uno.
- **Caso:** cónyuge con base liquidable de 30.000 € e hijo con 25.000 € frente a una base del contribuyente principal de 60.000 €: la suma (55.000 €) es inferior y el régimen se extiende a ambos; con una base del principal de 50.000 € no se extiende a ninguno.
- **Fuente:** art. 93.3.d) LIRPF (BOE-A-2006-20764): «que la suma de las bases liquidables ... de los contribuyentes en cada uno de los períodos impositivos en los que les resulte de aplicación este régimen especial, sea inferior a la base liquidable del contribuyente a que se refiere el apartado 1 anterior».


### Artículo 94

#### Interpretación · [LIRPF 94.1] [LIRPF 94.2] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/FIFOValoresYCripto.lean:3`
- **Decisión:** El art. 94.1 no exige que la institución de inversión colectiva esté armonizada con la Directiva 2009/65/CE: se aplica a las reguladas en la Ley 35/2003, de 4 de noviembre, y solo excluye del diferimiento los fondos de inversión cotizados y las acciones de las sociedades del mismo tipo. El apartado 1 no lo pide; el apartado 2 sí lo exige, junto con la inscripción en el registro especial de la Comisión Nacional del Mercado de Valores, para las instituciones constituidas y domiciliadas en otros Estados miembros, y añade que la operación se realice a través de entidades comercializadoras inscritas en la CNMV y que no tenga por objeto participaciones análogas a los fondos cotizados. El módulo no añade el requisito de armonización a las instituciones españolas y lo exige a las extranjeras.
- **Caso:** el traspaso entre dos fondos españoles regulados por la Ley 35/2003 difiere aunque alguno no figure entre los armonizados; el reembolso de un fondo cotizado se computa siempre; y el traspaso a un fondo luxemburgués que no esté armonizado, inscrito y comercializado por entidad inscrita en la CNMV no difiere.
- **Fuente:** art. 94.1.a), párrafo 1, LIRPF («instituciones de inversión colectiva reguladas en la Ley 35/2003, de 4 de noviembre, de Instituciones de Inversión Colectiva»), párrafo 3, que excluye «fondos de inversión cotizados o acciones de las sociedades del mismo tipo», y art. 94.2.a), que extiende el régimen a las instituciones «reguladas por la Directiva 2009/65/CE… constituidas y domiciliadas en algún Estado miembro de la Unión Europea e inscritas en el registro especial de la Comisión Nacional del Mercado de Valores» con los tres requisitos de sus números 1.º a 3.º.

#### Interpretación · [LIRPF 94.1] [LIRPF 52.1] [LIRPF 52.2] [LIRPF 94.3] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/FIFOValoresYCripto.lean:3`
- **Decisión:** Las condiciones del art. 94.1.a), número 2.º, se acreditan por el procedimiento del Reglamento: el número de socios es el del último informe trimestral remitido a la CNMV y el contribuyente debe comunicar documentalmente, al ordenar la operación, que no ha participado en más del 5 por ciento del capital ([RIRPF 52.1], [RIRPF 52.2]); la exclusión de los fondos cotizados se reitera en la disposición adicional cuarta del Reglamento ([RIRPF DA4]).
- **Caso:** una SICAV con 800 socios en la que el contribuyente tuvo el 3 % del capital difiere si comunica documentalmente ese extremo al ordenar la operación; si no lo comunica, la transmisión se computa.
- **Fuente:** art. 52.1.a) y b) y art. 52.2 del Reglamento del IRPF, aprobado por el RD 439/2007, de 30 de marzo, y su disposición adicional cuarta; art. 94.3 LIRPF, que remite la determinación del número de socios y del porcentaje al «procedimiento que reglamentariamente se establezca».


### Artículo 95

#### Criterio · [LIRPF 95] · `Criterios.movilizacionDeLaCuenta95terNoEsDisposicion`

- **Dónde:** `LeyEspanola/IRPF/RegimenesInternacionales.lean:249`
- **Bifurcación:** Art. 95 ter.1.c: la movilización de la totalidad de los activos y el efectivo a otra Cuenta de Ahorro e Inversión Financia Europa. `true` = no es disposición y no obliga a integrar la ganancia (lectura adoptada); `false` = es una disposición total a efectos del art. 95 ter.3. Caso: traslado íntegro de una cuenta con 100.000 euros de valor liquidativo y 80.000 de aportaciones pendientes: con `true` no se imputa nada; con `false` se integran 20.000 euros en la base del ahorro. Fuente: BOE-A-2006-20764, art. 95 ter.1.c, en relación con la disposición adicional sexagésima sexta, apartado 3, párrafo tercero, que solo para la cuenta «Reinversión» dice expresamente que «la movilización no tendrá la consideración de disposición ni de nueva aportación».
- **Lectura por defecto:** `true`
- **Caso:** traslado íntegro de una cuenta con 100.000 euros de valor liquidativo y 80.000 de aportaciones pendientes: con `true` no se imputa nada; con `false` se integran 20.000 euros en la base del ahorro.
- **Fuente:** BOE-A-2006-20764, art. 95 ter.1.c, en relación con la disposición adicional sexagésima sexta, apartado 3, párrafo tercero, que solo para la cuenta «Reinversión» dice expresamente que «la movilización no tendrá la consideración de disposición ni de nueva aportación».

#### Criterio · [LIRPF 95] · `Criterios.elExcesoDeAportacionesSobreElLimiteNoHacePerderElRegimen`

- **Dónde:** `LeyEspanola/IRPF/RegimenesInternacionales.lean:259`
- **Bifurcación:** Art. 95 ter.1.f y 95 ter.9: el exceso de las aportaciones pendientes de recuperación sobre 150.000 euros. `false` = el exceso incumple el requisito y hace perder el régimen desde la fecha del incumplimiento (lectura adoptada: el apartado 1.f es un requisito y el apartado 9 sanciona «el incumplimiento de cualquiera de dichos requisitos»); `true` = solo queda fuera del régimen la parte que excede del límite. Caso: cuenta con 160.000 euros de aportaciones pendientes: con `false` hay disposición total presunta en la fecha del exceso, sin la exclusión de gravamen del art. 95 ter.4; con `true` el régimen sigue y solo los 10.000 euros de exceso quedan al margen. Fuente: BOE-A-2006-20764, art. 95 ter.1.f, párrafo primero, y art. 95 ter.9, párrafos primero y segundo.
- **Lectura por defecto:** `false`
- **Caso:** cuenta con 160.000 euros de aportaciones pendientes: con `false` hay disposición total presunta en la fecha del exceso, sin la exclusión de gravamen del art. 95 ter.4; con `true` el régimen sigue y solo los 10.000 euros de exceso quedan al margen.
- **Fuente:** BOE-A-2006-20764, art. 95 ter.1.f, párrafo primero, y art. 95 ter.9, párrafos primero y segundo.

#### Simplificación · [LIRPF 95.1] [LIRPF 95.3] · `def diferenciaImputable95`

- **Dónde:** `LeyEspanola/IRPF/RegimenesInternacionales.lean:1838`
- **Decisión:** el art. 95.3 fija la presunción en el 15 % del «valor de adquisición», sin precisar si en ejercicios posteriores debe tomarse el valor original o el valor ya minorado por los beneficios distribuidos del art. 95.2, y solo el apartado 4 dice expresamente que se tome el valor «que resulte de la aplicación de lo previsto en los apartados anteriores», y lo dice a efectos de la transmisión o reembolso. El modelo recibe el valor de adquisición como parámetro y no elige entre los dos: el que corresponda lo determina quien tenga los datos del apartado 2.
- **Caso:** con 20.000 € de adquisición original y 5.000 € de beneficios distribuidos, el 15 % da 3.000 € sobre el valor original o 2.250 € sobre el valor minorado.
- **Fuente:** arts. 95.2, 95.3 y 95.4 LIRPF (BOE-A-2006-20764): «Los beneficios distribuidos por la institución de inversión colectiva no se imputarán y minorarán el valor de adquisición de la participación», «Se presumirá, salvo prueba en contrario, que la diferencia a que se refiere el apartado 1 es el 15 por ciento del valor de adquisición de la acción o participación» y «debiendo tomarse a estos efectos como valor de adquisición el que resulte de la aplicación de lo previsto en los apartados anteriores».


### Artículo 96

#### Criterio · [LIRPF 96] [LIRPF 96.2] [LIRPF 7] · `Criterios.imvObligaDeclarar`

- **Dónde:** `LeyEspanola/IRPF/Gestion.lean:229`
- **Bifurcación:** Art. 96: ¿obliga a declarar el mero hecho de percibir el ingreso mínimo vital? `false` = no por el art. 96, que no lo menciona (lectura adoptada); `true` = sí, por analogía con la regla de los autónomos del art. 96.2. Caso: perceptor del ingreso mínimo vital de 8.000 € anuales sin otras rentas. Con `false` el art. 96 no le obliga a declarar y solo lo hará si otra norma lo impone; con `true` queda obligado en todo caso, como el autónomo de alta en el RETA. Fuente: art. 96.2 LIRPF (BOE-A-2006-20764), cuyo último párrafo solo obliga «en cualquier caso» a quienes hayan estado de alta como trabajadores por cuenta propia en el RETA o en el RETM; el ingreso mínimo vital se regula en la Ley 19/2021, de 20 de diciembre, y su exención en el art. 7.y) LIRPF, sin que el título XI lo haga causa de declaración obligatoria.
- **Lectura por defecto:** `false`
- **Caso:** perceptor del ingreso mínimo vital de 8.000 € anuales sin otras rentas. Con `false` el art. 96 no le obliga a declarar y solo lo hará si otra norma lo impone; con `true` queda obligado en todo caso, como el autónomo de alta en el RETA.
- **Fuente:** art. 96.2 LIRPF (BOE-A-2006-20764), cuyo último párrafo solo obliga «en cualquier caso» a quienes hayan estado de alta como trabajadores por cuenta propia en el RETA o en el RETM; el ingreso mínimo vital se regula en la Ley 19/2021, de 20 de diciembre, y su exención en el art. 7.y) LIRPF, sin que el título XI lo haga causa de declaración obligatoria.

#### Criterio · [LIRPF 96.2] · `Criterios.perdidasArt962Agregadas`

- **Dónde:** `LeyEspanola/IRPF/Gestion.lean:220`
- **Bifurcación:** Art. 96.2: «pérdidas patrimoniales de cuantía inferior a 500 euros» se refiere al conjunto de las pérdidas patrimoniales del ejercicio (`true`, lectura adoptada), porque el párrafo habla de «límite conjunto», o a cada pérdida considerada por separado (`false`). Caso: dos pérdidas patrimoniales de 400 € cada una y rentas por 900 €. Con `true` el conjunto (800 €) no es inferior a 500 € y hay obligación de declarar; con `false` ninguna de las dos llega a 500 € y no la hay. Fuente: art. 96.2 LIRPF (BOE-A-2006-20764): «con el límite conjunto de 1.000 euros anuales y pérdidas patrimoniales de cuantía inferior a 500 euros».
- **Lectura por defecto:** `true`
- **Caso:** dos pérdidas patrimoniales de 400 € cada una y rentas por 900 €. Con `true` el conjunto (800 €) no es inferior a 500 € y hay obligación de declarar; con `false` ninguna de las dos llega a 500 € y no la hay.
- **Fuente:** art. 96.2 LIRPF (BOE-A-2006-20764): «con el límite conjunto de 1.000 euros anuales y pérdidas patrimoniales de cuantía inferior a 500 euros».


### Artículo 99

#### Fricción · [LIRPF 99.5] [LIRPF 79.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Liquidacion.lean:12`
- **Decisión:** el art. 99.5 limita qué retención es deducible y el art. 79.1.e) la resta sin mirar cómo se practicó. `PagosACuenta.retencionDeducible` aplica la elevación al íntegro del art. 99.5 y decide entre lo retenido y lo que debió retenerse según quién causó el defecto; `CuotaYEscalas.MinoracionesCuotaDiferencial` recibe el importe ya resuelto en sus campos y no llama a esa función, de modo que el encadenamiento es responsabilidad del flujo y ningún módulo lo comprueba.
- **Caso:** una paga de 3.000 euros de una Administración Pública satisfecha sin retención por error de la habilitación. El flujo debe pasar a `retencionesEIngresosACuenta` el resultado de `retencionDeducible`, que es 0; si pasa la retención que debió practicarse, 570 euros, la cuota diferencial baja en esa cuantía.
- **Fuente:** LIRPF arts. 79.1.e) y 99.5 (BOE-A-2006-20764).

#### Simplificación · [LIRPF 99.5] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/PagosACuenta.lean:3`
- **Decisión:** El íntegro presunto del art. 99.5, párrafo 4, se calcula con división redondeada al alza para que el neto resultante no quede por debajo de lo percibido; la Ley no fija el redondeo.
- **Caso:** 800 euros percibidos con un 19 % de retención dan un íntegro presunto de 987,66 euros (98.766 céntimos) frente a 987,65 euros con truncamiento; ambas cantidades cumplen la ecuación del precepto salvo un céntimo.
- **Fuente:** art. 99.5, párrafo 4, LIRPF (BOE-A-2006-20764): «podrá computar como importe íntegro una cantidad que, una vez restada de ella la retención procedente, arroje la efectivamente percibida».

#### Criterio · [LIRPF 99.5] · `Criterios.elSectorPublicoDeduceSoloLoEfectivamenteRetenido`

- **Dónde:** `LeyEspanola/IRPF/PagosACuenta.lean:123`
- **Bifurcación:** Art. 99.5: cuando la retención no se practicó por causa imputable al retenedor y el pagador es el sector público con una retribución legalmente establecida, prevalece la regla especial del párrafo 3 (solo se deduce lo efectivamente retenido) sobre la regla general del párrafo 2 (se deduce lo que debió retenerse). `true` = prevalece la regla especial, adoptada; `false` = prevalece la regla general. Caso: una paga extraordinaria de 3.000 euros de un funcionario satisfecha sin retención por error de la habilitación: con `true` el perceptor deduce 0 euros y tributa por los 3.000 euros íntegros; con `false` deduce los 570 euros que debieron retenerse al 19 %. Fuente: art. 99.5, párrafos 2 y 3, LIRPF (BOE-A-2006-20764): el párrafo 3 limita la deducción a «las cantidades efectivamente retenidas» «en el caso de retribuciones legalmente establecidas que hubieran sido satisfechas por el sector público», sin excepción por la causa del defecto.
- **Lectura por defecto:** `true`
- **Caso:** una paga extraordinaria de 3.000 euros de un funcionario satisfecha sin retención por error de la habilitación: con `true` el perceptor deduce 0 euros y tributa por los 3.000 euros íntegros; con `false` deduce los 570 euros que debieron retenerse al 19 %.
- **Fuente:** art. 99.5, párrafos 2 y 3, LIRPF (BOE-A-2006-20764): el párrafo 3 limita la deducción a «las cantidades efectivamente retenidas» «en el caso de retribuciones legalmente establecidas que hubieran sido satisfechas por el sector público», sin excepción por la causa del defecto.

#### Criterio · [LIRPF 99.5] [LIRPF 99.1] · `Criterios.laRetencionEnExcesoSeDeducePorLoEfectivamenteRetenido`

- **Dónde:** `LeyEspanola/IRPF/PagosACuenta.lean:135`
- **Bifurcación:** Art. 99.5: cuando la retención se practicó por un importe superior al debido —supuesto que el precepto no regula—, el perceptor deduce lo efectivamente retenido y no lo que debió retenerse. `true` = lo efectivamente retenido, adoptado; `false` = lo debido. Caso: un pagador aplica por error el 24 % en vez del 19 % sobre 10.000 euros: con `true` el perceptor deduce 2.400 euros; con `false`, 1.900 euros y debe reclamar los 500 restantes al retenedor. Fuente: art. 99.5, párrafo 2, LIRPF (BOE-A-2006-20764), que solo regula la retención «no practicada» o practicada «por un importe inferior al debido», y art. 99.1, que califica los pagos a cuenta de «deuda tributaria» en todo caso. Nota: el precepto no dice por qué cauce se recupera el exceso ni quién responde de él. La devolución se insta por el procedimiento del art. 221 de la Ley 58/2003, de 17 de diciembre, General Tributaria, cuyo apartado 1.b) comprende el supuesto de que «la cantidad pagada haya sido superior al importe a ingresar resultante de un acto administrativo o de una autoliquidación» y cuyo apartado 4 remite, para el ingreso indebido nacido de una autoliquidación, a la rectificación del art. 120.3 LGT. Este módulo no formaliza ese procedimiento: solo fija que el perceptor deduce lo efectivamente retenido, y la devolución del exceso se insta por aquel cauce. Caso: un pagador que retiene el 24 % en vez del 19 % sobre 10.000 euros deja al perceptor 7.600 euros; este deduce los 2.400 retenidos y solicita la devolución de los 500 euros de exceso por el procedimiento del art. 221 LGT. Fuente: art. 221, apartados 1.b) y 4, de la Ley 58/2003, de 17 de diciembre, General Tributaria (BOE-A-2003-23186).
- **Lectura por defecto:** `true`
- **Caso:** un pagador aplica por error el 24 % en vez del 19 % sobre 10.000 euros: con `true` el perceptor deduce 2.400 euros; con `false`, 1.900 euros y debe reclamar los 500 restantes al retenedor. / un pagador que retiene el 24 % en vez del 19 % sobre 10.000 euros deja al perceptor 7.600 euros; este deduce los 2.400 retenidos y solicita la devolución de los 500 euros de exceso por el procedimiento del art. 221 LGT.
- **Fuente:** art. 99.5, párrafo 2, LIRPF (BOE-A-2006-20764), que solo regula la retención «no practicada» o practicada «por un importe inferior al debido», y art. 99.1, que califica los pagos a cuenta de «deuda tributaria» en todo caso. Nota: el precepto no dice por qué cauce se recupera el exceso ni quién responde de él. La devolución se insta por el procedimiento del art. 221 de la Ley 58/2003, de 17 de diciembre, General Tributaria, cuyo apartado 1.b) comprende el supuesto de que «la cantidad pagada haya sido superior al importe a ingresar resultante de un acto administrativo o de una autoliquidación» y cuyo apartado 4 remite, para el ingreso indebido nacido de una autoliquidación, a la rectificación del art. 120.3 LGT. Este módulo no formaliza ese procedimiento: solo fija que el perceptor deduce lo efectivamente retenido, y la devolución del exceso se insta por aquel cauce. / art. 221, apartados 1.b) y 4, de la Ley 58/2003, de 17 de diciembre, General Tributaria (BOE-A-2003-23186).

#### Simplificación · [LIRPF 99.7] · `def umbralDeExcepcionDelPagoFraccionado`

- **Dónde:** `LeyEspanola/IRPF/PagosACuenta.lean:669`
- **Decisión:** el art. 109.2 RIRPF no se limita al porcentaje de ingresos retenidos. Para las actividades en estimación directa distintas de las agrícolas, ganaderas, forestales y pesqueras exige, además, que el importe neto de la cifra de negocios del último período cuyo plazo de presentación hubiera finalizado sea inferior a 85.000 euros anuales —elevado al año si el período fue más corto— y que la cuota diferencial del art. 79 LIRPF de ese período fuera negativa e igual o superior en valor absoluto a los pagos fraccionados realizados. Solo los apartados 3 y 4, para las agrícolas, ganaderas y forestales, se quedan en el porcentaje. Este módulo no comprueba las dos condiciones adicionales del art. 109.2: recibe la excepción ya decidida en el booleano `exceptuado`.
- **Caso:** un arquitecto en estimación directa con 60.000 euros de cifra de negocios en el último período cerrado y una cuota diferencial negativa de 2.000 euros, superior a los 1.350 euros de pagos fraccionados de ese período, no está obligado a pagar fraccionados aunque el 90 % de sus ingresos no hubiera soportado retención: concurren las letras a) y b) del art. 109.2.
- **Fuente:** arts. 109.1, 109.2, 109.3 y 109.4 RIRPF (BOE-A-2007-6820), el apartado 2 en el texto que el Real Decreto-ley 43/2026, de 24 de noviembre, fija con efectos desde el 1 de enero de 2027.


### Artículo 101

#### Criterio · [LIRPF 101] [LIRPF 68.4] · `Criterios.reduccionCeutaYMelillaSoloEnLosApartadosQueLaPrevén`

- **Dónde:** `LeyEspanola/IRPF/PagosACuenta.lean:112`
- **Bifurcación:** Art. 101: la reducción del 60 % de Ceuta y Melilla solo se aplica en los apartados que la mencionan expresamente (101.1, 101.2, 101.3, 101.4, 101.5, 101.8 y 101.11) y no en los que la omiten (101.6, 101.7, 101.9 y 101.10). `true` = lectura literal, adoptada; `false` = se extiende a todos los rendimientos con derecho a la deducción del art. 68.4. Caso: un premio de 10.000 euros de una combinación aleatoria satisfecho en Melilla por una entidad con derecho a la deducción del art. 68.4 se retiene al 19 % (1.900 euros) con la lectura literal y al 7,6 % (760 euros) si se extiende la reducción. Fuente: art. 101 LIRPF (BOE-A-2006-20764): los apartados 6, 7, 9 y 10 no contienen la cláusula de reducción que sí figura, con el mismo giro, en los apartados 1, 2, 3, 4, 5, 8 y 11; art. 68.4 LIRPF para el presupuesto de la deducción.
- **Lectura por defecto:** `true`
- **Caso:** un premio de 10.000 euros de una combinación aleatoria satisfecho en Melilla por una entidad con derecho a la deducción del art. 68.4 se retiene al 19 % (1.900 euros) con la lectura literal y al 7,6 % (760 euros) si se extiende la reducción.
- **Fuente:** art. 101 LIRPF (BOE-A-2006-20764): los apartados 6, 7, 9 y 10 no contienen la cláusula de reducción que sí figura, con el mismo giro, en los apartados 1, 2, 3, 4, 5, 8 y 11; art. 68.4 LIRPF para el presupuesto de la deducción.

#### Simplificación · [LIRPF 101.2] [LIRPF 80.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/PagosACuenta.lean:3`
- **Decisión:** Las cifras de negocios de un período impositivo de duración inferior al año se elevan al año multiplicando por 12 y dividiendo por los meses de duración. La Ley y el Reglamento ordenan elevar al año sin fijar la fórmula.
- **Caso:** una cifra de negocios de 50.000 euros en seis meses se eleva a 100.000 euros y deja de dar derecho al 19 % del art. 101.2, que exige estar por debajo de 100.000 euros.
- **Fuente:** art. 80.1.3.º RIRPF (BOE-A-2007-6820): «Si dicho período impositivo hubiere tenido una duración inferior al año, el importe neto de la cifra de negocios se elevará al año».

#### Interpretación · [LIRPF 101.2] · `def retencionDeAdministradores`

- **Dónde:** `LeyEspanola/IRPF/PagosACuenta.lean:1332`
- **Decisión:** el precepto no dice de qué período se toma la cifra de negocios; el Reglamento la refiere al último período impositivo finalizado con anterioridad al pago de los rendimientos.
- **Caso:** un consejero cobra en marzo de 2026 de una sociedad cuyo ejercicio 2025 cerró con 90.000 euros de cifra de negocios pero que en 2024 facturó 300.000: se retiene el 19 % porque el período a considerar es el último cerrado, no el anterior.
- **Fuente:** art. 80.1.3.º RIRPF (BOE-A-2007-6820): el 19 % se aplica «cuando los rendimientos procedan de entidades cuyo importe neto de la cifra de negocios del último período impositivo finalizado con anterioridad al pago de los rendimientos sea inferior a 100.000 euros».

#### Simplificación · [LIRPF 101.4] [LIRPF 68.4] · `def tipoDelCapitalMobiliario`

- **Dónde:** `LeyEspanola/IRPF/PagosACuenta.lean:1475`
- **Decisión:** las condiciones de la letra h) del art. 68.4.3.º —domicilio y objeto social exclusivo en Ceuta o Melilla, o tres años de operación efectiva y material con rentas bonificadas— se reciben como un solo dato y no se comprueban dentro de este módulo, que formaliza el tipo de retención y no la deducción.
- **Caso:** un dividendo con derecho a la deducción del art. 68.4 procedente de una sociedad domiciliada en Ceuta se retiene al 7,6 %; el mismo dividendo, con idéntico derecho a la deducción por otras rentas, de una sociedad que no opera en Ceuta ni Melilla se retiene al 19 %, porque la letra h) no lo ampara.
- **Fuente:** art. 101.4, párrafo segundo, LIRPF (BOE-A-2006-20764): «Este porcentaje se reducirá en un 60 por ciento cuando se trate de rendimientos que tengan derecho a la deducción en la cuota prevista en el artículo 68.4 de esta Ley procedentes de las sociedades a que se refiere la letra h) del número 3.º del citado artículo»; art. 68.4.3.º.h) LIRPF para el supuesto de la letra.

#### Interpretación · [LIRPF 101.5] · `inductive SupuestoProfesional`

- **Dónde:** `LeyEspanola/IRPF/PagosACuenta.lean:1543`
- **Decisión:** la Ley no enumera los supuestos del 7 %; el Reglamento los fija en el art. 95.1 y son el inicio de actividad —párrafo segundo—, los de las letras a), b) y c) del párrafo cuarto, que no llevan umbral, y el de la letra d) —determinadas actividades artísticas y técnicas—, que solo lo obtiene con menos de 15.000 euros de volumen y más del 75 % de la suma de rendimientos. La comunicación al pagador que el Reglamento exige en el párrafo tercero y en la letra d) se recibe en el dato `comunicadaAlPagador`, con valor por defecto `true`: sin ella el tipo es el 15 %.
- **Caso:** un arquitecto que inicia la actividad en 2026 y no la ejerció en 2025 soporta el 7 % en 2026, 2027 y 2028; su cliente de 2029 ya le retiene el 15 %.
- **Fuente:** art. 95.1 RIRPF (BOE-A-2007-6820): «en el caso de contribuyentes que inicien el ejercicio de actividades profesionales, el tipo de retención será del 7 por ciento en el período impositivo de inicio de actividades y en los dos siguientes»; «Para la aplicación del tipo de retención previsto en el párrafo anterior, los contribuyentes deberán comunicar al pagador de los rendimientos la concurrencia de dicha circunstancia»; y, en la letra d), «siempre que, en cualquiera de los supuestos previstos en esta letra, el volumen de rendimientos íntegros del conjunto de tales actividades correspondiente al ejercicio inmediato anterior sea inferior a 15.000 euros y represente más del 75 por ciento de la suma de los rendimientos íntegros de actividades económicas y del trabajo obtenidos por el contribuyente en dicho ejercicio».


### Artículo 103

#### Simplificación · [LIRPF 103.1] [LIRPF 103.4] [LIRPF 26.6] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Gestion.lean:3`
- **Decisión:** Los plazos en meses se cuentan como meses completos transcurridos desde el término del plazo de declaración, sin calendario de días hábiles.
- **Caso:** la devolución del art. 103.1 ordenada al séptimo mes del término del plazo de declaración devenga interés de demora; ordenada al sexto mes, no.
- **Fuente:** art. 103.1 LIRPF («dentro de los seis meses siguientes al término del plazo establecido para la presentación de la declaración») y art. 103.4 LIRPF, que remite a los arts. 26.6 y 31 de la Ley 58/2003, General Tributaria.


### Artículo 108

#### Simplificación · [LIRPF 108] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/RegimenesTransitorios.lean:3`
- **Decisión:** La delimitación material de las clases de elemento patrimonial de la DT 9.ª —qué es un «valor de las entidades comprendidas en el artículo 108 de la Ley 24/1988, de 28 de julio, del Mercado de Valores» y qué una «acción admitida a negociación en alguno de los mercados secundarios oficiales de valores definidos en la Directiva 2004/39/CE»— se recibe como dato del contribuyente (`ClaseElemento`), porque remite a normas que no están en `fuentes/`.
- **Caso:** unas acciones de sociedad inmobiliaria no cotizada se clasifican como `resto` (14,28 por ciento) y no como `inmueble` (11,11 por ciento): con ocho años de permanencia a 31-12-1996 la reducción pasa del 66,66 al 85,68 por ciento, y con once años ambas clases llegan a la no sujeción (las restantes ya con nueve).
- **Fuente:** BOE-A-2006-20764, DT 9.ª, regla 1.ª, letra c), números 1.º, 2.º y 3.º, que remiten a la Ley 24/1988, de 28 de julio, del Mercado de Valores, y a la Directiva 2004/39/CE.


### Sin cita

#### Criterio · — · `Criterios.garantiaTambienFinanciaEuropa`

- **Dónde:** `LeyEspanola/IRPF/CapitalMobiliario.lean:196`
- **Bifurcación:** Disposición adicional 26.ª, letra e): la garantía del 85 % se exige «en el caso de un Seguro Individual de Ahorro a Largo Plazo o de una Cuenta Individual», y el seguro «Financia Europa» tiene en su lugar las reglas de composición del apartado 3. `false` = solo SIALP y CIALP (lectura literal, adoptada); `true` = también el SIALP Financia Europa. Caso: un SIALP Financia Europa con garantía del 80 %: con `false` cumple la letra e); con `true` no. Fuente: disposición adicional 26.ª, letras c) y e) y apartado 3, en el texto consolidado citado.
- **Lectura por defecto:** `false`
- **Caso:** un SIALP Financia Europa con garantía del 80 %: con `false` cumple la letra e); con `true` no.
- **Fuente:** disposición adicional 26.ª, letras c) y e) y apartado 3, en el texto consolidado citado.

#### Simplificación · — · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Deducciones.lean:3`
- **Decisión:** La DA 50.ª.4 enumera los elementos que no dan derecho a las deducciones del 20 % y del 40 % —partes afectas a una actividad económica, plazas de garaje, trasteros, jardines, parques, piscinas, instalaciones deportivas y otros análogos— y la DA 50.ª.3 asimila a viviendas las plazas de garaje y trasteros adquiridos con ella. Se agrupan en un único campo (`enGarajeTrasteroOJardin`) porque todos producen el mismo efecto: la pérdida íntegra de la deducción de los apartados 1 y 2.
- **Caso:** una obra de la DA 50.ª.1 en la piscina de la vivienda no da derecho al 20 %, igual que la realizada en una plaza de garaje.
- **Fuente:** LIRPF DA 50.ª.4 (BOE-A-2006-20764): «No darán derecho a practicar las deducciones previstas en los apartados 1 y 2 anteriores, cuando la obra se realice en las partes de las viviendas afectas a una actividad económica, plazas de garaje, trasteros, jardines, parques, piscinas e instalaciones deportivas y otros elementos análogos».

#### Criterio · — · `Criterios.redondeoDa48AlEstado`

- **Dónde:** `LeyEspanola/IRPF/Deducciones.lean:167`
- **Bifurcación:** DA 48.ª.1.4.º: «el resto minorará la cuota íntegra estatal y autonómica por partes iguales». `true` = el céntimo impar de la división por dos se imputa a la cuota estatal (lectura adoptada); `false` = a la autonómica. La disposición no fija el redondeo. Caso: resto de 5 céntimos: con `true` se minoran 3 céntimos la cuota estatal y 2 la autonómica; con `false`, al contrario. Fuente: LIRPF DA 48.ª.1.4.º (BOE-A-2006-20764): «se minorará la cuota íntegra estatal del Impuesto en la proporción que representen las cuotas del Impuesto sobre la Renta de no Residentes respecto de la cuantía total ... y el resto minorará la cuota íntegra estatal y autonómica por partes iguales».
- **Lectura por defecto:** `true`
- **Caso:** resto de 5 céntimos: con `true` se minoran 3 céntimos la cuota estatal y 2 la autonómica; con `false`, al contrario.
- **Fuente:** LIRPF DA 48.ª.1.4.º (BOE-A-2006-20764): «se minorará la cuota íntegra estatal del Impuesto en la proporción que representen las cuotas del Impuesto sobre la Renta de no Residentes respecto de la cuantía total ... y el resto minorará la cuota íntegra estatal y autonómica por partes iguales».

#### Simplificación · — · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Disposiciones.lean:3`
- **Decisión:** los importes van en céntimos de euro y los porcentajes en puntos básicos, con división entera truncada, como en todo `LeyEspanola/IRPF/`.
- **Caso:** el 30 por ciento de 150.000 euros (15.000.000 de céntimos) da 4.500.000 céntimos, los 45.000 euros que como máximo reduce la DA 60.ª; la multiplicación es exacta y no hay céntimos que redondear.
- **Fuente:** `LeyEspanola/IRPF/Tipos.lean` y BOE-A-2006-20764, DA 60.ª, apartado 1.

#### Simplificación · — · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/RegimenesTransitorios.lean:3`
- **Decisión:** Los días de permanencia que la regla 1.ª de la DT 9.ª prorratea se reciben como dos números —días hasta el 19 de enero de 2006, ambos inclusive, y días totales de permanencia— en lugar de calcularse de las fechas: el reparto es una proporción y el cómputo de días entre dos fechas depende del calendario (años bisiestos), no del precepto.
- **Caso:** 2.000 días anteriores al 20 de enero de 2006 sobre 5.000 días de permanencia dan el 40 por ciento de la ganancia; con 1.000 sobre 5.000, el 20 por ciento.
- **Fuente:** BOE-A-2006-20764, DT 9.ª, regla 1.ª, párrafo segundo: «el número de días transcurridos entre la fecha de adquisición y el 19 de enero de 2006, ambos inclusive, respecto del número total de días que hubiera permanecido en el patrimonio del contribuyente».

#### Simplificación · — · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/RegimenesTransitorios.lean:3`
- **Decisión:** El último día de la ventana de la DT 22.ª.1 —la entrada en vigor de la Ley 3/2012, de 6 de julio— se recibe como parámetro de la ventana (`ventanaDelApartado1`): el texto consolidado no lo escribe y remite a la entrada en vigor de esa ley.
- **Caso:** con la ventana cerrada el 8 de julio de 2012, un despido del 1 de marzo de 2012 está dentro y uno del 11 de febrero de 2012, víspera de la entrada en vigor del Real Decreto-ley 3/2012, queda fuera.
- **Fuente:** BOE-A-2006-20764, DT 22.ª, apartado 1: «desde la entrada en vigor del Real Decreto-ley 3/2012, de 10 de febrero ... y hasta el día de la entrada en vigor de la Ley, de medidas urgentes para la reforma del mercado laboral», sin fecha.

#### Simplificación · — · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/RegimenesTransitorios.lean:3`
- **Decisión:** El importe de la «mensualidad» de la DT 22.ª.2 se recibe como dato (`mensualidad`): el precepto limita el número de mensualidades, no la forma de calcular su importe.
- **Caso:** un salario diario de 60 € y una mensualidad de 1.800 € con 20 años de servicio dan 45 × 20 = 900 días (54.000 €), por debajo de las 42 mensualidades (75.600 €), de modo que el tope que opera es el de los días.
- **Fuente:** BOE-A-2006-20764, DT 22.ª, apartado 2: «cuarenta y cinco días de salario, por año de servicio, prorrateándose por meses los periodos de tiempo inferiores a un año hasta un máximo de cuarenta y dos mensualidades».

#### Criterio · — · `Criterios.sumaExactaDeCuatrocientosMilSeReduceEntera`

- **Dónde:** `LeyEspanola/IRPF/RegimenesTransitorios.lean:135`
- **Bifurcación:** DT 9.ª.1, regla 1.ª: la letra c) exige que la suma del valor de transmisión y de la cuantía de la letra b) sea «inferior a 400.000 euros» y la letra d) que sea «superior»; el caso de una suma exactamente igual a 400.000 euros no está previsto. `true` = se aplica la letra c) y la parte anterior a 2006 se reduce entera, porque no hay exceso sobre el límite (lectura adoptada); `false` = no se practica reducción alguna, porque ninguna de las dos letras lo autoriza. Caso: una ganancia anterior al 20 de enero de 2006 de 100.000 € de un inmueble con 15 años de permanencia a 31-12-1996, un valor de transmisión de 300.000 € y 100.000 € ya consumidos en transmisiones desde 2015 (suma exacta de 400.000 €): con `true` la parte queda no sujeta y no se integra nada; con `false` se integra la totalidad de los 100.000 €. Fuente: BOE-A-2006-20764, DT 9.ª, regla 1.ª, letras c) («cuando sea inferior a 400.000 euros la suma del valor de transmisión del elemento patrimonial y la cuantía a que se refiere la letra b) anterior») y d) («cuando sea superior a 400.000 euros la suma ... pero el resultado de lo dispuesto en la letra b) anterior sea inferior a 400.000 euros»).
- **Lectura por defecto:** `true`
- **Caso:** una ganancia anterior al 20 de enero de 2006 de 100.000 € de un inmueble con 15 años de permanencia a 31-12-1996, un valor de transmisión de 300.000 € y 100.000 € ya consumidos en transmisiones desde 2015 (suma exacta de 400.000 €): con `true` la parte queda no sujeta y no se integra nada; con `false` se integra la totalidad de los 100.000 €.
- **Fuente:** BOE-A-2006-20764, DT 9.ª, regla 1.ª, letras c) («cuando sea inferior a 400.000 euros la suma del valor de transmisión del elemento patrimonial y la cuantía a que se refiere la letra b) anterior») y d) («cuando sea superior a 400.000 euros la suma ... pero el resultado de lo dispuesto en la letra b) anterior sea inferior a 400.000 euros»).

#### Interpretación · — · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ValoracionYLoterias.lean:3`
- **Decisión:** La DA 33.3 obliga a calcular la base imponible del premio en especie como «aquella cuantía que, una vez minorada en el importe del ingreso a cuenta, arroje la parte del valor de mercado del premio que exceda de la cuantía exenta»: la base es el exceso incrementado en el ingreso a cuenta, que a su vez se calcula sobre la base (DA 33.6), es decir, exceso × 5/4, y no el exceso a secas.
- **Caso:** premio en especie con valor de mercado de 100.000 € y cuantía exenta de 40.000 €: el exceso es 60.000 € y la base imponible 75.000 €, porque 75.000 − 15.000 (ingreso a cuenta del 20 %) = 60.000; con la otra lectura la base sería 60.000 € y el ingreso a cuenta dejaría 48.000 €.
- **Fuente:** LIRPF DA 33.3, párrafo primero, y DA 33.6, párrafo segundo (la base de la retención «vendrá determinada por el importe de la base imponible del gravamen especial»).

#### Interpretación · — · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ValoracionYLoterias.lean:3`
- **Decisión:** La DA 33.2 prorratea «la cuantía exenta» y la DA 33.3 «la base imponible» entre los cotitulares en función de la cuota, pero el precepto no dice si del importe del premio se computa también la parte proporcional. Se computa, porque el cotitular solo percibe su cuota, de modo que la base del cotitular es su parte del premio menos su parte de la cuantía exenta.
- **Caso:** premio de 100.000 € de un décimo compartido al 50 %: el cotitular tiene 50.000 € de premio y 20.000 € de cuantía exenta, y tributa por 30.000 €; sin prorratear el importe tributaría por 80.000 €.
- **Fuente:** LIRPF DA 33.2, párrafo tercero, y DA 33.3, párrafo segundo.

#### Criterio · — · `Criterios.exentoIgualObligaAutoliquidar`

- **Dónde:** `LeyEspanola/IRPF/ValoracionYLoterias.lean:136`
- **Bifurcación:** DA 33.ª.2 frente a DA 33.ª.7: ¿obliga a presentar autoliquidación un premio de cuantía exactamente igual al importe exento (40.000 €) sin retención? El apartado 2 exime los de importe «igual o inferior», mientras que el apartado 7 libera de autoliquidar los de cuantía «inferior». `true` = sí obliga a autoliquidar por cuota cero (lectura literal del apartado 7, adoptada); `false` = no obliga, asimilando la exención íntegra del apartado 2 a la liberación del 7. Caso: premio de 40.000 € sin retención: con `true` existe obligación de autoliquidar; con `false`, no. Fuente: LIRPF DA 33.ª.2 y DA 33.ª.7 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764).
- **Lectura por defecto:** `true`
- **Caso:** premio de 40.000 € sin retención: con `true` existe obligación de autoliquidar; con `false`, no.
- **Fuente:** LIRPF DA 33.ª.2 y DA 33.ª.7 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764).


### Disposición 95ter

#### Simplificación · [LIRPF 95ter.4] · `def exclusionDeGravamen95ter`

- **Dónde:** `LeyEspanola/IRPF/RegimenesInternacionales.lean:2073`
- **Decisión:** el límite de 10.000 euros se aplica a la ganancia de cada disposición; el texto lo fija «por contribuyente en aplicación de este régimen», es decir, acumulado, y este módulo no lleva el acumulado de ejercicios anteriores.
- **Caso:** dos disposiciones en años distintos, cada una con 8.000 euros de ganancia de aportaciones de más de cinco años: el módulo excluye los 8.000 euros de cada una (16.000 en total) y el límite acumulado solo habría excluido 10.000.
- **Fuente:** BOE-A-2006-20764, art. 95 ter.4, letra a) («cuantía máxima total de 10.000 euros por contribuyente en aplicación de este régimen»).


### Disposición DA26

#### Simplificación · [LIRPF DA26.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CapitalMobiliario.lean:3`
- **Decisión:** El límite de aportaciones del plan de ahorro a largo plazo se comprueba sobre un solo ejercicio ([LIRPF DA26.1.c]): el texto lo exige «en ninguno de los ejercicios de vigencia del plan», pero el modelo recibe la prima de un año y no reconstruye la serie histórica de aportaciones.
- **Caso:** un plan que aportó 7.000 euros el primer año y 4.000 el segundo incumplió el límite de 5.000 euros y el modelo lo declara exento si solo recibe la prima del segundo año.
- **Fuente:** disposición adicional 26.ª, letra c), párrafos primero y segundo, en el texto consolidado citado, que imponen el límite «en ninguno de los ejercicios de vigencia del plan».

#### Interpretación · [LIRPF DA26.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CapitalMobiliario.lean:3`
- **Decisión:** La garantía del 85 % del capital ([LIRPF DA26.1.e]) aparece referida solo al seguro individual de ahorro a largo plazo y a la cuenta individual; el seguro «Financia Europa» tiene en su lugar las reglas de composición de activos del apartado 3. La lectura literal se adopta en `Criterios.garantiaTambienFinanciaEuropa := false`.
- **Caso:** un seguro «Financia Europa» con garantía del 80 % cumple el apartado 1 con la lectura literal y no cumpliría con la otra.
- **Fuente:** disposición adicional 26.ª, letras c) y e) y apartado 3, en el texto consolidado citado.

#### Simplificación · [LIRPF DA26.6] [LIRPF DA26.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CapitalMobiliario.lean:3`
- **Decisión:** La movilización íntegra ([LIRPF DA26.6], [LIRPF DA26.1.b]) se modela con dos solos datos: que el importe sea íntegro y que el plan de destino sea del mismo tipo (`Movilizacion`). No se comprueba que el nuevo seguro se contrate «con la misma entidad», ni la asimetría de los dos párrafos del apartado 1.b), que permite al seguro individual movilizarse a otro seguro individual o a uno «Financia Europa» y al «Financia Europa» solo a otro «Financia Europa».
- **Caso:** un seguro individual movilizado a un «Financia Europa»: el texto no lo considera disposición solo si el nuevo seguro se contrata con la misma entidad, y el modelo no puede comprobarlo, porque `alMismoTipoDePlan` únicamente dice si el destino es del mismo tipo que el de origen y no mira cuál es ese tipo de origen.
- **Fuente:** disposición adicional 26.ª, apartado 1.b), párrafos segundo y tercero, y apartado 6, en el texto consolidado citado.


### Disposición DA3

#### Interpretación · [LIRPF DA3] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CapitalMobiliario.lean:3`
- **Decisión:** La disposición de los derechos económicos del plan individual de ahorro sistemático antes de constituirse la renta vitalicia ([LIRPF DA3.d]) se rige por dos reglas que el texto enuncia seguidas: se tributa «en proporción a la disposición realizada», que es lo que cuantifica `rendimientoProporcional`, y «la cantidad recuperada corresponde a las primas satisfechas en primer lugar, incluida su correspondiente rentabilidad», que es lo que separan `parteAtribuidaAPrimas` y `parteQueExcedeDeLasPrimas`. La regla de atribución es la que fija el techo: lo recuperado dentro de las primas no es rendimiento, de modo que el rendimiento integrable es el menor entre la proporción y el exceso sobre las primas, y el modelo deja las dos magnitudes separadas —no las combina en una sola definición— para que cada una sea comprobable por su lado.
- **Caso:** con 40.000 euros de primas, 50.000 acumulados y 10.000 de rendimiento, la disposición de 30.000 euros da una proporción de 6.000 euros de rendimiento y un exceso sobre las primas de cero: por la regla de atribución no hay rendimiento que integrar, porque lo recuperado no llega a las primas.
- **Fuente:** disposición adicional 3.ª, letra d), en el texto consolidado citado.


### Disposición DA32

#### Simplificación · [LIRPF DA32] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/CuotaYEscalas.lean:3`
- **Decisión:** La escala autonómica general es un parámetro (`EscalasAutonomicas.general`), porque el art. 74.1.1.º remite a las escalas «que, conforme a lo previsto en la Ley 22/2009, … hayan sido aprobadas por la Comunidad Autónoma»; el único módulo de escala autonómica que fija la propia ley es el de Ceuta y Melilla ([LIRPF DA32]).
- **Caso:** con una escala autonómica de tipo marginal máximo del 20 % una base liquidable general de 30.000 € tributa menos que con otra del 25 %; el texto no fija la escala y el modelo la recibe como dato.
- **Fuente:** LIRPF art. 74.1.1.º y DA 32.ª (BOE-A-2006-20764); Ley 22/2009, de 18 de diciembre, a la que el propio precepto remite.


### Disposición DA33

#### Fricción · [LIRPF DA33.2] [LIRPF DA33.7] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/ValoracionYLoterias.lean:3`
- **Decisión:** * [LIRPF DA33.2] [LIRPF DA33.7] La DA 33.2 exime los premios de importe «igual o inferior» a la cuantía exenta, mientras que la DA 33.7 libera de autoliquidar solo los premios de cuantía «inferior al importe exento»: un premio de exactamente 40.000 € está exento y, leído al pie de la letra, obliga a presentar autoliquidación por cuota cero si no se practicó retención.
- **Caso:** décimo de 20 € premiado con 40.000 € sin retención: la base imponible es 0 y `DebeAutoliquidar` es verdadero.
- **Fuente:** LIRPF DA 33.2, párrafo primero («igual o inferior»), y DA 33.7, párrafo segundo («inferior al importe exento»).

#### Interpretación · [LIRPF DA33.2] · `def cuantiaExenta`

- **Dónde:** `LeyEspanola/IRPF/ValoracionYLoterias.lean:612`
- **Decisión:** la proporción se aplica sobre la cuantía del décimo respecto de 0,50 euros, que es el único término de comparación que el precepto da, y no sobre el importe del premio.
- **Caso:** décimo de 0,25 euros y premio de 100.000 euros: la cuantía exenta es 20.000 euros; con un décimo de 0,50 euros, 40.000 euros.
- **Fuente:** LIRPF DA 33.2, párrafo segundo (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764).

#### Interpretación · [LIRPF DA33.2] · `def cuantiaExentaDelContribuyente`

- **Dónde:** `LeyEspanola/IRPF/ValoracionYLoterias.lean:691`
- **Decisión:** esta función prorratea la cuantía exenta después de la reducción proporcional del párrafo segundo (orden de los párrafos); el importe del premio atribuible a cada cotitular se prorratea por separado en `importeDelContribuyente`.
- **Caso:** premio de 100.000 euros en un décimo de titularidad compartida al 50 %: el cotitular tiene 20.000 euros de cuantía exenta; sin compartir, tendría 40.000.
- **Fuente:** LIRPF DA 33.2, párrafo tercero.

#### Interpretación · [LIRPF DA33.3] · `def baseImponibleEspecie`

- **Dónde:** `LeyEspanola/IRPF/ValoracionYLoterias.lean:751`
- **Decisión:** el precepto ordena incrementar la base en el ingreso a cuenta que ella misma genera (DA 33.6), de modo que la base no es el exceso sino el exceso dividido por 0,8.
- **Caso:** premio en especie de 100.000 euros con cuantía exenta de 40.000: la base es 75.000 euros, porque 75.000 − 15.000 de ingreso a cuenta = 60.000 de exceso.
- **Fuente:** LIRPF DA 33.3, párrafo primero, y DA 33.6, párrafo segundo.

#### Fricción · [LIRPF DA33.7] · `def DebeAutoliquidar`

- **Dónde:** `LeyEspanola/IRPF/ValoracionYLoterias.lean:941`
- **Decisión:** el apartado libera de autoliquidar los premios de cuantía «inferior» al importe exento, mientras que el apartado 2 exime los de importe «igual o inferior»; el criterio `Criterios.exentoIgualObligaAutoliquidar` parametriza ambos extremos (`true` = literal, obliga por cuota cero; `false` = no obliga).
- **Caso:** premio de 40.000 euros sin retención: con `c.exentoIgualObligaAutoliquidar = true` la obligación existe; con `false`, no.
- **Fuente:** LIRPF DA 33.7, párrafo segundo (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764).


### Disposición DA50

#### Interpretación · [LIRPF DA50.3] · `def baseDa50EdificioAplicable`

- **Dónde:** `LeyEspanola/IRPF/Deducciones.lean:2099`
- **Decisión:** el límite de 5.000 € es anual y el de 15.000 € es el tope acumulado de la deducción por la obra, de modo que el margen de cada ejercicio es lo que reste hasta 15.000 €; el texto no reparte ese tope entre ejercicios.
- **Caso:** 4.000 € de base del ejercicio y 3.000 € de arrastre solo permiten deducir 5.000 € ese año; si en los ejercicios anteriores ya se dedujeron 14.000 €, ese año solo caben 1.000 €.
- **Fuente:** LIRPF DA 50.ª.3 (BOE-A-2006-20764): «Las cantidades satisfechas no deducidas por exceder de la base máxima anual de deducción podrán deducirse, con el mismo límite, en los cuatro ejercicios siguientes, sin que en ningún caso la base acumulada de la deducción pueda exceder de 15.000 euros».


### Disposición DA58

#### Simplificación · [LIRPF DA58.1] · `def deduccionVehiculo`

- **Dónde:** `LeyEspanola/IRPF/Deducciones.lean:2303`
- **Decisión:** la función calcula la deducción de una adquisición; el límite de «una única compra» del precepto —con la opción, para esa misma compra, entre las letras a) y b)— se comprueba fuera.
- **Caso:** dos vehículos adquiridos en el mismo período: la función devuelve la deducción de cada uno y el límite de una sola compra debe aplicarse al conjunto.
- **Fuente:** LIRPF DA 58.ª.1, último inciso del primer párrafo (BOE-A-2006-20764).


### Disposición DA65

#### Interpretación · [LIRPF DA65.1] · `(módulo)`

- **Dónde:** `LeyEspanola/IRPF/Exenciones.lean:3`
- **Decisión:** [LIRPF DA65.1.b] El porcentaje se «expres[a] con dos decimales»; la lectura adoptada trunca a dos decimales (coherente con la convención de cálculo del módulo) y la alternativa redondea al más próximo.
- **Caso:** un valor de transmisión de 200.001 euros da 99,99 % truncando y 100,00 % redondeando; sobre una ganancia de 50.000 euros la diferencia es de 5 euros.
- **Fuente:** disposición adicional sexagésima quinta, apartado 1, letra b), de la LIRPF («en el porcentaje, expresado con dos decimales, resultante del cociente»).

#### Criterio · [LIRPF DA65.1] · `Criterios.porcentajeDA65Redondeado`

- **Dónde:** `LeyEspanola/IRPF/Exenciones.lean:255`
- **Bifurcación:** El porcentaje de exención se trunca a dos decimales (lectura adoptada, `false`) o se redondea al más próximo (`true`). Caso: valor de transmisión de 200.001 euros: 99,99 % con truncamiento y 100,00 % con redondeo. Fuente: disposición adicional sexagésima quinta, apartado 1, letra b), de la LIRPF («expresado con dos decimales»).
- **Lectura por defecto:** `false`
- **Caso:** valor de transmisión de 200.001 euros: 99,99 % con truncamiento y 100,00 % con redondeo.
- **Fuente:** disposición adicional sexagésima quinta, apartado 1, letra b), de la LIRPF («expresado con dos decimales»).


### Disposición DT12

#### Interpretación · [LIRPF DT12.1] · `def porcentajeDelRegimenAnterior`

- **Dónde:** `LeyEspanola/IRPF/RegimenesTransitorios.lean:1366`
- **Decisión:** la DT 12.ª no reproduce la cuantía ni los requisitos de la reducción del art. 17: remite a ellos. El porcentaje se recibe como parámetro (`porcentaje`) en `reduccionDelArt17` y este valor es el del régimen anterior; la exigencia de percibir la prestación en forma de capital se apoya en el mismo pasaje, que la refiere a «las retiradas del sistema del capital acumulado en forma de pago único».
- **Caso:** 100.000 € percibidos en forma de capital de una prestación con aportaciones de 2005 se reducen en 40.000 €; los mismos 100.000 € percibidos como renta vitalicia no admiten reducción alguna.
- **Fuente:** art. 17.2.b) del texto refundido aprobado por el Real Decreto Legislativo 3/2004 (BOE-A-2004-4347): «El 40 por ciento de reducción en el caso de las prestaciones establecidas en el artículo 16.2.a) de esta ley, excluidas las previstas en el apartado 5.o, que se perciban en forma de capital»; BOE-A-2006-20764, exposición de motivos IV: «se elimina la reducción del 40 por ciento anteriormente vigente para las retiradas del sistema del capital acumulado en forma de pago único», y DT 12.ª, apartados 1 y 2 («podrán aplicar el régimen financiero y, en su caso, aplicar la reducción»).


### Disposición DT18

#### Interpretación · [LIRPF DT18.1] · `?`

- **Dónde:** `LeyEspanola/IRPF/Deducciones.lean:2801`
- **Decisión:** el art. 68.1.2.ª en la redacción a 31-12-2012 es la regla de las cuentas vivienda.
- **Caso:** quien abrió una cuenta vivienda en 2010, depositó cantidades hasta 2012 y no practicó la deducción antes de 2013 accede al régimen transitorio; sin esa excepción quedaría fuera.
- **Fuente:** LIRPF DT 18.ª.1, último párrafo, y DT 18.ª.4 (BOE-A-2006-20764), que regula la regularización de las cantidades depositadas en cuentas vivienda y presupone esa correspondencia.


### Disposición DT22

#### Interpretación · [LIRPF DT22.1] · `def entradaEnVigorDelRDL3de2012`

- **Dónde:** `LeyEspanola/IRPF/RegimenesTransitorios.lean:1527`
- **Decisión:** la disposición no escribe la fecha de entrada en vigor del Real Decreto-ley, sino que remite a ella; se toma el 12 de febrero de 2012, que es el que el propio texto consolidado declara como fecha de efectos de la norma que introdujo este apartado, y el día de la publicación del Real Decreto-ley (11 de febrero de 2012) más uno, conforme a su propia disposición final.
- **Caso:** un despido comunicado el 11 de febrero de 2012 queda fuera del apartado 1 y otro el 12 de febrero de 2012 queda dentro.
- **Fuente:** BOE-A-2006-20764, DT 22.ª, apartado 1 («desde la entrada en vigor del Real Decreto-ley 3/2012, de 10 de febrero»), y nota de la disposición final 11.2 de la Ley 3/2012, de 6 de julio, que lo añade «con efectos desde el 12 de febrero de 2012» (BOE-A-2012-9110); Real Decreto-ley 3/2012, de 10 de febrero (BOE-A-2012-2466), disposición final quinta.


### Disposición DT38

#### Interpretación · [LIRPF DT38.2] [LIRPF 23.2] · `def candidatasDel2025`

- **Dónde:** `LeyEspanola/IRPF/CapitalInmobiliario.lean:1003`
- **Decisión:** las letras se encadenan con «cuando no cumpliéndose los requisitos anteriores» y no con la regla de la mayor cuantía, que el texto consolidado añade después; por eso manda el orden de la lista. La letra d) es una cláusula residual —«en cualquier otro caso»—, de modo que el 50 por ciento no alcanza a la parte del rendimiento que no corresponde a los arrendatarios de 18 a 35 años cuando procede el 70 por ciento proporcional de la letra b).1.º: esa parte se queda sin reducción.
- **Caso:** dos arrendatarios de una vivienda alquilada por primera vez en zona tensionada, uno de 30 años y otro de 45, con 10.000 € de rendimiento neto y una proporción del 50 por ciento para el de 30 años: la reducción es el 70 por ciento de 5.000 € (3.500 €) y no esa cifra más el 50 por ciento de los otros 5.000 € (6.000 €).
- **Fuente:** BOE-A-2023-12203, disposición final 2.1, art. 23.2, letra b).1.º («esta reducción se aplicará sobre la parte del rendimiento neto que proporcionalmente corresponda a los arrendatarios que cumplan los requisitos previstos en esta letra») y letra d) («En un 50 por ciento, en cualquier otro caso»); y AEAT, Manual práctico de Renta 2025, capítulo 4, «Cuadro-resumen: reducciones por arrendamiento de viviendas del artículo 23.2 de la Ley del IRPF aplicables en 2025», que da el 70 por ciento «cuando no cumpliéndose requisitos anteriores» concurra alguno de sus supuestos y el 60 por ciento «cuando no cumpliéndose requisitos anteriores» haya rehabilitación https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c04-rendimientos-capital-inmobiliario/reducciones-rendimiento-neto/arrendamiento-inmuebles-destinados-vivienda/cuadro-reducciones-arrendamiento.html

