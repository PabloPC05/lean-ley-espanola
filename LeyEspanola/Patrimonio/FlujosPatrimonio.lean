import LeyEspanola.Patrimonio.Tipos
import LeyEspanola.Patrimonio.ImpuestoPatrimonio
import LeyEspanola.Patrimonio.GrandesFortunas

/-!
# Flujos completos del Impuesto sobre el Patrimonio y del ITSGF

Este módulo no formaliza preceptos nuevos. Compone, en escenarios de extremo a extremo, las
definiciones que declaran `LeyEspanola/Patrimonio/ImpuestoPatrimonio.lean` (Ley 19/1991) y
`LeyEspanola/Patrimonio/GrandesFortunas.lean` (art. 3 de la Ley 38/2022), para comprobar que la
conjunción no esconde contradicciones: que el resultado de un paso alimenta de verdad al siguiente
y que los dos impuestos que gravan el mismo patrimonio no se contradicen al medirlo.

El flujo es el de una liquidación por obligación personal:

1. **Patrimonio bruto**: la cuota del sujeto en la vivienda habitual ([LIP 4.Nueve], [LIP 7]), el
   valor de la participación en la empresa familiar ([LIP 4.Ocho]) y los demás bienes y derechos.
2. **Exenciones**: la vivienda habitual hasta 300.000 € ([LIP 4.Nueve]) y la parte de la
   participación que corresponde a los activos de la actividad ([LIP 4.Ocho.Dos]).
3. **Cargas y deudas**: sólo las deducibles ([LIP 25.Uno], [LIP 25.Dos], [LIP 25.Tres]).
4. **Base imponible**: patrimonio neto del art. 1, sin bajar de cero ([LIP 1], [LIP 9.Dos]).
5. **Mínimo exento** de 700.000 €, o el autonómico si lo hay ([LIP 28.Uno], [LIP 28.Dos]) y base
   liquidable ([LIP 28]).
6. **Tarifa**: escala autonómica o estatal ([LIP 30.Uno], [LIP 30.Dos]) y cuota íntegra ([LIP 30]).
7. **Límite conjunto del 60 por 100** con las cuotas del IRPF, con la reducción máxima del 80 por
   100 de la cuota del patrimonio ([LIP 31.Uno], [LIP 31.Uno.c]).
8. **Cuota a ingresar del patrimonio**: deducción por impuestos satisfechos en el extranjero
   ([LIP 32.1]), bonificación de Ceuta y Melilla ([LIP 33.Uno]) y deducciones de la cuota
   ([LIP 32.3], [LIP 33.Dos]).
9. **ITSGF sobre el mismo patrimonio**: hecho imponible por patrimonio neto superior a 3.000.000 €
   ([ITSGF 3.Tres]), base imponible y liquidable ([ITSGF 3.Ocho], [ITSGF 3.Nueve]), escala
   ([ITSGF 3.Once]), límite conjunto de los tres impuestos ([ITSGF 3.Doce.1]) — que se mide con la
   cuota del Impuesto sobre el Patrimonio ya calculada — y deducción de la cuota del patrimonio
   efectivamente satisfecha ([ITSGF 3.Quince]).

Las secciones de escenarios comprueban cada paso con `example … := by decide` y los teoremas de
integración demuestran que los dos módulos miden el mismo patrimonio con la misma aritmética.

## Desajustes del modelo, interpretaciones y lagunas encontrados

Desajuste del modelo: el módulo del Impuesto sobre el Patrimonio no cierra la cuota a ingresar. El
art. 31 tiene su `cuotaTrasElLimite`, el art. 32 su `ImpuestosSatisfechosEnElExtranjero.deduccion`,
el art. 33 su `bonificacionCeutaYMelilla` y el art. 32.3 su `cuotaTrasLasDeducciones`, pero ningún
`def` los encadena en el orden del texto, mientras que el ITSGF sí tiene su `cuotaAIngresar`
([ITSGF 3.Quince]). El flujo añade `cuotaAIngresar` para el patrimonio; no toca el otro módulo.
Caso: cuota íntegra de 4.140,36 €, 1.000 € deducibles por impuestos extranjeros y 471,05 € de
bonificación de Ceuta y Melilla: el módulo permite cada paso suelto pero no da el resultado de
2.669,31 €, que sólo aparece al encadenarlos.
Fuente: LIP arts. 31.Uno.c, 32.1 y 33.Uno (BOE-A-1991-14392).

Interpretación: la ley no dice sobre qué cuota se calcula la parte proporcional que se bonifica en
el art. 33.Uno — la que queda tras el límite del art. 31 y la deducción del art. 32 (lectura
adoptada) o la cuota íntegra —. Lo decide `Criterios.bonificacionSobreLaCuotaTrasLaDeduccion`.
Caso: el escenario `escenarioConDeduccionEnElExtranjero` da 2.669,31 € con la lectura adoptada y
2.519,31 € con la alternativa.
Fuente: [LIP 31.Uno.c], [LIP 32.1] y [LIP 33.Uno] (BOE-A-1991-14392), que ordena los pasos pero no
dice cuál de las cuotas resultantes sirve de base a la bonificación.

Interpretación: [ITSGF 3.Doce.1] suma «las cuotas … del Impuesto sobre el Patrimonio» al límite del
60 por 100 sin precisar si es la cuota íntegra del art. 30 de la Ley 19/1991 o la que resulta de
aplicar el límite de su art. 31. Lo decide
`Criterios.cuotaDelPatrimonioIntegraEnElLimiteDelITSGF`, con la cuota íntegra como lectura
adoptada, que es la que el precepto nombra.
Caso: en `escenarioConLosDosLimites`, con 900.000 € de cuota del IRPF, 1.500.000 € de bases y
179.554,37 € de cuota íntegra del patrimonio, las dos lecturas dan la misma cuota del ITSGF
tras el límite, 29.621,61 €, porque la reducción se agota en su tope del 80 por 100; el criterio
queda explícito porque el texto no lo resuelve y con otros datos la diferencia podría aparecer.
Fuente: [ITSGF 3.Doce.1] (BOE-A-2022-22684) y LIP arts. 30 y 31.Uno.c (BOE-A-1991-14392).

Simplificación: la bonificación autonómica del 100 por 100 de la cuota del patrimonio, que aplican
varias comunidades, se modela con `Escenario.bonificaTodoElImpuesto`, que la lleva al campo de
deducciones autonómicas de `DeduccionesAutonomicas`: es el único importe que el módulo del impuesto
resta de la cuota después de la bonificación de Ceuta y Melilla y la aritmética es la misma. El
texto estatal no la regula.
Caso: el escenario `escenarioITSGFConPatrimonioBonificado` deja la cuota del patrimonio en 0 € y el
ITSGF pasa de 0 € a 120.445,63 €; sin la bonificación, el patrimonio absorbe todo el ITSGF.
Fuente: LIP arts. 32.3 y 33.Dos (BOE-A-1991-14392), que dejan la cuota autonómica a lo que apruebe
la Comunidad Autónoma; las leyes autonómicas de bonificación no están fichadas en `fuentes/`.

Simplificación: la base imponible del flujo es un importe no negativo. El módulo del impuesto
calcula la base liquidable sobre el saldo con signo del patrimonio neto ([LIP 1]) y este flujo sobre
céntimos; la diferencia no cambia ningún resultado porque la reducción del mínimo exento no admite
base negativa, y `baseLiquidableNulaSiNoSuperaElMinimo` lo comprueba.
Caso: 100.000 € de bienes y 150.000 € de deudas dan un patrimonio neto de −50.000 €, base imponible
0 € en el flujo y base liquidable 0 € por las dos vías.
Fuente: LIP arts. 1, párrafo segundo, y 28 (BOE-A-1991-14392).

Laguna: ni [LIP 31.Uno] ni [ITSGF 3.Doce.1] dicen cómo interactúan sus dos límites del 60 por 100
cuando el mismo sujeto los soporta. El flujo aplica primero el del patrimonio y después el del
ITSGF, que toma como dato la cuota del patrimonio; con los dos límites actuando a la vez la suma de
los tres impuestos puede superar el 60 por 100 de las bases del IRPF, porque cada uno tiene su
suelo del 20 por 100. La ley no resuelve cuál de los dos suelos cede.
Caso: en `escenarioConLosDosLimites`, con 1.500.000 € de bases del IRPF, 900.000 € de cuota del IRPF
y 11.200.000 € de patrimonio neto, el límite del 60 por 100 son 900.000 €; el IRPF lo agota por sí
solo, el patrimonio baja a su suelo del 20 por 100 (35.910,88 €) y el ITSGF a cero, pero la suma de
los tres impuestos es 935.910,88 €, 35.910,88 € por encima del límite.
Fuente: LIP art. 31.Uno.c (BOE-A-1991-14392) e [ITSGF 3.Doce.1] (BOE-A-2022-22684).
-/

namespace LeyEspanola.Patrimonio.FlujosPatrimonio

open LeyEspanola.Patrimonio
open LeyEspanola.Patrimonio.ImpuestoPatrimonio (ViviendaHabitual ProporcionDeActividad Deuda
  LimiteDeCuotas DeduccionesAutonomicas ImpuestosSatisfechosEnElExtranjero)

/-! ## Criterios interpretativos

Los del propio flujo y los que hereda de los dos módulos que compone, que se pasan juntos para que
un escenario se declare una sola vez. -/

/-- Bifurcaciones interpretativas de este módulo y de los que compone. -/
structure Criterios where
  /-- Criterios del módulo del Impuesto sobre el Patrimonio: los arts. 10.Uno, 4.Nueve y 31.Uno. -/
  delPatrimonio : ImpuestoPatrimonio.Criterios := {}
  /-- Criterios del módulo del ITSGF: el art. 3.Catorce. -/
  delITSGF : GrandesFortunas.Criterios := {}
  /-- Art. 33.Uno frente a los arts. 31.Uno.c y 32.1: ¿la parte de la cuota que se bonifica en Ceuta
  y Melilla se calcula sobre la cuota que queda tras el límite del 60 por 100 y la deducción por
  impuestos satisfechos en el extranjero (lectura adoptada, que es el orden de los preceptos) o
  sobre la cuota íntegra? `true` = sobre la cuota resultante de los apartados anteriores.
  Caso: cuota íntegra de 4.140,36 € reducida a 3.140,36 € por 1.000 € de impuesto extranjero, con
  300.000 € de los 1.500.000 € computables en Ceuta y Melilla: con `true` se bonifican 471,05 € y
  con `false` 621,05 €, de modo que la cuota a ingresar es 2.669,31 € frente a 2.519,31 €.
  Fuente: [LIP 33.Uno] (BOE-A-1991-14392): «se bonificará en el 75 por 100 la parte de la cuota que
  proporcionalmente corresponda a los mencionados bienes o derechos», sin decir de qué cuota. -/
  bonificacionSobreLaCuotaTrasLaDeduccion : Bool := true
  /-- [ITSGF 3.Doce.1]: ¿la cuota del Impuesto sobre el Patrimonio que entra en el límite conjunto
  de los tres impuestos es la cuota íntegra del art. 30 de la Ley 19/1991 (lectura adoptada, que es
  lo que el precepto nombra) o la que resulta de aplicar el límite de su art. 31?
  Caso: en `escenarioConLosDosLimites` las dos lecturas dan la misma cuota del ITSGF tras el límite,
  29.621,61 €, y la misma cuota a ingresar, 0 €, porque la reducción del ITSGF ya se agota en su tope
  del 80 por 100 con las dos; el criterio queda explícito porque el texto no lo resuelve y la
  diferencia podría aparecer con otros datos.
  Fuente: [ITSGF 3.Doce.1] (BOE-A-2022-22684): «La cuota íntegra de este impuesto, conjuntamente con
  las cuotas del Impuesto sobre la Renta de las Personas Físicas y del Impuesto sobre el
  Patrimonio, no podrá exceder del 60 por 100 de la suma de las bases imponibles». -/
  cuotaDelPatrimonioIntegraEnElLimiteDelITSGF : Bool := true

/-! ## El escenario

Todos los datos de una liquidación por obligación personal, en céntimos. Los bienes son los del
devengo del 31 de diciembre ([LIP 29], [ITSGF 3.Diez]). -/

/-- Datos de una liquidación por obligación personal de los dos impuestos sobre el patrimonio. -/
structure Escenario where
  /-- Vivienda habitual del sujeto, con su valor y su cuota de titularidad ([LIP 4.Nueve], [LIP 7]). -/
  vivienda : ViviendaHabitual := {}
  /-- Valor de la participación en la entidad de la empresa familiar ([LIP 4.Ocho]). -/
  participacionEmpresaFamiliar : Centimos := 0
  /-- Proporción de actividad de esa entidad ([LIP 4.Ocho.Dos]). -/
  proporcionDeLaEmpresaFamiliar : ProporcionDeActividad := {}
  /-- Demás bienes y derechos de contenido económico no exentos. -/
  otrosBienesYDerechos : Centimos := 0
  /-- Cargas y gravámenes de naturaleza real que disminuyen el valor de los bienes ([LIP 25.Uno]). -/
  cargasYGravamenes : Centimos := 0
  /-- Deudas y obligaciones personales con sus requisitos de deducibilidad ([LIP 25]). -/
  deudas : List Deuda := []
  /-- Mínimo exento aprobado por la Comunidad Autónoma, si lo ha regulado ([LIP 28.Uno]). -/
  minimoExentoAutonomico : Option Centimos := none
  /-- Escala aprobada por la Comunidad Autónoma, si la hay ([LIP 30.Uno]). -/
  escalaAutonomica : Option (List Tramo) := none
  /-- Cuota íntegra del IRPF del sujeto ([LIP 31.Uno]). -/
  cuotaIntegraDelIRPF : Centimos := 0
  /-- Base imponible general del IRPF ([LIP 31.Uno]). -/
  baseImponibleGeneralDelIRPF : Centimos := 0
  /-- Base imponible del ahorro del IRPF ([LIP 31.Uno]). -/
  baseImponibleDelAhorroDelIRPF : Centimos := 0
  /-- Parte de la base del ahorro de ganancias de más de un año ([LIP 31.Uno.a]). -/
  parteDeLaBaseDelAhorroConMasDeUnAnio : Centimos := 0
  /-- Parte de la cuota del IRPF correspondiente a esas ganancias ([LIP 31.Uno.a]). -/
  cuotaDelIRPFCorrespondienteAEsasGanancias : Centimos := 0
  /-- Parte de la cuota del patrimonio de elementos improductivos ([LIP 31.Uno.b]). -/
  cuotaDelPatrimonioDeElementosImproductivos : Centimos := 0
  /-- Cuota del patrimonio que queda tras las deducciones y bonificaciones ([LIP 32], [LIP 33]);
  sólo la usa la lectura alternativa de `Criterios.delPatrimonio.limiteSobreLaCuotaIntegra`. -/
  cuotaDelPatrimonioTrasDeduccionesYBOnificaciones : Centimos := 0
  /-- Importe efectivo satisfecho en el extranjero ([LIP 32.1.a], [ITSGF 3.Trece]). -/
  satisfechoEnElExtranjero : Centimos := 0
  /-- Parte de la base liquidable gravada en el extranjero ([LIP 32.1.b]). -/
  baseLiquidableGravadaEnElExtranjero : Centimos := 0
  /-- Deducciones de la cuota establecidas por el Estado ([LIP 32.3]). -/
  deduccionesEstatales : Centimos := 0
  /-- Deducciones de la cuota establecidas por la Comunidad Autónoma ([LIP 32.3], [LIP 33.Dos]). -/
  deduccionesAutonomicas : Centimos := 0
  /-- La Comunidad Autónoma bonifica el 100 por 100 de la cuota del patrimonio. Se modela como
  deducción autonómica del importe íntegro de la cuota, que es el campo que el módulo del impuesto
  resta después de la bonificación de Ceuta y Melilla. -/
  bonificaTodoElImpuesto : Bool := false
  /-- Valor de los bienes y derechos situados en Ceuta y Melilla ([LIP 33.Uno]). -/
  valorEnCeutaYMelilla : Centimos := 0
  /-- Valor de los bienes y derechos computados para la base ([LIP 33.Uno]). -/
  valorComputableTotal : Centimos := 0
  /-- El sujeto reside en Ceuta o Melilla ([LIP 33.Uno], párrafo segundo). -/
  residenteEnCeutaYMelilla : Bool := false
  /-- El sujeto es titular de valores de sociedad domiciliada en Ceuta o Melilla ([LIP 33.Uno],
  párrafo segundo). -/
  valoresDeSociedadCeuti : Bool := false
  /-- El sujeto es titular de establecimientos permanentes en Ceuta o Melilla ([LIP 33.Uno],
  párrafo segundo). -/
  establecimientoPermanenteCeuti : Bool := false
  /-- Importe satisfecho en el extranjero por el ITSGF ([ITSGF 3.Trece]). -/
  satisfechoEnElExtranjeroITSGF : Centimos := 0
  /-- Base del ITSGF gravada en el extranjero ([ITSGF 3.Trece]). -/
  baseGravadaEnElExtranjeroITSGF : Centimos := 0
  deriving Repr, DecidableEq

/-! ## Pasos 1 a 3: patrimonio bruto, exenciones y deudas -/

/-- [LIP 4.Nueve] [LIP 7] [LIP 4.Ocho] Patrimonio bruto del sujeto: su cuota en la vivienda
habitual —los bienes comunes se atribuyen por mitad— más el valor de la participación en la empresa
familiar y los demás bienes y derechos de contenido económico. -/
def patrimonioBruto (e : Escenario) : Centimos :=
  aplicarPuntosBasicos e.vivienda.valorTotal e.vivienda.cuotaDelSujetoPB +
    (e.participacionEmpresaFamiliar + e.otrosBienesYDerechos)

/-- [LIP 4.Nueve] Exención de la vivienda habitual: su valor, con el máximo de 300.000 €. -/
def viviendaHabitualExenta (e : Escenario) (c : Criterios := {}) : Centimos :=
  e.vivienda.valorExento c.delPatrimonio

/-- [LIP 4.Ocho.Dos] Exención de la empresa familiar: la parte del valor de la participación que
corresponde a los activos necesarios para la actividad, minorados en sus deudas, sobre el patrimonio
neto de la entidad. -/
def empresaFamiliarExenta (e : Escenario) : Centimos :=
  e.proporcionDeLaEmpresaFamiliar.valorExento e.participacionEmpresaFamiliar

/-- [LIP 4] Total de bienes y derechos exentos que se descuentan del patrimonio bruto. -/
def totalExenciones (e : Escenario) (c : Criterios := {}) : Centimos :=
  viviendaHabitualExenta e c + empresaFamiliarExenta e

/-- [LIP 3] [LIP 4] Bienes y derechos computables: el patrimonio bruto menos los exentos. -/
def bienesComputables (e : Escenario) (c : Criterios := {}) : Centimos :=
  restarTruncado (patrimonioBruto e) (totalExenciones e c)

/-- [LIP 25.Uno] Nominal de una deuda que entra en la base: cero si no es deducible. -/
def importeDeducible (d : Deuda) : Centimos :=
  if d.esDeducible then d.nominal else 0

/-- [LIP 25] Total de las deudas y obligaciones personales deducibles del escenario. -/
def deudasDeducibles (e : Escenario) : Centimos :=
  sumaCentimos (e.deudas.map importeDeducible)

/-! ## Paso 4: base imponible -/

/-- [LIP 1] [LIP 3] [LIP 9.Dos] [LIP 25.Uno] Base imponible: los bienes y derechos computables menos
las cargas y gravámenes de naturaleza real y las deudas deducibles, sin bajar de cero. Es el
patrimonio neto del art. 1.

Simplificación: el flujo trabaja sobre céntimos no negativos; un patrimonio neto negativo se trunca
aquí a cero, que es lo mismo que hace después la reducción del mínimo exento.
Caso: 100.000 € de bienes y 150.000 € de deudas dan base imponible 0 €, y la base liquidable
también es 0 € con el saldo con signo del módulo del impuesto.
Fuente: LIP arts. 1, párrafo segundo, 9.Dos y 28 (BOE-A-1991-14392). -/
def baseImponible (e : Escenario) (c : Criterios := {}) : Centimos :=
  restarTruncado (restarTruncado (bienesComputables e c) e.cargasYGravamenes) (deudasDeducibles e)

/-! ## Paso 5: mínimo exento y base liquidable -/

/-- [LIP 28.Uno] [LIP 28.Dos] Mínimo exento que se reduce de la base imponible: el aprobado por la
Comunidad Autónoma o, en su defecto, los 700.000 € del apartado dos. -/
def minimoExento (e : Escenario) : Centimos :=
  ImpuestoPatrimonio.minimoExento e.minimoExentoAutonomico

/-- [LIP 28] Base liquidable: la base imponible minorada en el mínimo exento. -/
def baseLiquidable (e : Escenario) (c : Criterios := {}) : Centimos :=
  ImpuestoPatrimonio.baseLiquidable (Int.ofNat (baseImponible e c)) (minimoExento e)

/-! ## Paso 6: tarifa y cuota íntegra -/

/-- [LIP 30.Uno] [LIP 30.Dos] Escala aplicable: la aprobada por la Comunidad Autónoma o, en su
defecto, la estatal de ocho tramos. -/
def escala (e : Escenario) : List Tramo :=
  ImpuestoPatrimonio.escalaAplicable e.escalaAutonomica

/-- [LIP 30] Cuota íntegra: la base liquidable gravada a los tipos de la escala aplicable. -/
def cuotaIntegra (e : Escenario) (c : Criterios := {}) : Centimos :=
  ImpuestoPatrimonio.cuotaIntegra (escala e) (baseLiquidable e c)

/-! ## Paso 7: límite conjunto del 60 por 100 -/

/-- [LIP 31.Uno] Datos del límite conjunto de la cuota íntegra del patrimonio con las del IRPF, con
la cuota íntegra que el flujo acaba de calcular. -/
def datosDelLimite (e : Escenario) (c : Criterios := {}) : LimiteDeCuotas :=
  { cuotaIntegraDelPatrimonio := cuotaIntegra e c
    cuotaDelPatrimonioTrasDeduccionesYBOnificaciones :=
      e.cuotaDelPatrimonioTrasDeduccionesYBOnificaciones
    cuotaIntegraDelIRPF := e.cuotaIntegraDelIRPF
    baseImponibleGeneralDelIRPF := e.baseImponibleGeneralDelIRPF
    baseImponibleDelAhorroDelIRPF := e.baseImponibleDelAhorroDelIRPF
    parteDeLaBaseDelAhorroConMasDeUnAnio := e.parteDeLaBaseDelAhorroConMasDeUnAnio
    cuotaDelIRPFCorrespondienteAEsasGanancias := e.cuotaDelIRPFCorrespondienteAEsasGanancias
    cuotaDelPatrimonioDeElementosImproductivos := e.cuotaDelPatrimonioDeElementosImproductivos }

/-- [LIP 31.Uno.c] Reducción de la cuota del patrimonio necesaria para alcanzar el límite, sin
exceder del 80 por 100 de la cuota. -/
def reduccionPorLimite (e : Escenario) (c : Criterios := {}) : Centimos :=
  ImpuestoPatrimonio.reduccionPorLimite (datosDelLimite e c) c.delPatrimonio

/-- [LIP 31.Uno] Cuota del patrimonio una vez aplicado el límite del 60 por 100. -/
def cuotaTrasElLimite (e : Escenario) (c : Criterios := {}) : Centimos :=
  ImpuestoPatrimonio.cuotaTrasElLimite (datosDelLimite e c) c.delPatrimonio

/-! ## Paso 8: cuota a ingresar del Impuesto sobre el Patrimonio -/

/-- [LIP 32.1] [LIP 32.2] Deducción por impuestos satisfechos en el extranjero: la menor entre lo
satisfecho y el tipo medio efectivo del impuesto aplicado a la base gravada fuera de España. El tipo
medio se calcula con la cuota íntegra y la base liquidable del propio escenario. -/
def deduccionPorImpuestosExtranjeros (e : Escenario) (c : Criterios := {}) : Centimos :=
  ({ satisfechoEnElExtranjero := e.satisfechoEnElExtranjero
     tipoMedioEfectivoPB :=
       ImpuestoPatrimonio.tipoMedioEfectivoPB (cuotaIntegra e c) (baseLiquidable e c)
     baseLiquidableGravadaEnElExtranjero := e.baseLiquidableGravadaEnElExtranjero }
   : ImpuestosSatisfechosEnElExtranjero).deduccion

/-- [LIP 31.Uno.c] [LIP 32.1] Cuota del patrimonio tras el límite y tras la deducción por impuestos
satisfechos en el extranjero. -/
def cuotaTrasLaDeduccionExtranjera (e : Escenario) (c : Criterios := {}) : Centimos :=
  restarTruncado (cuotaTrasElLimite e c) (deduccionPorImpuestosExtranjeros e c)

/-- [LIP 33.Uno] Parte de la cuota que corresponde proporcionalmente a los bienes situados en Ceuta
y Melilla. El módulo del impuesto sólo declara el 75 por 100 sobre esa parte ya calculada; este paso
es el que falta, y coincide con el que usa el art. 3.Catorce del ITSGF
(`laParteProporcionalCoincideConLaDelITSGF`). -/
def parteProporcionalDeLaCuota (cuota valorDeLosBienes valorComputableTotal : Centimos) : Centimos :=
  if valorComputableTotal = 0 then 0 else cuota * valorDeLosBienes / valorComputableTotal

/-- [LIP 33.Uno] Cuota sobre la que se calcula la parte proporcional de Ceuta y Melilla, según
`Criterios.bonificacionSobreLaCuotaTrasLaDeduccion`. -/
def cuotaParaLaBonificacion (e : Escenario) (c : Criterios := {}) : Centimos :=
  if c.bonificacionSobreLaCuotaTrasLaDeduccion then cuotaTrasLaDeduccionExtranjera e c
  else cuotaTrasElLimite e c

/-- [LIP 33.Uno] Bonificación del 75 por 100 de la parte de la cuota que proporcionalmente
corresponde a los bienes situados o que debieran ejercitarse o cumplirse en Ceuta y Melilla, con la
exclusión de los no residentes que añade el párrafo segundo. -/
def bonificacion (e : Escenario) (c : Criterios := {}) : Centimos :=
  if ImpuestoPatrimonio.aplicaLaBonificacionDeCeutaYMelilla e.residenteEnCeutaYMelilla
      e.valoresDeSociedadCeuti e.establecimientoPermanenteCeuti then
    ImpuestoPatrimonio.bonificacionCeutaYMelilla
      (parteProporcionalDeLaCuota (cuotaParaLaBonificacion e c) e.valorEnCeutaYMelilla
        e.valorComputableTotal)
  else 0

/-- [LIP 33.Uno] Cuota del patrimonio tras la bonificación de Ceuta y Melilla. -/
def cuotaTrasLaBonificacion (e : Escenario) (c : Criterios := {}) : Centimos :=
  restarTruncado (cuotaTrasLaDeduccionExtranjera e c) (bonificacion e c)

/-- [LIP 32.3] [LIP 33.Dos] Deducciones de la cuota de la liquidación: las estatales y las de la
Comunidad Autónoma. Cuando la Comunidad bonifica todo el impuesto, la deducción autonómica es el
importe íntegro de la cuota que queda. -/
def deducciones (e : Escenario) (c : Criterios := {}) : DeduccionesAutonomicas :=
  if e.bonificaTodoElImpuesto then
    { delEstado := e.deduccionesEstatales
      deLaComunidadAutonoma := cuotaTrasLaBonificacion e c }
  else
    { delEstado := e.deduccionesEstatales
      deLaComunidadAutonoma := e.deduccionesAutonomicas }

/-- [LIP 32.3] [LIP 33.Dos] Cuota a ingresar del Impuesto sobre el Patrimonio: la cuota resultante
de los arts. 31, 32 y 33 menos las deducciones de la cuota. -/
def cuotaAIngresar (e : Escenario) (c : Criterios := {}) : Centimos :=
  ImpuestoPatrimonio.cuotaTrasLasDeducciones (cuotaTrasLaBonificacion e c) (deducciones e c)

/-! ## Paso 9: el ITSGF sobre el mismo patrimonio -/

/-- [ITSGF 3.Tres] [ITSGF 3.Ocho] El patrimonio del sujeto tal y como lo mide el ITSGF: los mismos
bienes, exenciones, cargas y deudas que el flujo calcula para el Impuesto sobre el Patrimonio. -/
def patrimonioDelSujeto (e : Escenario) (c : Criterios := {}) : GrandesFortunas.PatrimonioDelSujeto :=
  { bienesTotales := patrimonioBruto e
    cargasReales := e.cargasYGravamenes
    deudas := deudasDeducibles e
    bienesExentos := totalExenciones e c
    bienesEnEspana := 0 }

/-- [ITSGF 3.Tres] ¿Realiza el sujeto el hecho imponible del ITSGF, es decir, supera el patrimonio
neto los 3.000.000 €? -/
def hechoImponibleITSGF (e : Escenario) (c : Criterios := {}) : Bool :=
  decide (GrandesFortunas.hechoImponible .personal (patrimonioDelSujeto e c))

/-- [ITSGF 3.Doce.1] Cuota del Impuesto sobre el Patrimonio que entra en el límite de los tres
impuestos, según `Criterios.cuotaDelPatrimonioIntegraEnElLimiteDelITSGF`. -/
def cuotaDelPatrimonioParaElLimite (e : Escenario) (c : Criterios := {}) : Centimos :=
  if c.cuotaDelPatrimonioIntegraEnElLimiteDelITSGF then cuotaIntegra e c else cuotaTrasElLimite e c

/-- [ITSGF 3.Ocho] [ITSGF 3.Quince] Datos de la liquidación del ITSGF: la base imponible del mismo
patrimonio, las cuotas del IRPF y del patrimonio ya calculadas, y como cuota del patrimonio
efectivamente satisfecha la que el flujo acaba de obtener. -/
def datosDelITSGF (e : Escenario) (c : Criterios := {}) : GrandesFortunas.DatosDeLaLiquidacion :=
  { baseImponibleDelSujeto := baseImponible e c
    cuotaIRPF := e.cuotaIntegraDelIRPF
    cuotaIP := cuotaDelPatrimonioParaElLimite e c
    sumaDeBasesImponiblesDelIRPF :=
      e.baseImponibleGeneralDelIRPF +
        (e.baseImponibleDelAhorroDelIRPF - e.parteDeLaBaseDelAhorroConMasDeUnAnio)
    importeSatisfechoEnElExtranjero := e.satisfechoEnElExtranjeroITSGF
    baseGravadaEnElExtranjero := e.baseGravadaEnElExtranjeroITSGF
    valorEnCeutaYMelilla := e.valorEnCeutaYMelilla
    valorComputableTotal := e.valorComputableTotal
    cuotaDelPatrimonioSatisfecha := cuotaAIngresar e c
    residenteEnCeutaYMelilla := e.residenteEnCeutaYMelilla
    valoresDeSociedadCeuti := e.valoresDeSociedadCeuti
    establecimientoPermanenteCeuti := e.establecimientoPermanenteCeuti }

/-- [ITSGF 3.Nueve] [ITSGF 3.Once] Cuota íntegra del ITSGF: la base imponible menos los 700.000 €
de mínimo exento, gravada a la escala del apartado once. -/
def cuotaIntegraITSGF (e : Escenario) (c : Criterios := {}) : Centimos :=
  GrandesFortunas.cuotaIntegraDe (datosDelITSGF e c)

/-- [ITSGF 3.Doce.1] Cuota íntegra del ITSGF tras el límite conjunto del 60 por 100 de las bases
imponibles del IRPF, con la reducción máxima del 80 por 100. -/
def cuotaTrasElLimiteITSGF (e : Escenario) (c : Criterios := {}) : Centimos :=
  GrandesFortunas.cuotaTrasElLimiteDe (datosDelITSGF e c)

/-- [ITSGF 3.Trece] Deducción del ITSGF por impuestos satisfechos en el extranjero. -/
def deduccionExtranjeraITSGF (e : Escenario) (c : Criterios := {}) : Centimos :=
  GrandesFortunas.deduccionExtranjeraDe (datosDelITSGF e c)

/-- [ITSGF 3.Catorce] Bonificación de Ceuta y Melilla del ITSGF. -/
def bonificacionITSGF (e : Escenario) (c : Criterios := {}) : Centimos :=
  GrandesFortunas.bonificacionDe c.delITSGF (datosDelITSGF e c)

/-- [ITSGF 3.Quince] Cuota a ingresar del ITSGF, descontada la cuota del Impuesto sobre el
Patrimonio efectivamente satisfecha. -/
def cuotaAIngresarITSGF (e : Escenario) (c : Criterios := {}) : Centimos :=
  GrandesFortunas.cuotaAIngresarDe c.delITSGF (datosDelITSGF e c)

/-- [ITSGF 3.Diecinueve] ¿La cuota del ITSGF resulta a ingresar? -/
def resultaAIngresarITSGF (e : Escenario) (c : Criterios := {}) : Bool :=
  GrandesFortunas.resultaAIngresar c.delITSGF (datosDelITSGF e c)

/-- Suma de lo que el sujeto ingresa por los tres impuestos que gravan el mismo patrimonio: el IRPF
—dato—, el Impuesto sobre el Patrimonio y el ITSGF. -/
def cargaTotal (e : Escenario) (c : Criterios := {}) : Centimos :=
  e.cuotaIntegraDelIRPF + cuotaAIngresar e c + cuotaAIngresarITSGF e c

/-! ## Escenarios

Cada escenario es un `def` para que las variantes se obtengan con `{ … with … }` de un solo campo.
-/

/-- Escala de ejemplo de una Comunidad Autónoma, como dato del escenario y no como transcripción de
ninguna norma: dos tramos al 0,30 por 100 y al 0,50 por 100, con 3.000 € de cuota acumulada hasta
1.000.000 €. -/
def escalaAutonomicaDeEjemplo : List Tramo :=
  [⟨0, 0, 30⟩, ⟨euros 1000000, euros 3000, 50⟩]

/-- Escenario 1: vivienda habitual de 400.000 € en pleno dominio, participación de 600.000 € en una
entidad con el 80 por 100 de su patrimonio neto afecto a la actividad, 1.500.000 € de otros bienes,
20.000 € de cargas y tres deudas —una justificada, una sin justificar y una contraída para adquirir
bienes exentos—, con una cuota del IRPF de 90.000 € sobre 250.000 € de bases imponibles. -/
def escenarioViviendaYEmpresaFamiliar : Escenario where
  vivienda := { valorTotal := euros 400000 }
  participacionEmpresaFamiliar := euros 600000
  proporcionDeLaEmpresaFamiliar :=
    { activosNecesarios := euros 900000, deudasDeLaActividad := euros 100000,
      patrimonioNetoDeLaEntidad := euros 1000000 }
  otrosBienesYDerechos := euros 1500000
  cargasYGravamenes := euros 20000
  deudas :=
    [{ nominal := euros 150000, justificada := true },
     { nominal := euros 50000, justificada := false },
     { nominal := euros 30000, justificada := true, paraAdquirirBienesExentos := true }]
  cuotaIntegraDelIRPF := euros 90000
  baseImponibleGeneralDelIRPF := euros 200000
  baseImponibleDelAhorroDelIRPF := euros 50000

/-- Escenario 2: el mismo patrimonio con una cuota del IRPF de 500.000 € sobre 100.000 € de base
imponible general, de modo que la suma de cuotas rebasa el límite del 60 por 100. -/
def escenarioConLimiteDelSesentaPorCiento : Escenario :=
  { escenarioViviendaYEmpresaFamiliar with
    cuotaIntegraDelIRPF := euros 500000
    baseImponibleGeneralDelIRPF := euros 100000
    baseImponibleDelAhorroDelIRPF := 0 }

/-- Escenario 3: el escenario 1 con 1.000 € satisfechos en el extranjero por una base de 300.000 €
y 300.000 € de los 1.500.000 € computables situados en Ceuta, siendo el sujeto residente allí. -/
def escenarioConDeduccionEnElExtranjero : Escenario :=
  { escenarioViviendaYEmpresaFamiliar with
    satisfechoEnElExtranjero := euros 1000
    baseLiquidableGravadaEnElExtranjero := euros 300000
    valorEnCeutaYMelilla := euros 300000
    valorComputableTotal := euros 1500000
    residenteEnCeutaYMelilla := true }

/-- Escenario 4: el escenario 1 con un mínimo exento autonómico de 500.000 € y una escala
autonómica propia. -/
def escenarioConMinimoYEscalaAutonomicos : Escenario :=
  { escenarioViviendaYEmpresaFamiliar with
    minimoExentoAutonomico := some (euros 500000)
    escalaAutonomica := some escalaAutonomicaDeEjemplo }

/-- Escenario 5: vivienda de 800.000 € y 10.700.000 € de otros bienes, sin deudas, con 900.000 € de
cuota del IRPF sobre 2.000.000 € de bases: el patrimonio neto supera los 3.000.000 € y los dos
impuestos sobre el patrimonio concurren. -/
def escenarioITSGFConPatrimonioAlto : Escenario where
  vivienda := { valorTotal := euros 800000 }
  otrosBienesYDerechos := euros 10700000
  cuotaIntegraDelIRPF := euros 900000
  baseImponibleGeneralDelIRPF := euros 1500000
  baseImponibleDelAhorroDelIRPF := euros 500000

/-- Escenario 6: el escenario 5 en una Comunidad Autónoma que bonifica el 100 por 100 de la cuota
del Impuesto sobre el Patrimonio. -/
def escenarioITSGFConPatrimonioBonificado : Escenario :=
  { escenarioITSGFConPatrimonioAlto with bonificaTodoElImpuesto := true }

/-- Escenario 7: el escenario 5 con 900.000 € de cuota del IRPF sobre 1.500.000 € de bases, de modo
que los límites del 60 por 100 del patrimonio y del ITSGF actúan a la vez. -/
def escenarioConLosDosLimites : Escenario :=
  { escenarioITSGFConPatrimonioAlto with
    cuotaIntegraDelIRPF := euros 900000
    baseImponibleGeneralDelIRPF := euros 1500000
    baseImponibleDelAhorroDelIRPF := 0 }

/-! ## Escenario 1: vivienda habitual, empresa familiar y deudas no deducibles

El recorrido completo de un residente que no llega al límite del 60 por 100. -/

example : patrimonioBruto escenarioViviendaYEmpresaFamiliar = euros 2500000 := by decide
example : viviendaHabitualExenta escenarioViviendaYEmpresaFamiliar = euros 300000 := by decide
example : empresaFamiliarExenta escenarioViviendaYEmpresaFamiliar = euros 480000 := by decide
example : totalExenciones escenarioViviendaYEmpresaFamiliar = euros 780000 := by decide
example : bienesComputables escenarioViviendaYEmpresaFamiliar = euros 1720000 := by decide
example : deudasDeducibles escenarioViviendaYEmpresaFamiliar = euros 150000 := by decide
example : baseImponible escenarioViviendaYEmpresaFamiliar = euros 1550000 := by decide
example : minimoExento escenarioViviendaYEmpresaFamiliar = euros 700000 := by decide
example : baseLiquidable escenarioViviendaYEmpresaFamiliar = euros 850000 := by decide
example : cuotaIntegra escenarioViviendaYEmpresaFamiliar = eurosC 4140 36 := by decide
example : reduccionPorLimite escenarioViviendaYEmpresaFamiliar = 0 := by decide
example : cuotaAIngresar escenarioViviendaYEmpresaFamiliar = eurosC 4140 36 := by decide

/-- [LIP 25] De las tres deudas del escenario sólo se deduce la justificada: la que no está
justificada y la contraída para adquirir bienes exentos quedan fuera de la base imponible. -/
theorem deudasSoloDeduceLaJustificada :
    deudasDeducibles escenarioViviendaYEmpresaFamiliar = euros 150000 ∧
      deudasDeducibles { escenarioViviendaYEmpresaFamiliar with
        deudas := [{ nominal := euros 50000, justificada := false }] } = 0 := by
  exact ⟨by decide, by decide⟩

/-- [LIP 4.Nueve] [LIP 4.Ocho.Dos] De los 2.500.000 € de patrimonio bruto quedan exentos 780.000 €:
los 300.000 € de la vivienda habitual y el 80 por 100 de la participación en la empresa familiar. -/
theorem lasExencionesSonLaViviendaYLaEmpresaFamiliar :
    totalExenciones escenarioViviendaYEmpresaFamiliar =
      minCentimos (euros 400000) ImpuestoPatrimonio.LimiteViviendaHabitual +
        euros 600000 * euros 800000 / euros 1000000 := by
  decide

/-! ## Escenario 2: el límite conjunto del 60 por 100 con el suelo del 20 por 100

La misma base imponible y una cuota del IRPF que rebasa el límite: la reducción del art. 31.Uno.c
se topa en el 80 por 100 de la cuota del patrimonio y la cuota a ingresar queda en el 20 por 100. -/

example : cuotaIntegra escenarioConLimiteDelSesentaPorCiento = eurosC 4140 36 := by decide
example : ImpuestoPatrimonio.limiteConjunto
    (datosDelLimite escenarioConLimiteDelSesentaPorCiento) = euros 60000 := by decide
example : reduccionPorLimite escenarioConLimiteDelSesentaPorCiento = eurosC 3312 28 := by decide
example : cuotaTrasElLimite escenarioConLimiteDelSesentaPorCiento = eurosC 828 08 := by decide
example : cuotaAIngresar escenarioConLimiteDelSesentaPorCiento = eurosC 828 08 := by decide

/-- [LIP 31.Uno.c] El límite no puede bajar la cuota del patrimonio de su 20 por 100: la cuota a
ingresar del escenario, 828,08 €, sigue siendo al menos el 20 por 100 de la cuota íntegra. -/
theorem elLimiteRespetElSueloDelVeintePorCiento :
    aplicarPorcentaje (cuotaIntegra escenarioConLimiteDelSesentaPorCiento) 20 ≤
      cuotaAIngresar escenarioConLimiteDelSesentaPorCiento := by
  decide

/-- [LIP 31.Uno] El límite se mide sobre el 60 por 100 de las bases imponibles del IRPF, no sobre su
cuota: 250.000 € de bases dan 150.000 € de límite, que la suma de cuotas del escenario no alcanza. -/
theorem sinExcesoSobreElLimiteNoHayReduccion :
    ImpuestoPatrimonio.limiteConjunto (datosDelLimite escenarioViviendaYEmpresaFamiliar) =
        euros 150000 ∧
      reduccionPorLimite escenarioViviendaYEmpresaFamiliar = 0 := by
  exact ⟨by decide, by decide⟩

/-! ## Escenario 3: deducción por impuestos extranjeros y la bonificación de Ceuta y Melilla

El orden de los arts. 31, 32 y 33, con las dos lecturas del art. 33.Uno. -/

example : deduccionPorImpuestosExtranjeros escenarioConDeduccionEnElExtranjero = euros 1000 := by
  decide
example : cuotaTrasLaDeduccionExtranjera escenarioConDeduccionEnElExtranjero = eurosC 3140 36 := by
  decide
example : bonificacion escenarioConDeduccionEnElExtranjero = eurosC 471 05 := by decide
example : cuotaAIngresar escenarioConDeduccionEnElExtranjero = eurosC 2669 31 := by decide

/-- [LIP 32.2] El tipo medio efectivo del escenario es el 0,48 por 100 —48 puntos básicos—, de modo
que el límite de la deducción sobre 300.000 € de base gravada en el extranjero son 1.440 € y lo
satisfecho, 1.000 €, cabe entero. -/
theorem elTipoMedioEfectivoLimitaPorEncimaDeLoSatisfecho :
    ImpuestoPatrimonio.tipoMedioEfectivoPB
        (cuotaIntegra escenarioConDeduccionEnElExtranjero)
        (baseLiquidable escenarioConDeduccionEnElExtranjero) = 48 ∧
      ImpuestoPatrimonio.tipoMedioEfectivoPB
          (cuotaIntegra escenarioConDeduccionEnElExtranjero)
          (baseLiquidable escenarioConDeduccionEnElExtranjero) * euros 300000 / 10000 =
        euros 1440 := by
  exact ⟨by decide, by decide⟩

/-- [LIP 33.Uno] La bonificación se calcula sobre la cuota que queda tras el art. 32 —lectura
adoptada— o sobre la cuota íntegra: 471,05 € frente a 621,05 €, y 2.669,31 € frente a 2.519,31 € de
cuota a ingresar. -/
theorem elOrdenDelArt33CambiaLaCuotaAIngresar :
    bonificacion escenarioConDeduccionEnElExtranjero { bonificacionSobreLaCuotaTrasLaDeduccion := true } =
        eurosC 471 05 ∧
      bonificacion escenarioConDeduccionEnElExtranjero
          { bonificacionSobreLaCuotaTrasLaDeduccion := false } = eurosC 621 05 ∧
        cuotaAIngresar escenarioConDeduccionEnElExtranjero
            { bonificacionSobreLaCuotaTrasLaDeduccion := true } = eurosC 2669 31 ∧
          cuotaAIngresar escenarioConDeduccionEnElExtranjero
              { bonificacionSobreLaCuotaTrasLaDeduccion := false } = eurosC 2519 31 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- El escenario 3 con el sujeto no residente en Ceuta y Melilla y sin valores ni establecimiento
permanente en las ciudades: la bonificación desaparece y la cuota sube de 2.669,31 € a 3.140,36 €. -/
def escenarioSinAlcanceDeLaBonificacion : Escenario :=
  { escenarioConDeduccionEnElExtranjero with residenteEnCeutaYMelilla := false }

/-- [LIP 33.Uno] El no residente en Ceuta y Melilla sin valores de sociedad domiciliada allí ni
establecimiento permanente en la ciudad no bonifica nada, aunque tenga 300.000 € de bienes situados
en ella. -/
theorem noResidenteConInmuebleNoBonifica :
    bonificacion escenarioSinAlcanceDeLaBonificacion = 0 ∧
      cuotaAIngresar escenarioSinAlcanceDeLaBonificacion = eurosC 3140 36 := by
  exact ⟨by decide, by decide⟩

/-! ## Escenario 4: mínimo exento y escala de la Comunidad Autónoma -/

example : minimoExento escenarioConMinimoYEscalaAutonomicos = euros 500000 := by decide
example : baseLiquidable escenarioConMinimoYEscalaAutonomicos = euros 1050000 := by decide
example : escala escenarioConMinimoYEscalaAutonomicos = escalaAutonomicaDeEjemplo := by decide
example : cuotaIntegra escenarioConMinimoYEscalaAutonomicos = euros 3250 := by decide
example : cuotaAIngresar escenarioConMinimoYEscalaAutonomicos = euros 3250 := by decide

/-- [LIP 28.Uno] [LIP 30.Uno] La Comunidad Autónoma baja la factura por las dos vías: un mínimo
exento de 500.000 € en vez de 700.000 € y una escala más suave. El mismo patrimonio paga 3.250 € con
la norma autonómica y 4.140,36 € con la estatal. -/
theorem laNormaAutonomicaRebajaLaCuota :
    cuotaAIngresar escenarioConMinimoYEscalaAutonomicos = euros 3250 ∧
      cuotaAIngresar escenarioViviendaYEmpresaFamiliar = eurosC 4140 36 := by
  exact ⟨by decide, by decide⟩

/-! ## Escenario 5: el ITSGF sobre el mismo patrimonio -/

example : hechoImponibleITSGF escenarioITSGFConPatrimonioAlto = true := by decide
example : baseImponible escenarioITSGFConPatrimonioAlto = euros 11200000 := by decide
example : baseLiquidable escenarioITSGFConPatrimonioAlto = euros 10500000 := by decide
example : cuotaIntegra escenarioITSGFConPatrimonioAlto = eurosC 179554 37 := by decide
example : cuotaIntegraITSGF escenarioITSGFConPatrimonioAlto = eurosC 148108 01 := by decide
example : cuotaTrasElLimiteITSGF escenarioITSGFConPatrimonioAlto = eurosC 120445 63 := by decide
example : cuotaAIngresarITSGF escenarioITSGFConPatrimonioAlto = 0 := by decide
example : resultaAIngresarITSGF escenarioITSGFConPatrimonioAlto = false := by decide
example : cargaTotal escenarioITSGFConPatrimonioAlto = eurosC 1079554 37 := by decide

/-- [ITSGF 3.Quince] Con 2.000.000 € de bases del IRPF el límite del 60 por 100 son 1.200.000 € y el
patrimonio no lo alcanza: la cuota del patrimonio se paga entera, 179.554,37 €, y absorbe por
completo los 120.445,63 € que el ITSGF deja tras su propio límite. -/
theorem elPatrimonioSeComeElITSGF :
    cuotaAIngresar escenarioITSGFConPatrimonioAlto = eurosC 179554 37 ∧
      cuotaTrasElLimiteITSGF escenarioITSGFConPatrimonioAlto = eurosC 120445 63 ∧
        cuotaAIngresarITSGF escenarioITSGFConPatrimonioAlto = 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- [ITSGF 3.Nueve] [ITSGF 3.Ocho] El ITSGF mide exactamente el mismo patrimonio neto que el
Impuesto sobre el Patrimonio: la base imponible del flujo es la del art. 3.Ocho sobre los bienes,
exenciones, cargas y deudas del escenario, 11.200.000 €. -/
theorem elITSGFMideElMismoPatrimonio :
    GrandesFortunas.baseImponible .personal
        (patrimonioDelSujeto escenarioITSGFConPatrimonioAlto) = euros 11200000 := by
  decide

/-! ## Escenario 6: la Comunidad Autónoma bonifica todo el impuesto

Es el caso en que el ITSGF muerde: sin cuota del patrimonio que deducir, el ITSGF se paga entero. -/

example : cuotaAIngresar escenarioITSGFConPatrimonioBonificado = 0 := by decide
example : cuotaTrasElLimiteITSGF escenarioITSGFConPatrimonioBonificado = eurosC 120445 63 := by decide
example : cuotaAIngresarITSGF escenarioITSGFConPatrimonioBonificado = eurosC 120445 63 := by decide
example : resultaAIngresarITSGF escenarioITSGFConPatrimonioBonificado = true := by decide
example : cargaTotal escenarioITSGFConPatrimonioBonificado = eurosC 1020445 63 := by decide

/-- [ITSGF 3.Quince] La bonificación autonómica del 100 por 100 no libera de nada: lo que deja de
ingresarse por el patrimonio —179.554,37 €— se ingresa por el ITSGF —120.445,63 €—, y la carga
total de los tres impuestos apenas baja de 1.079.554,37 € a 1.020.445,63 €. -/
theorem laBonificacionAutonomicaNoLibera :
    cargaTotal escenarioITSGFConPatrimonioBonificado =
        eurosC 1020445 63 ∧
      cargaTotal escenarioITSGFConPatrimonioAlto = eurosC 1079554 37 ∧
        cuotaAIngresarITSGF escenarioITSGFConPatrimonioBonificado =
          cuotaTrasElLimiteITSGF escenarioITSGFConPatrimonioBonificado := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-! ## Escenario 7: los dos límites del 60 por 100 a la vez

El límite del art. 31.Uno de la Ley 19/1991 y el del art. 3.Doce.1 de la Ley 38/2022 actúan sobre el
mismo sujeto. -/

example : ImpuestoPatrimonio.limiteConjunto (datosDelLimite escenarioConLosDosLimites) = euros 900000 :=
  by decide
example : reduccionPorLimite escenarioConLosDosLimites = eurosC 143643 49 := by decide
example : cuotaTrasElLimite escenarioConLosDosLimites = eurosC 35910 88 := by decide
example : cuotaAIngresar escenarioConLosDosLimites = eurosC 35910 88 := by decide
example : cuotaAIngresarITSGF escenarioConLosDosLimites = 0 := by decide
example : cargaTotal escenarioConLosDosLimites = eurosC 935910 88 := by decide

/-- [LIP 31.Uno.c] [ITSGF 3.Doce.1] Con los dos límites actuando a la vez, la suma de los tres
impuestos supera el 60 por 100 de las bases del IRPF: 935.910,88 € sobre un límite de 900.000 €,
porque cada impuesto conserva su suelo del 20 por 100. Es la laguna que el flujo deja a la vista. -/
theorem laSumaDeLosTresImpuestosPuedeSuperarElSesentaPorCiento :
    cargaTotal escenarioConLosDosLimites {} =
      GrandesFortunas.limiteDeLaCuotaIntegra (euros 1500000) + eurosC 35910 88 := by
  decide

/-- [ITSGF 3.Doce.1] Tomar la cuota íntegra del patrimonio o la ya reducida por su propio límite no
cambia la cuota del ITSGF en el escenario: cuando el límite del patrimonio muerde, la cuota del
ITSGF ya ha llegado a su suelo del 20 por 100 y la reducción se agota en él. -/
theorem elCriterioDeLaCuotaDelPatrimonioNoCambiaElITSGF :
    cuotaTrasElLimiteITSGF escenarioConLosDosLimites
        { cuotaDelPatrimonioIntegraEnElLimiteDelITSGF := true } =
      cuotaTrasElLimiteITSGF escenarioConLosDosLimites
        { cuotaDelPatrimonioIntegraEnElLimiteDelITSGF := false } := by
  decide

/-! ## Teoremas de integración

Lo que el flujo comprueba de la conjunción de los dos módulos: que las exenciones no exceden de lo
que eximen, que la base no crece al bajar por los peldaños y que los dos impuestos miden el mismo
patrimonio con la misma aritmética. -/

/-- [LIP 4.Nueve] La exención de la vivienda habitual no excede nunca de los 300.000 €, cualquiera que
sea el valor de la vivienda y la cuota del sujeto, siempre que esa cuota no pase del 100 por 100. -/
theorem viviendaHabitual_noSuperaLimiteEstatal (e : Escenario) (c : Criterios)
    (hcuota : e.vivienda.cuotaDelSujetoPB ≤ 10000) :
    viviendaHabitualExenta e c ≤ ImpuestoPatrimonio.LimiteViviendaHabitual := by
  unfold viviendaHabitualExenta ImpuestoPatrimonio.ViviendaHabitual.valorExento
  split
  · exact minCentimos_le_der _ _
  · exact Nat.le_trans (minCentimos_le_der _ _)
      (aplicarPuntosBasicos_le_importe _ _ hcuota)

/-- [LIP 4.Ocho.Dos] La exención de la empresa familiar no excede del valor de la participación cuando
los activos afectos no superan el patrimonio neto de la entidad. -/
theorem empresaFamiliar_noExcedeLaParticipacion (e : Escenario)
    (h : e.proporcionDeLaEmpresaFamiliar.activoNeto ≤
      e.proporcionDeLaEmpresaFamiliar.patrimonioNetoDeLaEntidad) :
    empresaFamiliarExenta e ≤ e.participacionEmpresaFamiliar := by
  unfold empresaFamiliarExenta ImpuestoPatrimonio.ProporcionDeActividad.valorExento
  split
  · exact Nat.zero_le _
  · next hne =>
    have hpos := Nat.pos_of_ne_zero hne
    have h1 : e.participacionEmpresaFamiliar * e.proporcionDeLaEmpresaFamiliar.activoNeto /
          e.proporcionDeLaEmpresaFamiliar.patrimonioNetoDeLaEntidad ≤
        e.participacionEmpresaFamiliar * e.proporcionDeLaEmpresaFamiliar.patrimonioNetoDeLaEntidad /
          e.proporcionDeLaEmpresaFamiliar.patrimonioNetoDeLaEntidad :=
      Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
    rwa [Nat.mul_div_cancel _ hpos] at h1

/-- [LIP 4] Las exenciones son la suma de las dos que el flujo resta, y no exceden de los bienes que
eximen. -/
theorem lasExencionesNoExcedenElPatrimonio (e : Escenario) (c : Criterios)
    (hv : viviendaHabitualExenta e c ≤ e.vivienda.valorTotal)
    (he : empresaFamiliarExenta e ≤ e.participacionEmpresaFamiliar) :
    totalExenciones e c ≤ e.vivienda.valorTotal + e.participacionEmpresaFamiliar := by
  unfold totalExenciones
  exact Nat.add_le_add hv he

/-- [LIP 3] [LIP 4] Los bienes computables no exceden del patrimonio bruto. -/
theorem bienesComputables_noExcedenElPatrimonioBruto (e : Escenario) (c : Criterios) :
    bienesComputables e c ≤ patrimonioBruto e := by
  unfold bienesComputables restarTruncado
  exact Nat.sub_le _ _

/-- [LIP 25.Uno] La base imponible no excede de los bienes computables. -/
theorem baseImponible_noExcedeLosBienesComputables (e : Escenario) (c : Criterios) :
    baseImponible e c ≤ bienesComputables e c := by
  unfold baseImponible restarTruncado
  exact Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-- [LIP 9.Dos] [ITSGF 3.Ocho] La base imponible del flujo es exactamente la que calcula el módulo del
ITSGF sobre los bienes, exenciones, cargas y deudas del escenario: los dos impuestos no pueden
discrepar sobre el patrimonio neto. -/
theorem laBaseImponibleDelFlujoEsLaDelITSGF (e : Escenario) (c : Criterios) :
    baseImponible e c =
      GrandesFortunas.baseImponible .personal (patrimonioDelSujeto e c) := by
  unfold baseImponible bienesComputables patrimonioDelSujeto
  simp [GrandesFortunas.baseImponible, GrandesFortunas.bienesComputables, restarTruncado]

/-- [LIP 28.Dos] El mínimo exento del escenario es el del art. 28 para el sujeto por obligación
personal residente en España: el autonómico si existe y, si no, los 700.000 €. -/
theorem elMinimoExentoEsElDelArt28 (e : Escenario) :
    minimoExento e =
      ImpuestoPatrimonio.minimoExentoAplicable ImpuestoPatrimonio.Obligacion.personal true
        e.minimoExentoAutonomico := by
  unfold minimoExento ImpuestoPatrimonio.minimoExentoAplicable
  simp

/-- [LIP 28] La base liquidable es la base imponible minorada en el mínimo exento. -/
theorem baseLiquidable_eq (e : Escenario) (c : Criterios) :
    baseLiquidable e c = baseImponible e c - minimoExento e :=
  Int.toNat_sub _ _

/-- [LIP 28] La base liquidable no excede de la base imponible. -/
theorem laBaseLiquidableNoExcedeLaBaseImponible (e : Escenario) (c : Criterios) :
    baseLiquidable e c ≤ baseImponible e c := by
  rw [baseLiquidable_eq]
  exact Nat.sub_le _ _

/-- [LIP 28] Un patrimonio neto que no supera el mínimo exento no deja base liquidable. -/
theorem baseLiquidableNulaSiNoSuperaElMinimo (e : Escenario) (c : Criterios)
    (h : baseImponible e c ≤ minimoExento e) : baseLiquidable e c = 0 := by
  rw [baseLiquidable_eq]
  exact Nat.sub_eq_zero_of_le h

/-- [LIP 30] La cuota íntegra del escenario es la que resulta de su escala sobre su base
liquidable. -/
theorem laCuotaIntegraEsLaDeLaEscala (e : Escenario) (c : Criterios) :
    cuotaIntegra e c = aplicarTarifa (escala e) (baseLiquidable e c) :=
  rfl

/-- [LIP 31.Uno] [ITSGF 3.Doce.1] Los dos límites del 60 por 100 se miden sobre la misma base
imponible del IRPF: la general más la del ahorro sin la parte de ganancias de más de un año. -/
theorem losDosLimitesSeMidenSobreLaMismaBase (e : Escenario) (c : Criterios) :
    ImpuestoPatrimonio.limiteConjunto (datosDelLimite e c) =
      GrandesFortunas.limiteDeLaCuotaIntegra (datosDelITSGF e c).sumaDeBasesImponiblesDelIRPF := by
  unfold ImpuestoPatrimonio.limiteConjunto ImpuestoPatrimonio.baseComputableDelLimite
  unfold datosDelLimite datosDelITSGF GrandesFortunas.limiteDeLaCuotaIntegra
  rfl

/-- [ITSGF 3.Doce.1] El límite del ITSGF que el flujo declara es el 60 por 100 de las bases
imponibles del IRPF del escenario. -/
theorem elLimiteDelITSGFEsElSesentaPorCientoDeLasBases (e : Escenario) (c : Criterios) :
    GrandesFortunas.limiteDeLaCuotaIntegra (datosDelITSGF e c).sumaDeBasesImponiblesDelIRPF =
      aplicarPorcentaje
        (e.baseImponibleGeneralDelIRPF +
          (e.baseImponibleDelAhorroDelIRPF - e.parteDeLaBaseDelAhorroConMasDeUnAnio)) 60 :=
  rfl

/-- [LIP 31.Uno.c] La reducción del límite no excede del 80 por 100 de la cuota del patrimonio. -/
theorem laReduccionNoExcedeElOchentaDeLaCuota (e : Escenario) (c : Criterios) :
    reduccionPorLimite e c ≤
      aplicarPorcentaje
        (ImpuestoPatrimonio.cuotaDelPatrimonioComputable (datosDelLimite e c)
          c.delPatrimonio) 80 :=
  ImpuestoPatrimonio.reduccion_noExcedeDelOchenta _ _

/-- [LIP 31.Uno] La cuota tras el límite no excede de la cuota sobre la que se mide el límite. -/
theorem cuotaTrasElLimite_noExcedeLaCuotaComputable (e : Escenario) (c : Criterios) :
    cuotaTrasElLimite e c ≤
      ImpuestoPatrimonio.cuotaDelPatrimonioComputable (datosDelLimite e c) c.delPatrimonio := by
  unfold cuotaTrasElLimite ImpuestoPatrimonio.cuotaTrasElLimite
  exact Nat.sub_le _ _

/-- [LIP 31.Uno.c] [LIP 32.1] [LIP 33.Uno] Cuota del patrimonio tras la bonificación de Ceuta y
Melilla, que no excede de la que queda tras el límite. -/
theorem cuotaTrasLaBonificacion_noExcedeLaCuotaTrasElLimite (e : Escenario) (c : Criterios) :
    cuotaTrasLaBonificacion e c ≤ cuotaTrasElLimite e c := by
  unfold cuotaTrasLaBonificacion cuotaTrasLaDeduccionExtranjera restarTruncado
  exact Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-- [LIP 31.Uno.c] [LIP 32.1] [LIP 33.Uno] La cuota a ingresar del patrimonio no excede de la cuota
resultante del límite: las deducciones y bonificaciones posteriores sólo la reducen. -/
theorem laCuotaAIngresarNoExcedeLaCuotaTrasElLimite (e : Escenario) (c : Criterios) :
    cuotaAIngresar e c ≤ cuotaTrasElLimite e c := by
  refine Nat.le_trans ?_ (cuotaTrasLaBonificacion_noExcedeLaCuotaTrasElLimite e c)
  unfold cuotaAIngresar ImpuestoPatrimonio.cuotaTrasLasDeducciones
  exact Nat.sub_le _ _

/-- [LIP 31.Uno.c] La cuota a ingresar del patrimonio no excede de la cuota íntegra con la lectura
adoptada del límite. -/
theorem laCuotaAIngresarNoExcedeLaCuotaIntegra (e : Escenario) (c : Criterios)
    (hlectura : c.delPatrimonio.limiteSobreLaCuotaIntegra = true) :
    cuotaAIngresar e c ≤ cuotaIntegra e c := by
  refine Nat.le_trans (laCuotaAIngresarNoExcedeLaCuotaTrasElLimite e c) ?_
  refine Nat.le_trans (cuotaTrasElLimite_noExcedeLaCuotaComputable e c) ?_
  unfold ImpuestoPatrimonio.cuotaDelPatrimonioComputable
  rw [hlectura]
  simp only [ite_true]
  exact Nat.le_refl _

/-- [LIP 33.Uno] La parte proporcional de la cuota que corresponde a los bienes de Ceuta y Melilla es
la misma que calcula el art. 3.Catorce del ITSGF, que remite a este precepto. -/
theorem laParteProporcionalCoincideConLaDelITSGF (cuota bienes total : Centimos) :
    parteProporcionalDeLaCuota cuota bienes total =
      GrandesFortunas.parteProporcionalDeLaCuota cuota bienes total :=
  rfl

/-- [LIP 33.Uno] La bonificación de Ceuta y Melilla es nula cuando el sujeto no reside en las
ciudades y no es titular de valores de sociedad domiciliada allí ni de establecimiento permanente en
ellas, aunque tenga bienes situados en su territorio. -/
theorem noResidenteSinSupuestos_noBonifica (e : Escenario) (c : Criterios)
    (hresidencia : e.residenteEnCeutaYMelilla = false)
    (hvalores : e.valoresDeSociedadCeuti = false)
    (hestablecimiento : e.establecimientoPermanenteCeuti = false) : bonificacion e c = 0 := by
  unfold bonificacion ImpuestoPatrimonio.aplicaLaBonificacionDeCeutaYMelilla
  rw [hresidencia, hvalores, hestablecimiento]
  simp

/-- [LIP 32.3] Una Comunidad Autónoma que bonifica el 100 por 100 de la cuota deja la cuota a ingresar
del patrimonio en cero. -/
theorem laBonificacionAutonomicaTotalDejaLaCuotaEnCero (e : Escenario) (c : Criterios)
    (h : e.bonificaTodoElImpuesto = true) : cuotaAIngresar e c = 0 := by
  unfold cuotaAIngresar deducciones
  rw [h]
  simp only [ite_true]
  unfold ImpuestoPatrimonio.cuotaTrasLasDeducciones
  exact Nat.sub_eq_zero_of_le (Nat.le_add_left _ _)

/-- [ITSGF 3.Quince] La cuota a ingresar del ITSGF no excede de la cuota que le queda tras el límite
del art. 3.Doce.1: la deducción de la cuota del patrimonio y las demás sólo la reducen. -/
theorem elITSGFNoExcedeSuCuotaTrasElLimite (e : Escenario) (c : Criterios) :
    cuotaAIngresarITSGF e c ≤ cuotaTrasElLimiteITSGF e c := by
  unfold cuotaAIngresarITSGF cuotaTrasElLimiteITSGF GrandesFortunas.cuotaAIngresarDe
  unfold GrandesFortunas.cuotaAIngresar restarTruncado
  exact Nat.le_trans (Nat.sub_le _ _) (Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _))

/-- [ITSGF 3.Tres] El ITSGF no se devenga cuando el patrimonio que se compara con el umbral no supera
los 3.000.000 €. -/
theorem sinHechoImponibleSiElPatrimonioNoSuperaElUmbral (e : Escenario) (c : Criterios)
    (h : GrandesFortunas.patrimonioParaElUmbral .personal (patrimonioDelSujeto e c) ≤
      (GrandesFortunas.umbralDelImpuesto : Int)) :
    hechoImponibleITSGF e c = false := by
  unfold hechoImponibleITSGF
  rw [decide_eq_false_iff_not]
  exact GrandesFortunas.noHechoImponibleSiNoSuperaElUmbral _ _ h

/-- [ITSGF 3.Quince] Sin deducción por impuestos extranjeros, sin bonificación de Ceuta y Melilla y
sin cuota del patrimonio que deducir, la cuota a ingresar del ITSGF es su cuota tras el límite. -/
theorem cuotaAIngresar_sinDeducciones (cuota : Centimos) :
    GrandesFortunas.cuotaAIngresar cuota 0 0 0 = cuota := by
  unfold GrandesFortunas.cuotaAIngresar restarTruncado
  simp only [Nat.sub_zero]

/-- [ITSGF 3.Quince] Sin deducción por impuestos extranjeros ni bonificación de Ceuta y Melilla, y con
la cuota del patrimonio bonificada al 100 por 100, el ITSGF se paga íntegro: lo que el patrimonio
deja de ingresar no se pierde. -/
theorem elITSGFSePagaIntegroSiElPatrimonioSeBonifica (e : Escenario) (c : Criterios)
    (hbonifica : e.bonificaTodoElImpuesto = true)
    (hdeduccion : deduccionExtranjeraITSGF e c = 0)
    (hbonificacionCeuta : bonificacionITSGF e c = 0) :
    cuotaAIngresarITSGF e c = cuotaTrasElLimiteITSGF e c := by
  have hpatrimonio : cuotaAIngresar e c = 0 :=
    laBonificacionAutonomicaTotalDejaLaCuotaEnCero e c hbonifica
  have hd : GrandesFortunas.deduccionExtranjeraDe (datosDelITSGF e c) = 0 := hdeduccion
  have hb : GrandesFortunas.bonificacionDe c.delITSGF (datosDelITSGF e c) = 0 := hbonificacionCeuta
  have hs : (datosDelITSGF e c).cuotaDelPatrimonioSatisfecha = 0 := by
    rw [show (datosDelITSGF e c).cuotaDelPatrimonioSatisfecha = cuotaAIngresar e c from rfl,
      hpatrimonio]
  rw [cuotaAIngresarITSGF, GrandesFortunas.cuotaAIngresarDe]
  rw [hd, hb, hs]
  rw [cuotaAIngresar_sinDeducciones]
  rfl
