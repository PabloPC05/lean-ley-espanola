import LeyEspanola.IRNR.Tipos
import LeyEspanola.IRNR.NoResidentes

/-!
# Flujos completos del IRNR: la renta del no residente de extremo a extremo

Este módulo no formaliza preceptos nuevos. Compone, en escenarios de extremo a extremo, las
definiciones que `LeyEspanola/IRNR/` declara, para comprobar que la conjunción no esconde
contradicciones: que un paso cuya salida alimenta al siguiente no se da por cumplido en un módulo y
en el otro no. `ReglamentoIRNR` queda fuera: su retención del 3 por ciento repite la del art. 25.2
del TRLIRNR, que es la que este flujo usa.

La cadena que recorren todos los escenarios es siempre la misma:

1. **Residencia y establecimiento permanente** ([TRLIRNR 5], [TRLIRNR 6], [TRLIRNR 13.1.a],
   [TRLIRNR 15.1]): el sujeto es contribuyente y los datos del lugar de trabajo deciden la forma de
   sujeción (`formaDeSujecion`), que separa el capítulo III del capítulo IV.
2. **Exención** ([TRLIRNR 14]): la renta exenta no entra en la base (`baseImponibleDelFlujo`). La
   exención se apoya unas veces en la residencia en otro Estado miembro de la Unión Europea o del
   Espacio Económico Europeo con intercambio —letras c), h), k) y l)— y otras en el convenio para
   evitar la doble imposición con cláusula de intercambio —letra i)—.
3. **Base imponible** ([TRLIRNR 24]): el importe íntegro de la regla general, los tres gastos del
   apartado 2, las reglas del reaseguro, de la ganancia patrimonial y de la renta imputada, más la
   deducción de gastos del apartado 6 para los residentes en otro Estado miembro de la Unión
   Europea o del Espacio Económico Europeo con efectivo intercambio de información.
4. **Tipo** ([TRLIRNR 25.1]): el 19 por ciento de esos residentes, el 24 por ciento general, las
   letras del reaseguro, de la navegación, de los dividendos, del trabajo de temporada y de las
   misiones diplomáticas, la escala de pensiones de la letra b) y la remisión al convenio de la
   letra c).
5. **Retención del 3 por ciento** ([TRLIRNR 25.2]): el adquirente retiene sobre la contraprestación
   acordada, no sobre la base, y sólo si el transmitente actúa sin establecimiento permanente.
6. **Cuota líquida y cuota diferencial** ([TRLIRNR 26] y, para el establecimiento permanente,
   [TRLIRNR 19.4], [TRLIRNR 19.5] y [TRLIRNR 19.6]): las dos únicas deducciones del art. 26 y el
   saldo con signo.

Los escenarios son ocho y se declaran como `def` para que las variantes se obtengan con
`{ … with … }` de un solo campo, y cada uno se comprueba con `example … := by decide`. La última
sección, «Integración entre flujos», encadena unos con otros y con las definiciones de los módulos.

## Desajustes del modelo y lagunas encontrados

Desajuste del modelo: el Estado de residencia del contribuyente entra dos veces, como
`DatosBaseSinEP.estado` y como `DatosTipoDeGravamen.estado`, y nada obliga a que coincidan. El
art. 24.6 hace depender la deducción de gastos de la residencia y el art. 25.1.a) hace depender el
tipo de la misma residencia, de modo que un escenario puede deducir gastos como residente en la
Unión Europea y tributar al 24 por ciento como residente en un tercer Estado, o el contrario. Este
módulo no toca el módulo de origen: el flujo declara `Flujo.residenciaCoherente`, que compara las
dos copias, y lo comprueba en todos los escenarios.
Caso: el arrendamiento del escenario 2 con `tipo.estado := { zona := .tercerEstado }` da la base
del 24.6 (48.000 euros) y la cuota del 24 por ciento (11.520 euros), que no corresponde a ninguno de
los dos regímenes.
Fuente: TRLIRNR arts. 24.6 y 25.1.a) (BOE-A-2004-4527).

Desajuste del modelo: `DatosExencion.sinEstablecimientoPermanente` es un dato independiente de
`DatosEP`. La letra c) del art. 14.1 exige obtener la renta sin mediación de establecimiento
permanente, pero el módulo del art. 14 no ve los datos del art. 13.1.a). El flujo declara
`Flujo.exencionCoherente`, que ata la exención a la forma de sujeción, en vez de corregir el módulo.
Caso: una sucursal del escenario 7 con la exención de intereses del art. 14.1.c) marcada como
obtenida sin establecimiento permanente quedaría exenta y, sin embargo, tributa por el capítulo III.
Fuente: TRLIRNR arts. 14.1.c) y 15.1.

Desajuste del modelo: `cuotaLiquidaSinEP` trunca en cero y pierde el exceso de los pagos a cuenta.
Para el establecimiento permanente el art. 19.6 devuelve de oficio ese exceso, pero para las rentas
sin establecimiento permanente el TRLIRNR no fija la consecuencia y el módulo del art. 26 tampoco.
El flujo conserva el saldo con signo en `LiquidacionSinEP.cuotaDiferencial` y su destino explícito
en `LiquidacionSinEP.resultado`, sin decidir por su cuenta cuál es la norma de devolución.
Caso: 1.000 euros de cuota, 800 de donativos y 400 de retenciones dan una cuota líquida de cero y,
sin embargo, 200 euros a devolver: la información del exceso sólo sobrevive en el saldo con signo.
Fuente: TRLIRNR arts. 19.6 y 26.

Interpretación: la base del art. 24 es un saldo y el tipo del art. 25 se aplica sobre céntimos no
negativos. El flujo trunca con `partePositiva`, que es la única lectura posible de una ganancia
patrimonial negativa: la pérdida del art. 24.4 no genera cuota ni se compensa, porque el art. 15.1
prohíbe compensar rentas sin establecimiento permanente.
Caso: una venta con 100.000 euros de valor de adquisición y 80.000 de transmisión da base cero y
cuota cero, no una cuota negativa de 3.800 euros.
Fuente: TRLIRNR arts. 15.1, 24.4 y 25.1.

Interpretación: para un residente en la Unión Europea o en el Espacio Económico Europeo que presta
servicios, el modelo acumula los tres gastos del art. 24.2 y los del art. 24.6, porque el apartado 6
no excluye los del apartado 2. Ningún escenario de este módulo pone el mismo gasto en los dos
campos; si se hiciera, la deducción se duplicaría.
Caso: los 200.000 euros de ingresos, 60.000 de personal, 20.000 de materiales y 5.000 de suministros
del escenario 4 dan 115.000 euros de base y, si el perceptor fuera residente en la Unión Europea y
acreditara además 60.000 euros de gastos del IRPF, 55.000.
Fuente: TRLIRNR arts. 24.2 y 24.6.

Laguna: cuando el convenio fija la regla, el art. 25.1.c) no da tipo y el módulo devuelve `none` en
`tipoDeGravamen`. El flujo no puede aplicar el límite del tratado —que no está formalizado en este
repositorio— y deja la cuota en cero, que es lo que vale `cuotaSinEstablecimientoPermanente` sin
tipo. No es una exención y no debería leerse como tal.
Caso: 40.000 euros de rendimientos del trabajo de una misión diplomática con norma específica de
convenio dan cuota cero, cuando el convenio probablemente fija un tipo.
Fuente: TRLIRNR art. 25.1.c) y el art. 4, que hace prevalecer el tratado.

Laguna: `Criterios` no deriva `Repr` ni `DecidableEq`, de modo que no puede ser campo de una
estructura con `deriving` ni compararse en un escenario. Este módulo lo pasa como argumento con
valor por defecto y no lo guarda en `Flujo`.
Caso: `Flujo` deriva `Repr` y `DecidableEq` porque no contiene `Criterios`.
Fuente: `LeyEspanola/IRNR/NoResidentes.lean`, definición de `Criterios`.
-/

namespace LeyEspanola.IRNR.FlujosIRNR

open LeyEspanola.IRNR
open LeyEspanola.IRNR.NoResidentes

/-! ## Paso 1: de la residencia a la forma de sujeción (arts. 5, 6, 13.1.a y 15.1) -/

/-- [TRLIRNR 13.1.a] [TRLIRNR 15.1] Forma de sujeción que resulta de los datos del establecimiento
permanente: con establecimiento permanente se aplica el capítulo III y, sin él, el capítulo IV. -/
def formaDeSujecion (d : DatosEP) : FormaDeSujecion :=
  if operaMedianteEstablecimientoPermanente d then .medianteEP else .sinEP

example : formaDeSujecion { instalacionesDeFormaContinuadaOHabitual := true, lugar := .sucursal } =
    FormaDeSujecion.medianteEP := by decide
example : formaDeSujecion { agenteAutorizadoParaContratarConHabitualidad := true } =
    FormaDeSujecion.medianteEP := by decide
example : formaDeSujecion
      { instalacionesDeFormaContinuadaOHabitual := true,
        lugar := .obraDeConstruccionInstalacionOMontaje, duracionDeLaObraEnMeses := 6 } =
      FormaDeSujecion.sinEP := by decide
example : formaDeSujecion {} = FormaDeSujecion.sinEP := by decide

/-- [TRLIRNR 15.1] La forma de sujeción no admite término medio: el contribuyente tributa por el
capítulo III o por el capítulo IV, nunca por los dos. -/
theorem la_forma_de_sujecion_es_excluyente (d : DatosEP) :
    formaDeSujecion d = FormaDeSujecion.medianteEP ∨
      formaDeSujecion d = FormaDeSujecion.sinEP := by
  unfold formaDeSujecion
  split <;> simp

/-! ## Paso 2: la exención antes que la base (art. 14) -/

/-- [TRLIRNR 14] [TRLIRNR 24] Base imponible del flujo: la renta exenta no entra en la base y la
base negativa se trunca a cero, porque el tipo del art. 25 se aplica sobre céntimos no negativos. -/
def baseImponibleDelFlujo (d : DatosExencion) (b : DatosBaseSinEP) : Centimos :=
  if exenta d then 0 else partePositiva (baseImponibleConDeduccionDeGastos b)

/-! ## Paso 3: la cuota del capítulo IV (arts. 24 y 25) -/

/-- [TRLIRNR 25.1] Cuota íntegra del flujo: el tipo que corresponda, aplicado a la base del flujo.
Devuelve cero cuando la letra c) remite al convenio y ninguna otra regla fija la cuota. -/
def cuotaIntegraDelFlujo (d : DatosExencion) (b : DatosBaseSinEP) (t : DatosTipoDeGravamen)
    (c : Criterios := {}) : Centimos :=
  cuotaSinEstablecimientoPermanente t (baseImponibleDelFlujo d b) c

/-! ## Paso 4: la retención del adquirente (art. 25.2) -/

/-- [TRLIRNR 25.2] Retención o ingreso a cuenta del adquirente en la transmisión del inmueble que
forma parte del flujo. La retención se calcula sobre la contraprestación acordada y sólo procede
cuando el transmitente actúa sin establecimiento permanente: con establecimiento permanente la renta
se determina por los arts. 18 y 19 y el adquirente no practica pago a cuenta. -/
def retencionDelInmueble (d : DatosEP) (contraprestacionAcordada : Centimos)
    (esAportacionAUnAumentoDeCapitalDeSociedadResidente : Bool) : Centimos :=
  retencionPorTransmisionDeInmueble contraprestacionAcordada
    esAportacionAUnAumentoDeCapitalDeSociedadResidente
    (formaDeSujecion d == FormaDeSujecion.sinEP)

example : retencionDelInmueble {} (euros 300000) false = euros 9000 := by decide
example : retencionDelInmueble {} (euros 300000) true = 0 := by decide
example : retencionDelInmueble
      { instalacionesDeFormaContinuadaOHabitual := true, lugar := .sucursal }
      (euros 300000) false = 0 := by decide

/-! ## Paso 5: la cuota líquida y la cuota diferencial (art. 26) -/

/-- [TRLIRNR 26] Cuota diferencial con signo: la cuota del art. 25 menos los donativos y las
retenciones e ingresos a cuenta, las dos únicas deducciones que el art. 26 admite. -/
def cuotaDiferencialDelFlujo (cuota pagosACuenta : Centimos) : Saldo :=
  (cuota : Saldo) - (pagosACuenta : Saldo)

/-- [TRLIRNR 26] Destino del saldo del art. 26: importe a ingresar cuando la cuota supera los pagos,
importe a devolver cuando los pagos la superan y liquidación sin cuota cuando coinciden. -/
inductive Resultado where
  /-- Cuota a ingresar. -/
  | aIngresar (importe : Centimos)
  /-- Saldo a favor del contribuyente. -/
  | aDevolver (importe : Centimos)
  /-- Pagos a cuenta y cuota iguales: ni ingreso ni devolución. -/
  | sinCuota
  deriving Repr, DecidableEq

/-- Saldo con signo que el resultado representa, en la convención de `cuotaDiferencialDelFlujo`:
negativo si hay saldo a favor del contribuyente. -/
def Resultado.saldo : Resultado → Saldo
  | .aIngresar i => (i : Saldo)
  | .aDevolver i => -((i : Saldo))
  | .sinCuota => 0

/-- Importe que se ingresa o se devuelve; cero en el resultado sin cuota. -/
def Resultado.importe : Resultado → Centimos
  | .aIngresar i => i
  | .aDevolver i => i
  | .sinCuota => 0

/-- [TRLIRNR 26] Clasificación del saldo del art. 26 a partir de la cuota y de los pagos a cuenta. -/
def resultadoDeLaLiquidacion (cuota pagosACuenta : Centimos) : Resultado :=
  if cuota > pagosACuenta then .aIngresar (cuota - pagosACuenta)
  else if pagosACuenta > cuota then .aDevolver (pagosACuenta - cuota)
  else .sinCuota

example : resultadoDeLaLiquidacion (euros 19000) (euros 9000) = .aIngresar (euros 10000) := by
  decide
example : resultadoDeLaLiquidacion (euros 1000) (euros 1200) = .aDevolver (euros 200) := by decide
example : resultadoDeLaLiquidacion (euros 1000) (euros 1000) = .sinCuota := by decide
example : (resultadoDeLaLiquidacion (euros 19000) (euros 9000)).importe = euros 10000 := by decide

/-! ## La liquidación sin establecimiento permanente -/

/-- Resultado de la cadena del capítulo IV: base del art. 24, tipo del art. 25, cuota íntegra,
cuota líquida del art. 26, cuota diferencial con signo y destino del saldo. -/
structure LiquidacionSinEP where
  /-- Base imponible del art. 24, ya truncada a cero y con la exención aplicada. -/
  base : Centimos
  /-- Tipo del art. 25.1; `none` cuando la ley no fija un tipo único (pensiones y letra c) con
  convenio). -/
  tipo : Option PuntosBasicos
  /-- Cuota íntegra del art. 25.1. -/
  cuotaIntegra : Centimos
  /-- Cuota líquida del art. 26, truncada a cero. -/
  cuotaLiquida : Centimos
  /-- Cuota diferencial con signo del art. 26. -/
  cuotaDiferencial : Saldo
  /-- Destino del saldo del art. 26. -/
  resultado : Resultado
  deriving Repr, DecidableEq

/-- [TRLIRNR 24] [TRLIRNR 25] [TRLIRNR 26] Liquidación completa de una renta obtenida sin
establecimiento permanente. -/
def liquidar (d : DatosExencion) (b : DatosBaseSinEP) (t : DatosTipoDeGravamen)
    (donativos retenciones : Centimos) (c : Criterios := {}) : LiquidacionSinEP :=
  let base := baseImponibleDelFlujo d b
  let cuota := cuotaIntegraDelFlujo d b t c
  let pagos := donativos + retenciones
  { base := base
    tipo := tipoDeGravamen t
    cuotaIntegra := cuota
    cuotaLiquida := cuotaLiquidaSinEP cuota donativos retenciones
    cuotaDiferencial := cuotaDiferencialDelFlujo cuota pagos
    resultado := resultadoDeLaLiquidacion cuota pagos }

/-! ## La liquidación con establecimiento permanente -/

/-- Resultado de la cadena del capítulo III: base del art. 17.2, tipo del art. 19.1, cuota líquida
del art. 19.4, cuota diferencial del art. 19.5 y destino del saldo. -/
structure LiquidacionConEP where
  /-- Base imponible del establecimiento permanente ([TRLIRNR 17.2]). -/
  base : Centimos
  /-- Tipo de gravamen del art. 19.1, que es el del Impuesto sobre Sociedades. -/
  tipo : PuntosBasicos
  /-- Cuota íntegra del art. 19.1. -/
  cuotaIntegra : Centimos
  /-- Cuota líquida del art. 19.4. -/
  cuotaLiquida : Centimos
  /-- Cuota diferencial del art. 19.5. -/
  cuotaDiferencial : Saldo
  /-- Destino del saldo. -/
  resultado : Resultado
  deriving Repr, DecidableEq

/-- [TRLIRNR 19.1] [TRLIRNR 19.4] [TRLIRNR 19.5] Liquidación completa de la renta de un
establecimiento permanente. -/
def liquidarConEstablecimientoPermanente (rentaDelEstablecimiento : Saldo)
    (tipoDelImpuestoSobreSociedades : PuntosBasicos) (bonificaciones deducciones retenciones
    ingresosACuenta pagosFraccionados : Centimos) : LiquidacionConEP :=
  let base := baseImponiblePorEstablecimiento rentaDelEstablecimiento
  let cuota := cuotaIntegraDelEP base tipoDelImpuestoSobreSociedades
  let liquida := cuotaLiquidaDelEP cuota bonificaciones deducciones
  { base := base
    tipo := tipoDeGravamenDelEP tipoDelImpuestoSobreSociedades
    cuotaIntegra := cuota
    cuotaLiquida := liquida
    cuotaDiferencial := cuotaDiferencialDelEP liquida retenciones ingresosACuenta pagosFraccionados
    resultado :=
      resultadoDeLaLiquidacion liquida (retenciones + ingresosACuenta + pagosFraccionados) }

/-! ## El flujo: los datos del contribuyente encadenados -/

/-- Datos del contribuyente en el orden en que la ley los necesita: el sujeto del art. 5, los datos
del establecimiento permanente del art. 13.1.a), la exención del art. 14, la base del art. 24 y el
tipo del art. 25, más los pagos a cuenta del art. 26. -/
structure Flujo where
  /-- Sujeto del art. 5. -/
  sujeto : Sujeto := {}
  /-- Datos del establecimiento permanente del art. 13.1.a). -/
  ep : DatosEP := {}
  /-- Requisitos de la exención del art. 14. -/
  exencion : DatosExencion := {}
  /-- Datos de la base imponible del art. 24. -/
  base : DatosBaseSinEP := {}
  /-- Datos del tipo de gravamen del art. 25.1. -/
  tipo : DatosTipoDeGravamen := {}
  /-- Donativos deducibles del art. 26.a). -/
  donativos : Centimos := 0
  /-- Retenciones e ingresos a cuenta del art. 26.b), incluida la del art. 25.2. -/
  retenciones : Centimos := 0
  deriving Repr, DecidableEq

/-- [TRLIRNR 15.1] Forma de sujeción del flujo. -/
def Flujo.formaDeSujecion (f : Flujo) : FormaDeSujecion :=
  LeyEspanola.IRNR.FlujosIRNR.formaDeSujecion f.ep

/-- [TRLIRNR 24] [TRLIRNR 25] [TRLIRNR 26] Liquidación del flujo por las reglas del capítulo IV. -/
def Flujo.liquidacion (f : Flujo) (c : Criterios := {}) : LiquidacionSinEP :=
  liquidar f.exencion f.base f.tipo f.donativos f.retenciones c

/-- [TRLIRNR 24.6] [TRLIRNR 25.1.a)] El Estado de residencia entra dos veces en el modelo, en la
base y en el tipo; el flujo comprueba que las dos copias coinciden. -/
def Flujo.residenciaCoherente (f : Flujo) : Bool :=
  f.base.estado == f.tipo.estado

/-- [TRLIRNR 14.1.c)] La exención que exige obtener la renta sin establecimiento permanente no
puede convivir con la forma de sujeción del capítulo III. -/
def Flujo.exencionCoherente (f : Flujo) : Bool :=
  f.exencion.sinEstablecimientoPermanente ==
    (f.formaDeSujecion == FormaDeSujecion.sinEP)

/-- [TRLIRNR 5] El flujo sólo arranca si el sujeto es contribuyente: un residente en España no
llega a la liquidación por este impuesto. -/
def Flujo.procede (f : Flujo) : Bool := esContribuyenteBool f.sujeto

/-- Datos de la liquidación del capítulo III que el flujo no puede deducir de los del capítulo IV. -/
structure DatosLiquidacionEP where
  /-- Renta imputable al establecimiento permanente ([TRLIRNR 16]). -/
  rentaDelEstablecimiento : Saldo := 0
  /-- Tipo general del Impuesto sobre Sociedades ([TRLIRNR 19.1]). -/
  tipoDelImpuestoSobreSociedades : PuntosBasicos := 2500
  /-- Bonificaciones del art. 19.4. -/
  bonificaciones : Centimos := 0
  /-- Deducciones del art. 19.4. -/
  deducciones : Centimos := 0
  /-- Ingresos a cuenta del art. 19.5. -/
  ingresosACuenta : Centimos := 0
  /-- Pagos fraccionados del art. 19.5. -/
  pagosFraccionados : Centimos := 0
  deriving Repr, DecidableEq

/-- [TRLIRNR 15.1] La liquidación del contribuyente según su forma de sujeción: una sola de las dos,
nunca la suma. -/
inductive LiquidacionDelContribuyente where
  /-- Liquidación del capítulo IV. -/
  | sinEstablecimientoPermanente (l : LiquidacionSinEP)
  /-- Liquidación del capítulo III. -/
  | conEstablecimientoPermanente (l : LiquidacionConEP)
  deriving Repr, DecidableEq

/-- [TRLIRNR 15.1] La forma de sujeción decide las reglas de la liquidación. -/
def Flujo.liquidacionSegunFormaDeSujecion (f : Flujo) (e : DatosLiquidacionEP)
    (c : Criterios := {}) : LiquidacionDelContribuyente :=
  match f.formaDeSujecion with
  | .sinEP => .sinEstablecimientoPermanente (f.liquidacion c)
  | .medianteEP =>
    .conEstablecimientoPermanente
      (liquidarConEstablecimientoPermanente e.rentaDelEstablecimiento
        e.tipoDelImpuestoSobreSociedades e.bonificaciones e.deducciones f.retenciones
        e.ingresosACuenta e.pagosFraccionados)

/-! ## Escenarios de extremo a extremo -/

/-- Escenario 1: la matriz alemana cobra un dividendo de su filial española con todos los requisitos
del art. 14.1.h): el 5 por ciento del capital, mantenido el año anterior, sin liquidación de la
filial ([TRLIRNR 14.1.h]). -/
def escenarioMatrizFilialAlemana : Flujo where
  sujeto := { clase := .entidad }
  exencion := matrizFilialAlemanaCompleta
  base := { importeIntegro := euros 1000000, estado := { zona := .unionEuropea } }
  tipo := { estado := { zona := .unionEuropea } }

/-- Escenario 2: un arrendamiento de 60.000 euros a un residente en Francia que acredita 12.000 euros
de gastos del IRPF directamente relacionados ([TRLIRNR 24.6], [TRLIRNR 25.1.a)]). -/
def escenarioArrendamientoAFrancia : Flujo where
  sujeto := { clase := .personaFisica }
  exencion := { perceptorPersonaFisica := true }
  base :=
    { clase := .general
      importeIntegro := euros 60000
      perceptorPersonaFisica := true
      gastosDelIRPF := euros 12000
      gastosAcreditadosComoDirectamenteRelacionados := true
      estado := { zona := .unionEuropea } }
  tipo := { estado := { zona := .unionEuropea } }

/-- Escenario 3: el mismo arrendamiento del escenario 2, pero con el perceptor residente en un tercer
Estado: no hay deducción de gastos y el tipo es el general ([TRLIRNR 24.1], [TRLIRNR 25.1.a)]). -/
def escenarioArrendamientoATercerEstado : Flujo :=
  { escenarioArrendamientoAFrancia with
    base := { escenarioArrendamientoAFrancia.base with estado := { zona := .tercerEstado } }
    tipo := { estado := { zona := .tercerEstado } } }

/-- Escenario 4: una sociedad de un tercer Estado presta servicios de ingeniería en España sin
establecimiento permanente: sólo se deducen los tres gastos del art. 24.2 y el tipo es el 24 por
ciento ([TRLIRNR 24.2], [TRLIRNR 25.1.a)]). -/
def escenarioServiciosDeIngenieria : Flujo where
  sujeto := { clase := .entidad }
  base :=
    { clase := .serviciosYObras
      importeIntegro := euros 200000
      gastosDePersonal := euros 60000
      aprovisionamientoDeMateriales := euros 20000
      suministros := euros 5000
      otrosGastos := euros 15000
      estado := { zona := .tercerEstado } }
  tipo := { estado := { zona := .tercerEstado } }

/-- Escenario 5: un residente en Francia vende por 300.000 euros un inmueble que le costó 200.000: la
base es la ganancia del art. 24.4, el tipo el 19 por ciento del art. 25.1.a) y el adquirente retiene
el 3 por ciento de la contraprestación ([TRLIRNR 25.2]). -/
def escenarioVentaDeInmueble : Flujo where
  sujeto := { clase := .personaFisica }
  exencion := { perceptorPersonaFisica := true }
  base :=
    { clase := .gananciaPatrimonial
      valorDeTransmision := euros 300000
      valorDeAdquisicion := euros 200000
      estado := { zona := .unionEuropea } }
  tipo := { estado := { zona := .unionEuropea } }
  retenciones := retencionPorTransmisionDeInmueble (euros 300000) false true

/-- Escenario 6: un pensionista residente en Francia cobra 20.000 euros anuales de una pensión
generada por un empleo prestado en España: la letra b) del art. 25.1 no fija un tipo único y la
escala da 3.490 euros ([TRLIRNR 25.1.b)]). -/
def escenarioPensionFrancesa : Flujo where
  sujeto := { clase := .personaFisica }
  exencion := { perceptorPersonaFisica := true }
  base := { importeIntegro := euros 20000, estado := { zona := .unionEuropea } }
  tipo := { clase := .pension, estado := { zona := .unionEuropea } }

/-- Escenario 7: una sociedad de un tercer Estado opera en España mediante sucursal y obtiene 500.000
euros de renta imputable ([TRLIRNR 13.1.a], [TRLIRNR 17.2]). -/
def escenarioSucursal : Flujo where
  sujeto := { clase := .entidad }
  ep := { instalacionesDeFormaContinuadaOHabitual := true, lugar := .sucursal }
  retenciones := euros 115000

/-- Datos de la liquidación del escenario 7: tipo general del Impuesto sobre Sociedades del art.
19.1. -/
def datosDeLaSucursal : DatosLiquidacionEP where
  rentaDelEstablecimiento := euros 500000
  tipoDelImpuestoSobreSociedades := 2500

/-- Escenario 8: un residente en un tercer Estado con convenio para evitar la doble imposición y
cláusula de intercambio de información vende acciones en un mercado secundario oficial español: la
renta está exenta por el art. 14.1.i), que es una exención apoyada en el convenio y no en la
pertenencia a la Unión Europea ([TRLIRNR 14.1.i]). -/
def escenarioMercadoSecundarioConConvenio : Flujo where
  sujeto := { clase := .personaFisica }
  exencion :=
    { clase := .transmisionEnMercadoSecundarioOficial
      perceptorPersonaFisica := true
      enMercadoSecundarioOficialEspanol := true
      estado :=
        { zona := .tercerEstado, convenioDobleImposicion := true, clausulaDeIntercambio := true } }
  base :=
    { clase := .gananciaPatrimonial
      valorDeTransmision := euros 50000
      valorDeAdquisicion := euros 20000
      estado :=
        { zona := .tercerEstado, convenioDobleImposicion := true, clausulaDeIntercambio := true } }
  tipo :=
    { estado :=
        { zona := .tercerEstado, convenioDobleImposicion := true, clausulaDeIntercambio := true } }

example : escenarioMatrizFilialAlemana.liquidacion =
    { base := 0, tipo := some 1900, cuotaIntegra := 0, cuotaLiquida := 0, cuotaDiferencial := 0,
      resultado := .sinCuota } := by decide
example : escenarioArrendamientoAFrancia.liquidacion =
    { base := euros 48000, tipo := some 1900, cuotaIntegra := euros 9120,
      cuotaLiquida := euros 9120, cuotaDiferencial := (euros 9120 : Saldo),
      resultado := .aIngresar (euros 9120) } := by decide
example : escenarioArrendamientoATercerEstado.liquidacion =
    { base := euros 60000, tipo := some 2400, cuotaIntegra := euros 14400,
      cuotaLiquida := euros 14400, cuotaDiferencial := (euros 14400 : Saldo),
      resultado := .aIngresar (euros 14400) } := by decide
example : escenarioServiciosDeIngenieria.liquidacion =
    { base := euros 115000, tipo := some 2400, cuotaIntegra := euros 27600,
      cuotaLiquida := euros 27600, cuotaDiferencial := (euros 27600 : Saldo),
      resultado := .aIngresar (euros 27600) } := by decide
example : escenarioVentaDeInmueble.liquidacion =
    { base := euros 100000, tipo := some 1900, cuotaIntegra := euros 19000,
      cuotaLiquida := euros 10000, cuotaDiferencial := (euros 10000 : Saldo),
      resultado := .aIngresar (euros 10000) } := by decide
example : escenarioPensionFrancesa.liquidacion =
    { base := euros 20000, tipo := none, cuotaIntegra := euros 3490,
      cuotaLiquida := euros 3490, cuotaDiferencial := (euros 3490 : Saldo),
      resultado := .aIngresar (euros 3490) } := by decide
example : escenarioMercadoSecundarioConConvenio.liquidacion =
    { base := 0, tipo := some 2400, cuotaIntegra := 0, cuotaLiquida := 0,
      cuotaDiferencial := 0, resultado := .sinCuota } := by decide
example : escenarioSucursal.liquidacionSegunFormaDeSujecion datosDeLaSucursal =
    .conEstablecimientoPermanente
      { base := euros 500000, tipo := 2500, cuotaIntegra := euros 125000,
        cuotaLiquida := euros 125000, cuotaDiferencial := (euros 10000 : Saldo),
        resultado := .aIngresar (euros 10000) } := by
  unfold Flujo.liquidacionSegunFormaDeSujecion
  decide

/-! ## Integración entre flujos

Los escenarios anteriores comprueban cada cadena por separado. Esta sección los encadena: la
residencia de un escenario es la del otro, la base de uno se obtiene de la del otro y el saldo de la
liquidación se lee con las definiciones del módulo de origen. -/

/-- [TRLIRNR 14] La exención vacía la base: el importe del dividendo no se tiene en cuenta. -/
theorem la_exencion_anula_la_base (d : DatosExencion) (b : DatosBaseSinEP)
    (h : exenta d = true) : baseImponibleDelFlujo d b = 0 := by
  unfold baseImponibleDelFlujo
  rw [ite_eq_left h]

/-- [TRLIRNR 14] [TRLIRNR 25.1] La exención deja la cuota en la que corresponde a una base nula, con
independencia de la letra del art. 25 que se hubiera aplicado. -/
theorem la_exencion_anula_la_cuota (d : DatosExencion) (b : DatosBaseSinEP)
    (t : DatosTipoDeGravamen) (donativos retenciones : Centimos) (c : Criterios)
    (h : exenta d = true) :
    (liquidar d b t donativos retenciones c).cuotaIntegra =
      cuotaSinEstablecimientoPermanente t 0 c := by
  unfold liquidar cuotaIntegraDelFlujo
  rw [la_exencion_anula_la_base d b h]

/-- [TRLIRNR 26] La cuota líquida nunca supera la cuota íntegra: los donativos y las retenciones no
generan cuota negativa, y el exceso se pierde en la truncación. -/
theorem la_cuota_liquida_no_supera_la_integra (cuota donativos retenciones : Centimos) :
    cuotaLiquidaSinEP cuota donativos retenciones ≤ cuota :=
  Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-- [TRLIRNR 26] La cuota líquida es la cuota menos la suma de los donativos y las retenciones: las
dos restas truncadas del módulo son una sola resta. -/
theorem la_cuota_liquida_es_la_diferencia_con_los_pagos (cuota donativos retenciones : Centimos) :
    cuotaLiquidaSinEP cuota donativos retenciones = cuota - (donativos + retenciones) := by
  unfold cuotaLiquidaSinEP restarTruncado
  exact Nat.sub_sub cuota donativos retenciones

/-- [TRLIRNR 26] Con cuota superior a los pagos, el resultado es la diferencia a ingresar. -/
theorem el_resultado_a_ingresar (cuota pagos : Centimos) (h : pagos < cuota) :
    resultadoDeLaLiquidacion cuota pagos = .aIngresar (cuota - pagos) := by
  unfold resultadoDeLaLiquidacion
  rw [ite_eq_left h]

/-- [TRLIRNR 26] Con pagos superiores a la cuota, el resultado es la diferencia a devolver. -/
theorem el_resultado_a_devolver (cuota pagos : Centimos) (h : cuota < pagos) :
    resultadoDeLaLiquidacion cuota pagos = .aDevolver (pagos - cuota) := by
  unfold resultadoDeLaLiquidacion
  rw [ite_eq_right (Nat.not_lt.mpr (Nat.le_of_lt h)), ite_eq_left h]

/-- [TRLIRNR 26] Con cuota y pagos iguales, no hay ni ingreso ni devolución. -/
theorem el_resultado_sin_cuota (cuota pagos : Centimos) (h : cuota = pagos) :
    resultadoDeLaLiquidacion cuota pagos = .sinCuota := by
  unfold resultadoDeLaLiquidacion
  rw [h]
  rw [ite_eq_right (Nat.lt_irrefl pagos), ite_eq_right (Nat.lt_irrefl pagos)]

/-- [TRLIRNR 26] El saldo del resultado es la cuota diferencial: la clasificación reparte el mismo
saldo entre sus tres destinos sin inventar importes. -/
theorem el_saldo_del_resultado_es_la_cuota_diferencial (cuota pagos : Centimos) :
    (resultadoDeLaLiquidacion cuota pagos).saldo = cuotaDiferencialDelFlujo cuota pagos := by
  unfold cuotaDiferencialDelFlujo
  by_cases hlt : pagos < cuota
  · rw [el_resultado_a_ingresar cuota pagos hlt]
    show ((cuota - pagos : Centimos) : Saldo) = (cuota : Saldo) - (pagos : Saldo)
    rw [Int.natCast_sub (Nat.le_of_lt hlt)]
  · by_cases hgt : cuota < pagos
    · rw [el_resultado_a_devolver cuota pagos hgt]
      show -((pagos - cuota : Centimos) : Saldo) = (cuota : Saldo) - (pagos : Saldo)
      rw [Int.natCast_sub (Nat.le_of_lt hgt), Int.neg_sub]
    · have heq : cuota = pagos :=
        Nat.le_antisymm (Nat.le_of_not_lt hlt) (Nat.le_of_not_lt hgt)
      rw [el_resultado_sin_cuota cuota pagos heq]
      show (0 : Saldo) = (cuota : Saldo) - (pagos : Saldo)
      rw [heq, Int.sub_self]

/-- [TRLIRNR 26] [TRLIRNR 19.6] La devolución de oficio del establecimiento permanente es el saldo a
favor del art. 19.5 cambiado de signo: el contribuyente no puede quedarse con las dos lecturas. -/
theorem la_devolucion_de_oficio_es_el_saldo_a_favor (cuotaLiquida pagosACuenta : Centimos)
    (h : cuotaLiquida ≤ pagosACuenta) :
    ((aDevolverDeOficio pagosACuenta cuotaLiquida : Centimos) : Saldo) =
      -cuotaDiferencialDelEP cuotaLiquida 0 0 pagosACuenta := by
  unfold aDevolverDeOficio cuotaDiferencialDelEP restarTruncado
  rw [Int.natCast_sub h]
  rw [Int.neg_sub]
  simp

/-- [TRLIRNR 19.1] El tipo del establecimiento permanente es el del Impuesto sobre Sociedades, sin
que el art. 25.1 intervenga. -/
theorem el_tipo_del_establecimiento_permanente (t : PuntosBasicos) (base : Centimos) :
    cuotaIntegraDelEP base t = aplicarPuntosBasicos base t := by
  unfold cuotaIntegraDelEP tipoDeGravamenDelEP
  rfl

/-- [TRLIRNR 25.2] Sin establecimiento permanente, la retención del adquirente es el 3 por ciento de
la contraprestación acordada. -/
theorem la_retencion_del_inmueble_sin_ep (d : DatosEP) (contraprestacion : Centimos)
    (h : formaDeSujecion d = FormaDeSujecion.sinEP) :
    retencionDelInmueble d contraprestacion false =
      aplicarPuntosBasicos contraprestacion tipoDeRetencionPorTransmisionDeInmueble := by
  unfold retencionDelInmueble retencionPorTransmisionDeInmueble
  rw [h]
  rw [show (FormaDeSujecion.sinEP == FormaDeSujecion.sinEP) = true by decide]
  simp

/-- [TRLIRNR 25.2] Con establecimiento permanente el adquirente no practica la retención del 3 por
ciento. -/
theorem con_establecimiento_permanente_la_retencion_del_inmueble_es_cero (d : DatosEP)
    (contraprestacion : Centimos) (esAportacion : Bool)
    (h : formaDeSujecion d = FormaDeSujecion.medianteEP) :
    retencionDelInmueble d contraprestacion esAportacion = 0 := by
  unfold retencionDelInmueble retencionPorTransmisionDeInmueble
  rw [h]
  rw [show (FormaDeSujecion.medianteEP == FormaDeSujecion.sinEP) = false by decide]
  simp

/-- [TRLIRNR 25.2] La retención del adquirente nunca supera la contraprestación, ni siquiera cuando
el transmitente actúa sin establecimiento permanente. -/
theorem la_retencion_del_inmueble_no_supera_la_contraprestacion (d : DatosEP)
    (contraprestacion : Centimos) :
    retencionDelInmueble d contraprestacion false ≤ contraprestacion := by
  by_cases h : formaDeSujecion d = FormaDeSujecion.sinEP
  · rw [la_retencion_del_inmueble_sin_ep d contraprestacion h]
    exact aplicarPuntosBasicos_le_importe contraprestacion tipoDeRetencionPorTransmisionDeInmueble
      (by decide)
  · cases hh : formaDeSujecion d with
    | medianteEP =>
      rw [con_establecimiento_permanente_la_retencion_del_inmueble_es_cero d contraprestacion false hh]
      exact Nat.zero_le _
    | sinEP => exact absurd hh h

/-- [TRLIRNR 15.1] La forma de sujeción elige una sola liquidación: sin establecimiento permanente el
flujo no toca el tipo del Impuesto sobre Sociedades. -/
theorem el_flujo_sin_ep_va_por_el_capitulo_iv (f : Flujo) (e : DatosLiquidacionEP)
    (h : f.formaDeSujecion = FormaDeSujecion.sinEP) :
    f.liquidacionSegunFormaDeSujecion e = .sinEstablecimientoPermanente f.liquidacion := by
  unfold Flujo.liquidacionSegunFormaDeSujecion
  rw [h]

/-- [TRLIRNR 15.1] Con establecimiento permanente el flujo no pasa por la base ni por el tipo del
capítulo IV. -/
theorem el_flujo_con_ep_va_por_el_capitulo_iii (f : Flujo) (e : DatosLiquidacionEP)
    (h : f.formaDeSujecion = FormaDeSujecion.medianteEP) :
    f.liquidacionSegunFormaDeSujecion e =
      .conEstablecimientoPermanente
        (liquidarConEstablecimientoPermanente e.rentaDelEstablecimiento
          e.tipoDelImpuestoSobreSociedades e.bonificaciones e.deducciones f.retenciones
          e.ingresosACuenta e.pagosFraccionados) := by
  unfold Flujo.liquidacionSegunFormaDeSujecion
  rw [h]

/-- [TRLIRNR 5] Un residente en España no es contribuyente y el flujo no arranca, aunque obtenga
rentas en territorio español. -/
theorem el_residente_en_espana_no_entra_en_el_flujo (f : Flujo)
    (hr : f.sujeto.residenteEnEspana = true) (hp : f.sujeto.residentePorPresuncionLegal = false)
    (ha : f.sujeto.entidadAtribucionExtranjeraConPresencia = false) : f.procede = false := by
  obtain ⟨clase, residente, rentas, irpf, presuncion, atribucion⟩ := f.sujeto
  cases clase <;> simp_all [Flujo.procede, esContribuyenteBool]

/-- [TRLIRNR 14.1.c)] La exención del art. 14 no puede convivir con el capítulo III: el flujo con
establecimiento permanente y exención de renta obtenida sin él está mal formado. -/
theorem el_flujo_con_ep_no_aplica_la_exencion_sin_ep (f : Flujo)
    (h : f.formaDeSujecion = FormaDeSujecion.medianteEP)
    (he : f.exencion.sinEstablecimientoPermanente = true) : f.exencionCoherente = false := by
  unfold Flujo.exencionCoherente
  rw [he]
  rw [h]
  rw [show (FormaDeSujecion.medianteEP == FormaDeSujecion.sinEP) = false by decide]
  simp

/-- [TRLIRNR 24.6] [TRLIRNR 25.1.a)] Los siete escenarios declaran una sola vez la residencia: la
que usan la base y el tipo es la misma. -/
theorem los_escenarios_son_coherentes :
    escenarioMatrizFilialAlemana.residenciaCoherente = true ∧
      escenarioArrendamientoAFrancia.residenciaCoherente = true ∧
      escenarioArrendamientoATercerEstado.residenciaCoherente = true ∧
      escenarioServiciosDeIngenieria.residenciaCoherente = true ∧
      escenarioVentaDeInmueble.residenciaCoherente = true ∧
      escenarioPensionFrancesa.residenciaCoherente = true ∧
      escenarioSucursal.residenciaCoherente = true ∧
      escenarioMercadoSecundarioConConvenio.residenciaCoherente = true := by
  decide

/-- [TRLIRNR 14.1.c)] La exención y la forma de sujeción de los escenarios sin establecimiento
permanente concuerdan. -/
theorem las_exenciones_de_los_escenarios_concuerdan :
    escenarioMatrizFilialAlemana.exencionCoherente = true ∧
      escenarioArrendamientoAFrancia.exencionCoherente = true ∧
      escenarioServiciosDeIngenieria.exencionCoherente = true ∧
      escenarioVentaDeInmueble.exencionCoherente = true ∧
      escenarioMercadoSecundarioConConvenio.exencionCoherente = true := by
  decide

/-- [TRLIRNR 24.6] El residente en la Unión Europea deduce los 12.000 euros de gastos y el del
tercer Estado no: la misma renta da 48.000 o 60.000 euros de base. -/
theorem el_residente_ue_resta_los_gastos_y_el_del_tercer_estado_no :
    escenarioArrendamientoAFrancia.liquidacion.base = euros 48000 ∧
      escenarioArrendamientoATercerEstado.liquidacion.base = euros 60000 := by
  constructor <;> decide

/-- [TRLIRNR 25.1.a)] La diferencia de base y de tipo se acumula: el mismo arrendamiento tributa
9.120 euros si el perceptor reside en Francia y 14.400 si reside en un tercer Estado. -/
theorem el_residente_ue_paga_menos_que_el_del_tercer_estado :
    escenarioArrendamientoAFrancia.liquidacion.cuotaIntegra <
      escenarioArrendamientoATercerEstado.liquidacion.cuotaIntegra := by
  decide

/-- [TRLIRNR 24.2] [TRLIRNR 24.6] El gasto que el art. 24.2 no enumera no se deduce ni siquiera para
el residente en la Unión Europea: los 15.000 euros de otros gastos no bajan la base de los servicios,
pero los del art. 24.6 sí bajan la de la regla general. -/
theorem el_art242_solo_resta_los_tres_gastos :
    baseImponibleDelFlujo escenarioServiciosDeIngenieria.exencion
        { escenarioServiciosDeIngenieria.base with otrosGastos := euros 40000 } =
      euros 115000 := by
  decide

/-- [TRLIRNR 15.1] [TRLIRNR 24.4] Una ganancia patrimonial negativa no genera cuota: la pérdida no se
compensa con otras rentas porque el art. 15.1 lo prohíbe. -/
theorem la_perdida_patrimonial_no_genera_cuota :
    baseImponibleDelFlujo escenarioVentaDeInmueble.exencion
        { escenarioVentaDeInmueble.base with valorDeTransmision := euros 80000 } = 0 := by
  decide

/-- [TRLIRNR 25.2] [TRLIRNR 26.b)] La retención del adquirente entra como pago a cuenta en la cuota
diferencial: el vendedor ingresa 10.000 euros en lugar de los 19.000 de la cuota íntegra. -/
theorem la_retencion_del_adquirente_reduce_la_cuota_diferencial :
    escenarioVentaDeInmueble.retenciones = euros 9000 ∧
      escenarioVentaDeInmueble.liquidacion.cuotaDiferencial = (euros 10000 : Saldo) := by
  constructor <;> decide

/-- [TRLIRNR 24.4] [TRLIRNR 25.1.a)] [TRLIRNR 25.2] [TRLIRNR 26] El flujo del inmueble, de extremo a
extremo: 300.000 euros de transmisión menos 200.000 de adquisición dan 100.000 de base, el 19 por
ciento da 19.000 de cuota, la retención del 3 por ciento deja 10.000 a ingresar. -/
theorem el_flujo_del_inmueble_de_extremo_a_extremo :
    escenarioVentaDeInmueble.liquidacion =
      { base := euros 100000
        tipo := some 1900
        cuotaIntegra := euros 19000
        cuotaLiquida := euros 10000
        cuotaDiferencial := (euros 10000 : Saldo)
        resultado := .aIngresar (euros 10000) } := by
  decide

/-- [TRLIRNR 25.1.b)] La escala de pensiones se aplica aunque el perceptor resida en la Unión
Europea: 20.000 euros de pensión tributan 3.490, y sólo el criterio interpretativo contrario daría el
19 por ciento. -/
theorem la_pension_del_residente_ue_tributa_por_la_escala :
    escenarioPensionFrancesa.liquidacion.cuotaIntegra = euros 3490 ∧
      cuotaSinEstablecimientoPermanente escenarioPensionFrancesa.tipo (euros 20000)
          { tipoReducidoUEEnPensiones := true } = euros 3800 := by
  constructor <;> decide

/-- [TRLIRNR 19.1] [TRLIRNR 19.5] [TRLIRNR 19.6] El flujo del establecimiento permanente: 500.000
euros al tipo del Impuesto sobre Sociedades dan 125.000 de cuota, de los que ya se han pagado
115.000, y quedan 10.000 a ingresar. -/
theorem el_flujo_del_establecimiento_permanente :
    escenarioSucursal.liquidacionSegunFormaDeSujecion datosDeLaSucursal =
      .conEstablecimientoPermanente
        { base := euros 500000
          tipo := 2500
          cuotaIntegra := euros 125000
          cuotaLiquida := euros 125000
          cuotaDiferencial := (euros 10000 : Saldo)
          resultado := .aIngresar (euros 10000) } := by
  unfold Flujo.liquidacionSegunFormaDeSujecion
  decide

/-- [TRLIRNR 19.1] [TRLIRNR 25.1] El establecimiento permanente y las rentas sin él no comparten
tipo: el 25 por ciento de los 500.000 euros de la sucursal da más de lo que daría el 24 por ciento de
las rentas sin establecimiento permanente. -/
theorem el_tipo_del_ep_no_es_el_del_capitulo_iv :
    cuotaIntegraDelEP (euros 500000) 2500 >
      cuotaSinEstablecimientoPermanente { estado := { zona := .tercerEstado } } (euros 500000) := by
  decide

/-- [TRLIRNR 19.5] [TRLIRNR 19.6] Si los pagos a cuenta superan la cuota líquida, la devolución de
oficio y el saldo del art. 19.5 son el mismo importe con signos contrarios. -/
theorem el_ep_con_pagos_excesivos_tiene_devolucion :
    aDevolverDeOficio (euros 130000) (euros 125000) = euros 5000 ∧
      cuotaDiferencialDelEP (euros 125000) 0 0 (euros 130000) = (-(euros 5000) : Saldo) := by
  constructor <;> decide

/-- Desajuste del modelo: la residencia se declara dos veces y nadie las compara. La misma base del
art. 24.6 del escenario 2 con el tipo del tercer Estado da 11.520 euros, que no es ni la cuota del
régimen de la Unión Europea (9.120) ni la del tercer Estado sobre esa base (14.400 sobre 60.000). -/
theorem la_residencia_incoherente_cambia_el_tipo :
    (liquidar escenarioArrendamientoAFrancia.exencion escenarioArrendamientoAFrancia.base
        { escenarioArrendamientoAFrancia.tipo with estado := { zona := .tercerEstado } }
        0 0 {}).cuotaIntegra = euros 11520 := by
  decide

/-- [TRLIRNR 26] La cuota líquida trunca en cero y pierde el exceso de los pagos: 1.000 euros de
cuota, 800 de donativos y 400 de retenciones dan una cuota líquida nula y, sin embargo, 200 euros a
devolver. La información del exceso sólo sobrevive en el resultado. -/
theorem la_cuota_liquida_truncada_oculta_el_exceso :
    cuotaLiquidaSinEP (euros 1000) (euros 800) (euros 400) = 0 ∧
      resultadoDeLaLiquidacion (euros 1000) (euros 800 + euros 400) =
        .aDevolver (euros 200) := by
  constructor <;> decide

/-- [TRLIRNR 24.2] [TRLIRNR 24.6] El apartado 6 no excluye los gastos del apartado 2: para un
residente en la Unión Europea el modelo resta los tres gastos del escenario 4 y, además, los del
IRPF que el escenario declare. Con 60.000 euros de gastos del IRPF la base baja de 115.000 a 55.000,
aunque el gasto de personal ya estuviera dentro de esos 60.000. -/
theorem el_art246_suma_los_gastos_del_art242 :
    baseImponibleDelFlujo escenarioServiciosDeIngenieria.exencion
        { escenarioServiciosDeIngenieria.base with
          perceptorPersonaFisica := true
          gastosDelIRPF := euros 60000
          gastosAcreditadosComoDirectamenteRelacionados := true
          estado := { zona := .unionEuropea } } = euros 55000 := by
  decide

/-- [TRLIRNR 14.1.i)] La exención del mercado secundario oficial se apoya en el convenio: con
cláusula de intercambio la renta está exenta y sin ella no, aunque el convenio siga existiendo. -/
theorem la_exencion_del_mercado_secundario_depende_de_la_clausula :
    escenarioMercadoSecundarioConConvenio.liquidacion.base = 0 ∧
      exenta { escenarioMercadoSecundarioConConvenio.exencion with
        estado := { zona := .tercerEstado, convenioDobleImposicion := true } } = false := by
  constructor <;> decide

/-- [TRLIRNR 14.1.h)] [TRLIRNR 14.1.i)] Las dos exenciones que miran al exterior no se confunden: la
matriz-filial exige residencia en la Unión Europea o en el Espacio Económico Europeo y la del mercado
secundario exige convenio con cláusula, de modo que ninguna de las dos sirve para el caso de la
otra. -/
theorem la_exencion_ue_y_la_del_convenio_son_distintas :
    exenta { matrizFilialAlemanaCompleta with estado :=
        { zona := .tercerEstado, convenioDobleImposicion := true, clausulaDeIntercambio := true } } =
        false ∧
      exenta { escenarioMercadoSecundarioConConvenio.exencion with
        estado := { zona := .unionEuropea } } = false := by
  constructor <;> decide

/-- [TRLIRNR 25.1.c)] Cuando el convenio fija la regla, el art. 25.1 no da tipo y el flujo deja la
cuota en cero: el límite del tratado no está formalizado y el flujo no lo inventa. -/
theorem el_convenio_de_la_letra_c_deja_la_cuota_en_cero :
    tipoDeGravamen { clase := .misionDiplomaticaOConsular, procedeNormaEspecificaDeTratado := true } =
        none ∧
      (liquidar { perceptorPersonaFisica := true }
        { importeIntegro := euros 40000, estado := { zona := .tercerEstado } }
        { clase := .misionDiplomaticaOConsular, procedeNormaEspecificaDeTratado := true }
        0 0 {}).cuotaIntegra = 0 := by
  constructor <;> decide

/-- [TRLIRNR 19.4] Las bonificaciones y deducciones se practican sobre la cuota íntegra del
establecimiento permanente y nunca la dejan negativa: 125.000 euros con 5.000 de bonificaciones y
20.000 de deducciones dan 100.000 de cuota líquida, y con 200.000 de deducciones, cero. -/
theorem la_cuota_liquida_del_ep_se_trunca_en_cero :
    cuotaLiquidaDelEP (euros 125000) (euros 5000) (euros 20000) = euros 100000 ∧
      cuotaLiquidaDelEP (euros 125000) (euros 5000) (euros 200000) = 0 := by
  constructor <;> decide

end LeyEspanola.IRNR.FlujosIRNR
