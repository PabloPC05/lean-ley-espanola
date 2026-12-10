import LeyEspanola.ImpuestosEspeciales.LeyImpuestosEspeciales

/-!
# Flujos de liquidación de los Impuestos Especiales

Este módulo no formaliza preceptos nuevos. Encadena, en escenarios de extremo a extremo, las
definiciones que `LeyEspanola/ImpuestosEspeciales/LeyImpuestosEspeciales.lean` declara para la
**Ley 38/1992, de 28 de diciembre, de Impuestos Especiales** (BOE-A-1992-28741, texto consolidado a
30/09/2026), para comprobar que la conjunción de sus piezas no esconde contradicciones: que un paso
cuyo resultado alimenta al siguiente no se da por cumplido en un sitio y negado en otro. Cuando un
paso no se puede encadenar con la definición del módulo que lo formaliza, se dice aquí —y no se
toca el otro módulo—.

Se formalizan cuatro flujos, cada uno con sus escenarios y sus variantes:

1. **Cerveza y alcohol**: del producto a la cuota del período. El grado alcohólico y el grado Plato
   deciden el epígrafe y la cuota por hectolitro ([LIE 26.1], [LIE 26.2]); en las bebidas derivadas,
   el grado y el volumen se convierten en centésimas de hectolitro de alcohol puro y se aplica el
   tipo del [LIE 39] —o el canario del [LIE 23.6]—; la pérdida amparada por el [LIE 6.1], la
   exención común del [LIE 9.1] y la salida del [LIE 7.1.a] deciden si la línea devenga; y la
   devolución del [LIE 10.1] se cuantifica sobre la cuota soportada ([LIE 10.2]), con el límite de
   que el producto empleado como combustible no se devuelve ([LIE 10.1.b], párrafo segundo).
2. **Hidrocarburos, biocarburantes incluidos**: el epígrafe de la tarifa 1.ª y la cantidad deciden la
   cuota ([LIE 50.1]); los epígrafes 1.13 a 1.15 de biocarburantes y biocombustibles
   ([LIE 50 bis.1]) se liquidan con el tipo de su epígrafe y no con uno propio; la tarifa 2.ª remite
   al tipo de la tarifa 1.ª ([LIE 50.1]); el carburante en depósito portátil se exime hasta el
   límite del [LIE 51.5] y [LIE 51.6]; y la devolución parcial del gasóleo de uso profesional
   ([LIE 52 bis.2], [LIE 52 bis.6]) y la del gasóleo agrícola ([LIE 52 ter]) restan de lo devengado,
   con el tipo de la nota de vigencia del [LIE 52 bis.6].
3. **Electricidad**: base imponible del [LIE 97], reducción del 85 por 100 ([LIE 98.1]) o del 100
   por 100 ([LIE 98.2], [LIE 98.3]), cuota íntegra al tipo del [LIE 99.1] ([LIE 100]) y cuota mínima
   de 0,50 €/MWh ([LIE 99.2.a]) o de 1 €/MWh ([LIE 99.2.b]), sin mínimo en los usos del [LIE 99.4];
   la no sujeción de los generadores de hasta 100 kW ([LIE 93]) y las exenciones del [LIE 94], con
   el límite de 50 MW ([LIE 94.5]); y la repercusión íntegra del [LIE 101.1].
4. **Matriculación (IEDMT)**: la sujeción del [LIE 65.1], la exención del [LIE 66.1.d] para el
   vehículo de la persona con discapacidad —con reconocimiento previo y certificación
   ([LIE 66.2])—, la base del [LIE 69], la reducción del [LIE 66.4] y la cuota del [LIE 70 bis.1]
   con el tipo del [LIE 70.2]; y, sobre todo, la **pérdida de la exención por transmisión**: el
   [LIE 66.1.d.2.º] prohíbe transmitir «inter vivos» en los cuatro años siguientes, el
   [LIE 66.1.n.5.º] prohíbe transmitir el medio exento por traslado de residencia en los doce meses
   siguientes y el [LIE 65.3] obliga, en ambos casos, a autoliquidar con referencia al momento en
   que se produce la modificación ([LIE 68.3]).

Los escenarios se declaran como `def` para que las variantes se obtengan con `{ … with … }` de un
solo campo, y cada uno se comprueba con `example … := by decide`. La última sección, «Integración
entre flujos», encadena unos flujos con otros: un mismo avituallamiento exento ([LIE 9.1.e]) exime a
la vez la cerveza y el gasóleo, la devolución del [LIE 10.2] cancela exactamente la cuota devengada,
Canarias grava menos en el alcohol y en la matriculación, y el total del grupo es la suma de los
cuatro flujos.

## Simplificaciones

Simplificación: el flujo liquida por centésimas de hectolitro en las bebidas y por la unidad del
epígrafe en los hidrocarburos (miles de litros, toneladas y gigajulios), que son las unidades de
`LeyImpuestosEspeciales`; las fracciones de litro no se representan.
Caso: un taxi que consume 5.500 litros declara 5 miles de litros y no puede reclamar la devolución de
los 500 litros sueltos, 12,50 € al tipo estructural de 25 € por 1.000 litros del [LIE 52 bis.6.a)].
Fuente: LIE arts. 26.1, 39 y 50.1, que fijan los tipos por hectolitro, por 1.000 litros, por tonelada
y por gigajulio.

Simplificación: el período de liquidación es un dato implícito del flujo —una lista de líneas y de
solicitudes— y no se periodifica por meses o trimestres, porque los plazos de declaración están en el
Reglamento de los Impuestos Especiales, que este módulo no importa.
Caso: cuatro entregas trimestrales dan la misma cuota que su suma anual, aunque el mínimo eléctrico
del [LIE 99.2] se calcula período a período y no por ejercicio.
Fuente: arts. 44, 140 y 147 del Reglamento de los Impuestos Especiales (Real Decreto 1165/1995), que
este módulo no importa.

Simplificación: el tipo del Impuesto sobre la Electricidad se aplica truncando al céntimo
(`cuotaIntegraElectrica`), y el flujo compone ese truncamiento con el mínimo por MWh sin redondear por
período.
Caso: dos bloques de 60 € de base liquidable liquidan 3,06 € cada uno, 6,12 € en total, mientras que
la base junta de 120 € daría 6,13 €: el céntimo que cada bloque trunca no se redistribuye.
Fuente: LIE arts. 99.1 y 100.

Interpretación: el volumen de alcohol puro se trunca antes de aplicar el tipo del [LIE 39] o se
multiplica el tipo por el grado y por el volumen y se trunca una sola vez. La diferencia cambia el
importe y el texto no la resuelve: es el criterio `elAlcoholPuroSeTruncaAntesDelTipo` de `Criterios`.
Caso: 0,33 hectolitros de una bebida de 40 % vol. dan 124,66 € con el criterio adoptado y 126,58 € con
la lectura contraria.
Fuente: LIE art. 39.

Interpretación: la autoliquidación por pérdida de la exención del [LIE 66.1.d] se calcula sobre el
valor de mercado del medio en el momento de la transmisión y no sobre la base de la matriculación
originaria. Es el criterio `baseDeLaPerdidaEsElValorDeMercado` de `Criterios`.
Caso: un turismo de 130 g/km matriculado exento con base de 20.000 € y transmitido a los dos años con
un valor de mercado de 12.000 € se autoliquida por 570 € y no por 950 €.
Fuente: LIE arts. 65.3, 68.3 y 69.

## Desajustes del modelo encontrados al encadenar

Desajuste del modelo: `noSujeta .fabricacion` con los datos por defecto de `DatosPerdida` vale `true`,
porque una pérdida del 0 por 100 cabe en un porcentaje reglamentario del 0 por 100. Una línea sin
pérdida declarada queda así «no sujeta» si se deja el valor por defecto. El flujo no puede usar ese
valor y lleva la pérdida como `Option DatosPerdida`; la comprobación de que una pérdida nula no es una
pérdida debería vivir en el módulo de la Ley.
Caso: la misma cerveza de 500 hectolitros devenga 4.980 € con `perdida := none` y 0 € con
`perdida := some { }`.
Fuente: LIE art. 6.1.

Desajuste del modelo: `cuotaCervezaPorHectolitro` trunca dentro del epígrafe 5 —0,91 € por hectolitro
y grado Plato ([LIE 26.1])— y el flujo vuelve a truncar al aplicar el volumen en centésimas de
hectolitro, de modo que la línea pierde la fracción de céntimo por hectolitro que el módulo de la Ley ya
había descartado, multiplicada por el volumen. El flujo lo deja a la vista en vez de corregirlo, porque
el tipo por hectolitro es el del módulo de la Ley.
Caso: 500 hectolitros de cerveza de 21 grados Plato (20,8 con la tolerancia del [LIE 26.2]) liquidan
9.460 €, frente a los 9.464 € del producto exacto a 0,91 € por hectolitro y grado Plato.
Fuente: LIE art. 26.1, epígrafe 5.

Desajuste del modelo: `cuotaElectrica` aplica la cuota mínima bloque a bloque, mientras el [LIE 99.2],
párrafo segundo, la refiere al «suministro o consumo total del periodo expresado en megavatios-hora».
Un período con un bloque sujeto y otro exento da un mínimo distinto según se agregue o no, y ni la Ley
ni este módulo deciden cuál de las dos lecturas vale.
Caso: 10 MWh sujetos con 10 € de base y 90 MWh exentos: bloque a bloque el mínimo son 10 € y agregando
el consumo del período, 100 €.
Fuente: LIE art. 99.2, párrafo segundo.

Desajuste del modelo: `noSujetaLaElectricidad 0` vale `true`, de modo que un suministro tomado de la red
—sin generadores propios— queda «no sujeto» por el [LIE 93] si se le pasa la potencia por defecto del
`ConsumoDeElectricidad`. El flujo no puede usar ese valor y lleva la generación propia como
`Option Nat`: la no sujeción solo se plantea cuando hay generadores. La comprobación de que sin
generadores no hay autoconsumo debería vivir en el módulo de la Ley.
Caso: 10 MWh con 1.000 € de base dan 51,12 € con `generacionPropiaKW := some 101` y 0 € si el flujo
tomara la potencia por defecto, que es 0.
Fuente: LIE art. 93.

## No formalizado en el flujo

- La periodificación de las declaraciones (arts. 44, 140 y 147 del Reglamento de los Impuestos
  Especiales) y los modelos de autoliquidación: son plazos y documentos, no cuantías.
- La regularización de la repercusión del [LIE 101.1], párrafo segundo, cuando los datos del
  beneficiario de una reducción llegan después: su importe depende del procedimiento reglamentario.
- Los regímenes de destilación artesanal ([LIE 40.2.a]) y de cosechero ([LIE 41]): su liquidación es
  anual y por cosechero, no por salida de fábrica, y el módulo de la Ley ya los formaliza.
- Las sanciones del [LIE 19] y las propias del impuesto sobre la electricidad ([LIE 103]): el flujo
  liquida la cuota, no la infracción.
- Las devoluciones del [LIE 66.3] al revendedor de medios de transporte: se formalizan en el módulo de
  la Ley y no se encadenan aquí porque su base es el valor del medio en el momento del envío, que es un
  dato del flujo de matriculación ya cerrado.
-/

namespace LeyEspanola.ImpuestosEspeciales.FlujosIIEE

open LeyEspanola.ImpuestosEspeciales
open LeyEspanola.ImpuestosEspeciales.LeyImpuestosEspeciales

/-! ## Criterios interpretativos del flujo -/

/-- Criterios de la Ley 38/1992 que este flujo hereda del módulo de la Ley y pasa tal cual. -/
abbrev CriteriosDeLaLey := LeyEspanola.ImpuestosEspeciales.LeyImpuestosEspeciales.Criterios

/-- Bifurcaciones interpretativas propias del flujo, que el texto no resuelve y que cambian el
importe de la liquidación. -/
structure Criterios where
  /-- [LIE 39] ¿Se trunca el volumen de alcohol puro antes de aplicar el tipo?
  `true` = sí (lectura adoptada: se trunca el producto del grado por el volumen en centésimas de
  hectolitro y el tipo se aplica después, que es la cadena de `centesimasDeAlcoholPuro` y
  `cuotaAlcohol`); `false` = no (se multiplica el tipo por el grado y por el volumen y se trunca una
  sola vez al céntimo).
  Caso: 0,33 hectolitros de una bebida de 40 % vol. dan 124,66 € con `true` y 126,58 € con `false`.
  Fuente: LIE art. 39, que fija el tipo «por hectolitro de alcohol puro» y no dice cómo se cuenta la
  fracción de centésima de hectolitro. -/
  elAlcoholPuroSeTruncaAntesDelTipo : Bool := true
  /-- [LIE 65.3] [LIE 69] ¿Sobre qué base se autoliquida el impuesto al perderse la exención por
  transmitir el medio? `true` = sobre el valor de mercado del medio en el momento de la modificación
  (lectura adoptada: el [LIE 65.3] refiere la autoliquidación «al momento en que se produzca dicha
  modificación» y en ese momento el medio es usado, [LIE 69.b]); `false` = sobre la base de la
  matriculación originaria, que es la del [LIE 69.a].
  Caso: un turismo de 130 g/km matriculado exento con base de 20.000 € y transmitido a los dos años
  con un valor de mercado de 12.000 € se autoliquida por 570 € con `true` y por 950 € con `false`.
  Fuente: LIE arts. 65.3, 68.3 y 69. -/
  baseDeLaPerdidaEsElValorDeMercado : Bool := true
  deriving Repr, DecidableEq

/-! ## Situación de una línea y liquidación del período

Las dos piezas que comparten los cuatro flujos: qué le pasa a una línea —devenga, está exenta, se
devuelve, no está sujeta o sigue en régimen suspensivo— y cómo se cierra el período cuando hay
devoluciones del [LIE 10.1] que restan de lo devengado. -/

/-- Situación de una línea del flujo tal como la deciden el [LIE 6], el [LIE 7.1.a], el [LIE 9.1] y el
[LIE 10.1]. -/
inductive Situacion where
  /-- [LIE 7.1.a] La salida a consumo devenga el impuesto. -/
  | devengada
  /-- [LIE 9.1] La entrega se ampara en una exención común. -/
  | exenta
  /-- [LIE 10.1] La salida es una exportación que da derecho a la devolución de lo soportado. -/
  | devolucion
  /-- [LIE 6.1] La pérdida amparada por la no sujeción. -/
  | noSujeta
  /-- [LIE 7.1.a] La salida sigue en régimen suspensivo. -/
  | suspensiva
  deriving Repr, DecidableEq

/-- [LIE 7.1.a] ¿Devenga la línea en esta situación? -/
def Situacion.devenga : Situacion → Bool
  | .devengada => true
  | _ => false

/-- [LIE 9.1] ¿Es la línea una entrega exenta? -/
def Situacion.esExenta : Situacion → Bool
  | .exenta => true
  | _ => false

/-- [LIE 6] [LIE 7.1.a] [LIE 9.1] [LIE 10.1] Situación de una línea que no declara pérdida alguna:
manda la exención común, después el devengo de la salida y, si la salida no devenga, queda el régimen
suspensivo o la exportación que abre la devolución del [LIE 10.1]. -/
def situacionSinPerdida (exentaPorElArt9 : Bool) (salida : DestinoSalida) : Situacion :=
  if exentaPorElArt9 then .exenta
  else
    if devengaLaSalida salida then .devengada
    else
      match salida with
      | .exportacion => .devolucion
      | _ => .suspensiva

/-- [LIE 6] [LIE 7.1.a] [LIE 9.1] [LIE 10.1] Situación de una línea: manda la pérdida amparada por la
no sujeción del [LIE 6.1], después la exención común del [LIE 9.1] y después la salida del
[LIE 7.1.a]. La pérdida se recibe como `Option` para que una línea sin pérdida declarada no caiga en
la no sujeción por el valor por defecto de `DatosPerdida`. -/
def situacionDeLaLinea (perdida : Option DatosPerdida) (exentaPorElArt9 : Bool)
    (salida : DestinoSalida) : Situacion :=
  match perdida with
  | some d =>
    if noSujeta .fabricacion d then .noSujeta else situacionSinPerdida exentaPorElArt9 salida
  | none => situacionSinPerdida exentaPorElArt9 salida

example : situacionDeLaLinea none false .consumo = .devengada := by decide
example : situacionDeLaLinea none false .otraFabricaODeposito = .suspensiva := by decide
example : situacionDeLaLinea none false .exportacion = .devolucion := by decide
example : situacionDeLaLinea none true .consumo = .exenta := by decide

example :
    situacionDeLaLinea (some { porcentaje := 40, porcentajeReglamentario := 50 }) false .consumo =
      .noSujeta := by decide
example :
    situacionDeLaLinea (some { porcentaje := 60, porcentajeReglamentario := 50 }) false .consumo =
      .devengada := by decide

/-- [LIE 6.1] La pérdida que cabe en el porcentaje reglamentario deja la línea sin devengar. -/
theorem laPerdidaAmparadaNoDevenga (d : DatosPerdida) (h : noSujeta .fabricacion d = true) :
    (situacionDeLaLinea (some d) false .consumo).devenga = false := by
  simp [situacionDeLaLinea, h, Situacion.devenga]

/-- [LIE 7.1.a] La salida a otra fábrica o depósito fiscal no devenga, pero tampoco es una exportación:
queda en el régimen suspensivo. -/
theorem laSalidaSuspensivaNoDevenga (exenta : Bool) :
    (situacionSinPerdida exenta .otraFabricaODeposito).devenga = false := by
  unfold situacionSinPerdida
  cases exenta <;> decide

/-- Resultado de una liquidación ya cerrada. -/
inductive Resultado where
  /-- Queda cuota a ingresar. -/
  | aIngresar (importe : Centimos)
  /-- Las devoluciones superan lo devengado y el saldo se devuelve. -/
  | aDevolver (importe : Centimos)
  deriving Repr, DecidableEq

/-- [LIE 10.1] [LIE 10.2] Liquidación de un período: la cuota devengada, la cuota de las líneas
exentas —que se lleva como dato, porque el [LIE 9.1] impide que devenguen— y las devoluciones del
[LIE 10.1]. -/
structure Liquidacion where
  /-- Cuota devengada del período. -/
  devengada : Centimos := 0
  /-- Cuota de las líneas exentas: el beneficio del [LIE 9.1], que no se resta de lo devengado porque
  nunca se devengó. -/
  exenta : Centimos := 0
  /-- Devoluciones reconocidas en el período ([LIE 10.1], [LIE 10.2]). -/
  devuelta : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIE 10.1] [LIE 10.2] Cierre de la liquidación: lo devengado menos lo devuelto, sin bajar de
cero. -/
def Liquidacion.resultado (l : Liquidacion) : Resultado :=
  if l.devuelta ≤ l.devengada then .aIngresar (l.devengada - l.devuelta)
  else .aDevolver (l.devuelta - l.devengada)

/-- Importe que el resultado manda ingresar o devolver. -/
def Resultado.importe : Resultado → Centimos
  | .aIngresar i => i
  | .aDevolver i => i

/-- [LIE 10.1] Cuota a ingresar del período: lo devengado menos lo devuelto, sin bajar de cero. -/
def Liquidacion.aIngresar (l : Liquidacion) : Centimos :=
  l.devengada - minCentimos l.devuelta l.devengada

example :
    Liquidacion.resultado { devengada := euros 100, devuelta := euros 30 } = .aIngresar (euros 70) :=
  by decide
example :
    Liquidacion.resultado { devengada := euros 30, devuelta := euros 100 } = .aDevolver (euros 70) :=
  by decide
example : ({ devengada := euros 100, devuelta := euros 30 } : Liquidacion).aIngresar = euros 70 := by
  decide

/-- [LIE 9.1] Lo exento no mueve el resultado: la cuota de las líneas exentas se lleva como dato y no
se resta de lo devengado, porque el [LIE 9.1] impide que esas líneas devenguen. -/
theorem laExencionNoCambiaElResultado (d v e1 e2 : Centimos) :
    Liquidacion.resultado { devengada := d, exenta := e1, devuelta := v } =
      Liquidacion.resultado { devengada := d, exenta := e2, devuelta := v } :=
  rfl

/-- [LIE 10.1] Lo que se ingresa nunca supera lo devengado: la devolución resta, no suma. -/
theorem loAIngresarNoSuperaLaCuotaDevengada (l : Liquidacion) : l.aIngresar ≤ l.devengada :=
  Nat.sub_le _ _

/-- [LIE 10.1] Si la devolución cubre exactamente la cuota devengada no queda nada que ingresar. -/
theorem unaDevolucionQueCubreLaCuotaNoDejaNadaAIngresar (d : Centimos) :
    ({ devengada := d, devuelta := d } : Liquidacion).aIngresar = 0 := by
  unfold Liquidacion.aIngresar minCentimos
  rw [ite_eq_left (Nat.le_refl d), Nat.sub_self]

/-- [LIE 10.1] Cuando la devolución supera lo devengado, el período se cierra a devolver. -/
theorem conDevolucionMayorQueLaCuotaSeDevuelve (d v : Centimos) (h : d < v) :
    Liquidacion.resultado { devengada := d, devuelta := v } = .aDevolver (v - d) := by
  unfold Liquidacion.resultado
  rw [ite_eq_right (Nat.not_le.mpr h)]

/-! ## Flujo 1. Cerveza y alcohol: del producto a la cuota del período -/

/-- [LIE 24] [LIE 36] La clase de bebida del flujo: cerveza o bebida derivada. -/
inductive ClaseBebida where
  /-- [LIE 24] [LIE 26.1] Cerveza. -/
  | cerveza
  /-- [LIE 36] [LIE 39] Alcohol y bebidas derivadas. -/
  | bebidaDerivada
  deriving Repr, DecidableEq

/-- [LIE 7.1.a] [LIE 9.1] [LIE 20.8] [LIE 20.9] Una línea de bebida: producto, grado alcohólico y
grado Plato en centésimas, volumen en centésimas de hectolitro, territorio, salida, exención y
pérdida. -/
structure LineaDeBebida where
  /-- Clase de bebida. -/
  clase : ClaseBebida := .cerveza
  /-- Grado alcohólico volumétrico adquirido en centésimas ([LIE 20.8]). -/
  gradoAlcoholicoCent : Nat := 0
  /-- Grado Plato en centésimas ([LIE 20.9]). -/
  gradoPlatoCent : Nat := 0
  /-- Volumen en centésimas de hectolitro. -/
  centesimasDeHectolitro : Nat := 0
  /-- El producto se entrega en Canarias ([LIE 23.5], [LIE 23.6]). -/
  canarias : Bool := false
  /-- Destino de la salida de fábrica o depósito fiscal ([LIE 7.1.a]). -/
  salida : DestinoSalida := .consumo
  /-- La salida se ampara en una exención común del [LIE 9.1]. -/
  exentaPorElArt9 : Bool := false
  /-- La pérdida que el [LIE 6] declara no sujeta, si se declara. -/
  perdida : Option DatosPerdida := none
  deriving Repr, DecidableEq

/-- [LIE 26.1] Cuota de la cerveza para un volumen en centésimas de hectolitro: el tipo del epígrafe
por hectolitro y la fracción que corresponda. -/
def cuotaDeCerveza (gradoAlcoholicoCent gradoPlatoCent centesimasDeHectolitro : Nat)
    (cl : CriteriosDeLaLey := {}) : Centimos :=
  cuotaCervezaPorHectolitro gradoAlcoholicoCent gradoPlatoCent cl * centesimasDeHectolitro / 100

/-- [LIE 39] [LIE 20.8] Cuota de una bebida derivada con el volumen en centésimas de hectolitro y el
grado en centésimas, según el criterio `elAlcoholPuroSeTruncaAntesDelTipo`. -/
def cuotaDeBebidaDerivada (gradoAlcoholicoCent centesimasDeHectolitro : Nat) (canarias : Bool)
    (c : Criterios := {}) : Centimos :=
  if c.elAlcoholPuroSeTruncaAntesDelTipo then
    cuotaAlcohol (centesimasDeAlcoholPuro gradoAlcoholicoCent centesimasDeHectolitro) canarias
  else
    tipoAlcohol canarias * gradoAlcoholicoCent * centesimasDeHectolitro / 1000000

/-- [LIE 26.1] [LIE 39] Cuota de la línea antes de mirar su situación. -/
def cuotaDeLaLineaDeBebida (l : LineaDeBebida) (c : Criterios := {})
    (cl : CriteriosDeLaLey := {}) : Centimos :=
  match l.clase with
  | .cerveza =>
    cuotaDeCerveza l.gradoAlcoholicoCent l.gradoPlatoCent l.centesimasDeHectolitro cl
  | .bebidaDerivada =>
    cuotaDeBebidaDerivada l.gradoAlcoholicoCent l.centesimasDeHectolitro l.canarias c

/-- [LIE 10.1] [LIE 10.2] Una solicitud de devolución del período. -/
structure SolicitudDeDevolucion where
  /-- Supuesto del [LIE 10.1]. -/
  supuesto : SupuestoDevolucion := .exportadores
  /-- Cuota soportada que se pretende recuperar. -/
  cuotaSoportada : Centimos := 0
  /-- Cuota calculada con el tipo vigente tres meses antes ([LIE 10.2]). -/
  cuotaConTipoAnterior : Centimos := 0
  /-- La cuota soportada es determinable ([LIE 10.2]). -/
  determinable : Bool := true
  /-- El producto se empleó como combustible o carburante ([LIE 10.1.b], párrafo segundo). -/
  empleadoComoCombustible : Bool := false
  deriving Repr, DecidableEq

/-- [LIE 10.1] [LIE 10.2] Importe de la solicitud: cero si el producto se empleó como combustible o
carburante; si no, la cuota soportada —o la del tipo anterior si no es determinable—. -/
def importeDeLaSolicitud (s : SolicitudDeDevolucion) : Centimos :=
  if s.empleadoComoCombustible then 0
  else
    if tieneDerechoADevolucion s.supuesto then
      importeDeLaDevolucion s.cuotaSoportada s.cuotaConTipoAnterior s.determinable
    else 0

/-- [LIE 24] [LIE 36] Período de liquidación del flujo de bebidas. -/
structure PeriodoDeBebidas where
  /-- Líneas entregadas en el período. -/
  lineas : List LineaDeBebida := []
  /-- Devoluciones solicitadas en el período. -/
  devoluciones : List SolicitudDeDevolucion := []
  deriving Repr, DecidableEq

/-- [LIE 7.1.a] Cuota devengada del período: la de las líneas que devengan. -/
def cuotaDevengadaDeBebidas (p : PeriodoDeBebidas) (c : Criterios := {})
    (cl : CriteriosDeLaLey := {}) : Centimos :=
  ((p.lineas.filter (fun l =>
        (situacionDeLaLinea l.perdida l.exentaPorElArt9 l.salida).devenga)).map
      (fun l => cuotaDeLaLineaDeBebida l c cl)).sum

/-- [LIE 9.1] Cuota de las líneas exentas del período, que se lleva como dato del beneficio fiscal. -/
def cuotaExentaDeBebidas (p : PeriodoDeBebidas) (c : Criterios := {})
    (cl : CriteriosDeLaLey := {}) : Centimos :=
  ((p.lineas.filter (fun l =>
        (situacionDeLaLinea l.perdida l.exentaPorElArt9 l.salida).esExenta)).map
      (fun l => cuotaDeLaLineaDeBebida l c cl)).sum

/-- [LIE 7.1.a] [LIE 9.1] [LIE 10.1] Liquidación del período de bebidas. -/
def liquidacionDeBebidas (p : PeriodoDeBebidas) (c : Criterios := {})
    (cl : CriteriosDeLaLey := {}) : Liquidacion :=
  { devengada := cuotaDevengadaDeBebidas p c cl
    exenta := cuotaExentaDeBebidas p c cl
    devuelta := (p.devoluciones.map importeDeLaSolicitud).sum }

/-! ### Escenarios del flujo 1 -/

/-- [LIE 26.1] Cerveza de 5,5 % vol. y 12 grados Plato: epígrafe 3, 9,96 € por hectolitro. -/
def cervezaDeDoceGradosPlato : LineaDeBebida :=
  { clase := .cerveza, gradoAlcoholicoCent := 550, gradoPlatoCent := 1200,
    centesimasDeHectolitro := 50000 }

/-- [LIE 26.2] Cerveza de 3,0 % vol. y 11,1 grados Plato: la tolerancia de 0,2 grados la lleva al
epígrafe 2. -/
def cervezaDeOnceGradosPlato : LineaDeBebida :=
  { clase := .cerveza, gradoAlcoholicoCent := 300, gradoPlatoCent := 1110,
    centesimasDeHectolitro := 10000 }

/-- [LIE 39] [LIE 20.8] Trescientos hectolitros de una bebida derivada de 40 % vol. -/
def alcoholDeCuarentaGrados : LineaDeBebida :=
  { clase := .bebidaDerivada, gradoAlcoholicoCent := 4000, centesimasDeHectolitro := 30000 }

/-- [LIE 39] Una fracción de centésima de hectolitro de alcohol puro: 0,33 hectolitros al 40 % vol. -/
def fraccionDeAlcoholPuro : LineaDeBebida :=
  { clase := .bebidaDerivada, gradoAlcoholicoCent := 4000, centesimasDeHectolitro := 33 }

/-- [LIE 26.1] Quinientos hectolitros de cerveza del epígrafe 3 son 4.980 €. -/
example : cuotaDevengadaDeBebidas { lineas := [cervezaDeDoceGradosPlato] } = euros 4980 := by decide

/-- [LIE 26.1, epígrafe 1.a)] Una cerveza de 1,2 % vol. o menos no tributa por mucho grado Plato que
declare. -/
example :
    cuotaDevengadaDeBebidas
      { lineas := [{ cervezaDeDoceGradosPlato with gradoAlcoholicoCent := 120 }] } = 0 := by decide

/-- [LIE 26.1, epígrafe 5] Cerveza de 21 grados Plato con un 6 % vol.: el epígrafe 5, que se exige por
grado Plato, y quinientos hectolitros. -/
def cervezaDeVeintiunGradosPlato : LineaDeBebida :=
  { clase := .cerveza, gradoAlcoholicoCent := 600, gradoPlatoCent := 2100,
    centesimasDeHectolitro := 50000 }

/-- [LIE 26.1, epígrafe 5] [LIE 26.2] El tipo por hectolitro del epígrafe 5 es 18,92 € —0,91 € por grado
Plato— y el truncamiento del módulo de la Ley deja los 500 hectolitros en 9.460 €, frente a los 9.464 €
del producto exacto: es el desajuste que describe el docstring del módulo. -/
example : cuotaDevengadaDeBebidas { lineas := [cervezaDeVeintiunGradosPlato] } = euros 9460 := by
  decide
example : 91 * 2080 * 50000 / 10000 = 946400 := by decide

/-- [LIE 26.2] Cien hectolitros de 11,1 grados Plato: 748 € con la tolerancia y 996 € sin ella. -/
example : cuotaDevengadaDeBebidas { lineas := [cervezaDeOnceGradosPlato] } = euros 748 := by decide
example :
    cuotaDevengadaDeBebidas { lineas := [cervezaDeOnceGradosPlato] } {}
      { toleranciaGradoPlatoReduceElGrado := false } = euros 996 := by decide

/-- [LIE 39] Trescientos hectolitros de 40 % vol. son 120 hectolitros de alcohol puro: 115.072,80 € en
la península y 90.043,20 € en Canarias ([LIE 23.6]). -/
example :
    cuotaDevengadaDeBebidas { lineas := [alcoholDeCuarentaGrados] } = eurosC 115072 80 := by decide
example :
    cuotaDevengadaDeBebidas { lineas := [{ alcoholDeCuarentaGrados with canarias := true }] } =
      eurosC 90043 20 := by decide

/-- [LIE 39] La fracción de alcohol puro: 124,66 € con el criterio adoptado y 126,58 € con la lectura
que trunca una sola vez. -/
example :
    cuotaDevengadaDeBebidas { lineas := [fraccionDeAlcoholPuro] } = eurosC 124 66 := by decide
example :
    cuotaDevengadaDeBebidas { lineas := [fraccionDeAlcoholPuro] }
      { elAlcoholPuroSeTruncaAntesDelTipo := false } = eurosC 126 58 := by decide

/-- [LIE 9.1.e] La misma cerveza entregada como avituallamiento exento: no devenga y se lleva como
cuota exenta. -/
example :
    cuotaDevengadaDeBebidas
      { lineas := [{ cervezaDeDoceGradosPlato with exentaPorElArt9 := true }] } = 0 := by decide
example :
    cuotaExentaDeBebidas
      { lineas := [{ cervezaDeDoceGradosPlato with exentaPorElArt9 := true }] } = euros 4980 := by
  decide

/-- [LIE 6.1] La pérdida del 20 por 100 con un porcentaje reglamentario del 30 por 100 no devenga; la
del 35 por 100, que lo excede, sí. -/
example :
    cuotaDevengadaDeBebidas
      { lineas := [{ cervezaDeDoceGradosPlato with
                       perdida := some { porcentaje := 20, porcentajeReglamentario := 30 } }] } =
      0 := by decide
example :
    cuotaDevengadaDeBebidas
      { lineas := [{ cervezaDeDoceGradosPlato with
                       perdida := some { porcentaje := 35, porcentajeReglamentario := 30 } }] } =
      euros 4980 := by decide

/-- [LIE 7.1.a] La salida a otra fábrica no devenga: la cerveza sigue en régimen suspensivo. -/
example :
    cuotaDevengadaDeBebidas
      { lineas := [{ cervezaDeDoceGradosPlato with salida := .otraFabricaODeposito }] } = 0 := by
  decide

/-- [LIE 10.1.a] [LIE 10.2] El exportador recupera exactamente lo soportado: lo devengado y lo devuelto
se anulan. -/
def periodoDelExportador : PeriodoDeBebidas :=
  { lineas := [cervezaDeDoceGradosPlato]
    devoluciones := [{ supuesto := .exportadores, cuotaSoportada := euros 4980 }] }

example :
    liquidacionDeBebidas periodoDelExportador =
      { devengada := euros 4980, exenta := 0, devuelta := euros 4980 } := by decide
example : (liquidacionDeBebidas periodoDelExportador).resultado = .aIngresar 0 := by decide
example : (liquidacionDeBebidas periodoDelExportador).aIngresar = 0 := by decide

/-- [LIE 10.1.b] El producto empleado como combustible no se devuelve, y la cuota no determinable se
calcula con el tipo vigente tres meses antes ([LIE 10.2]). -/
example :
    importeDeLaSolicitud { cuotaSoportada := euros 1000, empleadoComoCombustible := true } = 0 := by
  decide
example :
    importeDeLaSolicitud
      { cuotaSoportada := euros 1000, cuotaConTipoAnterior := euros 900, determinable := false } =
      euros 900 := by decide

/-! ### Comprobaciones del flujo 1 -/

/-- [LIE 26.1] Un hectolitro de cerveza se liquida por el tipo del epígrafe: el paso a centésimas de
hectolitro no altera el tipo por hectolitro. -/
theorem laCuotaDeLaCervezaEsElTipoPorHectolitro (gradoAlcoholicoCent gradoPlatoCent : Nat)
    (cl : CriteriosDeLaLey) :
    cuotaDeCerveza gradoAlcoholicoCent gradoPlatoCent 100 cl =
      cuotaCervezaPorHectolitro gradoAlcoholicoCent gradoPlatoCent cl := by
  unfold cuotaDeCerveza
  exact Nat.mul_div_left _ (by decide : 0 < 100)

/-- [LIE 26.1] La cuota de la cerveza crece con el volumen: una centésima de hectolitro más no reduce
lo que se liquida. -/
theorem laCuotaDeLaCervezaCreceConElVolumen (gradoAlcoholicoCent gradoPlatoCent centesimas : Nat)
    (cl : CriteriosDeLaLey) :
    cuotaDeCerveza gradoAlcoholicoCent gradoPlatoCent centesimas cl ≤
      cuotaDeCerveza gradoAlcoholicoCent gradoPlatoCent (centesimas + 1) cl := by
  unfold cuotaDeCerveza
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.le_succ centesimas))

/-- [LIE 39] Un hectolitro de alcohol puro se liquida por el tipo del artículo con las dos lecturas del
criterio: el truncamiento no cambia nada cuando el volumen es un hectolitro exacto de alcohol puro. -/
theorem unHectolitroDeAlcoholPuroPagaElTipo (canarias : Bool) :
    cuotaDeBebidaDerivada 10000 100 canarias {} = tipoAlcohol canarias ∧
      cuotaDeBebidaDerivada 10000 100 canarias { elAlcoholPuroSeTruncaAntesDelTipo := false } =
        tipoAlcohol canarias := by
  cases canarias <;> decide

/-- [LIE 23.6] [LIE 39] El alcohol canario no liquida más que el de la península, con cualquiera de las
dos lecturas del criterio. -/
theorem elAlcoholCanarioNoLiquidaMas (gradoAlcoholicoCent centesimasDeHectolitro : Nat)
    (c : Criterios) :
    cuotaDeBebidaDerivada gradoAlcoholicoCent centesimasDeHectolitro true c ≤
      cuotaDeBebidaDerivada gradoAlcoholicoCent centesimasDeHectolitro false c := by
  have htip : tipoAlcohol true ≤ tipoAlcohol false := by
    unfold tipoAlcohol tipoAlcoholCanarias
    decide
  unfold cuotaDeBebidaDerivada
  by_cases h : c.elAlcoholPuroSeTruncaAntesDelTipo = true
  · rw [ite_eq_left h, ite_eq_left h]
    unfold cuotaAlcohol
    exact Nat.div_le_div_right (Nat.mul_le_mul_right _ htip)
  · rw [ite_eq_right h, ite_eq_right h]
    exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ htip))

/-- [LIE 26.2] La tolerancia del grado Plato cambia lo que se liquida: 748 € frente a 996 € por cien
hectolitros de la misma cerveza. -/
theorem laToleranciaBajaLaCuota :
    cuotaDevengadaDeBebidas { lineas := [cervezaDeOnceGradosPlato] } <
      cuotaDevengadaDeBebidas { lineas := [cervezaDeOnceGradosPlato] } {}
        { toleranciaGradoPlatoReduceElGrado := false } := by
  decide

/-- [LIE 7.1.a] [LIE 9.1] Una línea que no devenga no aporta cuota devengada al período. -/
theorem laLineaQueNoDevengaNoAportaCuota (l : LineaDeBebida) (c : Criterios)
    (cl : CriteriosDeLaLey)
    (h : (situacionDeLaLinea l.perdida l.exentaPorElArt9 l.salida).devenga = false) :
    cuotaDevengadaDeBebidas { lineas := [l] } c cl = 0 := by
  unfold cuotaDevengadaDeBebidas
  simp [h]

/-- [LIE 10.1] [LIE 10.2] La devolución del exportador no supera la cuota soportada cuando esta es
determinable. -/
theorem laDevolucionNoSuperaLoSoportado (s : SolicitudDeDevolucion)
    (h : s.empleadoComoCombustible = false) (hd : s.determinable = true) :
    importeDeLaSolicitud s ≤ s.cuotaSoportada := by
  unfold importeDeLaSolicitud
  rw [ite_eq_right (by rw [h]; exact Bool.false_ne_true)]
  by_cases ht : tieneDerechoADevolucion s.supuesto = true
  · rw [ite_eq_left ht]
    unfold importeDeLaDevolucion
    rw [hd, ite_eq_left rfl]
    exact Nat.le_refl _
  · rw [ite_eq_right ht]
    exact Nat.zero_le _

/-! ## Flujo 2. Hidrocarburos y biocarburantes: del epígrafe a la cuota del período -/

/-- [LIE 50.1] [LIE 7.1.a] [LIE 9.1] Una línea de hidrocarburos: epígrafe, cantidad en la unidad del
epígrafe, salida, exención y pérdida. -/
structure LineaDeHidrocarburo where
  /-- Epígrafe de la tarifa 1.ª. -/
  epigrafe : EpigrafeHidrocarburo := .unoTres
  /-- Cantidad en la unidad del epígrafe: miles de litros, toneladas o gigajulios. -/
  cantidad : Nat := 0
  /-- Destino de la salida ([LIE 7.1.a]). -/
  salida : DestinoSalida := .consumo
  /-- La salida se ampara en una exención común del [LIE 9.1]. -/
  exentaPorElArt9 : Bool := false
  /-- La pérdida que el [LIE 6] declara no sujeta, si se declara. -/
  perdida : Option DatosPerdida := none
  deriving Repr, DecidableEq

/-- [LIE 51.5] [LIE 51.6] Carburante importado en el depósito portátil de un vehículo, en litros. -/
structure DepositoPortatil where
  /-- Epígrafe del carburante. -/
  epigrafe : EpigrafeHidrocarburo := .unoTres
  /-- Litros que lleva el depósito. -/
  litros : Nat := 0
  /-- Vehículo comercial o contenedor especial ([LIE 51.6]). -/
  vehiculoComercial : Bool := false
  deriving Repr, DecidableEq

/-- [LIE 51.5] [LIE 51.6] Cuota del carburante del depósito portátil: cero si la importación está
exenta y, si no, el tipo del epígrafe por los litros, con la unidad del tipo en 1.000 litros. -/
def cuotaDelDepositoPortatil (e : EpigrafeHidrocarburo) (litros : Nat)
    (vehiculoComercial : Bool) : Centimos :=
  if exentaLaImportacionDeCarburante litros vehiculoComercial then 0
  else tipoGravamen e * litros / 1000

/-- [LIE 50.1, tarifa 2.ª] Cuota de un epígrafe de la tarifa 2.ª: el tipo del epígrafe de la tarifa 1.ª
al que remite. -/
def cuotaDeLaTarifaDos (e : EpigrafeTarifaDos) (cantidad : Nat) : Centimos :=
  tipoGravamenTarifaDos e * cantidad

/-- [LIE 52 bis.2] [LIE 52 bis.6] Una solicitud de devolución parcial por el gasóleo de uso
profesional. -/
structure DevolucionDeGasoleoProfesional where
  /-- Vehículo cuyos consumos se devuelven. -/
  vehiculo : VehiculoDeGasoleoProfesional := .mercancias
  /-- Miles de litros consumidos en el año. -/
  milesDeLitros : Nat := 0
  /-- Se aplica el tipo cero de la nota de vigencia del [LIE 52 bis.6]. -/
  tipoCeroTemporal : Bool := true
  deriving Repr, DecidableEq

/-- [LIE 50.1] [LIE 52 bis] [LIE 52 ter] Período de liquidación del flujo de hidrocarburos. -/
structure PeriodoDeHidrocarburos where
  /-- Líneas entregadas en el período. -/
  lineas : List LineaDeHidrocarburo := []
  /-- Importaciones de carburante en depósito portátil. -/
  depositosPortatiles : List DepositoPortatil := []
  /-- Devoluciones parciales por el gasóleo de uso profesional. -/
  gasoleoProfesional : List DevolucionDeGasoleoProfesional := []
  /-- Miles de litros de gasóleo empleados en la agricultura y la ganadería ([LIE 52 ter]). -/
  milesDeLitrosAgricolas : Nat := 0
  deriving Repr, DecidableEq

/-- [LIE 50.1] [LIE 51.5] Cuota devengada del período de hidrocarburos: la de las líneas que devengan
más la del carburante de los depósitos portátiles que no están exentos. -/
def cuotaDevengadaDeHidrocarburos (p : PeriodoDeHidrocarburos) : Centimos :=
  ((p.lineas.filter (fun l =>
        (situacionDeLaLinea l.perdida l.exentaPorElArt9 l.salida).devenga)).map
      (fun l => cuotaHidrocarburos l.epigrafe l.cantidad)).sum +
    (p.depositosPortatiles.map
      (fun d => cuotaDelDepositoPortatil d.epigrafe d.litros d.vehiculoComercial)).sum

/-- [LIE 9.1] Cuota de las líneas exentas del período de hidrocarburos. -/
def cuotaExentaDeHidrocarburos (p : PeriodoDeHidrocarburos) : Centimos :=
  ((p.lineas.filter (fun l =>
        (situacionDeLaLinea l.perdida l.exentaPorElArt9 l.salida).esExenta)).map
      (fun l => cuotaHidrocarburos l.epigrafe l.cantidad)).sum

/-- [LIE 52 bis.6] [LIE 52 ter] Devoluciones del período de hidrocarburos: la parcial del gasóleo de uso
profesional y la del gasóleo agrícola. -/
def devolucionesDeHidrocarburos (p : PeriodoDeHidrocarburos) : Centimos :=
  (p.gasoleoProfesional.map
      (fun d => devolucionDelGasoleoProfesional d.vehiculo d.milesDeLitros d.tipoCeroTemporal)).sum +
    devolucionDelGasoleoAgricola p.milesDeLitrosAgricolas

/-- [LIE 50.1] [LIE 52 bis] [LIE 52 ter] Liquidación del período de hidrocarburos. -/
def liquidacionDeHidrocarburos (p : PeriodoDeHidrocarburos) : Liquidacion :=
  { devengada := cuotaDevengadaDeHidrocarburos p
    exenta := cuotaExentaDeHidrocarburos p
    devuelta := devolucionesDeHidrocarburos p }

/-! ### Escenarios del flujo 2 -/

/-- [LIE 50.1] Veinte mil litros de gasóleo de uso general: veinte unidades del epígrafe 1.3. -/
def gasoleoDeUnCamion : PeriodoDeHidrocarburos :=
  { lineas := [{ epigrafe := .unoTres, cantidad := 20 }] }

/-- [LIE 52 bis.2.a] [LIE 52 bis.6] El mismo camión con la devolución parcial del gasóleo de uso
profesional, al tipo estructural del apartado 6.a). -/
def gasoleoDeUnCamionConDevolucion : PeriodoDeHidrocarburos :=
  { gasoleoDeUnCamion with
    gasoleoProfesional :=
      [{ vehiculo := .mercancias, milesDeLitros := 20, tipoCeroTemporal := false }] }

/-- [LIE 50 bis.1] Diez mil litros de biodiésel para uso como carburante: diez unidades del epígrafe
1.14. -/
def biodieselDeDiezMilLitros : PeriodoDeHidrocarburos :=
  { lineas := [{ epigrafe := .unoCatorce, cantidad := 10 }] }

/-- [LIE 51.5] Quince litros de gasóleo en el depósito portátil de un turismo. -/
def depositoDeUnTurismo : PeriodoDeHidrocarburos :=
  { depositosPortatiles := [{ epigrafe := .unoTres, litros := 15 }] }

/-- [LIE 50.1] Veinte mil litros de gasóleo al tipo del epígrafe 1.3 dan 7.580 €. -/
example : cuotaDevengadaDeHidrocarburos gasoleoDeUnCamion = euros 7580 := by decide

/-- [LIE 52 bis.6.a)] La devolución parcial a 25 € por 1.000 litros son 500 € y dejan la cuota en
7.080 €. -/
example : devolucionesDeHidrocarburos gasoleoDeUnCamionConDevolucion = euros 500 := by decide
example : (liquidacionDeHidrocarburos gasoleoDeUnCamionConDevolucion).aIngresar = euros 7080 := by
  decide

/-- [LIE 52 bis.6] Con el tipo cero de la nota de vigencia de 2026 la devolución se anula. -/
example :
    devolucionesDeHidrocarburos
      { gasoleoDeUnCamionConDevolucion with
        gasoleoProfesional := [{ vehiculo := .mercancias, milesDeLitros := 20 }] } = 0 := by decide

/-- [LIE 52 bis.6.c)] Sesenta mil litros de un camión se cortan en el tope anual de 50.000: la
devolución no crece por encima de 1.250 €. -/
example :
    devolucionesDeHidrocarburos
      { gasoleoDeUnCamion with
        gasoleoProfesional :=
          [{ vehiculo := .mercancias, milesDeLitros := 60, tipoCeroTemporal := false }] } =
      euros 1250 := by decide

/-- [LIE 52 bis.6.c)] El taxi tiene un tope de 5.000 litros: cinco mil litros devuelven 125 €. -/
example :
    devolucionesDeHidrocarburos
      { gasoleoDeUnCamion with
        gasoleoProfesional :=
          [{ vehiculo := .taxi, milesDeLitros := 5, tipoCeroTemporal := false }] } = euros 125 := by
  decide

/-- [LIE 52 ter] Cien mil litros de gasóleo agrícola devuelven 6.371 €. -/
example : devolucionesDeHidrocarburos { milesDeLitrosAgricolas := 100 } = euros 6371 := by decide

/-- [LIE 50.1] [LIE 50 bis.1] El biodiésel para uso como carburante paga los mismos 3.790 € que el
gasóleo de uso general por los mismos diez mil litros. -/
example : cuotaDevengadaDeHidrocarburos biodieselDeDiezMilLitros = euros 3790 := by decide
example :
    cuotaDevengadaDeHidrocarburos biodieselDeDiezMilLitros =
      cuotaDevengadaDeHidrocarburos { lineas := [{ epigrafe := .unoTres, cantidad := 10 }] } := by
  decide

/-- [LIE 50.1] [LIE 50 bis.1] El bioetanol mezclado con las demás gasolinas sin plomo se liquida como
esa gasolina, y el biodiésel para combustible como el gasóleo bonificado. -/
example : cuotaHidrocarburos .unoTreceB 100 = cuotaHidrocarburos .unoDosDos 100 := by decide
example : cuotaHidrocarburos .unoQuince 100 = cuotaHidrocarburos .unoCuatro 100 := by decide

/-- [LIE 51.5] Quince litros de gasóleo en el depósito de un turismo no están exentos: 5,68 €. -/
example : cuotaDevengadaDeHidrocarburos depositoDeUnTurismo = eurosC 5 68 := by decide

/-- [LIE 51.6] Los mismos quince litros en un vehículo comercial están exentos. -/
example :
    cuotaDevengadaDeHidrocarburos
      { depositosPortatiles := [{ epigrafe := .unoTres, litros := 15, vehiculoComercial := true }] } =
      0 := by decide

/-- [LIE 51.6] Doscientos cincuenta litros en un vehículo comercial ya no caben en el límite de 200. -/
example :
    cuotaDevengadaDeHidrocarburos
      { depositosPortatiles :=
          [{ epigrafe := .unoTres, litros := 250, vehiculoComercial := true }] } = eurosC 94 75 := by
  decide

/-- [LIE 9.1.e] El gasóleo de un avituallamiento exento no devenga. -/
example :
    cuotaDevengadaDeHidrocarburos
      { lineas := [{ epigrafe := .unoTres, cantidad := 20, exentaPorElArt9 := true }] } = 0 := by
  decide

/-- [LIE 6.1] La pérdida del 20 por 100 con un porcentaje reglamentario del 30 por 100 no devenga. -/
example :
    cuotaDevengadaDeHidrocarburos
      { lineas := [{ epigrafe := .unoTres, cantidad := 20,
                     perdida := some { porcentaje := 20, porcentajeReglamentario := 30 } }] } =
      0 := by decide

/-- [LIE 50.1, tarifa 2.ª] Cien gigajulios de hidrocarburos gaseosos del epígrafe 2.12, que remiten al
1.9: 115 €. -/
example : cuotaDeLaTarifaDos .dosDoce 100 = euros 115 := by decide

/-! ### Comprobaciones del flujo 2 -/

/-- [LIE 50.1] [LIE 50 bis.1] El biodiésel para uso como carburante no tiene tipo propio: la misma
cantidad se liquida como el gasóleo de uso general. -/
theorem elBiodieselSeLiquidaComoElGasoleo (cantidad : Nat) :
    cuotaHidrocarburos .unoCatorce cantidad = cuotaHidrocarburos .unoTres cantidad := by
  unfold cuotaHidrocarburos
  rw [el_biodiesel_paga_como_el_gasoleo.1]

/-- [LIE 50.1] [LIE 50 bis.1] El bioetanol de las demás gasolinas sin plomo se liquida como la gasolina
del epígrafe 1.2.2. -/
theorem elBioetanolSeLiquidaComoLaGasolina (cantidad : Nat) :
    cuotaHidrocarburos .unoTreceB cantidad = cuotaHidrocarburos .unoDosDos cantidad := by
  unfold cuotaHidrocarburos
  rw [el_bioetanol_paga_como_la_gasolina.2]

/-- [LIE 50.1, tarifa 2.ª] La tarifa 2.ª no tiene tipo propio: se liquida con el del epígrafe de la
tarifa 1.ª al que remite. -/
theorem laTarifaDosSeLiquidaConElTipoDeLaTarifaUno (e : EpigrafeTarifaDos) (cantidad : Nat) :
    cuotaDeLaTarifaDos e cantidad = cuotaHidrocarburos (remisionTarifaDos e) cantidad :=
  rfl

/-- [LIE 51.5] [LIE 51.6] El depósito portátil exento no devenga: la cuota es cero aunque el epígrafe
tenga tipo. -/
theorem elDepositoExentoNoDevenga (e : EpigrafeHidrocarburo) (litros : Nat)
    (vehiculoComercial : Bool) (h : exentaLaImportacionDeCarburante litros vehiculoComercial = true) :
    cuotaDelDepositoPortatil e litros vehiculoComercial = 0 := by
  unfold cuotaDelDepositoPortatil
  rw [ite_eq_left h]

/-- [LIE 51.5] [LIE 51.6] El límite exento del depósito portátil separa dos cuotas: once litros en un
turismo devengan y diez no. -/
theorem elLimiteDelDepositoDelTurismoSonDiezLitros :
    cuotaDelDepositoPortatil .unoTres 10 false = 0 ∧
      0 < cuotaDelDepositoPortatil .unoTres 11 false := by
  decide

/-- [LIE 52 bis.6] La devolución parcial del gasóleo de uso profesional nunca supera la cuota devengada
por ese gasóleo: devuelve una parte del impuesto, no más. -/
theorem laDevolucionParcialNoSuperaLaCuotaDelGasoleo (milesDeLitros : Nat) :
    devolucionDelGasoleoProfesional .mercancias milesDeLitros (tipoCeroTemporal := false) ≤
      cuotaHidrocarburos .unoTres milesDeLitros := by
  have hlimite : limiteAnualDeDevolucion .mercancias / 1000 = 50 := rfl
  have hvigente : tipoDeDevolucionVigente false = 2500 := by decide
  have htipo : tipoGravamen .unoTres = 37900 := by decide
  unfold devolucionDelGasoleoProfesional cuotaHidrocarburos
  rw [hvigente, hlimite, htipo]
  exact Nat.le_trans (Nat.mul_le_mul_left 2500 (minCentimos_le_izq milesDeLitros 50))
    (Nat.mul_le_mul_right milesDeLitros (by decide : 2500 ≤ 37900))

/-! ## Flujo 3. Electricidad: de la base imponible a la cuota con el mínimo por MWh -/

/-- [LIE 93] [LIE 94] [LIE 97] [LIE 99.2] Un bloque de suministro eléctrico: los datos del consumo y la
exención que se invoca, con la potencia de la instalación. -/
structure LineaElectrica where
  /-- Datos del suministro: base imponible, energía y usos. -/
  consumo : ConsumoDeElectricidad := {}
  /-- Potencia total de los generadores propios, en kilovatios, cuando el consumo es de energía que
  ellos mismos producen ([LIE 93]); `none` si la energía se toma de la red. -/
  generacionPropiaKW : Option Nat := none
  /-- Potencia instalada de la instalación cuando se invoca el límite del [LIE 94.5]. -/
  potenciaInstaladaMW : Nat := 0
  /-- La exención del [LIE 94] que se invoca, si alguna. -/
  exencion : Option ExencionElectricidad := none
  deriving Repr, DecidableEq

/-- Situación de un bloque eléctrico: no sujeto ([LIE 93]), exento ([LIE 94]) o devengado. -/
inductive SituacionElectrica where
  /-- [LIE 93] El consumo no está sujeto. -/
  | noSujeta
  /-- [LIE 94] El consumo está exento. -/
  | exenta
  /-- El consumo devenga. -/
  | devengada
  deriving Repr, DecidableEq

/-- ¿Devenga el bloque en esta situación? -/
def SituacionElectrica.devenga : SituacionElectrica → Bool
  | .devengada => true
  | _ => false

/-- [LIE 93] [LIE 94] Situación del bloque: manda la no sujeción del autoconsumo de generadores de
hasta 100 kW ([LIE 93]) —que solo se plantea si hay generación propia— y después la exención del
[LIE 94], con el límite de 50 MW del [LIE 94.5]. -/
def situacionDeLaLineaElectrica (l : LineaElectrica) : SituacionElectrica :=
  match l.generacionPropiaKW with
  | some kw => if noSujetaLaElectricidad kw then .noSujeta else situacionSinAutogeneracion l
  | none => situacionSinAutogeneracion l
where
  situacionSinAutogeneracion (l : LineaElectrica) : SituacionElectrica :=
    match l.exencion with
    | some e => if exentaLaElectricidad e l.potenciaInstaladaMW then .exenta else .devengada
    | none => .devengada

/-- [LIE 97] [LIE 98] [LIE 99] [LIE 100] Cuota del bloque: cero si no está sujeto o está exento; si
devenga, la cuota íntegra del [LIE 100] con el mínimo del [LIE 99.2]. -/
def cuotaDelBloqueElectrico (l : LineaElectrica) (cl : CriteriosDeLaLey := {}) : Centimos :=
  match situacionDeLaLineaElectrica l with
  | .noSujeta | .exenta => 0
  | .devengada => cuotaElectrica l.consumo cl

/-- [LIE 101.1] Total repercutible del bloque: la base imponible más la cuota, que el contribuyente debe
repercutir íntegramente. -/
def totalRepercutible (l : LineaElectrica) (cl : CriteriosDeLaLey := {}) : Centimos :=
  l.consumo.baseImponible + cuotaDelBloqueElectrico l cl

/-- [LIE 97] Período de liquidación del flujo eléctrico. -/
structure PeriodoElectrico where
  /-- Bloques de suministro del período. -/
  lineas : List LineaElectrica := []
  deriving Repr, DecidableEq

/-- [LIE 93] [LIE 94] Cuota devengada del período eléctrico: la suma de los bloques que devengan. -/
def cuotaDevengadaElectrica (p : PeriodoElectrico) (cl : CriteriosDeLaLey := {}) : Centimos :=
  (p.lineas.map (fun l => cuotaDelBloqueElectrico l cl)).sum

/-- [LIE 94] Cuota de los bloques exentos del período, que se lleva como dato del beneficio fiscal: lo
que habrían pagado sin la exención. -/
def cuotaExentaElectrica (p : PeriodoElectrico) (cl : CriteriosDeLaLey := {}) : Centimos :=
  ((p.lineas.filter (fun l => situacionDeLaLineaElectrica l = .exenta)).map
      (fun l => cuotaElectrica l.consumo cl)).sum

/-- [LIE 100] Liquidación del período eléctrico: sin devoluciones, porque el [LIE 10.1] no alcanza a
este impuesto. -/
def liquidacionElectrica (p : PeriodoElectrico) (cl : CriteriosDeLaLey := {}) : Liquidacion :=
  { devengada := cuotaDevengadaElectrica p cl
    exenta := cuotaExentaElectrica p cl
    devuelta := 0 }

/-! ### Escenarios del flujo 3 -/

/-- [LIE 99.2.a)] Cien megavatios-hora en alta tensión con una base imponible de 10.000 €. -/
def suministroIndustrialGrande : LineaElectrica :=
  { consumo := { baseImponible := euros 10000, megavatiosHora := 100,
                 usoIndustrial := some .altaTension } }

/-- [LIE 99.2.b)] Diez megavatios-hora de un suministro doméstico con una base imponible de 10 €. -/
def suministroDomestico : LineaElectrica :=
  { consumo := { baseImponible := euros 10, megavatiosHora := 10 } }

/-- [LIE 98.3] [LIE 99.2.a)] Dos megavatios-hora suministrados al transporte por ferrocarril. -/
def suministroAlFerrocarril : LineaElectrica :=
  { consumo := { baseImponible := euros 300, megavatiosHora := 2, uso100 := some .ferrocarril } }

/-- [LIE 98.2] [LIE 99.2.a)] Dos megavatios-hora suministrados a un buque atracado en puerto. -/
def suministroAlBuqueAtracado : LineaElectrica :=
  { consumo := { baseImponible := euros 300, megavatiosHora := 2,
                 uso100 := some .embarcacionesAtracadas } }

/-- [LIE 98.1.e)] [LIE 99.3.b)] Un megavatio-hora de riego agrícola en baja tensión, con 100 € de
base. -/
def suministroDeRiego : LineaElectrica :=
  { consumo := { baseImponible := euros 100, megavatiosHora := 1, uso85 := some .riegosAgricolas,
                 usoIndustrial := some .bajaTensionRiegoAgricola } }

/-- [LIE 98.1.c)] [LIE 99.4] Un megavatio-hora de un proceso metalúrgico, con 10 € de base. -/
def suministroDeProcesosMetalurgicos : LineaElectrica :=
  { consumo := { baseImponible := euros 10, megavatiosHora := 1,
                 uso85 := some .procesosMetalurgicos } }

/-- [LIE 99.1] [LIE 100] Cien megavatios-hora en alta tensión con 10.000 € de base: el 5,11269632 por
100 son 511,26 €, por encima del mínimo de 50 €. -/
example : cuotaDelBloqueElectrico suministroIndustrialGrande = eurosC 511 26 := by decide

/-- [LIE 99.2.b)] Diez megavatios-hora domésticos con 10 € de base: la cuota íntegra es de 51 céntimos
y el mínimo de 1 €/MWh la eleva a 10 €. -/
example : cuotaDelBloqueElectrico suministroDomestico = euros 10 := by decide
example : cuotaIntegraElectrica (baseLiquidableElectricidad suministroDomestico.consumo) = 51 := by
  decide

/-- [LIE 98.3] [LIE 99.2.a)] El ferrocarril tiene base liquidable cero, pero soporta el mínimo de
0,50 €/MWh: 1 € por dos megavatios-hora. -/
example : cuotaDelBloqueElectrico suministroAlFerrocarril = euros 1 := by decide

/-- [LIE 98.2] [LIE 99.2.a)] El buque atracado en puerto paga el mismo mínimo reducido. -/
example : cuotaDelBloqueElectrico suministroAlBuqueAtracado = euros 1 := by decide

/-- [LIE 98.1.e)] El riego agrícola reduce la base un 85 por 100 y liquida 76 céntimos, por encima del
mínimo reducido de 50. -/
example : cuotaDelBloqueElectrico suministroDeRiego = 76 := by decide

/-- [LIE 99.4] El proceso metalúrgico no soporta mínimo alguno: 7 céntimos. -/
example : cuotaDelBloqueElectrico suministroDeProcesosMetalurgicos = 7 := by decide

/-- [LIE 93] El consumo de energía producida por generadores de 100 kW no está sujeto; el de 101 kW
sí. -/
example :
    cuotaDelBloqueElectrico
      { consumo := { baseImponible := euros 1000, megavatiosHora := 10 },
        generacionPropiaKW := some 100 } = 0 := by decide
example :
    cuotaDelBloqueElectrico
      { consumo := { baseImponible := euros 1000, megavatiosHora := 10 },
        generacionPropiaKW := some 101 } = eurosC 51 12 := by decide

/-- [LIE 94.5] La instalación renovable de 50 MW está exenta y la de 51 MW no. -/
example :
    cuotaDelBloqueElectrico
      { consumo := { baseImponible := euros 1000, megavatiosHora := 10 },
        potenciaInstaladaMW := 50, exencion := some .renovablesCogeneracionResiduos } = 0 := by decide
example :
    cuotaDelBloqueElectrico
      { consumo := { baseImponible := euros 1000, megavatiosHora := 10 },
        potenciaInstaladaMW := 51, exencion := some .renovablesCogeneracionResiduos } =
      eurosC 51 12 := by decide

/-- [LIE 101.1] La repercusión es íntegra: la factura suma la base y la cuota, 10.511,26 €. -/
example : totalRepercutible suministroIndustrialGrande = eurosC 10511 26 := by decide

/-- [LIE 100] Un período con los cuatro bloques devengados suma sus cuotas: 511,26 € más 10 € más 1 €
más 1 €. -/
example :
    cuotaDevengadaElectrica
      { lineas := [suministroIndustrialGrande, suministroDomestico, suministroAlFerrocarril,
                   suministroAlBuqueAtracado] } = eurosC 523 26 := by decide

/-- [LIE 94.5] El mismo suministro, servido por una instalación renovable de 50 MW. -/
def suministroRenovableExento : LineaElectrica :=
  { suministroIndustrialGrande with
    potenciaInstaladaMW := 50, exencion := some .renovablesCogeneracionResiduos }

/-- [LIE 94] El bloque exento no aporta cuota devengada y sí beneficio fiscal: 511,26 €. -/
example : cuotaExentaElectrica { lineas := [suministroRenovableExento] } = eurosC 511 26 := by
  decide
example : cuotaDevengadaElectrica { lineas := [suministroRenovableExento] } = 0 := by decide

/-! ### Comprobaciones del flujo 3 -/

/-- [LIE 99.2] La cuota del bloque devengado nunca es menor que la cuota íntegra del [LIE 100], ni
menor que el mínimo del [LIE 99.2], salvo que el uso esté exceptuado del mínimo por el [LIE 99.4]. -/
theorem elMinimoNoRebajaLaCuotaIntegra (l : LineaElectrica) (_cl : CriteriosDeLaLey) :
    cuotaIntegraElectrica (baseLiquidableElectricidad l.consumo) ≤
      maxCentimos (cuotaIntegraElectrica (baseLiquidableElectricidad l.consumo))
        (cuotaMinimaElectrica l.consumo) :=
  Nat.le_max_left _ _

/-- [LIE 93] [LIE 94] El bloque que no está sujeto o está exento no aporta cuota devengada, por mucha
base imponible que declare. -/
theorem elBloqueNoDevengadoNoAportaCuota (l : LineaElectrica) (cl : CriteriosDeLaLey)
    (h : situacionDeLaLineaElectrica l ≠ .devengada) : cuotaDelBloqueElectrico l cl = 0 := by
  unfold cuotaDelBloqueElectrico
  cases hs : situacionDeLaLineaElectrica l <;> simp_all

/-- [LIE 99.2.b)] Un bloque doméstico de diez megavatios-hora paga exactamente el mínimo de 1 €/MWh,
porque su cuota íntegra no lo alcanza. -/
theorem elMinimoDomesticoEsUnEuroPorMWh :
    cuotaDelBloqueElectrico suministroDomestico =
      100 * suministroDomestico.consumo.megavatiosHora := by
  decide

/-- [LIE 99.2.a)] El mínimo del ferrocarril es la mitad que el doméstico para el mismo número de
megavatios-hora. -/
theorem elFerrocarrilPagaElMinimoReducido :
    cuotaDelBloqueElectrico suministroAlFerrocarril = 50 * suministroAlFerrocarril.consumo.megavatiosHora :=
  by decide

/-- [LIE 101.1] La repercusión no puede ser menor que la base: la cuota se añade, no se resta. -/
theorem elTotalRepercutibleNoBajaDeLaBase (l : LineaElectrica) (cl : CriteriosDeLaLey) :
    l.consumo.baseImponible ≤ totalRepercutible l cl :=
  Nat.le_add_right _ _

/-! ## Flujo 4. Matriculación: la exención del [LIE 66.1.d] y su pérdida por transmisión -/

/-- [LIE 65.1] [LIE 66.1] [LIE 69] Una operación de primera matriculación definitiva. -/
structure OperacionDeMatriculacion where
  /-- El medio de transporte y sus datos. -/
  medio : MedioTransporte := {}
  /-- Nuevo o usado ([LIE 69]). -/
  estado : EstadoDelMedio := .nuevo
  /-- Base del Impuesto sobre el Valor Añadido ([LIE 69.a]). -/
  baseDelIva : Centimos := 0
  /-- Valor de mercado en la fecha del devengo ([LIE 69.b]). -/
  valorDeMercado : Centimos := 0
  /-- Territorio de los tipos ([LIE 70.2]). -/
  territorio : TerritorioIedmt := .peninsulaYBaleares
  /-- Datos de la reducción del [LIE 66.4] por familia numerosa. -/
  familia : DatosDeFamiliaNumerosa := {}
  /-- La exención que se invoca ([LIE 66.1]), si alguna. -/
  exencion : Option ExencionIedmt := none
  /-- Datos de la exención invocada ([LIE 66.1], [LIE 66.2]). -/
  datosDeLaExencion : DatosDeExencion := {}
  deriving Repr, DecidableEq

/-- [LIE 65.1] ¿Está sujeta la primera matriculación del medio? -/
def estaSujetaLaMatriculacion (o : OperacionDeMatriculacion) : Bool := sujetoAIedmt o.medio

/-- [LIE 66.1] [LIE 66.2] ¿Está exenta la matriculación por la exención invocada? -/
def estaExentaLaMatriculacion (o : OperacionDeMatriculacion) : Bool :=
  match o.exencion with
  | some e => exentaIedmt e o.datosDeLaExencion
  | none => false

/-- [LIE 69] Base imponible de la operación: la del Impuesto sobre el Valor Añadido si el medio es
nuevo y el valor de mercado si es usado. -/
def baseImponibleDeLaMatriculacion (o : OperacionDeMatriculacion) : Centimos :=
  baseImponibleIedmt o.estado o.baseDelIva o.valorDeMercado

/-- [LIE 66.4] [LIE 70.2] [LIE 70 bis.1] Cuota que correspondería al medio sin atender a la exención:
la del epígrafe y del territorio sobre la base liquidable. -/
def cuotaTeoricaDeLaMatriculacion (o : OperacionDeMatriculacion)
    (cl : CriteriosDeLaLey := {}) : Centimos :=
  cuotaIedmt o.medio (baseImponibleDeLaMatriculacion o) o.territorio o.familia cl

/-- [LIE 65.1] [LIE 66.1] [LIE 70 bis.1] Cuota de la matriculación: cero si el medio no está sujeto o
si la exención se aplica. -/
def cuotaDeLaMatriculacion (o : OperacionDeMatriculacion)
    (cl : CriteriosDeLaLey := {}) : Centimos :=
  if estaSujetaLaMatriculacion o && !estaExentaLaMatriculacion o then
    cuotaTeoricaDeLaMatriculacion o cl
  else 0

/-- [LIE 65.1] [LIE 66.1] Liquidación de la matriculación, con la cuota de la exención como dato del
beneficio fiscal. -/
def liquidacionDeLaMatriculacion (o : OperacionDeMatriculacion)
    (cl : CriteriosDeLaLey := {}) : Liquidacion :=
  { devengada := cuotaDeLaMatriculacion o cl
    exenta := if estaExentaLaMatriculacion o then cuotaTeoricaDeLaMatriculacion o cl else 0
    devuelta := 0 }

/-- [LIE 65.3] [LIE 66.1.d.2.º] [LIE 66.1.n.5.º] Datos de la transmisión «inter vivos» de un medio
matriculado al amparo de una exención. -/
structure TransmisionDelMedio where
  /-- Exención de la que se benefició la matriculación. -/
  exencion : ExencionIedmt := .minusvalidos
  /-- Meses transcurridos desde la matriculación. -/
  meses : Nat := 0
  /-- Valor de mercado del medio en el momento de la transmisión ([LIE 69.b]). -/
  valorDeMercado : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIE 65.3] Plazo, en meses, dentro del cual la modificación de las circunstancias determinantes de
la exención obliga a autoliquidar: cuatro años. -/
def mesesDelPlazoDeAutoliquidacion : Nat := 48

/-- [LIE 66.1.n.5.º] Plazo, en meses, durante el que el medio exento por traslado de residencia no
puede transmitirse: doce. -/
def mesesDelPlazoDelTrasladoDeResidencia : Nat := 12

/-- [LIE 65.3] [LIE 66.1.d.2.º] [LIE 66.1.n.5.º] ¿Se pierde la exención por la transmisión? El medio
exento por traslado de residencia la pierde si se transmite dentro de los doce meses siguientes
([LIE 66.1.n.5.º]); los demás medios exentos, si la transmisión se produce antes de transcurridos cuatro
años desde la matriculación ([LIE 65.3], [LIE 66.1.d.2.º]).
Interpretación: el plazo de doce meses del [LIE 66.1.n.5.º] se cuenta hasta el mes duodécimo incluido,
porque la Ley dice «durante el plazo de doce meses posteriores»; el de cuatro años del [LIE 65.3] se
agota al cumplirse, porque dice «antes de transcurridos cuatro años».
Caso: una transmisión a los doce meses pierde la exención del traslado de residencia y una a los
cuarenta y ocho meses no pierde la del [LIE 66.1.d].
Fuente: LIE arts. 65.3, 66.1.d.2.º y 66.1.n.5.º. -/
def hayPerdidaDeLaExencion (t : TransmisionDelMedio) : Bool :=
  match t.exencion with
  | .trasladoDeResidencia => t.meses ≤ mesesDelPlazoDelTrasladoDeResidencia
  | _ => t.meses < mesesDelPlazoDeAutoliquidacion

/-- [LIE 65.3] [LIE 68.3] [LIE 69.b] Cuota de la autoliquidación por pérdida de la exención: se liquida
con referencia al momento de la transmisión, sobre el valor de mercado del medio usado, o sobre la base
de la matriculación originaria según el criterio `baseDeLaPerdidaEsElValorDeMercado`.
Simplificación: la autoliquidación no reproduce la reducción del [LIE 66.4] ni la del [LIE 66.5],
porque la primera se aplicó —o no— en la matriculación y el [LIE 65.3] no la reitera.
Caso: el turismo de 130 g/km transmitido a los dos años con un valor de mercado de 12.000 € se
autoliquida por 570 €.
Fuente: LIE arts. 65.3, 68.3, 69.b y 70 bis.1. -/
def cuotaTrasLaPerdida (o : OperacionDeMatriculacion) (t : TransmisionDelMedio)
    (c : Criterios := {}) (cl : CriteriosDeLaLey := {}) : Centimos :=
  if hayPerdidaDeLaExencion t then
    if c.baseDeLaPerdidaEsElValorDeMercado then
      cuotaIedmt o.medio t.valorDeMercado o.territorio {} cl
    else
      cuotaIedmt o.medio o.baseDelIva o.territorio {} cl
  else 0

/-- [LIE 65.3] Liquidación de la matriculación con la pérdida por transmisión: lo que se ingresa es la
cuota de la matriculación más la de la autoliquidación. -/
def liquidacionConLaPerdida (o : OperacionDeMatriculacion) (t : TransmisionDelMedio)
    (c : Criterios := {}) (cl : CriteriosDeLaLey := {}) : Liquidacion :=
  { devengada := cuotaDeLaMatriculacion o cl + cuotaTrasLaPerdida o t c cl
    exenta := if estaExentaLaMatriculacion o then cuotaTeoricaDeLaMatriculacion o cl else 0
    devuelta := 0 }

/-! ### Escenarios del flujo 4 -/

/-- [LIE 70.1, epígrafe 2.º] Un turismo nuevo de 130 g/km con una base de 20.000 €. -/
def turismoDeCientoTreintaGramos : OperacionDeMatriculacion :=
  { medio := { emisiones := some 130 }, baseDelIva := euros 20000 }

/-- [LIE 66.1.d] [LIE 66.2] El mismo turismo matriculado a nombre de una persona con discapacidad, con
reconocimiento previo, certificación y cuatro años desde la matriculación anterior. -/
def turismoDeUnaPersonaConDiscapacidad : OperacionDeMatriculacion :=
  { turismoDeCientoTreintaGramos with
    exencion := some .minusvalidos
    datosDeLaExencion :=
      { afectacionExclusiva := true, certificadoDeDiscapacidad := true,
        aniosDesdeLaMatriculacionAnterior := 4, reconocimientoPrevio := true } }

/-- [LIE 65.3] [LIE 66.1.d.2.º] La transmisión «inter vivos» del turismo exento a los dos años, con un
valor de mercado de 12.000 €. -/
def transmisionALosDosAnios : TransmisionDelMedio :=
  { exencion := .minusvalidos, meses := 24, valorDeMercado := euros 12000 }

/-- [LIE 70 bis.1] Un turismo de 130 g/km y 20.000 € de base paga 950 €: el 4,75 por 100 del epígrafe
2.º. -/
example : cuotaDeLaMatriculacion turismoDeCientoTreintaGramos = euros 950 := by decide

/-- [LIE 70.1, epígrafe 1.º.a)] Un turismo de 120 g/km no paga nada, y uno de 175 g/km paga el 9,75 por
100. -/
example :
    cuotaDeLaMatriculacion
      { turismoDeCientoTreintaGramos with medio := { emisiones := some 120 } } = 0 := by decide
example :
    cuotaDeLaMatriculacion
      { turismoDeCientoTreintaGramos with medio := { emisiones := some 175 } } = euros 1950 := by
  decide

/-- [LIE 66.4] La familia numerosa de siete plazas con los requisitos cumplidos reduce la base a la
mitad: 475 € en lugar de 950 €. -/
example :
    cuotaDeLaMatriculacion
      { turismoDeCientoTreintaGramos with
        medio := { emisiones := some 130, plazas := 7 }
        familia := { calificada := true, aNombreDeLosPadres := true,
                     aniosDesdeLaMatriculacionAnterior := 4, reconocimientoPrevio := true } } =
      euros 475 := by decide

/-- [LIE 66.1.d] [LIE 66.2] La matriculación exenta del vehículo de la persona con discapacidad no
devenga y su beneficio se lleva como cuota exenta: 950 €. -/
example : cuotaDeLaMatriculacion turismoDeUnaPersonaConDiscapacidad = 0 := by decide

/-- [LIE 66.2] Sin reconocimiento previo no hay exención, aunque el titular tenga la certificación. -/
example :
    cuotaDeLaMatriculacion
      { turismoDeUnaPersonaConDiscapacidad with
        datosDeLaExencion :=
          { afectacionExclusiva := true, certificadoDeDiscapacidad := true,
            aniosDesdeLaMatriculacionAnterior := 4 } } = euros 950 := by decide

/-- [LIE 65.3] [LIE 66.1.d.2.º] La transmisión a los dos años hace perder la exención: se autoliquidan
570 € sobre el valor de mercado de 12.000 €. -/
example : hayPerdidaDeLaExencion transmisionALosDosAnios = true := by decide
example : cuotaTrasLaPerdida turismoDeUnaPersonaConDiscapacidad transmisionALosDosAnios = euros 570 :=
  by decide

/-- [LIE 65.3] [LIE 69.a] Con la lectura que toma la base de la matriculación originaria la
autoliquidación sería de 950 €. -/
example :
    cuotaTrasLaPerdida turismoDeUnaPersonaConDiscapacidad transmisionALosDosAnios
      { baseDeLaPerdidaEsElValorDeMercado := false } = euros 950 := by decide

/-- [LIE 65.3] La transmisión cumplidos los cuatro años no obliga a nada. -/
example :
    cuotaTrasLaPerdida turismoDeUnaPersonaConDiscapacidad
      { transmisionALosDosAnios with meses := 48 } = 0 := by decide

/-- [LIE 66.1.n.5.º] El medio exento por traslado de residencia se pierde si se transmite dentro de los
doce meses, y no a los trece. -/
example :
    hayPerdidaDeLaExencion
      { exencion := .trasladoDeResidencia, meses := 12, valorDeMercado := euros 12000 } = true := by
  decide
example :
    hayPerdidaDeLaExencion
      { exencion := .trasladoDeResidencia, meses := 13, valorDeMercado := euros 12000 } = false := by
  decide

/-- [LIE 65.3] La liquidación completa del turismo exento transmitido a los dos años: cero en la
matriculación, 950 € de beneficio y 570 € a ingresar. -/
example :
    liquidacionConLaPerdida turismoDeUnaPersonaConDiscapacidad transmisionALosDosAnios =
      { devengada := euros 570, exenta := euros 950, devuelta := 0 } := by decide

/-- [LIE 65.1.b)] La embarcación de ocho metros no está sujeta; la de nueve, sí, y paga el 12 por 100
del epígrafe 5.º ([LIE 70.2]). -/
example :
    cuotaDeLaMatriculacion
      { medio := { clase := .embarcacion, esloraMetros := 8 }, baseDelIva := euros 50000 } = 0 := by
  decide
example :
    cuotaDeLaMatriculacion
      { medio := { clase := .embarcacion, esloraMetros := 9 }, baseDelIva := euros 50000 } =
      euros 6000 := by decide

/-- [LIE 70.2.c)] En Ceuta y Melilla el tipo es cero: la matriculación del turismo no paga. -/
example :
    cuotaDeLaMatriculacion
      { turismoDeCientoTreintaGramos with territorio := .ceutaYMelilla } = 0 := by decide

/-- [LIE 70.2.b)] En Canarias el mismo turismo paga 750 €, un punto menos que en la península. -/
example :
    cuotaDeLaMatriculacion { turismoDeCientoTreintaGramos with territorio := .canarias } =
      euros 750 := by decide

/-! ### Comprobaciones del flujo 4 -/

/-- [LIE 65.3] [LIE 66.1.d.2.º] La exención del vehículo de la persona con discapacidad no es definitiva:
se pierde si el medio se transmite «inter vivos» antes de los cuatro años. -/
theorem laTransmisionEnElPlazoPierdeLaExencion (meses : Nat) (h : meses < 48) (vm : Centimos) :
    hayPerdidaDeLaExencion { exencion := .minusvalidos, meses := meses, valorDeMercado := vm } =
      true := by
  simp [hayPerdidaDeLaExencion, mesesDelPlazoDeAutoliquidacion, h]

/-- [LIE 65.3] Cumplidos los cuatro años ya no hay pérdida que autoliquidar. -/
theorem pasadosLosCuatroAniosNoHayPerdida (meses : Nat) (h : 48 ≤ meses) (vm : Centimos) :
    hayPerdidaDeLaExencion { exencion := .minusvalidos, meses := meses, valorDeMercado := vm } =
      false := by
  simp [hayPerdidaDeLaExencion, mesesDelPlazoDeAutoliquidacion, Nat.not_lt.mpr h]

/-- [LIE 65.3] Cumplidos los cuatro años no hay nada que autoliquidar, con cualquiera de las dos lecturas
de la base. -/
theorem pasadosLosCuatroAniosNoHayNadaQueAutoliquidar (o : OperacionDeMatriculacion) (meses : Nat)
    (vm : Centimos) (h : 48 ≤ meses) (c : Criterios) (cl : CriteriosDeLaLey) :
    cuotaTrasLaPerdida o { exencion := .minusvalidos, meses := meses, valorDeMercado := vm } c cl =
      0 := by
  unfold cuotaTrasLaPerdida
  rw [pasadosLosCuatroAniosNoHayPerdida meses h vm]
  exact ite_eq_right (by decide : ¬ (false = true))

/-- [LIE 65.3] Con la lectura adoptada, la autoliquidación por la pérdida no mira la base de la
matriculación originaria: lo que se debe no es lo que se dejó de pagar, sino el impuesto del medio usado
en el momento de la transmisión. -/
theorem laCuotaTrasLaPerdidaNoMiraLaBaseOriginaria (o : OperacionDeMatriculacion)
    (t : TransmisionDelMedio) (b : Centimos) (cl : CriteriosDeLaLey) :
    cuotaTrasLaPerdida { o with baseDelIva := b } t {} cl = cuotaTrasLaPerdida o t {} cl := by
  unfold cuotaTrasLaPerdida
  simp

/-- [LIE 66.1.d.2.º] El beneficio de la exención se conserva como dato aunque la exención se pierda: la
liquidación con la pérdida sigue mostrando los 950 € que el [LIE 66.1.d] ahorró. -/
theorem elBeneficioDeLaExencionSeConservaAlPerderla (o : OperacionDeMatriculacion)
    (t : TransmisionDelMedio) (cl : CriteriosDeLaLey)
    (h : estaExentaLaMatriculacion o = true) :
    (liquidacionConLaPerdida o t {} cl).exenta = cuotaTeoricaDeLaMatriculacion o cl := by
  unfold liquidacionConLaPerdida
  rw [h]
  rfl

/-! ## Integración entre flujos

Lo que ningún módulo por separado puede decir: que un mismo avituallamiento exento exime a la vez la
cerveza y el gasóleo, que la devolución del [LIE 10.2] cancela la cuota devengada del flujo 1, que
Canarias grava menos en los dos flujos que tienen tipo propio y que la cuota del grupo es la suma de los
cuatro flujos sin que ninguno pueda aportar más de lo que devengó. -/

/-- [LIE 9.1.e] El avituallamiento exento de un buque, calculado una sola vez y aplicado a los dos flujos
de fabricación. -/
def avituallamientoExento (d : DatosAvituallamiento) : Bool := exentaElAvituallamiento .buques d

/-- [LIE 9.1.e] La cerveza de un avituallamiento, con la exención que decide el [LIE 9.1.e]. -/
def cervezaDeUnAvituallamiento (l : LineaDeBebida) (d : DatosAvituallamiento) : LineaDeBebida :=
  { l with exentaPorElArt9 := avituallamientoExento d }

/-- [LIE 9.1.e] El gasóleo del mismo avituallamiento, con la misma exención. -/
def gasoleoDeUnAvituallamiento (l : LineaDeHidrocarburo) (d : DatosAvituallamiento) :
    LineaDeHidrocarburo :=
  { l with exentaPorElArt9 := avituallamientoExento d }

/-- [LIE 9.1.e] El buque de navegación marítima internacional que avitualla cerveza y gasóleo. -/
def avituallamientoInternacional : DatosAvituallamiento :=
  { navegacionMaritimaInternacional := true }

/-- [LIE 26.1] Mil hectolitros de cerveza sin la exención: 9.960 €. -/
example :
    cuotaDevengadaDeBebidas
      { lineas := [{ cervezaDeDoceGradosPlato with centesimasDeHectolitro := 100000 }] } =
      euros 9960 := by decide

/-- [LIE 9.1.e] El mismo avituallamiento exime la cerveza y el gasóleo: la exención del [LIE 9.1] es
común a todos los impuestos de fabricación. -/
example :
    cuotaDevengadaDeBebidas
      { lineas := [cervezaDeUnAvituallamiento
                     { cervezaDeDoceGradosPlato with centesimasDeHectolitro := 100000 }
                     avituallamientoInternacional] } = 0 := by decide
example :
    cuotaDevengadaDeHidrocarburos
      { lineas := [gasoleoDeUnAvituallamiento { epigrafe := .unoTres, cantidad := 100 }
                     avituallamientoInternacional] } = 0 := by decide

/-- [LIE 9.1] Una línea marcada como exenta por el [LIE 9.1] no devenga, sea cual sea su pérdida y su
salida. -/
theorem laLineaExentaPorElArt9NoDevenga (perdida : Option DatosPerdida) (salida : DestinoSalida) :
    (situacionDeLaLinea perdida true salida).devenga = false := by
  unfold situacionDeLaLinea
  cases perdida with
  | none => simp [situacionSinPerdida, Situacion.devenga]
  | some d =>
    by_cases hsl : noSujeta .fabricacion d = true <;>
      simp [situacionSinPerdida, Situacion.devenga, hsl]

/-- [LIE 9.1.e] Un mismo avituallamiento exento deja en cero la cerveza y el gasóleo. -/
theorem elMismoAvituallamientoEximeLaCervezaYElGasoleo (lb : LineaDeBebida)
    (lh : LineaDeHidrocarburo) (d : DatosAvituallamiento)
    (h : exentaElAvituallamiento .buques d = true) :
    cuotaDevengadaDeBebidas { lineas := [cervezaDeUnAvituallamiento lb d] } = 0 ∧
      cuotaDevengadaDeHidrocarburos { lineas := [gasoleoDeUnAvituallamiento lh d] } = 0 := by
  have hbebida : cervezaDeUnAvituallamiento lb d = { lb with exentaPorElArt9 := true } := by
    unfold cervezaDeUnAvituallamiento avituallamientoExento
    rw [h]
  have hcarburante : gasoleoDeUnAvituallamiento lh d = { lh with exentaPorElArt9 := true } := by
    unfold gasoleoDeUnAvituallamiento avituallamientoExento
    rw [h]
  rw [hbebida, hcarburante]
  constructor
  · unfold cuotaDevengadaDeBebidas
    simp [laLineaExentaPorElArt9NoDevenga lb.perdida lb.salida]
  · unfold cuotaDevengadaDeHidrocarburos
    simp [laLineaExentaPorElArt9NoDevenga lh.perdida lh.salida]

/-- [LIE 10.2] La devolución del exportador cancela exactamente lo devengado: la cerveza exportada deja
la liquidación en cero. -/
theorem laExportacionDejaLaLiquidacionEnCero :
    (liquidacionDeBebidas periodoDelExportador).resultado = .aIngresar 0 := by
  decide

/-- [LIE 23.6] [LIE 70.2] Canarias grava menos en los dos flujos que tienen tipo propio: el alcohol y la
matriculación. -/
theorem canariasGravaMenosEnElAlcoholYEnLaMatriculacion (grado centesimas : Nat) (medio : MedioTransporte)
    (base : Centimos) (d : DatosDeFamiliaNumerosa) (c : Criterios) (cl : CriteriosDeLaLey) :
    cuotaDeBebidaDerivada grado centesimas true c ≤ cuotaDeBebidaDerivada grado centesimas false c ∧
      cuotaIedmt medio base .canarias d cl ≤ cuotaIedmt medio base .peninsulaYBaleares d cl :=
  ⟨elAlcoholCanarioNoLiquidaMas grado centesimas c, la_matriculacion_canaria_no_agrava medio base d cl⟩

/-- Cuota a ingresar de un grupo que liquida los cuatro flujos en el mismo período. -/
def cuotaDelGrupo (bebidas : PeriodoDeBebidas) (hidrocarburos : PeriodoDeHidrocarburos)
    (electricidad : PeriodoElectrico) (matriculacion : OperacionDeMatriculacion)
    (cl : CriteriosDeLaLey := {}) : Centimos :=
  (liquidacionDeBebidas bebidas {} cl).aIngresar +
    (liquidacionDeHidrocarburos hidrocarburos).aIngresar +
      (liquidacionElectrica electricidad cl).aIngresar +
        (liquidacionDeLaMatriculacion matriculacion cl).aIngresar

/-- [LIE 1.1] El grupo del ejemplo: la cerveza exportada, el gasóleo con su devolución, la electricidad
industrial y el turismo exento. -/
def grupoDelEjemplo : Centimos :=
  cuotaDelGrupo periodoDelExportador gasoleoDeUnCamionConDevolucion
    { lineas := [suministroIndustrialGrande] } turismoDeUnaPersonaConDiscapacidad

/-- Los cuatro flujos suman: cero de la cerveza exportada, 7.080 € del gasóleo, 511,26 € de la
electricidad y cero del turismo exento, que aún no se ha transmitido. -/
example : grupoDelEjemplo = euros 7080 + eurosC 511 26 := by decide

/-- [LIE 10.1] Ningún flujo aporta más de lo que devengó: la cuota del grupo no supera la suma de las
cuotas devengadas de los cuatro flujos. -/
theorem elGrupoNoAportaMasDeLoDevengado (bebidas : PeriodoDeBebidas)
    (hidrocarburos : PeriodoDeHidrocarburos) (electricidad : PeriodoElectrico)
    (matriculacion : OperacionDeMatriculacion) (cl : CriteriosDeLaLey) :
    cuotaDelGrupo bebidas hidrocarburos electricidad matriculacion cl ≤
      (liquidacionDeBebidas bebidas {} cl).devengada +
        (liquidacionDeHidrocarburos hidrocarburos).devengada +
          (liquidacionElectrica electricidad cl).devengada +
            (liquidacionDeLaMatriculacion matriculacion cl).devengada := by
  unfold cuotaDelGrupo
  exact Nat.add_le_add
    (Nat.add_le_add (Nat.add_le_add (loAIngresarNoSuperaLaCuotaDevengada _)
      (loAIngresarNoSuperaLaCuotaDevengada _)) (loAIngresarNoSuperaLaCuotaDevengada _))
    (loAIngresarNoSuperaLaCuotaDevengada _)

/-! ## Propuestas para el núcleo

- `Centimos`, `euros`, `eurosC`, `PuntosBasicos`, `restarTruncado`, `minCentimos`, `maxCentimos` y
  `aplicarPuntosBasicos` viven hoy en `ImpuestosEspeciales/Tipos.lean` y se repiten, con el mismo
  cuerpo, en `IVA/Tipos.lean`, `IRPF/Tipos.lean`, `IS/Tipos.lean`, `LGT/Tipos.lean`,
  `ITPAJD/Tipos.lean`, `Patrimonio/Tipos.lean`, `ISD/Tipos.lean`, `IRNR/Tipos.lean`,
  `HaciendasLocales/Tipos.lean`, `Subvenciones/Tipos.lean` y `Presupuestaria/Tipos.lean`. Once copias
  del mismo vocabulario piden un `Nucleo/Importes.lean`; no se toca aquí porque los módulos de cada
  impuesto ya lo declaran y el cambio alcanza a todo el repositorio.
- `Situacion` —devengada, exenta, de devolución, no sujeta y suspensiva— y `Liquidacion` con su
  `resultado` son vocabulario de cualquier impuesto que se liquide con devoluciones y exenciones:
  `IVA/FlujosIVA.lean` tiene su propio `Resultado` con la misma forma. Cabe un
  `Nucleo/Liquidacion.lean` con la clasificación del saldo y el cierre del período.
- La suma de importes se escribe aquí con `List.sum` y en `IVA/BaseSujetosYTipos.lean` con la misma
  cadena `filter`/`map`/`sum`; un `sumaDeCentimos` en `Nucleo/Listas.lean`, con sus lemas de monotonía,
  evitaría repetir la prueba en cada módulo que suma líneas.
- La distinción entre una pérdida declarada y la ausencia de pérdida —que aquí se resuelve con
  `Option DatosPerdida`— y la del autoconsumo con y sin generadores propios —`Option Nat`— son el mismo
  patrón: un dato que la Ley solo contempla cuando existe. Un `Nucleo/Opcional.lean` con las leyes de
  `Option` que usan los flujos evitaría reescribirlas en cada módulo.
-/

end LeyEspanola.ImpuestosEspeciales.FlujosIIEE
