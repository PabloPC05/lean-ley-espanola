import LeyEspanola.IVA.Tipos
import LeyEspanola.IVA.BaseSujetosYTipos
import LeyEspanola.IVA.DeduccionesYProrrata

/-!
# Libro de facturas (expedidas y recibidas) y modelo 303 trimestral del autónomo

Motor determinista que va del libro registro de facturas de un empresario o profesional persona física
a la declaración-liquidación trimestral del Impuesto sobre el Valor Añadido: los dos libros de los
arts. 63 y 64 del Reglamento del Impuesto, el período de liquidación del art. 71.3, la prorrata de los
arts. 102 a 106 de la Ley, la compensación del art. 99.Cinco y los destinos del saldo de los arts. 99 y
116. Todo el cálculo es aritmética entera exacta en céntimos y se comprueba con `decide`; no hay
parámetros ocultos ni constantes sin cita.

Fuentes: la Ley 37/1992 (BOE-A-1992-28740, texto consolidado de 25/11/2026) y su Reglamento, aprobado
por el Real Decreto 1624/1992 (BOE-A-1992-28925, consolidado de la misma fecha). Este módulo no
formaliza preceptos nuevos: reutiliza `TipoImpositivo`, `cuota`, `aplicarPorcentaje`, `minCentimos`,
`OperacionDeProrrata`, `porcentajeDeLaProrrataGeneral`, `deduccionEnLaProrrataEspecial`,
`regularizacionConSigno` y `regularizacionDeLaProrrata` de `LeyEspanola/IVA/`. Lo que añade es la
estructura del libro, su agregación por trimestre y el cierre de la autoliquidación.

Se formaliza:

* el **período de liquidación**: los cuatro trimestres naturales y sus meses ([RIVA 71.3]), el
  trimestre al que pertenece cada mes, el último período del año y su plazo —los veinte primeros días
  naturales del mes siguiente y, en el último período, hasta el treinta de enero— ([RIVA 71.4]);
* la **factura expedida** ([RIVA 63.3]): número, trimestre, base imponible de los arts. 78 y 79, tipo
  aplicado de los arts. 90 y 91 y clase de operación —interior sujeta y no exenta ([LIVA 4.Uno]),
  exenta ([LIVA 20]), entrega intracomunitaria ([LIVA 25]), exportación ([LIVA 21]) e inversión del
  sujeto pasivo ([LIVA 84.Uno.2.º])—, con la factura rectificativa ([LIVA 80.Uno], [LIVA 80.Dos],
  [LIVA 89]) y su sentido de aumento o disminución, que resta en lugar de sustituir ([RIVA 63.6]);
* la **factura recibida** ([RIVA 64.4]): número de recepción, base y cuota soportada, clase —operación
  corriente, bien de inversión ([LIVA 108.Uno]), importación ([LIVA 167.Dos]) y adquisición
  intracomunitaria ([LIVA 15.Uno], [LIVA 85])—, grado de afectación del art. 95.Uno, exclusión del
  art. 96.Uno y uso a efectos de la prorrata especial ([LIVA 106.Uno]);
* la **deducibilidad**: la exclusión del art. 96.Uno, cuando no concurre ninguna de las excepciones del
  art. 96.Dos, anula la cuota, el grado de afectación del art. 95 la reduce ([LIVA 95.Uno]) y después se
  aplica la prorrata del período —ninguna, general del art. 104 o especial del art. 106—
  ([LIVA 105.Seis]); la cuota de la adquisición intracomunitaria se devenga en la propia autoliquidación
  ([LIVA 15.Uno], [LIVA 85]) y la de la importación no, porque la liquida la aduana ([LIVA 167.Dos]);
* la **agregación por trimestre**: bases y cuotas por tipo del 21, 10, 4 y 0 por ciento, bases sin
  cuota (exentas, intracomunitarias, exportaciones e inversión del sujeto pasivo) y cuotas deducibles
  por clase, con los totales de devengado, deducible y facturado ([LIVA 99.Uno], [RIVA 69.3]);
* las **cuotas a compensar de períodos anteriores**: el saldo con su año de origen, el plazo de cuatro
  años del art. 99.Cinco y la compensación que cabe en el período, que no puede exceder de la cuota a
  ingresar ([LIVA 99.Cinco]);
* el **resultado del modelo 303**: a ingresar, a compensar, a devolver o sin cuota, con la devolución
  del art. 116.Uno —el período mensual de quien opta por ella ([RIVA 71.3.3.º])— y la del art. 115.Uno
  en la autoliquidación del último período del año, que el art. 30.1 del Reglamento reconoce a quien no
  está inscrito en el registro de devolución mensual, y el saldo que se traslada al período siguiente
  ([LIVA 99.Cinco]);
* las **regularizaciones del último período del año**: la de la prorrata provisional ([LIVA 105.Cuatro])
  y la de los bienes de inversión ([LIVA 107.Siete]), que se practican en la declaración del último
  período del año natural con la cuantía del art. 109.3.º.

## Interpretaciones

Interpretación: el modelo 303 se identifica por su nombre y no por el número de cada casilla. El
RIVA art. 71.4 encomienda el modelo a la persona titular del Ministerio de Hacienda, y el reparto de
partidas en casillas es materia de la Orden que lo aprueba, no de la Ley ni del Reglamento. Por eso las
magnitudes se nombran por lo que son —«base al veintiuno», «cuotas deducibles por importaciones»— y no
por el número que ocupan en el impreso.
Caso: la base de un bien de inversión adquirido en el trimestre no va con las operaciones corrientes; el
modelo la separa, y este módulo la separa en `cuotasDeduciblesDeBienesDeInversion` sin depender de qué
número de casilla le corresponda en la Orden vigente.
Fuente: RIVA art. 71.4 (BOE-A-1992-28925, consolidado de 25/11/2026): «La declaración-liquidación
deberá cumplimentarse y ajustarse al modelo que, para cada supuesto, determine la persona titular del
Ministerio de Hacienda».

Interpretación: el resultado es a devolver solo cuando el sujeto pasivo ha optado por la devolución. La
opción del art. 116.Uno lleva aparejado el período mensual ([RIVA 71.3.3.º]), de modo que un autónomo
trimestral no solicita devoluciones en cada trimestre; pero el art. 115.Uno le reconoce el derecho a
solicitar el saldo a favor existente a 31 de diciembre en la autoliquidación del último período de
liquidación del año, y el art. 30.1 del Reglamento lo confirma para quien no está inscrito en el registro
de devolución mensual. En los trimestres intermedios el saldo se compensa ([LIVA 99.Cinco]).
Caso: un trimestral con 210 € a favor en el cuarto trimestre los compensa mientras no ejercite la opción
—que es la regla del art. 99.Cinco— y los solicita cuando la ejercita en esa autoliquidación.
Fuente: LIVA arts. 99.Cinco, 115.Uno y 116.Uno y RIVA arts. 30.1 y 71.3.3.º, que reserva el período
mensual a los autorizados a solicitar la devolución del saldo al término de cada período.

Simplificación: el grado de afectación del art. 95 y la exclusión del art. 96 se dan como datos de la
factura —un porcentaje y un booleano— en lugar de deducirlos del bien o servicio. La Ley los hace
depender de la naturaleza del bien, de su uso y de pruebas que el modelo no tiene; el motor recibe el
juicio ya formado y lo aplica. El porcentaje de afectación no se acota a 100: si se introduce uno mayor,
el motor deduce de más y la comprobación falla, que es lo que debe pasar.
Caso: un turismo afecto al 50 por ciento ([LIVA 95.Tres.2.ª]) llega como `porcentajeDeAfectacion := 50` y
una comida de empresa como `excluidaPorElArt96 := true`, porque al no ser de aplicación industrial,
comercial, agraria, clínica ni científica no concurre la excepción del art. 96.Dos.
Fuente: LIVA arts. 95.Uno, 95.Tres.2.ª, 96.Uno y 96.Dos.

Simplificación: la base neta de rectificativas vuelve de `Saldo` a `Centimos` con `Int.toNat`, que trunca en
cero, de modo que una base neta negativa sale como cero.
Caso: un año con 400 € de rectificativas de disminución y 300 € de facturas da una base neta de 0 y no de
−100 €; en un año real de actividad lo rectificado no supera lo facturado y la truncación no muerde.
Fuente: LIVA art. 104.Cuatro, que manda computar «la suma de las contraprestaciones correspondientes a las
mismas, determinadas según lo establecido en los artículos 78 y 79», con la modificación de la base del
art. 80.

## No formalizado

- El régimen especial del criterio de caja ([LIVA 163 bis] y siguientes) no formalizado: cambia el
  momento del devengo y de la deducción y exigiría un libro propio con los cobros y pagos; se modela el
  IVA de devengo ordinario.
- El régimen simplificado, el de la agricultura, ganadería y pesca y el recargo de equivalencia
  ([LIVA 122] a [LIVA 161]) no formalizados: tienen casillas propias en el modelo y libros separados
  ([RIVA 40], [RIVA 47] y [RIVA 61]), y este motor cubre el régimen general del autónomo.
- El período de liquidación mensual por volumen de operaciones superior a 6.010.121,04 euros o por
  adquisición de un patrimonio empresarial ([RIVA 71.3.1.º y 2.º], con el cómputo del [LIVA 121]) y el
  régimen especial de declaración anual de pequeños empresarios que el [RIVA 71.3] exceptúa: este motor
  liquida el trimestre natural del régimen general.
- El suministro inmediato de información y la llevanza electrónica de los libros ([RIVA 62.6],
  [RIVA 68 bis] a [RIVA 69 bis]) no formalizados: son obligaciones de remisión, no reglas de cálculo.
- El plazo de presentación se da como dato de calendario ([RIVA 71.4]) y no como obligación con
  consecuencias: la infracción por presentar fuera de plazo es materia del régimen sancionador.
- La declaración-resumen anual y el modelo 390 ([LIVA 164.Uno.6.º], [RIVA 71.7]) no formalizados: el
  motor cierra el trimestre, no el resumen del año.
-/

namespace LeyEspanola.Autonomos

open LeyEspanola.IVA
open LeyEspanola.IVA.BaseSujetosYTipos
open LeyEspanola.IVA.DeduccionesYProrrata

/-! ## Criterios interpretativos -/

/-- Decisiones que el motor recibe del usuario: la opción por la devolución del saldo del último período
del año, que la Ley deja en manos del sujeto pasivo y no es una duda de este módulo, y la composición del
grado de afectación del art. 95 con el uso del art. 106.Uno en la prorrata especial, que el art. 106.Dos
remite a los arts. 95 y 96 sin fijar la fórmula. -/
structure Criterios where
  /-- [LIVA 99.Cinco] [LIVA 115.Uno] ¿Solicita el sujeto pasivo la devolución del saldo a favor en la
  autoliquidación del último período del año, en lugar de arrastrarlo a compensar? No es una bifurcación
  abierta: el art. 115.Uno le reconoce el derecho en la autoliquidación del último período del año y el
  art. 30.1 del Reglamento se lo repite a quien no está inscrito en el registro de devolución mensual,
  mientras que el art. 99.Cinco deja la compensación como regla y la devolución como opción. Por eso
  `false` = compensa (la regla del art. 99.Cinco) y `true` = solicita la devolución (la opción del
  art. 115.Uno); lo que no cabe es leer el art. 116.Uno como si cerrara el derecho del período anual,
  porque ese precepto sólo regula la vía mensual del registro del art. 30.
  Caso: un trimestral con 210 € a favor en el cuarto trimestre: con `false` los arrastra a compensar
  (`aCompensar 21000`) y con `true` los solicita (`aDevolver 21000`).
  Fuente: LIVA arts. 99.Cinco y 115.Uno y RIVA art. 30.1 (BOE-A-1992-28925, consolidado de 25/11/2026). -/
  solicitaLaDevolucionEnElUltimoTrimestre : Bool := false
  /-- [LIVA 106.Dos] En la prorrata especial, ¿se aplica además el grado de afectación del art. 95 sobre
  la cuota, o basta la clasificación de uso del art. 106.Uno? `true` = se aplica (lectura adoptada),
  porque el art. 106.Dos mantiene los límites de los arts. 95 y 96 también en la especial.
  Caso: un bien con una cuota de 1.000 € afecto al 50 por ciento y prorrata especial del 30 por ciento:
  con `true` se deducen 150 € y con `false` 300 €.
  Fuente: LIVA arts. 95.Tres.2.ª, 106.Uno y 106.Dos. -/
  laAfectacionDel95SeAplicaEnLaEspecial : Bool := true

/-! ## El período de liquidación: el trimestre natural -/

/-- [RIVA 71.3] Trimestres naturales en que se divide el período de liquidación del régimen general. -/
inductive Trimestre where
  /-- Enero, febrero y marzo. -/
  | primero
  /-- Abril, mayo y junio. -/
  | segundo
  /-- Julio, agosto y septiembre. -/
  | tercero
  /-- Octubre, noviembre y diciembre. -/
  | cuarto
  deriving Repr, DecidableEq

/-- [RIVA 71.3] Los cuatro trimestres del año natural, en orden. -/
def trimestresDelAnio : List Trimestre := [.primero, .segundo, .tercero, .cuarto]

/-- [RIVA 71.3] Meses que comprende cada trimestre natural, en orden. -/
def Trimestre.meses : Trimestre → List Nat
  | .primero => [1, 2, 3]
  | .segundo => [4, 5, 6]
  | .tercero => [7, 8, 9]
  | .cuarto => [10, 11, 12]

/-- [RIVA 71.3] Trimestre natural al que pertenece un mes del año; `none` si el mes no existe. -/
def trimestreDelMes (mes : Nat) : Option Trimestre :=
  if mes == 0 || 12 < mes then none
  else if mes ≤ 3 then some .primero
  else if mes ≤ 6 then some .segundo
  else if mes ≤ 9 then some .tercero
  else some .cuarto

/-- [RIVA 71.4] ¿Es este el último período de liquidación del año natural? -/
def Trimestre.esElUltimoDelAnio : Trimestre → Bool
  | .cuarto => true
  | _ => false

/-- [RIVA 71.4] Día natural del mes de presentación en que termina el plazo: el veinte del mes siguiente
y, en la declaración del último período del año, el treinta de enero. -/
def Trimestre.diaLimiteDePresentacion : Trimestre → Nat
  | .cuarto => 30
  | _ => 20

/-- [RIVA 71.4] Mes natural en que se presenta la declaración de cada trimestre. -/
def Trimestre.mesDePresentacion : Trimestre → Nat
  | .primero => 4
  | .segundo => 7
  | .tercero => 10
  | .cuarto => 1

example : Trimestre.primero.meses = [1, 2, 3] := by decide
example : Trimestre.cuarto.meses = [10, 11, 12] := by decide
example : trimestreDelMes 1 = some .primero := by decide
example : trimestreDelMes 6 = some .segundo := by decide
example : trimestreDelMes 9 = some .tercero := by decide
example : trimestreDelMes 10 = some .cuarto := by decide
example : trimestreDelMes 0 = none := by decide
example : trimestreDelMes 13 = none := by decide
example : Trimestre.tercero.esElUltimoDelAnio = false := by decide
example : Trimestre.cuarto.esElUltimoDelAnio = true := by decide
example : Trimestre.segundo.diaLimiteDePresentacion = 20 := by decide
example : Trimestre.cuarto.diaLimiteDePresentacion = 30 := by decide
example : Trimestre.cuarto.mesDePresentacion = 1 := by decide

/-- [RIVA 71.3] Cada mes pertenece a un trimestre y sólo a uno: los doce meses del año salen de los
cuatro trimestres sin que sobre ni falte ninguno. -/
theorem cada_mes_tiene_su_trimestre :
    (trimestresDelAnio.map Trimestre.meses).flatten = (List.range 12).map (· + 1) := by decide

/-- [RIVA 71.4] El último período del año no se presenta en el mes siguiente: sus treinta días caen en
enero, y por eso el modelo del cuarto trimestre vence antes que el de cualquier otro. -/
theorem el_cuarto_trimestre_vence_en_enero :
    Trimestre.cuarto.mesDePresentacion = 1 ∧ Trimestre.cuarto.diaLimiteDePresentacion = 30 := by
  decide

/-! ## La factura expedida -/

/-- [LIVA 80.Uno] [LIVA 80.Dos] Sentido de la modificación que documenta una factura rectificativa: la
base y la cuota de la operación rectificada suben o bajan. -/
inductive SentidoDeLaRectificacion where
  /-- La rectificativa aumenta la base y la cuota de la operación rectificada. -/
  | aumento
  /-- La rectificativa disminuye la base y la cuota de la operación rectificada. -/
  | disminucion
  deriving Repr, DecidableEq

/-- [LIVA 4.Uno] [LIVA 20] [LIVA 21] [LIVA 25] [LIVA 84.Uno.2.º] Clase de la operación documentada en
una factura expedida, que decide si lleva cuota repercutida y qué parte del libro ocupa. -/
inductive ClaseOperacionEmitida where
  /-- Entrega de bienes o prestación de servicios sujeta y no exenta en el territorio de aplicación del
  impuesto: la única que lleva cuota repercutida por el emisor. -/
  | interiorSujetaNoExenta
  /-- Operación exenta del art. 20, sin derecho a la deducción de las cuotas soportadas. -/
  | exenta
  /-- Entrega intracomunitaria exenta del art. 25. -/
  | entregaIntracomunitaria
  /-- Exportación exenta del art. 21. -/
  | exportacion
  /-- Operación con inversión del sujeto pasivo del art. 84.Uno.2.º: el emisor no repercute cuota. -/
  | inversionDelSujetoPasivo
  deriving Repr, DecidableEq

/-- [LIVA 88.Uno] ¿Repercute el emisor cuota en la factura? Sólo en la operación interior sujeta y no
exenta: la exenta, la entrega intracomunitaria, la exportación y la operación con inversión del sujeto
pasivo se documentan sin cuota repercutida. -/
def ClaseOperacionEmitida.llevaCuota : ClaseOperacionEmitida → Bool
  | .interiorSujetaNoExenta => true
  | _ => false

/-- [LIVA 94.Uno] [LIVA 104.Dos] ¿Origina la operación el derecho a la deducción de las cuotas
soportadas? La operación exenta, no; la entrega intracomunitaria y la exportación sí, pese a estar
exentas, y la operación con inversión del sujeto pasivo también, porque está sujeta y no exenta aunque la
grave el destinatario. -/
def ClaseOperacionEmitida.originaDerechoADeducir : ClaseOperacionEmitida → Bool
  | .exenta => false
  | _ => true

example : ClaseOperacionEmitida.interiorSujetaNoExenta.llevaCuota = true := by decide
example : ClaseOperacionEmitida.exenta.llevaCuota = false := by decide
example : ClaseOperacionEmitida.exportacion.llevaCuota = false := by decide
example : ClaseOperacionEmitida.inversionDelSujetoPasivo.llevaCuota = false := by decide
example : ClaseOperacionEmitida.exenta.originaDerechoADeducir = false := by decide
example : ClaseOperacionEmitida.exportacion.originaDerechoADeducir = true := by decide
example : ClaseOperacionEmitida.inversionDelSujetoPasivo.originaDerechoADeducir = true := by decide

/-- [LIVA 88.Uno] De las cinco clases de operación, sólo una lleva cuota repercutida por el emisor: la
interior sujeta y no exenta. -/
theorem solo_la_interior_lleva_cuota (a b : ClaseOperacionEmitida) (ha : a.llevaCuota = true)
    (hb : b.llevaCuota = true) : a = b := by
  cases a <;> cases b <;> simp [ClaseOperacionEmitida.llevaCuota] at *

/-- [LIVA 25] [LIVA 21] Una entrega intracomunitaria y una exportación están exentas y, sin embargo,
originan el derecho a deducir: la exención no es lo que lo quita, sino el destino. -/
theorem las_exenciones_exteriores_no_quitan_el_derecho :
    ClaseOperacionEmitida.entregaIntracomunitaria.originaDerechoADeducir = true ∧
      ClaseOperacionEmitida.exportacion.originaDerechoADeducir = true ∧
      ClaseOperacionEmitida.exenta.originaDerechoADeducir = false := by decide

/-- [RIVA 63.3] [LIVA 78.Uno] [LIVA 80.Uno] [LIVA 80.Dos] Factura expedida tal como se anota en el libro
registro de facturas expedidas. -/
structure FacturaEmitida where
  /-- Número correlativo de la factura ([RIVA 63.3], con su serie si la hubiera). -/
  numero : Nat := 0
  /-- Trimestre natural en que se devenga la operación y al que se imputa la factura. -/
  trimestre : Trimestre := .primero
  /-- Base imponible determinada conforme a los arts. 78 y 79 ([RIVA 63.3], [LIVA 78.Uno]). -/
  base : Centimos := 0
  /-- Tipo impositivo aplicado, de los arts. 90 y 91 ([RIVA 63.3]). -/
  tipo : TipoImpositivo := .general
  /-- Clase de la operación documentada. -/
  clase : ClaseOperacionEmitida := .interiorSujetaNoExenta
  /-- Sentido de la rectificación si la factura es rectificativa, y `none` si es una factura ordinaria
  ([RIVA 63.6], [LIVA 80.Uno]). -/
  rectificativa : Option SentidoDeLaRectificacion := none
  deriving Repr, DecidableEq

/-- [RIVA 63.6] ¿Es la factura una factura rectificativa, que se anota por separado? -/
def FacturaEmitida.esRectificativa (f : FacturaEmitida) : Bool := f.rectificativa.isSome

/-- [LIVA 80.Uno] Signo del importe de la factura: negativo si es una rectificativa que disminuye la base
y la cuota de la operación rectificada, y positivo en los demás casos. -/
def FacturaEmitida.signo (f : FacturaEmitida) : Saldo :=
  match f.rectificativa with
  | some .disminucion => -1
  | _ => 1

/-- [LIVA 80.Uno] Base que la factura aporta al libro, con signo: la rectificativa que disminuye resta lo
suyo en lugar de sustituir a la factura que rectifica. -/
def FacturaEmitida.baseConSigno (f : FacturaEmitida) : Saldo :=
  f.signo * (f.base : Saldo)

/-- [LIVA 88.Uno] Cuota repercutida que la factura devenga, con el signo de la rectificación: cero cuando
la operación no lleva cuota. -/
def FacturaEmitida.cuotaDevengada (f : FacturaEmitida) : Saldo :=
  if f.clase.llevaCuota then f.signo * (cuota f.base f.tipo : Saldo) else 0

/-- [LIVA 75] [LIVA 99.Uno] ¿Se imputa la factura a este trimestre? La imputación al período sigue el
devengo y no el plazo de anotación del [RIVA 69.1], que sólo fija cuándo ha de estar asentada. -/
def FacturaEmitida.esDelTrimestre (f : FacturaEmitida) (t : Trimestre) : Bool := f.trimestre == t

/-- [LIVA 104.Cuatro] Importe con signo que la factura aporta a la base de la prorrata general: la
rectificativa que disminuye resta, porque su asiento no reescribe el de la factura rectificada. -/
def FacturaEmitida.importeALaProrrata (f : FacturaEmitida) : Saldo := f.baseConSigno

example : ({ base := euros 100 } : FacturaEmitida).cuotaDevengada = euros 21 := by decide
example : ({ base := euros 100, tipo := .reducido } : FacturaEmitida).cuotaDevengada =
    euros 10 := by decide
example : ({ base := euros 100, tipo := .superreducido } : FacturaEmitida).cuotaDevengada =
    euros 4 := by decide
example : ({ base := euros 100, tipo := .cero } : FacturaEmitida).cuotaDevengada = 0 := by decide
example : ({ base := euros 100, clase := .exenta } : FacturaEmitida).cuotaDevengada = 0 := by decide
example : ({ base := euros 100, clase := .exportacion } : FacturaEmitida).cuotaDevengada =
    0 := by decide
example : ({ base := euros 100, clase := .inversionDelSujetoPasivo } :
    FacturaEmitida).cuotaDevengada = 0 := by decide
example : ({ base := euros 100, rectificativa := some .disminucion } :
    FacturaEmitida).cuotaDevengada = -euros 21 := by decide
example : ({ base := euros 100, rectificativa := some .aumento } :
    FacturaEmitida).cuotaDevengada = euros 21 := by decide
example : ({ base := euros 100, rectificativa := some .disminucion } :
    FacturaEmitida).baseConSigno = -euros 100 := by decide
example : ({ base := euros 100 } : FacturaEmitida).esRectificativa = false := by decide
example : ({ base := euros 100, rectificativa := some .aumento } :
    FacturaEmitida).esRectificativa = true := by decide

/-- [LIVA 88.Uno] Una factura de una operación que no lleva cuota no devenga nada: la exención y la
inversión del sujeto pasivo dejan la cuota repercutida en cero. -/
theorem sin_cuota_repercutida_no_hay_devengo (f : FacturaEmitida) (h : f.clase.llevaCuota = false) :
    f.cuotaDevengada = 0 := by
  simp [FacturaEmitida.cuotaDevengada, h]

/-- [LIVA 20] Una factura de operación exenta no devenga cuota aunque el campo del tipo traiga el
veintiuno. -/
theorem la_exenta_no_devenga_ni_al_veintiuno (b : Centimos) (r : Option SentidoDeLaRectificacion) :
    (⟨0, .primero, b, .general, .exenta, r⟩ : FacturaEmitida).cuotaDevengada = 0 := by
  simp [FacturaEmitida.cuotaDevengada, ClaseOperacionEmitida.llevaCuota]

/-- [LIVA 80.Uno] Una rectificativa que disminuye resta su base en lugar de sumarla. -/
theorem la_rectificativa_que_disminuye_resta (f : FacturaEmitida)
    (h : f.rectificativa = some .disminucion) : f.baseConSigno = -(f.base : Saldo) := by
  simp [FacturaEmitida.baseConSigno, FacturaEmitida.signo, h]

/-- [LIVA 80.Uno] Y una que no disminuye —ordinaria o de aumento— suma su base. -/
theorem la_factura_que_no_disminuye_suma (f : FacturaEmitida)
    (h : f.rectificativa ≠ some .disminucion) : f.baseConSigno = (f.base : Saldo) := by
  unfold FacturaEmitida.baseConSigno FacturaEmitida.signo
  split
  · next hc => exact absurd hc h
  · simp

/-! ## La factura recibida -/

/-- [RIVA 64.2] [LIVA 108.Uno] [LIVA 167.Dos] [LIVA 15.Uno] Clase de la factura recibida, que decide el
libro y el lugar en que se anota la cuota deducible. -/
inductive ClaseDeFacturaRecibida where
  /-- Operación corriente: entrega de bienes o prestación de servicios de otro sujeto pasivo. -/
  | corriente
  /-- Bien de inversión del art. 108.Uno, con su propio libro registro ([RIVA 65.1], que se nutre del
  [RIVA 65.2]). -/
  | bienDeInversion
  /-- Importación, cuya cuota liquida la aduana y no se devenga en la autoliquidación ([LIVA 167.Dos]). -/
  | importacion
  /-- Adquisición intracomunitaria, que se devenga y se deduce en la propia autoliquidación
  ([LIVA 15.Uno], [LIVA 85]). -/
  | adquisicionIntracomunitaria
  deriving Repr, DecidableEq

/-- [LIVA 15.Uno] [LIVA 167.Dos] ¿Se devenga la cuota de esta factura en la autoliquidación del período?
Sólo en la adquisición intracomunitaria: en la importación la cuota ya la ha liquidado la aduana y llega
al modelo únicamente como cuota deducible. -/
def ClaseDeFacturaRecibida.seDevengaEnLaAutoliquidacion : ClaseDeFacturaRecibida → Bool
  | .adquisicionIntracomunitaria => true
  | _ => false

example : ClaseDeFacturaRecibida.corriente.seDevengaEnLaAutoliquidacion = false := by decide
example : ClaseDeFacturaRecibida.importacion.seDevengaEnLaAutoliquidacion = false := by decide
example : ClaseDeFacturaRecibida.adquisicionIntracomunitaria.seDevengaEnLaAutoliquidacion = true := by
  decide

/-- [LIVA 15.Uno] [LIVA 167.Dos] De las cuatro clases de factura recibida, sólo una se devenga en la
autoliquidación; las otras tres llegan con la cuota ya repercutida o liquidada. -/
theorem solo_la_intracomunitaria_se_autoliquida (k : ClaseDeFacturaRecibida)
    (h : k.seDevengaEnLaAutoliquidacion = true) : k = .adquisicionIntracomunitaria := by
  cases k <;> simp [ClaseDeFacturaRecibida.seDevengaEnLaAutoliquidacion] at *

/-- [RIVA 64.4] [LIVA 95.Uno] [LIVA 96.Uno] [LIVA 106.Uno] Factura recibida tal como se anota en el libro
registro de facturas recibidas, con el juicio de deducibilidad ya formado. -/
structure FacturaRecibida where
  /-- Número de recepción que la ordena en el libro ([RIVA 64.4]). -/
  numeroDeRecepcion : Nat := 0
  /-- Período de liquidación en que procede efectuar la deducción ([RIVA 69.3]). -/
  trimestre : Trimestre := .primero
  /-- Base imponible determinada conforme a los arts. 78 y 79 ([RIVA 64.4]). -/
  base : Centimos := 0
  /-- Cuota soportada que figura en la factura o, en su caso, la autoliquidada por adquisición
  intracomunitaria ([RIVA 64.4]). -/
  cuotaSoportada : Centimos := 0
  /-- Clase de la factura recibida. -/
  clase : ClaseDeFacturaRecibida := .corriente
  /-- [LIVA 95.Uno] Grado de afectación del bien o servicio a la actividad: 100 si la afectación es
  directa y exclusiva y, por ejemplo, 50 en el automóvil de turismo de la presunción del art. 95.Tres.2.ª. -/
  porcentajeDeAfectacion : Nat := 100
  /-- [LIVA 96.Uno] [LIVA 96.Dos] ¿Está el bien o servicio en alguno de los supuestos del art. 96.Uno sin
  que concurra ninguna de las excepciones del art. 96.Dos? Sólo entonces se excluye en cualquier
  proporción. -/
  excluidaPorElArt96 : Bool := false
  /-- [LIVA 106.Uno] Uso del bien o servicio a efectos de la prorrata especial. -/
  usoEnLaProrrataEspecial : UsoEnLaProrrataEspecial := .soloEnParteConDerecho
  deriving Repr, DecidableEq

/-- [LIVA 95.Uno] [LIVA 96.Uno] [LIVA 96.Dos] Cuota deducible antes de la prorrata: nula si el bien o
servicio está excluido por el art. 96.Uno sin que concurra ninguna de las excepciones del art. 96.Dos y, en
otro caso, la parte de la cuota soportada que corresponde al grado de afectación del art. 95. -/
def FacturaRecibida.cuotaDeducibleSinProrrata (f : FacturaRecibida) : Centimos :=
  if f.excluidaPorElArt96 then 0
  else aplicarPorcentaje f.cuotaSoportada f.porcentajeDeAfectacion

/-- [LIVA 102.Uno] [LIVA 103.Uno y Dos] [LIVA 105.Uno] Modalidad de prorrata aplicable al período, con el
porcentaje que corresponde aplicar: el art. 103.Uno y Dos decide entre la general y la especial, el
art. 105.Uno fija el porcentaje provisional y el art. 104.Dos el definitivo. -/
inductive ClaseDeProrrata where
  /-- No se aplica la prorrata: el sujeto pasivo deduce íntegramente las cuotas deducibles. -/
  | noProcede
  /-- Prorrata general del art. 104, con su porcentaje de deducción. -/
  | general (porcentaje : Nat)
  /-- Prorrata especial del art. 106, con el porcentaje del art. 104 que se aplica al uso parcial. -/
  | especial (porcentaje : Nat)
  deriving Repr, DecidableEq

/-- [LIVA 105.Seis] Porcentaje de deducción que la modalidad de prorrata impone a cada cuota soportada. -/
def ClaseDeProrrata.porcentaje : ClaseDeProrrata → Nat
  | .noProcede => 100
  | .general p => p
  | .especial p => p

example : ClaseDeProrrata.noProcede.porcentaje = 100 := by decide
example : (ClaseDeProrrata.general 80).porcentaje = 80 := by decide
example : (ClaseDeProrrata.especial 30).porcentaje = 30 := by decide

/-- [LIVA 95.Uno] [LIVA 96.Uno] [LIVA 105.Seis] [LIVA 106.Uno] [LIVA 106.Dos] Cuota deducible de una
factura recibida en el período: primero los límites de los arts. 95 y 96 y después la prorrata, porque el
art. 105.Seis la aplica a las cuotas soportadas «excluidas las que no son deducibles por los arts. 95 y
96». -/
def FacturaRecibida.cuotaDeducible (c : Criterios) (p : ClaseDeProrrata) (f : FacturaRecibida) :
    Centimos :=
  if f.excluidaPorElArt96 then 0
  else
    match p with
    | .noProcede => f.cuotaDeducibleSinProrrata
    | .general pct => aplicarPorcentaje f.cuotaDeducibleSinProrrata pct
    | .especial pct =>
        let porElUso := deduccionEnLaProrrataEspecial f.usoEnLaProrrataEspecial f.cuotaSoportada pct
        if c.laAfectacionDel95SeAplicaEnLaEspecial then
          aplicarPorcentaje porElUso f.porcentajeDeAfectacion
        else porElUso

/-- [RIVA 69.3] ¿Se imputa la factura a este trimestre? -/
def FacturaRecibida.esDelTrimestre (f : FacturaRecibida) (t : Trimestre) : Bool := f.trimestre == t

example : ({ cuotaSoportada := euros 21 } : FacturaRecibida).cuotaDeducibleSinProrrata =
    euros 21 := by decide
example : ({ cuotaSoportada := euros 21, porcentajeDeAfectacion := 50 } :
    FacturaRecibida).cuotaDeducibleSinProrrata = euros 10 + 50 := by decide
example : ({ cuotaSoportada := euros 21, excluidaPorElArt96 := true } :
    FacturaRecibida).cuotaDeducibleSinProrrata = 0 := by decide
example : ({ cuotaSoportada := euros 210 } : FacturaRecibida).cuotaDeducible {} (.general 80) =
    euros 168 := by decide
example : ({ cuotaSoportada := euros 210 } : FacturaRecibida).cuotaDeducible {} .noProcede =
    euros 210 := by decide
example : ({ cuotaSoportada := euros 210 } : FacturaRecibida).cuotaDeducible
    { laAfectacionDel95SeAplicaEnLaEspecial := false } (.especial 30) = euros 63 := by decide
example : ({ cuotaSoportada := euros 210, porcentajeDeAfectacion := 50 } :
    FacturaRecibida).cuotaDeducible { laAfectacionDel95SeAplicaEnLaEspecial := false }
      (.especial 30) = euros 63 := by decide
example : ({ cuotaSoportada := euros 210, porcentajeDeAfectacion := 50 } :
    FacturaRecibida).cuotaDeducible {} (.especial 30) = euros 31 + 50 := by decide
example : ({ cuotaSoportada := euros 210, excluidaPorElArt96 := true } :
    FacturaRecibida).cuotaDeducible {} (.general 80) = 0 := by decide
example : ({ cuotaSoportada := euros 210 } : FacturaRecibida).cuotaDeducible {} (.general 100) =
    euros 210 := by decide

/-- [LIVA 105.Seis] La prorrata general no permite deducir más que la cuota soportada. -/
theorem la_prorrata_general_no_supera_lo_soportado (c : Criterios) (pct : Nat) (f : FacturaRecibida)
    (hp : pct ≤ 100) (haf : f.porcentajeDeAfectacion ≤ 100) :
    f.cuotaDeducible c (.general pct) ≤ f.cuotaSoportada := by
  unfold FacturaRecibida.cuotaDeducible
  by_cases h : f.excluidaPorElArt96 = true
  · simp [h]
  · simp only [h]
    calc
      aplicarPorcentaje f.cuotaDeducibleSinProrrata pct
          ≤ f.cuotaDeducibleSinProrrata := aplicarPorcentaje_le_self _ _ hp
      _ ≤ f.cuotaSoportada := by
        unfold FacturaRecibida.cuotaDeducibleSinProrrata
        simp only [h]
        exact aplicarPorcentaje_le_self _ _ haf

/-- [LIVA 96.Uno] [LIVA 96.Tres] Lo que el art. 96.Uno excluye —sin que concurra ninguna de las excepciones
del 96.Dos, que es lo que dice el campo— no se deduce en ninguna modalidad de prorrata: ni en la general, ni
en la especial, ni sin prorrata. -/
theorem lo_excluido_por_el_96_no_se_deduce (c : Criterios) (p : ClaseDeProrrata) (f : FacturaRecibida)
    (h : f.excluidaPorElArt96 = true) : f.cuotaDeducible c p = 0 := by
  simp [FacturaRecibida.cuotaDeducible, h]

/-- [LIVA 106.Dos] Sin afectación —un grado del cero por ciento— no hay nada que deducir, ni siquiera con
la prorrata general. -/
theorem sin_afectacion_no_hay_deduccion (c : Criterios) (pct : Nat) (f : FacturaRecibida)
    (h : f.porcentajeDeAfectacion = 0) : f.cuotaDeducible c (.general pct) = 0 := by
  unfold FacturaRecibida.cuotaDeducible FacturaRecibida.cuotaDeducibleSinProrrata
  by_cases h96 : f.excluidaPorElArt96 = true
  · simp [h96]
  · simp [h96, h, aplicarPorcentaje]

/-- [LIVA 106.Uno.1.ª] Con uso exclusivo en operaciones con derecho y afectación íntegra, la prorrata
especial deduce la cuota soportada entera aunque el porcentaje del art. 104 sea bajo. -/
theorem el_uso_exclusivo_con_derecho_deduce_todo_en_la_especial (c : Criterios) (pct : Nat)
    (cuotaSoportada : Centimos) :
    ({ cuotaSoportada := cuotaSoportada, usoEnLaProrrataEspecial := .exclusivamenteConDerecho } :
      FacturaRecibida).cuotaDeducible c (.especial pct) = cuotaSoportada := by
  simp [FacturaRecibida.cuotaDeducible, deduccionEnLaProrrataEspecial, aplicarPorcentaje]

/-- [LIVA 106.Uno.2.ª] Con uso exclusivo en operaciones sin derecho, la prorrata especial no deduce nada
aunque el porcentaje del art. 104 sea alto. -/
theorem el_uso_exclusivo_sin_derecho_no_deduce_en_la_especial (c : Criterios) (pct : Nat)
    (f : FacturaRecibida) (h : f.usoEnLaProrrataEspecial = .exclusivamenteSinDerecho) :
    f.cuotaDeducible c (.especial pct) = 0 := by
  unfold FacturaRecibida.cuotaDeducible
  by_cases h96 : f.excluidaPorElArt96 = true
  · simp [h96]
  · simp [h96, h, deduccionEnLaProrrataEspecial, aplicarPorcentaje]

/-! ## Las cuotas a compensar de períodos anteriores -/

/-- [LIVA 99.Cinco] Saldo a favor que se arrastra a las declaraciones posteriores, con el año de la
declaración en que se originó. -/
structure SaldoACompensar where
  /-- Importe del exceso que quedó a favor. -/
  importe : Centimos := 0
  /-- Año natural de la declaración-liquidación en que se originó el exceso. -/
  anioDeOrigen : Nat := 0
  deriving Repr, DecidableEq

/-- [LIVA 99.Cinco] Años durante los que puede compensarse el exceso: cuatro contados a partir de la
presentación de la declaración en que se originó. -/
def aniosParaCompensar : Nat := 4

/-- [LIVA 99.Cinco] ¿Está todavía en plazo el saldo? Se compensa mientras no hayan transcurrido los
cuatro años desde la declaración en que se originó. -/
def SaldoACompensar.estaEnPlazo (s : SaldoACompensar) (anioDeLaLiquidacion : Nat) : Bool :=
  anioDeLaLiquidacion ≤ s.anioDeOrigen + aniosParaCompensar

/-- [LIVA 99.Cinco] Suma de los saldos que todavía caben en la compensación del período: los caducados no
computan. -/
def saldosCompensables : List SaldoACompensar → Nat → Centimos
  | [], _ => 0
  | s :: ss, anio => (if s.estaEnPlazo anio then s.importe else 0) + saldosCompensables ss anio

/-- Un exceso de 435,50 € originado en la declaración de 2026. -/
def excesoDeDosMilVeintiseis : SaldoACompensar := { importe := 43550, anioDeOrigen := 2026 }

example : excesoDeDosMilVeintiseis.estaEnPlazo 2027 = true := by decide
example : excesoDeDosMilVeintiseis.estaEnPlazo 2030 = true := by decide
example : excesoDeDosMilVeintiseis.estaEnPlazo 2031 = false := by decide
example : saldosCompensables [excesoDeDosMilVeintiseis] 2029 = 43550 := by decide
example : saldosCompensables [excesoDeDosMilVeintiseis] 2031 = 0 := by decide
example : saldosCompensables [] 2029 = 0 := by decide
example :
    saldosCompensables [excesoDeDosMilVeintiseis, { importe := 10000, anioDeOrigen := 2030 }] 2031 =
      10000 := by decide

/-- [LIVA 99.Cinco] Un saldo caducado no suma en la compensación del período. -/
theorem el_saldo_caducado_no_computa (s : SaldoACompensar) (ss : List SaldoACompensar) (anio : Nat)
    (h : s.estaEnPlazo anio = false) :
    saldosCompensables (s :: ss) anio = saldosCompensables ss anio := by
  simp [saldosCompensables, h]

/-- [LIVA 99.Cinco] Y uno que sigue en plazo suma su importe íntegro, sin descuento. -/
theorem el_saldo_en_plazo_computa_entero (s : SaldoACompensar) (ss : List SaldoACompensar) (anio : Nat)
    (h : s.estaEnPlazo anio = true) :
    saldosCompensables (s :: ss) anio = s.importe + saldosCompensables ss anio := by
  simp [saldosCompensables, h]

/-- [LIVA 99.Cinco] En el mismo año en que se originó, el exceso está en plazo: los cuatro años se cuentan
hacia delante. -/
theorem el_saldo_esta_en_plazo_el_anio_en_que_nace (s : SaldoACompensar) :
    s.estaEnPlazo s.anioDeOrigen = true := by
  simp [SaldoACompensar.estaEnPlazo]

/-- [LIVA 99.Cinco] Y sigue estándolo hasta el cuarto año contado desde el de la declaración en que nació. -/
theorem el_saldo_llega_al_cuarto_anio (s : SaldoACompensar) (n : Nat) (h : n ≤ aniosParaCompensar) :
    s.estaEnPlazo (s.anioDeOrigen + n) = true := by
  unfold SaldoACompensar.estaEnPlazo
  have : s.anioDeOrigen + n ≤ s.anioDeOrigen + aniosParaCompensar := Nat.add_le_add_left h _
  simpa using this

/-! ## La agregación del trimestre -/

/-- Totales que el libro del trimestre traslada a la declaración: bases y cuotas por tipo, bases sin
cuota, cuota devengada por adquisiciones intracomunitarias y cuotas deducibles por clase. Los importes
van con signo para que las rectificativas resten. -/
structure AgregadoTrimestral where
  /-- Base de las operaciones interiores sujetas y no exentas al tipo general del 21 por ciento. -/
  baseAl21 : Saldo := 0
  /-- Cuota devengada al tipo general del 21 por ciento. -/
  cuotaAl21 : Saldo := 0
  /-- Base de las operaciones interiores sujetas y no exentas al tipo reducido del 10 por ciento. -/
  baseAl10 : Saldo := 0
  /-- Cuota devengada al tipo reducido del 10 por ciento. -/
  cuotaAl10 : Saldo := 0
  /-- Base de las operaciones interiores sujetas y no exentas al tipo superreducido del 4 por ciento. -/
  baseAl4 : Saldo := 0
  /-- Cuota devengada al tipo superreducido del 4 por ciento. -/
  cuotaAl4 : Saldo := 0
  /-- Base de las operaciones al tipo del cero por ciento ([LIVA 91.Cuatro]). -/
  baseAlCero : Saldo := 0
  /-- Cuota devengada al tipo del cero por ciento, que es siempre nula. -/
  cuotaAlCero : Saldo := 0
  /-- Base de las operaciones exentas del art. 20. -/
  baseExenta : Saldo := 0
  /-- Base de las entregas intracomunitarias del art. 25. -/
  baseDeEntregasIntracomunitarias : Saldo := 0
  /-- Base de las exportaciones del art. 21. -/
  baseDeExportaciones : Saldo := 0
  /-- Base de las operaciones con inversión del sujeto pasivo del art. 84.Uno.2.º. -/
  baseConInversionDelSujetoPasivo : Saldo := 0
  /-- Cuota devengada por adquisiciones intracomunitarias, que se autoliquida en el período. -/
  cuotaDevengadaPorAdquisicionesIntracomunitarias : Saldo := 0
  /-- Cuotas deducibles de operaciones corrientes. -/
  cuotasDeduciblesCorrientes : Saldo := 0
  /-- Cuotas deducibles de bienes de inversión. -/
  cuotasDeduciblesDeBienesDeInversion : Saldo := 0
  /-- Cuotas deducibles por importaciones. -/
  cuotasDeduciblesPorImportaciones : Saldo := 0
  /-- Cuotas deducibles de adquisiciones intracomunitarias. -/
  cuotasDeduciblesDeAdquisicionesIntracomunitarias : Saldo := 0
  deriving Repr, DecidableEq

/-- [LIVA 99.Uno] Total de cuotas devengadas en el período: las de las operaciones interiores por tipo y
la autoliquidada por las adquisiciones intracomunitarias. -/
def AgregadoTrimestral.totalCuotasDevengadas (a : AgregadoTrimestral) : Saldo :=
  a.cuotaAl21 + (a.cuotaAl10 + (a.cuotaAl4 + (a.cuotaAlCero +
    a.cuotaDevengadaPorAdquisicionesIntracomunitarias)))

/-- [LIVA 99.Uno] Total de cuotas deducibles del período, sumando las cuatro clases del libro de facturas
recibidas. -/
def AgregadoTrimestral.totalCuotasDeducibles (a : AgregadoTrimestral) : Saldo :=
  a.cuotasDeduciblesCorrientes + (a.cuotasDeduciblesDeBienesDeInversion +
    (a.cuotasDeduciblesPorImportaciones + a.cuotasDeduciblesDeAdquisicionesIntracomunitarias))

/-- Base total de las operaciones que llevan cuota repercutida. -/
def AgregadoTrimestral.totalBasesConCuota (a : AgregadoTrimestral) : Saldo :=
  a.baseAl21 + (a.baseAl10 + (a.baseAl4 + a.baseAlCero))

/-- Base total de las operaciones que se documentan sin cuota repercutida. -/
def AgregadoTrimestral.totalBasesSinCuota (a : AgregadoTrimestral) : Saldo :=
  a.baseExenta + (a.baseDeEntregasIntracomunitarias + (a.baseDeExportaciones +
    a.baseConInversionDelSujetoPasivo))

/-- Base total facturada en el trimestre: la de las operaciones con cuota más la de las que no la llevan. -/
def AgregadoTrimestral.totalFacturado (a : AgregadoTrimestral) : Saldo :=
  a.totalBasesConCuota + a.totalBasesSinCuota

/-- [LIVA 99.Uno] Diferencia del período: lo devengado menos lo deducible, con signo. -/
def AgregadoTrimestral.cuotaDiferencial (a : AgregadoTrimestral) : Saldo :=
  a.totalCuotasDevengadas - a.totalCuotasDeducibles

/-- [LIVA 75] [LIVA 99.Uno] Anota una factura expedida en el agregado del trimestre al que se imputa por
su devengo. -/
def AgregadoTrimestral.conFacturaEmitida (a : AgregadoTrimestral) (f : FacturaEmitida) :
    AgregadoTrimestral :=
  match f.clase with
  | .interiorSujetaNoExenta =>
      match f.tipo with
      | .general =>
          { a with baseAl21 := a.baseAl21 + f.baseConSigno,
                   cuotaAl21 := a.cuotaAl21 + f.cuotaDevengada }
      | .reducido =>
          { a with baseAl10 := a.baseAl10 + f.baseConSigno,
                   cuotaAl10 := a.cuotaAl10 + f.cuotaDevengada }
      | .superreducido =>
          { a with baseAl4 := a.baseAl4 + f.baseConSigno,
                   cuotaAl4 := a.cuotaAl4 + f.cuotaDevengada }
      | .cero =>
          { a with baseAlCero := a.baseAlCero + f.baseConSigno,
                   cuotaAlCero := a.cuotaAlCero + f.cuotaDevengada }
  | .exenta => { a with baseExenta := a.baseExenta + f.baseConSigno }
  | .entregaIntracomunitaria =>
      { a with baseDeEntregasIntracomunitarias := a.baseDeEntregasIntracomunitarias + f.baseConSigno }
  | .exportacion => { a with baseDeExportaciones := a.baseDeExportaciones + f.baseConSigno }
  | .inversionDelSujetoPasivo =>
      { a with baseConInversionDelSujetoPasivo := a.baseConInversionDelSujetoPasivo + f.baseConSigno }

/-- [LIVA 99.Uno] [RIVA 69.3] Anota una factura recibida en el agregado del trimestre, con su cuota
deducible ya minorada por los arts. 95 y 96 y por la prorrata, y devenga la cuota de la adquisición
intracomunitaria. -/
def AgregadoTrimestral.conFacturaRecibida (c : Criterios) (p : ClaseDeProrrata)
    (a : AgregadoTrimestral) (f : FacturaRecibida) : AgregadoTrimestral :=
  match f.clase with
  | .corriente =>
      { a with cuotasDeduciblesCorrientes := a.cuotasDeduciblesCorrientes +
          (f.cuotaDeducible c p : Saldo) }
  | .bienDeInversion =>
      { a with cuotasDeduciblesDeBienesDeInversion := a.cuotasDeduciblesDeBienesDeInversion +
          (f.cuotaDeducible c p : Saldo) }
  | .importacion =>
      { a with cuotasDeduciblesPorImportaciones := a.cuotasDeduciblesPorImportaciones +
          (f.cuotaDeducible c p : Saldo) }
  | .adquisicionIntracomunitaria =>
      { a with cuotasDeduciblesDeAdquisicionesIntracomunitarias :=
                 a.cuotasDeduciblesDeAdquisicionesIntracomunitarias + (f.cuotaDeducible c p : Saldo),
               cuotaDevengadaPorAdquisicionesIntracomunitarias :=
                 a.cuotaDevengadaPorAdquisicionesIntracomunitarias + (f.cuotaSoportada : Saldo) }

/-- [LIVA 75] [LIVA 99.Uno] Anota una lista de facturas expedidas del trimestre. -/
def AgregadoTrimestral.conFacturasEmitidas (a : AgregadoTrimestral) (fs : List FacturaEmitida) :
    AgregadoTrimestral :=
  fs.foldl AgregadoTrimestral.conFacturaEmitida a

/-- [RIVA 69.3] Anota una lista de facturas recibidas. -/
def AgregadoTrimestral.conFacturasRecibidas (c : Criterios) (p : ClaseDeProrrata)
    (a : AgregadoTrimestral) (fs : List FacturaRecibida) : AgregadoTrimestral :=
  fs.foldl (fun acc f => AgregadoTrimestral.conFacturaRecibida c p acc f) a

example : ((({} : AgregadoTrimestral).conFacturaEmitida
    { base := euros 100 }).cuotaAl21) = euros 21 := by decide
example : ((({} : AgregadoTrimestral).conFacturaEmitida
    { base := euros 100, clase := .exenta }).baseExenta) = euros 100 := by decide
example : ((({} : AgregadoTrimestral).conFacturaEmitida
    { base := euros 100, rectificativa := some .disminucion }).baseAl21) = -euros 100 := by decide
example : ((({} : AgregadoTrimestral).conFacturaEmitida
    { base := euros 100, rectificativa := some .disminucion }).cuotaAl21) = -euros 21 := by decide
example : ((({} : AgregadoTrimestral).conFacturaRecibida {} .noProcede
    { cuotaSoportada := euros 21, clase := .bienDeInversion }).cuotasDeduciblesDeBienesDeInversion) =
      euros 21 := by decide
example : ((({} : AgregadoTrimestral).conFacturaRecibida {} .noProcede
    { cuotaSoportada := euros 21, clase := .adquisicionIntracomunitaria })
      |>.cuotaDevengadaPorAdquisicionesIntracomunitarias) = euros 21 := by decide
example : ((({} : AgregadoTrimestral).conFacturasEmitidas
    [{ base := euros 100 }, { base := euros 200 }]).baseAl21) = euros 300 := by decide
example : ({ baseAl21 := 300, cuotaAl21 := 63 } : AgregadoTrimestral).totalCuotasDevengadas =
    63 := by decide

/-- [LIVA 99.Uno] Anotar facturas expedidas no toca ninguna de las cuotas deducibles: los dos libros son
independientes. -/
theorem las_expedidas_no_tocan_lo_deducible (a : AgregadoTrimestral) (f : FacturaEmitida) :
    (a.conFacturaEmitida f).totalCuotasDeducibles = a.totalCuotasDeducibles := by
  unfold AgregadoTrimestral.totalCuotasDeducibles AgregadoTrimestral.conFacturaEmitida
  split
  · split <;> rfl
  all_goals rfl

/-- [LIVA 99.Uno] Y anotar una factura recibida corriente no toca el devengado: sólo la adquisición
intracomunitaria devenga algo en el libro de recibidas. -/
theorem las_recibidas_corrientes_no_tocan_el_devengado (c : Criterios) (p : ClaseDeProrrata)
    (a : AgregadoTrimestral) (f : FacturaRecibida) (h : f.clase = .corriente) :
    (a.conFacturaRecibida c p f).totalCuotasDevengadas = a.totalCuotasDevengadas := by
  simp [AgregadoTrimestral.totalCuotasDevengadas, AgregadoTrimestral.conFacturaRecibida, h]

/-- [LIVA 15.Uno] La adquisición intracomunitaria devenga exactamente la cuota soportada, no la deducible:
lo que se autoliquida es la cuota íntegra, y la deducción se practica después. -/
theorem la_intracomunitaria_devenga_la_cuota_integra (a : AgregadoTrimestral) (c : Criterios)
    (p : ClaseDeProrrata) (f : FacturaRecibida) (h : f.clase = .adquisicionIntracomunitaria) :
    (a.conFacturaRecibida c p f).cuotaDevengadaPorAdquisicionesIntracomunitarias =
      a.cuotaDevengadaPorAdquisicionesIntracomunitarias + (f.cuotaSoportada : Saldo) := by
  simp [AgregadoTrimestral.conFacturaRecibida, h]

/-! ## El libro de facturas y su cierre por trimestre -/

/-- [RIVA 62.1] [RIVA 63.1] [RIVA 64.2] Libro de facturas expedidas y recibidas de un ejercicio. -/
structure LibroDeFacturas where
  /-- Año natural del libro. -/
  anio : Nat := 2026
  /-- Facturas expedidas, en el orden en que se anotaron. -/
  emitidas : List FacturaEmitida := []
  /-- Facturas recibidas, por orden de recepción ([RIVA 69.3]). -/
  recibidas : List FacturaRecibida := []
  deriving Repr, DecidableEq

/-- [LIVA 75] [LIVA 99.Uno] Facturas expedidas imputadas al trimestre por el devengo de la operación. -/
def LibroDeFacturas.emitidasDelTrimestre (l : LibroDeFacturas) (t : Trimestre) : List FacturaEmitida :=
  l.emitidas.filter (fun f => f.esDelTrimestre t)

/-- [RIVA 69.3] Facturas recibidas imputadas al trimestre. -/
def LibroDeFacturas.recibidasDelTrimestre (l : LibroDeFacturas) (t : Trimestre) :
    List FacturaRecibida :=
  l.recibidas.filter (fun f => f.esDelTrimestre t)

/-- [LIVA 75] [LIVA 99.Uno] [RIVA 69.3] Agregado del trimestre: lo expedido imputado por el devengo más lo
recibido que se deduce en el período. -/
def LibroDeFacturas.agregadoDelTrimestre (c : Criterios) (p : ClaseDeProrrata) (l : LibroDeFacturas)
    (t : Trimestre) : AgregadoTrimestral :=
  (({} : AgregadoTrimestral).conFacturasEmitidas (l.emitidasDelTrimestre t)).conFacturasRecibidas c p
    (l.recibidasDelTrimestre t)

/-- Agregado del año entero, sin separar trimestres: sirve para comprobar que los cuatro trimestres
cuadran con el total del ejercicio. -/
def LibroDeFacturas.agregadoDelAnio (c : Criterios) (p : ClaseDeProrrata)
    (l : LibroDeFacturas) : AgregadoTrimestral :=
  (({} : AgregadoTrimestral).conFacturasEmitidas l.emitidas).conFacturasRecibidas c p l.recibidas

/-- [LIVA 104.Cuatro] Base que el libro aporta a un término de la prorrata general: la de las facturas del
año que comparten el derecho a deducir, neta de rectificativas. El art. 104.Cuatro manda computar la suma
de las contraprestaciones «determinadas según lo establecido en los artículos 78 y 79», y el art. 80
modifica esa base: como el asiento de la factura rectificada no se reescribe, la rectificativa tiene que
entrar con su signo o el porcentaje sale inflado por los dos lados de la fracción. -/
def LibroDeFacturas.importeDeLaProrrata (l : LibroDeFacturas) (conDerecho : Bool) : Saldo :=
  ((l.emitidas.filter (fun f => f.clase.originaDerechoADeducir == conDerecho)).map
    FacturaEmitida.importeALaProrrata).sum

/-- [LIVA 104.Dos] [LIVA 104.Cuatro] Operaciones del año que computan en la prorrata general, tomadas del
libro de facturas expedidas: una por cada término de la fracción —las que originan el derecho y las que no—,
con la base neta de rectificativas de cada grupo. -/
def LibroDeFacturas.operacionesDeLaProrrata (l : LibroDeFacturas) : List OperacionDeProrrata :=
  [{ conDerecho := true, importe := (l.importeDeLaProrrata true).toNat },
   { conDerecho := false, importe := (l.importeDeLaProrrata false).toNat }]

/-- [LIVA 104.Dos] [LIVA 105.Uno] Porcentaje de la prorrata general del año, con el redondeo por exceso
a la unidad superior del art. 104.Dos. -/
def LibroDeFacturas.porcentajeDeLaProrrataGeneral (l : LibroDeFacturas) : Nat :=
  LeyEspanola.IVA.DeduccionesYProrrata.porcentajeDeLaProrrataGeneral l.operacionesDeLaProrrata

/-- Libro de la prorrata con rectificativa: 1.000 € de operaciones con derecho y 500 € exentos, más una
rectificativa que disminuye en 400 € la base de la operación con derecho. -/
def libroDeLaProrrataConRectificativa : LibroDeFacturas :=
  { anio := 2026,
    emitidas := [{ numero := 1, trimestre := .cuarto, base := euros 1000, tipo := .general },
                 { numero := 2, trimestre := .cuarto, base := euros 500, clase := .exenta },
                 { numero := 3, trimestre := .cuarto, base := euros 400, tipo := .general,
                   rectificativa := some .disminucion }] }

/-- El mismo libro sin la rectificativa: la base que quedaba al dejar fuera las rectificativas. -/
def libroDeLaProrrataSinLaRectificativa : LibroDeFacturas :=
  { anio := 2026,
    emitidas := [{ numero := 1, trimestre := .cuarto, base := euros 1000, tipo := .general },
                 { numero := 2, trimestre := .cuarto, base := euros 500, clase := .exenta }] }

example : libroDeLaProrrataSinLaRectificativa.importeDeLaProrrata true = (euros 1000 : Saldo) := by decide
example : libroDeLaProrrataConRectificativa.importeDeLaProrrata true = (euros 600 : Saldo) := by decide
example : libroDeLaProrrataConRectificativa.importeDeLaProrrata false = (euros 500 : Saldo) := by decide
example : libroDeLaProrrataSinLaRectificativa.porcentajeDeLaProrrataGeneral = 67 := by decide
example : libroDeLaProrrataConRectificativa.porcentajeDeLaProrrataGeneral = 55 := by decide

/-- [LIVA 104.Cuatro] [LIVA 80.Uno] La rectificativa que disminuye entra en la base de la prorrata y la
baja: dejar fuera su asiento —como si la operación rectificada se hubiera reescrito— daba el 67 por ciento,
y la base que el art. 80 deja a la operación da el 55. -/
theorem la_rectificativa_de_disminucion_baja_la_prorrata :
    libroDeLaProrrataSinLaRectificativa.porcentajeDeLaProrrataGeneral = 67 ∧
      libroDeLaProrrataConRectificativa.porcentajeDeLaProrrataGeneral = 55 := by decide

/-! ## El resultado del modelo 303 -/

/-- [LIVA 99.Uno] [LIVA 99.Cinco] [LIVA 115.Uno] [LIVA 116.Uno] Resultado de la declaración-liquidación
del período. -/
inductive Resultado303 where
  /-- Cuota a ingresar. -/
  | aIngresar : Centimos → Resultado303
  /-- Saldo a favor que se compensa en las declaraciones posteriores ([LIVA 99.Cinco]). -/
  | aCompensar : Centimos → Resultado303
  /-- Saldo a favor que se solicita ([LIVA 115.Uno], [LIVA 116.Uno]). -/
  | aDevolver : Centimos → Resultado303
  /-- Ni cuota a ingresar ni saldo a favor. -/
  | sinCuota : Resultado303
  deriving Repr, DecidableEq

/-- [LIVA 99.Uno] [LIVA 99.Cinco] Datos de la liquidación del período: lo devengado, lo deducible, el
saldo que viene de períodos anteriores y la opción por la devolución. -/
structure Liquidacion303 where
  /-- Total de cuotas devengadas del período. -/
  devengadas : Centimos := 0
  /-- Total de cuotas deducibles del período, ya con los arts. 95 y 96 y la prorrata aplicados. -/
  deducibles : Centimos := 0
  /-- Saldo a compensar procedente de períodos anteriores que sigue en plazo ([LIVA 99.Cinco]). -/
  compensacionPendiente : Centimos := 0
  /-- ¿Ha optado el sujeto pasivo por la devolución al término de cada período ([LIVA 116.Uno])? -/
  optaPorLaDevolucion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 99.Uno] Cuota a compensar del período: lo devengado menos lo deducible, sin bajar de cero. -/
def Liquidacion303.cuotaACompensar (l : Liquidacion303) : Centimos :=
  l.devengadas - l.deducibles

/-- [LIVA 99.Cinco] Saldo a favor que genera el propio período: lo deducible menos lo devengado, sin
bajar de cero. -/
def Liquidacion303.saldoAFavorDelPeriodo (l : Liquidacion303) : Centimos :=
  l.deducibles - l.devengadas

/-- [LIVA 99.Cinco] Compensación que se aplica: el saldo pendiente, sin que pueda exceder de la cuota a
compensar del período. -/
def Liquidacion303.compensacionAplicada (l : Liquidacion303) : Centimos :=
  minCentimos l.compensacionPendiente l.cuotaACompensar

/-- [LIVA 99.Uno] Cuota a ingresar: lo que queda de la diferencia después de la compensación. -/
def Liquidacion303.cuotaAIngresar (l : Liquidacion303) : Centimos :=
  l.cuotaACompensar - l.compensacionAplicada

/-- [LIVA 99.Cinco] Saldo a favor que queda vivo al cerrar el período: el que no se ha compensado más el
que el período genera. -/
def Liquidacion303.saldoAFavorAcumulado (l : Liquidacion303) : Centimos :=
  (l.compensacionPendiente - l.compensacionAplicada) + l.saldoAFavorDelPeriodo

/-- [LIVA 99.Cinco] [LIVA 115.Uno] [LIVA 116.Uno] ¿Procede solicitar la devolución en este período? Hace
falta que el sujeto pasivo haya optado por ella —la vía del art. 116.Uno, que lleva aparejado el período
mensual ([RIVA 71.3.3.º])— o que, en la autoliquidación del último período del año, ejercite el derecho
del art. 115.Uno que el art. 30.1 del Reglamento reconoce a quien no está en el registro de devolución
mensual. -/
def procedeLaDevolucion (c : Criterios) (esElUltimoTrimestre : Bool) (l : Liquidacion303) : Bool :=
  l.optaPorLaDevolucion || (esElUltimoTrimestre && c.solicitaLaDevolucionEnElUltimoTrimestre)

/-- [LIVA 99.Uno] [LIVA 99.Cinco] [LIVA 116.Uno] Resultado de la declaración: a ingresar si queda cuota
después de compensar, a devolver o a compensar si queda saldo a favor, y sin cuota si no queda nada. -/
def Liquidacion303.resultado (c : Criterios) (esElUltimoTrimestre : Bool) (l : Liquidacion303) :
    Resultado303 :=
  if 0 < l.cuotaAIngresar then .aIngresar l.cuotaAIngresar
  else if l.saldoAFavorAcumulado = 0 then .sinCuota
  else if procedeLaDevolucion c esElUltimoTrimestre l then .aDevolver l.saldoAFavorAcumulado
  else .aCompensar l.saldoAFavorAcumulado

/-- [LIVA 99.Cinco] Saldo que se traslada al período siguiente: el acumulado, que es cero cuando se ha
solicitado la devolución, porque entonces no cabe compensarlo después. -/
def Liquidacion303.saldoQueSeTraslada (c : Criterios) (esElUltimoTrimestre : Bool)
    (l : Liquidacion303) : Centimos :=
  if procedeLaDevolucion c esElUltimoTrimestre l then 0 else l.saldoAFavorAcumulado

/-- [LIVA 99.Uno] Liquidación del período a partir del agregado del trimestre. -/
def AgregadoTrimestral.liquidacion (a : AgregadoTrimestral) (compensacionPendiente : Centimos)
    (optaPorLaDevolucion : Bool) : Liquidacion303 :=
  { devengadas := a.totalCuotasDevengadas.toNat
    deducibles := a.totalCuotasDeducibles.toNat
    compensacionPendiente := compensacionPendiente
    optaPorLaDevolucion := optaPorLaDevolucion }

/-- [RIVA 71.3] [RIVA 71.4] Cierre del trimestre: agregado del libro, compensación pendiente y resultado
del modelo. -/
def LibroDeFacturas.liquidacionDelTrimestre (c : Criterios) (p : ClaseDeProrrata) (l : LibroDeFacturas)
    (t : Trimestre) (compensacionPendiente : Centimos) (optaPorLaDevolucion : Bool) : Liquidacion303 :=
  (l.agregadoDelTrimestre c p t).liquidacion compensacionPendiente optaPorLaDevolucion

example : ({ devengadas := euros 420, deducibles := euros 100 } : Liquidacion303).cuotaACompensar =
    euros 320 := by decide
example : ({ devengadas := euros 100, deducibles := euros 420 } : Liquidacion303).cuotaACompensar =
    0 := by decide
example : ({ devengadas := euros 100, deducibles := euros 420 } : Liquidacion303).saldoAFavorDelPeriodo =
    euros 320 := by decide
example : ({ devengadas := euros 420, deducibles := euros 100, compensacionPendiente := euros 50 } :
    Liquidacion303).compensacionAplicada = euros 50 := by decide
example : ({ devengadas := euros 420, deducibles := euros 100, compensacionPendiente := euros 500 } :
    Liquidacion303).compensacionAplicada = euros 320 := by decide
example : ({ devengadas := euros 420, deducibles := euros 100, compensacionPendiente := euros 500 } :
    Liquidacion303).cuotaAIngresar = 0 := by decide
example : ({ devengadas := euros 420, deducibles := euros 100, compensacionPendiente := euros 500 } :
    Liquidacion303).saldoAFavorAcumulado = euros 180 := by decide
example : ({ devengadas := euros 420, deducibles := euros 100, compensacionPendiente := euros 50 } :
    Liquidacion303).resultado {} false = .aIngresar (euros 270) := by decide
example : ({ devengadas := euros 100, deducibles := euros 420 } :
    Liquidacion303).resultado {} false = .aCompensar (euros 320) := by decide
example : ({ devengadas := euros 100, deducibles := euros 420, optaPorLaDevolucion := true } :
    Liquidacion303).resultado {} false = .aDevolver (euros 320) := by decide
example : ({ devengadas := euros 100, deducibles := euros 420 } : Liquidacion303).resultado
    { solicitaLaDevolucionEnElUltimoTrimestre := true } true = .aDevolver (euros 320) := by decide
example : ({ devengadas := euros 100, deducibles := euros 420 } : Liquidacion303).resultado
    { solicitaLaDevolucionEnElUltimoTrimestre := true } false = .aCompensar (euros 320) := by decide
example : ({ devengadas := euros 300, deducibles := euros 300 } : Liquidacion303).resultado {} false =
    .sinCuota := by decide

/-- [LIVA 99.Uno] La compensación del período nunca excede del saldo que se arrastraba. -/
theorem la_compensacion_no_supera_lo_pendiente (l : Liquidacion303) :
    l.compensacionAplicada ≤ l.compensacionPendiente := by
  unfold Liquidacion303.compensacionAplicada
  exact minCentimos_le_izquierda _ _

/-- [LIVA 99.Cinco] Ni de la cuota a compensar del período: no se compensa lo que no hay que ingresar. -/
theorem la_compensacion_no_supera_la_cuota (l : Liquidacion303) :
    l.compensacionAplicada ≤ l.cuotaACompensar := by
  unfold Liquidacion303.compensacionAplicada
  exact minCentimos_le_derecha _ _

/-- [LIVA 99.Cinco] Sin saldo pendiente no hay nada que compensar. -/
theorem sin_saldo_pendiente_no_hay_compensacion (l : Liquidacion303)
    (h : l.compensacionPendiente = 0) : l.compensacionAplicada = 0 := by
  unfold Liquidacion303.compensacionAplicada
  rw [h]
  exact Nat.zero_min _

/-- [LIVA 99.Uno] Cuadre de la cuota a ingresar: la compensación aplicada más lo que se ingresa es
exactamente la diferencia del período. -/
theorem lo_compensado_y_lo_ingresado_cuadran (l : Liquidacion303) :
    l.compensacionAplicada + l.cuotaAIngresar = l.cuotaACompensar := by
  unfold Liquidacion303.cuotaAIngresar
  rw [Nat.add_comm]
  exact Nat.sub_add_cancel (la_compensacion_no_supera_la_cuota l)

/-- [LIVA 99.Cinco] Cuadre del saldo que se arrastra: lo compensado más lo que queda vivo es el saldo que
venía más lo que el período genera. -/
theorem lo_compensado_y_lo_vivo_cuadran (l : Liquidacion303) :
    l.compensacionAplicada + l.saldoAFavorAcumulado =
      l.compensacionPendiente + l.saldoAFavorDelPeriodo := by
  have h := Nat.sub_add_cancel (la_compensacion_no_supera_lo_pendiente l)
  unfold Liquidacion303.saldoAFavorAcumulado
  calc
    l.compensacionAplicada + (l.compensacionPendiente - l.compensacionAplicada +
        l.saldoAFavorDelPeriodo)
        = l.compensacionPendiente - l.compensacionAplicada + l.compensacionAplicada +
            l.saldoAFavorDelPeriodo := by ac_rfl
    _ = l.compensacionPendiente + l.saldoAFavorDelPeriodo := by rw [h]

/-- [LIVA 99.Cinco] [LIVA 116.Uno] Cuando se solicita la devolución no se traslada saldo: el art. 99.Cinco
prohíbe compensar después lo que se ha pedido que se devuelva. -/
theorem pedir_la_devolucion_cierra_la_compensacion (c : Criterios) (u : Bool) (l : Liquidacion303)
    (h : procedeLaDevolucion c u l = true) : l.saldoQueSeTraslada c u = 0 := by
  simp [Liquidacion303.saldoQueSeTraslada, h]

/-- [LIVA 115.Uno] [LIVA 116.Uno] Sin la opción del art. 116.Uno y fuera del último período del año no se
devuelve nada: el saldo se compensa, que es la regla del art. 99.Cinco. -/
theorem sin_opcion_no_hay_devolucion (c : Criterios) (l : Liquidacion303)
    (h1 : l.optaPorLaDevolucion = false) (h2 : c.solicitaLaDevolucionEnElUltimoTrimestre = false) :
    procedeLaDevolucion c false l = false := by
  simp [procedeLaDevolucion, h1, h2]

/-- [LIVA 116.Uno] Pero basta la opción —el período mensual que la acompaña— para que proceda en cualquier
período del año, también en el primero. -/
theorem con_opcion_procede_en_cualquier_trimestre (c : Criterios) (u : Bool) (l : Liquidacion303)
    (h : l.optaPorLaDevolucion = true) : procedeLaDevolucion c u l = true := by
  simp [procedeLaDevolucion, h]

/-- [LIVA 99.Uno] Un período sin cuotas devengadas ni deducibles no da ni cuota a ingresar ni saldo a
favor: el modelo sale a cero. -/
theorem sin_cuotas_el_modelo_sale_a_cero (c : Criterios) (u : Bool) :
    (({} : Liquidacion303)).resultado c u = .sinCuota := by
  simp [Liquidacion303.resultado, Liquidacion303.cuotaAIngresar, Liquidacion303.cuotaACompensar,
    Liquidacion303.compensacionAplicada, Liquidacion303.saldoAFavorAcumulado,
    Liquidacion303.saldoAFavorDelPeriodo, minCentimos]

/-- [LIVA 99.Cinco] El saldo vivo nunca supera la suma de lo que se arrastraba y lo que el período
genera: la compensación sólo puede reducirlo. -/
theorem el_saldo_vivo_no_supera_lo_que_entra (l : Liquidacion303) :
    l.saldoAFavorAcumulado ≤ l.compensacionPendiente + l.saldoAFavorDelPeriodo := by
  unfold Liquidacion303.saldoAFavorAcumulado
  exact Nat.add_le_add_right (Nat.sub_le _ _) _

/-- [LIVA 99.Uno] Y compensar nunca aumenta lo que hay que ingresar: la cuota a ingresar no supera la
diferencia del período. -/
theorem la_compensacion_no_aumenta_lo_que_se_ingresa (l : Liquidacion303) :
    l.cuotaAIngresar ≤ l.cuotaACompensar := by
  unfold Liquidacion303.cuotaAIngresar
  exact Nat.sub_le _ _

/-- [LIVA 99.Cinco] Y cuando el saldo pendiente cabe entero, se consume entero. -/
theorem el_saldo_que_cabe_se_consume_entero (l : Liquidacion303)
    (h : l.compensacionPendiente ≤ l.cuotaACompensar) :
    l.compensacionAplicada = l.compensacionPendiente := by
  unfold Liquidacion303.compensacionAplicada
  exact Nat.min_eq_left h

/-! ## Las regularizaciones del último período del año -/

/-- [LIVA 105.Cuatro] [LIVA 107.Siete] Cierra el año: la regularización de la prorrata provisional y la de
los bienes de inversión se practican en la declaración del último período del año natural. Un importe
positivo es un ingreso —se dedujo de más— y minora las cuotas deducibles; uno negativo es una deducción
complementaria y las aumenta. -/
def Liquidacion303.conRegularizacionDelAnio (l : Liquidacion303) (regularizacionDeLaProrrata
    regularizacionDeBienesDeInversion : Saldo) : Liquidacion303 :=
  let nuevasDeducibles : Saldo :=
    (l.deducibles : Saldo) - regularizacionDeLaProrrata - regularizacionDeBienesDeInversion
  { l with deducibles := nuevasDeducibles.toNat }

example : (({ devengadas := euros 1680, deducibles := euros 800 } : Liquidacion303)
    |>.conRegularizacionDelAnio (euros 200) (euros 200)).deducibles = euros 400 := by decide
example : (({ devengadas := euros 1000, deducibles := euros 800 } : Liquidacion303)
    |>.conRegularizacionDelAnio (-euros 100) 0).deducibles = euros 900 := by decide

/-- [LIVA 105.Cuatro] [LIVA 107.Siete] Sin nada que regularizar no cambia nada: las regularizaciones sólo
muerden cuando hay una diferencia que corregir. -/
theorem sin_regularizacion_no_cambia_lo_deducible (l : Liquidacion303) :
    (l.conRegularizacionDelAnio 0 0).deducibles = l.deducibles := by
  unfold Liquidacion303.conRegularizacionDelAnio
  simp

/-- [LIVA 107.Siete] La regularización del último período no toca lo devengado: corrige las cuotas
deducibles, no las repercutidas. -/
theorem la_regularizacion_no_toca_lo_devengado (l : Liquidacion303) (r1 r2 : Saldo) :
    (l.conRegularizacionDelAnio r1 r2).devengadas = l.devengadas := by
  unfold Liquidacion303.conRegularizacionDelAnio
  simp

/-! ## Los cuadres del agregado -/

/-- [LIVA 99.Uno] El devengado del trimestre es exactamente la suma de las cuotas de cada tipo más la
autoliquidada por adquisiciones intracomunitarias: el orden de la suma no cambia el total y no hay cuota
que se pierda o se cuente dos veces. -/
theorem el_devengado_es_la_suma_de_las_cuotas (a : AgregadoTrimestral) :
    a.totalCuotasDevengadas =
      a.cuotaDevengadaPorAdquisicionesIntracomunitarias + a.cuotaAlCero + a.cuotaAl4 +
        a.cuotaAl10 + a.cuotaAl21 := by
  unfold AgregadoTrimestral.totalCuotasDevengadas
  ac_rfl

/-- [LIVA 99.Uno] El deducible del trimestre es la suma de las cuatro clases del libro de recibidas. -/
theorem lo_deducible_es_la_suma_por_clases (a : AgregadoTrimestral) :
    a.totalCuotasDeducibles =
      a.cuotasDeduciblesDeAdquisicionesIntracomunitarias + a.cuotasDeduciblesPorImportaciones +
        a.cuotasDeduciblesDeBienesDeInversion + a.cuotasDeduciblesCorrientes := by
  unfold AgregadoTrimestral.totalCuotasDeducibles
  ac_rfl

/-- Lo facturado en el trimestre se reparte entero entre las operaciones con cuota y las que no la llevan:
la base de una entrega intracomunitaria no se pierde ni se suma dos veces. -/
theorem la_base_facturada_se_reparte_sin_sobras (a : AgregadoTrimestral) :
    a.totalFacturado =
      a.baseExenta + a.baseDeEntregasIntracomunitarias + a.baseDeExportaciones +
        a.baseConInversionDelSujetoPasivo + a.baseAl21 + a.baseAl10 + a.baseAl4 + a.baseAlCero := by
  unfold AgregadoTrimestral.totalFacturado AgregadoTrimestral.totalBasesConCuota
    AgregadoTrimestral.totalBasesSinCuota
  ac_rfl

/-- [LIVA 99.Uno] Al tipo del cero por ciento no se devenga nada: la base entra en el libro pero la cuota
es cero. -/
theorem el_tipo_cero_no_devenga (base : Centimos) : cuota base .cero = 0 := by
  unfold cuota aplicarPB TipoImpositivo.pb
  simp

/-! ## Escenarios y comprobaciones del modelo

El libro de un autónomo del primer trimestre de 2026: tres facturas interiores a los tres tipos, una
entrega intracomunitaria, una exportación, un arrendamiento exento, una operación con inversión del sujeto
pasivo y una rectificativa que disminuye; y seis facturas recibidas, una por clase, con un gasto excluido.
-/

/-- Facturas expedidas del primer trimestre. -/
def emitidasDelPrimerTrimestre : List FacturaEmitida :=
  [{ numero := 1, trimestre := .primero, base := euros 1000, tipo := .general },
   { numero := 2, trimestre := .primero, base := euros 500, tipo := .reducido },
   { numero := 3, trimestre := .primero, base := euros 200, tipo := .superreducido },
   { numero := 4, trimestre := .primero, base := euros 3000, clase := .entregaIntracomunitaria },
   { numero := 5, trimestre := .primero, base := euros 1000, clase := .exportacion },
   { numero := 6, trimestre := .primero, base := euros 800, clase := .exenta },
   { numero := 7, trimestre := .primero, base := euros 400, clase := .inversionDelSujetoPasivo },
   { numero := 8, trimestre := .primero, base := euros 100, tipo := .general,
     rectificativa := some .disminucion }]

/-- Facturas recibidas del primer trimestre. -/
def recibidasDelPrimerTrimestre : List FacturaRecibida :=
  [{ numeroDeRecepcion := 1, trimestre := .primero, base := euros 200, cuotaSoportada := euros 42 },
   { numeroDeRecepcion := 2, trimestre := .primero, base := euros 100, cuotaSoportada := euros 21,
     porcentajeDeAfectacion := 50 },
   { numeroDeRecepcion := 3, trimestre := .primero, base := euros 2000, cuotaSoportada := euros 420,
     clase := .bienDeInversion },
   { numeroDeRecepcion := 4, trimestre := .primero, base := euros 1000, cuotaSoportada := euros 210,
     clase := .importacion },
   { numeroDeRecepcion := 5, trimestre := .primero, base := euros 500, cuotaSoportada := euros 105,
     clase := .adquisicionIntracomunitaria },
   { numeroDeRecepcion := 6, trimestre := .primero, base := euros 100, cuotaSoportada := euros 21,
     excluidaPorElArt96 := true }]

/-- Libro del primer trimestre de 2026. -/
def libroDelPrimerTrimestre : LibroDeFacturas :=
  { anio := 2026, emitidas := emitidasDelPrimerTrimestre,
    recibidas := recibidasDelPrimerTrimestre }

/-- Agregado del primer trimestre, sin prorrata. -/
def primerTrimestre : AgregadoTrimestral :=
  libroDelPrimerTrimestre.agregadoDelTrimestre {} .noProcede .primero

example : primerTrimestre.baseAl21 = euros 900 := by decide
example : primerTrimestre.cuotaAl21 = euros 189 := by decide
example : primerTrimestre.baseAl10 = euros 500 := by decide
example : primerTrimestre.cuotaAl10 = euros 50 := by decide
example : primerTrimestre.baseAl4 = euros 200 := by decide
example : primerTrimestre.cuotaAl4 = euros 8 := by decide
example : primerTrimestre.baseAlCero = 0 := by decide
example : primerTrimestre.baseExenta = euros 800 := by decide
example : primerTrimestre.baseDeEntregasIntracomunitarias = euros 3000 := by decide
example : primerTrimestre.baseDeExportaciones = euros 1000 := by decide
example : primerTrimestre.baseConInversionDelSujetoPasivo = euros 400 := by decide
example : primerTrimestre.totalBasesConCuota = euros 1600 := by decide
example : primerTrimestre.totalBasesSinCuota = euros 5200 := by decide
example : primerTrimestre.totalFacturado = euros 6800 := by decide
example : primerTrimestre.cuotasDeduciblesCorrientes = euros 52 + 50 := by decide
example : primerTrimestre.cuotasDeduciblesDeBienesDeInversion = euros 420 := by decide
example : primerTrimestre.cuotasDeduciblesPorImportaciones = euros 210 := by decide
example : primerTrimestre.cuotasDeduciblesDeAdquisicionesIntracomunitarias = euros 105 := by decide
example : primerTrimestre.totalCuotasDevengadas = euros 352 := by decide
example : primerTrimestre.totalCuotasDeducibles = euros 787 + 50 := by decide

/-- El cierre del primer trimestre. -/
def liquidacionDelPrimerTrimestre : Liquidacion303 :=
  libroDelPrimerTrimestre.liquidacionDelTrimestre {} .noProcede .primero 0 false

example : liquidacionDelPrimerTrimestre.devengadas = euros 352 := by decide
example : liquidacionDelPrimerTrimestre.deducibles = euros 787 + 50 := by decide
example : liquidacionDelPrimerTrimestre.cuotaACompensar = 0 := by decide
example : liquidacionDelPrimerTrimestre.saldoAFavorDelPeriodo = euros 435 + 50 := by decide
example : liquidacionDelPrimerTrimestre.compensacionAplicada = 0 := by decide
example : liquidacionDelPrimerTrimestre.cuotaAIngresar = 0 := by decide
example : liquidacionDelPrimerTrimestre.saldoAFavorAcumulado = euros 435 + 50 := by decide

/-- [LIVA 99.Cinco] El primer trimestre del autónomo deja 435,50 € a compensar: no se ingresa nada y el
saldo se arrastra al período siguiente. -/
theorem el_primer_trimestre_deja_saldo_a_compensar :
    liquidacionDelPrimerTrimestre.resultado {} false = .aCompensar 43550 := by decide

/-- Libro del segundo trimestre: una factura y un gasto, con el saldo del primero pendiente. -/
def libroDelSegundoTrimestre : LibroDeFacturas :=
  { anio := 2026,
    emitidas := [{ numero := 9, trimestre := .segundo, base := euros 2000, tipo := .general }],
    recibidas := [{ numeroDeRecepcion := 7, trimestre := .segundo, base := euros 1000,
                    cuotaSoportada := euros 100 }] }

/-- El cierre del segundo trimestre, con 435,50 € pendientes del primero. -/
def liquidacionDelSegundoTrimestre : Liquidacion303 :=
  libroDelSegundoTrimestre.liquidacionDelTrimestre {} .noProcede .segundo 43550 false

example : liquidacionDelSegundoTrimestre.devengadas = euros 420 := by decide
example : liquidacionDelSegundoTrimestre.deducibles = euros 100 := by decide
example : liquidacionDelSegundoTrimestre.cuotaACompensar = euros 320 := by decide
example : liquidacionDelSegundoTrimestre.compensacionAplicada = euros 320 := by decide
example : liquidacionDelSegundoTrimestre.cuotaAIngresar = 0 := by decide
example : liquidacionDelSegundoTrimestre.saldoAFavorAcumulado = euros 115 + 50 := by decide

/-- [LIVA 99.Cinco] El saldo del primer trimestre absorbe entero la cuota del segundo y queda el resto vivo:
el autónomo no ingresa nada y arrastra 115,50 €. -/
theorem el_segundo_trimestre_consume_el_saldo_sin_ingresar :
    liquidacionDelSegundoTrimestre.resultado {} false = .aCompensar 11550 := by decide

/-- Libro del tercer trimestre: la cuota ya supera el saldo que se arrastra. -/
def libroDelTercerTrimestre : LibroDeFacturas :=
  { anio := 2026,
    emitidas := [{ numero := 10, trimestre := .tercero, base := euros 5000, tipo := .general }],
    recibidas := [{ numeroDeRecepcion := 8, trimestre := .tercero, base := euros 5000,
                    cuotaSoportada := euros 500 }] }

/-- El cierre del tercer trimestre, con 115,50 € pendientes. -/
def liquidacionDelTercerTrimestre : Liquidacion303 :=
  libroDelTercerTrimestre.liquidacionDelTrimestre {} .noProcede .tercero 11550 false

example : liquidacionDelTercerTrimestre.cuotaACompensar = euros 550 := by decide
example : liquidacionDelTercerTrimestre.compensacionAplicada = euros 115 + 50 := by decide
example : liquidacionDelTercerTrimestre.cuotaAIngresar = euros 434 + 50 := by decide

/-- [LIVA 99.Cinco] Agotado el saldo, el tercer trimestre sí se ingresa: 434,50 €, que es la diferencia de
550 € menos los 115,50 € que quedaban. -/
theorem el_tercer_trimestre_ingresa_lo_que_queda :
    liquidacionDelTercerTrimestre.resultado {} false = .aIngresar 43450 := by decide

/-- [LIVA 99.Uno] Los tres trimestres enlazan sin huecos: lo que deja uno es lo que consume el siguiente, y
el tercero ya ingresa porque el saldo se ha agotado. -/
theorem las_tres_liquidaciones_cuadran_entre_si :
    liquidacionDelPrimerTrimestre.saldoAFavorAcumulado =
        liquidacionDelSegundoTrimestre.compensacionPendiente ∧
      liquidacionDelSegundoTrimestre.saldoAFavorAcumulado =
        liquidacionDelTercerTrimestre.compensacionPendiente ∧
      liquidacionDelTercerTrimestre.cuotaAIngresar +
          liquidacionDelTercerTrimestre.compensacionAplicada =
        liquidacionDelTercerTrimestre.cuotaACompensar := by decide

/-- Libro con prorrata: 8.000 € de operaciones con derecho y 2.000 € exentas, todo en el cuarto trimestre. -/
def libroConProrrata : LibroDeFacturas :=
  { anio := 2026,
    emitidas := [{ numero := 1, trimestre := .cuarto, base := euros 8000, tipo := .general },
                 { numero := 2, trimestre := .cuarto, base := euros 2000, clase := .exenta }],
    recibidas := [{ numeroDeRecepcion := 1, trimestre := .cuarto, base := euros 1000,
                    cuotaSoportada := euros 1000 }] }

/-- El libro con prorrata, cerrado en el cuarto trimestre con la prorrata general del 80 por ciento. -/
def cuartoTrimestreConProrrata : AgregadoTrimestral :=
  libroConProrrata.agregadoDelTrimestre {} (.general 80) .cuarto

/-- La liquidación del cuarto trimestre con la prorrata general del 80 por ciento. -/
def liquidacionCuartoTrimestre : Liquidacion303 :=
  libroConProrrata.liquidacionDelTrimestre {} (.general 80) .cuarto 0 false

example : libroConProrrata.porcentajeDeLaProrrataGeneral = 80 := by decide
example : cuartoTrimestreConProrrata.cuotasDeduciblesCorrientes = euros 800 := by decide
example : cuartoTrimestreConProrrata.totalCuotasDevengadas = euros 1680 := by decide
example : cuartoTrimestreConProrrata.baseExenta = euros 2000 := by decide

/-- [LIVA 104.Dos] [LIVA 105.Seis] La prorrata del 80 por ciento reduce a 800 € los 1.000 € de cuota
soportada: los 200 € que corresponden a las operaciones exentas no se deducen. -/
theorem la_prorrata_del_ochenta_recorta_la_cuota :
    cuartoTrimestreConProrrata.cuotasDeduciblesCorrientes = euros 800 ∧
      libroConProrrata.porcentajeDeLaProrrataGeneral = 80 := by decide

/-- Libro con la misma cuota soportada bajo prorrata especial, con el bien afecto sólo en parte. -/
def libroConProrrataEspecial : LibroDeFacturas :=
  { anio := 2026,
    emitidas := [{ numero := 1, trimestre := .cuarto, base := euros 8000, tipo := .general },
                 { numero := 2, trimestre := .cuarto, base := euros 2000, clase := .exenta }],
    recibidas := [{ numeroDeRecepcion := 1, trimestre := .cuarto, base := euros 1000,
                    cuotaSoportada := euros 1000, porcentajeDeAfectacion := 50 }] }

/-- Agregado del cuarto trimestre con prorrata especial del 30 por ciento. -/
def agregadoConProrrataEspecial (c : Criterios) : AgregadoTrimestral :=
  libroConProrrataEspecial.agregadoDelTrimestre c (.especial 30) .cuarto

example : (agregadoConProrrataEspecial {}).cuotasDeduciblesCorrientes = euros 150 := by decide
example : (agregadoConProrrataEspecial
    { laAfectacionDel95SeAplicaEnLaEspecial := false }).cuotasDeduciblesCorrientes = euros 300 := by
  decide

/-- [LIVA 106.Dos] El grado de afectación del art. 95 muerde también en la prorrata especial: con el bien
afecto al 50 por ciento, la deducción baja de 300 € a 150 €. -/
theorem la_afectacion_del_95_muerde_en_la_especial :
    (agregadoConProrrataEspecial
        { laAfectacionDel95SeAplicaEnLaEspecial := false }).cuotasDeduciblesCorrientes = euros 300 ∧
      (agregadoConProrrataEspecial {}).cuotasDeduciblesCorrientes = euros 150 := by decide

/-- Libro con una sola adquisición intracomunitaria. -/
def libroSoloConAdquisicionIntracomunitaria : LibroDeFacturas :=
  { anio := 2026,
    emitidas := [],
    recibidas := [{ numeroDeRecepcion := 1, trimestre := .primero, base := euros 1000,
                    cuotaSoportada := euros 210, clase := .adquisicionIntracomunitaria }] }

/-- El agregado del período con la sola adquisición intracomunitaria. -/
def agregadoIntracomunitario : AgregadoTrimestral :=
  libroSoloConAdquisicionIntracomunitaria.agregadoDelTrimestre {} .noProcede .primero

/-- La liquidación del período con la sola adquisición intracomunitaria. -/
def liquidacionIntracomunitaria : Liquidacion303 :=
  libroSoloConAdquisicionIntracomunitaria.liquidacionDelTrimestre {} .noProcede .primero 0 false

example : agregadoIntracomunitario.totalCuotasDevengadas = euros 210 := by decide
example : agregadoIntracomunitario.totalCuotasDeducibles = euros 210 := by decide

/-- [LIVA 15.Uno] [LIVA 85] Una adquisición intracomunitaria de la que se deduce todo se neutraliza: la
cuota se devenga y se deduce en el mismo período y el modelo sale a cero. -/
theorem la_adquisicion_intracomunitaria_deducible_se_neutraliza :
    agregadoIntracomunitario.totalCuotasDevengadas = agregadoIntracomunitario.totalCuotasDeducibles ∧
      liquidacionIntracomunitaria.resultado {} false = .sinCuota := by decide

/-- Libro con una entrega interior y una importación. -/
def libroSoloConImportacion : LibroDeFacturas :=
  { anio := 2026,
    emitidas := [{ numero := 1, trimestre := .primero, base := euros 1000, tipo := .general }],
    recibidas := [{ numeroDeRecepcion := 1, trimestre := .primero, base := euros 1000,
                    cuotaSoportada := euros 210, clase := .importacion }] }

/-- El agregado del período con la entrega y la importación. -/
def agregadoConImportacion : AgregadoTrimestral :=
  libroSoloConImportacion.agregadoDelTrimestre {} .noProcede .primero

example : agregadoConImportacion.totalCuotasDevengadas = euros 210 := by decide
example : agregadoConImportacion.totalCuotasDeducibles = euros 210 := by decide
example : agregadoConImportacion.cuotaDevengadaPorAdquisicionesIntracomunitarias = 0 := by decide

/-- [LIVA 167.Dos] La importación no devenga nada en la autoliquidación: la única cuota devengada del libro
es la de la entrega interior, y la importación sólo aparece como cuota deducible. -/
theorem la_importacion_no_devenga_en_la_autoliquidacion :
    agregadoConImportacion.cuotaDevengadaPorAdquisicionesIntracomunitarias = 0 ∧
      agregadoConImportacion.cuotasDeduciblesPorImportaciones = euros 210 := by decide

/-- Un libro vacío, para el período sin operaciones. -/
def libroVacio : LibroDeFacturas := { anio := 2026 }

example : libroVacio.agregadoDelTrimestre {} .noProcede .primero = {} := by decide
example : (libroVacio.liquidacionDelTrimestre {} .noProcede .primero 0 false).resultado {} false =
    .sinCuota := by decide

/-- [RIVA 71.3] Los cuatro trimestres del libro suman el año entero: no hay factura que se impute a dos
trimestres ni que se quede sin imputar. -/
theorem los_cuatro_trimestres_suman_el_anio :
    (trimestresDelAnio.map (fun t =>
        (libroDelPrimerTrimestre.agregadoDelTrimestre {} .noProcede t).totalCuotasDevengadas)).sum =
      (libroDelPrimerTrimestre.agregadoDelAnio {} .noProcede).totalCuotasDevengadas := by decide

/-- Libro del cuarto trimestre en que el saldo sale a favor: la operación del período está exenta y la única
cuota soportada es la del gasto corriente. -/
def libroDelCuartoTrimestreConSaldoAFavor : LibroDeFacturas :=
  { anio := 2026,
    emitidas := [{ numero := 11, trimestre := .cuarto, base := euros 4000, clase := .exenta }],
    recibidas := [{ numeroDeRecepcion := 9, trimestre := .cuarto, base := euros 1000,
                    cuotaSoportada := euros 210 }] }

/-- El cierre del cuarto trimestre, con 210 € a favor. -/
def liquidacionDelCuartoTrimestreConSaldoAFavor : Liquidacion303 :=
  libroDelCuartoTrimestreConSaldoAFavor.liquidacionDelTrimestre {} .noProcede .cuarto 0 false

example : liquidacionDelCuartoTrimestreConSaldoAFavor.devengadas = 0 := by decide
example : liquidacionDelCuartoTrimestreConSaldoAFavor.deducibles = euros 210 := by decide
example : liquidacionDelCuartoTrimestreConSaldoAFavor.saldoAFavorAcumulado = euros 210 := by decide

/-- [LIVA 99.Cinco] [LIVA 115.Uno] [RIVA 30.1] El autónomo trimestral compensa por defecto —la regla del
art. 99.Cinco— en cualquier trimestre, y el que no es el último del año no abre la devolución ni aunque
ejercite la opción del art. 115.Uno: el derecho del 115.Uno se ejercita en la autoliquidación del último
período. -/
theorem el_trimestral_compensa_por_defecto :
    liquidacionDelPrimerTrimestre.resultado {} Trimestre.primero.esElUltimoDelAnio = .aCompensar 43550 ∧
      liquidacionDelPrimerTrimestre.resultado
          { solicitaLaDevolucionEnElUltimoTrimestre := true }
          Trimestre.primero.esElUltimoDelAnio = .aCompensar 43550 := by decide

/-- [LIVA 115.Uno] [RIVA 30.1] En el cuarto trimestre, que sí es el último período del año, el saldo a
favor se compensa mientras no se ejercite la opción y se solicita cuando se ejercita: las dos salidas son
legales y las separa la elección del sujeto pasivo, no una duda sobre el alcance del art. 115.Uno. -/
theorem el_ultimo_trimestre_admite_la_devolucion :
    liquidacionDelCuartoTrimestreConSaldoAFavor.resultado {}
          Trimestre.cuarto.esElUltimoDelAnio = .aCompensar 21000 ∧
      liquidacionDelCuartoTrimestreConSaldoAFavor.resultado
          { solicitaLaDevolucionEnElUltimoTrimestre := true }
          Trimestre.cuarto.esElUltimoDelAnio = .aDevolver 21000 := by decide

/-- [LIVA 116.Uno] Quien opta por la devolución la obtiene en el período en que le sale saldo a favor,
también en el primero: el período mensual que la opción lleva consigo no espera al cierre del año. -/
theorem el_redeme_cobra_el_saldo_en_el_trimestre :
    (libroDelPrimerTrimestre.liquidacionDelTrimestre {} .noProcede .primero 0 true).resultado {}
        Trimestre.primero.esElUltimoDelAnio =
      .aDevolver 43550 := by decide

/-- El libro del año que cierra: la actividad corriente del cuarto trimestre —8.000 € al veintiuno y 2.000 €
exentos, con 1.000 € de cuota soportada— y, además, un bien de inversión mueble de 10.000 € de cuota
deducido al 50 por ciento por su grado de afectación, que es el que luego regulariza. -/
def libroDelCierreDelAnio : LibroDeFacturas :=
  { anio := 2026,
    emitidas := [{ numero := 1, trimestre := .cuarto, base := euros 8000, tipo := .general },
                 { numero := 2, trimestre := .cuarto, base := euros 2000, clase := .exenta }],
    recibidas := [{ numeroDeRecepcion := 1, trimestre := .cuarto, base := euros 1000,
                    cuotaSoportada := euros 1000 },
                  { numeroDeRecepcion := 2, trimestre := .cuarto, base := euros 50000,
                    cuotaSoportada := euros 10000, clase := .bienDeInversion,
                    porcentajeDeAfectacion := 50 }] }

/-- El cuarto trimestre del cierre, liquidado con la prorrata provisional que se venía aplicando durante el
año: el 100 por ciento del año precedente ([LIVA 105.Uno]). -/
def liquidacionDelCuartoTrimestreProvisional : Liquidacion303 :=
  libroDelCierreDelAnio.liquidacionDelTrimestre {} (.general 100) .cuarto 0 false

/-- [LIVA 105.Cuatro] [LIVA 107.Siete] El cierre del año: la prorrata definitiva del 80 por ciento se
regulariza contra el 100 provisional, y el bien de inversión, del 50 al 40 por ciento. -/
def liquidacionDelCierreDelAnio : Liquidacion303 :=
  (libroDelCierreDelAnio.liquidacionDelTrimestre {} (.general 100) .cuarto 0 false).conRegularizacionDelAnio
    (regularizacionDeLaProrrata (euros 1000) 100 80) (regularizacionConSigno .mueble (euros 10000) 50 40)

example : libroDelCierreDelAnio.porcentajeDeLaProrrataGeneral = 80 := by decide
example : regularizacionDeLaProrrata (euros 1000) 100 80 = euros 200 := by decide
example : regularizacionConSigno .mueble (euros 10000) 50 40 = euros 200 := by decide
example : liquidacionCuartoTrimestre.devengadas = euros 1680 := by decide
example : liquidacionCuartoTrimestre.deducibles = euros 800 := by decide
example : liquidacionCuartoTrimestre.cuotaAIngresar = euros 1680 - euros 800 := by decide
example : liquidacionDelCuartoTrimestreProvisional.devengadas = euros 1680 := by decide
example : liquidacionDelCuartoTrimestreProvisional.deducibles = euros 6000 := by decide
example : liquidacionDelCierreDelAnio.deducibles = euros 5600 := by decide
example : (liquidacionDelCuartoTrimestreProvisional.conRegularizacionDelAnio
    (regularizacionDeLaProrrata (euros 1000) 100 80) 0).deducibles = euros 5800 := by decide

/-- [LIVA 105.Cuatro] [LIVA 107.Siete] Las dos regularizaciones del año restan de lo deducible del último
período: de los 6.000 € deducidos al 100 provisional y al 50 de afectación quedan 5.600 €, 400 € menos, que
es la suma de las dos cuantías. -/
theorem las_regularizaciones_restan_de_la_deduccion_del_ultimo_trimestre :
    liquidacionDelCierreDelAnio.deducibles = euros 5600 ∧
      liquidacionDelCierreDelAnio.deducibles + euros 400 =
        liquidacionDelCuartoTrimestreProvisional.deducibles := by decide

/-- [LIVA 105.Cuatro] La regularización de la prorrata se practica contra el provisional que el escenario sí
aplicó y deja la cuota corriente donde la deja la prorrata definitiva: 1.000 € deducidos al 100 y
regularizados al 80 son los mismos 800 € que aplicar el 80 directamente. Regularizar sobre una liquidación
ya practicada al 80 contaría la corrección dos veces y dejaría 600 €. -/
theorem la_prorrata_regularizada_llega_al_porcentaje_definitivo :
    (liquidacionDelCuartoTrimestreProvisional.conRegularizacionDelAnio
          (regularizacionDeLaProrrata (euros 1000) 100 80) 0).deducibles =
        cuartoTrimestreConProrrata.cuotasDeduciblesCorrientes + euros 5000 ∧
      (liquidacionCuartoTrimestre.conRegularizacionDelAnio
          (regularizacionDeLaProrrata (euros 1000) 100 80) 0).deducibles = euros 600 := by decide

/-- [LIVA 99.Cinco] El autónomo que no compensa en el trimestre en que genera el saldo lo puede hacer en
cualquiera de los cuatro años siguientes: el mismo exceso vale en 2027 y en 2030 y ya no vale en 2031. -/
theorem el_exceso_se_compensa_durante_cuatro_anios :
    saldosCompensables [excesoDeDosMilVeintiseis] 2027 = 43550 ∧
      saldosCompensables [excesoDeDosMilVeintiseis] 2030 = 43550 ∧
      saldosCompensables [excesoDeDosMilVeintiseis] 2031 = 0 := by decide

/-! ## Propuestas para el núcleo

- El período de liquidación (`Trimestre`, `trimestreDelMes`, `Trimestre.esElUltimoDelAnio` con su plazo) y
  el cierre de una autoliquidación con compensación pendiente (`Liquidacion303`, `Resultado303`) los
  necesitan también los módulos de IRPF —los pagos a cuenta son trimestrales— y los de Impuestos
  Especiales. Convendría un `Nucleo/Periodos.lean` con el trimestre y la compensación de saldos con su
  caducidad, para no triplicar la misma aritmética.
- La conversión de un total con signo a importe no negativo (`Saldo` a `Centimos`) se hace hoy con
  `Int.toNat` en `AgregadoTrimestral.liquidacion`, que es correcta porque los agregados de un trimestre
  real no son negativos, pero no se demuestra: si otro módulo necesita conservar el signo de un total con
  rectificativas, debería vivir en el núcleo como `Centimos.deSaldo`, con el lema de que la truncación en
  cero no altera los importes no negativos.
-/

end LeyEspanola.Autonomos
