import LeyEspanola.LGT.Tipos

/-!
# LGT: potestad sancionadora, infracciones y sanciones tributarias (arts. 178 a 190)

Ley 58/2003, de 17 de diciembre, General Tributaria (LGT), texto consolidado de
`fuentes/es/BOE-A-2003-23186.md` (BOE-A-2003-23186, última actualización 25/11/2026): **Título IV
completo**, es decir el Capítulo I (principios de la potestad sancionadora, arts. 178 a 180) y el
Capítulo II (disposiciones generales sobre infracciones y sanciones tributarias, arts. 181 a 190), con
la redacción del art. 188 que dejó el art. 13.18 de la Ley 11/2021, de 9 de julio.

Se formaliza:

* los principios de la potestad sancionadora: legalidad, tipicidad, responsabilidad, proporcionalidad y
  no concurrencia «en particular», y la irretroactividad «con carácter general» con la excepción del
  art. 10.2 para los actos no firmes ([LGT 178.1], [LGT 178.2], [LGT 10.2]);
* el principio de responsabilidad: quién puede ser sancionado ([LGT 179.1]), las cinco causas de
  exoneración del apartado 2 —falta de capacidad de obrar, fuerza mayor, decisión colectiva con voto
  salvado o sin asistencia, diligencia necesaria con la interpretación razonable de la norma y el
  acatamiento de los criterios publicados por la Administración, y deficiencia técnica de los programas
  informáticos— con la presunción contraria del art. 206 bis ([LGT 179.2]), y la regularización
  voluntaria con el límite del art. 27 y de las infracciones de la nueva declaración ([LGT 179.3]);
* el principio de no concurrencia: la conducta que no puede sancionarse dos veces ([LGT 180.1]), las
  compatibilidades expresas entre los arts. 191, 194, 195, 198, 199 y 203 ([LGT 180.2]) y la
  acumulación de la sanción con el interés de demora y los recargos del período ejecutivo
  ([LGT 180.3]);
* los sujetos infractores —diez clases, de la letra a) a la h) del apartado 1—, su condición de deudor
  principal y la solidaridad cuando concurren varios ([LGT 181.1], [LGT 181.2], [LGT 181.3]);
* los responsables solidarios y subsidiarios de las sanciones, el procedimiento de cada uno y la
  intransmisibilidad a herederos y legatarios ([LGT 182.1], [LGT 182.2], [LGT 182.3]);
* el concepto de infracción tributaria —acción u omisión dolosa o culposa con cualquier grado de
  negligencia, tipificada y sancionada—, sus clases y la exclusión del contrabando ([LGT 183.1],
  [LGT 183.2], [LGT 183.3]);
* la calificación: unidad de calificación y extensión de la multa proporcional a la totalidad de la base
  de la sanción ([LGT 184.1]), la ocultación de datos con su umbral del 10 % ([LGT 184.2]) y los medios
  fraudulentos con el umbral del 50 % de la base de la sanción para la llevanza incorrecta y el del 10 %
  para los documentos falsos ([LGT 184.3]);
* las clases de sanciones —pecuniarias y no pecuniarias accesorias, multa fija o proporcional—
  ([LGT 185.1], [LGT 185.2]) y las sanciones accesorias de los cuatro apartados del art. 186, con los
  umbrales de 30.000, 60.000, 150.000 y 300.000 euros, los plazos de uno a cinco años y la suspensión de
  tres o doce meses por tres requerimientos desatendidos ([LGT 186.1], [LGT 186.2], [LGT 186.3],
  [LGT 186.4]);
* los cuatro criterios de graduación: comisión repetida con la regla de los cuatro años y los
  incrementos de 5, 15 y 25 puntos ([LGT 187.1.a]), perjuicio económico con los cuatro tramos de 10, 15,
  20 y 25 puntos ([LGT 187.1.b]), incumplimiento sustancial de facturación por encima del 20 %
  ([LGT 187.1.c]), acuerdo o conformidad ([LGT 187.1.d]) y su aplicación simultánea ([LGT 187.2]);
* las reducciones del art. 188: 65 % por acta con acuerdo y 30 % por conformidad ([LGT 188.1]), la
  exigencia de lo reducido cuando se recurre la regularización o no se ingresa ([LGT 188.2]), el 40 %
  adicional sobre el importe ya reducido —100 euros quedan en 70 tras la conformidad y en 42 tras el
  40 %—, que no alcanza a las actas con acuerdo pero sí a las sanciones ajenas al apartado 1, porque se
  aplica «por la comisión de cualquier infracción, una vez aplicada, en su caso, la reducción por
  conformidad» —una multa de 200 euros del art. 198 queda en 120—, y que se pierde con el recurso o la
  reclamación contra la sanción ([LGT 188.3]), y la innecesariedad de recurso independiente
  ([LGT 188.4]);
* la extinción de la responsabilidad derivada de las infracciones: fallecimiento, prescripción de cuatro
  años desde la comisión —cuyo último día, el del cuarto aniversario, aún está dentro del plazo—, sus
  causas de interrupción y la aplicación de oficio ([LGT 189.1], [LGT 189.2], [LGT 189.3], [LGT 189.4]);
* la extinción de las sanciones: pago o cumplimiento, prescripción del derecho a exigir su pago,
  compensación, condonación y fallecimiento de todos los obligados, con el régimen de recaudación y de
  ingresos indebidos ([LGT 190.1], [LGT 190.2], [LGT 190.3], [LGT 190.4]).

Simplificaciones:

* Los importes van en céntimos de euro y las operaciones porcentuales truncan la división entera, como
  en `LeyEspanola.LGT.Tipos`.
  Caso: el 65 % de 333 céntimos (3,33 €) da `333 * 6500 / 10000 = 216` céntimos, frente a 217 céntimos
  con redondeo al más próximo.
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo más
  próximo).
* Los tipos de cada infracción de los arts. 191 a 206 no se fijan aquí: el Título IV solo cuantifica la
  sanción sobre una «sanción mínima» y una «base de la sanción» que se reciben como parámetros.
  Caso: la sanción del art. 191.2 es del 50 % de la base cuando la infracción es leve sin ocultación;
  el modelo recibe ese 50 % como `sancionMinimaPB` y aplica los incrementos del art. 187.
  Fuente: [LGT 191.2] y [LGT 187.1] del texto consolidado del BOE-A-2003-23186 (el art. 187 dice
  «la sanción mínima se incrementará», sin fijar el tipo, que está en el art. 191 y siguientes).
* El art. 184.1 exceptúa de la regla de la totalidad de la base el supuesto del art. 191.6 y no fija la
  base de esa excepción: se recibe como parámetro.
  Caso: una base de 1.000 € con un supuesto del art. 191.6 cuya base es 400 € tributa sobre 400 €, y sin
  ese supuesto sobre los 1.000 €.
  Fuente: [LGT 184.1] («salvo en el supuesto del apartado 6 del artículo 191 de esta ley») y [LGT 191.6]
  del texto consolidado.

Interpretaciones:

* El art. 187.1.a y el art. 189.2 cuentan «cuatro años» sin decir cómo se computan los días: se computan
  de fecha a fecha, de modo que el plazo comprende su último día —el mismo día y mes cuatro años
  después— y solo el día siguiente queda fuera de él.
  Caso: una resolución firme de 1 de marzo de 2020 alcanza a una infracción cometida el 1 de marzo de
  2024 (dentro de los cuatro años) y no a una cometida el 2 de marzo de 2024; y la sanción de una
  infracción cometida el 1 de enero de 2020 todavía se puede imponer el 1 de enero de 2024, pero ya no el
  2 de enero de 2024.
  Fuente: Código Civil, art. 5.1 (BOE-A-1889-4763): «si los plazos estuvieran fijados por meses o años, se
  computarán de fecha a fecha».
-/

namespace LeyEspanola.LGT.SancionesPrincipiosYCuantificacion

open LeyEspanola.LGT

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 187: ¿los incrementos de los criterios de graduación se suman? `true` = sí, se suman los
  puntos porcentuales de cada criterio sobre la sanción mínima (lectura adoptada); `false` = solo se
  aplica el incremento mayor.
  Caso: sanción mínima del 50 % sobre una base de 1.000 €, con comisión repetida por infracción grave
  (+15 puntos) y perjuicio económico del 80 % (+25 puntos): con `true` la sanción mínima queda en el
  90 % y con `false` en el 75 %.
  Fuente: [LGT 187.1] («la sanción mínima se incrementará en los siguientes porcentajes», repetido en
  cada criterio) y [LGT 187.2] («Los criterios de graduación son aplicables simultáneamente»), texto
  consolidado del BOE-A-2003-23186. -/
  sumaIncrementos187 : Bool := true
  /-- Art. 186: ¿el régimen del apartado 2 (muy grave, 60.000 € o más) desplaza al del apartado 1
  (grave o muy grave, 30.000 € o más)? `true` = sí, porque los plazos de tres, cuatro o cinco años del
  apartado 2 son los específicos de la infracción muy grave de importe elevado (lectura adoptada);
  `false` = se acumulan los dos plazos sobre la misma pérdida de derechos.
  Caso: multa de 70.000 € por infracción muy grave con comisión repetida: con `true` la pérdida de
  subvenciones y la prohibición de contratar duran tres años; con `false` convivirían los dos años del
  apartado 1 y los tres del apartado 2.
  Fuente: [LGT 186.1] (uno o dos años) y [LGT 186.2] (tres, cuatro o cinco años), texto consolidado del
  BOE-A-2003-23186: el apartado 2 se refiere a la misma multa y a la misma sanción accesoria, con plazo
  propio. -/
  plazo1862DesplazaA1861 : Bool := true
  /-- Art. 184.2: ¿el umbral del 10 % se exige también cuando no se presenta declaración? `true` = sí,
  porque la condición «siempre que la incidencia ... sea superior al 10 por ciento» cierra la enumeración
  completa del precepto (lectura adoptada); `false` = la falta de declaración es ocultación por sí sola.
  Caso: quien no declara y deja oculta una deuda de 100 € sobre una base de sanción de 1.000 € (10 %):
  con `true` no hay ocultación, con `false` sí.
  Fuente: [LGT 184.2], texto consolidado del BOE-A-2003-23186 (la oración de relativo con «siempre que»
  sigue a la enumeración entera: «cuando no se presenten declaraciones o se presenten declaraciones en
  las que ... siempre que la incidencia ... sea superior al 10 por ciento»). -/
  umbralOcultacionTambienSinDeclaracion : Bool := true

/-! ## Utilidades aritméticas y de fecha -/

/-- `parte` supera el porcentaje `pb` (en puntos básicos) de `base`, sin dividir: equivale a
`parte / base > pb / 10000`. Se usa para los umbrales «superior al 10 por ciento» del art. 184.2, «más
del 20 por ciento» del art. 187.1.c y «superior al 50 por ciento» del art. 184.3.a.3.º. -/
def SuperaFraccion (parte base : Centimos) (pb : PuntosBasicos) : Prop :=
  base * pb < parte * 10000

instance (parte base : Centimos) (pb : PuntosBasicos) : Decidable (SuperaFraccion parte base pb) :=
  inferInstanceAs (Decidable (_ < _))

/-- `parte` es igual o inferior al porcentaje `pb` de `base`. -/
def NoSuperaFraccion (parte base : Centimos) (pb : PuntosBasicos) : Prop :=
  parte * 10000 ≤ base * pb

instance (parte base : Centimos) (pb : PuntosBasicos) : Decidable (NoSuperaFraccion parte base pb) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- Un umbral en puntos básicos superado en un céntimo ya está por encima; el umbral exacto no. -/
theorem supera_iff (parte base : Centimos) (pb : PuntosBasicos) :
    SuperaFraccion parte base pb ↔ base * pb < parte * 10000 := Iff.rfl

/-- No superar el umbral es exactamente no estar por encima de él. -/
theorem no_supera_iff (parte base : Centimos) (pb : PuntosBasicos) :
    NoSuperaFraccion parte base pb ↔ ¬ SuperaFraccion parte base pb :=
  Nat.not_lt.symm

/-- Cuanto mayor es la parte, antes se supera el umbral. -/
theorem SuperaFraccion.mono {a b base : Centimos} (pb : PuntosBasicos) (h : a ≤ b)
    (hs : SuperaFraccion a base pb) : SuperaFraccion b base pb := by
  have hs' : base * pb < a * 10000 := hs
  exact Nat.lt_of_lt_of_le hs' (Nat.mul_le_mul_right 10000 h)

/-- Cuanto mayor es el umbral, más difícil es superarlo. -/
theorem SuperaFraccion.mono_umbral {parte base : Centimos} {p q : PuntosBasicos} (h : p ≤ q)
    (hq : SuperaFraccion parte base q) : SuperaFraccion parte base p := by
  have hq' : base * q < parte * 10000 := hq
  exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_left base h) hq'

/-- Porcentaje que representa `parte` sobre `base`, en puntos básicos y truncado. -/
def fraccionPB (parte base : Centimos) : PuntosBasicos :=
  if base = 0 then 0 else parte * 10000 / base

/-- La fracción de una cantidad sobre ella misma es el 100 %. -/
theorem fraccionPB_base_cero (parte : Centimos) : fraccionPB parte 0 = 0 := by
  simp [fraccionPB]

/-- Con base positiva, el porcentaje de la base sobre sí misma es el 100 %. -/
theorem fraccionPB_sobre_si_misma (base : Centimos) (h : base ≠ 0) :
    fraccionPB base base = 10000 := by
  unfold fraccionPB
  rw [ite_eq_right (by simp [h])]
  exact Nat.mul_div_right 10000 (Nat.pos_of_ne_zero h)

/-- Aplica un porcentaje en puntos básicos; es monótono en el porcentaje. -/
theorem aplicarPB_mono_umbral (base : Centimos) {p q : PuntosBasicos} (h : p ≤ q) :
    aplicarPB base p ≤ aplicarPB base q := by
  unfold aplicarPB
  exact Nat.div_le_div_right (Nat.mul_le_mul_left base h)

/-- Fecha desplazada `n` años conservando mes y día (cómputo «de fecha a fecha»). -/
def Fecha.masAnios (f : Fecha) (n : Nat) : Fecha := { f with anio := f.anio + n }

/-- La fecha posterior de dos fechas. -/
def Fecha.max (a b : Fecha) : Fecha := if Fecha.le a b then b else a

theorem Fecha.le_refl (a : Fecha) : Fecha.le a a = true := by
  simp [Fecha.le]

/-- La fecha máxima no es anterior a sus dos términos. -/
theorem Fecha.le_max_izquierda (a b : Fecha) : Fecha.le a (Fecha.max a b) = true := by
  unfold Fecha.max
  split
  · rename_i h; exact h
  · exact Fecha.le_refl a

/-- Un plazo de `n` años desde `origen` alcanza a `fecha` cuando `fecha` no va más allá del mismo día y
mes `n` años después: el cómputo «de fecha a fecha» del art. 5.1 del Código Civil. -/
def DentroDeAnios (n : Nat) (origen fecha : Fecha) : Prop :=
  Fecha.le origen fecha = true ∧ Fecha.le fecha (Fecha.masAnios origen n) = true

instance (n : Nat) (origen fecha : Fecha) : Decidable (DentroDeAnios n origen fecha) := by
  unfold DentroDeAnios; infer_instance

/-- Los cuatro años del art. 187.1.a y del art. 189.2 llegan al mismo día y mes cuatro años después. -/
theorem fecha_mas_cuatro_anios_dentro (f : Fecha) : DentroDeAnios 4 f (Fecha.masAnios f 4) := by
  unfold DentroDeAnios
  constructor
  · simp [Fecha.le, Fecha.masAnios]
  · simp [Fecha.le, Fecha.masAnios]

/-- Un día más allá de los cuatro años ya queda fuera del plazo. -/
theorem fecha_mas_cuatro_anios_y_un_dia_fuera (f : Fecha) :
    ¬ DentroDeAnios 4 f (Fecha.masAnios { f with dia := f.dia + 1 } 4) := by
  unfold DentroDeAnios Fecha.masAnios Fecha.le
  simp

/-! ## Art. 178. Principios de la potestad sancionadora -/

/-- [LGT 178.1], [LGT 178.2] Principios que rigen la potestad sancionadora en materia tributaria. Los
cinco primeros se enumeran «en particular» en el apartado 1; la irretroactividad, «con carácter
general», en el párrafo segundo. -/
inductive PrincipioSancionador where
  /-- [LGT 178.1] Legalidad. -/
  | legalidad
  /-- [LGT 178.1] Tipicidad. -/
  | tipicidad
  /-- [LGT 178.1] Responsabilidad (desarrollado en el art. 179). -/
  | responsabilidad
  /-- [LGT 178.1] Proporcionalidad. -/
  | proporcionalidad
  /-- [LGT 178.1] No concurrencia (desarrollado en el art. 180). -/
  | noConcurrencia
  /-- [LGT 178.2] Irretroactividad, con la excepción del art. 10.2. -/
  | irretroactividad
  deriving Repr, DecidableEq, BEq

/-- [LGT 178.1] Principios que el precepto declara aplicables «en particular». -/
def principiosEnumerados178 : List PrincipioSancionador :=
  [.legalidad, .tipicidad, .responsabilidad, .proporcionalidad, .noConcurrencia]

/-- [LGT 178.2] La irretroactividad se aplica «con carácter general», fuera de la enumeración del
apartado 1. -/
def principiosGenerales178 : List PrincipioSancionador := [.irretroactividad]

/-- [LGT 178.1] El ejercicio de la potestad sancionadora exige respetar todos los principios enumerados:
una resolución que prescinda de uno de ellos no es conforme al artículo. -/
def PotestadConforme178 (aplicados : List PrincipioSancionador) : Prop :=
  principiosEnumerados178.all (fun p => aplicados.contains p) = true

instance (aplicados : List PrincipioSancionador) : Decidable (PotestadConforme178 aplicados) := by
  unfold PotestadConforme178; infer_instance

example : PotestadConforme178
    [.legalidad, .tipicidad, .responsabilidad, .proporcionalidad, .noConcurrencia] := by decide
example : PotestadConforme178
    [.irretroactividad, .legalidad, .tipicidad, .responsabilidad, .proporcionalidad,
      .noConcurrencia] := by decide
example : ¬ PotestadConforme178 [.legalidad, .tipicidad, .responsabilidad, .proporcionalidad] :=
  by decide
example : ¬ PotestadConforme178 [] := by decide

/-- [LGT 178.2] La irretroactividad no figura entre los principios enumerados «en particular»: se
aplica con carácter general y con la excepción del art. 10.2. -/
theorem irretroactividad_fuera_de_la_enumeracion :
    principiosEnumerados178.contains .irretroactividad = false := by decide

/-- [LGT 178.1] La proporcionalidad no se satisface con la sola legalidad: quien invoca únicamente la
legalidad no cumple el artículo. -/
theorem legalidad_sola_no_basta : ¬ PotestadConforme178 [.legalidad] := by decide

/-- [LGT 178.2], [LGT 10.2] Aplicación retroactiva de la regulación de infracciones y sanciones: solo
respecto de actos que no sean firmes y cuando la nueva regulación resulte más favorable. -/
def AplicacionRetroactiva (actoFirme masFavorable : Bool) : Prop :=
  actoFirme = false ∧ masFavorable = true

instance (actoFirme masFavorable : Bool) : Decidable (AplicacionRetroactiva actoFirme masFavorable) := by
  unfold AplicacionRetroactiva; infer_instance

example : AplicacionRetroactiva false true := by decide
example : ¬ AplicacionRetroactiva true true := by decide
example : ¬ AplicacionRetroactiva false false := by decide

/-- [LGT 10.2] La firmeza del acto cierra la puerta a la retroactividad, por favorable que sea la norma
nueva. -/
theorem acto_firme_no_retroactivo (m : Bool) : ¬ AplicacionRetroactiva true m := by
  cases m <;> decide

/-- [LGT 10.2] Una norma nueva menos favorable no se aplica nunca hacia atrás, ni siquiera a actos no
firmes. -/
theorem norma_menos_favorable_no_retroactiva (f : Bool) : ¬ AplicacionRetroactiva f false := by
  cases f <;> decide

/-! ## Art. 179. Principio de responsabilidad -/

/-- [LGT 179.2] Hechos y circunstancias que el apartado 2 opone a la responsabilidad por infracción
tributaria. Cada campo con `true` afirma el hecho tal como lo describe el precepto. -/
structure Supuesto179 where
  /-- [LGT 179.2.a] El sujeto tiene capacidad de obrar en el orden tributario; carecer de ella exime. -/
  capacidadObrar : Bool := true
  /-- [LGT 179.2.b] Concurre fuerza mayor. -/
  fuerzaMayor : Bool := false
  /-- [LGT 179.2.c] La conducta deriva de una decisión colectiva. -/
  decisionColectiva : Bool := false
  /-- [LGT 179.2.c] El sujeto salvó su voto en la decisión colectiva. -/
  votoSalvado : Bool := false
  /-- [LGT 179.2.c] El sujeto asistió a la reunión en que se adoptó la decisión. -/
  asistioReunion : Bool := true
  /-- [LGT 179.2.d] Se acreditó la diligencia necesaria (primer inciso del párrafo). -/
  diligenciaAcreditada : Bool := false
  /-- [LGT 179.2.d] El obligado se amparó en una interpretación razonable de la norma. -/
  interpretacionRazonable : Bool := false
  /-- [LGT 179.2.d] Ajustó su actuación a los criterios manifestados por la Administración en las
  publicaciones y comunicaciones escritas de los arts. 86 y 87. -/
  criterioPublicado : Bool := false
  /-- [LGT 179.2.d] Ajustó su actuación a la contestación a una consulta de otro obligado, con igualdad
  sustancial de circunstancias. -/
  igualdadSustancialConConsulta : Bool := false
  /-- [LGT 179.2.d] Los criterios de esa contestación habían sido modificados, en cuyo caso no amparan. -/
  criterioConsultaModificado : Bool := false
  /-- [LGT 179.2.e] La conducta es imputable a una deficiencia técnica de los programas informáticos de
  asistencia facilitados por la Administración tributaria. -/
  deficienciaTecnicaInformatica : Bool := false
  /-- [LGT 179.2] El supuesto es el del art. 206 bis (conflicto en la aplicación de la norma tributaria). -/
  conflictoNorma206bis : Bool := false
  /-- [LGT 179.2] Hay prueba en contrario de la diligencia y de la interpretación razonable cuando el
  supuesto es el del art. 206 bis. -/
  pruebaEnContra206bis : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 179.2.d] Diligencia necesaria: se entiende puesta, entre otros supuestos, cuando el obligado se
amparó en una interpretación razonable de la norma, cuando ajustó su actuación a los criterios
publicados por la Administración (arts. 86 y 87) y cuando la ajustó a la contestación a una consulta de
otro obligado con igualdad sustancial, siempre que los criterios no se hayan modificado.

[LGT 179.2] (párrafo tercero) En los supuestos del art. 206 bis no puede considerarse, salvo prueba en
contrario, que concurra la diligencia debida ni la interpretación razonable: el bloqueo alcanza a todo
el apartado 2.d. -/
def HayDiligencia179 (s : Supuesto179) : Bool :=
  if s.conflictoNorma206bis && !s.pruebaEnContra206bis then false
  else
    s.diligenciaAcreditada || s.interpretacionRazonable || s.criterioPublicado ||
      (s.igualdadSustancialConConsulta && !s.criterioConsultaModificado)

/-- [LGT 179.2] Las acciones u omisiones tipificadas no dan lugar a responsabilidad por infracción
tributaria en los supuestos de las letras a) a e): falta de capacidad de obrar, fuerza mayor, decisión
colectiva salvando el voto o sin asistir, diligencia necesaria —con la interpretación razonable y el
acatamiento de los criterios administrativos— y deficiencia técnica de los programas de la
Administración. -/
def Exonerado179 (s : Supuesto179) : Prop :=
  s.capacidadObrar = false ∨ s.fuerzaMayor = true ∨
    (s.decisionColectiva = true ∧ (s.votoSalvado = true ∨ s.asistioReunion = false)) ∨
    HayDiligencia179 s = true ∨ s.deficienciaTecnicaInformatica = true

instance (s : Supuesto179) : Decidable (Exonerado179 s) := by
  unfold Exonerado179; infer_instance

/-- [LGT 179.2] Sin ninguna de las causas del apartado 2 no hay exoneración. -/
example : ¬ Exonerado179 {} := by decide

/-- [LGT 179.2.a] Carecer de capacidad de obrar en el orden tributario exime. -/
example : Exonerado179 { capacidadObrar := false } := by decide

/-- [LGT 179.2.b] La fuerza mayor exime. -/
example : Exonerado179 { fuerzaMayor := true } := by decide

/-- [LGT 179.2.c] Quien salvó su voto en la decisión colectiva no responde. -/
example : Exonerado179 { decisionColectiva := true, votoSalvado := true } := by decide

/-- [LGT 179.2.c] Quien no asistió a la reunión en que se adoptó la decisión colectiva no responde. -/
example : Exonerado179 { decisionColectiva := true, asistioReunion := false } := by decide

/-- [LGT 179.2.c] Quien asistió y no salvó su voto responde, aunque la conducta derive de una decisión
colectiva. -/
example : ¬ Exonerado179 { decisionColectiva := true } := by decide

/-- [LGT 179.2.d] La interpretación razonable de la norma exime. -/
example : Exonerado179 { interpretacionRazonable := true } := by decide

/-- [LGT 179.2.d] Ajustarse a los criterios publicados por la Administración (arts. 86 y 87) exime. -/
example : Exonerado179 { criterioPublicado := true } := by decide

/-- [LGT 179.2.d] Ajustarse a la contestación a una consulta de otro obligado con igualdad sustancial
exime. -/
example : Exonerado179 { igualdadSustancialConConsulta := true } := by decide

/-- [LGT 179.2.d] Si los criterios de la contestación a la consulta se modificaron, el amparo en ellos no
exime. -/
example : ¬ Exonerado179
    { igualdadSustancialConConsulta := true, criterioConsultaModificado := true } := by decide

/-- [LGT 179.2.e] La deficiencia técnica de los programas informáticos de la Administración exime. -/
example : Exonerado179 { deficienciaTecnicaInformatica := true } := by decide

/-- [LGT 179.2] En un supuesto del art. 206 bis no se presume la diligencia ni la interpretación
razonable. -/
example : ¬ Exonerado179 { interpretacionRazonable := true, conflictoNorma206bis := true } := by decide

/-- [LGT 179.2] Pero la prueba en contrario reabre la diligencia y la interpretación razonable. -/
example : Exonerado179
    { interpretacionRazonable := true, conflictoNorma206bis := true,
      pruebaEnContra206bis := true } := by decide

/-- [LGT 179.2.d] La interpretación razonable de la norma exime por sí sola, salvo en el supuesto del
art. 206 bis sin prueba en contrario. -/
theorem interpretacion_razonable_exime (s : Supuesto179) (h : s.interpretacionRazonable = true)
    (h206 : s.conflictoNorma206bis = false ∨ s.pruebaEnContra206bis = true) :
    Exonerado179 s := by
  unfold Exonerado179 HayDiligencia179
  rcases h206 with h1 | h1 <;> simp [h, h1]

/-- [LGT 179.2.c] El voto salvado exime, y también la ausencia: lo que no exime es asistir y votar a
favor. -/
theorem voto_salvado_exime (s : Supuesto179) (h : s.decisionColectiva = true)
    (hv : s.votoSalvado = true) : Exonerado179 s := by
  unfold Exonerado179
  simp [h, hv]

/-- [LGT 179.2.a] Tener capacidad de obrar no es una causa de exoneración: es su presupuesto. -/
theorem tener_capacidad_no_exime (s : Supuesto179) (h : s.capacidadObrar = true)
    (hd : HayDiligencia179 s = false) (hf : s.fuerzaMayor = false)
    (hi : s.deficienciaTecnicaInformatica = false) (hd2 : s.decisionColectiva = false) :
    ¬ Exonerado179 s := by
  unfold Exonerado179
  simp [h, hd, hf, hi, hd2]

/-- [LGT 179.2] Sin conflicto del art. 206 bis, la diligencia acreditada exime. -/
theorem diligencia_exime (s : Supuesto179) (h : s.diligenciaAcreditada = true)
    (h206 : s.conflictoNorma206bis = false ∨ s.pruebaEnContra206bis = true) :
    Exonerado179 s := by
  unfold Exonerado179 HayDiligencia179
  rcases h206 with h1 | h1 <;> simp [h, h1]

/-- [LGT 179.3] Regularización voluntaria: datos del supuesto. -/
structure Regularizacion179 where
  /-- La regularización se hace voluntariamente, antes de un requerimiento previo (art. 27.1). -/
  voluntaria : Bool := true
  /-- Se subsanan declaraciones, autoliquidaciones, comunicaciones de datos o solicitudes presentadas
  antes de forma incorrecta. -/
  subsanaDeclaracionAnterior : Bool := true
  /-- La nueva declaración se presenta fuera de plazo. -/
  nuevaDeclaracionTardia : Bool := false
  /-- La nueva declaración es incorrecta. -/
  nuevaDeclaracionIncorrecta : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 179.3] Quien regulariza voluntariamente su situación o subsana lo presentado antes de forma
incorrecta no incurre en responsabilidad por las infracciones cometidas con ocasión de aquella
presentación. -/
def Exime1793 (r : Regularizacion179) : Prop :=
  r.voluntaria = true ∧ r.subsanaDeclaracionAnterior = true

instance (r : Regularizacion179) : Decidable (Exime1793 r) := by
  unfold Exime1793; infer_instance

/-- [LGT 179.3] La regularización no impide las infracciones de la nueva declaración, que se cometen
después y por otro hecho (presentación tardía o incorrecta). -/
def InfraccionNuevaDeclaracion179 (r : Regularizacion179) : Prop :=
  r.nuevaDeclaracionTardia = true ∨ r.nuevaDeclaracionIncorrecta = true

instance (r : Regularizacion179) : Decidable (InfraccionNuevaDeclaracion179 r) := by
  unfold InfraccionNuevaDeclaracion179; infer_instance

/-- [LGT 179.3], [LGT 27.1] La regularización voluntaria excluye la sanción de la declaración anterior,
pero el recargo por declaración extemporánea sin requerimiento previo se exige igualmente: son
prestaciones accesorias, no sanciones. -/
def RecargoArt27(r : Regularizacion179) : Prop :=
  Exime1793 r ∧ r.nuevaDeclaracionTardia = true

instance (r : Regularizacion179) : Decidable (RecargoArt27 r) := by
  unfold RecargoArt27; infer_instance

example : Exime1793 {} := by decide
example : ¬ Exime1793 { voluntaria := false } := by decide
example : ¬ InfraccionNuevaDeclaracion179 {} := by decide
example : InfraccionNuevaDeclaracion179 { nuevaDeclaracionTardia := true } := by decide
example : RecargoArt27 { nuevaDeclaracionTardia := true } := by decide

/-- [LGT 179.3] La regularización voluntaria y su límite: excluye la sanción de la presentación anterior
y deja intactas las infracciones de la nueva declaración. -/
theorem regularizacion_exime_lo_anterior_y_no_lo_nuevo :
    Exime1793 { nuevaDeclaracionTardia := true } ∧
      InfraccionNuevaDeclaracion179 { nuevaDeclaracionTardia := true } := by decide

/-- [LGT 179.3] La regularización no voluntaria no exime. -/
theorem regularizacion_involuntaria_no_exime (r : Regularizacion179)
    (h : r.voluntaria = false) : ¬ Exime1793 r := by
  unfold Exime1793
  simp [h]

/-! ## Art. 180. Principio de no concurrencia -/

/-- [LGT 180.1] Usos que puede recibir una misma acción u omisión. -/
inductive UsoDeLaConducta where
  /-- Se aplica como criterio de graduación (art. 187). -/
  | graduacion
  /-- Determina la calificación como grave. -/
  | calificacionGrave
  /-- Determina la calificación como muy grave. -/
  | calificacionMuyGrave
  /-- Se sanciona como infracción independiente. -/
  | infraccionIndependiente
  deriving Repr, DecidableEq, BEq

/-- [LGT 180.1] Una misma acción u omisión que deba aplicarse como criterio de graduación o como
circunstancia que determine la calificación como grave o muy grave no puede sancionarse como infracción
independiente. -/
def ProcedeInfraccionIndependiente1801 (usos : List UsoDeLaConducta) : Bool :=
  usos.contains .infraccionIndependiente &&
    !(usos.contains .graduacion || usos.contains .calificacionGrave ||
      usos.contains .calificacionMuyGrave)

/-- [LGT 180.1] La conducta que ya graduó o calificó no se sanciona aparte. -/
example : ProcedeInfraccionIndependiente1801 [.graduacion, .infraccionIndependiente] = false :=
  by decide
example : ProcedeInfraccionIndependiente1801 [.calificacionGrave, .infraccionIndependiente] =
    false := by decide
example : ProcedeInfraccionIndependiente1801 [.calificacionMuyGrave, .infraccionIndependiente] =
    false := by decide
/-- [LGT 180.1] Una conducta distinta de las que graduaron sí puede sancionarse como infracción
independiente. -/
example : ProcedeInfraccionIndependiente1801 [.infraccionIndependiente] = true := by decide

/-- [LGT 180.1] Lo que ya sirvió para graduar o calificar no admite además una sanción independiente. -/
theorem graduar_y_sancionar_es_incompatible (usos : List UsoDeLaConducta)
    (h : usos.contains .graduacion = true) :
    ProcedeInfraccionIndependiente1801 usos = false := by
  unfold ProcedeInfraccionIndependiente1801
  rw [h]
  simp

/-- [LGT 180.2] Compatibilidades expresas entre infracciones del capítulo III: la del art. 191 con las
de los arts. 194 y 195, y la del art. 198 con las de los arts. 199 y 203. El precepto no declara
incompatibles las demás parejas: solo dice que la sanción de una es compatible con la de la otra. -/
def CompatiblesExpresas1802 (a b : Nat) : Bool :=
  (min a b == 191 && (max a b == 194 || max a b == 195)) ||
    (min a b == 198 && (max a b == 199 || max a b == 203))

example : CompatiblesExpresas1802 191 194 = true := by decide
example : CompatiblesExpresas1802 191 195 = true := by decide
example : CompatiblesExpresas1802 194 191 = true := by decide
example : CompatiblesExpresas1802 198 199 = true := by decide
example : CompatiblesExpresas1802 203 198 = true := by decide
example : CompatiblesExpresas1802 191 199 = false := by decide
example : CompatiblesExpresas1802 191 191 = false := by decide

/-- [LGT 180.2] La compatibilidad expresa es simétrica: el precepto une parejas de preceptos, no
sanciones principales y accesorias. -/
theorem compatibilidad_expresa_simetrica (a b : Nat) :
    CompatiblesExpresas1802 a b = CompatiblesExpresas1802 b a := by
  simp [CompatiblesExpresas1802, Nat.min_comm, Nat.max_comm]

/-- [LGT 180.2] Varias acciones u omisiones constitutivas de varias infracciones permiten imponer la
sanción que proceda por todas ellas: el importe total es la suma de las sanciones. -/
def TotalSanciones1802 (sanciones : List Centimos) : Centimos := sanciones.sum

/-- [LGT 180.2] Con dos infracciones el total es la suma de las dos sanciones. -/
theorem total_sanciones_dos (a b : Centimos) : TotalSanciones1802 [a, b] = a + b := by
  simp [TotalSanciones1802]

/-- [LGT 180.2] La sanción de una infracción no absorbe la de otra: el total nunca es menor que
cualquiera de sus sumandos, así que acumular siempre añade. -/
theorem total_sanciones_no_absorbe (a : Centimos) (l : List Centimos) :
    a ≤ TotalSanciones1802 (a :: l) := by
  rw [TotalSanciones1802, List.sum_cons]
  exact Nat.le_add_right a l.sum

/-- [LGT 180.3] Liquidación con los conceptos que el apartado 3 declara compatibles. -/
structure Liquidacion180 where
  /-- Sanción pecuniaria. -/
  sancion : Centimos := 0
  /-- Interés de demora (arts. 26 y 27). -/
  interesDemora : Centimos := 0
  /-- Recargos del período ejecutivo (art. 28). -/
  recargoPeriodoEjecutivo : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 180.3] Las sanciones son compatibles con el interés de demora y con los recargos del período
ejecutivo: el importe a ingresar los suma, sin que la sanción los absorba. -/
def Liquidacion180.total (l : Liquidacion180) : Centimos :=
  l.sancion + l.interesDemora + l.recargoPeriodoEjecutivo

example : (⟨euros 100, euros 30, euros 10⟩ : Liquidacion180).total = euros 140 := by decide

/-- [LGT 180.3] La sanción no absorbe el interés de demora: se exigen las dos cantidades. -/
theorem sancion_no_absorbe_el_interes (l : Liquidacion180) : l.sancion ≤ l.total := by
  show l.sancion ≤ l.sancion + l.interesDemora + l.recargoPeriodoEjecutivo
  exact Nat.le_trans (Nat.le_add_right l.sancion l.interesDemora)
    (Nat.le_add_right (l.sancion + l.interesDemora) l.recargoPeriodoEjecutivo)

/-- [LGT 180.3] Los recargos del período ejecutivo tampoco se absorben por la sanción. -/
theorem recargo_no_absorbido (l : Liquidacion180) : l.recargoPeriodoEjecutivo ≤ l.total := by
  show l.recargoPeriodoEjecutivo ≤ l.sancion + l.interesDemora + l.recargoPeriodoEjecutivo
  exact Nat.le_add_left l.recargoPeriodoEjecutivo (l.sancion + l.interesDemora)

/-! ## Art. 181. Sujetos infractores -/

/-- [LGT 179.1], [LGT 181.1] Clases de personas y entidades que pueden ser sujetos infractores. El
art. 179.1 y el art. 181.1 alcanzan a las entidades del apartado 4 del art. 35, que carecen de
personalidad jurídica. -/
inductive ClaseSujeto where
  /-- Persona física. -/
  | personaFisica
  /-- Persona jurídica. -/
  | personaJuridica
  /-- Entidad del apartado 4 del art. 35 (herencias yacentes, comunidades de bienes y demás). -/
  | entidadSinPersonalidad
  deriving Repr, DecidableEq, BEq

/-- [LGT 179.1], [LGT 181.1] Las tres clases de sujetos pueden ser sancionadas: la falta de
personalidad jurídica de las entidades del art. 35.4 no las excluye. -/
def PuedeSerSancionado1791 : ClaseSujeto → Bool
  | .personaFisica => true
  | .personaJuridica => true
  | .entidadSinPersonalidad => true

/-- [LGT 179.1] La entidad sin personalidad jurídica es sujeto sancionable como las personas físicas y
jurídicas. -/
theorem entidad_sin_personalidad_sancionable :
    PuedeSerSancionado1791 .entidadSinPersonalidad = true := by decide

/-- [LGT 181.1] Clases de sujetos infractores del apartado 1, en el orden de sus letras. -/
inductive SujetoInfractor where
  /-- [LGT 181.1.a] Contribuyente. -/
  | contribuyente
  /-- [LGT 181.1.a] Sustituto del contribuyente. -/
  | sustituto
  /-- [LGT 181.1.b] Retenedor. -/
  | retenedor
  /-- [LGT 181.1.b] Obligado a practicar ingresos a cuenta. -/
  | obligadoIngresosACuenta
  /-- [LGT 181.1.c] Obligado al cumplimiento de obligaciones tributarias formales. -/
  | obligadoFormal
  /-- [LGT 181.1.d] Entidad representante del grupo fiscal en el régimen de consolidación fiscal. -/
  | entidadRepresentanteGrupoFiscal
  /-- [LGT 181.1.e] Entidad obligada a imputar o atribuir rentas a sus socios o miembros. -/
  | entidadAtribucionRentas
  /-- [LGT 181.1.f] Representante legal de los sujetos obligados que carezcan de capacidad de obrar en
  el orden tributario. -/
  | representanteLegalSinCapacidad
  /-- [LGT 181.1.g] Obligado tributario conforme a la normativa sobre asistencia mutua. -/
  | obligadoAsistenciaMutua
  /-- [LGT 181.1.h] Entidad dominante en el régimen especial del grupo de entidades del Impuesto sobre
  el Valor Añadido. -/
  | entidadDominanteGrupoIVA
  deriving Repr, DecidableEq, BEq

/-- [LGT 181.1] Catálogo de sujetos infractores del apartado 1: diez clases, de la letra a) a la h),
con el retenedor y el obligado a ingresos a cuenta en la letra b) y el contribuyente y el sustituto en
la a). -/
def catalogo1811 : List SujetoInfractor :=
  [.contribuyente, .sustituto, .retenedor, .obligadoIngresosACuenta, .obligadoFormal,
    .entidadRepresentanteGrupoFiscal, .entidadAtribucionRentas, .representanteLegalSinCapacidad,
    .obligadoAsistenciaMutua, .entidadDominanteGrupoIVA]

example : catalogo1811.length = 10 := by decide
example : catalogo1811.contains .retenedor = true := by decide
example : catalogo1811.contains .entidadDominanteGrupoIVA = true := by decide

/-- [LGT 181.1.f], [LGT 179.2.a] Quien carece de capacidad de obrar en el orden tributario no responde,
y el sujeto infractor por él es su representante legal: las dos reglas se remiten. -/
theorem incapaz_exonerado_y_representante_infractor :
    Exonerado179 { capacidadObrar := false } ∧
      catalogo1811.contains .representanteLegalSinCapacidad = true := by decide

/-- [LGT 181.2] El sujeto infractor es el deudor principal a efectos de la declaración de
responsabilidad del art. 41.1: sin sujeto infractor no hay responsable a quien derivar la sanción. -/
def ProcedeDeclaracionResponsabilidad1812 (haySujetoInfractor : Bool) : Prop :=
  haySujetoInfractor = true

instance (b : Bool) : Decidable (ProcedeDeclaracionResponsabilidad1812 b) := by
  unfold ProcedeDeclaracionResponsabilidad1812; infer_instance

example : ProcedeDeclaracionResponsabilidad1812 true := by decide
example : ¬ ProcedeDeclaracionResponsabilidad1812 false := by decide

/-- [LGT 181.2] La declaración de responsabilidad se anuda al sujeto infractor: si no lo hay, no hay a
quién derivarla. -/
theorem sin_sujeto_infractor_no_hay_responsabilidad (b : Bool) :
    ¬ ProcedeDeclaracionResponsabilidad1812 b ↔ b = false := by
  unfold ProcedeDeclaracionResponsabilidad1812
  cases b <;> simp

/-- [LGT 181.3] Varios sujetos infractores en una misma infracción quedan solidariamente obligados
frente a la Administración al pago de la sanción. -/
def ResponsabilidadSolidaria1813 (sujetos : Nat) : Prop :=
  2 ≤ sujetos

instance (n : Nat) : Decidable (ResponsabilidadSolidaria1813 n) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : ResponsabilidadSolidaria1813 2 := by decide
example : ResponsabilidadSolidaria1813 3 := by decide
example : ¬ ResponsabilidadSolidaria1813 1 := by decide
example : ¬ ResponsabilidadSolidaria1813 0 := by decide

/-- [LGT 181.3] La solidaridad exige que concurran al menos dos sujetos: con uno solo no hay Solidaridad
que aplicar. -/
theorem solidaridad_exige_concurrencia (n : Nat) :
    ResponsabilidadSolidaria1813 n ↔ 2 ≤ n := Iff.rfl

/-- [LGT 181.3] Con un único sujeto infractor la Administración no puede reclamar la sanción a un
tercero por solidaridad. -/
theorem un_solo_infractor_no_es_solidario : ¬ ResponsabilidadSolidaria1813 1 := by decide

/-! ## Art. 182. Responsables y sucesores de las sanciones tributarias -/

/-- [LGT 182.1], [LGT 182.2] Supuestos de los arts. 42 y 43 a los que el art. 182 anuda la
responsabilidad por las sanciones. -/
inductive SupuestoResponsabilidad where
  /-- [LGT 182.1], [LGT 42.1.a] Causantes o colaboradores activos en la infracción: su responsabilidad
  se extiende también a la sanción. -/
  | art42_1a
  /-- [LGT 182.1], [LGT 42.1.c] Sucesores en la titularidad o ejercicio de explotaciones o actividades
  económicas. -/
  | art42_1c
  /-- [LGT 182.1], [LGT 42.2] Causantes o colaboradores en la ocultación o transmisión de bienes,
  incumplidores de órdenes de embargo y depositarios que consienten el levantamiento. -/
  | art42_2
  /-- [LGT 182.2], [LGT 43.1.a] Administradores de hecho o de derecho de personas jurídicas infractoras. -/
  | art43_1a
  /-- [LGT 182.2], [LGT 43.1.g] Control efectivo de personas jurídicas creadas o utilizadas de forma
  abusiva o fraudulenta. -/
  | art43_1g
  /-- [LGT 182.2], [LGT 43.1.h] Control efectivo de personas o entidades utilizadas de forma abusiva o
  fraudulenta como medio de elusión. -/
  | art43_1h
  /-- Cualquier otro supuesto de los arts. 42 y 43 no enumerado en el art. 182. -/
  | otro
  deriving Repr, DecidableEq, BEq

/-- [LGT 182.1], [LGT 182.2] Clase de responsabilidad que el art. 182 anuda a cada supuesto. -/
inductive TipoResponsabilidad where
  /-- [LGT 182.1] Responsabilidad solidaria, con el procedimiento del art. 175. -/
  | solidaria
  /-- [LGT 182.2] Responsabilidad subsidiaria, con el procedimiento del art. 176. -/
  | subsidiaria
  /-- Supuesto de los arts. 42 y 43 no incluido en el art. 182. -/
  | ninguna
  deriving Repr, DecidableEq, BEq

/-- [LGT 182.1], [LGT 182.2] Los párrafos a) y c) del apartado 1 y el apartado 2 del art. 42 dan lugar a
responsabilidad solidaria por las sanciones; los párrafos a), g) y h) del apartado 1 del art. 43, a
responsabilidad subsidiaria. -/
def TipoResponsabilidad182 : SupuestoResponsabilidad → TipoResponsabilidad
  | .art42_1a | .art42_1c | .art42_2 => .solidaria
  | .art43_1a | .art43_1g | .art43_1h => .subsidiaria
  | .otro => .ninguna

/-- [LGT 182.1], [LGT 182.2] Procedimiento para declarar y exigir la responsabilidad: el del art. 175
para la solidaria y el del art. 176 para la subsidiaria; `0` si el supuesto no está en el art. 182. -/
def Procedimiento182 : SupuestoResponsabilidad → Nat
  | .art42_1a | .art42_1c | .art42_2 => 175
  | .art43_1a | .art43_1g | .art43_1h => 176
  | .otro => 0

example : TipoResponsabilidad182 .art42_1a = .solidaria := by decide
example : TipoResponsabilidad182 .art42_2 = .solidaria := by decide
example : TipoResponsabilidad182 .art43_1h = .subsidiaria := by decide
example : TipoResponsabilidad182 .otro = .ninguna := by decide
example : Procedimiento182 .art42_1c = 175 := by decide
example : Procedimiento182 .art43_1g = 176 := by decide

/-- [LGT 182.1] El causante o colaborador activo en la infracción responde solidariamente de la sanción,
que es lo que el art. 42.1.a añade a la deuda. -/
theorem causante_responde_de_la_sancion :
    TipoResponsabilidad182 .art42_1a = .solidaria := by decide

/-- [LGT 182.2] El administrador de hecho o de derecho responde subsidiariamente, no solidariamente. -/
theorem administrador_responde_subsidiariamente :
    TipoResponsabilidad182 .art43_1a = .subsidiaria ∧
      TipoResponsabilidad182 .art43_1a ≠ .solidaria := by decide

/-- [LGT 182.1], [LGT 182.2] La clase de responsabilidad determina el procedimiento: ninguna resolución
puede exigir la sanción de un administrador por el cauce del art. 175. -/
theorem el_procedimiento_sigue_al_tipo :
    Procedimiento182 .art42_1a = 175 ∧ Procedimiento182 .art43_1a = 176 := by decide

/-- [LGT 182.3] Sujetos infractores a efectos de la transmisión de la sanción. -/
inductive SujetoDeLaSancion where
  /-- [LGT 182.3] Persona física infractora: la sanción no se transmite a sus herederos y legatarios. -/
  | personaFisicaInfractora
  /-- [LGT 182.3] Sociedad o entidad disuelta: la sanción se transmite a sus sucesores conforme al
  art. 40. -/
  | sociedadOEntidadDisuelta
  deriving Repr, DecidableEq, BEq

/-- [LGT 182.3] Las sanciones no se transmiten a los herederos y legatarios de las personas físicas
infractoras; las de las sociedades y entidades disueltas se transmiten a sus sucesores en los términos
del art. 40. -/
def SeTransmite182 : SujetoDeLaSancion → Bool
  | .personaFisicaInfractora => false
  | .sociedadOEntidadDisuelta => true

example : SeTransmite182 .personaFisicaInfractora = false := by decide
example : SeTransmite182 .sociedadOEntidadDisuelta = true := by decide

/-- [LGT 182.3] El heredero de la persona física infractora no responde de la sanción, solo de la deuda
tributaria. -/
theorem heredero_no_responde_de_la_sancion :
    SeTransmite182 .personaFisicaInfractora = false := by decide

/-- [LGT 182.3] La sanción solo se transmite cuando el sujeto infractor es una sociedad o entidad
disuelta. -/
theorem transmision_solo_de_sociedades (s : SujetoDeLaSancion) :
    SeTransmite182 s = false ↔ s = .personaFisicaInfractora := by
  cases s <;> decide

/-! ## Art. 183. Concepto y clases de infracciones tributarias -/

/-- [LGT 183.1] Hecho enjuiciado por el concepto de infracción tributaria. -/
structure Hecho183 where
  /-- La conducta es una acción u omisión tipificada. -/
  accionUOmision : Bool := true
  /-- La conducta es dolosa. -/
  dolo : Bool := false
  /-- Grado de negligencia: `0` es ninguna; cualquier grado, por leve que sea, basta. -/
  negligencia : Nat := 1
  /-- La conducta está tipificada y sancionada como infracción en esta u otra ley. -/
  tipificadaYSancionada : Bool := true
  /-- La materia es contrabando, que se rige por su normativa específica. -/
  materiaContrabando : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 183.1], [LGT 183.3] Son infracciones tributarias las acciones u omisiones dolosas o culposas
con cualquier grado de negligencia que estén tipificadas y sancionadas como tales en esta u otra ley. El
contrabando queda fuera: se rige por su normativa específica. -/
def EsInfraccionTributaria183 (h : Hecho183) : Prop :=
  h.accionUOmision = true ∧ (h.dolo = true ∨ 0 < h.negligencia) ∧
    h.tipificadaYSancionada = true ∧ h.materiaContrabando = false

instance (h : Hecho183) : Decidable (EsInfraccionTributaria183 h) := by
  unfold EsInfraccionTributaria183; infer_instance

/-- [LGT 183.1] Un hecho doloso y tipificado es infracción. -/
example : EsInfraccionTributaria183 { dolo := true, negligencia := 0 } := by decide
/-- [LGT 183.1] Un grado leve de negligencia basta: no hace falta dolo. -/
example : EsInfraccionTributaria183 { dolo := false, negligencia := 1 } := by decide
/-- [LGT 183.1] Sin dolo ni negligencia no hay infracción: el hecho no es doloso ni culposo. -/
example : ¬ EsInfraccionTributaria183 { dolo := false, negligencia := 0 } := by decide
/-- [LGT 183.1] Un hecho no tipificado ni sancionado no es infracción, aunque sea doloso. -/
example : ¬ EsInfraccionTributaria183 { dolo := true, tipificadaYSancionada := false } := by decide
/-- [LGT 183.3] El contrabando no se rige por la LGT, aunque la conducta sea dolosa y esté tipificada. -/
example : ¬ EsInfraccionTributaria183 { dolo := true, materiaContrabando := true } := by decide
/-- [LGT 183.1] Lo que no es acción ni omisión no puede ser infracción. -/
example : ¬ EsInfraccionTributaria183 { accionUOmision := false, dolo := true } := by decide

/-- [LGT 183.1] Cualquier grado de negligencia, por leve que sea, es suficiente: la infracción culposa no
requiere dolo. -/
theorem negligencia_leve_basta (h : Hecho183) (hn : 1 ≤ h.negligencia) (ht : h.tipificadaYSancionada = true)
    (ha : h.accionUOmision = true) (hc : h.materiaContrabando = false) :
    EsInfraccionTributaria183 h := by
  unfold EsInfraccionTributaria183
  simp [ha, ht, hc, Nat.lt_of_lt_of_le Nat.zero_lt_one hn]

/-- [LGT 183.1] El dolo no es necesario: un hecho culposo con negligencia probada es infracción. -/
theorem dolo_no_necesario (h : Hecho183) (hn : 0 < h.negligencia) (ht : h.tipificadaYSancionada = true)
    (ha : h.accionUOmision = true) (hc : h.materiaContrabando = false) :
    EsInfraccionTributaria183 h := by
  unfold EsInfraccionTributaria183
  simp [ha, ht, hc, hn]

/-- [LGT 183.1] Sin hecho previo (acción u omisión) no hay infracción por muy doloso que sea el ánimo. -/
theorem sin_conducta_no_hay_infraccion (h : Hecho183) (ha : h.accionUOmision = false) :
    ¬ EsInfraccionTributaria183 h := by
  unfold EsInfraccionTributaria183
  simp [ha]

/-- [LGT 183.2] Las infracciones tributarias se clasifican en leves, graves y muy graves. -/
def clasesInfraccion183 : List CalificacionInfraccion := [.leve, .grave, .muyGrave]

example : clasesInfraccion183.length = 3 := by decide
example : clasesInfraccion183.contains .muyGrave = true := by decide

/-- [LGT 183.2] Son tres las clases y ninguna se repite. -/
theorem tres_clases_de_infraccion :
    clasesInfraccion183 = [.leve, .grave, .muyGrave] ∧ clasesInfraccion183.length = 3 := by decide

/-! ## Art. 184. Calificación de las infracciones tributarias -/

/-- [LGT 184.2] Supuesto de ocultación de datos: falta de declaración, hechos u operaciones inexistentes,
importes falsos u omisión de datos que inciden en la determinación de la deuda. -/
structure Ocultacion184 where
  /-- Se presentó declaración. -/
  presentaDeclaracion : Bool := true
  /-- La declaración incluye hechos u operaciones inexistentes. -/
  hechosInexistentes : Bool := false
  /-- La declaración incluye importes falsos. -/
  importesFalsos : Bool := false
  /-- Se omiten total o parcialmente operaciones, ingresos, rentas, productos o bienes. -/
  omiteOperaciones : Bool := false
  /-- Base de la sanción. -/
  baseSancion : Centimos := 0
  /-- Deuda derivada de la ocultación. -/
  deudaOculta : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 184.2] Hay ocultación cuando concurre alguno de los hechos del precepto —no declarar, incluir
hechos u operaciones inexistentes o importes falsos, omitir operaciones o datos— y la incidencia de la
deuda derivada de la ocultación sobre la base de la sanción es superior al 10 %.

El umbral del 10 % se exige también en la falta de declaración, salvo que el criterio
`umbralOcultacionTambienSinDeclaracion` diga lo contrario. -/
def HayOcultacion184 (o : Ocultacion184) (c : Criterios := {}) : Prop :=
  (o.presentaDeclaracion = false ∨ o.hechosInexistentes = true ∨ o.importesFalsos = true ∨
      o.omiteOperaciones = true) ∧
    (SuperaFraccion o.deudaOculta o.baseSancion 1000 ∨
      (o.presentaDeclaracion = false ∧ c.umbralOcultacionTambienSinDeclaracion = false))

instance (o : Ocultacion184) (c : Criterios) : Decidable (HayOcultacion184 o c) := by
  unfold HayOcultacion184; infer_instance

/-- [LGT 184.2] Una omisión de ingresos del 50 % de la base es ocultación. -/
example : HayOcultacion184
    { importesFalsos := true, baseSancion := euros 1000, deudaOculta := euros 500 } := by decide
/-- [LGT 184.2] El 10 % exacto no supera el umbral: no hay ocultación. -/
example : ¬ HayOcultacion184
    { importesFalsos := true, baseSancion := euros 1000, deudaOculta := euros 100 } := by decide
/-- [LGT 184.2] Un céntimo más del 10 % ya es ocultación. -/
example : HayOcultacion184
    { importesFalsos := true, baseSancion := euros 1000, deudaOculta := euros 100 + 1 } := by decide
/-- [LGT 184.2] La falta de declaración no es ocultación si no incide en más del 10 % de la base de la
sanción. -/
example : ¬ HayOcultacion184
    { presentaDeclaracion := false, baseSancion := euros 1000, deudaOculta := euros 100 } := by decide
/-- [LGT 184.2] Con la lectura contraria, la falta de declaración es ocultación sin umbral. -/
example : HayOcultacion184
    { presentaDeclaracion := false, baseSancion := euros 1000, deudaOculta := euros 100 }
    { umbralOcultacionTambienSinDeclaracion := false } := by decide
/-- [LGT 184.2] Sin ningún hecho de ocultación, una gran diferencia de importes no la produce. -/
example : ¬ HayOcultacion184
    { baseSancion := euros 1000, deudaOculta := euros 900 } := by decide

/-- [LGT 184.2] Con una incidencia del 20 %, la ocultación existe con cualquiera de los valores de
`Criterios`: la bifurcación sobre la falta de declaración no altera los supuestos en que el umbral se supera. -/
theorem la_ocultacion_no_depende_del_criterio (c : Criterios) :
    HayOcultacion184
      { importesFalsos := true, baseSancion := euros 1000, deudaOculta := euros 200 } c := by
  cases c with
  | mk suma plazo umbral => cases suma <;> cases plazo <;> cases umbral <;> decide

/-- [LGT 184.2] A igualdad de hechos, cuanto mayor es la deuda oculta más fácil es superar el 10 %: el
umbral no depende de la cuantía absoluta sino de la proporción. -/
theorem ocultacion_por_proporcion (o : Ocultacion184) (c : Criterios) (mayor : Centimos)
    (h : o.deudaOculta ≤ mayor) (ho : HayOcultacion184 o c) :
    HayOcultacion184 { o with deudaOculta := mayor } c := by
  unfold HayOcultacion184 at *
  rcases ho with ⟨hf, hr | hr⟩
  · exact ⟨hf, Or.inl (SuperaFraccion.mono 1000 h hr)⟩
  · exact ⟨hf, Or.inr hr⟩

/-- [LGT 184.3.a] Clases de anomalías en la contabilidad y en los libros o registros, con `ninguna` para
el caso en que no se aprecia anomalía. -/
inductive ClaseAnomalia184 where
  /-- No se aprecia anomalía. -/
  | ninguna
  /-- [LGT 184.3.a.1.º] Incumplimiento absoluto de la obligación de llevanza de la contabilidad o de los
  libros o registros. -/
  | incumplimientoAbsoluto
  /-- [LGT 184.3.a.2.º] Llevanza de contabilidades distintas que, referidas a una misma actividad y
  ejercicio, no permiten conocer la verdadera situación de la empresa. -/
  | contabilidadesDistintas
  /-- [LGT 184.3.a.3.º] Llevanza incorrecta mediante falsedad de asientos o importes, omisión de
  operaciones o contabilización en cuentas incorrectas. -/
  | llevanzaIncorrecta
  deriving Repr, DecidableEq, BEq

/-- [LGT 184.3.a] Son anomalías sustanciales el incumplimiento absoluto y las contabilidades distintas
por sí solos; la llevanza incorrecta solo si su incidencia supera el 50 % del importe de la base de la
sanción. -/
def EsAnomaliaSustancial184 (a : ClaseAnomalia184) (incidencia baseSancion : Centimos) : Prop :=
  a = .incumplimientoAbsoluto ∨ a = .contabilidadesDistintas ∨
    (a = .llevanzaIncorrecta ∧ SuperaFraccion incidencia baseSancion 5000)

instance (a : ClaseAnomalia184) (incidencia baseSancion : Centimos) :
    Decidable (EsAnomaliaSustancial184 a incidencia baseSancion) := by
  unfold EsAnomaliaSustancial184; infer_instance

/-- [LGT 184.3.a.1.º] El incumplimiento absoluto es anomalía sustancial sin necesidad de porcentaje. -/
example : EsAnomaliaSustancial184 .incumplimientoAbsoluto 0 (euros 1000) := by decide
/-- [LGT 184.3.a.2.º] Las contabilidades distintas son anomalía sustancial por sí solas. -/
example : EsAnomaliaSustancial184 .contabilidadesDistintas 0 (euros 1000) := by decide
/-- [LGT 184.3.a.3.º] La llevanza incorrecta del 50 % exacto no llega al umbral. -/
example : ¬ EsAnomaliaSustancial184 .llevanzaIncorrecta (euros 500) (euros 1000) := by decide
/-- [LGT 184.3.a.3.º] La llevanza incorrecta del 60 % sí supera el 50 %. -/
example : EsAnomaliaSustancial184 .llevanzaIncorrecta (euros 600) (euros 1000) := by decide
/-- [LGT 184.3.a] Sin anomalía no hay medio fraudulento contable. -/
example : ¬ EsAnomaliaSustancial184 .ninguna (euros 900) (euros 1000) := by decide

/-- [LGT 184.3.b] El empleo de facturas, justificantes u otros documentos falsos o falseados es medio
fraudulento si su incidencia supera el 10 % de la base de la sanción. -/
def SonDocumentosFalsos184 (incidencia baseSancion : Centimos) : Prop :=
  SuperaFraccion incidencia baseSancion 1000

instance (incidencia baseSancion : Centimos) : Decidable (SonDocumentosFalsos184 incidencia baseSancion) :=
  inferInstanceAs (Decidable (SuperaFraccion incidencia baseSancion 1000))

/-- [LGT 184.3.b] El 10 % exacto de documentos falsos no es medio fraudulento. -/
example : ¬ SonDocumentosFalsos184 (euros 100) (euros 1000) := by decide
/-- [LGT 184.3.b] El 20 % de documentos falsos sí lo es. -/
example : SonDocumentosFalsos184 (euros 200) (euros 1000) := by decide

/-- [LGT 184.3.c] Utilización de personas o entidades interpuestas: el sujeto hace figurar a nombre de un
tercero, con o sin su consentimiento, la titularidad de bienes, la obtención de rentas o la realización
de operaciones, con la finalidad de ocultar su identidad. -/
structure Interposicion184 where
  /-- Finalidad de ocultar la identidad del sujeto infractor. -/
  finalidadOcultarIdentidad : Bool := false
  /-- Se hizo figurar a nombre de un tercero la titularidad, la renta o la operación. -/
  hizoFigurarTercero : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 184.3.c] Hay interposición cuando concurren la finalidad de ocultar la identidad y el hacer
figurar a un tercero; el consentimiento del tercero es indiferente. -/
def HayInterposicion184 (i : Interposicion184) : Prop :=
  i.finalidadOcultarIdentidad = true ∧ i.hizoFigurarTercero = true

instance (i : Interposicion184) : Decidable (HayInterposicion184 i) := by
  unfold HayInterposicion184; infer_instance

example : HayInterposicion184 { finalidadOcultarIdentidad := true, hizoFigurarTercero := true } :=
  by decide
/-- [LGT 184.3.c] Hacer figurar a un tercero sin finalidad de ocultar la identidad no es interposición. -/
example : ¬ HayInterposicion184 { hizoFigurarTercero := true } := by decide
/-- [LGT 184.3.c] La finalidad de ocultar la identidad sin hacer figurar a un tercero tampoco. -/
example : ¬ HayInterposicion184 { finalidadOcultarIdentidad := true } := by decide

/-- [LGT 184.3] Los tres medios fraudulentos del precepto, con las incidencias que cada uno exige. -/
structure MediosFraudulentos184 where
  /-- [LGT 184.3.a] Clase de anomalía en la contabilidad o en los libros o registros. -/
  anomalia : ClaseAnomalia184 := .ninguna
  /-- [LGT 184.3.a.3.º] Incidencia de la llevanza incorrecta, en céntimos. -/
  incidenciaAnomalia : Centimos := 0
  /-- [LGT 184.3.b] Se emplearon facturas, justificantes u otros documentos falsos o falseados. -/
  documentosFalsos : Bool := false
  /-- [LGT 184.3.b] Incidencia de los documentos falsos, en céntimos. -/
  incidenciaDocumentos : Centimos := 0
  /-- [LGT 184.3.c] Se utilizaron personas o entidades interpuestas. -/
  personasInterpuestas : Bool := false
  /-- [LGT 184.3.c] Finalidad de ocultar la identidad. -/
  finalidadOcultarIdentidad : Bool := false
  /-- [LGT 184.3.c] Se hizo figurar a nombre de un tercero la titularidad, la renta o la operación. -/
  hizoFigurarTercero : Bool := false
  /-- Base de la sanción. -/
  baseSancion : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 184.3] Hay medios fraudulentos cuando concurre cualquiera de los tres del precepto: anomalías
sustanciales en la contabilidad, documentos falsos por encima del 10 % de la base o personas y entidades
interpuestas para ocultar la identidad. -/
def HayMedioFraudulento184 (m : MediosFraudulentos184) : Prop :=
  EsAnomaliaSustancial184 m.anomalia m.incidenciaAnomalia m.baseSancion ∨
    (m.documentosFalsos = true ∧ SonDocumentosFalsos184 m.incidenciaDocumentos m.baseSancion) ∨
      (m.personasInterpuestas = true ∧ m.finalidadOcultarIdentidad = true ∧
        m.hizoFigurarTercero = true)

instance (m : MediosFraudulentos184) : Decidable (HayMedioFraudulento184 m) := by
  unfold HayMedioFraudulento184; infer_instance

/-- [LGT 184.3.a] Las anomalías sustanciales en la contabilidad son medio fraudulento. -/
example : HayMedioFraudulento184 { anomalia := .contabilidadesDistintas } := by decide
/-- [LGT 184.3.b] Los documentos falsos del 30 % son medio fraudulento. -/
example : HayMedioFraudulento184
    { documentosFalsos := true, incidenciaDocumentos := euros 300, baseSancion := euros 1000 } :=
  by decide
/-- [LGT 184.3.b] Los documentos falsos del 10 % exacto no llegan al umbral. -/
example : ¬ HayMedioFraudulento184
    { documentosFalsos := true, incidenciaDocumentos := euros 100, baseSancion := euros 1000 } :=
  by decide
/-- [LGT 184.3.c] Las personas interpuestas con finalidad de ocultar la identidad son medio
fraudulento. -/
example : HayMedioFraudulento184
    { personasInterpuestas := true, finalidadOcultarIdentidad := true,
      hizoFigurarTercero := true } := by decide
/-- [LGT 184.3] Sin ninguno de los tres medios no hay medio fraudulento. -/
example : ¬ HayMedioFraudulento184
    { anomalia := .llevanzaIncorrecta, incidenciaAnomalia := euros 400,
      baseSancion := euros 1000 } := by decide

/-- [LGT 184.3] El medio fraudulento no depende de la cuantía de la base sino de la proporción: subir la
base sin tocar los documentos puede dejar de apreciarlo. -/
theorem el_medio_fraudulento_es_proporcional :
    HayMedioFraudulento184
        { documentosFalsos := true, incidenciaDocumentos := euros 300,
          baseSancion := euros 1000 } ∧
      ¬ HayMedioFraudulento184
        { documentosFalsos := true, incidenciaDocumentos := euros 300,
          baseSancion := euros 3000 } := by decide

/-- [LGT 184.3.a.3.º], [LGT 184.3.b] Los dos umbrales del artículo son distintos: el 50 % para la
llevanza incorrecta y el 10 % para los documentos falsos, de modo que una incidencia del 30 % es medio
fraudulento documental y no contable. -/
theorem umbrales_distintos_del_art184 :
    ¬ EsAnomaliaSustancial184 .llevanzaIncorrecta (euros 300) (euros 1000) ∧
      SonDocumentosFalsos184 (euros 300) (euros 1000) := by decide

/-- [LGT 184.1] Cada infracción tributaria se califica de forma unitaria como leve, grave o muy grave,
según lo dispuesto en cada caso en los arts. 191 a 206. La primera calificación es obligatoria, de modo
que no puede haber una infracción sin clase. -/
structure Calificaciones184 where
  /-- Calificación de la primera infracción apreciada. -/
  primera : CalificacionInfraccion
  /-- Calificaciones de las demás infracciones apreciadas. -/
  resto : List CalificacionInfraccion := []
  deriving Repr

/-- Grado de gravedad de una calificación, para ordenarlas. -/
def gravedad184 : CalificacionInfraccion → Nat
  | .leve => 0
  | .grave => 1
  | .muyGrave => 2

/-- Calificación más grave de una lista, partiendo de una calificación acumulada. -/
def calificacionMasGrave (acc : CalificacionInfraccion) (cs : List CalificacionInfraccion) :
    CalificacionInfraccion :=
  cs.foldl (fun acc c => if gravedad184 acc ≤ gravedad184 c then c else acc) acc

/-- [LGT 184.1] Calificación unitaria: una sola clase para la infracción, la más grave de las
concurrentes, sin que la apreciación de una clase menor rebaje la mayor. -/
def CalificacionUnitaria184 (cs : Calificaciones184) : CalificacionInfraccion :=
  calificacionMasGrave cs.primera cs.resto

example : CalificacionUnitaria184 ⟨.leve, [.grave, .leve]⟩ = .grave := by decide
example : CalificacionUnitaria184 ⟨.leve, []⟩ = .leve := by decide
example : CalificacionUnitaria184 ⟨.grave, [.leve, .muyGrave]⟩ = .muyGrave := by decide

/-- La calificación acumulada nunca queda por debajo de la de partida. -/
theorem calificacionMasGrave_ge (acc : CalificacionInfraccion)
    (cs : List CalificacionInfraccion) :
    gravedad184 acc ≤ gravedad184 (calificacionMasGrave acc cs) := by
  induction cs generalizing acc with
  | nil => exact Nat.le_refl _
  | cons c l ih =>
    have hstep : gravedad184 acc ≤
        gravedad184 (if gravedad184 acc ≤ gravedad184 c then c else acc) := by
      split
      · rename_i h; exact h
      · exact Nat.le_refl _
    exact Nat.le_trans hstep (ih _)

/-- [LGT 184.1] La calificación unitaria nunca es más leve que la primera apreciada. -/
theorem calificacion_unitaria_no_rebaja (cs : Calificaciones184) :
    gravedad184 cs.primera ≤ gravedad184 (CalificacionUnitaria184 cs) :=
  calificacionMasGrave_ge cs.primera cs.resto

/-- [LGT 184.1] Con una sola infracción no hay nada que unificar: la calificación es la suya. -/
theorem calificacion_unitaria_de_una (a : CalificacionInfraccion) :
    CalificacionUnitaria184 ⟨a, []⟩ = a := rfl

/-- [LGT 184.1] En las multas proporcionales la sanción se aplica sobre la totalidad de la base de la
sanción, salvo en el supuesto del art. 191.6, cuya base el precepto no fija y se recibe como parámetro. -/
def BaseSancion184 (baseTotal baseArt1916 : Centimos) (supuestoArt1916 : Bool) : Centimos :=
  if supuestoArt1916 then baseArt1916 else baseTotal

example : BaseSancion184 (euros 1000) (euros 400) false = euros 1000 := by decide
example : BaseSancion184 (euros 1000) (euros 400) true = euros 400 := by decide

/-- [LGT 184.1] Fuera del supuesto del art. 191.6 la sanción se aplica sobre la totalidad de la base de la
sanción. -/
theorem base_sancion_sin_excepcion (total base1916 : Centimos) :
    BaseSancion184 total base1916 false = total := by
  simp only [BaseSancion184, Bool.false_eq_true, ite_false]

/-- [LGT 184.1] En el supuesto del art. 191.6 la base de la sanción es la que ese apartado fija, que el
precepto recibe como dato. -/
theorem base_sancion_con_excepcion (total base1916 : Centimos) :
    BaseSancion184 total base1916 true = base1916 := by
  simp only [BaseSancion184, ite_true]

/-- [LGT 184.1] La base de la sanción del supuesto del art. 191.6 no puede exceder la total: la excepción
reduce la base, no la amplía. -/
theorem base_sancion_1916_no_excede (total base1916 : Centimos) (h : base1916 ≤ total) (s : Bool) :
    BaseSancion184 total base1916 s ≤ total := by
  unfold BaseSancion184
  split
  · exact h
  · exact Nat.le_refl total

/-! ## Art. 185. Clases de sanciones tributarias -/

/-- [LGT 185.1], [LGT 185.2] Clases de sanciones tributarias: las pecuniarias, que consisten en multa
fija o proporcional, y las no pecuniarias, que son de carácter accesorio. -/
inductive ClaseSancion where
  /-- [LGT 185.2] Multa fija. -/
  | multaFija
  /-- [LGT 185.2] Multa proporcional. -/
  | multaProporcional
  /-- [LGT 185.1] Sanción no pecuniaria de carácter accesorio. -/
  | noPecuniariaAccesoria
  deriving Repr, DecidableEq, BEq

/-- [LGT 185.1], [LGT 185.2] Las multas fija y proporcional son sanciones pecuniarias; la no pecuniaria
no lo es. -/
def EsPecuniaria185 : ClaseSancion → Bool
  | .multaFija => true
  | .multaProporcional => true
  | .noPecuniariaAccesoria => false

/-- [LGT 185.1] Las sanciones no pecuniarias son accesorias: no hay sanción no pecuniaria principal. -/
def EsAccesoria185 : ClaseSancion → Bool
  | .multaFija => false
  | .multaProporcional => false
  | .noPecuniariaAccesoria => true

example : EsPecuniaria185 .multaFija = true := by decide
example : EsPecuniaria185 .multaProporcional = true := by decide
example : EsPecuniaria185 .noPecuniariaAccesoria = false := by decide
example : EsAccesoria185 .noPecuniariaAccesoria = true := by decide

/-- [LGT 185.1] La clasificación es excluyente: la sanción no pecuniaria es la única accesoria y ninguna
sanción es a la vez pecuniaria y accesoria. -/
theorem pecuniaria_y_accesoria_excluyentes (c : ClaseSancion) :
    EsPecuniaria185 c = true ↔ EsAccesoria185 c = false := by
  cases c <;> decide

/-- [LGT 185.1] Toda sanción no pecuniaria es accesoria: no puede imponerse como sanción principal. -/
theorem no_pecuniaria_siempre_accesoria (c : ClaseSancion) (h : EsPecuniaria185 c = false) :
    EsAccesoria185 c = true := by
  cases c <;> simp_all [EsPecuniaria185, EsAccesoria185]

/-! ## Art. 186. Sanciones no pecuniarias por infracciones graves o muy graves -/

/-- [LGT 186.1] Umbral de 30.000 euros del apartado 1. -/
def umbral1861 : Centimos := euros 30000

/-- [LGT 186.2] Umbral de 60.000 euros del apartado 2. -/
def umbral1862 : Centimos := euros 60000

/-- [LGT 186.2] Segundo escalón de 150.000 euros del apartado 2. -/
def umbral1862b : Centimos := euros 150000

/-- [LGT 186.2] Tercer escalón de 300.000 euros del apartado 2. -/
def umbral1862c : Centimos := euros 300000

/-- [LGT 186.1] Plazo de la pérdida de subvenciones, ayudas y beneficios fiscales de carácter rogado y de
la prohibición de contratar del apartado 1: un año si la infracción fue grave y dos si fue muy grave. -/
def plazoAnios1861 : CalificacionInfraccion → Nat
  | .leve => 0
  | .grave => 1
  | .muyGrave => 2

/-- [LGT 186.1] Proceden las accesorias del apartado 1 cuando la multa por infracción grave o muy grave es
de importe igual o superior a 30.000 euros y se ha utilizado el criterio de graduación de comisión
repetida de infracciones tributarias. -/
def ProcedeAccesoria1861 (multa : Centimos) (c : CalificacionInfraccion) (repetida : Bool) : Prop :=
  c ≠ .leve ∧ umbral1861 ≤ multa ∧ repetida = true

instance (multa : Centimos) (c : CalificacionInfraccion) (repetida : Bool) :
    Decidable (ProcedeAccesoria1861 multa c repetida) := by
  unfold ProcedeAccesoria1861; infer_instance

/-- [LGT 186.2] Proceden las accesorias del apartado 2 cuando la multa por infracción muy grave es de
importe igual o superior a 60.000 euros y se ha utilizado el criterio de comisión repetida. -/
def ProcedeAccesoria1862 (multa : Centimos) (c : CalificacionInfraccion) (repetida : Bool) : Prop :=
  c = .muyGrave ∧ umbral1862 ≤ multa ∧ repetida = true

instance (multa : Centimos) (c : CalificacionInfraccion) (repetida : Bool) :
    Decidable (ProcedeAccesoria1862 multa c repetida) := by
  unfold ProcedeAccesoria1862; infer_instance

/-- [LGT 186.2] Plazo de la pérdida de subvenciones y de la prohibición de contratar del apartado 2: tres,
cuatro o cinco años según que el importe de la sanción sea igual o superior a 60.000, 150.000 o 300.000
euros, respectivamente. -/
def plazoAnios1862 (multa : Centimos) : Nat :=
  if umbral1862c ≤ multa then 5 else if umbral1862b ≤ multa then 4 else 3

/-- [LGT 186.1], [LGT 186.2] Plazo de las sanciones accesorias de los apartados 1 y 2, con la lectura
sobre el desplazamiento del apartado 2 que fija `Criterios.plazo1862DesplazaA1861`. -/
def PlazoAccesoria186 (multa : Centimos) (c : CalificacionInfraccion) (repetida : Bool)
    (crit : Criterios := {}) : Nat :=
  if ProcedeAccesoria1862 multa c repetida && crit.plazo1862DesplazaA1861 then plazoAnios1862 multa
  else if ProcedeAccesoria1861 multa c repetida then plazoAnios1861 c
  else 0

/-- [LGT 186.1] Una multa de 30.000 euros por infracción grave con comisión repetida da un año de
pérdida de subvenciones y de prohibición de contratar. -/
example : PlazoAccesoria186 (euros 30000) .grave true = 1 := by decide
/-- [LGT 186.1] La misma multa por infracción muy grave da dos años. -/
example : PlazoAccesoria186 (euros 30000) .muyGrave true = 2 := by decide
/-- [LGT 186.1] Por debajo de 30.000 euros no hay accesorias. -/
example : PlazoAccesoria186 (euros 29999) .grave true = 0 := by decide
/-- [LGT 186.1] Sin el criterio de comisión repetida no hay accesorias. -/
example : PlazoAccesoria186 (euros 30000) .grave false = 0 := by decide
/-- [LGT 186.1] La infracción leve no admite las accesorias del artículo, por grande que sea la multa. -/
example : PlazoAccesoria186 (euros 100000) .leve true = 0 := by decide
/-- [LGT 186.2] Con 60.000 euros y una infracción muy grave el plazo pasa a tres años. -/
example : PlazoAccesoria186 (euros 60000) .muyGrave true = 3 := by decide
/-- [LGT 186.2] Con 150.000 euros el plazo es de cuatro años. -/
example : PlazoAccesoria186 (euros 150000) .muyGrave true = 4 := by decide
/-- [LGT 186.2] Con 300.000 euros el plazo es de cinco años. -/
example : PlazoAccesoria186 (euros 300000) .muyGrave true = 5 := by decide
/-- [LGT 186.1], [LGT 186.2] Una muy grave de 40.000 euros no llega al umbral del apartado 2 y se queda en
los dos años del apartado 1. -/
example : PlazoAccesoria186 (euros 40000) .muyGrave true = 2 := by decide
/-- [LGT 186] Con la lectura que no desplaza el apartado 1, la multa de 70.000 euros se queda en dos
años. -/
example : PlazoAccesoria186 (euros 70000) .muyGrave true { plazo1862DesplazaA1861 := false } = 2 :=
  by decide

/-- [LGT 186.2] Los dos umbrales del artículo son distintos: 30.000 euros para el apartado 1 y 60.000 para
el apartado 2, de modo que una multa muy grave de 40.000 euros tiene dos años y una de 60.000, tres. -/
theorem los_dos_umbrales_del_art186 :
    PlazoAccesoria186 (euros 40000) .muyGrave true = 2 ∧
      PlazoAccesoria186 (euros 60000) .muyGrave true = 3 := by decide

/-- [LGT 186.1] La infracción leve nunca lleva las accesorias del artículo, sea cual sea el importe de la
multa y aunque concurra la comisión repetida. -/
theorem leve_sin_accesorias (multa : Centimos) (repetida : Bool) :
    PlazoAccesoria186 multa .leve repetida = 0 := by
  unfold PlazoAccesoria186 ProcedeAccesoria1862 ProcedeAccesoria1861
  simp

/-- [LGT 186.2] El plazo del apartado 2 crece con el importe de la sanción: 3, 4 y 5 años. -/
theorem plazo1862_escala :
    plazoAnios1862 (euros 60000) = 3 ∧ plazoAnios1862 (euros 150000) = 4 ∧
      plazoAnios1862 (euros 300000) = 5 ∧ plazoAnios1862 (euros 1000000) = 5 := by decide

/-- [LGT 186.2] El plazo del apartado 2 nunca baja de tres años cuando procede. -/
theorem plazo1862_minimo_tres (multa : Centimos) : 3 ≤ plazoAnios1862 multa := by
  unfold plazoAnios1862
  split
  · omega
  · split
    · omega
    · omega

/-- [LGT 186.3] Profesión a efectos de la suspensión del ejercicio de profesiones oficiales. -/
structure Profesion1863 where
  /-- Es registrador de la propiedad o mercantil, o notario. -/
  registradorONotario : Bool := false
  /-- Ejerce funciones públicas. -/
  ejerceFuncionesPublicas : Bool := false
  /-- Percibe directamente haberes del Estado, comunidades autónomas, entidades locales u otras entidades
  de derecho público. -/
  percibeHaberesPublicos : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 186.3] Son profesiones oficiales las desempeñadas por registradores de la propiedad y
mercantiles, notarios y todos aquellos que, ejerciendo funciones públicas, no perciban directamente
haberes del Estado, comunidades autónomas, entidades locales u otras entidades de derecho público. -/
def EsProfesionOficial1863 (p : Profesion1863) : Prop :=
  p.registradorONotario = true ∨
    (p.ejerceFuncionesPublicas = true ∧ p.percibeHaberesPublicos = false)

instance (p : Profesion1863) : Decidable (EsProfesionOficial1863 p) := by
  unfold EsProfesionOficial1863; infer_instance

example : EsProfesionOficial1863 { registradorONotario := true } := by decide
example : EsProfesionOficial1863
    { ejerceFuncionesPublicas := true, percibeHaberesPublicos := false } := by decide
/-- [LGT 186.3] Quien ejerce funciones públicas y percibe haberes del Estado no es profesión oficial. -/
example : ¬ EsProfesionOficial1863
    { ejerceFuncionesPublicas := true, percibeHaberesPublicos := true } := by decide
/-- [LGT 186.3] El notario lo es por el propio precepto, aunque perciba haberes públicos por otra
actividad. -/
example : EsProfesionOficial1863
    { registradorONotario := true, percibeHaberesPublicos := true } := by decide
example : ¬ EsProfesionOficial1863 {} := by decide

/-- [LGT 186.3] Meses de suspensión del ejercicio de profesiones oficiales, empleo o cargo público: tres
meses si se han desatendido tres requerimientos del art. 203, y doce si además se impuso la misma sanción
accesoria por resolución firme en vía administrativa dentro de los cuatro años anteriores. -/
def MesesSuspension1863 (requerimientosDesatendidos : Nat) (accesoriaPreviaFirme : Bool) : Nat :=
  if requerimientosDesatendidos < 3 then 0 else if accesoriaPreviaFirme then 12 else 3

/-- [LGT 186.3] Tres requerimientos desatendidos abren la suspensión de tres meses. -/
example : MesesSuspension1863 3 false = 3 := by decide
/-- [LGT 186.3] Dos requerimientos no llegan al umbral. -/
example : MesesSuspension1863 2 false = 0 := by decide
/-- [LGT 186.3] Con la sanción accesoria previa firme la suspensión es de doce meses. -/
example : MesesSuspension1863 3 true = 12 := by decide

/-- [LGT 186.3] La suspensión exige los tres requerimientos: sin ellos no hay sanción accesoria, ni
siquiera con el antecedente firme. -/
theorem suspension_exige_tres_requerimientos (previa : Bool) :
    MesesSuspension1863 2 previa = 0 := by
  unfold MesesSuspension1863
  simp

/-- [LGT 186.3] La reincidencia duplica el plazo: doce meses frente a tres. -/
theorem reincidencia_duplica_la_suspension :
    MesesSuspension1863 3 false = 3 ∧ MesesSuspension1863 3 true = 12 := by decide

/-- [LGT 186.4] Proceden las accesorias del apartado 1 cuando se impone la sanción del art. 202.3 (comunicar
datos falsos o falseados en las solicitudes de número de identificación fiscal), con los requisitos del
apartado 1.

Interpretación: el apartado 4 amplía el supuesto de hecho a la sanción del art. 202.3, pero no rebaja los
requisitos del apartado 1 —multa de 30.000 euros o más por infracción grave o muy grave y comisión
repetida—, porque remite a «las sanciones accesorias previstas en el apartado 1 de este artículo», con su
presupuesto.
Caso: una sanción del art. 202.3 de 40.000 euros por infracción muy grave sin comisión repetida no lleva
la pérdida de subvenciones del apartado 1; con comisión repetida sí.
Fuente: [LGT 186.1] y [LGT 186.4] del texto consolidado del BOE-A-2003-23186 (el apartado 4 remite al
apartado 1 sin enunciar requisitos propios). -/
def ProcedeAccesoria1864 (multa : Centimos) (c : CalificacionInfraccion) (repetida sancion2023 : Bool) :
    Prop :=
  sancion2023 = true ∧ ProcedeAccesoria1861 multa c repetida

instance (multa : Centimos) (c : CalificacionInfraccion) (repetida sancion2023 : Bool) :
    Decidable (ProcedeAccesoria1864 multa c repetida sancion2023) := by
  unfold ProcedeAccesoria1864; infer_instance

example : ProcedeAccesoria1864 (euros 50000) .muyGrave true true := by decide
example : ¬ ProcedeAccesoria1864 (euros 50000) .muyGrave false true := by decide
example : ¬ ProcedeAccesoria1864 (euros 50000) .muyGrave true false := by decide

/-- [LGT 186.4] La sanción del art. 202.3 no lleva las accesorias del apartado 1 si no se dan los
requisitos de este: la remisión del apartado 4 no los suprime. -/
theorem la_remision_del_1864_no_suprime_requisitos :
    ¬ ProcedeAccesoria1864 (euros 50000) .muyGrave false true := by decide

/-! ## Art. 187. Criterios de graduación de las sanciones tributarias -/

/-- [LGT 187.1] Criterios de graduación: las sanciones se gradúan «exclusivamente» conforme a los cuatro
del apartado 1, en la medida en que resulten aplicables. -/
inductive CriterioGraduacion where
  /-- [LGT 187.1.a] Comisión repetida de infracciones tributarias. -/
  | comisionRepetida
  /-- [LGT 187.1.b] Perjuicio económico para la Hacienda Pública. -/
  | perjuicioEconomico
  /-- [LGT 187.1.c] Incumplimiento sustancial de la obligación de facturación o documentación. -/
  | incumplimientoFacturacion
  /-- [LGT 187.1.d] Acuerdo o conformidad del interesado. -/
  | acuerdoConformidad
  deriving Repr, DecidableEq, BEq

/-- [LGT 187.1] Los cuatro criterios del apartado 1 y solo esos. -/
def criterios187 : List CriterioGraduacion :=
  [.comisionRepetida, .perjuicioEconomico, .incumplimientoFacturacion, .acuerdoConformidad]

example : criterios187.length = 4 := by decide
example : criterios187.contains .perjuicioEconomico = true := by decide

/-- [LGT 187.1] Antecedente sancionador del criterio de comisión repetida. -/
structure AntecedenteSancionador where
  /-- La sanción anterior es firme en vía administrativa. -/
  firme : Bool := false
  /-- La sanción anterior lo fue por una infracción de la misma naturaleza. -/
  mismaNaturaleza : Bool := true
  /-- Fecha de la resolución firme en vía administrativa. -/
  fechaResolucion : Fecha := ⟨2000, 1, 1⟩
  /-- Calificación de la infracción anterior. -/
  calificacion : CalificacionInfraccion := .leve
  deriving Repr, DecidableEq

/-- [LGT 187.1.a] Se entiende producida la comisión repetida cuando el sujeto infractor hubiera sido
sancionado por una infracción de la misma naturaleza —leve, grave o muy grave— en virtud de resolución
firme en vía administrativa dentro de los cuatro años anteriores a la comisión de la infracción. -/
def RepiteInfraccion187 (a : AntecedenteSancionador) (fechaComision : Fecha) : Prop :=
  a.firme = true ∧ a.mismaNaturaleza = true ∧ DentroDeAnios 4 a.fechaResolucion fechaComision

instance (a : AntecedenteSancionador) (fechaComision : Fecha) :
    Decidable (RepiteInfraccion187 a fechaComision) := by
  unfold RepiteInfraccion187; infer_instance

/-- [LGT 187.1.a] Incremento de la sanción mínima por comisión repetida: cinco puntos porcentuales si la
infracción anterior fue leve, quince si grave y veinticinco si muy grave. -/
def puntosComisionRepetida : CalificacionInfraccion → Nat
  | .leve => 5
  | .grave => 15
  | .muyGrave => 25

/-- [LGT 187.1.a] Puntos que aporta el criterio de comisión repetida, cero si no concurre. -/
def puntosRepeticion187 (a : AntecedenteSancionador) (fechaComision : Fecha) : Nat :=
  if RepiteInfraccion187 a fechaComision then puntosComisionRepetida a.calificacion else 0

/-- [LGT 187.1.a] Una sanción firme de 1 de marzo de 2020 alcanza a una infracción cometida el mismo día
de 2024: el cuarto año está dentro del plazo. -/
example : RepiteInfraccion187 { firme := true, fechaResolucion := ⟨2020, 3, 1⟩ } ⟨2024, 3, 1⟩ :=
  by decide
/-- [LGT 187.1.a] Un día más allá de los cuatro años ya no alcanza. -/
example : ¬ RepiteInfraccion187 { firme := true, fechaResolucion := ⟨2020, 3, 1⟩ } ⟨2024, 3, 2⟩ :=
  by decide
/-- [LGT 187.1.a] Sin resolución firme en vía administrativa no hay comisión repetida. -/
example : ¬ RepiteInfraccion187 { fechaResolucion := ⟨2023, 3, 1⟩ } ⟨2024, 3, 1⟩ := by decide
/-- [LGT 187.1.a] Sin infracción de la misma naturaleza tampoco. -/
example : ¬ RepiteInfraccion187
    { firme := true, mismaNaturaleza := false, fechaResolucion := ⟨2023, 3, 1⟩ } ⟨2024, 3, 1⟩ :=
  by decide
/-- [LGT 187.1.a] Una resolución posterior a la infracción no puede ser su antecedente. -/
example : ¬ RepiteInfraccion187 { firme := true, fechaResolucion := ⟨2025, 3, 1⟩ } ⟨2024, 3, 1⟩ :=
  by decide
/-- [LGT 187.1.a] La infracción anterior leve aporta cinco puntos. -/
example : puntosRepeticion187
    { firme := true, fechaResolucion := ⟨2023, 3, 1⟩, calificacion := .leve } ⟨2024, 3, 1⟩ = 5 :=
  by decide
/-- [LGT 187.1.a] La grave aporta quince. -/
example : puntosRepeticion187
    { firme := true, fechaResolucion := ⟨2023, 3, 1⟩, calificacion := .grave } ⟨2024, 3, 1⟩ = 15 :=
  by decide
/-- [LGT 187.1.a] La muy grave aporta veinticinco. -/
example : puntosRepeticion187
    { firme := true, fechaResolucion := ⟨2023, 3, 1⟩, calificacion := .muyGrave } ⟨2024, 3, 1⟩ = 25 :=
  by decide

/-- [LGT 187.1.a] A igualdad de antecedente, más gravedad de la infracción anterior supone más incremento:
5, 15 y 25 puntos. -/
theorem repeticion_crece_con_la_gravedad :
    puntosComisionRepetida .leve = 5 ∧ puntosComisionRepetida .grave = 15 ∧
      puntosComisionRepetida .muyGrave = 25 := by decide

/-- [LGT 187.1.a] El cuarto año es el límite: dos antecedentes que solo se diferencian en un día caen a
lados distintos del plazo. -/
theorem el_cuarto_anio_es_el_limite :
    RepiteInfraccion187 { firme := true, fechaResolucion := ⟨2020, 6, 15⟩ } ⟨2024, 6, 15⟩ ∧
      ¬ RepiteInfraccion187 { firme := true, fechaResolucion := ⟨2020, 6, 15⟩ } ⟨2024, 6, 16⟩ :=
  by decide

/-- [LGT 187.1.a] Infracciones de la misma naturaleza: las previstas en un mismo artículo del capítulo III
del título IV; y las de los arts. 191, 192 y 193 se consideran todas ellas de la misma naturaleza. -/
def MismaNaturaleza187 (a b : Nat) : Prop :=
  a = b ∨ (191 ≤ a ∧ a ≤ 193 ∧ 191 ≤ b ∧ b ≤ 193)

instance (a b : Nat) : Decidable (MismaNaturaleza187 a b) := by
  unfold MismaNaturaleza187; infer_instance

example : MismaNaturaleza187 194 194 := by decide
example : MismaNaturaleza187 191 193 := by decide
example : MismaNaturaleza187 193 192 := by decide
example : ¬ MismaNaturaleza187 191 194 := by decide
example : ¬ MismaNaturaleza187 194 195 := by decide

/-- [LGT 187.1.a] La regla especial del precepto: las infracciones de los arts. 191, 192 y 193 son de la
misma naturaleza aunque estén en artículos distintos. -/
theorem los_arts_191_192_y_193_son_de_la_misma_naturaleza :
    MismaNaturaleza187 191 192 ∧ MismaNaturaleza187 192 193 ∧ MismaNaturaleza187 191 193 := by decide

/-- [LGT 187.1.a] La asimilación no alcanza a los artículos siguientes: la infracción del art. 194 no es de
la misma naturaleza que la del 191. -/
theorem la_asimilacion_se_acaba_en_el_193 : ¬ MismaNaturaleza187 191 194 := by decide

/-- [LGT 187.1.b] Incremento de la sanción mínima por perjuicio económico para la Hacienda Pública, que se
determina por el porcentaje resultante de la relación entre la base de la sanción y la cuantía total que
hubiera debido ingresarse en la autoliquidación o, en su caso, el importe de la devolución inicialmente
obtenida.

| Perjuicio económico | Incremento (puntos) |
| --- | --- |
| superior al 10 % e inferior o igual al 25 % | 10 |
| superior al 25 % e inferior o igual al 50 % | 15 |
| superior al 50 % e inferior o igual al 75 % | 20 |
| superior al 75 % | 25 |

La escala se escribe como suma de tramos para que cada umbral sea exacto: el 10 % no suma nada, el 25 %
suma 10 y el 75 % suma 20. -/
def puntosPerjuicio (base debia : Centimos) : Nat :=
  (if SuperaFraccion base debia 1000 then 10 else 0) +
    (if SuperaFraccion base debia 2500 then 5 else 0) +
      (if SuperaFraccion base debia 5000 then 5 else 0) +
        (if SuperaFraccion base debia 7500 then 5 else 0)

/-- [LGT 187.1.b] Un perjuicio del 50 % exacto se queda en el tramo «superior al 25 % e inferior o igual
al 50 %»: quince puntos. -/
example : puntosPerjuicio (euros 500) (euros 1000) = 15 := by decide
/-- [LGT 187.1.b] Un perjuicio del 10 % exacto no llega al primer tramo: no hay incremento. -/
example : puntosPerjuicio (euros 100) (euros 1000) = 0 := by decide
/-- [LGT 187.1.b] El 10 % superado en un céntimo ya da diez puntos. -/
example : puntosPerjuicio (euros 100 + 1) (euros 1000) = 10 := by decide
/-- [LGT 187.1.b] El 25 % exacto se queda en diez puntos; el 25 % superado, en quince. -/
example : puntosPerjuicio (euros 250) (euros 1000) = 10 ∧
    puntosPerjuicio (euros 250 + 1) (euros 1000) = 15 := by decide
/-- [LGT 187.1.b] El 50 % superado da veinte puntos. -/
example : puntosPerjuicio (euros 501) (euros 1000) = 20 := by decide
/-- [LGT 187.1.b] El 75 % exacto se queda en veinte puntos; el 75 % superado, en veinticinco. -/
example : puntosPerjuicio (euros 750) (euros 1000) = 20 ∧
    puntosPerjuicio (euros 751) (euros 1000) = 25 := by decide
/-- [LGT 187.1.b] Sin base de la sanción no hay perjuicio que graduar. -/
example : puntosPerjuicio 0 (euros 1000) = 0 := by decide

/-- [LGT 187.1.b] Ningún perjuicio económico pasa de veinticinco puntos. -/
theorem puntosPerjuicio_le_25 (base debia : Centimos) : puntosPerjuicio base debia ≤ 25 := by
  unfold puntosPerjuicio
  split <;> split <;> split <;> split <;> omega

/-- [LGT 187.1.b] Por debajo del 10 % no hay incremento por perjuicio económico. -/
theorem puntosPerjuicio_cero_hasta_el_diez (base debia : Centimos)
    (h : NoSuperaFraccion base debia 1000) : puntosPerjuicio base debia = 0 := by
  have h1 : ¬ SuperaFraccion base debia 1000 := (no_supera_iff base debia 1000).mp h
  have h25 : ¬ SuperaFraccion base debia 2500 :=
    fun hs => h1 (SuperaFraccion.mono_umbral (by decide : 1000 ≤ 2500) hs)
  have h50 : ¬ SuperaFraccion base debia 5000 :=
    fun hs => h1 (SuperaFraccion.mono_umbral (by decide : 1000 ≤ 5000) hs)
  have h75 : ¬ SuperaFraccion base debia 7500 :=
    fun hs => h1 (SuperaFraccion.mono_umbral (by decide : 1000 ≤ 7500) hs)
  unfold puntosPerjuicio
  rw [ite_eq_right h1, ite_eq_right h25, ite_eq_right h50, ite_eq_right h75]

/-- [LGT 187.1.b] El incremento por perjuicio no decrece al crecer la base de la sanción: un perjuicio
mayor nunca gradúa menos. -/
theorem puntosPerjuicio_monotono (a b debia : Centimos) (h : a ≤ b) :
    puntosPerjuicio a debia ≤ puntosPerjuicio b debia := by
  have paso : ∀ (pb umbral : PuntosBasicos), (if SuperaFraccion a debia pb then umbral else 0) ≤
      (if SuperaFraccion b debia pb then umbral else 0) := by
    intro pb umbral
    by_cases ha : SuperaFraccion a debia pb
    · have hb : SuperaFraccion b debia pb := SuperaFraccion.mono pb h ha
      rw [ite_eq_left ha, ite_eq_left hb]
      exact Nat.le_refl umbral
    · rw [ite_eq_right ha]
      exact Nat.zero_le _
  have h1 := paso 1000 10
  have h25 := paso 2500 5
  have h50 := paso 5000 5
  have h75 := paso 7500 5
  unfold puntosPerjuicio
  exact Nat.add_le_add (Nat.add_le_add (Nat.add_le_add h1 h25) h50) h75

/-- [LGT 187.1.b] Con un perjuicio superior al 75 % el incremento es de veinticinco puntos, el máximo del
precepto. -/
theorem perjuicio_maximo (base debia : Centimos) (h : SuperaFraccion base debia 7500) :
    puntosPerjuicio base debia = 25 := by
  have h10 : SuperaFraccion base debia 1000 :=
    SuperaFraccion.mono_umbral (by decide : 1000 ≤ 7500) h
  have h25 : SuperaFraccion base debia 2500 :=
    SuperaFraccion.mono_umbral (by decide : 2500 ≤ 7500) h
  have h50 : SuperaFraccion base debia 5000 :=
    SuperaFraccion.mono_umbral (by decide : 5000 ≤ 7500) h
  unfold puntosPerjuicio
  rw [ite_eq_left h10, ite_eq_left h25, ite_eq_left h50, ite_eq_left h]

/-- [LGT 187.1.b] El perjuicio económico se determina también por relación con el importe de la devolución
inicialmente obtenida, no solo con la cuantía que hubiera debido ingresarse: el precepto ofrece las dos
magnitudes como denominador alternativo. -/
inductive Denominador187 where
  /-- Cuantía total que hubiera debido ingresarse en la autoliquidación o por la adecuada declaración. -/
  | cuantiaDebidaEnLaAutoliquidacion
  /-- Importe de la devolución inicialmente obtenida. -/
  | importeDeLaDevolucionObtenida
  deriving Repr, DecidableEq, BEq

/-- [LGT 187.1.b] Puntos del perjuicio con el denominador que corresponda al tipo de infracción: la escala de
cuatro tramos es la misma en los dos casos, de modo que el denominador solo elige con qué importe se compara. -/
def puntosPerjuicioDe (_denominador : Denominador187) (base importe : Centimos) : Nat :=
  puntosPerjuicio base importe

/-- [LGT 187.1.b] La escala del perjuicio es la misma con los dos denominadores del precepto. -/
example : puntosPerjuicioDe .importeDeLaDevolucionObtenida (euros 300) (euros 1000) =
    puntosPerjuicioDe .cuantiaDebidaEnLaAutoliquidacion (euros 300) (euros 1000) := by decide
/-- [LGT 187.1.b] Una devolución obtenida de 1.000 euros con una base de sanción de 300 (30 %) da quince
puntos. -/
example : puntosPerjuicioDe .importeDeLaDevolucionObtenida (euros 300) (euros 1000) = 15 := by decide

/-- [LGT 187.1.b] Las dos magnitudes que el precepto ofrece como denominador producen los mismos puntos: lo
que gradúa es el porcentaje, no la clase de importe con el que se compara. -/
theorem el_denominador_no_cambia_los_puntos (base importe : Centimos) :
    puntosPerjuicioDe .importeDeLaDevolucionObtenida base importe =
      puntosPerjuicioDe .cuantiaDebidaEnLaAutoliquidacion base importe := rfl

/-- [LGT 187.1.b] El perjuicio se mide en proporción, no en euros: mil euros de base sobre mil de deuda
(100 %) dan veinticinco puntos y cien sobre mil (10 %), ninguno. -/
theorem el_perjuicio_es_proporcional :
    puntosPerjuicio (euros 1000) (euros 1000) = 25 ∧ puntosPerjuicio (euros 100) (euros 1000) = 0 :=
  by decide

/-- [LGT 187.1.c] Datos del incumplimiento de la obligación de facturación o documentación. -/
structure Facturacion187 where
  /-- Importe de las operaciones afectadas por el incumplimiento. -/
  afectadas : Centimos := 0
  /-- Importe total de las operaciones sujetas al deber de facturación en el período comprobado. -/
  totalOperaciones : Centimos := 0
  /-- Como consecuencia del incumplimiento la Administración no puede conocer el importe de las
  operaciones. -/
  impideConocerElImporte : Bool := false
  /-- El incumplimiento se refiere a los documentos de circulación del supuesto del art. 201.4. -/
  documentosDeCirculacion : Bool := false
  /-- Documentos de circulación afectados. -/
  documentosAfectados : Centimos := 0
  /-- Documentos de circulación expedidos o utilizados en el período. -/
  totalDocumentos : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 187.1.c] Hay incumplimiento sustancial cuando afecta a más del 20 % del importe de las operaciones
sujetas al deber de facturación o cuando, como consecuencia de él, la Administración no puede conocer ese
importe; en el supuesto del art. 201.4, cuando afecta a más del 20 % de los documentos de circulación. -/
def IncumplimientoSustancial187 (f : Facturacion187) : Prop :=
  (f.documentosDeCirculacion = false ∧
      (SuperaFraccion f.afectadas f.totalOperaciones 2000 ∨ f.impideConocerElImporte = true)) ∨
    (f.documentosDeCirculacion = true ∧
      SuperaFraccion f.documentosAfectados f.totalDocumentos 2000)

instance (f : Facturacion187) : Decidable (IncumplimientoSustancial187 f) := by
  unfold IncumplimientoSustancial187; infer_instance

/-- [LGT 187.1.c] El 20 % exacto no es incumplimiento sustancial. -/
example : ¬ IncumplimientoSustancial187
    { afectadas := euros 200, totalOperaciones := euros 1000 } := by decide
/-- [LGT 187.1.c] El 21 % sí lo es. -/
example : IncumplimientoSustancial187
    { afectadas := euros 210, totalOperaciones := euros 1000 } := by decide
/-- [LGT 187.1.c] Si la Administración no puede conocer el importe, hay incumplimiento sustancial sin
porcentaje. -/
example : IncumplimientoSustancial187
    { afectadas := euros 0, totalOperaciones := euros 1000, impideConocerElImporte := true } := by decide
/-- [LGT 187.1.c] En los documentos de circulación del art. 201.4 el umbral es el mismo 20 %. -/
example : IncumplimientoSustancial187
    { documentosDeCirculacion := true, documentosAfectados := euros 300,
      totalDocumentos := euros 1000 } := by decide

/-- [LGT 187.1.c] El incumplimiento sustancial se mide sobre las operaciones del período comprobado: el
mismo importe afectado deja de ser sustancial si las operaciones del período son mayores. -/
theorem facturacion_es_proporcional :
    IncumplimientoSustancial187 { afectadas := euros 300, totalOperaciones := euros 1000 } ∧
      ¬ IncumplimientoSustancial187 { afectadas := euros 300, totalOperaciones := euros 2000 } := by
  decide

/-- [LGT 187.1.d] Procedimiento en que se aprecia el acuerdo o la conformidad. -/
inductive Procedimiento187 where
  /-- Procedimiento de verificación de datos. -/
  | verificacionDatos
  /-- Procedimiento de comprobación limitada. -/
  | comprobacionLimitada
  /-- Procedimiento de inspección. -/
  | inspeccion
  deriving Repr, DecidableEq, BEq

/-- [LGT 187.1.d] Datos del criterio de acuerdo o conformidad del interesado. -/
structure Conformidad187 where
  /-- Procedimiento en que se dicta la liquidación. -/
  procedimiento : Procedimiento187 := .inspeccion
  /-- Se suscribió un acta con acuerdo. -/
  actaConAcuerdo : Bool := false
  /-- Se suscribió un acta de conformidad. -/
  actaDeConformidad : Bool := false
  /-- La liquidación resultante fue objeto de recurso o reclamación económico-administrativa. -/
  liquidacionRecurrida : Bool := false
  /-- El procedimiento exige conformidad expresa. -/
  conformidadExpresaRequerida : Bool := false
  /-- Se prestó la conformidad expresa. -/
  conformidadExpresa : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 187.1.d] Concurre el criterio de acuerdo o conformidad: en el procedimiento de inspección, cuando
el obligado suscribe un acta con acuerdo o un acta de conformidad; en los de verificación de datos y
comprobación limitada, salvo que se requiera conformidad expresa, cuando la liquidación no es objeto de
recurso o reclamación económico-administrativa. -/
def ConcurreConformidad187 (c : Conformidad187) : Prop :=
  (c.procedimiento = .inspeccion ∧ (c.actaConAcuerdo = true ∨ c.actaDeConformidad = true)) ∨
    (c.procedimiento ≠ .inspeccion ∧
      ((c.conformidadExpresaRequerida = true ∧ c.conformidadExpresa = true) ∨
        (c.conformidadExpresaRequerida = false ∧ c.liquidacionRecurrida = false)))

instance (c : Conformidad187) : Decidable (ConcurreConformidad187 c) := by
  unfold ConcurreConformidad187; infer_instance

/-- [LGT 187.1.d] En inspección, el acta de conformidad hace concurrir el criterio. -/
example : ConcurreConformidad187 { actaDeConformidad := true } := by decide
/-- [LGT 187.1.d] En inspección, el acta con acuerdo también. -/
example : ConcurreConformidad187 { actaConAcuerdo := true } := by decide
/-- [LGT 187.1.d] En inspección, sin acta de conformidad ni acuerdo, no concurre el criterio. -/
example : ¬ ConcurreConformidad187 {} := by decide
/-- [LGT 187.1.d] En comprobación limitada, la liquidación no recurrida hace concurrir el criterio. -/
example : ConcurreConformidad187 { procedimiento := .comprobacionLimitada } := by decide
/-- [LGT 187.1.d] En comprobación limitada, la liquidación recurrida lo excluye. -/
example : ¬ ConcurreConformidad187
    { procedimiento := .comprobacionLimitada, liquidacionRecurrida := true } := by decide
/-- [LGT 187.1.d] Si se requiere conformidad expresa y no se presta, el criterio no concurre aunque no
haya recurso. -/
example : ¬ ConcurreConformidad187
    { procedimiento := .verificacionDatos, conformidadExpresaRequerida := true } := by decide
/-- [LGT 187.1.d] Con conformidad expresa prestada, sí concurre. -/
example : ConcurreConformidad187
    { procedimiento := .verificacionDatos, conformidadExpresaRequerida := true,
      conformidadExpresa := true } := by decide

/-- [LGT 187.1.d] En verificación de datos y comprobación limitada la conformidad se presume por el silencio
(no recurrir), mientras que en inspección hace falta el acta: el mismo obligado que no recurre tiene el
criterio en un procedimiento y no en otro procedimiento distinto. -/
theorem la_conformidad_presunta_solo_fuera_de_inspeccion :
    ConcurreConformidad187 { procedimiento := .verificacionDatos } ∧
      ¬ ConcurreConformidad187 { procedimiento := .inspeccion } := by decide

/-- [LGT 187.2] Los criterios de graduación son aplicables simultáneamente: el incremento total es la suma
de los puntos de cada uno, salvo la lectura contraria de `Criterios.sumaIncrementos187`, que toma el
mayor. -/
def incrementoTotal187 (puntos : List Nat) (crit : Criterios := {}) : Nat :=
  if crit.sumaIncrementos187 then puntos.sum else puntos.foldl max 0

example : incrementoTotal187 [15, 25] = 40 := by decide
example : incrementoTotal187 [15, 25] { sumaIncrementos187 := false } = 25 := by decide
example : incrementoTotal187 [] = 0 := by decide

/-- [LGT 187.2] El máximo de una lista nunca supera su suma: la lectura que toma el mayor incremento no
gradúa más que la que los suma. -/
theorem foldl_max_le_suma (acc : Nat) (l : List Nat) : l.foldl max acc ≤ acc + l.sum := by
  induction l generalizing acc with
  | nil => simp
  | cons b l ih =>
    simp only [List.foldl_cons, List.sum_cons]
    have h1 : l.foldl max (max acc b) ≤ max acc b + l.sum := ih (max acc b)
    have h2 : max acc b ≤ acc + b :=
      Nat.max_le.mpr ⟨Nat.le_add_right acc b, Nat.le_add_left b acc⟩
    omega

/-- [LGT 187.2] La lectura que toma el incremento mayor nunca supera la que los suma. -/
theorem incremento_alternativo_no_excede (puntos : List Nat) :
    incrementoTotal187 puntos { sumaIncrementos187 := false } ≤ incrementoTotal187 puntos := by
  have hmayor : incrementoTotal187 puntos { sumaIncrementos187 := false } = puntos.foldl max 0 := rfl
  have hsuma : incrementoTotal187 puntos = puntos.sum := rfl
  rw [hmayor, hsuma]
  simpa using foldl_max_le_suma 0 puntos

/-- [LGT 187.2] Con cualquiera de las dos lecturas de `Criterios.sumaIncrementos187`, dos criterios que
aportan quince y veinticinco puntos dan cuarenta o veinticinco: la bifurcación cambia el resultado y solo
la suma reproduce la escala completa del precepto. -/
theorem el_incremento_depende_del_criterio (c : Criterios) :
    incrementoTotal187 [15, 25] c = (if c.sumaIncrementos187 then 40 else 25) := by
  cases c with
  | mk suma plazo umbral => cases suma <;> cases plazo <;> cases umbral <;> decide

/-- [LGT 187.2] Los criterios se aplican simultáneamente: comisión repetida por infracción grave (+15) y
perjuicio del 80 % (+25) suman cuarenta puntos sobre la sanción mínima. -/
theorem los_criterios_se_suman :
    incrementoTotal187 (puntosRepeticion187
        { firme := true, fechaResolucion := ⟨2023, 1, 1⟩, calificacion := .grave } ⟨2024, 1, 1⟩ ::
        [puntosPerjuicio (euros 800) (euros 1000)]) = 40 := by decide

/-! ## Art. 188. Reducción de las sanciones -/

/-- [LGT 188.1], [LGT 188.3] Vías de reducción de la sanción: las actas con acuerdo del art. 155 y los
supuestos de conformidad del apartado 1 y, además, la sanción a la que ese apartado no alcanza —las del
art. 198 y siguientes—, que no lleva reducción previa pero sí el 40 % del apartado 3, porque este se aplica
«por la comisión de cualquier infracción, una vez aplicada, en su caso, la reducción por conformidad». -/
inductive ViaReduccion188 where
  /-- [LGT 188.1.a] Acta con acuerdo de la inspección (art. 155). -/
  | actaConAcuerdo
  /-- [LGT 188.1.b] Supuesto de conformidad. -/
  | conformidad
  /-- [LGT 188.3] Sanción fuera del ámbito del apartado 1 (art. 198 y siguientes): sin reducción previa,
  pero con el 40 % del apartado 3 sobre el importe íntegro. -/
  | sinReduccion1881
  deriving Repr, DecidableEq, BEq

/-- [LGT 188.1.a], [LGT 188.1.b], [LGT 188.3] Porcentaje de reducción: el 65 % en las actas con acuerdo y el
30 % en los supuestos de conformidad, en la redacción del art. 13.18 de la Ley 11/2021, de 9 de julio. La
sanción fuera del ámbito del apartado 1 no tiene reducción previa: 0. -/
def porcentaje1881 : ViaReduccion188 → PuntosBasicos
  | .actaConAcuerdo => 6500
  | .conformidad => 3000
  | .sinReduccion1881 => 0

/-- [LGT 188.1] La reducción alcanza a las sanciones pecuniarias impuestas según los arts. 191 a 197: no
alcanza a las del art. 198 y siguientes. -/
def Aplicable1881 (articulo : Nat) : Prop :=
  191 ≤ articulo ∧ articulo ≤ 197

instance (articulo : Nat) : Decidable (Aplicable1881 articulo) := by
  unfold Aplicable1881; infer_instance

example : Aplicable1881 191 := by decide
example : Aplicable1881 197 := by decide
example : ¬ Aplicable1881 198 := by decide
example : ¬ Aplicable1881 190 := by decide

/-- [LGT 188.1] La reducción del artículo no alcanza a las sanciones del art. 198: su régimen de reducción no
es el de este artículo. -/
theorem la_reduccion_no_alcanza_al_198 : ¬ Aplicable1881 198 := by decide

/-- [LGT 188.1], [LGT 188.3] La sanción del art. 198 queda fuera del ámbito del apartado 1 y, por eso, no
lleva reducción previa: se modela con la vía `sinReduccion1881`, a la que sí alcanza el 40 % del apartado 3.
El apartado 3 no distingue: se aplica «por la comisión de cualquier infracción». -/
theorem la_sancion_del_198_solo_admite_el_40 :
    ¬ Aplicable1881 198 ∧ porcentaje1881 .sinReduccion1881 = 0 := by decide

/-- [LGT 188.1] Importe de la reducción del apartado 1 sobre la cuantía de la sanción. -/
def Reduccion1881 (sancion : Centimos) (via : ViaReduccion188) : Centimos :=
  aplicarPB sancion (porcentaje1881 via)

/-- [LGT 188.1] Cuantía de la sanción una vez practicada la reducción del apartado 1. -/
def SancionTras1881 (sancion : Centimos) (via : ViaReduccion188) : Centimos :=
  sancion - Reduccion1881 sancion via

/-- [LGT 188.1.a] De 100 euros de sanción, el acta con acuerdo reduce 65 y quedan 35. -/
example : Reduccion1881 (euros 100) .actaConAcuerdo = euros 65 := by decide
example : SancionTras1881 (euros 100) .actaConAcuerdo = euros 35 := by decide
/-- [LGT 188.1.b] De 100 euros de sanción, la conformidad reduce 30 y quedan 70. -/
example : Reduccion1881 (euros 100) .conformidad = euros 30 := by decide
example : SancionTras1881 (euros 100) .conformidad = euros 70 := by decide
/-- [LGT 188.1] Las dos vías del apartado 1 no se acumulan: son alternativas. -/
example : SancionTras1881 (euros 100) .conformidad ≠ SancionTras1881 (euros 100) .actaConAcuerdo :=
  by decide
/-- [LGT 188.1], [LGT 188.3] De 100 euros de sanción del art. 198 no se reduce nada en el apartado 1: los 100
euros pasan íntegros al 40 % del apartado 3. -/
example : Reduccion1881 (euros 100) .sinReduccion1881 = 0 := by decide
example : SancionTras1881 (euros 100) .sinReduccion1881 = euros 100 := by decide

/-- [LGT 188.1], [LGT 188.3] Los porcentajes del apartado 1 en la redacción vigente: 65 % y 30 %, y ninguna
reducción previa para las sanciones a las que el apartado 1 no alcanza. -/
theorem porcentajes_del_art_188_tras_la_ley_11_2021 :
    porcentaje1881 .actaConAcuerdo = 6500 ∧ porcentaje1881 .conformidad = 3000 ∧
      porcentaje1881 .sinReduccion1881 = 0 := by decide

/-- [LGT 188.1] La reducción nunca supera la sanción: el 65 %, el 30 % y el 0 % son porcentajes inferiores al
100 %. -/
theorem reduccion1881_no_excede_la_sancion (sancion : Centimos) (via : ViaReduccion188) :
    Reduccion1881 sancion via ≤ sancion := by
  unfold Reduccion1881
  apply aplicarPB_le_self
  cases via <;> decide

/-- [LGT 188.1] El acta con acuerdo reduce más que la conformidad: 65 % frente a 30 %. -/
theorem el_acta_con_acuerdo_reduce_mas (sancion : Centimos) :
    SancionTras1881 sancion .actaConAcuerdo ≤ SancionTras1881 sancion .conformidad := by
  unfold SancionTras1881 Reduccion1881
  exact Nat.sub_le_sub_left (aplicarPB_mono_umbral sancion (by decide : 3000 ≤ 6500)) sancion

/-- [LGT 188.1] La sanción reducida no supera la sanción inicial. -/
theorem sancion_tras1881_no_excede (sancion : Centimos) (via : ViaReduccion188) :
    SancionTras1881 sancion via ≤ sancion := by
  unfold SancionTras1881
  exact Nat.sub_le _ _

/-- [LGT 188.2], [LGT 188.3] Datos de la exigencia de la reducción practicada. -/
structure Perdida1882 where
  /-- Vía por la que se practicó la reducción. -/
  via : ViaReduccion188 := .conformidad
  /-- [LGT 188.2.a] Se interpuso recurso contencioso-administrativo contra la regularización o la sanción. -/
  recursoContencioso : Bool := false
  /-- [LGT 188.2.b] Se interpuso recurso o reclamación contra la regularización. -/
  recursoOReclamacionContraLaRegularizacion : Bool := false
  /-- [LGT 188.3.b] Se interpuso recurso o reclamación contra la sanción. -/
  recursoOReclamacionContraLaSancion : Bool := false
  /-- [LGT 188.2.a] Se ingresaron las cantidades derivadas del acta con acuerdo en el plazo del art. 62.2 o
  en el del aplazamiento o fraccionamiento con garantía de aval o certificado de seguro de caución. -/
  ingresoEnPlazo : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 188.2] El importe de la reducción del apartado 1 se exige, sin más requisito que la notificación al
interesado, cuando en las actas con acuerdo se interpone recurso contencioso-administrativo contra la
regularización o la sanción, o no se ingresan las cantidades en el plazo del art. 62.2 o en el del
aplazamiento con garantía; y cuando, en los supuestos de conformidad, se interpone recurso o reclamación
contra la regularización. Fuera de las dos vías del apartado 1 no hay reducción que exigir, y el recurso contra
la sanción por sí solo no activa este apartado: ese supuesto lo recoge la letra b) del apartado 3. -/
def SeExigeLaReduccion1882 (p : Perdida1882) : Prop :=
  (p.via = .actaConAcuerdo ∧ (p.recursoContencioso = true ∨ p.ingresoEnPlazo = false)) ∨
    (p.via = .conformidad ∧ p.recursoOReclamacionContraLaRegularizacion = true)

instance (p : Perdida1882) : Decidable (SeExigeLaReduccion1882 p) := by
  unfold SeExigeLaReduccion1882; infer_instance

/-- [LGT 188.2.a] El recurso contencioso-administrativo contra el acta con acuerdo obliga a ingresar la
reducción. -/
example : SeExigeLaReduccion1882 { via := .actaConAcuerdo, recursoContencioso := true } := by decide
/-- [LGT 188.2.a] El impago en plazo de las cantidades del acta con acuerdo también. -/
example : SeExigeLaReduccion1882 { via := .actaConAcuerdo, ingresoEnPlazo := false } := by decide
/-- [LGT 188.2.a] Una reclamación económico-administrativa contra el acta con acuerdo, con ingreso en plazo
y sin recurso contencioso, no está en la letra a): el precepto solo habla del recurso
contencioso-administrativo. -/
example : ¬ SeExigeLaReduccion1882
    { via := .actaConAcuerdo, recursoOReclamacionContraLaRegularizacion := true } := by decide
/-- [LGT 188.2.b] En la conformidad, el recurso o la reclamación contra la regularización obligan a
ingresar la reducción. -/
example : SeExigeLaReduccion1882
    { via := .conformidad, recursoOReclamacionContraLaRegularizacion := true } := by decide
/-- [LGT 188.2.b] En la conformidad el precepto no menciona el impago: solo el recurso contra la
regularización. -/
example : ¬ SeExigeLaReduccion1882 { via := .conformidad, ingresoEnPlazo := false } := by decide
/-- [LGT 188.2] Sin recurso ni impago no hay nada que exigir. -/
example : ¬ SeExigeLaReduccion1882 {} := by decide
/-- [LGT 188.2], [LGT 188.3] En la sanción del art. 198 no hay reducción del apartado 1 que exigir: ni el
recurso contencioso ni el impago activan el apartado 2. -/
example : ¬ SeExigeLaReduccion1882
    { via := .sinReduccion1881, recursoContencioso := true, ingresoEnPlazo := false } := by decide
/-- [LGT 188.2.b], [LGT 188.3.b] Recurrir solo la sanción no hace exigible la reducción del 30 %: el apartado
2.b reacciona al recurso o la reclamación contra la regularización, no al que se dirige solo contra la sanción,
que solo impide el 40 % del apartado 3.b. -/
example : ¬ SeExigeLaReduccion1882
    { via := .conformidad, recursoOReclamacionContraLaSancion := true } := by decide

/-- [LGT 188.2] El recurso que hace perder la reducción del acta con acuerdo es el contencioso-administrativo,
no la reclamación económico-administrativa: el precepto los distingue. -/
theorem la_reclamacion_no_pierde_la_reduccion_del_acta :
    ¬ SeExigeLaReduccion1882
        { via := .actaConAcuerdo, recursoOReclamacionContraLaRegularizacion := true } ∧
      SeExigeLaReduccion1882 { via := .actaConAcuerdo, recursoContencioso := true } := by decide

/-- [LGT 188.2] En la conformidad basta el recurso o la reclamación contra la regularización, sin necesidad
de recurso contencioso. -/
theorem la_conformidad_pierde_la_reduccion_con_la_reclamacion :
    SeExigeLaReduccion1882
      { via := .conformidad, recursoOReclamacionContraLaRegularizacion := true } := by decide

/-- [LGT 188.2.b], [LGT 188.3.b] El precepto distingue contra qué se recurre: el recurso o la reclamación
contra la regularización hace exigible la reducción del 30 %, mientras que el recurso solo contra la sanción no
la hace exigible, porque quien lo sufre es el 40 % del apartado 3. -/
theorem se_recurre_la_regularizacion_y_no_la_sancion :
    SeExigeLaReduccion1882
        { via := .conformidad, recursoOReclamacionContraLaRegularizacion := true } ∧
      ¬ SeExigeLaReduccion1882
        { via := .conformidad, recursoOReclamacionContraLaSancion := true } := by decide

/-- [LGT 188.2] Importe de la reducción del apartado 1 que debe ingresarse de nuevo cuando concurre alguno
de los supuestos del apartado 2. -/
def ReduccionExigible1882 (sancion : Centimos) (p : Perdida1882) : Centimos :=
  if SeExigeLaReduccion1882 p then Reduccion1881 sancion p.via else 0

/-- [LGT 188.2], [LGT 188.3] En la sanción del art. 198 no hay reducción del apartado 1 que volver a exigir,
aunque se recurra o no se ingrese en plazo: la reducción ya practicada fue cero. -/
example : ReduccionExigible1882 (euros 100)
    { via := .sinReduccion1881, recursoContencioso := true, ingresoEnPlazo := false } = 0 := by decide

/-- [LGT 188.3] Requisitos del 40 %: ingreso total del importe restante en el plazo del art. 62.2 —o en el
del aplazamiento o fraccionamiento con garantía de aval o certificado de seguro de caución solicitado antes
de su fin— y no interposición de recurso o reclamación contra la liquidación o la sanción. -/
def Concurren1883 (ingresoTotalEnPlazo noRecurso : Bool) : Prop :=
  ingresoTotalEnPlazo = true ∧ noRecurso = true

instance (ingresoTotalEnPlazo noRecurso : Bool) : Decidable (Concurren1883 ingresoTotalEnPlazo noRecurso) := by
  unfold Concurren1883; infer_instance

/-- [LGT 188.3] Porcentaje del apartado 3. -/
def porcentaje1883 : PuntosBasicos := 4000

/-- [LGT 188.3] Reducción del 40 % del importe restante, calculada sobre la sanción ya reducida por la vía que
corresponda y, cuando no la hay, sobre la sanción íntegra: el apartado 3 se aplica a «cualquier infracción,
una vez aplicada, en su caso, la reducción por conformidad», de modo que las sanciones del art. 198 —sin
reducción del apartado 1— también la admiten. No se aplica a las sanciones que procedan en los supuestos de
actas con acuerdo. -/
def Reduccion1883 (sancion : Centimos) (via : ViaReduccion188) (ingresoTotalEnPlazo noRecurso : Bool) :
    Centimos :=
  if via = .actaConAcuerdo then 0
  else if Concurren1883 ingresoTotalEnPlazo noRecurso then
    aplicarPB (SancionTras1881 sancion via) porcentaje1883
  else 0

/-- [LGT 188.1], [LGT 188.3] Importe de la sanción a ingresar: la cuantía menos la reducción del apartado 1 y,
en su caso, menos el 40 % del apartado 3. -/
def SancionAIngresar188 (sancion : Centimos) (via : ViaReduccion188) (ingresoTotalEnPlazo noRecurso : Bool) :
    Centimos :=
  SancionTras1881 sancion via - Reduccion1883 sancion via ingresoTotalEnPlazo noRecurso

/-- [LGT 188.3] El 40 % se calcula sobre los 70 euros que quedan tras la conformidad: 28 euros. -/
example : Reduccion1883 (euros 100) .conformidad true true = euros 28 := by decide
/-- [LGT 188.1], [LGT 188.3] Cien euros de sanción quedan en 42: 100 − 30 % = 70, y 70 − 40 % de 70 = 42. -/
example : SancionAIngresar188 (euros 100) .conformidad true true = euros 42 := by decide
/-- [LGT 188.3] Sin el ingreso total en plazo no hay 40 %: quedan los 70 de la conformidad. -/
example : SancionAIngresar188 (euros 100) .conformidad false true = euros 70 := by decide
/-- [LGT 188.3] Con recurso contra la liquidación o la sanción tampoco: quedan los 70. -/
example : SancionAIngresar188 (euros 100) .conformidad true false = euros 70 := by decide
/-- [LGT 188.3] En el acta con acuerdo el 40 % no se aplica: los 100 euros se quedan en los 35 del 65 %. -/
example : SancionAIngresar188 (euros 100) .actaConAcuerdo true true = euros 35 := by decide
/-- [LGT 188.3] El 40 % no alcanza a las actas con acuerdo ni aunque concurran sus dos requisitos. -/
example : Reduccion1883 (euros 100) .actaConAcuerdo true true = 0 := by decide
/-- [LGT 188.3] El 40 % sí alcanza a la sanción del art. 198, que no lleva reducción previa: de 100 euros se
reducen 40 y quedan 60. -/
example : Reduccion1883 (euros 100) .sinReduccion1881 true true = euros 40 := by decide
example : SancionAIngresar188 (euros 100) .sinReduccion1881 true true = euros 60 := by decide
/-- [LGT 188.3] Multa de 200 euros del art. 198 con los dos requisitos del apartado: el 40 % son 80 euros y
quedan 120. -/
example : Reduccion1883 (euros 200) .sinReduccion1881 true true = euros 80 := by decide
example : SancionAIngresar188 (euros 200) .sinReduccion1881 true true = euros 120 := by decide
/-- [LGT 188.3] Sin los dos requisitos del apartado tampoco hay 40 % sobre la sanción del art. 198: quedan los
200 euros íntegros. -/
example : SancionAIngresar188 (euros 200) .sinReduccion1881 true false = euros 200 := by decide

/-- [LGT 188.1], [LGT 188.3] El cálculo del precepto, paso a paso: 100 euros, 70 tras la conformidad y 42
tras el 40 % sobre los 70. -/
theorem cien_euros_quedan_en_cuarenta_y_dos :
    Reduccion1881 (euros 100) .conformidad = euros 30 ∧
      SancionTras1881 (euros 100) .conformidad = euros 70 ∧
        Reduccion1883 (euros 100) .conformidad true true = euros 28 ∧
          SancionAIngresar188 (euros 100) .conformidad true true = euros 42 := by decide

/-- [LGT 188.3] El 40 % no exige que se haya practicado la reducción del apartado 1: sobre una multa de 200
euros del art. 198 se aplica al importe íntegro y quedan 120 euros, mientras que sobre una sanción de 200
euros con conformidad se calcula sobre los 140 restantes y quedan 84. -/
theorem el_40_no_exige_reduccion_previa :
    SancionAIngresar188 (euros 200) .sinReduccion1881 true true = euros 120 ∧
      SancionAIngresar188 (euros 200) .conformidad true true = euros 84 := by decide

/-- [LGT 188.3] El 40 % se aplica sobre la sanción ya reducida, no sobre la sanción inicial: sobre 100 euros
la reducción son 28 euros (40 % de 70) y no 40 euros. -/
theorem el_40_no_se_calcula_sobre_la_sancion_inicial :
    Reduccion1883 (euros 100) .conformidad true true = euros 28 ∧
      aplicarPB (euros 100) 4000 = euros 40 := by decide

/-- [LGT 188.3] El 40 % no se aplica a las sanciones de las actas con acuerdo. -/
theorem acta_con_acuerdo_no_admite_el_40 (sancion : Centimos) (ingresoTotalEnPlazo noRecurso : Bool) :
    Reduccion1883 sancion .actaConAcuerdo ingresoTotalEnPlazo noRecurso = 0 := by
  unfold Reduccion1883
  rw [ite_eq_left rfl]

/-- [LGT 188.3] Por la vía del acta con acuerdo el importe a ingresar es el de la reducción del 65 %: el
40 % del apartado 3 no se aplica, cumplan o no sus requisitos. -/
theorem el_acta_con_acuerdo_no_pasa_del_65 (sancion : Centimos) (ingresoTotalEnPlazo noRecurso : Bool) :
    SancionAIngresar188 sancion .actaConAcuerdo ingresoTotalEnPlazo noRecurso =
      SancionTras1881 sancion .actaConAcuerdo := by
  unfold SancionAIngresar188
  rw [acta_con_acuerdo_no_admite_el_40, Nat.sub_zero]

/-- [LGT 188.3.a] Sin el ingreso total del importe restante en plazo no hay reducción del 40 %. -/
theorem sin_ingreso_en_plazo_no_hay_40 (sancion : Centimos) :
    Reduccion1883 sancion .conformidad false true = 0 := by
  unfold Reduccion1883 Concurren1883
  rw [ite_eq_right (by decide : ¬ (ViaReduccion188.conformidad = .actaConAcuerdo))]
  simp

/-- [LGT 188.3.b] Con recurso o reclamación contra la liquidación o la sanción no hay reducción del 40 %. -/
theorem con_recurso_no_hay_40 (sancion : Centimos) :
    Reduccion1883 sancion .conformidad true false = 0 := by
  unfold Reduccion1883 Concurren1883
  rw [ite_eq_right (by decide : ¬ (ViaReduccion188.conformidad = .actaConAcuerdo))]
  simp

/-- [LGT 188.3] La reducción del 40 % nunca excede la sanción ya reducida. -/
theorem reduccion1883_no_excede (sancion : Centimos) (via : ViaReduccion188)
    (ingresoTotalEnPlazo noRecurso : Bool) :
    Reduccion1883 sancion via ingresoTotalEnPlazo noRecurso ≤ SancionTras1881 sancion via := by
  unfold Reduccion1883
  split
  · exact Nat.zero_le _
  · split
    · exact aplicarPB_le_self _ 4000 (by decide : 4000 ≤ 10000)
    · exact Nat.zero_le _

/-- [LGT 188.1], [LGT 188.3] El importe a ingresar no supera la sanción inicial. -/
theorem sancion_a_ingresar_no_excede (sancion : Centimos) (via : ViaReduccion188)
    (ingresoTotalEnPlazo noRecurso : Bool) :
    SancionAIngresar188 sancion via ingresoTotalEnPlazo noRecurso ≤ sancion := by
  unfold SancionAIngresar188
  exact Nat.le_trans (Nat.sub_le _ _) (sancion_tras1881_no_excede sancion via)

/-- [LGT 188.2], [LGT 188.3] Importe final de la sanción: lo que se ingresa con las reducciones practicadas
más las reducciones cuya exigencia procede. El 40 % del apartado 3 no se aplica cuando se interpone recurso o
reclamación contra la liquidación o la sanción —letra b) del apartado 3—, que es un requisito distinto del
recurso contra la regularización que hace exigible la reducción del apartado 2.b. -/
def ImporteFinal188 (sancion : Centimos) (p : Perdida1882) : Centimos :=
  SancionAIngresar188 sancion p.via p.ingresoEnPlazo
      (p.recursoOReclamacionContraLaRegularizacion = false && p.recursoContencioso = false &&
        p.recursoOReclamacionContraLaSancion = false) +
    ReduccionExigible1882 sancion p

/-- [LGT 188.1], [LGT 188.3] Cumplidos los dos requisitos del 40 %, cien euros de sanción se quedan en 42. -/
example : ImporteFinal188 (euros 100) {} = euros 42 := by decide
/-- [LGT 188.1], [LGT 188.3] La sanción del art. 198 pasa entera al 40 % del apartado 3, sin reducción previa:
una multa de 200 euros se queda en 120. -/
example : ImporteFinal188 (euros 200) { via := .sinReduccion1881 } = euros 120 := by decide
/-- [LGT 188.3.b] Recurrida esa misma sanción del art. 198, no hay 40 % y se ingresa entera. -/
example : ImporteFinal188 (euros 200)
    { via := .sinReduccion1881, recursoOReclamacionContraLaSancion := true } = euros 200 := by decide
/-- [LGT 188.2.b], [LGT 188.3] Recurrida la regularización, la reducción del 30 % se exige de nuevo y no hay
40 %: la sanción vuelve a los 100 euros. -/
example : ImporteFinal188 (euros 100)
    { via := .conformidad, recursoOReclamacionContraLaRegularizacion := true } = euros 100 := by decide
/-- [LGT 188.3.b] Recurrida solo la sanción, el 30 % se conserva y solo se pierde el 40 %: la sanción se queda
en los 70 euros de la conformidad. -/
example : ImporteFinal188 (euros 100)
    { via := .conformidad, recursoOReclamacionContraLaSancion := true } = euros 70 := by decide
/-- [LGT 188.3.b] Lo mismo con una sanción de 10.000 euros: se conservan 7.000. -/
example : ImporteFinal188 (euros 10000)
    { via := .conformidad, recursoOReclamacionContraLaSancion := true } = euros 7000 := by decide
/-- [LGT 188.2.a] Con acta con acuerdo y recurso contencioso se exige el 65 %: la sanción vuelve a los 100
euros. -/
example : ImporteFinal188 (euros 100) { via := .actaConAcuerdo, recursoContencioso := true } = euros 100 :=
  by decide
/-- [LGT 188.2.a] Con acta con acuerdo e impago se exige el 65 % y, sin recurso, el 40 % no se aplica: la
sanción vuelve a los 100 euros. -/
example : ImporteFinal188 (euros 100) { via := .actaConAcuerdo, ingresoEnPlazo := false } = euros 100 :=
  by decide

/-- [LGT 188.1], [LGT 188.2], [LGT 188.3] El contribuyente que recurre acaba pagando la sanción entera: la
reducción se practica y se vuelve a exigir, y sin recurso tampoco hay 40 %. -/
theorem recurrir_devuelve_la_sancion_a_su_importe_inicial :
    ImporteFinal188 (euros 100)
        { via := .conformidad, recursoOReclamacionContraLaRegularizacion := true } = euros 100 ∧
      ImporteFinal188 (euros 100) {} = euros 42 := by decide

/-- [LGT 188.2.b], [LGT 188.3.b] Recurrir solo la sanción —sin recurrir la regularización— conserva la
reducción del 30 % del apartado 1 y pierde únicamente el 40 % del apartado 3: el importe final es el de la
sanción ya reducida por conformidad, no la sanción íntegra. -/
theorem recurrir_solo_la_sancion_conserva_el_30_y_pierde_el_40 (sancion : Centimos) :
    ImporteFinal188 sancion { via := .conformidad, recursoOReclamacionContraLaSancion := true } =
        SancionTras1881 sancion .conformidad ∧
      ¬ SeExigeLaReduccion1882
        { via := .conformidad, recursoOReclamacionContraLaSancion := true } := by
  have hno : ¬ SeExigeLaReduccion1882
      { via := .conformidad, recursoOReclamacionContraLaSancion := true } := by decide
  constructor
  · unfold ImporteFinal188 ReduccionExigible1882 SancionAIngresar188
    rw [ite_eq_right hno]
    show SancionTras1881 sancion .conformidad -
        Reduccion1883 sancion .conformidad true false + 0 =
      SancionTras1881 sancion .conformidad
    rw [con_recurso_no_hay_40, Nat.sub_zero, Nat.add_zero]
  · exact hno

/-- [LGT 188.3.b] La diferencia entre recurrir la regularización y recurrir solo la sanción: en el primer caso
la sanción vuelve a los 100 euros; en el segundo se queda en los 70 de la conformidad. -/
theorem recurrir_la_regularizacion_cuesta_el_30_y_recurrir_la_sancion_solo_el_40 :
    ImporteFinal188 (euros 100)
        { via := .conformidad, recursoOReclamacionContraLaRegularizacion := true } =
        euros 100 ∧
      ImporteFinal188 (euros 100)
        { via := .conformidad, recursoOReclamacionContraLaSancion := true } = euros 70 := by decide

/-- [LGT 188.4] No es necesario interponer recurso independiente contra el acto que exige la reducción si
previamente se recurrió la sanción reducida. -/
def RequiereRecursoIndependiente1884 (recurridaLaSancionReducida : Bool) : Prop :=
  recurridaLaSancionReducida = false

instance (b : Bool) : Decidable (RequiereRecursoIndependiente1884 b) := by
  unfold RequiereRecursoIndependiente1884; infer_instance

example : ¬ RequiereRecursoIndependiente1884 true := by decide
example : RequiereRecursoIndependiente1884 false := by decide

/-- [LGT 188.4] La cuantía a la que se refiere el recurso contra la sanción reducida es el importe total de la
sanción. -/
def CuantiaDelRecurso1884 (sancion : Centimos) : Centimos :=
  sancion

/-- [LGT 188.4] La cuantía del recurso es la sanción total, no la reducida: quien recurre la sanción reducida
litiga sobre el importe completo. -/
theorem la_cuantia_del_recurso_es_la_sancion_total (sancion : Centimos) :
    CuantiaDelRecurso1884 sancion = sancion ∧
      SancionAIngresar188 sancion .conformidad true true ≤ CuantiaDelRecurso1884 sancion := by
  constructor
  · rfl
  · exact sancion_a_ingresar_no_excede sancion .conformidad true true

/-! ## Art. 189. Extinción de la responsabilidad derivada de las infracciones tributarias -/

/-- [LGT 189.1] Causas de extinción de la responsabilidad derivada de las infracciones tributarias: el
fallecimiento del sujeto infractor y el transcurso del plazo de prescripción para imponer las sanciones. -/
inductive CausaExtincion189 where
  /-- [LGT 189.1] Fallecimiento del sujeto infractor. -/
  | fallecimientoDelSujetoInfractor
  /-- [LGT 189.1] Transcurso del plazo de prescripción para imponer la sanción. -/
  | prescripcionParaImponerSanciones
  deriving Repr, DecidableEq, BEq

/-- [LGT 189.1] Las dos causas de extinción del precepto. -/
def causasExtincion189 : List CausaExtincion189 :=
  [.fallecimientoDelSujetoInfractor, .prescripcionParaImponerSanciones]

/-- [LGT 189.2] El plazo de prescripción para imponer sanciones tributarias es de cuatro años. -/
def plazoPrescripcion1892 : Nat := 4

/-- [LGT 189.3] Actos que interrumpen el plazo de prescripción para imponer sanciones. -/
inductive ActoInterruptivo189 where
  /-- [LGT 189.3.a] Cualquier acción de la Administración tributaria, realizada con conocimiento formal del
  interesado, conducente a la imposición de la sanción. -/
  | accionAdministrativaConConocimientoFormal
  /-- [LGT 189.3.a] Acción administrativa conducente a la regularización de la situación tributaria del
  obligado, que interrumpe el plazo de las sanciones derivadas de la regularización. -/
  | accionRegularizadora
  /-- [LGT 189.3.b] Interposición de reclamaciones o recursos de cualquier clase. -/
  | reclamacionORecurso
  /-- [LGT 189.3.b] Remisión del tanto de culpa a la jurisdicción penal. -/
  | remisionDelTantoDeCulpa
  /-- [LGT 189.3.b] Actuaciones realizadas con conocimiento formal del obligado en el curso de los
  procedimientos. -/
  | actuacionConConocimientoFormal
  deriving Repr, DecidableEq, BEq

/-- [LGT 189.3] Todos los actos del apartado 3 interrumpen el plazo: la enumeración no distingue entre unos
y otros. -/
def Interrumpe189 : ActoInterruptivo189 → Bool
  | .accionAdministrativaConConocimientoFormal => true
  | .accionRegularizadora => true
  | .reclamacionORecurso => true
  | .remisionDelTantoDeCulpa => true
  | .actuacionConConocimientoFormal => true

/-- [LGT 189.3] Fecha y clase de un acto interruptivo. -/
structure Interrupcion189 where
  /-- Fecha del acto. -/
  fecha : Fecha := ⟨2000, 1, 1⟩
  /-- Clase de acto. -/
  acto : ActoInterruptivo189 := .accionAdministrativaConConocimientoFormal
  deriving Repr, DecidableEq

/-- [LGT 189.2], [LGT 189.3] Fecha desde la que corre el plazo de prescripción: la de comisión de la
infracción o, si hubo interrupción, la del último acto interruptivo. -/
def InicioDelPlazo189 (fechaComision : Fecha) (interrupciones : List Interrupcion189) : Fecha :=
  (interrupciones.filter (fun i => Interrumpe189 i.acto)).foldl (fun acc i => Fecha.max acc i.fecha)
    fechaComision

/-- [LGT 189.1], [LGT 189.2], [LGT 189.3] La responsabilidad se extingue por prescripción cuando ha transcurrido
el plazo de cuatro años desde la comisión de la infracción o desde la última interrupción. El plazo comprende
su último día —el del cuarto aniversario—, que se cuenta como día final del cómputo de fecha a fecha del
art. 5.1 CC: la sanción está prescrita solo desde el día siguiente. -/
def Prescrita189 (fechaComision : Fecha) (interrupciones : List Interrupcion189) (fechaActual : Fecha) :
    Prop :=
  Fecha.le (Fecha.masAnios (InicioDelPlazo189 fechaComision interrupciones) 4) fechaActual = true ∧
    Fecha.le fechaActual (Fecha.masAnios (InicioDelPlazo189 fechaComision interrupciones) 4) = false

instance (fechaComision : Fecha) (interrupciones : List Interrupcion189) (fechaActual : Fecha) :
    Decidable (Prescrita189 fechaComision interrupciones fechaActual) := by
  unfold Prescrita189; infer_instance

/-- [LGT 189.2] El mismo día del cuarto aniversario el plazo aún no ha transcurrido: la sanción todavía se
puede imponer. -/
example : ¬ Prescrita189 ⟨2020, 1, 1⟩ [] ⟨2024, 1, 1⟩ := by decide
/-- [LGT 189.2] El día siguiente al cuarto aniversario sí ha transcurrido: la sanción ya no se puede imponer. -/
example : Prescrita189 ⟨2020, 1, 1⟩ [] ⟨2024, 1, 2⟩ := by decide
/-- [LGT 189.2] Un día antes del cuarto aniversario todavía se puede imponer. -/
example : ¬ Prescrita189 ⟨2020, 1, 1⟩ [] ⟨2023, 12, 31⟩ := by decide
/-- [LGT 189.3.a] Una acción de la Administración con conocimiento formal del interesado en 2022 reinicia el
plazo: en 2024 no ha prescrito. -/
example : ¬ Prescrita189 ⟨2020, 1, 1⟩
    [⟨⟨2022, 6, 1⟩, .accionAdministrativaConConocimientoFormal⟩] ⟨2024, 1, 1⟩ := by decide
/-- [LGT 189.3.a] El 1 de junio de 2026, cuarto aniversario de esa acción, el plazo sigue abierto. -/
example : ¬ Prescrita189 ⟨2020, 1, 1⟩
    [⟨⟨2022, 6, 1⟩, .accionAdministrativaConConocimientoFormal⟩] ⟨2026, 6, 1⟩ := by decide
/-- [LGT 189.3.a] Y al día siguiente de ese aniversario ya ha prescrito. -/
example : Prescrita189 ⟨2020, 1, 1⟩
    [⟨⟨2022, 6, 1⟩, .accionAdministrativaConConocimientoFormal⟩] ⟨2026, 6, 2⟩ := by decide
/-- [LGT 189.3.b] La remisión del tanto de culpa a la jurisdicción penal también interrumpe. -/
example : ¬ Prescrita189 ⟨2020, 1, 1⟩ [⟨⟨2023, 1, 1⟩, .remisionDelTantoDeCulpa⟩] ⟨2024, 1, 1⟩ :=
  by decide
/-- [LGT 189.3] De varios actos interruptivos manda el último: uno de 2021 y otro de 2023 dejan el plazo
abierto hasta 2027. -/
example : ¬ Prescrita189 ⟨2020, 1, 1⟩
    [⟨⟨2021, 1, 1⟩, .reclamacionORecurso⟩, ⟨⟨2023, 1, 1⟩, .accionRegularizadora⟩] ⟨2025, 1, 1⟩ :=
  by decide

/-- [LGT 189.2] El plazo de prescripción es de cuatro años, contados de fecha a fecha: el día del cuarto
aniversario la sanción todavía se puede imponer y el día siguiente ya está prescrita. -/
theorem el_plazo_del_189_son_cuatro_anios :
    ¬ Prescrita189 ⟨2020, 1, 1⟩ [] ⟨2024, 1, 1⟩ ∧ Prescrita189 ⟨2020, 1, 1⟩ [] ⟨2024, 1, 2⟩ ∧
      ¬ Prescrita189 ⟨2020, 1, 1⟩ [] ⟨2023, 12, 31⟩ := by
  decide

/-- [LGT 189.2] La frontera del último día del plazo: el día mismo del cuarto aniversario la sanción todavía no
está prescrita y el día siguiente sí. -/
theorem la_frontera_del_ultimo_dia (fechaComision : Fecha) :
    ¬ Prescrita189 fechaComision [] (Fecha.masAnios fechaComision 4) ∧
      Prescrita189 fechaComision []
        (Fecha.masAnios { fechaComision with dia := fechaComision.dia + 1 } 4) := by
  constructor
  · intro h
    have hfin : Fecha.le (Fecha.masAnios fechaComision 4) (Fecha.masAnios fechaComision 4) = false := h.2
    rw [Fecha.le_refl] at hfin
    exact Bool.noConfusion hfin
  · unfold Prescrita189 InicioDelPlazo189 Fecha.masAnios Fecha.le
    simp
    exact decide_eq_false_iff_not.mpr (Nat.not_succ_le_self fechaComision.dia)

/-- [LGT 189.3] La interrupción reinicia el cómputo: los mismos hechos prescriben o no según haya habido acto
interruptivo. El 2 de enero de 2024 la sanción por una infracción cometida el 1 de enero de 2020 ya está
prescrita, pero no si en 2022 hubo una acción de la Administración que reinició el plazo. -/
theorem la_interrupcion_reinicia_el_plazo :
    Prescrita189 ⟨2020, 1, 1⟩ [] ⟨2024, 1, 2⟩ ∧
      ¬ Prescrita189 ⟨2020, 1, 1⟩
        [⟨⟨2022, 6, 1⟩, .accionAdministrativaConConocimientoFormal⟩] ⟨2024, 1, 2⟩ := by decide

/-- [LGT 189.3.a] La acción conducente a la regularización interrumpe también el plazo de las sanciones
derivables de ella: el precepto lo dice expresamente. -/
theorem la_regularizacion_interrumpe_la_sancion :
    Interrumpe189 .accionRegularizadora = true := by decide

/-- [LGT 189.4] La prescripción se aplica de oficio por la Administración tributaria, sin necesidad de que la
invoque el interesado. -/
def AplicaLaPrescripcion1894 (invocadaPorElInteresado : Bool) : Bool :=
  !invocadaPorElInteresado || true

/-- [LGT 189.4] Da igual que el interesado la invoque o no: la Administración declara la prescripción en
ambos casos. -/
theorem la_prescripcion_se_aplica_de_oficio :
    AplicaLaPrescripcion1894 true = true ∧ AplicaLaPrescripcion1894 false = true := by decide

/-- [LGT 189.4] La prescripción no depende de la invocación del interesado. -/
theorem prescripcion_independiente_de_la_invocacion (b : Bool) :
    AplicaLaPrescripcion1894 b = AplicaLaPrescripcion1894 false := by
  cases b <;> decide

/-! ## Art. 190. Extinción de las sanciones tributarias -/

/-- [LGT 190.1] Causas de extinción de las sanciones tributarias: pago o cumplimiento, prescripción del
derecho para exigir su pago, compensación, condonación y fallecimiento de todos los obligados a
satisfacerlas. -/
inductive CausaExtincion190 where
  /-- [LGT 190.1] Pago o cumplimiento. -/
  | pagoOCumplimiento
  /-- [LGT 190.1] Prescripción del derecho para exigir su pago. -/
  | prescripcionDelDerechoAExigirElPago
  /-- [LGT 190.1] Compensación. -/
  | compensacion
  /-- [LGT 190.1] Condonación. -/
  | condonacion
  /-- [LGT 190.1] Fallecimiento de todos los obligados a satisfacerlas. -/
  | fallecimientoDeTodosLosObligados
  deriving Repr, DecidableEq, BEq

/-- [LGT 190.1] Las cinco causas de extinción del precepto. -/
def causas190 : List CausaExtincion190 :=
  [.pagoOCumplimiento, .prescripcionDelDerechoAExigirElPago, .compensacion, .condonacion,
    .fallecimientoDeTodosLosObligados]

example : causas190.length = 5 := by decide
example : causas190.contains .condonacion = true := by decide

/-- [LGT 190.1] La sanción se extingue en cuanto concurre alguna de las causas del precepto. -/
def Extinguida190 (causas : List CausaExtincion190) : Prop :=
  0 < causas.length

instance (causas : List CausaExtincion190) : Decidable (Extinguida190 causas) := by
  unfold Extinguida190; infer_instance

example : Extinguida190 [.pagoOCumplimiento] := by decide
example : Extinguida190 causas190 := by decide
example : ¬ Extinguida190 [] := by decide

/-- [LGT 190.1] El fallecimiento extingue la sanción solo si alcanza a todos los obligados a satisfacerla. -/
def ExtincionPorFallecimiento190 (obligados fallecidos : Nat) : Prop :=
  0 < obligados ∧ obligados ≤ fallecidos

instance (obligados fallecidos : Nat) : Decidable (ExtincionPorFallecimiento190 obligados fallecidos) := by
  unfold ExtincionPorFallecimiento190; infer_instance

/-- [LGT 190.1] Con dos obligados y uno fallecido la sanción no se extingue. -/
example : ¬ ExtincionPorFallecimiento190 2 1 := by decide
/-- [LGT 190.1] Con todos los obligados fallecidos, sí. -/
example : ExtincionPorFallecimiento190 2 2 := by decide
/-- [LGT 190.1] Sin obligados no hay sanción que extinguir. -/
example : ¬ ExtincionPorFallecimiento190 0 0 := by decide

/-- [LGT 190.1] El fallecimiento de uno de los obligados no extingue la sanción: hace falta que mueran
todos. -/
theorem el_fallecimiento_parcial_no_extingue :
    ¬ ExtincionPorFallecimiento190 2 1 ∧ ExtincionPorFallecimiento190 2 2 := by decide

/-- [LGT 190.1] Si el fallecimiento extingue la sanción es porque alcanza a todos los obligados. -/
theorem el_fallecimiento_exige_todos (obligados fallecidos : Nat)
    (h : ExtincionPorFallecimiento190 obligados fallecidos) : obligados ≤ fallecidos :=
  h.2

/-- [LGT 190.2] El plazo de prescripción del derecho a exigir el pago de las sanciones es el de las deudas
tributarias liquidadas y autoliquidadas: cuatro años. -/
def plazoPrescripcion1902 : Nat := 4

/-- [LGT 189.2], [LGT 190.2] Los dos plazos de prescripción del título IV son el mismo: cuatro años. -/
theorem un_solo_plazo_de_cuatro_anios :
    plazoPrescripcion1892 = plazoPrescripcion1902 ∧ plazoPrescripcion1902 = 4 := by decide

/-- [LGT 190.3] La recaudación de las sanciones se rige por las normas del capítulo V del título III, las
mismas que las de las deudas tributarias. -/
def SeRecaudaComoDeuda1903 (esSancion aplicaPeriodoEjecutivo : Bool) : Prop :=
  esSancion = true → aplicaPeriodoEjecutivo = true

instance (esSancion aplicaPeriodoEjecutivo : Bool) : Decidable (SeRecaudaComoDeuda1903 esSancion aplicaPeriodoEjecutivo) := by
  unfold SeRecaudaComoDeuda1903; infer_instance

example : SeRecaudaComoDeuda1903 true true := by decide
example : ¬ SeRecaudaComoDeuda1903 true false := by decide

/-- [LGT 190.3] A las sanciones se les aplica el período ejecutivo como a las deudas tributarias: su
recaudación no tiene un régimen propio. -/
theorem las_sanciones_se_recaudan_como_deudas :
    SeRecaudaComoDeuda1903 true true ∧ ¬ SeRecaudaComoDeuda1903 true false := by decide

/-- [LGT 190.4] Las sanciones ingresadas indebidamente tienen la consideración de ingresos indebidos. -/
def EsIngresoIndebido1904 (sancionAnulada sancionIngresada : Bool) : Prop :=
  sancionAnulada = true ∧ sancionIngresada = true

instance (anulada ingresada : Bool) : Decidable (EsIngresoIndebido1904 anulada ingresada) := by
  unfold EsIngresoIndebido1904; infer_instance

example : EsIngresoIndebido1904 true true := by decide
example : ¬ EsIngresoIndebido1904 true false := by decide
example : ¬ EsIngresoIndebido1904 false true := by decide

/-- [LGT 190.4] Una sanción anulada y ya ingresada es un ingreso indebido; si no se llegó a ingresar, no hay
nada que devolver. -/
theorem la_sancion_anulada_ingresada_es_ingreso_indebido :
    EsIngresoIndebido1904 true true ∧ ¬ EsIngresoIndebido1904 true false := by decide

/-! ## Integración del título IV -/

/-- [LGT 187.1], [LGT 187.2] Porcentaje de la base que corresponde a la sanción graduada: la sanción mínima,
en puntos básicos, más los puntos porcentuales de los criterios de graduación (un punto son cien puntos
básicos). -/
def graduacionPB (sancionMinimaPB : PuntosBasicos) (puntos : List Nat) (crit : Criterios := {}) :
    PuntosBasicos :=
  sancionMinimaPB + 100 * incrementoTotal187 puntos crit

/-- [LGT 187.1], [LGT 187.2], [LGT 188.1], [LGT 188.3] Sanción completa del título IV: la sanción mínima —en
puntos básicos de la base de la sanción— más los puntos de los criterios de graduación aplicables y, sobre
el resultado, las reducciones del art. 188. -/
def SancionFinal (base : Centimos) (sancionMinimaPB : PuntosBasicos) (puntos : List Nat)
    (via : ViaReduccion188) (ingresoTotalEnPlazo noRecurso : Bool) (crit : Criterios := {}) : Centimos :=
  SancionAIngresar188 (aplicarPB base (graduacionPB sancionMinimaPB puntos crit)) via
    ingresoTotalEnPlazo noRecurso

/-- [LGT 187.1.a], [LGT 187.1.b], [LGT 188.1.b], [LGT 188.3] Base de 1.000 euros con la sanción mínima del
50 %, comisión repetida por infracción grave (+15 puntos) y perjuicio del 80 % (+25 puntos): 90 % de 1.000 =
900 euros; con conformidad, 630; con el 40 % del apartado 3, 378 euros. -/
example : SancionFinal (euros 1000) 5000 [15, 25] .conformidad true true = euros 378 := by decide
/-- [LGT 187.2] Con la lectura que toma el incremento mayor en vez de sumarlos, la base es del 75 % y el
resultado, 315 euros. -/
example : SancionFinal (euros 1000) 5000 [15, 25] .conformidad true true
    { sumaIncrementos187 := false } = euros 315 := by decide
/-- [LGT 186.1] Una sanción de 900 euros no llega a los 30.000 euros que el apartado 1 exige para las
sanciones accesorias, aunque concurra la comisión repetida. -/
theorem la_sancion_del_ejemplo_no_llega_al_umbral_del_186 :
    ¬ ProcedeAccesoria1861 (euros 900) .grave true := by decide

/-- [LGT 187.1], [LGT 188] La graduación no reduce la sanción mínima: los criterios siempre suman puntos. -/
theorem la_graduacion_solo_suma (sancionMinimaPB : PuntosBasicos) (puntos : List Nat)
    (crit : Criterios) : sancionMinimaPB ≤ graduacionPB sancionMinimaPB puntos crit := by
  unfold graduacionPB
  exact Nat.le_add_right _ _

/-- [LGT 188] Ninguna combinación de reducciones devuelve más que la sanción graduada: el importe a ingresar
nunca supera el de partida. -/
theorem las_reducciones_no_aumentan_la_sancion (base : Centimos) (sancionMinimaPB : PuntosBasicos)
    (puntos : List Nat) (via : ViaReduccion188) (ingresoTotalEnPlazo noRecurso : Bool) (crit : Criterios) :
    SancionFinal base sancionMinimaPB puntos via ingresoTotalEnPlazo noRecurso crit ≤
      aplicarPB base (graduacionPB sancionMinimaPB puntos crit) :=
  sancion_a_ingresar_no_excede _ via ingresoTotalEnPlazo noRecurso

/-- [LGT 184.2], [LGT 187.1.b] Los dos porcentajes del título se miden sobre bases distintas: la ocultación
sobre la base de la sanción y el perjuicio sobre la cuantía que hubiera debido ingresarse. -/
theorem ocultacion_y_perjuicio_miden_sobre_bases_distintas :
    HayOcultacion184 { importesFalsos := true, baseSancion := euros 1000, deudaOculta := euros 300 } ∧
      puntosPerjuicio (euros 300) (euros 1000) = 15 := by decide

/-! ## Propuestas para el núcleo

Los módulos de la LGT que formalicen los arts. 191 a 206 y el resto del título IV necesitan las mismas
utilidades que este módulo define por no estar en `LeyEspanola/LGT/Tipos.lean`:

* `SuperaFraccion`, `NoSuperaFraccion` y `fraccionPB`, con sus lemas `SuperaFraccion.mono`,
  `SuperaFraccion.mono_umbral` y `no_supera_iff`, para los umbrales relativos del 10 %, del 20 % y del 50 %
  de los arts. 184.2, 184.3 y 187.1.
* `Fecha.masAnios`, `Fecha.max`, `Fecha.le_refl` y `DentroDeAnios`, para los plazos de cuatro años de los
  arts. 187.1.a y 189.2 y para la fecha desde la que corre la prescripción del art. 189.3.
* `aplicarPB_mono_umbral`, para comparar reducciones expresadas en puntos básicos (art. 188).

Conviene trasladarlas a `LeyEspanola/LGT/Tipos.lean`, que ya reúne el vocabulario común de la LGT, cuando un
segundo módulo las necesite, y retirarlas de aquí.
-/

end LeyEspanola.LGT.SancionesPrincipiosYCuantificacion
