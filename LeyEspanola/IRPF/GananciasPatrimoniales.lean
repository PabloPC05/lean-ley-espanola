import LeyEspanola.IRPF.Tipos

/-!
# Ganancias y pérdidas patrimoniales (arts. 33 a 39 LIRPF)

Formaliza el capítulo II del título IV de la Ley 35/2006, de 28 de noviembre, del Impuesto sobre la
Renta de las Personas Físicas, sobre el texto consolidado de `fuentes/es/BOE-A-2006-20764.md`.

Se formaliza:
* el concepto de ganancia y pérdida patrimonial y su separación de los rendimientos ([LIRPF 33.1]);
* los supuestos en que se estima que no hay alteración en la composición del patrimonio
  ([LIRPF 33.2]) y en que no hay ganancia ni pérdida ([LIRPF 33.3]);
* las ganancias patrimoniales exentas ([LIRPF 33.4]);
* las pérdidas patrimoniales que no se computan, incluida la regla antiaplicación de la recompra de
  valores homogéneos ([LIRPF 33.5]);
* el importe de la ganancia o pérdida ([LIRPF 34.1], [LIRPF 34.2]), las transmisiones a título
  oneroso ([LIRPF 35.1], [LIRPF 35.2]) y las lucrativas ([LIRPF 36]);
* las normas específicas de valoración ([LIRPF 37.1]) y el orden de antigüedad de los valores
  homogéneos ([LIRPF 37.2]), con la remisión al régimen del Impuesto sobre Sociedades
  ([LIRPF 37.3]);
* las ganancias excluidas de gravamen por reinversión ([LIRPF 38.1], [LIRPF 38.2], [LIRPF 38.3]);
* las ganancias patrimoniales no justificadas ([LIRPF 39]).

Las condiciones que el texto remite al reglamento (calificación de la vivienda como habitual, plazo
de reinversión, requisitos del contrato de renta vitalicia) se modelan como datos de la operación, y
se contrastan con el Reglamento del IRPF (RD 439/2007, `fuentes/es/BOE-A-2007-6820.md`) en la nota
que los introduce.

Simplificaciones:
* Todos los importes van en céntimos de euro y las operaciones con porcentajes usan división entera
  truncada, como el resto de `LeyEspanola/IRPF/`.
  Caso: un valor de adquisición de 1.000,00 € con 1.200,00 € de amortización acumulada da 0 €, no
  -200 €, porque la resta en `Nat` se trunca en cero ([LIRPF 35.1]).
  Fuente: art. 35.1 LIRPF («este valor se minorará en el importe de las amortizaciones») y art. 40.1
  del RD 439/2007 (se computa en todo caso la amortización mínima), que impiden que la amortización
  supere el valor de adquisición en un caso regular.
* Los plazos en meses se cuentan de fecha a fecha y un año son doce meses.
  Caso: transmitido el 10 de enero de 2020 y readquirido el 9 de enero de 2021, hay 11 meses: la
  pérdida de un valor no cotizado es computable, porque la regla antiaplicación de la letra g) no
  alcanza ([LIRPF 33.5.g]).
  Fuente: art. 5.1 del Código Civil, aprobado por Real Decreto de 24 de julio de 1889
  (https://www.boe.es/buscar/act.php?id=BOE-A-1889-4763): «si los plazos estuvieran fijados por meses
  o años, éstos se computarán de fecha a fecha».
* La calificación de un inmueble como vivienda habitual se recibe como dato (`esViviendaHabitual`),
  porque el art. 38.1 la remite a «las condiciones que reglamentariamente se determinen».
  Caso: una vivienda ocupada 2 años y 11 meses no es habitual para el art. 38.1, y una ocupada 3 años
  sí, aunque en ambos casos se reinvierta todo el importe obtenido.
  Fuente: art. 41 bis.1 del RD 439/2007: «se considera vivienda habitual del contribuyente la
  edificación que constituya su residencia durante un plazo continuado de, al menos, tres años».

Criterios:
* Dos lecturas del texto cambian el resultado y quedan parametrizadas en `Criterios` (ver los campos
  `antiaplicacionProporcional` y `mercadoAntesDeGastos`), con su caso y su fuente.

No formalizado:
* [LIRPF 37.4] no formalizado: el apartado está suprimido desde el 1 de enero de 2017 por el art.
  1.23 de la Ley 26/2014 y no queda regla que formalizar.
* [LIRPF 33.3.a] no formalizado en parte: de la reducción de capital se formalizan la amortización de
  los valores adquiridos en primer lugar, la minoración del valor de adquisición hasta su anulación,
  el exceso como rendimiento del capital mobiliario y el límite de la diferencia positiva de los
  valores no admitidos a negociación; quedan fuera las remisiones al art. 25.1.a) sobre reservas y
  beneficios no distribuidos, que son reglas de cuantificación del rendimiento y no de la ganancia.
* [LIRPF 38.2] no formalizado en parte: se formalizan el plazo, la exclusión por recompra de valores
  homogéneos y la exclusión por adquisición de persona vinculada, pero no los requisitos de la
  deducción del art. 68.1, que pertenecen a ese precepto.
-/

namespace LeyEspanola.IRPF.GananciasPatrimoniales

open LeyEspanola.IRPF

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 33.5.f) y g): ¿la pérdida no computable es la parte proporcional a los valores homogéneos
  readquiridos o la totalidad de la pérdida? `true` = proporcional (lectura adoptada), porque el
  párrafo final difiere la pérdida «a medida que se transmitan los valores o participaciones que
  permanezcan en el patrimonio», lo que supone ligar cada parte de la pérdida a unos valores
  concretos.
  Caso: se transmiten 1.000 valores con una pérdida de 10.000 € y se readquieren 200 dentro del
  plazo: con la lectura proporcional se difieren 2.000 € y se computan 8.000 €; con la lectura
  global se difieren los 10.000 €.
  Fuente: art. 33.5.f) y g) y su párrafo final (texto consolidado,
  https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764). -/
  antiaplicacionProporcional : Bool := true
  /-- Art. 35.2: ¿el límite del valor normal de mercado se aplica al importe real antes de deducir
  los gastos y tributos de la transmisión (`true`, lectura adoptada) o después (`false`)? El texto
  sustituye el «importe real del valor de enajenación» y solo después manda deducir los gastos.
  Caso: se transmite por 8.000 € un bien cuyo valor normal de mercado es 9.000 €, con 500 € de gastos
  satisfechos por el transmitente: con `true` el valor de transmisión es 8.500 € (9.000 - 500); con
  `false`, 9.000 €, porque el precio efectivo menos gastos (7.500 €) no supera el de mercado.
  Fuente: art. 35.2 LIRPF, párrafos 1 y 3 (texto consolidado,
  https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764). -/
  mercadoAntesDeGastos : Bool := true

/-! ## Utilidades de importes y fechas -/

/-- Máximo de dos importes en céntimos de euro. -/
def maxCentimos (a b : Centimos) : Centimos := max a b

theorem maxCentimos_le_izquierda (a b : Centimos) : a ≤ maxCentimos a b :=
  Nat.le_max_left a b

theorem maxCentimos_le_derecha (a b : Centimos) : b ≤ maxCentimos a b :=
  Nat.le_max_right a b

theorem minCentimos_le_izquierda (a b : Centimos) : minCentimos a b ≤ a :=
  Nat.min_le_left a b

theorem minCentimos_le_derecha (a b : Centimos) : minCentimos a b ≤ b :=
  Nat.min_le_right a b

/-- El máximo de dos importes coincide con uno de ellos. -/
theorem maxCentimos_es_alguno (a b : Centimos) : maxCentimos a b = a ∨ maxCentimos a b = b := by
  unfold maxCentimos
  rcases Nat.le_total a b with h | h
  · exact Or.inr (Nat.max_eq_right h)
  · exact Or.inl (Nat.max_eq_left h)

/-- Valor absoluto de un entero, para medir plazos «anteriores o posteriores». -/
def absInt (z : Int) : Int := if z < 0 then -z else z

theorem absInt_no_negativo (z : Int) : 0 ≤ absInt z := by
  unfold absInt
  split
  · omega
  · omega

/-- Clave ordinal de una fecha (año, mes y día) para comparar fechas como números. -/
def ordenDeFecha (f : Fecha) : Nat := f.anio * 10000 + f.mes * 100 + f.dia

/-- Fecha que resulta de sumar `m` meses de fecha a fecha: mismo día del mes, avanzando de año en año
cuando se pasa de diciembre (art. 5.1 del Código Civil). -/
def fechaMasMeses (a : Fecha) (m : Nat) : Fecha :=
  let total := a.mes - 1 + m
  { anio := a.anio + total / 12, mes := total % 12 + 1, dia := a.dia }

/-- Un año son doce meses a efectos de los plazos del módulo. -/
def mesesPorAnio : Nat := 12

example : fechaMasMeses ⟨2020, 1, 10⟩ 2 = ⟨2020, 3, 10⟩ := by decide
example : fechaMasMeses ⟨2020, 11, 15⟩ 3 = ⟨2021, 2, 15⟩ := by decide
example : fechaMasMeses ⟨2020, 1, 10⟩ 12 = ⟨2021, 1, 10⟩ := by decide
example : mesesPorAnio = 12 := by decide

/-- `b` está a lo sumo `m` meses de `a`, antes o después. -/
def dentroDeMesesEnAmbosSentidos (a b : Fecha) (m : Nat) : Prop :=
  ordenDeFecha b ≤ ordenDeFecha (fechaMasMeses a m) ∧
    ordenDeFecha a ≤ ordenDeFecha (fechaMasMeses b m)

/-- `b` está dentro de los `m` meses siguientes a `a`, sin antes de `a`. -/
def dentroDeMesesSiguientes (a b : Fecha) (m : Nat) : Prop :=
  ordenDeFecha a ≤ ordenDeFecha b ∧ ordenDeFecha b ≤ ordenDeFecha (fechaMasMeses a m)

instance (a b : Fecha) (m : Nat) : Decidable (dentroDeMesesEnAmbosSentidos a b m) := by
  unfold dentroDeMesesEnAmbosSentidos
  infer_instance

instance (a b : Fecha) (m : Nat) : Decidable (dentroDeMesesSiguientes a b m) := by
  unfold dentroDeMesesSiguientes
  infer_instance

example : dentroDeMesesEnAmbosSentidos ⟨2020, 1, 10⟩ ⟨2020, 3, 10⟩ 2 := by decide
example : dentroDeMesesEnAmbosSentidos ⟨2020, 1, 10⟩ ⟨2019, 11, 10⟩ 2 := by decide
example : ¬ dentroDeMesesEnAmbosSentidos ⟨2020, 1, 10⟩ ⟨2020, 3, 11⟩ 2 := by decide
example : dentroDeMesesSiguientes ⟨2020, 1, 10⟩ ⟨2021, 1, 10⟩ 12 := by decide
example : ¬ dentroDeMesesSiguientes ⟨2020, 1, 10⟩ ⟨2021, 1, 11⟩ 12 := by decide
example : ¬ dentroDeMesesSiguientes ⟨2020, 1, 10⟩ ⟨2019, 11, 10⟩ 12 := by decide

/-! ## Concepto de ganancia y pérdida patrimonial (art. 33.1 y 33.2) -/

/-- Clase de operación en la que puede ponerse de manifiesto una variación en el valor del
patrimonio a efectos de los arts. 33 a 39. -/
inductive Supuesto where
  /-- División de la cosa común ([LIRPF 33.2.a]). -/
  | divisionCosaComun
  /-- Disolución de la sociedad de gananciales ([LIRPF 33.2.b]). -/
  | disolucionSociedadGananciales
  /-- Extinción del régimen económico matrimonial de participación ([LIRPF 33.2.b]). -/
  | extincionRegimenParticipacion
  /-- Disolución de comunidades de bienes ([LIRPF 33.2.c]). -/
  | disolucionComunidadBienes
  /-- Separación de comuneros ([LIRPF 33.2.c]). -/
  | separacionComuneros
  /-- Reducción del capital de una entidad ([LIRPF 33.3.a]). -/
  | reduccionCapital
  /-- Transmisión lucrativa por causa de muerte del contribuyente ([LIRPF 33.3.b]). -/
  | transmisionLucrativaMortisCausa
  /-- Transmisión lucrativa de empresas o participaciones del art. 20.6 de la Ley 29/1987
  ([LIRPF 33.3.c]). -/
  | transmisionLucrativaEmpresaFamiliar
  /-- Extinción del régimen económico matrimonial de separación de bienes ([LIRPF 33.3.d]). -/
  | extincionSeparacionBienes
  /-- Aportación a un patrimonio protegido de persona con discapacidad ([LIRPF 33.3.e]). -/
  | aportacionPatrimonioProtegido
  /-- Transmisión a título oneroso. -/
  | transmisionOnerosa
  /-- Transmisión lucrativa por actos ínter vivos. -/
  | transmisionLucrativaInterVivos
  /-- Permuta de bienes o derechos ([LIRPF 37.1.h]). -/
  | permuta
  /-- Aportación no dineraria a sociedades ([LIRPF 37.1.d]). -/
  | aportacionNoDineraria
  /-- Separación de socios o disolución de sociedades ([LIRPF 37.1.e]). -/
  | separacionSocio
  /-- Incorporación de bienes o derechos que no deriva de una transmisión ([LIRPF 37.1.l]). -/
  | incorporacionBienes
  /-- Indemnización o capital asegurado por pérdidas o siniestros ([LIRPF 37.1.g]). -/
  | indemnizacionSiniestro
  /-- Traspaso de un local de negocio ([LIRPF 37.1.f]). -/
  | traspaso
  deriving Repr, DecidableEq

/-- [LIRPF 33.2] Supuestos en que se estima que **no existe alteración** en la composición del
patrimonio: división de la cosa común (a), disolución de la sociedad de gananciales o extinción del
régimen económico matrimonial de participación (b) y disolución de comunidades de bienes o separación
de comuneros (c). -/
def sinAlteracion : Supuesto → Prop
  | .divisionCosaComun | .disolucionSociedadGananciales | .extincionRegimenParticipacion
  | .disolucionComunidadBienes | .separacionComuneros => True
  | _ => False

instance (s : Supuesto) : Decidable (sinAlteracion s) := by
  cases s <;> simp only [sinAlteracion] <;> infer_instance

/-- [LIRPF 33.3] Supuestos en que, habiendo alteración, se estima que **no existe ganancia o
pérdida** patrimonial sin más condición: reducciones de capital (a), transmisiones lucrativas por
causa de muerte (b) y aportaciones a patrimonios protegidos (e). Las letras c) y d) también excluyen
la ganancia, pero solo cuando concurren los requisitos que el propio precepto añade; los comprueba
`Situacion.hayGananciaOPerdida`. -/
def sinGananciaNiPerdida : Supuesto → Prop
  | .reduccionCapital | .transmisionLucrativaMortisCausa | .aportacionPatrimonioProtegido => True
  | _ => False

instance (s : Supuesto) : Decidable (sinGananciaNiPerdida s) := by
  cases s <;> simp only [sinGananciaNiPerdida] <;> infer_instance

/-- Circunstancias de la operación que deciden si se pone de manifiesto una ganancia o pérdida
patrimonial ([LIRPF 33.1]). -/
structure Situacion where
  /-- Clase de operación. -/
  supuesto : Supuesto
  /-- Salvedad del art. 33.1: la Ley califica la variación como rendimiento. -/
  calificadaComoRendimiento : Bool := false
  /-- [LIRPF 33.3.c] Años durante los que los elementos patrimoniales afectados a la actividad
  económica lo estuvieron ininterrumpidamente antes de la transmisión. -/
  aniosAfectos : Nat := 0
  /-- [LIRPF 33.3.d] La compensación se produce por imposición legal o resolución judicial y su causa
  es distinta de la pensión compensatoria entre cónyuges. -/
  compensacionLegalOSinPension : Bool := false

/-- [LIRPF 33.1] Hay ganancia o pérdida patrimonial cuando se altera la composición del patrimonio y
la variación no se califica como rendimiento. No la hay en los supuestos del art. 33.2 ni en los del
art. 33.3: las letras a), b) y e) excluyen siempre y las letras c) y d) solo cuando los elementos
afectos a la actividad económica lo estuvieron ininterrumpidamente al menos cinco años antes de la
transmisión ([LIRPF 33.3.c]) o cuando la compensación deriva de imposición legal o resolución judicial
por causa distinta de la pensión compensatoria ([LIRPF 33.3.d]). -/
def Situacion.hayGananciaOPerdida (s : Situacion) : Prop :=
  ¬ sinAlteracion s.supuesto ∧ s.calificadaComoRendimiento = false ∧
    ¬ sinGananciaNiPerdida s.supuesto ∧
    ¬ (s.supuesto = .transmisionLucrativaEmpresaFamiliar ∧ 5 ≤ s.aniosAfectos) ∧
    ¬ (s.supuesto = .extincionSeparacionBienes ∧ s.compensacionLegalOSinPension = true)

instance (s : Situacion) : Decidable s.hayGananciaOPerdida := by
  unfold Situacion.hayGananciaOPerdida
  infer_instance

example : Situacion.hayGananciaOPerdida { supuesto := .transmisionOnerosa } := by decide
example : ¬ Situacion.hayGananciaOPerdida { supuesto := .divisionCosaComun } := by decide
example : ¬ Situacion.hayGananciaOPerdida { supuesto := .reduccionCapital } := by decide
example : ¬ Situacion.hayGananciaOPerdida
    { supuesto := .transmisionOnerosa, calificadaComoRendimiento := true } := by decide
example : ¬ Situacion.hayGananciaOPerdida
    { supuesto := .transmisionLucrativaEmpresaFamiliar, aniosAfectos := 5 } := by decide
example : Situacion.hayGananciaOPerdida
    { supuesto := .transmisionLucrativaEmpresaFamiliar, aniosAfectos := 4 } := by decide
example : ¬ Situacion.hayGananciaOPerdida
    { supuesto := .extincionSeparacionBienes, compensacionLegalOSinPension := true } := by decide
example : Situacion.hayGananciaOPerdida { supuesto := .extincionSeparacionBienes } := by decide

/-- La muerte del contribuyente no genera ganancia patrimonial: es la llamada plusvalía del muerto
([LIRPF 33.3.b]). -/
theorem muerte_sin_plusvalia : ¬ Situacion.hayGananciaOPerdida
    { supuesto := .transmisionLucrativaMortisCausa } := by decide

/-- La división de la cosa común no altera la composición del patrimonio ([LIRPF 33.2.a]). -/
theorem division_cosa_comun_sin_alteracion : sinAlteracion .divisionCosaComun := by decide

/-- Una donación de un bien sí altera la composición del patrimonio y genera ganancia o pérdida para
el donante ([LIRPF 33.1]); lo impide la pérdida del art. 33.5.c), no el concepto del art. 33. -/
theorem donacion_altera_el_patrimonio :
    ¬ sinAlteracion .transmisionLucrativaInterVivos ∧
      Situacion.hayGananciaOPerdida { supuesto := .transmisionLucrativaInterVivos } := by
  decide

/-- [LIRPF 33.2, párrafo final] En los supuestos del apartado 2 los valores de los bienes o derechos
recibidos no pueden actualizarse: se conserva el valor originario. -/
def ConservaValor (s : Supuesto) (valorOriginario valorDeclarado : Centimos) : Prop :=
  sinAlteracion s → valorDeclarado = valorOriginario

instance (s : Supuesto) (a b : Centimos) : Decidable (ConservaValor s a b) :=
  inferInstanceAs (Decidable (_ → _))

example : ConservaValor .divisionCosaComun 100000 100000 := by decide
example : ¬ ConservaValor .divisionCosaComun 100000 150000 := by decide
/-- Fuera del art. 33.2 no hay límite a la actualización por esta vía. -/
example : ConservaValor .transmisionOnerosa 100000 150000 := by decide

/-- [LIRPF 33.2, párrafo final] En un supuesto del apartado 2, un valor declarado de los bienes
recibidos que se separa del originario no es admisible. -/
theorem no_se_actualiza_en_division (valorOriginario valorDeclarado : Centimos)
    (h : valorDeclarado ≠ valorOriginario) :
    ¬ ConservaValor .divisionCosaComun valorOriginario valorDeclarado := by
  intro hc
  exact h (hc trivial)

/-! ## Reducciones de capital (art. 33.3.a) -/

/-- [LIRPF 33.3.a] En una reducción de capital que amortiza valores o participaciones se consideran
amortizadas las adquiridas en primer lugar, y su valor de adquisición se distribuye proporcionalmente
entre los valores homogéneos que permanezcan en el patrimonio. -/
def valorDistribuidoEntreRestantes (valorAdquisicionAmortizados restantes : Nat) : Centimos :=
  if restantes = 0 then 0 else valorAdquisicionAmortizados / restantes

/-- [LIRPF 33.3.a] Cuando la reducción de capital tiene por finalidad la devolución de aportaciones, el
importe percibido minora el valor de adquisición de los valores afectados hasta su anulación. -/
def valorAdquisicionTrasDevolucion (valorAdquisicion importePercibido : Centimos) : Centimos :=
  valorAdquisicion - importePercibido

/-- [LIRPF 33.3.a] El exceso que resulte de la minoración anterior se integra como rendimiento del
capital mobiliario. -/
def excesoComoRendimientoDelCapital (valorAdquisicion importePercibido : Centimos) : Centimos :=
  importePercibido - valorAdquisicion

/-- [LIRPF 33.3.a] En los valores no admitidos a negociación, el importe percibido se considera
rendimiento del capital mobiliario con el límite de la diferencia positiva entre el valor de los
fondos propios del último ejercicio cerrado y el valor de adquisición. -/
def rendimientoLimitadoPorFondosPropios (importePercibido valorFondosPropios valorAdquisicion : Centimos) :
    Centimos :=
  minCentimos importePercibido (valorFondosPropios - valorAdquisicion)

example : valorAdquisicionTrasDevolucion 100000 30000 = 70000 := by decide
example : valorAdquisicionTrasDevolucion 100000 150000 = 0 := by decide
example : excesoComoRendimientoDelCapital 100000 150000 = 50000 := by decide
example : excesoComoRendimientoDelCapital 100000 90000 = 0 := by decide
example : rendimientoLimitadoPorFondosPropios 500000 400000 100000 = 300000 := by decide
example : rendimientoLimitadoPorFondosPropios 500000 90000 100000 = 0 := by decide

/-- [LIRPF 33.3.a] La devolución de aportaciones no genera por sí misma ganancia patrimonial: minora
el valor de adquisición y solo el exceso es rendimiento del capital mobiliario. -/
theorem devolucion_no_genera_ganancia (valorAdquisicion importePercibido : Centimos) :
    valorAdquisicionTrasDevolucion valorAdquisicion importePercibido +
        minCentimos importePercibido valorAdquisicion =
      valorAdquisicion := by
  unfold valorAdquisicionTrasDevolucion minCentimos
  by_cases h : importePercibido ≤ valorAdquisicion
  · rw [ite_eq_left h, Nat.sub_add_cancel h]
  · rw [ite_eq_right h]
    have hlt : valorAdquisicion < importePercibido := Nat.not_le.mp h
    rw [Nat.sub_eq_zero_of_le (Nat.le_of_lt hlt)]
    exact Nat.zero_add valorAdquisicion

/-! ## Ganancias patrimoniales exentas (art. 33.4) -/

/-- Entidad beneficiaria de un donativo a efectos del art. 33.4.a), que remite al art. 68.3. -/
inductive EntidadDonataria where
  /-- Entidad de la Ley 49/2002, de 23 de diciembre, de régimen fiscal de las entidades sin fines
  lucrativos y de los incentivos fiscales al mecenazgo ([LIRPF 68.3.a]). -/
  | ley492002
  /-- Fundación legalmente reconocida que rinde cuentas al protectorado o asociación declarada de
  utilidad pública ([LIRPF 68.3.b]). -/
  | fundacionOAsociacionUtilidadPublica
  /-- Partido político, federación, coalición o agrupación de electores ([LIRPF 68.3.c]). -/
  | partidoPolitico
  /-- Cualquier otra entidad. -/
  | otra
  deriving Repr, DecidableEq

/-- [LIRPF 33.4.a] [LIRPF 68.3] Están exentas las ganancias que se pongan de manifiesto con ocasión
de las donaciones efectuadas a las entidades citadas en el art. 68.3: las de la Ley 49/2002, las
fundaciones que rinden cuentas al protectorado y las asociaciones declaradas de utilidad pública, y
los partidos políticos, federaciones, coaliciones y agrupaciones de electores. -/
def EntidadDonataria.citadaEn683 : EntidadDonataria → Prop
  | .ley492002 | .fundacionOAsociacionUtilidadPublica | .partidoPolitico => True
  | .otra => False

instance (e : EntidadDonataria) : Decidable e.citadaEn683 := by
  cases e <;> simp only [EntidadDonataria.citadaEn683] <;> infer_instance

example : EntidadDonataria.citadaEn683 .ley492002 := by decide
example : EntidadDonataria.citadaEn683 .partidoPolitico := by decide
example : ¬ EntidadDonataria.citadaEn683 .otra := by decide

/-- [LIRPF 33.4.a] La ganancia puesta de manifiesto al donar un bien a una entidad del art. 68.3 está
exenta. -/
def ExentaDonativo (e : EntidadDonataria) : Prop :=
  e.citadaEn683

instance (e : EntidadDonataria) : Decidable (ExentaDonativo e) :=
  inferInstanceAs (Decidable e.citadaEn683)

example : ExentaDonativo .fundacionOAsociacionUtilidadPublica := by decide
example : ¬ ExentaDonativo .otra := by decide

/-- Grados de dependencia de la Ley 39/2006, de 14 de diciembre, de promoción de la autonomía personal
y atención a las personas en situación de dependencia, a efectos del art. 33.4.b). -/
inductive GradoDependencia where
  /-- Sin grado reconocido. -/
  | noReconocida
  /-- Grado I: dependencia moderada. -/
  | moderada
  /-- Grado II: dependencia severa. -/
  | severa
  /-- Grado III: gran dependencia. -/
  | granDependencia
  deriving Repr, DecidableEq

/-- [LIRPF 33.4.b] Requisito subjetivo de la exención por transmisión de la vivienda habitual: ser
mayor de 65 años o estar en situación de dependencia severa o de gran dependencia (grados II y III de
la Ley 39/2006, art. 26.1).
Caso: a los 65 años la venta de la vivienda habitual está exenta; a los 64 solo si hay dependencia
severa o gran dependencia.
Fuente: art. 26.1 de la Ley 39/2006 (grados I, II y III de dependencia) y art. 33.4.b) LIRPF. -/
def RequisitoSubjetivo334 (edad : Nat) (grado : GradoDependencia) : Prop :=
  65 ≤ edad ∨ grado = .severa ∨ grado = .granDependencia

instance (edad : Nat) (g : GradoDependencia) : Decidable (RequisitoSubjetivo334 edad g) :=
  inferInstanceAs (Decidable (_ ∨ _ ∨ _))

example : RequisitoSubjetivo334 65 .noReconocida := by decide
example : RequisitoSubjetivo334 40 .granDependencia := by decide
example : ¬ RequisitoSubjetivo334 64 .noReconocida := by decide
/-- La dependencia moderada (grado I) no basta para la exención ([LIRPF 33.4.b]). -/
example : ¬ RequisitoSubjetivo334 64 .moderada := by decide

/-- [LIRPF 33.4.b] Está exenta la ganancia obtenida al transmitir la vivienda habitual por mayores de
65 años o por personas en situación de dependencia severa o de gran dependencia. -/
def ExentaViviendaHabitual (esViviendaHabitual : Bool) (edad : Nat) (grado : GradoDependencia) : Prop :=
  esViviendaHabitual = true ∧ RequisitoSubjetivo334 edad grado

instance (v : Bool) (edad : Nat) (g : GradoDependencia) : Decidable (ExentaViviendaHabitual v edad g) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ExentaViviendaHabitual true 70 .noReconocida := by decide
example : ¬ ExentaViviendaHabitual false 70 .noReconocida := by decide
example : ¬ ExentaViviendaHabitual true 60 .moderada := by decide

/-- [LIRPF 33.4.b] La edad o la dependencia no bastan: la exención exige transmitir la vivienda
habitual. -/
theorem exencion_vivienda_exige_vivienda_habitual (edad : Nat) (grado : GradoDependencia) :
    ¬ ExentaViviendaHabitual false edad grado := by
  intro h
  exact Bool.false_ne_true h.1

/-- [LIRPF 33.4.c] [LIRPF 97.3] [Ley 16/1985 73] Están exentas las ganancias que se pongan de
manifiesto con ocasión del pago de la deuda tributaria mediante entrega de bienes integrantes del
Patrimonio Histórico Español inscritos en el Inventario General de Bienes Muebles o en el Registro
General de Bienes de Interés Cultural. -/
def ExentaPagoConBienes (bienInscritoEnInventarioORegistro : Bool) : Prop :=
  bienInscritoEnInventarioORegistro = true

instance (b : Bool) : Decidable (ExentaPagoConBienes b) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaPagoConBienes true := by decide
example : ¬ ExentaPagoConBienes false := by decide

/-- Vía por la que se transmite la vivienda en el supuesto del art. 33.4.d). -/
inductive ViaTransmision where
  /-- Dación en pago para cancelar la deuda hipotecaria. -/
  | dacionEnPago
  /-- Transmisión en ejecución hipotecaria judicial o notarial. -/
  | ejecucionHipotecaria
  /-- Cualquier otra transmisión. -/
  | otra
  deriving Repr, DecidableEq

/-- Datos de la dación en pago o de la ejecución hipotecaria del art. 33.4.d). -/
structure DacionEnPago where
  /-- La vivienda es la habitual del deudor o del garante del deudor. -/
  esViviendaHabitual : Bool
  /-- La deuda está garantizada con hipoteca que recae sobre la misma vivienda. -/
  hipotecaSobreLaVivienda : Bool
  /-- El acreedor es una entidad de crédito o una entidad que realice profesionalmente la actividad de
  concesión de préstamos o créditos hipotecarios. -/
  acreedorCualificado : Bool
  /-- El propietario no dispone de otros bienes o derechos en cuantía suficiente para satisfacer la
  totalidad de la deuda y evitar la enajenación. -/
  sinOtrosBienesSuficientes : Bool := false
  /-- Vía de la transmisión. -/
  via : ViaTransmision := .dacionEnPago
  deriving Repr, DecidableEq

/-- [LIRPF 33.4.d] Están exentas las ganancias de la dación en pago de la vivienda habitual para
cancelar deudas garantizadas con hipoteca sobre la misma, contraídas con entidades de crédito o con
entidades que realicen profesionalmente la actividad de préstamos hipotecarios, y también las de la
transmisión de esa vivienda en ejecución hipotecaria judicial o notarial. En todo caso es necesario
que el propietario no disponga de otros bienes o derechos en cuantía suficiente para satisfacer la
deuda y evitar la enajenación. -/
def DacionEnPago.Exenta (d : DacionEnPago) : Prop :=
  d.esViviendaHabitual = true ∧ d.hipotecaSobreLaVivienda = true ∧
    d.acreedorCualificado = true ∧ d.sinOtrosBienesSuficientes = true ∧
    (d.via = .dacionEnPago ∨ d.via = .ejecucionHipotecaria)

instance (d : DacionEnPago) : Decidable d.Exenta := by
  unfold DacionEnPago.Exenta
  infer_instance

/-- La dación en pago de la vivienda habitual con todos los requisitos está exenta. -/
def dacionCompleta : DacionEnPago where
  esViviendaHabitual := true
  hipotecaSobreLaVivienda := true
  acreedorCualificado := true
  sinOtrosBienesSuficientes := true
  via := .dacionEnPago

example : dacionCompleta.Exenta := by decide
example : ({ dacionCompleta with via := .ejecucionHipotecaria }).Exenta := by decide
example : ¬ ({ dacionCompleta with sinOtrosBienesSuficientes := false }).Exenta := by decide
example : ¬ ({ dacionCompleta with hipotecaSobreLaVivienda := false }).Exenta := by decide
example : ¬ ({ dacionCompleta with acreedorCualificado := false }).Exenta := by decide
example : ¬ ({ dacionCompleta with via := .otra }).Exenta := by decide
example : ¬ ({ dacionCompleta with esViviendaHabitual := false }).Exenta := by decide

/-- [LIRPF 33.4.d, párrafo 3] El requisito de no disponer de otros bienes o derechos suficientes es
«en todo caso»: sin él no hay exención aunque la vía y el acreedor sean los correctos. -/
theorem dacion_exige_no_tener_otros_bienes (d : DacionEnPago)
    (h : d.sinOtrosBienesSuficientes = false) : ¬ d.Exenta := by
  intro hx
  have hs : d.sinOtrosBienesSuficientes = true := hx.2.2.2.1
  rw [h] at hs
  exact Bool.false_ne_true hs

/-- [LIRPF 33.4] El importe de una ganancia exenta que se integra en la base imponible es cero. -/
def importeIntegrable (exenta : Bool) (importe : Saldo) : Saldo :=
  if exenta then 0 else importe

example : importeIntegrable true 500000 = 0 := by decide
example : importeIntegrable false 500000 = 500000 := by decide

/-- [LIRPF 33.4] Una ganancia exenta no se integra en la base imponible, sea cual sea su importe. -/
theorem ganancia_exenta_no_se_integra (importe : Saldo) : importeIntegrable true importe = 0 := rfl

/-! ## Pérdidas patrimoniales no computables (art. 33.5) -/

/-- Causa de una pérdida patrimonial a efectos del art. 33.5. -/
inductive CausaPerdida where
  /-- Pérdida ordinaria, sujeta a las reglas generales. -/
  | ordinaria
  /-- Pérdida no justificada ([LIRPF 33.5.a]). -/
  | noJustificada
  /-- Pérdida debida al consumo ([LIRPF 33.5.b]). -/
  | consumo
  /-- Pérdida debida a transmisiones lucrativas por actos ínter vivos o a liberalidades
  ([LIRPF 33.5.c]). -/
  | liberalidad
  /-- Pérdida en el juego ([LIRPF 33.5.d]). -/
  | juego
  /-- Pérdida por transmitir un elemento patrimonial que se vuelve a adquirir ([LIRPF 33.5.e]). -/
  | recompraDelMismoElemento
  /-- Pérdida por transmitir valores con recompra de valores homogéneos ([LIRPF 33.5.f], g)). -/
  | recompraDeValores
  deriving Repr, DecidableEq

/-- [LIRPF 33.5.a] [LIRPF 33.5.b] [LIRPF 33.5.c] Pérdidas que en ningún caso se computan: las no
justificadas, las debidas al consumo y las debidas a transmisiones lucrativas por actos ínter vivos o
a liberalidades. -/
def CausaPerdida.excluidaSiempre : CausaPerdida → Prop
  | .noJustificada | .consumo | .liberalidad => True
  | _ => False

instance (c : CausaPerdida) : Decidable c.excluidaSiempre := by
  cases c <;> simp only [CausaPerdida.excluidaSiempre] <;> infer_instance

example : CausaPerdida.excluidaSiempre .noJustificada := by decide
example : CausaPerdida.excluidaSiempre .consumo := by decide
example : CausaPerdida.excluidaSiempre .liberalidad := by decide
example : ¬ CausaPerdida.excluidaSiempre .ordinaria := by decide
example : ¬ CausaPerdida.excluidaSiempre .juego := by decide

/-- [LIRPF 33.5.d] Las pérdidas en el juego solo se computan en cuanto no excedan de las ganancias
obtenidas en el juego en el mismo período impositivo, y no se computa ninguna derivada de la
participación en los juegos de la disposición adicional trigésima tercera. -/
def perdidaJuegoComputable (ganancias perdidas : Centimos) (juegoDA33 : Bool := false) : Centimos :=
  if juegoDA33 then 0 else minCentimos ganancias perdidas

/-- [LIRPF 33.5.d] Resultado del juego en el período impositivo: ganancias menos pérdidas
computables. -/
def resultadoJuego (ganancias perdidas : Centimos) (juegoDA33 : Bool := false) : Saldo :=
  (ganancias : Int) - (perdidaJuegoComputable ganancias perdidas juegoDA33 : Int)

example : perdidaJuegoComputable 1000 3000 = 1000 := by decide
example : perdidaJuegoComputable 5000 3000 = 3000 := by decide
example : perdidaJuegoComputable 5000 3000 true = 0 := by decide
example : resultadoJuego 1000 3000 = 0 := by decide
example : resultadoJuego 5000 3000 = 2000 := by decide

/-- [LIRPF 33.5.d] La pérdida del juego computable nunca supera las ganancias del período. -/
theorem perdidaJuegoComputable_no_excede (ganancias perdidas : Centimos) (juegoDA33 : Bool) :
    perdidaJuegoComputable ganancias perdidas juegoDA33 ≤ ganancias := by
  unfold perdidaJuegoComputable
  cases juegoDA33 with
  | false => exact minCentimos_le_izquierda _ _
  | true => exact Nat.zero_le _

/-- [LIRPF 33.5.d] La pérdida del juego que excede de las ganancias no se computa: el resultado del
juego nunca es negativo. -/
theorem resultadoJuego_no_negativo (ganancias perdidas : Centimos) :
    0 ≤ resultadoJuego ganancias perdidas := by
  unfold resultadoJuego
  exact Int.sub_nonneg.mpr
    (Int.ofNat_le.mpr (perdidaJuegoComputable_no_excede ganancias perdidas false))

/-- [LIRPF 33.5.d] [LIRPF DA33] En los juegos de la disposición adicional trigésima tercera no se
computa ninguna pérdida. -/
theorem juego_da33_sin_perdidas (ganancias perdidas : Centimos) :
    perdidaJuegoComputable ganancias perdidas true = 0 := rfl

/-- [LIRPF 33.5.d] [LIRPF DA33] En esos juegos el resultado computable es la ganancia íntegra: el
premio tributa por el gravamen especial, no como ganancia o pérdida patrimonial. -/
theorem juego_da33_resultado_es_la_ganancia (ganancias perdidas : Centimos) :
    resultadoJuego ganancias perdidas true = (ganancias : Int) := by
  unfold resultadoJuego
  rw [juego_da33_sin_perdidas]
  simp

/-- Clase de valor a efectos de los plazos de la regla antiaplicación del art. 33.5. -/
inductive ClaseValor where
  /-- Valor admitido a negociación en un mercado regulado ([LIRPF 33.5.f]). -/
  | cotizado
  /-- Valor no admitido a negociación ([LIRPF 33.5.g]). -/
  | noCotizado
  deriving Repr, DecidableEq

/-- [LIRPF 33.5.f] [LIRPF 33.5.g] Plazo de la regla antiaplicación: dos meses para los valores
admitidos a negociación y un año para los no admitidos. -/
def plazoAntiaplicacionMeses : ClaseValor → Nat
  | .cotizado => 2
  | .noCotizado => mesesPorAnio

example : plazoAntiaplicacionMeses .cotizado = 2 := by decide
example : plazoAntiaplicacionMeses .noCotizado = 12 := by decide

/-- Pérdida patrimonial con las circunstancias relevantes para el art. 33.5. -/
structure Perdida where
  /-- Importe de la pérdida puesta de manifiesto. -/
  importe : Centimos
  /-- Causa de la pérdida. -/
  causa : CausaPerdida := .ordinaria
  /-- Clase de valor transmitido, para las letras f) y g). -/
  clase : ClaseValor := .cotizado
  /-- ¿Se readquirieron el mismo elemento o valores homogéneos? -/
  huboReadquisicion : Bool := false
  /-- Fecha de la transmisión que pone de manifiesto la pérdida. -/
  transmision : Fecha := ⟨2000, 1, 1⟩
  /-- Fecha de la readquisición. -/
  readquisicion : Fecha := ⟨2000, 1, 1⟩
  /-- Número de valores transmitidos. -/
  transmitidos : Nat := 0
  /-- Número de valores homogéneos readquiridos dentro del plazo. -/
  readquiridos : Nat := 0
  deriving Repr

/-- [LIRPF 33.5.e] Ventana de la letra e): el transmitente vuelve a adquirir el elemento «dentro del
año siguiente» a la transmisión, de modo que solo cuenta la readquisición posterior.
Caso: vender una vivienda el 1 de marzo de 2020 y recomprarla el 1 de diciembre de 2020 hace no
computable la pérdida; recomprarla el 1 de diciembre de 2019 (tres meses antes) no.
Fuente: art. 33.5.e) LIRPF («dentro del año siguiente a la fecha de dicha transmisión»), frente a las
letras f) y g), que dicen «anteriores o posteriores». -/
def Perdida.ventanaLetraE (p : Perdida) : Prop :=
  p.huboReadquisicion = true ∧
    dentroDeMesesSiguientes p.transmision p.readquisicion mesesPorAnio

instance (p : Perdida) : Decidable p.ventanaLetraE :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIRPF 33.5.f] [LIRPF 33.5.g] Ventana de las letras f) y g): valores homogéneos adquiridos dentro
de los dos meses anteriores o posteriores a la transmisión (admitidos a negociación) o en el año
anterior o posterior (no admitidos). -/
def Perdida.ventanaLetrasFyG (p : Perdida) : Prop :=
  p.huboReadquisicion = true ∧
    dentroDeMesesEnAmbosSentidos p.transmision p.readquisicion (plazoAntiaplicacionMeses p.clase)

instance (p : Perdida) : Decidable p.ventanaLetrasFyG :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIRPF 33.5.e] [LIRPF 33.5.f] [LIRPF 33.5.g] La regla antiaplicación opera cuando la pérdida
deriva de una transmisión con readquisición dentro del plazo: un año siguiente en la letra e) y dos
meses o un año antes o después en las letras f) y g). -/
def Perdida.antiaplicacion (p : Perdida) : Prop :=
  (p.causa = .recompraDelMismoElemento ∧ p.ventanaLetraE) ∨
    (p.causa = .recompraDeValores ∧ p.ventanaLetrasFyG)

instance (p : Perdida) : Decidable p.antiaplicacion :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Pérdida de un valor cotizado con recompra a los dos meses, en el límite del plazo. -/
def perdidaValorCotizadoRecomprado : Perdida where
  importe := 100000
  causa := .recompraDeValores
  clase := .cotizado
  huboReadquisicion := true
  transmision := ⟨2020, 1, 10⟩
  readquisicion := ⟨2020, 3, 10⟩
  transmitidos := 100
  readquiridos := 100

/-- Pérdida de un elemento patrimonial recomprado once meses después. -/
def perdidaElementoRecomprado : Perdida where
  importe := 200000
  causa := .recompraDelMismoElemento
  huboReadquisicion := true
  transmision := ⟨2020, 1, 10⟩
  readquisicion := ⟨2020, 12, 10⟩

example : perdidaValorCotizadoRecomprado.antiaplicacion := by decide
example : ¬ ({ perdidaValorCotizadoRecomprado with readquisicion := ⟨2020, 4, 10⟩ }).antiaplicacion :=
  by decide
/-- La letra e) solo mira la readquisición posterior: una recompra anterior a la transmisión no la
activa, aunque sí activaría la letra g) si el valor no cotizara. -/
example : ¬ ({ perdidaElementoRecomprado with readquisicion := ⟨2019, 12, 10⟩ }).ventanaLetraE :=
  by decide
example : ({ perdidaElementoRecomprado with readquisicion := ⟨2019, 12, 10⟩ }).ventanaLetrasFyG :=
  by decide

/-- [LIRPF 33.5.e] La ventana de la letra e) es asimétrica: no alcanza a una readquisición anterior a
la transmisión. -/
theorem letraE_no_alcanza_la_recompra_previa (p : Perdida)
    (h : ordenDeFecha p.readquisicion < ordenDeFecha p.transmision) : ¬ p.ventanaLetraE := by
  intro hx
  have h1 : ordenDeFecha p.transmision ≤ ordenDeFecha p.readquisicion := hx.2.1
  omega

/-- [LIRPF 33.5.f] Con valores cotizados, la recompra a los dos meses activa la regla antiaplicación
y a los tres no. -/
theorem cotizado_dos_meses_si_tres_no :
    perdidaValorCotizadoRecomprado.antiaplicacion ∧
      ¬ ({ perdidaValorCotizadoRecomprado with readquisicion := ⟨2020, 4, 10⟩ }).antiaplicacion := by
  decide

/-- [LIRPF 33.5.g] Con valores no cotizados, la misma recompra a los tres meses sí activa la regla
antiaplicación, porque el plazo es de un año: el plazo depende de la clase de valor, no del importe de
la pérdida. -/
theorem plazo_segun_la_clase_de_valor :
    ¬ ({ perdidaValorCotizadoRecomprado with readquisicion := ⟨2020, 4, 10⟩ }).antiaplicacion ∧
      ({ perdidaValorCotizadoRecomprado with
          clase := .noCotizado, readquisicion := ⟨2020, 4, 10⟩ }).antiaplicacion := by
  decide

/-- [LIRPF 33.5.f] [LIRPF 33.5.g] Importe de la pérdida que no se computa por la regla
antiaplicación. El criterio decide si se difiere la parte proporcional a los valores readquiridos o la
totalidad. -/
def Perdida.importeNoComputable (p : Perdida) (c : Criterios := {}) : Centimos :=
  if p.antiaplicacion then
    if c.antiaplicacionProporcional then
      if p.transmitidos = 0 then p.importe
      else p.importe * p.readquiridos / p.transmitidos
    else p.importe
  else 0

/-- [LIRPF 33.5] Importe de la pérdida patrimonial que se computa en el período impositivo: el de la
pérdida una vez descontadas las causas de las letras a) a c) y la parte diferida por la regla
antiaplicación. -/
def Perdida.importeComputable (p : Perdida) (c : Criterios := {}) : Centimos :=
  if p.causa.excluidaSiempre then 0
  else p.importe - p.importeNoComputable c

example : ({ perdidaValorCotizadoRecomprado with readquiridos := 100 }).importeComputable = 0 :=
  by decide
example : ({ perdidaValorCotizadoRecomprado with readquiridos := 40 }).importeComputable = 60000 :=
  by decide
example : ({ perdidaValorCotizadoRecomprado with
    readquiridos := 40 }).importeComputable { antiaplicacionProporcional := false } = 0 := by decide
example : ({ perdidaValorCotizadoRecomprado with
    readquisicion := ⟨2021, 1, 10⟩ }).importeComputable = 100000 := by decide
example : ({ perdidaElementoRecomprado with causa := .consumo }).importeComputable = 0 := by decide
example : ({ perdidaElementoRecomprado with causa := .liberalidad }).importeComputable = 0 := by decide

/-- [LIRPF 33.5] La pérdida computable nunca supera el importe de la pérdida puesta de manifiesto. -/
theorem importeComputable_no_excede (p : Perdida) (c : Criterios) :
    p.importeComputable c ≤ p.importe := by
  unfold Perdida.importeComputable
  split
  · exact Nat.zero_le _
  · exact Nat.sub_le _ _

/-- [LIRPF 33.5] Fuera de la regla antiaplicación se computa íntegramente la pérdida ordinaria. -/
theorem sin_antiaplicacion_se_computa_todo (p : Perdida) (c : Criterios)
    (h : ¬ p.antiaplicacion) (hc : ¬ p.causa.excluidaSiempre) :
    p.importeComputable c = p.importe := by
  simp [Perdida.importeComputable, Perdida.importeNoComputable, h, hc]

/-- [LIRPF 33.5.f] [LIRPF 33.5.g] Si se readquieren todos los valores transmitidos dentro del plazo,
se difiere la totalidad de la pérdida: no queda nada que computar. -/
theorem recompra_total_difiere_toda_la_perdida (p : Perdida) (c : Criterios)
    (h : p.antiaplicacion) (hc : c.antiaplicacionProporcional = true)
    (ht : p.readquiridos = p.transmitidos) (hpos : 0 < p.transmitidos)
    (hnc : ¬ p.causa.excluidaSiempre) :
    p.importeComputable c = 0 := by
  have ht0 : p.transmitidos ≠ 0 := Nat.pos_iff_ne_zero.mp hpos
  have hdiv : p.importe * p.transmitidos / p.transmitidos = p.importe :=
    Nat.mul_div_left p.importe hpos
  simp [Perdida.importeComputable, Perdida.importeNoComputable, hnc, h, hc, ht, ht0, hdiv]
