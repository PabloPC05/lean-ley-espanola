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
* las normas específicas de valoración: valores admitidos a negociación con su cotización o el precio
  pactado si es superior, y el importe de los derechos de suscripción como ganancia del período
  ([LIRPF 37.1.a]), valores no admitidos a negociación con el suelo del mayor entre el valor del
  patrimonio neto y la capitalización al 20 por ciento del promedio de resultados de tres ejercicios
  ([LIRPF 37.1.b]), aportaciones no dinerarias ([LIRPF 37.1.d]), separación de socios y disolución
  ([LIRPF 37.1.e]), traspaso ([LIRPF 37.1.f]), indemnizaciones por siniestro ([LIRPF 37.1.g]),
  permuta ([LIRPF 37.1.h]), incorporaciones ([LIRPF 37.1.l]) y elementos afectos a actividades
  económicas, que se valoran por su valor contable ([LIRPF 37.1.n]); y el orden de antigüedad de los
  valores homogéneos ([LIRPF 37.2]);
* las ganancias excluidas de gravamen por reinversión en vivienda habitual ([LIRPF 38.1]), en
  entidades de nueva o reciente creación ([LIRPF 38.2]) y en renta vitalicia asegurada por mayores de
  65 años ([LIRPF 38.3]), con el plazo, el límite acumulado de 240.000 euros y la pérdida de la
  exclusión por anticipación de los derechos económicos que fija el art. 42 del RD 439/2007, y el
  efecto del incumplimiento del art. 41.5 del mismo Reglamento;
* las ganancias patrimoniales no justificadas y su integración en la base liquidable general
  ([LIRPF 39]).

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
* `fechaMasMeses` conserva el día del mes de partida y no lo ajusta cuando el mes de vencimiento no
  tiene ese día, de modo que puede devolver una fecha inexistente (31 de febrero): no implementa la
  segunda regla del art. 5.1 del Código Civil, que desplaza el vencimiento al último día del mes.
  Caso: `fechaMasMeses ⟨2021, 1, 31⟩ 1` da `⟨2021, 2, 31⟩` y el Código Civil da el 28 de febrero de
  2021; para fechas reales la comparación no cambia, porque la fecha inexistente cae entre el último
  día del mes y el primero del siguiente, y por eso el plazo del art. 33.5.g) decide igual con una
  recompra el 28 de febrero que el 1 de marzo.
  Fuente: art. 5.1 del Código Civil, párrafo segundo: «cuando en el mes del vencimiento no hubiera día
  equivalente al inicial del cómputo, se entenderá que el plazo expira el último día del mismo mes»
  (https://www.boe.es/buscar/act.php?id=BOE-A-1889-4763).
* El límite de 240.000 euros del art. 38.3 se modela como límite acumulado de las reinversiones
  anteriores, con el reparto que fija el art. 42.4 del RD 439/2007; la periodicidad, la reversión y
  los demás requisitos del contrato de renta vitalicia del art. 42.3 RIRPF se reciben como datos,
  porque no cuantifican la exclusión de gravamen.
  Caso: dos reinversiones de 150.000 € en renta vitalicia: la segunda solo considera reinvertidos
  90.000 €, y si la ganancia fuera de 60.000 € con los 150.000 € reinvertidos se excluyen 36.000 €.
  Fuente: art. 38.3, párrafo 1, LIRPF («la cantidad máxima total que a tal efecto podrá destinarse a
  constituir rentas vitalicias será de 240.000 euros») y art. 42.4, párrafo 3, del RD 439/2007
  («únicamente se considerará reinvertido el importe de la diferencia entre 240.000 euros y el importe
  de las reinversiones anteriores»).
* La calificación de un inmueble como vivienda habitual se recibe como dato (`esViviendaHabitual`),
  porque el art. 38.1 la remite a «las condiciones que reglamentariamente se determinen».
  Caso: una vivienda ocupada 2 años y 11 meses no es habitual para el art. 38.1, y una ocupada 3 años
  sí, aunque en ambos casos se reinvierta todo el importe obtenido.
  Fuente: art. 41 bis.1 del RD 439/2007: «se considera vivienda habitual del contribuyente la
  edificación que constituya su residencia durante un plazo continuado de, al menos, tres años».

Interpretaciones:
* El art. 33.4.b) exime las ganancias de quienes transmiten su vivienda habitual «por mayores de 65
  años»: la frontera se alcanza al cumplir los 65, no al día siguiente, porque la edad se computa por
  años cumplidos. `RequisitoSubjetivo334` toma `65 ≤ edad`.
  Caso: quien vende su vivienda habitual el mismo día en que cumple 65 años está exento; quien la
  vende con 64 años y sin dependencia severa ni gran dependencia, no.
  Fuente: art. 33.4.b) LIRPF y art. 315 del Código Civil («la mayor edad empieza a los dieciocho años
  cumplidos»), que fija el cómputo de la edad por años cumplidos
  (https://www.boe.es/buscar/act.php?id=BOE-A-1889-4763).
* El art. 33.4.b) no distingue el pleno dominio de la nuda propiedad. Se entiende que quien transmite
  la nuda propiedad reservándose el usufructo vitalicio transmite su vivienda habitual y queda exento,
  mientras que quien solo tiene la nuda propiedad porque el pleno dominio ya está desmembrado a favor
  de un usufructuario distinto no transmite una vivienda habitual propia y no queda exento; lo modela
  `TransmisionVivienda334` con `SituacionDominial`.
  Caso: un viudo de 70 años vende la nuda propiedad de su piso reservándose el usufructo vitalicio:
  exento; si el usufructo vitalicio lo tiene su hermana y él solo es nudo propietario, la venta de la
  nuda propiedad no está exenta.
  Fuente: art. 33.4.b) LIRPF, que exime la ganancia de «la transmisión de su vivienda habitual», y
  art. 41 bis.3 del RD 439/2007, que exige que la edificación «constituya su vivienda habitual en ese
  momento» para el transmitente.
* El art. 39, párrafo 2, integra las ganancias no justificadas «en la base liquidable general del
  periodo impositivo respecto del que se descubran». La lectura literal (adoptada por defecto) no
  retrotrae la integración al período más antiguo no prescrito; esa lectura queda en
  `Criterios.integrarNoJustificadasEnElPeriodoMasAntiguoNoPrescrito`.
  Caso: un bien de 100.000 € descubierto en 2026 y adquirido en 2019 sin renta declarada: con la
  lectura literal se integra en la base liquidable general de 2026; con la otra, en la de 2019 si el
  período no está prescrito.
  Fuente: art. 39, párrafo 2, LIRPF (texto consolidado, redacción de la disposición final 5 de la Ley
  5/2022, de 9 de marzo), que dice «del periodo impositivo respecto del que se descubran» y remite la
  excepción a la prueba de la titularidad anterior al período de prescripción.

Criterios:
* Cuatro lecturas del texto cambian el resultado y quedan parametrizadas en `Criterios` (ver los
  campos `antiaplicacionProporcional`, `mercadoAntesDeGastos`,
  `derechosDeSuscripcionReducenValorDeAdquisicion` e
  `integrarNoJustificadasEnElPeriodoMasAntiguoNoPrescrito`), con su caso y su fuente.

No formalizado:
* [LIRPF 37.4] no formalizado: el apartado está suprimido desde el 1 de enero de 2017 por el art.
  1.23 de la Ley 26/2014 y no queda regla que formalizar.
* [LIRPF 37.1.c] no formalizado: la valoración de las participaciones en instituciones de inversión
  colectiva remite al valor liquidativo del art. 94 y a la Ley 35/2003, de instituciones de inversión
  colectiva; el módulo no formaliza ese valor, que es un dato del mercado.
* [LIRPF 37.1.i] [LIRPF 37.1.j] [LIRPF 37.1.k] [LIRPF 37.1.m] no formalizados: la extinción de rentas
  vitalicias o temporales depende del importe de las rentas efectivamente satisfechas (i), la transmisión a
  cambio de una renta temporal o vitalicia de un valor actual financiero actuarial (j), la del derecho real
  de goce del tiempo durante el cual el titular no percibió rendimientos (k) y las operaciones de futuros y
  opciones de su calificación como cobertura de una operación principal de la actividad económica (m): son
  datos de la operación y no reglas de valoración del texto.
* [LIRPF 37.3] no formalizado: es una remisión al capítulo VIII del título VII del texto refundido de
  la Ley del Impuesto sobre Sociedades, cuyo régimen (canje de valores) no se reproduce aquí.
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
  /-- Art. 37.1.a) y b): ¿el importe obtenido por la transmisión de derechos de suscripción minora el
  valor de adquisición de los valores de los que proceden (`true`) o es una ganancia patrimonial
  íntegra del período (`false`, lectura adoptada)? La redacción vigente desde el 1 de enero de 2017
  (art. 1.22 de la Ley 26/2014) suprimió la minoración, que sí decía la redacción anterior.
  Caso: 200 € de derechos de suscripción de unas acciones adquiridas por 1.000 €: con `false` se
  computan 200 € de ganancia y el valor de adquisición sigue siendo 1.000 €; con `true`, la ganancia
  es 0 € y el valor de adquisición baja a 800 €.
  Fuente: art. 37.1.a), párrafo 2, y 37.1.b), párrafo 5, LIRPF en la redacción del art. 1.22 de la Ley
  26/2014, de 27 de noviembre, con entrada en vigor el 1 de enero de 2017 (disposición final 6 de la
  misma Ley), frente al párrafo 2 de la redacción anterior. -/
  derechosDeSuscripcionReducenValorDeAdquisicion : Bool := false
  /-- Art. 39, párrafo 2: ¿la ganancia no justificada se integra en la base liquidable general del
  período en que se descubre (`false`, lectura adoptada, que es la literal) o en la del período más
  antiguo no prescrito (`true`)?
  Caso: un bien de 100.000 € descubierto en 2026 y poseído desde 2019 sin renta declarada: con `false`
  se integra en la base liquidable general de 2026; con `true`, en la de 2019.
  Fuente: art. 39, párrafo 2, LIRPF (texto consolidado, redacción de la disposición final 5 de la Ley
  5/2022, de 9 de marzo): «se integrarán en la base liquidable general del periodo impositivo respecto
  del que se descubran». -/
  integrarNoJustificadasEnElPeriodoMasAntiguoNoPrescrito : Bool := false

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

/-- El mínimo de dos importes es el segundo cuando el primero no lo supera. -/
theorem minCentimos_es_derecha (a b : Centimos) (h : b ≤ a) : minCentimos a b = b := by
  unfold minCentimos
  split
  · rename_i hle
    exact (Nat.le_antisymm hle h).symm ▸ rfl
  · rfl

/-- El mínimo de dos importes es el primero cuando no lo supera. -/
theorem minCentimos_es_izquierda (a b : Centimos) (h : a ≤ b) : minCentimos a b = a := by
  unfold minCentimos
  split
  · rfl
  · rename_i hno
    exact absurd h hno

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
cuando se pasa de diciembre (art. 5.1 del Código Civil). Simplificación: no ajusta el día cuando el mes
de vencimiento no lo tiene (31 de febrero), de modo que puede devolver una fecha inexistente; para las
fechas reales el orden no cambia, porque la fecha inexistente queda entre el último día del mes y el
primero del siguiente.
Caso: `fechaMasMeses ⟨2021, 1, 31⟩ 1` da `⟨2021, 2, 31⟩` en lugar del 28 de febrero de 2021, que es
lo que resulta del art. 5.1, párrafo segundo, del Código Civil; la comparación del art. 33.5.g) no
distingue ambos resultados, porque tanto el 28 de febrero como el 1 de marzo quedan dentro del plazo.
Fuente: art. 5.1 del Código Civil: «cuando en el mes del vencimiento no hubiera día equivalente al
inicial del cómputo, se entenderá que el plazo expira el último día del mismo mes»
(https://www.boe.es/buscar/act.php?id=BOE-A-1889-4763). -/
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
Interpretación: la expresión «mayores de 65 años» se computa por años cumplidos, de modo que la
frontera es `65 ≤ edad` y no `65 < edad`; el precepto no fija un día de exceso sobre el 65.º
cumpleaños.
Caso: a los 65 años recién cumplidos la venta de la vivienda habitual está exenta; a los 64 solo si
hay dependencia severa o gran dependencia.
Fuente: art. 33.4.b) LIRPF y art. 315 del Código Civil, que fija el cómputo de la edad por años
cumplidos ([LIRPF 33.4.b], https://www.boe.es/buscar/act.php?id=BOE-A-1889-4763); los grados de
dependencia son los del art. 26.1 de la Ley 39/2006, de 14 de diciembre. -/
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

/-- Situación dominical del bien que se transmite a efectos del art. 33.4.b). -/
inductive SituacionDominial where
  /-- Se transmite el pleno dominio de la vivienda. -/
  | plenoDominio
  /-- Se transmite la nuda propiedad y el transmitente se reserva el usufructo vitalicio. -/
  | nudaPropiedadConReservaDeUsufructoVitalicio
  /-- Se transmite la nuda propiedad cuando el pleno dominio ya está desmembrado y el usufructo
  corresponde a una persona distinta del transmitente. -/
  | nudaPropiedadYaDesmembrada
  deriving Repr, DecidableEq

/-- [LIRPF 33.4.b] La exención alcanza la transmisión de la vivienda habitual en pleno dominio y
también la de la nuda propiedad cuando el transmitente se reserva el usufructo vitalicio, porque en
ambos casos transmite su vivienda habitual. No alcanza la nuda propiedad ya desmembrada a favor de un
usufructuario distinto: el nudo propietario no transmite una vivienda habitual propia, sino solo la
nuda propiedad de un bien ajeno en cuanto al uso.
Interpretación: el precepto habla de «la transmisión de su vivienda habitual» sin distinguir el
desmembramiento del dominio; se distingue por el criterio de ocupación del art. 41 bis.3 del RD
439/2007.
Caso: un viudo de 70 años vende la nuda propiedad de su piso reservándose el usufructo vitalicio: la
ganancia está exenta; si el usufructo vitalicio lo tiene su hermana y él es solo nudo propietario, la
misma venta no está exenta.
Fuente: art. 33.4.b) LIRPF y art. 41 bis.3 del RD 439/2007, que exige que la edificación constituya la
vivienda habitual del transmitente ([LIRPF 33.4.b], [RIRPF 41 bis.3]). -/
def SituacionDominial.exenta334 : SituacionDominial → Prop
  | .plenoDominio | .nudaPropiedadConReservaDeUsufructoVitalicio => True
  | .nudaPropiedadYaDesmembrada => False

instance (s : SituacionDominial) : Decidable s.exenta334 := by
  cases s <;> simp only [SituacionDominial.exenta334] <;> infer_instance

/-- [LIRPF 33.4.b] Transmisión de la vivienda habitual por el contribuyente, con la situación dominical
del bien transmitido. -/
structure TransmisionVivienda334 where
  /-- La edificación es la vivienda habitual del transmitente. -/
  esViviendaHabitual : Bool
  /-- Edad del transmitente. -/
  edad : Nat
  /-- Grado de dependencia reconocido. -/
  grado : GradoDependencia := .noReconocida
  /-- Situación dominical del bien transmitido. -/
  situacion : SituacionDominial := .plenoDominio
  deriving Repr, DecidableEq

/-- [LIRPF 33.4.b] La ganancia está exenta cuando la vivienda transmitida es la habitual, concurre el
requisito subjetivo de edad o dependencia y la situación dominical transmite la vivienda habitual del
contribuyente. -/
def TransmisionVivienda334.exenta (t : TransmisionVivienda334) : Prop :=
  ExentaViviendaHabitual t.esViviendaHabitual t.edad t.grado ∧ t.situacion.exenta334

instance (t : TransmisionVivienda334) : Decidable t.exenta := by
  unfold TransmisionVivienda334.exenta
  infer_instance

/-- [LIRPF 33.4.b] Transmisión de la vivienda habitual con los datos que deciden la exención. -/
def transmision334 (esViviendaHabitual : Bool) (edad : Nat) (grado : GradoDependencia := .noReconocida)
    (situacion : SituacionDominial := .plenoDominio) : TransmisionVivienda334 where
  esViviendaHabitual := esViviendaHabitual
  edad := edad
  grado := grado
  situacion := situacion

/-- Transmisión de la vivienda habitual en pleno dominio por un mayor de 65 años. -/
def ventaEnPlenoDominio : TransmisionVivienda334 := transmision334 true 70

/-- Transmisión de la nuda propiedad reservándose el transmitente el usufructo vitalicio. -/
def ventaDeNudaPropiedadConReserva : TransmisionVivienda334 :=
  transmision334 true 70 .noReconocida .nudaPropiedadConReservaDeUsufructoVitalicio

/-- Transmisión de la nuda propiedad cuando el usufructo vitalicio es de otra persona. -/
def ventaDeNudaPropiedadAjena : TransmisionVivienda334 :=
  transmision334 true 70 .noReconocida .nudaPropiedadYaDesmembrada

example : ventaEnPlenoDominio.exenta := by decide
/-- Reservarse el usufructo vitalicio al transmitir la nuda propiedad no quita la exención. -/
example : ventaDeNudaPropiedadConReserva.exenta := by decide
/-- La nuda propiedad desmembrada a favor de un usufructuario distinto no está exenta. -/
example : ¬ ventaDeNudaPropiedadAjena.exenta := by decide
example : ¬ (transmision334 true 64 .moderada .nudaPropiedadConReservaDeUsufructoVitalicio).exenta :=
  by decide

/-- [LIRPF 33.4.b] La nuda propiedad sin reserva del usufructo vitalicio no está exenta por mucho que
concurran la edad y la condición de vivienda habitual: el desmembramiento previo del dominio excluye
la exención. -/
theorem nuda_propiedad_sin_reserva_no_exenta (esViviendaHabitual : Bool) (edad : Nat)
    (grado : GradoDependencia) :
    ¬ (transmision334 esViviendaHabitual edad grado .nudaPropiedadYaDesmembrada).exenta := by
  intro h
  exact h.2

/-- [LIRPF 33.4.b] Reservarse el usufructo vitalicio mantiene la exención: la única situación dominical
que la excluye es la nuda propiedad ya desmembrada. -/
theorem reserva_de_usufructo_conserva_la_exencion (esViviendaHabitual : Bool) (edad : Nat)
    (grado : GradoDependencia) :
    (transmision334 esViviendaHabitual edad grado
        .nudaPropiedadConReservaDeUsufructoVitalicio).exenta ↔
      ExentaViviendaHabitual esViviendaHabitual edad grado := by
  constructor
  · intro h
    exact h.1
  · intro h
    exact ⟨h, trivial⟩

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
  /-- Valor admitido a negociación en alguno de los mercados secundarios oficiales de valores definidos
  en la Directiva 2004/39/CE del Parlamento Europeo y del Consejo, de 21 de abril de 2004, relativa a
  los mercados de instrumentos financieros ([LIRPF 33.5.f]). -/
  | cotizado
  /-- Valor no admitido a negociación en esos mercados secundarios oficiales ([LIRPF 33.5.g]). -/
  | noCotizado
  deriving Repr, DecidableEq

/-- [LIRPF 33.5.f] [LIRPF 33.5.g] Plazo de la regla antiaplicación: dos meses para los valores
admitidos a negociación en los mercados secundarios oficiales de valores definidos en la Directiva
2004/39/CE y un año para los no admitidos. -/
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

/-! ## Importe de las ganancias y pérdidas patrimoniales (art. 34) -/

/-- [LIRPF 34.1] Vías de determinación del importe de la ganancia o pérdida patrimonial: la transmisión
onerosa o lucrativa (letra a), en la que se contrastan dos valores, y los demás supuestos (letra b), en
los que solo hay un valor de mercado. -/
inductive ViaDelImporte where
  /-- Transmisión onerosa o lucrativa ([LIRPF 34.1.a]). -/
  | transmisionOnerosaOLucrativa
  /-- Cualquier otro supuesto de alteración del patrimonio ([LIRPF 34.1.b]). -/
  | demasSupuestos
  deriving Repr, DecidableEq

/-- [LIRPF 34.1.a] Importe en el supuesto de transmisión onerosa o lucrativa: la diferencia entre los
valores de adquisición y transmisión. -/
def importeEnLaTransmision (valorDeAdquisicion valorDeTransmision : Centimos) : Saldo :=
  (valorDeTransmision : Int) - (valorDeAdquisicion : Int)

/-- [LIRPF 34.1.b] Importe en los demás supuestos: el valor de mercado de los elementos patrimoniales o
de sus partes proporcionales. -/
def importeEnLosDemasSupuestos (valorDeMercado : Centimos) : Saldo :=
  (valorDeMercado : Int)

/-- [LIRPF 34.1] Importe de la ganancia o pérdida patrimonial: en la transmisión onerosa o lucrativa, la
diferencia entre los valores de adquisición y transmisión (letra a); en los demás supuestos, el valor de
mercado de los elementos patrimoniales o de sus partes proporcionales (letra b).
Interpretación: la letra b) toma el valor de mercado del elemento sin contrastarlo con ningún valor de
adquisición, de modo que en esos supuestos el importe es positivo o nulo y nunca una pérdida.
Caso: la incorporación de un bien del art. 37.1.l) valorado en 5.000 € da una ganancia de 5.000 €; si se
contrastara con un valor de adquisición nulo, la ganancia sería la misma, pero una incorporación de un
bien con cargas no podría generar pérdida.
Fuente: art. 34.1.b) y art. 37.1.l) LIRPF (texto consolidado,
https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764). -/
def importeGananciaPatrimonial (via : ViaDelImporte) (valorDeAdquisicion valorDeTransmision
    valorDeMercado : Centimos) : Saldo :=
  match via with
  | .transmisionOnerosaOLucrativa => importeEnLaTransmision valorDeAdquisicion valorDeTransmision
  | .demasSupuestos => importeEnLosDemasSupuestos valorDeMercado

/-- [LIRPF 34.1.a] En la transmisión, el importe de la ganancia o pérdida más el valor de adquisición es
el valor de transmisión: la regla es una simple diferencia, sin más ajustes. -/
theorem importe_es_la_diferencia_de_valores (valorDeAdquisicion valorDeTransmision valorDeMercado :
    Centimos) :
    importeGananciaPatrimonial .transmisionOnerosaOLucrativa valorDeAdquisicion valorDeTransmision
        valorDeMercado + (valorDeAdquisicion : Int) = (valorDeTransmision : Int) := by
  show importeEnLaTransmision valorDeAdquisicion valorDeTransmision + (valorDeAdquisicion : Int) =
    (valorDeTransmision : Int)
  unfold importeEnLaTransmision
  exact Int.sub_add_cancel (valorDeTransmision : Int) (valorDeAdquisicion : Int)

/-- [LIRPF 34.1] El importe es nulo cuando el valor de transmisión iguala al de adquisición. -/
theorem importe_nulo_sin_diferencia (valorDeAdquisicion valorDeMercado : Centimos) :
    importeGananciaPatrimonial .transmisionOnerosaOLucrativa valorDeAdquisicion valorDeAdquisicion
        valorDeMercado = 0 := by
  show importeEnLaTransmision valorDeAdquisicion valorDeAdquisicion = 0
  unfold importeEnLaTransmision
  exact Int.sub_self (valorDeAdquisicion : Int)

/-- [LIRPF 34.1.b] En los demás supuestos el importe es el valor de mercado y no puede ser negativo. -/
theorem importe_de_los_demas_supuestos_no_es_negativo (valorDeAdquisicion valorDeTransmision
    valorDeMercado : Centimos) :
    0 ≤ importeGananciaPatrimonial .demasSupuestos valorDeAdquisicion valorDeTransmision
      valorDeMercado := by
  show 0 ≤ importeEnLosDemasSupuestos valorDeMercado
  unfold importeEnLosDemasSupuestos
  exact Int.natCast_nonneg valorDeMercado

example :
    importeGananciaPatrimonial .transmisionOnerosaOLucrativa (euros 10000) (euros 12000) 0 =
      eurosInt 2000 := by decide
/-- La venta por debajo del valor de adquisición es una pérdida, y por eso el importe va con signo. -/
example :
    importeGananciaPatrimonial .transmisionOnerosaOLucrativa (euros 12000) (euros 8000) 0 =
      eurosInt (-4000) := by decide
example : importeGananciaPatrimonial .demasSupuestos 0 0 (euros 5000) = eurosInt 5000 := by decide

/-- [LIRPF 34.2] Parte del valor de enajenación que corresponde a un componente del elemento transmitido
cuando se han efectuado mejoras.
Simplificación: el precepto manda distinguir «la parte del valor de enajenación que corresponda a cada
componente del mismo» sin fijar con qué criterio; se reparte en proporción al valor de adquisición de
cada componente, que es el único reparto que conserva la ganancia total del art. 34.1.a).
Caso: vivienda adquirida por 80.000 € y mejorada con 20.000 €, vendida por 130.000 €: la parte de la
enajenación que corresponde a las mejoras es 26.000 € (130.000 × 20.000 / 100.000) y la del inmueble
104.000 €, con 6.000 € y 24.000 € de ganancia; con un reparto a partes iguales las mejoras aportarían
65.000 € de enajenación y 45.000 € de ganancia.
Fuente: art. 34.2 LIRPF («se distinguirá la parte del valor de enajenación que corresponda a cada
componente del mismo»). -/
def parteDeLaEnajenacion (valorDeEnajenacion valorDelComponente valorTotalDeAdquisicion : Centimos) :
    Centimos :=
  if valorTotalDeAdquisicion = 0 then 0
  else valorDeEnajenacion * valorDelComponente / valorTotalDeAdquisicion

/-- [LIRPF 34.2] Si el valor de enajenación coincide con el de adquisición total, la parte del componente
es exactamente su valor de adquisición: el reparto no crea ganancia. -/
theorem parte_sin_ganancia_es_el_valor_del_componente (valorDelComponente mejoras : Centimos)
    (h : 0 < valorDelComponente + mejoras) :
    parteDeLaEnajenacion (valorDelComponente + mejoras) valorDelComponente
        (valorDelComponente + mejoras) = valorDelComponente := by
  unfold parteDeLaEnajenacion
  split
  · rename_i hz
    exfalso
    exact (Nat.pos_iff_ne_zero.mp h) hz
  · rw [Nat.mul_comm (valorDelComponente + mejoras) valorDelComponente]
    exact Nat.mul_div_left valorDelComponente h

/-- [LIRPF 34.2] La parte de enajenación de un componente nunca supera el valor total de enajenación. -/
theorem parte_no_excede_la_enajenacion (valorDeEnajenacion valorDelComponente totalDeAdquisicion :
    Centimos) (h : valorDelComponente ≤ totalDeAdquisicion) :
    parteDeLaEnajenacion valorDeEnajenacion valorDelComponente totalDeAdquisicion ≤
      valorDeEnajenacion := by
  unfold parteDeLaEnajenacion
  split
  · exact Nat.zero_le _
  · apply Nat.div_le_of_le_mul
    calc valorDeEnajenacion * valorDelComponente
        ≤ valorDeEnajenacion * totalDeAdquisicion := Nat.mul_le_mul_left _ h
      _ = totalDeAdquisicion * valorDeEnajenacion := Nat.mul_comm _ _

example : parteDeLaEnajenacion (euros 130000) (euros 20000) (euros 100000) = euros 26000 := by decide
example : parteDeLaEnajenacion (euros 130000) (euros 80000) (euros 100000) = euros 104000 := by decide
example : parteDeLaEnajenacion (euros 130000) (euros 20000) 0 = 0 := by decide

/-! ## Transmisiones a título oneroso (art. 35) -/

/-- Datos de una transmisión a título oneroso a efectos de los arts. 34.1.a) y 35. -/
structure TransmisionOnerosa where
  /-- [LIRPF 35.1.a] Importe real por el que la adquisición se efectuó. -/
  importeRealDeAdquisicion : Centimos
  /-- [LIRPF 35.2, párrafo 2] Importe efectivamente satisfecho en la enajenación. -/
  efectivamenteSatisfecho : Centimos
  /-- [LIRPF 35.1.b] Coste de las inversiones y mejoras efectuadas en los bienes adquiridos. -/
  inversionesYMejoras : Centimos := 0
  /-- [LIRPF 35.1.b] Gastos y tributos inherentes a la adquisición, excluidos los intereses, satisfechos
  por el adquirente. -/
  gastosYTributosDeLaAdquisicion : Centimos := 0
  /-- [LIRPF 35.1, párrafo 2] Amortizaciones, en las condiciones que reglamentariamente se determinen. -/
  amortizaciones : Centimos := 0
  /-- [LIRPF 35.2, párrafo 2] Valor normal de mercado del elemento transmitido. -/
  valorNormalDeMercado : Centimos := 0
  /-- [LIRPF 35.2, párrafo 1] Gastos y tributos inherentes a la transmisión satisfechos por el
  transmitente. -/
  gastosYTributosDeLaTransmision : Centimos := 0
  deriving Repr, DecidableEq

/-- Transmisión onerosa con los solos importes reales de adquisición y de enajenación. -/
def transmisionOnerosa (importeRealDeAdquisicion efectivamenteSatisfecho : Centimos) :
    TransmisionOnerosa where
  importeRealDeAdquisicion := importeRealDeAdquisicion
  efectivamenteSatisfecho := efectivamenteSatisfecho

/-- [LIRPF 35.1] Valor de adquisición: la suma del importe real de la adquisición (letra a) y del coste
de las inversiones y mejoras y de los gastos y tributos inherentes a la adquisición, excluidos los
intereses, satisfechos por el adquirente (letra b), minorada en el importe de las amortizaciones. -/
def TransmisionOnerosa.valorDeAdquisicion (t : TransmisionOnerosa) : Centimos :=
  t.importeRealDeAdquisicion + t.inversionesYMejoras + t.gastosYTributosDeLaAdquisicion -
    t.amortizaciones

/-- [LIRPF 35.2, párrafo 2] Importe real del valor de enajenación: el efectivamente satisfecho, siempre
que no resulte inferior al normal de mercado; en otro caso prevalece el valor normal de mercado. -/
def TransmisionOnerosa.importeRealDeEnajenacion (t : TransmisionOnerosa) : Centimos :=
  maxCentimos t.efectivamenteSatisfecho t.valorNormalDeMercado

/-- [LIRPF 35.2, párrafo 1] Valor de transmisión: el importe real de la enajenación menos los gastos y
tributos inherentes a la transmisión satisfechos por el transmitente. `Criterios.mercadoAntesDeGastos`
decide si esos gastos se deducen del importe real antes de aplicar el suelo del valor de mercado
(lectura adoptada) o después. -/
def TransmisionOnerosa.valorDeTransmision (t : TransmisionOnerosa) (c : Criterios := {}) : Centimos :=
  if c.mercadoAntesDeGastos then t.importeRealDeEnajenacion - t.gastosYTributosDeLaTransmision
  else maxCentimos (t.efectivamenteSatisfecho - t.gastosYTributosDeLaTransmision) t.valorNormalDeMercado

/-- [LIRPF 34.1.a] [LIRPF 35] Importe de la ganancia o pérdida patrimonial en la transmisión a título
oneroso: el valor de transmisión menos el valor de adquisición. -/
def TransmisionOnerosa.importe (t : TransmisionOnerosa) (c : Criterios := {}) : Saldo :=
  (t.valorDeTransmision c : Int) - (t.valorDeAdquisicion : Int)

/-- Transmisión onerosa de la vivienda: 100.000 € de adquisición, 5.000 € de mejoras, 7.000 € de gastos
de la adquisición, 10.000 € de amortización, 130.000 € de venta y 3.000 € de gastos de la transmisión. -/
def ventaDeLaVivienda : TransmisionOnerosa where
  importeRealDeAdquisicion := euros 100000
  inversionesYMejoras := euros 5000
  gastosYTributosDeLaAdquisicion := euros 7000
  amortizaciones := euros 10000
  efectivamenteSatisfecho := euros 130000
  gastosYTributosDeLaTransmision := euros 3000

example : ventaDeLaVivienda.valorDeAdquisicion = euros 102000 := by decide
example : ventaDeLaVivienda.valorDeTransmision = euros 127000 := by decide
example : ventaDeLaVivienda.importe = eurosInt 25000 := by decide

/-- [LIRPF 35.1] Las amortizaciones solo minoran el valor de adquisición: no pueden elevarlo por encima
de la suma de sus componentes. -/
theorem amortizaciones_no_elevan_el_valor_de_adquisicion (t : TransmisionOnerosa) :
    t.valorDeAdquisicion ≤
      t.importeRealDeAdquisicion + t.inversionesYMejoras + t.gastosYTributosDeLaAdquisicion :=
  Nat.sub_le _ _

/-- [LIRPF 35.1, párrafo 2] Sin amortizaciones el valor de adquisición es la suma del importe real, las
inversiones y mejoras y los gastos y tributos de la adquisición. -/
theorem sin_amortizaciones_el_valor_es_la_suma (t : TransmisionOnerosa)
    (h : t.amortizaciones = 0) :
    t.valorDeAdquisicion =
      t.importeRealDeAdquisicion + t.inversionesYMejoras + t.gastosYTributosDeLaAdquisicion := by
  unfold TransmisionOnerosa.valorDeAdquisicion
  rw [h, Nat.sub_zero]

/-- [LIRPF 35.2, párrafo 2] Un precio por debajo del valor normal de mercado no rebaja el valor de
transmisión: prevalece el de mercado. -/
theorem precio_bajo_mercado_prevalece_el_de_mercado (t : TransmisionOnerosa)
    (h : t.efectivamenteSatisfecho < t.valorNormalDeMercado) :
    t.importeRealDeEnajenacion = t.valorNormalDeMercado := by
  unfold TransmisionOnerosa.importeRealDeEnajenacion maxCentimos
  exact Nat.max_eq_right (Nat.le_of_lt h)

/-- [LIRPF 35.2, párrafo 2] Un precio igual o superior al de mercado se respeta tal cual. -/
theorem precio_de_mercado_o_superior_se_respeta (t : TransmisionOnerosa)
    (h : t.valorNormalDeMercado ≤ t.efectivamenteSatisfecho) :
    t.importeRealDeEnajenacion = t.efectivamenteSatisfecho := by
  unfold TransmisionOnerosa.importeRealDeEnajenacion maxCentimos
  exact Nat.max_eq_left h

/-- Venta por 80.000 € de un inmueble cuyo valor normal de mercado es 90.000 €, con 500 € de gastos a
cargo del transmitente. -/
def ventaBajoMercado : TransmisionOnerosa where
  importeRealDeAdquisicion := euros 50000
  efectivamenteSatisfecho := euros 80000
  valorNormalDeMercado := euros 90000
  gastosYTributosDeLaTransmision := euros 500

/-- [LIRPF 35.2] Con la lectura adoptada el suelo de mercado se aplica al importe real y los gastos se
deducen después: 90.000 − 500 = 89.500 €. -/
example : ventaBajoMercado.valorDeTransmision = euros 89500 := by decide
example : ventaBajoMercado.valorDeTransmision { mercadoAntesDeGastos := false } = euros 90000 :=
  by decide
/-- La ganancia se mide contra el valor de mercado aunque el precio pactado fuera menor. -/
example : ventaBajoMercado.importe = eurosInt 39500 := by decide
example : ventaBajoMercado.importe { mercadoAntesDeGastos := false } = eurosInt 40000 := by decide

/-- [LIRPF 35.2] Si el precio pactado es inferior al valor normal de mercado, el valor de transmisión no
depende de cuál sea ese precio: en el párrafo 2 prevalece el de mercado y los gastos se descuentan
después ([LIRPF 35.2]). -/
theorem valor_de_transmision_no_depende_del_precio_bajo_mercado (t : TransmisionOnerosa) (c : Criterios)
    (p1 p2 : Centimos) (h1 : p1 < t.valorNormalDeMercado) (h2 : p2 < t.valorNormalDeMercado) :
    ({ t with efectivamenteSatisfecho := p1 }).valorDeTransmision c =
      ({ t with efectivamenteSatisfecho := p2 }).valorDeTransmision c := by
  have e1 : ({ t with efectivamenteSatisfecho := p1 }).importeRealDeEnajenacion =
      t.valorNormalDeMercado := precio_bajo_mercado_prevalece_el_de_mercado _ h1
  have e2 : ({ t with efectivamenteSatisfecho := p2 }).importeRealDeEnajenacion =
      t.valorNormalDeMercado := precio_bajo_mercado_prevalece_el_de_mercado _ h2
  have hle1 : p1 - t.gastosYTributosDeLaTransmision ≤ t.valorNormalDeMercado :=
    Nat.le_trans (Nat.sub_le _ _) (Nat.le_of_lt h1)
  have hle2 : p2 - t.gastosYTributosDeLaTransmision ≤ t.valorNormalDeMercado :=
    Nat.le_trans (Nat.sub_le _ _) (Nat.le_of_lt h2)
  unfold TransmisionOnerosa.valorDeTransmision
  rw [e1, e2]
  split
  · rfl
  · unfold maxCentimos
    rw [Nat.max_eq_right hle1, Nat.max_eq_right hle2]

/-- [LIRPF 35.2] Subvaluar el precio en la escritura no reduce la ganancia: si ambos precios pactados son
inferiores al valor normal de mercado, el importe de la ganancia es el mismo, porque en los dos prevalece
el de mercado. -/
theorem precios_bajo_mercado_dan_el_mismo_importe (t : TransmisionOnerosa) (c : Criterios) (p1 p2 :
    Centimos) (h1 : p1 < t.valorNormalDeMercado) (h2 : p2 < t.valorNormalDeMercado) :
    ({ t with efectivamenteSatisfecho := p1 }).importe c =
      ({ t with efectivamenteSatisfecho := p2 }).importe c := by
  have hv : ({ t with efectivamenteSatisfecho := p1 }).valorDeTransmision c =
      ({ t with efectivamenteSatisfecho := p2 }).valorDeTransmision c :=
    valor_de_transmision_no_depende_del_precio_bajo_mercado t c p1 p2 h1 h2
  unfold TransmisionOnerosa.importe TransmisionOnerosa.valorDeAdquisicion
  rw [hv]


/-! ## Transmisiones a título lucrativo (art. 36) -/

/-- [LIRPF 36, párrafo 1] Importe real de los valores en las adquisiciones o transmisiones a título
lucrativo: el que resulte de las normas del Impuesto sobre Sucesiones y Donaciones, sin que pueda exceder
del valor de mercado. -/
def importeRealLucrativo (valorSegunISD valorDeMercado : Centimos) : Centimos :=
  minCentimos valorSegunISD valorDeMercado

/-- [LIRPF 36] Plazo de subrogación en la posición del causante en las adquisiciones lucrativas por causa
de muerte derivadas de contratos o pactos sucesorios con efectos de presente: cinco años desde la
celebración del pacto o desde el fallecimiento del causante, si fuera anterior. -/
def aniosDeSubrogacionDelPactoSucesorio : Nat := 5

/-- [LIRPF 36] Datos de una adquisición o transmisión a título lucrativo. -/
structure Lucrativa where
  /-- Valor que resulta de las normas del Impuesto sobre Sucesiones y Donaciones. -/
  valorSegunISD : Centimos
  /-- Valor de mercado del bien o derecho. -/
  valorDeMercado : Centimos
  /-- La adquisición deriva de un contrato o pacto sucesorio con efectos de presente. -/
  pactoSucesorio : Bool := false
  /-- Años transcurridos desde la celebración del pacto sucesorio o desde el fallecimiento del causante,
  si fuera anterior, hasta la transmisión por el beneficiario. -/
  aniosDesdeElPactoOFallecimiento : Nat := 0
  /-- Valor de adquisición del causante, que se toma si fuera inferior al importe real. -/
  valorDeAdquisicionDelCausante : Centimos := 0
  /-- La adquisición es la de la letra c) del art. 33.3, en la que el donatario se subroga en la posición
  del donante. -/
  esDel333c : Bool := false
  /-- Valor de adquisición del donante en la adquisición del art. 33.3.c). -/
  valorDeAdquisicionDelDonante : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 36, párrafo 1] Importe real de la adquisición o transmisión lucrativa: el valor del Impuesto
sobre Sucesiones y Donaciones con el límite del valor de mercado. -/
def Lucrativa.importeReal (l : Lucrativa) : Centimos :=
  importeRealLucrativo l.valorSegunISD l.valorDeMercado

/-- [LIRPF 36, párrafo 2] El beneficiario de un pacto sucesorio que transmite antes de cinco años se
subroga en la posición del causante respecto del valor y la fecha de adquisición. -/
def Lucrativa.subrogaEnElPacto (l : Lucrativa) : Prop :=
  l.pactoSucesorio = true ∧ l.aniosDesdeElPactoOFallecimiento < aniosDeSubrogacionDelPactoSucesorio

instance (l : Lucrativa) : Decidable l.subrogaEnElPacto :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIRPF 36] Valor de adquisición en la transmisión lucrativa: el del donante en las adquisiciones del
art. 33.3.c) (párrafo 3); el del causante en la transmisión de bienes de un pacto sucesorio dentro de los
cinco años cuando sea inferior (párrafo 2); y en los demás casos el importe real del Impuesto sobre
Sucesiones y Donaciones con el límite del valor de mercado (párrafo 1). -/
def Lucrativa.valorDeAdquisicion (l : Lucrativa) : Centimos :=
  if l.esDel333c = true then l.valorDeAdquisicionDelDonante
  else if l.subrogaEnElPacto ∧ l.valorDeAdquisicionDelCausante < l.importeReal then
    l.valorDeAdquisicionDelCausante
  else l.importeReal

/-- [LIRPF 34.1.a] [LIRPF 36] Ganancia o pérdida en la transmisión de un bien adquirido a título
lucrativo: valor de transmisión menos el valor de adquisición del art. 36. -/
def Lucrativa.importe (l : Lucrativa) (valorDeTransmision : Centimos) : Saldo :=
  importeEnLaTransmision l.valorDeAdquisicion valorDeTransmision

/-- [LIRPF 36, párrafo 1] El importe real lucrativo nunca excede del valor de mercado. -/
theorem importe_real_lucrativo_no_excede_el_de_mercado (valorSegunISD valorDeMercado : Centimos) :
    importeRealLucrativo valorSegunISD valorDeMercado ≤ valorDeMercado :=
  minCentimos_le_derecha _ _

/-- [LIRPF 36, párrafo 1] Si el valor del Impuesto sobre Sucesiones y Donaciones ya es inferior al de
mercado, se toma tal cual. -/
theorem importe_real_lucrativo_toma_el_valor_del_impuesto (valorSegunISD valorDeMercado : Centimos)
    (h : valorSegunISD ≤ valorDeMercado) :
    importeRealLucrativo valorSegunISD valorDeMercado = valorSegunISD :=
  minCentimos_es_izquierda valorSegunISD valorDeMercado h

/-- Herencia de un inmueble valorado en 200.000 € a efectos del Impuesto sobre Sucesiones y Donaciones,
cuyo valor de mercado es de 180.000 €. -/
def herenciaSobrevalorada : Lucrativa where
  valorSegunISD := euros 200000
  valorDeMercado := euros 180000

example : herenciaSobrevalorada.importeReal = euros 180000 := by decide
example : herenciaSobrevalorada.importe (euros 250000) = eurosInt 70000 := by decide
/-- Sin tope de mercado, la ganancia del heredero sería 50.000 € en lugar de 70.000 €. -/
example : (eurosInt 250000 - (euros 200000 : Int)) = eurosInt 50000 := by decide

/-- Donación de participaciones de una entidad de nueva o reciente creación acogidas al art. 33.3.c), en
las que el donatario se subroga en la posición del donante. -/
def donacionDel333c : Lucrativa where
  valorSegunISD := euros 100000
  valorDeMercado := euros 90000
  esDel333c := true
  valorDeAdquisicionDelDonante := euros 20000

/-- [LIRPF 36, párrafo 3] En las adquisiciones del art. 33.3.c) el donatario se subroga en la posición del
donante: el valor de adquisición es el del donante y no el del Impuesto sobre Sucesiones y Donaciones. -/
example : donacionDel333c.valorDeAdquisicion = euros 20000 := by decide
/-- Consecuencia: al transmitir por 100.000 € el donatario tributa por la ganancia del donante (80.000 €)
y no por la suya (10.000 €). -/
example : donacionDel333c.importe (euros 100000) = eurosInt 80000 := by decide

/-- [LIRPF 36, párrafo 2] La subrogación del pacto sucesorio caduca a los cinco años. -/
theorem pacto_sucesorio_caducado (l : Lucrativa)
    (h : aniosDeSubrogacionDelPactoSucesorio ≤ l.aniosDesdeElPactoOFallecimiento) :
    ¬ l.subrogaEnElPacto := by
  intro hs
  exact Nat.not_lt.mpr h hs.2

/-- [LIRPF 36, párrafo 3] En las adquisiciones del art. 33.3.c) no se aplica la subrogación del pacto
sucesorio: el donatario se subroga siempre en la posición del donante. -/
theorem subrogacion_del_donante_es_incondicional (l : Lucrativa) (h : l.esDel333c = true) :
    l.valorDeAdquisicion = l.valorDeAdquisicionDelDonante := by
  unfold Lucrativa.valorDeAdquisicion
  simp only [h, ite_true]

/-! ## Normas específicas de valoración (art. 37) -/

/-! ### Valores admitidos a negociación (art. 37.1.a) -/

/-- [LIRPF 37.1.a] Valor de transmisión de valores admitidos a negociación en los mercados regulados de
valores definidos en la Directiva 2004/39/CE y representativos de la participación en fondos propios de
sociedades o entidades: su cotización en la fecha de la transmisión o el precio pactado cuando sea
superior a la cotización. -/
def valorDeTransmisionCotizado (cotizacion precioPactado : Centimos) : Centimos :=
  maxCentimos cotizacion precioPactado

/-- [LIRPF 37.1.a] La transmisión de valores cotizados se computa por la cotización cuando no hay precio
pactado superior: es el valor de mercado el que fija el importe, no la voluntad de las partes. -/
theorem cotizacion_sin_precio_pactado (cotizacion : Centimos) :
    valorDeTransmisionCotizado cotizacion 0 = cotizacion := by
  unfold valorDeTransmisionCotizado maxCentimos
  exact Nat.max_eq_left (Nat.zero_le cotizacion)

/-- [LIRPF 37.1.a] Un precio pactado superior a la cotización prevalece sobre ella. -/
theorem precio_pactado_superior_prevalece (cotizacion precioPactado : Centimos)
    (h : cotizacion < precioPactado) :
    valorDeTransmisionCotizado cotizacion precioPactado = precioPactado := by
  unfold valorDeTransmisionCotizado maxCentimos
  exact Nat.max_eq_right (Nat.le_of_lt h)

/-- [LIRPF 37.1.a] Venta de valores cotizados por debajo de su cotización: prevalece la cotización y el
precio pactado no rebaja el importe. -/
theorem precio_pactado_inferior_no_rebaja_la_cotizacion (cotizacion precioPactado : Centimos)
    (h : precioPactado ≤ cotizacion) :
    valorDeTransmisionCotizado cotizacion precioPactado = cotizacion := by
  unfold valorDeTransmisionCotizado maxCentimos
  exact Nat.max_eq_left h

example : valorDeTransmisionCotizado (euros 10000) (euros 12000) = euros 12000 := by decide
example : valorDeTransmisionCotizado (euros 10000) (euros 9000) = euros 10000 := by decide

/-- [LIRPF 37.1.a] [LIRPF 37.1.b] Ganancia patrimonial por la transmisión de derechos de suscripción
procedentes de valores admitidos o no admitidos a negociación: el importe obtenido es ganancia del
transmitente en el período impositivo en que se produce la transmisión (redacción vigente desde el 1 de
enero de 2017). `Criterios.derechosDeSuscripcionReducenValorDeAdquisicion` recoge la redacción anterior,
en la que el importe minoraba el valor de adquisición y solo el exceso era ganancia. -/
def gananciaPorDerechosDeSuscripcion (importeObtenido : Centimos) (c : Criterios := {}) : Saldo :=
  if c.derechosDeSuscripcionReducenValorDeAdquisicion then 0 else (importeObtenido : Int)

/-- [LIRPF 37.1.a] Valor de adquisición de los valores de los que proceden los derechos de suscripción
transmitidos: con la redacción vigente no se minora; con la anterior se minoraba en el importe obtenido
hasta su anulación. -/
def valorDeAdquisicionTrasDerechos (valorDeAdquisicion importeObtenido : Centimos)
    (c : Criterios := {}) : Centimos :=
  if c.derechosDeSuscripcionReducenValorDeAdquisicion then valorDeAdquisicion - importeObtenido
  else valorDeAdquisicion

example : gananciaPorDerechosDeSuscripcion (euros 200) = eurosInt 200 := by decide
example : gananciaPorDerechosDeSuscripcion (euros 200)
    { derechosDeSuscripcionReducenValorDeAdquisicion := true } = 0 := by decide
example : valorDeAdquisicionTrasDerechos (euros 1000) (euros 200) = euros 1000 := by decide
example : valorDeAdquisicionTrasDerechos (euros 1000) (euros 200)
    { derechosDeSuscripcionReducenValorDeAdquisicion := true } = euros 800 := by decide

/-- [LIRPF 37.1.a] Con la redacción vigente el importe de los derechos de suscripción se computa como
ganancia y no minora el valor de adquisición: la suma de ambos conceptos no depende de la opción, que
solo cambia el período en que se grava la parte del valor ya recuperada. -/
theorem derechos_de_suscripcion_no_minoran_el_valor (valorDeAdquisicion importeObtenido : Centimos) :
    valorDeAdquisicionTrasDerechos valorDeAdquisicion importeObtenido = valorDeAdquisicion := rfl

/-- [LIRPF 37.1.a] [LIRPF 37.1.b] Valor de adquisición de las acciones totalmente liberadas: el coste
total repartido entre el número de títulos, tanto los antiguos como los liberados que correspondan. -/
def valorUnitarioTrasAmpliacionLiberada (costeTotal titulosAntiguos titulosLiberados : Nat) : Centimos :=
  if titulosAntiguos + titulosLiberados = 0 then 0
  else costeTotal / (titulosAntiguos + titulosLiberados)

/-- [LIRPF 37.1.a] El reparto del coste entre los títulos antiguos y los liberados no crea coste: el
valor de adquisición unitario por el número de títulos no supera el coste total. -/
theorem liberadas_no_crean_coste (costeTotal titulosAntiguos titulosLiberados : Nat) :
    valorUnitarioTrasAmpliacionLiberada costeTotal titulosAntiguos titulosLiberados *
        (titulosAntiguos + titulosLiberados) ≤ costeTotal := by
  unfold valorUnitarioTrasAmpliacionLiberada
  split
  · rw [Nat.zero_mul]
    exact Nat.zero_le _
  · exact Nat.div_mul_le_self costeTotal (titulosAntiguos + titulosLiberados)

example : valorUnitarioTrasAmpliacionLiberada (euros 10000) 100 100 = euros 50 := by decide
example : valorUnitarioTrasAmpliacionLiberada (euros 10000) 100 0 = euros 100 := by decide

/-- [LIRPF 37.1.a] [LIRPF 37.1.b] Las acciones parcialmente liberadas se valoran por el importe realmente
satisfecho por el contribuyente. -/
def valorDeAdquisicionParcialmenteLiberada (importeRealmenteSatisfecho : Centimos) : Centimos :=
  importeRealmenteSatisfecho

/-! ### Orden de antigüedad de los valores homogéneos (art. 37.2) -/

/-- [LIRPF 37.2] Lote de valores homogéneos: los adquiridos en un mismo momento, con su valor de
adquisición unitario. -/
structure Lote where
  /-- Número de valores del lote. -/
  unidades : Nat
  /-- Valor de adquisición de cada valor. -/
  valorUnitario : Centimos
  deriving Repr, DecidableEq

/-- [LIRPF 37.2] Valores homogéneos transmitidos: los que el contribuyente adquirió en primer lugar. La
lista de lotes se recorre en el orden en que se adquirieron y devuelve las unidades consumidas y su valor
de adquisición. -/
def consumoFIFO : List Lote → Nat → Nat × Centimos
  | [], _ => (0, 0)
  | l :: ls, n =>
    if n ≤ l.unidades then (n, n * l.valorUnitario)
    else
      (l.unidades + (consumoFIFO ls (n - l.unidades)).1,
        l.unidades * l.valorUnitario + (consumoFIFO ls (n - l.unidades)).2)

/-- [LIRPF 37.2] Cuando la transmisión no agota el lote más antiguo, los valores transmitidos son de ese
lote y su valor de adquisición es el suyo. -/
theorem consumoFIFO_toma_del_lote_mas_antiguo (l : Lote) (ls : List Lote) (n : Nat)
    (h : n ≤ l.unidades) : consumoFIFO (l :: ls) n = (n, n * l.valorUnitario) := by
  simp only [consumoFIFO, h, ite_true]

/-- [LIRPF 37.2] El número de valores que el orden de antigüedad atribuye a la transmisión nunca supera el
de valores transmitidos, aunque los lotes no basten para cubrirlo. -/
theorem consumoFIFO_unidades_no_exceden (ls : List Lote) (n : Nat) : (consumoFIFO ls n).1 ≤ n := by
  induction ls generalizing n with
  | nil => simp [consumoFIFO]
  | cons l ls ih =>
    simp only [consumoFIFO]
    split
    · exact Nat.le_refl n
    · rename_i hno
      have hlt : l.unidades < n := Nat.lt_of_not_le hno
      have h1 : (consumoFIFO ls (n - l.unidades)).1 ≤ n - l.unidades := ih (n - l.unidades)
      have h2 : l.unidades + (n - l.unidades) = n := Nat.add_sub_cancel' (Nat.le_of_lt hlt)
      calc l.unidades + (consumoFIFO ls (n - l.unidades)).1
          ≤ l.unidades + (n - l.unidades) := Nat.add_le_add_left h1 l.unidades
        _ = n := h2

/-- [LIRPF 37.2, párrafo 2] La antigüedad de las acciones totalmente liberadas es la que corresponde a las
acciones de las cuales proceden: en el orden de antigüedad no se colocan detrás de los títulos antiguos.
Caso: una ampliación totalmente liberada de 100 acciones procedentes de títulos adquiridos en 2010 no pasa a
computarse después de los títulos comprados en 2015: transmitir 100 valores consume primero los de 2010.
Fuente: art. 37.2, párrafo 2, LIRPF. -/
def antiguedadDeLasAccionesLiberadas (antiguedadDeLasAccionesDeLasQueProceden : Nat) : Nat :=
  antiguedadDeLasAccionesDeLasQueProceden

/-- [LIRPF 37.2, párrafo 2] Las acciones totalmente liberadas conservan la antigüedad de las que proceden. -/
theorem las_liberadas_conservan_la_antiguedad (antiguedad : Nat) :
    antiguedadDeLasAccionesLiberadas antiguedad = antiguedad := rfl

/-- [LIRPF 37.2] Primer lote de 1.000 valores a 10,00 € y segundo lote de 1.000 valores a 30,00 €. -/
def lotesHomogeneos : List Lote := [⟨1000, euros 10⟩, ⟨1000, euros 30⟩]

/-- [LIRPF 37.2] Transmitir 1.000 valores consume el lote más antiguo (10.000 €) y no el más reciente
(30.000 €): el orden de antigüedad decide el valor de adquisición. -/
example : consumoFIFO lotesHomogeneos 1000 = (1000, euros 10000) := by decide
example : consumoFIFO lotesHomogeneos 1500 = (1500, euros 25000) := by decide
example : (consumoFIFO lotesHomogeneos 1500).1 ≤ 1500 := by decide

/-! ### Valores no admitidos a negociación (art. 37.1.b) -/

/-- [LIRPF 37.1.b] Promedio de los resultados de los tres ejercicios sociales cerrados con anterioridad a
la fecha del devengo, computando como beneficios los dividendos distribuidos y las asignaciones a
reservas, excluidas las de regularización o de actualización de balances. -/
def promedioDeResultados (resultados : List Centimos) : Centimos :=
  if resultados = [] then 0 else resultados.sum / resultados.length

/-- [LIRPF 37.1.b] Capitalización al tipo del 20 por ciento del promedio de resultados: capitalizar al 20
por ciento es dividir por 0,20, es decir, multiplicar el promedio por cinco. -/
def capitalizacionAl20 (promedioDeResultados : Centimos) : Centimos :=
  promedioDeResultados * 5

/-- [LIRPF 37.1.b] Valor de transmisión de valores no admitidos a negociación: el importe efectivamente
satisfecho, salvo prueba de que se corresponde con el que habrían convenido partes independientes en
condiciones normales de mercado, en cuyo caso no puede ser inferior al mayor entre el valor del
patrimonio neto del último ejercicio cerrado y la capitalización al 20 por ciento del promedio de
resultados de los tres ejercicios anteriores. -/
def valorDeTransmisionNoCotizado (importeSatisfecho valorDelPatrimonioNeto promedioDeLosResultados :
    Centimos) (pruebaDePrecioDeMercado : Bool := false) : Centimos :=
  if pruebaDePrecioDeMercado then importeSatisfecho
  else
    maxCentimos importeSatisfecho
      (maxCentimos valorDelPatrimonioNeto (capitalizacionAl20 promedioDeLosResultados))

/-- [LIRPF 37.1.b] El valor del patrimonio neto del último balance cerrado es un suelo del valor de
transmisión cuando no hay prueba del precio de mercado. -/
theorem valor_teorico_es_un_suelo (importeSatisfecho valorDelPatrimonioNeto promedio : Centimos) :
    valorDelPatrimonioNeto ≤
      valorDeTransmisionNoCotizado importeSatisfecho valorDelPatrimonioNeto promedio := by
  unfold valorDeTransmisionNoCotizado maxCentimos
  calc valorDelPatrimonioNeto ≤ max valorDelPatrimonioNeto (capitalizacionAl20 promedio) :=
        Nat.le_max_left _ _
    _ ≤ max importeSatisfecho (max valorDelPatrimonioNeto (capitalizacionAl20 promedio)) :=
        Nat.le_max_right _ _

/-- [LIRPF 37.1.b] La capitalización al 20 por ciento del promedio de resultados también es un suelo. -/
theorem capitalizacion_es_un_suelo (importeSatisfecho valorDelPatrimonioNeto promedio : Centimos) :
    capitalizacionAl20 promedio ≤
      valorDeTransmisionNoCotizado importeSatisfecho valorDelPatrimonioNeto promedio := by
  unfold valorDeTransmisionNoCotizado maxCentimos
  calc capitalizacionAl20 promedio ≤ max valorDelPatrimonioNeto (capitalizacionAl20 promedio) :=
        Nat.le_max_right _ _
    _ ≤ max importeSatisfecho (max valorDelPatrimonioNeto (capitalizacionAl20 promedio)) :=
        Nat.le_max_right _ _

/-- [LIRPF 37.1.b] Con prueba de que el precio es el de mercado entre partes independientes no se aplica
ningún suelo. -/
theorem con_prueba_de_precio_de_mercado_se_respeta_el_precio (importeSatisfecho valorDelPatrimonioNeto
    promedio : Centimos) :
    valorDeTransmisionNoCotizado importeSatisfecho valorDelPatrimonioNeto promedio true =
      importeSatisfecho := rfl

/-- [LIRPF 37.1.b] El valor de transmisión así calculado es el valor de adquisición del adquirente. -/
def valorDeAdquisicionDelAdquirenteNoCotizado (importeSatisfecho valorDelPatrimonioNeto promedio :
    Centimos) (pruebaDePrecioDeMercado : Bool := false) : Centimos :=
  valorDeTransmisionNoCotizado importeSatisfecho valorDelPatrimonioNeto promedio pruebaDePrecioDeMercado

/-- [LIRPF 37.1.b] El adquirente no puede tomar como valor de adquisición un importe inferior al que se
computó como valor de transmisión: el valor viaja con los valores. -/
theorem el_adquirente_toma_el_valor_de_transmision (importeSatisfecho valorDelPatrimonioNeto promedio :
    Centimos) (pruebaDePrecioDeMercado : Bool) :
    valorDeAdquisicionDelAdquirenteNoCotizado importeSatisfecho valorDelPatrimonioNeto promedio
        pruebaDePrecioDeMercado =
      valorDeTransmisionNoCotizado importeSatisfecho valorDelPatrimonioNeto promedio
        pruebaDePrecioDeMercado := rfl

/-- [LIRPF 37.1.b] La capitalización al 20 por ciento es el quíntuplo del promedio de resultados. -/
theorem capitalizacion_al_20_es_el_quintuplo (promedio : Centimos) :
    capitalizacionAl20 promedio = promedio * 5 := rfl

/-- [LIRPF 37.1.b] Participaciones no admitidas a negociación transmitidas por 50.000 €, con un valor del
patrimonio neto de 80.000 € y un promedio de resultados de 12.000 €. -/
def ventaDeParticipacionNoCotizada : Centimos :=
  valorDeTransmisionNoCotizado (euros 50000) (euros 80000) (euros 12000)

example : ventaDeParticipacionNoCotizada = euros 80000 := by decide
/-- La capitalización del promedio (12.000 × 5 = 60.000 €) queda por debajo del valor teórico, de modo que
es el patrimonio neto el que fija el valor de transmisión. -/
example : capitalizacionAl20 (euros 12000) = euros 60000 := by decide
example : valorDeTransmisionNoCotizado (euros 50000) (euros 40000) (euros 20000) = euros 100000 :=
  by decide
/-- Con prueba del precio de mercado el importe pactado no se eleva a ninguno de los dos suelos. -/
example : valorDeTransmisionNoCotizado (euros 50000) (euros 80000) (euros 12000) true =
  euros 50000 := by decide

/-! ### Permuta de bienes o derechos (art. 37.1.h) -/

/-- [LIRPF 37.1.h] Valor de transmisión en la permuta, incluido el canje de valores: el mayor de los dos
valores de mercado, el del bien o derecho entregado y el del recibido a cambio. -/
def valorDeTransmisionPermuta (valorDeMercadoEntregado valorDeMercadoRecibido : Centimos) : Centimos :=
  maxCentimos valorDeMercadoEntregado valorDeMercadoRecibido

/-- [LIRPF 37.1.h] Ganancia o pérdida en la permuta: la diferencia entre el valor de adquisición del bien
cedido y el mayor de los dos valores de mercado. -/
def gananciaPorPermuta (valorDeAdquisicion valorDeMercadoEntregado valorDeMercadoRecibido : Centimos) :
    Saldo :=
  importeEnLaTransmision valorDeAdquisicion
    (valorDeTransmisionPermuta valorDeMercadoEntregado valorDeMercadoRecibido)

/-- [LIRPF 37.1.h] En la permuta el valor de transmisión es el mayor de los dos valores de mercado: el del
bien entregado. -/
theorem permuta_toma_el_valor_del_entregado (entregado recibido : Centimos)
    (h : recibido ≤ entregado) :
    valorDeTransmisionPermuta entregado recibido = entregado := by
  unfold valorDeTransmisionPermuta maxCentimos
  exact Nat.max_eq_left h

/-- [LIRPF 37.1.h] En la permuta el valor de transmisión es el mayor de los dos valores de mercado: el del
bien recibido a cambio. -/
theorem permuta_toma_el_valor_del_recibido (entregado recibido : Centimos)
    (h : entregado ≤ recibido) :
    valorDeTransmisionPermuta entregado recibido = recibido := by
  unfold valorDeTransmisionPermuta maxCentimos
  exact Nat.max_eq_right h

/-- [LIRPF 37.1.h] Permuta de un solar adquirido por 40.000 € por un local cuyo valor de mercado es
60.000 €, cuando el solar vale 50.000 €. -/
def permutaDeSolar : Centimos := valorDeTransmisionPermuta (euros 50000) (euros 60000)

example : permutaDeSolar = euros 60000 := by decide
example : gananciaPorPermuta (euros 40000) (euros 50000) (euros 60000) = eurosInt 20000 := by decide
/-- Valorar por el bien entregado rebajaría la ganancia a 10.000 €: el precepto exige el mayor. -/
example : gananciaPorPermuta (euros 40000) (euros 50000) (euros 40000) = eurosInt 10000 := by decide

/-! ### Otras reglas de valoración del art. 37.1 -/

/-- [LIRPF 37.1.d] Valor de transmisión en las aportaciones no dinerarias a sociedades: la mayor de las
tres cantidades, el valor nominal de las acciones o participaciones recibidas más las primas de emisión,
su valor de cotización el día de la aportación o el anterior y el valor de mercado del bien o derecho
aportado. -/
def valorDeTransmisionAportacionNoDineraria (nominalConPrimas cotizacion valorDeMercadoDelAportado :
    Centimos) : Centimos :=
  maxCentimos nominalConPrimas (maxCentimos cotizacion valorDeMercadoDelAportado)

/-- [LIRPF 37.1.d] Ninguna de las tres cantidades puede quedar por encima del valor de transmisión de la
aportación no dineraria. -/
theorem aportacion_toma_el_mayor_de_los_tres (nominal cotizacion mercado : Centimos) :
    nominal ≤ valorDeTransmisionAportacionNoDineraria nominal cotizacion mercado ∧
      cotizacion ≤ valorDeTransmisionAportacionNoDineraria nominal cotizacion mercado ∧
      mercado ≤ valorDeTransmisionAportacionNoDineraria nominal cotizacion mercado := by
  unfold valorDeTransmisionAportacionNoDineraria maxCentimos
  refine ⟨?_, ?_, ?_⟩
  · exact Nat.le_max_left _ _
  · exact Nat.le_trans (Nat.le_max_left _ _) (Nat.le_max_right _ _)
  · exact Nat.le_trans (Nat.le_max_right _ _) (Nat.le_max_right _ _)

example : valorDeTransmisionAportacionNoDineraria (euros 10000) (euros 12000) (euros 15000) =
  euros 15000 := by decide

/-- [LIRPF 37.1.e] Ganancia o pérdida en la separación de socios o disolución de sociedades: la
diferencia entre el valor de la cuota de liquidación social o el valor de mercado de los bienes recibidos
y el valor de adquisición del título o participación. -/
def gananciaPorSeparacionDeSocios (valorDeLaCuotaODeMercado valorDeAdquisicionDelTitulo : Centimos) :
    Saldo :=
  importeEnLaTransmision valorDeAdquisicionDelTitulo valorDeLaCuotaODeMercado

example : gananciaPorSeparacionDeSocios (euros 30000) (euros 10000) = eurosInt 20000 := by decide
example : gananciaPorSeparacionDeSocios (euros 5000) (euros 10000) = eurosInt (-5000) := by decide

/-- [LIRPF 37.1.f] Ganancia patrimonial del cedente en un traspaso: el importe que le corresponda, del que
se descuenta el precio de adquisición del derecho de traspaso cuando se adquirió mediante precio. -/
def gananciaPorTraspaso (importeDelTraspaso precioDeAdquisicionDelDerecho : Centimos) : Saldo :=
  importeEnLaTransmision precioDeAdquisicionDelDerecho importeDelTraspaso

/-- [LIRPF 37.1.f] Un traspaso obtenido sin haber adquirido antes el derecho se computa íntegro. -/
theorem traspaso_sin_precio_de_adquisicion (importe : Centimos) :
    gananciaPorTraspaso importe 0 = (importe : Int) := by
  unfold gananciaPorTraspaso importeEnLaTransmision
  simp

example : gananciaPorTraspaso (euros 20000) (euros 5000) = eurosInt 15000 := by decide

/-- [LIRPF 37.1.g] Ganancia computable por indemnizaciones o capitales asegurados por pérdidas o
siniestros: la diferencia entre la cantidad percibida y la parte proporcional del valor de adquisición que
corresponda al daño, y solo en cuanto suponga un aumento del valor del patrimonio, porque el precepto
dice que «sólo se computará ganancia patrimonial cuando se derive un aumento en el valor del patrimonio».
Interpretación: el exceso de la parte de valor de adquisición destruida sobre la indemnización no se
computa como pérdida patrimonial en este supuesto.
Caso: un bien adquirido por 10.000 € con un siniestro que destruye la mitad se indemniza con 4.000 €: el
resultado es 0 € y no una pérdida de 1.000 €; si la indemnización es de 8.000 €, la ganancia es 3.000 €.
Fuente: art. 37.1.g) LIRPF, párrafo único. -/
def gananciaComputablePorSiniestro (cantidadPercibida parteDelValorDeAdquisicionDelDanio : Centimos) :
    Centimos :=
  cantidadPercibida - parteDelValorDeAdquisicionDelDanio

example : gananciaComputablePorSiniestro (euros 4000) (euros 5000) = 0 := by decide
example : gananciaComputablePorSiniestro (euros 8000) (euros 5000) = euros 3000 := by decide

/-- [LIRPF 37.1.g] Sin indemnización no hay ganancia que computar. -/
theorem sin_indemnizacion_no_hay_ganancia (parteDelDanio : Centimos) :
    gananciaComputablePorSiniestro 0 parteDelDanio = 0 :=
  Nat.zero_sub parteDelDanio

/-- [LIRPF 37.1.l] En las incorporaciones de bienes o derechos que no derivan de una transmisión se computa
como ganancia patrimonial su valor de mercado. -/
def gananciaPorIncorporacion (valorDeMercado : Centimos) : Saldo :=
  importeEnLosDemasSupuestos valorDeMercado

example : gananciaPorIncorporacion (euros 5000) = eurosInt 5000 := by decide

/-- [LIRPF 37.1.n] En las transmisiones de elementos patrimoniales afectos a actividades económicas el valor
de adquisición es el valor contable, sin perjuicio de las especialidades reglamentarias sobre las
amortizaciones que lo minoren ([RIRPF 40.2]). -/
def valorDeAdquisicionDeElementoAfecto (valorContable amortizacionesFiscalmenteDeducibles : Centimos) :
    Centimos :=
  valorContable - amortizacionesFiscalmenteDeducibles

/-- [LIRPF 37.1.n] El valor de adquisición del elemento afecto nunca supera su valor contable. -/
theorem valor_contable_es_el_techo (valorContable amortizaciones : Centimos) :
    valorDeAdquisicionDeElementoAfecto valorContable amortizaciones ≤ valorContable :=
  Nat.sub_le _ _

example : valorDeAdquisicionDeElementoAfecto (euros 20000) (euros 6000) = euros 14000 := by decide

/-! ## Ganancias excluidas de gravamen por reinversión (art. 38) -/

/-- [LIRPF 38.1] [LIRPF 38.2] [LIRPF 38.3, párrafo 2] Parte de la ganancia patrimonial que queda excluida de
gravamen cuando el importe reinvertido es inferior al total percibido: la estrictamente proporcional a la
cantidad reinvertida. Si se reinvierte todo lo percibido la exclusión es íntegra, y el reparto no necesita
tratar aparte el total percibido nulo, porque entonces `0 ≤ importeReinvertido` y la exclusión también es
íntegra. -/
def gananciaExcluidaProporcional (ganancia importeTotalObtenido importeReinvertido : Centimos) :
    Centimos :=
  if importeTotalObtenido ≤ importeReinvertido then ganancia
  else ganancia * importeReinvertido / importeTotalObtenido

/-- [LIRPF 38.1] Reinvertir todo lo percibido excluye de gravamen la ganancia íntegra. -/
theorem reinversion_total_excluye_toda_la_ganancia (ganancia importeTotalObtenido importeReinvertido :
    Centimos) (h : importeTotalObtenido ≤ importeReinvertido) :
    gananciaExcluidaProporcional ganancia importeTotalObtenido importeReinvertido = ganancia := by
  simp only [gananciaExcluidaProporcional, h, ite_true]

/-- [LIRPF 38.1] La parte excluida nunca supera la ganancia obtenida: la proporción reinvertida no puede
ser superior al total percibido. -/
theorem excluida_no_supera_la_ganancia (ganancia importeTotalObtenido importeReinvertido : Centimos)
    (h : importeReinvertido ≤ importeTotalObtenido) :
    gananciaExcluidaProporcional ganancia importeTotalObtenido importeReinvertido ≤ ganancia := by
  unfold gananciaExcluidaProporcional
  split
  · exact Nat.le_refl _
  · rename_i hle
    apply Nat.div_le_of_le_mul
    calc ganancia * importeReinvertido ≤ ganancia * importeTotalObtenido :=
          Nat.mul_le_mul_left _ h
      _ = importeTotalObtenido * ganancia := Nat.mul_comm _ _

/-- [LIRPF 38.1] Reintegrar la mitad de lo percibido excluye la mitad de la ganancia. -/
example : gananciaExcluidaProporcional (euros 20000) (euros 100000) (euros 50000) = euros 10000 :=
  by decide
example : gananciaExcluidaProporcional (euros 20000) (euros 100000) (euros 100000) = euros 20000 :=
  by decide
example : gananciaExcluidaProporcional (euros 20000) (euros 100000) (euros 0) = 0 := by decide

/-- [RIRPF 41.5] Efecto del incumplimiento de las condiciones de la reinversión en vivienda habitual o en
entidades de nueva o reciente creación: se somete a gravamen la parte de la ganancia que no quedó excluida,
que el contribuyente imputa al año de su obtención mediante autoliquidación complementaria con intereses de
demora.
Caso: una ganancia de 20.000 € con 12.000 € excluidos por reinversión: si el contribuyente no reinvierte
finalmente el importe declarado, tributa por los 8.000 € no excluidos en el año de la venta, con intereses de
demora, y no por los 20.000 €.
Fuente: art. 41.5 del RD 439/2007 (autoliquidación complementaria con inclusión de los intereses de demora,
presentada entre la fecha del incumplimiento y la finalización del plazo reglamentario de declaración del
período en que se produce). -/
def gananciaPorIncumplimientoDeLaReinversion (ganancia gananciaExcluida : Centimos) : Centimos :=
  ganancia - gananciaExcluida

/-- [RIRPF 41.5] Si nada se excluyó, el incumplimiento no añade ganancia alguna: ya tributaba toda. -/
theorem sin_exclusion_el_incumplimiento_no_añade_ganancia (ganancia : Centimos) :
    gananciaPorIncumplimientoDeLaReinversion ganancia 0 = ganancia :=
  Nat.sub_zero ganancia

/-- [RIRPF 41.5] La parte excluida no vuelve a gravarse por el incumplimiento: solo se somete a gravamen lo
que no quedó excluido. -/
theorem el_incumplimiento_no_grava_la_parte_excluida (ganancia excluida : Centimos)
    (h : excluida ≤ ganancia) :
    gananciaPorIncumplimientoDeLaReinversion ganancia excluida + excluida = ganancia :=
  Nat.sub_add_cancel h

/-! ### Reinversión en vivienda habitual (art. 38.1) -/

/-- [RIRPF 41.3] Plazo para reinvertir el importe obtenido en la vivienda habitual: dos años desde la
transmisión o, si la nueva vivienda se adquirió antes, en los dos años anteriores. -/
def mesesParaReinvertirEnVivienda : Nat := 24

/-- [RIRPF 41.1] Importe total obtenido en la transmisión de la vivienda habitual: el valor de transmisión
minorado en el principal del préstamo pendiente de amortizar, cuando se utilizó financiación ajena para
adquirir la vivienda transmitida. -/
def importeTotalObtenidoVivienda (valorDeTransmision principalPendienteDeAmortizar : Centimos) :
    Centimos :=
  valorDeTransmision - principalPendienteDeAmortizar

/-- [LIRPF 38.1] Datos de la reinversión en una nueva vivienda habitual. -/
structure ReinversionVivienda where
  /-- Ganancia patrimonial obtenida en la transmisión de la vivienda habitual. -/
  ganancia : Centimos
  /-- Valor de transmisión de la vivienda habitual. -/
  valorDeTransmision : Centimos
  /-- Principal del préstamo pendiente de amortizar con el que se adquirió la vivienda transmitida
  ([RIRPF 41.1]). -/
  principalPendienteDeAmortizar : Centimos := 0
  /-- Importe reinvertido en la adquisición de la nueva vivienda habitual. -/
  importeReinvertido : Centimos
  /-- Fecha de la transmisión de la vivienda habitual. -/
  fechaDeLaTransmision : Fecha
  /-- Fecha de adquisición de la nueva vivienda habitual. -/
  fechaDeLaReinversion : Fecha
  /-- La vivienda transmitida es la vivienda habitual del contribuyente ([RIRPF 41 bis]). -/
  esViviendaHabitual : Bool := true
  /-- La nueva adquisición es de una vivienda habitual. -/
  laNuevaEsViviendaHabitual : Bool := true
  deriving Repr, DecidableEq

/-- [RIRPF 41.1] Importe total obtenido en la transmisión de la vivienda habitual del contribuyente. -/
def ReinversionVivienda.importeTotalObtenido (r : ReinversionVivienda) : Centimos :=
  importeTotalObtenidoVivienda r.valorDeTransmision r.principalPendienteDeAmortizar

/-- [LIRPF 38.1] [RIRPF 41.3] La reinversión debe efectuarse en los dos años anteriores o posteriores a la
transmisión de la vivienda habitual. -/
def ReinversionVivienda.cumpleElPlazo (r : ReinversionVivienda) : Prop :=
  dentroDeMesesEnAmbosSentidos r.fechaDeLaTransmision r.fechaDeLaReinversion mesesParaReinvertirEnVivienda

instance (r : ReinversionVivienda) : Decidable r.cumpleElPlazo :=
  inferInstanceAs (Decidable (dentroDeMesesEnAmbosSentidos _ _ _))

/-- [LIRPF 38.1] Ganancia excluida de gravamen por reinversión en vivienda habitual: la parte proporcional
a la cantidad reinvertida, siempre que se reinvierta en plazo y se trate de viviendas habituales. -/
def ReinversionVivienda.gananciaExcluida (r : ReinversionVivienda) : Centimos :=
  if r.cumpleElPlazo ∧ r.esViviendaHabitual = true ∧ r.laNuevaEsViviendaHabitual = true then
    gananciaExcluidaProporcional r.ganancia r.importeTotalObtenido r.importeReinvertido
  else 0

/-- Reinversión de la venta de la vivienda habitual: ganancia de 20.000 €, venta de 100.000 €, 60.000 €
reinvertidos un año después. -/
def reinversionParcialEnVivienda : ReinversionVivienda where
  ganancia := euros 20000
  valorDeTransmision := euros 100000
  importeReinvertido := euros 60000
  fechaDeLaTransmision := ⟨2020, 3, 10⟩
  fechaDeLaReinversion := ⟨2021, 3, 10⟩

example : reinversionParcialEnVivienda.cumpleElPlazo := by decide
example : reinversionParcialEnVivienda.gananciaExcluida = euros 12000 := by decide
/-- Reinvertir todo dentro de plazo excluye la ganancia íntegra. -/
example : ({ reinversionParcialEnVivienda with importeReinvertido := euros 100000 }).gananciaExcluida =
  euros 20000 := by decide
/-- Fuera del plazo de dos años no hay exclusión alguna. -/
example : ({ reinversionParcialEnVivienda with fechaDeLaReinversion := ⟨2022, 4, 10⟩ }).gananciaExcluida =
  0 := by decide
/-- Reinversión con financiación ajena: 100.000 € de venta con 30.000 € de préstamo pendiente. -/
def reinversionConPrestamoPendiente : ReinversionVivienda :=
  { reinversionParcialEnVivienda with principalPendienteDeAmortizar := euros 30000 }

/-- [RIRPF 41.1] Con financiación ajena el importe a reinvertir se mide sobre el valor de transmisión neto
del préstamo pendiente, de modo que 100.000 € de venta con 30.000 € de préstamo vivo se reinvierten por
completo con 70.000 €. -/
example : reinversionConPrestamoPendiente.importeTotalObtenido = euros 70000 := by decide
example : ({ reinversionConPrestamoPendiente with importeReinvertido := euros 70000 }).gananciaExcluida =
  euros 20000 := by decide
/-- La misma reinversión de 70.000 € sin préstamo pendiente solo excluye el 70 % de la ganancia. -/
example : ({ reinversionParcialEnVivienda with importeReinvertido := euros 70000 }).gananciaExcluida =
  euros 14000 := by decide

/-- [LIRPF 38.1] Sin reinversión en plazo no hay ganancia excluida, sea cual sea el importe reinvertido
después. -/
theorem sin_plazo_no_hay_exclusion (r : ReinversionVivienda) (h : ¬ r.cumpleElPlazo) :
    r.gananciaExcluida = 0 := by
  unfold ReinversionVivienda.gananciaExcluida
  split
  · rename_i hc
    exact absurd hc.1 h
  · rfl

/-- [LIRPF 38.1] La ganancia excluida por la reinversión en vivienda habitual nunca supera la ganancia
obtenida. -/
theorem vivienda_excluida_no_supera_la_ganancia (r : ReinversionVivienda)
    (h : r.importeReinvertido ≤ r.importeTotalObtenido) :
    r.gananciaExcluida ≤ r.ganancia := by
  unfold ReinversionVivienda.gananciaExcluida
  split
  · exact excluida_no_supera_la_ganancia _ _ _ h
  · exact Nat.zero_le _

/-! ### Reinversión en entidades de nueva o reciente creación (art. 38.2) -/

/-- [RIRPF 41.3] Plazo para reinvertir el importe obtenido en la transmisión de acciones o participaciones
de entidades de nueva o reciente creación: un año desde la transmisión. -/
def mesesParaReinvertirEnEntidadNueva : Nat := 12

/-- [LIRPF 38.2] Datos de la reinversión en acciones o participaciones de entidades de nueva o reciente
creación. -/
structure ReinversionEntidadNueva where
  /-- Ganancia patrimonial puesta de manifiesto en la transmisión. -/
  ganancia : Centimos
  /-- Importe total obtenido en la transmisión. -/
  importeTotalObtenido : Centimos
  /-- Importe reinvertido en la adquisición de acciones o participaciones de las citadas entidades. -/
  importeReinvertido : Centimos
  /-- Sobre las acciones o participaciones transmitidas se practicó la deducción del art. 68.1. -/
  deduccionDel681Practicada : Bool
  /-- Fecha de la transmisión. -/
  fechaDeLaTransmision : Fecha
  /-- Fecha de la reinversión. -/
  fechaDeLaReinversion : Fecha
  /-- [LIRPF 38.2.a)] Se adquirieron valores homogéneos en el año anterior o posterior a la transmisión. -/
  valoresHomogeneosAdquiridos : Bool := false
  /-- Valores homogéneos que, como consecuencia de esa adquisición, permanecen en el patrimonio. -/
  valoresQuePermanecen : Nat := 0
  /-- Valores transmitidos. -/
  valoresTransmitidos : Nat := 0
  /-- [LIRPF 38.2.b)] El adquirente es el cónyuge o una persona unida al contribuyente por parentesco en
  línea recta o colateral, por consanguinidad o afinidad, hasta el segundo grado incluido. -/
  adquirenteParienteHastaElSegundoGrado : Bool := false
  /-- [LIRPF 38.2.b)] El adquirente es una entidad respecto de la que se produce alguna de las
  circunstancias del art. 42 del Código de Comercio. -/
  adquirenteEntidadDelArt42DelCodigoDeComercio : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 38.2] [RIRPF 41.3] La reinversión debe efectuarse en el año siguiente a la transmisión. -/
def ReinversionEntidadNueva.cumpleElPlazo (r : ReinversionEntidadNueva) : Prop :=
  dentroDeMesesSiguientes r.fechaDeLaTransmision r.fechaDeLaReinversion
    mesesParaReinvertirEnEntidadNueva

instance (r : ReinversionEntidadNueva) : Decidable r.cumpleElPlazo :=
  inferInstanceAs (Decidable (dentroDeMesesSiguientes _ _ _))

/-- [LIRPF 38.2.b)] La transmisión a persona vinculada impide la exclusión: cónyuge, pariente hasta el
segundo grado o entidad con las circunstancias del art. 42 del Código de Comercio. -/
def ReinversionEntidadNueva.transmisionVinculada (r : ReinversionEntidadNueva) : Prop :=
  r.adquirenteParienteHastaElSegundoGrado = true ∨
    r.adquirenteEntidadDelArt42DelCodigoDeComercio = true

instance (r : ReinversionEntidadNueva) : Decidable r.transmisionVinculada :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LIRPF 38.2.a)] Ganancia afectada por la adquisición de valores homogéneos: la que corresponde a los
valores que, como consecuencia de esa adquisición, permanecen en el patrimonio del contribuyente. -/
def gananciaPorValoresQuePermanecen (ganancia valoresTransmitidos valoresQuePermanecen : Centimos) :
    Centimos :=
  if valoresTransmitidos = 0 then ganancia
  else ganancia * valoresQuePermanecen / valoresTransmitidos

/-- [LIRPF 38.2.a)] Ganancia que conserva el derecho a la exclusión cuando se han readquirido valores
homogéneos: la de los valores transmitidos que no permanecen en el patrimonio. -/
def ReinversionEntidadNueva.gananciaConDerechoAExclusion (r : ReinversionEntidadNueva) : Centimos :=
  if r.valoresHomogeneosAdquiridos = true then
    r.ganancia - gananciaPorValoresQuePermanecen r.ganancia r.valoresTransmitidos r.valoresQuePermanecen
  else r.ganancia

/-- [LIRPF 38.2.a)] La ganancia que conserva el derecho a la exclusión nunca supera la ganancia puesta de
manifiesto: la recompra solo puede restarla. -/
theorem ganancia_con_derecho_no_excede (r : ReinversionEntidadNueva) :
    r.gananciaConDerechoAExclusion ≤ r.ganancia := by
  unfold ReinversionEntidadNueva.gananciaConDerechoAExclusion
  split
  · exact Nat.sub_le _ _
  · exact Nat.le_refl _

/-- [LIRPF 38.2] Ganancia excluida de gravamen por reinversión en entidades de nueva o reciente creación:
exige la deducción del art. 68.1 sobre las participaciones transmitidas, la reinversión en plazo y que la
transmisión no se haya hecho a persona vinculada; si se readquirieron valores homogéneos, solo se excluye
la parte de los valores transmitidos que no permanecen en el patrimonio. -/
def ReinversionEntidadNueva.gananciaExcluida (r : ReinversionEntidadNueva) : Centimos :=
  if r.deduccionDel681Practicada = false then 0
  else if r.transmisionVinculada then 0
  else if ¬ r.cumpleElPlazo then 0
  else
    gananciaExcluidaProporcional r.gananciaConDerechoAExclusion r.importeTotalObtenido
      r.importeReinvertido

/-- Transmisión de participaciones de una entidad de nueva creación con la deducción del art. 68.1 ya
practicada: ganancia de 30.000 €, transmisión de 50.000 € y reinversión de 50.000 € ocho meses después. -/
def reinversionEnEntidadNueva : ReinversionEntidadNueva where
  ganancia := euros 30000
  importeTotalObtenido := euros 50000
  importeReinvertido := euros 50000
  deduccionDel681Practicada := true
  fechaDeLaTransmision := ⟨2020, 2, 10⟩
  fechaDeLaReinversion := ⟨2020, 10, 10⟩

example : reinversionEnEntidadNueva.gananciaExcluida = euros 30000 := by decide
/-- Sin la deducción del art. 68.1 no hay exclusión ([LIRPF 38.2]). -/
example : ({ reinversionEnEntidadNueva with deduccionDel681Practicada := false }).gananciaExcluida =
  0 := by decide
/-- Pasado el año, la reinversión no sirve ([RIRPF 41.3]). -/
example : ({ reinversionEnEntidadNueva with fechaDeLaReinversion := ⟨2021, 3, 10⟩ }).gananciaExcluida =
  0 := by decide
/-- La reinversión de solo 25.000 € excluye la mitad de la ganancia. -/
example : ({ reinversionEnEntidadNueva with importeReinvertido := euros 25000 }).gananciaExcluida =
  euros 15000 := by decide
/-- La venta al cónyuge queda fuera de la exclusión ([LIRPF 38.2.b]). -/
example : ({ reinversionEnEntidadNueva with adquirenteParienteHastaElSegundoGrado := true
    }).gananciaExcluida = 0 := by decide

/-- Recompra de la mitad de los valores transmitidos dentro del año siguiente. -/
def reinversionConRecompraParcial : ReinversionEntidadNueva where
  ganancia := euros 30000
  importeTotalObtenido := euros 50000
  importeReinvertido := euros 50000
  deduccionDel681Practicada := true
  fechaDeLaTransmision := ⟨2020, 2, 10⟩
  fechaDeLaReinversion := ⟨2020, 10, 10⟩
  valoresHomogeneosAdquiridos := true
  valoresQuePermanecen := 500
  valoresTransmitidos := 1000

/-- [LIRPF 38.2.a)] La recompra de valores homogéneos reduce la exclusión a la parte de los valores que no
permanecen en el patrimonio: 500 de 1.000 valores dejan exentos 15.000 € de los 30.000 € de ganancia. -/
example : reinversionConRecompraParcial.gananciaExcluida = euros 15000 := by decide
/-- Recomprar todos los valores transmitidos anula la exclusión: nada permanece transmitido. -/
example : ({ reinversionConRecompraParcial with valoresQuePermanecen := 1000 }).gananciaExcluida =
  0 := by decide

/-- [LIRPF 38.2] Sin la deducción del art. 68.1 practicada sobre las participaciones transmitidas no hay
ganancia excluida, tampoco si todo lo demás concurre. -/
theorem sin_deduccion_no_hay_exclusion (r : ReinversionEntidadNueva)
    (h : r.deduccionDel681Practicada = false) : r.gananciaExcluida = 0 := by
  unfold ReinversionEntidadNueva.gananciaExcluida
  simp only [h, ite_true]

/-- [LIRPF 38.2] La exclusión nunca supera la ganancia obtenida. -/
theorem entidad_nueva_excluida_no_supera_la_ganancia (r : ReinversionEntidadNueva)
    (h : r.importeReinvertido ≤ r.importeTotalObtenido) :
    r.gananciaExcluida ≤ r.ganancia := by
  unfold ReinversionEntidadNueva.gananciaExcluida
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.zero_le _
    · split
      · exact Nat.zero_le _
      · exact Nat.le_trans
          (excluida_no_supera_la_ganancia _ _ _ h)
          (ganancia_con_derecho_no_excede r)

/-! ### Reinversión en renta vitalicia asegurada (art. 38.3) -/

/-- [LIRPF 38.3] Cantidad máxima total que puede destinarse a constituir rentas vitalicias: 240.000 euros. -/
def limiteRentaVitalicia : Centimos := euros 240000

/-- [RIRPF 42.2] Plazo para constituir la renta vitalicia: seis meses desde la fecha de la transmisión. -/
def mesesParaConstituirLaRentaVitalicia : Nat := 6

/-- [RIRPF 42.4] Importe que se considera reinvertido en la renta vitalicia: el efectivamente destinado, con
el límite de la diferencia entre 240.000 euros y las reinversiones anteriores. -/
def importeConsideradoReinvertidoEnRentaVitalicia (importeReinvertido reinversionesAnteriores : Centimos) :
    Centimos :=
  minCentimos importeReinvertido (limiteRentaVitalicia - reinversionesAnteriores)

/-- [LIRPF 38.3] Datos de la reinversión en una renta vitalicia asegurada. -/
structure ReinversionRentaVitalicia where
  /-- Edad del contribuyente que transmite los elementos patrimoniales. -/
  edadDelContribuyente : Nat
  /-- Ganancia patrimonial puesta de manifiesto en la transmisión. -/
  ganancia : Centimos
  /-- Importe total obtenido en la transmisión. -/
  importeTotalObtenido : Centimos
  /-- Importe destinado a constituir la renta vitalicia. -/
  importeReinvertido : Centimos
  /-- Importe de las reinversiones anteriores en rentas vitalicias ([RIRPF 42.4]). -/
  reinversionesAnteriores : Centimos := 0
  /-- Fecha de la transmisión. -/
  fechaDeLaTransmision : Fecha
  /-- Fecha de constitución de la renta vitalicia. -/
  fechaDeConstitucion : Fecha
  /-- Importe de los derechos económicos de la renta vitalicia anticipados por el contribuyente. -/
  importeAnticipado : Centimos := 0
  deriving Repr, DecidableEq

/-- [RIRPF 42.2] La renta vitalicia debe constituirse en los seis meses siguientes a la transmisión. -/
def ReinversionRentaVitalicia.cumpleElPlazo (r : ReinversionRentaVitalicia) : Prop :=
  dentroDeMesesSiguientes r.fechaDeLaTransmision r.fechaDeConstitucion
    mesesParaConstituirLaRentaVitalicia

instance (r : ReinversionRentaVitalicia) : Decidable r.cumpleElPlazo :=
  inferInstanceAs (Decidable (dentroDeMesesSiguientes _ _ _))

/-- [LIRPF 38.3] La exclusión exige que el contribuyente sea mayor de 65 años y que constituya la renta
vitalicia en el plazo de seis meses. -/
def ReinversionRentaVitalicia.procedeLaExclusion (r : ReinversionRentaVitalicia) : Prop :=
  65 ≤ r.edadDelContribuyente ∧ r.cumpleElPlazo

instance (r : ReinversionRentaVitalicia) : Decidable r.procedeLaExclusion :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [RIRPF 42.4] Importe que se considera reinvertido, con el límite acumulado de 240.000 euros. -/
def ReinversionRentaVitalicia.importeConsideradoReinvertido (r : ReinversionRentaVitalicia) : Centimos :=
  importeConsideradoReinvertidoEnRentaVitalicia r.importeReinvertido r.reinversionesAnteriores

/-- [LIRPF 38.3] Ganancia excluida de gravamen por la reinversión en renta vitalicia asegurada: la parte
proporcional al importe considerado reinvertido. -/
def ReinversionRentaVitalicia.gananciaExcluida (r : ReinversionRentaVitalicia) : Centimos :=
  if r.procedeLaExclusion then
    gananciaExcluidaProporcional r.ganancia r.importeTotalObtenido r.importeConsideradoReinvertido
  else 0

/-- [LIRPF 38.3, párrafo 3] [RIRPF 42.5] Ganancia que vuelve a someterse a gravamen por la anticipación,
total o parcial, de los derechos económicos derivados de la renta vitalicia: la totalidad de la ganancia
excluida si la anticipación alcanza al importe considerado reinvertido y la parte proporcional al importe
anticipado en otro caso.
Interpretación: el precepto somete a gravamen «la ganancia patrimonial correspondiente» sin fijar la
proporción de la anticipación parcial; se toma la parte proporcional al importe anticipado, que es la única
que no grava más ganancia que la que la renta vitalicia aseguraba.
Caso: renta vitalicia de 150.000 € que excluyó 60.000 € de ganancia; anticipar 50.000 € somete a gravamen
20.000 € (60.000 × 50.000 / 150.000) y anticiparlos todos, 60.000 €.
Fuente: art. 38.3, párrafo 3, LIRPF y art. 42.5 del RD 439/2007 («la anticipación, total o parcial, de los
derechos económicos derivados de la renta vitalicia constituida, determinará el sometimiento a gravamen de
la ganancia patrimonial correspondiente»). -/
def ReinversionRentaVitalicia.gananciaSometidaPorAnticipacion (r : ReinversionRentaVitalicia) : Centimos :=
  if r.importeAnticipado = 0 then 0
  else if r.importeConsideradoReinvertido ≤ r.importeAnticipado then r.gananciaExcluida
  else r.gananciaExcluida * r.importeAnticipado / r.importeConsideradoReinvertido

/-- [LIRPF 38.3] Ganancia que queda finalmente excluida de gravamen: la excluida por la reinversión menos la
que vuelve a someterse a gravamen por la anticipación de los derechos económicos. -/
def ReinversionRentaVitalicia.gananciaExcluidaFinal (r : ReinversionRentaVitalicia) : Centimos :=
  r.gananciaExcluida - r.gananciaSometidaPorAnticipacion

/-- Reinversión en renta vitalicia de un contribuyente de 70 años que transmite por 150.000 € con una
ganancia de 60.000 € y destina todo el importe a la renta vitalicia en el plazo de seis meses. -/
def reinversionEnRentaVitalicia : ReinversionRentaVitalicia where
  edadDelContribuyente := 70
  ganancia := euros 60000
  importeTotalObtenido := euros 150000
  importeReinvertido := euros 150000
  fechaDeLaTransmision := ⟨2020, 5, 10⟩
  fechaDeConstitucion := ⟨2020, 10, 10⟩

example : reinversionEnRentaVitalicia.gananciaExcluidaFinal = euros 60000 := by decide
/-- La reinversión a los siete meses incumple el plazo de seis meses del art. 42.2 RIRPF. -/
example : ({ reinversionEnRentaVitalicia with fechaDeConstitucion := ⟨2020, 12, 11⟩ }).gananciaExcluida =
  0 := by decide
/-- A los 64 años no hay exclusión, aunque se constituya en plazo. -/
example : ({ reinversionEnRentaVitalicia with edadDelContribuyente := 64 }).gananciaExcluida = 0 := by
  decide
/-- Con 65 años recién cumplidos sí la hay. -/
example : ({ reinversionEnRentaVitalicia with edadDelContribuyente := 65 }).gananciaExcluida =
  euros 60000 := by decide
/-- Con reinversiones anteriores de 150.000 € solo se consideran reinvertidos 90.000 € y la exclusión baja a
36.000 € ([RIRPF 42.4]). -/
example : ({ reinversionEnRentaVitalicia with reinversionesAnteriores := euros 150000
    }).gananciaExcluida = euros 36000 := by decide
/-- Agotado el límite de 240.000 € no queda nada por excluir. -/
example : ({ reinversionEnRentaVitalicia with reinversionesAnteriores := euros 240000
    }).gananciaExcluida = 0 := by decide

/-- [LIRPF 38.3] Anticipar 50.000 € de los 150.000 € de la renta vitalicia somete a gravamen la tercera
parte de la ganancia excluida: 20.000 € de 60.000 €. -/
example : ({ reinversionEnRentaVitalicia with importeAnticipado := euros 50000 }).gananciaExcluidaFinal =
  euros 40000 := by decide
/-- La anticipación total somete a gravamen toda la ganancia antes excluida. -/
example : ({ reinversionEnRentaVitalicia with importeAnticipado := euros 150000
    }).gananciaExcluidaFinal = 0 := by decide
/-- Una anticipación que supera el importe reinvertido grava la ganancia excluida y no más. -/
example : ({ reinversionEnRentaVitalicia with importeAnticipado := euros 200000
    }).gananciaSometidaPorAnticipacion = euros 60000 := by decide

/-- [LIRPF 38.3] Sin anticipación de los derechos económicos se conserva íntegra la ganancia excluida: la
anticipación es la única causa de sometimiento a gravamen posterior. -/
theorem renta_vitalicia_excluye_sin_anticipacion (r : ReinversionRentaVitalicia)
    (h0 : r.importeAnticipado = 0) :
    r.gananciaExcluidaFinal = r.gananciaExcluida := by
  unfold ReinversionRentaVitalicia.gananciaExcluidaFinal
    ReinversionRentaVitalicia.gananciaSometidaPorAnticipacion
  rw [h0]
  simp only [ite_true]
  exact Nat.sub_zero _

/-- [LIRPF 38.3] La anticipación total de los derechos económicos deja la ganancia excluida íntegramente
sometida a gravamen. -/
theorem anticipacion_total_somete_toda_la_ganancia (r : ReinversionRentaVitalicia)
    (hpos : r.importeAnticipado ≠ 0) (h : r.importeConsideradoReinvertido ≤ r.importeAnticipado) :
    r.gananciaSometidaPorAnticipacion = r.gananciaExcluida := by
  unfold ReinversionRentaVitalicia.gananciaSometidaPorAnticipacion
  split
  · rename_i hz
    exact absurd hz hpos
  · rfl

/-- [RIRPF 42.4] Reparto del límite acumulado: de la reinversión solo se computa lo que quepa en la
diferencia entre 240.000 euros y las reinversiones anteriores. -/
theorem limite_acumulado_se_reparte (importeReinvertido reinversionesAnteriores : Centimos) :
    importeConsideradoReinvertidoEnRentaVitalicia importeReinvertido reinversionesAnteriores =
      minCentimos importeReinvertido (limiteRentaVitalicia - reinversionesAnteriores) := rfl

/-- [RIRPF 42.4] Agotado el límite acumulado de 240.000 euros no queda importe que se considere reinvertido. -/
theorem limite_acumulado_agotado (r : ReinversionRentaVitalicia)
    (h : limiteRentaVitalicia ≤ r.reinversionesAnteriores) :
    r.importeConsideradoReinvertido = 0 := by
  unfold ReinversionRentaVitalicia.importeConsideradoReinvertido
    importeConsideradoReinvertidoEnRentaVitalicia
  rw [Nat.sub_eq_zero_of_le h]
  exact minCentimos_es_derecha _ _ (Nat.zero_le _)

/-- [RIRPF 42.4] Sin margen bajo el límite acumulado no hay ganancia que excluir, sea cual sea la ganancia
obtenida. -/
theorem sin_margen_no_hay_exclusion (r : ReinversionRentaVitalicia)
    (h : r.importeConsideradoReinvertido = 0) (ht : r.importeTotalObtenido ≠ 0) :
    r.gananciaExcluida = 0 := by
  unfold ReinversionRentaVitalicia.gananciaExcluida
  split
  · show gananciaExcluidaProporcional r.ganancia r.importeTotalObtenido
        r.importeConsideradoReinvertido = 0
    rw [h]
    unfold gananciaExcluidaProporcional
    split
    · rename_i hle
      exact absurd (Nat.le_antisymm hle (Nat.zero_le _)) ht
    · rw [Nat.mul_zero]
      exact Nat.zero_div _
  · rfl

/-! ## Ganancias patrimoniales no justificadas (art. 39) -/

/-- [LIRPF 39] Base en la que se integra una ganancia patrimonial. -/
inductive BaseDeIntegracion where
  /-- Base liquidable general. -/
  | general
  /-- Base liquidable del ahorro. -/
  | ahorro
  deriving Repr, DecidableEq

/-- [LIRPF 39] Datos de una ganancia patrimonial no justificada. -/
structure GananciaNoJustificada where
  /-- Valor de los bienes o derechos cuya tenencia, declaración o adquisición no se corresponde con la renta
  o el patrimonio declarados por el contribuyente. -/
  valorDeLosBienes : Centimos
  /-- Período impositivo respecto del que se descubre la ganancia. -/
  periodoEnQueSeDescubre : Nat
  /-- La tenencia, declaración o adquisición no se corresponde con la renta o el patrimonio declarados. -/
  noSeCorrespondeConLoDeclarado : Bool := true
  /-- La ganancia consiste en la inclusión de deudas inexistentes en una declaración por este impuesto o por
  el Impuesto sobre el Patrimonio, o en su registro en los libros o registros oficiales. -/
  deudaInexistente : Bool := false
  /-- El contribuyente prueba suficientemente que ha sido titular de los bienes o derechos desde una fecha
  anterior a la del período de prescripción. -/
  pruebaDeTitularidadAnteriorALaPrescripcion : Bool := false
  /-- Período más antiguo no prescrito, para la lectura alternativa de la integración temporal. -/
  periodoMasAntiguoNoPrescrito : Nat := 0
  deriving Repr, DecidableEq

/-- [LIRPF 39] Hay ganancia patrimonial no justificada cuando los bienes o derechos no se corresponden con la
renta o el patrimonio declarados, o se incluyen deudas inexistentes, y el contribuyente no prueba la
titularidad anterior al período de prescripción. -/
def GananciaNoJustificada.hayGananciaNoJustificada (g : GananciaNoJustificada) : Prop :=
  (g.noSeCorrespondeConLoDeclarado = true ∨ g.deudaInexistente = true) ∧
    g.pruebaDeTitularidadAnteriorALaPrescripcion = false

instance (g : GananciaNoJustificada) : Decidable g.hayGananciaNoJustificada :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIRPF 39, párrafo 2] Las ganancias patrimoniales no justificadas se integran en la base liquidable
**general**, y no en la del ahorro, del período que corresponda. -/
def GananciaNoJustificada.baseDeIntegracion (_ : GananciaNoJustificada) : BaseDeIntegracion := .general

/-- [LIRPF 39, párrafo 2] Período impositivo en el que se integra la ganancia: el de su descubrimiento, salvo
la lectura que la lleva al período más antiguo no prescrito (`Criterios`). -/
def GananciaNoJustificada.periodoDeIntegracion (g : GananciaNoJustificada) (c : Criterios := {}) : Nat :=
  if c.integrarNoJustificadasEnElPeriodoMasAntiguoNoPrescrito then g.periodoMasAntiguoNoPrescrito
  else g.periodoEnQueSeDescubre

/-- [LIRPF 39] Importe que se integra en la base liquidable: el valor de los bienes o derechos cuando hay
ganancia no justificada y nada cuando el contribuyente prueba la titularidad anterior. -/
def GananciaNoJustificada.importeIntegrable (g : GananciaNoJustificada) : Centimos :=
  if g.hayGananciaNoJustificada then g.valorDeLosBienes else 0

/-- Bienes por 100.000 € que el contribuyente posee sin renta declarada que los justifique, descubiertos en
el período 2026. -/
def bienesNoJustificados : GananciaNoJustificada where
  valorDeLosBienes := euros 100000
  periodoEnQueSeDescubre := 2026
  periodoMasAntiguoNoPrescrito := 2019

example : bienesNoJustificados.importeIntegrable = euros 100000 := by decide
example : bienesNoJustificados.baseDeIntegracion = .general := by decide
example : bienesNoJustificados.periodoDeIntegracion = 2026 := by decide
/-- Con la lectura del período más antiguo no prescrito la integración se retrotrae a 2019. -/
example : bienesNoJustificados.periodoDeIntegracion
    { integrarNoJustificadasEnElPeriodoMasAntiguoNoPrescrito := true } = 2019 := by decide
/-- La prueba de la titularidad anterior al período de prescripción deja la ganancia sin integrar nada. -/
example : ({ bienesNoJustificados with pruebaDeTitularidadAnteriorALaPrescripcion := true
    }).importeIntegrable = 0 := by decide
/-- La inclusión de una deuda inexistente en el Impuesto sobre el Patrimonio es ganancia no justificada. -/
example : ({ bienesNoJustificados with deudaInexistente := true }).importeIntegrable = euros 100000 :=
  by decide

/-- [LIRPF 39, párrafo 2] La ganancia no justificada nunca se integra en la base liquidable del ahorro. -/
theorem siempre_en_la_base_general (g : GananciaNoJustificada) :
    g.baseDeIntegracion ≠ .ahorro := by
  intro h
  exact BaseDeIntegracion.noConfusion h

/-- [LIRPF 39, párrafo 2] La prueba de la titularidad anterior al período de prescripción excluye la ganancia
no justificada. -/
theorem prueba_de_titularidad_excluye_la_ganancia (g : GananciaNoJustificada)
    (h : g.pruebaDeTitularidadAnteriorALaPrescripcion = true) :
    ¬ g.hayGananciaNoJustificada := by
  intro hg
  exact Bool.false_eq_true.mp (hg.2.symm.trans h)

/-- [LIRPF 39, párrafo 2] Sin prueba de la titularidad anterior, el importe que se integra es el valor de los
bienes o derechos descubiertos. -/
theorem sin_prueba_se_integra_el_valor (g : GananciaNoJustificada) (h : g.hayGananciaNoJustificada) :
    g.importeIntegrable = g.valorDeLosBienes := by
  unfold GananciaNoJustificada.importeIntegrable
  simp only [h, ite_true]

/-- [LIRPF 39, párrafo 2] Con la lectura literal la ganancia se integra en el período en que se descubre. -/
theorem integracion_en_el_periodo_del_descubrimiento (g : GananciaNoJustificada) :
    g.periodoDeIntegracion = g.periodoEnQueSeDescubre := by
  unfold GananciaNoJustificada.periodoDeIntegracion
  rfl

/-- [LIRPF 39, párrafo 2] Con la lectura del período más antiguo no prescrito la integración se retrotrae a
ese período. -/
theorem integracion_en_el_periodo_mas_antiguo (g : GananciaNoJustificada) :
    g.periodoDeIntegracion { integrarNoJustificadasEnElPeriodoMasAntiguoNoPrescrito := true } =
      g.periodoMasAntiguoNoPrescrito := by
  unfold GananciaNoJustificada.periodoDeIntegracion
  rfl
