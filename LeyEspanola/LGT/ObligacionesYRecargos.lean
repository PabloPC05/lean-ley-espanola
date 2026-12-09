import LeyEspanola.LGT.Tipos

/-!
# Título II, Capítulo I. Disposiciones generales de la LGT (arts. 17 a 34)

Formaliza el capítulo I del título II de la Ley 58/2003, de 17 de diciembre, General Tributaria, sobre
el texto consolidado de `fuentes/es/BOE-A-2003-23186.md` (última actualización 25/11/2026), líneas
424 a 745: los arts. 17 a 34, con el art. 29 bis y el art. 25, que caen dentro del capítulo aunque el
enunciado del trabajo no los enumere.

Se formaliza:
* la relación jurídico-tributaria: las clases de obligaciones y deberes que puede generar y a quién
  se imputan, la asistencia mutua y la inoponibilidad de los convenios de los particulares
  ([LGT 17.1], [LGT 17.2], [LGT 17.3], [LGT 17.4], [LGT 17.5]) y la indisponibilidad del crédito
  tributario, que solo cede ante la ley ([LGT 18]);
* la obligación tributaria principal y su objeto ([LGT 19]), el hecho imponible y los supuestos de no
  sujeción ([LGT 20.1], [LGT 20.2]), el devengo con sus dos reglas de la fecha relevante y la
  exigibilidad en momento distinto ([LGT 21.1], [LGT 21.2]) y la exención ([LGT 22]);
* la obligación de realizar pagos a cuenta: sujetos, carácter autónomo y deducción del importe
  soportado ([LGT 23.1], [LGT 23.2]), y las obligaciones entre particulares por repercusión,
  retención o ingreso a cuenta ([LGT 24.1], [LGT 24.2]);
* las obligaciones tributarias accesorias, con la exclusión expresa de las sanciones ([LGT 25.1],
  [LGT 25.2]);
* el interés de demora: hecho que lo genera y ausencia de intimación y de culpa ([LGT 26.1]), los
  seis supuestos de exigencia con sus salvedades ([LGT 26.2]), la base y el tiempo de devengo
  ([LGT 26.3]), la exclusión por retraso imputable a la Administración y su excepción en los
  aplazamientos ([LGT 26.4]), la nueva liquidación tras una anulación con el límite del plazo para
  ejecutar ([LGT 26.5]) y el tipo: interés legal incrementado en el 25 %, con la salvedad de la Ley de
  Presupuestos y el interés legal sin incremento para las deudas garantizadas en su totalidad con aval
  solidario, aval de sociedad de garantía recíproca o certificado de seguro de caución ([LGT 26.6]);
* los recargos por declaración extemporánea sin requerimiento previo en la redacción de la Ley
  11/2021: qué es requerimiento previo ([LGT 27.1]), el sistema creciente del 1 % más 1 % por cada mes
  completo de retraso y el 15 % una vez transcurridos los doce meses, es decir, desde el día siguiente
  al cumplimiento de los doce meses y con los días que los exceden como dato, más los intereses de
  demora que se devengan por esos mismos días ([LGT 27.2, párrafos 2.º y 3.º]), la exclusión del
  recargo por regularización voluntaria de otros períodos tras una regularización administrativa con
  sus cuatro circunstancias ([LGT 27.2, párrafo 5.º]), la falta de interés de las liquidaciones
  derivadas de declaraciones extemporáneas durante el plazo voluntario ([LGT 27.2, párrafo 4.º]), la
  posibilidad de comprobar después ([LGT 27.2, párrafo 7.º]), la acumulación con los recargos del
  período ejecutivo cuando no se ingresa ([LGT 27.3]), la exigencia de identificar el período
  ([LGT 27.4]) y la reducción del 25 % con su devolución si no se ingresa en plazo, que se pierde si la
  deuda se aplaza con dispensa de garantía ([LGT 27.5]);
* los recargos del período ejecutivo: tipos, incompatibilidad y base ([LGT 28.1]), el 5 % del recargo
  ejecutivo ([LGT 28.2]), el 10 % del de apremio reducido ([LGT 28.3]), el 20 % del ordinario
  ([LGT 28.4]), la compatibilidad solo del ordinario con los intereses de demora ([LGT 28.5]) y la
  exclusión en las deudas de otros Estados y entidades internacionales ([LGT 28.6]);
* las obligaciones formales: las diez letras del apartado 2 y la habilitación reglamentaria
  ([LGT 29.1], [LGT 29.2], [LGT 29.3]) y las obligaciones en el marco de la asistencia mutua
  ([LGT 29 bis]);
* las obligaciones y deberes de la Administración tributaria ([LGT 30.1], [LGT 30.2]), las
  devoluciones derivadas de la normativa de cada tributo con su plazo de seis meses y sus intereses
  ([LGT 31.1], [LGT 31.2]), la devolución de ingresos indebidos con su interés y la imputación de la
  cantidad devuelta al último plazo ([LGT 32.1], [LGT 32.2], [LGT 32.3]), el reembolso del coste de
  las garantías con el interés legal y su exclusión para las garantías propias del tributo
  ([LGT 33.1], [LGT 33.2], [LGT 33.3]) y los derechos y garantías de los obligados tributarios: las
  veinte letras del apartado 1 con las condiciones de las letras h), k) y s), el interés que acompaña a
  la devolución y al reembolso y los usos permitidos de los datos ([LGT 34.1]), y el Consejo para la
  Defensa del Contribuyente ([LGT 34.2]).

Simplificaciones:
* Los importes van en céntimos de euro y se aplican con división entera truncada, y los tipos en
  diezmilésimas de punto porcentual (`1 % = 10000`), que es la unidad que representa sin pérdida el
  4,0625 % del interés de demora de 2023.
  Caso: 10.000 euros (1.000.000 de céntimos) al 4,0625 % durante un año devengan 406,25 euros
  (40.625 céntimos), y 3,33 euros al 5 % dan 16 céntimos en división truncada frente a 17 con
  redondeo al más próximo.
  Fuente: disposición adicional 42.2 de la Ley 31/2022, de 23 de diciembre (BOE-A-2022-22128), que fija
  el interés de demora del art. 26.6 en el 4,0625 % hasta el 31 de diciembre de 2023; Ley 46/1998,
  de 17 de diciembre, sobre introducción del euro (BOE-A-1998-29195), art. 11, para el redondeo.
* El retraso se mide en meses completos, que entran como dato junto con los días que los exceden
  (`diasAdicionalesSobreMeses`): el texto no dice cómo se cuenta el mes empezado.
  Caso: una autoliquidación presentada a los 45 días de vencer el plazo tiene 1 mes completo de
  retraso y devenga el 2 %; el mes empezado no suma al recargo, pero sus días sí cuentan a partir de
  los doce meses, porque el 15 % se aplica desde el día siguiente a su cumplimiento.
  Fuente: art. 27.2 LGT (BOE-A-2003-23186): «1 por ciento adicional por cada mes completo de retraso» y
  «una vez transcurridos 12 meses desde el término del plazo».
* Los meses completos de retraso que exceden de los doce se convierten en días de interés con la
  equivalencia que se pasa como parámetro (`diasPorMesCompleto`, por defecto 30 días), porque el texto
  fija el interés por días sin decir cuántos tiene cada mes.
  Caso: con 13 meses completos y ningún día más, el interés de la extemporánea se devenga por 30 días;
  con `diasPorMesCompleto := 31`, por 31 días.
  Fuente: art. 27.2, párrafo 3.º, LGT (BOE-A-2003-23186), que manda exigir los intereses «por el período
  transcurrido desde el día siguiente al término de los 12 meses» sin fijar la equivalencia en días.
* El interés se calcula con un año de la duración que se pasa como parámetro (`diasDelAnio`, por
  defecto 365 días), porque el texto no fija la convención de cómputo.
  Caso: 1.000.000 de céntimos al 4,0625 % durante 365 días dan 40.625 céntimos; con un año de 360 días
  darían 41.189 céntimos.
  Fuente: art. 26.3 LGT (BOE-A-2003-23186), que ordena calcular sobre el importe no ingresado durante
  el tiempo del retraso sin fijar la base anual.

Interpretaciones:
* El supuesto de no sujeción del art. 20.2 se modela como delimitación negativa del hecho imponible
  —no se entiende realizado—, mientras que la exención del art. 22 lo deja realizado y solo exime del
  cumplimiento de la obligación principal.
  Caso: un presupuesto de hecho realizado con una no sujeción concurrente no hace nacer la obligación
  principal; con una exención concurrente la obligación nace pero no es exigible.
  Fuente: art. 20.2 LGT («la ley podrá completar la delimitación del hecho imponible mediante la
  mención de supuestos de no sujeción») y art. 22 LGT («a pesar de realizarse el hecho imponible, la
  ley exime del cumplimiento de la obligación tributaria principal»).
* El art. 31.2 junta «el plazo fijado en las normas reguladoras de cada tributo» y «en todo caso, el
  plazo de seis meses» sin decir si el de seis meses es un mínimo que se acumula al del tributo o un
  tope que lo recorta, de modo que la elección cambia cuándo empieza el interés de demora de la
  devolución: se expone como bifurcación en `Criterios`
  (`plazoDeSeisMesesEsMinimoEnLaDevolucion`).
  Caso: con un tributo que fija dieciocho meses y el pago ordenado en el mes decimoctavo, la lectura
  del mínimo no devenga interés y la del tope devenga doce meses.
  Fuente: art. 31.2 LGT (BOE-A-2003-23186).

Lagunas:
* El art. 26.3 no fija con qué duración de año se computa el interés ni si los días se cuentan por
  meses naturales; el modelo lo recibe como parámetro (`diasDelAnio`).
  Caso: el mismo capital y tipo devenga 40.625 céntimos con año de 365 días y 41.189 con año de 360.
  Fuente: art. 26.3 LGT (BOE-A-2003-23186), que no menciona ninguna convención.
* El art. 26.4 y el art. 31.2, párrafo 2.º, mandan descontar «las dilaciones en el procedimiento por
  causa no imputable a la Administración» sin decir cómo se miden; el modelo las recibe como períodos ya
  medidos.
  Caso: una devolución ordenada en el mes noveno con dos meses de dilación no imputable devenga intereses
  por un mes.
  Fuente: art. 26.4 y art. 31.2, párrafo 2.º, LGT (BOE-A-2003-23186).
-/

namespace LeyEspanola.LGT.ObligacionesYRecargos

open LeyEspanola.LGT

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 27.2, párrafo 3.º: el 15 % se aplica «una vez transcurridos 12 meses desde el término del
  plazo». Con doce meses completos y algún día más el 15 % procede siempre, porque los doce meses ya
  han transcurrido; la duda se reduce al día exacto del aniversario: `false` = ese día aún no han
  transcurrido los doce meses y el recargo es del 13 % (1 % + 12 × 1 %, lectura adoptada); `true` =
  ese día ya han transcurrido y el recargo es del 15 %.
  Caso: la autoliquidación se presenta a los doce meses exactos de vencer el plazo: con `false` el
  recargo es del 13 % y con `true` del 15 %; presentada un día o quince días después de los doce
  meses, es del 15 % en las dos lecturas.
  Fuente: art. 27.2, párrafos 2.º y 3.º, LGT (BOE-A-2003-23186), en la redacción del art. 13.3 de la
  Ley 11/2021, de 9 de julio (BOE-A-2021-11473). -/
  quinceDesdeDoceMesesCompletos : Bool := false
  /-- Art. 26.6: la Ley de Presupuestos puede fijar un interés de demora distinto y el párrafo 2.º
  manda aplicar el interés legal a las deudas garantizadas. `false` = la Ley de Presupuestos solo
  sustituye el tipo general y no alcanza a esas deudas (lectura adoptada); `true` = lo sustituye
  también para ellas.
  Caso: con interés legal del 3,25 % y una ley de presupuestos que fija el 4 % de interés de demora,
  un aplazamiento garantizado en su totalidad con aval solidario devenga el 3,25 % con `false` y el
  4 % con `true`.
  Fuente: art. 26.6 LGT (BOE-A-2003-23186) y disposición adicional 42.2 de la Ley 31/2022, de 23 de
  diciembre (BOE-A-2022-22128), que fijó el interés de demora en el 4,0625 % para 2023 mientras el
  interés legal del dinero era el 3,25 %. -/
  lpgcSustituyeElInteresLegalDeLasDeudasGarantizadas : Bool := false
  /-- Art. 31.2: el interés de demora de la devolución se devenga «transcurrido el plazo fijado en las
  normas reguladoras de cada tributo y, en todo caso, el plazo de seis meses». `true` = el plazo del
  tributo y el de seis meses se acumulan como mínimo, de modo que el retraso empieza al vencer el
  mayor de los dos (lectura adoptada); `false` = el plazo de seis meses es el tope, de modo que el
  retraso empieza al vencer el menor.
  Caso: un tributo cuya normativa fija un plazo de devolución de dieciocho meses, ordenándose el pago
  en el mes decimoctavo: con `true` no hay retraso ni interés y con `false` hay doce meses de retraso.
  Con un plazo de tributo de cuatro meses y el pago ordenado en el quinto, con `true` no hay retraso y
  con `false` hay un mes.
  Fuente: art. 31.2 LGT (BOE-A-2003-23186), en la redacción del art. 13.5 de la Ley 11/2021, de 9 de
  julio (BOE-A-2021-11473). -/
  plazoDeSeisMesesEsMinimoEnLaDevolucion : Bool := true

/-! ## Utilidades de fechas y de listas -/

/-- Mínimo cronológico de dos fechas. -/
def Fecha.min (a b : Fecha) : Fecha := if Fecha.le a b then a else b

theorem fecha_le_refl (a : Fecha) : Fecha.le a a = true := by
  cases a with
  | mk x y z =>
    unfold Fecha.le
    simp

/-- Dos fechas son comparables: una de las dos no es posterior a la otra. -/
theorem fecha_le_total (a b : Fecha) : Fecha.le a b = true ∨ Fecha.le b a = true := by
  cases a with
  | mk a1 a2 a3 =>
  cases b with
  | mk b1 b2 b3 =>
    unfold Fecha.le
    simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq]
    omega

theorem fecha_min_le_izquierda (a b : Fecha) : Fecha.le (Fecha.min a b) a = true := by
  unfold Fecha.min
  split
  · exact fecha_le_refl a
  · rename_i h
    rcases fecha_le_total a b with h2 | h2
    · exact absurd h2 h
    · exact h2

theorem fecha_min_le_derecha (a b : Fecha) : Fecha.le (Fecha.min a b) b = true := by
  unfold Fecha.min
  split
  · exact ‹Fecha.le a b = true›
  · exact fecha_le_refl b

/-- Suma de una lista de importes. -/
def sumar : List Centimos → Centimos
  | [] => 0
  | x :: xs => x + sumar xs

/-! ## 1. La relación jurídico-tributaria (arts. 17 y 18) -/

/-- [LGT 17.2] Sujetos entre los que puede haber obligaciones y deberes en la relación
jurídico-tributaria. -/
inductive SujetoRelacion where
  | obligadoTributario
  | administracionTributaria
  deriving Repr, DecidableEq

/-- [LGT 17.1] [LGT 17.3] Clases de obligaciones y deberes que pueden derivarse de la relación
jurídico-tributaria: las cuatro materiales del apartado 3 (principal, pagos a cuenta, entre
particulares y accesorias), la formal definida en el art. 29.1 y la sanción del apartado 2. -/
inductive ClaseObligacion where
  | principal
  | pagoACuenta
  | entreParticulares
  | accesoria
  | formal
  | sancion
  deriving Repr, DecidableEq

/-- [LGT 17.3] Son obligaciones tributarias materiales las de carácter principal, las de realizar pagos
a cuenta, las establecidas entre particulares resultantes del tributo y las accesorias. -/
def ClaseObligacion.esMaterial : ClaseObligacion → Bool
  | .principal | .pagoACuenta | .entreParticulares | .accesoria => true
  | .formal | .sancion => false

/-- [LGT 17.3] Son obligaciones tributarias formales las definidas en el apartado 1 del artículo 29. -/
def ClaseObligacion.esFormalDelArt29 : ClaseObligacion → Bool
  | .formal => true
  | _ => false

/-- [LGT 17.2] Las obligaciones materiales y formales pueden recaer sobre el obligado tributario y
sobre la Administración; las sanciones solo sobre el obligado. -/
def ClaseObligacion.imputableA : ClaseObligacion → SujetoRelacion → Bool
  | .sancion, .administracionTributaria => false
  | _, _ => true

instance (c : ClaseObligacion) (s : SujetoRelacion) : Decidable (c.imputableA s = true) :=
  inferInstanceAs (Decidable (_ = true))

theorem la_administracion_no_soporta_sanciones :
    ClaseObligacion.sancion.imputableA .administracionTributaria = false := rfl

theorem las_sanciones_no_las_soporta_la_administracion (s : SujetoRelacion) :
    ClaseObligacion.sancion.imputableA s = (s == .obligadoTributario) := by
  cases s <;> rfl

example : ClaseObligacion.principal.imputableA .administracionTributaria = true := by decide
example : ClaseObligacion.formal.imputableA .administracionTributaria = true := by decide

theorem las_formales_no_son_materiales (c : ClaseObligacion) (h : c.esFormalDelArt29 = true) :
    c.esMaterial = false := by
  cases c <;> simp_all [ClaseObligacion.esFormalDelArt29, ClaseObligacion.esMaterial]

/-- [LGT 17.3] Las cuatro clases materiales del apartado 3, que el modelo enumera. -/
def clasesMateriales : List ClaseObligacion :=
  [.principal, .pagoACuenta, .entreParticulares, .accesoria]

/-- [LGT 17.3] Son exactamente cuatro las clases de obligaciones materiales. -/
theorem hay_cuatro_clases_materiales :
    clasesMateriales.length = 4 ∧ clasesMateriales.all ClaseObligacion.esMaterial = true := by
  decide

/-- [LGT 17.4] En el marco de la asistencia mutua pueden establecerse obligaciones tributarias a los
obligados tributarios, cualquiera que sea su objeto (art. 29 bis). -/
def admiteAsistenciaMutua : ClaseObligacion → Bool
  | _ => true

theorem la_asistencia_mutua_admite_cualquier_clase_de_obligacion :
    [.principal, .pagoACuenta, .entreParticulares, .accesoria, .formal, .sancion].all
      admiteAsistenciaMutua = true := by
  decide

/-- [LGT 17.5] Acto o convenio de los particulares sobre los elementos de la obligación tributaria. -/
structure ConvenioParticulares where
  /-- El convenio pretende alterar un elemento de la obligación. -/
  alteraElementos : Bool := true
  /-- Sus consecuencias jurídico-privadas entre las partes. -/
  efectosEntreLasPartes : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 17.5] Los actos o convenios de los particulares no producen efectos ante la Administración. -/
def ConvenioParticulares.efectosAnteLaAdministracion (_ : ConvenioParticulares) : Bool := false

/-- [LGT 17.5] [LGT 18] El elemento que aplica la Administración es el legal: el pactado por los
particulares queda sin efecto ante ella, sin perjuicio de sus consecuencias entre las partes. -/
def elementoAplicable (legal pactado : Centimos) (c : ConvenioParticulares) : Centimos :=
  if c.efectosAnteLaAdministracion = true then pactado else legal

theorem el_convenio_no_desplaza_el_elemento (legal pactado : Centimos) (c : ConvenioParticulares) :
    elementoAplicable legal pactado c = legal := by
  unfold elementoAplicable ConvenioParticulares.efectosAnteLaAdministracion
  rw [ite_eq_right (by decide : ¬(false = true))]

example : elementoAplicable 100 200 {} = 100 := by decide

/-- [LGT 18] Fuente de la que puede proceder la disponibilidad del crédito tributario. -/
inductive FuenteDisponibilidad where
  | ley
  | reglamento
  | actoAdministrativo
  | convenioDeParticulares
  deriving Repr, DecidableEq

/-- [LGT 18] El crédito tributario es indisponible salvo que la ley establezca otra cosa: solo la ley
lo hace disponible. -/
def FuenteDisponibilidad.habilita : FuenteDisponibilidad → Prop
  | .ley => True
  | _ => False

instance : DecidablePred FuenteDisponibilidad.habilita := fun f => by
  cases f <;> simp only [FuenteDisponibilidad.habilita] <;> infer_instance

theorem solo_la_ley_habilita : FuenteDisponibilidad.habilita .ley := trivial

theorem la_indisponibilidad_solo_cede_ante_la_ley :
    ¬ FuenteDisponibilidad.habilita .reglamento ∧
      ¬ FuenteDisponibilidad.habilita .actoAdministrativo ∧
        ¬ FuenteDisponibilidad.habilita .convenioDeParticulares := by
  decide

/-- [LGT 18] Elemento de la obligación que resulta aplicable según la fuente que pretenda hacer disponible
el crédito: el pactado si lo dispone la ley y el legal en cualquier otro caso. -/
def elementoTrasDisponibilidad (fuente : FuenteDisponibilidad) (legal pactado : Centimos) : Centimos :=
  if fuente.habilita then pactado else legal

/-- [LGT 18] La ley puede establecer otra cosa y disponer del crédito tributario. -/
theorem la_ley_puede_disponer_del_credito (legal pactado : Centimos) :
    elementoTrasDisponibilidad .ley legal pactado = pactado := by
  unfold elementoTrasDisponibilidad FuenteDisponibilidad.habilita
  rw [ite_true]

/-- [LGT 18] Sin ley, el elemento aplicable es el legal: ni el reglamento, ni el acto administrativo ni el
convenio disponen del crédito. -/
theorem sin_ley_el_elemento_aplicable_es_el_legal (legal pactado : Centimos) :
    elementoTrasDisponibilidad .convenioDeParticulares legal pactado = legal ∧
      elementoTrasDisponibilidad .reglamento legal pactado = legal := by
  constructor <;>
    · unfold elementoTrasDisponibilidad FuenteDisponibilidad.habilita
      rw [ite_false]

/-! ## 2. Obligación principal, hecho imponible, devengo y exenciones (arts. 19 a 22) -/

/-- [LGT 19] Objeto que puede tener una obligación tributaria. -/
inductive ObjetoObligacion where
  | cuotaTributaria
  | otraPrestacion
  deriving Repr, DecidableEq

/-- [LGT 19] La obligación tributaria principal tiene por objeto el pago de la cuota tributaria. -/
def esObjetoDeLaObligacionPrincipal : ObjetoObligacion → Prop
  | .cuotaTributaria => True
  | .otraPrestacion => False

instance : DecidablePred esObjetoDeLaObligacionPrincipal := fun o => by
  cases o <;> simp only [esObjetoDeLaObligacionPrincipal] <;> infer_instance

example : esObjetoDeLaObligacionPrincipal .cuotaTributaria := trivial
example : ¬ esObjetoDeLaObligacionPrincipal .otraPrestacion := by decide

/-- [LGT 20.1] [LGT 20.2] [LGT 22] Circunstancias del hecho imponible y de la exención. -/
structure Sujecion where
  /-- El presupuesto está fijado por la ley (art. 20.1). -/
  presupuestoFijadoPorLaLey : Bool := true
  /-- Se ha realizado el presupuesto de hecho. -/
  presupuestoRealizado : Bool := false
  /-- Concurre un supuesto de no sujeción que completa la delimitación (art. 20.2). -/
  noSujeta : Bool := false
  /-- Concurre una exención (art. 22). -/
  exenta : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 20.1] [LGT 20.2] El hecho imponible es el presupuesto fijado por la ley cuya realización
origina el nacimiento de la obligación principal; el supuesto de no sujeción completa su delimitación,
de modo que el hecho imponible no se entiende realizado. -/
def Sujecion.hechoImponibleRealizado (s : Sujecion) : Bool :=
  s.presupuestoFijadoPorLaLey && s.presupuestoRealizado && !s.noSujeta

/-- [LGT 20.1] El hecho imponible realizado hace nacer la obligación tributaria principal. -/
def Sujecion.NaceObligacionPrincipal (s : Sujecion) : Prop := s.hechoImponibleRealizado = true

instance (s : Sujecion) : Decidable s.NaceObligacionPrincipal :=
  inferInstanceAs (Decidable (_ = true))

/-- [LGT 22] La exención deja sin exigir la obligación principal aunque el hecho imponible se haya
realizado. -/
def Sujecion.exigibleObligacionPrincipal (s : Sujecion) : Bool :=
  s.hechoImponibleRealizado && !s.exenta

/-- [LGT 22] Obligación principal exigible: hecho imponible realizado y sin exención. -/
def Sujecion.ExigeObligacionPrincipal (s : Sujecion) : Prop :=
  s.exigibleObligacionPrincipal = true

instance (s : Sujecion) : Decidable s.ExigeObligacionPrincipal :=
  inferInstanceAs (Decidable (_ = true))

theorem la_no_sujecion_impide_el_hecho_imponible (s : Sujecion) (h : s.noSujeta = true) :
    s.hechoImponibleRealizado = false := by
  unfold Sujecion.hechoImponibleRealizado
  rw [h]
  simp

theorem un_presupuesto_no_fijado_por_la_ley_no_es_hecho_imponible (s : Sujecion)
    (h : s.presupuestoFijadoPorLaLey = false) : s.hechoImponibleRealizado = false := by
  unfold Sujecion.hechoImponibleRealizado
  rw [h]
  simp

example : (Sujecion.mk true true true false).hechoImponibleRealizado = false := by decide
example : (Sujecion.mk false true false false).hechoImponibleRealizado = false := by decide
example : ¬ (Sujecion.mk true true true true).NaceObligacionPrincipal := by decide

/-- [LGT 22] La exención no borra el hecho imponible: lo realizado sigue realizado y lo que falta es la
exigibilidad de la obligación principal. Frente a ella, la no sujeción del art. 20.2 niega el propio
hecho imponible. -/
theorem la_exencion_no_borra_el_hecho_imponible (s : Sujecion)
    (h1 : s.presupuestoFijadoPorLaLey = true) (h2 : s.presupuestoRealizado = true)
    (h3 : s.noSujeta = false) (h4 : s.exenta = true) :
    s.NaceObligacionPrincipal ∧ ¬ s.ExigeObligacionPrincipal := by
  refine ⟨?_, ?_⟩
  · unfold Sujecion.NaceObligacionPrincipal Sujecion.hechoImponibleRealizado
    rw [h1, h2, h3]
    rfl
  · unfold Sujecion.ExigeObligacionPrincipal Sujecion.exigibleObligacionPrincipal
      Sujecion.hechoImponibleRealizado
    rw [h1, h2, h3, h4]
    simp

theorem la_no_sujecion_y_la_exencion_no_coinciden (s : Sujecion) (h1 : s.presupuestoFijadoPorLaLey = true)
    (h2 : s.presupuestoRealizado = true) (h3 : s.noSujeta = true) (h4 : s.exenta = true) :
    s.hechoImponibleRealizado = false ∧ s.exigibleObligacionPrincipal = false := by
  constructor
  · unfold Sujecion.hechoImponibleRealizado
    rw [h1, h2, h3]
    rfl
  · unfold Sujecion.exigibleObligacionPrincipal
    rw [la_no_sujecion_impide_el_hecho_imponible s h3, h4]
    rfl

/-- [LGT 21.1] [LGT 21.2] Devengo y exigibilidad de una obligación tributaria. -/
structure ObligacionConDevengo where
  /-- Momento del devengo: se entiende realizado el hecho imponible y nace la obligación principal. -/
  devengo : Fecha
  /-- Momento de exigibilidad que fija la ley propia del tributo, si lo fija (art. 21.2). -/
  exigibilidadFijadaPorLaLey : Option Fecha := none
  /-- Fecha que la ley propia hace regir las circunstancias relevantes, si dispone otra (art. 21.1,
  párrafo 2.º). -/
  fechaDeCircunstanciasFijadaPorLaLey : Option Fecha := none
  deriving Repr, DecidableEq

/-- [LGT 21.2] La ley propia puede fijar la exigibilidad en un momento distinto del devengo; si no lo
hace, la exigibilidad coincide con el devengo. -/
def ObligacionConDevengo.exigibilidad (o : ObligacionConDevengo) : Fecha :=
  o.exigibilidadFijadaPorLaLey.getD o.devengo

/-- [LGT 21.1] La fecha del devengo determina las circunstancias relevantes salvo que la ley de cada
tributo disponga otra cosa. -/
def ObligacionConDevengo.fechaDeCircunstancias (o : ObligacionConDevengo) : Fecha :=
  o.fechaDeCircunstanciasFijadaPorLaLey.getD o.devengo

theorem sin_disposicion_de_la_ley_propia_la_exigibilidad_es_el_devengo (o : ObligacionConDevengo)
    (h : o.exigibilidadFijadaPorLaLey = none) : o.exigibilidad = o.devengo := by
  unfold ObligacionConDevengo.exigibilidad
  rw [h]
  rfl

theorem sin_disposicion_de_la_ley_propia_las_circunstancias_son_las_del_devengo
    (o : ObligacionConDevengo) (h : o.fechaDeCircunstanciasFijadaPorLaLey = none) :
    o.fechaDeCircunstancias = o.devengo := by
  unfold ObligacionConDevengo.fechaDeCircunstancias
  rw [h]
  rfl

theorem la_exigibilidad_puede_ser_posterior_al_devengo :
    Fecha.le ⟨2025, 12, 31⟩
        (ObligacionConDevengo.exigibilidad
          { devengo := ⟨2025, 12, 31⟩, exigibilidadFijadaPorLaLey := some ⟨2026, 6, 30⟩ }) = true := by
  decide

theorem la_fecha_de_circunstancias_puede_ser_otra :
    ObligacionConDevengo.fechaDeCircunstancias
        { devengo := ⟨2025, 12, 31⟩, fechaDeCircunstanciasFijadaPorLaLey := some ⟨2025, 1, 1⟩ } =
      ⟨2025, 1, 1⟩ := by
  decide

/-! ## 3. Pagos a cuenta y obligaciones entre particulares (arts. 23 y 24) -/

/-- [LGT 23.1] Sujetos obligados a realizar pagos a cuenta de la obligación tributaria principal. -/
inductive SujetoPagoACuenta where
  | obligadoAPagosFraccionados
  | retenedor
  | obligadoAIngresosACuenta
  deriving Repr, DecidableEq

/-- [LGT 23.1] Los tres sujetos del art. 23.1 satisfacen un importe a la Administración tributaria. -/
def SujetoPagoACuenta.satisfacePagoACuenta : SujetoPagoACuenta → Prop
  | _ => True

instance : DecidablePred SujetoPagoACuenta.satisfacePagoACuenta := fun _ => isTrue trivial

/-- [LGT 23.1] La obligación de realizar pagos a cuenta tiene carácter autónomo respecto de la
obligación tributaria principal. -/
def SujetoPagoACuenta.autonoma (_ : SujetoPagoACuenta) : Bool := true

/-- [LGT 23.2] Importe deducible de la obligación principal: el de los pagos a cuenta soportados, salvo
que la ley propia de cada tributo permita deducir una cantidad distinta. -/
def importeDeducible (soportados : Centimos) (cantidadDistintaFijadaPorLaLey : Option Centimos :=
    none) : Centimos :=
  cantidadDistintaFijadaPorLaLey.getD soportados

/-- [LGT 23.2] Cuota a ingresar tras deducir los pagos a cuenta soportados (resta truncada en cero: el
exceso se devuelve por la vía de los arts. 31 y 32, no se resta dos veces). -/
def cuotaTrasPagosACuenta (cuota : Centimos) (soportados : Centimos) : Centimos :=
  cuota - soportados

theorem la_deduccion_ordinaria_es_el_importe_soportado (s : Centimos) : importeDeducible s = s := rfl

theorem la_ley_propia_puede_fijar_otra_cantidad (s d : Centimos) :
    importeDeducible s (some d) = d := rfl

theorem los_pagos_a_cuenta_excedidos_no_generan_cuota_negativa (c s : Centimos) (h : c ≤ s) :
    cuotaTrasPagosACuenta c s = 0 :=
  Nat.sub_eq_zero_of_le h

theorem el_pago_a_cuenta_es_autonomo (s : SujetoPagoACuenta) : s.autonoma = true := rfl

/-- [LGT 23.1] La autonomía del pago a cuenta hace que se exija por sí mismo: no depende de que la
obligación principal llegue a nacer ni de que su cuota sea positiva. -/
theorem el_pago_a_cuenta_se_exige_por_si_mismo (s : SujetoPagoACuenta) :
    s.satisfacePagoACuenta ∧ s.autonoma = true ∧ cuotaTrasPagosACuenta 0 0 = 0 :=
  ⟨trivial, rfl, rfl⟩

example : importeDeducible 500 = 500 := by decide
example : importeDeducible 500 (some 300) = 300 := by decide
example : cuotaTrasPagosACuenta 1000 400 = 600 := by decide
example : cuotaTrasPagosACuenta 400 1000 = 0 := by decide

/-- [LGT 24.2] Obligaciones entre particulares resultantes del tributo. -/
inductive ObligacionEntreParticulares where
  | repercusion
  | retencion
  | ingresoACuenta
  deriving Repr, DecidableEq

/-- [LGT 24.1] Las obligaciones entre particulares tienen por objeto una prestación de naturaleza
tributaria exigible entre obligados tributarios. -/
def ObligacionEntreParticulares.esPrestacionTributariaEntreObligados :
    ObligacionEntreParticulares → Prop
  | _ => True

instance : DecidablePred ObligacionEntreParticulares.esPrestacionTributariaEntreObligados :=
  fun _ => isTrue trivial

/-- [LGT 24.1] El acreedor es otro obligado tributario, no la Administración. -/
def ObligacionEntreParticulares.acreedorEsLaAdministracion
    (_ : ObligacionEntreParticulares) : Bool := false

theorem las_obligaciones_entre_particulares_no_se_deben_a_la_administracion
    (o : ObligacionEntreParticulares) : o.acreedorEsLaAdministracion = false := rfl

/-- [LGT 24.2] Los tres supuestos legales del apartado 2 son obligaciones entre particulares. -/
theorem los_tres_supuestos_del_24_2_son_entre_particulares :
    ([.repercusion, .retencion, .ingresoACuenta] : List ObligacionEntreParticulares).all
      ObligacionEntreParticulares.esPrestacionTributariaEntreObligados = true := by
  decide

/-! ## 4. Obligaciones tributarias accesorias (art. 25) -/

/-- [LGT 25.1] [LGT 25.2] Prestaciones que pueden calificarse de obligaciones tributarias accesorias. -/
inductive Prestacion where
  | interesDeDemora
  | recargoDeclaracionExtemporanea
  | recargoPeriodoEjecutivo
  | otraImpuestaPorLaLey
  | sancion
  | principal
  | pagoACuenta
  | entreParticulares
  deriving Repr, DecidableEq

/-- [LGT 25.1] Son accesorias las prestaciones pecuniarias que se deben satisfacer a la Administración
tributaria y cuya exigencia se impone en relación con otra obligación tributaria: el interés de demora,
los recargos por declaración extemporánea, los recargos del período ejecutivo y las demás que imponga
la ley. -/
def Prestacion.esAccesoria : Prestacion → Bool
  | .interesDeDemora | .recargoDeclaracionExtemporanea | .recargoPeriodoEjecutivo
  | .otraImpuestaPorLaLey => true
  | _ => false

/-- [LGT 25.1] La prestación accesoria se satisface a la Administración tributaria. -/
def Prestacion.seSatisfaceALaAdministracion : Prestacion → Bool
  | .interesDeDemora | .recargoDeclaracionExtemporanea | .recargoPeriodoEjecutivo
  | .otraImpuestaPorLaLey | .sancion | .principal | .pagoACuenta => true
  | .entreParticulares => false

/-- [LGT 25.1] Toda prestación accesoria presupone otra obligación tributaria. -/
def Prestacion.presuponeOtraObligacion : Prestacion → Bool
  | .interesDeDemora | .recargoDeclaracionExtemporanea | .recargoPeriodoEjecutivo
  | .otraImpuestaPorLaLey => true
  | _ => false

/-- [LGT 25.2] Las sanciones tributarias no tienen la consideración de obligaciones accesorias. -/
theorem las_sanciones_no_son_accesorias : Prestacion.sancion.esAccesoria = false := rfl

/-- [LGT 25.1] Toda obligación accesoria se exige en relación con otra obligación tributaria. -/
theorem toda_accesoria_presupone_otra_obligacion (p : Prestacion) (h : p.esAccesoria = true) :
    p.presuponeOtraObligacion = true := by
  cases p <;> simp_all [Prestacion.esAccesoria, Prestacion.presuponeOtraObligacion]

/-- [LGT 25.1] Las cuatro prestaciones accesorias que enumera el apartado 1. -/
theorem las_cuatro_accesorias_del_25_1 :
    ([.interesDeDemora, .recargoDeclaracionExtemporanea, .recargoPeriodoEjecutivo,
        .otraImpuestaPorLaLey].all Prestacion.esAccesoria) = true ∧
      ([.sancion, .principal, .pagoACuenta, .entreParticulares].all
        Prestacion.esAccesoria) = false := by
  decide

example : Prestacion.interesDeDemora.esAccesoria = true := by decide
example : Prestacion.principal.esAccesoria = false := by decide
example : Prestacion.sancion.esAccesoria = false := by decide

/-! ## 5. Interés de demora (art. 26) -/

/-- [LGT 26.1] Hechos que generan el interés de demora. -/
inductive SupuestoInteresDemora where
  | pagoFueraDePlazo
  | autoliquidacionConCantidadAIngresarFueraDePlazo
  | cobroDeDevolucionImprocedente
  | otroPrevistoEnLaNormativa
  deriving Repr, DecidableEq

/-- [LGT 26.1] La exigencia del interés de demora no requiere la previa intimación de la
Administración. -/
def SupuestoInteresDemora.requiereIntimacion (_ : SupuestoInteresDemora) : Bool := false

/-- [LGT 26.1] Tampoco requiere la concurrencia de un retraso culpable en el obligado. -/
def SupuestoInteresDemora.requiereCulpa (_ : SupuestoInteresDemora) : Bool := false

/-- [LGT 26.1] El interés de demora es una prestación accesoria. -/
def SupuestoInteresDemora.esAccesoria (_ : SupuestoInteresDemora) : Bool := true

theorem el_interes_no_requiere_intimacion_ni_culpa (s : SupuestoInteresDemora) :
    s.requiereIntimacion = false ∧ s.requiereCulpa = false ∧ s.esAccesoria = true :=
  ⟨rfl, rfl, rfl⟩

/-- [LGT 26.1] Sujetos a los que se exige el interés de demora. -/
inductive SujetoInteres where
  | obligadoTributario
  | sujetoInfractor
  deriving Repr, DecidableEq

/-- [LGT 26.1] Se exige a los obligados tributarios y a los sujetos infractores. -/
def SujetoInteres.soportaElInteres : SujetoInteres → Prop
  | _ => True

instance : DecidablePred SujetoInteres.soportaElInteres := fun _ => isTrue trivial

theorem el_interes_se_exige_a_los_obligados_y_a_los_infractores :
    ([.obligadoTributario, .sujetoInfractor] : List SujetoInteres).all
      SujetoInteres.soportaElInteres = true := by
  decide

/-! ### 26.2 Supuestos en que se exige -/

/-- [LGT 26.2] Circunstancias de hecho de los supuestos en que se exige el interés de demora. -/
structure Supuestos26_2 where
  /-- a) Finaliza el plazo de pago en período voluntario de una deuda resultante de una liquidación o
  del importe de una sanción sin que se hubiera efectuado el ingreso. -/
  finalizaElPlazoVoluntarioSinIngreso : Bool := false
  /-- b) Finaliza el plazo de presentación de una autoliquidación o declaración sin presentarla o
  presentándola incorrectamente. -/
  autoliquidacionNoPresentadaOIncorrecta : Bool := false
  /-- c) Se suspende la ejecución del acto. -/
  suspensionDeLaEjecucion : Bool := false
  /-- c) La suspensión se produce en un recurso o reclamación contra una sanción. -/
  recursoContraSancion : Bool := false
  /-- c) Sigue abierto el plazo de pago en período voluntario abierto por la notificación de la
  resolución que pone fin a la vía administrativa. -/
  plazoVoluntarioDeLaResolucionAbierto : Bool := false
  /-- d) Se inicia el período ejecutivo. -/
  inicioDelPeriodoEjecutivo : Bool := false
  /-- d) Es exigible el recargo ejecutivo o el de apremio reducido. -/
  recargoEjecutivoOReducidoExigible : Bool := false
  /-- e) Se recibe una petición de cobro de deudas de titularidad de otros Estados o de entidades
  internacionales o supranacionales conforme a la normativa sobre asistencia mutua. -/
  peticionDeCobroPorAsistenciaMutua : Bool := false
  /-- e) La normativa sobre asistencia mutua establece otra cosa y excluye el interés. -/
  laNormativaDeAsistenciaMutuaExcluyeElInteres : Bool := false
  /-- f) El obligado ha obtenido una devolución improcedente. -/
  devolucionImprocedente : Bool := false
  /-- b) y f) El obligado regulariza voluntariamente su situación sin requerimiento previo conforme al
  art. 27.2. -/
  regularizacionVoluntariaDelArt27_2 : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 26.2.a] El interés se exige cuando finaliza el plazo de pago en período voluntario sin
ingreso. -/
def Supuestos26_2.exigeInteresLetraA (s : Supuestos26_2) : Bool :=
  s.finalizaElPlazoVoluntarioSinIngreso

/-- [LGT 26.2.b] También cuando finaliza el plazo de presentación sin presentarla o con presentación
incorrecta, salvo la declaración extemporánea sin requerimiento previo del art. 27.2. -/
def Supuestos26_2.exigeInteresLetraB (s : Supuestos26_2) : Bool :=
  s.autoliquidacionNoPresentadaOIncorrecta && !s.regularizacionVoluntariaDelArt27_2

/-- [LGT 26.2.c] También cuando se suspende la ejecución del acto, salvo en los recursos y
reclamaciones contra sanciones durante el tiempo que transcurra hasta la finalización del plazo de pago
en período voluntario abierto por la notificación de la resolución que ponga fin a la vía
administrativa. -/
def Supuestos26_2.exigeInteresLetraC (s : Supuestos26_2) : Bool :=
  s.suspensionDeLaEjecucion &&
    !(s.recursoContraSancion && s.plazoVoluntarioDeLaResolucionAbierto)

/-- [LGT 26.2.d] También cuando se inicia el período ejecutivo, salvo que sea exigible el recargo
ejecutivo o el de apremio reducido (art. 28.5). -/
def Supuestos26_2.exigeInteresLetraD (s : Supuestos26_2) : Bool :=
  s.inicioDelPeriodoEjecutivo && !s.recargoEjecutivoOReducidoExigible

/-- [LGT 26.2.e] También cuando se recibe una petición de cobro de deudas de titularidad de otros
Estados o de entidades internacionales o supranacionales, salvo que la normativa de asistencia mutua
establezca otra cosa. -/
def Supuestos26_2.exigeInteresLetraE (s : Supuestos26_2) : Bool :=
  s.peticionDeCobroPorAsistenciaMutua && !s.laNormativaDeAsistenciaMutuaExcluyeElInteres

/-- [LGT 26.2.f] También cuando el obligado ha obtenido una devolución improcedente, salvo que
regularice voluntariamente su situación. -/
def Supuestos26_2.exigeInteresLetraF (s : Supuestos26_2) : Bool :=
  s.devolucionImprocedente && !s.regularizacionVoluntariaDelArt27_2

/-- [LGT 26.2] El interés de demora se exige cuando concurre cualquiera de los seis supuestos. -/
def Supuestos26_2.exigeInteres (s : Supuestos26_2) : Bool :=
  s.exigeInteresLetraA || s.exigeInteresLetraB || s.exigeInteresLetraC || s.exigeInteresLetraD ||
    s.exigeInteresLetraE || s.exigeInteresLetraF

/-- [LGT 26.2] Predicado: concurre alguno de los supuestos de exigencia. -/
def Supuestos26_2.ExigeInteres (s : Supuestos26_2) : Prop := s.exigeInteres = true

instance (s : Supuestos26_2) : Decidable s.ExigeInteres :=
  inferInstanceAs (Decidable (_ = true))

theorem la_finalizacion_del_plazo_voluntario_devenga_interes (s : Supuestos26_2)
    (h : s.finalizaElPlazoVoluntarioSinIngreso = true) : s.exigeInteres = true := by
  unfold Supuestos26_2.exigeInteres
  rw [Supuestos26_2.exigeInteresLetraA, h]
  rfl

/-- [LGT 26.2.b] La declaración extemporánea sin requerimiento previo se rige por el art. 27 y no
devenga el interés de esta letra. -/
theorem la_declaracion_extemporanea_excluye_la_letra_b (s : Supuestos26_2)
    (h : s.regularizacionVoluntariaDelArt27_2 = true) : s.exigeInteresLetraB = false := by
  unfold Supuestos26_2.exigeInteresLetraB
  rw [h]
  simp

/-- [LGT 26.2.c] El recurso contra una sanción con el plazo voluntario abierto no devenga el interés de
esta letra. -/
theorem el_recurso_contra_sancion_en_plazo_voluntario_excluye_la_letra_c (s : Supuestos26_2)
    (h1 : s.recursoContraSancion = true) (h2 : s.plazoVoluntarioDeLaResolucionAbierto = true)
    (h3 : s.suspensionDeLaEjecucion = true) : s.exigeInteresLetraC = false := by
  unfold Supuestos26_2.exigeInteresLetraC
  rw [h1, h2, h3]
  rfl

/-- [LGT 26.2.d] Con recargo ejecutivo o de apremio reducido exigible no hay interés por el inicio del
período ejecutivo. -/
theorem el_recargo_ejecutivo_o_reducido_excluye_la_letra_d (s : Supuestos26_2)
    (h1 : s.inicioDelPeriodoEjecutivo = true) (h2 : s.recargoEjecutivoOReducidoExigible = true) :
    s.exigeInteresLetraD = false := by
  unfold Supuestos26_2.exigeInteresLetraD
  rw [h1, h2]
  rfl

/-- [LGT 26.2.f] La devolución improcedente regularizada voluntariamente no devenga el interés de esta
letra; queda el recargo del art. 27. -/
theorem la_regularizacion_voluntaria_excluye_la_letra_f (s : Supuestos26_2)
    (h1 : s.devolucionImprocedente = true) (h2 : s.regularizacionVoluntariaDelArt27_2 = true) :
    s.exigeInteresLetraF = false := by
  unfold Supuestos26_2.exigeInteresLetraF
  rw [h1, h2]
  rfl

example : ({ finalizaElPlazoVoluntarioSinIngreso := true } : Supuestos26_2).ExigeInteres := by decide
example : ¬ ({} : Supuestos26_2).ExigeInteres := by decide
example : ({ regularizacionVoluntariaDelArt27_2 := true } : Supuestos26_2).exigeInteresLetraB = false := by
  decide
example : ({ regularizacionVoluntariaDelArt27_2 := true, autoliquidacionNoPresentadaOIncorrecta := true } :
    Supuestos26_2).exigeInteresLetraB = false := by
  decide
example : ({ inicioDelPeriodoEjecutivo := true } : Supuestos26_2).exigeInteresLetraD = true := by decide

theorem la_normativa_de_asistencia_mutua_puede_excluir_el_interes_de_la_letra_e (s : Supuestos26_2)
    (h1 : s.peticionDeCobroPorAsistenciaMutua = true)
    (h2 : s.laNormativaDeAsistenciaMutuaExcluyeElInteres = true) : s.exigeInteresLetraE = false := by
  unfold Supuestos26_2.exigeInteresLetraE
  rw [h1, h2]
  rfl

/-! ### 26.3 Base y tiempo de devengo -/

/-- [LGT 26.3] Base sobre la que se calcula el interés de demora. -/
inductive BaseInteres where
  | importeNoIngresadoEnPlazo (importe : Centimos)
  | cuantiaDeLaDevolucionCobradaImprocedentemente (importe : Centimos)
  deriving Repr, DecidableEq

/-- [LGT 26.3] Importe sobre el que se calcula el interés. -/
def BaseInteres.importe : BaseInteres → Centimos
  | .importeNoIngresadoEnPlazo i => i
  | .cuantiaDeLaDevolucionCobradaImprocedentemente i => i

/-- [LGT 26.3] El interés resulta exigible durante el tiempo al que se extienda el retraso del
obligado, descontados los períodos no computables del apartado 4. -/
def periodosDeDevengo (periodosDeRetraso periodosNoComputables : Nat) : Nat :=
  periodosDeRetraso - periodosNoComputables

theorem el_devengo_no_excede_el_retraso (r n : Nat) : periodosDeDevengo r n ≤ r :=
  Nat.sub_le r n

theorem sin_periodos_excluidos_el_devengo_es_el_retraso (r : Nat) : periodosDeDevengo r 0 = r :=
  Nat.sub_zero r

example : BaseInteres.importe (.importeNoIngresadoEnPlazo 12500) = 12500 := by decide
example : BaseInteres.importe (.cuantiaDeLaDevolucionCobradaImprocedentemente 700) = 700 := by decide

/-! ### 26.4 Exclusión por retraso imputable a la Administración -/

/-- [LGT 26.4] Plazos cuyo incumplimiento, por causa imputable a la Administración, excluye el interés. -/
inductive PlazoDeResolucion where
  | compensacion
  | liquidacion
  | recursoAdministrativo
  | aplazamientoOFraccionamiento
  deriving Repr, DecidableEq

/-- [LGT 26.4] Incumplimiento de un plazo para resolver. -/
structure IncumplimientoDePlazo where
  plazo : PlazoDeResolucion := .liquidacion
  porCausaImputableALaAdministracion : Bool := false
  /-- En los recursos administrativos, se ha acordado la suspensión del acto recurrido. -/
  suspensionAcordada : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 26.4] El incumplimiento excluye el interés desde el momento en que se produce hasta que se
dicte la resolución o se interponga recurso contra la resolución presunta, salvo en las solicitudes de
aplazamiento o fraccionamiento y, en los recursos, si no se acordó la suspensión. -/
def IncumplimientoDePlazo.excluyeElInteres (i : IncumplimientoDePlazo) : Bool :=
  i.porCausaImputableALaAdministracion && i.plazo != .aplazamientoOFraccionamiento &&
    (i.plazo != .recursoAdministrativo || i.suspensionAcordada)

/-- [LGT 26.4] Período en que no se exigen intereses de demora. -/
structure VentanaDeExclusion where
  incumplimiento : IncumplimientoDePlazo := {}
  /-- Períodos transcurridos desde el incumplimiento hasta la resolución o la interposición del
  recurso. -/
  periodos : Nat := 0
  deriving Repr, DecidableEq

/-- [LGT 26.4] Períodos no computables: los de la ventana si el incumplimiento excluye el interés, y
ninguno en otro caso. -/
def VentanaDeExclusion.periodosNoComputables (v : VentanaDeExclusion) : Nat :=
  if v.incumplimiento.excluyeElInteres = true then v.periodos else 0

theorem el_incumplimiento_no_imputable_no_excluye_intereses (i : IncumplimientoDePlazo)
    (h : i.porCausaImputableALaAdministracion = false) : i.excluyeElInteres = false := by
  unfold IncumplimientoDePlazo.excluyeElInteres
  rw [h]
  simp

theorem el_incumplimiento_del_plazo_de_aplazamiento_no_excluye_intereses :
    ({ plazo := .aplazamientoOFraccionamiento, porCausaImputableALaAdministracion := true } :
      IncumplimientoDePlazo).excluyeElInteres = false := by
  decide

theorem el_recurso_sin_suspension_no_excluye_intereses :
    ({ plazo := .recursoAdministrativo, porCausaImputableALaAdministracion := true,
        suspensionAcordada := false } : IncumplimientoDePlazo).excluyeElInteres = false := by
  decide

theorem el_recurso_con_suspension_excluye_intereses :
    ({ plazo := .recursoAdministrativo, porCausaImputableALaAdministracion := true,
        suspensionAcordada := true } : IncumplimientoDePlazo).excluyeElInteres = true := by
  decide

theorem el_incumplimiento_de_la_liquidacion_excluye_intereses :
    ({ plazo := .liquidacion, porCausaImputableALaAdministracion := true } :
      IncumplimientoDePlazo).excluyeElInteres = true := by
  decide

theorem la_exclusion_no_alarga_el_tiempo_de_devengo (v : VentanaDeExclusion) :
    v.periodosNoComputables ≤ v.periodos := by
  unfold VentanaDeExclusion.periodosNoComputables
  split
  · exact Nat.le_refl v.periodos
  · exact Nat.zero_le v.periodos

theorem sin_exclusion_no_hay_periodos_no_computables (v : VentanaDeExclusion)
    (h : v.incumplimiento.excluyeElInteres = false) : v.periodosNoComputables = 0 := by
  unfold VentanaDeExclusion.periodosNoComputables
  rw [h]
  rfl

/-- [LGT 26.3] [LGT 26.4] El tiempo de devengo es el retraso menos los períodos excluidos. -/
theorem el_tiempo_de_devengo_descuenta_la_exclusion (r : Nat) (v : VentanaDeExclusion)
    (h : v.incumplimiento.excluyeElInteres = true) :
    periodosDeDevengo r v.periodosNoComputables = r - v.periodos := by
  unfold periodosDeDevengo VentanaDeExclusion.periodosNoComputables
  rw [h]
  rfl

/-! ### 26.5 Nueva liquidación tras la anulación de otra -/

/-- [LGT 26.5] Acto o trámite de la liquidación anulada. -/
structure ActoTramite where
  nombre : String := ""
  afectadoPorLaCausaDeAnulacion : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 26.5] Se conservan íntegramente los actos y trámites no afectados por la causa de anulación. -/
def actosConservados (actos : List ActoTramite) : List ActoTramite :=
  actos.filter (fun a => !a.afectadoPorLaCausaDeAnulacion)

/-- [LGT 26.5] Nueva liquidación que sustituye a otra anulada. -/
structure NuevaLiquidacion where
  /-- Fecha de inicio del cómputo: la misma que hubiera correspondido a la liquidación anulada. -/
  inicioDelComputo : Fecha
  /-- Momento en que se dicta la nueva liquidación. -/
  fechaDeLaNuevaLiquidacion : Fecha
  /-- Plazo máximo para ejecutar la resolución. -/
  finDelPlazoMaximoParaEjecutar : Fecha
  /-- Importe de la nueva liquidación. -/
  importe : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 26.5] El interés se devenga hasta el momento en que se dicta la nueva liquidación, sin que el
final del cómputo pueda ser posterior al plazo máximo para ejecutar la resolución. -/
def NuevaLiquidacion.finDelComputo (n : NuevaLiquidacion) : Fecha :=
  Fecha.min n.fechaDeLaNuevaLiquidacion n.finDelPlazoMaximoParaEjecutar

theorem el_fin_del_computo_no_es_posterior_a_la_nueva_liquidacion (n : NuevaLiquidacion) :
    Fecha.le n.finDelComputo n.fechaDeLaNuevaLiquidacion = true :=
  fecha_min_le_izquierda _ _

theorem el_fin_del_computo_no_excede_el_plazo_maximo_para_ejecutar (n : NuevaLiquidacion) :
    Fecha.le n.finDelComputo n.finDelPlazoMaximoParaEjecutar = true :=
  fecha_min_le_derecha _ _

example : Fecha.le
    (ObligacionConDevengo.fechaDeCircunstancias { devengo := ⟨2026, 1, 1⟩ }) ⟨2026, 1, 1⟩ = true := by
  decide

example : (NuevaLiquidacion.finDelComputo
      { inicioDelComputo := ⟨2020, 1, 1⟩, fechaDeLaNuevaLiquidacion := ⟨2024, 12, 31⟩,
        finDelPlazoMaximoParaEjecutar := ⟨2024, 6, 30⟩ }).mes = 6 := by
  decide

example : actosConservados
    [{ nombre := "liquidación", afectadoPorLaCausaDeAnulacion := true },
      { nombre := "notificación" }] = [{ nombre := "notificación" }] := by
  decide

/-! ### 26.6 Tipo del interés de demora -/

/-- Tipo de interés en diezmilésimas de punto porcentual (`1 % = 10000`, `4,0625 % = 40625`). -/
abbrev Diezmilesimas := Nat

/-- Convierte un tipo en puntos básicos (`1 % = 100`) al tipo en diezmilésimas. -/
def enDiezmilesimas (pb : PuntosBasicos) : Diezmilesimas := pb * 100

/-- [LGT 26.6] Interés legal del dinero incrementado en un 25 por ciento. -/
def incremento25 (tipo : Diezmilesimas) : Diezmilesimas := tipo * 125 / 100

theorem el_incremento_del_veinticinco_por_ciento_es_exacto_en_diezmilesimas :
    incremento25 (enDiezmilesimas 325) = 40625 := by
  decide

theorem el_incremento_del_25_por_ciento_nunca_reduce_el_tipo (t : Nat) :
    t ≤ incremento25 t := by
  unfold incremento25
  rw [Nat.le_div_iff_mul_le (by decide : 0 < 100)]
  exact Nat.mul_le_mul_left t (by decide : 100 ≤ 125)

theorem el_incremento_del_25_por_ciento_aumenta_el_tipo (t : Nat) (h : 4 ≤ t) :
    t < incremento25 t := by
  have h1 : t + 1 ≤ t * 125 / 100 := by
    rw [Nat.le_div_iff_mul_le (by decide : 0 < 100)]
    omega
  unfold incremento25
  exact Nat.lt_of_succ_le h1

/-- [LGT 26.6] Garantías que, cubriendo la totalidad de la deuda, rebajan el interés exigible al
legal. -/
inductive GarantiaDeuda where
  | avalSolidarioDeEntidadDeCredito
  | avalDeSociedadDeGarantiaReciproca
  | certificadoDeSeguroDeCaucion
  | otraGarantia
  deriving Repr, DecidableEq

/-- [LGT 26.6] Solo el aval solidario de entidad de crédito, el aval de sociedad de garantía recíproca
y el certificado de seguro de caución rebajan el interés: cualquier otra garantía, aunque cubra toda la
deuda, no lo hace. -/
def GarantiaDeuda.rebajaElInteresAlLegal : GarantiaDeuda → Bool
  | .avalSolidarioDeEntidadDeCredito | .avalDeSociedadDeGarantiaReciproca
  | .certificadoDeSeguroDeCaucion => true
  | .otraGarantia => false

/-- [LGT 26.6] Datos del cálculo del tipo del interés de demora. -/
structure DatosTipoInteres where
  /-- Interés legal del dinero vigente a lo largo del período en que el interés resulte exigible. -/
  interesLegalDelDinero : Diezmilesimas
  /-- Tipo que establece la Ley de Presupuestos Generales del Estado, si establece otro diferente. -/
  tipoDeLaLeyDePresupuestos : Option Diezmilesimas := none
  /-- Garantía aportada. -/
  garantia : GarantiaDeuda := .otraGarantia
  /-- La garantía cubre la totalidad de la deuda. -/
  cubreLaTotalidadDeLaDeuda : Bool := false
  /-- Se trata de un aplazamiento, fraccionamiento o suspensión. -/
  aplazamientoFraccionamientoOSuspension : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 26.6] El interés exigible es el interés legal, sin incremento, en los aplazamientos,
fraccionamientos y suspensiones de deudas garantizadas en su totalidad mediante aval solidario de
entidad de crédito o sociedad de garantía recíproca o certificado de seguro de caución. -/
def DatosTipoInteres.exigeSoloInteresLegal (d : DatosTipoInteres) : Bool :=
  d.aplazamientoFraccionamientoOSuspension && d.cubreLaTotalidadDeLaDeuda &&
    d.garantia.rebajaElInteresAlLegal

/-- [LGT 26.6] Tipo del interés de demora: el interés legal del dinero incrementado en un 25 por
ciento, salvo que la Ley de Presupuestos establezca otro diferente; en los supuestos del párrafo 2.º,
el interés legal sin incremento. -/
def tipoInteresDemora (d : DatosTipoInteres) (c : Criterios := {}) : Diezmilesimas :=
  if d.exigeSoloInteresLegal = true then
    if c.lpgcSustituyeElInteresLegalDeLasDeudasGarantizadas then
      d.tipoDeLaLeyDePresupuestos.getD d.interesLegalDelDinero
    else d.interesLegalDelDinero
  else d.tipoDeLaLeyDePresupuestos.getD (incremento25 d.interesLegalDelDinero)

/-- [LGT 26.6] Interés de demora devengado por un capital durante un número de días. -/
def interesDevengado (base : Centimos) (tipo : Diezmilesimas) (dias : Nat)
    (diasDelAnio : Nat := 365) : Centimos :=
  base * tipo * dias / (1000000 * diasDelAnio)

/-- [LGT 26.6] Caso ordinario: sin garantía, solo el interés legal y su incremento. -/
def casoOrdinario (legal : Diezmilesimas) : DatosTipoInteres :=
  { interesLegalDelDinero := legal }

/-- [LGT 26.6] Aplazamiento de una deuda garantizada en su totalidad con aval solidario de entidad de
crédito. -/
def aplazamientoConAvalSolidario (legal lpgc : Diezmilesimas) : DatosTipoInteres :=
  { interesLegalDelDinero := legal, tipoDeLaLeyDePresupuestos := some lpgc,
    garantia := .avalSolidarioDeEntidadDeCredito, cubreLaTotalidadDeLaDeuda := true,
    aplazamientoFraccionamientoOSuspension := true }

/-- [LGT 26.6] Aplazamiento de una deuda garantizada en su totalidad con certificado de seguro de
caución. -/
def aplazamientoConSeguroDeCaucion (legal : Diezmilesimas) : DatosTipoInteres :=
  { interesLegalDelDinero := legal, garantia := .certificadoDeSeguroDeCaucion,
    cubreLaTotalidadDeLaDeuda := true, aplazamientoFraccionamientoOSuspension := true }

/-- [LGT 26.6] Aplazamiento garantizado solo parcialmente con aval solidario. -/
def aplazamientoConAvalParcial (legal : Diezmilesimas) : DatosTipoInteres :=
  { interesLegalDelDinero := legal, garantia := .avalSolidarioDeEntidadDeCredito,
    cubreLaTotalidadDeLaDeuda := false, aplazamientoFraccionamientoOSuspension := true }

/-- [LGT 26.6] Aplazamiento garantizado en su totalidad con una garantía que no es aval solidario, aval
de sociedad de garantía recíproca ni certificado de seguro de caución. -/
def aplazamientoConOtraGarantia (legal : Diezmilesimas) : DatosTipoInteres :=
  { interesLegalDelDinero := legal, garantia := .otraGarantia, cubreLaTotalidadDeLaDeuda := true,
    aplazamientoFraccionamientoOSuspension := true }

/-- [LGT 26.6] Deuda garantizada en su totalidad con aval de sociedad de garantía recíproca, sin
aplazamiento ni suspensión. -/
def deudaGarantizadaSinAplazamiento (legal : Diezmilesimas) : DatosTipoInteres :=
  { interesLegalDelDinero := legal, garantia := .avalDeSociedadDeGarantiaReciproca,
    cubreLaTotalidadDeLaDeuda := true }

theorem el_tipo_ordinario_es_el_legal_incrementado (d : DatosTipoInteres)
    (h : d.exigeSoloInteresLegal = false) (hs : d.tipoDeLaLeyDePresupuestos = none) :
    tipoInteresDemora d = incremento25 d.interesLegalDelDinero := by
  unfold tipoInteresDemora
  rw [h, hs]
  rfl

theorem la_ley_de_presupuestos_sustituye_el_tipo_general (d : DatosTipoInteres) (t : Diezmilesimas)
    (h : d.exigeSoloInteresLegal = false) (hs : d.tipoDeLaLeyDePresupuestos = some t) :
    tipoInteresDemora d = t := by
  unfold tipoInteresDemora
  rw [h, hs]
  rfl

theorem el_aplazamiento_garantizado_en_su_totalidad_devenga_el_interes_legal
    (legal : Diezmilesimas) :
    tipoInteresDemora (aplazamientoConSeguroDeCaucion legal) = legal := by
  unfold tipoInteresDemora DatosTipoInteres.exigeSoloInteresLegal
    GarantiaDeuda.rebajaElInteresAlLegal aplazamientoConSeguroDeCaucion
  rfl

theorem la_garantia_distinta_del_aval_o_del_seguro_no_rebaja_el_interes
    (legal : Diezmilesimas) :
    tipoInteresDemora (aplazamientoConOtraGarantia legal) = incremento25 legal := by
  unfold tipoInteresDemora DatosTipoInteres.exigeSoloInteresLegal
    GarantiaDeuda.rebajaElInteresAlLegal aplazamientoConOtraGarantia
  rfl

theorem la_garantia_parcial_no_rebaja_el_interes (legal : Diezmilesimas) :
    tipoInteresDemora (aplazamientoConAvalParcial legal) = incremento25 legal := by
  unfold tipoInteresDemora DatosTipoInteres.exigeSoloInteresLegal
    GarantiaDeuda.rebajaElInteresAlLegal aplazamientoConAvalParcial
  rfl

/-- [LGT 26.6] La garantía solo rebaja el interés en los aplazamientos, fraccionamientos y
suspensiones: fuera de ellos no hay interés legal sin incremento. -/
theorem fuera_del_aplazamiento_la_garantia_no_rebaja_el_interes (legal : Diezmilesimas) :
    tipoInteresDemora (deudaGarantizadaSinAplazamiento legal) = incremento25 legal := by
  unfold tipoInteresDemora DatosTipoInteres.exigeSoloInteresLegal
    GarantiaDeuda.rebajaElInteresAlLegal deudaGarantizadaSinAplazamiento
  rfl

/-- [LGT 26.6] La lectura sobre el alcance de la Ley de Presupuestos decide el tipo de las deudas
garantizadas: con el criterio por defecto se queda en el interés legal y, con el alternativo, toma el
tipo de la Ley de Presupuestos. -/
theorem el_criterio_decide_el_tipo_de_las_deudas_garantizadas (c : Criterios)
    (legal lpgc : Diezmilesimas) :
    tipoInteresDemora (aplazamientoConAvalSolidario legal lpgc) c =
      (if c.lpgcSustituyeElInteresLegalDeLasDeudasGarantizadas then lpgc else legal) := by
  unfold tipoInteresDemora DatosTipoInteres.exigeSoloInteresLegal
    GarantiaDeuda.rebajaElInteresAlLegal aplazamientoConAvalSolidario
  cases c with
  | mk quince sustitucion plazoDeLaDevolucion =>
    cases sustitucion <;> rfl

theorem el_interes_legal_del_dinero_se_incrementa_siempre_igual (legal : Diezmilesimas) :
    tipoInteresDemora (casoOrdinario legal) = incremento25 legal := by
  unfold tipoInteresDemora DatosTipoInteres.exigeSoloInteresLegal
    GarantiaDeuda.rebajaElInteresAlLegal casoOrdinario
  rfl

example : tipoInteresDemora (casoOrdinario 32500) = 40625 := by decide
example : tipoInteresDemora (aplazamientoConAvalSolidario 32500 40000) = 32500 := by decide
example : tipoInteresDemora (aplazamientoConAvalSolidario 32500 40000)
    { lpgcSustituyeElInteresLegalDeLasDeudasGarantizadas := true } = 40000 := by decide
example : tipoInteresDemora (aplazamientoConOtraGarantia 32500) = 40625 := by decide
example : tipoInteresDemora (aplazamientoConAvalParcial 32500) = 40625 := by decide
example : tipoInteresDemora (deudaGarantizadaSinAplazamiento 32500) = 40625 := by decide
example : tipoInteresDemora { interesLegalDelDinero := 32500, tipoDeLaLeyDePresupuestos := some 40000 } = 40000 := by decide
example : interesDevengado 1000000 40625 365 = 40625 := by decide
example : interesDevengado 1000000 40625 1 = 111 := by decide
example : interesDevengado 1000000 40625 365 360 = 41189 := by decide
example : interesDevengado 100000 40625 730 = 8125 := by decide
example : interesDevengado 0 40625 365 = 0 := by decide

/-! ## 6. Recargos por declaración extemporánea sin requerimiento previo (art. 27) -/

/-- [LGT 27.1] Actuación administrativa que puede constituir requerimiento previo. -/
inductive ActuacionAdministrativa where
  | reconocimiento
  | regularizacion
  | comprobacion
  | inspeccion
  | aseguramiento
  | liquidacion
  | otra
  deriving Repr, DecidableEq

/-- [LGT 27.1] Se considera requerimiento previo cualquier actuación administrativa conducente al
reconocimiento, regularización, comprobación, inspección, aseguramiento o liquidación de la deuda
tributaria. -/
def ActuacionAdministrativa.esRequerimientoPrevio : ActuacionAdministrativa → Bool
  | .reconocimiento | .regularizacion | .comprobacion | .inspeccion | .aseguramiento
  | .liquidacion => true
  | .otra => false

/-- [LGT 27.1] Actuación administrativa realizada con conocimiento formal del obligado tributario. -/
structure RequerimientoPrevio where
  actuacion : ActuacionAdministrativa := .otra
  /-- La actuación se ha realizado con conocimiento formal del obligado tributario. -/
  conocimientoFormalDelObligado : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 27.1] Hay requerimiento previo cuando la actuación es de las del precepto y se ha realizado con
conocimiento formal del obligado tributario. -/
def RequerimientoPrevio.EsRequerimientoPrevio (r : RequerimientoPrevio) : Prop :=
  r.actuacion.esRequerimientoPrevio = true ∧ r.conocimientoFormalDelObligado = true

instance (r : RequerimientoPrevio) : Decidable r.EsRequerimientoPrevio :=
  inferInstanceAs (Decidable (_ ∧ _))

theorem una_inspeccion_con_conocimiento_formal_es_requerimiento_previo :
    ({ actuacion := .inspeccion, conocimientoFormalDelObligado := true } :
      RequerimientoPrevio).EsRequerimientoPrevio := by
  decide

theorem una_inspeccion_sin_conocimiento_formal_no_es_requerimiento_previo :
    ¬ ({ actuacion := .inspeccion, conocimientoFormalDelObligado := false } :
      RequerimientoPrevio).EsRequerimientoPrevio := by
  decide

theorem una_actuacion_distinta_no_es_requerimiento_previo :
    ¬ ({ actuacion := .otra, conocimientoFormalDelObligado := true } :
      RequerimientoPrevio).EsRequerimientoPrevio := by
  decide

/-- [LGT 27.2] Meses completos de retraso a partir de los cuales el recargo es siempre del 15 por
ciento: trece en la lectura que mantiene el 13 % el día exacto del aniversario y doce en la que aplica
el 15 % en cuanto se cumplen doce meses completos. -/
def mesesParaElQuince (c : Criterios) : Nat :=
  if c.quinceDesdeDoceMesesCompletos then 12 else 13

/-- [LGT 27.2] Porcentaje del recargo: 1 por ciento más otro 1 por ciento por cada mes completo de
retraso, y el 15 por ciento una vez transcurridos doce meses desde el término del plazo, es decir, en
cuanto a los doce meses completos les sigue al menos un día, con cualquiera de las dos lecturas. -/
def porcentajeRecargoExtemporaneo (mesesCompletosDeRetraso : Nat)
    (diasAdicionalesSobreMeses : Nat := 0) (c : Criterios := {}) : PuntosBasicos :=
  if mesesParaElQuince c ≤ mesesCompletosDeRetraso then 1500
  else if 12 ≤ mesesCompletosDeRetraso ∧ 0 < diasAdicionalesSobreMeses then 1500
  else 100 + 100 * mesesCompletosDeRetraso

theorem el_umbral_por_defecto_es_el_mes_decimotercero : mesesParaElQuince {} = 13 := rfl

theorem el_umbral_alternativo_es_el_mes_duodecimo :
    mesesParaElQuince { quinceDesdeDoceMesesCompletos := true } = 12 := rfl

example : porcentajeRecargoExtemporaneo 0 = 100 := by decide
example : porcentajeRecargoExtemporaneo 1 = 200 := by decide
example : porcentajeRecargoExtemporaneo 11 = 1200 := by decide
example : porcentajeRecargoExtemporaneo 11 20 = 1200 := by decide
example : porcentajeRecargoExtemporaneo 12 = 1300 := by decide
example : porcentajeRecargoExtemporaneo 12 1 = 1500 := by decide
example : porcentajeRecargoExtemporaneo 12 15 = 1500 := by decide
example : porcentajeRecargoExtemporaneo 13 = 1500 := by decide
example : porcentajeRecargoExtemporaneo 30 = 1500 := by decide
example : porcentajeRecargoExtemporaneo 12 0 { quinceDesdeDoceMesesCompletos := true } = 1500 := by decide
example : porcentajeRecargoExtemporaneo 12 1 { quinceDesdeDoceMesesCompletos := true } = 1500 := by decide
example : porcentajeRecargoExtemporaneo 11 0 { quinceDesdeDoceMesesCompletos := true } = 1200 := by decide

/-- [LGT 27.2, párrafo 3.º] En el día exacto del aniversario de los doce meses el recargo depende de la
lectura del precepto: el 13 % del sistema creciente o el 15 % de los retrasos que ya han transcurrido
doce meses. -/
theorem en_el_aniversario_el_recargo_depende_del_criterio (c : Criterios) :
    porcentajeRecargoExtemporaneo 12 0 c =
      (if c.quinceDesdeDoceMesesCompletos then 1500 else 1300) := by
  unfold porcentajeRecargoExtemporaneo
  cases c with
  | mk quince sustitucion plazoDeLaDevolucion =>
    cases quince <;> rfl

/-- [LGT 27.2, párrafo 3.º] El salto al 15 por ciento se produce al día siguiente de cumplirse los doce
meses: con doce meses completos y un solo día más ya procede, con cualquiera de las dos lecturas. -/
theorem un_dia_mas_alla_de_los_doce_meses_lleva_al_quince (dias : Nat) (h : 0 < dias) (c : Criterios) :
    porcentajeRecargoExtemporaneo 12 dias c = 1500 := by
  unfold porcentajeRecargoExtemporaneo
  by_cases hu : mesesParaElQuince c ≤ 12
  · rw [ite_eq_left hu]
  · rw [ite_eq_right hu]
    rw [ite_eq_left (show 12 ≤ 12 ∧ 0 < dias from ⟨by omega, h⟩)]

/-- [LGT 27.2] Mientras no se alcanza el umbral, cada mes completo de retraso añade un punto. -/
theorem el_recargo_crece_un_punto_por_mes (m : Nat) (dias : Nat) (c : Criterios) (h : m < 12) :
    porcentajeRecargoExtemporaneo m dias c = 100 + 100 * m := by
  unfold porcentajeRecargoExtemporaneo
  rw [ite_eq_right (by unfold mesesParaElQuince; split <;> omega)]
  rw [ite_eq_right (by omega)]

/-- [LGT 27.2] Pasado el umbral de los doce meses el recargo es del 15 %, con cualquiera de las dos
lecturas. -/
theorem pasado_el_umbral_el_recargo_es_del_quince_por_ciento (m : Nat) (h : 13 ≤ m) (c : Criterios) :
    porcentajeRecargoExtemporaneo m 0 c = 1500 := by
  unfold porcentajeRecargoExtemporaneo
  rw [ite_eq_left (by unfold mesesParaElQuince; split <;> omega)]

/-- [LGT 27.1] Presentación de una autoliquidación o declaración fuera de plazo. -/
structure DeclaracionExtemporanea where
  /-- Meses completos de retraso respecto del término del plazo de presentación e ingreso. -/
  mesesCompletosDeRetraso : Nat := 0
  /-- Días que exceden de esos meses completos de retraso. -/
  diasAdicionalesSobreMeses : Nat := 0
  /-- Importe a ingresar resultante de la autoliquidación o de la liquidación. -/
  importeAIngresar : Centimos := 0
  /-- La presentación se efectúa después de un requerimiento previo de la Administración. -/
  requerimientoPrevio : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 27.1] El recargo por declaración extemporánea solo procede sin requerimiento previo. -/
def DeclaracionExtemporanea.SinRequerimientoPrevio (d : DeclaracionExtemporanea) : Prop :=
  d.requerimientoPrevio = false

instance (d : DeclaracionExtemporanea) : Decidable d.SinRequerimientoPrevio :=
  inferInstanceAs (Decidable (_ = false))

/-- [LGT 27.2] El recargo se calcula sobre el importe a ingresar resultante de las autoliquidaciones o
sobre el importe de la liquidación derivado de las declaraciones extemporáneas. -/
def importeRecargoExtemporaneo (d : DeclaracionExtemporanea) (c : Criterios := {}) : Centimos :=
  if d.requerimientoPrevio then 0
  else
    aplicarPB d.importeAIngresar
      (porcentajeRecargoExtemporaneo d.mesesCompletosDeRetraso d.diasAdicionalesSobreMeses c)

/-- [LGT 27.2] El recargo excluye las sanciones que hubieran podido exigirse, también pasados los doce
meses. -/
def DeclaracionExtemporanea.ExcluyeLasSanciones (_ : DeclaracionExtemporanea) : Prop := True

instance (d : DeclaracionExtemporanea) : Decidable d.ExcluyeLasSanciones :=
  inferInstanceAs (Decidable True)

/-- [LGT 27.2] El recargo excluye los intereses de demora devengados hasta la presentación únicamente
mientras no hayan transcurrido los doce meses posteriores al término del plazo. Los días con interés
empiezan al día siguiente del cumplimiento de los doce meses, de modo que el día exacto del aniversario
—el único en que las dos lecturas del recargo discrepan— no devenga ninguno. -/
def DeclaracionExtemporanea.ExcluyeLosIntereses (d : DeclaracionExtemporanea) : Prop :=
  d.mesesCompletosDeRetraso < 12 ∨
    (d.mesesCompletosDeRetraso = 12 ∧ d.diasAdicionalesSobreMeses = 0)

instance (d : DeclaracionExtemporanea) : Decidable d.ExcluyeLosIntereses :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LGT 27.2] Intereses de demora del párrafo 3.º: se devengan por el período transcurrido desde el día
siguiente al término de los doce meses posteriores a la finalización del plazo hasta la presentación, de
modo que a los doce meses completos solo les siguen los días que los exceden y, a partir de ahí, un mes
completo de los del recargo se cuenta con los días que fija `diasPorMesCompleto` (30 por defecto). -/
def DeclaracionExtemporanea.diasConInteresesDeDemora (d : DeclaracionExtemporanea)
    (diasPorMesCompleto : Nat := 30) : Nat :=
  if d.mesesCompletosDeRetraso < 12 then 0
  else if d.mesesCompletosDeRetraso = 12 then d.diasAdicionalesSobreMeses
  else diasPorMesCompleto * (d.mesesCompletosDeRetraso - 12) + d.diasAdicionalesSobreMeses

/-- [LGT 27.2] Interés de demora exigible por la presentación extemporánea: los días del párrafo 3.º
sobre el importe a ingresar, al tipo del art. 26.6. -/
def interesDeDemoraDeLaExtemporanea (d : DeclaracionExtemporanea) (tipo : Diezmilesimas)
    (diasPorMesCompleto : Nat := 30) : Centimos :=
  interesDevengado d.importeAIngresar tipo (d.diasConInteresesDeDemora diasPorMesCompleto)

/-- [LGT 27.2] Mientras no hayan transcurrido los doce meses no se devengan intereses de demora por la
presentación extemporánea. -/
theorem hasta_los_doce_meses_no_hay_intereses (d : DeclaracionExtemporanea)
    (h : d.mesesCompletosDeRetraso < 12) :
    d.ExcluyeLosIntereses ∧ d.diasConInteresesDeDemora = 0 := by
  refine ⟨Or.inl h, ?_⟩
  unfold DeclaracionExtemporanea.diasConInteresesDeDemora
  rw [ite_eq_left h]

/-- [LGT 27.2] El día exacto del aniversario de los doce meses tampoco devenga interés, porque el período
empieza al día siguiente. -/
theorem en_el_aniversario_aun_no_hay_intereses (d : DeclaracionExtemporanea)
    (h : d.mesesCompletosDeRetraso = 12) (hd : d.diasAdicionalesSobreMeses = 0) :
    d.ExcluyeLosIntereses ∧ d.diasConInteresesDeDemora = 0 := by
  refine ⟨Or.inr ⟨h, hd⟩, ?_⟩
  unfold DeclaracionExtemporanea.diasConInteresesDeDemora
  rw [ite_eq_right (by omega), ite_eq_left h, hd]

/-- [LGT 27.2, párrafo 3.º] Con doce meses completos y días adicionales ya no se excluyen los intereses y
el interés se devenga exactamente por esos días. -/
theorem un_dia_mas_alla_de_los_doce_meses_devenga_interes (d : DeclaracionExtemporanea)
    (h : d.mesesCompletosDeRetraso = 12) (hd : 0 < d.diasAdicionalesSobreMeses) :
    ¬ d.ExcluyeLosIntereses ∧ d.diasConInteresesDeDemora = d.diasAdicionalesSobreMeses := by
  refine ⟨?_, ?_⟩
  · unfold DeclaracionExtemporanea.ExcluyeLosIntereses
    omega
  · unfold DeclaracionExtemporanea.diasConInteresesDeDemora
    rw [ite_eq_right (by omega), ite_eq_left h]

/-- [LGT 27.2, párrafo 3.º] Pasados doce meses completos se exigen intereses de demora desde el día
siguiente al término de los doce meses y se mantiene la exclusión de las sanciones. -/
theorem pasado_el_mes_doce_se_exigen_intereses_y_no_hay_sancion (d : DeclaracionExtemporanea)
    (h : 12 < d.mesesCompletosDeRetraso) :
    ¬ d.ExcluyeLosIntereses ∧ d.ExcluyeLasSanciones ∧
      0 < d.diasConInteresesDeDemora := by
  refine ⟨?_, trivial, ?_⟩
  · unfold DeclaracionExtemporanea.ExcluyeLosIntereses
    omega
  · unfold DeclaracionExtemporanea.diasConInteresesDeDemora
    rw [ite_eq_right (by omega), ite_eq_right (by omega)]
    omega

theorem con_requerimiento_previo_no_hay_recargo (d : DeclaracionExtemporanea)
    (h : d.requerimientoPrevio = true) : importeRecargoExtemporaneo d = 0 := by
  unfold importeRecargoExtemporaneo
  rw [ite_eq_left h]

example : porcentajeRecargoExtemporaneo 1 = 200 := by decide
example : importeRecargoExtemporaneo { mesesCompletosDeRetraso := 1, importeAIngresar := euros 1000 } =
    euros 20 := by decide
example : importeRecargoExtemporaneo
    { mesesCompletosDeRetraso := 1, importeAIngresar := euros 1000, requerimientoPrevio := true } = 0 := by
  decide
example : importeRecargoExtemporaneo { mesesCompletosDeRetraso := 13, importeAIngresar := euros 1000 } =
    euros 150 := by decide
example : importeRecargoExtemporaneo { mesesCompletosDeRetraso := 12, importeAIngresar := euros 1000 } =
    euros 130 := by decide
example : importeRecargoExtemporaneo { mesesCompletosDeRetraso := 11, importeAIngresar := euros 1000 } =
    euros 120 := by decide
example : importeRecargoExtemporaneo { mesesCompletosDeRetraso := 0, importeAIngresar := euros 1000 } =
    euros 10 := by decide
example : importeRecargoExtemporaneo
    { mesesCompletosDeRetraso := 12, importeAIngresar := euros 1000, requerimientoPrevio := true } = 0 := by
  decide
example : porcentajeRecargoExtemporaneo 60 = 1500 := by decide
example : importeRecargoExtemporaneo { mesesCompletosDeRetraso := 60, importeAIngresar := euros 1000 } =
    euros 150 := by decide
example : importeRecargoExtemporaneo
    { mesesCompletosDeRetraso := 12, diasAdicionalesSobreMeses := 0, importeAIngresar := euros 10000 } =
    euros 1300 := by decide
example : importeRecargoExtemporaneo
    { mesesCompletosDeRetraso := 12, diasAdicionalesSobreMeses := 1, importeAIngresar := euros 10000 } =
    euros 1500 := by decide
example : importeRecargoExtemporaneo
    { mesesCompletosDeRetraso := 12, diasAdicionalesSobreMeses := 15, importeAIngresar := euros 10000 } =
    euros 1500 := by decide
example : importeRecargoExtemporaneo
    { mesesCompletosDeRetraso := 13, diasAdicionalesSobreMeses := 0, importeAIngresar := euros 10000 } =
    euros 1500 := by decide
example : importeRecargoExtemporaneo
    { mesesCompletosDeRetraso := 12, diasAdicionalesSobreMeses := 1, importeAIngresar := euros 10000 }
    { quinceDesdeDoceMesesCompletos := true } = euros 1500 := by decide
example : (DeclaracionExtemporanea.mk 11 20 1000000 false).diasConInteresesDeDemora = 0 := by decide
example : (DeclaracionExtemporanea.mk 12 0 1000000 false).diasConInteresesDeDemora = 0 := by decide
example : (DeclaracionExtemporanea.mk 12 1 1000000 false).diasConInteresesDeDemora = 1 := by decide
example : (DeclaracionExtemporanea.mk 12 15 1000000 false).diasConInteresesDeDemora = 15 := by decide
example : (DeclaracionExtemporanea.mk 13 0 1000000 false).diasConInteresesDeDemora = 30 := by decide
example : (DeclaracionExtemporanea.mk 13 0 1000000 false).diasConInteresesDeDemora 31 = 31 := by decide
example : (DeclaracionExtemporanea.mk 13 5 1000000 false).diasConInteresesDeDemora = 35 := by decide
example : (DeclaracionExtemporanea.mk 12 0 1000000 false).ExcluyeLosIntereses := by decide
example : ¬ (DeclaracionExtemporanea.mk 12 1 1000000 false).ExcluyeLosIntereses := by decide
example : (DeclaracionExtemporanea.mk 11 20 1000000 false).ExcluyeLosIntereses := by decide
example : ¬ (DeclaracionExtemporanea.mk 13 0 1000000 false).ExcluyeLosIntereses := by decide
example : interesDeDemoraDeLaExtemporanea (DeclaracionExtemporanea.mk 12 0 1000000 false) 40625 = 0 := by
  decide
example : interesDeDemoraDeLaExtemporanea (DeclaracionExtemporanea.mk 12 1 1000000 false) 40625 = 111 := by
  decide

/-! ### 27.2, párrafo 4.º Liquidaciones derivadas de declaraciones extemporáneas -/

/-- [LGT 27.2, párrafo 4.º] Liquidación derivada de una declaración presentada fuera de plazo sin
requerimiento previo. -/
structure LiquidacionDerivadaDeDeclaracion where
  /-- Meses transcurridos desde la presentación de la declaración hasta la finalización del plazo de pago en
  período voluntario correspondiente a la liquidación que se practique. -/
  mesesDesdeLaPresentacionHastaElFinDelPlazoVoluntario : Nat := 0
  /-- La declaración se presentó fuera de plazo y sin requerimiento previo. -/
  presentadaFueraDePlazoSinRequerimiento : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 27.2, párrafo 4.º] En esas liquidaciones no se exigen intereses de demora por el tiempo transcurrido
desde la presentación de la declaración hasta la finalización del plazo de pago en período voluntario. -/
def LiquidacionDerivadaDeDeclaracion.mesesConInteres (l : LiquidacionDerivadaDeDeclaracion) : Nat :=
  if l.presentadaFueraDePlazoSinRequerimiento then 0
  else l.mesesDesdeLaPresentacionHastaElFinDelPlazoVoluntario

/-- [LGT 27.2, párrafo 4.º] La exclusión del interés no alcanza a los recargos e intereses que corresponda
exigir por la presentación extemporánea. -/
def LiquidacionDerivadaDeDeclaracion.excluyeElRecargoDeLaExtemporanea
    (_ : LiquidacionDerivadaDeDeclaracion) : Bool := false

theorem la_liquidacion_derivada_no_devenga_interes_por_el_plazo_voluntario
    (l : LiquidacionDerivadaDeDeclaracion) (h : l.presentadaFueraDePlazoSinRequerimiento = true) :
    l.mesesConInteres = 0 := by
  unfold LiquidacionDerivadaDeDeclaracion.mesesConInteres
  rw [ite_eq_left h]

theorem la_exclusion_del_parrafo_cuarto_no_alcanza_al_recargo (l : LiquidacionDerivadaDeDeclaracion) :
    l.excluyeElRecargoDeLaExtemporanea = false := rfl

example : (LiquidacionDerivadaDeDeclaracion.mk 5 true).mesesConInteres = 0 := by decide
example : (LiquidacionDerivadaDeDeclaracion.mk 5 false).mesesConInteres = 5 := by decide

/-! ### 27.2, párrafo 5.º Regularización de otros períodos tras una regularización administrativa -/

/-- [LGT 27.2, párrafo 5.º] Regularización voluntaria de otros períodos del mismo concepto impositivo
con hechos o circunstancias idénticos a los regularizados por la Administración. -/
structure RegularizacionTrasRegularizacion where
  /-- Meses transcurridos desde el día siguiente a la notificación de la liquidación. -/
  mesesDesdeLaNotificacion : Nat := 0
  /-- La declaración se refiere a otros períodos del mismo concepto impositivo con hechos o
  circunstancias idénticos a los regularizados por la Administración. -/
  mismosHechosYConceptoImpositivo : Bool := false
  /-- Se produce el completo reconocimiento y pago de las cantidades resultantes en los términos del
  art. 27.5. -/
  completoReconocimientoYPago : Bool := false
  /-- Se presenta solicitud de rectificación de la declaración o se interpone recurso o reclamación
  contra la liquidación dictada por la Administración. -/
  solicitaRectificacionOInterponeRecurso : Bool := false
  /-- De la regularización efectuada por la Administración deriva la imposición de una sanción. -/
  derivaSancionDeLaRegularizacionAdministrativa : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 27.2.a] La declaración o autoliquidación se presenta en el plazo de seis meses a contar desde el
día siguiente a aquel en que la liquidación se notifique o se entienda notificada. -/
def RegularizacionTrasRegularizacion.EnPlazoDeSeisMeses (r : RegularizacionTrasRegularizacion) : Prop :=
  r.mesesDesdeLaNotificacion ≤ 6

instance (r : RegularizacionTrasRegularizacion) : Decidable r.EnPlazoDeSeisMeses :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [LGT 27.2, párrafo 5.º] No se exigen los recargos del apartado 2 cuando concurren las cuatro
circunstancias del párrafo. -/
def RegularizacionTrasRegularizacion.EximeDelRecargo (r : RegularizacionTrasRegularizacion) : Prop :=
  r.mismosHechosYConceptoImpositivo = true ∧ r.EnPlazoDeSeisMeses ∧
    r.completoReconocimientoYPago = true ∧ r.solicitaRectificacionOInterponeRecurso = false ∧
      r.derivaSancionDeLaRegularizacionAdministrativa = false

instance (r : RegularizacionTrasRegularizacion) : Decidable r.EximeDelRecargo := by
  unfold RegularizacionTrasRegularizacion.EximeDelRecargo
  infer_instance

example : (RegularizacionTrasRegularizacion.mk 6 true true false false).EximeDelRecargo := by decide
example : ¬ (RegularizacionTrasRegularizacion.mk 7 true true false false).EximeDelRecargo := by decide
example : ¬ (RegularizacionTrasRegularizacion.mk 0 false true false false).EximeDelRecargo := by decide
example : ¬ (RegularizacionTrasRegularizacion.mk 0 true false false false).EximeDelRecargo := by decide
example : ¬ (RegularizacionTrasRegularizacion.mk 0 true true true false).EximeDelRecargo := by decide
example : ¬ (RegularizacionTrasRegularizacion.mk 0 true true false true).EximeDelRecargo := by decide

/-- [LGT 27.2.a] El plazo de seis meses es necesario: presentada la declaración al séptimo mes, el
recargo se exige. -/
theorem el_plazo_de_seis_meses_es_necesario (r : RegularizacionTrasRegularizacion)
    (h : 6 < r.mesesDesdeLaNotificacion) : ¬ r.EximeDelRecargo := by
  intro hx
  have h1 : r.mesesDesdeLaNotificacion ≤ 6 := hx.2.1
  omega

/-- [LGT 27.2, párrafo 5.º] La sanción derivada de la regularización administrativa impide la exención
del recargo. -/
theorem la_sancion_derivada_impide_la_exencion (r : RegularizacionTrasRegularizacion)
    (h : r.derivaSancionDeLaRegularizacionAdministrativa = true) : ¬ r.EximeDelRecargo := by
  intro hx
  have h1 : r.derivaSancionDeLaRegularizacionAdministrativa = false := hx.2.2.2.2
  rw [h] at h1
  exact absurd h1 (by decide)

/-- [LGT 27.2, párrafo 5.º] El recurso o la solicitud de rectificación impide la exención del recargo. -/
theorem el_recurso_o_la_rectificacion_impide_la_exencion (r : RegularizacionTrasRegularizacion)
    (h : r.solicitaRectificacionOInterponeRecurso = true) : ¬ r.EximeDelRecargo := by
  intro hx
  have h1 : r.solicitaRectificacionOInterponeRecurso = false := hx.2.2.2.1
  rw [h] at h1
  exact absurd h1 (by decide)

/-- [LGT 27.2, párrafo 5.º] Importe del recargo cuando ya hubo una regularización administrativa de los
mismos hechos y circunstancias: el párrafo 5.º lo deja en cero si concurren las cuatro circunstancias. -/
def importeRecargoTrasRegularizacion (d : DeclaracionExtemporanea)
    (r : RegularizacionTrasRegularizacion) (c : Criterios := {}) : Centimos :=
  if r.EximeDelRecargo then 0 else importeRecargoExtemporaneo d c

theorem la_exclusion_del_parrafo_quinto_deja_el_recargo_en_cero (d : DeclaracionExtemporanea)
    (r : RegularizacionTrasRegularizacion) (h : r.EximeDelRecargo) (c : Criterios) :
    importeRecargoTrasRegularizacion d r c = 0 := by
  unfold importeRecargoTrasRegularizacion
  rw [ite_eq_left h]

/-- [LGT 27.2, párrafo 7.º] La regularización voluntaria de otros períodos no impide el inicio de un
procedimiento de comprobación o investigación en relación con las obligaciones regularizadas mediante las
declaraciones o autoliquidaciones a que se refiere el párrafo 5.º. -/
def permiteIniciarComprobacion (_ : RegularizacionTrasRegularizacion) : Bool := true

theorem la_regularizacion_voluntaria_no_impide_la_comprobacion (r : RegularizacionTrasRegularizacion) :
    permiteIniciarComprobacion r = true := rfl

theorem incumplida_una_circunstancia_se_exige_el_recargo (d : DeclaracionExtemporanea)
    (r : RegularizacionTrasRegularizacion) (h : ¬ r.EximeDelRecargo) (c : Criterios) :
    importeRecargoTrasRegularizacion d r c = importeRecargoExtemporaneo d c := by
  unfold importeRecargoTrasRegularizacion
  rw [ite_eq_right h]

/-! ### 27.3 Acumulación con los recargos del período ejecutivo -/

/-- [LGT 27.3] Presentación extemporánea en la que no se ingresa ni se solicita aplazamiento,
fraccionamiento o compensación. -/
structure ExtemporaneaSinIngreso where
  /-- Se efectúa el ingreso al tiempo de la presentación de la autoliquidación extemporánea. -/
  ingresoAlPresentar : Bool := true
  /-- Se presenta solicitud de aplazamiento, fraccionamiento o compensación al tiempo de la presentación. -/
  solicitudDeAplazamientoFraccionamientoOCompensacion : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 27.3] Sin ingreso ni solicitud, la liquidación por recargos e intereses de la extemporánea no
impide exigir los recargos e intereses del período ejecutivo sobre el importe de la autoliquidación. -/
def ExtemporaneaSinIngreso.ExigeTambienLosRecargosDelPeriodoEjecutivo
    (e : ExtemporaneaSinIngreso) : Prop :=
  e.ingresoAlPresentar = false ∧ e.solicitudDeAplazamientoFraccionamientoOCompensacion = false

instance (e : ExtemporaneaSinIngreso) : Decidable e.ExigeTambienLosRecargosDelPeriodoEjecutivo :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 27.3] Total exigido: el recargo de la extemporánea más, en su caso, los recargos del período
ejecutivo sobre el importe de la autoliquidación. -/
def totalConRecargosDelPeriodoEjecutivo (e : ExtemporaneaSinIngreso) (extemporanea periodoEjecutivo :
    Centimos) : Centimos :=
  if e.ExigeTambienLosRecargosDelPeriodoEjecutivo then extemporanea + periodoEjecutivo else extemporanea

theorem la_acumulacion_no_descuenta_el_recargo_extemporaneo (e : ExtemporaneaSinIngreso)
    (a b : Centimos) : a ≤ totalConRecargosDelPeriodoEjecutivo e a b := by
  unfold totalConRecargosDelPeriodoEjecutivo
  split
  · exact Nat.le_add_right a b
  · exact Nat.le_refl a

theorem sin_ingreso_ni_solicitud_se_acumulan_los_dos_recargos (e : ExtemporaneaSinIngreso)
    (h1 : e.ingresoAlPresentar = false)
    (h2 : e.solicitudDeAplazamientoFraccionamientoOCompensacion = false) (a b : Centimos) :
    totalConRecargosDelPeriodoEjecutivo e a b = a + b := by
  unfold totalConRecargosDelPeriodoEjecutivo
  rw [ite_eq_left ⟨h1, h2⟩]

example : totalConRecargosDelPeriodoEjecutivo ⟨false, false⟩ (euros 100) (euros 20) = euros 120 := by
  decide
example : totalConRecargosDelPeriodoEjecutivo ⟨true, false⟩ (euros 100) (euros 20) = euros 100 := by
  decide
example : totalConRecargosDelPeriodoEjecutivo ⟨false, true⟩ (euros 100) (euros 20) = euros 100 := by
  decide

/-! ### 27.4 Identificación del período impositivo -/

/-- [LGT 27.4] Requisitos de la autoliquidación extemporánea para que sea aplicable el artículo. -/
structure AutoliquidacionExtemporanea where
  /-- Identifica expresamente el período impositivo de liquidación al que se refiere. -/
  identificaElPeriodoImpositivo : Bool := false
  /-- Contiene únicamente los datos relativos a dicho período. -/
  contieneSoloDatosDeEsePeriodo : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 27.4] El artículo solo es aplicable si la autoliquidación identifica el período impositivo y
contiene únicamente sus datos. -/
def AutoliquidacionExtemporanea.AplicableElArticulo27 (a : AutoliquidacionExtemporanea) : Prop :=
  a.identificaElPeriodoImpositivo = true ∧ a.contieneSoloDatosDeEsePeriodo = true

instance (a : AutoliquidacionExtemporanea) : Decidable a.AplicableElArticulo27 :=
  inferInstanceAs (Decidable (_ ∧ _))

example : (AutoliquidacionExtemporanea.mk true true).AplicableElArticulo27 := by decide
example : ¬ (AutoliquidacionExtemporanea.mk true false).AplicableElArticulo27 := by decide
example : ¬ (AutoliquidacionExtemporanea.mk false true).AplicableElArticulo27 := by decide
example : ¬ (AutoliquidacionExtemporanea.mk false false).AplicableElArticulo27 := by decide

/-- [LGT 27.4] Una autoliquidación que mezcla períodos no puede acogerse al artículo, aunque identifique
el período al que dice referirse. -/
theorem la_autoliquidacion_con_datos_de_otro_periodo_no_es_aplicable
    (a : AutoliquidacionExtemporanea) (h : a.contieneSoloDatosDeEsePeriodo = false) :
    ¬ a.AplicableElArticulo27 := by
  intro hx
  have h1 : a.contieneSoloDatosDeEsePeriodo = true := hx.2
  rw [h] at h1
  exact absurd h1 (by decide)

/-! ### 27.5 Reducción del 25 por ciento -/

/-- [LGT 27.5] Garantías que el precepto admite para el aplazamiento o fraccionamiento cuya observancia
mantiene la reducción: aval o certificado de seguro de caución. La dispensa de garantía del art. 82.2,
que deja la deuda sin aval ni seguro de caución, no está entre ellas.
Interpretación: el precepto dice «aval» sin precisar la clase, así que se admite el aval de cualquier
entidad y, en particular, el de sociedad de garantía recíproca, que es el que el art. 26.6 y el art.
82.1 mencionan junto al de entidad de crédito.
Caso: un aplazamiento concedido con aval de sociedad de garantía recíproca mantiene la reducción y uno
con dispensa de garantía, sin aval ni seguro de caución, la pierde.
Fuente: art. 27.5 LGT (BOE-A-2003-23186) y art. 82.1 y 82.2 LGT (BOE-A-2003-23186). -/
def GarantiaDeuda.admiteLaReduccionDel27_5 : GarantiaDeuda → Bool
  | .avalSolidarioDeEntidadDeCredito | .avalDeSociedadDeGarantiaReciproca
  | .certificadoDeSeguroDeCaucion => true
  | .otraGarantia => false

/-- [LGT 27.5] Requisitos del ingreso que reduce el recargo en el 25 por ciento. -/
structure IngresoReduccion25 where
  /-- Se ingresa el importe restante del recargo en el plazo del art. 62.2 abierto con la notificación
  de la liquidación del recargo. -/
  ingresoDelRecargoEnElPlazoDel62_2 : Bool := false
  /-- Se ingresa la deuda resultante de la autoliquidación al tiempo de su presentación o, la derivada
  de la declaración, en el plazo del art. 62.2. -/
  ingresoDeLaDeudaAlPresentarOEnElPlazoDel62_2 : Bool := false
  /-- Se ingresa en los plazos del acuerdo de aplazamiento o fraccionamiento de la deuda. -/
  ingresoEnLosPlazosDelAplazamiento : Bool := false
  /-- Garantía con la que se concedió el aplazamiento o fraccionamiento: solo el aval o el certificado
  de seguro de caución mantienen la reducción, no la dispensa del art. 82.2.
  Caso: con el recargo de 1.000 euros ingresado en el plazo del art. 62.2 y la deuda de 10.000 euros
  aplazada con dispensa de garantía, se exigen los 1.000 euros íntegros del recargo y no 750.
  Fuente: art. 27.5 LGT (BOE-A-2003-23186), que exige «garantía de aval o certificado de seguro de
  caución», y art. 82.2 LGT (BOE-A-2003-23186), que permite dispensar la constitución de garantías. -/
  garantiaDelAplazamiento : GarantiaDeuda := .otraGarantia
  /-- El obligado solicitó el aplazamiento o fraccionamiento al tiempo de presentar la autoliquidación
  extemporánea o antes de la finalización del plazo del art. 62.2 abierto con la notificación de la
  liquidación resultante de la declaración extemporánea.
  Caso: un aplazamiento con aval solicitado dos días después de presentar la autoliquidación
  extemporánea ya está en plazo si aún no había vencido el del art. 62.2; solicitado tras ese
  vencimiento, hace perder la reducción.
  Fuente: art. 27.5 LGT (BOE-A-2003-23186), que exige que el aplazamiento se hubiera «solicitado al
  tiempo de presentar la autoliquidación extemporánea o con anterioridad a la finalización del plazo
  del apartado 2 del artículo 62», y art. 62.2 LGT (BOE-A-2003-23186). -/
  solicitudDelAplazamientoEnPlazo : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 27.5] Procede la reducción con el ingreso total del recargo en el plazo del art. 62.2 y el de la
deuda al presentar, en ese mismo plazo o en los del aplazamiento con aval o certificado de seguro de
caución solicitado en plazo. -/
def IngresoReduccion25.ProcedeLaReduccion (r : IngresoReduccion25) : Prop :=
  r.ingresoDelRecargoEnElPlazoDel62_2 = true ∧
    (r.ingresoDeLaDeudaAlPresentarOEnElPlazoDel62_2 = true ∨
      (r.ingresoEnLosPlazosDelAplazamiento = true ∧
        r.garantiaDelAplazamiento.admiteLaReduccionDel27_5 = true ∧
          r.solicitudDelAplazamientoEnPlazo = true))

instance (r : IngresoReduccion25) : Decidable r.ProcedeLaReduccion :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 27.5] La reducción es del 25 por ciento del importe de los recargos del apartado 2. -/
def reduccion25 (importe : Centimos) : Centimos := aplicarPB importe 2500

/-- [LGT 27.5] Importe del recargo tras la reducción, si procede. -/
def importeRecargoConReduccion (d : DeclaracionExtemporanea) (r : IngresoReduccion25)
    (c : Criterios := {}) : Centimos :=
  if r.ProcedeLaReduccion then
    importeRecargoExtemporaneo d c - reduccion25 (importeRecargoExtemporaneo d c)
  else importeRecargoExtemporaneo d c

/-- [LGT 27.5, párrafo 2.º] La reducción practicada se exige, sin más requisito que la notificación al
interesado, cuando no se realizan los ingresos en los plazos previstos. -/
def reduccionAExigir (ingresosEnLosPlazosPrevistos : Bool) (importe : Centimos) : Centimos :=
  if ingresosEnLosPlazosPrevistos then 0 else reduccion25 importe

theorem la_reduccion_es_del_veinticinco_por_ciento : reduccion25 (euros 1000) = euros 250 := by decide

theorem la_reduccion_no_supera_el_importe_del_recargo (importe : Centimos) :
    reduccion25 importe ≤ importe :=
  aplicarPB_le_self importe 2500 (by decide)

theorem con_ingreso_completo_en_plazo_el_recargo_se_reduce (d : DeclaracionExtemporanea)
    (r : IngresoReduccion25) (h : r.ProcedeLaReduccion) (c : Criterios) :
    importeRecargoConReduccion d r c =
      importeRecargoExtemporaneo d c - reduccion25 (importeRecargoExtemporaneo d c) := by
  unfold importeRecargoConReduccion
  rw [ite_eq_left h]

theorem sin_ingreso_del_recargo_en_plazo_no_hay_reduccion (d : DeclaracionExtemporanea)
    (r : IngresoReduccion25) (h : r.ingresoDelRecargoEnElPlazoDel62_2 = false) (c : Criterios) :
    importeRecargoConReduccion d r c = importeRecargoExtemporaneo d c := by
  unfold importeRecargoConReduccion
  rw [ite_eq_right]
  intro hx
  have h1 : r.ingresoDelRecargoEnElPlazoDel62_2 = true := hx.1
  rw [h] at h1
  exact absurd h1 (by decide)

theorem la_reduccion_practicada_se_exige_si_no_se_ingresa_en_plazo (importe : Centimos) :
    reduccionAExigir false importe = reduccion25 importe ∧ reduccionAExigir true importe = 0 := by
  constructor <;> rfl

/-- [LGT 27.5] La dispensa de garantía del art. 82.2 hace perder la reducción: sin aval ni certificado
de seguro de caución no hay aplazamiento que mantenga el 25 por ciento, de modo que el ingreso tiene
que ser el de la deuda al presentar o en el plazo del art. 62.2. -/
theorem la_dispensa_de_garantia_hace_perder_la_reduccion (r : IngresoReduccion25)
    (h : r.garantiaDelAplazamiento.admiteLaReduccionDel27_5 = false)
    (hd : r.ingresoDeLaDeudaAlPresentarOEnElPlazoDel62_2 = false) : ¬ r.ProcedeLaReduccion := by
  intro hx
  rcases hx.2 with hpago | ⟨_, hgarantia, _⟩
  · rw [hd] at hpago
    exact absurd hpago (by decide)
  · rw [h] at hgarantia
    exact absurd hgarantia (by decide)

/-- [LGT 27.5] El aplazamiento solicitado fuera del plazo del art. 62.2 hace perder la reducción, de modo
que el ingreso tiene que ser el de la deuda al presentar o en ese plazo. -/
theorem la_solicitud_fuera_de_plazo_hace_perder_la_reduccion (r : IngresoReduccion25)
    (h : r.solicitudDelAplazamientoEnPlazo = false)
    (hd : r.ingresoDeLaDeudaAlPresentarOEnElPlazoDel62_2 = false) : ¬ r.ProcedeLaReduccion := by
  intro hx
  rcases hx.2 with hpago | ⟨_, _, hsolicitud⟩
  · rw [hd] at hpago
    exact absurd hpago (by decide)
  · rw [h] at hsolicitud
    exact absurd hsolicitud (by decide)

example : reduccion25 (euros 1000) = euros 250 := by decide
example : importeRecargoConReduccion
    { mesesCompletosDeRetraso := 13, importeAIngresar := euros 1000 }
    { ingresoDelRecargoEnElPlazoDel62_2 := true,
      ingresoDeLaDeudaAlPresentarOEnElPlazoDel62_2 := true } = 11250 := by
  decide
example : importeRecargoConReduccion
    { mesesCompletosDeRetraso := 13, importeAIngresar := euros 1000 }
    { ingresoDelRecargoEnElPlazoDel62_2 := false,
      ingresoDeLaDeudaAlPresentarOEnElPlazoDel62_2 := true } = euros 150 := by
  decide
example : ¬ ({ ingresoDelRecargoEnElPlazoDel62_2 := true } : IngresoReduccion25).ProcedeLaReduccion := by
  decide
example : IngresoReduccion25.ProcedeLaReduccion
    { ingresoDelRecargoEnElPlazoDel62_2 := true,
      ingresoEnLosPlazosDelAplazamiento := true,
      garantiaDelAplazamiento := GarantiaDeuda.avalSolidarioDeEntidadDeCredito,
      solicitudDelAplazamientoEnPlazo := true } := by
  decide
example : ¬ IngresoReduccion25.ProcedeLaReduccion
    { ingresoDelRecargoEnElPlazoDel62_2 := true,
      ingresoEnLosPlazosDelAplazamiento := true,
      garantiaDelAplazamiento := GarantiaDeuda.otraGarantia,
      solicitudDelAplazamientoEnPlazo := true } := by
  decide
example : ¬ IngresoReduccion25.ProcedeLaReduccion
    { ingresoDelRecargoEnElPlazoDel62_2 := true,
      ingresoEnLosPlazosDelAplazamiento := true,
      garantiaDelAplazamiento := GarantiaDeuda.certificadoDeSeguroDeCaucion,
      solicitudDelAplazamientoEnPlazo := false } := by
  decide
example : IngresoReduccion25.ProcedeLaReduccion
    { ingresoDelRecargoEnElPlazoDel62_2 := true,
      ingresoEnLosPlazosDelAplazamiento := true,
      garantiaDelAplazamiento := GarantiaDeuda.certificadoDeSeguroDeCaucion,
      solicitudDelAplazamientoEnPlazo := true } := by
  decide
example : (GarantiaDeuda.admiteLaReduccionDel27_5 .avalDeSociedadDeGarantiaReciproca) = true := by decide
example : (GarantiaDeuda.admiteLaReduccionDel27_5 .otraGarantia) = false := by decide
example : importeRecargoConReduccion
    { mesesCompletosDeRetraso := 13, importeAIngresar := euros 1000 }
    { ingresoDelRecargoEnElPlazoDel62_2 := true,
      ingresoEnLosPlazosDelAplazamiento := true,
      garantiaDelAplazamiento := GarantiaDeuda.otraGarantia,
      solicitudDelAplazamientoEnPlazo := true } = euros 150 := by
  decide
example : importeRecargoConReduccion
    { mesesCompletosDeRetraso := 13, importeAIngresar := euros 1000 }
    { ingresoDelRecargoEnElPlazoDel62_2 := true,
      ingresoEnLosPlazosDelAplazamiento := true,
      garantiaDelAplazamiento := GarantiaDeuda.avalSolidarioDeEntidadDeCredito,
      solicitudDelAplazamientoEnPlazo := true } = 11250 := by
  decide

/-! ## 7. Recargos del período ejecutivo (art. 28) -/

/-- [LGT 28.1] Los tres tipos de recargo del período ejecutivo. -/
inductive RecargoDelPeriodoEjecutivo where
  | ejecutivo
  | apremioReducido
  | apremioOrdinario
  deriving Repr, DecidableEq

/-- [LGT 28.2] [LGT 28.3] [LGT 28.4] Porcentajes del 5, 10 y 20 por ciento. -/
def RecargoDelPeriodoEjecutivo.porcentaje : RecargoDelPeriodoEjecutivo → PuntosBasicos
  | .ejecutivo => 500
  | .apremioReducido => 1000
  | .apremioOrdinario => 2000

theorem los_porcentajes_son_los_del_precepto :
    RecargoDelPeriodoEjecutivo.ejecutivo.porcentaje = 500 ∧
      RecargoDelPeriodoEjecutivo.apremioReducido.porcentaje = 1000 ∧
        RecargoDelPeriodoEjecutivo.apremioOrdinario.porcentaje = 2000 :=
  ⟨rfl, rfl, rfl⟩

theorem el_porcentaje_no_supera_el_veinte_por_ciento (r : RecargoDelPeriodoEjecutivo) :
    r.porcentaje ≤ 2000 := by
  cases r <;> decide

/-- [LGT 28.1] Situación del pago de la deuda no ingresada en período voluntario. -/
structure SituacionDeRecaudacion where
  /-- Se satisface la totalidad de la deuda no ingresada antes de la notificación de la providencia de
  apremio. -/
  pagoAntesDeLaProvidenciaDeApremio : Bool := false
  /-- Se satisfacen la totalidad de la deuda no ingresada y el propio recargo antes de la finalización del
  plazo del art. 62.5 para las deudas apremiadas. -/
  pagoDentroDelPlazoDel62_5ConElRecargo : Bool := false
  /-- Deuda de titularidad de otros Estados o de entidades internacionales o supranacionales cuya
  actuación recaudatoria se realiza en el marco de la asistencia mutua. -/
  deudaDeOtroEstadoOEntidadInternacional : Bool := false
  /-- La normativa sobre asistencia mutua establece el devengo del recargo. -/
  laNormativaDeAsistenciaMutuaEstableceElRecargo : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 28.1] El inicio del período ejecutivo se rige por el art. 161 de la ley. -/
def preceptoQueRegulaElInicioDelPeriodoEjecutivo : String := "161"

/-- [LGT 28.1] Los recargos del período ejecutivo se devengan con el inicio de dicho período. -/
def SituacionDeRecaudacion.devengadosConElInicioDelPeriodoEjecutivo
    (_ : SituacionDeRecaudacion) : Bool := true

theorem los_recargos_del_periodo_ejecutivo_se_devengan_con_su_inicio
    (s : SituacionDeRecaudacion) : s.devengadosConElInicioDelPeriodoEjecutivo = true := rfl

theorem el_inicio_del_periodo_ejecutivo_es_el_del_articulo_161 :
    preceptoQueRegulaElInicioDelPeriodoEjecutivo = "161" := rfl

/-- [LGT 28.2] [LGT 28.3] [LGT 28.4] Recargo aplicable: el ejecutivo si se paga antes de la providencia de
apremio, el de apremio reducido si se paga en el plazo del art. 62.5 con el recargo y el ordinario cuando
no concurren las circunstancias de los apartados 2 y 3. -/
def SituacionDeRecaudacion.recargo (s : SituacionDeRecaudacion) : RecargoDelPeriodoEjecutivo :=
  if s.pagoAntesDeLaProvidenciaDeApremio then .ejecutivo
  else if s.pagoDentroDelPlazoDel62_5ConElRecargo then .apremioReducido
  else .apremioOrdinario

/-- [LGT 28.6] No se devengan los recargos en las deudas de titularidad de otros Estados o de entidades
internacionales o supranacionales, salvo que la normativa sobre asistencia mutua establezca otra cosa. -/
def SituacionDeRecaudacion.DevengaElRecargo (s : SituacionDeRecaudacion) : Prop :=
  s.deudaDeOtroEstadoOEntidadInternacional = false ∨
    s.laNormativaDeAsistenciaMutuaEstableceElRecargo = true

instance (s : SituacionDeRecaudacion) : Decidable s.DevengaElRecargo :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LGT 28.1] [LGT 28.2] [LGT 28.3] [LGT 28.4] Importe del recargo sobre la totalidad de la deuda no
ingresada en período voluntario. -/
def importeRecargoDelPeriodoEjecutivo (s : SituacionDeRecaudacion) (deudaNoIngresada : Centimos) :
    Centimos :=
  if s.DevengaElRecargo then aplicarPB deudaNoIngresada s.recargo.porcentaje else 0

theorem el_pago_antes_de_la_providencia_da_el_recargo_ejecutivo (s : SituacionDeRecaudacion)
    (h : s.pagoAntesDeLaProvidenciaDeApremio = true) : s.recargo = .ejecutivo := by
  unfold SituacionDeRecaudacion.recargo
  rw [ite_eq_left h]

theorem el_pago_en_el_plazo_del_62_5_da_el_recargo_de_apremio_reducido (s : SituacionDeRecaudacion)
    (h1 : s.pagoAntesDeLaProvidenciaDeApremio = false)
    (h2 : s.pagoDentroDelPlazoDel62_5ConElRecargo = true) : s.recargo = .apremioReducido := by
  unfold SituacionDeRecaudacion.recargo
  rw [h1, h2]
  rfl

theorem sin_las_circunstancias_de_los_apartados_2_y_3_el_recargo_es_el_ordinario
    (s : SituacionDeRecaudacion) (h1 : s.pagoAntesDeLaProvidenciaDeApremio = false)
    (h2 : s.pagoDentroDelPlazoDel62_5ConElRecargo = false) : s.recargo = .apremioOrdinario := by
  unfold SituacionDeRecaudacion.recargo
  rw [h1, h2]
  rfl

/-- [LGT 28.2] [LGT 28.3] El ejecutivo se aplica antes de la providencia y el reducido al pagar en el plazo
del art. 62.5: si se dan las dos circunstancias, prevalece el ejecutivo. -/
theorem el_recargo_ejecutivo_prevalece_sobre_el_reducido (s : SituacionDeRecaudacion)
    (h1 : s.pagoAntesDeLaProvidenciaDeApremio = true)
    (_h2 : s.pagoDentroDelPlazoDel62_5ConElRecargo = true) : s.recargo = .ejecutivo := by
  unfold SituacionDeRecaudacion.recargo
  rw [ite_eq_left h1]

/-- [LGT 28.1] Los tres recargos son incompatibles entre sí: por cada situación se aplica un único
porcentaje, de modo que el importe nunca supera el 20 por ciento de la deuda no ingresada. -/
theorem los_recargos_son_incompatibles (s : SituacionDeRecaudacion) (deudaNoIngresada : Centimos) :
    importeRecargoDelPeriodoEjecutivo s deudaNoIngresada ≤ aplicarPB deudaNoIngresada 2000 := by
  unfold importeRecargoDelPeriodoEjecutivo
  split
  · exact Nat.div_le_div_right
      (Nat.mul_le_mul_left deudaNoIngresada (el_porcentaje_no_supera_el_veinte_por_ciento s.recargo))
  · exact Nat.zero_le _

/-- [LGT 28.5] Solo el recargo de apremio ordinario es compatible con los intereses de demora. -/
def RecargoDelPeriodoEjecutivo.compatibleConInteresesDeDemora : RecargoDelPeriodoEjecutivo → Bool
  | .apremioOrdinario => true
  | .ejecutivo | .apremioReducido => false

theorem solo_el_apremio_ordinario_es_compatible_con_los_intereses (r : RecargoDelPeriodoEjecutivo) :
    r.compatibleConInteresesDeDemora = (r == .apremioOrdinario) := by
  cases r <;> rfl

theorem el_recargo_ejecutivo_no_devenga_intereses :
    RecargoDelPeriodoEjecutivo.ejecutivo.compatibleConInteresesDeDemora = false := rfl

theorem el_recargo_de_apremio_reducido_no_devenga_intereses :
    RecargoDelPeriodoEjecutivo.apremioReducido.compatibleConInteresesDeDemora = false := rfl

theorem el_apremio_ordinario_devenga_intereses :
    RecargoDelPeriodoEjecutivo.apremioOrdinario.compatibleConInteresesDeDemora = true := rfl

/-- [LGT 28.2] [LGT 28.5] El recargo ejecutivo excluye los intereses de demora devengados desde el inicio
del período ejecutivo. -/
theorem con_el_recargo_ejecutivo_no_se_exigen_intereses_del_periodo_ejecutivo
    (s : SituacionDeRecaudacion) (h : s.pagoAntesDeLaProvidenciaDeApremio = true) :
    s.recargo.compatibleConInteresesDeDemora = false := by
  rw [el_pago_antes_de_la_providencia_da_el_recargo_ejecutivo s h]
  rfl

theorem la_deuda_de_otro_estado_no_devenga_recargo (s : SituacionDeRecaudacion)
    (h1 : s.deudaDeOtroEstadoOEntidadInternacional = true)
    (h2 : s.laNormativaDeAsistenciaMutuaEstableceElRecargo = false) : ¬ s.DevengaElRecargo := by
  unfold SituacionDeRecaudacion.DevengaElRecargo
  rw [h1, h2]
  simp

theorem la_normativa_de_asistencia_mutua_puede_establecer_el_recargo (s : SituacionDeRecaudacion)
    (h : s.laNormativaDeAsistenciaMutuaEstableceElRecargo = true) : s.DevengaElRecargo :=
  Or.inr h

example : ({ pagoAntesDeLaProvidenciaDeApremio := true } :
    SituacionDeRecaudacion).recargo = .ejecutivo := by decide
example : ({ pagoDentroDelPlazoDel62_5ConElRecargo := true } :
    SituacionDeRecaudacion).recargo = .apremioReducido := by decide
example : ({ } : SituacionDeRecaudacion).recargo = .apremioOrdinario := by decide
example : importeRecargoDelPeriodoEjecutivo { pagoAntesDeLaProvidenciaDeApremio := true }
    (euros 1000) = euros 50 := by decide
example : importeRecargoDelPeriodoEjecutivo { pagoDentroDelPlazoDel62_5ConElRecargo := true }
    (euros 1000) = euros 100 := by decide
example : importeRecargoDelPeriodoEjecutivo { } (euros 1000) = euros 200 := by decide
example : importeRecargoDelPeriodoEjecutivo { deudaDeOtroEstadoOEntidadInternacional := true }
    (euros 1000) = 0 := by decide
example : importeRecargoDelPeriodoEjecutivo
    { deudaDeOtroEstadoOEntidadInternacional := true,
      laNormativaDeAsistenciaMutuaEstableceElRecargo := true } (euros 1000) = euros 200 := by decide

/-! ## 8. Obligaciones tributarias formales (arts. 29 y 29 bis) -/

/-- [LGT 29.2] Obligaciones tributarias formales que enumera el apartado 2. -/
inductive ObligacionFormal where
  | declaracionCensal
  | numeroDeIdentificacionFiscal
  | declaracionesAutoliquidacionesYComunicaciones
  | librosDeContabilidadYRegistros
  | facturasYDocumentosSustitutivos
  | aportarLibrosRegistrosYDocumentos
  | facilitarInspeccionesYComprobaciones
  | certificadoDeRetencionesEIngresosACuenta
  | obligacionesAduaneras
  | sistemasYProgramasInformaticos
  deriving Repr, DecidableEq

/-- [LGT 29.2] Letra del apartado 2 que recoge cada obligación formal. -/
def ObligacionFormal.letra : ObligacionFormal → String
  | .declaracionCensal => "a"
  | .numeroDeIdentificacionFiscal => "b"
  | .declaracionesAutoliquidacionesYComunicaciones => "c"
  | .librosDeContabilidadYRegistros => "d"
  | .facturasYDocumentosSustitutivos => "e"
  | .aportarLibrosRegistrosYDocumentos => "f"
  | .facilitarInspeccionesYComprobaciones => "g"
  | .certificadoDeRetencionesEIngresosACuenta => "h"
  | .obligacionesAduaneras => "i"
  | .sistemasYProgramasInformaticos => "j"

/-- [LGT 29.2] Las diez obligaciones del apartado 2, en el orden de sus letras. -/
def obligacionesFormalesDelApartado2 : List ObligacionFormal :=
  [.declaracionCensal, .numeroDeIdentificacionFiscal, .declaracionesAutoliquidacionesYComunicaciones,
   .librosDeContabilidadYRegistros, .facturasYDocumentosSustitutivos, .aportarLibrosRegistrosYDocumentos,
   .facilitarInspeccionesYComprobaciones, .certificadoDeRetencionesEIngresosACuenta, .obligacionesAduaneras,
   .sistemasYProgramasInformaticos]

/-- [LGT 29.2] Las letras del apartado 2 son las diez de la a) a la j). -/
theorem las_diez_letras_del_apartado_2 :
    obligacionesFormalesDelApartado2.map ObligacionFormal.letra =
      ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j"] := by
  decide

/-- [LGT 29.1] Las obligaciones formales no tienen carácter pecuniario. -/
def ObligacionFormal.esPecuniaria (_ : ObligacionFormal) : Bool := false

/-- [LGT 29.1] Se imponen a los obligados tributarios, deudores o no del tributo. -/
def ObligacionFormal.exigeSerDeudorDelTributo (_ : ObligacionFormal) : Bool := false

theorem las_obligaciones_formales_no_son_pecuniarias (o : ObligacionFormal) : o.esPecuniaria = false :=
  rfl

theorem las_obligaciones_formales_no_exigen_ser_deudor (o : ObligacionFormal) :
    o.exigeSerDeudorDelTributo = false := rfl

/-- [LGT 29.3] Aspectos que puede regular el desarrollo reglamentario de las obligaciones formales. -/
inductive AspectoReglamentario where
  | circunstanciasDelCumplimiento
  | aportacionPeriodicaYTelematicaDeLosLibrosRegistro
  | nuevaObligacionFormal
  deriving Repr, DecidableEq

/-- [LGT 29.3] El reglamento puede regular las circunstancias del cumplimiento y los casos de aportación
periódica y telemática de los libros registro, pero no crear obligaciones formales nuevas: solo la ley
puede establecerlas («además de las restantes que puedan legalmente establecerse», art. 29.2).

Interpretación: se lee la habilitación como desarrollo de las obligaciones ya legalmente establecidas y no
como una remisión en blanco, porque el apartado 3 empieza «en desarrollo de lo dispuesto en este artículo».
Caso: el reglamento que exige llevar los libros registro por vía telemática con periodicidad mensual es
conforme; el que crea una obligación de informar sobre un dato nuevo, no.
Fuente: art. 29.2 LGT, párrafo primero («Además de las restantes que puedan legalmente establecerse»), y
art. 29.3 LGT (BOE-A-2003-23186), en la redacción del art. Único.4 de la Ley 34/2015 (BOE-A-2015-10143). -/
def elReglamentoPuedeFijar : AspectoReglamentario → Bool
  | .circunstanciasDelCumplimiento => true
  | .aportacionPeriodicaYTelematicaDeLosLibrosRegistro => true
  | .nuevaObligacionFormal => false

theorem el_reglamento_desarrolla_pero_no_crea_obligaciones_formales :
    elReglamentoPuedeFijar .circunstanciasDelCumplimiento = true ∧
      elReglamentoPuedeFijar .aportacionPeriodicaYTelematicaDeLosLibrosRegistro = true ∧
        elReglamentoPuedeFijar .nuevaObligacionFormal = false :=
  ⟨rfl, rfl, rfl⟩

/-- [LGT 29 bis] Obligaciones tributarias que derivan de la normativa sobre asistencia mutua. -/
structure ObligacionDeAsistenciaMutua where
  /-- La obligación deriva de la normativa sobre asistencia mutua. -/
  derivaDeLaNormativaSobreAsistenciaMutua : Bool := true
  /-- La obligación se ha incumplido. -/
  incumplida : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 29 bis] Son obligaciones tributarias las que deriven de la normativa sobre asistencia mutua. -/
def ObligacionDeAsistenciaMutua.EsObligacionTributaria (o : ObligacionDeAsistenciaMutua) : Prop :=
  o.derivaDeLaNormativaSobreAsistenciaMutua = true

instance (o : ObligacionDeAsistenciaMutua) : Decidable o.EsObligacionTributaria :=
  inferInstanceAs (Decidable (_ = true))

/-- [LGT 29 bis] En caso de incumplimiento pueden imponerse las sanciones tributarias establecidas en la
ley: la obligación derivada de la normativa sobre asistencia mutua es sancionable. -/
def ObligacionDeAsistenciaMutua.Sancionable (o : ObligacionDeAsistenciaMutua) : Prop :=
  o.derivaDeLaNormativaSobreAsistenciaMutua = true

instance (o : ObligacionDeAsistenciaMutua) : Decidable o.Sancionable :=
  inferInstanceAs (Decidable (_ = true))

theorem el_incumplimiento_de_una_obligacion_de_asistencia_mutua_se_sanciona
    (o : ObligacionDeAsistenciaMutua) (h : o.incumplida = true) (hd : o.EsObligacionTributaria) :
    o.Sancionable ∧ o.incumplida = true := ⟨hd, h⟩

theorem una_obligacion_que_no_deriva_de_la_asistencia_mutua_no_es_sancionable_por_ella
    (o : ObligacionDeAsistenciaMutua) (h : o.derivaDeLaNormativaSobreAsistenciaMutua = false) :
    ¬ o.Sancionable := by
  intro hs
  unfold ObligacionDeAsistenciaMutua.Sancionable at hs
  rw [h] at hs
  exact absurd hs (by decide)

theorem las_obligaciones_de_asistencia_mutua_son_tributarias :
    ({ derivaDeLaNormativaSobreAsistenciaMutua := true } : ObligacionDeAsistenciaMutua).EsObligacionTributaria :=
  rfl

/-! ## 9. Obligaciones y deberes de la Administración tributaria (art. 30) -/

/-- [LGT 30.1] Obligaciones de contenido económico de la Administración tributaria. -/
inductive ObligacionEconomicaDeLaAdministracion where
  | devolucionDerivadaDeLaNormativaDeCadaTributo
  | devolucionDeIngresosIndebidos
  | reembolsoDeLosCostesDeLasGarantias
  | satisfacerInteresesDeDemora
  deriving Repr, DecidableEq

/-- [LGT 30.1] Precepto de este capítulo que regula cada obligación económica. -/
def ObligacionEconomicaDeLaAdministracion.precepto :
    ObligacionEconomicaDeLaAdministracion → String
  | .devolucionDerivadaDeLaNormativaDeCadaTributo => "31"
  | .devolucionDeIngresosIndebidos => "32"
  | .reembolsoDeLosCostesDeLasGarantias => "33"
  | .satisfacerInteresesDeDemora => "26"

/-- [LGT 30.1] Las cuatro obligaciones de contenido económico y su precepto. -/
theorem las_cuatro_obligaciones_economicas_de_la_administracion :
    ([.devolucionDerivadaDeLaNormativaDeCadaTributo, .devolucionDeIngresosIndebidos,
       .reembolsoDeLosCostesDeLasGarantias, .satisfacerInteresesDeDemora] :
        List ObligacionEconomicaDeLaAdministracion).map
        ObligacionEconomicaDeLaAdministracion.precepto = ["31", "32", "33", "26"] := by
  decide

/-- [LGT 30.2] Además de las obligaciones económicas, la Administración está sujeta a los deberes que la ley
establece en relación con el desarrollo de los procedimientos tributarios y en el resto del ordenamiento
jurídico. -/
inductive SujecionDeLaAdministracion where
  | obligacionDeContenidoEconomico
  | deberProcedimental
  | deberDelRestoDelOrdenamientoJuridico
  deriving Repr, DecidableEq

/-- [LGT 30.2] Las tres formas de sujeción de la Administración tributaria. -/
def SujecionDeLaAdministracion.esExigible (_ : SujecionDeLaAdministracion) : Bool := true

theorem la_administracion_esta_sujeta_a_obligaciones_y_a_deberes :
    ([.obligacionDeContenidoEconomico, .deberProcedimental, .deberDelRestoDelOrdenamientoJuridico] :
      List SujecionDeLaAdministracion).all SujecionDeLaAdministracion.esExigible = true := by
  decide

/-! ## 10. Devoluciones derivadas de la normativa de cada tributo (art. 31) -/

/-- [LGT 31.1] Cantidades cuya devolución procede de acuerdo con la normativa de cada tributo. -/
inductive OrigenDeLaDevolucion where
  | cantidadIngresada
  | cantidadSoportada
  deriving Repr, DecidableEq

/-- [LGT 31.1] Son devoluciones derivadas de la normativa de cada tributo las correspondientes a cantidades
ingresadas o soportadas debidamente como consecuencia de la aplicación del tributo. -/
def esDevolucionDerivadaDeLaNormativaDelTributo : OrigenDeLaDevolucion → Prop
  | _ => True

instance : DecidablePred esDevolucionDerivadaDeLaNormativaDelTributo := fun _ => isTrue trivial

theorem la_devolucion_comprende_lo_ingresado_y_lo_soportado :
    ([.cantidadIngresada, .cantidadSoportada] : List OrigenDeLaDevolucion).all
      esDevolucionDerivadaDeLaNormativaDelTributo = true := by
  decide

/-- [LGT 31.2] Plazo para ordenar el pago de la devolución: el que fijen las normas reguladoras de cada
tributo y, en todo caso, seis meses. Qué se hace con los dos plazos cuando no coinciden lo decide
`plazoDeSeisMesesEsMinimoEnLaDevolucion`. -/
def plazoParaOrdenarLaDevolucion (plazoDelTributoEnMeses : Nat) (c : Criterios := {}) : Nat :=
  if c.plazoDeSeisMesesEsMinimoEnLaDevolucion then max plazoDelTributoEnMeses 6
  else min plazoDelTributoEnMeses 6

theorem el_plazo_de_la_devolucion_es_al_menos_de_seis_meses (plazoDelTributoEnMeses : Nat)
    (c : Criterios) (h : c.plazoDeSeisMesesEsMinimoEnLaDevolucion = true) :
    6 ≤ plazoParaOrdenarLaDevolucion plazoDelTributoEnMeses c := by
  unfold plazoParaOrdenarLaDevolucion
  rw [ite_eq_left h]
  exact Nat.le_max_right plazoDelTributoEnMeses 6

theorem el_plazo_del_tributo_no_acorta_el_de_seis_meses (plazoDelTributoEnMeses : Nat)
    (c : Criterios) (h : c.plazoDeSeisMesesEsMinimoEnLaDevolucion = true) :
    plazoDelTributoEnMeses ≤ plazoParaOrdenarLaDevolucion plazoDelTributoEnMeses c := by
  unfold plazoParaOrdenarLaDevolucion
  rw [ite_eq_left h]
  exact Nat.le_max_left plazoDelTributoEnMeses 6

/-- [LGT 31.2] Con la lectura del plazo de seis meses como tope, la devolución nunca espera más de seis
meses aunque la normativa del tributo fije un plazo mayor. -/
theorem con_el_plazo_de_seis_meses_como_tope_la_devolucion_no_espera_mas (plazoDelTributoEnMeses : Nat)
    (c : Criterios) (h : c.plazoDeSeisMesesEsMinimoEnLaDevolucion = false) :
    plazoParaOrdenarLaDevolucion plazoDelTributoEnMeses c ≤ 6 := by
  unfold plazoParaOrdenarLaDevolucion
  rw [ite_eq_right (by rw [h]; exact Bool.false_ne_true)]
  exact Nat.min_le_right plazoDelTributoEnMeses 6

/-- [LGT 31.2] Con la lectura del plazo de seis meses como tope, el plazo del tributo sí puede acortarlo. -/
theorem con_el_plazo_de_seis_meses_como_tope_el_del_tributo_acorta_el_plazo
    (plazoDelTributoEnMeses : Nat) (c : Criterios)
    (h : c.plazoDeSeisMesesEsMinimoEnLaDevolucion = false) :
    plazoParaOrdenarLaDevolucion plazoDelTributoEnMeses c ≤ plazoDelTributoEnMeses := by
  unfold plazoParaOrdenarLaDevolucion
  rw [ite_eq_right (by rw [h]; exact Bool.false_ne_true)]
  exact Nat.min_le_left plazoDelTributoEnMeses 6

/-- [LGT 31.2] El criterio decide el plazo aplicable cuando la normativa del tributo fija uno mayor que
seis meses. -/
theorem el_criterio_decide_el_plazo_de_la_devolucion (c : Criterios) :
    plazoParaOrdenarLaDevolucion 18 c =
      (if c.plazoDeSeisMesesEsMinimoEnLaDevolucion then 18 else 6) := by
  unfold plazoParaOrdenarLaDevolucion
  cases c with
  | mk quince sustitucion plazoDeLaDevolucion =>
    cases plazoDeLaDevolucion <;> rfl

/-- [LGT 31.2] Devolución derivada de la normativa de cada tributo. -/
structure Devolucion31_2 where
  /-- Plazo que fijan las normas reguladoras del tributo. -/
  plazoDelTributoEnMeses : Nat := 0
  /-- Meses transcurridos hasta que se ordena el pago de la devolución. -/
  mesEnQueSeOrdenaElPago : Nat := 0
  /-- Dilaciones en el procedimiento por causa no imputable a la Administración. -/
  mesesDeDilacionNoImputable : Nat := 0
  /-- Días del art. 150.4 y períodos de extensión del art. 150.5, que solo se descuentan en inspección. -/
  mesesDelArt150_4Y150_5 : Nat := 0
  enProcedimientoDeInspeccion : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 31.2] Plazo aplicable a la devolución. -/
def Devolucion31_2.plazo (d : Devolucion31_2) (c : Criterios := {}) : Nat :=
  plazoParaOrdenarLaDevolucion d.plazoDelTributoEnMeses c

/-- [LGT 31.2] Meses transcurridos desde la finalización del plazo hasta que se ordena el pago. -/
def Devolucion31_2.mesesConInteres (d : Devolucion31_2) (c : Criterios := {}) : Nat :=
  d.mesEnQueSeOrdenaElPago - d.plazo c

/-- [LGT 31.2] Meses no computables: las dilaciones no imputables a la Administración y, en inspección, los
días y períodos del art. 150. -/
def Devolucion31_2.mesesNoComputables (d : Devolucion31_2) : Nat :=
  d.mesesDeDilacionNoImputable +
    (if d.enProcedimientoDeInspeccion = true then d.mesesDelArt150_4Y150_5 else 0)

/-- [LGT 31.2] Meses de devengo del interés de demora del art. 26. -/
def Devolucion31_2.mesesDeDevengo (d : Devolucion31_2) (c : Criterios := {}) : Nat :=
  d.mesesConInteres c - d.mesesNoComputables

theorem el_interes_de_la_devolucion_se_devenga_desde_la_finalizacion_del_plazo
    (d : Devolucion31_2) (c : Criterios) :
    d.mesesConInteres c = d.mesEnQueSeOrdenaElPago - d.plazo c := rfl

theorem sin_retraso_en_la_ordenacion_no_hay_interes (d : Devolucion31_2) (c : Criterios)
    (h : d.mesEnQueSeOrdenaElPago ≤ d.plazo c) : d.mesesConInteres c = 0 :=
  Nat.sub_eq_zero_of_le h

theorem en_inspeccion_se_descuentan_los_dias_del_150 (d : Devolucion31_2)
    (h : d.enProcedimientoDeInspeccion = true) :
    d.mesesNoComputables = d.mesesDeDilacionNoImputable + d.mesesDelArt150_4Y150_5 := by
  unfold Devolucion31_2.mesesNoComputables
  rw [ite_eq_left h]

theorem fuera_de_la_inspeccion_no_se_descuentan_los_dias_del_150 (d : Devolucion31_2)
    (h : d.enProcedimientoDeInspeccion = false) :
    d.mesesNoComputables = d.mesesDeDilacionNoImputable := by
  unfold Devolucion31_2.mesesNoComputables
  rw [ite_eq_right (by rw [h]; exact Bool.false_ne_true)]
  exact Nat.add_zero _

example : plazoParaOrdenarLaDevolucion 0 = 6 := by decide
example : plazoParaOrdenarLaDevolucion 4 = 6 := by decide
example : plazoParaOrdenarLaDevolucion 18 = 18 := by decide
example : plazoParaOrdenarLaDevolucion 18 { plazoDeSeisMesesEsMinimoEnLaDevolucion := false } = 6 := by
  decide
example : plazoParaOrdenarLaDevolucion 4 { plazoDeSeisMesesEsMinimoEnLaDevolucion := false } = 4 := by
  decide
example : (Devolucion31_2.mk 18 18 0 0 false).mesesConInteres = 0 := by decide
example : (Devolucion31_2.mk 18 18 0 0 false).mesesConInteres
    { plazoDeSeisMesesEsMinimoEnLaDevolucion := false } = 12 := by decide
example : (Devolucion31_2.mk 4 5 0 0 false).mesesConInteres = 0 := by decide
example : (Devolucion31_2.mk 4 5 0 0 false).mesesConInteres
    { plazoDeSeisMesesEsMinimoEnLaDevolucion := false } = 1 := by decide
example : (Devolucion31_2.mk 0 6 0 0 false).mesesConInteres = 0 := by decide
example : (Devolucion31_2.mk 0 7 0 0 false).mesesConInteres = 1 := by decide
example : (Devolucion31_2.mk 4 7 0 0 false).mesesConInteres = 1 := by decide
example : (Devolucion31_2.mk 18 19 0 0 false).mesesConInteres = 1 := by decide
example : (Devolucion31_2.mk 0 9 2 0 false).mesesDeDevengo = 1 := by decide
example : (Devolucion31_2.mk 0 9 0 2 true).mesesDeDevengo = 1 := by decide
example : (Devolucion31_2.mk 0 9 0 2 false).mesesDeDevengo = 3 := by decide
example : (Devolucion31_2.mk 0 12 0 0 false).mesesConInteres = 6 := by decide
example : (Devolucion31_2.mk 0 12 6 0 false).mesesDeDevengo = 0 := by decide

/-! ## 11. Devolución de ingresos indebidos (art. 32) -/

/-- [LGT 32.1] Beneficiarios de la devolución de ingresos indebidos. -/
inductive BeneficiarioDeDevolucion where
  | obligadoTributario
  | sujetoInfractor
  | sucesorDeUnoUOtro
  deriving Repr, DecidableEq

/-- [LGT 32.1] Ingresos que se devuelven cuando se han realizado indebidamente en el Tesoro Público. -/
inductive OrigenDelIngresoIndebido where
  | cumplimientoDeUnaObligacionTributaria
  | pagoDeUnaSancion
  deriving Repr, DecidableEq

/-- [LGT 32.1] Es devoluble el ingreso indebido realizado con ocasión del cumplimiento de las obligaciones
tributarias o del pago de sanciones. -/
def esIngresoIndebidoDevoluble : OrigenDelIngresoIndebido → Prop
  | _ => True

instance : DecidablePred esIngresoIndebidoDevoluble := fun _ => isTrue trivial

theorem los_dos_origenes_del_ingreso_indebido_son_devolubles :
    ([.cumplimientoDeUnaObligacionTributaria, .pagoDeUnaSancion] : List OrigenDelIngresoIndebido).all
      esIngresoIndebidoDevoluble = true := by
  decide

/-- [LGT 32.1] Precepto que regula la devolución de ingresos indebidos: el art. 221 de la ley. -/
def preceptoQueRegulaLaDevolucionDeIngresosIndebidos : String := "221"

theorem la_devolucion_de_ingresos_indebidos_se_tramita_conforme_al_articulo_221 :
    preceptoQueRegulaLaDevolucionDeIngresosIndebidos = "221" := rfl

/-- [LGT 32.2] Ingreso indebido cuya devolución devenga el interés de demora del art. 26. -/
structure IngresoIndebido where
  /-- Meses transcurridos desde el ingreso indebido hasta la ordenación del pago. -/
  mesesDesdeElIngresoHastaLaOrdenacionDelPago : Nat := 0
  /-- Dilaciones en el procedimiento por causa no imputable a la Administración. -/
  mesesDeDilacionNoImputable : Nat := 0
  /-- Días del art. 150.4 y períodos del art. 150.5, que solo se descuentan en inspección. -/
  mesesDelArt150_4Y150_5 : Nat := 0
  enProcedimientoDeInspeccion : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 32.2] El interés se devenga sin necesidad de que el obligado tributario lo solicite. -/
def IngresoIndebido.ExigeSolicitudDelObligado (_ : IngresoIndebido) : Prop := False

instance (i : IngresoIndebido) : Decidable i.ExigeSolicitudDelObligado :=
  inferInstanceAs (Decidable False)

/-- [LGT 32.2] Meses de devengo del interés: desde la fecha del ingreso indebido hasta la ordenación del
pago, descontando las dilaciones no imputables y, en inspección, los días y períodos del art. 150. -/
def IngresoIndebido.mesesDeDevengo (i : IngresoIndebido) : Nat :=
  i.mesesDesdeElIngresoHastaLaOrdenacionDelPago - i.mesesDeDilacionNoImputable -
    (if i.enProcedimientoDeInspeccion = true then i.mesesDelArt150_4Y150_5 else 0)

theorem la_devolucion_del_ingreso_indebido_no_exige_solicitud (i : IngresoIndebido) :
    ¬ i.ExigeSolicitudDelObligado := by
  intro h
  exact h

theorem el_interes_del_ingreso_indebido_se_devenga_desde_el_ingreso (i : IngresoIndebido) :
    i.mesesDeDevengo = i.mesesDesdeElIngresoHastaLaOrdenacionDelPago - i.mesesDeDilacionNoImputable -
      (if i.enProcedimientoDeInspeccion = true then i.mesesDelArt150_4Y150_5 else 0) := rfl

example : (IngresoIndebido.mk 12 0 0 false).mesesDeDevengo = 12 := by decide
example : (IngresoIndebido.mk 12 2 0 false).mesesDeDevengo = 10 := by decide
example : (IngresoIndebido.mk 12 0 3 true).mesesDeDevengo = 9 := by decide
example : (IngresoIndebido.mk 12 0 3 false).mesesDeDevengo = 12 := by decide

/-! ### 32.3 Imputación de la cantidad devuelta a los plazos -/

/-- [LGT 32.3] La cantidad devuelta se imputa al último plazo y, si no resulta cantidad suficiente, la
diferencia se considera satisfecha en los plazos inmediatamente anteriores: la función recorre los plazos
del último al primero y devuelve el importe imputado en ese mismo orden. -/
def imputarHaciaAtras : List Centimos → Centimos → List Centimos
  | [], _ => []
  | plazo :: anteriores, devuelta =>
      if devuelta ≤ plazo then devuelta :: anteriores.map (fun _ => 0)
      else plazo :: imputarHaciaAtras anteriores (devuelta - plazo)

/-- [LGT 32.3] Importe de la devolución que se imputa a cada plazo de la autoliquidación, en el orden
cronológico de los plazos. -/
def imputacionDeLaDevolucion (plazos : List Centimos) (devuelta : Centimos) : List Centimos :=
  (imputarHaciaAtras plazos.reverse devuelta).reverse

theorem sumar_ceros (ps : List Centimos) : sumar (ps.map (fun _ => 0)) = 0 := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
      simp only [List.map_cons, sumar, ih, Nat.add_zero]

theorem sumar_append (a b : List Centimos) : sumar (a ++ b) = sumar a + sumar b := by
  induction a with
  | nil => simp only [List.nil_append, sumar, Nat.zero_add]
  | cons x xs ih =>
      simp only [List.cons_append, sumar, ih, Nat.add_assoc]

theorem sumar_reverse (l : List Centimos) : sumar l.reverse = sumar l := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
      rw [List.reverse_cons, sumar_append, ih]
      simp only [sumar, Nat.add_zero]
      exact Nat.add_comm (sumar xs) x

theorem imputarHaciaAtras_length (ps : List Centimos) (devuelta : Centimos) :
    (imputarHaciaAtras ps devuelta).length = ps.length := by
  induction ps generalizing devuelta with
  | nil => rfl
  | cons p ps ih =>
      unfold imputarHaciaAtras
      split
      · simp
      · simp [ih]

theorem imputacionDeLaDevolucion_length (plazos : List Centimos) (devuelta : Centimos) :
    (imputacionDeLaDevolucion plazos devuelta).length = plazos.length := by
  unfold imputacionDeLaDevolucion
  rw [List.length_reverse, imputarHaciaAtras_length, List.length_reverse]

/-- [LGT 32.3] La cantidad imputada nunca excede a la devuelta: el modelo no inventa ingresos que no se
produjeron. -/
theorem imputarHaciaAtras_no_excede (ps : List Centimos) (devuelta : Centimos) :
    sumar (imputarHaciaAtras ps devuelta) ≤ devuelta := by
  induction ps generalizing devuelta with
  | nil => simp only [imputarHaciaAtras, sumar]; exact Nat.zero_le _
  | cons p ps ih =>
      unfold imputarHaciaAtras
      split
      · simp only [sumar]
        rw [sumar_ceros, Nat.add_zero]
        exact Nat.le_refl devuelta
      · rename_i h
        have hp : p ≤ devuelta := Nat.le_of_lt (Nat.lt_of_not_le h)
        simp only [sumar]
        calc p + sumar (imputarHaciaAtras ps (devuelta - p)) ≤ p + (devuelta - p) :=
              Nat.add_le_add_left (ih (devuelta - p)) p
          _ = devuelta := Nat.add_sub_of_le hp

theorem imputacionDeLaDevolucion_no_excede (plazos : List Centimos) (devuelta : Centimos) :
    sumar (imputacionDeLaDevolucion plazos devuelta) ≤ devuelta := by
  unfold imputacionDeLaDevolucion
  rw [sumar_reverse]
  exact imputarHaciaAtras_no_excede plazos.reverse devuelta

theorem la_devolucion_que_cabe_en_el_ultimo_plazo_se_imputa_al_ultimo (anteriores : List Centimos)
    (ultimo devuelta : Centimos) (h : devuelta ≤ ultimo) :
    imputacionDeLaDevolucion (anteriores ++ [ultimo]) devuelta =
      anteriores.map (fun _ => 0) ++ [devuelta] := by
  unfold imputacionDeLaDevolucion
  simp only [List.reverse_append, List.reverse_singleton, List.singleton_append]
  unfold imputarHaciaAtras
  rw [ite_eq_left h]
  simp only [List.reverse_cons, List.map_reverse, List.reverse_reverse]

example : imputacionDeLaDevolucion [10000, 20000, 30000] 5000 = [0, 0, 5000] := by decide
example : imputacionDeLaDevolucion [10000, 20000, 30000] 30000 = [0, 0, 30000] := by decide
example : imputacionDeLaDevolucion [10000, 20000, 30000] 35000 = [0, 5000, 30000] := by decide
example : imputacionDeLaDevolucion [10000, 20000, 30000] 60000 = [10000, 20000, 30000] := by decide
example : imputacionDeLaDevolucion [10000, 20000, 30000] 0 = [0, 0, 0] := by decide

/-! ## 12. Reembolso del coste de las garantías (art. 33) -/

/-- [LGT 33.1] Procedencia del acto o de la deuda garantizados. -/
inductive ProcedenciaDelActo where
  | procedente
  | parcialmenteImprocedente
  | totalmenteImprocedente
  deriving Repr, DecidableEq

/-- [LGT 33.1] Garantías aportadas para suspender la ejecución de un acto o para aplazar o fraccionar el
pago de una deuda. -/
structure ReembolsoDeGarantias where
  /-- Coste de las garantías, previa acreditación de su importe. -/
  costeAcreditado : Centimos := 0
  procedencia : ProcedenciaDelActo := .procedente
  /-- Parte del acto o de la deuda declarada improcedente, en puntos básicos (10000 = toda). -/
  fraccionImprocedente : PuntosBasicos := 0
  /-- Garantía establecida por la normativa propia de cada tributo para responder del cumplimiento de las
  obligaciones tributarias, excluida del reembolso por el art. 33.3. -/
  garantiaPropiaDelTributo : Bool := false
  /-- Meses transcurridos desde la fecha acreditada en que se incurrió en los costes hasta la fecha en que se
  ordene el pago. -/
  mesesDesdeElCosteHastaLaOrdenacionDelPago : Nat := 0
  deriving Repr, DecidableEq

/-- [LGT 33.1] Fracción improcedente del acto o de la deuda: ninguna si es procedente, toda si es
totalmente improcedente y la acreditada si la improcedencia es parcial. -/
def ReembolsoDeGarantias.fraccion (r : ReembolsoDeGarantias) : PuntosBasicos :=
  match r.procedencia with
  | .procedente => 0
  | .totalmenteImprocedente => 10000
  | .parcialmenteImprocedente => r.fraccionImprocedente

/-- [LGT 33.1] [LGT 33.3] Importe del reembolso: la parte correspondiente del coste de las garantías, salvo
que se trate de garantías establecidas por la normativa propia de cada tributo. -/
def ReembolsoDeGarantias.importe (r : ReembolsoDeGarantias) : Centimos :=
  if r.garantiaPropiaDelTributo then 0 else aplicarPB r.costeAcreditado r.fraccion

/-- [LGT 33.2] El reembolso devenga el interés legal vigente a lo largo del período en que se devengue, sin
necesidad de que el obligado tributario lo solicite. -/
def ReembolsoDeGarantias.interes (_ : ReembolsoDeGarantias) (interesLegal : Diezmilesimas) :
    Diezmilesimas := interesLegal

/-- [LGT 33.2] El interés legal se devenga desde la fecha debidamente acreditada en que se incurrió en los
costes hasta la fecha en que se ordene el pago. -/
def ReembolsoDeGarantias.mesesDeDevengoDelInteres (r : ReembolsoDeGarantias) : Nat :=
  r.mesesDesdeElCosteHastaLaOrdenacionDelPago

/-- [LGT 33.2] El reembolso se abona sin necesidad de que el obligado tributario lo solicite. -/
def ReembolsoDeGarantias.ExigeSolicitudDelObligado (_ : ReembolsoDeGarantias) : Prop := False

instance (r : ReembolsoDeGarantias) : Decidable r.ExigeSolicitudDelObligado :=
  inferInstanceAs (Decidable False)

theorem el_reembolso_no_exige_solicitud (r : ReembolsoDeGarantias) : ¬ r.ExigeSolicitudDelObligado := by
  intro h
  exact h

/-- [LGT 33.1] El procedimiento de reembolso y la forma de determinar el coste de las garantías se regulan
reglamentariamente. -/
def procedimientoDeReembolsoSeRegulaReglamentariamente : Bool := true

theorem el_procedimiento_de_reembolso_es_reglamentario :
    procedimientoDeReembolsoSeRegulaReglamentariamente = true := rfl

theorem el_acto_procedente_no_da_lugar_a_reembolso (coste : Centimos) :
    ({ costeAcreditado := coste, procedencia := .procedente } : ReembolsoDeGarantias).importe = 0 := by
  unfold ReembolsoDeGarantias.importe ReembolsoDeGarantias.fraccion aplicarPB
  rw [ite_eq_right (by decide : ¬(false = true))]
  simp

theorem la_improcedencia_total_reembolsa_todo_el_coste (coste : Centimos) :
    ({ costeAcreditado := coste, procedencia := .totalmenteImprocedente } :
      ReembolsoDeGarantias).importe = coste := by
  unfold ReembolsoDeGarantias.importe ReembolsoDeGarantias.fraccion aplicarPB
  rw [ite_eq_right (by decide : ¬(false = true)), Nat.mul_comm coste 10000]
  exact Nat.mul_div_right coste (by decide : 0 < 10000)

theorem la_improcedencia_parcial_reembolsa_la_parte_correspondiente (coste : Centimos) :
    ({ costeAcreditado := coste, procedencia := .parcialmenteImprocedente,
        fraccionImprocedente := 5000 } : ReembolsoDeGarantias).importe = aplicarPB coste 5000 := by
  unfold ReembolsoDeGarantias.importe ReembolsoDeGarantias.fraccion
  rw [ite_eq_right (by decide : ¬(false = true))]

theorem las_garantias_propias_del_tributo_no_se_reembolsan (coste : Centimos) :
    ({ costeAcreditado := coste, procedencia := .totalmenteImprocedente,
        garantiaPropiaDelTributo := true } : ReembolsoDeGarantias).importe = 0 := by
  unfold ReembolsoDeGarantias.importe ReembolsoDeGarantias.fraccion
  rw [ite_eq_left rfl]

theorem el_reembolso_devenga_el_interes_legal_sin_el_incremento (r : ReembolsoDeGarantias)
    (legal : Diezmilesimas) (h : 4 ≤ legal) :
    r.interes legal = legal ∧ incremento25 legal ≠ legal := by
  refine ⟨rfl, ?_⟩
  have hlt : legal < incremento25 legal := el_incremento_del_25_por_ciento_aumenta_el_tipo legal h
  exact Nat.ne_of_gt hlt

example : ({ costeAcreditado := euros 1000, procedencia := .totalmenteImprocedente } :
    ReembolsoDeGarantias).importe = euros 1000 := by decide
example : ({ costeAcreditado := euros 1000, procedencia := .parcialmenteImprocedente, fraccionImprocedente := 2500 } : ReembolsoDeGarantias).importe = euros 250 := by decide
example : ({ costeAcreditado := euros 1000, procedencia := .procedente } :
    ReembolsoDeGarantias).importe = 0 := by decide

/-! ## 13. Derechos y garantías de los obligados tributarios (art. 34) -/

/-- [LGT 34.1] Derechos de los obligados tributarios del apartado 1. -/
inductive DerechoDelObligado where
  | informacionYAsistencia
  | devoluciones
  | reembolsoDeGarantias
  | lenguasOficiales
  | conocerElEstadoDeTramitacion
  | conocerLaIdentidadDeLasAutoridades
  | certificacionYCopia
  | noAportarDocumentosYaPresentados
  | caracterReservadoDeLosDatos
  | respetoYConsideracion
  | formaMenosGravosa
  | alegacionesYDocumentos
  | audiencia
  | informacionDeValoresDeInmuebles
  | informacionAlInicioDeLasActuaciones
  | beneficiosYRegimenesFiscales
  | quejasYSugerencias
  | diligencias
  | aportarDocumentacion
  | copiaDelExpediente
  deriving Repr, DecidableEq

/-- [LGT 34.1] Letra del apartado 1 que recoge cada derecho. -/
def DerechoDelObligado.letra : DerechoDelObligado → String
  | .informacionYAsistencia => "a"
  | .devoluciones => "b"
  | .reembolsoDeGarantias => "c"
  | .lenguasOficiales => "d"
  | .conocerElEstadoDeTramitacion => "e"
  | .conocerLaIdentidadDeLasAutoridades => "f"
  | .certificacionYCopia => "g"
  | .noAportarDocumentosYaPresentados => "h"
  | .caracterReservadoDeLosDatos => "i"
  | .respetoYConsideracion => "j"
  | .formaMenosGravosa => "k"
  | .alegacionesYDocumentos => "l"
  | .audiencia => "m"
  | .informacionDeValoresDeInmuebles => "n"
  | .informacionAlInicioDeLasActuaciones => "ñ"
  | .beneficiosYRegimenesFiscales => "o"
  | .quejasYSugerencias => "p"
  | .diligencias => "q"
  | .aportarDocumentacion => "r"
  | .copiaDelExpediente => "s"

/-- [LGT 34.1] Los veinte derechos del apartado 1, en el orden de sus letras. -/
def derechosDelApartado1 : List DerechoDelObligado :=
  [.informacionYAsistencia, .devoluciones, .reembolsoDeGarantias, .lenguasOficiales,
   .conocerElEstadoDeTramitacion, .conocerLaIdentidadDeLasAutoridades, .certificacionYCopia,
   .noAportarDocumentosYaPresentados, .caracterReservadoDeLosDatos, .respetoYConsideracion,
   .formaMenosGravosa, .alegacionesYDocumentos, .audiencia, .informacionDeValoresDeInmuebles,
   .informacionAlInicioDeLasActuaciones, .beneficiosYRegimenesFiscales, .quejasYSugerencias,
   .diligencias, .aportarDocumentacion, .copiaDelExpediente]

/-- [LGT 34.1] Las letras del apartado 1 son las veinte de la a) a la s), con la ñ. -/
theorem las_veinte_letras_del_apartado_1 :
    derechosDelApartado1.map DerechoDelObligado.letra =
      ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "ñ", "o", "p", "q", "r",
        "s"] := by
  decide

/-- [LGT 34.1] Clase de interés que acompaña a cada derecho. -/
inductive ClaseDeInteres where
  | demora
  | legal
  deriving Repr, DecidableEq

/-- [LGT 34.1.b] [LGT 34.1.c] Los derechos a la devolución y al reembolso se reconocen sin necesidad de
efectuar requerimiento al efecto; el precepto no se pronuncia sobre los demás. -/
def DerechoDelObligado.requerimientoPrevio : DerechoDelObligado → Option Bool
  | .devoluciones => some false
  | .reembolsoDeGarantias => some false
  | _ => none

/-- [LGT 34.1.b] [LGT 34.1.c] La devolución lleva el interés de demora del art. 26 y el reembolso de las
garantías el interés legal del art. 33.2. -/
def DerechoDelObligado.interesQueAcompana : DerechoDelObligado → Option ClaseDeInteres
  | .devoluciones => some .demora
  | .reembolsoDeGarantias => some .legal
  | _ => none

/-- [LGT 34.1.c] La estimación parcial del recurso o de la reclamación da derecho a la reducción
proporcional de la garantía aportada. -/
def DerechoDelObligado.reduccionProporcionalDeLaGarantia : DerechoDelObligado → Bool
  | .reembolsoDeGarantias => true
  | _ => false

/-- [LGT 34.1.i] Usos de los datos, informes o antecedentes obtenidos por la Administración tributaria. -/
inductive UsoDeLosDatos where
  | aplicacionDeLosTributos
  | recursosCuyaGestionTengaEncomendada
  | imposicionDeSanciones
  | cesionATercerosFueraDeLosSupuestosPrevistosEnLasLeyes
  deriving Repr, DecidableEq

/-- [LGT 34.1.i] Los datos solo pueden utilizarse para la aplicación de los tributos, los recursos cuya
gestión tenga encomendada la Administración y la imposición de sanciones, sin que puedan cederse o
comunicarse a terceros salvo en los supuestos previstos en las leyes. -/
def UsoDeLosDatos.Permitido : UsoDeLosDatos → Prop
  | .cesionATercerosFueraDeLosSupuestosPrevistosEnLasLeyes => False
  | _ => True

instance : DecidablePred UsoDeLosDatos.Permitido := fun u => by
  cases u <;> simp only [UsoDeLosDatos.Permitido] <;> infer_instance

theorem los_datos_no_se_ceden_fuera_de_la_ley :
    ¬ UsoDeLosDatos.Permitido .cesionATercerosFueraDeLosSupuestosPrevistosEnLasLeyes := by
  decide

theorem el_caracter_reservado_admite_los_tres_usos_legales :
    ([.aplicacionDeLosTributos, .recursosCuyaGestionTengaEncomendada, .imposicionDeSanciones] :
      List UsoDeLosDatos).all UsoDeLosDatos.Permitido = true := by
  decide

theorem las_devoluciones_no_exigen_requerimiento :
    DerechoDelObligado.devoluciones.requerimientoPrevio = some false := rfl

theorem el_reembolso_no_exige_requerimiento :
    DerechoDelObligado.reembolsoDeGarantias.requerimientoPrevio = some false := rfl

/-- [LGT 34.1.b] [LGT 34.1.c] Los dos derechos económicos se reconocen de oficio y con un interés distinto:
el de demora para la devolución y el legal para el reembolso de las garantías. -/
theorem la_devolucion_lleva_interes_de_demora_y_el_reembolso_interes_legal :
    DerechoDelObligado.devoluciones.interesQueAcompana = some .demora ∧
      DerechoDelObligado.reembolsoDeGarantias.interesQueAcompana = some .legal ∧
        DerechoDelObligado.devoluciones.interesQueAcompana ≠
          DerechoDelObligado.reembolsoDeGarantias.interesQueAcompana := by
  decide

theorem el_derecho_de_informacion_no_se_pronuncia_sobre_el_requerimiento :
    DerechoDelObligado.informacionYAsistencia.requerimientoPrevio = none ∧
      DerechoDelObligado.informacionYAsistencia.interesQueAcompana = none := ⟨rfl, rfl⟩

/-- [LGT 34.1.h] El derecho a no aportar documentos ya presentados exige que el obligado indique el día y el
procedimiento en que los presentó. -/
def DerechoDelObligado.exigeIndicarDiaYProcedimiento : DerechoDelObligado → Bool
  | .noAportarDocumentosYaPresentados => true
  | _ => false

/-- [LGT 34.1.k] La forma menos gravosa no puede perjudicar el cumplimiento de las obligaciones tributarias. -/
def DerechoDelObligado.cedeAnteElCumplimientoDeLasObligaciones : DerechoDelObligado → Bool
  | .formaMenosGravosa => true
  | _ => false

/-- [LGT 34.1.s] El derecho a la copia del expediente puede ejercitarse en cualquier momento en el
procedimiento de apremio. -/
def DerechoDelObligado.ejercitableEnCualquierMomentoDelApremio : DerechoDelObligado → Bool
  | .copiaDelExpediente => true
  | _ => false

theorem las_condiciones_de_las_letras_h_k_y_s :
    DerechoDelObligado.noAportarDocumentosYaPresentados.exigeIndicarDiaYProcedimiento = true ∧
      DerechoDelObligado.formaMenosGravosa.cedeAnteElCumplimientoDeLasObligaciones = true ∧
        DerechoDelObligado.copiaDelExpediente.ejercitableEnCualquierMomentoDelApremio = true ∧
          DerechoDelObligado.devoluciones.exigeIndicarDiaYProcedimiento = false :=
  ⟨rfl, rfl, rfl, rfl⟩

theorem solo_el_reembolso_permite_reducir_la_garantia (d : DerechoDelObligado)
    (h : d.reduccionProporcionalDeLaGarantia = true) : d = .reembolsoDeGarantias := by
  cases d <;> simp_all [DerechoDelObligado.reduccionProporcionalDeLaGarantia]

/-- [LGT 34.2] Atribuciones del Consejo para la Defensa del Contribuyente. -/
structure ConsejoParaLaDefensaDelContribuyente where
  /-- Está integrado en el Ministerio de Hacienda. -/
  integradoEnElMinisterioDeHacienda : Bool := true
  /-- Vela por la efectividad de los derechos de los obligados tributarios. -/
  velaPorLaEfectividadDeLosDerechos : Bool := true
  /-- Atiende las quejas que se produzcan por la aplicación del sistema tributario que realizan los órganos
  del Estado. -/
  atiendeLasQuejas : Bool := true
  /-- Efectúa las sugerencias y propuestas pertinentes. -/
  efectuaSugerenciasYPropuestas : Bool := true
  /-- Su forma y efectos se determinan reglamentariamente. -/
  formaYEfectosReglamentarios : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 34.2] Atribuciones que el precepto encomienda al Consejo. -/
def ConsejoParaLaDefensaDelContribuyente.atribuciones
    (c : ConsejoParaLaDefensaDelContribuyente) : List Bool :=
  [c.velaPorLaEfectividadDeLosDerechos, c.atiendeLasQuejas, c.efectuaSugerenciasYPropuestas]

theorem el_consejo_esta_integrado_en_el_ministerio_de_hacienda :
    ({} : ConsejoParaLaDefensaDelContribuyente).integradoEnElMinisterioDeHacienda = true := rfl

theorem el_consejo_tiene_tres_atribuciones :
    ({} : ConsejoParaLaDefensaDelContribuyente).atribuciones = [true, true, true] := rfl

/-- [LGT 34.2] Aspectos de la organización del Consejo que puede regular el reglamento. -/
inductive AspectoReglamentarioDelConsejo where
  | procedimientoDeQuejas
  | efectosDeLasSugerenciasYPropuestas
  | supresionDeLaFuncionDeVelarPorLosDerechos
  deriving Repr, DecidableEq

/-- [LGT 34.2] Sus sugerencias y propuestas se producen «en la forma y con los efectos que reglamentariamente
se determinen», de modo que el reglamento no puede suprimir la función de velar por los derechos.
Interpretación: se modela la habilitación reglamentaria como límite de forma y efectos, no como una
remisión que permita vaciar las atribuciones, porque el precepto las fija con un «velará», «atenderá» y
«efectuará» que no remite a la norma reglamentaria.
Caso: un reglamento que fija el procedimiento de quejas del Consejo es conforme; el que suprime la
obligación de atenderlas, no.
Fuente: art. 34.2 LGT (BOE-A-2003-23186): «velará por la efectividad de los derechos de los obligados
tributarios, atenderá las quejas ... y efectuará las sugerencias y propuestas pertinentes, en la forma y
con los efectos que reglamentariamente se determinen». -/
def elReglamentoPuedeRegularDelConsejo : AspectoReglamentarioDelConsejo → Bool
  | .procedimientoDeQuejas => true
  | .efectosDeLasSugerenciasYPropuestas => true
  | .supresionDeLaFuncionDeVelarPorLosDerechos => false

theorem el_reglamento_no_puede_suprimir_las_atribuciones_del_consejo :
    elReglamentoPuedeRegularDelConsejo .supresionDeLaFuncionDeVelarPorLosDerechos = false ∧
      elReglamentoPuedeRegularDelConsejo .procedimientoDeQuejas = true := ⟨rfl, rfl⟩

end LeyEspanola.LGT.ObligacionesYRecargos
