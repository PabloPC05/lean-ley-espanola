import LeyEspanola.IRPF.Tipos
import LeyEspanola.IRPF.RendimientosTrabajo
import LeyEspanola.IRPF.CapitalInmobiliario
import LeyEspanola.IRPF.CapitalMobiliario
import LeyEspanola.IRPF.GananciasPatrimoniales
import LeyEspanola.IRPF.BaseImponibleYLiquidable
import LeyEspanola.IRPF.Minimos
import LeyEspanola.IRPF.CuotaYEscalas
import LeyEspanola.IRPF.Deducciones
import LeyEspanola.IRPF.PagosACuenta

/-!
# IRPF: la liquidación completa del Impuesto, encadenada de extremo a extremo

Este módulo no formaliza preceptos nuevos. Compone, en escenarios de extremo a extremo, las
definiciones que ya declaran los módulos de `LeyEspanola/IRPF/`, para comprobar que la conjunción de
las estructuras no esconde contradicciones: que un paso cuyo resultado alimenta al siguiente no se da
por cumplido en un módulo y en el otro no. Cuando un paso no se puede encadenar con la definición del
módulo que lo formaliza, se dice aquí —y no se toca el otro módulo—.

El flujo que se encadena es el del artículo 15.1 y 15.2: se califican las rentas y se integran y
compensan para obtener la base imponible; se practican las reducciones del art. 50 para obtener la base
liquidable; se aplican los tipos de gravamen de los arts. 62 y 73 con el mínimo personal y familiar del
art. 56; se practican las deducciones de los arts. 67 y 77; y se restan los pagos a cuenta del art. 79
para obtener la cuota diferencial. Los pasos, por orden:

1. Rendimientos del trabajo: arts. 17 a 20, con los gastos del art. 19.2 y la reducción del art. 20
   (`RendimientosTrabajo.rendimientoNetoTrasReduccion20`).
2. Rendimientos del capital inmobiliario: arts. 22 y 23, con los gastos y el límite conjunto del
   art. 23.1.a.1.º (`CapitalInmobiliario.rendimientoNetoDel23punto1`) y la reducción del art. 23.2
   por arrendamiento de vivienda (`CapitalInmobiliario.reduccionPorArrendamientoDeVivienda`).
3. Imputación de rentas inmobiliarias: art. 85, con la renta que el módulo del capital inmobiliario
   calcula para el conjunto de los inmuebles del contribuyente
   (`CapitalInmobiliario.rentaImputadaConjunta`): llega ya calculada en `Datos.imputacionesInmobiliarias`
   o se calcula aquí desde la lista `Datos.inmueblesImputados` (`imputacionesArt85`); las dos se suman,
   así que se usa una u otra.
4. Rendimientos de actividades económicas: arts. 27 a 32, con el rendimiento neto que determina
   `ActividadesEconomicas.rendimientoNetoActividad`.
5. Rendimientos del capital mobiliario: arts. 25 y 26, con los gastos deducibles del art. 26.1
   (`CapitalMobiliario.rendimientoNeto`) y clasificados con el art. 46
   (`BaseImponibleYLiquidable.claseDe`).
6. Ganancias y pérdidas patrimoniales: arts. 33 y 35, con la diferencia del art. 15.2.1.º
   (`BaseImponibleYLiquidable.RentasOrigen.gananciaPatrimonial`) y la exclusión de la ganancia exenta
   del art. 33.4 (`GananciasPatrimoniales.importeIntegrable`).
7. Base imponible: arts. 47 a 49, con la compensación del 25 % del art. 48
   (`SaldosGenerales.baseImponibleGeneral`) y la del art. 49.1 (`SaldosAhorro.baseImponible`).
8. Base liquidable: art. 50, con el orden de reducciones del art. 50.1 y el remanente del art. 55
   (`baseLiquidable`).
9. Mínimos: arts. 56 a 61 (`Minimos.minimoPersonalYFamiliar`) y el mínimo autonómico del art. 56.3
   (`Minimos.minimoPersonalYFamiliarAutonomico`).
10. Cuota íntegra estatal: arts. 62 y 63, y del ahorro del art. 66.1 (`cuotaIntegraEstatal`).
11. Cuota íntegra autonómica: arts. 73, 74 y 76 (`cuotaIntegraAutonomica`).
12. Deducciones y cuota líquida estatal: arts. 67 y 68 (`Deducciones.cuotaLiquidaEstatal`), y
    autonómica: art. 77 (`CuotaYEscalas.cuotaLiquidaAutonomica`).
13. Cuota líquida total del art. 79 y cuota diferencial con los pagos a cuenta de sus letras a) a e)
    (`CuotaYEscalas.cuotaLiquidaTotal`, `CuotaYEscalas.cuotaDiferencial`).

Seis escenarios completos —un asalariado, un asalariado que además arrienda una vivienda con la
reducción del art. 23.2, un inversor cuya base del ahorro se compensa hasta el tope del 25 por ciento,
un caso límite con el mínimo por encima de la base liquidable general que se queda sin base a la que
imputarse, el mismo caso absorbido por la base del ahorro y un contribuyente sin rentas del trabajo ni
del capital con un piso vacío y una actividad económica— están comprobados con `decide` paso a paso, y
un séptimo ejercicio con deducciones de los arts. 67, 68 y 77.

El flujo solo liquida lo que cada módulo sabe calcular: la imputación del art. 85 entra por el campo
`Datos.imputacionesInmobiliarias`, que recibe el importe ya calculado por
`CapitalInmobiliario.rentaImputadaConjunta`, y los rendimientos de actividades económicas por
`Datos.actividadesEconomicas`, que recibe el rendimiento neto ya determinado de los arts. 27 a 32. Los
dos son renta general por el art. 45 y van al compartimento a) del art. 48.

Las escalas autonómicas son parámetros: el art. 74.1.1.º remite a las escalas que «hayan sido aprobadas
por la Comunidad Autónoma» conforme a la Ley 22/2009 y la LIRPF no las fija. Los escenarios usan
`CuotaYEscalas.escalaGeneralEstatal` como escala autonómica general porque es la única escala general
que el texto consolidado fija, igual que hacen los ejemplos de `CuotaYEscalas`; no es una afirmación
sobre la escala de ninguna comunidad.

## Desajustes del modelo y lagunas encontrados

Fricción: las deducciones de los apartados 2, 3, 4 y 5 del art. 68 se reparten entre la cuota íntegra
estatal y la autonómica, y cada módulo lo calcula por su cuenta con una regla distinta para el céntimo
impar. `Deducciones.DeduccionesArt68.totalEstatal` resta del Estado `aplicarPB x 5000`, que es la mitad
truncada, de modo que a la comunidad le toca la mitad redondeada al alza. `CuotaYEscalas` trae el mismo
reparto en `mitadDeduccionesEstatal` y `mitadDeduccionesAutonomica`, pero con
`Criterios.centimoImparDeLaMitadAlEstado := true` por defecto, que da la mitad truncada a la comunidad
y la alzada al Estado: justo al revés. Encadenar los dos valores por defecto resta una vez menos el
céntimo impar, y el contribuyente paga un céntimo de más. El flujo recibe la bifurcación en
`Criterios.centimoImparDelArt68ALaComunidad`, que por defecto cierra el reparto (`elArt68SeRestaUnaSolaVez`);
con `false` se pierde el céntimo, como demuestra `elRepartoPorDefectoPierdeElCentimoImpar`.
Caso: 5 céntimos de base de donativos del art. 68.3. Con el reparto del flujo el Estado resta
`aplicarPB 5 5000 = 2` y la comunidad `(5+1)/2 = 3`, y se deducen los 5. Si la cuota líquida autonómica
se calcula con el criterio por defecto de `CuotaYEscalas`, la comunidad resta `5/2 = 2` y solo se
deducen 4: falta un céntimo.
Fuente: LIRPF arts. 67.1.b) y 77.1.a) (BOE-A-2006-20764): «El 50 por ciento del importe total de las
deducciones previstas en los apartados 2, 3, 4 y 5 del artículo 68». El 67.1.a) resta íntegras las de
los apartados 1 y 6 del art. 68, sin porcentaje. El texto fija el porcentaje pero no el redondeo del
céntimo impar.

Fricción: la base liquidable general es un saldo con signo en el módulo que la calcula y un importe sin
signo en el módulo que grava. `BaseImponibleYLiquidable.BaseLiquidable.general` es un `Saldo`, porque el
art. 50.1 permite que la base imponible general sea negativa y que esa pérdida se compense en los cuatro
ejercicios siguientes; `CuotaYEscalas.BasesLiquidables.general` es un `Centimos`, porque los arts. 63.1 y
74.1 solo aplican la escala a una base efectiva. El flujo pasa de una a otra con `partePositiva`, y solo
en el paso del gravamen: la pérdida sigue guardada en `Liquidacion.baseLiquidable`.
Caso: base imponible general de −1.000 euros y base del ahorro de 8.000. La base liquidable general es
−1.000 euros y se conserva como tal en `baseLiquidable`; los arts. 63.1 y 74.1 la ven como 0 y el mínimo
personal y familiar entero pasa a la base del ahorro. El flujo no puede, por sí solo, decidir cuánto de
esa pérdida se compensa en el ejercicio siguiente.
Fuente: LIRPF arts. 48, 50.1, 63.1.1.º y 74.1.1.º (BOE-A-2006-20764), y el distinto tratamiento del
saldo en cada uno.

Fricción: el reparto del mínimo personal y familiar del art. 56.2 se calcula dos veces. `Minimos.repartoArt56`
da la parte de la base general y la del ahorro sin limitar la segunda por la base del ahorro, y por eso
`Minimos.parteSinBase` mide aparte lo que no encuentra base; `CuotaYEscalas.minimoEnGeneral` y
`minimoEnAhorro` repiten el reparto limitando cada parte por su base liquidable, que es lo que necesitan
los arts. 63.1.2.º y 74.1.2.º para calcular la cuota. Las dos versiones coinciden en la parte general
(`repartoArt56_coincideConLaCuotaGeneral`) y difieren exactamente en el tope de la base del ahorro
(`repartoArt56_acotaLaParteDelAhorro`).
Caso: base liquidable general 0, base del ahorro 1.000 euros y mínimo 5.550. `repartoArt56` imputa
5.550 euros a la base del ahorro y `minimoEnAhorro` solo 1.000: las dos son fieles al texto y describen
cosas distintas, pero solo la segunda sirve para calcular la cuota.
Fuente: LIRPF art. 56.2 (BOE-A-2006-20764): «cuando la base liquidable general sea inferior al mínimo
personal y familiar, este formará parte de la base liquidable del ahorro en sus términos», sin decir qué
ocurre si el resto excede esa base.

Fricción: la escala autonómica general llega vacía por defecto. `CuotaYEscalas.EscalasAutonomicas` se
declara con `general := []`, de modo que la cuota íntegra autonómica del art. 73 de un escenario que no
fije la escala es cero, aunque la cuota íntegra estatal del art. 62 sea positiva. El flujo no puede
rellenarla: el art. 74.1.1.º remite a las escalas aprobadas por cada comunidad conforme a la Ley 22/2009.
Caso: el escenario `asalariadoSimple` con `escalas := {}` da una cuota íntegra estatal de 2.425,50 euros
y una autonómica de 0, cuando la misma escala estatal aplicada como autonómica da 2.425,50 en las dos.
Fuente: LIRPF art. 74.1.1.º (BOE-A-2006-20764) y Ley 22/2009, de 18 de diciembre, a la que remite; el
art. 76 sí fija la escala del ahorro y por eso `EscalasAutonomicas.ahorro` no viene vacía.

Fricción: el art. 99.5 limita qué retención es deducible y el art. 79.1.e) la resta sin mirar cómo se
practicó. `PagosACuenta.retencionDeducible` aplica la elevación al íntegro del art. 99.5 y decide entre
lo retenido y lo que debió retenerse según quién causó el defecto; `CuotaYEscalas.MinoracionesCuotaDiferencial`
recibe el importe ya resuelto en sus campos y no llama a esa función, de modo que el encadenamiento es
responsabilidad del flujo y ningún módulo lo comprueba.
Caso: una paga de 3.000 euros de una Administración Pública satisfecha sin retención por error de la
habilitación. El flujo debe pasar a `retencionesEIngresosACuenta` el resultado de `retencionDeducible`,
que es 0; si pasa la retención que debió practicarse, 570 euros, la cuota diferencial baja en esa cuantía.
Fuente: LIRPF arts. 79.1.e) y 99.5 (BOE-A-2006-20764).

Laguna: el art. 56.2 imputa el mínimo personal y familiar a las dos bases liquidables y no dice qué
ocurre con la parte que excede de las dos. `Minimos.parteSinBase` la mide y el flujo la expone en
`Liquidacion.minimoSinBase`, pero no la traslada a ningún sitio: no reduce la cuota de los ejercicios
siguientes ni la de este, y el texto tampoco lo manda. El efecto práctico coincide con el texto —el
contribuyente no paga nada—, pero el modelo no puede afirmar que esa parte esté «consumida».
Caso: base liquidable general de 1.698 euros, base del ahorro de 1.000 y mínimo de 5.550. Las dos cuotas
íntegras son 0 y `minimoSinBase` es 2.852 euros, que no vuelven a aparecer en ningún paso posterior.
Fuente: LIRPF art. 56.2 frente a los arts. 63.1.1.º y 74.1.1.º (BOE-A-2006-20764), que solo aplican la
escala a la base liquidable efectiva.
-/

namespace LeyEspanola.IRPF.Liquidacion

open LeyEspanola.IRPF

/-! ## Criterios interpretativos del encadenamiento -/

/-- Bifurcaciones interpretativas que el encadenamiento de los módulos deja abiertas. No son criterios
nuevos sobre el texto: son desacuerdos entre dos módulos sobre el mismo precepto, que el flujo ha de
resolver para poder sumar las dos cuotas. -/
structure Criterios where
  /-- Reparto del céntimo impar de la mitad de las deducciones de los apartados 2 a 5 del art. 68 entre
  las cuotas íntegras estatal y autonómica (arts. 67.1.b) y 77.1.a). `true` = la comunidad resta la
  mitad redondeada al alza, que es el complemento exacto de la mitad truncada que le da al Estado
  `Deducciones.DeduccionesArt68.totalEstatal` (lectura adoptada por el flujo); `false` = se usa el
  criterio por defecto de `CuotaYEscalas`, que también da la mitad truncada a la comunidad y deja un
  céntimo sin deducir.
  Caso: 5 céntimos de base de donativos del art. 68.3. Con `true` se deducen los 5 (Estado 2, comunidad
  3); con `false` se deducen 4 (Estado 2, comunidad 2).
  Fuente: LIRPF arts. 67.1.b) y 77.1.a) (BOE-A-2006-20764): «El 50 por ciento del importe total de las
  deducciones previstas en los apartados 2, 3, 4 y 5 del artículo 68». -/
  centimoImparDelArt68ALaComunidad : Bool := true

/-- [LIRPF 67.1.b)] [LIRPF 77.1.a)] Criterios del gravamen autonómico que corresponden a los del flujo:
la comunidad resta la mitad alzada del art. 68 justo cuando el flujo le da el céntimo impar. -/
def criteriosAutonomicos (c : Criterios := {}) : CuotaYEscalas.Criterios :=
  { centimoImparDeLaMitadAlEstado := !c.centimoImparDelArt68ALaComunidad }

/-! ## Los datos del contribuyente -/

/-- Datos de partida de la liquidación: las rentas de cada fuente con sus gastos, las reducciones de la
base imponible, las circunstancias personales y familiares que fijan el mínimo, las escalas
autonómicas, las deducciones y los pagos a cuenta. Cada campo es una entrada de un módulo anterior; el
flujo solo los conecta. -/
structure Datos where
  /-- [LIRPF 17] Rendimiento íntegro del trabajo. -/
  trabajoIntegro : Centimos := 0
  /-- [LIRPF 19.2] Gastos deducibles del trabajo y circunstancias del art. 19.2.f). -/
  trabajoGastos : RendimientosTrabajo.GastosDeducibles := {}
  /-- [LIRPF 20] Rentas distintas del trabajo, excluidas las exentas, que condicionan la reducción del
  art. 20. -/
  rentasDistintasDelTrabajoNoExentas : Centimos := 0
  /-- [LIRPF 22.2] Rendimiento íntegro del capital inmobiliario. -/
  inmobiliarioIntegros : Centimos := 0
  /-- [LIRPF 23.1] Gastos deducibles del capital inmobiliario. -/
  inmobiliarioGastos : List CapitalInmobiliario.Gasto := []
  /-- [LIRPF 23.1.a.1.º] Excesos de los cuatro ejercicios anteriores pendientes de deducir. -/
  inmobiliarioExcesosPendientes : CapitalInmobiliario.ExcesosPendientes := {}
  /-- [LIRPF 23.2] Contrato de arrendamiento de vivienda, si el inmueble se destina a ella. -/
  inmobiliarioArrendamiento : Option CapitalInmobiliario.ArrendamientoDeVivienda := none
  /-- [LIRPF 23.2] Parte del rendimiento neto regularizada en un procedimiento de verificación,
  comprobación limitada o inspección, que queda fuera de la reducción. -/
  inmobiliarioRegularizado : Centimos := 0
  /-- Criterios del módulo del capital inmobiliario que el flujo hereda. -/
  inmobiliarioCriterios : CapitalInmobiliario.Criterios := {}
  /-- [LIRPF 45] [LIRPF 85] Renta imputada por los bienes inmuebles urbanos del contribuyente: el
  importe que devuelve `CapitalInmobiliario.rentaImputadaConjunta` para los inmuebles del contribuyente
  en el período impositivo. Si el inmueble tiene varios titulares, la parte que corresponde a este la
  da `CapitalInmobiliario.rentaImputadaAlTitular` (art. 85.2) y es esa la que se pasa aquí: el flujo no
  repite la atribución. El art. 45 la hace renta general y el art. 48.a) la integra en el compartimento
  a) sin limitación alguna. -/
  imputacionesInmobiliarias : Centimos := 0
  /-- [LIRPF 27] [LIRPF 28] [LIRPF 45] Rendimiento neto de las actividades económicas de los arts. 27
  a 32, que formaliza `ActividadesEconomicas.rendimientoNetoActividad`; va a la renta general por el
  art. 45 y al compartimento a) del art. 48. -/
  actividadesEconomicas : Saldo := 0
  /-- [LIRPF 25] Rendimiento íntegro del capital mobiliario. -/
  capitalMobiliarioIntegros : Centimos := 0
  /-- [LIRPF 26.1] Gastos del capital mobiliario, de los que solo se deducen los que admite el art. 26.1
  para su clase de rendimiento. -/
  capitalMobiliarioGastos : List CapitalMobiliario.Gasto := []
  /-- [LIRPF 26.1] Clase de rendimiento del capital mobiliario, que decide qué gastos son deducibles. -/
  claseCapitalMobiliario : CapitalMobiliario.ClaseRendimientoNeto := .valoresNegociables
  /-- [LIRPF 46] Origen de los rendimientos del capital mobiliario, del que `claseDe` deriva si van a la
  renta general o a la del ahorro. -/
  origenCapitalMobiliario : BaseImponibleYLiquidable.OrigenRenta := .capitalMobiliario .uno
  /-- [LIRPF 33] [LIRPF 35] Valor de transmisión de los elementos patrimoniales transmitidos. -/
  valorDeTransmision : Centimos := 0
  /-- [LIRPF 35] Valor de adquisición de los elementos patrimoniales transmitidos. -/
  valorDeAdquisicion : Centimos := 0
  /-- [LIRPF 33.4] La ganancia o pérdida patrimonial derivada de la transmisión está exenta, de modo
  que no se integra en la base imponible. -/
  gananciaExenta : Bool := false
  /-- [LIRPF 33] [LIRPF 45] Ganancia o pérdida patrimonial no derivada de una transmisión. -/
  gananciaSinTransmision : Saldo := 0
  /-- [LIRPF 50.1] Reducciones de la base imponible general, en el orden de los arts. 51 a 55. -/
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
  /-- [LIRPF 85.1] Ejercicio a que se refiere la liquidación. El art. 85.1 tiene dos redacciones —el tipo
  único hasta 2026 y la escala desde el 1 de enero de 2027— y el año decide cuál se aplica. -/
  anioImpositivo : Nat := 2025
  /-- [LIRPF 85.1] Inmuebles urbanos no arrendados ni afectos a actividades económicas, excluida la vivienda
  habitual, por los que el contribuyente imputa renta, con sus días de posesión en el período. -/
  inmueblesImputados : List CapitalInmobiliario.Inmueble := []
  /-- [LIRPF 85.1] Año de la última revisión catastral de los inmuebles, que decide el porcentaje de
  imputación mientras rige el tipo único. -/
  revisionCatastral : CapitalInmobiliario.AnioDeRevisionCatastral := none
  /-- [LIRPF 99.5, párrafo segundo] Retenciones e ingresos a cuenta que no se practicaron, o se
  practicaron por un importe inferior al debido, por causa imputable exclusivamente al retenedor: el
  perceptor «deducirá de la cuota la cantidad que debió ser retenida». No es una letra del art. 79 —por eso
  no viaja en `minoraciones`—: el modelo 100 la resta de la cuota líquida incrementada total en su casilla
  `[0591]`, antes de los pagos a cuenta de `[0609]`. -/
  retencionesNoPracticadas : Centimos := 0
  /-- [LIRPF 79] Pagos a cuenta y demás importes que minoran la cuota líquida total. -/
  minoraciones : CuotaYEscalas.MinoracionesCuotaDiferencial := {}

/-! ## Auxiliares aritméticos -/

/-- Un saldo no positivo tiene parte positiva nula: es la truncación que el flujo hace al pasar de la base
liquidable general al gravamen de los arts. 63.1.1.º y 74.1.1.º. -/
theorem partePositiva_de_noPositivo {s : Saldo} (h : s ≤ 0) : partePositiva s = 0 := by
  cases s with
  | ofNat n =>
    have hn : n = 0 := Nat.le_zero.mp (Int.ofNat_le.mp h)
    rw [hn]
    rfl
  | negSucc n => rfl

/-- La mitad del art. 67.1.b) en puntos básicos es la división entera por dos: `aplicarPB x 5000 = x / 2`. -/
theorem aplicarPB_mitad (x : Centimos) : aplicarPB x 5000 = x / 2 :=
  Nat.mul_div_mul_right (m := 5000) x 2 (by decide)

/-- La mitad de un impar redondeada a la baja: `(2 * q + 1) / 2 = q`. -/
theorem div2_dosMasUno (q : Nat) : (2 * q + 1) / 2 = q := by
  have h : 0 < 2 := by decide
  rw [Nat.mul_add_div h q 1, Nat.div_eq_of_lt (show (1 : Nat) < 2 by decide), Nat.add_zero]

/-- Las dos mitades de la mitad del art. 67.1.b) de un importe cualquiera reconstruyen su total:
`x / 2 + (x + 1) / 2 = x`. Se separa por la paridad de `x`: par, y los dos cocientes son `x / 2`; impar,
y el segundo es `x / 2 + 1`. -/
theorem div2_add_div2_succ (x : Nat) : x / 2 + (x + 1) / 2 = x := by
  have hpos : 0 < 2 := by decide
  have hq : x = 2 * (x / 2) + x % 2 := (Nat.div_add_mod x 2).symm
  rcases Nat.mod_two_eq_zero_or_one x with h | h
  · obtain ⟨q, rfl⟩ : ∃ q, x = 2 * q := ⟨x / 2, by omega⟩
    rw [Nat.mul_div_cancel_left q hpos, div2_dosMasUno q, Nat.two_mul]
  · obtain ⟨q, rfl⟩ : ∃ q, x = 2 * q + 1 := ⟨x / 2, by omega⟩
    rw [div2_dosMasUno q]
    rw [show 2 * q + 1 + 1 = 2 * (q + 1) by omega]
    rw [Nat.mul_div_cancel_left (q + 1) hpos, Nat.two_mul]
    exact (Nat.add_assoc q q 1).symm

/-- El resultado a ingresar menos el resultado a devolver reconstruye la cuota diferencial con signo,
porque a lo sumo uno de los dos es positivo. -/
theorem int_ofNat_sub_sub (a b : Nat) :
    ((a - b : Nat) : Int) - ((b - a : Nat) : Int) = (a : Int) - (b : Int) := by
  rcases Nat.le_total a b with h | h
  · rw [Nat.sub_eq_zero_of_le h]
    have hb : ((b - a : Nat) : Int) = (b : Int) - (a : Int) := by omega
    rw [hb]; omega
  · rw [Nat.sub_eq_zero_of_le h]
    have ha : ((a - b : Nat) : Int) = (a : Int) - (b : Int) := by omega
    rw [ha]; omega

/-! ## Rendimientos: arts. 15.2, 17 a 23, 25, 26, 33 y 35 -/

/-- [LIRPF 15.2.1.º] Ganancia o pérdida patrimonial de una transmisión: valor de transmisión menos valor
de adquisición, con la definición de `BaseImponibleYLiquidable.RentasOrigen`. -/
def gananciaDeLaTransmision (valorTransmision valorAdquisicion : Centimos) : Saldo :=
  BaseImponibleYLiquidable.RentasOrigen.gananciaPatrimonial
    { ingresosComputables := 0
      gastosDeducibles := 0
      valorTransmision := valorTransmision
      valorAdquisicion := valorAdquisicion }

/-- [LIRPF 17] [LIRPF 19] [LIRPF 20] Rendimiento neto del trabajo tras la reducción por obtención de
rendimientos del trabajo. -/
def rendimientoTrabajo (d : Datos) : Saldo :=
  RendimientosTrabajo.rendimientoNetoTrasReduccion20 d.trabajoGastos d.trabajoIntegro
    d.rentasDistintasDelTrabajoNoExentas

/-- [LIRPF 23.1] Rendimiento neto del capital inmobiliario antes de las reducciones del art. 23.2. -/
def rendimientoInmobiliarioNeto (d : Datos) : Saldo :=
  CapitalInmobiliario.rendimientoNetoDel23punto1 d.inmobiliarioIntegros d.inmobiliarioGastos
    d.inmobiliarioExcesosPendientes d.inmobiliarioCriterios

/-- [LIRPF 23.2] Reducción por arrendamiento de vivienda, calculada sobre el rendimiento neto positivo del
art. 23.1. -/
def reduccionInmobiliaria (d : Datos) : Centimos :=
  match d.inmobiliarioArrendamiento with
  | none => 0
  | some a =>
    CapitalInmobiliario.reduccionPorArrendamientoDeVivienda a
      (partePositiva (rendimientoInmobiliarioNeto d)) d.inmobiliarioRegularizado d.inmobiliarioCriterios

/-- [LIRPF 23] Rendimiento neto del capital inmobiliario tras la reducción del art. 23.2. -/
def rendimientoInmobiliario (d : Datos) : Saldo :=
  rendimientoInmobiliarioNeto d - (reduccionInmobiliaria d : Saldo)

/-- [LIRPF 85.1] Rentas imputadas por los inmuebles urbanos no arrendados ni afectos a actividades
económicas: la escala del texto consolidado se aplica una sola vez sobre la suma de los valores catastrales
de todos ellos, no inmueble a inmueble. La regla no se repite aquí: es la única de
`CapitalInmobiliario.rentaImputadaConjunta`, que aplica la redacción del art. 85 que corresponde al
ejercicio.

Caso: dos pisos urbanos de 60.000 euros de valor catastral imputan, con la redacción con efectos desde
2027, 1.400 euros —1.100 del primer tramo y el 1,5 por ciento de los 20.000 restantes— y no los 1.320 que
daría aplicar la escala a cada uno por separado.
Fuente: LIRPF art. 85.1, texto consolidado (BOE-A-2006-20764), consultado en la API de legislación
consolidada del BOE
(https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2006-20764/texto/bloque/a85). -/
def imputacionesArt85 (d : Datos) : Centimos :=
  CapitalInmobiliario.rentaImputadaConjunta d.inmueblesImputados d.anioImpositivo d.revisionCatastral

/-- [LIRPF 25] [LIRPF 26.1] Rendimiento neto del capital mobiliario, antes de repartirlo entre las dos
clases de renta: el íntegro menos los gastos que el art. 26.1 admite para su clase. -/
def capitalMobiliario (d : Datos) : Saldo :=
  CapitalMobiliario.rendimientoNeto d.claseCapitalMobiliario d.capitalMobiliarioIntegros
    d.capitalMobiliarioGastos

/-- [LIRPF 46] ¿Va a la base del ahorro la renta de este origen? Lo decide la clasificación del art. 46
que declara `BaseImponibleYLiquidable.claseDe`. -/
def vaALaBaseDelAhorro (o : BaseImponibleYLiquidable.OrigenRenta) : Bool :=
  decide (BaseImponibleYLiquidable.claseDe o = ClaseRenta.ahorro)

/-- [LIRPF 25] [LIRPF 26] [LIRPF 46.a)] Parte del capital mobiliario que se integra en la base del
ahorro: la de los apartados 1, 2 y 3 del art. 25. -/
def capitalMobiliarioDelAhorro (d : Datos) : Saldo :=
  if vaALaBaseDelAhorro d.origenCapitalMobiliario then capitalMobiliario d else 0

/-- [LIRPF 25] [LIRPF 26] [LIRPF 45] Parte del capital mobiliario que se integra en la renta general. -/
def capitalMobiliarioGeneral (d : Datos) : Saldo :=
  if vaALaBaseDelAhorro d.origenCapitalMobiliario then 0 else capitalMobiliario d

/-- [LIRPF 33] [LIRPF 33.4] [LIRPF 35] Ganancia o pérdida patrimonial derivada de una transmisión, sin
integrar la parte exenta. -/
def gananciaDeTransmision (d : Datos) : Saldo :=
  GananciasPatrimoniales.importeIntegrable d.gananciaExenta
    (gananciaDeLaTransmision d.valorDeTransmision d.valorDeAdquisicion)

/-! ## Base imponible: arts. 47 a 49 -/

/-- [LIRPF 45] [LIRPF 47.2] [LIRPF 48] Saldos generales: en el compartimento a) los rendimientos del
trabajo, del capital inmobiliario y de actividades económicas, la parte general del capital mobiliario y
las imputaciones de renta inmobiliaria del art. 85 —todo lo que el art. 45 hace renta general—, y en el
b) las ganancias y pérdidas patrimoniales no derivadas de transmisión. El art. 48.a) manda integrar y
compensar «sin limitación alguna» el compartimento a) antes de que el saldo negativo del b) se compense
con el 25 por ciento de su saldo positivo, de modo que la imputación y la actividad económica ensanchan
ese tope.
Caso: una imputación inmobiliaria de 618,79 euros y un rendimiento de actividades económicas de 5.000
euros dan un compartimento a) de 5.618,79 y un tope del 25 por ciento de 1.404,69; sin la imputación el
tope sería 1.250 euros.
Fuente: LIRPF arts. 45 y 48.a), en los que las «imputaciones de renta a que se refieren los artículos 85,
91, 92 y 95» forman la renta general y se integran en el saldo del compartimento a) sin limitación. La imputación
entra por `Datos.imputacionesInmobiliarias` (importe ya calculado) o por `imputacionesArt85` (desde la
lista de inmuebles); las dos se suman, así que se usa una u otra. -/
def saldosGenerales (d : Datos) : BaseImponibleYLiquidable.SaldosGenerales :=
  { compartimentoA := rendimientoTrabajo d + rendimientoInmobiliario d + capitalMobiliarioGeneral d +
      (d.imputacionesInmobiliarias : Saldo) + (imputacionesArt85 d : Saldo) +
      d.actividadesEconomicas
    compartimentoB := d.gananciaSinTransmision }

/-- [LIRPF 49.1] Saldos del ahorro: los rendimientos del capital mobiliario de los apartados 1 a 3 del
art. 25 en el compartimento a) y las ganancias y pérdidas por transmisión en el b). -/
def saldosAhorro (d : Datos) : BaseImponibleYLiquidable.SaldosAhorro :=
  { rendimientosCapitalMobiliario := capitalMobiliarioDelAhorro d
    gananciasPerdidasTransmision := gananciaDeTransmision d }

/-- [LIRPF 47.1] [LIRPF 48] [LIRPF 49] Base imponible, con la compensación del 25 por ciento del art. 48
y la cruzada del art. 49.1 ya practicadas. -/
def baseImponible (d : Datos) : BaseImponibleYLiquidable.BaseImponible :=
  { general := (saldosGenerales d).baseImponibleGeneral
    ahorro := (saldosAhorro d).baseImponible }

/-! ## Base liquidable y mínimos: arts. 50 a 61 -/

/-- [LIRPF 50.1] [LIRPF 50.2] Base liquidable, con las reducciones de los arts. 51 a 55 en su orden y el
remanente del art. 55 que pasa a la base del ahorro. -/
def baseLiquidable (d : Datos) : BaseImponibleYLiquidable.BaseLiquidable :=
  BaseImponibleYLiquidable.baseLiquidable (baseImponible d).general (baseImponible d).ahorro
    d.reducciones

/-- [LIRPF 56.1] Mínimo personal y familiar del contribuyente. -/
def minimo (d : Datos) : Centimos :=
  Minimos.minimoPersonalYFamiliar d.circunstancias

/-- [LIRPF 56.3] Mínimo personal y familiar del gravamen autonómico, con el ajuste de la comunidad. -/
def minimoAutonomico (d : Datos) : Centimos :=
  Minimos.minimoPersonalYFamiliarAutonomico d.circunstancias

/-- Parte del mínimo personal y familiar que no encuentra base liquidable a la que imputarse, con la
medida del art. 56.2 que declara `Minimos.parteSinBase`. -/
def minimoSinBase (d : Datos) : Centimos :=
  Minimos.parteSinBase (partePositiva (baseLiquidable d).general) (baseLiquidable d).ahorro (minimo d)

/-- [LIRPF 62] [LIRPF 73] Bases liquidables en los tipos que piden los arts. 63.1, 66.1, 74.1 y 76: la
general como importe no negativo y la del ahorro tal cual. -/
def bases (d : Datos) : CuotaYEscalas.BasesLiquidables :=
  { general := partePositiva (baseLiquidable d).general
    ahorro := (baseLiquidable d).ahorro }

/-! ## Cuota íntegra: arts. 62 a 66 y 73 a 76 -/

/-- [LIRPF 62] [LIRPF 63.1] [LIRPF 66.1] Cuota íntegra estatal: la de la base general y la de la del
ahorro, cada una con la minoración del mínimo del art. 56.2. -/
def cuotaIntegraEstatal (d : Datos) : Centimos :=
  CuotaYEscalas.cuotaIntegraEstatal (bases d) (minimo d)

/-- [LIRPF 73] [LIRPF 74.1] [LIRPF 76] Cuota íntegra autonómica: la de la base general con la escala de
la comunidad y la de la base del ahorro con la del art. 76. -/
def cuotaIntegraAutonomica (d : Datos) : Centimos :=
  CuotaYEscalas.cuotaIntegraAutonomica d.escalas (bases d) (minimoAutonomico d)

/-- Suma de las dos cuotas íntegras, que es lo que minoran las deducciones de los arts. 67 y 77. -/
def cuotaIntegraTotal (d : Datos) : Centimos :=
  cuotaIntegraEstatal d + cuotaIntegraAutonomica d

/-! ## Cuota líquida: arts. 67, 68 y 77 -/

/-- [LIRPF 67.1.a)] [LIRPF 67.1.b)] Cuota líquida estatal: la cuota íntegra estatal menos las deducciones
del art. 68 con la regla del art. 67.1, que resta íntegros los apartados 1 y 6 —letra a)— y al 50 por
ciento los apartados 2 a 5 —letra b)—. El céntimo impar no llega aquí: el reparto del art. 68 lo absorbe
la cuota autonómica. -/
def cuotaLiquidaEstatal (d : Datos) : Centimos :=
  Deducciones.cuotaLiquidaEstatal (cuotaIntegraEstatal d) d.deduccionesArt68

/-- [LIRPF 77.1] Deducciones que minoran la cuota íntegra autonómica: la mitad de las de los apartados 2
a 5 del art. 68, que salen del reparto del art. 68, más las establecidas por la comunidad. -/
def deduccionesAutonomicas (d : Datos) : CuotaYEscalas.DeduccionesAutonomicas :=
  { estatalesAp2a5 := d.deduccionesArt68.parteAlCincuenta
    autonomicas := d.deduccionesDeLaComunidad }

/-- [LIRPF 77.1] [LIRPF 77.2] Cuota líquida autonómica. -/
def cuotaLiquidaAutonomica (c : Criterios) (d : Datos) : Centimos :=
  CuotaYEscalas.cuotaLiquidaAutonomica (cuotaIntegraAutonomica d) (deduccionesAutonomicas d)
    (criteriosAutonomicos c)

/-! ## Cuota diferencial: art. 79 -/

/-- [LIRPF 79] Cuota líquida total del Impuesto: la suma de las cuotas líquidas estatal y autonómica. -/
def cuotaLiquidaTotal (c : Criterios) (d : Datos) : Centimos :=
  CuotaYEscalas.cuotaLiquidaTotal (cuotaLiquidaEstatal d) (cuotaLiquidaAutonomica c d)

/-- [LIRPF 79] Cuota diferencial: la cuota líquida total minorada en los importes de las letras a) a e). -/
def cuotaDiferencial (c : Criterios) (d : Datos) : Saldo :=
  CuotaYEscalas.cuotaDiferencial (cuotaLiquidaTotal c d) d.minoraciones

/-- [LIRPF 79] Resultado a ingresar de la liquidación. -/
def aIngresar (c : Criterios) (d : Datos) : Centimos :=
  CuotaYEscalas.aIngresar (cuotaLiquidaTotal c d) d.minoraciones

/-- [LIRPF 79] Resultado a devolver de la liquidación. -/
def aDevolver (c : Criterios) (d : Datos) : Centimos :=
  CuotaYEscalas.aDevolver (cuotaLiquidaTotal c d) d.minoraciones

/-! ## La liquidación completa -/

/-- El resultado de cada paso de la liquidación, en el orden en que los encadena el art. 15.2. -/
structure Liquidacion where
  /-- [LIRPF 17] [LIRPF 19] [LIRPF 20] Rendimiento neto del trabajo tras la reducción del art. 20. -/
  rendimientoTrabajo : Saldo
  /-- [LIRPF 22] [LIRPF 23] Rendimiento neto del capital inmobiliario, ya reducido por el art. 23.2. -/
  rendimientoInmobiliario : Saldo
  /-- [LIRPF 85] Renta imputada por los inmuebles del contribuyente. -/
  imputacionesInmobiliarias : Centimos
  /-- [LIRPF 27] [LIRPF 28] Rendimiento neto de las actividades económicas de los arts. 27 a 32. -/
  actividadesEconomicas : Saldo
  /-- [LIRPF 25] [LIRPF 26] Capital mobiliario que va a la renta general. -/
  capitalMobiliarioGeneral : Saldo
  /-- [LIRPF 33] Ganancia o pérdida patrimonial no derivada de una transmisión. -/
  gananciaNoTransmision : Saldo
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

/-- La liquidación completa: cada paso con la definición del módulo que lo formaliza. -/
def liquidacion (d : Datos) (c : Criterios := {}) : Liquidacion where
  rendimientoTrabajo := rendimientoTrabajo d
  rendimientoInmobiliario := rendimientoInmobiliario d
  imputacionesInmobiliarias := d.imputacionesInmobiliarias
  actividadesEconomicas := d.actividadesEconomicas
  capitalMobiliarioGeneral := capitalMobiliarioGeneral d
  gananciaNoTransmision := d.gananciaSinTransmision
  baseImponible := baseImponible d
  baseLiquidable := baseLiquidable d
  minimo := minimo d
  minimoAutonomico := minimoAutonomico d
  minimoSinBase := minimoSinBase d
  bases := bases d
  cuotaIntegraEstatal := cuotaIntegraEstatal d
  cuotaIntegraAutonomica := cuotaIntegraAutonomica d
  cuotaIntegraTotal := cuotaIntegraTotal d
  cuotaLiquidaEstatal := cuotaLiquidaEstatal d
  cuotaLiquidaAutonomica := cuotaLiquidaAutonomica c d
  cuotaLiquidaTotal := cuotaLiquidaTotal c d
  cuotaDiferencial := cuotaDiferencial c d
  aIngresar := aIngresar c d
  aDevolver := aDevolver c d

/-! ## Los escenarios -/

/-- Asalariado con 30.000 euros de sueldo, 2.000 de cotizaciones y 200 de cuota sindical, sin cargas
familiares. -/
def asalariadoSimple : Datos where
  trabajoIntegro := euros 30000
  trabajoGastos := { cotizacionesSeguridadSocial := euros 2000, cuotasSindicales := euros 200 }
  escalas := { general := CuotaYEscalas.escalaGeneralEstatal }
  minoraciones := { retencionesEIngresosACuenta := euros 6000 }

/-- Asalariado con 24.000 euros de sueldo que además arrienda una vivienda por 12.000 euros, con 1.000
de intereses, 500 de reparaciones, 200 de tributos y 3.000 de amortización: el art. 23.2 reduce el
rendimiento neto a la mitad. -/
def asalariadoConAlquilerDeVivienda : Datos where
  trabajoIntegro := euros 24000
  trabajoGastos := { cotizacionesSeguridadSocial := euros 1800 }
  inmobiliarioIntegros := CapitalInmobiliario.rendimientoIntegro
    { importePorTodosLosConceptos := euros 12000 }
  inmobiliarioGastos :=
    [ .interesesYFinanciacion (euros 1000)
    , .reparacionYConservacion (euros 500)
    , .tributosTasasYRecargos (euros 200) true false
    , .amortizacionDelInmueble (euros 3000) (euros 200000) (euros 60000) ]
  inmobiliarioArrendamiento :=
    some { fechaDeCelebracion := ⟨2026, 1, 1⟩
           rentaInicial := euros 12000
           ultimaRentaDelContratoAnteriorActualizada := euros 12000
           nuevoContratoDelMismoArrendador := true }
  escalas := { general := CuotaYEscalas.escalaGeneralEstatal }
  minoraciones := { retencionesEIngresosACuenta := euros 3000 }

/-- Inversor sin rentas del trabajo: 40.000 euros de rendimientos del capital mobiliario del ahorro y una
pérdida patrimonial de 10.000 por una transmisión. El art. 49.1 solo deja compensar el 25 por ciento de
los 40.000, de modo que la base del ahorro es 30.000 y la pérdida queda agotada. -/
def inversorConCompensacionDelAhorro : Datos where
  capitalMobiliarioIntegros := euros 40000
  origenCapitalMobiliario := .capitalMobiliario .dos
  valorDeTransmision := euros 3000
  valorDeAdquisicion := euros 13000
  escalas := { general := CuotaYEscalas.escalaGeneralEstatal }
  minoraciones := { retencionesEIngresosACuenta := euros 7600 }

/-- Caso límite: 12.000 euros de sueldo con la reducción del art. 20 y 1.000 euros de capital mobiliario
del ahorro. El mínimo de 5.550 supera la base liquidable general de 1.698 y la parte del ahorro que no
cabe se queda sin base a la que imputarse. -/
def minimoQueNoEncuentraBase : Datos where
  trabajoIntegro := euros 12000
  trabajoGastos := { cotizacionesSeguridadSocial := euros 1000 }
  capitalMobiliarioIntegros := euros 1000
  origenCapitalMobiliario := .capitalMobiliario .dos
  escalas := { general := CuotaYEscalas.escalaGeneralEstatal }
  minoraciones := { retencionesEIngresosACuenta := euros 600 }

/-- El mismo contribuyente del caso límite con 5.000 euros de capital mobiliario del ahorro: el mínimo
sigue superando la base liquidable general y la parte del ahorro que resta sí cabe en la base del ahorro,
de modo que la cuota deja de ser nula. -/
def minimoSuperiorALaBaseGeneral : Datos where
  trabajoIntegro := euros 12000
  trabajoGastos := { cotizacionesSeguridadSocial := euros 1000 }
  capitalMobiliarioIntegros := euros 5000
  origenCapitalMobiliario := .capitalMobiliario .dos
  escalas := { general := CuotaYEscalas.escalaGeneralEstatal }
  minoraciones := { retencionesEIngresosACuenta := euros 600 }

/-- Piso vacío de 30.939,50 euros de valor catastral en un municipio sin revisión catastral, poseído todo
2025: el art. 85.1 imputa el 2 por ciento, 618,79 euros. -/
def pisoVacio : CapitalInmobiliario.Inmueble where
  clase := .urbano
  valorCatastral := some (euros 30939 + 50)
  diasDePosesionEnElPeriodo := 365

/-- Contribuyente sin rentas del trabajo ni del capital mobiliario: el piso vacío del art. 85, una
actividad económica con 5.000 euros de rendimiento neto y una pérdida patrimonial de 4.000 euros no
derivada de una transmisión. Los dos primeros van al compartimento a) del art. 48 y el tercero al b), de
modo que la pérdida solo se compensa hasta el 25 por ciento del saldo positivo de a). -/
def pisoVacioYActividadEconomica : Datos where
  imputacionesInmobiliarias := CapitalInmobiliario.rentaImputadaConjunta [pisoVacio] 2025 none
  actividadesEconomicas := eurosInt 5000
  gananciaSinTransmision := eurosInt (-4000)
  escalas := { general := CuotaYEscalas.escalaGeneralEstatal }
  minoraciones := { retencionesEIngresosACuenta := euros 1200 }

/-- Asalariado con 40.000 euros de sueldo que deduce 34.973 céntimos del art. 68.6 por el alquiler de su
vivienda habitual y 1.000 euros de donativos del art. 68.3, más 200 euros de deducción autonómica. -/
def conDeduccionesDelArt68 : Datos where
  trabajoIntegro := euros 40000
  trabajoGastos := { cotizacionesSeguridadSocial := euros 2500 }
  escalas := { general := CuotaYEscalas.escalaGeneralEstatal }
  deduccionesArt68 :=
    { alquilerVivienda := Deducciones.deduccionAlquiler686
        { baseImponible := euros 30000, importeAlquiler := euros 6000 }
      donativos := euros 1000 }
  deduccionesDeLaComunidad := euros 200
  minoraciones := { retencionesEIngresosACuenta := euros 9000 }

/-! ### Escenario 1: asalariado simple -/

example : rendimientoTrabajo asalariadoSimple = euros 25800 := by decide
example : (baseImponible asalariadoSimple).general = eurosInt 25800 := by decide
example : (baseLiquidable asalariadoSimple).general = eurosInt 25800 := by decide
example : (baseLiquidable asalariadoSimple).ahorro = 0 := by decide
example : minimo asalariadoSimple = euros 5550 := by decide
example : (bases asalariadoSimple).ahorro = 0 := by decide
example : cuotaIntegraEstatal asalariadoSimple = 242550 := by decide
example : cuotaIntegraAutonomica asalariadoSimple = 242550 := by decide
example : (liquidacion asalariadoSimple).cuotaIntegraTotal = 485100 := by decide
example : (liquidacion asalariadoSimple).cuotaLiquidaTotal = 485100 := by decide
example : (liquidacion asalariadoSimple).cuotaDiferencial = -114900 := by decide
example : (liquidacion asalariadoSimple).aIngresar = 0 := by decide
example : (liquidacion asalariadoSimple).aDevolver = euros 1149 := by decide

/-! ### Escenario 2: asalariado que arrienda una vivienda con la reducción del art. 23.2 -/

example : rendimientoInmobiliarioNeto asalariadoConAlquilerDeVivienda = euros 7300 := by decide
example : reduccionInmobiliaria asalariadoConAlquilerDeVivienda = euros 3650 := by decide
example : rendimientoInmobiliario asalariadoConAlquilerDeVivienda = euros 3650 := by decide
example : rendimientoTrabajo asalariadoConAlquilerDeVivienda = euros 20200 := by decide
example : (baseImponible asalariadoConAlquilerDeVivienda).general = eurosInt 23850 := by decide
example : (baseLiquidable asalariadoConAlquilerDeVivienda).general = eurosInt 23850 := by decide
example : cuotaIntegraEstatal asalariadoConAlquilerDeVivienda = 213300 := by decide
example : (liquidacion asalariadoConAlquilerDeVivienda).cuotaLiquidaTotal = 426600 := by decide
example : (liquidacion asalariadoConAlquilerDeVivienda).cuotaDiferencial = 126600 := by decide
example : (liquidacion asalariadoConAlquilerDeVivienda).aIngresar = euros 1266 := by decide
example : (liquidacion asalariadoConAlquilerDeVivienda).aDevolver = 0 := by decide

/-- [LIRPF 23.2] La reducción del art. 23.2 se lleva la mitad exacta del rendimiento neto: la renta
inicial no supera a la anterior, así que la letra a).2.º da el 50 por ciento. -/
example : reduccionInmobiliaria asalariadoConAlquilerDeVivienda = euros 3650 ∧
    rendimientoInmobiliarioNeto asalariadoConAlquilerDeVivienda = euros 7300 := by decide

/-! ### Escenario 3: compensación del 25 por ciento en la base del ahorro -/

example : capitalMobiliarioDelAhorro inversorConCompensacionDelAhorro = eurosInt 40000 := by decide
example : capitalMobiliarioGeneral inversorConCompensacionDelAhorro = 0 := by decide
example : gananciaDeTransmision inversorConCompensacionDelAhorro = eurosInt (-10000) := by decide
example : (saldosAhorro inversorConCompensacionDelAhorro).compensacionDeGanancias
    = euros 10000 := by decide
example : (saldosAhorro inversorConCompensacionDelAhorro).compensacionDeRendimientos = 0 := by decide
example : (saldosAhorro inversorConCompensacionDelAhorro).baseImponible = euros 30000 := by decide
example : (saldosAhorro inversorConCompensacionDelAhorro).pendienteGanancias = 0 := by decide
example : (baseLiquidable inversorConCompensacionDelAhorro).general = 0 := by decide
example : (baseLiquidable inversorConCompensacionDelAhorro).ahorro = euros 30000 := by decide
example : (liquidacion inversorConCompensacionDelAhorro).minimo = euros 5550 := by decide
example : cuotaIntegraEstatal inversorConCompensacionDelAhorro = 256275 := by decide
example : (liquidacion inversorConCompensacionDelAhorro).cuotaIntegraAutonomica = 256275 := by decide
example : (liquidacion inversorConCompensacionDelAhorro).cuotaLiquidaTotal = 512550 := by decide
example : (liquidacion inversorConCompensacionDelAhorro).cuotaDiferencial = -247450 := by decide
example : (liquidacion inversorConCompensacionDelAhorro).aDevolver = 247450 := by decide

/-- [LIRPF 49.1] El tope del 25 por ciento del art. 49.1 no se supera: la pérdida que se compensa contra
los 40.000 euros de rendimientos es exactamente el 25 por ciento. -/
example : (saldosAhorro inversorConCompensacionDelAhorro).compensacionDeGanancias
    = BaseImponibleYLiquidable.limiteVeinticinco (eurosInt 40000) := by decide

/-- [LIRPF 26.1] El gasto de administración y depósito sí se deduce de los rendimientos de valores
negociables: 500 euros reducen el rendimiento neto de los 40.000 a 39.500. -/
example : capitalMobiliario
    { inversorConCompensacionDelAhorro with
      capitalMobiliarioGastos := [{ clase := .administracionYDeposito, importe := euros 500 }] }
    = eurosInt 39500 := by decide

/-- [LIRPF 26.1.a)] La contraprestación de una gestión discrecional de carteras no se deduce nunca: los
mismos 500 euros dejan el rendimiento neto en los 40.000. -/
example : capitalMobiliario
    { inversorConCompensacionDelAhorro with
      capitalMobiliarioGastos := [{ clase := .gestionDiscrecionalDeCarteras, importe := euros 500 }] }
    = eurosInt 40000 := by decide

/-- [LIRPF 33.4] Una ganancia exenta no se integra: la misma transmisión con `gananciaExenta := true` deja
la ganancia patrimonial en cero y la base del ahorro en los 40.000 euros de rendimientos. -/
example : gananciaDeTransmision
    { inversorConCompensacionDelAhorro with gananciaExenta := true } = 0 := by decide

/-! ### Escenario 4: caso límite con el mínimo por encima de la base general -/

example : rendimientoTrabajo minimoQueNoEncuentraBase = eurosInt 1698 := by decide
example : (baseLiquidable minimoQueNoEncuentraBase).general = eurosInt 1698 := by decide
example : (baseLiquidable minimoQueNoEncuentraBase).ahorro = euros 1000 := by decide
example : minimo minimoQueNoEncuentraBase = euros 5550 := by decide
example : minimoSinBase minimoQueNoEncuentraBase = euros 2852 := by decide
example : (liquidacion minimoQueNoEncuentraBase).cuotaIntegraTotal = 0 := by decide
example : (liquidacion minimoQueNoEncuentraBase).cuotaLiquidaTotal = 0 := by decide
example : (liquidacion minimoQueNoEncuentraBase).cuotaDiferencial = -60000 := by decide
example : (liquidacion minimoQueNoEncuentraBase).aDevolver = euros 600 := by decide

/-! ### Escenario 5: el mismo mínimo, absorbido por la base del ahorro -/

example : (baseLiquidable minimoSuperiorALaBaseGeneral).general = eurosInt 1698 := by decide
example : (baseLiquidable minimoSuperiorALaBaseGeneral).ahorro = euros 5000 := by decide
example : (liquidacion minimoSuperiorALaBaseGeneral).minimo = euros 5550 := by decide
example : CuotaYEscalas.minimoEnAhorro (minimo minimoSuperiorALaBaseGeneral) 169800 500000
    = euros 3852 := by decide
example : minimoSinBase minimoSuperiorALaBaseGeneral = 0 := by decide
example : (liquidacion minimoSuperiorALaBaseGeneral).cuotaIntegraEstatal = 10906 := by decide
example : (liquidacion minimoSuperiorALaBaseGeneral).cuotaIntegraTotal = 21812 := by decide
example : (liquidacion minimoSuperiorALaBaseGeneral).cuotaDiferencial = -38188 := by decide

/-! ### Escenario 6: el piso vacío del art. 85 y una actividad económica en la base imponible -/

/-- [LIRPF 85] La imputación del piso vacío, 618,79 euros, es lo que el flujo recibe en el campo. -/
example : pisoVacioYActividadEconomica.imputacionesInmobiliarias = euros 618 + 79 := by decide

/-- [LIRPF 45] [LIRPF 48.a)] La imputación y la actividad económica se integran sin limitación en el
compartimento a): 618,79 + 5.000 euros. -/
example : (saldosGenerales pisoVacioYActividadEconomica).compartimentoA = euros 5618 + 79 := by decide

/-- [LIRPF 48] La pérdida del compartimento b) se compensa solo hasta el 25 por ciento del saldo positivo
de a), 1.404,69 euros, y el resto queda pendiente para los cuatro ejercicios siguientes. -/
example : (saldosGenerales pisoVacioYActividadEconomica).compensacion = euros 1404 + 69 := by decide
example : (saldosGenerales pisoVacioYActividadEconomica).pendiente = euros 2595 + 31 := by decide

/-- [LIRPF 48] La base imponible general es el saldo de a) menos la compensación: 5.618,79 − 1.404,69. -/
example : (baseImponible pisoVacioYActividadEconomica).general = euros 4214 + 10 := by decide

/-- La liquidación completa lleva las dos rentas nuevas a su resumen. -/
example : (liquidacion pisoVacioYActividadEconomica).imputacionesInmobiliarias = euros 618 + 79 := by decide
example : (liquidacion pisoVacioYActividadEconomica).actividadesEconomicas = eurosInt 5000 := by decide
example : (liquidacion pisoVacioYActividadEconomica).baseImponible.general = euros 4214 + 10 := by decide

/-- [LIRPF 48] Sin la imputación, el tope del 25 por ciento baja a 1.250 euros: los 618,79 euros del piso
vacío ensanchan la compensación en 154,69 euros. -/
example : (saldosGenerales { pisoVacioYActividadEconomica with imputacionesInmobiliarias := 0 }).compensacion
    = euros 1250 := by decide

/-- [LIRPF 48] Sin la actividad económica, el compartimento a) se queda en los 618,79 euros de la
imputación y el tope del 25 por ciento en 154,69 euros. -/
example : (saldosGenerales { pisoVacioYActividadEconomica with actividadesEconomicas := 0 }).compensacion
    = euros 154 + 69 := by decide

/-! ### Escenario 7: deducciones de los arts. 67, 68 y 77 -/

example : rendimientoTrabajo conDeduccionesDelArt68 = euros 35500 := by decide
example : (baseLiquidable conDeduccionesDelArt68).general = eurosInt 35500 := by decide
example : cuotaIntegraEstatal conDeduccionesDelArt68 = 389100 := by decide
example : conDeduccionesDelArt68.deduccionesArt68.parteIntegra = 34973 := by decide
example : conDeduccionesDelArt68.deduccionesArt68.parteAlCincuenta = euros 1000 := by decide
example : Deducciones.DeduccionesArt68.totalEstatal conDeduccionesDelArt68.deduccionesArt68
    = 84973 := by decide
example : (liquidacion conDeduccionesDelArt68).cuotaLiquidaEstatal = 304127 := by decide
example : (liquidacion conDeduccionesDelArt68).cuotaLiquidaAutonomica = 319100 := by decide
example : (liquidacion conDeduccionesDelArt68).cuotaLiquidaTotal = 623227 := by decide
example : (liquidacion conDeduccionesDelArt68).cuotaDiferencial = -276773 := by decide

/-! ## Teoremas de integración -/

/-- Proyección de la cuota íntegra total sobre los pasos que la componen. -/
theorem liquidacion_cuotaIntegraTotal (d : Datos) (c : Criterios) :
    (liquidacion d c).cuotaIntegraTotal = cuotaIntegraTotal d := rfl

/-- Proyección de la cuota líquida total sobre los pasos que la componen. -/
theorem liquidacion_cuotaLiquidaTotal (d : Datos) (c : Criterios) :
    (liquidacion d c).cuotaLiquidaTotal = cuotaLiquidaTotal c d := rfl

/-- Proyección de la cuota diferencial sobre los pasos que la componen. -/
theorem liquidacion_cuotaDiferencial (d : Datos) (c : Criterios) :
    (liquidacion d c).cuotaDiferencial =
      CuotaYEscalas.cuotaDiferencial (cuotaLiquidaTotal c d) d.minoraciones := rfl

/-- Proyección del resultado a ingresar sobre los pasos que lo componen. -/
theorem liquidacion_aIngresar (d : Datos) (c : Criterios) :
    (liquidacion d c).aIngresar =
      CuotaYEscalas.aIngresar (cuotaLiquidaTotal c d) d.minoraciones := rfl

/-- Proyección del resultado a devolver sobre los pasos que lo componen. -/
theorem liquidacion_aDevolver (d : Datos) (c : Criterios) :
    (liquidacion d c).aDevolver =
      CuotaYEscalas.aDevolver (cuotaLiquidaTotal c d) d.minoraciones := rfl

/-- La cuota íntegra total de la liquidación es la suma de las dos cuotas íntegras de los arts. 62 y 73. -/
theorem cuotaIntegraTotal_esLaSuma (d : Datos) (c : Criterios) :
    (liquidacion d c).cuotaIntegraTotal = cuotaIntegraEstatal d + cuotaIntegraAutonomica d := rfl

/-- La cuota líquida total de la liquidación es la suma de las cuotas líquidas de los arts. 67 y 77. -/
theorem cuotaLiquidaTotal_esLaSuma (d : Datos) (c : Criterios) :
    (liquidacion d c).cuotaLiquidaTotal = cuotaLiquidaEstatal d + cuotaLiquidaAutonomica c d := rfl

/-- [LIRPF 67.2] [LIRPF 77.2] Las deducciones nunca elevan la cuota: la cuota líquida total no supera la
cuota íntegra total. -/
theorem cuotaLiquidaTotal_noSuperaLaIntegra (d : Datos) (c : Criterios) :
    (liquidacion d c).cuotaLiquidaTotal ≤ (liquidacion d c).cuotaIntegraTotal := by
  rw [cuotaLiquidaTotal_esLaSuma, cuotaIntegraTotal_esLaSuma]
  exact Nat.add_le_add (Deducciones.cuotaLiquidaEstatal_le_cuotaIntegra _ _)
    (CuotaYEscalas.cuotaLiquidaAutonomica_le _ _ _)

/-- [LIRPF 67.1.b)] Si las deducciones caben en la cuota íntegra estatal, lo que resta la cuota líquida
estatal es exactamente el importe del art. 68 con el reparto del art. 67.1: el flujo no aplica dos veces
la misma deducción. -/
theorem cuotaLiquidaEstatal_descuentaElArt68 (d : Datos) (c : Criterios)
    (h : d.deduccionesArt68.totalEstatal ≤ cuotaIntegraEstatal d) :
    cuotaIntegraEstatal d - (liquidacion d c).cuotaLiquidaEstatal = d.deduccionesArt68.totalEstatal := by
  show cuotaIntegraEstatal d - cuotaLiquidaEstatal d = d.deduccionesArt68.totalEstatal
  unfold cuotaLiquidaEstatal Deducciones.cuotaLiquidaEstatal
  exact Nat.sub_sub_self h

/-- La cuota diferencial es exactamente el resultado a ingresar menos el resultado a devolver: las dos
lecturas del art. 79 son el mismo saldo con signo. -/
theorem cuotaDiferencial_esIngresoMenosDevolucion (d : Datos) (c : Criterios) :
    (liquidacion d c).cuotaDiferencial =
      ((liquidacion d c).aIngresar : Saldo) - ((liquidacion d c).aDevolver : Saldo) := by
  rw [liquidacion_cuotaDiferencial, liquidacion_aIngresar, liquidacion_aDevolver]
  unfold CuotaYEscalas.cuotaDiferencial CuotaYEscalas.aIngresar CuotaYEscalas.aDevolver
  exact (int_ofNat_sub_sub (cuotaLiquidaTotal c d) d.minoraciones.total).symm

/-- Una liquidación no se ingresa y se devuelve a la vez: uno de los dos resultados del art. 79 es cero. -/
theorem aIngresar_o_aDevolver_esCero (d : Datos) (c : Criterios) :
    (liquidacion d c).aIngresar = 0 ∨ (liquidacion d c).aDevolver = 0 := by
  rw [liquidacion_aIngresar, liquidacion_aDevolver]
  unfold CuotaYEscalas.aIngresar CuotaYEscalas.aDevolver
  rcases Nat.le_total (cuotaLiquidaTotal c d) d.minoraciones.total with h | h
  · exact Or.inl (Nat.sub_eq_zero_of_le h)
  · exact Or.inr (Nat.sub_eq_zero_of_le h)

/-- [LIRPF 79] Sin pagos a cuenta ni deducciones que minoren la cuota líquida total, todo lo liquidado se
ingresa: la cuota diferencial es la cuota líquida total. -/
theorem sinPagosACuentaSeIngresaTodaLaCuota (d : Datos) (c : Criterios)
    (h : d.minoraciones.total = 0) :
    (liquidacion d c).cuotaDiferencial = ((liquidacion d c).cuotaLiquidaTotal : Saldo) := by
  rw [liquidacion_cuotaDiferencial, liquidacion_cuotaLiquidaTotal]
  unfold CuotaYEscalas.cuotaDiferencial
  rw [h]
  simp

/-- [LIRPF 79] Cuando los pagos a cuenta no cubren la cuota líquida total, lo que se ingresa es la cuota
líquida total menos esos pagos. -/
theorem aIngresar_esLoQueNoCubrenLosPagos (d : Datos) (c : Criterios)
    (h : d.minoraciones.total ≤ cuotaLiquidaTotal c d) :
    (liquidacion d c).aIngresar + d.minoraciones.total = cuotaLiquidaTotal c d := by
  rw [liquidacion_aIngresar]
  unfold CuotaYEscalas.aIngresar
  exact Nat.sub_add_cancel h

/-- [LIRPF 63.1.1.º] [LIRPF 74.1.1.º] Una base liquidable general no positiva no devenga cuota: los dos
preceptos solo aplican la escala a la base efectiva y el flujo la trunca en cero. -/
theorem baseNoPositivaNoDevengaCuota (d : Datos) (h : (baseLiquidable d).general ≤ 0) :
    (bases d).general = 0 :=
  partePositiva_de_noPositivo h

/-- [LIRPF 56.2] El reparto del mínimo que hace `Minimos.repartoArt56` coincide con la parte que
`CuotaYEscalas` imputa a la base liquidable general: los dos módulos dicen lo mismo de la misma regla. -/
theorem repartoArt56_coincideConLaCuotaGeneral (bg m : Centimos) :
    CuotaYEscalas.minimoEnGeneral m bg = (Minimos.repartoArt56 bg m).general := by
  by_cases h : m ≤ bg
  · unfold CuotaYEscalas.minimoEnGeneral Minimos.repartoArt56 minCentimos
    simp only [ite_eq_left h]
  · unfold CuotaYEscalas.minimoEnGeneral Minimos.repartoArt56 minCentimos
    simp only [ite_eq_right h]

/-- [LIRPF 56.2] La parte del ahorro que `CuotaYEscalas` imputa a la cuota es la de
`Minimos.repartoArt56` acotada por la propia base liquidable del ahorro: es la única diferencia entre los
dos módulos y es la que exige el cálculo de los arts. 63.1.2.º y 74.1.2.º. -/
theorem repartoArt56_acotaLaParteDelAhorro (bg bla m : Centimos) :
    CuotaYEscalas.minimoEnAhorro m bg bla =
      minCentimos (Minimos.repartoArt56 bg m).ahorro bla := by
  unfold CuotaYEscalas.minimoEnAhorro Minimos.repartoArt56
  by_cases h : m ≤ bg
  · rw [ite_eq_left h]
    simp [minCentimos, h]
  · rw [ite_eq_right h]
    simp [minCentimos, h]

/-- [LIRPF 67.1.b)] [LIRPF 77.1.a)] Con el reparto que adopta el flujo, las dos mitades de las deducciones
de los apartados 2 a 5 del art. 68 reconstruyen su importe total: no se pierde ni se duplica ningún
céntimo. -/
theorem elArt68SeRestaUnaSolaVez (x : Centimos) :
    aplicarPB x 5000 +
        CuotaYEscalas.mitadDeduccionesAutonomica x (criteriosAutonomicos {}) = x := by
  rw [aplicarPB_mitad]
  show x / 2 + (x + 1) / 2 = x
  exact div2_add_div2_succ x

/-- [LIRPF 67.1.b)] [LIRPF 77.1.a)] Con el reparto por defecto de `CuotaYEscalas`, las dos mitades dejan
sin deducir el céntimo impar de un importe impar: es la fricción que el flujo cierra con su criterio. -/
theorem elRepartoPorDefectoPierdeElCentimoImpar (k : Centimos) :
    aplicarPB (2 * k + 1) 5000 +
        CuotaYEscalas.mitadDeduccionesAutonomica (2 * k + 1)
          (criteriosAutonomicos { centimoImparDelArt68ALaComunidad := false }) = 2 * k := by
  rw [aplicarPB_mitad]
  show (2 * k + 1) / 2 + (2 * k + 1) / 2 = 2 * k
  rw [div2_dosMasUno, Nat.two_mul]

/-- [LIRPF 49.1] La compensación de las pérdidas por transmisión contra los rendimientos del ahorro nunca
excede el 25 por ciento del saldo positivo de esos rendimientos. -/
theorem laCompensacionDelAhorroRespetaElVeinticinco (d : Datos) :
    (saldosAhorro d).compensacionDeGanancias ≤
      BaseImponibleYLiquidable.limiteVeinticinco (saldosAhorro d).rendimientosCapitalMobiliario :=
  BaseImponibleYLiquidable.minCentimos_le_derecha _ _

/-- [LIRPF 48] La compensación del compartimento b) nunca excede el 25 por ciento del saldo positivo del
a) ni la pérdida que se compensa: el flujo no inventa pérdidas que el contribuyente no tiene. -/
theorem laCompensacionGeneralRespetaElVeinticinco (d : Datos) :
    (saldosGenerales d).compensacion ≤
        BaseImponibleYLiquidable.limiteVeinticinco (saldosGenerales d).compartimentoA ∧
      (saldosGenerales d).compensacion ≤ parteNegativa (saldosGenerales d).compartimentoB :=
  ⟨BaseImponibleYLiquidable.la_compensacion_no_supera_el_veinticinco (saldosGenerales d),
   BaseImponibleYLiquidable.la_compensacion_no_supera_la_perdida (saldosGenerales d)⟩

end LeyEspanola.IRPF.Liquidacion
