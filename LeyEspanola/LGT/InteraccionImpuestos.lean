import LeyEspanola.LGT.Tipos
import LeyEspanola.LGT.ObligacionesYRecargos
import LeyEspanola.LGT.Recaudacion
import LeyEspanola.LGT.Prescripcion
import LeyEspanola.LGT.GestionTributaria
import LeyEspanola.LGT.SancionesPrincipiosYCuantificacion
import LeyEspanola.LGT.SancionesTipificacionYProcedimiento
import LeyEspanola.IRPF.Tipos
import LeyEspanola.IRPF.CuotaYEscalas
import LeyEspanola.IRPF.Gestion
import LeyEspanola.IVA.Tipos
import LeyEspanola.IVA.HechoImponible
import LeyEspanola.IVA.BaseSujetosYTipos
import LeyEspanola.IVA.DeduccionesYProrrata
import LeyEspanola.IVA.GestionYObligaciones
import LeyEspanola.IS.Tipos
import LeyEspanola.IS.TiposCuotaYDeducciones
import LeyEspanola.IS.GestionYRetenciones
import LeyEspanola.ITPAJD.Tipos
import LeyEspanola.ITPAJD.TransmisionesYActosJuridicos
import LeyEspanola.ISD.Tipos
import LeyEspanola.ISD.SucesionesYDonaciones

/-!
# Interacción entre impuestos: escenarios transversales de IRPF, IVA, IS, ISD e ITP y AJD bajo la LGT

Este módulo no formaliza preceptos nuevos. Encadena, en escenarios de extremo a extremo, lo que cada
ley declara por separado, para comprobar que una cuota calculada con la ley de cada impuesto entra sin
contradicción en los procedimientos de la Ley 58/2003: que el importe que un módulo calcula es el que
el otro exige, que el plazo de un tributo abre el cómputo de la prescripción común, que el devengo del
IVA decide la sujeción al transmisiones patrimoniales onerosas y al ISD, y que los recargos y sanciones
de la LGT se aplican a cuotas ajenas a ella sin doble cómputo.

Los cinco flujos se formalizan con las definiciones de los módulos del impuesto correspondiente, sin
redefinir nada:

1. Cuota de IRPF presentada fuera de plazo sin requerimiento previo ([LIRPF 62], [LIRPF 79],
   [LIRPF 97.1] y [LGT 27]): la cuota líquida total se obtiene de las escalas estatal y autonómica, la
   cuota diferencial del art. 79 fija el importe a ingresar, el art. 97.1 lo confirma como resultado
   «a ingresar» y el recargo del art. 27.2 se calcula sobre ese importe.
2. La misma cuota de IRPF presentada tarde y sin ingresar: el recargo del [LGT 27] y el del [LGT 28]
   sobre el mismo importe, con el inicio del período ejecutivo del [LGT 161.1.b)] y la base del art. 27.3.
3. Cuota de IVA impagada en período voluntario ([LIVA 99.Uno], [LIVA 167.Uno] y [LGT 28]): la cuota
   diferencial del período pasa a ser deuda no ingresada, el período ejecutivo arranca por el
   [LGT 161.1.b)], la providencia de apremio del [LGT 167.1] lo ejecuta y las cargas del [LGT 161.4]
   se suman al recargo del art. 28.
4. Regularización de una cuota de IS ([LIS 29.1], [LIS 124.1], [LIS 125.3], [LGT 66], [LGT 67.1] y
   [LGT 191]): el fin del plazo de declaración del art. 124.1 abre el cómputo de la prescripción de
   cuatro años, que decide si la regularización es posible, y la cuota regularizada es la base de la
   sanción del art. 191, con la reducción del [LGT 188.1].
5. La frontera entre el IVA y los conceptos de transmisiones patrimoniales onerosas (TPO) y del ISD
   ([LIVA 4.Uno], [LIVA 4.Cuatro], [LITPAJD 7.5], [LISD 1] y [LISD 3.1]): una operación onerosa sujeta
   al IVA no tributa por TPO, una entrega de inmueble exenta de IVA sí, y una transmisión lucrativa a
   una persona física queda fuera del IVA y sujeta al ISD.

Cada escenario se declara como `structure` con valores por defecto y sus magnitudes se calculan con
`def` sobre las definiciones importadas, de modo que un `example ... := by decide` comprueba el
resultado completo de la cadena.

## Desajustes del modelo y lagunas encontrados

Desajuste del modelo: el modelo del plazo del tributo y el de la prescripción no comparten tipo de
fecha. `IS.Fecha` es una fecha del calendario gregoriano, y el módulo de gestión del IS la mueve con
`diasDelMes`, `bisiesto` y `sumarMeses`; `Prescripcion.FechaAnual` reduce la fecha al año y al día del
año sobre años de 365 días. No hay ninguna función que lleve de una a otra, y el
[LGT 67.1] necesita precisamente el fin del plazo reglamentario que fija la ley del tributo. Este
módulo lo resuelve con `diaDelAnio` y `fechaAnual`, y la comprobación debería vivir en el módulo del
art. 67 o en el núcleo común.
Caso: la declaración del IS del período que concluye el 31 de diciembre de 2024 vence el 25 de julio de
2025, día 206 del año; el cómputo del art. 67.1 empieza el día 207 y el derecho a determinar la deuda
prescribe el día 207 de 2029. Si la conversión se hiciera a ojo, el día del año podría desplazarse y
adelantar o retrasar un año la prescripción.
Fuente: art. 67.1 de la Ley 58/2003 (BOE-A-2003-23186) y art. 124.1 de la Ley 27/2014
(BOE-A-2014-12328).

Fricción: la frontera entre el IVA y el concepto «transmisiones patrimoniales onerosas» está modelada
dos veces y con criterios distintos. `ITPAJD.TransmisionesYActosJuridicos.NoSujetaPorIVA` (art. 7.5 de
la Ley del ITP y AJD) declara no sujeta la operación cuando el transmitente es empresario **o** la
operación está sujeta al IVA; `IVA.HechoImponible.sujetaAlConcepto` (art. 4.Cuatro de la Ley del IVA)
solo mira la sujeción al IVA. Las dos lecturas coinciden en los casos corrientes —operación sujeta y
entrega de inmueble exenta— y discrepan cuando el transmitente es empresario pero la operación no está
sujeta al IVA: el módulo del ITP la declara no sujeta y el del IVA la declara sujeta al concepto.
Este módulo comprueba la coincidencia y deja constancia de la discrepancia sin decidirla.
Caso: un empresario entrega un bien mueble en una operación que no resulta sujeta al IVA por las
circunstancias concurrentes: `NoSujetaPorIVA { transmitenteEmpresarioOProfesional := true } = true` y
`sujetaAlConcepto { sujetaAlImpuesto := false } .transmisionesPatrimonialesOnerosas = true`.
Fuente: art. 7.5 del Real Decreto Legislativo 1/1993 (BOE-A-1993-25359), en la redacción del art. 6 de
la Ley 11/2021, de 9 de julio, y art. 4.Cuatro de la Ley 37/1992 (BOE-A-1992-28740).

Interpretación: la cuota que la autoliquidación del IVA arroja a ingresar es la cuota diferencial del
art. 99.Uno truncada en cero. El precepto define la diferencia con signo —positiva si hay saldo a favor
del sujeto pasivo y negativa si queda cuota a ingresar— y no fija qué se declara cuando el saldo es a
favor; este módulo toma como deuda no ingresada solo la parte no negativa, de modo que un saldo a favor
no abre período ejecutivo ni devenga el recargo del art. 28.
Caso: con 2.100 € devengados y 1.000 € deducibles, la cuota diferencial es −1.100 € y hay 1.100 € a
ingresar; con 1.000 € devengados y 2.100 € deducibles la cuota diferencial es +1.100 €, no hay deuda a
ingresar y no procede el apremio.
Fuente: art. 99.Uno de la Ley 37/1992 (BOE-A-1992-28740) y art. 161.1.b) de la Ley 58/2003
(BOE-A-2003-23186).

Simplificación: la fecha del art. 67.1 se obtiene convirtiendo la fecha de vencimiento del tributo en
el día del año del calendario gregoriano y contando después años de 365 días, como hace
`Prescripcion.FechaAnual`. Los años bisiestos intermedios no desplazan el vencimiento porque el modelo
del art. 67 cuenta el mismo día del año y no días corridos.
Caso: el 25 de julio de 2025 es el día 206 del año —31 + 28 + 31 + 30 + 31 + 30 + 25—; el cómputo
empieza el día 207 de 2025 y vence el día 207 de 2029, aunque entre 2025 y 2029 haya el 29 de febrero de
2028.
Fuente: art. 67.1 de la Ley 58/2003 (BOE-A-2003-23186) y art. 30.4 de la Ley 39/2015
(BOE-A-2015-10565), que computa los plazos «de fecha a fecha».

Simplificación: los importes de los cinco impuestos que intervienen se manejan como `Nat` en céntimos,
porque los módulos del IRPF, del IVA, del IS, del ITP y AJD y del ISD declaran `Centimos := Nat` y
`euros n = n * 100`; la conversión entre ellos es la identidad y no hay una función que la exprese. La
aritmética es exacta y decidible y no hay redondeo común entre leyes, aunque cada una trunca al céntimo.
Caso: una cuota de IRPF de 3.091 € calculada con las dos escalas se pasa al art. 27 como `309100`
céntimos, y el recargo del 15 por ciento da `46365` céntimos, no `46350` ni `46366`.
Fuente: arts. 62, 79 y 97.1 de la Ley 35/2006 (BOE-A-2006-20764); art. 27.2 de la Ley 58/2003
(BOE-A-2003-23186).

Laguna: el [LGT 27.2] excluye las sanciones que «hubieran podido exigirse» por la presentación
extemporánea, mientras que el [LGT 191.6] califica de leve la infracción cuando la falta de ingreso se
regulariza en una autoliquidación posterior sin requerimiento previo. Ninguno de los dos preceptos dice
cuál manda cuando concurren: el modelo de la LGT tiene las dos reglas en módulos distintos —
`SancionesTipificacionYProcedimiento.esInfraccion191` excluye la infracción y `calificar` la degrada—
y este módulo usa la exclusión, que es la lectura del art. 191.1 («sin regularizar»), sin decidir el
caso del art. 191.6.
Caso: contribuyente que presenta fuera de plazo la autoliquidación del IRPF sin ingreso: con la lectura
adoptada no hay sanción del art. 191 y solo se exige el recargo del art. 27; si se aplicara el art.
191.6 habría además una multa del 50 por ciento sobre la cuantía no ingresada.
Fuente: arts. 27.2 y 191.1 y 191.6 de la Ley 58/2003 (BOE-A-2003-23186).
-/

namespace LeyEspanola.LGT.InteraccionImpuestos

open LeyEspanola
open LeyEspanola.LGT

/-! ## Puentes entre los módulos

Los módulos de cada ley declaran sus propios tipos de fecha y sus propios indicadores; el encadenamiento
necesita dos conversiones explícitas: la fecha del IS a la fecha anual de la prescripción y la actuación
administrativa del art. 27.1 al indicador que el art. 27.2 usa para excluir el recargo. -/

/-- Días que preceden al mes `m` del año `anio`, contando desde el 1 de enero: `0` para enero. -/
def diasAntesDelMes (anio : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => diasAntesDelMes anio n + IS.GestionYRetenciones.diasDelMes anio (n + 1)

/-- [LGT 67.1] Día del año (de 1 a 366) de una fecha del calendario gregoriano del IS, que es el dato
que necesita el cómputo de la prescripción. -/
def diaDelAnio (f : IS.Fecha) : Nat :=
  diasAntesDelMes f.anio (f.mes - 1) + f.dia

/-- [LGT 67.1] Fecha del art. 67 a partir de una fecha del calendario del IS. -/
def fechaAnual (f : IS.Fecha) : Prescripcion.FechaAnual :=
  ⟨f.anio, diaDelAnio f⟩

/-- [LGT 27.1] La actuación administrativa del art. 27.1, leída como el indicador booleano que el
art. 27.2 usa para excluir el recargo. Es la misma condición, expresada en `Bool` para poder
componerla con `DeclaracionExtemporanea.requerimientoPrevio`. -/
def requerimientoComoBandera (r : ObligacionesYRecargos.RequerimientoPrevio) : Bool :=
  r.actuacion.esRequerimientoPrevio && r.conocimientoFormalDelObligado

/-- [LGT 27.1] Las dos formas de decir «hay requerimiento previo» coinciden: la proposición del módulo
del art. 27.1 y el indicador que compone el art. 27.2. -/
theorem requerimiento_comoBandera_iff (r : ObligacionesYRecargos.RequerimientoPrevio) :
    requerimientoComoBandera r = true ↔ r.EsRequerimientoPrevio := by
  simp [requerimientoComoBandera, ObligacionesYRecargos.RequerimientoPrevio.EsRequerimientoPrevio,
    Bool.and_eq_true]

/-- El día 25 de julio de 2025 es el día 206 del año. -/
example : diaDelAnio ⟨2025, 7, 25⟩ = 206 := by decide

/-- El 1 de enero es el día 1 y el 31 de diciembre de un año no bisiesto, el 365. -/
example : diaDelAnio ⟨2025, 1, 1⟩ = 1 ∧ diaDelAnio ⟨2025, 12, 31⟩ = 365 := by decide

/-- La conversión conserva el año y solo cambia la granularidad. -/
theorem fechaAnual_anio (f : IS.Fecha) : (fechaAnual f).anio = f.anio := rfl

/-! ## 1. Cuota de IRPF presentada fuera de plazo sin requerimiento previo ([LGT 27])

El orden de los pasos es el de las dos leyes: las bases liquidables y el mínimo dan la cuota íntegra
estatal ([LIRPF 62]) y la autonómica ([LIRPF 73] y [LIRPF 74.1]); su suma es la cuota líquida total
([LIRPF 79]); las retenciones, ingresos a cuenta y pagos fraccionados la minoran hasta la cuota
diferencial ([LIRPF 79]) y el art. 97.1 decide si el resultado es a ingresar, a devolver o cero. Solo la
parte a ingresar puede ser el «importe a ingresar» del art. 27.2 de la LGT, que es la base del recargo
por presentación extemporánea. -/

/-- Escenario completo de una autoliquidación del IRPF presentada fuera de plazo: bases liquidables y
mínimo ([LIRPF 62], [LIRPF 73]), escalas autonómicas aplicables, minoraciones de la cuota diferencial
([LIRPF 79]), retraso en meses y días y la actuación de la Administración que podría ser requerimiento
previo ([LGT 27.1]). -/
structure EscenarioIRPF where
  /-- [LIRPF 62] [LIRPF 73] Bases liquidables general y del ahorro. -/
  bases : IRPF.CuotaYEscalas.BasesLiquidables := {}
  /-- [LIRPF 56] [LIRPF 62] Mínimo personal y familiar. -/
  minimo : IRPF.Centimos := 0
  /-- [LIRPF 74.1.1.º] Escalas aprobadas por la comunidad autónoma. -/
  escalas : IRPF.CuotaYEscalas.EscalasAutonomicas := {}
  /-- [LIRPF 79] Retenciones, ingresos a cuenta, pagos fraccionados y deducciones de la cuota
  diferencial. -/
  minoraciones : IRPF.CuotaYEscalas.MinoracionesCuotaDiferencial := {}
  /-- [LGT 27.2] Meses completos de retraso respecto del término del plazo. -/
  mesesDeRetraso : Nat := 0
  /-- [LGT 27.2] Días que exceden de esos meses completos. -/
  diasAdicionales : Nat := 0
  /-- [LGT 27.1] Actuación administrativa realizada antes de la presentación. -/
  requerimiento : ObligacionesYRecargos.RequerimientoPrevio := {}
  /-- [LGT 122.1] Si la presentación está dentro de plazo y si ha prescrito el derecho a determinar la
  deuda. -/
  presentacion : GestionTributaria.PresentacionPosterior := ⟨false, false⟩
  deriving Repr

namespace EscenarioIRPF

/-- [LIRPF 62] [LIRPF 73] [LIRPF 79] Cuota líquida total: la suma de las cuotas íntegras estatal y
autonómica. -/
def cuotaLiquidaTotal (e : EscenarioIRPF) : IRPF.Centimos :=
  IRPF.CuotaYEscalas.cuotaLiquidaTotal
    (IRPF.CuotaYEscalas.cuotaIntegraEstatal e.bases e.minimo)
    (IRPF.CuotaYEscalas.cuotaIntegraAutonomica e.escalas e.bases e.minimo)

/-- [LIRPF 79] Cuota diferencial con signo: la cuota líquida total menos las minoraciones. -/
def cuotaDiferencial (e : EscenarioIRPF) : IRPF.Saldo :=
  IRPF.CuotaYEscalas.cuotaDiferencial e.cuotaLiquidaTotal e.minoraciones

/-- [LIRPF 79] Importe a ingresar: la parte no negativa de la cuota diferencial. -/
def importeAAIngresar (e : EscenarioIRPF) : Centimos :=
  IRPF.CuotaYEscalas.aIngresar e.cuotaLiquidaTotal e.minoraciones

/-- [LIRPF 97.1] Resultado de la autoliquidación comparando la cuota líquida con los pagos a cuenta. -/
def resultado (e : EscenarioIRPF) : IRPF.Gestion.ResultadoAutoliquidacion :=
  IRPF.Gestion.resultadoAutoliquidacion e.cuotaLiquidaTotal e.minoraciones.total

/-- [LGT 27.1] [LGT 27.2] Declaración extemporánea del art. 27: retraso, importe a ingresar de la
autoliquidación del IRPF y requerimiento previo leído de la actuación del art. 27.1. -/
def declaracion (e : EscenarioIRPF) : ObligacionesYRecargos.DeclaracionExtemporanea :=
  { mesesCompletosDeRetraso := e.mesesDeRetraso
    diasAdicionalesSobreMeses := e.diasAdicionales
    importeAIngresar := e.importeAAIngresar
    requerimientoPrevio := requerimientoComoBandera e.requerimiento }

/-- [LGT 122.1] La presentación es admisible: lo único que la impide es la prescripción del derecho a
determinar la deuda. -/
def admisible (e : EscenarioIRPF) : Prop :=
  e.presentacion.Admisible

instance (e : EscenarioIRPF) : Decidable e.admisible := by
  unfold EscenarioIRPF.admisible
  infer_instance

/-- [LGT 27.2] Recargo por declaración extemporánea sobre la cuota del IRPF. -/
def recargo (e : EscenarioIRPF) : Centimos :=
  ObligacionesYRecargos.importeRecargoExtemporaneo e.declaracion

/-- [LGT 27.3] Total exigido por la presentación extemporánea: la cuota del IRPF y el recargo. -/
def totalExigible (e : EscenarioIRPF) : Centimos :=
  e.importeAAIngresar + e.recargo

end EscenarioIRPF

/-- Escenario de 30.000 € de base general y 10.000 € de base del ahorro con 5.550 € de mínimo personal y
familiar y 5.000 € de retenciones, presentado trece meses y diez días tarde. -/
def escenarioIRPFCompleto : EscenarioIRPF :=
  { bases := { general := IRPF.euros 30000, ahorro := IRPF.euros 10000 }
    minimo := IRPF.euros 5550
    escalas := { general := IRPF.CuotaYEscalas.escalaGeneralEstatal }
    minoraciones := { retencionesEIngresosACuenta := IRPF.euros 5000 }
    mesesDeRetraso := 13
    diasAdicionales := 10 }

/-- [LIRPF 62] [LIRPF 73] [LIRPF 79] Las dos escalas dan 4.045,50 € cada una sobre estas bases, de modo
que la cuota líquida total es de 8.091 €. -/
example : escenarioIRPFCompleto.cuotaLiquidaTotal = 809100 := by decide

/-- [LIRPF 79] Con 5.000 € de retenciones la cuota diferencial es positiva: 3.091 €. -/
example : escenarioIRPFCompleto.cuotaDiferencial = 309100 := by decide

/-- [LIRPF 97.1] La cuota líquida supera los pagos a cuenta, luego el resultado es «a ingresar». -/
example : escenarioIRPFCompleto.resultado = .aIngresar := by decide

/-- [LGT 27.2] Trece meses completos de retraso dan el 15 por ciento de 3.091 €: 463,65 €. -/
example : escenarioIRPFCompleto.recargo = 46365 := by decide

/-- [LGT 27.3] La presentación extemporánea deja 3.554,65 € exigibles. -/
example : escenarioIRPFCompleto.totalExigible = 355465 := by decide

/-- [LGT 27.1] Una inspección con conocimiento formal del obligado impide el recargo: el escenario deja
de ser una presentación sin requerimiento previo y el recargo es cero. -/
example : ({ escenarioIRPFCompleto with
      requerimiento := { actuacion := .inspeccion, conocimientoFormalDelObligado := true } } :
      EscenarioIRPF).recargo = 0 := by decide

/-- [LGT 27.2] Sin requerimiento previo el recargo crece con los meses completos de retraso: a los tres
meses es del 4 por ciento y a los trece, del 15. -/
example : ({ escenarioIRPFCompleto with mesesDeRetraso := 3, diasAdicionales := 0 } :
      EscenarioIRPF).recargo = 12364 := by decide

/-- [LGT 27.2] Con doce meses completos y un día más el recargo ya es del 15 por ciento. -/
example : ({ escenarioIRPFCompleto with diasAdicionales := 1 } : EscenarioIRPF).recargo = 46365 := by
  decide

/-- [LIRPF 79] [LIRPF 97.1] Si los pagos a cuenta superan la cuota líquida el resultado es «a devolver» y
no hay nada que ingresar, de modo que el art. 27 no tiene base sobre la que girar. -/
theorem con_pagos_por_encima_de_la_cuota_no_hay_nada_que_ingresar (e : EscenarioIRPF)
    (h : e.cuotaLiquidaTotal < e.minoraciones.total) :
    e.resultado = .aDevolver ∧ e.importeAAIngresar = 0 := by
  have h1 : ¬ e.minoraciones.total < e.cuotaLiquidaTotal := Nat.not_lt.mpr (Nat.le_of_lt h)
  refine ⟨?_, ?_⟩
  · unfold EscenarioIRPF.resultado IRPF.Gestion.resultadoAutoliquidacion
    rw [ite_eq_right h1, ite_eq_left h]
  · unfold EscenarioIRPF.importeAAIngresar IRPF.CuotaYEscalas.aIngresar
    exact Nat.sub_eq_zero_of_le (Nat.le_of_lt h)

/-- [LIRPF 62] [LIRPF 97.1] Cuando la cuota líquida supera los pagos a cuenta la autoliquidación del IRPF
arroja un importe a ingresar, que es el que el art. 27.2 grava. -/
theorem con_cuota_por_encima_de_los_pagos_hay_ingreso (e : EscenarioIRPF)
    (h : e.minoraciones.total < e.cuotaLiquidaTotal) : e.resultado = .aIngresar := by
  unfold EscenarioIRPF.resultado
  rw [IRPF.Gestion.resultadoAutoliquidacion, ite_eq_left h]

/-- [LGT 27.1] El requerimiento previo, leído de la actuación del art. 27.1, deja el recargo en cero:
las dos definiciones del precepto quedan atadas. -/
theorem con_requerimiento_previo_no_hay_recargo (e : EscenarioIRPF)
    (h : e.requerimiento.EsRequerimientoPrevio) : e.recargo = 0 := by
  have hb : requerimientoComoBandera e.requerimiento = true :=
    (requerimiento_comoBandera_iff e.requerimiento).mpr h
  unfold EscenarioIRPF.recargo EscenarioIRPF.declaracion
  exact ObligacionesYRecargos.con_requerimiento_previo_no_hay_recargo _ hb

/-- [LGT 122.1] Presentada después del plazo, la autoliquidación del IRPF es extemporánea y admisible
mientras no haya prescrito el derecho a determinar la deuda: el recargo del art. 27 tiene entonces
donde girar y, prescrito el derecho, no lo tiene. -/
theorem la_extemporanea_es_admisible_si_no_ha_prescrito (e : EscenarioIRPF)
    (h : e.presentacion.Extemporanea) : e.admisible :=
  GestionTributaria.la_presentacion_extemporanea_es_admisible _ h

/-- [LGT 122.1] Prescrito el derecho a determinar la deuda no cabe presentar la autoliquidación y el
recargo del art. 27 no llega a devengarse. -/
theorem con_el_derecho_prescrito_no_hay_presentacion (e : EscenarioIRPF)
    (h : e.presentacion.prescritoElDerecho = true) : ¬ e.admisible :=
  GestionTributaria.prescrito_no_cabe_presentacion _ h

/-- [LGT 27.2] El umbral del 15 por ciento está en el mes decimotercero o duodécimo, nunca más allá. -/
theorem mesesParaElQuince_le_trece (c : ObligacionesYRecargos.Criterios) :
    ObligacionesYRecargos.mesesParaElQuince c ≤ 13 := by
  unfold ObligacionesYRecargos.mesesParaElQuince
  split <;> decide

/-- [LGT 27.2] El recargo por declaración extemporánea de una autoliquidación nunca supera el 15 por
ciento del importe a ingresar, sea cual sea el retraso. -/
theorem porcentajeRecargo_le_quince (m d : Nat) (c : ObligacionesYRecargos.Criterios) :
    ObligacionesYRecargos.porcentajeRecargoExtemporaneo m d c ≤ 1500 := by
  unfold ObligacionesYRecargos.porcentajeRecargoExtemporaneo
  split
  · exact Nat.le_refl 1500
  · split
    · exact Nat.le_refl 1500
    · rename_i h1 _
      have hm := Nat.lt_of_not_le h1
      have h13 := mesesParaElQuince_le_trece c
      have hb : m ≤ 12 := by omega
      calc
        100 + 100 * m ≤ 100 + 100 * 12 :=
          Nat.add_le_add_left (Nat.mul_le_mul_left 100 hb) 100
        _ = 1300 := by decide
        _ ≤ 1500 := by decide

/-- Aplicar un porcentaje en puntos básicos es monótono en el porcentaje. -/
theorem aplicarPB_mono (base : Centimos) {p q : PuntosBasicos} (h : p ≤ q) :
    aplicarPB base p ≤ aplicarPB base q := by
  unfold aplicarPB
  exact Nat.div_le_div_right (Nat.mul_le_mul_left base h)

/-- [LGT 27.2] [LGT 27.3] El recargo del art. 27 sobre la cuota del IRPF no supera el 15 por ciento de
ese importe, cualquiera que sea el retraso: la escala del precepto tiene techo. -/
theorem el_recargo_no_supera_el_quince_por_ciento (e : EscenarioIRPF) :
    e.recargo ≤ aplicarPB e.importeAAIngresar 1500 := by
  unfold EscenarioIRPF.recargo EscenarioIRPF.declaracion
    ObligacionesYRecargos.importeRecargoExtemporaneo
  by_cases h : requerimientoComoBandera e.requerimiento = true
  · rw [ite_eq_left h]
    exact Nat.zero_le _
  · rw [ite_eq_right h]
    exact aplicarPB_mono _ (porcentajeRecargo_le_quince _ _ _)

/-- [LGT 27.2] [LGT 191.1] La regularización del art. 27 excluye la infracción del art. 191: la cuota del
IRPF presentada tarde y sin requerimiento previo no se sanciona. -/
theorem la_regularizacion_del_art_27_excluye_la_sancion (regularizada : Bool)
    (h : regularizada = true) :
    SancionesTipificacionYProcedimiento.esInfraccion191 regularizada false = false := by
  simp [SancionesTipificacionYProcedimiento.esInfraccion191, h]

/-- [LGT 27.2] La presentación extemporánea del IRPF excluye las sanciones por el importe regularizado. -/
theorem la_extemporanea_del_irpf_no_se_sanciona :
    SancionesTipificacionYProcedimiento.esInfraccion191 true false = false :=
  la_regularizacion_del_art_27_excluye_la_sancion true rfl

/-! ## 2. La misma cuota sin ingresar: acumulación del recargo del art. 27 y del art. 28

El art. 27.3 dice que la liquidación del recargo de la extemporánea «no impedirá la exigencia de los
recargos e intereses del período ejecutivo que correspondan sobre el importe de la autoliquidación». El
período ejecutivo de una autoliquidación presentada sin ingreso arranca por el art. 161.1.b) al día
siguiente de la presentación —o del fin del plazo, si es posterior— y el recargo del art. 28 se calcula
sobre el mismo importe, sin incluir el recargo del art. 27. -/

namespace EscenarioIRPF

/-- [LGT 27.3] [LGT 161.1.b)] Inicio del período ejecutivo de la autoliquidación presentada sin ingreso. -/
def inicioDelPeriodoEjecutivo (_e : EscenarioIRPF) (finDelPlazo presentacion : Recaudacion.Dia) :
    Recaudacion.Dia :=
  Recaudacion.inicioEjecutivoAutoliquidada finDelPlazo presentacion

/-- [LGT 27.3] [LGT 28.1] Importe total cuando la cuota del IRPF se presenta tarde y no se ingresa: la
cuota, el recargo del art. 27 y el recargo del período ejecutivo sobre el mismo importe. -/
def totalConPeriodoEjecutivo (e : EscenarioIRPF) (s : ObligacionesYRecargos.SituacionDeRecaudacion) :
    Centimos :=
  e.importeAAIngresar + e.recargo +
    ObligacionesYRecargos.importeRecargoDelPeriodoEjecutivo s e.importeAAIngresar

end EscenarioIRPF

/-- [LGT 27.3] [LGT 28.4] [LGT 161.1.b)] Cuota de 3.091 € presentada el día 130 con plazo que vencía el
día 100 y sin ingreso: 463,65 € de recargo del art. 27, inicio del período ejecutivo el día 131 y 618,20 €
de recargo ordinario del art. 28 sobre el mismo importe. -/
example : escenarioIRPFCompleto.totalConPeriodoEjecutivo {} = 417285 := by decide

/-- [LGT 161.1.b)] El período ejecutivo de una autoliquidación extemporánea arranca al día siguiente de la
presentación. -/
example : escenarioIRPFCompleto.inicioDelPeriodoEjecutivo 100 130 = 131 := by decide

/-- [LGT 161.1.b)] Con la presentación dentro de plazo arranca al día siguiente del vencimiento. -/
example : escenarioIRPFCompleto.inicioDelPeriodoEjecutivo 100 90 = 101 := by decide

/-- [LGT 161.1.b)] El período ejecutivo empieza siempre después del mayor de los dos hitos. -/
theorem el_ejecutivo_empieza_despues_del_mayor (e : EscenarioIRPF) (finDelPlazo presentacion : Nat) :
    finDelPlazo < e.inicioDelPeriodoEjecutivo finDelPlazo presentacion ∧
      presentacion < e.inicioDelPeriodoEjecutivo finDelPlazo presentacion := by
  unfold EscenarioIRPF.inicioDelPeriodoEjecutivo
  rw [Recaudacion.inicioEjecutivoAutoliquidada_es_el_dia_siguiente_al_mayor]
  exact ⟨Nat.lt_succ_of_le (Nat.le_max_left _ _), Nat.lt_succ_of_le (Nat.le_max_right _ _)⟩

/-- [LGT 27.3] [LGT 28.1] El recargo del art. 28 se gira sobre el importe de la autoliquidación y no
sobre ese importe incrementado con el del art. 27: por eso no depende del retraso que fije el recargo de
la extemporánea. -/
theorem el_recargo_del_ejecutivo_no_depende_del_retraso (e : EscenarioIRPF) (m d : Nat)
    (s : ObligacionesYRecargos.SituacionDeRecaudacion) :
    ObligacionesYRecargos.importeRecargoDelPeriodoEjecutivo s
        ({ e with mesesDeRetraso := m, diasAdicionales := d } : EscenarioIRPF).importeAAIngresar =
      ObligacionesYRecargos.importeRecargoDelPeriodoEjecutivo s e.importeAAIngresar :=
  rfl

/-! ## 3. Cuota de IVA impagada en período voluntario ([LGT 28])

La autoliquidación del IVA del art. 167.Uno determina la deuda por la cuota diferencial del art.
99.Uno; si no se ingresa, el período ejecutivo arranca por el art. 161.1.b), la providencia de apremio
del art. 167.1 lo ejecuta y el recargo del art. 28 se gira sobre la deuda no ingresada. -/

/-- Escenario de una autoliquidación del IVA no ingresada: cuotas devengadas y deducibles del período
([LIVA 99.Uno]), fin del plazo y día de presentación ([LGT 161.1.b)], situación del pago ([LGT 28.1]) y
contenido de la providencia de apremio ([LGT 167.1]). -/
structure EscenarioIVA where
  /-- [LIVA 99.Uno] Cuotas devengadas en el período de liquidación. -/
  devengadas : IVA.Centimos := 0
  /-- [LIVA 99.Uno] Cuotas deducibles soportadas en el período. -/
  deducibles : IVA.Centimos := 0
  /-- [LGT 161.1.b)] Día en que finaliza el plazo de ingreso del tributo. -/
  finDelPlazo : Recaudacion.Dia := 0
  /-- [LGT 161.1.b)] Día de presentación de la autoliquidación. -/
  presentacion : Recaudacion.Dia := 0
  /-- [LGT 28.1] Pago de la deuda no ingresada en período voluntario. -/
  situacion : ObligacionesYRecargos.SituacionDeRecaudacion := {}
  /-- [LGT 167.1] Contenido y notificación de la providencia de apremio. -/
  providencia : Recaudacion.ProvidenciaApremio := {}
  /-- [LGT 26] Intereses de demora ya devengados. -/
  interesesDeDemora : Centimos := 0
  /-- [LGT 161.4] Costas del procedimiento de apremio. -/
  costasDelApremio : Centimos := 0
  deriving Repr

namespace EscenarioIVA

/-- [LIVA 99.Uno] Cuota diferencial del período de liquidación, con signo. -/
def cuotaDiferencial (e : EscenarioIVA) : IVA.Saldo :=
  IVA.DeduccionesYProrrata.cuotaDiferencialDelPeriodo e.deducibles e.devengadas

/-- [LIVA 99.Uno] [LIVA 167.Uno] Cuota a ingresar: la parte no negativa de la cuota diferencial, que es
la deuda que la autoliquidación determina. -/
def cuotaAIngresar (e : EscenarioIVA) : Centimos :=
  e.devengadas - e.deducibles

/-- [LGT 161.1.b)] Inicio del período ejecutivo de la autoliquidación presentada sin ingreso. -/
def inicioDelPeriodoEjecutivo (e : EscenarioIVA) : Recaudacion.Dia :=
  Recaudacion.inicioEjecutivoAutoliquidada e.finDelPlazo e.presentacion

/-- [LGT 28.1] Recargo aplicable según el momento del pago. -/
def recargo (e : EscenarioIVA) : ObligacionesYRecargos.RecargoDelPeriodoEjecutivo :=
  e.situacion.recargo

/-- [LGT 28.1] Importe del recargo del período ejecutivo sobre la cuota del IVA no ingresada. -/
def importeDelRecargo (e : EscenarioIVA) : Centimos :=
  ObligacionesYRecargos.importeRecargoDelPeriodoEjecutivo e.situacion e.cuotaAIngresar

/-- [LGT 161.4] Cargas del período ejecutivo: intereses, el recargo del art. 28 y las costas. -/
def cargas (e : EscenarioIVA) : Recaudacion.CargasEjecutivas :=
  { interesesDeDemora := e.interesesDeDemora
    recargosDelPeriodoEjecutivo := e.importeDelRecargo
    costasDelApremio := e.costasDelApremio }

/-- [LGT 161.4] Total que la Hacienda pública exige: la cuota del IVA más las cargas del período
ejecutivo. -/
def totalExigible (e : EscenarioIVA) : Centimos :=
  e.cuotaAIngresar + e.cargas.total

/-- [LGT 161.1.b)] [LGT 167.1] Procede el apremio cuando hay cuota no ingresada y la providencia está
completa. -/
def procedeElApremio (e : EscenarioIVA) : Prop :=
  0 < e.cuotaAIngresar ∧ e.providencia.completa

instance (e : EscenarioIVA) : Decidable e.procedeElApremio := by
  unfold EscenarioIVA.procedeElApremio
  infer_instance

end EscenarioIVA

/-- Escenario de 2.100 € devengados y 1.000 € deducibles en el período, presentada la autoliquidación el
día 100 y sin ingreso. -/
def escenarioIVAImpagado : EscenarioIVA :=
  { devengadas := IVA.euros 2100
    deducibles := IVA.euros 1000
    finDelPlazo := 100
    presentacion := 100
    interesesDeDemora := 5000
    costasDelApremio := 6000 }

/-- [LIVA 99.Uno] La cuota diferencial del período queda a ingresar: −1.100 €. -/
example : escenarioIVAImpagado.cuotaDiferencial = -110000 := by decide

/-- [LIVA 99.Uno] [LIVA 167.Uno] La deuda que determina la autoliquidación es de 1.100 €. -/
example : escenarioIVAImpagado.cuotaAIngresar = 110000 := by decide

/-- [LGT 161.1.b)] Presentada el último día del plazo, el período ejecutivo arranca al siguiente. -/
example : escenarioIVAImpagado.inicioDelPeriodoEjecutivo = 101 := by decide

/-- [LGT 28.4] Sin pago antes de la providencia ni en el plazo del art. 62.5, el recargo es el ordinario
del 20 por ciento: 220 €. -/
example : escenarioIVAImpagado.importeDelRecargo = 22000 := by decide

/-- [LGT 161.4] Con 50 € de intereses y 60 € de costas, el total exigible son 1.430 €. -/
example : escenarioIVAImpagado.totalExigible = 143000 := by decide

/-- [LGT 28.2] Pagando antes de la providencia de apremio el recargo pasa a ser el ejecutivo. -/
example : ({ escenarioIVAImpagado with
      situacion := { pagoAntesDeLaProvidenciaDeApremio := true } } :
      EscenarioIVA).recargo = .ejecutivo := by decide

/-- [LGT 28.2] Pagando antes de la providencia de apremio el recargo baja al 5 por ciento: 55 €. -/
example : ({ escenarioIVAImpagado with
      situacion := { pagoAntesDeLaProvidenciaDeApremio := true } } :
      EscenarioIVA).importeDelRecargo = 5500 := by decide

/-- [LGT 28.3] Pagando en el plazo del art. 62.5 con el recargo, el recargo es el de apremio reducido del
10 por ciento: 110 €. -/
example : ({ escenarioIVAImpagado with
      situacion := { pagoDentroDelPlazoDel62_5ConElRecargo := true } } :
      EscenarioIVA).importeDelRecargo = 11000 := by decide

/-- [LIVA 99.Uno] [LGT 161.1.b)] Un saldo a favor del sujeto pasivo no es deuda no ingresada: no hay
cuota a ingresar y no procede el apremio. -/
theorem sin_cuota_a_ingresar_no_procede_el_apremio (e : EscenarioIVA)
    (h : e.devengadas ≤ e.deducibles) : ¬ e.procedeElApremio := by
  rintro ⟨h0, -⟩
  unfold EscenarioIVA.cuotaAIngresar at h0
  rw [Nat.sub_eq_zero_of_le h] at h0
  exact absurd h0 (Nat.lt_irrefl 0)

/-- [LGT 161.1.b)] El período ejecutivo del IVA empieza después de la presentación y del vencimiento. -/
theorem el_periodo_ejecutivo_es_posterior (e : EscenarioIVA) :
    e.finDelPlazo < e.inicioDelPeriodoEjecutivo ∧ e.presentacion < e.inicioDelPeriodoEjecutivo := by
  unfold EscenarioIVA.inicioDelPeriodoEjecutivo
  rw [Recaudacion.inicioEjecutivoAutoliquidada_es_el_dia_siguiente_al_mayor]
  exact ⟨Nat.lt_succ_of_le (Nat.le_max_left _ _), Nat.lt_succ_of_le (Nat.le_max_right _ _)⟩

/-- [LGT 28.4] Sin las circunstancias de los apartados 2 y 3 el recargo es el ordinario del 20 por ciento
sobre la cuota del IVA no ingresada. -/
theorem sin_pago_el_recargo_es_del_veinte_por_ciento (e : EscenarioIVA)
    (h1 : e.situacion.pagoAntesDeLaProvidenciaDeApremio = false)
    (h2 : e.situacion.pagoDentroDelPlazoDel62_5ConElRecargo = false)
    (h3 : e.situacion.DevengaElRecargo) :
    e.importeDelRecargo = aplicarPB e.cuotaAIngresar 2000 := by
  unfold EscenarioIVA.importeDelRecargo ObligacionesYRecargos.importeRecargoDelPeriodoEjecutivo
  rw [ObligacionesYRecargos.sin_las_circunstancias_de_los_apartados_2_y_3_el_recargo_es_el_ordinario
    e.situacion h1 h2, ite_eq_left h3]
  rfl

/-- [LGT 161.4] Sin período ejecutivo solo subsisten los intereses de demora: las cargas del apremio
requieren su inicio. -/
theorem sin_periodo_ejecutivo_no_hay_recargo_ni_costas (e : EscenarioIVA) :
    Recaudacion.cargasExigibles false e.cargas = e.interesesDeDemora :=
  Recaudacion.sin_periodo_ejecutivo_subsisten_los_intereses_de_demora e.cargas

/-- [LGT 167.1] Una providencia de apremio sin notificación no es completa y, por tanto, no permite
ejecutar la deuda del IVA. -/
theorem una_providencia_sin_notificar_no_permite_el_apremio (e : EscenarioIVA)
    (h : e.providencia.notificada = false) : ¬ e.procedeElApremio := by
  rintro ⟨-, hc⟩
  unfold Recaudacion.ProvidenciaApremio.completa at hc
  simp [h] at hc

/-! ## 4. Regularización de una cuota de IS: prescripción de cuatro años y sanción del art. 191

El fin del plazo de declaración del art. 124.1 de la Ley del IS abre el cómputo del art. 67.1 de la LGT:
el día siguiente es el primer día del plazo de cuatro años del art. 66. Si el período impositivo ya ha
prescrito, no hay regularización posible; si no, la cuota regularizada es la base de la sanción del art.
191, que se califica con los umbrales del art. 191.2 a 191.4 y se reduce con el art. 188.1. -/

/-- Escenario de regularización de una cuota de IS: el período impositivo y su plazo de declaración
([LIS 124.1]), la base imponible y la cuota ([LIS 29.1]), el beneficio aplicado en un período anterior y
los intereses ([LIS 125.3]), la fecha en que se comprueba ([LGT 67.1]), la ocultación ([LGT 184.2]) y la
conformidad del interesado ([LGT 188.1.b]). -/
structure EscenarioIS where
  /-- [LIS 124.1] Fecha de conclusión del período impositivo. -/
  finDelPeriodoImpositivo : IS.Fecha := ⟨2024, 12, 31⟩
  /-- [LIS 124.1] Fecha de presentación de la declaración. -/
  fechaDePresentacion : IS.Fecha := ⟨2025, 7, 25⟩
  /-- [LIS 29.1] Base imponible del período. -/
  baseImponible : IS.Centimos := 0
  /-- [LIS 125.3] Beneficio fiscal aplicado en un período anterior que se regulariza. -/
  beneficioAplicado : IS.GestionYRetenciones.BeneficioFiscalAplicado :=
    { importe := 0, periodoDeAplicacion := 0 }
  /-- [LIS 125.3] Intereses de demora de la regularización del beneficio. -/
  interesesDeDemora : IS.Centimos := 0
  /-- [LGT 67.1] Fecha en que la Administración comprueba. -/
  hoy : Prescripcion.FechaAnual := ⟨2029, 207⟩
  /-- [LGT 184.2] Hay ocultación de datos a la Administración. -/
  ocultacion : Bool := false
  /-- [LGT 188.1.b] El interesado presta conformidad con la regularización. -/
  conformidad : Bool := true
  deriving Repr

namespace EscenarioIS

/-- [LIS 29.1] Cuota íntegra: el tipo general del 25 por ciento sobre la base imponible, con el período
completo de 365 días. -/
def cuotaIntegra (e : EscenarioIS) : IS.Centimos :=
  (IS.TiposCuotaYDeducciones.TipoAplicable.unico IS.TiposCuotaYDeducciones.tipoGeneral).cuotaSobre 365
    e.baseImponible

/-- [LIS 124.1] Fin del plazo de declaración: el vigésimo quinto día natural siguiente a los seis meses
posteriores a la conclusión del período impositivo. -/
def finDelPlazo (e : EscenarioIS) : IS.Fecha :=
  IS.GestionYRetenciones.finDelPlazoDeDeclaracion e.finDelPeriodoImpositivo

/-- [LIS 124.1] La declaración se presentó dentro del plazo de los veinticinco días. -/
def declaracionEnPlazo (e : EscenarioIS) : Bool :=
  IS.GestionYRetenciones.declaracionEnPlazo e.finDelPeriodoImpositivo e.fechaDePresentacion

/-- [LGT 67.1] Primer día del cómputo de la prescripción del derecho a determinar la deuda: el día
siguiente al fin del plazo de declaración del art. 124.1 del IS. -/
def inicioDelComputo (e : EscenarioIS) : Prescripcion.FechaAnual :=
  Prescripcion.inicioDelComputo (fechaAnual e.finDelPlazo)

/-- [LGT 66] [LGT 67.1] ¿Ha prescrito el derecho a determinar la deuda tributaria del IS en la fecha de la
comprobación? -/
def prescrito (e : EscenarioIS) : Bool :=
  Prescripcion.HaPrescritoEn Prescripcion.Derecho.determinarDeuda e.inicioDelComputo e.hoy

/-- [LIS 125.3] Cuota íntegra o cantidad deducida del beneficio perdido, con sus intereses de demora. -/
def regularizacionDelBeneficio (e : EscenarioIS) : IS.Centimos :=
  IS.GestionYRetenciones.regularizacionDelBeneficio e.beneficioAplicado e.interesesDeDemora

/-- [LIS 29.1] [LIS 125.3] Importe que se regulariza: la cuota íntegra del período más el beneficio
perdido con sus intereses. -/
def importeARegularizar (e : EscenarioIS) : IS.Centimos :=
  e.cuotaIntegra + e.regularizacionDelBeneficio

/-- [LGT 191.1] [LGT 184.2] Hechos de la infracción: la cuantía no ingresada como base y, en su caso, la
ocultación. -/
def hechos (e : EscenarioIS) : SancionesTipificacionYProcedimiento.Hechos :=
  { base := e.cuotaIntegra, ocultacion := e.ocultacion }

/-- [LGT 191.2] [LGT 191.3] [LGT 191.4] Calificación de la infracción de la cuota del IS. -/
def calificacion (e : EscenarioIS) : CalificacionInfraccion :=
  SancionesTipificacionYProcedimiento.calificar191 e.hechos

/-- [LGT 191.2] Sanción sin reducción: el 50 por ciento de la cuota regularizada, que es el importe exacto
de la infracción leve y el mínimo de la escala de la grave. -/
def sancionSinReduccion (e : EscenarioIS) : Centimos :=
  SancionesTipificacionYProcedimiento.importeLeve e.cuotaIntegra

/-- [LGT 188.1] Vía de reducción aplicable: la conformidad del art. 188.1.b) o, sin ella, ninguna. -/
def viaDeReduccion (e : EscenarioIS) : SancionesPrincipiosYCuantificacion.ViaReduccion188 :=
  if e.conformidad then .conformidad else .sinReduccion1881

/-- [LGT 188.1] Sanción de la cuota del IS tras la reducción. -/
def sancion (e : EscenarioIS) : Centimos :=
  SancionesPrincipiosYCuantificacion.SancionTras1881 e.sancionSinReduccion e.viaDeReduccion

end EscenarioIS

/-- Escenario de 100.000 € de base imponible en un período que concluye el 31 de diciembre de 2024,
declarado en plazo, con 10.000 € de beneficio perdido y 500 € de intereses de demora. -/
def escenarioIS : EscenarioIS :=
  { baseImponible := IS.euros 100000
    beneficioAplicado := IS.GestionYRetenciones.beneficioDe2024
    interesesDeDemora := IS.euros 500 }

/-- [LIS 124.1] El período que concluye el 31 de diciembre de 2024 tiene el plazo de declaración hasta el
25 de julio de 2025. -/
example : escenarioIS.finDelPlazo = ⟨2025, 7, 25⟩ := by decide

/-- [LIS 124.1] Una presentación el 25 de julio está dentro de plazo. -/
example : escenarioIS.declaracionEnPlazo = true := by decide

/-- [LGT 67.1] El cómputo de la prescripción empieza el día 207 de 2025. -/
example : escenarioIS.inicioDelComputo = ⟨2025, 207⟩ := by decide

/-- [LGT 66] [LGT 67.1] Comprobada la regularización el día 207 de 2029, el derecho ha prescrito. -/
example : escenarioIS.prescrito = true := by decide

/-- [LGT 66] [LGT 67.1] Un día antes, el 206 de 2029, todavía no ha prescrito. -/
example : ({ escenarioIS with hoy := ⟨2029, 206⟩ } : EscenarioIS).prescrito = false := by decide

/-- [LIS 29.1] La cuota íntegra al 25 por ciento de 100.000 € son 25.000 €. -/
example : escenarioIS.cuotaIntegra = 2500000 := by decide

/-- [LIS 125.3] El importe a regularizar suma la cuota íntegra y el beneficio perdido con sus intereses:
25.000 € más 10.500 €, es decir 35.500 €. -/
example : escenarioIS.importeARegularizar = 3550000 := by decide

/-- [LGT 191.3] Con ocultación y una base de 25.000 € la infracción es grave. -/
example : ({ escenarioIS with ocultacion := true } : EscenarioIS).calificacion = .grave := by decide

/-- [LGT 191.2] Sin ocultación y con una base que supera los 3.000 € la infracción es leve. -/
example : escenarioIS.calificacion = .leve := by decide

/-- [LGT 188.1.b] Con conformidad la sanción del 50 por ciento se reduce un 30 por ciento: de 12.500 € a
8.750 €. -/
example : escenarioIS.sancion = 875000 := by decide

/-- [LGT 188.1] Sin conformidad no hay reducción y la sanción son los 12.500 € del art. 191.2. -/
example : ({ escenarioIS with conformidad := false } : EscenarioIS).sancion = 1250000 := by decide

/-- [LGT 66] [LGT 67.1] La regularización de la cuota del IS prescribe a los cuatro años del inicio del
cómputo, el mismo día del año. -/
theorem la_regularizacion_prescribe_a_los_cuatro_anios (e : EscenarioIS) :
    Prescripcion.HaPrescritoEn Prescripcion.Derecho.determinarDeuda e.inicioDelComputo
      ⟨e.inicioDelComputo.anio + 4, e.inicioDelComputo.dia⟩ = true :=
  Prescripcion.prescribe_el_mismo_dia_del_cuarto_anio _ _

/-- [LGT 66] [LGT 67.1] Antes del cuarto año el derecho no ha prescrito: la comprobación es posible y la
regularización del IS procede. -/
theorem antes_del_cuarto_anio_no_hay_prescripcion (e : EscenarioIS)
    (h : e.hoy.anio < e.inicioDelComputo.anio + 4) : e.prescrito = false := by
  unfold EscenarioIS.prescrito
  exact Prescripcion.no_prescribe_antes_del_vencimiento _ _ _ h

/-- [LGT 191.2] [LGT 191.4] Con medios fraudulentos la infracción de la cuota del IS es muy grave y la
multa es del 100 al 150 por ciento, cualquiera que sea la base. -/
theorem con_medios_fraudulentos_la_sancion_del_is_es_muy_grave (e : EscenarioIS)
    (h : e.hechos.mediosFraudulentos = true) : e.calificacion = .muyGrave := by
  unfold EscenarioIS.calificacion EscenarioIS.hechos at *
  exact SancionesTipificacionYProcedimiento.medios_fraudulentos_es_muy_grave _ rfl h

/-- [LGT 188.1.b)] Con la conformidad del interesado la sanción del IS se reduce exactamente un 30 por
ciento: la reducción solo se aplica si se presta. -/
theorem con_conformidad_la_sancion_es_el_setenta_por_ciento (e : EscenarioIS)
    (h : e.conformidad = true) :
    e.sancion = e.sancionSinReduccion - aplicarPB e.sancionSinReduccion 3000 := by
  unfold EscenarioIS.sancion EscenarioIS.viaDeReduccion
  rw [ite_eq_left h]
  rfl

/-- [LGT 188.1] La reducción por conformidad nunca deja la sanción por encima de la que corresponde sin
reducir. -/
theorem la_reduccion_no_aumenta_la_sancion (e : EscenarioIS) :
    e.sancion ≤ e.sancionSinReduccion := by
  unfold EscenarioIS.sancion
  exact Nat.sub_le _ _

/-- [LGT 188.1.a)] La sanción tras el acta con acuerdo es la sanción menos el 65 por ciento. -/
theorem sancion_tras_actaConAcuerdo (s : Centimos) :
    SancionesPrincipiosYCuantificacion.SancionTras1881 s
        SancionesPrincipiosYCuantificacion.ViaReduccion188.actaConAcuerdo = s - aplicarPB s 6500 :=
  rfl

/-- [LGT 188.1.b)] La sanción tras la conformidad es la sanción menos el 30 por ciento. -/
theorem sancion_tras_conformidad (s : Centimos) :
    SancionesPrincipiosYCuantificacion.SancionTras1881 s
        SancionesPrincipiosYCuantificacion.ViaReduccion188.conformidad = s - aplicarPB s 3000 :=
  rfl

/-- [LGT 188.1] El acta con acuerdo reduce más que la conformidad: 65 frente a 30 por ciento. -/
theorem el_acuerdo_reduce_mas_que_la_conformidad (s : Centimos) :
    SancionesPrincipiosYCuantificacion.SancionTras1881 s
        SancionesPrincipiosYCuantificacion.ViaReduccion188.actaConAcuerdo ≤
      SancionesPrincipiosYCuantificacion.SancionTras1881 s
        SancionesPrincipiosYCuantificacion.ViaReduccion188.conformidad := by
  rw [sancion_tras_actaConAcuerdo, sancion_tras_conformidad]
  exact Nat.sub_le_sub_left (aplicarPB_mono s (by decide)) s

/-- [LIS 125.3] La regularización del beneficio nunca es menor que la cantidad deducida. -/
theorem la_regularizacion_cubre_el_beneficio (e : EscenarioIS) :
    e.beneficioAplicado.importe ≤ e.regularizacionDelBeneficio := by
  unfold EscenarioIS.regularizacionDelBeneficio
  exact Nat.le_add_right _ _

/-! ## 5. La frontera entre el IVA, las transmisiones patrimoniales onerosas y el ISD

Una misma transmisión puede caer en el IVA, en el concepto «transmisiones patrimoniales onerosas» del
ITP y AJD o en el ISD, pero solo en uno de ellos: el [LIVA 4.Cuatro] excluye del concepto «transmisiones
patrimoniales onerosas» las operaciones sujetas al IVA —salvo las entregas y arrendamientos de inmuebles
exentos—, el [LITPAJD 7.5] declara no sujetas las operaciones de los empresarios y las sujetas al IVA, y
el ISD grava los incrementos lucrativos de las personas físicas ([LISD 1] y [LISD 3.1]). La falta de
onerosidad que el [LIVA 4.Uno] exige para la sujeción es lo que deja la transmisión lucrativa fuera del
IVA y dentro del ISD. -/

/-- Operación de transmisión examinada en las tres fronteras: si es onerosa ([LIVA 4.Uno]), quién es el
transmitente, si está sujeta o exenta en el IVA y el importe de la contraprestación. -/
structure OperacionFrontera where
  /-- [LIVA 4.Uno] La transmisión se realiza a título oneroso. -/
  onerosa : Bool := true
  /-- [LITPAJD 7.5] El transmitente es empresario o profesional en el ejercicio de su actividad. -/
  transmitenteEmpresario : Bool := true
  /-- [LIVA 4.Uno] La transmisión está sujeta al IVA por las circunstancias concurrentes. -/
  sujetaAlIVA : Bool := true
  /-- [LIVA 4.Cuatro] La transmisión goza de exención en el IVA. -/
  exentaEnIVA : Bool := false
  /-- [LIVA 4.Cuatro] Se renuncia a la exención del art. 20.Dos. -/
  renunciaALaExencion : Bool := false
  /-- [LITPAJD 7.5] El bien es inmueble. -/
  inmueble : Bool := false
  /-- [LITPAJD 7.5] Se trata de una entrega o arrendamiento de inmueble. -/
  entregaOArrendamientoDeInmueble : Bool := false
  /-- [LITPAJD 7.5] La entrega del inmueble va incluida en un patrimonio empresarial no sujeto al IVA. -/
  patrimonioEmpresarialNoSujetoAlIVA : Bool := false
  /-- [LISD 1] El adquirente es persona física. -/
  adquirentePersonaFisica : Bool := true
  /-- [LIVA 90.Uno] Contraprestación sujeta al tipo general. -/
  contraprestacion : IVA.Centimos := 0
  deriving Repr, DecidableEq

namespace OperacionFrontera

/-- [LIVA 4.Uno] La operación del art. 4.Uno: en el ámbito espacial, realizada por empresario, a título
oneroso y en el desarrollo de su actividad. -/
def operacionDelArticulo4 (o : OperacionFrontera) : IVA.HechoImponible.OperacionDelArticulo4 :=
  { enElAmbitoEspacialDelImpuesto := true
    porEmpresarioOProfesional := o.transmitenteEmpresario
    aTituloOneroso := o.onerosa
    enElDesarrolloDeSuActividad := o.transmitenteEmpresario }

/-- [LITPAJD 7.5] La operación tal como la ve el art. 7.5 de la Ley del ITP y AJD. -/
def operacionConIVA (o : OperacionFrontera) :
    ITPAJD.TransmisionesYActosJuridicos.OperacionConIVA :=
  { transmitenteEmpresarioOProfesional := o.transmitenteEmpresario
    sujetaAlIVA := o.sujetaAlIVA
    exentaEnIVA := o.exentaEnIVA
    renunciaALaExencion := o.renunciaALaExencion
    inmueble := o.inmueble
    entregaOArrendamientoDeInmueble := o.entregaOArrendamientoDeInmueble
    patrimonioEmpresarialNoSujetoAlIVA := o.patrimonioEmpresarialNoSujetoAlIVA }

/-- [LIVA 4.Cuatro] La operación tal como la ve el art. 4.Cuatro de la Ley del IVA. -/
def operacionConInmueble (o : OperacionFrontera) : IVA.HechoImponible.OperacionConInmueble :=
  { sujetaAlImpuesto := o.sujetaAlIVA
    esEntregaOArrendamientoDeBienInmueble := o.inmueble && o.entregaOArrendamientoDeInmueble
    estaExentaDelImpuesto := o.exentaEnIVA
    seRenunciaALaExencionDelArticulo20Dos := o.renunciaALaExencion
    esHechoImponibleDelConcepto := true }

/-- [LIVA 4.Uno] ¿Está sujeta la operación al IVA? -/
def sujetaAIVA (o : OperacionFrontera) : Bool :=
  IVA.HechoImponible.sujetaPorElArticulo4Uno o.operacionDelArticulo4

/-- [LIVA 4.Cuatro] ¿Queda la operación sujeta al concepto «transmisiones patrimoniales onerosas»? -/
def sujetaAlConceptoTPO (o : OperacionFrontera) : Bool :=
  IVA.HechoImponible.sujetaAlConcepto o.operacionConInmueble
    IVA.HechoImponible.ConceptoDelTPO.transmisionesPatrimonialesOnerosas

/-- [LITPAJD 7.5] ¿Está la operación no sujeta a transmisiones patrimoniales onerosas? -/
def noSujetaPorTPO (o : OperacionFrontera) : Bool :=
  ITPAJD.TransmisionesYActosJuridicos.NoSujetaPorIVA o.operacionConIVA

/-- [LISD 1] Incremento patrimonial que la operación representa para el adquirente. -/
def incrementoISD (o : OperacionFrontera) : ISD.SucesionesYDonaciones.IncrementoPatrimonial :=
  { lucrativo := !o.onerosa, titularPersonaFisica := o.adquirentePersonaFisica }

/-- [LISD 3.1.b)] Hecho imponible del ISD: la donación, con la persona jurídica como adquirente si lo es
([LISD 3.2]). -/
def hechoISD (o : OperacionFrontera) : ISD.SucesionesYDonaciones.Hecho :=
  { via := ISD.SucesionesYDonaciones.HechoImponible.donacion
    adquirentePersonaJuridica := !o.adquirentePersonaFisica }

/-- [LISD 1] [LISD 3.1] ¿Queda la operación sujeta al ISD? El incremento ha de ser lucrativo y de una
persona física y la adquisición ha de ser una donación sujeta. -/
def sujetaAISD (o : OperacionFrontera) : Prop :=
  o.incrementoISD.Gravado ∧ ISD.SucesionesYDonaciones.Sujeto o.hechoISD

instance (o : OperacionFrontera) : Decidable o.sujetaAISD := by
  unfold OperacionFrontera.sujetaAISD
  infer_instance

/-- [LIVA 90.Uno] Cuota del IVA al tipo general del 21 por ciento. -/
def cuotaIVA (o : OperacionFrontera) : IVA.Centimos :=
  IVA.BaseSujetosYTipos.cuota o.contraprestacion IVA.BaseSujetosYTipos.TipoImpositivo.general

end OperacionFrontera

/-- Una venta de 10.000 € de un bien mueble por un empresario, sujeta al IVA. -/
def ventaEmpresario : OperacionFrontera := { contraprestacion := IVA.euros 10000 }

/-- Una entrega de inmueble por un empresario exenta del IVA por el art. 20.1.22.º, sin renuncia a la
exención: es la operación que las dos leyes devuelven a transmisiones patrimoniales onerosas. -/
def ventaInmuebleExento : OperacionFrontera :=
  { transmitenteEmpresario := true
    sujetaAlIVA := true
    exentaEnIVA := true
    inmueble := true
    entregaOArrendamientoDeInmueble := true
    contraprestacion := IVA.euros 200000 }

/-- Una donación de 10.000 € a una persona física. -/
def donacionAPersonaFisica : OperacionFrontera :=
  { onerosa := false
    transmitenteEmpresario := false
    sujetaAlIVA := false
    contraprestacion := IVA.euros 10000 }

/-- [LIVA 4.Uno] [LIVA 90.Uno] La venta del empresario está sujeta al IVA y su cuota al 21 por ciento son
2.100 €. -/
example : ventaEmpresario.sujetaAIVA = true ∧ ventaEmpresario.cuotaIVA = 210000 := by decide

/-- [LIVA 4.Cuatro] [LITPAJD 7.5] Esa misma venta no tributa por transmisiones patrimoniales onerosas en
ninguno de los dos modelos. -/
example : ventaEmpresario.noSujetaPorTPO = true ∧ ventaEmpresario.sujetaAlConceptoTPO = false := by
  decide

/-- [LIVA 4.Uno] [LISD 1] La donación no está sujeta al IVA por falta de onerosidad y sí al ISD. -/
example : donacionAPersonaFisica.sujetaAIVA = false ∧ donacionAPersonaFisica.sujetaAISD := by decide

/-- [LIVA 4.Cuatro] [LITPAJD 7.5] El inmueble exento de IVA vuelve a quedar sujeto a transmisiones
patrimoniales onerosas en los dos modelos. -/
example : ventaInmuebleExento.noSujetaPorTPO = false ∧ ventaInmuebleExento.sujetaAlConceptoTPO = true :=
  by decide

/-- [LIVA 4.Uno] Sin onerosidad no hay sujeción al IVA, sea cual sea el transmitente. -/
theorem sin_onerosidad_no_hay_iva (o : OperacionFrontera) (h : o.onerosa = false) :
    o.sujetaAIVA = false := by
  unfold OperacionFrontera.sujetaAIVA OperacionFrontera.operacionDelArticulo4
  exact IVA.HechoImponible.sin_onerosidad_no_hay_sujecion _ h

/-- [LIVA 4.Uno] [LISD 1] [LISD 3.1.b)] Una transmisión gratuita a una persona física queda fuera del IVA
y dentro del ISD: las dos fronteras se cierran a la vez. -/
theorem la_donacion_a_persona_fisica_tributa_por_isd (o : OperacionFrontera)
    (h1 : o.onerosa = false) (h2 : o.adquirentePersonaFisica = true) : o.sujetaAISD := by
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · unfold OperacionFrontera.incrementoISD
    simp [h1]
  · unfold OperacionFrontera.incrementoISD
    simp [h2]
  · unfold OperacionFrontera.hechoISD
    simp [ISD.SucesionesYDonaciones.Sujeto, h2]

/-- [LITPAJD 7.5] Una operación sujeta al IVA de un empresario no tributa por transmisiones patrimoniales
onerosas, salvo la entrega de inmueble incluida en un patrimonio empresarial no sujeto. -/
theorem la_operacion_sujeta_al_iva_no_tributa_por_tpo (o : OperacionFrontera)
    (h : o.sujetaAlIVA = true)
    (hp : o.patrimonioEmpresarialNoSujetoAlIVA = false ∨ o.inmueble = false ∨
      o.entregaOArrendamientoDeInmueble = false)
    (he : o.exentaEnIVA = false) : o.noSujetaPorTPO = true := by
  unfold OperacionFrontera.noSujetaPorTPO OperacionFrontera.operacionConIVA
  simp [ITPAJD.TransmisionesYActosJuridicos.NoSujetaPorIVA, h, he]
  rcases hp with hp | hp | hp <;> simp [hp]

/-- [LIVA 4.Cuatro] [LITPAJD 7.5] La entrega de un inmueble exento de IVA queda sujeta a transmisiones
patrimoniales onerosas en los dos modelos: es la excepción que las dos leyes mantienen. -/
theorem el_inmueble_exento_tributa_por_tpo_en_los_dos_modelos (o : OperacionFrontera)
    (he : o.exentaEnIVA = true) (hr : o.renunciaALaExencion = false) (hi : o.inmueble = true)
    (hentrega : o.entregaOArrendamientoDeInmueble = true) :
    o.noSujetaPorTPO = false ∧ o.sujetaAlConceptoTPO = true := by
  refine ⟨?_, ?_⟩
  · unfold OperacionFrontera.noSujetaPorTPO OperacionFrontera.operacionConIVA
    simp [ITPAJD.TransmisionesYActosJuridicos.NoSujetaPorIVA, he, hr, hi, hentrega]
  · unfold OperacionFrontera.sujetaAlConceptoTPO OperacionFrontera.operacionConInmueble
    simp [IVA.HechoImponible.sujetaAlConcepto, IVA.HechoImponible.excluidaDelConcepto,
      IVA.HechoImponible.exceptuadaDeLaNoSujecion, IVA.HechoImponible.recaeSobreInmuebles,
      he, hr, hi, hentrega]

/-- [LITPAJD 7.5] La renuncia a la exención del IVA devuelve la operación a la no sujeción por
transmisiones patrimoniales onerosas. -/
theorem la_renuncia_a_la_exencion_activa_la_no_sujecion (o : OperacionFrontera)
    (hr : o.renunciaALaExencion = true) (hs : o.sujetaAlIVA = true)
    (hp : o.patrimonioEmpresarialNoSujetoAlIVA = false) : o.noSujetaPorTPO = true :=
  ITPAJD.TransmisionesYActosJuridicos.la_renuncia_a_la_exencion_activa_la_no_sujecion
    o.operacionConIVA hr hs hp

/-- [LIVA 4.Cuatro] [LITPAJD 7.5] Los dos modelos de la frontera discrepan cuando el transmitente es
empresario pero la operación no está sujeta al IVA: el del art. 7.5 la declara no sujeta y el del
art. 4.Cuatro la declara sujeta al concepto. -/
theorem la_frontera_no_coincide_cuando_no_hay_sujecion_al_iva :
    ({ transmitenteEmpresario := true, sujetaAlIVA := false } : OperacionFrontera).noSujetaPorTPO =
        true ∧
      ({ transmitenteEmpresario := true, sujetaAlIVA := false } :
        OperacionFrontera).sujetaAlConceptoTPO = true := by
  decide

/-- [LIVA 4.Uno] La cuota del IVA de una contraprestación es siempre el 21 por ciento, sin superar la
contraprestación. -/
theorem la_cuota_del_iva_no_supera_la_contraprestacion (o : OperacionFrontera) :
    o.cuotaIVA ≤ o.contraprestacion := by
  unfold OperacionFrontera.cuotaIVA IVA.BaseSujetosYTipos.cuota
  exact IVA.aplicarPB_le_self _ _ (by decide)

end LeyEspanola.LGT.InteraccionImpuestos
