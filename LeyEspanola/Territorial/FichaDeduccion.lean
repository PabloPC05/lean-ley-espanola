import LeyEspanola.Territorial.DeduccionesAutonomicasVocabulario

/-!
# Ficha de deducción autonómica: la plantilla que rellena el pipeline

El art. 46.1.c) de la Ley 22/2009 deja a cada comunidad autónoma de régimen común las deducciones en
la cuota íntegra autonómica del IRPF y sus límites. La mayoría de esas deducciones tienen la misma
forma: una **cuantía** (un porcentaje de un gasto con base máxima y topes, un importe fijo por hijo o
por persona, un porcentaje que depende de la renta, o el tipo medio de gravamen aplicado a una ayuda),
a veces un **tope en porcentaje de la cuota íntegra autonómica**, un **límite de renta** para tener
derecho («siempre que la base imponible total no supere…»), que en algunas deducciones no quita el
derecho sino que lo reduce a un porcentaje, y, a veces, un **prorrateo por partes iguales** entre los
dos contribuyentes con derecho.

Este módulo da esa forma como datos (`Ficha`) y un único evaluador (`Ficha.importe`). El pipeline de
`pipeline/` extrae una ficha por deducción a partir del texto oficial, comprueba que cada cifra está
literalmente en el texto y genera el módulo de la comunidad con una `def` por deducción, sin escribir
aritmética nueva. Lo que no cabe en la plantilla no se fuerza: el pipeline lo manda a formalización a
mano.

Formalizado:

* la **situación** que se evalúa (`Situacion`): gasto acreditado, unidades (hijos, personas), modalidad
  de tributación, la magnitud de renta que fija el límite, los requisitos cualitativos ya comprobados
  y si la deducción la comparten dos contribuyentes;
* el **límite de renta** (`LimiteDeRenta`, `LimiteDeRenta.cumple`), con umbral individual y conjunto y
  la distinción entre «no supere» (umbral incluido) e «inferior a» (umbral excluido), y la renta
  mínima del tramo (`LimiteDeRenta.alcanzaElMinimo`) para las cuantías que cambian con la renta;
* la **cuantía** (`Cuantia`): porcentual sobre `DeduccionPorcentual`, fija por unidad con tope,
  escalonada por renta sobre `TramoPorBaseImponible`, y el tipo medio de gravamen sobre un importe;
* la **ficha** (`Ficha`), el derecho a la deducción (`Ficha.TieneDerecho`, decidible) y su importe
  (`Ficha.importe`), en este orden: cuantía, tope sobre la cuota íntegra autonómica, límite de renta
  (que anula o reduce) y prorrateo por mitad de `repartoPorMitad`.

Simplificaciones:

* El tope en porcentaje de la cuota se aplica antes que la reducción por superar el límite de renta y
  antes del prorrateo. Ninguna de las deducciones que usan la plantilla combina esas reglas, y si una
  lo hiciera el pipeline la manda a formalización a mano.
  Caso: el 25 % de 2.000 € donados con el límite del 15 % de una cuota de 3.000 € da 450 €, sin
  límite de renta ni prorrateo que cambien el orden.
  Fuente: [Illes Balears 5.1].
* Los requisitos que no son cifras (convivencia, inscripción, justificación documental, destino del
  gasto) entran como un solo booleano ya comprobado, `Situacion.requisitos`. Cada ficha generada los
  enumera en su docstring para que se sepa qué se da por acreditado.
  Caso: la deducción balear por aprendizaje de idiomas exige que el hijo dé derecho al mínimo por
  descendientes y factura; el modelo no lo comprueba y, con `requisitos := false`, da 0 €.
  Fuente: [Illes Balears 4bis.2] y [Illes Balears 4bis.3].
* Cuando la norma fija un solo límite de renta o un solo tope y no dice nada de la tributación
  conjunta, la ficha lo deja en el campo individual y la conjunta usa ese mismo valor, como
  `DeduccionPorcentual.topeDeLaDeclaracion`.
  Caso: una deducción con «base imponible inferior a 30.000 euros» sin cifra para la conjunta niega
  la deducción a un matrimonio con 31.000 € en conjunta.
  Fuente: [Ley22/2009 46.1.c)], que deja a la comunidad las reglas especiales de la conjunta.

No formalizado:

* el orden de aplicación entre deducciones y el límite conjunto en la cuota: los aplica el módulo de
  integración de cada comunidad con `limitadaALaCuota`.
-/

namespace LeyEspanola.Territorial.FichaDeduccion

open LeyEspanola.IRPF
open LeyEspanola.Territorial.DeduccionesAutonomicasVocabulario
open LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA (eurosConCentimos minCentimos_le_derecha)

/-! ## Situación del contribuyente -/

/-- [Ley22/2009 46.1.c)] Datos del contribuyente que necesita cualquier ficha. Los campos que una
deducción no usa se quedan en su valor por defecto. -/
structure Situacion where
  /-- Gasto o inversión acreditada en el ejercicio, en céntimos. -/
  gasto : Centimos := 0
  /-- Unidades que multiplican la cuantía o el tope: hijos, descendientes, personas. -/
  unidades : Nat := 1
  /-- ¿Tributación conjunta? -/
  conjunta : Bool := false
  /-- Magnitud de renta que la norma compara con su límite (normalmente la base imponible total). -/
  baseImponible : Centimos := 0
  /-- ¿Se cumplen los requisitos que no son cifras? Ver el docstring de cada ficha. -/
  requisitos : Bool := true
  /-- ¿Tienen derecho a la misma deducción dos contribuyentes que la prorratean? -/
  compartida : Bool := false
  /-- Cuota íntegra autonómica, para las deducciones con tope en porcentaje de la cuota. -/
  cuotaIntegraAutonomica : Centimos := 0
  /-- Tipo medio de gravamen que corresponde al contribuyente, en puntos básicos, para las
  deducciones que lo aplican a un importe (art. 74 LIRPF lo define; aquí es un dato). -/
  tipoMedioPB : PuntosBasicos := 0
  deriving Repr, DecidableEq

/-! ## Límite de renta -/

/-- [Ley22/2009 46.1.c)] Límite de renta para tener derecho a la deducción. `none` = sin límite. -/
structure LimiteDeRenta where
  /-- Umbral en tributación individual, en céntimos. -/
  individual : Option Centimos := none
  /-- Umbral en tributación conjunta; `none` = rige el individual. -/
  conjunta : Option Centimos := none
  /-- `true` («no supere», «igual o inferior»): la renta igual al umbral tiene derecho; `false`
  («inferior a»): no lo tiene. -/
  incluyeElUmbral : Bool := true
  /-- Porcentaje de la deducción que conserva quien supera el límite, en puntos básicos; `none` =
  quien lo supera no tiene derecho. -/
  porcentajeSiSupera : Option PuntosBasicos := none
  /-- Renta mínima para esta cuantía, cuando la norma da cuantías distintas por tramos de renta
  («300 euros, siempre que la base … sea mayor o igual de 22.000,01 euros»); `none` = sin mínimo.
  Rige en las dos modalidades de tributación. -/
  desde : Option Centimos := none
  /-- `true`: la renta igual a `desde` está en el tramo («mayor o igual»); `false`: no lo está
  («superior a»). -/
  desdeIncluido : Bool := true
  deriving Repr, DecidableEq

/-- Umbral que corresponde a la modalidad de tributación. -/
def LimiteDeRenta.umbral (l : LimiteDeRenta) (conjunta : Bool) : Option Centimos :=
  if conjunta then
    match l.conjunta with
    | some c => some c
    | none => l.individual
  else l.individual

/-- ¿Está la renta dentro del límite superior? -/
def LimiteDeRenta.cumple (l : LimiteDeRenta) (base : Centimos) (conjunta : Bool) : Bool :=
  match l.umbral conjunta with
  | none => true
  | some u => if l.incluyeElUmbral then decide (base ≤ u) else decide (base < u)

/-- ¿Alcanza la renta el mínimo del tramo? Sin mínimo, siempre. -/
def LimiteDeRenta.alcanzaElMinimo (l : LimiteDeRenta) (base : Centimos) : Bool :=
  match l.desde with
  | none => true
  | some d => if l.desdeIncluido then decide (d ≤ base) else decide (d < base)

/-- Quien cumple el límite con más renta lo cumple también con menos. -/
theorem LimiteDeRenta.cumple_antitono (l : LimiteDeRenta) (conjunta : Bool) {b b' : Centimos}
    (hb : b ≤ b') (h : l.cumple b' conjunta = true) : l.cumple b conjunta = true := by
  unfold LimiteDeRenta.cumple at h ⊢
  revert h
  cases l.umbral conjunta with
  | none => intro _; rfl
  | some u => cases l.incluyeElUmbral <;> intro h <;> simp at h ⊢ <;>
    first | exact Nat.lt_of_le_of_lt hb h | exact Nat.le_trans hb h

/-- Con umbral excluido, la renta igual al umbral no tiene derecho. -/
theorem LimiteDeRenta.cumple_umbralExcluido (u : Centimos) :
    ({ individual := some u, incluyeElUmbral := false } : LimiteDeRenta).cumple u false = false := by
  simp [LimiteDeRenta.cumple, LimiteDeRenta.umbral]

/-- Con umbral incluido, la renta igual al umbral tiene derecho. -/
theorem LimiteDeRenta.cumple_umbralIncluido (u : Centimos) :
    ({ individual := some u } : LimiteDeRenta).cumple u false = true := by
  simp [LimiteDeRenta.cumple, LimiteDeRenta.umbral]

/-! ## Cuantía -/

/-- [Ley22/2009 46.1.c)] Cómo se calcula el importe antes de límites de renta y prorrateos. -/
inductive Cuantia where
  /-- Porcentaje de un gasto, con base máxima y topes (`DeduccionPorcentual`). -/
  | porcentual (d : DeduccionPorcentual)
  /-- Importe fijo por unidad (por hijo, por persona), con tope opcional de la deducción. -/
  | fija (porUnidad : Centimos) (tope : Option Centimos)
  /-- Porcentaje escalonado por renta sobre el gasto, con base máxima y tope opcionales. -/
  | escala (tramos : List TramoPorBaseImponible) (baseMaxima : Option Centimos)
      (tope : Option Centimos)
  /-- El tipo medio de gravamen del contribuyente aplicado al importe (`Situacion.gasto`), con tope
  opcional: la deducción que neutraliza una ayuda integrada en la base. -/
  | tipoMedio (tope : Option Centimos)
  deriving Repr

/-- Importe de la cuantía para una situación. -/
def Cuantia.bruta : Cuantia → Situacion → Centimos
  | .porcentual d, s => d.importe s.gasto s.unidades s.conjunta
  | .fija u t, s => limitarBase (u * s.unidades) t
  | .escala ts bm t, s =>
      limitarBase (importeDeLaEscala ts (limitarBase s.gasto bm) s.baseImponible) t
  | .tipoMedio t, s => limitarBase (aplicarPB s.gasto s.tipoMedioPB) t

/-! ## Ficha -/

/-- [Ley22/2009 46.1.c)] Una deducción autonómica que cabe en la plantilla. -/
structure Ficha where
  /-- Cuantía de la deducción. -/
  cuantia : Cuantia
  /-- Tope de la deducción en porcentaje de la cuota íntegra autonómica, en puntos básicos. -/
  topeCuota : Option PuntosBasicos := none
  /-- Límite de renta para tener derecho. -/
  limite : LimiteDeRenta := {}
  /-- ¿Se prorratea por partes iguales cuando dos contribuyentes tienen derecho? -/
  seProrratea : Bool := false
  deriving Repr

/-- ¿Tiene derecho el contribuyente? Requisitos cualitativos acreditados y renta dentro del límite,
o fuera de él cuando la norma conserva un porcentaje a quien lo supera. -/
def Ficha.tieneDerecho (f : Ficha) (s : Situacion) : Bool :=
  s.requisitos && f.limite.alcanzaElMinimo s.baseImponible &&
    (f.limite.cumple s.baseImponible s.conjunta || f.limite.porcentajeSiSupera.isSome)

/-- Predicado del derecho a la deducción, con la lectura de `Ficha.tieneDerecho`. -/
def Ficha.TieneDerecho (f : Ficha) (s : Situacion) : Prop :=
  f.tieneDerecho s = true

instance Ficha.instDecidableTieneDerecho (f : Ficha) (s : Situacion) :
    Decidable (f.TieneDerecho s) :=
  inferInstanceAs (Decidable (f.tieneDerecho s = true))

/-- La cuantía con el tope en porcentaje de la cuota íntegra autonómica, si la norma lo fija. -/
def Ficha.conTopeDeCuota (f : Ficha) (s : Situacion) : Centimos :=
  limitarBase (f.cuantia.bruta s) (f.topeCuota.map (aplicarPB s.cuotaIntegraAutonomica))

/-- La deducción antes del prorrateo: entera dentro del límite de renta, reducida al porcentaje que
conserva quien lo supera, o cero. -/
def Ficha.antesDelReparto (f : Ficha) (s : Situacion) : Centimos :=
  if f.limite.cumple s.baseImponible s.conjunta then f.conTopeDeCuota s
  else match f.limite.porcentajeSiSupera with
    | some pb => aplicarPB (f.conTopeDeCuota s) pb
    | none => 0

/-- Importe de la deducción: cero sin los requisitos; si no, la deducción antes del reparto, partida
por la mitad cuando se prorratea entre dos contribuyentes. -/
def Ficha.importe (f : Ficha) (s : Situacion) : Centimos :=
  if s.requisitos && f.limite.alcanzaElMinimo s.baseImponible then
    if f.seProrratea && s.compartida then repartoPorMitad (f.antesDelReparto s)
    else f.antesDelReparto s
  else 0

/-- Con requisitos sin acreditar, la deducción es cero aunque la renta esté dentro del límite. -/
theorem Ficha.importe_sinRequisitos (f : Ficha) (s : Situacion) (h : s.requisitos = false) :
    f.importe s = 0 := by
  simp [Ficha.importe, h]

/-- Fuera del límite de renta, y sin porcentaje que se conserve, la deducción es cero. -/
theorem Ficha.importe_fueraDelLimite (f : Ficha) (s : Situacion)
    (h : f.limite.cumple s.baseImponible s.conjunta = false)
    (hp : f.limite.porcentajeSiSupera = none) : f.importe s = 0 := by
  simp [Ficha.importe, Ficha.antesDelReparto, h, hp, repartoPorMitad]

/-- Por debajo de la renta mínima del tramo, la deducción es cero. -/
theorem Ficha.importe_bajoElMinimo (f : Ficha) (s : Situacion)
    (h : f.limite.alcanzaElMinimo s.baseImponible = false) : f.importe s = 0 := by
  simp [Ficha.importe, h]

/-- Sin derecho no hay deducción. -/
theorem Ficha.importe_sinDerecho (f : Ficha) (s : Situacion) (h : ¬ f.TieneDerecho s) :
    f.importe s = 0 := by
  simp only [Ficha.TieneDerecho, Ficha.tieneDerecho, Bool.and_eq_true, Bool.or_eq_true,
    not_and, not_or] at h
  cases hr : s.requisitos
  · exact f.importe_sinRequisitos s hr
  · cases hm : f.limite.alcanzaElMinimo s.baseImponible
    · exact f.importe_bajoElMinimo s hm
    · have ⟨h1, h2⟩ := h ⟨hr, hm⟩
      apply f.importe_fueraDelLimite s (by simpa using h1)
      cases hp : f.limite.porcentajeSiSupera <;> simp_all

/-- La deducción nunca supera la cuantía con el tope de cuota cuando quien supera el límite pierde
el derecho: el límite y el prorrateo solo la reducen. -/
theorem Ficha.importe_le_conTope (f : Ficha) (s : Situacion)
    (hp : f.limite.porcentajeSiSupera = none) : f.importe s ≤ f.conTopeDeCuota s := by
  have ha : f.antesDelReparto s ≤ f.conTopeDeCuota s := by
    unfold Ficha.antesDelReparto
    split
    · exact Nat.le_refl _
    · rw [hp]; exact Nat.zero_le _
  unfold Ficha.importe
  split
  · split
    · exact Nat.le_trans (repartoPorMitad_le _) ha
    · exact ha
  · exact Nat.zero_le _

/-- El tope en porcentaje de la cuota se respeta. -/
theorem Ficha.conTopeDeCuota_le (f : Ficha) (s : Situacion) (pb : PuntosBasicos)
    (h : f.topeCuota = some pb) :
    f.conTopeDeCuota s ≤ aplicarPB s.cuotaIntegraAutonomica pb := by
  simp only [Ficha.conTopeDeCuota, h, Option.map_some, limitarBase]
  exact minCentimos_le_derecha _ _

/-! ## Comprobaciones -/

/-- Ficha de prueba: 15 % con tope de 110 € por hijo y base imponible que no supere 33.000 €
individual o 52.800 € conjunta, prorrateada entre progenitores. -/
private def prueba : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, topePorUnidad := some (euros 110) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
    seProrratea := true }

example : prueba.importe { gasto := euros 400, baseImponible := euros 20000 } = euros 60 := by decide
example : prueba.importe { gasto := euros 1000, unidades := 2, baseImponible := euros 20000 }
    = euros 150 := by decide
example : prueba.importe { gasto := euros 1000, unidades := 1, baseImponible := euros 20000 }
    = euros 110 := by decide
example : prueba.importe { gasto := euros 400, baseImponible := euros 33000 } = euros 60 := by decide
example : prueba.importe { gasto := euros 400, baseImponible := eurosConCentimos 33000 1 } = 0 := by
  decide
example : prueba.importe { gasto := euros 400, conjunta := true, baseImponible := euros 52800 }
    = euros 60 := by decide
example : prueba.importe { gasto := euros 400, baseImponible := euros 20000, compartida := true }
    = euros 30 := by decide
example : prueba.importe { gasto := euros 400, baseImponible := euros 20000, requisitos := false }
    = 0 := by decide
example : Ficha.TieneDerecho prueba { baseImponible := euros 33000 } := by decide
example : ¬ Ficha.TieneDerecho prueba { baseImponible := euros 33001 } := by decide

/-- Ficha fija de prueba: 100 € por hijo con tope de 250 €. -/
private def pruebaFija : Ficha := { cuantia := .fija (euros 100) (some (euros 250)) }

example : pruebaFija.importe { unidades := 2 } = euros 200 := by decide
example : pruebaFija.importe { unidades := 3 } = euros 250 := by decide

/-- Ficha de prueba con tope de cuota: 25 % de las donaciones hasta el 15 % de la cuota. -/
private def pruebaCuota : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2500 }, topeCuota := some 1500 }

example : pruebaCuota.importe { gasto := euros 2000, cuotaIntegraAutonomica := euros 3000 }
    = euros 450 := by decide
example : pruebaCuota.importe { gasto := euros 1000, cuotaIntegraAutonomica := euros 3000 }
    = euros 250 := by decide

/-- Ficha de prueba que conserva el 50 % por encima del límite de renta. -/
private def pruebaReduce : Ficha :=
  { cuantia := .fija (euros 900) none
    limite := { individual := some (euros 52800), porcentajeSiSupera := some 5000 } }

example : pruebaReduce.importe { baseImponible := euros 52800 } = euros 900 := by decide
example : pruebaReduce.importe { baseImponible := euros 60000 } = euros 450 := by decide
example : Ficha.TieneDerecho pruebaReduce { baseImponible := euros 60000 } := by decide

/-- Ficha de prueba con el tipo medio: 2.000 € de ayuda a un tipo medio del 12,34 %. -/
example : ({ cuantia := .tipoMedio none } : Ficha).importe
    { gasto := euros 2000, tipoMedioPB := 1234 } = euros 246 + 80 := by decide

/-- Ficha de prueba con tramo de renta: 300 € si la base es mayor o igual de 22.000,01 €. -/
private def pruebaTramo : Ficha :=
  { cuantia := .fija (euros 300) none, limite := { desde := some (eurosConCentimos 22000 1) } }

example : pruebaTramo.importe { baseImponible := euros 22000 } = 0 := by decide
example : pruebaTramo.importe { baseImponible := eurosConCentimos 22000 1 } = euros 300 := by decide

end LeyEspanola.Territorial.FichaDeduccion
