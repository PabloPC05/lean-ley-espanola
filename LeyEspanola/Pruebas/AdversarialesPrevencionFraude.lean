import LeyEspanola.OtrosTributos.PrevencionFraudeFiscal

/-!
# Pruebas adversariales del art. 7 de la Ley 7/2012: límites a los pagos en efectivo

Casos límite y trampas jurídicas sobre `LeyEspanola/OtrosTributos/PrevencionFraudeFiscal.lean`
(art. 7 de la Ley 7/2012, de 29 de octubre, `BOE-A-2012-13416`, en la redacción del art. 18 de la
Ley 11/2021, de 9 de julio, con la lista de medios de pago del art. 34.3 de la Ley 10/2010 en la
redacción del art. 3.16 del Real Decreto-ley 7/2021). Cada caso se escribe contra el texto del
precepto y no contra los `example` del módulo probado: se busca la frontera exacta —el importe
«igual o superior» al umbral, la cuota de IVA que hace saltar los 1.000 euros, la tarjeta prepago
no nominativa que es efectivo y la nominativa que no lo es, la ventanilla del banco que no es «pago
realizado en» la entidad de crédito, el día 90 del plazo de denuncia— y la propiedad que debe valer
para todo dato (la reducción del 50 por ciento es la mitad de la sanción ya truncada, la sanción no
supera la base, el pago con tarjeta prepago cuenta para la base igual que los billetes).

Los importes van en céntimos de euro (`euros n` = `n * 100`), como en `LeyEspanola.OtrosTributos`,
y los porcentajes en puntos básicos (`25 % = 2500`). Como la ley habla de euros enteros y las
fronteras caen en céntimos, el fichero define `eurosC` para los importes con céntimos: 999,99 euros
no alcanzan el umbral y 1.000,00 sí.

Criterio de las fronteras: [7.Uno.1] dice «con un importe **igual o superior** a 1.000 euros» —el
umbral entra—, y el párrafo segundo fija el mismo criterio en 10.000 euros, de modo que 9.999,99
euros son lícitos y 10.000,00 no; [7.Uno.2] suma todos los pagos de la misma entrega; [7.Dos.6] da
tres meses desde el pago, que con el calendario de prueba son 90 días y dejan fuera el 91; [7.Dos.8]
y [7.Dos.9] hacen prescribir la infracción y la sanción a los cinco años, pero la sanción empieza a
contar el día siguiente a la firmeza, así que su plazo vence un día más tarde.

Los bloques siguen el encargo:

1. [7.Uno.1] Los dos umbrales, con el salto de 1.000 a 10.000 euros y las tres condiciones del
   párrafo segundo —persona física, domicilio fiscal fuera de España justificado y no actuar como
   empresario o profesional—, cada una por separado.
2. [7.Uno.2] El fraccionamiento y la cuota repercutida, que deciden el caso frontera de los 999
   euros y el de los 900 con 189 de IVA.
3. [7.Uno.3] y [L10/2010 34.3] Los cuatro medios de pago de la lista vigente —papel moneda, efectos
   al portador, tarjeta prepago no nominativa y materias primas como el oro— y los tres que no lo
   son: la transferencia nominativa, la tarjeta que identifica al titular y la prepago vinculada a
   una cuenta bancaria.
4. [7.Uno.5] La exclusión bancaria: lo que la entidad de crédito canaliza queda fuera, los billetes
   entregados en su ventanilla no, y el cambio de moneda y las entidades de pago sólo excluyen si
   están supervisados por el Banco de España y sujetos a la normativa de blanqueo.
5. [7.Dos.4] y [7.Dos.5] La base —sólo lo pagado en efectivo— y el 25 por ciento, con el truncamiento
   al céntimo; [7.Tres.5.d).1.º] la reducción del 50 por ciento, que deja el 12,5, y la exclusión de
   las reducciones del art. 85 de la Ley 39/2015.
6. [7.Dos.2] Los dos sujetos infractores y el límite que la solidaridad pone al cobro.
7. [7.Dos.6] La denuncia: los 90 días, la simultánea que no exonera a ninguno, la denuncia posterior
   que se tiene por no formulada, la denuncia tardía que no bloquea a la otra parte y el contenido
   tasado.
8. [7.Dos.8] y [7.Dos.9] La prescripción de la infracción y de la sanción, con el día del quinto
   aniversario dentro del plazo y la dependencia del calendario, que demuestra que 1.800 y 1.801 no
   son cifras de la ley.
9. [7.Uno.4] Los justificantes: cinco años de conservación y el deber de aportarlos, que son
   independientes.
10. [7.Tres.5] y [7.Cuatro], [7.Cinco] El procedimiento —seis meses, sin trámite de audiencia,
    instructor designado, propuesta en el acuerdo de inicio—, la recaudación por la AEAT y el deber
    de comunicar.

Lo que el módulo probado no declara y estas pruebas no pueden comprobar:

* [7.Uno.2] El grupo de pagos de una misma entrega se recibe como dato: el módulo no averigua si dos
  facturas responden a una sola entrega. Las pruebas sólo pueden comprobar que dos pagos de la misma
  entrega se suman y que dos pagos de entregas distintas no.
* [7.Uno.1] El «contravalor en moneda extranjera» no se modela como conversión: los pagos llevan ya
  su importe en euros.
* [7.Uno.3] Los pagos no llevan fecha, así que el módulo no distingue la lista del art. 34.2 original
  de la del 34.3 vigente desde el 29/04/2021.
* [7.Uno.5] La sujeción a la supervisión del Banco de España y a la normativa de blanqueo es un dato
  del supuesto de exclusión, no una comprobación de la situación administrativa del establecimiento.
* [7.Cinco] «Inmediatamente» no se cuantifica: el módulo formaliza el deber de comunicar, no su plazo.
* [7.Uno.1] La laguna de los varios pagadores: el módulo recibe un solo pagador y no puede decidir si
  el límite es de 1.000 o de 10.000 euros cuando sólo alguno de ellos es el no residente.

Cobertura: 231 comprobaciones `example` —214 de ellas `:= by decide` en la misma línea— y 23
teoremas en diez bloques, más los instrumentos de prueba `eurosC`, `entregaCon`, `entregaQuePaga`,
`entregaPagaEmpresario`, `noResidenteSinJustificar`, `sociedadNoResidente`, `enBilletes` y
`anioDe365Dias`.

Simplificación: el calendario `anioDe365Dias` de este fichero existe para que la prescripción se
pueda comprobar con un año de 365 días; el módulo probado no fija cuántos días tiene un mes ni un
año, de modo que 1.800 y 1.801 días son cifras de `Calendario.naturales` —30 días por mes— y no del
precepto, que sólo dice «cinco años».
-/

namespace LeyEspanola.Pruebas.AdversarialesPrevencionFraude

open LeyEspanola
open LeyEspanola.OtrosTributos
open LeyEspanola.OtrosTributos.PrevencionFraudeFiscal

/-! ## Instrumentos de prueba -/

/-- Importe en euros con céntimos: `eurosC 999 99` son 999,99 euros = 99.999 céntimos. Sirve para
las fronteras que no caen en euros enteros, que son justo las que el texto no resuelve por sí solo. -/
def eurosC (e c : Nat) : Centimos := e * 100 + c

/-- Una entrega a un empresario o profesional —lo que pone la operación en el ámbito del art. 7— con
los pagos indicados. -/
def entregaCon (ps : List Pago) : Entrega :=
  { pagos := ps, receptor := { empresarioOProfesional := true } }

/-- La misma entrega con el pagador indicado: sirve para las tres condiciones del párrafo segundo de
[7.Uno.1], que se predican del pagador. -/
def entregaQuePaga (pagador : Interviniente) (ps : List Pago) : Entrega :=
  { pagos := ps, pagador := pagador, receptor := { empresarioOProfesional := true } }

/-- La entrega en que el empresario o profesional es el que paga y el que cobra es un particular: el
art. 7 no exige que la parte profesional sea el receptor. -/
def entregaPagaEmpresario (ps : List Pago) : Entrega :=
  { pagos := ps, pagador := { empresarioOProfesional := true } }

/-- Un calendario de prueba en que el año tiene 365 días —un mes son 365/12 días— para comprobar que
el plazo de cinco años no son 1.800 días: si lo fueran, la prescripción no dependería del calendario,
y el módulo probado la hace depender de él. -/
def anioDe365Dias : Calendario where
  habil _ := true
  masMeses d m := d + 365 * (m / 12)

/-- Un particular con domicilio fiscal fuera de España, pero que no lo justifica: la excepción de los
10.000 euros exige las dos cosas a la vez. -/
def noResidenteSinJustificar : Interviniente :=
  { personaFisica := true, justificaNoDomicilioEnEspana := false }

/-- Una sociedad no residente: no es persona física, así que no activa el límite de 10.000 euros por
más que justifique su domicilio fiscal. -/
def sociedadNoResidente : Interviniente :=
  { personaFisica := false, justificaNoDomicilioEnEspana := true }

/-- Un billete de curso legal por el importe indicado. -/
def enBilletes (importe : Centimos) : Pago := ⟨.papelMonedaYMonedaMetalica, importe⟩

/-! ## Bloque 1: los dos umbrales de [7.Uno.1] -/

/-- [7.Uno.1] La frontera del umbral general: 999,99 euros todavía se pueden pagar en efectivo y
1.000,00 no, porque el precepto dice «igual o superior». -/
example : ¬ Infraccion (entregaEnEfectivo (eurosC 999 99)) := by decide
example : Infraccion (entregaEnEfectivo (euros 1000)) := by decide
example : ¬ Infraccion (entregaEnEfectivo (euros 999)) := by decide

/-- [7.Uno.1] El límite no depende de lo que se pague en efectivo, sino del importe de la operación:
una entrega de 999 euros tiene límite de 1.000 aunque se pague en billetes. -/
example : (entregaEnEfectivo (euros 999)).limite = some (euros 1000) := by decide
example : (entregaEnEfectivo (eurosC 999 99)).pagadoEnEfectivo = eurosC 999 99 := by decide

/-- [7.Uno.1] Sin ninguna parte que actúe como empresario o profesional no hay limitación alguna: dos
particulares pueden pagar 50.000 euros en billetes sin incumplir el art. 7. -/
example : ¬ Infraccion ({ pagos := [enBilletes (euros 50000)] } : Entrega) := by decide
example : ({ pagos := [enBilletes (euros 50000)] } : Entrega).limite = none := by decide

/-- [7.Uno.1] Basta que una de las partes sea empresario o profesional para que la operación entre en el
ámbito: 1.500 euros en efectivo de un particular a un profesional incumplen, y 1.200 de un profesional
a un particular también. -/
example : Infraccion (entregaEnEfectivo (euros 1500)) := by decide
example : (entregaEnEfectivo (euros 1500)).enElAmbito = true := by decide
example : sancion (entregaEnEfectivo (euros 1500)) = euros 375 := by decide
example : Infraccion (entregaPagaEmpresario [enBilletes (euros 1200)]) := by decide
example : sancion (entregaPagaEmpresario [enBilletes (euros 1200)]) = euros 300 := by decide

/-- [7.Uno.1, párrafo 2] El límite de 10.000 euros: 9.999,99 euros se pueden pagar en efectivo y
10.000,00 no, y el salto lo produce el pagador no residente, no el importe. -/
example : (entregaQuePaga noResidente [enBilletes (euros 1400)]).limite = some (euros 10000) := by
  decide
example : ¬ Infraccion (entregaQuePaga noResidente [enBilletes (eurosC 9999 99)]) := by decide
example : Infraccion (entregaQuePaga noResidente [enBilletes (euros 10000)]) := by decide
example : ¬ Infraccion (entregaQuePaga noResidente [enBilletes (euros 5000)]) := by decide
example : Infraccion (entregaEnEfectivo (euros 5000)) := by decide

/-- [7.Uno.1, párrafo 2] Las tres condiciones se exigen a la vez: si el pagador no justifica el
domicilio fiscal, el límite vuelve a ser el general. -/
example : Infraccion (entregaQuePaga noResidenteSinJustificar [enBilletes (euros 5000)]) := by decide
example : (entregaQuePaga noResidenteSinJustificar [enBilletes (euros 5000)]).limite
    = some (euros 1000) := by decide

/-- [7.Uno.1, párrafo 2] La excepción se predica de una persona física: una sociedad no residente que
justifica su domicilio fiscal no tiene el límite de los 10.000 euros. -/
example : Infraccion (entregaQuePaga sociedadNoResidente [enBilletes (euros 5000)]) := by decide
example : (entregaQuePaga sociedadNoResidente [enBilletes (euros 5000)]).limite
    = some (euros 1000) := by decide

/-- [7.Uno.1, párrafo 2] El empresario no residente tampoco tiene el límite de 10.000 euros, porque el
párrafo segundo exige que el pagador no actúe como empresario o profesional. -/
example : Infraccion { entregaEnEfectivo (euros 1500) with pagador := noResidenteEmpresario } := by
  decide
example : sancion { entregaEnEfectivo (euros 5000) with pagador := noResidenteEmpresario }
    = euros 1250 := by decide

/-- [7.Uno.1] El límite de 10.000 euros no saca la operación del artículo: sigue haciendo falta que
alguna parte actúe como empresario o profesional. -/
example : (entregaQuePaga noResidente [enBilletes (euros 5000)]).enElAmbito = true := by decide
example : (entregaQuePaga noResidente [enBilletes (euros 5000)]).conElLimiteDeDiezMil = true := by
  decide
example : ({ pagos := [enBilletes (euros 5000)], pagador := noResidente } : Entrega).conElLimiteDeDiezMil
    = true := by decide
example : ({ pagos := [enBilletes (euros 5000)], pagador := noResidente } : Entrega).limite = none := by
  decide

/-- [7.Uno.1] El umbral se compara con el importe de la operación y el pago en efectivo sólo decide la
base: con 1.000 euros de operación pagados por transferencia no hay infracción, aunque el límite
concurra. -/
example : (entregaPorTransferencia (euros 5000)).limite = some (euros 1000) := by decide
example : ¬ Infraccion (entregaPorTransferencia (euros 5000)) := by decide

/-! ## Bloque 2: fraccionamiento ([7.Uno.2]) y cuota repercutida -/

/-- [7.Uno.2] Dos pagos de 500 euros de la misma entrega suman 1.000 y no pueden hacerse en efectivo,
aunque cada uno por separado no llegue al límite; dos de 499,99 suman 999,98 y sí pueden. -/
example : Infraccion (entregaEnDosPagos (euros 500)) := by decide
example : ¬ Infraccion (entregaEnDosPagos (eurosC 499 99)) := by decide
example : baseSancion (entregaEnDosPagos (euros 500)) = euros 1000 := by decide
example : sancion (entregaEnDosPagos (euros 500)) = euros 250 := by decide

/-- [7.Uno.2] Tres pagos de 400 euros tampoco se salvan del límite: la suma es 1.200. -/
example : Infraccion (entregaCon [enBilletes (euros 400), enBilletes (euros 400),
    enBilletes (euros 400)]) := by decide
example : ¬ Infraccion (entregaCon [enBilletes (euros 400), enBilletes (euros 400)]) := by decide

/-- [7.Uno.2] La suma se hace con todos los pagos, no sólo con los que son efectivo: 900 por
transferencia y 100 en billetes suman 1.000 y la base son los 100 en efectivo. -/
example : Infraccion (entregaCon [⟨.transferenciaOrdenadaNominativamente, euros 900⟩,
    enBilletes (euros 100)]) := by decide
example : baseSancion (entregaCon [⟨.transferenciaOrdenadaNominativamente, euros 900⟩,
    enBilletes (euros 100)]) = euros 100 := by decide
example : sancion (entregaCon [⟨.transferenciaOrdenadaNominativamente, euros 900⟩,
    enBilletes (euros 100)]) = euros 25 := by decide
example : ¬ Infraccion (entregaCon [⟨.transferenciaOrdenadaNominativamente, euros 900⟩,
    enBilletes (euros 99)]) := by decide

/-- [7.Uno.1] La cuota de IVA repercutida decide el caso frontera con la lectura adoptada: 900 euros
con 99 de IVA son 999 y no incumplen; con 100 son 1.000 y sí; con 189 y la otra lectura, 900 euros
tampoco. -/
example : ¬ Infraccion { entregaEnEfectivo (euros 900) with cuotaIva := euros 99 } := by decide
example : Infraccion { entregaEnEfectivo (euros 900) with cuotaIva := euros 100 } := by decide
example : Infraccion { entregaEnEfectivo (euros 900) with cuotaIva := euros 189 } := by decide
example : ¬ Infraccion ({ entregaEnEfectivo (euros 900) with cuotaIva := euros 189 } : Entrega)
    { importeConImpuestos := false } := by decide
example : ({ entregaEnEfectivo (euros 900) with cuotaIva := euros 189 } : Entrega).importe
    = euros 1089 := by decide
example : ({ entregaEnEfectivo (euros 900) with cuotaIva := euros 189 } : Entrega).importe
    { importeConImpuestos := false } = euros 900 := by decide

/-- [7.Uno.2] La cuota no se paga en efectivo: no forma parte de la base de la sanción por mucho que
haga saltar el umbral. -/
example : ({ entregaEnEfectivo (euros 900) with cuotaIva := euros 189 } : Entrega).pagadoEnEfectivo
    = euros 900 := by decide
example : sancion ({ entregaEnEfectivo (euros 900) with cuotaIva := euros 189 } : Entrega)
    = euros 225 := by decide

/-! ## Bloque 3: los medios de pago de [7.Uno.3] y [L10/2010 34.3] -/

/-- [L10/2010 34.3] Las cuatro letras del precepto remitido son efectivo, cada una por su motivo: el
papel moneda y la moneda metálica por la letra a), los efectos al portador por la b), la tarjeta
prepago no nominativa no vinculada a cuenta por la c) y las materias primas de gran liquidez por la
d). -/
example : esEfectivo .papelMonedaYMonedaMetalica = true := by decide
example : esEfectivo .efectosNegociablesAlPortador = true := by decide
example : esEfectivo .tarjetaPrepagoNoNominativa = true := by decide
example : esEfectivo .materiasPrimasDeGranLiquidez = true := by decide

/-- [L10/2010 34.3] Los tres medios que la lista vigente no comprende: la transferencia ordenada
nominativamente, la tarjeta que identifica al titular —la letra c) exige que no sea nominativa— y la
prepago vinculada a una cuenta bancaria. -/
example : esEfectivo .transferenciaOrdenadaNominativamente = false := by decide
example : esEfectivo .tarjetaConIdentificacionDelTitular = false := by decide
example : esEfectivo .tarjetaPrepagoVinculadaACuentaBancaria = false := by decide

/-- [7.Uno.3] [L10/2010 34.3.c)] Una compra de 1.000 euros pagada con tarjeta prepago no nominativa
es un pago en efectivo; con la misma tarjeta vinculada a una cuenta bancaria, no. -/
example : Infraccion (entregaConTarjetaPrepago (euros 1000)) := by decide
example : ¬ Infraccion (entregaConTarjetaPrepago (eurosC 999 99)) := by decide
example : ¬ Infraccion (entregaCon [⟨.tarjetaPrepagoVinculadaACuentaBancaria, euros 3000⟩]) := by
  decide
example : sancion (entregaConTarjetaPrepago (euros 3000)) = euros 750 := by decide

/-- [7.Uno.3] La tarjeta que identifica al titular no es efectivo, de modo que una compra de 50.000
euros pagada con ella no incumple la limitación. -/
example : ¬ Infraccion (entregaCon [⟨.tarjetaConIdentificacionDelTitular, euros 50000⟩]) := by decide
example : (entregaCon [⟨.tarjetaConIdentificacionDelTitular, euros 50000⟩]).pagadoEnEfectivo
    = 0 := by decide

/-- [7.Uno.3] [L10/2010 34.3.d)] Pagar con materias primas de gran liquidez, como el oro, es pagar en
efectivo: 1.000 euros en oro incumplen y la multa es de 250 euros. -/
example : Infraccion (entregaCon [⟨.materiasPrimasDeGranLiquidez, euros 1000⟩]) := by decide
example : sancion (entregaCon [⟨.materiasPrimasDeGranLiquidez, euros 1000⟩]) = euros 250 := by decide
example : ¬ Infraccion (entregaCon [⟨.materiasPrimasDeGranLiquidez, eurosC 999 99⟩]) := by decide

/-- [7.Uno.3] [L10/2010 34.3.b)] Un efecto negociable al portador es efectivo, y la transferencia
nominativa no: 50.000 euros por transferencia no incumplen nada. -/
example : Infraccion (entregaCon [⟨.efectosNegociablesAlPortador, euros 1000⟩]) := by decide
example : sancion (entregaCon [⟨.efectosNegociablesAlPortador, euros 1000⟩]) = euros 250 := by decide
example : ¬ Infraccion (entregaCon [⟨.transferenciaOrdenadaNominativamente, euros 50000⟩]) := by
  decide

/-- [7.Uno.3] La tarjeta prepago no nominativa cuenta para la base igual que los billetes: 600 con
tarjeta y 400 en billetes son 1.000 en efectivo y 250 de multa; 600 con tarjeta y 400 por
transferencia dejan la base en 600 y la multa en 150. -/
example : Infraccion (entregaCon [⟨.tarjetaPrepagoNoNominativa, euros 600⟩,
    enBilletes (euros 400)]) := by decide
example : baseSancion (entregaCon [⟨.tarjetaPrepagoNoNominativa, euros 600⟩,
    enBilletes (euros 400)]) = euros 1000 := by decide
example : sancion (entregaCon [⟨.tarjetaPrepagoNoNominativa, euros 600⟩,
    enBilletes (euros 400)]) = euros 250 := by decide
example : baseSancion (entregaCon [⟨.tarjetaPrepagoNoNominativa, euros 600⟩,
    ⟨.transferenciaOrdenadaNominativamente, euros 400⟩]) = euros 600 := by decide
example : sancion (entregaCon [⟨.tarjetaPrepagoNoNominativa, euros 600⟩,
    ⟨.transferenciaOrdenadaNominativamente, euros 400⟩]) = euros 150 := by decide

/-- [7.Uno.3] Los tres medios que no son efectivo no hacen saltar la infracción ni aunque el importe
supere con holgura el umbral: 50.000 euros con tarjeta prepago vinculada a cuenta no incumplen. -/
example : ¬ Infraccion (entregaCon [⟨.tarjetaPrepagoVinculadaACuentaBancaria, euros 50000⟩]) := by
  decide
example : (entregaCon [⟨.tarjetaPrepagoVinculadaACuentaBancaria, euros 50000⟩]).pagadoEnEfectivo
    = 0 := by decide
example : esEfectivo .papelMonedaYMonedaMetalica = esEfectivo .materiasPrimasDeGranLiquidez := by
  decide

/-! ## Bloque 4: las exclusiones de [7.Uno.5] -/

/-- [7.Uno.5] El pago canalizado por una entidad de crédito queda fuera de la limitación: 20.000 euros
en una transferencia no incumplen, y la entrega no tiene límite alguno. -/
example : ¬ Infraccion { entregaEnEfectivo (euros 20000) with
      exclusion := some Exclusion.enEntidadDeCredito } := by decide
example : ({ entregaEnEfectivo (euros 20000) with
      exclusion := some Exclusion.enEntidadDeCredito } : Entrega).limite = none := by decide
example : ({ entregaEnEfectivo (euros 20000) with
      exclusion := some Exclusion.enEntidadDeCredito } : Entrega).excluida = true := by decide

/-- [7.Dos.5] `sancion` no mira la exclusión del apartado Uno.5: aplica el 25 por ciento a la base, y
es la infracción —que sí la mira— la que decide si se impone. Por eso una entrega excluida de 20.000
euros tiene una cifra de 5.000 euros que no se exige, y la misma entrega sin excluir sí. -/
example : sancion { entregaEnEfectivo (euros 20000) with
      exclusion := some Exclusion.enEntidadDeCredito } = euros 5000 := by decide
example : Infraccion { entregaEnEfectivo (euros 20000) with
      exclusion := some Exclusion.enVentanilla } := by decide

/-- [7.Uno.5] Los billetes entregados en la ventanilla de una sucursal no se han pagado «en» la
entidad de crédito: hay infracción y la multa sobre 20.000 euros es de 5.000. -/
example : Infraccion entregaEnVentanilla := by decide
example : sancion entregaEnVentanilla = euros 5000 := by decide
example : entregaEnVentanilla.limite = some (euros 1000) := by decide
example : entregaEnVentanilla.excluida = false := by decide
example : Exclusion.enVentanilla.Exime = false := by decide
example : Exclusion.enEntidadDeCredito.Exime = true := by decide

/-- [7.Uno.5] El cambio de moneda en un establecimiento oficial sólo excluye si está sujeto a la
supervisión del Banco de España y a la normativa de blanqueo: sin ella, 5.000 euros en efectivo
incumplen y la multa es de 1.250. -/
example : ¬ Infraccion { entregaEnEfectivo (euros 5000) with
      exclusion := some (Exclusion.cambioDeMoneda true) } := by decide
example : Infraccion { entregaEnEfectivo (euros 5000) with
      exclusion := some (Exclusion.cambioDeMoneda false) } := by decide
example : sancion { entregaEnEfectivo (euros 5000) with
      exclusion := some (Exclusion.cambioDeMoneda false) } = euros 1250 := by decide

/-- [7.Uno.5] Las operaciones a través de entidades de pago también exigen la doble sujeción: con ella
eximen y sin ella no. -/
example : ¬ Infraccion { entregaEnEfectivo (euros 5000) with
      exclusion := some (⟨.operacionAfectaAEntidadDePago, true, true⟩ : Exclusion) } := by decide
example : Infraccion { entregaEnEfectivo (euros 5000) with
      exclusion := some (⟨.operacionAfectaAEntidadDePago, true, false⟩ : Exclusion) } := by decide

/-- [7.Uno.5] La asimetría del precepto: para la entidad de crédito la supervisión del Banco de España
y la normativa de blanqueo no se exigen —el inciso final sólo alcanza al cambio de moneda y a las
entidades de pago—, de modo que un pago canalizado por un banco exime aunque el dato esté a `false`;
el cambio de moneda, en cambio, depende exactamente de ese dato. -/
example : (⟨.pagoOIngresoEnEntidadDeCredito, true, false⟩ : Exclusion).Exime = true := by decide
example : (⟨.pagoOIngresoEnEntidadDeCredito, false, true⟩ : Exclusion).Exime = false := by decide
example : (⟨.cambioDeMonedaEnEstablecimientoOficial, true, false⟩ : Exclusion).Exime = false := by
  decide
example : (⟨.operacionAfectaAEntidadDePago, true, false⟩ : Exclusion).Exime = false := by decide

/-- [7.Uno.5] La exclusión no depende del importe: deja sin límite una entrega de un millón de euros, y
la ventanilla, que no excluye, tampoco convierte en infracción una entrega de 500 euros. -/
example : ({ entregaEnEfectivo (euros 1000000) with
      exclusion := some Exclusion.enEntidadDeCredito } : Entrega).limite = none := by decide
example : ({ entregaEnEfectivo (euros 500) with
      exclusion := some Exclusion.enVentanilla } : Entrega).limite = some (euros 1000) := by decide
example : ¬ Infraccion { entregaEnEfectivo (euros 500) with
      exclusion := some Exclusion.enVentanilla } := by decide

/-- [7.Uno.5] La exclusión también alcanza a la entrega que rebasa el umbral de los no residentes:
50.000 euros canalizados por el banco no tienen límite. -/
example : Infraccion (entregaQuePaga noResidente [enBilletes (euros 50000)]) := by decide
example : sancion (entregaQuePaga noResidente [enBilletes (euros 50000)]) = euros 12500 := by decide
example : ¬ Infraccion { entregaQuePaga noResidente [enBilletes (euros 50000)] with
      exclusion := some Exclusion.enEntidadDeCredito } := by decide
example : ({ entregaQuePaga noResidente [enBilletes (euros 50000)] with
      exclusion := some Exclusion.enEntidadDeCredito } : Entrega).limite = none := by decide

/-! ## Bloque 5: base, 25 por ciento y reducción del 50 ([7.Dos.4], [7.Dos.5], [7.Tres.5.d)) -/

/-- [7.Dos.5] El porcentaje es del 25 por ciento y la reducción del 50 por ciento lo deja en el 12,5. -/
example : porcentajeSancion = 2500 := by decide
example : porcentajeSancionReducida = 1250 := by decide
example : porcentajeSancion + porcentajeSancionReducida = 3750 := by decide

/-- [7.Dos.5] Cifras cerradas: 1.000 euros de base dan 250 y 4.000 dan 1.000. -/
example : sancion (entregaEnEfectivo (euros 1000)) = euros 250 := by decide
example : sancion (entregaEnEfectivo (euros 4000)) = euros 1000 := by decide
example : sancion (entregaEnEfectivo (euros 20000)) = euros 5000 := by decide

/-- [7.Tres.5.d).1.º] Con la reducción del 50 por ciento las mismas bases dan 125, 500 y 2.500. -/
example : sancionConReduccion (entregaEnEfectivo (euros 1000)) = euros 125 := by decide
example : sancionConReduccion (entregaEnEfectivo (euros 4000)) = euros 500 := by decide
example : sancionConReduccion (entregaEnEfectivo (euros 20000)) = euros 2500 := by decide

/-- [7.Dos.5] La aplicación del porcentaje trunca al céntimo: sobre 1.234,57 euros el 25 por ciento son
308,6425 euros y la multa queda en 308,64; con la reducción, 154,32125 euros y 154,32. -/
example : sancion (entregaEnEfectivo (eurosC 1234 57)) = 30864 := by decide
example : sancionConReduccion (entregaEnEfectivo (eurosC 1234 57)) = 15432 := by decide
example : sancion (entregaEnEfectivo (eurosC 1234 57)) * 4
    ≤ baseSancion (entregaEnEfectivo (eurosC 1234 57)) := by decide

/-- [7.Dos.4] La base es la cuantía pagada en efectivo y no el importe: la entrega mixta de 1.500 euros
con 500 en billetes da 125 de multa. -/
example : baseSancion entregaMixta = euros 500 := by decide
example : sancion entregaMixta = euros 125 := by decide
example : sancionConReduccion entregaMixta = 6250 := by decide
example : entregaMixta.importe = euros 1500 := by decide

/-- [7.Tres.5.d)] El pago voluntario tras la propuesta de resolución y antes de la notificación de la
resolución reduce a la mitad; con la resolución ya notificada, no reduce nada. -/
example : importeAPagar (entregaEnEfectivo (euros 4000)) { trasLaPropuestaDeResolucion := true }
    = euros 500 := by decide
example : importeAPagar (entregaEnEfectivo (euros 4000)) {} = euros 1000 := by decide
example : importeAPagar (entregaEnEfectivo (euros 4000))
    { trasLaPropuestaDeResolucion := true, notificadaLaResolucion := true } = euros 1000 := by decide
example : importeAPagar (entregaEnEfectivo (euros 4000))
    { conAlegaciones := true } = euros 1000 := by decide

/-- [7.Tres.5.d).1.º] El inciso final excluye las reducciones del art. 85 de la Ley 39/2015: acumular
el 20 por ciento daría 400 euros donde la ley exige 500, y 100 donde exige 125. -/
example : importeConLaReduccionDel85 (entregaEnEfectivo (euros 4000))
    { trasLaPropuestaDeResolucion := true } = euros 400 := by decide
example : importeConLaReduccionDel85 (entregaEnEfectivo (euros 1000))
    { trasLaPropuestaDeResolucion := true } = euros 100 := by decide
example : importeConLaReduccionDel85 (entregaEnEfectivo (euros 4000)) {} = euros 800 := by decide

/-- [7.Tres.5.d), párrafo final] Recurrir hace perder la reducción: se exige la sanción íntegra. -/
example : importeExigible (entregaEnEfectivo (euros 4000)) { trasLaPropuestaDeResolucion := true }
    true = euros 1000 := by decide
example : importeExigible (entregaEnEfectivo (euros 4000)) { trasLaPropuestaDeResolucion := true }
    false = euros 500 := by decide

/-- [7.Tres.5.d).2.º] [7.Tres.5.d).4.º] Las alegaciones se tienen por no presentadas y el pago agota la
vía administrativa: dos consecuencias que sólo se producen con la reducción. -/
example : ({ trasLaPropuestaDeResolucion := true, conAlegaciones := true } : PagoVoluntario).conReduccion
    = true := by decide
example : alegacionesSeTienenPorNoPresentadas
    { trasLaPropuestaDeResolucion := true, conAlegaciones := true } := by decide
example : ¬ alegacionesSeTienenPorNoPresentadas { conAlegaciones := true } := by decide
example : agotaLaViaAdministrativa { trasLaPropuestaDeResolucion := true } := by decide
example : ¬ agotaLaViaAdministrativa
    ({ trasLaPropuestaDeResolucion := true, notificadaLaResolucion := true } : PagoVoluntario) := by
  decide

/-- [7.Tres.5.d).3.º] [7.Tres.5.d).5.º] El procedimiento termina el día del pago y el plazo del
contencioso empieza al día siguiente. -/
example : terminaElDiaDelPago { trasLaPropuestaDeResolucion := true } := by decide
example : ¬ terminaElDiaDelPago {} := by decide
example : inicioDelPlazoDelContencioso 0 = 1 := by decide
example : inicioDelPlazoDelContencioso 180 = 181 := by decide

/-- [7.Dos.5] La multa es una fracción de la base y nunca la supera: sobre 1 euro son 25 céntimos
—exactamente la cuarta parte— y con la reducción 12, porque el porcentaje trunca al céntimo. -/
example : sancion (entregaEnEfectivo (euros 1)) = 25 := by decide
example : sancion (entregaEnEfectivo (euros 1)) * 4
    = baseSancion (entregaEnEfectivo (euros 1)) := by decide
example : sancionConReduccion (entregaEnEfectivo (euros 1)) = 12 := by decide
example : sancionConReduccion (entregaEnEfectivo (euros 1)) * 2
    ≤ sancion (entregaEnEfectivo (euros 1)) := by decide

/-- [7.Dos.3] La infracción es grave, ni leve ni muy grave. -/
example : gravedadDeLaInfraccion = .grave := by decide
example : gravedadDeLaInfraccion ≠ .leve := by decide
example : gravedadDeLaInfraccion ≠ .muyGrave := by decide

/-! ## Bloque 6: sujetos infractores y solidaridad ([7.Dos.2]) -/

/-- [7.Dos.2] Responden las dos partes —pagador y receptor— y la solidaridad impide cobrar dos veces:
1.000 euros de sanción no se reparten en 501 y 500. -/
example : sujetosInfractores = [.pagador, .receptor] := by decide
example : sujetosInfractores.length = 2 := by decide
example : Parte.pagador.otra = .receptor := by decide
example : Parte.receptor.otra = .pagador := by decide
example : Parte.pagador.otra.otra = .pagador := by decide
example : Reparto.RespetaLaSolidaridad (euros 1000) ⟨euros 500, euros 500⟩ := by decide
example : ¬ Reparto.RespetaLaSolidaridad (euros 1000) ⟨euros 501, euros 500⟩ := by decide
example : Reparto.RespetaLaSolidaridad (euros 1000) ⟨euros 1000, 0⟩ := by decide
example : Reparto.RespetaLaSolidaridad (euros 1000) ⟨0, euros 1000⟩ := by decide
example : ¬ Reparto.RespetaLaSolidaridad (euros 1000) ⟨euros 1001, 0⟩ := by decide

/-- [7.Dos.7] La compatibilidad quiere decir que las tres sanciones se suman, sin que ninguna absorba
a las demás. -/
example : (⟨euros 1000, euros 300, euros 200⟩ : Sanciones).total = euros 1500 := by decide
example : (⟨euros 1000, 0, 0⟩ : Sanciones).total = euros 1000 := by decide
example : (⟨euros 1000, 0, 0⟩ : Sanciones).porPagoEnEfectivo
    ≤ (⟨euros 1000, euros 300, euros 200⟩ : Sanciones).total := by decide

/-! ## Bloque 7: la denuncia de [7.Dos.6] -/

/-- [7.Dos.6] Los tres meses del calendario de prueba son 90 días: la denuncia presentada el día 90
exonera y la del 91 no. -/
example : Denuncia.EnPlazo Calendario.naturales (denunciaA .pagador 90) := by decide
example : ¬ Denuncia.EnPlazo Calendario.naturales (denunciaA .pagador 91) := by decide
example : Exonerado Calendario.naturales [denunciaA .pagador 90] .pagador := by decide
example : ¬ Exonerado Calendario.naturales [denunciaA .pagador 91] .pagador := by decide
example : (denunciaA .pagador 90).Valida Calendario.naturales {} = true := by decide
example : (denunciaA .pagador 91).Valida Calendario.naturales {} = false := by decide

/-- [7.Dos.6] El día del pago también cuenta como día 0 del plazo: la denuncia inmediata exonera. -/
example : Exonerado Calendario.naturales [denunciaA .pagador 0] .pagador := by decide
example : Exonerado Calendario.naturales [denunciaA .receptor 0] .receptor := by decide

/-- [7.Dos.6] Denuncia sólo una parte: exonera a quien denuncia y no a la otra, porque la denuncia del
pagador no exonera al receptor. -/
example : Exonerado Calendario.naturales [denunciaA .pagador 20] .pagador := by decide
example : ¬ Exonerado Calendario.naturales [denunciaA .pagador 20] .receptor := by decide

/-- [7.Dos.6] La denuncia posterior de la otra parte se tiene por no formulada: si el pagador denuncia
el día 20 y el receptor el 40, sólo el pagador queda exonerado, aunque el receptor esté en plazo y su
denuncia sea completa. -/
example : Denuncia.EnPlazo Calendario.naturales (denunciaA .receptor 40) := by decide
example : Exonerado Calendario.naturales [denunciaA .pagador 20, denunciaA .receptor 40] .pagador := by
  decide
example : ¬ Exonerado Calendario.naturales [denunciaA .pagador 20, denunciaA .receptor 40] .receptor :=
  by decide

/-- [7.Dos.6] La presentación simultánea no exonera a ninguno de los dos, y da igual quién figure
primero en el orden de presentación. -/
example : ¬ Exonerado Calendario.naturales [denunciaA .pagador 30, denunciaA .receptor 30]
    .pagador := by decide
example : ¬ Exonerado Calendario.naturales [denunciaA .pagador 30, denunciaA .receptor 30]
    .receptor := by decide
example : ¬ Exonerado Calendario.naturales [denunciaA .receptor 30, denunciaA .pagador 30]
    .pagador := by decide

/-- [7.Dos.6] Con la lectura de que sólo es simultánea la presentación en el mismo acto, se exonera el
que figura primero en el orden de presentación: el receptor si denunció antes. -/
example : Exonerado Calendario.naturales [denunciaA .receptor 30, denunciaA .pagador 30] .receptor
    { simultaneaEsElMismoDia := false } := by decide
example : ¬ Exonerado Calendario.naturales [denunciaA .receptor 30, denunciaA .pagador 30] .pagador
    { simultaneaEsElMismoDia := false } := by decide
example : Exonerado Calendario.naturales [denunciaA .pagador 30, denunciaA .receptor 30] .pagador
    { simultaneaEsElMismoDia := false } := by decide
example : ¬ Exonerado Calendario.naturales [denunciaA .pagador 30, denunciaA .receptor 30] .receptor
    { simultaneaEsElMismoDia := false } := by decide

/-- [7.Dos.6] La denuncia tardía no cuenta y no bloquea a la otra parte: si el pagador denuncia el día
91 y el receptor el 20, el receptor queda exonerado porque la denuncia del pagador es como si no
existiera. -/
example : Exonerado Calendario.naturales [denunciaA .pagador 91, denunciaA .receptor 20] .receptor :=
  by decide
example : ¬ Exonerado Calendario.naturales [denunciaA .pagador 91, denunciaA .receptor 20] .pagador :=
  by decide
example : ¬ Exonerado Calendario.naturales [denunciaA .pagador 20, denunciaA .receptor 91] .receptor :=
  by decide

/-- [7.Dos.6] El contenido tasado: sin el importe la denuncia no exonera con la lectura adoptada y sí
con la otra, y sin identificar la operación no exonera con ninguna. -/
example : (denunciaA .pagador 30).Completa {} = true := by decide
example : (sinImporte (denunciaA .pagador 30)).Completa {} = false := by decide
example : (sinImporte (denunciaA .pagador 30)).Completa
    { contenidoTasadoDeLaDenuncia := false } = true := by decide
example : ¬ Exonerado Calendario.naturales [sinImporte (denunciaA .pagador 30)] .pagador := by decide
example : Exonerado Calendario.naturales [sinImporte (denunciaA .pagador 30)] .pagador
    { contenidoTasadoDeLaDenuncia := false } := by decide
example : ¬ Exonerado Calendario.naturales
    [{ denunciaA .pagador 30 with identificaLaOtraParte := false }] .pagador := by decide
example : Exonerado Calendario.naturales
    [{ denunciaA .pagador 30 with identificaLaOtraParte := false }] .pagador
    { contenidoTasadoDeLaDenuncia := false } := by decide
example : ¬ Exonerado Calendario.naturales
    [{ denunciaA .pagador 30 with identificaLaOperacion := false }] .pagador
    { contenidoTasadoDeLaDenuncia := false } := by decide

/-- [7.Dos.6] La denuncia incompleta no cuenta como presentada: si detrás viene una completa, es la
completa la que exonera. -/
example : Exonerado Calendario.naturales [sinImporte (denunciaA .pagador 10),
    denunciaA .pagador 60] .pagador := by decide
example : primera Calendario.naturales .pagador [denunciaA .receptor 10, denunciaA .pagador 20]
    = some (1, denunciaA .pagador 20) := by decide

/-! ## Bloque 8: prescripción ([7.Dos.8] y [7.Dos.9]) -/

/-- [7.Dos.9] La sanción empieza a contarse el día siguiente a la firmeza: con el calendario de prueba
el plazo vence el día 1.801, de modo que ese día aún no ha prescrito y el 1.802 sí. -/
example : ¬ sancionPrescrita Calendario.naturales 1800 := by decide
example : ¬ sancionPrescrita Calendario.naturales 1801 := by decide
example : sancionPrescrita Calendario.naturales 1802 := by decide

/-- [7.Dos.8] La infracción prescribe a los cinco años desde el día en que se cometió: el día del
quinto aniversario —1.800— está dentro del plazo y el 1.801 fuera. -/
example : ¬ infraccionPrescrita Calendario.naturales 1799 := by decide
example : ¬ infraccionPrescrita Calendario.naturales 1800 := by decide
example : infraccionPrescrita Calendario.naturales 1801 := by decide

/-- [7.Dos.8] [7.Dos.9] El hueco de un día entre los dos plazos: a los 1.801 días del pago la
infracción ya ha prescrito y la sanción todavía no. -/
example : infraccionPrescrita Calendario.naturales 1801 ∧
    ¬ sancionPrescrita Calendario.naturales 1801 := by decide
example : ¬ infraccionPrescrita Calendario.naturales 1800 ∧
    ¬ sancionPrescrita Calendario.naturales 1800 := by decide
example : infraccionPrescrita Calendario.naturales 1802 ∧
    sancionPrescrita Calendario.naturales 1802 := by decide

/-- [7.Dos.8] Los cinco años son sesenta meses: el módulo no fija cuántos días tiene un año, y con el
calendario de 365 días el mismo plazo vence el 1.825 y no el 1.800. -/
example : mesesDeAnios 5 = 60 := by decide
example : anioDe365Dias.masMeses 0 (mesesDeAnios 5) = 1825 := by decide
example : anioDe365Dias.masMeses 1 (mesesDeAnios 5) = 1826 := by decide
example : ¬ infraccionPrescrita anioDe365Dias 1825 := by decide
example : infraccionPrescrita anioDe365Dias 1826 := by decide
example : ¬ sancionPrescrita anioDe365Dias 1826 := by decide
example : sancionPrescrita anioDe365Dias 1827 := by decide

/-- [7.Dos.8] La prescripción no se desdice: si a los 1.801 días ha prescrito, también a los 5.000. -/
example : infraccionPrescrita Calendario.naturales 5000 := by decide
example : sancionPrescrita Calendario.naturales 5000 := by decide

/-! ## Bloque 9: los justificantes ([7.Uno.4]) -/

/-- [7.Uno.4] Conservar los justificantes durante los cinco años es un deber que no dispensa de
aportarlos: quien no los aporta al requerimiento incumple aunque los conserve. -/
example : Justificantes.Cumple Calendario.naturales ⟨1800, true, true⟩ := by decide
example : Justificantes.Cumple Calendario.naturales ⟨1800, false, false⟩ := by decide
example : ¬ Justificantes.Cumple Calendario.naturales ⟨1800, true, false⟩ := by decide
example : ¬ Justificantes.Cumple Calendario.naturales ⟨1799, false, false⟩ := by decide
example : Justificantes.Cumple Calendario.naturales ⟨1801, false, false⟩ := by decide
example : Justificantes.Cumple anioDe365Dias ⟨1825, false, false⟩ := by decide
example : ¬ Justificantes.Cumple anioDe365Dias ⟨1824, false, false⟩ := by decide

/-! ## Bloque 10: procedimiento, recaudación y deber de información -/

/-- [7.Tres.5.e] El plazo máximo para notificar la resolución es de seis meses: el día 180 está dentro
y el 181 no. -/
example : notificacionEnPlazo Calendario.naturales 180 := by decide
example : ¬ notificacionEnPlazo Calendario.naturales 181 := by decide
example : ¬ notificacionEnPlazo Calendario.naturales 182 := by decide

/-- [7.Tres.5.c] Celebrar el trámite de audiencia del art. 82 de la Ley 39/2015 no es conforme: el
precepto lo suprime. -/
example : tramiteConforme.Conforme Calendario.naturales := by decide
example : ¬ { tramiteConforme with audienciaCelebrada := true }.Conforme Calendario.naturales := by
  decide
example : ¬ { tramiteConforme with diasHastaLaNotificacion := 181 }.Conforme Calendario.naturales := by
  decide
example : ¬ { tramiteConforme with instructorDesignado := false }.Conforme Calendario.naturales := by
  decide
example : ¬ { tramiteConforme with datosIncorporadosAntesDeLaPropuesta := false }.Conforme
    Calendario.naturales := by decide

/-- [7.Tres.5.b] Si los elementos no permitían la propuesta al iniciarse, no llevarla al acuerdo de
inicio no incumple nada: es el mismo trámite que el conforme con otro dato. -/
example : tramiteSinPropuesta.Conforme Calendario.naturales := by decide
example : ¬ { tramiteSinPropuesta with diasHastaLaNotificacion := 181 }.Conforme
    Calendario.naturales := by decide

/-- [7.Tres.5.f] Donde la regla general del art. 63.3 de la Ley 39/2015 prohíbe iniciar el
procedimiento, el art. 7 lo permite. -/
example : reglaDel63_3 true false = false := by decide
example : puedeIniciarsePeseAl63_3 true false = true := by decide
example : reglaDel63_3 true true = true := by decide

/-- [7.Cuatro] La recaudación es de la AEAT en los dos periodos. -/
example : organoRecaudador .voluntario = .aeat := by decide
example : organoRecaudador .ejecutivo = .aeat := by decide

/-- [7.Cinco] Conocer el incumplimiento y no comunicarlo incumple el deber de información, y no
conocerlo lo cumple sin comunicar nada. -/
example : ¬ (⟨true, false⟩ : Aviso).Cumple := by decide
example : (⟨true, true⟩ : Aviso).Cumple := by decide
example : (⟨false, false⟩ : Aviso).Cumple := by decide

/-! ## Teoremas -/

/-- [7.Uno.1] Los dos umbrales del precepto y su proporción: 1.000 euros en general y 10.000 cuando el
pagador es la persona física no residente que no actúa como empresario, esto es, diez veces más. -/
theorem los_dos_umbrales :
    limiteGeneral = euros 1000 ∧ limiteNoResidente = euros 10000 ∧
      limiteGeneral * 10 = limiteNoResidente :=
  ⟨rfl, rfl, rfl⟩

/-- [7.Uno.1] El límite general deja fuera del artículo las operaciones por debajo del umbral: si el
importe computable no alcanza los 1.000 euros, la entrega tiene límite pero no hay infracción por
pagarla en efectivo. -/
theorem por_debajo_del_limite_no_hay_infraccion (e : Entrega) (c : Criterios) (l : Centimos)
    (hl : e.limite = some l) (h : e.importe c < l) : ¬ Infraccion e c := by
  unfold Infraccion infraccionBool
  rw [hl]
  simp [Nat.not_le.mpr h]

/-- [L10/2010 34.3] La lista de medios de pago es cerrada: es efectivo exactamente lo que enumeran las
cuatro letras del precepto remitido, de modo que ningún medio nuevo entra por analogía. -/
theorem esEfectivo_iff (m : MedioPago) :
    esEfectivo m = true ↔
      (m = .papelMonedaYMonedaMetalica ∨ m = .efectosNegociablesAlPortador ∨
        m = .tarjetaPrepagoNoNominativa ∨ m = .materiasPrimasDeGranLiquidez) := by
  cases m <;> simp [esEfectivo]

/-- [7.Uno.3] El medio de pago importa: la tarjeta prepago no nominativa no vinculada a una cuenta
bancaria es efectivo y la nominativa no lo es, así que la misma compra de 5.000 euros incumple con una
y no con la otra. -/
theorem la_prepago_no_nominativa_es_efectivo_y_la_nominativa_no :
    esEfectivo .tarjetaPrepagoNoNominativa = true ∧
      esEfectivo .tarjetaConIdentificacionDelTitular = false ∧
        Infraccion (entregaCon [⟨.tarjetaPrepagoNoNominativa, euros 5000⟩]) ∧
          ¬ Infraccion (entregaCon [⟨.tarjetaConIdentificacionDelTitular, euros 5000⟩]) :=
  ⟨rfl, rfl, by decide, by decide⟩

/-- [L10/2010 34.3.d)] El oro entra en la base por su importe entero y no por una parte: la materia
prima entregada se computa igual que los billetes, de modo que lo que decide la sanción es lo que se
ha pagado con ella. -/
theorem el_oro_suma_entero (importe : Centimos) :
    baseSancion (entregaCon [⟨.materiasPrimasDeGranLiquidez, importe⟩]) = importe := rfl

/-- [7.Uno.1] Si ninguna de las partes actúa como empresario o profesional, la entrega queda fuera del
artículo por mucho que se pague en billetes: no hay límite ni, por tanto, infracción. -/
theorem sin_empresario_no_hay_infraccion (e : Entrega) (c : Criterios)
    (h : e.enElAmbito = false) : ¬ Infraccion e c := by
  have hl : e.limite = none := by simp [Entrega.limite, h]
  unfold Infraccion infraccionBool
  rw [hl]
  simp

/-- [7.Dos.1] La infracción exige un pago en efectivo: una operación que rebasa el umbral pero se paga
íntegramente por transferencia no se sanciona, y la base de la sanción no puede ser cero. -/
theorem la_infraccion_exige_pago_en_efectivo (e : Entrega) (c : Criterios)
    (h : Infraccion e c) : 0 < e.pagadoEnEfectivo := by
  unfold Infraccion infraccionBool at h
  split at h
  · simp at h
  · simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    exact h.2

/-- [7.Uno.5] La exclusión eximente deja la entrega sin límite alguno, sea cual sea su importe: un pago
canalizado por una entidad de crédito no puede incumplir la limitación. -/
theorem la_exclusion_eximente_quita_la_limitacion (e : Entrega)
    (h : e.excluida = true) : e.limite = none := by
  unfold Entrega.limite
  split <;> rfl

/-- [7.Uno.5] La asimetría del precepto: la exclusión de la entidad de crédito depende sólo de que la
entidad intervenga como medio de pago, mientras que el cambio de moneda y las entidades de pago
dependen además de la supervisión del Banco de España y de la normativa de blanqueo. -/
theorem la_entidad_de_credito_no_exige_supervision (a b : Bool) :
    (⟨.pagoOIngresoEnEntidadDeCredito, a, b⟩ : Exclusion).Exime = a := by
  cases a <;> rfl

/-- [7.Uno.5] El cambio de moneda sí exige la doble sujeción: sin supervisión del Banco de España y
normativa de blanqueo, el supuesto de exclusión no concurre. -/
theorem el_cambio_de_moneda_exige_supervision (a b : Bool) :
    (⟨.cambioDeMonedaEnEstablecimientoOficial, a, b⟩ : Exclusion).Exime = b := by
  cases b <;> rfl

/-- [7.Tres.5.d).1.º] La reducción del 50 por ciento es exactamente la mitad de la sanción del 25 por
ciento tal como el módulo la calcula —con el mismo truncamiento—, de modo que no hay base en la que
las dos cifras se separen. -/
theorem la_reduccion_es_la_mitad_de_la_sancion (e : Entrega) :
    sancionConReduccion e = sancion e / 2 := by
  unfold sancionConReduccion sancion baseSancion aplicarPuntosBasicos
    porcentajeSancionReducida porcentajeSancion
  rw [Nat.div_div_eq_div_mul]
  have h : e.pagadoEnEfectivo * 2500 = e.pagadoEnEfectivo * 1250 * 2 := by
    rw [Nat.mul_assoc]
  rw [h]
  exact (Nat.mul_div_mul_right (m := 2) (e.pagadoEnEfectivo * 1250) 10000 (by decide)).symm

/-- [7.Tres.5.d).1.º] La reducción nunca excede la mitad: por mucho que se trunque, lo que se paga con
la reducción no pasa de la mitad de la sanción íntegra. -/
theorem la_reducida_no_pasa_de_la_mitad (e : Entrega) :
    sancionConReduccion e * 2 ≤ sancion e := by
  rw [la_reduccion_es_la_mitad_de_la_sancion]
  exact Nat.div_mul_le_self _ _

/-- [7.Dos.5] La multa del 25 por ciento no supera nunca la base: no hay supuesto en que la sanción
cueste más que lo pagado en efectivo. -/
theorem la_sancion_no_supera_la_base (e : Entrega) : sancion e ≤ baseSancion e :=
  aplicarPuntosBasicos_le _ _ (by decide)

/-- [7.Tres.5.d).1.º] La reducción del art. 85 de la Ley 39/2015, que el número 1.º declara inaplicable,
rebajaría de verdad el importe: acumulada al 12,5 por ciento, cualquier importe a ingresar positivo
bajaría. -/
theorem la_del_85_rebaja_de_verdad (e : Entrega) (p : PagoVoluntario)
    (h : 0 < importeAPagar e p) :
    importeConLaReduccionDel85 e p 2000 < importeAPagar e p := by
  unfold importeConLaReduccionDel85 aplicarPuntosBasicos
  rw [Nat.div_lt_iff_lt_mul (by decide)]
  exact Nat.mul_lt_mul_of_pos_left (by decide) h

/-- [7.Dos.6] La denuncia válida de una parte exonera si la otra no ha denunciado: es el supuesto en que
el precepto concede la exoneración sin necesidad de comparar fechas. -/
theorem la_primera_denuncia_exonera (cal : Calendario) (ds : List Denuncia) (parte : Parte)
    (c : Criterios) (i : Nat) (d : Denuncia) (h1 : primera cal parte ds c = some (i, d))
    (h2 : primera cal parte.otra ds c = none) : Exonerado cal ds parte c := by
  unfold Exonerado exoneradoBool
  rw [h1, h2]

/-- [7.Dos.6] Los tres meses del plazo son noventa días con el calendario de prueba: la denuncia
presentada el día 90 está en plazo y la del 91 no, sin zona gris. -/
theorem el_plazo_de_la_denuncia_son_noventa_dias (d : Dia) :
    Denuncia.EnPlazo Calendario.naturales (denunciaA .pagador d) ↔ d ≤ 90 := by
  unfold Denuncia.EnPlazo Calendario.DentroDeMeses
  simp [Calendario.naturales, denunciaA]

/-- [7.Dos.6] [7.Dos.8] La denuncia en plazo es incompatible con la prescripción: los noventa días del
apartado Dos.6 caben de sobra en los cinco años del apartado Dos.8, de modo que quien denuncia dentro
de los tres meses no puede estar denunciando una infracción ya prescrita. -/
theorem la_denuncia_en_plazo_cae_dentro_de_la_prescripcion (d : Dia)
    (h : Denuncia.EnPlazo Calendario.naturales (denunciaA .pagador d)) :
    ¬ infraccionPrescrita Calendario.naturales d := by
  rw [el_plazo_de_la_denuncia_son_noventa_dias] at h
  exact Nat.not_lt.mpr (Nat.le_trans h (by decide))

/-- [7.Dos.8] Los cinco años del precepto son sesenta meses: el módulo no inventa una cifra de días y
deja el cómputo al calendario. -/
theorem los_cinco_anios_son_sesenta_meses : mesesDeAnios 5 = 60 := rfl

/-- [7.Dos.8] La prescripción, una vez consumada, no se desdice: si la infracción ha prescrito a los
`d` días, también está prescrita a los `d + 1`. -/
theorem la_prescripcion_no_se_desdice (cal : Calendario) (d : Nat)
    (h : infraccionPrescrita cal d) : infraccionPrescrita cal (d + 1) := by
  unfold infraccionPrescrita at *
  exact Nat.lt_succ_of_lt h

/-- [7.Dos.8] [7.Dos.9] Los dos plazos de cinco años están anidados: el de la sanción empieza más tarde
—el día siguiente a la firmeza—, así que si ha prescrito la sanción, necesariamente había prescrito ya
la infracción. -/
theorem si_prescribe_la_sancion_prescribio_la_infraccion (cal : Calendario) (d : Nat)
    (hm : cal.masMeses 0 (mesesDeAnios 5) ≤ cal.masMeses 1 (mesesDeAnios 5))
    (h : sancionPrescrita cal d) : infraccionPrescrita cal d := by
  unfold sancionPrescrita at h
  unfold infraccionPrescrita
  exact Nat.lt_of_le_of_lt hm h

/-- [7.Dos.8] [7.Dos.9] Con el calendario de prueba, mientras no haya prescrito la infracción tampoco
puede haber prescrito la sanción: el plazo de la sanción vence un día después. -/
theorem sin_infraccion_prescrita_no_hay_sancion_prescrita (d : Nat)
    (h : ¬ infraccionPrescrita Calendario.naturales d) :
    ¬ sancionPrescrita Calendario.naturales d := by
  unfold sancionPrescrita
  unfold infraccionPrescrita at h
  exact fun h2 => h (Nat.lt_trans (by decide) h2)

/-- [7.Dos.2] La AEAT puede dirigirse indistintamente contra cualquiera de las dos partes por la
sanción entera, y la solidaridad sólo impide que la suma de lo exigido a ambas supere la sanción. -/
theorem la_aeat_puede_dirigirse_a_cualquiera (s : Centimos) :
    (⟨s, 0⟩ : Reparto).RespetaLaSolidaridad s ∧
      (⟨0, s⟩ : Reparto).RespetaLaSolidaridad s :=
  ⟨by simp [Reparto.RespetaLaSolidaridad], by simp [Reparto.RespetaLaSolidaridad]⟩

/-- [7.Uno.4] El plazo de conservación lo pone el calendario y no el módulo: los 1.800 días que fija
`Calendario.naturales` bastan en ese calendario y no en el del año de 365 días, donde el mismo deber
alcanza los 1.825. -/
theorem el_plazo_de_los_justificantes_depende_del_calendario :
    Justificantes.Cumple Calendario.naturales ⟨1800, false, false⟩ ∧
      ¬ Justificantes.Cumple anioDe365Dias ⟨1800, false, false⟩ :=
  ⟨by decide, by decide⟩

end LeyEspanola.Pruebas.AdversarialesPrevencionFraude
