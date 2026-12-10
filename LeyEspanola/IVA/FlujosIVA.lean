import LeyEspanola.IVA.Tipos
import LeyEspanola.IVA.HechoImponible
import LeyEspanola.IVA.LugarYDevengo
import LeyEspanola.IVA.ExencionesInteriores
import LeyEspanola.IVA.ExencionesExteriores
import LeyEspanola.IVA.BaseSujetosYTipos
import LeyEspanola.IVA.DeduccionesYProrrata
import LeyEspanola.IVA.GestionYObligaciones
import LeyEspanola.IVA.RecargoEquivalenciaYCaja
import LeyEspanola.IVA.RegimenesEspecialesOtros
import LeyEspanola.IVA.RegimenSimplificadoYAgricultura
import LeyEspanola.IVA.VentanillaUnicaYFranquicia

/-!
# Flujos completos del IVA: operaciones encadenadas de extremo a extremo

Este módulo no formaliza preceptos nuevos. Compone, en escenarios de extremo a extremo, las
definiciones que los módulos de `LeyEspanola/IVA/` declaran, para comprobar que la conjunción de las
estructuras no esconde contradicciones: que un paso cuyo resultado alimenta al siguiente no se da por
cumplido en un módulo y en el otro no. Cuando un paso no se puede encadenar con la definición del
módulo que lo formaliza, se dice aquí —y no se toca el otro módulo—.

Se formalizan cuatro flujos, cada uno con su escenario y sus variantes:

1. **Entrega interior sujeta y no exenta**: hecho imponible y lugar de realización
   ([LIVA 4.Uno], [LIVA 8.Uno], [LIVA 68]), base imponible ([LIVA 78]), tipo aplicable
   ([LIVA 90.Uno], [LIVA 90.Dos], [LIVA 91.Uno], [LIVA 91.Dos]) y cuota repercutida
   ([LIVA 88.Uno]), con dos variantes: el contrato con ente público, en que la cuota está comprendida
   en el importe global ([LIVA 88.Uno], párrafo segundo), y la entrega a comerciante minorista con el
   recargo de equivalencia ([LIVA 154.Dos], [LIVA 161]).
2. **Operación con prorrata**: clases de prorrata ([LIVA 102.Uno], [LIVA 103.Uno], [LIVA 103.Dos]),
   porcentaje de la general con su redondeo ([LIVA 104.Dos]), deducción por la especial
   ([LIVA 106.Uno]) y cuota deducible del ejercicio ([LIVA 105.Seis]); después, la diferencia con las
   cuotas devengadas ([LIVA 99.Uno]) y su destino: compensación ([LIVA 99.Cinco]) o devolución
   ([LIVA 115.Uno], [LIVA 116.Uno]), con la regularización de la prorrata provisional
   ([LIVA 105.Cuatro]).
3. **Adquisición intracomunitaria e inversión del sujeto pasivo**: hecho imponible y lugar
   ([LIVA 15.Uno], [LIVA 71]), base ([LIVA 82.Uno], [LIVA 82.Dos]), sujeto pasivo ([LIVA 85],
   [LIVA 84.Uno.2.º]) y autoliquidación con la cuota deducible ([LIVA 92.Uno], [LIVA 95]).
4. **Operación exenta sin derecho a la deducción**: exención interior ([LIVA 20.Uno]), ausencia de
   derecho a deducir por el destino ([LIVA 94.Uno]), cuota deducible nula ([LIVA 92.Dos]) y la
   segunda generación de la exención: la entrega posterior del bien usado en esas operaciones
   ([LIVA 20.Uno.24]).

Los escenarios se declaran como `def` para que las variantes se obtengan con `{ … with … }` de un
solo campo, y cada uno se comprueba con `example … := by decide`. La última sección, «Integración entre
flujos», encadena unos con otros: el año de operaciones de los flujos 1 y 4 es el que decide la prorrata
del flujo 2, la adquisición del flujo 3 se neutraliza cuando se deduce íntegra y deja cuota a ingresar
cuando no, su cuota entra en la letra B) del régimen simplificado ([LIVA 123.Uno.B]) y el volumen de
operaciones del art. 121 decide la exclusión del régimen anual ([LIVA 163 tricies.Tres]).

## Desajustes del modelo y lagunas encontrados

Desajuste del modelo: `BaseSujetosYTipos.cuota` calcula la cuota de cualquier base y tipo y no sabe si
la operación está exenta, de modo que el módulo de tipos por sí solo permite repercutir una operación
que el art. 20 declara exenta. Este módulo pone la puerta en `cuotaRepercutida`, que devuelve cero
cuando la operación está exenta o no sujeta; la comprobación debería vivir en el módulo que une
hecho imponible y tipos, que hoy no existe.
Caso: un arrendamiento de vivienda de 1.000 euros, exento por el art. 20.Uno.23.º, da
`cuota (euros 1000) .general = euros 210`, y solo la puerta del flujo lo deja en cero.
Fuente: LIVA arts. 20.Uno.23.º, 78, 88.Uno y 90.Uno (BOE-A-1992-28740, texto consolidado de
25/11/2026).

Desajuste del modelo: la base de la adquisición intracomunitaria ([LIVA 82]) y su lugar de realización
([LIVA 71]) son datos independientes en módulos distintos: `BaseSujetosYTipos` decide con el campo
`aplicaElArt71Dos` y `LugarYDevengo` con tres campos (`delArt13Uno`, `comunicoNIFIVAespanol`,
`gravadaEnElEstadoDeLlegada`). Nada impide un escenario que aplique el art. 71.Dos a la base y otra
regla al lugar, ni el contrario. El flujo lo ata con `coherenciaDelArt71`.
Caso: llegada de la expedición al territorio de aplicación y base del art. 71.Dos: la operación se
sitúa por el apartado uno y, sin embargo, la base se toma de la parte no gravada en la llegada.
Fuente: texto de los arts. 71.Uno, 71.Dos y 82.Uno y Dos.

Desajuste del modelo: `DeduccionesYProrrata.cuotaDiferencialDelPeriodo` devuelve un saldo con signo,
pero ningún módulo dice cuál de los dos destinos del saldo positivo —compensar en declaraciones
posteriores o solicitar la devolución— le corresponde, que depende de la opción del sujeto pasivo y
del art. 116. El flujo declara `Resultado` y `resultadoDeLaLiquidacion` para cerrar el paso, con la
opción como dato del escenario.
Caso: 8.000 euros deducibles y 5.000 devengados dan el mismo saldo de 3.000 con opción y sin ella;
solo la opción decide entre `aDevolver` y `aCompensar`.
Fuente: LIVA arts. 99.Cinco, 115.Uno y 116.Uno.

Desajuste del modelo: el tipo del recargo de equivalencia se toma del producto que el escenario declare
(`RecargoEquivalenciaYCaja.Producto.tipo`) y no del tipo del impuesto de la entrega, que es un dato
distinto del flujo 1. Un escenario puede así girar el 5,20 por 100 de un producto al 21 sobre una entrega
que va al 10 por 100, cuando el art. 161.2.º manda el 1,40 por 100 en las operaciones del art. 91.Uno.
El flujo deja la incoherencia a la vista en vez de corregirla, porque el dato que manda en el módulo del
recargo es el del producto.
Caso: entrega al 10 por 100 con el producto al 21: `elRecargoNoSigueAlTipoDeLaEntrega` da 7,80 euros de
recargo sobre 150 euros de base, y por el art. 161.2.º serían 2,10.
Fuente: LIVA arts. 161.1.º a 3.º y 91.Uno y Dos.

Interpretación: el porcentaje que la prorrata especial aplica a los bienes y servicios utilizados
«sólo en parte» en operaciones que originan el derecho ([LIVA 106.Uno.3.ª]) es el de la prorrata
general del propio año, aunque el sujeto haya optado por la especial. `deduccionEnLaProrrataEspecial`
recibe el porcentaje como parámetro y no lo fija; el flujo le pasa `porcentajeDeProrrata`, que es
`prorrataDefinitiva` de las operaciones del año.
Caso: un año al 80 por 100 con una cuota de 1.000 euros de uso parcial: por la especial se deducen
800 euros; si se le pasara 100, se deducirían 1.000.
Fuente: LIVA arts. 104.Dos, 105.Cuatro y 106.Uno.3.ª.

Simplificación: los escenarios son anuales o de un solo período y no reparten el año en períodos de
liquidación; la cuota diferencial se calcula una vez por ejercicio con las cuotas devengadas y las
deducibles acumuladas, que es lo que el art. 99.Uno permite comparar sin fijar la periodificación, que
el art. 71 del Reglamento desarrolla y este repositorio no tiene fichado.
Caso: 12.000 euros devengados y 8.000 deducibles dan 4.000 a ingresar tanto en una liquidación anual
como en la suma de las cuatro trimestrales sin compensaciones intermedias.
Fuente: LIVA art. 99.Uno; Real Decreto 1624/1992, art. 71, no fichado en `fuentes/`.
-/

namespace LeyEspanola.IVA.FlujosIVA

open LeyEspanola.IVA

/-! ## Resultado de la liquidación

El paso que ningún módulo cierra: el saldo del art. 99.Uno tiene signo, y su destino, cuando es
favorable al sujeto pasivo, se reparte entre la compensación del art. 99.Cinco y la devolución de los
arts. 115 y 116. -/

/-- [LIVA 99.Uno] [LIVA 99.Cinco] [LIVA 115.Uno] [LIVA 116.Uno] Destino del saldo de la liquidación de
un período: a ingresar cuando las cuotas devengadas superan las deducibles; a compensar o a devolver,
según la opción del sujeto pasivo, cuando ocurre lo contrario; y sin cuota cuando coinciden. -/
inductive Resultado where
  /-- Saldo negativo: cuota a ingresar. -/
  | aIngresar (importe : Centimos)
  /-- Saldo positivo que el sujeto pasivo compensa en declaraciones posteriores ([LIVA 99.Cinco]). -/
  | aCompensar (importe : Centimos)
  /-- Saldo positivo por el que se solicita la devolución ([LIVA 115.Uno], [LIVA 116.Uno]). -/
  | aDevolver (importe : Centimos)
  /-- Cuotas deducibles y devengadas iguales: ni ingreso ni saldo a favor. -/
  | sinCuota
  deriving Repr, DecidableEq

/-- [LIVA 99.Uno] [LIVA 99.Cinco] [LIVA 115.Uno] [LIVA 116.Uno] Clasificación del saldo del período a
partir de las cuotas deducibles y devengadas, con la opción por la devolución como dato: sin opción, el
saldo a favor se compensa. -/
def resultadoDeLaLiquidacion (deducibles devengadas : Centimos) (optaPorLaDevolucion : Bool) :
    Resultado :=
  if devengadas > deducibles then .aIngresar (devengadas - deducibles)
  else if deducibles > devengadas then
    (if optaPorLaDevolucion then .aDevolver (deducibles - devengadas)
     else .aCompensar (deducibles - devengadas))
  else .sinCuota

/-- Saldo con signo que el resultado representa, en la convención de `cuotaDiferencialDelPeriodo`:
negativo si hay cuota a ingresar. -/
def Resultado.saldo : Resultado → Saldo
  | .aIngresar i => -((i : Saldo))
  | .aCompensar i => (i : Saldo)
  | .aDevolver i => (i : Saldo)
  | .sinCuota => 0

/-- Importe que se ingresa, se compensa o se devuelve; cero en el resultado sin cuota. -/
def Resultado.importe : Resultado → Centimos
  | .aIngresar i => i
  | .aCompensar i => i
  | .aDevolver i => i
  | .sinCuota => 0

/-- [LIVA 115.Uno] [LIVA 116.Uno] Saldo a favor del sujeto pasivo al término del período: el que se
compensa o se devuelve, y cero cuando hay cuota a ingresar o no hay saldo. -/
def Resultado.saldoAFavor : Resultado → Centimos
  | .aCompensar i => i
  | .aDevolver i => i
  | _ => 0

example : resultadoDeLaLiquidacion (euros 1000) (euros 1200) false = .aIngresar (euros 200) := by decide
example : resultadoDeLaLiquidacion (euros 1500) (euros 1200) false = .aCompensar (euros 300) := by decide
example : resultadoDeLaLiquidacion (euros 1500) (euros 1200) true = .aDevolver (euros 300) := by decide
example : resultadoDeLaLiquidacion (euros 1000) (euros 1000) true = .sinCuota := by decide
example : (resultadoDeLaLiquidacion (euros 1000) (euros 1200) false).importe = euros 200 := by decide

/-- [LIVA 99.Uno] El saldo que el resultado representa es el del art. 99.Uno: la clasificación no
inventa importes, solo reparte el mismo saldo entre sus tres destinos. -/
theorem elSaldoDelResultadoEsLaCuotaDiferencial (deducibles devengadas : Centimos) (b : Bool) :
    (resultadoDeLaLiquidacion deducibles devengadas b).saldo =
      DeduccionesYProrrata.cuotaDiferencialDelPeriodo deducibles devengadas := by
  unfold resultadoDeLaLiquidacion DeduccionesYProrrata.cuotaDiferencialDelPeriodo
  by_cases h1 : devengadas > deducibles
  · rw [ite_eq_left h1, ite_eq_left h1]
    rfl
  · rw [ite_eq_right h1]
    by_cases h2 : deducibles > devengadas
    · rw [ite_eq_left h2, ite_eq_right h1]
      split <;> rfl
    · rw [ite_eq_right h2, ite_eq_right h1]
      have hv : deducibles = devengadas :=
        Nat.le_antisymm (Nat.le_of_not_lt h2) (Nat.le_of_not_lt h1)
      subst hv
      rw [Nat.sub_self]
      rfl

/-- [LIVA 99.Cinco] Sin la opción por la devolución, el saldo a favor se compensa y no se devuelve. -/
theorem sinOpcionNoHayDevolucion (deducibles devengadas : Centimos) :
    resultadoDeLaLiquidacion deducibles devengadas false ≠ .aDevolver (deducibles - devengadas) := by
  unfold resultadoDeLaLiquidacion
  split
  · simp
  · split
    · simp
    · simp

/-- [LIVA 115.Uno] [LIVA 116.Uno] Con la opción por la devolución, el saldo a favor se devuelve y no se
compensa. -/
theorem conOpcionNoHayCompensacion (deducibles devengadas : Centimos) :
    resultadoDeLaLiquidacion deducibles devengadas true ≠ .aCompensar (deducibles - devengadas) := by
  unfold resultadoDeLaLiquidacion
  split
  · simp
  · split
    · simp
    · simp

/-- [LIVA 99.Uno] Con cuotas devengadas mayores que las deducibles, el resultado es siempre una cuota a
ingresar, con independencia de la opción por la devolución. -/
theorem conMasDevengadasSiempreSeIngresa (deducibles devengadas : Centimos)
    (h : devengadas > deducibles) (b : Bool) :
    resultadoDeLaLiquidacion deducibles devengadas b = .aIngresar (devengadas - deducibles) := by
  unfold resultadoDeLaLiquidacion
  rw [ite_eq_left h]

/-- Aritmética auxiliar: el 100 por 100 de una cuota es la cuota. -/
theorem aplicarPorcentajeCien (x : Centimos) : aplicarPorcentaje x 100 = x := by
  unfold aplicarPorcentaje
  exact Nat.mul_div_left x (by decide : 0 < 100)

/-! ## Flujo 1. Entrega interior sujeta y no exenta: base imponible, tipo y cuota repercutida

El recorrido del hecho imponible a la repercusión: la operación es entrega de bienes
([LIVA 4.Uno], [LIVA 8.Uno]), se entiende realizada en el territorio de aplicación ([LIVA 68]), no
está exenta ([LIVA 20]) ni no sujeta ([LIVA 7]), se le fijan las partidas que integran la base
([LIVA 78.Uno] a [LIVA 78.Tres]) y se le aplica el tipo del devengo ([LIVA 90.Uno], [LIVA 90.Dos],
[LIVA 91.Uno], [LIVA 91.Dos]) para obtener la cuota que se repercute ([LIVA 88.Uno]). -/

/-- [LIVA 4.Uno] [LIVA 7] [LIVA 8.Uno] [LIVA 20] [LIVA 68] [LIVA 78] [LIVA 88.Uno] [LIVA 90]
[LIVA 91] Escenario de una entrega interior: los datos del hecho imponible, los del lugar de
realización, la eventual exención del art. 20 o no sujeción del art. 7, las líneas de contraprestación
que el art. 78 manda incluir o excluir y el tipo impositivo. -/
structure EntregaInterior where
  /-- Datos de la entrega de bienes del art. 8.Uno. -/
  datos : HechoImponible.DatosDeEntregaDeBienes := {}
  /-- Datos del lugar de realización del art. 68. -/
  lugar : LugarYDevengo.Entrega := {}
  /-- La operación está exenta por el art. 20. -/
  exentaPorElArt20 : Bool := false
  /-- La operación no está sujeta por alguno de los supuestos del art. 7. -/
  noSujetaPorElArt7 : Bool := false
  /-- Líneas de contraprestación con el concepto del art. 78 y su importe. -/
  lineas : List BaseSujetosYTipos.Linea := []
  /-- Tipo impositivo aplicable a la operación. -/
  tipo : BaseSujetosYTipos.TipoImpositivo := .general
  deriving Repr, DecidableEq

/-- [LIVA 4.Uno] [LIVA 8.Uno] ¿Es entrega de bienes la operación? -/
def esEntregaDeBienes (e : EntregaInterior) : Bool := HechoImponible.esEntregaDeBienes e.datos

/-- [LIVA 68] ¿Se entiende realizada la entrega en el territorio de aplicación del impuesto? -/
def realizadaEnElTerritorio (e : EntregaInterior) : Bool :=
  (LugarYDevengo.lugarEntrega e.lugar).enElTAI

/-- [LIVA 4.Uno] [LIVA 7] [LIVA 20] ¿Está la operación sujeta y no exenta? Es la condición que la
repercusión del art. 88.Uno presupone y que ni el módulo de tipos ni el de la base comprueban. -/
def estaSujetaYNoExenta (e : EntregaInterior) : Bool :=
  esEntregaDeBienes e && realizadaEnElTerritorio e && !e.exentaPorElArt20 && !e.noSujetaPorElArt7

/-- [LIVA 78.Uno] [LIVA 78.Dos] [LIVA 78.Tres] Base imponible de la entrega: las partidas que el
art. 78 manda incluir y ninguna de las que excluye. -/
def baseImponible (e : EntregaInterior) : Centimos := BaseSujetosYTipos.baseImponible e.lineas

/-- [LIVA 88.Uno] [LIVA 90.Uno] [LIVA 91] Cuota repercutida: la que resulta de aplicar el tipo a la
base, y cero si la operación no está sujeta o está exenta, porque en tal caso no hay cuota que
repercutir. -/
def cuotaRepercutida (e : EntregaInterior) : Centimos :=
  if estaSujetaYNoExenta e then BaseSujetosYTipos.cuota (baseImponible e) e.tipo else 0

/-- [LIVA 78.Uno] [LIVA 88.Uno] Importe total de la factura: base más cuota repercutida. -/
def totalDeLaFactura (e : EntregaInterior) : Centimos := baseImponible e + cuotaRepercutida e

/-! ### Escenarios de la entrega interior -/

/-- [LIVA 78.Dos] [LIVA 78.Tres] Entrega de maquinaria de 1.000 euros con 50 de envases, un descuento
previo de 100 y una indemnización de 30 que no es contraprestación: la base es 1.050 euros. -/
def entregaDeMaquinaria : EntregaInterior :=
  { lineas :=
      [{ concepto := .comisionesPortesYTransporte, importe := euros 1000 },
       { concepto := .envasesYEmbalajes, importe := euros 50 },
       { concepto := .descuentoPrevioOSimultaneo, importe := euros 100 },
       { concepto := .indemnizacionQueNoEsContraprestacion, importe := euros 30 }] }

/-- [LIVA 78.Uno] Las partidas excluidas no minoran la base: el descuento y la indemnización quedan
fuera de la suma y la base es la de las dos incluidas. -/
example : baseImponible entregaDeMaquinaria = euros 1050 := by decide

/-- [LIVA 90.Uno] Mil cincuenta euros al 21 por 100 son 220,50 euros de cuota repercutida. -/
example : cuotaRepercutida entregaDeMaquinaria = 22050 := by decide

/-- [LIVA 91.Uno] La misma base al 10 por 100 son 105 euros. -/
example : cuotaRepercutida { entregaDeMaquinaria with tipo := .reducido } = euros 105 := by decide

/-- [LIVA 91.Dos] La misma base al 4 por 100 son 42 euros. -/
example : cuotaRepercutida { entregaDeMaquinaria with tipo := .superreducido } = euros 42 := by decide

/-- [LIVA 78.Uno] La factura completa suma base y cuota: 1.270,50 euros. -/
example : totalDeLaFactura entregaDeMaquinaria = 127050 := by decide

/-- [LIVA 20.Uno] La entrega exenta no repercute cuota: la factura es la base. -/
example : cuotaRepercutida { entregaDeMaquinaria with exentaPorElArt20 := true } = 0 := by decide
example : totalDeLaFactura { entregaDeMaquinaria with exentaPorElArt20 := true } = euros 1050 := by
  decide

/-- [LIVA 7] La operación no sujeta tampoco repercute. -/
example : cuotaRepercutida { entregaDeMaquinaria with noSujetaPorElArt7 := true } = 0 := by decide

/-- [LIVA 68.Uno] Puesta a disposición en un país tercero: la entrega no se entiende realizada en el
territorio de aplicación y no hay cuota que repercutir. -/
example :
    cuotaRepercutida
      { entregaDeMaquinaria with lugar := { puestaADisposicion := .paisTercero } } = 0 := by decide

/-- [LIVA 4.Uno] Un bien incorporal no es objeto de entrega de bienes: no hay operación que gravar. -/
example : cuotaRepercutida { entregaDeMaquinaria with datos := { clase := .incorporal } } = 0 := by
  decide

/-! ### Comprobaciones de la entrega interior -/

/-- [LIVA 90.Uno] [LIVA 91.Uno] [LIVA 91.Dos] Ningún tipo del art. 91 supera el 100 por 100: los cuatro
porcentajes de la ley están por debajo. -/
theorem elTipoNoSuperaElCienPorCien (t : BaseSujetosYTipos.TipoImpositivo) : t.pb ≤ 10000 := by
  cases t <;> decide

/-- [LIVA 78.Uno] [LIVA 90.Uno] La cuota repercutida nunca supera la base imponible: la repercusión
añade el impuesto, no lo duplica. -/
theorem laCuotaNoSuperaLaBase (e : EntregaInterior) : cuotaRepercutida e ≤ baseImponible e := by
  unfold cuotaRepercutida
  split
  · exact aplicarPB_le_self (baseImponible e) e.tipo.pb (elTipoNoSuperaElCienPorCien e.tipo)
  · exact Nat.zero_le (baseImponible e)

/-- [LIVA 20.Uno] Una entrega exenta no genera cuota repercutida aunque se le aplique el tipo general. -/
theorem laEntregaExentaNoRepercute (e : EntregaInterior) (h : e.exentaPorElArt20 = true) :
    cuotaRepercutida e = 0 := by
  unfold cuotaRepercutida estaSujetaYNoExenta
  rw [h]
  simp

/-- [LIVA 7] Una operación no sujeta tampoco genera cuota repercutida. -/
theorem laOperacionNoSujetaNoRepercute (e : EntregaInterior) (h : e.noSujetaPorElArt7 = true) :
    cuotaRepercutida e = 0 := by
  unfold cuotaRepercutida estaSujetaYNoExenta
  rw [h]
  simp

/-- [LIVA 68] Una entrega que no se entiende realizada en el territorio de aplicación no genera cuota
repercutida. -/
theorem laEntregaFueraDelTerritorioNoRepercute (e : EntregaInterior)
    (h : realizadaEnElTerritorio e = false) : cuotaRepercutida e = 0 := by
  unfold cuotaRepercutida estaSujetaYNoExenta
  rw [h]
  simp

/-- [LIVA 88.Uno] El total de la factura es la base más la cuota repercutida. -/
theorem elTotalEsLaBaseMasLaCuota (e : EntregaInterior) :
    totalDeLaFactura e = baseImponible e + cuotaRepercutida e := rfl

/-- [LIVA 90.Dos] Tipo aplicable a la operación: el vigente en el momento del devengo, con independencia
del momento del pago y de la fecha de la factura. -/
def tipoDelDevengo (tipoEnElDevengo tipoEnElPago tipoEnLaFactura :
    BaseSujetosYTipos.TipoImpositivo) : BaseSujetosYTipos.TipoImpositivo :=
  BaseSujetosYTipos.tipoAplicableAlDevengo tipoEnElDevengo tipoEnElPago tipoEnLaFactura

/-- [LIVA 90.Dos] Manda siempre el tipo del devengo, y el flujo lo hereda sin corregirlo. -/
theorem mandaElTipoDelDevengo (a b c : BaseSujetosYTipos.TipoImpositivo) :
    tipoDelDevengo a b c = a := rfl

/-- [LIVA 90.Dos] Una entrega devengada al 4 por 100, pagada y facturada al 21, sigue tributando al 4. -/
example : cuotaRepercutida
    { entregaDeMaquinaria with tipo := tipoDelDevengo .superreducido .general .general } =
  euros 42 := by decide

/-! ### Variante del flujo 1: el contrato con un ente público

[LIVA 88.Uno], párrafo segundo: en las operaciones con entes públicos se entiende que el importe global
contratado comprende el impuesto, de modo que la base es el importe dividido por uno más el tipo y la
cuota, la diferencia. -/

/-- [LIVA 88.Uno] Contrato con un ente público: importe global contratado y tipo aplicable. -/
structure ContratoConEntePublico where
  /-- Importe global contratado, que ya comprende el impuesto. -/
  importeGlobal : Centimos := 0
  /-- Tipo impositivo aplicable. -/
  tipo : BaseSujetosYTipos.TipoImpositivo := .general
  deriving Repr, DecidableEq

/-- [LIVA 88.Uno] Base imponible del contrato: el importe global descompuesto por el tipo. -/
def baseDelContrato (c : ContratoConEntePublico) : Centimos :=
  BaseSujetosYTipos.baseDelContratoConEntePublico c.importeGlobal c.tipo.pb

/-- [LIVA 88.Uno] Cuota repercutida al ente público: lo que del importe global no es base. -/
def cuotaDelContrato (c : ContratoConEntePublico) : Centimos :=
  BaseSujetosYTipos.cuotaDelContratoConEntePublico c.importeGlobal c.tipo.pb

/-- [LIVA 88.Uno] Un contrato de 1.210 euros al 21 por 100: 1.000 de base y 210 de cuota. -/
def contratoDe1210Euros : ContratoConEntePublico := { importeGlobal := 121000 }

example : baseDelContrato contratoDe1210Euros = euros 1000 := by decide
example : cuotaDelContrato contratoDe1210Euros = euros 210 := by decide
example : baseDelContrato { importeGlobal := 121000, tipo := .reducido } = euros 1100 := by decide

/-- [LIVA 88.Uno] La base del contrato nunca supera el importe global contratado. -/
theorem laBaseDelContratoNoSuperaElImporte (c : ContratoConEntePublico) :
    baseDelContrato c ≤ c.importeGlobal := by
  unfold baseDelContrato BaseSujetosYTipos.baseDelContratoConEntePublico
  split
  · exact Nat.zero_le c.importeGlobal
  · calc c.importeGlobal * 10000 / (10000 + c.tipo.pb)
        ≤ c.importeGlobal * 10000 / 10000 :=
          Nat.div_le_div_left (Nat.le_add_right 10000 c.tipo.pb) (by decide : 0 < 10000)
      _ = c.importeGlobal := Nat.mul_div_left c.importeGlobal (by decide : 0 < 10000)

/-- [LIVA 88.Uno] Base y cuota del contrato suman exactamente el importe global: el impuesto no
incrementa lo contratado. -/
theorem laCuotaEstaComprendidaEnElImporte (c : ContratoConEntePublico) :
    baseDelContrato c + cuotaDelContrato c = c.importeGlobal := by
  unfold cuotaDelContrato BaseSujetosYTipos.cuotaDelContratoConEntePublico
  exact Nat.add_sub_of_le (laBaseDelContratoNoSuperaElImporte c)

/-! ### Variante del flujo 1: la entrega a un comerciante minorista en recargo de equivalencia

[LIVA 154.Dos] y [LIVA 161]: sobre la misma base, el proveedor repercute además el recargo, y el
minorista no deduce las cuotas soportadas de las actividades a las que afecta el régimen. -/

/-- [LIVA 161] Recargo de equivalencia que se repercute sobre la base de una entrega a comerciante
minorista, cero si la entrega no está sujeta y no exenta. -/
def recargoDeEquivalencia (e : EntregaInterior)
    (p : RecargoEquivalenciaYCaja.Producto) : Centimos :=
  if estaSujetaYNoExenta e then aplicarPB (baseImponible e) (RecargoEquivalenciaYCaja.tipoRecargo {} p)
  else 0

/-- [LIVA 161] Escenario del recargo: 150 euros de base con el producto al tipo general. -/
def entregaDeCientoCincuenta : EntregaInterior :=
  { lineas := [{ concepto := .comisionesPortesYTransporte, importe := euros 150 }] }

/-- [LIVA 161.1.º] Ciento cincuenta euros de base: 5,20 por 100 de recargo, 7,80 euros. -/
example : recargoDeEquivalencia entregaDeCientoCincuenta {} = 780 := by decide

/-- [LIVA 161.2.º] La misma base con el producto al tipo reducido lleva el 1,40 por 100: 2,10 euros. -/
example : recargoDeEquivalencia entregaDeCientoCincuenta { tipo := .reducido } = 210 := by decide

/-- [LIVA 161.3.º] Con el producto al tipo superreducido, el 0,50 por 100: 0,75 euros. -/
example : recargoDeEquivalencia entregaDeCientoCincuenta { tipo := .superreducido } = 75 := by decide

/-- [LIVA 154.Dos] El recargo no se repercute sobre una entrega exenta: no hay base sobre la que
girarlo. -/
example : recargoDeEquivalencia { entregaDeMaquinaria with exentaPorElArt20 := true } {} = 0 := by
  decide

/-- [LIVA 154.Dos] El minorista no deduce las cuotas soportadas que afectan al comercio minorista, y
el recargo tampoco le habilita a deducir. -/
theorem elMinoristaNoDeduceLoQueAfectaAlRecargo :
    RecargoEquivalenciaYCaja.puedeDeducirCuotaSoportada true = false := by decide

/-- [LIVA 161] El recargo no sigue al tipo del impuesto de la entrega sino al que el módulo del
recargo guarda en el producto: con la entrega al 10 por 100 y el producto al 21, se gira el 5,20 por
100. Es el desajuste que describe el docstring del módulo, y el flujo lo deja a la vista. -/
theorem elRecargoNoSigueAlTipoDeLaEntrega :
    recargoDeEquivalencia { entregaDeCientoCincuenta with tipo := .reducido } {} = 780 := by decide

/-! ## Flujo 2. Operación con prorrata: cuota deducible y liquidación

El sujeto pasivo realiza a la vez operaciones que originan el derecho a deducir y otras que no
([LIVA 102.Uno]): la prorrata general reparte las cuotas soportadas por el porcentaje del art. 104.Dos,
con su redondeo en la unidad superior, y la especial deduce cada cuota según el uso del bien o
servicio ([LIVA 106.Uno]). La cuota deducible del año se compara con las devengadas ([LIVA 99.Uno]) y
el saldo se ingresa, se compensa ([LIVA 99.Cinco]) o se devuelve ([LIVA 115.Uno], [LIVA 116.Uno]). -/

/-- [LIVA 95] [LIVA 96] [LIVA 106] Cuota soportada del ejercicio con los datos que la prorrata necesita:
la cuota, el porcentaje que deja el art. 95, el uso del bien o servicio a efectos de la especial y la
exclusión total del art. 96. -/
structure CuotaSoportada where
  /-- Cuota soportada del período. -/
  cuota : Centimos := 0
  /-- Porcentaje deducible que resulta del art. 95 (100 si la afectación es directa y exclusiva). -/
  porcentaje95 : Nat := 100
  /-- Uso del bien o servicio según los tres grados del art. 106.Uno. -/
  uso : DeduccionesYProrrata.UsoEnLaProrrataEspecial := .soloEnParteConDerecho
  /-- La cuota no es deducible en ninguna proporción por el art. 96. -/
  excluidaPorElArt96 : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 95] [LIVA 96] Cuota que llega a la prorrata: cero si la excluye el art. 96 y, en otro caso,
la cuota minorada por el porcentaje del art. 95. -/
def CuotaSoportada.deducibleTras95y96 (c : CuotaSoportada) : Centimos :=
  if c.excluidaPorElArt96 then 0 else aplicarPorcentaje c.cuota c.porcentaje95

/-- [LIVA 95.Cuatro] El combustible de un turismo de uso mixto llega a la prorrata con el 50 por 100 del
art. 95.Tres. -/
example : ({ cuota := euros 1000, porcentaje95 := 50 } : CuotaSoportada).deducibleTras95y96 =
  euros 500 := by decide

/-- [LIVA 96.Uno] Una atención a clientes no llega a la prorrata: la excluye el art. 96 y el porcentaje
del art. 95 no la rescata. -/
example : ({ cuota := euros 1000, excluidaPorElArt96 := true } : CuotaSoportada).deducibleTras95y96 =
  0 := by decide

/-- [LIVA 99] [LIVA 102] [LIVA 103] [LIVA 104] [LIVA 105] [LIVA 106] Ejercicio del sujeto pasivo con
prorrata: las operaciones del año natural que fijan el porcentaje, las cuotas soportadas, las devengadas
y las opciones por la prorrata especial y por la devolución. -/
structure Ejercicio where
  /-- Operaciones del año natural a efectos de la prorrata general ([LIVA 104.Dos]). -/
  operaciones : List DeduccionesYProrrata.OperacionDeProrrata := []
  /-- Cuotas soportadas del ejercicio. -/
  cuotasSoportadas : List CuotaSoportada := []
  /-- Cuotas devengadas del ejercicio. -/
  cuotasDevengadas : Centimos := 0
  /-- El sujeto pasivo opta por la prorrata especial ([LIVA 103.Dos.1.º]). -/
  optaPorLaProrrataEspecial : Bool := false
  /-- El sujeto pasivo opta por la devolución del saldo a favor ([LIVA 99.Cinco], [LIVA 116.Uno]). -/
  optaPorLaDevolucion : Bool := false
  /-- El sujeto pasivo está en el supuesto del art. 116 y devuelve al término de cada período. -/
  esDelArt116 : Bool := false
  /-- Año de la declaración en que se origina el saldo. -/
  anio : Nat := 2026
  deriving Repr, DecidableEq

/-- [LIVA 104.Dos] [LIVA 105.Cuatro] Porcentaje de la prorrata del ejercicio: el de la general, que es
también el que la especial aplica a los usos parciales del art. 106.Uno.3.ª. -/
def porcentajeDeProrrata (e : Ejercicio) : Nat :=
  DeduccionesYProrrata.prorrataDefinitiva e.operaciones

/-- [LIVA 105.Seis] Suma de las cuotas soportadas que son deducibles por su origen, antes de la
prorrata. -/
def cuotasDeduciblesPorSuOrigen (e : Ejercicio) : Centimos :=
  (e.cuotasSoportadas.map CuotaSoportada.deducibleTras95y96).sum

/-- [LIVA 105.Seis] Cuota deducible si se aplica la prorrata general: el porcentaje sobre la suma de las
cuotas soportadas deducibles. -/
def porLaProrrataGeneral (e : Ejercicio) : Centimos :=
  DeduccionesYProrrata.deduccionAnualConLaProrrata (cuotasDeduciblesPorSuOrigen e)
    (porcentajeDeProrrata e)

/-- [LIVA 106.Uno] Cuota deducible si se aplica la prorrata especial: cuota íntegra en el uso exclusivo
con derecho, nada en el exclusivo sin derecho y el porcentaje de la general en el uso parcial. -/
def porLaProrrataEspecial (e : Ejercicio) : Centimos :=
  (e.cuotasSoportadas.map (fun c =>
    DeduccionesYProrrata.deduccionEnLaProrrataEspecialConLimites c.uso
      (aplicarPorcentaje c.cuota c.porcentaje95) (porcentajeDeProrrata e) c.excluidaPorElArt96)).sum

/-- [LIVA 103.Uno] [LIVA 103.Dos] Clase de prorrata que se aplica en el ejercicio: la especial si el
sujeto pasivo opta por ella o si la general excede en un 10 por 100 a la especial, y la general en otro
caso. -/
def claseDeProrrata (e : Ejercicio) (c : DeduccionesYProrrata.Criterios := {}) :
    DeduccionesYProrrata.ClaseDeProrrata :=
  DeduccionesYProrrata.claseDeProrrata c e.optaPorLaProrrataEspecial (porLaProrrataGeneral e)
    (porLaProrrataEspecial e)

/-- [LIVA 105.Seis] [LIVA 106] Cuota deducible del ejercicio con la prorrata que resulte aplicable. -/
def cuotaDeducible (e : Ejercicio) (c : DeduccionesYProrrata.Criterios := {}) : Centimos :=
  if claseDeProrrata e c = .general then porLaProrrataGeneral e else porLaProrrataEspecial e

/-- [LIVA 99.Uno] [LIVA 99.Cinco] [LIVA 115.Uno] Liquidación del ejercicio: la diferencia entre las
cuotas deducibles y las devengadas, con su destino. -/
def liquidacion (e : Ejercicio) (c : DeduccionesYProrrata.Criterios := {}) : Resultado :=
  resultadoDeLaLiquidacion (cuotaDeducible e c) e.cuotasDevengadas e.optaPorLaDevolucion

/-- [LIVA 115.Uno] [LIVA 116.Uno] Solicitud de devolución que corresponde al ejercicio: el saldo a favor
que la liquidación arroja, con el dato de si el sujeto pasivo es del art. 116. -/
def devolucionDelAnio (e : Ejercicio) (c : DeduccionesYProrrata.Criterios := {}) :
    DeduccionesYProrrata.DevolucionGeneral :=
  { saldoAFavorA31DeDiciembre := (liquidacion e c).saldoAFavor, esDelArt116 := e.esDelArt116 }

/-- [LIVA 99.Cinco] Exceso a favor del ejercicio que se pretende compensar en otro: el saldo del año, su
año de origen y la opción por la devolución, que lo hace no compensable. -/
def excesoDelAnio (e : Ejercicio) (anioDeCompensacion : Nat) : DeduccionesYProrrata.ExcesoAFavor :=
  { importe := (liquidacion e).saldoAFavor
    anioDeOrigen := e.anio
    anioDeCompensacion := anioDeCompensacion
    optaPorLaDevolucion := e.optaPorLaDevolucion }

/-! ### Escenarios del flujo 2 -/

/-- [LIVA 104.Dos] Año con 8.000 euros de operaciones con derecho y 2.000 sin derecho: prorrata del 80
por 100; 10.000 euros de cuotas soportadas y 12.000 devengadas. -/
def ejercicioConProrrataGeneral : Ejercicio :=
  { operaciones := DeduccionesYProrrata.anioOchentaPorCiento
    cuotasSoportadas := [{ cuota := euros 10000 }]
    cuotasDevengadas := euros 12000 }

/-- [LIVA 104.Dos] El porcentaje del año es el 80 por 100. -/
example : porcentajeDeProrrata ejercicioConProrrataGeneral = 80 := by decide

/-- [LIVA 105.Seis] Con el 80 por 100, de 10.000 euros soportados se deducen 8.000. -/
example : cuotaDeducible ejercicioConProrrataGeneral = euros 8000 := by decide

/-- [LIVA 103.Uno] Sin opción y sin exceso de la general sobre la especial, la prorrata aplicable es la
general. -/
example : claseDeProrrata ejercicioConProrrataGeneral = .general := by decide

/-- [LIVA 99.Uno] 12.000 devengados y 8.000 deducibles: 4.000 euros a ingresar. -/
example : liquidacion ejercicioConProrrataGeneral = .aIngresar (euros 4000) := by decide

/-- [LIVA 115.Uno] Con cuota a ingresar no hay saldo a favor que devolver. -/
example : (devolucionDelAnio ejercicioConProrrataGeneral).procede = false := by decide

/-- [LIVA 99.Uno] Las mismas deducciones con 5.000 devengados dejan 3.000 a favor. -/
def ejercicioConSaldoAFavor : Ejercicio :=
  { ejercicioConProrrataGeneral with cuotasDevengadas := euros 5000 }

/-- [LIVA 99.Cinco] Sin optar por la devolución, el saldo a favor se compensa en declaraciones
posteriores. -/
example : liquidacion ejercicioConSaldoAFavor = .aCompensar (euros 3000) := by decide

/-- [LIVA 99.Cinco] [LIVA 115.Uno] Con la opción por la devolución, el mismo saldo se devuelve. -/
def ejercicioQueOptaPorLaDevolucion : Ejercicio :=
  { ejercicioConSaldoAFavor with optaPorLaDevolucion := true }

example : liquidacion ejercicioQueOptaPorLaDevolucion = .aDevolver (euros 3000) := by decide

/-- [LIVA 115.Uno] Con saldo a favor y sin ser del art. 116, procede la solicitud de devolución. -/
example : (devolucionDelAnio ejercicioQueOptaPorLaDevolucion).procede = true := by decide

/-- [LIVA 116.Uno] El sujeto del art. 116 devuelve al término de cada período y no por la vía general. -/
example :
    (devolucionDelAnio { ejercicioQueOptaPorLaDevolucion with esDelArt116 := true }).procede = false := by
  decide

/-- [LIVA 99.Cinco] El exceso originado en 2026 se compensa en 2029 y ya no en 2031. -/
example : (excesoDelAnio ejercicioConSaldoAFavor 2029).compensable = true := by decide
example : (excesoDelAnio ejercicioConSaldoAFavor 2031).compensable = false := by decide

/-- [LIVA 104.Dos] Un año con 1.000 euros con derecho y 2.000 sin derecho da 33,33 por 100, que el
art. 104.Dos manda redondear al 34. -/
def ejercicioDeProrrataRedondeada : Ejercicio :=
  { operaciones := DeduccionesYProrrata.anioTresMil
    cuotasSoportadas := [{ cuota := euros 2000 }]
    cuotasDevengadas := euros 1000 }

example : porcentajeDeProrrata ejercicioDeProrrataRedondeada = 34 := by decide
example : cuotaDeducible ejercicioDeProrrataRedondeada = euros 680 := by decide

/-- [LIVA 106.Uno] Ejercicio con los tres grados de uso y una cuota excluida por el art. 96: la general
deduce 2.000 euros y la especial 1.800, de modo que la especial es obligatoria por el art. 103.Dos.2.º. -/
def ejercicioConProrrataEspecial : Ejercicio :=
  { operaciones := DeduccionesYProrrata.anioOchentaPorCiento
    cuotasSoportadas :=
      [{ cuota := euros 1000, uso := .exclusivamenteConDerecho },
       { cuota := euros 500, uso := .exclusivamenteSinDerecho },
       { cuota := euros 1000, uso := .soloEnParteConDerecho },
       { cuota := euros 200, excluidaPorElArt96 := true }]
    cuotasDevengadas := euros 5000 }

/-- [LIVA 105.Seis] Por la general se deducen 2.000 euros: el 80 por 100 de las 2.500 que son deducibles
por su origen. -/
example : porLaProrrataGeneral ejercicioConProrrataEspecial = euros 2000 := by decide

/-- [LIVA 106.Uno] Por la especial se deducen 1.800 euros: 1.000 íntegros, 0 del uso exclusivo sin
derecho, 800 del uso parcial y 0 de la cuota excluida. -/
example : porLaProrrataEspecial ejercicioConProrrataEspecial = euros 1800 := by decide

/-- [LIVA 103.Dos.2.º] La general excede en un 10 por 100 a la especial, de modo que la prorrata
especial se impone sin necesidad de opción. -/
example : claseDeProrrata ejercicioConProrrataEspecial = .especial := by decide
example : cuotaDeducible ejercicioConProrrataEspecial = euros 1800 := by decide

/-- [LIVA 99.Uno] Con 5.000 devengados y 1.800 deducibles, quedan 3.200 a ingresar. -/
example : liquidacion ejercicioConProrrataEspecial = .aIngresar (euros 3200) := by decide

/-- [LIVA 103.Dos.1.º] La opción por la especial basta aunque la general no exceda a la especial. -/
example : claseDeProrrata { ejercicioConProrrataGeneral with optaPorLaProrrataEspecial := true } =
  .especial := by decide

/-- [LIVA 105.Cuatro] La regularización de la última autoliquidación: con provisional del 80 por 100 y
definitiva del 75, se dedujeron de más 500 euros y se ingresan. -/
example :
    DeduccionesYProrrata.regularizacionDeLaProrrata (euros 10000) 80 75 = euros 500 := by decide

/-- [LIVA 105.Cuatro] Con provisional del 70 y definitiva del 75, la regularización es una deducción
complementaria de 500 euros. -/
example :
    DeduccionesYProrrata.regularizacionDeLaProrrata (euros 10000) 70 75 = -euros 500 := by decide

/-! ### Comprobaciones del flujo 2 -/

/-- Aritmética auxiliar del art. 105.Cuatro: si la regularización es una deducción complementaria
—negativa—, restarla devuelve la deducción definitiva. -/
theorem restaDeUnaRegularizacionNegativa {a b : Centimos} (h : a ≤ b) :
    (a : Saldo) - -((b - a : Centimos) : Saldo) = (b : Saldo) := by
  rw [Int.sub_neg, ← Int.natCast_add, Nat.add_sub_of_le h]

/-- Aritmética auxiliar del art. 105.Cuatro: si la regularización es un ingreso —positiva—, restarla
devuelve también la deducción definitiva. -/
theorem restaDeUnaRegularizacionPositiva {a b : Centimos} (h : b ≤ a) :
    (a : Saldo) - ((a - b : Centimos) : Saldo) = (b : Saldo) := by
  rw [← Int.ofNat_sub (Nat.sub_le a b), Nat.sub_sub_self h]

/-- [LIVA 105.Cuatro] La deducción con la prorrata provisional menos la regularización del art. 105.Cuatro
es exactamente la deducción con la prorrata definitiva: el año cuadra por construcción, sin que sobre ni
falte cuota, tanto si la regularización es un ingreso como si es una deducción complementaria. -/
theorem laRegularizacionCuadraElAnio (cuotas : Centimos) (provisional definitiva : Nat) :
    (DeduccionesYProrrata.deduccionAnualConLaProrrata cuotas provisional : Saldo) -
        DeduccionesYProrrata.regularizacionDeLaProrrata cuotas provisional definitiva =
      (DeduccionesYProrrata.deduccionAnualConLaProrrata cuotas definitiva : Saldo) := by
  unfold DeduccionesYProrrata.regularizacionDeLaProrrata
    DeduccionesYProrrata.cuotaDiferencialDelPeriodo
    DeduccionesYProrrata.deduccionAnualConLaProrrata
  by_cases h : aplicarPorcentaje cuotas provisional < aplicarPorcentaje cuotas definitiva
  · rw [ite_eq_left h]
    exact restaDeUnaRegularizacionNegativa (Nat.le_of_lt h)
  · rw [ite_eq_right h]
    exact restaDeUnaRegularizacionPositiva (Nat.le_of_not_lt h)

/-- [LIVA 103.Uno] [LIVA 103.Dos] Cuando el exceso del 10 por 100 concurre, la prorrata aplicable es
siempre la especial, opte o no el sujeto pasivo. -/
theorem laEspecialSeImponeSiLaGeneralExcede (e : Ejercicio)
    (c : DeduccionesYProrrata.Criterios)
    (h : DeduccionesYProrrata.excedeEnDiezPorCiento c (porLaProrrataGeneral e)
      (porLaProrrataEspecial e) = true) :
    claseDeProrrata e c = .especial := by
  unfold claseDeProrrata DeduccionesYProrrata.claseDeProrrata
    DeduccionesYProrrata.procedeLaProrrataEspecial
  rw [h]
  simp

/-- [LIVA 105.Seis] La cuota deducible del ejercicio es una de las dos: la de la general o la de la
especial, sin que el flujo mezcle importes de una y otra. -/
theorem laCuotaDeducibleEsLaDeUnaSolaProrrata (e : Ejercicio)
    (c : DeduccionesYProrrata.Criterios) :
    cuotaDeducible e c = porLaProrrataGeneral e ∨ cuotaDeducible e c = porLaProrrataEspecial e := by
  unfold cuotaDeducible
  split
  · exact Or.inl rfl
  · exact Or.inr rfl

/-- [LIVA 99.Cinco] [LIVA 102.Uno] La prorrata no procede si no hay operaciones que no originen el
derecho: el sujeto que sólo realiza operaciones con derecho deduce íntegro y no reparte nada. -/
theorem sinOperacionesSinDerechoNoHayProrrata (usos : List DeduccionesYProrrata.UsoOperacion)
    (h : usos.any (fun u => !u.originaDerecho) = false) :
    DeduccionesYProrrata.procedeLaProrrata usos = false :=
  DeduccionesYProrrata.sin_operaciones_sin_derecho_no_hay_prorrata usos h

/-- [LIVA 102.Uno] Con una operación exenta del art. 20 y una sujeta y no exenta, la prorrata sí
procede: es el caso que el flujo 4 introduce en el año. -/
theorem conOperacionExentaProcedeLaProrrata :
    DeduccionesYProrrata.procedeLaProrrata
      [.interiorSujetaYNoExenta, .interiorExentaNoComprendida] = true := by decide

/-- [LIVA 99.Cinco] El exceso del año no es compensable si el sujeto pasivo optó por la devolución. -/
theorem elExcesoNoSeCompensaSiSeOptaPorLaDevolucion (e : Ejercicio) (anio : Nat)
    (h : e.optaPorLaDevolucion = true) : (excesoDelAnio e anio).compensable = false :=
  DeduccionesYProrrata.la_opcion_por_la_devolucion_excluye_la_compensacion _ h

/-- [LIVA 115.Uno] Sin saldo a favor al término del período no procede la solicitud de devolución. -/
theorem sinSaldoAFavorNoHayDevolucion (e : Ejercicio) (c : DeduccionesYProrrata.Criterios)
    (h : (liquidacion e c).saldoAFavor = 0) : (devolucionDelAnio e c).procede = false := by
  unfold devolucionDelAnio DeduccionesYProrrata.DevolucionGeneral.procede
  rw [h]
  simp

/-- [LIVA 99.Uno] La liquidación del flujo es la del art. 99.Uno: su saldo con signo coincide con la
cuota diferencial de las cuotas deducibles y devengadas del ejercicio. -/
theorem laLiquidacionDelEjercicioEsLaCuotaDiferencial (e : Ejercicio)
    (c : DeduccionesYProrrata.Criterios) :
    (liquidacion e c).saldo =
      DeduccionesYProrrata.cuotaDiferencialDelPeriodo (cuotaDeducible e c) e.cuotasDevengadas :=
  elSaldoDelResultadoEsLaCuotaDiferencial _ _ _


/-! ## Flujo 3. Adquisición intracomunitaria e inversión del sujeto pasivo

La operación se define por obtener el poder de disposición sobre un bien mueble corporal expedido desde
otro Estado miembro al territorio de aplicación ([LIVA 15.Uno]), se sitúa por la llegada de la
expedición ([LIVA 71.Uno]) o por el número de identificación español ([LIVA 71.Dos]), tiene por base la
del art. 82 y por sujeto pasivo al adquirente ([LIVA 85]), que autoliquida la cuota y la deduce en la
misma declaración si el destino del bien origina el derecho ([LIVA 92.Uno], [LIVA 95]). La segunda mitad
del flujo es la inversión del sujeto pasivo de los servicios: quien los presta no está establecido y el
destinatario empresario asume la condición de sujeto pasivo ([LIVA 84.Uno.2.º.a)]). -/

/-- [LIVA 15.Uno] [LIVA 26] [LIVA 71] [LIVA 82] [LIVA 85] Escenario de una adquisición intracomunitaria:
datos del hecho imponible, lugar de realización, base, exención del art. 26, tipo y porcentaje deducible
que el destino del bien permite. -/
structure OperacionIntracomunitaria where
  /-- Datos del hecho imponible del art. 15.Uno. -/
  datos : HechoImponible.DatosDeAdquisicionIntracomunitariaDeBienes := {}
  /-- Datos del lugar de realización del art. 71. -/
  lugar : LugarYDevengo.Adquisicion := {}
  /-- Datos de la base imponible del art. 82. -/
  base : BaseSujetosYTipos.AdquisicionIntracomunitaria :=
    { aplicaElArt71Dos := false, baseSegunElCapituloI := 0, baseNoGravadaEnElEstadoDeLlegada := 0 }
  /-- Datos de la exención del art. 26. -/
  datosDelArt26 : ExencionesExteriores.AdquisicionIntracomunitaria := {}
  /-- Tipo impositivo aplicable. -/
  tipo : BaseSujetosYTipos.TipoImpositivo := .general
  /-- Porcentaje de la cuota devengada que el adquirente puede deducir por el destino del bien. -/
  porcentajeDeducible : Nat := 100
  deriving Repr, DecidableEq

/-- [LIVA 15.Uno] ¿Es adquisición intracomunitaria de bienes? -/
def esAdquisicionIntracomunitaria (o : OperacionIntracomunitaria) : Bool :=
  HechoImponible.esAdquisicionIntracomunitariaDeBienes o.datos

/-- [LIVA 71] ¿Se entiende realizada la adquisición en el territorio de aplicación del impuesto? -/
def adquisicionEnElTerritorio (o : OperacionIntracomunitaria) : Bool :=
  (LugarYDevengo.lugarAIB o.lugar).enElTAI

/-- [LIVA 82.Uno] [LIVA 82.Dos] Base imponible de la adquisición. -/
def baseDeLaAdquisicion (o : OperacionIntracomunitaria) : Centimos :=
  BaseSujetosYTipos.baseDeLaAdquisicionIntracomunitaria o.base

/-- [LIVA 85] Sujeto pasivo de la adquisición intracomunitaria: quien la realiza, no el proveedor. -/
def sujetoPasivo (_ : OperacionIntracomunitaria) : BaseSujetosYTipos.SujetoPasivoDeLaAdquisicion :=
  BaseSujetosYTipos.sujetoPasivoDeLaAdquisicionIntracomunitaria

/-- [LIVA 26] ¿Está exenta la adquisición por el art. 26? -/
def exentaPorElArt26 (o : OperacionIntracomunitaria) : Bool := o.datosDelArt26.exentaB

/-- [LIVA 71.Uno] [LIVA 71.Dos] [LIVA 82.Uno] [LIVA 82.Dos] ¿Concuerdan el lugar y la base? El flujo
aplica el art. 71.Dos a la base solo cuando es ese mismo apartado el que sitúa la operación en el
territorio de aplicación; los dos módulos no lo comprueban entre sí. -/
def coherenciaDelArt71 (o : OperacionIntracomunitaria) : Bool :=
  o.base.aplicaElArt71Dos ==
    (LugarYDevengo.art71DosEnTAI o.lugar && !LugarYDevengo.art71UnoEnTAI o.lugar)

/-- [LIVA 15.Uno] [LIVA 26] [LIVA 71] [LIVA 82] ¿Se liquida la adquisición? Hace falta el hecho
imponible, el lugar en el territorio de aplicación, que no esté exenta y que la base concuerde con el
lugar. -/
def seLiquida (o : OperacionIntracomunitaria) : Bool :=
  esAdquisicionIntracomunitaria o && adquisicionEnElTerritorio o && !exentaPorElArt26 o &&
    coherenciaDelArt71 o

/-- [LIVA 84.Uno.2.º] [LIVA 85] Cuota devengada que el adquirente autoliquida: la del tipo sobre la base,
y cero si la adquisición no se liquida. -/
def cuotaDevengada (o : OperacionIntracomunitaria) : Centimos :=
  if seLiquida o then BaseSujetosYTipos.cuota (baseDeLaAdquisicion o) o.tipo else 0

/-- [LIVA 92.Uno] [LIVA 95] [LIVA 96.Tres] Cuota deducible por el adquirente: la devengada, reducida al
porcentaje que el destino del bien permite. -/
def cuotaDeducibleDeLaAdquisicion (o : OperacionIntracomunitaria) : Centimos :=
  if seLiquida o then
    DeduccionesYProrrata.cuotaDeducibleTras95y96 (cuotaDevengada o) 100 o.porcentajeDeducible
  else 0

/-- [LIVA 99.Uno] Cuota diferencial de la adquisición: lo devengado menos lo deducible. -/
def cuotaDiferencial (o : OperacionIntracomunitaria) : Saldo :=
  DeduccionesYProrrata.cuotaDiferencialDelPeriodo (cuotaDeducibleDeLaAdquisicion o) (cuotaDevengada o)

/-! ### Escenarios de la adquisición intracomunitaria -/

/-- [LIVA 15.Uno] [LIVA 71.Uno] [LIVA 82.Uno] Adquisición de 1.000 euros que llega al territorio de
aplicación: base del capítulo I, sin el art. 71.Dos. -/
def adquisicionDeMilEuros : OperacionIntracomunitaria :=
  { base := { aplicaElArt71Dos := false, baseSegunElCapituloI := euros 1000,
              baseNoGravadaEnElEstadoDeLlegada := euros 600 } }

/-- [LIVA 85] El sujeto pasivo es el adquirente. -/
example : sujetoPasivo adquisicionDeMilEuros = .adquirente := by decide

/-- [LIVA 82.Uno] Sin el art. 71.Dos la base es la del capítulo I: 1.000 euros. -/
example : baseDeLaAdquisicion adquisicionDeMilEuros = euros 1000 := by decide

/-- [LIVA 84.Uno.2.º] La cuota devengada al 21 por 100 es 210 euros. -/
example : cuotaDevengada adquisicionDeMilEuros = euros 210 := by decide

/-- [LIVA 92.Uno] El adquirente que destina el bien a operaciones con derecho deduce los 210 euros y la
adquisición no le deja cuota a ingresar. -/
example : cuotaDeducibleDeLaAdquisicion adquisicionDeMilEuros = euros 210 := by decide
example : cuotaDiferencial adquisicionDeMilEuros = 0 := by decide

/-- [LIVA 106.Uno] Si el destino solo permite deducir el 80 por 100, quedan 42 euros a ingresar. -/
example : cuotaDiferencial { adquisicionDeMilEuros with porcentajeDeducible := 80 } = -4200 := by
  decide

/-- [LIVA 26.Uno] Exenta porque la entrega interior equivalente lo estaría por el art. 20: ni cuota
devengada ni deducible. -/
example :
    cuotaDevengada { adquisicionDeMilEuros with
      datosDelArt26 := { claseDeLaEntregaInterior := some .exentaPorElArticulo20 } } = 0 := by decide

/-- [LIVA 71.Uno] Si la expedición llega a otro Estado miembro, la adquisición no se entiende realizada
en el territorio de aplicación y no se liquida aquí. -/
example :
    cuotaDevengada { adquisicionDeMilEuros with
      lugar := { llegadaExpedicion := .otroEstadoMiembroUE } } = 0 := by decide

/-- [LIVA 71.Dos] [LIVA 82.Dos] Adquisición del art. 13, número 1.º, con número de identificación español
comunicado y no gravada en la llegada: la base es la parte no gravada, 600 euros. -/
def adquisicionDelArt71Dos : OperacionIntracomunitaria :=
  { lugar := { llegadaExpedicion := .otroEstadoMiembroUE, delArt13Uno := true,
               comunicoNIFIVAespanol := true }
    base := { aplicaElArt71Dos := true, baseSegunElCapituloI := euros 1000,
              baseNoGravadaEnElEstadoDeLlegada := euros 600 } }

example : baseDeLaAdquisicion adquisicionDelArt71Dos = euros 600 := by decide
example : cuotaDevengada adquisicionDelArt71Dos = euros 126 := by decide
example : cuotaDiferencial adquisicionDelArt71Dos = 0 := by decide

/-- Desajuste del modelo: una base del art. 71.Dos con el lugar del art. 71.Uno no se liquida, porque los
dos apartados se están contradiciendo. -/
example :
    cuotaDevengada { adquisicionDeMilEuros with
      base := { aplicaElArt71Dos := true, baseSegunElCapituloI := euros 1000,
                baseNoGravadaEnElEstadoDeLlegada := euros 600 } } = 0 := by decide

/-- [LIVA 15.Uno] Un bien inmueble no puede ser objeto de adquisición intracomunitaria. -/
example :
    cuotaDevengada { adquisicionDeMilEuros with datos := { esBienMuebleCorporal := false } } = 0 := by
  decide

/-! ### Escenarios de la inversión del sujeto pasivo -/

/-- [LIVA 84.Uno.2.º.a)] Servicio prestado por quien no está establecido en el territorio de aplicación a
un empresario destinatario establecido en él. -/
structure ServicioConInversion where
  /-- Datos de la operación del art. 84.Uno.2.º.a). -/
  operacion : BaseSujetosYTipos.OperacionNoEstablecida := {}
  /-- Contraprestación de la operación. -/
  base : Centimos := 0
  /-- Tipo impositivo aplicable. -/
  tipo : BaseSujetosYTipos.TipoImpositivo := .general
  deriving Repr, DecidableEq

/-- [LIVA 84.Uno.2.º.a)] ¿Hay inversión del sujeto pasivo por no establecimiento del prestador? -/
def hayInversion (s : ServicioConInversion) : Bool :=
  BaseSujetosYTipos.hayInversionPorNoEstablecimiento s.operacion

/-- [LIVA 84.Uno] Sujeto pasivo del servicio: el destinatario si hay inversión y, si no, quien lo presta. -/
def sujetoPasivoDelServicio (s : ServicioConInversion) : BaseSujetosYTipos.QuienEsSujetoPasivo :=
  BaseSujetosYTipos.sujetoPasivoDeLaOperacion (hayInversion s) false false

/-- [LIVA 84.Uno.2.º] Cuota que el destinatario autoliquida por la inversión: cero si no hay inversión,
porque entonces la repercute quien presta el servicio. -/
def cuotaQueAutoliquidaElDestinatario (s : ServicioConInversion) : Centimos :=
  if hayInversion s then BaseSujetosYTipos.cuota s.base s.tipo else 0

/-- [LIVA 84.Uno.2.º.a)] Un servicio de 1.000 euros de un prestador no establecido a un empresario
español: hay inversión y el destinatario autoliquida 210 euros. -/
def servicioDeNoEstablecido : ServicioConInversion := { base := euros 1000 }

example : hayInversion servicioDeNoEstablecido = true := by decide
example : sujetoPasivoDelServicio servicioDeNoEstablecido = .destinatarioEmpresario := by decide
example : cuotaQueAutoliquidaElDestinatario servicioDeNoEstablecido = euros 210 := by decide

/-- [LIVA 84.Uno.2.º.a')] Si el destinatario tampoco está establecido, no hay inversión y el servicio no
se autoliquida. -/
example :
    sujetoPasivoDelServicio { servicioDeNoEstablecido with
      operacion := { destinatarioTambienNoEstablecido := true } } = .quienRealizaLaOperacion := by
  decide
example :
    cuotaQueAutoliquidaElDestinatario { servicioDeNoEstablecido with
      operacion := { destinatarioTambienNoEstablecido := true } } = 0 := by decide

/-- [LIVA 84.Uno.2.º.a').d')] Un arrendamiento de inmueble sujeto y no exento no invierte al
destinatario. -/
example :
    cuotaQueAutoliquidaElDestinatario { servicioDeNoEstablecido with
      operacion := { arrendamientoDeInmuebleSujetoYNoExento := true } } = 0 := by decide

/-! ### Comprobaciones del flujo 3 -/

/-- [LIVA 85] En toda adquisición intracomunitaria el sujeto pasivo es el adquirente y nunca el
proveedor, diga lo que diga el escenario. -/
theorem elProveedorNuncaEsElSujetoPasivo (o : OperacionIntracomunitaria) :
    sujetoPasivo o ≠ .proveedor := by
  unfold sujetoPasivo BaseSujetosYTipos.sujetoPasivoDeLaAdquisicionIntracomunitaria
  simp

/-- [LIVA 99.Uno] Sin cuota diferencial: devengar y deducir la misma cuota no deja saldo. -/
theorem sinCuotaDiferencial (c : Centimos) :
    DeduccionesYProrrata.cuotaDiferencialDelPeriodo c c = 0 := by
  unfold DeduccionesYProrrata.cuotaDiferencialDelPeriodo
  rw [ite_eq_right (Nat.lt_irrefl c), Nat.sub_self]
  rfl

/-- [LIVA 92.Uno] [LIVA 95] La adquisición que se deduce íntegra se neutraliza: la autoliquidación del
adquirente devenga y deduce la misma cuota y no le deja nada a ingresar. -/
theorem laAdquisicionSeNeutraliza (o : OperacionIntracomunitaria)
    (h : o.porcentajeDeducible = 100) : cuotaDiferencial o = 0 := by
  unfold cuotaDiferencial cuotaDeducibleDeLaAdquisicion
  by_cases hs : seLiquida o
  · rw [ite_eq_left hs, h]
    have hc : DeduccionesYProrrata.cuotaDeducibleTras95y96 (cuotaDevengada o) 100 100 =
        cuotaDevengada o := by
      unfold DeduccionesYProrrata.cuotaDeducibleTras95y96
      rw [aplicarPorcentajeCien, aplicarPorcentajeCien]
    rw [hc]
    exact sinCuotaDiferencial _
  · rw [ite_eq_right hs]
    have hv : cuotaDevengada o = 0 := by
      unfold cuotaDevengada
      rw [ite_eq_right hs]
    rw [hv]
    exact sinCuotaDiferencial 0

/-- [LIVA 84.Uno.2.º.a)] Con inversión, la condición de sujeto pasivo pasa al destinatario empresario y
no se queda en quien presta el servicio. -/
theorem conInversionPagaElDestinatario (s : ServicioConInversion) (h : hayInversion s = true) :
    sujetoPasivoDelServicio s = .destinatarioEmpresario := by
  unfold sujetoPasivoDelServicio BaseSujetosYTipos.sujetoPasivoDeLaOperacion
  rw [h]
  simp

/-- [LIVA 84.Uno.2.º.a)] Sin inversión no hay autoliquidación por el destinatario: la cuota la repercute
quien realiza la operación. -/
theorem sinInversionNoAutoliquidaElDestinatario (s : ServicioConInversion)
    (h : hayInversion s = false) : cuotaQueAutoliquidaElDestinatario s = 0 := by
  unfold cuotaQueAutoliquidaElDestinatario
  rw [h]
  simp

/-- [LIVA 25.Uno] [LIVA 164.Uno.5.º] La entrega intracomunitaria que no consta en la declaración
recapitulativa de operaciones intracomunitarias no está exenta, por mucho que concurran los requisitos
materiales. -/
theorem laEntregaIntracomunitariaSinRecapitulativaNoEstaExenta
    (e : ExencionesExteriores.EntregaIntracomunitaria) (c : ExencionesExteriores.Criterios)
    (h : e.incluidaEnLaDeclaracionRecapitulativa = false) :
    e.exentaB c = false := by
  unfold ExencionesExteriores.EntregaIntracomunitaria.exentaB
  rw [h]
  simp

/-- [LIVA 164.Uno.5.º] La declaración recapitulativa forma parte en todo caso del contenido de la
obligación de información del art. 164.Uno.5.º, tenga o no el sujeto operaciones intracomunitarias. -/
theorem laRecapitulativaEstaSiempreComprendida (hayOperaciones : Bool) :
    GestionYObligaciones.incluidaLaDeclaracionRecapitulativa hayOperaciones = true :=
  GestionYObligaciones.laDeclaracionRecapitulativaEstaSiempreComprendida hayOperaciones


/-! ## Flujo 4. Operación exenta sin derecho a la deducción

El otro extremo del art. 4: la operación está sujeta pero exenta ([LIVA 20.Uno]), de modo que no hay
cuota que repercutir ([LIVA 88.Uno]) y las cuotas soportadas por los bienes y servicios que se destinan a
ella no son deducibles ([LIVA 92.Dos], [LIVA 94.Uno]). La exención se propaga a la entrega posterior del
bien usado en esas operaciones ([LIVA 20.Uno.24]), de modo que la cadena entera queda sin impuesto
soportado ni repercutido. -/

/-- [LIVA 20.Uno] [LIVA 92.Dos] [LIVA 94.Uno] Escenario de una operación exenta: la operación del art. 20,
su contraprestación, el uso al que se destinan los bienes o servicios adquiridos y la cuota soportada por
ellos. -/
structure OperacionExenta where
  /-- Operación del apartado Uno del art. 20. -/
  operacion : ExencionesInteriores.Operacion := .arrendamiento {}
  /-- Contraprestación de la operación. -/
  base : Centimos := 0
  /-- Uso de los bienes o servicios adquiridos a efectos del art. 94.Uno. -/
  uso : DeduccionesYProrrata.UsoOperacion := .interiorExentaNoComprendida
  /-- Cuota soportada por los bienes o servicios adquiridos. -/
  cuotaSoportada : Centimos := 0

/-- [LIVA 20.Uno] ¿Está exenta la operación? -/
def exentaLaOperacion (o : OperacionExenta) : Bool := o.operacion.exenta {}

/-- [LIVA 88.Uno] Cuota que se repercute en una operación exenta: ninguna, por definición. -/
def cuotaQueSeRepercute (_ : OperacionExenta) : Centimos := 0

/-- [LIVA 92.Dos] Porcentaje deducible de las cuotas soportadas según el uso: cero si el uso no origina el
derecho, cien si lo origina íntegro y el de la prorrata cuando concurren los dos. -/
def porcentajeDeducibleDelUso (o : OperacionExenta) (porcentajeDeProrrata : Nat := 0) : Nat :=
  DeduccionesYProrrata.porcentajePorUso [o.uso] porcentajeDeProrrata

/-- [LIVA 92.Dos] [LIVA 94.Uno] Cuota deducible de los bienes o servicios adquiridos para la operación
exenta. -/
def cuotaDeducibleDeLaExenta (o : OperacionExenta) (porcentajeDeProrrata : Nat := 0) : Centimos :=
  aplicarPorcentaje o.cuotaSoportada (porcentajeDeducibleDelUso o porcentajeDeProrrata)

/-- [LIVA 104.Dos.2.º] La operación exenta del art. 20 vista desde la prorrata: computa en el denominador
—es una entrega de bienes o prestación de servicios más— y no en el numerador, porque no origina el
derecho. -/
def comoOperacionDeProrrata (o : OperacionExenta) : DeduccionesYProrrata.OperacionDeProrrata :=
  { conDerecho := o.uso.originaDerecho, importe := o.base }

/-! ### Escenarios del flujo 4 -/

/-- [LIVA 20.Uno.23.º] Arrendamiento de vivienda de 1.000 euros con 50 de cuotas soportadas por el
inmueble arrendado. -/
def arrendamientoDeVivienda : OperacionExenta :=
  { base := euros 1000, cuotaSoportada := euros 50 }

/-- [LIVA 20.Uno.23.º] El arrendamiento de vivienda está exento. -/
example : exentaLaOperacion arrendamientoDeVivienda = true := by decide

/-- [LIVA 88.Uno] Sobre la operación exenta no se repercute cuota: la factura es la contraprestación. -/
example : cuotaQueSeRepercute arrendamientoDeVivienda = 0 := by decide

/-- [LIVA 92.Dos] Los 50 euros soportados no son deducibles: el uso no origina el derecho. -/
example : porcentajeDeducibleDelUso arrendamientoDeVivienda = 0 := by decide
example : cuotaDeducibleDeLaExenta arrendamientoDeVivienda = 0 := by decide

/-- [LIVA 92.Dos] Aunque se invoque un porcentaje de prorrata del 80 por 100, el uso exclusivo sin
derecho no deduce nada: la prorrata no rescata lo que el art. 94.Uno excluye. -/
example : cuotaDeducibleDeLaExenta arrendamientoDeVivienda 80 = 0 := by decide

/-- [LIVA 21] [LIVA 94.Uno.1.º.c)] El mismo contribuyente, con cuotas soportadas por bienes y servicios
afectos a una exportación: la exención es exterior y sí origina el derecho, de modo que los 50 euros se
deducen íntegros. Es la línea que separa la exención interior del art. 20 de la exterior del art. 21. -/
def cuotaDeducibleDeLaActividadExportadora (cuota : Centimos) (porcentajeDeProrrata : Nat := 0) :
    Centimos :=
  aplicarPorcentaje cuota
    (DeduccionesYProrrata.porcentajePorUso [.exportacionOExentaAsimilada] porcentajeDeProrrata)

example : cuotaDeducibleDeLaActividadExportadora (euros 50) = euros 50 := by decide

/-- [LIVA 94.Uno] Una operación no sujeta por el art. 7 tampoco origina el derecho a deducir. -/
example : cuotaDeducibleDeLaExenta { arrendamientoDeVivienda with uso := .noSujeta } = 0 := by decide

/-- [LIVA 20.Uno.23.º] La misma contraprestación de 1.000 euros rendiría 210 de cuota si estuviera sujeta
y no exenta; exenta, no rinde ninguna y tampoco permite deducir las 59 de cuotas soportadas. -/
example : BaseSujetosYTipos.cuota (euros 1000) .general = euros 210 := by decide
example : cuotaDeducibleDeLaExenta { arrendamientoDeVivienda with cuotaSoportada := euros 59 } = 0 := by
  decide

/-- [LIVA 20.Uno.24] Venta posterior del bien que se usó en las operaciones exentas. -/
def ventaDelBienUsado : ExencionesInteriores.DatosBienUsadoEnOperacionesExentas :=
  { losUtilizoExclusivamenteEnOperacionesExentasQueNoOriginanDerechoALaDeduccion := true }

example : ExencionesInteriores.exentaEntregaDeBienUsadoEnOperacionesExentas ventaDelBienUsado = true := by
  decide

/-! ### Comprobaciones del flujo 4 -/

/-- [LIVA 88.Uno] La operación exenta no repercute cuota sea cual sea su contraprestación. -/
theorem laExentaNoRepercute (o : OperacionExenta) : cuotaQueSeRepercute o = 0 := rfl

/-- [LIVA 92.Dos] Si el uso no origina el derecho, la cuota soportada no se deduce, ni siquiera en parte,
por alto que sea el porcentaje de prorrata que se le pase. -/
theorem laExentaSinDerechoNoDeduce (o : OperacionExenta) (porcentaje : Nat)
    (h : o.uso.originaDerecho = false) : cuotaDeducibleDeLaExenta o porcentaje = 0 := by
  unfold cuotaDeducibleDeLaExenta porcentajeDeducibleDelUso
  have hp : DeduccionesYProrrata.porcentajePorUso [o.uso] porcentaje = 0 := by
    simp [DeduccionesYProrrata.porcentajePorUso, h]
  rw [hp]
  simp [aplicarPorcentaje]

/-- [LIVA 94.Uno.1.º.c)] Si el uso sí origina el derecho, la cuota soportada se deduce íntegra sin pasar
por la prorrata. -/
theorem laExentaConDerechoDeduceIntegro (o : OperacionExenta) (porcentaje : Nat)
    (h : o.uso.originaDerecho = true) : cuotaDeducibleDeLaExenta o porcentaje = o.cuotaSoportada := by
  unfold cuotaDeducibleDeLaExenta porcentajeDeducibleDelUso
  have hp : DeduccionesYProrrata.porcentajePorUso [o.uso] porcentaje = 100 := by
    simp [DeduccionesYProrrata.porcentajePorUso, h]
  rw [hp]
  exact aplicarPorcentajeCien o.cuotaSoportada

/-- [LIVA 104.Dos.2.º] La operación exenta computa en el denominador de la prorrata y no en el numerador:
es exactamente lo que baja el porcentaje de deducción del año. -/
theorem laExentaComputaEnElDenominadorYNoEnElNumerador (o : OperacionExenta)
    (h : o.uso.originaDerecho = false) :
    (comoOperacionDeProrrata o).computa = true ∧
      (comoOperacionDeProrrata o).computaEnElNumerador = false := by
  unfold comoOperacionDeProrrata DeduccionesYProrrata.OperacionDeProrrata.computa
    DeduccionesYProrrata.OperacionDeProrrata.computaEnElNumerador
  rw [h]
  simp

/-- [LIVA 104.Dos] Un año de 8.000 euros con derecho y una operación exenta de 5.000: el 100 por 100 se
convierte en el 62 por 100, porque el denominador crece y el numerador no. -/
def anioConUnaOperacionExenta : List DeduccionesYProrrata.OperacionDeProrrata :=
  [{ importe := euros 8000 }, comoOperacionDeProrrata { arrendamientoDeVivienda with base := euros 5000 }]

example : DeduccionesYProrrata.porcentajeDeLaProrrataGeneral [{ importe := euros 8000 }] = 100 := by
  decide
example : DeduccionesYProrrata.porcentajeDeLaProrrataGeneral anioConUnaOperacionExenta = 62 := by
  decide

/-- [LIVA 20.Uno.24] La exención no se queda en la primera operación: el bien que el sujeto pasivo usó
exclusivamente en operaciones exentas que no originan el derecho se entrega después también exento, y así
la cadena entera queda sin impuesto. -/
theorem laExencionSePropagaALaEntregaPosterior
    (d : ExencionesInteriores.DatosBienUsadoEnOperacionesExentas)
    (h : d.losUtilizoExclusivamenteEnOperacionesExentasQueNoOriginanDerechoALaDeduccion = true)
    (h2 : d.utilizadoPorElTransmitenteEnOperacionesExentasDelArticulo = true)
    (h3 : d.bienDeInversionEntregadoDuranteSuPeriodoDeRegularizacion = false)
    (h4 : d.procedenLasExencionesDeLosNumerosVeinteOVeintidos = false) :
    ExencionesInteriores.exentaEntregaDeBienUsadoEnOperacionesExentas d = true := by
  unfold ExencionesInteriores.exentaEntregaDeBienUsadoEnOperacionesExentas
    ExencionesInteriores.DatosBienUsadoEnOperacionesExentas.seLeAtribuyoElDerechoALaDeduccion
  rw [h2, h3, h4, h]
  simp

/-- [LIVA 20.Uno.24.a)] La propagación cesa si el bien es de inversión y se entrega durante su período de
regularización: entonces la entrega vuelve al régimen ordinario. -/
theorem elBienDeInversionEnRegularizacionVuelveAlRegimenOrdinario
    (d : ExencionesInteriores.DatosBienUsadoEnOperacionesExentas)
    (h : d.bienDeInversionEntregadoDuranteSuPeriodoDeRegularizacion = true) :
    ExencionesInteriores.exentaEntregaDeBienUsadoEnOperacionesExentas d = false := by
  unfold ExencionesInteriores.exentaEntregaDeBienUsadoEnOperacionesExentas
  rw [h]
  simp


/-! ## Integración entre flujos

Lo que ningún módulo por separado puede decir: que la operación del flujo 1 y la del flujo 4 son los dos
términos de la prorrata del flujo 2, que la adquisición del flujo 3 se neutraliza o deja cuota a ingresar
en la liquidación de ese mismo flujo 2, y que el régimen especial de bienes usados y el recargo de
equivalencia se apoyan justamente en que no hubo deducción. -/

/-- [LIVA 104.Dos] La entrega del flujo 1 vista desde la prorrata del flujo 2: computa en el numerador si
está sujeta y no exenta y en el denominador siempre. -/
def operacionDeUnaEntrega (e : EntregaInterior) : DeduccionesYProrrata.OperacionDeProrrata :=
  { conDerecho := estaSujetaYNoExenta e, importe := baseImponible e }

/-- [LIVA 104.Dos] Un año formado por la entrega de maquinaria del flujo 1 —1.050 euros con derecho— y el
arrendamiento exento del flujo 4 —1.000 euros sin derecho—: 52 por 100 de prorrata. -/
def anioDeLosFlujos : List DeduccionesYProrrata.OperacionDeProrrata :=
  [operacionDeUnaEntrega entregaDeMaquinaria, comoOperacionDeProrrata arrendamientoDeVivienda]

example : DeduccionesYProrrata.porcentajeDeLaProrrataGeneral anioDeLosFlujos = 52 := by decide

/-- [LIVA 104.Dos.1.º] La entrega sujeta y no exenta computa en los dos términos de la prorrata: es a la
vez importe del numerador e importe del denominador. -/
theorem laEntregaSujetaComputaEnLosDosTerminos (e : EntregaInterior)
    (h : estaSujetaYNoExenta e = true) :
    (operacionDeUnaEntrega e).computa = true ∧
      (operacionDeUnaEntrega e).computaEnElNumerador = true := by
  simp [operacionDeUnaEntrega, DeduccionesYProrrata.OperacionDeProrrata.computa,
    DeduccionesYProrrata.OperacionDeProrrata.computaEnElNumerador, h]

/-- [LIVA 78.Uno] [LIVA 90.Uno] [LIVA 99.Uno] La cuota que el flujo 1 repercute es la que el flujo 2 toma
como devengada: se calcula sobre el mismo importe que el año computa en la prorrata. -/
theorem laCuotaRepercutidaEsLaDelImporteDelAnio (e : EntregaInterior)
    (h : estaSujetaYNoExenta e = true) :
    cuotaRepercutida e = BaseSujetosYTipos.cuota (operacionDeUnaEntrega e).importe e.tipo := by
  unfold cuotaRepercutida operacionDeUnaEntrega
  rw [h]
  rfl

/-- [LIVA 99.Uno] Ejercicio del flujo 2 con una sola operación del flujo 1 y sin cuotas soportadas. -/
def ejercicioDeUnaEntrega (e : EntregaInterior) : Ejercicio :=
  { operaciones := [operacionDeUnaEntrega e], cuotasDevengadas := cuotaRepercutida e }

/-- [LIVA 99.Uno] Una entrega sujeta de 1.050 euros con 220,50 de cuota y sin cuotas soportadas deja
220,50 euros a ingresar: no hay nada que deducir. -/
example : liquidacion (ejercicioDeUnaEntrega entregaDeMaquinaria) = .aIngresar 22050 := by decide

/-- [LIVA 92.Uno] La misma entrega exenta no deja nada a ingresar, porque tampoco repercutió cuota. -/
example : liquidacion (ejercicioDeUnaEntrega { entregaDeMaquinaria with exentaPorElArt20 := true }) =
  .sinCuota := by decide

/-- [LIVA 92.Uno] [LIVA 95] La cuota que el adquirente deduce por la adquisición intracomunitaria del
flujo 3 nunca supera la que devenga: el porcentaje que el destino permite está acotado por el 100. -/
theorem laCuotaDeducibleDeLaAdquisicionNoSuperaLaDevengada (o : OperacionIntracomunitaria)
    (h : o.porcentajeDeducible ≤ 100) :
    cuotaDeducibleDeLaAdquisicion o ≤ cuotaDevengada o := by
  unfold cuotaDeducibleDeLaAdquisicion
  by_cases hs : seLiquida o
  · rw [ite_eq_left hs]
    unfold DeduccionesYProrrata.cuotaDeducibleTras95y96
    rw [aplicarPorcentajeCien]
    exact aplicarPorcentaje_le_self (cuotaDevengada o) o.porcentajeDeducible h
  · rw [ite_eq_right hs]
    exact Nat.zero_le _

/-- [LIVA 99.Uno] La adquisición intracomunitaria nunca deja saldo a favor: o se neutraliza o deja cuota a
ingresar, porque lo deducible no supera lo devengado. -/
theorem laAdquisicionNoDejaSaldoAFavor (o : OperacionIntracomunitaria)
    (h : o.porcentajeDeducible ≤ 100) : cuotaDiferencial o ≤ 0 := by
  unfold cuotaDiferencial
  exact DeduccionesYProrrata.cuota_diferencial_no_positiva _ _
    (laCuotaDeducibleDeLaAdquisicionNoSuperaLaDevengada o h)

/-- [LIVA 121.Uno] Volumen de operaciones del año de los flujos: las dos operaciones del año, la exenta
incluida, porque el art. 121.Uno computa también las exentas. -/
def volumenDelAnioDeLosFlujos : Centimos :=
  RegimenSimplificadoYAgricultura.volumenDeOperaciones
    [{ importe := baseImponible entregaDeMaquinaria },
     { importe := arrendamientoDeVivienda.base, exenta := true }]

example : volumenDelAnioDeLosFlujos = euros 2050 := by decide

/-- [LIVA 121.Uno] La operación exenta computa en el volumen de operaciones aunque no repercuta cuota
alguna: el art. 121.Uno suma las entregas y prestaciones del año, exentas incluidas. -/
theorem laOperacionExentaComputaEnElVolumen (importe : Centimos) :
    RegimenSimplificadoYAgricultura.volumenDeOperaciones
      [{ importe := importe, exenta := true }] = importe := by
  simp [RegimenSimplificadoYAgricultura.volumenDeOperaciones,
    RegimenSimplificadoYAgricultura.OperacionVolumen.computa]

/-- [LIVA 121.Uno] [LIVA 163 tricies.Tres] Un sujeto cuya actividad entera es exenta no repercute cuota
pero sí computa volumen de operaciones: mientras no supere los 85.000 euros no queda excluido del régimen
de declaración anual. -/
theorem laActividadExentaNoExcluyeDelRegimenAnual (importe : Centimos)
    (h : importe ≤ VentanillaUnicaYFranquicia.umbralVolumenDeOperacionesDelRegimenAnual) :
    VentanillaUnicaYFranquicia.quedaExcluidoPorVolumen
      (RegimenSimplificadoYAgricultura.volumenDeOperaciones
        [{ importe := importe, exenta := true }]) = false := by
  rw [laOperacionExentaComputaEnElVolumen]
  unfold VentanillaUnicaYFranquicia.quedaExcluidoPorVolumen
  rw [decide_eq_false_iff_not]
  exact Nat.not_lt.mpr h

/-- [LIVA 136] [LIVA 137.Uno] Venta de un bien usado cuya adquisición no permitió deducir la cuota: la base
es el margen de beneficio minorado en la cuota que corresponde a ese margen. -/
def baseDeLaVentaDeBienUsado (precioVenta precioCompra : Centimos)
    (tipo : BaseSujetosYTipos.TipoImpositivo) : Centimos :=
  RegimenesEspecialesOtros.baseImponiblePorMargen precioVenta precioCompra tipo.pb

/-- [LIVA 137.Uno] Cuota de la venta del bien usado: el tipo sobre la base por margen. -/
def cuotaDeLaVentaDeBienUsado (precioVenta precioCompra : Centimos)
    (tipo : BaseSujetosYTipos.TipoImpositivo) : Centimos :=
  BaseSujetosYTipos.cuota (baseDeLaVentaDeBienUsado precioVenta precioCompra tipo) tipo

/-- [LIVA 137.Uno] Comprado por 600 y vendido por 1.000: el margen de 400 da una base de 330,57 euros. -/
example : baseDeLaVentaDeBienUsado (euros 1000) (euros 600) .general = 33057 := by decide

/-- [LIVA 137.Uno] Y una cuota de 69,41 euros, que es la que corresponde al margen sin rebasarlo. -/
example : cuotaDeLaVentaDeBienUsado (euros 1000) (euros 600) .general = 6941 := by decide

/-- [LIVA 137.Uno] La cuota de la venta por margen no supera el margen de beneficio: el régimen grava el
margen, no el precio. -/
theorem laCuotaDeLaVentaDeBienUsadoNoSuperaElMargen (precioVenta precioCompra : Centimos)
    (tipo : BaseSujetosYTipos.TipoImpositivo) :
    cuotaDeLaVentaDeBienUsado precioVenta precioCompra tipo ≤
      RegimenesEspecialesOtros.margenDeBeneficio precioVenta precioCompra := by
  unfold cuotaDeLaVentaDeBienUsado BaseSujetosYTipos.cuota
  exact Nat.le_trans
    (aplicarPB_le_self _ _ (elTipoNoSuperaElCienPorCien tipo))
    (RegimenesEspecialesOtros.baseImponiblePorMargen_le_margen precioVenta precioCompra tipo.pb)

/-- [LIVA 123.Uno.B] Cálculo del régimen simplificado con la cuota devengada por la adquisición
intracomunitaria del flujo 3, que la letra B añade al resultado de la letra A. -/
def calculoSimplificadoConAdquisicion (o : OperacionIntracomunitaria) :
    RegimenSimplificadoYAgricultura.CalculoSimplificado :=
  { cuotaDevengadaPorModulos := euros 10000, cuotasDevengadasAnadidas := cuotaDevengada o }

/-- [LIVA 123.Uno.B] Diez mil euros devengados por módulos, con el 1 por 100 de difícil justificación y los
210 de la adquisición intracomunitaria, dan 10.110 euros de cuota derivada. -/
example : (calculoSimplificadoConAdquisicion adquisicionDeMilEuros).cuotaDerivada = 1011000 := by decide

/-- [LIVA 154.Dos] La prorrata del sector diferenciado del comercio minorista es cero: el minorista no
deduce en ese sector, ni siquiera cuando el resto de su actividad tiene prorrata. -/
theorem elSectorDelRecargoNoDeduce (cuota : Centimos) :
    aplicarPorcentaje cuota RecargoEquivalenciaYCaja.prorrataDelSectorDelRecargo = 0 := by
  simp [RecargoEquivalenciaYCaja.prorrataDelSectorDelRecargo, aplicarPorcentaje]

/-- [LIVA 123.Uno.B] La misma cuenta con la adquisición del art. 71.Dos, cuya cuota es de 126 euros: la
cuota derivada sube a 10.026, porque la letra B) suma lo devengado sin descontarlo de nada. -/
example : (calculoSimplificadoConAdquisicion adquisicionDelArt71Dos).cuotaDerivada = 1002600 := by
  decide

end LeyEspanola.IVA.FlujosIVA
