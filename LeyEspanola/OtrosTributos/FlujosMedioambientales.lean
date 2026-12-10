import LeyEspanola.OtrosTributos.ImpuestosMedioambientales

/-!
# Flujos completos de los impuestos medioambientales

Este módulo no formaliza preceptos nuevos. Encadena, en escenarios de extremo a extremo, las
definiciones de `LeyEspanola/OtrosTributos/ImpuestosMedioambientales.lean` para comprobar que la
conjunción no esconde contradicciones: que el resultado de un paso alimenta de verdad al siguiente y
que las cuatro figuras que gravan al mismo contribuyente no se pisan al medir sus bases.

El texto de partida es el consolidado de `fuentes/`: la **Ley 7/2022, de 8 de abril, de residuos y
suelos contaminados para una economía circular** (en las citas, [L7/2022],
`fuentes/es/BOE-A-2022-5809.md`), la **Ley 15/2012, de 27 de diciembre, de medidas fiscales para la
sostenibilidad energética** (en las citas, [L15/2012], `fuentes/es/BOE-A-2012-15649.md`) y la **Ley
16/2013, de 29 de octubre** (en las citas, [L16/2013], `fuentes/es/BOE-A-2013-11331.md`).

## Los cuatro flujos

1. **Envases de plástico no reutilizables** ([L7/2022 68] a [L7/2022 83]). Del producto declarado al
   importe a ingresar: ámbito objetivo y hecho imponible ([L7/2022 68.1], [L7/2022 72]), exención
   alegada ([L7/2022 75]), base en gramos de plástico no reciclado ([L7/2022 77]), tipo de 0,45 euros
   por kilogramo y cuota íntegra ([L7/2022 78], [L7/2022 79]), deducciones del periodo y exceso
   compensable de periodos anteriores ([L7/2022 80.1], [L7/2022 80.3]), y saldo a favor que solo se
   devuelve en el último periodo del año natural ([L7/2022 80.4]).
2. **Depósito de residuos en vertedero, incineración y coincineración** ([L7/2022 87] a [L7/2022 97]).
   De la entrega al ingreso: instalación y forma de entrega ([L7/2022 88]), exención de la entrega
   ([L7/2022 89]), base en kilogramos por instalación ([L7/2022 92.2]), línea de tipo del art. 93.1
   ([L7/2022 93.1]), fracción inerte superior al 75 por ciento e **incremento autonómico del art.
   93.2**, que alcanza también los tipos de la fracción inerte, y repercusión del art. 94.
3. **Gases fluorados de efecto invernadero** ([L16/2013 5.2] a [L16/2013 5.20]). De la operación a la
   cuota: hecho imponible y operaciones no sujetas ([L16/2013 5.6], [L16/2013 5.5.5]), devengo con el
   **descubrimiento de la diferencia en menos de existencias** ([L16/2013 5.9.1]), base en gramos
   ([L16/2013 5.11.1]), tipo por potencial de calentamiento con el tope de 100 euros por kilogramo
   ([L16/2013 5.12]), cuota ([L16/2013 5.13]), deducción de los gases reenviados y exceso
   compensable en cuatro años ([L16/2013 5.14.1], [L16/2013 5.14.2]).
4. **Impuesto sobre el valor de la producción de la energía eléctrica** ([L15/2012 4] a [L15/2012
   10]). De la instalación al ingreso: producción en barras de central ([L15/2012 4.2]), base por
   instalación con el valor de mercado entre vinculadas ([L15/2012 6.1], [L15/2012 6.2]), cuota
   íntegra ([L15/2012 9]), pagos fraccionados descontados en la autoliquidación de noviembre
   ([L15/2012 10.1], [L15/2012 10.3]) y dispensa de autoliquidar con el tipo del 0 por ciento
   ([L15/2012 10.6]).

Cada flujo se comprueba con escenarios (`example … := by decide`) y con teoremas que valen para
cualquier dato. Al final, `Integracion` suma los cuatro flujos de un mismo grupo para mostrar que cada
figura se liquida por separado y que la devolución de una no se compensa con la cuota de otra.

Unidades: importes en céntimos (`euros n` = `n * 100`, 1 € = 100 céntimos) y tipos en puntos básicos
(1 % = 100), como en `LeyEspanola/OtrosTributos/Tipos.lean`; el plástico y el gas en gramos, el
residuo en kilogramos y el tipo del depósito en céntimos por tonelada métrica, de modo que una
tonelada son 1.000 kilogramos exactos.

## Desajustes del modelo, interpretaciones y hallazgos

Desajuste del modelo: el módulo compuesto deja sueltos los dos cierres de la liquidación. No hay
ningún `def` que reste de la cuota íntegra de los envases las deducciones del art. 80 con el límite
del exceso, ni ninguno que descuente del IVPEE los pagos fraccionados, que el texto ordena
expresamente («deduciendo el importe de los pagos fraccionados previamente realizados», [L15/2012
10.3]). El flujo añade esos cierres (`Envases.cuotaAIngresar`, `IVPEE.cuotaAIngresar`) sin tocar el
módulo.
Caso: una cuota íntegra de 45,00 € con 40,00 € de deducciones procedentes deja 5,00 € a ingresar, y
una cuota del IVPEE de 70.000 € con 40.000 € ya pagados a cuenta deja 30.000 € a ingresar.
Fuente: [L7/2022 80.1], [L7/2022 80.3] y [L15/2012 10.3].

Interpretación: [L7/2022 77.1] fija la base como «la cantidad total de plástico no reciclado contenida
en los productos» y [L7/2022 79] manda aplicar el tipo a la base, pero no dice si la multiplicación se
hace sobre el total del periodo o producto a producto. Lo decide
`Criterios.cuotaSobreLaBaseTotal`, con el total como lectura adoptada, que es la que corresponde a la
palabra «total» del precepto y la que evita sumar truncaciones.
Caso: dos envases de 22 gramos en el mismo periodo dan 1 céntimo sobre el total de 44 gramos y 0
céntimos si se calcula producto a producto, porque cada 22 gramos truncan a cero.
Fuente: [L7/2022 77.1] y [L7/2022 79] (BOE-A-2022-5809).

Interpretación: en los gases, el descubrimiento de una diferencia en menos de existencias no dice el
texto si sustituye la base de la entrega o se suma a ella. [L16/2013 5.9.1] presume que los gases que
faltan «han sido objeto de utilización, de entrega o de puesta a disposición» y [L16/2013 5.11.1] pone
la base en el peso de los gases objeto del impuesto, de modo que el flujo suma la diferencia a los
gramos entregados —es una entrega más, la que la presunción imputa— y no la cobra aparte. Se modela
así porque la lectura alternativa dejaría sin gravar los gramos efectivamente entregados.
Caso: 100 kilogramos entregados y 20 kilogramos de diferencia descubierta sin prueba en contrario dan
una base de 120 kilogramos y 2.574 €; la diferencia sola daría 429 €.
Fuente: [L16/2013 5.9.1], párrafo 3.º, y [L16/2013 5.11.1] (BOE-A-2013-11331).

Simplificación: el flujo del IVPEE aplica el tipo una sola vez a la suma de las bases de las
instalaciones, y no instalación por instalación. [L15/2012 6.2] determina la base «para cada
instalación» y [L15/2012 9] aplica el tipo a la base imponible, que es una sola por contribuyente y
periodo; la diferencia entre las dos aritméticas es de céntimos por la truncación.
Caso: dos instalaciones con base de 1,00 € cada una en 2027 dan 3 + 3 = 6 céntimos calculando por
instalación y 7 céntimos sobre la suma, porque 3,5 céntimos truncan a 3 y 7 no truncan.
Fuente: [L15/2012 6.1], [L15/2012 6.2] y [L15/2012 9] (BOE-A-2012-15649).

Hallazgo: el incremento autonómico del [L7/2022 93.2] alcanza la línea de la coincineración, cuyo tipo
estatal es cero ([L7/2022 93.1.g]). El precepto permite incrementar «los tipos impositivos recogidos en
el apartado anterior» sin excluir el cero, y el módulo lo aplica así; el flujo lo deja a la vista
porque el resultado —una coincineración que deja de ser gratuita— no es el que sugiere la letra g)
leída sola.
Caso: 1.000 kilogramos coincinerados en una comunidad que incrementa 10 euros por tonelada pasan de 0
a 10 euros.
Fuente: [L7/2022 93.1.g] y [L7/2022 93.2] (BOE-A-2022-5809).

Hallazgo: la misma diferencia en menos de existencias tiene dos efectos distintos en las dos leyes. En
los envases, [L7/2022 74.1] presume la entrega pero no adelanta el devengo: el hecho sigue siendo la
primera entrega o puesta a disposición. En los gases, [L16/2013 5.9.1] sí devenga en el momento del
descubrimiento. El flujo demuestra la asimetría
(`Gases.el_descubrimiento_adelanta_el_devengo_de_los_gases_y_no_el_de_los_envases`).
Caso: un fabricante con 100 kilogramos menos en existencias y sin prueba en contrario devenga en el
descubrimiento por los gases y en la primera entrega por los envases.
Fuente: [L7/2022 74.1] (BOE-A-2022-5809) y [L16/2013 5.9.1] (BOE-A-2013-11331).

No hay criterio nuevo para el incremento autonómico del depósito de residuos ni para el tope del tipo
de los gases: el módulo compuesto ya fija en sus docstrings que el incremento alcanza la fracción
inerte ([L7/2022 93.2]) y que el tope son 100 euros por kilogramo ([L16/2013 5.12]), y este flujo los
usa tal cual.
-/

namespace LeyEspanola.OtrosTributos.FlujosMedioambientales

open LeyEspanola.OtrosTributos
open LeyEspanola.OtrosTributos.ImpuestosMedioambientales

/-! ## Criterios interpretativos

Los del propio flujo y los que hereda el módulo que compone, que se pasan juntos para que un escenario
se declare una sola vez. -/

/-- Bifurcaciones interpretativas de este módulo y de las que depende el módulo compuesto. -/
structure Criterios where
  /-- [L7/2022 77.1] [L7/2022 79] ¿La cuota íntegra del periodo se calcula aplicando el tipo a la base
  total de los productos (lectura adoptada, que es la que nombra la «cantidad total» del precepto) o
  producto a producto, sumando después las cuotas?
  Caso: dos envases de 22 gramos en el mismo periodo dan 1 céntimo sobre la base total de 44 gramos y
  0 céntimos calculando producto a producto, porque 22 gramos truncan a cero.
  Fuente: [L7/2022 77.1] («la base imponible … estará constituida por la cantidad total de plástico no
  reciclado») y [L7/2022 79] (BOE-A-2022-5809). -/
  cuotaSobreLaBaseTotal : Bool := true
  /-- Criterios del módulo compuesto: el tipo del IVPEE anterior a 2027 ([L15/2012 8]), el incremento
  del art. 83.3.b) sobre el mínimo y el cómputo mensual del umbral del art. 75.f) ([L7/2022 75.f]). -/
  delModulo : ImpuestosMedioambientales.Criterios := {}

/-! ## 1. Envases de plástico no reutilizables: del producto al ingreso

El flujo recorre [L7/2022 68.1] (ámbito objetivo), [L7/2022 72] (hecho imponible), [L7/2022 75]
(exención), [L7/2022 77] (base), [L7/2022 79] (cuota) y [L7/2022 80.1] a [L7/2022 80.4]
(deducciones, exceso y saldo a favor). -/

namespace Envases

/-- [L7/2022 68.1] [L7/2022 77] Línea de la autoliquidación de los envases: el producto declarado, su
  plástico, el reciclado certificado, la exención que se alega y el peso del mes que mide el umbral de
  la letra f). -/
structure EnvaseDeclarado where
  /-- Producto declarado, con su clase y sus circunstancias del art. 68.1. -/
  producto : Producto := {}
  /-- Plástico contenido en el producto, en gramos. -/
  gramosDePlastico : Gramos := 0
  /-- Plástico reciclado cuya cantidad certifica la entidad acreditada, en gramos. -/
  gramosCertificados : Gramos := 0
  /-- [L7/2022 77.3] La certificación del plástico reciclado está acreditada. -/
  certificacionAcreditada : Bool := false
  /-- [L7/2022 75] Exención que se alega para el producto, si hay alguna. -/
  exencion : Option Exencion := none
  /-- [L7/2022 75.f] Plástico no reciclado del mes, que mide el umbral de 5 kilogramos. -/
  gramosDelMes : Gramos := 0
  deriving Repr, DecidableEq

/-- [L7/2022 72] [L7/2022 75] El envase está sujeto por el hecho imponible declarado y no lo cubre la
  exención alegada. La introducción irregular nunca queda exenta, porque `ExencionAplica` no alcanza a
  ese hecho. -/
def Gravado (e : EnvaseDeclarado) (hecho : HechoImponible) (acreditaProcedencia : Bool) : Bool :=
  SujetaAlImpuestoDeEnvases e.producto hecho acreditaProcedencia &&
    !(match e.exencion with
       | some ex => Exenta ex hecho e.gramosDelMes
       | none => false)

/-- [L7/2022 77.1] [L7/2022 77.2] Base imponible que aporta el envase a la autoliquidación: el
  plástico no reciclado del producto si está gravado y nada si no lo está. -/
def baseDelEnvase (e : EnvaseDeclarado) (hecho : HechoImponible) (acreditaProcedencia : Bool) :
    Gramos :=
  match Gravado e hecho acreditaProcedencia with
  | true => baseImponibleEnvases e.gramosDePlastico e.gramosCertificados e.certificacionAcreditada
  | false => 0

/-- [L7/2022 74] [L7/2022 76] [L7/2022 80] Autoliquidación del periodo de liquidación de los envases:
  el hecho imponible que la origina, los productos, las deducciones que proceden del periodo y el
  exceso que arrastra el contribuyente de periodos anteriores. -/
structure LiquidacionDeEnvases where
  /-- [L7/2022 72] Hecho imponible del periodo. -/
  hecho : HechoImponible := .fabricacion
  /-- [L7/2022 72.2] Se acredita la fabricación, importación o adquisición intracomunitaria de los
    productos poseídos, comercializados, transportados o utilizados. -/
  acreditaProcedencia : Bool := true
  /-- Productos declarados en el periodo. -/
  envases : List EnvaseDeclarado := []
  /-- [L7/2022 80.1] [L7/2022 80.2] Deducciones que proceden en el periodo. -/
  deduccionesDelPeriodo : Centimos := 0
  /-- [L7/2022 80.3] Exceso de deducciones de periodos anteriores que se compensa en este. -/
  excesoDePeriodosAnteriores : Centimos := 0
  /-- [L7/2022 80.4] El periodo es el último del año natural, en el que el saldo a favor se devuelve.
    -/
  esUltimoPeriodoDelAnio : Bool := false
  /-- [L7/2022 82.1] El periodo de liquidación del Impuesto sobre el Valor Añadido es mensual. -/
  periodoMensualDeIva : Bool := false
  deriving Repr, DecidableEq

/-- [L7/2022 77.1] Base imponible del periodo: la suma del plástico no reciclado de los productos
  gravados. -/
def baseTotal (l : LiquidacionDeEnvases) : Gramos :=
  (l.envases.map (fun e => baseDelEnvase e l.hecho l.acreditaProcedencia)).sum

/-- [L7/2022 79] Cuota de cada producto por separado, que es la lectura alternativa del criterio
  `cuotaSobreLaBaseTotal`. -/
def cuotaPorProducto (l : LiquidacionDeEnvases) : Centimos :=
  (l.envases.map (fun e => cuotaEnvases (baseDelEnvase e l.hecho l.acreditaProcedencia))).sum

/-- [L7/2022 78] [L7/2022 79] Cuota íntegra del periodo: el tipo de 0,45 euros por kilogramo aplicado
  a la base imponible. -/
def cuotaIntegra (l : LiquidacionDeEnvases) (c : Criterios := {}) : Centimos :=
  match c.cuotaSobreLaBaseTotal with
  | true => cuotaEnvases (baseTotal l)
  | false => cuotaPorProducto l

/-- [L7/2022 80.1] [L7/2022 80.3] Deducciones que el contribuyente puede hacer valer en el periodo:
  las del periodo y el exceso que compensa de los anteriores. -/
def deduccionesProcedentes (l : LiquidacionDeEnvases) (_c : Criterios := {}) : Centimos :=
  l.excesoDePeriodosAnteriores + l.deduccionesDelPeriodo

/-- [L7/2022 80.1] [L7/2022 80.3] Deducciones que se aplican efectivamente: nunca más que las cuotas
  devengadas. Lo que excede no se pierde, se compensa después. -/
def deduccionesAplicables (l : LiquidacionDeEnvases) (c : Criterios := {}) : Centimos :=
  min (deduccionesProcedentes l c) (cuotaIntegra l c)

/-- [L7/2022 80.3] Exceso de deducciones que queda tras la liquidación del periodo. -/
def excesoTrasLaLiquidacion (l : LiquidacionDeEnvases) (c : Criterios := {}) : Centimos :=
  excesoDeDeducciones (deduccionesProcedentes l c) (cuotaIntegra l c)

/-- [L7/2022 82.1] Cuota a ingresar del periodo: la cuota íntegra minorada en las deducciones que
  caben en ella. -/
def cuotaAIngresar (l : LiquidacionDeEnvases) (c : Criterios := {}) : Centimos :=
  cuotaIntegra l c - deduccionesAplicables l c

/-- [L7/2022 80.4] Saldo a favor que se devuelve en la autoliquidación del último periodo del año
  natural. En los demás periodos no hay devolución: el exceso se compensa más adelante
  ([L7/2022 80.3]). -/
def saldoADevolver (l : LiquidacionDeEnvases) (c : Criterios := {}) : Centimos :=
  match l.esUltimoPeriodoDelAnio &&
      haySaldoAFavor (deduccionesProcedentes l c) (cuotaIntegra l c) with
  | true => excesoTrasLaLiquidacion l c
  | false => 0

/-- [L7/2022 80.3] Exceso que el contribuyente arrastra al periodo siguiente: en el último periodo del
  año no hay nada que arrastrar porque lo que excede se devuelve ([L7/2022 80.4]). -/
def excesoQueContinua (l : LiquidacionDeEnvases) (c : Criterios := {}) : Centimos :=
  match l.esUltimoPeriodoDelAnio with
  | true => 0
  | false => excesoTrasLaLiquidacion l c

/-- [L7/2022 82.1] Periodos de liquidación que el contribuyente presenta al año. -/
def periodosDeLaLiquidacion (l : LiquidacionDeEnvases) : Nat :=
  periodosAlAnio (periodoDeLiquidacionDeEnvases l.periodoMensualDeIva)

example : baseDelEnvase ({} : EnvaseDeclarado) .fabricacion true = 0 := by decide
example : baseDelEnvase ({ gramosDePlastico := 1000 } : EnvaseDeclarado) .fabricacion true = 1000 := by
  decide
example : baseDelEnvase
    ({ gramosDePlastico := 1000, gramosCertificados := 400, certificacionAcreditada := true } :
      EnvaseDeclarado) .fabricacion true = 600 := by decide
example : baseDelEnvase ({ producto := envaseReutilizable, gramosDePlastico := 1000 } :
    EnvaseDeclarado) .fabricacion true = 0 := by decide
example : baseDelEnvase ({ gramosDePlastico := 1000, exencion := some .usosSanitarios } :
    EnvaseDeclarado) .fabricacion true = 0 := by decide
example : baseDelEnvase
    ({ gramosDePlastico := 5001, exencion := some .hastaCincoKilogramosAlMes, gramosDelMes := 5001 } :
      EnvaseDeclarado) .importacion true = 5001 := by decide
example : baseDelEnvase
    ({ gramosDePlastico := 5000, exencion := some .hastaCincoKilogramosAlMes, gramosDelMes := 5000 } :
      EnvaseDeclarado) .importacion true = 0 := by decide

/-- [L7/2022 77.1] La base que aporta un envase no excede el plástico que declara contener. -/
theorem la_base_del_envase_no_excede_el_plastico (e : EnvaseDeclarado) (hecho : HechoImponible)
    (acreditaProcedencia : Bool) :
    baseDelEnvase e hecho acreditaProcedencia ≤ e.gramosDePlastico := by
  cases h : Gravado e hecho acreditaProcedencia with
  | true =>
    simp only [baseDelEnvase, h]
    exact la_base_no_excede_el_plastico e.gramosDePlastico e.gramosCertificados
      e.certificacionAcreditada
  | false => simp [baseDelEnvase, h]

/-- [L7/2022 68.1] Un producto que no está en el ámbito objetivo no aporta base imponible. -/
theorem el_producto_fuera_del_ambito_no_aporta_base (e : EnvaseDeclarado) (hecho : HechoImponible)
    (acreditaProcedencia : Bool) (h : EnElAmbitoObjetivo e.producto = false) :
    baseDelEnvase e hecho acreditaProcedencia = 0 := by
  have hgravado : Gravado e hecho acreditaProcedencia = false := by
    unfold Gravado SujetaAlImpuestoDeEnvases
    rw [h]
    rfl
  simp [baseDelEnvase, hgravado]

/-- [L7/2022 75] La exención que cubre el hecho imponible deja el envase sin base imponible. -/
theorem la_exencion_deja_el_envase_sin_base (e : EnvaseDeclarado) (hecho : HechoImponible)
    (acreditaProcedencia : Bool) (ex : Exencion) (hex : e.exencion = some ex)
    (h : Exenta ex hecho e.gramosDelMes = true) : baseDelEnvase e hecho acreditaProcedencia = 0 := by
  have hgravado : Gravado e hecho acreditaProcedencia = false := by
    unfold Gravado
    rw [hex]
    simp [h]
  simp [baseDelEnvase, hgravado]

/-- [L7/2022 77.2] [L7/2022 77.3] Sin certificación acreditada del plástico reciclado, el envase
  gravado aporta todo su plástico a la base. -/
theorem sin_certificacion_el_envase_aporta_todo_su_plastico (e : EnvaseDeclarado)
    (hecho : HechoImponible) (acreditaProcedencia : Bool)
    (hcert : e.certificacionAcreditada = false)
    (hgravado : Gravado e hecho acreditaProcedencia = true) :
    baseDelEnvase e hecho acreditaProcedencia = e.gramosDePlastico := by
  simp only [baseDelEnvase, hgravado, hcert]
  exact sin_certificacion_la_base_es_todo_el_plastico _ _

/-- [L7/2022 77.1] La base del periodo es la suma de las bases de los productos declarados. -/
theorem la_base_del_periodo_es_la_suma_de_los_productos (l : LiquidacionDeEnvases) :
    baseTotal l = (l.envases.map (fun e => baseDelEnvase e l.hecho l.acreditaProcedencia)).sum := rfl

/-- [L7/2022 80.1] [L7/2022 80.3] La deducción aplicada no supera las cuotas devengadas del periodo. -/
theorem la_deduccion_no_supera_la_cuota_devengada (l : LiquidacionDeEnvases) (c : Criterios) :
    deduccionesAplicables l c ≤ cuotaIntegra l c :=
  Nat.min_le_right _ _

/-- [L7/2022 80.3] El exceso que queda no supera las deducciones que el contribuyente hace valer. -/
theorem el_exceso_no_supera_las_deducciones (l : LiquidacionDeEnvases) (c : Criterios) :
    excesoTrasLaLiquidacion l c ≤ deduccionesProcedentes l c :=
  el_exceso_no_excede_las_deducciones _ _

/-- [L7/2022 82.1] La cuota a ingresar no supera la cuota íntegra: la liquidación no devuelve por esta
  vía nada que no sean las deducciones. -/
theorem la_cuota_a_ingresar_no_supera_la_integra (l : LiquidacionDeEnvases) (c : Criterios) :
    cuotaAIngresar l c ≤ cuotaIntegra l c :=
  Nat.sub_le _ _

/-- [L7/2022 80.1] Sin deducciones del periodo ni exceso de los anteriores se ingresa la cuota
  íntegra. -/
theorem sin_deducciones_se_ingresa_la_cuota_integra (l : LiquidacionDeEnvases) (c : Criterios)
    (hperiodo : l.deduccionesDelPeriodo = 0) (hexceso : l.excesoDePeriodosAnteriores = 0) :
    cuotaAIngresar l c = cuotaIntegra l c := by
  have hproc : deduccionesProcedentes l c = 0 := by
    simp [deduccionesProcedentes, hperiodo, hexceso]
  have haplic : deduccionesAplicables l c = 0 := by
    simp [deduccionesAplicables, hproc]
  simp [cuotaAIngresar, haplic]

/-- [L7/2022 80.3] Cuando las deducciones que proceden agotan la cuota devengada no queda nada que
  ingresar: lo que sobra se compensa en periodos posteriores. -/
theorem la_deduccion_agotada_deja_la_cuota_en_cero (l : LiquidacionDeEnvases) (c : Criterios)
    (h : cuotaIntegra l c ≤ deduccionesProcedentes l c) : cuotaAIngresar l c = 0 := by
  have hmin : deduccionesAplicables l c = cuotaIntegra l c := by
    simp [deduccionesAplicables, Nat.min_eq_right h]
  simp [cuotaAIngresar, hmin]

/-- [L7/2022 82.1] Sin cuota íntegra no hay nada que ingresar. -/
theorem la_cuota_a_ingresar_de_cuota_nula (l : LiquidacionDeEnvases) {c : Criterios}
    (h : cuotaIntegra l c = 0) : cuotaAIngresar l c = 0 := by
  simp [cuotaAIngresar, deduccionesAplicables, h]

/-- [L7/2022 80.3] El exceso de los envases caduca: pasado el cuarto año ya no puede compensarse en
  las autoliquidaciones siguientes. -/
theorem el_exceso_de_envases_caduca_a_los_cuatro_anios (aniosTranscurridos : Nat)
    (h : ¬ CompensableEnPlazo aniosTranscurridos) : 4 < aniosTranscurridos :=
  Nat.lt_of_not_le h

/-- [L7/2022 80.4] El saldo a favor solo se devuelve en el último periodo del año natural. -/
theorem el_saldo_a_devolver_solo_existe_en_el_ultimo_periodo (l : LiquidacionDeEnvases)
    (c : Criterios) (h : l.esUltimoPeriodoDelAnio = false) : saldoADevolver l c = 0 := by
  simp [saldoADevolver, h]

/-- [L7/2022 80.4] Si hay saldo a devolver es porque las deducciones superan la cuota devengada: la
  devolución no es un premio, es el exceso del art. 80.3 que se cobra en el último periodo. -/
theorem el_saldo_a_devolver_exige_exceso (l : LiquidacionDeEnvases) (c : Criterios)
    (h : 0 < saldoADevolver l c) : cuotaIntegra l c < deduccionesProcedentes l c := by
  cases hultimo : l.esUltimoPeriodoDelAnio with
  | false => simp [saldoADevolver, hultimo] at h
  | true =>
    cases hs : haySaldoAFavor (deduccionesProcedentes l c) (cuotaIntegra l c) with
    | false => simp [saldoADevolver, hultimo, hs] at h
    | true =>
      have hpos : 0 < excesoTrasLaLiquidacion l c := by
        simpa [saldoADevolver, hultimo, hs] using h
      cases Nat.lt_or_ge (cuotaIntegra l c) (deduccionesProcedentes l c) with
      | inl hlt => exact hlt
      | inr hge =>
        have hzero : excesoTrasLaLiquidacion l c = 0 := by
          unfold excesoTrasLaLiquidacion excesoDeDeducciones
          exact Nat.sub_eq_zero_of_le hge
        rw [hzero] at hpos
        exact absurd hpos (Nat.lt_irrefl 0)

/-- [L7/2022 80.3] [L7/2022 80.4] Lo que excede se devuelve en el último periodo y se arrastra en los
  demás: nunca se hace las dos cosas a la vez. -/
theorem el_exceso_se_devuelve_o_se_arrastra_pero_no_las_dos (l : LiquidacionDeEnvases)
    (c : Criterios) : saldoADevolver l c = 0 ∨ excesoQueContinua l c = 0 := by
  cases h : l.esUltimoPeriodoDelAnio with
  | true => exact Or.inr (by simp [excesoQueContinua, h])
  | false => exact Or.inl (by simp [saldoADevolver, h])

/-- [L7/2022 82.1] El periodo de liquidación es trimestral o mensual, según el del Impuesto sobre el
  Valor Añadido, y da cuatro o doce autoliquidaciones al año. -/
theorem los_periodos_de_liquidacion_son_cuatro_o_doce (l : LiquidacionDeEnvases) :
    periodosDeLaLiquidacion l = 4 ∨ periodosDeLaLiquidacion l = 12 :=
  los_periodos_son_cuatro_o_doce l.periodoMensualDeIva

/-! ### Escenarios de los envases -/

/-- [L7/2022 72.1] Fabricación de una tonelada de envases de plástico, un cuarto de la cual es plástico
  reciclado certificado. -/
def escenarioFabricacion : LiquidacionDeEnvases :=
  { hecho := .fabricacion
    envases :=
      [{ producto := envaseDePlastico, gramosDePlastico := 1000000, gramosCertificados := 250000,
         certificacionAcreditada := true }] }

/-- [L7/2022 72.2] Importación de 5.001 gramos de un envase amparado en la exención de 5 kilogramos al
  mes, que no alcanza por un gramo. -/
def escenarioImportacionSinExencion : LiquidacionDeEnvases :=
  { hecho := .importacion
    envases :=
      [{ producto := envaseDePlastico, gramosDePlastico := 5001,
         exencion := some .hastaCincoKilogramosAlMes, gramosDelMes := 5001 }] }

/-- [L7/2022 75.d] Adquisición intracomunitaria de 40 kilogramos reenviada fuera del territorio de
  aplicación antes de terminar el plazo de la autoliquidación. -/
def escenarioAdquisicionReenviada : LiquidacionDeEnvases :=
  { hecho := .adquisicionIntracomunitaria
    envases :=
      [{ producto := envaseDePlastico, gramosDePlastico := 40000,
         exencion := some .adquisicionReenviadaFueraDelTerritorio }] }

/-- [L7/2022 80] Fabricación de 200 kilogramos de plástico con la mitad certificada como reciclada y
  40 euros de deducciones del periodo. -/
def escenarioConDeducciones : LiquidacionDeEnvases :=
  { hecho := .fabricacion
    envases :=
      [{ producto := envaseDePlastico, gramosDePlastico := 200000, gramosCertificados := 100000,
         certificacionAcreditada := true }]
    deduccionesDelPeriodo := euros 40 }

/-- [L7/2022 80.3] La fabricación de una tonelada del primer escenario con 500 euros de exceso que el
  contribuyente arrastra de un periodo anterior. -/
def escenarioConExcesoAnterior : LiquidacionDeEnvases :=
  { escenarioFabricacion with excesoDePeriodosAnteriores := euros 500 }

/-- [L7/2022 80.4] El mismo exceso, en el último periodo del año natural. -/
def escenarioDelUltimoPeriodo : LiquidacionDeEnvases :=
  { escenarioConExcesoAnterior with esUltimoPeriodoDelAnio := true }

/-- [L7/2022 77.1] Dos envases de 22 gramos, que es el caso en que las dos lecturas del criterio
  `cuotaSobreLaBaseTotal` dan cuotas distintas. -/
def escenarioDosEnvasesPequenios : LiquidacionDeEnvases :=
  { hecho := .fabricacion
    envases :=
      [{ producto := envaseDePlastico, gramosDePlastico := 22 },
       { producto := envaseDePlastico, gramosDePlastico := 22 }] }

-- [L7/2022 78] [L7/2022 79] 750.000 gramos no reciclados a 0,45 euros por kilogramo son 337,50 euros.
example : baseTotal escenarioFabricacion = 750000 := by decide
example : cuotaIntegra escenarioFabricacion = 33750 := by decide
example : cuotaAIngresar escenarioFabricacion = 33750 := by decide

-- [L7/2022 74.2] La importación que no cabe en la exención paga 2,25 euros.
example : cuotaIntegra escenarioImportacionSinExencion = 225 := by decide

-- [L7/2022 75.d] La adquisición reenviada fuera del territorio no paga nada.
example : cuotaIntegra escenarioAdquisicionReenviada = 0 := by decide

-- [L7/2022 80.1] [L7/2022 80.2] La base de 100 kilogramos da 45,00 euros; con 40,00 euros de
-- deducciones quedan 5,00 euros a ingresar.
example : cuotaIntegra escenarioConDeducciones = 4500 := by decide
example : cuotaAIngresar escenarioConDeducciones = 500 := by decide
example : excesoTrasLaLiquidacion escenarioConDeducciones = 0 := by decide

-- [L7/2022 80.3] En un periodo intermedio el exceso de 500 euros se compensa y se arrastra: no hay
-- saldo a devolver.
example : cuotaAIngresar escenarioConExcesoAnterior = 0 := by decide
example : saldoADevolver escenarioConExcesoAnterior = 0 := by decide
example : excesoQueContinua escenarioConExcesoAnterior = 16250 := by decide

-- [L7/2022 80.4] En el último periodo del año el mismo exceso se devuelve y no se arrastra.
example : saldoADevolver escenarioDelUltimoPeriodo = 16250 := by decide
example : excesoQueContinua escenarioDelUltimoPeriodo = 0 := by decide

-- [L7/2022 77.1] Las dos lecturas del criterio discrepan en un céntimo con dos envases de 22 gramos.
example : cuotaIntegra escenarioDosEnvasesPequenios = 1 := by decide
example : cuotaIntegra escenarioDosEnvasesPequenios { cuotaSobreLaBaseTotal := false } = 0 := by decide

-- [L7/2022 82.1] Con el Impuesto sobre el Valor Añadido mensual se presentan doce autoliquidaciones.
example : periodosDeLaLiquidacion { escenarioFabricacion with periodoMensualDeIva := true } = 12 := by
  decide

end Envases

/-! ## 2. Depósito de residuos: de la entrega al ingreso

El flujo recorre [L7/2022 88] (hecho imponible), [L7/2022 89] (exenciones), [L7/2022 90] y
[L7/2022 91] (devengo y sujetos pasivos), [L7/2022 92.2] (base por instalación), [L7/2022 93.1] y
[L7/2022 93.2] (tipos, fracción inerte e incremento autonómico) y [L7/2022 94] (repercusión). -/

namespace Residuos

/-- [L7/2022 88] [L7/2022 92] Entrega de residuos en una instalación: clase de residuo, si está
  eximido de tratamiento previo, los pesajes que la documentan, el componente inerte y la exención que
  se alega. -/
structure EntregaDeResiduos where
  /-- [L7/2022 93.1] Clase de residuo entregado. -/
  clase : ClaseDeResiduo := .municipales
  /-- [L7/2022 93.1.a.3.º] El residuo está eximido de tratamiento previo conforme al art. 7.2 del
    Real Decreto 646/2020. -/
  eximidoDeTratamientoPrevio : Bool := false
  /-- [L7/2022 93.1.f.3.º] El residuo se ha sometido a las operaciones de tratamiento R02 a R09, R12,
    D08, D09, D13 y D14. -/
  sometidoAOperacionesDeTratamiento : Bool := false
  /-- [L7/2022 92.1] Pesos de las entregas, en toneladas métricas con tres decimales. -/
  pesajes : List PesoEnToneladas := []
  /-- [L7/2022 93.1.a.3.º.2.º] Kilogramos de componente inerte de la entrega. -/
  kilogramosInertes : Kilogramos := 0
  /-- [L7/2022 89] Exención que se alega para la entrega, si hay alguna. -/
  exencion : Option ExencionDeResiduos := none
  /-- [L7/2022 89] Circunstancias que la exención exige. -/
  circunstancias : CircunstanciasDeLaEntrega := {}
  deriving Repr, DecidableEq

/-- [L7/2022 92.1] [L7/2022 92.2] Base imponible de la entrega: los kilogramos depositados, incinerados
  o coincinerados. -/
def kilogramosDeLaEntrega (e : EntregaDeResiduos) : Kilogramos :=
  baseImponiblePorInstalacion e.pesajes

/-- [L7/2022 93.1] Línea de tipo que corresponde a la entrega en su instalación. -/
def lineaDeLaEntrega (e : EntregaDeResiduos) (i : Instalacion) : Linea :=
  lineaAplicable i e.clase e.eximidoDeTratamientoPrevio e.sometidoAOperacionesDeTratamiento

/-- [L7/2022 89] La entrega está exenta cuando concurren la circunstancia y la instalación que la
  letra alegada exige. -/
def EstaExentaLaEntrega (e : EntregaDeResiduos) (i : Instalacion) : Bool :=
  match e.exencion with
  | some ex => ExentaLaEntregaDeResiduos ex i e.circunstancias
  | none => false

/-- [L7/2022 95.2] [L7/2022 97] Autoliquidación del trimestre de una instalación: las entregas
  realizadas en ella, el incremento que haya aprobado la comunidad autónoma y si el gestor es distinto
  de quien realiza el hecho imponible. -/
structure LiquidacionDeResiduos where
  /-- [L7/2022 88] Instalación en la que se realizan las entregas. -/
  instalacion : Instalacion := .vertederoDeNoPeligrosos
  /-- Entregas del periodo. -/
  entregas : List EntregaDeResiduos := []
  /-- [L7/2022 93.2] Incremento autonómico de los tipos, en céntimos por tonelada. -/
  incrementoAutonomico : CentimosPorTonelada := 0
  /-- [L7/2022 91.2] El gestor de la instalación es distinto de quien realiza el hecho imponible. -/
  gestorDistintoDeQuienRealizaElHechoImponible : Bool := true
  deriving Repr, DecidableEq

/-- [L7/2022 93.1] Cuota íntegra estatal de una entrega, con la regla de la fracción inerte. -/
def cuotaEstatalDeUnaEntrega (l : LiquidacionDeResiduos) (e : EntregaDeResiduos) : Centimos :=
  match EstaExentaLaEntrega e l.instalacion with
  | true => 0
  | false =>
    cuotaDeResiduos (lineaDeLaEntrega e l.instalacion) (kilogramosDeLaEntrega e) e.kilogramosInertes

/-- [L7/2022 93.2] Cuota íntegra con el incremento autonómico de la comunidad en la que está la
  instalación. -/
def cuotaAutonomicaDeUnaEntrega (l : LiquidacionDeResiduos) (e : EntregaDeResiduos) : Centimos :=
  match EstaExentaLaEntrega e l.instalacion with
  | true => 0
  | false =>
    cuotaAutonomicaDeResiduos (lineaDeLaEntrega e l.instalacion) l.incrementoAutonomico
      (kilogramosDeLaEntrega e) e.kilogramosInertes

/-- [L7/2022 93.1] Cuota íntegra estatal del periodo: la suma de las entregas de la instalación. -/
def cuotaEstatal (l : LiquidacionDeResiduos) : Centimos :=
  (l.entregas.map (fun e => cuotaEstatalDeUnaEntrega l e)).sum

/-- [L7/2022 93.2] Cuota íntegra del periodo con el incremento autonómico, que es la que se ingresa. -/
def cuotaAutonomica (l : LiquidacionDeResiduos) : Centimos :=
  (l.entregas.map (fun e => cuotaAutonomicaDeUnaEntrega l e)).sum

/-- [L7/2022 91.2] [L7/2022 94.1] El sustituto solo puede repercutir cuando es distinto de quien
  realiza el hecho imponible y no hay liquidación de la Administración ni autoliquidación del
  contribuyente. -/
def repercusionExigible (l : LiquidacionDeResiduos) : Bool :=
  EsExigibleLaRepercusion
    { gestorDistintoDeQuienRealizaElHechoImponible := l.gestorDistintoDeQuienRealizaElHechoImponible }

/-- [L7/2022 94.1] Cuota que el sustituto repercute sobre el contribuyente: la devengada, si la
  repercusión es exigible, y nada si no lo es. -/
def cuotaARepercutir (l : LiquidacionDeResiduos) : Centimos :=
  match repercusionExigible l with
  | true => cuotaAutonomica l
  | false => 0

/-- [L7/2022 90] Momento del devengo de la entrega: el depósito en el vertedero o la incineración y
  coincineración en la instalación. -/
def devengoDelPeriodo (l : LiquidacionDeResiduos) : DevengoDeResiduos :=
  DevengoDeLaEntrega l.instalacion

/-- [L7/2022 91] Sujetos pasivos que ingresan por la instalación. -/
def sujetosPasivos (l : LiquidacionDeResiduos) : List SujetoPasivoDeResiduos :=
  SujetoPasivoQueIngresa l.gestorDistintoDeQuienRealizaElHechoImponible

example : kilogramosDeLaEntrega { pesajes := [{ milesimasDeTonelada := 250000 }] } = 250000 := by decide
example : lineaDeLaEntrega {} .vertederoDeNoPeligrosos = .municipalesEnVertederoNoPeligroso := by decide
example : lineaDeLaEntrega { clase := .inertes } .vertederoDeInertes = .otrosEnVertederoInerte := by
  decide
example : EstaExentaLaEntrega {} .vertederoDeNoPeligrosos = false := by decide

/-- [L7/2022 93.1] La cuota de una entrega crece con el tipo que se le aplique. -/
theorem la_cuota_crece_con_el_tipo {t u : CentimosPorTonelada} (h : t ≤ u) (kilogramos : Kilogramos) :
    cuotaConTipo t kilogramos ≤ cuotaConTipo u kilogramos :=
  Nat.div_le_div_right (Nat.mul_le_mul_right kilogramos h)

/-- [L7/2022 93.1.a.1.º] [L7/2022 93.1.c.2.º] El vertido de residuos municipales paga más que el de
  inertes para el mismo peso: 40 euros frente a 1,5 euros por tonelada métrica. -/
theorem los_municipales_pagan_mas_que_los_inertes (kilogramos : Kilogramos) :
    cuotaConTipo (tipoDeResiduos .otrosEnVertederoInerte) kilogramos ≤
      cuotaConTipo (tipoDeResiduos .municipalesEnVertederoNoPeligroso) kilogramos :=
  la_cuota_crece_con_el_tipo
    (el_vertedero_de_inertes_es_la_linea_mas_barata .municipalesEnVertederoNoPeligroso (by decide))
    kilogramos

/-- [L7/2022 93.2] La cuota con el incremento autonómico no rebaja la estatal, tampoco cuando la
  entrega se parte entre la fracción inerte y el resto. -/
theorem la_cuota_autonomica_no_rebaja_la_estatal (l : Linea) (incremento kilogramos
    kilogramosInertes : Nat) :
    cuotaDeResiduos l kilogramos kilogramosInertes ≤
      cuotaAutonomicaDeResiduos l incremento kilogramos kilogramosInertes := by
  cases hf : TieneFraccionInerte l with
  | false =>
    simp only [cuotaDeResiduos, cuotaAutonomicaDeResiduos, hf]
    exact la_cuota_crece_con_el_tipo (el_incremento_autonomico_no_reduce_el_tipo _ _) _
  | true =>
    cases hi : ComponenteInerteSuperaElSetentaYCinco kilogramosInertes kilogramos with
    | false =>
      simp only [cuotaDeResiduos, cuotaAutonomicaDeResiduos, hf, hi]
      exact la_cuota_crece_con_el_tipo (el_incremento_autonomico_no_reduce_el_tipo _ _) _
    | true =>
      simp only [cuotaDeResiduos, cuotaAutonomicaDeResiduos, hf, hi]
      exact Nat.add_le_add
        (la_cuota_crece_con_el_tipo (el_incremento_autonomico_no_reduce_el_tipo _ _) _)
        (la_cuota_crece_con_el_tipo (el_incremento_autonomico_no_reduce_el_tipo _ _) _)

/-- [L7/2022 89] La entrega exenta no devenga cuota alguna, ni estatal ni con el incremento
  autonómico. -/
theorem la_entrega_exenta_no_paga (l : LiquidacionDeResiduos) (e : EntregaDeResiduos)
    (ex : ExencionDeResiduos) (hex : e.exencion = some ex)
    (h : ExentaLaEntregaDeResiduos ex l.instalacion e.circunstancias = true) :
    cuotaEstatalDeUnaEntrega l e = 0 ∧ cuotaAutonomicaDeUnaEntrega l e = 0 := by
  have hexenta : EstaExentaLaEntrega e l.instalacion = true := by
    simp [EstaExentaLaEntrega, hex, h]
  simp [cuotaEstatalDeUnaEntrega, cuotaAutonomicaDeUnaEntrega, hexenta]

/-- [L7/2022 93.2] El incremento autonómico nunca rebaja la cuota estatal de una entrega. -/
theorem el_incremento_autonomico_no_rebaja_la_cuota (l : LiquidacionDeResiduos)
    (e : EntregaDeResiduos) :
    cuotaEstatalDeUnaEntrega l e ≤ cuotaAutonomicaDeUnaEntrega l e := by
  cases hexenta : EstaExentaLaEntrega e l.instalacion with
  | true => simp [cuotaEstatalDeUnaEntrega, cuotaAutonomicaDeUnaEntrega, hexenta]
  | false =>
    simp only [cuotaEstatalDeUnaEntrega, cuotaAutonomicaDeUnaEntrega, hexenta]
    exact la_cuota_autonomica_no_rebaja_la_estatal _ _ _ _

/-- [L7/2022 93.2] Sin incremento autonómico la cuota del periodo es la estatal. -/
theorem sin_incremento_autonomico_la_cuota_del_periodo_es_la_estatal
    (l : LiquidacionDeResiduos) :
    cuotaAutonomica { l with incrementoAutonomico := 0 } =
      cuotaEstatal { l with incrementoAutonomico := 0 } := by
  simp [cuotaAutonomica, cuotaEstatal, cuotaAutonomicaDeUnaEntrega, cuotaEstatalDeUnaEntrega,
    sin_incremento_autonomico_la_cuota_es_la_estatal]

/-- [L7/2022 93.2] El incremento autonómico alcanza también la fracción inerte: 1.000 kilogramos con
  800 de inerte pasan de 5,40 a 15,40 euros con un incremento de 10 euros por tonelada. -/
theorem el_incremento_autonomico_grava_la_fraccion_inerte :
    cuotaAutonomicaDeResiduos .eximidosEnVertederoNoPeligroso 0 1000 800 = 540 ∧
      cuotaAutonomicaDeResiduos .eximidosEnVertederoNoPeligroso 1000 1000 800 = 1540 :=
  el_incremento_autonomico_alcanza_la_fraccion_inerte

/-- [L7/2022 93.1.g] [L7/2022 93.2] El incremento autonómico alcanza la línea de la coincineración,
  cuyo tipo estatal es cero: la coincineración deja de ser gratuita en la comunidad que lo aprueba. -/
theorem el_incremento_autonomico_alcanza_la_coincineracion (kilogramos : Kilogramos) :
    cuotaAutonomicaDeResiduos .coincinerados 1000 kilogramos 0 = cuotaConTipo 1000 kilogramos := by
  simp [cuotaAutonomicaDeResiduos, TieneFraccionInerte, cuotaConTipo, tipoConIncrementoAutonomico,
    tipoDeResiduos]

/-- [L7/2022 91.2] Sin gestor distinto de quien realiza el hecho imponible no hay sustitución y, por
  tanto, no hay nada que repercutir. -/
theorem sin_gestor_distinto_no_hay_nada_que_repercutir (l : LiquidacionDeResiduos)
    (h : l.gestorDistintoDeQuienRealizaElHechoImponible = false) : cuotaARepercutir l = 0 := by
  have hrepercusion : repercusionExigible l = false := by
    simp [repercusionExigible, EsExigibleLaRepercusion, h]
  simp [cuotaARepercutir, hrepercusion]

/-- [L7/2022 94.1] La cuota que se repercute es la devengada: no se repercute más de lo que se
  ingresa. -/
theorem la_cuota_repercutida_no_supera_la_devengada (l : LiquidacionDeResiduos) :
    cuotaARepercutir l ≤ cuotaAutonomica l := by
  cases h : repercusionExigible l <;> simp [cuotaARepercutir, h]

/-- [L7/2022 91] Todo supuesto tiene contribuyente, con gestor distinto o sin él. -/
theorem siempre_hay_sujeto_pasivo (l : LiquidacionDeResiduos) :
    (sujetosPasivos l).elem .contribuyente = true :=
  siempre_hay_contribuyente l.gestorDistintoDeQuienRealizaElHechoImponible

/-! ### Escenarios del depósito de residuos -/

/-- [L7/2022 93.1.a.1.º] 250 toneladas de residuos municipales en un vertedero de no peligrosos, sin
  gestor distinto de quien realiza el hecho imponible. -/
def escenarioMunicipalesEnVertedero : LiquidacionDeResiduos :=
  { instalacion := .vertederoDeNoPeligrosos
    entregas := [{ clase := .municipales, pesajes := [{ milesimasDeTonelada := 250000 }] }]
    gestorDistintoDeQuienRealizaElHechoImponible := false }

/-- [L7/2022 93.1.a.3.º.2.º] Mil kilogramos de residuos eximidos de tratamiento previo, con 800
  kilogramos de componente inerte, en una comunidad que incrementa 10 euros por tonelada. -/
def escenarioFraccionInerte : LiquidacionDeResiduos :=
  { instalacion := .vertederoDeNoPeligrosos
    entregas :=
      [{ clase := .distintosDeLosMunicipales, eximidoDeTratamientoPrevio := true,
         pesajes := [{ milesimasDeTonelada := 1000 }], kilogramosInertes := 800 }]
    incrementoAutonomico := 1000
    gestorDistintoDeQuienRealizaElHechoImponible := false }

/-- [L7/2022 93.1.d.2.º] 500 toneladas de rechazos de residuos municipales incinerados en una
  instalación D10. -/
def escenarioIncineracionD10 : LiquidacionDeResiduos :=
  { instalacion := .incineracionD10
    entregas := [{ clase := .rechazosDeMunicipales, pesajes := [{ milesimasDeTonelada := 500000 }] }] }

/-- [L7/2022 89.b] Cien toneladas que proceden de una operación sujeta que tributó efectivamente y se
  coincineran. -/
def escenarioExentoQueYaTributo : LiquidacionDeResiduos :=
  { instalacion := .coincineracion
    entregas :=
      [{ clase := .distintosDeLosMunicipales, pesajes := [{ milesimasDeTonelada := 100000 }],
         exencion := some .residuosQueYaTributaronEfectivamente,
         circunstancias := { tributaronEfectivamente := true } }] }

/-- [L7/2022 93.1.g] [L7/2022 93.2] Mil kilogramos coincinerados en una comunidad que incrementa 10
  euros por tonelada. -/
def escenarioCoincineracionConIncremento : LiquidacionDeResiduos :=
  { instalacion := .coincineracion
    entregas := [{ clase := .municipales, pesajes := [{ milesimasDeTonelada := 1000 }] }]
    incrementoAutonomico := 1000 }

-- [L7/2022 93.1.a.1.º] 250 toneladas a 40 euros por tonelada son 10.000 euros.
example : kilogramosDeLaEntrega { pesajes := [{ milesimasDeTonelada := 250000 }] } = 250000 := by decide
example : cuotaEstatal escenarioMunicipalesEnVertedero = 1000000 := by decide
example : cuotaAutonomica escenarioMunicipalesEnVertedero = 1000000 := by decide

-- [L7/2022 93.2] La misma entrega con 10 euros por tonelada de incremento autonómico paga 12.500 euros.
example : cuotaAutonomica { escenarioMunicipalesEnVertedero with incrementoAutonomico := 1000 } =
    1250000 := by decide

-- [L7/2022 93.1.a.3.º.2.º] La fracción inerte de 800 kilogramos paga 5,40 euros sin incremento y 15,40
-- con el incremento de 10 euros por tonelada.
example : cuotaEstatal escenarioFraccionInerte = 540 := by decide
example : cuotaAutonomica escenarioFraccionInerte = 1540 := by decide

-- [L7/2022 93.1.d.2.º] 500 toneladas de rechazos a 15 euros son 7.500 euros.
example : cuotaAutonomica escenarioIncineracionD10 = 750000 := by decide

-- [L7/2022 89.b] La entrega que ya tributó efectivamente no paga nada.
example : cuotaAutonomica escenarioExentoQueYaTributo = 0 := by decide

-- [L7/2022 93.1.g] [L7/2022 93.2] La coincineración es gratuita con el tipo estatal y deja de serlo
-- con el incremento autonómico: 1.000 kilogramos pasan de 0 a 10 euros.
example : cuotaAutonomica { escenarioCoincineracionConIncremento with incrementoAutonomico := 0 } = 0 := by
  decide
example : cuotaAutonomica escenarioCoincineracionConIncremento = 1000 := by decide

-- [L7/2022 94.1] Con gestor distinto se repercute la cuota devengada; sin él, nada.
example : cuotaARepercutir escenarioMunicipalesEnVertedero = 0 := by decide
example : cuotaARepercutir
    { escenarioMunicipalesEnVertedero with gestorDistintoDeQuienRealizaElHechoImponible := true } =
    1000000 := by decide

-- [L7/2022 90] El devengo de un vertedero es el depósito y el de una incineración, el tratamiento.
example : devengoDelPeriodo escenarioMunicipalesEnVertedero = .depositoEnElVertedero := by decide
example : devengoDelPeriodo escenarioIncineracionD10 = .incineracionOCoincineracion := by decide

end Residuos

/-! ## 3. Gases fluorados: de la operación al ingreso

El flujo recorre [L16/2013 5.6] (hecho imponible), [L16/2013 5.8] (exención), [L16/2013 5.9]
(devengo, con el descubrimiento de la diferencia en menos de existencias), [L16/2013 5.11] (base),
[L16/2013 5.12] y [L16/2013 5.13] (tipo por potencial de calentamiento y cuota) y [L16/2013 5.14]
(deducciones y compensación del exceso). -/

namespace Gases

/-- [L16/2013 5.6] [L16/2013 5.9] [L16/2013 5.11] Operación sobre gases fluorados con los datos que
  deciden su devengo y su cuota: los gramos entregados, la diferencia en menos de existencias
  descubierta, el potencial de calentamiento y la exención que se alega. -/
structure OperacionDeGases where
  /-- [L16/2013 5.5] Operación realizada: fabricación, importación, adquisición intracomunitaria,
    tenencia irregular o una de las no sujetas. -/
  operacion : OperacionSobreGases := .fabricacion
  /-- [L16/2013 5.11.1] Gramos de gas objeto de la entrega o puesta a disposición. -/
  gramosEntregados : Gramos := 0
  /-- [L16/2013 5.9.1] Gramos de la diferencia en menos de existencias descubierta. -/
  gramosDeLaDiferenciaEnMenos : Gramos := 0
  /-- [L16/2013 5.9.1] Se ha descubierto una diferencia en menos de existencias. -/
  diferenciaEnMenosDescubierta : Bool := false
  /-- [L16/2013 5.9.1] Hay prueba en contrario de la presunción de utilización o entrega. -/
  pruebaEnContrario : Bool := false
  /-- [L16/2013 5.9.1] Ha habido cobro total o parcial anticipado. -/
  pagoAnticipado : Bool := false
  /-- [L16/2013 5.9.3] La factura de la adquisición intracomunitaria es anterior al día 15 del mes
    siguiente. -/
  facturaAnteriorAlDiaQuince : Bool := false
  /-- [L16/2013 5.12] Potencial de calentamiento atmosférico del gas. -/
  potencialDeCalentamientoAtmosferico : Nat := 0
  /-- [L16/2013 5.12] Se conoce el potencial de calentamiento del gas contenido en el producto, equipo
    o aparato. -/
  potencialConocido : Bool := true
  /-- [L16/2013 5.8] Exención que se alega, si hay alguna. -/
  exencion : Option ExencionDeGases := none
  /-- [L16/2013 5.8] Condiciones que la exención exige. -/
  requisitos : RequisitosDeLaExencionDeGases := {}
  deriving Repr, DecidableEq

/-- [L16/2013 5.9] Momento del devengo de la operación, o nada si la operación no está sujeta. -/
def momentoDelDevengo (o : OperacionDeGases) : Option MomentoDeDevengoDeGases :=
  devengoDeGases o.operacion o.pagoAnticipado o.facturaAnteriorAlDiaQuince
    o.diferenciaEnMenosDescubierta o.pruebaEnContrario

/-- [L16/2013 5.9.1] Gramos de la diferencia en menos de existencias que entran en la base: los que la
  presunción imputa a la entrega, salvo prueba en contrario. -/
def gramosDeLaDiferenciaGravada (o : OperacionDeGases) : Gramos :=
  match o.diferenciaEnMenosDescubierta && DiferenciaEnMenosDeGasesPresumeUso o.pruebaEnContrario with
  | true => o.gramosDeLaDiferenciaEnMenos
  | false => 0

/-- [L16/2013 5.8] La operación está exenta cuando la letra alegada alcanza a la operación y se cumplen
  sus condiciones. -/
def EstaExentaLaOperacion (o : OperacionDeGases) : Bool :=
  match o.exencion with
  | some ex => ExentaDeGases ex o.operacion o.requisitos
  | none => false

/-- [L16/2013 5.9] [L16/2013 5.11.1] Gramos gravados: los entregados más la diferencia que la
  presunción imputa a la entrega, o nada si la operación no devenga o está exenta. -/
def gramosGravados (o : OperacionDeGases) : Gramos :=
  match momentoDelDevengo o with
  | none => 0
  | some _ =>
    match EstaExentaLaOperacion o with
    | true => 0
    | false => o.gramosEntregados + gramosDeLaDiferenciaGravada o

/-- [L16/2013 5.11.1] Base imponible de la operación, en gramos de gas. -/
def baseDeLaOperacion (o : OperacionDeGases) : Gramos :=
  baseImponibleDeGases (gramosGravados o)

/-- [L16/2013 5.12] [L16/2013 5.13] Cuota íntegra de la operación, con el tipo del potencial de
  calentamiento y el tipo presunto cuando se desconoce. -/
def cuotaDeLaOperacion (o : OperacionDeGases) : Centimos :=
  match o.potencialConocido with
  | true => cuotaDeGases (baseDeLaOperacion o) o.potencialDeCalentamientoAtmosferico
  | false => cuotaDeGasesConPotencialDesconocido (baseDeLaOperacion o)

/-- [L16/2013 5.16.1] Autoliquidación trimestral del impuesto sobre los gases: las operaciones del
  periodo y la deducción de los gases reenviados fuera del territorio. -/
structure LiquidacionDeGases where
  /-- Operaciones del periodo. -/
  operaciones : List OperacionDeGases := []
  /-- [L16/2013 5.14.1] Impuesto pagado por los gases enviados fuera del territorio de aplicación. -/
  impuestoPagadoPorLosGasesReenviados : Centimos := 0
  /-- [L16/2013 5.14.1] Se prueba el envío fuera del territorio de aplicación. -/
  envioFueraDelTerritorioProbado : Bool := false
  /-- [L16/2013 5.14.1] Se acredita el pago del impuesto. -/
  pagoDelImpuestoAcreditado : Bool := false
  deriving Repr, DecidableEq

/-- [L16/2013 5.13] Cuota devengada del periodo: la suma de las cuotas de las operaciones. -/
def cuotaDevengada (l : LiquidacionDeGases) : Centimos :=
  (l.operaciones.map cuotaDeLaOperacion).sum

/-- [L16/2013 5.14.1] Deducción que procede por los gases reenviados fuera del territorio. -/
def deduccionProcedente (l : LiquidacionDeGases) : Centimos :=
  deduccionDeGases l.impuestoPagadoPorLosGasesReenviados l.envioFueraDelTerritorioProbado
    l.pagoDelImpuestoAcreditado

/-- [L16/2013 5.14.1] Deducción que cabe en la cuota devengada del periodo. -/
def deduccionAplicable (l : LiquidacionDeGases) : Centimos :=
  min (deduccionProcedente l) (cuotaDevengada l)

/-- [L16/2013 5.14.1] Cuota a ingresar del periodo. -/
def cuotaTrasDeducciones (l : LiquidacionDeGases) : Centimos :=
  cuotaDevengada l - deduccionAplicable l

/-- [L16/2013 5.14.2] Exceso de deducciones que se compensa en las autoliquidaciones posteriores
  dentro de cuatro años. -/
def excesoCompensable (l : LiquidacionDeGases) : Centimos :=
  excesoDeDeducciones (deduccionProcedente l) (cuotaDevengada l)

/-- [L16/2013 5.10] Contribuyente de una operación, con la condición de almacenista y la recepción
  justificada. -/
def contribuyenteDeLaOperacion (o : OperacionDeGases) (esAlmacenista recepcionJustificada : Bool) :
    ContribuyenteDeGases :=
  contribuyenteDeGases o.operacion esAlmacenista recepcionJustificada

example : baseDeLaOperacion ({} : OperacionDeGases) = 0 := by decide
example : baseDeLaOperacion ({ gramosEntregados := 1000 } : OperacionDeGases) = 1000 := by decide
example : cuotaDeLaOperacion
    ({ gramosEntregados := 1000, potencialDeCalentamientoAtmosferico := 1430 } : OperacionDeGases) =
    2145 := by decide
example : cuotaDeLaOperacion
    ({ operacion := .reciclaje, gramosEntregados := 1000, potencialDeCalentamientoAtmosferico := 1430 } :
      OperacionDeGases) = 0 := by decide

/-- [L16/2013 5.9.1] El descubrimiento de una diferencia en menos de existencias adelanta el devengo de
  la fabricación, antes del cobro anticipado y de la entrega. -/
theorem el_descubrimiento_adelanta_el_devengo (o : OperacionDeGases) (h : o.operacion = .fabricacion)
    (hd : o.diferenciaEnMenosDescubierta = true) (hp : o.pruebaEnContrario = false) :
    momentoDelDevengo o = some .descubrimientoDeLaDiferenciaEnMenos := by
  simp [momentoDelDevengo, h, devengoDeGases, DiferenciaEnMenosDeGasesPresumeUso, hd, hp]

/-- [L16/2013 5.9.1] La diferencia descubierta entra en la base imponible: la presunción imputa esos
  gramos a la entrega y el impuesto los grava. -/
theorem el_descubrimiento_entra_en_la_base (o : OperacionDeGases) (h : o.operacion = .fabricacion)
    (hd : o.diferenciaEnMenosDescubierta = true) (hp : o.pruebaEnContrario = false)
    (hex : EstaExentaLaOperacion o = false) :
    baseDeLaOperacion o = o.gramosEntregados + o.gramosDeLaDiferenciaEnMenos := by
  simp [baseDeLaOperacion, gramosGravados, gramosDeLaDiferenciaGravada, momentoDelDevengo, h,
    devengoDeGases, DiferenciaEnMenosDeGasesPresumeUso, baseImponibleDeGases, hd, hp, hex]

/-- [L16/2013 5.9.1] Con prueba en contrario la presunción cede: el devengo vuelve a la entrega y la
  diferencia no entra en la base. -/
theorem la_prueba_en_contrario_deja_la_diferencia_fuera_de_la_base (o : OperacionDeGases)
    (hfabricacion : o.operacion = .fabricacion)
    (hp : o.pruebaEnContrario = true) (hd : o.diferenciaEnMenosDescubierta = true)
    (hex : EstaExentaLaOperacion o = false) :
    baseDeLaOperacion o = o.gramosEntregados := by
  cases hpago : o.pagoAnticipado <;>
    simp [baseDeLaOperacion, gramosGravados, gramosDeLaDiferenciaGravada, momentoDelDevengo,
      devengoDeGases, DiferenciaEnMenosDeGasesPresumeUso, baseImponibleDeGases, hfabricacion, hpago,
      hp, hd, hex]

/-- [L16/2013 5.5.5] [L16/2013 5.6.1] El reciclaje, la regeneración y la obtención de mezclas no están
  sujetos: no devengan, no tienen base y no pagan, sea cual sea el peso y el potencial del gas. -/
theorem las_operaciones_no_sujetas_no_pagan (o : OperacionDeGases)
    (h : SujetaAlImpuestoDeGases o.operacion = false) :
    momentoDelDevengo o = none ∧ baseDeLaOperacion o = 0 ∧ cuotaDeLaOperacion o = 0 := by
  have hdev : momentoDelDevengo o = none := by
    cases ho : o.operacion <;>
      simp [momentoDelDevengo, devengoDeGases, SujetaAlImpuestoDeGases, ho] at h ⊢
  have hbase : baseDeLaOperacion o = 0 := by
    simp [baseDeLaOperacion, gramosGravados, baseImponibleDeGases, hdev]
  refine ⟨hdev, hbase, ?_⟩
  cases hp : o.potencialConocido <;>
    simp [cuotaDeLaOperacion, hp, hbase, cuotaDeGases, cuotaDeGasesConPotencialDesconocido]

/-- [L16/2013 5.8] La exención que cubre la operación deja la cuota en cero. -/
theorem la_exencion_deja_la_operacion_sin_cuota (o : OperacionDeGases) (ex : ExencionDeGases)
    (hex : o.exencion = some ex) (h : ExentaDeGases ex o.operacion o.requisitos = true) :
    cuotaDeLaOperacion o = 0 := by
  have hexenta : EstaExentaLaOperacion o = true := by
    simp [EstaExentaLaOperacion, hex, h]
  have hgramos : gramosGravados o = 0 := by
    cases hdev : momentoDelDevengo o <;> simp [gramosGravados, hdev, hexenta]
  cases hp : o.potencialConocido <;>
    simp [cuotaDeLaOperacion, hp, baseDeLaOperacion, hgramos, baseImponibleDeGases, cuotaDeGases,
      cuotaDeGasesConPotencialDesconocido]

/-- [L16/2013 5.12] Con el potencial de calentamiento desconocido se grava al tope de 100 euros por
  kilogramo. -/
theorem el_potencial_desconocido_paga_el_tope (o : OperacionDeGases)
    (h : o.potencialConocido = false) :
    cuotaDeLaOperacion o = cuotaDeGases (baseDeLaOperacion o) 10000 := by
  simp [cuotaDeLaOperacion, h, el_potencial_desconocido_se_grava_al_tope]

/-- [L16/2013 5.12] [L16/2013 5.13] La cuota de la operación no supera nunca los 100 euros por
  kilogramo gravado. -/
theorem la_cuota_no_supera_cien_euros_por_kilogramo (o : OperacionDeGases) :
    cuotaDeLaOperacion o ≤ baseDeLaOperacion o * topeDelTipoDeGases / 1000 := by
  cases h : o.potencialConocido with
  | true =>
    simp only [cuotaDeLaOperacion, h]
    exact la_cuota_de_gases_no_supera_cien_euros_por_kilogramo _ _
  | false =>
    simp only [cuotaDeLaOperacion, h]
    rw [el_potencial_desconocido_se_grava_al_tope]
    exact la_cuota_de_gases_no_supera_cien_euros_por_kilogramo _ _

/-- [L16/2013 5.14.1] La deducción aplicada no supera la cuota devengada del periodo. -/
theorem la_deduccion_no_supera_la_cuota_devengada (l : LiquidacionDeGases) :
    deduccionAplicable l ≤ cuotaDevengada l :=
  Nat.min_le_right _ _

/-- [L16/2013 5.14.1] La cuota a ingresar de los gases no supera la cuota devengada. -/
theorem la_cuota_a_ingresar_no_supera_la_devengada (l : LiquidacionDeGases) :
    cuotaTrasDeducciones l ≤ cuotaDevengada l :=
  Nat.sub_le _ _

/-- [L16/2013 5.13] Sin cuota devengada no hay nada que ingresar. -/
theorem la_cuota_a_ingresar_de_cuota_nula (l : LiquidacionDeGases)
    (h : cuotaDevengada l = 0) : cuotaTrasDeducciones l = 0 := by
  simp [cuotaTrasDeducciones, deduccionAplicable, h]

/-- [L16/2013 5.14.1] Sin probar el envío y acreditar el pago no hay deducción. -/
theorem sin_prueba_ni_pago_no_hay_deduccion (l : LiquidacionDeGases)
    (h : l.envioFueraDelTerritorioProbado = false ∨ l.pagoDelImpuestoAcreditado = false) :
    cuotaTrasDeducciones l = cuotaDevengada l := by
  have hded : deduccionProcedente l = 0 := by
    unfold deduccionProcedente deduccionDeGases
    cases h with
    | inl henvio => simp [henvio]
    | inr hpago => simp [hpago]
  simp [cuotaTrasDeducciones, deduccionAplicable, hded]

/-- [L16/2013 5.14.2] El exceso de deducciones se compensa en cuatro años y no se pierde: por eso la
  deducción aplicada puede ser menor que la procedente sin que la diferencia se anule. -/
theorem el_exceso_de_deducciones_es_compensable_cuatro_anios (aniosTranscurridos : Nat)
    (h : CompensableEnPlazoDeGases aniosTranscurridos) : aniosTranscurridos ≤ 4 :=
  la_compensacion_de_gases_tiene_cuatro_anios aniosTranscurridos h

/-- [L7/2022 74.1] [L16/2013 5.9.1] La misma diferencia en menos de existencias no adelanta el devengo
  de los envases, donde el hecho sigue siendo la primera entrega, y sí el de los gases. -/
theorem el_descubrimiento_adelanta_el_devengo_de_los_gases_y_no_el_de_los_envases :
    (DiferenciaEnMenosDeGasesPresumeUso false = true ∧
        devengoDeGases .fabricacion false false true = some .descubrimientoDeLaDiferenciaEnMenos) ∧
      (DiferenciaEnMenosPresumeEntrega false = true ∧
        Devengo .fabricacion false false = .primeraEntregaOPuestaADisposicion) := by
  decide

/-! ### Escenarios de los gases fluorados -/

/-- [L16/2013 5.6.1] Fabricación y primera entrega de 100 kilogramos de un hidrofluorocarburo con
  potencial de calentamiento 1.430. -/
def escenarioFabricacion : LiquidacionDeGases :=
  { operaciones :=
      [{ operacion := .fabricacion, gramosEntregados := 100000,
         potencialDeCalentamientoAtmosferico := 1430 }] }

/-- [L16/2013 5.9.1] El mismo fabricante descubre que le faltan 20 kilogramos de existencias y no
  acredita ninguna prueba en contrario. -/
def escenarioConDescubrimiento : LiquidacionDeGases :=
  { operaciones :=
      [{ operacion := .fabricacion, gramosEntregados := 100000,
         gramosDeLaDiferenciaEnMenos := 20000, diferenciaEnMenosDescubierta := true,
         potencialDeCalentamientoAtmosferico := 1430 }] }

/-- [L16/2013 5.9.1] El mismo descubrimiento con prueba en contrario: la merma se debió a una fuga
  acreditada. -/
def escenarioConPruebaEnContrario : LiquidacionDeGases :=
  { operaciones :=
      [{ operacion := .fabricacion, gramosEntregados := 100000,
         gramosDeLaDiferenciaEnMenos := 20000, diferenciaEnMenosDescubierta := true,
         pruebaEnContrario := true, potencialDeCalentamientoAtmosferico := 1430 }] }

/-- [L16/2013 5.12] Importación de 100 kilogramos de un gas contenido en equipos cuyo potencial de
  calentamiento se desconoce. -/
def escenarioPotencialDesconocido : LiquidacionDeGases :=
  { operaciones :=
      [{ operacion := .importacion, gramosEntregados := 100000, potencialConocido := false }] }

/-- [L16/2013 5.8.1.c] Fabricación de 100 kilogramos destinados a equipos militares, con el destino
  acreditado. -/
def escenarioExentoParaEquiposMilitares : LiquidacionDeGases :=
  { operaciones :=
      [{ operacion := .fabricacion, gramosEntregados := 100000,
         potencialDeCalentamientoAtmosferico := 1430,
         exencion := some .equiposMilitares,
         requisitos := { destinoEfectivoAcreditado := true } }] }

/-- [L16/2013 5.14.1] La misma fabricación de 2.145 euros con 500 euros de impuesto pagado por gases
  reenviados fuera del territorio, cuyo envío y pago se acreditan. -/
def escenarioConDeduccion : LiquidacionDeGases :=
  { escenarioFabricacion with
    impuestoPagadoPorLosGasesReenviados := euros 500,
    envioFueraDelTerritorioProbado := true,
    pagoDelImpuestoAcreditado := true }

-- [L16/2013 5.12] [L16/2013 5.13] 100 kilogramos con potencial 1.430 son 2.145 euros.
example : cuotaDevengada escenarioFabricacion = 214500 := by decide
example : cuotaTrasDeducciones escenarioFabricacion = 214500 := by decide

-- [L16/2013 5.9.1] El descubrimiento de 20 kilogramos añade 429 euros: la base pasa a 120 kilogramos y
-- la cuota a 2.574 euros.
example : baseDeLaOperacion
    ({ gramosEntregados := 100000, gramosDeLaDiferenciaEnMenos := 20000, diferenciaEnMenosDescubierta := true } :
      OperacionDeGases) = 120000 := by decide
example : cuotaDevengada escenarioConDescubrimiento = 257400 := by decide
example : cuotaDevengada escenarioConPruebaEnContrario = 214500 := by decide

-- [L16/2013 5.12] El potencial desconocido se grava al tope: 100 kilogramos son 10.000 euros.
example : cuotaDevengada escenarioPotencialDesconocido = 1000000 := by decide

-- [L16/2013 5.8.1.c] La exención de los equipos militares deja la cuota en cero.
example : cuotaDevengada escenarioExentoParaEquiposMilitares = 0 := by decide

-- [L16/2013 5.14.1] La deducción de 500 euros deja 1.645 euros a ingresar.
example : cuotaTrasDeducciones escenarioConDeduccion = 164500 := by decide
example : excesoCompensable escenarioConDeduccion = 0 := by decide

-- [L16/2013 5.14.1] Sin acreditar el pago no hay deducción: los 500 euros no se restan.
example : cuotaTrasDeducciones { escenarioConDeduccion with pagoDelImpuestoAcreditado := false } =
    214500 := by
  decide

-- [L16/2013 5.9.1] El mismo descubrimiento devenga en el momento de descubrirlo y no en la entrega.
example : momentoDelDevengo ({ operacion := .fabricacion, diferenciaEnMenosDescubierta := true } :
    OperacionDeGases) = some .descubrimientoDeLaDiferenciaEnMenos := by decide
example : momentoDelDevengo
    ({ operacion := .fabricacion, diferenciaEnMenosDescubierta := true, pruebaEnContrario := true } :
      OperacionDeGases) = some .primeraEntregaOUtilizacionPorElFabricante := by decide

end Gases

/-! ## 4. Impuesto sobre el valor de la producción de la energía eléctrica: de la instalación al
ingreso

El flujo recorre [L15/2012 4.2] (producción en barras de central), [L15/2012 6.1] y [L15/2012 6.2]
(base por instalación y valor de mercado entre vinculadas), [L15/2012 8] y [L15/2012 9] (tipo y cuota
íntegra) y [L15/2012 10] (autoliquidación de noviembre, pagos fraccionados y dispensa con tipo cero).
-/

namespace IVPEE

/-- [L15/2012 4.2] [L15/2012 6.1] Instalación productora: la energía medida en bornes de alternador y
  sus mermas, las retribuciones que le corresponden y, si hay vinculación, el valor de mercado. -/
structure InstalacionElectrica where
  /-- [L15/2012 4.2] Energía medida en bornes de alternador. -/
  medidaEnBornesDeAlternador : Nat := 0
  /-- [L15/2012 4.2] Consumos auxiliares de generación. -/
  consumosAuxiliares : Nat := 0
  /-- [L15/2012 4.2] Pérdidas hasta el punto de conexión a la red. -/
  perdidasHastaLaConexion : Nat := 0
  /-- [L15/2012 6.1] Retribuciones de todos los regímenes económicos que corresponda percibir por la
    instalación. -/
  retribuciones : List Centimos := []
  /-- [L15/2012 6.1] La producción se retribuye entre personas o entidades vinculadas. -/
  vinculadas : Bool := false
  /-- [L15/2012 6.1] Valor de mercado de la producción de la instalación. -/
  valorDeMercado : Centimos := 0
  deriving Repr, DecidableEq

/-- [L15/2012 4.2] Producción en barras de central de la instalación. -/
def produccionDeLaInstalacion (i : InstalacionElectrica) : Nat :=
  produccionEnBarrasDeCentral i.medidaEnBornesDeAlternador i.consumosAuxiliares
    i.perdidasHastaLaConexion

/-- [L15/2012 6.1] Base imponible de la instalación: las retribuciones que corresponda percibir, que
  entre vinculadas no bajan del valor de mercado. -/
def baseDeLaInstalacion (i : InstalacionElectrica) : Centimos :=
  retribucionComputable i.vinculadas (baseImponibleDelIVPEE i.retribuciones) i.valorDeMercado

/-- [L15/2012 7] [L15/2012 10.1] Autoliquidación del contribuyente: las instalaciones, el año del
  devengo, los pagos fraccionados ya realizados y los datos que fijan el periodo impositivo. -/
structure LiquidacionDelIVPEE where
  /-- Instalaciones del contribuyente con actividad. -/
  instalaciones : List InstalacionElectrica := []
  /-- [L15/2012 7.1] Año natural del periodo impositivo. -/
  anio : Nat := 2026
  /-- [L15/2012 10.3] Pagos fraccionados ya realizados, que se descuentan. -/
  pagosFraccionadosRealizados : Centimos := 0
  /-- [L15/2012 7.1] Días del año natural del periodo. -/
  diasDelAnio : Nat := 365
  /-- [L15/2012 7.1] Se ha cesado en la actividad. -/
  hayCese : Bool := false
  /-- [L15/2012 7.1] Día del cese en la actividad. -/
  diaDelCese : Nat := 0
  /-- [L15/2012 7.2] Mes en que se produce el devengo, que fija el año de la autoliquidación. -/
  mesDeDevengo : Nat := 12
  deriving Repr, DecidableEq

/-- [L15/2012 6.2] Base imponible del contribuyente: la suma de las bases de sus instalaciones. -/
def baseTotal (l : LiquidacionDelIVPEE) : Centimos :=
  (l.instalaciones.map baseDeLaInstalacion).sum

/-- [L15/2012 9] Cuota íntegra del periodo. -/
def cuotaIntegra (l : LiquidacionDelIVPEE) (c : Criterios := {}) : Centimos :=
  cuotaIntegraDelIVPEE (baseTotal l) l.anio c.delModulo

/-- [L15/2012 10.3] Cuota a ingresar en la autoliquidación: la cuota íntegra minorada en los pagos
  fraccionados ya realizados, sin que pueda ser negativa. -/
def cuotaAIngresar (l : LiquidacionDelIVPEE) (c : Criterios := {}) : Centimos :=
  match hayQueLiquidarElIVPEE l.anio c.delModulo with
  | true => cuotaIntegra l c - min l.pagosFraccionadosRealizados (cuotaIntegra l c)
  | false => 0

/-- [L15/2012 7.2] Día del devengo del periodo impositivo. -/
def diaDeDevengo (l : LiquidacionDelIVPEE) : Nat :=
  diaDeDevengoDelIVPEE l.diasDelAnio l.hayCese l.diaDelCese

/-- [L15/2012 10.1] Año en que se presenta la autoliquidación de noviembre posterior al devengo. -/
def anioDeLaAutoliquidacion (l : LiquidacionDelIVPEE) : Nat :=
  anioDeLaAutoliquidacionDelIVPEE l.anio l.mesDeDevengo

example : produccionDeLaInstalacion ({} : InstalacionElectrica) = 0 := by decide
example : produccionDeLaInstalacion
    ({ medidaEnBornesDeAlternador := 1000, consumosAuxiliares := 50, perdidasHastaLaConexion := 25 } :
      InstalacionElectrica) = 925 := by decide
example : baseDeLaInstalacion
    ({ retribuciones := [euros 100, euros 200] } : InstalacionElectrica) = euros 300 := by decide
example : baseDeLaInstalacion
    ({ retribuciones := [euros 100], vinculadas := true, valorDeMercado := euros 150 } :
      InstalacionElectrica) = euros 150 := by decide

/-- [L15/2012 6.1] Sin vinculación la base es la suma de las retribuciones pactadas. -/
theorem la_base_es_la_suma_de_las_retribuciones (i : InstalacionElectrica)
    (h : i.vinculadas = false) :
    baseDeLaInstalacion i = baseImponibleDelIVPEE i.retribuciones := by
  simp [baseDeLaInstalacion, h, sin_vinculacion_manda_lo_pactado]

/-- [L15/2012 6.1] Entre vinculadas la base no baja del valor de mercado. -/
theorem entre_vinculadas_la_base_no_baja_del_valor_de_mercado (i : InstalacionElectrica) :
    i.valorDeMercado ≤ baseDeLaInstalacion { i with vinculadas := true } :=
  entre_vinculadas_se_computa_al_menos_el_valor_de_mercado _ _

/-- [L15/2012 6.1] Entre vinculadas tampoco se rebaja lo pactado si supera el valor de mercado. -/
theorem entre_vinculadas_no_se_rebaja_lo_pactado_de_la_instalacion (i : InstalacionElectrica) :
    baseImponibleDelIVPEE i.retribuciones ≤ baseDeLaInstalacion { i with vinculadas := true } :=
  entre_vinculadas_no_se_rebaja_lo_pactado _ _

/-- [L15/2012 6.2] La base del contribuyente se obtiene sumando las bases determinadas para cada una
  de sus instalaciones. -/
theorem la_base_del_contribuyente_es_la_suma_de_sus_instalaciones (l : LiquidacionDelIVPEE) :
    baseTotal l = (l.instalaciones.map baseDeLaInstalacion).sum := rfl

/-- [L15/2012 9] La cuota a ingresar no supera la cuota íntegra. -/
theorem la_cuota_a_ingresar_no_supera_la_integra (l : LiquidacionDelIVPEE) (c : Criterios) :
    cuotaAIngresar l c ≤ cuotaIntegra l c := by
  cases h : hayQueLiquidarElIVPEE l.anio c.delModulo <;> simp [cuotaAIngresar, h]

/-- [L15/2012 10.3] Sin pagos fraccionados se ingresa la cuota íntegra, salvo que no haya que
  autoliquidar. -/
theorem sin_pagos_fraccionados_se_ingresa_la_cuota_integra (l : LiquidacionDelIVPEE) (c : Criterios)
    (hpagos : l.pagosFraccionadosRealizados = 0)
    (hliquida : hayQueLiquidarElIVPEE l.anio c.delModulo = true) :
    cuotaAIngresar l c = cuotaIntegra l c := by
  simp [cuotaAIngresar, hliquida, hpagos]

/-- [L15/2012 10.3] Los pagos fraccionados que superan la cuota íntegra dejan la autoliquidación en
  cero, no en un saldo a devolver: el precepto manda deducir, no devolver. -/
theorem los_pagos_que_superan_la_cuota_dejan_la_liquidacion_en_cero (l : LiquidacionDelIVPEE)
    (c : Criterios) (h : cuotaIntegra l c ≤ l.pagosFraccionadosRealizados) :
    cuotaAIngresar l c = 0 := by
  have hmin : min l.pagosFraccionadosRealizados (cuotaIntegra l c) = cuotaIntegra l c :=
    Nat.min_eq_right h
  cases hliquida : hayQueLiquidarElIVPEE l.anio c.delModulo with
  | false => simp [cuotaAIngresar, hliquida]
  | true => simp [cuotaAIngresar, hliquida, hmin]

/-- [L15/2012 9] Sin cuota íntegra no hay nada que ingresar. -/
theorem la_cuota_a_ingresar_de_cuota_nula (l : LiquidacionDelIVPEE) {c : Criterios}
    (h : cuotaIntegra l c = 0) : cuotaAIngresar l c = 0 := by
  cases hliquida : hayQueLiquidarElIVPEE l.anio c.delModulo with
  | false => simp [cuotaAIngresar, hliquida]
  | true => simp [cuotaAIngresar, hliquida, h]

/-- [L15/2012 7.2] El devengo cierra el periodo impositivo: el último día del año natural o el del
  cese. -/
theorem el_devengo_cierra_el_periodo (l : LiquidacionDelIVPEE) :
    diaDeDevengo l =
      diasDelPeriodoImpositivoDelIVPEE l.diasDelAnio l.hayCese l.diaDelCese := rfl

/-- [L15/2012 10.6] Desde 2028 no se autoliquida ni se ingresa nada: el tipo es del 0 por ciento con
  vigencia indefinida. -/
theorem desde_dos_mil_veintiocho_no_se_ingresa_nada (l : LiquidacionDelIVPEE)
    (c : Criterios) (h : 2028 ≤ l.anio) : cuotaAIngresar l c = 0 := by
  simp [cuotaAIngresar, desde_dos_mil_veintiocho_no_hay_que_liquidar l.anio h c.delModulo]

/-- [L15/2012 4.2] La producción en barras de central no supera la energía medida en bornes de
  alternador. -/
theorem la_produccion_no_supera_los_bornes (i : InstalacionElectrica) :
    produccionDeLaInstalacion i ≤ i.medidaEnBornesDeAlternador :=
  la_produccion_en_barras_no_supera_los_bornes _ _ _

/-! ### Escenarios del IVPEE -/

/-- [L15/2012 6.1] Una instalación con un millón de euros de retribuciones en 2026. -/
def escenarioUnaInstalacion : LiquidacionDelIVPEE :=
  { instalaciones := [{ retribuciones := [euros 1000000] }], anio := 2026 }

/-- [L15/2012 10.3] La misma instalación con 40.000 euros de pagos fraccionados ya realizados. -/
def escenarioConPagosFraccionados : LiquidacionDelIVPEE :=
  { escenarioUnaInstalacion with pagosFraccionadosRealizados := euros 40000 }

/-- [L15/2012 6.2] Dos instalaciones de 100.000 euros cada una en 2027. -/
def escenarioDosInstalaciones2027 : LiquidacionDelIVPEE :=
  { instalaciones :=
      [{ retribuciones := [euros 100000] }, { retribuciones := [euros 100000] }], anio := 2027 }

/-- [L15/2012 7.1] Instalación que cesa el 30 de junio de 2026 con 500.000 euros de retribuciones. -/
def escenarioConCese : LiquidacionDelIVPEE :=
  { instalaciones := [{ retribuciones := [euros 500000] }], anio := 2026, hayCese := true,
    diaDelCese := 181, mesDeDevengo := 6 }

-- [L15/2012 8] [L15/2012 9] Un millón de euros al 7 por ciento son 70.000 euros.
example : baseTotal escenarioUnaInstalacion = euros 1000000 := by decide
example : cuotaIntegra escenarioUnaInstalacion = euros 70000 := by decide
example : cuotaAIngresar escenarioUnaInstalacion = euros 70000 := by decide

-- [L15/2012 10.3] Con 40.000 euros pagados a cuenta quedan 30.000 euros a ingresar.
example : cuotaAIngresar escenarioConPagosFraccionados = euros 30000 := by decide

-- [L15/2012 8] En 2027 el tipo es del 3,5 por ciento: 200.000 euros de base dan 7.000 euros.
example : cuotaIntegra escenarioDosInstalaciones2027 = euros 7000 := by decide

-- [L15/2012 7.1] [L15/2012 7.2] [L15/2012 10.1] El cese en junio cierra el periodo ese día y
-- adelanta la autoliquidación al noviembre del mismo año.
example : diaDeDevengo escenarioConCese = 181 := by decide
example : anioDeLaAutoliquidacion escenarioConCese = 2026 := by decide

-- [L15/2012 10.6] Desde 2028 no hay nada que ingresar; en 2027 el tipo es del 3,5 por ciento.
example : cuotaAIngresar { escenarioUnaInstalacion with anio := 2028 } = 0 := by decide
example : cuotaAIngresar { escenarioUnaInstalacion with anio := 2027 } = euros 35000 := by decide

-- [L15/2012 10.3] Unos pagos que superan la cuota no generan devolución: la cuota a ingresar es cero.
example : cuotaAIngresar { escenarioUnaInstalacion with pagosFraccionadosRealizados := euros 100000 } =
    0 := by decide

-- [L15/2012 10.3] Con más de 500.000 euros de producción del año anterior se presentan los cuatro
-- pagos fraccionados; sin superarlos, solo el de noviembre.
example : pagosFraccionadosExigibles (euros 500000) = [11] := by decide
example : pagosFraccionadosExigibles (euros 600000) = [5, 9, 11, 2] := by decide

end IVPEE

/-! ## 5. Integración: las cuatro figuras en un mismo contribuyente

Cada figura tiene su propia autoliquidación y su propio periodo. El grupo suma las cuatro para
comprobar que el flujo de una no alimenta la base de otra y que una devolución no se compensa con la
cuota de un tributo distinto. -/

namespace Integracion

/-- Un contribuyente con las cuatro figuras del módulo: envases, depósito de residuos, gases fluorados
  e IVPEE. -/
structure GrupoMedioambiental where
  /-- [L7/2022 82.1] Autoliquidación de los envases. -/
  envases : Envases.LiquidacionDeEnvases := {}
  /-- [L7/2022 95.2] Autoliquidación del depósito de residuos. -/
  residuos : Residuos.LiquidacionDeResiduos := {}
  /-- [L16/2013 5.16.1] Autoliquidación de los gases fluorados. -/
  gases : Gases.LiquidacionDeGases := {}
  /-- [L15/2012 10.1] Autoliquidación del IVPEE. -/
  ivpee : IVPEE.LiquidacionDelIVPEE := {}
  deriving Repr, DecidableEq

/-- Total a ingresar por las cuatro figuras: cada una con su cuota, sin compensaciones entre ellas. -/
def totalAIngresar (g : GrupoMedioambiental) : Centimos :=
  Envases.cuotaAIngresar g.envases + Residuos.cuotaAutonomica g.residuos +
    Gases.cuotaTrasDeducciones g.gases + IVPEE.cuotaAIngresar g.ivpee

/-- Total que el contribuyente espera recuperar: el saldo a favor de los envases del último periodo del
  año natural. -/
def totalADevolver (g : GrupoMedioambiental) : Centimos :=
  Envases.saldoADevolver g.envases

/-- [L7/2022 82.1] [L15/2012 10.1] [L16/2013 5.16.1] El total del grupo es la suma de las cuatro
  autoliquidaciones: ninguna figura se calcula sobre la cuota de otra. -/
theorem el_total_es_la_suma_de_las_cuatro_figuras (g : GrupoMedioambiental) :
    totalAIngresar g =
      Envases.cuotaAIngresar g.envases + Residuos.cuotaAutonomica g.residuos +
        Gases.cuotaTrasDeducciones g.gases + IVPEE.cuotaAIngresar g.ivpee := rfl

/-- [L7/2022 80.4] La devolución del saldo a favor de los envases no se compensa con la cuota de las
  demás figuras: cuando el saldo se devuelve, la cuota de envases a ingresar es cero y el total no la
  descuenta de los otros tributos. -/
theorem la_devolucion_de_envases_no_se_compensa_con_las_otras_figuras (g : GrupoMedioambiental)
    (h : Envases.cuotaAIngresar g.envases = 0) :
    totalAIngresar g =
      Residuos.cuotaAutonomica g.residuos +
        (Gases.cuotaTrasDeducciones g.gases + IVPEE.cuotaAIngresar g.ivpee) := by
  unfold totalAIngresar
  rw [h, Nat.zero_add, Nat.add_assoc]

/-- [L7/2022 80.1] Un grupo sin actividad en las cuatro figuras no ingresa nada. -/
theorem sin_actividad_no_se_ingresa_nada (g : GrupoMedioambiental)
    (henvases : Envases.cuotaIntegra g.envases = 0) (hresiduos : g.residuos.entregas = [])
    (hgases : g.gases.operaciones = []) (hivpee : IVPEE.cuotaIntegra g.ivpee = 0) :
    totalAIngresar g = 0 := by
  have hcuotaEnvases : Envases.cuotaAIngresar g.envases = 0 :=
    Envases.la_cuota_a_ingresar_de_cuota_nula g.envases henvases
  have hcuotaResiduos : Residuos.cuotaAutonomica g.residuos = 0 := by
    simp [Residuos.cuotaAutonomica, hresiduos]
  have hcuotaGases : Gases.cuotaTrasDeducciones g.gases = 0 := by
    have hdevengada : Gases.cuotaDevengada g.gases = 0 := by
      simp [Gases.cuotaDevengada, hgases]
    exact Gases.la_cuota_a_ingresar_de_cuota_nula g.gases hdevengada
  have hcuotaIVPEE : IVPEE.cuotaAIngresar g.ivpee = 0 :=
    IVPEE.la_cuota_a_ingresar_de_cuota_nula g.ivpee hivpee
  simp [totalAIngresar, hcuotaEnvases, hcuotaResiduos, hcuotaGases, hcuotaIVPEE]

/-- [L7/2022 78] [L7/2022 93.1.a.1.º] [L16/2013 5.12] [L15/2012 9] El grupo con las cuatro actividades
  de los escenarios: 337,50 € de envases, 10.000 € de residuos, 2.145 € de gases y 30.000 € de IVPEE.
-/
def escenarioDelGrupo : GrupoMedioambiental :=
  { envases := Envases.escenarioFabricacion
    residuos := Residuos.escenarioMunicipalesEnVertedero
    gases := Gases.escenarioFabricacion
    ivpee := IVPEE.escenarioConPagosFraccionados }

example : totalAIngresar escenarioDelGrupo = 4248250 := by decide

-- [L7/2022 80.4] Con el exceso del último periodo, la devolución es de 162,50 € y la cuota de envases
-- queda en cero: el grupo ingresa 42.145,00 €, los 10.000 € de residuos, los 2.145 € de gases y los
-- 30.000 € del IVPEE, sin que la devolución descuente nada de esas tres cuotas.
example : totalADevolver { escenarioDelGrupo with envases := Envases.escenarioDelUltimoPeriodo } =
    16250 := by decide
example : totalAIngresar { escenarioDelGrupo with envases := Envases.escenarioDelUltimoPeriodo } =
    4214500 := by decide

end Integracion

end LeyEspanola.OtrosTributos.FlujosMedioambientales
