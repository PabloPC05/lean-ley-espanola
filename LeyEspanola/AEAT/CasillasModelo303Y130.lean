import LeyEspanola.IRPF.Tipos
import LeyEspanola.Autonomos.Modelo130Trimestral
import LeyEspanola.Autonomos.LibroFacturasYModelo303

/-!
# AEAT: las casillas del modelo 303 y del modelo 130 y sus cuadres

`LeyEspanola/Autonomos/` calcula el IVA trimestral del autónomo a partir del libro de facturas y el pago
fraccionado del IRPF a partir de los arts. 109 a 111 del Reglamento del Impuesto, pero llama a las
magnitudes por lo que son —«devengado», «deducible», «resultado»— sin decir en qué casilla del impreso
va cada una. Una formalización que se queda ahí no permite contrastar el cálculo con la autoliquidación
que el contribuyente firma, ni comprobar que los totales del impreso cuadran con sus sumandos. Este
módulo pone número a la liquidación: declara las estructuras `Modelo303` y `Modelo130` con una casilla
por campo, con el número oficial en el nombre, y las reglas aritméticas que el impreso imprime, como
predicados decidibles (`Cuadre303`, `Cuadre130`) comprobados por el kernel con `decide`.

Los números de casilla y las fórmulas no se toman de memoria: se contrastan con la orden de aprobación
de cada modelo, en la redacción vigente, y con lo que la AEAT publica en su Sede Electrónica.

## Fuentes

Modelo 303:

* Orden EHA/3786/2008, de 29 de diciembre, por la que se aprueban el modelo 303 (Impuesto sobre el Valor
  Añadido, autoliquidación) y el modelo 308, en la redacción vigente tras la Orden HAC/819/2024, de 30
  de julio (BOE-A-2024-16129), que adapta el impreso a la estructura de tipos y a la autoliquidación
  rectificativa del art. 74 bis del Reglamento del IVA.
* AEAT, «Instrucciones del modelo 303» del ejercicio 2025
  (`https://sede.agenciatributaria.gob.es/static_files/Sede/Procedimiento_ayuda/G414/Inst_mod_303_2025.pdf`):
  «En las casillas 01, 02 y 03 se harán constar las bases imponibles gravadas al tipo del 4 % [...] En
  las casillas 04, 05 y 06 [...] al tipo del 10 % [...] En las casillas 07, 08 y 09 [...] al tipo del
  21 %»; casillas 10 y 11 adquisiciones intracomunitarias; 12 y 13 inversión del sujeto pasivo
  (art. 84.Uno.2.º y 4.º LIVA); 14 y 15 modificación de bases y cuotas; 28 a 39 cuotas soportadas
  deducibles; 40 y 41 rectificación de deducciones; 42 compensaciones del régimen especial agrario; 43
  regularización de bienes de inversión; 44 regularización por el porcentaje definitivo de prorrata.
* AEAT, «Instrucciones 01-1T de 2026»
  (`https://sede.agenciatributaria.gob.es/Sede/todas-gestiones/impuestos-tasas/iva/modelo-303-iva-autoliquidacion_/instrucciones-2026.html`),
  con las mismas casillas y las fórmulas 64 = 46 + 58 + 76, 69 = 66 + 77 − 78 + 68 + 108,
  71 = 69 − 70 + 109 y 87 = 110 − 78.
* El formulario que imprime la AEAT en el manual práctico del IVA de 2025 (capítulos 7 y 9,
  `.../IVA/IVA_2025/Imagenes/Cap_7_303_4T.pdf` y `Cap_9_303_es_es.pdf`):
  27 = 152 + 167 + 03 + 155 + 06 + 09 + 11 + 13 + 15 + 158 + 170 + 18 + 21 + 24 + 26,
  45 = 29 + 31 + 33 + 35 + 37 + 39 + 41 + 42 + 43 + 44, 46 = 27 − 45, 64 = 46 + 58 + 76,
  69 = 66 + 77 − 78 + 68 + 108, 71 = 69 − 70 + 109 y 87 = 110 − 78, con los pares 28/29, 30/31,
  32/33, 34/35, 36/37 y 38/39 de base y cuota.

Modelo 130:

* Orden EHA/672/2007, de 19 de marzo, por la que se aprueban los modelos 130 y 131
  (https://www.boe.es/buscar/doc.php?id=BOE-A-2007-6261), en la redacción vigente.
* AEAT, «Instrucciones» del modelo 130
  (`https://sede.agenciatributaria.gob.es/Sede/impuestos-tasas/impuesto-sobre-renta-personas-fisicas/modelo-130-irpf______esionales-estimacion-directa-fraccionado_/instrucciones.html`,
  consultadas el 9 de diciembre de 2026), que fijan 03 = 01 − 02, 04 = el porcentaje sobre la casilla
  03 positiva, 05 = pagos de los trimestres anteriores, 07 = 04 − 05 − 06, 12 = 07 + 11 sin bajar de
  cero, 14 = 12 − 13, 17 = 14 − 15 − 16 y 19 = 17 − 18, el cuadro de la casilla 13 (100, 75, 50 y 25
  euros según los rendimientos netos del ejercicio anterior) y el 2 por ciento de la casilla 16 con el
  tope de 660,14 euros por trimestre.

## Qué se formaliza

Por el modelo 303, la cadena completa de la liquidación del régimen general:

* el **IVA devengado** ([303.01] a [303.15]): bases y cuotas al 4, 10 y 21 por ciento con el tipo
  impreso en 02, 05 y 08, las adquisiciones intracomunitarias (10 y 11), la inversión del sujeto pasivo
  (12 y 13) y la modificación de bases y cuotas (14 y 15);
* el **total cuota devengada** ([303.27]) y el **IVA deducible** de las seis clases de cuotas
  soportadas (28 a 39), la rectificación de deducciones (40 y 41), las compensaciones del régimen
  especial agrario (42), la regularización de bienes de inversión (43) y la de la prorrata (44), con el
  **total a deducir** ([303.45]) y el **resultado del régimen general** ([303.46]);
* la **suma de resultados** con el régimen simplificado y la regularización del art. 80.Cinco.5.ª
  ([303.64]), lo **atribuible a la Administración del Estado** ([303.66]) con el porcentaje de la
  casilla 65, el **resultado** ([303.69]) y el **resultado de la liquidación** ([303.71]) de la
  autoliquidación rectificativa ([303.70] y [303.109]);
* las **cuotas a compensar**: las pendientes de períodos anteriores ([303.110]), las aplicadas en el
  período ([303.78]) y las que quedan para los siguientes ([303.87]), con la regla del art. 99.Cinco
  LIVA de los cuatro años a través de `saldosCompensables`.

Por el modelo 130, la cadena del pago fraccionado ([130.01] a [130.19]): ingresos y gastos acumulados
(01 y 02), rendimiento neto (03), cuota del porcentaje (04), pagos de los trimestres anteriores (05),
retenciones (06) y diferencia (07); la casilla 11 del apartado de actividades agrarias como dato; el
total de la liquidación (12), la minoración del art. 110.3.c) (13), el resultado (14), los negativos de
trimestres anteriores (15), la deducción del 2 por ciento por vivienda habitual (16), el resultado
previo (17), lo ingresado en autoliquidaciones anteriores (18) y el total a ingresar (19).

## No formalizado

* El régimen simplificado del modelo 303 ([303.47] a [303.57]) no formalizado salvo su resultado en la
  casilla 58, que entra como dato en la suma de resultados; tampoco el régimen especial de la
  agricultura, ganadería y pesca ni el recargo de equivalencia ([303.16] a [303.26], [303.156] a
  [303.158] y [303.168] a [303.170]): tienen módulos, índices correctores y tipos propios, y este
  módulo formaliza el régimen general del autónomo, como
  `LeyEspanola/Autonomos/LibroFacturasYModelo303.lean`.
* Los bloques de los tipos del 0, el 2 y el 5 por ciento ([303.150] a [303.152], [303.153] a [303.155]
  y [303.165] a [303.167]) no formalizados: el motor del libro de facturas agrega el 21, el 10, el 4 y
  el cero por ciento, y los tipos temporales del 5 y del 2 por ciento son casillas propias del impreso
  que no cambian ninguna de las reglas que este módulo comprueba.
* El régimen especial del criterio de caja ([LIVA 163 bis] y siguientes, casillas 62, 63, 74 y 75), las
  casillas de volumen de operaciones ([303.122] a [303.124] entre ellas) y las de las devoluciones
  ([303.72] y [303.73]) no formalizadas: son información adicional o trámites de pago, no sumandos de
  la liquidación.
* El apartado II del modelo 130 (actividades agrícolas, ganaderas, forestales y pesqueras, casillas 08
  a 11) no formalizado salvo la casilla 11 como dato: el 2 por ciento sobre el volumen de ingresos y
  las retenciones de esas actividades los formaliza `LeyEspanola/Autonomos/Modelo130Trimestral.lean`
  ([RIRPF 110.1.c)] y [RIRPF 110.3.b)]), y este módulo cierra el total de la liquidación (12 a 19).
* La opción por el tipo medio de gravamen ([RIRPF 110.5]) y el ingreso semestral ([RIRPF 111.2]) no
  formalizados: el primero cambia el porcentaje, que aquí es un campo (`porcentaje`), y el segundo
  cambia el número de plazos, que no es una casilla.

## Interpretaciones

Interpretación: la casilla 67 del modelo 303 no se formaliza porque el impreso vigente no la usa. La
compensación de cuotas de períodos anteriores se reparte entre tres casillas: la 110, con el saldo
pendiente al inicio del período; la 78, con lo aplicado en el período; y la 87, con lo que queda
pendiente para los siguientes, que el impreso obliga a igualar a 110 − 78. Una casilla 67 con el saldo
pendiente duplicaría la 110 y no permitiría comprobar la resta.
Caso: un trimestre con 800 euros pendientes de períodos anteriores que aplica 500 declara 800 en la
casilla 110, 500 en la 78 y 300 en la 87; con una casilla 67 de saldo pendiente el modelo tendría dos
casillas con el mismo importe y la comprobación 87 = 110 − 78 no cerraría.
Fuente: AEAT, Instrucciones 01-1T de 2026, casillas 110, 78 y 87, que describen esas tres magnitudes y
no mencionan la casilla 67; y el formulario del manual práctico del IVA de 2025, que imprime
«Cuotas a compensar de periodos previos pendientes para periodos posteriores (110 - 78)» en la 87.

Interpretación: las bases de las casillas 10, 12 y 14 se modelan como datos y no se atan a un tipo. El
impreso pide la base y la cuota de las adquisiciones intracomunitarias, de la inversión del sujeto
pasivo y de la modificación de bases y cuotas, pero no imprime el tipo que las relaciona, porque la
cuota se autoliquida al tipo de la operación y la modificación puede afectar a operaciones de varios
tipos.
Caso: una adquisición intracomunitaria de 500 euros al 21 por ciento declara 500 en la casilla 10 y 105
en la 11; la misma compra al 4 por ciento declara 500 y 20, y el módulo acepta las dos porque no
impone la relación entre la base y la cuota.
Fuente: AEAT, Instrucciones del modelo 303 de 2025, casillas 10 y 11, 12 y 13 y 14 y 15, que no fijan
tipo alguno para esas bases.

## Simplificaciones

Simplificación: todos los importes van en céntimos de euro y los porcentajes en puntos básicos, con
división entera truncada, como el resto de `LeyEspanola/IRPF/`.
Caso: el 21 por ciento de 3.000 euros da 630 euros exactos, y el 10 por ciento de 2.005 euros da 200,50
euros, sin diferencia con el redondeo al céntimo.
Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11, y
`LeyEspanola/IRPF/Tipos.lean`, donde se fija la misma convención.

Simplificación: la casilla 27 se comprueba con los sumandos del régimen general que este módulo
formaliza —03 + 06 + 09 + 11 + 13 + 15— y no con los quince del impreso. Los otros nueve (152, 155 y
167 de los tipos del 0, el 5 y el 2 por ciento; 158, 170, 18, 21 y 24 del recargo de equivalencia; y 26
de su modificación) solo pueden ser distintos de cero si se han rellenado bloques que este módulo
declara no formalizados, y un modelo con esos bloques a cero da el mismo total por las dos fórmulas.
Caso: el trimestre de los ejemplos, con 40, 200 y 630 euros de cuota por tipo y 105 y 84 de
autoliquidación, suma 1.059 euros por la fórmula del módulo y por la del impreso, porque sus casillas
152, 155, 167, 158, 170, 18, 21, 24 y 26 valen cero.
Fuente: el formulario del manual práctico del IVA de 2025, que imprime la fórmula de quince sumandos en
la casilla 27, y las Instrucciones del modelo 303 de 2025 para el contenido de cada bloque.

Simplificación: `Modelo303.cerrar` y `Modelo130.cerrar` rellenan las casillas derivadas con las
fórmulas del impreso y limitan las que el impreso acota: la 78 a lo pendiente de la 110, la 15 a la
parte positiva de la 14 y la 16 a la diferencia positiva entre la 14 y la 15. El primero fija además
los tipos impresos del 4, el 10 y el 21 por ciento en las casillas 02, 05 y 08. Las estructuras admiten
cualquier valor, y es el cuadre el que detecta el que no procede.
Caso: un modelo con 500 euros de cuota a compensar y 100 pendientes de períodos anteriores no puede
aplicar los 500; `cerrar` consigna 100 en la casilla 78 y deja la 87 a cero, y si se escriben los 500 a
mano el cuadre falla.
Fuente: AEAT, Instrucciones del modelo 303 de 2026, casilla 78 y 87; Instrucciones del modelo 130,
casillas 15 y 16, que limitan esas casillas a la diferencia positiva de las anteriores.

## Dudas

Duda: el impreso calcula la cuota de los bloques del 4, el 10 y el 21 por ciento multiplicando la base
por el tipo, y este módulo lo comprueba, pero el impreso permite que una modificación de bases y cuotas
([303.14] y [303.15]) altere la cuota sin pasar por el tipo. Nada impide que un contribuyente consigne
en la casilla 03 una cuota que no sea el 4 por ciento de la 01 porque la diferencia esté en la 15.
Caso: una operación de 1.000 euros al 4 por ciento rectificada a la baja en 100 euros de base consigna
900 en la casilla 01, 36 en la 03 y −4 en la 15; el cuadre del módulo exige que la 03 sea el 4 por
ciento de la 01 y acepta la rectificación por la 15, que es lo que hace el impreso.
Fuente: AEAT, Instrucciones del modelo 303 de 2025, casillas 01 a 09 y 14 y 15.

Duda: la deducción del 2 por ciento de la casilla 16 se calcula en este módulo sobre la parte positiva
de la casilla 03, que es lo que dice la instrucción para quien solo cumplimenta el apartado I. El
Reglamento habla del «rendimiento neto correspondiente al período» y no distingue apartados; la
instrucción resuelve el caso mixto remitiendo al 2 por ciento de la casilla 08, que este módulo no
formaliza.
Caso: un autónomo con 6.000 euros de rendimiento neto y 10.000 de volumen de ingresos agrarios deduce
120 euros por la casilla 03 con la lectura de la instrucción; si se tomara el rendimiento conjunto, la
base sería otra y la deducción también.
Fuente: AEAT, Instrucciones del modelo 130, casilla 16, y art. 110.3.d).1.º RIRPF (BOE-A-2007-6820).

## Reutilización del pago fraccionado

Las dos piezas del art. 110 que necesitan las casillas del modelo 130 no se reescriben aquí: se toman de
`LeyEspanola/Autonomos/Modelo130Trimestral.lean`. La minoración de la casilla 13 es
`minoracionPorRendimientosNetos` ([RIRPF 110.3.c)]) y la deducción de la casilla 16 es
`deduccionPorViviendaHabitual` ([RIRPF 110.3.d)]), con su tope de `topeTrimestralDeLaVivienda` y sus
requisitos en `DatosDeLaViviendaHabitual`. Como esa deducción depende de la lectura del párrafo final de
la letra d), el cuadre del modelo 130 recibe los `Criterios` de aquel módulo, con su valor por defecto:
así este fichero no fija en silencio una interpretación que ya está documentada allí, y las casillas
salen con la misma aritmética por la que se calcula el pago fraccionado.
-/

namespace LeyEspanola.AEAT.CasillasModelo303Y130

open LeyEspanola.IRPF
open LeyEspanola.Autonomos (Liquidacion303 SaldoACompensar saldosCompensables)
open LeyEspanola.Autonomos.Modelo130Trimestral (Criterios DatosDeLaViviendaHabitual
  deduccionPorViviendaHabitual laDeduccionPorViviendaNoSuperaElTope laMinoracionNoSuperaCienEuros
  minoracionPorRendimientosNetos topeTrimestralDeLaVivienda umbralDeRendimientosIntegros
  viviendaHabitual)

set_option maxRecDepth 10000

/-! ## Modelo 303: los tipos impresos del régimen general -/

/-- Tipo del bloque de las casillas 01 a 03: el 4 por ciento. -/
def tipoDelCuatro : PuntosBasicos := 400

/-- Tipo del bloque de las casillas 04 a 06: el 10 por ciento. -/
def tipoDelDiez : PuntosBasicos := 1000

/-- Tipo del bloque de las casillas 07 a 09: el 21 por ciento. -/
def tipoDelVeintiuno : PuntosBasicos := 2100

example : tipoDelCuatro = 400 := by decide
example : tipoDelDiez = 1000 := by decide
example : tipoDelVeintiuno = 2100 := by decide

/-! ## Modelo 303: las casillas -/

/-- Las casillas del modelo 303 que recogen la liquidación del régimen general del Impuesto sobre el
Valor Añadido, una por campo y con el número oficial en el nombre. Los importes están en céntimos de
euro con signo, porque la modificación de bases y cuotas ([303.14] y [303.15]), la rectificación de
deducciones ([303.40] y [303.41]) y las regularizaciones ([303.43] y [303.44]) pueden restar; los
porcentajes, en puntos básicos; y las cuotas a compensar, en céntimos sin signo, porque el impreso las
pide positivas. -/
structure Modelo303 where
  /-- [303.01] Base imponible de las operaciones interiores al 4 por ciento. -/
  c01 : Saldo := 0
  /-- [303.02] Tipo aplicable al bloque de la casilla 01: el 4 por ciento. -/
  c02 : PuntosBasicos := tipoDelCuatro
  /-- [303.03] Cuota devengada al 4 por ciento. -/
  c03 : Saldo := 0
  /-- [303.04] Base imponible de las operaciones interiores al 10 por ciento. -/
  c04 : Saldo := 0
  /-- [303.05] Tipo aplicable al bloque de la casilla 04: el 10 por ciento. -/
  c05 : PuntosBasicos := tipoDelDiez
  /-- [303.06] Cuota devengada al 10 por ciento. -/
  c06 : Saldo := 0
  /-- [303.07] Base imponible de las operaciones interiores al 21 por ciento. -/
  c07 : Saldo := 0
  /-- [303.08] Tipo aplicable al bloque de la casilla 07: el 21 por ciento. -/
  c08 : PuntosBasicos := tipoDelVeintiuno
  /-- [303.09] Cuota devengada al 21 por ciento. -/
  c09 : Saldo := 0
  /-- [303.10] Base imponible de las adquisiciones intracomunitarias de bienes y servicios. -/
  c10 : Saldo := 0
  /-- [303.11] Cuota devengada por las adquisiciones intracomunitarias. -/
  c11 : Saldo := 0
  /-- [303.12] Base imponible de las operaciones con inversión del sujeto pasivo (art. 84.Uno.2.º y
  4.º LIVA) distintas de las de la casilla 10. -/
  c12 : Saldo := 0
  /-- [303.13] Cuota devengada por la inversión del sujeto pasivo. -/
  c13 : Saldo := 0
  /-- [303.14] Modificación de la base imponible de operaciones ya declaradas (art. 80 LIVA). -/
  c14 : Saldo := 0
  /-- [303.15] Modificación de la cuota devengada de esas operaciones. -/
  c15 : Saldo := 0
  /-- [303.27] Total cuota devengada. -/
  c27 : Saldo := 0
  /-- [303.28] Base de las cuotas soportadas en operaciones interiores corrientes. -/
  c28 : Saldo := 0
  /-- [303.29] Cuotas soportadas deducibles en operaciones interiores corrientes. -/
  c29 : Saldo := 0
  /-- [303.30] Base de las operaciones interiores con bienes de inversión (art. 108 LIVA). -/
  c30 : Saldo := 0
  /-- [303.31] Cuotas soportadas deducibles de bienes de inversión. -/
  c31 : Saldo := 0
  /-- [303.32] Base de las importaciones de bienes corrientes. -/
  c32 : Saldo := 0
  /-- [303.33] Cuotas soportadas deducibles por importaciones de bienes corrientes. -/
  c33 : Saldo := 0
  /-- [303.34] Base de las importaciones de bienes de inversión. -/
  c34 : Saldo := 0
  /-- [303.35] Cuotas soportadas deducibles por importaciones de bienes de inversión. -/
  c35 : Saldo := 0
  /-- [303.36] Base de las adquisiciones intracomunitarias de bienes y servicios corrientes. -/
  c36 : Saldo := 0
  /-- [303.37] Cuotas soportadas deducibles de adquisiciones intracomunitarias corrientes. -/
  c37 : Saldo := 0
  /-- [303.38] Base de las adquisiciones intracomunitarias de bienes de inversión. -/
  c38 : Saldo := 0
  /-- [303.39] Cuotas soportadas deducibles de adquisiciones intracomunitarias de bienes de
  inversión. -/
  c39 : Saldo := 0
  /-- [303.40] Base de la rectificación de deducciones regularizada en el ejercicio. -/
  c40 : Saldo := 0
  /-- [303.41] Cuotas deducibles rectificadas, regularizadas en el ejercicio. -/
  c41 : Saldo := 0
  /-- [303.42] Compensaciones satisfechas a sujetos acogidos al régimen especial de la agricultura,
  ganadería y pesca. -/
  c42 : Saldo := 0
  /-- [303.43] Regularización de las deducciones por bienes de inversión (art. 107 LIVA). -/
  c43 : Saldo := 0
  /-- [303.44] Regularización por la aplicación del porcentaje definitivo de prorrata (art. 105.Cuatro
  LIVA), que se consigna en el último período del año o al cesar. -/
  c44 : Saldo := 0
  /-- [303.45] Total a deducir. -/
  c45 : Saldo := 0
  /-- [303.46] Resultado del régimen general. -/
  c46 : Saldo := 0
  /-- [303.58] Resultado del régimen simplificado, que este módulo no calcula y recibe como dato. -/
  c58 : Saldo := 0
  /-- [303.64] Suma de resultados. -/
  c64 : Saldo := 0
  /-- [303.65] Porcentaje del volumen de operaciones realizado en territorio común: el 100 por ciento
  para quien no tributa conjuntamente a una Administración foral. -/
  c65 : PuntosBasicos := 10000
  /-- [303.66] Resultado atribuible a la Administración del Estado. -/
  c66 : Saldo := 0
  /-- [303.76] Regularización de cuotas del art. 80.Cinco.5.ª LIVA, que este módulo recibe como dato. -/
  c76 : Saldo := 0
  /-- [303.77] IVA a la importación liquidado por la Aduana y pendiente de ingreso (art. 74.1 RIVA). -/
  c77 : Saldo := 0
  /-- [303.110] Cuotas a compensar pendientes de períodos anteriores (art. 99.Cinco LIVA). -/
  c110 : Centimos := 0
  /-- [303.78] Cuotas a compensar de períodos anteriores aplicadas en este período. -/
  c78 : Centimos := 0
  /-- [303.87] Cuotas a compensar de períodos previos pendientes para períodos posteriores. -/
  c87 : Centimos := 0
  /-- [303.68] Regularización anual del Concierto y del Convenio económicos, que solo se consigna en
  la última autoliquidación del año. -/
  c68 : Saldo := 0
  /-- [303.108] Rectificación por discrepancia de criterio administrativo del art. 74 bis RIVA. -/
  c108 : Saldo := 0
  /-- [303.69] Resultado. -/
  c69 : Saldo := 0
  /-- [303.70] Resultado a ingresar de la autoliquidación anterior que se rectifica. -/
  c70 : Saldo := 0
  /-- [303.109] Devoluciones acordadas por la AEAT en la autoliquidación que se rectifica. -/
  c109 : Saldo := 0
  /-- [303.71] Resultado de la liquidación. -/
  c71 : Saldo := 0
  deriving Repr, DecidableEq

/-! ## El mínimo de dos importes -/

/-- El mínimo de dos importes no supera el primero. -/
theorem elMinimoNoExcedeElPrimero (a b : Centimos) : minCentimos a b ≤ a := by
  unfold minCentimos
  split
  · exact Nat.le_refl a
  · exact Nat.le_of_not_le ‹¬a ≤ b›

/-- El mínimo de dos importes no supera el segundo. -/
theorem elMinimoNoExcedeElSegundo (a b : Centimos) : minCentimos a b ≤ b := by
  unfold minCentimos
  split
  · assumption
  · exact Nat.le_refl b

/-! ## Modelo 303: las reglas de cuadre -/

/-- Reglas del IVA devengado: los tres tipos impresos en las casillas 02, 05 y 08, la cuota de cada
bloque como el tipo sobre su base (casillas 03, 06 y 09) y el total de la casilla 27 como la suma de las
cuotas devengadas del régimen general, en la forma de la Simplificación del docstring del módulo. -/
def regla303Devengado (m : Modelo303) : Prop :=
  m.c02 = tipoDelCuatro ∧
    m.c05 = tipoDelDiez ∧
      m.c08 = tipoDelVeintiuno ∧
        m.c03 = m.c01 * (m.c02 : Saldo) / 10000 ∧
          m.c06 = m.c04 * (m.c05 : Saldo) / 10000 ∧
            m.c09 = m.c07 * (m.c08 : Saldo) / 10000 ∧
              m.c27 = m.c03 + m.c06 + m.c09 + m.c11 + m.c13 + m.c15

/-- Reglas del IVA deducible: el total a deducir de la casilla 45 es la suma de las cuotas de las seis
clases de operaciones y de las regularizaciones, y el resultado del régimen general de la casilla 46 es
la diferencia entre lo devengado y lo deducible. -/
def regla303Deducible (m : Modelo303) : Prop :=
  m.c45 = m.c29 + m.c31 + m.c33 + m.c35 + m.c37 + m.c39 + m.c41 + m.c42 + m.c43 + m.c44 ∧
    m.c46 = m.c27 - m.c45

/-- Reglas de las cuotas a compensar: lo aplicado en el período no puede exceder de lo pendiente de los
períodos anteriores, y lo que queda pendiente para los posteriores es la diferencia entre las casillas
110 y 78. -/
def regla303Compensacion (m : Modelo303) : Prop :=
  m.c78 ≤ m.c110 ∧ m.c87 = m.c110 - m.c78

/-- Reglas del resultado: la suma de resultados (46 + 58 + 76), lo atribuible al Estado según el
porcentaje de la casilla 65, el resultado 69 = 66 + 77 − 78 + 68 + 108 y el resultado de la liquidación
71 = 69 − 70 + 109. -/
def regla303Liquidacion (m : Modelo303) : Prop :=
  m.c64 = m.c46 + m.c58 + m.c76 ∧
    m.c66 = m.c64 * (m.c65 : Saldo) / 10000 ∧
      m.c69 = m.c66 + m.c77 - (m.c78 : Saldo) + m.c68 + m.c108 ∧
        m.c71 = m.c69 - m.c70 + m.c109

/-- Predicado decidible del cuadre del modelo 303: se cumplen las cuatro reglas del impreso. -/
def Cuadre303 (m : Modelo303) : Prop :=
  regla303Devengado m ∧ regla303Deducible m ∧ regla303Compensacion m ∧ regla303Liquidacion m

instance (m : Modelo303) : Decidable (regla303Devengado m) := by
  unfold regla303Devengado
  infer_instance

instance (m : Modelo303) : Decidable (regla303Deducible m) := by
  unfold regla303Deducible
  infer_instance

instance (m : Modelo303) : Decidable (regla303Compensacion m) := by
  unfold regla303Compensacion
  infer_instance

instance (m : Modelo303) : Decidable (regla303Liquidacion m) := by
  unfold regla303Liquidacion
  infer_instance

instance (m : Modelo303) : Decidable (Cuadre303 m) := by
  unfold Cuadre303
  infer_instance

/-- ¿Cuadra el modelo 303? Es el cuadre como `Bool`, para poder comprobar casos con `decide`. -/
def cuadraModelo303 (m : Modelo303) : Bool := decide (Cuadre303 m)

/-- Rellena las casillas derivadas del modelo 303 con las fórmulas del impreso: las cuotas 03, 06 y 09
al tipo impreso, el total devengado 27, el total a deducir 45, el resultado del régimen general 46, la
suma de resultados 64, lo atribuible al Estado 66, las cuotas a compensar 78 y 87, el resultado 69 y el
resultado de la liquidación 71. La casilla 78 se limita a lo pendiente de la 110, como el impreso
prohíbe aplicar más de lo que hay. -/
def Modelo303.cerrar (m : Modelo303) : Modelo303 :=
  let c03 := m.c01 * (tipoDelCuatro : Saldo) / 10000
  let c06 := m.c04 * (tipoDelDiez : Saldo) / 10000
  let c09 := m.c07 * (tipoDelVeintiuno : Saldo) / 10000
  let c27 := c03 + c06 + c09 + m.c11 + m.c13 + m.c15
  let c45 := m.c29 + m.c31 + m.c33 + m.c35 + m.c37 + m.c39 + m.c41 + m.c42 + m.c43 + m.c44
  let c46 := c27 - c45
  let c64 := c46 + m.c58 + m.c76
  let c66 := c64 * (m.c65 : Saldo) / 10000
  let c78 := minCentimos m.c78 m.c110
  let c87 := m.c110 - c78
  let c69 := c66 + m.c77 - (c78 : Saldo) + m.c68 + m.c108
  let c71 := c69 - m.c70 + m.c109
  { m with
    c02 := tipoDelCuatro
    c05 := tipoDelDiez
    c08 := tipoDelVeintiuno
    c03 := c03
    c06 := c06
    c09 := c09
    c27 := c27
    c45 := c45
    c46 := c46
    c64 := c64
    c66 := c66
    c78 := c78
    c87 := c87
    c69 := c69
    c71 := c71 }

/-- Cerrar las casillas de un modelo 303 con las fórmulas del impreso da siempre un modelo que cuadra:
es la comprobación de que las reglas no se contradicen entre sí. -/
theorem cuadre303_cerrar (m : Modelo303) : Cuadre303 m.cerrar := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp [regla303Devengado, Modelo303.cerrar]
  · simp [regla303Deducible, Modelo303.cerrar]
  · refine ⟨?_, ?_⟩
    · simp only [Modelo303.cerrar]
      exact elMinimoNoExcedeElSegundo m.c78 m.c110
    · simp [Modelo303.cerrar]
  · simp [regla303Liquidacion, Modelo303.cerrar]

/-! ## Modelo 303: escenarios y comprobaciones -/

/-- Datos de un trimestre del régimen general: 1.000 euros al 4 por ciento, 2.000 al 10 y 3.000 al 21,
una adquisición intracomunitaria de 500 euros con 105 de cuota, una operación con inversión del sujeto
pasivo de 400 euros con 84 de cuota, y 210, 80 y 105 euros de cuotas deducibles corrientes, de bienes de
inversión y de adquisiciones intracomunitarias. -/
def datosDelTrimestre : Modelo303 :=
  { c01 := euros 1000
    c04 := euros 2000
    c07 := euros 3000
    c10 := euros 500
    c11 := euros 105
    c12 := euros 400
    c13 := euros 84
    c29 := euros 210
    c31 := euros 80
    c37 := euros 105 }

/-- El trimestre de `datosDelTrimestre` con las casillas derivadas cerradas. -/
def trimestreDelRegimenGeneral : Modelo303 := datosDelTrimestre.cerrar

example : trimestreDelRegimenGeneral.c03 = euros 40 := by decide
example : trimestreDelRegimenGeneral.c06 = euros 200 := by decide
example : trimestreDelRegimenGeneral.c09 = euros 630 := by decide
example : trimestreDelRegimenGeneral.c27 = euros 1059 := by decide
example : trimestreDelRegimenGeneral.c45 = euros 395 := by decide
example : trimestreDelRegimenGeneral.c46 = euros 664 := by decide
example : trimestreDelRegimenGeneral.c64 = euros 664 := by decide
example : trimestreDelRegimenGeneral.c69 = euros 664 := by decide
example : trimestreDelRegimenGeneral.c71 = euros 664 := by decide
example : cuadraModelo303 trimestreDelRegimenGeneral = true := by decide
example : Cuadre303 trimestreDelRegimenGeneral := by decide

/-- El mismo trimestre con 800 euros pendientes de compensar de períodos anteriores, de los que aplica
500. -/
def trimestreConCompensacion : Modelo303 :=
  ({ datosDelTrimestre with c110 := euros 800, c78 := euros 500 }).cerrar

example : trimestreConCompensacion.c78 = euros 500 := by decide
example : trimestreConCompensacion.c87 = euros 300 := by decide
example : trimestreConCompensacion.c69 = euros 164 := by decide
example : trimestreConCompensacion.c71 = euros 164 := by decide
example : cuadraModelo303 trimestreConCompensacion = true := by decide
example : trimestreConCompensacion.c78 + trimestreConCompensacion.c87 =
    trimestreConCompensacion.c110 := by decide

/-- El mismo trimestre con 100 euros pendientes y una casilla 78 de 500: el cierre la limita a lo que
hay. -/
def trimestreConCompensacionExcesiva : Modelo303 :=
  ({ datosDelTrimestre with c110 := euros 100, c78 := euros 500 }).cerrar

example : trimestreConCompensacionExcesiva.c78 = euros 100 := by decide
example : trimestreConCompensacionExcesiva.c87 = 0 := by decide
example : trimestreConCompensacionExcesiva.c69 = euros 564 := by decide

/-- Un trimestre con 500 euros al 4 por ciento y 420 de cuotas deducibles: sale a compensar. -/
def trimestreAFavor : Modelo303 := ({ c01 := euros 500, c29 := euros 420 } : Modelo303).cerrar

example : trimestreAFavor.c46 = eurosInt (-400) := by decide
example : trimestreAFavor.c71 = eurosInt (-400) := by decide
example : cuadraModelo303 trimestreAFavor = true := by decide

/-- El trimestre de datos con 100 euros de régimen simplificado y 20 de regularización del art. 80. -/
def trimestreConSimplificadoYRegularizacion : Modelo303 :=
  ({ datosDelTrimestre with c58 := euros 100, c76 := euros 20 }).cerrar

example : trimestreConSimplificadoYRegularizacion.c64 = euros 784 := by decide
example : trimestreConSimplificadoYRegularizacion.c71 = euros 784 := by decide
example : cuadraModelo303 trimestreConSimplificadoYRegularizacion = true := by decide

/-- El trimestre de datos presentado como autoliquidación rectificativa de otra en la que se había
consignado un resultado a ingresar de 100 euros. -/
def trimestreRectificativo : Modelo303 := ({ datosDelTrimestre with c70 := euros 100 }).cerrar

example : trimestreRectificativo.c69 = euros 664 := by decide
example : trimestreRectificativo.c71 = euros 564 := by decide
example : cuadraModelo303 trimestreRectificativo = true := by decide

example : cuadraModelo303 { trimestreDelRegimenGeneral with c27 := 0 } = false := by decide
example : cuadraModelo303 { trimestreDelRegimenGeneral with c45 := euros 100 } = false := by decide
example : cuadraModelo303 { trimestreDelRegimenGeneral with c78 := euros 900 } = false := by decide
example : ¬ Cuadre303 { trimestreDelRegimenGeneral with c02 := 500 } := by decide

/-! ## Modelo 303: consecuencias de los cuadres -/

/-- [303.27] En un modelo que cuadra, el total devengado es la suma de las cuotas de los tres tipos y
de las de las adquisiciones intracomunitarias, la inversión del sujeto pasivo y la modificación. -/
theorem casilla27_esLaSumaDeLoDevengado (m : Modelo303) (h : Cuadre303 m) :
    m.c27 = m.c03 + m.c06 + m.c09 + m.c11 + m.c13 + m.c15 := by
  obtain ⟨hd, _⟩ := h
  obtain ⟨_, _, _, _, _, _, h27⟩ := hd
  exact h27

/-- [303.45] En un modelo que cuadra, el total a deducir es la suma de las cuotas de las seis clases de
operaciones y de las tres regularizaciones. -/
theorem casilla45_esLaSumaDeLoDeducible (m : Modelo303) (h : Cuadre303 m) :
    m.c45 = m.c29 + m.c31 + m.c33 + m.c35 + m.c37 + m.c39 + m.c41 + m.c42 + m.c43 + m.c44 := by
  obtain ⟨_, hdd, _⟩ := h
  obtain ⟨h45, _⟩ := hdd
  exact h45

/-- [303.46] En un modelo que cuadra, el resultado del régimen general es lo devengado menos lo
deducible. -/
theorem casilla46_esLaDiferenciaDelRegimenGeneral (m : Modelo303) (h : Cuadre303 m) :
    m.c46 = m.c27 - m.c45 := by
  obtain ⟨_, hdd, _⟩ := h
  obtain ⟨_, h46⟩ := hdd
  exact h46

/-- [303.64] En un modelo que cuadra, la suma de resultados es el del régimen general más el del
simplificado y la regularización del art. 80.Cinco.5.ª -/
theorem casilla64_esLaSumaDeResultados (m : Modelo303) (h : Cuadre303 m) :
    m.c64 = m.c46 + m.c58 + m.c76 := by
  obtain ⟨_, _, _, hl⟩ := h
  obtain ⟨h64, _⟩ := hl
  exact h64

/-- [303.69] Sin IVA a la importación pendiente, sin regularización del Concierto y sin rectificación
por discrepancia de criterio, el resultado es la casilla 66 menos lo compensado en la 78. -/
theorem casilla69_sinRegularizaciones (m : Modelo303) (h : Cuadre303 m) (h77 : m.c77 = 0)
    (h68 : m.c68 = 0) (h108 : m.c108 = 0) : m.c69 = m.c66 - (m.c78 : Saldo) := by
  obtain ⟨_, _, _, hl⟩ := h
  obtain ⟨_, _, h69, _⟩ := hl
  simp only [h69, h77, h68, h108]
  simp

/-- [303.71] Sin autoliquidación rectificativa, el resultado de la liquidación es el de la casilla 69. -/
theorem casilla71_sinRectificativa (m : Modelo303) (h : Cuadre303 m) (h70 : m.c70 = 0)
    (h109 : m.c109 = 0) : m.c71 = m.c69 := by
  obtain ⟨_, _, _, hl⟩ := h
  obtain ⟨_, _, _, h71⟩ := hl
  simp only [h71, h70, h109]
  simp

/-- [303.78] [303.87] Lo aplicado en el período más lo que queda pendiente para los siguientes es todo
lo que había pendiente de los períodos anteriores: la compensación no crea ni destruye saldo. -/
theorem casilla87_masLoAplicado_esLoPendiente (m : Modelo303) (h : Cuadre303 m) :
    m.c78 + m.c87 = m.c110 := by
  obtain ⟨_, _, hc, _⟩ := h
  obtain ⟨h78, h87⟩ := hc
  rw [h87]
  exact Nat.add_sub_of_le h78

/-- [303.71] El resultado de la liquidación, desarrollado con las fórmulas del impreso: la suma de
resultados llevada al porcentaje de la casilla 65, más el IVA a la importación, menos lo compensado,
más la regularización anual y la rectificación por discrepancia, menos lo ya ingresado y más lo ya
devuelto. -/
theorem elResultadoDesarrollado (m : Modelo303) (h : Cuadre303 m) :
    m.c71 = (m.c46 + m.c58 + m.c76) * (m.c65 : Saldo) / 10000 + m.c77 - (m.c78 : Saldo) + m.c68 +
      m.c108 - m.c70 + m.c109 := by
  obtain ⟨_, _, _, hl⟩ := h
  obtain ⟨h64, h66, h69, h71⟩ := hl
  simp only [h71, h69, h66, h64]

/-! ## Modelo 303: las cuotas a compensar y el libro de facturas -/

/-- [LIVA 99.Cinco] Casilla 110: las cuotas a compensar de los períodos anteriores que siguen en plazo
de los cuatro años, más lo que el propio período aporta. -/
def casilla110 (anteriores : List SaldoACompensar) (anioDeLaLiquidacion : Nat)
    (delPeriodo : Centimos) : Centimos :=
  saldosCompensables anteriores anioDeLaLiquidacion + delPeriodo

example : casilla110 [] 2026 0 = 0 := by decide
example : casilla110 [LeyEspanola.Autonomos.excesoDeDosMilVeintiseis] 2029 0 = 43550 := by decide
example : casilla110 [LeyEspanola.Autonomos.excesoDeDosMilVeintiseis] 2031 0 = 0 := by decide
example : casilla110 [LeyEspanola.Autonomos.excesoDeDosMilVeintiseis] 2031 (euros 50) =
  euros 50 := by decide

/-- [LIVA 99.Cinco] Un saldo caducado no llega a la casilla 110: el plazo de cuatro años lo deja
fuera. -/
theorem elSaldoCaducadoNoLlegaALaCasilla110 (s : SaldoACompensar) (ss : List SaldoACompensar)
    (anioDeLaLiquidacion : Nat) (h : s.estaEnPlazo anioDeLaLiquidacion = false) :
    casilla110 (s :: ss) anioDeLaLiquidacion 0 = casilla110 ss anioDeLaLiquidacion 0 := by
  simp [casilla110, saldosCompensables, h]

/-- [LIVA 99.Cinco] Y uno que sigue en plazo suma su importe íntegro en la casilla 110. -/
theorem elSaldoEnPlazoSumaEntero (s : SaldoACompensar) (ss : List SaldoACompensar)
    (anioDeLaLiquidacion : Nat) (h : s.estaEnPlazo anioDeLaLiquidacion = true) :
    casilla110 (s :: ss) anioDeLaLiquidacion 0 = s.importe + casilla110 ss anioDeLaLiquidacion 0 := by
  simp [casilla110, saldosCompensables, h]

/-- [303.87] [LIVA 99.Cinco] La casilla 87 no recoge el saldo que genera el propio período: el libro de
facturas lo separa igual, porque su saldo acumulado suma lo que el período aporta y la casilla 87 solo
puede llevar lo que venía de antes. -/
theorem casilla87_noRecogeElSaldoDelPeriodo (l : Liquidacion303) :
    l.compensacionPendiente - l.compensacionAplicada =
      l.saldoAFavorAcumulado - l.saldoAFavorDelPeriodo := by
  simp [Liquidacion303.saldoAFavorAcumulado]

/-! ## Modelo 130: las casillas -/

/-- Las casillas del modelo 130 de pago fraccionado del IRPF, una por campo y con el número oficial en
el nombre. Las magnitudes acumuladas del trimestre con signo son `Saldo`; los importes que el impreso
pide no negativos, `Centimos`. La casilla 11 pertenece al apartado de actividades agrarias, que este
módulo no calcula, y entra como dato porque la 12 la suma. -/
structure Modelo130 where
  /-- [130.01] Ingresos íntegros fiscalmente computables del período. -/
  c01 : Centimos := 0
  /-- [130.02] Gastos fiscalmente deducibles del período. -/
  c02 : Centimos := 0
  /-- [130.03] Rendimiento neto: la casilla 01 menos la 02. -/
  c03 : Saldo := 0
  /-- [130.04] Cuota: el porcentaje sobre la casilla 03 cuando es positiva. -/
  c04 : Centimos := 0
  /-- [130.05] Pagos fraccionados de los trimestres anteriores del mismo ejercicio. -/
  c05 : Centimos := 0
  /-- [130.06] Retenciones e ingresos a cuenta soportados en el año. -/
  c06 : Centimos := 0
  /-- [130.07] Diferencia: la casilla 04 menos las casillas 05 y 06. -/
  c07 : Saldo := 0
  /-- [130.11] Diferencia del apartado de actividades agrarias, que este módulo recibe como dato. -/
  c11 : Saldo := 0
  /-- [130.12] Total de la liquidación: las casillas 07 y 11, sin bajar de cero. -/
  c12 : Centimos := 0
  /-- [130.13] Minoración del art. 110.3.c) según los rendimientos netos del ejercicio anterior. -/
  c13 : Centimos := 0
  /-- [130.14] Resultado de restar la casilla 13 a la 12. -/
  c14 : Saldo := 0
  /-- [130.15] Resultados negativos de los trimestres anteriores pendientes de deducir. -/
  c15 : Centimos := 0
  /-- [130.16] Deducción del 2 por ciento por adquisición o rehabilitación de la vivienda habitual. -/
  c16 : Centimos := 0
  /-- [130.17] Resultado de restar las casillas 15 y 16 a la 14. -/
  c17 : Saldo := 0
  /-- [130.18] Resultado a ingresar de las autoliquidaciones anteriores del mismo período. -/
  c18 : Centimos := 0
  /-- [130.19] Total a ingresar: la casilla 17 menos la 18. -/
  c19 : Saldo := 0
  /-- Porcentaje del pago fraccionado de los arts. 110.1.a), 110.2 y 110.4: el 20 por ciento, el 8 en
  las actividades con derecho a la deducción del art. 68.4 LIRPF y el que el contribuyente comunique si
  es superior. -/
  porcentaje : PuntosBasicos := 2000
  /-- Rendimientos netos de actividades económicas del ejercicio anterior, para la casilla 13. -/
  rendimientosAnioAnterior : Centimos := 0
  /-- Datos de la deducción por vivienda habitual de la casilla 16. -/
  vivienda : DatosDeLaViviendaHabitual := {}
  /-- Casillas 07 y 16 de las autoliquidaciones de los trimestres anteriores del mismo ejercicio, con
  las que se calcula la casilla 05. -/
  anteriores : List (Saldo × Centimos) := []
  deriving Repr, DecidableEq

/-- [130.05] Pagos de los trimestres anteriores: la suma de los importes positivos de la casilla 07,
minorada en la suma de las casillas 16 de esas autoliquidaciones. -/
def casilla05 (anteriores : List (Saldo × Centimos)) : Centimos :=
  (anteriores.map (fun x => partePositiva x.1)).sum - (anteriores.map (fun x => x.2)).sum

/-! ## Modelo 130: las reglas de cuadre -/

/-- Reglas del rendimiento y de la cuota: la casilla 03 es la 01 menos la 02, la 04 es el porcentaje
sobre la parte positiva de la 03, la 05 se calcula con los trimestres anteriores y la 07 resta a la 04
las casillas 05 y 06. -/
def regla130Devengado (m : Modelo130) : Prop :=
  m.c03 = (m.c01 : Saldo) - (m.c02 : Saldo) ∧
    m.c04 = aplicarPB (partePositiva m.c03) m.porcentaje ∧
      m.c05 = casilla05 m.anteriores ∧
        m.c07 = (m.c04 : Saldo) - (m.c05 : Saldo) - (m.c06 : Saldo)

/-- Reglas de la liquidación: la casilla 12 suma la 07 y la 11 sin bajar de cero, la 13 es la minoración
del art. 110.3.c), la 14 resta la 13 a la 12, la 15 no supera la parte positiva de la 14, la 17 resta a
la 14 las casillas 15 y 16, y la 19 resta la 18 a la 17. -/
def regla130Liquidacion (m : Modelo130) : Prop :=
  m.c12 = partePositiva (m.c07 + m.c11) ∧
    m.c13 = minoracionPorRendimientosNetos m.rendimientosAnioAnterior ∧
      m.c14 = (m.c12 : Saldo) - (m.c13 : Saldo) ∧
        m.c15 ≤ partePositiva m.c14 ∧
          m.c17 = m.c14 - (m.c15 : Saldo) - (m.c16 : Saldo) ∧
            m.c19 = m.c17 - (m.c18 : Saldo)

/-- Regla de la deducción por vivienda: la casilla 16 es el 2 por ciento de la casilla 03 con el tope de
660,14 euros, y nunca más que la diferencia positiva entre las casillas 14 y 15. La deducción y sus
requisitos son los del módulo del pago fraccionado, con sus criterios interpretativos. -/
def regla130Vivienda (m : Modelo130) (c : Criterios := {}) : Prop :=
  m.c16 = minCentimos (deduccionPorViviendaHabitual c m.vivienda (partePositiva m.c03))
    (partePositiva (m.c14 - (m.c15 : Saldo)))

/-- Predicado decidible del cuadre del modelo 130: se cumplen las tres reglas del impreso. -/
def Cuadre130 (m : Modelo130) (c : Criterios := {}) : Prop :=
  regla130Devengado m ∧ regla130Liquidacion m ∧ regla130Vivienda m c

instance (m : Modelo130) : Decidable (regla130Devengado m) := by
  unfold regla130Devengado
  infer_instance

instance (m : Modelo130) : Decidable (regla130Liquidacion m) := by
  unfold regla130Liquidacion
  infer_instance

instance (m : Modelo130) (c : Criterios) : Decidable (regla130Vivienda m c) := by
  unfold regla130Vivienda
  infer_instance

instance (m : Modelo130) (c : Criterios) : Decidable (Cuadre130 m c) := by
  unfold Cuadre130
  infer_instance

/-- ¿Cuadra el modelo 130? Es el cuadre como `Bool`, para poder comprobar casos con `decide`. -/
def cuadraModelo130 (m : Modelo130) (c : Criterios := {}) : Bool := decide (Cuadre130 m c)

/-- Rellena las casillas derivadas del modelo 130 con las fórmulas del impreso: 03, 04, 05, 07, 12, 13,
14, 15, 16, 17 y 19. La casilla 15 se limita a la parte positiva de la 14 y la 16 a la diferencia
positiva entre la 14 y la 15, como el impreso prohíbe pasarse. -/
def Modelo130.cerrar (m : Modelo130) (c : Criterios := {}) : Modelo130 :=
  let c03 := (m.c01 : Saldo) - (m.c02 : Saldo)
  let c04 := aplicarPB (partePositiva c03) m.porcentaje
  let c05 := casilla05 m.anteriores
  let c07 := (c04 : Saldo) - (c05 : Saldo) - (m.c06 : Saldo)
  let c12 := partePositiva (c07 + m.c11)
  let c13 := minoracionPorRendimientosNetos m.rendimientosAnioAnterior
  let c14 := (c12 : Saldo) - (c13 : Saldo)
  let c15 := minCentimos m.c15 (partePositiva c14)
  let c16 := minCentimos (deduccionPorViviendaHabitual c m.vivienda (partePositiva c03))
    (partePositiva (c14 - (c15 : Saldo)))
  let c17 := c14 - (c15 : Saldo) - (c16 : Saldo)
  let c19 := c17 - (m.c18 : Saldo)
  { m with
    c03 := c03
    c04 := c04
    c05 := c05
    c07 := c07
    c12 := c12
    c13 := c13
    c14 := c14
    c15 := c15
    c16 := c16
    c17 := c17
    c19 := c19 }

/-- Cerrar las casillas de un modelo 130 con las fórmulas del impreso da siempre un modelo que cuadra. -/
theorem cuadre130_cerrar (m : Modelo130) (c : Criterios := {}) :
    Cuadre130 (Modelo130.cerrar m c) c := by
  refine ⟨?_, ?_, ?_⟩
  · simp [regla130Devengado, Modelo130.cerrar]
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · simp [Modelo130.cerrar]
    · simp [Modelo130.cerrar]
    · simp [Modelo130.cerrar]
    · simp only [Modelo130.cerrar]
      exact elMinimoNoExcedeElSegundo _ _
    · simp [Modelo130.cerrar]
    · simp [Modelo130.cerrar]
  · simp [regla130Vivienda, Modelo130.cerrar]

/-! ## Modelo 130: escenarios y comprobaciones -/

/-- Datos de un trimestre: 10.000 euros de ingresos, 4.000 de gastos, 500 de retenciones, 8.000 euros de
rendimientos netos el año anterior y pagos por la vivienda habitual, con el contribuyente de
`viviendaHabitual` del módulo del pago fraccionado. -/
def datosDelTrimestre130 : Modelo130 :=
  { c01 := euros 10000
    c02 := euros 4000
    c06 := euros 500
    rendimientosAnioAnterior := euros 8000
    vivienda := viviendaHabitual }

/-- El trimestre de `datosDelTrimestre130` con las casillas derivadas cerradas. -/
def trimestre130 : Modelo130 := datosDelTrimestre130.cerrar

example : trimestre130.c03 = euros 6000 := by decide
example : trimestre130.c04 = euros 1200 := by decide
example : trimestre130.c05 = 0 := by decide
example : trimestre130.c07 = euros 700 := by decide
example : trimestre130.c12 = euros 700 := by decide
example : trimestre130.c13 = euros 100 := by decide
example : trimestre130.c14 = euros 600 := by decide
example : trimestre130.c16 = euros 120 := by decide
example : trimestre130.c17 = euros 480 := by decide
example : trimestre130.c19 = euros 480 := by decide
example : cuadraModelo130 trimestre130 = true := by decide
example : Cuadre130 trimestre130 := by decide

/-- El mismo trimestre con 300 euros de resultado positivo en un trimestre anterior y 50 euros de
deducción por vivienda en él, y con 200 euros de resultado negativo de otro trimestre anterior
pendientes de deducir. -/
def trimestre130ConArrastres : Modelo130 :=
  ({ datosDelTrimestre130 with anteriores := [(eurosInt 300, euros 50)], c15 := euros 200 }).cerrar

example : trimestre130ConArrastres.c05 = euros 250 := by decide
example : trimestre130ConArrastres.c07 = euros 450 := by decide
example : trimestre130ConArrastres.c12 = euros 450 := by decide
example : trimestre130ConArrastres.c15 = euros 200 := by decide
example : trimestre130ConArrastres.c17 = euros 30 := by decide
example : trimestre130ConArrastres.c19 = euros 30 := by decide
example : cuadraModelo130 trimestre130ConArrastres = true := by decide
example : casilla05 [(eurosInt 300, euros 50)] = euros 250 := by decide
example : casilla05 [(eurosInt (-300), 0)] = 0 := by decide
example : casilla05 [] = 0 := by decide
example : casilla05 [(eurosInt 300, 0), (eurosInt (-200), 0)] = euros 300 := by decide

/-- El criterio del párrafo final de la letra d) del art. 110.3 llega a la casilla 16: quien ejerce dos
actividades en ordinales distintos de la letra a) deduce los 120 euros con la lectura adoptada en el
módulo del pago fraccionado y nada con la otra. -/
example : (Modelo130.cerrar
    { datosDelTrimestre130 with
      vivienda := { viviendaHabitual with ordinalesDistintosDeLaLetraA := true } }).c16 =
    euros 120 := by decide

example : (Modelo130.cerrar
    { datosDelTrimestre130 with
      vivienda := { viviendaHabitual with ordinalesDistintosDeLaLetraA := true } }
    { ordinalesDistintosSonLosDeLaLetraD := false }).c16 = 0 := by decide

example : cuadraModelo130 { trimestre130 with c19 := 0 } = false := by decide
example : ¬ Cuadre130 { trimestre130 with c13 := euros 75 } := by decide
example : cuadraModelo130 { trimestre130 with c16 := euros 200 } = false := by decide
example : cuadraModelo130 { trimestre130 with c15 := euros 700 } = false := by decide

/-! ## Modelo 130: consecuencias de los cuadres -/

/-- [130.03] En un modelo que cuadra, el rendimiento neto es la diferencia entre ingresos y gastos. -/
theorem casilla03_esIngresosMenosGastos (m : Modelo130) (h : Cuadre130 m) :
    m.c03 = (m.c01 : Saldo) - (m.c02 : Saldo) := by
  exact h.1.1

/-- [130.04] En un modelo que cuadra, la cuota es el porcentaje sobre la parte positiva del rendimiento
neto. -/
theorem casilla04_esElPorcentajeDeLaCasilla03 (m : Modelo130) (h : Cuadre130 m) :
    m.c04 = aplicarPB (partePositiva m.c03) m.porcentaje := by
  exact h.1.2.1

/-- [130.05] En un modelo que cuadra, los pagos de los trimestres anteriores son los que salen de sus
casillas 07 y 16. -/
theorem casilla05_esLaDeLosTrimestresAnteriores (m : Modelo130) (h : Cuadre130 m) :
    m.c05 = casilla05 m.anteriores := by
  exact h.1.2.2.1

/-- [130.07] En un modelo que cuadra, la diferencia resta a la cuota los pagos anteriores y las
retenciones. -/
theorem casilla07_esLaCuotaMenosLosPagos (m : Modelo130) (h : Cuadre130 m) :
    m.c07 = (m.c04 : Saldo) - (m.c05 : Saldo) - (m.c06 : Saldo) := by
  exact h.1.2.2.2

/-- [130.13] En un modelo que cuadra, la minoración es la del cuadro del art. 110.3.c) según los
rendimientos netos del ejercicio anterior. -/
theorem casilla13_esLaMinoracion (m : Modelo130) (h : Cuadre130 m) :
    m.c13 = minoracionPorRendimientosNetos m.rendimientosAnioAnterior := by
  exact h.2.1.2.1

/-- [130.14] En un modelo que cuadra, el resultado de la casilla 14 es la 12 menos la minoración. -/
theorem casilla14_esLaDoceMenosLaMinoracion (m : Modelo130) (h : Cuadre130 m) :
    m.c14 = (m.c12 : Saldo) - (m.c13 : Saldo) := by
  exact h.2.1.2.2.1

/-- [130.15] En un modelo que cuadra, los negativos de los trimestres anteriores no superan la parte
positiva de la casilla 14. -/
theorem casilla15_noSuperaLaCasilla14 (m : Modelo130) (h : Cuadre130 m) :
    m.c15 ≤ partePositiva m.c14 := by
  exact h.2.1.2.2.2.1

/-- [130.17] En un modelo que cuadra, el resultado de la casilla 17 descuenta de la 14 los negativos
anteriores y la deducción por vivienda. -/
theorem casilla17_esLaCatorceMenosLoDeducible (m : Modelo130) (h : Cuadre130 m) :
    m.c17 = m.c14 - (m.c15 : Saldo) - (m.c16 : Saldo) := by
  exact h.2.1.2.2.2.2.1

/-- [130.19] En un modelo que cuadra, el total a ingresar es la casilla 17 menos lo ya ingresado en
autoliquidaciones anteriores. -/
theorem casilla19_esLaDiecisieteMenosLaDieciocho (m : Modelo130) (h : Cuadre130 m) :
    m.c19 = m.c17 - (m.c18 : Saldo) := by
  exact h.2.1.2.2.2.2.2

/-- [130.16] En un modelo que cuadra, la deducción por vivienda habitual no supera el tope de 660,14
euros por trimestre. -/
theorem casilla16_noSuperaElTope (m : Modelo130) (c : Criterios) (h : Cuadre130 m c) :
    m.c16 ≤ topeTrimestralDeLaVivienda := by
  rw [h.2.2]
  exact Nat.le_trans (elMinimoNoExcedeElPrimero _ _)
    (laDeduccionPorViviendaNoSuperaElTope c m.vivienda (partePositiva m.c03))

/-- [130.13] En un modelo que cuadra, la minoración del art. 110.3.c) no pasa de 100 euros. -/
theorem casilla13_noSuperaCienEuros (m : Modelo130) (h : Cuadre130 m) : m.c13 ≤ euros 100 := by
  rw [casilla13_esLaMinoracion m h]
  exact laMinoracionNoSuperaCienEuros _

/-- [130.19] En un modelo que cuadra, el total a ingresar no supera el resultado de la casilla 17: lo
ingresado en autoliquidaciones anteriores solo lo reduce. -/
theorem casilla19_noSuperaLaCasilla17 (m : Modelo130) (h : Cuadre130 m) : m.c19 ≤ m.c17 := by
  rw [casilla19_esLaDiecisieteMenosLaDieciocho m h]
  exact Int.sub_le_self m.c17 (Int.natCast_nonneg m.c18)

/-- [130.05] La casilla 05 nunca supera la suma de los resultados positivos de los trimestres
anteriores: lo único que puede restarle es la deducción por vivienda de esas autoliquidaciones. -/
theorem casilla05_noSuperaLaSumaDeLosPositivos (l : List (Saldo × Centimos)) :
    casilla05 l ≤ (l.map (fun x => partePositiva x.1)).sum := by
  unfold casilla05
  exact Nat.sub_le _ _

/-- [130.05] Sin deducciones por vivienda en los trimestres anteriores, la casilla 05 es la suma de los
resultados positivos y los negativos no cuentan. -/
theorem casilla05_sinViviendaEsLaSumaDeLosPositivos (l : List (Saldo × Centimos))
    (h : (l.map (fun x => x.2)).sum = 0) :
    casilla05 l = (l.map (fun x => partePositiva x.1)).sum := by
  unfold casilla05
  rw [h]
  exact Nat.sub_zero _

/-! ## Comprobaciones de los cuadres sobre casos concretos -/

/-- Un modelo 303 cerrado con las casillas 02, 05 y 08 puestas a mano en los tipos impresos cuadra. -/
example : cuadraModelo303
    { c01 := euros 1000, c03 := euros 40, c27 := euros 40, c46 := euros 40, c64 := euros 40,
      c66 := euros 40, c69 := euros 40, c71 := euros 40 } = true := by decide

/-- Y con un tipo del 5 por ciento en la casilla 02 no cuadra, porque el bloque es el del 4 por
ciento. -/
example : cuadraModelo303 { c01 := euros 1000, c02 := 500, c03 := euros 40, c27 := euros 40 } = false :=
  by decide

/-- Un modelo 130 con la casilla 13 del cuadro del art. 110.3.c) y las cuentas hechas a mano cuadra. -/
example : cuadraModelo130
    { c01 := euros 10000, c02 := euros 4000, c03 := euros 6000, c04 := euros 1200, c07 := euros 1200,
      c12 := euros 1200, c13 := euros 100, c14 := euros 1100, c17 := euros 1100, c19 := euros 1100,
      rendimientosAnioAnterior := euros 5000 } = true := by decide

/-- Y el mismo modelo con una casilla 19 que no es la 17 menos la 18 no cuadra. -/
example : cuadraModelo130
    { c01 := euros 10000, c02 := euros 4000, c03 := euros 6000, c04 := euros 1200, c07 := euros 1200,
      c12 := euros 1200, c13 := euros 100, c14 := euros 1100, c17 := euros 1100, c19 := euros 1000,
      rendimientosAnioAnterior := euros 5000 } = false := by decide

/-- La minoración de la casilla 13 y la deducción de la casilla 16 se comprueban con las funciones del
módulo del pago fraccionado: 100 euros por debajo de 9.000 y 600 por el 2 por ciento de 30.000. -/
example : minoracionPorRendimientosNetos (euros 9000) = euros 100 := by decide
example : deduccionPorViviendaHabitual {} viviendaHabitual (euros 30000) = euros 600 := by decide
example : deduccionPorViviendaHabitual {} viviendaHabitual (euros 100000) =
  topeTrimestralDeLaVivienda := by decide
example : deduccionPorViviendaHabitual {}
    { viviendaHabitual with rendimientosIntegrosPrevisibles := umbralDeRendimientosIntegros }
    (euros 30000) = 0 := by decide

end LeyEspanola.AEAT.CasillasModelo303Y130
