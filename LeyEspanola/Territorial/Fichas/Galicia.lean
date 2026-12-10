import LeyEspanola.Territorial.FichaDeduccion

/-!
# Deducciones autonómicas del IRPF de Galicia, generadas por el pipeline de fichas

Texto: Decreto Legislativo 1/2011, de 28 de julio, texto refundido de las disposiciones legales de la Comunidad Autónoma de Galicia en materia de tributos cedidos por el Estado (`BOE-A-2011-18161`), en la redacción de `fuentes/es/BOE-A-2011-18161.md`. Citas:
`[Galicia 4bis.1]` = art. 4 bis, apartado 1.

Este módulo lo escribe `pipeline/generar.py` a partir de las fichas de `pipeline/fichas/galicia/`, que
ha extraído un modelo y han pasado las comprobaciones deterministas de `pipeline/validar.py` (cada
cifra está literalmente en el texto y cada apartado está en una ficha o en «No formalizado»). No se
edita a mano: se corrige la ficha y se regenera.

Formalizado: 42 deducciones, cada una como `Ficha` de
`LeyEspanola.Territorial.FichaDeduccion`, con 231 casos comprobados por el kernel.

Simplificaciones: las de `LeyEspanola.Territorial.FichaDeduccion` (los requisitos que no son cifras se
dan por acreditados con `Situacion.requisitos`; cada ficha los enumera).
Caso: con `requisitos := false` cualquier deducción de este módulo vale 0 €.
Fuente: [Ley22/2009 46.1.c)].

Pendientes de formalización a mano (no caben en la plantilla; ver
`pipeline/informes/galicia-manual.md`):
* [Galicia 5.Dos] `incrementoMunicipiosPequenos20`: La cuantía es un incremento del 20 % sobre la cuantía que corresponda por el apartado 1, no un porcentaje de una base de gasto o inversión, y el esquema de cuantía no tiene campo para un recargo sobre la propia deducción.
* [Galicia 5.Dos] `duplicacionDiscapacidad`: La cuantía es el doble de las cuantías fijadas en los apartados 1 y 2: el texto no expresa ninguna cifra propia ni un porcentaje de una base de gasto o inversión, y el esquema de cuantía no tiene campo para un multiplicador de otra deducción.
* [Galicia 5.Tres] `dosDescendientesDiscapacidad`: La cuantía es el doble de los 250 euros, pero el importe resultante (500 euros) no aparece en el texto: la evidencia literal solo ordena duplicar, sin contener la cifra.
* [Galicia 5.Tres] `familiaNumerosaRestoIncremento`: El texto fija un incremento de 250 euros por hijo/a, pero no determina el importe base de la deducción sobre el que se aplica ese incremento en el resto de los casos.
* [Galicia 5.Tres] `familiaNumerosaHastaDosHijosDiscapacidad`: La cuantía duplicada (500 euros) no aparece en el texto: la evidencia literal solo ordena duplicar los 250 euros, sin contener el importe resultante.
* [Galicia 5.Tres] `familiaNumerosaCategoriaEspecialDiscapacidad`: La cuantía duplicada (800 euros) no aparece en el texto: la evidencia literal solo ordena duplicar los 400 euros, sin contener el importe resultante.
* [Galicia 5.Tres] `familiaNumerosaRestoIncrementoDiscapacidad`: El texto ordena duplicar los 250 euros por hijo/a, pero no fija el importe base de la deducción en el resto de los casos y el importe duplicado (500 euros por hijo/a) tampoco aparece literalmente.
* [Galicia 5.Dieciocho] `honorariosCertificadoEficienciaEnergetica`: El texto no fija ni un porcentaje ni un importe fijo deducible: deduce el coste real de los honorarios del certificado y de las tasas de inscripción, con un límite único de 150 € prorrateado según la titularidad, de modo que la cuantía depende del gasto efectivamente satisfecho y solo el tope de 150 € es expresable como cifra.

No formalizado:
- [Galicia 5.Tres.4] no formalizado: Solo declara la incompatibilidad entre las deducciones del artículo, sin cuantía ni límite comprobable; se resuelve al integrar todas las fichas.
- [Galicia 5.Nueve.3] no formalizado: el texto transcrito del artículo no contiene este apartado, por lo que no hay regla que formalizar.
- [Galicia 5.Nueve.4] no formalizado: el texto transcrito del artículo no contiene este apartado, por lo que no hay regla que formalizar.
- [Galicia 5.Once.3] no formalizado: Solo establece la pérdida del beneficio fiscal por incumplimiento de requisitos, sin regla de cuantía ni de límite comprobable; se recoge como requisito de la ficha.
- [Galicia 5.Once.4] no formalizado: Solo establece la incompatibilidad con las deducciones de los apartados 9 y 10 para las mismas inversiones, sin cuantía ni límite propios; se recoge como requisito de la ficha.
- [Galicia 5.Doce.2] no formalizado: Solo impone la justificación documental de los presupuestos y requisitos y un deber de información de las entidades beneficiarias a la Agencia Tributaria de Galicia (relación de personas físicas donantes en los primeros veinte días de cada año); no fija cuantía, base ni límite alguno de la deducción, por lo que no contiene una regla de cálculo comprobable.
- [Galicia 5.Diecisiete] no formalizado: El apartado está suprimido («Diecisiete. (Suprimido)»): no contiene ninguna regla de deducción vigente, ni cuantía ni límite de renta, que pueda formalizarse.
- [Galicia 5.Dieciocho.3] no formalizado: Solo impone requisitos documentales y de presentación previa a la autoliquidación, sin regla de cuantía ni de límite de renta; sus exigencias se recogen como requisitos en las fichas.
- [Galicia 5.Dieciocho.4] no formalizado: Solo exige que conste en la declaración el número de inscripción del certificado, sin regla de cuantía ni de límite de renta; se recoge como requisito en las fichas.
- [Galicia 5.Dieciocho.5] no formalizado: Establece una incompatibilidad con otra deducción, no una cuantía ni un límite de renta; se recoge como requisito y se resuelve al integrar todas las deducciones.
- [Galicia 5.Veinte.2] no formalizado: El apartado solo define qué obras tienen la consideración de rehabilitación (permisos y autorizaciones administrativas, y que el coste global supere el 25 % del precio de adquisición o del valor de mercado), sin fijar cuantía, base ni límite de renta de la deducción; el 25 % es un umbral definitorio del concepto, no un importe ni un límite de renta expresable con las reglas de la ficha.
- [Galicia 5.Veintidós.7] no formalizado: No contiene cuantía ni límite de renta: regula que la deducción no puede dar cuota autonómica negativa y permite arrastrar la cantidad no deducida a los cuatro ejercicios siguientes, reglas de aplicación que se integran con el resto de deducciones y no se pueden expresar con los campos de la ficha.
- [Galicia 5.Veintitrés.4] no formalizado: Solo regula cuándo no se pierde el derecho cuando el contrato dura menos de tres años (expectativa de alquiler, nuevo contrato en seis meses y suma de ambos periodos igual o superior a tres años): es una condición de mantenimiento del derecho, sin cuantía ni límite de renta que formalizar.
- [Galicia 5.Veintitrés.5] no formalizado: Contiene el límite de que la deducción no genere cuota autonómica negativa y la compensación del remanente en los cuatro ejercicios siguientes; son reglas de aplicación y de límite general de cuota que se integran al combinar todas las deducciones, no una cuantía propia de esta ficha.
-/

namespace LeyEspanola.Territorial.Fichas.Galicia

open LeyEspanola.IRPF
open LeyEspanola.Territorial.FichaDeduccion
open LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA (eurosConCentimos)

/-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] Nacimiento o adopción: 300 euros (renta alta).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo debe haber nacido o haber sido adoptado en el período impositivo.
* El hijo debe convivir con el contribuyente en la fecha de devengo del impuesto.

Cifras y su texto literal:
* `cuantia.por_unidad`: «300 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea mayor o igual de 22.000,01 euros»
* `limite_renta.desde`: «300 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea mayor o igual de 22.000,01 euros»

Duda: El texto no aclara si en este tramo de renta el orden del hijo modifica la cuantía: la letra a) fija 300 euros sin variante por orden, mientras que la letra b) prevé 1.200 y 2.400 euros para el segundo y el tercer hijo.
Caso: Segundo hijo nacido en parto simple y base imponible menos mínimos de 25.000 euros: el texto solo permite leer 300 euros, pero no dice expresamente que no se apliquen las cuantías por orden.
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3]. -/
def nacimiento300RentaAlta : Ficha :=
  { cuantia := .fija (euros 300) none
    limite := { desde := some (eurosConCentimos 22000 1) }
    seProrratea := true }

example : nacimiento300RentaAlta.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimiento300RentaAlta.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : nacimiento300RentaAlta.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimiento300RentaAlta.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 900 := by decide
example : nacimiento300RentaAlta.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimiento300RentaAlta.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimiento300RentaAlta.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] Nacimiento: parto múltiple.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo debe haber nacido en un parto múltiple en el período impositivo.
* El hijo debe convivir con el contribuyente en la fecha de devengo del impuesto.

Cifras y su texto literal:
* `cuantia.por_unidad`: «En caso de parto múltiple, esta deducción ascenderá a 360 euros por cada hijo.»
* `limite_renta.desde`: «300 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea mayor o igual de 22.000,01 euros» -/
def nacimientoPartoMultiple360 : Ficha :=
  { cuantia := .fija (euros 360) none
    limite := { desde := some (eurosConCentimos 22000 1) }
    seProrratea := true }

example : nacimientoPartoMultiple360.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoPartoMultiple360.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 720 := by decide
example : nacimientoPartoMultiple360.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoPartoMultiple360.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1080 := by decide
example : nacimientoPartoMultiple360.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoPartoMultiple360.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoPartoMultiple360.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 180 := by decide

/-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] Nacimiento o adopción: 360 euros (renta baja).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo debe haber nacido o haber sido adoptado en el período impositivo.
* El hijo debe convivir con el contribuyente en la fecha de devengo del impuesto.
* La cuantía de 360 euros es la que resulta cuando no procede la de 1.200 ni la de 2.400 euros por orden del hijo.

Cifras y su texto literal:
* `cuantia.por_unidad`: «360 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea menor o igual a 22.000 euros.»
* `limite_renta.individual`: «360 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea menor o igual a 22.000 euros.» -/
def nacimientoPrimerHijo360 : Ficha :=
  { cuantia := .fija (euros 360) none
    limite := { individual := some (euros 22000) }
    seProrratea := true }

example : nacimientoPrimerHijo360.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoPrimerHijo360.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 720 := by decide
example : nacimientoPrimerHijo360.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoPrimerHijo360.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1080 := by decide
example : nacimientoPrimerHijo360.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoPrimerHijo360.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoPrimerHijo360.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 180 := by decide

/-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] Nacimiento o adopción: segundo hijo.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo debe haber nacido o haber sido adoptado en el período impositivo.
* El hijo debe convivir con el contribuyente en la fecha de devengo del impuesto.
* El hijo nacido o adoptado debe ser el segundo hijo.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Esta cuantía será de 1.200 euros si se trata del segundo hijo y de 2.400 si se trata del tercer hijo o siguientes.»
* `limite_renta.individual`: «360 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea menor o igual a 22.000 euros.»

Duda: El texto no dice si el orden del hijo se cuenta solo entre los hijos nacidos o adoptados en el período impositivo o entre todos los hijos del contribuyente.
Caso: Familia con dos hijos anteriores y un tercer hijo nacido en el período, con base imponible menos mínimos de 20.000 euros: no se aclara si la deducción es de 2.400 euros (tercer hijo) o de 360 euros (primer hijo nacido en el período).
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3]. -/
def nacimientoSegundoHijo1200 : Ficha :=
  { cuantia := .fija (euros 1200) none
    limite := { individual := some (euros 22000) }
    seProrratea := true }

example : nacimientoSegundoHijo1200.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : nacimientoSegundoHijo1200.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoSegundoHijo1200.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoSegundoHijo1200.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 3600 := by decide
example : nacimientoSegundoHijo1200.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : nacimientoSegundoHijo1200.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoSegundoHijo1200.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 600 := by decide

/-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] Nacimiento o adopción: tercer hijo o siguientes.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo debe haber nacido o haber sido adoptado en el período impositivo.
* El hijo debe convivir con el contribuyente en la fecha de devengo del impuesto.
* El hijo nacido o adoptado debe ser el tercero o uno de los siguientes.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Esta cuantía será de 1.200 euros si se trata del segundo hijo y de 2.400 si se trata del tercer hijo o siguientes.»
* `limite_renta.individual`: «360 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea menor o igual a 22.000 euros.»

Duda: El texto no aclara si la cuantía de 2.400 euros se aplica a cada uno de los hijos del tercero en adelante cuando el parto es múltiple.
Caso: Parto de gemelos que son el tercer y cuarto hijo, con base imponible menos mínimos de 18.000 euros: no se aclara si la deducción total es de 4.800 euros (2.400 por cada uno) o de 2.400 euros por el conjunto.
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3]. -/
def nacimientoTercerHijoOSiguientes2400 : Ficha :=
  { cuantia := .fija (euros 2400) none
    limite := { individual := some (euros 22000) }
    seProrratea := true }

example : nacimientoTercerHijoOSiguientes2400.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoTercerHijoOSiguientes2400.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 4800 := by decide
example : nacimientoTercerHijoOSiguientes2400.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoTercerHijoOSiguientes2400.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 7200 := by decide
example : nacimientoTercerHijoOSiguientes2400.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoTercerHijoOSiguientes2400.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoTercerHijoOSiguientes2400.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 1200 := by decide

/-- [Galicia 5.Dos.2] [Galicia 5.Dos.3] Dos ejercicios siguientes: 300 euros.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La deducción se aplica en el primero y en el segundo período impositivo siguientes al del nacimiento o adopción.
* El hijo debe convivir con el contribuyente en la fecha de devengo del impuesto de cada uno de esos períodos.
* Se aplica con independencia del orden de nacimiento del hijo en este tramo de renta.

Cifras y su texto literal:
* `cuantia.por_unidad`: «300 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF esté comprendida entre 22.000,01 y 31.000 euros.»
* `limite_renta.individual`: «300 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF esté comprendida entre 22.000,01 y 31.000 euros.»
* `limite_renta.desde`: «300 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF esté comprendida entre 22.000,01 y 31.000 euros.» -/
def dosEjerciciosSiguientes300 : Ficha :=
  { cuantia := .fija (euros 300) none
    limite := { individual := some (euros 31000), desde := some (eurosConCentimos 22000 1) }
    seProrratea := true }

example : dosEjerciciosSiguientes300.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : dosEjerciciosSiguientes300.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : dosEjerciciosSiguientes300.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : dosEjerciciosSiguientes300.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 900 := by decide
example : dosEjerciciosSiguientes300.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : dosEjerciciosSiguientes300.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : dosEjerciciosSiguientes300.importe { gasto := euros 1000, baseImponible := euros 31000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : dosEjerciciosSiguientes300.importe { gasto := euros 1000, baseImponible := eurosConCentimos 31000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : dosEjerciciosSiguientes300.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Dos.2] [Galicia 5.Dos.3] Dos ejercicios siguientes: 360 euros.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La deducción se aplica en el primero y en el segundo período impositivo siguientes al del nacimiento o adopción.
* El hijo debe convivir con el contribuyente en la fecha de devengo del impuesto de cada uno de esos períodos.
* La cuantía de 360 euros es la que resulta cuando no procede la de 1.200 ni la de 2.400 euros por orden del hijo.

Cifras y su texto literal:
* `cuantia.por_unidad`: «360 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea menor o igual a 22.000 euros.»
* `limite_renta.individual`: «360 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea menor o igual a 22.000 euros.» -/
def dosEjerciciosSiguientesPrimerHijo360 : Ficha :=
  { cuantia := .fija (euros 360) none
    limite := { individual := some (euros 22000) }
    seProrratea := true }

example : dosEjerciciosSiguientesPrimerHijo360.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : dosEjerciciosSiguientesPrimerHijo360.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 720 := by decide
example : dosEjerciciosSiguientesPrimerHijo360.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : dosEjerciciosSiguientesPrimerHijo360.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1080 := by decide
example : dosEjerciciosSiguientesPrimerHijo360.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : dosEjerciciosSiguientesPrimerHijo360.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : dosEjerciciosSiguientesPrimerHijo360.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 180 := by decide

/-- [Galicia 5.Dos.2] [Galicia 5.Dos.3] Dos ejercicios siguientes: segundo hijo.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La deducción se aplica en el primero y en el segundo período impositivo siguientes al del nacimiento o adopción.
* El hijo debe convivir con el contribuyente en la fecha de devengo del impuesto de cada uno de esos períodos.
* El hijo debe ser el segundo hijo.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Esta cuantía será de 1.200 euros si se trata del segundo hijo y de 2.400 si se trata del tercer hijo o siguientes.»
* `limite_renta.individual`: «360 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea menor o igual a 22.000 euros.»

Duda: El texto no dice si el orden del hijo se cuenta solo entre los hijos nacidos o adoptados en el período impositivo o entre todos los hijos del contribuyente.
Caso: Segundo hijo nacido tras un primer hijo anterior, con base imponible menos mínimos de 21.000 euros en el primer ejercicio siguiente: no se aclara si la deducción es de 1.200 euros o de 360 euros.
Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.3]. -/
def dosEjerciciosSiguientesSegundoHijo1200 : Ficha :=
  { cuantia := .fija (euros 1200) none
    limite := { individual := some (euros 22000) }
    seProrratea := true }

example : dosEjerciciosSiguientesSegundoHijo1200.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : dosEjerciciosSiguientesSegundoHijo1200.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2400 := by decide
example : dosEjerciciosSiguientesSegundoHijo1200.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : dosEjerciciosSiguientesSegundoHijo1200.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 3600 := by decide
example : dosEjerciciosSiguientesSegundoHijo1200.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : dosEjerciciosSiguientesSegundoHijo1200.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : dosEjerciciosSiguientesSegundoHijo1200.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 600 := by decide

/-- [Galicia 5.Dos.2] [Galicia 5.Dos.3] Dos ejercicios siguientes: tercer hijo o siguientes.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La deducción se aplica en el primero y en el segundo período impositivo siguientes al del nacimiento o adopción.
* El hijo debe convivir con el contribuyente en la fecha de devengo del impuesto de cada uno de esos períodos.
* El hijo debe ser el tercero o uno de los siguientes.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Esta cuantía será de 1.200 euros si se trata del segundo hijo y de 2.400 si se trata del tercer hijo o siguientes.»
* `limite_renta.individual`: «360 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea menor o igual a 22.000 euros.» -/
def dosEjerciciosSiguientesTercerHijoOSiguientes2400 : Ficha :=
  { cuantia := .fija (euros 2400) none
    limite := { individual := some (euros 22000) }
    seProrratea := true }

example : dosEjerciciosSiguientesTercerHijoOSiguientes2400.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : dosEjerciciosSiguientesTercerHijoOSiguientes2400.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 4800 := by decide
example : dosEjerciciosSiguientesTercerHijoOSiguientes2400.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : dosEjerciciosSiguientesTercerHijoOSiguientes2400.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 7200 := by decide
example : dosEjerciciosSiguientesTercerHijoOSiguientes2400.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : dosEjerciciosSiguientesTercerHijoOSiguientes2400.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : dosEjerciciosSiguientesTercerHijoOSiguientes2400.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 1200 := by decide

/-- [Galicia 5.Tres.1] [Galicia 5.Tres.3] Deducción por dos descendientes.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Tener dos descendientes que generen a favor del contribuyente el derecho a aplicar el mínimo por descendientes.
* El requisito se cumple en la fecha de devengo del impuesto.

Cifras y su texto literal:
* `cuantia.por_unidad`: «podrá deducir de la cuota íntegra autonómica la cantidad de 250 euros»

Duda: El texto no aclara si el importe es único por contribuyente o si se repite por cada par de descendientes que genere el mínimo.
Caso: Contribuyente con cuatro descendientes a cargo: 250 euros una sola vez o 500 euros por dos pares.
Fuente: [Galicia 5.Tres.1] [Galicia 5.Tres.3]. -/
def dosDescendientes : Ficha :=
  { cuantia := .fija (euros 250) none
    seProrratea := true }

example : dosDescendientes.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : dosDescendientes.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 500 := by decide
example : dosDescendientes.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : dosDescendientes.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 750 := by decide
example : dosDescendientes.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 125 := by decide

/-- [Galicia 5.Tres.2] [Galicia 5.Tres.3] Deducción por familia numerosa de hasta dos hijos.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Poseer el título de familia numerosa en la fecha de devengo del impuesto.
* Tratarse de una familia numerosa de hasta dos hijos/as.
* No disfrutar del título de familia numerosa de categoría especial.

Cifras y su texto literal:
* `cuantia.por_unidad`: «en caso de que se trate de familias de hasta dos hijos/as, 250 euros, salvo que disfruten del título de categoría especial, en cuyo caso será de 400 euros»

Duda: El texto no concreta qué familias numerosas quedan en «hasta dos hijos/as» ni si el importe es único o por hijo/a.
Caso: Familia numerosa de dos hijos/as: 250 euros en total o 250 euros por cada hijo/a.
Fuente: [Galicia 5.Tres.2] [Galicia 5.Tres.3]. -/
def familiaNumerosaHastaDosHijos : Ficha :=
  { cuantia := .fija (euros 250) none
    seProrratea := true }

example : familiaNumerosaHastaDosHijos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : familiaNumerosaHastaDosHijos.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 500 := by decide
example : familiaNumerosaHastaDosHijos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : familiaNumerosaHastaDosHijos.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 750 := by decide
example : familiaNumerosaHastaDosHijos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 125 := by decide

/-- [Galicia 5.Tres.2] [Galicia 5.Tres.3] Deducción por familia numerosa de categoría especial de hasta dos hijos.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Poseer el título de familia numerosa en la fecha de devengo del impuesto.
* Disfrutar del título de familia numerosa de categoría especial.
* Tratarse de una familia numerosa de hasta dos hijos/as.

Cifras y su texto literal:
* `cuantia.por_unidad`: «salvo que disfruten del título de categoría especial, en cuyo caso será de 400 euros»

Duda: No se fija un importe propio para la categoría especial en el resto de los casos (más de dos hijos/as), porque el incremento por hijo/a no distingue categorías.
Caso: Familia numerosa de categoría especial con tres hijos/as: ¿400 euros más el incremento por hijo/a, o solo el incremento del apartado 2.b)?
Fuente: [Galicia 5.Tres.2] [Galicia 5.Tres.3]. -/
def familiaNumerosaCategoriaEspecial : Ficha :=
  { cuantia := .fija (euros 400) none
    seProrratea := true }

example : familiaNumerosaCategoriaEspecial.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : familiaNumerosaCategoriaEspecial.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 800 := by decide
example : familiaNumerosaCategoriaEspecial.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : familiaNumerosaCategoriaEspecial.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1200 := by decide
example : familiaNumerosaCategoriaEspecial.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 200 := by decide

/-- [Galicia 5.Cuatro] Deducción por acogimiento familiar de menores.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El menor debe estar en régimen de acogimiento familiar simple, permanente, provisional o preadoptivo, administrativo o judicial.
* El acogimiento debe estar formalizado por el órgano competente en materia de menores de la Xunta de Galicia.
* No da derecho a la deducción el acogimiento familiar preadoptivo cuando se produce la adopción del menor durante el periodo impositivo.

Cifras y su texto literal:
* `cuantia.por_unidad`: «la cantidad de 300 euros por cada menor en régimen de acogimiento familiar simple»

Duda: El texto no dice si la deducción se reduce cuando el acogimiento no abarca todo el periodo impositivo ni cómo calcular la parte proporcional.
Caso: Menor acogido solo durante seis meses del año: el texto no aclara si corresponden 300 euros íntegros o su parte proporcional.
Fuente: [Galicia 5.Cuatro].

Duda: El prorrateo se menciona solo para matrimonios y parejas de hecho que optan por declaración individual, sin decir cómo se aplica el importe en tributación conjunta.
Caso: Matrimonio con un menor acogido que tributa conjuntamente: el texto no indica si la deducción es de 300 euros en la declaración única.
Fuente: [Galicia 5.Cuatro]. -/
def acogimiento : Ficha :=
  { cuantia := .fija (euros 300) none
    seProrratea := true }

example : acogimiento.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : acogimiento.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : acogimiento.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : acogimiento.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 900 := by decide
example : acogimiento.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Cinco] Deducción por cuidado de hijos menores de tres años.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Los contribuyentes deben tener que dejar a sus hijos menores al cuidado de una persona empleada del hogar o en escuelas infantiles por motivos de trabajo, por cuenta propia o ajena.
* En la fecha de devengo del impuesto los hijos deben tener tres o menos años de edad.
* Ambos padres deben realizar una actividad por cuenta propia o ajena por la que estén dados de alta en el régimen correspondiente de la Seguridad Social o mutualidad.
* Si la deducción se aplica por gastos de una persona empleada del hogar, esta debe estar dada de alta en el régimen correspondiente de la Seguridad Social.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir de la cuota íntegra autonómica el 30 % de las cantidades satisfechas en el período»
* `cuantia.tope_individual`: «con el límite máximo de 400 euros»
* `limite_renta.individual`: «no exceda 22.000 euros en tributación individual»
* `limite_renta.conjunta`: «o 31.000 euros en tributación conjunta»

Duda: El texto no aclara si el límite de 400 euros es un máximo por declarante y ejercicio o un máximo por cada hijo cuidado.
Caso: Dos hijos de tres o menos años en escuela infantil con 1.500 euros de gasto cada uno: con tope único la deducción es 400 euros; con tope por hijo, 800 euros.
Fuente: [Galicia 5.Cinco].

Duda: El texto no precisa qué partidas de las satisfechas a la escuela infantil o a la persona empleada del hogar son deducibles.
Caso: Un gasto de comedor o de matrícula facturado por la escuela infantil dentro del mismo periodo: se desconoce si entra en «las cantidades satisfechas».
Fuente: [Galicia 5.Cinco]. -/
def cuidadoDeHijosMenores : Ficha :=
  { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 400) }
    limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
    seProrratea := true }

example : cuidadoDeHijosMenores.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoDeHijosMenores.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 400 := by decide
example : cuidadoDeHijosMenores.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : cuidadoDeHijosMenores.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoDeHijosMenores.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoDeHijosMenores.importe { gasto := euros 1000, baseImponible := euros 31000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 300 := by decide
example : cuidadoDeHijosMenores.importe { gasto := euros 1000, baseImponible := eurosConCentimos 31000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : cuidadoDeHijosMenores.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Cinco] Deducción por cuidado de hijos menores de tres años con dos o más hijos.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Los contribuyentes deben tener dos o más hijos.
* Los contribuyentes deben tener que dejar a sus hijos menores al cuidado de una persona empleada del hogar o en escuelas infantiles por motivos de trabajo, por cuenta propia o ajena.
* En la fecha de devengo del impuesto los hijos deben tener tres o menos años de edad.
* Ambos padres deben realizar una actividad por cuenta propia o ajena por la que estén dados de alta en el régimen correspondiente de la Seguridad Social o mutualidad.
* Si la deducción se aplica por gastos de una persona empleada del hogar, esta debe estar dada de alta en el régimen correspondiente de la Seguridad Social.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir de la cuota íntegra autonómica el 30 % de las cantidades satisfechas en el período»
* `cuantia.tope_individual`: «y 600 euros si tienen dos o más hijos»
* `limite_renta.individual`: «no exceda 22.000 euros en tributación individual»
* `limite_renta.conjunta`: «o 31.000 euros en tributación conjunta»

Duda: El texto no aclara si los dos o más hijos deben ser todos menores de tres años o si basta con que existan dos hijos y uno de ellos sea el menor cuidado.
Caso: Un hijo de dos años en escuela infantil y otro de diez años: se desconoce si procede el tope de 600 euros o el de 400 euros.
Fuente: [Galicia 5.Cinco].

Duda: El texto no dice si el mayor tope de 600 euros se aplica una sola vez por ejercicio y declarante o por cada hijo cuidado.
Caso: Tres hijos de tres o menos años con 2.000 euros de gasto cada uno: con tope único la deducción es 600 euros; con tope por hijo, 1.800 euros.
Fuente: [Galicia 5.Cinco]. -/
def cuidadoDeHijosMenoresDosOMasHijos : Ficha :=
  { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 600) }
    limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
    seProrratea := true }

example : cuidadoDeHijosMenoresDosOMasHijos.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoDeHijosMenoresDosOMasHijos.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : cuidadoDeHijosMenoresDosOMasHijos.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : cuidadoDeHijosMenoresDosOMasHijos.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoDeHijosMenoresDosOMasHijos.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoDeHijosMenoresDosOMasHijos.importe { gasto := euros 1000, baseImponible := euros 31000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 300 := by decide
example : cuidadoDeHijosMenoresDosOMasHijos.importe { gasto := euros 1000, baseImponible := eurosConCentimos 31000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : cuidadoDeHijosMenoresDosOMasHijos.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Seis] Deducción por sujetos pasivos discapacitados de edad igual o superior a sesenta y cinco años que precisen ayuda de terceras personas.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe tener una edad igual o superior a sesenta y cinco años.
* El contribuyente debe estar afectado por un grado de discapacidad igual o superior al 65 %.
* El contribuyente debe precisar ayuda de terceras personas.
* Debe acreditarse la necesidad de la ayuda de terceras personas.
* El contribuyente no puede ser usuario de residencias públicas o concertadas de la Comunidad Autónoma de Galicia.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir de la cuota íntegra autonómica el 10 % de las cantidades satisfechas a los terceros»
* `cuantia.tope_individual`: «con un límite máximo de 600 euros»
* `limite_renta.individual`: «no exceda de 22.000 euros en tributación individual o de 31.000 euros en tributación conjunta»
* `limite_renta.conjunta`: «no exceda de 22.000 euros en tributación individual o de 31.000 euros en tributación conjunta»

Duda: El texto no aclara si el límite máximo de 600 euros es por contribuyente o por unidad familiar en tributación conjunta.
Caso: Matrimonio en tributación conjunta en el que ambos cónyuges cumplen los requisitos y satisfacen cantidades a terceros: el resultado es una deducción de 600 euros o de hasta 1.200 euros.
Fuente: [Galicia 5.Seis].

Duda: El texto no indica si las cantidades satisfechas a los terceros deben corresponder al periodo impositivo completo o prorratearse por días o meses.
Caso: Contribuyente que cumple los requisitos y empieza a precisar la ayuda en septiembre: no se sabe si la base de deducción es el gasto anual o solo la parte proporcional.
Fuente: [Galicia 5.Seis]. -/
def discapacitadosMayoresDeSesentaYCincoConAyudaDeTercerasPersonas : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1000, topeIndividual := some (euros 600) }
    limite := { individual := some (euros 22000), conjunta := some (euros 31000) } }

example : discapacitadosMayoresDeSesentaYCincoConAyudaDeTercerasPersonas.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : discapacitadosMayoresDeSesentaYCincoConAyudaDeTercerasPersonas.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : discapacitadosMayoresDeSesentaYCincoConAyudaDeTercerasPersonas.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : discapacitadosMayoresDeSesentaYCincoConAyudaDeTercerasPersonas.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : discapacitadosMayoresDeSesentaYCincoConAyudaDeTercerasPersonas.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : discapacitadosMayoresDeSesentaYCincoConAyudaDeTercerasPersonas.importe { gasto := euros 1000, baseImponible := euros 31000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 100 := by decide
example : discapacitadosMayoresDeSesentaYCincoConAyudaDeTercerasPersonas.importe { gasto := euros 1000, baseImponible := eurosConCentimos 31000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : discapacitadosMayoresDeSesentaYCincoConAyudaDeTercerasPersonas.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 100 := by decide

/-- [Galicia 5.Siete] Deducción por alquiler de vivienda habitual.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Que la edad del contribuyente, en la fecha de devengo del impuesto, sea igual o inferior a 35 años.
* Que la fecha del contrato de arrendamiento sea posterior al 1 de enero de 2003.
* Que se hubiese constituido el depósito de la fianza del artículo 36.1 de la Ley 29/1994 en el Instituto Gallego de la Vivenda y Suelo, o se posea copia compulsada de la denuncia presentada ante dicho organismo por no entregar el justificante la persona arrendadora.
* Que las cantidades satisfechas lo sean en concepto de alquiler de la vivienda habitual del contribuyente.
* En caso de tributación conjunta, el requisito de edad debe cumplirlo al menos uno de los cónyuges o, en su caso, el padre o la madre.

Cifras y su texto literal:
* `cuantia.porcentaje`: «El contribuyente podrá deducir de la cuota íntegra autonómica el 10 %»
* `cuantia.tope_por_unidad`: «con un límite de 300 euros por contrato de arrendamiento»
* `limite_renta.individual`: «no sea superior a 22.000 euros»

Duda: El texto fija el límite «por contrato de arrendamiento», pero no aclara qué ocurre si en el mismo período impositivo el contribuyente tiene más de un contrato (por ejemplo, por traslado de vivienda dentro del año).
Caso: Contribuyente de 30 años que alquila una vivienda de enero a junio y otra de julio a diciembre, con base imponible de 20.000 euros: el texto no permite decidir si el tope es de 300 euros en total o de 300 euros por cada contrato (600 euros).
Fuente: [Galicia 5.Siete]. -/
def alquilerViviendaHabitual : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1000, topePorUnidad := some (euros 300) }
    limite := { individual := some (euros 22000) }
    seProrratea := true }

example : alquilerViviendaHabitual.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : alquilerViviendaHabitual.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : alquilerViviendaHabitual.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : alquilerViviendaHabitual.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 900 := by decide
example : alquilerViviendaHabitual.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : alquilerViviendaHabitual.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : alquilerViviendaHabitual.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 50 := by decide

/-- [Galicia 5.Siete] Deducción por alquiler de vivienda habitual con dos o más hijos menores de edad.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Que el contribuyente tenga dos o más hijos menores de edad.
* Que la edad del contribuyente, en la fecha de devengo del impuesto, sea igual o inferior a 35 años.
* Que la fecha del contrato de arrendamiento sea posterior al 1 de enero de 2003.
* Que se hubiese constituido el depósito de la fianza del artículo 36.1 de la Ley 29/1994 en el Instituto Gallego de la Vivenda y Suelo, o se posea copia compulsada de la denuncia presentada ante dicho organismo por no entregar el justificante la persona arrendadora.
* Que las cantidades satisfechas lo sean en concepto de alquiler de la vivienda habitual del contribuyente.
* En caso de tributación conjunta, el requisito de edad debe cumplirlo al menos uno de los cónyuges o, en su caso, el padre o la madre.

Cifras y su texto literal:
* `cuantia.porcentaje`: «que será del 20 % con un límite de 600 euros si tiene dos o más hijos menores de edad»
* `cuantia.tope_por_unidad`: «con un límite de 600 euros si tiene dos o más hijos menores de edad»
* `limite_renta.individual`: «no sea superior a 22.000 euros»

Duda: El texto no aclara si basta con que los hijos menores de edad existan a lo largo del período o si deben serlo a la fecha de devengo, ni si deben convivir con el arrendatario.
Caso: Contribuyente de 34 años, con dos hijos que cumplen 18 años en marzo del ejercicio: el texto no permite decidir si procede el 20 % con tope de 600 euros o el 10 % con tope de 300 euros.
Fuente: [Galicia 5.Siete]. -/
def alquilerViviendaHabitualDosHijos : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2000, topePorUnidad := some (euros 600) }
    limite := { individual := some (euros 22000) }
    seProrratea := true }

example : alquilerViviendaHabitualDosHijos.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : alquilerViviendaHabitualDosHijos.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1200 := by decide
example : alquilerViviendaHabitualDosHijos.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : alquilerViviendaHabitualDosHijos.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1800 := by decide
example : alquilerViviendaHabitualDosHijos.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : alquilerViviendaHabitualDosHijos.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : alquilerViviendaHabitualDosHijos.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 100 := by decide

/-- [Galicia 5.Siete] Deducción por alquiler de vivienda habitual con discapacidad igual o superior al 33 %.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Que el arrendatario tenga reconocido un grado de discapacidad igual o superior al 33 %.
* Que la edad del contribuyente, en la fecha de devengo del impuesto, sea igual o inferior a 35 años.
* Que la fecha del contrato de arrendamiento sea posterior al 1 de enero de 2003.
* Que se hubiese constituido el depósito de la fianza del artículo 36.1 de la Ley 29/1994 en el Instituto Gallego de la Vivenda y Suelo, o se posea copia compulsada de la denuncia presentada ante dicho organismo por no entregar el justificante la persona arrendadora.
* Que las cantidades satisfechas lo sean en concepto de alquiler de la vivienda habitual del contribuyente.
* En caso de tributación conjunta, el requisito de edad debe cumplirlo al menos uno de los cónyuges o, en su caso, el padre o la madre.

Cifras y su texto literal:
* `cuantia.porcentaje`: «que será del 20 % con un límite de 600 euros si tiene dos o más hijos menores de edad»
* `cuantia.porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán en el caso de que el arrendatario tenga reconocido un grado de discapacidad igual o superior al 33 %»
* `cuantia.tope_por_unidad`: «con un límite de 600 euros si tiene dos o más hijos menores de edad»
* `cuantia.tope_por_unidad`: «Las cuantías fijadas por esta deducción se duplicarán en el caso de que el arrendatario tenga reconocido un grado de discapacidad igual o superior al 33 %»
* `limite_renta.individual`: «no sea superior a 22.000 euros»

Duda: El texto duplica «las cuantías fijadas por esta deducción» por discapacidad, pero no dice si esa duplicación se acumula a la variante agravada por tener dos o más hijos menores de edad (duplicar el 20 % y los 600 euros) o si ambas reglas se aplican sobre la misma base sin acumularse.
Caso: Arrendatario de 33 años con dos hijos menores de edad y grado de discapacidad del 40 %, que paga 3.500 euros de alquiler y tiene una base imponible de 21.000 euros: el texto no permite decidir entre 20 % con tope de 600 euros (600 euros), 40 % con tope de 1.200 euros (1.200 euros) o 20 % con tope de 1.200 euros (700 euros).
Fuente: [Galicia 5.Siete].

Duda: El texto duplica las cuantías cuando el arrendatario tiene la discapacidad, pero no aclara si basta con que la discapacidad la tenga cualquier otro miembro de la unidad familiar que conviva en la vivienda.
Caso: Contribuyente de 30 años sin discapacidad reconocida cuyo cónyuge tiene un grado del 35 %: el texto no permite decidir si la deducción es de 10 % con tope de 300 euros o duplicada a 20 % con tope de 600 euros.
Fuente: [Galicia 5.Siete]. -/
def alquilerViviendaHabitualDiscapacidad : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2000, topePorUnidad := some (euros 600) }
    limite := { individual := some (euros 22000) }
    seProrratea := true }

example : alquilerViviendaHabitualDiscapacidad.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : alquilerViviendaHabitualDiscapacidad.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1200 := by decide
example : alquilerViviendaHabitualDiscapacidad.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : alquilerViviendaHabitualDiscapacidad.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1800 := by decide
example : alquilerViviendaHabitualDiscapacidad.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : alquilerViviendaHabitualDiscapacidad.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : alquilerViviendaHabitualDiscapacidad.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 100 := by decide

/-- [Galicia 5.Ocho] Gastos dirigidos al uso de nuevas tecnologías en los hogares gallegos.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe acceder a internet durante el ejercicio mediante la contratación de líneas de alta velocidad.
* La deducción se aplica únicamente en el ejercicio en que se suscribe el contrato de conexión a líneas de alta velocidad.
* La línea de alta velocidad contratada debe estar destinada al uso exclusivo del hogar.
* La línea contratada no puede estar vinculada al ejercicio de cualquier actividad empresarial o profesional.
* No se aplica si el contrato de conexión supone simplemente un cambio de compañía prestadora del servicio y el contrato con la compañía anterior se realizó en otro ejercicio.
* No se aplica cuando se contrata la conexión a una línea de alta velocidad y el contribuyente mantiene al mismo tiempo otras líneas contratadas en ejercicios anteriores.
* Los gastos deducibles son la cuota de alta y las cuotas mensuales satisfechas.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir de la cuota íntegra autonómica el 30% de las cantidades satisfechas»
* `cuantia.tope_individual`: «con un límite máximo de 100 euros»

Duda: El texto no aclara si el límite máximo de 100 euros es por contribuyente o por hogar cuando dos contribuyentes de la misma familia presentan declaraciones individuales y ambos figuran como titulares del contrato.
Caso: Matrimonio en tributación individual, ambos titulares del contrato de alta velocidad: con tope por contribuyente deducen 100 euros cada uno; con tope por hogar solo 100 euros en total.
Fuente: [Galicia 5.Ocho].

Duda: El texto no dice si el 30 % se aplica a las cuotas mensuales devengadas en el mismo ejercicio de la firma del contrato o solo a las satisfechas en ese ejercicio.
Caso: Contrato firmado en diciembre: las cuotas mensuales de los meses siguientes se pagan ya en el ejercicio siguiente.
Fuente: [Galicia 5.Ocho]. -/
def gastosUsoNuevasTecnologiasHogaresGallegos : Ficha :=
  { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 100) } }

example : gastosUsoNuevasTecnologiasHogaresGallegos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : gastosUsoNuevasTecnologiasHogaresGallegos.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 100 := by decide
example : gastosUsoNuevasTecnologiasHogaresGallegos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : gastosUsoNuevasTecnologiasHogaresGallegos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 100 := by decide

/-- [Galicia 5.Nueve.1] Inversión en acciones o participaciones de entidades nuevas o de reciente creación.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La inversión consiste en la adquisición de acciones o participaciones sociales como consecuencia de acuerdos de constitución de sociedades o de ampliación de capital en sociedades anónimas, limitadas, sociedades laborales y cooperativas.
* La participación del contribuyente, computada junto con la del cónyuge o personas unidas por razón de parentesco en línea directa o colateral por consanguinidad o afinidad hasta el tercer grado incluido, debe mantenerse dentro de los límites mínimo y máximo del capital social o de los derechos de voto en todo momento y durante los años siguientes a la constitución o ampliación.
* El límite máximo de participación no se aplica a las sociedades laborales o cooperativas compuestas únicamente por dos personas socias mientras se mantenga esa circunstancia.
* La entidad debe tener el domicilio social y fiscal en Galicia y mantenerlo durante los años siguientes a la constitución o ampliación.
* La entidad debe desempeñar una actividad económica durante los años siguientes a la constitución o ampliación y no tener por actividad principal la gestión de un patrimonio mobiliario o inmobiliario.
* La entidad debe contar, como mínimo, con una persona ocupada con contrato laboral y a jornada completa, dada de alta en el régimen general de la Seguridad Social y con residencia habitual en Galicia, durante los años siguientes a la constitución o ampliación.
* En caso de ampliación de capital, la sociedad mercantil debió de haberse constituido en los años anteriores a la fecha de la ampliación y su plantilla media con residencia habitual en Galicia debe incrementarse en, al menos, una persona respecto de la de los doce meses anteriores y mantenerse durante un periodo adicional.
* Las operaciones en que sea de aplicación la deducción deben formalizarse en escritura pública, especificando la identidad de los inversores y el importe de la inversión respectiva.
* Las participaciones adquiridas deben mantenerse en el patrimonio del contribuyente durante el periodo mínimo exigido tras la constitución o ampliación.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 30 % de las cantidades invertidas durante el ejercicio»
* `cuantia.tope_individual`: «en la cuota íntegra autonómica, y con límite de 6.000 euros» -/
def inversionEnEntidadesNuevasORecienteCreacion : Ficha :=
  { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 6000) } }

example : inversionEnEntidadesNuevasORecienteCreacion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : inversionEnEntidadesNuevasORecienteCreacion.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 6000 := by decide
example : inversionEnEntidadesNuevasORecienteCreacion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionEnEntidadesNuevasORecienteCreacion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 300 := by decide

/-- [Galicia 5.Nueve.2] Incremento por inversión en entidades nuevas o de reciente creación (pymes innovadoras, IEBT o participadas por universidades y organismos de investigación).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Deben cumplirse todos los requisitos del número 1 de este artículo.
* La sociedad debe acreditar ser pequeña y mediana empresa innovadora de acuerdo con lo dispuesto en la Orden ECC/1087/2015, de 5 de junio.
* Alternativamente, la sociedad debe acreditar ser sociedad promotora de un proyecto empresarial que haya accedido a la calificación como iniciativa de empleo de base tecnológica, de conformidad con el Decreto 56/2007, de 15 de marzo, con inscripción en el Registro administrativo de Iniciativas Empresariales de Base Tecnológica.
* Alternativamente, la sociedad debe estar participada por universidades u organismos de investigación.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrá incrementarse en un 15 % adicional»
* `cuantia.tope_individual`: «con límite de 9.000 euros»

Duda: el texto no aclara si el 15 % adicional se suma en puntos porcentuales al 30 % del número 1 o si incrementa ese 30 % en un 15 %.
Caso: una inversión de 10.000 euros: si se suma en puntos, la deducción es de 4.500 euros; si se aplica sobre el 30 %, es de 3.450 euros.
Fuente: [Galicia 5.Nueve.2].

Duda: el texto no aclara si el límite de 9.000 euros del incremento opera sobre la deducción incrementada o se acumula al límite de 6.000 euros del número 1.
Caso: una inversión de 40.000 euros: el tope conjunto sería 9.000 euros si el incremento absorbe el límite anterior, o 15.000 euros si ambos límites se suman.
Fuente: [Galicia 5.Nueve.2]. -/
def inversionEnEntidadesNuevasORecienteCreacionIncremento : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 9000) } }

example : inversionEnEntidadesNuevasORecienteCreacionIncremento.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : inversionEnEntidadesNuevasORecienteCreacionIncremento.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 9000 := by decide
example : inversionEnEntidadesNuevasORecienteCreacionIncremento.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionEnEntidadesNuevasORecienteCreacionIncremento.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Diez.1] Inversión en capital de entidades nuevas o de reciente creación.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La inversión se materializa mediante acuerdos de constitución de sociedades o de ampliación de capital en sociedades anónimas, limitadas, sociedades laborales o cooperativas.
* La participación del contribuyente, computada junto con la del cónyuge o de las personas unidas por razón de parentesco en línea directa o colateral, se mantiene entre el mínimo y el máximo de capital social o de derechos de voto que fija el apartado, en todo momento y durante el plazo posterior de mantenimiento.
* La entidad tiene su domicilio social y fiscal en Galicia y lo mantiene durante el plazo posterior a la constitución o ampliación.
* La entidad desempeña una actividad económica durante el plazo posterior a la constitución o ampliación y no tiene por actividad principal la gestión de un patrimonio mobiliario o inmobiliario.
* La entidad cuenta como mínimo con una persona ocupada con contrato laboral y a jornada completa, dada de alta en el régimen general de la Seguridad Social y con residencia habitual en Galicia.
* El contrato de esa persona tiene la duración mínima exigida y se formaliza dentro del plazo posterior a la constitución o ampliación, salvo en el caso de sociedades laborales o sociedades cooperativas.
* Si la inversión se realiza mediante ampliación de capital, la sociedad se constituyó dentro del plazo previo exigido y su plantilla media con residencia habitual en Galicia se incrementó en la cuantía exigida respecto de la de los meses anteriores, manteniéndose el incremento durante el periodo adicional, salvo en el caso de sociedades laborales o sociedades cooperativas.
* El contribuyente puede formar parte del consejo de administración de la sociedad, pero no lleva a cabo funciones ejecutivas ni de dirección ni mantiene una relación laboral con la entidad durante el plazo fijado, salvo en el caso de sociedades laborales o sociedades cooperativas.
* La operación se formaliza en escritura pública en la que se especifica la identidad de los contribuyentes que aplican la deducción y el importe de la operación.
* Las participaciones adquiridas se mantienen en el patrimonio del contribuyente durante el periodo mínimo exigido.
* La deducción resulta incompatible, para las mismas inversiones, con las deducciones previstas en los números 9 y 11 de este artículo.

Cifras y su texto literal:
* `cuantia.porcentaje`: «El 30 % de las cantidades invertidas durante el ejercicio en la adquisición de capital social»
* `cuantia.tope_individual`: «con límite conjunto de 20.000 euros»

Duda: El límite de 20.000 euros es conjunto para las cantidades invertidas en capital y para las prestadas o garantizadas, pero el texto no dice cómo se reparte entre ambas deducciones.
Caso: Un contribuyente invierte 100.000 euros en capital y presta otros 100.000: la suma de las dos deducciones daría 60.000 euros, pero solo caben 20.000 en total entre las dos.
Fuente: [Galicia 5.Diez.1]. -/
def inversionCapitalEntidadesNuevas : Ficha :=
  { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 20000) } }

example : inversionCapitalEntidadesNuevas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : inversionCapitalEntidadesNuevas.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 20000 := by decide
example : inversionCapitalEntidadesNuevas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionCapitalEntidadesNuevas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 300 := by decide

/-- [Galicia 5.Diez.1] Préstamos y garantías a entidades nuevas o de reciente creación.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La deducción se aplica sobre las cantidades prestadas durante el ejercicio y sobre las cantidades garantizadas personalmente por el contribuyente a las mismas entidades.
* El préstamo se otorga o la garantía se constituye en el mismo ejercicio en el que se procede a la constitución de la sociedad o a la ampliación de capital de la misma.
* El importe prestado o garantizado por el contribuyente supera el porcentaje mínimo del patrimonio neto de la sociedad que fija el apartado.
* Si el contribuyente tiene participación en el capital, esta no supera el máximo que fija el apartado, con los mismos límites temporales.
* La entidad tiene su domicilio social y fiscal en Galicia y lo mantiene durante el plazo posterior a la constitución o ampliación.
* La entidad desempeña una actividad económica durante el plazo posterior a la constitución o ampliación y no tiene por actividad principal la gestión de un patrimonio mobiliario o inmobiliario.
* La entidad cuenta como mínimo con una persona ocupada con contrato laboral y a jornada completa, dada de alta en el régimen general de la Seguridad Social y con residencia habitual en Galicia.
* Si el préstamo o la garantía se realiza en el ejercicio de una ampliación de capital, la sociedad se constituyó dentro del plazo previo exigido y su plantilla media con residencia habitual en Galicia se incrementó en la cuantía exigida, manteniéndose el incremento durante el periodo adicional, salvo en el caso de sociedades laborales o sociedades cooperativas.
* El contribuyente puede formar parte del consejo de administración, pero no lleva a cabo funciones ejecutivas ni de dirección ni mantiene relación laboral con la entidad durante el plazo fijado, salvo en el caso de sociedades laborales o sociedades cooperativas.
* La operación se formaliza en escritura pública en la que se especifica la identidad de los contribuyentes que aplican la deducción y el importe de la operación.
* El préstamo tiene un plazo superior al mínimo exigido y no se amortiza por encima del porcentaje anual máximo del principal prestado.
* La garantía se extiende a todo el tiempo de vigencia de la operación garantizada, con la duración mínima exigida.
* La deducción resulta incompatible, para las mismas inversiones, con las deducciones previstas en los números 9 y 11 de este artículo.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrá deducirse el 30 % de las cantidades prestadas durante el ejercicio»
* `cuantia.tope_individual`: «con límite conjunto de 20.000 euros»

Duda: El límite de 20.000 euros es conjunto para las dos modalidades del apartado, y el texto no aclara si las cantidades garantizadas se computan por el importe garantizado o por el riesgo efectivo asumido.
Caso: Un contribuyente garantiza personalmente un préstamo de 200.000 euros del que la sociedad solo ha dispuesto de 50.000: según se compute el importe garantizado o el dispuesto, la base de la deducción pasa de 60.000 a 15.000 euros.
Fuente: [Galicia 5.Diez.1]. -/
def prestamosYGarantiasEntidadesNuevas : Ficha :=
  { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 20000) } }

example : prestamosYGarantiasEntidadesNuevas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : prestamosYGarantiasEntidadesNuevas.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 20000 := by decide
example : prestamosYGarantiasEntidadesNuevas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : prestamosYGarantiasEntidadesNuevas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 300 := by decide

/-- [Galicia 5.Diez.2] Incremento adicional para pymes innovadoras, iniciativas de base tecnológica y sociedades participadas por universidades u organismos de investigación.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Se cumplen, además, todos los requisitos del número anterior.
* Se da alguna de estas circunstancias: que la sociedad acredite ser pequeña o mediana empresa innovadora conforme a la Orden ECC/1087/2015; que acredite ser sociedad promotora de un proyecto empresarial con calificación como iniciativa de empleo de base tecnológica inscrita en el registro administrativo correspondiente; o que la sociedad esté participada por universidades u organismos de investigación.
* Las circunstancias de los apartados a) y b) del número anterior solo se refieren a la adquisición de acciones o participaciones como consecuencia de acuerdos de constitución o de ampliación de capital.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán incrementarse en un 15 % adicional, con límite de 35.000 euros»
* `cuantia.tope_individual`: «con límite de 35.000 euros, cuando»

Duda: El texto dice que la deducción se incrementa «en un 15 % adicional» sin precisar si son puntos porcentuales sobre el porcentaje del número anterior o un incremento relativo de la deducción.
Caso: Con una inversión de 10.000 euros, quince puntos porcentuales añadirían 1.500 euros de deducción, mientras que un 15 % sobre el 30 % añadiría 450 euros.
Fuente: [Galicia 5.Diez.2].

Duda: No se aclara si el límite de 35.000 euros de la deducción incrementada sustituye al límite conjunto de 20.000 euros del número anterior o se suma a él.
Caso: Un contribuyente con 200.000 euros invertidos en una pyme innovadora: si el tope incrementado absorbe el general, deduce 35.000 euros; si no, la cifra cambia.
Fuente: [Galicia 5.Diez.2]. -/
def incrementoPorEmpresasInnovadorasYParticipadas : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 35000) } }

example : incrementoPorEmpresasInnovadorasYParticipadas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : incrementoPorEmpresasInnovadorasYParticipadas.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 35000 := by decide
example : incrementoPorEmpresasInnovadorasYParticipadas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : incrementoPorEmpresasInnovadorasYParticipadas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Once.1] [Galicia 5.Once.2] Inversión en acciones de empresas en expansión del mercado alternativo bolsista.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La inversión consiste en la adquisición de acciones como consecuencia de acuerdos de ampliación de capital suscritos por medio del segmento de empresas en expansión del mercado alternativo bolsista.
* La participación conseguida por el contribuyente en la sociedad objeto de la inversión no puede ser superior al 10 % de su capital social.
* Las acciones adquiridas deben mantenerse en el patrimonio del contribuyente durante un periodo de tres años, como mínimo.
* La sociedad objeto de la inversión debe tener el domicilio social y fiscal en Galicia y no debe tener como actividad principal la gestión de un patrimonio mobiliario o inmobiliario.
* Los requisitos de participación máxima y de domicilio y actividad de la sociedad deben cumplirse durante todo el plazo de mantenimiento de tres años, contado desde la fecha de adquisición.
* Las operaciones deben formalizarse en escritura pública, en la que se especifique la identidad de los inversores y el importe de la inversión respectiva.
* El incumplimiento de los requisitos comporta la pérdida del beneficio fiscal.
* La deducción es incompatible, para las mismas inversiones, con las deducciones de los apartados 9 y 10 anteriores.
* El importe de la deducción total calculada se prorratea por partes iguales entre el ejercicio de la inversión y los tres ejercicios siguientes, por lo que la cuantía imputable a cada ejercicio es la cuarta parte de esa deducción total.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 15 % de las cantidades invertidas durante el ejercicio»
* `cuantia.tope_individual`: «y con un límite de 4.000 euros»
* `cuantia.prorrateo_ejercicios`: «se prorrateará por partes iguales en el ejercicio en que se realice la inversión y en los tres ejercicios siguientes»

Duda: El texto no aclara si el límite de 4.000 euros se aplica a la deducción total antes de prorratear o a la cuantía imputable a cada ejercicio.
Caso: Inversión de 40.000 euros: si el tope se aplica a la deducción total, la cuota anual es 1.000 euros; si se aplicara a cada ejercicio, serían 4.000 euros anuales.
Fuente: [Galicia 5.Once.1] [Galicia 5.Once.2].

Duda: El texto no dice cómo se regulariza la parte de deducción ya practicada si se incumple el requisito de mantenimiento de tres años.
Caso: Quien transmite las acciones en el segundo año, tras haberse deducido dos cuartas partes: el texto no precisa si debe devolver solo lo deducido o la totalidad de la deducción calculada.
Fuente: [Galicia 5.Once.1] [Galicia 5.Once.2]. -/
def inversionAccionesEmpresasEnExpansionMab : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 4000) } }

example : inversionAccionesEmpresasEnExpansionMab.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : inversionAccionesEmpresasEnExpansionMab.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 4000 := by decide
example : inversionAccionesEmpresasEnExpansionMab.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionAccionesEmpresasEnExpansionMab.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Doce.1] Donaciones para investigación, desarrollo científico e innovación tecnológica.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El donativo debe ser monetario.
* El donativo debe hacerse a centros de investigación adscritos a universidades gallegas.
* También se admiten los donativos a centros promovidos o participados por la Comunidad Autónoma de Galicia que tengan por objeto el fomento de la investigación científica y el desarrollo y la innovación tecnológicos.
* También se admiten los donativos a entidades sin ánimo de lucro acogidas a la Ley 49/2002, de 23 de diciembre, siempre que tengan la consideración de organismo de investigación y difusión de conocimientos conforme al artículo 2.83 del Reglamento (UE) n.º 651/2014 de la Comisión, de 17 de junio de 2014.
* La deducción está condicionada a la justificación documental adecuada y suficiente de los presupuestos de hecho y de los requisitos que determinan su aplicabilidad.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir de la cuota íntegra autonómica del impuesto el 25 %»
* `cuantia.tope_cuota_porcentaje`: «hasta el límite del 10 % de dicha cuota»

Duda: El texto no aclara si el límite del 10 % de la cuota íntegra autonómica se calcula sobre la cuota del contribuyente o sobre la cuota de la unidad familiar en tributación conjunta.
Caso: Matrimonio en tributación conjunta cuyos dos miembros han donado a un centro adscrito a una universidad gallega: según se tome la cuota íntegra autonómica conjunta o la suma de cuotas individuales, el tope del 10 % da un importe distinto.
Fuente: [Galicia 5.Doce.1].

Duda: El texto no fija base máxima de deducción ni el tratamiento de donativos que superen el límite del 10 % de la cuota, sin prever arrastre a ejercicios siguientes.
Caso: Contribuyente que dona 10.000 euros con una cuota íntegra autonómica de 8.000 euros: la deducción del 25 % (2.500 euros) excede el límite (800 euros) y el texto no dice si los 1.700 euros restantes son deducibles en el ejercicio siguiente.
Fuente: [Galicia 5.Doce.1]. -/
def donacionesInvestigacionDesarrolloInnovacion : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2500 }
    topeCuota := some 1000 }

example : donacionesInvestigacionDesarrolloInnovacion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : donacionesInvestigacionDesarrolloInnovacion.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 500 := by decide
example : donacionesInvestigacionDesarrolloInnovacion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : donacionesInvestigacionDesarrolloInnovacion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 250 := by decide
example : donacionesInvestigacionDesarrolloInnovacion.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 1000, tipoMedioPB := 1500 } = euros 100 := by decide

/-- [Galicia 5.Trece.1] [Galicia 5.Trece.2] [Galicia 5.Trece.3] [Galicia 5.Trece.4] Inversión en climatización y agua caliente sanitaria con energías renovables en la vivienda habitual.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La instalación debe realizarse en la vivienda habitual del contribuyente.
* Los sistemas de climatización y/o agua caliente sanitaria deben emplear fuentes de energía renovables en el sentido del artículo 2 de la Directiva 2009/28/CE.
* La instalación debe destinarse exclusivamente al autoconsumo.
* La base son las cantidades efectivamente satisfechas en el ejercicio por la totalidad de la instalación: sistema de generación, sistema de emisión térmica y sistema de captación.
* El pago debe hacerse mediante tarjeta de crédito o débito, transferencia bancaria, cheque nominativo o ingreso en cuentas de entidades de crédito a instaladores habilitados que realicen la instalación.
* No dan derecho a deducción las cantidades satisfechas mediante entregas de dinero de curso legal.
* La instalación debe estar debidamente registrada por el instalador habilitado en la Oficina Virtual de Industria (OVI), según el Reglamento de instalaciones térmicas en edificios aprobado por Real decreto 1027/2007.
* El titular o empresa que registró la instalación recibe un código de verificación de la instalación.
* Antes de que expire el plazo para presentar la autoliquidación del período impositivo en que se sufragó la instalación debe aportarse a través de la OVI el presupuesto analizado, la factura o facturas del instalador habilitado y los justificantes de pago por la totalidad del coste.
* En las inversiones de comunidades de propietarios debe aportarse además un certificado del representante legal de la comunidad con las aportaciones económicas de cada comunero.
* En vivienda unifamiliar la documentación la aporta el sujeto pasivo y en edificios en propiedad horizontal el representante legal de la comunidad o persona autorizada.
* En edificios de viviendas en propiedad horizontal de nueva construcción o con sustitución de equipos de generación térmica por otros renovables, cada propietario aplica la deducción individualmente en el porcentaje que le corresponda en la comunidad de propietarios.
* Debe constar en la declaración tributaria la referencia al código de la instalación proporcionado por la OVI en el certificado de registro.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir en la cuota íntegra autonómica el 5 % de las cantidades satisfechas en el ejercicio»
* `cuantia.tope_individual`: «con un límite de 280 euros por sujeto pasivo»

Duda: El texto limita la deducción a 280 euros «por sujeto pasivo» pero no aclara si en tributación conjunta ese límite se aplica una sola vez a la unidad familiar o una vez por cada cónyuge que sea sujeto pasivo.
Caso: Matrimonio en declaración conjunta que instala paneles solares y paga 12.000 euros: si el tope es único la deducción es de 280 euros; si es por sujeto pasivo, podría llegar a 560 euros.
Fuente: [Galicia 5.Trece.1] [Galicia 5.Trece.2] [Galicia 5.Trece.3] [Galicia 5.Trece.4].

Duda: En propiedad horizontal el texto atribuye a cada propietario la deducción «en el porcentaje que le corresponda en la comunidad de propietarios», sin decir si ese porcentaje es el coeficiente de participación ni cómo se coordina con el certificado de aportaciones de cada comunero.
Caso: Comunidad con dos vecinos que aportan 3.000 y 1.000 euros pero cuyo coeficiente de participación es 50 %/50 %: según se use la aportación certificada o el coeficiente, la base de cada uno cambia y con ella la deducción.
Fuente: [Galicia 5.Trece.1] [Galicia 5.Trece.2] [Galicia 5.Trece.3] [Galicia 5.Trece.4].

Duda: La base se define por las cantidades satisfechas «en el ejercicio», sin precisar el tratamiento de instalaciones cuyo pago se fracciona entre varios períodos impositivos.
Caso: Instalación de 6.000 euros pagada 3.000 euros en 2024 y 3.000 euros en 2025: el texto no aclara si se deduce en cada año lo pagado en él o si la deducción se difiere al ejercicio de finalización.
Fuente: [Galicia 5.Trece.1] [Galicia 5.Trece.2] [Galicia 5.Trece.3] [Galicia 5.Trece.4]. -/
def climatizacionYACSrenovablesViviendaHabitual : Ficha :=
  { cuantia := .porcentual { porcentajePB := 500, topeIndividual := some (euros 280) } }

example : climatizacionYACSrenovablesViviendaHabitual.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 50 := by decide
example : climatizacionYACSrenovablesViviendaHabitual.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 280 := by decide
example : climatizacionYACSrenovablesViviendaHabitual.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : climatizacionYACSrenovablesViviendaHabitual.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 50 := by decide

/-- [Galicia 5.Catorce] Rehabilitación de bienes inmuebles en centros históricos.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El inmueble rehabilitado debe estar situado en un centro histórico de los que se determinen mediante orden.
* Las obras deben disponer de los permisos y autorizaciones administrativas correspondientes.
* Las obras deben tener por objeto principal la reconstrucción del inmueble mediante la consolidación y el tratamiento de las estructuras, fachadas o cubiertas y otras obras análogas.
* El coste global de las operaciones de rehabilitación debe exceder del porcentaje del precio de adquisición o del valor de mercado del inmueble que fija el precepto, descontada la parte proporcional correspondiente al suelo.
* Debe justificarse documentalmente la pertenencia del bien al centro histórico en los términos que establezca la orden de delimitación.
* Las cantidades deben invertirse en el ejercicio para el que se aplica la deducción.

Cifras y su texto literal:
* `cuantia.porcentaje`: «deducir de la cuota íntegra autonómica el 15 % de las cantidades invertidas en el ejercicio»
* `cuantia.tope_individual`: «con un límite de 9.000 euros»

Duda: No se aclara si el límite de 9.000 euros es por contribuyente o por unidad familiar cuando la tributación es conjunta.
Caso: Un matrimonio en gananciales que invierte 120.000 euros en la rehabilitación: el texto no permite saber si la deducción se limita a 9.000 euros o a 18.000.
Fuente: [Galicia 5.Catorce].

Duda: Se exige que las cantidades se inviertan en el ejercicio, pero no se dice cómo tratar las obras que se ejecutan en varios ejercicios ni si cabe la parte proporcional por días o meses.
Caso: Obras iniciadas en noviembre y acabadas en marzo siguiente con pagos en ambos años: el texto no resuelve qué parte de la inversión corresponde a cada ejercicio.
Fuente: [Galicia 5.Catorce]. -/
def rehabilitacionBienesInmueblesCentrosHistoricos : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 9000) } }

example : rehabilitacionBienesInmueblesCentrosHistoricos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : rehabilitacionBienesInmueblesCentrosHistoricos.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 9000 := by decide
example : rehabilitacionBienesInmueblesCentrosHistoricos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : rehabilitacionBienesInmueblesCentrosHistoricos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Quince.1] [Galicia 5.Quince.2] Deducción por inversión en empresas que desarrollen actividades agrarias.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La inversión consiste en la adquisición de capital social por constitución de sociedades o ampliación de capital, o cualquier aportación a reservas, en sociedades de fomento forestal y otras sociedades de gestión conjunta, en entidades agrarias, cooperativas agrarias o de explotación comunitaria de la tierra con objeto exclusivo de actividades agrarias, o en entidades que tengan por objeto la movilización o recuperación de tierras agrarias de Galicia.
* También se admite como inversión el préstamo a favor de esas mismas entidades y la garantía constituida personalmente a favor de ellas.
* También se admite la aportación de socios capitalistas a cuentas en participación constituidas para el desarrollo de actividades agrarias en las que el partícipe gestor sea alguna de esas entidades.
* Las operaciones deben formalizarse en escritura pública en la que se especifique la identidad de los contribuyentes que pretendan aplicar la deducción y el importe de la operación.
* Las inversiones deben mantenerse en el patrimonio del contribuyente durante un periodo mínimo de cinco años, computado desde el día siguiente a la formalización en escritura pública.
* En las operaciones de financiación, el plazo de vencimiento debe ser igual o superior a cinco años y no se puede amortizar más del 20 % anual del importe del principal.
* Durante ese mismo plazo de cinco años deben mantenerse las garantías constituidas.
* El contribuyente puede formar parte del consejo de administración de la sociedad en la que materializó la inversión, pero no puede desempeñar funciones ejecutivas ni de dirección durante diez años ni mantener una relación laboral con la entidad objeto de la inversión durante ese plazo, salvo en sociedades laborales o sociedades cooperativas.
* La deducción es incompatible con las deducciones de los números nueve, diez y once de este artículo.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 20 % de las cantidades o, en caso de aportaciones no dinerarias, del valor de los bienes»
* `cuantia.tope_individual`: «con un límite conjunto de 20.000 euros»

Duda: El texto no aclara si el «límite conjunto de 20.000 euros» es un tope compartido por las tres modalidades de inversión (capital, préstamos y cuentas en participación) para cada contribuyente o un tope único de la unidad familiar.
Caso: Matrimonio en tributación conjunta en el que cada cónyuge aporta 150.000 euros al capital de una cooperativa agraria: con tope por contribuyente la deducción sería de 20.000 euros; con tope por unidad familiar, también 20.000, pero si solo uno aporta la cifra no cambia y el resultado difiere al repartir la cuota.
Fuente: [Galicia 5.Quince.1] [Galicia 5.Quince.2].

Duda: El texto no concreta si la base de la deducción en las aportaciones a reservas es el importe efectivamente aportado o el valor contable de la reserva constituida.
Caso: Aportación a reservas por 30.000 euros que se corresponde con un valor de reserva de 45.000 euros: la deducción sería de 4.000 o de 6.000 euros según la lectura.
Fuente: [Galicia 5.Quince.1] [Galicia 5.Quince.2]. -/
def inversionEmpresasActividadesAgrarias : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2000, topeIndividual := some (euros 20000) } }

example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 20000 := by decide
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 200 := by decide

/-- [Galicia 5.Dieciséis] Subvenciones por daños de incendios forestales (Peifoga).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe integrar en la base imponible general el importe de la subvención o ayuda pública.
* La subvención o ayuda debe proceder de la Administración general de la Comunidad Autónoma de Galicia.
* La ayuda debe ser una de las incluidas en el decreto de medidas urgentes de ayuda para la reparación de los daños causados por los incendios forestales producidos en Galicia.
* La ayuda debe resarcir daños causados por los incendios forestales que provocaron la activación del Peifoga en situación 2 acaecidos en Galicia en 2025.

Duda: El texto no aclara si se aplican los tipos medios de la base general, los de la base del ahorro o ambos, al decir «los tipos medios de gravamen» en plural.
Caso: Una ayuda de 10.000 euros integrada en la base general: si solo se aplica el tipo medio general la deducción es una; si se aplica también el tipo medio del ahorro, la cifra cambia.
Fuente: [Galicia 5.Dieciséis].

Duda: No se fija el periodo impositivo en que se aplica la deducción; solo se identifican los incendios y el decreto de ayudas.
Caso: Si la subvención se cobra en 2025 pero se imputa a 2026 por cobro en un ejercicio posterior, el texto no dice en cuál de los dos se deduce.
Fuente: [Galicia 5.Dieciséis]. -/
def subvencionesIncendiosForestalesPeifoga : Ficha :=
  { cuantia := .tipoMedio none }

example : subvencionesIncendiosForestalesPeifoga.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : subvencionesIncendiosForestalesPeifoga.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150000 := by decide
example : subvencionesIncendiosForestalesPeifoga.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : subvencionesIncendiosForestalesPeifoga.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Dieciocho.1] [Galicia 5.Dieciocho.2] Obras de mejora de eficiencia energética en viviendas (15 %).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La obra debe ejecutarse en un inmueble de uso residencial vivienda, en edificios de viviendas o en viviendas unifamiliares.
* La deducción se practica en el ejercicio en que se finalice la obra de mejora de eficiencia energética.
* La obra debe disponer de los permisos, autorizaciones o títulos habilitantes correspondientes.
* La obra debe mejorar el comportamiento energético reduciendo la demanda energética, mejorando el rendimiento de las instalaciones térmicas o incorporando equipos que utilicen fuentes de energía renovable.
* La obra debe tener por objeto principal subir una letra en la escala de calificación energética de emisiones de CO2 y en la escala de consumo de energía primaria no renovable.
* La base son las cantidades efectivamente satisfechas en las obras, pagadas mediante tarjeta de crédito o débito, transferencia bancaria, cheque nominativo o ingreso en cuentas de entidades de crédito.
* En ningún caso dan derecho a la deducción las cantidades satisfechas mediante entregas de dinero de curso legal.
* Antes de que expire el plazo de autoliquidación del período impositivo en que se finalice la obra debe presentarse, por la plataforma electrónica del Registro de Eficiencia Energética de Edificios de Galicia, el certificado de eficiencia energética inscrito, el informe firmado por técnico competente que justifique el salto de letra, la totalidad de las facturas y los justificantes de pago.
* En vivienda unifamiliar la documentación la aporta el sujeto pasivo; en edificios en propiedad horizontal la aporta el representante legal de la comunidad de propietarios, adjuntando certificado de las aportaciones económicas de cada comunero.
* Debe constar en la declaración tributaria el número de inscripción del certificado de eficiencia energética posterior a la reforma en el Registro de Certificados de Eficiencia Energética de Edificios de Galicia.
* La deducción es incompatible con la prevista por inversión en instalaciones de climatización y/o agua caliente sanitaria que empleen energías renovables en la vivienda habitual y destinada exclusivamente al autoconsumo.

Cifras y su texto literal:
* `cuantia.porcentaje`: «El 15 % de las cantidades totales invertidas»
* `cuantia.tope_por_unidad`: «La base de la deducción tendrá como límite 9.000 € por sujeto pasivo»

Duda: El texto no precisa si, en propiedad horizontal, la base de cada contribuyente es el total de la obra o solo su aportación.
Caso: Comunidad de propietarios que invierte 60.000 € y un comunero con el 10 % de participación: 6.000 € de base (15 % = 900 €) frente a 60.000 € de base (15 % = 9.000 €, absorbidos por el límite de 9.000 € por sujeto pasivo).
Fuente: [Galicia 5.Dieciocho.1] [Galicia 5.Dieciocho.2]. -/
def obrasMejoraEficienciaEnergetica : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, topePorUnidad := some (euros 9000) } }

example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 18000 := by decide
example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 27000 := by decide
example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Diecinueve.1] [Galicia 5.Diecinueve.2] Deducción por ayudas y subvenciones recibidas por deportistas de alto nivel de Galicia.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe integrar en la base imponible general el importe de la subvención o ayuda pública.
* La subvención o ayuda debe proceder de la Administración general de la Comunidad Autónoma de Galicia o de las restantes entidades del sector público autonómico.
* La subvención o ayuda debe haberse obtenido para el desarrollo de la actividad deportiva.
* La actividad deportiva no puede generar rendimientos de actividades económicas.
* El contribuyente debe tener reconocida la condición de deportista de alto nivel mediante resolución del órgano superior de la Administración general de la Comunidad Autónoma con competencias en materia de deporte.

Cifras y su texto literal:
* `cuantia.tipo`: «El importe de la deducción será el resultado de aplicar los tipos medios de gravamen al importe de la subvención o ayuda pública en la base liquidable.»

Duda: El texto se refiere a «los tipos medios de gravamen» en plural sin precisar cuáles (autonómico, estatal o la suma de ambos) ni el ejercicio de referencia.
Caso: Un contribuyente con base liquidable de 30.000 euros y un tipo medio autonómico del 15 % y estatal del 12 %: aplicar solo el autonómico da una deducción del 15 % de la subvención, y sumar ambos da el 27 %.
Fuente: [Galicia 5.Diecinueve.1] [Galicia 5.Diecinueve.2].

Duda: El texto no aclara si la subvención debe estar íntegramente integrada en la base imponible general (y no en la del ahorro) para aplicar la deducción sobre su importe completo.
Caso: Una subvención de 6.000 euros de la que solo 4.000 se integran en la base imponible general porque el resto tributa en la base del ahorro: no se sabe si la deducción se calcula sobre 6.000 o sobre 4.000.
Fuente: [Galicia 5.Diecinueve.1] [Galicia 5.Diecinueve.2]. -/
def ayudasYSubvencionesDeportistasAltoNivel : Ficha :=
  { cuantia := .tipoMedio none }

example : ayudasYSubvencionesDeportistasAltoNivel.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : ayudasYSubvencionesDeportistasAltoNivel.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150000 := by decide
example : ayudasYSubvencionesDeportistasAltoNivel.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : ayudasYSubvencionesDeportistasAltoNivel.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Veinte.1] Aldeas modelo: adquisición o rehabilitación de vivienda habitual.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La vivienda debe estar situada en terrenos integrados en proyectos de aldeas modelo conforme a la Ley 11/2021, de 14 de mayo, de recuperación de la tierra agraria de Galicia.
* La vivienda debe estar destinada a residencia habitual del contribuyente que la adquiere o rehabilita.
* La base son las cantidades satisfechas en el ejercicio para la adquisición o rehabilitación, incluidos los gastos a cargo del adquirente y, si hay financiación ajena, la amortización, los intereses, el coste de los instrumentos de cobertura del riesgo de tipo de interés variable y demás gastos derivados.
* La deducción es incompatible, para las mismas inversiones, con las previstas en los números trece y dieciocho.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir en la cuota íntegra autonómica el 15 % de las cantidades satisfechas en el ejercicio»
* `cuantia.base_maxima`: «La base de esta deducción no podrá exceder de 9.000 euros anuales para el caso de construcciones destinadas a constituir la vivienda habitual de los contribuyentes.»

Duda: El texto no dice si el límite de 9.000 euros es por vivienda, por contribuyente o por declaración.
Caso: Dos contribuyentes que adquieren dos viviendas en la misma aldea modelo: el máximo sería 9.000 euros si es por declaración, o 18.000 si es por vivienda.
Fuente: [Galicia 5.Veinte.1].

Duda: El texto no aclara cómo se reparte la base máxima entre varios adquirentes de una misma vivienda.
Caso: Dos hermanos compran al 50 % una vivienda: no se sabe si cada uno aplica el 15 % sobre su parte con el límite de 9.000 euros o si el límite se comparte.
Fuente: [Galicia 5.Veinte.1]. -/
def aldeasModeloViviendaHabitual : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 9000) } }

example : aldeasModeloViviendaHabitual.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : aldeasModeloViviendaHabitual.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1350 := by decide
example : aldeasModeloViviendaHabitual.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : aldeasModeloViviendaHabitual.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Veinte.1] Aldeas modelo: adquisición o rehabilitación de vivienda no habitual.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La vivienda debe estar situada en terrenos integrados en proyectos de aldeas modelo conforme a la Ley 11/2021, de 14 de mayo, de recuperación de la tierra agraria de Galicia.
* La vivienda no debe estar destinada a constituir la vivienda habitual del contribuyente, sino a su residencia con carácter esporádico.
* La base son las cantidades satisfechas en el ejercicio para la adquisición o rehabilitación, incluidos los gastos a cargo del adquirente y, si hay financiación ajena, la amortización, los intereses, el coste de los instrumentos de cobertura del riesgo de tipo de interés variable y demás gastos derivados.
* La deducción es incompatible, para las mismas inversiones, con las previstas en los números trece y dieciocho.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir en la cuota íntegra autonómica el 15 % de las cantidades satisfechas en el ejercicio»
* `cuantia.base_maxima`: «En otro caso, la base de la deducción no podrá exceder de 4.500 euros anuales.»

Duda: El texto no dice si el límite de 4.500 euros es por vivienda, por contribuyente o por declaración.
Caso: Un contribuyente que adquiere dos viviendas de uso esporádico en la misma aldea modelo: el máximo sería 4.500 euros si es por declaración, o 9.000 si es por vivienda.
Fuente: [Galicia 5.Veinte.1].

Duda: El texto admite expresamente el uso «esporádico» pero no fija qué grado de uso deja la vivienda fuera de la deducción.
Caso: Una vivienda usada dos fines de semana al año frente a otra usada seis meses: el texto no permite decidir si ambas tienen el mismo derecho.
Fuente: [Galicia 5.Veinte.1]. -/
def aldeasModeloViviendaNoHabitual : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 4500) } }

example : aldeasModeloViviendaNoHabitual.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : aldeasModeloViviendaNoHabitual.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 675 := by decide
example : aldeasModeloViviendaNoHabitual.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : aldeasModeloViviendaNoHabitual.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Veintiuno] Inversión en acciones o participaciones de entidades que realizan proyectos de especial interés público, social o económico.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La inversión consiste en la adquisición de acciones o participaciones sociales a consecuencia de acuerdos de constitución de sociedades o de ampliación de capital.
* La entidad participada tiene por objeto social exclusivo la realización de proyectos declarados de especial interés público, social o económico.
* El proyecto debe ser uno de los declarados de especial interés público, social o económico a que se refieren los artículos 17 y 20 de la Ley 2/2024, de 7 de noviembre, de promoción de los beneficios sociales y económicos de los proyectos que utilizan los recursos naturales de Galicia.
* La inversión debe realizarse durante el ejercicio.
* La deducción resulta incompatible con cualquier otra prevista en este artículo que resulte de aplicación por la misma inversión en capital.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir en la cuota íntegra autonómica el 20 % de las cantidades invertidas durante el ejercicio»
* `cuantia.tope_por_unidad`: «se aplicará sobre una base máxima de 10.000 euros para cada entidad, con independencia de que la inversión se realice en uno o en varios periodos impositivos»

Duda: El texto dice que la base máxima de 10.000 euros opera «con independencia de que la inversión se realice en uno o en varios periodos impositivos», pero no aclara cómo se reparte ese límite entre ejercicios cuando se invierte en la misma entidad en varios años.
Caso: Inversión de 8.000 euros en una entidad en un ejercicio y otros 8.000 euros en la misma entidad al año siguiente: el texto no dice si la base del segundo año queda limitada a los 2.000 euros restantes ni cómo se acredita el consumo del límite.
Fuente: [Galicia 5.Veintiuno].

Duda: El texto remite a los artículos 17 y 20 de la Ley 2/2024 para identificar los proyectos, sin enumerarlos ni decir en qué momento debe existir la declaración.
Caso: Si la declaración de especial interés se publica después del cierre del ejercicio en que se realizó la inversión, el texto no resuelve si esa inversión ya es deducible en ese ejercicio.
Fuente: [Galicia 5.Veintiuno]. -/
def inversionAccionesEntidadesProyectosInteresPublico : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2000, topePorUnidad := some (euros 10000) } }

example : inversionAccionesEntidadesProyectosInteresPublico.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : inversionAccionesEntidadesProyectosInteresPublico.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 20000 := by decide
example : inversionAccionesEntidadesProyectosInteresPublico.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionAccionesEntidadesProyectosInteresPublico.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 30000 := by decide
example : inversionAccionesEntidadesProyectosInteresPublico.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 200 := by decide

/-- [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.3] [Galicia 5.Veintidós.4] [Galicia 5.Veintidós.6] Adecuación de inmueble vacío para arrendamiento como vivienda.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El inmueble debe estar radicado en Galicia y destinarse al arrendamiento de vivienda previsto en el artículo 2 de la Ley 29/1994, de 24 de noviembre, de arrendamientos urbanos.
* Las cantidades deben corresponder a obras de reparación y conservación o a cualquier otro gasto necesario para que el inmueble esté en condiciones de ser arrendado como vivienda, incluidas la obtención del certificado de eficiencia energética y la formalización del contrato de arrendamiento.
* La deducción se aplica en el periodo impositivo en que se constituya el arrendamiento.
* Las cantidades deben estar justificadas con factura que cumpla todas las condiciones del Reglamento por el que se regulan las obligaciones de facturación aprobado por el Real decreto 1619/2012, de 30 de noviembre.
* La factura recibida por el contribuyente debe conservarse durante el plazo de prescripción.
* El inmueble debe haber estado vacío durante al menos un año anterior al inicio de las obras, entendiéndose vacío cuando no esté habitado, arrendado, en uso ni afecto a actividades económicas.
* Las obras deben concluir en un plazo máximo de dos años, acreditándose la fecha de finalización con la fecha de la factura expedida por las obras.
* El inmueble debe estar arrendado en un plazo máximo de seis meses desde la fecha de finalización de las obras.
* El valor del inmueble no puede superar 250.000 euros, tomándose como valor el valor de referencia catastral en la fecha de devengo del periodo impositivo en que finalicen las obras o, si no existe o no puede certificarse, el valor de mercado.
* La persona arrendataria no puede ser el cónyuge ni un pariente por consanguinidad o afinidad hasta el tercer grado inclusive del contribuyente.
* El contribuyente debe declarar el número de identificación fiscal de la persona o personas prestadoras de los servicios y el importe total satisfecho a cada una de ellas.
* El contribuyente debe ser propietario de un máximo de tres viviendas que puedan destinarse al arrendamiento, con independencia de donde estén radicadas, excluidos garajes y trasteros y sin tener en cuenta su vivienda habitual.
* No se pierde el derecho a la deducción aunque el arrendamiento dure menos de tres años, siempre que la vivienda pase a situación de expectativa de alquiler y vuelva a arrendarse dentro de los seis meses siguientes a la finalización del contrato anterior y la suma de ambos periodos alcance al menos tres años.

Cifras y su texto literal:
* `cuantia.porcentaje`: «deducir de la cuota autonómica el 15 % de las cantidades satisfechas por las obras de reparación y conservación»
* `cuantia.base_maxima`: «La base máxima de esta deducción ascenderá a 9.000 euros por vivienda»
* `cuantia.tope_por_unidad`: «La base máxima anual de esta deducción será de 3.000 euros por vivienda, tanto en tributación individual como en tributación conjunta»

Duda: El texto no aclara si los 9.000 euros del apartado 2 son el máximo por vivienda para toda la vida de la deducción o por ejercicio, ya que el apartado 3 fija además un máximo anual de 3.000 euros por vivienda y permite arrastrar los excesos a los dos ejercicios siguientes.
Caso: Una vivienda con 9.000 euros de obras: si los 9.000 son el máximo total, tras deducir 3.000 en el año 1 solo quedan 6.000 arrastrables; si son por ejercicio, en el año 2 podría deducir otros 3.000 con cargo a un nuevo máximo de 9.000.
Fuente: [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.3] [Galicia 5.Veintidós.4] [Galicia 5.Veintidós.6].

Duda: El texto no dice si la base máxima anual de 3.000 euros del apartado 3 se minora en la parte proporcional cuando el arrendamiento se constituye a lo largo del año.
Caso: Contrato firmado el 1 de diciembre: el texto no permite saber si la base máxima anual sigue siendo 3.000 euros o su parte proporcional por el mes de arrendamiento.
Fuente: [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.3] [Galicia 5.Veintidós.4] [Galicia 5.Veintidós.6]. -/
def adecuacionInmuebleVacioParaArrendamiento : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 9000), topePorUnidad := some (euros 3000) } }

example : adecuacionInmuebleVacioParaArrendamiento.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : adecuacionInmuebleVacioParaArrendamiento.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1350 := by decide
example : adecuacionInmuebleVacioParaArrendamiento.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : adecuacionInmuebleVacioParaArrendamiento.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1350 := by decide
example : adecuacionInmuebleVacioParaArrendamiento.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Veintidós.5] Adecuación de inmueble vacío para arrendamiento: dos o tres viviendas simultáneas.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Deben convivir en el tiempo las deducciones por obras de adecuación de dos o de las tres viviendas previstas en este artículo.
* Cada vivienda debe cumplir los requisitos del apartado 4, con obras y gastos justificados con factura y un valor del inmueble que no supere 250.000 euros.
* Las cantidades satisfechas no deducidas por exceder el límite pueden deducirse con el mismo límite en los cuatro ejercicios siguientes.

Cifras y su texto literal:
* `cuantia.porcentaje`: «deducir de la cuota autonómica el 15 % de las cantidades satisfechas por las obras de reparación y conservación»
* `cuantia.base_maxima`: «La base máxima de esta deducción ascenderá a 9.000 euros por vivienda»
* `cuantia.tope_por_unidad`: «se elevará hasta 6.000 euros la base máxima total anual»

Duda: El apartado 5 eleva la base máxima total anual a 6.000 euros cuando conviven dos o tres viviendas, pero no aclara si ese importe sustituye la base máxima anual de 3.000 euros por vivienda del apartado 3 ni si sigue aplicándose la base máxima de 9.000 euros por vivienda del apartado 2.
Caso: Tres viviendas con 9.000 euros de obras cada una en el mismo ejercicio: según se lea, el total anual deducible sería 6.000 euros o hasta 9.000 euros por vivienda y 27.000 en total.
Fuente: [Galicia 5.Veintidós.5]. -/
def adecuacionInmuebleVacioVariasViviendas : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 9000), topePorUnidad := some (euros 6000) } }

example : adecuacionInmuebleVacioVariasViviendas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : adecuacionInmuebleVacioVariasViviendas.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1350 := by decide
example : adecuacionInmuebleVacioVariasViviendas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : adecuacionInmuebleVacioVariasViviendas.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1350 := by decide
example : adecuacionInmuebleVacioVariasViviendas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Veintitrés.1] [Galicia 5.Veintitrés.2] [Galicia 5.Veintitrés.3] Arrendamiento de viviendas vacías.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe ser propietario o usufructuario de la vivienda.
* El inmueble debe estar radicado en Galicia y destinarse al arrendamiento de vivienda previsto en el artículo 2 de la Ley 29/1994, de 24 de noviembre, de arrendamientos urbanos.
* El inmueble debe haber estado vacío durante, por lo menos, un año anterior a la formalización del contrato de arrendamiento de vivienda.
* Se entiende que el inmueble está vacío cuando no está habitado, arrendado, en uso ni afecto a actividades económicas.
* El precio mensual del alquiler de la vivienda, incluidos sus anexos, no puede superar los 700 euros.
* El arrendatario no puede ser el cónyuge ni un pariente, por consanguinidad o por afinidad, hasta el tercer grado inclusive, del contribuyente.
* El contribuyente no puede ser propietario o usufructuario de más de tres viviendas que puedan destinarse al arrendamiento, con independencia de donde estén radicadas, excluidos garajes y trasteros y sin tener en cuenta su vivienda habitual.
* La deducción se aplica en el primer período impositivo en que se pone la vivienda en arrendamiento.

Cifras y su texto literal:
* `cuantia.por_unidad`: «podrán deducir 500 euros por vivienda de la cuota íntegra autonómica»
* `requisitos`: «El bien inmueble deberá llevar vacío durante, por lo menos, un año anterior a la formalización del contrato de arrendamiento de vivienda»
* `requisitos`: «el precio mensual del alquiler de la vivienda, incluidos sus anexos, no supere los 700 euros»
* `requisitos`: «sea propietario o usufructuario de un máximo de tres viviendas»

Duda: El apartado 2 ordena prorratear el importe «en función del porcentaje de participación en la propiedad del inmueble», no por partes iguales entre los contribuyentes con derecho, por lo que la ficha no lo marca como prorrateo y ningún campo recoge ese criterio.
Caso: Dos cotitulares de la misma vivienda al 70 % y al 30 %, ambos contribuyentes: ¿deducen 350 y 150 euros, o 250 euros cada uno?
Fuente: [Galicia 5.Veintitrés.1] [Galicia 5.Veintitrés.2] [Galicia 5.Veintitrés.3].

Duda: El texto no aclara si la deducción de 500 euros se aplica una sola vez por vivienda y por todos sus titulares o si cada titular aplica el importe íntegro cuando la vivienda no está en copropiedad.
Caso: Vivienda en proindiviso al 50 % entre dos contribuyentes que presentan declaraciones individuales: la suma de ambos no puede rebasar 500 euros según el apartado 2, pero el texto no fija el reparto.
Fuente: [Galicia 5.Veintitrés.1] [Galicia 5.Veintitrés.2] [Galicia 5.Veintitrés.3]. -/
def arrendamientoViviendasVacias : Ficha :=
  { cuantia := .fija (euros 500) none }

example : arrendamientoViviendasVacias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : arrendamientoViviendasVacias.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1000 := by decide
example : arrendamientoViviendasVacias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : arrendamientoViviendasVacias.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1500 := by decide
example : arrendamientoViviendasVacias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 500 := by decide

/-- [Galicia 5.Veinticuatro] Ayudas y subvenciones a personas con ELA o sus fenotipos.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe integrar en la base imponible general el importe de una subvención o de cualquier otra ayuda pública.
* La subvención o ayuda pública debe estar destinada a personas con diagnóstico de esclerosis lateral amiotrófica o con alguno de sus fenotipos.

Cifras y su texto literal:
* `cuantia.tipo`: «el importe resultante de aplicar los tipos medios de gravamen al importe de la subvención o ayuda pública en la base liquidable»

Duda: El texto no precisa si los tipos medios de gravamen que se aplican son los de la escala autonómica o los del gravamen total del impuesto.
Caso: Con una ayuda de 6.000 euros, si el tipo medio autonómico es el 9 % la deducción es 540 euros; si se aplica el tipo medio conjunto (estatal y autonómico) del 18 %, la deducción es 1.080 euros.
Fuente: [Galicia 5.Veinticuatro].

Duda: El texto no aclara si el tipo medio se aplica sobre el importe íntegro de la ayuda o solo sobre la parte de ese importe efectivamente integrada en la base liquidable cuando esta es menor.
Caso: Con una ayuda de 12.000 euros y una base liquidable general de 9.000 euros, no se sabe si la deducción se calcula sobre 12.000 o sobre 9.000 euros.
Fuente: [Galicia 5.Veinticuatro]. -/
def subvencionesEsclerosisLateralAmiotrofica : Ficha :=
  { cuantia := .tipoMedio none }

example : subvencionesEsclerosisLateralAmiotrofica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : subvencionesEsclerosisLateralAmiotrofica.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150000 := by decide
example : subvencionesEsclerosisLateralAmiotrofica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : subvencionesEsclerosisLateralAmiotrofica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Veinticinco.1] [Galicia 5.Veinticinco.2] [Galicia 5.Veinticinco.3] [Galicia 5.Veinticinco.4] [Galicia 5.Veinticinco.5] [Galicia 5.Veinticinco.6] Deducción por adquisición de libros de texto y material escolar.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Los gastos deben corresponder a libros de texto editados para educación primaria, educación secundaria obligatoria y educación especial, o a material escolar de dichos niveles.
* Los descendientes deben estar matriculados en centros docentes sostenidos con fondos públicos.
* Solo se tienen en cuenta los descendientes que den derecho a la aplicación del mínimo por descendientes, salvo que el pago de las facturas justificativas lo realice la persona progenitora que no tenga derecho a aplicar ese mínimo.
* El gasto debe estar destinado a ser utilizado por el alumnado para el desarrollo y la aplicación de los contenidos determinados por el currículo de las enseñanzas de régimen general establecidas por la normativa académica vigente.
* La deducción es incompatible con cualquier beca o ayuda pública percibida en el periodo impositivo que cubra la adquisición de libros de texto y material escolar del mismo curso escolar.
* Quienes participen en el fondo solidario de libros de texto o perciban ayudas para la adquisición de libros de texto y material escolar de la consejería competente en materia de educación no pueden aplicar la deducción por los gastos del mismo curso escolar.
* El gasto se acredita mediante factura detallada de los bienes adquiridos y justificante del pago efectuado mediante tarjeta de crédito o débito, transferencia bancaria, cheque nominativo, ingreso en cuenta en entidades de crédito o plataformas de servicios de pagos electrónicos instantáneos autorizadas en España.
* Las cantidades satisfechas mediante entregas de dinero de curso legal no dan derecho a la deducción.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 15 % de las cantidades satisfechas en el periodo impositivo»
* `cuantia.tope_por_unidad`: «La deducción tendrá como límite 105 euros por descendiente matriculado.»
* `limite_renta.individual`: «la renta per cápita de la unidad familiar sea igual o inferior a 30.000 euros»

Duda: El texto remite a una orden de la consejería competente en materia de hacienda la concreción de las categorías o elementos de material escolar y de los límites aplicables que podrán incluirse en la deducción, sin fijarlos.
Caso: Un contribuyente que gasta 300 euros en ropa y calzado deportivo para educación física: el texto los define como material escolar, pero la orden podría excluirlos o limitar su importe, y la deducción resultante cambia.
Fuente: [Galicia 5.Veinticinco.1] [Galicia 5.Veinticinco.2] [Galicia 5.Veinticinco.3] [Galicia 5.Veinticinco.4] [Galicia 5.Veinticinco.5] [Galicia 5.Veinticinco.6].

Duda: El prorrateo entre varios contribuyentes con derecho se remite a las reglas de la normativa estatal del IRPF, sin fijar en este texto la proporción.
Caso: Dos progenitores con derecho a la deducción por el mismo descendiente: el texto no dice si van al 50 % ni si el límite de 105 euros se divide entre ambos.
Fuente: [Galicia 5.Veinticinco.1] [Galicia 5.Veinticinco.2] [Galicia 5.Veinticinco.3] [Galicia 5.Veinticinco.4] [Galicia 5.Veinticinco.5] [Galicia 5.Veinticinco.6].

Duda: El límite de 105 euros se fija por descendiente matriculado, sin precisar si se refiere a cada curso escolar ni si se multiplica cuando el descendiente se matricula en varios niveles en el mismo periodo impositivo.
Caso: Un descendiente matriculado simultáneamente en enseñanzas de un mismo nivel en dos centros: el texto no aclara si el tope es 105 euros en total o por cada matrícula.
Fuente: [Galicia 5.Veinticinco.1] [Galicia 5.Veinticinco.2] [Galicia 5.Veinticinco.3] [Galicia 5.Veinticinco.4] [Galicia 5.Veinticinco.5] [Galicia 5.Veinticinco.6]. -/
def librosDeTextoYMaterialEscolar : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, topePorUnidad := some (euros 105) }
    limite := { individual := some (euros 30000) }
    seProrratea := true }

example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 105 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 210 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 315 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := euros 30000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 105 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := eurosConCentimos 30000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = eurosConCentimos 52 50 := by decide

/-- [Galicia 5.Veintiséis] Ayudas a personas afectadas por la talidomida.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe integrar en la base imponible general el importe de la ayuda pública destinada a las personas afectadas por la talidomida en España durante el periodo 1950-1985.
* La ayuda debe ser la percibida por las personas afectadas por la talidomida en España durante el periodo 1950-1985.

Duda: El texto dice «los tipos medios de gravamen» en plural sin precisar si comprende solo el tipo medio autonómico o también el estatal, ni cómo se combinan ambos sobre la misma ayuda.
Caso: Ayuda de 60.000 euros integrada en la base general con tipo medio autonómico del 10 % y tipo medio estatal del 15 %: la deducción sería de 6.000 euros si solo se aplica el autonómico y de 15.000 euros si se aplican ambos.
Fuente: [Galicia 5.Veintiséis].

Duda: El texto no fija tope ni límite de renta alguno para la deducción.
Caso: Una ayuda de importe elevado genera una deducción superior a la cuota íntegra autonómica; el texto no dice si la deducción se limita a esa cuota, cuestión que queda a las reglas generales de aplicación.
Fuente: [Galicia 5.Veintiséis]. -/
def talidomida : Ficha :=
  { cuantia := .tipoMedio none }

example : talidomida.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : talidomida.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150000 := by decide
example : talidomida.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : talidomida.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

end LeyEspanola.Territorial.Fichas.Galicia
