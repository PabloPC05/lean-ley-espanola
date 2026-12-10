import LeyEspanola.IRPF.GananciasPatrimoniales
import LeyEspanola.IRPF.RegimenesTransitorios
import LeyEspanola.ISD.SucesionesYDonaciones

/-!
# Transmisiones patrimoniales complejas: herencias, tramos, desmembración y exenciones

Formaliza los supuestos habituales de la Renta real que la regla general de los arts. 34 a 38 de la
Ley 35/2006, de 28 de noviembre, del Impuesto sobre la Renta de las Personas Físicas
(`fuentes/es/BOE-A-2006-20764.md`) deja en manos del caso concreto:
* la transmisión de un bien adquirido a título lucrativo —herencia o donación—, con el valor del
  Impuesto sobre Sucesiones y Donaciones limitado por el de mercado más los gastos y tributos
  inherentes a la adquisición: notaría, registro, cuota del Impuesto sobre Sucesiones y Donaciones y
  plusvalía municipal ([LIRPF 36], [LIRPF 35.1.b)], [LIRPF 35.2]);
* el bien adquirido en varias fechas y porcentajes —por ejemplo, el 50 por 100 por compra y el 50 por
  100 por herencia posterior—, con el precio y los gastos de venta repartidos proporcionalmente y una
  ganancia o pérdida independiente por cada tramo ([LIRPF 34.2], [LIRPF 35.1], [LIRPF 36]);
* la desmembración del dominio: usufructo temporal y vitalicio, con la regla del 89 menos la edad, y
  nuda propiedad por diferencia ([LISD 26.a]), y su efecto en el IRPF al transmitir cada derecho;
* la exención por reinversión en vivienda habitual, total y parcial, con el prorrateo sobre el importe
  neto obtenido tras cancelar la hipoteca ([LIRPF 38.1], [RIRPF 41.1], [RIRPF 41.3], [RIRPF 41.4]);
* la doble vía de los mayores de 65 años: la exención de la vivienda habitual ([LIRPF 33.4.b]) y la
  renta vitalicia asegurada hasta 240.000 euros ([LIRPF 38.3], [RIRPF 42.2], [RIRPF 42.4]).

Se apoya en `LeyEspanola/IRPF/GananciasPatrimoniales.lean`, que formaliza la regla general de los
arts. 33 a 39 LIRPF, y en `LeyEspanola/ISD/SucesionesYDonaciones.lean`, que formaliza la valoración
del usufructo y de la nuda propiedad del art. 26 de la Ley 29/1987, de 18 de diciembre, del Impuesto
sobre Sucesiones y Donaciones (`fuentes/es/BOE-A-1987-28141.md`). Este módulo no repite esas reglas
—el art. 26 de la Ley del Impuesto sobre Sucesiones y Donaciones y los arts. 33.4.b), 34.1.a), 35, 38.1
y 38.3 de la Ley del IRPF ya están formalizados allí, y los coeficientes de abatimiento de la disposición
transitoria novena en `LeyEspanola/IRPF/RegimenesTransitorios.lean`— y añade lo que solo se ve en las
operaciones compuestas: el detalle de los gastos de la herencia, el reparto por tramos, la desmembración
del dominio y la elección entre las dos vías de los mayores de 65 años.

Simplificaciones:
* Todos los importes van en céntimos de euro y las operaciones con porcentajes truncan, como el resto
  de `LeyEspanola/IRPF/`.
  Caso: el 50 por 100 de un precio de venta de 100.001 céntimos son 50.000 céntimos por tramo, de modo
  que el reparto entre dos tramos deja un céntimo sin asignar a ninguno ([LIRPF 34.2]).
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo
  más próximo); el truncamiento no altera ningún umbral ni requisito de los arts. 34 a 38 LIRPF.
* El reparto del precio y de los gastos de venta entre los tramos se hace por el porcentaje de
  titularidad de cada uno, que es el criterio que el art. 34.2 usa para las mejoras y que aquí se aplica
  por analogía («la parte del valor de enajenación que corresponda a cada componente»).
  Caso: un piso del que el contribuyente tiene el 50 por 100 por compra y el 50 por 100 por herencia,
  vendido por 400.000 € con 4.000 € de gastos: a cada tramo le corresponden 200.000 € de precio y
  2.000 € de gastos ([LIRPF 34.2]).
  Fuente: art. 34.2 LIRPF (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764).
* Los conceptos que el texto remite al reglamento se reciben como datos de la operación: la
  calificación de la vivienda como habitual ([RIRPF 41 bis]), el precio de la nueva vivienda, el
  préstamo con que se financia —que no limita lo reinvertido, como se explica en «Interpretaciones»—
  y los requisitos del contrato de renta vitalicia distintos del plazo y del límite: los del art. 42.3
  y los de la disposición adicional novena del Reglamento para los mecanismos de reversión, períodos
  ciertos de prestación y fórmulas de contraseguro ([RIRPF 42.3], [RIRPF DA9]).
  Caso: se recibe como dato si la vivienda transmitida era la habitual, de modo que ocuparla 2 años y
  11 meses no la hace habitual y ocuparla 3 años sí ([RIRPF 41 bis.1]); y se recibe como dato si el
  contrato de renta vitalicia prevé un período cierto de prestación de 12 años, que la letra b) de la
  disposición adicional novena no admite porque no puede exceder de 10 ([RIRPF DA9]).
  Fuente: art. 41 bis.1 del RD 439/2007: «se considera vivienda habitual del contribuyente la
  edificación que constituya su residencia durante un plazo continuado de, al menos, tres años»; y
  disposición adicional novena del mismo Reglamento: «en el supuesto de periodos ciertos de prestación,
  dichos períodos no podrán exceder de 10 años desde la constitución de la renta vitalicia».
* La cantidad que se considera reinvertida en la nueva vivienda habitual es la de las entregas
  documentadas dentro del plazo, con el límite del precio de la nueva vivienda: el módulo no exige
  identificar el dinero, pero tampoco presume reinvertido lo que no consta entregado.
  Caso: comprar una vivienda de 300.000 € íntegramente con un préstamo y no documentar ninguna entrega
  con el dinero de la venta no da exclusión alguna en este modelo, aunque el valor de adquisición de la
  nueva vivienda supere lo obtenido ([RIRPF 41.3], [RIRPF 41.4]).
  Fuente: art. 41.3 del RD 439/2007, que exige que la reinversión se efectúe «de una sola vez o
  sucesivamente, en un período no superior a dos años», y art. 41.4, que prorratea por «la cantidad
  efectivamente invertida».

Interpretaciones:
* El art. 36, párrafo 1, remite a «las reglas del artículo anterior», de modo que el valor de
  adquisición lucrativo es el valor del Impuesto sobre Sucesiones y Donaciones con el tope del mercado
  más los gastos y tributos inherentes a la adquisición del art. 35.1.b), y el de transmisión es el
  precio menos los gastos y tributos satisfechos por el transmitente del art. 35.2.
  Caso: heredar un piso valorado en 200.000 € a efectos del Impuesto sobre Sucesiones y Donaciones y
  venderlo al mismo valor con 3.000 € de gastos de la herencia da una pérdida de 3.000 €, no una
  ganancia nula ([LIRPF 36], [LIRPF 35.1.b)]).
  Fuente: art. 36, párrafo 1, LIRPF («se aplicarán las reglas del artículo anterior») y art. 35.1.b) y
  35.2 LIRPF.
* La cuota del Impuesto sobre Sucesiones y Donaciones satisfecha por el heredero o donatario es un
  «tributo inherente a la adquisición» del art. 35.1.b) y se suma siempre al valor del bien, sin
  quedar cubierta por el tope del mercado. No es una opción de cálculo: el precepto no excluye ningún
  tributo y el heredero la satisface como adquirente.
  Caso: un piso heredado valorado en 200.000 € a efectos del Impuesto sobre Sucesiones y Donaciones, con
  20.000 € de cuota de ese impuesto y 2.000 € de notaría, vendido por 250.000 €: el valor de adquisición
  son 222.000 € y la ganancia 28.000 €; sin computar la cuota del impuesto la ganancia sería 48.000 €
  ([LIRPF 35.1.b)], [LIRPF 36]).
  Fuente: art. 35.1.b) LIRPF («los gastos y tributos inherentes a la adquisición, excluidos los
  intereses, que hubieran sido satisfechos por el adquirente») y Manual práctico de Renta 2025 de la
  AEAT, «Reglas generales de cálculo», que incluye entre esos tributos el «Impuesto sobre Sucesiones o
  Donaciones si la adquisición se realizó a título gratuito».
* El tope del valor de mercado del art. 36 acota «el importe real de los valores respectivos», es
  decir, el valor que resulta de las normas del Impuesto sobre Sucesiones y Donaciones, y no el valor
  más los gastos, que se suman después por el art. 35.1.b). Alcanza a «los valores respectivos» de cada
  adquisición, de modo que se aplica tramo a tramo y no sobre la suma: la sobrevaloración de un tramo no
  se compensa con la infravaloración de otro.
  Caso: bien heredado con valor del Impuesto sobre Sucesiones y Donaciones de 200.000 €, mercado de
  201.000 € y 5.000 € de gastos: el valor de adquisición es 205.000 €, no 201.000 €; y dos tramos del 50
  por 100, uno valorado en 150.000 € con mercado de 100.000 € y otro en 50.000 € con mercado de
  100.000 €, dan 150.000 € de valor de adquisición por tramos y 200.000 € si el tope se aplicara a la
  suma ([LIRPF 36]).
  Fuente: art. 36, párrafo 1, LIRPF («tomando por importe real de los valores respectivos aquéllos que
  resulten de la aplicación de las normas del Impuesto sobre Sucesiones y Donaciones, sin que puedan
  exceder del valor de mercado») y art. 35.1.b) LIRPF.
* El art. 38.3 mide el importe a reinvertir en la renta vitalicia sobre el valor de transmisión, sin
  descontar el préstamo pendiente: la minoración por el principal pendiente del art. 41.1 del RD
  439/2007 se limita «exclusivamente» a la reinversión en vivienda habitual y el art. 42 no la
  reproduce, de modo que allí «el importe total obtenido por la transmisión» es el valor de transmisión.
  Caso: un contribuyente de 70 años vende por 300.000 € un local con una hipoteca pendiente de 100.000 €
  y destina 200.000 € a la renta vitalicia: reinvierte el 66,66 por 100 de lo percibido y excluye 80.000
  € de los 120.000 € de ganancia; si se descontara la hipoteca, lo percibido serían 200.000 € y la
  exclusión, los 120.000 € íntegros ([LIRPF 38.3], [RIRPF 41.1], [RIRPF 42.1]).
  Fuente: art. 41.1 del RD 439/2007 («se considerará, exclusivamente a estos efectos, como importe total
  obtenido el resultante de minorar el valor de transmisión en el principal del préstamo que se
  encuentre pendiente de amortizar en el momento de la transmisión») y art. 42 del mismo Reglamento,
  que no contiene esa minoración para la renta vitalicia.
* La financiación ajena de la **nueva** vivienda no limita el importe que se considera reinvertido: el
  art. 41.1 del RD 439/2007 minora el importe obtenido por el préstamo pendiente de la vivienda
  **transmitida**, y el art. 41.4 y el art. 38.1, párrafo 2, LIRPF prorratean por «la cantidad
  efectivamente invertida», que se mide por el valor de adquisición de la nueva vivienda y no por el
  dinero desembolsado.
  Caso: venta de la vivienda habitual por 200.000 € con una hipoteca pendiente de 80.000 € y una
  ganancia de 100.000 €; la nueva vivienda cuesta 180.000 € y se financia con un préstamo de 60.000 € y
  120.000 € de la venta: se consideran reinvertidos los 120.000 € obtenidos y la ganancia exenta son
  100.000 €. La misma compra sin préstamo, pagada entera con 180.000 € propios, da exactamente el mismo
  resultado, porque el préstamo nuevo no entra en el cálculo ([RIRPF 41.1], [LIRPF 38.1]).
  Fuente: art. 41.1 y 41.4 del RD 439/2007, y la doctrina de la STS 1239/2020, de 1 de octubre (ROJ STS
  3049/2020, rec. 1056/2019), seguida por la STS 1810/2022, de 29 de abril (rec. 2554/2020) y por el
  Manual práctico de Renta de la AEAT: «para considerar realizada la reinversión se tendrá en cuenta la
  totalidad del valor de adquisición de la nueva vivienda con independencia de si su importe ha sido
  satisfecho o financiado».

No formalizado:
* [LIRPF 33.3.b)] no formalizado en este módulo: la ausencia de ganancia en las transmisiones lucrativas
  por causa de muerte del contribuyente ya se formaliza en `GananciasPatrimoniales.lean`, y aquí solo se
  usa para explicar por qué el heredero parte del valor del art. 36.
* [LIRPF 36, párrafo 2] no formalizado en este módulo: la subrogación del beneficiario de un pacto
  sucesorio se formaliza en `GananciasPatrimoniales.lean` (`Lucrativa.subrogaEnElPacto`); aquí se cita
  en la nota del tramo adquirido por herencia, sin repetir la regla.
* [LIRPF 38.1] no formalizado en parte: el módulo formaliza el prorrateo del apartado 2 y el efecto del
  incumplimiento del art. 41.5 del Reglamento, pero recibe como dato la calificación de la vivienda
  como habitual y no formaliza la asimilación a la adquisición de la rehabilitación del art. 41.1,
  párrafo segundo, del Reglamento, que es una regla sobre obras y no sobre la ganancia.
* [LIRPF DT9.1] no formalizado en este módulo: la reducción de la parte de la ganancia generada antes
  del 20 de enero de 2006 en los elementos adquiridos antes del 31 de diciembre de 1994 ya se formaliza
  en `LeyEspanola/IRPF/RegimenesTransitorios.lean` (`enElAmbito`, `permanenciaHasta1996`,
  `reduccionPorAbatimiento`, `reduccionDT9` y, para el tramo de un bien con mejoras,
  `reduccionDelComponente`); aquí se recibe la ganancia del tramo sin reducir y solo se decide, con
  `Tramo.enElAmbitoDeLaDT9`, si el tramo cae bajo esa disposición.
* [LISD 26.b)] a [LISD 26.f)] no formalizados en este módulo: los derechos reales de uso y habitación,
  la extinción del usufructo, la facultad de disponer y las sustituciones hereditarias ya se formalizan
  en `SucesionesYDonaciones.lean`; aquí solo se usa la letra a) para valorar la desmembración.
-/

open LeyEspanola.IRPF.GananciasPatrimoniales (importeRealLucrativo importeEnLaTransmision
  gananciaExcluidaProporcional gananciaPorIncumplimientoDeLaReinversion importeTotalObtenidoVivienda
  limiteRentaVitalicia importeConsideradoReinvertidoEnRentaVitalicia ReinversionRentaVitalicia
  dentroDeMesesEnAmbosSentidos mesesParaReinvertirEnVivienda maxCentimos TransmisionVivienda334
  transmision334 SituacionDominial excluida_no_supera_la_ganancia
  reinversion_total_excluye_toda_la_ganancia)
open LeyEspanola.IRPF.RegimenesTransitorios (enElAmbito treintaYUnoDeDiciembreDe1994)
open LeyEspanola.ISD.SucesionesYDonaciones (usufructoTemporal usufructoVitalicio nudaPropiedad
  usufructoVitalicioYTemporal porcentajeUsufructoVitalicio restaDelUsufructoVitalicio
  el_usufructo_temporal_no_supera_el_valor el_porcentaje_vitalicio_no_supera_el_setenta)
open LeyEspanola.ISD (aplicarPuntosBasicos aplicarPuntosBasicos_le_importe)

namespace LeyEspanola.IRPF.HerenciasYTransmisionesComplejas

/-! ## Utilidades de importes -/

/-- `minCentimos` es el mínimo de `Nat`. -/
theorem minCentimos_eq_min (a b : Centimos) : minCentimos a b = min a b := rfl

/-- `maxCentimos` es el máximo de `Nat`. -/
theorem maxCentimos_eq_max (a b : Centimos) : maxCentimos a b = max a b := rfl

/-- El mínimo de dos importes no supera al primero. -/
theorem minCentimos_le_izquierda (a b : Centimos) : minCentimos a b ≤ a := by
  rw [minCentimos_eq_min]
  exact Nat.min_le_left a b

/-- El mínimo de dos importes no supera al segundo. -/
theorem minCentimos_le_derecha (a b : Centimos) : minCentimos a b ≤ b := by
  rw [minCentimos_eq_min]
  exact Nat.min_le_right a b

/-- El mínimo de dos importes es el de la izquierda cuando ya es el menor. -/
theorem minCentimos_es_izquierda (a b : Centimos) (h : a ≤ b) : minCentimos a b = a := by
  rw [minCentimos_eq_min, Nat.min_eq_left h]

/-- El mínimo de dos importes es el de la derecha cuando ya es el menor. -/
theorem minCentimos_es_derecha (a b : Centimos) (h : b ≤ a) : minCentimos a b = b := by
  rw [minCentimos_eq_min, Nat.min_eq_right h]

/-- En céntimos, la suma se conserva al pasar al saldo con signo. -/
theorem cast_add (a b : Nat) : ((a + b : Nat) : Int) = (a : Int) + (b : Int) := by omega

/-- En céntimos, la resta truncada se conserva al pasar al saldo con signo cuando no se trunca. -/
theorem cast_sub (a b : Nat) (h : b ≤ a) : ((a - b : Nat) : Int) = (a : Int) - (b : Int) := by
  omega

/-- En céntimos, restar una diferencia equivale a sumar el sustraendo y restar el minuendo. -/
theorem sub_sub_swap (a b c : Nat) (h : c ≤ b) : a - (b - c) = a + c - b := by omega

/-- La suma de los mínimos de dos pares no supera el mínimo de las sumas: aplicar un tope a cada partida
es más restrictivo que aplicarlo al total ([LIRPF 35.1.b)], [LIRPF 36]). -/
theorem suma_de_minimos_no_supera_el_minimo_de_la_suma (a b c d : Centimos) :
    minCentimos a b + minCentimos c d ≤ minCentimos (a + c) (b + d) := by
  rw [minCentimos_eq_min, minCentimos_eq_min, minCentimos_eq_min, Nat.le_min]
  exact ⟨Nat.add_le_add (Nat.min_le_left a b) (Nat.min_le_left c d),
    Nat.add_le_add (Nat.min_le_right a b) (Nat.min_le_right c d)⟩

/-- Un porcentaje mayor aplicado al mismo importe da un valor mayor. -/
theorem aplicarPuntosBasicos_monotona (base pb1 pb2 : Centimos) (h : pb2 ≤ pb1) :
    aplicarPuntosBasicos base pb2 ≤ aplicarPuntosBasicos base pb1 := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_left base h)

/-! ## Bienes adquiridos a título lucrativo: herencia o donación (art. 36) -/

/-- [LIRPF 35.1.b)] [LIRPF 36] Gastos y tributos inherentes a la adquisición de un bien adquirido a
título lucrativo. -/
structure GastosYTributos where
  /-- Gastos de notaría de la escritura de adjudicación de la herencia o de la donación. -/
  notaria : Centimos := 0
  /-- Gastos de inscripción en el Registro de la Propiedad. -/
  registro : Centimos := 0
  /-- Cuota del Impuesto sobre Sucesiones y Donaciones satisfecha por el adquirente. -/
  cuotaDelISD : Centimos := 0
  /-- Plusvalía municipal (impuesto sobre el incremento de valor de los terrenos) satisfecha por el
  adquirente. -/
  plusvaliaMunicipal : Centimos := 0
  /-- Cualquier otro gasto inherente a la adquisición satisfecho por el adquirente. -/
  otros : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 35.1.b)] Total de los gastos y tributos inherentes a la adquisición satisfechos por el
adquirente. La cuota del Impuesto sobre Sucesiones y Donaciones se computa siempre: es el tributo que
grava la propia adquisición lucrativa.
Fuente: art. 35.1.b) LIRPF y Manual práctico de Renta 2025 de la AEAT, «Reglas generales de cálculo»,
que incluye entre los tributos inherentes el «Impuesto sobre Sucesiones o Donaciones si la adquisición
se realizó a título gratuito». -/
def GastosYTributos.total (g : GastosYTributos) : Centimos :=
  g.notaria + g.registro + g.cuotaDelISD + g.plusvaliaMunicipal + g.otros

/-- [LIRPF 35.1.b)] La cuota del Impuesto sobre Sucesiones y Donaciones no se puede dejar fuera de los
gastos y tributos inherentes a la adquisición: el heredero o donatario la satisface como adquirente y
el art. 35.1.b) no distingue entre tributos.

Caso: un piso heredado con 8.000 € de cuota del impuesto y sin ningún otro gasto tiene 8.000 € de
gastos y tributos inherentes, de modo que su valor de adquisición crece en esa cantidad.
Fuente: art. 35.1.b) LIRPF y Manual práctico de Renta 2025 de la AEAT, «Reglas generales de cálculo». -/
theorem la_cuota_del_impuesto_forma_parte_del_total (g : GastosYTributos) :
    g.cuotaDelISD ≤ g.total := by
  show g.cuotaDelISD ≤ g.notaria + g.registro + g.cuotaDelISD + g.plusvaliaMunicipal + g.otros
  exact Nat.le_trans (Nat.le_add_left g.cuotaDelISD (g.notaria + g.registro))
    (Nat.le_trans (Nat.le_add_right _ g.plusvaliaMunicipal) (Nat.le_add_right _ g.otros))

example : ({ cuotaDelISD := euros 8000 } : GastosYTributos).total = euros 8000 := by decide

/-- [LIRPF 35.2] Gastos y tributos inherentes a la transmisión satisfechos por el transmitente. -/
structure GastosDeTransmision where
  /-- Comisión de la agencia inmobiliaria. -/
  comisionDeLaAgencia : Centimos := 0
  /-- Plusvalía municipal satisfecha por el transmitente. -/
  plusvaliaMunicipal : Centimos := 0
  /-- Gastos de notaría de la escritura de venta. -/
  notaria : Centimos := 0
  /-- Gastos de cancelación registral de la hipoteca que gravaba el bien. -/
  cancelacionDeLaHipoteca : Centimos := 0
  /-- Cualquier otro gasto inherente a la transmisión satisfecho por el transmitente. -/
  otros : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 35.2] Total de los gastos y tributos inherentes a la transmisión satisfechos por el
transmitente. -/
def GastosDeTransmision.total (g : GastosDeTransmision) : Centimos :=
  g.comisionDeLaAgencia + g.plusvaliaMunicipal + g.notaria + g.cancelacionDeLaHipoteca + g.otros

/-- [LIRPF 35.2] Valor de transmisión: el importe real de la enajenación —sustituido por el valor normal
de mercado cuando aquél sea inferior— menos los gastos y tributos satisfechos por el transmitente. -/
def valorDeTransmisionNeto (precio valorNormalDeMercado : Centimos)
    (g : GastosDeTransmision := {}) : Centimos :=
  maxCentimos precio valorNormalDeMercado - g.total

/-- [LIRPF 36, párrafo 1] [LIRPF 35.1.b)] Valor de adquisición de un bien heredado o donado: el valor
que resulta de las normas del Impuesto sobre Sucesiones y Donaciones, sin exceder del de mercado, más
los gastos y tributos inherentes a la adquisición. El tope del mercado recae sobre el valor del
Impuesto y no sobre los gastos, que se suman después por el art. 35.1.b).
Fuente: art. 36, párrafo 1, LIRPF («sin que puedan exceder del valor de mercado», referido al «importe
real de los valores respectivos») y art. 35.1.b) LIRPF. -/
def valorDeAdquisicionLucrativo (valorSegunISD valorDeMercado : Centimos)
    (g : GastosYTributos := {}) : Centimos :=
  importeRealLucrativo valorSegunISD valorDeMercado + g.total

/-- [LIRPF 34.1.a)] [LIRPF 36] Transmisión onerosa de un bien adquirido a título lucrativo. -/
structure TransmisionLucrativa where
  /-- Valor del bien según las normas del Impuesto sobre Sucesiones y Donaciones en el momento de la
  adquisición lucrativa. Se recibe como dato y cubre así el valor de referencia del catastro inmobiliario
  que el art. 9.3 de la Ley 29/1987 toma como valor de los inmuebles, o el declarado por los interesados
  si es superior ([LISD 9.3]). -/
  valorSegunISD : Centimos
  /-- Valor de mercado del bien en el momento de la adquisición lucrativa. -/
  valorDeMercadoAlAdquirir : Centimos
  /-- Gastos y tributos inherentes a la adquisición lucrativa. -/
  gastosDeAdquisicion : GastosYTributos := {}
  /-- Precio de la venta. -/
  precioDeVenta : Centimos
  /-- Valor normal de mercado del bien en el momento de la venta. -/
  valorNormalDeMercadoAlVender : Centimos := 0
  /-- Gastos y tributos inherentes a la venta. -/
  gastosDeTransmision : GastosDeTransmision := {}
  deriving Repr, DecidableEq

/-- [LIRPF 36, párrafo 1] Valor de adquisición del bien heredado o donado. -/
def TransmisionLucrativa.valorDeAdquisicion (t : TransmisionLucrativa) : Centimos :=
  valorDeAdquisicionLucrativo t.valorSegunISD t.valorDeMercadoAlAdquirir t.gastosDeAdquisicion

/-- [LIRPF 35.2] Valor de transmisión: el precio menos los gastos y tributos de la venta. -/
def TransmisionLucrativa.valorDeTransmision (t : TransmisionLucrativa) : Centimos :=
  valorDeTransmisionNeto t.precioDeVenta t.valorNormalDeMercadoAlVender t.gastosDeTransmision

/-- [LIRPF 34.1.a)] [LIRPF 36] Ganancia o pérdida patrimonial en la transmisión del bien adquirido a
título lucrativo. -/
def TransmisionLucrativa.importe (t : TransmisionLucrativa) : Saldo :=
  importeEnLaTransmision t.valorDeAdquisicion t.valorDeTransmision

/-- [LIRPF 35.1.b)] Los gastos y tributos inherentes a la adquisición no pueden reducir el valor de
adquisición del heredero por debajo del valor del Impuesto sobre Sucesiones y Donaciones. -/
theorem los_gastos_no_reducen_el_valor_de_adquisicion (v m : Centimos) (g : GastosYTributos) :
    importeRealLucrativo v m ≤ valorDeAdquisicionLucrativo v m g := by
  unfold valorDeAdquisicionLucrativo
  exact Nat.le_add_right _ _

/-- [LIRPF 36, párrafo 1] Sin gastos, el valor de adquisición del heredero es el valor del Impuesto
sobre Sucesiones y Donaciones con el tope del valor de mercado. -/
theorem sin_gastos_el_valor_es_el_del_impuesto (v m : Centimos) :
    valorDeAdquisicionLucrativo v m = importeRealLucrativo v m := by
  unfold valorDeAdquisicionLucrativo GastosYTributos.total
  simp only [Nat.add_zero]

/-- [LIRPF 36, párrafo 1] Si el valor del Impuesto sobre Sucesiones y Donaciones supera el de mercado, el
valor de adquisición es el de mercado, porque el tope lo sustituye. -/
theorem con_sobrevaloracion_del_impuesto_se_toma_el_valor_de_mercado (v m : Centimos) (h : m ≤ v) :
    valorDeAdquisicionLucrativo v m = m := by
  unfold valorDeAdquisicionLucrativo GastosYTributos.total
  simp only [Nat.add_zero]
  unfold importeRealLucrativo
  exact minCentimos_es_derecha v m h

/-- [LIRPF 35.1.b)] El tope del valor de mercado recae solo sobre el valor del Impuesto sobre Sucesiones
y Donaciones, de modo que el valor de adquisición puede superar el de mercado en los gastos y tributos
inherentes. -/
theorem el_tope_no_alcanza_a_los_gastos (v m : Centimos) (g : GastosYTributos) :
    valorDeAdquisicionLucrativo v m g = importeRealLucrativo v m + g.total := rfl

/-- Herencia de un piso valorado en 200.000 € a efectos del Impuesto sobre Sucesiones y Donaciones, con
2.000 € de notaría, 500 € de registro, 8.000 € de cuota del impuesto y 1.500 € de plusvalía municipal,
que se vende por 250.000 € con 5.000 € de agencia, 4.000 € de plusvalía municipal y 600 € de notaría. -/
def herenciaDeUnPiso : TransmisionLucrativa where
  valorSegunISD := euros 200000
  valorDeMercadoAlAdquirir := euros 210000
  gastosDeAdquisicion :=
    { notaria := euros 2000, registro := euros 500, cuotaDelISD := euros 8000,
      plusvaliaMunicipal := euros 1500 }
  precioDeVenta := euros 250000
  gastosDeTransmision :=
    { comisionDeLaAgencia := euros 5000, plusvaliaMunicipal := euros 4000, notaria := euros 600 }

example : herenciaDeUnPiso.valorDeAdquisicion = euros 212000 := by decide
example : herenciaDeUnPiso.valorDeTransmision = euros 240400 := by decide
example : herenciaDeUnPiso.importe = eurosInt 28400 := by decide
/-- La cuota del Impuesto sobre Sucesiones y Donaciones forma parte del valor de adquisición: si se
prescindiera de ella la ganancia subiría a 36.400 €. -/
example : ({ herenciaDeUnPiso with
      gastosDeAdquisicion := { herenciaDeUnPiso.gastosDeAdquisicion with cuotaDelISD := 0 } }).importe =
  eurosInt 36400 := by decide
/-- La misma herencia vendida por 200.000 € con el valor de mercado de la venta igual al precio. -/
def herenciaVendidaAlValorDelImpuesto : TransmisionLucrativa :=
  { { herenciaDeUnPiso with precioDeVenta := euros 200000 } with valorNormalDeMercadoAlVender := euros 200000 }

/-- Heredar y vender al mismo valor del impuesto, sin gastos de venta, da una pérdida de 12.000 €, que
son los gastos y tributos de la herencia. -/
example : ({ herenciaVendidaAlValorDelImpuesto with gastosDeTransmision := {} }).importe =
  eurosInt (-12000) := by decide
/-- Vendido por 200.000 € cuando el valor de mercado es 250.000 €, prevalece el de mercado en el valor de
transmisión ([LIRPF 35.2]). -/
def herenciaVendidaBajoMercado : TransmisionLucrativa :=
  { herenciaVendidaAlValorDelImpuesto with valorNormalDeMercadoAlVender := euros 250000 }

example : herenciaVendidaBajoMercado.importe = eurosInt 28400 := by decide
/-- La donación de un piso de 300.000 € con 30.000 € de gastos y una venta por 400.000 € da 70.000 €. -/
example : (TransmisionLucrativa.mk (euros 300000) (euros 320000)
    { cuotaDelISD := euros 25000, notaria := euros 5000 } (euros 400000) 0 {}).importe =
  eurosInt 70000 := by decide

/-- [LIRPF 34.1.a)] [LIRPF 36] Heredar y vender al mismo valor del Impuesto sobre Sucesiones y
Donaciones, sin gastos de la venta, produce una pérdida igual a los gastos y tributos de la herencia. -/
theorem heredar_y_vender_al_mismo_valor_da_perdida_por_los_gastos (v m : Centimos)
    (g : GastosYTributos) (h : v ≤ m) :
    importeEnLaTransmision (valorDeAdquisicionLucrativo v m g) v =
      -(((g.total : Centimos)) : Int) := by
  have hva : valorDeAdquisicionLucrativo v m g = v + g.total := by
    unfold valorDeAdquisicionLucrativo
    unfold importeRealLucrativo
    rw [minCentimos_es_izquierda v m h]
  unfold importeEnLaTransmision
  rw [hva, cast_add v g.total, ← Int.sub_sub, Int.sub_self, Int.zero_sub]

/-- [LIRPF 35.2] Cuando el precio no es inferior al valor normal de mercado, el valor de transmisión es
el precio y los gastos y tributos satisfechos por el transmitente solo lo reducen. -/
theorem los_gastos_de_la_venta_reducen_el_valor_de_transmision (precio mercado : Centimos)
    (g : GastosDeTransmision) (h : mercado ≤ precio) :
    valorDeTransmisionNeto precio mercado g ≤ precio := by
  unfold valorDeTransmisionNeto
  rw [maxCentimos_eq_max, Nat.max_eq_left h]
  exact Nat.sub_le _ _

/-- [LIRPF 35.2] Transmitir por debajo del valor normal de mercado no reduce la ganancia: prevalece el
valor de mercado, de modo que el valor de transmisión nunca baja del de mercado menos los gastos. -/
theorem el_precio_bajo_mercado_no_reduce_la_ganancia (precio mercado : Centimos)
    (g : GastosDeTransmision) (h : precio ≤ mercado) :
    valorDeTransmisionNeto precio mercado g = mercado - g.total := by
  unfold valorDeTransmisionNeto
  rw [maxCentimos_eq_max, Nat.max_eq_right h]

/-! ## Bienes adquiridos en varias fechas y porcentajes (arts. 34.2, 35.1 y 36) -/

/-- [LIRPF 35.1] [LIRPF 36] Título por el que se adquirió cada tramo de un bien. -/
inductive TituloDeAdquisicion where
  /-- Compraventa: adquisición onerosa del art. 35.1. -/
  | compraventa
  /-- Herencia: adquisición lucrativa por causa de muerte del art. 36. -/
  | herencia
  /-- Donación: adquisición lucrativa por acto ínter vivos del art. 36. -/
  | donacion
  deriving Repr, DecidableEq

/-- [LIRPF 36] La herencia y la donación son adquisiciones lucrativas y se valoran por el art. 36. -/
def TituloDeAdquisicion.esLucrativo : TituloDeAdquisicion → Bool
  | .compraventa => false
  | .herencia => true
  | .donacion => true

/-- [LIRPF 34.2] [LIRPF 35.1] [LIRPF 36] Tramo de un bien adquirido en varias fechas y porcentajes. -/
structure Tramo where
  /-- Porcentaje del bien que corresponde al tramo, en puntos básicos (`50 % = 5000`). -/
  porcentaje : PuntosBasicos
  /-- Fecha de adquisición del tramo, que decide si cae en el ámbito de la disposición transitoria
  novena, es decir, si su ganancia se reduce después por los coeficientes de abatimiento
  ([LIRPF DT9.1]); el importe del tramo no aplica esa reducción. -/
  fechaDeAdquisicion : Fecha
  /-- Título de la adquisición del tramo. -/
  titulo : TituloDeAdquisicion := .compraventa
  /-- Importe real de la adquisición: el precio en la compraventa y el valor del Impuesto sobre
  Sucesiones y Donaciones en la herencia o donación. -/
  importeDeLaAdquisicion : Centimos
  /-- Valor de mercado del tramo en el momento de su adquisición, que limita el valor lucrativo
  ([LIRPF 36]); no se usa en las adquisiciones onerosas. -/
  valorDeMercadoAlAdquirir : Centimos := 0
  /-- Gastos y tributos inherentes a la adquisición del tramo. -/
  gastosDeAdquisicion : GastosYTributos := {}
  deriving Repr, DecidableEq

/-- [LIRPF DT9.1] El tramo cae en el ámbito de la disposición transitoria novena si se adquirió antes del
31 de diciembre de 1994 y el bien no está afecto a actividades económicas: en tal caso su ganancia se
reduce después con los coeficientes de abatimiento, que formaliza
`LeyEspanola/IRPF/RegimenesTransitorios.lean` (`reduccionDT9`, y `reduccionDelComponente` para el tramo
de un bien con mejoras). Los bienes afectos quedan fuera de la disposición y también de este módulo, que
formaliza ganancias patrimoniales no afectas, de modo que se pasa `true` como segundo argumento. -/
def Tramo.enElAmbitoDeLaDT9 (t : Tramo) : Bool :=
  enElAmbito t.fechaDeAdquisicion true

/-- [LIRPF DT9.1] Tramo adquirido el 15 de junio de 1998. -/
def tramoAdquiridoEn1998 : Tramo where
  porcentaje := 5000
  fechaDeAdquisicion := ⟨1998, 6, 15⟩
  importeDeLaAdquisicion := euros 90000

/-- [LIRPF DT9.1] Su ganancia no pasa por los coeficientes de abatimiento, porque la adquisición es
posterior al 31 de diciembre de 1994. -/
example : tramoAdquiridoEn1998.enElAmbitoDeLaDT9 = false := by decide

/-- [LIRPF DT9.1] Tramo adquirido el 30 de diciembre de 1994. -/
def tramoAdquiridoEn1994 : Tramo where
  porcentaje := 5000
  fechaDeAdquisicion := ⟨1994, 12, 30⟩
  importeDeLaAdquisicion := euros 90000

/-- [LIRPF DT9.1] Sí queda dentro del ámbito: la disposición exige adquisición «con anterioridad» al 31
de diciembre de 1994 y este tramo se adquirió un día antes. -/
example : tramoAdquiridoEn1994.enElAmbitoDeLaDT9 = true := by decide

/-- [LIRPF DT9.1] El tramo adquirido el propio 31 de diciembre de 1994, o después, queda fuera del ámbito:
ese día no es anterior a sí mismo. -/
theorem el_tramo_de_1994_queda_fuera (t : Tramo)
    (h : t.fechaDeAdquisicion.lt treintaYUnoDeDiciembreDe1994 = false) :
    t.enElAmbitoDeLaDT9 = false := by
  unfold Tramo.enElAmbitoDeLaDT9 enElAmbito
  rw [h]
  rfl

/-- [LIRPF 35.1] [LIRPF 36] Valor de adquisición del tramo: en la adquisición onerosa, el importe real más
los gastos y tributos inherentes (art. 35.1); en la lucrativa, el valor del art. 36. -/
def Tramo.valorDeAdquisicion (t : Tramo) : Centimos :=
  if t.titulo.esLucrativo then
    valorDeAdquisicionLucrativo t.importeDeLaAdquisicion t.valorDeMercadoAlAdquirir
      t.gastosDeAdquisicion
  else t.importeDeLaAdquisicion + t.gastosDeAdquisicion.total

/-- [LIRPF 34.2] Parte del precio de venta que corresponde al tramo, proporcional a su porcentaje. -/
def Tramo.parteDelPrecio (t : Tramo) (precioDeVenta : Centimos) : Centimos :=
  aplicarPB precioDeVenta t.porcentaje

/-- [LIRPF 35.2] Parte de los gastos de venta que corresponde al tramo, proporcional a su porcentaje. -/
def Tramo.parteDeLosGastos (t : Tramo) (gastosDeVenta : Centimos) : Centimos :=
  aplicarPB gastosDeVenta t.porcentaje

/-- [LIRPF 34.1.a)] [LIRPF 35.2] Ganancia o pérdida del tramo, calculada con independencia de los demás:
parte del precio menos parte de los gastos menos el valor de adquisición del tramo. Es la ganancia de los
arts. 34 a 36, antes de la reducción de la disposición transitoria novena, que solo procede en los tramos
adquiridos antes del 31 de diciembre de 1994 ([LIRPF DT9.1]). -/
def Tramo.importe (t : Tramo) (precioDeVenta gastosDeVenta : Centimos) : Saldo :=
  importeEnLaTransmision t.valorDeAdquisicion
    (t.parteDelPrecio precioDeVenta - t.parteDeLosGastos gastosDeVenta)

/-- [LIRPF 34.2] [LIRPF 36] Venta de un bien adquirido en varios tramos. -/
structure VentaPorTramos where
  /-- Tramos en que se adquirió el bien, cada uno con su fecha, su porcentaje y su valor. -/
  tramos : List Tramo
  /-- Precio de la venta del bien completo. -/
  precioDeVenta : Centimos
  /-- Gastos y tributos inherentes a la venta. -/
  gastosDeVenta : GastosDeTransmision := {}
  deriving Repr, DecidableEq

/-- [LIRPF 34.2] Ganancia o pérdida de cada tramo, en el orden en que se adquirieron. -/
def VentaPorTramos.importePorTramo (v : VentaPorTramos) : List Saldo :=
  v.tramos.map (fun t => t.importe v.precioDeVenta v.gastosDeVenta.total)

/-- [LIRPF 34.2] Ganancia o pérdida total de la venta: la suma de las ganancias y pérdidas de los tramos. -/
def VentaPorTramos.importeTotal (v : VentaPorTramos) : Saldo :=
  v.importePorTramo.foldr (· + ·) 0

/-- [LIRPF 34.2] La parte de un tramo nunca supera el importe repartido: el porcentaje no puede pasar del
100 por 100 del precio. -/
theorem la_parte_de_un_tramo_no_supera_el_importe (t : Tramo) (importe : Centimos)
    (h : t.porcentaje ≤ 10000) : aplicarPB importe t.porcentaje ≤ importe := by
  unfold aplicarPB
  have h1 : importe * t.porcentaje ≤ importe * 10000 := Nat.mul_le_mul_left importe h
  have h2 : importe * t.porcentaje / 10000 ≤ importe * 10000 / 10000 :=
    Nat.div_le_div_right h1
  simpa [Nat.mul_div_cancel _ (by decide : 0 < 10000)] using h2

/-- [LIRPF 34.2] Un solo tramo del 100 por 100 es el supuesto simple de los arts. 34.1.a) y 35: su ganancia
es la de toda la venta. -/
theorem un_solo_tramo_es_el_supuesto_simple (t : Tramo) (precio gastos : Centimos)
    (h : t.porcentaje = 10000) :
    t.importe precio gastos =
      importeEnLaTransmision t.valorDeAdquisicion (precio - gastos) := by
  unfold Tramo.importe Tramo.parteDelPrecio Tramo.parteDeLosGastos
  rw [h, aplicarPB_cien, aplicarPB_cien]

/-- [LIRPF 34.2] El reparto del precio entre los tramos no altera la ganancia total: lo que cambia es la
ganancia que se atribuye a cada tramo y, con ella, su fecha y su régimen de valoración. -/
theorem el_reparto_del_precio_no_altera_el_total (a1 a2 p1 p2 : Centimos) :
    importeEnLaTransmision a1 p1 + importeEnLaTransmision a2 p2 =
      importeEnLaTransmision (a1 + a2) (p1 + p2) := by
  have h1 : ((a1 + a2 : Centimos) : Int) = (a1 : Int) + (a2 : Int) := cast_add a1 a2
  have h2 : ((p1 + p2 : Centimos) : Int) = (p1 : Int) + (p2 : Int) := cast_add p1 p2
  unfold importeEnLaTransmision
  rw [h1, h2]
  show (p1 : Int) - (a1 : Int) + ((p2 : Int) - (a2 : Int)) =
    (p1 : Int) + (p2 : Int) - ((a1 : Int) + (a2 : Int))
  omega

/-- [LIRPF 36] El tope del valor de mercado se aplica a cada adquisición: la suma de los valores topados
nunca supera el tope aplicado al total, de modo que computar la venta en bloque rebaja la ganancia. -/
theorem el_tope_del_mercado_se_aplica_a_cada_tramo (v1 m1 v2 m2 : Centimos) :
    importeRealLucrativo v1 m1 + importeRealLucrativo v2 m2 ≤
      importeRealLucrativo (v1 + v2) (m1 + m2) := by
  unfold importeRealLucrativo
  exact suma_de_minimos_no_supera_el_minimo_de_la_suma v1 m1 v2 m2

/-- [LIRPF 34.1.a)] La pérdida de un tramo no se trunca en cero: el importe del tramo es un saldo con signo
que nunca baja del valor de adquisición de ese tramo. -/
theorem la_perdida_de_un_tramo_no_supera_su_valor_de_adquisicion (t : Tramo)
    (precio gastos : Centimos) :
    -(((t.valorDeAdquisicion : Centimos)) : Int) ≤ t.importe precio gastos := by
  unfold Tramo.importe importeEnLaTransmision
  show -((t.valorDeAdquisicion : Centimos) : Int) ≤
    ((t.parteDelPrecio precio - t.parteDeLosGastos gastos : Centimos) : Int) -
      ((t.valorDeAdquisicion : Centimos) : Int)
  omega

/-! ### Casos de tramos -/

/-- Piso del que el contribuyente adquirió el 50 por 100 por compraventa en 1998 por 90.000 € y el 50 por
100 por herencia en 2020, valorado a efectos del Impuesto sobre Sucesiones y Donaciones en 150.000 € con
valor de mercado de 160.000 € y 9.000 € de gastos; se vende en 2026 por 400.000 € con 16.000 € de gastos
de venta. -/
def pisoMitadCompradoMitadHeredado : VentaPorTramos where
  tramos :=
    [ { porcentaje := 5000, fechaDeAdquisicion := ⟨1998, 6, 15⟩, titulo := .compraventa,
        importeDeLaAdquisicion := euros 90000 },
      { porcentaje := 5000, fechaDeAdquisicion := ⟨2020, 3, 2⟩, titulo := .herencia,
        importeDeLaAdquisicion := euros 150000, valorDeMercadoAlAdquirir := euros 160000,
        gastosDeAdquisicion :=
          { notaria := euros 3000, registro := euros 1000, cuotaDelISD := euros 5000 } } ]
  precioDeVenta := euros 400000
  gastosDeVenta := { comisionDeLaAgencia := euros 12000, plusvaliaMunicipal := euros 4000 }

/-- A cada tramo le corresponden 200.000 € de precio y 8.000 € de gastos: el comprado da 102.000 € de
ganancia y el heredado, 33.000 €. -/
example : pisoMitadCompradoMitadHeredado.importePorTramo =
    [eurosInt 102000, eurosInt 33000] := by decide
example : pisoMitadCompradoMitadHeredado.importeTotal = eurosInt 135000 := by decide
/-- Si la herencia se hubiera valorado a efectos del Impuesto sobre Sucesiones y Donaciones en 200.000 €,
el tope del valor de mercado la reduce a 160.000 € ([LIRPF 36]). -/
def pisoConHerenciaSobrevalorada : VentaPorTramos :=
  { pisoMitadCompradoMitadHeredado with
    tramos :=
      [ { porcentaje := 5000, fechaDeAdquisicion := ⟨1998, 6, 15⟩, titulo := .compraventa,
          importeDeLaAdquisicion := euros 90000 },
        { porcentaje := 5000, fechaDeAdquisicion := ⟨2020, 3, 2⟩, titulo := .herencia,
          importeDeLaAdquisicion := euros 200000, valorDeMercadoAlAdquirir := euros 160000,
          gastosDeAdquisicion :=
            { notaria := euros 3000, registro := euros 1000, cuotaDelISD := euros 5000 } } ] }

example : pisoConHerenciaSobrevalorada.importePorTramo =
    [eurosInt 102000, eurosInt 23000] := by decide

/-- Piso comprado en dos veces: el 40 por 100 en 2005 por 60.000 € y el 60 por 100 en 2012 por 120.000 €,
vendido por 300.000 € sin gastos. -/
def pisoCompradoEnDosVeces : VentaPorTramos where
  tramos :=
    [ { porcentaje := 4000, fechaDeAdquisicion := ⟨2005, 4, 1⟩,
        importeDeLaAdquisicion := euros 60000 },
      { porcentaje := 6000, fechaDeAdquisicion := ⟨2012, 9, 30⟩,
        importeDeLaAdquisicion := euros 120000 } ]
  precioDeVenta := euros 300000

/-- En las adquisiciones onerosas el reparto proporcional no cambia la ganancia total: 60.000 € por tramo y
120.000 € en conjunto. -/
example : pisoCompradoEnDosVeces.importePorTramo = [eurosInt 60000, eurosInt 60000] := by decide
example : pisoCompradoEnDosVeces.importeTotal = eurosInt 120000 := by decide
/-- La misma venta computada en bloque: el valor de adquisición total son 180.000 € y la ganancia 120.000 €. -/
example : importeEnLaTransmision (euros 180000) (euros 300000) = eurosInt 120000 := by decide

/-- Piso con el 50 por 100 comprado por 150.000 € en 2007 y el 50 por 100 heredado por 50.000 € en 2019,
vendido por 180.000 €: el tramo antiguo genera una pérdida de 60.000 € y el nuevo una ganancia de
40.000 €. -/
def pisoConPerdidaEnUnTramo : VentaPorTramos where
  tramos :=
    [ { porcentaje := 5000, fechaDeAdquisicion := ⟨2007, 2, 1⟩,
        importeDeLaAdquisicion := euros 150000 },
      { porcentaje := 5000, fechaDeAdquisicion := ⟨2019, 7, 15⟩, titulo := .herencia,
        importeDeLaAdquisicion := euros 50000, valorDeMercadoAlAdquirir := euros 60000 } ]
  precioDeVenta := euros 180000

example : pisoConPerdidaEnUnTramo.importePorTramo = [eurosInt (-60000), eurosInt 40000] := by decide
example : pisoConPerdidaEnUnTramo.importeTotal = eurosInt (-20000) := by decide
/-- La pérdida del tramo antiguo se conserva con su signo y compensa la ganancia del nuevo: el total es
una pérdida de 20.000 €, no una ganancia de 40.000 €. -/
example : pisoConPerdidaEnUnTramo.importeTotal < 0 := by decide

/-- Piso heredado en dos mitades en las que el valor del Impuesto sobre Sucesiones y Donaciones no coincide
con el de mercado: la primera, 150.000 € con mercado de 100.000 €, y la segunda, 50.000 € con el mismo
mercado de 100.000 €. -/
def pisoHeredadoEnDosMitadesDesiguales : VentaPorTramos where
  tramos :=
    [ { porcentaje := 5000, fechaDeAdquisicion := ⟨2010, 1, 10⟩, titulo := .herencia,
        importeDeLaAdquisicion := euros 150000, valorDeMercadoAlAdquirir := euros 100000 },
      { porcentaje := 5000, fechaDeAdquisicion := ⟨2015, 5, 20⟩, titulo := .herencia,
        importeDeLaAdquisicion := euros 50000, valorDeMercadoAlAdquirir := euros 100000 } ]
  precioDeVenta := euros 400000

/-- Aplicado tramo a tramo, el tope del art. 36 da 150.000 € de valor de adquisición y 250.000 € de
ganancia. -/
example : pisoHeredadoEnDosMitadesDesiguales.importeTotal = eurosInt 250000 := by decide
/-- Aplicado de una vez sobre la suma, el mismo tope daría 200.000 € de valor de adquisición y solo
200.000 € de ganancia: 50.000 € menos ([LIRPF 36]). -/
example : importeEnLaTransmision (euros 200000) (euros 400000) = eurosInt 200000 := by decide
example : importeEnLaTransmision (euros 150000) (euros 400000) >
    importeEnLaTransmision (euros 200000) (euros 400000) := by decide

/-- Piso comprado entero en 2000 por 100.000 €. -/
def pisoCompradoEntero : Tramo where
  porcentaje := 10000
  fechaDeAdquisicion := ⟨2000, 1, 1⟩
  importeDeLaAdquisicion := euros 100000

/-- Vendido por 200.000 € con el 20 por 100 de gastos de venta: el importe del tramo es el del supuesto
simple, 80.000 €. -/
example : pisoCompradoEntero.importe (euros 200000) (euros 20000) = eurosInt 80000 := by decide
/-- Un tramo que no representa ninguna cuota del bien no aporta precio y solo arrastra su valor de
adquisición. -/
example : ({ pisoCompradoEntero with porcentaje := 0 }).importe (euros 200000) (euros 20000) =
  eurosInt (-100000) := by decide

/-! ## Desmembración del dominio: usufructo y nuda propiedad (art. 26.a LISD) -/

/-- Criterios de valoración del art. 26.a) de la Ley del Impuesto sobre Sucesiones y Donaciones, que es
donde el IRPF toma el valor del usufructo y de la nuda propiedad. -/
abbrev CriteriosDeValoracion := LeyEspanola.ISD.SucesionesYDonaciones.Criterios

/-- [LISD 26.a)] Clase de usufructo que se constituye sobre el bien. -/
inductive ClaseDeUsufructo where
  /-- Usufructo temporal, proporcional al 2 por 100 del valor total por cada año. -/
  | temporal
  /-- Usufructo vitalicio, con la regla del 89 menos la edad. -/
  | vitalicio
  /-- Usufructo vitalicio que, a su vez, es temporal. -/
  | vitalicioQueEsTambienTemporal
  deriving Repr, DecidableEq

/-- [LISD 26.a)] Desmembración del dominio de un bien. -/
structure Desmembracion where
  /-- Valor total del bien sobre el que se constituye el usufructo. -/
  valorTotal : Centimos
  /-- Clase de usufructo constituido. -/
  clase : ClaseDeUsufructo := .vitalicio
  /-- Años de duración del usufructo temporal. -/
  anios : Centimos := 0
  /-- Edad del usufructuario, que decide el valor del usufructo vitalicio. -/
  edad : Centimos := 0
  deriving Repr, DecidableEq

/-- [LISD 26.a)] Valor del usufructo: el 2 por 100 del valor total por cada año, sin exceder del 70 por
100, en el temporal; el 70 por 100 minorado en un punto por cada año de edad sobre veinte, con el mínimo
del 10 por 100, en el vitalicio; y el mayor de los dos en el vitalicio que es también temporal. -/
def Desmembracion.usufructo (d : Desmembracion) (c : CriteriosDeValoracion := {}) : Centimos :=
  match d.clase with
  | .temporal => usufructoTemporal d.anios d.valorTotal
  | .vitalicio => usufructoVitalicio d.edad d.valorTotal c
  | .vitalicioQueEsTambienTemporal => usufructoVitalicioYTemporal d.anios d.edad d.valorTotal c

/-- [LISD 26.a)] Valor de la nuda propiedad: la diferencia entre el valor total de los bienes y el del
usufructo. -/
def Desmembracion.nudaPropiedad (d : Desmembracion) (c : CriteriosDeValoracion := {}) : Centimos :=
  LeyEspanola.ISD.SucesionesYDonaciones.nudaPropiedad d.valorTotal (d.usufructo c)

/-- [LISD 26.a)] El máximo de dos importes no supera a un tercero que ya supera a los dos. -/
theorem maxCentimos_le_de_la_cota {a b c : Centimos} (ha : a ≤ c) (hb : b ≤ c) :
    maxCentimos a b ≤ c := by
  rw [maxCentimos_eq_max]
  exact Nat.max_le.mpr ⟨ha, hb⟩

/-- [LISD 26.a)] El usufructo vitalicio nunca supera el valor total de los bienes: el porcentaje nunca pasa
del 70 por 100. -/
theorem el_usufructo_vitalicio_no_supera_el_valor (edad total : Centimos)
    (c : CriteriosDeValoracion) : usufructoVitalicio edad total c ≤ total := by
  unfold usufructoVitalicio
  exact Nat.le_trans
    (aplicarPuntosBasicos_monotona total 7000 (porcentajeUsufructoVitalicio edad c)
      (el_porcentaje_vitalicio_no_supera_el_setenta edad c))
    (aplicarPuntosBasicos_le_importe total 7000 (by decide))

/-- [LISD 26.a)] El usufructo nunca supera el valor total de los bienes, sea temporal, vitalicio o
vitalicio que es también temporal. -/
theorem el_usufructo_no_supera_el_valor_total (d : Desmembracion) (c : CriteriosDeValoracion) :
    d.usufructo c ≤ d.valorTotal := by
  cases hc : d.clase with
  | temporal =>
    unfold Desmembracion.usufructo
    rw [hc]
    exact el_usufructo_temporal_no_supera_el_valor d.anios d.valorTotal
  | vitalicio =>
    unfold Desmembracion.usufructo
    rw [hc]
    exact el_usufructo_vitalicio_no_supera_el_valor d.edad d.valorTotal c
  | vitalicioQueEsTambienTemporal =>
    unfold Desmembracion.usufructo
    rw [hc]
    unfold usufructoVitalicioYTemporal
    exact maxCentimos_le_de_la_cota
      (el_usufructo_temporal_no_supera_el_valor d.anios d.valorTotal)
      (el_usufructo_vitalicio_no_supera_el_valor d.edad d.valorTotal c)

/-- [LISD 26.a)] El usufructo y la nuda propiedad suman siempre el valor total de los bienes: la
desmembración reparte el valor, no lo aumenta ni lo reduce. -/
theorem el_usufructo_y_la_nuda_propiedad_suman_el_valor_total (d : Desmembracion)
    (c : CriteriosDeValoracion) : d.nudaPropiedad c + d.usufructo c = d.valorTotal := by
  unfold Desmembracion.nudaPropiedad LeyEspanola.ISD.SucesionesYDonaciones.nudaPropiedad
  exact Nat.sub_add_cancel (el_usufructo_no_supera_el_valor_total d c)

/-- [LISD 26.a)] Años que se descuentan del 70 por 100 inicial para valorar el usufructo vitalicio. -/
theorem resta_del_usufructo_vitalicio (edad : Centimos) :
    restaDelUsufructoVitalicio edad = edad - 19 := by
  unfold restaDelUsufructoVitalicio
  simp only [ite_true]

/-- [LISD 26.a)] Entre los veinte y los setenta y nueve años el usufructo vitalicio vale el 89 por 100
menos un punto por cada año de edad: a los 70 años, el 19 por 100. -/
theorem porcentaje_del_usufructo_vitalicio_es_ochenta_y_nueve_menos_la_edad (edad : Centimos)
    (h1 : 20 ≤ edad) (h2 : edad ≤ 79) :
    porcentajeUsufructoVitalicio edad = 8900 - 100 * edad := by
  unfold porcentajeUsufructoVitalicio restaDelUsufructoVitalicio
  have hlt : ¬ edad < 20 := Nat.not_lt.mpr h1
  have hd : (if true then edad - 19 else edad - 20) = edad - 19 := by simp
  rw [hd]
  simp only [hlt, ite_false]
  have hle : edad - 19 ≤ 60 :=
    Nat.le_trans (Nat.sub_le_sub_right h2 19) (by decide)
  simp only [hle, ite_true]
  have h100 : 100 * (edad - 19) = 100 * edad - 1900 := by
    rw [Nat.mul_sub_left_distrib]
  rw [h100]
  exact sub_sub_swap 7000 (100 * edad) 1900
    (Nat.le_trans (by decide : 1900 ≤ 100 * 20) (Nat.mul_le_mul_left 100 h1))

/-- [LISD 26.a)] El usufructo vitalicio de un bien valorado en euros enteros es el 89 por 100 menos un
punto por año de edad aplicado a su valor total: 300.000 € a los 70 años valen 57.000 €. -/
theorem el_usufructo_vitalicio_es_el_ochenta_y_nueve_menos_la_edad (n edad : Centimos)
    (h1 : 20 ≤ edad) (h2 : edad ≤ 79) :
    usufructoVitalicio edad (euros n) = euros n * (89 - edad) / 100 := by
  have hpct := porcentaje_del_usufructo_vitalicio_es_ochenta_y_nueve_menos_la_edad edad h1 h2
  unfold usufructoVitalicio
  rw [hpct]
  unfold aplicarPuntosBasicos euros
  have h100 : 8900 - 100 * edad = 100 * (89 - edad) := by
    rw [Nat.mul_sub_left_distrib]
  rw [h100]
  have key : n * 100 * (100 * (89 - edad)) = n * (89 - edad) * (100 * 100) := by ac_rfl
  rw [key, Nat.mul_div_left _ (by decide : 0 < 10000)]
  have key2 : n * 100 * (89 - edad) = n * (89 - edad) * 100 := by ac_rfl
  rw [key2, Nat.mul_div_left _ (by decide : 0 < 100)]

/-- [LISD 26.a)] [LIRPF 34.1.a)] Cuanto mayor es el usufructuario, menos vale el usufructo vitalicio y más
vale la nuda propiedad, de modo que el nudo propietario que la vende tributa por más. -/
theorem la_nuda_propiedad_crece_con_la_edad (total e1 e2 : Centimos) (h1 : 20 ≤ e1) (h : e1 ≤ e2)
    (h2 : e2 ≤ 79) :
    nudaPropiedad total (usufructoVitalicio e1 total) ≤
      nudaPropiedad total (usufructoVitalicio e2 total) := by
  have hmono : usufructoVitalicio e2 total ≤ usufructoVitalicio e1 total := by
    unfold usufructoVitalicio
    rw [porcentaje_del_usufructo_vitalicio_es_ochenta_y_nueve_menos_la_edad e2
        (Nat.le_trans h1 h) h2,
      porcentaje_del_usufructo_vitalicio_es_ochenta_y_nueve_menos_la_edad e1 h1
        (Nat.le_trans h h2)]
    exact aplicarPuntosBasicos_monotona total _ _
      (Nat.sub_le_sub_left (Nat.mul_le_mul_left 100 h) 8900)
  unfold nudaPropiedad
  exact Nat.sub_le_sub_left hmono total

/-- [LIRPF 34.1.a)] [LISD 26.a)] Vender por separado el usufructo y la nuda propiedad equivale, en
conjunto, a vender el pleno dominio: la desmembración no crea ni destruye ganancia patrimonial. -/
theorem vender_usufructo_y_nuda_propiedad_equivale_a_vender_el_pleno_dominio
    (total us pUs pN : Centimos) (h : us ≤ total) :
    importeEnLaTransmision us pUs + importeEnLaTransmision (total - us) pN =
      importeEnLaTransmision total (pUs + pN) := by
  unfold importeEnLaTransmision
  rw [cast_sub total us h]
  show (pUs : Int) - (us : Int) + ((pN : Int) - ((total : Int) - (us : Int))) =
    (pUs : Int) + (pN : Int) - (total : Int)
  omega

/-! ### Casos de desmembración -/

/-- Piso de 300.000 € sobre el que se constituye un usufructo vitalicio a favor de una persona de 70 años. -/
def usufructoVitalicioDeSetenta : Desmembracion where
  valorTotal := euros 300000
  clase := .vitalicio
  edad := 70

example : usufructoVitalicioDeSetenta.usufructo = euros 57000 := by decide
example : usufructoVitalicioDeSetenta.nudaPropiedad = euros 243000 := by decide
example : usufructoVitalicioDeSetenta.nudaPropiedad + usufructoVitalicioDeSetenta.usufructo =
  euros 300000 := by decide
/-- A los 20 años el usufructo vale el 69 por 100 y la nuda propiedad el 31 por 100. -/
example : ({ usufructoVitalicioDeSetenta with edad := 20 }).usufructo = euros 207000 := by decide
example : ({ usufructoVitalicioDeSetenta with edad := 20 }).nudaPropiedad = euros 93000 := by decide
/-- Con la lectura literal del art. 26.a) el año veinte todavía vale el 70 por 100: el usufructo sube a
210.000 € y la nuda propiedad baja a 90.000 €. -/
def usufructoVitalicioLecturaLiteral : Desmembracion :=
  { usufructoVitalicioDeSetenta with edad := 20 }

example : usufructoVitalicioLecturaLiteral.usufructo
    ({ usufructoVitalicioDesdeVeinte := false } : CriteriosDeValoracion) = euros 210000 := by decide
example : usufructoVitalicioLecturaLiteral.nudaPropiedad
    ({ usufructoVitalicioDesdeVeinte := false } : CriteriosDeValoracion) = euros 90000 := by decide
/-- A los 79 años el usufructo toca el mínimo del 10 por 100 y ya no baja. -/
example : ({ usufructoVitalicioDeSetenta with edad := 79 }).usufructo = euros 30000 := by decide
example : ({ usufructoVitalicioDeSetenta with edad := 95 }).usufructo = euros 30000 := by decide

/-- Usufructo temporal de 10 años sobre el mismo piso. -/
def usufructoTemporalDeDiezAnios : Desmembracion where
  valorTotal := euros 300000
  clase := .temporal
  anios := 10

/-- Diez años al 2 por 100 son el 20 por 100: 60.000 € de usufructo y 240.000 € de nuda propiedad. -/
example : usufructoTemporalDeDiezAnios.usufructo = euros 60000 := by decide
example : usufructoTemporalDeDiezAnios.nudaPropiedad = euros 240000 := by decide
/-- Cuarenta años al 2 por 100 pasarían del 70 por 100 y la ley lo corta en 210.000 €. -/
example : ({ usufructoTemporalDeDiezAnios with anios := 40 }).usufructo = euros 210000 := by decide

/-- Usufructo vitalicio que, a su vez, es temporal: 30 años de duración y usufructuario de 70 años. -/
def usufructoVitalicioYTemporalDeTreintaAnios : Desmembracion where
  valorTotal := euros 300000
  clase := .vitalicioQueEsTambienTemporal
  anios := 30
  edad := 70

/-- Manda la regla que da más valor al usufructo: el 60 por 100 temporal frente al 19 por 100 vitalicio. -/
example : usufructoVitalicioYTemporalDeTreintaAnios.usufructo = euros 180000 := by decide
example : usufructoVitalicioYTemporalDeTreintaAnios.nudaPropiedad = euros 120000 := by decide

/-- Heredar la nuda propiedad de un piso de 300.000 € cuando el usufructo vitalicio es de un tercero de
70 años: el valor a efectos del Impuesto sobre Sucesiones y Donaciones es el de la nuda propiedad,
243.000 €. -/
def nudaPropiedadHeredada : TransmisionLucrativa where
  valorSegunISD := euros 243000
  valorDeMercadoAlAdquirir := euros 243000
  precioDeVenta := euros 260000

/-- La venta de la nuda propiedad tributa por la diferencia: 17.000 €. -/
example : nudaPropiedadHeredada.importe = eurosInt 17000 := by decide
/-- El usufructuario de ese mismo piso vende su usufructo, valorado en 57.000 €, por 60.000 €: gana 3.000 €,
que sumados a los 17.000 € del nudo propietario dan los 20.000 € de vender el pleno dominio por 320.000 €
heredándolo por 300.000 €. -/
example : nudaPropiedadHeredada.importe + importeEnLaTransmision (euros 57000) (euros 60000) =
  importeEnLaTransmision (euros 300000) (euros 320000) := by decide

/-! ## Exención por reinversión en vivienda habitual (art. 38.1) -/

/-- [RIRPF 41.3] Entrega de dinero destinada a adquirir la nueva vivienda habitual, con su fecha, porque la
reinversión puede hacerse «de una sola vez o sucesivamente» dentro de los dos años. -/
structure Entrega where
  /-- Importe de la entrega. -/
  importe : Centimos
  /-- Fecha de la entrega. -/
  fecha : Fecha
  deriving Repr, DecidableEq

/-- [LIRPF 38.1] [RIRPF 41.1] [RIRPF 41.3] Datos de la reinversión del importe obtenido en la venta de la
vivienda habitual en la adquisición de una nueva. -/
structure ReinversionEnViviendaHabitual where
  /-- Ganancia patrimonial obtenida en la transmisión de la vivienda habitual. -/
  ganancia : Centimos
  /-- Valor de transmisión de la vivienda habitual. -/
  valorDeTransmision : Centimos
  /-- Principal del préstamo pendiente de amortizar de la vivienda transmitida ([RIRPF 41.1]). -/
  principalPendienteDeAmortizar : Centimos := 0
  /-- Precio de adquisición de la nueva vivienda habitual. -/
  precioDeLaNuevaVivienda : Centimos
  /-- Préstamo con el que se financia la nueva vivienda habitual. Se recibe como dato de la operación y no
  limita el importe que se considera reinvertido: el art. 41.1 del Reglamento solo minora el importe
  obtenido por el préstamo pendiente de la vivienda transmitida
  (`el_prestamo_de_la_nueva_vivienda_no_reduce_la_exclusion`). -/
  prestamoDeLaNuevaVivienda : Centimos := 0
  /-- Entregas destinadas a la nueva vivienda. -/
  entregas : List Entrega := []
  /-- Fecha de la transmisión de la vivienda habitual. -/
  fechaDeLaTransmision : Fecha
  /-- La vivienda transmitida es la vivienda habitual del contribuyente ([RIRPF 41 bis]). -/
  esViviendaHabitual : Bool := true
  /-- La nueva adquisición es de una vivienda habitual ([RIRPF 41 bis]). -/
  laNuevaEsViviendaHabitual : Bool := true
  deriving Repr, DecidableEq

/-- [RIRPF 41.3] La entrega se hace dentro de los dos años anteriores o posteriores a la transmisión. -/
def ReinversionEnViviendaHabitual.entregaEnPlazo (r : ReinversionEnViviendaHabitual)
    (e : Entrega) : Bool :=
  decide (dentroDeMesesEnAmbosSentidos r.fechaDeLaTransmision e.fecha
    mesesParaReinvertirEnVivienda)

/-- [RIRPF 41.3] Importe aportado a la nueva vivienda con las entregas hechas dentro del plazo. -/
def ReinversionEnViviendaHabitual.importeAportado (r : ReinversionEnViviendaHabitual) : Centimos :=
  ((r.entregas.filter (fun e => r.entregaEnPlazo e)).map (fun e => e.importe)).sum

/-- [RIRPF 41.1] Importe total obtenido en la transmisión: el valor de transmisión minorado en el principal
del préstamo pendiente de la vivienda transmitida. -/
def ReinversionEnViviendaHabitual.importeTotalObtenido (r : ReinversionEnViviendaHabitual) : Centimos :=
  importeTotalObtenidoVivienda r.valorDeTransmision r.principalPendienteDeAmortizar

/-- [RIRPF 41.1] [RIRPF 41.4] Importe que se considera reinvertido: lo aportado, con el límite del precio
de la nueva vivienda. El préstamo con el que se financia la nueva vivienda no reduce nada: el art. 41.1
solo minora el importe obtenido por el principal pendiente de la vivienda **transmitida**, y la
reinversión se mide por el valor de adquisición de la nueva.
Caso: nueva vivienda de 180.000 € financiada con un préstamo de 60.000 € y 120.000 € aportados de la
venta: se consideran reinvertidos los 120.000 € aportados, igual que si no hubiera préstamo.
Fuente: art. 41.1 y 41.4 del RD 439/2007 y STS 1239/2020, de 1 de octubre (ROJ STS 3049/2020, rec.
1056/2019): «la reinversión ha de entenderse en sentido económico considerando la totalidad del valor de
adquisición de la nueva vivienda con independencia de si su importe ha sido satisfecho o financiado». -/
def ReinversionEnViviendaHabitual.importeReinvertido (r : ReinversionEnViviendaHabitual) : Centimos :=
  minCentimos r.importeAportado r.precioDeLaNuevaVivienda

/-- [LIRPF 38.1] Ganancia excluida de gravamen por reinversión en vivienda habitual: la parte proporcional a
la cantidad reinvertida sobre el importe total obtenido, si las dos viviendas son habituales. -/
def ReinversionEnViviendaHabitual.gananciaExcluida (r : ReinversionEnViviendaHabitual) : Centimos :=
  if r.esViviendaHabitual = true ∧ r.laNuevaEsViviendaHabitual = true then
    gananciaExcluidaProporcional r.ganancia r.importeTotalObtenido r.importeReinvertido
  else 0

/-- [LIRPF 38.1, párrafo 2] [RIRPF 41.4] Ganancia que queda sometida a gravamen por no haberse reinvertido
todo lo percibido: el prorrateo del art. 38.1, párrafo 2, LIRPF y del art. 41.4 del Reglamento. El
incumplimiento de alguna de las condiciones —señaladamente, el plazo de la reinversión— somete a
gravamen la parte correspondiente ([RIRPF 41.5]). -/
def ReinversionEnViviendaHabitual.gananciaSujeta (r : ReinversionEnViviendaHabitual) : Centimos :=
  gananciaPorIncumplimientoDeLaReinversion r.ganancia r.gananciaExcluida

/-- [RIRPF 41.1] La hipoteca pendiente de la vivienda transmitida solo puede reducir el importe que hay que
reinvertir. -/
theorem la_hipoteca_reduce_el_importe_a_reinvertir (r : ReinversionEnViviendaHabitual) :
    r.importeTotalObtenido ≤ r.valorDeTransmision := by
  unfold ReinversionEnViviendaHabitual.importeTotalObtenido importeTotalObtenidoVivienda
  exact Nat.sub_le _ _

/-- [LIRPF 38.1] La ganancia excluida crece con el importe reinvertido: reinvertir más nunca perjudica. -/
theorem la_exclusion_crece_con_el_importe (g total a b : Centimos) (h : a ≤ b) :
    gananciaExcluidaProporcional g total a ≤ gananciaExcluidaProporcional g total b := by
  unfold gananciaExcluidaProporcional
  by_cases ha : total ≤ a
  · have hb : total ≤ b := Nat.le_trans ha h
    simp only [ha, hb, ite_true]
    exact Nat.le_refl g
  · by_cases hb : total ≤ b
    · simp only [ha, hb, ite_true, ite_false]
      have hlt : a < total := Nat.lt_of_not_ge ha
      have hle : g * a ≤ g * total := Nat.mul_le_mul_left g (Nat.le_of_lt hlt)
      refine Nat.le_trans (Nat.div_le_div_right hle) ?_
      rw [Nat.mul_div_left g (Nat.lt_of_le_of_lt (Nat.zero_le a) hlt)]
      exact Nat.le_refl g
    · simp only [ha, hb, ite_false]
      exact Nat.div_le_div_right (Nat.mul_le_mul_left g h)

/-- [LIRPF 38.1] [RIRPF 41.4] Reinvertir el importe total obtenido, que es el valor de transmisión menos la
hipoteca pendiente, excluye la ganancia íntegra: no hace falta reinvertir el precio de la venta. -/
theorem reinvertir_el_importe_neto_excluye_toda_la_ganancia (r : ReinversionEnViviendaHabitual)
    (hv : r.esViviendaHabitual = true) (hn : r.laNuevaEsViviendaHabitual = true)
    (h : r.importeTotalObtenido ≤ r.importeReinvertido) :
    r.gananciaExcluida = r.ganancia := by
  unfold ReinversionEnViviendaHabitual.gananciaExcluida
  simp only [hv, hn, and_self, ite_true]
  exact reinversion_total_excluye_toda_la_ganancia r.ganancia r.importeTotalObtenido _ h

/-- [RIRPF 41.1] [RIRPF 41.4] El préstamo con el que se financia la nueva vivienda no altera el importe que
se considera reinvertido ni la ganancia excluida: la reinversión se mide por el valor de adquisición de la
nueva vivienda, sea cual sea su financiación.
Caso: la misma venta con un préstamo nuevo de 60.000 € y con uno de 150.000 € da la misma ganancia exenta.
Fuente: art. 41.1 y 41.4 del RD 439/2007 y STS 1239/2020, de 1 de octubre (ROJ STS 3049/2020). -/
theorem el_prestamo_de_la_nueva_vivienda_no_reduce_la_exclusion (r : ReinversionEnViviendaHabitual)
    (p : Centimos) :
    ({ r with prestamoDeLaNuevaVivienda := p }).gananciaExcluida = r.gananciaExcluida := by
  unfold ReinversionEnViviendaHabitual.gananciaExcluida
    ReinversionEnViviendaHabitual.importeReinvertido
  rfl

/-! ### Casos de reinversión en vivienda habitual -/

/-- Venta de la vivienda habitual por 200.000 €, con una hipoteca pendiente de 80.000 €, en la que se
obtiene una ganancia de 100.000 €; se compra otra vivienda por 150.000 € enteramente con el dinero obtenido
en 2027. -/
def reinversionTotalEnVivienda : ReinversionEnViviendaHabitual where
  ganancia := euros 100000
  valorDeTransmision := euros 200000
  principalPendienteDeAmortizar := euros 80000
  precioDeLaNuevaVivienda := euros 150000
  entregas := [⟨euros 120000, ⟨2027, 3, 1⟩⟩]
  fechaDeLaTransmision := ⟨2026, 5, 10⟩

/-- El importe total obtenido son 120.000 € y no 200.000 €: la hipoteca pendiente se descuenta. -/
example : reinversionTotalEnVivienda.importeTotalObtenido = euros 120000 := by decide
/-- Reinvertir esos 120.000 € excluye la ganancia íntegra de 100.000 €. -/
example : reinversionTotalEnVivienda.importeReinvertido = euros 120000 := by decide
example : reinversionTotalEnVivienda.gananciaExcluida = euros 100000 := by decide
example : reinversionTotalEnVivienda.gananciaSujeta = euros 0 := by decide

/-- La misma venta reinvirtiendo solo 60.000 €. -/
def reinversionParcialEnVivienda : ReinversionEnViviendaHabitual :=
  { reinversionTotalEnVivienda with entregas := [⟨euros 60000, ⟨2027, 3, 1⟩⟩] }

/-- El prorrateo es sobre el importe neto: 60.000 sobre 120.000 excluyen la mitad de la ganancia. -/
example : reinversionParcialEnVivienda.gananciaExcluida = euros 50000 := by decide
/-- Sobre el precio de la venta el mismo prorrateo daría solo 30.000 €: la hipoteca no se descuenta dos
veces. -/
example : gananciaExcluidaProporcional (euros 100000) (euros 200000) (euros 60000) = euros 30000 :=
  by decide
example : reinversionParcialEnVivienda.gananciaSujeta = euros 50000 := by decide

/-- Reinversión hecha en dos entregas sucesivas, una en 2026 y otra en 2027, dentro de los dos años. -/
def reinversionEnDosEntregas : ReinversionEnViviendaHabitual :=
  { reinversionTotalEnVivienda with
    entregas := [⟨euros 60000, ⟨2026, 11, 20⟩⟩, ⟨euros 60000, ⟨2027, 9, 20⟩⟩] }

/-- Las dos entregas suman 120.000 € dentro de plazo y excluyen toda la ganancia. -/
example : reinversionEnDosEntregas.importeAportado = euros 120000 := by decide
example : reinversionEnDosEntregas.gananciaExcluida = euros 100000 := by decide
/-- Una entrega hecha en 2029, pasado el plazo de dos años, no cuenta: solo quedan 60.000 €. -/
def reinversionConEntregaFueraDePlazo : ReinversionEnViviendaHabitual :=
  { reinversionTotalEnVivienda with
    entregas := [⟨euros 60000, ⟨2026, 11, 20⟩⟩, ⟨euros 60000, ⟨2029, 9, 20⟩⟩] }

example : reinversionConEntregaFueraDePlazo.importeAportado = euros 60000 := by decide
example : reinversionConEntregaFueraDePlazo.gananciaExcluida = euros 50000 := by decide

/-- La nueva vivienda se financia en parte con un préstamo: cuesta 180.000 € y el banco presta 60.000 €,
aportándose los 120.000 € obtenidos en la venta. -/
def reinversionConPrestamoNuevo : ReinversionEnViviendaHabitual :=
  { reinversionTotalEnVivienda with
    precioDeLaNuevaVivienda := euros 180000
    prestamoDeLaNuevaVivienda := euros 60000 }

/-- Se consideran reinvertidos los 120.000 € obtenidos, de modo que la exclusión es íntegra: 100.000 €. El
préstamo nuevo no minora nada, porque la reinversión se mide por el valor de adquisición de la nueva
vivienda ([RIRPF 41.1], STS 1239/2020, de 1 de octubre). -/
example : reinversionConPrestamoNuevo.importeReinvertido = euros 120000 := by decide
example : reinversionConPrestamoNuevo.gananciaExcluida = euros 100000 := by decide
/-- La misma venta comprando una vivienda de 300.000 € que el banco financia con 180.000 €: el
contribuyente aporta los 120.000 € obtenidos. -/
def reinversionConPrestamoAbultado : ReinversionEnViviendaHabitual :=
  { reinversionConPrestamoNuevo with
    precioDeLaNuevaVivienda := euros 300000
    prestamoDeLaNuevaVivienda := euros 180000 }

/-- Aunque el banco financie la mayor parte del precio, la exclusión sigue siendo la íntegra: se
consideran reinvertidos los 120.000 € obtenidos ([RIRPF 41.1], [RIRPF 41.4]). -/
example : reinversionConPrestamoAbultado.gananciaExcluida = euros 100000 := by decide

/-- Si la vivienda transmitida no es la habitual no hay exclusión alguna, aunque se reinvierta todo. -/
example : ({ reinversionTotalEnVivienda with esViviendaHabitual := false }).gananciaExcluida = 0 :=
  by decide
/-- Tampoco si la nueva vivienda no es habitual. -/
example : ({ reinversionTotalEnVivienda with laNuevaEsViviendaHabitual := false }).gananciaExcluida =
  0 := by decide

/-! ## Mayores de 65 años: vivienda habitual y renta vitalicia (arts. 33.4.b y 38.3) -/

/-- [LIRPF 38.3] [RIRPF 42.2] [RIRPF 42.4] Datos de la renta vitalicia asegurada que constituye un
contribuyente mayor de 65 años con el importe obtenido en la transmisión. -/
structure RentaVitaliciaDelMayorDe65 where
  /-- Edad del contribuyente. -/
  edadDelContribuyente : Nat
  /-- Ganancia patrimonial obtenida en la transmisión. -/
  ganancia : Centimos
  /-- Valor de transmisión del elemento patrimonial. -/
  valorDeTransmision : Centimos
  /-- Principal del préstamo pendiente de amortizar que gravaba el elemento transmitido. -/
  principalPendienteDeAmortizar : Centimos := 0
  /-- Importe destinado a constituir la renta vitalicia. -/
  importeDestinado : Centimos
  /-- Importe de las reinversiones anteriores en rentas vitalicias ([RIRPF 42.4]). -/
  reinversionesAnteriores : Centimos := 0
  /-- Fecha de la transmisión. -/
  fechaDeLaTransmision : Fecha
  /-- Fecha de constitución de la renta vitalicia. -/
  fechaDeConstitucion : Fecha
  /-- Derechos económicos de la renta vitalicia anticipados por el contribuyente ([RIRPF 42.5]). -/
  importeAnticipado : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 38.3] Importe total obtenido en la transmisión a efectos de la renta vitalicia: el valor de
transmisión, sin descontar el préstamo pendiente, porque la minoración del art. 41.1 del Reglamento se
limita «exclusivamente» a la reinversión en vivienda habitual y el art. 42 no la reproduce.
Caso: venta por 300.000 € con una hipoteca pendiente de 100.000 €: el importe obtenido a estos efectos son
300.000 €, no 200.000 €.
Fuente: art. 38.3 LIRPF («el importe total obtenido por la transmisión»), art. 41.1 del RD 439/2007
(«exclusivamente a estos efectos») y art. 42 del mismo Reglamento, que no contiene la minoración. -/
def RentaVitaliciaDelMayorDe65.importeTotalObtenido (r : RentaVitaliciaDelMayorDe65) : Centimos :=
  r.valorDeTransmision

/-- [LIRPF 38.3] Datos de la reinversión en renta vitalicia del módulo de ganancias patrimoniales, con el
importe obtenido que resulta de este módulo. -/
def RentaVitaliciaDelMayorDe65.reinversion (r : RentaVitaliciaDelMayorDe65) :
    ReinversionRentaVitalicia :=
  { edadDelContribuyente := r.edadDelContribuyente
    ganancia := r.ganancia
    importeTotalObtenido := r.importeTotalObtenido
    importeReinvertido := r.importeDestinado
    reinversionesAnteriores := r.reinversionesAnteriores
    fechaDeLaTransmision := r.fechaDeLaTransmision
    fechaDeConstitucion := r.fechaDeConstitucion
    importeAnticipado := r.importeAnticipado }

/-- [LIRPF 38.3] Ganancia excluida de gravamen por la renta vitalicia asegurada: la que resulta del art. 38.3
y del art. 42 del Reglamento, con el límite acumulado de 240.000 euros. -/
def RentaVitaliciaDelMayorDe65.gananciaExcluida (r : RentaVitaliciaDelMayorDe65) : Centimos :=
  r.reinversion.gananciaExcluida

/-- [LIRPF 38.3] Ganancia que queda finalmente excluida después de la anticipación de los derechos
económicos de la renta vitalicia ([RIRPF 42.5]). -/
def RentaVitaliciaDelMayorDe65.gananciaExcluidaFinal (r : RentaVitaliciaDelMayorDe65) : Centimos :=
  r.reinversion.gananciaExcluidaFinal

/-- [LIRPF 33.4.b)] [LIRPF 38.3] Ganancia excluida de gravamen de un mayor de 65 años: la mayor de las que
permiten la exención de la vivienda habitual y la renta vitalicia asegurada.
Interpretación: el texto no ordena acumular las dos vías ni prefiere una; se toma la mayor porque ambas
son «podrán excluirse» y el resultado nunca puede superar la ganancia obtenida. No se modela la
acumulación porque ninguna de las dos normas la autoriza para la misma ganancia.
Caso: venta de la vivienda habitual por 300.000 € con una ganancia de 120.000 € y 240.000 € destinados a
renta vitalicia: la vivienda excluye 120.000 € y la renta vitalicia 96.000 €; se aplica la primera.
Fuente: arts. 33.4.b) y 38.3 LIRPF («podrán excluirse de gravamen»), sin regla de acumulación. -/
def exencionDelMayorDe65 (v : TransmisionVivienda334) (r : RentaVitaliciaDelMayorDe65) : Centimos :=
  maxCentimos (if v.exenta then r.ganancia else 0) r.gananciaExcluida

/-- [LIRPF 38.3] La renta vitalicia nunca excluye más ganancia que la obtenida. -/
theorem la_renta_vitalicia_no_excede_la_ganancia (r : RentaVitaliciaDelMayorDe65)
    (h : r.importeDestinado ≤ r.importeTotalObtenido) :
    r.gananciaExcluida ≤ r.ganancia := by
  unfold RentaVitaliciaDelMayorDe65.gananciaExcluida ReinversionRentaVitalicia.gananciaExcluida
  by_cases hc : r.reinversion.procedeLaExclusion
  · simp only [hc, ite_true]
    refine excluida_no_supera_la_ganancia _ _ _ (Nat.le_trans ?_ h)
    unfold RentaVitaliciaDelMayorDe65.reinversion
      ReinversionRentaVitalicia.importeConsideradoReinvertido
      importeConsideradoReinvertidoEnRentaVitalicia
    exact minCentimos_le_izquierda _ _
  · simp only [hc, ite_false]
    exact Nat.zero_le _

/-- [LIRPF 33.4.b)] Quien transmite su vivienda habitual con 65 años no mejora con la renta vitalicia: la
exención de la vivienda ya excluye toda la ganancia. -/
theorem la_vivienda_habitual_agota_la_exencion (v : TransmisionVivienda334)
    (r : RentaVitaliciaDelMayorDe65) (hv : v.exenta)
    (h : r.importeDestinado ≤ r.importeTotalObtenido) :
    exencionDelMayorDe65 v r = r.ganancia := by
  unfold exencionDelMayorDe65
  simp only [hv, ite_true, maxCentimos_eq_max]
  exact Nat.max_eq_left (la_renta_vitalicia_no_excede_la_ganancia r h)

/-- [LIRPF 38.3] Sin haber cumplido los 65 años no hay exclusión por renta vitalicia. -/
theorem sin_65_anios_no_hay_exclusion (r : RentaVitaliciaDelMayorDe65)
    (h : r.edadDelContribuyente < 65) : r.gananciaExcluida = 0 := by
  unfold RentaVitaliciaDelMayorDe65.gananciaExcluida ReinversionRentaVitalicia.gananciaExcluida
  by_cases hc : r.reinversion.procedeLaExclusion
  · simp only [hc, ite_true]
    exact absurd hc.1 (Nat.not_le.mpr h)
  · simp only [hc, ite_false]

/-- [LIRPF 38.1] Sin importe reinvertido y con algo percibido no hay ganancia excluida. -/
theorem excluida_con_importe_cero (g total : Centimos) (h : total ≠ 0) :
    gananciaExcluidaProporcional g total 0 = 0 := by
  unfold gananciaExcluidaProporcional
  by_cases ht : total ≤ 0
  · exact absurd (Nat.le_zero.mp ht) h
  · simp only [ht, ite_false, Nat.mul_zero, Nat.zero_div]

/-- [LIRPF 38.3] [RIRPF 42.4] Agotado el límite acumulado de 240.000 euros no queda ganancia que excluir. -/
theorem el_limite_de_240000_agota_la_exclusion (r : RentaVitaliciaDelMayorDe65)
    (h : limiteRentaVitalicia ≤ r.reinversionesAnteriores) (ht : r.importeTotalObtenido ≠ 0) :
    r.gananciaExcluida = 0 := by
  unfold RentaVitaliciaDelMayorDe65.gananciaExcluida ReinversionRentaVitalicia.gananciaExcluida
  by_cases hc : r.reinversion.procedeLaExclusion
  · simp only [hc, ite_true]
    have hcero : r.reinversion.importeConsideradoReinvertido = 0 := by
      unfold RentaVitaliciaDelMayorDe65.reinversion
        ReinversionRentaVitalicia.importeConsideradoReinvertido
        importeConsideradoReinvertidoEnRentaVitalicia
      rw [Nat.sub_eq_zero_of_le h]
      exact minCentimos_es_derecha _ _ (Nat.zero_le _)
    rw [hcero]
    exact excluida_con_importe_cero _ _ ht
  · simp only [hc, ite_false]

/-- [LIRPF 38.3] [RIRPF 41.1] El préstamo pendiente de la vivienda transmitida no minora el importe de la
renta vitalicia: el art. 41.1 del Reglamento limita esa minoración «exclusivamente» a la reinversión en
vivienda habitual. -/
theorem la_hipoteca_no_minora_el_importe_de_la_renta_vitalicia (r : RentaVitaliciaDelMayorDe65) :
    r.importeTotalObtenido = r.valorDeTransmision := rfl

/-- [LIRPF 38.1] [LIRPF 38.3] La misma venta con hipoteca pendiente se mide de dos formas: la reinversión en
vivienda habitual descuenta el préstamo y la renta vitalicia, no. -/
theorem las_dos_reinversiones_miden_el_importe_de_forma_distinta (r : RentaVitaliciaDelMayorDe65) :
    importeTotalObtenidoVivienda r.valorDeTransmision r.principalPendienteDeAmortizar ≤
      r.importeTotalObtenido := by
  unfold RentaVitaliciaDelMayorDe65.importeTotalObtenido importeTotalObtenidoVivienda
  exact Nat.sub_le _ _

/-! ### Casos de mayores de 65 años -/

/-- Local vendido por un contribuyente de 70 años por 300.000 €, con una ganancia de 120.000 €, que destina
240.000 € a constituir una renta vitalicia tres meses después. -/
def rentaVitaliciaDelSetenta : RentaVitaliciaDelMayorDe65 where
  edadDelContribuyente := 70
  ganancia := euros 120000
  valorDeTransmision := euros 300000
  importeDestinado := euros 240000
  fechaDeLaTransmision := ⟨2026, 2, 10⟩
  fechaDeConstitucion := ⟨2026, 5, 10⟩

/-- Destinando el máximo de 240.000 € de los 300.000 € obtenidos se excluye el 80 por 100 de la ganancia:
96.000 €. -/
example : rentaVitaliciaDelSetenta.importeTotalObtenido = euros 300000 := by decide
example : rentaVitaliciaDelSetenta.gananciaExcluida = euros 96000 := by decide
/-- Destinando 200.000 € de los 300.000 € se reinvierte el 66,66 por 100 y se excluyen 80.000 €. -/
example : ({ rentaVitaliciaDelSetenta with importeDestinado := euros 200000 }).gananciaExcluida = euros 80000 := by
  decide
/-- A los 64 años no hay exclusión alguna, aunque se destine todo el importe. -/
example : ({ rentaVitaliciaDelSetenta with edadDelContribuyente := 64 }).gananciaExcluida = 0 :=
  by decide
/-- Constituida a los siete meses, fuera del plazo de seis meses del art. 42.2 del Reglamento. -/
example : ({ rentaVitaliciaDelSetenta with fechaDeConstitucion := ⟨2026, 9, 11⟩ }).gananciaExcluida =
  0 := by decide
/-- Con 65 años recién cumplidos sí procede. -/
example : ({ rentaVitaliciaDelSetenta with edadDelContribuyente := 65 }).gananciaExcluida =
  euros 96000 := by decide
/-- Con 200.000 € ya destinados a otra renta vitalicia solo caben 40.000 € más y la exclusión baja a
16.000 €. -/
example : ({ rentaVitaliciaDelSetenta with reinversionesAnteriores := euros 200000 }).gananciaExcluida =
  euros 16000 := by decide
/-- Agotado el límite de 240.000 € no queda nada por excluir. -/
example : ({ rentaVitaliciaDelSetenta with reinversionesAnteriores := euros 240000 }).gananciaExcluida =
  0 := by decide

/-- El mismo local con una hipoteca pendiente de 100.000 €. -/
def rentaVitaliciaConHipoteca : RentaVitaliciaDelMayorDe65 :=
  { rentaVitaliciaDelSetenta with principalPendienteDeAmortizar := euros 100000 }

/-- La renta vitalicia se mide sobre los 300.000 € del valor de transmisión, sin descontar la hipoteca:
96.000 € de exclusión. -/
example : rentaVitaliciaConHipoteca.importeTotalObtenido = euros 300000 := by decide
example : rentaVitaliciaConHipoteca.gananciaExcluida = euros 96000 := by decide
/-- La misma venta con la minoración del art. 41.1 del Reglamento, que solo rige para la reinversión en
vivienda habitual, dejaría lo percibido en 200.000 € y la exclusión en 120.000 €. -/
example : importeTotalObtenidoVivienda rentaVitaliciaConHipoteca.valorDeTransmision
    rentaVitaliciaConHipoteca.principalPendienteDeAmortizar = euros 200000 := by decide
example : gananciaExcluidaProporcional (euros 120000) (euros 200000) (euros 200000) =
  euros 120000 := by decide

/-- Anticipación de 120.000 € de los derechos económicos de la renta vitalicia. -/
example : ({ rentaVitaliciaDelSetenta with importeAnticipado := euros 120000 }).gananciaExcluidaFinal =
  euros 48000 := by decide

/-- Contribuyente de 70 años que vende su vivienda habitual por 300.000 € con una ganancia de 120.000 € y
destina 240.000 € a la renta vitalicia. -/
def viviendaHabitualYrentaVitalicia : TransmisionVivienda334 :=
  transmision334 true 70

/-- La vivienda habitual excluye los 120.000 € íntegros: la renta vitalicia no mejora el resultado. -/
example : exencionDelMayorDe65 viviendaHabitualYrentaVitalicia rentaVitaliciaDelSetenta =
  euros 120000 := by decide
/-- Si el usufructo vitalicio es de otra persona, la vivienda habitual no está exenta y solo queda la renta
vitalicia: 96.000 €. -/
example : exencionDelMayorDe65
    (transmision334 true 70 .noReconocida .nudaPropiedadYaDesmembrada) rentaVitaliciaDelSetenta =
  euros 96000 := by decide
/-- A los 64 años, sin vivienda habitual exenta, no hay exención alguna: ni por el art. 33.4.b) ni por el
art. 38.3. -/
example : exencionDelMayorDe65
    (transmision334 false 64 .noReconocida .nudaPropiedadYaDesmembrada)
    ({ rentaVitaliciaDelSetenta with edadDelContribuyente := 64 }) = 0 := by decide
