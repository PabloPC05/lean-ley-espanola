import LeyEspanola.IS.Tipos
import LeyEspanola.IS.HechoImponibleYContribuyentes
import LeyEspanola.IS.BaseImponibleYGastos
import LeyEspanola.IS.ValoracionYExencionParticipaciones
import LeyEspanola.IS.ReduccionesYCompensacionBIN
import LeyEspanola.IS.TiposCuotaYDeducciones
import LeyEspanola.IS.RegimenesEspecialesEmpresas
import LeyEspanola.IS.ConsolidacionYReestructuracion
import LeyEspanola.IS.GestionYRetenciones

/-!
# Flujos del Impuesto sobre Sociedades: la liquidación encadenada de extremo a extremo

Este módulo no formaliza preceptos nuevos. Compone, en escenarios completos, las definiciones que cada
módulo del título declara, para comprobar que la conjunción de las estructuras no esconde
contradicciones: que un paso cuyo resultado alimenta al siguiente no se da por cumplido en un módulo y
en el otro no. Cuando un paso no se puede encadenar con la definición del módulo que lo formaliza, se
dice aquí —y no se toca el otro módulo—.

El ciclo que se encadena tiene once pasos, cada uno tomado del módulo que lo formaliza:

1. Hecho imponible y condición de contribuyente ([LIS 4.1], [LIS 7.1]):
   `HechoImponibleYContribuyentes.hayHechoImponible` y `Entidad.esContribuyente`.
2. Resultado contable y ajustes extracontables ([LIS 10.3], [LIS 15]):
   `BaseImponibleYGastos.EstimacionDirecta` y `BaseImponibleYGastos.importeDeducible` del gasto de la
   letra que corresponda.
3. Exención sobre dividendos y rentas de la transmisión de valores ([LIS 21.1], [LIS 21.9], [LIS 21.10]
   y [LIS 21.11]): `estaExentoElDividendo`, `seAplicaLaExencionDelArticulo21` e
   `importeExentoDelDividendo`.
4. Reserva de capitalización ([LIS 25.1]): `PeriodoDeReservaDeCapitalizacion.reduccion`, con el tope del
   20 por ciento —o del 25 por ciento— de la base imponible positiva previa.
5. Compensación de bases imponibles negativas ([LIS 26.1] y [LIS DA15]):
   `PeriodoDeCompensacion.compensacion`, con el límite del 70, 50 o 25 por ciento de la base previa a
   la reserva y a la compensación.
6. Tipo de gravamen ([LIS 29.1]): `tipoDeGravamen`, que da el 25 por ciento general, el 23 por ciento de
   la entidad de reducida dimensión de un período iniciado en 2026, el 15 por ciento de la entidad de
   nueva creación o la escala de la microempresa.
7. Cuota íntegra ([LIS 30.1]): `CuotaIntegra.cuotaIntegra`, con la base ajustada por el art. 105.
8. Tributación mínima ([LIS 30bis.1]): `TributacionMinima.cuotaLiquidaMinima`, el 15 por ciento general
   —10 por ciento en la entidad de nueva creación, 18 en la del art. 29.6, escala de quince
   veinticincoavos en la microempresa, 60 por ciento de la cuota de la Ley 20/1990 en la cooperativa— y
   la sujeción del art. 30bis.1.
9. Deducciones y cuota líquida ([LIS 30.2] y [LIS 30bis.2]): `LiquidacionDelApartado2`, con el orden de
   bonificaciones, deducción del art. 38 bis, doble imposición y restantes deducciones.
10. Pagos fraccionados ([LIS 40] y [LIS DA14]): `PagoFraccionado`, con la modalidad del art. 40.2 o del
    art. 40.3 y el mínimo de la DA 14.ª, encadenados uno tras otro porque cada uno se minora en los
    anteriores.
11. Retenciones y cuota diferencial ([LIS 41] y [LIS 128.6]): `retencionPracticada`, `PagosACuenta` y
    `cuotaDiferencial`, con el plazo de declaración de [LIS 124.1] y las obligaciones formales de
    [LIS 128.2] como último control.

Se formalizan cinco escenarios completos —gran empresa al 25 por ciento, entidad de reducida dimensión
al 23 por ciento en 2026, entidad de nueva creación al 15 por ciento, microempresa con la escala del
art. 29.1 y devolución de oficio— y cinco variantes con un solo fallo, cada una de las cuales corta el
flujo en un paso distinto: el plazo de declaración del art. 124.1, la condición de contribuyente del
art. 7.1, la coherencia de la entidad de reducida dimensión del art. 101, la regularización de la
reserva del art. 25.4 y las obligaciones formales del retenedor del art. 128.2.

Se declaran además dos escenarios derivados que hacen visible un desajuste: la gran empresa con un ajuste
del art. 105 y la entidad de reducida dimensión con 60.000 euros de deducciones, que es la que el mínimo
del art. 30bis.1 elevaría sin que esté sujeta.

Los escenarios se declaran como `def` para que la variante se obtenga con `{ … with … }` de un solo
campo, y todas las comprobaciones se hacen con el kernel: `lake env lean LeyEspanola/IS/FlujosIS.lean`.

## Desajustes del modelo y lagunas encontrados

Desajuste del modelo: `LiquidacionDelApartado2.cuotaLiquida` aplica la cuota líquida mínima del
art. 30bis.2 sin mirar si el contribuyente está sujeto a ella, mientras
`cuotaLiquidaConMinimoDelApartado1`, del mismo artículo, sí lo mira con
`TributacionMinima.sujetoALaCuotaLiquidaMinima`. Las dos vías del art. 30bis dan resultados distintos
para la misma entidad no sujeta. Este módulo pone el mínimo a cero cuando no hay sujeción
(`EscenarioIS.cuotaLiquidaMinimaDelPeriodo`); la comprobación debería vivir en el módulo del artículo.
Caso: una entidad de reducida dimensión con 2 millones de euros de cifra de negocios, 290.000 de base
imponible y 60.000 de deducciones: no está sujeta al mínimo del art. 30bis.1, pero
`LiquidacionDelApartado2.cuotaLiquida` la eleva de 6.700 a los 40.600 euros del mínimo que le
correspondería; solo la puesta a cero del flujo la deja en 6.700.
Fuente: texto de los arts. 30bis.1, párrafo 1.º, y 30bis.2 LIS (BOE-A-2014-12328): «las entidades que
tributen en el régimen de consolidación fiscal ... así como las entidades ... cuyo importe neto de la
cifra de negocios sea al menos de 20 millones de euros ... deberán ... no podrán ... una cuota líquida
inferior al resultado de aplicar a la base imponible el 15 por ciento».

Desajuste del modelo: `CuotaIntegra` tiene el campo `ajustesDelArt105` y `TributacionMinima` no, aunque
el art. 30bis.1 calcula el mínimo sobre «la base imponible», que es la misma que la del art. 30.1. Quien
alimente las dos estructuras con «la base imponible» obtiene dos bases distintas en cuanto haya
cantidades del art. 105. El flujo pasa a la tributación mínima la base ya ajustada
(`CuotaIntegra.baseConAjustes`); el campo debería existir también en `TributacionMinima`.
Caso: base imponible de 100.000 euros y ajuste negativo del art. 105 de 20.000: la cuota íntegra se
calcula sobre 80.000 (25 por ciento = 20.000 euros) y el mínimo sobre 100.000 (15 por ciento = 15.000) si
cada estructura recibe el dato por separado, en vez de sobre 80.000 (12.000).
Fuente: texto de los arts. 30.1 y 30bis.1 LIS.

Desajuste del modelo: `Contribuyente.baseImponibleDelPeriodoEsPositiva` es un dato del escenario y no se
comprueba contra base imponible alguna, aunque el tipo del 15 por ciento del art. 29.1, párrafo 5.º, se
condiciona a que la base imponible sea positiva y a que sea el primero o el segundo período en que lo
sea. Un escenario puede declarar la base negativa y tributar al 25 por ciento teniéndola positiva. El
flujo recalcula el campo con `decide (0 < base imponible)`.
Caso: entidad de nueva creación con 100.000 euros de base imponible positiva, 30 millones de cifra de
negocios y el campo en `false`: deja de ser `esDeNuevaCreacionAlQuince`, tributa al 25 por ciento general y
la cuota íntegra son 25.000 euros en vez de los 15.000 del 15 por ciento.
Fuente: texto del art. 29.1, párrafos 5.º y 6.º, LIS: «... en el primer período impositivo en que la
base imponible resulte positiva y en el siguiente ...».

Desajuste del modelo: `PeriodoDeCompensacion.baseImponiblePositivaPrevia` sirve a la vez de base
disponible para compensar y de base del límite del 70, 50 o 25 por ciento, y las dos no son la misma
magnitud: el art. 26.1 computa el límite sobre la base previa a la reserva de capitalización *y* a la
compensación, mientras la base sobre la que se compensa es la que queda después de la reserva del
art. 25. El flujo pasa la base previa —la del precepto— y acota el resultado a la base que queda tras la
reserva con `minCentimos`; la estructura del art. 26 debería separar los dos campos.
Caso: base de 92.500 euros, reserva de capitalización de 4.000 y 200.000 de bases negativas pendientes
con 30 millones de cifra de negocios (límite del 50 por ciento): el límite son 46.250 euros sobre la base
previa y la base disponible 88.500, de modo que se compensan 46.250; pasando a la estructura la base ya
reducida el límite bajaría a 44.250 y se compensarían 2.000 euros menos.
Fuente: texto del art. 26.1, párrafo 1.º, LIS: «... con el límite del 70 por ciento de la base imponible
previa a la aplicación de la reserva de capitalización establecida en el artículo 25 de esta Ley y a su
compensación».

Desajuste del modelo: `ValoracionYExencionParticipaciones.estaExentoElDividendo` comprueba los
requisitos del art. 21.1 pero no consulta las causas de no aplicación del art. 21.9, que el mismo módulo
declara aparte en `seAplicaLaExencionDelArticulo21`. Las rentas que el art. 21.9.a) deja fuera de la
exención salen exentas por la primera definición. El flujo exige las dos.
Caso: un dividendo del fondo de regulación del mercado hipotecario con el 5 por ciento de participación y
doce meses de posesión: `estaExentoElDividendo` es verdadero y
`seAplicaLaExencionDelArticulo21 (.rentasDelFondoDeRegulacionDelMercadoHipotecario)` es falso.
Fuente: texto de los arts. 21.1 y 21.9.a) LIS.

Fricción: hay dos definiciones de «entidad de reducida dimensión» para el mismo concepto.
`TiposCuotaYDeducciones.Contribuyente.esDeReducidaDimension` mira la cifra de negocios del período
inmediato anterior con el umbral de 10 millones y la continuidad del art. 101.4 como dato;
`RegimenesEspecialesEmpresas.SituacionDeLaEntidad.esEntidadDeReducidaDimension` mira la cifra de
negocios computable de los arts. 101.1 y 101.3 —la del conjunto del grupo, elevada al año— y la prórroga
del art. 101.4. El tipo del art. 29.1, párrafo 4.º, y los incentivos del capítulo XI son el mismo
concepto y dos fórmulas distintas; el flujo las ata con
`EscenarioIS.laEntidadEsDeReducidaDimensionEnLosDosSentidos`.
Caso: una entidad con 2 millones de euros de cifra de negocios propia que forma parte de un grupo del
art. 42 del Código de Comercio con 15 millones de euros de conjunto: con `SituacionDeLaEntidad` no es de
reducida dimensión —la cifra computable son 15 millones— y con `Contribuyente`, dejando a `false` el dato
de continuidad, sí lo es, de modo que tributa al 23 por ciento y las dos definiciones se contradicen.
Fuente: texto de los arts. 29.1, párrafo 4.º, 29.1, párrafo 1.º, y 101.1 a 101.4 LIS.

Laguna: el art. 40.3 manda aplicar «el tipo de gravamen» —en singular— a la base del período, pero el
art. 29.1 da a la microempresa una escala de dos tramos y no dice cuál de los dos se aplica al pago
fraccionado. `PagoFraccionado.tipoDeGravamen` es un solo `PuntosBasicos`, de modo que la estructura no
puede representar la escala. El flujo pasa el tipo máximo (`TipoAplicable.tipoMaximo`), que sobrestima
el pago fraccionado de una microempresa cuya base del período no alcanza los 50.000 euros.
Caso: microempresa con 40.000 euros de base del período de los tres primeros meses: con el tipo máximo
del 20 por ciento, cinco séptimos redondeados dan el 14 por ciento y el pago fraccionado son 5.600 euros;
por el primer tramo del 17 por ciento —1.214 puntos básicos redondeados a 1.200— serían 4.800.
Fuente: texto de los arts. 29.1.a) y 40.3, párrafo 9.º, LIS: «el porcentaje que resulte de multiplicar
por cinco séptimos el tipo de gravamen redondeado por defecto».

Laguna: `ConsolidacionYReestructuracion.cuotaIntegraDelGrupo` aplica el tipo a la base con signo
(`aplicarPuntosBasicosSaldo`), mientras el art. 30.1 del contribuyente individual toma la parte positiva
de la base (`partePositiva`) y no admite cuota negativa. Una misma base imponible negativa da cuota
negativa en el grupo y cero en el contribuyente individual, y el texto no dice qué hacer con la cuota
negativa de un grupo.
Caso: base imponible de −1.000 euros y tipo del 25 por ciento: `cuotaIntegraDelGrupo` devuelve
−250 euros y `CuotaIntegra.cuotaIntegra` devuelve 0.
Fuente: texto de los arts. 30.1 y 70 LIS.

Simplificación: el período impositivo dura 365 días, coincide con el año natural y se cierra el 31 de
diciembre de 2026, para todos los escenarios; los prorrateos por duración inferior al año de los arts.
26.2, 29.1, párrafo 3.º, y 101.2 no se ejercitan.
Caso: todos los escenarios declaran `diasDelPeriodo := 365` y `finDelPeriodoImpositivo := ⟨2026, 12, 31⟩`,
de modo que el plazo de declaración del art. 124.1 va del 1 al 25 de julio de 2027.
Fuente: texto de los arts. 26.2, 27.1 y 124.1 LIS.

Interpretación: el ajuste por la renta exenta del art. 21 se lleva al resultado contable por el importe
exento que resulta del art. 21.10 —el 95 por ciento—, y no por el importe íntegro percibido, porque el
precepto reduce «el importe exento» y el 5 por ciento restante queda gravado.
Caso: un dividendo de 10.000 euros con el 5 por ciento de participación y doce meses de posesión genera
un ajuste negativo de 9.500 euros y 500 euros que se integran en la base imponible.
Fuente: texto del art. 21.10 LIS: «... en concepto de gastos de gestión referidos a dichas
participaciones».
-/

namespace LeyEspanola.IS.FlujosIS

open LeyEspanola
open LeyEspanola.IS

/-! ## Los ajustes al resultado contable ([LIS 10.3], [LIS 15] y [LIS 21]) -/

/-- [LIS 10.3] Ajustes extracontables del período: el gasto de la letra del art. 15 que corresponda y la
renta exenta del art. 21. Los dos ajustes se obtienen de las definiciones de sus módulos y se llevan a
`EstimacionDirecta.correcciones` con su signo. -/
structure Ajustes where
  /-- [LIS 10.3] Resultado contable determinado con arreglo al Código de Comercio y demás normas. -/
  resultadoContable : Saldo := 0
  /-- [LIS 15] El gasto contabilizado cuya deducibilidad limita la letra que se aplique. -/
  gasto : BaseImponibleYGastos.Gasto := { letra := .j, importe := 0 }
  /-- [LIS 15.e)] Importe neto de la cifra de negocios del período, que limita las atenciones a
  clientes o proveedores al 1 por ciento. -/
  cifraDeNegocios : Centimos := 0
  /-- [LIS 21.1] Datos del dividendo o de la participación en beneficios percibidos. -/
  dividendo : ValoracionYExencionParticipaciones.DatosDelDividendo := {}
  /-- [LIS 21.1] Importe íntegro de la renta percibida que el art. 21 declara exenta. -/
  rentaPercibida : Centimos := 0
  /-- [LIS 21.11] Datos de la excepción a la reducción del 5 por ciento por gastos de gestión. -/
  excepcionDelApartado11 : ValoracionYExencionParticipaciones.DatosDeLaExcepcionDelApartado11 := {}
  /-- [LIS 21.9] Causas de no aplicación de la exención. -/
  apartado9 : ValoracionYExencionParticipaciones.DatosDelApartado9 := {}
  deriving Repr, DecidableEq

namespace Ajustes

/-- [LIS 15] Ajuste positivo por el gasto: lo contabilizado que la letra del artículo no admite como
deducible, que es la diferencia entre el importe del gasto y su importe fiscalmente deducible. -/
def gastoNoDeducible (a : Ajustes) : Saldo :=
  (a.gasto.importe : Int) - (BaseImponibleYGastos.importeDeducible a.gasto a.cifraDeNegocios : Int)

/-- [LIS 21.1 y 21.9] ¿Queda exenta la renta percibida? Han de cumplirse los requisitos del apartado 1
—los que comprueba `estaExentoElDividendo`— y no concurrir ninguna de las causas de no aplicación del
apartado 9, que el módulo declara por separado en `seAplicaLaExencionDelArticulo21`. -/
def laRentaEstaExenta (a : Ajustes) : Bool :=
  ValoracionYExencionParticipaciones.estaExentoElDividendo a.dividendo &&
    ValoracionYExencionParticipaciones.seAplicaLaExencionDelArticulo21 a.apartado9

/-- [LIS 21.10 y 21.11] Importe exento de la renta percibida: el íntegro reducido en el 5 por ciento en
concepto de gastos de gestión o, cuando concurren las circunstancias del apartado 11, sin reducción. -/
def importeExento (a : Ajustes) : Centimos :=
  if a.laRentaEstaExenta then
    ValoracionYExencionParticipaciones.importeExentoDelDividendo a.rentaPercibida
      a.excepcionDelApartado11
  else 0

/-- [LIS 21] Ajuste negativo por la renta exenta: la parte del importe percibido que queda fuera de la
base imponible. -/
def ajustePorLaExencion (a : Ajustes) : Saldo := -((a.importeExento : Int))

/-- [LIS 10.3] La estimación directa del período: el resultado contable con los dos ajustes, sin
compensación de bases negativas, que el flujo aplica después con el límite del art. 26. -/
def estimacionDirecta (a : Ajustes) : BaseImponibleYGastos.EstimacionDirecta :=
  { resultadoContable := a.resultadoContable
    correcciones := [a.gastoNoDeducible, a.ajustePorLaExencion]
    compensacionDeBasesNegativas := 0 }

/-- [LIS 10.3] Renta del período antes de la reserva de capitalización y de la compensación: el resultado
contable corregido, tomado en su parte positiva, porque la base imponible del art. 30.1 no es negativa. -/
def rentaDelPeriodo (a : Ajustes) : Centimos :=
  partePositiva a.estimacionDirecta.baseAntesDeCompensar

example :
    (Ajustes.importeExento
        { dividendo := { participacion := 500,
                         mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12 }
          rentaPercibida := euros 10000 }) = euros 9500 := by decide

example :
    (Ajustes.importeExento
        { dividendo := { participacion := 500,
                         mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12 }
          rentaPercibida := euros 10000
          apartado9 := { clase := .rentasDelFondoDeRegulacionDelMercadoHipotecario } }) = 0 := by decide

example :
    Ajustes.gastoNoDeducible { gasto := { letra := .c, importe := euros 20000 } } = saldoEuros 20000 := by
  decide

example :
    Ajustes.gastoNoDeducible { gasto := { letra := .j, importe := euros 20000 } } = 0 := by decide

/-- [LIS 21.9] Las rentas que el apartado 9 excluye no están exentas aunque cumplan todos los requisitos
del apartado 1: `estaExentoElDividendo` por sí solo las daría por exentas. -/
theorem elApartado9CierraLaExencionDelApartado1 :
    ValoracionYExencionParticipaciones.estaExentoElDividendo
        { participacion := 500, mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12 } = true ∧
      ¬ Ajustes.laRentaEstaExenta
        { dividendo := { participacion := 500,
                         mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12 }
          apartado9 := { clase := .rentasDelFondoDeRegulacionDelMercadoHipotecario } } = true := by
  decide

/-- [LIS 21.10] El ajuste negativo deja fuera de la base el importe exento, pero no el 5 por ciento que el
precepto descuenta en concepto de gastos de gestión: ese 5 por ciento se integra en la base. -/
theorem elCincoPorCientoDeGastosDeGestionQuedaEnLaBase (renta : Centimos) :
    renta - ValoracionYExencionParticipaciones.importeExentoConGastosDeGestion renta =
      aplicarPuntosBasicos renta ValoracionYExencionParticipaciones.porcentajeDeGastosDeGestion := by
  unfold ValoracionYExencionParticipaciones.importeExentoConGastosDeGestion
  exact Nat.sub_sub_self (aplicarPuntosBasicos_le_importe renta _ (by decide))

/-- [LIS 10.3] Sin gasto de una letra del art. 15 y sin renta exenta, la renta del período es el
resultado contable. -/
example : Ajustes.rentaDelPeriodo { resultadoContable := saldoEuros 50000 } = euros 50000 := by decide

/-- [LIS 10.3] Un resultado contable negativo deja la renta del período en cero: la base imponible del
art. 30.1 no es negativa. -/
example : Ajustes.rentaDelPeriodo { resultadoContable := -saldoEuros 50000 } = 0 := by decide

end Ajustes

/-! ## El escenario de la liquidación -/

/-- Escenario completo de una liquidación: el contribuyente y la renta, los ajustes, la reserva, la
compensación, el tipo, las deducciones, los pagos fraccionados y los dos datos del cierre. Los datos de
los pasos que el flujo calcula —la base imponible de cada paso, la cuota íntegra y la cuota líquida
mínima— no están aquí: los produce el flujo con las definiciones de los módulos. -/
structure EscenarioIS where
  /-- [LIS 7.1] La entidad y su condición de contribuyente. -/
  entidad : HechoImponibleYContribuyentes.Entidad := {}
  /-- [LIS 4.1] La renta obtenida en el período. -/
  renta : HechoImponibleYContribuyentes.RentaObtenida := {}
  /-- [LIS 10.3, 15 y 21] El resultado contable y los ajustes. -/
  ajustes : Ajustes := {}
  /-- [LIS 25.1] Datos de la reserva de capitalización, sin la base imponible, que la fija el flujo. -/
  reserva : ReduccionesYCompensacionBIN.PeriodoDeReservaDeCapitalizacion := {}
  /-- [LIS 25.4] Reducción por reserva de capitalización que el contribuyente se aplicó en la
  autoliquidación y que el art. 25.4 manda regularizar si resultan incumplidos los requisitos. -/
  reduccionDeLaReservaPracticada : Centimos := 0
  /-- [LIS 26] Datos de la compensación de bases negativas, sin la base imponible. -/
  compensacion : ReduccionesYCompensacionBIN.PeriodoDeCompensacion := {}
  /-- [LIS 29.1] Datos del contribuyente que determinan el tipo, sin el signo de la base. -/
  datosDelContribuyente : TiposCuotaYDeducciones.Contribuyente := {}
  /-- [LIS 101] Situación de la entidad a efectos del capítulo XI, para contrastar la definición de
  entidad de reducida dimensión. -/
  situacion : RegimenesEspecialesEmpresas.SituacionDeLaEntidad := {}
  /-- [LIS 30.1] Cantidades derivadas del art. 105 que minoran o incrementan la base. -/
  ajustesDelArt105 : Saldo := 0
  /-- [LIS 30bis.1, párrafo 6.º] Parte de la base de las operaciones de la Zona Especial Canaria. -/
  baseImponibleDeLaZonaEspecialCanaria : Centimos := 0
  /-- [LIS 30bis.1, párrafo 1.º] Reserva por Inversiones del art. 27 de la Ley 19/1994. -/
  reservaPorInversiones : Centimos := 0
  /-- [LIS 30bis.1, párrafo 5.º] Cuota íntegra de la Ley 20/1990, en las cooperativas. -/
  cuotaIntegraDeLaLey201990 : Centimos := 0
  /-- [LIS 30bis.2.a)] Bonificaciones, incluidas las de la Ley 19/1994. -/
  bonificaciones : Centimos := 0
  /-- [LIS 30bis.2.a)] Deducción del art. 38 bis. -/
  deduccionDelArt38bis : Centimos := 0
  /-- [LIS 30bis.2.a)] Deducciones por doble imposición de los arts. 31 y 32, 100 y DT 23.ª. -/
  deduccionesPorDobleImposicion : Centimos := 0
  /-- [LIS 30bis.2.b)] Restantes deducciones que resulten procedentes. -/
  restantesDeducciones : Centimos := 0
  /-- [LIS 30bis.2, párrafo final] Deducciones de la Ley 20/1991 y de la Ley 19/1994. -/
  deduccionesCanarias : Centimos := 0
  /-- [LIS 40] Modalidad del pago fraccionado. -/
  modalidadDelPagoFraccionado : TiposCuotaYDeducciones.ModalidadDelPagoFraccionado :=
    .cuotaIntegraDelUltimoPeriodo
  /-- [LIS 40.2] Cuota íntegra del último período impositivo. -/
  cuotaIntegraDelUltimoPeriodo : Centimos := 0
  /-- [LIS 40.2] Deducciones y bonificaciones del último período impositivo. -/
  deduccionesYBonificacionesDelUltimoPeriodo : Centimos := 0
  /-- [LIS 40.2] Retenciones e ingresos a cuenta del último período impositivo. -/
  retencionesEIngresosACuentaDelUltimoPeriodo : Centimos := 0
  /-- [LIS 40.3] Bonificaciones del capítulo III aplicables al pago fraccionado. -/
  bonificacionesDelCapituloIII : Centimos := 0
  /-- [LIS 40.3] Otras bonificaciones aplicables al pago fraccionado. -/
  otrasBonificaciones : Centimos := 0
  /-- [LIS 40.3] Retenciones e ingresos a cuenta del período del pago fraccionado. -/
  retencionesEIngresosACuentaDelPeriodo : Centimos := 0
  /-- [LIS DA14.1.a)] Resultado positivo de la cuenta de pérdidas y ganancias del período. -/
  resultadoPositivoDeLaCuentaDePerdidasYGanancias : Centimos := 0
  /-- [LIS 40.3] Bases imponibles de los períodos de los tres pagos fraccionados: los 3, los 9 y los 11
  primeros meses. -/
  basesDeLosPagosFraccionados : List Centimos := [0, 0, 0]
  /-- [LIS 128.6] Clase de renta sobre la que se practica la retención a cuenta. -/
  claseDeRentaConRetencion : GestionYRetenciones.ClaseDeRentaConRetencion := .general
  /-- [LIS 128.1] Base sobre la que se practica la retención, determinada reglamentariamente. -/
  baseDeRetencion : Centimos := 0
  /-- [LIS 41.b)] Ingresos a cuenta soportados. -/
  ingresosACuenta : Centimos := 0
  /-- [LIS 128.2 y 128.3] Obligaciones formales del sujeto obligado a retener. -/
  retenedor : GestionYRetenciones.ObligacionesFormalesDelRetenedor :=
    GestionYRetenciones.retenedorQueCumpleTodo
  /-- [LIS 124.1] Fecha de conclusión del período impositivo. -/
  finDelPeriodoImpositivo : Fecha := ⟨2026, 12, 31⟩
  /-- [LIS 124.1] Fecha de presentación de la declaración. -/
  fechaDePresentacion : Fecha := ⟨2027, 7, 20⟩
  deriving Repr

namespace EscenarioIS

/-! ### Paso 2 a 5: de la renta del período a la base imponible -/

/-- [LIS 10.3] Renta del período: el resultado contable corregido por los ajustes del art. 15 y del
art. 21. Es la base de los dos pasos siguientes. -/
def rentaDelPeriodo (e : EscenarioIS) : Centimos := e.ajustes.rentaDelPeriodo

/-- [LIS 25.1] La reserva de capitalización del período, alimentada con la base imponible positiva previa
que el propio flujo calcula. -/
def periodoDeReserva (e : EscenarioIS) :
    ReduccionesYCompensacionBIN.PeriodoDeReservaDeCapitalizacion :=
  { e.reserva with baseImponiblePositivaPrevia := e.rentaDelPeriodo }

/-- [LIS 25.1] Reducción por reserva de capitalización: el porcentaje del tramo de plantilla sobre el
incremento de fondos propios, acotado por el tope del 20 o del 25 por ciento de la base previa. -/
def reservaDeCapitalizacion (e : EscenarioIS) : Centimos := e.periodoDeReserva.reduccion {}

/-- [LIS 25.1] Base que queda tras la reserva de capitalización: la reducción del art. 25 minora la base
antes de que se compense nada. -/
def baseTrasLaReserva (e : EscenarioIS) : Centimos :=
  restarTruncado e.rentaDelPeriodo e.reservaDeCapitalizacion

/-- [LIS 26.1 y LIS DA15] La compensación del período, alimentada con la base previa a la reserva y a la
compensación, que es la que el precepto toma para el límite del 70, 50 o 25 por ciento. -/
def periodoDeCompensacion (e : EscenarioIS) : ReduccionesYCompensacionBIN.PeriodoDeCompensacion :=
  { e.compensacion with baseImponiblePositivaPrevia := e.rentaDelPeriodo }

/-- [LIS 26.1 a 26.4] Bases imponibles negativas compensables según el art. 26, con el límite porcentual,
el millón de euros garantizado y las circunstancias del apartado 4. -/
def basesNegativasCompensables (e : EscenarioIS) : Centimos := e.periodoDeCompensacion.compensacion

/-- [LIS 26.1] Compensación efectivamente aplicada: la del art. 26, sin exceder la base que queda tras la
reserva, porque el art. 26 compensa rentas positivas y no puede dejar la base en negativo. -/
def compensacionAplicada (e : EscenarioIS) : Centimos :=
  minCentimos e.basesNegativasCompensables e.baseTrasLaReserva

/-- [LIS 10.1, 25.1 y 26.1] Base imponible del período: la renta corregida, minorada en la reserva de
capitalización y en las bases imponibles negativas compensadas. -/
def baseImponible (e : EscenarioIS) : Centimos := e.baseTrasLaReserva - e.compensacionAplicada

example :
    (Ajustes.rentaDelPeriodo
        { resultadoContable := saldoEuros 1000000
          gasto := { letra := .c, importe := euros 20000 }
          dividendo := { participacion := 500,
                         mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12 }
          rentaPercibida := euros 100000 }) = euros 925000 := by decide

/-! ### Paso 6 y 7: el tipo de gravamen y la cuota íntegra -/

/-- [LIS 29.1, párrafos 5.º a 7.º] El contribuyente con el dato de la base imponible positiva recalculado
a partir de la base que el flujo obtiene: el tipo del 15 por ciento de la entidad de nueva creación no se
puede dar por bueno con un campo que nadie contrasta. -/
def contribuyente (e : EscenarioIS) : TiposCuotaYDeducciones.Contribuyente :=
  { e.datosDelContribuyente with
    baseImponibleDelPeriodoEsPositiva := decide (0 < e.baseImponible) }

/-- [LIS 29.1] Tipo de gravamen que corresponde: el 15 por ciento de la entidad de nueva creación, la
escala de la microempresa, el tipo de la entidad de reducida dimensión del año de inicio o el 25 por
ciento general. -/
def tipoAplicable (e : EscenarioIS) : TiposCuotaYDeducciones.TipoAplicable :=
  TiposCuotaYDeducciones.tipoDeGravamen {} e.contribuyente

/-- [LIS 29.1] Tipo de gravamen en puntos básicos: el máximo del aplicable, que en la escala es el del
último tramo. Es el dato que el art. 40.3 necesita para el pago fraccionado. -/
def tipoEnPuntosBasicos (e : EscenarioIS) : PuntosBasicos := e.tipoAplicable.tipoMaximo

/-- [LIS 30.1] Cuota íntegra del período: la base imponible con los ajustes del art. 105, el tipo que
corresponde y la duración del período. -/
def cuotaIntegraConAjustes (e : EscenarioIS) : TiposCuotaYDeducciones.CuotaIntegra :=
  { baseImponible := e.baseImponible
    ajustesDelArt105 := e.ajustesDelArt105
    tipo := e.tipoAplicable
    diasDelPeriodo := e.datosDelContribuyente.diasDelPeriodo }

/-- [LIS 30.1] Cuota íntegra: el tipo de gravamen aplicado a la base imponible. -/
def cuotaIntegra (e : EscenarioIS) : Centimos := e.cuotaIntegraConAjustes.cuotaIntegra

/-! ### Paso 8 y 9: la tributación mínima, las deducciones y la cuota líquida -/

/-- [LIS 30bis.1] Datos de la tributación mínima, con la base imponible ya ajustada por el art. 105, que
es la que el precepto toma: la estructura del mínimo no tiene campo propio para esos ajustes. -/
def tributacionMinima (e : EscenarioIS) : TiposCuotaYDeducciones.TributacionMinima :=
  { baseImponible := e.cuotaIntegraConAjustes.baseConAjustes
    baseImponibleDeLaZonaEspecialCanaria := e.baseImponibleDeLaZonaEspecialCanaria
    reservaPorInversiones := e.reservaPorInversiones
    cuotaIntegraDeLaLey201990 := e.cuotaIntegraDeLaLey201990
    contribuyente := e.contribuyente }

/-- [LIS 30bis.1] Cuota líquida mínima que entra en el orden del apartado 2: cero si el contribuyente no
está sujeto a la tributación mínima, porque el art. 30bis.2 solo ordena la aplicación de las deducciones
«en la cuota líquida mínima», que presupone la sujeción del apartado 1. -/
def cuotaLiquidaMinimaDelPeriodo (e : EscenarioIS) : Centimos :=
  if e.tributacionMinima.sujetoALaCuotaLiquidaMinima then e.tributacionMinima.cuotaLiquidaMinima
  else 0

/-- [LIS 30.2 y 30bis.2] La liquidación con el orden del apartado 2 del art. 30bis: bonificaciones,
deducción del art. 38 bis, deducciones por doble imposición y restantes deducciones, sin bajar de la
cuota líquida mínima. -/
def liquidacionDelApartado2 (e : EscenarioIS) : TiposCuotaYDeducciones.LiquidacionDelApartado2 :=
  { cuotaIntegra := e.cuotaIntegra
    bonificaciones := e.bonificaciones
    deduccionDelArt38bis := e.deduccionDelArt38bis
    deduccionesPorDobleImposicion := e.deduccionesPorDobleImposicion
    restantesDeducciones := e.restantesDeducciones
    deduccionesCanarias := e.deduccionesCanarias
    cuotaLiquidaMinima := e.cuotaLiquidaMinimaDelPeriodo }

/-- [LIS 30bis.2] Cuota líquida del período: la que resulta del orden del apartado 2, con las
deducciones canarias del párrafo final, que se aplican con sus propios límites. -/
def cuotaLiquida (e : EscenarioIS) : Centimos :=
  e.liquidacionDelApartado2.cuotaLiquidaConDeduccionesCanarias

/-! ### Paso 10: los pagos fraccionados -/

/-- [LIS 40] Un pago fraccionado del período, con el tipo y la modalidad que fija el flujo y la base del
período y los pagos anteriores que recibe. -/
def pagoFraccionado (e : EscenarioIS) (baseDelPeriodo pagosAnteriores : Centimos) :
    TiposCuotaYDeducciones.PagoFraccionado :=
  { modalidad := e.modalidadDelPagoFraccionado
    cuotaIntegraDelUltimoPeriodo := e.cuotaIntegraDelUltimoPeriodo
    deduccionesYBonificacionesDelUltimoPeriodo := e.deduccionesYBonificacionesDelUltimoPeriodo
    retencionesEIngresosACuentaDelUltimoPeriodo := e.retencionesEIngresosACuentaDelUltimoPeriodo
    baseImponibleDelPeriodo := baseDelPeriodo
    tipoDeGravamen := e.tipoEnPuntosBasicos
    bonificacionesDelCapituloIII := e.bonificacionesDelCapituloIII
    otrasBonificaciones := e.otrasBonificaciones
    retencionesEIngresosACuentaDelPeriodo := e.retencionesEIngresosACuentaDelPeriodo
    pagosFraccionadosAnteriores := pagosAnteriores
    incnDeLosDoceMesesAnteriores := e.datosDelContribuyente.incnDeLosDoceMesesAnteriores
    resultadoPositivoDeLaCuentaDePerdidasYGanancias :=
      e.resultadoPositivoDeLaCuentaDePerdidasYGanancias
    esEntidadDelApartado6DelArt29 :=
      e.datosDelContribuyente.clase.esDelPrimerParrafoDelApartadoSeis
    clase := e.datosDelContribuyente.clase }

/-- [LIS 40.1] Importe de un pago fraccionado con el mínimo de la DA 14.ª, cuando la modalidad del
apartado 3 y la cifra de negocios lo hacen exigible. -/
def importeDeUnPago (p : TiposCuotaYDeducciones.PagoFraccionado) : Centimos :=
  TiposCuotaYDeducciones.PagoFraccionado.importeDelPagoFraccionadoConMinimo {} p

/-- [LIS 40.1] Los tres pagos fraccionados del período impositivo —abril, octubre y diciembre—, cada uno
minorado en los ya efectuados: es el encadenamiento del art. 40.3, párrafo 9.º, dentro del mismo período.
-/
def pagosFraccionados (e : EscenarioIS) : List TiposCuotaYDeducciones.PagoFraccionado :=
  let paso := fun (hechos : List TiposCuotaYDeducciones.PagoFraccionado) (base : Centimos) =>
    hechos ++
      [e.pagoFraccionado base
        (sumaCentimos (hechos.map (fun p => EscenarioIS.importeDeUnPago p)))]
  e.basesDeLosPagosFraccionados.foldl paso []

/-- [LIS 40 y LIS DA14] Total de los pagos fraccionados del período. -/
def totalDeLosPagosFraccionados (e : EscenarioIS) : Centimos :=
  sumaCentimos (e.pagosFraccionados.map (fun p => EscenarioIS.importeDeUnPago p))

/-! ### Paso 11: las retenciones, los pagos a cuenta y la cuota diferencial -/

/-- [LIS 128.1 y 128.6] Retención a cuenta practicada sobre la base de retención, al porcentaje de la
clase de renta. -/
def retencionesACuenta (e : EscenarioIS) : Centimos :=
  GestionYRetenciones.retencionPracticada e.claseDeRentaConRetencion e.baseDeRetencion

/-- [LIS 41] Pagos a cuenta deducibles de la cuota líquida: retenciones, ingresos a cuenta y los pagos
fraccionados del período. -/
def pagosACuenta (e : EscenarioIS) : TiposCuotaYDeducciones.PagosACuenta :=
  { retencionesACuenta := e.retencionesACuenta
    ingresosACuenta := e.ingresosACuenta
    pagosFraccionados := e.totalDeLosPagosFraccionados }

/-- [LIS 41] Cuota diferencial que se ingresa: la cuota líquida minorada en los pagos a cuenta. -/
def cuotaDiferencial (e : EscenarioIS) : Centimos :=
  TiposCuotaYDeducciones.cuotaDiferencial e.cuotaLiquida e.pagosACuenta

/-- [LIS 41, párrafo 2.º] Exceso que la Administración devuelve de oficio cuando los pagos a cuenta
superan la cuota líquida. -/
def importeADevolver (e : EscenarioIS) : Centimos :=
  TiposCuotaYDeducciones.importeADevolver e.cuotaLiquida e.pagosACuenta

/-! ### Los controles de cada paso que no están en las estructuras -/

/-- [LIS 25.4] ¿Procede regularizar la reducción del art. 25 que el contribuyente se aplicó, por
incumplirse sus requisitos, por el cauce del art. 125.3? Lo que se regulariza es la reducción practicada en
la autoliquidación y no la que el flujo vuelve a calcular con los datos de este período, que es cero
cuando falta algún requisito. -/
def procedeLaRegularizacionDeLaReserva (e : EscenarioIS) : Bool :=
  ReduccionesYCompensacionBIN.procedeLaRegularizacion e.reserva {} e.reduccionDeLaReservaPracticada

/-- [LIS 101.1 a 101.4] Las dos definiciones de «entidad de reducida dimensión» del modelo —la de
`Contribuyente` y la de `SituacionDeLaEntidad`— dicen lo mismo: el tipo del art. 29.1, párrafo 4.º, y los
incentivos del capítulo XI no pueden aplicarse a entidades distintas. -/
def laEntidadEsDeReducidaDimensionEnLosDosSentidos (e : EscenarioIS) : Bool :=
  decide (e.contribuyente.esDeReducidaDimension = e.situacion.esEntidadDeReducidaDimension)

/-- [LIS 4.1] [LIS 25.4] [LIS 101] [LIS 124.1] [LIS 128.2] El escenario es conforme si hay hecho
imponible por un contribuyente, las dos definiciones de entidad de reducida dimensión coinciden, no
procede regularizar la reserva de capitalización, el retenedor cumple sus obligaciones formales y la
declaración se presenta dentro del plazo del art. 124.1. Los demás pasos se cumplen por construcción,
porque cada uno se calcula con la definición del módulo que lo formaliza. -/
def Conforme (e : EscenarioIS) : Prop :=
  e.entidad.esContribuyente = true ∧
    HechoImponibleYContribuyentes.hayHechoImponible e.entidad.esContribuyente e.renta = true ∧
      e.laEntidadEsDeReducidaDimensionEnLosDosSentidos = true ∧
        e.procedeLaRegularizacionDeLaReserva = false ∧
          GestionYRetenciones.cumpleLasObligacionesFormales e.retenedor = true ∧
            GestionYRetenciones.declaracionEnPlazo e.finDelPeriodoImpositivo e.fechaDePresentacion = true

instance (e : EscenarioIS) : Decidable e.Conforme := by
  unfold Conforme
  infer_instance

end EscenarioIS

/-! ## Flujo 1. Gran empresa: 25 por ciento, reserva, compensación y mínimo del 15 por ciento -/

/-- [LIS 29.1, párrafo 1.º] Contribuyente de gran tamaño: 30 millones de euros de cifra de negocios, que
no es microempresa ni entidad de reducida dimensión y tributa al tipo general. -/
def granEmpresa : TiposCuotaYDeducciones.Contribuyente :=
  { incnDelPeriodoAnterior := euros 30000000
    incnDeLosDoceMesesAnteriores := euros 30000000 }

/-- [LIS 4.1] Una entidad con 1.000.000 de euros de resultado contable, una multa de 20.000 euros de la
letra c) —no deducible— y un dividendo de 100.000 euros del que cumple los requisitos del art. 21.1; una
reserva de capitalización de 200.000 euros de incremento de fondos propios; 100.000 euros de bases
negativas pendientes; 5.000 euros de deducciones por actividades; los tres pagos fraccionados del art.
40.3 con el mínimo de la DA 14.ª; y una retención del 19 por ciento sobre 10.000 euros. -/
def granEmpresaConReservaYCompensacion : EscenarioIS where
  renta := { importe := saldoEuros 1000000 }
  ajustes :=
    { resultadoContable := saldoEuros 1000000
      gasto := { letra := .c, importe := euros 20000 }
      cifraDeNegocios := euros 30000000
      dividendo := { participacion := 500,
                     mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12 }
      rentaPercibida := euros 100000 }
  reserva :=
    { fondosPropios :=
        { alInicioSinLosResultadosDelEjercicioAnterior := euros 1000000
          alCierreSinLosResultadosDelEjercicio := euros 1200000 } }
  reduccionDeLaReservaPracticada := euros 40000
  compensacion :=
    { basesImponiblesNegativasPendientes := euros 100000
      importeNetoDeLaCifraDeNegociosDeLosDoceMesesAnteriores := euros 30000000 }
  datosDelContribuyente := granEmpresa
  situacion := { datos := { incnPropio := euros 30000000 } }
  restantesDeducciones := euros 5000
  modalidadDelPagoFraccionado := .baseImponibleDelPeriodo
  basesDeLosPagosFraccionados := [euros 200000, euros 500000, euros 785000]
  resultadoPositivoDeLaCuentaDePerdidasYGanancias := euros 200000
  baseDeRetencion := euros 10000

/-- [LIS 10.3] [LIS 15] [LIS 21.10] La renta del período: 1.000.000 de resultado contable, más 20.000 de
la multa no deducible, menos los 95.000 euros exentos del dividendo. -/
theorem laRentaDelPeriodoDeLaGranEmpresa :
    granEmpresaConReservaYCompensacion.rentaDelPeriodo = euros 925000 := by decide

/-- [LIS 25.1] La reserva de capitalización: el 20 por ciento de los 200.000 euros de incremento de fondos
propios, muy por debajo del tope del 20 por ciento de la base previa. -/
theorem laReservaDeLaGranEmpresa :
    granEmpresaConReservaYCompensacion.reservaDeCapitalizacion = euros 40000 := by decide

/-- [LIS 26.1 y LIS DA15] La compensación: el 50 por ciento de la base previa serían 46.250 euros, pero el
millón de euros que el párrafo 2.º garantiza «en todo caso» eleva el límite a 1.000.000, de modo que las
100.000 pendientes caben enteras. -/
theorem laCompensacionDeLaGranEmpresa :
    granEmpresaConReservaYCompensacion.compensacionAplicada = euros 100000 := by decide

/-- [LIS 10.1] La base imponible: 925.000 menos la reserva de 40.000 y menos los 100.000 compensados. -/
theorem laBaseImponibleDeLaGranEmpresa :
    granEmpresaConReservaYCompensacion.baseImponible = euros 785000 := by decide

/-- [LIS 29.1] El tipo de gravamen es el 25 por ciento general: la cifra de negocios de 30 millones no es
la de la microempresa ni la de la entidad de reducida dimensión. -/
theorem elTipoDeLaGranEmpresa :
    granEmpresaConReservaYCompensacion.tipoEnPuntosBasicos = 2500 := by decide

/-- [LIS 30.1] La cuota íntegra: el 25 por ciento de 785.000 euros. -/
theorem laCuotaIntegraDeLaGranEmpresa :
    granEmpresaConReservaYCompensacion.cuotaIntegra = euros 196250 := by decide

/-- [LIS 30bis.1] La cuota líquida mínima: el 15 por ciento de la base imponible, porque la cifra de
negocios de los 12 meses anteriores pasa de 20 millones y la entidad está sujeta. -/
theorem elMinimoDeLaGranEmpresa :
    granEmpresaConReservaYCompensacion.tributacionMinima.sujetoALaCuotaLiquidaMinima = true ∧
      granEmpresaConReservaYCompensacion.cuotaLiquidaMinimaDelPeriodo = euros 117750 := by decide

/-- [LIS 30bis.2] La cuota líquida: 196.250 menos las 5.000 de deducciones, sin bajar del mínimo de
117.750. -/
theorem laCuotaLiquidaDeLaGranEmpresa :
    granEmpresaConReservaYCompensacion.cuotaLiquida = euros 191250 := by decide

/-- [LIS 40.3 y DA14.1] Los tres pagos fraccionados del 24 por ciento —diecinueve veinteavos del 25 por
ciento— sobre las bases de los 3, 9 y 11 primeros meses, cada uno minorado en los anteriores. -/
theorem losPagosFraccionadosDeLaGranEmpresa :
    granEmpresaConReservaYCompensacion.totalDeLosPagosFraccionados = euros 188400 := by decide

/-- [LIS 41] La cuota diferencial: los 191.250 de cuota líquida menos los 188.400 de pagos fraccionados y
los 1.900 de la retención quedan en 950 euros. -/
theorem laCuotaDiferencialDeLaGranEmpresa :
    granEmpresaConReservaYCompensacion.cuotaDiferencial = euros 950 := by decide

example : granEmpresaConReservaYCompensacion.Conforme := by decide

/-- [LIS 30.1] La gran empresa con un ajuste negativo del art. 105 de 20.000 euros: la base de la cuota
íntegra y la del mínimo pasan a ser 765.000. -/
def granEmpresaConAjusteDelArt105 : EscenarioIS :=
  { granEmpresaConReservaYCompensacion with ajustesDelArt105 := -saldoEuros 20000 }

/-- [LIS 30.1] La base sobre la que se aplica el tipo baja en el importe del ajuste del art. 105. -/
example : granEmpresaConAjusteDelArt105.cuotaIntegraConAjustes.baseConAjustes = euros 765000 := by decide

/-- [LIS 30bis.1] El mínimo se calcula sobre la misma base con los ajustes ya incorporados, que es la que
el art. 30bis.1 toma al decir «la base imponible»: el flujo no deja que las dos estructuras se separen. -/
example : granEmpresaConAjusteDelArt105.tributacionMinima.baseImponible = euros 765000 := by decide

example : granEmpresaConAjusteDelArt105.cuotaIntegra = euros 191250 := by decide

example : granEmpresaConAjusteDelArt105.cuotaLiquidaMinimaDelPeriodo = euros 114750 := by decide

/-! ## Flujo 2. Entidad de reducida dimensión: el 23 por ciento de un período iniciado en 2026 -/

/-- [LIS DT44.2.b)] Contribuyente de reducida dimensión con 2 millones de euros de cifra de negocios,
cuyo período impositivo se inicia en 2026 y tributa al 23 por ciento. -/
def reducidaDimensionDe2026 : TiposCuotaYDeducciones.Contribuyente :=
  { incnDelPeriodoAnterior := euros 2000000
    incnDeLosDoceMesesAnteriores := euros 2000000
    anioDeInicioDelPeriodo := 2026 }

/-- [LIS 29.1, párrafo 4.º] Entidad de reducida dimensión con 300.000 euros de resultado contable, sin
ajustes, una reserva de capitalización de 50.000 euros de incremento de fondos propios, 10.000 euros de
deducciones y tres pagos fraccionados del art. 40.2 sobre una cuota íntegra de 60.000 euros del período
anterior. -/
def entidadDeReducidaDimension : EscenarioIS where
  ajustes := { resultadoContable := saldoEuros 300000, cifraDeNegocios := euros 2000000 }
  reserva :=
    { fondosPropios :=
        { alInicioSinLosResultadosDelEjercicioAnterior := euros 500000
          alCierreSinLosResultadosDelEjercicio := euros 550000 } }
  datosDelContribuyente := reducidaDimensionDe2026
  situacion := { datos := { incnPropio := euros 2000000 } }
  restantesDeducciones := euros 10000
  cuotaIntegraDelUltimoPeriodo := euros 60000

example : entidadDeReducidaDimension.tipoEnPuntosBasicos = 2300 := by decide

example : entidadDeReducidaDimension.reservaDeCapitalizacion = euros 10000 := by decide

example : entidadDeReducidaDimension.baseImponible = euros 290000 := by decide

example : entidadDeReducidaDimension.cuotaIntegra = euros 66700 := by decide

/-- [LIS 30bis.1] Con 2 millones de euros de cifra de negocios y sin consolidación fiscal la entidad no
está sujeta a la tributación mínima: el mínimo del art. 30bis no entra en el orden del apartado 2. -/
example : entidadDeReducidaDimension.cuotaLiquidaMinimaDelPeriodo = 0 := by decide

example : entidadDeReducidaDimension.cuotaLiquida = euros 56700 := by decide

/-- [LIS 40.2] Los tres pagos fraccionados del 18 por ciento de la cuota íntegra del período anterior. -/
example : entidadDeReducidaDimension.totalDeLosPagosFraccionados = euros 32400 := by decide

example : entidadDeReducidaDimension.cuotaDiferencial = euros 24300 := by decide

example : entidadDeReducidaDimension.Conforme := by decide

/-- [LIS 30bis.1] La entidad de reducida dimensión con 60.000 euros de deducciones por actividades: su
cuota líquida cae al 2,3 por ciento de la base, muy por debajo del mínimo del 15 por ciento. -/
def reducidaDimensionConDeduccionesAltas : EscenarioIS :=
  { entidadDeReducidaDimension with restantesDeducciones := euros 60000 }

/-- [LIS 30bis.1] No está sujeta al mínimo, de modo que su cuota líquida es la que resulta de las
deducciones aunque quede por debajo del 15 por ciento de la base. -/
example : reducidaDimensionConDeduccionesAltas.cuotaLiquida = euros 6700 := by decide

/-- [LIS 30bis.2] El desajuste del modelo, en un solo enunciado: alimentando el orden del apartado 2 con
la cuota líquida mínima del apartado 1 sin mirar la sujeción, la misma entidad —que no está sujeta— ve
elevada su cuota de 6.700 a los 40.600 euros del mínimo del 14 por ciento —quince veinticincoavos del 23
por ciento, que es su tipo de reducida dimensión—. Solo la puesta a cero del flujo la deja donde el
precepto la deja.
Caso: 290.000 euros de base imponible, 2 millones de cifra de negocios y 60.000 de deducciones.
Fuente: texto de los arts. 30bis.1, párrafo 1.º, y 30bis.2 LIS. -/
theorem elOrdenDelApartado2AplicaElMinimoAQuienNoEstaSujeto :
    ({ reducidaDimensionConDeduccionesAltas.liquidacionDelApartado2 with
        cuotaLiquidaMinima :=
          reducidaDimensionConDeduccionesAltas.tributacionMinima.cuotaLiquidaMinima }).cuotaLiquida =
        euros 40600 ∧
      reducidaDimensionConDeduccionesAltas.cuotaLiquida = euros 6700 := by
  decide

/-! ## Flujo 3. Entidad de nueva creación: el 15 por ciento del art. 29.1, párrafo 5.º -/

/-- [LIS 29.1, párrafo 5.º] Entidad de nueva creación que realiza actividades económicas, no forma parte
de un grupo y está en su primer período con base imponible positiva: tributa al 15 por ciento. -/
def nuevaCreacion : TiposCuotaYDeducciones.Contribuyente :=
  { esDeNuevaCreacion := true
    periodosAnterioresConBaseImponiblePositiva := 0
    incnDelPeriodoAnterior := euros 200000
    incnDeLosDoceMesesAnteriores := euros 200000
    anioDeInicioDelPeriodo := 2026 }

/-- [LIS 29.1, párrafo 5.º] Entidad de nueva creación con 100.000 euros de resultado contable, sin
incremento de fondos propios —de modo que no hay reserva de capitalización— y con el tope del 25 por ciento
por tener menos de un millón de euros de cifra de negocios; soporta una retención del 19 por ciento sobre
20.000 euros. -/
def entidadDeNuevaCreacion : EscenarioIS where
  ajustes := { resultadoContable := saldoEuros 100000, cifraDeNegocios := euros 200000 }
  reserva :=
    { importeNetoDeLaCifraDeNegociosInferiorAUnMillon := true }
  datosDelContribuyente := nuevaCreacion
  situacion := { datos := { incnPropio := euros 200000 } }
  baseDeRetencion := euros 20000

example : entidadDeNuevaCreacion.tipoEnPuntosBasicos = 1500 := by decide

example : entidadDeNuevaCreacion.baseImponible = euros 100000 := by decide

example : entidadDeNuevaCreacion.cuotaIntegra = euros 15000 := by decide

/-- [LIS 30bis.1, párrafo 3.º] La cuota líquida mínima de la entidad de nueva creación es el 10 por
ciento de la base, no el 15: el precepto la rebaja para las entidades del párrafo 5.º del art. 29.1. -/
example : entidadDeNuevaCreacion.tributacionMinima.cuotaLiquidaMinima = euros 10000 := by decide

/-- [LIS 30bis.1] Pero con 200.000 euros de cifra de negocios no está sujeta, y el mínimo del 10 por
ciento no entra en el orden del apartado 2. -/
example : entidadDeNuevaCreacion.cuotaLiquidaMinimaDelPeriodo = 0 := by decide

example : entidadDeNuevaCreacion.cuotaDiferencial = euros 11200 := by decide

example : entidadDeNuevaCreacion.Conforme := by decide

/-- [LIS 29.1, párrafo 5.º] La entidad de nueva creación que ya ha tenido dos períodos con base imponible
positiva pierde el tipo del 15 por ciento: el precepto lo limita al primer período positivo y al
siguiente. -/
theorem elTercerPeriodoPositivoPierdeElQuince :
    TiposCuotaYDeducciones.Contribuyente.esDeNuevaCreacionAlQuince nuevaCreacion = true ∧
      TiposCuotaYDeducciones.Contribuyente.esDeNuevaCreacionAlQuince
          { nuevaCreacion with periodosAnterioresConBaseImponiblePositiva := 2 } = false := by
  decide

/-- [LIS 29.1, párrafo 5.º] El dato de la base positiva del contribuyente lo pone el escenario: con el
mismo contribuyente y el campo en `false`, el tipo del 15 por ciento desaparece. El flujo lo recalcula
desde la base imponible que él mismo obtiene. -/
theorem elDatoDeLaBasePositivaDecideElTipo :
    TiposCuotaYDeducciones.Contribuyente.esDeNuevaCreacionAlQuince
        { nuevaCreacion with baseImponibleDelPeriodoEsPositiva := false } = false ∧
      TiposCuotaYDeducciones.Contribuyente.esDeNuevaCreacionAlQuince nuevaCreacion = true := by
  decide

/-! ## Flujo 4. Microempresa: la escala del art. 29.1 y el pago fraccionado del art. 40.3 -/

/-- [LIS 29.1, párrafo 1.º] Microempresa de 500.000 euros de cifra de negocios con el período iniciado en
2029, cuando ya no hay escala transitoria de la DT 44.ª y rige la del art. 29.1. -/
def microempresa : TiposCuotaYDeducciones.Contribuyente :=
  { incnDelPeriodoAnterior := euros 500000
    incnDeLosDoceMesesAnteriores := euros 500000
    anioDeInicioDelPeriodo := 2029 }

/-- [LIS 29.1.a) y b)] Microempresa con 200.000 euros de resultado contable y tres pagos fraccionados del
art. 40.3 sobre las bases de los 3, 9 y 11 primeros meses. -/
def microempresaDe2029 : EscenarioIS where
  ajustes := { resultadoContable := saldoEuros 200000, cifraDeNegocios := euros 500000 }
  datosDelContribuyente := microempresa
  situacion := { datos := { incnPropio := euros 500000 } }
  modalidadDelPagoFraccionado := .baseImponibleDelPeriodo
  basesDeLosPagosFraccionados := [euros 40000, euros 80000, euros 140000]

/-- [LIS 29.1] La microempresa tributa con la escala de dos tramos, no con un tipo único. -/
example : microempresaDe2029.tipoAplicable = .escala TiposCuotaYDeducciones.escalaDelArt29 := by decide

/-- [LIS 30.1] La cuota íntegra de la escala: el 17 por ciento de los primeros 50.000 euros y el 20 por
ciento de los 150.000 restantes. -/
example : microempresaDe2029.cuotaIntegra = euros 38500 := by decide

/-- [LIS 40.3] El tipo que el flujo pasa al pago fraccionado es el del último tramo de la escala, que es
el único dato que la estructura admite. -/
example : microempresaDe2029.tipoEnPuntosBasicos = 2000 := by decide

/-- [LIS 40.3, párrafo 9.º] Los pagos fraccionados: el 14 por ciento —cinco séptimos del 20 por ciento
redondeados por defecto— de la base del período, cada uno minorado en los anteriores, de modo que el
total del ejercicio es el del último cálculo acumulado. -/
example : microempresaDe2029.totalDeLosPagosFraccionados = euros 19600 := by decide

example : microempresaDe2029.cuotaDiferencial = euros 18900 := by decide

example : microempresaDe2029.Conforme := by decide

/-- El caso de la laguna del art. 40.3, en un solo enunciado: con 40.000 euros de base del período el 14
por ciento del tipo máximo da 5.600 euros de pago fraccionado y el 12 por ciento que resulta de cinco
séptimos del 17 por ciento del primer tramo da 4.800. -/
theorem elPagoFraccionadoDeLaMicroempresaDependeDelTramo :
    TiposCuotaYDeducciones.PagoFraccionado.importeDel40_3 {}
        { baseImponibleDelPeriodo := euros 40000, tipoDeGravamen := 2000 } = euros 5600 ∧
      TiposCuotaYDeducciones.PagoFraccionado.importeDel40_3 {}
        { baseImponibleDelPeriodo := euros 40000, tipoDeGravamen := 1700 } = euros 4800 := by
  decide

/-! ## Flujo 5. Devolución de oficio: pagos a cuenta por encima de la cuota líquida -/

/-- [LIS 41, párrafo 2.º] La misma entidad de nueva creación con una retención del 19 por ciento sobre
100.000 euros: 19.000 euros de pago a cuenta frente a los 15.000 de cuota líquida. -/
def entidadConDevolucion : EscenarioIS :=
  { entidadDeNuevaCreacion with baseDeRetencion := euros 100000 }

/-- [LIS 41] Con los pagos a cuenta por encima de la cuota líquida no hay nada que ingresar y el exceso se
devuelve de oficio: 19.000 menos 15.000. -/
example : entidadConDevolucion.cuotaDiferencial = 0 := by decide

example : entidadConDevolucion.importeADevolver = euros 4000 := by decide

example : entidadConDevolucion.Conforme := by decide

/-- [LIS 41] Lo que se ingresa más lo que se ha pagado a cuenta es la cuota líquida: los dos tramos del
art. 41 no se solapan ni dejan cuota sin cubrir. -/
theorem loIngresadoMasLoPagadoEsLaCuotaLiquida (e : EscenarioIS) :
    e.cuotaDiferencial + minCentimos e.cuotaLiquida e.pagosACuenta.total = e.cuotaLiquida := by
  unfold EscenarioIS.cuotaDiferencial TiposCuotaYDeducciones.cuotaDiferencial restarTruncado
  rcases Nat.le_total ((e.pagosACuenta).total) e.cuotaLiquida with h | h
  · rw [BaseImponibleYGastos.minCentimos_eq_derecha h]
    exact Nat.sub_add_cancel h
  · rw [BaseImponibleYGastos.minCentimos_eq_izquierda h, Nat.sub_eq_zero_of_le h, Nat.zero_add]

/-- [LIS 41] No se ingresa y se devuelve a la vez: la cuota diferencial o el importe a devolver, pero no
los dos. -/
theorem noSeIngresaYSeDevuelveALaVez (e : EscenarioIS) :
    e.cuotaDiferencial = 0 ∨ e.importeADevolver = 0 :=
  TiposCuotaYDeducciones.noSeIngresaYSeDevuelveALaVez e.cuotaLiquida e.pagosACuenta

/-! ## Variantes con un solo fallo -/

/-- [LIS 124.1] La declaración de la gran empresa, presentada el 1 de agosto de 2027: el plazo va del 1 al
25 de julio. -/
def granEmpresaFueraDePlazo : EscenarioIS :=
  { granEmpresaConReservaYCompensacion with fechaDePresentacion := ⟨2027, 8, 1⟩ }

/-- [LIS 124.1] Todo lo demás se cumple y el flujo se corta en el último paso: fuera del plazo de
declaración no hay autoliquidación conforme. -/
example :
    granEmpresaFueraDePlazo.baseImponible = euros 785000 ∧
      granEmpresaFueraDePlazo.cuotaDiferencial = euros 950 ∧
        ¬ granEmpresaFueraDePlazo.Conforme := by
  decide

/-- [LIS 7.1.a)] Una sociedad civil sin objeto mercantil, con los mismos datos económicos. -/
def sociedadCivilSinObjetoMercantil : EscenarioIS :=
  { granEmpresaConReservaYCompensacion with
    entidad := { esSociedadCivil := true, tieneObjetoMercantil := false } }

/-- [LIS 7.1.a)] La sociedad civil sin objeto mercantil no es contribuyente y no realiza el hecho
imponible: la liquidación no arranca aunque todos los datos económicos sean correctos. -/
example :
    sociedadCivilSinObjetoMercantil.entidad.esContribuyente = false ∧
      HechoImponibleYContribuyentes.hayHechoImponible
          sociedadCivilSinObjetoMercantil.entidad.esContribuyente
          sociedadCivilSinObjetoMercantil.renta = false ∧
        ¬ sociedadCivilSinObjetoMercantil.Conforme := by
  decide

/-- [LIS 101.1] La gran empresa, cuyos datos del capítulo XI dicen que es de reducida dimensión con
500.000 euros de cifra de negocios. -/
def conDosDefinicionesEnfrentadas : EscenarioIS :=
  { granEmpresaConReservaYCompensacion with situacion := { datos := { incnPropio := euros 500000 } } }

/-- [LIS 101.1 a 101.4] Las dos definiciones de entidad de reducida dimensión se contradicen: el tipo del
art. 29.1 dice que no lo es y los datos del capítulo XI que sí, sin que ninguna de las dos estructuras lo
note. Solo la comprobación de coherencia del flujo lo detiene. -/
example :
    conDosDefinicionesEnfrentadas.contribuyente.esDeReducidaDimension = false ∧
      conDosDefinicionesEnfrentadas.situacion.esEntidadDeReducidaDimension = true ∧
        conDosDefinicionesEnfrentadas.laEntidadEsDeReducidaDimensionEnLosDosSentidos = false ∧
          ¬ conDosDefinicionesEnfrentadas.Conforme := by
  decide

/-- [LIS 25.1.a)] La reserva de la gran empresa sin el incremento de fondos propios mantenido durante los
tres años y sin pérdidas contables que lo exceptúen. -/
def reservaSinMantenimiento : EscenarioIS :=
  { granEmpresaConReservaYCompensacion with
    reserva := { granEmpresaConReservaYCompensacion.reserva with
                 incrementoDeFondosPropiosMantenidoTresAnios := false } }

/-- [LIS 25.4] Sin el mantenimiento del incremento de fondos propios no hay derecho a la reducción —el
flujo la vuelve a calcular en cero—, pero la que el contribuyente se aplicó, 40.000 euros, hay que
regularizarla por el cauce del art. 125.3: el flujo se corta en el art. 25.4 y no en el art. 25.1. -/
example :
    reservaSinMantenimiento.reservaDeCapitalizacion = 0 ∧
      reservaSinMantenimiento.procedeLaRegularizacionDeLaReserva = true ∧
        ¬ reservaSinMantenimiento.Conforme := by
  decide

/-- [LIS 128.2] El retenedor de la gran empresa omite el resumen anual de retenciones. -/
def retenedorQueOmiteElResumen : EscenarioIS :=
  { granEmpresaConReservaYCompensacion with
    retenedor := GestionYRetenciones.retenedorQueOmiteElResumen }

/-- [LIS 128.2] La retención se practica igual y la cuota diferencial no cambia, pero el sujeto obligado
no cumple sus obligaciones formales y el flujo se corta en el art. 128.2. -/
example :
    retenedorQueOmiteElResumen.cuotaDiferencial = euros 950 ∧
      ¬ retenedorQueOmiteElResumen.Conforme := by
  decide

/-! ## Teoremas de integración -/

/-- [LIS 25.1] La reserva de capitalización no supera nunca el tope del 20 —o del 25— por ciento de la
base imponible positiva previa que el flujo le pasa. -/
theorem laReservaNoSuperaElTope (e : EscenarioIS) :
    e.reservaDeCapitalizacion ≤ e.periodoDeReserva.limite :=
  ReduccionesYCompensacionBIN.laReduccionNoSuperaElTope e.periodoDeReserva {}

/-- [LIS 26.1] La compensación aplicada no supera la base que queda tras la reserva: el flujo no puede
compensar más renta de la que hay. -/
theorem laCompensacionNoSuperaLaBaseDisponible (e : EscenarioIS) :
    e.compensacionAplicada ≤ e.baseTrasLaReserva :=
  minCentimos_le_der _ _

/-- [LIS 10.1, 25.1 y 26.1] La base imponible no supera la renta del período: la reserva y la
compensación solo minoran, y el encadenamiento de los tres pasos no puede inflar la base. -/
theorem laBaseImponibleNoSuperaLaRentaDelPeriodo (e : EscenarioIS) :
    e.baseImponible ≤ e.rentaDelPeriodo := by
  have h1 : e.baseImponible ≤ e.baseTrasLaReserva := Nat.sub_le _ _
  have h2 : e.baseTrasLaReserva ≤ e.rentaDelPeriodo := Nat.sub_le _ _
  exact Nat.le_trans h1 h2

/-- [LIS 25.1 y 26.1] La reserva de capitalización y la compensación, juntas, dejan siempre base
imponible no negativa: la compensación se acota a lo que queda tras la reserva. -/
theorem laBaseImponibleNoEsNegativa (e : EscenarioIS) :
    e.reservaDeCapitalizacion + e.compensacionAplicada ≤ e.rentaDelPeriodo := by
  have htop : e.reservaDeCapitalizacion ≤ e.rentaDelPeriodo := by
    refine Nat.le_trans (laReservaNoSuperaElTope e) ?_
    unfold EscenarioIS.periodoDeReserva
    unfold ReduccionesYCompensacionBIN.PeriodoDeReservaDeCapitalizacion.limite
    split
    · exact aplicarPuntosBasicos_le_importe _ _ (by decide)
    · exact aplicarPuntosBasicos_le_importe _ _ (by decide)
  have h1 : e.compensacionAplicada ≤ e.baseTrasLaReserva :=
    laCompensacionNoSuperaLaBaseDisponible e
  unfold EscenarioIS.baseTrasLaReserva restarTruncado at h1
  calc e.reservaDeCapitalizacion + e.compensacionAplicada
      ≤ e.reservaDeCapitalizacion + (e.rentaDelPeriodo - e.reservaDeCapitalizacion) :=
        Nat.add_le_add_left h1 _
    _ = e.rentaDelPeriodo := Nat.add_sub_of_le htop

/-- [LIS 30bis.1] Sin veinte millones de euros de cifra de negocios en los doce meses anteriores y sin
consolidación fiscal no hay tributación mínima, y el mínimo no entra en el orden del apartado 2. -/
theorem sinLosVeinteMillonesNoHayMinimo (e : EscenarioIS)
    (h : e.datosDelContribuyente.incnDeLosDoceMesesAnteriores <
      TiposCuotaYDeducciones.umbralDeLaCuotaLiquidaMinima)
    (hc : e.datosDelContribuyente.tributaEnElRegimenDeConsolidacionFiscal = false) :
    e.cuotaLiquidaMinimaDelPeriodo = 0 := by
  have hs : e.tributacionMinima.sujetoALaCuotaLiquidaMinima = false :=
    TiposCuotaYDeducciones.sinLosVeinteMillonesNiConsolidacion_noHayTributacionMinima e.tributacionMinima
      (by simpa [EscenarioIS.tributacionMinima, EscenarioIS.contribuyente] using h)
      (by simpa [EscenarioIS.tributacionMinima, EscenarioIS.contribuyente] using hc)
  unfold EscenarioIS.cuotaLiquidaMinimaDelPeriodo
  rw [hs]
  rfl

/-- [LIS 30bis.1 y 30bis.2] Cuando el mínimo entra en el orden del apartado 2, la cuota líquida no baja
de él: las restantes deducciones se aplican solo hasta donde llega. -/
theorem laCuotaLiquidaNoBajaDelMinimo (e : EscenarioIS)
    (h : (e.liquidacionDelApartado2).cuotaLiquidaMinima <
      (e.liquidacionDelApartado2).cuotaTrasDobleImposicion)
    (hc : (e.liquidacionDelApartado2).deduccionesCanarias = 0) :
    (e.liquidacionDelApartado2).cuotaLiquidaMinima ≤ e.cuotaLiquida := by
  have h2 : (e.liquidacionDelApartado2).cuotaLiquidaMinima ≤
      (e.liquidacionDelApartado2).cuotaLiquida :=
    TiposCuotaYDeducciones.lasRestantesDeducciones_noBajanDelMinimo _ h
  unfold EscenarioIS.cuotaLiquida
  unfold TiposCuotaYDeducciones.LiquidacionDelApartado2.cuotaLiquidaConDeduccionesCanarias at h2 ⊢
  rw [restarTruncado, hc, Nat.sub_zero]
  exact h2

/-- [LIS 30bis.1] Quien no está sujeto no ve elevada su cuota: el mínimo que el flujo pasa al orden del
apartado 2 es cero y la cuota líquida es la que resulta de las deducciones. -/
theorem sinSujecionNoSeAplicaElMinimo (e : EscenarioIS)
    (h : e.tributacionMinima.sujetoALaCuotaLiquidaMinima = false) :
    e.cuotaLiquidaMinimaDelPeriodo = 0 := by
  unfold EscenarioIS.cuotaLiquidaMinimaDelPeriodo
  rw [h]
  rfl

/-- [LIS 30bis.2] La cuota líquida del orden del apartado 2 no supera la cuota resultante de la doble
imposición: las restantes deducciones solo minoran y el mínimo, cuando entra, es una cota inferior. -/
theorem cuotaLiquida_le_cuotaTrasDobleImposicion
    (l : TiposCuotaYDeducciones.LiquidacionDelApartado2) :
    l.cuotaLiquida ≤ l.cuotaTrasDobleImposicion := by
  unfold TiposCuotaYDeducciones.LiquidacionDelApartado2.cuotaLiquida
  by_cases hlt : l.cuotaLiquidaMinima < l.cuotaTrasDobleImposicion
  · rw [ite_eq_left hlt]
    exact TiposCuotaYDeducciones.maxCentimos_le _ _ _ (Nat.sub_le _ _) (Nat.le_of_lt hlt)
  · rw [ite_eq_right hlt]
    exact Nat.le_refl _

/-- [LIS 30.2] La cuota resultante de la doble imposición no supera la cuota íntegra: las bonificaciones,
la deducción del art. 38 bis y las deducciones por doble imposición solo minoran. -/
theorem cuotaTrasDobleImposicion_le_cuotaIntegra
    (l : TiposCuotaYDeducciones.LiquidacionDelApartado2) :
    l.cuotaTrasDobleImposicion ≤ l.cuotaIntegra := by
  unfold TiposCuotaYDeducciones.LiquidacionDelApartado2.cuotaTrasDobleImposicion
  unfold TiposCuotaYDeducciones.LiquidacionDelApartado2.cuotaTrasBonificaciones restarTruncado
  exact Nat.le_trans (Nat.sub_le _ _) (Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _))

/-- [LIS 30.2] La cuota líquida no supera la cuota íntegra: las bonificaciones y deducciones solo minoran,
también después de pasar por el orden del art. 30bis.2. -/
theorem laCuotaLiquidaNoSuperaLaCuotaIntegra (e : EscenarioIS)
    (hc : (e.liquidacionDelApartado2).deduccionesCanarias = 0) :
    e.cuotaLiquida ≤ e.cuotaIntegra := by
  have h1 := cuotaLiquida_le_cuotaTrasDobleImposicion e.liquidacionDelApartado2
  have h2 := cuotaTrasDobleImposicion_le_cuotaIntegra e.liquidacionDelApartado2
  unfold EscenarioIS.cuotaLiquida
  unfold TiposCuotaYDeducciones.LiquidacionDelApartado2.cuotaLiquidaConDeduccionesCanarias at h1 ⊢
  rw [restarTruncado, hc, Nat.sub_zero]
  exact Nat.le_trans h1 h2

/-- [LIS 29.1 y 101.1] La entidad de reducida dimensión tributa al tipo de su año de inicio y no al
general: el 23 por ciento de 2026 no es el 25 por ciento. -/
theorem laEntidadDeReducidaDimensionNoTributaAlTipoGeneral :
    entidadDeReducidaDimension.tipoEnPuntosBasicos = 2300 ∧
      (TiposCuotaYDeducciones.tipoDeGravamen {} granEmpresa).tipoMaximo = 2500 := by
  decide

/-- [LIS 40.3, párrafo 6.º] Con 30 millones de euros de cifra de negocios la modalidad del apartado 3 es
obligatoria, mientras que con 2 millones el contribuyente puede quedarse en la del apartado 2. -/
theorem laModalidadDeLaGranEmpresaEsObligatoria :
    TiposCuotaYDeducciones.PagoFraccionado.esObligatoriaLaModalidadDel40_3
        (granEmpresaConReservaYCompensacion.pagoFraccionado 0 0) = true ∧
      TiposCuotaYDeducciones.PagoFraccionado.esObligatoriaLaModalidadDel40_3
        (entidadDeReducidaDimension.pagoFraccionado 0 0) = false := by
  decide

/-- [LIS 30.1] La cuota íntegra del grupo conserva el signo de la base imponible, mientras la del
contribuyente individual no admite base negativa. -/
example :
    ConsolidacionYReestructuracion.cuotaIntegraDelGrupo (-saldoEuros 1000) 2500 = -saldoEuros 250 := by
  decide

/-- [LIS 30.1] La misma base negativa en el contribuyente individual deja la cuota en cero. -/
example :
    TiposCuotaYDeducciones.CuotaIntegra.cuotaIntegra
        { baseImponible := 0, ajustesDelArt105 := -saldoEuros 1000 } = 0 := by
  decide

/-- [LIS 29.1] La entidad patrimonial queda fuera de los dos tipos reducidos: ni la escala de la
microempresa ni el tipo de la entidad de reducida dimensión, aunque su cifra de negocios sea la de una
microempresa. -/
theorem laEntidadPatrimonialTributaAlTipoGeneral :
    (TiposCuotaYDeducciones.tipoDeGravamen {}
        { microempresa with esEntidadPatrimonial := true }).tipoMaximo = 2500 := by
  decide

/-! ## Propuestas a los módulos de origen

Los flujos han encontrado cuatro cosas que no caben en este fichero y que sus módulos deberían tener.
Ninguna se ha escrito allí: este módulo no edita los demás.

* `TiposCuotaYDeducciones`: `LiquidacionDelApartado2.cuotaLiquida` debería recibir la sujeción al
  art. 30bis.1 —o `cuotaLiquidaMinima` debería valer cero cuando no la hay—, como ya hace
  `cuotaLiquidaConMinimoDelApartado1`; hoy las dos vías del artículo discrepan. Aquí se resuelve con
  `EscenarioIS.cuotaLiquidaMinimaDelPeriodo`.
* `TiposCuotaYDeducciones`: `TributacionMinima` debería tener el campo `ajustesDelArt105` que tiene
  `CuotaIntegra`, porque el art. 30bis.1 toma la misma base imponible del art. 30.1.
* `ReduccionesYCompensacionBIN`: `PeriodoDeCompensacion` debería separar la base del límite del 70, 50 o
  25 por ciento —la previa a la reserva de capitalización— de la base disponible para compensar —la que
  queda tras ella—; hoy un solo campo sirve a las dos.
* `ValoracionYExencionParticipaciones`: `estaExentoElDividendo` debería consultar las causas de no
  aplicación del art. 21.9 que el mismo módulo declara en `seAplicaLaExencionDelArticulo21`.
-/

end LeyEspanola.IS.FlujosIS
