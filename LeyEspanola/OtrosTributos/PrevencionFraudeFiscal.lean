import LeyEspanola.Nucleo.Calendario
import LeyEspanola.OtrosTributos.Tipos

/-!
# Ley 7/2012, art. 7: limitaciones a los pagos en efectivo

Se formaliza el **artículo 7 de la Ley 7/2012, de 29 de octubre, de modificación de la normativa
tributaria y presupuestaria y de adecuación de la normativa financiera para la intensificación de
las actuaciones en la prevención y lucha contra el fraude** (`BOE-A-2012-13416`), en la redacción
consolidada vigente: la que resultó del art. 18 de la Ley 11/2021, de 9 de julio, de medidas de
prevención y lucha contra el fraude fiscal (`BOE-A-2021-11473`), publicada el 10/07/2021 y en vigor
desde el 11/07/2021. El texto se ha descargado del BOE
(https://www.boe.es/buscar/act.php?id=BOE-A-2012-13416) porque la norma no está en `fuentes/`.

En las citas, `[7.Uno.1]` es el apartado Uno.1 del art. 7, `[7.Tres.5.d).1.º]` la letra d) del
apartado Tres.5 y `[L10/2010 34.3]` el artículo de la Ley 10/2010, de 28 de abril, de prevención del
blanqueo de capitales y de la financiación del terrorismo (`BOE-A-2010-6737`). Tampoco están en
`fuentes/` el art. 85 de la Ley 39/2015, de 1 de octubre (`BOE-A-2015-10565`), ni el art. 3.16 del
Real Decreto-ley 7/2021, de 27 de abril (`BOE-A-2021-6872`); se han consultado en el texto
consolidado del BOE.

## Qué se formaliza

* el ámbito de la limitación y sus dos umbrales: **1.000 euros** cuando alguna de las partes actúa
  en calidad de empresario o profesional y **10.000 euros** cuando el pagador es una persona física
  que justifica que no tiene su domicilio fiscal en España y no actúa como empresario o profesional
  ([7.Uno.1]);
* la regla contra el **fraccionamiento**: se suman los importes de todas las operaciones o pagos en
  que se haya podido fraccionar la entrega ([7.Uno.2]);
* el concepto de **efectivo** por remisión al art. 34.2 de la Ley 10/2010 —hoy art. 34.3— y los
  cuatro medios de pago que ese precepto enumera: el papel moneda y la moneda metálica, los
  efectos negociables o medios de pago al portador, las tarjetas prepago no nominativas no
  vinculadas a cuenta bancaria y las materias primas de gran liquidez, como el oro
  ([7.Uno.3], [L10/2010 34.3]);
* los **cinco años** de conservación de los justificantes del pago y el deber de aportarlos a
  requerimiento de la AEAT ([7.Uno.4]);
* las tres **exclusiones** del apartado Uno.5: los pagos e ingresos **realizados en** entidades de
  crédito —esto es, los que la entidad canaliza—, el cambio de moneda en establecimientos oficiales
  y las operaciones a través de entidades de pago, con la exigencia de sujeción a la supervisión del
  Banco de España y a la normativa de blanqueo ([7.Uno.5]);
* la **infracción** por incumplir la limitación ([7.Dos.1]), su carácter **grave** ([7.Dos.3]),
  los **sujetos infractores** —pagador y receptor, solidariamente— ([7.Dos.2]) y la **base** de la
  sanción: la cuantía pagada en efectivo ([7.Dos.4]);
* la **multa del 25 por ciento** ([7.Dos.5]) y la **reducción del 50 por ciento** por pago
  voluntario, que deja la sanción en el 12,5 por ciento de la base ([7.Tres.5.d).1.º]) y descarta las
  reducciones del art. 85 de la Ley 39/2015, con sus consecuencias: renuncia a las alegaciones,
  terminación el día del pago, agotamiento de la vía administrativa, plazo del contencioso desde el
  día siguiente y pérdida de la reducción si se recurre ([7.Tres.5.d).2.º a 5.º]);
* la **exoneración por denuncia** dentro de los tres meses siguientes al pago, con el contenido
  exigido, la denuncia posterior de la otra parte tenida por no formulada y la presentación
  simultánea que no exonera a ninguno ([7.Dos.6]);
* la **compatibilidad** con las sanciones tributarias y con las de la Ley 10/2010 ([7.Dos.7]);
* la **prescripción** a los cinco años de la infracción ([7.Dos.8]) y de la sanción ([7.Dos.9]),
  cuyo plazo comprende su último día —el del quinto aniversario— y se consuma, por tanto, el día
  siguiente;
* las **especialidades del procedimiento**: instructor designado por el titular del órgano
  competente, propuesta en el acuerdo de iniciación cuando los elementos ya la permiten, supresión
  del trámite de audiencia del art. 82 de la Ley 39/2015, incorporación formal de los datos antes de
  la propuesta, seis meses para notificar la resolución y posibilidad de iniciarlo aunque concurra la
  circunstancia del art. 63.3 de la Ley 39/2015 ([7.Tres.5.a] a [7.Tres.5.f]);
* la **recaudación** por la AEAT en periodo voluntario y ejecutivo ([7.Cuatro]) y el deber de
  cualquier autoridad o funcionario de poner en conocimiento de la AEAT el incumplimiento que
  conozca ([7.Cinco]).

## Simplificaciones

* Los importes se llevan en céntimos (`Centimos`) y los porcentajes en puntos básicos
  (`PuntosBasicos`), de modo que el 25 por ciento es 2500 y el 12,5 por ciento es 1250; la
  aplicación del porcentaje trunca al céntimo inferior porque la ley no fija regla de redondeo.
  Caso: una base de 4.000 euros da una sanción de 1.000 euros y, con la reducción, de 500 euros,
  sin resto alguno.
  Fuente: [7.Dos.5], [7.Tres.5.d).1.º]; `LeyEspanola/OtrosTributos/Tipos.lean`
  (`aplicarPuntosBasicos`).
* El «contravalor en moneda extranjera» del apartado Uno.1 no se modela como conversión: los pagos
  llevan ya su importe en euros, que es lo que la comparación con el umbral necesita.
  Caso: un pago de 1.200 euros en efectivo incumple tanto si se hizo en euros como si se hizo en
  libras por su contravalor; el modelo solo distingue la cuantía computable.
  Fuente: [7.Uno.1] («o su contravalor en moneda extranjera»).
* La lista de medios de pago es la del art. 34.3 vigente desde el 29/04/2021 y los pagos no llevan
  fecha: el módulo no modela la lista del art. 34.2 original, que regía los pagos anteriores.
  Caso: una tarjeta prepago no nominativa usada en 2019 no era efectivo con la lista entonces
  vigente y sí lo es desde 2021.
  Fuente: [L10/2010 34.3]; art. 34.2 del texto original; RD-ley 7/2021, art. 3.16 (en vigor desde el
  29/04/2021).
* Los plazos de tres meses, seis meses y cinco años se cuentan con un `Calendario` y en meses: el
  módulo no fija cuántos días tiene un mes ni un año, que depende del calendario y no del precepto.
  Caso: con `Calendario.naturales` (un mes son 30 días) la denuncia ha de presentarse dentro de los
  90 días siguientes al pago y la infracción prescribe a los 1.801, porque su plazo vence el 1.800 y
  se consuma al día siguiente.
  Fuente: [7.Dos.6], [7.Tres.5.e], [7.Dos.8], [7.Dos.9]; `LeyEspanola/Nucleo/Calendario.lean`.
* El grupo de pagos de una misma entrega se recibe como dato: el módulo no averigua si dos facturas
  responden a una sola entrega de bienes o prestación de servicios, que es una cuestión de hecho.
  Caso: dos pagos de 600 euros de la misma entrega suman 1.200 y no pueden hacerse en efectivo; dos
  pagos de 600 euros de entregas distintas no se suman.
  Fuente: [7.Uno.2] («la entrega de bienes o la prestación de servicios», en singular).
* La condición «cuando estén sujetos a la supervisión del Banco de España y a la normativa de
  blanqueo de capitales» se modela como dato del supuesto de exclusión, no como una comprobación de
  la situación administrativa del establecimiento.
  Caso: un cambio de moneda en un establecimiento no supervisado por el Banco de España no queda
  excluido y su pago de 5.000 euros en efectivo incumple.
  Fuente: [7.Uno.5], que la añade «cuando estén sujetos a la supervisión del Banco de España y a la
  normativa de blanqueo de capitales» para el cambio de moneda y las entidades de pago, y no para
  los pagos e ingresos en entidades de crédito.

## Interpretaciones

* El umbral del apartado Uno.1 se compara con el **importe de la operación**, no con la cuantía
  pagada en efectivo: una vez que la operación alcanza el límite, no cabe pagar en efectivo parte
  alguna de ella, y la base de la sanción es lo efectivamente pagado en efectivo.
  Caso: una operación de 5.000 euros pagada con 4.500 por transferencia y 500 en efectivo incumple,
  y la base de la sanción son 500 euros, no 5.000.
  Fuente: [7.Dos.4], que sitúa la base en «la cuantía pagada en efectivo en las operaciones de
  importe igual o superior a 1.000 euros», es decir, distingue el importe de la operación de lo
  pagado en efectivo.
* El límite de 10.000 euros no saca la operación del ámbito del artículo: sigue haciendo falta que
  alguna de las partes actúe como empresario o profesional, porque de otro modo no hay operación
  sometida a la limitación que excepcionar.
  Caso: un turista paga 5.000 euros en efectivo a un comerciante: el límite es de 10.000 y el pago
  es válido; si el mismo turista compra por 5.000 euros en efectivo a un particular que vende su
  bicicleta, no hay limitación alguna.
  Fuente: [7.Uno.1], párrafo primero («las operaciones, en las que alguna de las partes intervinientes
  actúe en calidad de empresario o profesional») y párrafo segundo («No obstante, el citado importe
  será de 10.000 euros cuando...»).
* El pago con tarjeta que identifica al titular no es efectivo: la letra c) del precepto remitido
  solo comprende las tarjetas prepago **no nominativas** que no estén vinculadas a una cuenta
  bancaria, y la tarjeta nominativa es justo lo contrario.
  Caso: una compra de 2.000 euros pagada con tarjeta nominativa no incumple; la misma compra pagada
  con tarjeta prepago no nominativa, sí.
  Fuente: [7.Uno.3] y [L10/2010 34.3.c)] («Las tarjetas prepago, entendiendo por tales aquellas
  tarjetas no nominativas ... cuando dichas tarjetas no estén vinculadas a una cuenta bancaria»).
* La exclusión de las entidades de crédito alcanza a los pagos e ingresos **realizados en** ellas
  —los que la entidad canaliza como medio de pago: ingreso, transferencia, adeudo, reintegro—, no al
  efectivo que se entrega dentro de una oficina.
  Caso: una sociedad entrega 20.000 euros en billetes a otra en la ventanilla de una sucursal: no hay
  exclusión, hay infracción y la multa es de 5.000 euros; el mismo importe ingresado en la cuenta de
  la primera, sí queda excluido.
  Fuente: [7.Uno.5] («los pagos e ingresos realizados en entidades de crédito»), frente al inciso
  siguiente, que solo exige la supervisión del Banco de España y la normativa de blanqueo para el
  cambio de moneda y las entidades de pago.
* La reducción del 50 por ciento del pago voluntario no se acumula a las del art. 85 de la
  Ley 39/2015: el número 1.º del apartado Tres.5.d) las declara inaplicables, aunque el art. 85.3
  las configure como «acumulables entre sí».
  Caso: con una sanción de 4.000 euros, el pago voluntario exige 500 euros y no los 400 que saldrían
  de aplicar además el 20 por ciento del art. 85.3.
  Fuente: [7.Tres.5.d).1.º] («sin que resulten aplicables las reducciones previstas en el artículo 85
  de la Ley 39/2015»); art. 85.3 de la Ley 39/2015.
* La solidaridad del apartado Dos.2 impide cobrar la sanción dos veces: lo exigido al pagador y al
  receptor no puede sumar más que la sanción.
  Caso: con una sanción de 1.000 euros, exigir 600 a cada una de las partes no es conforme; exigir
  500 a cada una, sí.
  Fuente: [7.Dos.2] («responderán de forma solidaria de la infracción que se cometa y de la sanción
  que se imponga»; «podrá dirigirse indistintamente contra cualquiera de ellos o contra ambos»).
* «Inmediatamente» en el apartado Cinco no se cuantifica: el módulo formaliza el deber de comunicar,
  no su plazo.
  Caso: un funcionario que conoce el incumplimiento y no lo comunica incumple; el módulo no distingue
  si tardó un día o un mes.
  Fuente: [7.Cinco], que no fija plazo ni duración.

Tres bifurcaciones quedan parametrizadas en `Criterios` para no fijarlas en silencio:

* [7.Uno.1] El umbral se compara con el importe antes o después de los impuestos repercutidos; la
  lectura adoptada es la del precio pagado, que es el que el apartado Dos.4 llama «cuantía pagada» y
  la bifurcación queda en `Criterios.importeConImpuestos`.
  Caso: 900 euros con 189 de IVA: con la lectura adoptada el importe computable es 1.089 y el pago en
  efectivo incumple; con la otra son 900 y no incumple.
  Fuente: [7.Uno.1], [7.Dos.4].
* [7.Dos.6] Qué sea «presentación simultánea» de denuncia por ambos intervinientes; la lectura
  adoptada es el mismo día y la bifurcación queda en `Criterios.simultaneaEsElMismoDia`.
  Caso: denuncias del pagador y del receptor el día 30: con la lectura adoptada no se exonera
  ninguno; con la otra se exonera el que figura primero.
  Fuente: [7.Dos.6], párrafo segundo.
* [7.Dos.6] Si los tres contenidos que el precepto enumera son tasados; la lectura adoptada es que lo
  son y la bifurcación queda en `Criterios.contenidoTasadoDeLaDenuncia`.
  Caso: una denuncia que identifica la operación pero omite el importe: con la lectura adoptada no
  exonera; con la otra, sí.
  Fuente: [7.Dos.6], párrafo primero.

## Fricción

La remisión del apartado Uno.3 al «artículo 34.2 de la Ley 10/2010» apunta hoy al art. 34.3 de esa
ley: el número dieciséis del art. 3 del Real Decreto-ley 7/2021, de 27 de abril (`BOE-A-2021-6872`),
publicado el 28/04/2021 y en vigor desde el 29/04/2021, dio al artículo 34 una redacción completa
(«Dieciséis. Se modifica el artículo 34 que queda redactado del siguiente modo»). El apartado de los
medios de pago pasó del 2 al 3 —el nuevo apartado 2 se ocupa de los envíos sin portador— y su lista
cerrada cambió entera: la letra b) ya no habla de «cheques bancarios al portador denominados en
cualquier moneda» sino de «efectos negociables o medios de pago al portador», con definición;
desaparece la antigua letra c) («cualquier otro medio físico, incluidos los electrónicos, concebido
para ser utilizado como medio de pago al portador»); y se añaden la letra c) —tarjetas prepago no
nominativas no vinculadas a una cuenta bancaria— y la letra d) —materias primas utilizadas como
depósitos de valor de gran liquidez, como el oro—. El módulo formaliza la lista vigente, que es la
que la remisión dinámica hace aplicable.
Caso: un pagaré al portador es efectivo en las dos redacciones —letra b) en la vigente y letra c) en
la de 2010—; una tarjeta prepago no nominativa solo lo es en la vigente, por la letra c), y una
tarjeta que identifica al titular no lo es en ninguna de las dos.
Fuente: [7.Uno.3]; [L10/2010 34.3] y su nota de modificación (art. 3.16 del RD-ley 7/2021); art.
34.2 del texto original de la Ley 10/2010.

## Laguna

El apartado Uno.1 habla de «el pagador» en singular; no dice qué ocurre cuando la operación tiene
varios pagadores y solo alguno de ellos es la persona física no residente que activa el límite de
10.000 euros. El módulo recibe un solo pagador, de modo que el caso no se puede plantear: queda
fuera hasta que lo fije un criterio administrativo o la jurisprudencia.
Caso: dos hermanos, uno residente y otro no, pagan a medias una compra de 6.000 euros en efectivo;
el módulo no puede decidir si el límite es 1.000 o 10.000.

## No formalizado

* [7.Tres.1] no formalizado: remite el procedimiento sancionador al Título IV de la Ley 39/2015, al
  Capítulo III del Título Preliminar de la Ley 40/2015 y a sus reglamentos, y las notificaciones a la
  sección 3.ª del Capítulo II del Título III de la Ley 58/2003. Es una remisión a un procedimiento
  entero de otra ley; el módulo formaliza solo las especialidades que el propio art. 7 añade. De ese
  Título IV solo se nombra la reducción del art. 85, y precisamente para excluirla
  ([7.Tres.5.d).1.º]).
* [7.Tres.2] no formalizado en parte: la competencia se atribuye a la AEAT «en todo el territorio
  español», sin que el precepto distinga órgano ni territorio, de modo que no hay ninguna
  bifurcación que comprobar; la atribución queda como nota.
* [7.Tres.3] no formalizado: la facultad de requerir datos, antecedentes y documentos, incluso antes
  del inicio, no fija plazo, contenido ni consecuencia, así que no cambia ningún resultado del
  módulo.
-/

namespace LeyEspanola.OtrosTributos.PrevencionFraudeFiscal

open LeyEspanola

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [7.Uno.1] ¿El importe que se compara con el límite es el precio con los impuestos repercutidos?
  `true` = sí, es el precio que se paga (lectura adoptada); `false` = solo el precio antes de
  impuestos.
  Caso: una venta de 900 euros con 189 euros de IVA pagada en efectivo: con `true` el importe
  computable es 1.089 euros y la operación no puede pagarse en efectivo; con `false` son 900 y sí
  puede.
  Fuente: [7.Uno.1] («con un importe igual o superior a 1.000 euros») y [7.Dos.4] («la cuantía pagada
  en efectivo»), que es el precio con impuestos. -/
  importeConImpuestos : Bool := true
  /-- [7.Dos.6] ¿Dos denuncias presentadas el mismo día son «presentación simultánea»? `true` = sí
  (lectura adoptada); `false` = solo lo es la presentación en el mismo acto, y entonces se exonera
  la que figura primero.
  Caso: el pagador denuncia el día 3 y el receptor el día 3 por la tarde: con `true` ninguno queda
  exonerado; con `false` se exonera el pagador y la denuncia del receptor se tiene por no formulada.
  Fuente: [7.Dos.6], párrafo segundo («La presentación simultánea de denuncia por ambos intervinientes
  no exonerará de responsabilidad a ninguno de ellos»), que no dice qué es simultáneo. -/
  simultaneaEsElMismoDia : Bool := true
  /-- [7.Dos.6] ¿Son necesarios los tres contenidos que enumera el precepto —operación, importe e
  identidad de la otra parte— para que la denuncia exonere? `true` = sí, la lista es tasada (lectura
  adoptada); `false` = basta identificar la operación.
  Caso: una denuncia que identifica la operación y a la otra parte pero omite el importe: con `true`
  no exonera; con `false`, sí.
  Fuente: [7.Dos.6] («denuncie ... la operación realizada, su importe y la identidad de la otra parte
  interviniente»). -/
  contenidoTasadoDeLaDenuncia : Bool := true
  deriving Repr, DecidableEq

/-! ## Partes, medios de pago y exclusiones -/

/-- Quién paga y quién cobra: las dos partes que el apartado Dos.2 declara infractoras. -/
inductive Parte where
  | pagador
  | receptor
  deriving Repr, DecidableEq, BEq

/-- La otra parte de la operación. -/
def Parte.otra : Parte → Parte
  | .pagador => .receptor
  | .receptor => .pagador

theorem otra_otra (p : Parte) : p.otra.otra = p := by cases p <;> rfl

theorem otra_es_distinta (p : Parte) : p.otra ≠ p := by cases p <;> decide

/-- Los datos de un interviniente que el apartado Uno.1 tiene en cuenta. -/
structure Interviniente where
  /-- [7.Uno.1] Actúa en calidad de empresario o profesional. -/
  empresarioOProfesional : Bool := false
  /-- Es persona física. -/
  personaFisica : Bool := true
  /-- [7.Uno.1] Justifica que no tiene su domicilio fiscal en España. -/
  justificaNoDomicilioEnEspana : Bool := false
  deriving Repr, DecidableEq

/-- [7.Uno.3] [L10/2010 34.3] Medios de pago del precepto remitido: las cuatro letras de la lista
vigente y tres medios que no están en ella porque no son al portador o están vinculados a una cuenta.
ENLACE: Ley 10/2010, art. 34.3 (antes 34.2), a la que remite el apartado Uno.3.

Interpretación: la remisión se entiende hecha al art. 34.3 en la redacción del art. 3.16 del Real
Decreto-ley 7/2021 y no a la de 2010, porque el apartado Uno.3 remite a un artículo, no a una versión
del mismo.
Caso: 3.000 euros pagados con tarjeta prepago no nominativa son efectivo con la lista vigente y no lo
eran con la de 2010.
Fuente: [L10/2010 34.3.a) a d)]; art. 34.2 del texto original de la Ley 10/2010. -/
inductive MedioPago where
  /-- [L10/2010 34.3.a)] El papel moneda y la moneda metálica, nacionales o extranjeros. -/
  | papelMonedaYMonedaMetalica
  /-- [L10/2010 34.3.b)] Los efectos negociables o medios de pago al portador: los instrumentos que,
  previa presentación, dan a su titular el derecho a reclamar un importe financiero sin acreditar su
  identidad ni su derecho a ese importe —cheques de viaje, cheques, pagarés u órdenes de pago
  extendidos al portador, endosados sin restricción o a la orden de un beneficiario ficticio, y los
  instrumentos incompletos—. -/
  | efectosNegociablesAlPortador
  /-- [L10/2010 34.3.c)] Las tarjetas prepago no nominativas que no estén vinculadas a una cuenta
  bancaria. -/
  | tarjetaPrepagoNoNominativa
  /-- [L10/2010 34.3.d)] Las materias primas utilizadas como depósitos de valor de gran liquidez,
  como el oro. -/
  | materiasPrimasDeGranLiquidez
  /-- Pago ordenado nominativamente a una cuenta: no es un medio al portador. -/
  | transferenciaOrdenadaNominativamente
  /-- Pago con tarjeta que identifica al titular: no es una tarjeta «no nominativa». -/
  | tarjetaConIdentificacionDelTitular
  /-- Tarjeta prepago vinculada a una cuenta bancaria: la letra c) exige que no lo esté. -/
  | tarjetaPrepagoVinculadaACuentaBancaria
  deriving Repr, DecidableEq

/-- [7.Uno.3] Es efectivo el medio de pago que figura en la lista cerrada del art. 34.3 de la
Ley 10/2010. -/
def esEfectivo : MedioPago → Bool
  | .papelMonedaYMonedaMetalica => true
  | .efectosNegociablesAlPortador => true
  | .tarjetaPrepagoNoNominativa => true
  | .materiasPrimasDeGranLiquidez => true
  | .transferenciaOrdenadaNominativamente => false
  | .tarjetaConIdentificacionDelTitular => false
  | .tarjetaPrepagoVinculadaACuentaBancaria => false

/-- [7.Uno.3] El papel moneda es efectivo; la transferencia nominativa no lo es. -/
theorem papelMoneda_si_y_transferencia_no :
    esEfectivo .papelMonedaYMonedaMetalica = true ∧
      esEfectivo .transferenciaOrdenadaNominativamente = false :=
  ⟨rfl, rfl⟩

/-- [L10/2010 34.3] Las cuatro letras del precepto remitido son efectivo. -/
theorem las_cuatro_letras_son_efectivo :
    esEfectivo .papelMonedaYMonedaMetalica = true ∧
      esEfectivo .efectosNegociablesAlPortador = true ∧
        esEfectivo .tarjetaPrepagoNoNominativa = true ∧
          esEfectivo .materiasPrimasDeGranLiquidez = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- [L10/2010 34.3.c)] Una tarjeta prepago vinculada a una cuenta bancaria no es efectivo. -/
theorem la_prepago_vinculada_no_es_efectivo :
    esEfectivo .tarjetaPrepagoVinculadaACuentaBancaria = false := rfl

/-- Un pago: con qué medio y por qué importe. -/
structure Pago where
  medio : MedioPago := .papelMonedaYMonedaMetalica
  importe : Centimos := 0
  deriving Repr, DecidableEq

/-- [7.Uno.3] ¿Se ha pagado con un medio que la ley considera efectivo? -/
def Pago.enEfectivo (p : Pago) : Bool := esEfectivo p.medio

/-- [7.Uno.5] Los tres supuestos en que la limitación no se aplica. -/
inductive ClaseDeExclusion where
  /-- Pagos e ingresos realizados en entidades de crédito. -/
  | pagoOIngresoEnEntidadDeCredito
  /-- Operaciones de cambio de moneda en efectivo de los establecimientos del RD 2660/1998. -/
  | cambioDeMonedaEnEstablecimientoOficial
  /-- Operaciones realizadas a través de entidades de pago de la Ley 16/2009. -/
  | operacionAfectaAEntidadDePago
  deriving Repr, DecidableEq

/-- [7.Uno.5] Un supuesto de exclusión y las condiciones que el precepto le añade. -/
structure Exclusion where
  clase : ClaseDeExclusion := .pagoOIngresoEnEntidadDeCredito
  /-- [7.Uno.5] El pago o ingreso se ha realizado **en** la entidad de crédito: la entidad interviene
  en la operación como medio de pago —ingreso, transferencia, adeudo, reintegro— y no es solo el
  lugar donde se entregan los billetes.
  Interpretación: «los pagos e ingresos realizados en entidades de crédito» son los que la entidad
  canaliza, no el efectivo entregado en su oficina.
  Caso: 20.000 euros en billetes entregados en la ventanilla de una sucursal entre dos sociedades no
  quedan excluidos; un ingreso de 20.000 euros en la misma cuenta, sí.
  Fuente: [7.Uno.5], que en el inciso siguiente exige expresamente para el cambio de moneda y las
  entidades de pago la sujeción a la supervisión del Banco de España y a la normativa de blanqueo. -/
  laEntidadIntervieneComoMedioDePago : Bool := true
  /-- Está sujeto a la supervisión del Banco de España y a la normativa de blanqueo de capitales. -/
  supervisadoPorElBancoDeEspanaYBlanqueo : Bool := true
  deriving Repr, DecidableEq

/-- [7.Uno.5] ¿Exime el supuesto de la limitación? Los pagos e ingresos realizados en entidades de
crédito eximen si la entidad interviene como medio de pago; el cambio de moneda y las entidades de
pago, solo si están supervisados por el Banco de España y sujetos a la normativa de blanqueo. -/
def Exclusion.Exime (x : Exclusion) : Bool :=
  match x.clase with
  | .pagoOIngresoEnEntidadDeCredito => x.laEntidadIntervieneComoMedioDePago
  | .cambioDeMonedaEnEstablecimientoOficial => x.supervisadoPorElBancoDeEspanaYBlanqueo
  | .operacionAfectaAEntidadDePago => x.supervisadoPorElBancoDeEspanaYBlanqueo

/-- [7.Uno.5] El pago se ha realizado en la entidad de crédito, que interviene como medio de pago:
es el supuesto que el precepto excluye. -/
def Exclusion.enEntidadDeCredito : Exclusion :=
  { clase := .pagoOIngresoEnEntidadDeCredito }

/-- [7.Uno.5] Billetes entregados dentro de la oficina de una entidad de crédito: la entidad no
interviene como medio de pago, de modo que el supuesto de exclusión no concurre. -/
def Exclusion.enVentanilla : Exclusion :=
  { clase := .pagoOIngresoEnEntidadDeCredito
    laEntidadIntervieneComoMedioDePago := false }

/-- [7.Uno.5] Cambio de moneda en un establecimiento oficial, con o sin la sujeción a la supervisión
del Banco de España y a la normativa de blanqueo que el precepto exige. -/
def Exclusion.cambioDeMoneda (supervisado : Bool) : Exclusion :=
  { clase := .cambioDeMonedaEnEstablecimientoOficial
    supervisadoPorElBancoDeEspanaYBlanqueo := supervisado }

/-- [7.Uno.5] El cambio de moneda no supervisado por el Banco de España no queda excluido. -/
theorem cambio_de_moneda_sin_supervision_no_exime :
    (Exclusion.cambioDeMoneda false).Exime = false := rfl

/-! ## La operación y su importe -/

/-- Una entrega de bienes o prestación de servicios, con los pagos en que se ha fraccionado, sus
intervinientes y el supuesto de exclusión que, en su caso, concurra. -/
structure Entrega where
  /-- [7.Uno.2] Todos los pagos u operaciones en que se ha podido fraccionar la entrega. -/
  pagos : List Pago := []
  /-- Cuota de IVA repercutida en la entrega. -/
  cuotaIva : Centimos := 0
  /-- Quién paga. -/
  pagador : Interviniente := {}
  /-- Quién cobra. -/
  receptor : Interviniente := {}
  /-- [7.Uno.5] Supuesto de exclusión, si concurre. -/
  exclusion : Option Exclusion := none
  deriving Repr

/-- [7.Uno.1] [7.Uno.2] Importe computable: la suma de todos los pagos u operaciones en que se ha
fraccionado la entrega, más la cuota repercutida si el criterio lo manda. -/
def Entrega.importe (e : Entrega) (c : Criterios := {}) : Centimos :=
  (e.pagos.map Pago.importe).sum + (if c.importeConImpuestos then e.cuotaIva else 0)

/-- [7.Dos.4] Cuantía pagada en efectivo: es la base de la sanción. -/
def Entrega.pagadoEnEfectivo (e : Entrega) : Centimos :=
  ((e.pagos.filter Pago.enEfectivo).map Pago.importe).sum

/-- [7.Uno.1] ¿Alguna de las partes intervinientes actúa en calidad de empresario o profesional? Sin
esto la limitación no se aplica, sea cual sea el importe. -/
def Entrega.enElAmbito (e : Entrega) : Bool :=
  e.pagador.empresarioOProfesional || e.receptor.empresarioOProfesional

/-- [7.Uno.1] Concurre la excepción de los 10.000 euros: el pagador es una persona física que
justifica que no tiene su domicilio fiscal en España y no actúa como empresario o profesional. -/
def Entrega.conElLimiteDeDiezMil (e : Entrega) : Bool :=
  e.pagador.personaFisica && e.pagador.justificaNoDomicilioEnEspana &&
    !e.pagador.empresarioOProfesional

/-- [7.Uno.5] ¿Concurre un supuesto excluido de la limitación? -/
def Entrega.excluida (e : Entrega) : Bool :=
  match e.exclusion with
  | none => false
  | some x => x.Exime

/-- [7.Uno.1] El umbral general, en céntimos. -/
def limiteGeneral : Centimos := euros 1000

/-- [7.Uno.1, párrafo 2] El umbral cuando el pagador es la persona física no residente. -/
def limiteNoResidente : Centimos := euros 10000

/-- [7.Uno.1] [7.Uno.5] Límite aplicable a la entrega, en céntimos; `none` si la entrega queda fuera
del art. 7 por no actuar ninguna parte como empresario o profesional o por concurrir una exclusión
del apartado Uno.5. -/
def Entrega.limite (e : Entrega) : Option Centimos :=
  if !e.enElAmbito then none
  else if e.excluida then none
  else some (if e.conElLimiteDeDiezMil then limiteNoResidente else limiteGeneral)

/-! ### Comprobaciones del ámbito y del umbral -/

/-- [7.Uno.1] Si ninguna de las partes actúa como empresario o profesional, no hay limitación. -/
theorem sin_empresario_no_hay_limite (e : Entrega)
    (hp : e.pagador.empresarioOProfesional = false)
    (hr : e.receptor.empresarioOProfesional = false) : e.limite = none := by
  simp [Entrega.limite, Entrega.enElAmbito, hp, hr]

/-- [7.Uno.5] Un pago realizado en una entidad de crédito —canalizado por ella— queda fuera de la
limitación. -/
theorem la_entidad_de_credito_queda_fuera (e : Entrega)
    (h : e.exclusion = some Exclusion.enEntidadDeCredito) : e.limite = none := by
  simp [Entrega.limite, Entrega.excluida, h, Exclusion.Exime, Exclusion.enEntidadDeCredito]

/-- [7.Uno.5] El efectivo entregado en la oficina de una entidad de crédito no queda excluido: el
pago no se ha realizado *en* la entidad. -/
theorem la_ventanilla_no_exime (e : Entrega)
    (h : e.exclusion = some Exclusion.enVentanilla) : e.excluida = false := by
  simp [Entrega.excluida, h, Exclusion.Exime, Exclusion.enVentanilla]

/-- [7.Uno.1] Con una parte empresario o profesional y sin exclusión, el límite es el general, salvo
que concurra la excepción de los 10.000 euros. -/
theorem limite_general_salvo_no_residente (e : Entrega) (h : e.enElAmbito = true)
    (hx : e.excluida = false) :
    e.limite = some (if e.conElLimiteDeDiezMil then limiteNoResidente else limiteGeneral) := by
  simp [Entrega.limite, h, hx]

/-- Una entrega pagada íntegramente en efectivo a un empresario. -/
def entregaEnEfectivo (importe : Centimos) : Entrega :=
  { pagos := [⟨.papelMonedaYMonedaMetalica, importe⟩]
    receptor := { empresarioOProfesional := true } }

/-- La misma entrega pagada con transferencia nominativa. -/
def entregaPorTransferencia (importe : Centimos) : Entrega :=
  { pagos := [⟨.transferenciaOrdenadaNominativamente, importe⟩]
    receptor := { empresarioOProfesional := true } }

/-- La misma entrega pagada con tarjeta prepago no nominativa no vinculada a cuenta bancaria. -/
def entregaConTarjetaPrepago (importe : Centimos) : Entrega :=
  { pagos := [⟨.tarjetaPrepagoNoNominativa, importe⟩]
    receptor := { empresarioOProfesional := true } }

/-- La misma entrega fraccionada en dos pagos iguales en efectivo. -/
def entregaEnDosPagos (importe : Centimos) : Entrega :=
  { pagos := [⟨.papelMonedaYMonedaMetalica, importe⟩, ⟨.papelMonedaYMonedaMetalica, importe⟩]
    receptor := { empresarioOProfesional := true } }

/-- Un particular que no reside fiscalmente en España y lo justifica. -/
def noResidente : Interviniente :=
  { personaFisica := true, justificaNoDomicilioEnEspana := true }

/-- Un empresario que no reside fiscalmente en España y lo justifica. -/
def noResidenteEmpresario : Interviniente :=
  { empresarioOProfesional := true, justificaNoDomicilioEnEspana := true }

example : (entregaEnEfectivo (euros 1000)).limite = some (euros 1000) := by decide
example : (entregaEnEfectivo (euros 5000)).limite = some (euros 1000) := by decide
example : { entregaEnEfectivo (euros 5000) with pagador := noResidente }.limite
    = some (euros 10000) := by decide
example : { entregaEnEfectivo (euros 5000) with pagador := noResidenteEmpresario }.limite
    = some (euros 1000) := by decide

/-! ## La infracción -/

/-- [7.Uno.1] [7.Dos.1] ¿Incumple la entrega la limitación? La comparación es con el importe
computable y solo cuenta si se ha pagado algo en efectivo. -/
def infraccionBool (e : Entrega) (c : Criterios := {}) : Bool :=
  match e.limite with
  | none => false
  | some l => decide (l ≤ e.importe c) && decide (0 < e.pagadoEnEfectivo)

/-- [7.Uno.1] [7.Dos.1] Constituye infracción administrativa pagar en efectivo una operación sometida
a la limitación cuyo importe computable alcanza el límite. El umbral se compara con el importe de la
operación —Uno.1— y la cuantía pagada en efectivo solo determina la base —Dos.4—.

Interpretación: el umbral se compara con el importe de la operación y no con lo pagado en efectivo.
Caso: una operación de 5.000 euros pagada con 4.500 por transferencia y 500 en efectivo incumple.
Fuente: [7.Dos.4]. -/
def Infraccion (e : Entrega) (c : Criterios := {}) : Prop := infraccionBool e c = true

instance (e : Entrega) (c : Criterios) : Decidable (Infraccion e c) := by
  unfold Infraccion
  infer_instance

example : Infraccion (entregaEnEfectivo (euros 1000)) := by decide
example : ¬ Infraccion (entregaEnEfectivo (euros 999)) := by decide
example : ¬ Infraccion (entregaPorTransferencia (euros 5000)) := by decide
example : Infraccion (entregaEnEfectivo (euros 1200)) := by decide

/-- [L10/2010 34.3.c)] 3.000 euros pagados con tarjeta prepago no nominativa no vinculada a cuenta
bancaria son un pago en efectivo: la operación incumple. -/
example : Infraccion (entregaConTarjetaPrepago (euros 3000)) := by decide
/-- [L10/2010 34.3.c)] Con la misma tarjeta vinculada a una cuenta bancaria, no hay pago en efectivo
y no hay infracción. -/
example : ¬ Infraccion { entregaConTarjetaPrepago (euros 3000) with
    pagos := [⟨.tarjetaPrepagoVinculadaACuentaBancaria, euros 3000⟩] } := by decide
/-- [L10/2010 34.3.d)] Pagar con materias primas de gran liquidez, como el oro, también es pagar en
efectivo. -/
example : Infraccion
    { pagos := [⟨.materiasPrimasDeGranLiquidez, euros 2000⟩]
      receptor := { empresarioOProfesional := true } } := by decide

/-- El umbral se mide sobre la operación y no sobre lo pagado en efectivo: 1.500 euros pagados con
500 en efectivo y 1.000 por transferencia incumplen, y la base de la sanción son 500 euros. -/
def entregaMixta : Entrega :=
  { pagos := [⟨.transferenciaOrdenadaNominativamente, euros 1000⟩,
      ⟨.papelMonedaYMonedaMetalica, euros 500⟩]
    receptor := { empresarioOProfesional := true } }

example : Infraccion entregaMixta := by decide

/-- [7.Uno.2] Dos pagos de 600 euros de la misma entrega suman 1.200 y no pueden hacerse en efectivo,
aunque cada uno por separado no llegue al límite. -/
example : Infraccion (entregaEnDosPagos (euros 600)) := by decide
example : ¬ Infraccion (entregaEnEfectivo (euros 600)) := by decide

/-- [7.Uno.1] El límite de 10.000 euros del párrafo segundo: el mismo pago de 5.000 euros en efectivo
no incumple si lo hace el pagador no residente y sí si lo hace un particular residente. -/
example : ¬ Infraccion { entregaEnEfectivo (euros 5000) with pagador := noResidente } := by decide
example : Infraccion (entregaEnEfectivo (euros 5000)) := by decide
example : Infraccion { entregaEnEfectivo (euros 11000) with pagador := noResidente } := by decide
/-- [7.Uno.1] Un empresario no residente no tiene el límite de 10.000: la excepción exige que el
pagador no actúe como empresario o profesional. -/
example : Infraccion { entregaEnEfectivo (euros 1500) with pagador := noResidenteEmpresario } := by
  decide
/-- [7.Uno.1] Justificar el domicilio es lo que activa la excepción: sin justificarlo, el límite es el
general. -/
example : Infraccion
    { entregaEnEfectivo (euros 5000) with pagador := { personaFisica := true } } := by decide

/-- [7.Uno.5] El pago en una entidad de crédito no está limitado; el cambio de moneda que no está
supervisado por el Banco de España, sí. -/
example : ¬ Infraccion
    { entregaEnEfectivo (euros 5000) with
      exclusion := some Exclusion.enEntidadDeCredito } := by decide
example : Infraccion
    { entregaEnEfectivo (euros 5000) with
      exclusion := some (Exclusion.cambioDeMoneda false) } := by decide
example : ¬ Infraccion
    { entregaEnEfectivo (euros 5000) with
      exclusion := some (Exclusion.cambioDeMoneda true) } := by decide

/-- [7.Uno.5] 20.000 euros en billetes entregados en la ventanilla de una sucursal no se han pagado
«en» la entidad de crédito: hay infracción y la multa es de 5.000 euros. -/
def entregaEnVentanilla : Entrega :=
  { pagos := [⟨.papelMonedaYMonedaMetalica, euros 20000⟩]
    pagador := { empresarioOProfesional := true }
    receptor := { empresarioOProfesional := true }
    exclusion := some Exclusion.enVentanilla }

example : Infraccion entregaEnVentanilla := by decide

/-- [7.Uno.1] La cuota repercutida decide el caso frontera: 900 euros con 189 de IVA superan el
límite con la lectura adoptada y no lo superan sin ella. -/
example : Infraccion { entregaEnEfectivo (euros 900) with cuotaIva := euros 189 } := by decide
example : ¬ Infraccion { entregaEnEfectivo (euros 900) with cuotaIva := euros 189 }
    { importeConImpuestos := false } := by decide

/-- [7.Dos.4] La suma de los pagos en efectivo no supera la de todos los pagos. -/
theorem sumaDeLosPagosEnEfectivo_le (ps : List Pago) :
    ((ps.filter Pago.enEfectivo).map Pago.importe).sum ≤ (ps.map Pago.importe).sum := by
  induction ps with
  | nil => simp
  | cons a as ih =>
    by_cases h : Pago.enEfectivo a = true
    · rw [List.filter_cons_of_pos h, List.map_cons, List.map_cons, List.sum_cons, List.sum_cons]
      exact Nat.add_le_add_left ih a.importe
    · rw [List.filter_cons_of_neg h, List.map_cons, List.sum_cons]
      exact Nat.le_trans ih (Nat.le_add_left _ a.importe)

/-- [7.Dos.4] La base de la sanción nunca supera el importe de la operación. -/
theorem la_base_no_supera_el_importe (e : Entrega) (c : Criterios) :
    e.pagadoEnEfectivo ≤ e.importe c :=
  Nat.le_trans (sumaDeLosPagosEnEfectivo_le e.pagos) (Nat.le_add_right _ _)

/-- [7.Dos.4] La base es la cuantía pagada en efectivo, no el importe de la operación: en la entrega
de 5.000 euros con 500 en efectivo la base son 500. -/
example : ({ pagos := [⟨.transferenciaOrdenadaNominativamente, euros 4500⟩,
      ⟨.papelMonedaYMonedaMetalica, euros 500⟩] } : Entrega).pagadoEnEfectivo = euros 500 := by
  decide

/-! ## Sujetos infractores y solidaridad -/

/-- [7.Dos.2] Las dos partes que responden de la infracción y de la sanción. -/
def sujetosInfractores : List Parte := [.pagador, .receptor]

/-- [7.Dos.2] Responden las dos partes de la operación. -/
theorem ambas_partes_responden : sujetosInfractores.length = 2 := rfl

/-- Lo que la AEAT exige a cada parte de una sanción. -/
structure Reparto where
  alPagador : Centimos := 0
  alReceptor : Centimos := 0
  deriving Repr, DecidableEq

/-- [7.Dos.2] La solidaridad impide cobrar dos veces: lo exigido a una y otra parte no puede sumar
más que la sanción impuesta. -/
def Reparto.RespetaLaSolidaridad (sancionImpuesta : Centimos) (r : Reparto) : Prop :=
  r.alPagador + r.alReceptor ≤ sancionImpuesta

instance (sancionImpuesta : Centimos) (r : Reparto) :
    Decidable (r.RespetaLaSolidaridad sancionImpuesta) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : Reparto.RespetaLaSolidaridad (euros 1000) ⟨euros 500, euros 500⟩ := by decide
example : Reparto.RespetaLaSolidaridad (euros 1000) ⟨euros 1000, 0⟩ := by decide
example : ¬ Reparto.RespetaLaSolidaridad (euros 1000) ⟨euros 600, euros 600⟩ := by decide

/-- [7.Dos.2] La AEAT puede dirigirse contra una sola de las partes por la sanción entera: no hay
reparto obligatorio. -/
theorem la_aeat_puede_exigir_todo_a_una_parte (s : Centimos) :
    (⟨s, 0⟩ : Reparto).RespetaLaSolidaridad s := by
  unfold Reparto.RespetaLaSolidaridad
  simp

/-! ## La sanción (Dos.3 a Dos.5) -/

/-- [7.Dos.3] La infracción prevista en el artículo es grave. -/
inductive Gravedad where
  | leve
  | grave
  | muyGrave
  deriving Repr, DecidableEq

/-- [7.Dos.3] La calificación que el precepto da a la infracción. -/
def gravedadDeLaInfraccion : Gravedad := .grave

theorem la_infraccion_es_grave :
    gravedadDeLaInfraccion ≠ .leve ∧ gravedadDeLaInfraccion ≠ .muyGrave := by decide

/-- [7.Dos.4] Base de la sanción: la cuantía pagada en efectivo. -/
def baseSancion (e : Entrega) : Centimos := e.pagadoEnEfectivo

/-- [7.Dos.5] La multa pecuniaria proporcional es del 25 por ciento de la base. -/
def porcentajeSancion : PuntosBasicos := 2500

/-- [7.Tres.5.d).1.º] La reducción del 50 por ciento sobre el 25 deja el 12,5 por ciento de la base. -/
def porcentajeSancionReducida : PuntosBasicos := 1250

/-- [7.Tres.5.d).1.º] La reducción es exactamente la mitad del porcentaje. -/
theorem la_reduccion_es_la_mitad_del_porcentaje :
    porcentajeSancionReducida = porcentajeSancion / 2 := by decide

/-- [7.Dos.5] Sanción: multa proporcional del 25 por ciento de la base. -/
def sancion (e : Entrega) : Centimos :=
  aplicarPuntosBasicos (baseSancion e) porcentajeSancion

/-- [7.Tres.5.d).1.º] Sanción con la reducción del 50 por ciento por pago voluntario: el 12,5 por
ciento de la base, «sin que resulten aplicables las reducciones previstas en el artículo 85 de la
Ley 39/2015». -/
def sancionConReduccion (e : Entrega) : Centimos :=
  aplicarPuntosBasicos (baseSancion e) porcentajeSancionReducida

/-- [7.Tres.5.d).1.º] La reducción del art. 85.3 de la Ley 39/2015 —«reducciones de, al menos, el 20 %
sobre el importe de la sanción propuesta», acumulables entre sí— que el inciso final del número 1.º
declara inaplicable.
Simplificación: se toma el 20 por ciento, que es el mínimo que la ley garantiza, porque el art. 85.3
permite incrementarlo reglamentariamente.
Caso: con una sanción propuesta de 1.000 euros la reducción del art. 85 serían 200; si un reglamento
la subiera al 25 por ciento, serían 250.
Fuente: [7.Tres.5.d).1.º]; art. 85.3, párrafo segundo, de la Ley 39/2015 («El porcentaje de reducción
previsto en este apartado podrá ser incrementado reglamentariamente»). -/
def reduccionDel85 : PuntosBasicos := 2000

/-- [7.Dos.5] [7.Tres.5.d).1.º] Un porcentaje no superior al total no aumenta el importe sobre el que
se aplica. -/
theorem aplicarPuntosBasicos_le (x pb : PuntosBasicos) (h : pb ≤ 10000) :
    aplicarPuntosBasicos x pb ≤ x := by
  unfold aplicarPuntosBasicos
  calc x * pb / 10000 ≤ x * 10000 / 10000 := Nat.div_le_div_right (Nat.mul_le_mul_left x h)
    _ = x := by simp

/-- [7.Tres.5.d).1.º] La sanción reducida no supera la sanción íntegra. -/
theorem la_sancion_reducida_no_supera_la_integra (e : Entrega) :
    sancionConReduccion e ≤ sancion e :=
  Nat.div_le_div_right (Nat.mul_le_mul_left _ (by decide))

/-- [7.Dos.5] La sanción no pasa de la cuarta parte de la base. -/
theorem la_sancion_no_supera_la_cuarta_parte (e : Entrega) :
    sancion e * 4 ≤ baseSancion e := by
  unfold sancion baseSancion porcentajeSancion aplicarPuntosBasicos
  have h := Nat.div_mul_le_self (e.pagadoEnEfectivo * 2500) 10000
  have h2 : (e.pagadoEnEfectivo * 2500 / 10000 * 4) * 2500
      = e.pagadoEnEfectivo * 2500 / 10000 * 10000 := by
    rw [Nat.mul_assoc]
  rw [← h2] at h
  exact Nat.le_of_mul_le_mul_right h (by decide)

example : sancion (entregaEnEfectivo (euros 4000)) = euros 1000 := by decide
example : sancionConReduccion (entregaEnEfectivo (euros 4000)) = euros 500 := by decide
example : sancion (entregaEnEfectivo (euros 1000)) = euros 250 := by decide
example : sancion (entregaEnEfectivo (euros 1500)) = euros 375 := by decide
/-- [7.Dos.4] La base es solo lo pagado en efectivo: los 1.500 euros con 500 en efectivo dan 125 de
sanción. -/
example : sancion entregaMixta = euros 125 := by decide
/-- [7.Uno.5] Los 20.000 euros entregados en la ventanilla no están excluidos: la multa es de 5.000
euros. -/
example : sancion entregaEnVentanilla = euros 5000 := by decide
/-- [L10/2010 34.3.c)] La multa por pagar 3.000 euros con tarjeta prepago no nominativa es de 750
euros. -/
example : sancion (entregaConTarjetaPrepago (euros 3000)) = euros 750 := by decide

/-! ## Exoneración por denuncia (Dos.6) -/

/-- [7.Dos.6] Denuncia ante la AEAT de la operación pagada en efectivo, con su día y su contenido. -/
structure Denuncia where
  /-- Quién denuncia. -/
  parte : Parte := .pagador
  /-- Días transcurridos desde la fecha del pago. -/
  dias : Dia := 0
  /-- Identifica la operación realizada. -/
  identificaLaOperacion : Bool := true
  /-- Expresa su importe. -/
  expresaElImporte : Bool := true
  /-- Identifica la otra parte interviniente. -/
  identificaLaOtraParte : Bool := true
  deriving Repr, DecidableEq

/-- [7.Dos.6] Contenido de la denuncia: identifica la operación y, si el criterio lo manda, expresa
su importe e identifica a la otra parte. -/
def Denuncia.Completa (d : Denuncia) (c : Criterios := {}) : Bool :=
  d.identificaLaOperacion &&
    (if c.contenidoTasadoDeLaDenuncia then d.expresaElImporte && d.identificaLaOtraParte else true)

/-- [7.Dos.6] La denuncia ha de presentarse dentro de los tres meses siguientes a la fecha del pago. -/
def Denuncia.EnPlazo (cal : Calendario) (d : Denuncia) : Prop :=
  cal.DentroDeMeses 0 d.dias 3

instance (cal : Calendario) (d : Denuncia) : Decidable (d.EnPlazo cal) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [7.Dos.6] La denuncia que exonera: completa y en plazo. -/
def Denuncia.Valida (cal : Calendario) (d : Denuncia) (c : Criterios := {}) : Bool :=
  d.Completa c && decide (d.EnPlazo cal)

/-- [7.Dos.6] Primera denuncia válida de una parte a partir de la posición `i`. -/
def primeraDesde (c : Criterios) (cal : Calendario) (parte : Parte) (i : Nat) :
    List Denuncia → Option (Nat × Denuncia)
  | [] => none
  | d :: resto =>
      if d.parte == parte && d.Valida cal c then some (i, d)
      else primeraDesde c cal parte (i + 1) resto

/-- [7.Dos.6] Primera denuncia válida de una parte, con su lugar en el orden de presentación. -/
def primera (cal : Calendario) (parte : Parte) (ds : List Denuncia) (c : Criterios := {}) :
    Option (Nat × Denuncia) :=
  primeraDesde c cal parte 0 ds

/-- [7.Dos.6] Exoneración: la parte que denuncia primero, en plazo y con el contenido exigido no
responde; la denuncia posterior de la otra parte se tiene por no formulada, y la presentación
simultánea no exonera a ninguno. -/
def exoneradoBool (cal : Calendario) (ds : List Denuncia) (parte : Parte) (c : Criterios := {}) : Bool :=
  match primera cal parte ds c, primera cal parte.otra ds c with
  | none, _ => false
  | some _, none => true
  | some (i, d), some (j, e) =>
      decide (d.dias < e.dias) ||
        (!decide (e.dias < d.dias) &&
          (if c.simultaneaEsElMismoDia then false else decide (i < j)))

/-- [7.Dos.6] ¿Queda exonerada de responsabilidad `parte`? -/
def Exonerado (cal : Calendario) (ds : List Denuncia) (parte : Parte) (c : Criterios := {}) : Prop :=
  exoneradoBool cal ds parte c = true

instance (cal : Calendario) (ds : List Denuncia) (parte : Parte) (c : Criterios) :
    Decidable (Exonerado cal ds parte c) := by
  unfold Exonerado
  infer_instance

/-- Una denuncia de la parte indicada, presentada a los `dias` días del pago. -/
def denunciaA (parte : Parte) (dias : Dia) : Denuncia := { parte := parte, dias := dias }

/-- La misma denuncia sin el importe de la operación. -/
def sinImporte (d : Denuncia) : Denuncia := { d with expresaElImporte := false }

example : Exonerado Calendario.naturales [denunciaA .pagador 30] .pagador := by decide
example : ¬ Exonerado Calendario.naturales [denunciaA .pagador 30] .receptor := by decide
/-- [7.Dos.6] Fuera de los tres meses no hay exoneración: 90 días sí y 91 no. -/
example : Exonerado Calendario.naturales [denunciaA .pagador 90] .pagador := by decide
example : ¬ Exonerado Calendario.naturales [denunciaA .pagador 91] .pagador := by decide
/-- [7.Dos.6] La denuncia posterior de la otra parte se tiene por no formulada: si denuncia primero
el pagador, no queda exonerado el receptor. -/
example : ¬ Exonerado Calendario.naturales [denunciaA .pagador 20, denunciaA .receptor 40]
    .receptor := by decide
example : Exonerado Calendario.naturales [denunciaA .pagador 20, denunciaA .receptor 40]
    .pagador := by decide
/-- [7.Dos.6] La presentación simultánea no exonera a ninguno de los dos. -/
example : ¬ Exonerado Calendario.naturales [denunciaA .pagador 30, denunciaA .receptor 30]
    .pagador := by decide
example : ¬ Exonerado Calendario.naturales [denunciaA .pagador 30, denunciaA .receptor 30]
    .receptor := by decide
/-- [7.Dos.6] Con la lectura de que solo es simultáneo el mismo acto, se exonera la primera. -/
example : Exonerado Calendario.naturales
    [denunciaA .pagador 30, denunciaA .receptor 30] .pagador
    { simultaneaEsElMismoDia := false } := by decide
example : ¬ Exonerado Calendario.naturales
    [denunciaA .pagador 30, denunciaA .receptor 30] .receptor
    { simultaneaEsElMismoDia := false } := by decide
/-- [7.Dos.6] Sin expresar el importe, la denuncia no exonera con la lectura tasada y sí con la otra. -/
example : ¬ Exonerado Calendario.naturales [sinImporte (denunciaA .pagador 30)] .pagador := by
  decide
example : Exonerado Calendario.naturales
    [sinImporte (denunciaA .pagador 30)] .pagador
    { contenidoTasadoDeLaDenuncia := false } := by decide
/-- [7.Dos.6] Una denuncia que no identifica la operación no exonera con ninguna de las dos
lecturas. -/
example : ¬ Exonerado Calendario.naturales
    [{ denunciaA .pagador 30 with identificaLaOperacion := false }] .pagador
    { contenidoTasadoDeLaDenuncia := false } := by decide

/-- [7.Dos.6] Sin denuncia válida de la parte no hay exoneración. -/
theorem sin_denuncia_no_hay_exoneracion (cal : Calendario) (ds : List Denuncia)
    (parte : Parte) (c : Criterios) (h : primera cal parte ds c = none) :
    ¬ Exonerado cal ds parte c := by
  unfold Exonerado exoneradoBool
  rw [h]
  simp

/-! ## Compatibilidad con otras sanciones (Dos.7) -/

/-- [7.Dos.7] Sanciones que pueden concurrir: la del art. 7, la tributaria y la del incumplimiento de
la obligación de declaración de medios de pago de la Ley 10/2010. -/
structure Sanciones where
  porPagoEnEfectivo : Centimos := 0
  tributaria : Centimos := 0
  porMediosDePago : Centimos := 0
  deriving Repr, DecidableEq

/-- [7.Dos.7] La compatibilidad quiere decir que las sanciones se suman. -/
def Sanciones.total (s : Sanciones) : Centimos :=
  s.porPagoEnEfectivo + s.tributaria + s.porMediosDePago

/-- [7.Dos.7] La sanción del art. 7 no se absorbe ni se compensa con las demás. -/
theorem la_sancion_se_suma_a_las_demas (s : Sanciones) : s.porPagoEnEfectivo ≤ s.total :=
  Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _)

example : (⟨euros 1000, euros 300, euros 200⟩ : Sanciones).total = euros 1500 := by decide

/-! ## Prescripción (Dos.8 y Dos.9) -/

/-- Meses que tienen `n` años: el módulo no fija cuántos días tiene un año. -/
def mesesDeAnios (n : Nat) : Nat := 12 * n

/-- [7.Dos.8] La infracción prescribe a los cinco años, que se cuentan desde el día en que se hubiera
cometido. El plazo comprende su último día —el del quinto aniversario, contado de fecha a fecha
(art. 5.1 CC)—, de modo que la prescripción solo se consuma el día siguiente.
Interpretación: la prescripción se consuma cuando el plazo ya ha transcurrido, no el día en que
vence.
Caso: una infracción cometida el 10/01/2022 está prescrita el 11/01/2027 y no el 10/01/2027.
Fuente: [7.Dos.8] («prescribirá a los cinco años, que comenzarán a contarse desde el día en que la
infracción se hubiera cometido»); art. 5.1 CC; el mismo criterio en
`LeyEspanola/LGT/SancionesPrincipiosYCuantificacion.lean` (`Prescrita189`). -/
def infraccionPrescrita (cal : Calendario) (diasDesdeElPago : Nat) : Prop :=
  cal.masMeses 0 (mesesDeAnios 5) < diasDesdeElPago

instance (cal : Calendario) (dias : Nat) : Decidable (infraccionPrescrita cal dias) :=
  inferInstanceAs (Decidable (_ < _))

/-- [7.Dos.9] La sanción prescribe a los cinco años, que se cuentan desde el día siguiente a aquel en
que adquiera firmeza la resolución que la impone: por eso el cómputo arranca en el día 1 y no en el 0,
y por eso también se consuma al día siguiente de su vencimiento.
Interpretación: el último día del plazo todavía no está prescrito.
Caso: firmeza el día 0, con un mes de 30 días: el plazo vence el 1.801 y la sanción prescribe el
1.802.
Fuente: [7.Dos.9] («desde el día siguiente a aquel en que adquiera firmeza la resolución»); art. 5.1
CC. -/
def sancionPrescrita (cal : Calendario) (diasDesdeLaFirmeza : Nat) : Prop :=
  cal.masMeses 1 (mesesDeAnios 5) < diasDesdeLaFirmeza

instance (cal : Calendario) (dias : Nat) : Decidable (sancionPrescrita cal dias) :=
  inferInstanceAs (Decidable (_ < _))

/-- [7.Dos.8] El día del quinto aniversario el plazo aún no ha transcurrido: la infracción todavía se
puede sancionar. -/
example : ¬ infraccionPrescrita Calendario.naturales 1800 := by decide
example : infraccionPrescrita Calendario.naturales 1801 := by decide
example : ¬ sancionPrescrita Calendario.naturales 1801 := by decide
example : sancionPrescrita Calendario.naturales 1802 := by decide

/-- [7.Dos.8] [7.Dos.9] Los dos plazos no vencen el mismo día: el de la sanción empieza a contarse el
día siguiente a la firmeza, de modo que a los 1.801 días del pago la infracción ya ha prescrito y la
sanción no. -/
theorem la_sancion_prescribe_despues :
    infraccionPrescrita Calendario.naturales 1801 ∧
      ¬ sancionPrescrita Calendario.naturales 1801 := by
  decide

/-! ## Conservación de los justificantes (Uno.4) -/

/-- [7.Uno.4] Los intervinientes conservan los justificantes del pago cinco años desde la fecha del
mismo y los aportan a requerimiento de la AEAT. -/
structure Justificantes where
  /-- Día hasta el que se conservan los justificantes. -/
  conservadosHasta : Dia := 0
  /-- La AEAT ha requerido los justificantes. -/
  requeridosPorLaAeat : Bool := false
  /-- Se han aportado al requerimiento. -/
  aportadosAlRequerimiento : Bool := false
  deriving Repr, DecidableEq

/-- [7.Uno.4] Cumple quien conserva los justificantes durante los cinco años y los aporta cuando la
AEAT los requiere. -/
def Justificantes.Cumple (cal : Calendario) (j : Justificantes) : Prop :=
  cal.masMeses 0 (mesesDeAnios 5) ≤ j.conservadosHasta ∧
    (j.requeridosPorLaAeat = true → j.aportadosAlRequerimiento = true)

instance (cal : Calendario) (j : Justificantes) : Decidable (j.Cumple cal) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Justificantes.Cumple Calendario.naturales ⟨1800, true, true⟩ := by decide
example : ¬ Justificantes.Cumple Calendario.naturales ⟨1800, true, false⟩ := by decide
example : ¬ Justificantes.Cumple Calendario.naturales ⟨1799, false, false⟩ := by decide
example : Justificantes.Cumple Calendario.naturales ⟨1800, false, false⟩ := by decide

/-- [7.Uno.4] Conservar los justificantes no dispensa de aportarlos cuando se piden: los dos deberes
son independientes. -/
theorem conservar_no_dispensa_de_aportar :
    Justificantes.Cumple Calendario.naturales ⟨1800, false, false⟩ ∧
      ¬ Justificantes.Cumple Calendario.naturales ⟨1800, true, false⟩ := by
  decide

/-! ## Procedimiento sancionador (Tres) -/

/-- [7.Tres.5.d)] El pago voluntario del presunto responsable, una vez notificada la propuesta de
resolución y antes de la notificación de la resolución. -/
structure PagoVoluntario where
  /-- Se ha notificado la propuesta de resolución. -/
  trasLaPropuestaDeResolucion : Bool := false
  /-- Se ha notificado la resolución. -/
  notificadaLaResolucion : Bool := false
  /-- Se han formulado alegaciones. -/
  conAlegaciones : Bool := false
  deriving Repr, DecidableEq

/-- [7.Tres.5.d)] ¿El pago es el que abre la reducción del 50 por ciento? -/
def PagoVoluntario.conReduccion (p : PagoVoluntario) : Bool :=
  p.trasLaPropuestaDeResolucion && !p.notificadaLaResolucion

/-- [7.Tres.5.d).1.º] Concurre el supuesto de reducción del apartado Tres.5, que es el que exceptúa la
multa del 25 por ciento del apartado Dos.5. -/
def ConReduccion (p : PagoVoluntario) : Prop := p.conReduccion = true

instance (p : PagoVoluntario) : Decidable (ConReduccion p) := by
  unfold ConReduccion
  infer_instance

/-- [7.Tres.5.d).1.º] Importe a ingresar: la sanción reducida si el pago abre la reducción y la
íntegra si no, «sin que resulten aplicables las reducciones previstas en el artículo 85 de la
Ley 39/2015». -/
def importeAPagar (e : Entrega) (p : PagoVoluntario) : Centimos :=
  if p.conReduccion then sancionConReduccion e else sancion e

/-- [7.Tres.5.d).1.º] Importe que resultaría de acumular al 12,5 por ciento la reducción del art. 85.3
de la Ley 39/2015 —al menos el 20 por ciento—: es el que el inciso final del número 1.º prohíbe, de
modo que no es el exigible. -/
def importeConLaReduccionDel85 (e : Entrega) (p : PagoVoluntario)
    (r : PuntosBasicos := reduccionDel85) : Centimos :=
  aplicarPuntosBasicos (importeAPagar e p) (10000 - r)

/-- [7.Tres.5.d).1.º] La reducción del art. 85 de la Ley 39/2015 se aplica sobre la sanción propuesta
y no sobre la ya reducida por el pago voluntario: acumularla rebajaría el importe a ingresar, y eso es
justo lo que el inciso final impide. -/
theorem la_del_85_no_se_acumula (e : Entrega) (p : PagoVoluntario) (r : PuntosBasicos)
    (h : p.conReduccion = true) : importeConLaReduccionDel85 e p r ≤ importeAPagar e p := by
  have hp : importeAPagar e p = sancionConReduccion e := by simp [importeAPagar, h]
  unfold importeConLaReduccionDel85
  rw [hp]
  exact aplicarPuntosBasicos_le _ _ (Nat.sub_le _ _)

/-- [7.Tres.5.d), párrafo final] Si se interpone recurso contencioso-administrativo se pierde la
reducción y se exige la sanción íntegra. -/
def importeExigible (e : Entrega) (p : PagoVoluntario) (recurrida : Bool) : Centimos :=
  if recurrida then sancion e else importeAPagar e p

/-- [7.Tres.5.d).2.º] Las alegaciones formuladas se tienen por no presentadas. -/
def alegacionesSeTienenPorNoPresentadas (p : PagoVoluntario) : Prop :=
  p.conReduccion = true ∧ p.conAlegaciones = true

instance (p : PagoVoluntario) : Decidable (alegacionesSeTienenPorNoPresentadas p) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [7.Tres.5.d).3.º] El procedimiento termina, sin resolución expresa, el día en que se realiza el
pago. -/
def terminaElDiaDelPago (p : PagoVoluntario) : Prop := p.conReduccion = true

instance (p : PagoVoluntario) : Decidable (terminaElDiaDelPago p) := by
  unfold terminaElDiaDelPago
  infer_instance

/-- [7.Tres.5.d).4.º] El pago agota la vía administrativa: solo cabe recurso contencioso-administrativo. -/
def agotaLaViaAdministrativa (p : PagoVoluntario) : Prop := p.conReduccion = true

instance (p : PagoVoluntario) : Decidable (agotaLaViaAdministrativa p) := by
  unfold agotaLaViaAdministrativa
  infer_instance

/-- [7.Tres.5.d).5.º] El plazo para interponer el recurso contencioso-administrativo se inicia el día
siguiente a aquel en que tenga lugar el pago. -/
def inicioDelPlazoDelContencioso (diaDelPago : Dia) : Dia := diaDelPago + 1

/-- [7.Tres.5.d).5.º] El plazo empieza al día siguiente del pago. -/
theorem el_plazo_del_recurso_empieza_al_dia_siguiente (d : Dia) :
    inicioDelPlazoDelContencioso d = d + 1 := rfl

/-- [7.Tres.5.d)] Sin propuesta de resolución no hay reducción: el pago es anterior a la propuesta. -/
theorem sin_propuesta_no_hay_reduccion (p : PagoVoluntario)
    (h : p.trasLaPropuestaDeResolucion = false) : ¬ ConReduccion p := by
  unfold ConReduccion PagoVoluntario.conReduccion
  simp [h]

/-- [7.Tres.5.d)] Con reducción, el pago es anterior a la notificación de la resolución. -/
theorem con_reduccion_no_hay_resolucion (p : PagoVoluntario) (h : p.conReduccion = true) :
    p.notificadaLaResolucion = false := by
  cases h1 : p.trasLaPropuestaDeResolucion <;> cases h2 : p.notificadaLaResolucion <;>
    simp_all [PagoVoluntario.conReduccion]

/-- [7.Tres.5.d)] Quien paga con reducción y luego recurre acaba debiendo la sanción íntegra. -/
theorem recurrir_hace_perder_la_reduccion (e : Entrega) (p : PagoVoluntario)
    (h : p.conReduccion = true) :
    importeAPagar e p = sancionConReduccion e ∧ importeExigible e p true = sancion e := by
  simp [importeAPagar, importeExigible, h]

example : importeAPagar (entregaEnEfectivo (euros 4000)) { trasLaPropuestaDeResolucion := true }
    = euros 500 := by decide
example : importeAPagar (entregaEnEfectivo (euros 4000)) {} = euros 1000 := by decide
example : importeAPagar (entregaEnEfectivo (euros 4000))
    { trasLaPropuestaDeResolucion := true, notificadaLaResolucion := true } = euros 1000 := by
  decide
example : importeExigible (entregaEnEfectivo (euros 4000))
    { trasLaPropuestaDeResolucion := true } true = euros 1000 := by decide
example : importeExigible (entregaEnEfectivo (euros 4000))
    { trasLaPropuestaDeResolucion := true } false = euros 500 := by decide
/-- [7.Tres.5.d).1.º] Acumular la reducción del art. 85.3 de la Ley 39/2015 daría 400 euros donde la
ley exige 500: el inciso final del número 1.º lo prohíbe. -/
example : importeConLaReduccionDel85 (entregaEnEfectivo (euros 4000))
    { trasLaPropuestaDeResolucion := true } = euros 400 := by decide

/-- [7.Tres.5.a] a [7.Tres.5.e] Los trámites del procedimiento y sus dos plazos. -/
structure Tramitacion where
  /-- [7.Tres.5.a] El titular del órgano competente ha designado instructor. -/
  instructorDesignado : Bool := false
  /-- [7.Tres.5.b] Al iniciarse el procedimiento ya estaban los elementos para la propuesta. -/
  elementosParaLaPropuesta : Bool := false
  /-- [7.Tres.5.b] La propuesta se incorporó al acuerdo de iniciación. -/
  propuestaEnElAcuerdoDeInicio : Bool := false
  /-- [7.Tres.5.c] Se ha celebrado el trámite de audiencia del art. 82 de la Ley 39/2015. -/
  audienciaCelebrada : Bool := false
  /-- [7.Tres.4] Los datos del procedimiento de aplicación de los tributos se han incorporado
  formalmente antes de la propuesta. -/
  datosIncorporadosAntesDeLaPropuesta : Bool := false
  /-- [7.Tres.5.e] Días desde el acuerdo de iniciación hasta la notificación de la resolución. -/
  diasHastaLaNotificacion : Nat := 0
  deriving Repr, DecidableEq

/-- [7.Tres.5.e] El plazo máximo para notificar la resolución expresa es de seis meses desde el
acuerdo de iniciación. -/
def notificacionEnPlazo (cal : Calendario) (diasDesdeElAcuerdoDeInicio : Nat) : Prop :=
  diasDesdeElAcuerdoDeInicio ≤ cal.masMeses 0 6

instance (cal : Calendario) (dias : Nat) : Decidable (notificacionEnPlazo cal dias) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [7.Tres.5.a] [7.Tres.5.b] [7.Tres.5.c] [7.Tres.5.e] El trámite es conforme si ha designado
instructor el órgano competente, se prescinde del trámite de audiencia previo a la propuesta, los
datos se han incorporado antes de la propuesta, la propuesta va en el acuerdo de inicio cuando los
elementos ya la permitían y la resolución se notifica dentro de los seis meses. -/
def Tramitacion.Conforme (cal : Calendario) (t : Tramitacion) : Prop :=
  t.instructorDesignado && t.datosIncorporadosAntesDeLaPropuesta && !t.audienciaCelebrada &&
      (!t.elementosParaLaPropuesta || t.propuestaEnElAcuerdoDeInicio) &&
        decide (notificacionEnPlazo cal t.diasHastaLaNotificacion) = true

instance (cal : Calendario) (t : Tramitacion) : Decidable (t.Conforme cal) := by
  unfold Tramitacion.Conforme
  infer_instance

example : notificacionEnPlazo Calendario.naturales 180 := by decide
example : ¬ notificacionEnPlazo Calendario.naturales 181 := by decide

/-- Un trámite con los requisitos cumplidos y la resolución notificada el día 180. -/
def tramiteConforme : Tramitacion :=
  { instructorDesignado := true
    elementosParaLaPropuesta := true
    propuestaEnElAcuerdoDeInicio := true
    datosIncorporadosAntesDeLaPropuesta := true
    diasHastaLaNotificacion := 180 }

example : tramiteConforme.Conforme Calendario.naturales := by decide
/-- [7.Tres.5.c] Celebrar el trámite de audiencia del art. 82 de la Ley 39/2015 no es conforme: el
precepto lo suprime. -/
example : ¬ { tramiteConforme with audienciaCelebrada := true }.Conforme Calendario.naturales := by
  decide
/-- [7.Tres.5.e] Notificar el día 181 incumple el plazo de seis meses. -/
example : ¬ { tramiteConforme with diasHastaLaNotificacion := 181 }.Conforme
    Calendario.naturales := by decide
/-- [7.Tres.5.b] Si los elementos ya permitían la propuesta al iniciarse, no incorporarla al acuerdo
de iniciación no es conforme. -/
example : ¬ { tramiteConforme with propuestaEnElAcuerdoDeInicio := false }.Conforme
    Calendario.naturales := by decide
/-- El mismo trámite sin los elementos que permitían la propuesta ni la propuesta en el acuerdo de
inicio. -/
def tramiteSinPropuesta : Tramitacion :=
  { instructorDesignado := true
    elementosParaLaPropuesta := false
    propuestaEnElAcuerdoDeInicio := false
    datosIncorporadosAntesDeLaPropuesta := true
    diasHastaLaNotificacion := 180 }

/-- [7.Tres.5.b] Si los elementos no permitían la propuesta al iniciarse, no llevarla al acuerdo de
inicio no incumple nada. -/
example : tramiteSinPropuesta.Conforme Calendario.naturales := by decide

/-- Regla general del art. 63.3 de la Ley 39/2015: no se inician nuevos procedimientos sancionadores
mientras el infractor persista de forma continuada y no haya una resolución sancionadora ejecutiva. -/
def reglaDel63_3 (persisteDeFormaContinuada resolucionEjecutiva : Bool) : Bool :=
  !persisteDeFormaContinuada || resolucionEjecutiva

/-- [7.Tres.5.f] El art. 7 permite iniciar el procedimiento aunque concurra la circunstancia del
art. 63.3 de la Ley 39/2015. -/
def puedeIniciarsePeseAl63_3 (_persisteDeFormaContinuada _resolucionEjecutiva : Bool) : Bool := true

/-- [7.Tres.5.f] La excepción del art. 7 al art. 63.3: donde la regla general prohíbe iniciar, el
precepto permite. -/
theorem el_art7_exceptua_la_regla_del_63_3 :
    reglaDel63_3 true false = false ∧ puedeIniciarsePeseAl63_3 true false = true := ⟨rfl, rfl⟩

/-! ## Recaudación (Cuatro) -/

/-- [7.Cuatro] Los dos periodos de la gestión recaudatoria. -/
inductive PeriodoRecaudatorio where
  | voluntario
  | ejecutivo
  deriving Repr, DecidableEq

/-- Quién recauda. -/
inductive OrganoRecaudador where
  | aeat
  | otro
  deriving Repr, DecidableEq

/-- [7.Cuatro] La gestión recaudatoria de las sanciones del art. 7 corresponde a la AEAT en periodo
voluntario y en periodo ejecutivo. -/
def organoRecaudador : PeriodoRecaudatorio → OrganoRecaudador
  | .voluntario => .aeat
  | .ejecutivo => .aeat

/-- [7.Cuatro] La recaudación no cambia de órgano al pasar al periodo ejecutivo. -/
theorem la_recaudacion_es_de_la_aeat :
    organoRecaudador .voluntario = .aeat ∧ organoRecaudador .ejecutivo = .aeat := ⟨rfl, rfl⟩

/-! ## Obligaciones de información (Cinco) -/

/-- [7.Cinco] Una autoridad o funcionario que conoce un incumplimiento de la limitación. -/
structure Aviso where
  /-- Ha conocido el incumplimiento en el ejercicio de sus competencias. -/
  conoceElIncumplimiento : Bool := false
  /-- Lo ha puesto en conocimiento de los órganos de la AEAT. -/
  comunicaALosOrganosDeLaAeat : Bool := false
  deriving Repr, DecidableEq

/-- [7.Cinco] Cumple quien no conoce ningún incumplimiento o, conociéndolo, lo comunica a la AEAT. -/
def Aviso.Cumple (a : Aviso) : Prop :=
  a.conoceElIncumplimiento = false ∨ a.comunicaALosOrganosDeLaAeat = true

instance (a : Aviso) : Decidable a.Cumple :=
  inferInstanceAs (Decidable (_ ∨ _))

example : Aviso.Cumple ⟨true, true⟩ := by decide
example : ¬ Aviso.Cumple ⟨true, false⟩ := by decide
example : Aviso.Cumple ⟨false, false⟩ := by decide

/-- [7.Cinco] Conocer el incumplimiento y no comunicarlo incumple el deber de información. -/
theorem conocer_y_no_comunicar_incumple : ¬ (⟨true, false⟩ : Aviso).Cumple := by decide

end LeyEspanola.OtrosTributos.PrevencionFraudeFiscal
