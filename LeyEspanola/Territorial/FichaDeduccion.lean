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
* las **condiciones con cifra** que definen el colectivo (`Condicion`, `Condicion.cumple`): edad,
  grado de discapacidad, hijos, habitantes del municipio y los títulos de familia numerosa o
  monoparental, agrupadas en conjunción de disyunciones («menor de 30 años, o discapacidad igual o
  superior al 33 %, o familia numerosa»);
* los **incrementos** de la cuantía bajo condición (`Incremento`): «se duplicará», «se incrementará
  en un 20 %»;
* la **ficha** (`Ficha`), el derecho a la deducción (`Ficha.TieneDerecho`, decidible) y su importe
  (`Ficha.importe`), en este orden: condiciones y requisitos, cuantía, incrementos, tope sobre la
  cuota íntegra autonómica, límite de renta (que anula o reduce) y prorrateo por mitad de
  `repartoPorMitad`.

Simplificaciones:

* El tope en porcentaje de la cuota se aplica antes que la reducción por superar el límite de renta y
  antes del prorrateo. Ninguna de las deducciones que usan la plantilla combina esas reglas, y si una
  lo hiciera el pipeline la manda a formalización a mano.
  Caso: el 25 % de 2.000 € donados con el límite del 15 % de una cuota de 3.000 € da 450 €, sin
  límite de renta ni prorrateo que cambien el orden.
  Fuente: [Illes Balears 5.1].
* Los requisitos que no son cifras ni títulos familiares (convivencia, inscripción, justificación
  documental, destino del gasto) entran como un solo booleano ya comprobado, `Situacion.requisitos`.
  Cada ficha generada los enumera en su docstring para que se sepa qué se da por acreditado. Los que
  tienen cifra (edad, discapacidad, hijos, habitantes) son `Condicion`es y los comprueba el kernel.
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
  /-- Número de contribuyentes con derecho entre los que se prorratea por partes iguales
  (1 = sin reparto; si es > 1 prevalece sobre `compartida`, permitiendo prorrateos entre 2, 3 o más
  cotitulares). -/
  cotitulares : Nat := 1
  /-- Cuota íntegra autonómica, para las deducciones con tope en porcentaje de la cuota. -/
  cuotaIntegraAutonomica : Centimos := 0
  /-- Tipo medio de gravamen que corresponde al contribuyente, en puntos básicos, para las
  deducciones que lo aplican a un importe (art. 74 LIRPF lo define; aquí es un dato). -/
  tipoMedioPB : PuntosBasicos := 0
  /-- Edad, en años cumplidos, de la persona que la deducción mira (ver el docstring de la ficha). -/
  edad : Nat := 40
  /-- Grado de discapacidad reconocido, en %, de la persona que la deducción mira. -/
  gradoDiscapacidad : Nat := 0
  /-- Número de hijos que la norma cuenta para el colectivo. -/
  hijos : Nat := 0
  /-- Habitantes del municipio de residencia. -/
  habitantesMunicipio : Nat := 100000
  /-- ¿Tiene título de familia numerosa? -/
  familiaNumerosa : Bool := false
  /-- ¿Es la familia numerosa de categoría especial? -/
  familiaNumerosaEspecial : Bool := false
  /-- ¿Es familia monoparental en el sentido de la norma? -/
  monoparental : Bool := false
  deriving Repr, DecidableEq

/-! ## Condiciones con cifra -/

/-- Datos con los que las normas definen colectivos. Los de sí o no valen 1 o 0. -/
inductive Dato where
  | edad
  | gradoDiscapacidad
  | hijos
  | habitantesMunicipio
  | familiaNumerosa
  | familiaNumerosaEspecial
  | monoparental
  deriving Repr, DecidableEq

/-- Valor del dato en la situación. -/
def Situacion.valor (s : Situacion) : Dato → Nat
  | .edad => s.edad
  | .gradoDiscapacidad => s.gradoDiscapacidad
  | .hijos => s.hijos
  | .habitantesMunicipio => s.habitantesMunicipio
  | .familiaNumerosa => if s.familiaNumerosa then 1 else 0
  | .familiaNumerosaEspecial => if s.familiaNumerosaEspecial then 1 else 0
  | .monoparental => if s.monoparental then 1 else 0

/-- Cómo compara la norma: «menor de» (`menorQue`), «hasta», «igual o superior» (`desde`) y
«superior a» (`mayorQue`). -/
inductive Comparacion where
  | menorQue
  | hasta
  | desde
  | mayorQue
  deriving Repr, DecidableEq

/-- Una condición con cifra: «edad menor de 36 años», «discapacidad igual o superior al 33 %». -/
structure Condicion where
  /-- Qué dato se mira. -/
  dato : Dato
  /-- Cómo se compara. -/
  comparacion : Comparacion
  /-- Con qué cifra (1 para los títulos de familia). -/
  valor : Nat
  deriving Repr, DecidableEq

/-- ¿Cumple la situación la condición? -/
def Condicion.cumple (c : Condicion) (s : Situacion) : Bool :=
  match c.comparacion with
  | .menorQue => decide (s.valor c.dato < c.valor)
  | .hasta => decide (s.valor c.dato ≤ c.valor)
  | .desde => decide (c.valor ≤ s.valor c.dato)
  | .mayorQue => decide (c.valor < s.valor c.dato)

/-- «Menor de 36» y «hasta 35» dicen lo mismo en años cumplidos. -/
theorem Condicion.menorQue_eq_hasta (d : Dato) (v : Nat) (s : Situacion) :
    ({ dato := d, comparacion := .menorQue, valor := v + 1 } : Condicion).cumple s =
    ({ dato := d, comparacion := .hasta, valor := v } : Condicion).cumple s := by
  simp [Condicion.cumple, Nat.lt_succ_iff]

/-- Un incremento de la cuantía bajo condición: si se cumple alguna de las condiciones, la cuantía
pasa al `porcentajePB` de sí misma (12000 = +20 %, 20000 = se duplica). -/
structure Incremento where
  /-- Basta con que se cumpla una. -/
  si : List Condicion
  /-- Porcentaje resultante sobre la cuantía, en puntos básicos. -/
  porcentajePB : PuntosBasicos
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
  /-- Incrementos del umbral para un colectivo («los límites de renta se incrementarán un 20 % para
  las familias numerosas y un 30 % para las de categoría especial»): se aplica el primero cuya
  condición se cumple, así que el más específico va primero. -/
  incrementos : List Incremento := []
  deriving Repr, DecidableEq

/-- Umbral que corresponde a la modalidad de tributación. -/
def LimiteDeRenta.umbral (l : LimiteDeRenta) (conjunta : Bool) : Option Centimos :=
  if conjunta then
    match l.conjunta with
    | some c => some c
    | none => l.individual
  else l.individual

/-- Umbral que corresponde a la situación: el de su modalidad de tributación, incrementado si la
situación pertenece a un colectivo con límite más alto. -/
def LimiteDeRenta.umbralPara (l : LimiteDeRenta) (s : Situacion) : Option Centimos :=
  (l.umbral s.conjunta).map fun u =>
    match l.incrementos.find? (fun i => i.si.any (fun c => c.cumple s)) with
    | some i => aplicarPB u i.porcentajePB
    | none => u

/-- ¿Está la renta de la situación dentro de su límite? -/
def LimiteDeRenta.cumpleEn (l : LimiteDeRenta) (s : Situacion) : Bool :=
  match l.umbralPara s with
  | none => true
  | some u => if l.incluyeElUmbral then decide (s.baseImponible ≤ u) else decide (s.baseImponible < u)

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

/-- Sin incrementos, el límite de la situación es el de su modalidad. -/
theorem LimiteDeRenta.cumpleEn_sinIncrementos (l : LimiteDeRenta) (s : Situacion)
    (h : l.incrementos = []) : l.cumpleEn s = l.cumple s.baseImponible s.conjunta := by
  unfold LimiteDeRenta.cumpleEn LimiteDeRenta.umbralPara LimiteDeRenta.cumple
  cases l.umbral s.conjunta <;> simp [h]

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
  /-- Importe fijo inicial más un complemento por unidad (p. ej. 250 € más 250 € por hijo), con
  tope opcional de la deducción. -/
  | fijaConBase (base : Centimos) (porUnidad : Centimos) (tope : Option Centimos)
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
  | .fijaConBase b u t, s => limitarBase (b + u * s.unidades) t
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
  /-- Condiciones con cifra del colectivo: se cumplen todos los grupos, y en cada grupo basta una. -/
  condiciones : List (List Condicion) := []
  /-- Incrementos de la cuantía bajo condición, en el orden en que se aplican. -/
  incrementos : List Incremento := []
  /-- Base máxima de la deducción por unidad («3.000 euros por vivienda»), que se suma a la base
  máxima total de la cuantía; `none` = sin base por unidad. -/
  baseMaximaPorUnidad : Option Centimos := none
  /-- Número de ejercicios entre los que se reparte por partes iguales la deducción calculada («se
  prorrateará por partes iguales en el ejercicio de la inversión y en los tres siguientes» = 4). El
  importe de la ficha es el de un ejercicio. -/
  repartoEnEjercicios : Nat := 1
  deriving Repr

/-- ¿Cumple la situación las condiciones del colectivo? -/
def Ficha.cumpleCondiciones (f : Ficha) (s : Situacion) : Bool :=
  f.condiciones.all (fun g => g.any (fun c => c.cumple s))

/-- La puerta de la deducción: requisitos sin cifra acreditados, condiciones del colectivo y renta
mínima del tramo. -/
def Ficha.admitida (f : Ficha) (s : Situacion) : Bool :=
  s.requisitos && f.cumpleCondiciones s && f.limite.alcanzaElMinimo s.baseImponible

/-- ¿Tiene derecho el contribuyente? Admitido y con la renta dentro del límite, o fuera de él cuando
la norma conserva un porcentaje a quien lo supera. -/
def Ficha.tieneDerecho (f : Ficha) (s : Situacion) : Bool :=
  f.admitida s && (f.limite.cumpleEn s || f.limite.porcentajeSiSupera.isSome)

/-- Predicado del derecho a la deducción, con la lectura de `Ficha.tieneDerecho`. -/
def Ficha.TieneDerecho (f : Ficha) (s : Situacion) : Prop :=
  f.tieneDerecho s = true

instance Ficha.instDecidableTieneDerecho (f : Ficha) (s : Situacion) :
    Decidable (f.TieneDerecho s) :=
  inferInstanceAs (Decidable (f.tieneDerecho s = true))

/-- La situación con el gasto recortado a la base máxima por unidad, si la hay. -/
def Ficha.gastoLimitado (f : Ficha) (s : Situacion) : Situacion :=
  { s with gasto := limitarBase s.gasto (f.baseMaximaPorUnidad.map (· * s.unidades)) }

/-- La cuantía con los incrementos cuyas condiciones se cumplen, en orden. -/
def Ficha.conIncrementos (f : Ficha) (s : Situacion) : Centimos :=
  f.incrementos.foldl
    (fun acc i => if i.si.any (fun c => c.cumple s) then aplicarPB acc i.porcentajePB else acc)
    (f.cuantia.bruta (f.gastoLimitado s))

/-- La cuantía incrementada con el tope en porcentaje de la cuota íntegra autonómica. -/
def Ficha.conTopeDeCuota (f : Ficha) (s : Situacion) : Centimos :=
  limitarBase (f.conIncrementos s) (f.topeCuota.map (aplicarPB s.cuotaIntegraAutonomica))

/-- La deducción antes del prorrateo: entera dentro del límite de renta, reducida al porcentaje que
conserva quien lo supera, o cero. -/
def Ficha.antesDelReparto (f : Ficha) (s : Situacion) : Centimos :=
  if f.limite.cumpleEn s then f.conTopeDeCuota s
  else match f.limite.porcentajeSiSupera with
    | some pb => aplicarPB (f.conTopeDeCuota s) pb
    | none => 0

/-- Reparto por partes iguales entre los contribuyentes con derecho: si `cotitulares > 1` divide
por `cotitulares` (truncando al céntimo inferior); si no, aplica `repartoPorMitad` cuando
`compartida = true`. -/
def repartoIgualitario (importe : Centimos) (compartida : Bool) (cotitulares : Nat) : Centimos :=
  if cotitulares > 1 then importe / cotitulares
  else if compartida then repartoPorMitad importe
  else importe

/-- El reparto por partes iguales nunca supera el importe inicial. -/
theorem repartoIgualitario_le (importe : Centimos) (compartida : Bool) (cotitulares : Nat) :
    repartoIgualitario importe compartida cotitulares ≤ importe := by
  unfold repartoIgualitario
  split
  · exact Nat.div_le_self _ _
  · split
    · exact repartoPorMitad_le _
    · exact Nat.le_refl _

/-- Importe de la deducción: cero sin los requisitos; si no, la deducción antes del reparto, partida
por partes iguales cuando se prorratea entre varios contribuyentes, y dividida entre los ejercicios
de reparto. -/
def Ficha.importe (f : Ficha) (s : Situacion) : Centimos :=
  if f.admitida s then
    (if f.seProrratea then repartoIgualitario (f.antesDelReparto s) s.compartida s.cotitulares
     else f.antesDelReparto s) / f.repartoEnEjercicios
  else 0

/-- Con requisitos sin acreditar, la deducción es cero aunque la renta esté dentro del límite. -/
theorem Ficha.importe_sinRequisitos (f : Ficha) (s : Situacion) (h : s.requisitos = false) :
    f.importe s = 0 := by
  simp [Ficha.importe, Ficha.admitida, h]

/-- Fuera del colectivo, la deducción es cero: las condiciones con cifra cierran el paso. -/
theorem Ficha.importe_fueraDelColectivo (f : Ficha) (s : Situacion)
    (h : f.cumpleCondiciones s = false) : f.importe s = 0 := by
  simp [Ficha.importe, Ficha.admitida, h]

/-- Fuera del límite de renta, y sin porcentaje que se conserve, la deducción es cero. -/
theorem Ficha.importe_fueraDelLimite (f : Ficha) (s : Situacion)
    (h : f.limite.cumpleEn s = false)
    (hp : f.limite.porcentajeSiSupera = none) : f.importe s = 0 := by
  have hrep : repartoIgualitario 0 s.compartida s.cotitulares = 0 := by
    unfold repartoIgualitario
    split
    · simp
    · split <;> simp [repartoPorMitad]
  simp [Ficha.importe, Ficha.antesDelReparto, h, hp, hrep]

/-- Por debajo de la renta mínima del tramo, la deducción es cero. -/
theorem Ficha.importe_bajoElMinimo (f : Ficha) (s : Situacion)
    (h : f.limite.alcanzaElMinimo s.baseImponible = false) : f.importe s = 0 := by
  simp [Ficha.importe, Ficha.admitida, h]

/-- Sin derecho no hay deducción. -/
theorem Ficha.importe_sinDerecho (f : Ficha) (s : Situacion) (h : ¬ f.TieneDerecho s) :
    f.importe s = 0 := by
  simp only [Ficha.TieneDerecho, Ficha.tieneDerecho, Bool.and_eq_true, Bool.or_eq_true,
    not_and, not_or] at h
  cases ha : f.admitida s
  · simp [Ficha.importe, ha]
  · have ⟨h1, h2⟩ := h ha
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
  · refine Nat.le_trans (Nat.div_le_self _ _) ?_
    split
    · exact Nat.le_trans (repartoIgualitario_le _ _ _) ha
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

/-- Ficha de prueba con colectivo: 20 % con tope de 650 € para menores de 30 años o con discapacidad
igual o superior al 33 %. -/
private def pruebaColectivo : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2000, topeIndividual := some (euros 650) }
    condiciones := [[{ dato := .edad, comparacion := .menorQue, valor := 30 },
                     { dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }]] }

example : pruebaColectivo.importe { gasto := euros 1000, edad := 29 } = euros 200 := by decide
example : pruebaColectivo.importe { gasto := euros 1000, edad := 30 } = 0 := by decide
example : pruebaColectivo.importe { gasto := euros 1000, edad := 45, gradoDiscapacidad := 33 }
    = euros 200 := by decide

/-- Ficha de prueba con incrementos: 300 €, +20 % en municipios de menos de 5.000 habitantes y el
doble con discapacidad igual o superior al 33 %. -/
private def pruebaIncrementos : Ficha :=
  { cuantia := .fija (euros 300) none
    incrementos := [
      { si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }],
        porcentajePB := 12000 },
      { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }],
        porcentajePB := 20000 }] }

example : pruebaIncrementos.importe {} = euros 300 := by decide
example : pruebaIncrementos.importe { habitantesMunicipio := 4999 } = euros 360 := by decide
example : pruebaIncrementos.importe { habitantesMunicipio := 4999, gradoDiscapacidad := 33 }
    = euros 720 := by decide

/-- Ficha de prueba con límite incrementado para un colectivo: 900 € con base que no supere 52.800 €,
un 20 % más (63.360 €) para familias numerosas o monoparentales. -/
private def pruebaLimiteColectivo : Ficha :=
  { cuantia := .fija (euros 900) none
    limite := { individual := some (euros 52800),
                incrementos := [{ si := [{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 },
                                         { dato := .monoparental, comparacion := .desde, valor := 1 }],
                                  porcentajePB := 12000 }] } }

example : pruebaLimiteColectivo.importe { baseImponible := euros 60000 } = 0 := by decide
example : pruebaLimiteColectivo.importe { baseImponible := euros 60000, familiaNumerosa := true }
    = euros 900 := by decide
example : pruebaLimiteColectivo.importe { baseImponible := euros 63361, monoparental := true }
    = 0 := by decide

/-- El mejor importe entre variantes excluyentes de una misma deducción (la general y la de un
colectivo con más cuantía): el contribuyente aplica una sola, la más favorable. -/
def mejorDe (fs : List Ficha) (s : Situacion) : Centimos :=
  fs.foldl (fun m f => max m (f.importe s)) 0

/-- El mejor importe nunca es menor que el de ninguna de las variantes. -/
theorem le_mejorDe (fs : List Ficha) (s : Situacion) (f : Ficha) (h : f ∈ fs) :
    f.importe s ≤ mejorDe fs s := by
  unfold mejorDe
  suffices ∀ (m : Centimos) (gs : List Ficha), (f ∈ gs ∨ f.importe s ≤ m) →
      f.importe s ≤ gs.foldl (fun m g => max m (g.importe s)) m from this 0 fs (Or.inl h)
  intro m gs
  induction gs generalizing m with
  | nil => intro h'; simpa using h'
  | cons g gs ih =>
    intro h'
    apply ih
    rcases h' with h' | h'
    · rcases List.mem_cons.mp h' with rfl | h''
      · exact Or.inr (Nat.le_max_right _ _)
      · exact Or.inl h''
    · exact Or.inr (Nat.le_trans h' (Nat.le_max_left _ _))

/-- Ficha de prueba con base por unidad y reparto: 15 % con base de 3.000 € por vivienda y 6.000 € en
total, repartida en cuatro ejercicios. -/
private def pruebaReparto : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 6000) }
    baseMaximaPorUnidad := some (euros 3000), repartoEnEjercicios := 4 }

example : pruebaReparto.importe { gasto := euros 9000 } = euros 112 + 50 := by decide
example : pruebaReparto.importe { gasto := euros 9000, unidades := 3 } = euros 225 := by decide

example : mejorDe [pruebaFija, pruebaReduce] { unidades := 2 } = euros 1800 := by decide

end LeyEspanola.Territorial.FichaDeduccion
