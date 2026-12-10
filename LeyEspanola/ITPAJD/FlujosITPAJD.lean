import LeyEspanola.ITPAJD.Tipos
import LeyEspanola.ITPAJD.TransmisionesYActosJuridicos

/-!
# Flujos completos del ITPAJD: calificación → base → tipo → exención → cuota

Este módulo no formaliza preceptos nuevos. Compone, en escenarios de extremo a extremo, las
definiciones de `LeyEspanola.ITPAJD.TransmisionesYActosJuridicos`, para comprobar que el resultado de
cada paso alimenta de verdad al siguiente: que la modalidad que sale de la calificación selecciona la
base y el tipo que le corresponden, que la exención se aplica a la cuota y no a la base, y que la
escritura notarial no vuelve a gravar lo que ya grava la operación.

El flujo tiene cinco pasos y cada uno es una función:

1. **Calificación** ([LITPAJD 1.2], [LITPAJD 2.1], [LITPAJD 7.5]): `ModalidadDelFlujo` decide por qué
   modalidad se liquida —o que no se liquida— a partir de la naturaleza real del acto y de los datos de
   la operación a efectos del Impuesto sobre el Valor Añadido; `CalificacionConforme` comprueba que los
   conceptos pretendidos son compatibles y contienen el que corresponde a esa modalidad.
2. **Base imponible** ([LITPAJD 7.2.B], [LITPAJD 10.2], [LITPAJD 10.5.j)], [LITPAJD 25], [LITPAJD 30.1]):
   `BaseDelFlujo` elige la regla según la modalidad: el valor de referencia del inmueble, el capital del
   préstamo, el nominal o los bienes entregados de la operación societaria, o la base del documento
   notarial.
3. **Tipo** ([LITPAJD 11.1], [LITPAJD 26], [LITPAJD 31.2]): `TipoDelFlujo` da el tipo estatal supletorio
   o el autonómico de las transmisiones patrimoniales onerosas, el 1 por 100 de las operaciones
   societarias y el 0,50 por 100 de la cuota gradual.
4. **Exención** ([LITPAJD 45]): `ExentaElFlujo` decide si el acto está exento por las letras A) o B) del
   apartado I, con el límite del apartado II, o por el número 11 en las operaciones societarias.
5. **Cuota** ([LITPAJD 11], [LITPAJD 26], [LITPAJD 31.2]): `CuotaIntegraDelFlujo` aplica a la base el
   tipo de la modalidad y `Liquidacion.cuota` anula la cuota si hay exención.

Se formalizan cinco flujos:

1. **Compraventa de inmueble usado entre particulares** (`pisoUsadoEntreParticulares`): no hay IVA, la
   base es el valor de referencia catastral del art. 10.2, el tipo el 6 por 100 supletorio del art. 11.1
   y no hay exención; la variante de protección oficial (`pisoUsadoDeProteccionOficial`) anula la cuota
   sin mover la base.
2. **Venta de vivienda nueva por el promotor** (`viviendaNuevaDelPromotor`): el art. 7.5 la declara no
   sujeta y el flujo se corta en el paso 1, sin base ni cuota; la misma venta con la entrega exenta de
   IVA vuelve al TPO (`viviendaUsadaPorEmpresarioExentaDeIVA`).
3. **Constitución y disolución de sociedad** (`constitucionDeSociedadLimitada`,
   `disolucionDeSociedadLimitada`): la base del art. 25 es el nominal en la constitución y los bienes
   entregados a los socios en la disolución; el número 11 exime la primera, y en ningún caso la escritura
   soporta además la cuota gradual.
4. **Préstamo con garantía hipotecaria** (`hipotecaDeVivienda`): el prestatario liquida transmisiones
   patrimoniales onerosas por el capital del art. 10.5.j), exenta por el número 15, y el prestamista
   liquida la cuota gradual sobre la base del art. 30.1 con el tipo del art. 31.2.
5. **Disolución de condominio** (`condominioSinExceso`, `condominioConExceso`): sin exceso de
   adjudicación no hay transmisión patrimonial onerosa y la escritura paga la cuota gradual; con exceso
   declarado ([LITPAJD 7.2.B]) el TPO grava el exceso y la escritura no vuelve a tributar.

Cada escenario es un `def` para que la variante se obtenga con `{ … with … }` de un solo campo; cada paso
se comprueba con `example … := by decide` sobre el escenario y con los teoremas de integración que
cierran el módulo.

## Desajustes del modelo, fricciones e interpretaciones

Desajuste del modelo: `ExcesoDeAdjudicacionLiquidable` (art. 7.2.B) solo formaliza el párrafo segundo, el
de las sucesiones por causa de muerte, con su umbral del 50 por 100; el párrafo primero —«los excesos de
adjudicación declarados»— no tiene umbral y el módulo no le da ni predicado ni importe. El flujo define
`HayExcesoDeAdjudicacion` y `CuantiaDelExceso` para la extinción de condominio y no usa la función de las
sucesiones, que mide otro umbral.
Caso: condominio al 50 por 100 sobre un piso de 300.000 € que se adjudica entero a uno de los cotitulares
sin compensación: el exceso es de 150.000 €; `ExcesoDeAdjudicacionLiquidable {} (euros 300000)
(euros 150000) (euros 150000) false` también devuelve `true`, pero el umbral del párrafo segundo no rige
en un condominio y esa función no da la base.
Fuente: LITPAJD art. 7.2.B) (BOE-A-1993-25359).

Desajuste del modelo: `SujetaACuotaVariable` (art. 31.2) recibe como dato externo
`sujetaAAlgunaDeLasDosPrimerasModalidades` y nada lo ata a la modalidad que devuelve el paso 1: una
escritura de un acto sujeto a transmisiones patrimoniales onerosas u operaciones societarias puede llevar
el dato en `false` y soportar la cuota gradual además de la cuota de la operación. El flujo lo ata: el
dato va en `true` en las escrituras societarias, sale de `!(NoSujetaPorIVA …)` en la de la compraventa y de
`HayExcesoDeAdjudicacion` en la del condominio, y lo dice aquí, sin tocar el módulo del título.
Caso: constitución de una sociedad limitada con 60.000 € de nominal: con el dato en `false` la escritura
pagaría 300 € de cuota gradual por un acto que ya está sujeto a la modalidad de operaciones societarias.
Fuente: LITPAJD arts. 31.2 y 45.I.B.11 (BOE-A-1993-25359).

Fricción: el art. 31.2 excluye la cuota gradual de las escrituras «no sujetas» a las dos primeras
modalidades, mientras que el art. 45.I.B.15 declara exento el préstamo y el art. 45.I.B.25 la escritura de
préstamo hipotecario con prestatario exento; leído al pie de la letra, el préstamo hipotecario está sujeto
a transmisiones patrimoniales onerosas —aunque exento—, de modo que su escritura tampoco pagaría la cuota
gradual, que es justamente lo que el art. 29, párrafo segundo, y el Real Decreto-ley 17/2018 presuponen al
dar el sujeto pasivo al prestamista. `SujetaACuotaVariable` ya documenta la lectura contraria; este módulo
la usa y por eso la escritura del flujo 4 se declara no sujeta a las dos primeras modalidades.
Caso: préstamo hipotecario de 200.000 € con 24.000 € de intereses garantizados: con la lectura adoptada
la escritura paga 1.120 € de cuota gradual; con la literal, 0 €.
Fuente: LITPAJD arts. 29, 31.2, 45.I.B.15 y 45.I.B.25 (BOE-A-1993-25359), en la redacción del art. único
del Real Decreto-ley 17/2018, de 8 de noviembre (BOE-A-2018-15344), y
`TransmisionesYActosJuridicos.SujetaACuotaVariable`.

Interpretación: en la extinción de condominio el exceso de adjudicación se grava al tipo de los inmuebles
—el del art. 11.1.a) para la transmisión de bienes inmuebles— y no al 4 por 100 del «cualquier otro acto
sujeto»: lo que se transmite es una cuota de un inmueble.
Caso: exceso de 150.000 € sobre un piso: al 6 por 100 son 9.000 €; al 4 por 100, 6.000 €.
Fuente: LITPAJD arts. 7.2.B y 11.1.a) (BOE-A-1993-25359).

Simplificación: la base del documento notarial se toma de la regla del art. 30.1 que el escenario elige
—valor declarado, valor del inmueble del art. 10 o capital garantizado con sus accesorios— y no se
comprueba que sea la que corresponde al tipo de escritura; el art. 30 no da una función única y el flujo no
la inventa.
Caso: la escritura del condominio sin exceso declara 150.000 € y paga el 0,50 por 100, 750 €; tomada como
capital garantizado la base sería 0 € y la cuota también.
Fuente: LITPAJD art. 30.1 (BOE-A-1993-25359).

Simplificación: `ObjetoTPODelActo` devuelve `otroActoSujeto` para las operaciones societarias porque es una
función total; el dato no se usa en esa modalidad, cuyo tipo fija el art. 26.
Caso: una disolución de sociedad con 200.000 € de bienes entregados tributa al 1 por 100 (2.000 €) y no al
4 por 100 que daría el objeto supletorio.
Fuente: LITPAJD arts. 11.1 y 26 (BOE-A-1993-25359).
-/

namespace LeyEspanola.ITPAJD.FlujosITPAJD

open LeyEspanola.ITPAJD
open LeyEspanola.ITPAJD.TransmisionesYActosJuridicos

/-! ## Paso 1. Calificación: IVA, transmisiones patrimoniales onerosas, operaciones societarias y
actos jurídicos documentados -/

/-- [LITPAJD 1.1] Concepto por el que se liquida cada una de las tres modalidades del tributo. -/
def ConceptoDeLaModalidad : Modalidad → Conceptos → Bool
  | .transmisionesPatrimonialesOnerosas, c => c.tpo
  | .operacionesSocietarias, c => c.os
  | .actosJuridicosDocumentados, c => c.ajd

/-- [LITPAJD 1.1] Conceptos por los que puede liquidarse un acto de una modalidad dada. `none` es la
operación no sujeta, que no se liquida por ningún concepto. -/
def ConceptosDelFlujo : Option Modalidad → Conceptos
  | none => {}
  | some .transmisionesPatrimonialesOnerosas => { tpo := true }
  | some .operacionesSocietarias => { os := true }
  | some .actosJuridicosDocumentados => { ajd := true }

/-- Datos del paso de calificación. -/
structure CalificacionFiscal where
  /-- [LITPAJD 2.1] Naturaleza real del acto y denominación que le dan las partes. -/
  naturaleza : Calificacion := {}
  /-- [LITPAJD 7.5] Datos de la operación a efectos de la incompatibilidad con el IVA. -/
  operacionConIVA : OperacionConIVA := {}
  /-- [LITPAJD 1.2] Conceptos por los que se pretende liquidar. -/
  conceptosPretendidos : Conceptos := {}
  deriving Repr, DecidableEq

/-- [LITPAJD 2.1, 7.5] Paso 1 del flujo: la modalidad por la que se liquida el acto. La no sujeción por
el Impuesto sobre el Valor Añadido solo alcanza a la modalidad de transmisiones patrimoniales onerosas,
que es la que el art. 7.5 enumera; las operaciones societarias y los actos jurídicos documentados se
liquidan siempre por su naturaleza real. `none` = no sujeto. -/
def ModalidadDelFlujo (c : CalificacionFiscal) : Option Modalidad :=
  match ModalidadLiquidable c.naturaleza with
  | .transmisionesPatrimonialesOnerosas =>
      match NoSujetaPorIVA c.operacionConIVA with
      | true => none
      | false => some .transmisionesPatrimonialesOnerosas
  | m => some m

/-- [LITPAJD 1.2, 2.1, 7.5] La calificación es conforme si los conceptos pretendidos son compatibles
—no acumulan transmisiones patrimoniales onerosas y operaciones societarias— y contienen el que
corresponde a la modalidad del paso 1, o ninguno si la operación no está sujeta. -/
def CalificacionConforme (c : CalificacionFiscal) : Prop :=
  Compatible c.conceptosPretendidos ∧
    (match ModalidadDelFlujo c with
      | none => c.conceptosPretendidos = {}
      | some m => ConceptoDeLaModalidad m c.conceptosPretendidos = true)

instance (c : CalificacionFiscal) : Decidable (CalificacionConforme c) := by
  unfold CalificacionConforme
  cases ModalidadDelFlujo c <;> infer_instance

/-- [LITPAJD 2.1] La modalidad del flujo no depende de la denominación que las partes dan al acto. -/
@[simp] theorem modalidadDelFlujo_conceptos (c : CalificacionFiscal) (k : Conceptos) :
    ModalidadDelFlujo { c with conceptosPretendidos := k } = ModalidadDelFlujo c := rfl

example : ModalidadDelFlujo {} = some .transmisionesPatrimonialesOnerosas := by decide
example : ModalidadDelFlujo { operacionConIVA := { sujetaAlIVA := true } } = none := by decide
example :
    ModalidadDelFlujo {
      naturaleza := { naturalezaReal := .actosJuridicosDocumentados }
      operacionConIVA := { transmitenteEmpresarioOProfesional := true, sujetaAlIVA := true } } =
      some .actosJuridicosDocumentados := by decide
example :
    ModalidadDelFlujo {
      naturaleza := { naturalezaReal := .operacionesSocietarias }
      operacionConIVA := { sujetaAlIVA := true } } = some .operacionesSocietarias := by decide
example : CalificacionConforme { conceptosPretendidos := { tpo := true, ajd := true } } := by decide
example : ¬ CalificacionConforme { conceptosPretendidos := { tpo := true, os := true } } := by decide
example : ¬ CalificacionConforme { conceptosPretendidos := { os := true } } := by decide
example : CalificacionConforme
    { operacionConIVA := { sujetaAlIVA := true }, conceptosPretendidos := {} } := by decide

/-- [LITPAJD 1.2, 2.1, 7.5] Para cualquier calificación hay un juego de conceptos que la cumple: el que
corresponde a la modalidad que resulta del paso 1. El modelo no deja actos sin una liquidación posible. -/
theorem la_calificacion_del_flujo_es_conforme (c : CalificacionFiscal) :
    CalificacionConforme { c with conceptosPretendidos := ConceptosDelFlujo (ModalidadDelFlujo c) } := by
  unfold CalificacionConforme
  rw [modalidadDelFlujo_conceptos]
  cases h : ModalidadDelFlujo c
  · simp [h, ConceptosDelFlujo, Compatible]
  · rename_i m
    cases m <;> simp [h, ConceptosDelFlujo, Compatible, ConceptoDeLaModalidad]

/-- [LITPAJD 7.5] La no sujeción por el Impuesto sobre el Valor Añadido solo alcanza a la modalidad de
transmisiones patrimoniales onerosas: un acto de otra naturaleza se liquida aunque el transmitente sea
empresario y la operación esté sujeta al IVA. -/
theorem la_no_sujecion_del_iva_solo_alcanza_al_tpo (c : CalificacionFiscal)
    (h : c.naturaleza.naturalezaReal ≠ .transmisionesPatrimonialesOnerosas) :
    ∃ m, ModalidadDelFlujo c = some m := by
  cases hreal : c.naturaleza.naturalezaReal
  · exact absurd hreal h
  · exact ⟨.operacionesSocietarias, by simp [ModalidadDelFlujo, ModalidadLiquidable, hreal]⟩
  · exact ⟨.actosJuridicosDocumentados, by simp [ModalidadDelFlujo, ModalidadLiquidable, hreal]⟩

/-! ## Paso 2. Base imponible -/

/-- [LITPAJD 30.1] Regla de base aplicable a la primera copia del documento notarial. -/
inductive BaseDelDocumento where
  /-- Valor declarado de la cosa o cantidad, sin perjuicio de la comprobación administrativa. -/
  | porValorDeclarado (valorDeclarado : Centimos)
  /-- Valor del inmueble, que no puede quedar por debajo del del art. 10. -/
  | porInmueble (valorDeclarado baseDelArticulo10 : Centimos)
  /-- Capital garantizado con los intereses, indemnizaciones y penas asegurados. -/
  | porDerechoDeGarantia (capitalGarantizado intereses indemnizaciones penas : Centimos)
  deriving Repr, DecidableEq

/-- [LITPAJD 30.1] Base imponible de la primera copia según la regla que le corresponde. -/
def BaseDelDocumento.imponible : BaseDelDocumento → Centimos
  | .porValorDeclarado valor => BaseDeLaPrimeraCopia valor
  | .porInmueble valor baseDelArticulo10 => BaseDeLaPrimeraCopiaDeInmueble valor baseDelArticulo10
  | .porDerechoDeGarantia capital intereses indemnizaciones penas =>
      BaseDelDerechoDeGarantiaEnAJD capital intereses indemnizaciones penas

/-- Objeto del acto a efectos de la base imponible, con la regla del art. 10 o del art. 25 que le
corresponde. -/
inductive ObjetoDelActo where
  /-- [LITPAJD 10.2] Inmueble: valor de referencia frente a declarado, precio y valor de mercado. -/
  | inmueble (valores : ValorDelInmueble)
  /-- [LITPAJD 10.5.j)] Préstamo o cuenta de crédito. -/
  | prestamo (capital realmenteUtilizado : Centimos) (esCuentaDeCredito : Bool)
  /-- [LITPAJD 25] Operación societaria, con su clase de sociedad y sus datos de base. -/
  | operacionSocietaria (clase : ClaseDeSociedad) (operacion : OperacionSocietaria)
      (datos : DatosDeLaBaseOS)
  /-- [LITPAJD 7.2.B] Exceso de adjudicación declarado al extinguirse un condominio. -/
  | excesoDeCondominio (cuota valorAdjudicado : Centimos)
  deriving Repr, DecidableEq

/-- [LITPAJD 7.2.B] Importe del exceso de adjudicación declarado: lo adjudicado por encima de la cuota
que al adjudicatario corresponde en el condominio. -/
def CuantiaDelExceso (cuota valorAdjudicado : Centimos) : Centimos :=
  restarTruncado valorAdjudicado cuota

/-- [LITPAJD 7.2.B] Hay exceso de adjudicación declarado cuando lo adjudicado supera la cuota del
adjudicatario. -/
def HayExcesoDeAdjudicacion (cuota valorAdjudicado : Centimos) : Bool :=
  decide (cuota < valorAdjudicado)

/-- [LITPAJD 7.2.B, 10.2, 10.5.j), 25] Paso 2 del flujo: la base imponible del acto según su objeto. -/
def BaseImponibleDelActo : ObjetoDelActo → Centimos
  | .inmueble valores => BaseImponibleInmueble valores
  | .prestamo capital utilizado cuenta => BaseDelPrestamo capital utilizado cuenta
  | .operacionSocietaria clase operacion datos => BaseImponibleOS clase operacion datos
  | .excesoDeCondominio cuota adjudicado =>
      if HayExcesoDeAdjudicacion cuota adjudicado then CuantiaDelExceso cuota adjudicado else 0

/-- Documento notarial que documenta el acto: los datos de la cuota gradual del art. 31.2 y la regla de
base del art. 30.1 que le corresponde. -/
structure DocumentoNotarialDelFlujo where
  /-- [LITPAJD 31.2] Datos que deciden si la primera copia soporta la cuota gradual. -/
  cuotaVariable : DocumentoParaLaCuotaVariable := {}
  /-- [LITPAJD 30.1] Regla de base aplicable a la primera copia. -/
  base : BaseDelDocumento := .porValorDeclarado 0
  deriving Repr, DecidableEq

/-- [LITPAJD 30.1, 31.2] Paso 2 según la modalidad: los actos jurídicos documentados toman la base del
documento; las otras dos modalidades, la del acto. -/
def BaseDelFlujo (m : Modalidad) (o : ObjetoDelActo) (doc : DocumentoNotarialDelFlujo) : Centimos :=
  match m with
  | .actosJuridicosDocumentados => doc.base.imponible
  | _ => BaseImponibleDelActo o

example : BaseImponibleDelActo
    (.inmueble { valorDeReferencia := some (euros 150000), valorDeclarado := euros 140000,
                 precioPactado := euros 140000 }) = euros 150000 := by decide
example : BaseImponibleDelActo (.prestamo (euros 200000) (euros 200000) false) = euros 200000 :=
  by decide
example : BaseImponibleDelActo
    (.operacionSocietaria .limitaLaResponsabilidad .constitucionDeSociedad
      { nominalOFijadoOAmpliado := euros 60000 }) = euros 60000 := by decide
example : BaseImponibleDelActo (.excesoDeCondominio (euros 150000) (euros 300000)) =
    euros 150000 := by decide
example : BaseImponibleDelActo (.excesoDeCondominio (euros 150000) (euros 150000)) = 0 := by decide
example : BaseDelFlujo .actosJuridicosDocumentados (.prestamo 0 0 false)
    { base := .porDerechoDeGarantia (euros 200000) (euros 24000) 0 0 } = euros 224000 := by decide

/-- [LITPAJD 7.2.B] Si lo adjudicado no supera la cuota, el exceso es nulo y la base del condominio
también: la extinción se limita a dividir lo que ya era de cada uno. -/
theorem el_exceso_de_condominio_es_la_diferencia (cuota adjudicado : Centimos) (h : cuota ≤ adjudicado) :
    BaseImponibleDelActo (.excesoDeCondominio cuota adjudicado) = adjudicado - cuota := by
  unfold BaseImponibleDelActo HayExcesoDeAdjudicacion CuantiaDelExceso restarTruncado
  by_cases hlt : cuota < adjudicado
  · simp [hlt]
  · have hle : adjudicado ≤ cuota := Nat.le_of_not_lt hlt
    have heq : adjudicado = cuota := Nat.le_antisymm hle h
    simp [heq]

/-- [LITPAJD 10.2] La base del inmueble en el flujo no puede quedar por debajo del valor de referencia:
el paso 2 hereda la regla del art. 10.2 y no la reinterpreta. -/
theorem la_base_del_inmueble_no_baja_del_valor_de_referencia (valores : ValorDelInmueble)
    (r : Centimos) (doc : DocumentoNotarialDelFlujo) (h : valores.valorDeReferencia = some r) :
    r ≤ BaseDelFlujo .transmisionesPatrimonialesOnerosas (.inmueble valores) doc :=
  la_base_no_baja_del_valor_de_referencia valores r h

/-! ## Paso 3. Tipo impositivo -/

/-- [LITPAJD 11.1] Objeto del acto a efectos del tipo del art. 11.1. En las operaciones societarias el
dato no se usa: su tipo lo fija el art. 26. -/
def ObjetoTPODelActo : ObjetoDelActo → ObjetoTPO
  | .inmueble _ => .inmueble
  | .prestamo _ _ _ => .prestamo
  | .operacionSocietaria _ _ _ => .otroActoSujeto
  | .excesoDeCondominio _ _ => .inmueble

/-- [LITPAJD 11.1, 26, 31.2] Paso 3 del flujo: el tipo de la modalidad que fijó el paso 1. -/
def TipoDelFlujo (m : Modalidad) (o : ObjetoDelActo) (tipoTPO tipoAJD : Option PuntosBasicos) :
    PuntosBasicos :=
  match m with
  | .transmisionesPatrimonialesOnerosas => TipoAplicable (ObjetoTPODelActo o) tipoTPO
  | .operacionesSocietarias => TipoOS
  | .actosJuridicosDocumentados => TipoDeLaCuotaVariable tipoAJD

example : TipoDelFlujo .transmisionesPatrimonialesOnerosas (.inmueble {}) none none = 600 := by decide
example : TipoDelFlujo .transmisionesPatrimonialesOnerosas (.prestamo 0 0 false) none none = 100 :=
  by decide
example : TipoDelFlujo .operacionesSocietarias (.prestamo 0 0 false) none none = 100 := by decide
example : TipoDelFlujo .actosJuridicosDocumentados (.prestamo 0 0 false) none none = 50 := by decide
example : TipoDelFlujo .transmisionesPatrimonialesOnerosas (.inmueble {}) (some 1000) none = 1000 :=
  by decide
example : TipoDelFlujo .actosJuridicosDocumentados (.prestamo 0 0 false) none (some 150) = 150 :=
  by decide

/-- [LITPAJD 11.1] El tipo que aprueba la comunidad autónoma prevalece en el flujo sobre el estatal
supletorio, sin que el paso 3 lo cambie. -/
theorem el_tipo_autonomico_prevalece_en_el_flujo (o : ObjetoDelActo) (pb : PuntosBasicos)
    (tipoAJD : Option PuntosBasicos) :
    TipoDelFlujo .transmisionesPatrimonialesOnerosas o (some pb) tipoAJD = pb := rfl

/-- [LITPAJD 26] En las operaciones societarias el tipo no depende del objeto ni del tipo autonómico del
TPO: es el 1 por 100 del art. 26. -/
theorem el_tipo_societario_no_depende_del_objeto (o : ObjetoDelActo)
    (tipoTPO tipoAJD : Option PuntosBasicos) :
    TipoDelFlujo .operacionesSocietarias o tipoTPO tipoAJD = 100 := rfl

/-! ## Paso 4. Exenciones -/

/-- [LITPAJD 45] Causa de exención o beneficio que se invoca en el paso 4. -/
inductive CausaDeExencion where
  /-- No se invoca ninguna: el acto tributa. -/
  | ninguna
  /-- [LITPAJD 45.I.A] Exención subjetiva, con los datos que el art. 45.II necesita para decidir si se
  aplica. -/
  | subjetiva (sujeto : SujetoExento) (limite : BeneficioFiscal)
  /-- [LITPAJD 45.I.B] Exención objetiva, con los mismos datos. -/
  | objetiva (supuesto : SupuestoExento) (limite : BeneficioFiscal)
  /-- [LITPAJD 45.I.B.11] Exención de la operación societaria por el número 11. -/
  | societaria (operacion : OperacionSocietaria)
  deriving Repr, DecidableEq

/-- [LITPAJD 45] Paso 4 del flujo: si el acto está exento. Las exenciones de las letras A) y B) del
apartado I quedan sujetas al límite del apartado II; la del número 11 solo se aplica a la modalidad de
operaciones societarias y solo alcanza a las cuatro operaciones que el número enumera. -/
def ExentaElFlujo (c : Criterios) (m : Modalidad) : CausaDeExencion → Bool
  | .ninguna => false
  | .subjetiva sujeto limite => ExentoSubjetivo sujeto && AplicableElBeneficio c limite
  | .objetiva supuesto limite => ExentoObjetivo supuesto && AplicableElBeneficio c limite
  | .societaria operacion =>
      match m with
      | .operacionesSocietarias => ExentaPorElNumero11 operacion
      | _ => false

example : ExentaElFlujo {} .operacionesSocietarias (.societaria .constitucionDeSociedad) = true :=
  by decide
example : ExentaElFlujo {} .operacionesSocietarias (.societaria .disolucionDeSociedad) = false :=
  by decide
example : ExentaElFlujo {} .transmisionesPatrimonialesOnerosas (.objetiva .depositosYPrestamos {}) =
    true := by decide
example : ExentaElFlujo {} .transmisionesPatrimonialesOnerosas .ninguna = false := by decide
example : ExentaElFlujo {} .transmisionesPatrimonialesOnerosas (.societaria .constitucionDeSociedad) =
    false := by decide

/-- [LITPAJD 45.I.B.11] La constitución de sociedades, el aumento de capital, las aportaciones que no
supongan aumento y el traslado de sede desde fuera de la Unión quedan exentos por el número 11. -/
theorem la_constitucion_esta_exenta_por_el_numero_11 (o : OperacionSocietaria)
    (h : o = .constitucionDeSociedad ∨ o = .aumentoDeCapital ∨
      o = .aportacionDeSocioSinAumentoDeCapital ∨
        o = .trasladoASpanaDeSedeODomicilioDesdeFueraDeLaUnion) :
    ExentaElFlujo {} .operacionesSocietarias (.societaria o) = true := by
  rcases h with h | h | h | h <;> simp [ExentaElFlujo, ExentaPorElNumero11, h]

/-- [LITPAJD 45.II] Los beneficios fiscales no se aplican, en ningún caso, a las escrituras, actas o
testimonios notariales gravados por el art. 31.1: el paso 4 no puede dejar sin papel timbrado una
escritura. -/
theorem el_limite_del_45II_cierra_el_paso_4 (c : Criterios) (m : Modalidad) (limite : BeneficioFiscal)
    (h : limite.esDocumentoNotarialGravadoPorElArt311 = true) :
    ExentaElFlujo c m (.objetiva .depositosYPrestamos limite) = false := by
  simp [ExentaElFlujo, ningun_beneficio_alcanza_al_papel_timbrado c limite h]

/-! ## Paso 5. Cuota tributaria -/

/-- Hoja de liquidación de un acto: el resultado de los cinco pasos. -/
structure Liquidacion where
  /-- Paso 1: modalidad por la que se liquida; `none` = no sujeto por el art. 7.5. -/
  modalidad : Option Modalidad := none
  /-- Paso 2: base imponible. -/
  baseImponible : Centimos := 0
  /-- Paso 3: tipo impositivo en puntos básicos. -/
  tipo : PuntosBasicos := 0
  /-- Paso 4: si el acto está exento. -/
  exenta : Bool := false
  /-- Paso 5: cuota íntegra antes de la exención. -/
  cuotaIntegra : Centimos := 0
  deriving Repr, DecidableEq

/-- Cuota que se ingresa: la íntegra, salvo que el paso 4 declare la exención. Un acto no sujeto no
llega aquí con base ni cuota, de modo que también devuelve cero. -/
def Liquidacion.cuota (l : Liquidacion) : Centimos :=
  if l.exenta then 0 else l.cuotaIntegra

/-- [LITPAJD 11, 26, 31.2] Paso 5 del flujo: la cuota íntegra de la modalidad del paso 1 sobre la base
del paso 2, con el tipo del paso 3. -/
def CuotaIntegraDelFlujo (m : Modalidad) (base : Centimos) (o : ObjetoDelActo)
    (doc : DocumentoNotarialDelFlujo) (tipoTPO tipoAJD : Option PuntosBasicos) : Centimos :=
  match m with
  | .transmisionesPatrimonialesOnerosas => CuotaTPO base (ObjetoTPODelActo o) tipoTPO
  | .operacionesSocietarias => CuotaOS base
  | .actosJuridicosDocumentados => CuotaVariableAJD doc.cuotaVariable base tipoAJD

/-- Los cinco pasos encadenados: la calificación del paso 1 elige la base y el tipo de los pasos 2 y 3,
la exención del paso 4 decide si la cuota del paso 5 se ingresa. -/
def LiquidacionDelActo (c : Criterios) (cal : CalificacionFiscal) (o : ObjetoDelActo)
    (doc : DocumentoNotarialDelFlujo) (causa : CausaDeExencion)
    (tipoTPO tipoAJD : Option PuntosBasicos) : Liquidacion :=
  match ModalidadDelFlujo cal with
  | none => {}
  | some m =>
      { modalidad := some m
        baseImponible := BaseDelFlujo m o doc
        tipo := TipoDelFlujo m o tipoTPO tipoAJD
        exenta := ExentaElFlujo c m causa
        cuotaIntegra := CuotaIntegraDelFlujo m (BaseDelFlujo m o doc) o doc tipoTPO tipoAJD }

example : (LiquidacionDelActo {} {} (.inmueble { valorDeReferencia := some (euros 150000) })
    {} .ninguna none none).cuota = euros 9000 := by decide
example : (LiquidacionDelActo {} {} (.inmueble { valorDeReferencia := some (euros 150000) })
    {} .ninguna none none).tipo = 600 := by decide

/-- [LITPAJD 7.5] Sin sujeción no hay cuota: cuando el paso 1 devuelve `none`, la liquidación no tiene
base, ni tipo, ni cuota, por muchos datos que traiga el escenario. -/
theorem sin_sujecion_por_iva_no_hay_cuota (c : Criterios) (cal : CalificacionFiscal)
    (o : ObjetoDelActo) (doc : DocumentoNotarialDelFlujo) (causa : CausaDeExencion)
    (tipoTPO tipoAJD : Option PuntosBasicos) (h : ModalidadDelFlujo cal = none) :
    (LiquidacionDelActo c cal o doc causa tipoTPO tipoAJD).cuota = 0 := by
  simp [LiquidacionDelActo, h, Liquidacion.cuota]

/-- [LITPAJD 45] La exención no toca ni la base ni el tipo: dos liquidaciones del mismo acto que solo
difieren en la causa de exención tienen la misma base imponible y el mismo tipo. -/
theorem la_exencion_no_altera_la_base_ni_el_tipo (c : Criterios) (cal : CalificacionFiscal)
    (o : ObjetoDelActo) (doc : DocumentoNotarialDelFlujo) (x y : CausaDeExencion)
    (tipoTPO tipoAJD : Option PuntosBasicos) :
    (LiquidacionDelActo c cal o doc x tipoTPO tipoAJD).baseImponible =
        (LiquidacionDelActo c cal o doc y tipoTPO tipoAJD).baseImponible ∧
      (LiquidacionDelActo c cal o doc x tipoTPO tipoAJD).tipo =
        (LiquidacionDelActo c cal o doc y tipoTPO tipoAJD).tipo := by
  cases h : ModalidadDelFlujo cal <;> simp [LiquidacionDelActo, h]

/-- [LITPAJD 45] La exención anula la cuota que el paso 5 había calculado. -/
theorem la_exencion_anula_la_cuota (c : Criterios) (cal : CalificacionFiscal) (o : ObjetoDelActo)
    (doc : DocumentoNotarialDelFlujo) (causa : CausaDeExencion) (tipoTPO tipoAJD : Option PuntosBasicos)
    (m : Modalidad) (hm : ModalidadDelFlujo cal = some m)
    (h : ExentaElFlujo c m causa = true) :
    (LiquidacionDelActo c cal o doc causa tipoTPO tipoAJD).cuota = 0 := by
  simp [LiquidacionDelActo, hm, Liquidacion.cuota, h]

/-- [LITPAJD 45] La cuota que se ingresa nunca excede la íntegra: la exención solo puede bajarla hasta
cero. -/
theorem la_cuota_no_excede_la_integra (l : Liquidacion) : l.cuota ≤ l.cuotaIntegra := by
  unfold Liquidacion.cuota
  split
  · exact Nat.zero_le _
  · exact Nat.le_refl _

/-- [LITPAJD 11.1] En las transmisiones patrimoniales onerosas cuya base no se liquida por la escala de
valores, la cuota del flujo es el tipo del paso 3 por la base del paso 2. -/
theorem la_cuota_del_flujo_es_el_tipo_por_la_base (c : Criterios) (cal : CalificacionFiscal)
    (o : ObjetoDelActo) (doc : DocumentoNotarialDelFlujo) (causa : CausaDeExencion)
    (pb : PuntosBasicos) (hm : ModalidadDelFlujo cal = some .transmisionesPatrimonialesOnerosas)
    (ho : ObjetoTPODelActo o ≠ .valores) :
    (LiquidacionDelActo c cal o doc causa (some pb) none).cuotaIntegra =
      aplicarPuntosBasicos (BaseImponibleDelActo o) pb := by
  simp [LiquidacionDelActo, hm, CuotaIntegraDelFlujo, BaseDelFlujo,
    la_cuota_es_el_tipo_por_la_base (BaseImponibleDelActo o) (ObjetoTPODelActo o) pb ho]

/-- [LITPAJD 31.2] La cuota gradual no se acumula a la modalidad de la operación: si la escritura está
sujeta a las dos primeras modalidades, el paso 5 devuelve cero por muchos datos que traiga el documento. -/
theorem la_escritura_sujeta_a_la_operacion_no_paga_cuota_gradual (d : DocumentoParaLaCuotaVariable)
    (base : Centimos) (tipoAJD : Option PuntosBasicos)
    (h : d.sujetaAAlgunaDeLasDosPrimerasModalidades = true) : CuotaVariableAJD d base tipoAJD = 0 := by
  simp [CuotaVariableAJD, SujetaACuotaVariable, h]

/-! ## Flujo 1. Compraventa de inmueble usado -/

/-- Escenario de una compraventa de inmueble: la condición del transmitente a efectos del IVA, los
valores del art. 10.2, el tipo autonómico y la exención que se invoca. -/
structure EscenarioCompraventa where
  /-- [LITPAJD 7.5] Condición del transmitente y sujeción al IVA. -/
  operacionConIVA : OperacionConIVA := {}
  /-- [LITPAJD 10.2] Valor de referencia, declarado, precio pactado y valor de mercado. -/
  valores : ValorDelInmueble := {}
  /-- [LITPAJD 11.1] Tipo aprobado por la comunidad autónoma, si lo hay. -/
  tipoAutonomico : Option PuntosBasicos := none
  /-- [LITPAJD 45] Causa de exención que se invoca. -/
  exencion : CausaDeExencion := .ninguna
  deriving Repr, DecidableEq

namespace EscenarioCompraventa

/-- [LITPAJD 7.1.A, 7.5] La calificación de la compraventa: transmisión onerosa inter vivos, con los
conceptos de TPO y AJD, que son los que las partes invocan. -/
def calificacion (e : EscenarioCompraventa) : CalificacionFiscal :=
  { naturaleza := { naturalezaReal := .transmisionesPatrimonialesOnerosas }
    operacionConIVA := e.operacionConIVA
    conceptosPretendidos := { tpo := true, ajd := true } }

/-- [LITPAJD 10.2] El objeto del acto es el inmueble con sus valores. -/
def objeto (e : EscenarioCompraventa) : ObjetoDelActo := .inmueble e.valores

/-- [LITPAJD 30.1, 31.2] La escritura de la compraventa: primera copia de acto inscribible, cuya base es
el valor declarado, que no puede quedar por debajo del valor del art. 10.2 que el paso 2 calcula para el
mismo inmueble. El dato de la sujeción a las dos primeras modalidades se ata al paso 1, como en el flujo
del condominio, y no se deja a mano. -/
def escritura (e : EscenarioCompraventa) : DocumentoNotarialDelFlujo :=
  { cuotaVariable :=
      { primeraCopiaDeEscrituraOActa := true
        objetoValuable := true
        inscribibleEnAlgunoDeEsosRegistros := true
        sujetaAAlgunaDeLasDosPrimerasModalidades := !(NoSujetaPorIVA e.operacionConIVA) }
    base := .porInmueble e.valores.valorDeclarado (BaseImponibleInmueble e.valores) }

/-- La liquidación completa de la compraventa. -/
def liquidacion (e : EscenarioCompraventa) : Liquidacion :=
  LiquidacionDelActo {} e.calificacion e.objeto e.escritura e.exencion e.tipoAutonomico none

/-- La liquidación de la escritura por la modalidad de actos jurídicos documentados. -/
def liquidacionAJD (e : EscenarioCompraventa) : Liquidacion :=
  LiquidacionDelActo {} { e.calificacion with naturaleza := { naturalezaReal := .actosJuridicosDocumentados } }
    e.objeto e.escritura .ninguna none none

end EscenarioCompraventa

/-- Compraventa de un piso usado entre particulares: el transmitente no es empresario y la operación no
está sujeta al IVA; el valor de referencia catastral, 150.000 €, supera el precio y lo declarado,
140.000 €, de modo que la base es el valor de referencia; sin tipo autonómico rige el 6 por 100 del
art. 11.1 y no hay exención. -/
def pisoUsadoEntreParticulares : EscenarioCompraventa where
  valores :=
    { valorDeReferencia := some (euros 150000)
      valorDeclarado := euros 140000
      precioPactado := euros 140000
      valorDeMercado := euros 145000 }

example : pisoUsadoEntreParticulares.liquidacion.modalidad =
    some .transmisionesPatrimonialesOnerosas := by decide
example : pisoUsadoEntreParticulares.liquidacion.baseImponible = euros 150000 := by decide
example : pisoUsadoEntreParticulares.liquidacion.tipo = 600 := by decide
example : pisoUsadoEntreParticulares.liquidacion.exenta = false := by decide
example : pisoUsadoEntreParticulares.liquidacion.cuota = euros 9000 := by decide
example : pisoUsadoEntreParticulares.liquidacionAJD.baseImponible = euros 150000 := by decide
example : pisoUsadoEntreParticulares.liquidacionAJD.cuota = 0 := by decide

/-- La misma compraventa con un tipo autonómico del 10 por 100: cambia el paso 3 y con él la cuota; la
base del paso 2 es la misma. -/
def pisoUsadoConTipoAutonomico : EscenarioCompraventa :=
  { pisoUsadoEntreParticulares with tipoAutonomico := some 1000 }

example : pisoUsadoConTipoAutonomico.liquidacion.tipo = 1000 := by decide
example : pisoUsadoConTipoAutonomico.liquidacion.baseImponible = euros 150000 := by decide
example : pisoUsadoConTipoAutonomico.liquidacion.cuota = euros 15000 := by decide

/-- La misma compraventa sin valor de referencia certificable: la base pasa a ser el valor de mercado del
art. 10.2, 145.000 €, y la cuota baja a 8.700 €. -/
def pisoUsadoSinValorDeReferencia : EscenarioCompraventa :=
  { pisoUsadoEntreParticulares with valores := { pisoUsadoEntreParticulares.valores with valorDeReferencia := none } }

example : pisoUsadoSinValorDeReferencia.liquidacion.baseImponible = euros 145000 := by decide
example : pisoUsadoSinValorDeReferencia.liquidacion.cuota = euros 8700 := by decide

/-- La misma compraventa con un precio superior al valor de referencia: el precio, 160.000 €, prevalece
sobre el valor de referencia por la regla del art. 10.2. -/
def pisoUsadoConPrecioSuperior : EscenarioCompraventa :=
  { pisoUsadoEntreParticulares with
    valores :=
      { pisoUsadoEntreParticulares.valores with
        precioPactado := euros 160000
        valorDeclarado := euros 160000 } }

example : pisoUsadoConPrecioSuperior.liquidacion.baseImponible = euros 160000 := by decide
example : pisoUsadoConPrecioSuperior.liquidacion.cuota = euros 9600 := by decide

/-- La misma compraventa de una vivienda de protección oficial ([LITPAJD 45.I.B.12]): el paso 4 anula la
cuota y deja intacta la base del paso 2. -/
def pisoUsadoDeProteccionOficial : EscenarioCompraventa :=
  { pisoUsadoEntreParticulares with exencion := .objetiva .viviendasDeProteccionOficial {} }

example : pisoUsadoDeProteccionOficial.liquidacion.baseImponible = euros 150000 := by decide
example : pisoUsadoDeProteccionOficial.liquidacion.tipo = 600 := by decide
example : pisoUsadoDeProteccionOficial.liquidacion.exenta = true := by decide
example : pisoUsadoDeProteccionOficial.liquidacion.cuota = 0 := by decide

/-! ## Flujo 2. Venta de vivienda nueva por el promotor: no sujeción por IVA -/

/-- Venta de vivienda nueva por el promotor: el transmitente es empresario y la entrega está sujeta al
IVA, de modo que el art. 7.5 la declara no sujeta por transmisiones patrimoniales onerosas y el flujo se
corta en el paso 1, sin base ni cuota, por muchos datos que traiga el escenario. -/
def viviendaNuevaDelPromotor : EscenarioCompraventa where
  operacionConIVA :=
    { transmitenteEmpresarioOProfesional := true
      sujetaAlIVA := true
      inmueble := true
      entregaOArrendamientoDeInmueble := true }
  valores :=
    { valorDeReferencia := some (euros 200000)
      valorDeclarado := euros 200000
      precioPactado := euros 200000
      valorDeMercado := euros 200000 }

example : viviendaNuevaDelPromotor.liquidacion.modalidad = none := by decide
example : viviendaNuevaDelPromotor.liquidacion.baseImponible = 0 := by decide
example : viviendaNuevaDelPromotor.liquidacion.cuota = 0 := by decide
example : CalificacionConforme viviendaNuevaDelPromotor.calificacion = false := by decide
example : viviendaNuevaDelPromotor.liquidacionAJD.baseImponible = euros 200000 := by decide
example : viviendaNuevaDelPromotor.liquidacionAJD.cuota = euros 1000 := by decide

/-- La misma venta por un empresario, pero con la entrega exenta del IVA y sin renuncia a la exención: el
art. 7.5 devuelve la operación a las transmisiones patrimoniales onerosas y la cuota vuelve a ser el 6 por
100 de 200.000 €. -/
def viviendaUsadaPorEmpresarioExentaDeIVA : EscenarioCompraventa :=
  { viviendaNuevaDelPromotor with
    operacionConIVA := { viviendaNuevaDelPromotor.operacionConIVA with exentaEnIVA := true } }

example : viviendaUsadaPorEmpresarioExentaDeIVA.liquidacion.modalidad =
    some .transmisionesPatrimonialesOnerosas := by decide
example : viviendaUsadaPorEmpresarioExentaDeIVA.liquidacion.baseImponible = euros 200000 := by decide
example : viviendaUsadaPorEmpresarioExentaDeIVA.liquidacion.cuota = euros 12000 := by decide
example : viviendaUsadaPorEmpresarioExentaDeIVA.liquidacionAJD.cuota = 0 := by decide

/-- [LITPAJD 7.5] La renuncia a la exención del IVA devuelve la operación a la no sujeción por
transmisiones patrimoniales onerosas, y el flujo se corta igual que en la venta de obra nueva. -/
def viviendaConRenunciaALaExencionDeIVA : EscenarioCompraventa :=
  { viviendaUsadaPorEmpresarioExentaDeIVA with
    operacionConIVA :=
      { viviendaUsadaPorEmpresarioExentaDeIVA.operacionConIVA with renunciaALaExencion := true } }

example : viviendaConRenunciaALaExencionDeIVA.liquidacion.modalidad = none := by decide
example : viviendaConRenunciaALaExencionDeIVA.liquidacion.cuota = 0 := by decide

/-! ## Flujo 3. Constitución y disolución de sociedad -/

/-- Escenario societario: la clase de sociedad, la operación del art. 19.1, los datos de la base del
art. 25 y la escritura que la documenta. -/
structure EscenarioSocietario where
  /-- [LITPAJD 25.1] Clase de sociedad, que decide entre el nominal y el valor neto de la aportación. -/
  clase : ClaseDeSociedad := .limitaLaResponsabilidad
  /-- [LITPAJD 19.1] Operación societaria. -/
  operacion : OperacionSocietaria := .constitucionDeSociedad
  /-- [LITPAJD 25] Datos de la base imponible. -/
  datos : DatosDeLaBaseOS := {}
  /-- [LITPAJD 31.2] Datos de la escritura de constitución o disolución. -/
  documento : DocumentoParaLaCuotaVariable := {}
  /-- [LITPAJD 30.1] Base del art. 30.1 de la escritura. -/
  baseDelDocumento : BaseDelDocumento := .porValorDeclarado 0
  deriving Repr, DecidableEq

namespace EscenarioSocietario

/-- [LITPAJD 19.1, 31.2] La calificación: la operación es societaria y la escritura se pretende liquidar
por el concepto de actos jurídicos documentados. -/
def calificacion : CalificacionFiscal :=
  { naturaleza := { naturalezaReal := .operacionesSocietarias }
    conceptosPretendidos := { os := true, ajd := true } }

/-- [LITPAJD 25] El objeto del acto para la base. -/
def objeto (e : EscenarioSocietario) : ObjetoDelActo :=
  .operacionSocietaria e.clase e.operacion e.datos

/-- La liquidación por la modalidad de operaciones societarias, con la exención del número 11. -/
def liquidacion (e : EscenarioSocietario) : Liquidacion :=
  LiquidacionDelActo {} calificacion e.objeto
    { cuotaVariable := e.documento, base := e.baseDelDocumento }
    (.societaria e.operacion) none none

/-- La liquidación de la escritura por la modalidad de actos jurídicos documentados: solo tributa si no
está sujeta a la modalidad de operaciones societarias (art. 31.2). -/
def liquidacionAJD (e : EscenarioSocietario) : Liquidacion :=
  LiquidacionDelActo {}
    { calificacion with naturaleza := { naturalezaReal := .actosJuridicosDocumentados } }
    e.objeto { cuotaVariable := e.documento, base := e.baseDelDocumento } .ninguna none none

end EscenarioSocietario

/-- Constitución de una sociedad limitada con 60.000 € de nominal y sin prima de emisión: la base del
art. 25.1 es el nominal, el tipo el 1 por 100 del art. 26, la cuota íntegra 600 € y la exención del número
11 la deja en cero. -/
def constitucionDeSociedadLimitada : EscenarioSocietario where
  clase := .limitaLaResponsabilidad
  operacion := .constitucionDeSociedad
  datos := { nominalOFijadoOAmpliado := euros 60000 }
  documento :=
    { primeraCopiaDeEscrituraOActa := true
      objetoValuable := true
      inscribibleEnAlgunoDeEsosRegistros := true
      sujetaAAlgunaDeLasDosPrimerasModalidades := true }
  baseDelDocumento := .porValorDeclarado (euros 60000)

example : constitucionDeSociedadLimitada.liquidacion.modalidad =
    some .operacionesSocietarias := by decide
example : constitucionDeSociedadLimitada.liquidacion.baseImponible = euros 60000 := by decide
example : constitucionDeSociedadLimitada.liquidacion.tipo = 100 := by decide
example : constitucionDeSociedadLimitada.liquidacion.cuotaIntegra = euros 600 := by decide
example : constitucionDeSociedadLimitada.liquidacion.exenta = true := by decide
example : constitucionDeSociedadLimitada.liquidacion.cuota = 0 := by decide
example : constitucionDeSociedadLimitada.liquidacionAJD.cuota = 0 := by decide

/-- Disolución de la misma sociedad con 200.000 € de bienes entregados a los socios: la base del art. 25.4
son los bienes entregados, sin deducir gastos ni deudas, el tipo es el 1 por 100 y el número 11 no la
exime; la escritura tampoco paga cuota gradual porque está sujeta a la modalidad de operaciones
societarias. -/
def disolucionDeSociedadLimitada : EscenarioSocietario where
  clase := .limitaLaResponsabilidad
  operacion := .disolucionDeSociedad
  datos := { valorDeLosBienesEntregadosALosSocios := euros 200000 }
  documento :=
    { primeraCopiaDeEscrituraOActa := true
      objetoValuable := true
      inscribibleEnAlgunoDeEsosRegistros := true
      sujetaAAlgunaDeLasDosPrimerasModalidades := true }
  baseDelDocumento := .porValorDeclarado (euros 200000)

example : disolucionDeSociedadLimitada.liquidacion.baseImponible = euros 200000 := by decide
example : disolucionDeSociedadLimitada.liquidacion.tipo = 100 := by decide
example : disolucionDeSociedadLimitada.liquidacion.exenta = false := by decide
example : disolucionDeSociedadLimitada.liquidacion.cuota = euros 2000 := by decide
example : disolucionDeSociedadLimitada.liquidacionAJD.cuota = 0 := by decide

/-- [LITPAJD 23.b)] En la disolución paga el socio que recibe los bienes, no la sociedad, y en la
escritura de préstamo hipotecario paga el prestamista. -/
example : SujetoPasivoOS .disolucionDeSociedad = SujetoOS.losSocios := by decide
example : SujetoPasivoAJD { prestamoConGarantiaHipotecaria := true } = SujetoAJD.prestamista :=
  by decide

/-- [LITPAJD 45.I.B.11] De la misma clase de sociedad y los mismos datos, la constitución no paga y la
disolución sí: lo único que cambia es la operación del art. 19.1, y con ella el paso 4. -/
theorem la_constitucion_no_paga_y_la_disolucion_si (e : EscenarioSocietario)
    (h : e.operacion = .constitucionDeSociedad) :
    e.liquidacion.cuota = 0 ∧ disolucionDeSociedadLimitada.liquidacion.cuota = euros 2000 := by
  refine ⟨?_, by decide⟩
  simp [EscenarioSocietario.liquidacion, LiquidacionDelActo, EscenarioSocietario.calificacion,
    ModalidadDelFlujo, ModalidadLiquidable, ExentaElFlujo, ExentaPorElNumero11, h, Liquidacion.cuota]

/-! ## Flujo 4. Préstamo con garantía hipotecaria -/

/-- Escenario de un préstamo con garantía hipotecaria: el capital, lo realmente dispuesto, los accesorios
garantizados del art. 30.1, la exención que se invoca y el tipo autonómico de la cuota gradual. -/
structure EscenarioPrestamoHipotecario where
  /-- Capital de la obligación. -/
  capital : Centimos := 0
  /-- [LITPAJD 10.5.j)] Capital realmente utilizado, cuando es cuenta de crédito. -/
  realmenteUtilizado : Centimos := 0
  /-- [LITPAJD 10.5.j)] La operación es una cuenta de crédito. -/
  esCuentaDeCredito : Bool := false
  /-- [LITPAJD 30.1] Intereses garantizados. -/
  intereses : Centimos := 0
  /-- [LITPAJD 30.1] Indemnizaciones garantizadas. -/
  indemnizaciones : Centimos := 0
  /-- [LITPAJD 30.1] Penas por incumplimiento garantizadas. -/
  penas : Centimos := 0
  /-- [LITPAJD 45.I.B.15] Exención que se invoca en la modalidad de transmisiones patrimoniales. -/
  exencion : CausaDeExencion := .objetiva .depositosYPrestamos {}
  /-- [LITPAJD 31.2] Tipo autonómico de la cuota gradual. -/
  tipoAJD : Option PuntosBasicos := none
  deriving Repr, DecidableEq

namespace EscenarioPrestamoHipotecario

/-- [LITPAJD 7.1.B] La constitución del préstamo es una transmisión patrimonial onerosa. -/
def calificacionTPO : CalificacionFiscal :=
  { naturaleza := { naturalezaReal := .transmisionesPatrimonialesOnerosas }
    conceptosPretendidos := { tpo := true } }

/-- [LITPAJD 31.2] La escritura de préstamo hipotecario es primera copia de un acto inscribible: es el
documento por el que se liquida la cuota gradual, y su sujeción a las dos primeras modalidades va en
`false` por la lectura que el módulo del título documenta. -/
def calificacionAJD : CalificacionFiscal :=
  { naturaleza := { naturalezaReal := .actosJuridicosDocumentados }
    conceptosPretendidos := { ajd := true } }

/-- [LITPAJD 10.5.j)] El objeto del acto para la base de la modalidad de transmisiones patrimoniales. -/
def objeto (e : EscenarioPrestamoHipotecario) : ObjetoDelActo :=
  .prestamo e.capital e.realmenteUtilizado e.esCuentaDeCredito

/-- [LITPAJD 30.1, 31.2] La escritura: primera copia inscribible que no está sujeta a las dos primeras
modalidades, con la base del derecho de garantía. -/
def documento (e : EscenarioPrestamoHipotecario) : DocumentoNotarialDelFlujo :=
  { cuotaVariable :=
      { primeraCopiaDeEscrituraOActa := true
        objetoValuable := true
        inscribibleEnAlgunoDeEsosRegistros := true }
    base := .porDerechoDeGarantia e.capital e.intereses e.indemnizaciones e.penas }

/-- [LITPAJD 10.5.j), 11.1, 45.I.B.15] La liquidación del prestatario: el capital, el 1 por 100 y la
exención de los préstamos. -/
def liquidacionTPO (e : EscenarioPrestamoHipotecario) : Liquidacion :=
  LiquidacionDelActo {} calificacionTPO e.objeto { cuotaVariable := {} } e.exencion none none

/-- [LITPAJD 29, 30.1, 31.2] La liquidación de la escritura a cargo del prestamista: la cuota gradual
sobre el capital garantizado con sus accesorios. -/
def liquidacionAJD (e : EscenarioPrestamoHipotecario) : Liquidacion :=
  LiquidacionDelActo {} calificacionAJD e.objeto e.documento .ninguna none e.tipoAJD

end EscenarioPrestamoHipotecario

/-- Hipoteca de una vivienda por 200.000 € con 24.000 € de intereses garantizados: el prestatario liquida
transmisiones patrimoniales onerosas por 200.000 € al 1 por 100 —2.000 € de cuota íntegra— y queda exento
por el número 15; el prestamista liquida la cuota gradual sobre 224.000 € al 0,50 por 100, 1.120 €. -/
def hipotecaDeVivienda : EscenarioPrestamoHipotecario where
  capital := euros 200000
  realmenteUtilizado := euros 200000
  intereses := euros 24000

example : hipotecaDeVivienda.liquidacionTPO.modalidad =
    some .transmisionesPatrimonialesOnerosas := by decide
example : hipotecaDeVivienda.liquidacionTPO.baseImponible = euros 200000 := by decide
example : hipotecaDeVivienda.liquidacionTPO.tipo = 100 := by decide
example : hipotecaDeVivienda.liquidacionTPO.cuotaIntegra = euros 2000 := by decide
example : hipotecaDeVivienda.liquidacionTPO.exenta = true := by decide
example : hipotecaDeVivienda.liquidacionTPO.cuota = 0 := by decide
example : hipotecaDeVivienda.liquidacionAJD.modalidad =
    some .actosJuridicosDocumentados := by decide
example : hipotecaDeVivienda.liquidacionAJD.baseImponible = euros 224000 := by decide
example : hipotecaDeVivienda.liquidacionAJD.tipo = 50 := by decide
example : hipotecaDeVivienda.liquidacionAJD.cuota = euros 1120 := by decide

/-- La misma hipoteca con un tipo autonómico de la cuota gradual del 1 por 100: la base y la exención del
prestatario no cambian y la cuota de la escritura se duplica. -/
def hipotecaConTipoAutonomicoDeAJD : EscenarioPrestamoHipotecario :=
  { hipotecaDeVivienda with tipoAJD := some 100 }

example : hipotecaConTipoAutonomicoDeAJD.liquidacionAJD.tipo = 100 := by decide
example : hipotecaConTipoAutonomicoDeAJD.liquidacionAJD.baseImponible = euros 224000 := by decide
example : hipotecaConTipoAutonomicoDeAJD.liquidacionAJD.cuota = euros 2240 := by decide
example : hipotecaConTipoAutonomicoDeAJD.liquidacionTPO.cuota = 0 := by decide

/-- La misma hipoteca instrumentada como cuenta de crédito de la que solo se dispone la mitad: la base del
art. 10.5.j) es lo realmente utilizado, 100.000 €. -/
def cuentaDeCreditoHipotecaria : EscenarioPrestamoHipotecario :=
  { hipotecaDeVivienda with
    esCuentaDeCredito := true
    realmenteUtilizado := euros 100000
    intereses := 0 }

example : cuentaDeCreditoHipotecaria.liquidacionTPO.baseImponible = euros 100000 := by decide
example : cuentaDeCreditoHipotecaria.liquidacionTPO.cuotaIntegra = euros 1000 := by decide

/-- [LITPAJD 10.5.j), 29, 45.I.B.15] El préstamo hipotecario reparte los pasos entre dos liquidaciones: la
del prestatario por transmisiones patrimoniales onerosas, siempre exenta por el número 15, y la del
prestamista por actos jurídicos documentados, que es la que se ingresa. -/
theorem el_prestamo_hipotecario_reparte_las_liquidaciones (e : EscenarioPrestamoHipotecario)
    (h : e.exencion = .objetiva .depositosYPrestamos {}) :
    e.liquidacionTPO.modalidad = some .transmisionesPatrimonialesOnerosas ∧
      e.liquidacionTPO.exenta = true := by
  constructor
  · simp [EscenarioPrestamoHipotecario.liquidacionTPO, LiquidacionDelActo,
      EscenarioPrestamoHipotecario.calificacionTPO, ModalidadDelFlujo, ModalidadLiquidable,
      NoSujetaPorIVA]
  · simp [EscenarioPrestamoHipotecario.liquidacionTPO, LiquidacionDelActo,
      EscenarioPrestamoHipotecario.calificacionTPO, ModalidadDelFlujo, ModalidadLiquidable,
      NoSujetaPorIVA, ExentaElFlujo, ExentoObjetivo, AplicableElBeneficio, h]

/-- [LITPAJD 29 y 8.d)] Ninguna de las dos modalidades grava dos veces al mismo sujeto: en el préstamo
paga el prestatario por transmisiones patrimoniales onerosas y el prestamista por actos jurídicos
documentados. -/
theorem el_prestamo_hipotecario_reparte_los_sujetos_pasivos :
    SujetoPasivoTPO .prestamo = SujetoTPO.prestatario ∧
      SujetoPasivoAJD { prestamoConGarantiaHipotecaria := true } = SujetoAJD.prestamista := by
  decide

/-! ## Flujo 5. Disolución de condominio -/

/-- Escenario de la extinción de un condominio sobre un inmueble: la cuota del adjudicatario, el valor de
lo que se le adjudica y la escritura. -/
structure EscenarioCondominio where
  /-- [LITPAJD 7.2.B] Cuota que corresponde al adjudicatario en el condominio. -/
  cuota : Centimos := 0
  /-- [LITPAJD 10.2] Valores del inmueble adjudicado. -/
  valores : ValorDelInmueble := {}
  /-- [LITPAJD 11.1] Tipo autonómico de las transmisiones patrimoniales onerosas. -/
  tipoAutonomico : Option PuntosBasicos := none
  /-- [LITPAJD 31.2] Tipo autonómico de la cuota gradual. -/
  tipoAJD : Option PuntosBasicos := none
  deriving Repr, DecidableEq

namespace EscenarioCondominio

/-- [LITPAJD 10.2] Valor de lo adjudicado, con las reglas de valoración del inmueble. -/
def valorAdjudicado (e : EscenarioCondominio) : Centimos := BaseImponibleInmueble e.valores

/-- [LITPAJD 7.2.B] El objeto es el exceso de adjudicación sobre la cuota del adjudicatario. -/
def objeto (e : EscenarioCondominio) : ObjetoDelActo := .excesoDeCondominio e.cuota e.valorAdjudicado

/-- [LITPAJD 7.2.B] La calificación: la extinción de un condominio con exceso de adjudicación se liquida
por transmisiones patrimoniales onerosas. -/
def calificacion : CalificacionFiscal :=
  { naturaleza := { naturalezaReal := .transmisionesPatrimonialesOnerosas }
    conceptosPretendidos := { tpo := true, ajd := true } }

/-- [LITPAJD 7.2.B, 31.2] La escritura de extinción. Está sujeta a la modalidad de transmisiones
patrimoniales onerosas cuando hay exceso de adjudicación declarado, y solo entonces deja de soportar la
cuota gradual: el dato que el art. 31.2 recibe de fuera se ata aquí al paso 1. -/
def documento (e : EscenarioCondominio) : DocumentoNotarialDelFlujo :=
  { cuotaVariable :=
      { primeraCopiaDeEscrituraOActa := true
        objetoValuable := true
        inscribibleEnAlgunoDeEsosRegistros := true
        sujetaAAlgunaDeLasDosPrimerasModalidades := HayExcesoDeAdjudicacion e.cuota e.valorAdjudicado }
    base := .porValorDeclarado e.valorAdjudicado }

/-- La liquidación por transmisiones patrimoniales onerosas del exceso de adjudicación. -/
def liquidacionTPO (e : EscenarioCondominio) : Liquidacion :=
  LiquidacionDelActo {} calificacion e.objeto e.documento .ninguna e.tipoAutonomico none

/-- La liquidación de la escritura por actos jurídicos documentados. -/
def liquidacionAJD (e : EscenarioCondominio) : Liquidacion :=
  LiquidacionDelActo {}
    { calificacion with naturaleza := { naturalezaReal := .actosJuridicosDocumentados } }
    e.objeto e.documento .ninguna none e.tipoAJD

/-- Lo que se ingresa por el acto completo: la cuota del exceso, si la hay, más la de la escritura. -/
def total (e : EscenarioCondominio) : Centimos := e.liquidacionTPO.cuota + e.liquidacionAJD.cuota

end EscenarioCondominio

/-- Extinción de un condominio al 50 por 100 sobre un piso de 300.000 € en la que cada cotitular recibe lo
que ya era suyo: no hay exceso de adjudicación, la base del paso 2 es cero y el acto no tributa por
transmisiones patrimoniales onerosas; la escritura, que ya no está sujeta a esa modalidad, soporta la
cuota gradual del 0,50 por 100 sobre los 150.000 € adjudicados. -/
def condominioSinExceso : EscenarioCondominio where
  cuota := euros 150000
  valores :=
    { valorDeReferencia := some (euros 150000)
      valorDeclarado := euros 150000
      precioPactado := 0
      valorDeMercado := euros 150000 }

example : condominioSinExceso.liquidacionTPO.baseImponible = 0 := by decide
example : condominioSinExceso.liquidacionTPO.cuota = 0 := by decide
example : condominioSinExceso.liquidacionAJD.baseImponible = euros 150000 := by decide
example : condominioSinExceso.liquidacionAJD.cuota = euros 750 := by decide
example : condominioSinExceso.total = euros 750 := by decide

/-- El mismo condominio en el que uno de los cotitulares se adjudica el piso entero, 300.000 €, sin
compensar al otro: hay exceso declarado de 150.000 € que tributa al 6 por 100, 9.000 €, y la escritura ya
no soporta la cuota gradual porque el acto está sujeto a la modalidad de transmisiones patrimoniales
onerosas. -/
def condominioConExceso : EscenarioCondominio where
  cuota := euros 150000
  valores :=
    { valorDeReferencia := some (euros 300000)
      valorDeclarado := euros 300000
      precioPactado := 0
      valorDeMercado := euros 300000 }

example : condominioConExceso.liquidacionTPO.baseImponible = euros 150000 := by decide
example : condominioConExceso.liquidacionTPO.tipo = 600 := by decide
example : condominioConExceso.liquidacionTPO.cuota = euros 9000 := by decide
example : condominioConExceso.liquidacionAJD.cuota = 0 := by decide
example : condominioConExceso.total = euros 9000 := by decide

/-- [LITPAJD 7.2.B] El exceso de adjudicación declarado no necesita el umbral del 50 por 100 que el
párrafo segundo reserva a las sucesiones por causa de muerte: basta con que lo adjudicado supere la cuota,
por poco que sea. -/
theorem el_exceso_declarado_no_necesita_umbral (cuota adjudicado : Centimos) (h : cuota < adjudicado) :
    HayExcesoDeAdjudicacion cuota adjudicado = true := by
  simp [HayExcesoDeAdjudicacion, h]

/-- [LITPAJD 31.2] Con exceso declarado la escritura está sujeta a la modalidad de transmisiones
patrimoniales onerosas, de modo que su cuota gradual es nula sin necesidad de mirar la base. -/
theorem el_condominio_con_exceso_no_paga_cuota_gradual (e : EscenarioCondominio)
    (h : HayExcesoDeAdjudicacion e.cuota e.valorAdjudicado = true) :
    e.liquidacionAJD.cuotaIntegra = 0 :=
  la_escritura_sujeta_a_la_operacion_no_paga_cuota_gradual _ _ _
    (by simp [EscenarioCondominio.documento, h])

/-- [LITPAJD 7.2.B] Sin exceso declarado la base del exceso es nula y la cuota íntegra también: la
extinción se limita a reconocer a cada cotitular lo que ya tenía. -/
theorem el_condominio_sin_exceso_no_paga_tpo (e : EscenarioCondominio)
    (h : HayExcesoDeAdjudicacion e.cuota e.valorAdjudicado = false) :
    e.liquidacionTPO.cuotaIntegra = 0 := by
  have h' : HayExcesoDeAdjudicacion e.cuota (BaseImponibleInmueble e.valores) = false := by
    simpa [EscenarioCondominio.valorAdjudicado] using h
  simp [EscenarioCondominio.liquidacionTPO, LiquidacionDelActo, EscenarioCondominio.calificacion,
    ModalidadDelFlujo, ModalidadLiquidable, NoSujetaPorIVA, BaseDelFlujo, EscenarioCondominio.objeto,
    EscenarioCondominio.valorAdjudicado, BaseImponibleDelActo, h', CuotaIntegraDelFlujo, CuotaTPO,
    ObjetoTPODelActo, aplicarPuntosBasicos]

/-- [LITPAJD 7.2.B, 31.2] Sin exceso no hay cuota por transmisiones patrimoniales onerosas, y con exceso
la escritura deja de pagar la cuota gradual: los dos pasos del flujo se excluyen sin que ninguno se
pierda. -/
theorem el_condominio_paga_una_cosa_o_la_otra (e : EscenarioCondominio) :
    e.liquidacionTPO.cuota = 0 ∨ e.liquidacionAJD.cuota = 0 := by
  by_cases h : HayExcesoDeAdjudicacion e.cuota e.valorAdjudicado = true
  · right
    have h0 := el_condominio_con_exceso_no_paga_cuota_gradual e h
    unfold Liquidacion.cuota
    split <;> simp [h0]
  · left
    have hf : HayExcesoDeAdjudicacion e.cuota e.valorAdjudicado = false := by
      cases h' : HayExcesoDeAdjudicacion e.cuota e.valorAdjudicado <;> simp_all
    have h0 := el_condominio_sin_exceso_no_paga_tpo e hf
    unfold Liquidacion.cuota
    split <;> simp [h0]

/-! ## Teoremas de integración de los cinco pasos

Los enunciados que siguen recorren el flujo entero: el paso 1 manda sobre los pasos 2, 3 y 5 —una sola
modalidad, la del acto, y ninguna denominación de las partes que la cambie—, la cuota del paso 5 nunca
excede la base del paso 2 cuando el tipo no pasa del 100 por 100, y la escritura de un acto sujeto a las
dos primeras modalidades no vuelve a tributar por la cuota gradual. -/

/-- [LITPAJD 2.1] El flujo ignora la denominación que las partes dan al acto: dos escenarios que solo
difieren en ella producen la misma liquidación. -/
theorem el_flujo_ignora_la_denominacion (c : Criterios) (cal : CalificacionFiscal) (m' : Modalidad)
    (o : ObjetoDelActo) (doc : DocumentoNotarialDelFlujo) (causa : CausaDeExencion)
    (tipoTPO tipoAJD : Option PuntosBasicos) :
    (LiquidacionDelActo c
        { cal with naturaleza := { cal.naturaleza with denominacionDeLasPartes := m' } }
        o doc causa tipoTPO tipoAJD).cuota =
      (LiquidacionDelActo c cal o doc causa tipoTPO tipoAJD).cuota := rfl

/-- [LITPAJD 1.2] El acto que se liquida por operaciones societarias no puede además liquidarse por
transmisiones patrimoniales onerosas, y el flujo no lo intenta: la modalidad del paso 1 es una sola. -/
theorem el_flujo_liquida_una_sola_modalidad (cal : CalificacionFiscal) (m m' : Modalidad)
    (h : ModalidadDelFlujo cal = some m) (h' : ModalidadDelFlujo cal = some m') : m = m' := by
  rw [h] at h'
  exact Option.some.inj h'

/-- [LITPAJD 31.2 y 30.1] La escritura que no está sujeta a las dos primeras modalidades y cumple los
requisitos del art. 31.2 paga la cuota gradual sobre la base del art. 30.1: es lo que ocurre, en el flujo
4, con la escritura del préstamo hipotecario. -/
theorem la_escritura_no_sujeta_a_la_operacion_paga_la_cuota_gradual
    (documento : DocumentoParaLaCuotaVariable) (base : Centimos) (tipoAJD : Option PuntosBasicos)
    (h : SujetaACuotaVariable documento = true) :
    (LiquidacionDelActo {} { naturaleza := { naturalezaReal := .actosJuridicosDocumentados } }
      (.prestamo 0 0 false) { cuotaVariable := documento, base := .porValorDeclarado base }
      .ninguna none tipoAJD).cuota = aplicarPuntosBasicos base (TipoDeLaCuotaVariable tipoAJD) := by
  simp [LiquidacionDelActo, ModalidadDelFlujo, ModalidadLiquidable, Liquidacion.cuota, BaseDelFlujo,
    BaseDelDocumento.imponible, BaseDeLaPrimeraCopia, CuotaIntegraDelFlujo, CuotaVariableAJD,
    TipoDeLaCuotaVariable, ExentaElFlujo, h]

/-- [LITPAJD 11.1, 26 y 31.2] La cuota que se ingresa no excede la base cuando el tipo no pasa del 100 por
100: el tope se comprueba sobre la cadena completa —base del paso 2, tipo del paso 3, exención del paso
4— y no sobre cada pieza por separado. -/
theorem la_cuota_del_flujo_no_excede_la_base (c : Criterios) (cal : CalificacionFiscal)
    (o : ObjetoDelActo) (doc : DocumentoNotarialDelFlujo) (causa : CausaDeExencion) (pb : PuntosBasicos)
    (hm : ModalidadDelFlujo cal = some .transmisionesPatrimonialesOnerosas)
    (ho : ObjetoTPODelActo o ≠ .valores) (hpb : pb ≤ 10000) :
    (LiquidacionDelActo c cal o doc causa (some pb) none).cuota ≤ BaseImponibleDelActo o := by
  have h1 := la_cuota_no_excede_la_integra (LiquidacionDelActo c cal o doc causa (some pb) none)
  rw [la_cuota_del_flujo_es_el_tipo_por_la_base c cal o doc causa pb hm ho] at h1
  exact Nat.le_trans h1 (aplicarPuntosBasicos_le_importe _ pb hpb)

end LeyEspanola.ITPAJD.FlujosITPAJD
