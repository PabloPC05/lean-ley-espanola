import LeyEspanola.IRPF.Tipos
import LeyEspanola.IRPF.ActividadesEconomicas
import LeyEspanola.IRPF.BaseImponibleYLiquidable
import LeyEspanola.IRPF.Minimos
import LeyEspanola.IRPF.CuotaYEscalas
import LeyEspanola.IRPF.Deducciones
import LeyEspanola.IRPF.PagosACuenta
import LeyEspanola.IRPF.ReglamentoIRPF

/-!
# IRPF: la liquidación anual de un autónomo, de extremo a extremo

Ley 35/2006, de 28 de noviembre, del Impuesto sobre la Renta de las Personas Físicas (LIRPF), texto
consolidado de `fuentes/es/BOE-A-2006-20764.md` (última actualización 25/11/2026), y su Reglamento
(Real Decreto 439/2007, RIRPF) en `fuentes/es/BOE-A-2007-6820.md`.

Este módulo no formaliza preceptos nuevos: encadena los que ya declaran `ActividadesEconomicas`,
`BaseImponibleYLiquidable`, `Minimos`, `CuotaYEscalas`, `Deducciones`, `PagosACuenta` y
`ReglamentoIRPF` en el flujo anual del contribuyente que ejerce una actividad económica, para
comprobar que los pasos que se alimentan unos a otros encajan. El flujo, en el orden del art. 15.2:

1. Ingresos íntegros de la actividad ([LIRPF 27.1]) y gastos deducibles ([LIRPF 28.1], [LIRPF 30.2]
   con sus cinco reglas especiales y la remisión reglamentaria de la [LIRPF 30.2.4.ª] a la
   [RIRPF 30.2.ª]): cuotas del RETA del titular, amortizaciones del inmovilizado afecto
   ([RIRPF 30.1.ª]), aportaciones a mutualidades alternativas al RETA con el tope de la cuota máxima
   por contingencias comunes, retribuciones y cesiones del cónyuge y los hijos menores, primas de
   seguro de enfermedad, suministros de la vivienda parcialmente afecta y manutención.
2. Modalidad de la estimación directa: normal o simplificada según el umbral de 600.000 euros de
   cifra de negocios del conjunto de actividades ([LIRPF 30.1]) y, por tanto, procedencia o no del
   gasto de difícil justificación —5 por ciento del rendimiento neto excluido ese concepto, con el
   tope conjunto de 2.000 euros ([LIRPF 30.2.4.ª], [RIRPF 30.2.ª])—, que cede ante la reducción de
   2.000 euros del art. 32.2.1.º cuando el contribuyente opta por ella ([RIRPF 30.2.ª, párrafo 2.º]).
3. Reducciones del art. 32 en su orden legal: la del 30 por ciento por rendimientos irregulares con
   base máxima de 300.000 euros ([LIRPF 32.1]), la del apartado 2 —2.000 euros más los adicionales
   del número 1.º, que son los de la letra a) y los de la discapacidad de la letra b), o, cuando no
   se cumplen los requisitos del número 2.º, la del número 3.º por rentas no exentas inferiores a
   12.000 euros ([LIRPF 32.2])— y la del 20 por ciento por inicio de actividad con base máxima de
   100.000 euros ([LIRPF 32.3]), con el saldo no negativo del [LIRPF 32.2.4.º].
4. Rentas del art. 45 al compartimento a) del art. 48 y rentas del ahorro al art. 49, bases
   imponibles del art. 47 y bases liquidables del art. 50 con las reducciones de los arts. 51, 53, 54 y
   55 y la disposición adicional undécima.
5. Mínimo personal y familiar del art. 56 con el del gravamen autonómico del art. 56.3.
6. Cuotas íntegras de los arts. 62 a 66 y 73 a 76, cuotas líquidas de los arts. 67 y 77 con las
   deducciones del art. 68, cuota líquida total del art. 79 y cuota diferencial con las retenciones
   y los pagos fraccionados del art. 79.e).

Para los pagos a cuenta:

* [LIRPF 101.5.a)] Retenciones sobre rendimientos de actividades profesionales: 15 por ciento con
  carácter general y 7 por ciento en los supuestos del art. 95.1 RIRPF (inicio de actividad y letras
  a) a d) del párrafo cuarto), con la comunicación al pagador que el Reglamento exige. Se toman de
  `PagosACuenta.retencionDeActividadesProfesionales`, que ya los formaliza.
* [LIRPF 101.11] Pagos fraccionados del modelo 130: se reciben como importe ya ingresado en el
  ejercicio (`pagosFraccionadosModelo130`), porque el pago fraccionado se autoliquida por trimestres
  sobre el rendimiento acumulado del propio modelo y su suma anual no se deduce del rendimiento anual
  de la actividad.

Ocho escenarios comprobados con `decide`: una arquitecta en estimación directa simplificada con gasto de
difícil justificación topado; un comercio en la modalidad normal con pérdidas; un autónomo con un único
cliente no vinculado que cumple los requisitos del art. 32.2.2.º; el mismo contribuyente en la modalidad
simplificada, donde el 5 por ciento del art. 30.2.4.ª y la reducción de 2.000 euros son alternativos y
sin optar por la reducción se queda sin ella porque las rentas no exentas superan los 12.000 euros del
número 3.º; unas rentas bajas del art. 32.2.3.º; un inicio de actividad del art. 32.3 en sus dos
períodos; un rendimiento irregular del art. 32.1; y un autónomo con pérdidas que las compensa con el
resto de sus rentas.

## No formalizado

- [LIRPF 30.2.4.ª] no formalizado: las «reglas especiales para la cuantificación de determinados gastos
  deducibles» son las que establezca el reglamento, y el RIRPF solo fija el 5 por ciento y el tope de
  2.000 euros (art. 30.2.ª); el resto de reglas de cuantificación es un parámetro. Se formaliza el
  porcentaje, el tope, su procedencia solo en la modalidad simplificada y la opción por la reducción del
  art. 32.2.1.º ([RIRPF 30.2.ª, párrafo 2.º]) que lo deja sin efecto.
- [LIRPF 32.2.2.º] no formalizado: el contenido de las obligaciones formales, de información, control y
  verificación se recibe como un juicio (`obligacionesFormalesCumplidas`), porque lo fijan el RIRPF y
  las órdenes que lo desarrollan y la LIRPF no lo enumera. Se formaliza el efecto de su incumplimiento,
  que es la pérdida de la reducción.
- [LIRPF 101.11] no formalizado: el pago fraccionado del modelo 130 se autoliquida por trimestres sobre
  el rendimiento acumulado del propio modelo y su importe anual no se deduce del rendimiento anual de
  la actividad; se recibe como dato ya ingresado.

## Simplificaciones

* Los importes van en céntimos y las operaciones porcentuales truncan, como en `LeyEspanola.IRPF.Tipos`
  y en los módulos que este encadena.
  Caso: el 5 por ciento de 40.000 euros son 2.000 exactos y toca el tope; el de 39.999 euros son
  1.999,95, que no lo alcanza.
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11, y LIRPF arts. 30.2.4.ª
  y 32 (BOE-A-2006-20764), que no fijan regla de redondeo.
* El resto de rentas del contribuyente entra en el flujo como saldos ya netos: `otrasRentasGenerales`
  para lo que el art. 45 manda al compartimento a) del art. 48 —trabajo, capital inmobiliario,
  capital mobiliario general e imputaciones de renta—, y `rendimientosDelAhorro` y
  `gananciasPorTransmision` para los dos compartimentos del art. 49. El flujo no vuelve a calificar ni
  a cuantificar esas rentas, que son de otros módulos.
  Caso: un autónomo con 22.000 euros de rendimiento de actividad y 8.000 de rendimientos del trabajo
  declara los 8.000 en `otrasRentasGenerales`; el flujo los suma al compartimento a) y no les aplica
  los gastos de la actividad.
  Fuente: LIRPF arts. 45, 47.2 y 48 (BOE-A-2006-20764), que clasifican las rentas por su origen.
* Las amortizaciones se cuantifican por el método lineal del art. 30.1.ª RIRPF en las dos modalidades,
  porque es la única tabla que el reglamento fija; en la modalidad normal el importe vendría de las
  tablas del Impuesto sobre Sociedades, a las que remite el art. 28.1, y el campo lo admite tal cual
  porque el flujo aplica la fórmula al coste y a los años que declara el contribuyente.
  Caso: un equipo de 12.000 euros amortizable en seis años da 2.000 euros anuales en las dos
  modalidades; con las tablas del Impuesto sobre Sociedades y un coeficiente del 25 por ciento daría
  3.000, y el contribuyente lo obtiene declarando cuatro años de vida útil.
  Fuente: LIRPF art. 28.1 (BOE-A-2006-20764) y RIRPF art. 30.1.ª (BOE-A-2007-6820).
* Las escalas autonómicas son parámetros: el art. 74.1.1.º remite a las que «hayan sido aprobadas por
  la Comunidad Autónoma» conforme a la Ley 22/2009 y la LIRPF no las fija. Los escenarios usan
  `CuotaYEscalas.escalaGeneralEstatal` como escala autonómica general, que es la única escala general
  que el texto consolidado fija, igual que los ejemplos de `CuotaYEscalas`; no es una afirmación
  sobre la escala de ninguna comunidad.
  Caso: el mismo contribuyente con `escalas := {}` da una cuota íntegra autonómica de cero y con
  `escalas := { general := escalaGeneralEstatal }`, una cuota positiva.
  Fuente: LIRPF art. 74.1.1.º (BOE-A-2006-20764) y Ley 22/2009, de 18 de diciembre, a la que remite.
* El supuesto de retención del art. 95.1 RIRPF y los datos del inicio de actividad del art. 32.3 LIRPF
  son dos campos independientes del mismo contribuyente, aunque la ley los conecte: quien inicia la
  actividad y lo comunica al pagador soporta el 7 por ciento y, además, puede reducir el 20 por ciento.
  El flujo no deduce uno del otro, porque la reducción es facultativa («podrán reducir») y el módulo que
  la formaliza la aplicaría a todos con su valor por defecto.
  Caso: el escenario `economicamenteDependiente` declara el 7 por ciento del inicio con
  `supuestoDeRetencion` y deja `inicioDeActividad` en `none`, de modo que el saldo de 22.000 euros que le
  queda tras la reducción de 2.000 no baja a los 17.600 del 20 por ciento; si el contribuyente lo
  ejercitara, sí.
  Fuente: LIRPF art. 32.3 (BOE-A-2006-20764): «podrán reducir en un 20 por ciento el rendimiento neto
  positivo declarado … en el primer período impositivo en que el mismo sea positivo», y RIRPF art. 95.1,
  párrafo 2.º (BOE-A-2007-6820): «en el caso de contribuyentes que inicien el ejercicio de actividades
  profesionales, el tipo de retención será del 7 por ciento».

## Interpretaciones

* Las cotizaciones del RETA del titular se computan como gasto deducible de la actividad. La LIRPF no
  las enumera: llegan por la remisión del art. 28.1 a las normas del Impuesto sobre Sociedades, que
  calculan la base imponible corrigiendo el resultado contable —donde la cuota está contabilizada como
  gasto de la actividad— y que exigen la debida correlación entre unos ingresos y otros gastos, y la
  exclusión del [LIRPF 30.2.1.ª] alcanza a las aportaciones a mutualidades de previsión social del propio
  empresario, no a la cuota del régimen especial de los trabajadores por cuenta propia.
  Caso: un autónomo con 60.000 euros de ingresos y 4.000 de cuotas del RETA: con este criterio el
  rendimiento neto antes de las reducciones es 56.000 euros menos el resto de gastos; si la cuota no
  se dedujera, la base imponible crecería en esos 4.000.
  Fuente: LIRPF art. 28.1 y 30.2.1.ª (BOE-A-2006-20764); Ley 27/2014, de 27 de noviembre, del Impuesto
  sobre Sociedades, arts. 10.3 y 11.1 (BOE-A-2014-12328); Manual práctico de Renta 2025 de la AEAT,
  capítulo 6, «Rendimientos de actividades económicas en estimación directa», gastos deducibles:
  cotizaciones a la Seguridad Social del autónomo.
* El gasto de difícil justificación se calcula sobre la parte positiva del rendimiento neto previo,
  excluido el concepto, y solo en la modalidad simplificada. El art. 30.2.4.ª lo encomienda al
  reglamento para esa modalidad y el RIRPF lo hace sobre «el rendimiento neto»; un rendimiento neto no
  positivo no da base al porcentaje.
  Caso: un autónomo en la simplificada con 20.000 euros de ingresos y 25.000 de gastos tiene un
  rendimiento neto previo de −5.000: el 5 por ciento daría −250, que el modelo no admite como gasto, y
  el gasto es 0.
  Fuente: LIRPF art. 30.2.4.ª y RIRPF art. 30.2.ª (BOE-A-2006-20764 y BOE-A-2007-6820): «el 5 por
  ciento del rendimiento neto».
* La reducción del art. 32.1 se calcula sobre el rendimiento irregular que declara el contribuyente y
  se acota por el rendimiento neto positivo de la actividad, porque la reducción no puede convertir en
  negativa una actividad que no lo era.
  Caso: 60.000 euros de rendimiento irregular en una actividad cuyo rendimiento neto es 90.000: la
  reducción es el 30 por ciento de 60.000, 18.000 euros, no el 30 por ciento de 90.000.
  Fuente: LIRPF art. 32.1 (BOE-A-2006-20764): «Los rendimientos netos con un período de generación
  superior a dos años ... se reducirán en un 30 por ciento».
* Los ingresos del período a efectos del [LIRPF 32.2.2.º.f)] son los de la actividad modelada más los
  que el contribuyente declare en `ingresosTotalesDelPeriodo`, y los sujetos a retención son los de la
  actividad más los que declare en `ingresosConRetencionDelPeriodo`: el 70 por ciento se mide sobre los
  ingresos del período y con el numerador del período, no solo sobre la actividad.
  Caso: 20.000 euros de la actividad con retención más 20.000 de rendimientos del capital mobiliario
  también con retención dan el 100 por ciento y el requisito se cumple; con el numerador de la sola
  actividad daría el 50 por ciento y se perderían los 2.000 euros de reducción. Se usan rentas del
  capital y no del trabajo porque la letra e) del mismo número 2.º exige no percibirlas.
  Fuente: LIRPF art. 32.2.2.º.f) (BOE-A-2006-20764): «Que al menos el 70 por ciento de los ingresos
  del período impositivo estén sujetos a retención o ingreso a cuenta».

## Fricción

Fricción: las deducciones de los apartados 2 a 5 del art. 68 se reparten entre la cuota íntegra estatal
y la autonómica, y cada módulo lo hace con una regla distinta para el céntimo impar.
`Deducciones.DeduccionesArt68.totalEstatal` resta del Estado `aplicarPB x 5000`, que es la mitad
truncada, de modo que a la comunidad le toca la mitad alzada; `CuotaYEscalas` trae el mismo reparto en
`mitadDeduccionesEstatal` y `mitadDeduccionesAutonomica`, pero con
`Criterios.centimoImparDeLaMitadAlEstado := true` por defecto, que da la mitad truncada a la comunidad
y la alzada al Estado, justo al revés. Encadenar los dos valores por defecto resta un céntimo de menos
y el contribuyente paga un céntimo de más. El flujo recibe la bifurcación en
`Criterios.centimoImparDelArt68ALaComunidad`, que por defecto cierra el reparto
(`elArt68SeRestaUnaSolaVez`); con `false` se pierde el céntimo (`elRepartoPorDefectoPierdeElCentimoImpar`).
Caso: 5 céntimos de base de donativos del art. 68.3. Con el reparto del flujo el Estado resta
`aplicarPB 5 5000 = 2` y la comunidad `(5 + 1) / 2 = 3`, y se deducen los 5; con el criterio por
defecto de `CuotaYEscalas` la comunidad resta 2 y solo se deducen 4.
Fuente: LIRPF arts. 67.1.a) y 77.1.a) (BOE-A-2006-20764): «El 50 por ciento del importe total de las
deducciones previstas en los apartados 2, 3, 4 y 5 del artículo 68»; el texto fija el porcentaje pero
no el redondeo del céntimo impar.

Fricción: la base liquidable general es un saldo con signo en el módulo que la calcula y un importe sin
signo en el módulo que grava. `BaseImponibleYLiquidable.BaseLiquidable.general` es un `Saldo`, porque
el art. 50.1 permite que la base imponible general sea negativa y que esa pérdida se compense en los
cuatro ejercicios siguientes; `CuotaYEscalas.BasesLiquidables.general` es un `Centimos`, porque los
arts. 63.1 y 74.1 solo aplican la escala a una base efectiva. El flujo pasa de una a otra con
`partePositiva`, y solo en el paso del gravamen: la pérdida sigue guardada en
`LiquidacionAutonomo.baseLiquidable`.
Caso: un autónomo en la modalidad normal con 20.000 euros de ingresos y 25.000 de gastos tiene una base
imponible general de −5.000; los arts. 63.1 y 74.1 la ven como 0 y el mínimo personal y familiar entero
pasa a la base del ahorro.
Fuente: LIRPF arts. 48, 50.1, 63.1.1.º y 74.1.1.º (BOE-A-2006-20764).

Fricción: la escala autonómica general llega vacía por defecto. `CuotaYEscalas.EscalasAutonomicas` se
declara con `general := []`, de modo que la cuota íntegra autonómica del art. 73 de un escenario que no
fije la escala es cero aunque la estatal sea positiva; el flujo no puede rellenarla porque el
art. 74.1.1.º remite a las escalas aprobadas por cada comunidad.
Caso: el escenario `profesionalSimplificada` con `escalas := {}` da una cuota íntegra autonómica de 0.
Fuente: LIRPF arts. 73 y 74.1.1.º (BOE-A-2006-20764) y Ley 22/2009, de 18 de diciembre; el art. 76 sí
fija la escala del ahorro y por eso `EscalasAutonomicas.ahorro` no viene vacía.

Fricción: el art. 32.2.2.º.a) declara la reducción de 2.000 euros incompatible con la regla 4.ª del
art. 30.2 —el gasto de difícil justificación—, que el art. 30.2.4.ª permite en la misma modalidad
simplificada. El RIRPF no resuelve el choque como prohibición sino como opción del contribuyente: el
porcentaje del 5 por ciento «no resultará de aplicación … cuando el contribuyente opte por la aplicación
de la reducción prevista en el artículo 26.1 de este Reglamento» (art. 30.2.ª, párrafo 2.º, que remite a
la reducción del art. 32.2.1.º de la Ley). `ActividadesEconomicas` lo resuelve en `cumpleRequisitoA` con
el campo `aplicaRegla4Art30_2`, que el flujo deriva del gasto efectivamente practicado, y el flujo
declara la opción en `DatosActividadEconomica.optaPorLaReduccion32_2`: en la simplificada se toma el 5
por ciento o los 2.000 euros, y optar por la reducción exige además cumplir los requisitos del número 2.º
del art. 32.2 ([RIRPF 26.1]).
Caso: 30.000 euros de ingresos y 6.000 de gastos, con rentas no exentas por encima de 12.000. Sin optar
por la reducción, el 5 por ciento da 1.200 euros de gasto, el rendimiento neto previo es 22.800 y la del
número 3.º no procede; optando por la reducción, el gasto de difícil justificación es 0, el rendimiento
neto previo es 24.000 y la reducción de 2.000 lo deja en 22.000, 800 euros menos.
Fuente: LIRPF art. 30.2.4.ª y art. 32.2.2.º.a) (BOE-A-2006-20764) y RIRPF art. 30.2.ª, párrafo 2.º
(BOE-A-2007-6820): «No obstante, no resultará de aplicación dicho porcentaje de deducción cuando el
contribuyente opte por la aplicación de la reducción prevista en el artículo 26.1 de este Reglamento».

## Laguna

Laguna: el art. 56.2 imputa el mínimo personal y familiar a las dos bases liquidables y no dice qué
ocurre con la parte que excede de las dos. `Minimos.parteSinBase` la mide y el flujo la expone en
`LiquidacionAutonomo.minimoSinBase`, pero no la traslada a ningún sitio: no reduce la cuota de los
ejercicios siguientes ni la de este, y el texto tampoco lo manda.
Caso: un autónomo con base liquidable general de 1.698 euros, base del ahorro de 1.000 y mínimo de
5.550: las dos cuotas íntegras son 0 y `minimoSinBase` es 2.852 euros, que no vuelven a aparecer en
ningún paso posterior.
Fuente: LIRPF art. 56.2 frente a los arts. 63.1.1.º y 74.1.1.º (BOE-A-2006-20764).

Laguna: el art. 32.2.4.º prohíbe que el saldo de las reducciones del apartado 2 sea negativo, pero no
dice qué ocurre con el exceso de la reducción cuando el rendimiento neto es menor, ni si ese exceso
puede aplicarse en el ejercicio siguiente. El flujo acota la reducción al rendimiento neto positivo, que
es la lectura que el texto permite, y pierde el exceso.
Caso: rendimiento neto de 1.500 euros y reducción de 2.000: se reducen 1.500 y los 500 restantes no
aparecen en ningún ejercicio posterior.
Fuente: LIRPF art. 32.2.4.º (BOE-A-2006-20764).

## Propuestas para el núcleo

El reparto del céntimo impar de la mitad de las deducciones de los apartados 2 a 5 del art. 68 lo
resuelven por su cuenta `Deducciones` y `CuotaYEscalas` con criterios opuestos. Debería vivir en
`Nucleo/` como una única función, para que la cuota líquida estatal y la autonómica no puedan discrepar.
Mientras no esté, este módulo lo fija en su `Criterios` y demuestra que con su valor por defecto el
art. 68 se resta una sola vez.
-/

namespace LeyEspanola.IRPF.LiquidacionAutonomo

open LeyEspanola.IRPF

/-! ## Criterios interpretativos del encadenamiento -/

/-- Bifurcaciones interpretativas que el encadenamiento de los módulos deja abiertas. No son criterios
nuevos sobre el texto: son desacuerdos entre dos módulos sobre el mismo precepto, que el flujo ha de
resolver para poder sumar las dos cuotas, y los criterios de los módulos que el flujo hereda. -/
structure Criterios where
  /-- Reparto del céntimo impar de la mitad de las deducciones de los apartados 2 a 5 del art. 68 entre
  las cuotas íntegras estatal y autonómica (arts. 67.1.a) y 77.1.a). `true` = la comunidad resta la
  mitad redondeada al alza, que es el complemento exacto de la mitad truncada que le da al Estado
  `Deducciones.DeduccionesArt68.totalEstatal` (lectura adoptada por el flujo); `false` = se usa el
  criterio por defecto de `CuotaYEscalas`, que también da la mitad truncada a la comunidad y deja un
  céntimo sin deducir.
  Caso: 5 céntimos de base de donativos del art. 68.3. Con `true` se deducen los 5 (Estado 2, comunidad
  3); con `false` se deducen 4 (Estado 2, comunidad 2).
  Fuente: LIRPF arts. 67.1.a) y 77.1.a) (BOE-A-2006-20764): «El 50 por ciento del importe total de las
  deducciones previstas en los apartados 2, 3, 4 y 5 del artículo 68». -/
  centimoImparDelArt68ALaComunidad : Bool := true
  /-- Criterios del módulo de actividades económicas que el flujo hereda al cuantificar las reglas
  especiales del art. 30.2: manutención con o sin desplazamiento, retribución familiar por encima del
  valor de mercado y acumulación de los adicionales del art. 32.2.1.º. El flujo no los reinterpreta: los
  pasa tal cual, de modo que la bifurcación se decide una sola vez en el módulo que formaliza el
  precepto.
  Caso: con `acumulaAdicionales32_2 := false`, un autónomo con rendimiento neto de 10.000 euros y
  discapacidad del 33 por ciento deduce 6.498 euros de adicional en lugar de 9.998.
  Fuente: LIRPF art. 32.2.1.º (BOE-A-2006-20764): «Adicionalmente, el rendimiento neto de estas
  actividades económicas se minorará en las siguientes cuantías: a) ... b) ...». -/
  criteriosDeActividades : ActividadesEconomicas.Criterios := {}

/-- [LIRPF 67.1.a)] [LIRPF 77.1.a)] Criterios del gravamen autonómico que corresponden a los del flujo:
la comunidad resta la mitad alzada del art. 68 justo cuando el flujo le da el céntimo impar. -/
def criteriosAutonomicos (c : Criterios := {}) : CuotaYEscalas.Criterios :=
  { centimoImparDeLaMitadAlEstado := !c.centimoImparDelArt68ALaComunidad }

/-! ## Auxiliares aritméticos -/

/-- Un saldo no positivo tiene parte positiva nula: es la truncación que el flujo hace al pasar de la
base liquidable general al gravamen de los arts. 63.1.1.º y 74.1.1.º. -/
theorem partePositiva_de_noPositivo {s : Saldo} (h : s ≤ 0) : partePositiva s = 0 :=
  Int.toNat_of_nonpos h

/-- [RIRPF 30.2.ª] [LIRPF 30.2.4.ª] El 5 por ciento del reglamento y el 5 por ciento que aplica el
módulo de actividades económicas son el mismo porcentaje, expresado en puntos básicos el uno y en
tanto por ciento entero el otro. -/
theorem elCincoPorCientoEsElMismoPorcentaje (x : Centimos) :
    ActividadesEconomicas.provisionesYDificilJustificacion .estimacionDirectaSimplificada x =
      Reglamento.gastosDeDificilJustificacion x := by
  have hdiv : x * 500 / 10000 = x * 5 / 100 := by
    rw [show (500 : Nat) = 5 * 100 from rfl, show (10000 : Nat) = 100 * 100 from rfl,
      ← Nat.mul_assoc]
    exact Nat.mul_div_mul_right (m := 100) (x * 5) 100 (by decide)
  simp only [ActividadesEconomicas.provisionesYDificilJustificacion,
    ActividadesEconomicas.porcentajeDificilJustificacion,
    ActividadesEconomicas.topeProvisionesYDificilJustificacion,
    Reglamento.gastosDeDificilJustificacion, Reglamento.porcentajeGastosDificilJustificacion,
    Reglamento.limiteGastosDificilJustificacion, aplicarPorcentaje, aplicarPB, hdiv]
  rw [ite_eq_right (by decide : ¬ ((false : Bool) = true))]

/-! ## Los gastos deducibles de la actividad: arts. 28.1 y 30.2 -/

/-- [RIRPF 30.1.ª] [LIRPF 28.1] Elemento del inmovilizado material afecto a la actividad, con su coste de
adquisición y los años de vida útil de la tabla de amortización simplificada. -/
structure AmortizacionDeElemento where
  /-- Coste de adquisición del elemento afecto. -/
  costeDeAdquisicion : Centimos := 0
  /-- Años de vida útil del elemento. -/
  aniosDeVidaUtil : Nat := 0
  deriving Repr, DecidableEq

/-- [RIRPF 30.1.ª] Amortización lineal anual del elemento: el coste repartido entre los años de vida
útil. -/
def AmortizacionDeElemento.importe (a : AmortizacionDeElemento) : Centimos :=
  Reglamento.amortizacionLineal a.costeDeAdquisicion a.aniosDeVidaUtil

/-- [LIRPF 30.2.5.ª.b)] Suministros de la vivienda habitual parcialmente afecta a la actividad, con la
proporción de metros cuadrados o el porcentaje probado. -/
structure SuministrosDeVivienda where
  /-- Vivienda parcialmente afecta y su proporción. -/
  vivienda : ActividadesEconomicas.ViviendaParcialmenteAfecta := {}
  /-- Importe satisfecho por agua, gas, electricidad, telefonía e Internet. -/
  importe : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 30.2.5.ª.b)] Suministros deducibles: el importe satisfecho por el porcentaje del 30 por
ciento aplicado a la proporción de metros cuadrados. -/
def SuministrosDeVivienda.deducible (s : SuministrosDeVivienda) : Centimos :=
  ActividadesEconomicas.gastosSuministros s.vivienda s.importe

/-- [LIRPF 28.1] [LIRPF 30.2] Gastos deducibles de la actividad económica: las cuotas del RETA del
titular y las amortizaciones del inmovilizado afecto, que el flujo recibe como gastos necesarios, y las
reglas especiales del apartado 2 del art. 30, cada una con la función que la formaliza en
`ActividadesEconomicas`. -/
structure GastosActividad where
  /-- [LIRPF 28.1] Cotizaciones del titular al régimen especial de la Seguridad Social de los
  trabajadores por cuenta propia o autónomos (RETA). -/
  cuotasRETA : Centimos := 0
  /-- [LIRPF 28.1] [RIRPF 30.1.ª] Amortizaciones de los elementos del inmovilizado afectos. -/
  amortizaciones : List AmortizacionDeElemento := []
  /-- [LIRPF 28.1] Demás gastos necesarios para la obtención de los ingresos, ya cuantificados. -/
  otrosGastosNecesarios : Centimos := 0
  /-- [LIRPF 30.2.1.ª] Aportaciones a mutualidades de previsión social que actúan como alternativa al
  RETA. -/
  mutualidades : List ActividadesEconomicas.AportacionMutualidad := []
  /-- [LIRPF 30.2.2.ª] Retribuciones estipuladas con el cónyuge o los hijos menores. -/
  retribucionesFamiliares : List ActividadesEconomicas.RetribucionFamiliar := []
  /-- [LIRPF 30.2.3.ª] Cesiones de bienes o derechos del cónyuge o de los hijos menores. -/
  cesionesFamiliares : List ActividadesEconomicas.CesionFamiliar := []
  /-- [LIRPF 30.2.5.ª.a)] Primas de seguro de enfermedad. -/
  primasDeSeguroDeEnfermedad : List ActividadesEconomicas.PrimaSeguroEnfermedad := []
  /-- [LIRPF 30.2.5.ª.b)] Suministros de la vivienda parcialmente afecta. -/
  suministrosDeLaVivienda : List SuministrosDeVivienda := []
  /-- [LIRPF 30.2.5.ª.c)] Gastos de manutención del propio contribuyente. -/
  manutencion : List ActividadesEconomicas.GastoManutencion := []
  deriving Repr, DecidableEq

/-- [LIRPF 28.1] [LIRPF 30.2] Total de los gastos deducibles de la actividad: la suma de los gastos
necesarios y de las cinco reglas especiales del art. 30.2, cada una cuantificada por la función del
módulo de actividades económicas que la formaliza. -/
def GastosActividad.total (c : ActividadesEconomicas.Criterios) (g : GastosActividad) : Centimos :=
  g.cuotasRETA
    + (g.amortizaciones.map AmortizacionDeElemento.importe).sum
    + g.otrosGastosNecesarios
    + (g.mutualidades.map ActividadesEconomicas.gastoAportacionMutualidad).sum
    + (g.retribucionesFamiliares.map (ActividadesEconomicas.gastoRetribucionFamiliar c)).sum
    + (g.cesionesFamiliares.map ActividadesEconomicas.gastoCesionFamiliar).sum
    + (g.primasDeSeguroDeEnfermedad.map ActividadesEconomicas.gastoPrimaSeguro).sum
    + (g.suministrosDeLaVivienda.map SuministrosDeVivienda.deducible).sum
    + (g.manutencion.map (ActividadesEconomicas.gastoManutencion c)).sum

/-! ## Los datos del contribuyente que ejerce la actividad -/

/-- Datos de la liquidación anual de un contribuyente con una actividad económica: los de la actividad
(ingresos, gastos, modalidad, supuestos de las reducciones del art. 32 y pagos a cuenta) y los del
resto de su renta y de las circunstancias que el flujo necesita para llegar a la cuota diferencial.
Cada campo es una entrada de un módulo anterior; el flujo solo los conecta. -/
structure DatosActividadEconomica where
  /-- [LIRPF 27.1] Ingresos íntegros de la actividad, sin excluir los que están sujetos a retención. -/
  ingresosIntegros : Centimos := 0
  /-- [LIRPF 28.1] [LIRPF 30.2] Gastos deducibles de la actividad. -/
  gastos : GastosActividad := {}
  /-- [RIRPF 30.2.ª] [RIRPF 26.1] El contribuyente opta por la reducción del art. 32.2.1.º: el porcentaje
  del 5 por ciento que cuantifica el conjunto de provisiones deducibles y gastos de difícil justificación
  no se aplica, de modo que la reducción de 2.000 euros queda disponible en la modalidad simplificada.
  `false` = se practica el gasto de difícil justificación y la reducción del número 2.º es incompatible
  con él. -/
  optaPorLaReduccion32_2 : Bool := false
  /-- [LIRPF 30.1] Cifra de negocios del conjunto de actividades en el año inmediato anterior y
  renuncia a la modalidad simplificada, de los que sale la modalidad. -/
  datosDeLaModalidad : ActividadesEconomicas.DatosModalidadDirecta := {}
  /-- [LIRPF 32.1] Rendimiento con período de generación superior a dos años o notoriamente irregular. -/
  rendimientoIrregular : ActividadesEconomicas.RendimientoIrregular := {}
  /-- [LIRPF 32.2.2.º] Requisitos del número 2.º que dependen de hechos del contribuyente: cliente
  único no vinculado, condición de autónomo económicamente dependiente, obligaciones formales, rentas
  del trabajo y actividad en entidades en atribución. El flujo completa los que se deducen de los
  demás datos. -/
  supuesto32_2 : ActividadesEconomicas.SupuestoReduccion32_2 := {}
  /-- [LIRPF 32.2.1.º.b)] Grado de discapacidad acreditado por el contribuyente. -/
  discapacidadDelContribuyente : GradoDiscapacidad := .ninguna
  /-- [LIRPF 32.2.1.º.b)] Acredita necesitar ayuda de terceras personas o movilidad reducida. -/
  necesitaAyudaOMovilidadReducida : Bool := false
  /-- [LIRPF 32.2.1.º.a)] Rentas del período, excluidas las exentas, distintas de las de actividades
  económicas. -/
  otrasRentasNoExentasDistintas : Centimos := 0
  /-- [LIRPF 32.2.3.º] Reducción del art. 20 aplicada a los rendimientos del trabajo, con la que la del
  número 3.º comparte el límite conjunto de 3.700 euros. -/
  reduccionPorRendimientosDelTrabajo : Centimos := 0
  /-- [LIRPF 32.3] Datos del inicio de actividad: actividades previas, período del primer rendimiento
  positivo y procedencia de los ingresos. `none` = el contribuyente no aplica la reducción en el período,
  porque no inicia actividad o porque, iniciándola, no la ejercita: el precepto dice «podrán reducir», y
  el campo separa ese dato del supuesto de retención del art. 95.1 RIRPF, que se declara en
  `supuestoDeRetencion`. El módulo del art. 32.3 tiene por defecto el año 0 como primer período positivo y
  con ese valor la aplicaría a todos. -/
  inicioDeActividad : Option ActividadesEconomicas.InicioDeActividad := none
  /-- [LIRPF 101.5.a)] [LIRPF 32.2.2.º.f)] Ingresos de la actividad sujetos a retención o ingreso a
  cuenta. -/
  ingresosConRetencion : Centimos := 0
  /-- [LIRPF 101.5.a)] Supuesto de retención de los rendimientos de actividades profesionales, del que
  sale el tipo del 15 o del 7 por ciento. -/
  supuestoDeRetencion : PagosACuenta.SupuestoProfesional := .general
  /-- [LIRPF 101.11] Pagos fraccionados del modelo 130 efectivamente ingresados en el ejercicio. -/
  pagosFraccionadosModelo130 : Centimos := 0
  /-- [LIRPF 45] [LIRPF 47.2] [LIRPF 48.a)] Saldo de las rentas del art. 45 distintas de la actividad
  —trabajo, capital inmobiliario, capital mobiliario general e imputaciones de renta—, ya netas, que se
  integran en el compartimento a) del art. 48. -/
  otrasRentasGenerales : Saldo := 0
  /-- [LIRPF 48.b)] Ganancias y pérdidas patrimoniales no derivadas de transmisiones. -/
  gananciasNoDerivadasDeTransmision : Saldo := 0
  /-- [LIRPF 49.1.a)] Rendimientos del capital mobiliario del ahorro, ya netos. -/
  rendimientosDelAhorro : Saldo := 0
  /-- [LIRPF 49.1.b)] Ganancias y pérdidas patrimoniales derivadas de transmisiones. -/
  gananciasPorTransmision : Saldo := 0
  /-- [LIRPF 50.1] Reducciones de la base imponible general, en el orden de los arts. 51, 53, 54 y 55 y
  la disposición adicional undécima: el art. 52 es el límite conjunto de los sistemas de previsión
  social y no una reducción aparte. -/
  reducciones : BaseImponibleYLiquidable.Reducciones := {}
  /-- [LIRPF 56] [LIRPF 57] [LIRPF 58] [LIRPF 59] [LIRPF 60] Circunstancias que fijan el mínimo
  personal y familiar, incluido el ajuste autonómico del art. 56.3. -/
  circunstancias : Minimos.Circunstancias := {}
  /-- [LIRPF 74.1.1.º] [LIRPF 76] Escalas del gravamen autonómico. -/
  escalas : CuotaYEscalas.EscalasAutonomicas := {}
  /-- [LIRPF 68] Deducciones de la cuota íntegra con el reparto del art. 67.1. -/
  deduccionesArt68 : Deducciones.DeduccionesArt68 := {}
  /-- [LIRPF 77.1.b)] Deducciones establecidas por la comunidad autónoma. -/
  deduccionesDeLaComunidad : Centimos := 0
  /-- [LIRPF 79] Pagos a cuenta distintos de los de esta actividad, que el flujo añade a los suyos. -/
  otrosPagosACuenta : CuotaYEscalas.MinoracionesCuotaDiferencial := {}
  /-- [LIRPF 32.2.2.º.f)] Ingresos del período impositivo distintos de los de la actividad modelada,
  que se suman a los de la actividad para medir el 70 por ciento del requisito de la letra f). Es un dato
  declarativo y no se deduce de los campos de renta del resto del registro, que son netos y de otra
  magnitud. -/
  ingresosTotalesDelPeriodo : Centimos := 0
  /-- [LIRPF 32.2.2.º.f)] De esos ingresos del período ajenos a la actividad, los que están sujetos a
  retención o ingreso a cuenta: la letra f) mide el 70 por ciento sobre todos los ingresos del período,
  también en el numerador. -/
  ingresosConRetencionDelPeriodo : Centimos := 0

/-! ## El rendimiento neto de la actividad: arts. 27 a 32 -/

/-- [LIRPF 30.1] Modalidad de la estimación directa: la simplificada cuando la cifra de negocios del
conjunto de actividades en el año inmediato anterior no supera los 600.000 euros, salvo renuncia, y la
normal en otro caso. -/
def modalidad (d : DatosActividadEconomica) : ActividadesEconomicas.MetodoDeterminacion :=
  if ActividadesEconomicas.procedeSimplificada d.datosDeLaModalidad
  then .estimacionDirectaSimplificada
  else .estimacionDirectaNormal

/-- [LIRPF 28.1] [LIRPF 30.2] Gastos deducibles de la actividad, con los criterios del módulo de
actividades económicas. -/
def gastosDeducibles (d : DatosActividadEconomica) (c : Criterios := {}) : Centimos :=
  d.gastos.total c.criteriosDeActividades

/-- [LIRPF 28.1] Rendimiento neto antes de las reglas especiales del apartado 2 del art. 30: los
ingresos íntegros menos los gastos deducibles, con signo. -/
def rendimientoNetoAntesDeDificilJustificacion (d : DatosActividadEconomica)
    (c : Criterios := {}) : Saldo :=
  (d.ingresosIntegros : Saldo) - (gastosDeducibles d c : Saldo)

/-- [LIRPF 30.2.4.ª] Base del gasto de difícil justificación: la parte positiva del rendimiento neto
excluido el concepto. -/
def baseDificilJustificacion (d : DatosActividadEconomica) (c : Criterios := {}) : Centimos :=
  partePositiva (rendimientoNetoAntesDeDificilJustificacion d c)

/-- [LIRPF 30.2.4.ª] [RIRPF 30.2.ª] Gasto de difícil justificación: el 5 por ciento del rendimiento neto
excluido el concepto, con el tope conjunto de 2.000 euros, solo en la modalidad simplificada y no cuando
el contribuyente opta por la reducción del art. 32.2.1.º, que el reglamento declara alternativa a ese
porcentaje. -/
def gastoDificilJustificacion (d : DatosActividadEconomica) (c : Criterios := {}) : Centimos :=
  if modalidad d = .estimacionDirectaSimplificada then
    Reglamento.gastosDeDificilJustificacion (baseDificilJustificacion d c) d.optaPorLaReduccion32_2
  else 0

/-- [LIRPF 28.1] [LIRPF 30.2] Rendimiento neto de la actividad antes de las reducciones del art. 32, con
el gasto de difícil justificación ya practicado. -/
def rendimientoNetoPrevio (d : DatosActividadEconomica) (c : Criterios := {}) : Saldo :=
  rendimientoNetoAntesDeDificilJustificacion d c - (gastoDificilJustificacion d c : Saldo)

/-- [LIRPF 32.1] Base de las reducciones del art. 32: el rendimiento neto de la actividad cuando es
positivo. -/
def rendimientoNetoPositivo (d : DatosActividadEconomica) (c : Criterios := {}) : Centimos :=
  partePositiva (rendimientoNetoPrevio d c)

/-- [LIRPF 32.1] Reducción del 30 por ciento de los rendimientos con período de generación superior a
dos años o notoriamente irregulares, con base máxima de 300.000 euros, acotada por el rendimiento neto
positivo de la actividad. -/
def reduccionDel32Uno (d : DatosActividadEconomica) (c : Criterios := {}) : Centimos :=
  minCentimos (ActividadesEconomicas.reduccion32_1 d.rendimientoIrregular)
    (rendimientoNetoPositivo d c)

/-- [LIRPF 30.2.4.ª] [LIRPF 32.2.2.º] Supuesto del número 2.º del art. 32 con los datos del
contribuyente: el método es la modalidad del art. 30.1, la regla 4.ª del art. 30.2 está aplicada cuando
el gasto de difícil justificación es positivo, los gastos y los rendimientos íntegros declarados son
los de la actividad y los ingresos son los del período. Los gastos de la letra c) son los del art. 28.1
y el art. 30.2 sin el gasto de difícil justificación, que en la modalidad simplificada ya excluye la
letra a) del mismo número. -/
def supuestoDel32Dos (d : DatosActividadEconomica) (c : Criterios := {}) :
    ActividadesEconomicas.SupuestoReduccion32_2 :=
  { d.supuesto32_2 with
    metodo := modalidad d
    aplicaRegla4Art30_2 := decide (0 < gastoDificilJustificacion d c)
    gastosDeducibles := gastosDeducibles d c
    rendimientosIntegrosDeclarados := d.ingresosIntegros
    ingresosConRetencion := d.ingresosConRetencion + d.ingresosConRetencionDelPeriodo
    ingresosTotales := d.ingresosIntegros + d.ingresosTotalesDelPeriodo }

/-- [LIRPF 32.2.2.º.f)] Los dos lados del cociente del 70 por ciento son los del período impositivo: el
numerador suma los ingresos con retención de la actividad y los del resto del período y el denominador
los ingresos íntegros de la actividad y los del resto del período. -/
theorem elCocienteDeLaLetraFEsElDelPeriodo (d : DatosActividadEconomica) (c : Criterios) :
    (supuestoDel32Dos d c).ingresosConRetencion =
        d.ingresosConRetencion + d.ingresosConRetencionDelPeriodo ∧
      (supuestoDel32Dos d c).ingresosTotales =
        d.ingresosIntegros + d.ingresosTotalesDelPeriodo :=
  ⟨rfl, rfl⟩

/-- [LIRPF 32.2.1.º] Datos de los adicionales del número 1.º: el rendimiento neto de la actividad es el
que el flujo ha calculado, no un importe declarado aparte. -/
def datosDel32Dos (d : DatosActividadEconomica) (c : Criterios := {}) :
    ActividadesEconomicas.DatosReduccion32_2 :=
  { rendimientoNetoAE := rendimientoNetoPositivo d c
    otrasRentasNoExentasDistintas := d.otrasRentasNoExentasDistintas
    discapacidad := d.discapacidadDelContribuyente
    necesitaAyudaOMovilidadReducida := d.necesitaAyudaOMovilidadReducida }

/-- [LIRPF 32.2.3.º] Rentas no exentas del período, incluidas las de la propia actividad.

Interpretación: por «rentas» se toma el rendimiento neto de la actividad y las rentas netas del
contribuyente en las demás fuentes, no los ingresos íntegros, porque el precepto mide el límite de la
reducción que se practica sobre el neto.
Caso: un autónomo con 20.000 euros de ingresos y 12.000 de gastos tiene 8.000 de rentas y entra en el
número 3.º; medido por los ingresos íntegros, 20.000, se quedaría fuera.
Fuente: LIRPF art. 32.2.3.º (BOE-A-2006-20764): «los contribuyentes con rentas no exentas inferiores a
12.000 euros, incluidas las de la propia actividad económica, podrán reducir el rendimiento neto de las
actividades económicas». -/
def rentasNoExentas (d : DatosActividadEconomica) (c : Criterios := {}) : Centimos :=
  rendimientoNetoPositivo d c + d.otrasRentasNoExentasDistintas

/-- [LIRPF 32.2] Reducción del apartado 2: la de 2.000 euros con sus adicionales cuando se cumplen los
requisitos del número 2.º y, si no, la del número 3.º por rentas no exentas inferiores a 12.000 euros,
sin que el saldo pueda resultar negativo ni comerse lo que ya redujo el apartado 1. -/
def reduccionDel32Dos (d : DatosActividadEconomica) (c : Criterios := {}) : Centimos :=
  minCentimos
    (ActividadesEconomicas.reduccion32_2 c.criteriosDeActividades (supuestoDel32Dos d c)
      (datosDel32Dos d c) (rentasNoExentas d c) d.reduccionPorRendimientosDelTrabajo)
    (rendimientoNetoPositivo d c - reduccionDel32Uno d c)

/-- [LIRPF 32.3] Reducción del 20 por ciento del rendimiento neto positivo minorado en las reducciones
de los apartados 1 y 2, con base máxima de 100.000 euros, en el primer período positivo y el siguiente,
con las exclusiones del precepto, y solo si el contribuyente declara el inicio de actividad. -/
def reduccionDel32Tres (d : DatosActividadEconomica) (c : Criterios := {}) : Centimos :=
  match d.inicioDeActividad with
  | none => 0
  | some i =>
    ActividadesEconomicas.reduccion32_3 { i with metodo := modalidad d }
      (rendimientoNetoPositivo d c) (reduccionDel32Uno d c + reduccionDel32Dos d c)

/-- [LIRPF 32] Reducciones del art. 32 acumuladas en el orden de sus apartados: 1, 2 y 3. -/
def reduccionesDelArt32 (d : DatosActividadEconomica) (c : Criterios := {}) : Centimos :=
  ActividadesEconomicas.reduccionTotal (reduccionDel32Uno d c) (reduccionDel32Dos d c)
    (reduccionDel32Tres d c)

/-- [LIRPF 27.1] [LIRPF 28.1] [LIRPF 32] Rendimiento neto de la actividad tras las reducciones del
art. 32, con signo: es la renta que el art. 45 manda integrar en la base imponible general. -/
def rendimientoNetoActividad (d : DatosActividadEconomica) (c : Criterios := {}) : Saldo :=
  rendimientoNetoPrevio d c - (reduccionesDelArt32 d c : Saldo)

/-- [LIRPF 30.1] La actividad se determina por la modalidad simplificada de la estimación directa. -/
def EnLaSimplificada (d : DatosActividadEconomica) : Prop :=
  modalidad d = ActividadesEconomicas.MetodoDeterminacion.estimacionDirectaSimplificada

instance (d : DatosActividadEconomica) : Decidable (EnLaSimplificada d) :=
  inferInstanceAs (Decidable (modalidad d = _))

/-- [LIRPF 30.2.4.ª] La actividad practica gasto de difícil justificación, que solo puede ser positivo en
la modalidad simplificada. -/
def PracticaDificilJustificacion (d : DatosActividadEconomica) (c : Criterios := {}) : Prop :=
  0 < gastoDificilJustificacion d c

instance (d : DatosActividadEconomica) (c : Criterios) : Decidable (PracticaDificilJustificacion d c) :=
  inferInstanceAs (Decidable (0 < gastoDificilJustificacion d c))

/-- [LIRPF 32] La actividad obtiene un rendimiento neto positivo y, por tanto, admite las reducciones del
art. 32. -/
def ConRendimientoPositivo (d : DatosActividadEconomica) (c : Criterios := {}) : Prop :=
  0 < rendimientoNetoPositivo d c

instance (d : DatosActividadEconomica) (c : Criterios) : Decidable (ConRendimientoPositivo d c) :=
  inferInstanceAs (Decidable (0 < rendimientoNetoPositivo d c))

/-! ## Los pagos a cuenta de la actividad: arts. 101 -/

/-- [LIRPF 101.5.a)] Tipo de retención de los rendimientos de actividades profesionales: el 15 por
ciento general o el 7 por ciento de los supuestos del art. 95.1 RIRPF. -/
def tipoDeRetencion (d : DatosActividadEconomica) : PuntosBasicos :=
  PagosACuenta.retencionDeActividadesProfesionales d.supuestoDeRetencion

/-- [LIRPF 101.5.a)] Retención practicada sobre los ingresos de la actividad sujetos a retención. -/
def retencionesProfesionales (d : DatosActividadEconomica) : Centimos :=
  aplicarPB d.ingresosConRetencion (tipoDeRetencion d)

/-- [LIRPF 79.e)] Pagos a cuenta que minoran la cuota líquida total: las retenciones de la actividad,
los pagos fraccionados del modelo 130 ingresados y los que el contribuyente traiga ya cuantificados. -/
def pagosACuenta (d : DatosActividadEconomica) : CuotaYEscalas.MinoracionesCuotaDiferencial :=
  { d.otrosPagosACuenta with
    retencionesEIngresosACuenta :=
      d.otrosPagosACuenta.retencionesEIngresosACuenta + retencionesProfesionales d
    pagosFraccionados :=
      d.otrosPagosACuenta.pagosFraccionados + d.pagosFraccionadosModelo130 }

/-! ## Base imponible, base liquidable y mínimos: arts. 47 a 61 -/

/-- [LIRPF 45] [LIRPF 47.2] [LIRPF 48] Saldos generales: en el compartimento a) el rendimiento de la
actividad y las demás rentas del art. 45, y en el b) las ganancias y pérdidas patrimoniales no
derivadas de transmisiones. El art. 48.a) integra el compartimento a) sin limitación alguna y solo
después compensa el saldo negativo del b) hasta el 25 por ciento de su saldo positivo. -/
def saldosGenerales (d : DatosActividadEconomica) (c : Criterios := {}) :
    BaseImponibleYLiquidable.SaldosGenerales :=
  { compartimentoA := rendimientoNetoActividad d c + d.otrasRentasGenerales
    compartimentoB := d.gananciasNoDerivadasDeTransmision }

/-- [LIRPF 49.1] Saldos del ahorro: los rendimientos del capital mobiliario del ahorro en el
compartimento a) y las ganancias y pérdidas por transmisión en el b). -/
def saldosAhorro (d : DatosActividadEconomica) : BaseImponibleYLiquidable.SaldosAhorro :=
  { rendimientosCapitalMobiliario := d.rendimientosDelAhorro
    gananciasPerdidasTransmision := d.gananciasPorTransmision }

/-- [LIRPF 47.1] [LIRPF 48] [LIRPF 49] Base imponible, con la compensación del 25 por ciento del art. 48
y la cruzada del art. 49.1 ya practicadas. -/
def baseImponible (d : DatosActividadEconomica) (c : Criterios := {}) :
    BaseImponibleYLiquidable.BaseImponible :=
  { general := (saldosGenerales d c).baseImponibleGeneral
    ahorro := (saldosAhorro d).baseImponible }

/-- [LIRPF 50.1] [LIRPF 50.2] Base liquidable, con las reducciones de los arts. 51, 53, 54 y 55 y la
disposición adicional undécima en su orden y el remanente del art. 55 que pasa a la base del ahorro. -/
def baseLiquidable (d : DatosActividadEconomica) (c : Criterios := {}) :
    BaseImponibleYLiquidable.BaseLiquidable :=
  BaseImponibleYLiquidable.baseLiquidable (baseImponible d c).general (baseImponible d c).ahorro
    d.reducciones

/-- [LIRPF 56.1] Mínimo personal y familiar del contribuyente. -/
def minimo (d : DatosActividadEconomica) : Centimos :=
  Minimos.minimoPersonalYFamiliar d.circunstancias

/-- [LIRPF 56.3] Mínimo personal y familiar del gravamen autonómico, con el ajuste de la comunidad. -/
def minimoAutonomico (d : DatosActividadEconomica) : Centimos :=
  Minimos.minimoPersonalYFamiliarAutonomico d.circunstancias

/-- Parte del mínimo personal y familiar que no encuentra base liquidable a la que imputarse, con la
medida del art. 56.2 que declara `Minimos.parteSinBase`. -/
def minimoSinBase (d : DatosActividadEconomica) (c : Criterios := {}) : Centimos :=
  Minimos.parteSinBase (partePositiva (baseLiquidable d c).general) (baseLiquidable d c).ahorro
    (minimo d)

/-- [LIRPF 62] [LIRPF 73] Bases liquidables en los tipos que piden los arts. 63.1, 66.1, 74.1 y 76: la
general como importe no negativo y la del ahorro tal cual. -/
def bases (d : DatosActividadEconomica) (c : Criterios := {}) : CuotaYEscalas.BasesLiquidables :=
  { general := partePositiva (baseLiquidable d c).general
    ahorro := (baseLiquidable d c).ahorro }

/-! ## Cuota íntegra, cuota líquida y cuota diferencial: arts. 62 a 79 -/

/-- [LIRPF 62] [LIRPF 63.1] [LIRPF 66.1] Cuota íntegra estatal, con la minoración del mínimo del
art. 56.2. -/
def cuotaIntegraEstatal (d : DatosActividadEconomica) (c : Criterios := {}) : Centimos :=
  CuotaYEscalas.cuotaIntegraEstatal (bases d c) (minimo d)

/-- [LIRPF 73] [LIRPF 74.1] [LIRPF 76] Cuota íntegra autonómica, con la escala de la comunidad y el
mínimo del art. 56.3. -/
def cuotaIntegraAutonomica (d : DatosActividadEconomica) (c : Criterios := {}) : Centimos :=
  CuotaYEscalas.cuotaIntegraAutonomica d.escalas (bases d c) (minimoAutonomico d)

/-- Suma de las dos cuotas íntegras, que es lo que minoran las deducciones de los arts. 67 y 77. -/
def cuotaIntegraTotal (d : DatosActividadEconomica) (c : Criterios := {}) : Centimos :=
  cuotaIntegraEstatal d c + cuotaIntegraAutonomica d c

/-- [LIRPF 67.1] Cuota líquida estatal: la cuota íntegra estatal menos las deducciones del art. 68 con
la regla del art. 67.1, que resta íntegros los apartados 1 y 6 y al 50 por ciento los apartados 2 a 5.
El céntimo impar no llega aquí: el reparto del art. 68 lo absorbe la cuota autonómica. -/
def cuotaLiquidaEstatal (d : DatosActividadEconomica) (c : Criterios := {}) : Centimos :=
  Deducciones.cuotaLiquidaEstatal (cuotaIntegraEstatal d c) d.deduccionesArt68

/-- [LIRPF 77.1] Deducciones que minoran la cuota íntegra autonómica: la mitad de las de los apartados
2 a 5 del art. 68, que salen del reparto del art. 68, más las establecidas por la comunidad. -/
def deduccionesAutonomicas (d : DatosActividadEconomica) : CuotaYEscalas.DeduccionesAutonomicas :=
  { estatalesAp2a5 := d.deduccionesArt68.parteAlCincuenta
    autonomicas := d.deduccionesDeLaComunidad }

/-- [LIRPF 77.1] [LIRPF 77.2] Cuota líquida autonómica. -/
def cuotaLiquidaAutonomica (d : DatosActividadEconomica) (c : Criterios := {}) : Centimos :=
  CuotaYEscalas.cuotaLiquidaAutonomica (cuotaIntegraAutonomica d c) (deduccionesAutonomicas d)
    (criteriosAutonomicos c)

/-- [LIRPF 79] Cuota líquida total del Impuesto: la suma de las cuotas líquidas estatal y autonómica. -/
def cuotaLiquidaTotal (d : DatosActividadEconomica) (c : Criterios := {}) : Centimos :=
  CuotaYEscalas.cuotaLiquidaTotal (cuotaLiquidaEstatal d c) (cuotaLiquidaAutonomica d c)

/-- [LIRPF 79] Cuota diferencial: la cuota líquida total minorada en los importes de las letras a) a e). -/
def cuotaDiferencial (d : DatosActividadEconomica) (c : Criterios := {}) : Saldo :=
  CuotaYEscalas.cuotaDiferencial (cuotaLiquidaTotal d c) (pagosACuenta d)

/-- [LIRPF 79] Resultado a ingresar de la liquidación. -/
def aIngresar (d : DatosActividadEconomica) (c : Criterios := {}) : Centimos :=
  CuotaYEscalas.aIngresar (cuotaLiquidaTotal d c) (pagosACuenta d)

/-- [LIRPF 79] Resultado a devolver de la liquidación. -/
def aDevolver (d : DatosActividadEconomica) (c : Criterios := {}) : Centimos :=
  CuotaYEscalas.aDevolver (cuotaLiquidaTotal d c) (pagosACuenta d)

/-! ## La liquidación completa -/

/-- El resultado de cada paso de la liquidación anual, en el orden en que los encadena el art. 15.2. -/
structure LiquidacionAutonomo where
  /-- [LIRPF 30.1] Modalidad de la estimación directa aplicada. -/
  modalidad : ActividadesEconomicas.MetodoDeterminacion
  /-- [LIRPF 28.1] [LIRPF 30.2] Gastos deducibles de la actividad. -/
  gastosDeducibles : Centimos
  /-- [LIRPF 30.2.4.ª] Gasto de difícil justificación practicado. -/
  gastoDificilJustificacion : Centimos
  /-- [LIRPF 28.1] [LIRPF 30.2] Rendimiento neto antes del art. 32. -/
  rendimientoNetoPrevio : Saldo
  /-- [LIRPF 32.1] Reducción por rendimientos irregulares. -/
  reduccion32Uno : Centimos
  /-- [LIRPF 32.2] Reducción del apartado 2. -/
  reduccion32Dos : Centimos
  /-- [LIRPF 32.3] Reducción por inicio de actividad. -/
  reduccion32Tres : Centimos
  /-- [LIRPF 32] Reducciones acumuladas del art. 32. -/
  reduccionesDelArt32 : Centimos
  /-- [LIRPF 27.1] [LIRPF 28.1] [LIRPF 32] Rendimiento neto de la actividad que va a la renta general. -/
  rendimientoNetoActividad : Saldo
  /-- [LIRPF 101.5.a)] Retenciones practicadas sobre los ingresos de la actividad. -/
  retencionesProfesionales : Centimos
  /-- [LIRPF 79.e)] Pagos a cuenta que minoran la cuota líquida total. -/
  pagosACuenta : CuotaYEscalas.MinoracionesCuotaDiferencial
  /-- [LIRPF 47.1] Base imponible. -/
  baseImponible : BaseImponibleYLiquidable.BaseImponible
  /-- [LIRPF 50] Base liquidable. -/
  baseLiquidable : BaseImponibleYLiquidable.BaseLiquidable
  /-- [LIRPF 56.1] Mínimo personal y familiar. -/
  minimo : Centimos
  /-- [LIRPF 56.3] Mínimo personal y familiar del gravamen autonómico. -/
  minimoAutonomico : Centimos
  /-- Parte del mínimo que no encuentra base liquidable a la que imputarse. -/
  minimoSinBase : Centimos
  /-- [LIRPF 62] [LIRPF 73] Bases liquidables sobre las que se aplican los tipos. -/
  bases : CuotaYEscalas.BasesLiquidables
  /-- [LIRPF 62] Cuota íntegra estatal. -/
  cuotaIntegraEstatal : Centimos
  /-- [LIRPF 73] Cuota íntegra autonómica. -/
  cuotaIntegraAutonomica : Centimos
  /-- Suma de las dos cuotas íntegras. -/
  cuotaIntegraTotal : Centimos
  /-- [LIRPF 67.1] Cuota líquida estatal. -/
  cuotaLiquidaEstatal : Centimos
  /-- [LIRPF 77.1] Cuota líquida autonómica. -/
  cuotaLiquidaAutonomica : Centimos
  /-- [LIRPF 79] Cuota líquida total. -/
  cuotaLiquidaTotal : Centimos
  /-- [LIRPF 79] Cuota diferencial, con signo. -/
  cuotaDiferencial : Saldo
  /-- [LIRPF 79] Resultado a ingresar. -/
  aIngresar : Centimos
  /-- [LIRPF 79] Resultado a devolver. -/
  aDevolver : Centimos
  deriving Repr, DecidableEq

/-- La liquidación anual del autónomo: cada paso con la definición del módulo que lo formaliza. -/
def liquidacionConActividad (d : DatosActividadEconomica) (c : Criterios := {}) :
    LiquidacionAutonomo where
  modalidad := modalidad d
  gastosDeducibles := gastosDeducibles d c
  gastoDificilJustificacion := gastoDificilJustificacion d c
  rendimientoNetoPrevio := rendimientoNetoPrevio d c
  reduccion32Uno := reduccionDel32Uno d c
  reduccion32Dos := reduccionDel32Dos d c
  reduccion32Tres := reduccionDel32Tres d c
  reduccionesDelArt32 := reduccionesDelArt32 d c
  rendimientoNetoActividad := rendimientoNetoActividad d c
  retencionesProfesionales := retencionesProfesionales d
  pagosACuenta := pagosACuenta d
  baseImponible := baseImponible d c
  baseLiquidable := baseLiquidable d c
  minimo := minimo d
  minimoAutonomico := minimoAutonomico d
  minimoSinBase := minimoSinBase d c
  bases := bases d c
  cuotaIntegraEstatal := cuotaIntegraEstatal d c
  cuotaIntegraAutonomica := cuotaIntegraAutonomica d c
  cuotaIntegraTotal := cuotaIntegraTotal d c
  cuotaLiquidaEstatal := cuotaLiquidaEstatal d c
  cuotaLiquidaAutonomica := cuotaLiquidaAutonomica d c
  cuotaLiquidaTotal := cuotaLiquidaTotal d c
  cuotaDiferencial := cuotaDiferencial d c
  aIngresar := aIngresar d c
  aDevolver := aDevolver d c

/-! ## Los escenarios -/

/-- Arquitecta en estimación directa simplificada: 60.000 euros de ingresos, todos con retención, 4.000
de cuotas del RETA, un equipo de 12.000 amortizable en seis años y 6.000 de otros gastos. El 5 por
ciento de 48.000 serían 2.400 y el tope de 2.000 lo recorta. Paga 6.000 euros de pagos fraccionados del
modelo 130. -/
def profesionalSimplificada : DatosActividadEconomica where
  ingresosIntegros := euros 60000
  gastos :=
    { cuotasRETA := euros 4000
      amortizaciones := [{ costeDeAdquisicion := euros 12000, aniosDeVidaUtil := 6 }]
      otrosGastosNecesarios := euros 6000 }
  datosDeLaModalidad := { cifraNegociosConjunto := euros 80000 }
  ingresosConRetencion := euros 60000
  pagosFraccionadosModelo130 := euros 6000
  escalas := { general := CuotaYEscalas.escalaGeneralEstatal }

/-- Comercio en la modalidad normal, por superar el umbral de 600.000 euros: 18.000 euros de ingresos y
25.000 de gastos, de modo que la actividad arroja una pérdida de 7.000. -/
def comercioConPerdidas : DatosActividadEconomica where
  ingresosIntegros := euros 18000
  gastos := { cuotasRETA := euros 3000, otrosGastosNecesarios := euros 22000 }
  datosDeLaModalidad := { cifraNegociosConjunto := euros 700000 }
  escalas := { general := CuotaYEscalas.escalaGeneralEstatal }

/-- Autónomo en la modalidad normal que factura a un único cliente no vinculado (art. 32.2.2.º.b,
primera rama): 30.000 euros de ingresos, 6.000 de gastos —el 20 por ciento, por debajo del tope del 30 por
ciento de la letra c)—. Cumple los requisitos del número 2.º, de modo que reduce 2.000 euros. Declara el
supuesto de retención del inicio de actividad del art. 95.1 RIRPF, de ahí el 7 por ciento, pero no aplica
la reducción del art. 32.3, que el precepto deja a la voluntad del contribuyente («podrán reducir»): son
dos campos distintos del mismo contribuyente. La letra b) es disyuntiva y aquí se satisface por su primera
rama, no por la condición de trabajador autónomo económicamente dependiente, que el modelo no declara. -/
def economicamenteDependiente : DatosActividadEconomica where
  ingresosIntegros := euros 30000
  gastos := { cuotasRETA := euros 2000, otrosGastosNecesarios := euros 4000 }
  datosDeLaModalidad := { cifraNegociosConjunto := euros 700000 }
  supuesto32_2 :=
    { unicoClienteNoVinculado := true
      obligacionesFormalesCumplidas := true }
  ingresosConRetencion := euros 30000
  supuestoDeRetencion := .inicioDeActividad 0 false
  escalas := { general := CuotaYEscalas.escalaGeneralEstatal }

/-- El mismo contribuyente del escenario anterior en la modalidad simplificada: el 5 por ciento de
24.000 son 1.200 euros de gasto de difícil justificación, que la letra a) del número 2.º declara
incompatibles con la reducción de 2.000; y la del número 3.º no procede porque las rentas no exentas
superan los 12.000 euros. -/
def economicamenteDependienteEnSimplificada : DatosActividadEconomica where
  ingresosIntegros := euros 30000
  gastos := { cuotasRETA := euros 2000, otrosGastosNecesarios := euros 4000 }
  datosDeLaModalidad := { cifraNegociosConjunto := euros 80000 }
  supuesto32_2 :=
    { unicoClienteNoVinculado := true
      obligacionesFormalesCumplidas := true }
  ingresosConRetencion := euros 30000
  supuestoDeRetencion := .inicioDeActividad 0 false
  escalas := { general := CuotaYEscalas.escalaGeneralEstatal }

/-- Autónomo con rentas no exentas inferiores a 12.000 euros: 9.000 de ingresos y 1.000 de gastos, sin
cliente único. No cumple el número 2.º y cae en el número 3.º, que le da los 1.620 euros. -/
def rentasBajas : DatosActividadEconomica where
  ingresosIntegros := euros 9000
  gastos := { cuotasRETA := euros 1000 }
  datosDeLaModalidad := { cifraNegociosConjunto := euros 700000 }
  ingresosConRetencion := euros 0
  escalas := { general := CuotaYEscalas.escalaGeneralEstatal }

/-- Inicio de actividad con 40.000 euros de ingresos y 10.000 de gastos, todos los ingresos de clientes
distintos del antiguo empleador: el art. 32.3 reduce el 20 por ciento del rendimiento neto. -/
def inicioDeActividad : DatosActividadEconomica where
  ingresosIntegros := euros 40000
  gastos := { cuotasRETA := euros 4000, otrosGastosNecesarios := euros 6000 }
  datosDeLaModalidad := { cifraNegociosConjunto := euros 700000 }
  inicioDeActividad := some { anioPrimerPeriodoPositivo := 2026, anioConsultado := 2026 }
  ingresosConRetencion := euros 40000
  escalas := { general := CuotaYEscalas.escalaGeneralEstatal }

/-- Rendimiento irregular: 100.000 euros de ingresos con 10.000 de gastos, de los que 60.000 proceden de
un encargo de tres años que se imputa en un único período. -/
def conRendimientoIrregular : DatosActividadEconomica where
  ingresosIntegros := euros 100000
  gastos := { cuotasRETA := euros 4000, otrosGastosNecesarios := euros 6000 }
  datosDeLaModalidad := { cifraNegociosConjunto := euros 700000 }
  rendimientoIrregular := { periodoGeneracionMeses := 36, rendimientoNeto := euros 60000 }
  ingresosConRetencion := euros 100000
  escalas := { general := CuotaYEscalas.escalaGeneralEstatal }

/-- Autónomo con la misma pérdida de 7.000 euros en la actividad y 12.000 de rendimientos del trabajo: el
compartimento a) del art. 48 suma los dos saldos, de modo que la pérdida se compensa dentro de la base
general sin el tope del 25 por ciento, que es solo para el compartimento b). -/
def perdidaQueCompensaOtrasRentas : DatosActividadEconomica where
  ingresosIntegros := euros 18000
  gastos := { cuotasRETA := euros 3000, otrosGastosNecesarios := euros 22000 }
  datosDeLaModalidad := { cifraNegociosConjunto := euros 700000 }
  otrasRentasGenerales := eurosInt 12000
  escalas := { general := CuotaYEscalas.escalaGeneralEstatal }

/-! ### Escenario 1: arquitecta en estimación directa simplificada -/

example : modalidad profesionalSimplificada = .estimacionDirectaSimplificada := by decide
example : gastosDeducibles profesionalSimplificada = euros 12000 := by decide
example : baseDificilJustificacion profesionalSimplificada = euros 48000 := by decide
example : gastoDificilJustificacion profesionalSimplificada = euros 2000 := by decide
example : rendimientoNetoPrevio profesionalSimplificada = eurosInt 46000 := by decide
example : reduccionesDelArt32 profesionalSimplificada = 0 := by decide
example : rendimientoNetoActividad profesionalSimplificada = eurosInt 46000 := by decide
example : retencionesProfesionales profesionalSimplificada = euros 9000 := by decide
example : (pagosACuenta profesionalSimplificada).total = euros 15000 := by decide
example : (liquidacionConActividad profesionalSimplificada).gastosDeducibles = euros 12000 := by
  decide
example : (liquidacionConActividad profesionalSimplificada).baseLiquidable.general
    = eurosInt 46000 := by decide
example : (liquidacionConActividad profesionalSimplificada).cuotaIntegraEstatal = 583350 := by
  decide
example : (liquidacionConActividad profesionalSimplificada).cuotaIntegraTotal = 1166700 := by decide
example : (liquidacionConActividad profesionalSimplificada).cuotaLiquidaTotal = 1166700 := by decide
example : (liquidacionConActividad profesionalSimplificada).cuotaDiferencial = -333300 := by decide
example : (liquidacionConActividad profesionalSimplificada).aIngresar = 0 := by decide
example : (liquidacionConActividad profesionalSimplificada).aDevolver = euros 3333 := by decide

/-- [LIRPF 30.1] [LIRPF 30.2.4.ª] [LIRPF 32] Los predicados del flujo son decidibles y describen lo que
el escenario tiene: simplificada, gasto de difícil justificación y rendimiento positivo. -/
example : EnLaSimplificada profesionalSimplificada := by decide
example : PracticaDificilJustificacion profesionalSimplificada := by decide
example : ConRendimientoPositivo profesionalSimplificada := by decide

/-- [LIRPF 30.2.4.ª] El 5 por ciento de 48.000 serían 2.400 euros y el tope conjunto de 2.000 recorta
el gasto a la mitad de lo que daría el porcentaje. -/
example : aplicarPorcentaje (euros 48000) 5 = euros 2400 ∧
    gastoDificilJustificacion profesionalSimplificada = euros 2000 := by decide

/-! ### Escenario 2: comercio en la modalidad normal con pérdidas -/

example : modalidad comercioConPerdidas = .estimacionDirectaNormal := by decide
example : gastoDificilJustificacion comercioConPerdidas = 0 := by decide
example : rendimientoNetoPrevio comercioConPerdidas = eurosInt (-7000) := by decide
example : rendimientoNetoActividad comercioConPerdidas = eurosInt (-7000) := by decide
example : (baseImponible comercioConPerdidas).general = eurosInt (-7000) := by decide
example : (bases comercioConPerdidas).general = 0 := by decide
example : minimoSinBase comercioConPerdidas = euros 5550 := by decide
example : (liquidacionConActividad comercioConPerdidas).cuotaIntegraTotal = 0 := by decide
example : (liquidacionConActividad comercioConPerdidas).cuotaDiferencial = 0 := by decide

/-- [LIRPF 30.1] [LIRPF 30.2.4.ª] [LIRPF 32] El comercio está en la modalidad normal, no practica gasto de
difícil justificación y no tiene rendimiento positivo: las tres cosas se deciden a la vez. -/
example : ¬ EnLaSimplificada comercioConPerdidas := by decide
example : ¬ PracticaDificilJustificacion comercioConPerdidas := by decide
example : ¬ ConRendimientoPositivo comercioConPerdidas := by decide

/-! ### Escenario 3: un único cliente no vinculado en la modalidad normal -/

example : modalidad economicamenteDependiente = .estimacionDirectaNormal := by decide
example : gastosDeducibles economicamenteDependiente = euros 6000 := by decide
example : rendimientoNetoPrevio economicamenteDependiente = eurosInt 24000 := by decide
/-- [LIRPF 32.2.2.º.b)] El requisito de la letra b) se cumple por su primera rama, el cliente único no
vinculado: el escenario no declara la condición de trabajador autónomo económicamente dependiente, que
es la segunda. -/
example : (supuestoDel32Dos economicamenteDependiente).tradeConClienteNoVinculado = false := by decide
example : ActividadesEconomicas.cumpleRequisitoB (supuestoDel32Dos economicamenteDependiente) = true := by
  decide
/-- [LIRPF 32.2.2.º] Con un único cliente no vinculado, gastos del 20 por ciento e ingresos íntegramente
retenidos, concurren todos los requisitos del número 2.º. -/
example : ActividadesEconomicas.cumpleRequisitos32_2 (supuestoDel32Dos economicamenteDependiente)
    = true := by decide
example : reduccionDel32Dos economicamenteDependiente = euros 2000 := by decide
example : reduccionDel32Tres economicamenteDependiente = 0 := by decide
example : rendimientoNetoActividad economicamenteDependiente = eurosInt 22000 := by decide
example : tipoDeRetencion economicamenteDependiente = 700 := by decide
example : retencionesProfesionales economicamenteDependiente = euros 2100 := by decide
example : (liquidacionConActividad economicamenteDependiente).cuotaDiferencial = 161100 := by decide
example : (liquidacionConActividad economicamenteDependiente).aIngresar = 161100 := by decide

/-! ### Escenario 4: el mismo contribuyente en la modalidad simplificada -/

example : modalidad economicamenteDependienteEnSimplificada = .estimacionDirectaSimplificada := by
  decide
example : gastoDificilJustificacion economicamenteDependienteEnSimplificada = euros 1200 := by decide
example : rendimientoNetoPrevio economicamenteDependienteEnSimplificada = eurosInt 22800 := by decide
/-- [LIRPF 32.2.2.º.a)] El 5 por ciento de gastos de difícil justificación de la simplificada, mientras no
se opte por la reducción de 2.000 euros, deja al contribuyente fuera del número 2.º del art. 32.2, por la
incompatibilidad con la regla 4.ª del art. 30.2. -/
example : ActividadesEconomicas.cumpleRequisitoA
    (supuestoDel32Dos economicamenteDependienteEnSimplificada) = false := by decide
example : reduccionDel32Dos economicamenteDependienteEnSimplificada = 0 := by decide
example : rendimientoNetoActividad economicamenteDependienteEnSimplificada = eurosInt 22800 := by
  decide
example : (liquidacionConActividad economicamenteDependienteEnSimplificada).cuotaDiferencial
    = 185100 := by decide

/-- [RIRPF 30.2.ª] [LIRPF 32.2.1.º] La opción del párrafo 2.º del art. 30.2.ª del reglamento es real y
cambia el resultado en la simplificada: el mismo contribuyente, optando por la reducción de 2.000 euros,
no practica el 5 por ciento, cumple el requisito de la letra a) y se queda en 22.000 euros de rendimiento
neto frente a los 22.800 del escenario. -/
example : gastoDificilJustificacion
    { economicamenteDependienteEnSimplificada with optaPorLaReduccion32_2 := true } = 0 := by decide
example : rendimientoNetoPrevio
    { economicamenteDependienteEnSimplificada with optaPorLaReduccion32_2 := true }
    = eurosInt 24000 := by decide
example : ActividadesEconomicas.cumpleRequisitoA
    (supuestoDel32Dos { economicamenteDependienteEnSimplificada with
      optaPorLaReduccion32_2 := true }) = true := by decide
example : reduccionDel32Dos
    { economicamenteDependienteEnSimplificada with optaPorLaReduccion32_2 := true }
    = euros 2000 := by decide
example : rendimientoNetoActividad
    { economicamenteDependienteEnSimplificada with optaPorLaReduccion32_2 := true }
    = eurosInt 22000 := by decide

/-! ### La letra f) del art. 32.2.2.º: los ingresos del período -/

/-- [LIRPF 32.2.2.º.f)] El 70 por ciento se mide sobre los ingresos del período impositivo, no solo sobre
los de la actividad: 20.000 euros de la actividad y 20.000 de rendimientos del capital mobiliario, todos
con retención, dan el 100 por ciento y el requisito se cumple. -/
example : ActividadesEconomicas.cumpleRequisitoF
    (supuestoDel32Dos
      { economicamenteDependiente with
        ingresosIntegros := euros 20000
        ingresosConRetencion := euros 20000
        ingresosTotalesDelPeriodo := euros 20000
        ingresosConRetencionDelPeriodo := euros 20000 }) = true := by decide

/-- [LIRPF 32.2.2.º.f)] Los mismos ingresos del período sin retención no entran en el numerador: el
cociente baja al 50 por ciento y el requisito no se cumple. -/
example : ActividadesEconomicas.cumpleRequisitoF
    (supuestoDel32Dos
      { economicamenteDependiente with
        ingresosIntegros := euros 20000
        ingresosConRetencion := euros 20000
        ingresosTotalesDelPeriodo := euros 20000 }) = false := by decide

/-! ### Escenario 5: rentas bajas del art. 32.2.3.º -/

example : gastoDificilJustificacion rentasBajas = 0 := by decide
example : rendimientoNetoPrevio rentasBajas = eurosInt 8000 := by decide
example : ActividadesEconomicas.cumpleRequisitos32_2 (supuestoDel32Dos rentasBajas) = false := by decide
example : reduccionDel32Dos rentasBajas = euros 1620 := by decide
example : rendimientoNetoActividad rentasBajas = eurosInt 6380 := by decide
example : (liquidacionConActividad rentasBajas).cuotaIntegraEstatal = 7885 := by decide
example : (liquidacionConActividad rentasBajas).cuotaDiferencial = 15770 := by decide

/-- [LIRPF 32.2.3.º.b)] Con rentas no exentas del art. 32.2.3.º en 10.000 euros el coeficiente de 0,405
reduce la cuantía a la mitad: 1.620 menos 0,405 por los 2.000 euros que exceden de 8.000. -/
example : reduccionDel32Dos { rentasBajas with ingresosIntegros := euros 11000 } = euros 810 := by
  decide

/-! ### Escenario 6: inicio de actividad del art. 32.3 -/

example : reduccionDel32Uno inicioDeActividad = 0 := by decide
example : reduccionDel32Dos inicioDeActividad = 0 := by decide
example : reduccionDel32Tres inicioDeActividad = euros 6000 := by decide
example : rendimientoNetoActividad inicioDeActividad = eurosInt 24000 := by decide
example : (liquidacionConActividad inicioDeActividad).cuotaDiferencial = -168900 := by decide

/-- [LIRPF 32.3] La reducción solo alcanza al período del primer rendimiento positivo y al siguiente: en
2028 ya no procede. -/
example : reduccionDel32Tres
    { inicioDeActividad with
      inicioDeActividad := some { anioPrimerPeriodoPositivo := 2026, anioConsultado := 2028 } }
    = 0 := by decide

/-- [LIRPF 32.3] Sin datos del inicio de actividad el flujo no aplica la reducción: el módulo del art.
32.3, con el año 0 por defecto, la aplicaría a todos los contribuyentes. -/
example : (liquidacionConActividad { inicioDeActividad with inicioDeActividad := none }).reduccion32Tres
    = 0 := by decide

/-- [LIRPF 32.3] Los datos del inicio de actividad son un campo aparte del supuesto de retención del
art. 95.1 RIRPF: si el autónomo del escenario 3 los declarara, el 20 por ciento del saldo de 22.000 euros
lo dejaría en 17.600. -/
example : rendimientoNetoActividad
    { economicamenteDependiente with
      inicioDeActividad := some { anioPrimerPeriodoPositivo := 2026, anioConsultado := 2026 } }
    = eurosInt 17600 := by decide

/-! ### Escenario 7: rendimiento irregular del art. 32.1 -/

example : reduccionDel32Uno conRendimientoIrregular = euros 18000 := by decide
example : rendimientoNetoPrevio conRendimientoIrregular = eurosInt 90000 := by decide
example : rendimientoNetoActividad conRendimientoIrregular = eurosInt 72000 := by decide
example : (liquidacionConActividad conRendimientoIrregular).cuotaDiferencial = 724700 := by decide

/-- [LIRPF 32.1] Un período de generación de dos años exactos no supera los dos años que el precepto
exige, y el rendimiento deja de reducirse. -/
example : (liquidacionConActividad
    { conRendimientoIrregular with
      rendimientoIrregular := { periodoGeneracionMeses := 24, rendimientoNeto := euros 60000 } }
    ).reduccion32Uno = 0 := by decide

/-- [LIRPF 32.1] La reducción se calcula sobre el rendimiento irregular declarado, no sobre el neto de la
actividad: 60.000 euros al 30 por ciento son 18.000 y no el 30 por ciento de 90.000. -/
example : reduccionDel32Uno conRendimientoIrregular = aplicarPorcentaje (euros 60000) 30 := by decide

/-! ### Escenario 8: la pérdida de la actividad frente al resto de las rentas -/

example : rendimientoNetoActividad perdidaQueCompensaOtrasRentas = eurosInt (-7000) := by decide
example : (saldosGenerales perdidaQueCompensaOtrasRentas).compartimentoA = eurosInt 5000 := by decide
example : (saldosGenerales perdidaQueCompensaOtrasRentas).compensacion = 0 := by decide
example : (baseImponible perdidaQueCompensaOtrasRentas).general = eurosInt 5000 := by decide

/-- [LIRPF 48] Añadir una pérdida de 4.000 euros no derivada de transmisión al escenario anterior activa
el tope del 25 por ciento del compartimento a): solo se compensan 1.250 euros. -/
example : (saldosGenerales
    { perdidaQueCompensaOtrasRentas with
      gananciasNoDerivadasDeTransmision := eurosInt (-4000) }).compensacion = euros 1250 := by decide

/-! ## Teoremas de conservación y de reducción -/

/-- [LIRPF 28.1] Proyección del gasto de difícil justificación sobre el paso que lo calcula. -/
theorem liquidacionConActividad_gastoDificilJustificacion (d : DatosActividadEconomica)
    (c : Criterios) :
    (liquidacionConActividad d c).gastoDificilJustificacion = gastoDificilJustificacion d c := rfl

/-- [LIRPF 32] Proyección del rendimiento neto de la actividad sobre el paso que lo calcula. -/
theorem liquidacionConActividad_rendimientoNeto (d : DatosActividadEconomica) (c : Criterios) :
    (liquidacionConActividad d c).rendimientoNetoActividad = rendimientoNetoActividad d c := rfl

/-- [LIRPF 79] Proyección de la cuota diferencial sobre el saldo que la compone. -/
theorem liquidacionConActividad_cuotaDiferencial (d : DatosActividadEconomica) (c : Criterios) :
    (liquidacionConActividad d c).cuotaDiferencial =
      CuotaYEscalas.cuotaDiferencial (cuotaLiquidaTotal d c) (pagosACuenta d) := rfl

/-- [LIRPF 30.2.4.ª] El gasto de difícil justificación nunca supera el tope conjunto de 2.000 euros. -/
theorem elGastoDeDificilJustificacionNoSuperaElTope (d : DatosActividadEconomica) (c : Criterios) :
    gastoDificilJustificacion d c ≤ euros 2000 := by
  unfold gastoDificilJustificacion
  split
  · exact Reglamento.gastos_de_dificil_justificacion_le_tope _ _
  · exact Nat.zero_le _

/-- [LIRPF 30.1] En la modalidad normal de la estimación directa no hay gasto de difícil justificación:
la regla 4.ª del art. 30.2 es de la simplificada. -/
theorem enLaModalidadNormalNoHayGastoDeDificilJustificacion (d : DatosActividadEconomica)
    (c : Criterios) (h : modalidad d = .estimacionDirectaNormal) :
    gastoDificilJustificacion d c = 0 := by
  unfold gastoDificilJustificacion
  rw [h]
  simp

/-- [LIRPF 30.2.4.ª] [RIRPF 30.2.ª] En la modalidad simplificada y sin optar por la reducción del
art. 32.2.1.º, el gasto practicado es exactamente el que resulta del 5 por ciento reglamentario sobre la
base, con el tope de 2.000 euros. -/
theorem elGastoPracticadoEsElDelReglamento (d : DatosActividadEconomica) (c : Criterios)
    (h : modalidad d = .estimacionDirectaSimplificada) (hopt : d.optaPorLaReduccion32_2 = false) :
    gastoDificilJustificacion d c =
      Reglamento.gastosDeDificilJustificacion (baseDificilJustificacion d c) := by
  unfold gastoDificilJustificacion
  rw [h]
  simp [hopt]

/-- [LIRPF 30.2.4.ª] [RIRPF 30.2.ª] Sin optar por la reducción del art. 32.2.1.º, el flujo practica el
mismo gasto de difícil justificación que el módulo de actividades económicas: las dos fórmulas del 5 por
ciento son la misma regla con el tope expresado de otra forma. -/
theorem elGastoEsElDeActividadesEconomicas (d : DatosActividadEconomica) (c : Criterios)
    (h : modalidad d = .estimacionDirectaSimplificada) (hopt : d.optaPorLaReduccion32_2 = false) :
    gastoDificilJustificacion d c =
      ActividadesEconomicas.provisionesYDificilJustificacion (modalidad d)
        (baseDificilJustificacion d c) := by
  rw [elGastoPracticadoEsElDelReglamento d c h hopt, h, elCincoPorCientoEsElMismoPorcentaje]

/-- [LIRPF 32.3] La reducción por inicio de actividad no supera el saldo del rendimiento neto que le
queda tras las reducciones de los apartados 1 y 2. -/
theorem reduccion32_3_noSuperaElSaldo (i : ActividadesEconomicas.InicioDeActividad) (r r12 : Centimos) :
    ActividadesEconomicas.reduccion32_3 i r r12 ≤ r - r12 := by
  unfold ActividadesEconomicas.reduccion32_3
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.zero_le _
    · split
      · exact Nat.zero_le _
      · split
        · exact Nat.zero_le _
        · refine Nat.le_trans
            (BaseImponibleYLiquidable.porcentaje_no_supera_la_base _ 20 (by decide)) ?_
          exact ActividadesEconomicas.minCentimos_le_izq _ _

/-- Tres importes acotados por un techo común, cada uno por el saldo que dejan los anteriores, no
superan el techo: es la forma en que el art. 32 acumula sus tres reducciones sin que el saldo resulte
negativo. -/
theorem sumaAcotadaPorElSaldo (a b c n : Nat) (h1 : a ≤ n) (h2 : b ≤ n - a) (h3 : c ≤ n - (a + b)) :
    a + b + c ≤ n := by omega

/-- Restar un importe no negativo a un saldo nunca lo aumenta. -/
theorem restaNoAumenta (a : Int) (b : Nat) : a - (b : Int) ≤ a := by omega

/-- Restar a un saldo un importe que cabe en él no lo deja negativo. -/
theorem noNegativoSiCabe (a b : Int) (h : b ≤ a) : 0 ≤ a - b := by omega

/-- [LIRPF 32.2.4.º] Las tres reducciones del art. 32 caben en el rendimiento neto positivo: el saldo no
puede resultar negativo por su causa. -/
theorem laReduccionDel32NoSuperaElRendimiento (d : DatosActividadEconomica) (c : Criterios) :
    reduccionesDelArt32 d c ≤ rendimientoNetoPositivo d c := by
  have h1 : reduccionDel32Uno d c ≤ rendimientoNetoPositivo d c :=
    ActividadesEconomicas.minCentimos_le_der _ _
  have h2 : reduccionDel32Dos d c ≤ rendimientoNetoPositivo d c - reduccionDel32Uno d c :=
    ActividadesEconomicas.minCentimos_le_der _ _
  have h3 : reduccionDel32Tres d c ≤
      rendimientoNetoPositivo d c - (reduccionDel32Uno d c + reduccionDel32Dos d c) := by
    unfold reduccionDel32Tres
    split
    · exact Nat.zero_le _
    · exact reduccion32_3_noSuperaElSaldo _ _ _
  unfold reduccionesDelArt32 ActividadesEconomicas.reduccionTotal
  exact sumaAcotadaPorElSaldo _ _ _ _ h1 h2 h3

/-- [LIRPF 30.1] Superar el umbral de 600.000 euros de cifra de negocios del conjunto de actividades deja
fuera la modalidad simplificada. -/
theorem noEsSimplificadaPorEncimaDelUmbral (d : DatosActividadEconomica)
    (h : ActividadesEconomicas.umbralModalidadSimplificada < d.datosDeLaModalidad.cifraNegociosConjunto) :
    ¬ EnLaSimplificada d := by
  unfold EnLaSimplificada modalidad
  rw [ActividadesEconomicas.simplificada_no_procede_por_umbral _ h]
  simp

/-- [LIRPF 32] Sin rendimiento neto positivo no hay reducción del art. 32: las tres se acotan por la parte
positiva del rendimiento previo, que en ese caso es cero. -/
theorem sinRendimientoPositivoNoHayReduccion (d : DatosActividadEconomica) (c : Criterios)
    (h : ¬ ConRendimientoPositivo d c) : reduccionesDelArt32 d c = 0 := by
  unfold ConRendimientoPositivo at h
  have h0 : rendimientoNetoPositivo d c = 0 := Nat.eq_zero_of_le_zero (Nat.le_of_not_lt h)
  have hle : reduccionesDelArt32 d c ≤ rendimientoNetoPositivo d c :=
    laReduccionDel32NoSuperaElRendimiento d c
  rw [h0] at hle
  exact Nat.eq_zero_of_le_zero hle

/-- [LIRPF 32.2.4.º] El saldo del rendimiento neto tras las tres reducciones del art. 32 no es negativo
cuando el rendimiento previo era positivo: lo reducido cabe en lo que había. -/
theorem elSaldoDelArt32NoEsNegativo (d : DatosActividadEconomica) (c : Criterios)
    (h : 0 ≤ rendimientoNetoPrevio d c) : 0 ≤ rendimientoNetoActividad d c := by
  have hred : (reduccionesDelArt32 d c : Saldo) ≤ rendimientoNetoPrevio d c := by
    have h1 : ((reduccionesDelArt32 d c : Centimos) : Saldo) ≤
        ((rendimientoNetoPositivo d c : Centimos) : Saldo) :=
      Int.ofNat_le.mpr (laReduccionDel32NoSuperaElRendimiento d c)
    have h2 : ((rendimientoNetoPositivo d c : Centimos) : Saldo) = rendimientoNetoPrevio d c := by
      unfold rendimientoNetoPositivo partePositiva
      exact Int.toNat_of_nonneg h
    rw [h2] at h1
    exact h1
  unfold rendimientoNetoActividad
  exact noNegativoSiCabe _ _ hred

/-- [LIRPF 32] La reducción del art. 32 no puede aumentar el rendimiento neto de la actividad. -/
theorem elRendimientoNetoNoSuperaElPrevio (d : DatosActividadEconomica) (c : Criterios) :
    rendimientoNetoActividad d c ≤ rendimientoNetoPrevio d c := by
  unfold rendimientoNetoActividad
  exact restaNoAumenta _ _

/-- [LIRPF 63.1.1.º] [LIRPF 74.1.1.º] Una base liquidable general no positiva no devenga cuota: los dos
preceptos solo aplican la escala a la base efectiva y el flujo la trunca en cero. -/
theorem baseNoPositivaNoDevengaCuota (d : DatosActividadEconomica) (c : Criterios)
    (h : (baseLiquidable d c).general ≤ 0) : (bases d c).general = 0 :=
  partePositiva_de_noPositivo h

/-- [LIRPF 45] [LIRPF 48.a)] El compartimento a) del art. 48 integra el rendimiento de la actividad junto
con las demás rentas del art. 45, sin limitación alguna. -/
theorem elCompartimentoAIncluyeLaActividad (d : DatosActividadEconomica) (c : Criterios) :
    (saldosGenerales d c).compartimentoA =
      rendimientoNetoActividad d c + d.otrasRentasGenerales := rfl

/-- [LIRPF 47.2] La base imponible general es el saldo de a) más el saldo positivo de b) menos la
compensación: la actividad no se suma dos veces. -/
theorem laBaseGeneralNoCuentaDosVecesLaActividad (d : DatosActividadEconomica) (c : Criterios) :
    (baseImponible d c).general =
      (saldosGenerales d c).compartimentoA +
          (partePositiva (saldosGenerales d c).compartimentoB : Saldo) -
        ((saldosGenerales d c).compensacion : Saldo) := rfl

/-- [LIRPF 48] La compensación del compartimento b) nunca excede el 25 por ciento del saldo positivo del
a) ni la pérdida que se compensa. -/
theorem laCompensacionRespetaElVeinticinco (d : DatosActividadEconomica) (c : Criterios) :
    (saldosGenerales d c).compensacion ≤
        BaseImponibleYLiquidable.limiteVeinticinco (saldosGenerales d c).compartimentoA ∧
      (saldosGenerales d c).compensacion ≤
        parteNegativa (saldosGenerales d c).compartimentoB :=
  ⟨BaseImponibleYLiquidable.la_compensacion_no_supera_el_veinticinco _,
   BaseImponibleYLiquidable.la_compensacion_no_supera_la_perdida _⟩

/-- [LIRPF 101.5.a)] La retención practicada sobre los ingresos de la actividad nunca supera el 15 por
ciento: el 7 por ciento del inicio de actividad y de los supuestos del art. 95.1 RIRPF rebaja el tipo y
no lo eleva. -/
theorem lasRetencionesNoSuperanElQuincePorCiento (d : DatosActividadEconomica) :
    retencionesProfesionales d ≤ aplicarPB d.ingresosConRetencion 1500 := by
  unfold retencionesProfesionales
  exact Nat.div_le_div_right
    (Nat.mul_le_mul_left d.ingresosConRetencion
      (PagosACuenta.elTipoDeLasActividadesProfesionalesNoSuperaElQuincePorCiento d.supuestoDeRetencion))

/-- [LIRPF 79.e)] Los pagos a cuenta que minoran la cuota líquida total son exactamente los de la
actividad más los que el contribuyente trae ya cuantificados: no se pierde ni se cuenta dos veces
ninguno. -/
theorem losPagosACuentaSeSuman (d : DatosActividadEconomica) :
    (pagosACuenta d).total =
      d.otrosPagosACuenta.total + retencionesProfesionales d + d.pagosFraccionadosModelo130 := by
  simp [pagosACuenta, CuotaYEscalas.MinoracionesCuotaDiferencial.total, Nat.add_assoc, Nat.add_comm,
    Nat.add_left_comm]

/-- [LIRPF 79] La cuota diferencial es exactamente la cuota líquida total menos los pagos a cuenta. -/
theorem laCuotaDiferencialEsLaCuotaMenosLosPagos (d : DatosActividadEconomica) (c : Criterios) :
    cuotaDiferencial d c =
      ((cuotaLiquidaTotal d c : Saldo) - ((pagosACuenta d).total : Saldo)) := rfl

/-- [LIRPF 79] Una liquidación no se ingresa y se devuelve a la vez: uno de los dos resultados es cero. -/
theorem noSeIngresaYSeDevuelveALaVez (d : DatosActividadEconomica) (c : Criterios) :
    aIngresar d c = 0 ∨ aDevolver d c = 0 := by
  unfold aIngresar aDevolver CuotaYEscalas.aIngresar CuotaYEscalas.aDevolver
  rcases Nat.le_total (cuotaLiquidaTotal d c) (pagosACuenta d).total with h | h
  · exact Or.inl (Nat.sub_eq_zero_of_le h)
  · exact Or.inr (Nat.sub_eq_zero_of_le h)

/-- [LIRPF 79] Sin pagos a cuenta, todo lo liquidado se ingresa: la cuota diferencial es la cuota
líquida total. -/
theorem sinPagosACuentaSeIngresaTodaLaCuota (d : DatosActividadEconomica) (c : Criterios)
    (h : (pagosACuenta d).total = 0) :
    cuotaDiferencial d c = ((cuotaLiquidaTotal d c : Saldo)) := by
  unfold cuotaDiferencial CuotaYEscalas.cuotaDiferencial
  rw [h]
  simp

/-- La cuota íntegra total es la suma de las dos cuotas íntegras de los arts. 62 y 73. -/
theorem cuotaIntegraTotal_esLaSuma (d : DatosActividadEconomica) (c : Criterios) :
    cuotaIntegraTotal d c = cuotaIntegraEstatal d c + cuotaIntegraAutonomica d c := rfl

/-- La cuota líquida total es la suma de las cuotas líquidas de los arts. 67 y 77. -/
theorem cuotaLiquidaTotal_esLaSuma (d : DatosActividadEconomica) (c : Criterios) :
    cuotaLiquidaTotal d c = cuotaLiquidaEstatal d c + cuotaLiquidaAutonomica d c := rfl

/-- [LIRPF 67.2] [LIRPF 77.2] Las deducciones nunca elevan la cuota: la cuota líquida total no supera la
cuota íntegra total. -/
theorem cuotaLiquidaTotal_noSuperaLaIntegra (d : DatosActividadEconomica) (c : Criterios) :
    cuotaLiquidaTotal d c ≤ cuotaIntegraTotal d c := by
  rw [cuotaLiquidaTotal_esLaSuma, cuotaIntegraTotal_esLaSuma]
  exact Nat.add_le_add (Deducciones.cuotaLiquidaEstatal_le_cuotaIntegra _ _)
    (CuotaYEscalas.cuotaLiquidaAutonomica_le _ _ _)

/-- `aplicarPB x 5000`, la mitad que el art. 67.1.a) resta al Estado, es la mitad truncada de `x`. -/
theorem aplicarPB_mitad (x : Centimos) : aplicarPB x 5000 = x / 2 := by
  unfold aplicarPB
  rw [show (10000 : Nat) = 2 * 5000 from rfl]
  exact Nat.mul_div_mul_right (m := 5000) x 2 (by decide)

/-- La mitad truncada y la mitad alzada de un importe lo reconstruyen, sea par o impar. -/
theorem div2_add_div2_succ (x : Nat) : x / 2 + (x + 1) / 2 = x := by omega

/-- La mitad de un importe impar es el entero anterior: `(2 * q + 1) / 2 = q`. -/
theorem div2_de_impar (q : Nat) : (2 * q + 1) / 2 = q := by omega

/-- [LIRPF 67.1.a)] [LIRPF 77.1.a)] Con el reparto que adopta el flujo, las dos mitades de las
deducciones de los apartados 2 a 5 del art. 68 reconstruyen su importe total: no se pierde ni se duplica
ningún céntimo. -/
theorem elArt68SeRestaUnaSolaVez (x : Centimos) :
    aplicarPB x 5000 +
        CuotaYEscalas.mitadDeduccionesAutonomica x (criteriosAutonomicos {}) = x := by
  rw [aplicarPB_mitad]
  show x / 2 + (x + 1) / 2 = x
  exact div2_add_div2_succ x

/-- [LIRPF 67.1.a)] [LIRPF 77.1.a)] Con el reparto por defecto de `CuotaYEscalas`, las dos mitades dejan
sin deducir el céntimo impar de un importe impar: es la fricción que el flujo cierra con su criterio. -/
theorem elRepartoPorDefectoPierdeElCentimoImpar (k : Centimos) :
    aplicarPB (2 * k + 1) 5000 +
        CuotaYEscalas.mitadDeduccionesAutonomica (2 * k + 1)
          (criteriosAutonomicos { centimoImparDelArt68ALaComunidad := false }) = 2 * k := by
  rw [aplicarPB_mitad]
  show (2 * k + 1) / 2 + (2 * k + 1) / 2 = 2 * k
  rw [div2_de_impar, Nat.two_mul]

end LeyEspanola.IRPF.LiquidacionAutonomo
