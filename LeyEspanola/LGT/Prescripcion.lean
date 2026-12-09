import LeyEspanola.LGT.Tipos

/-!
# Título II, Capítulo IV, Sección 3.ª: la prescripción (arts. 66 a 70 LGT)

Formaliza la prescripción de los derechos de la Hacienda pública y de los obligados tributarios tal
como la regula la Ley 58/2003, de 17 de diciembre, General Tributaria, sobre el texto consolidado de
`fuentes/es/BOE-A-2003-23186.md` (última actualización 25/11/2026, líneas 1312-1449).

Se formaliza:
* los cuatro derechos que prescriben y el plazo general de cuatro años ([LGT 66], [LGT 66.a],
  [LGT 66.b], [LGT 66.c], [LGT 66.d]);
* que la prescripción de esos derechos no impide comprobar e investigar hechos de períodos prescritos
  con eficacia en períodos no prescritos ([LGT 66bis.1]) y el plazo especial de diez años para iniciar
  la comprobación de bases o cuotas compensadas o pendientes de compensación y de deducciones aplicadas
  o pendientes de aplicación ([LGT 66bis.2]), con su inclusión en el objeto del procedimiento inspector
  y el límite del párrafo tercero, y la aportación de autoliquidaciones y contabilidad
  ([LGT 66bis.3]);
* el dies a quo de cada uno de los cuatro derechos ([LGT 67.1]) —con la excepción de los tributos de cobro
  periódico por recibo, en los que el cómputo empieza el mismo día del devengo y no el siguiente— y el
  cómputo para los responsables ([LGT 67.2]);
* las causas de interrupción de cada derecho ([LGT 68.1], [LGT 68.2], [LGT 68.3], [LGT 68.4]), la
  interrupción por actos de asistencia mutua ([LGT 68.5]), el reinicio del cómputo ([LGT 68.6]) con sus
  reglas especiales para los recursos judiciales y el concurso ([LGT 68.7]), la extensión a los demás
  obligados ([LGT 68.8]) y a las obligaciones conexas ([LGT 68.9]);
* la extensión y los efectos de la prescripción ganada: aprovechamiento a todos los obligados
  ([LGT 69.1]), aplicación de oficio ([LGT 69.2]) y extinción de la deuda tributaria ([LGT 69.3]);
* los efectos sobre las obligaciones formales: exigibilidad mientras no prescriba el derecho a
  determinar la deuda ([LGT 70.1]), el plazo mayor de la normativa mercantil para la conservación y el
  suministro de información a efectos de las obligaciones de otras personas ([LGT 70.2]) y la
  justificación de datos de operaciones realizadas en períodos impositivos prescritos ([LGT 70.3]).

Simplificaciones:
* El calendario se modela con años de 365 días y una fecha reducida al año y al día del año
  (`FechaAnual`), que es la granularidad con la que el art. 67 cuenta los plazos. Los años bisiestos
  no existen en el modelo: el 29 de febrero se cuenta como el día 60.
  Caso: un hecho con fecha del día 365 del año abre el cómputo el día 1 del año siguiente; el 29 de
  febrero de 2024 se representa como el día 60 de 2024 y el plazo «de fecha a fecha» de cuatro años
  vence el día 60 de 2028.
  Fuente: Ley 39/2015, de 1 de octubre, del Procedimiento Administrativo Común de las
  Administraciones Públicas, art. 30.4 (los plazos señalados por meses o por años «se computarán de
  fecha a fecha»).
* Los plazos se cuentan en años completos —cuatro ([LGT 66]) y diez ([LGT 66bis.2])— y no en días, de
  modo que la regla del «día siguiente» del art. 67.1 se aplica al hecho que abre el cómputo y no
  desplaza el vencimiento, que cae el mismo día del año cuatro o diez años después.
  Caso: la declaración cuyo plazo reglamentario termina el día 182 de 2016 abre el cómputo el día 183
  de 2016 y el derecho a determinar la deuda prescribe el día 183 de 2020; no el 182.
  Fuente: Ley 58/2003, arts. 67.1 («desde el día siguiente a aquel en que finalice el plazo
  reglamentario») y 66 («prescribirán a los cuatro años»); Ley 39/2015, art. 30.4.
* El plazo reglamentario de cada declaración o autoliquidación ([LGT 67.1]) y el plazo de la normativa
  mercantil del art. 70.2 no los fija la LGT: se reciben como datos (`FechaAnual` del hecho y
  `aniosNormativaMercantil`), con el valor por defecto de seis años de la normativa mercantil.
  Caso: la autoliquidación del ejercicio 2016 con plazo reglamentario hasta el día 182 de 2017 aporta
  ese día como dato; el modelo no lo deduce de la LGT. Con `aniosNormativaMercantil := 6` la
  conservación de libros para terceros dura seis años y con el valor 3 dura los cuatro del art. 70.1.
  Fuente: Ley 58/2003, arts. 67.1 y 70.2; Código de Comercio, art. 30.1 (deber de conservar los libros
  y justificantes «durante seis años»).

Interpretaciones:
* El art. 66bis.1 no dice cuándo procede comprobar hechos de un período prescrito: se toma la regla del
  art. 115.1, párrafo segundo, del mismo texto —la comprobación ha de ser precisa en relación con un
  derecho del art. 66 no prescrito— y la del párrafo tercero —los hechos han de surtir efectos fiscales
  en períodos no prescritos—, que es la que el propio art. 66bis.1 remite («conforme al artículo 115»).
  Caso: una operación de 2015, período ya prescrito, que genera una deducción aplicada en 2019, período
  no prescrito: se comprueba. La misma operación sin efecto en ningún período no prescrito: no se
  comprueba, aunque el derecho a comprobar sea imprescriptible.
  Fuente: Ley 58/2003, arts. 66bis.1 y 115.1, párrafos segundo y tercero.
* El art. 69.1 remite al «apartado 8 del artículo anterior» sin precisar a cuál de sus párrafos: se
  entiende que la excepción es la del párrafo primero —obligación mancomunada en la que solo se reclama
  a uno de los obligados la parte que le corresponde—, que es la única que limita el aprovechamiento.
  Caso: dos obligados mancomunados por mitades; se reclama a uno solo su mitad y prescribe: la
  prescripción no aprovecha al otro, que conserva su propio cómputo.
  Fuente: Ley 58/2003, arts. 69.1 y 68.8, párrafo primero.
* El art. 66bis.2, párrafo segundo, distingue dos supuestos de inclusión de la comprobación en el objeto
  del procedimiento: la inspección de alcance general del art. 148 sobre obligaciones y períodos no
  prescritos, donde se entiende incluida, y los demás casos, que exigen mención expresa con indicación
  de los ejercicios o períodos en que se generó el derecho a compensar o aplicar.
  Caso: inspección de alcance general por el ejercicio 2020, no prescrito, con bases pendientes de
  compensación generadas en 2014 y no prescritas: se entienden incluidas sin mención expresa. Si la
  inspección es parcial y no menciona la comprobación, no puede regularizar esas bases.
  Fuente: Ley 58/2003, arts. 66bis.2, párrafo segundo, y 148.1 y 148.2 (actuaciones de alcance general o
  parcial).

Laguna: el art. 66bis.2 no fija el dies a quo cuando en el ejercicio en que se generó el derecho a
compensar o aplicar no existía obligación de presentar declaración o autoliquidación. El modelo lo deja
como dato (`BaseCompensable.aniosDesdeFinPlazoReglamentario`) y no inventa una fecha.
-/

namespace LeyEspanola.LGT.Prescripcion

open LeyEspanola.LGT

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 70.3: el inciso «y, en todo caso, en los supuestos a que se refiere el artículo 66.bis.2 y 3»
  se lee como un mínimo, de modo que la obligación de justificar se mantiene mientras no expire el mayor
  de los dos plazos. `true` = mínimo (lectura adoptada); `false` = la obligación se agota con el plazo
  de prescripción del derecho a determinar las deudas afectadas.
  Caso: una deducción generada en el ejercicio 2016 se aplicó en 2020. El plazo especial del art. 66bis.2
  cuenta desde el plazo reglamentario de 2016 —el cómputo empieza el día 183 de 2017 y los diez años
  vencen el día 183 de 2027—, mientras que el derecho a determinar la deuda de 2020 prescribe a los cuatro
  años, el día 183 de 2025: con `true` hay que justificar los datos hasta 2027 y con `false` basta hasta
  2025. El plazo especial no se cuenta desde el año de aplicación (2020), que lo llevaría a 2031.
  Fuente: Ley 58/2003, arts. 70.3 y 66bis.2 en el texto consolidado a 25/11/2026; el art. 66bis lo añadió
  y el art. 70.3 lo modificó el art. único, apartados 8 y 12, de la Ley 34/2015, de 21 de septiembre
  (BOE-A-2015-10143), que somete a comprobación las bases, cuotas y deducciones pendientes. -/
  justificacionComoMinimoDelPlazoEspecial : Bool := true

/-! ## Los derechos que prescriben y el plazo general (art. 66) -/

/-- Los cuatro derechos que el art. 66 de la LGT somete a plazo de prescripción. -/
inductive Derecho where
  /-- [LGT 66.a] El derecho de la Administración para determinar la deuda tributaria mediante la
  oportuna liquidación. -/
  | determinarDeuda
  /-- [LGT 66.b] El derecho de la Administración para exigir el pago de las deudas tributarias
  liquidadas y autoliquidadas. -/
  | exigirPago
  /-- [LGT 66.c] El derecho a solicitar las devoluciones derivadas de la normativa de cada tributo, las
  devoluciones de ingresos indebidos y el reembolso del coste de las garantías. -/
  | solicitarDevolucion
  /-- [LGT 66.d] El derecho a obtener esas devoluciones y el reembolso del coste de las garantías. -/
  | obtenerDevolucion
  deriving Repr, DecidableEq

/-- [LGT 66] Plazo general de prescripción: cuatro años. -/
def aniosGenerales : Nat := 4

/-- [LGT 66bis.2] Plazo especial para iniciar la comprobación de bases o cuotas compensadas o pendientes
de compensación y de deducciones aplicadas o pendientes de aplicación: diez años. -/
def aniosBaseComprobacion : Nat := 10

/-- [LGT 66] Los cuatro derechos del art. 66 prescriben a los cuatro años. -/
def plazoAnios : Derecho → Nat
  | .determinarDeuda => aniosGenerales
  | .exigirPago => aniosGenerales
  | .solicitarDevolucion => aniosGenerales
  | .obtenerDevolucion => aniosGenerales

/-- [LGT 66] ¿Ha prescrito el derecho `d` cuando han transcurrido `transcurridos` años desde el inicio
del cómputo del art. 67? -/
def HaPrescrito (d : Derecho) (transcurridos : Nat) : Bool :=
  plazoAnios d ≤ transcurridos

/-- Los cuatro derechos del art. 66. -/
def derechos : List Derecho :=
  [.determinarDeuda, .exigirPago, .solicitarDevolucion, .obtenerDevolucion]

/-- [LGT 66] El plazo es el mismo para los cuatro derechos. -/
theorem plazoAnios_eq_general (d : Derecho) : plazoAnios d = 4 := by
  cases d <;> rfl

/-- [LGT 66] Los cuatro derechos del art. 66 prescriben a los cuatro años. -/
theorem los_cuatro_derechos_prescriben_a_cuatro_anios :
    derechos.all (fun d => plazoAnios d == 4) = true := by
  decide

/-- [LGT 66] A los cuatro años el derecho está prescrito. -/
example : HaPrescrito .determinarDeuda 4 = true := by decide
example : HaPrescrito .obtenerDevolucion 4 = true := by decide
/-- [LGT 66] A los tres años y once meses todavía no lo está. -/
example : HaPrescrito .exigirPago 3 = false := by decide
example : HaPrescrito .solicitarDevolucion 0 = false := by decide

/-- [LGT 66] Antes de cumplirse el plazo de cuatro años el derecho no ha prescrito. -/
theorem no_prescribe_antes_del_plazo (d : Derecho) (transcurridos : Nat)
    (h : transcurridos < plazoAnios d) : HaPrescrito d transcurridos = false := by
  unfold HaPrescrito
  exact decide_eq_false (Nat.not_le.mpr h)

/-- [LGT 66] Cumplido el plazo, el derecho está prescrito y lo está para siempre: el tiempo transcurrido
solo puede aumentar. -/
theorem la_prescripcion_no_se_deshace (d : Derecho) {antes despues : Nat} (h : antes ≤ despues)
    (ha : HaPrescrito d antes = true) : HaPrescrito d despues = true := by
  unfold HaPrescrito at *
  rw [decide_eq_true_eq] at ha ⊢
  exact Nat.le_trans ha h

/-! ## El derecho a comprobar e investigar (art. 66 bis) -/

/-- Datos de una comprobación o investigación de hechos acontecidos en un período ya prescrito
([LGT 66bis.1], con [LGT 115.1]). -/
structure HechosPrescritos where
  /-- ¿El período en que acontecieron los hechos tiene prescrito el derecho a determinar la deuda
  ([LGT 66.a])? -/
  periodoPrescrito : Bool := true
  /-- ¿Los hechos han de surtir efectos fiscales en un período no prescrito, o la comprobación resulta
  precisa en relación con un derecho del art. 66 no prescrito? ([LGT 115.1], párrafos segundo y
  tercero) -/
  eficaciaEnPeriodoNoPrescrito : Bool := true
  /-- ¿La comprobación recae sobre bases o cuotas compensadas o pendientes de compensación o sobre
  deducciones aplicadas o pendientes de aplicación, sujetas por tanto al límite del art. 66bis.2? -/
  basesCuotasODeducciones : Bool := false
  /-- Años transcurridos desde el día siguiente a la finalización del plazo reglamentario del ejercicio
  o período en que se generó el derecho a compensar o aplicar, cuando la comprobación es de las del
  art. 66bis.2. -/
  aniosDesdeFinPlazoReglamentario : Nat := 0
  deriving Repr, DecidableEq

/-- [LGT 66bis.1] La prescripción de los derechos del art. 66 no afecta al derecho de la Administración
para realizar comprobaciones e investigaciones conforme al art. 115, salvo lo dispuesto en el apartado
siguiente: los hechos de un período prescrito se comprueban si han de surtir efectos en un período no
prescrito, y no se comprueban si recaen sobre bases, cuotas o deducciones que ya han agotado el plazo
especial de diez años. -/
def HechosPrescritos.admisible (h : HechosPrescritos) : Prop :=
  (h.periodoPrescrito = false ∨ h.eficaciaEnPeriodoNoPrescrito = true) ∧
    (h.basesCuotasODeducciones = false ∨
      h.aniosDesdeFinPlazoReglamentario < aniosBaseComprobacion)

instance (h : HechosPrescritos) : Decidable h.admisible := by
  unfold HechosPrescritos.admisible
  infer_instance

/-- [LGT 66bis.1] Los hechos de un período prescrito con eficacia en un período no prescrito se
comprueban. -/
example : HechosPrescritos.admisible { periodoPrescrito := true, eficaciaEnPeriodoNoPrescrito := true } := by
  decide

/-- [LGT 66bis.1] Los hechos de un período prescrito sin eficacia en ningún período no prescrito no se
comprueban, aunque el derecho a comprobar no prescriba. -/
example : ¬ HechosPrescritos.admisible { periodoPrescrito := true, eficaciaEnPeriodoNoPrescrito := false } := by
  decide

/-- [LGT 66bis.1] De un período no prescrito se comprueba todo, sin necesidad de eficacia en otro
período. -/
example : HechosPrescritos.admisible { periodoPrescrito := false, eficaciaEnPeriodoNoPrescrito := false } := by
  decide

/-- [LGT 66bis.2] Una base o cuota pendiente de compensación generada nueve años atrás todavía se puede
comprobar. -/
example : HechosPrescritos.admisible
    { basesCuotasODeducciones := true, aniosDesdeFinPlazoReglamentario := 9 } := by decide

/-- [LGT 66bis.2] La misma base, diez años después, ya no. -/
example : ¬ HechosPrescritos.admisible
    { basesCuotasODeducciones := true, aniosDesdeFinPlazoReglamentario := 10 } := by decide

/-- [LGT 66bis.1] El límite de los diez años del art. 66bis.2 vence la imprescriptibilidad del derecho a
comprobar: la base o cuota que lo ha agotado no se comprueba ni con eficacia en un período no
prescrito. -/
theorem el_limite_de_los_diez_anios_vence_la_imprescriptibilidad (h : HechosPrescritos)
    (hb : h.basesCuotasODeducciones = true) (ha : aniosBaseComprobacion ≤ h.aniosDesdeFinPlazoReglamentario) :
    ¬ h.admisible := by
  intro hh
  have h2 : h.aniosDesdeFinPlazoReglamentario < aniosBaseComprobacion := by
    rcases hh.2 with h3 | h3
    · rw [hb] at h3; exact absurd h3 (by decide)
    · exact h3
  exact absurd h2 (Nat.not_lt.mpr ha)

/-- [LGT 66bis.1] Sin eficacia en un período no prescrito, los hechos de un período prescrito no se
comprueban. -/
theorem sin_eficacia_en_periodo_no_prescrito_no_se_comprueban_los_hechos (h : HechosPrescritos)
    (hp : h.periodoPrescrito = true) (he : h.eficaciaEnPeriodoNoPrescrito = false) : ¬ h.admisible := by
  intro hh
  rcases hh.1 with h1 | h1
  · rw [hp] at h1; exact absurd h1 (by decide)
  · rw [he] at h1; exact absurd h1 (by decide)

/-- Datos de la comprobación de bases o cuotas compensadas o pendientes de compensación y de deducciones
aplicadas o pendientes de aplicación ([LGT 66bis.2]). -/
structure BaseCompensable where
  /-- Años transcurridos desde el día siguiente a aquel en que finalizó el plazo reglamentario para
  presentar la declaración o autoliquidación del ejercicio o período impositivo en que se generó el
  derecho a compensar las bases o cuotas o a aplicar las deducciones. -/
  aniosDesdeFinPlazoReglamentario : Nat := 0
  /-- ¿Las obligaciones y períodos del procedimiento tienen su derecho a liquidar sin prescribir?
  (párrafo tercero del art. 66bis.2) -/
  derechoALiquidarNoPrescrito : Bool := true
  /-- ¿Es una inspección de alcance general a la que se refiere el art. 148? (párrafo segundo) -/
  inspeccionAlcanceGeneral : Bool := false
  /-- ¿Se menciona expresamente en el objeto del procedimiento la comprobación de estas bases, cuotas o
  deducciones, con indicación de los ejercicios o períodos en que se generó el derecho? (párrafo
  segundo, «en otro caso») -/
  mencionExpresaEnElObjeto : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 66bis.2] El derecho a iniciar el procedimiento de comprobación de bases, cuotas o deducciones
prescribe a los diez años contados desde el día siguiente a la finalización del plazo reglamentario del
ejercicio o período en que se generó el derecho a compensar o aplicar. -/
def BaseCompensable.prescripcionEspecial (b : BaseCompensable) : Bool :=
  aniosBaseComprobacion ≤ b.aniosDesdeFinPlazoReglamentario

/-- [LGT 66bis.2] Mientras no haya prescrito, el derecho especial está vivo. -/
def BaseCompensable.dentroDelPlazoEspecial (b : BaseCompensable) : Prop :=
  b.prescripcionEspecial = false

instance (b : BaseCompensable) : Decidable b.dentroDelPlazoEspecial :=
  inferInstanceAs (Decidable (b.prescripcionEspecial = false))

/-- [LGT 66bis.2] La comprobación de bases, cuotas o deducciones solo cabe mientras no haya prescrito el
derecho especial (párrafo primero) y en el curso de procedimientos relativos a obligaciones y períodos
cuyo derecho a liquidar no esté prescrito (párrafo tercero). -/
def BaseCompensable.admisible (b : BaseCompensable) : Prop :=
  b.dentroDelPlazoEspecial ∧ b.derechoALiquidarNoPrescrito = true

instance (b : BaseCompensable) : Decidable b.admisible := by
  unfold BaseCompensable.admisible
  infer_instance

/-- [LGT 66bis.2] En la inspección de alcance general sobre obligaciones y períodos no prescritos, la
comprobación de la totalidad de las bases o cuotas pendientes de compensación y de las deducciones
pendientes de aplicación cuyo derecho a comprobar no ha prescrito se entiende incluida en todo caso en
el objeto del procedimiento. -/
def BaseCompensable.incluidaEnTodoCaso (b : BaseCompensable) : Prop :=
  b.inspeccionAlcanceGeneral = true ∧ b.derechoALiquidarNoPrescrito = true ∧
    b.dentroDelPlazoEspecial

instance (b : BaseCompensable) : Decidable b.incluidaEnTodoCaso := by
  unfold BaseCompensable.incluidaEnTodoCaso
  infer_instance

/-- [LGT 66bis.2] La comprobación está en el objeto del procedimiento si se entiende incluida en todo
caso o si se menciona expresamente con indicación de los ejercicios o períodos en que se generó el
derecho. -/
def BaseCompensable.enElObjeto (b : BaseCompensable) : Prop :=
  b.incluidaEnTodoCaso ∨ b.mencionExpresaEnElObjeto = true

instance (b : BaseCompensable) : Decidable b.enElObjeto := by
  unfold BaseCompensable.enElObjeto
  infer_instance

/-- [LGT 66bis.2] En la inspección de alcance general por períodos no prescritos no hace falta mención
expresa: la comprobación de las bases pendientes no prescritas se entiende incluida. -/
theorem en_inspeccion_de_alcance_general_no_hace_falta_mencion_expresa (b : BaseCompensable)
    (h : b.incluidaEnTodoCaso) : b.enElObjeto :=
  Or.inl h

/-- [LGT 66bis.2] Fuera de la inspección de alcance general, la comprobación exige mención expresa aunque
el derecho a comprobar no haya prescrito: la inspección parcial no la incluye de oficio. -/
theorem fuera_de_la_inspeccion_de_alcance_general_hace_falta_mencion_expresa (b : BaseCompensable)
    (ha : b.inspeccionAlcanceGeneral = false) (hm : b.mencionExpresaEnElObjeto = false) :
    ¬ b.enElObjeto := by
  intro h
  rcases h with h1 | h2
  · have h3 : b.inspeccionAlcanceGeneral = true := h1.1
    rw [ha] at h3
    exact absurd h3 (by decide)
  · rw [hm] at h2
    exact absurd h2 (by decide)

/-- [LGT 66bis.2] La comprobación no cabe si el derecho a liquidar de las obligaciones y períodos del
procedimiento ya ha prescrito, aunque el derecho a comprobar las bases siga vivo. -/
theorem sin_derecho_a_liquidar_no_se_comprueban_las_bases (b : BaseCompensable)
    (h : b.derechoALiquidarNoPrescrito = false) : ¬ b.admisible := by
  intro hh
  have h2 : b.derechoALiquidarNoPrescrito = true := hh.2
  rw [h] at h2
  exact absurd h2 (by decide)

/-- [LGT 66bis.2] La base generada en el ejercicio o período `n` años atrás se puede comprobar mientras
`n` no llegue a diez. -/
example : BaseCompensable.admisible { aniosDesdeFinPlazoReglamentario := 9 } := by decide

/-- [LGT 66bis.2] La que se generó diez años atrás ya no. -/
example : ¬ BaseCompensable.admisible { aniosDesdeFinPlazoReglamentario := 10 } := by decide

/-- [LGT 66bis.2] La base pendiente de compensación generada en 2014 y no prescrita se entiende incluida
en la inspección de alcance general por 2020. -/
example : BaseCompensable.enElObjeto
    { aniosDesdeFinPlazoReglamentario := 6, inspeccionAlcanceGeneral := true } := by decide

/-- [LGT 66bis.2] La misma base en una inspección parcial sin mención expresa no está en el objeto. -/
example : ¬ BaseCompensable.enElObjeto
    { aniosDesdeFinPlazoReglamentario := 6, inspeccionAlcanceGeneral := false } := by decide

/-- [LGT 66bis.3] Salvo que la normativa propia de cada tributo establezca otra cosa, la limitación del
derecho a comprobar no afecta a la obligación de aportar las liquidaciones o autoliquidaciones en que
se incluyeron las bases, cuotas o deducciones y la contabilidad con ocasión de procedimientos de
comprobación e investigación de ejercicios no prescritos en los que se produjeron las compensaciones o
aplicaciones. -/
def aportacionExigible (normativaPropiaOtraCosa : Bool) : Bool :=
  if normativaPropiaOtraCosa then false else true

/-- [LGT 66bis.3] Sin norma propia del tributo que lo impida, la aportación se exige. -/
example : aportacionExigible false = true := by decide

/-- [LGT 66bis.3] La normativa propia del tributo puede excluir la aportación. -/
example : aportacionExigible true = false := by decide

/-- [LGT 66bis.3] Agotado el plazo especial, la comprobación ya no cabe, pero la limitación del derecho a
comprobar no exime de aportar las liquidaciones o autoliquidaciones en que se incluyeron las bases,
cuotas o deducciones y la contabilidad en el procedimiento sobre los ejercicios no prescritos en que se
produjeron las compensaciones o aplicaciones. -/
theorem la_limitacion_del_derecho_a_comprobar_no_exime_de_aportar (b : BaseCompensable)
    (hb : b.prescripcionEspecial = true) :
    ¬ b.admisible ∧ aportacionExigible false = true := by
  constructor
  · intro hh
    have h1 : b.prescripcionEspecial = false := hh.1
    rw [hb] at h1
    exact absurd h1 (by decide)
  · unfold aportacionExigible
    rw [ite_eq_right (by decide)]

/-! ## El cómputo de los plazos de prescripción (art. 67) -/

/-- Fecha reducida al año y al día del año (de 1 a 365), que es la granularidad con la que el art. 67
cuenta los plazos de prescripción. -/
structure FechaAnual where
  anio : Nat
  dia : Nat
  deriving Repr, DecidableEq

/-- [LGT 67.1] El cómputo empieza el día siguiente al hecho que lo abre. -/
def FechaAnual.diaSiguiente (f : FechaAnual) : FechaAnual :=
  if f.dia < 365 then ⟨f.anio, f.dia + 1⟩ else ⟨f.anio + 1, 1⟩

/-- [LGT 67.1] Fecha del primer día del cómputo. Regla general: el día siguiente al hecho que lo abre. En
los tributos de cobro periódico por recibo, cuando para determinar la deuda tributaria mediante la oportuna
liquidación no sea necesaria la presentación de declaración o autoliquidación, el cómputo empieza el mismo
día del devengo y no el día siguiente: eso es lo que selecciona `esCobroPeriodicoPorRecibo := true`. -/
def inicioDelComputo (f : FechaAnual) (esCobroPeriodicoPorRecibo : Bool := false) : FechaAnual :=
  if esCobroPeriodicoPorRecibo then f else f.diaSiguiente

/-- [LGT 67.1] Vencimiento de un plazo de años contado «de fecha a fecha» desde el primer día del
cómputo. -/
def FechaAnual.venceA (f : FechaAnual) (anios : Nat) : FechaAnual :=
  ⟨f.anio + anios, f.dia⟩

/-- [LGT 67.1] El día siguiente, dentro del mismo año. -/
theorem diaSiguiente_dentroDelAnio (f : FechaAnual) (h : f.dia < 365) :
    f.diaSiguiente = ⟨f.anio, f.dia + 1⟩ := by
  unfold FechaAnual.diaSiguiente
  rw [ite_eq_left h]

/-- [LGT 67.1] El día siguiente al último día del año es el primero del año siguiente. -/
theorem diaSiguiente_cambiaDeAnio (f : FechaAnual) (h : ¬ f.dia < 365) :
    f.diaSiguiente = ⟨f.anio + 1, 1⟩ := by
  unfold FechaAnual.diaSiguiente
  rw [ite_eq_right h]

/-- [LGT 67.1] Un hecho del último día de 2016 abre el cómputo el 1 de enero de 2017. -/
example : inicioDelComputo ⟨2016, 365⟩ = ⟨2017, 1⟩ := by decide

/-- [LGT 67.1] Un hecho del día 182 de 2016 abre el cómputo el día 183 del mismo año. -/
example : inicioDelComputo ⟨2016, 182⟩ = ⟨2016, 183⟩ := by decide

/-- [LGT 67.1] El recibo de un tributo de cobro periódico por recibo cuyo devengo cae el último día de 2016
abre el cómputo ese mismo día, el 31 de diciembre de 2016, y no el 1 de enero de 2017: el párrafo segundo del
caso a) no aplica el «día siguiente». -/
example : inicioDelComputo ⟨2016, 365⟩ true = ⟨2016, 365⟩ := by decide

/-- [LGT 67.1] El mismo devengo por la regla general abre el cómputo el día siguiente, el 1 de enero de 2017:
la excepción del cobro periódico por recibo adelanta un día el inicio del cómputo. -/
example : inicioDelComputo ⟨2016, 365⟩ false = ⟨2017, 1⟩ := by decide

/-- [LGT 67.1] El devengo del día 182 de 2016 abre el cómputo ese mismo día en el cobro periódico por recibo
y el 183 por la regla general: los dos inicios difieren en un día. -/
example : inicioDelComputo ⟨2016, 182⟩ true = ⟨2016, 182⟩ ∧
    inicioDelComputo ⟨2016, 182⟩ false = ⟨2016, 183⟩ := by decide

/-- [LGT 67.1] En los tributos de cobro periódico por recibo el cómputo empieza el día del devengo: no se
aplica el «día siguiente» del párrafo segundo del caso a) del art. 67.1. -/
theorem en_el_cobro_periodico_por_recibo_el_computo_empieza_el_dia_del_devengo (f : FechaAnual) :
    inicioDelComputo f true = f := by
  simp [inicioDelComputo]

/-- [LGT 67.1] Fuera del cobro periódico por recibo el cómputo empieza el día siguiente al hecho que lo abre. -/
theorem fuera_del_cobro_periodico_por_recibo_el_computo_empieza_el_dia_siguiente (f : FechaAnual) :
    inicioDelComputo f = f.diaSiguiente := by
  simp [inicioDelComputo]

/-- [LGT 67.1] El plazo vence el mismo día del año, los años del plazo después del inicio del cómputo. -/
theorem vence_el_mismo_dia_del_anio (f : FechaAnual) (anios : Nat) :
    f.venceA anios = ⟨f.anio + anios, f.dia⟩ :=
  rfl

/-- [LGT 66] [LGT 67.1] Vencimiento del plazo de prescripción del derecho `d` si el cómputo se abrió en
`inicio`. -/
def vencimiento (d : Derecho) (inicio : FechaAnual) : FechaAnual :=
  inicio.venceA (plazoAnios d)

/-- [LGT 66] [LGT 67.1] ¿Ha prescrito el derecho `d` en la fecha `hoy` si el cómputo se abrió en `inicio`?
Se compara por años y, dentro del mismo año, por el día del año. -/
def HaPrescritoEn (d : Derecho) (inicio hoy : FechaAnual) : Bool :=
  let v := vencimiento d inicio
  v.anio < hoy.anio || (v.anio == hoy.anio && Nat.ble v.dia hoy.dia)

/-- [LGT 66] [LGT 67.1] El plazo reglamentario que termina el día 182 de 2016 abre el cómputo el 183 y el
derecho a determinar la deuda prescribe el 183 de 2020. -/
example : HaPrescritoEn .determinarDeuda (inicioDelComputo ⟨2016, 182⟩) ⟨2020, 183⟩ = true := by
  decide

/-- [LGT 66] [LGT 67.1] El día anterior, 182 de 2020, todavía no ha prescrito. -/
example : HaPrescritoEn .determinarDeuda (inicioDelComputo ⟨2016, 182⟩) ⟨2020, 182⟩ = false := by
  decide

/-- [LGT 66] [LGT 67.1] El recibo con devengo el día 365 de 2016 prescribe, con el cómputo del cobro periódico
por recibo, el día 365 de 2020. -/
example : HaPrescritoEn .determinarDeuda (inicioDelComputo ⟨2016, 365⟩ true) ⟨2020, 365⟩ = true := by
  decide

/-- [LGT 66] [LGT 67.1] El mismo devengo por la regla general no ha prescrito ese día: su cómputo empieza el
1 de enero de 2017 y vence el 1 de enero de 2021. -/
example : HaPrescritoEn .determinarDeuda (inicioDelComputo ⟨2016, 365⟩) ⟨2020, 365⟩ = false := by
  decide

/-- [LGT 66] [LGT 67.1] Pasado el año del vencimiento, el derecho está prescrito sea cual sea el día. -/
example : HaPrescritoEn .obtenerDevolucion ⟨2016, 183⟩ ⟨2021, 1⟩ = true := by decide

/-- [LGT 66] [LGT 67.1] Cumplidos los años del plazo, el mismo día del año, el derecho está prescrito. -/
theorem prescribe_el_mismo_dia_del_cuarto_anio (d : Derecho) (inicio : FechaAnual) :
    HaPrescritoEn d inicio ⟨inicio.anio + plazoAnios d, inicio.dia⟩ = true := by
  unfold HaPrescritoEn vencimiento FechaAnual.venceA
  simp

/-- [LGT 66] [LGT 67.1] Antes de cumplirse los años del plazo el derecho no ha prescrito. -/
theorem no_prescribe_antes_del_vencimiento (d : Derecho) (inicio hoy : FechaAnual)
    (h : hoy.anio < inicio.anio + plazoAnios d) : HaPrescritoEn d inicio hoy = false := by
  have hlt : ¬ (inicio.anio + plazoAnios d < hoy.anio) := Nat.not_lt.mpr (Nat.le_of_lt h)
  have hne : (inicio.anio + plazoAnios d == hoy.anio) = false :=
    beq_eq_false_iff_ne.mpr (Nat.ne_of_gt h)
  simp [HaPrescritoEn, vencimiento, FechaAnual.venceA, hlt, hne]

/-- [LGT 66] [LGT 67.1] Los dos cómputos del módulo coinciden: cumplido el plazo de años, el derecho está
prescrito tanto contando los años transcurridos como comparando la fecha con la del vencimiento. -/
theorem el_computo_en_fechas_coincide_con_el_de_anios (d : Derecho) (inicio : FechaAnual) :
    HaPrescritoEn d inicio ⟨inicio.anio + plazoAnios d, inicio.dia⟩ = HaPrescrito d (plazoAnios d) := by
  rw [prescribe_el_mismo_dia_del_cuarto_anio]
  unfold HaPrescrito
  rw [plazoAnios_eq_general]
  decide

/-- [LGT 67] Hechos que abren el cómputo del plazo de prescripción. -/
inductive HechoInicial where
  /-- [LGT 67.1] Caso a): el día siguiente a aquel en que finalice el plazo reglamentario para presentar
  la correspondiente declaración o autoliquidación. -/
  | finPlazoReglamentarioDeclaracion
  /-- [LGT 67.1] Caso a) en los tributos de cobro periódico por recibo: el día de devengo del tributo —y
  no el siguiente—, cuando para determinar la deuda no sea necesaria la presentación de declaración o
  autoliquidación. -/
  | devengoDelTributo
  /-- [LGT 67.1] Caso b): el día siguiente a aquel en que finalice el plazo de pago en período
  voluntario. -/
  | finPlazoPagoVoluntario
  /-- [LGT 67.1] Caso c): el día siguiente a aquel en que finalice el plazo para solicitar la devolución
  derivada de la normativa de cada tributo o, en defecto de plazo, el día siguiente a aquel en que pudo
  solicitarse. -/
  | finPlazoParaSolicitarDevolucion
  /-- [LGT 67.1] Caso c): el día siguiente a aquel en que se realizó el ingreso indebido. -/
  | ingresoIndebido
  /-- [LGT 67.1] Caso c): el ingreso indebido realizado dentro del plazo de la autoliquidación computa
  desde el día siguiente a la finalización de ese plazo. -/
  | finPlazoAutoliquidacionConIngresoIndebido
  /-- [LGT 67.1] Caso c): el día siguiente a aquel en que adquiera firmeza la sentencia o resolución
  administrativa que declare total o parcialmente improcedente el acto impugnado. -/
  | firmezaSentenciaOResolucionAdministrativa
  /-- [LGT 67.1] Caso c): tributos que gravan una misma operación e incompatibles entre sí, el plazo para
  solicitar la devolución del ingreso indebido del tributo improcedente computa desde la resolución del
  órgano específicamente previsto para dirimir cuál es el tributo procedente. -/
  | resolucionTributoIncompatible
  /-- [LGT 67.1] Caso d): el día siguiente a aquel en que finalicen los plazos establecidos para efectuar
  las devoluciones. -/
  | finPlazoParaEfectuarDevolucion
  /-- [LGT 67.1] Caso d): el día siguiente a la fecha de notificación del acuerdo donde se reconozca el
  derecho a percibir la devolución o el reembolso del coste de las garantías. -/
  | notificacionAcuerdoReconocimiento
  /-- [LGT 67.2] Responsables: los hechos que constituyen el presupuesto de la responsabilidad, cuando se
  producen después del plazo de pago en período voluntario del deudor principal. -/
  | produccionDeLosHechosDeLaResponsabilidad
  /-- [LGT 67.2] Responsables subsidiarios: la notificación de la última actuación recaudatoria
  practicada al deudor principal o a cualquiera de los responsables solidarios. -/
  | ultimaActuacionRecaudatoria
  deriving Repr, DecidableEq

/-- [LGT 67.1] Hechos que abren el cómputo de cada uno de los cuatro derechos del art. 66. -/
def diesAQuo : Derecho → List HechoInicial
  | .determinarDeuda =>
      [.finPlazoReglamentarioDeclaracion, .devengoDelTributo]
  | .exigirPago => [.finPlazoPagoVoluntario]
  | .solicitarDevolucion =>
      [.finPlazoParaSolicitarDevolucion, .ingresoIndebido, .finPlazoAutoliquidacionConIngresoIndebido,
       .firmezaSentenciaOResolucionAdministrativa, .resolucionTributoIncompatible]
  | .obtenerDevolucion =>
      [.finPlazoParaEfectuarDevolucion, .notificacionAcuerdoReconocimiento]

/-- [LGT 67.1] ¿Abre `hecho` el cómputo del plazo del derecho `d`? -/
def AbreElComputo (d : Derecho) (hecho : HechoInicial) : Prop :=
  hecho ∈ diesAQuo d

instance (d : Derecho) (hecho : HechoInicial) : Decidable (AbreElComputo d hecho) :=
  inferInstanceAs (Decidable (_ ∈ _))

/-- [LGT 67.1] El caso a) computa desde el fin del plazo reglamentario de la declaración. -/
example : AbreElComputo .determinarDeuda .finPlazoReglamentarioDeclaracion := by decide

/-- [LGT 67.1] En los tributos de cobro periódico por recibo el caso a) computa desde el devengo. -/
example : AbreElComputo .determinarDeuda .devengoDelTributo := by decide

/-- [LGT 67.1] El devengo no abre el cómputo del derecho a exigir el pago. -/
example : ¬ AbreElComputo .exigirPago .devengoDelTributo := by decide

/-- [LGT 67.1] La resolución del tributo incompatible abre el cómputo del derecho a solicitar la
devolución. -/
example : AbreElComputo .solicitarDevolucion .resolucionTributoIncompatible := by decide

/-- [LGT 67.1] El fin del plazo de pago en período voluntario no abre el cómputo del derecho a obtener la
devolución. -/
example : ¬ AbreElComputo .obtenerDevolucion .finPlazoPagoVoluntario := by decide

/-- [LGT 67.1] El caso b) tiene un único hecho inicial: el fin del plazo de pago en período voluntario. -/
theorem el_caso_b_solo_arranca_del_plazo_de_pago_voluntario (hecho : HechoInicial)
    (h : AbreElComputo .exigirPago hecho) : hecho = .finPlazoPagoVoluntario := by
  cases hecho <;> simp [AbreElComputo, diesAQuo] at h ⊢

/-- [LGT 67.1] Los derechos de devolución no computan desde el plazo de pago en período voluntario. -/
theorem las_devoluciones_no_computan_desde_el_plazo_de_pago_voluntario :
    ¬ AbreElComputo .solicitarDevolucion .finPlazoPagoVoluntario ∧
      ¬ AbreElComputo .obtenerDevolucion .finPlazoPagoVoluntario := by
  decide

/-- [LGT 67.2] Clase de responsable a efectos del cómputo. -/
inductive ClaseResponsable where
  /-- [LGT 67.2] Responsable solidario. -/
  | solidario
  /-- [LGT 67.2] Responsable subsidiario. -/
  | subsidiario
  deriving Repr, DecidableEq

/-- Datos del cómputo del plazo para exigir la obligación de pago a los responsables ([LGT 67.2]). -/
structure Responsable where
  clase : ClaseResponsable := .solidario
  /-- ¿Los hechos que constituyen el presupuesto de la responsabilidad se producen con posterioridad al
  plazo de pago en período voluntario del deudor principal? -/
  hechosPosteriores : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 67.2] Hecho que abre el cómputo del plazo para exigir la obligación de pago a los responsables:
para el solidario, el fin del plazo de pago en período voluntario del deudor principal, salvo que los
hechos del presupuesto sean posteriores, en cuyo caso computa desde que tuvieron lugar; para el
subsidiario, la notificación de la última actuación recaudatoria practicada al deudor principal o a
cualquiera de los responsables solidarios. -/
def Responsable.hechoInicial (r : Responsable) : HechoInicial :=
  match r.clase with
  | .solidario =>
      if r.hechosPosteriores then .produccionDeLosHechosDeLaResponsabilidad else .finPlazoPagoVoluntario
  | .subsidiario => .ultimaActuacionRecaudatoria

/-- [LGT 67.2] El plazo para exigir la obligación de pago a los responsables es el del art. 66.b: el
mismo para el solidario y para el subsidiario, que solo se diferencian en el hecho que abre el cómputo
(`Responsable.hechoInicial`). -/
def Responsable.prescrito (_r : Responsable) (aniosTranscurridos : Nat) : Bool :=
  HaPrescrito .exigirPago aniosTranscurridos

/-- [LGT 67.2] El responsable solidario computa desde el fin del plazo de pago en período voluntario del
deudor principal. -/
theorem el_solidario_computa_desde_el_plazo_voluntario_del_deudor_principal :
    (Responsable.mk .solidario false).hechoInicial = .finPlazoPagoVoluntario := by
  decide

/-- [LGT 67.2] Si los hechos del presupuesto de la responsabilidad son posteriores, el cómputo se inicia
cuando tuvieron lugar. -/
theorem los_hechos_posteriores_retrasan_el_inicio (r : Responsable) (h : r.clase = .solidario)
    (hp : r.hechosPosteriores = true) :
    r.hechoInicial = .produccionDeLosHechosDeLaResponsabilidad := by
  simp [Responsable.hechoInicial, h, hp]

/-- [LGT 67.2] Sin hechos posteriores, el solidario computa desde el plazo voluntario del deudor
principal. -/
theorem sin_hechos_posteriores_computa_desde_el_plazo_voluntario (r : Responsable)
    (h : r.clase = .solidario) (hp : r.hechosPosteriores = false) :
    r.hechoInicial = .finPlazoPagoVoluntario := by
  simp [Responsable.hechoInicial, h, hp]

/-- [LGT 67.2] El responsable subsidiario computa desde la notificación de la última actuación
recaudatoria. -/
theorem el_subsidiario_computa_desde_la_ultima_actuacion_recaudatoria (r : Responsable)
    (h : r.clase = .subsidiario) : r.hechoInicial = .ultimaActuacionRecaudatoria := by
  simp [Responsable.hechoInicial, h]

/-- [LGT 67.2] El responsable prescribe a los cuatro años del art. 66.b, sea solidario o subsidiario. -/
theorem el_responsable_prescribe_a_los_cuatro_anios (r : Responsable) (t : Nat) (h : 4 ≤ t) :
    r.prescrito t = true := by
  unfold Responsable.prescrito
  exact la_prescripcion_no_se_deshace .exigirPago h (by decide)

/-- [LGT 67.2] A los tres años el responsable todavía no ha prescrito. -/
example : (Responsable.mk .subsidiario false).prescrito 3 = false := by decide

/-! ## La interrupción de los plazos de prescripción (art. 68) -/

/-- Causas de interrupción de los plazos de prescripción del art. 68, con la letra del artículo que las
prevé en cada derecho. -/
inductive CausaInterrupcion where
  /-- [LGT 68.1.a] Cualquier acción de la Administración tributaria, realizada con conocimiento formal del
  obligado, conducente al reconocimiento, regularización, comprobación, inspección, aseguramiento y
  liquidación de todos o parte de los elementos de la obligación tributaria. -/
  | accionLiquidatoria
  /-- [LGT 68.1.b] [LGT 68.2.b] [LGT 68.3.b] [LGT 68.4.c] Interposición de reclamaciones o recursos de
  cualquier clase. -/
  | interposicionRecurso
  /-- [LGT 68.1.b] [LGT 68.2.b] [LGT 68.3.b] [LGT 68.4.c] Recurso ante la jurisdicción
  contencioso-administrativa, que interrumpe también los derechos de devolución —el 68.3.b y el 68.4.c
  comprenden la interposición de recursos de cualquier clase— y al que el apartado 7 somete un reinicio del
  cómputo distinto del general. -/
  | recursoContenciosoAdministrativo
  /-- [LGT 68.1.b] [LGT 68.2.b] Actuaciones realizadas con conocimiento formal del obligado en el curso de
  esas reclamaciones o recursos. -/
  | actuacionEnRecurso
  /-- [LGT 68.1.b] Remisión del tanto de culpa a la jurisdicción penal. -/
  | remisionTantoDeCulpa
  /-- [LGT 68.1.b] Presentación de denuncia ante el Ministerio Fiscal. -/
  | denunciaAnteElFiscal
  /-- [LGT 68.1.b] [LGT 68.2.b] Recepción de la comunicación de un órgano jurisdiccional en la que se
  ordene la paralización del procedimiento administrativo en curso. -/
  | comunicacionJudicialDeParalizacion
  /-- [LGT 68.1.c] Cualquier actuación fehaciente del obligado tributario conducente a la liquidación o
  autoliquidación de la deuda tributaria. -/
  | autoliquidacionOLiquidacionDelObligado
  /-- [LGT 68.2.a] Cualquier acción de la Administración tributaria, realizada con conocimiento formal del
  obligado, dirigida de forma efectiva a la recaudación de la deuda tributaria. -/
  | accionRecaudatoria
  /-- [LGT 68.2.b] Declaración del concurso del deudor. -/
  | declaracionDeConcurso
  /-- [LGT 68.2.b] Ejercicio de acciones civiles o penales dirigidas al cobro de la deuda tributaria. -/
  | accionesCivilesOPenales
  /-- [LGT 68.2.c] Cualquier actuación fehaciente del obligado tributario conducente al pago o extinción de
  la deuda tributaria. -/
  | pagoOExtincionPorElObligado
  /-- [LGT 68.3.a] Cualquier actuación fehaciente del obligado tributario que pretenda la devolución, el
  reembolso o la rectificación de su autoliquidación. -/
  | solicitudDeDevolucionOReembolso
  /-- [LGT 68.3.b] [LGT 68.4.c] Tramitación o resolución de reclamaciones o recursos de cualquier clase. -/
  | tramitacionOResolucionDeRecurso
  /-- [LGT 68.4.a] Cualquier acción de la Administración tributaria dirigida a efectuar la devolución o el
  reembolso. -/
  | accionDeDevolucion
  /-- [LGT 68.4.b] Cualquier actuación fehaciente del obligado tributario por la que exija el pago de la
  devolución o el reembolso. -/
  | exigenciaDelObligadoDeDevolucion
  deriving Repr, DecidableEq

/-- [LGT 68.1] [LGT 68.2] [LGT 68.3] [LGT 68.4] Causas de interrupción de cada uno de los cuatro derechos
del art. 66. -/
def causasDe : Derecho → List CausaInterrupcion
  | .determinarDeuda =>
      [.accionLiquidatoria, .interposicionRecurso, .recursoContenciosoAdministrativo, .actuacionEnRecurso,
       .remisionTantoDeCulpa, .denunciaAnteElFiscal, .comunicacionJudicialDeParalizacion,
       .autoliquidacionOLiquidacionDelObligado]
  | .exigirPago =>
      [.accionRecaudatoria, .interposicionRecurso, .recursoContenciosoAdministrativo, .actuacionEnRecurso,
       .declaracionDeConcurso, .accionesCivilesOPenales, .comunicacionJudicialDeParalizacion,
       .pagoOExtincionPorElObligado]
  | .solicitarDevolucion =>
      [.solicitudDeDevolucionOReembolso, .interposicionRecurso, .recursoContenciosoAdministrativo,
       .tramitacionOResolucionDeRecurso]
  | .obtenerDevolucion =>
      [.accionDeDevolucion, .exigenciaDelObligadoDeDevolucion, .interposicionRecurso,
       .recursoContenciosoAdministrativo, .tramitacionOResolucionDeRecurso]

/-- [LGT 68.1] [LGT 68.2] [LGT 68.3] [LGT 68.4] ¿Interrumpe la causa `k` el plazo del derecho `d`? -/
def Interrumpe (d : Derecho) (k : CausaInterrupcion) : Prop :=
  k ∈ causasDe d

instance (d : Derecho) (k : CausaInterrupcion) : Decidable (Interrumpe d k) :=
  inferInstanceAs (Decidable (_ ∈ _))

/-- [LGT 68.1.a] La acción de la Administración conducente a la liquidación interrumpe el derecho a
determinar la deuda. -/
example : Interrumpe .determinarDeuda .accionLiquidatoria := by decide

/-- [LGT 68.1.c] La autoliquidación del obligado interrumpe el derecho a determinar la deuda. -/
example : Interrumpe .determinarDeuda .autoliquidacionOLiquidacionDelObligado := by decide

/-- [LGT 68.2.a] La acción recaudatoria no interrumpe el derecho a determinar la deuda. -/
example : ¬ Interrumpe .determinarDeuda .accionRecaudatoria := by decide

/-- [LGT 68.2.c] El pago interrumpe el derecho a exigir el pago de la deuda. -/
example : Interrumpe .exigirPago .pagoOExtincionPorElObligado := by decide

/-- [LGT 68.1.a] La acción liquidatoria no interrumpe el derecho a exigir el pago. -/
example : ¬ Interrumpe .exigirPago .accionLiquidatoria := by decide

/-- [LGT 68.3.a] La solicitud de devolución interrumpe el derecho a solicitarla. -/
example : Interrumpe .solicitarDevolucion .solicitudDeDevolucionOReembolso := by decide

/-- [LGT 68.4.b] La exigencia del obligado interrumpe el derecho a obtener la devolución. -/
example : Interrumpe .obtenerDevolucion .exigenciaDelObligadoDeDevolucion := by decide

/-- [LGT 68.4.a] La acción de la Administración dirigida a devolver no interrumpe el derecho a solicitar
la devolución. -/
example : ¬ Interrumpe .solicitarDevolucion .accionDeDevolucion := by decide

/-- [LGT 68] El pago o la extinción de la deuda por el obligado solo interrumpe el derecho a exigir el
pago: no interrumpe el derecho a determinarla ni los derechos de devolución. -/
theorem el_pago_solo_interrumpe_el_derecho_a_exigir_el_pago :
    Interrumpe .exigirPago .pagoOExtincionPorElObligado ∧
      ¬ Interrumpe .determinarDeuda .pagoOExtincionPorElObligado ∧
      ¬ Interrumpe .solicitarDevolucion .pagoOExtincionPorElObligado ∧
      ¬ Interrumpe .obtenerDevolucion .pagoOExtincionPorElObligado := by
  decide

/-- [LGT 68.2.b] La declaración de concurso solo interrumpe el derecho a exigir el pago. -/
theorem el_concurso_solo_interrumpe_el_derecho_a_exigir_el_pago :
    Interrumpe .exigirPago .declaracionDeConcurso ∧
      ¬ Interrumpe .determinarDeuda .declaracionDeConcurso ∧
      ¬ Interrumpe .obtenerDevolucion .declaracionDeConcurso := by
  decide

/-- [LGT 68.1] [LGT 68.2] La tramitación o resolución de un recurso no interrumpe los plazos de la
Administración: el art. 68.3.b y el 68.4.c la prevén solo para los derechos de devolución. -/
theorem la_tramitacion_del_recurso_no_interrumpe_los_plazos_de_la_administracion :
    ¬ Interrumpe .determinarDeuda .tramitacionOResolucionDeRecurso ∧
      ¬ Interrumpe .exigirPago .tramitacionOResolucionDeRecurso := by
  decide

/-- [LGT 68.3.a] [LGT 68.4.b] La solicitud de la devolución y la exigencia de su pago son causas
distintas: cada una interrumpe un derecho distinto. -/
theorem solicitar_y_exigir_la_devolucion_son_causas_distintas :
    Interrumpe .solicitarDevolucion .solicitudDeDevolucionOReembolso ∧
      ¬ Interrumpe .solicitarDevolucion .exigenciaDelObligadoDeDevolucion ∧
      Interrumpe .obtenerDevolucion .exigenciaDelObligadoDeDevolucion ∧
      ¬ Interrumpe .obtenerDevolucion .solicitudDeDevolucionOReembolso := by
  decide

/-- Un acto concreto que puede interrumpir el plazo: la causa del art. 68 —o, en el marco de la asistencia
mutua, otra de naturaleza análoga ([LGT 68.5])— y las circunstancias que el texto exige o declara
irrelevantes. -/
structure Acto where
  causa : CausaInterrupcion := .accionLiquidatoria
  /-- ¿Se realizó con conocimiento formal del obligado tributario? -/
  conocimientoFormal : Bool := false
  /-- [LGT 68.1.a] ¿Se dirige inicialmente a una obligación tributaria distinta como consecuencia de la
  incorrecta declaración del obligado tributario? -/
  dirigidaInicialmenteAOtraObligacion : Bool := false
  /-- [LGT 68.5] ¿Se ha realizado en otro Estado en el marco de la asistencia mutua? -/
  enOtroEstadoAsistenciaMutua : Bool := false
  /-- [LGT 68.5] ¿Produce efectos interruptivos semejantes en el Estado en el que materialmente se
  realiza? -/
  efectosInterruptivosEnElOtroEstado : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 68.1.a] [LGT 68.1.b] [LGT 68.2.a] [LGT 68.2.b] Causas que el texto exige realizar «con
conocimiento formal del obligado tributario». -/
def exigeConocimientoFormal : CausaInterrupcion → Bool
  | .accionLiquidatoria => true
  | .actuacionEnRecurso => true
  | .accionRecaudatoria => true
  | _ => false

/-- [LGT 68.1] [LGT 68.2] [LGT 68.3] [LGT 68.4] [LGT 68.5] El acto interrumpe si su causa corresponde al
derecho y, cuando el texto lo exige, si se realizó con conocimiento formal del obligado. Ni la
circunstancia de dirigirse inicialmente a otra obligación ni los efectos que el acto tenga en el Estado
en el que materialmente se realiza cambian el resultado. -/
def Acto.interrumpe (d : Derecho) (a : Acto) : Prop :=
  Interrumpe d a.causa ∧ (exigeConocimientoFormal a.causa = true → a.conocimientoFormal = true)

instance (d : Derecho) (a : Acto) : Decidable (Acto.interrumpe d a) := by
  unfold Acto.interrumpe
  infer_instance

/-- [LGT 68.1.a] La acción liquidatoria con conocimiento formal interrumpe. -/
example : Acto.interrumpe .determinarDeuda { causa := .accionLiquidatoria, conocimientoFormal := true } := by
  decide

/-- [LGT 68.1.a] La acción liquidatoria sin conocimiento formal no interrumpe. -/
example : ¬ Acto.interrumpe .determinarDeuda { causa := .accionLiquidatoria } := by decide

/-- [LGT 68.1.b] La remisión del tanto de culpa interrumpe sin necesidad de conocimiento formal. -/
example : Acto.interrumpe .determinarDeuda { causa := .remisionTantoDeCulpa } := by decide

/-- [LGT 68.1.c] La autoliquidación del obligado interrumpe sin conocimiento formal, que el texto solo
exige a los actos de la Administración y a los realizados en el curso de recursos. -/
example : Acto.interrumpe .determinarDeuda { causa := .autoliquidacionOLiquidacionDelObligado } := by decide

/-- [LGT 68.1.a] El conocimiento formal solo se exige en las causas que lo prevén: una actuación del
obligado no se vuelve interruptiva por comunicarse formalmente. -/
theorem el_conocimiento_formal_solo_cuenta_en_las_causas_que_lo_exigen (k : CausaInterrupcion)
    (h : exigeConocimientoFormal k = false) (c : Bool) :
    (Acto.interrumpe .determinarDeuda { causa := k, conocimientoFormal := c } ↔
      Interrumpe .determinarDeuda k) := by
  unfold Acto.interrumpe
  rw [h]
  simp

/-- [LGT 68.1.a] La acción de la Administración sin conocimiento formal del obligado no interrumpe el
plazo. -/
theorem la_accion_sin_conocimiento_formal_no_interrumpe (a : Acto)
    (hc : a.causa = .accionLiquidatoria) (h : a.conocimientoFormal = false) :
    ¬ a.interrumpe .determinarDeuda := by
  intro hh
  have h1 : exigeConocimientoFormal a.causa = true → a.conocimientoFormal = true := hh.2
  rw [hc] at h1
  have h2 : a.conocimientoFormal = true := h1 rfl
  rw [h] at h2
  exact absurd h2 (by decide)

/-- [LGT 68.1.a] La acción interrumpe aunque se dirija inicialmente a una obligación tributaria distinta
como consecuencia de la incorrecta declaración del obligado. -/
theorem la_accion_interrumpe_aunque_se_dirija_a_otra_obligacion (d : Derecho) (a : Acto) (v : Bool) :
    a.interrumpe d ↔ { a with dirigidaInicialmenteAOtraObligacion := v }.interrumpe d :=
  Iff.rfl

/-- [LGT 68.5] Los efectos interruptivos no dependen de que el acto los produzca también en el Estado en
el que materialmente se realiza. -/
theorem la_asistencia_mutua_no_depende_de_los_efectos_en_el_otro_estado (d : Derecho) (a : Acto)
    (v : Bool) : a.interrumpe d ↔ { a with efectosInterruptivosEnElOtroEstado := v }.interrumpe d :=
  Iff.rfl

/-- [LGT 68.5] Efecto interruptivo de un acto de asistencia mutua, tal como lo computa el Estado que lo
recibe. -/
def Acto.efectoInterruptivo (d : Derecho) (a : Acto) : Bool :=
  if a.interrumpe d then true else false

/-- [LGT 68.5] El acto realizado en otro Estado en el marco de la asistencia mutua surte el mismo efecto
interruptivo aunque en ese Estado no lo produzca. -/
theorem el_efecto_interruptivo_es_el_mismo_aunque_alli_no_lo_sea (d : Derecho) (a : Acto) (v : Bool) :
    a.efectoInterruptivo d = { a with efectosInterruptivosEnElOtroEstado := v }.efectoInterruptivo d := by
  have h := la_asistencia_mutua_no_depende_de_los_efectos_en_el_otro_estado d a v
  unfold Acto.efectoInterruptivo
  by_cases hp : a.interrumpe d
  · rw [ite_eq_left hp, ite_eq_left (h.mp hp)]
  · rw [ite_eq_right hp, ite_eq_right (fun hh => hp (h.mpr hh))]

/-- [LGT 68.5] La remisión del tanto de culpa realizada en otro Estado interrumpe aunque allí no tenga
efectos interruptivos semejantes. -/
example : Acto.efectoInterruptivo .determinarDeuda
    { causa := .remisionTantoDeCulpa, enOtroEstadoAsistenciaMutua := true } = true := by decide

/-- [LGT 68.1.a] La acción liquidatoria sin conocimiento formal no tiene efecto interruptivo. -/
example : Acto.efectoInterruptivo .determinarDeuda { causa := .accionLiquidatoria } = false := by decide

/-- [LGT 68.6] [LGT 68.7] Momento en que se inicia de nuevo el cómputo del plazo tras la interrupción. -/
inductive MomentoReinicio where
  /-- [LGT 68.6] Regla general: producida la interrupción. -/
  | alProducirseLaInterrupcion
  /-- [LGT 68.7] Notificación de la resolución firme que pone fin al proceso judicial o levanta la
  paralización. -/
  | notificacionResolucionFirme
  /-- [LGT 68.7] Notificación del Ministerio Fiscal devolviendo el expediente. -/
  | notificacionDelFiscalDevolviendoElExpediente
  /-- [LGT 68.7] Firmeza de la resolución judicial de conclusión del concurso. -/
  | firmezaConclusionDelConcurso
  /-- [LGT 68.7] Aprobación del convenio, para las deudas tributarias no sometidas al mismo. -/
  | aprobacionDelConvenio
  /-- [LGT 68.7] Exigibilidad al deudor de las deudas tributarias sometidas al convenio concursal. -/
  | exigibilidadDeLasDeudasDelConvenio
  deriving Repr, DecidableEq

/-- [LGT 68.7] Causas del párrafo primero del apartado 7, cuya interrupción difiere el reinicio del cómputo
hasta la notificación de la resolución firme que ponga fin al proceso judicial o levante la paralización o
hasta la notificación del Ministerio Fiscal devolviendo el expediente. -/
def retrasaElReinicio : CausaInterrupcion → Bool
  | .recursoContenciosoAdministrativo => true
  | .accionesCivilesOPenales => true
  | .remisionTantoDeCulpa => true
  | .denunciaAnteElFiscal => true
  | .comunicacionJudicialDeParalizacion => true
  | _ => false

/-- [LGT 68.7] Causa del párrafo segundo del apartado 7, cuya interrupción difiere el reinicio del cómputo
hasta que adquiera firmeza la resolución judicial de conclusión del concurso. -/
def retrasaElReinicioHastaLaConclusionDelConcurso : CausaInterrupcion → Bool
  | .declaracionDeConcurso => true
  | _ => false

/-- [LGT 68.7] El reinicio diferido del apartado 7 no se aplica al plazo del derecho a exigir el pago cuando
no se hubiera acordado la suspensión en vía contencioso-administrativa (párrafo tercero). En otro caso, lo
difiere cualquiera de las causas de los párrafos primero y segundo. -/
def reinicioDiferidoAplicable (d : Derecho) (suspensionAcordadaEnContencioso : Bool)
    (k : CausaInterrupcion) : Bool :=
  if d = .exigirPago ∧ suspensionAcordadaEnContencioso = false then false
  else retrasaElReinicio k || retrasaElReinicioHastaLaConclusionDelConcurso k

/-- [LGT 68.6] [LGT 68.7] Momento en que se inicia de nuevo el cómputo tras la interrupción: el de la regla
general del apartado 6, el del párrafo primero del apartado 7 —notificación de la resolución firme o del
Ministerio Fiscal— o el del párrafo segundo —firmeza de la resolución judicial de conclusión del concurso—. -/
def momentoDeReinicio (d : Derecho) (suspensionAcordadaEnContencioso : Bool)
    (k : CausaInterrupcion) : MomentoReinicio :=
  if reinicioDiferidoAplicable d suspensionAcordadaEnContencioso k = true then
    if retrasaElReinicioHastaLaConclusionDelConcurso k = true then .firmezaConclusionDelConcurso
    else .notificacionResolucionFirme
  else .alProducirseLaInterrupcion

/-- [LGT 68.7] Interrumpido el plazo por la declaración de concurso del deudor, el cómputo se inicia de nuevo
cuando adquiere firmeza la resolución judicial de conclusión del concurso, y no al producirse la interrupción. -/
example : momentoDeReinicio .exigirPago true .declaracionDeConcurso = .firmezaConclusionDelConcurso := by
  decide

/-- [LGT 68.7] La declaración de concurso no reinicia el cómputo el día de la interrupción: entre las dos
reanudaciones posibles, el modelo devuelve la firmeza de la resolución judicial de conclusión del concurso. -/
theorem el_concurso_reinicia_con_la_firmeza_de_la_conclusion_del_concurso :
    momentoDeReinicio .exigirPago true .declaracionDeConcurso = .firmezaConclusionDelConcurso ∧
      momentoDeReinicio .exigirPago true .declaracionDeConcurso ≠ .alProducirseLaInterrupcion := by
  decide

/-- [LGT 68.7] Solo las causas del párrafo segundo difieren el reinicio hasta la conclusión del concurso; las
del párrafo primero lo difieren hasta la resolución firme que ponga fin al proceso judicial. -/
theorem solo_el_concurso_reinicia_con_la_conclusion_del_concurso :
    retrasaElReinicioHastaLaConclusionDelConcurso .declaracionDeConcurso = true ∧
      retrasaElReinicioHastaLaConclusionDelConcurso .recursoContenciosoAdministrativo = false ∧
      momentoDeReinicio .determinarDeuda false .recursoContenciosoAdministrativo =
        .notificacionResolucionFirme := by
  decide

/-- [LGT 68.7] La excepción del párrafo tercero no distingue causas: sin suspensión acordada en vía
contencioso-administrativa, el plazo del derecho a exigir el pago se inicia de nuevo al producirse la
interrupción también cuando lo interrumpe la declaración de concurso. -/
theorem sin_suspension_el_concurso_no_difiere_el_reinicio :
    momentoDeReinicio .exigirPago false .declaracionDeConcurso = .alProducirseLaInterrupcion := by
  decide

/-- [LGT 68.7] Alternativas de reanudación cuando la interrupción fue la remisión del tanto de culpa o la
denuncia ante el Ministerio Fiscal: la notificación de la resolución firme o la del Fiscal devolviendo el
expediente. -/
def reanudacionTrasProcesoPenal (notificacionDelFiscal : Bool) : MomentoReinicio :=
  if notificacionDelFiscal then .notificacionDelFiscalDevolviendoElExpediente
  else .notificacionResolucionFirme

/-- [LGT 68.7] Tras la declaración de concurso el cómputo se inicia de nuevo cuando adquiere firmeza la
resolución judicial de conclusión; si se aprueba convenio, en el momento de su aprobación para las deudas no
sometidas al mismo y cuando resultan exigibles para las sometidas. -/
def momentoDeReinicioTrasConcurso (convenioAprobado deudaSometidaAlConvenio : Bool) : MomentoReinicio :=
  if convenioAprobado then
    (if deudaSometidaAlConvenio then .exigibilidadDeLasDeudasDelConvenio else .aprobacionDelConvenio)
  else .firmezaConclusionDelConcurso

/-- [LGT 68.6] Producida la interrupción se inicia de nuevo el cómputo del plazo: vuelve a correr el plazo
completo desde el reinicio y no hay prescripción por el tiempo anterior a la interrupción. -/
theorem la_interrupcion_reinicia_el_plazo_completo (d : Derecho) (aniosDesdeElReinicio : Nat)
    (h : aniosDesdeElReinicio < aniosGenerales) : HaPrescrito d aniosDesdeElReinicio = false :=
  no_prescribe_antes_del_plazo d aniosDesdeElReinicio (by
    rw [plazoAnios_eq_general]
    exact h)

/-- [LGT 68.6] Interrumpido por una reclamación, el cómputo se inicia de nuevo al producirse la
interrupción. -/
theorem la_reclamacion_reinicia_de_inmediato :
    momentoDeReinicio .determinarDeuda false .interposicionRecurso = .alProducirseLaInterrupcion := by
  decide

/-- [LGT 68.7] Interrumpido por el recurso contencioso-administrativo, el cómputo se inicia de nuevo cuando se
recibe la notificación de la resolución firme. -/
theorem el_recurso_contencioso_reinicia_con_la_resolucion_firme :
    momentoDeReinicio .determinarDeuda false .recursoContenciosoAdministrativo =
      .notificacionResolucionFirme := by
  decide

/-- [LGT 68.7] Sin suspensión en vía contencioso-administrativa, el plazo del derecho a exigir el pago se
inicia de nuevo al producirse la interrupción, cualquiera que sea la causa. -/
theorem sin_suspension_el_derecho_a_exigir_el_pago_reinicia_al_interrumpirse (k : CausaInterrupcion) :
    momentoDeReinicio .exigirPago false k = .alProducirseLaInterrupcion := by
  simp [momentoDeReinicio, reinicioDiferidoAplicable]

/-- [LGT 68.7] Con suspensión en vía contencioso-administrativa, el plazo del derecho a exigir el pago espera
a la notificación de la resolución firme. -/
theorem con_suspension_el_derecho_a_exigir_el_pago_espera_a_la_resolucion_firme :
    momentoDeReinicio .exigirPago true .recursoContenciosoAdministrativo = .notificacionResolucionFirme := by
  decide

/-- [LGT 68.7] La excepción del párrafo último solo alcanza al derecho a exigir el pago: el derecho a
determinar la deuda espera a la resolución firme aunque no se haya acordado la suspensión. -/
theorem el_derecho_a_determinar_la_deuda_espera_a_la_resolucion_firme :
    momentoDeReinicio .determinarDeuda false .recursoContenciosoAdministrativo =
        .notificacionResolucionFirme ∧
      momentoDeReinicio .exigirPago false .recursoContenciosoAdministrativo =
        .alProducirseLaInterrupcion := by
  decide

/-- [LGT 68.7] Sin convenio aprobado, el cómputo se inicia de nuevo con la firmeza de la conclusión del
concurso, cualquiera que sea la deuda. -/
theorem sin_convenio_el_reinicio_espera_a_la_conclusion_del_concurso (deudaSometidaAlConvenio : Bool) :
    momentoDeReinicioTrasConcurso false deudaSometidaAlConvenio = .firmezaConclusionDelConcurso := by
  unfold momentoDeReinicioTrasConcurso
  rw [ite_eq_right (by decide)]

/-- [LGT 68.7] Los dos caminos del modelo para la reanudación tras el concurso coinciden cuando no se aprueba
convenio: la firmeza de la resolución judicial de conclusión del concurso. -/
theorem el_reinicio_tras_el_concurso_coincide_con_la_conclusion (deudaSometidaAlConvenio : Bool) :
    momentoDeReinicio .exigirPago true .declaracionDeConcurso =
      momentoDeReinicioTrasConcurso false deudaSometidaAlConvenio := by
  rw [sin_convenio_el_reinicio_espera_a_la_conclusion_del_concurso]
  decide

/-- [LGT 68.7] Con convenio, las deudas no sometidas al mismo se reinician con su aprobación. -/
theorem con_convenio_las_deudas_no_sometidas_se_reinician_con_su_aprobacion :
    momentoDeReinicioTrasConcurso true false = .aprobacionDelConvenio := by
  decide

/-- [LGT 68.7] Las deudas sometidas al convenio se reinician cuando resultan exigibles al deudor. -/
theorem las_deudas_sometidas_al_convenio_se_reinician_cuando_son_exigibles :
    momentoDeReinicioTrasConcurso true true = .exigibilidadDeLasDeudasDelConvenio := by
  decide

/-- [LGT 68.7] Si el Fiscal devuelve el expediente, el cómputo se reanuda con esa notificación. -/
example : reanudacionTrasProcesoPenal true = .notificacionDelFiscalDevolviendoElExpediente := by decide

/-- [LGT 68.7] Sin notificación del Fiscal, la reanudación espera a la resolución firme. -/
example : reanudacionTrasProcesoPenal false = .notificacionResolucionFirme := by decide

/-- [LGT 68.8] Datos de la extensión de la interrupción a los demás obligados. -/
structure ExtensionAObligados where
  /-- ¿La obligación es mancomunada? -/
  mancomunada : Bool := false
  /-- ¿Se reclama a uno de los obligados tributarios solo la parte que le corresponde? -/
  soloSeReclamaSuParte : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 68.8] Interrumpido el plazo de prescripción para un obligado tributario, el efecto se extiende a
todos los demás, incluidos los responsables. No se extiende si la obligación es mancomunada y solo se reclama
a uno de los obligados la parte que le corresponde. -/
def ExtensionAObligados.seExtiende (e : ExtensionAObligados) : Prop :=
  ¬ (e.mancomunada = true ∧ e.soloSeReclamaSuParte = true)

instance (e : ExtensionAObligados) : Decidable e.seExtiende := by
  unfold ExtensionAObligados.seExtiende
  infer_instance

/-- [LGT 68.8] En una obligación solidaria la interrupción alcanza a todos los obligados. -/
example : ExtensionAObligados.seExtiende {} := by decide

/-- [LGT 68.8] En una obligación mancomunada reclamada por la totalidad también. -/
example : ExtensionAObligados.seExtiende { mancomunada := true } := by decide

/-- [LGT 68.8] En una obligación mancomunada en la que solo se reclama a uno su parte, no. -/
example : ¬ ExtensionAObligados.seExtiende { mancomunada := true, soloSeReclamaSuParte := true } := by
  decide

/-- [LGT 68.8] Si la obligación no es mancomunada, la interrupción se extiende a todos los obligados. -/
theorem la_interrupcion_se_extiende_a_todos_los_obligados (e : ExtensionAObligados)
    (h : e.mancomunada = false) : e.seExtiende := by
  unfold ExtensionAObligados.seExtiende
  simp [h]

/-- [LGT 68.8] La obligación mancomunada en la que solo se reclama a uno la parte que le corresponde es la
excepción: el plazo no se interrumpe para los demás. -/
theorem la_mancomunidad_reclamada_en_parte_no_extiende_la_interrupcion :
    ¬ ExtensionAObligados.seExtiende { mancomunada := true, soloSeReclamaSuParte := true } := by
  decide

/-- [LGT 68.8] Si de la obligación mancomunada se reclama la totalidad, la interrupción se extiende. -/
theorem la_mancomunidad_reclamada_en_la_totalidad_extiende_la_interrupcion (e : ExtensionAObligados)
    (hm : e.mancomunada = true) (hs : e.soloSeReclamaSuParte = false) : e.seExtiende := by
  unfold ExtensionAObligados.seExtiende
  simp [hm, hs]

/-- [LGT 68.8] Si existen varias deudas liquidadas a cargo de un mismo obligado al pago, la interrupción de la
prescripción solo afecta a la deuda a la que se refiere: ¿alcanza la interrupción de `interrumpida` a `otra`? -/
def alcanzaAOtraDeuda (interrumpida otra : Nat) : Bool :=
  interrumpida == otra

/-- [LGT 68.8] La interrupción de la deuda 3 alcanza a la deuda 3. -/
example : alcanzaAOtraDeuda 3 3 = true := by decide

/-- [LGT 68.8] La interrupción de la deuda 3 no alcanza a la deuda 4 del mismo obligado. -/
example : alcanzaAOtraDeuda 3 4 = false := by decide

/-- [LGT 68.8] La interrupción de una deuda no alcanza a las demás del mismo obligado. -/
theorem la_interrupcion_de_una_deuda_no_alcanza_a_las_demas (a b : Nat) (h : a ≠ b) :
    alcanzaAOtraDeuda a b = false := by
  simp [alcanzaAOtraDeuda, h]

/-- [LGT 68.8] Datos de la suspensión del plazo del art. 66.b por litigio, concurso u otras causas legales. -/
structure Suspension where
  /-- ¿Se ha producido la causa de suspensión respecto del deudor principal o de alguno de los responsables? -/
  respectoDelDeudorPrincipalODeUnResponsable : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 68.8] La suspensión del plazo del art. 66.b por litigio, concurso u otras causas legales, respecto
del deudor principal o de alguno de los responsables, causa el mismo efecto en relación con el resto de los
sujetos solidariamente obligados al pago.
Queda fuera el inciso «sin perjuicio de que puedan continuar frente a ellos las acciones de cobro que
procedan»: no limita la suspensión ni altera ningún plazo de este módulo. -/
def Suspension.alcanzaAlResto (s : Suspension) : Prop :=
  s.respectoDelDeudorPrincipalODeUnResponsable = true

instance (s : Suspension) : Decidable s.alcanzaAlResto :=
  inferInstanceAs (Decidable (s.respectoDelDeudorPrincipalODeUnResponsable = true))

/-- [LGT 68.8] La suspensión que afecta al deudor principal o a un responsable alcanza al resto de los
solidarios. -/
theorem la_suspension_alcanza_al_resto_de_los_solidarios (s : Suspension)
    (h : s.respectoDelDeudorPrincipalODeUnResponsable = true) : s.alcanzaAlResto := h

/-- [LGT 68.8] Sin causa de suspensión respecto del principal ni de un responsable, no alcanza al resto. -/
example : ¬ Suspension.alcanzaAlResto { respectoDelDeudorPrincipalODeUnResponsable := false } := by decide

/-- [LGT 68.9] Obligaciones tributarias conexas: aquellas en las que alguno de sus elementos resulta afectado
o se determinan en función de los correspondientes a otra obligación o período distinto. -/
structure ObligacionConexa where
  /-- ¿Algún elemento de la obligación resulta afectado por los de otra obligación o período distinto? -/
  elementoAfectadoPorOtraObligacionOPeriodo : Bool := false
  /-- ¿Se determina en función de los elementos de otra obligación o período distinto? -/
  determinadaEnFuncionDeOtraObligacionOPeriodo : Bool := false
  /-- ¿En la obligación conexa se produce o ha de producirse una tributación distinta como consecuencia de la
  aplicación, por la Administración o por los obligados, de los criterios o elementos en los que se fundamenta
  la regularización de la obligación con la que está relacionada? -/
  tributacionDistinta : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 68.9] ¿Son conexas las obligaciones? Lo son si alguno de sus elementos resulta afectado o se
determinan en función de los correspondientes a otra obligación o período distinto. -/
def ObligacionConexa.esConexa (o : ObligacionConexa) : Bool :=
  o.elementoAfectadoPorOtraObligacionOPeriodo || o.determinadaEnFuncionDeOtraObligacionOPeriodo

/-- [LGT 68.9] La interrupción del plazo del derecho del art. 66.a relativa a una obligación tributaria
determina la interrupción de los plazos de los derechos de las letras a) y c) del mismo artículo relativos a
las obligaciones tributarias conexas del propio obligado, cuando en ellas se produzca o haya de producirse una
tributación distinta como consecuencia de la aplicación de los criterios o elementos en que se fundamenta la
regularización. -/
def interrumpeConexa (d : Derecho) (o : ObligacionConexa) (interrumpidaLaObligacionPrincipal : Bool) :
    Bool :=
  interrumpidaLaObligacionPrincipal && o.esConexa && o.tributacionDistinta &&
    (d == .determinarDeuda || d == .solicitarDevolucion)

/-- [LGT 68.9] La base de una obligación conexa afectada por la regularización de otra se alcanza por la
interrupción del derecho a determinar la deuda. -/
example : interrumpeConexa .determinarDeuda
    { elementoAfectadoPorOtraObligacionOPeriodo := true, tributacionDistinta := true } true = true := by
  decide

/-- [LGT 68.9] El derecho a solicitar la devolución de la obligación conexa también se alcanza. -/
example : interrumpeConexa .solicitarDevolucion
    { determinadaEnFuncionDeOtraObligacionOPeriodo := true, tributacionDistinta := true } true = true := by
  decide

/-- [LGT 68.9] El derecho a exigir el pago de la obligación conexa no se alcanza. -/
example : interrumpeConexa .exigirPago
    { elementoAfectadoPorOtraObligacionOPeriodo := true, tributacionDistinta := true } true = false := by
  decide

/-- [LGT 68.9] Sin tributación distinta en la obligación conexa no hay extensión de la interrupción. -/
example : interrumpeConexa .determinarDeuda
    { elementoAfectadoPorOtraObligacionOPeriodo := true, tributacionDistinta := false } true = false := by
  decide

/-- [LGT 68.9] La interrupción alcanza al derecho a determinar la deuda de la obligación conexa. -/
theorem la_interrupcion_alcanza_al_derecho_a_determinar_la_deuda_de_la_conexa (o : ObligacionConexa)
    (hc : o.esConexa = true) (ht : o.tributacionDistinta = true) :
    interrumpeConexa .determinarDeuda o true = true := by
  simp [interrumpeConexa, hc, ht]

/-- [LGT 68.9] La interrupción solo alcanza a las letras a) y c) del art. 66: no se extiende a los derechos a
exigir el pago ni a obtener la devolución de la obligación conexa. -/
theorem la_interrupcion_no_alcanza_a_exigir_ni_obtener_de_la_conexa (o : ObligacionConexa)
    (hc : o.esConexa = true) (ht : o.tributacionDistinta = true) :
    interrumpeConexa .exigirPago o true = false ∧
      interrumpeConexa .obtenerDevolucion o true = false := by
  constructor <;> simp [interrumpeConexa, hc, ht]

/-- [LGT 68.9] Sin tributación distinta en la obligación conexa no se interrumpe su plazo. -/
theorem sin_tributacion_distinta_no_hay_extension (d : Derecho) (o : ObligacionConexa)
    (ht : o.tributacionDistinta = false) : interrumpeConexa d o true = false := by
  simp [interrumpeConexa, ht]

/-- [LGT 68.9] La obligación que no es conexa no se alcanza: sus elementos no dependen de los de otra. -/
theorem la_obligacion_no_conexa_no_se_alcanza (d : Derecho) (o : ObligacionConexa)
    (hc : o.esConexa = false) : interrumpeConexa d o true = false := by
  simp [interrumpeConexa, hc]

/-- [LGT 68.9] Sin interrupción de la obligación principal no hay extensión a las conexas. -/
theorem sin_interrupcion_de_la_principal_no_hay_extension (d : Derecho) (o : ObligacionConexa) :
    interrumpeConexa d o false = false := by
  simp [interrumpeConexa]

/-! ## Extensión y efectos de la prescripción (art. 69) -/

/-- [LGT 69.1] La prescripción ganada aprovecha por igual a todos los obligados al pago de la deuda tributaria,
salvo lo dispuesto en el apartado 8 del artículo anterior: la obligación mancomunada en la que solo se reclama
a uno de los obligados la parte que le corresponde. -/
def aprovechaATodosLosObligados (e : ExtensionAObligados) : Prop :=
  e.seExtiende

instance (e : ExtensionAObligados) : Decidable (aprovechaATodosLosObligados e) := by
  unfold aprovechaATodosLosObligados
  infer_instance

/-- [LGT 69.1] En una obligación solidaria la prescripción ganada aprovecha a todos los obligados al pago. -/
example : aprovechaATodosLosObligados {} := by decide

/-- [LGT 69.1] En la obligación mancomunada reclamada en parte, no. -/
example : ¬ aprovechaATodosLosObligados { mancomunada := true, soloSeReclamaSuParte := true } := by decide

/-- [LGT 69.1] La prescripción ganada aprovecha a todos los obligados al pago cuando la obligación no es
mancomunada. -/
theorem la_prescripcion_ganada_aprovecha_a_los_demas_obligados (e : ExtensionAObligados)
    (h : e.mancomunada = false) : aprovechaATodosLosObligados e :=
  la_interrupcion_se_extiende_a_todos_los_obligados e h

/-- [LGT 69.1] Con la excepción del art. 68.8 la prescripción no aprovecha a los demás obligados. -/
theorem la_mancomunidad_reclamada_en_parte_no_aprovecha :
    ¬ aprovechaATodosLosObligados { mancomunada := true, soloSeReclamaSuParte := true } := by
  decide

/-- Datos de la aplicación de la prescripción ([LGT 69.2]). -/
structure Aplicacion where
  /-- ¿Se ha ganado la prescripción? -/
  prescripcionGanada : Bool := true
  /-- ¿La ha invocado o excepcionado el obligado tributario? -/
  invocadaPorElObligado : Bool := false
  /-- ¿Se ha pagado ya la deuda tributaria? -/
  deudaPagada : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 69.2] La prescripción se aplica de oficio, sin necesidad de que la invoque o excepcione el obligado
tributario y aunque se haya pagado la deuda tributaria. -/
def Aplicacion.deOficio (a : Aplicacion) : Bool :=
  a.prescripcionGanada

/-- [LGT 69.2] Se aplica de oficio: la invocación del obligado no cambia el resultado. -/
theorem se_aplica_igual_si_la_invoca_el_obligado (a : Aplicacion) :
    a.deOficio = { a with invocadaPorElObligado := true }.deOficio :=
  rfl

/-- [LGT 69.2] Se aplica incluso en los casos en que se haya pagado la deuda tributaria. -/
theorem se_aplica_aunque_la_deuda_este_pagada (a : Aplicacion) :
    a.deOficio = { a with deudaPagada := true }.deOficio :=
  rfl

/-- [LGT 69.2] La aplicación de oficio no depende de la invocación ni del pago: dos situaciones que solo
difieren en esos dos datos dan el mismo resultado. -/
theorem la_aplicacion_de_oficio_no_depende_de_la_invocacion_ni_del_pago (a b : Aplicacion)
    (h : a.prescripcionGanada = b.prescripcionGanada) : a.deOficio = b.deOficio := by
  unfold Aplicacion.deOficio
  rw [h]

/-- [LGT 69.2] Ganada la prescripción, se aplica de oficio. -/
example : Aplicacion.deOficio {} = true := by decide

/-- [LGT 69.2] Sin prescripción ganada no hay nada que aplicar de oficio, la invoque quien la invoque. -/
example : Aplicacion.deOficio { prescripcionGanada := false, invocadaPorElObligado := true } = false := by
  decide

/-- [LGT 69.3] La prescripción ganada extingue la deuda tributaria. -/
def extingueLaDeuda (prescripcionGanada : Bool) : Bool :=
  prescripcionGanada

/-- [LGT 69.3] Una deuda extinguida no puede exigirse. -/
def puedeExigirseElPago (deudaExtinguida : Bool) : Bool :=
  !deudaExtinguida

/-- [LGT 69.3] Ganada la prescripción, la deuda se extingue. -/
example : extingueLaDeuda true = true := by decide

/-- [LGT 69.3] La deuda extinguida por prescripción no puede exigirse. -/
example : puedeExigirseElPago (extingueLaDeuda true) = false := by decide

/-- [LGT 69.3] Sin prescripción ganada la deuda sigue viva y exigible. -/
example : puedeExigirseElPago (extingueLaDeuda false) = true := by decide

/-- [LGT 69.3] Ganada la prescripción, la deuda queda extinguida y no puede exigirse. -/
theorem la_prescripcion_ganada_extingue_la_deuda (d : Derecho) (transcurridos : Nat)
    (h : HaPrescrito d transcurridos = true) :
    puedeExigirseElPago (extingueLaDeuda (HaPrescrito d transcurridos)) = false := by
  rw [h]
  decide

/-- [LGT 66.b] [LGT 69.3] A los cuatro años del dies a quo, la deuda liquidada está prescrita, queda extinguida
y no puede exigirse. -/
theorem la_deuda_prescrita_a_los_cuatro_anios_no_puede_exigirse :
    puedeExigirseElPago (extingueLaDeuda (HaPrescrito .exigirPago 4)) = false := by
  decide

/-! ## Los efectos de la prescripción sobre las obligaciones formales (art. 70) -/

/-- Clases de obligación formal a efectos de los plazos de exigencia del art. 70. -/
inductive ClaseObligacionFormal where
  /-- [LGT 70.1] Obligación formal vinculada a otras obligaciones tributarias del propio obligado. -/
  | vinculadaAlPropioObligado
  /-- [LGT 70.2] Conservación de libros de contabilidad y registros del art. 29.2.d). -/
  | conservacionDeLibrosYRegistros
  /-- [LGT 70.2] Expedición y conservación de facturas y justificantes del art. 29.2.e). -/
  | conservacionDeFacturasYJustificantes
  /-- [LGT 70.2] Aportación de libros, registros, documentos e información del art. 29.2.f). -/
  | suministroDeInformacion
  /-- [LGT 70.3] Justificación de la procedencia de los datos de operaciones realizadas en períodos
  impositivos prescritos. -/
  | justificacionDeDatosDeOperaciones
  deriving Repr, DecidableEq

/-- [LGT 70.2] ¿Es una de las obligaciones de conservación y suministro de información de los párrafos d), e) y
f) del apartado 2 del art. 29? -/
def ClaseObligacionFormal.esDeConservacionOSuministro : ClaseObligacionFormal → Bool
  | .conservacionDeLibrosYRegistros => true
  | .conservacionDeFacturasYJustificantes => true
  | .suministroDeInformacion => true
  | _ => false

/-- [LGT 70.2] [LGT 70.3] La justificación de datos del art. 70.3 no es una obligación de conservación del
art. 29.2.d), e) o f). -/
theorem la_justificacion_no_es_obligacion_de_conservacion :
    ClaseObligacionFormal.esDeConservacionOSuministro .justificacionDeDatosDeOperaciones = false :=
  rfl

/-- [LGT 70.1] [LGT 70.2] La obligación formal vinculada al propio obligado no es una de las del art. 29.2.d),
e) o f). -/
theorem la_vinculada_no_es_obligacion_de_conservacion :
    ClaseObligacionFormal.esDeConservacionOSuministro .vinculadaAlPropioObligado = false :=
  rfl

/-- Datos de una obligación formal a efectos de los plazos de exigencia del art. 70. -/
structure ObligacionFormal where
  clase : ClaseObligacionFormal := .vinculadaAlPropioObligado
  /-- [LGT 70.2] ¿Se exige a efectos del cumplimiento de las obligaciones tributarias de otras personas o
  entidades? -/
  paraObligacionesDeTerceros : Bool := false
  /-- [LGT 70.2] Años que fija la normativa mercantil para la conservación. Es un dato: la LGT se remite a
  ella y no fija la cifra. -/
  aniosNormativaMercantil : Nat := 6
  /-- [LGT 66bis.2] [LGT 66bis.3] [LGT 70.3] ¿Estamos en alguno de los supuestos de los apartados 2 y 3 del
  art. 66bis? -/
  supuesto66bis2o3 : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 70.1] Plazo de exigencia de la obligación formal vinculada: el de prescripción del derecho a determinar
las obligaciones tributarias a las que está vinculada, que es el general del art. 66.a. -/
def aniosDelArticulo70Punto1 : Nat :=
  plazoAnios .determinarDeuda

/-- El mayor de dos plazos expresados en años. -/
def maxPlazo (a b : Nat) : Nat :=
  if a ≤ b then b else a

/-- El primero de dos plazos nunca supera al mayor. -/
theorem le_maxPlazo_izquierda (a b : Nat) : a ≤ maxPlazo a b := by
  unfold maxPlazo
  split
  · rename_i h
    exact Nat.le_trans h (Nat.le_refl b)
  · exact Nat.le_refl a

/-- El segundo de dos plazos nunca supera al mayor. -/
theorem le_maxPlazo_derecha (a b : Nat) : b ≤ maxPlazo a b := by
  unfold maxPlazo
  split
  · exact Nat.le_refl b
  · rename_i h
    exact Nat.le_of_not_le h

/-- Con `a ≤ b` el mayor es `b`. -/
theorem maxPlazo_es_el_mayor (a b : Nat) (h : a ≤ b) : maxPlazo a b = b := by
  unfold maxPlazo
  rw [ite_eq_left h]

/-- [LGT 70] Plazo de exigencia de cada obligación formal: el del art. 70.1, salvo el mayor de la normativa
mercantil para la conservación y el suministro a efectos de las obligaciones de otras personas ([LGT 70.2]) y
la extensión de la justificación de datos en los supuestos del art. 66bis.2 y 3 ([LGT 70.3]). -/
def plazoExigenciaAnios (o : ObligacionFormal) (c : Criterios := {}) : Nat :=
  if o.clase.esDeConservacionOSuministro = true ∧ o.paraObligacionesDeTerceros = true then
    maxPlazo o.aniosNormativaMercantil aniosDelArticulo70Punto1
  else if o.clase = .justificacionDeDatosDeOperaciones then
    if o.supuesto66bis2o3 = true then
      if c.justificacionComoMinimoDelPlazoEspecial = true then
        maxPlazo aniosDelArticulo70Punto1 aniosBaseComprobacion
      else aniosDelArticulo70Punto1
    else aniosDelArticulo70Punto1
  else aniosDelArticulo70Punto1

/-- [LGT 70] ¿Es exigible la obligación formal cuando han transcurrido `aniosTranscurridos` años desde el hecho
que abre su plazo? -/
def ObligacionFormal.exigible (o : ObligacionFormal) (aniosTranscurridos : Nat)
    (c : Criterios := {}) : Bool :=
  aniosTranscurridos < plazoExigenciaAnios o c

/-- [LGT 70.1] La obligación formal vinculada se exige a los tres años y no a los cuatro. -/
example : ObligacionFormal.exigible {} 3 = true := by decide
example : ObligacionFormal.exigible {} 4 = false := by decide

/-- [LGT 70.2] La conservación de libros para las obligaciones de terceros dura los seis años de la normativa
mercantil, que superan los cuatro del art. 70.1. -/
example : ObligacionFormal.exigible
    { clase := .conservacionDeLibrosYRegistros, paraObligacionesDeTerceros := true } 5 = true := by decide
example : ObligacionFormal.exigible
    { clase := .conservacionDeLibrosYRegistros, paraObligacionesDeTerceros := true } 6 = false := by decide

/-- [LGT 70.2] Si la normativa mercantil fija tres años, rige el plazo mayor del art. 70.1: cuatro. -/
example : ObligacionFormal.exigible
    { clase := .suministroDeInformacion, paraObligacionesDeTerceros := true, aniosNormativaMercantil := 3 }
    3 = true := by decide

/-- [LGT 70.2] Y a los cuatro ya no se exige. -/
example : ObligacionFormal.exigible
    { clase := .suministroDeInformacion, paraObligacionesDeTerceros := true, aniosNormativaMercantil := 3 }
    4 = false := by decide

/-- [LGT 70.3] La justificación de datos de una operación en período prescrito se mantiene los diez años del
art. 66bis.2 cuando concurre uno de sus supuestos. -/
example : ObligacionFormal.exigible
    { clase := .justificacionDeDatosDeOperaciones, supuesto66bis2o3 := true } 9 = true := by decide

/-- [LGT 70.3] A los diez años ya no se exige. -/
example : ObligacionFormal.exigible
    { clase := .justificacionDeDatosDeOperaciones, supuesto66bis2o3 := true } 10 = false := by decide

/-- [LGT 70.3] Con el criterio contrario la justificación se agota con el plazo general. -/
example : ObligacionFormal.exigible
    { clase := .justificacionDeDatosDeOperaciones, supuesto66bis2o3 := true } 9
    { justificacionComoMinimoDelPlazoEspecial := false } = false := by decide

/-- [LGT 70.3] Sin los supuestos del art. 66bis.2 y 3 la justificación de datos no pasa del plazo general. -/
example : ObligacionFormal.exigible { clase := .justificacionDeDatosDeOperaciones } 4 = false := by decide

/-- [LGT 70.1] La obligación formal vinculada al propio obligado se exige mientras no haya expirado el plazo de
prescripción del derecho a determinar la deuda, ni un año más. -/
theorem el_plazo_de_la_obligacion_formal_vinculada_es_el_del_derecho_a_determinar
    (o : ObligacionFormal) (c : Criterios) (h : o.clase.esDeConservacionOSuministro = false)
    (h2 : o.clase ≠ .justificacionDeDatosDeOperaciones) :
    plazoExigenciaAnios o c = aniosDelArticulo70Punto1 := by
  simp [plazoExigenciaAnios, h, h2]

/-- [LGT 70.2] Las obligaciones de conservación y suministro de información a efectos de las obligaciones de
otras personas o entidades se cumplen en el plazo de la normativa mercantil o en el de las propias obligaciones
formales, si este último fuese superior. -/
theorem el_plazo_de_conservacion_para_terceros_es_el_mayor (o : ObligacionFormal) (c : Criterios)
    (h : o.clase.esDeConservacionOSuministro = true) (h2 : o.paraObligacionesDeTerceros = true) :
    plazoExigenciaAnios o c = maxPlazo o.aniosNormativaMercantil aniosDelArticulo70Punto1 := by
  simp [plazoExigenciaAnios, h, h2]

/-- [LGT 70.3] En los supuestos del art. 66bis.2 y 3 la justificación de datos se mantiene, en todo caso, los
diez años del plazo especial. -/
theorem la_justificacion_de_datos_en_los_supuestos_del_66bis_se_mantiene_diez_anios
    (o : ObligacionFormal) (c : Criterios) (h : o.clase = .justificacionDeDatosDeOperaciones)
    (h2 : o.supuesto66bis2o3 = true) (h3 : c.justificacionComoMinimoDelPlazoEspecial = true) :
    plazoExigenciaAnios o c = maxPlazo aniosDelArticulo70Punto1 aniosBaseComprobacion := by
  simp [plazoExigenciaAnios, h, h2, h3, la_justificacion_no_es_obligacion_de_conservacion]

/-- [LGT 70.3] Con la lectura contraria del criterio, la justificación se agota con el plazo de prescripción del
derecho a determinar las deudas afectadas. -/
theorem con_el_criterio_contrario_la_justificacion_no_pasa_del_plazo_general
    (o : ObligacionFormal) (c : Criterios) (h : o.clase = .justificacionDeDatosDeOperaciones)
    (h2 : o.supuesto66bis2o3 = true) (h3 : c.justificacionComoMinimoDelPlazoEspecial = false) :
    plazoExigenciaAnios o c = aniosDelArticulo70Punto1 := by
  simp [plazoExigenciaAnios, h, h2, h3, la_justificacion_no_es_obligacion_de_conservacion]

/-- [LGT 70] La obligación formal se exige antes de cumplirse su plazo. -/
theorem la_obligacion_formal_se_exige_antes_de_su_plazo (o : ObligacionFormal) (c : Criterios) (t : Nat)
    (h : t < plazoExigenciaAnios o c) : o.exigible t c = true := by
  unfold ObligacionFormal.exigible
  exact decide_eq_true h

/-- [LGT 70] Cumplido su plazo, la obligación formal ya no se exige. -/
theorem la_obligacion_formal_no_se_exige_cumplido_su_plazo (o : ObligacionFormal) (c : Criterios) (t : Nat)
    (h : plazoExigenciaAnios o c ≤ t) : o.exigible t c = false := by
  unfold ObligacionFormal.exigible
  exact decide_eq_false (Nat.not_lt.mpr h)

/-- [LGT 70.1] [LGT 70.2] [LGT 70.3] El plazo de la obligación formal nunca es menor que el plazo general del
art. 66: los apartados 2 y 3 solo lo amplían. -/
theorem el_plazo_de_la_obligacion_formal_nunca_es_menor_que_el_general (o : ObligacionFormal)
    (c : Criterios) : aniosGenerales ≤ plazoExigenciaAnios o c := by
  unfold plazoExigenciaAnios
  by_cases h1 : o.clase.esDeConservacionOSuministro = true ∧ o.paraObligacionesDeTerceros = true
  · rw [ite_eq_left h1]
    exact le_maxPlazo_derecha _ _
  · rw [ite_eq_right h1]
    by_cases h2 : o.clase = .justificacionDeDatosDeOperaciones
    · rw [ite_eq_left h2]
      by_cases h3 : o.supuesto66bis2o3 = true
      · rw [ite_eq_left h3]
        by_cases h4 : c.justificacionComoMinimoDelPlazoEspecial = true
        · rw [ite_eq_left h4]
          exact le_maxPlazo_izquierda _ _
        · rw [ite_eq_right h4]
          exact Nat.le_refl _
      · rw [ite_eq_right h3]
        exact Nat.le_refl _
    · rw [ite_eq_right h2]
      exact Nat.le_refl _

end LeyEspanola.LGT.Prescripcion
