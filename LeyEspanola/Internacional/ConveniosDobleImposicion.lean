import LeyEspanola.IRNR.NoResidentes

/-!
# Convenios de doble imposición: Modelo de Convenio de la OCDE y CDI bilaterales de España

Formalización de la arquitectura de los convenios para evitar la doble imposición (CDI) sobre la
renta, siguiendo el **Modelo de Convenio Tributario sobre la Renta y sobre el Patrimonio de la OCDE**
(edición 2017, citado como MCOCDE) y los CDI bilaterales que España tiene en vigor.

Se formaliza:

* **Residencia fiscal** (art. 4): el desempate del art. 4.2 para las personas físicas —vivienda
  permanente, centro de intereses vitales, residencia habitual, nacionalidad y acuerdo amistoso,
  en ese orden— ([MCOCDE 4.2]) y, para las sociedades, el acuerdo amistoso de las autoridades
  competentes del art. 4.3, con la pérdida de los beneficios del convenio cuando no se alcanza
  ([MCOCDE 4.3]). La sede de dirección efectiva solo desempata en los convenios anteriores a la
  revisión de 2017, que la tenían como regla de cierre.
* **Establecimiento permanente** (art. 5): el lugar fijo de negocios del art. 5.1 —sede de
  dirección, sucursal, oficina, fábrica, taller o lugar de extracción— a través del cual la empresa
  realiza su actividad, con la salvedad de las actividades preparatorias o auxiliares del art. 5.4
  ([MCOCDE 5.1], [MCOCDE 5.2]); la obra de construcción, instalación o montaje de más de doce
  meses y las actividades de supervisión ([MCOCDE 5.3]); el agente dependiente que concluye
  habitualmente contratos frente al agente independiente que actúa en el ejercicio normal de su
  actividad ([MCOCDE 5.4], [MCOCDE 5.5], [MCOCDE 5.6]); y la irrelevancia de la mera participación
  en el capital ([MCOCDE 5.7]).
* **Límites de imposición en fuente** (arts. 10, 11 y 12): el tipo general de los dividendos y el de
  matriz-filial con su umbral de participación ([MCOCDE 10.2]); el tipo de los intereses y las
  condiciones que lo rebajan a cero ([MCOCDE 11.2]); y el tipo de los cánones ([MCOCDE 12.2]).
  Los tres límites exigen que el perceptor sea el **beneficiario efectivo** de la renta, y sin él
  el convenio no limita la retención ([MCOCDE 10.2], [MCOCDE 11.2], [MCOCDE 12.2]).
* **Eliminación de la doble imposición** (art. 23): la exención ([MCOCDE 23A.1]), la exención con
  progresividad ([MCOCDE 23A.3]) y la imputación ordinaria con su límite ([MCOCDE 23B.1],
  [MCOCDE 23B.3]), y la carga total que resulta de cada método.
* **Tabla de diez CDI**: los tipos máximos de retención de los convenios con Estados Unidos, Reino
  Unido, Francia, Alemania, Suiza, Irlanda, Países Bajos, Portugal, Italia y México (arts. 10.2,
  11.2 y 12.2 de cada convenio, citados como [CDI 10.2], [CDI 11.2] y [CDI 12.2]). El de Estados
  Unidos va actualizado al Protocolo en vigor desde el 27 de noviembre de 2019 y el de Irlanda al
  texto del BOE en lo que se refiere al umbral de los dividendos.
* La recepción del convenio en el ordenamiento interno: el tratado prevalece sobre la ley interna
  ([TRLIRNR 4], que se importa de `LeyEspanola.IRNR.NoResidentes`), de modo que el límite del
  convenio solo desplaza el tipo interno si el tratado está vigente y forma parte del ordenamiento.

Fuentes:

* Modelo de Convenio Tributario sobre la Renta y sobre el Patrimonio, OCDE, edición 2017: arts. 4, 5,
  10, 11, 12 y 23.
* Dirección General de Tributos, «Límites de imposición sobre dividendos, intereses y cánones
  resultantes de los convenios de doble imposición suscritos por España», fecha de actualización
  01/01/2018
  (https://www.hacienda.gob.es/sgt/normativadoctrina/tributaria/cdi/documentacion/limites_imposicion_cdi.pdf).
  Los textos auténticos de cada CDI, publicados en el BOE, son los únicos con valor jurídico: la
  tabla de la DGT es informativa y esta formalización reproduce sus cifras, no el texto de cada
  convenio, salvo en los dos casos que se citan con su texto del BOE.
* Protocolo y su Memorando de entendimiento, hechos en Madrid el 14 de enero de 2013, que modifican
  el Convenio con los Estados Unidos, publicados en el «BOE» de 23 de octubre de 2019 y en vigor
  desde el 27 de noviembre de 2019 (BOE-A-2019-15166): el art. 10.2.a del Convenio rebaja el tipo
  de matriz-filial al 5 % y su umbral al 10 % de las acciones con derecho de voto.
* Instrumento de Ratificación del Convenio con Irlanda, hecho en Madrid el 10 de febrero de 1994
  (BOE-A-1994-28597): el art. 10.2.c exige el 25 % del derecho de voto y remite, para el tipo cero,
  a las condiciones de la legislación que aplica la directiva matriz-filial (90/435/CEE).

Simplificaciones:

* La tabla guarda el **tipo máximo** de cada concepto. Donde el CDI distingue tipos por la naturaleza
  de la renta, se toma el más alto y la distinción queda fuera del modelo.
  Caso: un canon por derechos de autor pagado desde España a Irlanda tributa al 5 % (nota [53] de la
  tabla), pero este módulo guarda 10 % para Irlanda en cánones; el modelo dice cuál es el techo, no
  cuál es el tipo del canon concreto.
  Fuente: notas [41] (Estados Unidos), [47] (Francia), [53] (Irlanda), [57] (Italia), [71] (México) y
  [100] (Suiza), que son las que acompañan a celdas de cánones con más de un tipo; las celdas de
  cánones de Alemania, Reino Unido, Países Bajos y Portugal no llevan nota.
* El CDI con los Estados Unidos tiene dos supuestos de retención cero en los dividendos que la ficha
  no puede guardar, porque solo tiene el tipo general del art. 10.2.b y el de matriz-filial del
  art. 10.2.a: el del art. 10.3 —80 % o más del capital con derecho de voto durante los doce meses
  anteriores, con las condiciones de la cláusula de limitación de beneficios— y el del art. 10.4
  para los fondos de pensiones.
  Caso: una sociedad estadounidense que posee el 90 % del capital con derecho de voto de su filial
  española no soporta retención por el art. 10.3, pero el modelo le aplica el 5 % del art. 10.2.a.
  Fuente: BOE-A-2019-15166, arts. 10.3 y 10.4 del Convenio tal como quedan tras el Protocolo.
* El Protocolo de 2013 sustituyó también los arts. 11 y 12 del CDI con los Estados Unidos, que ahora
  dejan los intereses y los cánones sometidos solo al Estado de residencia. Esa parte de la ficha no
  está actualizada: las celdas de intereses y de cánones siguen con las cifras de la tabla de la DGT
  a 01/01/2018, que son las del texto anterior del Convenio.
  Caso: 100.000 € de cánones pagados desde España a una sociedad estadounidense no soportan
  retención con el art. 12.1 del Protocolo, y el modelo los grava al 10 %.
  Fuente: BOE-A-2019-15166, arts. V y VI del Protocolo, que sustituyen los arts. 11 y 12.
* Las exenciones de intereses se reducen a cinco condiciones-tipo (`Condicion`): Administraciones
  Públicas, instituciones financieras, venta a crédito, fondos de pensiones y empresa industrial o
  comercial. Los requisitos de plazo y de garantía que añaden las notas no se comprueban.
  Caso: un préstamo a cinco años de un banco estadounidense queda exento (nota [40]) y se modela con
  `institucionesFinancieras`; el mismo banco en un préstamo a dos años también cumple la condición en
  el modelo, aunque la nota exige cinco años.
  Fuente: notas [40], [46], [57] y [70] de la tabla de la DGT.
* No se modela la cláusula de nación más favorecida (CNMF) como regla viva: los tipos de la tabla son
  los que la DGT consideraba operativos a 01/01/2018, con las CNMF ya activadas incorporadas, salvo
  los dividendos de los Estados Unidos, que van actualizados al Protocolo vigente desde 2019.
  Caso: si un CDI posterior de Suiza rebajara sus cánones, la CNMF del convenio español no actualiza
  sola el dato de este módulo y habría que corregir la ficha.
  Fuente: introducción de la tabla de la DGT: la tabla recoge el tipo aplicable «sea por disposición
  directa de los CDI [...] o, en su caso, indirectamente, como consecuencia de que resulte operativa
  una cláusula de nación más favorecida».
* Quedan fuera de este módulo los arts. 6 a 9, 13 y 15 a 29 MCOCDE (ver «No formalizado»).

No formalizado:

* [MCOCDE 6] a [MCOCDE 9] no formalizado: inmuebles, beneficios empresariales, navegación marítima y
  aérea y empresas asociadas; el módulo se limita a la residencia, al establecimiento permanente, a
  los límites de imposición en fuente y a los métodos del art. 23.
* [MCOCDE 13] no formalizado: ganancias de capital.
* [MCOCDE 15] a [MCOCDE 22] no formalizado: trabajo dependiente, dietas, pensiones, funcionarios,
  estudiantes, otras rentas y patrimonio.
* [MCOCDE 24] a [MCOCDE 29] no formalizado: no discriminación, procedimiento amistoso, intercambio de
  información, asistencia en la recaudación, misiones diplomáticas y extensión territorial.
* [MCOCDE 25] no formalizado como procedimiento: el acuerdo amistoso entra en el art. 4.2.e como dato
  (`acuerdoAmistoso`), no como tramitación.

Nota de compilación: este fichero no está importado por el agregado `LeyEspanola.lean`, que el encargo
prohíbe tocar, pero sí entra en `lake build`, porque Lake compila todos los submódulos de la librería.
Para que el agregado lo reexporte hay que añadirle su línea de import.

Interpretaciones:

* El art. 4.2.e no es un criterio más de la lista, sino el resultado del procedimiento amistoso del
  art. 25 al que se llega cuando ninguno de los cuatro anteriores atribuye la residencia a un solo
  Estado. El modelo lo coloca al final de la cadena y usa `none` en los criterios anteriores para
  decir «este criterio no decide».
  Caso: una persona con vivienda permanente en España y en Francia, centro de intereses vitales en
  Francia y nacionalidad francesa, sin residencia habitual clara, resuelve el art. 4.2.b por Francia
  y el acuerdo del 4.2.e no llega a usarse; si los cuatro criterios anteriores fallan, el modelo
  exige el acuerdo (`RequiereAcuerdoAmistoso`).
  Fuente: MCOCDE (2017), art. 4.2 in fine y art. 25.1.
* El art. 5.5 no dice qué ocurre cuando el agente dependiente solo realiza actividades preparatorias
  o auxiliares, que el art. 5.4 excluye para el lugar fijo de negocios. La bifurcación queda en
  `Criterios.agenteAuxiliarNoCreaEP`.
  Caso: una sociedad extranjera tiene en España un empleado que concluye habitualmente contratos para
  almacenar y exponer sus productos; con la lectura adoptada (`true`) no hay establecimiento
  permanente y con la otra sí.
  Fuente: MCOCDE (2017), arts. 5.4 y 5.5: el 5.4 exceptúa del apartado 1 las actividades
  preparatorias o auxiliares y el 5.5 no contiene esa excepción.

Laguna: el art. 4.2.e remite al acuerdo amistoso y el art. 25.2 solo obliga a las autoridades a
esforzarse por resolver el caso, no a alcanzar un acuerdo. Si no lo alcanzan, el convenio no dice en
qué Estado reside la persona y la doble residencia queda sin resolver; el modelo lo recoge devolviendo
`none`.
Caso: una persona con vivienda permanente en España y en Francia, sin centro de intereses vitales
determinable, que no residió habitualmente en ninguno de los dos y con doble nacionalidad; si las
autoridades competentes no acuerdan nada, no hay regla que decida qué Estado grava.
Fuente: MCOCDE (2017), arts. 4.2.e y 25.2.

Laguna: el art. 4.3 del MCOCDE de 2017 deja a la sociedad residente en los dos Estados sin derecho a
los beneficios del convenio cuando las autoridades competentes no alcanzan el acuerdo, «salvo en la
medida y en la forma que acuerden las autoridades competentes de ambos Estados contratantes»: el
convenio no dice qué beneficios parciales caben ni con qué requisitos, y el modelo solo distingue
entre tener el convenio (hay acuerdo) y no tenerlo (no lo hay).
Caso: una sociedad residente en los dos Estados sin acuerdo que, pese a ello, obtiene de las
autoridades el 5 % de matriz-filial sobre sus dividendos: el modelo la deja sin límite del convenio.
Fuente: MCOCDE (2017), art. 4.3 in fine.
-/

namespace LeyEspanola.Internacional

open LeyEspanola.IRNR (PuntosBasicos Centimos euros aplicarPuntosBasicos minCentimos)

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que los textos no resuelven. -/
structure Criterios where
  /-- Art. 5.3: ¿las interrupciones de la obra cuentan para el plazo de doce meses? `true` = sí, la
  duración es la total desde el inicio de la obra, incluidas las paralizaciones (lectura adoptada);
  `false` = no, solo cuentan los meses de trabajo efectivo.
  Caso: una obra de ocho meses de trabajo con seis de paralización por falta de licencia dura catorce
  meses: con `true` supera el plazo del art. 5.3 y hay establecimiento permanente; con `false`, no.
  Fuente: MCOCDE (2017), art. 5.3: fija el plazo de la obra en «más de doce meses» y no dice si se
  descuentan las paralizaciones. -/
  pausasCuentanParaLaObra : Bool := true
  /-- Art. 5.4 y 5.5: ¿la actividad preparatoria o auxiliar del agente dependiente impide el
  establecimiento permanente? `true` = sí, el 5.4 se aplica también al agente (lectura adoptada);
  `false` = no, el 5.5 no contiene esa excepción y el agente lo crea igualmente.
  Caso: el empleado de una sociedad extranjera que solo almacena y expone sus productos y concluye
  habitualmente contratos de venta: con `true` no hay establecimiento permanente; con `false`, sí.
  Fuente: MCOCDE (2017), arts. 5.4 y 5.5. -/
  agenteAuxiliarNoCreaEP : Bool := true
  /-- Art. 5.1: ¿el lugar fijo de negocios exige personal propio de la empresa? `true` = sí, el local
  solo es establecimiento permanente si hay personal de la empresa trabajando en él (lectura
  adoptada); `false` = basta con que la empresa disponga del local y realice su actividad por medio de
  él, aunque no tenga allí ningún empleado.
  Caso: una oficina de la que la empresa dispone todo el año sin ningún empleado: con `true` no hay
  establecimiento permanente y con `false` sí.
  Fuente: MCOCDE (2017), art. 5.1 («un lugar fijo de negocios mediante el cual una empresa realiza
  toda o parte de su actividad»), que no menciona el personal, y los Comentarios al art. 5, que
  admiten el lugar sin personal cuando la empresa lo tiene a su disposición. -/
  lugarFijoExigePersonalPropio : Bool := true
  /-- Art. 10.2.a: ¿el umbral de participación se mide sobre el capital (modelo de la OCDE, lectura
  adoptada) o sobre los derechos de voto (CDI con los Estados Unidos, cuyo art. 10.2.a exige «al
  menos el 10 por ciento de las acciones con derecho de voto», y CDI con Irlanda, cuyo art. 10.2.c
  habla del «derecho de voto»)?
  Caso: una sociedad con el 12 % de los derechos de voto y el 8 % del capital cobra dividendos de una
  filial española: con el umbral sobre el capital no alcanza el 10 % y soporta el 15 %; con el umbral
  sobre los votos lo alcanza y soporta el 5 %.
  Fuente: MCOCDE (2017), art. 10.2.a («al menos el 25 por ciento del capital»); BOE-A-2019-15166,
  art. 10.2.a del CDI con los Estados Unidos; BOE-A-1994-28597, art. 10.2.c del CDI con Irlanda. -/
  umbralSobreCapital : Bool := true

/-! ## Residencia fiscal (art. 4) -/

/-- Los dos Estados que se disputan la residencia: España y el otro Estado contratante. -/
inductive Estado where
  | espana
  | otro
  deriving Repr, DecidableEq

/-- Primer criterio que atribuye la residencia a un Estado. `none` en un criterio significa que ese
criterio no permite decidir (o falta el dato, o es indiferente). -/
def primerCriterio {α : Type} : List (Option α) → Option α
  | [] => none
  | none :: resto => primerCriterio resto
  | some x :: _ => some x

theorem primerCriterio_some {α : Type} (x : α) (resto : List (Option α)) :
    primerCriterio (some x :: resto) = some x := rfl

theorem primerCriterio_none {α : Type} (resto : List (Option α)) :
    primerCriterio (none :: resto) = primerCriterio resto := rfl

theorem primerCriterio_none_some {α : Type} (x : α) (resto : List (Option α)) :
    primerCriterio (none :: some x :: resto) = some x := rfl

theorem primerCriterio_none_none {α : Type} (resto : List (Option α)) :
    primerCriterio (none :: none :: resto) = primerCriterio resto := rfl

/-- Hechos del art. 4.2 para una persona física. Un criterio vale `none` cuando no atribuye por sí
solo la residencia a uno de los dos Estados. -/
structure DatosResidencia where
  /-- [MCOCDE 4.2.a] Tiene vivienda permanente disponible en España. -/
  viviendaEspana : Bool := false
  /-- [MCOCDE 4.2.a] Tiene vivienda permanente disponible en el otro Estado. -/
  viviendaOtro : Bool := false
  /-- [MCOCDE 4.2.b] Centro de sus intereses vitales, según sus relaciones personales y económicas. -/
  centroIntereses : Option Estado := none
  /-- [MCOCDE 4.2.c] Estado donde reside habitualmente. -/
  residenciaHabitual : Option Estado := none
  /-- [MCOCDE 4.2.d] Estado del que es nacional. -/
  nacionalidad : Option Estado := none
  /-- [MCOCDE 4.2.e] Estado que resulta del acuerdo amistoso de las autoridades competentes. -/
  acuerdoAmistoso : Option Estado := none
  deriving Repr, DecidableEq

/-- [MCOCDE 4.2.a] La vivienda permanente decide solo cuando la hay en uno de los dos Estados; si la
hay en ambos o en ninguno, el criterio no decide. -/
def viviendaQueDecide (d : DatosResidencia) : Option Estado :=
  match d.viviendaEspana, d.viviendaOtro with
  | true, false => some .espana
  | false, true => some .otro
  | _, _ => none

/-- [MCOCDE 4.2] Orden de desempate: vivienda permanente, centro de intereses vitales, residencia
habitual, nacionalidad y, en último término, acuerdo amistoso. `none` = el convenio no atribuye la
residencia a ninguno de los dos Estados por estos criterios. -/
def desempate (d : DatosResidencia) : Option Estado :=
  primerCriterio [viviendaQueDecide d, d.centroIntereses, d.residenciaHabitual, d.nacionalidad,
    d.acuerdoAmistoso]

/-- [MCOCDE 4.2.e] La residencia queda sin resolver por los criterios del art. 4.2 y hace falta el
acuerdo amistoso: el convenio no dice en qué Estado reside. -/
def RequiereAcuerdoAmistoso (d : DatosResidencia) : Prop := desempate d = none

instance (d : DatosResidencia) : Decidable (RequiereAcuerdoAmistoso d) :=
  inferInstanceAs (Decidable (desempate d = none))

/-- [MCOCDE 4.2.a] La vivienda permanente en uno solo de los dos Estados decide el desempate, sin
llegar a los criterios siguientes. -/
theorem la_vivienda_decide (d : DatosResidencia) (e : Estado) (h : viviendaQueDecide d = some e) :
    desempate d = some e := by
  unfold desempate
  rw [h]
  exact primerCriterio_some e _

/-- [MCOCDE 4.2.b] Sin vivienda permanente en ninguno de los dos Estados, decide el centro de
intereses vitales. -/
theorem el_centro_de_intereses_decide_sin_vivienda (d : DatosResidencia) (e : Estado)
    (hEsp : d.viviendaEspana = false) (hOtro : d.viviendaOtro = false)
    (h : d.centroIntereses = some e) : desempate d = some e := by
  unfold desempate
  have hv : viviendaQueDecide d = none := by
    unfold viviendaQueDecide
    rw [hEsp, hOtro]
  rw [hv, h]
  exact primerCriterio_none_some e _

/-- [MCOCDE 4.2.e] Si ningún criterio anterior decide, el desempate lo resuelve el acuerdo amistoso. -/
theorem el_acuerdo_decide_cuando_nada_mas_decide (d : DatosResidencia) (e : Estado)
    (hViv : viviendaQueDecide d = none) (hInt : d.centroIntereses = none)
    (hRes : d.residenciaHabitual = none) (hNac : d.nacionalidad = none)
    (hAc : d.acuerdoAmistoso = some e) : desempate d = some e := by
  unfold desempate
  rw [hViv, hInt, hRes, hNac, hAc]
  rfl

/-- [MCOCDE 4.2.e] Sin acuerdo y sin ningún criterio que decida, el convenio deja la residencia sin
resolver: el reparto de la potestad tributaria tendrá que hacerlo el procedimiento del art. 25. -/
theorem sin_criterios_requiere_acuerdo (d : DatosResidencia)
    (hViv : viviendaQueDecide d = none) (hInt : d.centroIntereses = none)
    (hRes : d.residenciaHabitual = none) (hNac : d.nacionalidad = none)
    (hAc : d.acuerdoAmistoso = none) : RequiereAcuerdoAmistoso d := by
  unfold RequiereAcuerdoAmistoso desempate
  rw [hViv, hInt, hRes, hNac, hAc]
  rfl

/-- [MCOCDE 4.2] El desempate atribuye como mucho un Estado: no puede residir en los dos a la vez. -/
theorem residencia_unica (d : DatosResidencia) (e e' : Estado) (h : desempate d = some e)
    (h' : desempate d = some e') : e = e' := by
  rw [h] at h'
  exact Option.some.inj h'

/-- Vivienda solo en España: decide el art. 4.2.a aunque el interesado alegue la nacionalidad del
otro Estado. -/
example : desempate { viviendaEspana := true, nacionalidad := some .otro } = some .espana := by
  decide

/-- Vivienda en los dos Estados y ningún otro dato: el art. 4.2 no atribuye la residencia y hace
falta el acuerdo amistoso. -/
example : RequiereAcuerdoAmistoso { viviendaEspana := true, viviendaOtro := true } := by decide

/-- Con vivienda en los dos Estados decide el centro de intereses vitales ([MCOCDE 4.2.b]). -/
example : desempate { viviendaEspana := true, viviendaOtro := true, centroIntereses := some .otro } =
    some .otro := by decide

/-- El criterio de la nacionalidad solo entra cuando fallan la vivienda, el centro de intereses y la
residencia habitual ([MCOCDE 4.2.d]). -/
example : desempate { nacionalidad := some .espana } = some .espana := by decide

/-- Sociedad residente en los dos Estados: hechos del art. 4.3. -/
structure DatosSociedad where
  /-- [MCOCDE 4.3] Estado que resulta del acuerdo amistoso de las autoridades competentes. -/
  acuerdoAutoridades : Option Estado := none
  /-- [MCOCDE 4.3] Estado donde está su sede de dirección efectiva: factor que las autoridades
  ponderan al buscar el acuerdo y, con los convenios anteriores a 2017, criterio que decide solo. -/
  sedeDireccionEfectiva : Option Estado := none
  /-- [MCOCDE 4.3] Estado donde se constituyó: factor que las autoridades ponderan, que no desempata
  por sí solo. -/
  lugarDeConstitucion : Option Estado := none
  /-- [MCOCDE 4.3, redacción anterior a 2017] El convenio aplicable es anterior a la revisión de 2017
  y conserva el desempate por la sede de dirección efectiva. -/
  convenioAnteriorA2017 : Bool := false
  deriving Repr, DecidableEq

/-- [MCOCDE 4.3] La sociedad residente en los dos Estados se considera residente del Estado que
determinen de mutuo acuerdo las autoridades competentes, que ponderan la sede de dirección efectiva,
el lugar de constitución y cualquier otro factor relevante; sin acuerdo, no tiene derecho a los
beneficios del convenio. Con los convenios anteriores a 2017 decide la sede de dirección efectiva. -/
def residenciaSociedad (s : DatosSociedad) : Option Estado :=
  if s.convenioAnteriorA2017 then s.sedeDireccionEfectiva else s.acuerdoAutoridades

/-- [MCOCDE 4.3] Con el modelo de 2017, si las autoridades competentes no alcanzan el acuerdo, la
sociedad residente en los dos Estados no tiene derecho a ningún beneficio ni exención del convenio. -/
def SinBeneficiosDelConvenio (s : DatosSociedad) : Prop :=
  s.convenioAnteriorA2017 = false ∧ s.acuerdoAutoridades = none

instance (s : DatosSociedad) : Decidable (SinBeneficiosDelConvenio s) :=
  inferInstanceAs (Decidable (s.convenioAnteriorA2017 = false ∧ s.acuerdoAutoridades = none))

/-- [MCOCDE 4.3] El acuerdo de las autoridades atribuye la residencia: la sede de dirección efectiva y
el lugar de constitución son factores que se ponderan, no criterios que decidan. -/
theorem el_acuerdo_fija_la_residencia (s : DatosSociedad) (e : Estado)
    (hConv : s.convenioAnteriorA2017 = false) (h : s.acuerdoAutoridades = some e) :
    residenciaSociedad s = some e := by
  simp [residenciaSociedad, hConv, h]

/-- [MCOCDE 4.3] Sin acuerdo, la sede de dirección efectiva no basta para tener derecho al convenio: la
sociedad no es residente de ninguno de los dos Estados a sus efectos. -/
theorem la_sede_no_decide_sin_acuerdo (s : DatosSociedad) (hConv : s.convenioAnteriorA2017 = false)
    (h : s.acuerdoAutoridades = none) : residenciaSociedad s = none := by
  simp [residenciaSociedad, hConv, h]

/-- [MCOCDE 4.3] La falta de acuerdo deja a la sociedad sin los beneficios del convenio. -/
theorem sin_acuerdo_no_hay_beneficios (s : DatosSociedad) (h : SinBeneficiosDelConvenio s) :
    residenciaSociedad s = none :=
  la_sede_no_decide_sin_acuerdo s h.1 h.2

/-- [MCOCDE 4.3, redacción anterior a 2017] Con un convenio anterior, el desempate lo fija la sede de
dirección efectiva, sin acuerdo de las autoridades. -/
theorem en_los_convenios_anteriores_decide_la_sede (s : DatosSociedad) (e : Estado)
    (hConv : s.convenioAnteriorA2017 = true) (h : s.sedeDireccionEfectiva = some e) :
    residenciaSociedad s = some e := by
  simp [residenciaSociedad, hConv, h]

/-- [MCOCDE 4.3] El lugar de constitución no desempata: cambiar el Estado donde se constituyó la
sociedad no altera su residencia, ni con el modelo de 2017 ni con el anterior, que lo dejan como un
factor que las autoridades ponderan. -/
theorem la_constitucion_no_decide (s : DatosSociedad) (e : Estado) :
    residenciaSociedad { s with lugarDeConstitucion := e } = residenciaSociedad s :=
  rfl

/-- [MCOCDE 4.3] Sociedad con sede de dirección efectiva en España y constituida en el otro Estado, sin
acuerdo de las autoridades: con el modelo de 2017 no tiene derecho a los beneficios del convenio. -/
example : SinBeneficiosDelConvenio
    { sedeDireccionEfectiva := some .espana, lugarDeConstitucion := some .otro } := by decide

/-- [MCOCDE 4.3] El acuerdo atribuye la residencia a España aunque la sede de dirección efectiva y el
lugar de constitución estén en el otro Estado. -/
example : residenciaSociedad
    { acuerdoAutoridades := some .espana
      sedeDireccionEfectiva := some .otro
      lugarDeConstitucion := some .otro } = some .espana := by decide

/-- [MCOCDE 4.3, redacción anterior a 2017] Con un convenio anterior decide la sede de dirección
efectiva. -/
example : residenciaSociedad
    { convenioAnteriorA2017 := true
      sedeDireccionEfectiva := some .espana
      lugarDeConstitucion := some .otro } = some .espana := by decide

/-- [MCOCDE 4.3] El mismo hecho —doble residencia con sede de dirección efectiva en España— cambia de
resultado según la versión del convenio: el texto anterior la hace residente de España y el de 2017
la deja sin beneficios. -/
theorem el_modelo_del_convenio_cambia_la_residencia :
    residenciaSociedad { convenioAnteriorA2017 := true, sedeDireccionEfectiva := some .espana } =
        some .espana ∧
      residenciaSociedad { sedeDireccionEfectiva := some .espana } = none := by decide

/-! ## Establecimiento permanente (art. 5) -/

/-- [MCOCDE 5.3] Obra de construcción, instalación o montaje, y sus actividades de supervisión, con
su duración en meses. -/
structure Obra where
  /-- [MCOCDE 5.3] Es una obra de construcción, instalación o montaje. -/
  esObra : Bool := true
  /-- [MCOCDE 5.3] Incluye actividades de supervisión vinculadas a esa obra. -/
  supervision : Bool := false
  /-- Meses de trabajo efectivo. -/
  mesesEfectivos : Nat := 0
  /-- Meses de paralización (licencias, meteorología, falta de suministro). -/
  mesesParados : Nat := 0
  deriving Repr, DecidableEq

/-- [MCOCDE 5.3] Duración que se computa para el plazo de doce meses, según el criterio
`pausasCuentanParaLaObra`. -/
def Obra.duracion (o : Obra) (c : Criterios := {}) : Nat :=
  if c.pausasCuentanParaLaObra then o.mesesEfectivos + o.mesesParados else o.mesesEfectivos

/-- [MCOCDE 5.3] Una obra de construcción, instalación o montaje (o la supervisión vinculada a ella)
crea establecimiento permanente cuando dura más de `limite` meses. El modelo de la OCDE fija `limite`
en 12; los CDI bilaterales lo bajan a 6 o lo suben a 24, y por eso es un parámetro. -/
def Obra.CreaEP (o : Obra) (limite : Nat) (c : Criterios := {}) : Prop :=
  (o.esObra = true ∨ o.supervision = true) ∧ limite < o.duracion c

instance (o : Obra) (limite : Nat) (c : Criterios) : Decidable (o.CreaEP limite c) := by
  unfold Obra.CreaEP
  infer_instance

/-- [MCOCDE 5.4] [MCOCDE 5.5] [MCOCDE 5.6] Situaciones del agente que la cláusula del agente
dependiente distingue. -/
inductive Agente where
  /-- Ninguna persona actúa por cuenta de la empresa en el otro Estado. -/
  | ninguno
  /-- Agente dependiente que concluye habitualmente contratos en nombre de la empresa. -/
  | dependienteConContratos
  /-- Agente dependiente que no concluye contratos en nombre de la empresa. -/
  | dependienteSinContratos
  /-- Agente dependiente cuyas funciones son preparatorias o auxiliares. -/
  | dependienteAuxiliar
  /-- Agente de estatus independiente que actúa en el ejercicio normal de su actividad. -/
  | independienteOrdinario
  /-- Agente de estatus independiente que no actúa en el ejercicio normal de su actividad. -/
  | independienteExtraordinario
  deriving Repr, DecidableEq

/-- [MCOCDE 5.5] [MCOCDE 5.6] El agente dependiente que concluye habitualmente contratos crea
establecimiento permanente; el independiente que actúa en el ejercicio normal de su actividad, no, y
el independiente que actúa fuera de lo ordinario vuelve al régimen del agente dependiente. La
actividad preparatoria o auxiliar la decide `Criterios.agenteAuxiliarNoCreaEP` ([MCOCDE 5.4]). -/
def Agente.creaEP (a : Agente) (c : Criterios := {}) : Bool :=
  match a with
  | .ninguno => false
  | .dependienteConContratos => true
  | .dependienteSinContratos => false
  | .dependienteAuxiliar => Bool.not c.agenteAuxiliarNoCreaEP
  | .independienteOrdinario => false
  | .independienteExtraordinario => true

/-- [MCOCDE 5.5] [MCOCDE 5.6] Propiedad que sostienen los casos: el agente crea establecimiento
permanente. Se enuncia sobre `Agente.creaEP` para que los casos se comprueben con `decide`. -/
def Agente.CreaEP (a : Agente) (c : Criterios := {}) : Prop := a.creaEP c = true

instance (a : Agente) (c : Criterios) : Decidable (a.CreaEP c) :=
  inferInstanceAs (Decidable (a.creaEP c = true))

/-- [MCOCDE 5.2] Clases de lugar de negocios que enumera el art. 5.2. -/
inductive ClaseDeLugar where
  /-- La empresa extranjera no dispone de ningún local en España. -/
  | ninguno
  /-- [MCOCDE 5.2.a] Sede de dirección. -/
  | sedeDeDireccion
  /-- [MCOCDE 5.2.b] Sucursal. -/
  | sucursal
  /-- [MCOCDE 5.2.c] Oficina. -/
  | oficina
  /-- [MCOCDE 5.2.d] Fábrica. -/
  | fabrica
  /-- [MCOCDE 5.2.e] Taller. -/
  | taller
  /-- [MCOCDE 5.2.f] Mina, pozo de petróleo o de gas, cantera o cualquier otro lugar de extracción de
  recursos naturales. -/
  | extraccion
  deriving Repr, DecidableEq

/-- [MCOCDE 5.1] [MCOCDE 5.2] Lugar fijo de negocios de la empresa extranjera en España. -/
structure LugarFijoDeNegocios where
  /-- [MCOCDE 5.2] Clase del lugar. Las que enumera el apartado 2 son lugares de negocios; `ninguno`
  significa que la empresa no tiene local en España. -/
  clase : ClaseDeLugar := .ninguno
  /-- [MCOCDE 5.1] El lugar es fijo: la empresa dispone de él con cierto grado de permanencia. -/
  esFijo : Bool := false
  /-- [MCOCDE 5.1] La empresa cuenta en el lugar con personal propio. -/
  personalPropio : Bool := false
  /-- [MCOCDE 5.1] [MCOCDE 5.4] Por medio del lugar se realiza toda o parte de la actividad principal
  de la empresa; `false` cuando allí solo se desarrollan tareas preparatorias o auxiliares, que el
  art. 5.4 deja fuera del establecimiento permanente. -/
  actividadPrincipal : Bool := false
  deriving Repr, DecidableEq

/-- [MCOCDE 5.1] [MCOCDE 5.2] [MCOCDE 5.4] Lugar fijo de negocios mediante el cual la empresa realiza
toda o parte de su actividad: la oficina, la sucursal o la fábrica dedicada a la actividad principal
es establecimiento permanente; el local del que la empresa no dispone con permanencia y el que solo
sirve para almacenar o exponer mercancías (art. 5.4.a), no. El personal propio lo exige
`Criterios.lugarFijoExigePersonalPropio`, y la salvedad del art. 5.4 se aplica aquí por su propio
texto, sin el criterio `agenteAuxiliarNoCreaEP`, que resuelve el caso del agente. -/
def LugarFijoDeNegocios.CreaEP (l : LugarFijoDeNegocios) (c : Criterios := {}) : Prop :=
  l.clase ≠ .ninguno ∧ l.esFijo = true ∧
    (l.personalPropio = true ∨ c.lugarFijoExigePersonalPropio = false) ∧ l.actividadPrincipal = true

instance (l : LugarFijoDeNegocios) (c : Criterios) : Decidable (l.CreaEP c) := by
  unfold LugarFijoDeNegocios.CreaEP
  infer_instance

/-- El supuesto de hecho del art. 5 para una empresa extranjera que opera en España. -/
structure Operacion where
  /-- [MCOCDE 5.1] [MCOCDE 5.2] Lugar fijo de negocios de la empresa en España. -/
  lugarFijo : LugarFijoDeNegocios := {}
  obra : Obra := {}
  agente : Agente := .ninguno
  /-- [MCOCDE 5.7] La sociedad española controla o es controlada por la sociedad extranjera. -/
  controlSocietario : Bool := false
  deriving Repr, DecidableEq

/-- [MCOCDE 5.1] [MCOCDE 5.2] El lugar fijo de negocios mediante el cual la empresa realiza su
actividad en España. -/
def Operacion.lugarFijoDeNegocios (op : Operacion) (c : Criterios := {}) : Prop :=
  op.lugarFijo.CreaEP c

instance (op : Operacion) (c : Criterios) : Decidable (op.lugarFijoDeNegocios c) :=
  inferInstanceAs (Decidable (op.lugarFijo.CreaEP c))

/-- [MCOCDE 5.1] [MCOCDE 5.2] [MCOCDE 5.3] [MCOCDE 5.5] Hay establecimiento permanente en España si
lo crea el lugar fijo de negocios, la obra o el agente. -/
def Operacion.HayEP (op : Operacion) (limite : Nat) (c : Criterios := {}) : Prop :=
  op.lugarFijoDeNegocios c ∨ op.obra.CreaEP limite c ∨ op.agente.CreaEP c

instance (op : Operacion) (limite : Nat) (c : Criterios) : Decidable (op.HayEP limite c) := by
  unfold Operacion.HayEP
  infer_instance

/-- [MCOCDE 5.1] [MCOCDE 5.2.c] Oficina de la que la empresa dispone con permanencia, con personal
propio que realiza allí su actividad principal. -/
def oficinaConActividadPrincipal : LugarFijoDeNegocios :=
  { clase := .oficina, esFijo := true, personalPropio := true, actividadPrincipal := true }

/-- [MCOCDE 5.1] [MCOCDE 5.2] Una oficina fija de la empresa extranjera, con personal propio que
realiza allí su actividad principal, es establecimiento permanente sin obra ni agente. -/
example : ({ lugarFijo := oficinaConActividadPrincipal } : Operacion).HayEP 12 := by decide

/-- [MCOCDE 5.4] La misma oficina dedicada solo a almacenar y exponer mercancías no es establecimiento
permanente: es la actividad preparatoria o auxiliar que el art. 5.4.a excluye. -/
example : ¬ ({ lugarFijo := { oficinaConActividadPrincipal with actividadPrincipal := false } } :
    Operacion).HayEP 12 := by decide

/-- [MCOCDE 5.1] El local del que la empresa no dispone con permanencia no es lugar fijo de negocios:
no hay establecimiento permanente. -/
example : ¬ ({ lugarFijo := { oficinaConActividadPrincipal with esFijo := false } } :
    Operacion).HayEP 12 := by decide

/-- [MCOCDE 5.1] La sucursal sin personal propio de la empresa no es un lugar mediante el cual esta
realice su actividad: no hay establecimiento permanente. -/
example : ¬ ({ lugarFijo :=
    { oficinaConActividadPrincipal with clase := .sucursal, personalPropio := false } } :
    Operacion).HayEP 12 := by decide

/-- [MCOCDE 5.1] Con la otra lectura del criterio, el art. 5.1 no exige plantilla: la misma oficina sin
personal propio sí es establecimiento permanente. -/
example : ({ lugarFijo := { oficinaConActividadPrincipal with personalPropio := false } } :
    Operacion).HayEP 12 { lugarFijoExigePersonalPropio := false } := by decide

/-- [MCOCDE 5.1] [MCOCDE 5.3] El lugar fijo no depende del plazo de la obra que fije el convenio: la
misma oficina es establecimiento permanente con el plazo de doce meses y con el de veinticuatro. -/
example : ({ lugarFijo := oficinaConActividadPrincipal } : Operacion).HayEP 24 := by decide

/-- [MCOCDE 5.1] Con el plazo en cero meses también hay establecimiento permanente por la oficina: los
meses de obra son irrelevantes para el art. 5.1. -/
example : ({ lugarFijo := oficinaConActividadPrincipal } : Operacion).HayEP 0 := by decide

/-- [MCOCDE 5.1] [MCOCDE 5.2] El lugar fijo de negocios basta por sí solo: crea establecimiento
permanente con cualquier plazo de obra y sin agente. -/
theorem el_lugar_fijo_basta (l : LugarFijoDeNegocios) (limite : Nat) (c : Criterios)
    (h : l.CreaEP c) : ({ lugarFijo := l } : Operacion).HayEP limite c :=
  Or.inl h

/-- [MCOCDE 5.3] Trece meses de obra superan el plazo de doce y crean establecimiento permanente. -/
example : ({ esObra := true, mesesEfectivos := 13 } : Obra).CreaEP 12 := by decide

/-- [MCOCDE 5.3] Doce meses no son «más de doce»: la obra no crea establecimiento permanente. -/
example : ¬ ({ esObra := true, mesesEfectivos := 12 } : Obra).CreaEP 12 := by decide

/-- [MCOCDE 5.3] Las interrupciones cuentan con la lectura adoptada: ocho meses de trabajo y seis de
paralización superan el plazo. -/
example : ({ esObra := true, mesesEfectivos := 8, mesesParados := 6 } : Obra).CreaEP 12 := by decide

/-- Con la otra lectura, esos mismos catorce meses de calendario no llegan a trece de trabajo. -/
example : ¬ ({ esObra := true, mesesEfectivos := 8, mesesParados := 6 } : Obra).CreaEP 12
    { pausasCuentanParaLaObra := false } := by decide

/-- [MCOCDE 5.3] Solo la obra o su supervisión cuentan: una instalación de maquinaria que no es obra
ni supervisión no crea establecimiento permanente por el art. 5.3. -/
example : ¬ ({ esObra := false, supervision := false, mesesEfectivos := 30 } : Obra).CreaEP 12 := by
  decide

/-- [MCOCDE 5.3] La supervisión vinculada a la obra sí computa. -/
example : ({ esObra := false, supervision := true, mesesEfectivos := 14 } : Obra).CreaEP 12 := by
  decide

/-- [MCOCDE 5.3] Subir el plazo de la obra (un CDI que exige veinticuatro meses) deja fuera la obra de
trece meses: el mismo hecho cambia de resultado según el convenio. -/
theorem el_plazo_de_la_obra_es_del_convenio :
    ({ esObra := true, mesesEfectivos := 13 } : Obra).CreaEP 12 ∧
      ¬ ({ esObra := true, mesesEfectivos := 13 } : Obra).CreaEP 24 := by
  decide

/-- [MCOCDE 5.3] Si un plazo más corto ya crea establecimiento permanente, uno más largo también: la
regla es monótona en el plazo del convenio. -/
theorem la_obra_es_monotona (o : Obra) (c : Criterios) (l l' : Nat) (hle : l' ≤ l)
    (h : o.CreaEP l c) : o.CreaEP l' c :=
  ⟨h.1, Nat.lt_of_le_of_lt hle h.2⟩

/-- [MCOCDE 5.5] El agente dependiente que concluye habitualmente contratos crea establecimiento
permanente. -/
theorem el_agente_dependiente_crea_ep :
    Agente.dependienteConContratos.CreaEP := by decide

/-- [MCOCDE 5.6] El agente independiente que actúa en el ejercicio normal de su actividad no crea
establecimiento permanente. -/
theorem el_agente_independiente_ordinario_no_crea_ep :
    ¬ Agente.independienteOrdinario.CreaEP := by decide

/-- [MCOCDE 5.6] La exclusión del agente independiente exige que actúe en el ejercicio normal de su
actividad: fuera de él, la empresa tiene establecimiento permanente. -/
theorem el_agente_independiente_extraordinario_crea_ep :
    Agente.independienteExtraordinario.CreaEP := by decide

/-- [MCOCDE 5.4] La actividad preparatoria o auxiliar del agente dependiente depende del criterio: con
la lectura adoptada no crea establecimiento permanente y con la otra sí. -/
theorem el_agente_auxiliar_depende_del_criterio :
    ¬ Agente.dependienteAuxiliar.CreaEP { agenteAuxiliarNoCreaEP := true } ∧
      Agente.dependienteAuxiliar.CreaEP { agenteAuxiliarNoCreaEP := false } := by decide

/-- [MCOCDE 5.7] El control societario no altera la existencia de establecimiento permanente: los
mismos hechos dan el mismo resultado con cualquier valor del control. -/
theorem el_control_societario_no_crea_ep (op : Operacion) (limite : Nat) (c : Criterios)
    (b b' : Bool) :
    ({ op with controlSocietario := b } : Operacion).HayEP limite c ↔
      ({ op with controlSocietario := b' } : Operacion).HayEP limite c :=
  Iff.rfl

/-- [MCOCDE 5.7] Una sociedad que solo controla a la española no tiene establecimiento permanente, sea
cual sea el control. -/
theorem solo_el_control_no_crea_ep (b : Bool) :
    ¬ ({ controlSocietario := b } : Operacion).HayEP 12 := by
  cases b <;> decide

/-- [MCOCDE 5.3] Pero la misma sociedad con una obra de trece meses sí lo tiene: el control es
indiferente, la obra no. -/
example : ({ obra := { esObra := true, mesesEfectivos := 13 }, controlSocietario := true } :
    Operacion).HayEP 12 := by decide

/-! ## Límites de imposición en fuente (arts. 10, 11 y 12) -/

/-- Renta con límite de imposición en fuente: dividendos ([MCOCDE 10]), intereses ([MCOCDE 11]) y
cánones ([MCOCDE 12]). -/
inductive Renta where
  | dividendos
  | intereses
  | canones
  deriving Repr, DecidableEq

/-- Condiciones que los convenios premian con el tipo cero en los intereses ([MCOCDE 11.2] y las notas
de la tabla de la DGT). -/
inductive Condicion where
  /-- Intereses pagados, percibidos o garantizados por Administraciones Públicas. -/
  | administracionesPublicas
  /-- Instituciones financieras y entidades de crédito. -/
  | institucionesFinancieras
  /-- Financiación de ventas a crédito de equipos, mercancías o servicios. -/
  | ventaACredito
  /-- Fondos de pensiones exentos. -/
  | fondosDePensiones
  /-- Intereses pagados por una empresa en el ejercicio de su actividad industrial o comercial. -/
  | empresaIndustrialOComercial
  deriving Repr, DecidableEq

/-- Perceptor de la renta: lo que los arts. 10.2, 11.2 y 12.2 toman en cuenta. -/
structure Perceptor where
  /-- [MCOCDE 10.2] [MCOCDE 11.2] [MCOCDE 12.2] Es el beneficiario efectivo de la renta. -/
  beneficiarioEfectivo : Bool := true
  /-- [MCOCDE 10.2.a] Porcentaje del capital que posee. -/
  capital : Nat := 0
  /-- [CDI EE. UU. 10.2.a] [CDI Irlanda 10.2.c] Porcentaje de los derechos de voto que posee. -/
  votos : Nat := 0
  /-- [MCOCDE 10.2.a] Es una sociedad: el tipo de matriz-filial solo se aplica a sociedades. -/
  esSociedad : Bool := true
  /-- [MCOCDE 11.2] Condiciones del art. 11 que concurren en el perceptor. -/
  condiciones : List Condicion := []
  deriving Repr, DecidableEq

/-- [MCOCDE 10.2.a] Participación que se compara con el umbral, según el criterio
`umbralSobreCapital`. -/
def Perceptor.participacion (p : Perceptor) (c : Criterios := {}) : Nat :=
  if c.umbralSobreCapital then p.capital else p.votos

/-- Ficha de un convenio: los límites de imposición en fuente de los arts. 10, 11 y 12. -/
structure TipoCDI where
  /-- [CDI 10.2] Tipo general sobre dividendos. -/
  dividendos : PuntosBasicos
  /-- [CDI 10.2.a] Tipo reducido cuando el perceptor es una sociedad con la participación mínima. -/
  dividendosMatrizFilial : PuntosBasicos
  /-- [CDI 10.2.a] Participación mínima en puntos porcentuales. `none` = el convenio no la exige. -/
  umbralParticipacion : Option Nat
  /-- [CDI 11.2] Tipo máximo sobre intereses. -/
  intereses : PuntosBasicos
  /-- [CDI 11.2] Condiciones que el convenio premia con el tipo cero. -/
  exencionesIntereses : List Condicion
  /-- [CDI 12.2] Tipo máximo sobre cánones. -/
  canones : PuntosBasicos
  deriving Repr, DecidableEq

/-- [MCOCDE 10.2] Tipo del art. 10 que corresponde al perceptor: el reducido de matriz-filial si es
una sociedad que alcanza la participación mínima, y el general en otro caso. -/
def TipoCDI.tipoDividendos (t : TipoCDI) (p : Perceptor) (c : Criterios := {}) : PuntosBasicos :=
  match t.umbralParticipacion with
  | none => t.dividendos
  | some umbral =>
      if p.esSociedad && decide (umbral ≤ p.participacion c) then t.dividendosMatrizFilial
      else t.dividendos

/-- [MCOCDE 11.2] Tipo del art. 11: cero si el perceptor cumple alguna de las condiciones que el
convenio premia, y el máximo pactado en otro caso. -/
def TipoCDI.tipoIntereses (t : TipoCDI) (p : Perceptor) : PuntosBasicos :=
  if p.condiciones.any (fun x => t.exencionesIntereses.any (fun y => decide (x = y))) then 0
  else t.intereses

/-- [MCOCDE 10.2] [MCOCDE 11.2] [MCOCDE 12.2] Límite que el convenio pone a la retención en fuente.
`none` = el perceptor no es beneficiario efectivo y el convenio no limita la retención. -/
def TipoCDI.tipoConvenio (t : TipoCDI) (r : Renta) (p : Perceptor) (c : Criterios := {}) :
    Option PuntosBasicos :=
  if p.beneficiarioEfectivo then
    some (match r with
      | .dividendos => t.tipoDividendos p c
      | .intereses => t.tipoIntereses p
      | .canones => t.canones)
  else none

/-- [TRLIRNR 4] [MCOCDE 10.2] Tipo que puede aplicar la fuente: el del convenio cuando limita y es
menor, y el interno cuando no limita o cuando el tratado no desplaza a la ley interna. El segundo
argumento de `normaAplicable` es `true` porque un convenio publicado en el «Boletín Oficial del
Estado» forma parte del ordenamiento interno (art. 96.1 CE). -/
def tipoRetencion (tratadoVigente : Bool) (t : TipoCDI) (r : Renta) (p : Perceptor)
    (tipoInterno : PuntosBasicos) (c : Criterios := {}) : PuntosBasicos :=
  if LeyEspanola.IRNR.NoResidentes.normaAplicable tratadoVigente true = .tratadoInternacional
  then
    match t.tipoConvenio r p c with
    | none => tipoInterno
    | some limite => if limite ≤ tipoInterno then limite else tipoInterno
  else tipoInterno

/-- Retención en céntimos que practica el pagador sobre una base, aplicando el tipo del convenio o el
interno. -/
def retencion (tratadoVigente : Bool) (t : TipoCDI) (r : Renta) (p : Perceptor)
    (tipoInterno : PuntosBasicos) (base : Centimos) (c : Criterios := {}) : Centimos :=
  aplicarPuntosBasicos base (tipoRetencion tratadoVigente t r p tipoInterno c)

/-- Si un tipo en puntos básicos es mayor, la cuota que produce no es menor. -/
theorem aplicarPuntosBasicos_monotono (x : Centimos) {a b : PuntosBasicos} (h : a ≤ b) :
    aplicarPuntosBasicos x a ≤ aplicarPuntosBasicos x b := by
  unfold LeyEspanola.IRNR.aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_left x h)

/-- Si la base es mayor, la cuota al mismo tipo no es menor. -/
theorem aplicarPuntosBasicos_monotono_importe {x y : Centimos} (p : PuntosBasicos) (h : x ≤ y) :
    aplicarPuntosBasicos x p ≤ aplicarPuntosBasicos y p := by
  unfold LeyEspanola.IRNR.aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_right p h)

/-- El mínimo de dos importes es el de la izquierda cuando este no supera al otro. -/
theorem minCentimos_eq_izq (a b : Centimos) (h : a ≤ b) : minCentimos a b = a := by
  unfold LeyEspanola.IRNR.minCentimos
  split
  · rfl
  · next hlt => exact absurd h hlt

/-- El mínimo de dos importes es el de la derecha cuando este no supera al otro. -/
theorem minCentimos_eq_der (a b : Centimos) (h : b ≤ a) : minCentimos a b = b := by
  unfold LeyEspanola.IRNR.minCentimos
  split
  · next hle => exact Nat.le_antisymm hle h
  · rfl

/-- [MCOCDE 10.2] [MCOCDE 11.2] [MCOCDE 12.2] Sin beneficiario efectivo no hay límite del convenio:
el módulo devuelve `none` y rige el tipo interno. -/
theorem sin_beneficiario_efectivo_no_hay_limite (t : TipoCDI) (r : Renta) (p : Perceptor)
    (c : Criterios) (h : p.beneficiarioEfectivo = false) : t.tipoConvenio r p c = none := by
  simp [TipoCDI.tipoConvenio, h]

/-- [MCOCDE 10.2] [MCOCDE 11.2] [MCOCDE 12.2] Con beneficiario efectivo el convenio siempre pone un
límite, que puede ser cero. -/
theorem con_beneficiario_efectivo_hay_limite (t : TipoCDI) (r : Renta) (p : Perceptor)
    (c : Criterios) (h : p.beneficiarioEfectivo = true) : t.tipoConvenio r p c ≠ none := by
  simp [TipoCDI.tipoConvenio, h]

/-- [MCOCDE 10.2.a] Si el tipo de matriz-filial no supera el general, el tipo de los dividendos que
resulta nunca supera el general. -/
theorem tipoDividendos_no_supera_el_general (t : TipoCDI) (p : Perceptor) (c : Criterios)
    (h : t.dividendosMatrizFilial ≤ t.dividendos) : t.tipoDividendos p c ≤ t.dividendos := by
  unfold TipoCDI.tipoDividendos
  split
  · exact Nat.le_refl _
  · split
    · exact h
    · exact Nat.le_refl _

/-- [TRLIRNR 4] Sin tratado vigente rige el tipo interno: el convenio no desplaza a la ley interna. -/
theorem sin_tratado_rige_el_tipo_interno (t : TipoCDI) (r : Renta) (p : Perceptor)
    (tipoInterno : PuntosBasicos) (c : Criterios) :
    tipoRetencion false t r p tipoInterno c = tipoInterno := by
  unfold tipoRetencion
  simp [LeyEspanola.IRNR.NoResidentes.normaAplicable]

/-- [TRLIRNR 4] Con el tratado vigente y un límite del convenio inferior al interno, se retiene por el
límite del convenio. -/
theorem tratado_vigente_aplica_el_limite (t : TipoCDI) (r : Renta) (p : Perceptor)
    (tipoInterno limite : PuntosBasicos) (c : Criterios)
    (h : t.tipoConvenio r p c = some limite) (hMenor : limite ≤ tipoInterno) :
    tipoRetencion true t r p tipoInterno c = limite := by
  unfold tipoRetencion
  simp [LeyEspanola.IRNR.NoResidentes.normaAplicable, h, hMenor]

/-- El tipo que aplica la fuente nunca supera el tipo interno: el convenio es un techo, no un suelo. -/
theorem tipoRetencion_no_supera_el_interno (tratadoVigente : Bool) (t : TipoCDI) (r : Renta)
    (p : Perceptor) (tipoInterno : PuntosBasicos) (c : Criterios) :
    tipoRetencion tratadoVigente t r p tipoInterno c ≤ tipoInterno := by
  unfold tipoRetencion
  split
  · split
    · exact Nat.le_refl _
    · split
      · assumption
      · exact Nat.le_refl _
  · exact Nat.le_refl _

/-- La retención que practica el pagador no supera la que resultaría del tipo interno. -/
theorem la_retencion_no_supera_el_tipo_interno (tratadoVigente : Bool) (t : TipoCDI) (r : Renta)
    (p : Perceptor) (tipoInterno : PuntosBasicos) (base : Centimos) (c : Criterios) :
    retencion tratadoVigente t r p tipoInterno base c ≤ aplicarPuntosBasicos base tipoInterno :=
  aplicarPuntosBasicos_monotono base (tipoRetencion_no_supera_el_interno tratadoVigente t r p
    tipoInterno c)

/-! ## Métodos de eliminación de la doble imposición (art. 23) -/

/-- [MCOCDE 23A] [MCOCDE 23B] Método de eliminación de la doble imposición internacional. -/
inductive Metodo where
  /-- Art. 23A.1: la renta extranjera se declara exenta. -/
  | exencion
  /-- Art. 23A.3: exención con la cláusula de progresividad. -/
  | exencionConProgresividad
  /-- Art. 23B.1: imputación ordinaria. -/
  | imputacion
  deriving Repr, DecidableEq

/-- Datos de una renta con componente extranjero y de la tributación que soporta. -/
structure Liquidacion where
  /-- Base imponible de la renta mundial, en céntimos. -/
  baseMundial : Centimos := 0
  /-- Parte de esa base obtenida en el extranjero, en céntimos. -/
  baseExtranjera : Centimos := 0
  /-- [MCOCDE 23A.1] Tipo medio que resulta de la base que queda tras la exención. -/
  tipoMedioSinExenta : PuntosBasicos := 0
  /-- [MCOCDE 23A.3] Tipo medio que resulta de incluir la renta exenta en el cálculo del tipo. -/
  tipoMedioConExenta : PuntosBasicos := 0
  /-- Cuota satisfecha en el extranjero por la renta extranjera, en céntimos. -/
  cuotaExtranjera : Centimos := 0
  deriving Repr, DecidableEq

/-- [MCOCDE 23A.1] Base que queda gravada en España cuando la renta extranjera se declara exenta. -/
def Liquidacion.baseNoExenta (l : Liquidacion) : Centimos := l.baseMundial - l.baseExtranjera

/-- [MCOCDE 23A.1] Exención: la renta extranjera queda fuera de la base y tributa solo en el otro
Estado. -/
def Liquidacion.cuotaExencion (l : Liquidacion) : Centimos :=
  aplicarPuntosBasicos l.baseNoExenta l.tipoMedioSinExenta

/-- [MCOCDE 23A.3] Exención con progresividad: la renta exenta no se grava, pero se tiene en cuenta
para calcular el tipo que se aplica a la renta que queda. -/
def Liquidacion.cuotaExencionConProgresividad (l : Liquidacion) : Centimos :=
  aplicarPuntosBasicos l.baseNoExenta l.tipoMedioConExenta

/-- [MCOCDE 23B.1] [MCOCDE 23B.3] Imputación ordinaria: se resta de la cuota española la menor entre
la cuota extranjera y la cuota española que corresponde a la renta extranjera. -/
def Liquidacion.cuotaImputacion (l : Liquidacion) (tipoEspanol : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos l.baseMundial tipoEspanol -
    minCentimos (aplicarPuntosBasicos l.baseExtranjera tipoEspanol) l.cuotaExtranjera

/-- Cuota que corresponde en España según el método del art. 23. -/
def Liquidacion.cuotaEspanola (l : Liquidacion) (tipoEspanol : PuntosBasicos) : Metodo → Centimos
  | .exencion => l.cuotaExencion
  | .exencionConProgresividad => l.cuotaExencionConProgresividad
  | .imputacion => l.cuotaImputacion tipoEspanol

/-- Carga total de la renta: lo pagado en España más lo pagado en el extranjero. -/
def Liquidacion.cargaTotal (l : Liquidacion) (tipoEspanol : PuntosBasicos) (m : Metodo) : Centimos :=
  l.cuotaEspanola tipoEspanol m + l.cuotaExtranjera

/-- [MCOCDE 23A.3] Si incluir la renta exenta eleva el tipo medio, la exención con progresividad grava
más que la exención pura. -/
theorem la_progresividad_grava_mas (l : Liquidacion)
    (h : l.tipoMedioSinExenta ≤ l.tipoMedioConExenta) :
    l.cuotaExencion ≤ l.cuotaExencionConProgresividad :=
  aplicarPuntosBasicos_monotono l.baseNoExenta h

/-- [MCOCDE 23B.3] Cuando la cuota extranjera no supera la cuota española de esa renta, la imputación
elimina la doble imposición: lo pagado en total es exactamente la cuota española sobre la renta
mundial. -/
theorem la_imputacion_elimina_la_doble_imposicion (l : Liquidacion) (t : PuntosBasicos)
    (hBase : l.baseExtranjera ≤ l.baseMundial)
    (hCredito : l.cuotaExtranjera ≤ aplicarPuntosBasicos l.baseExtranjera t) :
    l.cuotaImputacion t + l.cuotaExtranjera = aplicarPuntosBasicos l.baseMundial t := by
  unfold Liquidacion.cuotaImputacion
  have hmin : minCentimos (aplicarPuntosBasicos l.baseExtranjera t) l.cuotaExtranjera =
      l.cuotaExtranjera := minCentimos_eq_der _ _ hCredito
  have hle : l.cuotaExtranjera ≤ aplicarPuntosBasicos l.baseMundial t :=
    Nat.le_trans hCredito (aplicarPuntosBasicos_monotono_importe t hBase)
  rw [hmin]
  exact Nat.sub_add_cancel hle

/-- [MCOCDE 23B.3] Cuando la cuota extranjera supera la cuota española de esa renta, el exceso no se
imputa: la carga total excede de la cuota sobre la renta mundial. -/
theorem la_imputacion_no_recupera_el_exceso (l : Liquidacion) (t : PuntosBasicos)
    (hBase : l.baseExtranjera ≤ l.baseMundial)
    (hExceso : aplicarPuntosBasicos l.baseExtranjera t < l.cuotaExtranjera) :
    aplicarPuntosBasicos l.baseMundial t <
      l.cuotaImputacion t + l.cuotaExtranjera := by
  unfold Liquidacion.cuotaImputacion
  have hmin : minCentimos (aplicarPuntosBasicos l.baseExtranjera t) l.cuotaExtranjera =
      aplicarPuntosBasicos l.baseExtranjera t := minCentimos_eq_izq _ _ (Nat.le_of_lt hExceso)
  have hcuota : aplicarPuntosBasicos l.baseExtranjera t ≤ aplicarPuntosBasicos l.baseMundial t :=
    aplicarPuntosBasicos_monotono_importe t hBase
  rw [hmin]
  have h2 : aplicarPuntosBasicos l.baseMundial t - aplicarPuntosBasicos l.baseExtranjera t +
      aplicarPuntosBasicos l.baseExtranjera t <
      aplicarPuntosBasicos l.baseMundial t - aplicarPuntosBasicos l.baseExtranjera t +
        l.cuotaExtranjera := Nat.add_lt_add_left hExceso _
  rwa [Nat.sub_add_cancel hcuota] at h2

/-- Renta de 200.000 € con 100.000 € obtenidos en el extranjero, tipo medio del 20 % sin la renta
exenta y del 25 % con ella, y 25.000 € pagados fuera. -/
def ejemploExencion : Liquidacion :=
  { baseMundial := euros 200000
    baseExtranjera := euros 100000
    tipoMedioSinExenta := 2000
    tipoMedioConExenta := 2500
    cuotaExtranjera := euros 25000 }

/-- [MCOCDE 23A.1] La exención grava solo la renta española: 100.000 € al 20 %. -/
example : ejemploExencion.cuotaExencion = euros 20000 := by decide

/-- [MCOCDE 23A.3] Con progresividad, los mismos 100.000 € tributan al 25 % que resulta de la renta
mundial. -/
example : ejemploExencion.cuotaExencionConProgresividad = euros 25000 := by decide

/-- [MCOCDE 23A.3] La progresividad eleva la cuota de España en 5.000 € (de 20.000 € a 25.000 €) y la
carga total pasa de 45.000 € a 50.000 €: sigue por debajo de la cuota sobre la renta mundial
(60.000 €), que es lo que se pagaría sin renta extranjera. -/
example : ejemploExencion.cuotaExencion < ejemploExencion.cuotaExencionConProgresividad := by
  decide

/-- [MCOCDE 23B.3] Con imputación y un tipo español del 30 %, la cuota es 60.000 € − 25.000 € y la
carga total iguala la cuota sobre la renta mundial: no hay doble imposición. -/
example : ejemploExencion.cargaTotal 3000 .imputacion = euros 60000 := by decide

/-- [MCOCDE 23A.1] La exención no devuelve el impuesto extranjero: la carga total es 45.000 €, más de
lo que se pagaría sin renta extranjera (20.000 €) y menos que con imputación del mismo tributo. -/
example : ejemploExencion.cargaTotal 3000 .exencion = euros 45000 := by decide

/-- Renta con 40.000 € pagados fuera: la cuota extranjera supera la española de esa renta (30.000 €). -/
def ejemploExceso : Liquidacion :=
  { ejemploExencion with cuotaExtranjera := euros 40000 }

/-- [MCOCDE 23B.3] El exceso de 10.000 € no se imputa: la carga total es 70.000 €, no 60.000 €. -/
example : ejemploExceso.cargaTotal 3000 .imputacion = euros 70000 := by decide

/-! ## Tabla de los diez CDI -/

/-- Los diez CDI que recoge la tabla. -/
inductive Pais where
  | estadosUnidos
  | reinoUnido
  | francia
  | alemania
  | suiza
  | irlanda
  | paisesBajos
  | portugal
  | italia
  | mexico
  deriving Repr, DecidableEq

/-- CDI con los Estados Unidos (hecho en Madrid el 22 de febrero de 1990, con el Protocolo de 14 de
enero de 2013, en vigor desde el 27 de noviembre de 2019). Dividendos del 15 %, con el 5 % para una
sociedad que posea directamente al menos el 10 % de las acciones con derecho de voto de la sociedad
que paga los dividendos, que es el umbral del Protocolo (antes, el 25 %); intereses del 10 %, con el
0 % en los casos de la nota [40]; cánones del 5 %, 8 % y 10 % según la clase, que aquí se reducen al
máximo (nota [41]).
Fuente: BOE-A-2019-15166, art. 10.2 del Convenio tal como queda tras el Protocolo; tabla de la DGT,
fila «Estados Unidos», notas [40] y [41], cuyas cifras de intereses y cánones son las del texto
anterior (ver «Simplificaciones»). -/
def convenioEstadosUnidos : TipoCDI :=
  { dividendos := 1500
    dividendosMatrizFilial := 500
    umbralParticipacion := some 10
    intereses := 1000
    exencionesIntereses := [.administracionesPublicas, .institucionesFinancieras, .ventaACredito]
    canones := 1000 }

/-- CDI con el Reino Unido (hecho en Londres el 14 de marzo de 2013). Dividendos del 10 % y del 0 % para
una sociedad con el 10 % del capital (o un fondo de pensiones); intereses y cánones sin retención en
fuente.
Fuente: tabla de la DGT, fila «Reino Unido». -/
def convenioReinoUnido : TipoCDI :=
  { dividendos := 1000
    dividendosMatrizFilial := 0
    umbralParticipacion := some 10
    intereses := 0
    exencionesIntereses := []
    canones := 0 }

/-- CDI con Francia (hecho en Madrid el 10 de octubre de 1995). Dividendos del 15 % y del 0 % a partir
del 10 % del capital; intereses del 10 %, con el 0 % en los casos de la nota [46]; cánones del 5 %,
con el 0 % para los derechos de autor literarios o artísticos (nota [47]).
Fuente: tabla de la DGT, fila «Francia», notas [46] y [47]. -/
def convenioFrancia : TipoCDI :=
  { dividendos := 1500
    dividendosMatrizFilial := 0
    umbralParticipacion := some 10
    intereses := 1000
    exencionesIntereses := [.administracionesPublicas, .institucionesFinancieras, .ventaACredito,
      .empresaIndustrialOComercial]
    canones := 500 }

/-- CDI con Alemania (hecho en Madrid el 3 de febrero de 2011). Dividendos del 15 % y del 5 % a partir
del 10 % del capital; intereses y cánones sin retención en fuente.
Fuente: tabla de la DGT, fila «Alemania». -/
def convenioAlemania : TipoCDI :=
  { dividendos := 1500
    dividendosMatrizFilial := 500
    umbralParticipacion := some 10
    intereses := 0
    exencionesIntereses := []
    canones := 0 }

/-- CDI con Suiza (hecho en Berna el 26 de abril de 1966, con los protocolos posteriores). Dividendos
del 15 % y del 0 % a partir del 10 % del capital (o para fondos de pensiones); intereses sin
retención; cánones del 5 %, con el tipo reducido de la nota [100].
Fuente: tabla de la DGT, fila «Suiza», nota [100]. -/
def convenioSuiza : TipoCDI :=
  { dividendos := 1500
    dividendosMatrizFilial := 0
    umbralParticipacion := some 10
    intereses := 0
    exencionesIntereses := []
    canones := 500 }

/-- CDI con Irlanda (hecho en Madrid el 10 de febrero de 1994). Dividendos del 15 % y del 0 % cuando el
beneficiario efectivo es una sociedad que posea directamente al menos el 25 % del derecho de voto de
la sociedad que paga los dividendos; ese 0 % no es incondicional, porque el art. 10.2.c lo remite a
las condiciones que la legislación española establece para aplicar la directiva matriz-filial
(90/435/CEE), que el modelo no comprueba. Intereses sin retención; cánones del 5 %, 8 % y 10 % según
la clase, que aquí se reducen al máximo (nota [53]).
Fuente: BOE-A-1994-28597, art. 10.2.c; tabla de la DGT, fila «Irlanda», nota [53]. -/
def convenioIrlanda : TipoCDI :=
  { dividendos := 1500
    dividendosMatrizFilial := 0
    umbralParticipacion := some 25
    intereses := 0
    exencionesIntereses := []
    canones := 1000 }

/-- CDI con los Países Bajos (hecho en La Haya el 16 de junio de 1971). Dividendos del 15 % y del 10 %
en la fuente española cuando el perceptor es una sociedad neerlandesa con el 50 % del capital (o dos
sociedades con el 25 % cada una); el 5 % de la nota [81] se aplica cuando es Holanda quien retiene y
queda fuera de una tabla de límites de la fuente española. Intereses del 10 % y cánones del 6 %.
Fuente: tabla de la DGT, fila «Países Bajos», nota [81]. -/
def convenioPaisesBajos : TipoCDI :=
  { dividendos := 1500
    dividendosMatrizFilial := 1000
    umbralParticipacion := some 50
    intereses := 1000
    exencionesIntereses := []
    canones := 600 }

/-- CDI con Portugal (hecho en Madrid el 26 de octubre de 1993). Dividendos del 15 % y del 10 % a
partir del 25 % del capital; intereses del 15 % y cánones del 5 %.
Fuente: tabla de la DGT, fila «Portugal». -/
def convenioPortugal : TipoCDI :=
  { dividendos := 1500
    dividendosMatrizFilial := 1000
    umbralParticipacion := some 25
    intereses := 1500
    exencionesIntereses := []
    canones := 500 }

/-- CDI con Italia (hecho en Roma el 8 de septiembre de 1977). Dividendos del 15 % sin tipo reducido;
intereses del 12 %, con el 0 % en los casos de la nota [57]; cánones del 4 % y del 8 %, que aquí se
reducen al máximo.
Fuente: tabla de la DGT, fila «Italia», notas [57] y [17]. -/
def convenioItalia : TipoCDI :=
  { dividendos := 1500
    dividendosMatrizFilial := 1500
    umbralParticipacion := none
    intereses := 1200
    exencionesIntereses := [.administracionesPublicas]
    canones := 800 }

/-- CDI con México (hecho en Ciudad de México el 24 de julio de 2008, con el protocolo de 2017).
Dividendos del 10 % y del 0 % a partir del 10 % del capital (o para fondos de pensiones); intereses
del 10 %, con el 0 % y el 4,9 % en los casos de la nota [70]; cánones del 10 %, con el 0 % para los
derechos de autor (nota [71]).
Fuente: tabla de la DGT, fila «México», notas [70] y [71]. -/
def convenioMexico : TipoCDI :=
  { dividendos := 1000
    dividendosMatrizFilial := 0
    umbralParticipacion := some 10
    intereses := 1000
    exencionesIntereses := [.administracionesPublicas, .fondosDePensiones]
    canones := 1000 }

/-- Tabla de límites máximos de imposición en fuente de los diez CDI. -/
def convenio : Pais → TipoCDI
  | .estadosUnidos => convenioEstadosUnidos
  | .reinoUnido => convenioReinoUnido
  | .francia => convenioFrancia
  | .alemania => convenioAlemania
  | .suiza => convenioSuiza
  | .irlanda => convenioIrlanda
  | .paisesBajos => convenioPaisesBajos
  | .portugal => convenioPortugal
  | .italia => convenioItalia
  | .mexico => convenioMexico

/-- Los diez CDI de la tabla. -/
def paises : List Pais :=
  [.estadosUnidos, .reinoUnido, .francia, .alemania, .suiza, .irlanda, .paisesBajos, .portugal,
    .italia, .mexico]

example : (convenio .estadosUnidos).dividendos = 1500 := by decide
example : (convenio .reinoUnido).dividendos = 1000 := by decide
example : (convenio .francia).dividendosMatrizFilial = 0 := by decide
example : (convenio .alemania).intereses = 0 := by decide
example : (convenio .suiza).canones = 500 := by decide
example : (convenio .irlanda).canones = 1000 := by decide
example : (convenio .paisesBajos).canones = 600 := by decide
example : (convenio .portugal).intereses = 1500 := by decide
example : (convenio .italia).umbralParticipacion = none := by decide
example : (convenio .mexico).dividendos = 1000 := by decide

/-- Ningún CDI de la tabla deja el tipo general de los dividendos por encima del 15 %. -/
theorem dividendos_no_superan_el_quince :
    paises.all (fun p => decide ((convenio p).dividendos ≤ 1500)) = true := by decide

/-- En los diez CDI el tipo de matriz-filial es igual o menor que el general. -/
theorem matriz_filial_no_supera_el_general :
    paises.all (fun p => decide ((convenio p).dividendosMatrizFilial ≤ (convenio p).dividendos)) =
      true := by decide

/-- Los cánones de la tabla no superan el 10 %: es el techo más bajo de los tres conceptos. -/
theorem canones_no_superan_el_diez :
    paises.all (fun p => decide ((convenio p).canones ≤ 1000)) = true := by decide

/-- Ningún límite de la tabla supera el 19 % que el IRNR aplica con carácter general: el convenio es un
techo y la ley interna sigue siendo el punto de partida. -/
theorem ningun_limite_supera_el_tipo_interno :
    paises.all (fun p => decide ((convenio p).dividendos ≤ 1900 ∧ (convenio p).intereses ≤ 1900 ∧
      (convenio p).canones ≤ 1900)) = true := by decide

/-- [MCOCDE 10.2.a] El tipo reducido de matriz-filial exige umbral: el único CDI de la tabla sin umbral
(Italia) tiene los dos tipos iguales. -/
theorem el_tipo_reducido_exige_umbral :
    paises.all (fun p => decide ((convenio p).umbralParticipacion = none →
      (convenio p).dividendosMatrizFilial = (convenio p).dividendos)) = true := by decide

/-- Los umbrales de participación de la tabla son del 10 % o superiores. -/
theorem umbrales_de_al_menos_diez_por_ciento :
    paises.all (fun p => match (convenio p).umbralParticipacion with
      | none => true
      | some umbral => decide (10 ≤ umbral)) = true := by decide

/-- [CDI México 10.2.a] Con el CDI con México, una sociedad mexicana con el 10 % del capital no soporta
retención por dividendos. -/
example : (convenio .mexico).tipoConvenio .dividendos
    { capital := 10, esSociedad := true } = some 0 := by decide

/-- [CDI México 10.2.a] Con el 9 % no alcanza el umbral y soporta el tipo general del 10 %. -/
example : (convenio .mexico).tipoConvenio .dividendos
    { capital := 9, esSociedad := true } = some 1000 := by decide

/-- [CDI Francia 10.2.a] El tipo reducido exige sociedad: una persona física con el 50 % del capital
soporta el 15 %. -/
example : (convenio .francia).tipoConvenio .dividendos
    { capital := 50, esSociedad := false } = some 1500 := by decide

/-- [CDI EE. UU. 10.2.a] El umbral del Protocolo son 10 acciones con derecho de voto de cada 100: una
sociedad con el 10 % de los votos ya soporta el 5 % de matriz-filial. -/
example : (convenio .estadosUnidos).tipoConvenio .dividendos
    { capital := 10, votos := 10 } { umbralSobreCapital := false } = some 500 := by decide

/-- [CDI EE. UU. 10.2.a] [MCOCDE 10.2.a] El criterio del umbral cambia el resultado en el CDI con los
Estados Unidos: una sociedad con el 12 % de los votos y el 8 % del capital soporta el 15 % si el
umbral se mide sobre el capital y el 5 % si se mide sobre los derechos de voto, que es lo que dice el
art. 10.2.a del Protocolo. -/
example : (convenio .estadosUnidos).tipoConvenio .dividendos
      { capital := 8, votos := 12 } { umbralSobreCapital := true } = some 1500 ∧
    (convenio .estadosUnidos).tipoConvenio .dividendos
      { capital := 8, votos := 12 } { umbralSobreCapital := false } = some 500 := by
  decide

/-- [CDI EE. UU. 10.2.a] El 5 % del Protocolo reduce la retención de 250.000 € al 5 %: 12.500 € en vez
de los 37.500 € del tipo general del 15 %. -/
example : retencion true (convenio .estadosUnidos) .dividendos { capital := 100, votos := 100 } 1900
      (euros 250000) { umbralSobreCapital := false } = euros 12500 := by decide

/-- [CDI Irlanda 10.2.c] El umbral irlandés se mide sobre los derechos de voto: una sociedad con el
30 % de los votos y el 20 % del capital no soporta retención con la lectura del convenio y soporta el
15 % general si se mide sobre el capital. -/
example : (convenio .irlanda).tipoConvenio .dividendos
      { capital := 20, votos := 30 } { umbralSobreCapital := false } = some 0 ∧
    (convenio .irlanda).tipoConvenio .dividendos
      { capital := 20, votos := 30 } { umbralSobreCapital := true } = some 1500 := by
  decide

/-- [CDI Irlanda 10.2.c] El 0 % exige el 25 % del derecho de voto: con el 24 % se soporta el 15 %. -/
example : (convenio .irlanda).tipoConvenio .dividendos
    { capital := 100, votos := 24 } { umbralSobreCapital := false } = some 1500 := by decide

/-- [MCOCDE 10.2] Sin beneficiario efectivo no hay límite del convenio: la retención es la interna del
19 % sobre 100.000 €. -/
example : retencion true (convenio .mexico) .dividendos
    { beneficiarioEfectivo := false, capital := 100 } 1900 (euros 100000) = euros 19000 := by decide

/-- [MCOCDE 10.2] Con beneficiario efectivo y el 100 % del capital, el CDI con México deja la retención
en cero. -/
example : retencion true (convenio .mexico) .dividendos { capital := 100 } 1900 (euros 100000) = 0 :=
  by decide

/-- [MCOCDE 11.2] Los intereses pagados a un banco estadounidense no sufren retención (nota [40]). -/
example : (convenio .estadosUnidos).tipoConvenio .intereses
    { condiciones := [.institucionesFinancieras] } = some 0 := by decide

/-- [MCOCDE 11.2] Los mismos intereses sin ninguna de las condiciones de la nota [40] soportan el
10 %. -/
example : (convenio .estadosUnidos).tipoConvenio .intereses { condiciones := [] } = some 1000 := by
  decide

/-- Portugal no rebaja los intereses al 0 % en la tabla: la condición no cambia el tipo. -/
example : (convenio .portugal).tipoConvenio .intereses
    { condiciones := [.institucionesFinancieras] } = some 1500 := by decide

/-- [TRLIRNR 4] Sin tratado vigente, el CDI con Francia no desplaza el 19 % interno. -/
example : retencion false (convenio .francia) .dividendos { capital := 100 } 1900 (euros 100000) =
    euros 19000 := by decide

/-- [TRLIRNR 4] [CDI Alemania 11.2] Con el tratado vigente, el 0 % de Alemania en intereses desplaza
el 19 % interno. -/
example : retencion true (convenio .alemania) .intereses {} 1900 (euros 100000) = 0 := by decide

/-- [CDI Portugal 11.2] El 15 % de Portugal es menor que el 19 % interno y se aplica. -/
example : retencion true (convenio .portugal) .intereses {} 1900 (euros 100000) = euros 15000 := by
  decide

/-- Ejemplo completo: sociedad mexicana con el 40 % del capital de su filial española, beneficiaria
efectiva, que cobra 250.000 € de dividendos; el CDI con México deja la retención en cero. -/
example : retencion true (convenio .mexico) .dividendos
    { beneficiarioEfectivo := true, capital := 40, esSociedad := true } 1900 (euros 250000) = 0 := by
  decide

/-! ## Propuestas para el núcleo -/

/-
`PuntosBasicos`, `Centimos`, `euros`, `aplicarPuntosBasicos` y `minCentimos` viven hoy en
`LeyEspanola.IRNR.Tipos` porque el primero que los necesitó fue el IRNR. Este módulo los reutiliza
para los convenios, que son norma distinta y desplazan a la ley interna de IRPF, IS e ISD tanto como
al IRNR: deberían subir a `Nucleo/`, y con ellos `aplicarPuntosBasicos_monotono` (monotonía en el
tipo) y `aplicarPuntosBasicos_monotono_importe` (monotonía en la base), que son las piezas que
faltaban para razonar sobre techos de tipos. Se han dejado donde estaban para no tocar ficheros
ajenos a este encargo.
-/

end LeyEspanola.Internacional
